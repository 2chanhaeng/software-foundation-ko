//! Writing a book as an EPUB 3 file.
//!
//! The layout follows verso-press's: the package document and the navigation
//! document in `OEBPS/`, one XHTML content document per page under
//! `OEBPS/text/` (keeping the paths of the input, so `lf/Basics.html`
//! becomes `text/lf/Basics.xhtml`), images under `OEBPS/images/`, and one
//! stylesheet. The cover, when there is one, comes first. SVG images drawn
//! in `currentColor` are in their pages instead ([`crate::figures`]), and
//! those pages have the `svg` property. The archive is written by
//! [`crate::zip`], with the `mimetype` file first and stored, and is checked
//! ([`check`]) before it is returned.

pub mod check;
pub mod cover;
mod documents;

use std::cell::Cell;
use std::collections::HashSet;

use crate::book::{Book, OutlineNode, Resolved};
use crate::error::{Error, Result};
use crate::figures::{self, Inlining, Place};
use crate::images::{ImageFile, Images};
use crate::links;
use crate::model::{
    Block, Href, Image, Visit, images as images_of, plain_text, walk_blocks, walk_page,
};
use crate::writers::{heading_shift, shifted, xhtml};
use crate::xml;
use crate::zip::{self, Entry, Method, Timestamp};

pub use cover::Cover;

/// The directory of the content of the book in the container.
pub const CONTENT_DIRECTORY: &str = "OEBPS";
/// The package document, from the content directory.
pub const PACKAGE_DOCUMENT: &str = "content.opf";
/// The navigation document, from the content directory.
pub const NAVIGATION_DOCUMENT: &str = "nav.xhtml";
/// The stylesheet, from the content directory.
pub const STYLESHEET: &str = "css/book.css";
/// The cover's page, from the content directory.
pub const COVER_DOCUMENT: &str = "cover.xhtml";
/// The directory of the content documents, from the content directory.
pub const TEXT_DIRECTORY: &str = "text";
/// The directory of the images, from the content directory.
pub const IMAGE_DIRECTORY: &str = "images";
/// The stem of the cover image's name in the image directory.
pub const COVER_IMAGE_STEM: &str = "cover";
/// The extension of content documents.
pub const XHTML_EXTENSION: &str = "xhtml";
/// The stylesheet that every book gets, before its own rules.
pub const DEFAULT_STYLESHEET: &str = include_str!("book.css");
/// The characters a content document's path may keep from the input.
const SAFE_PATH_CHARACTERS: &str = "-_./";
/// The manifest property of content documents with SVG in them.
pub const SVG_PROPERTY: &str = "svg";

/// The metadata of the package document.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Package {
    pub identifier: String,
    pub title: String,
    pub language: String,
    pub authors: Vec<String>,
    pub translators: Vec<String>,
    pub publisher: Option<String>,
    pub rights: Option<String>,
    pub date: Option<String>,
    pub description: Option<String>,
    pub modified: Timestamp,
}

/// What an EPUB is made with, besides its book and images.
#[derive(Clone, Copy, Debug)]
pub struct Options<'a> {
    pub package: &'a Package,
    pub cover: Option<&'a Cover>,
    /// The whole stylesheet.
    pub stylesheet: &'a str,
    /// The heading levels below a page's title that the navigation lists.
    pub toc_depth: u8,
}

/// A written EPUB, and what its check found.
#[derive(Clone, Debug)]
pub struct Built {
    pub bytes: Vec<u8>,
    pub files: usize,
    pub check: check::Report,
}

/// An entry of the navigation: where it leads, its label, and the entries
/// below it.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct NavEntry {
    pub href: String,
    pub label: String,
    pub children: Vec<NavEntry>,
}

/// The path of a page's content document in the content directory: the
/// input's path with `.xhtml` when it is safe, else a numbered name.
fn text_path(page: &str, index: usize) -> String {
    let stem = page
        .strip_suffix(".html")
        .or_else(|| page.strip_suffix(".htm"))
        .unwrap_or(page);
    let safe = stem
        .chars()
        .all(|c| c.is_ascii_alphanumeric() || SAFE_PATH_CHARACTERS.contains(c))
        && stem
            .split('/')
            .all(|segment| !segment.is_empty() && !segment.starts_with('.'));
    if safe {
        format!("{TEXT_DIRECTORY}/{stem}.{XHTML_EXTENSION}")
    } else {
        format!("{TEXT_DIRECTORY}/page-{:04}.{XHTML_EXTENSION}", index + 1)
    }
}

/// The paths of the content documents of pages, each different (a path
/// taken already becomes a numbered name).
fn text_paths(book: &Book) -> Vec<String> {
    book.pages
        .iter()
        .enumerate()
        .fold(Vec::new(), |mut paths: Vec<String>, (index, page)| {
            let path = text_path(&page.path, index);
            let free = !paths.iter().any(|taken| taken.eq_ignore_ascii_case(&path));
            paths.push(if free {
                path
            } else {
                format!("{TEXT_DIRECTORY}/page-{:04}.{XHTML_EXTENSION}", index + 1)
            });
            paths
        })
}

/// The address of a link from a content document.
fn address(book: &Book, paths: &[String], from: usize, href: &Href) -> Option<String> {
    match book.resolve(href) {
        Resolved::External(address) => Some(address.to_owned()),
        Resolved::Page { page, fragment } => {
            Some(links::link(&paths[page], fragment, &paths[from]))
        }
        Resolved::Text => None,
    }
}

/// The headings of a page that the navigation lists, with their levels.
fn page_headings(book: &Book, paths: &[String], index: usize, depth: u8) -> Vec<(u8, NavEntry)> {
    let page = &book.pages[index];
    let shift = heading_shift(&page.blocks);
    walk_blocks(&page.blocks)
        .into_iter()
        .filter_map(|visit| match visit {
            Visit::Block(Block::Heading {
                level,
                attrs,
                children,
            }) => {
                let level = shifted(*level, shift);
                let label = plain_text(children)
                    .split_whitespace()
                    .collect::<Vec<_>>()
                    .join(" ");
                let id = attrs.id.as_ref()?;
                (level >= 2 && level <= depth.saturating_add(1) && !label.is_empty()).then(|| {
                    (
                        level,
                        NavEntry {
                            href: links::link(&paths[index], Some(id), NAVIGATION_DOCUMENT),
                            label,
                            children: Vec::new(),
                        },
                    )
                })
            }
            _ => None,
        })
        .collect()
}

/// Nests entries by their levels: each entry takes the deeper ones after it.
fn nest(entries: &[(u8, NavEntry)]) -> Vec<NavEntry> {
    let Some(top) = entries.iter().map(|(level, _)| *level).min() else {
        return Vec::new();
    };
    let starts: Vec<usize> = entries
        .iter()
        .enumerate()
        .filter(|(index, (level, _))| *index == 0 || *level <= top)
        .map(|(index, _)| index)
        .collect();
    starts
        .iter()
        .zip(starts.iter().skip(1).chain(std::iter::once(&entries.len())))
        .map(|(&start, &end)| NavEntry {
            children: nest(&entries[start + 1..end]),
            ..entries[start].1.clone()
        })
        .collect()
}

/// The navigation entries of an outline, with the headings of each page.
fn navigation(book: &Book, paths: &[String], nodes: &[OutlineNode], depth: u8) -> Vec<NavEntry> {
    nodes
        .iter()
        .map(|node| NavEntry {
            href: links::link(&paths[node.page], None, NAVIGATION_DOCUMENT),
            label: Some(node.label.trim())
                .filter(|label| !label.is_empty())
                .map_or_else(|| book.pages[node.page].title.clone(), str::to_owned),
            children: nest(&page_headings(book, paths, node.page, depth))
                .into_iter()
                .chain(navigation(book, paths, &node.children, depth))
                .collect(),
        })
        .collect()
}

/// The title of the first table of contents in the entry page.
fn contents_title(book: &Book) -> Option<String> {
    book.pages.first().and_then(|page| {
        walk_blocks(&page.blocks)
            .into_iter()
            .find_map(|visit| match visit {
                Visit::Block(Block::Contents(contents)) => {
                    Some(plain_text(&contents.title).trim().to_owned()).filter(|t| !t.is_empty())
                }
                _ => None,
            })
    })
}

/// What becomes of an image file in the pages ([`figures`]): the figure in
/// them, or an `<img>`, with why when it is an SVG file that uses
/// `currentColor`.
pub fn figure_of(file: &ImageFile) -> Inlining {
    if file.media_type == figures::SVG_MEDIA_TYPE {
        let prefix = figures::id_prefix(1);
        figures::inline(
            &file.bytes,
            &Place {
                prefix: &prefix,
                ..Place::default()
            },
        )
    } else {
        Inlining::Image(None)
    }
}

/// The names of the image files that are figures in the pages, which the
/// book does not hold as files.
fn figure_names(images: &Images) -> HashSet<String> {
    images
        .files
        .iter()
        .filter(|file| matches!(figure_of(file), Inlining::Inline(_)))
        .map(|file| file.name.clone())
        .collect()
}

/// Whether a page has a figure in it.
fn has_figure(book: &Book, images: &Images, figures: &HashSet<String>, index: usize) -> bool {
    let page = &book.pages[index];
    images_of(&walk_page(page)).iter().any(|image| {
        images
            .lookup(&page.path, &image.src)
            .is_ok_and(|file| figures.contains(&file.name))
    })
}

/// The content document of a page.
fn content_document(
    book: &Book,
    images: &Images,
    paths: &[String],
    index: usize,
    language: &str,
) -> String {
    let page = &book.pages[index];
    let from = &paths[index];
    let link = |href: &Href| address(book, paths, index, href);
    let image = |src: &str| {
        images
            .lookup(&page.path, src)
            .ok()
            .map(|file| links::link(&format!("{IMAGE_DIRECTORY}/{}", file.name), None, from))
    };
    // The page's SVG images so far, which number the ids of its figures.
    let drawings = Cell::new(0_usize);
    let figure = |image: &Image| {
        let file = images
            .lookup(&page.path, &image.src)
            .ok()
            .filter(|file| file.media_type == figures::SVG_MEDIA_TYPE)?;
        drawings.set(drawings.get() + 1);
        let prefix = figures::id_prefix(drawings.get());
        let place = Place {
            prefix: &prefix,
            alt: &image.alt,
            width: image.width.as_deref(),
            height: image.height.as_deref(),
        };
        match figures::inline(&file.bytes, &place) {
            Inlining::Inline(figure) => Some(figure),
            Inlining::Image(_) => None,
        }
    };
    let writer = xhtml::Writer {
        link: &link,
        image: &image,
        figure: &figure,
        shift: heading_shift(&page.blocks),
        ids: &book.ids[index],
    };
    let body = [writer.blocks(&page.blocks), writer.notes(&page.notes)]
        .into_iter()
        .filter(|part| !part.is_empty())
        .collect::<Vec<_>>()
        .join("\n");
    documents::xhtml(
        &page.title,
        page.lang.as_deref().unwrap_or(language),
        &links::link(STYLESHEET, None, from),
        &body,
    )
}

/// The files of an EPUB of a book, by their paths in the container.
fn files(book: &Book, images: &Images, options: &Options<'_>) -> Vec<(String, Vec<u8>, Method)> {
    let package = options.package;
    let paths = text_paths(book);
    let cover_image = options
        .cover
        .map(|cover| format!("{IMAGE_DIRECTORY}/{COVER_IMAGE_STEM}.{}", cover.extension));
    let in_content = |path: &str| format!("{CONTENT_DIRECTORY}/{path}");
    let page_ids: Vec<String> = (1..=book.pages.len())
        .map(|n| format!("page-{n:04}"))
        .collect();
    let image_ids: Vec<String> = (1..=images.files.len())
        .map(|n| format!("image-{n:03}"))
        .collect();
    let figure_names = figure_names(images);
    // The image files of the book: those that are not figures in the pages.
    let image_files: Vec<(&ImageFile, &String)> = images
        .files
        .iter()
        .zip(&image_ids)
        .filter(|(file, _)| !figure_names.contains(&file.name))
        .collect();
    let toc = NavEntry {
        href: links::link(&paths[0], None, NAVIGATION_DOCUMENT),
        label: book.pages[0].title.clone(),
        children: Vec::new(),
    };
    let entries: Vec<NavEntry> = std::iter::once(toc)
        .chain(navigation(book, &paths, &book.outline, options.toc_depth))
        .collect();
    let landmarks = documents::landmarks(
        &package.language,
        options.cover.map(|_| COVER_DOCUMENT),
        &paths[0],
    );
    let nav = documents::navigation(
        &package.title,
        &package.language,
        &contents_title(book)
            .unwrap_or_else(|| documents::label(&package.language, documents::Label::Contents)),
        &entries,
        &landmarks,
        STYLESHEET,
    );
    let manifest: Vec<documents::Item> = [
        documents::Item::new("nav", NAVIGATION_DOCUMENT, "application/xhtml+xml").with("nav"),
        documents::Item::new("css", STYLESHEET, "text/css"),
    ]
    .into_iter()
    .chain(options.cover.into_iter().flat_map(|cover| {
        [
            documents::Item::new("cover", COVER_DOCUMENT, "application/xhtml+xml"),
            documents::Item::new(
                "cover-image",
                cover_image.as_deref().unwrap_or_default(),
                cover.media_type,
            )
            .with("cover-image"),
        ]
    }))
    .chain(
        paths
            .iter()
            .zip(&page_ids)
            .enumerate()
            .map(|(index, (path, id))| {
                let item = documents::Item::new(id, path, "application/xhtml+xml");
                if has_figure(book, images, &figure_names, index) {
                    item.with(SVG_PROPERTY)
                } else {
                    item
                }
            }),
    )
    .chain(image_files.iter().map(|(file, id)| {
        documents::Item::new(
            id,
            &format!("{IMAGE_DIRECTORY}/{}", file.name),
            file.media_type,
        )
    }))
    .collect();
    let spine: Vec<&str> = options
        .cover
        .map(|_| "cover")
        .into_iter()
        .chain(page_ids.iter().map(String::as_str))
        .collect();
    let opf = documents::package(package, &manifest, &spine, options.cover.is_some());
    let cover_files: Vec<(String, Vec<u8>, Method)> = options
        .cover
        .into_iter()
        .flat_map(|cover| {
            let image = cover_image.clone().unwrap_or_default();
            let page = documents::cover(
                &package.title,
                &package.language,
                &links::link(&image, None, COVER_DOCUMENT),
                cover.size,
                &links::link(STYLESHEET, None, COVER_DOCUMENT),
            );
            [
                (
                    in_content(COVER_DOCUMENT),
                    page.into_bytes(),
                    Method::Deflated,
                ),
                (in_content(&image), cover.bytes.clone(), Method::Deflated),
            ]
        })
        .collect();
    let pages = (0..book.pages.len()).map(|index| {
        (
            in_content(&paths[index]),
            content_document(book, images, &paths, index, &package.language).into_bytes(),
            Method::Deflated,
        )
    });
    let image_files = image_files.iter().map(|(file, _)| {
        (
            in_content(&format!("{IMAGE_DIRECTORY}/{}", file.name)),
            file.bytes.clone(),
            Method::Deflated,
        )
    });
    [
        (
            "mimetype".to_owned(),
            documents::MIMETYPE.as_bytes().to_vec(),
            Method::Stored,
        ),
        (
            documents::CONTAINER_PATH.to_owned(),
            documents::container(&in_content(PACKAGE_DOCUMENT)).into_bytes(),
            Method::Deflated,
        ),
        (
            in_content(PACKAGE_DOCUMENT),
            opf.into_bytes(),
            Method::Deflated,
        ),
        (
            in_content(NAVIGATION_DOCUMENT),
            nav.into_bytes(),
            Method::Deflated,
        ),
        (
            in_content(STYLESHEET),
            options.stylesheet.as_bytes().to_vec(),
            Method::Deflated,
        ),
    ]
    .into_iter()
    .chain(cover_files)
    .chain(pages)
    .chain(image_files)
    .collect()
}

/// Renames the ids of a book to names that XHTML accepts.
pub fn xml_ids(book: &Book) -> Book {
    let valid = book.ids.iter().flatten().all(|id| xml::ncname(id) == *id);
    if valid {
        book.clone()
    } else {
        book.rename_ids(&|id| xml::ncname(id))
    }
}

/// Writes a book as an EPUB, and checks it.
pub fn build(book: &Book, images: &Images, options: &Options<'_>) -> Result<Built> {
    if book.pages.is_empty() {
        return Err(Error::Input("the book has no pages".into()));
    }
    let book = xml_ids(book);
    let files = files(&book, images, options);
    let checked: Vec<(String, Vec<u8>)> = files
        .iter()
        .map(|(name, bytes, _)| (name.clone(), bytes.clone()))
        .collect();
    let report = check::check(&checked, &format!("{CONTENT_DIRECTORY}/{PACKAGE_DOCUMENT}"));
    if !report.problems.is_empty() {
        return Err(Error::Epub(report.problems));
    }
    let names: HashSet<&str> = files.iter().map(|(name, _, _)| name.as_str()).collect();
    debug_assert_eq!(names.len(), files.len());
    let entries: Vec<Entry> = files
        .into_iter()
        .map(|(name, data, method)| Entry { name, data, method })
        .collect();
    let count = entries.len();
    Ok(Built {
        bytes: zip::write(&entries, options.package.modified)?,
        files: count,
        check: report,
    })
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn paths_mirror_the_input() {
        assert_eq!(text_path("lf/Basics.html", 3), "text/lf/Basics.xhtml");
        assert_eq!(text_path("index.html", 0), "text/index.xhtml");
        assert_eq!(text_path("기초.html", 4), "text/page-0005.xhtml");
        assert_eq!(text_path("../x.html", 1), "text/page-0002.xhtml");
    }

    #[test]
    fn headings_nest_by_level() {
        let entry = |label: &str| NavEntry {
            href: String::new(),
            label: label.to_owned(),
            children: Vec::new(),
        };
        let nested = nest(&[
            (3, entry("a")),
            (2, entry("b")),
            (3, entry("c")),
            (2, entry("d")),
        ]);
        let labels: Vec<(&str, usize)> = nested
            .iter()
            .map(|e| (e.label.as_str(), e.children.len()))
            .collect();
        assert_eq!(labels, vec![("a", 0), ("b", 1), ("d", 0)]);
    }

    /// The EPUB of one page of HTML, by the paths of its files.
    fn epub_of(html: &str) -> Vec<(String, String)> {
        use crate::classes::Classes;
        use crate::input::{Input, Kind};
        let input = Input {
            kind: Kind::Bundle,
            root: std::path::PathBuf::from("."),
            entry: "index.html".into(),
            documents: vec![("index.html".into(), crate::dom::parse(html))],
        };
        let book = crate::book::assemble(
            &input,
            crate::book::Options {
                classes: &Classes::default(),
                pages: None,
                split_depth: 1,
            },
        );
        let images = Images::collect(&book.pages, &|_| None);
        let package = Package {
            identifier: "urn:x".into(),
            title: "T".into(),
            language: "ko".into(),
            authors: Vec::new(),
            translators: Vec::new(),
            publisher: None,
            rights: None,
            date: None,
            description: None,
            modified: Timestamp::from_unix(0),
        };
        let built = build(
            &book,
            &images,
            &Options {
                package: &package,
                cover: None,
                stylesheet: DEFAULT_STYLESHEET,
                toc_depth: 2,
            },
        )
        .unwrap();
        assert_eq!(built.check.problems, Vec::<String>::new());
        zip::read(&built.bytes)
            .unwrap()
            .into_iter()
            .map(|file| (file.name, String::from_utf8_lossy(&file.data).into_owned()))
            .collect()
    }

    #[test]
    fn figures_in_current_color_are_in_their_pages() {
        use base64::Engine as _;
        let uri = |svg: &str| {
            format!(
                "data:image/svg+xml;base64,{}",
                base64::engine::general_purpose::STANDARD.encode(svg)
            )
        };
        let drawing = uri(
            "<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 10 10\">\
             <defs><marker id=\"m\"/></defs>\
             <path d=\"M0 0\" stroke=\"currentColor\" marker-end=\"url(#m)\"/></svg>",
        );
        let plain = uri("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 1 1\"/>");
        let html = format!(
            "<title>T</title><h1 id=\"t\">T</h1>\
             <div class=\"diagram\"><img src=\"{drawing}\" alt=\"그림\" width=\"10\" height=\"10\"></div>\
             <p><img src=\"{plain}\" alt=\"\"><img src=\"{drawing}\" alt=\"\"></p>"
        );
        let files = epub_of(&html);
        let file = |name: &str| {
            files
                .iter()
                .find(|(found, _)| found == name)
                .map(|(_, text)| text.as_str())
        };
        let page = file("OEBPS/text/index.xhtml").unwrap();
        assert!(page.contains(
            "<svg xmlns=\"http://www.w3.org/2000/svg\" class=\"inline-image\" role=\"img\" \
             aria-label=\"그림\" width=\"10\" height=\"10\" viewBox=\"0 0 10 10\">\
             <defs><marker id=\"figure-1-m\"/></defs>"
        ));
        assert!(page.contains("marker-end=\"url(#figure-1-m)\""));
        assert!(page.contains("<img src=\"../images/img-002.svg\" alt=\"\"/>"));
        assert!(page.contains(
            "aria-hidden=\"true\" width=\"100%\" viewBox=\"0 0 10 10\">\
             <defs><marker id=\"figure-3-m\"/>"
        ));
        let opf = file("OEBPS/content.opf").unwrap();
        assert!(opf.contains(
            "<item id=\"page-0001\" href=\"text/index.xhtml\" media-type=\"application/xhtml+xml\" properties=\"svg\"/>"
        ));
        assert!(!opf.contains("img-001.svg"));
        assert!(opf.contains("<item id=\"image-002\" href=\"images/img-002.svg\""));
        assert!(file("OEBPS/images/img-001.svg").is_none());
        assert!(file("OEBPS/images/img-002.svg").is_some());
        assert!(
            file("OEBPS/css/book.css")
                .unwrap()
                .contains(".inline-image")
        );
    }

    #[test]
    fn ids_that_xhtml_refuses_are_renamed_with_their_links() {
        use crate::classes::Classes;
        use crate::input::{Input, Kind};
        let html = "<title>T</title><h1 id=\"t\">T</h1>\
            <pre class=\"language-coq\"><span id=\"n'\">n'</span> <a href=\"#n'\">n'</a></pre>\
            <p><a href=\"#n'\">see</a> <a href=\"https://x.org/a#b<c>\">x</a></p>";
        let input = Input {
            kind: Kind::Bundle,
            root: std::path::PathBuf::from("."),
            entry: "index.html".into(),
            documents: vec![("index.html".into(), crate::dom::parse(html))],
        };
        let book = crate::book::assemble(
            &input,
            crate::book::Options {
                classes: &Classes::default(),
                pages: None,
                split_depth: 1,
            },
        );
        let package = Package {
            identifier: "urn:x".into(),
            title: "T".into(),
            language: "ko".into(),
            authors: Vec::new(),
            translators: Vec::new(),
            publisher: None,
            rights: None,
            date: None,
            description: None,
            modified: Timestamp::from_unix(0),
        };
        let built = build(
            &book,
            &Images::default(),
            &Options {
                package: &package,
                cover: None,
                stylesheet: DEFAULT_STYLESHEET,
                toc_depth: 2,
            },
        )
        .unwrap();
        assert_eq!(built.check.problems, Vec::<String>::new());
        let files = zip::read(&built.bytes).unwrap();
        let page = files
            .iter()
            .find(|f| f.name == "OEBPS/text/index.xhtml")
            .unwrap();
        let page = String::from_utf8(page.data.clone()).unwrap();
        assert!(page.contains("<span id=\"n_x27_\">n'</span> <a href=\"#n_x27_\">n'</a>"));
        assert!(page.contains("href=\"https://x.org/a#b%3Cc%3E\""));
    }
}

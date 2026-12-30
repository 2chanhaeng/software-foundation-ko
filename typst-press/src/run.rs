//! Making the outputs of one book: the steps of the pipeline, and the
//! writing of files.

use std::collections::{BTreeMap, HashSet};
use std::path::{Path, PathBuf};
use std::time::Instant;

use crate::book::{self, Book};
use crate::config;
use crate::epub::{self, Package};
use crate::error::{Error, Result};
use crate::figures::Inlining;
use crate::fonts;
use crate::images::{ImageFile, Images};
use crate::input;
use crate::markdown;
use crate::model::{Block, Inline, MarkKind, Visit, images as images_of, plain_text, walk_page};
use crate::report::{Counts, Warning};
use crate::zip::{self, Timestamp};

/// The file that marks a Markdown tree as made by typst-press, so that a
/// later run may replace it.
pub const TREE_MARKER: &str = ".typst-press";
/// The time of the files when nothing else gives one (the earliest that ZIP
/// can store).
pub const DEFAULT_MODIFIED: &str = "1980-01-01T00:00:00Z";
/// The environment variable of reproducible builds.
const SOURCE_DATE_EPOCH: &str = "SOURCE_DATE_EPOCH";
/// The text of the marker file.
const MARKER_TEXT: &str =
    "This directory is written by typst-press, which replaces it on every run.\n";

/// What a run made.
#[derive(Clone, Debug)]
pub struct Outcome {
    pub name: String,
    pub counts: Counts,
    pub warnings: Vec<Warning>,
    pub epub: Option<EpubOutcome>,
    pub markdown: Option<MarkdownOutcome>,
    pub highlighted: Option<Highlighted>,
    pub seconds: f64,
}

/// What highlighting did: the code blocks highlighted, and those left
/// plain by their language.
#[derive(Clone, Debug, Default)]
pub struct Highlighted {
    pub blocks: usize,
    pub plain: BTreeMap<String, usize>,
}

/// The EPUB that a run wrote.
#[derive(Clone, Debug)]
pub struct EpubOutcome {
    pub path: PathBuf,
    pub size: usize,
    pub files: usize,
    pub check: epub::check::Report,
}

/// The Markdown tree that a run wrote.
#[derive(Clone, Debug)]
pub struct MarkdownOutcome {
    pub path: PathBuf,
    pub files: usize,
    pub code_links: usize,
}

/// Seconds since 1970 from `YYYY-MM-DD`, `YYYY-MM-DDTHH:MM:SSZ`, or a
/// number of seconds.
pub fn parse_time(text: &str) -> Option<i64> {
    let text = text.trim();
    if !text.is_empty() && text.chars().all(|c| c.is_ascii_digit()) {
        return text.parse().ok();
    }
    let (date, time) = match text.split_once('T') {
        Some((date, time)) => (date, Some(time.strip_suffix('Z')?)),
        None => (text, None),
    };
    let numbers = |part: &str, separator: char, count: usize| -> Option<Vec<u32>> {
        let numbers: Vec<u32> = part
            .split(separator)
            .map(|n| n.parse().ok())
            .collect::<Option<Vec<u32>>>()?;
        (numbers.len() == count).then_some(numbers)
    };
    let date = numbers(date, '-', 3)?;
    let time = match time {
        Some(time) => numbers(time, ':', 3)?,
        None => vec![0, 0, 0],
    };
    let valid = (1..=12).contains(&date[1])
        && (1..=31).contains(&date[2])
        && time[0] < 24
        && time[1] < 60
        && time[2] < 61;
    valid.then(|| {
        zip::days_from_civil(i64::from(date[0]), date[1], date[2]) * 86_400
            + i64::from(time[0]) * 3600
            + i64::from(time[1]) * 60
            + i64::from(time[2])
    })
}

/// The time of the book: the command line's, else `SOURCE_DATE_EPOCH`, else
/// the configuration's `modified`, else its `date`, else 1980.
fn modified(command_line: Option<&str>, metadata: &config::Metadata) -> Result<Timestamp> {
    let environment = std::env::var(SOURCE_DATE_EPOCH).ok();
    let (source, value) = [
        ("--modified", command_line.map(str::to_owned)),
        (SOURCE_DATE_EPOCH, environment),
        ("modified", metadata.modified.clone()),
        // A date of publication gives the time only when it is a whole date
        (
            "date",
            metadata
                .date
                .clone()
                .filter(|date| parse_time(date).is_some()),
        ),
    ]
    .into_iter()
    .find_map(|(source, value)| value.map(|value| (source, value)))
    .unwrap_or(("default", DEFAULT_MODIFIED.to_owned()));
    parse_time(&value).map(Timestamp::from_unix).ok_or_else(|| {
        Error::Config(format!(
            "{source} is not a date (YYYY-MM-DD or YYYY-MM-DDTHH:MM:SSZ): {value}"
        ))
    })
}

/// Whether a date is one that `dc:date` takes: `YYYY`, `YYYY-MM`,
/// `YYYY-MM-DD`, or a full time (`YYYY-MM-DDTHH:MM:SSZ`).
pub fn is_publication_date(date: &str) -> bool {
    let parts: Vec<&str> = date.split('-').collect();
    let digits = |part: &str, length: usize| {
        part.len() == length && part.chars().all(|c| c.is_ascii_digit())
    };
    match parts.as_slice() {
        [year] => digits(year, 4),
        [year, month] => {
            digits(year, 4) && digits(month, 2) && parse_time(&format!("{date}-01")).is_some()
        }
        _ => parse_time(date).is_some() && digits(parts[0], 4),
    }
}

/// The texts of the elements of a class, each once, in reading order.
fn texts_of_class(book: &Book, class: &str) -> Vec<String> {
    let has = |classes: &[String]| classes.iter().any(|c| c == class);
    let texts: Vec<String> = book
        .pages
        .iter()
        .flat_map(walk_page)
        .filter_map(|visit| match visit {
            Visit::Inline(Inline::Styled {
                attrs, children, ..
            }) if has(&attrs.classes) => Some(plain_text(children)),
            Visit::Block(Block::Para { attrs, children }) if has(&attrs.classes) => {
                Some(plain_text(children))
            }
            _ => None,
        })
        .map(|text| text.split_whitespace().collect::<Vec<_>>().join(" "))
        .filter(|text| !text.is_empty())
        .collect();
    texts.iter().fold(Vec::new(), |mut unique, text| {
        if !unique.contains(text) {
            unique.push(text.clone());
        }
        unique
    })
}

/// The metadata of the package document, from the configuration and the
/// book.
fn package(settings: &config::Book, book: &Book, modified: Timestamp) -> (Package, Vec<Warning>) {
    let metadata = &settings.metadata;
    let authors = metadata.authors.clone().unwrap_or_else(|| {
        metadata
            .authors_class
            .as_deref()
            .map(|class| texts_of_class(book, class))
            .unwrap_or_default()
    });
    let identifier = metadata.identifier.clone();
    let warnings: Vec<Warning> = [
        identifier.is_none().then(|| {
            Warning::new(
                "configuration",
                format!(
                    "no identifier is given; the EPUB is identified as urn:typst-press:{}",
                    settings.name
                ),
            )
        }),
        authors
            .is_empty()
            .then(|| Warning::new("configuration", "no authors are given or found")),
    ]
    .into_iter()
    .flatten()
    .collect();
    let language = metadata
        .language
        .clone()
        .or_else(|| book.lang.clone())
        .unwrap_or_else(|| config::DEFAULT_LANGUAGE.to_owned());
    (
        Package {
            identifier: identifier.unwrap_or_else(|| format!("urn:typst-press:{}", settings.name)),
            title: metadata.title.clone().unwrap_or_else(|| book.title()),
            language,
            authors,
            translators: metadata.translators.clone(),
            publisher: metadata.publisher.clone(),
            rights: metadata.rights.clone(),
            date: metadata.date.clone(),
            description: metadata.description.clone(),
            modified,
        },
        warnings,
    )
}

/// The counts of the content of a book.
fn content_counts(book: &Book) -> Counts {
    book.pages.iter().flat_map(walk_page).fold(
        Counts {
            documents: book.pages.len(),
            ..Counts::default()
        },
        |counts, visit| match visit {
            Visit::Block(Block::Heading { .. }) => Counts {
                headings: counts.headings + 1,
                ..counts
            },
            Visit::Block(Block::CodeBlock(code)) => {
                let links = code
                    .marks
                    .iter()
                    .filter(|m| matches!(m.kind, MarkKind::Link(_)))
                    .count();
                Counts {
                    code_blocks: counts.code_blocks + 1,
                    code_blocks_with_links: counts.code_blocks_with_links + usize::from(links > 0),
                    code_links: counts.code_links + links,
                    code_anchors: counts.code_anchors + code.marks.len() - links,
                    ..counts
                }
            }
            Visit::Inline(Inline::Code(code)) => {
                let links = code
                    .marks
                    .iter()
                    .filter(|m| matches!(m.kind, MarkKind::Link(_)))
                    .count();
                Counts {
                    code_links: counts.code_links + links,
                    code_anchors: counts.code_anchors + code.marks.len() - links,
                    ..counts
                }
            }
            Visit::Note(_) => Counts {
                notes: counts.notes + 1,
                ..counts
            },
            _ => counts,
        },
    )
}

/// Writes a file through a temporary file beside it.
fn write_file(path: &Path, bytes: &[u8]) -> Result<()> {
    if let Some(parent) = path
        .parent()
        .filter(|parent| !parent.as_os_str().is_empty())
    {
        std::fs::create_dir_all(parent).map_err(|error| Error::io(parent, error))?;
    }
    let temporary = path.with_extension("tmp-typst-press");
    std::fs::write(&temporary, bytes).map_err(|error| Error::io(&temporary, error))?;
    std::fs::rename(&temporary, path).map_err(|error| Error::io(path, error))
}

/// Writes a Markdown tree, replacing the tree that an earlier run wrote. A
/// directory that typst-press did not write is left alone.
fn write_tree(root: &Path, files: &[(String, Vec<u8>)]) -> Result<()> {
    let marker = root.join(TREE_MARKER);
    if root.exists() {
        let empty = std::fs::read_dir(root)
            .map_err(|error| Error::io(root, error))?
            .next()
            .is_none();
        if !empty && !marker.exists() {
            return Err(Error::Input(format!(
                "{} exists and was not written by typst-press (it has no {TREE_MARKER}); remove it or choose another directory",
                root.display()
            )));
        }
        std::fs::remove_dir_all(root).map_err(|error| Error::io(root, error))?;
    }
    let paths: HashSet<&str> = files.iter().map(|(path, _)| path.as_str()).collect();
    debug_assert_eq!(paths.len(), files.len());
    std::iter::once((TREE_MARKER, MARKER_TEXT.as_bytes()))
        .chain(
            files
                .iter()
                .map(|(path, bytes)| (path.as_str(), bytes.as_slice())),
        )
        .try_for_each(|(path, bytes)| {
            let target = root.join(path);
            if let Some(parent) = target.parent() {
                std::fs::create_dir_all(parent).map_err(|error| Error::io(parent, error))?;
            }
            std::fs::write(&target, bytes).map_err(|error| Error::io(&target, error))
        })
}

/// The stylesheet of a book: the default, its files, its rules, and the
/// rules of the fonts that the configuration names (none without them).
fn stylesheet(settings: &config::Book) -> Result<String> {
    let files = settings
        .stylesheets
        .iter()
        .map(|path| std::fs::read_to_string(path).map_err(|error| Error::io(path, error)))
        .collect::<Result<Vec<_>>>()?;
    let stylesheet = std::iter::once(epub::DEFAULT_STYLESHEET.to_owned())
        .chain(files)
        .chain(settings.css.clone())
        .collect::<Vec<_>>()
        .join("\n");
    Ok(
        match fonts::rules(&settings.fonts, &stylesheet).map_err(Error::Config)? {
            Some(rules) => [stylesheet, rules].join("\n"),
            None => stylesheet,
        },
    )
}

/// Highlights the code of a book, when the feature is built in and the
/// book asks for it.
#[cfg(feature = "highlight")]
fn highlight(settings: &config::Book, book: Book) -> Result<(Book, Option<Highlighted>)> {
    if settings.highlight {
        crate::highlight::apply(&book, &settings.syntaxes).map(|(book, report)| {
            (
                book,
                Some(Highlighted {
                    blocks: report.highlighted,
                    plain: report.plain,
                }),
            )
        })
    } else {
        Ok((book, None))
    }
}

#[cfg(not(feature = "highlight"))]
fn highlight(_: &config::Book, book: Book) -> Result<(Book, Option<Highlighted>)> {
    Ok((book, None))
}

/// The SVG images in `currentColor` that stay `<img>` in the EPUB, each with
/// why, at the first page that shows it.
fn figure_warnings(book: &Book, images: &Images) -> Vec<Warning> {
    let first_page = |file: &ImageFile| {
        book.pages
            .iter()
            .find(|page| {
                images_of(&walk_page(page)).iter().any(|image| {
                    images
                        .lookup(&page.path, &image.src)
                        .is_ok_and(|found| found.name == file.name)
                })
            })
            .map_or_else(|| "images".to_owned(), |page| page.path.clone())
    };
    images
        .files
        .iter()
        .filter_map(|file| match epub::figure_of(file) {
            Inlining::Image(Some(problem)) => Some(Warning::new(
                first_page(file),
                format!(
                    "{} draws in currentColor but stays an <img> in the EPUB, as {problem}",
                    file.name
                ),
            )),
            _ => None,
        })
        .collect()
}

/// Makes the outputs of a book.
pub fn run(settings: &config::Book, modified_override: Option<&str>) -> Result<Outcome> {
    let started = Instant::now();
    let input = input::read(&settings.input, &settings.entry)?;
    let book = book::assemble(
        &input,
        book::Options {
            classes: &settings.classes,
            pages: settings.pages.as_deref(),
            split_depth: settings.split_depth,
        },
    );
    let (book, highlighted) = highlight(settings, book)?;
    let images = Images::collect(&book.pages, &|path| input.read_file(path));
    let (link_counts, link_warnings) = book.check_links();
    let time = modified(modified_override, &settings.metadata)?;
    if let Some(date) = settings
        .metadata
        .date
        .as_deref()
        .filter(|date| !is_publication_date(date))
    {
        return Err(Error::Config(format!(
            "date is not YYYY, YYYY-MM, YYYY-MM-DD, or YYYY-MM-DDTHH:MM:SSZ: {date}"
        )));
    }
    let (package, package_warnings) = package(settings, &book, time);
    let counts = Counts {
        links_internal: link_counts.links_internal,
        links_external: link_counts.links_external,
        links_to_page: link_counts.links_to_page,
        links_dropped: link_counts.links_dropped,
        images: images.files.len(),
        image_references: images.source_count(),
        ..content_counts(&book)
    };
    let image_warnings = images
        .problems()
        .into_iter()
        .map(|problem| Warning::new("images", problem));
    let figure_warnings = if settings.epub.is_some() {
        figure_warnings(&book, &images)
    } else {
        Vec::new()
    };
    let epub = settings
        .epub
        .as_ref()
        .map(|path| -> Result<EpubOutcome> {
            let cover = settings
                .cover
                .as_deref()
                .map(epub::cover::read)
                .transpose()?;
            let stylesheet = stylesheet(settings)?;
            let built = epub::build(
                &book,
                &images,
                &epub::Options {
                    package: &package,
                    cover: cover.as_ref(),
                    stylesheet: &stylesheet,
                    toc_depth: settings.toc_depth,
                },
            )?;
            write_file(path, &built.bytes)?;
            Ok(EpubOutcome {
                path: path.clone(),
                size: built.bytes.len(),
                files: built.files,
                check: built.check,
            })
        })
        .transpose()?;
    let markdown = settings
        .markdown
        .as_ref()
        .map(|path| -> Result<MarkdownOutcome> {
            let tree = markdown::build(
                &book,
                &images,
                &markdown::Options {
                    title: &package.title,
                    toc: &settings.markdown_toc,
                },
            );
            write_tree(path, &tree.files)?;
            Ok(MarkdownOutcome {
                path: path.clone(),
                files: tree.files.len(),
                code_links: tree.code_links,
            })
        })
        .transpose()?;
    let warnings = book
        .warnings
        .iter()
        .cloned()
        .chain(link_warnings)
        .chain(image_warnings)
        .chain(figure_warnings)
        .chain(package_warnings)
        .collect();
    Ok(Outcome {
        name: settings.name.clone(),
        counts,
        warnings,
        epub,
        markdown,
        highlighted,
        seconds: started.elapsed().as_secs_f64(),
    })
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn figures_that_stay_images_are_told() {
        use crate::classes::Classes;
        use crate::input::{Input, Kind};
        use base64::Engine as _;
        let uri = |svg: &str| {
            format!(
                "data:image/svg+xml;base64,{}",
                base64::engine::general_purpose::STANDARD.encode(svg)
            )
        };
        let styled = uri(
            "<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 1 1\">\
             <path style=\"stroke: currentColor\" fill=\"currentColor\"/></svg>",
        );
        let plain = uri("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 1 1\"/>");
        let html = format!(
            "<title>T</title><h1>T</h1><p><img src=\"{plain}\" alt=\"\"><img src=\"{styled}\" alt=\"\"></p>"
        );
        let input = Input {
            kind: Kind::Bundle,
            root: PathBuf::from("."),
            entry: "index.html".into(),
            documents: vec![("index.html".into(), crate::dom::parse(&html))],
        };
        let book = book::assemble(
            &input,
            book::Options {
                classes: &Classes::default(),
                pages: None,
                split_depth: 1,
            },
        );
        let images = Images::collect(&book.pages, &|_| None);
        assert_eq!(
            figure_warnings(&book, &images),
            vec![Warning::new(
                "index.html",
                "img-002.svg draws in currentColor but stays an <img> in the EPUB, \
                 as its <path> has style"
            )]
        );
    }

    #[test]
    fn times_are_parsed() {
        assert_eq!(parse_time("1980-01-01T00:00:00Z"), Some(315_532_800));
        assert_eq!(parse_time("2025-12-22"), Some(1_766_361_600));
        assert_eq!(parse_time("1766361600"), Some(1_766_361_600));
        assert_eq!(parse_time("2025-13-01"), None);
        assert_eq!(parse_time("yesterday"), None);
        assert!(is_publication_date("2025"));
        assert!(is_publication_date("2025-12"));
        assert!(is_publication_date("2025-12-22"));
        assert!(is_publication_date("2025-12-22T00:00:00Z"));
        assert!(!is_publication_date("2025-13"));
        assert!(!is_publication_date("22.12.2025"));
        assert!(!is_publication_date("1766361600"));
    }

    #[test]
    fn the_fonts_end_the_stylesheet() {
        let file = config::parse(
            "[defaults]\ncss = \".kw { font-family: monospace; }\"\n\
             [[books]]\nname = \"b\"\ninput = \"x\"\n",
        )
        .unwrap();
        let book =
            &config::books(&file, &[], &config::Settings::default(), Path::new(".")).unwrap()[0];
        // Without fonts, the stylesheet is the default's and the book's
        let plain = stylesheet(book).unwrap();
        assert_eq!(
            plain,
            format!(
                "{}\n.kw {{ font-family: monospace; }}",
                epub::DEFAULT_STYLESHEET
            )
        );
        let with_fonts = stylesheet(&config::Book {
            fonts: fonts::Fonts {
                text: None,
                code: Some("\"D2Coding\", monospace".into()),
            },
            ..book.clone()
        })
        .unwrap();
        assert_eq!(
            with_fonts.strip_prefix(&plain),
            Some(
                "\n/* The fonts that the configuration names (typst-press) */\n\n\
                 code, pre, kbd, samp, .kw {\n    font-family: \"D2Coding\", monospace;\n}\n"
            )
        );
    }
}

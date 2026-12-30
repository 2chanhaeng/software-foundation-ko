//! Writing a book as a tree of GitHub-flavoured Markdown files.
//!
//! Each page becomes one `.md` file at its path in the input
//! (`lf/Basics.html` becomes `lf/Basics.md`), its images files under
//! `images/`, and a table of contents (`SUMMARY.md` unless configured) lists
//! the pages in reading order. Links between pages lead to the `.md` files
//! and the anchors (`<a id>`) that the writer puts at every id.

use std::collections::HashMap;

use crate::book::{Book, OutlineNode, Resolved};
use crate::images::Images;
use crate::links;
use crate::model::{Href, MarkKind, Visit, walk_page};
use crate::writers::{heading_shift, markdown};

/// The directory of the images, from the top of the tree.
pub const IMAGE_DIRECTORY: &str = "images";
/// The extension of Markdown files.
pub const MARKDOWN_EXTENSION: &str = "md";

/// What a tree is made with.
#[derive(Clone, Copy, Debug)]
pub struct Options<'a> {
    pub title: &'a str,
    /// The name of the table of contents.
    pub toc: &'a str,
}

/// A written tree: its files by their paths, and what it could not keep.
#[derive(Clone, Debug, Default)]
pub struct Tree {
    pub files: Vec<(String, Vec<u8>)>,
    /// Links inside code, which Markdown cannot keep.
    pub code_links: usize,
}

/// The path of a page's file: the input's path with `.md`.
fn page_path(page: &str) -> String {
    let stem = page
        .strip_suffix(".html")
        .or_else(|| page.strip_suffix(".htm"))
        .unwrap_or(page);
    format!("{stem}.{MARKDOWN_EXTENSION}")
}

/// The paths of the pages' files, each different, none the table of
/// contents.
fn page_paths(book: &Book, toc: &str) -> Vec<String> {
    book.pages
        .iter()
        .enumerate()
        .fold(Vec::new(), |mut paths: Vec<String>, (index, page)| {
            let path = page_path(&page.path);
            let taken = path.eq_ignore_ascii_case(toc)
                || paths.iter().any(|other| other.eq_ignore_ascii_case(&path));
            paths.push(if taken {
                format!("page-{:04}.{MARKDOWN_EXTENSION}", index + 1)
            } else {
                path
            });
            paths
        })
}

/// One page as Markdown.
fn page(book: &Book, images: &Images, paths: &[String], index: usize) -> String {
    let page = &book.pages[index];
    let from = &paths[index];
    let link = |href: &Href| match book.resolve(href) {
        Resolved::External(address) => Some(address.to_owned()),
        Resolved::Page { page, fragment } => Some(links::link(&paths[page], fragment, from)),
        Resolved::Text => None,
    };
    let image = |src: &str| {
        images
            .lookup(&page.path, src)
            .ok()
            .map(|file| links::link(&format!("{IMAGE_DIRECTORY}/{}", file.name), None, from))
    };
    let notes: HashMap<String, usize> = page
        .notes
        .iter()
        .enumerate()
        .map(|(number, note)| (note.id.clone(), number + 1))
        .collect();
    let writer = markdown::Writer {
        link: &link,
        image: &image,
        shift: heading_shift(&page.blocks),
        notes: &notes,
    };
    let text = [writer.blocks(&page.blocks), writer.notes(&page.notes)]
        .into_iter()
        .filter(|part| !part.is_empty())
        .collect::<Vec<_>>()
        .join("\n\n");
    format!("{}\n", text.trim_end())
}

/// The entries of the table of contents.
fn entries(
    book: &Book,
    paths: &[String],
    toc: &str,
    nodes: &[OutlineNode],
    depth: usize,
) -> Vec<String> {
    nodes
        .iter()
        .flat_map(|node| {
            let label = Some(node.label.trim())
                .filter(|label| !label.is_empty())
                .map_or_else(|| book.pages[node.page].title.clone(), str::to_owned);
            let line = format!(
                "{}- [{}]({})",
                "  ".repeat(depth),
                markdown::escape_text(&label),
                markdown::link_destination(&links::link(&paths[node.page], None, toc))
            );
            std::iter::once(line).chain(entries(book, paths, toc, &node.children, depth + 1))
        })
        .collect()
}

/// The table of contents.
fn contents(book: &Book, paths: &[String], options: &Options<'_>) -> String {
    let first = format!(
        "- [{}]({})",
        markdown::escape_text(&book.pages[0].title),
        markdown::link_destination(&links::link(&paths[0], None, options.toc))
    );
    let lines: Vec<String> = std::iter::once(first)
        .chain(entries(book, paths, options.toc, &book.outline, 0))
        .collect();
    format!(
        "# {}\n\n{}\n",
        markdown::escape_text(options.title),
        lines.join("\n")
    )
}

/// Writes a book as Markdown files.
pub fn build(book: &Book, images: &Images, options: &Options<'_>) -> Tree {
    if book.pages.is_empty() {
        return Tree::default();
    }
    let paths = page_paths(book, options.toc);
    let pages = (0..book.pages.len()).map(|index| {
        (
            paths[index].clone(),
            page(book, images, &paths, index).into_bytes(),
        )
    });
    let image_files = images.files.iter().map(|file| {
        (
            format!("{IMAGE_DIRECTORY}/{}", file.name),
            file.bytes.clone(),
        )
    });
    let code_links = book
        .pages
        .iter()
        .flat_map(walk_page)
        .filter_map(|visit| match visit {
            Visit::Block(crate::model::Block::CodeBlock(code))
            | Visit::Inline(crate::model::Inline::Code(code)) => Some(
                code.marks
                    .iter()
                    .filter(|mark| matches!(mark.kind, MarkKind::Link(_)))
                    .count(),
            ),
            _ => None,
        })
        .sum();
    Tree {
        files: std::iter::once((
            options.toc.to_owned(),
            contents(book, &paths, options).into_bytes(),
        ))
        .chain(pages)
        .chain(image_files)
        .collect(),
        code_links,
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn paths_mirror_the_input() {
        assert_eq!(page_path("lf/Basics.html"), "lf/Basics.md");
        assert_eq!(page_path("index.html"), "index.md");
    }
}

//! A book: its pages in reading order, its outline, and its links.
//!
//! The reading order and the outline come from the table of contents of the
//! entry document (`nav[role=doc-toc]`, which Typst's `outline()` writes): the
//! entry first, then every page its entries lead to, depth first, each once.
//! Entries with entries of other pages below them are parts (the volumes of
//! a combined edition), which the outputs keep as the top level of their
//! navigation. A single HTML file is split into pages at the headings that
//! its table of contents leads to, and each page takes the footnotes it
//! refers to.
//!
//! Each page then has its ids made unique (XHTML allows an id once per
//! document; later repeats are dropped, so links lead to the first, as in
//! verso-press), and every link is resolved: to a page and an id on it, to a
//! page when the id is missing (with a warning), or to nothing (the link
//! becomes text, with a warning).

use std::collections::{HashMap, HashSet};

use crate::classes::Classes;
use crate::dom::Document;
use crate::input::{Input, Kind};
use crate::model::{
    Block, Contents, ContentsEntry, Href, Inline, Page, Target, Visit, defined_ids, issues, links,
    plain_text, walk_blocks, walk_page,
};
use crate::reader::Reader;
use crate::report::{Counts, Warning};
use crate::rewrite::{self, Rewrite};

/// The path of the first page of a single file that is split.
pub const FRONT_PAGE: &str = "index.html";

/// A page in the outline, with the pages below it.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct OutlineNode {
    pub page: usize,
    pub label: String,
    pub children: Vec<OutlineNode>,
}

/// A book ready to be written.
#[derive(Clone, Debug)]
pub struct Book {
    /// The pages in reading order; the entry page first.
    pub pages: Vec<Page>,
    /// The pages after the entry page, as the table of contents nests them.
    pub outline: Vec<OutlineNode>,
    /// The ids of each page.
    pub ids: Vec<HashSet<String>>,
    /// The index of each page by its path.
    pub index: HashMap<String, usize>,
    /// The `lang` of the entry document.
    pub lang: Option<String>,
    /// The `<title>` of the entry document.
    pub title: Option<String>,
    pub warnings: Vec<Warning>,
}

/// Where a link of the book leads.
#[derive(Clone, Debug, PartialEq, Eq)]
pub enum Resolved<'a> {
    External(&'a str),
    Page {
        page: usize,
        fragment: Option<&'a str>,
    },
    /// Nowhere: the link becomes text.
    Text,
}

/// The first table of contents in blocks (at any depth).
fn first_contents(blocks: &[Block]) -> Option<&Contents> {
    walk_blocks(blocks)
        .into_iter()
        .find_map(|visit| match visit {
            Visit::Block(Block::Contents(contents)) => Some(contents),
            _ => None,
        })
}

/// The entries of a table of contents down to a depth (1: the top level
/// only), depth first.
fn flat_entries(entries: &[ContentsEntry], depth: u8) -> Vec<&ContentsEntry> {
    if depth == 0 {
        return Vec::new();
    }
    entries
        .iter()
        .flat_map(|entry| std::iter::once(entry).chain(flat_entries(&entry.children, depth - 1)))
        .collect()
}

/// The text of a heading, if a block is one.
fn heading_text(block: &Block) -> Option<String> {
    match block {
        Block::Heading { children, .. } => Some(plain_text(children).trim().to_owned()),
        _ => None,
    }
}

/// A page from a parsed document: its blocks, with the footnotes at its top
/// level moved out of them.
fn read_page(path: &str, document: &Document, classes: &Classes) -> Page {
    let blocks = Reader {
        page: path,
        classes,
    }
    .blocks(&document.body);
    let (notes, blocks): (Vec<Block>, Vec<Block>) = blocks
        .into_iter()
        .partition(|block| matches!(block, Block::Notes(_)));
    let title = document
        .title
        .clone()
        .filter(|title| !title.is_empty())
        .or_else(|| blocks.iter().find_map(heading_text))
        .unwrap_or_else(|| path.to_owned());
    Page {
        path: path.to_owned(),
        title,
        lang: document.lang.clone(),
        blocks,
        notes: notes
            .into_iter()
            .flat_map(|block| match block {
                Block::Notes(notes) => notes,
                _ => Vec::new(),
            })
            .collect(),
    }
}

/// The ids of the notes that blocks refer to, in order.
fn note_refs(blocks: &[Block]) -> Vec<String> {
    walk_blocks(blocks)
        .into_iter()
        .filter_map(|visit| match visit {
            Visit::Inline(Inline::NoteRef { note, .. }) => Some(note.clone()),
            _ => None,
        })
        .collect()
}

/// Points the links of a split file to the pages that hold their ids.
struct Retarget<'a> {
    file: &'a str,
    owner: &'a HashMap<String, String>,
}

impl Rewrite for Retarget<'_> {
    fn href(&mut self, href: &Href) -> Href {
        match href {
            Href::Internal(target) if target.page == self.file => Href::Internal(Target {
                page: target
                    .fragment
                    .as_ref()
                    .and_then(|fragment| self.owner.get(fragment))
                    .cloned()
                    .unwrap_or_else(|| FRONT_PAGE.to_owned()),
                fragment: target.fragment.clone(),
            }),
            other => other.clone(),
        }
    }
}

/// Splits the page of a single file at the headings that the first levels
/// of its table of contents lead to (`depth` of them).
fn split(page: Page, depth: u8) -> Vec<Page> {
    let targets: HashSet<String> = first_contents(&page.blocks)
        .map(|contents| {
            flat_entries(&contents.entries, depth)
                .into_iter()
                .filter_map(|entry| match &entry.href {
                    Href::Internal(target) if target.page == page.path => target.fragment.clone(),
                    _ => None,
                })
                .collect()
        })
        .unwrap_or_default();
    let starts: Vec<usize> = page
        .blocks
        .iter()
        .enumerate()
        .filter_map(|(index, block)| match block {
            Block::Heading { attrs, .. }
                if attrs.id.as_ref().is_some_and(|id| targets.contains(id)) =>
            {
                Some(index)
            }
            _ => None,
        })
        .collect();
    let bounds: Vec<(usize, usize)> = std::iter::once(0)
        .chain(starts.iter().copied())
        .zip(
            starts
                .iter()
                .copied()
                .chain(std::iter::once(page.blocks.len())),
        )
        .filter(|(start, end)| start < end || *start == 0)
        .collect();
    let parts: Vec<(String, String, Vec<Block>)> = bounds
        .iter()
        .map(|&(start, end)| {
            let blocks = page.blocks[start..end].to_vec();
            let (path, title) = match blocks.first() {
                Some(Block::Heading { attrs, .. }) if start > 0 => (
                    format!("{}.html", attrs.id.clone().unwrap_or_default()),
                    heading_text(&blocks[0]).unwrap_or_default(),
                ),
                _ => (FRONT_PAGE.to_owned(), page.title.clone()),
            };
            (path, title, blocks)
        })
        .collect();
    let referenced: Vec<Vec<String>> = parts.iter().map(|(_, _, b)| note_refs(b)).collect();
    let notes_of = |index: usize| {
        let own = &referenced[index];
        page.notes
            .iter()
            .filter(|note| {
                own.contains(&note.id)
                    || (index == 0 && !referenced.iter().any(|refs| refs.contains(&note.id)))
            })
            .cloned()
            .collect::<Vec<_>>()
    };
    let pieces: Vec<Page> = parts
        .into_iter()
        .enumerate()
        .map(|(index, (path, title, blocks))| Page {
            path,
            title,
            lang: page.lang.clone(),
            blocks,
            notes: notes_of(index),
        })
        .collect();
    let owner: HashMap<String, String> = pieces
        .iter()
        .flat_map(|piece| {
            defined_ids(&walk_page(piece))
                .into_iter()
                .map(|id| (id.to_owned(), piece.path.clone()))
                .collect::<Vec<_>>()
        })
        .collect();
    let mut retarget = Retarget {
        file: &page.path,
        owner: &owner,
    };
    pieces
        .iter()
        .map(|piece| rewrite::page(piece, &mut retarget))
        .collect()
}

/// Drops the ids that repeat on a page, keeping the first.
struct Unique {
    seen: HashSet<String>,
    repeated: Vec<String>,
}

impl Rewrite for Unique {
    fn id(&mut self, id: &str) -> Option<String> {
        if self.seen.insert(id.to_owned()) {
            Some(id.to_owned())
        } else {
            self.repeated.push(id.to_owned());
            None
        }
    }
}

/// A page whose ids are unique, and the ids that were dropped.
fn unique_ids(page: &Page) -> (Page, Vec<String>) {
    let mut unique = Unique {
        seen: HashSet::new(),
        repeated: Vec::new(),
    };
    let page = rewrite::page(page, &mut unique);
    (page, unique.repeated)
}

/// The label of an entry of a table of contents: its number and title.
fn entry_label(entry: &ContentsEntry) -> String {
    let title = plain_text(&entry.title).trim().to_owned();
    match &entry.number {
        Some(number) => format!("{number} {title}"),
        None => title,
    }
}

/// The outline below a page from entries of a table of contents, each page
/// once (entries that lead into a page already listed are its sections).
fn outline(
    entries: &[ContentsEntry],
    parent: Option<usize>,
    index: &HashMap<String, usize>,
    seen: HashSet<usize>,
) -> (Vec<OutlineNode>, HashSet<usize>) {
    entries
        .iter()
        .fold((Vec::new(), seen), |(mut nodes, seen), entry| {
            let page = match &entry.href {
                Href::Internal(target) => index.get(&target.page).copied(),
                _ => None,
            };
            match page {
                Some(page) if Some(page) != parent && !seen.contains(&page) => {
                    let seen = seen.into_iter().chain(std::iter::once(page)).collect();
                    let (children, seen) = outline(&entry.children, Some(page), index, seen);
                    nodes.push(OutlineNode {
                        page,
                        label: entry_label(entry),
                        children,
                    });
                    (nodes, seen)
                }
                _ => {
                    let (children, seen) = outline(&entry.children, parent, index, seen);
                    nodes.extend(children);
                    (nodes, seen)
                }
            }
        })
}

/// The pages of an outline, depth first.
pub fn outline_pages(nodes: &[OutlineNode]) -> Vec<usize> {
    nodes
        .iter()
        .flat_map(|node| std::iter::once(node.page).chain(outline_pages(&node.children)))
        .collect()
}

/// Renumbers the pages of an outline by a new order.
fn renumber(nodes: &[OutlineNode], new: &HashMap<usize, usize>) -> Vec<OutlineNode> {
    nodes
        .iter()
        .map(|node| OutlineNode {
            page: new[&node.page],
            label: node.label.clone(),
            children: renumber(&node.children, new),
        })
        .collect()
}

/// Puts the pages in reading order and finds their outline.
fn order(
    pages: Vec<Page>,
    entry: &str,
    explicit: Option<&[String]>,
) -> (Vec<Page>, Vec<OutlineNode>, Vec<Warning>) {
    let index: HashMap<String, usize> = pages
        .iter()
        .enumerate()
        .map(|(i, page)| (page.path.clone(), i))
        .collect();
    let first = index.get(entry).copied().unwrap_or(0);
    let (nodes, warnings) = match explicit {
        Some(paths) => {
            let (found, missing): (Vec<&String>, Vec<&String>) =
                paths.iter().partition(|path| index.contains_key(*path));
            let nodes = found
                .into_iter()
                .map(|path| OutlineNode {
                    page: index[path],
                    label: pages[index[path]].title.clone(),
                    children: Vec::new(),
                })
                .collect();
            let warnings = missing
                .into_iter()
                .map(|path| {
                    Warning::new(
                        "configuration",
                        format!("pages lists {path}, which the input lacks"),
                    )
                })
                .collect();
            (nodes, warnings)
        }
        None => {
            let contents = first_contents(&pages[first].blocks);
            let entries = contents.map(|c| c.entries.as_slice()).unwrap_or_default();
            let (nodes, _) = outline(entries, Some(first), &index, HashSet::from([first]));
            let warnings = if contents.is_none() && pages.len() > 1 {
                vec![Warning::new(
                    entry,
                    "the entry document has no table of contents (nav[role=doc-toc]); the pages follow in the order of their paths",
                )]
            } else {
                Vec::new()
            };
            (nodes, warnings)
        }
    };
    let listed: HashSet<usize> = outline_pages(&nodes).into_iter().collect();
    let extra: Vec<OutlineNode> = (0..pages.len())
        .filter(|page| *page != first && !listed.contains(page))
        .map(|page| OutlineNode {
            page,
            label: pages[page].title.clone(),
            children: Vec::new(),
        })
        .collect();
    let extra_warnings: Vec<Warning> = extra
        .iter()
        .map(|node| {
            Warning::new(
                pages[node.page].path.clone(),
                "the page is not in the table of contents; it is put at the end",
            )
        })
        .collect();
    let nodes: Vec<OutlineNode> = nodes.into_iter().chain(extra.iter().cloned()).collect();
    let sequence: Vec<usize> = std::iter::once(first)
        .chain(outline_pages(&nodes))
        .collect();
    let new: HashMap<usize, usize> = sequence
        .iter()
        .enumerate()
        .map(|(new, old)| (*old, new))
        .collect();
    let mut slots: Vec<Option<Page>> = pages.into_iter().map(Some).collect();
    let ordered = sequence
        .iter()
        .filter_map(|old| slots[*old].take())
        .collect();
    (
        ordered,
        renumber(&nodes, &new),
        warnings.into_iter().chain(extra_warnings).collect(),
    )
}

/// What the book's settings say about reading it.
#[derive(Clone, Copy, Debug)]
pub struct Options<'a> {
    pub classes: &'a Classes,
    pub pages: Option<&'a [String]>,
    /// How many levels of the table of contents start pages, when a single
    /// file is split.
    pub split_depth: u8,
}

/// Reads the pages of the input into a book.
pub fn assemble(input: &Input, options: Options<'_>) -> Book {
    let read: Vec<Page> = input
        .documents
        .iter()
        .map(|(path, document)| read_page(path, document, options.classes))
        .collect();
    let (pages, entry) = match input.kind {
        Kind::Bundle => (read, input.entry.clone()),
        Kind::Single => (
            read.into_iter()
                .flat_map(|page| split(page, options.split_depth))
                .collect(),
            FRONT_PAGE.to_owned(),
        ),
    };
    let entry_document = input
        .documents
        .iter()
        .find(|(path, _)| *path == input.entry)
        .map(|(_, document)| document);
    let (pages, outline, order_warnings) = order(pages, &entry, options.pages);
    let (pages, repeated): (Vec<Page>, Vec<Vec<String>>) = pages.iter().map(unique_ids).unzip();
    let repeat_warnings = pages.iter().zip(&repeated).flat_map(|(page, ids)| {
        ids.iter().map(|id| {
            Warning::new(
                page.path.clone(),
                format!("the id {id} repeats on the page; links lead to its first element"),
            )
        })
    });
    let content_warnings = pages.iter().flat_map(|page| {
        issues(&walk_page(page))
            .into_iter()
            .map(|issue| Warning::new(page.path.clone(), issue))
    });
    let warnings = order_warnings
        .into_iter()
        .chain(repeat_warnings)
        .chain(content_warnings)
        .collect();
    let ids = pages
        .iter()
        .map(|page| {
            defined_ids(&walk_page(page))
                .into_iter()
                .map(str::to_owned)
                .collect()
        })
        .collect();
    let index = pages
        .iter()
        .enumerate()
        .map(|(i, page)| (page.path.clone(), i))
        .collect();
    Book {
        pages,
        outline,
        ids,
        index,
        lang: entry_document.and_then(|document| document.lang.clone()),
        title: entry_document.and_then(|document| document.title.clone()),
        warnings,
    }
}

impl Book {
    /// Where a link leads.
    pub fn resolve<'a>(&self, href: &'a Href) -> Resolved<'a> {
        match href {
            Href::External(address) => Resolved::External(address),
            Href::Broken(_) => Resolved::Text,
            Href::Internal(target) => match self.index.get(&target.page) {
                Some(&page) => Resolved::Page {
                    page,
                    fragment: target
                        .fragment
                        .as_deref()
                        .filter(|fragment| self.ids[page].contains(*fragment)),
                },
                None => Resolved::Text,
            },
        }
    }

    /// The warnings about the links of the book, and their counts.
    pub fn check_links(&self) -> (Counts, Vec<Warning>) {
        self.pages
            .iter()
            .flat_map(|page| {
                links(&walk_page(page))
                    .into_iter()
                    .map(|href| (page.path.clone(), href.clone()))
                    .collect::<Vec<_>>()
            })
            .fold(
                (Counts::default(), Vec::new()),
                |(counts, mut warnings), (place, href)| {
                    let counts =
                        match (&href, self.resolve(&href)) {
                            (_, Resolved::External(_)) => Counts {
                                links_external: counts.links_external + 1,
                                ..counts
                            },
                            (Href::Internal(target), Resolved::Page { fragment, .. }) => {
                                let missing = target.fragment.is_some() && fragment.is_none();
                                if missing {
                                    warnings.push(Warning::new(
                                place,
                                format!(
                                    "link to a missing id, which leads to its page instead: {}#{}",
                                    target.page,
                                    target.fragment.as_deref().unwrap_or_default()
                                ),
                            ));
                                }
                                Counts {
                                    links_internal: counts.links_internal + 1,
                                    links_to_page: counts.links_to_page + usize::from(missing),
                                    ..counts
                                }
                            }
                            (href, _) => {
                                let shown = match href {
                                    Href::Internal(target) => format!(
                                        "{}{}",
                                        target.page,
                                        target
                                            .fragment
                                            .as_ref()
                                            .map(|f| format!("#{f}"))
                                            .unwrap_or_default()
                                    ),
                                    Href::Broken(raw) | Href::External(raw) => raw.clone(),
                                };
                                warnings.push(Warning::new(
                            place,
                            format!("link that leads to no page of the book becomes text: {shown}"),
                        ));
                                Counts {
                                    links_dropped: counts.links_dropped + 1,
                                    ..counts
                                }
                            }
                        };
                    (counts, warnings)
                },
            )
    }

    /// The title of the book as its input gives it: the `<title>` of the
    /// entry document, else the title of its first page.
    pub fn title(&self) -> String {
        self.title.clone().unwrap_or_else(|| {
            self.pages
                .first()
                .map(|p| p.title.clone())
                .unwrap_or_default()
        })
    }
}

/// Renames every id and every fragment of internal links.
struct Rename<'a>(&'a dyn Fn(&str) -> String);

impl Rewrite for Rename<'_> {
    fn href(&mut self, href: &Href) -> Href {
        match href {
            Href::Internal(target) => Href::Internal(Target {
                page: target.page.clone(),
                fragment: target.fragment.as_deref().map(self.0),
            }),
            other => other.clone(),
        }
    }

    fn id(&mut self, id: &str) -> Option<String> {
        Some((self.0)(id))
    }

    fn reference(&mut self, id: &str) -> String {
        (self.0)(id)
    }
}

impl Book {
    /// The book with every id renamed (and the links to them), for a format
    /// whose ids have rules of their own, such as XHTML's.
    pub fn rename_ids(&self, rename: &dyn Fn(&str) -> String) -> Book {
        let pages = self
            .pages
            .iter()
            .map(|page| rewrite::page(page, &mut Rename(rename)))
            .collect();
        let ids = self
            .ids
            .iter()
            .map(|ids| ids.iter().map(|id| rename(id)).collect())
            .collect();
        Book {
            pages,
            ids,
            ..self.clone()
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::dom;
    use std::path::PathBuf;

    fn input(kind: Kind, entry: &str, documents: &[(&str, &str)]) -> Input {
        Input {
            kind,
            root: PathBuf::from("."),
            entry: entry.to_owned(),
            documents: documents
                .iter()
                .map(|(path, html)| ((*path).to_owned(), dom::parse(html)))
                .collect(),
        }
    }

    fn assemble_simple(input: &Input) -> Book {
        assemble(
            input,
            Options {
                classes: &Classes::default(),
                pages: None,
                split_depth: 1,
            },
        )
    }

    const INDEX: &str = "<title>Book</title><nav role=\"doc-toc\"><h3>차례</h3><ol>\
        <li><div><a href=\"lf/index.html#lf\">LF</a></div><ol>\
        <li><a href=\"lf/B.html#b\"><span class=\"prefix\">1.</span> B</a>\
        <ol><li><a href=\"lf/B.html#b-1\">B1</a></li></ol></li>\
        <li><a href=\"lf/A.html#a\">A</a></li></ol></li></ol></nav>";

    #[test]
    fn bundles_are_ordered_by_their_contents() {
        let input = input(
            Kind::Bundle,
            "index.html",
            &[
                ("index.html", INDEX),
                (
                    "lf/A.html",
                    "<h3 id=\"a\">A</h3><p><a href=\"B.html#nope\">x</a></p>",
                ),
                (
                    "lf/B.html",
                    "<h3 id=\"b\">B</h3><h4 id=\"b-1\">B1</h4><p id=\"b\">dup</p>",
                ),
                ("lf/index.html", "<h2 id=\"lf\">LF</h2>"),
                ("stray.html", "<p>stray</p>"),
            ],
        );
        let book = assemble_simple(&input);
        let paths: Vec<&str> = book.pages.iter().map(|p| p.path.as_str()).collect();
        assert_eq!(
            paths,
            vec![
                "index.html",
                "lf/index.html",
                "lf/B.html",
                "lf/A.html",
                "stray.html"
            ]
        );
        assert_eq!(book.outline[0].label, "LF");
        assert_eq!(book.outline[0].children[0].label, "1. B");
        assert_eq!(book.outline[0].children[0].page, 2);
        assert_eq!(book.outline[1].page, 4);
        assert!(book.warnings.iter().any(|w| w.message.contains("repeats")));
        assert!(book.warnings.iter().any(|w| w.place == "stray.html"));
        let (counts, warnings) = book.check_links();
        assert_eq!(counts.links_to_page, 1);
        assert!(warnings[0].message.contains("lf/B.html#nope"));
    }

    #[test]
    fn single_files_are_split_by_their_contents() {
        let html = "<title>Book</title><h1>Book</h1><nav role=\"doc-toc\"><h2>차례</h2><ol>\
            <li><a href=\"#a\">A</a></li><li><a href=\"#b\">B</a></li></ol></nav>\
            <h2 id=\"a\">A</h2><p>see <a href=\"#b-x\">b</a>\
            <sup id=\"loc-1\" role=\"doc-noteref\"><a href=\"#loc-3\">1</a></sup></p>\
            <h2 id=\"b\">B</h2><p id=\"b-x\">x</p>\
            <section role=\"doc-endnotes\"><ol><li id=\"loc-3\"><sup role=\"doc-backlink\">\
            <a href=\"#loc-1\">1</a></sup>note</li></ol></section>";
        let book = assemble_simple(&input(Kind::Single, "book.html", &[("book.html", html)]));
        let paths: Vec<&str> = book.pages.iter().map(|p| p.path.as_str()).collect();
        assert_eq!(paths, vec!["index.html", "a.html", "b.html"]);
        assert_eq!(book.pages[1].notes.len(), 1);
        assert!(book.pages[2].notes.is_empty());
        let (counts, warnings) = book.check_links();
        assert!(warnings.is_empty(), "{warnings:?}");
        assert_eq!(counts.links_internal, 3);
        assert_eq!(book.title(), "Book");
    }
}

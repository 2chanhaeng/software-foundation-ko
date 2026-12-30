//! Rewriting the links and ids of the model.
//!
//! A [`Rewrite`] is asked about every link and every id, in document order,
//! and the model is rebuilt with its answers: links can be pointed elsewhere
//! (when a single file is split into pages) and ids can be dropped (when an
//! id repeats on a page, which XHTML does not allow).

use crate::model::{
    Attrs, Block, Cell, Code, CodeMark, Contents, ContentsEntry, Definition, Href, Inline,
    ListItem, MarkKind, Note, Page, Row, Table,
};

/// What a rewrite does to links and ids.
pub trait Rewrite {
    /// The new target of a link.
    fn href(&mut self, href: &Href) -> Href {
        href.clone()
    }

    /// The id to keep, or `None` to drop it.
    fn id(&mut self, id: &str) -> Option<String> {
        Some(id.to_owned())
    }

    /// A code block, after its links and ids.
    fn code_block(&mut self, code: Code) -> Code {
        code
    }

    /// An id that something refers to (the note of a reference, the
    /// reference of a note).
    fn reference(&mut self, id: &str) -> String {
        id.to_owned()
    }
}

/// A page with its links and ids rewritten.
pub fn page(page: &Page, rewrite: &mut impl Rewrite) -> Page {
    Page {
        blocks: blocks(&page.blocks, rewrite),
        notes: page.notes.iter().map(|n| note(n, rewrite)).collect(),
        ..page.clone()
    }
}

/// Blocks with their links and ids rewritten.
pub fn blocks(blocks: &[Block], rewrite: &mut impl Rewrite) -> Vec<Block> {
    blocks.iter().map(|b| block(b, rewrite)).collect()
}

/// Inline content with its links and ids rewritten.
pub fn inlines(inlines: &[Inline], rewrite: &mut impl Rewrite) -> Vec<Inline> {
    inlines.iter().filter_map(|i| inline(i, rewrite)).collect()
}

fn attrs(attrs: &Attrs, rewrite: &mut impl Rewrite) -> Attrs {
    Attrs {
        id: attrs.id.as_deref().and_then(|id| rewrite.id(id)),
        classes: attrs.classes.clone(),
    }
}

fn code(code: &Code, rewrite: &mut impl Rewrite) -> Code {
    Code {
        marks: code
            .marks
            .iter()
            .filter_map(|mark| {
                let kind = match &mark.kind {
                    MarkKind::Link(href) => MarkKind::Link(rewrite.href(href)),
                    MarkKind::Anchor(id) => MarkKind::Anchor(rewrite.id(id)?),
                };
                Some(CodeMark { kind, ..*mark })
            })
            .collect(),
        ..code.clone()
    }
}

fn note(note: &Note, rewrite: &mut impl Rewrite) -> Note {
    Note {
        id: rewrite.id(&note.id).unwrap_or_else(|| note.id.clone()),
        backref: note.backref.as_deref().map(|id| rewrite.reference(id)),
        label: note.label.clone(),
        blocks: blocks(&note.blocks, rewrite),
    }
}

fn entry(entry: &ContentsEntry, rewrite: &mut impl Rewrite) -> ContentsEntry {
    ContentsEntry {
        href: rewrite.href(&entry.href),
        number: entry.number.clone(),
        title: inlines(&entry.title, rewrite),
        children: entry
            .children
            .iter()
            .map(|e| self::entry(e, rewrite))
            .collect(),
    }
}

fn inline(node: &Inline, rewrite: &mut impl Rewrite) -> Option<Inline> {
    Some(match node {
        Inline::Text(_) | Inline::Image(_) | Inline::LineBreak => node.clone(),
        Inline::Styled {
            tag,
            attrs: a,
            children,
        } => Inline::Styled {
            tag: *tag,
            attrs: attrs(a, rewrite),
            children: inlines(children, rewrite),
        },
        Inline::Code(c) => Inline::Code(code(c, rewrite)),
        Inline::Link { href, children } => Inline::Link {
            href: rewrite.href(href),
            children: inlines(children, rewrite),
        },
        Inline::Anchor(id) => Inline::Anchor(rewrite.id(id)?),
        Inline::NoteRef { id, note, label } => Inline::NoteRef {
            id: id.as_deref().and_then(|id| rewrite.id(id)),
            note: rewrite.reference(note),
            label: label.clone(),
        },
        Inline::Unknown { reason, children } => Inline::Unknown {
            reason: reason.clone(),
            children: inlines(children, rewrite),
        },
    })
}

fn block(node: &Block, rewrite: &mut impl Rewrite) -> Block {
    match node {
        Block::Heading {
            level,
            attrs: a,
            children,
        } => Block::Heading {
            level: *level,
            attrs: attrs(a, rewrite),
            children: inlines(children, rewrite),
        },
        Block::Para { attrs: a, children } => Block::Para {
            attrs: attrs(a, rewrite),
            children: inlines(children, rewrite),
        },
        Block::CodeBlock(c) => {
            let rewritten = code(c, rewrite);
            Block::CodeBlock(rewrite.code_block(rewritten))
        }
        Block::List {
            ordered,
            start,
            items,
        } => Block::List {
            ordered: *ordered,
            start: *start,
            items: items
                .iter()
                .map(|item| ListItem {
                    id: item.id.as_deref().and_then(|id| rewrite.id(id)),
                    value: item.value,
                    blocks: blocks(&item.blocks, rewrite),
                })
                .collect(),
        },
        Block::Definitions(definitions) => Block::Definitions(
            definitions
                .iter()
                .map(|definition| Definition {
                    terms: definition
                        .terms
                        .iter()
                        .map(|term| inlines(term, rewrite))
                        .collect(),
                    details: definition
                        .details
                        .iter()
                        .map(|detail| blocks(detail, rewrite))
                        .collect(),
                })
                .collect(),
        ),
        Block::Table(table) => Block::Table(Table {
            attrs: attrs(&table.attrs, rewrite),
            caption: inlines(&table.caption, rewrite),
            rows: table
                .rows
                .iter()
                .map(|row| Row {
                    group: row.group,
                    cells: row
                        .cells
                        .iter()
                        .map(|cell| Cell {
                            attrs: attrs(&cell.attrs, rewrite),
                            blocks: blocks(&cell.blocks, rewrite),
                            ..cell.clone()
                        })
                        .collect(),
                })
                .collect(),
        }),
        Block::Figure {
            attrs: a,
            children,
            caption,
        } => Block::Figure {
            attrs: attrs(a, rewrite),
            children: blocks(children, rewrite),
            caption: inlines(caption, rewrite),
        },
        Block::Quote { children } => Block::Quote {
            children: blocks(children, rewrite),
        },
        Block::Container {
            kind,
            attrs: a,
            children,
        } => Block::Container {
            kind: *kind,
            attrs: attrs(a, rewrite),
            children: blocks(children, rewrite),
        },
        Block::Details {
            attrs: a,
            summary,
            children,
        } => Block::Details {
            attrs: attrs(a, rewrite),
            summary: inlines(summary, rewrite),
            children: blocks(children, rewrite),
        },
        Block::Contents(contents) => Block::Contents(Contents {
            title: inlines(&contents.title, rewrite),
            title_level: contents.title_level,
            entries: contents.entries.iter().map(|e| entry(e, rewrite)).collect(),
        }),
        Block::Notes(notes) => Block::Notes(notes.iter().map(|n| note(n, rewrite)).collect()),
        Block::Rule => Block::Rule,
        Block::Unknown { reason, children } => Block::Unknown {
            reason: reason.clone(),
            children: blocks(children, rewrite),
        },
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::model::{InlineTag, Target};
    use std::collections::HashSet;

    struct Unique(HashSet<String>);

    impl Rewrite for Unique {
        fn id(&mut self, id: &str) -> Option<String> {
            self.0.insert(id.to_owned()).then(|| id.to_owned())
        }
    }

    #[test]
    fn repeated_ids_are_dropped_after_the_first() {
        let blocks = vec![Block::Para {
            attrs: Attrs::default(),
            children: vec![
                Inline::Anchor("a".into()),
                Inline::Styled {
                    tag: InlineTag::Span,
                    attrs: Attrs {
                        id: Some("a".into()),
                        classes: vec![],
                    },
                    children: vec![],
                },
                Inline::Anchor("a".into()),
            ],
        }];
        let rewritten = self::blocks(&blocks, &mut Unique(HashSet::new()));
        let Block::Para { children, .. } = &rewritten[0] else {
            panic!()
        };
        assert_eq!(children.len(), 2);
        assert!(matches!(&children[1], Inline::Styled { attrs, .. } if attrs.id.is_none()));
    }

    struct Move;

    impl Rewrite for Move {
        fn href(&mut self, href: &Href) -> Href {
            match href {
                Href::Internal(target) => Href::Internal(Target {
                    page: "b.html".into(),
                    fragment: target.fragment.clone(),
                }),
                other => other.clone(),
            }
        }
    }

    #[test]
    fn links_are_moved() {
        let blocks = vec![Block::Para {
            attrs: Attrs::default(),
            children: vec![Inline::Link {
                href: Href::Internal(Target {
                    page: "a.html".into(),
                    fragment: Some("x".into()),
                }),
                children: vec![],
            }],
        }];
        let rewritten = self::blocks(&blocks, &mut Move);
        assert!(matches!(
            &rewritten[0],
            Block::Para { children, .. }
                if matches!(&children[0], Inline::Link { href: Href::Internal(t), .. } if t.page == "b.html")
        ));
    }
}

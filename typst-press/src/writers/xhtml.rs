//! Writing the model as XHTML for an EPUB.
//!
//! The port of verso-press's `VersoPress.Writers.Xhtml`: well-formed XML (every
//! element closed, text and attributes escaped), headings moved up so that a
//! page starts at `h1`, links through the function that the EPUB gives, code
//! with its links and anchors (and highlighted tokens) kept. What a reading
//! system handles poorly is written so that nothing is hidden: folded
//! `details` are shown open, as a box with their summary as its label, as
//! verso-press shows them.

use std::collections::HashSet;

use crate::model::{
    Attrs, Block, Cell, Code, ContainerKind, Contents, ContentsEntry, Href, Image, Inline,
    InlineTag, ListItem, MarkKind, Note, RowGroup, Table,
};
use crate::writers::{code, shifted};
use crate::xml;

/// The class of boxes set apart from the text.
pub const ASIDE_CLASS: &str = "aside";
/// The class of folded boxes, shown open.
pub const DETAILS_CLASS: &str = "details";
/// The class of the summary of a folded box.
pub const SUMMARY_CLASS: &str = "details-summary";
/// The class of a table of contents in a page.
pub const CONTENTS_CLASS: &str = "contents";
/// The class of the number of an entry of a table of contents.
pub const NUMBER_CLASS: &str = "number";
/// The class of the list of footnotes.
pub const NOTES_CLASS: &str = "footnotes";
/// The class of the text of an image that cannot be shown.
pub const IMAGE_TEXT_CLASS: &str = "image-text";
/// The class of a figure's or table's caption.
pub const CAPTION_CLASS: &str = "caption";
/// The prefix of the classes of highlighted tokens.
pub const TOKEN_PREFIX: &str = "tok-";

/// What writing a page needs.
pub struct Writer<'a> {
    /// The address of a link from this page, or `None` when it becomes text.
    pub link: &'a dyn Fn(&Href) -> Option<String>,
    /// The address of an image from this page, or `None` when it cannot be
    /// shown.
    pub image: &'a dyn Fn(&str) -> Option<String>,
    /// An image as a figure in the page ([`crate::figures`]), or `None`
    /// when it is an `<img>`.
    pub figure: &'a dyn Fn(&Image) -> Option<String>,
    /// How far headings move up.
    pub shift: u8,
    /// The ids of the page.
    pub ids: &'a HashSet<String>,
}

/// ` id="…" class="…"`, for the attributes that are there.
fn attributes(attrs: &Attrs, extra_classes: &[&str]) -> String {
    let classes: Vec<&str> = extra_classes
        .iter()
        .copied()
        .chain(attrs.classes.iter().map(String::as_str))
        .collect();
    let id = attrs
        .id
        .as_ref()
        .map(|id| format!(" id=\"{}\"", xml::attr(id)))
        .unwrap_or_default();
    let class = if classes.is_empty() {
        String::new()
    } else {
        format!(" class=\"{}\"", xml::attr(&classes.join(" ")))
    };
    format!("{id}{class}")
}

/// An element with attributes around content.
fn element(name: &str, attrs: &str, content: &str) -> String {
    format!("<{name}{attrs}>{content}</{name}>")
}

impl Writer<'_> {
    /// The writer for the content of a link, which cannot hold links.
    fn inside_link(&self) -> Writer<'_> {
        Writer {
            link: &no_link,
            image: self.image,
            figure: self.figure,
            shift: self.shift,
            ids: self.ids,
        }
    }

    /// Writes inline content.
    pub fn inlines(&self, inlines: &[Inline]) -> String {
        inlines.iter().map(|inline| self.inline(inline)).collect()
    }

    fn inline(&self, inline: &Inline) -> String {
        match inline {
            Inline::Text(text) => xml::text(text),
            Inline::Styled {
                tag: InlineTag::Span,
                attrs,
                children,
            } if attrs.is_empty() => self.inlines(children),
            Inline::Styled {
                tag,
                attrs,
                children,
            } => element(
                tag.element(),
                &attributes(attrs, &[]),
                &self.inlines(children),
            ),
            Inline::Code(code) => element("code", &code_attributes(code), &self.code(code)),
            Inline::Link { href, children } => match (self.link)(href) {
                Some(address) => element(
                    "a",
                    &format!(" href=\"{}\"", xml::attr(&address)),
                    &self.inside_link().inlines(children),
                ),
                None => self.inlines(children),
            },
            Inline::Image(image) => self.image(image),
            Inline::LineBreak => "<br/>".to_owned(),
            Inline::Anchor(id) => format!("<span id=\"{}\"></span>", xml::attr(id)),
            Inline::NoteRef { id, note, label } => {
                let id = id
                    .as_ref()
                    .map(|id| format!(" id=\"{}\"", xml::attr(id)))
                    .unwrap_or_default();
                if self.ids.contains(note) {
                    format!(
                        "<sup><a{id} epub:type=\"noteref\" role=\"doc-noteref\" href=\"#{}\">{}</a></sup>",
                        xml::attr(&crate::links::percent_encode(note)),
                        xml::text(label)
                    )
                } else {
                    format!("<sup{id}>{}</sup>", xml::text(label))
                }
            }
            Inline::Unknown { children, .. } => self.inlines(children),
        }
    }

    fn image(&self, image: &Image) -> String {
        if let Some(figure) = (self.figure)(image) {
            return figure;
        }
        match (self.image)(&image.src) {
            Some(address) => {
                let size = [("width", &image.width), ("height", &image.height)]
                    .iter()
                    .filter_map(|(name, value)| {
                        value
                            .as_ref()
                            .filter(|v| v.chars().all(|c| c.is_ascii_digit()) && !v.is_empty())
                            .map(|v| format!(" {name}=\"{v}\""))
                    })
                    .collect::<String>();
                format!(
                    "<img src=\"{}\" alt=\"{}\"{size}/>",
                    xml::attr(&address),
                    xml::attr(&image.alt)
                )
            }
            None => element(
                "span",
                &format!(" class=\"{IMAGE_TEXT_CLASS}\""),
                &xml::text(&image.alt),
            ),
        }
    }

    /// Code with its links, anchors, and tokens.
    fn code(&self, code: &Code) -> String {
        code::groups(code)
            .iter()
            .map(|group| {
                let anchors: String = group
                    .empty_anchors
                    .iter()
                    .map(|id| format!("<span id=\"{}\"></span>", xml::attr(id)))
                    .collect();
                let inner: String = group
                    .pieces
                    .chunk_by(|a, b| a.token == b.token)
                    .map(|run| {
                        let text: String = run.iter().map(|piece| piece.text).collect();
                        match run[0].token {
                            Some(class) => format!(
                                "<span class=\"{TOKEN_PREFIX}{}\">{}</span>",
                                xml::attr(class),
                                xml::text(&text)
                            ),
                            None => xml::text(&text),
                        }
                    })
                    .collect();
                let marked = match group.mark.map(|mark| &mark.kind) {
                    Some(MarkKind::Anchor(id)) => {
                        format!("<span id=\"{}\">{inner}</span>", xml::attr(id))
                    }
                    Some(MarkKind::Link(href)) => match (self.link)(href) {
                        Some(address) => {
                            format!("<a href=\"{}\">{inner}</a>", xml::attr(&address))
                        }
                        None => inner,
                    },
                    None => inner,
                };
                format!("{anchors}{marked}")
            })
            .collect()
    }

    /// Writes blocks, one per line.
    pub fn blocks(&self, blocks: &[Block]) -> String {
        blocks
            .iter()
            .map(|block| self.block(block))
            .filter(|text| !text.is_empty())
            .collect::<Vec<_>>()
            .join("\n")
    }

    fn block(&self, block: &Block) -> String {
        match block {
            Block::Heading {
                level,
                attrs,
                children,
            } => element(
                &format!("h{}", shifted(*level, self.shift)),
                &attributes(attrs, &[]),
                &self.inlines(children),
            ),
            Block::Para { attrs, children } => {
                element("p", &attributes(attrs, &[]), &self.inlines(children))
            }
            Block::CodeBlock(code) => element("pre", &code_attributes(code), &self.code(code)),
            Block::List {
                ordered,
                start,
                items,
            } => {
                let name = if *ordered { "ol" } else { "ul" };
                let start = if *ordered && *start != 1 {
                    format!(" start=\"{start}\"")
                } else {
                    String::new()
                };
                let items: String = items.iter().map(|item| self.item(item, *ordered)).collect();
                element(name, &start, &items)
            }
            Block::Definitions(definitions) => {
                let content: String = definitions
                    .iter()
                    .map(|definition| {
                        let terms: String = definition
                            .terms
                            .iter()
                            .map(|term| element("dt", "", &self.inlines(term)))
                            .collect();
                        let details: String = definition
                            .details
                            .iter()
                            .map(|detail| element("dd", "", &self.blocks(detail)))
                            .collect();
                        format!("{terms}{details}")
                    })
                    .collect();
                element("dl", "", &content)
            }
            Block::Table(table) => self.table(table),
            Block::Figure {
                attrs,
                children,
                caption,
            } => {
                let caption = if caption.is_empty() {
                    String::new()
                } else {
                    format!("\n{}", element("figcaption", "", &self.inlines(caption)))
                };
                element(
                    "figure",
                    &attributes(attrs, &[]),
                    &format!("{}{caption}", self.blocks(children)),
                )
            }
            Block::Quote { children } => element("blockquote", "", &self.blocks(children)),
            Block::Container {
                kind,
                attrs,
                children,
            } => {
                let extra: &[&str] = match kind {
                    ContainerKind::Plain => &[],
                    ContainerKind::Aside => &[ASIDE_CLASS],
                };
                element("div", &attributes(attrs, extra), &self.blocks(children))
            }
            Block::Details {
                attrs,
                summary,
                children,
            } => {
                let label = if summary.is_empty() {
                    String::new()
                } else {
                    format!(
                        "{}\n",
                        element(
                            "p",
                            &format!(" class=\"{SUMMARY_CLASS}\""),
                            &self.inlines(summary)
                        )
                    )
                };
                element(
                    "div",
                    &attributes(attrs, &[DETAILS_CLASS]),
                    &format!("{label}{}", self.blocks(children)),
                )
            }
            Block::Contents(contents) => self.contents(contents),
            Block::Notes(notes) => self.notes(notes),
            Block::Rule => "<hr/>".to_owned(),
            Block::Unknown { children, .. } => self.blocks(children),
        }
    }

    fn item(&self, item: &ListItem, ordered: bool) -> String {
        let id = item
            .id
            .as_ref()
            .map(|id| format!(" id=\"{}\"", xml::attr(id)))
            .unwrap_or_default();
        let value = item
            .value
            .filter(|_| ordered)
            .map(|value| format!(" value=\"{value}\""))
            .unwrap_or_default();
        element("li", &format!("{id}{value}"), &self.blocks(&item.blocks))
    }

    fn table(&self, table: &Table) -> String {
        let row = |cells: &[Cell]| -> String {
            let cells: String = cells
                .iter()
                .map(|cell| {
                    let span = [("colspan", cell.colspan), ("rowspan", cell.rowspan)]
                        .iter()
                        .filter(|(_, value)| *value > 1)
                        .map(|(name, value)| format!(" {name}=\"{value}\""))
                        .collect::<String>();
                    element(
                        if cell.header { "th" } else { "td" },
                        &format!("{}{span}", attributes(&cell.attrs, &[])),
                        &self.blocks(&cell.blocks),
                    )
                })
                .collect();
            element("tr", "", &cells)
        };
        let group = |group: RowGroup, name: &str| -> String {
            let rows: String = table
                .rows
                .iter()
                .filter(|r| r.group == group)
                .map(|r| row(&r.cells))
                .collect();
            if rows.is_empty() {
                String::new()
            } else {
                element(name, "", &rows)
            }
        };
        let caption = if table.caption.is_empty() {
            String::new()
        } else {
            element("caption", "", &self.inlines(&table.caption))
        };
        let body = group(RowGroup::Body, "tbody");
        element(
            "table",
            &attributes(&table.attrs, &[]),
            &format!(
                "{caption}{}{body}{}",
                group(RowGroup::Head, "thead"),
                group(RowGroup::Foot, "tfoot")
            ),
        )
    }

    fn contents(&self, contents: &Contents) -> String {
        let title = if contents.title.is_empty() {
            String::new()
        } else {
            format!(
                "{}\n",
                element(
                    &format!("h{}", shifted(contents.title_level, self.shift)),
                    "",
                    &self.inlines(&contents.title)
                )
            )
        };
        element(
            "nav",
            &format!(" class=\"{CONTENTS_CLASS}\""),
            &format!("{title}{}", self.entries(&contents.entries)),
        )
    }

    fn entries(&self, entries: &[ContentsEntry]) -> String {
        if entries.is_empty() {
            return String::new();
        }
        let items: String = entries
            .iter()
            .map(|entry| {
                let number = entry
                    .number
                    .as_ref()
                    .map(|number| {
                        format!(
                            "<span class=\"{NUMBER_CLASS}\">{}</span> ",
                            xml::text(number)
                        )
                    })
                    .unwrap_or_default();
                let label = format!("{number}{}", self.inside_link().inlines(&entry.title));
                let linked = match (self.link)(&entry.href) {
                    Some(address) => {
                        element("a", &format!(" href=\"{}\"", xml::attr(&address)), &label)
                    }
                    None => label,
                };
                element(
                    "li",
                    "",
                    &format!("{linked}{}", self.entries(&entry.children)),
                )
            })
            .collect();
        element("ol", "", &items)
    }

    /// Footnotes, at the end of their page.
    pub fn notes(&self, notes: &[Note]) -> String {
        if notes.is_empty() {
            return String::new();
        }
        let items: String = notes
            .iter()
            .map(|note| {
                let back = match &note.backref {
                    Some(backref) if self.ids.contains(backref) => format!(
                        "<a role=\"doc-backlink\" href=\"#{}\">{}</a>",
                        xml::attr(&crate::links::percent_encode(backref)),
                        xml::text(&note.label)
                    ),
                    _ => xml::text(&note.label),
                };
                let body = match note.blocks.split_first() {
                    Some((Block::Para { attrs, children }, rest)) => {
                        let first = element(
                            "p",
                            &attributes(attrs, &[]),
                            &format!("{back} {}", self.inlines(children)),
                        );
                        [first, self.blocks(rest)]
                            .into_iter()
                            .filter(|part| !part.is_empty())
                            .collect::<Vec<_>>()
                            .join("\n")
                    }
                    _ => format!("<p>{back}</p>\n{}", self.blocks(&note.blocks)),
                };
                element("li", &format!(" id=\"{}\"", xml::attr(&note.id)), &body)
            })
            .collect();
        element(
            "section",
            &format!(" class=\"{NOTES_CLASS}\" epub:type=\"endnotes\" role=\"doc-endnotes\""),
            &element("ol", "", &items),
        )
    }
}

/// The link function of the content of a link: no links.
fn no_link(_: &Href) -> Option<String> {
    None
}

/// The figure function of a writer that puts no image into the page.
pub fn no_figure(_: &Image) -> Option<String> {
    None
}

/// The class attribute of code: its language and its other classes.
fn code_attributes(code: &Code) -> String {
    let classes: Vec<String> = code
        .language
        .iter()
        .map(|language| format!("language-{language}"))
        .chain(code.classes.iter().cloned())
        .collect();
    if classes.is_empty() {
        String::new()
    } else {
        format!(" class=\"{}\"", xml::attr(&classes.join(" ")))
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::model::{CodeMark, Target};

    fn writer_test(blocks: &[Block], ids: &[&str]) -> String {
        let ids: HashSet<String> = ids.iter().map(|id| (*id).to_owned()).collect();
        let link = |href: &Href| match href {
            Href::External(address) => Some(address.clone()),
            Href::Internal(target) => Some(format!(
                "{}#{}",
                target.page,
                target.fragment.clone().unwrap_or_default()
            )),
            Href::Broken(_) => None,
        };
        let image = |src: &str| (src == "ok").then(|| "../images/img-001.svg".to_owned());
        let figure = |image: &Image| (image.src == "drawing").then(|| "<svg/>".to_owned());
        Writer {
            link: &link,
            image: &image,
            figure: &figure,
            shift: 2,
            ids: &ids,
        }
        .blocks(blocks)
    }

    #[test]
    fn code_keeps_links_and_escapes() {
        let code = Code {
            text: "a < b".into(),
            language: Some("coq".into()),
            marks: vec![
                CodeMark {
                    start: 0,
                    end: 1,
                    kind: MarkKind::Anchor("x".into()),
                },
                CodeMark {
                    start: 4,
                    end: 5,
                    kind: MarkKind::Link(Href::Internal(Target {
                        page: "p.xhtml".into(),
                        fragment: Some("y".into()),
                    })),
                },
            ],
            ..Code::default()
        };
        assert_eq!(
            writer_test(&[Block::CodeBlock(code)], &[]),
            "<pre class=\"language-coq\"><span id=\"x\">a</span> &lt; <a href=\"p.xhtml#y\">b</a></pre>"
        );
    }

    #[test]
    fn headings_move_up_and_details_open() {
        let blocks = vec![
            Block::Heading {
                level: 3,
                attrs: Attrs {
                    id: Some("h".into()),
                    classes: vec![],
                },
                children: vec![Inline::Text("T".into())],
            },
            Block::Details {
                attrs: Attrs::classes(vec!["sf-details".into()]),
                summary: vec![Inline::Text("S".into())],
                children: vec![Block::Para {
                    attrs: Attrs::default(),
                    children: vec![Inline::Image(Image {
                        src: "bad".into(),
                        alt: "그림".into(),
                        width: None,
                        height: None,
                    })],
                }],
            },
        ];
        assert_eq!(
            writer_test(&blocks, &[]),
            "<h1 id=\"h\">T</h1>\n<div class=\"details sf-details\"><p class=\"details-summary\">S</p>\n\
             <p><span class=\"image-text\">그림</span></p></div>"
        );
    }

    #[test]
    fn figures_take_the_place_of_their_images() {
        let image = |src: &str| {
            Inline::Image(Image {
                src: src.into(),
                alt: "그림".into(),
                width: Some("10".into()),
                height: None,
            })
        };
        let blocks = vec![Block::Para {
            attrs: Attrs::default(),
            children: vec![image("drawing"), image("ok")],
        }];
        assert_eq!(
            writer_test(&blocks, &[]),
            "<p><svg/><img src=\"../images/img-001.svg\" alt=\"그림\" width=\"10\"/></p>"
        );
    }

    #[test]
    fn links_inside_links_are_text() {
        let inline = Inline::Link {
            href: Href::External("https://a".into()),
            children: vec![Inline::Link {
                href: Href::External("https://b".into()),
                children: vec![Inline::Text("x".into())],
            }],
        };
        assert_eq!(
            writer_test(
                &[Block::Para {
                    attrs: Attrs::default(),
                    children: vec![inline]
                }],
                &[]
            ),
            "<p><a href=\"https://a\">x</a></p>"
        );
    }

    #[test]
    fn notes_link_back() {
        let ids = ["r", "n"];
        let blocks = vec![
            Block::Para {
                attrs: Attrs::default(),
                children: vec![Inline::NoteRef {
                    id: Some("r".into()),
                    note: "n".into(),
                    label: "1".into(),
                }],
            },
            Block::Notes(vec![Note {
                id: "n".into(),
                backref: Some("r".into()),
                label: "1".into(),
                blocks: vec![Block::Para {
                    attrs: Attrs::default(),
                    children: vec![Inline::Text("note".into())],
                }],
            }]),
        ];
        let written = writer_test(&blocks, &ids);
        assert!(
            written.contains(
                "<a id=\"r\" epub:type=\"noteref\" role=\"doc-noteref\" href=\"#n\">1</a>"
            )
        );
        assert!(
            written.contains(
                "<li id=\"n\"><p><a role=\"doc-backlink\" href=\"#r\">1</a> note</p></li>"
            )
        );
    }
}

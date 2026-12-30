//! Reading HTML into the document model.
//!
//! The port of verso-press's `VersoPress.Verso.Reader`, rule by rule where
//! the two agree, for the HTML that Typst writes instead of Verso's: plain
//! HTML elements (headings, paragraphs, lists, tables, figures, quotations),
//! Typst's footnotes (`sup[role=doc-noteref]` and
//! `section[role=doc-endnotes]`), its tables of contents
//! (`nav[role=doc-toc]`), code (`pre` with `language-NAME` or
//! `code[data-lang]`) with links (`a[href]`) and anchors (`span[id]`) inside,
//! and the elements of a book's templates, by the rules of its classes
//! ([`crate::classes`]).
//!
//! Loose inline content between blocks is gathered into paragraphs, as
//! verso-press does. Anything that is not recognised becomes an `Unknown`
//! node that keeps its content and says what it was.

use crate::classes::{self, Action, ClassRule, Classes, Verdict};
use crate::dom::{Element, Namespace, Node};
use crate::links;
use crate::model::{
    Attrs, Block, Cell, Code, CodeMark, ContainerKind, Contents, ContentsEntry, Definition, Image,
    Inline, InlineTag, ListItem, MarkKind, Note, Row, RowGroup, Table,
};

/// Elements that are blocks: inline content between them is gathered into
/// paragraphs.
const BLOCK_TAGS: [&str; 33] = [
    "address",
    "article",
    "aside",
    "blockquote",
    "caption",
    "dd",
    "details",
    "div",
    "dl",
    "dt",
    "figcaption",
    "figure",
    "footer",
    "h1",
    "h2",
    "h3",
    "h4",
    "h5",
    "h6",
    "header",
    "hgroup",
    "hr",
    "li",
    "main",
    "menu",
    "nav",
    "ol",
    "p",
    "pre",
    "section",
    "summary",
    "table",
    "ul",
];

/// Elements that hold no content of the page: they are left out without a
/// word (the stylesheet link that Typst books put in the body, for one).
const METADATA_TAGS: [&str; 5] = ["link", "meta", "style", "title", "base"];

/// Elements whose content only works in a browser: left out with a warning.
const INTERACTIVE_TAGS: [&str; 13] = [
    "script", "noscript", "template", "iframe", "object", "embed", "canvas", "video", "audio",
    "form", "input", "button", "select",
];

/// Grouping elements, read as containers when they keep an id or classes
/// and as their content otherwise.
const GROUPING_TAGS: [&str; 10] = [
    "div", "section", "article", "main", "header", "footer", "nav", "address", "hgroup", "search",
];

/// The ARIA role of Typst's footnote references.
const ROLE_NOTEREF: &str = "doc-noteref";
/// The ARIA role of Typst's list of footnotes.
const ROLE_ENDNOTES: &str = "doc-endnotes";
/// The ARIA role of the link back from a footnote.
const ROLE_BACKLINK: &str = "doc-backlink";
/// The ARIA role of a table of contents.
const ROLE_TOC: &str = "doc-toc";
/// The class Typst gives the number of an entry of a table of contents.
const PREFIX_CLASS: &str = "prefix";
/// The attribute Typst gives `code` for its language.
const DATA_LANG: &str = "data-lang";

/// What reading a page needs: its path in the input (to resolve links) and
/// the rules of the classes.
#[derive(Clone, Copy, Debug)]
pub struct Reader<'a> {
    pub page: &'a str,
    pub classes: &'a Classes,
}

/// The heading level of an element: `h1`–`h6`, or an ARIA heading.
fn heading_level(element: &Element) -> Option<u8> {
    let tag_level = element
        .name
        .strip_prefix('h')
        .and_then(|digit| digit.parse::<u8>().ok())
        .filter(|level| (1..=6).contains(level) && element.namespace == Namespace::Html);
    tag_level.or_else(|| {
        (element.attr("role") == Some("heading"))
            .then(|| element.attr("aria-level")?.parse().ok())
            .flatten()
    })
}

/// Whether a node is a block element.
fn is_block(node: &Node) -> bool {
    node.element().is_some_and(|element| {
        element.namespace == Namespace::Html
            && (BLOCK_TAGS.contains(&element.name.as_str())
                || METADATA_TAGS.contains(&element.name.as_str())
                || heading_level(element).is_some())
    })
}

/// Nodes without blank text at either end.
fn trim_blank(nodes: &[Node]) -> &[Node] {
    let start = nodes.iter().position(|node| !node.is_blank());
    let end = nodes.iter().rposition(|node| !node.is_blank());
    match (start, end) {
        (Some(start), Some(end)) => &nodes[start..=end],
        _ => &[],
    }
}

/// Inline content without white space at either end (HTML does not show
/// it at the edges of a block).
pub fn trim_inlines(inlines: Vec<Inline>) -> Vec<Inline> {
    let last = inlines.len().saturating_sub(1);
    inlines
        .into_iter()
        .enumerate()
        .map(|(index, inline)| match inline {
            Inline::Text(text) => {
                let text = if index == 0 { text.trim_start() } else { &text };
                let text = if index == last { text.trim_end() } else { text };
                Inline::Text(text.to_owned())
            }
            other => other,
        })
        .filter(|inline| !matches!(inline, Inline::Text(text) if text.is_empty()))
        .collect()
}

/// The children with text between each two child elements (blank text
/// between them is replaced).
fn separated(children: &[Node], separator: Option<&str>) -> Vec<Node> {
    let Some(separator) = separator else {
        return children.to_vec();
    };
    let kept: Vec<&Node> = children.iter().filter(|node| !node.is_blank()).collect();
    kept.iter()
        .enumerate()
        .flat_map(|(index, node)| {
            let between =
                (index > 0 && node.element().is_some() && kept[index - 1].element().is_some())
                    .then(|| Node::Text(separator.to_owned()));
            between.into_iter().chain(std::iter::once((*node).clone()))
        })
        .collect()
}

/// The id and the classes (but the language's) that an element keeps.
fn attrs_of(element: &Element) -> Attrs {
    Attrs {
        id: element.id().map(str::to_owned),
        classes: element
            .classes()
            .into_iter()
            .filter(|class| !class.starts_with(classes::LANGUAGE_PREFIX))
            .map(str::to_owned)
            .collect(),
    }
}

/// The language of code: `language-NAME` or `data-lang`.
fn language_of(element: &Element) -> Option<String> {
    classes::language_of(&element.classes())
        .or_else(|| element.attr(DATA_LANG).filter(|lang| !lang.is_empty()))
        .map(str::to_owned)
}

/// A number attribute.
fn number_attr(element: &Element, name: &str) -> Option<u32> {
    element
        .attr(name)
        .and_then(|value| value.trim().parse().ok())
}

/// A piece of code: text, with the mark on it, or the description of markup
/// whose text only is kept.
#[derive(Clone, Debug, PartialEq)]
struct Piece {
    text: String,
    mark: Option<MarkKind>,
    other: Option<String>,
}

impl Piece {
    fn text(text: String) -> Self {
        Piece {
            text,
            mark: None,
            other: None,
        }
    }
}

/// The text of code, its links and anchors, and the markup in it that is
/// not kept (verso-press's `codeContent`). Links (`a[href]`) and anchors
/// (`span[id]`) around text only are kept; spans without an id (such as
/// highlighting with `style`) are read as their text; other markup leaves its
/// text and is reported.
fn code_content(page: &str, children: &[Node]) -> (String, Vec<CodeMark>, Vec<String>) {
    let pieces: Vec<Piece> = children
        .iter()
        .flat_map(|node| code_pieces(page, node))
        .collect();
    let marks = pieces
        .iter()
        .scan(0usize, |offset, piece| {
            let start = *offset;
            *offset += piece.text.len();
            Some((start, *offset, piece))
        })
        .filter_map(|(start, end, piece)| {
            let kind = piece.mark.clone()?;
            (start < end || matches!(kind, MarkKind::Anchor(_))).then_some(CodeMark {
                start,
                end,
                kind,
            })
        })
        .collect();
    let others = pieces.iter().filter_map(|piece| piece.other.clone()).fold(
        Vec::new(),
        |mut seen: Vec<String>, other| {
            if !seen.contains(&other) {
                seen.push(other);
            }
            seen
        },
    );
    (
        pieces.iter().map(|piece| piece.text.as_str()).collect(),
        marks,
        others,
    )
}

fn code_pieces(page: &str, node: &Node) -> Vec<Piece> {
    let element = match node {
        Node::Text(text) => return vec![Piece::text(text.clone())],
        Node::Element(element) => element,
    };
    let inner = || -> Vec<Piece> {
        element
            .children
            .iter()
            .flat_map(|child| code_pieces(page, child))
            .collect()
    };
    let marked = |kind: MarkKind| -> Vec<Piece> {
        let pieces = inner();
        if pieces.iter().any(|piece| piece.mark.is_some()) {
            let nested = Piece {
                text: String::new(),
                mark: None,
                other: Some(format!("{} around a link or an anchor", element.describe())),
            };
            std::iter::once(nested).chain(pieces).collect()
        } else {
            vec![Piece {
                text: pieces.into_iter().map(|piece| piece.text).collect(),
                mark: Some(kind),
                other: None,
            }]
        }
    };
    match (element.name.as_str(), element.attr("href"), element.id()) {
        ("a", Some(href), _) => marked(MarkKind::Link(links::resolve(page, href))),
        ("span" | "a", None, Some(id)) => marked(MarkKind::Anchor(id.to_owned())),
        ("span" | "code", None, None) => inner(),
        ("br", _, _) => vec![Piece::text("\n".to_owned())],
        ("wbr", _, _) => Vec::new(),
        _ => vec![Piece {
            text: element.text_content(),
            mark: None,
            other: Some(element.describe()),
        }],
    }
}

/// The problem of code that holds markup which is not kept.
fn unkept_markup(others: &[String]) -> Option<String> {
    (!others.is_empty()).then(|| {
        format!(
            "code holds markup of which only the text is kept: {}",
            others.join(", ")
        )
    })
}

impl Reader<'_> {
    /// Reads nodes as blocks, gathering loose inline content into
    /// paragraphs.
    pub fn blocks(&self, nodes: &[Node]) -> Vec<Block> {
        nodes
            .chunk_by(|a, b| is_block(a) == is_block(b))
            .flat_map(|group| {
                if group.first().is_some_and(is_block) {
                    group
                        .iter()
                        .filter_map(Node::element)
                        .flat_map(|element| self.block(element))
                        .collect()
                } else {
                    let inlines = trim_inlines(self.inlines(trim_blank(group)));
                    if inlines.is_empty() {
                        Vec::new()
                    } else {
                        vec![Block::Para {
                            attrs: Attrs::default(),
                            children: inlines,
                        }]
                    }
                }
            })
            .collect()
    }

    /// Reads nodes as inline content.
    pub fn inlines(&self, nodes: &[Node]) -> Vec<Inline> {
        nodes.iter().flat_map(|node| self.inline(node)).collect()
    }

    /// Reads one element as blocks, by the rule of its classes, then by its
    /// tag.
    pub fn block(&self, element: &Element) -> Vec<Block> {
        let classes = element.classes();
        match self.classes.verdict(&classes) {
            Verdict::Plain => self.block_by_tag(element, None),
            Verdict::Rule(_, rule) => self.block_by_rule(element, rule),
            Verdict::Unknown(names) => vec![Block::Unknown {
                reason: format!(
                    "unknown class {} on {}: read by its tag, classes kept",
                    names.join(" "),
                    element.describe()
                ),
                children: self.block_by_tag(element, None),
            }],
        }
    }

    fn block_by_rule(&self, element: &Element, rule: &ClassRule) -> Vec<Block> {
        let separator = rule.separator.as_deref();
        let children = || separated(&element.children, separator);
        match rule.action {
            Action::Drop => self.block_anchor(element),
            Action::Transparent => self
                .block_anchor(element)
                .into_iter()
                .chain(self.blocks(&children()))
                .collect(),
            Action::Code => vec![Block::CodeBlock(Code {
                text: element.text_content(),
                language: language_of(element),
                classes: attrs_of(element).classes,
                ..Code::default()
            })],
            Action::Aside => vec![Block::Container {
                kind: ContainerKind::Aside,
                attrs: attrs_of(element),
                children: self.blocks(&children()),
            }],
            Action::Keep => self.block_by_tag(element, separator),
        }
    }

    /// An anchor paragraph for the id of an element that is left out or
    /// read in its place, so that links to it still lead somewhere.
    fn block_anchor(&self, element: &Element) -> Vec<Block> {
        element
            .id()
            .map(|id| Block::Para {
                attrs: Attrs::default(),
                children: vec![Inline::Anchor(id.to_owned())],
            })
            .into_iter()
            .collect()
    }

    fn block_by_tag(&self, element: &Element, separator: Option<&str>) -> Vec<Block> {
        let name = element.name.as_str();
        let children = separated(&element.children, separator);
        if element.namespace != Namespace::Html {
            return vec![self.para(
                Attrs::default(),
                self.inline(&Node::Element(element.clone())),
            )];
        }
        if let Some(level) = heading_level(element) {
            return vec![Block::Heading {
                level,
                attrs: attrs_of(element),
                children: self.inlines(trim_blank(&children)),
            }];
        }
        match name {
            "p" if children.iter().any(is_block) => self.container(element, &children),
            "p" => vec![self.para(attrs_of(element), self.inlines(trim_blank(&children)))],
            "pre" => vec![self.code_block(element)],
            "ul" | "ol" | "menu" => vec![self.list(element)],
            "dl" => vec![self.definitions(element)],
            "table" => vec![self.table(element)],
            "figure" => vec![self.figure(element, &children)],
            "blockquote" => vec![Block::Quote {
                children: self.blocks(&children),
            }],
            "details" => vec![self.details(element, &children)],
            "hr" => vec![Block::Rule],
            "aside" => vec![Block::Container {
                kind: ContainerKind::Aside,
                attrs: attrs_of(element),
                children: self.blocks(&children),
            }],
            "nav" if element.attr("role") == Some(ROLE_TOC) => vec![self.contents(element)],
            "section" if element.attr("role") == Some(ROLE_ENDNOTES) => vec![self.notes(element)],
            "figcaption" | "summary" | "caption" | "dt" => {
                vec![self.para(attrs_of(element), self.inlines(trim_blank(&children)))]
            }
            "li" | "dd" => self.container(element, &children),
            _ if METADATA_TAGS.contains(&name) => Vec::new(),
            _ if GROUPING_TAGS.contains(&name) => self.container(element, &children),
            _ => self.unknown_block(element),
        }
    }

    fn unknown_block(&self, element: &Element) -> Vec<Block> {
        let interactive = INTERACTIVE_TAGS.contains(&element.name.as_str());
        vec![Block::Unknown {
            reason: if interactive {
                format!(
                    "{} only works in a browser and is left out",
                    element.describe()
                )
            } else {
                format!("unknown block element {}", element.describe())
            },
            children: if interactive {
                self.block_anchor(element)
            } else {
                self.blocks(&element.children)
            },
        }]
    }

    fn para(&self, attrs: Attrs, children: Vec<Inline>) -> Block {
        Block::Para { attrs, children }
    }

    /// A grouping element: a container when it keeps an id or classes, else
    /// its content in its place.
    fn container(&self, element: &Element, children: &[Node]) -> Vec<Block> {
        let attrs = attrs_of(element);
        let blocks = self.blocks(children);
        if attrs.is_empty() {
            blocks
        } else {
            vec![Block::Container {
                kind: ContainerKind::Plain,
                attrs,
                children: blocks,
            }]
        }
    }

    fn code(&self, element: &Element) -> (Code, Option<String>) {
        let content: Vec<&Node> = element.children.iter().filter(|n| !n.is_blank()).collect();
        let inner = match content.as_slice() {
            [Node::Element(code)] if code.is("code") => Some(code),
            _ => None,
        };
        let source = inner.unwrap_or(element);
        let (text, marks, others) = code_content(self.page, &source.children);
        let classes = attrs_of(element)
            .classes
            .into_iter()
            .chain(inner.map(|code| attrs_of(code).classes).unwrap_or_default())
            .collect();
        let code = Code {
            text,
            language: language_of(element).or_else(|| inner.and_then(language_of)),
            classes,
            marks,
            tokens: Vec::new(),
        };
        (code, unkept_markup(&others))
    }

    fn code_block(&self, element: &Element) -> Block {
        match self.code(element) {
            (code, None) => Block::CodeBlock(code),
            (code, Some(reason)) => Block::Unknown {
                reason,
                children: vec![Block::CodeBlock(code)],
            },
        }
    }

    fn list(&self, element: &Element) -> Block {
        let (items, strays): (Vec<&Node>, Vec<&Node>) = element
            .children
            .iter()
            .filter(|node| !node.is_blank())
            .partition(|node| node.is("li"));
        let strays: Vec<Node> = strays.into_iter().cloned().collect();
        let list = Block::List {
            ordered: element.is("ol"),
            start: number_attr(element, "start").unwrap_or(1),
            items: items
                .iter()
                .filter_map(|node| node.element())
                .map(|item| ListItem {
                    id: item.id().map(str::to_owned),
                    value: number_attr(item, "value"),
                    blocks: self.blocks(&item.children),
                })
                .collect(),
        };
        self.with_strays(list, element, strays)
    }

    /// A block with the content that its element should not have had.
    fn with_strays(&self, block: Block, element: &Element, strays: Vec<Node>) -> Block {
        if strays.is_empty() {
            block
        } else {
            Block::Unknown {
                reason: format!("unexpected content in {}", element.describe()),
                children: std::iter::once(block).chain(self.blocks(&strays)).collect(),
            }
        }
    }

    fn definitions(&self, element: &Element) -> Block {
        // HTML allows a `div` around each group of terms and details.
        let (parts, strays): (Vec<&Element>, Vec<&Element>) = element
            .child_elements()
            .flat_map(|child| {
                if child.is("div") {
                    child.child_elements().collect()
                } else {
                    vec![child]
                }
            })
            .partition(|part| part.is("dt") || part.is("dd"));
        let definitions = parts
            .iter()
            .fold(Vec::<Definition>::new(), |mut items, part| {
                let starts = part.is("dt")
                    && items
                        .last()
                        .is_none_or(|last: &Definition| !last.details.is_empty());
                if starts {
                    items.push(Definition {
                        terms: Vec::new(),
                        details: Vec::new(),
                    });
                }
                if let Some(last) = items.last_mut() {
                    if part.is("dt") {
                        last.terms.push(self.inlines(trim_blank(&part.children)));
                    } else {
                        last.details.push(self.blocks(&part.children));
                    }
                } else {
                    items.push(Definition {
                        terms: Vec::new(),
                        details: vec![self.blocks(&part.children)],
                    });
                }
                items
            });
        let strays: Vec<Node> = strays
            .into_iter()
            .map(|stray| Node::Element(stray.clone()))
            .collect();
        self.with_strays(Block::Definitions(definitions), element, strays)
    }

    fn table(&self, element: &Element) -> Block {
        let rows_of = |group: RowGroup, parent: &Element| -> Vec<Row> {
            parent
                .child_elements()
                .filter(|child| child.is("tr"))
                .map(|row| Row {
                    group,
                    cells: row
                        .child_elements()
                        .filter(|cell| cell.is("td") || cell.is("th"))
                        .map(|cell| Cell {
                            header: cell.is("th"),
                            colspan: number_attr(cell, "colspan").unwrap_or(1).max(1),
                            rowspan: number_attr(cell, "rowspan").unwrap_or(1).max(1),
                            attrs: attrs_of(cell),
                            blocks: self.blocks(&cell.children),
                        })
                        .collect(),
                })
                .collect()
        };
        let rows = element
            .child_elements()
            .flat_map(|child| match child.name.as_str() {
                "thead" => rows_of(RowGroup::Head, child),
                "tfoot" => rows_of(RowGroup::Foot, child),
                "tbody" => rows_of(RowGroup::Body, child),
                _ => Vec::new(),
            })
            .chain(rows_of(RowGroup::Body, element))
            .collect();
        let caption = element
            .child("caption")
            .map(|caption| self.inlines(trim_blank(&caption.children)))
            .unwrap_or_default();
        Block::Table(Table {
            attrs: attrs_of(element),
            caption,
            rows,
        })
    }

    fn figure(&self, element: &Element, children: &[Node]) -> Block {
        let (captions, content): (Vec<&Node>, Vec<&Node>) =
            children.iter().partition(|node| node.is("figcaption"));
        let content: Vec<Node> = content.into_iter().cloned().collect();
        let caption = captions
            .first()
            .and_then(|node| node.element())
            .map(|caption| self.flat_inlines(&caption.children))
            .unwrap_or_default();
        Block::Figure {
            attrs: attrs_of(element),
            children: self.blocks(&content),
            caption,
        }
    }

    /// Inline content of nodes that may hold paragraphs, which are joined
    /// with line breaks.
    fn flat_inlines(&self, nodes: &[Node]) -> Vec<Inline> {
        if nodes.iter().any(is_block) {
            let blocks = self.blocks(nodes);
            blocks
                .iter()
                .enumerate()
                .flat_map(|(index, block)| {
                    let inlines = match block {
                        Block::Para { children, .. } | Block::Heading { children, .. } => {
                            children.clone()
                        }
                        other => vec![Inline::Text(block_text(other))],
                    };
                    (index > 0)
                        .then_some(Inline::LineBreak)
                        .into_iter()
                        .chain(inlines)
                })
                .collect()
        } else {
            self.inlines(trim_blank(nodes))
        }
    }

    fn details(&self, element: &Element, children: &[Node]) -> Block {
        let (summaries, content): (Vec<&Node>, Vec<&Node>) =
            children.iter().partition(|node| node.is("summary"));
        let content: Vec<Node> = content.into_iter().cloned().collect();
        let summary = summaries
            .first()
            .and_then(|node| node.element())
            .map(|summary| self.summary_inlines(summary))
            .unwrap_or_default();
        Block::Details {
            attrs: attrs_of(element),
            summary,
            children: self.blocks(&content),
        }
    }

    /// The inline content of a `summary`, by the rules of its classes.
    fn summary_inlines(&self, summary: &Element) -> Vec<Inline> {
        let classes = summary.classes();
        match self.classes.verdict(&classes) {
            Verdict::Rule(_, rule) if rule.action == Action::Drop => Vec::new(),
            Verdict::Unknown(names) => vec![Inline::Unknown {
                reason: format!(
                    "unknown class {} on {}",
                    names.join(" "),
                    summary.describe()
                ),
                children: self.flat_inlines(&summary.children),
            }],
            _ => self.flat_inlines(&summary.children),
        }
    }

    fn contents(&self, element: &Element) -> Block {
        let heading = element
            .child_elements()
            .find(|child| heading_level(child).is_some());
        let list = element
            .child_elements()
            .find(|child| child.is("ol") || child.is("ul"));
        Block::Contents(Contents {
            title: heading
                .map(|heading| trim_inlines(self.inlines(trim_blank(&heading.children))))
                .unwrap_or_default(),
            title_level: heading.and_then(heading_level).unwrap_or(2),
            entries: list.map(|list| self.entries(list)).unwrap_or_default(),
        })
    }

    fn entries(&self, list: &Element) -> Vec<ContentsEntry> {
        list.child_elements()
            .filter(|item| item.is("li"))
            .filter_map(|item| {
                let link = item.child("a").or_else(|| {
                    item.child_elements()
                        .filter(|child| child.is("div") || child.is("p") || child.is("span"))
                        .find_map(|child| child.child("a"))
                })?;
                let (numbers, title): (Vec<&Node>, Vec<&Node>) =
                    link.children.iter().partition(|node| {
                        node.element()
                            .is_some_and(|element| element.has_class(PREFIX_CLASS))
                    });
                let title: Vec<Node> = title.into_iter().cloned().collect();
                Some(ContentsEntry {
                    href: links::resolve(self.page, link.attr("href").unwrap_or_default()),
                    number: numbers
                        .first()
                        .map(|node| node.text_content().trim().to_owned())
                        .filter(|number| !number.is_empty()),
                    title: trim_inlines(self.inlines(trim_blank(&title))),
                    children: item
                        .child_elements()
                        .find(|child| child.is("ol") || child.is("ul"))
                        .map(|nested| self.entries(nested))
                        .unwrap_or_default(),
                })
            })
            .collect()
    }

    fn notes(&self, element: &Element) -> Block {
        let notes: Vec<Note> = element
            .descendants()
            .into_iter()
            .filter(|item| item.is("li") && item.id().is_some())
            .map(|item| self.note(item))
            .collect();
        if notes.is_empty() {
            Block::Unknown {
                reason: format!("{} without notes", element.describe()),
                children: self.blocks(&element.children),
            }
        } else {
            Block::Notes(notes)
        }
    }

    fn note(&self, item: &Element) -> Note {
        let is_backlink = |node: &Node| {
            node.element()
                .is_some_and(|element| element.attr("role") == Some(ROLE_BACKLINK))
        };
        let backlink = item.children.iter().find(|node| is_backlink(node));
        let link = backlink
            .and_then(Node::element)
            .and_then(|sup| sup.child("a").or(Some(sup)).filter(|a| a.is("a")));
        let backref = link
            .and_then(|a| a.attr("href"))
            .and_then(|href| href.strip_prefix('#'))
            .map(links::percent_decode);
        let rest: Vec<Node> = item
            .children
            .iter()
            .filter(|node| !is_backlink(node))
            .cloned()
            .collect();
        Note {
            id: item.id().unwrap_or_default().to_owned(),
            backref,
            label: backlink
                .map(|node| node.text_content().trim().to_owned())
                .unwrap_or_default(),
            blocks: self.blocks(&rest),
        }
    }

    /// Reads one node as inline content.
    pub fn inline(&self, node: &Node) -> Vec<Inline> {
        let element = match node {
            Node::Text(text) => return vec![Inline::Text(text.clone())],
            Node::Element(element) => element,
        };
        let classes = element.classes();
        match self.classes.verdict(&classes) {
            Verdict::Plain => self.inline_by_tag(element, None),
            Verdict::Rule(_, rule) => {
                let separator = rule.separator.as_deref();
                match rule.action {
                    Action::Drop => self.inline_anchor(element),
                    Action::Transparent => self
                        .inline_anchor(element)
                        .into_iter()
                        .chain(self.inlines(&separated(&element.children, separator)))
                        .collect(),
                    Action::Code => vec![Inline::Code(Code {
                        text: element.text_content(),
                        language: language_of(element),
                        classes: attrs_of(element).classes,
                        ..Code::default()
                    })],
                    Action::Keep | Action::Aside => self.inline_by_tag(element, separator),
                }
            }
            Verdict::Unknown(names) => vec![Inline::Unknown {
                reason: format!(
                    "unknown class {} on {}: read by its tag, classes kept",
                    names.join(" "),
                    element.describe()
                ),
                children: self.inline_by_tag(element, None),
            }],
        }
    }

    fn inline_anchor(&self, element: &Element) -> Vec<Inline> {
        element
            .id()
            .map(|id| Inline::Anchor(id.to_owned()))
            .into_iter()
            .collect()
    }

    fn inline_by_tag(&self, element: &Element, separator: Option<&str>) -> Vec<Inline> {
        let children = separated(&element.children, separator);
        if element.namespace != Namespace::Html {
            return vec![Inline::Unknown {
                reason: format!(
                    "{} ({}) is not supported; its text is kept",
                    element.describe(),
                    if element.namespace == Namespace::Svg {
                        "SVG"
                    } else {
                        "MathML"
                    }
                ),
                children: vec![Inline::Text(element.text_content())],
            }];
        }
        let name = element.name.as_str();
        if name == "sup" && element.attr("role") == Some(ROLE_NOTEREF) {
            return self.note_ref(element);
        }
        if let Some(tag) = InlineTag::of_element(name) {
            let attrs = attrs_of(element);
            let content = self.inlines(&children);
            return if tag == InlineTag::Span && attrs.is_empty() {
                content
            } else {
                vec![Inline::Styled {
                    tag,
                    attrs,
                    children: content,
                }]
            };
        }
        match name {
            "a" => {
                let anchor = self.inline_anchor(element);
                match element.attr("href") {
                    Some(href) => anchor
                        .into_iter()
                        .chain(std::iter::once(Inline::Link {
                            href: links::resolve(self.page, href),
                            children: self.inlines(&children),
                        }))
                        .collect(),
                    None => anchor.into_iter().chain(self.inlines(&children)).collect(),
                }
            }
            "br" => vec![Inline::LineBreak],
            "wbr" => Vec::new(),
            "img" => vec![Inline::Image(Image {
                src: element.attr("src").unwrap_or_default().to_owned(),
                alt: element.attr("alt").unwrap_or_default().to_owned(),
                width: element.attr("width").map(str::to_owned),
                height: element.attr("height").map(str::to_owned),
            })],
            "code" | "tt" => {
                let (code, problem) = self.code(element);
                let code = Inline::Code(code);
                match problem {
                    None => vec![code],
                    Some(reason) => vec![Inline::Unknown {
                        reason,
                        children: vec![code],
                    }],
                }
            }
            "q" => std::iter::once(Inline::Text("\u{201c}".to_owned()))
                .chain(self.inlines(&children))
                .chain(std::iter::once(Inline::Text("\u{201d}".to_owned())))
                .collect(),
            _ if METADATA_TAGS.contains(&name) => Vec::new(),
            _ if BLOCK_TAGS.contains(&name) || GROUPING_TAGS.contains(&name) => {
                // A block inside running text (which HTML parsing allows
                // inside a span): its content in its place.
                self.inline_anchor(element)
                    .into_iter()
                    .chain(self.inlines(&children))
                    .collect()
            }
            _ => vec![Inline::Unknown {
                reason: if INTERACTIVE_TAGS.contains(&name) {
                    format!(
                        "{} only works in a browser and is left out",
                        element.describe()
                    )
                } else {
                    format!("unknown inline element {}", element.describe())
                },
                children: if INTERACTIVE_TAGS.contains(&name) {
                    Vec::new()
                } else {
                    self.inlines(&children)
                },
            }],
        }
    }

    fn note_ref(&self, element: &Element) -> Vec<Inline> {
        let link = element.child("a");
        let note = link
            .and_then(|a| a.attr("href"))
            .and_then(|href| href.strip_prefix('#'))
            .map(links::percent_decode);
        match note {
            Some(note) => vec![Inline::NoteRef {
                id: element.id().map(str::to_owned),
                note,
                label: element.text_content().trim().to_owned(),
            }],
            None => vec![Inline::Unknown {
                reason: format!("footnote reference without a note: {}", element.describe()),
                children: self.inlines(&element.children),
            }],
        }
    }
}

/// The text of a block, for places that only take text.
fn block_text(block: &Block) -> String {
    use crate::model::{Visit, inline_text, walk_blocks};
    walk_blocks(std::slice::from_ref(block))
        .iter()
        .filter_map(|visit| match visit {
            Visit::Inline(Inline::Text(text)) => Some(text.clone()),
            Visit::Inline(inline @ Inline::Code(_)) => Some(inline_text(inline)),
            Visit::Block(Block::CodeBlock(code)) => Some(code.text.clone()),
            _ => None,
        })
        .collect()
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::classes::ClassRule;
    use crate::dom;
    use crate::model::{Href, Target};

    fn read(html: &str, rules: &[(&str, Action)]) -> Vec<Block> {
        let classes = Classes::new(rules.iter().map(|(name, action)| {
            (
                (*name).to_owned(),
                ClassRule {
                    action: *action,
                    separator: None,
                },
            )
        }));
        let document = dom::parse(html);
        Reader {
            page: "lf/Basics.html",
            classes: &classes,
        }
        .blocks(&document.body)
    }

    fn text(value: &str) -> Inline {
        Inline::Text(value.to_owned())
    }

    fn para(children: Vec<Inline>) -> Block {
        Block::Para {
            attrs: Attrs::default(),
            children,
        }
    }

    #[test]
    fn loose_text_becomes_a_paragraph() {
        let blocks = read(
            "<div class=\"box\"><p>a</p> loose <em>b</em> </div>",
            &[("box", Action::Aside)],
        );
        let Block::Container { kind, children, .. } = &blocks[0] else {
            panic!("{blocks:?}")
        };
        assert_eq!(*kind, ContainerKind::Aside);
        assert_eq!(children.len(), 2);
        assert_eq!(
            children[1],
            para(vec![
                text("loose "),
                Inline::Styled {
                    tag: InlineTag::Emphasis,
                    attrs: Attrs::default(),
                    children: vec![text("b")],
                },
            ])
        );
    }

    #[test]
    fn code_keeps_links_and_anchors() {
        let blocks = read(
            "<pre class=\"language-coq\">Inductive <span id=\"d\">day</span> := \
             <a href=\"../plf/Hoare.html#h\">x</a>.</pre>",
            &[],
        );
        let Block::CodeBlock(code) = &blocks[0] else {
            panic!("{blocks:?}")
        };
        assert_eq!(code.text, "Inductive day := x.");
        assert_eq!(code.language.as_deref(), Some("coq"));
        assert_eq!(
            code.marks,
            vec![
                CodeMark {
                    start: 10,
                    end: 13,
                    kind: MarkKind::Anchor("d".into())
                },
                CodeMark {
                    start: 17,
                    end: 18,
                    kind: MarkKind::Link(Href::Internal(Target {
                        page: "plf/Hoare.html".into(),
                        fragment: Some("h".into())
                    }))
                },
            ]
        );
    }

    #[test]
    fn pre_code_takes_the_language_of_code() {
        let blocks = read("<pre><code data-lang=\"ocaml\">let x = 1</code></pre>", &[]);
        let Block::CodeBlock(code) = &blocks[0] else {
            panic!()
        };
        assert_eq!(code.language.as_deref(), Some("ocaml"));
        assert_eq!(code.text, "let x = 1");
    }

    #[test]
    fn markup_in_code_is_reported() {
        let blocks = read("<pre>a<b>b</b></pre>", &[]);
        assert!(matches!(&blocks[0], Block::Unknown { reason, .. } if reason.contains("<b>")));
    }

    #[test]
    fn footnotes_are_read() {
        let blocks = read(
            "<p>x<sup id=\"loc-1\" role=\"doc-noteref\"><a href=\"#loc-2\">1</a></sup></p>\
             <section role=\"doc-endnotes\"><ol><li id=\"loc-2\"><sup role=\"doc-backlink\">\
             <a href=\"#loc-1\">1</a></sup>note</li></ol></section>",
            &[],
        );
        assert_eq!(
            blocks[0],
            para(vec![
                text("x"),
                Inline::NoteRef {
                    id: Some("loc-1".into()),
                    note: "loc-2".into(),
                    label: "1".into()
                }
            ])
        );
        assert_eq!(
            blocks[1],
            Block::Notes(vec![Note {
                id: "loc-2".into(),
                backref: Some("loc-1".into()),
                label: "1".into(),
                blocks: vec![para(vec![text("note")])],
            }])
        );
    }

    #[test]
    fn contents_have_numbers_and_children() {
        let blocks = read(
            "<nav role=\"doc-toc\"><h3>차례</h3><ol><li><div><a href=\"lf/index.html#lf\">LF</a></div>\
             <ol><li><a href=\"lf/A.html#a\"><span class=\"prefix\">1.</span> A</a></li></ol></li></ol></nav>",
            &[],
        );
        let Block::Contents(contents) = &blocks[0] else {
            panic!()
        };
        assert_eq!(contents.title, vec![text("차례")]);
        assert_eq!(contents.title_level, 3);
        let volume = &contents.entries[0];
        assert_eq!(volume.title, vec![text("LF")]);
        let chapter = &volume.children[0];
        assert_eq!(chapter.number.as_deref(), Some("1."));
        assert_eq!(chapter.title, vec![text("A")]);
        assert_eq!(
            chapter.href,
            Href::Internal(Target {
                page: "lf/lf/A.html".into(),
                fragment: Some("a".into())
            })
        );
    }

    #[test]
    fn classes_drop_and_separate() {
        let classes = Classes::new([
            (
                "authors".to_owned(),
                ClassRule {
                    action: Action::Keep,
                    separator: Some(", ".into()),
                },
            ),
            (
                "author".to_owned(),
                ClassRule {
                    action: Action::Keep,
                    separator: None,
                },
            ),
            (
                "show".to_owned(),
                ClassRule {
                    action: Action::Drop,
                    separator: None,
                },
            ),
        ]);
        let document = dom::parse(
            "<div class=\"authors\"><span class=\"author\">A</span><span class=\"author\">B</span></div>\
             <details><summary><strong>해답</strong><span class=\"show\"> 보기</span></summary>x</details>",
        );
        let blocks = Reader {
            page: "a.html",
            classes: &classes,
        }
        .blocks(&document.body);
        let Block::Container { children, .. } = &blocks[0] else {
            panic!()
        };
        assert_eq!(
            crate::model::plain_text(match &children[0] {
                Block::Para { children, .. } => children,
                _ => panic!(),
            }),
            "A, B"
        );
        let Block::Details { summary, .. } = &blocks[1] else {
            panic!()
        };
        assert_eq!(crate::model::plain_text(summary), "해답");
    }

    #[test]
    fn unknown_classes_are_reported_but_kept() {
        let blocks = read("<div class=\"mystery\"><p>x</p></div>", &[]);
        let Block::Unknown { reason, children } = &blocks[0] else {
            panic!()
        };
        assert!(reason.contains("mystery"));
        assert!(
            matches!(&children[0], Block::Container { attrs, .. } if attrs.classes == ["mystery"])
        );
    }

    #[test]
    fn stylesheet_links_vanish() {
        let blocks = read("<link rel=\"stylesheet\" href=\"sf.css\"><p>x</p>", &[]);
        assert_eq!(blocks, vec![para(vec![text("x")])]);
    }
}

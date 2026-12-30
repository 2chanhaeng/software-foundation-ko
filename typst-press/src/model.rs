//! The document model.
//!
//! A small model of the content of a page, which every output shares: the
//! reader ([`crate::reader`]) makes it from the HTML that Typst exports, and the
//! XHTML and Markdown writers write it. It is the port of verso-press's
//! `VersoPress.Model`, widened for what Typst writes (footnotes, figures,
//! folded details, boxes kept by class, cells that span).
//!
//! Elements the reader does not recognise become `Unknown` nodes, which keep
//! their content and say what they were, so nothing is dropped silently.

/// Where a link leads.
#[derive(Clone, Debug, PartialEq, Eq, Hash)]
pub enum Href {
    /// Another site, or a scheme such as `mailto:`; kept as it is.
    External(String),
    /// A page of the input, by its path in the input (`lf/Basics.html`), and
    /// an id on it.
    Internal(Target),
    /// A link that could not be understood (a query, a path that leaves the
    /// input); it becomes text.
    Broken(String),
}

/// A page of the input and an id on it.
#[derive(Clone, Debug, PartialEq, Eq, Hash, PartialOrd, Ord)]
pub struct Target {
    pub page: String,
    pub fragment: Option<String>,
}

/// Code, in running text or as a block.
#[derive(Clone, Debug, PartialEq, Default)]
pub struct Code {
    pub text: String,
    /// The language, from `language-NAME` or `data-lang`.
    pub language: Option<String>,
    /// The classes of the element, other than the language's.
    pub classes: Vec<String>,
    /// Links and anchors on stretches of the text, in order, not overlapping.
    pub marks: Vec<CodeMark>,
    /// Highlighted stretches (filled in by the highlighter), in order.
    pub tokens: Vec<Token>,
}

/// A link or an anchor on a stretch of code, by byte offsets into its text.
#[derive(Clone, Debug, PartialEq)]
pub struct CodeMark {
    pub start: usize,
    pub end: usize,
    pub kind: MarkKind,
}

/// What a stretch of code is.
#[derive(Clone, Debug, PartialEq)]
pub enum MarkKind {
    Link(Href),
    Anchor(String),
}

/// A highlighted stretch of code, by byte offsets, with its classes.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Token {
    pub start: usize,
    pub end: usize,
    pub class: String,
}

/// The `id` and classes that an element keeps.
#[derive(Clone, Debug, PartialEq, Eq, Default)]
pub struct Attrs {
    pub id: Option<String>,
    pub classes: Vec<String>,
}

impl Attrs {
    /// Attributes with classes only.
    pub fn classes(classes: Vec<String>) -> Self {
        Attrs { id: None, classes }
    }

    /// Whether there is nothing to keep.
    pub fn is_empty(&self) -> bool {
        self.id.is_none() && self.classes.is_empty()
    }
}

/// The kinds of inline elements that keep their meaning.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum InlineTag {
    Emphasis,
    Strong,
    Span,
    Superscript,
    Subscript,
    Strikeout,
    Highlight,
    Underline,
    Small,
    Cite,
    Definition,
    Abbreviation,
    Keyboard,
    Variable,
    Sample,
}

impl InlineTag {
    /// The HTML element of the tag.
    pub fn element(self) -> &'static str {
        match self {
            InlineTag::Emphasis => "em",
            InlineTag::Strong => "strong",
            InlineTag::Span => "span",
            InlineTag::Superscript => "sup",
            InlineTag::Subscript => "sub",
            InlineTag::Strikeout => "s",
            InlineTag::Highlight => "mark",
            InlineTag::Underline => "u",
            InlineTag::Small => "small",
            InlineTag::Cite => "cite",
            InlineTag::Definition => "dfn",
            InlineTag::Abbreviation => "abbr",
            InlineTag::Keyboard => "kbd",
            InlineTag::Variable => "var",
            InlineTag::Sample => "samp",
        }
    }

    /// The tag of an HTML element, if it is one of these.
    pub fn of_element(name: &str) -> Option<InlineTag> {
        Some(match name {
            "em" | "i" => InlineTag::Emphasis,
            "strong" | "b" => InlineTag::Strong,
            "span" => InlineTag::Span,
            "sup" => InlineTag::Superscript,
            "sub" => InlineTag::Subscript,
            "s" | "del" | "strike" => InlineTag::Strikeout,
            "mark" => InlineTag::Highlight,
            "u" | "ins" => InlineTag::Underline,
            "small" => InlineTag::Small,
            "cite" => InlineTag::Cite,
            "dfn" => InlineTag::Definition,
            "abbr" => InlineTag::Abbreviation,
            "kbd" => InlineTag::Keyboard,
            "var" => InlineTag::Variable,
            "samp" => InlineTag::Sample,
            _ => return None,
        })
    }
}

/// An image: its source as written (a `data:` URI, a path in the input, or
/// an address), its text, and its size attributes.
#[derive(Clone, Debug, PartialEq)]
pub struct Image {
    pub src: String,
    pub alt: String,
    pub width: Option<String>,
    pub height: Option<String>,
}

/// Inline content.
#[derive(Clone, Debug, PartialEq)]
pub enum Inline {
    Text(String),
    /// Emphasis, strong text, a span, and the other phrasing elements, with
    /// the id and classes they keep.
    Styled {
        tag: InlineTag,
        attrs: Attrs,
        children: Vec<Inline>,
    },
    Code(Code),
    Link {
        href: Href,
        children: Vec<Inline>,
    },
    Image(Image),
    LineBreak,
    /// A place that links can target, with no content of its own.
    Anchor(String),
    /// A reference to a footnote: the id of the reference, the id of the
    /// note, and the mark (`1`).
    NoteRef {
        id: Option<String>,
        note: String,
        label: String,
    },
    /// Something the reader did not recognise, with its content.
    Unknown {
        reason: String,
        children: Vec<Inline>,
    },
}

/// An item of a list.
#[derive(Clone, Debug, PartialEq)]
pub struct ListItem {
    pub id: Option<String>,
    /// The number the item asks for (`<li value>`).
    pub value: Option<u32>,
    pub blocks: Vec<Block>,
}

/// A term of a definition list with its details.
#[derive(Clone, Debug, PartialEq)]
pub struct Definition {
    pub terms: Vec<Vec<Inline>>,
    pub details: Vec<Vec<Block>>,
}

/// The part of a table a row is in.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum RowGroup {
    Head,
    Body,
    Foot,
}

/// A cell of a table.
#[derive(Clone, Debug, PartialEq)]
pub struct Cell {
    pub header: bool,
    pub colspan: u32,
    pub rowspan: u32,
    pub attrs: Attrs,
    pub blocks: Vec<Block>,
}

/// A row of a table.
#[derive(Clone, Debug, PartialEq)]
pub struct Row {
    pub group: RowGroup,
    pub cells: Vec<Cell>,
}

/// A table.
#[derive(Clone, Debug, PartialEq)]
pub struct Table {
    pub attrs: Attrs,
    pub caption: Vec<Inline>,
    pub rows: Vec<Row>,
}

/// An entry of a table of contents.
#[derive(Clone, Debug, PartialEq)]
pub struct ContentsEntry {
    pub href: Href,
    /// The number Typst puts before the title (`<span class="prefix">`).
    pub number: Option<String>,
    pub title: Vec<Inline>,
    pub children: Vec<ContentsEntry>,
}

/// A table of contents (`<nav role="doc-toc">`).
#[derive(Clone, Debug, PartialEq)]
pub struct Contents {
    pub title: Vec<Inline>,
    pub title_level: u8,
    pub entries: Vec<ContentsEntry>,
}

/// How a container shows.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum ContainerKind {
    /// A grouping element kept for its classes (`<div class>`); in Markdown,
    /// its content stands in its place.
    Plain,
    /// A box set apart from the text (an exercise, a note); in Markdown, a
    /// block quote.
    Aside,
}

/// A footnote.
#[derive(Clone, Debug, PartialEq)]
pub struct Note {
    pub id: String,
    /// The id of the reference that leads to it.
    pub backref: Option<String>,
    pub label: String,
    pub blocks: Vec<Block>,
}

/// Block content.
#[derive(Clone, Debug, PartialEq)]
pub enum Block {
    Heading {
        level: u8,
        attrs: Attrs,
        children: Vec<Inline>,
    },
    Para {
        attrs: Attrs,
        children: Vec<Inline>,
    },
    CodeBlock(Code),
    List {
        ordered: bool,
        start: u32,
        items: Vec<ListItem>,
    },
    Definitions(Vec<Definition>),
    Table(Table),
    Figure {
        attrs: Attrs,
        children: Vec<Block>,
        caption: Vec<Inline>,
    },
    Quote {
        children: Vec<Block>,
    },
    Container {
        kind: ContainerKind,
        attrs: Attrs,
        children: Vec<Block>,
    },
    /// A folded box (`<details>`), which the outputs show open.
    Details {
        attrs: Attrs,
        summary: Vec<Inline>,
        children: Vec<Block>,
    },
    Contents(Contents),
    /// Footnotes as Typst writes them at the end of a document; pages move
    /// them out of their blocks ([`crate::book`]).
    Notes(Vec<Note>),
    Rule,
    Unknown {
        reason: String,
        children: Vec<Block>,
    },
}

/// A page of the book: one document of the input, or one part of a single
/// document that was split.
#[derive(Clone, Debug, PartialEq)]
pub struct Page {
    /// Its path in the input (`lf/Basics.html`).
    pub path: String,
    pub title: String,
    pub lang: Option<String>,
    pub blocks: Vec<Block>,
    pub notes: Vec<Note>,
}

/// Inline content as plain text, without markup.
pub fn plain_text(inlines: &[Inline]) -> String {
    inlines.iter().map(inline_text).collect()
}

/// One inline node as plain text.
pub fn inline_text(inline: &Inline) -> String {
    match inline {
        Inline::Text(text) => text.clone(),
        Inline::Code(code) => code.text.clone(),
        Inline::Image(image) => image.alt.clone(),
        Inline::LineBreak => " ".to_owned(),
        Inline::Anchor(_) | Inline::NoteRef { .. } => String::new(),
        Inline::Styled { children, .. }
        | Inline::Link { children, .. }
        | Inline::Unknown { children, .. } => plain_text(children),
    }
}

/// A visitor over the model: every node, in document order (a node before
/// its content).
pub enum Visit<'a> {
    Block(&'a Block),
    Inline(&'a Inline),
    Note(&'a Note),
    Entry(&'a ContentsEntry),
}

/// Every node of blocks, in document order.
pub fn walk_blocks(blocks: &[Block]) -> Vec<Visit<'_>> {
    blocks.iter().flat_map(walk_block).collect()
}

/// Every node of inline content, in document order.
pub fn walk_inlines(inlines: &[Inline]) -> Vec<Visit<'_>> {
    inlines.iter().flat_map(walk_inline).collect()
}

/// Every node of a page, its notes included.
pub fn walk_page(page: &Page) -> Vec<Visit<'_>> {
    walk_blocks(&page.blocks)
        .into_iter()
        .chain(page.notes.iter().flat_map(walk_note))
        .collect()
}

fn walk_note(note: &Note) -> Vec<Visit<'_>> {
    std::iter::once(Visit::Note(note))
        .chain(walk_blocks(&note.blocks))
        .collect()
}

fn walk_inline(inline: &Inline) -> Vec<Visit<'_>> {
    let inner = match inline {
        Inline::Styled { children, .. }
        | Inline::Link { children, .. }
        | Inline::Unknown { children, .. } => walk_inlines(children),
        _ => Vec::new(),
    };
    std::iter::once(Visit::Inline(inline))
        .chain(inner)
        .collect()
}

fn walk_entry(entry: &ContentsEntry) -> Vec<Visit<'_>> {
    std::iter::once(Visit::Entry(entry))
        .chain(walk_inlines(&entry.title))
        .chain(entry.children.iter().flat_map(walk_entry))
        .collect()
}

fn walk_block(block: &Block) -> Vec<Visit<'_>> {
    let inner: Vec<Visit<'_>> = match block {
        Block::Heading { children, .. } | Block::Para { children, .. } => walk_inlines(children),
        Block::CodeBlock(_) | Block::Rule => Vec::new(),
        Block::List { items, .. } => items
            .iter()
            .flat_map(|item| walk_blocks(&item.blocks))
            .collect(),
        Block::Definitions(definitions) => definitions
            .iter()
            .flat_map(|definition| {
                definition
                    .terms
                    .iter()
                    .flat_map(|term| walk_inlines(term))
                    .chain(definition.details.iter().flat_map(|d| walk_blocks(d)))
            })
            .collect(),
        Block::Table(table) => walk_inlines(&table.caption)
            .into_iter()
            .chain(
                table
                    .rows
                    .iter()
                    .flat_map(|row| row.cells.iter().flat_map(|cell| walk_blocks(&cell.blocks))),
            )
            .collect(),
        Block::Figure {
            children, caption, ..
        } => walk_blocks(children)
            .into_iter()
            .chain(walk_inlines(caption))
            .collect(),
        Block::Quote { children }
        | Block::Container { children, .. }
        | Block::Unknown { children, .. } => walk_blocks(children),
        Block::Details {
            summary, children, ..
        } => walk_inlines(summary)
            .into_iter()
            .chain(walk_blocks(children))
            .collect(),
        Block::Contents(contents) => walk_inlines(&contents.title)
            .into_iter()
            .chain(contents.entries.iter().flat_map(walk_entry))
            .collect(),
        Block::Notes(notes) => notes.iter().flat_map(walk_note).collect(),
    };
    std::iter::once(Visit::Block(block)).chain(inner).collect()
}

/// The ids that a node defines, in document order: of headings, kept
/// elements, anchors, notes, note references, and anchors in code.
pub fn defined_ids<'a>(visits: &[Visit<'a>]) -> Vec<&'a str> {
    visits.iter().flat_map(visit_ids).collect()
}

fn attrs_id(attrs: &Attrs) -> Vec<&str> {
    attrs.id.as_deref().into_iter().collect()
}

fn code_ids(code: &Code) -> Vec<&str> {
    code.marks
        .iter()
        .filter_map(|mark| match &mark.kind {
            MarkKind::Anchor(id) => Some(id.as_str()),
            MarkKind::Link(_) => None,
        })
        .collect()
}

fn visit_ids<'a>(visit: &Visit<'a>) -> Vec<&'a str> {
    match visit {
        Visit::Block(block) => match block {
            Block::Heading { attrs, .. }
            | Block::Para { attrs, .. }
            | Block::Figure { attrs, .. }
            | Block::Container { attrs, .. }
            | Block::Details { attrs, .. } => attrs_id(attrs),
            Block::Table(table) => attrs_id(&table.attrs)
                .into_iter()
                .chain(
                    table
                        .rows
                        .iter()
                        .flat_map(|row| row.cells.iter().flat_map(|cell| attrs_id(&cell.attrs))),
                )
                .collect(),
            Block::List { items, .. } => {
                items.iter().filter_map(|item| item.id.as_deref()).collect()
            }
            Block::CodeBlock(code) => code_ids(code),
            _ => Vec::new(),
        },
        Visit::Inline(inline) => match inline {
            Inline::Styled { attrs, .. } => attrs_id(attrs),
            Inline::Anchor(id) => vec![id.as_str()],
            Inline::NoteRef { id, .. } => id.as_deref().into_iter().collect(),
            Inline::Code(code) => code_ids(code),
            _ => Vec::new(),
        },
        Visit::Note(note) => vec![note.id.as_str()],
        Visit::Entry(_) => Vec::new(),
    }
}

/// The links of nodes, in document order: in text, in code, and in tables of
/// contents.
pub fn links<'a>(visits: &[Visit<'a>]) -> Vec<&'a Href> {
    visits
        .iter()
        .flat_map(|visit| -> Vec<&'a Href> {
            match visit {
                Visit::Inline(Inline::Link { href, .. }) => vec![href],
                Visit::Inline(Inline::Code(code)) | Visit::Block(Block::CodeBlock(code)) => code
                    .marks
                    .iter()
                    .filter_map(|mark| match &mark.kind {
                        MarkKind::Link(href) => Some(href),
                        MarkKind::Anchor(_) => None,
                    })
                    .collect(),
                Visit::Entry(entry) => vec![&entry.href],
                _ => Vec::new(),
            }
        })
        .collect()
}

/// The images of nodes, in document order.
pub fn images<'a>(visits: &[Visit<'a>]) -> Vec<&'a Image> {
    visits
        .iter()
        .filter_map(|visit| match visit {
            Visit::Inline(Inline::Image(image)) => Some(image),
            _ => None,
        })
        .collect()
}

/// What the reader did not recognise, in document order.
pub fn issues(visits: &[Visit<'_>]) -> Vec<String> {
    visits
        .iter()
        .filter_map(|visit| match visit {
            Visit::Block(Block::Unknown { reason, .. })
            | Visit::Inline(Inline::Unknown { reason, .. }) => Some(reason.clone()),
            _ => None,
        })
        .collect()
}

#[cfg(test)]
mod tests {
    use super::*;

    fn text(value: &str) -> Inline {
        Inline::Text(value.to_owned())
    }

    #[test]
    fn plain_text_drops_markup() {
        let inlines = vec![
            text("a "),
            Inline::Styled {
                tag: InlineTag::Emphasis,
                attrs: Attrs::default(),
                children: vec![text("b")],
            },
            Inline::LineBreak,
            Inline::NoteRef {
                id: None,
                note: "n".into(),
                label: "1".into(),
            },
        ];
        assert_eq!(plain_text(&inlines), "a b ");
    }

    #[test]
    fn ids_are_found_in_document_order() {
        let code = Code {
            text: "day".into(),
            marks: vec![CodeMark {
                start: 0,
                end: 3,
                kind: MarkKind::Anchor("c".into()),
            }],
            ..Code::default()
        };
        let blocks = vec![
            Block::Heading {
                level: 2,
                attrs: Attrs {
                    id: Some("h".into()),
                    classes: vec![],
                },
                children: vec![Inline::Anchor("a".into())],
            },
            Block::CodeBlock(code),
        ];
        assert_eq!(defined_ids(&walk_blocks(&blocks)), vec!["h", "a", "c"]);
    }
}

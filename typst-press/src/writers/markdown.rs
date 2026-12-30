//! Writing the model as GitHub-flavoured Markdown.
//!
//! The port of verso-press's `VersoPress.Writers.Markdown`, with its rules for
//! what Markdown cannot say:
//!
//! - text is escaped so that nothing in it reads as markup (`\*`, `\_`, …),
//!   and a line that would start a block (`# `, `- `, `1. `) is escaped too;
//! - emphasis uses `*`/`**` where CommonMark would read them as emphasis
//!   (it does not, for example, in `*(f x)*는`), and `<em>`/`<strong>` where it
//!   would not;
//! - code blocks are fenced with their language, so links inside code become
//!   text; the anchors inside code are kept as `<a id>` before the block, so
//!   links to definitions still land at their block (verso-press sends them to
//!   the page);
//! - ids of headings and anchors are `<a id>`, so links between pages keep
//!   their fragments;
//! - boxes (`aside`) are block quotes, and folded `details` are shown: their
//!   summary as a paragraph, then their content;
//! - footnotes are GFM footnotes; tables with merged cells or with blocks in
//!   their cells are HTML tables.

use std::collections::{HashMap, HashSet};

use crate::model::{
    Attrs, Block, Code, ContainerKind, ContentsEntry, Href, Inline, InlineTag, MarkKind, Note,
    RowGroup, Table, Visit, inline_text, plain_text, walk_inlines,
};
use crate::writers::{shifted, xhtml};

/// The shortest fence of a code block.
const MINIMUM_FENCE: usize = 3;
/// What separates two lists of the same kind, which would run together.
const LIST_SEPARATOR: &str = "<!-- -->";
/// A thematic break.
const THEMATIC_BREAK: &str = "* * *";
/// The characters that Markdown would read as markup in text.
const SPECIAL_CHARACTERS: [char; 11] = ['\\', '`', '*', '_', '[', ']', '<', '>', '$', '~', '|'];
/// The delimiter and the HTML tag of emphasis.
const EMPHASIS: (&str, &str) = ("*", "em");
/// The delimiter and the HTML tag of strong emphasis.
const STRONG: (&str, &str) = ("**", "strong");
/// The indentation of the continuation of a footnote.
const NOTE_INDENT: &str = "    ";

/// What writing a page needs.
pub struct Writer<'a> {
    /// The address of a link from this page, or `None` when it becomes text.
    pub link: &'a dyn Fn(&Href) -> Option<String>,
    /// The address of an image from this page, or `None`.
    pub image: &'a dyn Fn(&str) -> Option<String>,
    /// How far headings move up.
    pub shift: u8,
    /// The number of each footnote of the page, by its id.
    pub notes: &'a HashMap<String, usize>,
}

/// Whether a character counts as punctuation for CommonMark's flanking
/// rules (Unicode categories P and S; marks and controls are counted too,
/// which only ever makes the writer choose HTML tags).
fn is_punctuation(c: char) -> bool {
    !c.is_alphanumeric() && !c.is_whitespace()
}

/// Escapes the characters that Markdown would read as markup, and `&` that
/// starts a character reference.
pub fn escape_text(text: &str) -> String {
    let chars: Vec<char> = text.chars().collect();
    chars
        .iter()
        .enumerate()
        .map(|(index, c)| {
            if SPECIAL_CHARACTERS.contains(c) {
                format!("\\{c}")
            } else if *c == '&' && starts_reference(&chars[index + 1..]) {
                "&amp;".to_owned()
            } else {
                c.to_string()
            }
        })
        .collect()
}

/// Whether characters start with `#?\w+;`, the rest of a character
/// reference.
fn starts_reference(chars: &[char]) -> bool {
    let rest = match chars.first() {
        Some('#') => &chars[1..],
        _ => chars,
    };
    let word = rest
        .iter()
        .take_while(|c| c.is_alphanumeric() || **c == '_')
        .count();
    word > 0 && rest.get(word) == Some(&';')
}

/// Collapses the white space of HTML text, keeping its line breaks.
pub fn normalize_space(text: &str) -> String {
    let collapsed = text
        .chars()
        .map(|c| {
            if matches!(c, '\t' | '\r' | '\u{b}' | '\u{c}') {
                ' '
            } else {
                c
            }
        })
        .fold(String::with_capacity(text.len()), |mut out, c| {
            if !(c == ' ' && out.ends_with(' ')) {
                out.push(c);
            }
            out
        });
    let lines: Vec<&str> = collapsed.split('\n').collect();
    let last = lines.len() - 1;
    lines
        .iter()
        .enumerate()
        .map(|(index, line)| {
            let line = if index > 0 {
                line.trim_start_matches(' ')
            } else {
                line
            };
            if index < last {
                line.trim_end_matches(' ')
            } else {
                line
            }
        })
        .collect::<Vec<_>>()
        .join("\n")
}

/// The longest run of backticks in a text.
fn longest_backticks(text: &str) -> usize {
    text.split(|c| c != '`').map(str::len).max().unwrap_or(0)
}

/// Inline code, with a fence longer than any run of backticks inside.
pub fn code_span(text: &str) -> String {
    let flat = text.replace('\n', " ");
    if flat.is_empty() {
        return String::new();
    }
    let fence = "`".repeat(longest_backticks(&flat) + 1);
    let padded = flat.starts_with('`')
        || flat.ends_with('`')
        || (flat.starts_with(' ') && flat.ends_with(' ') && !flat.chars().all(|c| c == ' '));
    let pad = if padded { " " } else { "" };
    format!("{fence}{pad}{flat}{pad}{fence}")
}

/// A link destination, in angle brackets when it has spaces or unbalanced
/// parentheses.
pub fn link_destination(url: &str) -> String {
    let count = |c: char| url.chars().filter(|x| *x == c).count();
    if url
        .chars()
        .any(|c| c.is_whitespace() || c == '<' || c == '>')
        || count('(') != count(')')
    {
        format!("<{}>", url.replace('<', "%3C").replace('>', "%3E"))
    } else {
        url.to_owned()
    }
}

/// Whether `*` around content would be read as emphasis by CommonMark.
fn flanks(before: Option<char>, content: &str, after: Option<char>) -> bool {
    match (content.chars().next(), content.chars().last()) {
        (Some(first), Some(last)) if !first.is_whitespace() && !last.is_whitespace() => {
            let opens = !is_punctuation(first)
                || before.is_none_or(|c| c.is_whitespace() || is_punctuation(c));
            let closes = !is_punctuation(last)
                || after.is_none_or(|c| c.is_whitespace() || is_punctuation(c));
            opens && closes
        }
        _ => false,
    }
}

/// Wraps content in emphasis, with HTML tags where the delimiters would not
/// work.
fn wrap(before: Option<char>, content: &str, after: Option<char>, wrapper: (&str, &str)) -> String {
    let (delimiter, tag) = wrapper;
    if content.is_empty() {
        String::new()
    } else if flanks(before, content, after) {
        format!("{delimiter}{content}{delimiter}")
    } else {
        format!("<{tag}>{content}</{tag}>")
    }
}

/// An anchor that links can target.
fn anchor_html(id: &str) -> String {
    format!("<a id=\"{}\"></a>", crate::xml::attr(id))
}

/// The anchors of attributes.
fn attrs_anchor(attrs: &Attrs) -> String {
    attrs.id.as_deref().map(anchor_html).unwrap_or_default()
}

/// Whether a line starts what Markdown would read as a block.
fn starts_block(line: &str) -> bool {
    let hashes = line.chars().take_while(|c| *c == '#').count();
    let after_hashes = &line[hashes..];
    let ends_or_space = |rest: &str| rest.chars().next().is_none_or(char::is_whitespace);
    let all_of = |mark: char| {
        let marks = line.chars().take_while(|c| *c == mark).count();
        marks > 0 && line[marks..].chars().all(char::is_whitespace)
    };
    ((1..=6).contains(&hashes) && ends_or_space(after_hashes))
        || ((line.starts_with('-') || line.starts_with('+')) && ends_or_space(&line[1..]))
        || all_of('=')
        || all_of('-')
}

/// Escapes a line that would start a block or a numbered item.
fn escape_line_start(line: &str) -> String {
    let digits = line.chars().take_while(char::is_ascii_digit).count();
    let rest = &line[digits..];
    let mut chars = rest.chars();
    match chars.next() {
        Some(mark @ ('.' | ')'))
            if (1..=9).contains(&digits) && chars.next().is_none_or(char::is_whitespace) =>
        {
            format!("{}\\{mark}{}", &line[..digits], &rest[1..])
        }
        _ if starts_block(line) => format!("\\{line}"),
        _ => line.to_owned(),
    }
}

/// Replaces every run of two or more line breaks with `replacement`.
fn collapse_blank_lines(text: &str, replacement: &str) -> String {
    let chars: Vec<char> = text.chars().collect();
    chars
        .chunk_by(|a, b| (*a == '\n') == (*b == '\n'))
        .map(|run| {
            if run[0] == '\n' && run.len() > 1 {
                replacement.to_owned()
            } else {
                run.iter().collect()
            }
        })
        .collect()
}

/// Prefixes the lines of a quotation.
fn quote_lines(text: &str) -> String {
    text.split('\n')
        .map(|line| {
            if line.is_empty() {
                ">".to_owned()
            } else {
                format!("> {line}")
            }
        })
        .collect::<Vec<_>>()
        .join("\n")
}

/// Indents the lines of an item after its first under its marker.
fn indent_item(marker: &str, text: &str) -> String {
    let pad = " ".repeat(marker.chars().count());
    text.split('\n')
        .enumerate()
        .map(|(index, line)| {
            if index == 0 {
                format!("{marker}{line}")
            } else if line.is_empty() {
                String::new()
            } else {
                format!("{pad}{line}")
            }
        })
        .collect::<Vec<_>>()
        .join("\n")
}

/// Escapes `|` that is not escaped yet, for a table cell.
fn escape_pipes(text: &str) -> String {
    text.chars()
        .fold((String::new(), ' '), |(mut out, previous), c| {
            if c == '|' && previous != '\\' {
                out.push('\\');
            }
            out.push(c);
            (out, c)
        })
        .0
}

/// A fenced code block, with a fence longer than any run of backticks.
fn fence(text: &str, language: Option<&str>) -> String {
    let body = text.trim_matches('\n');
    let marks = "`".repeat(MINIMUM_FENCE.max(longest_backticks(body) + 1));
    format!("{marks}{}\n{body}\n{marks}", language.unwrap_or_default())
}

/// The text of code in running text, if a node is code.
fn inline_code(inline: &Inline) -> Option<&Code> {
    match inline {
        Inline::Code(code) => Some(code),
        _ => None,
    }
}

/// The anchors in code, as HTML.
fn code_anchors(code: &Code) -> String {
    code.marks
        .iter()
        .filter_map(|mark| match &mark.kind {
            MarkKind::Anchor(id) => Some(anchor_html(id)),
            MarkKind::Link(_) => None,
        })
        .collect()
}

/// Whether two blocks would run together, as two lists of the same kind do.
fn needs_separator(first: &Block, second: &Block) -> bool {
    matches!(
        (first, second),
        (Block::List { ordered: a, .. }, Block::List { ordered: b, .. }) if a == b
    )
}

/// Whether a table can be a pipe table: no merged cells, and at most a
/// paragraph in each cell.
fn is_simple(table: &Table) -> bool {
    table.rows.iter().flat_map(|row| &row.cells).all(|cell| {
        cell.colspan == 1
            && cell.rowspan == 1
            && matches!(cell.blocks.as_slice(), [] | [Block::Para { .. }])
    })
}

/// The characters around inline content (`None`: the edge of the block).
type Context = (Option<char>, Option<char>);

/// The link function of the content of a link: no links.
fn no_link(_: &Href) -> Option<String> {
    None
}

impl Writer<'_> {
    fn inside_link(&self) -> Writer<'_> {
        Writer {
            link: &no_link,
            image: self.image,
            shift: self.shift,
            notes: self.notes,
        }
    }

    /// Renders inline content.
    pub fn inlines(&self, inlines: &[Inline]) -> String {
        self.inlines_within(inlines, (None, None))
    }

    /// Renders inline content that stands between two characters (`None`:
    /// the edge of the block), which decide whether emphasis at its edges
    /// can be written with delimiters.
    fn inlines_within(&self, inlines: &[Inline], outside: Context) -> String {
        let merged = inlines
            .iter()
            .fold(Vec::<Inline>::new(), |mut merged, node| {
                match (inline_code(node), merged.last().and_then(inline_code)) {
                    (Some(code), Some(previous))
                        if code.marks.is_empty() && previous.marks.is_empty() =>
                    {
                        let joined = Code {
                            text: format!("{}{}", previous.text, code.text),
                            ..previous.clone()
                        };
                        merged.pop();
                        merged.push(Inline::Code(joined));
                    }
                    _ => merged.push(node.clone()),
                }
                merged
            });
        // The content of a piece stands between the plain text of its
        // neighbours: a cautious guess, since what they become in Markdown
        // only adds punctuation (`\`, `[`, `<`), so the guess may write HTML
        // tags where delimiters would do, but never delimiters that fail.
        let plain: Vec<String> = merged.iter().map(inline_text).collect();
        let pieces: Vec<(String, Option<(&str, &str)>)> = merged
            .iter()
            .enumerate()
            .map(|(index, inline)| {
                let before = plain[..index]
                    .iter()
                    .rev()
                    .find_map(|text| text.chars().last())
                    .or(outside.0);
                let after = plain[index + 1..]
                    .iter()
                    .find_map(|text| text.chars().next())
                    .or(outside.1);
                self.piece(inline, (before, after))
            })
            .collect();
        let texts: Vec<&str> = pieces.iter().map(|(text, _)| text.as_str()).collect();
        pieces
            .iter()
            .enumerate()
            .map(|(index, (text, wrapper))| match wrapper {
                None => text.clone(),
                Some(wrapper) => {
                    // White space at the edges goes outside the emphasis,
                    // where it does not stop the delimiters from working.
                    let core = text.trim();
                    let lead = &text[..text.len() - text.trim_start().len()];
                    let trail = &text[text.trim_end().len()..];
                    let before = lead
                        .chars()
                        .last()
                        .or_else(|| texts[..index].iter().rev().find_map(|t| t.chars().last()))
                        .or(outside.0);
                    let after = trail
                        .chars()
                        .next()
                        .or_else(|| texts[index + 1..].iter().find_map(|t| t.chars().next()))
                        .or(outside.1);
                    format!("{lead}{}{trail}", wrap(before, core, after, *wrapper))
                }
            })
            .collect()
    }

    /// One inline node, with the emphasis that still has to go around it.
    fn piece(
        &self,
        inline: &Inline,
        outside: Context,
    ) -> (String, Option<(&'static str, &'static str)>) {
        match inline {
            Inline::Text(text) => (escape_text(&normalize_space(text)), None),
            Inline::Styled {
                tag,
                attrs,
                children,
            } => {
                let anchor = attrs_anchor(attrs);
                let content = self.inlines_within(children, outside);
                match tag {
                    InlineTag::Emphasis if anchor.is_empty() => (content, Some(EMPHASIS)),
                    InlineTag::Strong if anchor.is_empty() => (content, Some(STRONG)),
                    InlineTag::Emphasis => (format!("{anchor}<em>{content}</em>"), None),
                    InlineTag::Strong => (format!("{anchor}<strong>{content}</strong>"), None),
                    InlineTag::Superscript
                    | InlineTag::Subscript
                    | InlineTag::Highlight
                    | InlineTag::Keyboard => {
                        let name = tag.element();
                        (format!("{anchor}<{name}>{content}</{name}>"), None)
                    }
                    InlineTag::Strikeout if !content.is_empty() => {
                        (format!("{anchor}~~{content}~~"), None)
                    }
                    _ => (format!("{anchor}{content}"), None),
                }
            }
            Inline::Code(code) => (
                format!("{}{}", code_anchors(code), code_span(&code.text)),
                None,
            ),
            Inline::Link { href, children } => match (self.link)(href) {
                // A link that shows its own address is an autolink, whose
                // text needs no escapes
                Some(target)
                    if crate::links::is_external(&target)
                        && plain_text(children) == target
                        && !target.contains(['<', '>', ' ']) =>
                {
                    (format!("<{target}>"), None)
                }
                Some(target) => {
                    let label = self
                        .inside_link()
                        .inlines_within(children, (Some('['), Some(']')));
                    (format!("[{label}]({})", link_destination(&target)), None)
                }
                None => (self.inside_link().inlines_within(children, outside), None),
            },
            Inline::Image(image) => match (self.image)(&image.src) {
                Some(target) => (
                    format!(
                        "![{}]({})",
                        escape_text(&image.alt),
                        link_destination(&target)
                    ),
                    None,
                ),
                None => (escape_text(&image.alt), None),
            },
            Inline::LineBreak => ("\\\n".to_owned(), None),
            Inline::Anchor(id) => (anchor_html(id), None),
            Inline::NoteRef { note, label, .. } => match self.notes.get(note) {
                Some(number) => (format!("[^{number}]"), None),
                None => (format!("<sup>{}</sup>", escape_text(label)), None),
            },
            Inline::Unknown { children, .. } => (self.inlines_within(children, outside), None),
        }
    }

    /// A paragraph, with lines that would start blocks escaped.
    fn paragraph(&self, inlines: &[Inline]) -> String {
        let text = collapse_blank_lines(&self.inlines(inlines), "\n");
        text.trim()
            .split('\n')
            .map(escape_line_start)
            .collect::<Vec<_>>()
            .join("\n")
    }

    /// Renders blocks, separated by blank lines.
    pub fn blocks(&self, blocks: &[Block]) -> String {
        let rendered: Vec<String> = blocks.iter().map(|block| self.block(block)).collect();
        blocks
            .iter()
            .enumerate()
            .zip(rendered)
            .filter(|(_, text)| !text.is_empty())
            .map(|((index, block), text)| {
                let separate = index > 0 && needs_separator(&blocks[index - 1], block);
                if separate {
                    format!("{LIST_SEPARATOR}\n\n{text}")
                } else {
                    text
                }
            })
            .collect::<Vec<_>>()
            .join("\n\n")
    }

    fn block(&self, block: &Block) -> String {
        match block {
            Block::Heading {
                level,
                attrs,
                children,
            } => {
                let text = self
                    .inlines(children)
                    .replace('\u{a0}', " ")
                    .split_whitespace()
                    .collect::<Vec<_>>()
                    .join(" ");
                format!(
                    "{} {}{text}",
                    "#".repeat(usize::from(shifted(*level, self.shift))),
                    attrs_anchor(attrs)
                )
            }
            Block::Para { attrs, children } => {
                format!("{}{}", attrs_anchor(attrs), self.paragraph(children))
            }
            Block::CodeBlock(code) => {
                let anchors = code_anchors(code);
                let block = fence(&code.text, code.language.as_deref());
                if anchors.is_empty() {
                    block
                } else {
                    format!("{anchors}\n\n{block}")
                }
            }
            Block::List {
                ordered,
                start,
                items,
            } => {
                let loose = items.iter().any(|item| item.blocks.len() > 1);
                let number = items
                    .iter()
                    .enumerate()
                    .scan(*start, |next, (index, item)| {
                        let value = item
                            .value
                            .filter(|_| *ordered || index > 0)
                            .unwrap_or(*next);
                        *next = value + 1;
                        Some(value)
                    });
                items
                    .iter()
                    .zip(number)
                    .map(|(item, number)| {
                        let marker = if *ordered {
                            format!("{number}. ")
                        } else {
                            "- ".to_owned()
                        };
                        let anchor = item.id.as_deref().map(anchor_html).unwrap_or_default();
                        indent_item(&marker, &format!("{anchor}{}", self.blocks(&item.blocks)))
                    })
                    .collect::<Vec<_>>()
                    .join(if loose { "\n\n" } else { "\n" })
            }
            Block::Definitions(definitions) => definitions
                .iter()
                .map(|definition| {
                    let terms = definition
                        .terms
                        .iter()
                        .map(|term| self.paragraph(term))
                        .map(|term| {
                            if term.is_empty() {
                                term
                            } else {
                                format!("**{term}**")
                            }
                        });
                    let details = definition.details.iter().map(|detail| self.blocks(detail));
                    let body: Vec<String> =
                        terms.chain(details).filter(|t| !t.is_empty()).collect();
                    indent_item("- ", &body.join("\n\n"))
                })
                .collect::<Vec<_>>()
                .join("\n\n"),
            Block::Table(table) if is_simple(table) => self.pipe_table(table),
            Block::Table(_) => self.html(block),
            Block::Figure {
                attrs,
                children,
                caption,
            } => {
                let caption = if caption.is_empty() {
                    String::new()
                } else {
                    self.paragraph(&[Inline::Styled {
                        tag: InlineTag::Emphasis,
                        attrs: Attrs::default(),
                        children: caption.clone(),
                    }])
                };
                [attrs_anchor(attrs), self.blocks(children), caption]
                    .into_iter()
                    .filter(|part| !part.is_empty())
                    .collect::<Vec<_>>()
                    .join("\n\n")
            }
            Block::Quote { children } => quote_lines(&self.blocks(children)),
            Block::Container {
                kind,
                attrs,
                children,
            } => {
                let body = [attrs_anchor(attrs), self.blocks(children)]
                    .into_iter()
                    .filter(|part| !part.is_empty())
                    .collect::<Vec<_>>()
                    .join("\n\n");
                match kind {
                    ContainerKind::Plain => body,
                    ContainerKind::Aside => quote_lines(&body),
                }
            }
            Block::Details {
                attrs,
                summary,
                children,
            } => {
                let strong = walk_inlines(summary).iter().any(|visit| {
                    matches!(
                        visit,
                        Visit::Inline(Inline::Styled {
                            tag: InlineTag::Strong,
                            ..
                        })
                    )
                });
                let summary = if summary.is_empty() || strong {
                    self.paragraph(summary)
                } else {
                    self.paragraph(&[Inline::Styled {
                        tag: InlineTag::Strong,
                        attrs: Attrs::default(),
                        children: summary.clone(),
                    }])
                };
                [attrs_anchor(attrs), summary, self.blocks(children)]
                    .into_iter()
                    .filter(|part| !part.is_empty())
                    .collect::<Vec<_>>()
                    .join("\n\n")
            }
            Block::Contents(contents) => {
                let title = if contents.title.is_empty() {
                    String::new()
                } else {
                    format!(
                        "{} {}",
                        "#".repeat(usize::from(shifted(contents.title_level, self.shift))),
                        self.paragraph(&contents.title)
                    )
                };
                [title, self.entries(&contents.entries)]
                    .into_iter()
                    .filter(|part| !part.is_empty())
                    .collect::<Vec<_>>()
                    .join("\n\n")
            }
            Block::Notes(notes) => self.notes(notes),
            Block::Rule => THEMATIC_BREAK.to_owned(),
            Block::Unknown { children, .. } => self.blocks(children),
        }
    }

    fn entries(&self, entries: &[ContentsEntry]) -> String {
        entries
            .iter()
            .map(|entry| {
                let title = self.inside_link().inlines(&entry.title);
                let label = match &entry.number {
                    Some(number) => format!("{} {}", escape_text(number), title.trim()),
                    None => title.trim().to_owned(),
                };
                let line = match (self.link)(&entry.href) {
                    Some(target) => format!("[{label}]({})", link_destination(&target)),
                    None => label,
                };
                let children = self.entries(&entry.children);
                if children.is_empty() {
                    format!("- {line}")
                } else {
                    format!("- {line}\n{}", indent_item("  ", &children))
                }
            })
            .collect::<Vec<_>>()
            .join("\n")
    }

    fn pipe_table(&self, table: &Table) -> String {
        let width = table
            .rows
            .iter()
            .map(|row| row.cells.len())
            .max()
            .unwrap_or(0);
        if width == 0 {
            return String::new();
        }
        let line = |cells: Vec<String>| {
            let padded: Vec<String> = cells
                .into_iter()
                .chain(std::iter::repeat(String::new()))
                .take(width)
                .collect();
            format!("| {} |", padded.join(" | "))
        };
        let cell_text = |blocks: &[Block]| {
            escape_pipes(&collapse_blank_lines(&self.blocks(blocks), " <br> ").replace('\n', " "))
        };
        let has_head = table
            .rows
            .first()
            .is_some_and(|row| row.group == RowGroup::Head || row.cells.iter().all(|c| c.header));
        let (head, body) = if has_head {
            (
                line(
                    table.rows[0]
                        .cells
                        .iter()
                        .map(|c| cell_text(&c.blocks))
                        .collect(),
                ),
                &table.rows[1..],
            )
        } else {
            (line(Vec::new()), &table.rows[..])
        };
        let separator = format!("|{}", " --- |".repeat(width));
        let caption = if table.caption.is_empty() {
            None
        } else {
            Some(self.paragraph(&table.caption))
        };
        let rows = body
            .iter()
            .map(|row| line(row.cells.iter().map(|c| cell_text(&c.blocks)).collect()));
        let table_text = std::iter::once(head)
            .chain(std::iter::once(separator))
            .chain(rows)
            .collect::<Vec<_>>()
            .join("\n");
        let anchor = attrs_anchor(&table.attrs);
        [caption.unwrap_or_default(), anchor, table_text]
            .into_iter()
            .filter(|part| !part.is_empty())
            .collect::<Vec<_>>()
            .join("\n\n")
    }

    /// A block as HTML, for what Markdown cannot write (tables with merged
    /// cells or blocks in their cells).
    fn html(&self, block: &Block) -> String {
        let ids = HashSet::new();
        let writer = xhtml::Writer {
            link: self.link,
            image: self.image,
            figure: &xhtml::no_figure,
            shift: self.shift,
            ids: &ids,
        };
        writer.blocks(std::slice::from_ref(block))
    }

    /// Footnote definitions.
    pub fn notes(&self, notes: &[Note]) -> String {
        notes
            .iter()
            .map(|note| {
                let number = self
                    .notes
                    .get(&note.id)
                    .map_or_else(|| note.label.clone(), usize::to_string);
                let body = self.blocks(&note.blocks);
                let indented = body
                    .split('\n')
                    .enumerate()
                    .map(|(index, line)| {
                        if index == 0 || line.is_empty() {
                            line.to_owned()
                        } else {
                            format!("{NOTE_INDENT}{line}")
                        }
                    })
                    .collect::<Vec<_>>()
                    .join("\n");
                format!("[^{number}]: {indented}")
            })
            .collect::<Vec<_>>()
            .join("\n")
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::model::Target;

    fn render(blocks: &[Block]) -> String {
        let notes = HashMap::from([("n".to_owned(), 1)]);
        let link = |href: &Href| match href {
            Href::External(a) => Some(a.clone()),
            Href::Internal(Target { page, fragment }) => Some(format!(
                "{page}{}",
                fragment
                    .as_ref()
                    .map(|f| format!("#{f}"))
                    .unwrap_or_default()
            )),
            Href::Broken(_) => None,
        };
        let image = |_: &str| Some("images/img-001.svg".to_owned());
        Writer {
            link: &link,
            image: &image,
            shift: 0,
            notes: &notes,
        }
        .blocks(blocks)
    }

    fn para(children: Vec<Inline>) -> Block {
        Block::Para {
            attrs: Attrs::default(),
            children,
        }
    }

    fn text(t: &str) -> Inline {
        Inline::Text(t.to_owned())
    }

    fn styled(tag: InlineTag, children: Vec<Inline>) -> Inline {
        Inline::Styled {
            tag,
            attrs: Attrs::default(),
            children,
        }
    }

    #[test]
    fn escapes_markup_in_text() {
        assert_eq!(
            escape_text("a*b_c [x] <y> $1 | ~ \\"),
            "a\\*b\\_c \\[x\\] \\<y\\> \\$1 \\| \\~ \\\\"
        );
        assert_eq!(escape_text("&amp; & x"), "&amp;amp; & x");
        assert_eq!(
            render(&[para(vec![text("# not a heading")])]),
            "\\# not a heading"
        );
        assert_eq!(
            render(&[para(vec![text("1. not a list")])]),
            "1\\. not a list"
        );
        assert_eq!(render(&[para(vec![text("- no")])]), "\\- no");
        assert_eq!(render(&[para(vec![text("2026년")])]), "2026년");
    }

    #[test]
    fn emphasis_falls_back_to_html_next_to_korean() {
        let flanking = para(vec![
            styled(InlineTag::Emphasis, vec![text("강조")]),
            text("은"),
        ]);
        assert_eq!(render(&[flanking]), "*강조*은");
        let punctuated = para(vec![
            styled(InlineTag::Emphasis, vec![text("(f x)")]),
            text("는"),
        ]);
        assert_eq!(render(&[punctuated]), "<em>(f x)</em>는");
        let strong = para(vec![text("a "), styled(InlineTag::Strong, vec![text("b")])]);
        assert_eq!(render(&[strong]), "a **b**");
        let spaced = para(vec![
            text("x"),
            styled(InlineTag::Strong, vec![text(" (수동 채점)")]),
        ]);
        assert_eq!(render(&[spaced]), "x **(수동 채점)**");
        let nested = para(vec![
            styled(
                InlineTag::Span,
                vec![styled(InlineTag::Emphasis, vec![text("구성 (CoC)")])],
            ),
            text("이라고"),
        ]);
        assert_eq!(render(&[nested]), "<em>구성 (CoC)</em>이라고");
        let address = para(vec![Inline::Link {
            href: Href::External("https://a.b/~c".into()),
            children: vec![text("https://a.b/~c")],
        }]);
        assert_eq!(render(&[address]), "<https://a.b/~c>");
    }

    #[test]
    fn code_spans_and_fences_outgrow_backticks() {
        assert_eq!(code_span("a`b"), "``a`b``");
        assert_eq!(code_span("`x`"), "`` `x` ``");
        assert_eq!(fence("a\n```\nb", Some("coq")), "````coq\na\n```\nb\n````");
    }

    #[test]
    fn code_blocks_keep_their_anchors_before_them() {
        let code = Code {
            text: "Inductive day".into(),
            language: Some("coq".into()),
            marks: vec![crate::model::CodeMark {
                start: 10,
                end: 13,
                kind: MarkKind::Anchor("day".into()),
            }],
            ..Code::default()
        };
        assert_eq!(
            render(&[Block::CodeBlock(code)]),
            "<a id=\"day\"></a>\n\n```coq\nInductive day\n```"
        );
    }

    #[test]
    fn lists_asides_and_notes() {
        let list = Block::List {
            ordered: true,
            start: 3,
            items: vec![
                crate::model::ListItem {
                    id: None,
                    value: None,
                    blocks: vec![para(vec![text("a")])],
                },
                crate::model::ListItem {
                    id: None,
                    value: None,
                    blocks: vec![para(vec![
                        text("b"),
                        Inline::NoteRef {
                            id: None,
                            note: "n".into(),
                            label: "1".into(),
                        },
                    ])],
                },
            ],
        };
        let aside = Block::Container {
            kind: ContainerKind::Aside,
            attrs: Attrs::default(),
            children: vec![para(vec![text("x")]), para(vec![text("y")])],
        };
        assert_eq!(render(&[list, aside]), "3. a\n4. b[^1]\n\n> x\n>\n> y");
        let notes = vec![Note {
            id: "n".into(),
            backref: None,
            label: "1".into(),
            blocks: vec![para(vec![text("one")]), para(vec![text("two")])],
        }];
        assert_eq!(render(&[Block::Notes(notes)]), "[^1]: one\n\n    two");
    }

    #[test]
    fn tables_are_pipes_or_html() {
        let cell = |t: &str, header: bool| crate::model::Cell {
            header,
            colspan: 1,
            rowspan: 1,
            attrs: Attrs::default(),
            blocks: vec![para(vec![text(t)])],
        };
        let table = Table {
            attrs: Attrs::default(),
            caption: vec![],
            rows: vec![
                crate::model::Row {
                    group: RowGroup::Head,
                    cells: vec![cell("h", true), cell("a|b", true)],
                },
                crate::model::Row {
                    group: RowGroup::Body,
                    cells: vec![cell("1", false)],
                },
            ],
        };
        assert_eq!(
            render(&[Block::Table(table.clone())]),
            "| h | a\\|b |\n| --- | --- |\n| 1 |  |"
        );
        let mut spanning = table;
        spanning.rows[1].cells[0].colspan = 2;
        assert!(render(&[Block::Table(spanning)]).starts_with("<table><thead>"));
    }

    #[test]
    fn whitespace_collapses() {
        assert_eq!(normalize_space("a  b \n  c\t d"), "a b\nc d");
        assert_eq!(collapse_blank_lines("a\n\n\nb\nc", "\n"), "a\nb\nc");
        assert_eq!(collapse_blank_lines("a\n\nb", " <br> "), "a <br> b");
    }
}

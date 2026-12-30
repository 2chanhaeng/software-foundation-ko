"""A neutral document model of the books, independent of Verso and Typst.

The reader (``typst_read``) turns the rendered pages into this model; the
emitter (``typst_emit``) turns the model into Typst.  Every value is
immutable, and every block of a chapter keeps the order of the page that it
came from, one model block per source block, so that blocks can be addressed
by their position (``block_paths``) and two editions of a chapter can later
be aligned block by block.

Links point at ``Target`` values: an external URL, or an anchor of a volume
of the same edition (the id that Verso gave the element, which is unique in
its volume).
"""

from collections.abc import Iterator
from dataclasses import dataclass

# Severities of Lean's messages, as Verso's classes name them.
SEVERITIES = ("information", "warning", "error")

# --- Targets ---


@dataclass(frozen=True)
class External:
    """A URL outside the books."""

    url: str


@dataclass(frozen=True)
class Internal:
    """An anchor in a volume of the same edition."""

    volume: str
    anchor: str


Target = External | Internal

# --- Inlines ---


@dataclass(frozen=True)
class Text:
    """Plain text (non-breaking spaces and all)."""

    text: str


@dataclass(frozen=True)
class SoftBreak:
    """A line break in the source of a paragraph, shown as a space."""


@dataclass(frozen=True)
class Emph:
    """Emphasis."""

    children: tuple["Inline", ...]


@dataclass(frozen=True)
class Strong:
    """Strong emphasis."""

    children: tuple["Inline", ...]


@dataclass(frozen=True)
class Code:
    """Code in running text; ``language`` is ``""`` when not said."""

    text: str
    language: str = ""


@dataclass(frozen=True)
class Link:
    """A link."""

    target: Target
    children: tuple["Inline", ...]


@dataclass(frozen=True)
class Anchor:
    """A target of links in running text, around its content (an entry of
    a bibliography)."""

    name: str
    children: tuple["Inline", ...]


@dataclass(frozen=True)
class Term:
    """The defining occurrence of a technical term, a target of links."""

    name: str
    children: tuple["Inline", ...]


@dataclass(frozen=True)
class Citation:
    """A citation: its text in the sentence (``Pierce (2002)``) and the
    full reference, which Verso sets in the margin."""

    short: tuple["Inline", ...]
    full: tuple["Inline", ...]


Inline = (
    Text | SoftBreak | Emph | Strong | Code | Link | Anchor | Term | Citation
)

# --- Blocks ---


@dataclass(frozen=True)
class Heading:
    """A heading; ``level`` 1 is a chapter.  ``number`` is the number that
    Verso wrote before the title (``"2.1."``), or ``""``."""

    level: int
    anchor: str
    children: tuple[Inline, ...]
    number: str = ""


@dataclass(frozen=True)
class Paragraph:
    """A paragraph."""

    children: tuple[Inline, ...]


@dataclass(frozen=True)
class CodeSpan:
    """A link or a definition anchor on the characters ``start:stop`` of a
    code block's text."""

    start: int
    stop: int
    target: Target | None = None
    anchor: str = ""


@dataclass(frozen=True)
class CodeBlock:
    """A block of code as the reader sees it, without a final line break.
    ``language`` is ``""`` for preformatted text in no language; ``spans``
    are the links and anchors of identifiers (Coq), in order, and ``key``
    names them among the linked blocks of the chapter."""

    text: str
    language: str = ""
    spans: tuple[CodeSpan, ...] = ()
    key: str = ""


@dataclass(frozen=True)
class Output:
    """A message of Lean that the book shows below code."""

    severity: str
    text: str


@dataclass(frozen=True)
class ListBlock:
    """A bulleted (``ordered`` false) or numbered list."""

    ordered: bool
    start: int
    items: tuple[tuple["Block", ...], ...]


@dataclass(frozen=True)
class Quote:
    """A block quotation."""

    children: tuple["Block", ...]


@dataclass(frozen=True)
class Epigraph:
    """A quotation set apart at the start of a chapter or section."""

    children: tuple["Block", ...]


@dataclass(frozen=True)
class Definition:
    """A term of a definition list with its descriptions."""

    term: tuple[Inline, ...]
    details: tuple["Block", ...]


@dataclass(frozen=True)
class Definitions:
    """A definition list."""

    items: tuple[Definition, ...]


@dataclass(frozen=True)
class Figure:
    """A drawing (SVG), written to a file of its own named ``name``;
    ``alt`` is its description (its ``aria-label`` or ``title``)."""

    name: str
    svg: str
    alt: str = ""
    width: str = ""


@dataclass(frozen=True)
class Exercise:
    """An exercise box: its stars, its name and its designation (advanced,
    optional, manually graded)."""

    stars: int
    name: str
    children: tuple["Block", ...]
    advanced: bool = False
    optional: bool = False
    manual: bool = False


@dataclass(frozen=True)
class Quiz:
    """A quiz box."""

    children: tuple["Block", ...]


@dataclass(frozen=True)
class Solution:
    """The folded solution of a quiz."""

    children: tuple["Block", ...]


@dataclass(frozen=True)
class Details:
    """A folded block with a summary."""

    summary: tuple[Inline, ...]
    children: tuple["Block", ...]


@dataclass(frozen=True)
class Display:
    """A display of preformatted text (math in ASCII), maybe centered."""

    text: str
    centered: bool = False


# Kinds of the tokens of a grammar's alternative.
BNF_KINDS = ("nonterminal", "metavariable", "terminal", "ellipsis", "space")


@dataclass(frozen=True)
class BnfToken:
    """A token of a grammar's alternative: a nonterminal, a metavariable,
    a terminal, an ellipsis (``…``) or the space between two tokens."""

    kind: str
    text: str


@dataclass(frozen=True)
class BnfRow:
    """A row of a grammar: the nonterminal (on the first row of a rule),
    the separator (``::=`` or ``|``), the alternative and a note."""

    lhs: str
    separator: str
    alternative: tuple[BnfToken, ...]
    note: str


@dataclass(frozen=True)
class Bnf:
    """A grammar in BNF."""

    rows: tuple[BnfRow, ...]


@dataclass(frozen=True)
class TitlePage:
    """The title page of a volume."""

    anchor: str
    title: tuple[Inline, ...]
    authors: tuple[str, ...]
    children: tuple["Block", ...]


Block = (
    Heading
    | Paragraph
    | CodeBlock
    | Output
    | ListBlock
    | Quote
    | Epigraph
    | Definitions
    | Figure
    | Exercise
    | Quiz
    | Solution
    | Details
    | Display
    | Bnf
    | TitlePage
)

# --- Documents ---


@dataclass(frozen=True)
class Chapter:
    """A chapter: its page (``"Basics/"``), its file name, and its blocks
    (starting with its heading)."""

    volume: str
    path: str
    name: str
    anchor: str
    blocks: tuple[Block, ...]


@dataclass(frozen=True)
class Volume:
    """A volume of an edition."""

    edition: str
    key: str
    title_page: TitlePage
    chapters: tuple[Chapter, ...]


@dataclass(frozen=True)
class Edition:
    """An edition: its volumes in order."""

    key: str
    title: str
    description: str
    volumes: tuple[Volume, ...]


# --- Traversal ---


def child_blocks(block: Block) -> tuple[Block, ...]:
    """The blocks directly inside a block, in order."""
    if isinstance(block, ListBlock):
        return tuple(b for item in block.items for b in item)
    if isinstance(block, Definitions):
        return tuple(b for item in block.items for b in item.details)
    if isinstance(
        block, Quote | Epigraph | Exercise | Quiz | Solution | Details
    ):
        return block.children
    if isinstance(block, TitlePage):
        return block.children
    return ()


def block_paths(
    blocks: tuple[Block, ...], prefix: tuple[int, ...] = ()
) -> Iterator[tuple[tuple[int, ...], Block]]:
    """Every block with its address (indices from the outermost list),
    depth first, in document order."""
    for index, block in enumerate(blocks):
        path = (*prefix, index)
        yield path, block
        yield from block_paths(child_blocks(block), path)


def block_inlines(block: Block) -> tuple[Inline, ...]:
    """The inline content that a block holds itself (not its children's)."""
    if isinstance(block, Heading | Paragraph):
        return block.children
    if isinstance(block, Details):
        return block.summary
    if isinstance(block, TitlePage):
        return block.title
    if isinstance(block, Definitions):
        return tuple(i for item in block.items for i in item.term)
    return ()


def inline_children(inline: Inline) -> tuple[Inline, ...]:
    """The inlines inside an inline."""
    if isinstance(inline, Emph | Strong | Link | Term | Anchor):
        return inline.children
    if isinstance(inline, Citation):
        return inline.short + inline.full
    return ()


def walk_inlines(inlines: tuple[Inline, ...]) -> Iterator[Inline]:
    """Every inline at or below the given ones, in document order."""
    for inline in inlines:
        yield inline
        yield from walk_inlines(inline_children(inline))


def all_inlines(blocks: tuple[Block, ...]) -> Iterator[Inline]:
    """Every inline of the blocks, in document order."""
    for _, block in block_paths(blocks):
        yield from walk_inlines(block_inlines(block))


def inline_text(inlines: tuple[Inline, ...]) -> str:
    """The plain text of inlines (a soft break is a space; the full
    reference of a citation is left out, as it stands in the margin)."""
    return "".join(map(single_inline_text, inlines))


def single_inline_text(inline: Inline) -> str:
    """The plain text of one inline."""
    if isinstance(inline, Text):
        return inline.text
    if isinstance(inline, SoftBreak):
        return " "
    if isinstance(inline, Code):
        return inline.text
    if isinstance(inline, Citation):
        return inline_text(inline.short)
    return inline_text(inline_children(inline))


def chapter_anchors(chapter: Chapter) -> Iterator[str]:
    """Every anchor that a chapter defines, in document order."""
    for _, block in block_paths(chapter.blocks):
        if isinstance(block, Heading | TitlePage) and block.anchor:
            yield block.anchor
        if isinstance(block, CodeBlock):
            yield from (span.anchor for span in block.spans if span.anchor)
        for inline in walk_inlines(block_inlines(block)):
            if isinstance(inline, Anchor | Term):
                yield inline.name


def chapter_targets(chapter: Chapter) -> Iterator[Target]:
    """Every link target of a chapter, in document order."""
    for _, block in block_paths(chapter.blocks):
        if isinstance(block, CodeBlock):
            yield from (span.target for span in block.spans if span.target)
        for inline in walk_inlines(block_inlines(block)):
            if isinstance(inline, Link):
                yield inline.target

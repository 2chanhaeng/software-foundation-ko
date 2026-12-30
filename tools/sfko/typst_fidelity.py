"""Evidence that the model carries exactly the books' content.

For each chapter, the plain text of the model (prose and code, in order) is
compared with the text that a reader sees in the chapter's pages of the
multi-page HTML build (``_out/html-multi/``), extracted independently with
lxml: the same chrome is left out on both sides (permalinks, tables of
contents, hovers and proof states, form controls, drawings).  Prose is
compared without whitespace, which HTML collapses; the text of every block
of code is compared exactly, in order.
"""

import re
from collections.abc import Iterator
from dataclasses import dataclass
from pathlib import Path

import lxml.html
from lxml import etree

from .typst_model import (
    Anchor,
    Block,
    Bnf,
    Chapter,
    Citation,
    Code,
    CodeBlock,
    Definitions,
    Details,
    Display,
    Emph,
    Epigraph,
    Exercise,
    Figure,
    Heading,
    Inline,
    Link,
    ListBlock,
    Output,
    Paragraph,
    Quiz,
    Quote,
    SoftBreak,
    Solution,
    Strong,
    Term,
    Text,
    TitlePage,
    all_inlines,
)
from .typst_pages import HTML_MULTI_DIR, Book, book_dir
from .typst_read import EXERCISE_DESIGNATIONS

WHITESPACE_RE = re.compile(r"\s+")
# What a reader of the static pages does not see.
HIDDEN_XPATH = (
    "//*[contains(concat(' ', normalize-space(@class), ' '), ' {} ')]"
)
HIDDEN_CLASSES = (
    "permalink-widget",
    "section-toc",
    "hover-container",
    "hover-info",
    "tactic-state",
)
HIDDEN_TAGS = ("input", "svg", "script", "style")
CONTENT_XPATH = "//main/div[@class='content-wrapper']/section"
CODE_XPATH = (
    ".//pre[not(ancestor::pre)]"
    " | .//code[contains(concat(' ', @class, ' '), ' block ')"
    " and contains(concat(' ', @class, ' '), ' lean ')]"
)
CASE_PREFIX = "case "
HYPOTHESIS_COLON = " : "
EXERCISE_LABEL = "연습문제"
QUIZ_LABEL = "퀴즈"
SOLUTION_LABEL = "해답 보기"
MAX_SHOWN = 60


# --- The model's text ---


def inlines_text(inlines: tuple[Inline, ...], notes: bool = True) -> str:
    """The text of inlines as the page shows it (with the full references
    of citations unless ``notes`` is false)."""
    return "".join(inline_text(inline, notes) for inline in inlines)


def inline_text(inline: Inline, notes: bool = True) -> str:
    """The text of one inline as the page shows it."""
    if isinstance(inline, Text):
        return inline.text
    if isinstance(inline, SoftBreak):
        return " "
    if isinstance(inline, Code):
        return inline.text
    if isinstance(inline, Citation):
        full = inlines_text(inline.full, notes) if notes else ""
        return inlines_text(inline.short, notes) + full
    if isinstance(inline, Emph | Strong | Link | Term | Anchor):
        return inlines_text(inline.children, notes)
    raise TypeError(f"not an inline: {inline!r}")


def blocks_text(
    blocks: tuple[Block, ...], notes: bool = True
) -> Iterator[str]:
    """The text of blocks, piece by piece."""
    for block in blocks:
        yield from block_text(block, notes)


def block_text(block: Block, notes: bool = True) -> Iterator[str]:
    """The text of one block, as the page shows it."""
    if isinstance(block, Heading):
        yield block.number + " " + inlines_text(block.children, notes)
    elif isinstance(block, Paragraph):
        yield inlines_text(block.children, notes)
    elif isinstance(block, CodeBlock | Output | Display):
        yield block.text
    elif isinstance(block, ListBlock):
        for item in block.items:
            yield from blocks_text(item, notes)
    elif isinstance(block, Quote | Epigraph | Quiz | Solution):
        yield {Quiz: QUIZ_LABEL, Solution: SOLUTION_LABEL}.get(type(block), "")
        yield from blocks_text(block.children, notes)
    elif isinstance(block, Definitions):
        for item in block.items:
            yield inlines_text(item.term, notes)
            yield from blocks_text(item.details, notes)
    elif isinstance(block, Figure):
        yield ""
    elif isinstance(block, Exercise):
        yield exercise_header(block)
        yield from blocks_text(block.children, notes)
    elif isinstance(block, Details):
        yield inlines_text(block.summary, notes)
        yield from blocks_text(block.children, notes)
    elif isinstance(block, Bnf):
        for row in block.rows:
            note = f"({row.note})" if row.note else ""
            alternative = "".join(token.text for token in row.alternative)
            yield row.lhs + row.separator + alternative + note
    elif isinstance(block, TitlePage):
        yield inlines_text(block.title, notes)
        yield "".join(block.authors)
        yield from blocks_text(block.children, notes)
    else:
        raise TypeError(f"not a block: {block!r}")


def exercise_header(block: Exercise) -> str:
    """The header of an exercise box: ``연습문제 ★★ (name) (선택)``."""
    flags = (block.advanced, block.optional, block.manual)
    parts = tuple(
        name
        for name, on in zip(EXERCISE_DESIGNATIONS, flags, strict=True)
        if on
    )
    level = f" ({', '.join(parts)})" if parts else ""
    return f"{EXERCISE_LABEL} {'★' * block.stars} ({block.name}){level}"


def citation_notes(blocks: tuple[Block, ...]) -> tuple[str, ...]:
    """The full references of the citations of blocks, in order."""
    return tuple(
        inlines_text(inline.full)
        for inline in all_inlines(blocks)
        if isinstance(inline, Citation)
    )


def code_texts(blocks: tuple[Block, ...]) -> Iterator[str]:
    """The text of every block of code, in order."""
    for block in blocks:
        if isinstance(block, CodeBlock | Output | Display):
            yield block.text
        elif isinstance(block, ListBlock):
            for item in block.items:
                yield from code_texts(item)
        elif isinstance(block, Definitions):
            for item in block.items:
                yield from code_texts(item.details)
        elif isinstance(
            block,
            Quote
            | Epigraph
            | Quiz
            | Solution
            | Exercise
            | Details
            | TitlePage,
        ):
            yield from code_texts(block.children)


# --- The pages' text ---


def page_file(book: Book, path: str) -> Path:
    """The HTML file of a page of the multi-page build."""
    return (
        book_dir(book.edition, book.volume)
        / HTML_MULTI_DIR
        / path
        / ("index.html")
    )


def page_content(file: Path) -> etree._Element:
    """The content of a page, without what a reader does not see."""
    tree = lxml.html.parse(str(file))
    sections = tree.xpath(CONTENT_XPATH)
    if len(sections) != 1:
        raise ValueError(f"{file}: no content section")
    section = sections[0]
    for name in HIDDEN_CLASSES:
        for element in section.xpath("." + HIDDEN_XPATH.format(name)):
            element.drop_tree()
    for tag in HIDDEN_TAGS:
        for element in section.iter(tag):
            element.drop_tree()
    for heading in section.xpath(".//section/h2[not(@id)]"):
        if (heading.text or "").strip() == "Contents":
            heading.getparent().drop_tree()
    return section


def goal_text(element: etree._Element) -> str:
    """The text of Lean code or a message as Verso's CSS sets a goal: the
    name of a case after ``case `` on a line of its own, each hypothesis on
    a line of its own, `` : `` between a hypothesis and its type."""
    for name in element.xpath(".//*[@class='goal-name']"):
        name.text = CASE_PREFIX + (name.text or "")
    for label in element.xpath(".//label[@class='case-label']"):
        label.tail = "\n" + (label.tail or "")
    for colon in element.xpath(".//span[@class='colon']"):
        colon.text = HYPOTHESIS_COLON
    for hypothesis in element.xpath(".//span[@class='hypothesis']"):
        hypothesis.tail = "\n" + (hypothesis.tail or "")
    return element.text_content()


def element_code_text(element: etree._Element) -> str:
    """The text of a block of code as the page shows it: HTML drops a line
    break right after ``<pre>``, and a final line break makes no line."""
    text = goal_text(element)
    if element.tag == "pre" and (element.text or "").startswith("\n"):
        text = text[1:]
    return text.removesuffix("\n")


def html_code_texts(content: etree._Element) -> Iterator[str]:
    """The text of every block of code of a page, in order."""
    for element in content.xpath(CODE_XPATH):
        yield element_code_text(element)


def compact(text: str) -> str:
    """Text without whitespace."""
    return WHITESPACE_RE.sub("", text)


@dataclass(frozen=True)
class Difference:
    """Where the model's text of a chapter differs from its pages'."""

    chapter: str
    kind: str
    model: str
    pages: str

    def __str__(self) -> str:
        return (
            f"{self.chapter}: {self.kind}: model {self.model!r} "
            f"≠ pages {self.pages!r}"
        )


def first_difference(left: str, right: str) -> int:
    """The index of the first character where two texts differ."""
    return next(
        (
            i
            for i, (a, b) in enumerate(zip(left, right, strict=False))
            if a != b
        ),
        min(len(left), len(right)),
    )


def excerpt(text: str, index: int) -> str:
    """Some text around an index."""
    return text[max(0, index - 20) : index + MAX_SHOWN]


def compare_codes(
    name: str, model_codes: tuple[str, ...], page_codes: tuple[str, ...]
) -> tuple[Difference, ...]:
    """The first difference between two lists of code texts, if any."""
    if model_codes == page_codes:
        return ()
    index = next(
        (
            i
            for i, (a, b) in enumerate(
                zip(model_codes, page_codes, strict=False)
            )
            if a != b
        ),
        min(len(model_codes), len(page_codes)),
    )
    model_code = model_codes[index] if index < len(model_codes) else ""
    page_code = page_codes[index] if index < len(page_codes) else ""
    at = first_difference(model_code, page_code)
    return (
        Difference(
            name,
            f"code block {index} of {len(model_codes)}/{len(page_codes)}",
            excerpt(model_code, at),
            excerpt(page_code, at),
        ),
    )


def compare_text(
    name: str, kind: str, model: str, page: str
) -> tuple[Difference, ...]:
    """The first difference between two texts, without whitespace."""
    model, page = compact(model), compact(page)
    if model == page:
        return ()
    at = first_difference(model, page)
    return (Difference(name, kind, excerpt(model, at), excerpt(page, at)),)


def compare_chapter(book: Book, chapter: Chapter) -> tuple[Difference, ...]:
    """Compares a chapter's model with its pages."""
    pages = tuple(
        page_content(page_file(book, page.path))
        for page in book.pages
        if page.path.startswith(chapter.path) and page.depth >= 1
    )
    name = f"{book.key}/{chapter.name}"
    page_codes = tuple(
        code for page in pages for code in html_code_texts(page)
    )
    return compare_codes(
        name, tuple(code_texts(chapter.blocks)), page_codes
    ) + compare_text(
        name,
        "text",
        "".join(blocks_text(chapter.blocks)),
        "".join(page.text_content() for page in pages),
    )


def compare_edition(loaded) -> tuple[Difference, ...]:
    """Compares every chapter of an edition with its pages."""
    books = {book.volume: book for book in loaded.books}
    return tuple(
        difference
        for volume in loaded.edition.volumes
        for chapter in volume.chapters
        for difference in compare_chapter(books[volume.key], chapter)
    )

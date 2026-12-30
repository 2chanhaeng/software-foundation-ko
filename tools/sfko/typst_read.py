"""Reading the rendered pages of a book into the document model.

Only what a reader of the books sees is kept: hovers, proof states behind
toggles, permalinks, form controls, the tables of contents (which Typst
makes itself), the links and highlighting of Lean's code tokens, and the
labels that the Lean edition's boxes print (``연습문제``, ``퀴즈``,
``해답 보기``, which the Typst library prints) are left out.  Every other
element must be one that the rules here know: an unknown element stops the
conversion with its place (``ConversionError``), so that nothing is dropped
silently.  ``typst_inventory`` lists every kind of element with what
becomes of it.
"""

import html
import re
from collections.abc import Callable
from dataclasses import dataclass, replace
from functools import reduce
from itertools import accumulate

from .typst_links import EditionIndex, is_permalink, resolve_href
from .typst_model import (
    SEVERITIES,
    Anchor,
    Block,
    Bnf,
    BnfRow,
    BnfToken,
    Chapter,
    Citation,
    Code,
    CodeBlock,
    CodeSpan,
    Definition,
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
    Target,
    Term,
    Text,
    TitlePage,
    Volume,
    block_paths,
    child_blocks,
    inline_text,
)
from .typst_pages import Book, Element, Node, Page, Raw, text_content

HEADING_TAGS = ("h1", "h2", "h3", "h4", "h5", "h6")
BLOCK_TAGS = frozenset(
    {
        "blockquote",
        "details",
        "div",
        "dl",
        "ol",
        "p",
        "pre",
        "section",
        "table",
        "ul",
        *HEADING_TAGS,
    }
)
# Lean code: parts that only work interactively, or repeat other parts
# (verso-press's HIDDEN_CODE_CLASSES).
HIDDEN_CODE_CLASSES = frozenset(
    {"hover-container", "hover-info", "tactic-state", "narrow-only"}
)
# Lean code: structure that adds no text of its own.
TRANSPARENT_CODE_CLASSES = frozenset(
    {
        "conclusion",
        "goal",
        "goal-name",
        "highlighted",
        "hypotheses",
        "inter-text",
        "labeled-case",
        "name",
        "prefix",
        "tactic",
        "text",
        "type",
        "verso-message",
        "wide-only",
        "has-info",
        *SEVERITIES,
    }
)
# Lean code: the highlighting classes of tokens.
TOKEN_CLASSES = frozenset(
    {
        "anon-ctor",
        "bracket",
        "built-in",
        "char",
        "comment",
        "const",
        "delim",
        "delimiter",
        "doc-comment",
        "interpolation",
        "keyword",
        "level-const",
        "level-op",
        "level-var",
        "line",
        "literal",
        "module-name",
        "number",
        "operator",
        "option",
        "punctuation",
        "separator",
        "sort",
        "string",
        "token",
        "typed",
        "unknown",
        "var",
        "wildcard",
        "block",
    }
)
CODE_TEXT_TAGS = frozenset({"span", "a", "label"})
LANGUAGE_PREFIX = "language-"
LINK_CLASSES = frozenset({"technical-term"})
STARS_RE = re.compile(r"stars-([1-9])")
# Verso's number of a heading: "2.1." and a non-breaking space; the front
# page's title has the space alone.
HEADING_NUMBER_RE = re.compile(r"((?:\d+\.)*)\xa0")
EXERCISE_LABEL = "연습문제"
QUIZ_LABEL = "퀴즈"
SOLUTION_LABEL = "해답"
SOLUTION_SHOW = " 보기"
EXERCISE_NAME_RE = re.compile(r"\((.*)\)", re.DOTALL)
EXERCISE_LEVEL_RE = re.compile(r" \((.*)\)", re.DOTALL)
# The designations of an exercise, in the order that Verso writes them.
EXERCISE_DESIGNATIONS = ("고급", "선택", "수동 채점")
CITATION_AUTHOR_RE = re.compile(r"(.+?)(?:, |\sand\s|\s\()")
CITATION_YEAR_RE = re.compile(r"\b\d{4}\b")
SVG_LABEL_RE = re.compile(r'<svg\b[^>]*\baria-label="([^"]*)"')
SVG_TITLE_RE = re.compile(r"<title>(.*?)</title>", re.DOTALL)
BNF_TOKEN_CLASSES = {
    ("bnf-nt",): "nonterminal",
    ("bnf-mv",): "metavariable",
    ("bnf-kw",): "terminal",
    ("bnf-ellipsis",): "ellipsis",
}
WIDTH_STYLE_RE = re.compile(r"width:\s*([0-9.]+[a-z]+)")
NEWLINE = "\n"
# A goal in Lean's messages: how Verso's CSS sets its parts apart.
CASE_PREFIX = "case "
HYPOTHESIS_COLON = " : "
BLANK_RE = re.compile(r"[ \t\n\r\f]*")


class ConversionError(Exception):
    """An element that the converter does not know, or a broken book."""


@dataclass(frozen=True)
class Context:
    """Where the reader is: the volume, the page, and the ids of the
    edition (for links)."""

    volume: str
    page: str
    depth: int
    index: EditionIndex

    def fail(self, message: str) -> ConversionError:
        """An error at the current page."""
        return ConversionError(f"{self.volume}/{self.page}: {message}")


def is_blank(node: Node) -> bool:
    """Whether a node is whitespace only (skipped between blocks)."""
    return isinstance(node, str) and BLANK_RE.fullmatch(node) is not None


def is_block(node: Node) -> bool:
    """Whether a node is a block element."""
    if isinstance(node, Raw):
        return True
    if not isinstance(node, Element):
        return False
    return node.tag in BLOCK_TAGS or (
        node.tag == "code" and is_lean(node) and node.has_class("block")
    )


def is_lean(element: Element) -> bool:
    """Whether an element is Lean code that Verso highlighted."""
    return element.has_class("hl") and element.has_class("lean")


def element_children(element: Element) -> tuple[Element, ...]:
    """The child elements (no text)."""
    return tuple(c for c in element.children if isinstance(c, Element))


def only_text(ctx: Context, element: Element) -> str:
    """The text of an element that must hold text only."""
    if any(not isinstance(c, str) for c in element.children):
        raise ctx.fail(f"{element.describe()} holds more than text")
    return "".join(element.children)


# --- Code ---


def visible_code(text: str, pre: bool) -> str:
    """The text of code as the reader sees it: without the line break that
    HTML drops after ``<pre>``, and without a final line break (which makes
    no line of its own)."""
    if pre and text.startswith(NEWLINE):
        text = text[1:]
    return text.removesuffix(NEWLINE)


def lean_text(ctx: Context, node: Node) -> str:
    """The visible text of Lean code or a Lean message."""
    if isinstance(node, str):
        return node
    if isinstance(node, Raw):
        raise ctx.fail("verbatim markup in Lean code")
    names = frozenset(node.classes)
    if node.tag == "input" or names & HIDDEN_CODE_CLASSES:
        return ""
    inner = "".join(lean_text(ctx, child) for child in node.children)
    if node.tag == "label" and names == {"case-label"}:
        return CASE_PREFIX + inner + NEWLINE
    if node.tag == "span" and names == {"colon"}:
        return HYPOTHESIS_COLON
    if node.tag == "span" and names == {"hypothesis"}:
        return inner + NEWLINE
    known = node.tag in CODE_TEXT_TAGS and names <= (
        TRANSPARENT_CODE_CLASSES | TOKEN_CLASSES
    )
    if not known:
        raise ctx.fail(f"unknown element in Lean code: {node.describe()}")
    return inner


def lean_code(ctx: Context, element: Element) -> str:
    """The visible text of a Lean element's children."""
    return "".join(lean_text(ctx, child) for child in element.children)


def code_language(element: Element) -> str | None:
    """The language that ``language-NAME`` classes give, if they do."""
    names = element.classes
    if names and all(name.startswith(LANGUAGE_PREFIX) for name in names):
        return names[0].removeprefix(LANGUAGE_PREFIX)
    return None


def code_piece(ctx: Context, node: Node) -> tuple[str, CodeSpan | None]:
    """One piece of linked code: its text, and the span (positions relative
    to the piece) of a link or anchor around it."""
    if isinstance(node, str):
        return node, None
    if isinstance(node, Element) and node.tag == "a" and node.attr("href"):
        text = only_text(ctx, node)
        target = resolve_link(ctx, node.attr("href") or "")
        return text, CodeSpan(0, len(text), target=target)
    if (
        isinstance(node, Element)
        and node.tag == "span"
        and node.attr_names == ("id",)
    ):
        text = only_text(ctx, node)
        return text, CodeSpan(0, len(text), anchor=node.id)
    raise ctx.fail(f"unknown element in code: {describe(node)}")


def linked_code(ctx: Context, element: Element, language: str) -> CodeBlock:
    """A ``pre`` of code in a language, with the links and anchors of its
    identifiers."""
    pieces = tuple(code_piece(ctx, child) for child in element.children)
    text = "".join(piece for piece, _ in pieces)
    starts = accumulate((len(piece) for piece, _ in pieces), initial=0)
    shift = 1 if text.startswith(NEWLINE) else 0
    visible = visible_code(text, pre=True)
    spans = tuple(
        replace(span, start=start - shift, stop=start - shift + span.stop)
        for (_, span), start in zip(pieces, starts, strict=False)
        if span is not None and span.stop > 0
    )
    if any(span.stop > len(visible) or span.start < 0 for span in spans):
        raise ctx.fail("a link of code lies outside its visible text")
    return CodeBlock(visible, language, spans)


def describe(node: Node) -> str:
    """How errors name a node."""
    if isinstance(node, Element):
        return node.describe()
    if isinstance(node, Raw):
        return f"verbatim markup {node.markup[:30]!r}"
    return f"text {node[:30]!r}"


# --- Inlines ---


def resolve_link(ctx: Context, href: str) -> Target:
    """Where an ``href`` leads, or an error at this page."""
    try:
        return resolve_href(ctx.index, ctx.volume, href)
    except Exception as error:
        raise ctx.fail(str(error)) from error


def text_inlines(text: str) -> tuple[Inline, ...]:
    """Text, with its line breaks as soft breaks."""
    lines = text.split(NEWLINE)
    return tuple(
        inline
        for number, line in enumerate(lines)
        for inline in ((SoftBreak(),) if number else ())
        + ((Text(line),) if line else ())
    )


def read_inlines(ctx: Context, nodes: tuple[Node, ...]) -> tuple[Inline, ...]:
    """Reads nodes as inline content."""
    inlines = tuple(
        inline for node in nodes for inline in read_inline(ctx, node)
    )
    return attach_citations(ctx, inlines)


def read_inline(ctx: Context, node: Node) -> tuple[Inline, ...]:
    """Reads one node as inline content."""
    if isinstance(node, str):
        return text_inlines(node)
    if isinstance(node, Raw):
        raise ctx.fail(f"verbatim markup in running text: {describe(node)}")
    tag, names = node.tag, node.classes
    children = node.children
    if tag == "em" and not names:
        return (Emph(read_inlines(ctx, children)),)
    if tag == "strong" and not names:
        return (Strong(read_inlines(ctx, children)),)
    if tag == "code" and not names:
        return (Code(only_text(ctx, node)),)
    if tag == "code" and is_lean(node) and "inline" in names:
        return (Code(lean_code(ctx, node), "lean"),)
    if tag == "a" and node.attr("href") and set(names) <= LINK_CLASSES:
        href = node.attr("href") or ""
        if is_permalink(href):
            raise ctx.fail(f"a permalink outside a heading: {href}")
        return (Link(resolve_link(ctx, href), read_inlines(ctx, children)),)
    if tag == "span" and "permalink-widget" in names:
        return ()
    if tag == "span" and not names and node.attr_names == ("id",):
        return (Anchor(node.id, read_inlines(ctx, children)),)
    if tag == "span" and names == ("def-technical-term",) and node.id:
        return (Term(node.id, read_inlines(ctx, children)),)
    if tag == "span" and names == ("marginalia",):
        return (marginal_note(ctx, node),)
    raise ctx.fail(f"unknown inline element: {node.describe()}")


def marginal_note(ctx: Context, node: Element) -> Citation:
    """``span.marginalia > span.note > span.citation``: the full reference
    of a citation, which Verso sets in the margin (its text in the sentence
    is found by ``attach_citations``)."""
    match element_children(node):
        case (note,) if note.classes == ("note",):
            match element_children(note):
                case (citation,) if citation.classes == ("citation",):
                    return Citation((), read_inlines(ctx, citation.children))
    raise ctx.fail(f"unknown marginal note: {node.describe()}")


def citation_start(ctx: Context, before: str, full: tuple[Inline, ...]) -> int:
    """Where the text of a citation in its sentence starts: Verso writes
    ``Surname (2002)``, ``Surname and Other (2002)``, ``Surname et al.
    (2002)`` or the same in parentheses (``(Surname, 2002)``) right before
    the note, after the first author's surname and the year of the full
    reference."""
    reference = inline_text(full)
    author = CITATION_AUTHOR_RE.match(reference)
    year = CITATION_YEAR_RE.search(reference)
    if not author or not year:
        raise ctx.fail(f"a citation without author or year: {reference}")
    surname = author[1].split()[-1]
    pattern = re.compile(
        rf"\(?{re.escape(surname)}(?:\sand\s\S+|\set\sal\.)?,?\s\(?"
        rf"{year[0]}\)"
    )
    surnames = tuple(re.finditer(rf"\b{re.escape(surname)}\b", before))
    start = surnames[-1].start() if surnames else 0
    start -= 1 if before[start - 1 : start] == "(" else 0
    if not surnames or not pattern.fullmatch(before, start):
        raise ctx.fail(f"no citation text before the note: {reference}")
    return start


def split_inlines(
    ctx: Context, inlines: tuple[Inline, ...], offset: int
) -> tuple[tuple[Inline, ...], tuple[Inline, ...]]:
    """Inlines cut at an offset of their plain text, which must fall at
    their edges or inside text."""
    position = 0
    for index, inline in enumerate(inlines):
        length = len(inline_text((inline,)))
        if position <= offset < position + length or (
            offset == position and length == 0
        ):
            if offset == position:
                return inlines[:index], inlines[index:]
            if not isinstance(inline, Text):
                raise ctx.fail("a citation starts inside markup")
            cut = offset - position
            head, tail = Text(inline.text[:cut]), Text(inline.text[cut:])
            return (*inlines[:index], head), (tail, *inlines[index + 1 :])
        position += length
    return inlines, ()


def attach_citations(
    ctx: Context, inlines: tuple[Inline, ...]
) -> tuple[Inline, ...]:
    """Inlines with the text of each citation (before its note) moved into
    the citation."""
    result: tuple[Inline, ...] = ()
    for inline in inlines:
        if isinstance(inline, Citation) and not inline.short:
            before = inline_text(result)
            start = citation_start(ctx, before, inline.full)
            head, short = split_inlines(ctx, result, start)
            result = (*head, Citation(short, inline.full))
        else:
            result = (*result, inline)
    return result


def trim_inlines(inlines: tuple[Inline, ...]) -> tuple[Inline, ...]:
    """Inlines without blank text and soft breaks at both ends."""

    def blank(inline: Inline) -> bool:
        return isinstance(inline, SoftBreak) or (
            isinstance(inline, Text) and not inline.text.strip(" \t")
        )

    start = next((i for i, x in enumerate(inlines) if not blank(x)), 0)
    stop = len(inlines) - next(
        (i for i, x in enumerate(reversed(inlines)) if not blank(x)), 0
    )
    trimmed = inlines[start:stop]
    if not trimmed:
        return ()
    first, last = trimmed[0], trimmed[-1]
    if isinstance(first, Text):
        trimmed = (Text(first.text.lstrip(" \t")), *trimmed[1:])
    if isinstance(last, Text) and len(trimmed) > 0:
        trimmed = (*trimmed[:-1], Text(trimmed[-1].text.rstrip(" \t")))
    return tuple(
        x for x in trimmed if not (isinstance(x, Text) and not x.text)
    )


# --- Blocks ---


def read_blocks(ctx: Context, nodes: tuple[Node, ...]) -> tuple[Block, ...]:
    """Reads nodes as blocks; loose inline content becomes paragraphs."""
    groups: list[tuple[bool, list[Node]]] = []
    for node in nodes:
        block = is_block(node)
        if groups and groups[-1][0] == block:
            groups[-1][1].append(node)
        else:
            groups.append((block, [node]))
    return tuple(
        block
        for is_blocks, group in groups
        for block in (
            tuple(b for node in group for b in read_block(ctx, node))
            if is_blocks
            else loose_paragraph(ctx, tuple(group))
        )
    )


def loose_paragraph(
    ctx: Context, nodes: tuple[Node, ...]
) -> tuple[Block, ...]:
    """Inline content between blocks, as a paragraph (or nothing)."""
    if all(is_blank(node) for node in nodes):
        return ()
    inlines = trim_inlines(read_inlines(ctx, nodes))
    return (Paragraph(inlines),) if inlines else ()


def heading(ctx: Context, element: Element) -> Heading:
    """A heading, its level counted from the chapter, without Verso's
    number and permalink."""
    level = ctx.depth - 1 + int(element.tag[1])
    inlines = read_inlines(ctx, element.children)
    number = ""
    if inlines and isinstance(inlines[0], Text):
        found = HEADING_NUMBER_RE.match(inlines[0].text)
        if found:
            number = found[1]
            rest = inlines[0].text[found.end() :]
            inlines = ((Text(rest),) if rest else ()) + inlines[1:]
    if not element.id:
        raise ctx.fail(f"a heading without an id: {text_content(element)}")
    return Heading(level, element.id, trim_inlines(inlines), number)


def is_contents(element: Element) -> bool:
    """Whether a ``section`` is the front page's table of contents."""
    children = element_children(element)
    return (
        len(children) == 2
        and children[0].tag == "h2"
        and not children[0].id
        and children[1].tag == "ol"
        and children[1].classes == ("section-toc",)
    )


def read_block(ctx: Context, node: Node) -> tuple[Block, ...]:
    """Reads one block element."""
    if isinstance(node, Raw):
        raise ctx.fail(f"verbatim markup among blocks: {describe(node)}")
    assert isinstance(node, Element)
    tag, names = node.tag, node.classes
    language = code_language(node)
    if tag == "pre" and language:
        return (linked_code(ctx, node, language),)
    if tag == "section" and not names:
        return () if is_contents(node) else read_blocks(ctx, node.children)
    if tag in HEADING_TAGS:
        return (heading(ctx, node),)
    if tag == "p" and not names:
        if any(is_block(child) for child in node.children):
            raise ctx.fail("a paragraph holds blocks")
        inlines = trim_inlines(read_inlines(ctx, node.children))
        return (Paragraph(inlines),) if inlines else ()
    if tag == "pre" and not names:
        return (CodeBlock(visible_code(only_text(ctx, node), pre=True)),)
    if tag == "pre" and is_lean(node) and "lean-output" in names:
        return (lean_output(ctx, node),)
    if tag == "code" and is_lean(node) and "block" in names:
        return (CodeBlock(visible_code(lean_code(ctx, node), False), "lean"),)
    if tag in ("ul", "ol") and not names:
        return (list_block(ctx, node),)
    if tag == "ol" and names == ("section-toc",):
        return ()
    if tag == "blockquote" and not names:
        return (Quote(read_blocks(ctx, node.children)),)
    if tag == "dl" and not names:
        return (definitions(ctx, node),)
    if tag == "div" and names == ("titlepage",):
        return (title_page(ctx, node),)
    if tag == "div" and names == ("diagram",):
        return (figure(ctx, node),)
    if tag == "div" and "sf-exercise" in names:
        return (exercise(ctx, node),)
    if tag == "div" and names == ("sf-quiz",):
        return (quiz(ctx, node),)
    if tag == "details" and names == ("sf-quiz-solution",):
        return (solution(ctx, node),)
    if tag == "details" and names == ("sf-details",):
        return (details(ctx, node),)
    if tag == "div" and names in (("sf-display",), ("sf-display-centered",)):
        return (display(ctx, node),)
    if tag == "div" and names == ("sf-bnf",):
        return (bnf(ctx, node),)
    if tag == "div" and names == ("sf-quote",):
        return (Epigraph(read_blocks(ctx, node.children)),)
    raise ctx.fail(f"unknown block element: {node.describe()}")


def lean_output(ctx: Context, element: Element) -> Output:
    """A message of Lean below code (``pre.lean-output``)."""
    severities = tuple(n for n in element.classes if n in SEVERITIES)
    if len(severities) != 1:
        raise ctx.fail(f"Lean output without severity: {element.describe()}")
    return Output(severities[0], visible_code(lean_code(ctx, element), True))


def list_block(ctx: Context, element: Element) -> ListBlock:
    """A list; every child must be an item."""
    items = tuple(c for c in element.children if not is_blank(c))
    if not all(isinstance(c, Element) and c.tag == "li" for c in items):
        raise ctx.fail(f"stray content in a list: {element.describe()}")
    start = int(element.attr("start") or "1")
    return ListBlock(
        element.tag == "ol",
        start,
        tuple(
            read_blocks(ctx, item.children)
            for item in items
            if isinstance(item, Element)
        ),
    )


def definitions(ctx: Context, element: Element) -> Definitions:
    """A definition list of ``dt``/``dd`` pairs."""
    parts = tuple(c for c in element.children if not is_blank(c))
    if not all(
        isinstance(c, Element) and c.tag in ("dt", "dd") for c in parts
    ):
        raise ctx.fail("stray content in a definition list")
    items: list[Definition] = []
    for part in parts:
        assert isinstance(part, Element)
        if part.tag == "dt":
            term = trim_inlines(read_inlines(ctx, part.children))
            items.append(Definition(term, ()))
        elif items:
            last = items[-1]
            details = read_blocks(ctx, part.children)
            items[-1] = Definition(last.term, last.details + details)
        else:
            raise ctx.fail("a description before any term")
    return Definitions(tuple(items))


def title_page(ctx: Context, element: Element) -> TitlePage:
    """The title page: its title, authors and notes."""
    children = element_children(element)
    match children:
        case (title, authors, *rest) if (
            title.tag == "h1" and authors.classes == ("authors",)
        ):
            names = tuple(
                only_text(ctx, a)
                for a in element_children(authors)
                if a.classes == ("author",)
            )
            if len(names) != len(element_children(authors)):
                raise ctx.fail("unknown content among the authors")
            head = heading(ctx, title)
            return TitlePage(
                title.id,
                head.children,
                names,
                read_blocks(ctx, tuple(rest)),
            )
    raise ctx.fail("unknown title page")


def figure(ctx: Context, element: Element) -> Figure:
    """A drawing: the SVG that Verso copies into the page."""
    drawings = tuple(c for c in element.children if not is_blank(c))
    match drawings:
        case (Raw(markup=markup),) if (
            markup.lstrip().startswith("<svg") and not element.id
        ):
            style = element.attr("style") or ""
            width = WIDTH_STYLE_RE.search(style)
            return Figure(
                "",
                markup.strip(),
                svg_description(markup),
                width[1] if width else "",
            )
    raise ctx.fail("unknown content in a diagram")


def svg_description(markup: str) -> str:
    """What a drawing shows: its ``aria-label``, else its ``title``."""
    found = SVG_LABEL_RE.search(markup) or SVG_TITLE_RE.search(markup)
    return html.unescape(found[1]).strip() if found else ""


def designations(ctx: Context, level: str) -> tuple[bool, bool, bool]:
    """Whether an exercise is advanced, optional, manually graded, from
    its designation (``고급, 선택, 수동 채점``, any of them, in order)."""
    parts = tuple(level.split(", ")) if level else ()
    flags = tuple(name in parts for name in EXERCISE_DESIGNATIONS)
    expected = tuple(
        name
        for name, on in zip(EXERCISE_DESIGNATIONS, flags, strict=True)
        if on
    )
    if parts != expected:
        raise ctx.fail(f"unknown designation of an exercise: {level!r}")
    return flags[0], flags[1], flags[2]


def exercise(ctx: Context, element: Element) -> Exercise:
    """An exercise box of the Lean edition and its header."""
    stars = tuple(
        int(found[1])
        for name in element.classes
        if (found := STARS_RE.fullmatch(name))
    )
    children = tuple(c for c in element.children if not is_blank(c))
    if (
        len(stars) != 1
        or set(element.classes) != {"sf-exercise", f"stars-{stars[0]}"}
        or not children
        or not isinstance(children[0], Element)
        or children[0].classes != ("sf-exercise-header",)
    ):
        raise ctx.fail(f"unknown exercise: {element.describe()}")
    header = element_children(children[0])
    parts = {part.classes[0]: only_text(ctx, part) for part in header}
    name = EXERCISE_NAME_RE.fullmatch(parts.get("sf-exercise-name", ""))
    level = EXERCISE_LEVEL_RE.fullmatch(parts.get("sf-exercise-level", " ()"))
    expected = {
        "sf-exercise-label",
        "sf-exercise-stars",
        "sf-exercise-name",
    } | ({"sf-exercise-level"} if "sf-exercise-level" in parts else set())
    if (
        set(parts) != expected
        or len(header) != len(expected)
        or parts["sf-exercise-label"] != EXERCISE_LABEL
        or parts["sf-exercise-stars"] != "★" * stars[0]
        or not name
        or not level
        or text_content(children[0])
        != " ".join(
            (EXERCISE_LABEL, "★" * stars[0], parts["sf-exercise-name"])
        )
        + parts.get("sf-exercise-level", "")
    ):
        raise ctx.fail(f"unknown exercise header: {text_content(header[0])}")
    advanced, optional, manual = designations(ctx, level[1])
    return Exercise(
        stars[0],
        name[1],
        read_blocks(ctx, children[1:]),
        advanced,
        optional,
        manual,
    )


def quiz(ctx: Context, element: Element) -> Quiz:
    """A quiz box; its label (``퀴즈``) is the library's to print."""
    children = tuple(c for c in element.children if not is_blank(c))
    match children:
        case (Element(tag="p") as label, *rest) if (
            label.classes == ("sf-quiz-label",)
            and text_content(label) == QUIZ_LABEL
        ):
            return Quiz(read_blocks(ctx, tuple(rest)))
    raise ctx.fail("unknown quiz")


def summary_of(ctx: Context, element: Element) -> tuple[Element, tuple]:
    """The ``summary.sf-summary`` of a ``details`` and the other children."""
    children = tuple(c for c in element.children if not is_blank(c))
    match children:
        case (Element(tag="summary") as summary, *rest) if summary.classes == (
            "sf-summary",
        ):
            return summary, tuple(rest)
    raise ctx.fail(f"no summary: {element.describe()}")


def solution(ctx: Context, element: Element) -> Solution:
    """The solution of a quiz; its summary (``해답 보기``) is the
    library's to print."""
    summary, rest = summary_of(ctx, element)
    match rest:
        case (Element(tag="div") as body,) if text_content(
            summary
        ) == SOLUTION_LABEL + SOLUTION_SHOW and body.classes == (
            "sf-quiz-solution-body",
        ):
            return Solution(read_blocks(ctx, body.children))
    raise ctx.fail("unknown quiz solution")


def details(ctx: Context, element: Element) -> Details:
    """A folded block with its summary (the text of its ``strong``)."""
    summary, rest = summary_of(ctx, element)
    match tuple(c for c in summary.children if not is_blank(c)):
        case (Element(tag="strong") as strong,) if not strong.classes:
            return Details(
                read_inlines(ctx, strong.children), read_blocks(ctx, rest)
            )
    raise ctx.fail("unknown details summary")


def display(ctx: Context, element: Element) -> Display:
    """``div.sf-display > pre > code``: preformatted text set apart."""
    match tuple(c for c in element.children if not is_blank(c)):
        case (Element(tag="pre", attrs=()) as pre,):
            match pre.children:
                case (Element(tag="code", attrs=()) as code,):
                    text = visible_code(only_text(ctx, code), pre=False)
                    centered = element.classes == ("sf-display-centered",)
                    return Display(text, centered)
    raise ctx.fail(f"unknown display: {element.describe()}")


def bnf_tokens(ctx: Context, cell: Element) -> tuple[BnfToken, ...]:
    """The tokens of a grammar's alternative: the HTML of each (``em`` for
    a nonterminal or metavariable, ``strong`` for a terminal, ``span`` for
    an ellipsis) and the spaces between them."""
    return tuple(bnf_token(ctx, node) for node in cell.children)


def bnf_token(ctx: Context, node: Node) -> BnfToken:
    """One token of a grammar's alternative."""
    if isinstance(node, str) and not node.strip():
        return BnfToken("space", node)
    if isinstance(node, Element) and node.classes in BNF_TOKEN_CLASSES:
        kind = BNF_TOKEN_CLASSES[node.classes]
        return BnfToken(kind, only_text(ctx, node))
    raise ctx.fail(f"unknown part of a grammar: {describe(node)}")


def bnf(ctx: Context, element: Element) -> Bnf:
    """A grammar: rows of nonterminal, separator, alternative, note."""
    match element_children(element):
        case (Element(tag="table", attrs=()) as table,):
            rows = tuple(
                bnf_row(ctx, row)
                for row in table.children
                if not is_blank(row)
            )
            if not rows or not rows[0].lhs:
                raise ctx.fail("a grammar without a first rule")
            return Bnf(rows)
    raise ctx.fail("unknown grammar")


def bnf_row(ctx: Context, row: Node) -> BnfRow:
    """A row of a grammar: the left-hand side (a nonterminal, on the first
    row of a rule only), the separator, the alternative, the note."""
    if not isinstance(row, Element) or row.tag != "tr":
        raise ctx.fail("stray content in a grammar")
    cells = element_children(row)
    if tuple(cell.classes for cell in cells) != (
        ("bnf-lhs",),
        ("bnf-sep",),
        ("bnf-alt",),
        ("bnf-note",),
    ):
        raise ctx.fail("unknown row of a grammar")
    lhs, separator, alternative, note = cells
    lhs_tokens = tuple(
        token for token in bnf_tokens(ctx, lhs) if token.kind != "space"
    )
    if lhs_tokens and (
        len(lhs_tokens) != 1 or lhs_tokens[0].kind != "nonterminal"
    ):
        raise ctx.fail("unknown left-hand side of a grammar")
    note_text = only_text(ctx, note).strip()
    if note_text and not (
        note_text.startswith("(") and note_text.endswith(")")
    ):
        raise ctx.fail(f"unknown note of a grammar: {note_text!r}")
    expected = "::=" if lhs_tokens else "|"
    if only_text(ctx, separator) != expected:
        raise ctx.fail(f"unknown separator of a grammar: {separator}")
    return BnfRow(
        lhs_tokens[0].text if lhs_tokens else "",
        expected,
        bnf_tokens(ctx, alternative),
        note_text[1:-1],
    )


# --- Chapters and volumes ---


def read_page(
    index: EditionIndex, volume: str, page: Page
) -> tuple[Block, ...]:
    """The blocks of one page."""
    ctx = Context(volume, page.path, page.depth, index)
    return read_blocks(ctx, page.content.children)


def map_blocks(f, blocks: tuple[Block, ...]) -> tuple[Block, ...]:
    """Applies ``f`` to every block, innermost first (``f`` gets a block
    whose children are already mapped)."""
    return tuple(f(map_children(f, block)) for block in blocks)


def map_children(f, block: Block) -> Block:
    """A block with ``map_blocks`` applied to its children."""
    return map_sequences_within(lambda blocks: map_blocks(f, blocks), block)


def map_sequences_within(
    g: Callable[[tuple[Block, ...]], tuple[Block, ...]], block: Block
) -> Block:
    """A block with ``g`` applied to each sequence of its child blocks."""
    if isinstance(block, ListBlock):
        return replace(block, items=tuple(g(item) for item in block.items))
    if isinstance(block, Definitions):
        return replace(
            block,
            items=tuple(
                replace(item, details=g(item.details)) for item in block.items
            ),
        )
    if child_blocks(block):
        return replace(block, children=g(block.children))
    return block


def map_sequences(
    g: Callable[[tuple[Block, ...]], tuple[Block, ...]],
    blocks: tuple[Block, ...],
) -> tuple[Block, ...]:
    """Applies ``g`` to every sequence of blocks, innermost first."""
    return g(
        tuple(
            map_sequences_within(lambda inner: map_sequences(g, inner), block)
            for block in blocks
        )
    )


def attach_solution(
    done: tuple[Block, ...], block: Block
) -> tuple[Block, ...]:
    """Blocks with one more: a solution right after a quiz goes into it."""
    if isinstance(block, Solution) and done and isinstance(done[-1], Quiz):
        quiz = done[-1]
        return (*done[:-1], replace(quiz, children=(*quiz.children, block)))
    return (*done, block)


def fold_solutions(blocks: tuple[Block, ...]) -> tuple[Block, ...]:
    """Puts each quiz's solution, which Verso sets right after the quiz,
    into the quiz (where the library's ``solution`` goes)."""
    return map_sequences(
        lambda sequence: reduce(attach_solution, sequence, ()), blocks
    )


def name_figures(stem: str, blocks: tuple[Block, ...]) -> tuple[Block, ...]:
    """Gives each figure of a chapter its file name: ``roadmap.svg`` for
    the only one, else ``roadmap-1.svg``, ``roadmap-2.svg``, … in order."""
    count = sum(isinstance(block, Figure) for _, block in block_paths(blocks))
    counter = iter(range(1, count + 1))

    def named(block: Block) -> Block:
        if not isinstance(block, Figure):
            return block
        suffix = "" if count == 1 else f"-{next(counter)}"
        return replace(block, name=f"{stem}{suffix}.svg")

    return map_blocks(named, blocks)


def key_linked_code(blocks: tuple[Block, ...]) -> tuple[Block, ...]:
    """Numbers the blocks of code with links of a chapter, in order (the
    keys of their tables of links)."""
    counter = iter(range(1, 1_000_000))

    def keyed(block: Block) -> Block:
        if isinstance(block, CodeBlock) and block.spans:
            return replace(block, key=str(next(counter)))
        return block

    return map_blocks(keyed, blocks)


def read_chapter(index: EditionIndex, book: Book, chapter: Page) -> Chapter:
    """A chapter: its page and the pages of its sections."""
    pages = tuple(
        page
        for page in book.pages
        if page.path.startswith(chapter.path) and page.depth >= 1
    )
    blocks = tuple(
        block
        for page in pages
        for block in read_page(index, book.volume, page)
    )
    if not blocks or not isinstance(blocks[0], Heading):
        raise ConversionError(f"{book.key}/{chapter.path}: no heading first")
    name = chapter.path.rstrip("/")
    return Chapter(
        book.volume,
        chapter.path,
        name,
        blocks[0].anchor,
        key_linked_code(name_figures(name.lower(), fold_solutions(blocks))),
    )


def read_volume(index: EditionIndex, book: Book) -> Volume:
    """A volume: its title page and its chapters, in reading order."""
    front = read_page(index, book.volume, book.pages[0])
    if len(front) != 1 or not isinstance(front[0], TitlePage):
        raise ConversionError(f"{book.key}: the front page is not a title")
    chapters = tuple(
        read_chapter(index, book, page)
        for page in book.pages
        if page.depth == 1
    )
    return Volume(book.edition, book.volume, front[0], chapters)

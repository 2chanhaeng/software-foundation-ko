"""Plain text of coqdoc code: code blocks, displayed code and rules.

coqdoc writes code as HTML: one ``<br/>`` per line, ``&nbsp;`` for
indentation, a span per token, ``<sub>`` for the digits that end an
identifier, an ``<hr/>`` for a blank line, and doubled braces glued
together with negative letter spacing.  Here that HTML becomes the text a
reader sees, with real newlines and spaces and subscript digits as Unicode
characters, so that a Verso code block can hold it.

The same walk also reports the identifier links of the original pages
(``a.idref``): their text is wrapped in private-use characters, and
``split_marks`` turns those into positions once the text is final.
"""

import re
from collections.abc import Callable, Iterator
from dataclasses import dataclass
from enum import Enum

from lxml import etree

from .common import NBSP

HTML_SPACE_RE = re.compile(r"[ \t\r\n]+")
SUBSCRIPTS = str.maketrans("0123456789", "₀₁₂₃₄₅₆₇₈₉")
MARK_OPEN = ""
MARK_CLOSE = ""
SKIPPED_CLASSES = frozenset({"togglescript"})
BLANK_LINE_CLASS = "doublespaceincode"
COMMENT_CLASS = "comment"
IDREF_CLASS = "idref"
RULE_ROW_CLASS = "infruleassumption"
RULE_MIDDLE_CLASS = "infrulemiddle"
RULE_NAME_CLASS = "infrulenamecol"
RULE_CELL_CLASS = "infrule"
RULE_GAP = "  "
MIN_RULE_WIDTH = 4


class ConversionError(Exception):
    """The source has a construct the converter does not know."""


class Layout(Enum):
    """How source newlines in coqdoc HTML are read.

    In code blocks every line ends with ``<br/>`` and the newlines of the
    HTML source carry no meaning.  In inline code a newline right after a
    ``<br/>`` is the source's line end and any other newline is a space.
    Displayed code (``[[ … ]]``) reads the same, except that any other
    newline is a line end too: coqdoc leaves the line ends inside a string
    literal without ``<br/>``, and the original pages show them, as they
    set inline code with ``white-space: pre``.  In ``<pre>`` every newline
    is a line end.  ``HTML`` reads text as a browser does: runs of white
    space are one space, ``&nbsp;`` is kept.
    """

    BLOCK = "block"
    INLINE = "inline"
    DISPLAYED = "displayed"
    PRE = "pre"
    HTML = "html"


@dataclass(frozen=True)
class IdRef:
    """A coqdoc identifier link: a definition anchor or a reference."""

    is_def: bool
    target: str  # the anchor id of a definition, the href of a reference


def classes(element: etree._Element) -> tuple[str, ...]:
    return tuple((element.get("class") or "").split())


def has_class(element: etree._Element, name: str) -> bool:
    return name in classes(element)


def subscript(text: str, where: str) -> str:
    if not text.isdigit():
        raise ConversionError(f"{where}: <sub> 안에 숫자가 아닌 {text!r}")
    return text.translate(SUBSCRIPTS)


def source_text(text: str | None, layout: Layout, after_br: bool) -> str:
    if not text:
        return ""
    if layout is Layout.BLOCK:
        return text.replace("\n", "").replace(NBSP, " ")
    if layout is Layout.PRE:
        return text.replace(NBSP, " ")
    if layout is Layout.HTML:
        return HTML_SPACE_RE.sub(" ", text).replace(NBSP, " ")
    trimmed = text.removeprefix("\n") if after_br else text
    if layout is Layout.DISPLAYED:
        return trimmed.replace(NBSP, " ")
    return trimmed.replace("\n", " ").replace(NBSP, " ")


@dataclass
class CodeWalk:
    """State of one walk: where comments come from, which links were seen."""

    layout: Layout
    where: str
    comments: Iterator[str] | None = None
    links: list[IdRef] | None = None
    on_segment: Callable[[etree._Element], None] | None = None


def idref(element: etree._Element, where: str) -> IdRef:
    anchor = element.get("id")
    href = element.get("href")
    if anchor is not None:
        return IdRef(True, anchor)
    if href is not None:
        return IdRef(False, href)
    raise ConversionError(f"{where}: id도 href도 없는 a.idref")


def walk_children(element: etree._Element, walk: CodeWalk) -> Iterator[str]:
    yield source_text(element.text, walk.layout, after_br=False)
    for child in element:
        if not isinstance(child.tag, str):
            yield source_text(child.tail, walk.layout, after_br=False)
            continue
        yield from walk_element(child, walk)
        after_br = child.tag == "br"
        yield source_text(child.tail, walk.layout, after_br)


def walk_element(element: etree._Element, walk: CodeWalk) -> Iterator[str]:
    tag = element.tag
    if tag == "br" or (tag == "hr" and has_class(element, BLANK_LINE_CLASS)):
        yield "\n"
    elif tag == "div" and set(classes(element)) & SKIPPED_CLASSES:
        return
    elif tag == "div" and has_class(element, "doc"):
        raise ConversionError(f"{walk.where}: 코드 안의 div.doc")
    elif tag == "sub":
        yield subscript("".join(element.itertext()), walk.where)
    elif tag == "span" and has_class(element, COMMENT_CLASS) and walk.comments:
        try:
            yield next(walk.comments)
        except StopIteration as error:
            raise ConversionError(
                f"{walk.where}: 원문과 번역의 주석 개수가 다릅니다"
            ) from error
    elif (
        tag == "a"
        and has_class(element, IDREF_CLASS)
        and walk.links is not None
    ):
        walk.links.append(idref(element, walk.where))
        yield MARK_OPEN
        yield from walk_children(element, walk)
        yield MARK_CLOSE
    elif tag == "sfseg":
        if walk.on_segment:
            walk.on_segment(element)
        yield from walk_children(element, walk)
    elif tag in ("span", "a", "div", "i", "b", "em", "strong", "code", "font"):
        yield from walk_children(element, walk)
    else:
        raise ConversionError(f"{walk.where}: 코드 안의 알 수 없는 <{tag}>")


def raw_code_text(element: etree._Element, walk: CodeWalk) -> str:
    """The text of a code element, links marked, not yet trimmed."""
    return "".join(walk_children(element, walk))


def comment_texts(element: etree._Element, walk: CodeWalk) -> tuple[str, ...]:
    """Rendered text of each outermost comment of a code element."""
    plain = CodeWalk(walk.layout, walk.where, on_segment=walk.on_segment)
    return tuple(
        raw_code_text(comment, plain)
        for comment in element.iter("span")
        if has_class(comment, COMMENT_CLASS)
        and not any(
            has_class(parent, COMMENT_CLASS)
            for parent in comment.iterancestors("span")
        )
    )


def trim_block(text: str) -> str:
    """Code of a block: no blank lines at either end."""
    return text.strip("\n")


def dedent(text: str) -> str:
    """Displayed code: trailing spaces and common indentation removed."""
    lines = tuple(line.rstrip() for line in text.split("\n"))
    widths = tuple(len(line) - len(line.lstrip(" ")) for line in lines if line)
    cut = min(widths, default=0)
    return "\n".join(line[cut:] for line in lines).strip("\n")


def split_marks(text: str) -> tuple[str, tuple[tuple[int, int], ...]]:
    """Remove the link marks; return the text and each link's span."""
    out: list[str] = []
    spans: list[tuple[int, int]] = []
    start = -1
    for char in text:
        if char == MARK_OPEN:
            start = sum(map(len, out))
        elif char == MARK_CLOSE:
            spans.append((start, sum(map(len, out))))
        else:
            out.append(char)
    return "".join(out), tuple(spans)


# --------------------------------------------------------------------------
# Inference rules
# --------------------------------------------------------------------------


def cell_text(cell: etree._Element, where: str) -> str:
    walk = CodeWalk(Layout.HTML, where)
    return raw_code_text(cell, walk).strip()


def rule_parts(
    table: etree._Element, where: str
) -> tuple[tuple[str, ...], tuple[str, ...], str]:
    """Premises, conclusions and name of a coqdoc ``table.infrule``."""
    premises: list[str] = []
    conclusions: list[str] = []
    names: list[str] = []
    seen_middle = False
    for row in table.iter("tr"):
        if has_class(row, RULE_MIDDLE_CLASS):
            seen_middle = True
            continue
        if not has_class(row, RULE_ROW_CLASS):
            raise ConversionError(f"{where}: 추론 규칙의 알 수 없는 행")
        for cell in row.iter("td"):
            text = cell_text(cell, where)
            if has_class(cell, RULE_NAME_CLASS):
                names.append(text)
            elif has_class(cell, RULE_CELL_CLASS) and text:
                (conclusions if seen_middle else premises).append(text)
    if not seen_middle or len(names) > 1:
        raise ConversionError(f"{where}: 추론 규칙 모양이 예상과 다릅니다")
    return tuple(premises), tuple(conclusions), "".join(names)


def rule_text(
    premises: tuple[str, ...], conclusions: tuple[str, ...], name: str
) -> str:
    """The textual layout of the original .v files: centred premises, a
    dashed line with the rule name to its right, centred conclusions."""
    width = max((len(line) for line in (*premises, *conclusions)), default=0)
    width = max(width, MIN_RULE_WIDTH)

    def centred(line: str) -> str:
        return (" " * ((width - len(line)) // 2) + line).rstrip()

    bar = "-" * width + (RULE_GAP + name if name else "")
    return "\n".join(
        (*map(centred, premises), bar, *map(centred, conclusions))
    )

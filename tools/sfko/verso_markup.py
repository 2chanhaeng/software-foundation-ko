"""A small document model of Verso markup and its rendering to source text.

The converter builds chapters out of these values, and only this module
knows how Verso spells them: which characters need a backslash, how many
underscores nested emphasis takes, how long a code fence must be, and how
blocks nest inside list items.  Every paragraph is written on one line, so
the only line starts that can be mistaken for markup are those of
paragraphs, headings and list items, which ``escape_line_start`` guards.
"""

import re
from collections.abc import Iterable
from dataclasses import dataclass
from functools import reduce

# Characters that Verso reads as markup inside running text.
ESCAPED_CHARS = frozenset("\\*_[]{}`$")
# A paragraph line that starts like one of these would open another block.
BLOCK_OPENER_RE = re.compile(r"^(?:[-+>:#%|]|\d+[.)](?=\s|$))")
URL_UNSAFE = {")": "%29", "\\": "%5C", " ": "%20", "\n": "%0A"}
SPACES_RE = re.compile(r" {2,}")
WHITESPACE_RE = re.compile(r"[ \t\r\n]+")
BACKTICKS_RE = re.compile(r"`+")
LIST_MARKERS = ("*", "-")
INDENT = "  "
FENCE_CHAR = "`"
MIN_FENCE = 3


# --------------------------------------------------------------------------
# Inline content
# --------------------------------------------------------------------------


@dataclass(frozen=True)
class Text:
    text: str


@dataclass(frozen=True)
class Code:
    """Inline code; its text is a single line."""

    text: str


@dataclass(frozen=True)
class Emph:
    children: tuple["Inline", ...]


@dataclass(frozen=True)
class Strong:
    children: tuple["Inline", ...]


@dataclass(frozen=True)
class Link:
    children: tuple["Inline", ...]
    url: str


@dataclass(frozen=True)
class Role:
    """``{name "argument"}[children]``."""

    name: str
    argument: str
    children: tuple["Inline", ...]


Inline = Text | Code | Emph | Strong | Link | Role
Wrapper = Emph | Strong | Link | Role


def lean_string(text: str) -> str:
    """A Lean string literal."""
    escaped = text.replace("\\", "\\\\").replace('"', '\\"')
    return f'"{escaped}"'


def escape_text(text: str) -> str:
    return "".join(f"\\{c}" if c in ESCAPED_CHARS else c for c in text)


def escape_url(url: str) -> str:
    return "".join(URL_UNSAFE.get(c, c) for c in url)


def code_span(text: str) -> str:
    """Inline code with a fence longer than any run of backticks inside."""
    longest = max((len(run) for run in BACKTICKS_RE.findall(text)), default=0)
    fence = FENCE_CHAR * (longest + 1)
    padded = text.startswith(FENCE_CHAR) or text.endswith(FENCE_CHAR)
    return f"{fence} {text} {fence}" if padded else f"{fence}{text}{fence}"


def with_children(node: Wrapper, children: tuple[Inline, ...]) -> Wrapper:
    match node:
        case Emph():
            return Emph(children)
        case Strong():
            return Strong(children)
        case Link(_, url):
            return Link(children, url)
        case Role(name, argument, _):
            return Role(name, argument, children)


def merge_two(left: Inline, right: Inline) -> Inline | None:
    """Neighbours that Verso would misread when written side by side.

    Two code spans or two emphases of a kind in a row would run their
    delimiters together, so they become one.
    """
    match left, right:
        case Text(a), Text(b):
            return Text(a + b)
        case Code(a), Code(b):
            return Code(a + b)
        case Emph(a), Emph(b):
            return Emph(a + b)
        case Strong(a), Strong(b):
            return Strong(a + b)
    return None


def merge_neighbours(inlines: Iterable[Inline]) -> tuple[Inline, ...]:
    def step(done: tuple[Inline, ...], node: Inline) -> tuple[Inline, ...]:
        merged = merge_two(done[-1], node) if done else None
        return (*done[:-1], merged) if merged else (*done, node)

    return reduce(step, inlines, ())


def split_outer_space(
    children: tuple[Inline, ...],
) -> tuple[str, tuple[Inline, ...], str]:
    """Whitespace at both ends of emphasis, which must sit outside it."""
    if not children:
        return "", (), ""
    first, last = children[0], children[-1]
    lead = trail = ""
    if isinstance(first, Text):
        lead = first.text[: len(first.text) - len(first.text.lstrip())]
        first = Text(first.text.lstrip())
    middle = (first, *children[1:]) if len(children) > 1 else (first,)
    last = middle[-1]
    if isinstance(last, Text):
        stripped = last.text.rstrip()
        trail = last.text[len(stripped) :]
        middle = (*middle[:-1], Text(stripped))
    return lead, tuple(c for c in middle if c != Text("")), trail


def normalize(inlines: Iterable[Inline]) -> tuple[Inline, ...]:
    """Merge neighbours, drop empty pieces and move spaces out of emphasis."""

    def one(node: Inline) -> tuple[Inline, ...]:
        match node:
            case Text(""):
                return ()
            case Code(""):
                return ()
            case Emph() | Strong():
                lead, children, trail = split_outer_space(
                    normalize(node.children)
                )
                body = (with_children(node, children),) if children else ()
                return (Text(lead), *body, Text(trail))
            case Link() | Role():
                return (with_children(node, normalize(node.children)),)
        return (node,)

    flat = (piece for node in inlines for piece in one(node))
    merged = merge_neighbours(piece for piece in flat if piece != Text(""))
    return tuple(
        Text(SPACES_RE.sub(" ", node.text)) if isinstance(node, Text) else node
        for node in merged
    )


def nesting(inlines: tuple[Inline, ...], kind: type) -> int:
    """How deeply emphasis of ``kind`` nests inside ``inlines``."""

    def depth(node: Inline) -> int:
        if isinstance(node, Text | Code):
            return 0
        inner = nesting(node.children, kind)
        return inner + 1 if isinstance(node, kind) else inner

    return max((depth(node) for node in inlines), default=0)


def render_one(node: Inline, following: Inline | None) -> str:
    match node:
        case Text(text):
            escaped = escape_text(text)
            # "![" would start an image.
            if isinstance(following, Link) and escaped.endswith("!"):
                return escaped[:-1] + "\\!"
            return escaped
        case Code(text):
            return code_span(text)
        case Emph(children):
            delimiter = "_" * (nesting(children, Emph) + 1)
            return f"{delimiter}{render_inlines(children)}{delimiter}"
        case Strong(children):
            delimiter = "*" * (nesting(children, Strong) + 1)
            return f"{delimiter}{render_inlines(children)}{delimiter}"
        case Link(children, url):
            return f"[{render_inlines(children)}]({escape_url(url)})"
        case Role(name, argument, children):
            head = f"{{{name} {lean_string(argument)}}}"
            return f"{head}[{render_inlines(children)}]"


def guard_parenthesis(text: str, preceding: Inline | None) -> str:
    """After ``{role}[…]`` an opening parenthesis would look like the target
    of a link, to readers if not to Verso; escape it."""
    if isinstance(preceding, Role) and text.startswith("("):
        return "\\" + text
    return text


def render_inlines(inlines: tuple[Inline, ...]) -> str:
    """Inline content as Verso source (expects normalized input)."""
    followers = (*inlines[1:], None)
    preceders = (None, *inlines[:-1])
    return "".join(
        guard_parenthesis(render_one(node, following), preceding)
        if isinstance(node, Text)
        else render_one(node, following)
        for node, following, preceding in zip(
            inlines, followers, preceders, strict=True
        )
    )


def escape_line_start(line: str) -> str:
    """Escape the start of a line that would otherwise open a block."""
    match = BLOCK_OPENER_RE.match(line)
    if match is None:
        return line
    opener = match.group()
    if opener[0].isdigit():
        return f"{opener[:-1]}\\{opener[-1]}{line[len(opener) :]}"
    return f"\\{line}"


def inline_line(inlines: Iterable[Inline]) -> str:
    """Normalized inline content as one line of source."""
    text = render_inlines(normalize(inlines)).strip()
    return escape_line_start(text)


# --------------------------------------------------------------------------
# Blocks
# --------------------------------------------------------------------------


@dataclass(frozen=True)
class Para:
    inlines: tuple[Inline, ...]


@dataclass(frozen=True)
class CodeBlock:
    """A fenced code block; ``name`` is its expander (``coq``) or empty.

    ``links`` is whatever the caller attaches (the link table of a Coq
    block); it is not rendered, ``args`` is.
    """

    text: str
    name: str = ""
    args: str = ""
    links: tuple = ()


@dataclass(frozen=True)
class ListBlock:
    items: tuple[tuple["Block", ...], ...]


@dataclass(frozen=True)
class Quote:
    blocks: tuple["Block", ...]


@dataclass(frozen=True)
class Heading:
    level: int
    inlines: tuple[Inline, ...]
    metadata: tuple[tuple[str, str], ...] = ()


@dataclass(frozen=True)
class Command:
    """A block command such as ``{svgFigure "roadmap.svg"}``."""

    name: str
    argument: str


Block = Para | CodeBlock | ListBlock | Quote | Heading | Command


def metadata_lines(metadata: tuple[tuple[str, str], ...]) -> tuple[str, ...]:
    """A ``%%%`` block; values are Lean terms written as they are."""
    if not metadata:
        return ()
    return ("%%%", *(f"{key} := {value}" for key, value in metadata), "%%%")


def fence_for(text: str) -> str:
    longest = max((len(run) for run in BACKTICKS_RE.findall(text)), default=0)
    return FENCE_CHAR * max(MIN_FENCE, longest + 1)


def code_lines(block: CodeBlock) -> tuple[str, ...]:
    fence = fence_for(block.text)
    head = " ".join(part for part in (block.name, block.args) if part)
    return (f"{fence}{head}", *block.text.split("\n"), fence)


def item_lines(blocks: tuple[Block, ...], marker: str) -> tuple[str, ...]:
    """A list item: the marker, then its blocks indented past it.

    Only a paragraph may share the marker's line; an item that opens with
    a code block or a quotation has the marker on a line of its own."""
    body = blocks_lines(blocks) or ("",)
    if blocks and not isinstance(blocks[0], Para):
        body = ("", "", *body)
    first, *rest = body
    return (
        f"{marker} {first}".rstrip(),
        *(f"{INDENT}{line}" if line else "" for line in rest),
    )


def block_lines(
    block: Block, marker: str = LIST_MARKERS[0]
) -> tuple[str, ...]:
    match block:
        case Para(inlines):
            return (inline_line(inlines),)
        case CodeBlock():
            return code_lines(block)
        case ListBlock(items):
            return tuple(
                line
                for index, item in enumerate(items)
                for line in (
                    *(("",) if index else ()),
                    *item_lines(item, marker),
                )
            )
        case Quote(blocks):
            first, *rest = blocks_lines(blocks)
            return (
                f"> {first}",
                *(f"{INDENT}{line}" if line else "" for line in rest),
            )
        case Heading(level, inlines, metadata):
            title = inline_line(inlines)
            return (f"{'#' * level} {title}", *metadata_lines(metadata))
        case Command(name, argument):
            return (f"{{{name} {lean_string(argument)}}}",)


def list_markers(blocks: tuple[Block, ...]) -> tuple[str, ...]:
    """Alternate the marker of lists that follow each other, or Verso
    would read them as one list."""

    def step(markers: tuple[str, ...], pair: tuple[int, Block]) -> tuple:
        index, block = pair
        follows_list = index > 0 and isinstance(blocks[index - 1], ListBlock)
        if isinstance(block, ListBlock) and follows_list:
            previous = markers[-1]
            return (*markers, LIST_MARKERS[1 - LIST_MARKERS.index(previous)])
        return (*markers, LIST_MARKERS[0])

    return reduce(step, enumerate(blocks), ())


def blocks_lines(blocks: tuple[Block, ...]) -> tuple[str, ...]:
    """Blocks separated by blank lines."""
    markers = list_markers(blocks)
    return tuple(
        line
        for index, (block, marker) in enumerate(
            zip(blocks, markers, strict=True)
        )
        for line in (*(("",) if index else ()), *block_lines(block, marker))
    )


def collapse_whitespace(text: str) -> str:
    return WHITESPACE_RE.sub(" ", text)

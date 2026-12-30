"""Writing a shared chapter: its shared text (``typst/common/…``) and each
instance's chapter file, its *side* (``typst/<edition>/<vol>/<ch>.typ``).

The shared file defines one function, named after the unit, whose body is
the chapter's text; the places where an edition contributes its own
material call the function's three parameters (``typst/lib/share.typ``):

    #let stlcprop(id, t, part) = [
    = StlcProp: STLC의 성질
    #id("StlcProp")
    …
    증명은 #t[`|--` `t` ∈ `T`][의] 유도에 대한 …
    #part("progress")
    ]

The side is the chapter file the volume includes: it imports the function
and calls it with the edition's labels, its spellings of the tokens and
its parts:

    #import "/lib/sf.typ": *
    #import "/common/plf/stlcprop.typ": stlcprop
    #show: chapter
    #let linked = link-table(read("stlcprop.links.tsv"))
    #let ids = ("StlcProp": <plf-StlcProp>, …)
    #let parts = ("progress": linked(4)[```coq …```], …)
    #stlcprop(..side(ids, parts))
"""

from dataclasses import dataclass

from .typst_emit import (
    ID_FUNCTION,
    INDENT,
    LIBRARY_IMPORT,
    LINK_TABLE,
    PART_FUNCTION,
    TOKEN_FUNCTION,
    BlockEmitter,
    EmitError,
    chapter_show,
    content_block,
    exercise_call,
    label,
    links_file,
)
from .typst_escape import raw_block, string_literal
from .typst_model import (
    Chapter,
    CodeBlock,
    Details,
    Epigraph,
    Exercise,
    Quiz,
    Quote,
    Solution,
    block_paths,
)
from .typst_share_model import (
    CONSONANT,
    RIEUL,
    Fill,
    Part,
    SharedChapter,
    SharedHeading,
    SharedList,
    Side,
    Spelling,
    WrappedPart,
)

SHARE_FUNCTION = "side"
# The parameter of a wrapped part's function.
WRAPPED_BODY = "body"
SHARED_HEADER = (
    "// {title}: 여러 판이 함께 쓰는 본문. 판마다 이 함수를 부르는 장 파일이"
    " 있습니다:\n// {sides}.\n"
    '// 판이 제 것을 넣는 자리: #id("…")는 그 판의 레이블, #t[…]는 그 판이'
    ' 달리 쓰는 인라인 코드,\n// #part("…")는 그 판만의 블록'
    ' (typst/README.md의 "공유 원고").\n'
)
SIDE_HEADER = (
    "// {title}: 이 판의 몫. 본문은 {shared}에 있고, 이 파일은 이 판의"
    " 레이블(ids),\n// {tokens}이 판만의 블록(parts)을 줍니다"
    ' (typst/README.md의 "공유 원고").\n'
)
SIDE_TOKENS_NOTE = "이 판이 달리 쓰는 인라인 코드(tokens), "


@dataclass(frozen=True)
class TemplateEmitter(BlockEmitter):
    """Writes the blocks of shared text (no volume: every label of the
    books is the edition's, named by key)."""

    def block(self, block: object) -> str:  # type: ignore[override]
        """One template block."""
        if isinstance(block, SharedHeading):
            text = self.inlines(block.children, lines=False)
            return (
                f"{'=' * block.level} {text}\n"
                f"#{ID_FUNCTION}({string_literal(block.key)})"
            )
        if isinstance(block, Part):
            return part_call(block.name)
        if isinstance(block, WrappedPart):
            body = self.blocks(block.children)
            return f"{part_call(block.name)}[\n{body}\n]"
        if isinstance(block, SharedList):
            items = tuple(
                part_call(item.name)
                if isinstance(item, Part)
                else self.list_item("-", item)
                for item in block.items
            )
            return ("\n\n" if block.loose else "\n").join(items)
        return super().block(block)  # type: ignore[arg-type]


def part_call(name: str) -> str:
    """``#part("name")``."""
    return f"#{PART_FUNCTION}({string_literal(name)})"


def emit_shared(shared: SharedChapter, title: str) -> str:
    """The shared file of a unit."""
    unit = shared.unit
    sides = ", ".join(
        f"{i.edition}/{i.volume}/{i.chapter.lower()}.typ"
        for i in unit.instances
    )
    body = TemplateEmitter("").blocks(shared.template)
    header = SHARED_HEADER.format(title=title, sides=sides)
    return (
        f"{header}{LIBRARY_IMPORT}\n\n"
        f"#let {unit.name}({ID_FUNCTION}, {TOKEN_FUNCTION}, "
        f"{PART_FUNCTION}) = [\n{body}\n]\n"
    )


def spelling_value(volume: str, spelling: Spelling) -> str:
    """A token's spelling in a side: ``[…]``, with how it is read when a
    particle follows it."""
    body = content_block(BlockEmitter(volume).inlines(spelling.body, False))
    if not spelling.reading:
        return body
    batchim = "true" if spelling.reading in (CONSONANT, RIEUL) else "false"
    rieul = ", rieul: true" if spelling.reading == RIEUL else ""
    return f"(body: {body}, batchim: {batchim}{rieul})"


def fill_value(volume: str, fill: Fill) -> str:
    """A part's value in a side: ``none``, one block of code as an
    expression, ``[…]`` holding the blocks (or list items), or for a
    wrapped part a function of the shared blocks."""
    emitter = BlockEmitter(volume)
    if fill.wrapped:
        if fill.box is None:
            return f"{WRAPPED_BODY} => {WRAPPED_BODY}"
        return f"{WRAPPED_BODY} => {box_call(volume, fill.box)}"
    if fill.empty:
        return "none"
    if fill.in_list:
        items = tuple(emitter.list_item("-", item) for item in fill.items)
        body = ("\n\n" if fill.loose else "\n").join(items)
        return f"[\n{body}\n]"
    if len(fill.blocks) == 1 and isinstance(fill.blocks[0], CodeBlock):
        block = fill.blocks[0]
        if block.spans:
            return emitter.code_block(block).removeprefix("#")
        return raw_block(block.text, block.language)
    return f"[\n{emitter.blocks(fill.blocks)}\n]"


def box_call(volume: str, box: object) -> str:
    """The call that sets ``body`` in a box like ``box`` (its arguments
    but not its children): ``exercise(stars: 2, name: "x", body)``."""
    emitter = BlockEmitter(volume)
    if isinstance(box, Exercise):
        head = exercise_call(box)
    elif isinstance(box, Details):
        head = f"details(summary: {emitter.content(box.summary)})"
    elif isinstance(box, Quote):
        head = "quote(block: true)"
    elif isinstance(box, Quiz | Solution | Epigraph):
        head = type(box).__name__.lower()
    else:
        raise EmitError(f"not a box: {box!r}")
    if head.endswith(")"):
        return f"{head[:-1]}, {WRAPPED_BODY})"
    return f"{head}({WRAPPED_BODY})"


def dictionary(entries: tuple[tuple[str, str], ...]) -> str:
    """A Typst dictionary, an entry per line (``(:)`` when empty)."""
    if not entries:
        return "(:)"
    lines = tuple(
        f"{INDENT}{string_literal(key)}: {value}," for key, value in entries
    )
    return "(\n" + "\n".join(lines) + "\n)"


def part_entries(side: Side, sections: dict[str, str]) -> str:
    """The parts of a side, with a comment naming the section of the text
    where each new run of them goes."""
    lines: list[str] = []
    current = None
    for name, fill in side.parts:
        section = sections.get(name, "")
        if section != current:
            lines.append(f"{INDENT}// {section}" if section else f"{INDENT}//")
            current = section
        lines.append(
            f"{INDENT}{string_literal(name)}: "
            f"{fill_value(side.instance.volume, fill)},"
        )
    if not lines:
        return "(:)"
    return "(\n" + "\n".join(lines) + "\n)"


def has_linked_fill(side: Side) -> bool:
    """Whether a side's parts hold linked code."""
    return any(
        isinstance(block, CodeBlock) and block.spans
        for _, fill in side.parts
        for top in fill.blocks + tuple(b for item in fill.items for b in item)
        for _, block in block_paths((top,))
    )


def part_sections(shared: SharedChapter) -> dict[str, str]:
    """The heading (key) under which each part stands in the text."""
    sections: dict[str, str] = {}
    current = ""

    def visit(sequence: tuple) -> None:
        nonlocal current
        for item in sequence:
            if isinstance(item, SharedHeading):
                current = item.key
            elif isinstance(item, Part):
                sections[item.name] = current
            elif isinstance(item, WrappedPart):
                sections[item.name] = current
                visit(item.children)
            elif isinstance(item, tuple):
                visit(item)
            elif isinstance(item, SharedList):
                visit(item.items)
            else:
                for attribute in ("children", "items", "details"):
                    inner = getattr(item, attribute, None)
                    if isinstance(inner, tuple):
                        visit(inner)

    visit(shared.template)
    return sections


def emit_side(
    shared: SharedChapter,
    side: Side,
    chapter: Chapter,
    numbered: bool,
    title: str,
) -> str:
    """An instance's chapter file: its side of the shared text."""
    unit = shared.unit
    volume = side.instance.volume
    ids = dictionary(tuple((key, label(target)) for key, target in side.ids))
    tokens = (
        dictionary(
            tuple(
                (key, spelling_value(volume, spelling))
                for key, spelling in side.tokens
            )
        )
        if side.tokens is not None
        else ""
    )
    parts = part_entries(side, part_sections(shared))
    header = SIDE_HEADER.format(
        title=title,
        shared=f"/{unit.path}",
        tokens=SIDE_TOKENS_NOTE if side.tokens is not None else "",
    )
    head = (
        LIBRARY_IMPORT,
        f"#import {string_literal('/' + unit.path)}: {unit.name}",
        chapter_show(chapter, numbered),
        *(
            (
                f"#let {LINK_TABLE} = link-table("
                f"read({string_literal(links_file(chapter))}))",
            )
            if has_linked_fill(side)
            else ()
        ),
    )
    lets = (
        f"#let ids = {ids}",
        *((f"#let tokens = {tokens}",) if tokens else ()),
        f"#let parts = {parts}",
    )
    call_tokens = ", tokens: tokens" if tokens else ""
    call = f"#{unit.name}(..{SHARE_FUNCTION}(ids, parts{call_tokens}))"
    return (
        header + "\n".join(head) + "\n\n" + "\n\n".join(lets) + f"\n\n{call}\n"
    )

"""Writing the document model as Typst markup, in the forms of the contract
of the books' Typst library (``typst/README.md``, v0.2).

Everything the contract fixes is named in the constants at the top of this
module: the library's import, the file layout and the label scheme.  The
rest is plain Typst: headings with labels, one paragraph per line,
``_emphasis_``/``*strong*``/`` `code` `` where the delimiters work
(``#emph[…]``/``#strong[…]`` where they would touch a letter of a word),
native lists and term lists, fenced raw blocks, and the library's own
elements (``#exercise``, ``#quiz``, ``#linked`` …).

The output is deterministic: the same model gives the same bytes.
"""

import re
import unicodedata
from dataclasses import dataclass, replace

from .typst_escape import (
    escape_markup,
    inline_raw,
    raw_block,
    string_literal,
)
from .typst_model import (
    Anchor,
    Block,
    Bnf,
    BnfRow,
    BnfToken,
    Chapter,
    Citation,
    Code,
    CodeBlock,
    Definitions,
    Details,
    Display,
    Edition,
    Emph,
    Epigraph,
    Exercise,
    External,
    Figure,
    Heading,
    Inline,
    Internal,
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
    inline_text,
    walk_inlines,
)
from .typst_share_model import IdAnchor, IdLink, LangName, Token, token_key

# --- The contract (typst/README.md) ---------------------------------------

CONTRACT_VERSION = "0.2"
LIBRARY_IMPORT = '#import "/lib/sf.typ": *'
SMART_QUOTES = False  # the library turns smart quotes off
ENTRY_FILE = "main.typ"
VOLUME_FILE = "volume.typ"
COVER_FILE = "cover.svg"
FIGURES_DIR = "figures"
CHAPTER_SUFFIX = ".typ"
LINKS_SUFFIX = ".links.tsv"
LINK_TABLE = "linked"
LABEL_SEPARATOR = "-"
LABEL_RE = re.compile(r"[A-Za-z0-9_-]+")
VOLUME_KEY_RE = re.compile(r"[A-Za-z0-9_]+")
RESERVED_LABEL_PREFIX = "loc-"
BNF_LANGUAGE = "bnf"
BNF_ELLIPSIS = '"..."'
BNF_ELLIPSIS_TEXT = "…"
BNF_NONTERMINAL_RE = re.compile(r'[^\s"|;()_][^\s"|;()]*')
LENGTH_RE = re.compile(r"\d+(?:\.\d+)?(?:em|pt|mm|cm|in|%)")
INDENT = "  "
# The functions of shared text (typst/lib/share.typ): the edition's label
# for a key, a token, a part, the language's name.
ID_FUNCTION = "id"
TOKEN_FUNCTION = "t"
PART_FUNCTION = "part"
LANGNAME_FUNCTION = "langname"
# Scripts whose letters do not make Typst's ``*``/``_`` part of a word.
UNWORDY_SCRIPTS = ("HANGUL", "CJK", "HIRAGANA", "KATAKANA")


class EmitError(ValueError):
    """The model holds something that the contract cannot express."""


# --- Labels and files ---


def label_name(target: Internal) -> str:
    """The name of the label of an anchor: ``lf-Basics-lab22``; a volume's
    own anchor (its title page) is the volume key, ``lf``."""
    if not VOLUME_KEY_RE.fullmatch(target.volume):
        raise EmitError(f"not a volume key: {target.volume!r}")
    name = (
        target.volume
        if target.anchor == target.volume
        else f"{target.volume}{LABEL_SEPARATOR}{target.anchor}"
    )
    if (
        not target.anchor
        or not LABEL_RE.fullmatch(name)
        or target.anchor.startswith(RESERVED_LABEL_PREFIX)
    ):
        raise EmitError(f"not a label the contract allows: {name!r}")
    return name


def label(target: Internal) -> str:
    """``<lf-Basics-lab22>``."""
    return f"<{label_name(target)}>"


def chapter_stem(chapter: Chapter) -> str:
    """The name of a chapter's files without suffix: ``basics``."""
    return chapter.name.lower()


def chapter_file(chapter: Chapter) -> str:
    """``basics.typ``."""
    return chapter_stem(chapter) + CHAPTER_SUFFIX


def links_file(chapter: Chapter) -> str:
    """``basics.links.tsv``."""
    return chapter_stem(chapter) + LINKS_SUFFIX


def has_linked_code(chapter: Chapter) -> bool:
    """Whether a chapter has code blocks with links."""
    return any(
        isinstance(block, CodeBlock) and block.key
        for _, block in block_paths(chapter.blocks)
    )


# --- Inlines ---


def is_wordy(char: str) -> bool:
    """Whether Typst counts a character as a letter of a word, next to
    which ``*`` and ``_`` are not markup (letters and digits, except those
    of Chinese, Japanese and Korean)."""
    if not char or not char.isalnum():
        return False
    name = unicodedata.name(char, "")
    return not name.startswith(UNWORDY_SCRIPTS)


def is_space(inline: Inline) -> bool:
    """Whether an inline is only white space."""
    return isinstance(inline, SoftBreak) or (
        isinstance(inline, Text) and not inline.text.strip()
    )


def split_leading(
    inlines: tuple[Inline, ...],
) -> tuple[tuple[Inline, ...], tuple[Inline, ...]]:
    """The white space at the start of inlines, and the rest."""
    if not inlines:
        return (), ()
    first = inlines[0]
    if is_space(first):
        space, rest = split_leading(inlines[1:])
        return (first, *space), rest
    if isinstance(first, Text) and first.text[0].isspace():
        body = first.text.lstrip()
        space = first.text[: len(first.text) - len(body)]
        return (Text(space),), (Text(body), *inlines[1:])
    return (), inlines


def split_trailing(
    inlines: tuple[Inline, ...],
) -> tuple[tuple[Inline, ...], tuple[Inline, ...]]:
    """The inlines without the white space at their end, and that space."""
    if not inlines:
        return (), ()
    last = inlines[-1]
    if is_space(last):
        rest, space = split_trailing(inlines[:-1])
        return rest, (*space, last)
    if isinstance(last, Text) and last.text[-1].isspace():
        body = last.text.rstrip()
        return (*inlines[:-1], Text(body)), (Text(last.text[len(body) :]),)
    return inlines, ()


def hoist_spaces(inlines: tuple[Inline, ...]) -> tuple[Inline, ...]:
    """Inlines with the white space at the inner edges of each emphasis
    moved outside it (Typst drops it inside ``_…_`` and ``*…*``)."""
    return tuple(hoisted for inline in inlines for hoisted in hoist(inline))


def hoist(inline: Inline) -> tuple[Inline, ...]:
    """One inline, its white space hoisted (see ``hoist_spaces``)."""
    if isinstance(inline, Emph | Strong):
        children = hoist_spaces(inline.children)
        before, rest = split_leading(children)
        body, after = split_trailing(rest)
        kept = (replace(inline, children=body),) if body else ()
        return (*before, *kept, *after)
    if isinstance(inline, Link | Anchor | Term):
        return (replace(inline, children=hoist_spaces(inline.children)),)
    if isinstance(inline, Citation):
        return (
            Citation(hoist_spaces(inline.short), hoist_spaces(inline.full)),
        )
    return (inline,)


@dataclass(frozen=True)
class Rendered:
    """Markup of an inline: its source, whether it ends with an embedded
    expression, and its plain text's first and last characters."""

    source: str
    expression: bool
    first: str
    last: str


@dataclass(frozen=True)
class InlineContext:
    """How inlines are written: in which volume (for labels and links),
    and whether a soft break may be a line break of the source."""

    volume: str
    lines: bool = True

    def inner(self) -> "InlineContext":
        """The context inside an element's content (one line)."""
        return InlineContext(self.volume, lines=False)


def plain_edges(inline: Inline) -> tuple[str, str]:
    """The first and last characters of an inline's plain text (of a call
    of shared text, its ``#`` and ``]``)."""
    if isinstance(inline, Token | LangName):
        return ("#", ")" if isinstance(inline, LangName) else "]")
    if isinstance(inline, IdLink | IdAnchor):
        return plain_edges(Emph(inline.children))
    text = inline_text((inline,))
    return (text[:1], text[-1:])


def content_block(source: str) -> str:
    """``[source]``."""
    return f"[{source}]"


def delimited(
    inline: Emph | Strong,
    inner: str,
    previous: str,
    following: str,
) -> str:
    """``_inner_``/``*inner*`` when Typst reads those as markup there,
    else ``#emph[inner]``/``#strong[inner]``."""
    delimiter, function = (
        ("_", "emph") if isinstance(inline, Emph) else ("*", "strong")
    )
    text = inline_text(inline.children)
    same = Emph if isinstance(inline, Emph) else Strong
    nested = any(isinstance(x, same) for x in walk_inlines(inline.children))
    safe = (
        text
        and inner
        and not text[0].isspace()
        and not text[-1].isspace()
        and not nested
        and not is_wordy(previous)
        and not is_wordy(following)
        and "\n" not in inner
    )
    if safe:
        return f"{delimiter}{inner}{delimiter}"
    return f"#{function}{content_block(inner)}"


def link_markup(volume: str, target: Target, inner: str, text: str) -> str:
    """A link with its text: ``#link`` within the volume or outside the
    books, ``#xlink`` to another volume."""
    if isinstance(target, External):
        destination = string_literal(target.url)
        if text == target.url:
            return f"#link({destination})"
        return f"#link({destination}){content_block(inner)}"
    function = "link" if target.volume == volume else "xlink"
    return f"#{function}({label(target)}){content_block(inner)}"


def render_inlines(
    ctx: InlineContext,
    inlines: tuple[Inline, ...],
    line_start: bool = False,
    previous: str = "",
    following: str = "",
) -> str:
    """Inlines as markup.  ``previous``/``following``: the plain characters
    around them (for the delimiters of emphasis)."""
    edges = tuple(plain_edges(inline) for inline in inlines)
    pieces: list[str] = []
    at_line_start = line_start
    after_expression = False
    last_char = previous
    for index, inline in enumerate(inlines):
        next_char = next(
            (first for first, _ in edges[index + 1 :] if first), following
        )
        rendered = render_inline(
            ctx,
            inline,
            at_line_start,
            after_expression,
            last_char,
            next_char,
        )
        pieces.append(rendered.source)
        if rendered.source:
            at_line_start = rendered.source.endswith("\n")
            after_expression = rendered.expression
        last_char = rendered.last or last_char
    return "".join(pieces)


def render_inline(
    ctx: InlineContext,
    inline: Inline,
    line_start: bool,
    after_expression: bool,
    previous: str,
    following: str,
) -> Rendered:
    """One inline as markup."""
    first, last = plain_edges(inline)
    if isinstance(inline, Text):
        source = escape_markup(
            inline.text,
            line_start=line_start,
            after_expression=after_expression,
            quotes=SMART_QUOTES,
        )
        return Rendered(source, False, first, last)
    if isinstance(inline, SoftBreak):
        return Rendered("\n" if ctx.lines else " ", False, " ", " ")
    if isinstance(inline, Emph | Strong):
        inner = render_inlines(
            ctx.inner(), inline.children, previous=" ", following=" "
        )
        source = delimited(inline, inner, previous, following)
        return Rendered(source, source.startswith("#"), first, last)
    if isinstance(inline, Code):
        source = inline_raw(inline.text)
        return Rendered(source, source.startswith("#"), first, last)
    if isinstance(inline, Link):
        inner = render_inlines(ctx.inner(), inline.children)
        text = inline_text(inline.children)
        source = link_markup(ctx.volume, inline.target, inner, text)
        return Rendered(source, True, first, last)
    if isinstance(inline, Anchor | Term):
        target = label(Internal(ctx.volume, inline.name))
        inner = render_inlines(ctx.inner(), inline.children)
        source = f"#anchor({target}){content_block(inner)}"
        return Rendered(source, True, first, last)
    if isinstance(inline, Citation):
        short = render_inlines(ctx.inner(), inline.short)
        full = render_inlines(ctx.inner(), inline.full)
        source = f"#citation{content_block(short)}{content_block(full)}"
        return Rendered(source, True, first, last)
    if isinstance(inline, Token | LangName | IdLink | IdAnchor):
        return Rendered(shared_inline(ctx, inline), True, first, last)
    raise TypeError(f"not an inline: {inline!r}")


def shared_inline(
    ctx: InlineContext, inline: Token | LangName | IdLink | IdAnchor
) -> str:
    """An inline of shared text: a token (``#t[…]``, with its key when it
    is not the body's text, and the particle after it), the language's
    name, or a link or anchor to the edition's label for a key."""
    if isinstance(inline, Token):
        body = render_inlines(ctx.inner(), inline.body)
        explicit = inline.key != token_key(inline.body)
        key = f"({string_literal(inline.key)})" if explicit else ""
        josa = content_block(inline.josa) if inline.josa else ""
        return f"#{TOKEN_FUNCTION}{key}{content_block(body)}{josa}"
    if isinstance(inline, LangName):
        josa = string_literal(inline.josa) if inline.josa else ""
        return f"#{LANGNAME_FUNCTION}({josa})"
    inner = render_inlines(ctx.inner(), inline.children)
    target = f"{ID_FUNCTION}({string_literal(inline.key)})"
    if isinstance(inline, IdLink):
        function = "xlink" if inline.cross else "link"
        return f"#{function}({target}){content_block(inner)}"
    return f"#anchor({target}){content_block(inner)}"


# --- Blocks ---


def indent(text: str, prefix: str = INDENT) -> str:
    """Every line that is not empty, indented."""
    return "\n".join(
        prefix + line if line else line for line in text.split("\n")
    )


def join_blocks(sources: tuple[str, ...]) -> str:
    """Blocks separated by blank lines."""
    return "\n\n".join(source for source in sources if source)


def boxed(call: str, body: str) -> str:
    """``#call[`` body ``]`` on lines of their own."""
    return f"#{call}[\n{body}\n]" if body else f"#{call}[]"


def arguments(*pairs: tuple[str, str]) -> str:
    """``(name: value, …)`` of the pairs whose value is not empty."""
    kept = tuple(f"{name}: {value}" for name, value in pairs if value)
    return f"({', '.join(kept)})" if kept else ""


def call_with_raw(function: str, named: str, text: str) -> str:
    """``#function(named, ```…```)``: a call whose last argument is a raw
    block (its fences at the start of their lines)."""
    head = f"{named}, " if named else ""
    return f"#{function}({head}{raw_block(text)})"


def bnf_token(token: BnfToken) -> str:
    """A token of a grammar in Verso's ``bnf`` syntax."""
    if token.kind == "nonterminal" and BNF_NONTERMINAL_RE.fullmatch(
        token.text
    ):
        return token.text
    if token.kind == "metavariable" and BNF_NONTERMINAL_RE.fullmatch(
        token.text
    ):
        return f"_{token.text}"
    if token.kind == "terminal" and token.text != "...":
        return bnf_string(token.text)
    if token.kind == "ellipsis" and token.text == BNF_ELLIPSIS_TEXT:
        return BNF_ELLIPSIS
    raise EmitError(f"a token that bnf cannot write: {token!r}")


def bnf_string(text: str) -> str:
    """A string of the ``bnf`` syntax (a terminal or a note)."""
    return '"' + text.replace("\\", "\\\\").replace('"', '\\"') + '"'


def bnf_alternative(row: BnfRow) -> str:
    """An alternative and its note: ``a "+" a ("덧셈")``."""
    tokens = row.alternative
    spaces = tuple(t for t in tokens if t.kind == "space")
    words = tuple(t for t in tokens if t.kind != "space")
    alternating = all(
        (t.kind == "space") == (i % 2 == 1) for i, t in enumerate(tokens)
    )
    if (
        not words
        or not alternating
        or len(tokens) % 2 == 0
        or any(t.text != " " for t in spaces)
    ):
        raise EmitError(f"an alternative that bnf cannot write: {row!r}")
    note = f" ({bnf_string(row.note)})" if row.note else ""
    return " ".join(bnf_token(t) for t in words) + note


def bnf_source(block: Bnf) -> str:
    """A grammar in Verso's ``bnf`` syntax: each rule ``lhs ::= alt`` with
    its further alternatives under it (``| alt``), ending with ``;``."""
    starts = tuple(i for i, row in enumerate(block.rows) if row.lhs)
    if not starts or starts[0] != 0:
        raise EmitError("a grammar that does not start with a rule")
    rules = tuple(
        block.rows[start:stop]
        for start, stop in zip(
            starts, (*starts[1:], len(block.rows)), strict=True
        )
    )

    def rule(rows: tuple[BnfRow, ...]) -> str:
        lhs = bnf_token(BnfToken("nonterminal", rows[0].lhs))
        pad = " " * (len(lhs) + 3)
        lines = (
            f"{lhs} ::= {bnf_alternative(rows[0])}",
            *(f"{pad}| {bnf_alternative(row)}" for row in rows[1:]),
        )
        return "\n".join(lines) + " ;"

    return "\n".join(rule(rows) for rows in rules)


@dataclass(frozen=True)
class BlockEmitter:
    """Writes the blocks of one volume."""

    volume: str

    def inlines(self, inlines: tuple[Inline, ...], lines: bool = True) -> str:
        """Inlines as a line (or lines) of markup."""
        return render_inlines(
            InlineContext(self.volume, lines=lines),
            hoist_spaces(inlines),
            line_start=True,
        )

    def content(self, inlines: tuple[Inline, ...]) -> str:
        """Inlines as a content block on one line: ``[…]``."""
        return content_block(self.inlines(inlines, lines=False))

    def blocks(self, blocks: tuple[Block, ...]) -> str:
        """Blocks, separated by blank lines."""
        return join_blocks(tuple(self.block(block) for block in blocks))

    def label(self, anchor: str) -> str:
        """The label of an anchor of the volume."""
        return label(Internal(self.volume, anchor))

    def block(self, block: Block) -> str:
        """One block."""
        if isinstance(block, Heading):
            text = self.inlines(block.children, lines=False)
            mark = f" {self.label(block.anchor)}" if block.anchor else ""
            return f"{'=' * block.level} {text}{mark}"
        if isinstance(block, Paragraph):
            return self.inlines(block.children)
        if isinstance(block, CodeBlock):
            return self.code_block(block)
        if isinstance(block, Output):
            severity = f"severity: {string_literal(block.severity)}"
            return call_with_raw("output", severity, block.text)
        if isinstance(block, ListBlock):
            return self.list_block(block)
        if isinstance(block, Quote):
            return boxed("quote(block: true)", self.blocks(block.children))
        if isinstance(block, Epigraph):
            return boxed("epigraph", self.blocks(block.children))
        if isinstance(block, Definitions):
            return "\n".join(
                f"/ {self.inlines(item.term, lines=False)}: "
                + indent(self.blocks(item.details)).lstrip()
                for item in block.items
            )
        if isinstance(block, Figure):
            return self.figure(block)
        if isinstance(block, Exercise):
            return boxed(exercise_call(block), self.blocks(block.children))
        if isinstance(block, Quiz):
            return boxed("quiz", self.blocks(block.children))
        if isinstance(block, Solution):
            return boxed("solution", self.blocks(block.children))
        if isinstance(block, Details):
            summary = self.content(block.summary)
            return boxed(
                f"details{arguments(('summary', summary))}",
                self.blocks(block.children),
            )
        if isinstance(block, Display):
            named = "centered: true" if block.centered else ""
            return call_with_raw("display", named, block.text)
        if isinstance(block, Bnf):
            return raw_block(bnf_source(block), BNF_LANGUAGE)
        if isinstance(block, TitlePage):
            raise EmitError("a title page inside a chapter")
        raise TypeError(f"not a block: {block!r}")

    def code_block(self, block: CodeBlock) -> str:
        """A raw block; with identifier links, wrapped in the chapter's
        link table (``#linked(KEY)[…]``, the table in ``*.links.tsv``)."""
        source = raw_block(block.text, block.language)
        if not block.spans:
            return source
        if not block.key.isdigit():
            raise EmitError(f"a linked block without a key: {block.key!r}")
        return f"#{LINK_TABLE}({block.key}){content_block(source)}"

    def list_block(self, block: ListBlock) -> str:
        """A list with markers, each item's blocks indented under it."""
        markers = tuple(
            f"{block.start + i}." if block.ordered else "-"
            for i in range(len(block.items))
        )
        items = tuple(
            self.list_item(marker, item)
            for marker, item in zip(markers, block.items, strict=True)
        )
        loose = any(len(item) > 1 for item in block.items)
        return ("\n\n" if loose else "\n").join(items)

    def list_item(self, marker: str, item: tuple[Block, ...]) -> str:
        """One item of a list."""
        body = indent(self.blocks(item))
        if item and isinstance(item[0], Paragraph):
            return f"{marker} {body.lstrip()}"
        return f"{marker}\n{body}" if body else marker

    def figure(self, block: Figure) -> str:
        """A drawing in a file of its own."""
        if block.width and not LENGTH_RE.fullmatch(block.width):
            raise EmitError(f"not a length: {block.width!r}")
        path = string_literal(f"{FIGURES_DIR}/{block.name}")
        alt = f", alt: {string_literal(block.alt)}" if block.alt else ""
        width = f"width: {block.width}, " if block.width else ""
        return f"#diagram({width}image({path}{alt}))"


def exercise_call(block: Exercise) -> str:
    """``exercise(stars: 2, name: "nandb", level: "advanced", …)``."""
    return "exercise" + arguments(
        ("stars", str(block.stars)),
        ("name", string_literal(block.name)),
        ("level", string_literal("advanced") if block.advanced else ""),
        ("optional", "true" if block.optional else ""),
        ("manual", "true" if block.manual else ""),
    )


# --- Files ---


def is_numbered(edition: Edition) -> bool:
    """Whether the books number their chapters and sections (Verso writes
    the numbers into the headings of the Lean edition)."""
    return any(
        isinstance(block, Heading) and block.number
        for volume in edition.volumes
        for chapter in volume.chapters
        for _, block in block_paths(chapter.blocks)
    )


def chapter_show(chapter: Chapter, numbered: bool) -> str:
    """``#show: chapter`` with the arguments the chapter needs: no numbers
    for an unnumbered chapter of a numbered edition, the name of its web
    page when its label's tag is not the chapter's Verso name."""
    title = chapter.blocks[0]
    unnumbered = numbered and isinstance(title, Heading) and not title.number
    named = arguments(
        ("numbered", "false" if unnumbered else ""),
        (
            "file",
            string_literal(chapter.name)
            if chapter.anchor != chapter.name
            else "",
        ),
    )
    return f"#show: chapter.with{named}" if named else "#show: chapter"


def emit_chapter(chapter: Chapter, numbered: bool = False) -> str:
    """A chapter's file."""
    head = (
        LIBRARY_IMPORT,
        chapter_show(chapter, numbered),
        *(
            (
                f"#let {LINK_TABLE} = link-table("
                f"read({string_literal(links_file(chapter))}))",
            )
            if has_linked_code(chapter)
            else ()
        ),
    )
    body = BlockEmitter(chapter.volume).blocks(chapter.blocks)
    return "\n".join(head) + f"\n\n{body}\n"


def show_with(function: str, pairs: tuple[tuple[str, str], ...]) -> str:
    """``#show: function.with(…)``, one argument per line."""
    lines = tuple(
        f"{INDENT}{name}: {value}," for name, value in pairs if value
    )
    return f"#show: {function}.with(\n" + "\n".join(lines) + "\n)"


def includes(paths: tuple[str, ...]) -> str:
    """``#include "…"`` lines."""
    return "\n".join(f"#include {string_literal(path)}" for path in paths)


def tuple_literal(items: tuple[str, ...]) -> str:
    """A Typst array of strings: ``("a", "b")``, ``("a",)``."""
    values = tuple(string_literal(item) for item in items)
    return f"({values[0]},)" if len(values) == 1 else f"({', '.join(values)})"


def emit_volume(volume: Volume) -> str:
    """A volume's file: its title page's metadata and its chapters."""
    emitter = BlockEmitter(volume.key)
    page = volume.title_page
    if page.anchor != volume.key:
        raise EmitError(f"{volume.key}: the title page is {page.anchor!r}")
    notes = emitter.blocks(page.children)
    pairs = (
        ("id", string_literal(volume.key)),
        ("title", emitter.content(page.title)),
        ("authors", tuple_literal(page.authors) if page.authors else ""),
        (
            "notes",
            f"[\n{indent(notes, INDENT * 2)}\n{INDENT}]" if notes else "",
        ),
    )
    chapters = tuple(chapter_file(chapter) for chapter in volume.chapters)
    return (
        f"{LIBRARY_IMPORT}\n{show_with('volume', pairs)}\n\n"
        f"{includes(chapters)}\n"
    )


def edition_pairs(
    edition: Edition,
    title: str,
    cover: str,
    subtitle: str = "",
    combined: bool = False,
) -> tuple[tuple[str, str], ...]:
    """The arguments of ``edition`` (those with an empty value are left
    out)."""
    return (
        ("key", string_literal(edition.key)),
        ("title", title),
        ("subtitle", subtitle),
        ("cover", f"image({string_literal(cover)})"),
        ("combined", "true" if combined else ""),
        ("numbered", "true" if is_numbered(edition) else ""),
    )


def emit_volume_entry(edition: Edition, volume: Volume) -> str:
    """The entry file of a volume built alone (``lf/main.typ``)."""
    title = BlockEmitter(volume.key).content(volume.title_page.title)
    pairs = edition_pairs(edition, title, f"../{COVER_FILE}")
    return (
        f"{LIBRARY_IMPORT}\n{show_with('edition', pairs)}\n\n"
        f"{includes((VOLUME_FILE,))}\n"
    )


def plain_content(text: str) -> str:
    """Text as a content block (``[…]``), escaped, on one line."""
    return content_block(render_inlines(InlineContext(""), (Text(text),)))


def emit_edition(edition: Edition) -> str:
    """The entry file of an edition: its volumes as parts of one book."""
    subtitle = (
        plain_content(edition.description) if edition.description else ""
    )
    pairs = edition_pairs(
        edition,
        plain_content(edition.title),
        COVER_FILE,
        subtitle=subtitle,
        combined=True,
    )
    volumes = tuple(f"{v.key}/{VOLUME_FILE}" for v in edition.volumes)
    return (
        f"{LIBRARY_IMPORT}\n{show_with('edition', pairs)}\n\n"
        f"{includes(volumes)}\n"
    )

"""One chapter as a Verso document.

The input is the chapter's skeleton with its translation filled in, every
translated segment still wrapped in its ``<sfseg n="…">`` marker so that
the conversion can account for each of them, and the original coqdoc page,
from which the identifier links of the code are taken.

Each construct has a handler; anything without one raises
``ConversionError`` with the chapter and the element's path, so nothing is
dropped silently.
"""

import copy
import re
from collections.abc import Callable, Iterable, Mapping
from dataclasses import dataclass, field
from functools import reduce
from html import unescape
from itertools import count

import lxml.html
from lxml import etree

from .verso_code import (
    CodeWalk,
    ConversionError,
    IdRef,
    Layout,
    classes,
    comment_texts,
    dedent,
    has_class,
    raw_code_text,
    rule_parts,
    rule_text,
    split_marks,
    subscript,
    trim_block,
)
from .verso_links import (
    DANGLING_PREFIX,
    DEFINITION_MARK,
    CodeTargets,
    Entry,
    clean_anchor,
    entries_for,
    link_targets,
    place,
    slug_part,
)
from .verso_markup import (
    Block,
    Code,
    CodeBlock,
    Emph,
    Heading,
    Inline,
    Link,
    ListBlock,
    Para,
    Quote,
    Role,
    Strong,
    Text,
    collapse_whitespace,
    lean_string,
    normalize,
)

SEGMENT_TAG = "sfseg"
HEADING_TAGS = ("h1", "h2", "h3", "h4", "h5", "h6")
BLOCK_TAGS = frozenset(
    {"p", "ul", "ol", "pre", "div", "table", "blockquote", *HEADING_TAGS}
)
INLINE_CODE_CLASSES = {"inlinecode": "coq", "inlinecode-ocaml": "ocaml"}
STRONG_CLASSES = frozenset({"red", "loud"})
TRANSPARENT_CLASSES = frozenset({"qed", "nowrap", "inlineref", "gray-font"})
SITE_LINK_RE = re.compile(
    r"^https?://softwarefoundations\.cis\.upenn\.edu/"
    r"([a-z]+)-current/([A-Za-z0-9_.]*?)(?:\.html)?(?:#(.*))?$"
)
LOCAL_LINK_RE = re.compile(r"^([A-Za-z0-9_.]+)\.html(?:#(.*))?$")
SCHEME_RE = re.compile(r"^[a-z][a-z0-9+.-]*:", re.IGNORECASE)
FRONT_PAGES = frozenset({"index", "toc"})
ROADMAP_PAGE = "deps"
ROADMAP_TAG = "Roadmap"
ENGLISH_SLUG_RE = re.compile(r"[^A-Za-z0-9]+")
TAG_RE = re.compile(r"<[^>]+>")
MAX_FILE_NAME = 60
NUMBER_FALSE = ("number", "false")

# Links of the original pages that lead nowhere, by (volume, page): the
# chapter they mean, as (volume, chapter), or None to keep only the text.
LINK_FIXES: Mapping[tuple[str, str], tuple[str, str] | None] = {
    ("plf", "Imp"): ("lf", "Imp"),
    ("plf", "Maps"): ("lf", "Maps"),
    ("plf", "MoreSTLC"): ("plf", "MoreStlc"),
    ("vfa", "Lists"): ("lf", "Lists"),
    ("lf", "Tactics.v"): ("lf", "Tactics"),
    ("slf", "Record"): ("slf", "Records"),
    ("slf", "Array"): ("slf", "Arrays"),
    ("slf", "Himpl.v"): ("slf", "Himpl"),
    ("slf", "Struct"): None,
    ("secf", "Maps"): ("lf", "Maps"),
}
# Citations whose anchor is spelled differently in the bibliography, by
# (volume, chapter, fragment as written).
FRAGMENT_FIXES: Mapping[tuple[str, str, str], str] = {
    ("plf", "Bib", "Harper-2016"): "Harper-2015",
    ("slf", "Bib", "O’Hearn,-Reynolds,_and_Yang_2001"): (
        "O'Hearn,-Reynolds,_and_Yang_2001"
    ),
}
# Displayed code ([[ … ]]) that is not Rocq, recognised by how its text
# begins: everywhere (the BibTeX entry of each Preface), and by (volume,
# chapter) for shell commands and tool output.  It becomes a plain block,
# with coqdoc's subscript digits turned back into digits.
PLAIN_DISPLAYED_PREFIXES = ("@book",)
PLAIN_DISPLAYED: Mapping[tuple[str, str], tuple[str, ...]] = {
    ("qc", "QC"): ("===>",),
    ("qc", "QuickChickTool"): ("quickChick ", "===>"),
    ("vc", "Postscript"): ("`coqc -where`",),
}
DIGITS = str.maketrans("₀₁₂₃₄₅₆₇₈₉", "0123456789")
# Words of prose in which coqdoc made subscripts of plain digits (keys,
# product and version names), by (volume, chapter); their ``<sub>``
# digits stay digits.  Each word must occur in its chapter.
PLAIN_SUBSCRIPTS: Mapping[tuple[str, str], tuple[str, ...]] = {
    ("lf", "Preface"): ("F1", "x86"),
    ("plf", "Postscript"): ("C90", "x86"),
    ("vfa", "Extract"): ("i9",),
    ("vfa", "Redblack"): ("i9",),
    ("slf", "Postscript"): ("Z3",),
    ("secf", "Bib"): ("v1",),
    ("secf", "SpecCT"): ("i7", "v1"),
}
PLAIN_WORD_RE = re.compile(r"(.*?)(\d+)")
WORD_CHAR_RE = re.compile(r"[A-Za-z0-9_]")
# What upstream auto-linking took into an address from the text after it:
# sentence punctuation, and a closing parenthesis that has no opening one.
TRAILING_PUNCTUATION = frozenset(".,;:!?")
OPENING, CLOSING = "(", ")"


class Break:
    """A paragraph break inside inline content."""


BREAK = Break()
Item = Inline | Break | CodeBlock


@dataclass(frozen=True)
class RawHeading:
    """A section heading before levels, tags and file names are settled."""

    level: int
    inlines: tuple[Inline, ...]
    anchor: str
    english: str


@dataclass(frozen=True)
class DisplayedLinks:
    """The links of one displayed code piece of the original page."""

    spans: tuple[tuple[int, int], ...]
    refs: tuple[IdRef, ...]


@dataclass(frozen=True)
class Original:
    """What the conversion needs from a chapter's original coqdoc page."""

    codes: tuple[etree._Element, ...]
    displayed: Mapping[str, DisplayedLinks]
    ref_count: int
    def_count: int
    # definition anchors whose id an earlier one already has
    repeated_def_count: int


@dataclass(frozen=True)
class VolumeIndex:
    """Facts about the whole volume that links in a chapter depend on."""

    volume: str
    chapters: frozenset[str]
    volumes: frozenset[str]
    has_roadmap: bool
    # (chapter, anchor id) -> anchor slug, for anchors in prose
    prose_anchors: Mapping[tuple[str, str], str]
    # chapter -> ids of the definition anchors in its code
    definitions: Mapping[str, frozenset[str]]


@dataclass
class Trace:
    """What a conversion met on its way: segments, links, problems."""

    segments: list[int] = field(default_factory=list)
    refs: int = 0
    defs: int = 0
    # links whose anchor the original page lacks; they lead to the chapter
    dangling: int = 0
    notes: list[str] = field(default_factory=list)
    # ids of the definition anchors placed so far, in reading order
    anchored: set[str] = field(default_factory=set)
    # definition anchors left out because an earlier one has the same id
    repeated_defs: int = 0
    # the words of PLAIN_SUBSCRIPTS met
    plain_subscripts: set[str] = field(default_factory=set)


@dataclass(frozen=True)
class Context:
    volume: str
    chapter: str
    index: VolumeIndex
    original: Original
    english: Mapping[int, str]
    trace: Trace
    root: etree._ElementTree

    def where(self, element: etree._Element) -> str:
        return f"{self.volume}/{self.chapter} {self.root.getpath(element)}"

    def record(self, element: etree._Element) -> None:
        self.trace.segments.append(int(element.get("n")))


@dataclass(frozen=True)
class ChapterDocument:
    title: tuple[Inline, ...]
    blocks: tuple[Block, ...]
    tables: tuple[tuple[Entry, ...], ...]


# --------------------------------------------------------------------------
# DOM helpers
# --------------------------------------------------------------------------


Node = str | etree._Element


def child_nodes(element: etree._Element) -> tuple[Node, ...]:
    """Text and element children in order (XML comments left out)."""
    nodes: list[Node] = [element.text] if element.text else []
    for child in element:
        if isinstance(child.tag, str):
            nodes.append(child)
        if child.tail:
            nodes.append(child.tail)
    return tuple(nodes)


def is_block_node(node: Node) -> bool:
    return not isinstance(node, str) and node.tag in BLOCK_TAGS


def require_blank(text: str | None, where: str) -> None:
    if text and text.strip():
        raise ConversionError(f"{where}: 예상하지 못한 글 {text.strip()!r}")


# --------------------------------------------------------------------------
# Inline content
# --------------------------------------------------------------------------


def inline_items(nodes: Iterable[Node], ctx: Context) -> tuple[Item, ...]:
    return tuple(
        item
        for node in nodes
        for item in (
            (Text(collapse_whitespace(node)),)
            if isinstance(node, str)
            else inline_element(node, ctx)
        )
    )


def only_inlines(items: tuple[Item, ...], where: str) -> tuple[Inline, ...]:
    if any(isinstance(item, Break | CodeBlock) for item in items):
        raise ConversionError(f"{where}: 이 자리에는 문단을 나눌 수 없습니다")
    return items


def wrap(make: Callable[[tuple[Inline, ...]], Inline], items: tuple) -> tuple:
    """Wrap every run of inline items, leaving breaks and blocks between."""

    def step(done: tuple, item: Item) -> tuple:
        if isinstance(item, Break | CodeBlock):
            return (*done, item)
        if done and isinstance(done[-1], list):
            return (*done[:-1], [*done[-1], item])
        return (*done, [item])

    return tuple(
        make(tuple(group)) if isinstance(group, list) else group
        for group in reduce(step, items, ())
    )


def is_displayed(span: etree._Element) -> bool:
    """coqdoc's displayed code (``[[ … ]]``): several lines, or set off by a
    line break before it."""
    if span.find(".//br") is not None:
        return True
    previous = span.getprevious()
    return (
        previous is not None
        and previous.tag == "br"
        and not (previous.tail or "").strip()
    )


def inline_code_text(element: etree._Element, ctx: Context) -> str:
    walk = CodeWalk(Layout.INLINE, ctx.where(element), on_segment=ctx.record)
    return " ".join(raw_code_text(element, walk).split())


def is_plain_displayed(text: str, volume: str, chapter: str) -> bool:
    """Whether displayed code is something other than Rocq."""
    prefixes = (
        *PLAIN_DISPLAYED_PREFIXES,
        *PLAIN_DISPLAYED.get((volume, chapter), ()),
    )
    return text.startswith(prefixes)


def displayed_code(
    span: etree._Element, language: str, ctx: Context
) -> CodeBlock:
    walk = CodeWalk(Layout.DISPLAYED, ctx.where(span), on_segment=ctx.record)
    text = dedent(raw_code_text(span, walk))
    if language != "coq":
        return CodeBlock(text, language)
    found = ctx.original.displayed.get(text)
    if is_plain_displayed(text, ctx.volume, ctx.chapter):
        if found:
            raise ConversionError(f"{ctx.where(span)}: 링크가 있는 평문 코드")
        return CodeBlock(text.translate(DIGITS))
    links = coq_links(text, found.spans, found.refs, ctx) if found else ()
    return CodeBlock(text, language, links=links)


def preceding_text(element: etree._Element) -> str:
    """The text right before an element inside its parent."""
    previous = element.getprevious()
    if previous is None:
        return element.getparent().text or ""
    return previous.tail or ""


def plain_word(before: str, digits: str, plain: tuple[str, ...]) -> str:
    """The word of ``plain`` that ``<sub>digits</sub>`` after ``before``
    ends, or ``""``: the word's letters end ``before`` and start a word."""

    def ends(word: str) -> bool:
        stem, number = PLAIN_WORD_RE.fullmatch(word).groups()
        start = len(before) - len(stem)
        return (
            number == digits
            and before.endswith(stem)
            and not (start > 0 and WORD_CHAR_RE.match(before[start - 1]))
        )

    return next((word for word in plain if ends(word)), "")


def prose_subscript(element: etree._Element, ctx: Context) -> Text:
    """Subscript digits, unless coqdoc made them of a plain word."""
    digits = "".join(element.itertext())
    word = plain_word(
        preceding_text(element),
        digits,
        PLAIN_SUBSCRIPTS.get((ctx.volume, ctx.chapter), ()),
    )
    if word:
        ctx.trace.plain_subscripts.add(word)
        return Text(digits)
    return Text(subscript(digits, ctx.where(element)))


def inline_element(element: etree._Element, ctx: Context) -> tuple[Item, ...]:
    tag = element.tag
    names = set(classes(element))
    children = child_nodes(element)
    if tag == SEGMENT_TAG:
        ctx.record(element)
        return inline_items(children, ctx)
    if tag == "br":
        return (BREAK,)
    if tag in ("i", "em"):
        return wrap(Emph, inline_items(children, ctx))
    if tag in ("b", "strong"):
        return wrap(Strong, inline_items(children, ctx))
    if tag == "sub":
        return (prose_subscript(element, ctx),)
    if tag == "code":
        return (Code(inline_code_text(element, ctx)),)
    if tag == "a":
        return link(element, ctx)
    if tag == "div" and names == {"paragraph"}:
        return (BREAK,)
    if tag != "span":
        raise ConversionError(
            f"{ctx.where(element)}: 알 수 없는 인라인 <{tag}>"
        )
    language = next(
        (
            INLINE_CODE_CLASSES[name]
            for name in names
            if name in INLINE_CODE_CLASSES
        ),
        None,
    )
    if language and is_displayed(element):
        return (displayed_code(element, language, ctx),)
    if language or names == {"comment"}:
        return (Code(inline_code_text(element, ctx)),)
    if names & STRONG_CLASSES:
        return wrap(Strong, inline_items(children, ctx))
    if names <= TRANSPARENT_CLASSES:
        return inline_items(children, ctx)
    raise ConversionError(
        f"{ctx.where(element)}: 알 수 없는 span 클래스 {sorted(names)}"
    )


# --------------------------------------------------------------------------
# Links in prose
# --------------------------------------------------------------------------


def chapter_ref(
    volume: str, chapter: str, fragment: str, ctx: Context, where: str
) -> tuple[str, str]:
    """(role or "url", argument) of a link to a page of the series."""
    fixed = LINK_FIXES.get((volume, chapter), (volume, chapter))
    if fixed is None:
        return "text", ""
    volume, chapter = fixed
    if volume not in ctx.index.volumes:
        raise ConversionError(f"{where}: 알 수 없는 권 {volume!r}")
    same = volume == ctx.volume
    if chapter in FRONT_PAGES:
        return ("ref", volume) if same else ("url", f"../{volume}/")
    if chapter == ROADMAP_PAGE:
        if not same or not ctx.index.has_roadmap:
            raise ConversionError(f"{where}: 로드맵이 없는 권의 deps.html")
        return "ref", ROADMAP_TAG
    if not same:
        if fragment:
            ctx.trace.notes.append(f"{where}: 다른 권 링크의 #{fragment} 생략")
        return "url", f"../{volume}/{chapter}/"
    if chapter not in ctx.index.chapters:
        raise ConversionError(f"{where}: 없는 장 {chapter!r}")
    if not fragment:
        return "ref", chapter
    fragment = FRAGMENT_FIXES.get((volume, chapter, fragment), fragment)
    slug = ctx.index.prose_anchors.get((chapter, fragment))
    if slug is None:
        raise ConversionError(f"{where}: 없는 앵커 {chapter}#{fragment}")
    return "anchorRef", slug


def link_destination(href: str, ctx: Context, where: str) -> tuple[str, str]:
    site = SITE_LINK_RE.match(href)
    if site:
        volume, page, fragment = site.groups()
        return chapter_ref(volume, page or "index", fragment or "", ctx, where)
    if SCHEME_RE.match(href):
        return "url", href
    local = LOCAL_LINK_RE.match(href)
    if local is None:
        raise ConversionError(f"{where}: 알 수 없는 링크 {href!r}")
    page, fragment = local.groups()
    fragment = re.sub(r"\s+", "_", unescape(fragment or "").strip())
    return chapter_ref(ctx.volume, page, fragment, ctx, where)


def link(element: etree._Element, ctx: Context) -> tuple[Inline, ...]:
    where = ctx.where(element)
    children = only_inlines(inline_items(child_nodes(element), ctx), where)
    href = element.get("href")
    anchor = element.get("id")
    if href is None and anchor is not None:
        slug = ctx.index.prose_anchors[(ctx.chapter, anchor)]
        return (Role("anchor", slug, children),)
    if href is None or anchor is not None:
        raise ConversionError(f"{where}: href와 id의 조합이 이상한 <a>")
    kind, target = link_destination(clean_anchor(href), ctx, where)
    if kind == "text":
        ctx.trace.notes.append(
            f"{where}: 대상이 없는 링크 {href!r} 를 글로 둠"
        )
        return children
    if kind == "url":
        return url_link(children, element, target)
    return (Role(kind, target, children),)


def shows_address(element: etree._Element, url: str) -> bool:
    """Whether a link's text is its own address, as auto-linking makes."""
    return collapse_whitespace("".join(element.itertext())).strip() == url


def swallowed_punctuation(url: str) -> int:
    """How many characters at the end of an auto-linked address are the
    punctuation after it: sentence punctuation, and closing parentheses
    that open nowhere in the address."""
    last = url[-1:]
    unbalanced = last == CLOSING and url.count(CLOSING) > url.count(OPENING)
    if last in TRAILING_PUNCTUATION or unbalanced:
        return swallowed_punctuation(url[:-1]) + 1
    return 0


def url_link(
    children: tuple[Inline, ...], element: etree._Element, url: str
) -> tuple[Inline, ...]:
    """A link to an address.  One that shows its own address is written
    with the address as text, without the subscripts coqdoc made of its
    digits, and leaves the punctuation that auto-linking took into it as
    text after the link."""
    if not shows_address(element, url):
        return (Link(children, url),)
    cut = len(url) - swallowed_punctuation(url)
    address, rest = url[:cut], url[cut:]
    return (Link((Text(address),), address), *((Text(rest),) if rest else ()))


# --------------------------------------------------------------------------
# Code
# --------------------------------------------------------------------------


def code_targets(ctx: Context) -> CodeTargets:
    return CodeTargets(ctx.chapter, ctx.index.chapters, ctx.index.definitions)


def coq_links(
    text: str,
    spans: tuple[tuple[int, int], ...],
    refs: tuple[IdRef, ...],
    ctx: Context,
) -> tuple[Entry, ...]:
    """The link table of a block, with every original link accounted for.

    coqdoc gives some definition anchors of a page the same id (each token
    of an unnamed ``Goal``, a name stated again after ``Fail`` or
    ``Abort``, the binders of a pattern); only the first of them stays an
    anchor, and the others are counted in ``repeated_defs``.
    """
    marked = link_targets(refs, code_targets(ctx))
    ctx.trace.dangling += sum(
        target is not None and target.startswith(DANGLING_PREFIX)
        for target in marked
    )
    targets = tuple(
        target.removeprefix(DANGLING_PREFIX) if target else target
        for target in marked
    )
    repeated = repeated_definitions(targets, frozenset(ctx.trace.anchored))
    ctx.trace.repeated_defs += sum(repeated)
    kept = tuple(
        index
        for index, target in enumerate(targets)
        if target is not None and not repeated[index]
    )
    for index, target in enumerate(targets):
        if target is None:
            ctx.trace.notes.append(
                f"{ctx.volume}/{ctx.chapter}: 링크 대상이 책에 없음 "
                f"{text[slice(*spans[index])]!r} → {refs[index].target}"
            )
    entries, unplaced = entries_for(
        text,
        tuple(spans[i] for i in kept),
        tuple(targets[i] for i in kept),
    )
    for index in unplaced:
        span = spans[kept[index]]
        ctx.trace.notes.append(
            f"{ctx.volume}/{ctx.chapter}: 규칙으로 찾을 수 없는 링크 "
            f"{text[slice(*span)]!r}"
        )
    placed = tuple(
        spans[kept[i]] for i in range(len(kept)) if i not in unplaced
    )
    if place(text, entries) != placed:
        raise ConversionError(
            f"{ctx.volume}/{ctx.chapter}: 링크 자리 검증 실패"
        )
    ctx.trace.refs += sum(not entry.is_def for entry in entries)
    ctx.trace.defs += sum(entry.is_def for entry in entries)
    ctx.trace.anchored.update(
        entry.target for entry in entries if entry.is_def
    )
    return entries


def repeated_definitions(
    targets: tuple[str | None, ...], anchored: frozenset[str]
) -> tuple[bool, ...]:
    """Which targets are definitions (``=ID``) of an id that is anchored
    already, or that a target before them in the block defines."""

    def step(
        state: tuple[frozenset[str], tuple[bool, ...]], target: str | None
    ) -> tuple[frozenset[str], tuple[bool, ...]]:
        seen, flags = state
        if target is None or not target.startswith(DEFINITION_MARK):
            return seen, (*flags, False)
        anchor = target.removeprefix(DEFINITION_MARK)
        return seen | {anchor}, (*flags, anchor in seen)

    return reduce(step, targets, (anchored, ()))[1]


def code_pieces(
    code: etree._Element, where: str
) -> tuple[etree._Element | tuple[etree._Element], ...]:
    """A ``div.code`` cut at the prose (``div.doc``) inside it.

    Code pieces are fresh ``div`` elements; prose comes as 1-tuples.
    """
    pieces: list = [etree.Element("div")]
    pieces[0].text = code.text
    for child in code:
        if isinstance(child.tag, str) and has_class(child, "doc"):
            require_blank(child.tail, where)
            pieces.extend(((child,), etree.Element("div")))
        else:
            pieces[-1].append(copy.deepcopy(child))
    return tuple(pieces)


def coq_block(
    piece: etree._Element, original: etree._Element, ctx: Context, where: str
) -> tuple[CodeBlock, ...]:
    walk = CodeWalk(Layout.BLOCK, where, on_segment=ctx.record)
    text = trim_block(raw_code_text(piece, walk))
    comments = comment_texts(piece, CodeWalk(Layout.BLOCK, where))
    refs: list[IdRef] = []
    source = CodeWalk(Layout.BLOCK, where, iter(comments), refs)
    marked = trim_block(raw_code_text(original, source))
    original_text, spans = split_marks(marked)
    if original_text != text:
        raise ConversionError(f"{where}: 원문 코드와 번역 코드가 다릅니다")
    if next(source.comments, None) is not None:
        raise ConversionError(f"{where}: 원문과 번역의 주석 개수가 다릅니다")
    if not text.strip():
        if refs:
            raise ConversionError(f"{where}: 빈 코드에 링크가 있습니다")
        return ()
    links = coq_links(text, spans, tuple(refs), ctx)
    return (CodeBlock(text, "coq", links=links),)


def code_blocks(
    code: etree._Element, original: etree._Element, ctx: Context
) -> tuple:
    where = ctx.where(code)
    ours = code_pieces(code, where)
    theirs = code_pieces(original, where)
    if len(ours) != len(theirs):
        raise ConversionError(f"{where}: 원문과 코드 조각 수가 다릅니다")
    return tuple(
        block
        for mine, source in zip(ours, theirs, strict=True)
        for block in (
            container_blocks(mine[0], ctx)
            if isinstance(mine, tuple)
            else coq_block(mine, source, ctx, where)
        )
    )


# --------------------------------------------------------------------------
# Blocks
# --------------------------------------------------------------------------


def is_blank(inlines: tuple[Inline, ...]) -> bool:
    """Nothing but white space, as between a line break and displayed code."""
    return all(
        isinstance(node, Text) and not node.text.strip() for node in inlines
    )


def paragraphs(items: tuple[Item, ...]) -> tuple[Block, ...]:
    """Inline items cut into paragraphs at breaks and displayed code;
    a run of nothing but white space makes no paragraph."""

    def step(done: tuple, item: Item) -> tuple:
        if isinstance(item, Break):
            return (*done, BREAK)
        if isinstance(item, CodeBlock):
            return (*done, item)
        if done and isinstance(done[-1], list):
            return (*done[:-1], [*done[-1], item])
        return (*done, [item])

    grouped = reduce(step, items, ())
    return tuple(
        block
        for group in grouped
        for block in (
            (Para(normalize(group)),)
            if isinstance(group, list) and not is_blank(normalize(group))
            else (group,)
            if isinstance(group, CodeBlock)
            else ()
        )
    )


def english_title(heading: etree._Element, ctx: Context) -> str:
    segment = next(heading.iter(SEGMENT_TAG), None)
    source = (
        ctx.english.get(int(segment.get("n")), "")
        if segment is not None
        else "".join(heading.itertext())
    )
    return unescape(TAG_RE.sub("", source))


def heading(element: etree._Element, ctx: Context) -> RawHeading:
    where = ctx.where(element)
    anchor = element.get("id")
    if not anchor or not has_class(element, "section"):
        raise ConversionError(f"{where}: id 없는 제목")
    english = english_title(element, ctx)
    inlines = only_inlines(inline_items(child_nodes(element), ctx), where)
    return RawHeading(int(element.tag[1]), inlines, anchor, english)


def list_block(element: etree._Element, ctx: Context) -> ListBlock:
    where = ctx.where(element)
    require_blank(element.text, where)
    items = []
    for child in element:
        require_blank(child.tail, where)
        if child.tag != "li":
            raise ConversionError(f"{where}: 목록 안의 <{child.tag}>")
        blocks = nested_blocks(child, ctx)
        if not blocks:
            raise ConversionError(f"{ctx.where(child)}: 빈 목록 항목")
        items.append(blocks)
    return ListBlock(tuple(items))


def rule_block(element: etree._Element, ctx: Context) -> CodeBlock:
    where = ctx.where(element)
    tables = [child for child in element if child.tag == "table"]
    others = [child for child in element if child.tag != "table"]
    if len(tables) != 1 or others or not has_class(tables[0], "infrule"):
        raise ConversionError(f"{where}: 추론 규칙이 아닌 div.center")
    return CodeBlock(rule_text(*rule_parts(tables[0], where)))


def pre_block(element: etree._Element, ctx: Context) -> CodeBlock:
    walk = CodeWalk(Layout.PRE, ctx.where(element), on_segment=ctx.record)
    return CodeBlock(raw_code_text(element, walk).strip("\n"))


def block_element(element: etree._Element, ctx: Context) -> tuple:
    tag = element.tag
    names = set(classes(element))
    if tag == "p":
        return paragraphs(inline_items(child_nodes(element), ctx))
    if tag == "ul":
        return (list_block(element, ctx),)
    if tag == "pre":
        return (pre_block(element, ctx),)
    if tag in HEADING_TAGS:
        return (heading(element, ctx),)
    if tag == "div" and names == {"center"}:
        return (rule_block(element, ctx),)
    if tag == "div" and names == {"quote"}:
        return (Quote(nested_blocks(element, ctx)),)
    if tag == "div" and names == {"paragraph"}:
        return ()
    if tag == "div" and names == {"doc"}:
        return container_blocks(element, ctx)
    raise ConversionError(
        f"{ctx.where(element)}: 알 수 없는 블록 <{tag} class={sorted(names)}>"
    )


def nested_blocks(element: etree._Element, ctx: Context) -> tuple:
    """Blocks inside a list item or a quotation, where sections cannot
    begin."""
    blocks = container_blocks(element, ctx)
    if any(isinstance(block, RawHeading) for block in blocks):
        raise ConversionError(f"{ctx.where(element)}: 목록이나 인용 안의 제목")
    return blocks


def container_blocks(element: etree._Element, ctx: Context) -> tuple:
    """Blocks of an element that mixes inline runs and blocks."""

    def step(done: tuple, node: Node) -> tuple:
        if is_block_node(node):
            return (*done, node)
        if done and isinstance(done[-1], list):
            return (*done[:-1], [*done[-1], node])
        return (*done, [node])

    groups = reduce(step, child_nodes(element), ())
    return tuple(
        block
        for group in groups
        for block in (
            paragraphs(inline_items(group, ctx))
            if isinstance(group, list)
            else block_element(group, ctx)
        )
    )


# --------------------------------------------------------------------------
# Headings
# --------------------------------------------------------------------------


def english_slug(text: str) -> str:
    slug = ENGLISH_SLUG_RE.sub("-", text).strip("-")
    if len(slug) <= MAX_FILE_NAME:
        return slug
    return slug[:MAX_FILE_NAME].rsplit("-", 1)[0]


def file_names(headings: tuple[RawHeading, ...]) -> tuple[str, ...]:
    """Page names of top-level sections, unique even on a file system that
    ignores case."""

    def step(names: tuple[str, ...], raw: RawHeading) -> tuple[str, ...]:
        name = english_slug(raw.english) or raw.anchor
        taken = {existing.lower() for existing in names}
        if name.lower() in taken:
            name = f"{name}-{raw.anchor}"
        return (*names, name)

    return reduce(step, headings, ())


def section_tag(chapter: str, anchor: str) -> str:
    return f"{chapter}-{anchor}"


def heading_levels(raw_levels: tuple[int, ...]) -> tuple[int, ...]:
    """The depth of each heading under the headings that enclose it.

    Siblings keep one level and a heading is one deeper than the nearest
    shallower heading before it, however many levels the original skips
    (an ``h2`` after an ``h4`` that followed an ``h2`` is a sibling of the
    first ``h2``, not a child of the ``h4``).
    """

    def step(
        state: tuple[tuple[int, ...], tuple[int, ...]], raw: int
    ) -> tuple[tuple[int, ...], tuple[int, ...]]:
        enclosing, levels = state
        still_open = tuple(level for level in enclosing if level < raw)
        return (*still_open, raw), (*levels, len(still_open) + 1)

    return reduce(step, raw_levels, ((), ()))[1]


def settle_headings(blocks: tuple, chapter: str) -> tuple[Block, ...]:
    """Heading levels without gaps, with tags and page names."""
    levels = heading_levels(
        tuple(block.level for block in blocks if isinstance(block, RawHeading))
    )
    tops = tuple(
        block
        for block, level in zip(
            (b for b in blocks if isinstance(b, RawHeading)),
            levels,
            strict=True,
        )
        if level == 1
    )
    files = dict(
        zip((raw.anchor for raw in tops), file_names(tops), strict=True)
    )
    settled = iter(levels)

    def settle(block: Block | RawHeading) -> Block:
        if not isinstance(block, RawHeading):
            return block
        level = next(settled)
        tag = ("tag", lean_string(section_tag(chapter, block.anchor)))
        page = (
            (("file", lean_string(files[block.anchor])),) if level == 1 else ()
        )
        return Heading(level, block.inlines, (tag, *page, NUMBER_FALSE))

    return tuple(settle(block) for block in blocks)


# --------------------------------------------------------------------------
# Link tables
# --------------------------------------------------------------------------


def number_tables(
    blocks: tuple[Block, ...],
) -> tuple[tuple[Block, ...], tuple[tuple[Entry, ...], ...]]:
    """Give every Coq block with links the number of its link table."""
    numbers = count(1)
    tables: list[tuple[Entry, ...]] = []

    def visit(block: Block) -> Block:
        match block:
            case CodeBlock(links=links) if links:
                tables.append(links)
                return CodeBlock(
                    block.text, block.name, f"(links := {next(numbers)})"
                )
            case ListBlock(items):
                return ListBlock(
                    tuple(tuple(visit(b) for b in item) for item in items)
                )
            case Quote(inner):
                return Quote(tuple(visit(b) for b in inner))
        return block

    visited = tuple(visit(block) for block in blocks)
    return visited, tuple(tables)


# --------------------------------------------------------------------------
# Chapter
# --------------------------------------------------------------------------


def chapter_title(element: etree._Element, ctx: Context) -> tuple[Inline, ...]:
    where = ctx.where(element)
    subtitle = element.find('span[@class="subtitle"]')
    if subtitle is None:
        return only_inlines(inline_items(child_nodes(element), ctx), where)
    require_blank(subtitle.tail, where)
    name = collapse_whitespace(element.text or "").strip()
    rest = only_inlines(inline_items(child_nodes(subtitle), ctx), where)
    return normalize((Text(f"{name}: "), *rest))


def convert_chapter(main: etree._Element, ctx: Context) -> ChapterDocument:
    title: tuple[Inline, ...] = ()
    blocks: list = []
    codes = iter(ctx.original.codes)
    require_blank(main.text, ctx.where(main))
    for child in main:
        require_blank(child.tail, ctx.where(child))
        names = set(classes(child))
        if child.tag == "h1" and names == {"libtitle"}:
            title = chapter_title(child, ctx)
        elif child.tag == "div" and names == {"doc"}:
            blocks.extend(container_blocks(child, ctx))
        elif child.tag == "div" and names == {"code"}:
            original = next(codes, None)
            if original is None:
                raise ConversionError(f"{ctx.where(child)}: 원문에 없는 코드")
            blocks.extend(code_blocks(child, original, ctx))
        else:
            raise ConversionError(
                f"{ctx.where(child)}: 알 수 없는 최상위 요소 <{child.tag}>"
            )
    if next(codes, None) is not None:
        raise ConversionError(f"{ctx.volume}/{ctx.chapter}: 원문 코드가 남음")
    if not title:
        raise ConversionError(f"{ctx.volume}/{ctx.chapter}: 장 제목이 없음")
    unused = set(PLAIN_SUBSCRIPTS.get((ctx.volume, ctx.chapter), ())) - (
        ctx.trace.plain_subscripts
    )
    if unused:
        raise ConversionError(
            f"{ctx.volume}/{ctx.chapter}: PLAIN_SUBSCRIPTS의 낱말이 장에 "
            f"없음 {sorted(unused)}"
        )
    settled = settle_headings(tuple(blocks), ctx.chapter)
    numbered, tables = number_tables(settled)
    return ChapterDocument(title, numbered, tables)


# --------------------------------------------------------------------------
# The original page
# --------------------------------------------------------------------------


def displayed_links(
    span: etree._Element, where: str
) -> tuple[str, DisplayedLinks]:
    refs: list[IdRef] = []
    walk = CodeWalk(Layout.DISPLAYED, where, links=refs)
    text, spans = split_marks(dedent(raw_code_text(span, walk)))
    return text, DisplayedLinks(spans, tuple(refs))


def read_original(main: lxml.html.HtmlElement, where: str) -> Original:
    codes = tuple(main.xpath('./div[@class="code"]'))
    spans = (
        span
        for span in main.iter("span")
        if any(name in INLINE_CODE_CLASSES for name in classes(span))
        and is_displayed(span)
        and not span.xpath('ancestor::div[@class="code"]')
        and span.xpath('.//a[@class="idref"]')
    )
    displayed = dict(reversed([displayed_links(s, where) for s in spans]))
    idrefs = main.xpath('.//a[@class="idref"]')
    anchors = tuple(
        anchor_slug(a.get("id")) for a in idrefs if a.get("id") is not None
    )
    return Original(
        codes=codes,
        displayed=displayed,
        ref_count=len(idrefs) - len(anchors),
        def_count=len(anchors),
        repeated_def_count=len(anchors) - len(set(anchors)),
    )


def anchor_slug(anchor: str) -> str:
    """An original definition anchor as its id in the book, less the
    chapter, so that ids which the book would merge count as one."""
    return slug_part(clean_anchor(anchor))


def definition_ids(main: lxml.html.HtmlElement) -> frozenset[str]:
    return frozenset(
        clean_anchor(a.get("id"))
        for a in main.xpath('.//a[@class="idref"][@id]')
    )


def prose_anchor_ids(main: etree._Element) -> tuple[str, ...]:
    return tuple(main.xpath(".//a[@id][not(@href)]/@id"))


def prose_anchor_slug(chapter: str, anchor: str) -> str:
    return f"{chapter}-{slug_part(anchor)}"

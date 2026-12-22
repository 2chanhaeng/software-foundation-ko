"""Turn an original coqdoc chapter page into a skeleton plus segments.

The skeleton is the cleaned-up chapter body in which every translatable
piece of text has been replaced by an ``<sfseg n="…"/>`` marker.  The
segments carry the English text in a simplified inline markup that is
cheap and safe for a translator to work with:

* ``<cN>…</cN>``  opaque inline code; restored verbatim from the original
* ``<aN>…</aN>``  a hyperlink whose text is translatable
* ``<gN>…</gN>``  any other attributed inline wrapper
* ``<i> <b> <sub> <sup> <em> <strong> <code> <br/>``  kept as they are
"""

import re
from collections import Counter
from collections.abc import Iterator
from dataclasses import dataclass, field
from html import escape
from pathlib import Path
from typing import Any

import lxml.html
from lxml import etree

from .common import (
    NBSP,
    ORIGINAL_DIR,
    WORD_RE,
    anchor_id,
    chapter_work_dir,
    collapse_spaces,
    write_json,
)

MARKER_TAG = "sfseg"
CHUNK_CHARS = 9000
CHUNK_SOFT_RATIO = 0.6
CONTEXT_CODE_CHARS = 1200
CONTEXT_CODE_WEIGHT = 0.25

HEADING_TAGS = frozenset({"h1", "h2", "h3", "h4", "h5", "h6"})
BLOCK_TAGS = HEADING_TAGS | frozenset(
    {
        "div",
        "p",
        "ul",
        "ol",
        "li",
        "dl",
        "dt",
        "dd",
        "table",
        "tbody",
        "thead",
        "tr",
        "td",
        "th",
        "pre",
        "blockquote",
        "hr",
    }
)
SIMPLE_TAGS = frozenset({"i", "b", "em", "strong", "sub", "sup", "code"})
ALLOWED_TAGS = BLOCK_TAGS | SIMPLE_TAGS | frozenset({"a", "span", "br", "img"})
RENAMED_TAGS = {"tt": "code", "center": "div", "font": "span"}
ALLOWED_ATTRIBUTES = {
    "a": frozenset({"href"}),
    "img": frozenset({"src", "alt", "width", "height"}),
    "td": frozenset({"colspan", "rowspan"}),
    "th": frozenset({"colspan", "rowspan"}),
    "span": frozenset({"style"}),
}
GLOBAL_ATTRIBUTES = frozenset({"class", "id"})

# coqdoc identifier kinds that the stylesheet colours, mapped to compact
# class names.  Every other kind is unwrapped to plain text.
ID_CLASSES = {
    "keyword": "k",
    "constructor": "c",
    "var": "v",
    "variable": "v",
    "definition": "d",
    "abbreviation": "d",
    "lemma": "d",
    "instance": "d",
    "projection": "d",
    "method": "d",
    "inductive": "t",
    "record": "r",
    "class": "r",
}

EXERCISE_RE = re.compile(
    r"^Exercise: (\d+) stars?, (standard|advanced)"
    r"((?:, (?:optional|especially useful|recommended))*)"
    r"\s*(\(\S+\))?\s*$"
)
EXERCISE_WORDS = {
    "standard": "표준",
    "advanced": "고급",
    "optional": "선택",
    "especially useful": "특히 유용",
    "recommended": "권장",
}
# Boilerplate comments, translated once here so that every chapter agrees.
COMMENT_TRANSLATIONS = {
    "(* FILL IN HERE *)": "(* 여기를 채우세요 *)",
    '(* REPLACE THIS LINE WITH ":= _your_definition_ ." *)': (
        '(* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *)'
    ),
    "(* Do not modify the following line: *)": (
        "(* 다음 줄은 수정하지 마세요: *)"
    ),
    "(* WORKED IN CLASS *)": "(* 수업 시간에 풀이함 *)",
}
RULE_NAME_COMMENT_RE = re.compile(
    r"^\(\*\s*[A-Za-z][A-Za-z0-9]*_[A-Za-z0-9_']*\s*\*\)$"
)

# coqdoc mangles bare URLs that it tries to turn into links twice; these
# patterns restore the intended single link before the page is parsed.
BROKEN_LINK_RE = re.compile(
    r"""<a href="([^"<>\s]*)"><span class="inlineref" <a href='[^']*'>"""
    r"""([^<]*)</span></a>([^<]*)</a>"""
)
ARCHIVE_URL = (
    "https://web.archive.org/web/20070926220746/"
    "http://www.eecs.usma.edu/webs/people/okasaki/jfp99.ps"
)
BROKEN_ARCHIVE_LINK_RE = re.compile(
    r"""<a href="https://web\.archive\.org/web/20070926220746 <a href="""
    r""".*?</span></a>\.</a>"""
)

Node = str | lxml.html.HtmlElement


@dataclass
class Extraction:
    """Mutable accumulator for one chapter's segments and chunk layout."""

    segments: list[dict[str, Any]] = field(default_factory=list)
    # ("seg", id) or ("code", text), in reading order.
    items: list[tuple[str, Any]] = field(default_factory=list)
    comment_ids: dict[str, int] = field(default_factory=dict)
    stats: Counter = field(default_factory=Counter)

    def add(self, kind: str, src: str, table: dict[str, Any]) -> int:
        seg_id = len(self.segments) + 1
        auto = auto_translation(kind, src)
        self.segments.append(
            {
                "id": seg_id,
                "kind": kind,
                "src": src,
                "table": table,
                "auto": auto,
            }
        )
        self.stats["auto" if auto is not None else "manual"] += 1
        if auto is None:
            self.items.append(("seg", seg_id))
        return seg_id


def auto_translation(kind: str, src: str) -> str | None:
    """Mechanical translation for boilerplate, or None if a human is needed."""
    if kind == "comment":
        return COMMENT_TRANSLATIONS.get(src)
    match = EXERCISE_RE.match(src) if kind.startswith("h") else None
    if match is None:
        return None
    stars, level, extras, name = match.groups()
    words = (level, *filter(None, extras.split(", ")))
    labels = ", ".join(EXERCISE_WORDS[word] for word in words)
    return f"연습문제: 별 {stars}개, {labels}" + (f" {name}" if name else "")


# --------------------------------------------------------------------------
# DOM helpers
# --------------------------------------------------------------------------


def classes(element: lxml.html.HtmlElement) -> tuple[str, ...]:
    return tuple((element.get("class") or "").split())


def is_block(node: Node) -> bool:
    return not isinstance(node, str) and node.tag in BLOCK_TAGS


def has_block_descendant(element: lxml.html.HtmlElement) -> bool:
    return any(child.tag in BLOCK_TAGS for child in element.iterdescendants())


def child_nodes(element: lxml.html.HtmlElement) -> list[Node]:
    """Children of an element as a flat list of strings and elements."""
    nodes: list[Node] = [element.text] if element.text else []
    for child in element:
        nodes.append(child)
        if child.tail:
            nodes.append(child.tail)
    return nodes


def detach_children(element: lxml.html.HtmlElement) -> list[Node]:
    """Remove and return all children; the elements lose their tails."""
    nodes = child_nodes(element)
    for child in list(element):
        child.tail = None
        element.remove(child)
    element.text = None
    return nodes


def append_node(parent: lxml.html.HtmlElement, node: Node) -> None:
    if not isinstance(node, str):
        parent.append(node)
    elif len(parent):
        parent[-1].tail = (parent[-1].tail or "") + node
    else:
        parent.text = (parent.text or "") + node


def make_element(tag: str, **attributes: str) -> lxml.html.HtmlElement:
    element = lxml.html.Element(tag)
    for name, value in attributes.items():
        element.set(name.rstrip("_"), value)
    return element


def plain_text(element: lxml.html.HtmlElement) -> str:
    """Text of an element with <br> as newline and NBSP as space."""
    parts: list[str] = []
    for event, node in etree.iterwalk(element, events=("start", "end")):
        if event == "start":
            parts.append("\n" if node.tag == "br" else node.text or "")
        elif node is not element:
            parts.append(node.tail or "")
    return "".join(parts).replace(NBSP, " ")


# --------------------------------------------------------------------------
# Cleaning: make the coqdoc markup small, valid XHTML5 and e-reader friendly
# --------------------------------------------------------------------------


def clean(main: lxml.html.HtmlElement) -> None:
    for toggle in main.xpath('.//div[@class="togglescript"]'):
        toggle.drop_tree()
    for anchor in main.xpath('.//a[@class="idref"]'):
        anchor.drop_tag()
    for span in main.xpath(
        './/span[starts-with(@class, "inlinecode")]//span[@class="id"]'
    ):
        span.drop_tag()
    for span in main.xpath('.//span[@class="id"]'):
        compact_identifier(span)
    for font in main.xpath(".//font"):
        font.set("class", "red" if font.get("color") else "qed")
    for center in main.xpath(".//center"):
        center.set("class", "center")
    name_citation_targets(main)
    for element in list(main.iter()):
        if isinstance(element.tag, str):
            sanitize(element)
    for anchor in main.xpath(".//a[@id][not(@href)]"):
        merge_anchor_into_heading(anchor)


def name_citation_targets(main: lxml.html.HtmlElement) -> None:
    """Bibliography entries are marked ``<a target=KEY>``; make that an id.

    The original pages link to ``Bib.html#KEY`` but never define the
    anchor, so citations there lead nowhere.  Here they work.
    """
    taken = set(main.xpath(".//@id"))
    for anchor in main.xpath(".//a[@target][not(@href)][not(@id)]"):
        key = anchor_id(anchor.get("target"))
        if key and key not in taken:
            anchor.set("id", key)
            taken.add(key)


def compact_identifier(span: lxml.html.HtmlElement) -> None:
    kind = (span.get("title") or "").split(",")[0].strip()
    compact = ID_CLASSES.get(kind)
    if compact is None:
        span.drop_tag()
        return
    span.attrib.clear()
    span.set("class", compact)


def sanitize(element: lxml.html.HtmlElement) -> None:
    tag = RENAMED_TAGS.get(element.tag, element.tag)
    if tag not in ALLOWED_TAGS:
        element.drop_tag()
        return
    if tag != element.tag:
        element.tag = tag
    allowed = GLOBAL_ATTRIBUTES | ALLOWED_ATTRIBUTES.get(tag, frozenset())
    for name in tuple(element.attrib):
        if name not in allowed:
            del element.attrib[name]
    if "proofscript" in classes(element):
        element.attrib.pop("id", None)


def merge_anchor_into_heading(anchor: lxml.html.HtmlElement) -> None:
    """``<a id=x></a><h2>`` becomes ``<h2 id=x>`` (a real link target)."""
    follower = anchor.getnext()
    is_empty = not len(anchor) and not (anchor.text or "").strip()
    is_adjacent = not (anchor.tail or "").strip()
    if (
        is_empty
        and is_adjacent
        and follower is not None
        and follower.tag in HEADING_TAGS
        and not follower.get("id")
    ):
        follower.set("id", anchor.get("id"))
        anchor.drop_tree()


# --------------------------------------------------------------------------
# Simplified inline markup
# --------------------------------------------------------------------------


def is_empty_anchor(node: Node) -> bool:
    return (
        not isinstance(node, str)
        and node.tag == "a"
        and not node.get("href")
        and not node.text_content().strip()
    )


def is_opaque(element: lxml.html.HtmlElement) -> bool:
    """Whether an inline element is shown to the translator as a black box."""
    if element.tag == "br" or element.tag in SIMPLE_TAGS:
        return False
    if element.tag == "img" or has_block_descendant(element):
        return True
    if any(name.startswith("inlinecode") for name in classes(element)):
        return True
    if element.tag == "a" and element.xpath('./span[@class="inlineref"]'):
        return True
    return WORD_RE.search(element.text_content()) is None


def serialize(element: lxml.html.HtmlElement) -> str:
    return etree.tostring(element, encoding="unicode", with_tail=False)


def is_opaque_node(node: Node) -> bool:
    return not isinstance(node, str) and is_opaque(node)


def is_blank(node: Any) -> bool:
    return isinstance(node, str) and not node.strip()


def group_opaque(nodes: list[Node]) -> list[Node | tuple[Node, ...]]:
    """Fuse neighbouring opaque elements and the blanks between them.

    coqdoc emits one span per token of inline code, so ``[n <= X]`` would
    otherwise reach the translator as three separate placeholders.
    """
    groups: list[Node | tuple[Node, ...]] = []
    for node in nodes:
        if not is_opaque_node(node):
            groups.append(node)
        elif groups and isinstance(groups[-1], tuple):
            groups[-1] = (*groups[-1], node)
        elif (
            len(groups) >= 2
            and is_blank(groups[-1])
            and isinstance(groups[-2], tuple)
        ):
            groups[-2:] = [(*groups[-2], groups[-1], node)]
        else:
            groups.append((node,))
    return groups


def simplify(nodes: list[Node], table: dict[str, Any]) -> str:
    """Render nodes in the translator-facing markup, filling ``table``."""
    return "".join(
        simplify_opaque(group, table)
        if isinstance(group, tuple)
        else simplify_node(group, table)
        for group in group_opaque(nodes)
    )


def simplify_opaque(group: tuple[Node, ...], table: dict[str, Any]) -> str:
    key = f"c{len(table) + 1}"
    table[key] = "".join(
        " " if isinstance(node, str) else serialize(node) for node in group
    )
    shown = collapse_spaces(
        "".join(
            " " if isinstance(node, str) else plain_text(node)
            for node in group
        )
    ).strip()
    return f"<{key}>{escape(shown, quote=False)}</{key}>"


def simplify_node(node: Node, table: dict[str, Any]) -> str:
    if isinstance(node, str):
        return escape(collapse_spaces(node), quote=False)
    if node.tag == "br":
        return "<br/>"
    if node.tag in SIMPLE_TAGS and not node.attrib:
        key = node.tag
    else:
        key = f"{'a' if node.tag == 'a' else 'g'}{len(table) + 1}"
        table[key] = [node.tag, dict(node.attrib)]
    return f"<{key}>{simplify(child_nodes(node), table)}</{key}>"


def visible_text(nodes: list[Node]) -> str:
    """Text a translator would have to translate (opaque code excluded)."""
    return " ".join(
        node
        if isinstance(node, str)
        else ""
        if is_opaque(node)
        else visible_text(child_nodes(node))
        for node in nodes
    )


def is_translatable(nodes: list[Node]) -> bool:
    return WORD_RE.search(visible_text(nodes)) is not None


# --------------------------------------------------------------------------
# Segmentation
# --------------------------------------------------------------------------


def marker(seg_id: int) -> lxml.html.HtmlElement:
    return make_element(MARKER_TAG, n=str(seg_id))


def trim_run(run: list[Node]) -> list[Node]:
    """Drop whitespace-only text at both ends of an inline run."""
    start, end = 0, len(run)
    while (
        start < end and isinstance(run[start], str) and not run[start].strip()
    ):
        start += 1
    while (
        end > start
        and isinstance(run[end - 1], str)
        and not run[end - 1].strip()
    ):
        end -= 1
    return run[start:end]


def split_runs(
    nodes: list[Node],
) -> Iterator[list[Node] | lxml.html.HtmlElement]:
    """Yield inline runs (lists) and block elements in document order."""
    run: list[Node] = []
    for node in nodes:
        if is_block(node):
            yield run
            run = []
            yield node
        else:
            run.append(node)
    yield run


def segment_inline(
    target: lxml.html.HtmlElement, kind: str, ex: Extraction
) -> None:
    """Replace the inline content of ``target`` by a marker if translatable."""
    nodes = trim_run(child_nodes(target))
    if not is_translatable(nodes):
        return
    detach_children(target)
    table: dict[str, Any] = {}
    src = simplify(nodes, table).strip()
    target.append(marker(ex.add(kind, src, table)))


def emit_run(
    container: lxml.html.HtmlElement,
    run: list[Node],
    wrap: bool,
    ex: Extraction,
) -> None:
    anchors = [node for node in run if is_empty_anchor(node)]
    body = trim_run([node for node in run if not is_empty_anchor(node)])
    for anchor in anchors:
        container.append(anchor)
    if not body:
        return
    target = make_element("p") if wrap else container
    if wrap:
        container.append(target)
    if is_translatable(body):
        table: dict[str, Any] = {}
        src = simplify(body, table).strip()
        append_node(target, marker(ex.add("p", src, table)))
    else:
        ex.stats["untranslated_run"] += 1
        for node in body:
            append_node(target, node)


def walk(container: lxml.html.HtmlElement, wrap: str, ex: Extraction) -> None:
    """Segment a container holding a mix of inline runs and blocks.

    ``wrap`` says when inline runs become ``<p>`` paragraphs: "always",
    "multi" (only when the container has several parts) or "never".
    """
    parts = [
        part
        for part in split_runs(detach_children(container))
        if not isinstance(part, list) or trim_run(part)
    ]
    parts = [
        part
        for part in parts
        if isinstance(part, list) or "paragraph" not in classes(part)
    ]
    wrap_runs = wrap == "always" or (wrap == "multi" and len(parts) > 1)
    for part in parts:
        if isinstance(part, list):
            emit_run(container, part, wrap_runs, ex)
        else:
            container.append(part)
            walk_block(part, ex)


def walk_block(block: lxml.html.HtmlElement, ex: Extraction) -> None:
    tag = block.tag
    if tag in HEADING_TAGS:
        segment_inline(block, tag, ex)
    elif tag == "pre":
        segment_pre(block, ex)
    elif tag == "table" and "infrule" in classes(block):
        ex.stats["infrule"] += 1
    elif tag in ("ul", "ol", "dl", "table", "tbody", "thead", "tr"):
        for child in block:
            walk_block(child, ex)
    elif tag in ("li", "dd", "blockquote", "div"):
        walk(block, "multi", ex)
    elif tag in ("td", "th", "dt", "p"):
        walk(block, "never", ex)


def segment_pre(pre: lxml.html.HtmlElement, ex: Extraction) -> None:
    text = plain_text(pre)
    if not WORD_RE.search(text):
        return
    detach_children(pre)
    pre.append(
        marker(ex.add("pre", escape(text.strip("\n"), quote=False), {}))
    )


def segment_comment(comment: lxml.html.HtmlElement, ex: Extraction) -> None:
    text = plain_text(comment).strip()
    if not WORD_RE.search(text) or RULE_NAME_COMMENT_RE.match(text):
        return
    if text not in ex.comment_ids:
        ex.comment_ids[text] = ex.add("comment", escape(text, quote=False), {})
    detach_children(comment)
    comment.append(marker(ex.comment_ids[text]))


def segment_title(title: lxml.html.HtmlElement, ex: Extraction) -> None:
    subtitles = title.xpath('./span[@class="subtitle"]')
    if subtitles:
        segment_inline(subtitles[0], "subtitle", ex)
    else:
        segment_inline(title, "title", ex)


def segment_code(code: lxml.html.HtmlElement, ex: Extraction) -> None:
    context = plain_text(code).strip("\n")
    if context.strip():
        ex.items.append(("code", context))
    for nested_doc in code.xpath('.//div[@class="doc"]'):
        walk(nested_doc, "always", ex)
    for comment in code.xpath('.//span[@class="comment"]'):
        segment_comment(comment, ex)


def segment_main(main: lxml.html.HtmlElement, ex: Extraction) -> None:
    for child in main:
        names = classes(child)
        if "libtitle" in names:
            segment_title(child, ex)
        elif "doc" in names:
            walk(child, "always", ex)
        elif "code" in names:
            segment_code(child, ex)
        else:
            ex.stats[f"unexpected:{child.tag}.{'.'.join(names)}"] += 1


# --------------------------------------------------------------------------
# Chunk files handed to the translator
# --------------------------------------------------------------------------


def truncate_context(text: str) -> str:
    if len(text) <= CONTEXT_CODE_CHARS:
        return text
    head = text[:CONTEXT_CODE_CHARS].rsplit("\n", 1)[0]
    return f"{head}\n… (생략: 코드 {len(text) - len(head)}자)"


def render_item(item: tuple[str, Any], segments: list[dict[str, Any]]) -> str:
    kind, value = item
    if kind == "code":
        body = escape(truncate_context(value), quote=False)
        return f"<code-context>\n{body}\n</code-context>"
    seg = segments[value - 1]
    return f'<seg id="{seg["id"]}" kind="{seg["kind"]}">{seg["src"]}</seg>'


def item_weight(
    item: tuple[str, Any], segments: list[dict[str, Any]]
) -> float:
    kind, value = item
    if kind == "code":
        return min(len(value), CONTEXT_CODE_CHARS) * CONTEXT_CODE_WEIGHT
    return len(segments[value - 1]["src"])


def is_heading_item(
    item: tuple[str, Any], segments: list[dict[str, Any]]
) -> bool:
    kind, value = item
    return kind == "seg" and segments[value - 1]["kind"] in ("h1", "h2")


def chunk_items(ex: Extraction) -> list[list[tuple[str, Any]]]:
    """Group items into chunks of a comfortable size for one translation."""
    chunks: list[list[tuple[str, Any]]] = [[]]
    size = 0.0
    for item in ex.items:
        weight = item_weight(item, ex.segments)
        is_full = size + weight > CHUNK_CHARS
        is_good_break = (
            size > CHUNK_CHARS * CHUNK_SOFT_RATIO
            and is_heading_item(item, ex.segments)
        )
        if chunks[-1] and (is_full or is_good_break):
            chunks.append([])
            size = 0.0
        chunks[-1].append(item)
        size += weight
    # A chunk with only context and nothing to translate is pointless.
    return [c for c in chunks if any(kind == "seg" for kind, _ in c)]


def write_chunks(
    ex: Extraction, work_dir: Path, volume: str, chapter: str
) -> int:
    src_dir = work_dir / "src"
    src_dir.mkdir(parents=True, exist_ok=True)
    for stale in src_dir.glob("*.xml"):
        stale.unlink()
    chunks = chunk_items(ex)
    for index, chunk in enumerate(chunks, start=1):
        body = "\n".join(render_item(item, ex.segments) for item in chunk)
        header = (
            f'<chunk chapter="{volume}/{chapter}" n="{index}" '
            f'of="{len(chunks)}">'
        )
        (src_dir / f"{index:03d}.xml").write_text(
            f"{header}\n{body}\n</chunk>\n", encoding="utf-8"
        )
    return len(chunks)


# --------------------------------------------------------------------------
# Entry point
# --------------------------------------------------------------------------


def ensure_heading_ids(main: lxml.html.HtmlElement) -> None:
    """Give every section heading an id so the table of contents can link."""
    taken = set(main.xpath(".//@id"))
    counter = 0
    for heading in main.xpath(".//h1|.//h2|.//h3"):
        if "section" in classes(heading) and not heading.get("id"):
            counter += 1
            while f"sec{counter}" in taken:
                counter += 1
            heading.set("id", f"sec{counter}")
            taken.add(f"sec{counter}")


def fill_empty_elements(main: lxml.html.HtmlElement) -> None:
    """Stop the XML serializer from self-closing non-void elements."""
    for element in main.iter():
        is_void = element.tag in ("br", "hr", "img", MARKER_TAG)
        if not is_void and element.text is None and not len(element):
            element.text = ""


def title_name(title: lxml.html.HtmlElement) -> str:
    return collapse_spaces(title.text or "").strip()


def repair_source(html: str) -> str:
    """Undo known coqdoc markup accidents in the raw page."""
    repaired = BROKEN_ARCHIVE_LINK_RE.sub(
        f'<a href="{ARCHIVE_URL}">{ARCHIVE_URL}</a>.', html
    )
    return BROKEN_LINK_RE.sub(r'<a href="\1">\2</a>\3', repaired)


def extract_chapter(volume: str, chapter: str) -> Counter:
    """Write skeleton.xml, segments.json and src/*.xml for one chapter."""
    source = ORIGINAL_DIR / volume / f"{chapter}.html"
    root = lxml.html.fromstring(repair_source(source.read_text("utf-8")))
    main = root.get_element_by_id("main")
    clean(main)
    title = main.xpath('./h1[@class="libtitle"]')[0]
    name = title_name(title)
    has_subtitle = bool(title.xpath('./span[@class="subtitle"]'))
    ex = Extraction()
    segment_main(main, ex)
    ensure_heading_ids(main)
    fill_empty_elements(main)
    work_dir = chapter_work_dir(volume, chapter)
    work_dir.mkdir(parents=True, exist_ok=True)
    (work_dir / "ko").mkdir(exist_ok=True)
    main.attrib.clear()
    main.tag = "main"
    (work_dir / "skeleton.xml").write_text(
        etree.tostring(main, encoding="unicode", with_tail=False),
        encoding="utf-8",
    )
    write_json(
        work_dir / "segments.json",
        {
            "volume": volume,
            "chapter": chapter,
            "title_name": name,
            "has_subtitle": has_subtitle,
            "images": sorted(set(main.xpath(".//img/@src"))),
            "segments": ex.segments,
        },
    )
    ex.stats["chunks"] = write_chunks(ex, work_dir, volume, chapter)
    ex.stats["src_chars"] = sum(
        len(seg["src"]) for seg in ex.segments if seg["auto"] is None
    )
    return ex.stats

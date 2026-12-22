"""Validate a chapter's translated segments and build its standalone EPUB."""

import posixpath
import re
from collections import Counter
from dataclasses import dataclass
from html import escape, unescape
from pathlib import Path
from typing import Any

from lxml import etree

from .common import (
    ASSETS_DIR,
    CSS_HREF,
    HANGUL_RE,
    MEDIA_DIR,
    NBSP,
    ORIGINAL_DIR,
    RIGHTS,
    SERIES_TITLE_KO,
    TEXT_DIR,
    TRANSLATOR,
    WORD_RE,
    anchor_id,
    chapter_epub_path,
    chapter_work_dir,
    collapse_spaces,
    read_json,
    site_chapter_url,
)
from .epub import BookMeta, Item, NavPoint, write_epub, xhtml_page
from .extract import MARKER_TAG
from .volume import load_volume_info

# A chapter is cut into several XHTML files at top-level section headings
# once a file grows past this size; small e-readers choke on huge files.
PART_SPLIT_BYTES = 150_000
MIN_WORDS_FOR_HANGUL_CHECK = 4
PROSE_KINDS = frozenset(
    {"p", "title", "subtitle", "h1", "h2", "h3", "h4", "h5", "h6"}
)

TIGHT_BRACE_STYLE = "letter-spacing:-.4em;"
# Multi-line inline code is the original's displayed code; it is set as a
# block so that reader-imposed justification cannot stretch it.
CODE_BLOCK_CLASS = "block"
SIMPLE_KEYS = frozenset({"i", "b", "em", "strong", "sub", "sup", "code"})

SEG_RE = re.compile(r'<seg\s+id="(\d+)"[^>]*>(.*?)</seg>', re.DOTALL)
OPAQUE_RE = re.compile(r"<(c\d+)>.*?</\1>", re.DOTALL)
OPAQUE_TOKEN_RE = re.compile(r"\x00(c\d+)\x00")
TAG_RE = re.compile(
    r"<(/?)(a\d+|g\d+|i|b|em|strong|sub|sup|code)>|<br\s*/?>|\x00(c\d+)\x00"
)
STRAY_TAG_RE = re.compile(r"</?[A-Za-z][^<>]*>")
PLACEHOLDER_RE = re.compile(r"</?[acg]\d+>")
ANY_TAG_RE = re.compile(r"<[^<>]*>")
MULTI_SPACE_RE = re.compile(r" {2,}")
LOCAL_PAGE_RE = re.compile(r"^([A-Za-z0-9_]+)\.html(?:#(.*))?$")
SCHEME_RE = re.compile(r"^[a-z][a-z0-9+.-]*:", re.IGNORECASE)


class TranslationError(Exception):
    """The translated segment files cannot be turned into a book yet."""


@dataclass(frozen=True)
class Rendered:
    xhtml: str
    errors: tuple[str, ...] = ()
    warnings: tuple[str, ...] = ()


# --------------------------------------------------------------------------
# Reading and validating translated segments
# --------------------------------------------------------------------------


def read_translations(ko_dir: Path) -> tuple[dict[int, str], tuple[str, ...]]:
    """All ``<seg>`` bodies found in ko/*.xml, plus duplicate-id errors."""
    found: dict[int, str] = {}
    errors: list[str] = []
    for path in sorted(ko_dir.glob("*.xml")):
        for seg_id, body in SEG_RE.findall(path.read_text(encoding="utf-8")):
            if int(seg_id) in found:
                errors.append(f"seg {seg_id}: {path.name} 에 중복 정의됨")
            found[int(seg_id)] = body.strip()
    return found, tuple(errors)


def xml_escape(text: str) -> str:
    return escape(unescape(text), quote=False)


def open_tag(key: str, table: dict[str, Any]) -> str:
    if key not in table:
        return f"<{key}>"
    tag, attributes = table[key]
    rendered = "".join(
        f' {name}="{escape(value, quote=True)}"'
        for name, value in attributes.items()
    )
    return f"<{tag}{rendered}>"


def close_tag(key: str, table: dict[str, Any]) -> str:
    return f"</{table[key][0] if key in table else key}>"


def render_inline(seg: dict[str, Any], text: str) -> Rendered:
    """Turn translator markup back into XHTML, checking every placeholder."""
    table = seg["table"]
    errors: list[str] = []
    flat = OPAQUE_RE.sub(lambda m: f"\x00{m.group(1)}\x00", text)
    out: list[str] = []
    stack: list[str] = []
    seen: Counter = Counter()
    position = 0
    for match in TAG_RE.finditer(flat):
        literal = flat[position : match.start()]
        position = match.end()
        errors.extend(
            f"알 수 없는 태그 {tag!r} (글자 그대로 쓰려면 &lt; 로 적으세요)"
            for tag in STRAY_TAG_RE.findall(literal)
        )
        out.append(xml_escape(literal))
        closing, key, opaque = match.groups()
        if opaque:
            seen[opaque] += 1
            out.append(table.get(opaque, ""))
        elif key is None:
            out.append("<br/>")
        elif not closing:
            seen[key] += key not in SIMPLE_KEYS
            stack.append(key)
            out.append(open_tag(key, table))
        elif stack and stack[-1] == key:
            stack.pop()
            out.append(close_tag(key, table))
        else:
            errors.append(f"짝이 맞지 않는 닫는 태그 </{key}>")
    tail = flat[position:]
    errors.extend(f"알 수 없는 태그 {t!r}" for t in STRAY_TAG_RE.findall(tail))
    out.append(xml_escape(tail))
    errors.extend(f"닫히지 않은 태그 <{key}>" for key in stack)
    seen.pop("", None)
    required = set(table)
    used = {key for key, count in seen.items() if count}
    errors.extend(
        f"자리표시자 <{key}> 가 빠졌습니다" for key in sorted(required - used)
    )
    errors.extend(
        f"원문에 없는 자리표시자 <{key}>" for key in sorted(used - required)
    )
    errors.extend(
        f"<{key}> 는 한 번만 쓸 수 있습니다"
        for key, count in seen.items()
        if count > 1 and not key.startswith("c")
    )
    return Rendered("".join(out), tuple(errors))


def render_comment(text: str) -> Rendered:
    body = unescape(text).strip()
    errors = (
        ()
        if body.startswith("(*") and body.endswith("*)")
        else ("주석은 (* 로 시작해 *) 로 끝나야 합니다",)
    )
    lines = (
        MULTI_SPACE_RE.sub(
            lambda m: NBSP * len(m.group()),
            NBSP * (len(line) - len(line.lstrip(" "))) + line.lstrip(" "),
        )
        for line in body.split("\n")
    )
    return Rendered(
        "<br/>\n".join(escape(line, quote=False) for line in lines), errors
    )


def render_pre(text: str) -> Rendered:
    return Rendered(xml_escape(text))


def source_words(seg: dict[str, Any]) -> int:
    visible = ANY_TAG_RE.sub(" ", OPAQUE_RE.sub(" ", seg["src"]))
    return len(WORD_RE.findall(visible))


def render_segment(seg: dict[str, Any], text: str) -> Rendered:
    kind = seg["kind"]
    if not text:
        return Rendered("", ("번역이 비어 있습니다",))
    if kind == "comment":
        return render_comment(text)
    if kind == "pre":
        return render_pre(text)
    rendered = render_inline(seg, text)
    looks_untranslated = (
        kind in PROSE_KINDS
        and not HANGUL_RE.search(text)
        and source_words(seg) >= MIN_WORDS_FOR_HANGUL_CHECK
    )
    warnings = (
        ("한글이 전혀 없습니다 (번역 누락?)",) if looks_untranslated else ()
    )
    return Rendered(rendered.xhtml, rendered.errors, warnings)


def render_all(
    segments: list[dict[str, Any]], translations: dict[int, str]
) -> tuple[dict[int, str], tuple[str, ...], tuple[str, ...]]:
    """Rendered XHTML per segment id, with collected errors and warnings."""
    rendered: dict[int, str] = {}
    errors: list[str] = []
    warnings: list[str] = []
    known = {seg["id"] for seg in segments}
    errors.extend(
        f"seg {seg_id}: 원문에 없는 id 입니다"
        for seg_id in sorted(set(translations) - known)
    )
    for seg in segments:
        seg_id = seg["id"]
        if seg["auto"] is not None and seg_id not in translations:
            text = seg["auto"]
        elif seg_id in translations:
            text = translations[seg_id]
        else:
            errors.append(f"seg {seg_id}: 번역이 없습니다")
            continue
        result = render_segment(seg, text)
        rendered[seg_id] = result.xhtml
        errors.extend(f"seg {seg_id}: {message}" for message in result.errors)
        warnings.extend(
            f"seg {seg_id}: {message}" for message in result.warnings
        )
    return rendered, tuple(errors), tuple(warnings)


# --------------------------------------------------------------------------
# Putting translations back into the skeleton
# --------------------------------------------------------------------------


def append_text(
    parent: etree._Element, before: etree._Element | None, text: str
) -> None:
    """Add text after ``before`` (or at the start of ``parent``)."""
    if not text:
        return
    if before is None:
        parent.text = (parent.text or "") + text
    else:
        before.tail = (before.tail or "") + text


def replace_marker(mark: etree._Element, xhtml: str) -> str | None:
    """Swap a marker for parsed XHTML; return an error message on bad XML."""
    try:
        fragment = etree.fromstring(f"<x>{xhtml}</x>")
    except etree.XMLSyntaxError as error:
        return f"seg {mark.get('n')}: XML 오류 — {error}"
    parent = mark.getparent()
    index = parent.index(mark)
    previous = mark.getprevious()
    tail = mark.tail or ""
    parent.remove(mark)
    append_text(parent, previous, fragment.text or "")
    children = list(fragment)
    for offset, child in enumerate(children):
        parent.insert(index + offset, child)
    append_text(parent, children[-1] if children else previous, tail)
    return None


def fill_skeleton(
    skeleton: etree._Element, rendered: dict[int, str]
) -> tuple[str, ...]:
    errors = (
        replace_marker(mark, rendered.get(int(mark.get("n")), ""))
        for mark in list(skeleton.iter(MARKER_TAG))
    )
    return tuple(error for error in errors if error)


# --------------------------------------------------------------------------
# Typesetting fixes for e-readers
# --------------------------------------------------------------------------


def is_inline_code(element: etree._Element) -> bool:
    return (element.get("class") or "").startswith("inlinecode")


def untighten_braces(main: etree._Element) -> None:
    """Drop coqdoc's negative letter spacing on doubled braces.

    coqdoc draws ``{{`` and ``}}`` with the first brace pulled 0.4em into
    the second, which makes them overlap in every monospace font.  The
    milder 0.2em used to join arrows such as ``-->`` is left alone.
    """
    for span in main.iter("span"):
        style = (span.get("style") or "").replace(" ", "")
        if style == TIGHT_BRACE_STYLE:
            del span.attrib["style"]


def tidy_code_lines(code: etree._Element) -> None:
    """Let <br/> alone break lines inside inline code.

    The stylesheet preserves spaces in inline code (for alignment), so the
    source line breaks coqdoc leaves after each <br/> must go, and the
    remaining ones are only source wrapping.
    """
    code.text = (code.text or "").replace("\n", " ") or None
    for element in code.iterdescendants():
        if element.text:
            element.text = element.text.replace("\n", " ")
        if element.tail:
            tail = element.tail
            if element.tag == "br":
                tail = tail.removeprefix("\n")
            element.tail = tail.replace("\n", " ") or None


def polish(main: etree._Element) -> None:
    """Typesetting fixes applied once the translation is filled in."""
    untighten_braces(main)
    for code in main.iter("span"):
        if not is_inline_code(code):
            continue
        tidy_code_lines(code)
        if code.find(".//br") is not None:
            code.set("class", f"{code.get('class')} {CODE_BLOCK_CLASS}")


# --------------------------------------------------------------------------
# Parts, links, navigation
# --------------------------------------------------------------------------


def starts_section(block: etree._Element) -> bool:
    return (
        block.get("class") == "doc"
        and len(block) > 0
        and block[0].tag == "h1"
        and not (block.text or "").strip()
    )


def split_parts(
    main: etree._Element,
) -> tuple[tuple[etree._Element, ...], ...]:
    """Group the chapter's top-level blocks into XHTML-file-sized parts.

    Cuts happen only where a top-level section starts, and the parts are
    balanced so that no tiny tail file is left over.
    """
    sizes = tuple(len(etree.tostring(block)) for block in main)
    count = max(1, round(sum(sizes) / PART_SPLIT_BYTES))
    target = sum(sizes) / count
    parts: list[list[etree._Element]] = [[]]
    size = 0
    for block, block_size in zip(main, sizes, strict=True):
        if size >= target and len(parts) < count and starts_section(block):
            parts.append([])
            size = 0
        parts[-1].append(block)
        size += block_size
    return tuple(tuple(part) for part in parts)


def part_href(volume: str, chapter: str, index: int) -> str:
    suffix = "" if index == 0 else f"-{index + 1}"
    return f"{TEXT_DIR}/{volume}/{chapter}{suffix}.xhtml"


def relative_href(target: str, origin: str) -> str:
    return posixpath.relpath(target, posixpath.dirname(origin))


def resolve_href(
    href: str, volume: str, chapter: str, origin: str, anchors: dict[str, str]
) -> str:
    """Rewrite a link of the original page for use inside this EPUB.

    Links that stay inside the chapter become relative; everything else,
    including fragments this EPUB does not define, points at the original
    site (the merge step turns those back into internal links).
    """
    if SCHEME_RE.match(href):
        return href
    local = LOCAL_PAGE_RE.match(href)
    page, _, raw_fragment = href.partition("#")
    fragment = anchor_id(raw_fragment)
    is_same_chapter = not page or (local and local.group(1) == chapter)
    if is_same_chapter and not fragment:
        return relative_href(part_href(volume, chapter, 0), origin)
    if is_same_chapter and fragment in anchors:
        target = anchors[fragment]
        prefix = "" if target == origin else relative_href(target, origin)
        return f"{prefix}#{fragment}"
    return site_chapter_url(volume, page or f"{chapter}.html", fragment)


def text_of(element: etree._Element) -> str:
    return (
        collapse_spaces("".join(element.itertext())).replace(NBSP, " ").strip()
    )


def chapter_title(main: etree._Element) -> str:
    title = main.find('h1[@class="libtitle"]')
    subtitle = title.find('span[@class="subtitle"]')
    if subtitle is None:
        return text_of(title)
    return f"{collapse_spaces(title.text or '').strip()}: {text_of(subtitle)}"


def section_nav(
    parts: tuple[tuple[etree._Element, ...], ...], hrefs: tuple[str, ...]
) -> tuple[NavPoint, ...]:
    return tuple(
        NavPoint(text_of(heading), f"{href}#{heading.get('id')}")
        for part, href in zip(parts, hrefs, strict=True)
        for block in part
        for heading in block.iter("h1")
        if heading.get("class") == "section" and heading.get("id")
    )


# --------------------------------------------------------------------------
# Entry point
# --------------------------------------------------------------------------


def media_items(volume: str, images: list[str]) -> tuple[Item, ...]:
    return tuple(
        Item(
            f"{MEDIA_DIR}/{volume}/{posixpath.basename(src)}",
            (ORIGINAL_DIR / volume / src).read_bytes(),
        )
        for src in images
    )


def build_chapter(volume: str, chapter: str) -> tuple[Path, tuple[str, ...]]:
    """Build build/chapters/<volume>/<chapter>.epub; return path and warnings.

    Raises TranslationError listing every problem when the translation is
    incomplete or malformed.
    """
    work_dir = chapter_work_dir(volume, chapter)
    data = read_json(work_dir / "segments.json")
    translations, duplicate_errors = read_translations(work_dir / "ko")
    rendered, errors, warnings = render_all(data["segments"], translations)
    main = etree.fromstring((work_dir / "skeleton.xml").read_bytes())
    xml_errors = fill_skeleton(main, rendered) if not errors else ()
    problems = duplicate_errors + errors + xml_errors
    if problems:
        raise TranslationError("\n".join(problems))

    polish(main)
    parts = split_parts(main)
    hrefs = tuple(part_href(volume, chapter, i) for i in range(len(parts)))
    anchors = {
        element.get("id"): href
        for part, href in zip(parts, hrefs, strict=True)
        for block in part
        for element in block.iter()
        if element.get("id")
    }
    for part, href in zip(parts, hrefs, strict=True):
        for block in part:
            for link in block.iter("a"):
                if link.get("href") is not None:
                    link.set(
                        "href",
                        resolve_href(
                            link.get("href"), volume, chapter, href, anchors
                        ),
                    )
            for image in block.iter("img"):
                name = posixpath.basename(image.get("src"))
                media = f"{MEDIA_DIR}/{volume}/{name}"
                image.set("src", relative_href(media, href))

    title = chapter_title(main)
    info = load_volume_info(volume)
    pages = tuple(
        Item(
            href,
            xhtml_page(
                title,
                '<section class="chapter">\n'
                + "".join(etree.tostring(b, encoding="unicode") for b in part)
                + "</section>",
                relative_href(CSS_HREF, href),
                f"sf {volume}",
            ),
            in_spine=True,
        )
        for part, href in zip(parts, hrefs, strict=True)
    )
    css = Item(CSS_HREF, (ASSETS_DIR / "sf.css").read_bytes())
    meta = BookMeta(
        name=f"chapter/{volume}/{chapter}",
        title=title,
        creators=info.authors,
        contributors=(TRANSLATOR,),
        description=(
            f"{SERIES_TITLE_KO} {info.volume.number}권 "
            f"《{info.volume.title_ko}》 중 {chapter} 장의 한국어 번역"
        ),
        source=site_chapter_url(volume, f"{chapter}.html"),
        rights=RIGHTS,
    )
    nav = (NavPoint(title, hrefs[0], section_nav(parts, hrefs)),)
    out_path = chapter_epub_path(volume, chapter)
    write_epub(
        out_path,
        meta,
        (*pages, css, *media_items(volume, data["images"])),
        nav,
    )
    return out_path, warnings

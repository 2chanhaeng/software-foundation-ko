"""Structural self-check of an EPUB (a light stand-in for epubcheck)."""

import posixpath
import zipfile
from collections import Counter
from collections.abc import Iterator
from pathlib import Path
from urllib.parse import unquote

from lxml import etree

from .common import XHTML_NS
from .epub import CONTAINER_NS, MIMETYPE, OPF_NS, XHTML_TYPE

DRM_FILES = frozenset({"META-INF/encryption.xml", "META-INF/rights.xml"})
ALLOWED_ELEMENTS = frozenset(
    {
        "html",
        "head",
        "meta",
        "title",
        "link",
        "body",
        "section",
        "nav",
        "div",
        "p",
        "span",
        "a",
        "br",
        "hr",
        "img",
        "h1",
        "h2",
        "h3",
        "h4",
        "h5",
        "h6",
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
        "i",
        "b",
        "em",
        "strong",
        "sub",
        "sup",
        "code",
        "small",
    }
)
ALLOWED_ATTRIBUTES = frozenset(
    {
        "class",
        "id",
        "href",
        "src",
        "alt",
        "width",
        "height",
        "colspan",
        "rowspan",
        "style",
        "lang",
        "rel",
        "type",
        "charset",
    }
)
# What the hand-drawn images in images/ may use once inlined.
SVG_ELEMENTS = frozenset(
    {
        "svg",
        "title",
        "desc",
        "defs",
        "g",
        "rect",
        "circle",
        "ellipse",
        "line",
        "polyline",
        "polygon",
        "path",
        "text",
        "tspan",
        "marker",
        "linearGradient",
        "radialGradient",
        "stop",
        "clipPath",
        "image",
    }
)
# A style sheet or a style attribute inside inline SVG would leak into, or
# be overridden by, the page; event handlers are scripts.
SVG_FORBIDDEN_ATTRIBUTES = frozenset({"style", "class"})
SVG_NS = "http://www.w3.org/2000/svg"
XLINK_NS = "http://www.w3.org/1999/xlink"
SVG_PROPERTY = "svg"
EXTERNAL_PREFIXES = ("http://", "https://", "mailto:")
MAX_REPORTED = 20


def xhtml_problems(href: str, root: etree._Element) -> Iterator[str]:
    """Elements, attributes and ids our XHTML is not supposed to contain."""
    for element in root.iter():
        if not isinstance(element.tag, str):
            continue
        qname = etree.QName(element)
        if qname.namespace == SVG_NS:
            yield from svg_element_problems(href, element)
            continue
        if (
            qname.namespace != XHTML_NS
            or qname.localname not in ALLOWED_ELEMENTS
        ):
            yield f"{href}: 허용되지 않은 요소 <{qname.localname}>"
        for name in element.attrib:
            is_namespaced = name.startswith("{")
            if not is_namespaced and name not in ALLOWED_ATTRIBUTES:
                yield f"{href}: 허용되지 않은 속성 {name}"
    ids = Counter(root.xpath("//@id"))
    for value, count in ids.items():
        if count > 1:
            yield f"{href}: 중복 id {value!r} ({count}회)"
        if not value or any(ch.isspace() for ch in value):
            yield f"{href}: 잘못된 id {value!r}"


def svg_element_problems(href: str, element: etree._Element) -> Iterator[str]:
    name = etree.QName(element).localname
    if name not in SVG_ELEMENTS:
        yield f"{href}: SVG 에 허용되지 않은 요소 <{name}>"
    is_root = etree.QName(element.getparent()).namespace != SVG_NS
    for attribute in element.attrib:
        forbidden = attribute in SVG_FORBIDDEN_ATTRIBUTES and not (
            is_root and attribute == "class"
        )
        if forbidden or attribute.startswith("on"):
            yield f"{href}: SVG 에 허용되지 않은 속성 {attribute} (<{name}>)"


def has_svg(root: etree._Element) -> bool:
    return bool(root.xpath("//s:svg", namespaces={"s": SVG_NS}))


def link_targets(root: etree._Element) -> Iterator[str]:
    yield from root.xpath("//@href")
    yield from root.xpath("//@src")
    yield from root.xpath("//@x:href", namespaces={"x": XLINK_NS})


def link_problems(
    href: str, root: etree._Element, ids: dict[str, set[str]]
) -> Iterator[str]:
    """Internal links that point at a missing file or fragment."""
    for target in link_targets(root):
        if target.startswith(EXTERNAL_PREFIXES):
            continue
        path, _, fragment = target.partition("#")
        resolved = (
            posixpath.normpath(
                posixpath.join(posixpath.dirname(href), unquote(path))
            )
            if path
            else href
        )
        if resolved not in ids:
            yield f"{href}: 없는 파일로의 링크 {target!r}"
        elif fragment and unquote(fragment) not in ids[resolved]:
            yield f"{href}: 없는 위치로의 링크 {target!r}"


def check_epub(path: Path) -> tuple[str, ...]:
    """Every structural problem found in one EPUB file."""
    problems: list[str] = []
    with zipfile.ZipFile(path) as archive:
        names = archive.namelist()
        first = archive.infolist()[0]
        if (
            first.filename != "mimetype"
            or first.compress_type != zipfile.ZIP_STORED
        ):
            problems.append("mimetype 이 첫 항목(무압축)이 아닙니다")
        elif archive.read("mimetype").decode() != MIMETYPE:
            problems.append("mimetype 내용이 잘못되었습니다")
        problems.extend(f"DRM 관련 파일 {n}" for n in names if n in DRM_FILES)
        container = etree.fromstring(archive.read("META-INF/container.xml"))
        opf_path = container.find(f".//{{{CONTAINER_NS}}}rootfile").get(
            "full-path"
        )
        base = posixpath.dirname(opf_path)
        package = etree.fromstring(archive.read(opf_path))
        manifest = {
            item.get("href"): item.get("media-type")
            for item in package.iter(f"{{{OPF_NS}}}item")
        }
        properties = {
            item.get("href"): (item.get("properties") or "").split()
            for item in package.iter(f"{{{OPF_NS}}}item")
        }
        item_ids = {
            item.get("id") for item in package.iter(f"{{{OPF_NS}}}item")
        }
        problems.extend(
            f"spine 이 없는 항목 {ref.get('idref')} 을 가리킵니다"
            for ref in package.iter(f"{{{OPF_NS}}}itemref")
            if ref.get("idref") not in item_ids
        )
        packed = {
            posixpath.relpath(name, base)
            for name in names
            if name.startswith(f"{base}/") and name != opf_path
        }
        problems.extend(
            f"manifest 에만 있음: {h}" for h in sorted(set(manifest) - packed)
        )
        problems.extend(
            f"manifest 에 없음: {h}" for h in sorted(packed - set(manifest))
        )
        roots: dict[str, etree._Element] = {}
        for href, media_type in manifest.items():
            if media_type != XHTML_TYPE or href not in packed:
                continue
            try:
                roots[href] = etree.fromstring(archive.read(f"{base}/{href}"))
            except etree.XMLSyntaxError as error:
                problems.append(f"{href}: XML 오류 — {error}")
    ids = {href: set() for href in manifest}
    ids.update(
        {href: set(root.xpath("//@id")) for href, root in roots.items()}
    )
    for href, root in roots.items():
        problems.extend(xhtml_problems(href, root))
        problems.extend(link_problems(href, root, ids))
        if has_svg(root) != (SVG_PROPERTY in properties[href]):
            problems.append(
                f"{href}: 인라인 SVG 유무와 manifest 의 svg 속성이 다릅니다"
            )
    return tuple(problems)

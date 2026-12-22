"""Minimal, dependency-free EPUB 3 reader/writer (no DRM, no encryption)."""

import posixpath
import uuid
import zipfile
from collections.abc import Iterable, Sequence
from dataclasses import dataclass
from datetime import UTC, datetime
from html import escape
from pathlib import Path
from xml.etree import ElementTree

from .common import CSS_HREF, EPUB_NS, LANGUAGE, XHTML_NS

CONTENT_DIR = "EPUB"
OPF_NAME = "package.opf"
NAV_HREF = "nav.xhtml"
NCX_HREF = "toc.ncx"
MIMETYPE = "application/epub+zip"
XHTML_TYPE = "application/xhtml+xml"
NCX_TYPE = "application/x-dtbncx+xml"
ZIP_DATE = (2026, 1, 1, 0, 0, 0)
UUID_NAMESPACE = uuid.UUID("6f3a2c0e-5b1d-4e7a-9c58-0d7c3a1b9e42")
OPF_NS = "http://www.idpf.org/2007/opf"
DC_NS = "http://purl.org/dc/elements/1.1/"
CONTAINER_NS = "urn:oasis:names:tc:opendocument:xmlns:container"
MEDIA_TYPES = {
    ".xhtml": XHTML_TYPE,
    ".css": "text/css",
    ".jpg": "image/jpeg",
    ".jpeg": "image/jpeg",
    ".png": "image/png",
    ".gif": "image/gif",
    ".svg": "image/svg+xml",
    ".ncx": NCX_TYPE,
}
CONTAINER_XML = f"""<?xml version="1.0" encoding="UTF-8"?>
<container version="1.0" xmlns="{CONTAINER_NS}">
  <rootfiles>
    <rootfile full-path="{CONTENT_DIR}/{OPF_NAME}" \
media-type="application/oebps-package+xml"/>
  </rootfiles>
</container>
"""


@dataclass(frozen=True)
class Item:
    """One file of the publication, addressed relative to the OPF."""

    href: str
    data: bytes
    in_spine: bool = False
    properties: str = ""

    @property
    def media_type(self) -> str:
        return MEDIA_TYPES[posixpath.splitext(self.href)[1].lower()]


@dataclass(frozen=True)
class NavPoint:
    label: str
    href: str
    children: tuple["NavPoint", ...] = ()


@dataclass(frozen=True)
class BookMeta:
    name: str
    title: str
    creators: tuple[str, ...]
    contributors: tuple[str, ...] = ()
    description: str = ""
    source: str = ""
    rights: str = ""
    cover_href: str = ""


@dataclass(frozen=True)
class Book:
    """What we need back out of an EPUB written by this module."""

    title: str
    items: tuple[Item, ...]

    @property
    def spine(self) -> tuple[Item, ...]:
        return tuple(item for item in self.items if item.in_spine)

    @property
    def resources(self) -> tuple[Item, ...]:
        return tuple(item for item in self.items if not item.in_spine)


def xml_text(text: str) -> str:
    return escape(text, quote=True)


def xhtml_page(
    title: str, body: str, css_href: str, body_class: str = ""
) -> bytes:
    """Wrap a body fragment in a complete XHTML5 document."""
    class_attr = f' class="{body_class}"' if body_class else ""
    return (
        '<?xml version="1.0" encoding="utf-8"?>\n<!DOCTYPE html>\n'
        f'<html xmlns="{XHTML_NS}" xmlns:epub="{EPUB_NS}" '
        f'lang="{LANGUAGE}" xml:lang="{LANGUAGE}">\n<head>\n'
        f'<meta charset="utf-8"/>\n<title>{xml_text(title)}</title>\n'
        f'<link rel="stylesheet" type="text/css" href="{css_href}"/>\n'
        f"</head>\n<body{class_attr}>\n{body}\n</body>\n</html>\n"
    ).encode()


def _nav_list(points: Sequence[NavPoint]) -> str:
    if not points:
        return ""
    rows = "".join(
        f'<li><a href="{xml_text(p.href)}">{xml_text(p.label)}</a>'
        f"{_nav_list(p.children)}</li>\n"
        for p in points
    )
    return f"<ol>\n{rows}</ol>\n"


def nav_document(
    title: str, points: Sequence[NavPoint], css_href: str
) -> bytes:
    body = (
        '<nav epub:type="toc" id="toc">\n<h1>목차</h1>\n'
        f"{_nav_list(points)}</nav>"
    )
    return xhtml_page(title, body, css_href, "nav")


def _ncx_points(points: Sequence[NavPoint], counter: list[int]) -> str:
    rows = []
    for point in points:
        counter[0] += 1
        rows.append(
            f'<navPoint id="n{counter[0]}" playOrder="{counter[0]}">'
            f"<navLabel><text>{xml_text(point.label)}</text></navLabel>"
            f'<content src="{xml_text(point.href)}"/>'
            f"{_ncx_points(point.children, counter)}</navPoint>\n"
        )
    return "".join(rows)


def ncx_document(
    identifier: str, title: str, points: Sequence[NavPoint]
) -> bytes:
    return (
        '<?xml version="1.0" encoding="utf-8"?>\n'
        '<ncx xmlns="http://www.daisy.org/z3986/2005/ncx/" version="2005-1">\n'
        f'<head><meta name="dtb:uid" content="{xml_text(identifier)}"/>'
        "</head>\n"
        f"<docTitle><text>{xml_text(title)}</text></docTitle>\n"
        f"<navMap>\n{_ncx_points(points, [0])}</navMap>\n</ncx>\n"
    ).encode()


def _opf(
    meta: BookMeta, identifier: str, items: Sequence[Item], modified: str
) -> bytes:
    ids = {item.href: f"i{index:04d}" for index, item in enumerate(items, 1)}
    people = "".join(
        f"<dc:creator>{xml_text(name)}</dc:creator>\n"
        for name in meta.creators
    ) + "".join(
        f"<dc:contributor>{xml_text(name)}</dc:contributor>\n"
        for name in meta.contributors
    )
    optional = "".join(
        f"<dc:{tag}>{xml_text(value)}</dc:{tag}>\n"
        for tag, value in (
            ("description", meta.description),
            ("source", meta.source),
            ("rights", meta.rights),
        )
        if value
    )
    cover_meta = (
        f'<meta name="cover" content="{ids[meta.cover_href]}"/>\n'
        if meta.cover_href
        else ""
    )
    manifest = "".join(
        f'<item id="{ids[item.href]}" href="{xml_text(item.href)}" '
        f'media-type="{item.media_type}"'
        + (f' properties="{item.properties}"' if item.properties else "")
        + "/>\n"
        for item in items
    )
    spine = "".join(
        f'<itemref idref="{ids[item.href]}"/>\n'
        for item in items
        if item.in_spine
    )
    return (
        '<?xml version="1.0" encoding="utf-8"?>\n'
        f'<package xmlns="{OPF_NS}" version="3.0" '
        f'unique-identifier="pub-id" xml:lang="{LANGUAGE}">\n'
        f'<metadata xmlns:dc="{DC_NS}">\n'
        f'<dc:identifier id="pub-id">{identifier}</dc:identifier>\n'
        f"<dc:title>{xml_text(meta.title)}</dc:title>\n"
        f"<dc:language>{LANGUAGE}</dc:language>\n"
        f"{people}{optional}"
        f'<meta property="dcterms:modified">{modified}</meta>\n'
        f"{cover_meta}</metadata>\n"
        f"<manifest>\n{manifest}</manifest>\n"
        f'<spine toc="{ids[NCX_HREF]}">\n{spine}</spine>\n</package>\n'
    ).encode()


def _zip_info(name: str, compression: int) -> zipfile.ZipInfo:
    info = zipfile.ZipInfo(name, date_time=ZIP_DATE)
    info.compress_type = compression
    info.external_attr = 0o644 << 16
    return info


def write_epub(
    path: Path,
    meta: BookMeta,
    items: Iterable[Item],
    nav: Sequence[NavPoint],
    nav_in_spine_after: str | None = None,
) -> None:
    """Write an EPUB 3 file.

    The navigation document is generated from ``nav``.  It is put in the
    reading order right after the item whose href is ``nav_in_spine_after``
    or kept out of the reading order when that is None.
    """
    identifier = f"urn:uuid:{uuid.uuid5(UUID_NAMESPACE, meta.name)}"
    modified = datetime.now(UTC).strftime("%Y-%m-%dT%H:%M:%SZ")
    nav_item = Item(
        NAV_HREF,
        nav_document(meta.title, nav, CSS_HREF),
        in_spine=nav_in_spine_after is not None,
        properties="nav",
    )
    ncx_item = Item(NCX_HREF, ncx_document(identifier, meta.title, nav))
    ordered: list[Item] = []
    for item in items:
        is_cover = item.href == meta.cover_href
        ordered.append(
            Item(item.href, item.data, item.in_spine, "cover-image")
            if is_cover
            else item
        )
        if item.href == nav_in_spine_after:
            ordered.append(nav_item)
    if nav_in_spine_after is None:
        ordered.append(nav_item)
    ordered.append(ncx_item)
    hrefs = [item.href for item in ordered]
    duplicates = {href for href in hrefs if hrefs.count(href) > 1}
    if duplicates:
        raise ValueError(f"duplicate hrefs in EPUB: {sorted(duplicates)}")
    path.parent.mkdir(parents=True, exist_ok=True)
    with zipfile.ZipFile(path, "w") as archive:
        archive.writestr(_zip_info("mimetype", zipfile.ZIP_STORED), MIMETYPE)
        deflated = zipfile.ZIP_DEFLATED
        archive.writestr(
            _zip_info("META-INF/container.xml", deflated), CONTAINER_XML
        )
        archive.writestr(
            _zip_info(f"{CONTENT_DIR}/{OPF_NAME}", deflated),
            _opf(meta, identifier, ordered, modified),
        )
        for item in ordered:
            archive.writestr(
                _zip_info(f"{CONTENT_DIR}/{item.href}", deflated), item.data
            )


def read_epub(path: Path) -> Book:
    """Read back an EPUB produced by ``write_epub`` (nav and NCX excluded)."""
    with zipfile.ZipFile(path) as archive:
        container = ElementTree.fromstring(
            archive.read("META-INF/container.xml")
        )
        opf_path = container.find(f".//{{{CONTAINER_NS}}}rootfile").get(
            "full-path"
        )
        base = posixpath.dirname(opf_path)
        package = ElementTree.fromstring(archive.read(opf_path))
        title = package.findtext(f".//{{{DC_NS}}}title") or ""
        manifest = {
            node.get("id"): node
            for node in package.iterfind(f".//{{{OPF_NS}}}item")
        }
        spine_ids = tuple(
            node.get("idref")
            for node in package.iterfind(f".//{{{OPF_NS}}}itemref")
        )
        skipped = {
            item_id
            for item_id, node in manifest.items()
            if "nav" in (node.get("properties") or "").split()
            or node.get("media-type") == NCX_TYPE
        }

        def load(item_id: str, in_spine: bool) -> Item:
            href = manifest[item_id].get("href")
            data = archive.read(posixpath.join(base, href))
            return Item(href, data, in_spine)

        spine = tuple(
            load(item_id, True)
            for item_id in spine_ids
            if item_id not in skipped
        )
        resources = tuple(
            load(item_id, False)
            for item_id in manifest
            if item_id not in skipped and item_id not in spine_ids
        )
    return Book(title=title, items=spine + resources)

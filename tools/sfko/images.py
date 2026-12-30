"""Hand-drawn SVG images inlined into EPUB pages.

The roadmaps are images/<key>/roadmap.svg; the covers are kept with the
Verso books, verso/coq/<key>/cover.svg and verso/coq/cover.svg.

The SVG files keep every word as real text so that they can be translated
and corrected like the rest of the book.  They are embedded inline in the
XHTML pages, where readers render their text with ordinary fonts.  The one
kind of bitmap they may contain, a cover's background photograph, is
referenced by a relative path and copied into the EPUB here.
"""

import posixpath
from dataclasses import dataclass
from pathlib import Path

from lxml import etree

from .common import BOOKS_DIR, IMAGES_DIR, MEDIA_DIR
from .epub import Item

SVG_NS = "http://www.w3.org/2000/svg"
XLINK_NS = "http://www.w3.org/1999/xlink"
XLINK_HREF = f"{{{XLINK_NS}}}href"
SIZE_ATTRIBUTES = ("width", "height")
COVER_SVG = "cover.svg"
COVER_RASTER = "cover.jpg"
ROADMAP_SVG = "roadmap.svg"
# The key of all the volumes together, whose cover is at the top of
# verso/coq/
SERIES_KEY = "all"


@dataclass(frozen=True)
class InlineSvg:
    """SVG markup ready to paste into a page, plus the files it needs."""

    markup: str
    resources: tuple[Item, ...]


def image_path(key: str, name: str) -> Path:
    return IMAGES_DIR / key / name


def cover_path(key: str, name: str) -> Path:
    """A cover's file, kept with the Verso books."""
    return BOOKS_DIR / name if key == SERIES_KEY else BOOKS_DIR / key / name


def svg_title(root: etree._Element) -> str:
    title = root.find(f"{{{SVG_NS}}}title")
    return "".join(title.itertext()).strip() if title is not None else ""


def embed_bitmaps(
    root: etree._Element, svg_path: Path, page_href: str, key: str
) -> tuple[Item, ...]:
    """Point every <image> at a copy inside the EPUB; return the copies."""
    resources = []
    for image in root.iter(f"{{{SVG_NS}}}image"):
        href = image.get(XLINK_HREF) or image.get("href")
        source = (svg_path.parent / href).resolve()
        media_href = f"{MEDIA_DIR}/{key}/{source.name}"
        resources.append(Item(media_href, source.read_bytes()))
        relative = posixpath.relpath(media_href, posixpath.dirname(page_href))
        image.attrib.pop("href", None)
        image.set(XLINK_HREF, relative)
    return tuple(resources)


def inline_svg(
    svg_path: Path,
    page_href: str,
    key: str,
    css_class: str,
    fill_page: bool = False,
) -> InlineSvg:
    """Prepare ``svg_path`` for inlining into the page at ``page_href``.

    The drawing scales with the page width; with ``fill_page`` it is fitted
    into the whole page instead (for cover pages).
    """
    root = etree.parse(str(svg_path)).getroot()
    resources = embed_bitmaps(root, svg_path, page_href, key)
    for name in SIZE_ATTRIBUTES:
        root.attrib.pop(name, None)
        if fill_page:
            root.set(name, "100%")
    root.set("class", css_class)
    label = svg_title(root)
    if label:
        root.set("role", "img")
        root.set("aria-label", label)
    etree.cleanup_namespaces(root)
    return InlineSvg(etree.tostring(root, encoding="unicode"), resources)

"""Mechanically merge per-chapter EPUBs into volume and series EPUBs.

Nothing is translated or rewritten here except hyperlinks: a chapter EPUB
links to other chapters through the original web site, and those links
become internal ones whenever the target chapter is part of the merged
book.
"""

import posixpath
import re
from collections.abc import Iterable
from dataclasses import dataclass
from pathlib import Path

from lxml import etree

from .common import (
    ASSETS_DIR,
    CSS_HREF,
    DIST_DIR,
    RIGHTS,
    SERIES_TITLE_KO,
    SITE_URL,
    TRANSLATOR,
    VOLUMES,
    XHTML_NS,
    chapter_epub_path,
    collapse_spaces,
)
from .epub import BookMeta, Item, NavPoint, read_epub, write_epub
from .frontmatter import (
    COLOPHON_HREF,
    COLOPHON_LABEL,
    COVER_LABEL,
    ROADMAP_LABEL,
    SERIES_KEY,
    SERIES_TITLE_HREF,
    TITLE_LABEL,
    colophon_page,
    cover_page,
    roadmap_items,
    series_cover_raster,
    series_title_page,
    volume_cover_raster,
    volume_label,
    volume_title_href,
    volume_title_page,
)
from .volume import VolumeInfo, load_volume_info

ALL_KEY = "all"
SITE_LINK_RE = re.compile(
    rb'href="'
    + re.escape(SITE_URL).encode()
    + rb'/([a-z]+)-current/([A-Za-z0-9_]+)\.html(?:#([^"]*))?"'
)
HEADING_XPATH = "//x:h1[@class='section'][@id] | //x:h2[@class='section'][@id]"
XPATH_NAMESPACES = {"x": XHTML_NS}


@dataclass(frozen=True)
class Chapter:
    """A chapter EPUB taken apart: its pages, resources and headings."""

    volume: str
    name: str
    title: str
    pages: tuple[Item, ...]
    resources: tuple[Item, ...]
    # id -> href of the page that defines it
    anchors: dict[str, str]
    # (level, text, href#id) for every section heading, in reading order
    headings: tuple[tuple[int, str, str], ...]


class MissingChapters(Exception):
    """Some chapter EPUBs have not been built yet."""


def parse_page(item: Item) -> etree._Element:
    return etree.fromstring(item.data)


def page_headings(
    item: Item, root: etree._Element
) -> Iterable[tuple[int, str, str]]:
    for heading in root.xpath(HEADING_XPATH, namespaces=XPATH_NAMESPACES):
        level = int(etree.QName(heading).localname[1])
        text = collapse_spaces("".join(heading.itertext())).strip()
        yield level, text, f"{item.href}#{heading.get('id')}"


def load_chapter(volume: str, name: str, path: Path) -> Chapter:
    book = read_epub(path)
    roots = tuple(parse_page(page) for page in book.spine)
    return Chapter(
        volume=volume,
        name=name,
        title=book.title,
        pages=book.spine,
        resources=book.resources,
        anchors={
            element.get("id"): page.href
            for page, root in zip(book.spine, roots, strict=True)
            for element in root.iter()
            if element.get("id")
        },
        headings=tuple(
            heading
            for page, root in zip(book.spine, roots, strict=True)
            for heading in page_headings(page, root)
        ),
    )


def load_volume_chapters(
    info: VolumeInfo, allow_missing: bool
) -> tuple[Chapter, ...]:
    key = info.volume.key
    paths = {name: chapter_epub_path(key, name) for name in info.chapters}
    missing = tuple(name for name, path in paths.items() if not path.exists())
    if missing and not allow_missing:
        raise MissingChapters(
            f"{key}: 아직 빌드되지 않은 장 — {', '.join(missing)}"
        )
    return tuple(
        load_chapter(key, name, path)
        for name, path in paths.items()
        if name not in missing
    )


def internalize_links(
    page: Item, chapters: dict[tuple[str, str], Chapter]
) -> Item:
    """Point site links at chapters of this book back into the book."""

    def replace(match: re.Match[bytes]) -> bytes:
        volume, name, fragment = (
            group.decode() if group else "" for group in match.groups()
        )
        chapter = chapters.get((volume, name))
        if chapter is None or (fragment and fragment not in chapter.anchors):
            return match.group(0)
        target = (
            chapter.anchors[fragment] if fragment else chapter.pages[0].href
        )
        relative = posixpath.relpath(target, posixpath.dirname(page.href))
        suffix = f"#{fragment}" if fragment else ""
        return f'href="{relative}{suffix}"'.encode()

    return Item(page.href, SITE_LINK_RE.sub(replace, page.data), page.in_spine)


def shared_resources(chapters: Iterable[Chapter]) -> tuple[Item, ...]:
    """The current stylesheet plus every chapter image, once each."""
    by_href = {CSS_HREF: Item(CSS_HREF, (ASSETS_DIR / "sf.css").read_bytes())}
    for chapter in chapters:
        for item in chapter.resources:
            by_href.setdefault(item.href, item)
    return tuple(by_href.values())


def unique_items(items: Iterable[Item]) -> tuple[Item, ...]:
    """Items in order, keeping the first of any that share an href."""
    by_href: dict[str, Item] = {}
    for item in items:
        by_href.setdefault(item.href, item)
    return tuple(by_href.values())


def heading_nav(
    headings: tuple[tuple[int, str, str], ...], depth: int
) -> tuple[NavPoint, ...]:
    """Nest h2 entries under the preceding h1, down to ``depth`` levels."""
    points: list[NavPoint] = []
    for level, text, href in headings:
        if level == 1 or not points:
            points.append(NavPoint(text, href))
        elif depth >= 2:
            parent = points[-1]
            points[-1] = NavPoint(
                parent.label,
                parent.href,
                (*parent.children, NavPoint(text, href)),
            )
    return tuple(points)


def chapter_nav(chapter: Chapter, depth: int) -> NavPoint:
    children = heading_nav(chapter.headings, depth) if depth >= 1 else ()
    return NavPoint(chapter.title, chapter.pages[0].href, children)


def volume_front(
    info: VolumeInfo, with_cover: bool
) -> tuple[tuple[Item, ...], tuple[NavPoint, ...]]:
    """Title page and roadmap of one volume, with their nav entries."""
    roadmap = roadmap_items(info)
    front = (*volume_title_page(info, with_cover), *roadmap)
    nav = (
        NavPoint(TITLE_LABEL, volume_title_href(info)),
        *(
            NavPoint(ROADMAP_LABEL, item.href)
            for item in roadmap
            if item.in_spine
        ),
    )
    return front, nav


def merge_volume(key: str, allow_missing: bool = False) -> Path:
    """Build dist/…-volN-<key>.epub from the chapter EPUBs of one volume."""
    info = load_volume_info(key)
    chapters = load_volume_chapters(info, allow_missing)
    index = {(c.volume, c.name): c for c in chapters}
    front, front_nav = volume_front(info, with_cover=False)
    cover = volume_cover_raster(info)
    items = unique_items(
        (
            cover,
            *cover_page(key, COVER_LABEL),
            *front,
            *(internalize_links(p, index) for c in chapters for p in c.pages),
            colophon_page((info,)),
            *shared_resources(chapters),
        )
    )
    nav = (
        *front_nav,
        *(chapter_nav(chapter, depth=2) for chapter in chapters),
        NavPoint(COLOPHON_LABEL, COLOPHON_HREF),
    )
    volume = info.volume
    meta = BookMeta(
        name=f"volume/{key}",
        title=f"{SERIES_TITLE_KO} {volume.number}권: {volume.title_ko}",
        creators=info.authors,
        contributors=(TRANSLATOR,),
        description=(
            f"Software Foundations Volume {volume.number}: {volume.title_en} "
            f"(Version {info.version}) 의 한국어 번역"
        ),
        source=f"{SITE_URL}/{key}-current/index.html",
        rights=RIGHTS,
        cover_href=cover.href,
    )
    path = DIST_DIR / f"software-foundations-ko-vol{volume.number}-{key}.epub"
    write_epub(
        path, meta, items, nav, nav_in_spine_after=volume_title_href(info)
    )
    return path


def merge_series(allow_missing: bool = False) -> Path:
    """Build dist/software-foundations-ko-all.epub from every chapter EPUB."""
    infos = tuple(load_volume_info(volume.key) for volume in VOLUMES)
    by_volume = tuple(
        load_volume_chapters(info, allow_missing) for info in infos
    )
    index = {(c.volume, c.name): c for chapters in by_volume for c in chapters}
    bodies = tuple(volume_front(info, with_cover=True) for info in infos)
    cover = series_cover_raster()
    items = unique_items(
        (
            cover,
            *cover_page(SERIES_KEY, COVER_LABEL),
            series_title_page(infos),
            *(
                item
                for chapters, (front, _) in zip(by_volume, bodies, strict=True)
                for item in (
                    *front,
                    *(
                        internalize_links(p, index)
                        for c in chapters
                        for p in c.pages
                    ),
                )
            ),
            colophon_page(infos),
            *shared_resources(c for chapters in by_volume for c in chapters),
        )
    )
    nav = (
        *(
            NavPoint(
                volume_label(info),
                volume_title_href(info),
                (*front_nav[1:], *(chapter_nav(c, depth=1) for c in chapters)),
            )
            for info, chapters, (_, front_nav) in zip(
                infos, by_volume, bodies, strict=True
            )
        ),
        NavPoint(COLOPHON_LABEL, COLOPHON_HREF),
    )
    creators = tuple(
        dict.fromkeys(name for info in infos for name in info.authors)
    )
    meta = BookMeta(
        name="series/all",
        title=f"{SERIES_TITLE_KO} (전 {len(infos)}권 합본)",
        creators=creators,
        contributors=(TRANSLATOR,),
        description="Software Foundations 전 권의 한국어 번역 합본",
        source=SITE_URL,
        rights=RIGHTS,
        cover_href=cover.href,
    )
    path = DIST_DIR / "software-foundations-ko-all.epub"
    write_epub(path, meta, items, nav, nav_in_spine_after=SERIES_TITLE_HREF)
    return path

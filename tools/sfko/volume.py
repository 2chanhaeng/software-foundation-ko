"""Facts read from a volume's original index.html / toc.html."""

import re
from dataclasses import dataclass
from functools import cache
from pathlib import Path

import lxml.html

from .common import (
    NON_CHAPTER_PAGES,
    ORIGINAL_DIR,
    VOLUME_BY_KEY,
    VOLUMES,
    Volume,
    collapse_spaces,
)

AUTHOR_SPLIT_RE = re.compile(r"\s*(?:,\s*and\s+|,\s*|\s+and\s+|\n)\s*")
VERSION_RE = re.compile(r"Version\s+(.*)")
# The main authors sit in "mediumauthors" or, on volumes with fewer
# authors, "largeauthors" blocks.
AUTHOR_BLOCKS_XPATH = '//div[@class="mediumauthors" or @class="largeauthors"]'


@dataclass(frozen=True)
class VolumeInfo:
    """A volume plus what its original front pages say about it."""

    volume: Volume
    authors: tuple[str, ...]
    contributors: str
    version: str
    chapters: tuple[str, ...]

    @property
    def source_dir(self) -> Path:
        return ORIGINAL_DIR / self.volume.key


def _lines(element: lxml.html.HtmlElement) -> tuple[str, ...]:
    """Text of an element, one entry per <br>-separated line."""
    for br in element.xpath(".//br"):
        br.tail = "\n" + (br.tail or "")
    lines = (
        collapse_spaces(line).replace(" ", " ").strip()
        for line in element.text_content().split("\n")
    )
    return tuple(line for line in lines if line)


def _authors(index: lxml.html.HtmlElement) -> tuple[tuple[str, ...], str]:
    main = tuple(
        name
        for block in index.xpath(AUTHOR_BLOCKS_XPATH)
        for line in _lines(block)
        for name in AUTHOR_SPLIT_RE.split(line)
        if name
    )
    extra = " ".join(
        line
        for block in index.xpath('//div[@class="smallauthors"]')
        for line in _lines(block)
    )
    return main, extra


def _version(index: lxml.html.HtmlElement) -> str:
    matches = (
        VERSION_RE.search(collapse_spaces(p.text_content()))
        for p in index.xpath("//p")
    )
    return next((m.group(1).strip() for m in matches if m), "")


def _chapters(source_dir: Path) -> tuple[str, ...]:
    """Chapter names in table-of-contents order, then any unlisted ones."""
    toc = lxml.html.parse(str(source_dir / "toc.html")).getroot()
    listed = tuple(
        dict.fromkeys(
            href.split("#")[0].removesuffix(".html")
            for href in toc.xpath('//div[@id="toc"]//h2/a/@href')
        )
    )
    unlisted = tuple(
        sorted(
            path.stem
            for path in source_dir.glob("*.html")
            if path.name not in NON_CHAPTER_PAGES and path.stem not in listed
        )
    )
    return listed + unlisted


@cache
def load_volume_info(key: str) -> VolumeInfo:
    volume = VOLUME_BY_KEY[key]
    source_dir = ORIGINAL_DIR / key
    index = lxml.html.parse(str(source_dir / "index.html")).getroot()
    authors, contributors = _authors(index)
    return VolumeInfo(
        volume=volume,
        authors=authors,
        contributors=contributors,
        version=_version(index),
        chapters=_chapters(source_dir),
    )


def chapter_targets(argv: list[str]) -> tuple[tuple[str, str], ...]:
    """(volume, chapter) pairs named on a command line.

    No arguments means every chapter of every volume, one argument a whole
    volume, and further arguments the named chapters of that volume.
    """
    volumes = (argv[0],) if argv else tuple(v.key for v in VOLUMES)
    return tuple(
        (volume, chapter)
        for volume in volumes
        for chapter in (argv[1:] or load_volume_info(volume).chapters)
    )

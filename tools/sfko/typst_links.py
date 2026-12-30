"""The links of the rendered books: where each ``href`` leads.

The pages of a book's multi-page site have ``<base href>`` at the root of the
book, so every ``href`` in pages.json is relative to that root:

- ``Page/Section/#id`` and ``#id``: an element of the same volume;
- ``../vol/Page/#id``, ``../vol/Page/`` and ``../vol/``: another volume of
  the same edition (the volumes stand side by side in the combined site);
- ``http://…``, ``https://…``: outside the books;
- ``find/?…``: the permalink of a heading (Verso's chrome, dropped).

Ids are unique in a volume, so an anchor is named by its volume and its id.
A link to a page without a fragment leads to the page's first heading.
"""

import re
from collections.abc import Mapping
from dataclasses import dataclass
from urllib.parse import urlsplit

from .typst_model import External, Internal, Target
from .typst_pages import Book, Element, walk_elements

EXTERNAL_SCHEMES = ("http", "https", "mailto")
PERMALINK_PREFIX = "find/"
OTHER_VOLUME_RE = re.compile(
    r"\.\./(?P<volume>[A-Za-z0-9_-]+)/(?P<page>(?:[A-Za-z0-9_.-]+/)*)"
    r"(?:#(?P<fragment>[A-Za-z0-9_-]*))?"
)
SAME_VOLUME_RE = re.compile(
    r"(?P<page>(?:[A-Za-z0-9_.-]+/)*)(?:#(?P<fragment>[A-Za-z0-9_-]*))?"
)
HEADING_TAGS = ("h1", "h2", "h3", "h4", "h5", "h6")


class LinkError(Exception):
    """An ``href`` that leads nowhere in the books."""


@dataclass(frozen=True)
class VolumeIndex:
    """The ids of a volume: the page of each, and the first heading's id of
    each page."""

    pages_of_ids: Mapping[str, str]
    page_anchors: Mapping[str, str]


EditionIndex = Mapping[str, VolumeIndex]


def volume_index(book: Book) -> VolumeIndex:
    """The ids of a book's pages (``input`` elements, the toggles of proof
    states, are form controls, not targets)."""
    pages_of_ids = {
        element.id: page.path
        for page in book.pages
        for element in walk_elements(page.content)
        if element.id and element.tag != "input"
    }
    page_anchors = {
        page.path: next(
            element.id
            for element in walk_elements(page.content)
            if element.tag in HEADING_TAGS and element.id
        )
        for page in book.pages
    }
    return VolumeIndex(pages_of_ids, page_anchors)


def edition_index(books: tuple[Book, ...]) -> EditionIndex:
    """The ids of every volume of an edition."""
    return {book.volume: volume_index(book) for book in books}


def internal_target(
    index: EditionIndex, volume: str, page: str, fragment: str, href: str
) -> Internal:
    """The anchor of ``page#fragment`` in a volume, checked."""
    if volume not in index:
        raise LinkError(f"{href!r}: no volume {volume!r} in the edition")
    ids = index[volume]
    if not fragment:
        if page not in ids.page_anchors:
            raise LinkError(f"{href!r}: no page {page!r} in {volume}")
        return Internal(volume, ids.page_anchors[page])
    if fragment not in ids.pages_of_ids:
        raise LinkError(f"{href!r}: no id {fragment!r} in {volume}")
    if page and ids.pages_of_ids[fragment] != page:
        raise LinkError(
            f"{href!r}: {fragment!r} is on /{ids.pages_of_ids[fragment]}"
        )
    return Internal(volume, fragment)


def is_permalink(href: str) -> bool:
    """Whether an ``href`` is the permalink of a heading."""
    return href.startswith(PERMALINK_PREFIX)


def resolve_href(index: EditionIndex, volume: str, href: str) -> Target:
    """Where an ``href`` of a page of a volume leads."""
    if urlsplit(href).scheme in EXTERNAL_SCHEMES:
        return External(href)
    other = OTHER_VOLUME_RE.fullmatch(href)
    if other:
        return internal_target(
            index,
            other["volume"],
            other["page"],
            other["fragment"] or "",
            href,
        )
    same = SAME_VOLUME_RE.fullmatch(href)
    if same and not is_permalink(href):
        return internal_target(
            index, volume, same["page"], same["fragment"] or "", href
        )
    raise LinkError(f"{href!r}: not a link that the converter knows")


def link_kind(volume: str, target: Target) -> str:
    """How a link is counted: ``external``, ``same-volume`` or
    ``other-volume``."""
    if isinstance(target, External):
        return "external"
    return "same-volume" if target.volume == volume else "other-volume"


def element_href(element: Element) -> str:
    """The ``href`` of a link."""
    return element.attr("href") or ""

"""The rendered pages of the Verso books, as the Typst converter reads them.

Each book's build writes the content of every page of its multi-page HTML
to ``_out/verso-press/pages.json`` (the export step of verso-press,
``sfverso/verso-press-export/VersoPressExport.lean`` of commit 88771b8):

    {"format": 1, "source": ..., "pages": [{"path": "", "content": [...]}]}

where a node is a string (text), ``{"raw": "..."}`` (markup that Verso
copies verbatim) or ``["tag", [["name", "value"], ...], [node, ...]]``.  The
pages come in reading order; a page's path is ``""`` (the front page),
``"Chapter/"`` or ``"Chapter/Section/"``.

The nodes are read as verso-press reads them (``VersoPress/Verso/Node.lean``):
neighbouring text is joined, empty text is dropped, and verbatim markup
without ``<`` is read as text (``&#160;`` and the like decoded).  Verbatim
markup with ``<`` (the SVG of a drawing) stays a ``Raw`` node.
"""

import html
import json
import re
import tomllib
from collections.abc import Iterator
from dataclasses import dataclass
from pathlib import Path

from .common import ROOT_DIR

PAGES_FORMAT = 1
PAGES_FILE = Path("_out") / "verso-press" / "pages.json"
HTML_MULTI_DIR = Path("_out") / "html-multi"
VERSO_DIR = ROOT_DIR / "verso"
PRESS_CONFIG = ROOT_DIR / "verso-press.toml"
RAW_KEY = "raw"
CLASS_ATTRIBUTE = "class"
ID_ATTRIBUTE = "id"
# The editions, each with its volumes in the order of verso-press.toml.
EDITIONS = ("coq", "lean")
PAGE_PATH_RE = re.compile(r"(?:[A-Za-z0-9_.-]+/)*")


class PagesError(Exception):
    """pages.json is not what the converter expects."""


@dataclass(frozen=True)
class Raw:
    """Markup that Verso copies verbatim and that is more than text."""

    markup: str


@dataclass(frozen=True)
class Element:
    """An element of a page's HTML."""

    tag: str
    attrs: tuple[tuple[str, str], ...]
    children: tuple["Node", ...]

    def attr(self, name: str) -> str | None:
        """The value of an attribute, or ``None``."""
        return next((v for k, v in self.attrs if k == name), None)

    @property
    def classes(self) -> tuple[str, ...]:
        """The classes, in order."""
        return tuple((self.attr(CLASS_ATTRIBUTE) or "").split())

    @property
    def id(self) -> str:
        """The ``id``, or ``""``."""
        return self.attr(ID_ATTRIBUTE) or ""

    @property
    def attr_names(self) -> tuple[str, ...]:
        """The names of the attributes, in order."""
        return tuple(name for name, _ in self.attrs)

    def has_class(self, name: str) -> bool:
        """Whether the element has a class."""
        return name in self.classes

    def describe(self) -> str:
        """``tag.class1.class2``, as a selector names the element."""
        return ".".join((self.tag, *self.classes))


Node = Element | Raw | str


@dataclass(frozen=True)
class Page:
    """A page of a book: its path in the site and its ``section``."""

    path: str
    content: Element

    @property
    def depth(self) -> int:
        """0 for the front page, 1 for a chapter, 2 for a section."""
        return self.path.count("/")

    @property
    def chapter(self) -> str:
        """The path of the chapter that the page belongs to (``""`` for the
        front page)."""
        return self.path.split("/", 1)[0] + "/" if self.path else ""


@dataclass(frozen=True)
class Book:
    """The rendered pages of one volume of an edition."""

    edition: str
    volume: str
    pages: tuple[Page, ...]

    @property
    def key(self) -> str:
        """``edition/volume``."""
        return f"{self.edition}/{self.volume}"


@dataclass(frozen=True)
class VolumeEntry:
    """What verso-press.toml says about an edition."""

    edition: str
    title: str
    description: str
    order: tuple[str, ...]
    cover: Path


def join_text(nodes: Iterator[Node]) -> tuple[Node, ...]:
    """Joins neighbouring text and drops empty text, as verso-press does."""
    result: list[Node] = []
    for node in nodes:
        if isinstance(node, str):
            if not node:
                continue
            if result and isinstance(result[-1], str):
                result[-1] = result[-1] + node
                continue
        result.append(node)
    return tuple(result)


def raw_nodes(markup: str) -> tuple[Node, ...]:
    """Verbatim markup: text when it holds no tag, else a ``Raw`` node."""
    return (Raw(markup),) if "<" in markup else (html.unescape(markup),)


def read_nodes(items: list) -> tuple[Node, ...]:
    """Reads the JSON of a list of nodes."""
    return join_text(node for item in items for node in read_node(item))


def read_node(item: object) -> tuple[Node, ...]:
    """Reads the JSON of one node (which may become several, or none)."""
    if isinstance(item, str):
        return (item,)
    if isinstance(item, dict) and isinstance(item.get(RAW_KEY), str):
        return raw_nodes(item[RAW_KEY])
    if (
        isinstance(item, list)
        and len(item) == 3
        and isinstance(item[0], str)
        and isinstance(item[1], list)
        and isinstance(item[2], list)
    ):
        tag, attrs, children = item
        pairs = tuple((str(name).lower(), str(value)) for name, value in attrs)
        return (Element(tag.lower(), pairs, read_nodes(children)),)
    raise PagesError(f"not a node of HTML: {json.dumps(item)[:80]}")


def read_page(item: dict) -> Page:
    """Reads one page: its path and its single ``section`` element."""
    path = item.get("path")
    if not isinstance(path, str) or not PAGE_PATH_RE.fullmatch(path):
        raise PagesError(f"bad page path: {path!r}")
    elements = tuple(
        node
        for node in read_nodes(item.get("content", []))
        if isinstance(node, Element)
    )
    if len(elements) != 1 or elements[0].tag != "section":
        raise PagesError(f"/{path}: the page lacks its section")
    return Page(path, elements[0])


def book_dir(edition: str, volume: str) -> Path:
    """The directory of a Verso book."""
    return VERSO_DIR / edition / volume


def load_book(edition: str, volume: str) -> Book:
    """Reads the rendered pages of a book."""
    file = book_dir(edition, volume) / PAGES_FILE
    data = json.loads(file.read_text(encoding="utf-8"))
    if data.get("format") != PAGES_FORMAT:
        raise PagesError(f"{file}: format {data.get('format')!r}")
    pages = tuple(read_page(item) for item in data["pages"])
    if not pages or pages[0].path != "":
        raise PagesError(f"{file}: no front page")
    return Book(edition, volume, pages)


def edition_of_path(path: str) -> str:
    """The edition that a path of verso-press.toml names (``books/coq/`` or
    ``verso/coq/``)."""
    return path.strip("/").rsplit("/", 1)[-1]


def read_press_config(file: Path = PRESS_CONFIG) -> tuple[VolumeEntry, ...]:
    """The editions as verso-press.toml lists them (each one combined
    volume), whichever directory its paths still name."""
    config = tomllib.loads(file.read_text(encoding="utf-8"))
    return tuple(
        VolumeEntry(
            edition=edition_of_path(entry["path"]),
            title=entry["title"],
            description=entry.get("description", ""),
            order=tuple(entry["order"]),
            cover=VERSO_DIR
            / edition_of_path(entry["path"])
            / Path(entry["cover"]).name,
        )
        for entry in config["volumes"]
    )


def edition_entry(
    edition: str, entries: tuple[VolumeEntry, ...]
) -> VolumeEntry:
    """The entry of verso-press.toml for an edition."""
    found = tuple(entry for entry in entries if entry.edition == edition)
    if len(found) != 1:
        raise PagesError(f"verso-press.toml lists {edition!r} {len(found)}x")
    return found[0]


def walk_elements(node: Node) -> Iterator[Element]:
    """Every element at or below a node, depth first, in document order."""
    if isinstance(node, Element):
        yield node
        for child in node.children:
            yield from walk_elements(child)


def text_content(node: Node) -> str:
    """All the text of a node (``get_text()``)."""
    if isinstance(node, str):
        return node
    if isinstance(node, Raw):
        return node.markup
    return "".join(text_content(child) for child in node.children)

"""Tests for typst-press.toml, the configuration of the EPUB and Markdown.

The books' identifiers start with the repository's address, which the Lean
edition cites as `REPOSITORY-URL` (typst/lib/sf.typ), and the books read
nothing outside typst/ and _typst/.

Run from the project root:
    uv run --with lxml --with pytest pytest tools/tests
"""

import re
import tomllib
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
CONFIG = ROOT / "typst-press.toml"
LIBRARY = ROOT / "typst" / "lib" / "sf.typ"
REPOSITORY_URL_RE = re.compile(
    r'^#let REPOSITORY-URL = "([^"]+)"$', re.MULTILINE
)
PATH_KEYS = ("input", "epub", "markdown", "cover")
BOOK_DIRS = ("typst/", "_typst/")


def books() -> tuple[dict, ...]:
    return tuple(tomllib.loads(CONFIG.read_text(encoding="utf-8"))["books"])


def repository_url() -> str:
    found = REPOSITORY_URL_RE.search(LIBRARY.read_text(encoding="utf-8"))
    assert found, f"{LIBRARY} defines no REPOSITORY-URL"
    return found.group(1)


def test_identifiers_start_with_the_repository_url() -> None:
    url = repository_url()
    assert tuple(book["identifier"] for book in books()) == tuple(
        f"{url}#{book['name']}" for book in books()
    )


def test_books_read_only_typst_and_its_output() -> None:
    paths = tuple(
        book[key] for book in books() for key in PATH_KEYS if key in book
    )
    assert paths
    assert tuple(p for p in paths if not p.startswith(BOOK_DIRS)) == ()
    assert all((ROOT / book["cover"]).is_file() for book in books())

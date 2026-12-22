"""Checks the code links of a built Verso book against the original pages.

After ``lake exe <volume> --depth 2 --with-html-single``:

* every link inside ``pre.language-coq`` of the multi-page build must lead
  to a page of the build that has the linked id;
* the links of the single-page build, in reading order, must have the
  tokens and targets of the original coqdoc links (an anchor of the same
  chapter and name, the same chapter for a link without an anchor, or the
  same address outside the book);
* no ``id`` occurs twice on a page of the multi-page build, nor in the
  single-page build.
"""

import re
from collections import Counter
from collections.abc import Iterator
from dataclasses import dataclass
from html import unescape
from pathlib import Path

from lxml import etree

from .verso_code import CodeWalk, Layout, raw_code_text
from .verso_links import CHAPTER_HREF_RE, SCHEME_RE, clean_anchor, coq_anchor

PRE_RE = re.compile(r'<pre class="language-coq">(.*?)</pre>', re.DOTALL)
LINK_RE = re.compile(r'<a href="([^"]*)">(.*?)</a>', re.DOTALL)
ID_RE = re.compile(r' id="([^"]+)"')
PAGE_FILE = "index.html"
HTML_PATTERN = "*.html"


@dataclass(frozen=True)
class Verification:
    links: int
    not_landing: tuple[str, ...]
    upstream: int
    mismatches: tuple[str, ...]
    duplicate_ids: tuple[str, ...]


def page_ids(multi: Path) -> dict[str, frozenset[str]]:
    """Ids by page, the page named as Verso's root-relative links name it."""
    pages = {}
    for page in multi.rglob(PAGE_FILE):
        relative = page.parent.relative_to(multi).as_posix()
        name = "" if relative == "." else f"{relative}/"
        pages[name] = frozenset(ID_RE.findall(page.read_text("utf-8")))
    return pages


def code_links(html: str) -> Iterator[tuple[str, str]]:
    """(href, token) of every link in the Coq blocks of a page."""
    for pre in PRE_RE.findall(html):
        for href, token in LINK_RE.findall(pre):
            yield unescape(href), unescape(token)


def not_landing(multi: Path) -> tuple[int, tuple[str, ...]]:
    ids = page_ids(multi)
    bad: list[str] = []
    total = 0
    for page in multi.rglob(PAGE_FILE):
        for href, _ in code_links(page.read_text("utf-8")):
            total += 1
            if SCHEME_RE.match(href):
                continue
            path, _, fragment = href.partition("#")
            if fragment not in ids.get(path, frozenset()):
                bad.append(f"{page.parent.relative_to(multi)}: {href}")
    return total, tuple(bad)


def repeated_ids(html: str) -> tuple[str, ...]:
    """The ids that a page has more than once, each once."""
    counts = Counter(ID_RE.findall(html))
    return tuple(sorted(name for name, number in counts.items() if number > 1))


def duplicate_ids(out: Path) -> tuple[str, ...]:
    """``PAGE: ID`` for every id that occurs twice on a page of the
    multi-page build or in the single-page build."""
    pages = (
        *sorted((out / "html-multi").rglob(HTML_PATTERN)),
        out / "html-single" / PAGE_FILE,
    )
    return tuple(
        f"{page.relative_to(out)}: id {name!r} 중복"
        for page in pages
        for name in repeated_ids(page.read_text("utf-8"))
    )


def link_text(link: etree._Element) -> str:
    return raw_code_text(link, CodeWalk(Layout.INLINE, "verify")).strip()


def expected_target(
    chapter: str, href: str, definitions: dict[str, frozenset[str]]
) -> str:
    """The href that the single-page build should have for an original one."""
    href = clean_anchor(href)
    if SCHEME_RE.match(href):
        return href
    if href.startswith("#"):
        href = f"{chapter}.html{href}"
    match = CHAPTER_HREF_RE.match(href)
    page, fragment = match.group(1), match.group(2) or ""
    if fragment in definitions.get(page, frozenset()):
        return f"#{coq_anchor(page, fragment)}"
    return f"#{page}"


def upstream_links(
    mains: dict[str, etree._Element],
) -> Iterator[tuple[str, str, str]]:
    """(chapter, token, expected href) of the original links, in order."""
    definitions = {
        chapter: frozenset(
            clean_anchor(anchor)
            for anchor in main.xpath('.//a[@class="idref"]/@id')
        )
        for chapter, main in mains.items()
    }
    for chapter, main in mains.items():
        for link in main.xpath('.//a[@class="idref"][not(@id)]'):
            yield (
                chapter,
                link_text(link),
                expected_target(chapter, link.get("href"), definitions),
            )


def verify(out: Path, mains: dict[str, etree._Element]) -> Verification:
    total, bad = not_landing(out / "html-multi")
    single = (out / "html-single" / PAGE_FILE).read_text("utf-8")
    built = tuple(code_links(single))
    expected = tuple(upstream_links(mains))
    mismatches = tuple(
        f"{chapter}: {token!r} → {target} (built: {href} {got!r})"
        for (chapter, token, target), (href, got) in zip(
            expected, built, strict=False
        )
        if token != got.strip() or target != href
    )
    count = (
        ()
        if len(built) == len(expected)
        else (f"링크 수: 원문 {len(expected)}, 빌드 {len(built)}",)
    )
    return Verification(
        total,
        bad,
        len(expected),
        (*count, *mismatches),
        duplicate_ids(out),
    )

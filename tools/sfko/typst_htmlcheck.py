"""Evidence that the Typst manuscripts carry the model: each volume is
compiled by Typst to one HTML file (``typst compile --features html``), and
the text of its chapters is compared with the model's.

The HTML of the library (``typst/lib/``) gives each chapter an ``h2`` with
the chapter's label as its id, right in the ``body``; the chapters are cut
there.  Left out on the HTML side: the cover, the table of contents, the
footnote markers and the footnotes, which hold the full references of the
citations (compared on their own, in order).  Compared like the Verso
pages (``typst_fidelity``): the text of every block of code exactly, the
rest without whitespace; and the number of links and anchors in the code.
"""

import subprocess
import tempfile
from collections.abc import Iterator
from pathlib import Path

import lxml.html
from lxml import etree

from .typst_emit import ENTRY_FILE, label_name
from .typst_fidelity import (
    Difference,
    blocks_text,
    citation_notes,
    code_texts,
    compare_codes,
    compare_text,
)
from .typst_model import (
    Chapter,
    CodeBlock,
    Internal,
    Volume,
    block_paths,
)

TYPST = "typst"
ENCODING = "utf-8"
HTML_FLAGS = ("--features", "html", "--format", "html")
LEFT_OUT_XPATH = (
    "//nav[@role='doc-toc'] | //sup[@role='doc-noteref']"
    " | //div[@class='sf-cover'] | //link | //style | //script"
)
NOTES_XPATH = "//section[@role='doc-endnotes']"
CITATION_XPATH = ".//span[@class='citation']"
TITLE_PAGE_XPATH = "//div[@class='titlepage']"
TOP_CODE_XPATH = ".//pre[not(ancestor::pre)]"
CODE_LINK_XPATH = "descendant-or-self::pre//a[@href]"
CODE_ANCHOR_XPATH = "descendant-or-self::pre//span[@id]"
AUTHOR_XPATH = "//div[@class='authors']/span[@class='author']"
SHOW_XPATH = "//span[@class='sf-quiz-solution-show']"
AUTHOR_SEPARATOR = ", "


def compile_html(root: Path, edition: str, volume: str, out: Path) -> str:
    """Compiles a volume of an edition to one HTML file; returns Typst's
    diagnostics."""
    entry = root / edition / volume / ENTRY_FILE
    done = subprocess.run(
        (
            TYPST,
            "compile",
            *HTML_FLAGS,
            "--root",
            str(root),
            "--input",
            f"sf-lang={edition}",
            str(entry),
            str(out),
        ),
        capture_output=True,
        text=True,
        check=False,
    )
    if done.returncode:
        raise RuntimeError(f"{edition}/{volume}: {done.stderr.strip()}")
    return done.stderr


def chapter_segments(
    body: etree._Element, labels: tuple[str, ...]
) -> dict[str, tuple[etree._Element, ...]]:
    """The elements of the body by chapter: from a chapter's ``h2`` to the
    next one."""
    starts = {label: index for index, label in enumerate(labels)}
    segments: dict[str, list[etree._Element]] = {label: [] for label in labels}
    current = None
    for child in body:
        name = child.get("id")
        if child.tag == "h2" and name in starts:
            current = name
        if current is not None:
            segments[current].append(child)
    return {label: tuple(elements) for label, elements in segments.items()}


def segment_codes(elements: tuple[etree._Element, ...]) -> Iterator[str]:
    """The text of every block of code of a chapter, in order."""
    for element in elements:
        pres = (
            (element,)
            if element.tag == "pre"
            else tuple(element.xpath(TOP_CODE_XPATH))
        )
        for pre in pres:
            yield pre.text_content()


def segment_count(elements: tuple[etree._Element, ...], xpath: str) -> int:
    """How many elements below a chapter's elements match."""
    return sum(len(element.xpath(xpath)) for element in elements)


def code_links(chapter: Chapter) -> tuple[int, int]:
    """The numbers of links and anchors of a chapter's code."""
    spans = tuple(
        span
        for _, block in block_paths(chapter.blocks)
        if isinstance(block, CodeBlock)
        for span in block.spans
    )
    anchors = sum(1 for span in spans if span.anchor)
    return len(spans) - anchors, anchors


def show_generated_content(tree: etree._ElementTree) -> None:
    """Puts the stylesheet's generated content in place, as a reader of
    the site sees it: the label of a folded answer's button (the model's
    text, like Verso's, has it), and not the separator that the library
    writes between the authors' names (the model has the names alone)."""
    for element in tree.xpath(SHOW_XPATH):
        element.text = element.get("data-label", "")
    for element in tree.xpath(AUTHOR_XPATH):
        if element.tail == AUTHOR_SEPARATOR:
            element.tail = None


def compare_volume_html(volume: Volume, file: Path) -> tuple[Difference, ...]:
    """Compares a volume's model with the HTML that Typst made of it."""
    tree = lxml.html.parse(
        str(file), parser=lxml.html.HTMLParser(encoding=ENCODING)
    )
    show_generated_content(tree)
    notes = tuple(
        element.text_content()
        for section in tree.xpath(NOTES_XPATH)
        for element in section.xpath(CITATION_XPATH)
    )
    for element in tree.xpath(f"{LEFT_OUT_XPATH} | {NOTES_XPATH}"):
        element.drop_tree()
    name = f"{volume.edition}/{volume.key}"
    title_pages = tree.xpath(TITLE_PAGE_XPATH)
    title_page = title_pages[0].text_content() if title_pages else ""
    for element in title_pages:
        element.drop_tree()
    labels = tuple(
        label_name(Internal(volume.key, chapter.anchor))
        for chapter in volume.chapters
    )
    segments = chapter_segments(tree.getroot().body, labels)
    model_notes = tuple(
        note
        for chapter in volume.chapters
        for note in citation_notes(chapter.blocks)
    )
    differences = (
        *compare_text(
            name,
            "title page",
            "".join(blocks_text((volume.title_page,))),
            title_page,
        ),
        *compare_notes(name, model_notes, notes),
    )
    return differences + tuple(
        difference
        for chapter, label in zip(volume.chapters, labels, strict=True)
        for difference in compare_segment(
            f"{name}/{chapter.name}", chapter, segments[label]
        )
    )


def compare_notes(
    name: str, model: tuple[str, ...], html: tuple[str, ...]
) -> tuple[Difference, ...]:
    """Compares the full references of the citations, in order."""
    if len(model) != len(html):
        return (
            Difference(name, "footnotes", str(len(model)), str(len(html))),
        )
    return tuple(
        difference
        for index, (a, b) in enumerate(zip(model, html, strict=True))
        for difference in compare_text(name, f"footnote {index + 1}", a, b)
    )


def compare_segment(
    name: str, chapter: Chapter, elements: tuple[etree._Element, ...]
) -> tuple[Difference, ...]:
    """Compares a chapter's model with its part of the HTML."""
    if not elements:
        return (Difference(name, "chapter", chapter.anchor, "missing"),)
    links, anchors = code_links(chapter)
    counted = (
        segment_count(elements, CODE_LINK_XPATH),
        segment_count(elements, CODE_ANCHOR_XPATH),
    )
    counts = (
        (
            Difference(
                name,
                "code links, anchors",
                f"{(links, anchors)}",
                f"{counted}",
            ),
        )
        if counted != (links, anchors)
        else ()
    )
    return (
        compare_codes(
            name,
            tuple(code_texts(chapter.blocks)),
            tuple(segment_codes(elements)),
        )
        + compare_text(
            name,
            "text",
            "".join(blocks_text(chapter.blocks, notes=False)),
            "".join(element.text_content() for element in elements),
        )
        + counts
    )


def check_volumes(
    root: Path, volumes: tuple[Volume, ...]
) -> tuple[tuple[Difference, ...], tuple[str, ...]]:
    """Compiles each volume to HTML and compares it with the model; returns
    the differences and Typst's diagnostics."""
    with tempfile.TemporaryDirectory() as folder:
        results = tuple(
            (
                compile_html(
                    root,
                    volume.edition,
                    volume.key,
                    Path(folder) / f"{volume.key}.html",
                ),
                compare_volume_html(
                    volume, Path(folder) / f"{volume.key}.html"
                ),
            )
            for volume in volumes
        )
    return (
        tuple(d for _, differences in results for d in differences),
        tuple(
            line
            for diagnostics, _ in results
            for line in diagnostics.splitlines()
            if line.startswith(("warning:", "error:"))
        ),
    )

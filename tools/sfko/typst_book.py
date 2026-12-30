"""The Typst manuscripts of an edition: reading the books, writing files.

``typst/<edition>/`` holds the edition's entry file (``main.typ``) and
cover, and for each volume ``<vol>/``: the volume's file (``volume.typ``),
its own entry file (``main.typ``), a file per chapter (``basics.typ``),
the chapter's table of code links (``basics.links.tsv``) and the drawings
(``figures/``), as ``typst/README.md`` lays them out.  A run writes these
files and removes, inside the volumes' directories, the files of an earlier
run that it no longer makes; it leaves everything else alone (the
edition's ``profile.toml``, shared snippets).
"""

from collections import Counter
from collections.abc import Mapping
from dataclasses import dataclass
from pathlib import Path

from .common import ROOT_DIR
from .typst_codelinks import links_table
from .typst_emit import (
    COVER_FILE,
    ENTRY_FILE,
    FIGURES_DIR,
    VOLUME_FILE,
    EmitError,
    chapter_file,
    emit_chapter,
    emit_edition,
    emit_volume,
    emit_volume_entry,
    has_linked_code,
    is_numbered,
    links_file,
)
from .typst_links import edition_index, link_kind
from .typst_model import (
    Chapter,
    CodeBlock,
    Edition,
    Figure,
    Heading,
    Internal,
    Link,
    Volume,
    all_inlines,
    block_paths,
    chapter_anchors,
    chapter_targets,
)
from .typst_pages import (
    Book,
    edition_entry,
    load_book,
    read_press_config,
)
from .typst_read import read_volume

TYPST_DIR = ROOT_DIR / "typst"
GENERATED_SUFFIXES = (".typ", ".svg", ".tsv")


@dataclass(frozen=True)
class Loaded:
    """An edition: its rendered books and its model."""

    books: tuple[Book, ...]
    edition: Edition


def load_edition(key: str) -> Loaded:
    """Reads the books of an edition into the model."""
    entry = edition_entry(key, read_press_config())
    books = tuple(load_book(key, volume) for volume in entry.order)
    index = edition_index(books)
    volumes = tuple(read_volume(index, book) for book in books)
    return Loaded(books, Edition(key, entry.title, entry.description, volumes))


def check_file_names(volume: Volume) -> None:
    """Fails when two chapters of a volume would share a file."""
    names = Counter(chapter_file(chapter) for chapter in volume.chapters)
    clashes = tuple(name for name, n in names.items() if n > 1)
    if clashes:
        raise EmitError(f"{volume.key}: chapters share a file: {clashes}")


def chapter_files(chapter: Chapter, numbered: bool) -> dict[str, str]:
    """A chapter's file and, if it has linked code, its table of links."""
    return {
        chapter_file(chapter): emit_chapter(chapter, numbered),
        **(
            {links_file(chapter): links_table(chapter)}
            if has_linked_code(chapter)
            else {}
        ),
    }


def volume_files(edition: Edition, volume: Volume) -> dict[str, str]:
    """The files of a volume, by path relative to the edition's
    directory."""
    check_file_names(volume)
    numbered = is_numbered(edition)
    chapters = {
        f"{volume.key}/{path}": text
        for chapter in volume.chapters
        for path, text in chapter_files(chapter, numbered).items()
    }
    figures = {
        f"{volume.key}/{FIGURES_DIR}/{block.name}": block.svg + "\n"
        for chapter in volume.chapters
        for _, block in block_paths(chapter.blocks)
        if isinstance(block, Figure)
    }
    return {
        f"{volume.key}/{ENTRY_FILE}": emit_volume_entry(edition, volume),
        f"{volume.key}/{VOLUME_FILE}": emit_volume(volume),
        **chapters,
        **figures,
    }


def edition_files(edition: Edition, cover: Path) -> dict[str, str]:
    """Every file of an edition, by path relative to its directory."""
    return {
        ENTRY_FILE: emit_edition(edition),
        COVER_FILE: cover.read_text(encoding="utf-8"),
        **{
            path: text
            for volume in edition.volumes
            for path, text in volume_files(edition, volume).items()
        },
    }


def stale_files(
    directory: Path, files: Mapping[str, str], volumes: tuple[str, ...]
) -> tuple[str, ...]:
    """The generated files inside the volumes' directories that are not
    among the files of this run."""
    return tuple(
        sorted(
            path
            for volume in volumes
            for file in (directory / volume).rglob("*")
            if file.is_file()
            and file.name.endswith(GENERATED_SUFFIXES)
            and (path := file.relative_to(directory).as_posix()) not in files
        )
    )


def write_files(
    directory: Path, files: Mapping[str, str], volumes: tuple[str, ...]
) -> tuple[str, ...]:
    """Writes the files under a directory and removes the stale generated
    files of the volumes (``stale_files``); returns the paths removed."""
    for path, text in sorted(files.items()):
        file = directory / path
        file.parent.mkdir(parents=True, exist_ok=True)
        if not file.exists() or file.read_text(encoding="utf-8") != text:
            file.write_text(text, encoding="utf-8")
    stale = stale_files(directory, files, volumes)
    for path in stale:
        (directory / path).unlink()
    for volume in volumes:
        for folder in sorted((directory / volume).rglob("*"), reverse=True):
            if folder.is_dir() and not any(folder.iterdir()):
                folder.rmdir()
    return stale


# --- Numbers ---


def next_numbers(numbers: tuple[int, ...], level: int) -> tuple[int, ...]:
    """The numbers of the next heading of a level, as Typst counts them."""
    kept = (numbers + (0,) * level)[:level]
    return (*kept[:-1], kept[-1] + 1)


def numbering_differences(edition: Edition) -> tuple[str, ...]:
    """The headings whose number in the books differs from the number that
    Typst will give them (``edition(numbered: true)``: every heading of a
    numbered chapter, counted per volume; none in an unnumbered one)."""
    if not is_numbered(edition):
        return ()
    differences: list[str] = []
    for volume in edition.volumes:
        numbers: tuple[int, ...] = ()
        for chapter in volume.chapters:
            numbered = bool(chapter.blocks[0].number)
            headings = tuple(
                block
                for _, block in block_paths(chapter.blocks)
                if isinstance(block, Heading)
            )
            for heading in headings:
                if numbered:
                    numbers = next_numbers(numbers, heading.level)
                expected = (
                    "".join(f"{n}." for n in numbers) if numbered else ""
                )
                if heading.number != expected:
                    differences.append(
                        f"{volume.key}/{chapter.name} {heading.anchor}: "
                        f"{heading.number!r}, Typst {expected!r}"
                    )
    return tuple(differences)


# --- Statistics ---


def edition_statistics(edition: Edition) -> dict[str, int]:
    """Counts of the chapters, blocks, code blocks and code links of an
    edition."""
    chapters = tuple(c for v in edition.volumes for c in v.chapters)
    blocks = tuple(
        block for c in chapters for _, block in block_paths(c.blocks)
    )
    code = tuple(block for block in blocks if isinstance(block, CodeBlock))
    kinds = Counter(f"blocks ({type(block).__name__})" for block in blocks)
    languages = Counter(
        f"code blocks ({block.language or 'plain'}"
        + (", linked)" if block.spans else ")")
        for block in code
    )
    spans = Counter(
        f"code link entries ({'def' if span.anchor else 'ref'})"
        for block in code
        for span in block.spans
    )
    return {
        "chapters": len(chapters),
        "blocks": len(blocks),
        **dict(sorted(kinds.items())),
        **dict(sorted(languages.items())),
        **dict(sorted(spans.items())),
    }


# --- Links ---


@dataclass(frozen=True)
class LinkReport:
    """The links of an edition by kind, and those that lead nowhere."""

    counts: Mapping[str, int]
    dangling: tuple[str, ...]
    anchors: int
    duplicates: tuple[str, ...]


def edition_anchors(edition: Edition) -> Counter[Internal]:
    """Every anchor that the model of an edition defines, counted."""
    return Counter(
        Internal(volume.key, anchor)
        for volume in edition.volumes
        for anchor in (
            volume.title_page.anchor,
            *(
                a
                for chapter in volume.chapters
                for a in chapter_anchors(chapter)
            ),
        )
    )


def chapter_link_kinds(chapter: Chapter) -> Counter[str]:
    """The links of a chapter by kind and place (prose or code)."""
    code = Counter(
        f"code {link_kind(chapter.volume, span.target)}"
        for _, block in block_paths(chapter.blocks)
        if isinstance(block, CodeBlock)
        for span in block.spans
        if span.target
    )
    prose = Counter(
        f"prose {link_kind(chapter.volume, inline.target)}"
        for inline in all_inlines(chapter.blocks)
        if isinstance(inline, Link)
    )
    return code + prose


def link_report(edition: Edition) -> LinkReport:
    """Counts the links of an edition and finds those that lead nowhere."""
    anchors = edition_anchors(edition)
    chapters = tuple(c for v in edition.volumes for c in v.chapters)
    counts = sum((chapter_link_kinds(c) for c in chapters), Counter())
    title_links = Counter(
        f"prose {link_kind(volume.key, inline.target)}"
        for volume in edition.volumes
        for inline in all_inlines((volume.title_page,))
        if isinstance(inline, Link)
    )
    targets = tuple(
        target
        for volume in edition.volumes
        for target in (
            *(t for c in volume.chapters for t in chapter_targets(c)),
            *(
                inline.target
                for inline in all_inlines((volume.title_page,))
                if isinstance(inline, Link)
            ),
        )
    )
    dangling = tuple(
        sorted(
            {
                f"{t.volume}:{t.anchor}"
                for t in targets
                if isinstance(t, Internal) and t not in anchors
            }
        )
    )
    duplicates = tuple(
        sorted(f"{a.volume}:{a.anchor}" for a, n in anchors.items() if n > 1)
    )
    return LinkReport(
        dict(sorted((counts + title_links).items())),
        dangling,
        len(anchors),
        duplicates,
    )

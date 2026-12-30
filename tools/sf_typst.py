# /// script
# requires-python = ">=3.12"
# dependencies = ["lxml"]
# ///
"""Convert the rendered Verso books into Typst manuscripts.

Usage (DIR is any directory outside typst/, see below):
    uv run tools/sf_typst.py --out DIR                  # both editions
    uv run tools/sf_typst.py --out DIR coq              # one edition
    uv run tools/sf_typst.py --out DIR --inventory FILE # also the inventory
    uv run tools/sf_typst.py --out DIR --fidelity       # compare with the HTML
    uv run tools/sf_typst.py --out DIR --typst-html     # compare Typst's HTML
    uv run tools/sf_typst.py --out DIR --share-check    # check that sharing
                                                        # changes no HTML byte
    uv run tools/sf_typst.py --out DIR --share-report   # measure candidates
    uv run tools/sf_typst.py --out DIR --share-review FILE
    uv run tools/sf_typst.py --out DIR --no-share       # a file per chapter

The manuscripts under typst/ are no longer generated: they are edited by
hand (the Lean edition's code is upgraded to Lean v4.37.1 and checked from
the manuscripts by lean/tools/sfl.py, chapters ported from the Coq edition
are added, and the manuscripts carry markers the Verso books do not have).
The converter would overwrite all of that, so it refuses to write into
typst/ (or anywhere inside it); it writes the Verso model's manuscripts to
another directory, for comparisons.  A directory without lib/ gets a copy
of typst/lib/ and the editions' profile.toml, so that the checks that
compile it work.

Reads verso/<edition>/<volume>/_out/verso-press/pages.json (the content of
every page of the built books) and the order and titles of the volumes in
verso-press.toml, and writes DIR/<edition>/ as typst/README.md lays it
out: a file per chapter and its table of code links, a volume file and an
entry file per volume, the edition's entry file, the drawings and the
cover.  Every kind of
element in the pages must be one that the converter knows (see the
inventory), and every internal link must lead to an anchor of the model;
the run fails otherwise.  The Verso manuscripts and verso-press.toml have
been removed (they remain in the git history, commit 88771b8, the
manuscripts under books/), so the converter has nothing to read now.

The chapters of the units in tools/sfko/typst_share_units.py are written
once (typst/common/, typst/lean/common/) and each edition's chapter file
becomes its side of the shared text; every unit, filled with each side,
must give back that edition's chapter exactly, or the run fails.  Sharing
needs the models of both editions, so both are read even when one is
written.

With --fidelity the plain text of every chapter is compared with the text
of its pages in _out/html-multi/; with --typst-html every volume written is
compiled to HTML by Typst (needs typst on PATH; the output directory must
be a Typst root with lib/) and its text is compared with the model; with
--share-check every volume and edition written is compiled to HTML from the
output directory and from a copy of it in which the shared chapters are
files of their own, and the two must be the same bytes.
"""

import argparse
import shutil
import sys
from collections.abc import Mapping
from pathlib import Path

from sfko.typst_book import (
    TYPST_DIR,
    Loaded,
    edition_files,
    edition_statistics,
    link_report,
    load_edition,
    numbering_differences,
    write_files,
)
from sfko.typst_emit import EmitError, chapter_file, emit_chapter, is_numbered
from sfko.typst_fidelity import compare_edition
from sfko.typst_htmlcheck import check_volumes
from sfko.typst_inventory import inventory, inventory_table, unknown_kinds
from sfko.typst_model import Chapter, Edition
from sfko.typst_pages import EDITIONS, edition_entry, read_press_config
from sfko.typst_read import ConversionError
from sfko.typst_share import (
    REPORT_HEADER,
    Profile,
    ShareError,
    markdown_table,
    read_profiles,
    report_rows,
    report_totals,
    share_statistics,
    share_unit,
    sharing_files,
    unit_chapters,
)
from sfko.typst_share_model import SharedChapter, Unit
from sfko.typst_share_review import near_pairs, review_markdown
from sfko.typst_share_units import (
    CANDIDATE_UNITS,
    SHARE_CRITERIA,
    SHARED_DIRECTORIES,
    SHARED_UNITS,
)
from sfko.typst_sharecheck import check_sharing

SHARED_SUFFIX = ".typ"
PROTECTED_MESSAGE = (
    "refusing to write into {out}: the manuscripts under typst/ are edited "
    "by hand now (Lean code upgraded and checked from them, ported "
    "chapters, markers) and the converter would overwrite them; give "
    "--out a directory outside typst/ (see typst/README.md)"
)


def parse_arguments() -> argparse.Namespace:
    """The command line."""
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("editions", nargs="*", metavar="edition")
    parser.add_argument(
        "--out",
        type=Path,
        required=True,
        help="where to write (a directory outside typst/)",
    )
    parser.add_argument("--inventory", type=Path)
    parser.add_argument("--fidelity", action="store_true")
    parser.add_argument("--typst-html", action="store_true")
    parser.add_argument("--no-share", action="store_true")
    parser.add_argument("--share-check", action="store_true")
    parser.add_argument("--share-report", action="store_true")
    parser.add_argument("--share-review", type=Path)
    return parser.parse_args()


def protected(out: Path) -> bool:
    """Whether a directory is the repository's typst/ or inside it."""
    return out.resolve().is_relative_to(TYPST_DIR.resolve())


def seed_root(out: Path, keys: tuple[str, ...]) -> None:
    """Makes a fresh output directory a Typst root: a copy of the library
    and of the editions' profiles, unless it has its own."""
    if not (out / "lib").exists():
        shutil.copytree(TYPST_DIR / "lib", out / "lib")
    for key in keys:
        profile = out / key / "profile.toml"
        if not profile.exists():
            profile.parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(TYPST_DIR / key / "profile.toml", profile)


def check_edition(key: str, loaded: Loaded) -> None:
    """Fails on dangling links, anchors defined twice and heading numbers
    that Typst would not give."""
    report = link_report(loaded.edition)
    if report.dangling or report.duplicates:
        raise ConversionError(
            f"{key}: links to no anchor {report.dangling[:10]}, "
            f"anchors defined twice {report.duplicates[:10]}"
        )
    numbers = numbering_differences(loaded.edition)
    if numbers:
        raise ConversionError(f"{key}: heading numbers differ {numbers[:10]}")


def print_edition(
    key: str, loaded: Loaded, written: int, removed: tuple, out: Path
) -> None:
    """The summary of an edition written."""
    report = link_report(loaded.edition)
    chapters = sum(len(v.chapters) for v in loaded.edition.volumes)
    print(
        f"{key}: {len(loaded.edition.volumes)} volumes, {chapters} chapters, "
        f"{written} files written to {out / key}"
        + (f", {len(removed)} stale files removed" if removed else "")
    )
    print(f"  anchors: {report.anchors}")
    for kind, count in edition_statistics(loaded.edition).items():
        print(f"  {kind}: {count}")
    for kind, count in report.counts.items():
        print(f"  links ({kind}): {count}")


def check_fidelity(loaded: Loaded) -> None:
    """Compares the text of every chapter with the books' pages."""
    differences = compare_edition(loaded)
    for difference in differences:
        print(f"  fidelity: {difference}")
    print(f"  fidelity: {len(differences)} chapters differ")


def check_typst_html(loaded: Loaded, out: Path) -> None:
    """Compiles every volume to HTML and compares its text with the
    model."""
    differences, diagnostics = check_volumes(out, loaded.edition.volumes)
    for line in sorted(set(diagnostics)):
        print(f"  typst html: {diagnostics.count(line)}x {line}")
    for difference in differences:
        print(f"  typst html: {difference}")
    print(f"  typst html: {len(differences)} differences")


def share(
    units: tuple[Unit, ...],
    editions: Mapping[str, Edition],
    profiles: Mapping[str, Profile],
) -> tuple[tuple[SharedChapter, tuple[Chapter, ...]], ...]:
    """The units shared (and checked), with their instances' chapters."""
    return tuple(
        (share_unit(unit, editions, profiles), unit_chapters(unit, editions))
        for unit in units
    )


def whole_chapters(
    shared: tuple[tuple[SharedChapter, tuple[Chapter, ...]], ...],
    editions: Mapping[str, Edition],
) -> dict[str, str]:
    """The shared chapters as files of their own, by path from the root."""
    return {
        f"{side.instance.edition}/{side.instance.volume}/"
        f"{chapter_file(chapter)}": emit_chapter(
            chapter, is_numbered(editions[side.instance.edition])
        )
        for text, chapters in shared
        for side, chapter in zip(text.sides, chapters, strict=True)
    }


def stale_shared(out: Path, files: Mapping[str, str]) -> tuple[str, ...]:
    """The shared texts under the shared directories not written now."""
    return tuple(
        sorted(
            path
            for directory in SHARED_DIRECTORIES
            for file in (out / directory).rglob(f"*{SHARED_SUFFIX}")
            if (path := file.relative_to(out).as_posix()) not in files
        )
    )


def write_shared(out: Path, files: Mapping[str, str]) -> None:
    """Writes the shared texts."""
    for path, text in sorted(files.items()):
        file = out / path
        file.parent.mkdir(parents=True, exist_ok=True)
        if not file.exists() or file.read_text(encoding="utf-8") != text:
            file.write_text(text, encoding="utf-8")


def remove_stale_shared(out: Path, files: Mapping[str, str]) -> int:
    """Removes the shared texts that no unit has now (when every edition
    is written); returns how many."""
    stale = stale_shared(out, files)
    for path in stale:
        (out / path).unlink()
    return len(stale)


def report_sharing(
    editions: Mapping[str, Edition], profiles: Mapping[str, Profile]
) -> None:
    """Measures every candidate unit and prints the table."""
    measured = tuple(
        (
            unit,
            share_statistics(*pair),
            unit in SHARED_UNITS,
        )
        for unit, pair in zip(
            CANDIDATE_UNITS,
            share(CANDIDATE_UNITS, editions, profiles),
            strict=True,
        )
    )
    print(f"sharing: criteria: {SHARE_CRITERIA}")
    print(markdown_table(REPORT_HEADER, report_rows(measured)))
    for line in report_totals(measured, editions):
        print(f"sharing: {line}")


def review_sharing(
    file: Path,
    editions: Mapping[str, Edition],
    profiles: Mapping[str, Profile],
) -> None:
    """Writes the list of near-identical paragraphs of every candidate."""
    names = tuple(profile.name for profile in profiles.values())
    units = tuple(
        (unit, near_pairs(unit, names))
        for unit, _ in share(CANDIDATE_UNITS, editions, profiles)
    )
    file.write_text(review_markdown(units), encoding="utf-8")
    count = sum(len(pairs) for _, pairs in units)
    print(f"sharing: {count} near-identical pairs listed in {file}")


def run(arguments: argparse.Namespace, keys: tuple[str, ...]) -> tuple:
    """Converts the editions; returns their books."""
    out = arguments.out
    sharing = not arguments.no_share
    seed_root(out, EDITIONS if sharing else keys)
    loaded = {
        key: load_edition(key) for key in (EDITIONS if sharing else keys)
    }
    for key in keys:
        check_edition(key, loaded[key])
    editions = {key: entry.edition for key, entry in loaded.items()}
    profiles = (
        read_profiles((out, TYPST_DIR), tuple(editions)) if sharing else {}
    )
    units = tuple(
        unit
        for unit in SHARED_UNITS
        if sharing and any(i.edition in keys for i in unit.instances)
    )
    shared = share(units, editions, profiles)
    shared_files = sharing_files(shared, editions)
    common = {
        path: text
        for path, text in shared_files.items()
        if path.startswith(SHARED_DIRECTORIES)
    }
    # The shared texts first, so that a build running meanwhile never
    # finds a side without its shared text.
    write_shared(out, common)
    for key in keys:
        cover = edition_entry(key, read_press_config()).cover
        files = {
            **edition_files(editions[key], cover),
            **{
                path.removeprefix(f"{key}/"): text
                for path, text in shared_files.items()
                if path.startswith(f"{key}/") and path not in common
            },
        }
        volumes = tuple(volume.key for volume in editions[key].volumes)
        removed = write_files(out / key, files, volumes)
        print_edition(key, loaded[key], len(files), removed, out)
    stale = (
        remove_stale_shared(out, common) if set(keys) == set(EDITIONS) else 0
    )
    if sharing:
        print(
            f"sharing: {len(shared)} units, {len(common)} shared texts "
            f"written" + (f", {stale} stale removed" if stale else "")
        )
    for key in keys:
        if arguments.fidelity or arguments.typst_html:
            print(f"{key}:")
        if arguments.fidelity:
            check_fidelity(loaded[key])
        if arguments.typst_html:
            check_typst_html(loaded[key], out)
    if arguments.share_check:
        targets = tuple(
            (key, volume)
            for key in keys
            for volume in ("", *(v.key for v in editions[key].volumes))
        )
        differences = check_sharing(
            out, whole_chapters(shared, editions), targets
        )
        for difference in differences:
            print(f"  share check: {difference}")
        print(
            f"sharing: {len(targets)} HTML builds compared, "
            f"{len(differences)} differ"
        )
    if arguments.share_report:
        report_sharing(editions, profiles)
    if arguments.share_review:
        review_sharing(arguments.share_review, editions, profiles)
    return tuple(book for key in keys for book in loaded[key].books)


def main() -> int:
    """Runs the conversion."""
    arguments = parse_arguments()
    keys = tuple(arguments.editions) or EDITIONS
    if not set(keys) <= set(EDITIONS):
        print(f"error: editions are {', '.join(EDITIONS)}", file=sys.stderr)
        return 2
    if protected(arguments.out):
        print(
            "error: " + PROTECTED_MESSAGE.format(out=arguments.out),
            file=sys.stderr,
        )
        return 2
    try:
        books = run(arguments, keys)
    except (ConversionError, EmitError, ShareError) as error:
        print(f"error: {error}", file=sys.stderr)
        return 1
    entries = inventory(books)
    unknown = unknown_kinds(entries)
    if arguments.inventory:
        arguments.inventory.write_text(inventory_table(entries))
    for entry in unknown:
        print(
            f"error: unknown element {entry.kind.describe()} "
            f"({entry.count}x, first at {entry.example})",
            file=sys.stderr,
        )
    return 1 if unknown else 0


if __name__ == "__main__":
    sys.exit(main())

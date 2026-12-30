"""Gather the release assets of the two editions into _typst/release/.

    uv run tools/sf_release.py --repo-url URL --commit SHA

It reads what the release workflow builds before it:

    _typst/<edition>/book.pdf, site/   sf_typst_build.py (pdf, bundle)
    _typst/dist/<book>.epub            typst-press (typst-press.toml)
    _typst/markdown/<edition>/         typst-press

and writes, for each edition (<book> is software-foundations-ko-<edition>):

    <book>.epub            the EPUB 3 book
    <book>.pdf             the PDF
    <book>-html.zip        the bundle, a static HTML site, in <book>-html/
    <book>-markdown.zip    the GitHub Markdown, in <book>-markdown/

and notes.md, the release notes from .github/release-notes.md, whose
placeholders are $repo_url, $commit, $short_commit and $files.  The zips
are reproducible: sorted entries, fixed permissions, and the time of
SOURCE_DATE_EPOCH (1980-01-01 if unset).  The exit status is 1 if an input
is missing.
"""

import argparse
import os
import shutil
import string
import sys
import time
import zipfile
from collections.abc import Iterable
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
BUILD_ROOT = ROOT / "_typst"
OUTPUT = BUILD_ROOT / "release"
NOTES_TEMPLATE = ROOT / ".github" / "release-notes.md"
NOTES = "notes.md"
EDITIONS = ("coq", "lean")
BOOK_PREFIX = "software-foundations-ko-"
# Files of a directory that do not go into its zip: typst-press's marker.
SKIPPED_NAMES = frozenset((".typst-press",))
ZIP_EPOCH = 315532800  # 1980-01-01, the earliest time a zip can hold
FILE_MODE = 0o644 << 16
SHORT_COMMIT = 7
DESCRIPTIONS = (
    (".epub", "EPUB 3"),
    (".pdf", "PDF"),
    ("-html.zip", "정적 HTML 사이트 / static HTML site"),
    ("-markdown.zip", "GitHub Markdown"),
)


def book(edition: str) -> str:
    return BOOK_PREFIX + edition


def copies(edition: str) -> tuple[tuple[Path, str], ...]:
    """The files copied as they are, with their asset names."""
    return (
        (
            BUILD_ROOT / "dist" / f"{book(edition)}.epub",
            f"{book(edition)}.epub",
        ),
        (BUILD_ROOT / edition / "book.pdf", f"{book(edition)}.pdf"),
    )


def archives(edition: str) -> tuple[tuple[Path, str], ...]:
    """The directories zipped, with their asset names."""
    return (
        (BUILD_ROOT / edition / "site", f"{book(edition)}-html.zip"),
        (BUILD_ROOT / "markdown" / edition, f"{book(edition)}-markdown.zip"),
    )


def asset_names() -> tuple[str, ...]:
    return tuple(
        name
        for edition in EDITIONS
        for _, name in copies(edition) + archives(edition)
    )


def missing_inputs() -> tuple[Path, ...]:
    files = tuple(p for e in EDITIONS for p, _ in copies(e) if not p.is_file())
    dirs = tuple(p for e in EDITIONS for p, _ in archives(e) if not p.is_dir())
    return (
        files + dirs + (() if NOTES_TEMPLATE.is_file() else (NOTES_TEMPLATE,))
    )


def zip_time() -> tuple[int, int, int, int, int, int]:
    epoch = max(int(os.environ.get("SOURCE_DATE_EPOCH", ZIP_EPOCH)), ZIP_EPOCH)
    return time.gmtime(epoch)[:6]


def members(directory: Path) -> tuple[Path, ...]:
    return tuple(
        sorted(
            (
                p
                for p in directory.rglob("*")
                if p.is_file() and p.name not in SKIPPED_NAMES
            ),
            key=lambda p: p.relative_to(directory).as_posix(),
        )
    )


def write_zip(directory: Path, target: Path) -> None:
    top = target.name.removesuffix(".zip")
    stamp = zip_time()
    with zipfile.ZipFile(target, "w", zipfile.ZIP_DEFLATED) as archive:
        for path in members(directory):
            info = zipfile.ZipInfo(
                f"{top}/{path.relative_to(directory).as_posix()}", stamp
            )
            info.external_attr = FILE_MODE
            info.compress_type = zipfile.ZIP_DEFLATED
            archive.writestr(info, path.read_bytes())


def file_lines(names: Iterable[str]) -> str:
    return "\n".join(
        f"- `{name}`: {next(d for s, d in DESCRIPTIONS if name.endswith(s))}"
        for name in names
    )


def notes(repo_url: str, commit: str) -> str:
    template = string.Template(NOTES_TEMPLATE.read_text(encoding="utf-8"))
    return template.substitute(
        repo_url=repo_url.rstrip("/"),
        commit=commit,
        short_commit=commit[:SHORT_COMMIT],
        files=file_lines(asset_names()),
    )


def gather(repo_url: str, commit: str) -> tuple[Path, ...]:
    shutil.rmtree(OUTPUT, ignore_errors=True)
    OUTPUT.mkdir(parents=True)
    for edition in EDITIONS:
        for source, name in copies(edition):
            shutil.copyfile(source, OUTPUT / name)
        for source, name in archives(edition):
            write_zip(source, OUTPUT / name)
    (OUTPUT / NOTES).write_text(notes(repo_url, commit), encoding="utf-8")
    return tuple(OUTPUT / name for name in asset_names() + (NOTES,))


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Gather the release assets into _typst/release/."
    )
    parser.add_argument("--repo-url", required=True, help="repository URL")
    parser.add_argument("--commit", required=True, help="the books' commit")
    args = parser.parse_args()
    missing = missing_inputs()
    if missing:
        print("missing: " + ", ".join(map(str, missing)), file=sys.stderr)
        return 1
    for path in gather(args.repo_url, args.commit):
        print(f"{path.stat().st_size:>10}  {path.relative_to(ROOT)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())

# /// script
# requires-python = ">=3.12"
# dependencies = ["lxml"]
# ///
"""Generate the Verso books (books/<volume>/) from the translation.

Usage:
    uv run tools/sf_verso.py                 # every volume
    uv run tools/sf_verso.py secf plf        # selected volumes
    uv run tools/sf_verso.py --check secf    # compare with books/ on disk

Reads work/<volume>/<chapter>/ (skeleton, segments, ko/), the original
pages in original/<volume>/ (identifier links of the code, authors,
versions, licence) and images/<volume>/roadmap.svg, and writes
books/<volume>/ and verso-press.toml.  Every run also checks that no
segment, word or code link was lost, and that the covers that
verso-press.toml names are in books/: cover.svg in books/<volume>/ and
books/, each holding its photograph and referring to no other file.  The
covers are kept by hand and never written or removed here.  With --check
nothing is written and the files on disk must equal what would be
generated.
"""

import sys

from sfko.build_chapter import TranslationError
from sfko.common import ROOT_DIR, VOLUMES
from sfko.verso_book import (
    BOOKS_DIR,
    Book,
    book_files,
    cover_paths,
    cover_problems,
    press_config,
    write_book,
)
from sfko.verso_check import ChapterReport, check_book
from sfko.verso_code import ConversionError

CHECK_FLAG = "--check"
PRESS_CONFIG = ROOT_DIR / "verso-press.toml"


def stale_files(book: Book) -> tuple[str, ...]:
    directory = BOOKS_DIR / book.volume
    return tuple(
        path
        for path, data in book.files.items()
        if not (directory / path).exists()
        or (directory / path).read_bytes() != data
    )


def report(volume: str, reports: tuple[ChapterReport, ...]) -> bool:
    ok = True
    for chapter in reports:
        for problem in chapter.problems:
            ok = False
            print(f"  LOSS {volume}/{chapter.chapter}: {problem}")
        for note in chapter.notes:
            print(f"  note {note}")
    refs = sum(r.refs for r in reports)
    upstream_refs = sum(r.upstream_refs for r in reports)
    defs = sum(r.defs for r in reports)
    upstream_defs = sum(r.upstream_defs for r in reports)
    repeated = sum(r.repeated_defs for r in reports)
    upstream_repeated = sum(r.upstream_repeated_defs for r in reports)
    dangling = sum(r.dangling for r in reports)
    print(
        f"  {volume}: {len(reports)}장, 코드 링크 {refs}/{upstream_refs} "
        f"(원문에 앵커가 없어 장 첫머리로 가는 링크 {dangling}), "
        f"정의 앵커 {defs}/{upstream_defs - upstream_repeated} "
        f"(원문 {upstream_defs}개 중 앞의 것과 id가 겹쳐 뺀 "
        f"{repeated}/{upstream_repeated}개)"
    )
    if (
        refs != upstream_refs
        or defs + repeated != upstream_defs
        or repeated != upstream_repeated
    ):
        ok = False
        print(f"  LOSS {volume}: 원문과 코드 링크 수가 다릅니다")
    return ok


def run(volume: str, check_only: bool) -> bool:
    try:
        book = book_files(volume)
    except (TranslationError, ConversionError) as error:
        print(f"FAILED: {volume}\n{error}")
        return False
    ok = report(volume, check_book(book))
    if check_only:
        stale = stale_files(book)
        for path in stale:
            print(f"  DIFFERS books/{volume}/{path}")
        ok = ok and not stale
    else:
        directory = write_book(book)
        written = directory.relative_to(ROOT_DIR)
        print(f"  wrote {written}/ ({len(book.files)} files)")
    print(f"{'OK' if ok else 'FAILED'}: {volume}")
    return ok


def covers_present() -> bool:
    """Whether every cover of verso-press.toml can be used; says why
    not."""
    problems = tuple(
        problem for path in cover_paths() for problem in cover_problems(path)
    )
    for problem in problems:
        print(f"COVER {problem}")
    return not problems


def main(argv: list[str]) -> int:
    check_only = CHECK_FLAG in argv
    names = [arg for arg in argv if arg != CHECK_FLAG]
    volumes = names or [volume.key for volume in VOLUMES]
    results = [run(volume, check_only) for volume in volumes]
    config = press_config().encode("utf-8")
    if check_only:
        same = PRESS_CONFIG.exists() and PRESS_CONFIG.read_bytes() == config
        results.append(same)
        if not same:
            print(f"DIFFERS {PRESS_CONFIG.relative_to(ROOT_DIR)}")
    else:
        PRESS_CONFIG.write_bytes(config)
    results.append(covers_present())
    return 0 if all(results) else 1


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))

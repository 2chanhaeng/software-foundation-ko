# /// script
# requires-python = ">=3.12"
# dependencies = ["lxml"]
# ///
"""Generate the Verso books of the Coq edition (books/coq/<volume>/) from
the translation.

Usage:
    uv run tools/sf_verso.py                 # every volume
    uv run tools/sf_verso.py secf plf        # selected volumes
    uv run tools/sf_verso.py --check secf    # compare with books/coq/

Reads work/<volume>/<chapter>/ (skeleton, segments, ko/), the original
pages in original/<volume>/ (identifier links of the code, authors,
versions, licence) and images/<volume>/roadmap.svg, and writes
books/coq/<volume>/.  Every run also checks that no segment, word or code
link was lost; that the covers in books/coq/ (cover.svg in
books/coq/<volume>/ and books/coq/) hold their photographs and refer to no
other file; and that verso-press.toml publishes books/coq/ as one volume,
in the order of the volumes and with the cover books/coq/cover.svg.  The
covers and verso-press.toml, which also publishes the Lean edition, are
kept by hand and never written here.  With --check nothing is written and
the files on disk must equal what would be generated.
"""

import sys
import tomllib

from sfko.build_chapter import TranslationError
from sfko.common import ROOT_DIR, VOLUMES
from sfko.verso_book import (
    BOOKS_DIR,
    PRESS_CONFIG,
    Book,
    book_files,
    cover_paths,
    cover_problems,
    press_problems,
    write_book,
)
from sfko.verso_check import ChapterReport, check_book
from sfko.verso_code import ConversionError

CHECK_FLAG = "--check"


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
        directory = (BOOKS_DIR / volume).relative_to(ROOT_DIR)
        for path in stale:
            print(f"  DIFFERS {directory.as_posix()}/{path}")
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


def press_configured() -> bool:
    """Whether verso-press.toml publishes the books as one volume; says
    why not."""
    try:
        config = tomllib.loads(PRESS_CONFIG.read_text(encoding="utf-8"))
    except (OSError, tomllib.TOMLDecodeError) as error:
        problems = (str(error),)
    else:
        problems = press_problems(config)
    for problem in problems:
        print(f"PRESS {PRESS_CONFIG.relative_to(ROOT_DIR)}: {problem}")
    return not problems


def main(argv: list[str]) -> int:
    check_only = CHECK_FLAG in argv
    names = tuple(arg for arg in argv if arg != CHECK_FLAG)
    volumes = names or tuple(volume.key for volume in VOLUMES)
    results = tuple(run(volume, check_only) for volume in volumes)
    checks = (press_configured(), covers_present())
    return 0 if all((*results, *checks)) else 1


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))

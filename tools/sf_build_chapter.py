# /// script
# requires-python = ">=3.12"
# dependencies = ["lxml"]
# ///
"""Validate chapter translations and build standalone chapter EPUBs.

Usage:
    uv run tools/sf_build_chapter.py                  # every chapter
    uv run tools/sf_build_chapter.py lf               # one volume
    uv run tools/sf_build_chapter.py lf Basics Imp    # selected chapters

Reads work/<volume>/<chapter>/ko/*.xml and writes
build/chapters/<volume>/<chapter>.epub.  Exits with status 1 and a list
of problems when a translation is incomplete or malformed.  Warnings are
listed in full only when a single chapter is built.
"""

import sys

from sfko.build_chapter import TranslationError, build_chapter
from sfko.common import ROOT_DIR
from sfko.volume import chapter_targets


def build_one(volume: str, chapter: str, verbose: bool) -> bool:
    try:
        path, warnings = build_chapter(volume, chapter)
    except TranslationError as error:
        problems = str(error).split("\n")
        print(f"FAILED: {volume}/{chapter} — 문제 {len(problems)}건")
        print("\n".join(problems))
        return False
    if verbose:
        for warning in warnings:
            print(f"WARNING: {warning}")
    print(f"OK: {path.relative_to(ROOT_DIR)} (경고 {len(warnings)}건)")
    return True


def main(argv: list[str]) -> int:
    targets = chapter_targets(argv)
    verbose = len(targets) == 1
    failed = sum(
        not build_one(volume, chapter, verbose) for volume, chapter in targets
    )
    if len(targets) > 1:
        print(f"{len(targets) - failed}/{len(targets)} 장 빌드 성공")
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))

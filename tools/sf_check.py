# /// script
# requires-python = ">=3.12"
# dependencies = ["lxml"]
# ///
"""Structurally check EPUB files (well-formedness, manifest, links, no DRM).

Usage:
    uv run tools/sf_check.py                     # dist/*.epub and all chapters
    uv run tools/sf_check.py path/to/book.epub …

This is a quick self-check, not a replacement for W3C epubcheck.
"""

import sys
from pathlib import Path

from sfko.check import MAX_REPORTED, check_epub
from sfko.common import CHAPTER_EPUB_DIR, DIST_DIR


def main(argv: list[str]) -> int:
    paths = tuple(Path(arg) for arg in argv) or (
        *sorted(DIST_DIR.glob("*.epub")),
        *sorted(CHAPTER_EPUB_DIR.glob("*/*.epub")),
    )
    failed = 0
    for path in paths:
        problems = check_epub(path)
        failed += bool(problems)
        if problems:
            print(f"FAILED {path}: 문제 {len(problems)}건")
            print("\n".join(f"  {p}" for p in problems[:MAX_REPORTED]))
    print(f"{len(paths) - failed}/{len(paths)} 개 EPUB 이상 없음")
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))

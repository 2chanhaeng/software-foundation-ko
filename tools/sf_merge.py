# /// script
# requires-python = ">=3.12"
# dependencies = ["lxml"]
# ///
"""Mechanically merge the per-chapter EPUBs into the final books.

Usage:
    uv run tools/sf_merge.py                # 7 volumes + the all-in-one
    uv run tools/sf_merge.py lf plf         # selected volumes only
    uv run tools/sf_merge.py all            # only the all-in-one edition
    uv run tools/sf_merge.py --allow-missing ...   # skip unbuilt chapters

Reads build/chapters/<volume>/<chapter>.epub and writes dist/*.epub.
The chapter order, authors and versions come from the original
toc.html / index.html of each volume.
"""

import sys

from sfko.common import ROOT_DIR, VOLUMES
from sfko.merge import ALL_KEY, MissingChapters, merge_series, merge_volume

ALLOW_MISSING_FLAG = "--allow-missing"


def main(argv: list[str]) -> int:
    allow_missing = ALLOW_MISSING_FLAG in argv
    names = tuple(arg for arg in argv if arg != ALLOW_MISSING_FLAG)
    targets = names or (*(volume.key for volume in VOLUMES), ALL_KEY)
    try:
        for target in targets:
            path = (
                merge_series(allow_missing)
                if target == ALL_KEY
                else merge_volume(target, allow_missing)
            )
            size = path.stat().st_size / 1_000_000
            print(f"{path.relative_to(ROOT_DIR)}\t{size:.1f} MB")
    except MissingChapters as error:
        print(f"FAILED: {error}")
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))

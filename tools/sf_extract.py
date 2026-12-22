# /// script
# requires-python = ">=3.12"
# dependencies = ["lxml"]
# ///
"""Extract translatable segments from the original chapter pages.

Usage:
    uv run tools/sf_extract.py                 # every chapter of every volume
    uv run tools/sf_extract.py lf              # one volume
    uv run tools/sf_extract.py lf Basics Imp   # selected chapters

Writes work/<volume>/<chapter>/{skeleton.xml,segments.json,src/NNN.xml}.
Existing translations in work/<volume>/<chapter>/ko/ are left untouched.
"""

import sys

from sfko.extract import extract_chapter
from sfko.volume import chapter_targets

REPORT_KEYS = ("manual", "auto", "chunks", "src_chars")


def main(argv: list[str]) -> None:
    print("chapter", *REPORT_KEYS, "other", sep="\t")
    for volume, chapter in chapter_targets(argv):
        stats = extract_chapter(volume, chapter)
        other = {k: v for k, v in stats.items() if k not in REPORT_KEYS}
        print(
            f"{volume}/{chapter}",
            *(stats[key] for key in REPORT_KEYS),
            other or "",
            sep="\t",
        )


if __name__ == "__main__":
    main(sys.argv[1:])

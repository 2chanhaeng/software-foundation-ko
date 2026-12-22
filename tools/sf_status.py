# /// script
# requires-python = ">=3.12"
# dependencies = ["lxml"]
# ///
"""Show translation progress: per chapter, segments done and EPUB built.

Usage:
    uv run tools/sf_status.py [--pending]
"""

import sys

from sfko.build_chapter import read_translations
from sfko.common import VOLUMES, chapter_epub_path, chapter_work_dir, read_json
from sfko.volume import load_volume_info

PENDING_FLAG = "--pending"


def chapter_status(volume: str, chapter: str) -> tuple[int, int, bool]:
    """(translated, to translate, EPUB exists) for one chapter."""
    work_dir = chapter_work_dir(volume, chapter)
    segments = read_json(work_dir / "segments.json")["segments"]
    manual = {seg["id"] for seg in segments if seg["auto"] is None}
    done, _ = read_translations(work_dir / "ko")
    built = chapter_epub_path(volume, chapter).exists()
    return len(manual & set(done)), len(manual), built


def main(argv: list[str]) -> None:
    only_pending = PENDING_FLAG in argv
    rows = tuple(
        (f"{volume.key}/{chapter}", *chapter_status(volume.key, chapter))
        for volume in VOLUMES
        for chapter in load_volume_info(volume.key).chapters
    )
    for name, done, total, built in rows:
        if not only_pending or not built:
            print(f"{name}\t{done}/{total}\t{'epub' if built else '-'}")
    built_count = sum(1 for row in rows if row[3])
    print(f"EPUB {built_count}/{len(rows)} 장 완료")


if __name__ == "__main__":
    main(sys.argv[1:])

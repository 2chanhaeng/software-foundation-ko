# /// script
# requires-python = ">=3.12"
# dependencies = ["lxml"]
# ///
"""Check the code links of built Verso books against the original pages.

Usage:
    uv run tools/sf_verso_verify.py secf        # one or more volumes

Needs books/coq/<volume>/_out/html-multi and html-single, made by
`lake exe <volume> --depth 2 --with-html-single` in books/coq/<volume>/.
Also checks that no id occurs twice on a page.
"""

import sys

from sfko.verso_book import BOOKS_DIR, original_main
from sfko.verso_verify import verify
from sfko.volume import load_volume_info

SHOWN = 20


def main(argv: list[str]) -> int:
    failed = False
    for volume in argv:
        chapters = load_volume_info(volume).chapters
        mains = {
            chapter: original_main(volume, chapter) for chapter in chapters
        }
        result = verify(BOOKS_DIR / volume / "_out", mains)
        problems = (
            *result.not_landing,
            *result.mismatches,
            *result.duplicate_ids,
        )
        failed = failed or bool(problems)
        print(
            f"{volume}: 코드 링크 {result.links}개 "
            f"(원문 {result.upstream}개), "
            f"닿지 않는 링크 {len(result.not_landing)}개, "
            f"원문과 다른 링크 {len(result.mismatches)}개, "
            f"한 쪽에 두 번 나오는 id {len(result.duplicate_ids)}개"
        )
        for problem in problems[:SHOWN]:
            print(f"  {problem}")
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))

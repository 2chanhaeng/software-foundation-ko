"""Tests for the Lean edition's license page, books/lean/_sfl/License.lean.

The page puts upstream's NOTICE and LICENSE into every volume's site, EPUB,
and PDF (Apache License 2.0, section 4 (a) and (d)), so its two code blocks
must stay the same as those files, and every volume must include it.

Run from the project root:
    uv run --with lxml --with pytest pytest tools/tests
"""

import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

from sfko.lean_check import LEAN_BOOK_DIR, VOLUME_DIRS  # noqa: E402

LICENSE_PAGE = LEAN_BOOK_DIR / "_sfl" / "License.lean"
VERBATIM_FILES = ("NOTICE", "LICENSE")
CODE_BLOCK_RE = re.compile(r"^```\n(.*?)^```$", re.MULTILINE | re.DOTALL)
IMPORT_LINE = "import License"
INCLUDE_LINE = "{include License}"


def read(path: Path) -> str:
    return path.read_text(encoding="utf-8")


def test_license_page_carries_notice_and_license_verbatim() -> None:
    blocks = tuple(CODE_BLOCK_RE.findall(read(LICENSE_PAGE)))
    expected = tuple(read(LEAN_BOOK_DIR / name) for name in VERBATIM_FILES)
    assert blocks == expected


def test_every_volume_ends_with_the_license_page() -> None:
    for module, directory in VOLUME_DIRS:
        root = LEAN_BOOK_DIR / directory.split("/")[0] / f"{module}.lean"
        lines = read(root).splitlines()
        assert IMPORT_LINE in lines, root
        assert lines[-1] == INCLUDE_LINE, root
        assert lines.count(INCLUDE_LINE) == 1, root

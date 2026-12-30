"""Tests for tools/sf_release.py, which gathers the release files.

Run from the project root:
    uv run --with lxml --with pytest pytest tools/tests
"""

import sys
import zipfile
from pathlib import Path

import pytest

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

import sf_release  # noqa: E402

REPO_URL = "https://example.org/owner/repo/"
COMMIT = "0123456789abcdef0123456789abcdef01234567"
EPOCH = "1767225600"  # 2026-01-01 00:00:00 UTC


def test_there_are_four_assets_per_edition() -> None:
    names = sf_release.asset_names()
    assert len(names) == len(set(names)) == 4 * len(sf_release.EDITIONS)


def test_the_notes_fill_every_placeholder() -> None:
    text = sf_release.notes(REPO_URL, COMMIT)
    assert "$" not in text
    assert all(f"`{name}`" in text for name in sf_release.asset_names())
    assert (
        "[`0123456`](https://example.org/owner/repo/commit/" + COMMIT + ")"
    ) in text
    assert "https://example.org/owner/repo/issues/new/choose" in text


def test_zips_are_reproducible(
    tmp_path: Path, monkeypatch: pytest.MonkeyPatch
) -> None:
    site = tmp_path / "site"
    (site / "b").mkdir(parents=True)
    (site / "b" / "x.html").write_text("x", encoding="utf-8")
    (site / "a.html").write_text("a", encoding="utf-8")
    (site / ".typst-press").write_text("marker", encoding="utf-8")
    monkeypatch.setenv("SOURCE_DATE_EPOCH", EPOCH)
    first = tmp_path / "one" / "book-html.zip"
    second = tmp_path / "two" / "book-html.zip"
    for target in (first, second):
        target.parent.mkdir()
        sf_release.write_zip(site, target)
    assert first.read_bytes() == second.read_bytes()
    with zipfile.ZipFile(first) as archive:
        assert archive.namelist() == ["book-html/a.html", "book-html/b/x.html"]
        assert archive.getinfo("book-html/a.html").date_time == (
            2026,
            1,
            1,
            0,
            0,
            0,
        )

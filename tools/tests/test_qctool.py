"""Runs the tests of qctool, the QC volume's mutation-testing tool.

qctool is in lean/qctool.

The tests are qctool's own (`lake test` in lean/qctool): its annotation parser,
its command line, and qctool run on a fixture project with a mutant that its
tests kill and one that survives. They need Lake; without it they are skipped.

Run from the project root:
    uv run --with lxml --with pytest pytest tools/tests/test_qctool.py
"""

import os
import shutil
import subprocess
from pathlib import Path

import pytest

QCTOOL_DIR = Path(__file__).resolve().parents[2] / "lean" / "qctool"
ELAN_BIN = Path.home() / ".elan" / "bin"
TIMEOUT_SECONDS = 900
PASSED_LINE = "qctool: all tests passed"


def lake_path() -> str | None:
    search = os.pathsep.join((os.environ.get("PATH", ""), str(ELAN_BIN)))
    return shutil.which("lake", path=search)


@pytest.mark.skipif(lake_path() is None, reason="needs Lake (elan)")
def test_qctool_passes_its_tests() -> None:
    result = subprocess.run(
        (str(lake_path()), "test"),
        cwd=QCTOOL_DIR,
        capture_output=True,
        text=True,
        timeout=TIMEOUT_SECONDS,
        check=False,
    )
    output = result.stdout + result.stderr
    assert result.returncode == 0, output
    assert PASSED_LINE in result.stdout, output

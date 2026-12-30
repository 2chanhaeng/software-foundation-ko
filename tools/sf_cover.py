# /// script
# requires-python = ">=3.12"
# dependencies = ["lxml", "pillow"]
# ///
"""Render every verso/coq/<key>/cover.svg (and verso/coq/cover.svg) into
the cover.jpg beside it.

Usage:
    uv run tools/sf_cover.py

The SVG covers are the sources; the EPUBs and PDFs take a bitmap, which
e-reader libraries want for their thumbnails, so a JPEG rendering of each
cover is kept next to it.  Run this after editing a cover.  It needs
Inkscape on PATH and a Korean font; the background photos are embedded
in the SVGs themselves (as data: URIs), so no other file is read.
"""

import subprocess
import sys
import tempfile
from pathlib import Path

from PIL import Image

from sfko.common import BOOKS_DIR, ROOT_DIR
from sfko.images import COVER_RASTER, COVER_SVG

INKSCAPE = "inkscape"
JPEG_QUALITY = 85


def render(svg: Path, jpeg: Path) -> None:
    with tempfile.TemporaryDirectory() as scratch:
        png = Path(scratch) / "cover.png"
        subprocess.run(
            (
                INKSCAPE,
                str(svg),
                "--export-type=png",
                "--export-background-opacity=1",
                f"--export-filename={png}",
            ),
            check=True,
            capture_output=True,
        )
        with Image.open(png) as image:
            image.convert("RGB").save(
                jpeg, quality=JPEG_QUALITY, optimize=True
            )


def main() -> int:
    covers = sorted(
        (*BOOKS_DIR.glob(f"*/{COVER_SVG}"), *BOOKS_DIR.glob(COVER_SVG))
    )
    for svg in covers:
        jpeg = svg.with_name(COVER_RASTER)
        render(svg, jpeg)
        print(
            f"{jpeg.relative_to(ROOT_DIR)}\t{jpeg.stat().st_size // 1000} KB"
        )
    return 0 if covers else 1


if __name__ == "__main__":
    sys.exit(main())

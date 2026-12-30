"""The check that sharing changes nothing: each volume (and edition)
compiled to HTML by Typst from the Typst root as written, and from a copy
of it in which every shared chapter is a file of its own again, must give
the same bytes."""

import filecmp
import shutil
import tempfile
from collections.abc import Mapping
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

from .typst_htmlcheck import compile_html

JOBS = 4
WHOLE_COPY = "whole"


def compile_both(
    roots: tuple[Path, Path], target: tuple[str, str], out: Path
) -> str | None:
    """Compiles a target from both roots; returns how it differs, or
    none."""
    edition, volume = target
    name = f"{edition}-{volume or 'all'}"
    outputs = tuple(out / f"{name}-{index}.html" for index in range(2))
    for root, output in zip(roots, outputs, strict=True):
        compile_html(root, edition, volume, output)
    if filecmp.cmp(*outputs, shallow=False):
        return None
    return f"{edition}/{volume or '(edition)'}: the HTML differs"


def check_sharing(
    root: Path,
    whole: Mapping[str, str],
    targets: tuple[tuple[str, str], ...],
) -> tuple[str, ...]:
    """Compiles the targets ((edition, volume), volume ``""`` for the
    edition) from the root and from a copy of it with the chapter files of
    ``whole`` (by path from the root) written in place of the sides;
    returns the targets whose HTML differ."""
    with tempfile.TemporaryDirectory() as folder:
        copy = Path(folder) / WHOLE_COPY
        shutil.copytree(root, copy)
        for path, text in whole.items():
            (copy / path).write_text(text, encoding="utf-8")
        with ThreadPoolExecutor(JOBS) as pool:
            results = tuple(
                pool.map(
                    lambda target: compile_both(
                        (root, copy), target, Path(folder)
                    ),
                    targets,
                )
            )
    return tuple(r for r in results if r is not None)

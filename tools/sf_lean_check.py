# /// script
# requires-python = ">=3.12"
# dependencies = []
# ///
"""Check a Korean translation of a Software Foundations in Lean source
against its English original, without building anything.

Usage:
    uv run tools/sf_lean_check.py ORIGINAL TRANSLATED
    uv run tools/sf_lean_check.py --all [UPSTREAM]   # default ../sf-in-lean

Prints one problem per line,
    ERROR ORIGINAL_LINE/TRANSLATED_LINE kind: message
    WARNING ORIGINAL_LINE/TRANSLATED_LINE kind: message
then a one-line summary.  Exit status 1 if there is any ERROR, else 0.
--all checks every chapter of books/lean that exists (LF/X.lean against
books/lean/lf/LF/X.lean, likewise HL and TS, Credits.lean against
books/lean/_sfl/Credits.lean) and prefixes each problem with the file.
It leaves out the volume roots (LF.lean, ...), which the Korean edition
rewrote, and checks HL/Slang.lean, a link to TS/Slang.lean, only as the
latter.
-q leaves out the "untranslated" warnings.
"""

import argparse
import sys
from collections.abc import Sequence
from pathlib import Path

from sfko.lean_check import UPSTREAM_DIR, Problem, chapter_pairs, check_files

MAX_SHOWN = 300
UNTRANSLATED = "untranslated"


def shown(problems: Sequence[Problem], quiet: bool) -> tuple[Problem, ...]:
    return tuple(
        problem
        for problem in problems
        if not (quiet and problem.kind == UNTRANSLATED)
    )


def summary(problems: Sequence[Problem]) -> str:
    errors = sum(problem.severity == "ERROR" for problem in problems)
    warnings = len(problems) - errors
    untranslated = sum(problem.kind == UNTRANSLATED for problem in problems)
    return (
        f"{errors} errors, {warnings} warnings "
        f"({untranslated} probably untranslated)"
    )


def print_problems(problems: Sequence[Problem], prefix: str = "") -> None:
    for problem in problems[:MAX_SHOWN]:
        print(f"{prefix}{problem}")
    if len(problems) > MAX_SHOWN:
        print(f"{prefix}… {len(problems) - MAX_SHOWN} more not shown")


def check_pair(original: Path, translated: Path, quiet: bool) -> int:
    problems = check_files(original, translated)
    print_problems(shown(problems, quiet))
    print(f"{summary(problems)}: {translated} against {original}")
    return 1 if any(p.severity == "ERROR" for p in problems) else 0


def check_all(upstream: Path, quiet: bool) -> int:
    pairs = tuple(
        (original, translated)
        for original, translated in chapter_pairs(upstream)
        if translated.exists()
    )
    results = tuple(
        (translated, check_files(original, translated))
        for original, translated in pairs
    )
    for translated, problems in results:
        print_problems(shown(problems, quiet), f"{translated}: ")
    every = tuple(p for _, problems in results for p in problems)
    failed = sum(
        any(p.severity == "ERROR" for p in problems) for _, problems in results
    )
    print(
        f"{summary(every)} in {len(results)} files "
        f"({failed} with errors) against {upstream}"
    )
    return 1 if failed else 0


def main(argv: Sequence[str]) -> int:
    parser = argparse.ArgumentParser(
        description="Compare a translated Verso source with its original."
    )
    parser.add_argument("files", nargs="*", type=Path)
    parser.add_argument("--all", action="store_true")
    parser.add_argument("-q", "--quiet", action="store_true")
    args = parser.parse_args(argv)
    if args.all and len(args.files) <= 1:
        upstream = args.files[0] if args.files else UPSTREAM_DIR
        return check_all(upstream, args.quiet)
    if len(args.files) != 2:
        parser.error("give ORIGINAL and TRANSLATED, or --all [UPSTREAM]")
    missing = tuple(path for path in args.files if not path.is_file())
    if missing:
        parser.error(f"no such file: {', '.join(map(str, missing))}")
    return check_pair(*args.files, args.quiet)


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))

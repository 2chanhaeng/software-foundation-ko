# /// script
# requires-python = ">=3.12"
# dependencies = []
# ///
"""Compile the Typst editions of the book into _typst/.

Usage:
    uv run tools/sf_typst_build.py [TARGET ...] [--format pdf,html,bundle]
                                   [--fonts auto|macos|noto]
                                   [--text-font CSS] [--code-font CSS]
                                   [--no-local] [--show-fonts]
                                   [--no-pdf-tags] [--jobs N]

A target is a directory under typst/ that holds a main.typ: an edition
(``coq``, ``lean``), one of its volumes (``coq/lf``) or a sample
(``sample/coq``).  Without targets, the editions are built.  The edition
of a target is the nearest directory (the target or one of its parents)
with a profile.toml; its ``key`` goes to Typst as ``--input sf-lang`` and
its path as ``--input sf-edition``.

Outputs, for a target T:

    _typst/T/book.pdf         paged
    _typst/T/book.html        one HTML file (and sf.css beside it)
    _typst/T/bundle/          bundle: one HTML file per chapter, as Typst
                              writes it (what typst-press reads)
    _typst/T/site/            the bundle as a site: figures drawn in
                              currentColor are in their pages
    _typst/T/FORMAT.log       Typst's diagnostics for that format

The site (sfko/typst_figures.py): Typst shows an image as ``<img>``, a
document of its own, where ``currentColor`` is black on any page; in the
site, a figure that draws with it is in the page as ``<svg>``, which the
stylesheet colours black or white with the page's scheme.  A figure in
``currentColor`` that cannot go into the page stays an ``<img>`` with a
warning in the log.

Fonts (typst/lib/fonts.typ, typst/README.md "글꼴"): with ``--fonts auto``
(the default) the PDF takes the candidates of typst/lib/fonts.typ that are
installed, as ``typst fonts`` lists them (with ``TYPST_FONT_PATHS`` and the
other ``TYPST_*`` font variables, which ``typst compile`` reads too); it
fails when a role would have no font with Hangul.  ``macos`` and ``noto``
are fixed sets.  ``[fonts]`` of typst-press.toml, then of
typst-press.local.toml beside it (unless ``--no-local``), then
``--text-font`` and ``--code-font`` name fonts: the PDF puts those that are
installed first, and the HTML site uses them; without them the site names
only generic families.  ``--show-fonts`` prints the fonts and builds
nothing (exit status 1 if ``auto`` cannot choose).

A summary line per build gives its time and its numbers of warnings and
errors.  The exit status is 1 if a build failed.  Needs ``typst`` (0.15 or
later) on PATH; HTML and bundle export are experimental Typst features.
"""

import argparse
import json
import shutil
import subprocess
import sys
import time
import tomllib
from collections.abc import Iterable
from concurrent.futures import ThreadPoolExecutor, as_completed
from dataclasses import dataclass
from pathlib import Path

from sfko.typst_figures import write_site
from sfko.typst_fonts import (
    AUTO,
    FONT_KEYS,
    FontError,
    FontPlan,
    catalog_of,
    describe_plan,
    has_site_fonts,
    installed_families,
    load_fonts,
    needs_installed,
    plan_fonts,
    typst_inputs,
)

ROOT = Path(__file__).resolve().parent.parent
TYPST_ROOT = ROOT / "typst"
OUTPUT_ROOT = ROOT / "_typst"
ENTRY = "main.typ"
PROFILE = "profile.toml"
STYLESHEET = TYPST_ROOT / "lib" / "html" / "sf.css"
DEFAULT_TARGETS = ("coq", "lean")
FORMATS = ("pdf", "html", "bundle")
DEFAULT_FORMATS = ("pdf", "html")
FONT_SETS = ("macos", "noto")
FONT_CHOICES = (AUTO, *FONT_SETS)
FONT_CATALOG = '{ import "/lib/fonts.typ": FONT-CATALOG; FONT-CATALOG }'
SITE_STYLESHEET = (
    '{ import "/lib/fonts.typ": site-stylesheet; str(site-stylesheet()) }'
)
OUTPUT_NAMES = {"pdf": "book.pdf", "html": "book.html", "bundle": "site"}
# Where Typst writes, where that is not the output: the bundle, which
# finish() makes the site of.
TYPST_OUTPUT_NAMES = {**OUTPUT_NAMES, "bundle": "bundle"}
FORMAT_FLAGS = {
    "pdf": (),
    "html": ("--features", "html", "--format", "html"),
    "bundle": ("--features", "html,bundle", "--format", "bundle"),
}
DIAGNOSTIC_PREFIXES = ("warning:", "error:")


@dataclass(frozen=True)
class Edition:
    """The edition a target belongs to."""

    key: str
    directory: str  # absolute in the Typst root, e.g. "/sample/coq"


@dataclass(frozen=True)
class Build:
    """One compilation: a target in one format."""

    target: str
    fmt: str
    edition: Edition
    fonts: tuple[str, ...]  # the --input arguments of the fonts
    site_fonts: bool  # whether the site names fonts
    pdf_tags: bool

    @property
    def output(self) -> Path:
        return OUTPUT_ROOT / self.target / OUTPUT_NAMES[self.fmt]

    @property
    def typst_output(self) -> Path:
        return OUTPUT_ROOT / self.target / TYPST_OUTPUT_NAMES[self.fmt]

    @property
    def log(self) -> Path:
        return OUTPUT_ROOT / self.target / f"{self.fmt}.log"


@dataclass(frozen=True)
class Result:
    """What came of a build."""

    build: Build
    ok: bool
    seconds: float
    warnings: int
    errors: int


def find_edition(target: str) -> Edition:
    """The edition of a target: the nearest directory with a profile."""
    start = TYPST_ROOT / target
    for directory in (start, *start.parents):
        if not directory.is_relative_to(TYPST_ROOT):
            break
        profile = directory / PROFILE
        if profile.is_file():
            key = tomllib.loads(profile.read_text(encoding="utf-8"))["key"]
            relative = directory.relative_to(TYPST_ROOT).as_posix()
            return Edition(key=key, directory="/" + relative)
    raise SystemExit(f"{target}: no {PROFILE} in it or above it")


def command(build: Build) -> tuple[str, ...]:
    """The Typst command line of a build."""
    return (
        "typst",
        "compile",
        "--root",
        str(TYPST_ROOT),
        "--input",
        f"sf-lang={build.edition.key}",
        "--input",
        f"sf-edition={build.edition.directory}",
        *build.fonts,
        "--diagnostic-format",
        "short",
        *FORMAT_FLAGS[build.fmt],
        *(() if build.pdf_tags or build.fmt != "pdf" else ("--no-pdf-tags",)),
        str(TYPST_ROOT / build.target / ENTRY),
        str(build.typst_output),
    )


def count_diagnostics(log: str) -> tuple[int, int]:
    """The numbers of warnings and errors in Typst's short diagnostics."""
    kinds = tuple(
        prefix
        for line in log.splitlines()
        for prefix in DIAGNOSTIC_PREFIXES
        if line.startswith(prefix) or f": {prefix}" in line
    )
    return kinds.count("warning:"), kinds.count("error:")


def prepare(build: Build) -> None:
    """Clears the previous outputs of a build and makes their directory."""
    build.output.parent.mkdir(parents=True, exist_ok=True)
    for output in {build.typst_output, build.output}:
        if output.is_dir():
            shutil.rmtree(output)


def typst_output(*args: str) -> str:
    """What a Typst command prints (stops the script if it fails)."""
    done = subprocess.run(
        ("typst", *args), capture_output=True, text=True, check=False
    )
    if done.returncode != 0:
        raise SystemExit(f"typst {args[0]} failed:\n{done.stderr}")
    return done.stdout


def site_stylesheet(fonts: tuple[str, ...]) -> str:
    """The site's stylesheet with the rules of its fonts, as a bundle
    carries it (typst/lib/fonts.typ)."""
    return json.loads(
        typst_output(
            "eval", "--root", str(TYPST_ROOT), *fonts, SITE_STYLESHEET
        )
    )


def finish(build: Build) -> tuple[str, ...]:
    """Puts the stylesheet next to a one-file HTML output, and makes the
    site of a bundle; its warnings, as Typst's short diagnostics."""
    if build.fmt == "html":
        target = build.output.parent / STYLESHEET.name
        if build.site_fonts:
            target.write_text(site_stylesheet(build.fonts), encoding="utf-8")
        else:
            shutil.copyfile(STYLESHEET, target)
    if build.fmt == "bundle":
        return tuple(
            f"warning: {problem}"
            for problem in write_site(build.typst_output, build.output)
        )
    return ()


def run(build: Build) -> Result:
    """Runs one build, writing its diagnostics to its log."""
    prepare(build)
    started = time.monotonic()
    done = subprocess.run(
        command(build), capture_output=True, text=True, check=False
    )
    ok = done.returncode == 0
    notes = finish(build) if ok else ()
    seconds = time.monotonic() - started
    log = done.stdout + done.stderr + "".join(f"{n}\n" for n in notes)
    build.log.write_text(log, encoding="utf-8")
    warnings, errors = count_diagnostics(log)
    return Result(build, ok, seconds, warnings, errors)


def describe(result: Result) -> str:
    """A summary line of a build."""
    build = result.build
    status = "ok" if result.ok else "FAILED"
    where = build.output.relative_to(ROOT)
    return (
        f"{status:6} {build.target:14} {build.fmt:6} "
        f"{result.seconds:6.1f}s  {result.warnings:3} warnings  "
        f"{result.errors:3} errors  {where}"
    )


def parse_formats(value: str) -> tuple[str, ...]:
    formats = tuple(f.strip() for f in value.split(",") if f.strip())
    unknown = tuple(f for f in formats if f not in FORMATS)
    if unknown:
        raise argparse.ArgumentTypeError(
            f"unknown format(s) {', '.join(unknown)}; "
            f"choose from {', '.join(FORMATS)}"
        )
    return formats


def parse_args(argv: Iterable[str]) -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description="Compile the Typst editions into _typst/."
    )
    parser.add_argument(
        "targets",
        nargs="*",
        default=DEFAULT_TARGETS,
        help="directories under typst/ with a main.typ (default: "
        + ", ".join(DEFAULT_TARGETS)
        + ")",
    )
    parser.add_argument(
        "--format",
        dest="formats",
        type=parse_formats,
        default=DEFAULT_FORMATS,
        help="comma-separated: pdf, html, bundle (default: pdf,html)",
    )
    parser.add_argument(
        "--fonts",
        choices=FONT_CHOICES,
        default=AUTO,
        help="the PDF's fonts: auto (the installed candidates of "
        "typst/lib/fonts.typ, the default) or a fixed set",
    )
    for key in FONT_KEYS:
        parser.add_argument(
            f"--{key}-font",
            metavar="CSS",
            help=f"the {key} font, a CSS font-family value (over [fonts] "
            f"{key} of the configuration; empty: none)",
        )
    parser.add_argument(
        "--no-local",
        dest="local",
        action="store_false",
        help="ignore typst-press.local.toml",
    )
    parser.add_argument(
        "--show-fonts",
        action="store_true",
        help="print the fonts of the builds and build nothing",
    )
    parser.add_argument(
        "--no-pdf-tags",
        dest="pdf_tags",
        action="store_false",
        help="leave out the PDF's accessibility tags (a much smaller file)",
    )
    parser.add_argument(
        "--jobs",
        type=int,
        default=2,
        help="builds run at once (each Typst also uses every core)",
    )
    return parser.parse_args(tuple(argv))


def font_plan(args: argparse.Namespace) -> FontPlan:
    """The fonts of the builds, from the configuration and the command
    line, and what is installed when that matters."""
    try:
        fonts = load_fonts(
            ROOT,
            args.local,
            {key: getattr(args, f"{key}_font") for key in FONT_KEYS},
        )
    except FontError as error:
        raise SystemExit(str(error)) from error
    catalog = catalog_of(
        json.loads(
            typst_output("eval", "--root", str(TYPST_ROOT), FONT_CATALOG)
        )
    )
    installed = (
        installed_families(typst_output("fonts"))
        if needs_installed(args.fonts, fonts)
        else {}
    )
    return plan_fonts(catalog, args.fonts, fonts, installed)


def plan(args: argparse.Namespace, fonts: FontPlan) -> tuple[Build, ...]:
    """Every build asked for, after checking that the targets exist."""
    targets = tuple(t.strip("/") for t in args.targets)
    missing = tuple(
        t for t in targets if not (TYPST_ROOT / t / ENTRY).is_file()
    )
    if missing:
        raise SystemExit(
            "no typst/<target>/main.typ for: " + ", ".join(missing)
        )
    editions = {t: find_edition(t) for t in targets}
    return tuple(
        Build(
            target=t,
            fmt=f,
            edition=editions[t],
            fonts=typst_inputs(fonts),
            site_fonts=has_site_fonts(fonts),
            pdf_tags=args.pdf_tags,
        )
        for t in targets
        for f in args.formats
    )


def main(argv: Iterable[str]) -> int:
    if shutil.which("typst") is None:
        raise SystemExit("typst is not on PATH")
    args = parse_args(argv)
    fonts = font_plan(args)
    for note in fonts.notes:
        print(note, file=sys.stderr, flush=True)
    if args.show_fonts:
        print("\n".join(describe_plan(fonts)), flush=True)
    if fonts.problems:
        raise SystemExit("\n".join(fonts.problems))
    if args.show_fonts:
        return 0
    builds = plan(args, fonts)
    with ThreadPoolExecutor(max_workers=max(1, args.jobs)) as pool:
        futures = tuple(pool.submit(run, b) for b in builds)
        results = tuple(report(f.result()) for f in as_completed(futures))
    return 0 if all(r.ok for r in results) else 1


def report(result: Result) -> Result:
    """Prints the summary line of a finished build."""
    print(describe(result), flush=True)
    return result


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))

"""A whole volume as a Verso book: ``books/coq/<volume>/``.

Every file of the book is computed here, as text, so that the same inputs
always give the same bytes.  ``book_files`` builds them in memory;
``write_book`` puts them on disk and removes the generated files that are
no longer produced.
"""

import copy
import re
from collections import Counter
from collections.abc import Mapping
from dataclasses import dataclass
from functools import cache
from pathlib import Path
from urllib.parse import unquote, urlsplit

import lxml.html
from lxml import etree

from .build_chapter import TranslationError, read_translations, render_all
from .common import (
    BOOKS_DIR,
    ORIGINAL_DIR,
    ROOT_DIR,
    SERIES_TITLE_EN,
    SERIES_TITLE_KO,
    SITE_URL,
    VOLUMES,
    chapter_work_dir,
    read_json,
)
from .extract import MARKER_TAG, repair_source
from .frontmatter import (
    COLOPHON_LABEL,
    LICENSE_NOTE,
    ROADMAP_LABEL,
    TRANSLATION_NOTE,
    translated_contributors,
)
from .images import ROADMAP_SVG, SVG_NS, image_path, svg_title
from .verso_chapter import (
    ROADMAP_TAG,
    ChapterDocument,
    Context,
    Trace,
    VolumeIndex,
    convert_chapter,
    definition_ids,
    prose_anchor_ids,
    prose_anchor_slug,
    read_original,
)
from .verso_code import ConversionError
from .verso_links import Entry, table_text
from .verso_markup import (
    Block,
    CodeBlock,
    Command,
    Heading,
    Link,
    ListBlock,
    Para,
    Quote,
    Role,
    Text,
    blocks_lines,
    inline_line,
    lean_string,
    metadata_lines,
)
from .volume import VolumeInfo, load_volume_info

SUPPORT_DIR = ROOT_DIR / "sfverso"
# The shared package from a book's directory, books/coq/<volume>/
SUPPORT_PATH = "../../../sfverso"
PACKAGES_DIR = f"{SUPPORT_PATH}/.lake/packages"
# verso-press's export step, which writes _out/verso-press/pages.json for
# verso-press to read; sfverso requires its package, verso-press-export
EXPORT_MODULE = "VersoPressExport"
EXPORT_STEP = "VersoPress.Export.step"
FIGURES_DIR = "figures"
MAIN_MODULE = "Main"
LINKS_MODULE = "CoqLinks"
COLOPHON_TAG = "Colophon"
LEAN_SUFFIX = ".lean"
# The Lean module roots, after the logical names of the Coq libraries.
MODULE_ROOTS = {
    "lf": "LF",
    "plf": "PLF",
    "vfa": "VFA",
    "qc": "QC",
    "vc": "VC",
    "slf": "SLF",
    "secf": "SECF",
}
CHAPTER_HEADER = (
    "import VersoManual",
    "import SFVerso",
)
OPENS = ("open Verso.Genre Manual", "open SFVerso")
NUMBER_FALSE = ("number", "false")
SVG_SIZE_ATTRIBUTES = ("width", "height")
COMMENT_KIND = "comment"
DOUBLED_NEWLINES_RE = re.compile(r"\n{2,}")
# verso-press.toml publishes this edition and the Lean edition (books/lean/)
# and is kept by hand; the converter checks only this edition's volume in it
PRESS_CONFIG = ROOT_DIR / "verso-press.toml"
# The covers are kept by hand in books/coq/, not generated: in
# books/coq/<volume>/, and in books/coq/ for all volumes together, the
# drawing cover.svg, which the EPUBs and PDFs take as it is.  Its background
# photograph is inside it, as a data: address, so that the drawing stays
# whole where reading systems draw it as an image (an SVG drawn as an image
# loads no other file).  The converter only checks that they are there and
# use no other file, and that verso-press.toml names the one of all volumes.
COVER_FILE = "cover.svg"
XLINK_HREF = "{http://www.w3.org/1999/xlink}href"
HREF_ATTRIBUTES = ("href", XLINK_HREF, "src")
# Addresses in style sheets: url(...) and @import "..."
CSS_URL_RE = re.compile(r"""url\(\s*(['"]?)([^'")]*)\1\s*\)""")
CSS_IMPORT_RE = re.compile(r"""@import\s+(['"])([^'"]+)\1""")
STYLE_TAG = f"{{{SVG_NS}}}style"
# Addresses that are not other files: places in the SVG and inline data
SELF_CONTAINED_PREFIXES = ("#", "data:")
SELF_CONTAINED_HINT = "a cover must hold its images itself, as data: addresses"
SEPARATING_TAGS = frozenset(
    {
        "p",
        "li",
        "ul",
        "ol",
        "pre",
        "div",
        "table",
        "tr",
        "td",
        "br",
        "hr",
        "h1",
        "h2",
        "h3",
        "h4",
        "h5",
        "h6",
    }
)


@dataclass(frozen=True)
class ChapterResult:
    name: str
    document: ChapterDocument
    trace: Trace
    markers: Counter
    segment_ids: frozenset[int]
    ref_count: int
    def_count: int
    # Definition anchors of the original page that repeat an earlier id
    repeated_def_count: int
    # All text of the filled-in skeleton, for the no-loss check
    source_text: str
    # Comments inside other comments: translated as part of the outer one
    nested_comments: frozenset[int]


@dataclass(frozen=True)
class Book:
    """All files of a book (paths relative to ``books/coq/<volume>``)."""

    volume: str
    files: Mapping[str, bytes]
    chapters: tuple[ChapterResult, ...]


# --------------------------------------------------------------------------
# Inputs
# --------------------------------------------------------------------------


def wrap_markers(main: etree._Element, rendered: dict[int, str]) -> None:
    """Fill each segment marker with its translation, keeping the marker
    as a wrapper so that the conversion can account for it."""
    for mark in list(main.iter(MARKER_TAG)):
        number = int(mark.get("n"))
        fragment = etree.fromstring(f"<x>{rendered.get(number, '')}</x>")
        mark.text = fragment.text
        for child in fragment:
            mark.append(child)


def leading_spaces(text: str) -> str:
    return text[: len(text) - len(text.lstrip(" "))]


def restore_pre_indent(
    segments: list[dict], translations: Mapping[int, str]
) -> dict[int, str]:
    """Give back the indentation of the first line of each ``pre``.

    ``read_translations`` strips every segment, which shifts the first line
    of a figure against the others; the original keeps the indentation.
    """
    pres = {seg["id"]: seg["src"] for seg in segments if seg["kind"] == "pre"}
    return {
        number: (
            leading_spaces(pres[number]) + text
            if number in pres and not text.startswith(" ")
            else text
        )
        for number, text in translations.items()
    }


def single_spaced(comment: str) -> str:
    """A code comment with each line break once again.

    The extraction read every line break of a comment twice, as the
    ``<br/>`` and as the newline that follows it in the coqdoc HTML, so a
    line break became two newlines and a blank line four.
    """
    return DOUBLED_NEWLINES_RE.sub(
        lambda run: "\n" * (len(run.group()) // 2), comment
    )


def undouble_comment_lines(
    segments: list[dict], translations: Mapping[int, str]
) -> dict[int, str]:
    comments = {seg["id"] for seg in segments if seg["kind"] == COMMENT_KIND}
    return {
        number: single_spaced(text) if number in comments else text
        for number, text in translations.items()
    }


def filled_chapter(volume: str, chapter: str) -> tuple[etree._Element, dict]:
    work_dir = chapter_work_dir(volume, chapter)
    data = read_json(work_dir / "segments.json")
    stripped, duplicates = read_translations(work_dir / "ko")
    translations = undouble_comment_lines(
        data["segments"], restore_pre_indent(data["segments"], stripped)
    )
    rendered, errors, _ = render_all(data["segments"], translations)
    if duplicates or errors:
        raise TranslationError("\n".join((*duplicates, *errors)))
    main = etree.fromstring((work_dir / "skeleton.xml").read_bytes())
    wrap_markers(main, rendered)
    return main, data


def original_main(volume: str, chapter: str) -> lxml.html.HtmlElement:
    source = ORIGINAL_DIR / volume / f"{chapter}.html"
    root = lxml.html.fromstring(repair_source(source.read_text("utf-8")))
    return root.get_element_by_id("main")


@cache
def has_roadmap(volume: str) -> bool:
    return image_path(volume, ROADMAP_SVG).exists()


def volume_index(
    info: VolumeInfo,
    mains: Mapping[str, etree._Element],
    originals: Mapping[str, lxml.html.HtmlElement],
) -> VolumeIndex:
    anchors = {
        (chapter, anchor): prose_anchor_slug(chapter, anchor)
        for chapter, main in mains.items()
        for anchor in prose_anchor_ids(main)
    }
    return VolumeIndex(
        volume=info.volume.key,
        chapters=frozenset(info.chapters),
        volumes=frozenset(volume.key for volume in VOLUMES),
        has_roadmap=has_roadmap(info.volume.key),
        prose_anchors=anchors,
        definitions={
            chapter: definition_ids(main)
            for chapter, main in originals.items()
        },
    )


def convert(
    info: VolumeInfo,
    chapter: str,
    main: etree._Element,
    data: dict,
    original: lxml.html.HtmlElement,
    index: VolumeIndex,
) -> ChapterResult:
    trace = Trace()
    where = f"{info.volume.key}/{chapter}"
    source = read_original(original, where)
    ctx = Context(
        volume=info.volume.key,
        chapter=chapter,
        index=index,
        original=source,
        english={seg["id"]: seg["src"] for seg in data["segments"]},
        trace=trace,
        root=etree.ElementTree(main),
    )
    document = convert_chapter(main, ctx)
    return ChapterResult(
        name=chapter,
        document=document,
        trace=trace,
        markers=Counter(int(m.get("n")) for m in main.iter(MARKER_TAG)),
        segment_ids=frozenset(seg["id"] for seg in data["segments"]),
        ref_count=source.ref_count,
        def_count=source.def_count,
        repeated_def_count=source.repeated_def_count,
        source_text=visible_text(main),
        nested_comments=nested_comments(data["segments"]),
    )


def nested_comments(segments: list[dict]) -> frozenset[int]:
    comments = tuple(seg for seg in segments if seg["kind"] == "comment")
    return frozenset(
        inner["id"]
        for inner in comments
        if any(
            inner["src"] in outer["src"] and inner["id"] != outer["id"]
            for outer in comments
        )
    )


def visible_text(main: etree._Element) -> str:
    """All text of a chapter, with a space wherever a block ends, so that
    the words of neighbouring blocks stay apart."""
    spaced = copy.deepcopy(main)
    for element in spaced.iter():
        if (
            element.tag in SEPARATING_TAGS
            or element.get("class") == "subtitle"
        ):
            element.text = " " + (element.text or "")
            element.tail = " " + (element.tail or "")
    return "".join(spaced.itertext())


# --------------------------------------------------------------------------
# Lean files
# --------------------------------------------------------------------------


def module_name(volume: str, *parts: str) -> str:
    return ".".join((MODULE_ROOTS[volume], *parts))


def module_path(volume: str, *parts: str) -> str:
    return "/".join((MODULE_ROOTS[volume], *parts)) + LEAN_SUFFIX


def doc_header(title: str, metadata: tuple[tuple[str, str], ...]) -> tuple:
    return (
        f"#doc (Manual) {lean_string(title)} =>",
        *metadata_lines(metadata),
    )


def lean_document(
    imports: tuple[str, ...],
    title: str,
    metadata: tuple[tuple[str, str], ...],
    body: tuple[str, ...],
) -> str:
    lines = (
        *CHAPTER_HEADER,
        *(f"import {name}" for name in imports),
        "",
        *OPENS,
        "",
        *doc_header(title, metadata),
        *(("",) if body else ()),
        *body,
    )
    return "\n".join(lines) + "\n"


def part_metadata(tag: str) -> tuple[tuple[str, str], ...]:
    return (
        ("tag", lean_string(tag)),
        ("file", lean_string(tag)),
        NUMBER_FALSE,
    )


def raw_string(text: str) -> str:
    """A Lean raw string literal that can hold ``text``."""
    hashes = next(n for n in range(1, 64) if f'"{"#" * n}' not in text)
    fence = "#" * hashes
    return f'r{fence}"\n{text}\n"{fence}'


def links_module(
    volume: str, chapter: str, tables: tuple[tuple[Entry, ...], ...]
) -> str:
    namespace = module_name(volume, chapter, LINKS_MODULE)
    definitions = "\n\n".join(
        f"/-- Links of the Coq block `(links := {number})`. -/\n"
        f"def b{number} : String := {raw_string(table_text(table))}"
        for number, table in enumerate(tables, start=1)
    )
    return (
        "/-!\n"
        "The identifier links of the Coq blocks of "
        f"`{module_name(volume, chapter)}`.\n\n"
        "One string per block with `(links := N)`: a line per linked\n"
        "token, in reading order, as `KIND SKIP TOKEN TARGET` separated by\n"
        "tabs\n"
        "(see `SFVerso.CoqLinks`). A block whose code no longer matches its\n"
        "table fails to build and names the table.\n"
        "-/\n\n"
        f"namespace {namespace}\n\n{definitions}\n\nend {namespace}\n"
    )


def chapter_module(volume: str, result: ChapterResult) -> str:
    document = result.document
    imports = (
        (module_name(volume, result.name, LINKS_MODULE),)
        if document.tables
        else ()
    )
    return lean_document(
        imports,
        inline_line(document.title),
        part_metadata(result.name),
        blocks_lines(document.blocks),
    )


def roadmap_module(volume: str) -> str:
    figure = Command("svgFigure", f"../{FIGURES_DIR}/{ROADMAP_SVG}")
    return lean_document(
        (), ROADMAP_LABEL, part_metadata(ROADMAP_TAG), blocks_lines((figure,))
    )


def license_text(info: VolumeInfo) -> str:
    return (info.source_dir / "LICENSE").read_text(encoding="utf-8").strip()


def section(level: int, title: str, tag: str, page: bool) -> Heading:
    metadata = (
        ("tag", lean_string(tag)),
        *((("file", lean_string(tag)),) if page else ()),
        NUMBER_FALSE,
    )
    return Heading(level, (Text(title),), metadata)


def colophon_module(info: VolumeInfo) -> str:
    volume = info.volume
    source = f"{SITE_URL}/{volume.key}-current/"
    blocks: tuple[Block, ...] = (
        Para((Text(TRANSLATION_NOTE),)),
        section(1, "원문", f"{COLOPHON_TAG}-source", True),
        ListBlock(
            (
                (
                    Para(
                        (
                            Text(
                                f"{volume.number}권 {volume.title_ko} — "
                                f"{volume.title_en}, Version {info.version} "
                            ),
                            Link((Text(source),), source),
                        )
                    ),
                ),
            )
        ),
        section(1, "원문 라이선스", f"{COLOPHON_TAG}-license", True),
        Para((Text(LICENSE_NOTE),)),
        CodeBlock(license_text(info)),
    )
    return lean_document(
        (), COLOPHON_LABEL, part_metadata(COLOPHON_TAG), blocks_lines(blocks)
    )


def front_blocks(info: VolumeInfo) -> tuple[Block, ...]:
    volume = info.volume
    contributors = (
        (Para((Text(translated_contributors(info.contributors)),)),)
        if info.contributors
        else ()
    )
    return (
        Para((Text(f"{SERIES_TITLE_KO} · {volume.number}권"),)),
        Para(
            (
                Text(
                    f"{SERIES_TITLE_EN}, Volume {volume.number}: "
                    f"{volume.title_en}"
                ),
            )
        ),
        *contributors,
        Para((Text(f"원문 판: Version {info.version}"),)),
        Para((Text(TRANSLATION_NOTE),)),
        Para(
            (
                Text(f"{LICENSE_NOTE} 자세한 내용은 "),
                Role("ref", COLOPHON_TAG, (Text(COLOPHON_LABEL),)),
                Text(" 쪽에 있습니다."),
            )
        ),
    )


def parts(info: VolumeInfo) -> tuple[str, ...]:
    """The modules of the book's parts, in reading order."""
    volume = info.volume.key
    roadmap = ("Roadmap",) if has_roadmap(volume) else ()
    return tuple(
        module_name(volume, name)
        for name in (*roadmap, *info.chapters, COLOPHON_TAG)
    )


def root_module(info: VolumeInfo) -> str:
    volume = info.volume
    authors = ", ".join(lean_string(name) for name in info.authors)
    metadata = (("authors", f"[{authors}]"), ("tag", lean_string(volume.key)))
    includes = tuple(f"{{include 1 {name}}}" for name in parts(info))
    body = (*blocks_lines(front_blocks(info)), *spaced(includes))
    return lean_document(parts(info), volume.title_ko, metadata, body)


def spaced(lines: tuple[str, ...]) -> tuple[str, ...]:
    """Lines, each after a blank line."""
    return tuple(part for line in lines for part in ("", line))


def main_module(volume: str) -> str:
    root = MODULE_ROOTS[volume]
    return (
        "import VersoManual\n"
        f"import {EXPORT_MODULE}\n"
        f"import {root}\n\n"
        "open Verso.Genre Manual\n\n"
        "/-- verso-press asks for the multi-page and single-page HTML. -/\n"
        "def config : RenderConfig where\n"
        "  emitTeX := false\n"
        "  emitHtmlSingle := .no\n"
        "  emitHtmlMulti := .immediately\n"
        "  htmlDepth := 2\n\n"
        "/-- The export step comes last: it writes the pages for verso-press\n"
        "after Verso has written the HTML. -/\n"
        f"def main := manualMain (%doc {root}) (config := config)\n"
        f"  (extraSteps := [{EXPORT_STEP}])\n"
    )


def lakefile(volume: str) -> str:
    root = MODULE_ROOTS[volume]
    return (
        "import Lake\n"
        "open Lake DSL\n\n"
        f"package {volume} where\n"
        "  -- Shared with every volume, so that Verso is built only once\n"
        f'  packagesDir := "{PACKAGES_DIR}"\n\n'
        f'require sfverso from "{SUPPORT_PATH}"\n\n'
        f"lean_lib {root} where\n\n"
        "@[default_target]\n"
        f"lean_exe {volume} where\n"
        f"  root := `{MAIN_MODULE}\n"
    )


def manifest(volume: str) -> str:
    """The Lake manifest, as Lake itself writes it for this layout: the
    packages of sfverso's manifest, inherited, with the directories of its
    path packages (verso-press-export) joined to sfverso's, unnormalized."""
    support = (SUPPORT_DIR / "lake-manifest.json").read_text(encoding="utf-8")
    start = support.index("[{") + 1
    end = support.rindex("}]") + 1
    packages = (
        support[start:end]
        .replace('"inherited": false', '"inherited": true')
        .replace('"dir": "', f'"dir": "{SUPPORT_PATH}/')
    )
    return (
        '{"version": "1.3.0",\n'
        ' "packagesDir": "' + PACKAGES_DIR + '",\n'
        ' "packages":\n'
        ' [{"type": "path",\n'
        '   "scope": "",\n'
        '   "name": "sfverso",\n'
        '   "manifestFile": "lake-manifest.json",\n'
        '   "inherited": false,\n'
        f'   "dir": "{SUPPORT_PATH}",\n'
        '   "copy": false,\n'
        '   "configFile": "lakefile.lean"},\n'
        f"  {packages}],\n"
        f' "name": "{volume}",\n'
        ' "lakeDir": ".lake",\n'
        ' "fixedToolchain": false}\n'
    )


def figure_svg(volume: str) -> bytes:
    """The roadmap drawing, sized by the page rather than in pixels."""
    root = etree.parse(str(image_path(volume, ROADMAP_SVG))).getroot()
    if root.find(f".//{{{SVG_NS}}}image") is not None:
        raise ConversionError(f"{volume}: 로드맵 SVG에 비트맵이 있습니다")
    for name in SVG_SIZE_ATTRIBUTES:
        root.attrib.pop(name, None)
    label = svg_title(root)
    if label:
        root.set("role", "img")
        root.set("aria-label", label)
    return etree.tostring(root, encoding="utf-8") + b"\n"


# --------------------------------------------------------------------------
# The book
# --------------------------------------------------------------------------


def convert_volume(volume: str) -> tuple[ChapterResult, ...]:
    info = load_volume_info(volume)
    loaded = {
        chapter: filled_chapter(volume, chapter) for chapter in info.chapters
    }
    originals = {
        chapter: original_main(volume, chapter) for chapter in info.chapters
    }
    mains = {chapter: main for chapter, (main, _) in loaded.items()}
    index = volume_index(info, mains, originals)
    return tuple(
        convert(info, chapter, *loaded[chapter], originals[chapter], index)
        for chapter in info.chapters
    )


def inline_ids(inlines: tuple) -> tuple[str, ...]:
    return tuple(
        found
        for node in inlines
        for found in (
            (node.argument,)
            if isinstance(node, Role) and node.name == "anchor"
            else inline_ids(node.children)
            if hasattr(node, "children")
            else ()
        )
    )


def block_ids(block: Block) -> tuple[str, ...]:
    """The tags and anchor ids that a block gives to Verso."""
    match block:
        case Para(inlines):
            return inline_ids(inlines)
        case Heading(_, inlines, metadata):
            tags = tuple(v.strip('"') for k, v in metadata if k == "tag")
            return (*tags, *inline_ids(inlines))
        case ListBlock(items):
            return tuple(
                i for item in items for b in item for i in block_ids(b)
            )
        case Quote(blocks):
            return tuple(i for b in blocks for i in block_ids(b))
    return ()


def table_ids(tables: tuple[tuple[Entry, ...], ...]) -> tuple[str, ...]:
    """The ids of the definition anchors of a chapter's link tables."""
    return tuple(
        entry.target for table in tables for entry in table if entry.is_def
    )


def check_unique_ids(volume: str, results: tuple[ChapterResult, ...]) -> None:
    """Every tag and anchor id is unique in the book, as Verso requires
    and as the HTML needs."""
    fixed = (
        volume,
        ROADMAP_TAG,
        COLOPHON_TAG,
        f"{COLOPHON_TAG}-source",
        f"{COLOPHON_TAG}-license",
    )
    ids = Counter(
        (
            *fixed,
            *(result.name for result in results),
            *(
                found
                for result in results
                for block in result.document.blocks
                for found in block_ids(block)
            ),
            *(
                found
                for result in results
                for found in table_ids(result.document.tables)
            ),
        )
    )
    doubled = sorted(name for name, number in ids.items() if number > 1)
    if doubled:
        raise ConversionError(f"{volume}: 겹치는 태그나 앵커 {doubled[:20]}")


def book_files(volume: str) -> Book:
    info = load_volume_info(volume)
    results = convert_volume(volume)
    check_unique_ids(volume, results)
    text_files = {
        "lakefile.lean": lakefile(volume),
        "lake-manifest.json": manifest(volume),
        "lean-toolchain": (SUPPORT_DIR / "lean-toolchain").read_text("utf-8"),
        f"{MAIN_MODULE}{LEAN_SUFFIX}": main_module(volume),
        f"{MODULE_ROOTS[volume]}{LEAN_SUFFIX}": root_module(info),
        module_path(volume, COLOPHON_TAG): colophon_module(info),
        **(
            {module_path(volume, ROADMAP_TAG): roadmap_module(volume)}
            if has_roadmap(volume)
            else {}
        ),
        **{
            module_path(volume, result.name): chapter_module(volume, result)
            for result in results
        },
        **{
            module_path(volume, result.name, LINKS_MODULE): links_module(
                volume, result.name, result.document.tables
            )
            for result in results
            if result.document.tables
        },
    }
    figures = (
        {f"{FIGURES_DIR}/{ROADMAP_SVG}": figure_svg(volume)}
        if has_roadmap(volume)
        else {}
    )
    files = {
        **{path: text.encode("utf-8") for path, text in text_files.items()},
        **figures,
    }
    return Book(volume, dict(sorted(files.items())), results)


def cover_directories() -> tuple[Path, ...]:
    """Where the covers are: the volumes', then the collection's."""
    return (*(BOOKS_DIR / volume.key for volume in VOLUMES), BOOKS_DIR)


def cover_paths() -> tuple[Path, ...]:
    """Every cover kept in books/coq/, in the order of
    ``cover_directories``: the last, of all volumes together, is the one
    that verso-press.toml names."""
    return tuple(directory / COVER_FILE for directory in cover_directories())


def css_addresses(text: str) -> tuple[str, ...]:
    """The addresses in a style sheet: ``url(...)`` and ``@import``."""
    return (
        *(match[2] for match in CSS_URL_RE.finditer(text)),
        *(match[2] for match in CSS_IMPORT_RE.finditer(text)),
    )


def element_addresses(element: etree._Element) -> tuple[str, ...]:
    """The addresses in an element of an SVG: its links and the styles in
    its attributes or, for ``<style>``, its text."""
    styles = (
        *element.attrib.values(),
        *((element.text or "",) if element.tag == STYLE_TAG else ()),
    )
    return (
        *(element.get(name) or "" for name in HREF_ATTRIBUTES),
        *(address for style in styles for address in css_addresses(style)),
    )


def svg_references(root: etree._Element) -> tuple[str, ...]:
    """The files that an SVG refers to; places in itself (``#id``) and
    ``data:`` addresses are not files."""
    return tuple(
        value
        for element in root.iter(etree.Element)
        for address in element_addresses(element)
        if (value := address.strip())
        and not value.startswith(SELF_CONTAINED_PREFIXES)
    )


def reference_kind(svg: Path, reference: str, root: Path) -> str:
    """What a file that ``svg`` refers to is, as said in a problem."""
    parts = urlsplit(reference)
    if parts.scheme or parts.netloc:
        return "is a remote file"
    target = (svg.parent / unquote(parts.path)).resolve()
    if not target.is_relative_to(root.resolve()):
        return f"is outside {root}"
    if not target.is_file():
        return "does not exist"
    return "is another file"


def reference_problems(
    svg: Path, references: tuple[str, ...], root: Path
) -> tuple[str, ...]:
    """Why each reference of a cover is wrong: a cover may refer to no
    file, so that it is drawn whole as an image too."""
    return tuple(
        f"{svg}: {reference} {reference_kind(svg, reference, root)}; "
        f"{SELF_CONTAINED_HINT}"
        for reference in references
    )


def read_svg(path: Path) -> etree._Element:
    """An SVG file's root, read without entities or network access and
    with room for the long data: addresses of photographs."""
    parser = etree.XMLParser(
        resolve_entities=False, no_network=True, huge_tree=True
    )
    return etree.parse(str(path), parser).getroot()


def cover_problems(path: Path) -> tuple[str, ...]:
    """Why a cover cannot be used: it is missing, is not well-formed, or
    refers to a file (remote, outside books/, missing, or beside it)
    instead of holding its images itself."""
    if not path.is_file():
        return (f"{path}: the cover does not exist",)
    try:
        root = read_svg(path)
    except etree.XMLSyntaxError as error:
        return (f"{path}: the cover is not well-formed XML: {error}",)
    return reference_problems(path, svg_references(root), BOOKS_DIR)


def generated_paths(directory: Path, volume: str) -> tuple[Path, ...]:
    """Files of an earlier generation: sources and figures, not builds."""
    roots = (directory / MODULE_ROOTS[volume], directory / FIGURES_DIR)
    return tuple(
        path
        for root in roots
        if root.exists()
        for path in root.rglob("*")
        if path.is_file()
    )


def write_book(book: Book) -> Path:
    directory = BOOKS_DIR / book.volume
    wanted = {directory / path for path in book.files}
    for stale in generated_paths(directory, book.volume):
        if stale not in wanted:
            stale.unlink()
    for path, data in book.files.items():
        target = directory / path
        target.parent.mkdir(parents=True, exist_ok=True)
        if not target.exists() or target.read_bytes() != data:
            target.write_bytes(data)
    return directory


def root_relative(path: Path) -> str:
    return path.relative_to(ROOT_DIR).as_posix()


def volume_tables(config: Mapping) -> tuple[Mapping, ...]:
    """The entries of verso-press.toml's ``volumes`` (a path, or a list of
    paths and tables), each as a table."""
    volumes = config.get("volumes", ())
    entries = (volumes,) if isinstance(volumes, str) else tuple(volumes)
    return tuple(
        entry if isinstance(entry, Mapping) else {"path": entry}
        for entry in entries
    )


def press_problems(config: Mapping) -> tuple[str, ...]:
    """Why verso-press.toml (parsed) does not publish the books as one
    combined volume, in the order of the volumes and with the cover of
    them all.  The rest of the file is not the converter's."""
    path = root_relative(BOOKS_DIR)
    tables = tuple(
        table
        for table in volume_tables(config)
        if str(table.get("path", "")).rstrip("/") == path
    )
    if len(tables) != 1:
        return (
            f"volumes names {path}/ {len(tables)} times; it must name it once",
        )
    (table,) = tables
    expected = (
        ("order", [volume.key for volume in VOLUMES]),
        ("cover", root_relative(BOOKS_DIR / COVER_FILE)),
    )
    return tuple(
        f"the volume {path}/ has {key} = {table.get(key)!r}, not {value!r}"
        for key, value in expected
        if table.get(key) != value
    )

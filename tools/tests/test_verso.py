"""Tests for the Verso converter's pure functions.

Run from the project root:
    uv run --with lxml --with pytest pytest tools/tests
"""

import json
import sys
import tomllib
from pathlib import Path

import pytest

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

import lxml.html  # noqa: E402
from lxml import etree  # noqa: E402

from sfko.verso_book import (  # noqa: E402
    BOOKS_DIR,
    PRESS_CONFIG,
    SUPPORT_DIR,
    SUPPORT_PATH,
    cover_paths,
    cover_problems,
    lakefile,
    main_module,
    manifest,
    press_problems,
    read_svg,
    reference_problems,
    restore_pre_indent,
    single_spaced,
    svg_references,
    table_ids,
    undouble_comment_lines,
)
from sfko.verso_chapter import (  # noqa: E402
    BREAK,
    DIGITS,
    RawHeading,
    english_slug,
    file_names,
    heading_levels,
    is_displayed,
    is_plain_displayed,
    paragraphs,
    plain_word,
    preceding_text,
    read_original,
    repeated_definitions,
    settle_headings,
    swallowed_punctuation,
    url_link,
)
from sfko.verso_check import lean_text, prose_text, words  # noqa: E402
from sfko.verso_code import (  # noqa: E402
    MARK_CLOSE,
    MARK_OPEN,
    CodeWalk,
    ConversionError,
    Layout,
    dedent,
    raw_code_text,
    rule_text,
    split_marks,
    subscript,
)
from sfko.verso_links import (  # noqa: E402
    CodeTargets,
    Entry,
    comment_mask,
    coq_anchor,
    eligible,
    entries_for,
    place,
    ref_target,
    slug_part,
)
from sfko.verso_markup import (  # noqa: E402
    Code,
    CodeBlock,
    Emph,
    Heading,
    Link,
    ListBlock,
    Para,
    Role,
    Strong,
    Text,
    blocks_lines,
    code_span,
    escape_line_start,
    escape_text,
    inline_line,
    normalize,
)
from sfko.verso_verify import repeated_ids  # noqa: E402

# --------------------------------------------------------------------------
# Markup
# --------------------------------------------------------------------------


def test_markup_characters_are_escaped() -> None:
    assert escape_text("a_b *c* [d] {e} `f` $g \\") == (
        "a\\_b \\*c\\* \\[d\\] \\{e\\} \\`f\\` \\$g \\\\"
    )


@pytest.mark.parametrize(
    ("text", "expected"),
    [
        ("x", "`x`"),
        ("a`b", "``a`b``"),
        ("`q", "`` `q ``"),
    ],
)
def test_code_span_fence_and_padding(text: str, expected: str) -> None:
    assert code_span(text) == expected


@pytest.mark.parametrize(
    ("line", "expected"),
    [
        ("- 대시", "\\- 대시"),
        ("# 해시", "\\# 해시"),
        ("1. 번호", "1\\. 번호"),
        ("12) 번호", "12\\) 번호"),
        ("1.5배", "1.5배"),
        ("보통 문장", "보통 문장"),
    ],
)
def test_line_starts_that_open_blocks_are_escaped(
    line: str, expected: str
) -> None:
    assert escape_line_start(line) == expected


def test_spaces_move_out_of_emphasis_and_neighbours_merge() -> None:
    inlines = (
        Text("앞"),
        Emph((Text(" 강조 "),)),
        Text("뒤"),
        Code("a"),
        Code("b"),
    )
    assert normalize(inlines) == (
        Text("앞 "),
        Emph((Text("강조"),)),
        Text(" 뒤"),
        Code("ab"),
    )


def test_nested_emphasis_takes_more_delimiters() -> None:
    inlines = (Emph((Text("바깥 "), Emph((Text("안"),)), Text(" 끝"))),)
    assert inline_line(inlines) == "__바깥 _안_ 끝__"


def test_empty_emphasis_disappears() -> None:
    assert inline_line((Text("a"), Strong((Text(" "),)), Text("b"))) == "a b"


def test_links_and_roles() -> None:
    inlines = (
        Link((Text("사이트"),), "https://x.org/a(b)"),
        Text(" "),
        Role("ref", "Basics", (Text("장"),)),
        Text("(괄호)"),
    )
    assert inline_line(inlines) == (
        '[사이트](https://x.org/a(b%29) {ref "Basics"}[장]\\(괄호)'
    )


def test_list_items_indent_their_blocks() -> None:
    lines = blocks_lines(
        (
            ListBlock(
                (
                    (Para((Text("첫째"),)), CodeBlock("x\ny", "coq")),
                    (Para((Text("둘째"),)),),
                )
            ),
        )
    )
    assert lines == (
        "* 첫째",
        "",
        "  ```coq",
        "  x",
        "  y",
        "  ```",
        "",
        "* 둘째",
    )


def test_list_item_opening_with_code_has_marker_alone() -> None:
    lines = blocks_lines(
        (ListBlock(((CodeBlock("x", "coq"), Para((Text("명령"),))),)),)
    )
    assert lines == ("*", "", "  ```coq", "  x", "  ```", "", "  명령")


def test_consecutive_lists_alternate_markers() -> None:
    one = ListBlock(((Para((Text("a"),)),),))
    lines = blocks_lines((one, one))
    assert lines == ("* a", "", "- a")


def test_code_fence_outgrows_backticks_inside() -> None:
    lines = blocks_lines((CodeBlock("a ``` b"),))
    assert lines[0] == "````" and lines[-1] == "````"


def test_heading_with_metadata() -> None:
    heading = Heading(2, (Text("제목"),), (("tag", '"t"'),))
    assert blocks_lines((heading,)) == ("## 제목", "%%%", 'tag := "t"', "%%%")


# --------------------------------------------------------------------------
# Code text
# --------------------------------------------------------------------------


def walk_text(html: str, layout: Layout) -> str:
    element = etree.fromstring(f"<div>{html}</div>")
    return raw_code_text(element, CodeWalk(layout, "test"))


def test_block_code_lines_come_from_br_only() -> None:
    html = (
        'A<br/>\n&#160;&#160;B<hr class="doublespaceincode"/>\nC<sub>1</sub>'
    )
    assert walk_text(html, Layout.BLOCK) == "A\n  B\nC₁"


def test_inline_code_newline_after_br_is_dropped() -> None:
    assert walk_text("a\nb<br/>\nc", Layout.INLINE) == "a b\nc"


def test_displayed_code_keeps_line_ends_without_br() -> None:
    # coqdoc writes the line ends inside a string literal as bare newlines
    html = '&#160;&#160;"x,\n    y"<br/>\nz'
    assert walk_text(html, Layout.DISPLAYED) == '  "x,\n    y"\nz'


def test_html_layout_keeps_nbsp_runs() -> None:
    assert walk_text("a  \n b&#160;&#160;c", Layout.HTML) == "a b  c"


def test_subscript_rejects_letters() -> None:
    assert subscript("12", "x") == "₁₂"
    with pytest.raises(ConversionError):
        subscript("n", "x")


def test_dedent_and_trailing_space() -> None:
    assert dedent("\n    a  \n      b\n") == "a\n  b"


def test_split_marks_reports_spans() -> None:
    marked = f"x {MARK_OPEN}nat{MARK_CLOSE} = {MARK_OPEN}y{MARK_CLOSE}"
    assert split_marks(marked) == ("x nat = y", ((2, 5), (8, 9)))


def test_rule_text_layout() -> None:
    text = rule_text(("P   Q",), ("P ∧ Q",), "(and_intro)")
    assert text == "P   Q\n-----  (and_intro)\nP ∧ Q"
    assert rule_text((), ("n ≤ n",), "(le_n)") == "-----  (le_n)\nn ≤ n"


# --------------------------------------------------------------------------
# Link placement
# --------------------------------------------------------------------------


def test_comments_are_masked_and_nest() -> None:
    text = 'a (* b (* c *) d *) "(*" e'
    mask = comment_mask(text)
    masked = "".join(c for c, m in zip(text, mask, strict=True) if m)
    assert masked == "(* b (* c *) d *)"


def test_eligible_respects_identifier_boundaries() -> None:
    text = "max x x' 'x"
    mask = comment_mask(text)
    assert not eligible(text, mask, "x", 2)
    assert eligible(text, mask, "x", 4)
    assert eligible(text, mask, "x", 6)
    assert eligible(text, mask, "'", 7)
    assert eligible(text, mask, "x", 10)


def test_entries_round_trip_through_place() -> None:
    text = "Definition f (n : nat) := n + n. (* n *) f n"
    spans = ((11, 12), (14, 15), (18, 21), (26, 27), (43, 44))
    targets = ("=coq-A-f", "=coq-A-n", "https://x#nat", "#coq-A-n", "#a")
    entries, unplaced = entries_for(text, spans, targets)
    assert unplaced == ()
    assert entries[0] == Entry(True, 0, "f", "coq-A-f")
    # the second "n" of "n + n" is passed over; the one in the comment is not
    # counted
    assert entries[4] == Entry(False, 1, "n", "#a")
    assert place(text, entries) == spans


def test_unreachable_link_is_reported() -> None:
    text = "(* x *) y"
    entries, unplaced = entries_for(text, ((3, 4),), ("#a",))
    assert entries == () and unplaced == (0,)


def test_slug_part_and_anchor_ids() -> None:
    assert slug_part("pi:1") == "pi_3a_1"
    assert coq_anchor("Basics", "H<sub>1</sub>:3") == "coq-Basics-H1_3a_3"


def test_ref_targets() -> None:
    targets = CodeTargets(
        "B", frozenset({"A", "B"}), {"A": frozenset({"f"}), "B": frozenset()}
    )
    assert ref_target("A.html#f", targets) == "#coq-A-f"
    assert ref_target("A.html#", targets) == "@A"
    assert ref_target("A.html#gone", targets) == "?@A"
    assert ref_target("C.html#f", targets) is None
    assert ref_target("https://r.org/x.html#a<sub>1</sub>", targets) == (
        "https://r.org/x.html#a1"
    )


# --------------------------------------------------------------------------
# Chapter structure
# --------------------------------------------------------------------------


def test_displayed_code_is_set_off_by_a_line_break() -> None:
    p = etree.fromstring(
        '<p>a <br/> <span class="inlinecode">x</span> '
        '<span class="inlinecode">y</span></p>'
    )
    first, second = p.findall("span")
    assert is_displayed(first)
    assert not is_displayed(second)


def test_white_space_between_break_and_code_makes_no_paragraph() -> None:
    code = CodeBlock("X := 1", "coq")
    items = (Text("a"), BREAK, Text(" "), code, Text("b"))
    assert paragraphs(items) == (Para((Text("a"),)), code, Para((Text("b"),)))


def test_page_names_are_unique_ignoring_case() -> None:
    headings = (
        RawHeading(1, (), "lab1", "Exercises"),
        RawHeading(1, (), "lab2", "exercises"),
        RawHeading(1, (), "lab3", "[x]"),
    )
    assert file_names(headings) == ("Exercises", "exercises-lab2", "x")
    assert english_slug("A " * 40).endswith("A")


def test_heading_levels_never_skip() -> None:
    blocks = (
        RawHeading(2, (Text("a"),), "lab1", "A"),
        RawHeading(4, (Text("b"),), "lab2", "B"),
        RawHeading(1, (Text("c"),), "lab3", "C"),
    )
    levels = tuple(h.level for h in settle_headings(blocks, "Ch"))
    assert levels == (1, 2, 1)


def test_heading_levels_keep_siblings_and_parents() -> None:
    # vc/Verif_sumarray starts at h2 with more h2 to follow; vc/Verif_triang
    # has h2, h4, h3, h4, h3, h2.
    assert heading_levels((2, 2, 3, 2)) == (1, 1, 2, 1)
    assert heading_levels((2, 4, 3, 4, 3, 2)) == (1, 2, 2, 3, 2, 1)
    assert heading_levels((3, 3, 1, 2, 4, 3, 2)) == (1, 1, 1, 2, 3, 3, 2)


# --------------------------------------------------------------------------
# No-loss check
# --------------------------------------------------------------------------


def test_prose_text_drops_markup_but_keeps_code() -> None:
    line = "_강조_와 *굵게*, `a_b`와 \\_ 그리고 [링크]"
    assert prose_text(line) == "강조와 굵게, a_b와 _ 그리고 링크"


def test_lean_text_skips_syntax() -> None:
    source = (
        "import VersoManual\n\n"
        '#doc (Manual) "제목: \\"따옴\\"" =>\n'
        '%%%\ntag := "x"\n%%%\n\n'
        '{ref "Basics"}[장]과 [링크](https://a.org)\n\n'
        "```coq (links := 1)\nDefinition x_1 := 1.\n```\n"
    )
    assert words(lean_text(source)) == words(
        '제목: "따옴" 장과 링크 Definition x_1 := 1.'
    )


def test_restore_pre_indent_puts_back_the_first_line_indent() -> None:
    # vfa/SearchTree: the stripped translation moved the root of the tree
    # six columns left of its branches.
    segments = [
        {"id": 1, "kind": "pre", "src": '      4 -&gt; "four"\n      /'},
        {"id": 2, "kind": "p", "src": "  text"},
        {"id": 3, "kind": "pre", "src": "x\n  y"},
    ]
    stripped = {1: '4 -&gt; "four"\n      /', 2: "글", 3: "x\n  y"}
    assert restore_pre_indent(segments, stripped) == {
        1: '      4 -&gt; "four"\n      /',
        2: "글",
        3: "x\n  y",
    }


def test_comment_line_breaks_are_read_once() -> None:
    # vc/VSU_main: "(*<br/>\n   semax_prog : …,<br/>\n   compspecs -> …"
    # was extracted with every line break doubled.
    assert single_spaced("(*\n\n  a,\n\n  b *)") == "(*\n  a,\n  b *)"
    assert single_spaced("(* a\n\n\n\nb *)") == "(* a\n\nb *)"
    assert single_spaced("(* a;\n  b *)") == "(* a;\n  b *)"
    segments = [
        {"id": 1, "kind": "comment", "src": "(*\n\nx *)"},
        {"id": 2, "kind": "pre", "src": "a\n\nb"},
    ]
    assert undouble_comment_lines(
        segments, {1: "(*\n\n엑스 *)", 2: "a\n\nb"}
    ) == {1: "(*\n엑스 *)", 2: "a\n\nb"}


def test_displayed_code_that_is_not_rocq() -> None:
    # The BibTeX entry of every Preface, and qc's shell commands.
    assert is_plain_displayed("@book {Pierce:SF₁,\n}", "lf", "Preface")
    assert is_plain_displayed("quickChick -top Stack", "qc", "QuickChickTool")
    assert not is_plain_displayed("quickChick -top Stack", "qc", "QC")
    assert not is_plain_displayed("Check x.", "qc", "QuickChickTool")
    assert "{Lampropoulos:SF₄,".translate(DIGITS) == "{Lampropoulos:SF4,"


def test_link_showing_its_address_drops_subscripts() -> None:
    # qc/Postscript: coqdoc wrote "1409.0393v<sub>2</sub>" in the href
    # and in the text of the link.
    url = "https://arxiv.org/abs/1409.0393v2"
    element = etree.fromstring(f"<a>{url[:-1]}<sub>2</sub></a>")
    shown = (Text(url[:-1]), Text("₂"))
    assert url_link(shown, element, url) == (Link((Text(url),), url),)
    named = etree.fromstring("<a>the <i>paper</i></a>")
    title = (Text("the "), Emph((Text("paper"),)))
    assert url_link(title, named, url) == (Link(title, url),)


@pytest.mark.parametrize(
    ("url", "address", "rest"),
    (
        # slf/WPsem, slf/Bib, plf/Postscript
        ("https://iris-project.org/),", "https://iris-project.org/", "),"),
        (
            "https://doi.org/10.1145/1596550.",
            "https://doi.org/10.1145/1596550",
            ".",
        ),
        ("http://iron.ouroborus.net/)", "http://iron.ouroborus.net/", ")"),
        # parentheses that open in the address are part of it
        ("https://x.org/a_(b)", "https://x.org/a_(b)", ""),
        ("https://x.org/a_(b)).", "https://x.org/a_(b)", ")."),
        ("https://x.org/v1.2/", "https://x.org/v1.2/", ""),
    ),
)
def test_auto_link_leaves_swallowed_punctuation_as_text(
    url: str, address: str, rest: str
) -> None:
    assert url[len(url) - swallowed_punctuation(url) :] == rest
    element = etree.fromstring(f"<a>{url}</a>")
    tail = (Text(rest),) if rest else ()
    assert url_link((Text(url),), element, url) == (
        Link((Text(address),), address),
        *tail,
    )


def test_named_link_keeps_its_address() -> None:
    url = "https://x.org/a."
    element = etree.fromstring("<a>the paper</a>")
    text = (Text("the paper"),)
    assert url_link(text, element, url) == (Link(text, url),)


# --------------------------------------------------------------------------
# Plain words that coqdoc set with subscripts
# --------------------------------------------------------------------------


def test_preceding_text_of_a_subscript() -> None:
    first = etree.fromstring("<p>F<sub>1</sub>을</p>")[0]
    assert preceding_text(first) == "F"
    later = etree.fromstring("<p>a <i>b</i> Core i<sub>9</sub></p>")[1]
    assert preceding_text(later) == " Core i"


@pytest.mark.parametrize(
    ("before", "digits", "word"),
    (
        ("(묻지 않는다면 F", "1", "F1"),
        ("ISO C", "90", "C90"),
        ("Intel Core i", "7", "i7"),
        ("Spectre v", "1", "v1"),
        # the letters must start a word, and the digits must match
        ("Intel Core xi", "7", ""),
        ("Intel Core i", "9", ""),
        ("변수 x", "1", ""),
    ),
)
def test_plain_word_of_subscript_digits(
    before: str, digits: str, word: str
) -> None:
    plain = ("F1", "C90", "i7", "v1")
    assert plain_word(before, digits, plain) == word


# --------------------------------------------------------------------------
# Definition anchors that coqdoc repeats
# --------------------------------------------------------------------------


def test_repeated_definitions_keep_the_first() -> None:
    targets = (
        "=coq-C-Unnamed_thm",
        "#coq-C-x",
        "=coq-C-Unnamed_thm",
        None,
        "=coq-C-y",
        "=coq-C-z",
    )
    assert repeated_definitions(targets, frozenset({"coq-C-z"})) == (
        False,
        False,
        True,
        False,
        False,
        True,
    )


def test_original_counts_repeated_anchors() -> None:
    main = lxml.html.fromstring(
        '<div id="main"><div class="code">'
        '<a class="idref" id="Unnamed_thm">Goal</a>'
        '<a class="idref" id="Unnamed_thm">x</a>'
        '<a class="idref" id="x<sub>1</sub>">x1</a>'
        '<a class="idref" id="x1">x1</a>'
        '<a class="idref" id="y">y</a>'
        '<a class="idref" href="#y">y</a>'
        "</div></div>"
    )
    original = read_original(main, "test")
    assert (original.def_count, original.ref_count) == (5, 1)
    assert original.repeated_def_count == 2


def test_table_ids_are_the_definitions() -> None:
    tables = (
        (Entry(True, 0, "a", "coq-C-a"), Entry(False, 0, "b", "#coq-C-b")),
        (Entry(True, 1, "c", "coq-C-c"),),
    )
    assert table_ids(tables) == ("coq-C-a", "coq-C-c")


def test_repeated_ids_of_a_page() -> None:
    html = '<p id="a"></p><span id="b"></span><a id="a"></a><i data-id="b">'
    assert repeated_ids(html) == ("a",)


# --------------------------------------------------------------------------
# verso-press
# --------------------------------------------------------------------------


def coq_volume(**changes: object) -> dict:
    """The Coq edition's entry of verso-press.toml's volumes."""
    return {
        "path": "books/coq/",
        "name": "software-foundations-ko-coq",
        "order": ["lf", "plf", "vfa", "qc", "vc", "slf", "secf"],
        "cover": "books/coq/cover.svg",
        **changes,
    }


def test_the_books_are_in_books_coq() -> None:
    root = BOOKS_DIR.parents[1]
    assert BOOKS_DIR.relative_to(root).as_posix() == "books/coq"
    assert (BOOKS_DIR / "lf" / SUPPORT_PATH).resolve() == SUPPORT_DIR


def test_lakefile_shares_the_support_package() -> None:
    text = lakefile("lf")
    assert 'packagesDir := "../../../sfverso/.lake/packages"' in text
    assert 'require sfverso from "../../../sfverso"' in text


def test_manifest_joins_inherited_paths_to_the_support_package() -> None:
    text = manifest("lf")
    entries = json.loads(text)["packages"]
    assert entries[0]["dir"] == "../../../sfverso"
    assert not entries[0]["inherited"]
    assert all(entry["inherited"] for entry in entries[1:])
    assert all(
        entry["dir"].startswith("../../../sfverso/")
        for entry in entries[1:]
        if entry["type"] == "path"
    )


def test_main_runs_the_export_step_last() -> None:
    text = main_module("lf")
    assert "import VersoPressExport\n" in text
    assert text.rstrip().endswith("(extraSteps := [VersoPress.Export.step])")


def test_press_problems_of_a_good_config() -> None:
    config = {"volumes": ["books/lean/", coq_volume()]}
    assert press_problems(config) == ()


def test_press_problems_of_a_missing_volume() -> None:
    (problem,) = press_problems({"volumes": "books/lean"})
    assert "books/coq/ 0 times" in problem


def test_press_problems_of_a_volume_named_twice() -> None:
    config = {"volumes": [coq_volume(), "books/coq"]}
    (problem,) = press_problems(config)
    assert "books/coq/ 2 times" in problem


def test_press_problems_of_a_wrong_order_and_cover() -> None:
    volume = coq_volume(order=["plf", "lf"], cover="c.svg")
    problems = press_problems({"volumes": [volume]})
    assert len(problems) == 2
    assert "order" in problems[0]
    assert "cover" in problems[1]


def test_press_problems_of_the_repository_config() -> None:
    config = tomllib.loads(PRESS_CONFIG.read_text(encoding="utf-8"))
    assert press_problems(config) == ()


def test_cover_paths_end_with_that_of_the_config() -> None:
    config = tomllib.loads(PRESS_CONFIG.read_text(encoding="utf-8"))
    root = BOOKS_DIR.parents[1]
    (volume,) = (
        table
        for table in config["volumes"]
        if isinstance(table, dict) and table["path"] == "books/coq/"
    )
    assert cover_paths()[-1].relative_to(root).as_posix() == volume["cover"]
    assert len(cover_paths()) == 8


def test_svg_references_are_files_only() -> None:
    root = etree.fromstring(
        '<svg xmlns="http://www.w3.org/2000/svg" '
        'xmlns:xlink="http://www.w3.org/1999/xlink">'
        "<!-- a comment -->"
        '<image xlink:href="photo.jpg"/><image href=" ../x.png "/>'
        '<use href="#mark"/><image href="data:image/png;base64,AA"/>'
        '<rect fill="url(#gradient)" style="fill: url(\'tile.png\')"/>'
        "<style>@import 'more.css'; @font-face { src: url(font.woff2) }"
        "</style></svg>"
    )
    assert svg_references(root) == (
        "photo.jpg",
        "../x.png",
        "tile.png",
        "font.woff2",
        "more.css",
    )


def test_reference_problems_name_every_file(tmp_path: Path) -> None:
    books = tmp_path / "books"
    (books / "lf").mkdir(parents=True)
    (books / "lf" / "photo.jpg").write_bytes(b"jpeg")
    (tmp_path / "original").mkdir()
    (tmp_path / "original" / "bg.jpg").write_bytes(b"jpeg")
    svg = books / "lf" / "cover.svg"
    problems = reference_problems(
        svg,
        (
            "photo.jpg",
            "gone.jpg",
            "../../original/bg.jpg",
            "https://example.org/bg.jpg",
        ),
        books,
    )
    assert len(problems) == 4
    assert "photo.jpg is another file" in problems[0]
    assert "gone.jpg does not exist" in problems[1]
    assert "../../original/bg.jpg is outside" in problems[2]
    assert "is a remote file" in problems[3]
    assert all("data: addresses" in problem for problem in problems)


def test_cover_problems_of_a_missing_cover(tmp_path: Path) -> None:
    (problem,) = cover_problems(tmp_path / "cover.svg")
    assert "does not exist" in problem


def test_cover_problems_of_a_broken_cover(tmp_path: Path) -> None:
    cover = tmp_path / "cover.svg"
    cover.write_text("<svg")
    (problem,) = cover_problems(cover)
    assert "not well-formed" in problem


def test_cover_problems_of_a_cover_with_a_photo_beside_it(
    tmp_path: Path,
) -> None:
    books = tmp_path / "books"
    books.mkdir()
    (books / "photo.jpg").write_bytes(b"jpeg")
    cover = books / "cover.svg"
    cover.write_text(
        '<svg xmlns="http://www.w3.org/2000/svg" '
        'xmlns:xlink="http://www.w3.org/1999/xlink">'
        '<image xlink:href="photo.jpg"/></svg>'
    )
    (problem,) = cover_problems(cover)
    assert "photo.jpg is" in problem


def test_cover_problems_of_a_self_contained_cover(tmp_path: Path) -> None:
    cover = tmp_path / "cover.svg"
    photo = "A" * 11_000_000
    cover.write_text(
        '<svg xmlns="http://www.w3.org/2000/svg" '
        'xmlns:xlink="http://www.w3.org/1999/xlink">'
        f'<image xlink:href="data:image/jpeg;base64,{photo}"/>'
        '<rect fill="url(#band)"/></svg>'
    )
    assert cover_problems(cover) == ()


def test_the_covers_are_self_contained() -> None:
    assert all(cover_problems(path) == () for path in cover_paths())


def test_the_lean_edition_has_a_self_contained_cover_of_its_own() -> None:
    config = tomllib.loads(PRESS_CONFIG.read_text(encoding="utf-8"))
    (volume,) = (
        table
        for table in config["volumes"]
        if isinstance(table, dict) and table["path"] == "books/lean/"
    )
    assert volume["cover"] == "books/lean/cover.svg"
    cover = BOOKS_DIR.parents[1] / volume["cover"]
    assert cover_problems(cover) == ()
    svg = read_svg(cover)
    text = "".join(svg.itertext())
    assert svg.get("viewBox") == "0 0 1200 1600"
    assert all(
        words in text
        for words in (
            "소프트웨어 기초",
            "Lean 판",
            "논리적 기초",
            "호어 논리",
            "타입 시스템",
            "비공식 한국어판",
        )
    )

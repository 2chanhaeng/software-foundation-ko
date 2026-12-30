"""Tests for the converter of the rendered books into Typst: reading the
pages, the model, the links, the emitter and the fidelity check.

Run from the project root:
    uv run --with lxml --with pytest pytest tools/tests
"""

import sys
from pathlib import Path

import lxml.html
import pytest

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

from sfko.typst_book import (  # noqa: E402
    numbering_differences,
    stale_files,
    write_files,
)
from sfko.typst_codelinks import links_table  # noqa: E402
from sfko.typst_emit import (  # noqa: E402
    BlockEmitter,
    EmitError,
    InlineContext,
    bnf_source,
    emit_chapter,
    emit_volume,
    hoist_spaces,
    is_wordy,
    label_name,
    render_inlines,
)
from sfko.typst_fidelity import block_text, code_texts  # noqa: E402
from sfko.typst_htmlcheck import (  # noqa: E402
    compare_volume_html,
    show_generated_content,
)
from sfko.typst_inventory import (  # noqa: E402
    PROSE,
    Kind,
    element_kinds,
    mapping_of,
)
from sfko.typst_links import (  # noqa: E402
    LinkError,
    VolumeIndex,
    resolve_href,
)
from sfko.typst_model import (  # noqa: E402
    Anchor,
    Bnf,
    BnfRow,
    BnfToken,
    Chapter,
    Citation,
    Code,
    CodeBlock,
    CodeSpan,
    Definitions,
    Details,
    Display,
    Edition,
    Emph,
    Epigraph,
    Exercise,
    External,
    Figure,
    Heading,
    Internal,
    Link,
    ListBlock,
    Output,
    Paragraph,
    Quiz,
    SoftBreak,
    Solution,
    Strong,
    Term,
    Text,
    TitlePage,
    Volume,
    block_paths,
)
from sfko.typst_pages import Element, Raw, read_node, read_nodes  # noqa: E402
from sfko.typst_read import (  # noqa: E402
    Context,
    ConversionError,
    fold_solutions,
    read_blocks,
)

INDEX = {
    "lf": VolumeIndex(
        {"Basics": "Basics/", "coq-Basics-day": "Basics/Data/", "x": ""},
        {"": "lf", "Basics/": "Basics", "Basics/Data/": "Basics-lab1"},
    ),
    "plf": VolumeIndex(
        {"Smallstep": "Smallstep/"}, {"Smallstep/": "Smallstep"}
    ),
}
CONTEXT = Context("lf", "Basics/", 1, INDEX)
SECTION_CONTEXT = Context("lf", "Basics/Data/", 2, INDEX)


def read(nodes: list, ctx: Context = CONTEXT) -> tuple:
    """The blocks of JSON nodes."""
    return read_blocks(ctx, read_nodes(nodes))


def element(tag: str, classes: str = "", *children, **attrs) -> list:
    """The JSON of an element."""
    pairs = [["class", classes]] if classes else []
    pairs += [[name.replace("_", "-"), value] for name, value in attrs.items()]
    return [tag, pairs, list(children)]


# --- Pages ---


def test_read_nodes_joins_text() -> None:
    nodes = read_nodes(["a", "", {"raw": "&#160;b"}, "c", element("em")])
    assert nodes == ("a\xa0bc", Element("em", (), ()))


def test_raw_markup_stays_raw() -> None:
    assert read_node({"raw": "<svg/>"}) == (Raw("<svg/>"),)


# --- Reading ---


def test_paragraph_inlines() -> None:
    blocks = read(
        [
            element(
                "p",
                "",
                "a ",
                element("em", "", "b"),
                element("strong", "", "c"),
                element("code", "", "d"),
                "\n",
                element("a", "", "e", href="Basics/#Basics"),
                element("a", "", "f", href="https://x.org"),
                element("a", "", "g", href="../plf/Smallstep/"),
                element("span", "permalink-widget inline", "🔗"),
            )
        ]
    )
    assert blocks == (
        Paragraph(
            (
                Text("a "),
                Emph((Text("b"),)),
                Strong((Text("c"),)),
                Code("d"),
                SoftBreak(),
                Link(Internal("lf", "Basics"), (Text("e"),)),
                Link(External("https://x.org"), (Text("f"),)),
                Link(Internal("plf", "Smallstep"), (Text("g"),)),
            )
        ),
    )


def test_heading_level_and_number() -> None:
    blocks = read(
        [element("h2", "", "1.2.\xa0Title", id="Basics-lab1")],
        SECTION_CONTEXT,
    )
    assert blocks == (Heading(3, "Basics-lab1", (Text("Title"),), "1.2."),)


def test_linked_code() -> None:
    pre = element(
        "pre",
        "language-coq",
        "\nInductive ",
        element("span", "", "day", id="coq-Basics-day"),
        " : ",
        element("a", "", "day", href="Basics/Data/#coq-Basics-day"),
        ".\n",
    )
    assert read([pre]) == (
        CodeBlock(
            "Inductive day : day.",
            "coq",
            (
                CodeSpan(10, 13, anchor="coq-Basics-day"),
                CodeSpan(16, 19, target=Internal("lf", "coq-Basics-day")),
            ),
        ),
    )


def test_lean_code_keeps_visible_text_only() -> None:
    code = element(
        "code",
        "hl lean block",
        element("span", "keyword token", "def"),
        element("span", "inter-text", " "),
        element(
            "span",
            "has-info warning",
            element(
                "span",
                "hover-container",
                element("span", "hover-info messages", "hidden"),
            ),
            element("span", "const token", "x", id="X"),
        ),
        element(
            "span",
            "tactic",
            element("label", "", element("span", "keyword token", "rfl")),
            element("input", "tactic-toggle", type="checkbox"),
            element("span", "tactic-state", "⊢ goal"),
        ),
        "\n",
    )
    assert read([code]) == (CodeBlock("def xrfl", "lean"),)


def test_lean_output_goal() -> None:
    goal = element(
        "span",
        "goal",
        element(
            "span",
            "labeled-case",
            element("label", "case-label", element("span", "goal-name", "s")),
            element(
                "span",
                "hypotheses",
                element(
                    "span",
                    "hypothesis",
                    element("span", "name", "n"),
                    element("span", "colon", ":"),
                    element("span", "type", "Nat"),
                ),
            ),
            element(
                "span", "conclusion", element("span", "prefix", "⊢ "), "P"
            ),
        ),
    )
    pre = element(
        "pre",
        "hl lean lean-output error",
        element("span", "verso-message", "unsolved\n", goal),
    )
    assert read([pre]) == (Output("error", "unsolved\ncase s\nn : Nat\n⊢ P"),)


def test_exercise_quiz_solution_details() -> None:
    header = element(
        "p",
        "sf-exercise-header",
        element("strong", "sf-exercise-label", "연습문제"),
        " ",
        element("strong", "sf-exercise-stars", "★★"),
        " ",
        element("em", "sf-exercise-name", "(nand)"),
        element("strong", "sf-exercise-level", " (선택)"),
    )
    exercise = element(
        "div", "sf-exercise stars-2", header, element("p", "", "x")
    )
    solution = element(
        "details",
        "sf-quiz-solution",
        element(
            "summary",
            "sf-summary",
            element("strong", "", "해답"),
            element("span", "sf-quiz-solution-show", " 보기"),
        ),
        element("div", "sf-quiz-solution-body", element("p", "", "s")),
    )
    quiz = element(
        "div",
        "sf-quiz",
        element("p", "sf-quiz-label", element("strong", "", "퀴즈")),
        element("p", "", "q"),
        solution,
    )
    details = element(
        "details",
        "sf-details",
        element("summary", "sf-summary", element("strong", "", "요약")),
        element("p", "", "d"),
    )
    assert read([exercise, quiz, details]) == (
        Exercise(2, "nand", (Paragraph((Text("x"),)),), optional=True),
        Quiz(
            (
                Paragraph((Text("q"),)),
                Solution((Paragraph((Text("s"),)),)),
            )
        ),
        Details((Text("요약"),), (Paragraph((Text("d"),)),)),
    )


def test_display_bnf_quote_figure() -> None:
    display = element(
        "div",
        "sf-display-centered",
        element("pre", "", element("code", "", "a\n  b\n")),
    )
    row = element(
        "tr",
        "",
        element("td", "bnf-lhs", element("em", "bnf-nt", "a")),
        element("td", "bnf-sep", "::="),
        element(
            "td",
            "bnf-alt",
            element("em", "bnf-nt", "a"),
            {"raw": " "},
            element("strong", "bnf-kw", "+"),
        ),
        element("td", "bnf-note", "(sum)"),
    )
    grammar = element("div", "sf-bnf", element("table", "", row))
    quote = element("div", "sf-quote", element("p", "", "q"))
    figure = element(
        "div",
        "diagram",
        {"raw": "<svg viewBox='0 0 1 1'/>"},
        style="width: 28em",
    )
    assert read([display, grammar, quote, figure]) == (
        Display("a\n  b", centered=True),
        Bnf(
            (
                BnfRow(
                    "a",
                    "::=",
                    (
                        BnfToken("nonterminal", "a"),
                        BnfToken("space", " "),
                        BnfToken("terminal", "+"),
                    ),
                    "sum",
                ),
            )
        ),
        Epigraph((Paragraph((Text("q"),)),)),
        Figure("", "<svg viewBox='0 0 1 1'/>", "", "28em"),
    )


def test_exercise_designations() -> None:
    def header(level: str) -> list:
        return element(
            "div",
            "sf-exercise stars-1",
            element(
                "p",
                "sf-exercise-header",
                element("strong", "sf-exercise-label", "연습문제"),
                " ",
                element("strong", "sf-exercise-stars", "★"),
                " ",
                element("em", "sf-exercise-name", "(e)"),
                element("strong", "sf-exercise-level", level),
            ),
        )

    assert read([header(" (고급, 수동 채점)")]) == (
        Exercise(1, "e", (), advanced=True, manual=True),
    )
    with pytest.raises(ConversionError):
        read([header(" (수동 채점, 고급)")])


def test_solutions_go_into_quizzes() -> None:
    solution = Solution((Paragraph((Text("s"),)),))
    blocks = (
        Quiz((Paragraph((Text("q"),)),)),
        solution,
        Paragraph(()),
        solution,
    )
    assert fold_solutions(blocks) == (
        Quiz((Paragraph((Text("q"),)), solution)),
        Paragraph(()),
        solution,
    )


def test_lists_and_definitions() -> None:
    nested = element(
        "ol",
        "",
        element("li", "", element("p", "", "a"), element("pre", "", "c")),
        start="3",
    )
    terms = element(
        "dl",
        "",
        element("dt", "", " ", element("code", "", "t")),
        element("dd", "", element("p", "", "d")),
    )
    blocks = read([element("ul", "", element("li", "", "x", nested)), terms])
    assert blocks[0] == ListBlock(
        False,
        1,
        (
            (
                Paragraph((Text("x"),)),
                ListBlock(
                    True,
                    3,
                    ((Paragraph((Text("a"),)), CodeBlock("c")),),
                ),
            ),
        ),
    )
    assert blocks[1].items[0].term == (Code("t"),)


def marginalia(*children) -> list:
    """Verso's marginal note holding a citation."""
    return element(
        "span",
        "marginalia",
        element("span", "note", element("span", "citation", *children)),
    )


def test_anchors_terms_citations() -> None:
    paragraph = element(
        "p",
        "",
        element("span", "", element("strong", "", "[A 1]"), id="Bib-A"),
        element(
            "span",
            "def-technical-term",
            element("em", "", "term"),
            id="--tech-term-x",
        ),
        " 예: ",
        "Pierce",
        " ",
        element("em", "", "et al."),
        " (2002)",
        marginalia("B. Pierce (2002). ", element("em", "", "TAPL")),
        "에서",
    )
    assert read([paragraph]) == (
        Paragraph(
            (
                Anchor("Bib-A", (Strong((Text("[A 1]"),)),)),
                Term("--tech-term-x", (Emph((Text("term"),)),)),
                Text(" 예: "),
                Citation(
                    (
                        Text("Pierce "),
                        Emph((Text("et al."),)),
                        Text(" (2002)"),
                    ),
                    (Text("B. Pierce (2002). "), Emph((Text("TAPL"),))),
                ),
                Text("에서"),
            )
        ),
    )


@pytest.mark.parametrize(
    "before",
    ("Smith (2002)", "(Pierce, 2002)", "Pierce, 2002)", "Pierce"),
)
def test_citations_in_parentheses(before: str) -> None:
    paragraph = element(
        "p", "", "책 ", before, marginalia("B. Pierce (2002). T")
    )
    if before == "(Pierce, 2002)":
        blocks = read([paragraph])
        assert blocks[0].children[0] == Text("책 ")
        assert blocks[0].children[1].short == (Text("(Pierce, 2002)"),)
    elif before == "Pierce, 2002)":
        assert read([paragraph])[0].children[1].short == (
            Text("Pierce, 2002)"),
        )
    else:
        with pytest.raises(ConversionError):
            read([paragraph])


def test_title_page() -> None:
    page = element(
        "div",
        "titlepage",
        element("h1", "", "\xa0Title", id="lf"),
        element(
            "div",
            "authors",
            element("span", "author", "A"),
            element("span", "author", "B"),
        ),
        element("p", "", "note"),
    )
    assert read([page], Context("lf", "", 0, INDEX)) == (
        TitlePage(
            "lf", (Text("Title"),), ("A", "B"), (Paragraph((Text("note"),)),)
        ),
    )


@pytest.mark.parametrize(
    "node",
    (
        element("div", "unknown"),
        element("p", "", element("span", "mystery", "x")),
        element("code", "hl lean block", element("span", "mystery", "x")),
        element("pre", "language-coq", element("em", "", "x")),
        element("p", "", element("a", "", "x", href="Nowhere/#y")),
    ),
)
def test_unknown_elements_fail(node: list) -> None:
    with pytest.raises(ConversionError):
        read([node])


# --- Links ---


@pytest.mark.parametrize(
    ("href", "target"),
    (
        ("Basics/#Basics", Internal("lf", "Basics")),
        ("Basics/Data/#coq-Basics-day", Internal("lf", "coq-Basics-day")),
        ("#x", Internal("lf", "x")),
        ("Basics/", Internal("lf", "Basics")),
        ("../plf/Smallstep/", Internal("plf", "Smallstep")),
        ("../plf/Smallstep/#Smallstep", Internal("plf", "Smallstep")),
        ("https://x.org/a?b#c", External("https://x.org/a?b#c")),
    ),
)
def test_resolve_href(href: str, target: object) -> None:
    assert resolve_href(INDEX, "lf", href) == target


@pytest.mark.parametrize(
    "href",
    (
        "Basics/#nothing",
        "Other/#Basics",
        "../vfa/Sort/",
        "find/?domain=x",
        "javascript:x",
        "Nowhere/",
    ),
)
def test_resolve_href_fails(href: str) -> None:
    with pytest.raises(LinkError):
        resolve_href(INDEX, "lf", href)


# --- Inventory ---


def test_inventory_kinds() -> None:
    section = Element(
        "section",
        (),
        read_nodes(
            [
                element("p", "", element("em", "", "x")),
                element(
                    "code", "hl lean block", element("span", "tactic-state")
                ),
                element("div", "strange"),
            ]
        ),
    )
    kinds = tuple(kind for kind, _ in element_kinds(section, PROSE, "here"))
    assert Kind(PROSE, "p", (), ()) in kinds
    assert Kind("lean-code", "span", ("tactic-state",), ()) in kinds
    assert mapping_of(Kind(PROSE, "div", ("strange",), ())) is None
    assert mapping_of(Kind(PROSE, "em", (), ())).startswith("`_…_`")


# --- Emitting ---


def render(inlines: tuple) -> str:
    """Inlines as markup at the start of a line."""
    return render_inlines(InlineContext("lf"), inlines, line_start=True)


def test_is_wordy() -> None:
    assert is_wordy("a") and is_wordy("1") and is_wordy("é")
    assert not is_wordy("한") and not is_wordy("漢") and not is_wordy(" ")
    assert not is_wordy("")


@pytest.mark.parametrize(
    ("inlines", "expected"),
    (
        ((Emph((Text("강조"),)), Text("된")), "_강조_된"),
        ((Text("단어"), Strong((Text("굵게"),)), Text("와")), "단어*굵게*와"),
        ((Text("x"), Emph((Text("y"),)), Text("z")), "x#emph[y]z"),
        ((Emph((Text("y"),)), Text("z")), "#emph[y]z"),
        ((Text("x"), Emph((Text("y"),))), "x#emph[y]"),
        ((Emph((Text(" y"),)),), "#emph[ y]"),
        ((Emph((Text("a"), Emph((Text("b"),)))),), "#emph[a#emph[b]]"),
        ((Strong((Text("[A]"),)),), "*\\[A\\]*"),
        ((Code("a b"), Text("를")), "`a b`를"),
        ((Code("def x", "lean"),), "`def x`"),
        ((Code("a`b"),), '#raw("a`b")'),
        (
            (Link(External("https://x.org"), (Text("https://x.org"),)),),
            '#link("https://x.org")',
        ),
        (
            (Link(Internal("lf", "Basics"), (Text("장"),)), Text("(x)")),
            "#link(<lf-Basics>)[장]\\(x)",
        ),
        (
            (Link(Internal("plf", "Hoare"), (Text("호어"),)),),
            "#xlink(<plf-Hoare>)[호어]",
        ),
        (
            (Link(Internal("vc", "vc"), (Text("6권"),)),),
            "#xlink(<vc>)[6권]",
        ),
        (
            (Anchor("Bib-A", (Strong((Text("[A]"),)),)), Text(".")),
            "#anchor(<lf-Bib-A>)[*\\[A\\]*]\\.",
        ),
        (
            (Term("--t", (Text("항"),)),),
            "#anchor(<lf---t>)[항]",
        ),
        (
            (Citation((Text("A (1)"),), (Text("A. B (1)."),)), Text("은")),
            "#citation[A (1)][A. B (1).]은",
        ),
        ((Text("x"), Strong((Text("y"),))), "x#strong[y]"),
        ((Text("("), Emph((Text("y"),)), Text(")")), "(_y_)"),
        ((Text("- a"), SoftBreak(), Text("+ b")), "\\- a\n\\+ b"),
        ((Text("a"), SoftBreak(), Text("b")), "a\nb"),
    ),
)
def test_render_inlines(inlines: tuple, expected: str) -> None:
    assert render(inlines) == expected


def test_hoist_spaces() -> None:
    inlines = (Text("a"), Emph((Text(" b "), Strong((SoftBreak(),)))))
    assert hoist_spaces(inlines) == (
        Text("a"),
        Text(" "),
        Emph((Text("b"),)),
        Text(" "),
        SoftBreak(),
    )
    emitter = BlockEmitter("lf")
    assert emitter.block(Paragraph((Text("가"), Emph((Text(" 나"),))))) == (
        "가 _나_"
    )


@pytest.mark.parametrize(
    ("volume", "anchor", "expected"),
    (
        ("lf", "Basics", "lf-Basics"),
        ("lf", "lf", "lf"),
        ("ts", "--tech-term-______", "ts---tech-term-______"),
    ),
)
def test_label_name(volume: str, anchor: str, expected: str) -> None:
    assert label_name(Internal(volume, anchor)) == expected


@pytest.mark.parametrize(
    ("volume", "anchor"),
    (("lf", "a.b"), ("lf", "a:b"), ("lf", "loc-1"), ("l-f", "x"), ("lf", "")),
)
def test_label_name_fails(volume: str, anchor: str) -> None:
    with pytest.raises(EmitError):
        label_name(Internal(volume, anchor))


def test_emit_elements() -> None:
    emitter = BlockEmitter("lf")
    exercise = Exercise(
        2, "n", (Paragraph((Text("x"),)),), advanced=True, optional=True
    )
    assert emitter.block(exercise) == (
        '#exercise(stars: 2, name: "n", level: "advanced", optional: true)'
        "[\nx\n]"
    )
    assert emitter.block(Exercise(1, "m", ())) == (
        '#exercise(stars: 1, name: "m")[]'
    )
    assert emitter.block(Display("a\n  b", centered=True)) == (
        "#display(centered: true, ```\na\n  b\n```)"
    )
    assert emitter.block(Output("error", "o")) == (
        '#output(severity: "error", ```\no\n```)'
    )
    assert emitter.block(Details((Text("요약"),), ())) == (
        "#details(summary: [요약])[]"
    )
    assert emitter.block(Figure("r.svg", "<svg/>", 'a "b"', "28em")) == (
        '#diagram(width: 28em, image("figures/r.svg", alt: "a \\"b\\""))'
    )
    assert emitter.block(Figure("r.svg", "<svg/>")) == (
        '#diagram(image("figures/r.svg"))'
    )
    with pytest.raises(EmitError):
        emitter.block(Figure("r.svg", "<svg/>", "", "28 em"))
    linked = CodeBlock("x", "coq", (CodeSpan(0, 1, anchor="x"),), "3")
    assert emitter.block(linked) == "#linked(3)[```coq\nx\n```]"


def bnf_row(lhs: str, separator: str, *words: tuple, note: str = "") -> BnfRow:
    """A row of a grammar whose tokens are separated by single spaces."""
    tokens = tuple(BnfToken(kind, text) for kind, text in words)
    spaced = tuple(
        token
        for index, word in enumerate(tokens)
        for token in ((BnfToken("space", " "),) if index else ()) + (word,)
    )
    return BnfRow(lhs, separator, spaced, note)


def test_bnf_source() -> None:
    grammar = Bnf(
        (
            bnf_row("a", "::=", ("nonterminal", "nat")),
            bnf_row(
                "",
                "|",
                ("nonterminal", "a"),
                ("terminal", '"+'),
                ("metavariable", "x"),
                note="덧셈",
            ),
            bnf_row("", "|", ("ellipsis", "…")),
            bnf_row("tm", "::=", ("terminal", "\\")),
        )
    )
    assert bnf_source(grammar) == (
        'a ::= nat\n    | a "\\"+" _x ("덧셈")\n    | "..." ;\ntm ::= "\\\\" ;'
    )
    assert BlockEmitter("lf").block(grammar).startswith("```bnf\na ::= ")
    with pytest.raises(EmitError):
        bnf_source(Bnf((bnf_row("a", "::=", ("terminal", "...")),)))
    with pytest.raises(EmitError):
        bnf_source(Bnf((bnf_row("", "|", ("nonterminal", "x")),)))


def chapter(blocks: tuple, name: str = "Basics") -> Chapter:
    """A chapter of volume lf."""
    return Chapter("lf", f"{name}/", name, name, blocks)


def test_emit_chapter() -> None:
    title = Heading(1, "Basics", (Text("기초"),), "2.")
    code = CodeBlock("x", "coq", (CodeSpan(0, 1, anchor="coq-x"),), "1")
    assert emit_chapter(chapter((title, code))) == (
        '#import "/lib/sf.typ": *\n'
        "#show: chapter\n"
        '#let linked = link-table(read("basics.links.tsv"))\n\n'
        "= 기초 <lf-Basics>\n\n"
        "#linked(1)[```coq\nx\n```]\n"
    )
    unnumbered = Chapter(
        "lf", "Lic/", "Lic", "License", (Heading(1, "License", ()),)
    )
    assert emit_chapter(unnumbered, numbered=True).splitlines()[1] == (
        '#show: chapter.with(numbered: false, file: "Lic")'
    )


def test_links_table_places_like_verso() -> None:
    text = "(* day *) Definition day := day_x day.\nday."
    spans = (
        CodeSpan(21, 24, anchor="coq-day"),
        CodeSpan(34, 37, target=Internal("lf", "coq-day")),
        CodeSpan(39, 42, target=External("https://r.org/#a")),
    )
    table = links_table(
        chapter((Heading(1, "Basics", ()), CodeBlock(text, "coq", spans, "1")))
    )
    assert table == (
        "// lf/Basics: 코드 블록의 링크와 정의 앵커\n\n"
        "[1]\n"
        "def\t0\tday\tlf-coq-day\n"
        "ref\t0\tday\t<lf-coq-day>\n"
        "ref\t0\tday\thttps://r.org/#a\n"
    )
    inside_comment = CodeBlock(
        text, "coq", (CodeSpan(3, 6, anchor="coq-day"),), "1"
    )
    with pytest.raises(EmitError):
        links_table(chapter((Heading(1, "Basics", ()), inside_comment)))


def test_emit_volume() -> None:
    page = TitlePage(
        "lf", (Text("논리"),), ("A",), (Paragraph((Text("주"),)),)
    )
    volume = Volume("coq", "lf", page, (chapter((Heading(1, "Basics", ()),)),))
    assert emit_volume(volume) == (
        '#import "/lib/sf.typ": *\n'
        "#show: volume.with(\n"
        '  id: "lf",\n'
        "  title: [논리],\n"
        '  authors: ("A",),\n'
        "  notes: [\n"
        "    주\n"
        "  ],\n"
        ")\n\n"
        '#include "basics.typ"\n'
    )


def test_numbering_differences() -> None:
    def numbered(name: str, *numbers: str) -> Chapter:
        headings = tuple(
            Heading(n.count("."), f"{name}-{n}", (), n) for n in numbers
        )
        return chapter(headings, name)

    page = TitlePage("lf", (), (), ())
    good = (
        numbered("A", "1.", "1.1.", "1.1.1.", "1.2."),
        numbered("B", "2.", "2.1."),
        chapter((Heading(1, "L", ()), Heading(2, "L-1", ())), "L"),
    )
    edition = Edition("lean", "", "", (Volume("lean", "lf", page, good),))
    assert numbering_differences(edition) == ()
    bad = (numbered("A", "1.", "1.2."),)
    edition = Edition("lean", "", "", (Volume("lean", "lf", page, bad),))
    assert numbering_differences(edition) == (
        "lf/A A-1.2.: '1.2.', Typst '1.1.'",
    )


def test_write_files_keeps_other_files(tmp_path: Path) -> None:
    (tmp_path / "lf").mkdir()
    (tmp_path / "lf" / "old.typ").write_text("old")
    (tmp_path / "lf" / "notes.md").write_text("mine")
    (tmp_path / "snippets").mkdir()
    (tmp_path / "snippets" / "x.typ").write_text("shared")
    (tmp_path / "profile.toml").write_text("key = 1")
    files = {"main.typ": "m", "lf/basics.typ": "b"}
    assert stale_files(tmp_path, files, ("lf",)) == ("lf/old.typ",)
    assert write_files(tmp_path, files, ("lf",)) == ("lf/old.typ",)
    assert sorted(
        p.relative_to(tmp_path).as_posix()
        for p in tmp_path.rglob("*")
        if p.is_file()
    ) == [
        "lf/basics.typ",
        "lf/notes.md",
        "main.typ",
        "profile.toml",
        "snippets/x.typ",
    ]


def test_emit_blocks() -> None:
    emitter = BlockEmitter("lf")
    assert (
        emitter.block(Heading(2, "Basics-lab1", (Text("소개"),)))
        == "== 소개 <lf-Basics-lab1>"
    )
    assert emitter.block(CodeBlock("a\n  b", "lean")) == "```lean\na\n  b\n```"
    listing = ListBlock(
        True,
        3,
        (
            (Paragraph((Text("a"),)), CodeBlock("x\ny", "coq")),
            (Paragraph((Text("b"),)),),
        ),
    )
    assert emitter.block(listing) == (
        "3. a\n\n  ```coq\n  x\n  y\n  ```\n\n4. b"
    )
    assert emitter.block(
        ListBlock(False, 1, ((Paragraph((Text("a"),)),),))
    ) == ("- a")


# --- Fidelity ---


def test_fidelity_text() -> None:
    exercise = Exercise(
        2, "n", (Paragraph((Text("x"),)),), optional=True, manual=True
    )
    expected = "연습문제 ★★ (n) (선택, 수동 채점)x"
    assert "".join(block_text(exercise)) == expected
    quiz = Quiz((Solution((CodeBlock("c"),)),))
    assert "".join(block_text(quiz)) == "퀴즈해답 보기c"
    assert tuple(code_texts((quiz, Display("d"), Output("error", "o")))) == (
        "c",
        "d",
        "o",
    )


def test_block_paths() -> None:
    blocks = (
        Paragraph(()),
        Quiz((Paragraph(()), Solution((CodeBlock("c"),)))),
        Definitions(()),
    )
    assert tuple(path for path, _ in block_paths(blocks)) == (
        (0,),
        (1,),
        (1, 0),
        (1, 1),
        (1, 1, 0),
        (2,),
    )


# --- Typst's HTML ---

TYPST_HTML = (
    "<!DOCTYPE html><html><head></head><body>"
    '<div class="sf-cover"><img src="x.svg"></div>'
    '<div class="titlepage"><h1 id="lf">논리</h1>'
    '<div class="authors"><span class="author">A</span>, '
    '<span class="author">B</span></div>'
    "<p>주</p></div>"
    '<nav role="doc-toc"><h2>차례</h2></nav>'
    '<h2 id="lf-Basics">기초</h2>'
    '<p>책 Pierce (2002)<sup role="doc-noteref"><a href="#n">1</a></sup></p>'
    '<pre class="language-coq"><span id="lf-coq-x">x</span> '
    '<a href="#lf-coq-x">x</a></pre>'
    '<section role="doc-endnotes"><ol><li>'
    '<span class="citation">B. Pierce (2002).</span></li></ol></section>'
    "</body></html>"
)


def html_volume() -> Volume:
    """A volume of one chapter: a citation and a linked block."""
    code = CodeBlock(
        "x x",
        "coq",
        (
            CodeSpan(0, 1, anchor="coq-x"),
            CodeSpan(2, 3, target=Internal("lf", "coq-x")),
        ),
        "1",
    )
    paragraph = Paragraph(
        (
            Text("책 "),
            Citation((Text("Pierce (2002)"),), (Text("B. Pierce (2002)."),)),
        )
    )
    title = Heading(1, "Basics", (Text("기초"),))
    page = TitlePage(
        "lf", (Text("논리"),), ("A", "B"), (Paragraph((Text("주"),)),)
    )
    return Volume("coq", "lf", page, (chapter((title, paragraph, code)),))


def test_generated_content_is_shown() -> None:
    tree = lxml.html.fromstring(
        '<div><div class="authors"><span class="author">A</span>, '
        '<span class="author">B</span></div><summary><strong>해답</strong>'
        '<span class="sf-quiz-solution-show" data-label=" 보기"></span>'
        "</summary></div>"
    ).getroottree()
    show_generated_content(tree)
    assert tree.getroot().text_content() == "AB해답 보기"


def test_typst_html_matches(tmp_path: Path) -> None:
    file = tmp_path / "lf.html"
    file.write_text(TYPST_HTML)
    assert compare_volume_html(html_volume(), file) == ()


@pytest.mark.parametrize(
    ("old", "new", "kind"),
    (
        ("책 Pierce", "책 Pierce!", "text"),
        (" <a", "<a", "code block 0 of 1/1"),
        ('<a href="#lf-coq-x">x</a>', "x", "code links, anchors"),
        ("B. Pierce", "C. Pierce", "footnote 1"),
        ("<p>주</p>", "", "title page"),
        ('id="lf-Basics"', 'id="lf-Other"', "chapter"),
    ),
)
def test_typst_html_differences(
    tmp_path: Path, old: str, new: str, kind: str
) -> None:
    file = tmp_path / "lf.html"
    file.write_text(TYPST_HTML.replace(old, new))
    kinds = tuple(d.kind for d in compare_volume_html(html_volume(), file))
    assert kind in kinds


# --- The converter never writes into typst/ ---


def test_converter_refuses_the_manuscripts(tmp_path: Path) -> None:
    import sf_typst

    typst = Path(sf_typst.TYPST_DIR)
    assert sf_typst.protected(typst)
    assert sf_typst.protected(typst / "lean" / "lf")
    assert sf_typst.protected(typst / ".." / "typst")
    assert not sf_typst.protected(tmp_path / "typst")
    assert not sf_typst.protected(typst.parent / "_typst")


def test_converter_requires_out() -> None:
    import subprocess

    done = subprocess.run(
        (sys.executable, str(Path(__file__).parents[1] / "sf_typst.py")),
        capture_output=True,
        text=True,
        check=False,
    )
    assert done.returncode == 2
    assert "--out" in done.stderr


def test_converter_seeds_a_root(tmp_path: Path) -> None:
    import sf_typst

    sf_typst.seed_root(tmp_path, ("coq", "lean"))
    assert (tmp_path / "lib" / "sf.typ").is_file()
    assert (tmp_path / "lean" / "profile.toml").is_file()

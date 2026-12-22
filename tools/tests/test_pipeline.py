"""Tests for the segment markup round trip and link handling.

Run from the project root:
    uv run --with lxml --with pytest pytest tools/tests
"""

import sys
from pathlib import Path

import lxml.html
import pytest

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

from lxml import etree  # noqa: E402

from sfko.build_chapter import (  # noqa: E402
    polish,
    render_comment,
    render_inline,
    render_segment,
    resolve_href,
)
from sfko.extract import (  # noqa: E402
    Extraction,
    auto_translation,
    child_nodes,
    clean,
    simplify,
    walk,
)
from sfko.images import (  # noqa: E402
    SVG_NS,
    XLINK_HREF,
    inline_svg,
)

CODE = '<span class="inlinecode">x</span>'
LINK = ["a", {"href": "https://example.org/"}]


def segment(table: dict, kind: str = "p", src: str = "") -> dict:
    return {"id": 1, "kind": kind, "src": src, "table": table, "auto": None}


def doc(html: str) -> lxml.html.HtmlElement:
    return lxml.html.fromstring(
        f'<div id="main"><div class="doc">{html}</div></div>'
    )


def test_opaque_placeholder_is_restored_verbatim() -> None:
    rendered = render_inline(
        segment({"c1": CODE}), "값 <c1>anything</c1> 입니다"
    )
    assert rendered.errors == ()
    assert rendered.xhtml == f"값 {CODE} 입니다"


def test_link_and_emphasis_are_rebuilt() -> None:
    rendered = render_inline(
        segment({"a1": LINK}), "<a1>여기</a1>를 <i>꼭</i> 보세요"
    )
    assert rendered.errors == ()
    assert rendered.xhtml == (
        '<a href="https://example.org/">여기</a>를 <i>꼭</i> 보세요'
    )


@pytest.mark.parametrize(
    ("text", "fragment"),
    [
        ("코드가 없습니다", "<c1> 가 빠졌습니다"),
        ("<c1>x</c1> 와 <c2>y</c2>", "원문에 없는 자리표시자 <c2>"),
        ("<c1>x</c1> <i>열림", "닫히지 않은 태그 <i>"),
        ("<c1>x</c1> <span>새 태그</span>", "알 수 없는 태그"),
        ("<c1>x</c1> </b>", "짝이 맞지 않는 닫는 태그"),
    ],
)
def test_broken_markup_is_reported(text: str, fragment: str) -> None:
    rendered = render_inline(segment({"c1": CODE}), text)
    assert any(fragment in error for error in rendered.errors)


def test_link_placeholder_may_appear_only_once() -> None:
    rendered = render_inline(
        segment({"a1": LINK}), "<a1>하나</a1> <a1>둘</a1>"
    )
    assert any("한 번만" in error for error in rendered.errors)


def test_opaque_placeholder_may_repeat() -> None:
    rendered = render_inline(segment({"c1": CODE}), "<c1>x</c1>, <c1>x</c1>")
    assert rendered.errors == ()


def test_entities_and_stray_angle_brackets_are_escaped() -> None:
    rendered = render_inline(segment({}), "a &lt; b 이고 c > d &amp; e")
    assert rendered.errors == ()
    assert rendered.xhtml == "a &lt; b 이고 c &gt; d &amp; e"


def test_comment_keeps_layout_and_delimiters() -> None:
    rendered = render_comment("(* 첫 줄\n     둘째 줄 *)")
    assert rendered.errors == ()
    assert rendered.xhtml == ("(* 첫 줄<br/>\n     둘째 줄 *)")
    assert render_comment("주석 기호 없음").errors


def test_untranslated_prose_is_a_warning_not_an_error() -> None:
    src = "This paragraph was left in English by mistake."
    rendered = render_segment(segment({}, src=src), src)
    assert rendered.errors == ()
    assert rendered.warnings


@pytest.mark.parametrize(
    ("src", "expected"),
    [
        (
            "Exercise: 1 star, standard (nandb)",
            "연습문제: 별 1개, 표준 (nandb)",
        ),
        (
            "Exercise: 3 stars, advanced, optional (foo)",
            "연습문제: 별 3개, 고급, 선택 (foo)",
        ),
        (
            "Exercise: 2 stars, standard, especially useful (bar)",
            "연습문제: 별 2개, 표준, 특히 유용 (bar)",
        ),
        ("Exercise: 2 stars, standard: write a proof", None),
        ("Introduction", None),
    ],
)
def test_exercise_headings_are_translated_mechanically(
    src: str, expected: str | None
) -> None:
    assert auto_translation("h4", src) == expected


def test_adjacent_inline_code_becomes_one_placeholder() -> None:
    root = doc(
        'because <span class="inlinecode">n</span> '
        '<span class="inlinecode">≤</span> '
        '<span class="inlinecode">X</span>, we win'
    )
    table: dict = {}
    text = simplify(child_nodes(root[0]), table)
    assert text == "because <c1>n ≤ X</c1>, we win"
    assert table["c1"].count("inlinecode") == 3


def test_walk_makes_paragraphs_and_markers() -> None:
    root = doc(
        '<a id="lab1"></a><h1 class="section">Title here</h1>'
        'First paragraph. <div class="paragraph"> </div> Second one.'
    )
    clean(root)
    extraction = Extraction()
    walk(root[0], "always", extraction)
    html = lxml.html.tostring(root[0], encoding="unicode")
    assert [seg["kind"] for seg in extraction.segments] == ["h1", "p", "p"]
    assert '<h1 class="section" id="lab1"><sfseg n="1">' in html
    assert html.count("<p>") == 2
    assert "paragraph" not in html


def test_links_stay_local_or_go_to_the_site() -> None:
    origin = "text/lf/Basics.xhtml"
    anchors = {"lab1": origin, "lab9": "text/lf/Basics-2.xhtml"}
    args = ("lf", "Basics", origin, anchors)
    assert resolve_href("#lab1", *args) == "#lab1"
    assert resolve_href("Basics.html#lab9", *args) == "Basics-2.xhtml#lab9"
    assert resolve_href("Lists.html#lab3", *args) == (
        "https://softwarefoundations.cis.upenn.edu/lf-current/Lists.html#lab3"
    )
    assert resolve_href("https://rocq-prover.org/", *args) == (
        "https://rocq-prover.org/"
    )
    assert resolve_href("#gone", *args).startswith("https://")


def test_polish_untightens_braces_and_blocks_multiline_code() -> None:
    main = etree.fromstring(
        "<main><p>see <span class='inlinecode'>{{P}}<br/>\n"
        "  x<span style='letter-spacing:-.4em;'>}</span>}</span>"
        " and <span class='inlinecode'>a\nb</span>"
        " <span style='letter-spacing:-.2em;'>-</span></p></main>"
    )
    polish(main)
    block, inline = (
        span
        for span in main.iter("span")
        if (span.get("class") or "").startswith("inlinecode")
    )
    assert block.get("class") == "inlinecode block"
    assert "".join(block.itertext()) == "{{P}}  x}}"
    assert inline.get("class") == "inlinecode"
    assert inline.text == "a b"
    assert b"letter-spacing:-.4em" not in etree.tostring(main)
    assert b"letter-spacing:-.2em" in etree.tostring(main)


def test_inline_svg_copies_the_photo_and_fits_the_page(tmp_path: Path) -> None:
    photo = tmp_path / "photos" / "bg.jpg"
    photo.parent.mkdir()
    photo.write_bytes(b"jpeg")
    svg = tmp_path / "art" / "cover.svg"
    svg.parent.mkdir()
    svg.write_text(
        '<svg xmlns="http://www.w3.org/2000/svg" '
        'xmlns:xlink="http://www.w3.org/1999/xlink" viewBox="0 0 10 20" '
        'width="10" height="20"><title>표지</title>'
        '<image xlink:href="../photos/bg.jpg" width="10" height="20"/></svg>'
    )
    art = inline_svg(svg, "text/cover.xhtml", "lf", "cover-art", True)
    root = etree.fromstring(art.markup)
    image = root.find(f"{{{SVG_NS}}}image")
    assert image.get(XLINK_HREF) == "../media/lf/bg.jpg"
    assert [item.href for item in art.resources] == ["media/lf/bg.jpg"]
    assert art.resources[0].data == b"jpeg"
    assert (root.get("width"), root.get("height")) == ("100%", "100%")
    assert root.get("aria-label") == "표지"
    figure = etree.fromstring(
        inline_svg(svg, "text/lf/_title.xhtml", "lf", "figure").markup
    )
    assert figure.get("width") is None
    assert figure.get("class") == "figure"

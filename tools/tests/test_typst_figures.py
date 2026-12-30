"""Tests for tools/sfko/typst_figures.py: the HTML site's figures drawn in
currentColor go into their pages.

Run from the project root:
    uv run --with lxml --with pytest pytest tools/tests
"""

import base64
import re
import sys
import xml.etree.ElementTree as ElementTree
from pathlib import Path

import pytest

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

from sfko.typst_figures import (  # noqa: E402
    FIGURE_CLASS,
    SVG_NAMESPACE,
    Place,
    inline_figure,
    inline_page,
    write_site,
)

ROOT = Path(__file__).resolve().parents[2]
TYPST_ROOT = ROOT / "typst"
STYLESHEET = TYPST_ROOT / "lib" / "html" / "sf.css"
SVG_START = (
    '<svg xmlns="http://www.w3.org/2000/svg" '
    'xmlns:xlink="http://www.w3.org/1999/xlink" version="1.1" '
    'viewBox="0 0 100 50" role="img" aria-label="file\'s own name">'
)
FIGURE = (
    SVG_START + "\n  <!-- a comment -->\n  <title>제목 &amp; 뜻</title>\n"
    '  <defs><marker id="arrow" refX="1"><path d="M0 0 L1 1"/></marker>'
    "</defs>\n"
    '  <g id="edges" stroke="currentColor">\n'
    '    <path d="M0 0 L9 9" marker-end="url(#arrow)"/>\n'
    '    <use xlink:href="#edges"/>\n'
    "  </g>\n"
    '  <text x="1" y="2" fill="currentColor"> a  &lt; b </text>\n'
    "</svg>\n"
)
PLACE = Place(
    prefix="sf-figure-1-",
    alt='관계도 "A" & B',
    attributes=(("width", "700"), ("height", "350"), ("style", "x")),
)


def data_uri(svg: str) -> str:
    encoded = base64.b64encode(svg.encode("utf-8")).decode("ascii")
    return f"data:image/svg+xml;base64,{encoded}"


def as_xml(html: str) -> ElementTree.Element:
    """An inline figure read back as XML, in the SVG namespace (which the
    HTML parser gives it)."""
    return ElementTree.fromstring(
        html.replace(
            "<svg ",
            f'<svg xmlns="{SVG_NAMESPACE}" '
            'xmlns:xlink="http://www.w3.org/1999/xlink" ',
            1,
        )
    )


def test_a_figure_in_current_color_goes_into_the_page() -> None:
    inlining = inline_figure(FIGURE.encode("utf-8"), PLACE)
    assert inlining.problem is None
    html = inlining.html
    assert html is not None
    assert html.startswith(
        f'<svg class="{FIGURE_CLASS}" role="img" '
        'aria-label="관계도 &quot;A&quot; &amp; B" width="700" height="350" '
        'style="x" viewBox="0 0 100 50">'
    )
    assert "xmlns" not in html
    assert "version" not in html
    assert "file's own name" not in html
    assert "comment" not in html
    assert '<marker id="sf-figure-1-arrow" refX="1">' in html
    assert 'marker-end="url(#sf-figure-1-arrow)"' in html
    assert '<use xlink:href="#sf-figure-1-edges"/>' in html
    assert "<title>제목 &amp; 뜻</title>" in html
    assert "> a  &lt; b </text>" in html
    assert "\n" not in html


def test_the_page_reads_back_the_files_drawing() -> None:
    html = inline_figure(FIGURE.encode("utf-8"), PLACE).html
    assert html is not None
    read = as_xml(html)
    source = ElementTree.fromstring(FIGURE)
    assert [e.tag for e in read.iter()] == [e.tag for e in source.iter()]
    assert read.find(f".//{{{SVG_NAMESPACE}}}text").text == " a  < b "


@pytest.mark.parametrize(
    ("alt", "expected"),
    (("", ' aria-hidden="true"'), ("그림", ' role="img" aria-label="그림"')),
)
def test_the_alternative_text_names_the_figure(
    alt: str, expected: str
) -> None:
    html = inline_figure(
        FIGURE.encode("utf-8"), Place(prefix="p-", alt=alt)
    ).html
    assert html is not None
    assert html.startswith(f'<svg class="{FIGURE_CLASS}"{expected} ')


def test_without_a_size_the_figure_is_as_wide_as_the_page() -> None:
    html = inline_figure(FIGURE.encode("utf-8"), Place("p-", "")).html
    assert html is not None
    assert ' width="100%" viewBox=' in html
    sized = FIGURE.replace("<svg ", '<svg width="10" height="5" ', 1)
    html = inline_figure(sized.encode("utf-8"), Place("p-", "")).html
    assert html is not None
    assert "100%" not in html
    assert ' width="10" height="5"' in html


def test_a_figure_without_current_color_stays_an_image() -> None:
    plain = FIGURE.replace("currentColor", "black")
    assert inline_figure(plain.encode("utf-8"), PLACE) == (None, None)
    assert inline_figure(b"<svg", PLACE) == (None, None)


@pytest.mark.parametrize(
    ("change", "problem"),
    (
        (("<title>", "<script>alert(1)</script><title>"), "<script>"),
        (("<title>", '<foreignObject width="1"/><title>'), "<foreignObject>"),
        (('<g id="edges"', '<g onclick="x()" id="edges"'), "onclick"),
        (('<g id="edges"', '<g style="fill:red" id="edges"'), "style"),
        (('<g id="edges"', '<g class="c" id="edges"'), "class"),
        (('xlink:href="#edges"', 'xlink:href="other.svg#a"'), "refers"),
        (("url(#arrow)", "url(other.svg#arrow)"), "refers"),
        (("url(#arrow)", "url(#a) url(x)"), "refers"),
        (('stroke="currentColor"', 'stroke="\\63 urrentColor"'), "refers"),
        ((' viewBox="0 0 100 50"', ""), "no viewBox"),
        (("<svg ", "<!DOCTYPE svg><svg "), "DOCTYPE"),
        (("</svg>", ""), "not well-formed"),
    ),
)
def test_a_figure_outside_the_safe_part_stays_an_image(
    change: tuple[str, str], problem: str
) -> None:
    svg = FIGURE.replace(*change)
    assert svg != FIGURE
    inlining = inline_figure(svg.encode("utf-8"), PLACE)
    assert inlining.html is None
    assert inlining.problem is not None
    assert problem in inlining.problem


def test_a_root_of_another_namespace_stays_an_image() -> None:
    svg = FIGURE.replace(SVG_NAMESPACE, "urn:other", 1)
    assert "one <svg>" in (inline_figure(svg.encode(), PLACE).problem or "")


def test_a_page_has_its_figures_in_it() -> None:
    png = "data:image/png;base64,iVBORw0KGgo="
    plain = data_uri(FIGURE.replace("currentColor", "black"))
    page = (
        '<p>a &lt;img src="x"&gt;</p>\n'
        f'<div class="diagram"><img src="{data_uri(FIGURE)}" alt="하나 > 둘" '
        'width="700" height="350" style="display: block"></div>\n'
        f'<img src="{png}" alt="png"><img src="{plain}" alt="plain">\n'
        f'<div class="diagram"><img src="{data_uri(FIGURE)}"></div>\n'
    )
    written = inline_page(page)
    assert written.inlined == 2
    assert written.problems == ()
    assert written.html.startswith('<p>a &lt;img src="x"&gt;</p>\n')
    assert written.html.count("<img ") == 2
    assert 'id="sf-figure-1-arrow"' in written.html
    assert 'id="sf-figure-4-arrow"' in written.html
    assert 'aria-label="하나 &gt; 둘"' in written.html
    assert f'<img src="{png}" alt="png">' in written.html
    figures = re.findall(r"<svg .*?</svg>", written.html)
    assert len(figures) == 2


def test_a_page_tells_which_figures_stay_images() -> None:
    bad = FIGURE.replace('<g id="edges"', '<g style="x" id="edges"')
    page = f'<img src="{data_uri(bad)}">'
    written = inline_page(page)
    assert written.html == page
    assert written.inlined == 0
    assert written.problems == (
        "image 1 stays an <img>, as its <g> has style",
    )


def test_the_site_is_the_bundle_with_its_figures_in_it(
    tmp_path: Path,
) -> None:
    bundle = tmp_path / "bundle"
    (bundle / "lf").mkdir(parents=True)
    figure_page = f'<p>x</p>\r\n<img src="{data_uri(FIGURE)}" alt="a">\n'
    bad = FIGURE.replace("<title>", "<script/><title>")
    pages = {
        "index.html": "<p>index</p>",
        "lf/Roadmap.html": figure_page,
        "lf/Bad.html": f'<img src="{data_uri(bad)}">',
        "sf.css": "body {}",
    }
    for name, text in pages.items():
        (bundle / name).write_bytes(text.encode("utf-8"))
    site = tmp_path / "site"
    problems = write_site(bundle, site)
    assert problems == (
        "lf/Bad.html: image 1 stays an <img>, as it has <script>",
    )
    for name, text in pages.items():
        assert (bundle / name).read_bytes() == text.encode("utf-8")
    for name in ("index.html", "lf/Bad.html", "sf.css"):
        assert (site / name).read_bytes() == (bundle / name).read_bytes()
    roadmap = (site / "lf" / "Roadmap.html").read_bytes().decode("utf-8")
    assert roadmap.startswith("<p>x</p>\r\n<svg class=")
    assert roadmap.endswith("</svg>\n")


def figure_files(pattern: str) -> tuple[Path, ...]:
    return tuple(sorted(TYPST_ROOT.glob(pattern)))


@pytest.mark.parametrize(
    "figure",
    figure_files("lean/*/figures/*.svg"),
    ids=lambda p: p.relative_to(TYPST_ROOT).as_posix(),
)
def test_the_lean_editions_figures_go_into_the_page(figure: Path) -> None:
    inlining = inline_figure(figure.read_bytes(), Place("p-", "그림"))
    assert inlining.problem is None
    assert inlining.html is not None


@pytest.mark.parametrize(
    "image",
    (*figure_files("coq/*/figures/*.svg"), *figure_files("*/cover.svg")),
    ids=lambda p: p.relative_to(TYPST_ROOT).as_posix(),
)
def test_images_without_current_color_stay_images(image: Path) -> None:
    assert inline_figure(image.read_bytes(), Place("p-", "")) == (None, None)


def test_the_stylesheet_colours_the_figures() -> None:
    css = STYLESHEET.read_text(encoding="utf-8")
    assert f"svg.{FIGURE_CLASS} {{ color: light-dark(#000, #fff); }}" in css

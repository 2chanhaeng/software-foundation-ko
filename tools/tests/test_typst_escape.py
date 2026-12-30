"""Tests for escaping text in Typst markup, strings and raw text.

Run from the project root:
    uv run --with lxml --with pytest pytest tools/tests

The tests that compile need ``typst`` on the PATH; they are skipped
without it.
"""

import json
import re
import shutil
import subprocess
import sys
from pathlib import Path

import pytest

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

from sfko.typst_escape import (  # noqa: E402
    ALWAYS_ESCAPED,
    escape_markup,
    inline_raw,
    raw_block,
    raw_fence,
    string_literal,
)

TYPST = shutil.which("typst")
# Markup sets a run of spaces and tabs as one space, as HTML does.
SPACES_RE = re.compile(r"[ \t]+")
needs_typst = pytest.mark.skipif(TYPST is None, reason="typst is not found")
# Every character that markup may treat specially, in every position.
SPECIAL = "\\#$*_`[]~@<>-+=/.:'\"(){}%&|^!?,;"
TRICKY_TEXTS = (
    "",
    "plain 한국어 text",
    "a*b*c and _x_ and *y*",
    "snake_case and 강조_된",
    "x-1, a -1, (-1), --, ---, -?, a-?b",
    "a...b .... and ..",
    "// comment /* block */ and a // b and https://example.com/x",
    "http://x.org and mailto:a@b.c",
    "a<b and <label> and <- and <= and < b",
    "@ref and user@example.com",
    "#let x = 1 and #x and $x$ and \\ and \\n",
    "`raw` and ``` and ` `",
    "[a] and ] and [",
    "~ and a~b and \xa0 (nbsp)",
    "'single' and \"double\" and it's",
    "= heading",
    "- item",
    "+ item",
    "/ term: description",
    "12. item",
    "12.5 is a number",
    "1.",
    "(paren) and .dot",
    "trailing backslash \\",
    "\u00ad soft hyphen and \u200b zero width",
    "tab\there",
    SPECIAL,
    SPECIAL[::-1],
    "".join(c * 3 for c in SPECIAL),
)


def test_always_escaped() -> None:
    for char in ALWAYS_ESCAPED:
        assert escape_markup(char) == "\\" + char
        assert escape_markup(f"a{char}b") == f"a\\{char}b"


@pytest.mark.parametrize(
    ("text", "expected"),
    (
        ("a<b", "a\\<b"),
        ("a < b", "a \\< b"),
        ("a<=b", "a\\<=b"),
        ("x-1", "x\\-1"),
        ("a - b", "a - b"),
        ("a--b", "a\\--b"),
        ("a-?b", "a\\-?b"),
        ("a...b", "a\\...b"),
        ("a..b", "a..b"),
        ("a....b", "a\\.\\...b"),
        ("a//b", "a\\//b"),
        ("a/*b", "a\\/\\*b"),
        ("a/b", "a/b"),
        ("https://x", "https:\\//x"),
        ('it\'s "q"', 'it\'s "q"'),
        ("x > y", "x > y"),
        ("1. x", "1. x"),
    ),
)
def test_mid_line(text: str, expected: str) -> None:
    assert escape_markup(text) == expected


@pytest.mark.parametrize(
    ("text", "expected"),
    (
        ("- x", "\\- x"),
        ("+ x", "\\+ x"),
        ("= x", "\\= x"),
        ("/ x: y", "\\/ x: y"),
        ("12. x", "12\\. x"),
        ("12.", "12\\."),
        ("12.5", "12.5"),
        ("x - y", "x - y"),
    ),
)
def test_line_start(text: str, expected: str) -> None:
    assert escape_markup(text, line_start=True) == expected


def test_after_expression() -> None:
    assert escape_markup("(x)", after_expression=True) == "\\(x)"
    assert escape_markup(".x", after_expression=True) == "\\.x"
    assert escape_markup("x.", after_expression=True) == "x."
    assert escape_markup("(x)") == "(x)"


def test_quotes() -> None:
    assert escape_markup("'a' \"b\"", quotes=True) == "\\'a\\' \\\"b\\\""


def test_no_line_breaks() -> None:
    with pytest.raises(ValueError):
        escape_markup("a\nb")


def test_string_literal() -> None:
    assert string_literal('a"b\\c\nd\te\x01') == '"a\\"b\\\\c\\nd\\te\\u{1}"'


def test_raw_fence() -> None:
    assert raw_fence("x") == "```"
    assert raw_fence("a ``` b") == "````"
    assert raw_fence("`````") == "``````"


def test_inline_raw() -> None:
    assert inline_raw("x y") == "`x y`"
    assert inline_raw("a`b") == '#raw("a`b")'
    assert inline_raw("") == '#raw("")'
    assert inline_raw("a\nb") == '#raw("a\\nb")'
    assert inline_raw("def x", "lean") == '#raw("def x", lang: "lean")'


def test_raw_block() -> None:
    assert raw_block("a\nb", "coq") == "```coq\na\nb\n```"
    assert raw_block("```", "") == "````\n```\n````"
    with pytest.raises(ValueError):
        raw_block("x", "not a tag")


def evaluate(source: str, expression: str, tmp_path: Path) -> object:
    """The JSON value of an expression evaluated in a Typst document."""
    file = tmp_path / "test.typ"
    file.write_text(source, encoding="utf-8")
    result = subprocess.run(
        (TYPST or "typst", "eval", expression, "--in", str(file)),
        capture_output=True,
        text=True,
        check=False,
    )
    assert result.returncode == 0, result.stderr
    return json.loads(result.stdout)


PLAIN_TEXT_FUNCTION = """
#let space-function = [_a_ _b_].children.at(1).func()
#let plain(it) = {
  if type(it) == str { it }
  else if it.has("text") { it.text }
  else if it.func() == smartquote { if it.double { "\\"" } else { "'" } }
  else if it.has("children") { it.children.map(plain).join(default: "") }
  else if it.has("body") { plain(it.body) }
  else if it.func() == space-function { " " }
  else { panic(it) }
}
"""


@needs_typst
def test_markup_round_trip(tmp_path: Path) -> None:
    """Every tricky text, escaped, is a paragraph of exactly that text."""
    paragraphs = "\n\n".join(
        f"#metadata(plain[{escape_markup(text, line_start=True)}])<t{i}>"
        for i, text in enumerate(TRICKY_TEXTS)
    )
    source = (
        "#set smartquote(enabled: false)\n" + PLAIN_TEXT_FUNCTION + paragraphs
    )
    found = evaluate(
        source,
        f"range({len(TRICKY_TEXTS)})"
        '.map(i => query(label("t" + str(i))).first().value)',
        tmp_path,
    )
    assert found == [SPACES_RE.sub(" ", text) for text in TRICKY_TEXTS]


@needs_typst
def test_line_start_round_trip(tmp_path: Path) -> None:
    """Escaped texts at the start of a line of markup stay text."""
    lines = "\n\n".join(
        escape_markup(text, line_start=True) for text in TRICKY_TEXTS if text
    )
    source = "#set smartquote(enabled: false)\n" + PLAIN_TEXT_FUNCTION + lines
    found = evaluate(
        source,
        "query(selector.or(heading, list, enum, terms)).len()",
        tmp_path,
    )
    assert found == 0


@needs_typst
def test_raw_round_trip(tmp_path: Path) -> None:
    """Raw markup holds its text byte for byte."""
    texts = (
        "a",
        "  indented\n    more\n",
        "\n\nleading blank lines",
        "   \nwhitespace first line",
        "trailing spaces   \n\t tab",
        "```\nfences\n````",
        "unicode ∀ x, 한국어 ⇒ ⊢",
        "",
        "ends with backtick `",
    )
    blocks = "\n\n".join(raw_block(text, "coq") for text in texts)
    inlines = " ".join(
        inline_raw(text.replace("\n", " "), language)
        for text in texts
        for language in ("", "lean")
    )
    source = f"{blocks}\n\n{inlines}\n"
    found = evaluate(source, "query(raw).map(it => it.text)", tmp_path)
    assert found == [
        *texts,
        *(text.replace("\n", " ") for text in texts for _ in ("", "lean")),
    ]

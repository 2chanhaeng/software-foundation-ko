"""Tests for the shared text of the Typst editions: particles, segments,
matching, alignment, token keys, the round trip of a template and its
sides, the files written, and typst/lib/share.typ itself.

Run from the project root:
    uv run --with lxml --with pytest pytest tools/tests
"""

import re
import shutil
import subprocess
import sys
from dataclasses import replace
from itertools import pairwise
from pathlib import Path

import pytest

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

from sfko.typst_model import (  # noqa: E402
    Chapter,
    Code,
    CodeBlock,
    Exercise,
    Heading,
    Internal,
    Link,
    Paragraph,
    Text,
)
from sfko.typst_share import (  # noqa: E402
    Profile,
    instantiate,
    normal_blocks,
    read_profile,
    share_statistics,
)
from sfko.typst_share_align import (  # noqa: E402
    best_pairs,
    link_key,
    resolve_tokens,
    share_chapters,
)
from sfko.typst_share_emit import emit_shared, emit_side  # noqa: E402
from sfko.typst_share_inline import (  # noqa: E402
    JOSA_FAMILIES,
    Context,
    NoMatch,
    Occurrence,
    josa_for,
    leading_josa,
    match_inlines,
    readings_of,
    segments,
)
from sfko.typst_share_model import (  # noqa: E402
    CONSONANT,
    RIEUL,
    VOWEL,
    Instance,
    Part,
    SharedHeading,
    Unit,
    WrappedPart,
    token_key,
)
from sfko.typst_share_review import (  # noqa: E402
    UPPER_BAND,
    near_pairs,
    review_markdown,
)

ROOT = Path(__file__).resolve().parents[2]
PROFILE_TYP = ROOT / "typst" / "lib" / "profile.typ"
LIB_DIR = ROOT / "typst" / "lib"
FAMILY_RE = re.compile(r'\("([^"]+)", "([^"]+)"\)')
CONTEXT = Context(("plf", "ts"), ("Rocq", "Lean"), ("", CONSONANT), link_key)
UNIT = Unit(
    "demo",
    "common/plf",
    (Instance("coq", "plf", "Demo"), Instance("lean", "ts", "Demo")),
)
PROFILES = (Profile("coq", "Rocq", ""), Profile("lean", "Lean", CONSONANT))
ONE_SIDED = "이 절은 한 판에만 있고, 다른 판에는 비슷한 문단만 있습니다"
PROSE = (
    "이 문단은 두 판이 똑같이 쓰는 설명입니다. 공유 원고는 이런 문단을 한 번만"
    " 쓰고, 판마다 다른 코드는 그 판의 몫으로 둡니다."
)


# --- Particles ---


def test_josa_families_match_profile_typ() -> None:
    text = PROFILE_TYP.read_text(encoding="utf-8")
    start = text.index("#let JOSA-FAMILIES")
    table = text[start : text.index("\n)\n", start)]
    assert tuple(FAMILY_RE.findall(table)) == JOSA_FAMILIES


@pytest.mark.parametrize(
    ("written", "reading", "expected"),
    (
        ("는", CONSONANT, "은"),
        ("은", VOWEL, "는"),
        ("를", CONSONANT, "을"),
        ("으로", RIEUL, "로"),
        ("로", CONSONANT, "으로"),
        ("을", RIEUL, "을"),
        ("이다", VOWEL, "다"),
        ("이며", CONSONANT, "이며"),
    ),
)
def test_josa_for(written: str, reading: str, expected: str) -> None:
    assert josa_for(written, reading) == expected


def test_readings_of() -> None:
    assert readings_of("로", "으로") == frozenset((VOWEL, RIEUL))
    assert readings_of("을", "를") == frozenset((CONSONANT, RIEUL))
    assert readings_of("가", "이") == frozenset((VOWEL,))


@pytest.mark.parametrize(
    ("text", "expected"),
    (
        ("는 함수", "는"),
        ("으로는 안 됩니다", "으로"),
        ("이다.", "이다"),
        ("는데", ""),
        ("를", "를"),
        ("함수", ""),
    ),
)
def test_leading_josa(text: str, expected: str) -> None:
    assert leading_josa(text) == expected


# --- Segments and matching ---


def test_segments_split_name_and_particle() -> None:
    found = segments((Text("Rocq는 Rocqs와 다릅니다"),), "Rocq")
    assert tuple((s.kind, s.text) for s in found) == (
        ("lang", ""),
        ("josa", "는"),
        ("text", " Rocqs와 다릅니다"),
    )


def test_match_inlines_keys_a_token() -> None:
    match = match_inlines(
        CONTEXT,
        (Text("명령 "), Code("Check"), Text("으로 확인합니다")),
        (Text("명령 "), Code("#check"), Text("으로 확인합니다")),
    )
    occurrence = next(i for i in match.inlines if isinstance(i, Occurrence))
    assert occurrence.base_key == "Check"
    assert occurrence.josa == "으로"
    assert occurrence.readings == frozenset((CONSONANT,))


def test_match_inlines_language_name() -> None:
    match = match_inlines(
        CONTEXT,
        (Text("Rocq는 언어입니다"),),
        (Text("Lean은 언어입니다"),),
    )
    assert "Rocq" not in str(match.inlines)


@pytest.mark.parametrize(
    ("a", "b"),
    (
        ((Text("같은 말"),), (Text("다른 말"),)),
        ((Text("코드 "), Code("x")), (Text("코드"),)),
        ((Text("Rocq는"),), (Text("Lean는"),)),
    ),
)
def test_match_inlines_fails(a: tuple, b: tuple) -> None:
    with pytest.raises(NoMatch):
        match_inlines(CONTEXT, a, b)


def test_resolve_tokens_splits_keys() -> None:
    body = (Code("T"),)
    occurrences = (
        Occurrence(body, "를", (Code("τ"),), "를"),
        Occurrence(body, "", (Code("τ"),), ""),
        Occurrence(body, "", (Code("σ"),), ""),
        Occurrence(body, "는", (Code("τ"),), "은"),
    )
    chosen, keys = resolve_tokens(occurrences)
    assert tuple(map(chosen.get, occurrences)) == ("T", "T", "T (2)", "T (3)")
    assert tuple(k.key for k in keys) == ("T", "T (2)", "T (3)")


def test_best_pairs_keeps_order() -> None:
    def match(x: str, y: str) -> object:
        return type("Weighed", (), {"weight": 1})() if x == y else None

    pairs = best_pairs(("a", "b", "c"), ("b", "a", "c"), match)
    assert len(pairs) == 2 and pairs[-1] == (2, 2)
    assert all(p < q for (p, _), (q, _) in pairwise(pairs))


def test_token_key_collapses_spaces() -> None:
    assert token_key((Code("a  b"), Text(" \n "), Code("c"))) == "a b c"


# --- Sharing a chapter ---


def chapters() -> tuple[Chapter, Chapter]:
    """Two instances of a chapter: shared prose with tokens and a link,
    code of their own, a section only one has, and an exercise box that
    only the second sets around shared text."""
    coq = (
        Heading(1, "Demo", (Text("Demo: 예시"),)),
        Paragraph((Text(PROSE),)),
        CodeBlock("Definition x := 1.", "coq"),
        Paragraph(
            (
                Text("타입 "),
                Code("Gamma"),
                Text("를 보세요. Rocq로 증명합니다. "),
                Link(Internal("plf", "Types"), (Text("Types"),)),
                Text(" 장에서 본 것과 같습니다."),
            )
        ),
        Heading(2, "Demo-lab1", (Text("연습문제"),)),
        Paragraph((Text("다음 정리를 증명하세요. " + PROSE),)),
        Heading(2, "Demo-lab2", (Text("Rocq만의 절"),)),
        Paragraph((Text(ONE_SIDED + "."),)),
    )
    lean = (
        Heading(1, "Demo", (Text("Demo: 예시"),), "3."),
        Paragraph((Text(PROSE),)),
        CodeBlock("def x := 1", "lean"),
        Paragraph(
            (
                Text("타입 "),
                Code("Γ"),
                Text("를 보세요. Lean으로 증명합니다. "),
                Link(Internal("ts", "Types"), (Text("Types"),)),
                Text(" 장에서 본 것과 같습니다."),
            )
        ),
        Heading(2, "Demo-lab7", (Text("연습문제"),), "3.1."),
        Exercise(
            2,
            "demo",
            (Paragraph((Text("다음 정리를 증명하세요. " + PROSE),)),),
        ),
    )
    return (
        Chapter("plf", "Demo/", "Demo", "Demo", coq),
        Chapter("ts", "Demo/", "Demo", "Demo", lean),
    )


def test_share_chapters_round_trip() -> None:
    a, b = chapters()
    shared = share_chapters(UNIT, CONTEXT, a, b)
    for side, chapter, profile in zip(
        shared.sides, (a, b), PROFILES, strict=True
    ):
        rebuilt = instantiate(shared.template, side, profile)
        assert normal_blocks(rebuilt) == normal_blocks(chapter.blocks)
    kinds = tuple(type(item) for item in shared.template)
    assert SharedHeading in kinds and Part in kinds and WrappedPart in kinds
    coq_side, lean_side = shared.sides
    assert coq_side.tokens is None
    assert dict(lean_side.tokens or ())["Gamma"].body == (Code("Γ"),)
    assert dict(coq_side.ids)["연습문제"] == Internal("plf", "Demo-lab1")
    assert dict(lean_side.ids)["연습문제"] == Internal("ts", "Demo-lab7")
    assert dict(lean_side.ids)["Types"] == Internal("ts", "Types")


def test_near_pairs_lists_almost_equal_paragraphs() -> None:
    a, b = chapters()
    almost = Paragraph((Text(ONE_SIDED + "!"),))
    other = Paragraph((Text("전혀 다른 문장으로 된 문단입니다."),))
    b = replace(b, blocks=(*b.blocks, almost, other))
    shared = share_chapters(UNIT, CONTEXT, a, b)
    pairs = near_pairs(shared, ("Rocq", "Lean"))
    assert tuple(p.texts for p in pairs) == (
        (ONE_SIDED + ".", ONE_SIDED + "!"),
    )
    assert UPPER_BAND <= pairs[0].ratio < 1
    markdown = review_markdown(((shared, pairs),))
    assert "## demo: coq/plf/Demo ↔ lean/ts/Demo (1)" in markdown
    assert f"  {ONE_SIDED}!" in markdown


def test_share_statistics() -> None:
    a, b = chapters()
    shared = share_chapters(UNIT, CONTEXT, a, b)
    statistics = share_statistics(shared, (a, b))
    assert statistics.shared > 2 * len(PROSE)
    assert 0 < statistics.shares[0] < 1
    assert statistics.tokens == 1


def test_emit_shared_and_sides() -> None:
    a, b = chapters()
    shared = share_chapters(UNIT, CONTEXT, a, b)
    common = emit_shared(shared, "Demo: 예시")
    assert "#let demo(id, t, part) = [" in common
    assert '= Demo: 예시\n#id("Demo")' in common
    assert "#t[`Gamma`][를]" in common
    assert '#langname("로")' in common
    assert '#link(id("Types"))[Types]' in common
    assert '#part("연습문제 demo")[' in common
    assert "coq" not in common.split("\n", 4)[-1]
    coq = emit_side(shared, shared.sides[0], a, False, "Demo: 예시")
    lean = emit_side(shared, shared.sides[1], b, True, "Demo: 예시")
    assert '#import "/common/plf/demo.typ": demo' in coq
    assert "#demo(..side(ids, parts))" in coq
    assert '"연습문제 demo": body => body,' in coq
    assert "#demo(..side(ids, parts, tokens: tokens))" in lean
    assert '"Gamma": (body: [`Γ`], batchim: false),' in lean
    assert (
        '"연습문제 demo": body => exercise(stars: 2, name: "demo", body),'
        in lean
    )


# --- Profiles ---


@pytest.mark.parametrize(
    ("lines", "reading"),
    (
        ("", ""),
        ("batchim = false\n", VOWEL),
        ("batchim = true\n", CONSONANT),
        ("batchim = true\nrieul = true\n", RIEUL),
    ),
)
def test_read_profile(tmp_path: Path, lines: str, reading: str) -> None:
    (tmp_path / "x").mkdir()
    (tmp_path / "x" / "profile.toml").write_text(
        f'key = "x"\nname = "X"\n{lines}', encoding="utf-8"
    )
    assert read_profile(tmp_path, "x") == Profile("x", "X", reading)


# --- typst/lib/share.typ ---

SHARED_TYP = """#import "/lib/sf.typ": *
#let demo(id, t, part) = [
= 예시
#id("title")

#langname("는") #t[`Gamma`][를] 씁니다. #t("T (2)")[`T`][이며] #t[`x`].

#part("own")

#part("box")[
감싼 문단.
]
]
"""
SIDE_TYP = """#import "/lib/sf.typ": *
#import "/common/demo.typ": demo
#show: chapter
#let ids = ("title": <lf-Demo>)
#let parts = ("own": [판의 문단.], "box": body => quote(block: true, body))
#demo(..side(ids, parts{tokens}))
"""
TOKENS = (
    ', tokens: ("Gamma": (body: [`Γ`], batchim: false), '
    '"T (2)": (body: [`τ`], batchim: false), "x": [`y`])'
)
SIDE_MAIN = """#import "/lib/sf.typ": *
#show: edition.with(key: "{key}", title: [예시], numbered: false)
#show: volume.with(id: "lf", title: [예시])
#include "demo.typ"
"""


def compile_side(tmp_path: Path, key: str, name: str, tokens: str) -> str:
    """Compiles a shared text through a side to HTML; returns the HTML."""
    root = tmp_path / "root"
    shutil.copytree(LIB_DIR, root / "lib")
    (root / "common").mkdir()
    (root / "common" / "demo.typ").write_text(SHARED_TYP, encoding="utf-8")
    edition = root / key
    edition.mkdir()
    (edition / "profile.toml").write_text(
        f'key = "{key}"\nname = "{name}"\n'
        + ("batchim = true\n" if tokens else ""),
        encoding="utf-8",
    )
    (edition / "demo.typ").write_text(
        SIDE_TYP.replace("{tokens}", tokens), encoding="utf-8"
    )
    (edition / "main.typ").write_text(
        SIDE_MAIN.replace("{key}", key), encoding="utf-8"
    )
    done = subprocess.run(
        (
            "typst",
            "compile",
            "--features",
            "html",
            "--format",
            "html",
            "--root",
            str(root),
            "--input",
            f"sf-lang={key}",
            str(edition / "main.typ"),
            str(tmp_path / "out.html"),
        ),
        capture_output=True,
        text=True,
        check=False,
    )
    assert done.returncode == 0, done.stderr
    return (tmp_path / "out.html").read_text(encoding="utf-8")


@pytest.mark.skipif(shutil.which("typst") is None, reason="needs typst")
def test_share_typ_canonical_side(tmp_path: Path) -> None:
    html = compile_side(tmp_path, "coq", "Rocq", "")
    assert 'id="lf-Demo">예시</h' in html
    assert "Rocq는 <code>Gamma</code>를 씁니다." in html
    assert "<code>T</code>이며 <code>x</code>." in html
    assert "<p>판의 문단.</p>" in html
    assert "<blockquote>" in html and "감싼 문단." in html


@pytest.mark.skipif(shutil.which("typst") is None, reason="needs typst")
def test_share_typ_other_side(tmp_path: Path) -> None:
    html = compile_side(tmp_path, "lean", "Lean", TOKENS)
    assert "Lean은 <code>Γ</code>를 씁니다." in html
    assert "<code>τ</code>며 <code>y</code>." in html

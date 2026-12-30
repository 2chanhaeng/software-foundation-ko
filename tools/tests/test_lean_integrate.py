"""Tests for the integration of Lean ports into the manuscripts.

lean/tools/shareport.py turns a Coq chapter and its port into a shared
chapter (lean/PORTING.md, 5.8); lean/tools/sfl.py checks side files; the
Lean edition's license chapters carry upstream's NOTICE and the MIT notice
of Software Foundations.

Run from the project root:
    uv run --with lxml --with pytest pytest tools/tests
"""

import re
import shutil
import subprocess
import sys
from pathlib import Path

import pytest

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "lean" / "tools"))

import audit  # noqa: E402
import sfl  # noqa: E402
import shareport  # noqa: E402
from shareport import LeanItem, ShareError, Target  # noqa: E402

TYPST = ROOT / "typst"
COQ_CHAPTER = """#import "/lib/sf.typ": *
#show: chapter

= Demo: 예시 <lf-Demo>

Rocq는 `nat`를 씁니다. #link(<lf-Demo-lab2>)[아래]를 보세요.

```coq
Definition double (n : nat) := n + n.
```

== 성질 <lf-Demo-lab2>

`double`은 Rocq에서 정의한 함수입니다.

=== 연습문제: 별 2개, 표준, 선택 (double\\_plus) <lf-Demo-lab3>

`double` `n`이 `n` `+` `n`임을 보이세요.

```coq
Theorem double_plus : ∀ n, double n = n + n.
Proof. (* 여기를 채우세요 *) Admitted.
```

☐

- 첫째 항목.

  ```coq
  Example e : double 1 = 2.
  ```

- 둘째 항목은 Coq 이야기입니다.

  이어지는 문단.

Coq 표준 라이브러리 이야기입니다.

```
plain display
```
"""
SIDE = {
    "tokens": {"nat": {"lean": "`Nat`", "batchim": True}},
    "exercises": {"double_plus": "double_eq_add"},
    "prose": [
        {
            "after": 3,
            "coq": "Coq 표준 라이브러리",
            "note": "n",
            "lean": "Lean 코어 라이브러리 이야기입니다.",
        },
        {
            "after": 3,
            "coq": "둘째 항목은 Coq 이야기입니다.",
            "note": "n",
            "lean": "- 둘째 항목은 Lean 이야기입니다.",
        },
    ],
    "fence": [
        {
            "after": 3,
            "coq": "plain display",
            "note": "n",
            "lean": "lean display",
        }
    ],
}
ITEMS = [
    LeanItem("code", "L001", "def double (n : Nat) := n + n", refs=(1,)),
    LeanItem(
        "output",
        "O001",
        "double (n : Nat) : Nat",
        of="L001",
        severity="information",
    ),
    LeanItem(
        "code",
        "L002",
        "theorem double_plus (n : Nat) : double n = n + n := by\n  sorry",
        refs=(2,),
    ),
    LeanItem(
        "code",
        "L003",
        "example : double 1 = 2 := rfl",
        refs=(3,),
        role="display",
    ),
]
TARGET = Target("lf", "Demo", frozenset({"lf-Basics"}))
MAIN = """#import "/lib/sf.typ": *
#show: edition.with(key: "{key}", title: [예시], numbered: {numbered})
#show: volume.with(id: "lf", title: [예시])
#include "demo.typ"
"""


def share(side: dict = SIDE, items: list = ITEMS) -> shareport.Shared:
    return shareport.share(
        COQ_CHAPTER, "lf/demo.typ", side, items, TARGET, "Rocq"
    )


def test_shared_text_marks_tokens_names_links_and_parts() -> None:
    common = share().common
    assert '#langname("는") #t[`nat`][를] 씁니다.' in common
    assert '#link(id("성질"))[아래]' in common
    assert "#t[`double`]" not in common
    assert "`double`은 #langname()에서 정의한 함수입니다." in common
    assert '#part("double")' in common
    assert '#part("연습문제 double_plus")[' in common
    assert '- #part("성질 1")\n\n  이어지는 문단.' in common


def test_sides_give_labels_exercises_and_code() -> None:
    shared = share()
    assert '"성질": <lf-Demo-lab2>,' in shared.coq_side
    assert '"성질": <lf-Demo--1>,' in shared.lean_side
    assert "body => [\n=== 연습문제: 별 2개" in shared.coq_side
    assert "#body\n\n☐\n]" in shared.coq_side
    assert (
        'body => exercise(stars: 2, name: "double_eq_add", optional: true,'
        " body)" in shared.lean_side
    )
    assert '#output(severity: "information", ```\n' in shared.lean_side
    assert 'code-role("display")[```lean' in shared.lean_side
    assert '"nat": (body: [`Nat`], batchim: true),' in shared.lean_side
    assert "```\nlean display\n```" in shared.lean_side


def test_prose_counts() -> None:
    shared = share()
    assert 0 < shared.prose_shared < shared.prose_total
    assert shared.langname == 2
    assert shared.tokens_used == ["nat"]


def test_chapter_title() -> None:
    text = COQ_CHAPTER.replace("= Demo: 예시", "= Demo: Rocq에서 예시")
    plain = shareport.share(text, "lf/demo.typ", SIDE, ITEMS, TARGET, "Rocq")
    assert "= Demo: #langname()에서 예시\n" in plain.common
    title = {
        "after": 0,
        "coq": "= Demo: Rocq에서 예시",
        "note": "n",
        "lean": "= Demo: Lean의 예시 <lf-Demo>",
    }
    side = {**SIDE, "prose": [title, *SIDE["prose"]]}
    shared = shareport.share(text, "lf/demo.typ", side, ITEMS, TARGET, "Rocq")
    assert '= #t("장 제목")[Demo: Rocq에서 예시]\n' in shared.common
    assert (
        '"장 제목": (body: [Demo: Lean의 예시], batchim: false),'
        in shared.lean_side
    )
    two = {**title, "lean": "= Demo\n\n문단."}
    side = {**SIDE, "prose": [two, *SIDE["prose"]]}
    with pytest.raises(ShareError, match="one chapter heading"):
        shareport.share(text, "lf/demo.typ", side, ITEMS, TARGET, "Rocq")


@pytest.mark.parametrize(
    ("change", "message"),
    (
        ({"prose": [{"after": 3, "coq": "없는 글", "lean": "x"}]}, "0 time"),
        (
            {
                "prose": [
                    {"after": 1, "coq": "Coq 표준 라이브러리", "lean": "x"}
                ]
            },
            "not 1",
        ),
        ({"prose": [{"after": 3, "coq": "Coq 표준"}]}, "no `lean`"),
        ({"exercises": {"no_such": "x"}}, "no_such"),
        (
            {
                "prose": [
                    {
                        "after": 3,
                        "coq": "둘째 항목은 Coq 이야기입니다.",
                        "lean": "다른 문단.\n\n또 다른 문단.",
                    }
                ]
            },
            "keep its paragraphs",
        ),
    ),
)
def test_what_cannot_be_placed_stops(change: dict, message: str) -> None:
    with pytest.raises(ShareError, match=message):
        share({**SIDE, **change})


def test_a_block_across_prose_stops() -> None:
    items = [
        LeanItem("code", "L001", "def double (n : Nat) := n + n", refs=(1, 2)),
    ]
    with pytest.raises(ShareError, match="split the Lean block"):
        share(items=items)


def test_a_link_without_lean_target_stops() -> None:
    text = COQ_CHAPTER.replace("#link(<lf-Demo-lab2>)", "#link(<lf-Nowhere>)")
    with pytest.raises(ShareError, match="lf-Nowhere"):
        shareport.share(text, "lf/demo.typ", SIDE, ITEMS, TARGET, "Rocq")
    side = {**SIDE, "links": {"lf-Nowhere": ""}}
    shared = shareport.share(text, "lf/demo.typ", side, ITEMS, TARGET, "Rocq")
    assert '#part("링크 lf-Nowhere")[아래]' in shared.common
    assert (
        '"링크 lf-Nowhere": body => link(<lf-Nowhere>, body),'
        in shared.coq_side
    )
    assert '"링크 lf-Nowhere": body => body,' in shared.lean_side


def test_a_link_to_a_volume_of_the_same_id_is_found() -> None:
    target = Target("secf", "StaticIFC", frozenset({"secf-Bib-X"}))
    assert (
        shareport.lean_label_of("secf-Bib-X", target, "secf") == "secf-Bib-X"
    )
    assert shareport.lean_label_of("secf-SpecCT", target, "secf") is None
    labels = frozenset({"secf-SpecCT"})
    assert audit.lean_label("secf-SpecCT", labels) == "secf-SpecCT"


KEEP = {"coq": "Rocq에서 정의한", "note": "n"}


def test_kept_names_stay_as_written() -> None:
    shared = share({**SIDE, "keep-name": [KEEP]})
    assert "`double`은 Rocq에서 정의한 함수입니다." in shared.common
    assert '#langname("는") #t[`nat`][를] 씁니다.' in shared.common
    assert shared.langname == 1
    for keep, message in (
        ({**KEEP, "coq": "에서 정의한"}, "does not hold"),
        ({**KEEP, "coq": "Rocq에서 증명한"}, "0 time"),
    ):
        with pytest.raises(ShareError, match=message):
            share({**SIDE, "keep-name": [keep]})
    prose = sfl.typblocks.prose(COQ_CHAPTER)
    report = sfl.Report()
    sfl.check_kept_names({"keep-name": [KEEP]}, prose, report)
    assert report.errors == []
    wrong = [{"coq": "에서 정의한"}, {"coq": "없는 글", "note": "n"}]
    sfl.check_kept_names({"keep-name": wrong}, prose, report)
    assert len(report.errors) == 3


def test_lean_side_links_must_exist() -> None:
    side = {
        **SIDE,
        "prose": [
            {**SIDE["prose"][0], "lean": "#link(<vfa-ADT>)[ADT] 이야기."},
            SIDE["prose"][1],
        ],
    }
    with pytest.raises(ShareError, match="vfa-ADT"):
        share(side)


def compile_html(root: Path, key: str, out: Path) -> str:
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
            str(root / key / "lf" / "main.typ"),
            str(out),
        ),
        capture_output=True,
        text=True,
        check=False,
    )
    assert done.returncode == 0, done.stderr
    return out.read_text(encoding="utf-8")


def make_root(tmp_path: Path, name: str) -> Path:
    root = tmp_path / name
    shutil.copytree(TYPST / "lib", root / "lib")
    for key, numbered in (("coq", "false"), ("lean", "true")):
        (root / key / "lf").mkdir(parents=True)
        shutil.copy(TYPST / key / "profile.toml", root / key)
        (root / key / "lf" / "main.typ").write_text(
            MAIN.format(key=key, numbered=numbered), encoding="utf-8"
        )
    return root


@pytest.mark.skipif(shutil.which("typst") is None, reason="needs typst")
def test_coq_edition_stays_the_same(tmp_path: Path) -> None:
    before = make_root(tmp_path, "before")
    (before / "coq" / "lf" / "demo.typ").write_text(COQ_CHAPTER)
    after = make_root(tmp_path, "after")
    shared = share()
    (after / "common" / "lf").mkdir(parents=True)
    (after / "common" / "lf" / "demo.typ").write_text(shared.common)
    (after / "coq" / "lf" / "demo.typ").write_text(shared.coq_side)
    (after / "lean" / "lf" / "demo.typ").write_text(shared.lean_side)
    a = compile_html(before, "coq", tmp_path / "a.html")
    b = compile_html(after, "coq", tmp_path / "b.html")
    assert a == b
    lean = compile_html(after, "lean", tmp_path / "lean.html")
    assert "Lean은 <code>Nat</code>을 씁니다." in lean
    assert "double_eq_add" in lean
    assert "Lean 코어 라이브러리 이야기입니다." in lean
    assert "def double" in lean and "Definition double" not in lean


def test_side_file_fences_are_checked() -> None:
    blocks = [
        b
        for b in sfl.typblocks.blocks(COQ_CHAPTER)
        if b["lang"] in ("coq", "rocq")
    ]
    line = COQ_CHAPTER.split("\n").index("plain display")
    good = {"fence": [{**SIDE["fence"][0], "line": line}]}
    report = sfl.Report()
    sfl.check_side_fences(good, COQ_CHAPTER, blocks, report)
    assert report.errors == []
    bad = {"fence": [{"after": 1, "coq": "nothing like it", "lean": ""}]}
    sfl.check_side_fences(bad, COQ_CHAPTER, blocks, report)
    assert len(report.errors) == 2


TWIN_FENCES = COQ_CHAPTER + "\n```\nplain display\n```\n"


def test_fences_alike_are_told_apart_by_line() -> None:
    lines = TWIN_FENCES.split("\n")
    first = lines.index("plain display")  # the line its fence opens on
    second = len(lines) - 1 - lines[::-1].index("plain display")
    fence = {**SIDE["fence"][0], "lean": "second"}
    with pytest.raises(ShareError, match="give the `line`"):
        shareport.share(
            TWIN_FENCES,
            "lf/demo.typ",
            {**SIDE, "fence": [fence]},
            ITEMS,
            TARGET,
            "Rocq",
        )
    side = {**SIDE, "fence": [{**fence, "line": second}]}
    shared = shareport.share(
        TWIN_FENCES, "lf/demo.typ", side, ITEMS, TARGET, "Rocq"
    )
    assert "```\nsecond\n```" in shared.lean_side
    assert shared.lean_side.count("plain display") == 0
    blocks = [
        b
        for b in sfl.typblocks.blocks(TWIN_FENCES)
        if b["lang"] in ("coq", "rocq")
    ]
    report = sfl.Report()
    sfl.check_side_fences(side, TWIN_FENCES, blocks, report)
    assert report.errors == []
    sfl.check_side_fences(
        {"fence": [{**fence, "line": first}]}, TWIN_FENCES, blocks, report
    )
    assert report.errors == []
    sfl.check_side_fences(
        {"fence": [{**fence, "line": first + 1}]}, TWIN_FENCES, blocks, report
    )
    assert len(report.errors) == 1


TWIN_PARAGRAPHS = COQ_CHAPTER + "\nCoq 표준 라이브러리 이야기입니다.\n"


def test_paragraphs_alike_are_told_apart_by_line() -> None:
    lines = TWIN_PARAGRAPHS.split("\n")
    excerpt = "Coq 표준 라이브러리 이야기입니다."
    second = len(lines) - lines[::-1].index(excerpt)  # 1-based
    passage = {**SIDE["prose"][0], "lean": "둘째 문단입니다."}
    with pytest.raises(ShareError, match="give a `line`"):
        shareport.share(
            TWIN_PARAGRAPHS,
            "lf/demo.typ",
            {**SIDE, "prose": [passage, SIDE["prose"][1]]},
            ITEMS,
            TARGET,
            "Rocq",
        )
    side = {**SIDE, "prose": [{**passage, "line": second}, SIDE["prose"][1]]}
    shared = shareport.share(
        TWIN_PARAGRAPHS, "lf/demo.typ", side, ITEMS, TARGET, "Rocq"
    )
    assert "둘째 문단입니다." in shared.lean_side
    blocks = [
        b
        for b in sfl.typblocks.blocks(TWIN_PARAGRAPHS)
        if b["lang"] in ("coq", "rocq")
    ]
    report = sfl.Report()
    sfl.check_side(side, TWIN_PARAGRAPHS, blocks, report)
    assert report.errors == []
    sfl.check_side(
        {"prose": [{**passage, "line": second + 1}]},
        TWIN_PARAGRAPHS,
        blocks,
        report,
    )
    assert report.errors == [
        "prose #1: the paragraph on line "
        f"{second + 1} does not hold the excerpt once"
    ]


def test_a_chapter_of_prose_only_is_checked(tmp_path: Path) -> None:
    side_file = tmp_path / "Preface.toml"
    side_file.write_text('coq = "qc/no-such-chapter.typ"\n', encoding="utf-8")
    report = sfl.Report()
    sfl.check_prose_only(side_file, report)
    assert len(report.errors) == 1 and "needs coq" in report.errors[0]
    blocks = [
        b
        for b in sfl.typblocks.blocks(COQ_CHAPTER)
        if b["lang"] in ("coq", "rocq")
    ]
    report = sfl.Report()
    sfl.check_side(
        {"prose": [{"after": 0, "coq": "없는 문장", "note": "n"}]},
        COQ_CHAPTER,
        blocks,
        report,
    )
    assert report.errors == [
        "prose #1: excerpt found 0 time(s) in the Coq prose"
    ]


def test_a_deviation_names_a_coq_block() -> None:
    blocks = [
        b
        for b in sfl.typblocks.blocks(COQ_CHAPTER)
        if b["lang"] in ("coq", "rocq")
    ]
    report = sfl.Report()
    sfl.check_side(
        {"deviation": [{"coq": 1, "what": "w", "why": "y"}]},
        COQ_CHAPTER,
        blocks,
        report,
    )
    assert report.errors == []
    report = sfl.Report()
    sfl.check_side(
        {
            "deviation": [
                {"coq": 999, "what": "w", "why": "y"},
                {"coq": "1", "what": "w", "why": "y"},
            ]
        },
        COQ_CHAPTER,
        blocks,
        report,
    )
    n = len(blocks)
    assert report.errors == [
        f"deviation #1: coq = 999 is not a Coq block number (1..{n})",
        f"deviation #2: coq = '1' is not a Coq block number (1..{n})",
    ]


def test_the_axiom_probe_reads_a_wrapped_list() -> None:
    # as Lean prints SLF.LibSepReference's 17 axioms: one name per line
    expected = [f"SLF.LibSepReference.ax{i}" for i in range(17)]
    wrapped = "AXIOMS [" + ",\n ".join(expected) + "]\n"
    assert sfl.probed_axioms(wrapped) == expected
    assert sfl.probed_axioms("AXIOMS #[A.b, A.c]\n") == ["A.b", "A.c"]
    assert sfl.probed_axioms("AXIOMS #[]\n") == []
    assert sfl.probed_axioms("AXIOMS ?\n") is None
    assert sfl.probed_axioms("error: unknown module prefix 'SLF'\n") is None


def test_a_reserved_name_gets_another_function() -> None:
    shared = shareport.share(
        COQ_CHAPTER, "lf/auto.typ", SIDE, ITEMS, TARGET, "Rocq"
    )
    assert "#let auto-chapter(id, t, part) = [" in shared.common
    assert '#import "/common/lf/auto.typ": auto-chapter' in shared.lean_side
    assert shared.coq_side.rstrip().endswith(
        "#auto-chapter(..side(ids, parts))"
    )


HEADING_PASSAGE = {
    "after": 1,
    "coq": "== 성질",
    "note": "n",
    "lean": "== Lean의 성질",
}


@pytest.mark.parametrize("label", ("", " <lf-Demo--1>"))
def test_a_heading_passage_gets_the_lean_label(label: str) -> None:
    side = {
        **SIDE,
        "prose": [{**HEADING_PASSAGE, "lean": "== Lean의 성질" + label}],
    }
    shared = share(side)
    assert "== Lean의 성질 <lf-Demo--1>" in shared.lean_side
    assert "lf-Demo--1" in shared.own_labels


def test_labels_of_another_volume_or_taken_stop() -> None:
    coq_label = {**HEADING_PASSAGE, "lean": "== Lean의 성질 <lf-Demo-lab2>"}
    with pytest.raises(ShareError, match="leave the label out"):
        share({**SIDE, "prose": [coq_label]})
    taken = Target("lf", "Demo", frozenset({"lf-Demo--1"}))
    with pytest.raises(ShareError, match="has it already"):
        shareport.share(COQ_CHAPTER, "lf/demo.typ", SIDE, ITEMS, taken, "Rocq")
    added = {
        "after": 3,
        "coq": "Coq 표준 라이브러리",
        "note": "n",
        "lean": "#anchor(<plf-Demo-x>)[여기]",
    }
    with pytest.raises(ShareError, match="not <lf-Demo"):
        share({**SIDE, "prose": [added, SIDE["prose"][1]]})


def test_exercise_names_are_checked() -> None:
    notes = (
        share().notes
    )  # the box shows double_eq_add; the code declares double_plus
    assert any(
        "exercise double_plus" in n and "double_plus" in n for n in notes
    )
    side = {**SIDE, "exercises": {}}
    assert not any("exercise double_plus" in n for n in share(side).notes)
    assert shareport.names_an_exercise(
        "BoolTree.rec", "inductive BoolTree where"
    )
    assert shareport.names_an_exercise(
        "NS.foo", "theorem foo : True := trivial"
    )
    assert shareport.declarations(
        "def a := 1\n-- def b := 2\ntheorem c : True := by\n"
    ) == [
        "a",
        "c",
    ]
    ch = sfl.parse_text(
        "--@ chapter LF.Demo\n--@ block L001 exercise=foo_bar\n"
        "theorem fooBar : True := by\n  sorry\n",
        Path("Demo.lean"),
    )
    report = sfl.Report()
    sfl.check_exercise_names(ch, {}, report)
    assert len(report.warnings) == 1 and "fooBar" in report.warnings[0]
    report = sfl.Report()
    sfl.check_exercise_names(ch, {"exercises": {"foo_bar": "fooBar"}}, report)
    assert report.warnings == []


def test_an_exercise_is_named_by_the_code_with_blanks() -> None:
    given = "def insert (x : Nat) (l : List Nat) : List Nat := x :: l"
    blank = "--  여기를 채우세요"
    assert shareport.reader_code((given, blank)) == blank
    assert shareport.declarations(shareport.reader_code((given, blank))) == []
    proof = "theorem insert_ok : True := by\n  sorry"
    assert shareport.reader_code((given, proof)) == proof
    assert shareport.reader_code((given,)) == given


def test_check_warns_of_labels_in_heading_passages() -> None:
    report = sfl.Report()
    side = {
        "prose": [
            HEADING_PASSAGE,
            {**HEADING_PASSAGE, "lean": "== 성질 <lf-Demo-lab2>"},
        ]
    }
    sfl.check_heading_labels(side, report)
    assert len(report.warnings) == 1 and "#2" in report.warnings[0]


# --- cross-chapter audits (lean/tools/audit.py) ---

LEAN_SIDE = """#import "/lib/sf.typ": *
#import "/common/vfa/a.typ": a
#show: chapter

#let ids = (
  "A": <vfa-A>,
)

#let parts = (
  "연습문제 x": body => exercise(stars: 1, name: "x", body),
  "code": ```lean
theorem x_lean : True := by
  sorry
```,
  // 이 판에 아직 없는 장으로 가는 링크
  "링크 vfa-B": body => body,
  "링크 plf-C": body => body,
)

#a(..side(ids, parts, tokens: (:)))
"""
COMMON = """#let a(id, t, part) = [
= A
#id("A")

#part("연습문제 x")[
본문.

#part("code")
]

#part("링크 vfa-B")[B] #part("링크 plf-C")[C]
]
"""


def audit_tree(tmp_path: Path) -> Path:
    typst = tmp_path / "typst"
    (typst / "lean" / "vfa").mkdir(parents=True)
    (typst / "lean" / "plf").mkdir(parents=True)
    (typst / "common" / "vfa").mkdir(parents=True)
    (typst / "common" / "vfa" / "a.typ").write_text(COMMON)
    (typst / "lean" / "vfa" / "a.typ").write_text(
        LEAN_SIDE
        + "\nSee #pending-link(<vfa-B>)[B] and #pending-link(<plf-C>)[C].\n"
    )
    (typst / "lean" / "vfa" / "modules.toml").write_text(
        '[chapters.A]\nfile = "a.typ"\nimports = []\n'
        'ported-from = "vfa/a.typ"\n'
    )
    return typst


def test_audit_links_finds_and_fixes_links_whose_target_came(
    tmp_path: Path,
) -> None:
    typst = audit_tree(tmp_path)
    assert audit.pending_links(typst) == []
    (typst / "lean" / "vfa" / "b.typ").write_text("= B <vfa-B>\n")
    (typst / "lean" / "plf" / "c.typ").write_text("= C <plf-C>\n")
    found = audit.pending_links(typst, fix=True)
    assert len(found) == 4
    text = (typst / "lean" / "vfa" / "a.typ").read_text()
    assert '"링크 vfa-B": body => link(<vfa-B>, body),' in text
    assert '"링크 plf-C": body => xlink(<plf-C>, body),' in text
    assert "#link(<vfa-B>)[B]" in text and "#xlink(<plf-C>)[C]" in text
    assert f"  // {shareport.LINKS_CAME}\n" in text
    assert audit.pending_links(typst) == []


def test_audit_exercises(tmp_path: Path) -> None:
    typst = audit_tree(tmp_path)
    found = audit.exercise_names(typst)
    assert len(found) == 1 and "x_lean" in found[0]
    side = typst / "lean" / "vfa" / "a.typ"
    side.write_text(side.read_text().replace('name: "x"', 'name: "x_lean"'))
    assert audit.exercise_names(typst) == []


@pytest.mark.skipif(shutil.which("typst") is None, reason="needs typst")
def test_pending_link_shows_its_text(tmp_path: Path) -> None:
    root = make_root(tmp_path, "root")
    (root / "lean" / "lf" / "demo.typ").write_text(
        '#import "/lib/sf.typ": *\n#show: chapter\n\n= Demo <lf-Demo>\n\n'
        "앞으로 #pending-link(<lf-Later>)[Later] 장에서 봅니다.\n"
    )
    html = compile_html(root, "lean", tmp_path / "p.html")
    assert "앞으로 Later 장에서 봅니다." in html


# --- the Lean edition's licences ---

CODE_BLOCK = re.compile(r"(?:^|= )```\n(.*?)^```$", re.MULTILINE | re.DOTALL)


def test_lean_license_chapters_carry_upstream_notice() -> None:
    notice = (TYPST / "lean" / "NOTICE").read_text()
    license_text = (TYPST / "lean" / "LICENSE").read_text()
    for vol in ("lf", "plf"):
        text = (TYPST / "lean" / vol / "license.typ").read_text()
        blocks = CODE_BLOCK.findall(text)
        assert notice in blocks
        # The file starts with an empty line, which the chapter leaves out
        assert license_text.strip("\n") in (b.strip("\n") for b in blocks)
        assert "#ported-chapters(" in text and "#MIT-NOTICE" in text
        assert "#upstream-chapters(" in text


def test_mit_notice_is_the_coq_editions() -> None:
    ported = (TYPST / "lean" / "common" / "ported.typ").read_text()
    colophon = (TYPST / "coq" / "vfa" / "colophon.typ").read_text()
    assert CODE_BLOCK.findall(ported) == CODE_BLOCK.findall(colophon)
    vfa = (TYPST / "lean" / "vfa" / "license.typ").read_text()
    assert "#MIT-NOTICE" in vfa
    colophon = (TYPST / "coq" / "secf" / "colophon.typ").read_text()
    assert CODE_BLOCK.findall(ported) == CODE_BLOCK.findall(colophon)
    secf = (TYPST / "lean" / "secf" / "license.typ").read_text()
    assert '#ported-chapters("secf")' in secf and "#MIT-NOTICE" in secf
    colophon = (TYPST / "coq" / "slf" / "colophon.typ").read_text()
    assert CODE_BLOCK.findall(ported) == CODE_BLOCK.findall(colophon)
    slf = (TYPST / "lean" / "slf" / "license.typ").read_text()
    assert '#ported-chapters("slf")' in slf and "#MIT-NOTICE" in slf


TWICE = """#import "/lib/sf.typ": *
#show: chapter

= Twice: 예시 <lf-Twice>

==== 연습문제: 별 1개, 표준 (same\\_name) <lf-Twice-lab1>

```coq
Lemma first_one : True.
Proof. (* 여기를 채우세요 *) Admitted.
```

==== 연습문제: 별 2개, 표준 (same\\_name) <lf-Twice-lab2>

```coq
Lemma second_one : True.
Proof. (* 여기를 채우세요 *) Admitted.
```
"""
TWICE_ITEMS = [
    LeanItem(
        "code", "L001", "theorem first_one : True := by\n  sorry", refs=(1,)
    ),
    LeanItem(
        "code", "L002", "theorem second_one : True := by\n  sorry", refs=(2,)
    ),
]


def share_twice(renames: dict) -> shareport.Shared:
    target = Target("lf", "Twice", frozenset())
    return shareport.share(
        TWICE,
        "lf/twice.typ",
        {"exercises": renames},
        TWICE_ITEMS,
        target,
        "Rocq",
    )


def test_two_exercises_of_one_name_take_a_name_each() -> None:
    lean = share_twice({"same_name": ["first_one", "second_one"]}).lean_side
    assert 'exercise(stars: 1, name: "first_one", body)' in lean
    assert 'exercise(stars: 2, name: "second_one", body)' in lean
    lean = share_twice({"same_name": "both"}).lean_side
    assert lean.count('name: "both"') == 2
    with pytest.raises(ShareError, match="one name per exercise"):
        share_twice({"same_name": ["first_one"]})


def test_a_backtick_in_a_raw_string_opens_no_code_span() -> None:
    text = '코드 #raw("`{") `head` `:=` `x` `}`로 씁니다.'
    runs = {plain for _, _, plain in shareport.code_runs(text)}
    assert "head := x }" in runs
    assert not any("{" in plain for plain in runs)

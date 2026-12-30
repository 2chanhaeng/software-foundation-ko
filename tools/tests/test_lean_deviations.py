"""Tests for the records of what the Lean manuscripts do not keep of a port.

lean/tools/deviations.py writes, for every integrated port, the side file's
deviations from the Coq chapter, its notes and comments, and its blocks'
attributes into lean/deviations/<vol>/<chapter>.toml, and checks that what
a record refers to resolves against the manuscripts (lean/PORTING.md,
5.10); lean/tools/integrate.py writes the record when it integrates.

Run from the project root:
    uv run --with lxml --with pytest pytest tools/tests
"""

import argparse
import shutil
import sys
import tomllib
from pathlib import Path

import pytest

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "lean" / "tools"))
sys.path.insert(0, str(Path(__file__).resolve().parent))

import deviations  # noqa: E402
import integrate  # noqa: E402
import sfl  # noqa: E402
import shareport  # noqa: E402
from test_lean_integrate import COQ_CHAPTER, TARGET  # noqa: E402

TYPST = ROOT / "typst"
COQ_PATH = "lf/demo.typ"
PORT = """--@ chapter LF.Demo
--@ coq lf/demo.typ
--@ import LF.Basics

--@ block L001 coq=1
def double (n : Nat) := n + n
--@ output O001 of=L001 severity=info
double (n : Nat) : Nat
--@ block L002 coq=2 blanks=1 reason="one blank, as Coq's"
theorem double_plus (n : Nat) : double n = n + n := by
  sorry
--@ block L003 display coq=3
example : double 1 = 2 := rfl
--@ drop D001 coq=3 reason="said in the prose"
"""
PASSAGES = """
[[prose]]
after = 3
coq = "Coq 표준 라이브러리"
note = "the library is Lean's"
lean = "Lean 코어 라이브러리 이야기입니다."

[[prose]]
after = 3
coq = "둘째 항목은 Coq 이야기입니다."
note = "n"
lean = "- 둘째 항목은 Lean 이야기입니다."

[[fence]]
after = 3
coq = "plain display"
note = "n"
lean = "lean display"
"""
SIDE_TEXT = (
    """# Side file of the port LF.Demo.
[tokens]
"nat" = { lean = "`Nat`", batchim = true }  # 냇

[exercises]
double_plus = "double_eq_add"  # the Lean name

[[deviation]]
coq = 2
what = "`∀ n, double n = n + n` → `(n : Nat)`"
why = "a binder, as Lean writes it"
"""
    + PASSAGES
    + """
[[keep-name]]
coq = "Rocq에서 정의한"
note = "n"
"""
)
PROSE_SIDE = (
    f'coq = "{COQ_PATH}"\n\n'
    '[exercises]\ndouble_plus = "double_eq_add"\n' + PASSAGES
)
COQ_VOLUME = '#include "preface.typ"\n#include "demo.typ"\n'
LEAN_VOLUME = '#include "preface.typ"\n'
MODULES = '# LF\n\n[prose.Preface]\nfile = "preface.typ"\n'


def port() -> sfl.Chapter:
    return sfl.parse_text(PORT, Path("Demo.lean"))


def shared(text: str = SIDE_TEXT) -> shareport.Shared:
    items = integrate.lean_items(port())
    return shareport.share(
        COQ_CHAPTER, COQ_PATH, tomllib.loads(text), items, TARGET, "Rocq"
    )


def texts(chapter: shareport.Shared) -> deviations.Shared:
    return deviations.Shared(
        chapter.coq_side, chapter.lean_side, chapter.common
    )


def record(chapter: shareport.Shared) -> dict:
    return deviations.build(
        "LF.Demo",
        COQ_PATH,
        tomllib.loads(SIDE_TEXT),
        SIDE_TEXT,
        port(),
        texts(chapter),
        "test",
        deviations.places_of(chapter.passages),
    )


def port_blocks() -> tuple[tuple[str, str], ...]:
    keys = deviations.manuscript_keys(port())
    return tuple(
        (keys[b.key], b.text) for b in port().blocks if b.kind == "block"
    )


def test_the_coq_blocks_of_a_shared_side_keep_their_numbers() -> None:
    side = shared().coq_side
    original = tuple(
        sfl.typblocks.norm(b["code"])
        for b in sfl.typblocks.blocks(COQ_CHAPTER)
        if b["lang"] in deviations.COQ_LANGS
    )
    found = deviations.coq_blocks(side)
    assert tuple(sfl.typblocks.norm(f.code) for _, f in found) == original
    assert deviations.coq_parts(side) == ("double", "double_plus", "e")
    # typblocks sees no block that opens after a part's key
    assert not [
        b
        for b in sfl.typblocks.blocks(side)
        if b["lang"] in deviations.COQ_LANGS
    ]


def test_sfl_coq_numbers_a_shared_side(
    tmp_path: Path,
    monkeypatch: pytest.MonkeyPatch,
    capsys: pytest.CaptureFixture[str],
) -> None:
    (tmp_path / "lf").mkdir()
    (tmp_path / COQ_PATH).write_text(shared().coq_side, encoding="utf-8")
    monkeypatch.setattr(sfl, "TYPST_COQ", tmp_path)
    sfl.cmd_coq(argparse.Namespace(manuscript=COQ_PATH, tokens=False))
    lines = capsys.readouterr().out.strip().split("\n")
    assert len(lines) == 3
    assert "part 'double_plus'" in lines[1]
    assert "blanks 1" in lines[1]


def test_a_record_keeps_what_the_manuscripts_do_not() -> None:
    chapter = shared()
    rec = record(chapter)
    assert rec["module"] == "LF.Demo" and rec["coq"] == COQ_PATH
    assert rec["deviation"] == [
        {
            "coq": 2,
            "what": "`∀ n, double n = n + n` → `(n : Nat)`",
            "why": "a binder, as Lean writes it",
            "part": "double_plus",
        }
    ]
    assert rec["drop"] == [
        {"coq": "3", "reason": "said in the prose", "part": "e"}
    ]
    assert rec["blocks"] == {
        "L001": {"coq": "1"},
        "L002": {"coq": "2", "blanks": "1", "reason": "one blank, as Coq's"},
        "L003": {"coq": "3"},
    }
    assert [p["part"] for p in rec["prose"]] == ["성질 2", "성질 1"]
    assert rec["fence"] == [
        {"after": 3, "coq": "plain display", "note": "n", "part": "성질 3"}
    ]
    assert all("lean" not in p for p in rec["prose"] + rec["fence"])
    assert rec["keep-name"] == [{"coq": "Rocq에서 정의한", "note": "n"}]
    # the token spellings are in the manuscript; their comments are not
    assert rec["comments"] == (
        "# Side file of the port LF.Demo.\n"
        '"nat" = …  # 냇\n'
        "double_plus = …  # the Lean name\n"
    )
    assert "tokens" not in rec and "exercises" not in rec
    assert tomllib.loads(deviations.dumps(rec)) == rec
    assert deviations.problems(rec, texts(chapter), port_blocks()) == []


def test_integration_and_the_manuscripts_place_passages_alike() -> None:
    chapter = shared()
    side = tomllib.loads(SIDE_TEXT)
    assert deviations.places_of(chapter.passages) == deviations.passage_places(
        side, texts(chapter)
    )


@pytest.mark.parametrize(
    ("change", "message"),
    (
        (
            {"deviation": [{"coq": 99, "what": "w", "why": "y"}]},
            "coq = 99 is not a Coq block of the chapter (1..3)",
        ),
        (
            {"deviation": [{"coq": 1, "what": "w", "why": "y", "part": "e"}]},
            "Coq block 1 is in part 'double', not 'e'",
        ),
        (
            {"drop": [{"coq": "3", "reason": "r", "blanks-to": "L009"}]},
            "blanks-to = 'L009' is not a block",
        ),
        (
            {"keep-name": [{"coq": "Coq에서 정의한", "note": "n"}]},
            "the excerpt is not in the shared text",
        ),
    ),
)
def test_what_no_longer_resolves_is_listed(change: dict, message: str) -> None:
    chapter = shared()
    rec = {**record(chapter), **change}
    found = deviations.problems(rec, texts(chapter), port_blocks())
    assert len(found) == 1 and message in found[0], found


def test_passages_and_blocks_that_moved_are_listed() -> None:
    chapter = shared()
    rec = record(chapter)
    moved = {
        **rec,
        "prose": [{**rec["prose"][0], "part": "성질 1"}, rec["prose"][1]],
        "fence": [{**rec["fence"][0], "part": "없는 부분"}],
    }
    assert deviations.problems(moved, texts(chapter), port_blocks()) == [
        "[[prose]] #1: the Coq side's part '성질 1' does not hold the excerpt",
        "[[fence]] #1: no part '없는 부분' in both sides",
    ]
    blocks = port_blocks()
    assert deviations.problems(rec, texts(chapter), blocks[:2]) == [
        "[blocks]: 3 blocks, the manuscript has 2 (or another order); "
        "first difference at the end"
    ]
    wrong = {**rec, "blocks": {**rec["blocks"], "L002": {"coq": "1"}}}
    assert deviations.problems(wrong, texts(chapter), blocks) == [
        "[blocks] L002: in part 'double_plus', its Coq block(s) in ['double']"
    ]
    assert deviations.problems(rec, texts(chapter), None) == [
        "[blocks]: the chapter has no Lean code"
    ]


@pytest.mark.parametrize(
    "text",
    (
        "plain",
        'with "quotes" and \\ a backslash',
        "a \\ backslash only",
        "two\nlines with ''' and a trailing '",
        "two\nlines\n",
        "a tab\tand a bell \x07",
        "it's",
    ),
)
def test_a_record_reads_back_as_written(text: str) -> None:
    rec = {
        "module": "LF.Demo",
        "coq": COQ_PATH,
        "source": text,
        "comments": "# " + text.replace("\n", "\n# ") + "\n",
        "deviation": [{"coq": 1, "what": text, "why": text}],
        "blocks": {"L001": {"coq": "1", "reason": text}},
    }
    assert tomllib.loads(deviations.dumps(rec)) == rec


def test_comment_lines_skip_strings() -> None:
    text = (
        "# a comment\n"
        'a = "# not a comment"  # but this is\n'
        "b = '''\n"
        "# inside a string\n"
        "'''\n"
        'c = """\\"""#"""  # after an escaped quote\n'
        "[tokens]\n"
        '"=?" = { lean = "`==`" }  # 같음\n'
    )
    assert deviations.comment_lines(text) == (
        "# a comment",
        "a = …  # but this is",
        "c = …  # after an escaped quote",
        '"=?" = …  # 같음',
    )


def make_tree(tmp_path: Path) -> Path:
    """A Typst root with an LF volume that can take the demo chapter."""
    typst = tmp_path / "typst"
    for where, text in (
        ("coq/lf/volume.typ", COQ_VOLUME),
        ("coq/lf/demo.typ", COQ_CHAPTER),
        ("lean/lf/volume.typ", LEAN_VOLUME),
        ("lean/lf/preface.typ", "= 머리말 <lf-Preface>\n"),
        (f"lean/lf/{sfl.MODULES_FILE}", MODULES),
    ):
        (typst / where).parent.mkdir(parents=True, exist_ok=True)
        (typst / where).write_text(text, encoding="utf-8")
    shutil.copy(TYPST / "coq" / "profile.toml", typst / "coq")
    return typst


def integrated(tmp_path: Path, monkeypatch: pytest.MonkeyPatch) -> dict:
    """Integrate the demo chapter as prose only (no Lean build needed)."""
    typst = make_tree(tmp_path)
    staging = tmp_path / "staging"
    (staging / "LF").mkdir(parents=True)
    (staging / "LF" / "Demo.toml").write_text(PROSE_SIDE, encoding="utf-8")
    lock = tmp_path / "base.lock.json"
    lock.write_text("{}\n", encoding="utf-8")
    for name, value in (
        ("TYPST", typst),
        ("STAGING", staging),
        ("REPO", tmp_path),
        ("LOCK", lock),
    ):
        monkeypatch.setattr(sfl, name, value)
    monkeypatch.setattr(deviations, "RECORDS", tmp_path / "records")
    work = tmp_path / "work"
    work.mkdir()
    return integrate.plan("LF.Demo", None, work, prose_only=True)


def test_integration_writes_the_record(
    tmp_path: Path, monkeypatch: pytest.MonkeyPatch
) -> None:
    p = integrated(tmp_path, monkeypatch)
    rec = p["record"]
    assert p["record_file"] == tmp_path / "records" / "lf" / "demo.toml"
    assert not p["record_file"].exists()  # until it installs
    assert rec["source"].startswith("integrate.py, ")
    assert [x["part"] for x in rec["prose"]] == ["성질 2", "성질 1"]
    assert rec["prose"][0]["note"] == "the library is Lean's"
    assert "blocks" not in rec and "drop" not in rec
    integrate.install(p, tmp_path / "work")
    assert p["record_file"].read_text(encoding="utf-8") == p["record_text"]
    assert not (tmp_path / "staging" / "LF" / "Demo.toml").exists()
    assert (tmp_path / "work" / "backup" / "Demo.toml").exists()
    typst = tmp_path / "typst"
    assert deviations.audit(typst, tmp_path / "records") == []


def test_integration_stops_when_the_record_exists(
    tmp_path: Path, monkeypatch: pytest.MonkeyPatch
) -> None:
    path = tmp_path / "records" / "lf" / "demo.toml"
    path.parent.mkdir(parents=True)
    path.write_text("", encoding="utf-8")
    with pytest.raises(integrate.IntegrateError, match="exists already"):
        integrated(tmp_path, monkeypatch)


def test_the_lean_labels_hold_the_volumes(tmp_path: Path) -> None:
    volume = tmp_path / "lean" / "plf" / "volume.typ"
    volume.parent.mkdir(parents=True)
    volume.write_text(
        '#volume(\n  id: "plf",\n  title: [프로그래밍 언어 기초],\n)\n'
        "= Equiv <plf-Equiv>\n",
        encoding="utf-8",
    )
    assert integrate.lean_labels(tmp_path) == {"plf", "plf-Equiv"}


def test_the_audit_follows_the_volumes(
    tmp_path: Path, monkeypatch: pytest.MonkeyPatch
) -> None:
    p = integrated(tmp_path, monkeypatch)
    integrate.install(p, tmp_path / "work")
    typst, records = tmp_path / "typst", tmp_path / "records"
    stray = records / "lf" / "gone.toml"
    stray.write_text(p["record_text"], encoding="utf-8")
    assert deviations.audit(typst, records) == [
        "records/lf/gone.toml: no ported chapter has ported-from = "
        '"lf/gone.typ"'
    ]
    stray.unlink()
    # another volume takes the chapter: only the module changes
    (typst / "lean" / "lf").rename(typst / "lean" / "plf")
    assert deviations.audit(typst, records) == [
        "records/lf/demo.toml: module = 'LF.Demo', not 'PLF.Demo'"
    ]
    assert deviations.fix_modules(typst, records) == [
        "records/lf/demo.toml: module LF.Demo -> PLF.Demo"
    ]
    assert deviations.audit(typst, records) == []
    lean_side = typst / "lean" / "plf" / "demo.typ"
    text = lean_side.read_text(encoding="utf-8")
    lean_side.write_text(text.replace('"성질 3"', '"성질 9"'), "utf-8")
    assert deviations.audit(typst, records) == [
        "records/lf/demo.toml: [[fence]] #1: no part '성질 3' in both sides"
    ]
    p["record_file"].unlink()
    assert deviations.audit(typst, records) == [
        "records/lf/demo.toml: no record of PLF.Demo"
    ]

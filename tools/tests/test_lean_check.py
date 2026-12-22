"""Tests for the checker of translated Software Foundations in Lean sources.

Run from the project root:
    uv run --with lxml --with pytest pytest tools/tests
"""

import sys
from pathlib import Path

import pytest

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

import sf_lean_check  # noqa: E402
from sfko.lean_check import (  # noqa: E402
    Problem,
    chapter_pairs,
    check_texts,
    lex_lean,
    scan_inline,
    tokenize,
)

ORIGINAL = """\
import SFLMeta

open Verso.Genre Manual

#doc (Manual) "Basics: Functional Programming" =>
%%%
tag := "Basics"
%%%

# Data and Functions

The new type is called {name}`Day`, and its members are `monday`,
`tuesday`, etc. See {ref "Induction"}[the next chapter] and
[the manual](https://lean-lang.org/doc).
:::dev "Benjamin Pierce (bcpierce00)"
This still does not explain why we do it.
:::
A {deftech}_free variable_ is one that is not bound by a {tech}_binder_.

::::full
Some full prose with _emphasis_ here and there in the text.

:::dev
Nested developer note.
:::
::::

:::terse
Short cue for the lecturer about the code below.
:::

```lean (name := nextDay)
/-- The next day of the week. -/
def nextDay (d : Day) : Day := d -- returns the same day
-- SOLUTION
/- a block
   comment -/
#eval "a string -- not a comment"
```

```leanOutput nextDay
Day.monday
```

```display
if b then x else y
```

```bnf
t ::= x ("variable")
    | t t ("application") ;
```

:::details "Why does this work?"
Because of reasons that are explained in great detail here.
:::

## Exercises
"""

TRANSLATIONS = (
    ('"Basics: Functional Programming"', '"기초: 함수형 프로그래밍"'),
    ("# Data and Functions", "# 데이터와 함수"),
    (
        "The new type is called {name}`Day`, and its members are `monday`,\n"
        '`tuesday`, etc. See {ref "Induction"}[the next chapter] and\n'
        "[the manual](https://lean-lang.org/doc).",
        "새 타입의 이름은 {name}`Day`이고 원소는 `monday`, `tuesday` "
        '등입니다. {ref "Induction"}[다음 장]과\n'
        "[매뉴얼](https://lean-lang.org/doc)을 보세요.",
    ),
    (
        "A {deftech}_free variable_ is one that is not bound by a "
        "{tech}_binder_.",
        '{deftech (key := "free variable")}_자유 변수_란 '
        '{tech (key := "binder")}_묶개_에 묶이지 않은 변수입니다.',
    ),
    (
        "Some full prose with _emphasis_ here and there in the text.",
        "곳곳에 _강조_ 가 있는 본문입니다.",
    ),
    ("-- returns the same day", "-- 같은 날을 돌려줍니다"),
    ("/- a block\n   comment -/", "/- 블록\n   주석 -/"),
    ("if b then x else y", "b이면 x, 아니면 y"),
    ('("variable")', '("변수")'),
    ('"Why does this work?"', '"왜 이렇게 되나요?"'),
    (
        "Because of reasons that are explained in great detail here.",
        "여기서 자세히 설명하는 이유 때문입니다.",
    ),
    ("## Exercises", "## 연습 문제"),
)


def edit(text: str, *replacements: tuple[str, str]) -> str:
    def apply(text: str, replacement: tuple[str, str]) -> str:
        old, new = replacement
        assert text.count(old) == 1, old
        return text.replace(old, new)

    result = text
    for replacement in replacements:
        result = apply(result, replacement)
    return result


TRANSLATED = edit(ORIGINAL, *TRANSLATIONS)


def problems_of(translated: str, original: str = ORIGINAL) -> tuple:
    return check_texts(original, translated)


def errors_of(translated: str, original: str = ORIGINAL) -> tuple:
    return tuple(
        p for p in problems_of(translated, original) if p.severity == "ERROR"
    )


def line_of(text: str, needle: str) -> int:
    return next(
        k + 1 for k, line in enumerate(text.split("\n")) if needle in line
    )


def test_identical_files_only_warn_about_untranslated_text() -> None:
    problems = problems_of(ORIGINAL)
    assert problems
    assert {p.kind for p in problems} == {"untranslated"}
    assert {p.severity for p in problems} == {"WARNING"}


def test_a_good_translation_has_no_problems() -> None:
    assert problems_of(TRANSLATED) == ()


def test_problem_format() -> None:
    problem = Problem("ERROR", 3, 4, "code", "message")
    assert str(problem) == "ERROR 3/4 code: message"


def test_lean_header_must_stay_identical() -> None:
    (problem,) = errors_of(edit(TRANSLATED, ("open Verso", "open  Verso")))
    assert (problem.kind, problem.original_line) == ("header", 3)


def test_metadata_must_stay_identical() -> None:
    (problem,) = errors_of(edit(TRANSLATED, ('"Basics"', '"기초"')))
    assert problem.kind == "metadata"
    assert "Korean" in problem.message


def test_heading_level_must_stay() -> None:
    (problem,) = errors_of(edit(TRANSLATED, ("## 연습", "### 연습")))
    assert problem.kind == "structure"
    assert "'## Exercises'" in problem.message


def test_fence_info_string_must_stay() -> None:
    changed = edit(TRANSLATED, ("```lean (name := nextDay)", "```lean"))
    (problem,) = errors_of(changed)
    assert problem.kind == "structure"
    assert "(name := nextDay)" in problem.message
    assert problem.translated_line == line_of(changed, "```lean")


def test_paragraph_split_is_reported_once() -> None:
    changed = edit(TRANSLATED, ("원소는 `monday`, ", "원소는 `monday`,\n\n"))
    (problem,) = errors_of(changed)
    assert problem.kind == "structure"
    assert "became 2" in problem.message
    assert problem.original_line == line_of(ORIGINAL, "The new type")


def test_merged_paragraphs_are_reported() -> None:
    changed = edit(
        TRANSLATED,
        ("돌려줍니다", "돌려줍니다"),
        ("\n\n:::terse", "\n:::terse"),
    )
    assert errors_of(changed) == ()
    original = "# A\n\nfirst paragraph\n\nsecond paragraph\n"
    (problem,) = errors_of("# 가\n\n첫 문단\n둘째 문단\n", original)
    assert "merged" in problem.message


def test_dev_between_prose_lines_must_stay() -> None:
    changed = edit(TRANSLATED, ("explain why", "설명하지"))
    (problem,) = errors_of(changed)
    assert problem.kind == "unrendered"
    assert ":::dev" in problem.message
    assert "Korean" in problem.message
    assert problem.original_line == line_of(ORIGINAL, "explain why")


def test_nested_dev_inside_full_must_stay() -> None:
    changed = edit(TRANSLATED, ("Nested developer note.", "중첩된 메모."))
    (problem,) = errors_of(changed)
    assert problem.kind == "unrendered"
    assert problem.original_line == line_of(ORIGINAL, "Nested developer")


def test_korean_inside_terse_is_an_error() -> None:
    changed = edit(TRANSLATED, ("Short cue", "짧은 신호"))
    (problem,) = errors_of(changed)
    assert problem.kind == "unrendered"
    assert ":::terse" in problem.message
    assert "Korean" in problem.message


def test_changed_identifier_in_code() -> None:
    changed = edit(TRANSLATED, ("def nextDay (d", "def nextDy (d"))
    (problem,) = errors_of(changed)
    assert problem.kind == "code"
    assert problem.original_line == line_of(ORIGINAL, "def nextDay")


def test_translated_doc_comment_is_an_error() -> None:
    changed = edit(TRANSLATED, ("The next day of the week.", "다음 요일."))
    (problem,) = errors_of(changed)
    assert problem.kind == "code"
    assert "doc comments" in problem.message


def test_marker_comment_must_stay() -> None:
    (problem,) = errors_of(edit(TRANSLATED, ("-- SOLUTION", "-- 해답")))
    assert "marker comments" in problem.message


def test_string_literal_must_stay() -> None:
    changed = edit(TRANSLATED, ('"a string --', '"문자열 --'))
    (problem,) = errors_of(changed)
    assert "string literals" in problem.message


def test_comment_must_stay_a_comment() -> None:
    changed = edit(
        TRANSLATED, ("-- 같은 날을 돌려줍니다", "같은 날을 돌려줍니다")
    )
    (problem,) = errors_of(changed)
    assert problem.kind == "code"


def test_code_block_keeps_its_line_count() -> None:
    changed = edit(TRANSLATED, ("/- 블록\n   주석 -/", "/- 블록 주석 -/"))
    problems = errors_of(changed)
    assert problems[0].kind == "code"
    assert "lines" in problems[0].message


def test_lean_output_must_stay_identical() -> None:
    (problem,) = errors_of(edit(TRANSLATED, ("Day.monday\n", "월요일\n")))
    assert problem.kind == "code"
    assert "byte-identical" in problem.message
    assert "Korean" in problem.message


def test_display_block_keeps_its_line_count() -> None:
    changed = edit(TRANSLATED, ("아니면 y", "아니면\ny"))
    (problem,) = errors_of(changed)
    assert "number of lines" in problem.message


def test_bnf_may_translate_labels_only() -> None:
    (problem,) = errors_of(edit(TRANSLATED, ("t t (", "t u (")))
    assert "bnf" in problem.message


def test_dropped_role_is_reported_by_name() -> None:
    changed = edit(TRANSLATED, ("{name}`Day`이고", "`Day`이고"))
    messages = {p.message for p in errors_of(changed)}
    assert messages == {
        "missing {name}`Day`",
        "not in the original: `Day`",
    }


def test_changed_role_head_and_link_target() -> None:
    changed = edit(
        TRANSLATED,
        ('{ref "Induction"}', '{ref "induction"}'),
        ("(https://lean-lang.org/doc)", "(https://lean-lang.org/docs)"),
    )
    messages = {p.message for p in errors_of(changed)}
    assert 'missing {ref "Induction"}' in messages
    assert "missing link target (https://lean-lang.org/doc)" in messages


def test_tech_term_needs_the_english_key() -> None:
    changed = edit(
        TRANSLATED,
        ('{deftech (key := "free variable")}', "{deftech}"),
    )
    missing, extra = errors_of(changed)
    assert missing.message.startswith(
        'missing {deftech} for the term "free variable"'
    )
    assert '{deftech (key := "free variable")}_…_' in missing.message
    assert '"자유 변수"' in extra.message


def test_untranslated_tech_term_may_keep_its_form() -> None:
    changed = edit(
        TRANSLATED, ('{tech (key := "binder")}_묶개_', "{tech}_binder_")
    )
    assert errors_of(changed) == ()


def test_details_summary_may_change_but_other_openers_not() -> None:
    changed = edit(TRANSLATED, (':::dev "Benjamin', ':::dev "Ben'))
    (problem,) = errors_of(changed)
    assert problem.kind == "structure"
    assert "directive opener" in problem.message


def test_untranslated_warning() -> None:
    original_line = (
        "Because of reasons that are explained in great detail here."
    )
    changed = edit(
        TRANSLATED,
        ("여기서 자세히 설명하는 이유 때문입니다.", original_line),
    )
    (problem,) = problems_of(changed)
    assert (problem.severity, problem.kind) == ("WARNING", "untranslated")


def test_broken_emphasis_warning() -> None:
    (problem,) = problems_of(edit(TRANSLATED, ("_강조_", "_강조")))
    assert (problem.severity, problem.kind) == ("WARNING", "emphasis")


def test_block_start_warning() -> None:
    changed = edit(TRANSLATED, ("곳곳에 _강조_", "곳곳에\n- _강조_"))
    (problem,) = problems_of(changed)
    assert (problem.severity, problem.kind) == ("WARNING", "block-start")
    assert problem.translated_line == line_of(changed, "- _강조_")


def test_one_slip_does_not_cascade() -> None:
    changed = edit(
        TRANSLATED,
        ("::::full\n", ""),
        ("def nextDay (d", "def nextDy (d"),
    )
    problems = errors_of(changed)
    assert len(problems) == 2
    assert "missing in the translation" in problems[0].message
    assert problems[1].kind == "code"


def test_unclosed_fence() -> None:
    changed = edit(TRANSLATED, (";\n```\n", ";\n"))
    problems = errors_of(changed)
    assert problems
    assert "never closed" in " ".join(p.message for p in problems)


def test_lean_module_without_doc_is_code() -> None:
    original = "import Lean\n-- a comment\ndef x := 1\n"
    assert errors_of("import Lean\n-- 주석\ndef x := 1\n", original) == ()
    (problem,) = errors_of("import Lean\n-- 주석\ndef y := 1\n", original)
    assert (problem.kind, problem.original_line) == ("code", 3)


def test_part_of_a_chapter_starting_at_a_heading() -> None:
    original = "## Part\n\nSome words in a sentence here.\n"
    assert errors_of("## 부분\n\n문장 하나.\n", original) == ()
    (token, *_) = tokenize(original)
    assert token.kind == "HEADING"
    # a translation that lost its heading is still read as Verso
    (problem,) = errors_of("문장 하나.\n", original)
    assert "heading" in problem.message


def test_trailing_spaces_on_structural_lines_are_ignored() -> None:
    changed = edit(TRANSLATED, (":::terse\n", ":::terse  \n"))
    assert errors_of(changed) == ()


def test_split_and_merge_are_located_by_content() -> None:
    original = "# A\n\none `a`\n\ntwo `b`\n\nthree `c`\n\nfour `d`\n"
    merged = "# 가\n\n하나 `a`\n둘 `b`\n\n셋 `c`\n\n넷 `d`\n"
    (problem,) = errors_of(merged, original)
    assert "2 prose chunks of the original (lines 3, 5)" in problem.message
    split = "# 가\n\n하나 `a`\n\n둘 `b`\n\n셋 `c`\n\n넷\n\n`d`\n"
    (problem,) = errors_of(split, original)
    assert problem.original_line == 9
    assert "became 2" in problem.message
    lost = "# 가\n\n하나 `a`\n\n둘 `b`\n\n넷 `d`\n"
    messages = tuple(p.message for p in errors_of(lost, original))
    assert "missing `c`" in messages


def test_lean_lexer() -> None:
    segments = lex_lean('f \'"\' "--" /- a /- b -/ c -/ x -- d\n/-- e -/')
    assert segments == (
        ("code", "f "),
        ("string", "'\"'"),
        ("code", " "),
        ("string", '"--"'),
        ("code", " "),
        ("block", "/- a /- b -/ c -/"),
        ("code", " x "),
        ("line", "-- d"),
        ("code", "\n"),
        ("doc", "/-- e -/"),
    )


def test_inline_scanner() -> None:
    inline = scan_inline(
        "a {name}`x` ``y `z` `` {citep Bib.a}[] \\{ "
        '{tech (key := "k")}_t_ [l](u (v)) <https://e.org>'
    )
    assert tuple(element for element, _ in inline.elements) == (
        ("code", "{name}", "x"),
        ("code", "", "y `z` "),
        ("role", "{citep Bib.a}"),
        ("tech", "tech", "k"),
        ("link", "u (v)"),
        ("link", "https://e.org"),
    )


@pytest.mark.parametrize(
    ("translated", "status"), ((TRANSLATED, 0), (ORIGINAL + "\n# X\n", 1))
)
def test_cli(
    tmp_path: Path,
    capsys: pytest.CaptureFixture[str],
    translated: str,
    status: int,
) -> None:
    original_path = tmp_path / "original.lean"
    translated_path = tmp_path / "translated.lean"
    original_path.write_text(ORIGINAL, encoding="utf-8")
    translated_path.write_text(translated, encoding="utf-8")
    assert (
        sf_lean_check.main((str(original_path), str(translated_path)))
        == status
    )
    output = capsys.readouterr().out.strip().split("\n")
    assert output[-1].startswith(f"{status} errors")


def write_files(root: Path, *names: str) -> None:
    for name in names:
        path = root / name
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(name, encoding="utf-8")


def link(path: Path, target: str) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.symlink_to(target)


def test_chapter_pairs_map_upstream_to_the_books(tmp_path: Path) -> None:
    upstream, book = tmp_path / "sf-in-lean", tmp_path / "lean"
    write_files(
        upstream,
        "LF.lean",
        "HL.lean",
        "TS.lean",
        "LF/Basics.lean",
        "LF/Scratch.lean",
        "TS/Slang.lean",
        "TS/Stlc.lean",
        "Credits.lean",
        "Bib.lean",
    )
    link(upstream / "HL" / "Slang.lean", "../TS/Slang.lean")
    write_files(
        book,
        "lf/LF.lean",
        "lf/LF/Basics.lean",
        "ts/TS/Slang.lean",
        "ts/TS/Stlc.lean",
        "_sfl/Credits.lean",
    )
    link(book / "hl" / "HL" / "Slang.lean", "../../ts/TS/Slang.lean")
    pairs = tuple(
        (original.relative_to(upstream), translated.relative_to(book))
        for original, translated in chapter_pairs(upstream, book)
    )
    assert pairs == (
        (Path("LF/Basics.lean"), Path("lf/LF/Basics.lean")),
        (Path("LF/Scratch.lean"), Path("lf/LF/Scratch.lean")),
        (Path("TS/Slang.lean"), Path("ts/TS/Slang.lean")),
        (Path("TS/Stlc.lean"), Path("ts/TS/Stlc.lean")),
        (Path("Credits.lean"), Path("_sfl/Credits.lean")),
    )

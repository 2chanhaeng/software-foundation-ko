"""Tests for the fonts of the Typst build (tools/sfko/typst_fonts.py,
typst/lib/fonts.typ, typst/lib/html/sf.css).

Run from the project root:
    uv run --with lxml --with pytest pytest tools/tests

The tests that read typst/lib/fonts.typ need ``typst`` on the PATH; they are
skipped without it.
"""

import json
import re
import shutil
import subprocess
import sys
from pathlib import Path

import pytest

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

from sfko.typst_fonts import (  # noqa: E402
    AUTO,
    CONFIG_NAME,
    LOCAL_CONFIG_NAME,
    Catalog,
    Family,
    FontError,
    Fonts,
    Setting,
    catalog_of,
    family_names,
    fonts_layer,
    fonts_of,
    installed_families,
    is_font_family,
    load_fonts,
    merge_layers,
    needs_installed,
    plan_fonts,
    typst_inputs,
)

ROOT = Path(__file__).resolve().parents[2]
TYPST_ROOT = ROOT / "typst"
STYLESHEET = TYPST_ROOT / "lib" / "html" / "sf.css"
GITIGNORE = ROOT / ".gitignore"
TYPST = shutil.which("typst")
needs_typst = pytest.mark.skipif(TYPST is None, reason="typst is not found")
CATALOG = '{ import "/lib/fonts.typ": FONT-CATALOG; FONT-CATALOG }'
SITE_STYLESHEET = (
    '{ import "/lib/fonts.typ": site-stylesheet; str(site-stylesheet()) }'
)
# The fonts that Typst embeds, which `typst fonts` always lists.
EMBEDDED = (
    "DejaVu Sans Mono",
    "Libertinus Serif",
    "New Computer Modern",
    "New Computer Modern Math",
)
# Hangul fonts of a Mac that are no candidates: they must not change the
# chains that `auto` chooses there.
OTHER_MAC_FONTS = ("AppleGothic", "PCMyungjo", "Arial Unicode MS", "Menlo")
# The words that the stylesheet's font-family declarations may hold.
FAMILY_WORDS = frozenset(("var", "inherit"))
VARIABLE_RE = re.compile(r"--(serif|sans|mono):\s*([^;]+);")
FAMILY_RE = re.compile(r"font-family:\s*([^;]+);")
VALID_FAMILIES = (
    '"Noto Serif KR", serif',
    "NanumGothic",
    "monospace",
    "'A;B{C}', serif",  # forbidden characters are text inside quotes
    "Noto Sans KR, Malgun Gothic, sans-serif",
)
INVALID_FAMILIES = (
    "",
    "   ",
    "a; b",
    "a { b",
    "a }",
    "url(x)",
    "a !important",
    "@import",
    "a /* b",
    "a * b",
    '"unclosed',
    "a < b",
    '"a<b"',  # markup is refused inside quotes too
    '"a\\b"',
    "a\nb",
    "a\x7fb",
    "a\x85b",
)


def typst_eval(expression: str, *inputs: str) -> object:
    done = subprocess.run(
        (TYPST, "eval", "--root", str(TYPST_ROOT), *inputs, expression),
        capture_output=True,
        text=True,
        check=True,
    )
    return json.loads(done.stdout)


def real_catalog() -> Catalog:
    return catalog_of(typst_eval(CATALOG))


def installed(*names: str) -> dict[str, str]:
    return installed_families("\n".join((*EMBEDDED, *names)))


def family_set(catalog: Catalog, name: str) -> tuple[str, ...]:
    return tuple(
        family.name
        for chain in catalog.sets[name].values()
        for family in chain
    )


def toy_catalog() -> Catalog:
    return Catalog(
        roles=("serif", "sans", "emph", "mono"),
        candidates={
            "serif": (
                Family("Latin"),
                Family("Myeongjo"),
                Family("Math", "arrows"),
            ),
            "sans": (Family("Gothic"),),
            "emph": (Family("Latin"), Family("Gothic")),
            "mono": (Family("Coding"), Family("Mono")),
        },
        hangul=frozenset(("myeongjo", "gothic", "coding")),
        sets={
            "fixed": {
                "serif": (Family("Latin"), Family("Myeongjo")),
                "sans": (Family("Gothic"),),
                "emph": (Family("Latin"),),
                "mono": (Family("Mono"),),
            }
        },
    )


def write(path: Path, text: str) -> Path:
    path.write_text(text, encoding="utf-8")
    return path


# --- Values of font-family -------------------------------------------------


@pytest.mark.parametrize("value", VALID_FAMILIES)
def test_font_families_that_are_taken(value: str) -> None:
    assert is_font_family(value)


@pytest.mark.parametrize("value", INVALID_FAMILIES)
def test_font_families_that_are_refused(value: str) -> None:
    assert not is_font_family(value)


@pytest.mark.parametrize(
    ("value", "names"),
    (
        ('"Noto Serif KR", serif', ("Noto Serif KR",)),
        (
            "Noto   Serif KR , 'Foo, Bar', monospace",
            ("Noto Serif KR", "Foo, Bar"),
        ),
        ('"serif", serif', ("serif",)),  # quoted, it is a font's name
        ("A, a, B", ("A", "B")),
        ("SANS-SERIF, system-ui, ui-monospace, inherit", ()),
        ("A,, B,", ("A", "B")),
    ),
)
def test_family_names(value: str, names: tuple[str, ...]) -> None:
    assert family_names(value) == names


# --- [fonts] -----------------------------------------------------------------


def test_a_layer_takes_the_two_keys() -> None:
    layer = fonts_layer(
        {"fonts": {"text": "A", "code": ""}, "books": []}, CONFIG_NAME
    )
    assert layer == {
        "text": Setting("A", CONFIG_NAME, "fonts.text"),
        "code": Setting("", CONFIG_NAME, "fonts.code"),
    }
    assert fonts_layer({}, CONFIG_NAME) == {}


@pytest.mark.parametrize(
    ("data", "message"),
    (
        ({"fonts": "A"}, "must be a table"),
        ({"fonts": {"body": "A"}}, "no key 'body'"),
        ({"fonts": {"text": 1}}, "fonts.text must be a string"),
    ),
)
def test_a_layer_refuses(data: dict, message: str) -> None:
    with pytest.raises(FontError, match=re.escape(message)):
        fonts_layer(data, CONFIG_NAME)


def test_the_local_file_wins_key_by_key() -> None:
    main = fonts_layer({"fonts": {"text": "A", "code": "B"}}, CONFIG_NAME)
    local = fonts_layer({"fonts": {"text": ""}}, LOCAL_CONFIG_NAME)
    assert fonts_of(merge_layers((main, local))) == Fonts(text=None, code="B")
    assert fonts_of(merge_layers((local, main))) == Fonts(text="A", code="B")


def test_load_fonts(tmp_path: Path) -> None:
    write(tmp_path / CONFIG_NAME, '[fonts]\ntext = "A, serif"\ncode = "B"\n')
    write(tmp_path / LOCAL_CONFIG_NAME, '[fonts]\ntext = "  C  "\n')
    assert load_fonts(tmp_path, True, {}) == Fonts(text="C", code="B")
    assert load_fonts(tmp_path, False, {}) == Fonts(text="A, serif", code="B")
    assert load_fonts(tmp_path, True, {"text": None, "code": ""}) == Fonts(
        text="C", code=None
    )
    assert load_fonts(tmp_path / "nothing", True, {}) == Fonts()


def test_a_bad_value_names_where_it_is(tmp_path: Path) -> None:
    write(tmp_path / CONFIG_NAME, '[fonts]\ntext = "A"\n')
    write(tmp_path / LOCAL_CONFIG_NAME, "[fonts]\ncode = 'a; b'\n")
    with pytest.raises(FontError, match=r"^typst-press\.local\.toml: fonts"):
        load_fonts(tmp_path, True, {})
    with pytest.raises(FontError, match=r"^the command line: --text-font"):
        load_fonts(tmp_path, False, {"text": "x{"})
    write(tmp_path / LOCAL_CONFIG_NAME, "[fonts\n")
    with pytest.raises(FontError, match=r"^typst-press\.local\.toml: "):
        load_fonts(tmp_path, True, {})


# --- The plan ----------------------------------------------------------------


def test_auto_keeps_the_installed_candidates_in_order() -> None:
    plan = plan_fonts(
        toy_catalog(),
        AUTO,
        Fonts(),
        installed_families("math\nmyeongjo\nGothic\nCoding"),
    )
    assert plan.chains["serif"] == (
        Family("myeongjo"),
        Family("math", "arrows"),
    )
    assert plan.chains["mono"] == (Family("Coding"),)
    assert plan.given == ("serif", "sans", "emph", "mono")
    assert plan.problems == ()


def test_auto_fails_without_hangul() -> None:
    plan = plan_fonts(
        toy_catalog(), AUTO, Fonts(), installed_families("Latin\nGothic\nMono")
    )
    assert len(plan.problems) == 2
    serif, mono = plan.problems
    assert "role serif" in serif and "Myeongjo" in serif
    assert "[fonts] text" in serif and "--fonts fixed" in serif
    assert "role mono" in mono and "Coding" in mono and "--code-font" in mono


def test_named_fonts_come_first() -> None:
    fonts = Fonts(text='"Pretendard", Gothic, sans-serif', code="Missing")
    plan = plan_fonts(
        toy_catalog(),
        AUTO,
        fonts,
        installed_families("Latin\nPretendard\ngothic\nMono"),
    )
    assert plan.chains["sans"] == (Family("Pretendard"), Family("gothic"))
    assert plan.chains["emph"][:2] == (Family("Pretendard"), Family("gothic"))
    # The text has named fonts that are installed, which are taken to set
    # Hangul; code has none, and no candidate with Hangul either.
    assert len(plan.problems) == 1 and "role mono" in plan.problems[0]
    assert plan.notes == (
        "warning: no font that [fonts] code names is installed (Missing); "
        "the PDF uses the automatic fonts",
    )


def test_a_note_per_named_font_that_is_missing() -> None:
    plan = plan_fonts(
        toy_catalog(),
        "fixed",
        Fonts(text="Gothic, Nope, serif"),
        installed_families("Gothic"),
    )
    assert plan.notes == (
        "note: [fonts] text names 'Nope', which is not installed; the PDF "
        "goes without it",
    )
    assert plan.given == ("serif", "sans", "emph")
    assert plan.chains["serif"] == (
        Family("Gothic"),
        Family("Latin"),
        Family("Myeongjo"),
    )
    assert plan.chains["mono"] == (Family("Mono"),)


def test_a_fixed_set_alone_is_one_input() -> None:
    catalog = toy_catalog()
    assert not needs_installed("fixed", Fonts(text="serif"))
    assert needs_installed("fixed", Fonts(code="Mono"))
    assert needs_installed(AUTO, Fonts())
    plan = plan_fonts(catalog, "fixed", Fonts(text="serif"), {})
    assert typst_inputs(plan) == (
        "--input",
        "sf-fonts=fixed",
        "--input",
        "sf-site-text-font=serif",
    )


def test_the_inputs_of_auto() -> None:
    plan = plan_fonts(
        toy_catalog(),
        AUTO,
        Fonts(code='"Fira Code", monospace'),
        installed_families("Myeongjo\nGothic\nCoding\nMath\nFira Code"),
    )
    inputs = dict(value.split("=", 1) for value in typst_inputs(plan)[1::2])
    assert inputs["sf-fonts"] == AUTO
    assert json.loads(inputs["sf-font-serif"]) == [
        "Myeongjo",
        {"name": "Math", "covers": "arrows"},
    ]
    assert json.loads(inputs["sf-font-mono"]) == ["Fira Code", "Coding"]
    assert inputs["sf-site-code-font"] == '"Fira Code", monospace'
    assert "sf-site-text-font" not in inputs


# --- typst/lib/fonts.typ -----------------------------------------------------


@needs_typst
@pytest.mark.parametrize("name", ("macos", "noto"))
def test_auto_on_the_fonts_of_a_set_is_that_set(name: str) -> None:
    """On a machine with the fonts of a set (a Mac: the macos set), auto
    chooses that set, so that the PDF does not change."""
    catalog = real_catalog()
    plan = plan_fonts(
        catalog,
        AUTO,
        Fonts(),
        installed(*family_set(catalog, name), *OTHER_MAC_FONTS),
    )
    assert plan.problems == ()
    assert plan.chains == catalog.sets[name]


@needs_typst
def test_d2coding_comes_first_in_code_wherever_it_is() -> None:
    catalog = real_catalog()
    noto = family_set(catalog, "noto")
    plan = plan_fonts(catalog, AUTO, Fonts(), installed(*noto, "D2Coding"))
    assert plan.chains["mono"][0] == Family("D2Coding")
    assert plan.chains["mono"][1:] == catalog.sets["noto"]["mono"]


@needs_typst
def test_every_role_has_hangul_candidates() -> None:
    catalog = real_catalog()
    assert catalog.roles == ("serif", "sans", "emph", "mono")
    assert all(
        any(f.name.lower() in catalog.hangul for f in catalog.candidates[role])
        for role in catalog.roles
    )
    names = {
        f.name.lower() for chain in catalog.candidates.values() for f in chain
    }
    assert catalog.hangul <= names
    plan = plan_fonts(catalog, AUTO, Fonts(), installed())
    assert len(plan.problems) == len(catalog.roles)


@needs_typst
def test_the_chains_reach_typst() -> None:
    chain = '["A", {"name": "New Computer Modern Math", "covers": "arrows"}]'
    fonts = typst_eval(
        '{ import "/lib/fonts.typ": fonts; fonts.pairs().map(((r, c)) => '
        "(r, c.map(f => if type(f) == dictionary { repr(f.covers) } else "
        "{ f }))).to-dict() }",
        *(f"--input=sf-font-{r}={chain}" for r in ("serif", "sans", "emph")),
        "--input=sf-fonts=auto",
        '--input=sf-font-mono=["B"]',
    )
    assert fonts["mono"] == ["B"]
    assert fonts["serif"][0] == "A"
    assert fonts["serif"][1].startswith("regex(")


@needs_typst
def test_the_site_stylesheet() -> None:
    plain = typst_eval(SITE_STYLESHEET)
    assert plain == STYLESHEET.read_text(encoding="utf-8")
    named = typst_eval(
        SITE_STYLESHEET,
        '--input=sf-site-text-font="Noto Serif KR", serif',
        "--input=sf-site-code-font=  ",
    )
    assert named.startswith(plain)
    assert named[len(plain) :].endswith(
        ':root {\n  --serif: "Noto Serif KR", serif;\n'
        '  --sans: "Noto Serif KR", serif;\n}\n'
    )


# --- The site and the repository -------------------------------------------


def test_the_stylesheet_names_no_font() -> None:
    css = STYLESHEET.read_text(encoding="utf-8")
    variables = dict(VARIABLE_RE.findall(css))
    assert variables == {
        "serif": "serif",
        "sans": "sans-serif",
        "mono": "monospace, monospace",
    }
    words = {
        word
        for value in FAMILY_RE.findall(css)
        for word in re.findall(r"[A-Za-z-]+", value)
        if not word.startswith("--")
    }
    assert words <= FAMILY_WORDS


def test_the_local_configuration_is_not_committed() -> None:
    lines = GITIGNORE.read_text(encoding="utf-8").splitlines()
    assert f"/{LOCAL_CONFIG_NAME}" in lines

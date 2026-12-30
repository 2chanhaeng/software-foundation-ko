"""The fonts of the Typst build: ``[fonts]`` of typst-press.toml, and the
font chains of the PDF.

typst-press.toml, and typst-press.local.toml beside it (which wins key by
key, and is not committed), may name the fonts of the books::

    [fonts]
    text = '"Noto Serif KR", serif'       # text, headings, contents
    code = '"JetBrains Mono", monospace'  # code

The values are CSS ``font-family`` values, checked as verso-press checks
them (``is_font_family``); an empty one is none.  typst-press sets them in
the EPUB; tools/sf_typst_build.py gives them to the HTML site as they are,
and to the PDF as families in front of the chains of their roles (``text``:
serif, sans, emph; ``code``: mono), without the generic families.

The chains come from ``FONT-CATALOG`` of typst/lib/fonts.typ: a fixed set,
or (``auto``) the candidates that are installed, in their order.  Everything
here is pure but ``read_layer`` and ``load_fonts``, which read the files.
"""

import json
import re
import tomllib
from collections.abc import Iterable, Mapping
from dataclasses import dataclass, replace
from functools import reduce
from pathlib import Path
from types import MappingProxyType

CONFIG_NAME = "typst-press.toml"
LOCAL_CONFIG_NAME = "typst-press.local.toml"
FONTS_TABLE = "fonts"
FONT_KEYS = ("text", "code")
AUTO = "auto"
EXAMPLE = '"Noto Serif KR", serif'
QUOTES = frozenset("\"'")
# Not outside quotes: what could end the declaration or its rule, open a
# comment, call a function, or make it !important.
FORBIDDEN_UNQUOTED = frozenset(";{}()!@*/")
# Nowhere, not even inside quotes: an escape, and markup (</style>).
FORBIDDEN_ANYWHERE = frozenset("<>\\")
# Keywords of font-family that name no font: the generic families, and the
# CSS-wide keywords.
FAMILY_KEYWORDS = frozenset(
    (
        "serif",
        "sans-serif",
        "monospace",
        "cursive",
        "fantasy",
        "system-ui",
        "ui-serif",
        "ui-sans-serif",
        "ui-monospace",
        "ui-rounded",
        "emoji",
        "math",
        "fangsong",
        "inherit",
        "initial",
        "unset",
        "revert",
        "revert-layer",
    )
)
# The roles of the PDF that each key of [fonts] leads.
KEY_ROLES = MappingProxyType(
    {"text": ("serif", "sans", "emph"), "code": ("mono",)}
)
ROLE_TEXTS = MappingProxyType(
    {
        "serif": "the text",
        "sans": "the headings",
        "emph": "emphasis",
        "mono": "code",
    }
)
# A quoted name, or a run of other characters, or a quote left open.
TOKEN_RE = re.compile(r"\"[^\"]*\"|'[^']*'|[^\"']+|[\"']")
# One family of a list: quoted names and other characters but commas.
ITEM_RE = re.compile(r"(?:\"[^\"]*\"|'[^']*'|[^,\"'])+")
INPUT_SET = "sf-fonts"
INPUT_CHAIN = "sf-font-{role}"
INPUT_SITE = "sf-site-{key}-font"


class FontError(ValueError):
    """[fonts] is not what the build takes."""


@dataclass(frozen=True)
class Setting:
    """A value of [fonts], with where it was given and how it is called
    there (for messages)."""

    value: str
    source: str  # "typst-press.toml", "the command line"
    label: str  # "fonts.text", "--text-font"


@dataclass(frozen=True)
class Fonts:
    """The fonts that [fonts] names, as font-family values (none: none)."""

    text: str | None = None
    code: str | None = None

    def value(self, key: str) -> str | None:
        return getattr(self, key)


@dataclass(frozen=True)
class Family:
    """A family of a chain; ``covers`` (a key of COVERS in fonts.typ)
    limits it to some characters."""

    name: str
    covers: str | None = None

    def to_json(self) -> str | dict[str, str]:
        if self.covers is None:
            return self.name
        return {"name": self.name, "covers": self.covers}

    def describe(self) -> str:
        return (
            self.name
            if self.covers is None
            else f"{self.name} (only {self.covers})"
        )


@dataclass(frozen=True)
class Catalog:
    """FONT-CATALOG of typst/lib/fonts.typ."""

    roles: tuple[str, ...]
    candidates: Mapping[str, tuple[Family, ...]]
    hangul: frozenset[str]  # lowercase names
    sets: Mapping[str, Mapping[str, tuple[Family, ...]]]


@dataclass(frozen=True)
class FontPlan:
    """The fonts of a build: the chain of every role, the roles whose
    chains go to Typst as inputs, the site's fonts, and what to tell."""

    font_set: str
    chains: Mapping[str, tuple[Family, ...]]
    given: tuple[str, ...]
    site: Fonts
    notes: tuple[str, ...]
    problems: tuple[str, ...]


# --- Values of font-family ---------------------------------------------------


def is_control(char: str) -> bool:
    """C0, DEL and C1 control characters."""
    code = ord(char)
    return code < 0x20 or 0x7F <= code < 0xA0


def is_quoted(token: str) -> bool:
    return len(token) >= 2 and token[0] in QUOTES and token[-1] == token[0]


def is_font_family(value: str) -> bool:
    """Whether a value may be written as ``font-family: VALUE``: not blank,
    no control character, escape or markup anywhere, closed quotes, and none
    of FORBIDDEN_UNQUOTED outside them (verso-press's check)."""
    tokens = tuple(TOKEN_RE.findall(value))
    return (
        bool(value.strip())
        and not any(is_control(c) or c in FORBIDDEN_ANYWHERE for c in value)
        and not any(t in QUOTES for t in tokens)
        and not any(
            c in FORBIDDEN_UNQUOTED
            for t in tokens
            if not is_quoted(t)
            for c in t
        )
    )


def family_name(item: str) -> str | None:
    """The family of one item of a list (none for a keyword): a quoted
    name as it is, other words joined by single spaces."""
    tokens = tuple(TOKEN_RE.findall(item.strip()))
    if len(tokens) == 1 and is_quoted(tokens[0]):
        return tokens[0][1:-1].strip() or None
    words = " ".join(
        word
        for t in tokens
        for word in (t[1:-1] if is_quoted(t) else t).split()
    )
    keyword = len(tokens) == 1 and words.lower() in FAMILY_KEYWORDS
    return None if keyword or not words else words


def family_names(value: str) -> tuple[str, ...]:
    """The fonts that a font-family value names, in order, each once,
    without the generic families and other keywords."""
    names = tuple(
        name
        for name in map(family_name, ITEM_RE.findall(value))
        if name is not None
    )
    return tuple(
        name
        for i, name in enumerate(names)
        if name.lower() not in {n.lower() for n in names[:i]}
    )


# --- [fonts] -----------------------------------------------------------------


def fonts_layer(data: Mapping[str, object], source: str) -> dict[str, Setting]:
    """The settings of [fonts] in one parsed file (or other source)."""
    table = data.get(FONTS_TABLE, {})
    if not isinstance(table, Mapping):
        raise FontError(f"{source}: [{FONTS_TABLE}] must be a table")
    unknown = tuple(key for key in table if key not in FONT_KEYS)
    if unknown:
        raise FontError(
            f"{source}: [{FONTS_TABLE}] has no key "
            f"{', '.join(map(repr, unknown))}; its keys are "
            + " and ".join(FONT_KEYS)
        )
    wrong = tuple(
        key
        for key in FONT_KEYS
        if key in table and not isinstance(table[key], str)
    )
    if wrong:
        raise FontError(
            f"{source}: {FONTS_TABLE}.{wrong[0]} must be a string, a value "
            f"of CSS font-family such as {EXAMPLE!r}"
        )
    return {
        key: Setting(table[key], source, f"{FONTS_TABLE}.{key}")
        for key in FONT_KEYS
        if key in table
    }


def merge_layers(
    layers: Iterable[Mapping[str, Setting]],
) -> dict[str, Setting]:
    """The layers, each later one winning key by key."""
    return reduce(lambda merged, layer: {**merged, **layer}, layers, {})


def checked_value(setting: Setting) -> str | None:
    """A setting's value (none if blank), after checking it."""
    value = setting.value.strip()
    if not value:
        return None
    if not is_font_family(value):
        raise FontError(
            f"{setting.source}: {setting.label} {setting.value!r} is not "
            f"a value of font-family such as {EXAMPLE!r} (names of fonts, "
            "quoted when they have spaces, separated by commas)"
        )
    return value


def fonts_of(settings: Mapping[str, Setting]) -> Fonts:
    return Fonts(
        **{key: checked_value(setting) for key, setting in settings.items()}
    )


def override_layer(overrides: Mapping[str, str | None]) -> dict[str, Setting]:
    """The fonts given on the command line (``--text-font``, …)."""
    return {
        key: Setting(value, "the command line", f"--{key}-font")
        for key, value in overrides.items()
        if value is not None
    }


def read_layer(path: Path) -> dict[str, Setting]:
    """The settings of [fonts] in a file (none if there is no file)."""
    if not path.is_file():
        return {}
    try:
        data = tomllib.loads(path.read_text(encoding="utf-8"))
    except tomllib.TOMLDecodeError as error:
        raise FontError(f"{path.name}: {error}") from error
    return fonts_layer(data, path.name)


def config_files(root: Path, local: bool) -> tuple[Path, ...]:
    """The configuration files, in the order they apply."""
    return (
        root / CONFIG_NAME,
        *((root / LOCAL_CONFIG_NAME,) if local else ()),
    )


def load_fonts(
    root: Path, local: bool, overrides: Mapping[str, str | None]
) -> Fonts:
    """The fonts of typst-press.toml, then typst-press.local.toml (unless
    ``local`` is false), then the command line."""
    layers = (
        *map(read_layer, config_files(root, local)),
        override_layer(overrides),
    )
    return fonts_of(merge_layers(layers))


# --- The catalog and the installed fonts -------------------------------------


def family_of(entry: object) -> Family:
    if isinstance(entry, str):
        return Family(entry)
    if isinstance(entry, Mapping) and "name" in entry:
        covers = entry.get("covers")
        return Family(
            str(entry["name"]), None if covers is None else str(covers)
        )
    raise FontError(f"FONT-CATALOG has a family that is not one: {entry!r}")


def chains_of(
    data: Mapping[str, Iterable[object]],
) -> dict[str, tuple[Family, ...]]:
    return {role: tuple(map(family_of, chain)) for role, chain in data.items()}


def catalog_of(data: Mapping[str, object]) -> Catalog:
    """The catalog from its JSON (``typst eval`` of FONT-CATALOG)."""
    return Catalog(
        roles=tuple(data["roles"]),
        candidates=chains_of(data["candidates"]),
        hangul=frozenset(name.lower() for name in data["hangul"]),
        sets={
            name: chains_of(chains) for name, chains in data["sets"].items()
        },
    )


def installed_families(listing: str) -> dict[str, str]:
    """The families of ``typst fonts``, by their lowercase names (Typst
    finds a family whatever its case)."""
    names = tuple(
        line.strip() for line in listing.splitlines() if line.strip()
    )
    return {name.lower(): name for name in names}


def needs_installed(font_set: str, fonts: Fonts) -> bool:
    """Whether the plan needs the installed fonts (``typst fonts``)."""
    return font_set == AUTO or any(
        family_names(fonts.value(key) or "") for key in FONT_KEYS
    )


# --- The plan ----------------------------------------------------------------


def key_of(role: str) -> str:
    return next(key for key, roles in KEY_ROLES.items() if role in roles)


def present(
    names: Iterable[str], installed: Mapping[str, str]
) -> tuple[str, ...]:
    """The names that are installed, as Typst lists them."""
    return tuple(installed[n.lower()] for n in names if n.lower() in installed)


def automatic(
    candidates: Iterable[Family], installed: Mapping[str, str]
) -> tuple[Family, ...]:
    """The candidates that are installed, in their order."""
    return tuple(
        replace(family, name=installed[family.name.lower()])
        for family in candidates
        if family.name.lower() in installed
    )


def with_named(
    named: tuple[str, ...], chain: tuple[Family, ...]
) -> tuple[Family, ...]:
    """The named families, then the chain without them."""
    seen = frozenset(name.lower() for name in named)
    return tuple(map(Family, named)) + tuple(
        family for family in chain if family.name.lower() not in seen
    )


def named_notes(
    key: str,
    names: tuple[str, ...],
    installed: Mapping[str, str],
    fallback: str,
) -> tuple[str, ...]:
    """What to tell of the fonts that a key names: a line per font that is
    not installed, or a warning when none is."""
    missing = tuple(name for name in names if name.lower() not in installed)
    if names and len(missing) == len(names):
        return (
            f"warning: no font that [{FONTS_TABLE}] {key} names is installed "
            f"({', '.join(names)}); the PDF uses {fallback}",
        )
    return tuple(
        f"note: [{FONTS_TABLE}] {key} names {name!r}, which is not "
        "installed; the PDF goes without it"
        for name in missing
    )


def hangul_problem(
    role: str,
    chain: tuple[Family, ...],
    named: tuple[str, ...],
    catalog: Catalog,
) -> tuple[str, ...]:
    """Why ``auto`` cannot set Hangul in a role (nothing if it can): no
    candidate with Hangul is installed, and [fonts] names none for it."""
    if named or any(family.name.lower() in catalog.hangul for family in chain):
        return ()
    key = key_of(role)
    candidates = ", ".join(
        family.name
        for family in catalog.candidates[role]
        if family.name.lower() in catalog.hangul
    )
    return (
        f"no installed font sets Hangul in {ROLE_TEXTS[role]} of the PDF "
        f"(role {role}); its candidates are {candidates} "
        "(typst/lib/fonts.typ). Install one of them, name a font with "
        f"Hangul in [{FONTS_TABLE}] "
        f"{key} of {CONFIG_NAME} or {LOCAL_CONFIG_NAME} (or --{key}-font), "
        "or choose a font set with --fonts " + "|".join(catalog.sets),
    )


def plan_fonts(
    catalog: Catalog,
    font_set: str,
    fonts: Fonts,
    installed: Mapping[str, str],
) -> FontPlan:
    """The fonts of a build. ``installed`` may be empty when the plan does
    not need it (``needs_installed``)."""
    named = {key: family_names(fonts.value(key) or "") for key in FONT_KEYS}
    found = {key: present(named[key], installed) for key in FONT_KEYS}
    auto = font_set == AUTO
    fallback = "the automatic fonts" if auto else f"the font set {font_set}"
    notes = tuple(
        note
        for key in FONT_KEYS
        for note in named_notes(key, named[key], installed, fallback)
    )
    bases = {
        role: (
            automatic(catalog.candidates[role], installed)
            if auto
            else catalog.sets[font_set][role]
        )
        for role in catalog.roles
    }
    problems = (
        tuple(
            problem
            for role in catalog.roles
            for problem in hangul_problem(
                role, bases[role], found[key_of(role)], catalog
            )
        )
        if auto
        else ()
    )
    return FontPlan(
        font_set=font_set,
        chains={
            role: with_named(found[key_of(role)], bases[role])
            for role in catalog.roles
        },
        given=tuple(
            role for role in catalog.roles if auto or found[key_of(role)]
        ),
        site=fonts,
        notes=notes,
        problems=problems,
    )


def chain_json(chain: Iterable[Family]) -> str:
    return json.dumps(
        [family.to_json() for family in chain], ensure_ascii=False
    )


def typst_inputs(plan: FontPlan) -> tuple[str, ...]:
    """The ``--input`` arguments of Typst for a plan."""
    pairs = (
        (INPUT_SET, plan.font_set),
        *(
            (INPUT_CHAIN.format(role=role), chain_json(plan.chains[role]))
            for role in plan.given
        ),
        *(
            (INPUT_SITE.format(key=key), plan.site.value(key))
            for key in FONT_KEYS
            if plan.site.value(key) is not None
        ),
    )
    return tuple(
        arg for name, value in pairs for arg in ("--input", f"{name}={value}")
    )


def has_site_fonts(plan: FontPlan) -> bool:
    return any(plan.site.value(key) is not None for key in FONT_KEYS)


def describe_plan(plan: FontPlan) -> tuple[str, ...]:
    """The fonts of a plan, a line each: the PDF's chains, the site's."""
    width = max(map(len, plan.chains))
    site = "; ".join(
        f"{key} {plan.site.value(key)}"
        for key in FONT_KEYS
        if plan.site.value(key) is not None
    )
    return (
        f"PDF fonts: {plan.font_set}",
        *(
            f"  {role:{width}}  "
            + ", ".join(family.describe() for family in chain)
            for role, chain in plan.chains.items()
        ),
        "site fonts: " + (site or "the reader's (generic families only)"),
    )

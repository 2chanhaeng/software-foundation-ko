"""Identifier links of Coq code, placed by the rules of ``SFVerso.CoqLinks``.

coqdoc links almost every identifier in the code of the original pages
(``<a class="idref">``): to its definition in the same chapter, in another
chapter, or in the Rocq standard library, and it marks each definition
with an anchor.  The Verso source keeps the code as plain text, and the
links go to a link table per code block, which the Lean side places again
by searching for each linked token in order.  ``find`` and ``eligible``
are the rules of their Lean counterparts in the Verso edition
(``sfverso/SFVerso/CoqLinks.lean`` of commit 88771b8), which
``typst/lib/code.typ`` follows too.
"""

import re
from collections.abc import Mapping
from dataclasses import dataclass

from .verso_code import ConversionError, IdRef

SLUG_CHARS = frozenset(
    "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789-_"
)
SUB_TAG_RE = re.compile(r"</?sub>")
SCHEME_RE = re.compile(r"^[a-z][a-z0-9+.-]*:", re.IGNORECASE)
CHAPTER_HREF_RE = re.compile(r"^([A-Za-z0-9_]+)\.html(?:#(.*))?$")
IDENT_RANGES = (
    ("A", "Z"),
    ("a", "z"),
    ("0", "9"),
    ("À", "Ö"),
    ("Ø", "ö"),
    ("ø", "ɏ"),
    ("Ͱ", "Ͽ"),
    ("₀", "₉"),
)
IDENT_EXTRA = frozenset("_")
COQ_ANCHOR_PREFIX = "coq"
TABLE_SEPARATOR = "\t"
# Marks a target whose anchor the original page lacks (see ``ref_target``).
DANGLING_PREFIX = "?"
# Marks the target of a definition anchor among link targets.
DEFINITION_MARK = "="


@dataclass(frozen=True)
class Entry:
    """One line of a link table."""

    is_def: bool
    skip: int
    token: str
    target: str

    def line(self) -> str:
        kind = "def" if self.is_def else "ref"
        return TABLE_SEPARATOR.join(
            (kind, str(self.skip), self.token, self.target)
        )


# --------------------------------------------------------------------------
# The matching rules (mirrors SFVerso.CoqLinks)
# --------------------------------------------------------------------------


def is_ident_char(char: str) -> bool:
    return char in IDENT_EXTRA or any(
        low <= char <= high for low, high in IDENT_RANGES
    )


def comment_mask(text: str) -> tuple[bool, ...]:
    """Which characters belong to (nested) Coq comments."""
    mask = [False] * len(text)
    i = depth = 0
    in_string = False
    while i < len(text):
        pair = text[i : i + 2]
        if depth:
            mask[i] = True
            if pair in ("(*", "*)"):
                mask[i + 1] = True
                depth += 1 if pair == "(*" else -1
                i += 2
            else:
                i += 1
        elif in_string:
            in_string = text[i] != '"'
            i += 1
        elif pair == "(*":
            mask[i] = mask[i + 1] = True
            depth = 1
            i += 2
        else:
            in_string = text[i] == '"'
            i += 1
    return tuple(mask)


def eligible(text: str, mask: tuple[bool, ...], token: str, i: int) -> bool:
    end = i + len(token)
    return (
        bool(token)
        and end <= len(text)
        and text[i:end] == token
        and not any(mask[i:end])
        and not (
            is_ident_char(token[0]) and i > 0 and is_ident_char(text[i - 1])
        )
        and not (
            is_ident_char(token[-1])
            and end < len(text)
            and is_ident_char(text[end])
        )
    )


def occurrences(
    text: str, mask: tuple[bool, ...], token: str, start: int, stop: int
) -> tuple[int, ...]:
    return tuple(
        i for i in range(start, stop) if eligible(text, mask, token, i)
    )


def find(
    text: str, mask: tuple[bool, ...], token: str, start: int, skip: int
) -> int | None:
    found = occurrences(text, mask, token, start, len(text))
    return found[skip] if skip < len(found) else None


def place(
    text: str, entries: tuple[Entry, ...]
) -> tuple[tuple[int, int], ...]:
    """Where the entries fall, as the Lean side will compute it."""
    mask = comment_mask(text)
    spans: list[tuple[int, int]] = []
    position = 0
    for entry in entries:
        found = find(text, mask, entry.token, position, entry.skip)
        if found is None:
            raise ConversionError(f"링크 {entry.token!r} 를 놓을 수 없습니다")
        position = found + len(entry.token)
        spans.append((found, position))
    return tuple(spans)


def entries_for(
    text: str, spans: tuple[tuple[int, int], ...], targets: tuple[str, ...]
) -> tuple[tuple[Entry, ...], tuple[int, ...]]:
    """Link table entries for links at known spans.

    Returns the entries and the indexes of the links that the rules cannot
    reach (inside a comment, or cutting an identifier), which are left out.
    """
    mask = comment_mask(text)
    entries: list[Entry] = []
    unplaced: list[int] = []
    position = 0
    for index, ((start, end), target) in enumerate(
        zip(spans, targets, strict=True)
    ):
        token = text[start:end]
        if start < position or not eligible(text, mask, token, start):
            unplaced.append(index)
            continue
        skip = len(occurrences(text, mask, token, position, start))
        is_def = target.startswith(DEFINITION_MARK)
        entries.append(
            Entry(is_def, skip, token, target.removeprefix(DEFINITION_MARK))
        )
        position = end
    return tuple(entries), tuple(unplaced)


def table_text(entries: tuple[Entry, ...]) -> str:
    return "\n".join(entry.line() for entry in entries)


# --------------------------------------------------------------------------
# Anchor ids and targets
# --------------------------------------------------------------------------


def slug_part(text: str) -> str:
    """Any text as slug characters; other characters become ``_hex_``."""
    return "".join(c if c in SLUG_CHARS else f"_{ord(c):x}_" for c in text)


def clean_anchor(name: str) -> str:
    """coqdoc writes subscript tags even into ids and hrefs."""
    return SUB_TAG_RE.sub("", name)


def coq_anchor(chapter: str, name: str) -> str:
    return f"{COQ_ANCHOR_PREFIX}-{chapter}-{slug_part(clean_anchor(name))}"


@dataclass(frozen=True)
class CodeTargets:
    """What the code links of one volume may point to."""

    chapter: str
    chapters: frozenset[str]
    # chapter -> the (cleaned) ids of its definition anchors
    definitions: Mapping[str, frozenset[str]]


def ref_target(href: str, targets: CodeTargets) -> str | None:
    """The link-table target of an original ``a.idref`` href.

    ``None`` means that the original target does not exist in the book.
    """
    if SCHEME_RE.match(href):
        return clean_anchor(href)
    if href.startswith("#"):
        href = f"{targets.chapter}.html{href}"
    match = CHAPTER_HREF_RE.match(clean_anchor(href))
    if match is None:
        raise ConversionError(f"알 수 없는 코드 링크 {href!r}")
    page, fragment = match.group(1), match.group(2) or ""
    if page not in targets.chapters:
        return None
    if not fragment:
        return f"@{page}"
    if fragment in targets.definitions.get(page, frozenset()):
        return f"#{coq_anchor(page, fragment)}"
    # coqdoc also links binders that it never anchors; such a link only
    # reaches the top of the chapter, and so does this one.
    return f"{DANGLING_PREFIX}@{page}"


def link_targets(
    refs: tuple[IdRef, ...], targets: CodeTargets
) -> tuple[str | None, ...]:
    """Targets of the links of a block; definitions are written ``=ID``."""
    return tuple(
        f"{DEFINITION_MARK}{coq_anchor(targets.chapter, ref.target)}"
        if ref.is_def
        else ref_target(ref.target, targets)
        for ref in refs
    )

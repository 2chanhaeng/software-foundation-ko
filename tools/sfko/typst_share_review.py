"""Paragraphs that the editions write almost alike but not alike enough
to share: a list for an editor to look over (nothing is changed).

In each place where a unit's instances differ (a part), the paragraphs of
one instance are paired with those of the other, in order, by how alike
their prose is once the inline code and the language's name are set
aside; a pair at least ``LOWER_BAND`` alike is listed, in the band
``UPPER_BAND`` and above or below it, with both texts as Typst markup.
Pairs whose prose is the same (they differ only in code or structure)
are left out: their wording has nothing to align.
"""

import difflib
from collections.abc import Iterator
from dataclasses import dataclass

from .typst_emit import BlockEmitter
from .typst_model import (
    Code,
    Emph,
    Inline,
    Link,
    ListBlock,
    Paragraph,
    Strong,
    Text,
    child_blocks,
)
from .typst_share_model import Fill, SharedChapter

UPPER_BAND = 0.95
LOWER_BAND = 0.85
CODE_MARK = "\N{WHITE SQUARE}"
LANGUAGE_MARK = "\N{BLACK SQUARE}"
# Paragraphs shorter than this (in characters of prose) are not listed.
MIN_REVIEW_PROSE = 20
REVIEW_TITLE = "# 공유 검토 목록: 거의 같은 문단"
REVIEW_INTRO = (
    "두 판이 거의 같게 쓰지만 공유하지 않은 문단의 짝입니다 "
    "(`uv run tools/sf_typst.py --share-review FILE`이 만듭니다). "
    "인라인 코드(□)와 언어 이름(■)을 빼고 비교한 산문의 유사도가 "
    "{upper:.0%} 이상인 짝과 {lower:.0%}~{upper:.0%}인 짝을 장마다 "
    "나눠 적었습니다. 이 목록은 아무것도 바꾸지 않습니다: 한쪽 문구를 "
    "다른 쪽에 맞춰 고치면 다음 변환에서 그 문단이 공유됩니다."
)
BAND_TITLES = (
    "### {upper:.0%} 이상",
    "### {lower:.0%}~{upper:.0%}",
)


@dataclass(frozen=True)
class NearPair:
    """Two paragraphs, one per instance, almost alike."""

    part: str
    ratio: float
    texts: tuple[str, str]


def prose_text(inlines: tuple[Inline, ...], names: tuple[str, ...]) -> str:
    """A paragraph's prose: its inline code as one mark, and the language
    names as another."""
    text = "".join(inline_prose(inline) for inline in inlines)
    for name in names:
        text = text.replace(name, LANGUAGE_MARK)
    return text


def inline_prose(inline: Inline) -> str:
    """One inline's prose (see ``prose_text``)."""
    if isinstance(inline, Code):
        return CODE_MARK
    if isinstance(inline, Text):
        return inline.text
    if isinstance(inline, Emph | Strong | Link):
        return "".join(map(inline_prose, inline.children))
    children = getattr(inline, "children", None)
    if isinstance(children, tuple):
        return "".join(map(inline_prose, children))
    return " "


def fill_paragraphs(fill: Fill) -> tuple[Paragraph, ...]:
    """The paragraphs of a part, those in boxes and lists too."""
    tops = fill.blocks + tuple(b for item in fill.items for b in item)
    return tuple(paragraphs(tops))


def paragraphs(blocks: tuple) -> Iterator[Paragraph]:
    """The paragraphs among blocks, in order."""
    for block in blocks:
        if isinstance(block, Paragraph):
            yield block
        elif isinstance(block, ListBlock):
            for item in block.items:
                yield from paragraphs(item)
        else:
            yield from paragraphs(child_blocks(block))


def similarity(a: str, b: str) -> float:
    """How alike two texts are (0 to 1)."""
    matcher = difflib.SequenceMatcher(None, a, b, autojunk=False)
    if matcher.real_quick_ratio() < LOWER_BAND:
        return 0.0
    if matcher.quick_ratio() < LOWER_BAND:
        return 0.0
    return matcher.ratio()


def near_pairs(
    shared: SharedChapter, names: tuple[str, ...]
) -> tuple[NearPair, ...]:
    """The near pairs of a unit's parts, in order."""
    a_side, b_side = shared.sides
    emitters = tuple(BlockEmitter(s.instance.volume) for s in shared.sides)
    b_parts = dict(b_side.parts)
    found: list[NearPair] = []
    for name, a_fill in a_side.parts:
        xs = fill_paragraphs(a_fill)
        ys = fill_paragraphs(b_parts[name])
        texts = (
            tuple(prose_text(p.children, names) for p in xs),
            tuple(prose_text(p.children, names) for p in ys),
        )
        start = 0
        for x, x_text in zip(xs, texts[0], strict=True):
            if len(x_text.strip()) < MIN_REVIEW_PROSE:
                continue
            scored = tuple(
                (similarity(x_text, y_text), index)
                for index, y_text in enumerate(texts[1][start:], start)
            )
            ratio, index = max(scored, default=(0.0, -1))
            if ratio < LOWER_BAND or x_text == texts[1][index]:
                continue
            found.append(
                NearPair(
                    name,
                    ratio,
                    (
                        emitters[0].block(x),
                        emitters[1].block(ys[index]),
                    ),
                )
            )
            start = index + 1
    return tuple(found)


def review_markdown(
    units: tuple[tuple[SharedChapter, tuple[NearPair, ...]], ...],
) -> str:
    """The review list as Markdown."""
    bounds = {"upper": UPPER_BAND, "lower": LOWER_BAND}
    lines = [REVIEW_TITLE, "", REVIEW_INTRO.format(**bounds), ""]
    for shared, pairs in units:
        if not pairs:
            continue
        a, b = (s.instance.describe() for s in shared.sides)
        lines += [f"## {shared.unit.name}: {a} ↔ {b} ({len(pairs)})", ""]
        bands = (
            tuple(p for p in pairs if p.ratio >= UPPER_BAND),
            tuple(p for p in pairs if p.ratio < UPPER_BAND),
        )
        for title, band in zip(BAND_TITLES, bands, strict=True):
            if not band:
                continue
            lines += [title.format(**bounds), ""]
            for pair in band:
                lines += [f"- `{pair.part}` ({pair.ratio:.3f})", ""]
                for label, text in zip((a, b), pair.texts, strict=True):
                    lines += [f"  **{label}**", "", *quoted(text), ""]
    return "\n".join(lines).rstrip() + "\n"


def quoted(text: str) -> tuple[str, ...]:
    """Typst markup as an indented Markdown code block."""
    return (
        "  ```typst",
        *(f"  {line}" for line in text.splitlines()),
        "  ```",
    )

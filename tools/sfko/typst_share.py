"""Sharing the text of the editions: the units of ``typst_share_units``
made from the models of the editions, checked, measured and written.

For each unit, the chapters of its instances are aligned
(``typst_share_align``) into a template and a side per instance; the
template, filled with each side the way ``typst/lib/share.typ`` fills it,
must give back each instance's model exactly (``instantiate``), or the
conversion fails.  The files are the shared text
(``typst/<directory>/<unit>.typ``) and, in place of each instance's
chapter file, its side (``typst_share_emit``).
"""

import tomllib
from collections.abc import Iterator, Mapping
from dataclasses import dataclass, replace
from pathlib import Path

from .typst_emit import EmitError, chapter_file, is_numbered
from .typst_model import (
    Anchor,
    Block,
    Chapter,
    Citation,
    Definition,
    Definitions,
    Details,
    Edition,
    Emph,
    Epigraph,
    Exercise,
    Heading,
    Inline,
    Internal,
    Link,
    ListBlock,
    Paragraph,
    Quiz,
    Quote,
    Solution,
    Strong,
    Term,
    Text,
    inline_text,
)
from .typst_share_align import (
    link_key,
    prose_weight,
    share_chapters,
)
from .typst_share_emit import emit_shared, emit_side
from .typst_share_inline import CONSONANT, Context, josa_for
from .typst_share_model import (
    RIEUL,
    VOWEL,
    IdAnchor,
    IdLink,
    LangName,
    Part,
    SharedChapter,
    SharedHeading,
    SharedList,
    Side,
    Token,
    Unit,
    WrappedPart,
)

PROFILE_FILE = "profile.toml"


class ShareError(ValueError):
    """A unit cannot be shared as the table says."""


# --- Profiles ---


@dataclass(frozen=True)
class Profile:
    """What sharing needs of an edition's profile: its language's name and
    how it is read (``""``: the particles after it stand as written)."""

    key: str
    name: str
    reading: str


def read_profile(root: Path, key: str) -> Profile:
    """The profile of an edition (``typst/<key>/profile.toml``)."""
    data = tomllib.loads((root / key / PROFILE_FILE).read_text("utf-8"))
    batchim = data.get("batchim")
    reading = (
        ""
        if batchim is None
        else (RIEUL if data.get("rieul") else CONSONANT)
        if batchim
        else VOWEL
    )
    return Profile(data["key"], data["name"], reading)


# --- Instances ---


def find_chapter(edition: Edition, volume: str, name: str) -> Chapter:
    """A chapter of an edition."""
    for v in edition.volumes:
        for chapter in v.chapters:
            if v.key == volume and chapter.name == name:
                return chapter
    raise ShareError(f"{edition.key}: no chapter {volume}/{name}")


def unit_chapters(
    unit: Unit, editions: Mapping[str, Edition]
) -> tuple[Chapter, ...]:
    """The chapters of a unit's instances."""
    return tuple(
        find_chapter(editions[i.edition], i.volume, i.chapter)
        for i in unit.instances
    )


def unit_context(unit: Unit, profiles: Mapping[str, Profile]) -> Context:
    """What matching the instances of a unit needs."""
    a, b = unit.instances
    pa, pb = profiles[a.edition], profiles[b.edition]
    return Context(
        volumes=(a.volume, b.volume),
        names=(pa.name, pb.name),
        name_readings=(pa.reading, pb.reading),
        link_key=link_key,
    )


def share_unit(
    unit: Unit,
    editions: Mapping[str, Edition],
    profiles: Mapping[str, Profile],
) -> SharedChapter:
    """A unit made from the editions, checked against them."""
    chapters = unit_chapters(unit, editions)
    shared = share_chapters(
        unit, unit_context(unit, profiles), chapters[0], chapters[1]
    )
    for side, chapter in zip(shared.sides, chapters, strict=True):
        profile = profiles[side.instance.edition]
        rebuilt = instantiate(shared.template, side, profile)
        if normal_blocks(rebuilt) != normal_blocks(chapter.blocks):
            raise ShareError(
                f"{unit.name}: the shared text does not give back "
                f"{side.instance.describe()}: "
                + first_difference(rebuilt, chapter.blocks)
            )
    return shared


# --- Filling the template (as typst/lib/share.typ does) ---


@dataclass(frozen=True)
class Filler:
    """Fills a template with an instance's side."""

    side: Side
    profile: Profile

    def id(self, key: str) -> Internal:
        """The instance's label for a key."""
        return dict(self.side.ids)[key]

    def blocks(self, sequence: tuple) -> tuple[Block, ...]:
        """A run of template blocks."""
        return tuple(
            block for item in sequence for block in self.sequence_item(item)
        )

    def sequence_item(self, item: object) -> tuple[Block, ...]:
        """The blocks of one element of a run."""
        if isinstance(item, Part):
            return dict(self.side.parts)[item.name].blocks
        if isinstance(item, WrappedPart):
            box = dict(self.side.parts)[item.name].box
            children = self.blocks(item.children)
            if box is None:
                return children
            return (replace(box, children=children),)  # type: ignore[arg-type]
        return (self.block(item),)

    def block(self, block: object) -> Block:
        """One template block."""
        if isinstance(block, SharedHeading):
            anchor = self.id(block.key).anchor
            return Heading(block.level, anchor, self.inlines(block.children))
        if isinstance(block, Paragraph):
            return Paragraph(self.inlines(block.children))
        if isinstance(block, SharedList):
            items = tuple(
                item
                for entry in block.items
                for item in (
                    dict(self.side.parts)[entry.name].items
                    if isinstance(entry, Part)
                    else (self.blocks(entry),)
                )
            )
            return ListBlock(False, 1, items)
        if isinstance(block, ListBlock):
            return replace(
                block, items=tuple(self.blocks(i) for i in block.items)
            )
        if isinstance(block, Definitions):
            return Definitions(
                tuple(
                    Definition(self.inlines(i.term), self.blocks(i.details))
                    for i in block.items
                )
            )
        if isinstance(block, Details):
            return replace(
                block,
                summary=self.inlines(block.summary),
                children=self.blocks(block.children),
            )
        if isinstance(block, Quote | Epigraph | Exercise | Quiz | Solution):
            return replace(block, children=self.blocks(block.children))
        return block  # type: ignore[return-value]

    def inlines(self, inlines: tuple) -> tuple[Inline, ...]:
        """Template inlines."""
        return tuple(i for inline in inlines for i in self.inline(inline))

    def inline(self, inline: object) -> tuple[Inline, ...]:
        """One template inline."""
        if isinstance(inline, Token):
            return self.token(inline)
        if isinstance(inline, LangName):
            reading = self.profile.reading
            josa = (
                josa_for(inline.josa, reading)
                if reading and inline.josa
                else inline.josa
            )
            return (Text(self.profile.name + josa),)
        if isinstance(inline, IdLink):
            return (Link(self.id(inline.key), self.inlines(inline.children)),)
        if isinstance(inline, IdAnchor):
            kind = Term if inline.term else Anchor
            name = self.id(inline.key).anchor
            return (kind(name, self.inlines(inline.children)),)
        if isinstance(inline, Emph | Strong | Link):
            return (replace(inline, children=self.inlines(inline.children)),)
        return (inline,)  # type: ignore[return-value]

    def token(self, token: Token) -> tuple[Inline, ...]:
        """A token as the instance spells it."""
        josa = (Text(token.josa),) if token.josa else ()
        if self.side.tokens is None:
            return (*token.body, *josa)
        spelling = dict(self.side.tokens)[token.key]
        if not token.josa:
            return spelling.body
        return (*spelling.body, Text(josa_for(token.josa, spelling.reading)))


def instantiate(
    template: tuple, side: Side, profile: Profile
) -> tuple[Block, ...]:
    """An instance's blocks: the template filled with its side."""
    return Filler(side, profile).blocks(template)


def normal_inlines(inlines: tuple[Inline, ...]) -> tuple[Inline, ...]:
    """Inlines with adjacent texts joined (Typst joins them too)."""
    out: list[Inline] = []
    for inline in inlines:
        if isinstance(inline, Emph | Strong | Link | Anchor | Term):
            inline = replace(inline, children=normal_inlines(inline.children))
        elif isinstance(inline, Citation):
            inline = Citation(
                normal_inlines(inline.short), normal_inlines(inline.full)
            )
        if isinstance(inline, Text) and not inline.text:
            continue
        if isinstance(inline, Text) and out and isinstance(out[-1], Text):
            out[-1] = Text(out[-1].text + inline.text)
        else:
            out.append(inline)
    return tuple(out)


def normal_blocks(blocks: tuple[Block, ...]) -> tuple[Block, ...]:
    """Blocks with their texts joined and heading numbers left out (the
    edition numbers its headings)."""
    return tuple(map(normal_block, blocks))


def normal_block(block: Block) -> Block:
    """One block, normalised (see ``normal_blocks``)."""
    if isinstance(block, Heading):
        return Heading(
            block.level, block.anchor, normal_inlines(block.children)
        )
    if isinstance(block, Paragraph):
        return Paragraph(normal_inlines(block.children))
    if isinstance(block, ListBlock):
        return replace(block, items=tuple(map(normal_blocks, block.items)))
    if isinstance(block, Definitions):
        return Definitions(
            tuple(
                Definition(normal_inlines(i.term), normal_blocks(i.details))
                for i in block.items
            )
        )
    if isinstance(block, Details):
        return replace(
            block,
            summary=normal_inlines(block.summary),
            children=normal_blocks(block.children),
        )
    if isinstance(block, Quote | Epigraph | Exercise | Quiz | Solution):
        return replace(block, children=normal_blocks(block.children))
    return block


def first_difference(
    rebuilt: tuple[Block, ...], original: tuple[Block, ...]
) -> str:
    """Where two runs of blocks first differ."""
    a, b = normal_blocks(rebuilt), normal_blocks(original)
    for index, (x, y) in enumerate(zip(a, b, strict=False)):
        if x != y:
            return f"block {index}: {str(x)[:300]} != {str(y)[:300]}"
    return f"{len(a)} blocks != {len(b)}"


# --- Measures ---


@dataclass(frozen=True)
class ShareStatistics:
    """How much of a unit is written once."""

    unit: str
    prose: tuple[int, int]
    shared: int
    parts: int
    filled: tuple[int, int]
    tokens: int
    ids: int

    @property
    def shares(self) -> tuple[float, float]:
        """The share of each instance's prose written once."""
        return (
            self.shared / max(self.prose[0], 1),
            self.shared / max(self.prose[1], 1),
        )

    @property
    def prose_per_part(self) -> float:
        """The shared prose per part."""
        return self.shared / max(self.parts, 1)


def template_parts(sequence: tuple) -> Iterator[Part | WrappedPart]:
    """Every part of a template."""
    for item in sequence:
        if isinstance(item, Part):
            yield item
        elif isinstance(item, WrappedPart):
            yield item
            yield from template_parts(item.children)
        elif isinstance(item, tuple):
            yield from template_parts(item)
        elif isinstance(item, SharedList):
            yield from template_parts(item.items)
        elif isinstance(item, Definitions):
            for definition in item.items:
                yield from template_parts(definition.details)
        elif isinstance(item, ListBlock):
            for entry in item.items:
                yield from template_parts(entry)
        elif isinstance(
            item, Quote | Epigraph | Exercise | Quiz | Solution | Details
        ):
            yield from template_parts(item.children)


def template_prose(sequence: tuple) -> int:
    """The Korean prose a template writes once (text outside tokens)."""
    total = 0
    for item in sequence:
        if isinstance(item, Part):
            continue
        if isinstance(item, tuple):
            total += template_prose(item)
        elif isinstance(item, WrappedPart):
            total += template_prose(item.children)
        elif isinstance(item, SharedList):
            total += template_prose(item.items)
        elif isinstance(item, SharedHeading | Paragraph):
            total += inline_prose(item.children)
        elif isinstance(item, Definitions):
            for definition in item.items:
                total += inline_prose(definition.term)
                total += template_prose(definition.details)
        elif isinstance(item, ListBlock):
            total += sum(template_prose(entry) for entry in item.items)
        elif isinstance(item, Details):
            total += inline_prose(item.summary) + template_prose(item.children)
        elif isinstance(item, Quote | Epigraph | Exercise | Quiz | Solution):
            total += template_prose(item.children)
    return total


def inline_prose(inlines: tuple) -> int:
    """The text of template inlines (not inside tokens)."""
    total = 0
    for inline in inlines:
        if isinstance(inline, Text):
            total += len(inline.text)
        elif isinstance(inline, Emph | Strong | Link | IdLink | IdAnchor):
            total += inline_prose(inline.children)
        elif isinstance(inline, Citation):
            total += len(inline_text(inline.short))
    return total


def share_statistics(
    shared: SharedChapter, chapters: tuple[Chapter, ...]
) -> ShareStatistics:
    """The measures of a unit."""
    parts = tuple(template_parts(shared.template))
    a, b = shared.sides
    return ShareStatistics(
        shared.unit.name,
        (prose_weight(chapters[0].blocks), prose_weight(chapters[1].blocks)),
        template_prose(shared.template),
        len(parts),
        tuple(sum(1 for _, f in side.parts if not f.empty) for side in (a, b)),
        len(b.tokens or ()),
        len(a.ids),
    )


# --- Files ---


def chapter_title(chapter: Chapter) -> str:
    """A chapter's title as plain text."""
    title = chapter.blocks[0]
    if not isinstance(title, Heading):
        raise EmitError(f"{chapter.name}: no title")
    return inline_text(title.children)


def unit_files(
    shared: SharedChapter,
    chapters: tuple[Chapter, ...],
    editions: Mapping[str, Edition],
) -> dict[str, str]:
    """The files of a unit, by path from the Typst root: the shared text
    and each instance's side in place of its chapter file."""
    title = chapter_title(chapters[0])
    sides = {
        f"{side.instance.edition}/{side.instance.volume}/"
        f"{chapter_file(chapter)}": emit_side(
            shared,
            side,
            chapter,
            is_numbered(editions[side.instance.edition]),
            chapter_title(chapter),
        )
        for side, chapter in zip(shared.sides, chapters, strict=True)
    }
    return {shared.unit.path: emit_shared(shared, title), **sides}


def sharing_files(
    shared: tuple[tuple[SharedChapter, tuple[Chapter, ...]], ...],
    editions: Mapping[str, Edition],
) -> dict[str, str]:
    """The files of the units, by path from the Typst root."""
    return {
        path: text
        for unit, chapters in shared
        for path, text in unit_files(unit, chapters, editions).items()
    }


def read_profiles(
    roots: tuple[Path, ...], keys: tuple[str, ...]
) -> dict[str, Profile]:
    """The profiles of editions, from the first root that has them."""
    return {
        key: read_profile(
            next(r for r in roots if (r / key / PROFILE_FILE).is_file()),
            key,
        )
        for key in keys
    }


# --- Report ---

REPORT_HEADER = (
    "unit",
    "instances",
    "shared",
    "written once (A/B)",
    "chars",
    "parts",
    "tokens",
    "ids",
)


def edition_prose(edition: Edition) -> int:
    """The prose of an edition's chapters."""
    return sum(
        prose_weight(chapter.blocks)
        for volume in edition.volumes
        for chapter in volume.chapters
    )


def report_rows(
    measured: tuple[tuple[Unit, ShareStatistics, bool], ...],
) -> tuple[tuple[str, ...], ...]:
    """The rows of the share report, one per unit."""
    return tuple(
        (
            f"{unit.directory}/{unit.name}",
            " ↔ ".join(i.describe() for i in unit.instances),
            "yes" if shared else "no",
            f"{statistics.shares[0]:.0%} / {statistics.shares[1]:.0%}",
            f"{statistics.shared:,}",
            str(statistics.parts),
            str(statistics.tokens),
            str(statistics.ids),
        )
        for unit, statistics, shared in measured
    )


def report_totals(
    measured: tuple[tuple[Unit, ShareStatistics, bool], ...],
    editions: Mapping[str, Edition],
) -> tuple[str, ...]:
    """Lines of totals: for each edition, the prose its shared units write
    once; for the books, the prose no longer written twice."""
    prose = {key: edition_prose(e) for key, e in editions.items()}
    kept = tuple(
        (unit, statistics) for unit, statistics, shared in measured if shared
    )
    per_edition = {
        key: sum(
            statistics.shared
            for unit, statistics in kept
            for instance in unit.instances
            if instance.edition == key
        )
        for key in editions
    }
    saved = sum(statistics.shared for _, statistics in kept)
    total = sum(prose.values())
    return (
        *(
            f"{key}: {per_edition[key]:,} of {prose[key]:,} characters of "
            f"prose in shared text ({per_edition[key] / prose[key]:.1%})"
            for key in editions
        ),
        f"books: {saved:,} of {total:,} characters no longer written twice "
        f"({saved / total:.1%}); "
        f"{len(kept)} units",
    )


def markdown_table(
    header: tuple[str, ...], rows: tuple[tuple[str, ...], ...]
) -> str:
    """A Markdown table."""
    lines = (header, tuple("---" for _ in header), *rows)
    return "\n".join("| " + " | ".join(line) + " |" for line in lines)

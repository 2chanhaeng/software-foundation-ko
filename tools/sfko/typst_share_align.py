"""Aligning two chapters block by block, and the shared chapter made of
them.

The blocks of two chapters are aligned in order (a weighted longest common
subsequence): a pair of blocks *matches* when it is the same text under the
normalisations of ``typst_share_inline``, a heading of the same level, a
block of code or a display with the same text, or a box (exercise, quiz,
details, quotation, list) of the same kind and header whose contents align
in turn, so that a box or a list may be shared with some of its blocks or
items the instances' own.  A match weighs the Korean prose it holds; what
lies between two matches on either side is a *gap*, which becomes a part
of the template, filled by each instance with its own blocks (or with
nothing).

``share_chapters`` then names what the template names: the parts (after
the definitions in their code, else after their section), the headings and
links (after a label both instances use, else after the heading's text),
and the tokens (after their canonical spelling, with a numbered key where
one spelling maps to two), and returns the template and a side per
instance.
"""

import re
from collections.abc import Callable, Iterator
from dataclasses import dataclass, field, replace

from .typst_model import (
    Block,
    Bnf,
    Chapter,
    CodeBlock,
    Definition,
    Definitions,
    Details,
    Display,
    Emph,
    Epigraph,
    Exercise,
    Heading,
    Inline,
    Internal,
    Link,
    ListBlock,
    Output,
    Paragraph,
    Quiz,
    Quote,
    Solution,
    Strong,
    Target,
    Text,
    block_inlines,
    child_blocks,
    walk_inlines,
)
from .typst_share_inline import (
    Context,
    NoMatch,
    Occurrence,
    choose_reading,
    match_inlines,
    template_text,
)
from .typst_share_model import (
    Fill,
    IdAnchor,
    IdLink,
    Instance,
    Part,
    SharedChapter,
    SharedHeading,
    SharedList,
    Side,
    Spelling,
    Token,
    Unit,
    WrappedPart,
)

# What a shared block of code or display weighs (it holds no prose, but
# sharing it saves a part).
CODE_WEIGHT = 1
# A match that holds less prose than this, between two gaps, is not worth
# the two switches it makes (headings excepted).
MIN_ISLAND = 24
# Definitions in code that name a part.
DEFINITION_RES = (
    re.compile(
        r"^\s*(?:#\[[^\]]*\]\s*)?(?:(?:Local|Global|Program|Polymorphic)\s+)*"
        r"(?:Theorem|Lemma|Definition|Fixpoint|Inductive|Example|Corollary|"
        r"Fact|Remark|Record|Structure|Class|Instance|Axiom|Conjecture|"
        r"Proposition|CoFixpoint|CoInductive|Function|Variant|Ltac|"
        r"Hypothesis|Variable|Parameter)\s+([A-Za-z_][\w']*)",
        re.MULTILINE,
    ),
    re.compile(
        r"^\s*(?:@\[[^\]]*\]\s*)?(?:(?:private|protected|noncomputable|"
        r"partial|unsafe|scoped)\s+)*"
        r"(?:theorem|lemma|def|abbrev|inductive|structure|class|instance|"
        r"axiom|opaque)\s+([^\s:({\[⦃]+)",
        re.MULTILINE,
    ),
)
# A box set around shared blocks on one side only must hold this much
# shared prose.
MIN_WRAP = 40
# The boxes that may stand around shared blocks on one side only.
WRAPPING_BOXES = (Exercise, Quiz, Solution, Details, Quote, Epigraph)
SUBKEY = "{key} ({number})"
WRAPPED_EXERCISE = "연습문제 {name}"
PART_NUMBER = "{name} {number}"

# --- Matching ---


@dataclass(frozen=True)
class PendingHeading:
    """A shared heading before its key is chosen."""

    level: int
    children: tuple
    anchors: tuple[str, str]


@dataclass(frozen=True)
class Gap:
    """What lies between two matches: each instance's blocks (or, inside a
    list, its items)."""

    fills: tuple[Fill, Fill]


@dataclass(frozen=True)
class PendingWrap:
    """Blocks shared but for a box that one instance sets them in: the box
    (its children left out) and on which side it is, and the template of
    the blocks."""

    box: Block
    side: int
    children: tuple


@dataclass(frozen=True)
class Match:
    """A matched pair: its template and the prose it holds."""

    template: object
    weight: int
    ids: tuple[tuple[str, Target, Target], ...] = ()


def prose_weight(blocks: tuple[Block, ...]) -> int:
    """The Korean prose (characters of text) in blocks."""
    return sum(
        len(inline.text)
        for block in blocks
        for inline in walk_inlines(block_inlines(block))
        if isinstance(inline, Text)
    ) + sum(prose_weight(child_blocks(block)) for block in blocks)


def is_loose(block: ListBlock) -> bool:
    """Whether a list's items are separated by blank lines (as the emitter
    writes it)."""
    return any(len(item) > 1 for item in block.items)


@dataclass
class Matcher:
    """Matches the blocks of two chapters (memoised by block identity)."""

    ctx: Context
    memo: dict[tuple[int, int], Match | None] = field(default_factory=dict)

    def match(self, a: Block, b: Block) -> Match | None:
        """The match of two blocks, or ``None``."""
        key = (id(a), id(b))
        if key not in self.memo:
            try:
                self.memo[key] = self.match_blocks(a, b)
            except NoMatch:
                self.memo[key] = None
        return self.memo[key]

    def match_blocks(self, a: Block, b: Block) -> Match | None:
        """The match of two blocks (``NoMatch`` or ``None`` if none)."""
        if type(a) is not type(b):
            return None
        if isinstance(a, Paragraph):
            m = match_inlines(self.ctx, a.children, b.children)
            return Match(Paragraph(m.inlines), prose_weight((a,)), m.ids)
        if isinstance(a, Heading):
            assert isinstance(b, Heading)
            if a.level != b.level:
                return None
            m = match_inlines(self.ctx, a.children, b.children)
            heading = PendingHeading(a.level, m.inlines, (a.anchor, b.anchor))
            return Match(heading, max(1, prose_weight((a,))), m.ids)
        if isinstance(a, CodeBlock | Output | Display | Bnf):
            same = a == b and not (isinstance(a, CodeBlock) and a.spans)
            return Match(a, CODE_WEIGHT) if same else None
        if isinstance(a, ListBlock):
            assert isinstance(b, ListBlock)
            return self.match_lists(a, b)
        if isinstance(a, Definitions):
            assert isinstance(b, Definitions)
            return self.match_definitions(a, b)
        if isinstance(a, Exercise):
            assert isinstance(b, Exercise)
            same = replace(a, children=()) == replace(b, children=())
            return self.match_box(a, b) if same else None
        if isinstance(a, Details):
            assert isinstance(b, Details)
            summary = match_inlines(self.ctx, a.summary, b.summary)
            inner = self.match_box(a, b)
            if inner is None:
                return None
            return Match(
                replace(inner.template, summary=summary.inlines),
                inner.weight + prose_weight((Paragraph(a.summary),)),
                inner.ids + summary.ids,
            )
        if isinstance(a, Quote | Epigraph | Quiz | Solution):
            return self.match_box(a, b)
        return None

    def match_box(self, a: Block, b: Block) -> Match | None:
        """A box whose children align (some of them at least)."""
        weight, sequence, ids = self.align(child_blocks(a), child_blocks(b))
        if weight <= CODE_WEIGHT:
            return None
        return Match(replace(a, children=sequence), weight, ids)

    def match_lists(self, a: ListBlock, b: ListBlock) -> Match | None:
        """Two lists: numbered ones item by item, all of them; bulleted ones
        with some items shared."""
        if a.ordered or b.ordered:
            if (a.ordered, a.start, len(a.items)) != (
                b.ordered,
                b.start,
                len(b.items),
            ):
                return None
            items = tuple(
                self.align(x, y) for x, y in zip(a.items, b.items, strict=True)
            )
            if any(
                any(isinstance(t, Gap) for t in seq) for _, seq, _ in items
            ):
                return None
            return Match(
                replace(a, items=tuple(seq for _, seq, _ in items)),
                sum(w for w, _, _ in items),
                tuple(i for _, _, ids in items for i in ids),
            )
        if is_loose(a) != is_loose(b):
            return None
        weight, sequence, ids = self.align_sequence(
            a.items,
            b.items,
            self.match_items,
            lambda xs, ys: Gap(
                (
                    Fill(items=xs, in_list=True, loose=is_loose(a)),
                    Fill(items=ys, in_list=True, loose=is_loose(b)),
                )
            ),
        )
        if weight <= CODE_WEIGHT:
            return None
        return Match(SharedList(is_loose(a), sequence), weight, ids)

    def match_items(
        self, x: tuple[Block, ...], y: tuple[Block, ...]
    ) -> Match | None:
        """Two items of bulleted lists."""
        weight, sequence, ids = self.align(x, y)
        if (
            weight <= CODE_WEIGHT
            or not sequence
            or isinstance(sequence[0], Gap)
        ):
            return None
        return Match(sequence, weight, ids)

    def match_definitions(
        self, a: Definitions, b: Definitions
    ) -> Match | None:
        """Two definition lists, term by term."""
        if len(a.items) != len(b.items):
            return None
        items = []
        weight = 0
        ids: list = []
        for x, y in zip(a.items, b.items, strict=True):
            term = match_inlines(self.ctx, x.term, y.term)
            w, details, more = self.align(x.details, y.details)
            if any(isinstance(d, Gap) for d in details):
                return None
            items.append(Definition(term.inlines, details))
            weight += w + len(template_text(term.inlines))
            ids.extend(term.ids + more)
        return Match(Definitions(tuple(items)), weight, tuple(ids))

    def align(
        self, xs: tuple[Block, ...], ys: tuple[Block, ...]
    ) -> tuple[int, tuple, tuple]:
        """Two runs of blocks aligned: the weight shared, the template
        (matches, wrapped matches and gaps) and the labels named."""
        weight, sequence, ids = self.align_sequence(
            xs,
            ys,
            self.match,
            lambda a, b: Gap((Fill(blocks=a), Fill(blocks=b))),
        )
        refined = tuple(
            piece
            for item in sequence
            for piece in (
                self.refine(item.fills[0].blocks, item.fills[1].blocks)
                if isinstance(item, Gap)
                else ((item, 0, ()),)
            )
        )
        return (
            weight + sum(w for _, w, _ in refined),
            tuple(item for item, _, _ in refined),
            ids + tuple(i for _, _, more in refined for i in more),
        )

    def refine(
        self, xs: tuple[Block, ...], ys: tuple[Block, ...]
    ) -> tuple[tuple[object, int, tuple], ...]:
        """A gap, with the boxes on one side whose blocks are shared with
        a run of blocks on the other made wrapped matches: (item, weight,
        labels) for each piece."""
        found = self.find_wrap(xs, ys)
        if found is None:
            gap = Gap((Fill(blocks=xs), Fill(blocks=ys)))
            return ((gap, 0, ()),) if xs or ys else ()
        (a0, a1), (b0, b1), wrap, weight, ids = found
        return (
            *self.refine(xs[:a0], ys[:b0]),
            (wrap, weight, ids),
            *self.refine(xs[a1:], ys[b1:]),
        )

    def find_wrap(
        self, xs: tuple[Block, ...], ys: tuple[Block, ...]
    ) -> tuple | None:
        """The first box of a gap (on the second side, then the first)
        whose children share at least ``MIN_WRAP`` of prose with a run of
        blocks of the other side: the spans of both sides, the wrapped
        match, its weight and labels."""
        for side, (boxes, run) in enumerate(((ys, xs), (xs, ys))):
            for index, box in enumerate(boxes):
                if not isinstance(box, WRAPPING_BOXES):
                    continue
                children = child_blocks(box)
                pairs = (
                    best_pairs(run, children, self.match)
                    if side == 0
                    else best_pairs(children, run, self.match)
                )
                if not pairs:
                    continue
                at = 0 if side == 0 else 1
                first, last = pairs[0][at], pairs[-1][at] + 1
                inner = (
                    self.align(run[first:last], children)
                    if side == 0
                    else self.align(children, run[first:last])
                )
                weight, sequence, ids = inner
                if weight < MIN_WRAP:
                    continue
                wrap = PendingWrap(
                    replace(box, children=()), 1 - side, sequence
                )
                spans = ((first, last), (index, index + 1))
                if side == 1:
                    spans = spans[::-1]
                return (*spans, wrap, weight, ids)
        return None

    def align_sequence(
        self,
        xs: tuple,
        ys: tuple,
        match: Callable[[object, object], Match | None],
        gap: Callable[[tuple, tuple], Gap],
    ) -> tuple[int, tuple, tuple]:
        """Two sequences aligned by weighted longest common subsequence."""
        pairs = prune(best_pairs(xs, ys, match), xs, ys, match)
        sequence: list = []
        ids: list = []
        weight = 0
        previous = (0, 0)
        for i, j in (*pairs, (len(xs), len(ys))):
            if i > previous[0] or j > previous[1]:
                sequence.append(gap(xs[previous[0] : i], ys[previous[1] : j]))
            if i < len(xs):
                m = match(xs[i], ys[j])
                assert m is not None
                sequence.append(m.template)
                ids.extend(m.ids)
                weight += m.weight
            previous = (i + 1, j + 1)
        return weight, tuple(sequence), tuple(ids)


def best_pairs(
    xs: tuple, ys: tuple, match: Callable[[object, object], Match | None]
) -> tuple[tuple[int, int], ...]:
    """The pairs of a heaviest order-preserving matching."""
    n, m = len(xs), len(ys)
    weights = {
        (i, j): w.weight
        for i in range(n)
        for j in range(m)
        if (w := match(xs[i], ys[j])) is not None
    }
    best = [[0] * (m + 1) for _ in range(n + 1)]
    for i in range(n - 1, -1, -1):
        for j in range(m - 1, -1, -1):
            here = weights.get((i, j))
            diagonal = here + best[i + 1][j + 1] if here is not None else -1
            best[i][j] = max(best[i + 1][j], best[i][j + 1], diagonal)
    pairs: list[tuple[int, int]] = []
    i = j = 0
    while i < n and j < m:
        here = weights.get((i, j))
        if here is not None and best[i][j] == here + best[i + 1][j + 1]:
            pairs.append((i, j))
            i, j = i + 1, j + 1
        elif best[i + 1][j] >= best[i][j + 1]:
            i += 1
        else:
            j += 1
    return tuple(pairs)


def prune(
    pairs: tuple[tuple[int, int], ...],
    xs: tuple,
    ys: tuple,
    match: Callable[[object, object], Match | None],
) -> tuple[tuple[int, int], ...]:
    """The pairs without the islands too light to be worth their switches:
    a run of consecutive matches, between gaps on both ends, that holds
    less than ``MIN_ISLAND`` of prose and no heading."""
    runs: list[list[tuple[int, int]]] = []
    for pair in pairs:
        if runs and pair == (runs[-1][-1][0] + 1, runs[-1][-1][1] + 1):
            runs[-1].append(pair)
        else:
            runs.append([pair])
    kept: list[tuple[int, int]] = []
    for number, run in enumerate(runs):
        matches = tuple(match(xs[i], ys[j]) for i, j in run)
        light = sum(m.weight for m in matches if m) < MIN_ISLAND
        heading = any(
            m and isinstance(m.template, PendingHeading) for m in matches
        )
        first, last = run[0], run[-1]
        opened = number > 0 or first != (0, 0)
        closed = number < len(runs) - 1 or last != (len(xs) - 1, len(ys) - 1)
        if light and not heading and opened and closed:
            continue
        kept.extend(run)
    return tuple(kept)


# --- Naming ---


def walk_occurrences(sequence: tuple) -> Iterator[Occurrence]:
    """The token occurrences of a pending template, in document order."""
    for item in sequence:
        if isinstance(item, Gap):
            continue
        if isinstance(item, tuple):
            yield from walk_occurrences(item)
            continue
        yield from (
            inline
            for inline in walk_template_inlines(block_template_inlines(item))
            if isinstance(inline, Occurrence)
        )
        yield from walk_occurrences(template_children(item))


def block_template_inlines(block: object) -> tuple:
    """The inlines a template block holds itself."""
    if isinstance(block, Paragraph | PendingHeading):
        return block.children
    if isinstance(block, Details):
        return block.summary
    if isinstance(block, Definitions):
        return tuple(i for item in block.items for i in item.term)
    return ()


def template_children(block: object) -> tuple:
    """The sequences inside a template block, flattened in order."""
    if isinstance(block, ListBlock):
        return tuple(block.items)
    if isinstance(block, SharedList):
        return tuple(block.items)
    if isinstance(block, Definitions):
        return tuple(item.details for item in block.items)
    if isinstance(
        block, Quote | Epigraph | Exercise | Quiz | Solution | Details
    ):
        return block.children
    if isinstance(block, PendingWrap):
        return block.children
    return ()


def walk_template_inlines(inlines: tuple) -> Iterator[object]:
    """Every template inline at or below the given ones."""
    for inline in inlines:
        yield inline
        if isinstance(inline, Emph | Strong | Link | IdLink | IdAnchor):
            yield from walk_template_inlines(inline.children)


@dataclass(frozen=True)
class TokenKey:
    """A key of a token: the other instance's spelling, the readings that
    fit every particle after it, and whether a particle follows it."""

    key: str
    other: tuple[Inline, ...]
    readings: frozenset[str]
    josa: bool


def resolve_tokens(
    occurrences: tuple[Occurrence, ...],
) -> tuple[dict[Occurrence, str], tuple[TokenKey, ...]]:
    """Keys for the token occurrences: the canonical spelling, and a
    numbered key (``X (2)``) for a second spelling of the same text or for
    particles that no single reading fits."""
    keys: list[TokenKey] = []
    chosen: dict[Occurrence, str] = {}
    for occurrence in occurrences:
        base = occurrence.base_key
        candidates = tuple(
            (index, k)
            for index, k in enumerate(keys)
            if (k.key == base or k.key.startswith(base + " ("))
            and k.other == occurrence.other
            and k.readings & occurrence.readings
        )
        if candidates:
            index, k = candidates[0]
            keys[index] = replace(
                k,
                readings=k.readings & occurrence.readings,
                josa=k.josa or bool(occurrence.josa),
            )
            chosen[occurrence] = k.key
            continue
        siblings = sum(
            1 for k in keys if k.key == base or k.key.startswith(base + " (")
        )
        key = (
            base
            if not siblings
            else SUBKEY.format(key=base, number=siblings + 1)
        )
        keys.append(
            TokenKey(
                key,
                occurrence.other,
                occurrence.readings,
                bool(occurrence.josa),
            )
        )
        chosen[occurrence] = key
    return chosen, tuple(keys)


def definitions_in(fill: Fill) -> Iterator[str]:
    """The names defined in the code of a fill."""
    blocks = fill.blocks + tuple(b for item in fill.items for b in item)
    for block in blocks:
        for code in code_blocks(block):
            for pattern in DEFINITION_RES:
                yield from pattern.findall(code.text)


def code_blocks(block: Block) -> Iterator[CodeBlock]:
    """The blocks of code at or below a block."""
    if isinstance(block, CodeBlock):
        yield block
    for child in child_blocks(block):
        yield from code_blocks(child)


@dataclass
class Finisher:
    """Turns a pending template into the shared text, naming its parts,
    headings and tokens (in one pass, in document order)."""

    tokens: dict[Occurrence, str]
    chapter: str
    section: str = ""
    used: set[str] = field(default_factory=set)
    counters: dict[str, int] = field(default_factory=dict)
    parts: list[tuple[str, Fill, Fill]] = field(default_factory=list)
    ids: list[tuple[str, Target, Target]] = field(default_factory=list)
    volumes: tuple[str, str] = ("", "")

    def sequence(self, sequence: tuple) -> tuple:
        """A run of template blocks (or list items)."""
        return tuple(self.item(item) for item in sequence)

    def item(self, item: object) -> object:
        """One element of a run."""
        if isinstance(item, Gap):
            return Part(self.part(item))
        if isinstance(item, tuple):
            return self.sequence(item)
        return self.block(item)

    def part(self, gap: Gap) -> str:
        """The name of a part, recorded with its fills."""
        names = tuple(
            name for fill in gap.fills for name in definitions_in(fill)
        )
        fresh = tuple(n for n in names if n not in self.used)
        if fresh:
            name = fresh[0]
        elif names:
            name = self.numbered(names[0], start=2)
        else:
            name = self.numbered(self.section or self.chapter, start=1)
        self.used.add(name)
        self.parts.append((name, *gap.fills))
        return name

    def numbered(self, base: str, start: int) -> str:
        """The first ``base N`` (N from ``start``) not used yet."""
        number = max(self.counters.get(base, start - 1) + 1, start)
        while PART_NUMBER.format(name=base, number=number) in self.used:
            number += 1
        self.counters[base] = number
        return PART_NUMBER.format(name=base, number=number)

    def block(self, block: object) -> object:
        """One template block."""
        if isinstance(block, PendingHeading):
            return self.heading(block)
        if isinstance(block, PendingWrap):
            return self.wrap(block)
        if isinstance(block, Paragraph):
            return Paragraph(self.inlines(block.children))
        if isinstance(block, ListBlock):
            return replace(
                block, items=tuple(self.sequence(i) for i in block.items)
            )
        if isinstance(block, SharedList):
            return replace(block, items=self.sequence(block.items))
        if isinstance(block, Definitions):
            return Definitions(
                tuple(
                    Definition(self.inlines(i.term), self.sequence(i.details))
                    for i in block.items
                )
            )
        if isinstance(block, Details):
            return replace(
                block,
                summary=self.inlines(block.summary),
                children=self.sequence(block.children),
            )
        if isinstance(block, Quote | Epigraph | Exercise | Quiz | Solution):
            return replace(block, children=self.sequence(block.children))
        return block

    def wrap(self, wrap: PendingWrap) -> WrappedPart:
        """A wrapped part: named after its exercise, else its section."""
        box = wrap.box
        if isinstance(box, Exercise) and box.name:
            base = WRAPPED_EXERCISE.format(name=box.name)
            name = base if base not in self.used else self.numbered(base, 2)
        else:
            name = self.numbered(self.section or self.chapter, start=1)
        self.used.add(name)
        fills = [Fill(wrapped=True), Fill(wrapped=True)]
        fills[wrap.side] = Fill(wrapped=True, box=box)
        self.parts.append((name, fills[0], fills[1]))
        return WrappedPart(name, self.sequence(wrap.children))

    def heading(self, heading: PendingHeading) -> SharedHeading:
        """A shared heading, keyed after the label both instances use, else
        after its text."""
        a, b = heading.anchors
        children = self.inlines(heading.children)
        base = a if a == b else template_text(heading.children).strip()
        key = base if base not in self.used else self.numbered(base, start=2)
        self.used.add(key)
        self.ids.append(
            (key, Internal(self.volumes[0], a), Internal(self.volumes[1], b))
        )
        self.section = key
        return SharedHeading(heading.level, key, children)

    def inlines(self, inlines: tuple) -> tuple:
        """Template inlines with their tokens keyed."""
        return tuple(self.inline(inline) for inline in inlines)

    def inline(self, inline: object) -> object:
        """One template inline."""
        if isinstance(inline, Occurrence):
            return Token(self.tokens[inline], inline.body, inline.josa)
        if isinstance(inline, Emph | Strong | Link | IdLink | IdAnchor):
            return replace(inline, children=self.inlines(inline.children))
        return inline


def collect_ids(
    triples: tuple[tuple[str, Target, Target], ...],
) -> tuple[tuple[tuple[str, Internal], ...], tuple[tuple[str, Internal], ...]]:
    """Each instance's labels by key, in order of first use; a key that
    would stand for two labels is an error."""
    seen: dict[str, tuple[Target, Target]] = {}
    for key, a, b in triples:
        if seen.setdefault(key, (a, b)) != (a, b):
            raise NoMatch(f"the key {key!r} names two labels")
    return tuple(
        tuple((key, pair[side]) for key, pair in seen.items())  # type: ignore[misc]
        for side in (0, 1)
    )


def link_key(a: Target, b: Target) -> str | None:
    """The key of a link inside the books: the anchor both use."""
    if isinstance(a, Internal) and isinstance(b, Internal):
        return a.anchor if a.anchor == b.anchor else None
    return None


def share_chapters(
    unit: Unit, ctx: Context, a: Chapter, b: Chapter
) -> SharedChapter:
    """The shared chapter of two instances of a unit."""
    matcher = Matcher(ctx)
    _, pending, link_ids = matcher.align(a.blocks, b.blocks)
    occurrences = tuple(walk_occurrences(pending))
    chosen, keys = resolve_tokens(occurrences)
    finisher = Finisher(chosen, chapter=a.anchor, volumes=ctx.volumes)
    template = finisher.sequence(pending)
    ids_a, ids_b = collect_ids(tuple(finisher.ids) + link_ids)
    instance_a, instance_b = unit.instances
    spellings = tuple(
        (
            k.key,
            Spelling(k.other, choose_reading(k.readings) if k.josa else ""),
        )
        for k in keys
    )
    sides = (
        Side(
            instance_a,
            ids_a,
            None,
            tuple((name, fa) for name, fa, _ in finisher.parts),
        ),
        Side(
            instance_b,
            ids_b,
            spellings,
            tuple((name, fb) for name, _, fb in finisher.parts),
        ),
    )
    return SharedChapter(unit, template, sides)


def instance_of(edition_key: str, chapter: Chapter) -> Instance:
    """The instance a chapter is."""
    return Instance(edition_key, chapter.volume, chapter.name)

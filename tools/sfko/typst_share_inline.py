"""Shared running text: the normalisations under which two paragraphs are
the same text, and the template that writes them once.

A paragraph (any inline content) is cut into *segments*: text, a run of
inline code (code spans and the punctuation between them, so that
`` `|--` `t` ∈ `T` `` and `` `∅ ⊢ t ⦂ τ` `` are one run each), the name of
the edition's language, the Korean particle (조사) right after a run or the
name, and wrappers (emphasis, links, anchors) holding segments.  Two
paragraphs are the same text when their *skeletons* agree: the segments
with every run made a slot, the language name a slot, and each particle
reduced to its family (은/는 are one family).  Everything else (text,
punctuation, spaces, emphasis, the URL of an external link) must be equal.

The template of two such paragraphs is the first one's content with a
``Token`` where the runs differ (the first spelling kept, the second
recorded), a ``LangName`` for the language name, and ``IdLink``/``IdAnchor``
for links and anchors inside the books, whose labels differ by edition.
A particle after a token or the name is kept as written by the first
instance and chosen for the others by how they read the token: these
normalisations are exact, which ``instantiate`` (in ``typst_share``)
checks by rebuilding every instance's model from the template.
"""

from collections.abc import Callable, Iterator
from dataclasses import dataclass, replace

from .typst_model import (
    Anchor,
    Citation,
    Code,
    Emph,
    External,
    Inline,
    Internal,
    Link,
    SoftBreak,
    Strong,
    Target,
    Term,
    Text,
    inline_text,
)
from .typst_share_model import (
    CONSONANT,
    READINGS,
    RIEUL,
    VOWEL,
    IdAnchor,
    IdLink,
    LangName,
    TemplateInline,
    token_key,
)

# --- Particles (조사) ---
#
# Families of particles whose form depends on the sound that ends the word
# before them: (after a final consonant, after a vowel).  In the 으로
# families a final ㄹ counts as a vowel.  The copula's forms (이다/다, …)
# are families too: after a vowel its 이 may be kept or dropped, which a
# reading cannot tell, so a token after which an edition writes both is
# keyed twice (see ``typst_share_align.resolve_tokens``).
# typst/lib/profile.typ holds the same table (JOSA-FAMILIES); a test checks
# that they agree.

JOSA_FAMILIES = (
    ("은", "는"),
    ("이", "가"),
    ("을", "를"),
    ("과", "와"),
    ("으로", "로"),
    ("으로서", "로서"),
    ("으로써", "로써"),
    ("이나", "나"),
    ("이랑", "랑"),
    ("이에요", "예요"),
    ("아", "야"),
    ("이다", "다"),
    ("이고", "고"),
    ("이며", "며"),
    ("이면", "면"),
    ("이므로", "므로"),
    ("이지만", "지만"),
    ("이거나", "거나"),
    ("이라", "라"),
    ("이라고", "라고"),
    ("이라는", "라는"),
    ("이든", "든"),
)
# The families in which a final ㄹ counts as a vowel.
RIEUL_AS_VOWEL = "으로"
# Forms, longest first, for matching the start of a text.
JOSA_FORMS = tuple(
    sorted(
        {form for family in JOSA_FAMILIES for form in family},
        key=lambda form: (-len(form), form),
    )
)
# What may follow a particle in the same word (another particle).
JOSA_CONTINUATIONS = ("의", "는", "도", "만", "부터", "까지", "서", "써")
HANGUL_FIRST = "\uac00"
HANGUL_LAST = "\ud7a3"
LANGUAGE_NAME_EDGE = frozenset(
    "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789_"
)


def family_of(form: str) -> tuple[str, str]:
    """The family of a particle's form."""
    return next(f for f in JOSA_FAMILIES if form in f)


def josa_for(written: str, reading: str) -> str:
    """The form of the particle written ``written`` after a word read
    ``reading`` (as ``typst/lib/profile.typ`` chooses it)."""
    consonant, vowel = family_of(written)
    if reading == CONSONANT:
        return consonant
    if reading == RIEUL:
        return vowel if consonant.startswith(RIEUL_AS_VOWEL) else consonant
    return vowel


def readings_of(form: str, written: str) -> frozenset[str]:
    """The readings of a token after which the particle written
    ``written`` becomes ``form``."""
    return frozenset(r for r in READINGS if josa_for(written, r) == form)


def choose_reading(readings: frozenset[str]) -> str:
    """One reading out of those that fit (a consonant first)."""
    return next(r for r in (CONSONANT, VOWEL, RIEUL) if r in readings)


def is_hangul(char: str) -> bool:
    """Whether a character is a Hangul syllable."""
    return HANGUL_FIRST <= char <= HANGUL_LAST


def leading_josa(text: str) -> str:
    """The particle at the start of a text (``""`` if none): a form of a
    family followed by the end of the word, or by another particle."""
    for form in JOSA_FORMS:
        if not text.startswith(form):
            continue
        rest = text[len(form) :]
        if not rest or not is_hangul(rest[0]):
            return form
        if rest.startswith(JOSA_CONTINUATIONS):
            return form
    return ""


# --- Segments ---


@dataclass(frozen=True)
class Segment:
    """A piece of running text: ``kind`` is ``text`` (``text``), ``soft``
    (a line break), ``run`` (``inlines``: inline code and the punctuation
    between), ``lang`` (the language name), ``josa`` (``text``: a
    particle after a run or the name), ``wrap`` (``inline`` with its
    content as ``children``) or ``cite`` (``inline``)."""

    kind: str
    text: str = ""
    inlines: tuple[Inline, ...] = ()
    inline: Inline | None = None
    children: tuple["Segment", ...] = ()


def is_code_like(inline: Inline) -> bool:
    """Inline code, or a link on inline code only."""
    return isinstance(inline, Code) or (
        isinstance(inline, Link)
        and bool(inline.children)
        and all(isinstance(child, Code) for child in inline.children)
    )


def is_separator(text: str) -> bool:
    """Text that may stand between the code spans of a run: no letters,
    digits or Hangul."""
    return all(not c.isalnum() and not is_hangul(c) for c in text)


def merge_texts(inlines: tuple[Inline, ...]) -> tuple[Inline, ...]:
    """Inlines with adjacent texts joined and empty texts dropped."""
    merged: list[Inline] = []
    for inline in inlines:
        if isinstance(inline, Text) and not inline.text:
            continue
        if (
            isinstance(inline, Text)
            and merged
            and isinstance(merged[-1], Text)
        ):
            merged[-1] = Text(merged[-1].text + inline.text)
        else:
            merged.append(inline)
    return tuple(merged)


def run_end(inlines: tuple[Inline, ...], start: int) -> int:
    """The end of the run of code that starts at ``start``."""
    end = start + 1
    index = start + 1
    while index < len(inlines):
        inline = inlines[index]
        if is_code_like(inline):
            end = index + 1
        elif not (isinstance(inline, Text) and is_separator(inline.text)):
            break
        index += 1
    return end


def split_language(text: str, name: str) -> Iterator[Segment]:
    """Text with the language's name (a whole word) as segments of their
    own."""
    position = 0
    start = text.find(name) if name else -1
    while start >= 0:
        end = start + len(name)
        whole = (start == 0 or text[start - 1] not in LANGUAGE_NAME_EDGE) and (
            end == len(text) or text[end] not in LANGUAGE_NAME_EDGE
        )
        if whole:
            if start > position:
                yield Segment("text", text=text[position:start])
            yield Segment("lang")
            position = end
        start = text.find(name, end)
    if position < len(text):
        yield Segment("text", text=text[position:])


def with_particles(segments: tuple[Segment, ...]) -> tuple[Segment, ...]:
    """Segments with the particle after each run or name split off the
    text that follows it."""
    out: list[Segment] = []
    for segment in segments:
        if (
            segment.kind == "text"
            and out
            and out[-1].kind in ("run", "lang")
            and (josa := leading_josa(segment.text))
        ):
            out.append(Segment("josa", text=josa))
            rest = segment.text[len(josa) :]
            if rest:
                out.append(Segment("text", text=rest))
        else:
            out.append(segment)
    return tuple(out)


def segments(inlines: tuple[Inline, ...], name: str) -> tuple[Segment, ...]:
    """Running text as segments (``name``: the language's name)."""
    merged = merge_texts(inlines)
    out: list[Segment] = []
    index = 0
    while index < len(merged):
        inline = merged[index]
        if is_code_like(inline):
            end = run_end(merged, index)
            out.append(Segment("run", inlines=merged[index:end]))
            index = end
            continue
        if isinstance(inline, Text):
            out.extend(split_language(inline.text, name))
        elif isinstance(inline, SoftBreak):
            out.append(Segment("soft"))
        elif isinstance(inline, Emph | Strong | Link | Anchor | Term):
            children = segments(inline.children, name)
            out.append(Segment("wrap", inline=inline, children=children))
        elif isinstance(inline, Citation):
            out.append(Segment("cite", inline=inline))
        else:
            raise TypeError(f"not an inline: {inline!r}")
        index += 1
    return with_particles(tuple(out))


def wrap_shape(inline: Inline, volume: str) -> tuple:
    """What two wrappers must share: their kind and, for a link, the kind
    of target (a URL must be the same; a link inside the books must lead
    within its volume in both, or out of it in both)."""
    if isinstance(inline, Link):
        target = inline.target
        if isinstance(target, External):
            return ("link", target.url)
        return ("link", target.volume != volume)
    return (type(inline).__name__,)


def skeleton(segs: tuple[Segment, ...], volume: str) -> tuple:
    """The segments with runs, names and particles made slots."""
    return tuple(segment_skeleton(s, volume) for s in segs)


def segment_skeleton(segment: Segment, volume: str) -> tuple:
    """One segment's skeleton."""
    if segment.kind == "josa":
        return ("josa", JOSA_FAMILIES.index(family_of(segment.text)))
    if segment.kind in ("run", "lang", "soft"):
        return (segment.kind,)
    if segment.kind == "text":
        return ("text", segment.text)
    if segment.kind == "cite":
        return ("cite", segment.inline)
    assert segment.inline is not None
    return (
        "wrap",
        wrap_shape(segment.inline, volume),
        skeleton(segment.children, volume),
    )


# --- Templates ---


@dataclass(frozen=True)
class Occurrence:
    """A place where the instances spell inline code differently: the
    canonical spelling and particle, and the other instance's."""

    body: tuple[Inline, ...]
    josa: str
    other: tuple[Inline, ...]
    other_josa: str

    @property
    def base_key(self) -> str:
        """The key a side knows the token by: the canonical spelling as
        plain text."""
        return token_key(self.body)

    @property
    def readings(self) -> frozenset[str]:
        """The readings of the other spelling that fit the particles."""
        if not self.josa:
            return frozenset(READINGS)
        return readings_of(self.other_josa, self.josa)


@dataclass(frozen=True)
class Context:
    """What making a template needs: the volumes of the two instances, the
    names of their languages and how they are read (``""``: the particle
    stands as written), and how links and anchors inside the books are
    keyed (``None``: they cannot be)."""

    volumes: tuple[str, str]
    names: tuple[str, str]
    name_readings: tuple[str, str]
    link_key: Callable[[Target, Target], str | None]


@dataclass(frozen=True)
class InlineMatch:
    """The template of two runs of text: template inlines (where
    ``Occurrence`` stands for a token still to be keyed), and the labels
    it names by key."""

    inlines: tuple
    ids: tuple[tuple[str, Target, Target], ...]


class NoMatch(ValueError):
    """Two texts are not the same text under the normalisations."""


def match_inlines(
    ctx: Context, a: tuple[Inline, ...], b: tuple[Inline, ...]
) -> InlineMatch:
    """The template of two runs of text, or ``NoMatch``."""
    sa = segments(a, ctx.names[0])
    sb = segments(b, ctx.names[1])
    if skeleton(sa, ctx.volumes[0]) != skeleton(sb, ctx.volumes[1]):
        raise NoMatch("the texts differ")
    return match_segments(ctx, sa, sb)


def same_skeleton(
    ctx: Context, a: tuple[Inline, ...], b: tuple[Inline, ...]
) -> bool:
    """Whether two runs of text have the same skeleton."""
    return skeleton(segments(a, ctx.names[0]), ctx.volumes[0]) == skeleton(
        segments(b, ctx.names[1]), ctx.volumes[1]
    )


def match_segments(
    ctx: Context, sa: tuple[Segment, ...], sb: tuple[Segment, ...]
) -> InlineMatch:
    """The template of two lists of segments with the same skeleton."""
    out: list = []
    ids: list[tuple[str, Target, Target]] = []
    index = 0
    while index < len(sa):
        x, y = sa[index], sb[index]
        following = index + 1 < len(sa) and sa[index + 1].kind == "josa"
        josa = (
            (sa[index + 1].text, sb[index + 1].text) if following else ("", "")
        )
        index += 2 if following else 1
        if x.kind == "run":
            literal = same_run(ctx, x.inlines, y.inlines)
            if literal is not None and josa[0] == josa[1]:
                out.extend(literal.inlines)
                out.extend((Text(josa[0]),) if josa[0] else ())
                ids.extend(literal.ids)
            elif any(isinstance(i, Link) for i in x.inlines):
                raise NoMatch("a token holding a link")
            else:
                out.append(Occurrence(x.inlines, josa[0], y.inlines, josa[1]))
        elif x.kind == "lang":
            out.append(LangName(lang_josa(ctx, josa)))
        elif x.kind == "text":
            out.append(Text(x.text))
        elif x.kind == "soft":
            out.append(SoftBreak())
        elif x.kind == "cite":
            out.append(x.inline)
        elif x.kind == "wrap":
            assert x.inline is not None and y.inline is not None
            inner = match_segments(ctx, x.children, y.children)
            wrapped, pairs = wrap(ctx, x.inline, y.inline, inner.inlines)
            out.append(wrapped)
            ids.extend(inner.ids)
            ids.extend(pairs)
        else:
            raise NoMatch(f"a particle without a word before it: {x.text}")
    return InlineMatch(merge_template_texts(tuple(out)), tuple(ids))


def same_run(
    ctx: Context, a: tuple[Inline, ...], b: tuple[Inline, ...]
) -> InlineMatch | None:
    """The template of two runs of code that are the same but for the
    labels their links lead to, or ``None``."""
    if len(a) != len(b):
        return None
    out: list = []
    ids: list[tuple[str, Target, Target]] = []
    for x, y in zip(a, b, strict=True):
        if x == y and not (
            isinstance(x, Link) and isinstance(x.target, Internal)
        ):
            out.append(x)
        elif (
            isinstance(x, Link)
            and isinstance(y, Link)
            and x.children == y.children
        ):
            try:
                linked, pairs = wrap(ctx, x, y, x.children)
            except NoMatch:
                return None
            out.append(linked)
            ids.extend(pairs)
        else:
            return None
    return InlineMatch(tuple(out), tuple(ids))


def lang_josa(ctx: Context, josa: tuple[str, str]) -> str:
    """The particle after the language name, if each instance's particle
    is the one its reading chooses."""
    written = josa[0]
    for form, reading in zip(josa, ctx.name_readings, strict=True):
        expected = (
            josa_for(written, reading) if reading and written else written
        )
        if form != expected:
            raise NoMatch(f"the particle after the name: {josa}")
    return written


def wrap(
    ctx: Context, a: Inline, b: Inline, children: tuple
) -> tuple[TemplateInline, tuple[tuple[str, Target, Target], ...]]:
    """The template of two wrappers around the same template content, and
    the labels it names."""
    if isinstance(a, Emph | Strong):
        return replace(a, children=children), ()
    if isinstance(a, Link) and isinstance(b, Link):
        if isinstance(a.target, External):
            return replace(a, children=children), ()
        key = ctx.link_key(a.target, b.target)
        if key is None:
            raise NoMatch(f"no key for the link to {a.target}")
        cross = a.target.volume != ctx.volumes[0]
        return IdLink(key, cross, children), ((key, a.target, b.target),)
    if isinstance(a, Anchor | Term) and type(a) is type(b):
        assert isinstance(b, Anchor | Term)
        if a.name != b.name:
            raise NoMatch(f"anchors {a.name} and {b.name}")
        targets = (
            Internal(ctx.volumes[0], a.name),
            Internal(ctx.volumes[1], b.name),
        )
        anchor = IdAnchor(a.name, children, term=isinstance(a, Term))
        return anchor, ((a.name, *targets),)
    raise NoMatch(f"wrappers {type(a).__name__}, {type(b).__name__}")


def merge_template_texts(inlines: tuple) -> tuple:
    """Template inlines with adjacent texts joined."""
    merged: list = []
    for inline in inlines:
        if (
            isinstance(inline, Text)
            and merged
            and isinstance(merged[-1], Text)
        ):
            merged[-1] = Text(merged[-1].text + inline.text)
        else:
            merged.append(inline)
    return tuple(merged)


def template_text(inlines: tuple) -> str:
    """The plain text of template inlines, as the canonical instance
    reads it."""
    return "".join(map(template_inline_text, inlines))


def template_inline_text(inline: object) -> str:
    """The plain text of one template inline."""
    if isinstance(inline, Occurrence):
        return inline_text(inline.body) + inline.josa
    if isinstance(inline, LangName):
        return "LANG" + inline.josa
    if isinstance(inline, IdLink | IdAnchor):
        return template_text(inline.children)
    if isinstance(inline, Emph | Strong | Link | Anchor | Term):
        return template_text(inline.children)
    return inline_text((inline,))

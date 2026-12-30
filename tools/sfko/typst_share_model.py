"""The model of shared text: a chapter written once for several editions.

A *unit* is a piece of the book (a chapter) that two or more chapters of
the editions have in common.  Its *template* is the unit's text with holes
where an instance says something its own way; each *instance* (an
edition's chapter) fills the holes from its *side*:

- ``Token``: inline code that the instances spell differently.  The
  template keeps the canonical spelling (the first instance's) and the
  particle written after it; the other instances map the token's key to
  their own spelling and say how it is read (``batchim``), so that the
  particle can be chosen for them.
- ``LangName``: the name of the edition's language (``#langname``).
- ``IdLink``, ``IdAnchor`` and ``SharedHeading``: links, anchors and
  headings whose label is the instance's own (each instance keeps its
  labels); the template names them by a key.
- ``Part``: a run of blocks (or of list items) that is the instance's own.

The template is made of the model's own blocks and inlines (``typst_model``)
and these.  Everything is immutable.
"""

import re
from dataclasses import dataclass

from .typst_model import Block, Inline, Internal, inline_text

SPACES_RE = re.compile(r"[ \t\n]+")

# --- Units ---


@dataclass(frozen=True)
class Instance:
    """A chapter of an edition that is an instance of a unit."""

    edition: str
    volume: str
    chapter: str

    def describe(self) -> str:
        """``coq/plf/StlcProp``."""
        return f"{self.edition}/{self.volume}/{self.chapter}"


@dataclass(frozen=True)
class Unit:
    """A shared unit: its name (the Typst function and the file stem), the
    directory of its shared file (relative to the Typst root), and its
    instances, the canonical one first."""

    name: str
    directory: str
    instances: tuple[Instance, ...]

    @property
    def path(self) -> str:
        """``common/plf/stlcprop.typ``."""
        return f"{self.directory}/{self.name}.typ"


# --- Template inlines ---


@dataclass(frozen=True)
class Token:
    """Inline code spelled differently by the instances: ``body`` is the
    canonical spelling, ``josa`` the particle written after it (computed
    for the other instances).  ``key`` names it in the sides; it is written
    out in the template only when it is not the body's plain text."""

    key: str
    body: tuple[Inline, ...]
    josa: str = ""


@dataclass(frozen=True)
class LangName:
    """The name of the edition's language, with the particle after it."""

    josa: str = ""


@dataclass(frozen=True)
class IdLink:
    """A link to the instance's label for ``key`` (``#xlink`` when the
    target is in another volume)."""

    key: str
    cross: bool
    children: tuple["TemplateInline", ...]


@dataclass(frozen=True)
class IdAnchor:
    """A link target in running text (``term``: a technical term),
    labelled with the instance's label for ``key``."""

    key: str
    children: tuple["TemplateInline", ...]
    term: bool = False


TemplateInline = Inline | Token | LangName | IdLink | IdAnchor


def token_key(body: tuple[Inline, ...]) -> str:
    """The key that the library reads off a token's body: its plain text,
    each run of spaces one space (as Typst's markup collapses them)."""
    return SPACES_RE.sub(" ", inline_text(body))


# --- Template blocks ---


@dataclass(frozen=True)
class SharedHeading:
    """A heading whose label is the instance's label for ``key``."""

    level: int
    key: str
    children: tuple[TemplateInline, ...]


@dataclass(frozen=True)
class Part:
    """Blocks (or list items, inside a list) that are the instance's own."""

    name: str


@dataclass(frozen=True)
class WrappedPart:
    """Shared blocks that one instance sets in a box of its own (an
    exercise box) and another as they are: each instance's part is a
    function of the shared blocks."""

    name: str
    children: tuple["TemplateBlock", ...]


@dataclass(frozen=True)
class SharedList:
    """A bulleted list whose items are shared items and parts.  ``loose``:
    its items are separated by blank lines."""

    loose: bool
    items: tuple["tuple[TemplateBlock, ...] | Part", ...]


TemplateBlock = Block | SharedHeading | Part | WrappedPart | SharedList

# --- Sides ---

# How the end of a token is read, which decides the particle after it: a
# vowel, a final consonant other than ㄹ, or a final ㄹ.
VOWEL = "V"
CONSONANT = "C"
RIEUL = "L"
READINGS = (VOWEL, CONSONANT, RIEUL)


@dataclass(frozen=True)
class Spelling:
    """An instance's spelling of a token, and how it is read (``""`` when
    no particle follows it)."""

    body: tuple[Inline, ...]
    reading: str = ""


@dataclass(frozen=True)
class Fill:
    """An instance's blocks for a part (empty: it has none there).  A part
    in a list holds list items (``items``).  A wrapped part holds the box
    the instance sets the shared blocks in (``box``, its children left
    out), or none (``wrapped``: they stand as they are)."""

    blocks: tuple[Block, ...] = ()
    items: tuple[tuple[Block, ...], ...] = ()
    in_list: bool = False
    loose: bool = False
    wrapped: bool = False
    box: Block | None = None

    @property
    def empty(self) -> bool:
        """Whether the instance has nothing there."""
        if self.wrapped:
            return self.box is None
        return not (self.items if self.in_list else self.blocks)


@dataclass(frozen=True)
class Side:
    """What an instance gives the shared text: its labels by key, its
    spellings of the tokens (``None``: it spells them as the text does, the
    canonical instance), and its parts, each in the order of the text."""

    instance: Instance
    ids: tuple[tuple[str, Internal], ...]
    tokens: tuple[tuple[str, Spelling], ...] | None
    parts: tuple[tuple[str, Fill], ...]


@dataclass(frozen=True)
class SharedChapter:
    """A unit made of its instances: the template (the shared text) and a
    side per instance."""

    unit: Unit
    template: tuple[TemplateBlock, ...]
    sides: tuple[Side, ...]

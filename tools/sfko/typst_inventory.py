"""The inventory of the rendered pages: every kind of element, what becomes
of it in Typst, how often it occurs and one place where it does.

An element's kind is its context (prose, Lean code, hidden interactive
parts, linked code, tables of contents, …), its tag, its classes and the
names of its attributes.  ``RULES`` says for every kind that occurs what the
converter makes of it; ``inventory`` fails on a kind that no rule covers, so
that a new kind of element in the books cannot be dropped unnoticed.
"""

from collections import Counter
from collections.abc import Callable, Iterator
from dataclasses import dataclass

from .typst_pages import Book, Element, Node, Raw
from .typst_read import (
    HIDDEN_CODE_CLASSES,
    TOKEN_CLASSES,
    TRANSPARENT_CODE_CLASSES,
    code_language,
    is_lean,
)

# The contexts of elements.
PROSE = "prose"
LEAN = "lean-code"
HIDDEN = "hidden"
LINKED = "linked-code"
TOC = "contents"
PERMALINK = "permalink"
LABEL = "box-label"
GRAMMAR = "grammar"
NOTE = "margin-note"
TITLE = "title-page"

# Every header of the Lean edition's boxes is a label that the library
# prints itself.
LABEL_CLASSES = frozenset(
    {"sf-exercise-header", "sf-quiz-label", "sf-summary"}
)
CODE_TOKEN_CLASSES = TOKEN_CLASSES | TRANSPARENT_CODE_CLASSES


@dataclass(frozen=True)
class Kind:
    """A kind of element."""

    context: str
    tag: str
    classes: tuple[str, ...]
    attributes: tuple[str, ...]

    def describe(self) -> str:
        """``context: tag.class [attr, …]``."""
        name = ".".join((self.tag, *self.classes))
        attributes = (
            f" [{', '.join(self.attributes)}]" if self.attributes else ""
        )
        return f"{self.context}: {name}{attributes}"


@dataclass(frozen=True)
class Rule:
    """What becomes of the elements of a kind."""

    matches: Callable[[Kind], bool]
    mapping: str


def kind_is(
    context: str,
    tag: str,
    classes: tuple[str, ...] | None = (),
    attributes: tuple[str, ...] | None = None,
) -> Callable[[Kind], bool]:
    """A matcher of a context, a tag, exact classes (``None``: any) and
    exact attribute names (``None``: any)."""

    def matches(kind: Kind) -> bool:
        return (
            kind.context == context
            and kind.tag == tag
            and (classes is None or set(kind.classes) == set(classes))
            and (attributes is None or set(kind.attributes) == set(attributes))
        )

    return matches


def in_context(context: str) -> Callable[[Kind], bool]:
    """A matcher of every element of a context."""
    return lambda kind: kind.context == context


def lean_text_kind(kind: Kind) -> bool:
    """Token spans and structure of Lean code, which reduce to its text."""
    return (
        kind.context == LEAN
        and kind.tag in ("span", "a", "label")
        and set(kind.classes) <= CODE_TOKEN_CLASSES
    )


def exercise_kind(kind: Kind) -> bool:
    """``div.sf-exercise.stars-N``."""
    return (
        kind.context == PROSE
        and kind.tag == "div"
        and "sf-exercise" in kind.classes
        and len(kind.classes) == 2
    )


HEADINGS = ("h1", "h2", "h3", "h4", "h5", "h6")
RULES = (
    Rule(in_context(HIDDEN), "dropped: hover or proof state behind a toggle"),
    Rule(in_context(TOC), "dropped: table of contents (Typst's outline)"),
    Rule(in_context(PERMALINK), "dropped: permalink of a heading"),
    Rule(
        in_context(LABEL),
        "box header: its label (연습문제, 퀴즈, 해답) is the library's; the "
        "rest become arguments",
    ),
    Rule(
        kind_is(PROSE, "span", ("permalink-widget", "inline")),
        "dropped: permalink of a heading",
    ),
    Rule(kind_is(PROSE, "ol", ("section-toc",)), "dropped: contents"),
    Rule(kind_is(LEAN, "input", None, None), "dropped: proof-state toggle"),
    Rule(
        lambda kind: (
            kind.context == LEAN
            and bool(set(kind.classes) & HIDDEN_CODE_CLASSES)
        ),
        "dropped: hover or proof state behind a toggle",
    ),
    Rule(
        kind_is(LEAN, "label", ("case-label",)),
        "text: 'case NAME' line of a goal",
    ),
    Rule(kind_is(LEAN, "span", ("colon",)), "text: ' : ' of a hypothesis"),
    Rule(kind_is(LEAN, "span", ("hypothesis",)), "text: a hypothesis line"),
    Rule(
        lean_text_kind,
        "plain code text (token highlighting, links and ids dropped)",
    ),
    Rule(
        kind_is(LINKED, "a", (), ("href",)),
        "linked code: `ref` entry of `<chapter>.links.tsv` (`<label>` or URL)",
    ),
    Rule(
        kind_is(LINKED, "span", (), ("id",)),
        "linked code: `def` entry of `<chapter>.links.tsv` (label name)",
    ),
    Rule(
        kind_is(PROSE, "section", ()),
        "flattened: a section is its heading `==`, `===`, …",
    ),
    *(
        Rule(
            kind_is(PROSE, tag, (), ("id",)),
            "heading `= Title <vol-id>` (Verso number dropped: Typst numbers)",
        )
        for tag in HEADINGS
    ),
    Rule(kind_is(TITLE, "h1", (), ("id",)), "`volume.with(title: […])`"),
    Rule(kind_is(TITLE, "div", ("authors",)), "`volume.with(authors: (…))`"),
    Rule(
        kind_is(TITLE, "span", ("author",)),
        "`volume.with(authors: (…))`: a string",
    ),
    Rule(kind_is(TITLE, "p", ()), "`volume.with(notes: […])`: a paragraph"),
    Rule(
        kind_is(TITLE, "a", (), ("href",)), "`#link(<label>)[…]` in the notes"
    ),
    Rule(kind_is(TITLE, "code", ()), "`` `code` `` in the notes"),
    Rule(
        kind_is(TITLE, "span", ("permalink-widget", "inline")),
        "dropped: permalink of a heading",
    ),
    Rule(
        kind_is(PROSE, "div", ("titlepage",)),
        "`volume.typ`: `#show: volume.with(id:, title:, authors:, notes:)`",
    ),
    Rule(
        kind_is(PROSE, "p", ("sf-exercise-header",)),
        '`#exercise(stars:, name:, level: "advanced", optional: true, '
        "manual: true)`: the header's parts; its label is the library's",
    ),
    Rule(
        kind_is(PROSE, "p", ("sf-quiz-label",)),
        "dropped: the label 퀴즈, which `#quiz` prints",
    ),
    Rule(
        kind_is(PROSE, "summary", ("sf-summary",)),
        "`#details(summary: […])`; the summary 해답 보기 of a solution is "
        "printed by `#solution`",
    ),
    Rule(kind_is(PROSE, "h2", ()), "dropped: 'Contents' (Typst's outline)"),
    Rule(kind_is(PROSE, "p", ()), "paragraph: one line, blank lines between"),
    Rule(
        kind_is(PROSE, "em", ()),
        "`_…_`, or `#emph[…]` next to a Latin letter or digit",
    ),
    Rule(
        kind_is(PROSE, "strong", ()),
        "`*…*`, or `#strong[…]` next to a Latin letter or digit",
    ),
    Rule(
        kind_is(PROSE, "code", ()),
        '`` `code` ``, or `#raw("…")` with a backtick',
    ),
    Rule(
        kind_is(PROSE, "a", (), ("href",)),
        "`#link(<vol-id>)[…]`, `#xlink(<vol-id>)[…]` (other volume), "
        '`#link("url")[…]`',
    ),
    Rule(
        kind_is(PROSE, "a", ("technical-term",), ("href",)),
        "`#link(<vol-id>)[…]` to a defined term",
    ),
    Rule(kind_is(PROSE, "span", (), ("id",)), "`#anchor(<vol-id>)[…]`"),
    Rule(
        kind_is(PROSE, "span", ("def-technical-term",), ("id",)),
        "`#anchor(<vol-id>)[…]` (the defining occurrence of a term)",
    ),
    Rule(
        kind_is(PROSE, "span", ("marginalia",)),
        "`#citation[short][full]` (short: the text before the note)",
    ),
    Rule(
        kind_is(NOTE, "span", ("note",)),
        "`#citation[…][full]`: the full reference",
    ),
    Rule(
        kind_is(NOTE, "span", ("citation",)),
        "`#citation[…][full]`: the full reference",
    ),
    Rule(kind_is(NOTE, "em", ()), "`_…_` in a full reference"),
    Rule(kind_is(NOTE, "strong", ()), "`*…*` in a full reference"),
    Rule(
        kind_is(NOTE, "a", (), ("href",)),
        '`#link("url")[…]` in a full reference',
    ),
    Rule(
        kind_is(
            PROSE, "code", ("hl", "lean", "inline"), ("data-lean-context",)
        ),
        "`` `code` `` (plain text, no language)",
    ),
    Rule(
        kind_is(
            PROSE, "code", ("hl", "lean", "block"), ("data-lean-context",)
        ),
        "```` ```lean ```` block (plain text; hovers dropped)",
    ),
    Rule(
        lambda kind: (
            kind.context == PROSE
            and kind.tag == "pre"
            and set(kind.classes) >= {"hl", "lean", "lean-output"}
            and len(kind.classes) == 4
        ),
        '`#output(severity: "…", ```…```)`',
    ),
    Rule(
        lambda kind: (
            kind.context == PROSE
            and kind.tag == "pre"
            and len(kind.classes) == 1
            and kind.classes[0].startswith("language-")
        ),
        "```` ```coq ```` / ```` ```ocaml ```` block; with links "
        "`#linked(N)[```coq …```]` and `<chapter>.links.tsv`",
    ),
    Rule(kind_is(PROSE, "pre", ()), "```` ``` ```` block without language"),
    Rule(kind_is(PROSE, "ul", ()), "list `- …`"),
    Rule(
        kind_is(PROSE, "ol", (), ("start",)),
        "numbered list `3. …` (numbers written out)",
    ),
    Rule(kind_is(PROSE, "li", ()), "list item (its blocks indented)"),
    Rule(kind_is(PROSE, "blockquote", ()), "`#quote(block: true)[…]`"),
    Rule(kind_is(PROSE, "dl", ()), "term list `/ term: description`"),
    Rule(kind_is(PROSE, "dt", ()), "term list: term"),
    Rule(kind_is(PROSE, "dd", ()), "term list: description"),
    Rule(
        kind_is(PROSE, "div", ("diagram",)),
        '`#diagram(image("figures/x.svg", alt: "…"))`',
    ),
    Rule(
        kind_is(PROSE, "div", ("diagram",), ("style",)),
        "`#diagram(width: 28em, image(…))`",
    ),
    Rule(exercise_kind, "`#exercise(…)[…]`"),
    Rule(kind_is(PROSE, "div", ("sf-quiz",)), "`#quiz[…]`"),
    Rule(
        kind_is(PROSE, "details", ("sf-quiz-solution",)),
        "`#solution[…]` (moved into the quiz before it)",
    ),
    Rule(
        kind_is(PROSE, "div", ("sf-quiz-solution-body",)),
        "`#solution[…]`: its body",
    ),
    Rule(
        kind_is(PROSE, "details", ("sf-details",)),
        "`#details(summary: […])[…]`",
    ),
    Rule(kind_is(PROSE, "div", ("sf-display",)), "`#display(```…```)`"),
    Rule(
        kind_is(PROSE, "div", ("sf-display-centered",)),
        "`#display(centered: true, ```…```)`",
    ),
    Rule(kind_is(PROSE, "div", ("sf-quote",)), "`#epigraph[…]`"),
    Rule(
        kind_is(PROSE, "div", ("sf-bnf",)),
        "```` ```bnf ```` block in Verso's bnf syntax",
    ),
    Rule(kind_is(GRAMMAR, "table", ()), "```` ```bnf ````: the rules"),
    Rule(
        kind_is(GRAMMAR, "tr", ()),
        "```` ```bnf ````: `lhs ::= alt` or `| alt`",
    ),
    Rule(
        lambda kind: (
            kind.context == GRAMMAR
            and kind.tag == "td"
            and kind.classes
            in (("bnf-lhs",), ("bnf-sep",), ("bnf-alt",), ("bnf-note",))
        ),
        '```` ```bnf ````: a part of a row (`("note")` for a note)',
    ),
    Rule(
        kind_is(GRAMMAR, "em", ("bnf-nt",)),
        "```` ```bnf ````: `name` (nonterminal) or `_x` (metavariable)",
    ),
    Rule(
        kind_is(GRAMMAR, "em", ("bnf-mv",)),
        "```` ```bnf ````: `_x` (metavariable)",
    ),
    Rule(
        kind_is(GRAMMAR, "strong", ("bnf-kw",)),
        '```` ```bnf ````: `"…"` (terminal)',
    ),
    Rule(
        kind_is(GRAMMAR, "span", ("bnf-ellipsis",)),
        '```` ```bnf ````: `"..."` (ellipsis)',
    ),
)


def element_context(context: str, element: Element) -> str:
    """The context of an element's children."""
    names = set(element.classes)
    if (
        context == HIDDEN
        or element.tag == "input"
        or (context == LEAN and names & HIDDEN_CODE_CLASSES)
    ):
        return HIDDEN
    if context in (LEAN, LINKED, TOC, PERMALINK, LABEL):
        return context
    if is_lean(element):
        return LEAN
    if element.tag == "pre" and code_language(element):
        return LINKED
    if element.tag == "ol" and "section-toc" in names:
        return TOC
    if "permalink-widget" in names:
        return PERMALINK
    if names & LABEL_CLASSES:
        return LABEL
    if "sf-bnf" in names:
        return GRAMMAR
    if "marginalia" in names:
        return NOTE
    if "titlepage" in names:
        return TITLE
    return context


def element_kinds(
    node: Node, context: str, where: str
) -> Iterator[tuple[Kind, str]]:
    """Every element below a node with its kind, and the raw markup."""
    if isinstance(node, Raw):
        yield Kind(context, "#raw", (node.markup[:4],), ()), where
        return
    if not isinstance(node, Element):
        return
    for child in node.children:
        if isinstance(child, Element):
            kind = Kind(
                context,
                child.tag,
                child.classes,
                tuple(sorted(n for n in child.attr_names if n != "class")),
            )
            yield kind, where
            yield from element_kinds(
                child, element_context(context, child), where
            )
        elif isinstance(child, Raw):
            yield from element_kinds(child, context, where)


RAW_RULES = (
    Rule(
        lambda kind: kind.tag == "#raw" and kind.classes == ("<svg",),
        '`#diagram(image("figures/x.svg", alt: "…"))`',
    ),
)


@dataclass(frozen=True)
class Entry:
    """A kind of element with its count, an example and its mapping."""

    kind: Kind
    count: int
    example: str
    mapping: str


def mapping_of(kind: Kind) -> str | None:
    """What the rules make of a kind, or ``None``."""
    return next(
        (rule.mapping for rule in RULES + RAW_RULES if rule.matches(kind)),
        None,
    )


def inventory(books: tuple[Book, ...]) -> tuple[Entry, ...]:
    """Every kind of element of the books, with its count, its first place
    and its mapping (``"UNKNOWN"`` when no rule covers it)."""
    counts: Counter[Kind] = Counter()
    examples: dict[Kind, str] = {}
    for book in books:
        for page in book.pages:
            where = f"{book.key}/{page.path}"
            section = page.content
            for kind, place in element_kinds(section, PROSE, where):
                counts[kind] += 1
                examples.setdefault(kind, place)
    return tuple(
        Entry(
            kind, counts[kind], examples[kind], mapping_of(kind) or "UNKNOWN"
        )
        for kind in sorted(
            counts, key=lambda k: (k.context, k.tag, k.classes, k.attributes)
        )
    )


def unknown_kinds(entries: tuple[Entry, ...]) -> tuple[Entry, ...]:
    """The kinds that no rule covers."""
    return tuple(entry for entry in entries if entry.mapping == "UNKNOWN")


def inventory_table(entries: tuple[Entry, ...]) -> str:
    """The inventory as a Markdown table."""
    rows = (
        f"| {entry.count} | `{entry.kind.describe()}` | {entry.mapping} | "
        f"{entry.example} |"
        for entry in entries
    )
    header = "| count | kind | Typst | example |\n|---:|---|---|---|"
    return "\n".join((header, *rows)) + "\n"

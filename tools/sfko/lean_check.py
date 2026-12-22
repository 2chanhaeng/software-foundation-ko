"""Compare a translated Verso source of Software Foundations in Lean with
its English original and report structural damage.

Both files are read as streams of line-level tokens: the Lean header
before ``#doc``, the ``#doc`` line, headings, metadata blocks, directive
openers and closers, fenced code blocks and prose chunks (maximal runs of
other non-blank lines).  The translation must have the same skeleton; code
and unrendered directives must stay as they are; prose may change but must
keep its inline code, roles and link targets.  Pure text analysis: no Lean
build is involved, so a check takes well under a second.
"""

import re
from collections import Counter
from collections.abc import Iterable, Iterator, Sequence
from dataclasses import dataclass, replace
from functools import cache, partial
from itertools import chain, groupby, islice, zip_longest
from pathlib import Path

from .common import ROOT_DIR

# Directives whose content this edition never renders.  Their whole region
# (opener to closer, nested content included) must stay byte-identical.
#   terse, slidebreak: terse (lecture) variant only
#   solution: solutions variant only
#   instructors, hide, grade, gradeTheorem: never rendered
#   autogradedHole, answer: render nothing (always empty bodies)
#   citation: renders a generated BibTeX entry, ignores its body
#   suppressPreviousHeaderWhenTerse: an empty marker
#   dev: developer notes, hidden in this edition
HIDDEN_DIRECTIVES = frozenset(
    {
        "answer",
        "autogradedHole",
        "citation",
        "dev",
        "grade",
        "gradeTheorem",
        "hide",
        "instructors",
        "slidebreak",
        "solution",
        "suppressPreviousHeaderWhenTerse",
        "terse",
    }
)
# Lean code whose comments (but nothing else) may be translated
CODE_FENCES = frozenset({"lean", "recall", "recallSource", "leanTerm"})
# Free text whose lines may be translated, keeping their number
FREE_FENCES = frozenset({"", "display"})
BNF_FENCE = "bnf"
TECH_ROLES = frozenset({"deftech", "tech"})

DOC_RE = re.compile(r'^(#doc\s*\(Manual\)\s*)"((?:[^"\\]|\\.)*)"(\s*=>\s*)$')
HEADING_RE = re.compile(r"^(#+)\s+(.*)$")
FENCE_RE = re.compile(r"^( *)(`{3,})([^`]*)$")
FENCE_CLOSE_RE = re.compile(r"^ *(`{3,})\s*$")
META_RE = re.compile(r"^%%%\s*$")
OPEN_RE = re.compile(r"^( *)(:{3,})\s*([A-Za-z][\w.]*)(.*)$")
CLOSE_RE = re.compile(r"^( *)(:{3,})\s*$")
STRUCTURE_RES = (FENCE_RE, META_RE, OPEN_RE, CLOSE_RE, HEADING_RE)
DETAILS_SUMMARY_RE = re.compile(r'^(\s*:{3,}\s*details\s+)"(?:[^"\\]|\\.)*"')

HANGUL_RE = re.compile(r"[\u1100-\u11ff\u3130-\u318f\uac00-\ud7a3]")
ENGLISH_WORD_RE = re.compile(r"[A-Za-z]+")
LOWERCASE_RE = re.compile(r"[a-z]")
BNF_LABEL_RE = re.compile(r'\("(?:[^"\\]|\\.)*"\)')
CHAR_LITERAL_RE = re.compile(
    r"'(?:\\(?:x[0-9a-fA-F]{2}|u[0-9a-fA-F]{4}|.)|[^\\'\n])'"
)
TECH_KEY_RE = re.compile(r'key\s*:=\s*"((?:[^"\\]|\\.)*)"')
ROLE_NAME_RE = re.compile(r"\{\s*([A-Za-z][\w.]*)")
AUTOLINK_RE = re.compile(r"<(https?://[^>\s]+)>")
PLAIN_RUN_RE = re.compile(r"[^\\`{\]<]+")
BACKTICKS_RE = re.compile(r"`+")
LINE_BREAK_RE = re.compile(r"[ \t]*\n[ \t]*")
WHITESPACE_RE = re.compile(r"\s+")
BULLET_RE = re.compile(r"^([ \t]*)[*+-](?=\s)", re.MULTILINE)
BLOCK_STARTS = (
    (re.compile(r"^\s*[*+-]\s"), "a list item"),
    (re.compile(r"^\s*\d+[.)]\s"), "a numbered list item"),
    (re.compile(r"^\s*>"), "a block quote"),
    (re.compile(r"^\s*:\s"), "a description item"),
)
EMPHASIS_DELIMITERS = ("_", "*")

MIN_ENGLISH_WORDS = 5
# How far (in tokens, on each side) to look for a resynchronisation point,
# and how many tokens must agree after it
WINDOW = 25
LOOKAHEAD = 4
OFFSETS = tuple(
    sorted(
        (
            (di, dj)
            for di in range(WINDOW + 1)
            for dj in range(WINDOW + 1)
            if di or dj
        ),
        key=lambda pair: (pair[0] + pair[1], abs(pair[0] - pair[1])),
    )
)
# Shapes of prose chunk groups when a run of chunks changed in number
GROUP_SHAPES = ((1, 1), (1, 2), (2, 1), (1, 3), (3, 1), (1, 0), (0, 1))
SPLIT_COST = 2.0
LOSS_COST = 4.0
MAX_GROUPED_CHUNKS = 200  # beyond this, chunks are paired in order
MAX_GAP_REPORTS = 6
MAX_LINE_REPORTS = 3
QUOTE_WIDTH = 60
QUOTE_CONTEXT = 20

KOREAN_NOTE = " (it contains Korean, but this part must not be translated)"
MARKER_HINT = "marker comments such as -- SOLUTION must stay unchanged"
COMMENT_HINTS = (
    ("doc", "doc comments /-- … -/ and /-! … -/ must stay in English"),
    ("string", "string literals must stay unchanged"),
    ("marker", MARKER_HINT),
)

# Mapping of the upstream checkout to books/lean (convenience mode): the
# chapters of each volume and the shared credits.  The volume roots (LF.lean,
# HL.lean, TS.lean) are left out on purpose: the Korean edition rewrote them
# (its own title page before upstream's list of chapters), so they cannot
# match.  A chapter that is a symbolic link (HL/Slang.lean, which is
# TS/Slang.lean, as upstream) is checked once, as the file that it links to.
LEAN_BOOK_DIR = ROOT_DIR / "books" / "lean"
UPSTREAM_DIR = ROOT_DIR.parent / "sf-in-lean"
VOLUME_DIRS = (("LF", "lf/LF"), ("HL", "hl/HL"), ("TS", "ts/TS"))
SHARED_FILES = (("Credits.lean", "_sfl/Credits.lean"),)


@dataclass(frozen=True)
class Problem:
    severity: str  # "ERROR" or "WARNING"
    original_line: int
    translated_line: int
    kind: str
    message: str

    def __str__(self) -> str:
        return (
            f"{self.severity} {self.original_line}/{self.translated_line} "
            f"{self.kind}: {self.message}"
        )


@dataclass(frozen=True)
class Token:
    kind: str  # HEADER, DOC, HEADING, META, OPEN, CLOSE, FENCE, PROSE, LEAN
    start: int  # 1-based number of the first line
    lines: tuple[str, ...]
    key: tuple[str, ...]  # what must be equal for two tokens to correspond
    hidden: bool = False  # inside (or opening) an unrendered directive
    name: str = ""  # directive name or fence type
    region_end: int = 0  # last line of an outermost unrendered directive
    closed: bool = True  # whether a fence or metadata block is closed

    @property
    def end(self) -> int:
        return self.start + max(len(self.lines), 1) - 1


@dataclass(frozen=True)
class Source:
    lines: tuple[str, ...]
    tokens: tuple[Token, ...]

    def line_at(self, index: int) -> int:
        """The first line of token `index`, or the last line of the file."""
        return (
            self.tokens[index].start
            if index < len(self.tokens)
            else len(self.lines)
        )


@dataclass(frozen=True)
class Inline:
    """The inline elements of a prose chunk or heading, with the number of
    the line (relative to the chunk) where each one starts, and the plain
    text left over."""

    elements: tuple[tuple[tuple[str, ...], int], ...]
    plain: str

    @property
    def counts(self) -> Counter:
        return Counter(element for element, _ in self.elements)

    def line_of(self, element: tuple[str, ...]) -> int:
        return next(line for elem, line in self.elements if elem == element)


@dataclass(frozen=True)
class Chunk:
    token: Token
    text: str
    inline: Inline


def error(
    original_line: int, translated_line: int, kind: str, message: str
) -> Problem:
    return Problem("ERROR", original_line, translated_line, kind, message)


def warning(
    original_line: int, translated_line: int, kind: str, message: str
) -> Problem:
    return Problem("WARNING", original_line, translated_line, kind, message)


def korean_note(text: str) -> str:
    return KOREAN_NOTE if HANGUL_RE.search(text) else ""


def shorten(text: str) -> str:
    return text if len(text) <= QUOTE_WIDTH else text[: QUOTE_WIDTH - 1] + "…"


def quote(text: str) -> str:
    return repr(shorten(text.strip()))


def excerpts(expected: str, found: str) -> tuple[str, str]:
    """Both texts quoted around their first difference."""
    same = next(
        (
            k
            for k, (a, b) in enumerate(zip(expected, found, strict=False))
            if a != b
        ),
        min(len(expected), len(found)),
    )
    cut = max(0, same - QUOTE_CONTEXT)
    prefix = "…" if cut else ""
    return (
        repr(prefix + shorten(expected[cut:])),
        repr(prefix + shorten(found[cut:])),
    )


def expected_found(expected: str, found: str) -> str:
    shown_expected, shown_found = excerpts(expected, found)
    return f"expected {shown_expected}, found {shown_found}"


# --- Tokens --------------------------------------------------------------


def is_prose_line(line: str) -> bool:
    return bool(line.strip()) and not any(
        regex.match(line) for regex in STRUCTURE_RES
    )


def fence_type(info: str) -> str:
    words = info.split()
    return words[0] if words else ""


def fence_end(lines: Sequence[str], start: int, ticks: int) -> int:
    """Index of the line closing the fence opened at `start`, or -1."""
    return next(
        (
            k
            for k in range(start + 1, len(lines))
            if (match := FENCE_CLOSE_RE.match(lines[k]))
            and len(match.group(1)) == ticks
        ),
        -1,
    )


def meta_end(lines: Sequence[str], start: int) -> int:
    return next(
        (k for k in range(start + 1, len(lines)) if META_RE.match(lines[k])),
        -1,
    )


def prose_end(lines: Sequence[str], start: int) -> int:
    return next(
        (
            k
            for k in range(start + 1, len(lines))
            if not is_prose_line(lines[k])
        ),
        len(lines),
    )


def opener_key(line: str) -> str:
    """A directive opener as it must reappear: a details summary may be
    translated."""
    return DETAILS_SUMMARY_RE.sub(r'\1"…"', line)


def doc_line_index(lines: Sequence[str]) -> int | None:
    return next(
        (k for k, line in enumerate(lines) if DOC_RE.match(line)), None
    )


def is_verso_part(lines: Sequence[str]) -> bool:
    """Whether a file without #doc is part of a chapter (cut at a
    heading) rather than a plain Lean module."""
    first = next((line for line in lines if line.strip()), "")
    return bool(HEADING_RE.match(first))


def block_token(
    kind: str, lines: Sequence[str], start: int, end: int, **fields
) -> Token:
    """A token of lines[start..end] (`end` -1: unclosed, up to the end)."""
    last = len(lines) - 1 if end < 0 else end
    return Token(
        kind,
        start + 1,
        tuple(lines[start : last + 1]),
        closed=end >= 0,
        **fields,
    )


def body_tokens(lines: Sequence[str], first: int) -> tuple[Token, ...]:
    tokens: list[Token] = []
    # open directives: colon count, hidden, outermost hidden, token index
    stack: list[tuple[int, bool, bool, int]] = []
    regions: dict[int, int] = {}
    k = first
    while k < len(lines):
        line = lines[k]
        hidden = bool(stack) and stack[-1][1]
        if not line.strip():
            k += 1
        elif fence := FENCE_RE.match(line):
            end = fence_end(lines, k, len(fence.group(2)))
            tokens.append(
                block_token(
                    "FENCE",
                    lines,
                    k,
                    end,
                    key=("FENCE", line.rstrip()),
                    hidden=hidden,
                    name=fence_type(fence.group(3)),
                )
            )
            k = len(lines) if end < 0 else end + 1
        elif META_RE.match(line):
            end = meta_end(lines, k)
            tokens.append(
                block_token(
                    "META", lines, k, end, key=("META",), hidden=hidden
                )
            )
            k = len(lines) if end < 0 else end + 1
        elif opener := OPEN_RE.match(line):
            name = opener.group(3)
            inner = hidden or name in HIDDEN_DIRECTIVES
            stack.append(
                (
                    len(opener.group(2)),
                    inner,
                    inner and not hidden,
                    len(tokens),
                )
            )
            tokens.append(
                Token(
                    "OPEN",
                    k + 1,
                    (line,),
                    ("OPEN", opener_key(line.rstrip())),
                    inner,
                    name,
                )
            )
            k += 1
        elif closer := CLOSE_RE.match(line):
            colons = len(closer.group(2))
            depth = next(
                (
                    d
                    for d in range(len(stack) - 1, -1, -1)
                    if stack[d][0] == colons
                ),
                None,
            )
            if depth is not None:
                _, closing_hidden, outermost, index = stack[depth]
                if outermost:
                    regions[index] = k + 1
                del stack[depth:]
            else:
                closing_hidden = hidden
            tokens.append(
                Token(
                    "CLOSE",
                    k + 1,
                    (line,),
                    ("CLOSE", line.rstrip()),
                    closing_hidden,
                )
            )
            k += 1
        elif heading := HEADING_RE.match(line):
            tokens.append(
                Token(
                    "HEADING",
                    k + 1,
                    (line,),
                    ("HEADING", heading.group(1)),
                    hidden,
                )
            )
            k += 1
        else:
            end = prose_end(lines, k)
            tokens.append(
                Token("PROSE", k + 1, tuple(lines[k:end]), ("PROSE",), hidden)
            )
            k = end
    regions |= {
        index: len(lines) for _, _, outermost, index in stack if outermost
    }
    return tuple(
        replace(token, region_end=regions[index])
        if index in regions
        else token
        for index, token in enumerate(tokens)
    )


def is_lean_module(text: str) -> bool:
    """Whether a file is a plain Lean module: no #doc, and not a part of a
    chapter."""
    lines = text.split("\n")
    return doc_line_index(lines) is None and not is_verso_part(lines)


def tokenize(text: str, lean_module: bool | None = None) -> tuple[Token, ...]:
    """The tokens of a file; `lean_module` overrides the guess whether it is
    a plain Lean module (a translation is read like its original)."""
    lines = tuple(text.split("\n"))
    doc = doc_line_index(lines)
    if is_lean_module(text) if lean_module is None else lean_module:
        return (Token("LEAN", 1, lines, ("LEAN",), name="lean"),)
    if doc is None:
        return body_tokens(lines, 0)
    header = Token("HEADER", 1, lines[:doc], ("HEADER",))
    doc_token = Token(
        "DOC",
        doc + 1,
        (lines[doc],),
        ("DOC", DOC_RE.sub(r'\1"…"\3', lines[doc])),
    )
    return (header, doc_token, *body_tokens(lines, doc + 1))


def parse_source(text: str, lean_module: bool | None = None) -> Source:
    return Source(tuple(text.split("\n")), tokenize(text, lean_module))


# --- Alignment -----------------------------------------------------------


@dataclass(frozen=True)
class Step:
    original: range  # token indices
    translated: range
    lost: bool = False  # no resynchronisation point was found
    prose: bool = False  # only prose chunks, in any number on each side


def agree(
    a: Sequence[tuple[str, ...]],
    b: Sequence[tuple[str, ...]],
    i: int,
    j: int,
) -> bool:
    return (
        i <= len(a)
        and j <= len(b)
        and a[i : i + LOOKAHEAD] == b[j : j + LOOKAHEAD]
    )


def align(
    a: Sequence[tuple[str, ...]], b: Sequence[tuple[str, ...]]
) -> Iterator[Step]:
    i = j = 0
    while i < len(a) or j < len(b):
        if i < len(a) and j < len(b) and a[i] == b[j]:
            yield Step(range(i, i + 1), range(j, j + 1))
            i, j = i + 1, j + 1
            continue
        if i == len(a) or j == len(b):
            yield Step(range(i, len(a)), range(j, len(b)))
            return
        offset = next(
            ((di, dj) for di, dj in OFFSETS if agree(a, b, i + di, j + dj)),
            None,
        )
        if offset is None:
            yield Step(range(i, len(a)), range(j, len(b)), lost=True)
            return
        di, dj = offset
        yield Step(range(i, i + di), range(j, j + dj))
        i, j = i + di, j + dj


def is_prose_step(original: Source, translated: Source, step: Step) -> bool:
    return not step.lost and all(
        source.tokens[index].kind == "PROSE"
        for source, indices in (
            (original, step.original),
            (translated, step.translated),
        )
        for index in indices
    )


def coalesced(
    original: Source, translated: Source, steps: Iterable[Step]
) -> Iterator[Step]:
    """Steps with consecutive steps of prose chunks joined into one: how
    their chunks correspond is decided by their content."""
    for is_prose, group in groupby(
        steps, key=partial(is_prose_step, original, translated)
    ):
        group_steps = tuple(group)
        if is_prose:
            yield Step(
                range(
                    group_steps[0].original.start,
                    group_steps[-1].original.stop,
                ),
                range(
                    group_steps[0].translated.start,
                    group_steps[-1].translated.stop,
                ),
                prose=True,
            )
        else:
            yield from group_steps


# --- Describing tokens ---------------------------------------------------


def describe(token: Token) -> str:
    first = token.lines[0] if token.lines else ""
    match token.kind:
        case "PROSE":
            return f"prose chunk {quote(first)}"
        case "HEADING":
            return f"heading {quote(first)}"
        case "OPEN":
            return f"directive opener {quote(first)}"
        case "CLOSE":
            return f"directive closer {quote(first)}"
        case "FENCE":
            return f"code block {quote(first)}"
        case "META":
            return "metadata block %%% … %%%"
        case "DOC":
            return f"#doc line {quote(first)}"
        case "LEAN":
            return "Lean module without #doc"
        case _:
            return "Lean header before #doc"


# --- Lean code -----------------------------------------------------------


def is_identifier_char(char: str) -> bool:
    return char.isalnum() or char in "_'!?"


def block_comment_end(source: str, start: int) -> int:
    depth, k = 0, start
    while k < len(source):
        if source.startswith("/-", k):
            depth, k = depth + 1, k + 2
        elif source.startswith("-/", k):
            depth, k = depth - 1, k + 2
            if depth == 0:
                return k
        else:
            k += 1
    return len(source)


def string_end(source: str, start: int) -> int:
    k = start + 1
    while k < len(source):
        if source[k] == "\\":
            k += 2
        elif source[k] == '"':
            return k + 1
        else:
            k += 1
    return len(source)


def lean_segment_at(source: str, k: int) -> tuple[int, str | None]:
    """The end and kind of the comment or literal starting at `k`."""
    if source.startswith("--", k):
        end = source.find("\n", k)
        return (len(source) if end < 0 else end), "line"
    if source.startswith("/-", k):
        kind = "doc" if source[k + 2 : k + 3] in ("-", "!") else "block"
        return block_comment_end(source, k), kind
    if source[k] == '"':
        return string_end(source, k), "string"
    if source[k] == "'" and (k == 0 or not is_identifier_char(source[k - 1])):
        literal = CHAR_LITERAL_RE.match(source, k)
        if literal:
            return literal.end(), "string"
    return k, None


def lex_lean(source: str) -> tuple[tuple[str, str], ...]:
    """Lean source as (kind, text) segments: code, string, line, block,
    doc.  Line and block comments are the translatable ones."""
    segments: list[tuple[str, str]] = []
    code_start = k = 0
    while k < len(source):
        end, kind = lean_segment_at(source, k)
        if kind is None:
            k += 1
            continue
        if code_start < k:
            segments.append(("code", source[code_start:k]))
        segments.append((kind, source[k:end]))
        k = code_start = end
    if code_start < len(source):
        segments.append(("code", source[code_start:]))
    return tuple(segments)


def is_marker(kind: str, text: str) -> bool:
    """Line and block comments without a lowercase letter are markers
    (-- SOLUTION, -- FULL, -- ===> 3, …), which stay as they are."""
    return kind in ("line", "block") and not LOWERCASE_RE.search(text)


def normalized_segment(kind: str, text: str) -> str:
    match kind:
        case "line":
            return "--…"
        case "block":
            return "/-…" + "\n" * text.count("\n") + "-/"
        case _:
            return text


@dataclass(frozen=True)
class LeanLines:
    """Lean code with translatable comments blanked out, the kinds of
    segment on each line (comments of the original that are markers have
    kind "marker"), and the comments with the numbers of their lines."""

    normalized: tuple[str, ...]
    kinds: tuple[frozenset[str], ...]
    comments: tuple[tuple[str, int], ...]


def lean_lines(body: Sequence[str]) -> LeanLines:
    segments = lex_lean("\n".join(body))
    starts = tuple(
        sum(text.count("\n") for _, text in segments[:k])
        for k in range(len(segments))
    )
    kinds = tuple(
        frozenset(
            "marker" if is_marker(kind, text) else kind
            for (kind, text), start in zip(segments, starts, strict=True)
            if start <= line <= start + text.count("\n")
        )
        for line in range(max(len(body), 1))
    )
    return LeanLines(
        tuple(
            "".join(
                normalized_segment(kind, text) for kind, text in segments
            ).split("\n")
        ),
        kinds,
        tuple(
            (text, start)
            for (kind, text), start in zip(segments, starts, strict=True)
            if kind in ("line", "block")
        ),
    )


def fence_body(token: Token) -> tuple[str, ...]:
    return token.lines[1:-1] if token.closed else token.lines[1:]


def line_differences(
    expected: Sequence[str], found: Sequence[str]
) -> Iterator[int]:
    return (
        k for k, (a, b) in enumerate(zip_longest(expected, found)) if a != b
    )


def check_lean_lines(
    o_first: int,
    t_first: int,
    o_body: Sequence[str],
    t_body: Sequence[str],
    what: str,
) -> Iterator[Problem]:
    """Lean code whose first lines are `o_first` and `t_first`."""
    if len(o_body) != len(t_body):
        yield error(
            o_first,
            t_first,
            "code",
            f"{what} has {len(o_body)} lines in the original but "
            f"{len(t_body)} in the translation; Lean code keeps its line "
            "count (a translated comment must fit in the same lines)",
        )
    o_code, t_code = lean_lines(o_body), lean_lines(t_body)
    reports = MAX_LINE_REPORTS if len(o_body) == len(t_body) else 1
    differences = tuple(
        islice(line_differences(o_code.normalized, t_code.normalized), reports)
    )
    for k in differences:
        expected = o_body[k] if k < len(o_body) else ""
        found = t_body[k] if k < len(t_body) else ""
        hints = tuple(
            hint
            for kind, hint in COMMENT_HINTS
            if kind in o_code.kinds[min(k, len(o_code.kinds) - 1)]
        )
        korean = (
            KOREAN_NOTE
            if k < len(t_code.normalized)
            and HANGUL_RE.search(t_code.normalized[k])
            else ""
        )
        hint_text = f" ({'; '.join(hints)})" if hints else ""
        yield error(
            o_first + k,
            t_first + k,
            "code",
            "Lean code changed outside translatable comments: "
            f"{expected_found(expected, found)}{hint_text}{korean}",
        )
    if differences:
        return
    for (o_text, line), (t_text, _) in zip(
        o_code.comments, t_code.comments, strict=False
    ):
        if is_marker("line", o_text) and o_text != t_text:
            yield error(
                o_first + line,
                t_first + line,
                "code",
                f"marker comment changed: {expected_found(o_text, t_text)} "
                f"({MARKER_HINT}){korean_note(t_text)}",
            )


def check_verbatim_lines(
    o: Token,
    t: Token,
    o_lines: Sequence[str],
    t_lines: Sequence[str],
    what: str,
) -> Iterator[Problem]:
    for k in islice(line_differences(o_lines, t_lines), MAX_LINE_REPORTS):
        expected = o_lines[k] if k < len(o_lines) else "(no line)"
        found = t_lines[k] if k < len(t_lines) else "(no line)"
        yield error(
            o.start + 1 + k,
            t.start + 1 + k,
            "code",
            f"{what}: {expected_found(expected, found)}{korean_note(found)}",
        )


def check_fence(o: Token, t: Token) -> Iterator[Problem]:
    if o.closed and not t.closed:
        yield error(
            o.start,
            t.start,
            "structure",
            f"code block {quote(t.lines[0])} is never closed (its "
            "content was not compared)",
        )
        return
    if o.closed and o.lines[-1].rstrip() != t.lines[-1].rstrip():
        yield error(
            o.end,
            t.end,
            "structure",
            "closing fence changed: "
            f"{expected_found(o.lines[-1], t.lines[-1])}",
        )
    o_body, t_body = fence_body(o), fence_body(t)
    if o.name in CODE_FENCES:
        yield from check_lean_lines(
            o.start + 1, t.start + 1, o_body, t_body, f"```{o.name} block"
        )
    elif o.name in FREE_FENCES:
        if len(o_body) != len(t_body):
            yield error(
                o.start,
                t.start,
                "code",
                f"```{o.name} block has {len(o_body)} lines in the original "
                f"but {len(t_body)} in the translation; it may be translated "
                "but must keep its number of lines",
            )
    elif o.name == BNF_FENCE:
        yield from check_verbatim_lines(
            o,
            t,
            tuple(BNF_LABEL_RE.sub('("…")', line) for line in o_body),
            tuple(BNF_LABEL_RE.sub('("…")', line) for line in t_body),
            '```bnf grammar changed outside the ("…") labels',
        )
    else:
        yield from check_verbatim_lines(
            o,
            t,
            o_body,
            t_body,
            f"```{o.name} block must stay byte-identical",
        )


# --- Inline elements -----------------------------------------------------


@cache
def closing_backticks(run: int) -> re.Pattern:
    return re.compile(rf"(?<!`)`{{{run}}}(?!`)")


def role_head_end(text: str, start: int) -> int | None:
    """Index just past the `}` closing the role head opened at `start`."""
    depth, k, in_string = 0, start, False
    while k < len(text):
        char = text[k]
        if in_string:
            if char == "\\":
                k += 1
            elif char == '"':
                in_string = False
        elif char == '"':
            in_string = True
        elif char == "{":
            depth += 1
        elif char == "}":
            depth -= 1
            if depth == 0:
                return k + 1
        k += 1
    return None


def code_piece(
    text: str, start: int, head: str
) -> tuple[int, tuple[str, ...] | None, str]:
    run = BACKTICKS_RE.match(text, start).end() - start
    close = closing_backticks(run).search(text, start + run)
    if close is None:
        return start + run, None, "`" * run
    content = LINE_BREAK_RE.sub(" ", text[start + run : close.start()])
    return close.end(), ("code", head, content), " "


def term_end(text: str, start: int) -> int | None:
    """Index of the delimiter closing the term that starts at `start`."""
    closer = "]" if text[start] == "[" else text[start]
    k = start + 1
    while k < len(text):
        if text[k] == "\\":
            k += 2
        elif text[k] == closer:
            return k
        else:
            k += 1
    return None


def role_piece(
    text: str, start: int
) -> tuple[int, tuple[str, ...] | None, str]:
    end = role_head_end(text, start)
    if end is None:
        return start + 1, None, "{"
    head = WHITESPACE_RE.sub(" ", text[start:end])
    name_match = ROLE_NAME_RE.match(head)
    name = name_match.group(1) if name_match else ""
    following = text[end : end + 1]
    if following == "`":
        return code_piece(text, end, head)
    if name in TECH_ROLES and following and following in "_*[":
        close = term_end(text, end)
        if close is not None:
            term = text[end + 1 : close]
            explicit = TECH_KEY_RE.search(head)
            key = (
                explicit.group(1)
                if explicit
                else WHITESPACE_RE.sub(" ", term).strip()
            )
            return close + 1, ("tech", name, key), f" {term} "
    return end, ("role", head), " "


def target_piece(
    text: str, start: int
) -> tuple[int, tuple[str, ...] | None, str]:
    depth, k = 0, start + 1
    while k < len(text):
        if text[k] == "\\":
            k += 1
        elif text[k] == "(":
            depth += 1
        elif text[k] == ")":
            depth -= 1
            if depth == 0:
                return k + 1, ("link", text[start + 2 : k]), " "
        k += 1
    return start + 1, None, "]"


def inline_piece(text: str, k: int) -> tuple[int, tuple[str, ...] | None, str]:
    """The next piece of inline text: its end, the element it is (if
    any), and its contribution to the plain text."""
    if plain := PLAIN_RUN_RE.match(text, k):
        return plain.end(), None, plain.group()
    char = text[k]
    if char == "\\":
        return k + 2, None, " "
    if char == "`":
        return code_piece(text, k, "")
    if char == "{":
        return role_piece(text, k)
    if text.startswith("](", k):
        return target_piece(text, k)
    if char == "<" and (link := AUTOLINK_RE.match(text, k)):
        return link.end(), ("link", link.group(1)), " "
    return k + 1, None, char


def scan_inline(text: str) -> Inline:
    elements: list[tuple[tuple[str, ...], int]] = []
    plain: list[str] = []
    k = 0
    while k < len(text):
        end, element, piece = inline_piece(text, k)
        if element is not None:
            elements.append((element, text.count("\n", 0, k)))
        plain.append(piece)
        k = end
    return Inline(tuple(elements), "".join(plain))


def show(element: tuple[str, ...]) -> str:
    match element:
        case ("code", head, content):
            ticks = "``" if "`" in content else "`"
            return f"{head}{ticks}{content}{ticks}"
        case ("role", head):
            return head
        case ("tech", name, key):
            return f'{{{name}}} for the term "{key}"'
        case ("link", target):
            return f"link target ({target})"
        case _:
            return repr(element)


def tech_hint(element: tuple[str, ...]) -> str:
    if element[0] != "tech":
        return ""
    _, name, key = element
    return (
        f"; a translated term keeps the English one as its key: "
        f'{{{name} (key := "{key}")}}_…_'
    )


def tally(element: tuple[str, ...], ours: Counter, theirs: Counter) -> str:
    """How often an element occurs on each side, when that tells more than
    "missing" or "not in the original" alone."""
    return (
        f" (the original has it {ours[element]} times here, the "
        f"translation {theirs[element]})"
        if ours[element] + theirs[element] > 1
        else ""
    )


def english_words(text: str) -> int:
    return len(ENGLISH_WORD_RE.findall(text))


def emphasis_count(plain: str, delimiter: str) -> int:
    return BULLET_RE.sub(r"\1 ", plain).count(delimiter)


def block_start(line: str) -> str | None:
    return next(
        (what for regex, what in BLOCK_STARTS if regex.match(line)), None
    )


@dataclass(frozen=True)
class Passage:
    """Corresponding rendered text: a group of prose chunks, a heading or
    a #doc title, with the numbers of their first lines."""

    o_start: int
    t_start: int
    o_text: str
    t_text: str
    o_inline: Inline
    t_inline: Inline
    o_lines: tuple[str, ...]
    t_lines: tuple[str, ...]


def check_elements(passage: Passage) -> Iterator[Problem]:
    o_counts, t_counts = passage.o_inline.counts, passage.t_inline.counts
    missing = sorted(
        (o_counts - t_counts).items(),
        key=lambda item: passage.o_inline.line_of(item[0]),
    )
    extra = sorted(
        (t_counts - o_counts).items(),
        key=lambda item: passage.t_inline.line_of(item[0]),
    )
    for element, _ in missing:
        yield error(
            passage.o_start + passage.o_inline.line_of(element),
            passage.t_start,
            "inline",
            f"missing {show(element)}"
            f"{tally(element, o_counts, t_counts)}{tech_hint(element)}",
        )
    for element, _ in extra:
        yield error(
            passage.o_start,
            passage.t_start + passage.t_inline.line_of(element),
            "inline",
            f"not in the original: {show(element)}"
            f"{tally(element, o_counts, t_counts)}"
            f"{korean_note(show(element))}",
        )


def check_untranslated(passage: Passage) -> Iterator[Problem]:
    words = english_words(passage.o_inline.plain)
    if passage.o_text == passage.t_text and words >= MIN_ENGLISH_WORDS:
        yield warning(
            passage.o_start,
            passage.t_start,
            "untranslated",
            f"identical to the original ({words} English words), "
            f"probably untranslated: {quote(passage.o_lines[0])}",
        )


def check_emphasis(passage: Passage) -> Iterator[Problem]:
    for delimiter in EMPHASIS_DELIMITERS:
        o_count = emphasis_count(passage.o_inline.plain, delimiter)
        t_count = emphasis_count(passage.t_inline.plain, delimiter)
        if o_count % 2 == 0 and t_count % 2 == 1:
            yield warning(
                passage.o_start,
                passage.t_start,
                "emphasis",
                f"odd number ({t_count}) of unescaped {delimiter!r} where "
                f"the original has {o_count}: emphasis is probably broken "
                f"(write a literal one as \\{delimiter})",
            )


def check_block_starts(passage: Passage) -> Iterator[Problem]:
    o_starts = Counter(filter(None, map(block_start, passage.o_lines)))
    t_starts = Counter(filter(None, map(block_start, passage.t_lines)))
    for what in t_starts - o_starts:
        k, line = next(
            (k, line)
            for k, line in enumerate(passage.t_lines)
            if block_start(line) == what
        )
        yield warning(
            passage.o_start,
            passage.t_start + k,
            "block-start",
            f"translated line {quote(line)} starts like {what}, which the "
            "original does not have here; re-wrap the line",
        )


def check_passage(passage: Passage) -> Iterator[Problem]:
    yield from check_elements(passage)
    yield from check_untranslated(passage)
    yield from check_emphasis(passage)
    yield from check_block_starts(passage)


def text_passage(o: Token, t: Token, o_text: str, t_text: str) -> Passage:
    return Passage(
        o.start,
        t.start,
        o_text,
        t_text,
        scan_inline(o_text),
        scan_inline(t_text),
        o.lines,
        t.lines,
    )


def chunk(token: Token) -> Chunk:
    text = "\n".join(token.lines)
    return Chunk(token, text, scan_inline(text))


def joined(chunks: Sequence[Chunk]) -> tuple[str, Inline]:
    """The text of chunks taken together, as one passage."""
    text = "\n".join(c.text for c in chunks)
    return text, scan_inline(text)


def group_passage(o: Sequence[Chunk], t: Sequence[Chunk]) -> Passage:
    if len(o) == 1 and len(t) == 1:
        o_text, o_inline = o[0].text, o[0].inline
        t_text, t_inline = t[0].text, t[0].inline
    else:
        o_text, o_inline = joined(o)
        t_text, t_inline = joined(t)
    return Passage(
        o[0].token.start,
        t[0].token.start,
        o_text,
        t_text,
        o_inline,
        t_inline,
        tuple(chain.from_iterable(c.token.lines for c in o)),
        tuple(chain.from_iterable(c.token.lines for c in t)),
    )


# --- Prose runs ----------------------------------------------------------


def element_total(counts: Counter) -> int:
    return sum(counts.values())


def group_cost(
    o: Sequence[Chunk], t: Sequence[Chunk], o_size: int, t_size: int
) -> float:
    if not o or not t:
        return LOSS_COST + sum(
            element_total(c.inline.counts) for c in (*o, *t)
        )
    o_counts = sum((c.inline.counts for c in o), Counter())
    t_counts = sum((c.inline.counts for c in t), Counter())
    mismatch = element_total(o_counts - t_counts) + element_total(
        t_counts - o_counts
    )
    share = abs(
        sum(len(c.text) for c in o) / o_size
        - sum(len(c.text) for c in t) / t_size
    )
    return mismatch + share + (SPLIT_COST if len(o) != len(t) else 0.0)


def in_order(o_count: int, t_count: int) -> tuple[tuple[range, range], ...]:
    """Chunks paired in order, the surplus of either side left alone."""
    shared = min(o_count, t_count)
    return (
        *((range(k, k + 1), range(k, k + 1)) for k in range(shared)),
        *(
            (range(k, k + 1), range(t_count, t_count))
            for k in range(shared, o_count)
        ),
        *(
            (range(o_count, o_count), range(k, k + 1))
            for k in range(shared, t_count)
        ),
    )


def group_chunks(
    o: Sequence[Chunk], t: Sequence[Chunk]
) -> tuple[tuple[range, range], ...]:
    """The cheapest grouping of two runs of prose chunks whose numbers
    differ: chunks pair up, split, merge or go missing."""
    if len(o) == len(t) or len(o) + len(t) > MAX_GROUPED_CHUNKS:
        return in_order(len(o), len(t))
    o_size = max(sum(len(c.text) for c in o), 1)
    t_size = max(sum(len(c.text) for c in t), 1)

    @cache
    def best(a: int, b: int) -> tuple[float, tuple[tuple[range, range], ...]]:
        if a == len(o) and b == len(t):
            return 0.0, ()
        options = (
            (
                group_cost(o[a : a + da], t[b : b + db], o_size, t_size)
                + best(a + da, b + db)[0],
                ((range(a, a + da), range(b, b + db)),)
                + best(a + da, b + db)[1],
            )
            for da, db in GROUP_SHAPES
            if a + da <= len(o) and b + db <= len(t)
        )
        return min(options, key=lambda option: option[0])

    return best(0, 0)[1]


def chunk_line(chunks: Sequence[Chunk], index: int, after: int) -> int:
    """The first line of chunk `index`, or `after` past the last one."""
    return chunks[index].token.start if index < len(chunks) else after


def check_prose_run(
    o_run: Sequence[Token],
    t_run: Sequence[Token],
    o_after: int,
    t_after: int,
) -> Iterator[Problem]:
    """Runs of prose chunks between the same structural tokens; `o_after`
    and `t_after` are the lines that follow them."""
    o_chunks = tuple(map(chunk, o_run))
    t_chunks = tuple(map(chunk, t_run))
    hidden = (*o_run, *t_run)[0].hidden
    for o_range, t_range in group_chunks(o_chunks, t_chunks):
        o, t = (
            o_chunks[o_range.start : o_range.stop],
            t_chunks[t_range.start : t_range.stop],
        )
        o_line = chunk_line(o_chunks, o_range.start, o_after)
        t_line = chunk_line(t_chunks, t_range.start, t_after)
        if not t:
            yield error(
                o_line,
                t_line,
                "structure",
                f"prose chunk {quote(o[0].token.lines[0])} has no "
                "counterpart in the translation",
            )
        elif not o:
            yield error(
                o_line,
                t_line,
                "structure",
                f"prose chunk {quote(t[0].token.lines[0])} of the "
                "translation is not in the original",
            )
        elif len(t) > 1:
            starts = ", ".join(str(c.token.start) for c in t)
            yield error(
                o_line,
                t_line,
                "structure",
                f"one prose chunk of the original became {len(t)} in the "
                f"translation (lines {starts}): remove the blank line "
                "that splits it",
            )
        elif len(o) > 1:
            starts = ", ".join(str(c.token.start) for c in o)
            yield error(
                o_line,
                t_line,
                "structure",
                f"{len(o)} prose chunks of the original (lines {starts}) "
                "are merged into one in the translation: separate them by "
                "a blank line as in the original",
            )
        if o and t and not hidden:
            yield from check_passage(group_passage(o, t))


# --- Pairs of corresponding tokens ---------------------------------------


def check_region(
    original: Source, translated: Source, o: Token, t: Token
) -> Iterator[Problem]:
    o_lines = tuple(
        line.rstrip() for line in original.lines[o.start - 1 : o.region_end]
    )
    t_lines = tuple(
        line.rstrip() for line in translated.lines[t.start - 1 : t.region_end]
    )
    k = next(line_differences(o_lines, t_lines), None)
    if k is None:
        return
    expected = o_lines[k] if k < len(o_lines) else "(end of directive)"
    found = t_lines[k] if k < len(t_lines) else "(end of directive)"
    yield error(
        o.start + k,
        t.start + k,
        "unrendered",
        f":::{o.name} (opened at line {o.start}) is not rendered in this "
        "edition and must stay byte-identical: "
        f"{expected_found(expected, found)}{korean_note(found)}",
    )


def check_identical_lines(
    o: Token, t: Token, kind: str, what: str
) -> Iterator[Problem]:
    k = next(line_differences(o.lines, t.lines), None)
    if k is not None:
        expected = o.lines[k] if k < len(o.lines) else "(no line)"
        found = t.lines[k] if k < len(t.lines) else "(no line)"
        yield error(
            o.start + k,
            t.start + k,
            kind,
            f"{what}: {expected_found(expected, found)}{korean_note(found)}",
        )


def heading_text(token: Token) -> str:
    return HEADING_RE.match(token.lines[0]).group(2)


def check_pair(
    original: Source, translated: Source, o: Token, t: Token
) -> Iterator[Problem]:
    if o.region_end and t.region_end:
        yield from check_region(original, translated, o, t)
    if o.hidden:
        return
    match o.kind:
        case "HEADER":
            yield from check_identical_lines(
                o,
                t,
                "header",
                "the Lean header before #doc must stay identical",
            )
        case "META":
            yield from check_identical_lines(
                o, t, "metadata", "metadata blocks must stay identical"
            )
        case "DOC":
            yield from check_passage(
                text_passage(
                    o,
                    t,
                    DOC_RE.match(o.lines[0]).group(2),
                    DOC_RE.match(t.lines[0]).group(2),
                )
            )
        case "HEADING":
            yield from check_passage(
                text_passage(o, t, heading_text(o), heading_text(t))
            )
        case "FENCE":
            yield from check_fence(o, t)
        case "LEAN":
            yield from check_lean_lines(
                1, 1, o.lines, t.lines, "this Lean module (no #doc)"
            )


def capped(problems: Sequence[Problem], what: str) -> Iterator[Problem]:
    yield from problems[:MAX_GAP_REPORTS]
    if len(problems) > MAX_GAP_REPORTS:
        last = problems[MAX_GAP_REPORTS]
        yield error(
            last.original_line,
            last.translated_line,
            "structure",
            f"… and {len(problems) - MAX_GAP_REPORTS} more {what}",
        )


def check_tokens(
    original: Source, translated: Source, i: int, j: int
) -> Iterator[Problem]:
    """Tokens `i` and `j` of the two files, which correspond."""
    o, t = original.tokens[i], translated.tokens[j]
    if o.kind == "PROSE":
        return check_prose_run((o,), (t,), o.end + 1, t.end + 1)
    return check_pair(original, translated, o, t)


def check_gap(
    original: Source, translated: Source, step: Step
) -> Iterator[Problem]:
    o_tokens, t_tokens = original.tokens, translated.tokens
    if step.lost:
        yield error(
            original.line_at(step.original.start),
            translated.line_at(step.translated.start),
            "structure",
            f"expected {describe(o_tokens[step.original.start])}, found "
            f"{describe(t_tokens[step.translated.start])}; the files could "
            "not be matched up again after this point, so the rest was not "
            "checked (fix this first)",
        )
        return
    if len(step.original) == len(step.translated):
        for i, j in zip(step.original, step.translated, strict=True):
            o, t = o_tokens[i], t_tokens[j]
            if o.key == t.key:
                yield from check_tokens(original, translated, i, j)
            else:
                yield error(
                    o.start,
                    t.start,
                    "structure",
                    f"expected {describe(o)}, found {describe(t)}"
                    f"{korean_note(t.lines[0] if t.lines else '')}",
                )
        return
    t_line = translated.line_at(step.translated.start)
    o_line = original.line_at(step.original.start)
    yield from capped(
        tuple(
            error(
                o_tokens[i].start,
                t_line,
                "structure",
                f"missing in the translation: {describe(o_tokens[i])}",
            )
            for i in step.original
        ),
        "missing tokens",
    )
    yield from capped(
        tuple(
            error(
                o_line,
                t_tokens[j].start,
                "structure",
                f"not in the original: {describe(t_tokens[j])}"
                f"{korean_note(t_tokens[j].lines[0])}",
            )
            for j in step.translated
        ),
        "unexpected tokens",
    )


def check_step(
    original: Source, translated: Source, step: Step
) -> Iterator[Problem]:
    if step.prose:
        return check_prose_run(
            original.tokens[step.original.start : step.original.stop],
            translated.tokens[step.translated.start : step.translated.stop],
            original.line_at(step.original.stop),
            translated.line_at(step.translated.stop),
        )
    if (
        len(step.original) == len(step.translated) == 1
        and not step.lost
        and original.tokens[step.original.start].key
        == translated.tokens[step.translated.start].key
    ):
        return check_tokens(
            original, translated, step.original.start, step.translated.start
        )
    return check_gap(original, translated, step)


def check_texts(
    original_text: str, translated_text: str
) -> tuple[Problem, ...]:
    lean_module = is_lean_module(original_text)
    original = parse_source(original_text, lean_module)
    translated = parse_source(translated_text, lean_module)
    steps = align(
        tuple(token.key for token in original.tokens),
        tuple(token.key for token in translated.tokens),
    )
    return tuple(
        chain.from_iterable(
            check_step(original, translated, step)
            for step in coalesced(original, translated, steps)
        )
    )


def check_files(original: Path, translated: Path) -> tuple[Problem, ...]:
    return check_texts(
        original.read_text(encoding="utf-8"),
        translated.read_text(encoding="utf-8"),
    )


def chapter_pairs(
    upstream: Path, book: Path = LEAN_BOOK_DIR
) -> tuple[tuple[Path, Path], ...]:
    """(original, translation) for every upstream chapter, whether or not
    the translation exists yet, except a translation that is a symbolic
    link: the chapter that it links to is in the list itself."""
    volumes = tuple(
        (path, translated)
        for source, target in VOLUME_DIRS
        for path in sorted((upstream / source).glob("*.lean"))
        if not (translated := book / target / path.name).is_symlink()
    )
    shared = tuple(
        (upstream / source, book / target)
        for source, target in SHARED_FILES
        if (upstream / source).exists()
    )
    return (*volumes, *shared)

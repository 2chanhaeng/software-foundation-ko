"""What the Lean manuscripts do not keep of a port (lean/PORTING.md, §5.10).

Besides its code and its prose, a port says where its Lean code
deliberately differs from the Coq chapter and why: the side file's
`[[deviation]]` entries, the `note` of every passage the Lean edition says
otherwise (`[[prose]]`, `[[fence]]`, `[[keep-name]]`), the side file's
comments, and its blocks' attributes (`coq=`, `reason=`, `blanks=`,
`allow-warning=`, `exercise=`, `in=`, the dropped blocks).  Integration
puts the code, the prose and the tokens into the manuscripts and the rest
into a record, one TOML file per chapter, named after the Coq chapter as
its shared text is (`lean/deviations/lf/rel.toml` for
`typst/common/lf/rel.typ`):

- `module`, `coq`, `source`, `comments`;
- `[[deviation]]`, `[[drop]]`, `[[prose]]`, `[[fence]]`, `[[keep-name]]`:
  the side file's entries as written (a passage without its `lean` text,
  which is in the manuscript), each with the part of the shared chapter
  it is in (`part`; `token` for a passage that is the chapter title);
- `[blocks]`: per Lean block, as `sfl.py extract` numbers it, the
  attributes the manuscript does not keep.

`build` makes a record, `dumps` writes it, `problems` lists what in it no
longer resolves against the manuscripts, `audit` does that for every
record (`audit.py deviations`).
"""

from __future__ import annotations

import collections
import dataclasses
import re
import sys
import tomllib
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import sfl  # noqa: E402
import shareport  # noqa: E402
import typblocks  # noqa: E402

LEAN_DIR = Path(__file__).resolve().parents[1]
RECORDS = LEAN_DIR / 'deviations'
TYPST = LEAN_DIR.parent / 'typst'
RECORD_SUFFIX = '.toml'
COQ_SUFFIX = '.typ'
COQ_LANGS = ('coq', 'rocq')
LEAN_LANGS = ('lean', 'lean4')
# a fence that opens a line, or follows `"part": `, `name(…)[`, `name(`, `, `
FENCE_OPEN = re.compile(
    r'^(?P<lead>(?:[^`"\n]|"(?:[^"\\\n]|\\.)*")*?)'
    r'(?P<fence>`{3,})(?P<lang>[\w-]*)[ \t]*$'
)
LEAD_ENDS = ('[', '(', ':', ',')
PARTS_OPEN = '#let parts = ('
TOKENS_OPEN = '#let tokens = ('
DICT_CLOSE = ')'
ENTRY = re.compile(r'^  (?P<key>"(?:[^"\\]|\\.)*"): ')
TITLE_TOKEN = shareport.TITLE_TOKEN
HEADING = re.compile(r'^=+ (?P<text>.*?)(?: <[\w-]+>)?[ \t]*$')
PARAGRAPH_BREAK = re.compile(r'\n[ \t]*\n')
# block attributes the manuscripts keep (lean/PORTING.md, §3)
KEPT_ATTRS = frozenset(
    (
        'hidden',
        'error',
        'experiment',
        'recall',
        'recall-strict',
        'recall-statement',
        'recall-source',
        'display',
        'unsaved',
        'expect',
    )
)
IN_MANUSCRIPT = ('lean',)  # what a passage gives the manuscript
PASSAGES = ('prose', 'fence')
SECTIONS = ('deviation', 'drop', 'prose', 'fence', 'keep-name')
ADDED = '-'
HEADER = (
    (
        '# What the Lean manuscripts do not keep of a port: where its code '
        'differs'
    ),
    '# from the Coq chapter, and why (lean/PORTING.md, §5.10).',
)
BARE_KEY = re.compile(r'^[A-Za-z0-9_-]+$')
UNSAFE_LITERAL = re.compile(r"'|[\x00-\x08\x0a-\x1f\x7f]")
UNSAFE_MULTILINE = re.compile(r"'''|[\x00-\x08\x0b-\x1f\x7f]|'$")
ESCAPES = {
    '\\': '\\\\',
    '"': '\\"',
    '\b': '\\b',
    '\t': '\\t',
    '\n': '\\n',
    '\f': '\\f',
    '\r': '\\r',
}
CONTROL = re.compile(r'[\x00-\x1f\x7f]')
QUOTES = ('"', "'")
MODULE_LINE = re.compile(r'^module = "(?P<module>[^"]*)"$', re.MULTILINE)
# `key = value` before a comment: a bare, "basic" or 'literal' key
KEY_VALUE = re.compile(
    r'^(?P<key>[ \t]*(?:[A-Za-z0-9_-]+|"(?:[^"\\\n]|\\.)*"|'
    r"'[^'\n]*')[ \t]*)=[ \t]*\S"
)
ELIDED = '…'


class RecordError(Exception):
    pass


@dataclasses.dataclass(frozen=True)
class Fence:
    lang: str
    code: str
    line: int  # 1-based line of the opening fence
    end: int  # 1-based line of the closing fence


@dataclasses.dataclass(frozen=True)
class Part:
    name: str
    line: int  # 1-based first line of its entry in `#let parts = (`
    end: int  # its last line


@dataclasses.dataclass(frozen=True)
class Shared:
    """A shared chapter's three texts."""

    coq: str  # the Coq side, typst/coq/<vol>/<chapter>.typ
    lean: str  # the Lean side, typst/lean/<lvol>/<chapter>.typ
    common: str  # the shared text, typst/common/<vol>/<chapter>.typ


def record_path(coq_path: str, records: Path | None = None) -> Path:
    """`lf/rel.typ` -> lean/deviations/lf/rel.toml."""
    return ((records or RECORDS) / coq_path).with_suffix(RECORD_SUFFIX)


def coq_path_of(path: Path, records: Path) -> str:
    return path.relative_to(records).with_suffix(COQ_SUFFIX).as_posix()


# ── reading the sides of a shared chapter ───────────────────────────────────


def opening(line: str) -> re.Match | None:
    m = FENCE_OPEN.match(line)
    lead = m.group('lead').strip() if m else ''
    return m if m and (not lead or lead.endswith(LEAD_ENDS)) else None


def closes(line: str, fence: str) -> bool:
    s = line.lstrip()
    return (
        s.startswith(fence)
        and not s[len(fence) :].startswith('`')
        and bool(typblocks.CLOSE_TAIL.match(s))
    )


def dedented(body: list[str], close: str) -> str:
    widths = [len(x) - len(x.lstrip()) for x in (*body, close) if x.strip()]
    d = min(widths, default=0)
    return '\n'.join(x[d:] for x in body)


def fences(text: str) -> tuple[Fence, ...]:
    """The fenced blocks of a side, also those that open after a part's
    key (`"relation": linked(2)[```coq`), in order."""
    lines = text.split('\n')
    out: list[Fence] = []
    i = 0
    while i < len(lines):
        m = opening(lines[i])
        if m is None:
            i += 1
            continue
        j = next(
            (
                k
                for k in range(i + 1, len(lines))
                if closes(lines[k], m.group('fence'))
            ),
            len(lines),
        )
        close = lines[j] if j < len(lines) else ''
        out.append(
            Fence(
                m.group('lang'),
                dedented(lines[i + 1 : j], close),
                i + 1,
                j + 1,
            )
        )
        i = j + 1
    return tuple(out)


def unquote(s: str) -> str:
    return re.sub(r'\\(.)', r'\1', s[1:-1])


def parts_of(text: str) -> tuple[Part, ...]:
    """The entries of a side's `#let parts = (…)`, in order (the order in
    which the shared text calls them)."""
    lines = text.split('\n')
    start = next(
        (i for i, x in enumerate(lines) if x.startswith(PARTS_OPEN)), None
    )
    if start is None:
        return ()
    inside = frozenset(
        k for f in fences(text) for k in range(f.line + 1, f.end + 1)
    )
    stop = next(
        (
            i
            for i in range(start + 1, len(lines))
            if i + 1 not in inside and lines[i] == DICT_CLOSE
        ),
        len(lines),
    )
    starts = tuple(
        (unquote(m.group('key')), i + 1)
        for i in range(start + 1, stop)
        if i + 1 not in inside and (m := ENTRY.match(lines[i]))
    )
    ends = (*(line - 1 for _, line in starts[1:]), stop)
    return tuple(
        Part(name, line, end)
        for (name, line), end in zip(starts, ends, strict=True)
    )


def part_at(parts: tuple[Part, ...], line: int) -> str | None:
    return next((p.name for p in parts if p.line <= line <= p.end), None)


def part_values(text: str) -> dict[str, str]:
    lines = text.split('\n')
    return {
        p.name: '\n'.join(lines[p.line - 1 : p.end]) for p in parts_of(text)
    }


def coq_blocks(coq_side: str) -> tuple[tuple[str | None, Fence], ...]:
    """The Coq blocks of a Coq side, numbered from 1 as `coq=` counts them
    in the Coq chapter, each with its part (None: before the parts)."""
    parts = parts_of(coq_side)
    return tuple(
        (part_at(parts, f.line), f)
        for f in fences(coq_side)
        if f.lang in COQ_LANGS
    )


def coq_parts(coq_side: str) -> tuple[str | None, ...]:
    """The part of each Coq block (block N at N - 1)."""
    return tuple(part for part, _ in coq_blocks(coq_side))


def coq_before(coq_side: str) -> dict[str, int]:
    """For each part of a Coq side, the Coq blocks before it."""
    lines = tuple(f.line for _, f in coq_blocks(coq_side))
    return {
        p.name: sum(1 for x in lines if x < p.line) for p in parts_of(coq_side)
    }


def block_parts(
    lean_side: str, blocks: tuple[tuple[str, str], ...]
) -> tuple[dict[str, str | None], tuple[str, ...]]:
    """The part of each code block of the manuscript chapter (key, text,
    in reading order), found by its text among the Lean side's ```lean
    fences in order; and the keys of the blocks not found."""
    parts = parts_of(lean_side)
    found = tuple(
        (part_at(parts, f.line), typblocks.norm(f.code))
        for f in fences(lean_side)
        if f.lang in LEAN_LANGS
    )
    out: dict[str, str | None] = {}
    missing: list[str] = []
    j = 0
    for key, text in blocks:
        code = typblocks.norm(text)
        k = next(
            (i for i in range(j, len(found)) if found[i][1] == code), None
        )
        if k is None:
            missing.append(key)
            continue
        out[key] = found[k][0]
        j = k + 1
    return out, tuple(missing)


def plain_ws(text: str) -> str:
    return ' '.join(text.split())


def first_paragraph(excerpt: str) -> str:
    return plain_ws(PARAGRAPH_BREAK.split(excerpt.strip(), maxsplit=1)[0])


def title_line(common: str) -> str:
    return next((x for x in common.split('\n') if x.startswith('= ')), '')


def is_title(passage: dict, chapter: Shared) -> bool:
    """Can the passage be the one that replaces the chapter heading (the
    token `장 제목`)?"""
    excerpt = passage.get('coq', '').strip()
    m = HEADING.match(excerpt)
    title = title_line(chapter.common)
    return (
        passage.get('after') == 0
        and f'#t("{TITLE_TOKEN}")[' in title
        and plain_ws(m.group('text') if m else excerpt) in plain_ws(title)
    )


def passage_candidates(passage: dict, chapter: Shared) -> tuple[str, ...]:
    """The parts of the Coq side that can be the passage: no Coq block in
    them, the excerpt's first paragraph in them, after its Coq block."""
    code = frozenset(coq_parts(chapter.coq))
    before = coq_before(chapter.coq)
    excerpt = first_paragraph(passage.get('coq', ''))
    return tuple(
        name
        for name, value in part_values(chapter.coq).items()
        if name not in code
        and before.get(name) == passage.get('after')
        and excerpt in plain_ws(value)
    )


def passage_places(
    side: dict, chapter: Shared
) -> dict[tuple[str, int], dict[str, str]]:
    """Where each passage of a side file is: (kind, index from 1) ->
    {'part': name} or {'token': '장 제목'}; {} when nowhere.  Passages
    alike (same excerpt, same `after`) take their parts in the order of
    their `line`, as integration told them apart."""
    found = {
        (kind, i): passage_candidates(p, chapter)
        for kind in PASSAGES
        for i, p in enumerate(side.get(kind, []), 1)
    }
    alike: dict[tuple, list[tuple[int, int, str]]] = {}
    for kind in PASSAGES:
        for i, p in enumerate(side.get(kind, []), 1):
            group = (kind, first_paragraph(p.get('coq', '')), p.get('after'))
            alike.setdefault(group, []).append((p.get('line', 0), i, kind))
    rank = {
        (kind, i): n
        for members in alike.values()
        for n, (_, i, kind) in enumerate(sorted(members))
    }
    titles = {
        ('prose', i)
        for i, p in enumerate(side.get('prose', []), 1)
        if is_title(p, chapter)
    }
    return {
        key: {'part': hits[rank[key]]}
        if rank[key] < len(hits)
        else {'token': TITLE_TOKEN}
        if key in titles and not hits
        else {}
        for key, hits in found.items()
    }


def places_of(
    passages: dict[tuple[str, int], tuple[str, ...]],
) -> dict[tuple[str, int], dict[str, str]]:
    """Where integration put each passage (`shareport.Shared.passages`):
    its first part, or the title token."""
    return {
        key: {'part': names[0]} if names else {'token': TITLE_TOKEN}
        for key, names in passages.items()
    }


# ── the port's blocks ───────────────────────────────────────────────────────


def manuscript_keys(port: sfl.Chapter) -> dict[str, str]:
    """The port's keys -> the keys `sfl.py extract` gives the same blocks
    in the manuscript (L…, H… hidden, O… outputs; drops have none)."""
    letters = tuple(
        (
            'O' if b.kind == 'output' else 'H' if 'hidden' in b.flags else 'L',
            b.key,
        )
        for b in port.blocks
        if b.kind != 'drop'
    )
    counts: collections.Counter[str] = collections.Counter()
    out: dict[str, str] = {}
    for letter, key in letters:
        counts[letter] += 1
        out[key] = f'{letter}{counts[letter]:03d}'
    return out


def not_kept(attrs: dict[str, str], keys: dict[str, str]) -> dict[str, str]:
    """A block's attributes that the manuscript does not keep, with the
    port's block keys made the manuscript's."""
    return {
        k: keys.get(v, v) if k == 'blanks-to' else v
        for k, v in attrs.items()
        if k not in KEPT_ATTRS
    }


def first_ref(coq: str) -> int | None:
    refs = sfl.parse_coq_refs(coq)
    return refs[0] if refs else None


def located(parts: tuple[str | None, ...], number: int | None) -> dict:
    ok = isinstance(number, int) and 1 <= number <= len(parts)
    name = parts[number - 1] if ok else None
    return {'part': name} if name else {}


def block_records(port: sfl.Chapter) -> dict[str, dict[str, str]]:
    keys = manuscript_keys(port)
    return {
        keys[b.key]: not_kept(b.attrs, keys)
        for b in port.blocks
        if b.kind == 'block'
    }


def drop_records(
    port: sfl.Chapter, parts: tuple[str | None, ...]
) -> list[dict]:
    keys = manuscript_keys(port)
    return [
        {
            **not_kept(b.attrs, keys),
            **located(parts, first_ref(b.attrs.get('coq', ''))),
        }
        for b in port.blocks
        if b.kind == 'drop'
    ]


# ── the side file's comments ────────────────────────────────────────────────


def comment_start(line: str, state: str) -> tuple[int | None, str]:
    """Where a TOML comment starts on the line (None: none), and the
    string the line leaves open (`'''`, `\"\"\"` or '')."""
    i = 0
    while i < len(line):
        c = line[i]
        if state in ('"""', "'''"):
            if c == '\\' and state == '"""':
                i += 2
                continue
            run = len(line[i:]) - len(line[i:].lstrip(state[0]))
            if c == state[0] and run >= 3:
                state, i = '', i + run
                continue
            i += 1
        elif c == '#':
            return i, state
        elif c in QUOTES:
            run = len(line[i:]) - len(line[i:].lstrip(c))
            if run >= 3:
                state, i = c * 3, i + 3
                continue
            if run == 2:
                i += 2
                continue
            j, i = i + 1, i + 1
            while j < len(line) and line[j] != c:
                j += 2 if c == '"' and line[j] == '\\' else 1
            i = j + 1
        else:
            i += 1
    return None, state


def commented(line: str, at: int) -> str:
    """A line with a comment at `at`, its value elided when it is a key's
    (a token's spelling, which the manuscript has)."""
    m = KEY_VALUE.match(line[:at])
    return f'{m.group("key")}= {ELIDED}  {line[at:]}' if m else line


def comment_lines(text: str) -> tuple[str, ...]:
    """The lines of a TOML text that hold a comment, as written but for the
    values of keys (`commented`)."""
    out: list[str] = []
    state = ''
    for line in text.split('\n'):
        at, state = comment_start(line, state)
        if at is not None:
            out.append(commented(line, at))
    return tuple(out)


# ── a record ────────────────────────────────────────────────────────────────


def build(
    module: str,
    coq_path: str,
    side: dict,
    side_text: str,
    port: sfl.Chapter | None,
    chapter: Shared,
    source: str,
    places: dict[tuple[str, int], dict[str, str]] | None = None,
) -> dict:
    """The record of a port integrated as `chapter`: what its side file
    and blocks say that the manuscripts do not keep.  `places`: where
    each passage is (`places_of`), else found in the Coq side."""
    parts = coq_parts(chapter.coq)
    places = passage_places(side, chapter) if places is None else places
    lost = [
        f'[[{kind}]] #{i}'
        for kind in PASSAGES
        for i, _ in enumerate(side.get(kind, []), 1)
        if not places.get((kind, i))
    ]
    if lost:
        raise RecordError(
            'no part of the shared chapter holds ' + ', '.join(lost)
        )
    comments = comment_lines(side_text)
    sections = {
        'deviation': [
            {**d, **located(parts, d.get('coq'))}
            for d in side.get('deviation', [])
        ],
        'drop': drop_records(port, parts) if port else [],
        **{
            kind: [
                {
                    **{k: v for k, v in p.items() if k not in IN_MANUSCRIPT},
                    **places[(kind, i)],
                }
                for i, p in enumerate(side.get(kind, []), 1)
            ]
            for kind in PASSAGES
        },
        'keep-name': list(side.get('keep-name', [])),
    }
    return {
        'module': module,
        'coq': coq_path,
        'source': source,
        **({'comments': '\n'.join(comments) + '\n'} if comments else {}),
        **{k: v for k, v in sections.items() if v},
        **({'blocks': block_records(port)} if port else {}),
    }


def toml_key(key: str) -> str:
    return key if BARE_KEY.match(key) else toml_string(key)


def basic_string(s: str) -> str:
    return (
        '"'
        + ''.join(
            ESCAPES.get(c) or (f'\\u{ord(c):04x}' if CONTROL.match(c) else c)
            for c in s
        )
        + '"'
    )


def toml_string(s: str) -> str:
    if '\n' in s and not UNSAFE_MULTILINE.search(s):
        return "'''\n" + s + "'''"
    if '\\' in s and not UNSAFE_LITERAL.search(s):
        return f"'{s}'"
    return basic_string(s)


def toml_value(v: object) -> str:
    if isinstance(v, bool):
        return 'true' if v else 'false'
    if isinstance(v, int):
        return str(v)
    if isinstance(v, str):
        return toml_string(v)
    if isinstance(v, (list, tuple)):
        return '[' + ', '.join(map(toml_value, v)) + ']'
    if isinstance(v, dict):
        return (
            '{ '
            + ', '.join(
                f'{toml_key(k)} = {toml_value(x)}' for k, x in v.items()
            )
            + ' }'
        )
    raise RecordError(f'cannot write {v!r} in a record')


def dumps(record: dict) -> str:
    """The record as TOML (`tomllib.loads` gives it back)."""
    scalars = tuple(
        f'{toml_key(k)} = {toml_value(v)}'
        for k, v in record.items()
        if not isinstance(v, (list, dict))
    )
    tables = tuple(
        line
        for section in SECTIONS
        for entry in record.get(section, [])
        for line in (
            '',
            f'[[{section}]]',
            *(f'{toml_key(k)} = {toml_value(v)}' for k, v in entry.items()),
        )
    )
    blocks = (
        (
            '',
            '[blocks]',
            *(
                f'{toml_key(k)} = {toml_value(v)}'
                for k, v in record['blocks'].items()
            ),
        )
        if 'blocks' in record
        else ()
    )
    text = '\n'.join((*HEADER, *scalars, *tables, *blocks)) + '\n'
    if tomllib.loads(text) != record:
        raise RecordError(
            f'{record.get("coq")}: the record does not read back as written'
        )
    return text


# ── what no longer resolves ─────────────────────────────────────────────────


def tokens_have_title(lean_side: str) -> bool:
    return f'  "{TITLE_TOKEN}": ' in lean_side.split(TOKENS_OPEN, 1)[-1]


def coq_problems(record: dict, parts: tuple[str | None, ...]) -> list[str]:
    n = len(parts)

    def where(what: str, number: object, part: object) -> list[str]:
        if not isinstance(number, int) or not 1 <= number <= n:
            return [
                (
                    f'{what}: coq = {number!r} is not a Coq block of the '
                    f'chapter (1..{n})'
                )
            ]
        if part is not None and part != parts[number - 1]:
            return [
                (
                    f'{what}: Coq block {number} is in part '
                    f'{parts[number - 1]!r}, not {part!r}'
                )
            ]
        return []

    deviations = [
        x
        for i, d in enumerate(record.get('deviation', []), 1)
        for x in where(f'[[deviation]] #{i}', d.get('coq'), d.get('part'))
    ]
    drops = [
        x
        for i, d in enumerate(record.get('drop', []), 1)
        for refs in (sfl.parse_coq_refs(d.get('coq', '')),)
        for x in (
            where(f'[[drop]] #{i}', refs[0] if refs else None, d.get('part'))
            + [y for r in refs[1:] for y in where(f'[[drop]] #{i}', r, None)]
        )
    ]
    return deviations + drops


def passage_problems(record: dict, chapter: Shared) -> list[str]:
    values = part_values(chapter.coq)
    lean_parts = frozenset(p.name for p in parts_of(chapter.lean))
    before = coq_before(chapter.coq)

    def check(what: str, p: dict) -> list[str]:
        if 'token' in p:
            ok = (
                p['token'] == TITLE_TOKEN
                and tokens_have_title(chapter.lean)
                and is_title(p, chapter)
            )
            return [] if ok else [f'{what}: not the chapter title']
        part = p.get('part')
        if part not in values or part not in lean_parts:
            return [f'{what}: no part {part!r} in both sides']
        if first_paragraph(p.get('coq', '')) not in plain_ws(values[part]):
            return [
                (
                    f"{what}: the Coq side's part {part!r} does not hold "
                    'the excerpt'
                )
            ]
        if before[part] != p.get('after'):
            return [
                (
                    f'{what}: part {part!r} follows Coq block '
                    f'{before[part]}, not {p.get("after")}'
                )
            ]
        return []

    keeps = [
        f'[[keep-name]] #{i}: the excerpt is not in the shared text'
        for i, k in enumerate(record.get('keep-name', []), 1)
        if plain_ws(k.get('coq', '')) not in plain_ws(chapter.common)
    ]
    return [
        x
        for kind in PASSAGES
        for i, p in enumerate(record.get(kind, []), 1)
        for x in check(f'[[{kind}]] #{i}', p)
    ] + keeps


def block_problems(
    record: dict,
    chapter: Shared,
    blocks: tuple[tuple[str, str], ...] | None,
) -> list[str]:
    entries = record.get('blocks')
    if blocks is None:
        return ['[blocks]: the chapter has no Lean code'] if entries else []
    keys = tuple(k for k, _ in blocks)
    if tuple(entries or ()) != keys:
        return [
            f'[blocks]: {len(entries or ())} blocks, the manuscript has '
            f'{len(keys)} (or another order); first difference at '
            + next(
                (
                    f'{a} / {b}'
                    for a, b in zip(entries or (), keys, strict=False)
                    if a != b
                ),
                'the end',
            )
        ]
    parts = coq_parts(chapter.coq)
    of, missing = block_parts(chapter.lean, blocks)
    out = [f'[blocks] {k}: not found in the Lean side' for k in missing]
    # an added block (coq=-) is in the part of the block before it, the
    # first one in the part of the first Coq block
    previous = next((p for p in parts if p), None)
    for key in keys:
        refs = sfl.parse_coq_refs(entries[key].get('coq', ''))
        bad = [r for r in refs if not 1 <= r <= len(parts)]
        want = (
            {parts[r - 1] for r in refs if r not in bad}
            if refs
            else {previous}
        )
        if bad:
            out.append(
                f'[blocks] {key}: coq = {entries[key]["coq"]!r} is '
                f'not a Coq block of the chapter (1..{len(parts)})'
            )
        elif key in of and want != {of[key]}:
            out.append(
                f'[blocks] {key}: in part {of[key]!r}, its Coq '
                f'block(s) in {sorted(map(str, want))}'
            )
        previous = of.get(key, previous)
    drops = [
        f'[[drop]] #{i}: blanks-to = {d["blanks-to"]!r} is not a block'
        for i, d in enumerate(record.get('drop', []), 1)
        if 'blanks-to' in d and d['blanks-to'] not in entries
    ]
    return out + drops


def problems(
    record: dict,
    chapter: Shared,
    blocks: tuple[tuple[str, str], ...] | None,
) -> list[str]:
    """What in a record does not resolve against the chapter's manuscripts:
    Coq block numbers and their parts, the passages' parts, the keys of the
    Lean blocks (`blocks`: the manuscript chapter's code blocks, key and
    text, in reading order; None for a chapter without code)."""
    return (
        coq_problems(record, coq_parts(chapter.coq))
        + passage_problems(record, chapter)
        + block_problems(record, chapter, blocks)
    )


# ── every record ────────────────────────────────────────────────────────────


@dataclasses.dataclass(frozen=True)
class Ported:
    module: str  # LF.Rel
    coq: str  # lf/rel.typ
    lean: str  # lf/rel.typ under typst/lean/
    code: bool  # a chapter with Lean code (`[chapters.…]`)


def ported(typst: Path = TYPST) -> dict[str, Ported]:
    """The Lean edition's chapters ported from Software Foundations, by
    their Coq chapter (`ported-from` in a volume's modules.toml)."""
    tables = (
        (table.parent.name, tomllib.loads(table.read_text()))
        for table in sorted((typst / 'lean').glob(f'*/{sfl.MODULES_FILE}'))
    )
    return {
        e['ported-from']: Ported(
            f'{vol.upper()}.{name}',
            e['ported-from'],
            f'{vol}/{e["file"]}',
            kind == 'chapters',
        )
        for vol, data in tables
        for kind in ('chapters', 'prose')
        for name, e in data.get(kind, {}).items()
        if e.get('ported-from')
    }


def shared_texts(typst: Path, chapter: Ported) -> Shared:
    return Shared(
        *(
            (typst / where).read_text()
            for where in (
                Path('coq') / chapter.coq,
                Path('lean') / chapter.lean,
                Path('common') / chapter.coq,
            )
        )
    )


def code_blocks(module: str, typst: Path) -> tuple[tuple[str, str], ...]:
    """The manuscript chapter's code blocks (key, text), in reading
    order, as `sfl.py extract` gives them."""
    ch = sfl.manuscript_chapter(module, typst)
    return tuple((b.key, b.text) for b in ch.blocks if b.kind == 'block')


def audit(typst: Path = TYPST, records: Path | None = None) -> list[str]:
    """Every ported chapter has a record, every record a ported chapter,
    and what each record refers to resolves against the manuscripts."""
    records = records or RECORDS
    chapters = ported(typst)
    files = {
        coq_path_of(p, records): p
        for p in sorted(records.rglob(f'*{RECORD_SUFFIX}'))
    }
    rel = Path(records.name)
    out = [
        f'{rel / Path(c).with_suffix(RECORD_SUFFIX)}: no record of '
        f'{chapters[c].module}'
        for c in chapters
        if c not in files
    ]
    out += [
        f'{p.relative_to(records.parent)}: no ported chapter has '
        f'ported-from = "{c}"'
        for c, p in files.items()
        if c not in chapters
    ]
    for coq_path, path in files.items():
        if coq_path not in chapters:
            continue
        chapter = chapters[coq_path]
        name = path.relative_to(records.parent)
        try:
            record = tomllib.loads(path.read_text())
        except tomllib.TOMLDecodeError as e:
            out.append(f'{name}: {e}')
            continue
        heads = [
            f'{k} = {record.get(k)!r}, not {want!r}'
            for k, want in (('module', chapter.module), ('coq', coq_path))
            if record.get(k) != want
        ]
        blocks = code_blocks(chapter.module, typst) if chapter.code else None
        out += [
            f'{name}: {x}'
            for x in heads
            + problems(record, shared_texts(typst, chapter), blocks)
        ]
    return out


def fix_modules(typst: Path = TYPST, records: Path | None = None) -> list[str]:
    """Write in each record the module its chapter is now (after a Lean
    volume was regrouped); returns what it changed."""
    records = records or RECORDS
    chapters = ported(typst)
    out = []
    for path in sorted(records.rglob(f'*{RECORD_SUFFIX}')):
        chapter = chapters.get(coq_path_of(path, records))
        text = path.read_text()
        m = MODULE_LINE.search(text)
        if chapter is None or m is None or m.group('module') == chapter.module:
            continue
        path.write_text(
            text[: m.start('module')]
            + chapter.module
            + text[m.end('module') :]
        )
        out.append(
            f'{path.relative_to(records.parent)}: module '
            f'{m.group("module")} -> {chapter.module}'
        )
    return out

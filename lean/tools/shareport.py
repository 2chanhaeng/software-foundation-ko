"""Turn a Coq-edition chapter and its Lean port into a shared chapter.

The text-only part of `integrate.py` (lean/PORTING.md, §5.8).  From the Coq
chapter's manuscript (`typst/coq/<vol>/<chapter>.typ`), the port's blocks
and its side file it makes three texts:

- the shared text (`typst/common/<vol>/<chapter>.typ`): the Coq chapter's
  prose, written once, with `#id`, `#t`, `#part` and `#langname`;
- the Coq side (`typst/coq/<vol>/<chapter>.typ`): the Coq edition's labels
  and blocks (code, exercise headings, the passages the Lean edition says
  otherwise), so that the Coq edition comes out exactly as before;
- the Lean side (`typst/lean/<vol>/<chapter>.typ`): the Lean edition's
  labels, its spellings of inline code (tokens), its code blocks with their
  outputs and checker marks, exercise boxes and passages.

What cannot be placed mechanically stops with `ShareError`, saying where
and why; nothing is guessed.  Nothing here reads or writes files.
"""
from __future__ import annotations

import collections
import dataclasses
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
sys.path.insert(0, str(Path(__file__).resolve().parents[2] / 'tools'))
import typblocks  # noqa: E402
from sfko.typst_share_align import DEFINITION_RES  # noqa: E402
from sfko.typst_share_inline import leading_josa  # noqa: E402

COQ_LANGS = ('coq', 'rocq')
HEADING = re.compile(r'^(?P<level>=+) (?P<text>.*?)(?: <(?P<label>[\w-]+)>)?[ \t]*$')
EXERCISE = re.compile(r'^연습문제: 별 (?P<stars>\d)개, (?P<level>표준|고급)'
                      r'(?P<flags>(?:, [^,()]+)*) \((?P<name>[^()]+)\)$')
EXERCISE_FLAGS = ('선택', '특히 유용')
INLINE_CODE = typblocks.INLINE_CODE
# `#raw("`{")`: a string of a call, whose backtick does not open inline code
RAW_CALL = re.compile(r'#raw\("(?:[^"\\\n]|\\.)*"\)')
LINK = re.compile(r'#(?P<func>x?link|anchor)\(<(?P<label>[\w-]+)>\)')
LEAN_LINK = re.compile(r'#(?:x?link|anchor)\(<(?P<label>[\w-]+)>\)')
CHAPTER_LABEL = re.compile(r'(?P<vol>[a-z]+)-(?P<name>[A-Za-z][A-Za-z0-9_]*)')
LABEL_PARTS = re.compile(r'(?P<vol>[a-z]+)-(?P<name>[A-Za-z][A-Za-z0-9_]*)(?P<rest>-[\w-]+)?')
CALL_ARGS = re.compile(r'#[\w.-]+\((?:[^()"]|"(?:[^"\\]|\\.)*")*\)')
DEFINED = re.compile(r'^\s*"[^"]*": <([\w-]+)>,$|^=+ .*<([\w-]+)>\s*$', re.M)
LINK_PART = '링크 {name}'       # a link the Lean edition shows as text ([links] = "")
KEEP_NAME = 'keep-name'          # the side file's excerpts whose language name stays
TITLE_TOKEN = '장 제목'          # the token of a chapter title a passage replaces
ANCHOR = re.compile(r'#anchor\(<(?P<label>[\w-]+)>\)')
BOX_MARK = '☐'
MANUAL_GRADE = 'manual_grade_for_'
SECTION_PART = '{name} {number}'
EXERCISE_PART = '연습문제 {name}'
DUPLICATE_KEY = '{key} ({number})'
TOKEN_RUN = 12                     # as sfl.TOKEN_RUN
PLAIN_BETWEEN = re.compile(r'^[ ,;:]*$')    # text a token's plain key may span
ESCAPE_AFTER_CALL = '(.['          # characters a call before them would take
SEVERITIES = {'info': 'information', 'warning': 'warning', 'error': 'error'}
NAME_EDGE = r'[A-Za-z0-9_/.\-]'
COQ_NAME = re.compile(r'(?<![A-Za-z0-9_/.\-])Coq(?![A-Za-z0-9_/.\-])')
LIST_PREFIX = re.compile(r'^[ \t]*(?:(?:[-+]|\d+\.)[ \t]+)?')
LIST_ITEM = re.compile(r'^[ \t]*(?:[-+]|\d+\.)[ \t]')
# Names a shared chapter's function cannot have: Typst's keywords, and names
# the sides call (the library's, Typst's).  Such a chapter's function is
# `<stem>-chapter` (`auto.typ` → `auto-chapter`).
RESERVED_NAMES = frozenset((
    'none', 'auto', 'true', 'false', 'not', 'and', 'or', 'let', 'set', 'show', 'context',
    'if', 'else', 'for', 'in', 'while', 'break', 'continue', 'return', 'import', 'include',
    'as', 'link', 'xlink', 'anchor', 'exercise', 'output', 'side', 'chapter', 'raw', 'color',
    'repr', 'type', 'code-role', 'hidden-code', 'pending-link'))
FUNCTION_SUFFIX = '-chapter'
# the comments over the "링크 <label>" parts of the sides (audit.py links
# --fix changes LINKS_PENDING to LINKS_CAME once all of them are links)
LINKS_COQ = 'Lean 판에 처음에 없던 장으로 가는 링크 (Lean 판은 그 장이 들어오기 전까지 글자만 씁니다)'
LINKS_PENDING = '이 판에 아직 없는 장으로 가는 링크 (그 장이 들어오면 lean/tools/audit.py links --fix)'
LINKS_CAME = '이 장보다 나중에 이 판에 들어온 장으로 가는 링크'
# The Lean code's declarations (the names an exercise may be shown with).
DECLARATION = re.compile(
    r'^[ \t]*(?:@\[[^\]]*\][ \t]*)?(?:(?:private|protected|noncomputable|partial|scoped|local)'
    r'[ \t]+)*(?:theorem|lemma|def|abbrev|inductive|structure|class|instance|axiom|opaque)'
    r'[ \t]+(?:\{[^}]*\}[ \t]*)?(?P<name>[^\s(:{\[]+)', re.MULTILINE)
INDUCTIVE = re.compile(r'^(?:[ \t]*(?:private|protected)[ \t]+)?[ \t]*(?:inductive|structure|class)'
                       r'[ \t]+(?P<name>[^\s(:{\[]+)', re.MULTILINE)
# An exercise blank in Lean code: `sorry`, or a line `--  여기를 채우세요`.
BLANK_SITE = re.compile(r'(?<![\w.])sorry(?![\w!?])|^[ \t]*--[ \t]+여기를 채우세요[ \t]*$',
                        re.MULTILINE)
LEAN_HEADING_LABEL = re.compile(r'^=+ .*<(?P<label>[\w-]+)>[ \t]*$', re.MULTILINE)


class ShareError(Exception):
    """A step that cannot be done mechanically."""


# ── inputs ───────────────────────────────────────────────────────────────────

@dataclasses.dataclass(frozen=True)
class LeanItem:
    """A block of the port, in order (drops left out)."""
    kind: str                      # 'code' | 'output'
    key: str
    text: str
    refs: tuple[int, ...] = ()     # code: the Coq blocks it stands for
    role: str = ''                 # code: a role of typst/lib/check.typ, or ''
    expect: str = ''
    hidden: bool = False
    of: str = ''                   # output: its block
    severity: str = ''             # output: information | warning | error


@dataclasses.dataclass(frozen=True)
class Token:
    key: str
    span: str                      # the Coq inline code (run), spaces made one
    lean: str                      # Typst markup
    batchim: bool
    rieul: bool
    at: str | None


@dataclasses.dataclass(frozen=True)
class Passage:
    kind: str                      # 'prose' | 'fence'
    index: int                     # 1-based, among the side file's entries of its kind
    excerpt: str
    lean: str                      # '' = the Lean edition leaves it out
    after: int
    line: int = 0                  # fence: line of its opening; prose: a line of its
                                   # paragraph (1-based; 0 = not given)
    lang: str | None = None        # fence: language of the Lean fence


@dataclasses.dataclass(frozen=True)
class Keep:
    """An excerpt of the shared prose in which the language's name names
    that language itself (a project done in Rocq), not the edition's: both
    editions keep it as written (`[[keep-name]]`)."""
    index: int                     # 1-based, among the side file's entries
    excerpt: str


@dataclasses.dataclass(frozen=True)
class Target:
    """Where the chapter goes in the Lean edition."""
    vol: str                       # 'lf', 'plf', 'vfa', …
    name: str                      # chapter name ('Rel'), as in VOL.Name
    labels: frozenset[str]         # the labels the Lean edition has


def tokens_of(side: dict) -> list[Token]:
    out = []
    for key, v in side.get('tokens', {}).items():
        if not isinstance(v, dict) or 'lean' not in v or 'batchim' not in v:
            raise ShareError(f'token {key!r}: needs lean = "…" and batchim = true|false')
        out.append(Token(key, ' '.join(v.get('coq', key).split()), v['lean'],
                         bool(v['batchim']), bool(v.get('rieul', False)), v.get('at')))
    return out


def passages_of(side: dict) -> list[Passage]:
    out = []
    for kind in ('prose', 'fence'):
        for i, p in enumerate(side.get(kind, []), start=1):
            if 'lean' not in p:
                raise ShareError(f'[[{kind}]] #{i}: no `lean` text yet '
                                 f'(excerpt {p.get("coq", "")[:60]!r})')
            if not p.get('coq'):
                raise ShareError(f'[[{kind}]] #{i}: no `coq` excerpt')
            out.append(Passage(kind, i, p['coq'], p['lean'], p.get('after', -1),
                               p.get('line', 0), p.get('lang')))
    return out


def keeps_of(side: dict, lang_name: str) -> list[Keep]:
    out = []
    for i, k in enumerate(side.get(KEEP_NAME, []), start=1):
        excerpt = k.get('coq', '')
        if lang_name not in excerpt:
            raise ShareError(f'[[{KEEP_NAME}]] #{i}: the excerpt {excerpt[:60]!r} does not '
                             f'hold the language\'s name {lang_name!r}')
        out.append(Keep(i, excerpt))
    return out


# ── the Coq chapter as units ─────────────────────────────────────────────────

@dataclasses.dataclass(frozen=True)
class Unit:
    kind: str                      # 'blank' | 'para' | 'heading' | 'fence'
    start: int                     # first line (0-based)
    end: int                       # one past the last line
    lang: str = ''                 # fence: its language
    coq: int = 0                   # fence: Coq block number (1-based), 0 if another


def is_heading(line: str) -> bool:
    return bool(re.match(r'=+ ', line))


def units_of(lines: list[str], first: int, text: str) -> list[Unit]:
    """Fenced blocks (as `typblocks` reads them, so that Coq blocks are
    numbered as `coq=` counts them), headings, paragraphs, blank lines."""
    fences = {b['line'] - 1: b for b in typblocks.blocks(text)}
    coq = sum(1 for s, b in fences.items() if s < first and b['lang'] in COQ_LANGS)
    out: list[Unit] = []
    i = first
    while i < len(lines):
        if i in fences:
            b = fences[i]
            coq += b['lang'] in COQ_LANGS
            out.append(Unit('fence', i, b['end'], b['lang'],
                            coq if b['lang'] in COQ_LANGS else 0))
            i = b['end']
        elif not lines[i].strip():
            out.append(Unit('blank', i, i + 1))
            i += 1
        elif is_heading(lines[i]):
            out.append(Unit('heading', i, i + 1))
            i += 1
        else:
            j = i + 1
            while j < len(lines) and lines[j].strip() and not is_heading(lines[j]) \
                    and j not in fences:
                j += 1
            out.append(Unit('para', i, j))
            i = j
    return out


def brackets(text: str) -> int:
    """`[` minus `]`, outside inline code, escapes and strings."""
    depth, i, n = 0, 0, len(text)
    while i < n:
        c = text[i]
        if c == '\\':
            i += 2
        elif c == '`':
            j = text.find('`', i + 1)
            i = n if j < 0 else j + 1
        elif c == '"':
            j = i + 1
            while j < n and text[j] != '"':
                j += 2 if text[j] == '\\' else 1
            i = j + 1
        else:
            depth += {'[': 1, ']': -1}.get(c, 0)
            i += 1
    return depth


def indent_of(line: str) -> str:
    return line[:len(line) - len(line.lstrip())]


def dedent(text: str, indent: str) -> str:
    return '\n'.join(x[len(indent):] if x.startswith(indent) else x.lstrip()
                     for x in text.split('\n'))


def plain(markup: str) -> str:
    """A heading's text as a key: no backticks or escapes, spaces made one."""
    return ' '.join(re.sub(r'\\(.)', r'\1', markup.replace('`', '')).split())


def typst_str(s: str) -> str:
    return '"' + s.replace('\\', '\\\\').replace('"', '\\"') + '"'


def function_name(stem: str) -> str:
    """The shared chapter's function: the file's stem, unless Typst or the
    sides need that name."""
    return stem + FUNCTION_SUFFIX if stem in RESERVED_NAMES else stem


def declarations(code: str) -> list[str]:
    """The names the Lean code declares, in order."""
    names = [m.group('name').replace('«', '').replace('»', '')
             for m in DECLARATION.finditer(code)]
    return list(dict.fromkeys(names))


def reader_code(codes: tuple[str, ...]) -> str:
    """The code of an exercise that the reader writes: its blocks with a
    blank site (`sorry`, a line `--  여기를 채우세요`) when it has any, else
    all of it.  A definition the exercise gives (`insert` beside `insertP`'s
    blank) is not the name the box shows (§5.9)."""
    blanks = tuple(c for c in codes if BLANK_SITE.search(c))
    return '\n'.join(blanks or codes)


def names_an_exercise(shown: str, code: str) -> bool:
    """Is `shown` a name the code declares (by its last components too),
    or the recursor of a type it declares?"""
    names = set(declarations(code))
    types = {m.group('name').replace('«', '').replace('»', '') for m in INDUCTIVE.finditer(code)}
    names |= {f'{t}.rec' for t in types}
    return any(n == shown or n.endswith('.' + shown) or shown.endswith('.' + n) for n in names)


def raw(code: str, lang: str = '') -> str:
    n = 3
    while '`' * n in code:
        n += 1
    return f'{"`" * n}{lang}\n{code}\n{"`" * n}'


class Coq:
    """The Coq chapter: lines, header, units, labels."""

    def __init__(self, text: str, path: str):
        self.text = text
        self.path = path                          # 'lf/rel.typ'
        self.lines = text.split('\n')
        if self.lines and self.lines[-1] == '':
            self.lines.pop()
        head = next((i for i, x in enumerate(self.lines) if x.startswith('= ')), None)
        if head is None:
            raise ShareError(f'{path}: no chapter heading (`= …`)')
        m = HEADING.match(self.lines[head])
        if not m.group('label'):
            raise ShareError(f'{path}: the chapter heading has no label')
        self.head = head
        self.header = self.lines[:head]
        self.title = m.group('text')
        self.label = m.group('label')
        self.vol, _, self.name = self.label.partition('-')
        self.units = units_of(self.lines, head, text)
        self.before = sum(1 for b in typblocks.blocks(text)
                          if b['line'] - 1 < head and b['lang'] in COQ_LANGS)
        self.offsets = [0]
        for x in self.lines:
            self.offsets.append(self.offsets[-1] + len(x) + 1)

    def at(self, k: int) -> str:
        u = self.units[k]
        return '\n'.join(self.lines[u.start:u.end])

    def span(self, first: int, last: int) -> str:
        return '\n'.join(self.lines[self.units[first].start:self.units[last].end])

    def where(self, k: int) -> str:
        return f'{self.path}:{self.units[k].start + 1}'

    def unit_of_offset(self, offset: int) -> int:
        line = next(i for i in range(len(self.lines)) if self.offsets[i + 1] > offset)
        return next(k for k, u in enumerate(self.units) if u.start <= line < u.end)

    def coq_blocks_before(self, k: int) -> int:
        return self.before + sum(1 for u in self.units[:k] if u.coq)


# ── the plan ─────────────────────────────────────────────────────────────────

@dataclasses.dataclass(frozen=True)
class Exercise:
    heading: int                   # unit of its heading
    last: int                      # its last unit (the ☐ paragraph included)
    box_mark: int | None           # a paragraph that is only ☐ (the Coq edition's)
    stars: int
    advanced: bool
    optional: bool
    manual: bool
    coq_name: str
    lean_name: str


@dataclasses.dataclass
class Run:
    """Coq blocks with only blank lines between them: one part."""
    first: int                     # units of its first and last block
    last: int
    blocks: tuple[int, ...]
    items: list[LeanItem] = dataclasses.field(default_factory=list)


@dataclasses.dataclass(frozen=True)
class Replaced:
    """Units the Lean edition says otherwise: first..last, as a whole; or,
    in a list whose item goes on after the passage, one paragraph whose
    indentation and list marker (`prefix`) stay in the shared text."""
    first: int
    last: int
    passage: Passage
    lean: str
    prefix: str | None = None


def exercise_rename(renames: dict[str, str | list[str]], name: str, nth: int) -> str:
    """The Lean name of the `nth` exercise (from 0) whose Coq heading names
    `name`: `[exercises]` gives one name for all of them, or a list of one
    name per exercise of that Coq name, in their order (the original names
    two exercises alike: Rules' `eval_like_eta_expansion`, Wand's `hor_comm`)."""
    lean = renames.get(name, name)
    if isinstance(lean, list):
        return lean[nth] if nth < len(lean) else name   # exercises_of reports the count
    return lean


def exercises_of(coq: Coq, renames: dict[str, str | list[str]]) -> dict[int, Exercise]:
    out: dict[int, Exercise] = {}
    seen: collections.Counter[str] = collections.Counter()
    for k, u in enumerate(coq.units):
        m = HEADING.match(coq.at(k)) if u.kind == 'heading' else None
        e = EXERCISE.match(m.group('text')) if m else None
        if not e:
            continue
        flags = [f.strip() for f in e.group('flags').split(',') if f.strip()]
        unknown = [f for f in flags if f not in EXERCISE_FLAGS]
        if unknown:
            raise ShareError(f'{coq.where(k)}: unknown exercise designation(s) {unknown}')
        last, box = k, None
        for j in range(k + 1, len(coq.units)):
            if coq.units[j].kind == 'heading':
                break
            if coq.units[j].kind == 'blank':
                continue
            last = j
            if BOX_MARK in coq.at(j):
                if coq.units[j].kind == 'para' and coq.at(j).strip() == BOX_MARK:
                    box = j
                break
        name = re.sub(r'\\(.)', r'\1', e.group('name'))
        manual = any(MANUAL_GRADE in coq.at(i) for i in range(k + 1, last + 1)
                     if coq.units[i].coq)
        out[k] = Exercise(k, last, box, int(e.group('stars')), e.group('level') == '고급',
                          '선택' in flags, manual, name,
                          exercise_rename(renames, name, seen[name]))
        seen[name] += 1
    for name, lean in renames.items():
        if not seen[name]:
            raise ShareError(f'[exercises] {name!r}: no Coq exercise has that name')
        if isinstance(lean, list) and (len(lean) != seen[name]
                                       or not all(isinstance(x, str) for x in lean)):
            raise ShareError(f'[exercises] {name!r}: a list gives one name per exercise of '
                             f'that name ({seen[name]} here), in their order')
    depths, depth = [], 0
    for k, u in enumerate(coq.units):
        depths.append(depth)
        if u.kind in ('para', 'heading'):
            depth += brackets(coq.at(k))
    depths.append(depth)
    for x in out.values():
        if depths[x.heading] or depths[x.last + 1]:
            raise ShareError(f'{coq.where(x.heading)}: exercise {x.coq_name} begins or ends '
                             'inside another block')
        nxt = next((u for u in coq.units[x.last + 1:] if u.kind != 'blank'), None)
        if nxt is not None and indent_of(coq.lines[nxt.start]):
            raise ShareError(f'{coq.path}:{nxt.start + 1}: the line after exercise '
                             f'{x.coq_name} is indented (it would continue the exercise)')
    return out


def find_passage(coq: Coq, p: Passage) -> tuple[int, int]:
    """The units a passage replaces."""
    if p.kind == 'fence':
        fences = [k for k, u in enumerate(coq.units) if u.kind == 'fence' and not u.coq]
        hits = [k for k in fences if p.excerpt in coq.at(k)]
        if p.line:
            # the line tells fences with the same text apart
            at = [k for k in hits if coq.units[k].start + 1 == p.line]
            if len(at) != 1 or coq.at(at[0]).count(p.excerpt) != 1:
                raise ShareError(f'[[fence]] #{p.index}: the fence that opens on line {p.line} '
                                 f'does not hold {p.excerpt[:60]!r} once')
            return at[0], at[0]
        count = sum(coq.at(k).count(p.excerpt) for k in hits)
        if count != 1:
            raise ShareError(f'[[fence]] #{p.index}: excerpt {p.excerpt[:60]!r} found {count} '
                             'time(s) in the fences that are not Coq blocks (it must be once, '
                             'or give the `line` its fence opens on)')
        return hits[0], hits[0]
    prose_units = [k for k, u in enumerate(coq.units) if u.kind in ('para', 'heading')]
    hits = [k for k in prose_units for _ in re.finditer(re.escape(p.excerpt), coq.at(k))]
    body = '\n'.join(coq.lines)
    if p.line:
        # the line tells paragraphs with the same text apart: the excerpt is
        # once in the paragraph (or heading) that holds that line
        at = [k for k in prose_units
              if coq.units[k].start < p.line <= coq.units[k].end]
        if len(at) != 1 or coq.at(at[0]).count(p.excerpt) != 1:
            raise ShareError(f'[[prose]] #{p.index}: the paragraph on line {p.line} '
                             f'does not hold {p.excerpt[:60]!r} once')
        return at[0], at[0]
    if len(hits) == 1:
        return hits[0], hits[0]
    if not hits and body.count(p.excerpt) == 1:
        a = body.index(p.excerpt)
        first, last = coq.unit_of_offset(a), coq.unit_of_offset(a + len(p.excerpt) - 1)
        if any(coq.units[k].kind not in ('para', 'blank') for k in range(first, last + 1)):
            raise ShareError(f'[[prose]] #{p.index}: excerpt spans a heading or a block')
        return first, last
    raise ShareError(f'[[prose]] #{p.index}: excerpt {p.excerpt[:60]!r} found '
                     f'{len(hits) or body.count(p.excerpt)} time(s) in the Coq prose '
                     '(it must be once, or give a `line` of its paragraph)')


def replacements_of(coq: Coq, passages: list[Passage],
                    exercises: dict[int, Exercise]) -> dict[int, Replaced]:
    out: dict[int, Replaced] = {}
    for p in passages:
        first, last = find_passage(coq, p)
        name = f'[[{p.kind}]] #{p.index}'
        if any(k in exercises for k in range(first, last + 1)):
            raise ShareError(f'{name}: replaces an exercise heading; not supported')
        taken = [r for r in out.values() if r.first <= last and first <= r.last]
        if taken:
            t = taken[0].passage
            raise ShareError(f'{name} and [[{t.kind}]] #{t.index} replace the same '
                             f'paragraph ({coq.where(first)}); merge them into one entry')
        if brackets(coq.span(first, last)):
            raise ShareError(f'{name}: the paragraph at {coq.where(first)} opens or closes a '
                             'block; it cannot be replaced on its own')
        if coq.coq_blocks_before(first) != p.after:
            raise ShareError(f'{name}: follows Coq block {coq.coq_blocks_before(first)}, '
                             f'not {p.after}')
        if p.kind == 'prose' and continues_after(coq, first, last):
            for r in split_by_paragraph(coq, first, last, p, name):
                out[r.first] = r
        else:
            out[first] = Replaced(first, last, p, p.lean)
    return out


def list_prefix(line: str) -> str:
    """A line's indentation and list marker (`- `, `+ `, `1. `)."""
    return LIST_PREFIX.match(line).group(0)


def continues_after(coq: Coq, first: int, last: int) -> bool:
    """Does the unit after the passage go on with an item the passage opens
    (it is indented deeper than the passage's first line)?"""
    nxt = next((u for u in coq.units[last + 1:] if u.kind != 'blank'), None)
    return nxt is not None and \
        len(indent_of(coq.lines[nxt.start])) > len(indent_of(coq.lines[coq.units[first].start]))


def split_by_paragraph(coq: Coq, first: int, last: int, p: Passage,
                       name: str) -> list[Replaced]:
    """The passage paragraph by paragraph, each keeping its indentation and
    list marker in the shared text; the Lean text must have the same
    paragraphs with the same indentation and markers."""
    paras = [k for k in range(first, last + 1) if coq.units[k].kind == 'para']
    leans = [x for x in re.split(r'\n[ \t]*\n', p.lean.strip('\n')) if x.strip()]
    if len(leans) != len(paras):
        raise ShareError(f'{name}: the passage is part of a list that goes on after it, so '
                         f'its Lean text must keep its paragraphs: {len(paras)} in the Coq '
                         f'text, {len(leans)} in the Lean text')
    excerpt_start = '\n'.join(coq.lines).index(p.excerpt) - coq.offsets[coq.units[first].start]
    out = []
    for i, (k, lean) in enumerate(zip(paras, leans)):
        lines = coq.at(k).split('\n')
        prefix = list_prefix(lines[0])
        if any(LIST_ITEM.match(x) for x in lines[1:]):
            raise ShareError(f'{name}: the paragraph at {coq.where(k)} holds several list '
                             'items; it cannot be replaced inside a list that goes on')
        lean_prefix = list_prefix(lean)
        inside = i == 0 and excerpt_start >= len(prefix) and not lean_prefix.strip()
        if lean_prefix != prefix and not inside:
            raise ShareError(f'{name}: paragraph {i + 1} begins {prefix!r} in the Coq text '
                             f'but {lean_prefix!r} in the Lean text')
        out.append(Replaced(k, k, p, lean[len(lean_prefix):], prefix))
    return out


def runs_of(coq: Coq, cuts: set[int]) -> list[Run]:
    runs: list[Run] = []
    cur: Run | None = None
    for k, u in enumerate(coq.units):
        if u.coq:
            if cur is not None and indent_of(coq.lines[u.start]) == \
                    indent_of(coq.lines[coq.units[cur.first].start]):
                cur.last, cur.blocks = k, cur.blocks + (u.coq,)
            else:
                if cur is not None:
                    runs.append(cur)
                cur = Run(k, k, (u.coq,))
            if k in cuts:
                runs.append(cur)
                cur = None
        elif u.kind != 'blank' and cur is not None:
            runs.append(cur)
            cur = None
    if cur is not None:
        runs.append(cur)
    return runs


def place(runs: list[Run], items: list[LeanItem]) -> None:
    """Each Lean block in the run of the Coq blocks it stands for (an added
    block after the block before it); each output right after its block."""
    if not runs:
        if items:
            raise ShareError('the Coq chapter has no Coq block to put the Lean blocks at')
        return
    run_of = {b: r for r in runs for b in r.blocks}
    cur, last_code = runs[0], ''
    for it in items:
        if it.kind == 'output':
            if it.of != last_code:
                raise ShareError(f'{it.key}: an output of {it.of} must follow it directly '
                                 f'(it follows {last_code or "no block"})')
            cur.items.append(it)
            continue
        if it.refs:
            targets = {id(run_of[b]) for b in it.refs}
            if len(targets) != 1:
                raise ShareError(f'{it.key}: coq={",".join(map(str, it.refs))} spans Coq blocks '
                                 'with prose, a heading or an exercise boundary between them; '
                                 'split the Lean block')
            new = run_of[it.refs[0]]
            if runs.index(new) < runs.index(cur):
                raise ShareError(f'{it.key}: coq={it.refs[0]} goes back in the chapter')
            cur = new
        cur.items.append(it)
        last_code = it.key


# ── shared prose ─────────────────────────────────────────────────────────────

@dataclasses.dataclass(frozen=True)
class Edit:
    start: int
    end: int
    text: str


def apply(text: str, edits: list[Edit]) -> str:
    for e in sorted(edits, key=lambda e: -e.start):
        text = text[:e.start] + e.text + text[e.end:]
    return text


def overlaps(e: Edit, edits: list[Edit]) -> bool:
    return any(e.start < x.end and x.start < e.end for x in edits)


def escape_after(text: str, end: int) -> str:
    return '\\' if end < len(text) and text[end] in ESCAPE_AFTER_CALL else ''


def without_raw_calls(text: str) -> str:
    """The text with the string of each `#raw("…")` call blanked out, at the
    same length: a backtick in it (Repr's #raw("`{") `head` …) opens no
    inline code."""
    return RAW_CALL.sub(lambda m: '#raw(' + ' ' * (len(m.group()) - 6) + ')', text)


def code_runs(text: str) -> list[tuple[int, int, str]]:
    """Runs of inline code in a paragraph: (start, end, plain text)."""
    spans = [m.span() for m in INLINE_CODE.finditer(without_raw_calls(text))]
    return [(a, b, ' '.join(text[a:b].replace('`', '').split()))
            for i, (a, _) in enumerate(spans) for _, b in spans[i:i + TOKEN_RUN]
            if '\n\n' not in text[a:b]]


class Prose:
    """Rewrites shared paragraphs: tokens, the language's name, links."""

    def __init__(self, coq: Coq, tokens: list[Token], lang_name: str,
                 links: dict[str, tuple[str, str]], keeps: list[Keep] = ()):
        self.coq = coq
        self.tokens = tokens
        self.lang_name = lang_name
        self.links = links             # Coq label -> (id key, link function)
        self.keeps = list(keeps)
        self.kept = {keep.index: 0 for keep in self.keeps}   # times each excerpt is met
        self.used: set[str] = set()
        self.langname = 0

    def kept_spans(self, text: str) -> list[tuple[int, int]]:
        """Where `[[keep-name]]` excerpts are in a shared paragraph."""
        out = []
        for keep in self.keeps:
            found = [m.span() for m in re.finditer(re.escape(keep.excerpt), text)]
            self.kept[keep.index] += len(found)
            out += found
        return out

    def at_span(self, tok: Token, text: str, k: int) -> tuple[int, int] | None:
        """The run an `at` token stands for: in the paragraph of its
        excerpt, the nearest before the excerpt, else after."""
        p = text.find(tok.at)
        if p < 0:
            return None
        found = sorted((p - b if b <= p else a - p + len(text), (a, b))
                       for a, b, s in code_runs(text) if s == tok.span)
        if not found:
            raise ShareError(f'{self.coq.where(k)}: token {tok.key!r}: no {tok.span!r} near '
                             'its `at` excerpt')
        return found[0][1]

    def token_edits(self, text: str, k: int) -> list[Edit]:
        at = {tok.key: self.at_span(tok, text, k) for tok in self.tokens if tok.at}
        claimed = {(tok.span, at[tok.key]) for tok in self.tokens if tok.at}
        found = [(a, b, tok) for a, b, s in code_runs(text) for tok in self.tokens
                 if tok.span == s and (at[tok.key] == (a, b) if tok.at
                                       else (s, (a, b)) not in claimed)]
        out: list[Edit] = []
        for a, b, tok in sorted(found, key=lambda f: (f[0], f[0] - f[1])):
            body = text[a:b]
            josa = leading_josa(text[b:])
            end = b + len(josa)
            plain_key = tok.key == tok.span and PLAIN_BETWEEN.match(INLINE_CODE.sub('', body))
            key = '' if plain_key else '(' + typst_str(tok.key) + ')'
            e = Edit(a, end, f'#t{key}[{body}]' + (f'[{josa}]' if josa else '')
                     + escape_after(text, end))
            if overlaps(e, out):
                continue
            if '\n' in body:
                raise ShareError(f'{self.coq.where(k)}: token {tok.key!r} spans a line break')
            out.append(e)
            self.used.add(tok.key)
        return out

    def name_edits(self, text: str, taken: list[Edit]) -> list[Edit]:
        code = [m.span() for m in INLINE_CODE.finditer(text)]
        calls = [m.span() for m in CALL_ARGS.finditer(text)]
        kept = self.kept_spans(text)
        out = []
        pattern = rf'(?<!{NAME_EDGE}){re.escape(self.lang_name)}(?!{NAME_EDGE})'
        for m in re.finditer(pattern, text):
            a, b = m.span()
            if any(x <= a < y for x, y in code + calls) or \
                    any(x <= a and b <= y for x, y in kept):
                continue
            josa = leading_josa(text[b:])
            end = b + len(josa)
            e = Edit(a, end, f'#langname({typst_str(josa) if josa else ""})'
                     + escape_after(text, end))
            if not overlaps(e, taken + out):
                out.append(e)
                self.langname += 1
        return out

    def link_edits(self, text: str) -> list[Edit]:
        def edit(m: re.Match) -> Edit:
            key, func = self.links[m.group('label')]
            if func == 'part':
                return Edit(m.start(), m.end(), f'#part({typst_str(key)})')
            return Edit(m.start(), m.end(), f'#{func}(id({typst_str(key)}))')
        return [edit(m) for m in LINK.finditer(text)]

    def rewrite(self, text: str, k: int) -> str:
        links = self.link_edits(text)
        toks = [e for e in self.token_edits(text, k) if not overlaps(e, links)]
        return apply(text, links + toks + self.name_edits(text, links + toks))


# ── the shared chapter ───────────────────────────────────────────────────────

@dataclasses.dataclass
class Shared:
    common: str
    coq_side: str
    lean_side: str
    parts: int
    tokens_used: list[str]
    tokens_unused: list[str]
    langname: int
    prose_total: int               # characters of Coq prose (exercise headings excepted)
    prose_shared: int              # of which in the shared text
    notes: list[str]
    own_labels: tuple[str, ...] = ()   # the labels the Lean side defines
    # (kind, index) of each side-file passage -> the parts it became, in
    # order; the passage that replaces the chapter heading -> () (a token)
    passages: dict[tuple[str, int], tuple[str, ...]] = \
        dataclasses.field(default_factory=dict)


def lean_label_of(label: str, target: Target, coq_vol: str) -> str | None:
    """The Lean edition's label for a Coq label of a chapter (`lf-Maps`) or
    of a target in it named the same in both editions (`lf-Bib-Pugh-1991`),
    if the Lean edition has it."""
    m = LABEL_PARTS.fullmatch(label)
    if not m:
        return None
    name, rest = m.group('name'), m.group('rest') or ''
    if name == target.name and m.group('vol') == coq_vol:
        return f'{target.vol}-{target.name}{rest}'
    # the Lean edition's volumes are the Coq edition's: a chapter is in the
    # Lean volume of its Coq volume's id
    found = f'{m.group("vol")}-{name}{rest}'
    return found if found in target.labels else None


class Writer:
    """Walks the units and writes the three texts."""

    def __init__(self, coq: Coq, side: dict, items: list[LeanItem], target: Target,
                 lang_name: str, fn: str):
        self.coq, self.target, self.fn = coq, target, fn
        self.notes: list[str] = []
        self.exercises = exercises_of(coq, side.get('exercises', {}))
        self.replaced = replacements_of(coq, passages_of(side), self.exercises)
        self.runs = runs_of(coq, {x.last for x in self.exercises.values()})
        place(self.runs, items)
        self.run_at = {r.first: r for r in self.runs}
        self.tokens = tokens_of(side)
        self.used_parts: set[str] = set()
        self.counters: dict[str, int] = {}
        self.coq_parts: list[tuple[str, str]] = []
        self.lean_parts: list[tuple[str, str]] = []
        self.ids_coq: dict[str, str] = {coq.name: coq.label}
        self.ids_lean: dict[str, str] = {coq.name: f'{target.vol}-{target.name}'}
        self.heading_keys: dict[int, str] = {}
        self.passages: dict[tuple[str, int], tuple[str, ...]] = {}
        self.lean_heading_labels: dict[int, str] = {}
        self.number_headings()
        self.own_anchors()
        self.prose = Prose(coq, self.tokens, lang_name, self.link_table(side.get('links', {})),
                           keeps_of(side, lang_name))
        self.section = coq.name
        self.total = self.shared = 0

    # names and labels

    def fresh(self, name: str) -> str:
        if name in self.used_parts:
            name = self.numbered(name, 2)
        self.used_parts.add(name)
        return name

    def numbered(self, base: str, start: int = 1) -> str:
        n = max(self.counters.get(base, start - 1) + 1, start)
        while SECTION_PART.format(name=base, number=n) in self.used_parts:
            n += 1
        self.counters[base] = n
        return SECTION_PART.format(name=base, number=n)

    def new_key(self, base: str) -> str:
        key, n = base, 1
        while key in self.ids_coq:
            n += 1
            key = DUPLICATE_KEY.format(key=base, number=n)
        return key

    def number_headings(self) -> None:
        """Keys and Lean labels of the headings (the Lean edition numbers
        its sections; exercises are boxes, not headings)."""
        numbers: list[int] = []
        for k, u in enumerate(self.coq.units):
            if u.kind != 'heading' or k in self.exercises or u.start == self.coq.head:
                continue
            m = HEADING.match(self.coq.at(k))
            depth = len(m.group('level')) - 1
            rep = self.replaced.get(k)
            lm = None
            if rep is not None:
                lm = HEADING.match(rep.passage.lean.strip().split('\n')[0])
                if rep.passage.kind != 'prose' or not lm or lm.group('level') != m.group('level'):
                    raise ShareError(f'[[prose]] #{rep.passage.index}: a heading must be '
                                     'replaced by a heading of the same level')
            if depth > len(numbers) + 1:
                raise ShareError(f'{self.coq.where(k)}: a heading skips a level')
            numbers = numbers[:depth]
            if len(numbers) < depth:
                numbers.append(1)
            else:
                numbers[-1] += 1
            lean = f'{self.target.vol}-{self.target.name}--' + '-'.join(map(str, numbers))
            self.lean_heading_labels[k] = lean
            if rep is not None:
                if lm.group('label') and lm.group('label') != lean:
                    raise ShareError(
                        f'[[prose]] #{rep.passage.index}: the heading carries '
                        f'<{lm.group("label")}>, but the Lean edition labels its headings itself '
                        f'(here <{lean}>, after the Lean volume): leave the label out')
                if m.group('label'):     # for links to it
                    key = self.new_key(plain(m.group('text')))
                    self.ids_coq[key] = m.group('label')
                    self.ids_lean[key] = lean
                continue
            if not m.group('label'):
                raise ShareError(f'{self.coq.where(k)}: a heading without a label')
            key = self.new_key(plain(m.group('text')))
            self.heading_keys[k] = key
            self.ids_coq[key] = m.group('label')
            self.ids_lean[key] = lean

    def own_anchors(self) -> None:
        """Targets the chapter's shared prose sets (`#anchor(<lf-Bib-X>)`):
        the Lean edition names them after its own chapter label."""
        self.anchor_keys: set[str] = set()
        for k in self.shared_units():
            for m in ANCHOR.finditer(self.coq.at(k)):
                label = m.group('label')
                if not label.startswith(self.coq.label + '-'):
                    raise ShareError(f'{self.coq.where(k)}: anchor <{label}> is not named after '
                                     f'the chapter (<{self.coq.label}-…>)')
                self.ids_coq[label] = label
                self.ids_lean[label] = f'{self.target.vol}-{self.target.name}' + \
                    label[len(self.coq.label):]
                self.anchor_keys.add(label)

    def shared_units(self) -> list[int]:
        inside = {k for r in self.replaced.values() for k in range(r.first, r.last + 1)}
        return [k for k, u in enumerate(self.coq.units) if u.kind in ('para', 'heading')
                and k not in self.exercises and k not in inside]

    def link_table(self, side_links: dict[str, str]) -> dict[str, tuple[str, str]]:
        """The Coq labels the shared prose links to -> (id key, function).
        A label `[links]` maps to "" has no Lean target yet: the shared text
        wraps the link text in a part, the Coq side links it, the Lean side
        shows the text alone (function 'part', key = the part's name)."""
        self.unlinked: list[tuple[str, str]] = []
        own = {label: key for key, label in self.ids_coq.items()}
        exercise_labels = {HEADING.match(self.coq.at(k)).group('label'): x.coq_name
                           for k, x in self.exercises.items()}
        known = self.target.labels | set(self.ids_lean.values())
        out: dict[str, tuple[str, str]] = {}
        unresolved: list[str] = []
        for k in self.shared_units():
            for m in LINK.finditer(self.coq.at(k)):
                label, func = m.group('label'), m.group('func')
                if label in out:
                    continue
                if label in own:
                    out[label] = (own[label], func)
                    continue
                if side_links.get(label) == '':
                    if func == 'anchor':
                        raise ShareError(f'{self.coq.where(k)}: [links] {label!r} = "": an '
                                         'anchor cannot lose its target')
                    name = self.fresh(LINK_PART.format(name=label))
                    self.unlinked.append((name, f'body => {func}(<{label}>, body)'))
                    out[label] = (name, 'part')
                    continue
                if label in exercise_labels:
                    raise ShareError(f'{self.coq.where(k)}: links to the heading of exercise '
                                     f'{exercise_labels[label]}, which the Lean edition sets as '
                                     'a box without a label; put the paragraph under [[prose]]')
                lean = side_links.get(label) or lean_label_of(label, self.target, self.coq.vol)
                if lean is None or lean not in known:
                    unresolved.append(f'{self.coq.where(k)}: <{label}>' + (
                        f' (its Lean label <{lean}> is not in the book yet)' if lean else
                        ' (no Lean chapter of that name)'))
                    continue
                cm = CHAPTER_LABEL.fullmatch(label)
                key = self.new_key(cm.group('name') if cm else label)
                self.ids_coq[key] = label
                self.ids_lean[key] = lean
                own[label] = key
                cross = lean.partition('-')[0] != self.target.vol or func == 'xlink'
                out[label] = (key, 'xlink' if cross and func != 'anchor' else func)
        if unresolved:
            raise ShareError('the shared prose links to labels the Lean edition does not have; '
                             'map them in the side file\'s [links] (Coq label = "Lean label"), '
                             'put their paragraphs under [[prose]], or integrate the target '
                             'chapter first:\n  ' + '\n  '.join(unresolved))
        return out

    # parts

    def run_part(self, r: Run) -> str:
        u = self.coq.units[r.first]
        ind = indent_of(self.coq.lines[u.start])
        code = '\n'.join(self.coq.at(k) for k in range(r.first, r.last + 1)
                         if self.coq.units[k].coq)
        defs = [n for n in DEFINITION_RES[0].findall(code) if n not in self.used_parts]
        name = self.fresh(defs[0]) if defs else self.fresh(self.numbered(self.section))
        self.coq_parts.append((name, coq_value(dedent(self.coq.span(r.first, r.last), ind),
                                               len(r.blocks))))
        self.lean_parts.append((name, lean_value(r.items)))
        return f'{ind}#part({typst_str(name)})'

    def replaced_part(self, rep: Replaced) -> str:
        name = self.fresh(self.numbered(self.section))
        p = rep.passage
        key = (p.kind, p.index)
        self.passages[key] = self.passages.get(key, ()) + (name,)
        if rep.prefix is not None:
            text = self.coq.span(rep.first, rep.last)[len(rep.prefix):]
            self.coq_parts.append((name, '[' + flush(text) + ']'))
            self.lean_parts.append((name, '[' + flush(rep.lean) + ']' if rep.lean.strip()
                                    else 'none'))
            self.total += len(text)
            return f'{rep.prefix}#part({typst_str(name)})'
        ind = indent_of(self.coq.lines[self.coq.units[rep.first].start])
        text = dedent(self.coq.span(rep.first, rep.last), ind)
        lean = rep.lean.strip('\n')
        if p.kind == 'fence':
            lang = self.coq.units[rep.first].lang if p.lang is None else p.lang
            value = raw(lean, lang) if lean else 'none'
        elif lean and rep.first in self.lean_heading_labels:
            first, _, rest = lean.partition('\n')
            m = HEADING.match(first)
            first = f'{m.group("level")} {m.group("text")} <{self.lean_heading_labels[rep.first]}>'
            value = '[\n' + first + ('\n' + rest if rest else '') + '\n]'
        else:
            value = '[\n' + lean + '\n]' if lean else 'none'
        self.coq_parts.append((name, coq_value(text, 0) if p.kind == 'fence'
                               else '[\n' + text + '\n]'))
        self.lean_parts.append((name, value))
        if p.kind == 'prose':
            self.total += len(text)
        return f'{ind}#part({typst_str(name)})'

    def exercise_part(self, x: Exercise) -> list[str]:
        name = self.fresh(EXERCISE_PART.format(name=x.coq_name))
        first = next((j for j in range(x.heading + 1, x.last + 1)
                      if self.coq.units[j].kind != 'blank'), x.last + 1)
        stop = x.last + 1 if x.box_mark is None else x.box_mark
        while stop > first and self.coq.units[stop - 1].kind == 'blank':
            stop -= 1
        mark = f'\n\n{BOX_MARK}' if x.box_mark is not None else ''
        self.coq_parts.append((name, f'body => [\n{self.coq.at(x.heading)}\n\n#body{mark}\n]'))
        args = [f'stars: {x.stars}', f'name: {typst_str(x.lean_name)}']
        args += ['level: "advanced"'] if x.advanced else []
        args += ['optional: true'] if x.optional else []
        args += ['manual: true'] if x.manual else []
        self.lean_parts.append((name, f'body => exercise({", ".join(args)}, body)'))
        body = self.walk(first, stop)
        self.exercise_note(x, first, stop)
        return [f'#part({typst_str(name)})['] + body + [']']

    def exercise_note(self, x: Exercise, first: int, stop: int) -> None:
        """A note when the box shows a name the exercise's Lean code does
        not declare, though it declares others (lean/PORTING.md, §5.9: the
        box shows the Lean name the reader defines or proves)."""
        code = reader_code(tuple(it.text for r in self.runs if first <= r.first < stop
                                 for it in r.items if it.kind == 'code'))
        names = declarations(code)
        if len(names) == 1 and not names_an_exercise(x.lean_name, code):
            self.notes.append(f'exercise {x.coq_name}: the box shows {x.lean_name!r}, but its '
                              f'Lean code declares {names[0]}: name it in [exercises] (§5.9)')

    def walk(self, first: int, stop: int) -> list[str]:
        out: list[str] = []
        k = first
        while k < stop:
            u = self.coq.units[k]
            if k in self.exercises:
                x = self.exercises[k]
                if x.last >= stop:
                    raise ShareError(f'{self.coq.where(k)}: an exercise inside another one')
                out += self.exercise_part(x)
                k = x.last + 1
            elif k in self.replaced:
                rep = self.replaced[k]
                self.consumed.add(k)
                if rep.last >= stop:
                    raise ShareError(f'{self.coq.where(k)}: a replaced passage runs past the '
                                     'end of its exercise')
                out.append(self.replaced_part(rep))
                k = rep.last + 1
            elif k in self.run_at:
                r = self.run_at[k]
                if r.last >= stop:
                    raise ShareError(f'{self.coq.where(k)}: Coq blocks run past the end of '
                                     'their exercise')
                out.append(self.run_part(r))
                k = r.last + 1
            elif u.kind == 'heading':
                m = HEADING.match(self.coq.at(k))
                self.section = self.heading_keys[k]
                self.coq_parts.append(('//', self.section))
                self.lean_parts.append(('//', self.section))
                out += [f'{m.group("level")} {self.prose.rewrite(m.group("text"), k)}',
                        f'#id({typst_str(self.section)})']
                self.total += len(self.coq.at(k))
                self.shared += len(self.coq.at(k))
                k += 1
            elif u.kind == 'para':
                self.total += len(self.coq.at(k))
                self.shared += len(self.coq.at(k))
                out.append(self.prose.rewrite(self.coq.at(k), k))
                if COQ_NAME.search(out[-1]):
                    self.notes.append(f'{self.coq.where(k)}: the shared prose says "Coq" (a '
                                      '[[prose]] passage, unless the Lean edition says the same '
                                      f'of Coq): {out[-1].strip()[:90]}')
                k += 1
            else:
                if u.coq:
                    raise ShareError(f'{self.coq.where(k)}: internal: a Coq block outside a run')
                out.append(self.coq.at(k))
                k += 1
        return out

    def title(self) -> str:
        """The chapter heading's text in the shared text: the Coq title with
        the language's name (and tokens, links) marked, or, when a passage
        replaces the heading, the Coq title as a token whose Lean spelling
        is the passage's heading."""
        self.title_token: list[Token] = []
        rep = self.replaced.get(0)
        if rep is None:
            return self.prose.rewrite(self.coq.title, 0)
        self.consumed.add(0)
        lean = rep.passage.lean.strip()
        m = HEADING.match(lean)
        if '\n' in lean or m is None or m.group('level') != '=':
            raise ShareError(f'[[prose]] #{rep.passage.index}: the chapter heading must be '
                             'replaced by one chapter heading (`= …`)')
        if rep.last != 0:
            raise ShareError(f'[[prose]] #{rep.passage.index}: replaces more than the chapter '
                             'heading')
        own = f'{self.target.vol}-{self.target.name}'
        if m.group('label') and m.group('label') != own:
            raise ShareError(f'[[prose]] #{rep.passage.index}: the chapter heading carries '
                             f'<{m.group("label")}>; the Lean edition\'s is <{own}> (leave the '
                             'label out)')
        self.passages[(rep.passage.kind, rep.passage.index)] = ()
        self.title_token = [Token(TITLE_TOKEN, self.coq.title, m.group('text'), False, False,
                                  None)]
        self.total += len(self.coq.title)
        return f'#t({typst_str(TITLE_TOKEN)})[{self.coq.title}]'

    def own_labels(self) -> tuple[str, ...]:
        """The labels the Lean side defines: the chapter's, its headings',
        its anchors', and those the Lean texts of passages set."""
        out = {self.ids_lean[self.coq.name], *self.lean_heading_labels.values()}
        out |= {v for k, v in self.ids_lean.items() if k in self.anchor_keys}
        for rep in self.replaced.values():
            if rep.first in self.lean_heading_labels:
                continue
            out |= {m.group('label') for m in LEAN_HEADING_LABEL.finditer(rep.lean)}
            out |= {m.group('label') for m in ANCHOR.finditer(rep.lean)}
        return tuple(sorted(out))

    def write(self) -> Shared:
        self.coq_parts.append(('//', self.coq.name))
        self.lean_parts.append(('//', self.coq.name))
        self.consumed: set[int] = set()
        title = self.title()
        body = self.walk(1, len(self.coq.units))
        lost = sorted(set(self.replaced) - self.consumed)
        if lost:
            raise ShareError('passages that found no place in the shared text: ' + ', '.join(
                f'[[{self.replaced[k].passage.kind}]] #{self.replaced[k].passage.index} '
                f'({self.coq.where(k)})' for k in lost))
        for keep in self.prose.keeps:
            if self.prose.kept[keep.index] != 1:
                raise ShareError(f'[[{KEEP_NAME}]] #{keep.index}: the excerpt '
                                 f'{keep.excerpt[:60]!r} found {self.prose.kept[keep.index]} '
                                 'time(s) in the shared prose (it must be once, outside the '
                                 'passages the Lean edition says otherwise)')
        while body and not body[-1].strip():
            body.pop()
        if self.unlinked:
            self.coq_parts += [('//', LINKS_COQ), *self.unlinked]
            self.lean_parts += [('//', LINKS_PENDING)] + [
                (name, 'body => body') for name, _ in self.unlinked]
        used = [t for t in self.tokens if t.key in self.prose.used] + self.title_token
        unused = [t.key for t in self.tokens if t.key not in self.prose.used]
        self.notes += [f'token {key!r} is not used in the shared prose' for key in unused]
        return Shared(
            common=common_file(self.coq, self.fn, title, body),
            coq_side=coq_file(self.coq, self.fn, self.ids_coq, self.coq_parts),
            lean_side=lean_file(self.coq, self.fn, self.ids_lean, used, self.lean_parts),
            parts=sum(1 for n, _ in self.coq_parts if n != '//'),
            tokens_used=[t.key for t in used],
            tokens_unused=unused,
            langname=self.prose.langname,
            prose_total=self.total,
            prose_shared=self.shared,
            notes=self.notes,
            own_labels=self.own_labels(),
            passages=dict(self.passages),
        )


def share(coq_text: str, coq_path: str, side: dict, items: list[LeanItem], target: Target,
          lang_name: str) -> Shared:
    """The shared text and both sides (see the module's docstring)."""
    coq = Coq(coq_text, coq_path)
    stem = Path(coq_path).stem
    if not stem.isidentifier():
        raise ShareError(f'{coq_path}: {stem!r} cannot name the shared function')
    out = Writer(coq, side, items, target, lang_name, function_name(stem)).write()
    chapter = f'{target.vol}-{target.name}'
    foreign = [x for x in out.own_labels if x != chapter and not x.startswith(chapter + '-')]
    taken = [x for x in out.own_labels if x in target.labels]
    if foreign or taken:
        raise ShareError('the Lean side\'s labels must be the Lean chapter\'s (<' + chapter
                         + '…>, after its Lean volume) and new in the Lean edition:\n  '
                         + '\n  '.join([f'<{x}>: not <{chapter}…>' for x in foreign]
                                        + [f'<{x}>: the Lean edition has it already'
                                           for x in taken]))
    own = {a or b for a, b in DEFINED.findall(out.lean_side)}
    missing = sorted({m.group('label') for m in LEAN_LINK.finditer(out.lean_side)}
                     - target.labels - own)
    if missing:
        raise ShareError('the Lean side links to labels the Lean edition does not have yet '
                         '(they resolve once those chapters are in the book; integrate them '
                         'first or change the link):\n  '
                         + '\n  '.join(f'<{x}>' for x in missing))
    return out


# ── values and files ─────────────────────────────────────────────────────────

def flush(text: str) -> str:
    """A paragraph's lines without their indentation (inside a list item)."""
    return '\n'.join(x.strip() for x in text.strip('\n').split('\n'))


def coq_value(text: str, blocks: int) -> str:
    """A Coq part: one block as written (`linked(3)[…]` or a fence), else
    the lines in a content block."""
    if blocks <= 1 and not text.startswith((' ', '\t')):
        if re.match(r'#linked\(\w+\)\[`{3,}', text) and text.endswith(']'):
            return text[1:]
        if text.startswith('```'):
            return text
    return '[\n' + text + '\n]'


def lean_element(it: LeanItem, markup: bool) -> str:
    h = '#' if markup else ''
    if it.kind == 'output':
        return f'{h}output(severity: {typst_str(it.severity)}, {raw(it.text)})'
    block = raw(it.text, 'lean')
    if it.hidden:
        return f'{h}hidden-code({block})'
    if it.role:
        args = typst_str(it.role) + (f', expect: {typst_str(it.expect)}' if it.expect else '')
        return f'{h}code-role({args})[{block}]'
    return block


def lean_value(items: list[LeanItem]) -> str:
    if not items:
        return 'none'
    if len(items) == 1 and items[0].kind == 'code' and not items[0].hidden:
        return lean_element(items[0], markup=False)
    return '[\n' + '\n\n'.join(lean_element(it, markup=True) for it in items) + '\n]'


def dict_lines(name: str, entries: list[tuple[str, str]]) -> list[str]:
    if not any(k != '//' for k, _ in entries):
        return [f'#let {name} = (:)']
    return [f'#let {name} = ('] + \
        [f'  // {v}' if k == '//' else f'  {typst_str(k)}: {v},' for k, v in entries] + [')']


def common_file(coq: Coq, fn: str, title: str, body: list[str]) -> str:
    return '\n'.join([
        f'// {coq.title}: 여러 판이 함께 쓰는 본문. 판마다 이 함수를 부르는 장 파일이 있습니다:',
        f'// coq/{coq.path}, lean/<권>/{Path(coq.path).name}.',
        '// 판이 제 것을 넣는 자리: #id("…")는 그 판의 레이블, #t[…]는 그 판이 달리 쓰는 인라인 코드,',
        '// #part("…")는 그 판만의 블록 (typst/README.md의 "공유 원고").',
        '#import "/lib/sf.typ": *',
        '',
        f'#let {fn}(id, t, part) = [',
        f'= {title}',
        f'#id({typst_str(coq.name)})',
        *body,
        ']',
    ]) + '\n'


def side_comment(coq: Coq, tokens: bool) -> list[str]:
    what = '이 판이 달리 쓰는 인라인 코드(tokens), ' if tokens else ''
    return [f'// {coq.title}: 이 판의 몫. 본문은 /common/{coq.path}에 있고,',
            f'// 이 파일은 이 판의 레이블(ids), {what}이 판만의 블록(parts)을 줍니다',
            '// (typst/README.md의 "공유 원고").']


def coq_file(coq: Coq, fn: str, ids: dict[str, str], parts: list[tuple[str, str]]) -> str:
    header = list(coq.header)
    while header and not header[-1].strip():
        header.pop()
    at = next((i for i, x in enumerate(header) if x.startswith('#import "/lib/sf.typ"')), None)
    if at is None:
        raise ShareError(f'{coq.path}: no `#import "/lib/sf.typ"` line before the chapter')
    header.insert(at + 1, f'#import "/common/{coq.path}": {fn}')
    return '\n'.join([
        *side_comment(coq, tokens=False),
        *header,
        '',
        *dict_lines('ids', [(k, f'<{v}>') for k, v in ids.items()]),
        '',
        *dict_lines('parts', parts),
        '',
        f'#{fn}(..side(ids, parts))',
    ]) + '\n'


def lean_file(coq: Coq, fn: str, ids: dict[str, str], tokens: list[Token],
              parts: list[tuple[str, str]]) -> str:
    entries = [(t.key, f'(body: [{t.lean}], batchim: {str(t.batchim).lower()}'
                + (', rieul: true' if t.rieul else '') + ')') for t in tokens]
    return '\n'.join([
        *side_comment(coq, tokens=True),
        '// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의',
        '// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.',
        '#import "/lib/sf.typ": *',
        f'#import "/common/{coq.path}": {fn}',
        '#show: chapter',
        '',
        *dict_lines('ids', [(k, f'<{v}>') for k, v in ids.items()]),
        '',
        *dict_lines('tokens', entries),
        '',
        *dict_lines('parts', parts),
        '',
        f'#{fn}(..side(ids, parts, tokens: tokens))',
    ]) + '\n'

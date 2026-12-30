#!/usr/bin/env python3
"""Checking harness for the Lean code of the Korean Lean edition.

A chapter's code comes from one of two places (lean/PORTING.md, §1):

- the manuscripts: the chapters listed in `typst/lean/<vol>/modules.toml`,
  whose ```lean blocks and checker markers (`#code-role`, `#hidden-code`,
  `#output`; typst/lib/check.typ) are read in reading order by compiling the
  volume with `typst eval` (`extract`);
- staging: `lean/staging/<VOL>/<Chapter>.lean` (+ `.toml`), for a port that
  is not integrated yet.  A staging file wins over the manuscripts.

Either way the chapter is a list of blocks in the source format described in
`lean/PORTING.md` ("Chapter source format").  This tool turns it into a
compilable module under `lean/_gen/` (line for line, so that a diagnostic at
line N of the generated module is about line N of the source), builds it with
Lake, and checks it.

    python3 lean/tools/sfl.py gen [MOD ...]        # sources -> _gen/
    python3 lean/tools/sfl.py check MOD ... | --all [-v] [--messages]
    python3 lean/tools/sfl.py build [TARGET ...]   # gen all, then `lake build`
    python3 lean/tools/sfl.py blocks MOD           # the blocks of a chapter
    python3 lean/tools/sfl.py extract [MOD ...] [--out DIR]   # from typst/lean/
    python3 lean/tools/sfl.py coq lf/maps.typ      # Coq blocks + inline code
    python3 lean/tools/sfl.py lock MOD ...         # record a chapter's state
    python3 lean/tools/sfl.py typst [lf hl ts]     # compare staging with typst/lean/

`check` compiles with `lake env lean` (writes no build artifacts, safe to run
in parallel); `build` writes `.olean`s (see PORTING.md, "Parallel work").
`check` also takes a staged chapter of prose only (a side file with no
`.lean`), whose entries it checks against the Coq chapter; `--messages`
shows what Lean says in each `error` block.
"""
from __future__ import annotations

import argparse
import collections
import dataclasses
import functools
import json
import os
import pathlib
import re
import subprocess
import sys
import tomllib

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import typblocks  # noqa: E402

LEAN_DIR = pathlib.Path(__file__).resolve().parent.parent
REPO = LEAN_DIR.parent
STAGING = LEAN_DIR / 'staging'
SUPPORT = LEAN_DIR / 'support'
GEN = LEAN_DIR / '_gen'
LOCK = LEAN_DIR / 'base.lock.json'
TYPST = REPO / 'typst'
TYPST_COQ = TYPST / 'coq'
TYPST_LEAN = TYPST / 'lean'
ELAN_BIN = pathlib.Path.home() / '.elan' / 'bin'
MODULES_FILE = 'modules.toml'     # typst/lean/<vol>/: the volume's chapter table

MARKER = '--@'
WRAPPED_MODES = {
    'error': 'sf_expect_failure_in',
    'experiment': 'sf_experiment',
    'recall': 'sf_recall',
    'recall-strict': 'sf_recall +strictUniverse',
    'recall-source': 'sf_recall_source',
    'recall-statement': 'sf_recall statement',
}
BLANK_COMMENTS = ('--  여기를 채우세요', '-- 여기를 채우세요')
COQ_BLANK = re.compile(
    r'\(\*\s*(?:여기를 채우세요|FILL IN HERE)|_여러분의_정의_|_your_definition_')
SORRY = re.compile(r'(?<![\w.])sorry(?![\w!?])')
SORRY_WARNING = ('declaration uses `sorry`', "declaration uses 'sorry'")
# Numbering of metavariables and universe variables differs between the
# Verso build that rendered the book and a plain `lean` run.
UNSTABLE_NAMES = ((re.compile(r'\?m\.\d+'), '?m._'), (re.compile(r'\?u\.\d+'), '?u._'))
DECLARED = re.compile(r'\b(?:def|theorem|lemma|abbrev|instance|opaque|example)\s+'
                      r'(?:\{[^}]*\}\s*)?([^\s(:{\[]+)')
VOLUMES = ('lf', 'plf', 'vfa', 'qc', 'slf', 'secf')
TYPST_INPUTS = ('--input', 'sf-lang=lean', '--input', 'sf-edition=/lean',
                '--input', 'sf-fonts=macos')
TYPST_QUERY = ('query(selector(heading.where(level: 1)).or(raw.where(block: true, '
               'lang: "lean"))).map(e => if e.func() == heading '
               '{ (chapter: if e.has("label") { str(e.label) } else { "" }) } '
               'else { (code: e.text) })')
# The extraction: chapter headings, shown ```lean blocks and the checker's
# markers (metadata whose value has the key `sf-code`), in reading order.
EXTRACT_QUERY = ('query(selector(heading.where(level: 1)).or(raw.where(block: true, '
                 'lang: "lean")).or(metadata)).filter(e => e.func() != metadata or '
                 '(type(e.value) == dictionary and "sf-code" in e.value)).map(e => '
                 'if e.func() == heading { (chapter: if e.has("label") { str(e.label) } '
                 'else { "" }) } else if e.func() == raw { (code: e.text) } '
                 'else { (mark: e.value) })')
SEVERITIES = {'information': 'info', 'warning': 'warning', 'error': 'error'}
# What the axiom probe prints: `AXIOMS [a, b]`, which Lean wraps over several
# lines when the list is long, or `AXIOMS ?` when the module is not loaded.
AXIOM_LIST = re.compile(r'AXIOMS (#?\[.*?\]|\?)', re.S)


# ── chapter source model ─────────────────────────────────────────────────────

@dataclasses.dataclass
class Block:
    kind: str                     # 'block' | 'output' | 'drop'
    key: str
    attrs: dict[str, str]         # flag -> '' ; name -> value
    line: int                     # 1-based line of the marker
    body: list[str]

    @property
    def flags(self) -> set[str]:
        return {k for k, v in self.attrs.items() if v == ''}

    @property
    def end_line(self) -> int:
        return self.line + len(self.body)

    @property
    def mode(self) -> str:
        for m in ('recall-statement', 'recall-source', 'recall-strict', 'recall'):
            if m in self.flags:
                return m
        for m in ('display', 'error', 'experiment'):
            if m in self.flags:
                return m
        return 'unsaved' if 'unsaved' in self.flags else 'code'

    @property
    def rendered(self) -> bool:
        """Shown in the book (a ```lean block of the manuscript)."""
        return self.kind == 'block' and 'hidden' not in self.flags

    @property
    def text(self) -> str:
        return '\n'.join(self.body)


@dataclasses.dataclass
class Chapter:
    module: str
    path: pathlib.Path            # the staging file, or the manuscript file
    header: dict[str, str]
    header_lines: list[str]
    blocks: list[Block]
    origin: str = 'staging'       # 'staging' | 'manuscript'

    @property
    def ref_path(self) -> pathlib.Path:
        """The file whose line N is line N of the module: the staging file,
        or for a manuscript chapter the generated module itself."""
        return self.path if self.origin == 'staging' else self.gen_file

    @property
    def imports(self) -> list[str]:
        return self.header.get('import', '').split()

    @property
    def is_port(self) -> bool:
        return 'coq' in self.header

    @property
    def gen_file(self) -> pathlib.Path:
        return GEN / (self.module.replace('.', '/') + '.lean')

    @property
    def side_file(self) -> pathlib.Path:
        return self.path.with_suffix('.toml')


ATTR = re.compile(r'(\S+?)=("[^"]*"|\S+)|(\S+)')


def parse_attrs(text: str) -> dict[str, str]:
    out: dict[str, str] = {}
    for m in ATTR.finditer(text):
        if m.group(3):
            out[m.group(3)] = ''
        else:
            v = m.group(2)
            out[m.group(1)] = v[1:-1] if v.startswith('"') else v
    return out


def parse_chapter(path: pathlib.Path) -> Chapter:
    return parse_text(path.read_text(), path)


def parse_text(text: str, path: pathlib.Path, origin: str = 'staging') -> Chapter:
    lines = text.split('\n')
    if lines and lines[-1] == '':
        lines.pop()
    header: dict[str, str] = {}
    header_lines: list[str] = []
    blocks: list[Block] = []
    cur: Block | None = None
    for i, line in enumerate(lines, start=1):
        if line.startswith(MARKER + ' '):
            word, _, rest = line[len(MARKER) + 1:].partition(' ')
            if word in ('block', 'output', 'drop'):
                key, _, attrs = rest.partition(' ')
                cur = Block(word, key, parse_attrs(attrs), i, [])
                blocks.append(cur)
                continue
            if cur is None:
                header[word] = rest.strip()
                header_lines.append(line)
                continue
            raise SystemExit(f'{path}:{i}: unknown marker `{line}`')
        if cur is None:
            if line.strip():
                raise SystemExit(f'{path}:{i}: text before the first block')
            header_lines.append(line)
            continue
        cur.body.append(line)
    module = header.get('chapter') or raise_(f'{path}: missing `--@ chapter`')
    keys = [b.key for b in blocks]
    dup = {k for k in keys if keys.count(k) > 1}
    if dup:
        raise SystemExit(f'{path}: duplicate block keys {sorted(dup)}')
    return Chapter(module, path, header, header_lines, blocks, origin)


def raise_(msg: str):
    raise SystemExit(msg)


def all_chapters() -> dict[str, Chapter]:
    """Every chapter: the manuscripts' and the staged ones (staging wins)."""
    out = {mod: manuscript_chapter(mod) for vol in manuscript_volumes()
           for mod in volume_table(vol)}
    for ch in (parse_chapter(p) for p in sorted(STAGING.glob('*/*.lean'))):
        out[ch.module] = ch
    return out


def chapter_path(module: str) -> pathlib.Path:
    vol, _, name = module.partition('.')
    return STAGING / vol / f'{name}.lean'


def find_chapter(mod: str, required: bool) -> Chapter | None:
    """A chapter from staging if it is staged, else from the manuscripts.
    An imported chapter whose volume does not compile right now is left as
    it is in `_gen/` (with a warning), so that another chapter's build does
    not fail because someone is editing a manuscript."""
    path = chapter_path(mod)
    if path.exists():
        return parse_chapter(path)
    vol = mod.partition('.')[0].lower()
    if mod in volume_table(vol):
        try:
            return manuscript_chapter(mod)
        except ExtractError as e:
            gen_file = GEN / (mod.replace('.', '/') + '.lean')
            if required or not gen_file.exists():
                raise SystemExit(str(e))
            sys.stderr.write(f'warning: {e}\nwarning: keeping {gen_file.relative_to(REPO)} '
                             'as it is\n')
            return None
    if required:
        raise SystemExit(f'unknown chapter {mod} (no {path.relative_to(REPO)}, and not '
                         f'in typst/lean/{vol}/{MODULES_FILE})')
    return None


def load(modules: tuple[str, ...], imports: bool = False) -> dict[str, Chapter]:
    """Parse only the named chapters (and, with `imports`, the chapters they
    import transitively), so that other agents' files never get in the way."""
    out: dict[str, Chapter] = {}
    todo = list(modules)
    while todo:
        mod = todo.pop()
        if mod in out:
            continue
        ch = find_chapter(mod, required=mod in modules)
        if ch is None:
            continue
        out[mod] = ch
        if imports:
            todo.extend(ch.imports)
    return out


# ── the manuscripts as chapter sources ───────────────────────────────────────

class ExtractError(Exception):
    pass


def manuscript_volumes(root: pathlib.Path = TYPST) -> list[str]:
    """The Lean volumes with a chapter table (`typst/lean/<vol>/modules.toml`)."""
    return sorted(p.parent.name for p in (root / 'lean').glob(f'*/{MODULES_FILE}'))


@functools.cache
def volume_table(vol: str, root: pathlib.Path = TYPST) -> dict[str, dict]:
    """The chapters of a volume's table, by module (`LF.Basics`), in order."""
    path = root / 'lean' / vol / MODULES_FILE
    if not path.exists():
        return {}
    table = tomllib.loads(path.read_text()).get('chapters', {})
    return {f'{vol.upper()}.{name}': entry for name, entry in table.items()}


@functools.cache
def volume_items(vol: str, root: pathlib.Path = TYPST) -> tuple[tuple[str, list[dict]], ...]:
    """The extraction query's items of a volume, by chapter label."""
    r = subprocess.run(['typst', 'eval', '--root', str(root), *TYPST_INPUTS,
                        '--in', str(root / 'lean' / vol / 'main.typ'), EXTRACT_QUERY],
                       capture_output=True, text=True)
    if r.returncode != 0:
        raise ExtractError(f'typst/lean/{vol} does not compile:\n{r.stderr.strip()}')
    out: list[tuple[str, list[dict]]] = []
    for e in json.loads(r.stdout):
        if 'chapter' in e:
            out.append((e['chapter'] or '', []))
        elif out:
            out[-1][1].append(e)
        else:
            raise ExtractError(f'typst/lean/{vol}: code or a marker before the first chapter')
    return tuple(out)


def chapter_source(module: str, entry: dict, items: list[dict], vol: str) -> str:
    """A manuscript chapter in the source format (lean/PORTING.md, §3)."""
    def fail(msg: str):
        raise ExtractError(f'{module} (typst/lean/{vol}/{entry["file"]}): {msg}')
    lines = [f'{MARKER} chapter {module}', f'{MARKER} manuscript {vol}/{entry["file"]}',
             f'{MARKER} import ' + ' '.join(entry.get('imports', []))]
    if entry.get('axioms'):
        lines.append(f'{MARKER} axioms ' + ' '.join(entry['axioms']))
    count = collections.Counter()
    role = None
    last = None
    for e in items:
        mark = e.get('mark')
        kind = 'code' if 'code' in e else mark['sf-code']
        if kind == 'role':
            if role is not None:
                fail(f'#code-role("{role["role"]}") is not followed by its code block')
            role = mark
            continue
        if kind == 'output':
            if last is None:
                fail('an #output with no code block before it')
            count['O'] += 1
            sev = SEVERITIES.get(mark['severity'])
            if sev is None:
                fail(f'unknown output severity {mark["severity"]!r}')
            lines.append(f'{MARKER} output O{count["O"]:03d} of={last} severity={sev}')
            # Lean prints plain spaces; some outputs of the book have no-break
            # spaces between names (from the Verso HTML)
            text = mark['text'].replace('\xa0', ' ')
        elif kind == 'hidden':
            if mark.get('lang') not in ('lean', 'lean4'):
                fail(f'#hidden-code of language {mark.get("lang")!r}')
            count['H'] += 1
            last = f'H{count["H"]:03d}'
            lines.append(f'{MARKER} block {last} hidden')
            text = mark['text']
        elif kind == 'code':
            text = e['code']
            count['L'] += 1
            last = f'L{count["L"]:03d}'
            attrs = ''
            if role is not None:
                if role['text'] != text:
                    fail(f'#code-role("{role["role"]}") is not right before its block {last}')
                attrs = ' ' + role['role']
                if role.get('expect'):
                    if '"' in role['expect']:
                        fail(f'{last}: `expect` may not contain a double quote')
                    attrs += f' expect="{role["expect"]}"'
                role = None
            lines.append(f'{MARKER} block {last}{attrs}')
        else:
            fail(f'unknown marker {mark!r}')
        if any(x.startswith(MARKER + ' ') for x in text.split('\n')):
            fail(f'{last}: a line of the code starts with `{MARKER} `')
        lines.extend(text.split('\n'))
    if role is not None:
        fail(f'#code-role("{role["role"]}") at the end of the chapter, with no block')
    return '\n'.join(lines) + '\n'


@functools.cache
def volume_sources(vol: str, root: pathlib.Path = TYPST) -> dict[str, str]:
    """The source text of every chapter of a volume's table."""
    table = volume_table(vol, root)
    found: dict[str, str] = {}
    for label, items in volume_items(vol, root):
        m = re.fullmatch(rf'<?{vol}-(\w+)>?', label)
        mod = f'{vol.upper()}.{m.group(1)}' if m else None
        if mod not in table:
            if items:
                raise ExtractError(f'typst/lean/{vol}: chapter {label or "(no label)"} has '
                                   f'Lean code but is not in {MODULES_FILE}')
            continue
        found[mod] = chapter_source(mod, table[mod], items, vol)
    missing = [m for m in table if m not in found]
    if missing:
        raise ExtractError(f'typst/lean/{vol}/{MODULES_FILE}: no chapter labelled for {missing}')
    return found


def manuscript_chapter(mod: str, root: pathlib.Path = TYPST) -> Chapter:
    vol = mod.partition('.')[0].lower()
    entry = volume_table(vol, root)[mod]
    return parse_text(volume_sources(vol, root)[mod], root / 'lean' / vol / entry['file'],
                      origin='manuscript')


# ── generation (line for line) ───────────────────────────────────────────────

def indent(line: str) -> str:
    return '  ' + line if line.strip() else ''


def comment(line: str) -> str:
    return '-- ' + line if line.strip() else '--'


def render(ch: Chapter, outputs_for: dict[str, list[Block]]) -> str:
    out: list[str] = []
    has_import = any(x.startswith(MARKER + ' import') for x in ch.header_lines)
    for line in ch.header_lines:
        if line.startswith(MARKER + ' import'):
            out.append(' '.join(['import SFLCompat'] + [f'import {m}' for m in ch.imports]))
        elif line.startswith(MARKER + ' chapter') and not has_import:
            out.append('import SFLCompat  -- ' + line[len(MARKER) + 1:])
        elif line.startswith(MARKER + ' '):
            out.append('-- ' + line[len(MARKER) + 1:])
        else:
            out.append(line)
    for b in ch.blocks:
        mode = b.mode
        if b.kind in ('output', 'drop') or mode == 'display':
            out.append(f'-- {b.kind} {b.key}')
            out.extend(comment(x) for x in b.body)
            continue
        if mode == 'unsaved':
            # shown in the book (quiz solutions, `:::ignore`) but not part of
            # upstream's student file; elaborated in place, as the book does
            out.append(f'-- block {b.key} (not in the student file)')
            out.extend(b.body)
            continue
        if mode in WRAPPED_MODES:
            head = WRAPPED_MODES[mode]
            if mode == 'error' and (outputs_for.get(b.key) or 'expect' in b.attrs):
                head = 'sf_expect_failure_in?'
            out.append(head)
            out.extend(indent(x) for x in b.body)
            continue
        out.append(f'-- block {b.key}')
        out.extend(b.body)
    return '\n'.join(out) + '\n'


def write_if_changed(path: pathlib.Path, text: str) -> None:
    if path.exists() and path.read_text() == text:
        return
    path.parent.mkdir(parents=True, exist_ok=True)
    tmp = path.with_suffix(path.suffix + f'.tmp{os.getpid()}')
    tmp.write_text(text)
    tmp.replace(path)


def outputs_index(ch: Chapter) -> dict[str, list[Block]]:
    idx: dict[str, list[Block]] = {}
    for b in ch.blocks:
        if b.kind == 'output':
            idx.setdefault(b.attrs.get('of', ''), []).append(b)
    return idx


def gen(modules: tuple[str, ...] = (), imports: bool = False) -> dict[str, Chapter]:
    """Write support files and the chapters `modules` (with `imports`, also
    the staged chapters they import; all chapters if `modules` is empty)."""
    for src in sorted(SUPPORT.rglob('*.lean')):
        write_if_changed(GEN / src.relative_to(SUPPORT), src.read_text())
    chapters = load(modules, imports) if modules else all_chapters()
    for ch in chapters.values():
        write_if_changed(ch.gen_file, render(ch, outputs_index(ch)))
    return chapters


# ── compiling ────────────────────────────────────────────────────────────────

def lake(*args: str, capture: bool = False) -> subprocess.CompletedProcess:
    env = dict(os.environ)
    env['PATH'] = f'{ELAN_BIN}{os.pathsep}' + env.get('PATH', '')
    return subprocess.run(['lake', *args], cwd=LEAN_DIR, env=env, text=True,
                          capture_output=capture)


def compile_messages(ch: Chapter) -> tuple[int, list[dict]]:
    return lean_messages(ch.gen_file)


def lean_messages(path: pathlib.Path) -> tuple[int, list[dict]]:
    r = lake('env', 'lean', '--json', str(path), capture=True)
    msgs = []
    for line in r.stdout.splitlines():
        line = line.strip()
        if line.startswith('{'):
            try:
                msgs.append(json.loads(line))
            except json.JSONDecodeError:
                pass
    if r.returncode != 0 and not msgs:
        sys.stderr.write(r.stderr)
    return r.returncode, msgs


def block_at(ch: Chapter, line: int) -> Block | None:
    for b in ch.blocks:
        if b.line <= line <= b.end_line:
            return b
    return None


def message_source(ch: Chapter, m: dict) -> str:
    """The generated text a single-line message range covers ('' otherwise)."""
    pos, end = m.get('pos', {}), m.get('endPos') or {}
    if not end or pos.get('line') != end.get('line'):
        return ''
    lines = ch.gen_file.read_text().split('\n')
    k = pos['line'] - 1
    return lines[k][pos['column']:end['column']] if 0 <= k < len(lines) else ''


# ── checks ───────────────────────────────────────────────────────────────────

def ws(s: str) -> str:
    return ' '.join(s.split())


def stable(s: str) -> str:
    for pat, rep in UNSTABLE_NAMES:
        s = pat.sub(rep, s)
    return ws(s)


def strip_comments(code: str) -> str:
    """Remove Lean comments and string literals (for counting `sorry`)."""
    out, i, depth, n = [], 0, 0, len(code)
    while i < n:
        if depth == 0 and code.startswith('--', i):
            j = code.find('\n', i)
            i = n if j < 0 else j
            continue
        if code.startswith('/-', i):
            depth += 1
            i += 2
            continue
        if depth and code.startswith('-/', i):
            depth -= 1
            i += 2
            continue
        if depth == 0 and code[i] == '"':
            j = i + 1
            while j < n and code[j] != '"':
                j += 2 if code[j] == '\\' else 1
            i = j + 1
            continue
        if depth == 0:
            out.append(code[i])
        i += 1
    return ''.join(out)


def lean_blanks(b: Block) -> int:
    """Blank sites of a block: `sorry` tokens and `--  여기를 채우세요` lines."""
    if b.kind != 'block' or b.mode == 'display':
        return 0
    sorries = len(SORRY.findall(strip_comments(b.text)))
    fills = sum(1 for x in b.body if x.strip() in {c.strip() for c in BLANK_COMMENTS})
    return sorries + fills


def blank_names(ch: Chapter) -> set[str]:
    """Names declared in blocks that contain blanks (last name component)."""
    return {name.rsplit('.', 1)[-1]
            for b in ch.blocks if lean_blanks(b)
            for name in DECLARED.findall(strip_comments(b.text))}


@dataclasses.dataclass
class Report:
    errors: list[str] = dataclasses.field(default_factory=list)
    warnings: list[str] = dataclasses.field(default_factory=list)
    notes: list[str] = dataclasses.field(default_factory=list)


def load_lock() -> dict:
    return json.loads(LOCK.read_text()) if LOCK.exists() else {}


def warning_text(m: dict) -> str:
    return stable(m.get('data', '').split('\n')[0])


DECL_START = re.compile(r'^(?:@\[[^\]]*\]\s*)?(?:(?:private|protected|noncomputable|partial|'
                        r'scoped|local)\s+)*(?:theorem|lemma|def|example|instance|abbrev|'
                        r'inductive|structure|class|axiom|opaque|namespace|section|end|open|'
                        r'variable|set_option|#\w+|macro|syntax|notation|attribute)\b')


def declaration_blocks(ch: Chapter, b: Block) -> list[Block]:
    """`b` and the code blocks after it that continue the same declaration
    (a proof split by prose): blocks whose first code line does not start a
    new command at column 0."""
    out = [b]
    rest = ch.blocks[ch.blocks.index(b) + 1:]
    for x in rest:
        if x.kind == 'output':
            continue
        if x.kind != 'block' or x.mode in WRAPPED_MODES or x.mode == 'display':
            break
        first = next((ln for ln in x.body if ln.strip() and not ln.lstrip().startswith('--')), '')
        if not first or DECL_START.match(first):
            break
        out.append(x)
    return out


def check_messages(ch: Chapter, code: int, msgs: list[dict], rep: Report) -> None:
    locked = load_lock().get(ch.module)
    allowed = collections.Counter(
        (k, w) for k, ws_ in (locked or {}).get('warnings', {}).items() for w in ws_)
    inherited = blank_names(ch)
    for m in msgs:
        line = m.get('pos', {}).get('line', 0)
        b = block_at(ch, line)
        key = b.key if b else '(header)'
        where = f'{ch.ref_path.relative_to(REPO)}:{line} [{key}]'
        text = m.get('data', '').strip()
        sev = m.get('severity')
        if sev == 'error':
            rep.errors.append(f'{where}: {text}')
        elif sev == 'warning' and text in SORRY_WARNING:
            if b is not None and any(lean_blanks(x) for x in declaration_blocks(ch, b)):
                continue
            src = message_source(ch, m).rsplit('.', 1)[-1]
            if src and src in inherited:
                rep.notes.append(f'{where}: `sorry` reached through `{src}` '
                                 '(defined with a blank; equation lemmas)')
            else:
                rep.errors.append(f'{where}: `sorry` outside a blank site')
        elif sev == 'warning':
            w = warning_text(m)
            if allowed[(key, w)] > 0:
                allowed[(key, w)] -= 1
                rep.notes.append(f'{where}: locked upstream warning: {w[:100]}')
            elif b is not None and any(s and s in text for s in
                                       b.attrs.get('allow-warning', '').split('|')):
                rep.notes.append(f'{where}: allowed warning: {w[:100]}')
            else:
                rep.errors.append(f'{where}: warning: {text}')
    if code != 0 and not rep.errors:
        rep.errors.append(f'lean exited with {code}')


def check_base_blanks(ch: Chapter, rep: Report) -> None:
    """A base chapter keeps upstream's blank sites, block by block."""
    locked = load_lock().get(ch.module)
    if locked is None:
        if not ch.is_port:
            rep.errors.append('not a port (`--@ coq`) and not in base.lock.json')
        return
    want = locked.get('blanks', {})
    have = {b.key: lean_blanks(b) for b in ch.blocks if lean_blanks(b)}
    for k in sorted(set(want) | set(have)):
        if want.get(k, 0) != have.get(k, 0):
            rep.errors.append(f'{k}: {have.get(k, 0)} blank site(s), '
                              f'upstream has {want.get(k, 0)} (base.lock.json)')


def check_outputs(ch: Chapter, msgs: list[dict], rep: Report) -> None:
    by_block: dict[str, list[dict]] = {}
    for m in msgs:
        b = block_at(ch, m.get('pos', {}).get('line', 0))
        if b:
            by_block.setdefault(b.key, []).append(m)
    for b in ch.blocks:
        if b.kind != 'output':
            continue
        target = b.attrs.get('of', '')
        expected = stable(b.text)
        got = [stable(m.get('data', '')) for m in by_block.get(target, [])]
        if expected not in got and not any(expected == g.split(' ', 1)[-1] for g in got):
            near = min(got, key=lambda g: abs(len(g) - len(expected)), default='(no message)')
            rep.errors.append(f'output {b.key} of {target}: expected message not produced.\n'
                              f'    expected: {expected[:300]}\n    closest:  {near[:300]}')


def check_expect(ch: Chapter, msgs: list[dict], rep: Report) -> None:
    """`expect="substring"` on an error block: the failure must say so."""
    for b in ch.blocks:
        if 'expect' not in b.attrs:
            continue
        texts = [m.get('data', '') for m in msgs
                 if (blk := block_at(ch, m.get('pos', {}).get('line', 0))) and blk.key == b.key]
        if not any(b.attrs['expect'] in x for x in texts):
            rep.errors.append(f'{b.key}: no message contains {b.attrs["expect"]!r}')


def probed_axioms(stdout: str) -> list[str] | None:
    """The axiom names in the probe's output (None: the probe found no
    module, or did not run)."""
    m = AXIOM_LIST.search(stdout)
    if not m or m.group(1) == '?':
        return None
    return [x.strip() for x in m.group(1).lstrip('#')[1:-1].split(',') if x.strip()]


def check_axioms(ch: Chapter, rep: Report) -> None:
    allowed = set(ch.header.get('axioms', '').split())
    probe = GEN / '.probe' / f'Probe{os.getpid()}.lean'
    probe.parent.mkdir(parents=True, exist_ok=True)
    probe.write_text(
        f'import {ch.module}\n'
        '#eval show Lean.Elab.Command.CommandElabM Unit from do\n'
        '  let env ← Lean.getEnv\n'
        f'  let some idx := env.getModuleIdx? `{ch.module} | Lean.logInfo "AXIOMS ?"\n'
        '  let mut out := #[]\n'
        '  for (n, ci) in env.constants.toList do\n'
        '    if env.getModuleIdxFor? n == some idx then\n'
        '      if let .axiomInfo _ := ci then out := out.push n\n'
        '  Lean.logInfo m!"AXIOMS {out}"\n')
    try:
        r = lake('env', 'lean', str(probe), capture=True)
    finally:
        probe.unlink(missing_ok=True)
    olean = LEAN_DIR / '.lake' / 'build' / 'lib' / 'lean' / (ch.module.replace('.', '/') + '.olean')
    # An older .olean is still current when Lake finds the module's source
    # hash unchanged (the file was rewritten with the same text).
    if olean.exists() and olean.stat().st_mtime < ch.gen_file.stat().st_mtime \
            and lake('build', '--no-build', ch.module, capture=True).returncode != 0:
        rep.warnings.append(f'axiom check ran on a stale build of {ch.module} '
                            f'(run `sfl.py build {ch.module}`)')
    names = probed_axioms(r.stdout)
    if names is None:
        rep.warnings.append('axiom check skipped: module not built '
                            f'(run `sfl.py build {ch.module}`)')
        return
    bad = [n for n in names if n not in allowed]
    if bad:
        rep.errors.append(f'declares axioms not listed in `--@ axioms`: {bad}')
    elif names:
        rep.notes.append(f'declares axioms {names} (listed)')


# ── ports: correspondence with the Coq chapter ───────────────────────────────

def coq_manuscript(ch: Chapter) -> tuple[str, list[dict]]:
    text = (TYPST_COQ / ch.header['coq']).read_text()
    return text, [b for b in typblocks.blocks(text) if b['lang'] in ('coq', 'rocq')]


def adjacent(text: str, a: dict, b: dict) -> bool:
    """No prose between two Coq blocks."""
    between = text.split('\n')[a['end']:b['line'] - 1]
    return not any(x.strip() for x in between)


def parse_coq_refs(v: str) -> list[int]:
    if not v or v == '-':
        return []
    out = []
    for part in v.split(','):
        if '-' in part:
            a, b = part.split('-')
            out.extend(range(int(a), int(b) + 1))
        else:
            out.append(int(part))
    return out


def check_port_map(ch: Chapter, rep: Report) -> None:
    """Every Coq block accounted for, in order; Lean blocks that stand for
    several Coq blocks only across blocks with no prose between them; blank
    sites matching group by group."""
    if not ch.is_port:
        return
    text, cblocks = coq_manuscript(ch)
    seen: set[int] = set()
    last = 0
    for b in ch.blocks:
        if b.kind == 'output':
            continue
        if 'coq' not in b.attrs:
            rep.errors.append(f'{b.key}: no `coq=` attribute (use coq=- for an added block)')
            continue
        refs = parse_coq_refs(b.attrs['coq'])
        if b.kind == 'drop' and not b.attrs.get('reason'):
            rep.errors.append(f'{b.key}: `drop` needs reason="…"')
        if b.kind == 'block' and not refs and not b.attrs.get('reason'):
            rep.errors.append(f'{b.key}: added block (coq=-) needs reason="…"')
        for r in refs:
            if not 1 <= r <= len(cblocks):
                rep.errors.append(f'{b.key}: coq={r} out of range (1..{len(cblocks)})')
                continue
            if r < last:
                rep.errors.append(f'{b.key}: coq={r} out of order (after {last})')
            last = max(last, r)
            seen.add(r)
        for x, y in zip(refs, refs[1:]):
            if 1 <= x < y <= len(cblocks) and not all(
                    adjacent(text, cblocks[k - 1], cblocks[k]) for k in range(x, y)):
                rep.errors.append(f'{b.key}: coq={b.attrs["coq"]} spans prose between Coq '
                                  f'blocks {x} and {y}; split the Lean block')
    missing = [i for i in range(1, len(cblocks) + 1) if i not in seen]
    if missing:
        rep.errors.append(f'Coq blocks not accounted for: {missing}')
    check_port_blanks(ch, cblocks, rep)
    check_side_file(ch, text, cblocks, rep)


def check_port_blanks(ch: Chapter, cblocks: list[dict], rep: Report) -> None:
    groups: list[tuple[set[int], set[str]]] = []
    moved: dict[str, set[int]] = {}
    for b in ch.blocks:
        if b.kind != 'drop':
            continue
        refs = [r for r in parse_coq_refs(b.attrs.get('coq', '')) if r <= len(cblocks)]
        n = sum(len(COQ_BLANK.findall(cblocks[r - 1]['code'])) for r in refs)
        if n and 'blanks-to' not in b.attrs:
            rep.errors.append(f'{b.key}: drops Coq block(s) {refs} with {n} blank(s); '
                              'say where they went with blanks-to=<Lean block key>')
        elif 'blanks-to' in b.attrs:
            moved.setdefault(b.attrs['blanks-to'], set()).update(refs)
    for b in ch.blocks:
        if b.kind != 'block' or 'coq' not in b.attrs:
            continue
        rs = set(parse_coq_refs(b.attrs['coq'])) | moved.get(b.key, set())
        keys = {b.key}
        if rs:
            for g in [g for g in groups if g[0] & rs]:
                groups.remove(g)
                rs |= g[0]
                keys |= g[1]
        groups.append((rs, keys))
    by_key = {b.key: b for b in ch.blocks}
    total_c = total_l = 0
    for rs, keys in sorted(groups, key=lambda g: min(g[0]) if g[0] else 0):
        lb = sum(lean_blanks(by_key[k]) for k in keys)
        if not rs:
            if lb:
                rep.errors.append(f'{sorted(keys)}: added block(s) contain {lb} blank(s)')
            continue
        cb = sum(len(COQ_BLANK.findall(cblocks[r - 1]['code']))
                 for r in rs if r <= len(cblocks))
        total_c += cb
        total_l += lb
        if cb == lb:
            continue
        declared = [by_key[k] for k in keys if 'blanks' in by_key[k].attrs]
        if declared and sum(int(d.attrs['blanks']) for d in declared) == lb \
                and all(d.attrs.get('reason') for d in declared):
            rep.notes.append(f'coq {sorted(rs)} -> {sorted(keys)}: {cb} Coq blank(s), '
                             f'{lb} Lean blank(s) (declared with blanks=, reason given)')
        else:
            rep.errors.append(f'coq {sorted(rs)} -> {sorted(keys)}: {cb} Coq blank(s) but '
                              f'{lb} Lean blank(s) (sorry / `--  여기를 채우세요`)')
    rep.notes.append(f'blank sites: Coq {total_c}, Lean {total_l}')


TOKEN_RUN = 12    # a token's body spans at most this many inline code spans


def token_candidates(prose: str) -> set[str]:
    """Plain texts a `#t[…]` body can have: from the start of an inline code
    span to the end of the same or a later span in the same paragraph, with
    the backticks removed and runs of spaces made one."""
    spans = [m.span() for m in typblocks.INLINE_CODE.finditer(prose)]
    out: set[str] = set()
    for i, (a, _) in enumerate(spans):
        for _, b in spans[i:i + TOKEN_RUN]:
            piece = prose[a:b]
            if '\n\n' in piece:
                break
            out.add(' '.join(piece.replace('`', '').split()))
    return out


def check_side_file(ch: Chapter, text: str, cblocks: list[dict], rep: Report) -> None:
    if not ch.side_file.exists():
        rep.errors.append(f'missing side file {ch.side_file.relative_to(REPO)}')
        return
    check_side(tomllib.loads(ch.side_file.read_text()), text, cblocks, rep, ch)


def paragraph_at(prose: str, line: int) -> tuple[int, str]:
    """The paragraph of the prose (blocks blanked) that holds a line (1-based):
    its first line and its text; a heading line is a paragraph of its own."""
    lines = prose.split('\n')
    k = line - 1
    if not 0 <= k < len(lines) or not lines[k].strip():
        return line, ''
    if lines[k].startswith('='):
        return line, lines[k]
    a = k
    while a > 0 and lines[a - 1].strip() and not lines[a - 1].startswith('='):
        a -= 1
    b = k
    while b + 1 < len(lines) and lines[b + 1].strip() and not lines[b + 1].startswith('='):
        b += 1
    return a + 1, '\n'.join(lines[a:b + 1])


def check_side(side: dict, text: str, cblocks: list[dict], rep: Report,
               ch: Chapter | None = None) -> None:
    """tokens: each key is Coq prose (inline code); prose: each excerpt is in
    the Coq prose exactly once (or once in the paragraph on its `line`),
    between Coq blocks `after` and `after`+1.  `ch` is None for a chapter of
    prose only."""
    prose = typblocks.prose(text)
    candidates = token_candidates(prose)
    for key, v in side.get('tokens', {}).items():
        if not isinstance(v, dict) or 'lean' not in v or 'batchim' not in v:
            rep.errors.append(f'token {key!r}: needs lean = "…" and batchim = true|false')
            continue
        span = v.get('coq', key)
        if ' '.join(span.split()) not in candidates:
            rep.errors.append(f'token {key!r}: {span!r} is not inline code (or a run of '
                              'inline code) of the Coq prose')
        if v.get('at') and prose.count(v['at']) != 1:
            rep.errors.append(f'token {key!r}: `at` excerpt found {prose.count(v["at"])} time(s)')
    starts = [b['line'] for b in cblocks]
    for i, p in enumerate(side.get('prose', []), start=1):
        excerpt, after = p.get('coq', ''), p.get('after', -1)
        if not p.get('note'):
            rep.errors.append(f'prose #{i}: needs note = "…"')
        if p.get('line'):
            # the line tells paragraphs with the same text apart
            line, para = paragraph_at(prose, p['line'])
            if not excerpt or para.count(excerpt) != 1:
                rep.errors.append(f'prose #{i}: the paragraph on line {p["line"]} does not '
                                  'hold the excerpt once')
                continue
        else:
            n = prose.count(excerpt) if excerpt else 0
            if n != 1:
                rep.errors.append(f'prose #{i}: excerpt found {n} time(s) in the Coq prose'
                                  + (' (give a `line` of its paragraph)' if n > 1 else ''))
                continue
            line = prose[:prose.index(excerpt)].count('\n') + 1
        where = sum(1 for s in starts if s < line)
        if where != after:
            rep.errors.append(f'prose #{i}: excerpt follows Coq block {where}, not {after}')
    check_side_fences(side, text, cblocks, rep)
    check_kept_names(side, prose, rep)
    for label, lean in side.get('links', {}).items():
        if f'<{label}>' not in prose:
            rep.errors.append(f'links {label!r}: the Coq prose does not link to <{label}>')
        if lean != '' and not re.fullmatch(r'[a-z]+-[\w-]+', str(lean)):
            rep.errors.append(f'links {label!r}: {lean!r} is not a label (or "": no link '
                              'in the Lean edition)')
    for i, d in enumerate(side.get('deviation', []), start=1):
        n = d.get('coq')
        if type(n) is not int or not 1 <= n <= len(cblocks):
            rep.errors.append(f'deviation #{i}: coq = {n!r} is not a Coq block number '
                              f'(1..{len(cblocks)})')
    headings = [x.replace('\\_', '_') for x in text.split('\n') if '연습문제' in x]
    for name, lean in side.get('exercises', {}).items():
        count = sum(1 for h in headings if f'({name})' in h or f'{name})' in h)
        if not count:
            rep.errors.append(f'exercise {name!r}: no Coq exercise heading names it')
        elif isinstance(lean, list) and len(lean) != count:
            rep.errors.append(f'exercise {name!r}: {len(lean)} name(s) for the {count} '
                              'exercises of that name (one each, in their order)')
    if ch is not None:
        check_exercise_names(ch, side, rep)
    check_heading_labels(side, rep)
    unfinished = sum(1 for kind in ('prose', 'fence') for p in side.get(kind, [])
                     if 'lean' not in p)
    if unfinished:
        rep.notes.append(f'{unfinished} prose passage(s) or fence(s) without a Lean rewrite yet')


def check_exercise_names(ch: Chapter, side: dict, rep: Report) -> None:
    """The book shows an exercise by the Lean name the reader defines or
    proves (§5.9): when the blocks marked `exercise=X` declare one name and
    the box would show another, say so."""
    import shareport
    code: dict[str, list[str]] = {}
    for b in ch.blocks:
        if b.kind == 'block' and b.attrs.get('exercise'):
            code.setdefault(b.attrs['exercise'], []).append(b.text)
    for name, texts in code.items():
        shown = side.get('exercises', {}).get(name, name)
        names = shareport.declarations('\n'.join(texts))
        if isinstance(shown, list):
            continue        # one name per exercise of that name: integration checks each
        if len(names) == 1 and not shareport.names_an_exercise(shown, '\n'.join(texts)):
            rep.warnings.append(f'exercise {name}: the book would show {shown!r}, but its Lean '
                                f'code declares {names[0]}; add [exercises] {name} = '
                                f'"{names[0]}" (PORTING.md §5.9)')


def check_heading_labels(side: dict, rep: Report) -> None:
    """A heading in a passage gets its label from the Lean volume when the
    chapter is integrated (§5.9): a label written there stops integrate.py."""
    import shareport
    for i, p in enumerate(side.get('prose', []), 1):
        for m in shareport.LEAN_HEADING_LABEL.finditer(p.get('lean', '')):
            rep.warnings.append(f'[[prose]] #{i}: the heading carries <{m.group("label")}>; '
                                'leave the label out, the Lean volume gives it one (§5.9)')


def check_kept_names(side: dict, prose: str, rep: Report) -> None:
    """[[keep-name]]: an excerpt of the Coq prose, found once, in which the
    language's name names that language itself (a project done in Rocq), so
    that the shared text keeps it as written in both editions."""
    import shareport
    name = tomllib.loads((TYPST_COQ / 'profile.toml').read_text())['name']
    for i, k in enumerate(side.get(shareport.KEEP_NAME, []), start=1):
        excerpt = k.get('coq', '')
        if not k.get('note'):
            rep.errors.append(f'keep-name #{i}: needs note = "…"')
        n = prose.count(excerpt) if excerpt else 0
        if n != 1:
            rep.errors.append(f'keep-name #{i}: excerpt found {n} time(s) in the Coq prose')
        elif name not in excerpt:
            rep.errors.append(f'keep-name #{i}: the excerpt does not hold {name!r}')


def check_side_fences(side: dict, text: str, cblocks: list[dict], rep: Report) -> None:
    """[[fence]]: a fence of the prose that is not a Coq block (a display,
    a diagram, a shell command), given as Lean wants it.  `coq` is an
    excerpt found once in those fences, `after` the Coq blocks before it,
    `line` (optional) the line its opening backticks are on."""
    fences = [b for b in typblocks.blocks(text) if b['lang'] not in ('coq', 'rocq')]
    starts = [b['line'] for b in cblocks]
    for i, p in enumerate(side.get('fence', []), start=1):
        excerpt = p.get('coq', '')
        if not p.get('note'):
            rep.errors.append(f'fence #{i}: needs note = "…"')
        hits = [b for b in fences if excerpt and excerpt in b['code']]
        if p.get('line'):
            # the line tells fences with the same text apart
            hits = [b for b in hits if b['line'] == p['line']]
            if len(hits) != 1 or hits[0]['code'].count(excerpt) != 1:
                rep.errors.append(f'fence #{i}: the fence that opens on line {p["line"]} does '
                                  'not hold the excerpt once')
                continue
        n = sum(b['code'].count(excerpt) for b in hits) if excerpt else 0
        if n != 1:
            rep.errors.append(f'fence #{i}: excerpt found {n} time(s) in the fences that are '
                              'not Coq blocks (give the `line` its fence opens on)')
            continue
        b = hits[0]
        where = sum(1 for s in starts if s < b['line'])
        if where != p.get('after', -1):
            rep.errors.append(f'fence #{i}: the fence follows Coq block {where}, '
                              f'not {p.get("after")}')


def check_chapter(ch: Chapter, rep: Report) -> None:
    code, msgs = compile_messages(ch)
    check_messages(ch, code, msgs, rep)
    check_base_blanks(ch, rep)
    check_outputs(ch, msgs, rep)
    check_expect(ch, msgs, rep)
    check_port_map(ch, rep)
    check_axioms(ch, rep)


# ── commands ─────────────────────────────────────────────────────────────────

def cmd_gen(args) -> int:
    chapters = gen(tuple(args.modules))
    print(f'generated {len(args.modules) or len(chapters)} chapter module(s) '
          f'into {GEN.relative_to(REPO)}')
    return 0


def cmd_build(args) -> int:
    """Generate what the targets need, then build them.  A chapter module
    target generates that chapter and the staged chapters it imports; a
    library target (`LF`) every chapter of the library; no target, all."""
    if not args.targets:
        gen()
    else:
        mods = tuple(t for t in args.targets if '.' in t)
        libs = {t for t in args.targets if '.' not in t}
        if mods:
            gen(mods, imports=True)
        if libs:
            gen(tuple(m for m in all_chapters() if m.split('.')[0] in libs))
    return lake('build', *args.targets).returncode


def prose_only_side_file(mod: str) -> pathlib.Path | None:
    """The staged side file of a chapter of prose only (no `.lean`)."""
    path = chapter_path(mod)
    side_file = path.with_suffix('.toml')
    return side_file if not path.exists() and side_file.exists() else None


def staged_prose_only() -> list[str]:
    return [f'{p.parent.name}.{p.stem}' for p in sorted(STAGING.glob('*/*.toml'))
            if not p.with_suffix('.lean').exists()]


def check_prose_only(side_file: pathlib.Path, rep: Report) -> None:
    """A chapter of prose only (integrate.py --prose-only): its side file
    names the Coq chapter (`coq = "<vol>/<chapter>.typ"`), and its entries
    are checked against that chapter as a port's are."""
    side = tomllib.loads(side_file.read_text())
    coq = side.get('coq', '')
    if not coq or not (TYPST_COQ / coq).is_file():
        rep.errors.append(f'{side_file.name}: needs coq = "<vol>/<chapter>.typ" '
                          f'(a file of typst/coq/; got {coq!r})')
        return
    text = (TYPST_COQ / coq).read_text()
    check_side(side, text, [b for b in typblocks.blocks(text) if b['lang'] in ('coq', 'rocq')],
               rep)


def error_block_messages(ch: Chapter) -> dict[str, list[dict]]:
    """What Lean says in each `error` block: a copy of the generated module
    in which every `sf_expect_failure_in` reports the errors it catches (as
    infos, like `sf_expect_failure_in?`), compiled on its own."""
    text = re.sub(r'(?m)^sf_expect_failure_in$', 'sf_expect_failure_in?',
                  ch.gen_file.read_text())
    probe = GEN / '.probe' / f'Messages{os.getpid()}.lean'
    probe.parent.mkdir(parents=True, exist_ok=True)
    probe.write_text(text)
    try:
        _, msgs = lean_messages(probe)
    finally:
        probe.unlink(missing_ok=True)
    out: dict[str, list[dict]] = {b.key: [] for b in ch.blocks if b.mode == 'error'}
    for m in msgs:
        b = block_at(ch, m.get('pos', {}).get('line', 0))
        if b is not None and b.key in out:
            out[b.key].append(m)
    return out


def print_error_blocks(ch: Chapter) -> None:
    for key, msgs in error_block_messages(ch).items():
        b = next(x for x in ch.blocks if x.key == key)
        print(f'  error block {key} ({ch.ref_path.relative_to(REPO)}:{b.line}): '
              f'{len(msgs)} message(s)')
        for m in msgs:
            print(f'    [{m.get("severity")}] line {m.get("pos", {}).get("line", 0)}:')
            for x in m.get('data', '').strip().split('\n'):
                print('      ' + x)


def cmd_check(args) -> int:
    prose_only = {mod: f for mod in (staged_prose_only() if args.all else args.modules)
                  if (f := prose_only_side_file(mod))}
    modules = tuple(all_chapters()) if args.all else \
        tuple(m for m in args.modules if m not in prose_only)
    chapters = gen(modules)
    status = 0
    for mod in (*modules, *prose_only):
        rep = Report()
        if mod in prose_only:
            check_prose_only(prose_only[mod], rep)
        else:
            check_chapter(chapters[mod], rep)
        ok = not rep.errors
        print(f'== {mod}: {"OK" if ok else "FAIL"} ({len(rep.errors)} error(s), '
              f'{len(rep.warnings)} warning(s), {len(rep.notes)} note(s))')
        for e in rep.errors:
            print('  error:', e)
        for w in rep.warnings:
            print('  warning:', w)
        shown = [n for n in rep.notes      # the blank count always; the rest with -v
                 if args.verbose or n.startswith('blank sites:')]
        for n in shown:
            print('  note:', n)
        if len(shown) < len(rep.notes):
            print(f'  ({len(rep.notes) - len(shown)} more note(s): -v shows them)')
        if args.messages and mod in chapters:
            print_error_blocks(chapters[mod])
        status |= 0 if ok else 1
    return status


def cmd_blocks(args) -> int:
    ch = load((args.module,))[args.module]
    for b in ch.blocks:
        attrs = ' '.join(k if v == '' else f'{k}={v}' for k, v in b.attrs.items())
        print(f'{b.kind:6} {b.key:8} line {b.line:5}  {len(b.body):4} lines  '
              f'blanks {lean_blanks(b)}  {attrs}')
    return 0


def cmd_extract(args) -> int:
    """The manuscripts' chapters in the source format: a summary, and with
    `--out DIR` the files `DIR/<VOL>/<Chapter>.lean` (for comparisons)."""
    root = pathlib.Path(args.root).resolve()
    vols = sorted({m.partition('.')[0].lower() for m in args.modules}) or manuscript_volumes(root)
    status = 0
    for vol in vols:
        try:
            sources = volume_sources(vol, root)
        except ExtractError as e:
            print(f'error: {e}')
            status = 1
            continue
        for mod, text in sources.items():
            if args.modules and mod not in args.modules:
                continue
            ch = parse_text(text, root / 'lean' / vol / volume_table(vol, root)[mod]['file'],
                            origin='manuscript')
            kinds = collections.Counter(
                'output' if b.kind == 'output' else 'hidden' if 'hidden' in b.flags
                else b.mode for b in ch.blocks)
            print(f'{mod:20} ' + ', '.join(f'{k} {n}' for k, n in sorted(kinds.items())))
            if args.out:
                write_if_changed(pathlib.Path(args.out) / vol.upper() / f'{mod.partition(".")[2]}.lean',
                                 text)
    return status


def cmd_coq(args) -> int:
    """Number the Coq blocks of a Coq chapter as `coq=` refers to them."""
    text = (TYPST_COQ / args.manuscript).read_text()
    if '\n#let parts = (' in text:
        # the Coq side of a shared chapter: its blocks open after a part's key
        import deviations
        for i, (part, f) in enumerate(deviations.coq_blocks(text), start=1):
            first = f.code.strip().split('\n')[0][:60]
            print(f'{i:4} line {f.line:5} blanks {len(COQ_BLANK.findall(f.code))}  '
                  f'part {part!r}  {first}')
        return 0
    cblocks = [b for b in typblocks.blocks(text) if b['lang'] in ('coq', 'rocq')]
    for i, b in enumerate(cblocks, start=1):
        joined = i > 1 and adjacent(text, cblocks[i - 2], b)
        kind = 'code' if b['prefix'] else 'display'
        first = b['code'].strip().split('\n')[0][:70]
        print(f'{i:4} {kind:7} line {b["line"]:5} {"+" if joined else " "} '
              f'blanks {len(COQ_BLANK.findall(b["code"]))}  {first}')
    if args.tokens:
        counts = collections.Counter(typblocks.inline_code(text))
        print('\ninline code in the prose (count):')
        for tok, n in sorted(counts.items(), key=lambda x: (-x[1], x[0])):
            print(f'  {n:3}  {tok}')
    return 0


def cmd_lock(args) -> int:
    lock = load_lock()
    chapters = gen(tuple(args.modules))
    for mod in args.modules:
        ch = chapters[mod]
        _, msgs = compile_messages(ch)
        warnings: dict[str, list[str]] = {}
        for m in msgs:
            if m.get('severity') == 'warning' and m.get('data', '').strip() not in SORRY_WARNING:
                b = block_at(ch, m.get('pos', {}).get('line', 0))
                warnings.setdefault(b.key if b else '(header)', []).append(warning_text(m))
        lock[mod] = {'blanks': {b.key: lean_blanks(b) for b in ch.blocks if lean_blanks(b)},
                     'warnings': warnings}
        print(f'{mod}: {sum(lock[mod]["blanks"].values())} blank site(s), '
              f'{sum(map(len, warnings.values()))} upstream warning(s)')
    LOCK.write_text(json.dumps(dict(sorted(lock.items())), ensure_ascii=False, indent=1) + '\n')
    return 0


def typst_blocks(volume: str, root: pathlib.Path = TYPST) -> dict[str, list[str]]:
    """The ```lean blocks of a Lean-edition volume, by chapter, in reading
    order (`typst eval` over the compiled volume)."""
    r = subprocess.run(['typst', 'eval', '--root', str(root), *TYPST_INPUTS,
                        '--in', str(root / 'lean' / volume / 'main.typ'), TYPST_QUERY],
                       capture_output=True, text=True)
    if r.returncode != 0:
        raise SystemExit(r.stderr)
    out: dict[str, list[str]] = {}
    cur = None
    for e in json.loads(r.stdout):
        if 'chapter' in e:
            m = re.fullmatch(rf'<?{volume}-(\w+)>?', e['chapter'] or '')
            cur = f'{volume.upper()}.{m.group(1)}' if m else None
            if cur:
                out[cur] = []
        elif cur:
            out[cur].append(e['code'])
    return out


def cmd_typst(args) -> int:
    """Compare the rendered blocks of the sources with the manuscripts."""
    chapters = all_chapters()
    status = 0
    report = []
    for vol in args.volumes:
        for mod, codes in typst_blocks(vol, pathlib.Path(args.root).resolve()).items():
            ch = chapters.get(mod)
            if ch is None:
                if codes:
                    print(f'{mod}: {len(codes)} block(s) in typst, no source')
                continue
            mine = [b for b in ch.blocks if b.rendered]
            exact = sum(1 for b, c in zip(mine, codes) if b.text == c)
            loose = [(b.key, c) for b, c in zip(mine, codes)
                     if b.text != c and typblocks.norm(b.text) != typblocks.norm(c)]
            print(f'{mod}: typst {len(codes)}, source {len(mine)}, exact {exact}, '
                  f'differ {len(loose)}')
            status |= int(len(codes) != len(mine))
            report.extend({'chapter': mod, 'key': k, 'typst': c,
                           'source': next(b.text for b in mine if b.key == k)}
                          for k, c in loose)
    if args.json:
        pathlib.Path(args.json).write_text(json.dumps(report, ensure_ascii=False, indent=1))
    return status


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = ap.add_subparsers(dest='cmd', required=True)
    p = sub.add_parser('gen')
    p.add_argument('modules', nargs='*')
    p.set_defaults(fn=cmd_gen)
    p = sub.add_parser('build')
    p.add_argument('targets', nargs='*')
    p.set_defaults(fn=cmd_build)
    p = sub.add_parser('check')
    p.add_argument('modules', nargs='*')
    p.add_argument('--all', action='store_true')
    p.add_argument('-v', '--verbose', action='store_true')
    p.add_argument('--messages', action='store_true',
                   help="also show what Lean says in each `error` block")
    p.set_defaults(fn=cmd_check)
    p = sub.add_parser('blocks')
    p.add_argument('module')
    p.set_defaults(fn=cmd_blocks)
    p = sub.add_parser('extract')
    p.add_argument('modules', nargs='*')
    p.add_argument('--out', help='write DIR/<VOL>/<Chapter>.lean')
    p.add_argument('--root', default=str(TYPST), help='Typst root (default: typst/)')
    p.set_defaults(fn=cmd_extract)
    p = sub.add_parser('coq')
    p.add_argument('manuscript', help='path under typst/coq/, e.g. lf/maps.typ')
    p.add_argument('--tokens', action='store_true')
    p.set_defaults(fn=cmd_coq)
    p = sub.add_parser('lock')
    p.add_argument('modules', nargs='+')
    p.set_defaults(fn=cmd_lock)
    p = sub.add_parser('typst')
    p.add_argument('volumes', nargs='*', default=list(VOLUMES))
    p.add_argument('--json')
    p.add_argument('--root', default=str(TYPST), help='Typst root (default: typst/)')
    p.set_defaults(fn=cmd_typst)
    args = ap.parse_args()
    return args.fn(args)


if __name__ == '__main__':
    sys.exit(main())

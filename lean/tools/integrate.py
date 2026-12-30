#!/usr/bin/env python3
"""Integrate a finished port into the manuscripts (lean/PORTING.md, §5.8).

    python3 lean/tools/integrate.py VFA.Perm [--after FILE | --before FILE] [--dry-run]
    python3 lean/tools/integrate.py VFA.Preface --prose-only     # no Lean code

Takes the port `lean/staging/<VOL>/<Chapter>.lean` (+ `.toml`) and the Coq
chapter it names (`--@ coq lf/rel.typ`), and makes the chapter shared
(`shareport.py`): `typst/common/<vol>/<chapter>.typ` with the Coq prose
written once, the Coq side at its old path, the Lean side
`typst/lean/<lvol>/<chapter>.typ`; it adds the chapter to the Lean volume
(`volume.typ`: after or before FILE, else after the chapter that precedes
it in the Coq volume; `modules.toml`).  Before anything in the repository changes it
checks, on a copy of `typst/`:

1. the port passes `sfl.py check` (staging);
2. the Coq volume's HTML is byte for byte what it was;
3. the Lean edition (all volumes) compiles;
4. the code extracted from the new Lean manuscript is the port's, block by
   block (kinds, roles, `expect`, texts, outputs and what they belong to).

What the manuscripts do not keep of the port (its `[[deviation]]`s, the
notes of its passages, its blocks' `coq=`, `reason=`, `blanks=`, …, its
dropped blocks) goes into its record, `lean/deviations/<vol>/<chapter>.toml`
(`deviations.py`, lean/PORTING.md §5.10), which must resolve against the
new manuscripts too.

Then it installs the files and the record, sets the staging files aside,
builds the module from the manuscript, records it in `lean/base.lock.json`
(blank sites, warnings) and runs `sfl.py check` on it; on failure it puts
everything back.  On success the staging files are deleted (a copy stays
in the work directory it prints; the record is what the repository keeps of
them).  Whatever cannot be done mechanically stops it with a message
(shareport.ShareError) before any change; `--dry-run` stops after the
checks and leaves the texts and the record in the work directory.
"""
from __future__ import annotations

import argparse
import datetime
import json
import re
import shutil
import subprocess
import sys
import tempfile
import tomllib
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import audit  # noqa: E402
import deviations  # noqa: E402
import sfl  # noqa: E402
import shareport  # noqa: E402

SFL = Path(__file__).resolve().parent / 'sfl.py'
INCLUDE = re.compile(r'^#include "(?P<file>[\w-]+\.typ)"\s*$')
LABEL_DEFS = (re.compile(r'^\s*"[^"]*": <(?P<label>[\w-]+)>,\s*$'),
              re.compile(r'^=+ .*<(?P<label>[\w-]+)>\s*$'),
              re.compile(r'#anchor\(<(?P<label>[\w-]+)>\)'),
              # a volume's label, its id (typst/lib/book.typ, `volume`)
              re.compile(r'^\s*id: "(?P<label>[\w]+)",\s*$'))
HTML = ('--features', 'html', '--format', 'html')
CLOSING = ('postscript.typ', 'bib.typ', 'license.typ')   # the chapters that end a volume
SET_ASIDE = '.integrating'


class IntegrateError(Exception):
    pass


def typst_compile(root: Path, edition: str, main: Path, out: Path) -> subprocess.CompletedProcess:
    return subprocess.Popen(
        ['typst', 'compile', '--root', str(root), '--input', f'sf-lang={edition}',
         '--input', f'sf-edition=/{edition}', '--input', 'sf-fonts=macos',
         '--diagnostic-format', 'short', *HTML, str(main), str(out)],
        stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)


def lean_items(ch: sfl.Chapter) -> list[shareport.LeanItem]:
    out = []
    for b in ch.blocks:
        if b.kind == 'drop':
            continue
        text = sfl.typblocks.norm(b.text)
        if b.kind == 'output':
            out.append(shareport.LeanItem('output', b.key, text, of=b.attrs.get('of', ''),
                                          severity=shareport.SEVERITIES[b.attrs['severity']]))
            continue
        mode = b.mode
        out.append(shareport.LeanItem(
            'code', b.key, text, refs=tuple(sfl.parse_coq_refs(b.attrs.get('coq', ''))),
            role='' if mode == 'code' else mode, expect=b.attrs.get('expect', ''),
            hidden='hidden' in b.flags))
    return out


def lean_labels(typst: Path) -> frozenset[str]:
    """Labels the Lean edition defines (ids tables, headings, anchors)."""
    out = set()
    for path in (typst / 'lean').rglob('*.typ'):
        for line in path.read_text().split('\n'):
            for pattern in LABEL_DEFS:
                out.update(m.group('label') for m in pattern.finditer(line))
    return frozenset(out)


def includes(volume: Path) -> list[str]:
    return [m.group('file') for line in volume.read_text().split('\n')
            if (m := INCLUDE.match(line))]


def insert_include(volume_text: str, file: str, place: tuple[str, str]) -> str:
    """The volume with `#include "file"` after or before another file's."""
    side, other = place
    lines = volume_text.split('\n')
    at = next((i for i, x in enumerate(lines) if x.strip() == f'#include "{other}"'), None)
    if at is None:
        raise IntegrateError(f'volume.typ has no `#include "{other}"`')
    at += side == 'after'
    return '\n'.join(lines[:at] + [f'#include "{file}"'] + lines[at:])


def default_place(typst: Path, coq_path: str, lvol: str) -> tuple[str, str]:
    """Where the chapter goes in the Lean volume: after the last chapter
    before it in the Coq volume that the Lean volume has, else before the
    first one after it, else before the closing chapters."""
    cvol, file = coq_path.split('/')
    order = includes(typst / 'coq' / cvol / 'volume.typ')
    have = includes(typst / 'lean' / lvol / 'volume.typ')
    before = [f for f in order[:order.index(file)] if f in have]
    after = [f for f in order[order.index(file) + 1:] if f in have]
    closing = [f for f in have if f in CLOSING]
    if before:
        return 'after', before[-1]
    if after:
        return 'before', after[0]
    if closing:
        return 'before', closing[0]
    raise IntegrateError(f'cannot tell where in typst/lean/{lvol}/volume.typ the chapter goes; '
                         'give --after or --before')


def modules_entry(ch: sfl.Chapter, file: str, coq_path: str) -> str:
    name = ch.module.partition('.')[2]
    lines = [f'[chapters.{name}]', f'file = "{file}"',
             'imports = [' + ', '.join(f'"{m}"' for m in ch.imports) + ']']
    if ch.header.get('axioms'):
        lines.append('axioms = [' + ', '.join(f'"{a}"' for a in ch.header['axioms'].split())
                     + ']')
    lines.append(f'ported-from = "{coq_path}"')
    return '\n'.join(lines) + '\n'


def prose_entry(name: str, file: str, coq_path: str) -> str:
    """A chapter with no Lean code: listed under `prose`, which the harness
    does not read (the license chapter does)."""
    return f'[prose.{name}]\nfile = "{file}"\nported-from = "{coq_path}"\n'


def add_module(table_text: str, entry: str, name: str, order: list[str]) -> str:
    """The table with the entry where its file is in the volume's reading
    order `order` (the table keeps that order)."""
    table = tomllib.loads(table_text)
    if name in table.get('chapters', {}) or name in table.get('prose', {}):
        raise IntegrateError(f'modules.toml already has {name}')
    blocks = re.split(r'(?m)^(?=\[(?:chapters|prose)\.)', table_text)
    head, entries = blocks[0], blocks[1:]
    files = [re.search(r'(?m)^file = "([^"]+)"', e).group(1) for e in entries]
    new = order.index(re.search(r'(?m)^file = "([^"]+)"', entry).group(1))
    at = sum(1 for f in files if f in order and order.index(f) < new)
    entries = [e.rstrip('\n') + '\n\n' for e in entries]
    entries.insert(at, entry + '\n')
    head = head.rstrip('\n') + '\n\n'
    text = (head + ''.join(entries)).rstrip('\n') + '\n'
    tomllib.loads(text)
    return text


def signature(ch: sfl.Chapter) -> list[tuple]:
    """What the manuscript must keep of a chapter: per block, in order."""
    keys = [b.key for b in ch.blocks if b.kind != 'drop']
    out = []
    for b in ch.blocks:
        if b.kind == 'drop':
            continue
        if b.kind == 'output':
            out.append(('output', keys.index(b.attrs['of']), b.attrs['severity'],
                        sfl.typblocks.norm(b.text.replace('\xa0', ' '))))
        else:
            out.append(('hidden' if 'hidden' in b.flags else 'block', b.mode,
                        b.attrs.get('expect', ''), sfl.typblocks.norm(b.text)))
    return out


def compare(port: sfl.Chapter, extracted: sfl.Chapter) -> list[str]:
    a, b = signature(port), signature(extracted)
    out = [f'block {i + 1}: port {x[:3]} {x[-1][:60]!r} / manuscript {y[:3]} {y[-1][:60]!r}'
           for i, (x, y) in enumerate(zip(a, b)) if x != y]
    if len(a) != len(b):
        out.append(f'{len(a)} blocks in the port, {len(b)} in the manuscript')
    return out


def run_sfl(*args: str) -> subprocess.CompletedProcess:
    return subprocess.run([sys.executable, str(SFL), *args], capture_output=True, text=True)


def plan(module: str, place: tuple[str, str] | None, work: Path,
         prose_only: bool = False) -> dict:
    """Everything up to the checks on the copy; returns what to install."""
    vol, _, name = module.partition('.')
    lvol = vol.lower()
    staging = sfl.STAGING / vol / f'{name}.lean'
    side_file = staging.with_suffix('.toml')
    if prose_only:
        if staging.exists() or not side_file.exists():
            raise IntegrateError(f'--prose-only: wants {side_file.relative_to(sfl.REPO)} and no '
                                 f'{staging.name}')
        ch = None
        side_text = side_file.read_text()
        side = tomllib.loads(side_text)
        coq_path = side.get('coq') or ''
        if not coq_path:
            raise IntegrateError(f'{side_file.name}: no `coq = "<vol>/<chapter>.typ"`')
        items: list[shareport.LeanItem] = []
    else:
        if not staging.exists():
            raise IntegrateError(f'no port {staging.relative_to(sfl.REPO)}')
        ch = sfl.parse_chapter(staging)
        if 'coq' not in ch.header:
            raise IntegrateError(f'{module}: not a port (no `--@ coq`)')
        coq_path = ch.header['coq']
        side_text = ch.side_file.read_text() if ch.side_file.exists() else ''
        side = tomllib.loads(side_text)
        items = lean_items(ch)
    typst = sfl.TYPST
    lean_vol = typst / 'lean' / lvol
    if not (lean_vol / 'volume.typ').exists():
        raise IntegrateError(f'typst/lean/{lvol}/volume.typ does not exist (make the volume first)')
    file = Path(coq_path).name
    if file in includes(lean_vol / 'volume.typ'):
        raise IntegrateError(f'typst/lean/{lvol}/{file} is already in the volume')
    profile = tomllib.loads((typst / 'coq' / 'profile.toml').read_text())
    target = shareport.Target(lvol, name, lean_labels(typst))
    shared = shareport.share((typst / 'coq' / coq_path).read_text(), coq_path, side,
                             items, target, profile['name'])
    record_file = deviations.record_path(coq_path)
    if record_file.exists():
        raise IntegrateError(f'{record_file} exists already (lean/PORTING.md, §5.10)')
    texts = deviations.Shared(shared.coq_side, shared.lean_side, shared.common)
    try:
        record = deviations.build(module, coq_path, side, side_text, ch, texts,
                                  f'integrate.py, {datetime.date.today().isoformat()}',
                                  deviations.places_of(shared.passages))
        record_text = deviations.dumps(record)
    except deviations.RecordError as e:
        raise IntegrateError(f'the record of {module}: {e}') from e
    port_blocks = None if ch is None else tuple(
        (deviations.manuscript_keys(ch)[b.key], b.text) for b in ch.blocks if b.kind == 'block')
    unresolved = deviations.problems(record, texts, port_blocks)
    if unresolved:
        raise IntegrateError(f'the record of {module} does not resolve against the new '
                             'manuscripts:\n  ' + '\n  '.join(unresolved[:20]))
    place = place or default_place(typst, coq_path, lvol)
    if place[1] not in includes(lean_vol / 'volume.typ'):
        raise IntegrateError(f'--{place[0]} {place[1]}: not in typst/lean/{lvol}/volume.typ')
    volume_text = insert_include((lean_vol / 'volume.typ').read_text(), file, place)
    order = [m.group('file') for line in volume_text.split('\n') if (m := INCLUDE.match(line))]
    files = {
        Path('common') / coq_path: shared.common,
        Path('coq') / coq_path: shared.coq_side,
        Path('lean') / lvol / file: shared.lean_side,
        Path('lean') / lvol / 'volume.typ':
            volume_text,
    }
    entry = modules_entry(ch, file, coq_path) if ch is not None else \
        prose_entry(name, file, coq_path)
    files[Path('lean') / lvol / sfl.MODULES_FILE] = add_module(
        (lean_vol / sfl.MODULES_FILE).read_text(), entry, name, order)
    copy = work / 'typst'
    if copy.exists():
        shutil.rmtree(copy)
    shutil.copytree(typst, copy, symlinks=True)
    for rel, text in files.items():
        (copy / rel).parent.mkdir(parents=True, exist_ok=True)
        (copy / rel).write_text(text)
    return {'chapter': ch, 'files': files, 'shared': shared, 'copy': copy, 'place': place,
            'coq_path': coq_path, 'lvol': lvol, 'side_file': side_file, 'record': record,
            'record_file': record_file, 'record_text': record_text, 'texts': texts}


def verify(p: dict, work: Path) -> list[str]:
    """The checks on the copy; returns a report (raises on failure)."""
    cvol = p['coq_path'].split('/')[0]
    copy = p['copy']
    out = work / 'out'
    out.mkdir(exist_ok=True)
    jobs = {
        'coq before': typst_compile(sfl.TYPST, 'coq', sfl.TYPST / 'coq' / cvol / 'main.typ',
                                    out / 'coq-before.html'),
        'coq after': typst_compile(copy, 'coq', copy / 'coq' / cvol / 'main.typ',
                                   out / 'coq-after.html'),
        'lean': typst_compile(copy, 'lean', copy / 'lean' / 'main.typ', out / 'lean.html'),
    }
    failed = []
    for what, job in jobs.items():
        _, err = job.communicate()
        if job.returncode != 0:
            failed.append(f'{what}: typst failed:\n{err.strip()[:3000]}')
    if failed:
        raise IntegrateError('\n'.join(failed))
    before = (out / 'coq-before.html').read_bytes()
    after = (out / 'coq-after.html').read_bytes()
    if before != after:
        raise IntegrateError(f'the Coq volume {cvol} changed: compare {out}/coq-before.html '
                             f'and {out}/coq-after.html')
    labels = audit.label_problems(copy)
    if labels:
        raise IntegrateError('the Lean edition\'s labels must be unique and after their volume '
                             '(lean/PORTING.md, §5.9):\n  ' + '\n  '.join(labels[:20]))
    checked = [f'Coq volume {cvol}: HTML identical ({len(before)} bytes)',
               ('Lean edition (all volumes): compiles; its labels are unique and after their '
                'volumes')]
    if p['chapter'] is None:
        return checked + ['no Lean code (a chapter of prose only)']
    sfl.volume_items.cache_clear()
    sfl.volume_sources.cache_clear()
    sfl.volume_table.cache_clear()
    try:
        extracted = sfl.manuscript_chapter(p['chapter'].module, copy)
    except sfl.ExtractError as e:
        raise IntegrateError(f'extraction from the new manuscript failed: {e}') from e
    diffs = compare(p['chapter'], extracted)
    if diffs:
        raise IntegrateError('the code extracted from the new manuscript is not the port\'s:\n  '
                             + '\n  '.join(diffs[:20]))
    n = sum(1 for b in extracted.blocks if b.kind == 'block')
    blocks = tuple((b.key, b.text) for b in extracted.blocks if b.kind == 'block')
    unresolved = deviations.problems(p['record'], p['texts'], blocks)
    if unresolved:
        raise IntegrateError('the record does not resolve against the code extracted from the new '
                             'manuscript:\n  ' + '\n  '.join(unresolved[:20]))
    outputs = sum(1 for b in extracted.blocks if b.kind == 'output')
    deviated = len(p['record'].get('deviation', []))
    return checked + [f'extracted code = port: {n} blocks, {outputs} outputs',
                      f'the record resolves: {deviated} deviations, {len(blocks)} blocks']


def install(p: dict, work: Path) -> None:
    ch = p['chapter']
    backup = work / 'backup'
    saved: dict[Path, bytes | None] = {}
    for rel in p['files']:
        dest = sfl.TYPST / rel
        saved[dest] = dest.read_bytes() if dest.exists() else None
    lock_before = sfl.LOCK.read_bytes()
    set_aside = [path for path in ((ch.path, ch.side_file) if ch else (p['side_file'],))
                 if path.exists()]
    backup.mkdir(exist_ok=True)
    for path in set_aside:
        shutil.copy2(path, backup / path.name)

    def rollback(why: str) -> None:
        p['record_file'].unlink(missing_ok=True)
        for dest, data in saved.items():
            if data is None:
                dest.unlink(missing_ok=True)
            else:
                dest.write_bytes(data)
        sfl.LOCK.write_bytes(lock_before)
        for path in set_aside:
            aside = path.with_name(path.name + SET_ASIDE)
            if aside.exists():
                aside.rename(path)
        raise IntegrateError(f'{why}\n(everything put back; the port is in staging again)')

    for rel, text in p['files'].items():
        (sfl.TYPST / rel).parent.mkdir(parents=True, exist_ok=True)
        (sfl.TYPST / rel).write_text(text)
    p['record_file'].parent.mkdir(parents=True, exist_ok=True)
    p['record_file'].write_text(p['record_text'])
    for path in set_aside:
        path.rename(path.with_name(path.name + SET_ASIDE))
    module = ch.module if ch else ''
    steps = (('build', module), ('lock', module), ('check', module)) if ch else ()
    for step in steps:
        r = run_sfl(*step)
        print(f'sfl.py {" ".join(step)}: exit {r.returncode}', flush=True)
        if r.returncode != 0 or (step[0] == 'check' and f'== {module}: OK' not in r.stdout):
            rollback(f'sfl.py {" ".join(step)} failed:\n{(r.stdout + r.stderr)[-4000:]}')
        if step[0] != 'build':
            print('  ' + r.stdout.strip().replace('\n', '\n  '))
    for path in set_aside:
        path.with_name(path.name + SET_ASIDE).unlink()


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('module', help='e.g. LF.Rel')
    where = ap.add_mutually_exclusive_group()
    where.add_argument('--after', help='the file of the Lean volume it follows (indprop.typ)')
    where.add_argument('--before', help='the file of the Lean volume it precedes')
    ap.add_argument('--dry-run', action='store_true', help='check only; change nothing')
    ap.add_argument('--prose-only', action='store_true',
                    help='a chapter with no Lean code: only <VOL>/<Name>.toml in staging, '
                    'with coq = "<vol>/<chapter>.typ"')
    ap.add_argument('--no-precheck', action='store_true',
                    help='skip `sfl.py check` of the port in staging')
    ap.add_argument('--work', help='work directory (default: a new temporary one)')
    args = ap.parse_args()
    work = Path(args.work) if args.work else Path(tempfile.mkdtemp(prefix='sf-integrate-'))
    work.mkdir(parents=True, exist_ok=True)
    print(f'work directory: {work}')
    try:
        if not args.no_precheck and not args.prose_only:
            r = run_sfl('check', args.module)
            if r.returncode != 0:
                raise IntegrateError(f'the port does not pass `sfl.py check {args.module}`:\n'
                                     + r.stdout[-3000:])
            print(f'sfl.py check {args.module} (staging): OK')
        place = ('after', args.after) if args.after else \
            ('before', args.before) if args.before else None
        p = plan(args.module, place, work, args.prose_only)
        s = p['shared']
        record_copy = work / 'record' / p['record_file'].relative_to(deviations.RECORDS)
        for dest, text in ((*((work / 'texts' / rel, text) for rel, text in p['files'].items()),
                            (record_copy, p['record_text']))):
            dest.parent.mkdir(parents=True, exist_ok=True)
            dest.write_text(text)
        for line in verify(p, work):
            print(line)
        share = 100 * s.prose_shared / max(1, s.prose_total)
        print(f'{args.module}: {s.parts} parts, {len(s.tokens_used)} tokens used, '
              f'{s.langname} language names; prose written once: {s.prose_shared}/'
              f'{s.prose_total} characters ({share:.0f}%); {" ".join(p["place"])}')
        for note in s.notes:
            print(f'note: {note}')
        if args.dry_run:
            print(f'dry run: the texts are in {work / "texts"} (the record: {record_copy})')
            return 0
        install(p, work)
        print(f'{args.module}: integrated; staging files removed (copies in {work / "backup"}); '
              f'what the manuscripts do not keep of them is in {p["record_file"]}')
        for line in audit.pending_links(sfl.TYPST):
            print(f'note: now possible: {line} (`audit.py links --fix`)')
        print(json.dumps({'module': args.module, 'parts': s.parts, 'prose_shared': s.prose_shared,
                          'prose_total': s.prose_total, 'tokens': len(s.tokens_used)}))
        return 0
    except (IntegrateError, shareport.ShareError) as e:
        print(f'error: {e}', file=sys.stderr)
        return 1


if __name__ == '__main__':
    sys.exit(main())

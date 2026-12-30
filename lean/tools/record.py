#!/usr/bin/env python3
"""Write the change record: every difference between the Lean code of the
manuscripts (`typst/lean/`) and the checked chapter sources, with its reason.

    python3 lean/tools/record.py BASELINE_STAGING BASELINE_SUPPORT NOTES OUT
    python3 lean/tools/record.py apply RECORD ROOT   # apply to a copy at ROOT

BASELINE_STAGING / BASELINE_SUPPORT: the sources as extracted from upstream
at v4.34.0, before any change (to find changed hidden blocks, outputs and
support files); NOTES: the reasons and prose passages
(`records/upgrade-v4.37.1.notes.toml`); OUT: the record (JSON Lines).

Each entry says where the change goes (`file`, the `part` of a shared
chapter's side, the block's `key` and `index` among the chapter's ```lean
blocks in reading order), the exact `old` text as the manuscript has it, the
`new` text, how many times `old` occurs in `file` (`occurrences`: 1 means a
plain search-and-replace applies it), and the `reason`.
"""
from __future__ import annotations

import collections
import difflib
import json
import pathlib
import re
import sys
import tomllib

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import sfl  # noqa: E402
import typblocks  # noqa: E402

PART_ENTRY = re.compile(r'^  "((?:[^"\\]|\\.)*)": ', re.M)
PARTS_START = '#let parts = ('


def chapter_files(module: str) -> tuple[pathlib.Path, ...]:
    vol, name = module.split('.')
    return (sfl.TYPST_LEAN / vol.lower() / f'{name.lower()}.typ',
            sfl.TYPST_LEAN / 'common' / f'{name.lower()}.typ')


def locate(module: str, needle: str) -> tuple[pathlib.Path | None, int, str | None]:
    """The file holding `needle`, its number of occurrences there, and the
    part (shared chapters) the first occurrence is in."""
    for path in chapter_files(module):
        if not path.exists():
            continue
        text = path.read_text()
        n = text.count(needle)
        if n:
            at = text.index(needle)
            part = None
            if PARTS_START in text[:at]:
                names = PART_ENTRY.findall(text[text.index(PARTS_START):at])
                part = names[-1] if names else None
            return path, n, part
    return None, 0, None


OUTPUT = re.compile(r'#output\(severity: "\w+", ```\n(.*?)\n```\)', re.S)


def output_needle(text: str) -> str:
    return f'```\n{text}\n```)'


def manuscript_outputs(module: str) -> list[str]:
    """The texts of the `#output` blocks of a chapter's manuscript files."""
    return [m for path in chapter_files(module) if path.exists()
            for m in OUTPUT.findall(path.read_text())]


def output_entry(mod: str, b: sfl.Block, was: sfl.Block | None, shown: list[str],
                 reasons: dict) -> dict | None:
    """An entry if the manuscript does not show what the source expects."""
    if any(sfl.stable(s) == sfl.stable(b.text) for s in shown):
        return None
    ref = sfl.stable(was.text) if was else ''
    old = next((s for s in shown if sfl.stable(s) == ref), None)
    if old is None:
        old = max(shown, default='', key=lambda s: difflib.SequenceMatcher(
            None, sfl.stable(s), ref).ratio())
    return entry('output', mod, b.key, None, old, b.text,
                 reasons.get(f'{mod} {b.key}', ''), needle=output_needle(old))


def entry(kind: str, module: str, key: str, index: int | None, old: str, new: str,
          reason: str, needle: str | None = None) -> dict:
    path, n, part = locate(module, needle if needle is not None else old)
    return {'kind': kind, 'volume': module.split('.')[0].lower(), 'chapter': module,
            'key': key, 'index': index,
            'file': str(path.relative_to(sfl.REPO)) if path else None,
            'part': part, 'occurrences': n, 'old': old, 'new': new, 'reason': reason}


def apply(record: pathlib.Path, root: pathlib.Path) -> int:
    """Apply the manuscript entries of a record to a copy of the repository
    rooted at `root` (each `old` must occur exactly once in its file)."""
    status = 0
    for line in record.read_text().splitlines():
        e = json.loads(line)
        if e['kind'] not in ('code', 'output', 'prose'):
            continue
        path = root / e['file']
        text = path.read_text()
        old, new = ((output_needle(e['old']), output_needle(e['new']))
                    if e['kind'] == 'output' else (e['old'], e['new']))
        if text.count(old) != 1:
            print(f'! {e["chapter"]} {e["key"]}: old text occurs {text.count(old)} time(s)')
            status = 1
            continue
        path.write_text(text.replace(old, new))
    return status


def main() -> int:
    if sys.argv[1] == 'apply':
        return apply(pathlib.Path(sys.argv[2]), pathlib.Path(sys.argv[3]))
    base_dir, base_support, notes_path, out_path = map(pathlib.Path, sys.argv[1:5])
    notes = tomllib.loads(notes_path.read_text())
    reasons = notes.get('reasons', {})
    chapters = sfl.all_chapters()
    baseline = {ch.module: ch for ch in map(sfl.parse_chapter,
                                            sorted(base_dir.glob('*/*.lean')))}
    manuscripts = {m: c for vol in sfl.VOLUMES for m, c in sfl.typst_blocks(vol).items()}
    out: list[dict] = []
    for mod, ch in chapters.items():
        old_blocks = {b.key: b for b in baseline[mod].blocks}
        rendered = [b for b in ch.blocks if b.rendered]
        shown = manuscript_outputs(mod)
        for i, (b, typ) in enumerate(zip(rendered, manuscripts.get(mod, [])), start=1):
            if b.text != typ and typblocks.norm(b.text) != typblocks.norm(typ):
                out.append(entry('code', mod, b.key, i, typ, b.text,
                                 reasons.get(f'{mod} {b.key}', '')))
        for b in ch.blocks:
            was = old_blocks.get(b.key)
            if b.kind == 'output':
                e = output_entry(mod, b, was, shown, reasons)
                if e:
                    out.append(e)
            elif b.kind == 'block' and not b.rendered and was and was.text != b.text:
                out.append({**entry('hidden', mod, b.key, None, was.text, b.text,
                                    reasons.get(f'{mod} {b.key}', '')), 'file': None})
    for src in sorted(sfl.SUPPORT.rglob('*.lean')):
        rel = src.relative_to(sfl.SUPPORT)
        old = base_support / rel
        if not old.exists() or old.read_text() != src.read_text():
            o = old.read_text() if old.exists() else ''
            ol, nl = o.split('\n'), src.read_text().split('\n')
            diff = [(a, b) for a, b in zip(ol, nl) if a != b] if len(ol) == len(nl) else []
            out.append({'kind': 'support', 'volume': None, 'chapter': None, 'key': None,
                        'index': None, 'file': f'lean/support/{rel}', 'part': None,
                        'occurrences': None,
                        'old': '\n'.join(a for a, _ in diff) or o,
                        'new': '\n'.join(b for _, b in diff) or src.read_text(),
                        'reason': reasons.get(f'support {rel.relative_to("SFLCompat") if rel.parts[0] == "SFLCompat" else rel}',
                                              reasons.get(f'support {rel}', ''))})
    for p in notes.get('prose', []):
        e = entry('prose', p['chapter'], p.get('after'), None, p['old'], p['new'], p['reason'])
        out.append(e)
    out_path.write_text(''.join(json.dumps(e, ensure_ascii=False) + '\n' for e in out))
    totals = collections.Counter((e['chapter'] or 'support', e['kind']) for e in out)
    by_chapter: dict[str, dict[str, int]] = collections.defaultdict(dict)
    for (c, k), n in totals.items():
        by_chapter[c][k] = n
    for c in sorted(by_chapter):
        print(f'{c:18} ' + ', '.join(f'{k} {n}' for k, n in sorted(by_chapter[c].items())))
    problems = [e for e in out if e['kind'] != 'hidden' and e['kind'] != 'support'
                and e['occurrences'] != 1]
    unexplained = [e for e in out if not e['reason']]
    for e in problems:
        print(f'! {e["chapter"]} {e["key"]}: old text occurs {e["occurrences"]} time(s)')
    for e in unexplained:
        print(f'! {e["chapter"]} {e["key"]}: no reason')
    print(f'{len(out)} entries -> {out_path}')
    return int(bool(problems or unexplained))


if __name__ == '__main__':
    sys.exit(main())

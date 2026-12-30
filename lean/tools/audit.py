#!/usr/bin/env python3
"""Checks of the Lean edition's manuscripts that span chapters
(lean/PORTING.md, §5.8 to §5.10).

    python3 lean/tools/audit.py links [--fix]       # links to chapters that have come in
    python3 lean/tools/audit.py exercises           # exercise boxes and their Lean names
    python3 lean/tools/audit.py labels              # labels: unique, after their volume
    python3 lean/tools/audit.py deviations [--fix]  # the records of the ports resolve

- `links`: a link the Lean edition shows as text because its target was not
  in the edition when the text was written — a shared chapter's part
  `"링크 <Coq label>": body => body` (`[links]` = "" in the port's side
  file), or `#pending-link(<label>)[…]` in Lean text — whose target exists
  now.  `--fix` makes them links (`#link`, or `#xlink` across volumes).
- `exercises`: an exercise box of a ported chapter whose Lean code declares
  one name, and the box shows another (the box shows the Lean name the
  reader defines or proves; an exercise of several declarations, or of
  none, keeps its Coq name).  The code is that of the box's blocks with
  blanks, when it has any: a definition the exercise gives is not its name.
- `labels`: compiles the Lean edition and lists labels defined twice, or
  not after the volume they are in (`<plf-…>` in PLF).
- `deviations`: every ported chapter has its record in lean/deviations/
  (what the manuscripts do not keep of its port: deviations from the Coq
  chapter and why, dropped blocks, block attributes), every record a
  ported chapter, and what a record refers to resolves: its module, Coq
  block numbers and their parts, the parts of its passages, the keys of the
  Lean blocks.  `--fix` first writes in each record the module its chapter
  now is (after a Lean volume was regrouped).

Each exits 1 when it lists anything (`--fix`: when something is left).
"""
from __future__ import annotations

import argparse
import collections
import json
import re
import subprocess
import sys
import tomllib
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import deviations  # noqa: E402
import shareport  # noqa: E402
import typblocks  # noqa: E402

TYPST = Path(__file__).resolve().parents[2] / 'typst'
LINK_PART = re.compile(r'^(?P<indent>[ \t]*)"링크 (?P<label>[\w-]+)": body => body,[ \t]*$',
                       re.MULTILINE)
PENDING = re.compile(r'#pending-link\(<(?P<label>[\w-]+)>\)')
LABEL_DEFS = (re.compile(r'^\s*"[^"]*": <(?P<label>[\w-]+)>,\s*$', re.MULTILINE),
              re.compile(r'^=+ .*<(?P<label>[\w-]+)>\s*$', re.MULTILINE),
              re.compile(r'#anchor\(<(?P<label>[\w-]+)>\)'))
SHARED_IMPORT = re.compile(r'^#import "/common/(?P<path>[\w/]+\.typ)": (?P<fn>[\w-]+)$',
                           re.MULTILINE)
ENTRY = re.compile(r'^  (?P<key>"(?:[^"\\]|\\.)*"): ', re.MULTILINE)
EXERCISE_BOX = re.compile(r'body => exercise\((?:[^()"]|"(?:[^"\\]|\\.)*")*?'
                          r'name: (?P<name>"(?:[^"\\]|\\.)*")')
PART_CALL = re.compile(r'#part\((?P<name>"(?:[^"\\]|\\.)*")\)(?P<open>\[)?')
EXERCISE_PREFIX = '연습문제 '
LIBRARY_LABEL = 'sf-'             # the library's own marks (`<sf-diagram-mark>`)
TYPST_INPUTS = ('--input', 'sf-lang=lean', '--input', 'sf-edition=/lean',
                '--input', 'sf-fonts=macos')
LABEL_QUERY = ('query(selector(heading).or(metadata)).filter(e => e.has("label"))'
               '.map(e => str(e.label))')


def unquote(s: str) -> str:
    return re.sub(r'\\(.)', r'\1', s[1:-1])


def lean_files(typst: Path) -> list[Path]:
    return sorted((typst / 'lean').rglob('*.typ'))


def defined_labels(typst: Path) -> frozenset[str]:
    """Labels the Lean edition defines (its sides' ids, headings, anchors)."""
    return frozenset(m.group('label') for path in lean_files(typst)
                     for pattern in LABEL_DEFS for m in pattern.finditer(path.read_text()))


def volume_of(path: Path, typst: Path) -> str:
    return path.relative_to(typst / 'lean').parts[0]


def line_of(text: str, offset: int) -> int:
    return text[:offset].count('\n') + 1


# ── links ────────────────────────────────────────────────────────────────────

def lean_label(coq_label: str, labels: frozenset[str]) -> str | None:
    """The Lean edition's label for a Coq label, if it has one now."""
    if coq_label in labels:
        return coq_label
    return shareport.lean_label_of(coq_label, shareport.Target('', '', labels), '')


def link_func(label: str, path: Path, typst: Path) -> str:
    return 'link' if label.partition('-')[0] == volume_of(path, typst) else 'xlink'


def pending_links(typst: Path, fix: bool = False) -> list[str]:
    """The links whose target the Lean edition has now (and, with `fix`,
    makes them links)."""
    labels = defined_labels(typst)
    out = []
    for path in lean_files(typst):
        text = path.read_text()
        rel = path.relative_to(typst.parent)
        new = text
        for m in LINK_PART.finditer(text):
            label = lean_label(m.group('label'), labels)
            if label is None:
                continue
            out.append(f'{rel}:{line_of(text, m.start())}: part "링크 {m.group("label")}" can '
                       f'link to <{label}>')
            new = new.replace(m.group(0), f'{m.group("indent")}"링크 {m.group("label")}": body '
                              f'=> {link_func(label, path, typst)}(<{label}>, body),', 1)
        for m in PENDING.finditer(text):
            label = m.group('label')
            if label not in labels:
                continue
            out.append(f'{rel}:{line_of(text, m.start())}: #pending-link(<{label}>) can be a '
                       'link')
            new = new.replace(m.group(0), f'#{link_func(label, path, typst)}(<{label}>)', 1)
        if fix and new != text:
            if not LINK_PART.search(new):
                new = re.sub(r'(?m)^(  // )(?:이 판에 아직 없는 장으로 가는 링크.*)$',
                             lambda m: m.group(1) + shareport.LINKS_CAME, new)
            path.write_text(new)
    return out


# ── exercises ────────────────────────────────────────────────────────────────

def fenced_lines(text: str) -> set[int]:
    return {k for b in typblocks.blocks(text) for k in range(b['line'], b['end'] + 1)}


def entries(text: str, name: str) -> dict[str, str]:
    """The entries of a side's dictionary `#let <name> = (…)`: key -> the
    value's text (entries begin at two spaces, outside code blocks)."""
    start = text.find(f'#let {name} = (')
    if start < 0:
        return {}
    fenced = fenced_lines(text)
    end = text.find('\n)\n', start)
    found = [m for m in ENTRY.finditer(text, start)
             if line_of(text, m.start()) not in fenced and (end < 0 or m.start() < end)]
    out = {}
    for m, nxt in zip(found, [*found[1:], None]):
        stop = nxt.start() if nxt else (end if end >= 0 else len(text))
        out[unquote(m.group('key'))] = text[m.end():stop].rstrip().rstrip(',')
    return out


def exercise_parts(common: str) -> dict[str, list[str]]:
    """The exercises of a shared text: the part of each box -> the parts
    inside it."""
    out: dict[str, list[str]] = {}
    fenced = fenced_lines(common)
    lines = common.split('\n')
    i = 0
    while i < len(lines):
        m = PART_CALL.search(lines[i])
        name = unquote(m.group('name')) if m else ''
        if i + 1 in fenced or not (m and m.group('open') and name.startswith(EXERCISE_PREFIX)):
            i += 1
            continue
        depth, inner, j = shareport.brackets(lines[i][m.start():]), [], i + 1
        while j < len(lines) and depth > 0:
            if j + 1 not in fenced:
                depth += shareport.brackets(lines[j])
                inner += [unquote(x.group('name')) for x in PART_CALL.finditer(lines[j])]
            j += 1
        out[name] = inner
        i = j
    return out


def ported_files(typst: Path) -> list[Path]:
    """The Lean edition's chapters ported from Software Foundations
    (`ported-from` in a volume's modules.toml)."""
    out = []
    for table in sorted((typst / 'lean').glob('*/modules.toml')):
        data = tomllib.loads(table.read_text())
        out += [table.parent / e['file'] for kind in ('chapters', 'prose')
                for e in data.get(kind, {}).values() if e.get('ported-from')]
    return out


def exercise_names(typst: Path) -> list[str]:
    """Exercise boxes of ported chapters (base chapters keep upstream's
    names) whose Lean code declares one name, and not the one the box
    shows (an exercise of several declarations keeps its Coq name)."""
    out = []
    for path in ported_files(typst):
        text = path.read_text()
        m = SHARED_IMPORT.search(text)
        if not m:
            continue
        common = (typst / 'common' / m.group('path')).read_text()
        parts = entries(text, 'parts')
        for box, inner in exercise_parts(common).items():
            shown = EXERCISE_BOX.search(parts.get(box, ''))
            if not shown:
                continue
            code = shareport.reader_code(tuple(
                b['code'] for name in inner
                for b in typblocks.blocks(parts.get(name, '')) if b['lang'] == 'lean'))
            names = shareport.declarations(code)
            name = unquote(shown.group('name'))
            if len(names) == 1 and not shareport.names_an_exercise(name, code):
                out.append(f'{path.relative_to(typst.parent)}: {box!r} shows {name!r}; its Lean '
                           f'code declares {names[0]}')
    return out


# ── labels ───────────────────────────────────────────────────────────────────

def label_problems(root: Path = TYPST) -> list[str]:
    """Labels of the compiled Lean edition defined twice, or not after the
    volume they are in (the volume's own label, `<lf>`, comes first)."""
    r = subprocess.run(['typst', 'eval', '--root', str(root), *TYPST_INPUTS,
                        '--in', str(root / 'lean' / 'main.typ'), LABEL_QUERY],
                       capture_output=True, text=True, check=False)
    if r.returncode != 0:
        return [f'typst/lean does not compile:\n{r.stderr.strip()[:2000]}']
    labels = [x for x in json.loads(r.stdout) if not x.startswith(LIBRARY_LABEL)]
    out = [f'<{x}> is defined {n} times' for x, n in collections.Counter(labels).items() if n > 1]
    volume = ''
    for x in labels:
        if '-' not in x:
            volume = x
        elif x.partition('-')[0] != volume:
            out.append(f'<{x}> is in volume {volume or "(none)"}')
    return out


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = ap.add_subparsers(dest='cmd', required=True)
    p = sub.add_parser('links')
    p.add_argument('--fix', action='store_true', help='make them links')
    sub.add_parser('exercises')
    p = sub.add_parser('labels')
    p.add_argument('--root', default=str(TYPST), help='Typst root (default: typst/)')
    p = sub.add_parser('deviations')
    p.add_argument('--fix', action='store_true',
                   help='write the modules the chapters now are into the records')
    args = ap.parse_args()
    if args.cmd == 'links':
        found = pending_links(TYPST, args.fix)
        left = pending_links(TYPST) if args.fix else found
    elif args.cmd == 'exercises':
        found = left = exercise_names(TYPST)
    elif args.cmd == 'deviations':
        fixed = deviations.fix_modules(TYPST) if args.fix else []
        found = left = deviations.audit(TYPST)
        for line in fixed:
            print(line)
    else:
        found = left = label_problems(Path(args.root).resolve())
    for line in found:
        print(line)
    if args.cmd == 'links' and args.fix and found:
        print(f'made {len(found) - len(left)} link(s)')
    return int(bool(left))


if __name__ == '__main__':
    sys.exit(main())

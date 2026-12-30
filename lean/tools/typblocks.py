"""Read fenced code blocks and inline code of a Typst manuscript, in order."""
from __future__ import annotations

import re

OPEN = re.compile(r'^(?P<indent>\s*)(?P<prefix>(?:#[\w.-]+(?:\([^`]*?\))?\[)?)'
                  r'(?P<fence>`{3,})(?P<lang>[\w-]*)\s*$')
CLOSE_TAIL = re.compile(r'^`+\]*[\)\],]*\s*$')
INLINE_CODE = re.compile(r'(?<!`)`([^`\n]+)`(?!`)')


def blocks(text: str) -> list[dict]:
    """Fenced blocks: lang, code (dedented), line/end (1-based lines of the
    opening and closing fence), prefix (e.g. `#linked(3)[`)."""
    lines = text.split('\n')
    out = []
    i = 0
    while i < len(lines):
        m = OPEN.match(lines[i])
        if not m:
            i += 1
            continue
        fence, lang = m.group('fence'), m.group('lang')
        j = i + 1
        body = []
        while j < len(lines):
            s = lines[j].lstrip()
            if s.startswith(fence) and not s[len(fence):].startswith('`') \
                    and CLOSE_TAIL.match(s):
                break
            body.append(lines[j])
            j += 1
        close = lines[j] if j < len(lines) else ''
        ind = [len(x) - len(x.lstrip()) for x in body + [close] if x.strip()]
        d = min(ind) if ind else 0
        code = '\n'.join(x[d:] for x in body)
        out.append({'lang': lang, 'code': code, 'line': i + 1, 'end': j + 1,
                    'prefix': m.group('prefix')})
        i = j + 1
    return out


def prose(text: str) -> str:
    """The manuscript with fenced blocks blanked out (same line count)."""
    lines = text.split('\n')
    for b in blocks(text):
        for k in range(b['line'] - 1, min(b['end'], len(lines))):
            lines[k] = ''
    return '\n'.join(lines)


def inline_code(text: str) -> list[str]:
    """Inline code spans of the prose, in order."""
    return INLINE_CODE.findall(prose(text))


def norm(code: str) -> str:
    ls = [x.rstrip() for x in code.split('\n')]
    while ls and not ls[0]:
        ls.pop(0)
    while ls and not ls[-1]:
        ls.pop()
    return '\n'.join(ls)

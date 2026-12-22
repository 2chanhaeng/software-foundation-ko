"""Checks that a Verso book lost nothing of the translation.

Three checks per chapter:

* every segment marker of the skeleton was converted exactly once, and
  every segment of segments.json has a marker;
* the words of the generated chapter (prose and code, markup stripped) are
  exactly the words of the filled-in skeleton, as a multiset;
* every identifier link and definition anchor of the original page is in
  a link table, except the definition anchors whose id an earlier one of
  the page already has: exactly those are left out, so that an id occurs
  once.
"""

import re
from collections import Counter
from dataclasses import dataclass

from .verso_book import Book, ChapterResult, module_path
from .verso_code import SUBSCRIPTS

WORD_RE = re.compile(r"[^\W_]+")
FROM_SUBSCRIPTS = {value: key for key, value in SUBSCRIPTS.items()}
METADATA_RE = re.compile(r"^%%%\n.*?^%%%\n", re.MULTILINE | re.DOTALL)
FENCE_LINE_RE = re.compile(r"^ *(`{3,})")
BACKTICKS_RE = re.compile(r"`+")
DELIMITERS = frozenset("_*[]")
LEAN_ESCAPE_RE = re.compile(r"\\(.)")
ROLE_HEAD_RE = re.compile(r'\{[A-Za-z]+ "(?:[^"\\]|\\.)*"\}')
LINK_TARGET_RE = re.compile(r"\]\((?:[^)\\\n]|\\.)*\)")
DOC_HEAD_RE = re.compile(r'#doc \(Manual\) "((?:[^"\\]|\\.)*)" =>\n')


@dataclass(frozen=True)
class ChapterReport:
    chapter: str
    problems: tuple[str, ...]
    refs: int
    upstream_refs: int
    defs: int
    upstream_defs: int
    # definition anchors left out as repeated ids, here and in the original
    repeated_defs: int
    upstream_repeated_defs: int
    dangling: int
    notes: tuple[str, ...]


def words(text: str) -> Counter:
    return Counter(WORD_RE.findall(text.translate(FROM_SUBSCRIPTS)))


def prose_text(line: str) -> str:
    """A prose line as text: escapes resolved, markup delimiters dropped,
    inline code kept."""
    out: list[str] = []
    i = 0
    while i < len(line):
        char = line[i]
        if char == "\\" and i + 1 < len(line):
            out.append(line[i + 1])
            i += 2
        elif char == "`":
            fence = BACKTICKS_RE.match(line, i).group()
            close = line.find(fence, i + len(fence))
            if close < 0:
                raise ValueError(f"닫히지 않은 인라인 코드: {line[i:]!r}")
            content = line[i + len(fence) : close]
            padded = len(content) > 1 and content[0] == content[-1] == " "
            out.append(content[1:-1] if padded else content)
            i = close + len(fence)
        else:
            out.append("" if char in DELIMITERS else char)
            i += 1
    return "".join(out)


def lean_text(source: str) -> str:
    """The text of a chapter's Verso source, without its syntax."""
    body = source[source.index("#doc ") :]
    title = DOC_HEAD_RE.match(body)
    head = LEAN_ESCAPE_RE.sub(r"\1", title.group(1))
    body = METADATA_RE.sub("", body[title.end() :])
    lines: list[str] = [prose_text(head)]
    fence = ""
    for line in body.split("\n"):
        opener = FENCE_LINE_RE.match(line)
        if fence:
            if line.strip() == fence:
                fence = ""
            else:
                lines.append(line)
        elif opener:
            fence = opener.group(1)
        else:
            cleaned = LINK_TARGET_RE.sub("]", ROLE_HEAD_RE.sub("", line))
            lines.append(prose_text(cleaned))
    return "\n".join(lines)


def word_difference(expected: Counter, actual: Counter) -> str:
    missing = expected - actual
    extra = actual - expected
    return (
        f"빠진 낱말 {sum(missing.values())}개 {list(missing.items())[:8]}, "
        f"늘어난 낱말 {sum(extra.values())}개 {list(extra.items())[:8]}"
    )


def check_chapter(result: ChapterResult, source: str) -> ChapterReport:
    problems: list[str] = []
    seen = Counter(result.trace.segments)
    if seen != result.markers:
        lost = sorted((result.markers - seen).elements())
        doubled = sorted((seen - result.markers).elements())
        problems.append(f"세그먼트 누락 {lost[:10]} / 중복 {doubled[:10]}")
    unmarked = sorted(
        number
        for number in result.segment_ids - set(result.markers)
        if number not in result.nested_comments
    )
    if unmarked:
        problems.append(f"뼈대에 자리가 없는 세그먼트 {unmarked[:10]}")
    if result.trace.repeated_defs != result.repeated_def_count:
        problems.append(
            f"겹치는 id라 뺀 정의 앵커 {result.trace.repeated_defs}개, "
            f"원문에서 id가 겹치는 앵커 {result.repeated_def_count}개"
        )
    expected = words(result.source_text)
    actual = words(lean_text(source))
    if expected != actual:
        problems.append(word_difference(expected, actual))
    return ChapterReport(
        chapter=result.name,
        problems=tuple(problems),
        refs=result.trace.refs,
        upstream_refs=result.ref_count,
        defs=result.trace.defs,
        upstream_defs=result.def_count,
        repeated_defs=result.trace.repeated_defs,
        upstream_repeated_defs=result.repeated_def_count,
        dangling=result.trace.dangling,
        notes=tuple(result.trace.notes),
    )


def check_book(book: Book) -> tuple[ChapterReport, ...]:
    return tuple(
        check_chapter(
            result,
            book.files[module_path(book.volume, result.name)].decode("utf-8"),
        )
        for result in book.chapters
    )

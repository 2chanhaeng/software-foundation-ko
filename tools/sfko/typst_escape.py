"""Escaping text for Typst markup, strings and raw text (Typst 0.15).

In markup, these characters change the meaning of text, and are escaped
with a backslash where they would:

- always: ``\\ # $ * _ ` < [ ] ~ @`` (escape, code, math, strong,
  emphasis, raw, label, content, non-breaking space, reference);
- ``-`` before ``-`` (dashes), ``?`` (soft hyphen) or a digit (minus);
- ``.`` that starts ``...`` (ellipsis);
- ``/`` before ``/`` or ``*`` (comments; also ``https://``, which would
  become a link);
- at the start of a line: ``-``, ``+``, ``=``, ``/`` (list, enumeration,
  heading, term) and the ``.`` of ``12.`` before a space (enumeration);
- right after an embedded expression (``#emph[…]``): ``(`` and ``.``,
  which would continue the expression;
- ``'`` and ``"`` only when smart quotes are on (``quotes=True``): they
  would turn into curly quotes.

A line break in markup is a space, as in HTML; text given here holds none.
"""

import re

ALWAYS_ESCAPED = frozenset("\\#$*_`<[]~@")
QUOTES = frozenset("'\"")
LINE_MARKERS = frozenset("-+=/")
ENUM_MARKER_RE = re.compile(r"\d+\.(?= |$)")
STRING_ESCAPES = {
    "\\": "\\\\",
    '"': '\\"',
    "\n": "\\n",
    "\r": "\\r",
    "\t": "\\t",
}
BACKTICK_RUN_RE = re.compile(r"`+")
RAW_FENCE_MINIMUM = 3
LANGUAGE_RE = re.compile(r"[A-Za-z][A-Za-z0-9_+-]*")


def escape_char(text: str, index: int, quotes: bool) -> bool:
    """Whether the character at ``index`` must be escaped mid-line."""
    char = text[index]
    after = text[index + 1 : index + 3]
    if char in ALWAYS_ESCAPED:
        return True
    if char in QUOTES:
        return quotes
    if char == "-":
        return bool(after) and (after[0] in "-?" or after[0].isdigit())
    if char == ".":
        return after == ".."
    if char == "/":
        return bool(after) and after[0] in "/*"
    return False


def escape_markup(
    text: str,
    *,
    line_start: bool = False,
    after_expression: bool = False,
    quotes: bool = False,
) -> str:
    """Text as Typst markup that shows exactly that text.

    ``line_start``: the text starts a line of markup.  ``after_expression``:
    it follows an embedded expression such as ``#emph[…]``.  ``quotes``:
    smart quotes are on.
    """
    if "\n" in text or "\r" in text:
        raise ValueError(f"a line break in markup text: {text!r}")
    marker = ENUM_MARKER_RE.match(text) if line_start else None
    marker_dot = marker.end() - 1 if marker else -1

    def piece(index: int) -> str:
        char = text[index]
        escaped = (
            escape_char(text, index, quotes)
            or (index == 0 and line_start and char in LINE_MARKERS)
            or (index == 0 and after_expression and char in "(.")
            or index == marker_dot
        )
        return "\\" + char if escaped else char

    return "".join(piece(index) for index in range(len(text)))


def string_literal(text: str) -> str:
    """A Typst string literal of the text."""

    def char(c: str) -> str:
        if c in STRING_ESCAPES:
            return STRING_ESCAPES[c]
        if ord(c) < 0x20 or ord(c) == 0x7F:
            return f"\\u{{{ord(c):x}}}"
        return c

    return '"' + "".join(map(char, text)) + '"'


def longest_backtick_run(text: str) -> int:
    """The length of the longest run of backticks in a text."""
    return max((len(run) for run in BACKTICK_RUN_RE.findall(text)), default=0)


def raw_fence(text: str) -> str:
    """A fence of backticks longer than any run of them in the text."""
    return "`" * max(RAW_FENCE_MINIMUM, longest_backtick_run(text) + 1)


def raw_call(text: str, language: str = "", block: bool = False) -> str:
    """``#raw("…")`` with its arguments, for text that raw markup cannot
    hold exactly (it does not start the expression's ``#``)."""
    arguments = (
        string_literal(text),
        *((f"lang: {string_literal(language)}",) if language else ()),
        *(("block: true",) if block else ()),
    )
    return f"raw({', '.join(arguments)})"


def inline_raw(text: str, language: str = "") -> str:
    """Code in running text: `` `text` `` when that markup holds the text
    exactly (one line without backticks, no language), else
    ``#raw(…)``."""
    if not language and text and "`" not in text and "\n" not in text:
        return f"`{text}`"
    return "#" + raw_call(text, language)


def raw_block(text: str, language: str = "") -> str:
    """A fenced raw block that holds the text exactly: the fence starts a
    line, and the text follows on the next line (Typst drops the blank
    first and last lines of the fenced text, and nothing else)."""
    if language and not LANGUAGE_RE.fullmatch(language):
        raise ValueError(f"not a language tag: {language!r}")
    fence = raw_fence(text)
    return f"{fence}{language}\n{text}\n{fence}"

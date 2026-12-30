"""The tables of links of a chapter's code blocks (``basics.links.tsv``).

A Coq block of the books links almost every identifier: to its definition
in the volume or to the Rocq standard library, and it marks each definition
with an anchor.  The Typst manuscript keeps the code as a plain fenced block
and the links in a table per chapter, which the library places again by
searching for each token in order, by the rules of the Verso edition's
``SFVerso.CoqLinks`` (``sfverso/SFVerso/CoqLinks.lean`` of commit 88771b8;
``tools/sfko/verso_links.py`` mirrors them, and this module uses that
mirror).  The contract is ``typst/README.md``
("링크가 달린 코드").

A table starts with a ``[KEY]`` line per block, then one line per token:
``KIND SKIP TOKEN TARGET`` separated by tabs; ``TARGET`` is ``<label>`` or
a URL for a ``ref``, and a label name for a ``def``.
"""

from .typst_emit import EmitError, label, label_name
from .typst_model import Chapter, CodeBlock, CodeSpan, External, Internal
from .typst_model import block_paths as walk_blocks
from .verso_links import DEFINITION_MARK, Entry, entries_for, place

TABLE_HEADER = "// {volume}/{name}: 코드 블록의 링크와 정의 앵커"
FORBIDDEN_FIELD_CHARS = frozenset("\t\n\r")


def span_target(volume: str, span: CodeSpan) -> str:
    """The target of a token as a table writes it: ``=label`` (marked as
    a definition, for ``entries_for``), ``<label>`` or a URL."""
    if span.anchor:
        return DEFINITION_MARK + label_name(Internal(volume, span.anchor))
    if isinstance(span.target, Internal):
        if span.target.volume != volume:
            raise EmitError(f"code links to another volume: {span.target}")
        return label(span.target)
    if isinstance(span.target, External):
        return span.target.url
    raise EmitError(f"a token without target or anchor: {span!r}")


def block_entries(volume: str, block: CodeBlock) -> tuple[Entry, ...]:
    """The entries of a block's table, checked to fall where the links
    are: placing them again by the library's rules gives the same spans."""
    spans = tuple((span.start, span.stop) for span in block.spans)
    targets = tuple(span_target(volume, span) for span in block.spans)
    entries, unplaced = entries_for(block.text, spans, targets)
    if unplaced:
        raise EmitError(f"links the table cannot place: {unplaced}")
    if place(block.text, entries) != spans:
        raise EmitError("the table places its links elsewhere")
    bad = tuple(
        entry
        for entry in entries
        if FORBIDDEN_FIELD_CHARS & set(entry.token + entry.target)
    )
    if bad:
        raise EmitError(f"a tab or line break in a table entry: {bad[0]}")
    return entries


def linked_blocks(chapter: Chapter) -> tuple[CodeBlock, ...]:
    """The code blocks of a chapter that have links, in order."""
    return tuple(
        block
        for _, block in walk_blocks(chapter.blocks)
        if isinstance(block, CodeBlock) and block.key
    )


def links_table(chapter: Chapter) -> str:
    """The text of a chapter's table of code links."""
    sections = tuple(
        "\n".join(
            (
                f"[{block.key}]",
                *(
                    entry.line()
                    for entry in block_entries(chapter.volume, block)
                ),
            )
        )
        for block in linked_blocks(chapter)
    )
    header = TABLE_HEADER.format(volume=chapter.volume, name=chapter.name)
    return "\n\n".join((header, *sections)) + "\n"

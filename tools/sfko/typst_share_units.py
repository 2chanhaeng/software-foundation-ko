"""Which chapters the editions write once: the table of shared units.

Each unit is a chapter of the Coq (Rocq) edition and its counterpart in
the Lean edition (or two chapters of the Lean edition that are the same
text), the canonical instance first: the shared text keeps its words and
its spelling of inline code.  The converter (``tools/sf_typst.py``) writes
``typst/<directory>/<name>.typ`` for a unit and makes each instance's
chapter file its side; every other chapter stays a file of its own.

A unit is listed here when it pays off: see ``SHARE_CRITERIA`` and the
table that ``tools/sf_typst.py --share-report`` prints.  To turn a chapter
back into independent files, take its unit out of this table and convert
again.
"""

from .typst_share_model import Instance, Unit

# What a chapter pair must reach to be shared (the measures of
# ``typst_share.share_statistics``): the share of each instance's prose
# written once, and the prose written once.  Measured on the books of
# 2026-12, the candidates fall apart around these: those shared write at
# least 23% (2,216 characters) once, those left out at most 18% (1,746).
MIN_SHARED_SHARE = 0.20
MIN_SHARED_PROSE = 2000
SHARE_CRITERIA = (
    f"at least {MIN_SHARED_SHARE:.0%} of each edition's prose and at least"
    f" {MIN_SHARED_PROSE:,} characters written once"
)


def pair(name: str, book: str, coq: str, lean: str) -> Unit:
    """A unit of a Coq chapter (``plf/Equiv``) and a Lean one."""
    coq_volume, coq_chapter = coq.split("/")
    lean_volume, lean_chapter = lean.split("/")
    return Unit(
        name,
        f"common/{book}",
        (
            Instance("coq", coq_volume, coq_chapter),
            Instance("lean", lean_volume, lean_chapter),
        ),
    )


def twins(name: str, first: str, second: str) -> Unit:
    """A unit of two chapters of the Lean edition."""
    a_volume, a_chapter = first.split("/")
    b_volume, b_chapter = second.split("/")
    return Unit(
        name,
        "lean/common",
        (
            Instance("lean", a_volume, a_chapter),
            Instance("lean", b_volume, b_chapter),
        ),
    )


# Every pair of chapters that tell the same text.
CANDIDATE_UNITS = (
    pair("preface", "lf", "lf/Preface", "lf/Preface"),
    pair("basics", "lf", "lf/Basics", "lf/Basics"),
    pair("induction", "lf", "lf/Induction", "lf/Induction"),
    pair("lists", "lf", "lf/Lists", "lf/Lists"),
    pair("poly", "lf", "lf/Poly", "lf/Poly"),
    pair("tactics", "lf", "lf/Tactics", "lf/Tactics"),
    pair("logic", "lf", "lf/Logic", "lf/Logic"),
    pair("indprop", "lf", "lf/IndProp", "lf/IndProp"),
    pair("proofobjects", "lf", "lf/ProofObjects", "lf/ProofObjects"),
    pair("postscript", "lf", "lf/Postscript", "lf/Postscript"),
    pair("imp", "lf", "lf/Imp", "hl/Imp"),
    pair("equiv", "plf", "plf/Equiv", "hl/Equiv"),
    pair("hoare", "plf", "plf/Hoare", "hl/Hoare"),
    pair("hoare2", "plf", "plf/Hoare2", "hl/Hoare2"),
    pair("smallstep", "plf", "plf/Smallstep", "ts/Smallstep"),
    pair("types", "plf", "plf/Types", "ts/Types"),
    pair("stlc", "plf", "plf/Stlc", "ts/Stlc"),
    pair("stlcprop", "plf", "plf/StlcProp", "ts/StlcProp"),
    pair("morestlc", "plf", "plf/MoreStlc", "ts/MoreStlc"),
    pair("sub", "plf", "plf/Sub", "ts/Sub"),
    pair("references", "plf", "plf/References", "ts/References"),
    twins("slang", "hl/Slang", "ts/Slang"),
    twins("preface", "hl/Preface", "ts/Preface"),
)

# The units the editions write once: the candidates that meet
# ``SHARE_CRITERIA``.  Left out: lf/Preface (3%), lf/Basics (0%),
# lf/Induction (18%), lf/Tactics (8%), lf/Postscript (4%) and lf/Imp with
# hl/Imp (17% of the Coq chapter).
SHARED_NAMES = frozenset(
    (
        ("common/lf", "lists"),
        ("common/lf", "poly"),
        ("common/lf", "logic"),
        ("common/lf", "indprop"),
        ("common/lf", "proofobjects"),
        ("common/plf", "equiv"),
        ("common/plf", "hoare"),
        ("common/plf", "hoare2"),
        ("common/plf", "smallstep"),
        ("common/plf", "types"),
        ("common/plf", "stlc"),
        ("common/plf", "stlcprop"),
        ("common/plf", "morestlc"),
        ("common/plf", "sub"),
        ("common/plf", "references"),
        ("lean/common", "slang"),
        ("lean/common", "preface"),
    )
)
SHARED_UNITS = tuple(
    unit
    for unit in CANDIDATE_UNITS
    if (unit.directory, unit.name) in SHARED_NAMES
)
# The directories of the shared texts.
SHARED_DIRECTORIES = tuple(
    sorted({unit.directory for unit in CANDIDATE_UNITS})
)

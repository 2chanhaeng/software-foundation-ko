# Software Foundations in Korean (AI translation)

[한국어](README.md) | **English**

An **unofficial Korean translation** of the
[Software Foundations](https://softwarefoundations.cis.upenn.edu/) series, in
two editions:

- the **Coq (Rocq) edition**: all seven volumes of the original Software
  Foundations, written in Rocq (formerly Coq);
- the **Lean edition**: the original Software Foundations in Lean, following
  the original series' volumes and chapter order. The base chapters of
  volume 1, Logical Foundations, and volume 2, Programming Language
  Foundations, are translated from
  [Software Foundations in Lean](https://github.com/plclub/sf-in-lean);
  the other chapters (those added to volumes 1 and 2; all of volume 3,
  Verified Functional Algorithms; all of volume 4, Property-Based Testing;
  all of volume 6, Separation Logic Foundations; all of volume 7, Security
  Foundations) are chapters of the original series that this edition ports
  to Lean. The chapters (three of volume 2) and the volume (volume 5) it
  does not port have notice chapters in their places that say why
  ([State of the Lean edition](#state-of-the-lean-edition)).

> [!WARNING]
> The first draft of this translation is a **machine translation produced by
> AI (Anthropic's Claude)**. The maintainer is reading through it and fixing
> problems, but mistranslations and awkward sentences may remain. When something looks wrong, compare it
> with the original. The original authors have not reviewed or endorsed this
> translation.

## Download

The book files are not committed to this repository; they are published on
the [Releases](../../releases/latest) page when a release is made. Each
edition is one combined volume made from the Typst manuscripts in `typst/`,
as a DRM-free EPUB 3 e-book, a PDF, a static web site with an HTML file per
chapter, and GitHub Markdown (see [Releases](#releases)).

| File | Contents |
|---|---|
| `software-foundations-ko-coq.epub` | Coq (Rocq) edition, all seven volumes in one book, EPUB |
| `software-foundations-ko-coq.pdf` | Coq (Rocq) edition, all seven volumes in one book, PDF |
| `software-foundations-ko-coq-html.zip` | Coq (Rocq) edition, all seven volumes in one book, static HTML site (open `index.html`) |
| `software-foundations-ko-coq-markdown.zip` | Coq (Rocq) edition, all seven volumes in one book, GitHub Markdown |
| `software-foundations-ko-lean.epub` | Lean edition, the seven volumes in one book (volume 5 a notice only), EPUB |
| `software-foundations-ko-lean.pdf` | Lean edition, the seven volumes in one book, PDF |
| `software-foundations-ko-lean-html.zip` | Lean edition, the seven volumes in one book, static HTML site |
| `software-foundations-ko-lean-markdown.zip` | Lean edition, the seven volumes in one book, GitHub Markdown |

Files of single volumes are not published; you can make a volume yourself
with the commands in
[Building from the Typst manuscripts](#building-from-the-typst-manuscripts).
Releases made before the release workflow moved to the Typst manuscripts hold
EPUBs and PDFs (in light and dark colors) made from the former Verso books
(since removed), whose Lean edition is the translation of the three volumes of
Software Foundations in Lean only. Releases older still, if there are any,
hold only the Coq edition's EPUBs made by the
[legacy EPUB pipeline](#legacy-epub-pipeline-coq-edition) (seven volumes and
one all-in-one).

## Reporting translation problems

If you find something wrong with the translation, feel free to open an
[issue](../../issues/new/choose). The "Translation issue" form makes this
easy.

- mistranslations (the meaning is wrong)
- sentences that are correct but unnatural or hard to read in Korean
- a term translated differently in different chapters (see the
  [glossary](glossary.md))
- missing sentences, broken formatting, wrong links

Please give the **location** (Coq or Lean edition, volume, chapter, section
heading) and paste **the sentence in question** so that it can be found. A
suggested translation is very welcome. The maintainer reviews the reports and
fixes the translation.

## Original

### Coq (Rocq) edition

- Source: <https://softwarefoundations.cis.upenn.edu/>
- Translated edition: the versions below (built 2026-08-24)
- License: MIT. The full text of the original license is on the
  "판권 및 라이선스" (colophon) page of every volume.

| Vol. | Title | Authors | Version |
|---|---|---|---|
| 1 | Logical Foundations | Benjamin C. Pierce et al. | 7.1 |
| 2 | Programming Language Foundations | Benjamin C. Pierce et al. | 7.1 |
| 3 | Verified Functional Algorithms | Andrew W. Appel | 2.1 |
| 4 | QuickChick: Property-Based Testing in Rocq | Leonidas Lampropoulos, Benjamin C. Pierce | 2.1 |
| 5 | Verifiable C | Andrew W. Appel, Lennart Beringer, Qinxiang Cao | 2.1 |
| 6 | Separation Logic Foundations | Arthur Charguéraud | 3.1 |
| 7 | Security Foundations | Cătălin Hriţcu, Yonghyun Kim | 1.2 |

### Lean edition

- Source: <https://github.com/plclub/sf-in-lean>
- Translated edition: version 0.1.0, commit `a911f31` (2026-12-14); the full
  commit is in volume 1's license chapter (`typst/lean/lf/license.typ`).
- License: Apache License 2.0. Its full text and the original's NOTICE are in
  `typst/lean/LICENSE` and `typst/lean/NOTICE` (copies of the same files of
  the former Verso books).

| Vol. | Title | Authors |
|---|---|---|
| 1 | Logical Foundations | Mike Hicks, Benjamin C. Pierce et al. |
| 2 | Hoare Logic | Mike Hicks, Benjamin C. Pierce et al. |
| 3 | Type Systems | Mike Hicks, Benjamin C. Pierce et al. |

The Lean edition in `typst/lean/` places the chapters of these three volumes
in volumes 1 and 2 of the original series. The former Verso books' Lean
edition kept the three volumes as they are.

### State of the Lean edition

The Lean edition in `typst/lean/` follows the original series' volumes and
their numbers: volume 1, Logical Foundations; 2, Programming Language
Foundations; 3, Verified Functional Algorithms; 4, Plausible: Property-Based
Testing in Lean; 5, Verifiable C (a notice only); 6, Separation Logic
Foundations; 7, Security Foundations. The base chapters of volumes 1 and 2 are translated from the three volumes
of Software Foundations in Lean (Logical Foundations, Hoare Logic, Type
Systems) and placed in the original series' volumes and order; the other
chapters are the original series' (Coq) chapters ported to Lean. UsingLean,
Automation, Typeclasses and Slang are chapters of Software Foundations in
Lean that the original series does not have: this edition's additions, as
each volume's front matter says. Volume 4 covers Lean's library Plausible instead of
the Rocq tool QuickChick that the original covers; its QuickChickTool
chapter, on QuickChick's command-line tool, covers `qctool`
(`lean/qctool/`), a tool that does the same work, which this edition wrote
in Lean. Volume 6 uses
core Lean and a small support module, `SLF.TLC`, instead of the Coq library
TLC that the original uses. The Lean code of
the ported chapters is new, written from the Coq code, with the exercises
left blank as in the original; where it deliberately differs from the Coq
chapter, and why, is recorded per chapter in `lean/deviations/`. All Lean
code is checked with Lean 4.37.1 (`lean/`).

| Vol. | Translated from Software Foundations in Lean | Ported in this edition |
|---|---|---|
| 1 Logical Foundations | Basics, Induction, UsingLean, Lists, Poly, Tactics, Logic, IndProp, ProofObjects, Automation, Typeclasses, Slang, Imp, Postscript, some sections of the Preface | Roadmap, Preface, Maps, IndPrinciples, CurryHoward, Rel, ImpParser, ImpCEvalFun, Extraction, Auto, AltAuto, Bib |
| 2 Programming Language Foundations | Equiv, Hoare, Hoare2, Slang, Smallstep, Types, Stlc, StlcProp, MoreStlc, Sub, References | Roadmap, Preface, HoareAsLogic, Typechecking, Records, RecordSub, Norm, PE, Postscript, Bib |
| 3 Verified Functional Algorithms | — | every chapter of volume 3 of the original series (Roadmap, Preface, Perm … Color) |
| 4 Plausible: Property-Based Testing in Lean | — | every chapter of volume 4 of the original series (Preface, Introduction, Typeclasses, QC, TImp, QuickChickTool, QuickChickInterface, Postscript, Bib) |
| 5 Verifiable C | — | none (one notice chapter; see below) |
| 6 Separation Logic Foundations | — | every chapter of volume 6 of the original series (Roadmap, Preface, Basic … Bib, and the library chapters LibSepReference, LibSepFmap, LibSepVar, LibSepSimpl, LibSepMinimal) |
| 7 Security Foundations | — | every chapter of volume 7 of the original series (Roadmap, Preface, Noninterference, StaticIFC, SpecCT, Postscript, Bib) |

Every chapter of the original series is in its place in the Lean edition;
none is silently missing. Where this edition does not port a chapter or a
volume, a notice chapter of its own stands in its place: what the original
chapter is, why it is not ported, and where to read it.

- Volume 2's LibTactics, UseTactics and UseAuto (after Bib), on Rocq's
  tactic library and automation, which a Lean reader does not need. The
  notices give, for each tactic of the original, the core Lean tactics that
  do the same and the section of volume 1 that teaches them.
- All of volume 5, Verifiable C, which verifies C programs with Rocq's VST.
  No counterpart of VST exists for Lean yet, so it cannot be ported; volume
  5 is one notice chapter.

Each volume's license chapter also lists which chapters were ported, and from
where.

### Notes on the translation

- Code, identifiers and tactic names are left untranslated. In the Lean code
  that comes from the original, only the comments are translated; in
  `typst/lean/` some of it is changed for Lean 4.37.1 (the changes are
  recorded in `lean/records/`). The code of the former Verso books' Lean
  edition was exactly the original's (Lean 4.34.0).
- No exercise solutions are included; as in the original, they are left as
  `(* 여기를 채우세요 *)` ("fill in here") in the Coq edition and as `sorry`
  or `--  여기를 채우세요` in the Lean edition. The original authors ask that solutions not
  be posted publicly, so please keep them out of issues and pull requests as
  well.
- The Lean edition is made in the student variant only, of the original's
  four. What that variant does not show, such as lecture notes, notes for
  instructors and solutions, is left in English.
- Some things in the EPUBs and PDFs on the Releases page differ from the
  original web pages. In the Coq edition, folded proofs are expanded and
  there is no index page. In the Lean edition, quiz answers and folded blocks
  are shown expanded, and the EPUB leaves out what appeared when hovering
  over or clicking Lean code (types, proof states and so on).
- The covers and the chapter dependency diagrams (roadmaps) are redrawn as
  SVG with their text translated into Korean. The only bitmaps left are the
  background photographs of the Coq edition's covers; the Lean edition's
  cover is vector graphics only.

## License

- The Coq edition's translation and the source code of this repository are
  distributed under the same MIT License as the original, out of respect for
  its license. See [LICENSE](LICENSE) for the full text.
- The Lean edition's Typst manuscripts (`typst/lean/`) and the code in
  `lean/` that comes from Software Foundations in Lean are distributed under
  the same Apache License 2.0 as their original; the full license text and
  the original's NOTICE are in [typst/lean/LICENSE](typst/lean/LICENSE) and
  [typst/lean/NOTICE](typst/lean/NOTICE). The exceptions are the chapters
  this edition ported from the original series (listed in each volume's
  license chapter), the notice
  chapters this edition wrote, all of volumes 3, 4, 5, 6 and 7
  (`typst/lean/vfa/`, `typst/lean/qc/`, `typst/lean/vc/`,
  `typst/lean/slf/`, `typst/lean/secf/`), volume 4's command-line tool
  `qctool` (`lean/qctool/`) and the support module `SLF.TLC` that volume
  6's Lean code uses (`lean/support/SLF/`), which are under the original
  series' MIT License.
  Plausible, the library volume 4's Lean code imports, is not part of this
  repository and is distributed under the Apache License 2.0.
  [LICENSE](LICENSE) gives the exact scope.
- The former Verso books' Lean edition (now only in the git history) was
  under the same Apache License 2.0 as its original, too.

## Repository layout

| Path | Contents |
|---|---|
| `typst/` | **The manuscripts being edited.** The Typst manuscripts of both editions (`typst/coq/`, seven volumes; `typst/lean/`, seven, volume 5 a notice only) and their library `typst/lib/`. Chapters both editions write in the same sentences keep that text once, in `typst/common/`. Everything the books need (figures, the covers `typst/coq/cover.svg` and `typst/lean/cover.svg`) is inside ([typst/README.md](typst/README.md), in Korean) |
| `typst-press/`, `typst-press.toml` | The tool (Rust) that makes EPUBs and Markdown from Typst's HTML export, and its configuration ([typst-press/README.md](typst-press/README.md)) |
| `lean/` | The harness that takes the Lean edition's code out of the manuscripts and checks it with Lean 4.37.1, the workspace for porting further chapters of the original series (`lean/staging/`, empty now), and per ported chapter the record of where it differs from the Coq edition and why (`lean/deviations/`) ([lean/PORTING.md](lean/PORTING.md)) |
| `lean/qctool/` | `qctool`, the command-line tool of volume 4's QuickChickTool chapter: a mutation-testing tool modelled on QuickChick's, written in Lean by this edition (a Lake project, MIT), with its example `examples/stack-compiler` ([lean/qctool/README.md](lean/qctool/README.md)) |
| `glossary.md` | Glossary that keeps terminology consistent across chapters translated separately |
| `glossary-collected.md` | Terms introduced during translation, including those translated differently in different chapters |
| `translation-guide.md` | Translator guide of the Coq edition: file format, placeholder rules, style |
| `translation-guide-lean.md` | Translator guide of the Lean edition: what is translated and what stays as it is |
| `work/<vol>/<chapter>/ko/*.xml` | **The Coq edition's translation.** Edit these files to fix it |
| `work/<vol>/<chapter>/src/*.xml` | The source segments with the same numbers (paired with `ko/`) |
| `work/<vol>/<chapter>/{skeleton.xml,segments.json}` | Chapter skeleton and segment data extracted from the original |
| `images/<vol>/roadmap.svg` | Roadmaps redrawn in Korean (volumes 1, 2, 3, 6 and 7); fix text inside the pictures here |
| `tools/` | Python tools: the Typst build (`sf_typst_build.py`), gathering the release files (`sf_release.py`), the legacy EPUB pipeline (not used for releases), and the converter that made the Typst manuscripts from Verso (`sf_typst.py`, unusable now, without the Verso books) |
| `.github/workflows/release.yml` | Workflow that makes both editions' combined EPUBs, PDFs, HTML sites and Markdown from the Typst manuscripts and uploads them to a Release when a tag is pushed; `.github/actions/setup-typst/` is its step that installs Typst ([Releases](#releases)) |
| `.github/release-notes.md` | Template of the release notes; `tools/sf_release.py` fills in the list of files and the commit |

The former Verso edition (the books in `verso/`: the Coq edition's seven
volumes, the Lean edition's three, and their covers) and the tools only it
used (`sfverso/`, `verso-press.toml`, `tools/sf_verso.py`,
`tools/sf_lean_check.py` and others) have been removed. They remain in the
git history, in commit `88771b8` (the books under `books/`).

## Building

Run every command from the repository root.

### Building from the Typst manuscripts

Makes PDFs, HTML (one file) and bundles (one HTML file per chapter) from the
manuscripts in `typst/`. You need [Typst](https://typst.app/) 0.15.1 and
[uv](https://docs.astral.sh/uv/). This path (the manuscripts,
`typst-press.toml`, the harness in `lean/`, the tests, the release workflow)
reads no manuscript or figure outside `typst/` and `lean/`.

```sh
uv run tools/sf_typst_build.py                                # both editions, PDF and HTML: _typst/coq/, _typst/lean/
uv run tools/sf_typst_build.py coq/lf lean/vfa --format pdf   # single volumes, one format
```

The outputs are `_typst/<target>/book.pdf`, `book.html`, and `bundle/` and
`site/` (with `--format bundle`: the bundle as Typst writes it, and the HTML
site, whose figures drawn in currentColor are in their pages). A target is an edition (`coq`, `lean`), one of its volumes
(`coq/plf`, `lean/plf`, …) or a sample (`sample/coq`).

The PDFs take their fonts from those installed on the machine that builds
them (`--show-fonts` shows which), and the HTML uses the reader's fonts. To
name fonts, set `text` (text, headings, table of contents) and `code` (code)
in `[fonts]` of `typst-press.toml`, or of `typst-press.local.toml`, which
wins over it and stays on one machine (it is not committed), as values of
CSS `font-family`; the PDFs, the HTML and the EPUBs follow them. See "글꼴"
(fonts) in [typst/README.md](typst/README.md#글꼴).

```toml
[fonts]
text = '"Noto Serif KR", serif'
code = '"D2Coding", monospace'
```

typst-press makes the EPUBs and GitHub Markdown from the bundles (you need
Rust and cargo):

```sh
uv run tools/sf_typst_build.py coq lean --format bundle
cargo run --release --manifest-path typst-press/Cargo.toml   # the two books of typst-press.toml
```

The outputs are `_typst/dist/software-foundations-ko-coq.epub`, `…-lean.epub`,
`_typst/markdown/coq/` and `_typst/markdown/lean/`.

The Lean edition's Lean code is checked from the manuscripts (you need elan
and lake):

```sh
python3 lean/tools/sfl.py check LF.Maps   # one chapter, with Lean 4.37.1
python3 lean/tools/sfl.py check --all     # every chapter of the manuscripts, and those in lean/staging/
```

[lean/PORTING.md](lean/PORTING.md) explains how to port a chapter and how a
ported chapter goes into the manuscripts.

### Releases

Pushing a tag that starts with `v`, such as `v1.0.0`, makes GitHub Actions
(`.github/workflows/release.yml`) make the eight files of the two combined
volumes from the manuscripts in `typst/` (EPUB, PDF, HTML site zip, Markdown
zip) and upload them to the Release of that tag. The release is created when
it does not exist; otherwise files of the same names are replaced. The
release notes are written by `tools/sf_release.py` from the template
`.github/release-notes.md`, with the list of files and the commit filled in.
Running the workflow by hand from the Actions tab only builds, and keeps the
eight files and the release notes as an artifact (`books`).

The workflow has four jobs; the release is published only when the first
three pass.

| Job | Runner | What it does |
|---|---|---|
| `test` | Ubuntu 24.04 | `uv run --with lxml --with pytest pytest tools/tests -q`, `cargo test --manifest-path typst-press/Cargo.toml` |
| `lean` | Ubuntu 24.04 | `python3 lean/tools/sfl.py build LF PLF VFA QC SLF SECF`, `sfl.py check --all` (no errors and no warnings), `lake test` in `lean/qctool` |
| `books` | Ubuntu 24.04 | makes the eight files with the commands below and checks the EPUBs with EPUBCheck |
| `release` | Ubuntu 24.04 | for a tag only, uploads the files of `books` to the Release |

The commands of `books`, in order, which also make the files by hand:

```sh
uv run tools/sf_typst_build.py coq lean --format pdf,bundle --fonts auto
cargo run --release --locked --manifest-path typst-press/Cargo.toml -- --strict
uv run tools/sf_release.py --repo-url https://github.com/2chanhaeng/software-foundation-ko --commit "$(git rev-parse HEAD)"
```

The outputs are the eight files and `notes.md` in `_typst/release/`. The
workflow sets `SOURCE_DATE_EPOCH` to the commit's time, so that a commit
always makes the same files (the zips, too, have a fixed order and time).

- The tools are pinned: Typst 0.15.1 (the download's SHA-256 is checked),
  Rust 1.100.1, uv 0.14.0 with Python 3.12, elan 4.2.4 with the Lean of
  `lean/lean-toolchain`, D2Coding 1.4.0, EPUBCheck 5.4.0. Actions by others
  are pinned by commit hash.
- The PDFs take their fonts from those installed on the runner (`--fonts
  auto`, the candidates of `typst/lib/fonts.typ`). `books` installs open
  fonts of Ubuntu with apt: Noto Serif/Sans CJK KR for Hangul
  (`fonts-noto-cjk`), DejaVu Sans for symbols (`fonts-dejavu-core`) and Noto
  Color Emoji (`fonts-noto-color-emoji`); it downloads only D2Coding, for
  code. It shows the fonts it chose in the log, and fails if a role has no
  font with Hangul or if code goes without D2Coding. Libertinus Serif,
  DejaVu Sans Mono and New Computer Modern Math are embedded in Typst. No
  Apple font is embedded in the released PDFs (they used to be made with
  the fonts of a macOS runner). The fonts from apt are those of Ubuntu
  24.04.
- The EPUBs are also checked with W3C EPUBCheck, but its findings do not
  block a release.
- The Lean builds (`.lake`) and the Rust builds are cached. A run for a tag
  can restore the default branch's caches but not another tag's, so running
  the workflow by hand on `main` before tagging spares the release from
  building the Lean libraries again.

### Legacy EPUB pipeline (Coq edition)

The Python pipeline that used to make the EPUBs on the Releases page; the
release workflow now uses the Typst manuscripts instead ([Releases](#releases)). You need
[uv](https://docs.astral.sh/uv/). Dependencies (lxml and others) are installed
automatically from each script's inline metadata. The original is not stored
in this repository; it is downloaded from the original site and checked by
hash to be the edition that was translated.

```sh
uv run tools/sf_fetch.py            # download the original volumes into original/
uv run tools/sf_cover.py            # render the cover SVGs to the cover.jpg beside them (needs Inkscape)
uv run tools/sf_build_chapter.py    # validate translations + 118 chapter EPUBs → build/chapters/
uv run tools/sf_merge.py            # 7 volumes + 1 all-in-one → dist/
uv run tools/sf_check.py            # structural EPUB check
```

`sf_merge.py` puts the `cover.jpg` next to `verso/coq/cover.svg` and each
`verso/coq/<vol>/cover.svg` into the EPUBs as e-reader library thumbnails.
These JPEG files are not in the repository, so make them with `sf_cover.py`
first. Those covers were removed with the Verso books, so `sf_cover.py` and
`sf_merge.py` do not run now.

After fixing a translation in `work/<vol>/<chapter>/ko/NNN.xml`, rebuild only
that chapter and merge again:

```sh
uv run tools/sf_build_chapter.py lf Basics
uv run tools/sf_merge.py lf all     # rebuild only volume 1 and the all-in-one
```

Other commands:

```sh
uv run tools/sf_status.py --pending        # chapters without an EPUB yet
uv run tools/sf_extract.py lf Basics       # re-extract segments (ko/ is left alone)
uv run --with lxml --with pytest pytest tools/tests
```

#### How it works

1. **Extract** (`sf_extract.py`): takes the translatable text (prose,
   headings, code comments) out of the coqdoc HTML as segments, leaving a
   marked skeleton (`skeleton.xml`). Inline code becomes placeholders such as
   `<c1>…</c1>` so that translation cannot damage it.
2. **Translate**: one translator (an AI subagent) per chapter turned
   `src/NNN.xml` into `ko/NNN.xml` following `glossary.md` and
   `translation-guide.md`. Boilerplate such as exercise headings and
   `(* FILL IN HERE *)` comments is translated mechanically by the tools.
3. **Build chapters** (`sf_build_chapter.py`): checks for missing segments,
   placeholder mismatches and unbalanced tags, then fills the skeleton and
   writes a one-chapter EPUB.
4. **Merge** (`sf_merge.py`): concatenates the chapter EPUBs mechanically in
   the original table-of-contents order. The translated text is not touched;
   only cross-chapter links that pointed at the original site become links
   inside the book. Cover, title page, table of contents, chapter dependency
   diagram and colophon are added.

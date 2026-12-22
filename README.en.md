# Software Foundations in Korean (AI translation)

[한국어](README.md) | **English**

An **unofficial Korean translation** of the
[Software Foundations](https://softwarefoundations.cis.upenn.edu/) series, in
two editions:

- the **Coq (Rocq) edition**: all seven volumes of the original Software
  Foundations, written in Rocq (formerly Coq);
- the **Lean edition**: the three volumes of
  [Software Foundations in Lean](https://github.com/plclub/sf-in-lean)
  (Logical Foundations, Hoare Logic, Type Systems).

> [!WARNING]
> The first draft of this translation is a **machine translation produced by
> AI (Anthropic's Claude)**. The maintainer is reading through it and fixing
> problems, but mistranslations and awkward sentences may remain. When something looks wrong, compare it
> with the original. The original authors have not reviewed or endorsed this
> translation.

## Download

The EPUB and PDF files are not committed to this repository; they are
published on the [Releases](../../releases/latest) page when a release is
made. Each edition is one combined volume, made by
[verso-press](https://github.com/2chanhaeng/verso-press) as a DRM-free EPUB 3
e-book and as PDFs in light and dark colors (see [Releases](#releases)).

| File | Contents |
|---|---|
| `software-foundations-ko-coq.epub` | Coq (Rocq) edition, all seven volumes in one book, EPUB |
| `software-foundations-ko-coq.pdf` | Coq (Rocq) edition, all seven volumes in one book, PDF in light colors |
| `software-foundations-ko-coq-dark.pdf` | Coq (Rocq) edition, all seven volumes in one book, PDF in dark colors |
| `software-foundations-ko-lean.epub` | Lean edition, the three volumes in one book, EPUB |
| `software-foundations-ko-lean.pdf` | Lean edition, the three volumes in one book, PDF in light colors |
| `software-foundations-ko-lean-dark.pdf` | Lean edition, the three volumes in one book, PDF in dark colors |

Files of single volumes and the web site are not published. You can make the
web site yourself with the commands in
[Building with verso-press](#building-with-verso-press). Releases made before
the release workflow moved to verso-press, if there are any, hold only the
Coq edition's EPUBs made by the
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
  commit is in `books/lean/UPSTREAM`.
- License: Apache License 2.0. Its full text and the original's NOTICE are in
  `books/lean/LICENSE` and `books/lean/NOTICE`.

| Vol. | Title | Authors |
|---|---|---|
| 1 | Logical Foundations | Mike Hicks, Benjamin C. Pierce et al. |
| 2 | Hoare Logic | Mike Hicks, Benjamin C. Pierce et al. |
| 3 | Type Systems | Mike Hicks, Benjamin C. Pierce et al. |

### Notes on the translation

- Code, identifiers and tactic names are left untranslated. The Lean code of
  the Lean edition is exactly the original's; only the comments inside it are
  translated.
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
- The Lean edition (`books/lean/`) is distributed under the same Apache
  License 2.0 as its original. Its files are modified versions of the
  original's; the full license text and the original's NOTICE are in
  [books/lean/LICENSE](books/lean/LICENSE) and
  [books/lean/NOTICE](books/lean/NOTICE). See
  [books/lean/README.md](books/lean/README.md) (in Korean) for details.

## Repository layout

| Path | Contents |
|---|---|
| `books/coq/` | The [Verso](https://github.com/leanprover/verso) books of the Coq edition, one Lake project per volume; for now generated from `work/` by `tools/sf_verso.py` ([books/coq/README.md](books/coq/README.md)) |
| `books/coq/cover.svg`, `books/coq/<vol>/cover.svg` | The Coq edition's covers (all volumes, and each volume), redrawn in Korean and kept by hand; fix text inside the pictures here |
| `books/lean/` | The Verso books of the Lean edition (`lf`, `hl`, `ts`), the package `_sfl` that they share, and the Lean edition's cover `cover.svg` ([books/lean/README.md](books/lean/README.md)) |
| `sfverso/` | Lean package shared by the Coq edition's books (`coq` code blocks, anchors, SVG figures), with a copy of verso-press's export step |
| `verso-press.toml` | [verso-press](https://github.com/2chanhaeng/verso-press) configuration: two combined volumes, `software-foundations-ko-coq` (Coq edition) and `software-foundations-ko-lean` (Lean edition) |
| `glossary.md` | Glossary that keeps terminology consistent across chapters translated separately |
| `glossary-collected.md` | Terms introduced during translation, including those translated differently in different chapters |
| `translation-guide.md` | Translator guide of the Coq edition: file format, placeholder rules, style |
| `translation-guide-lean.md` | Translator guide of the Lean edition: what is translated and what stays as it is |
| `work/<vol>/<chapter>/ko/*.xml` | **The Coq edition's translation.** Edit these files to fix it |
| `work/<vol>/<chapter>/src/*.xml` | The source segments with the same numbers (paired with `ko/`) |
| `work/<vol>/<chapter>/{skeleton.xml,segments.json}` | Chapter skeleton and segment data extracted from the original |
| `images/<vol>/roadmap.svg` | Roadmaps redrawn in Korean (volumes 1, 2, 3, 6 and 7); fix text inside the pictures here |
| `tools/` | Python tools: the legacy EPUB pipeline (not used for releases), the Coq edition's Verso converter (`sf_verso.py`), the Lean edition's checker (`sf_lean_check.py`) |
| `.github/workflows/release.yml` | Workflow that makes both editions' combined EPUBs and PDFs with verso-press and uploads them to a Release when a tag is pushed ([Releases](#releases)) |
| `.github/release-notes.md` | Template of the release notes; verso-press fills in the list of files and the commit |

## Building

Run every command from the repository root.

### Building with verso-press

verso-press makes a web site of both editions' Verso books, and one combined
EPUB and PDF per edition. You need the Lean tools (elan, lake) and verso-press,
built once next to this repository (`../verso-press`). Highlighting the Coq
code of the Coq edition needs Pygments' `pygmentize` 2.21.0, and printing the
PDFs needs a Chromium-based browser. The first build and the details of each
edition are in [books/coq/README.md](books/coq/README.md#빌드) and
[books/lean/README.md](books/lean/README.md#빌드) (in Korean).

```sh
(cd sfverso && lake build)                # the package shared by the Coq edition
(cd books/lean/lf && lake build)          # the Lean edition: lf, hl, ts, one at a time
(cd books/lean/hl && lake build)
(cd books/lean/ts && lake build)

VP=../verso-press/.lake/build/bin/verso-press
$VP build    # the ten books in turn: lake exe <book> --depth 2 --with-html-single
$VP site     # _site/ (Coq edition: lf/, plf/, …; Lean edition: lean-lf/, lean-hl/, lean-ts/)
$VP epub     # _dist/software-foundations-ko-coq.epub, _dist/software-foundations-ko-lean.epub
$VP pdf      # _dist/software-foundations-ko-coq.pdf, …-dark.pdf, and the same for Lean
$VP all      # site + epub + pdf
```

Add `--volume software-foundations-ko-coq` or
`--volume software-foundations-ko-lean` to work on one edition only.
`$VP info` shows the two combined volumes, their books and their covers.

To check the Lean edition's translation against the original (with the
original repository in `../sf-in-lean`):

```sh
uv run tools/sf_lean_check.py --all
```

### Releases

Pushing a tag that starts with `v`, such as `v1.0.0`, makes GitHub Actions
(`.github/workflows/release.yml`) run the tests, build the ten books with Lean
through verso-press, make the six EPUB and PDF files of the two combined
volumes, and upload them to the Release of that tag. The release is created
when it does not exist; otherwise files of the same names are replaced. The
release notes are written by verso-press from the template
`.github/release-notes.md`, with the list of files and the commit filled in.
Running the workflow by hand from the Actions tab only builds, and keeps the
six files as an artifact (`books`). No web site is made or published.

- verso-press comes from its GitHub Action (`2chanhaeng/verso-press@v1`). The
  action builds and caches verso-press, and provides elan, Pygments for the
  Coq code, and the runner's Google Chrome for printing the PDFs. The workflow
  also installs `fonts-noto-cjk` for the Korean PDFs.
- The EPUBs are also checked with W3C EPUBCheck, but its findings do not
  block a release.
- The Lean builds (`.lake`) of the two editions are cached separately. A run
  for a tag can restore the default branch's caches but not another tag's, so
  running the workflow by hand on `main` before tagging spares the release
  from building Verso again.

### Legacy EPUB pipeline (Coq edition)

The Python pipeline that used to make the EPUBs on the Releases page; the
release workflow now uses verso-press instead ([Releases](#releases)). You need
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

`sf_merge.py` puts the `cover.jpg` next to `books/coq/cover.svg` and each
`books/coq/<vol>/cover.svg` into the EPUBs as e-reader library thumbnails.
These JPEG files are not in the repository, so make them with `sf_cover.py`
first.

After fixing a translation in `work/<vol>/<chapter>/ko/NNN.xml`, rebuild only
that chapter and merge again:

```sh
uv run tools/sf_build_chapter.py lf Basics
uv run tools/sf_merge.py lf all     # rebuild only volume 1 and the all-in-one
uv run tools/sf_verso.py lf         # regenerate the Coq edition's Verso book books/coq/lf/ too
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

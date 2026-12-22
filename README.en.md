# Software Foundations in Korean (AI translation)

[한국어](README.md) | **English**

An **unofficial Korean translation** of all seven volumes of the
[Software Foundations](https://softwarefoundations.cis.upenn.edu/) series,
distributed as DRM-free EPUB 3 e-books.

> [!WARNING]
> The first draft of this translation is a **machine translation produced by
> AI (Anthropic's Claude)**. The maintainer is reading through it and fixing
> problems, but mistranslations and awkward sentences may remain. When something looks wrong, compare it
> with the original. The original authors have not reviewed or endorsed this
> translation.

## Download

The EPUB files are not committed to this repository; they are published on
the [Releases](../../releases/latest) page.

| File | Contents |
|---|---|
| `software-foundations-ko-vol1-lf.epub` | Vol. 1, Logical Foundations |
| `software-foundations-ko-vol2-plf.epub` | Vol. 2, Programming Language Foundations |
| `software-foundations-ko-vol3-vfa.epub` | Vol. 3, Verified Functional Algorithms |
| `software-foundations-ko-vol4-qc.epub` | Vol. 4, QuickChick: Property-Based Testing in Rocq |
| `software-foundations-ko-vol5-vc.epub` | Vol. 5, Verifiable C |
| `software-foundations-ko-vol6-slf.epub` | Vol. 6, Separation Logic Foundations |
| `software-foundations-ko-vol7-secf.epub` | Vol. 7, Security Foundations |
| `software-foundations-ko-all.epub` | All seven volumes in one book |

## Reporting translation problems

If you find something wrong with the translation, feel free to open an
[issue](../../issues/new/choose). The "Translation issue" form makes this
easy.

- mistranslations (the meaning is wrong)
- sentences that are correct but unnatural or hard to read in Korean
- a term translated differently in different chapters (see the
  [glossary](glossary.md))
- missing sentences, broken formatting, wrong links

Please give the **location** (volume, chapter, section heading) and paste
**the sentence in question** so that it can be found. A suggested
translation is very welcome. The maintainer reviews the reports and fixes
the translation.

## Original

- Source: <https://softwarefoundations.cis.upenn.edu/>
- Translated edition: the versions below (built 2026-08-24)
- License: MIT. The full text of the original license is on the
  "판권 및 라이선스" (colophon) page of every EPUB.

| Vol. | Title | Authors | Version |
|---|---|---|---|
| 1 | Logical Foundations | Benjamin C. Pierce et al. | 7.1 |
| 2 | Programming Language Foundations | Benjamin C. Pierce et al. | 7.1 |
| 3 | Verified Functional Algorithms | Andrew W. Appel | 2.1 |
| 4 | QuickChick: Property-Based Testing in Rocq | Leonidas Lampropoulos, Benjamin C. Pierce | 2.1 |
| 5 | Verifiable C | Andrew W. Appel, Lennart Beringer, Qinxiang Cao | 2.1 |
| 6 | Separation Logic Foundations | Arthur Charguéraud | 3.1 |
| 7 | Security Foundations | Cătălin Hriţcu, Yonghyun Kim | 1.2 |

Notes on the translation:

- Code, identifiers and tactic names are left untranslated.
- No exercise solutions are included; as in the original, they are left as
  `(* 여기를 채우세요 *)` ("fill in here"). The original authors ask that
  solutions not be posted publicly, so please keep them out of issues and
  pull requests as well.
- Some things differ from the original web pages to suit e-readers:
  identifier hyperlinks inside code are removed, folded proofs are expanded,
  and the index page is omitted.
- The covers and the chapter dependency diagrams (roadmaps) are redrawn as
  SVG with their text translated into Korean. The only remaining bitmaps
  are the cover background photographs.

## License

All translations and source code written in this repository are distributed
under the same MIT License as the original, out of respect for its license.
See [LICENSE](LICENSE) for the full text.

## Repository layout

| Path | Contents |
|---|---|
| `glossary.md` | Glossary that keeps terminology consistent across chapters translated separately |
| `glossary-collected.md` | Terms introduced during translation, including those translated differently in different chapters |
| `translation-guide.md` | Translator guide: file format, placeholder rules, style |
| `work/<vol>/<chapter>/ko/*.xml` | **The translation.** Edit these files to fix it |
| `work/<vol>/<chapter>/src/*.xml` | The source segments with the same numbers (paired with `ko/`) |
| `work/<vol>/<chapter>/{skeleton.xml,segments.json}` | Chapter skeleton and segment data extracted from the original |
| `images/<vol>/{cover,roadmap}.svg` | Covers and roadmaps redrawn in Korean; fix text inside the pictures here |
| `images/<vol>/cover.jpg` | `cover.svg` rendered for e-reader library thumbnails |
| `tools/` | EPUB build tools (Python) |
| `.github/workflows/release.yml` | Workflow that builds the EPUBs and uploads them to a Release when a tag is pushed |

## Building

You need [uv](https://docs.astral.sh/uv/). Dependencies (lxml) are installed
automatically from each script's inline metadata. Run every command from the
repository root. The original is not stored in this repository; it is
downloaded from the original site and checked by hash to be the edition that
was translated.

```sh
uv run tools/sf_fetch.py            # download the original volumes into original/
uv run tools/sf_build_chapter.py    # validate translations + 118 chapter EPUBs → build/chapters/
uv run tools/sf_merge.py            # 7 volumes + 1 all-in-one → dist/
uv run tools/sf_check.py            # structural EPUB check
```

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
uv run tools/sf_cover.py                   # render the cover SVGs to thumbnail JPEGs (needs Inkscape)
uv run --with lxml --with pytest pytest tools/tests
```

### How it works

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

### Releases

Pushing a tag that starts with `v`, such as `v1.0.0`, makes GitHub Actions
build the eight EPUBs and upload them to the Release of that tag. Running the
workflow by hand from the Actions tab only builds them and keeps the result
as an artifact.

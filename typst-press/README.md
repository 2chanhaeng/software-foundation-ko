# typst-press

typst-press turns the HTML that [Typst] exports into an EPUB 3 book and a
tree of GitHub-flavoured Markdown files. Typst writes the HTML (a bundle of
documents or one file); typst-press reads it with an HTML5 parser into a
small document model and writes the model out again, keeping what Pandoc
loses: links and anchors inside code, folded `<details>` boxes, and links
between the documents of a bundle.

It is the HTML-to-book half of [verso-press], ported to Rust for Typst's
output: the model, the writers, and the EPUB rules are verso-press's; the
reader is new.

[Typst]: https://typst.app/
[verso-press]: https://github.com/2chanhaeng/verso-press

```sh
cargo run --release -- -c typst-press.toml            # every book of the file
cargo run --release -- -c typst-press.toml -b mybook  # one book
cargo run --release -- site/ --name mybook --epub mybook.epub --markdown md/
```

## Input

Either kind of HTML export of Typst 0.15:

- **A bundle** (`typst compile --format bundle`): a directory of documents.
  Every `.html` file in it is read. The reading order comes from the table
  of contents (`<nav role="doc-toc">`, which `outline()` writes) of the
  entry document (`index.html` unless `entry` says otherwise): the entry
  first, then each document its entries lead to, depth first, each once.
  Entries that point into a document already listed are its sections.
  Documents the table of contents does not reach come last, with a warning.
  `pages` lists the documents instead.
- **A single file** (`typst compile --format html`): one document, split
  into pages at the headings that the first `split_depth` levels of its
  first table of contents lead to. Each page is named after its heading's
  id (`lf-Basics.html`) and takes the footnotes it refers to; links to ids
  are pointed at the page that holds them.

What typst-press relies on, all of which Typst 0.15.1 writes:

- headings `h1`–`h6` (a page's top heading becomes `h1` in the EPUB and `#`
  in Markdown), with ids where something links to them;
- the table of contents as `nav[role=doc-toc] > h* + ol > li > (div >)? a`,
  with the number in `span.prefix`;
- footnotes as `sup[role=doc-noteref] > a` and
  `section[role=doc-endnotes] li[id]` with `sup[role=doc-backlink]`;
- code as `pre` or `pre > code`, its language from `class="language-X"` or
  `data-lang`; inside code, `a[href]` is a link and an element with an `id`
  is an anchor (the shape a book library makes for linked code);
- images as `data:` URIs (Typst embeds every image), or as files of the
  bundle.

Elements are read by their tags; classes are read by the rules of the
configuration (`classes`). An element with a class that has no rule is
read by its tag with a warning, so nothing is dropped silently. Inline
styles, `<link>`, `<meta>`, and scripts are left out.

## Output

**EPUB 3.** `OEBPS/text/` holds one XHTML content document per page at the
path of its input (`lf/Basics.html` becomes `text/lf/Basics.xhtml`; a path
with other characters than ASCII letters, digits, `-`, `_`, `.`, and `/`
becomes `page-NNNN.xhtml`), `OEBPS/images/` the images (each image once,
however many documents embed it, named in order of first appearance), and
`OEBPS/nav.xhtml` the navigation: the pages in the nesting of the table of
contents (the volumes of a combined edition at the top), each with its
headings down to `toc_depth` levels. A cover (PNG, JPEG, or SVG) comes first.
Code keeps its links and anchors; with the `highlight` feature, code blocks
whose language has a grammar are highlighted as well (`tok-` classes around
the tokens, cut at the links, never across them). Folded `details` are shown
open, their summary as a label. Ids that XHTML does not accept are rewritten
(`n'` becomes `n_x27_`, and the links to them follow); an id that repeats on
a page keeps its first element, as in verso-press. Addresses of other sites
get the characters that URLs may not have (`<`, `>` in fragments, spaces)
percent-encoded. The stylesheet names no font but the generic `monospace` of
code, so that the reader's device chooses them, unless `[fonts]` names them
(below).

An SVG image drawn in `currentColor` goes into its page as `<svg>` instead of
an `<img>`, which shows it as a document of its own where `currentColor` is
black on any page: in the page, `currentColor` is the colour of the text,
and pure black and white in the light and the dark scheme (`.inline-image`
of the stylesheet). Only a safe part of SVG goes in: drawing and text
elements, geometry and presentation attributes, references only to the
drawing's own ids, and a `viewBox`; no script, event, style, class, link,
image of its own, or foreign content, and no DTD. A drawing with anything
else stays an `<img>`, with a warning. In the page its ids start with
`figure-N-` (N counts the page's SVG images), it is named by the image's
alternative text (`role="img"`, `aria-label`; hidden from screen readers
without one), it takes the `<img>`'s `width` and `height` and scales with
the page, and its page has the `svg` property. Such an image is not a file
of the EPUB; the Markdown keeps it as a file, as before.

Before it is written, the EPUB is checked: every XHTML file is well-formed,
ids are unique per file, every reference between files (`a`, `img`, `link`)
leads to a file of the book and, with a fragment, to an id in it, the
manifest lists exactly the files of the book, and it gives the `svg`
property to exactly the pages with SVG in them. A problem is an error, not a
warning. The archive is deterministic: `mimetype` first and stored, no extra
fields, fixed times (`--modified`, else `SOURCE_DATE_EPOCH`, else `modified`,
else `date`, else 1980-01-01).

**Markdown.** One `.md` file per page at the path of its input
(`lf/Basics.md`), images under `images/`, and a table of contents
(`SUMMARY.md`). The directory is replaced on every run; a directory that
typst-press did not write (it has no `.typst-press` file) is refused. What
Markdown cannot say follows verso-press:

| Content | Markdown |
| --- | --- |
| ids of headings and other elements | `<a id="…"></a>` before the text |
| links between pages | `[text](other.md#id)` |
| code blocks | fenced, with their language; **links inside code become text** (counted in the summary), anchors inside code become `<a id>` before the block, so links to them still land |
| emphasis that CommonMark would not read (`*(f x)*는`) | `<em>`, `<strong>` |
| boxes (`aside` rule) | block quotes |
| folded `details` | the summary in bold, then the content |
| footnotes | GFM footnotes `[^1]` |
| tables with merged cells or blocks in cells | HTML tables |
| figures | the content, then the caption in italics |
| definition lists | items with the term in bold |
| text that would read as markup | backslash escapes |

## Configuration

A TOML file: `[defaults]`, which every book takes, `[[books]]`, each with
the same keys over the defaults (`classes` are merged, a book's rules
winning), and `[fonts]`, which all the books share (below). Unknown keys are
errors. Paths are from the file's directory. A local file beside it
(`typst-press.local.toml`) is read over it (below).

| Key | Meaning |
| --- | --- |
| `name` | the book's name, `[A-Za-z0-9._-]` (books only) |
| `input` | a bundle directory or an HTML file (books only) |
| `epub`, `markdown` | where to write the EPUB and the Markdown tree; each is written only when given |
| `title` | default: the entry document's `<title>` |
| `language` | default: the entry document's `lang`, else `en` |
| `identifier` | `dc:identifier`; default `urn:typst-press:NAME`, with a warning |
| `authors` | a list; or `authors_class`: the texts of the elements of a class, each once, in reading order |
| `translators` | `dc:contributor` with the role `trl` |
| `publisher`, `rights`, `description`, `date` | the Dublin Core elements |
| `modified` | the time of `dcterms:modified` and of the archive's files |
| `cover` | a PNG, JPEG, or SVG file; an SVG must stand alone (no files it refers to, no scripts) |
| `entry` | the bundle's first document (default `index.html`) |
| `pages` | the bundle's documents in reading order, instead of its table of contents |
| `split_depth` | levels of a single file's table of contents that start pages (default 1) |
| `toc_depth` | heading levels below a page's title in the EPUB navigation (default 2) |
| `css`, `stylesheets` | rules and files after the default stylesheet |
| `classes` | rules for classes (below) |
| `markdown_toc` | the name of the Markdown table of contents (default `SUMMARY.md`) |
| `highlight`, `syntaxes` | highlight code (default `true`), with the Sublime Text grammars of these directories besides syntect's |

`classes` maps a class to an action, as in verso-press's `[classes]`:

- `keep`: read the element by its tag and keep the class (a `div` stays a
  `div` with its class, styled by `css`);
- `aside`: a box set apart (`div.aside` in the EPUB, a block quote in
  Markdown);
- `transparent`: the element's content in its place;
- `drop`: leave the element out (its id stays as an anchor);
- `code`: the element's text as code.

A rule can be a table, `{ action = "keep", separator = ", " }`, whose
separator goes between the element's child elements (authors written as
separate spans). The first class of an element that has a rule decides;
`language-*` classes need none. The built-in rule keeps `prefix`.

### Fonts

`[fonts]` names the font of the text (with the headings and the navigation)
and the font of code in the EPUB, as values of CSS's `font-family`, for all
the books of the file, as verso-press's `[fonts]` does:

```toml
[fonts]
text = '"Noto Serif KR", serif'
code = '"JetBrains Mono", monospace'
```

- A value is names of fonts, quoted when they have spaces, separated by
  commas; it may not hold `;`, `{`, `}`, `(`, `)`, `!`, `@`, `*`, or `/`
  outside quotes, nor `<`, `>`, a backslash, or a control character anywhere,
  so that it cannot leave its declaration, and its quotes must be closed. A
  value that breaks this is an error that names its key. An empty value
  (blank, too) is the same as none.
- The rules of the fonts end the EPUB's stylesheet, after the book's
  `stylesheets` and `css`. The text's font is set on `body`, from which the
  headings, the navigation, and everything else inherit it. The code's font
  is set on the selectors of every rule of the stylesheet that sets
  `font-family` to the generic `monospace` alone (once or twice): `code, pre,
  kbd, samp` of the default stylesheet, and the book's own rules that set
  text in monospace, such as `.bnf-kw { font-family: monospace, monospace; }`
  in this repository's `typst-press.toml` (a `strong`). Rules inside `@media`
  and other at-rules are not looked at, and other rules that set a font keep
  it: to give an element of `css` the font of code, set it in `monospace`
  alone. A lone `monospace` is written twice, as the default stylesheet does,
  because browsers shrink text whose only font is a lone `monospace`.
- typst-press puts **no font files** into the EPUB: a name only works where
  that font is installed on the reading device, and some reading systems put
  the reader's choice of fonts over the book's. Give a generic family
  (`serif`, `sans-serif`, `monospace`) last, for devices that lack the
  others.
- Without `[fonts]`, or with empty values, the stylesheet has no rules of
  fonts. Markdown has no fonts: `[fonts]` changes only the EPUB.

### The local file

Settings for one computer, such as fonts that only it has, go in the local
file beside the configuration file: `typst-press.local.toml` beside
`typst-press.toml` (`NAME.local.toml` beside `NAME.toml`). It is read over
the file whenever it exists, unless `--no-local` is given, and is not meant
to be committed. It has the same tables and keys, with paths from its own
directory (the file's), and its mistakes are errors that name it. Its keys
go over the file's as if they were written in it:

- `[defaults]` and `[fonts]` key by key, the local file's winning (an empty
  font, `text = ""`, takes the file's back to the reader's device);
  `classes` class by class;
- a book of the local file goes over the book of the file with the same
  `name` key by key (its `classes` class by class); a book with a name that
  the file lacks is a new book, after the file's. Every book of the local
  file needs a `name`, and no name may come twice;
- a list (`authors`, `translators`, `pages`, `stylesheets`, `syntaxes`)
  replaces the file's whole;
- a book's own key still wins over `[defaults]`, the local file's too: to
  change a key that a book gives, give the book.

So, from the strongest: the command line, the local file, the file, and
what the input says (or typst-press's defaults). Without `-c` and without
`typst-press.toml`, `typst-press.local.toml` is the configuration alone; a
`NAME.local.toml` given with `-c` is read alone as well. The summary starts
with a line that says which local file was read.

## Command line

```text
typst-press [INPUT] [-c FILE] [--no-local] [-b NAME]... [--epub FILE] [--markdown DIR]
            [--no-epub] [--no-markdown] [--title T] [--author A]... [--translator T]...
            [--language L] [--identifier I] [--publisher P] [--rights R] [--date D]
            [--modified TIME] [--cover FILE] [--entry PATH] [--split-depth N]
            [--no-highlight] [--text-font FAMILIES] [--code-font FAMILIES] [--strict] [-q]
```

Without `-c`, `typst-press.toml` is read if it is in the current directory,
with `typst-press.local.toml` over it (else that alone) unless `--no-local`;
without a configuration, `INPUT` is one book named after it, written to
`NAME.epub`. Options override the configuration (paths from the current
directory); `--text-font` and `--code-font` override `[fonts]`, and an empty
value (`--code-font ''`) leaves the font to the reader's device. The summary
lists the documents, headings, links (internal, external, to a page whose id
is missing, become text), code blocks with links, footnotes, images, what the
EPUB check followed, and the warnings (grouped when there are many). The exit
status is 1 on an error, and on a warning with `--strict`.

## Limits

- Markdown loses links inside code (GFM has no way to write them) and the
  look of boxes and highlighting.
- SVG and MathML inside the HTML are kept as their text, with a warning.
  (Typst writes formulas and diagrams as images, which are kept.)
- An EPUB cannot show images of other sites; they become their text, with a
  warning. `<video>`, `<iframe>`, and scripts are left out with a warning.
- A single file is split only at headings its table of contents leads to.
- Footnote marks keep Typst's numbers (per document in a bundle, through the
  book in a single file).
- syntect has no grammar for Lean; Lean code is plain unless a grammar is
  given in `syntaxes`.

## What comes from verso-press

The document model (blocks, inlines, code with links and anchors), the
rules for classes, the XHTML writer (code cut at its links, `details`
shown open), the Markdown writer (escaping, emphasis next to Korean text,
fences, anchors, lists, pipe tables, block quotes for boxes), the layout of
the EPUB and its package and navigation documents, the check of links and
ids before writing, the deterministic ZIP writer, the cover rules, the
default stylesheet (with its Visual Studio Code colors for code, MIT), and
`[fonts]` with its check of values and its rules at the end of the EPUB's
stylesheet. New here: the reader of Typst's HTML (its table of contents,
footnotes, figures, folded boxes, tables), the reading order from the table
of contents, the splitting of single files, images from `data:` URIs,
footnotes in both outputs, anchors in code kept in Markdown, ids made valid
for XHTML, highlighting with syntect instead of Pygments, the font of code
on the book's own monospace rules, and the local configuration file.

## Dependencies

| Crate | Why |
| --- | --- |
| `scraper` (with `ego-tree`) | html5ever's HTML5 parser, which repairs HTML as browsers do; the `deterministic` feature keeps attributes in source order |
| `roxmltree` | reads XML: the check of the EPUB's files and of SVG covers |
| `flate2` | Deflate and CRC-32 for the ZIP archive |
| `base64` | decodes the `data:` URIs of Typst's images |
| `serde`, `toml` | the configuration file |
| `clap` | the command line |
| `syntect` (optional, feature `highlight`, on by default) | highlighting code from Sublime Text grammars; `--no-default-features` builds without it |

## Development

```sh
cargo fmt
cargo clippy --all-targets -- -D warnings
cargo test
```

The integration tests (`tests/samples.rs`) make EPUBs and Markdown from
`tests/fixtures/`: the samples of a book library as Typst 0.15.1 exports
them (a bundle and a single file each). They need neither Typst nor Java;
validate real books with [EPUBCheck] as well.

[EPUBCheck]: https://github.com/w3c/epubcheck

## License

MIT, as verso-press. See `LICENSE`.

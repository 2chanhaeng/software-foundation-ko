// The book: an edition (one volume, or several volumes combined as parts),
// its volumes and their chapters.
//
//   typst/coq/main.typ      #show: edition.with(key: "coq", combined: true, …)
//                           #include "lf/volume.typ" …
//   typst/coq/lf/main.typ   #show: edition.with(key: "coq", …)
//                           #include "volume.typ"
//   typst/coq/lf/volume.typ #show: volume.with(id: "lf", …)
//                           #include "basics.typ" …
//   typst/coq/lf/basics.typ #show: chapter
//                           = Basics: … <lf-Basics>
//
// A combined edition sets `heading.offset` to 1: its volumes are level-1
// headings (parts) and its chapters level 2, while chapter files always
// write `=` for their title. Everything that depends on the arrangement
// reads `heading.offset` (in context).
//
// Outputs: paged (PDF), html (one file), bundle (one HTML file per chapter,
// plus an index per volume and for the edition).

#import "fonts.typ": fonts, site-stylesheet
#import "style.typ": *
#import "l10n.typ": *
#import "util.typ": children-of, html-box, is-bundle, is-combined, is-html, plain
#import "code.typ": code-rules
#import "blocks.typ": bnf
#import "profile.typ": sf-lang

// The cover of the edition, for the index of a one-volume bundle.
#let cover-state = state("sf-cover", none)

// The stylesheet the HTML documents link to (none: no link).
#let stylesheet-state = state("sf-stylesheet", HTML-STYLESHEET)

// `<link rel="stylesheet">` for the HTML document at `path` (relative to the
// output directory). A stylesheet link may stand in the body (it is
// "body-ok"); Typst has no way to add to the head. The fonts that [fonts]
// names are rules at the end of the stylesheet itself (`site-stylesheet`),
// so that the documents are the same with or without them.
#let stylesheet-link(path) = context {
  let css = stylesheet-state.get()
  if css != none {
    let depth = path.split("/").len() - 1
    html.elem("link", attrs: (rel: "stylesheet", href: "../" * depth + css))
  }
}


// The numbering of a numbered edition: "2.", "2.1.", "2.1.3."; in a combined
// edition the number of the volume is left out.
#let heading-numbering(combined) = (..nums) => {
  let n = if combined { nums.pos().slice(1) } else { nums.pos() }
  if n.len() == 0 { none } else { n.map(str).join(".") + "." }
}

// --- Headings ----------------------------------------------------------------

// The number of a heading as text ("" if it has none). Context only.
#let heading-number(it) = if it.numbering == none { "" } else {
  numbering(it.numbering, ..counter(heading).at(it.location()))
}

// A heading in the HTML: `<hN id="LABEL">`, so that every labelled heading
// keeps its id even when nothing in the document links to it (Typst only
// writes the ids of linked headings).
#let html-heading(it) = {
  let number = heading-number(it)
  let attrs = if it.has("label") { (id: str(it.label)) } else { (:) }
  html.elem(
    "h" + str(calc.min(it.level + 1, 6)),
    attrs: attrs,
    if number == "" { it.body } else { [#number #it.body] },
  )
}

// A heading in the PDF.
#let paged-heading(it, combined) = {
  let depth = it.level - (if combined { 2 } else { 1 })
  let number = heading-number(it)
  if depth < 0 {
    // A volume (part) title: set by `volume` on its own page.
    align(center, text(font: fonts.sans, size: 26pt, weight: "bold", it.body))
  } else if depth == 0 {
    block(above: 0pt, below: 2.2em, width: 100%, {
      v(14mm)
      if number != "" {
        text(font: fonts.sans, size: 12pt, weight: "bold", fill: ACCENT, number)
        v(0.4em)
      }
      text(
        font: fonts.sans,
        size: HEADING-SIZES.at(0),
        weight: "bold",
        it.body,
      )
      v(0.5em)
      line(length: 100%, stroke: 0.7pt + RULE)
    })
  } else {
    let size = HEADING-SIZES.at(calc.min(depth, HEADING-SIZES.len() - 1))
    block(
      above: if depth == 1 { 2.2em } else { 1.8em },
      below: 1em,
      sticky: true,
      text(font: fonts.sans, size: size, weight: "bold", {
        if number != "" { text(fill: ACCENT, number) + h(0.5em) }
        it.body
      }),
    )
  }
}

// --- Running heads -------------------------------------------------------------

// The running head of a page: the title of the chapter the page is in, none
// on the page where a chapter starts.
#let running-head(combined) = context {
  let level = if combined { 2 } else { 1 }
  let page = here().page()
  let chapters = query(heading.where(level: level))
  if chapters.any(h => h.location().page() == page) { return none }
  let before = chapters.filter(h => h.location().page() < page)
  if before.len() == 0 { return none }
  set text(font: fonts.sans, size: 8pt, fill: MUTED)
  block(width: 100%, stroke: (bottom: 0.4pt + RULE), inset: (bottom: 4pt), {
    let chapter = before.last()
    let number = heading-number(chapter)
    if number != "" { number + h(0.6em) }
    chapter.body
  })
}

#let page-footer = context {
  let numbering = here().page-numbering()
  if numbering != none {
    align(center, text(
      font: fonts.sans,
      size: 8pt,
      fill: MUTED,
      counter(page).display(numbering),
    ))
  }
}

// --- Tables of contents --------------------------------------------------------

#let toc(target: heading, depth: none) = outline(
  title: TABLE-OF-CONTENTS,
  target: target,
  depth: depth,
)

#let outline-rules(body) = {
  show outline.entry: it => context {
    if is-html() { return it }
    let level = it.level
    if level == 1 {
      block(above: 1.1em, text(font: fonts.sans, weight: "bold", it))
    } else { it }
  }
  set outline.entry(fill: repeat(gap: 0.3em)[·])
  show outline: set text(size: 9.5pt)
  body
}

// --- Title pages -------------------------------------------------------------

// A page of its own in the PDF, without running head or number.
#let bare-page(body, ..args) = page(
  header: none,
  footer: none,
  numbering: none,
  ..args,
  body,
)

#let authors-line(authors) = if authors.len() > 0 {
  text(font: fonts.sans, size: 10.5pt, authors.join(", "))
}

// The cover (PDF: a page of its own; HTML: the image in `div.sf-cover`).
#let show-cover(cover) = context {
  if cover == none { return }
  if is-html() { html-box("div", "sf-cover", cover) } else {
    bare-page(margin: 0pt, {
      set image(width: 100%, height: 100%, fit: "contain")
      align(center + horizon, cover)
    })
  }
}

// A title page: the title, its subtitle, its authors and its notes. In the
// HTML `div.titlepage` (as Verso) holding `h1`.
#let title-page(name, title, subtitle, authors, notes) = context {
  if is-html() {
    html-box("div", "titlepage", {
      if name == none { html.elem("h1", title) } else {
        [#html.elem("h1", attrs: (id: str(name)), title)#name]
      }
      if subtitle != none { html-box("p", "subtitle", subtitle) }
      if authors.len() > 0 {
        html-box("div", "authors", authors.map(a => html-box("span", "author", a)).join([, ]))
      }
      notes
    })
  } else {
    bare-page({
      v(30mm)
      [#metadata(none)#name]
      text(font: fonts.sans, size: 28pt, weight: "bold", title)
      if subtitle != none {
        v(5mm)
        text(font: fonts.sans, size: 13pt, fill: MUTED, subtitle)
      }
      v(10mm)
      authors-line(authors)
      v(1fr)
      set text(size: 9pt)
      set par(justify: false)
      notes
      v(6mm)
    })
  }
}

// --- Edition -------------------------------------------------------------------

// The template of an entry file: `#show: edition.with(…)`.
//
// - key:      the edition's language key (typst/<key>/profile.toml); must
//             match the build's `--input sf-lang` when one is given.
// - title:    the title of the document (of the edition, or of the volume
//             in a one-volume build).
// - subtitle, authors, notes: the edition's title page (combined only).
// - cover:    the cover image, e.g. `image("cover.svg")`.
// - combined: true when the volumes are parts of one book.
// - numbered: number chapters and sections (the Lean edition).
// - stylesheet: the stylesheet the HTML links to (none: no link); a bundle
//   carries the library's own under this name (with the rules of the fonts
//   that [fonts] names, `site-stylesheet`), a one-file HTML build expects it
//   next to the file (tools/sf_typst_build.py writes it).
#let edition(
  key: none,
  title: none,
  subtitle: none,
  authors: (),
  notes: none,
  cover: none,
  combined: false,
  numbered: false,
  stylesheet: HTML-STYLESHEET,
  body,
) = {
  if key != none and sf-lang != none and key != sf-lang {
    panic(
      "this is the '" + key + "' edition but the build says sf-lang="
        + sf-lang,
    )
  }
  set document(title: title, author: authors)
  set text(
    lang: "ko",
    region: "KR",
    font: fonts.serif,
    size: BODY-SIZE,
    fill: INK,
    cjk-latin-spacing: none,
  )
  set smartquote(enabled: false)
  set par(
    justify: true,
    leading: LEADING,
    spacing: PARAGRAPH-SPACING,
    linebreaks: "optimized",
  )
  // The page exists only in paged output (HTML export warns about a page
  // set rule).
  show: body => context {
    if target() != "paged" { return body }
    set page(
      width: PAGE-WIDTH,
      height: PAGE-HEIGHT,
      margin: MARGIN,
      numbering: "1",
      header: running-head(combined),
      footer: page-footer,
    )
    body
  }
  set heading(
    offset: if combined { 1 } else { 0 },
    numbering: if numbered { heading-numbering(combined) } else { none },
  )
  show heading: it => context {
    if is-html() { html-heading(it) } else { paged-heading(it, combined) }
  }
  show emph: set text(font: fonts.emph)
  show strong: set text(weight: "bold")
  show link: it => context {
    if is-html() { it } else { text(fill: LINK, it) }
  }
  set footnote.entry(separator: line(length: 30%, stroke: 0.5pt + RULE))
  show footnote.entry: set text(size: FOOTNOTE-SIZE)
  set list(indent: 0.6em, body-indent: 0.6em, spacing: 0.9em)
  set enum(indent: 0.4em, body-indent: 0.6em, spacing: 0.9em)
  set terms(separator: [ --- ], hanging-indent: 1.5em, spacing: 1em)
  set table(stroke: 0.5pt + RULE, inset: (x: 6pt, y: 4.5pt))
  show table.cell: set par(justify: false)
  show table.cell: set text(size: 0.95em)
  show quote.where(block: true): it => context {
    if is-html() { it } else {
      block(width: 100%, inset: (left: 1.6em, right: 1em), above: 1.2em, below: 1.2em, {
        set text(size: 0.95em, fill: MUTED)
        it.body
        if it.attribution != none {
          align(right, [--- #it.attribution])
        }
      })
    }
  }
  show: code-rules
  // After the code rules, so that it comes first: a ```bnf block is a
  // grammar, not code.
  show raw.where(lang: "bnf", block: true): it => bnf(it)
  show: outline-rules

  cover-state.update(cover)
  stylesheet-state.update(stylesheet)
  context if is-bundle() and stylesheet != none {
    asset(stylesheet, site-stylesheet())
  }
  context if is-html() { stylesheet-link("index.html") }
  context {
    let front = {
      if combined {
        show-cover(cover)
        title-page(none, title, subtitle, authors, notes)
        context if not is-html() { pagebreak(weak: true) }
        // In the HTML the edition's table of contents follows the title
        // (`h1`) as an `h2`, not as the `h3` of the offset volumes' level.
        context {
          set heading(offset: 0) if is-html()
          toc(depth: 2)
        }
      } else if not is-bundle() {
        show-cover(cover)
      }
    }
    if is-bundle() {
      if combined {
        document("index.html", title: title, stylesheet-link("index.html") + front)
      }
    } else { front }
  }
  body
}

// --- Volume --------------------------------------------------------------------

// The template of a volume file: `#show: volume.with(id: "lf", …)`. The
// volume's label is `<ID>`.
#let volume(id: none, title: none, subtitle: none, authors: (), notes: none, body) = {
  assert(
    id != none and id.match(regex("^[A-Za-z0-9_]+$")) != none,
    message: "a volume needs an `id` of letters, digits and _ (no -)",
  )
  let name = label(id)
  context {
    let combined = is-combined()
    // A one-volume bundle shows the cover on its index (the edition shows
    // it in the other outputs). Decided here, at the top level of the
    // bundle: inside a document the target is "html".
    let bundle = is-bundle()
    let front = if combined {
      // A part: its title (a level-1 heading) and its table of contents.
      context if not is-html() { pagebreak(weak: true) }
      context if is-html() {
        [#heading(level: 1, numbering: none, title)#name]
        if subtitle != none { html-box("p", "subtitle", subtitle) }
        if authors.len() > 0 {
          html-box("div", "authors", authors.map(a => html-box("span", "author", a)).join([, ]))
        }
        notes
      } else {
        bare-page({
          v(40mm)
          [#heading(level: 1, numbering: none, title)#name]
          if subtitle != none {
            v(4mm)
            align(center, text(font: fonts.sans, size: 12pt, fill: MUTED, subtitle))
          }
          v(8mm)
          align(center, authors-line(authors))
          v(1fr)
          set text(size: 9pt)
          set par(justify: false)
          notes
        })
      }
      counter(heading).step(level: 1)
      context {
        let next = query(heading.where(level: 1).after(name, inclusive: false))
        let target = selector(heading.where(level: 2)).after(name)
        if next.len() > 0 { target = target.before(next.first().location()) }
        toc(target: target)
      }
    } else {
      if bundle { context show-cover(cover-state.get()) }
      title-page(name, title, subtitle, authors, notes)
      context if not is-html() { pagebreak(weak: true) }
      toc(depth: 2)
    }
    if bundle {
      let path = if combined { id + "/index.html" } else { "index.html" }
      document(path, title: title, stylesheet-link(path) + front)
    } else { front }
  }
  body
}

// --- Chapter -------------------------------------------------------------------

// The first heading of a body, looking into the sequences it is made of
// (the text of a shared chapter is the content its function returns).
#let first-heading(body) = {
  for child in children-of(body) {
    if child.func() == heading { return child }
    if child.func() == [].func() {
      let found = first-heading(child)
      if found != none { return found }
    }
  }
  none
}

// The template of a chapter file: `#show: chapter`, then `= Title <vol-Tag>`.
// - numbered: false for a chapter without numbers in a numbered edition.
// - file: the name of its page in a bundle (default: the tag of its label).
#let chapter(numbered: true, file: auto, body) = {
  let first = first-heading(body)
  if first == none or not first.has("label") {
    panic("a chapter file starts with its labelled title: `= Title <vol-Tag>`")
  }
  let name = str(first.label)
  let parts = name.split("-")
  if parts.len() < 2 {
    panic("chapter label `" + name + "` is not `<vol-Tag>`")
  }
  let vol = parts.first()
  let page-name = if file == auto { parts.slice(1).join("-") } else { file }
  // Notes are numbered by chapter (by page of a bundle), except in a
  // one-file HTML, where they all end up in one list at its end.
  let inner(renumber) = {
    set heading(numbering: none) if not numbered
    if renumber { counter(footnote).update(0) }
    body
  }
  context {
    if is-bundle() {
      let path = if is-combined() { vol + "/" } else { "" } + page-name + ".html"
      document(path, title: first.body, stylesheet-link(path) + inner(true))
    } else {
      if not is-html() { pagebreak(weak: true) }
      inner(not is-html())
    }
  }
}

// The book's own elements: exercises, quizzes, solutions, details,
// preformatted displays, BNF grammars, epigraphs, drawings, anchors,
// citations and the output of the proof assistant.
//
// Each renders as a styled block in the PDF and, in the HTML, as the
// elements and classes of the Verso HTML of the books (see the Verso
// edition's SFLMeta/*.lean, in the git history books/lean/_sfl/SFLMeta/ of
// commit 88771b8), so that tools that knew the Verso HTML recognise them.

#import "fonts.typ": fonts
#import "l10n.typ": *
#import "style.typ": *
#import "util.typ": html-box, is-combined, is-html
#import "code.typ": html-anchor
#import "check.typ": code-mark

// A label for the HTML or PDF of a block: the sans face, bold.
#let block-label(body, fill: INK) = text(
  font: fonts.sans,
  weight: "bold",
  fill: fill,
  body,
)

// --- Exercise ----------------------------------------------------------------

// The designation of an exercise's level and grading: " (고급, 선택)" or "".
#let exercise-designation(level, optional, manual) = {
  let parts = (
    (if level == "advanced" { (EXERCISE-ADVANCED,) } else { () })
      + (if optional { (EXERCISE-OPTIONAL,) } else { () })
      + (if manual { (EXERCISE-MANUALLY-GRADED,) } else { () })
  )
  if parts.len() == 0 { "" } else { " (" + parts.join(", ") + ")" }
}

// An exercise: `#exercise(stars: 2, name: "nandb")[…]`, with
// `level: "advanced"` (default "standard"), `optional: true`,
// `manual: true` (manually graded).
#let exercise(
  stars: 1,
  name: none,
  level: "standard",
  optional: false,
  manual: false,
  body,
) = context {
  assert(level in ("standard", "advanced"), message: "exercise level: " + level)
  let star-text = EXERCISE-STAR * stars
  let designation = exercise-designation(level, optional, manual)
  if is-html() {
    html-box("div", "sf-exercise stars-" + str(stars), {
      html-box("p", "sf-exercise-header", {
        html-box("strong", "sf-exercise-label", EXERCISE-LABEL)
        [ ]
        html-box("strong", "sf-exercise-stars", star-text)
        if name != none {
          [ ]
          html-box("em", "sf-exercise-name", "(" + name + ")")
        }
        if designation != "" {
          html-box("strong", "sf-exercise-level", designation)
        }
      })
      body
    })
  } else {
    block(
      width: 100%,
      breakable: true,
      fill: EXERCISE-FILL,
      stroke: (left: 2.2pt + EXERCISE-RULE),
      inset: (left: 11pt, right: 9pt, y: 8pt),
      above: 1.3em,
      below: 1.3em,
      {
        block(below: 0.9em, sticky: true, {
          block-label(EXERCISE-LABEL)
          h(0.45em)
          text(fill: EXERCISE-STARS, star-text)
          if name != none {
            h(0.45em)
            text(font: fonts.mono, size: 0.9em, fill: MUTED, "(" + name + ")")
          }
          if designation != "" {
            block-label(designation, fill: EXERCISE-RULE)
          }
        })
        body
      },
    )
  }
}

// --- Quiz and its solution ---------------------------------------------------

// A quiz: `#quiz[question … #solution[answer]]`.
#let quiz(body) = context {
  if is-html() {
    html-box("div", "sf-quiz", {
      html-box("p", "sf-quiz-label", strong(QUIZ-LABEL))
      body
    })
  } else {
    block(
      width: 100%,
      breakable: true,
      fill: QUIZ-FILL,
      stroke: (left: 2.2pt + QUIZ-RULE),
      inset: (left: 11pt, right: 9pt, y: 8pt),
      above: 1.3em,
      below: 1.3em,
      {
        block(below: 0.8em, sticky: true, block-label(QUIZ-LABEL))
        body
      },
    )
  }
}

// The answer of a quiz: folded on the web (`<details>`), shown in print.
#let solution(body) = context {
  if is-html() {
    html.elem("details", attrs: (class: "sf-quiz-solution"), {
      html-box("summary", "sf-summary", {
        strong(QUIZ-SOLUTION-LABEL)
        html-box("span", "sf-quiz-solution-show", none, data-label: QUIZ-SOLUTION-SHOW)
      })
      html-box("div", "sf-quiz-solution-body", body)
    })
  } else {
    block(
      width: 100%,
      breakable: true,
      stroke: (top: (paint: QUIZ-RULE, thickness: 0.6pt, dash: "dashed")),
      inset: (top: 7pt),
      above: 1em,
      {
        block(below: 0.7em, sticky: true, block-label(QUIZ-SOLUTION-LABEL, fill: MUTED))
        body
      },
    )
  }
}

// --- Details -----------------------------------------------------------------

// A foldable aside: `#details(summary: [표기법 구현])[…]`.
#let details(summary: none, body) = context {
  let summary = if summary == none { DETAILS-SUMMARY } else { summary }
  if is-html() {
    html.elem("details", attrs: (class: "sf-details"), {
      html-box("summary", "sf-summary", strong(summary))
      body
    })
  } else {
    block(
      width: 100%,
      breakable: true,
      stroke: 0.6pt + DETAILS-STROKE,
      radius: 2pt,
      inset: (x: 10pt, y: 8pt),
      above: 1.3em,
      below: 1.3em,
      {
        block(below: 0.8em, sticky: true, {
          text(fill: MUTED, "▸ ")
          block-label(summary)
        })
        body
      },
    )
  }
}

// --- Preformatted text -------------------------------------------------------

// The text of a raw element or a string.
#let raw-text(it) = if type(it) == str { it } else if it.func() == raw {
  it.text
} else {
  let found = it.children.find(c => c.func() == raw)
  if found == none { panic("expected a raw block") }
  found.text
}

// Preformatted text without highlighting in the PDF: no fill, no frame.
#let plain-pre(source, size: CODE-SIZE) = {
  show raw: set block(
    fill: none,
    stroke: none,
    inset: 0pt,
    radius: 0pt,
    width: auto,
  )
  show raw: set text(size: size)
  raw(source, block: true)
}

// The text without the indentation all its non-blank lines share.
#let dedent(source) = {
  let lines = source.split("\n")
  let indents = lines
    .filter(l => l.trim() != "")
    .map(l => l.len() - l.trim(at: start).len())
  let cut = if indents.len() == 0 { 0 } else { calc.min(..indents) }
  lines.map(l => if l.trim() == "" { "" } else { l.slice(cut) }).join("\n")
}

// Preformatted text that is not code (inference rules, layouts):
// `#display(```…```)`, centred with `centered: true`.
#let display(centered: false, body) = context {
  let source = raw-text(body)
  if is-html() {
    let class = if centered { "sf-display-centered" } else { "sf-display" }
    html-box("div", class, html.elem("pre", html.elem("code", source)))
  } else {
    // Centred, the shared indentation would push it off centre.
    let pre = block(
      breakable: true,
      plain-pre(if centered { dedent(source) } else { source }),
    )
    block(
      width: 100%,
      above: 1em,
      below: 1.1em,
      inset: (left: if centered { 0pt } else { 1.2em }),
      if centered { align(center, box(pre)) } else { pre },
    )
  }
}

// The box of an output (see `output`).
#let output-box(severity, body) = context {
  assert(
    severity in OUTPUT-RULES,
    message: "output severity must be one of " + OUTPUT-RULES.keys().join(", "),
  )
  let source = raw-text(body)
  if is-html() {
    html.elem(
      "pre",
      attrs: (class: "sf-output lean-output " + severity),
      source,
    )
  } else {
    block(
      width: 100%,
      breakable: true,
      stroke: (left: 1.6pt + OUTPUT-RULES.at(severity)),
      inset: (left: 9pt, y: 4pt),
      above: 0.6em,
      below: 1.1em,
      {
        place(
          top + right,
          dy: -2pt,
          text(
            font: fonts.sans,
            size: 6.5pt,
            fill: OUTPUT-RULES.at(severity),
            OUTPUT-LABELS.at(severity),
          ),
        )
        plain-pre(source, size: CODE-SIZE * 0.95)
      },
    )
  }
}

// The output of the proof assistant (Lean's messages):
// `#output(severity: "information", ```…```)`. It also leaves the
// checker's record of the message (check.typ): the message of the code
// block before it.
#let output(severity: "information", body) = {
  code-mark("output", severity: severity, text: raw-text(body))
  output-box(severity, body)
}

// --- BNF -----------------------------------------------------------------------
//
// The grammar of Verso's ```bnf blocks (SFLMeta/Bnf.lean of the Verso edition):
// productions `lhs ::= alt | alt … ;`; a token is an identifier
// (non-terminal; with a leading `_`, a schematic variable) or a string
// literal (a terminal; "..." is an ellipsis); an alternative may end with
// `("gloss")`.

#let BNF-TOKEN = regex(
  "::=|\\||;|\\(\\s*\"(?:[^\"\\\\]|\\\\.)*\"\\s*\\)|\"(?:[^\"\\\\]|\\\\.)*\"|[^\\s\"|;()]+",
)

#let bnf-unquote(s) = s.slice(1, -1).replace("\\\"", "\"").replace("\\\\", "\\")

// Parses a grammar into productions `(lhs, alts: ((tokens, note), …))`,
// where a token is `(kind, text)` with kind `nt`, `mv`, `kw` or `ellipsis`.
#let parse-bnf(source) = {
  let productions = ()
  let lhs = none
  let alts = ()
  let tokens = ()
  let note = none
  let expect-sep = false
  for m in source.matches(BNF-TOKEN) {
    let t = m.text
    if lhs == none {
      lhs = t
      expect-sep = true
    } else if expect-sep {
      if t != "::=" { panic("bnf: expected ::= after " + lhs + ", got " + t) }
      expect-sep = false
    } else if t == "|" or t == ";" {
      alts.push((tokens: tokens, note: note))
      tokens = ()
      note = none
      if t == ";" {
        productions.push((lhs: lhs, alts: alts))
        lhs = none
        alts = ()
      }
    } else if t.starts-with("(") {
      note = bnf-unquote(t.slice(1, -1).trim())
    } else if t.starts-with("\"") {
      let s = bnf-unquote(t)
      tokens.push(if s == "..." { (kind: "ellipsis", text: "…") } else {
        (kind: "kw", text: s)
      })
    } else if t.starts-with("_") {
      tokens.push((kind: "mv", text: t.slice(1)))
    } else {
      tokens.push((kind: "nt", text: t))
    }
  }
  if lhs != none { panic("bnf: the production of " + lhs + " has no `;`") }
  productions
}

#let BNF-HTML-TAGS = (nt: "em", mv: "em", kw: "strong", ellipsis: "span")
#let BNF-CLASSES = (nt: "bnf-nt", mv: "bnf-mv", kw: "bnf-kw", ellipsis: "bnf-ellipsis")

#let bnf-token(token, html-mode) = if html-mode {
  html-box(BNF-HTML-TAGS.at(token.kind), BNF-CLASSES.at(token.kind), token.text)
} else if token.kind == "kw" {
  text(font: fonts.mono, weight: "bold", size: 0.92em, token.text)
} else if token.kind == "ellipsis" { token.text } else { emph(token.text) }

#let bnf-alt(tokens, html-mode) = tokens.map(t => bnf-token(t, html-mode)).join([ ])

// A BNF grammar from Verso's ```bnf syntax: `#bnf(```bnf …```)`, or simply a
// raw block with the language `bnf`.
#let bnf(body) = context {
  let productions = parse-bnf(raw-text(body))
  if is-html() {
    let rows = ()
    for p in productions {
      for (i, alt) in p.alts.enumerate() {
        rows.push(html.elem("tr", {
          html-box("td", "bnf-lhs", if i == 0 {
            html-box("em", "bnf-nt", p.lhs)
          } else { [] })
          html-box("td", "bnf-sep", if i == 0 { "::=" } else { "|" })
          html-box("td", "bnf-alt", bnf-alt(alt.tokens, true))
          html-box("td", "bnf-note", if alt.note == none { [] } else {
            "(" + alt.note + ")"
          })
        }))
      }
    }
    html-box("div", "sf-bnf", html.elem("table", rows.join()))
  } else {
    let cells = ()
    for p in productions {
      for (i, alt) in p.alts.enumerate() {
        cells += (
          if i == 0 { emph(p.lhs) } else { [] },
          if i == 0 { "::=" } else { "|" },
          bnf-alt(alt.tokens, false),
          if alt.note == none { [] } else {
            text(fill: MUTED, size: 0.92em, "(" + alt.note + ")")
          },
        )
      }
    }
    // A ```bnf block stands in for a raw block: undo the look of code
    // blocks that the raw block's show rules set for what is inside it.
    set block(fill: none, stroke: none, radius: 0pt, inset: 0pt, width: auto)
    set text(font: fonts.serif, size: BODY-SIZE)
    block(
      width: 100%,
      above: 1em,
      below: 1.2em,
      inset: (left: 1.2em),
      table(
        columns: (auto, auto, auto, 1fr),
        stroke: none,
        inset: (x: 0.35em, y: 0.3em),
        align: (right, center, left, left),
        ..cells,
      ),
    )
  }
}

// --- Quotations, drawings, anchors, citations ---------------------------------

// An epigraph (`div.sf-quote` in Verso): a quotation set apart.
#let epigraph(body) = context {
  if is-html() { html-box("div", "sf-quote", body) } else {
    block(
      width: 100%,
      above: 1.4em,
      below: 1.6em,
      inset: (left: 2.4em, right: 1.6em),
      text(size: 0.95em, style: "italic", fill: MUTED, body),
    )
  }
}

// A drawing (SVG figure): `#diagram(image("figures/roadmap.svg", alt: "…"))`.
// In print it is scaled to fit the text block (`width` caps its width, and
// its height is at most DIAGRAM-HEIGHT of the text block's). When the page
// where it would start still has DIAGRAM-ROOM of the text block's height
// free, it is scaled to fit there, so that a tall drawing right after a
// heading does not leave the heading alone on its page; with less room it
// goes to the next page whole. Where it would start is a mark placed
// before its block (the block itself, and anything in the flow before it,
// moves to the next page when it does not fit); DIAGRAM-GAP is left for
// the spacing between the block before it and the drawing.
#let DIAGRAM-HEIGHT = 0.82
#let DIAGRAM-ROOM = 0.45
#let DIAGRAM-GAP = 4em
#let DIAGRAM-MARK = <sf-diagram-mark>
#let diagram(width: auto, body) = {
  context if not is-html() { place[#metadata(none)#DIAGRAM-MARK] }
  context {
    if is-html() {
      // The width is the inline style of the site and a class (`diagram-
      // width-28em`, `diagram-width-80pct`) for what drops styles.
      let attrs = if width == auto { (class: "diagram") } else {
        let size = repr(width).replace("%", "pct").replace(".", "_")
        (class: "diagram diagram-width-" + size, style: "width: " + repr(width))
      }
      html.elem("div", attrs: attrs, body)
    } else {
      let (above, below) = (1.2em, 1.4em)
      let text-height = PAGE-HEIGHT - MARGIN.top - MARGIN.bottom
      let cap = DIAGRAM-HEIGHT * text-height
      let marks = query(selector(DIAGRAM-MARK).before(here()))
      let room = if marks.len() == 0 { 0pt } else {
        let top = marks.last().location().position().y
        PAGE-HEIGHT - MARGIN.bottom - top - DIAGRAM-GAP.to-absolute()
      }
      let max-height = if room >= DIAGRAM-ROOM * text-height { calc.min(cap, room) } else { cap }
      block(width: 100%, above: above, below: below, layout(size => {
        let natural = measure(body)
        let max-width = if width == auto { size.width } else if type(width) == ratio {
          size.width * width
        } else if type(width) == relative {
          size.width * width.ratio + width.length.to-absolute()
        } else { calc.min(size.width, width.to-absolute()) }
        let factor = calc.min(
          1.0,
          max-width / natural.width,
          max-height / natural.height,
        )
        align(center, scale(factor * 100%, reflow: true, body))
      }))
    }
  }
}

// A link target inside running text: `#anchor(<lf-Bib-Bertot-2004>)[…]`.
#let anchor(name, body) = context {
  let name = if type(name) == label { name } else { label(name) }
  if is-html() { html-anchor(str(name), body) } else {
    [#metadata(none)#name#body]
  }
}

// A citation: the short form in the text, the full reference in a note:
// `#citation[Manna and Waldinger (1971)][Zohar Manna and … (1971). …]`.
#let citation(short, full) = context {
  short
  footnote(if is-html() { html-box("span", "citation", full) } else { full })
}

// A link to another volume of the edition. In the combined edition, where
// every volume is in the build, it is a link, and a target that does not
// exist is an error; in a volume's own build, a link when the target is
// in it, else its text only.
#let xlink(target, body) = context {
  if is-combined() or query(target).len() > 0 { link(target, body) } else { body }
}

// A link to a chapter the edition does not have yet (or to a part of
// one): its text only, as if it were not a link. When the target has come
// into the edition, the link is made a `#link`/`#xlink` by hand
// (`lean/tools/audit.py links` lists such targets).
#let pending-link(target, body) = {
  if type(target) != label { panic("pending-link: the target must be a label") }
  body
}

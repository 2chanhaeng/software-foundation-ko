// Sizes, colours and the page of the printed book (PDF). The HTML output
// carries no style; its classes are styled by whatever publishes it.

// The page: 188 × 257 mm, the usual size of Korean technical books, wide
// enough for 90 columns of code.
#let PAGE-WIDTH = 188mm
#let PAGE-HEIGHT = 257mm
#let MARGIN = (x: 20mm, top: 24mm, bottom: 26mm)

#let BODY-SIZE = 10pt
#let LEADING = 0.85em
#let PARAGRAPH-SPACING = 1.25em
#let CODE-SIZE = 8.4pt
#let INLINE-CODE-SCALE = 0.88em
#let FOOTNOTE-SIZE = 8.5pt

// Heading sizes, by depth below the chapter (0 = chapter title).
#let HEADING-SIZES = (19pt, 13.5pt, 11.5pt, 10.5pt, 10pt)

#let INK = rgb("#1b1b1b")
#let MUTED = rgb("#5f6368")
#let RULE = rgb("#c9c9c9")
#let LINK = rgb("#1f4f99")
#let ACCENT = rgb("#8a1c1c")
#let CODE-FILL = rgb("#f5f5f2")
#let CODE-STROKE = rgb("#e2e2dc")

#let EXERCISE-RULE = rgb("#a00000")
#let EXERCISE-FILL = rgb("#a00000").transparentize(96%)
#let EXERCISE-STARS = rgb("#c08000")
#let QUIZ-RULE = rgb("#9a9a9a")
#let QUIZ-FILL = rgb("#000000").transparentize(97%)
#let DETAILS-STROKE = rgb("#cfcfcf")
#let OUTPUT-RULES = (
  information: rgb("#4b69c6"),
  warning: rgb("#c08000"),
  error: rgb("#c0392b"),
)

// The stylesheet of the HTML output: its name next to the HTML files, and
// the file of the library that the build (or a bundle) puts there.
#let HTML-STYLESHEET = "sf.css"
#let HTML-STYLESHEET-SOURCE = "html/sf.css"

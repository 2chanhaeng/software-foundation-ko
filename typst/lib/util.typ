// Small helpers shared by the modules of the library.

// Whether the content is being laid out for the HTML export (a single HTML
// file, or a page of a bundle). Only valid inside `context`.
#let is-html() = target() == "html"

// Whether the document is a bundle (several output files). Only valid
// inside `context`, at the top level of the document.
#let is-bundle() = target() == "bundle"

// Whether chapters are level-2 headings (a combined edition). Context only.
#let is-combined() = heading.offset > 0

// The plain text of a piece of content, for titles and checks.
#let plain(it) = {
  if it == none { "" } else if type(it) == str { it } else if it.has("text") {
    if type(it.text) == str { it.text } else { plain(it.text) }
  } else if it.has("children") {
    it.children.map(plain).join()
  } else if it.has("child") { plain(it.child) } else if it.has("body") {
    plain(it.body)
  } else if it.func() == [ ].func() { " " } else { "" }
}

// The children of a content as an array (a lone element is one child).
#let children-of(it) = {
  if it.func() == [].func() { it.children } else { (it,) }
}

// An HTML element with a class (and other attributes), for the HTML export.
#let html-box(tag, class, body, ..attrs) = html.elem(
  tag,
  attrs: (class: class) + attrs.named(),
  body,
)

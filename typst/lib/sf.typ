// The library of the Typst manuscripts of Software Foundations (Korean).
// Every manuscript file starts with `#import "/lib/sf.typ": *`.
// The contract (what a manuscript may use) is typst/README.md.

#import "book.typ": chapter, edition, volume
#import "blocks.typ": (
  anchor, bnf, citation, details, diagram, display, epigraph, exercise,
  output, pending-link, quiz, solution, xlink,
)
#import "check.typ": code-role, hidden-code
#import "code.typ": link-table, linked-code
#import "profile.typ": except, langname, only, profile, sf-lang, snippet, tok, variant
#import "share.typ": side

// The address of this Korean edition's repository, which the Lean edition
// cites. The book identifiers in typst-press.toml start with the same
// address: change both together.
#let REPOSITORY-URL = "https://github.com/2chanhaeng/software-foundation-ko"

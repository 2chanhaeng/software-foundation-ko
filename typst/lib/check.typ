// Markers for the checker of an edition's code (the Lean edition's:
// lean/tools/sfl.py, see lean/PORTING.md). They render nothing: the PDF
// and the HTML are the same with or without them. The checker compiles a
// volume, queries its code blocks and these markers in reading order and
// turns them into modules it compiles:
//
//   #code-role("error")[```lean … ```]      a shown block with a role
//   #hidden-code(```lean … ```)             code compiled but not shown
//   #output(severity: "information", ```…```)   (blocks.typ) the message of
//                                           the code block before it
//
// A code block without a role is compiled as it stands. Nothing here
// knows which editions exist; the roles are the checker's.

// The roles of a shown code block that is not compiled as it stands:
// - error: the checker expects it to fail (`expect`: a piece of the
//   message it must give, when no #output after the block shows it);
// - experiment: it is compiled but leaves nothing behind;
// - recall, recall-strict, recall-statement, recall-source: it restates a
//   declaration of the language's library and is checked against it;
// - display: it is shown only (a goal, a schematic text), never compiled;
// - unsaved: it is compiled but is not part of the student's file (the
//   answer of a quiz, a block the original marks to be ignored).
#let CODE-ROLES = (
  "error",
  "experiment",
  "recall",
  "recall-strict",
  "recall-statement",
  "recall-source",
  "display",
  "unsaved",
)

// The checker's record of a marker: invisible, found by
// `query(metadata)` among the values that have the key `sf-code`.
#let code-mark(kind, ..fields) = metadata((sf-code: kind, ..fields.named()))

// The text of the raw block of a marker's body (the body itself, or the
// one raw element in it).
#let marked-raw(body, name) = {
  if type(body) == content and body.func() == raw { return body }
  let children = if type(body) == content and body.has("children") {
    body.children.filter(c => c.func() == raw)
  } else { () }
  if children.len() != 1 { panic(name + ": the body must be one code block") }
  children.first()
}

// A shown code block with a role: `#code-role("error")[```lean …```]`, in
// a side's parts `"name": code-role("error")[```lean …```]`.
#let code-role(role, expect: none, body) = {
  if role not in CODE-ROLES {
    panic("code-role: unknown role '" + role + "' (one of " + CODE-ROLES.join(", ") + ")")
  }
  let it = marked-raw(body, "code-role")
  code-mark("role", role: role, expect: expect, text: it.text)
  body
}

// Code that is compiled where it stands but not shown:
// `#hidden-code(```lean …```)`.
#let hidden-code(body) = {
  let it = marked-raw(body, "hidden-code")
  code-mark("hidden", lang: it.lang, text: it.text)
}

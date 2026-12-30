// Shared text: a chapter written once for several editions.
//
// The shared file (typst/common/…) defines a function whose body is the
// chapter's text and whose parameters are what each edition gives it:
//
//   #let stlcprop(id, t, part) = [
//   = StlcProp: STLC의 성질
//   #id("StlcProp")                       the edition's label of the heading
//   … #t[`Gamma`][를] …                   a token the editions spell apart
//   #part("progress")                     blocks that are the edition's own
//   #part("연습문제 x")[ … ]                shared blocks the edition may set
//   ]                                       in a box of its own
//
// The edition's chapter file (its *side*) calls it:
//
//   #stlcprop(..side(ids, parts, tokens: tokens))
//
// - ids: (key: <label>, …) — the edition's labels, for headings (`#id`
//   on the line after the heading attaches the label to it), `#link(id(…))`
//   and `#anchor(id(…))`.
// - parts: (name: content or none, …) — every part the text names. A part
//   called with shared blocks (`#part("…")[…]`) is a function of them:
//   `body => body` (they stand as they are) or `body => exercise(…, body)`.
// - tokens: (key: content, key: (body: content, batchim: bool, rieul:
//   bool), …), or none. A token `#t[body]` is keyed by its body's plain
//   text (`#t("key")[body]` when written out). With `tokens: none` the
//   edition spells every token as the body and keeps every particle as
//   written (the canonical edition, whose words the text is written in);
//   otherwise every token must be in the table, and a particle after it
//   (`#t[body][를]`) is chosen by how the edition's spelling is read
//   (`batchim`, `rieul`, as for the language name in profile.toml).
//
// Nothing here knows which editions exist.

#import "profile.typ": josa-for

// The plain text of a token's body, as its key: text, raw text, quotes
// and spaces (a run of spaces is one space, as in markup).
#let token-key(it) = {
  if it == none { "" } else if type(it) == str { it } else if it.func() == smartquote {
    if it.double { "\"" } else { "'" }
  } else if it.func() == [ ].func() { " " } else if it.has("text") {
    if type(it.text) == str { it.text } else { token-key(it.text) }
  } else if it.has("children") {
    it.children.map(token-key).join()
  } else if it.has("child") { token-key(it.child) } else if it.has("body") {
    token-key(it.body)
  } else { "" }
}

// The functions a shared text is called with: `(id, t, part)`.
#let side(ids, parts, tokens: none) = {
  let id(key) = {
    if key not in ids {
      panic("this edition's side gives no label for '" + key + "' (its `ids`)")
    }
    ids.at(key)
  }
  let part(name, ..body) = {
    if name not in parts {
      panic("this edition's side has no part '" + name + "' (its `parts`)")
    }
    let fill = parts.at(name)
    if body.pos().len() == 0 { return fill }
    if type(fill) != function {
      panic("the part '" + name + "' wraps shared blocks: this edition's side must give a function (body => …)")
    }
    fill(body.pos().first())
  }
  let t(..args) = {
    let pos = args.pos()
    let explicit = type(pos.first()) == str
    let key = if explicit { pos.first() } else { token-key(pos.first()) }
    let rest = if explicit { pos.slice(1) } else { pos }
    let body = rest.at(0)
    let josa = token-key(rest.at(1, default: ""))
    if tokens == none { return [#body#josa] }
    if key not in tokens {
      panic("this edition's side has no spelling of the token '" + key + "' (its `tokens`)")
    }
    let entry = tokens.at(key)
    let spelled = if type(entry) == dictionary { entry.body } else { entry }
    if josa == "" { return spelled }
    if type(entry) != dictionary or "batchim" not in entry {
      panic("the token '" + key + "' is followed by '" + josa
        + "': its spelling needs `batchim` (and `rieul`)")
    }
    [#spelled#josa-for(josa, batchim: entry.batchim, rieul: entry.at("rieul", default: false))]
  }
  (id, t, part)
}

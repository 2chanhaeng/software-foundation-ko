// Code: the look of raw text, syntax highlighting, and code blocks whose
// tokens link to definitions (linked code).
//
// In the PDF, code is highlighted by Typst (with the syntaxes below for the
// languages it does not bundle). In the HTML, a code block is
// `<pre class="language-LANG">` holding only its text, and inline code is
// `<code>`; a linked block also holds `<a href>` and `<span id>` elements.

#import "fonts.typ": fonts
#import "style.typ": CODE-FILL, CODE-SIZE, CODE-STROKE, INLINE-CODE-SCALE
#import "util.typ": children-of, is-html, plain

// Syntax definitions that Typst does not bundle (Coq/Rocq). OCaml and Lean
// are bundled.
#let SYNTAXES = ("syntaxes/coq.sublime-syntax",)

// Language tags that name the same language; the first form is the one the
// HTML class uses.
#let LANGUAGE-ALIASES = (rocq: "coq", Coq: "coq", Rocq: "coq", lean4: "lean")

// The language of a raw element, normalised (none if it has none).
#let language-of(lang) = if lang == none or lang == "" { none } else {
  LANGUAGE-ALIASES.at(lang, default: lang)
}

// The attributes of the HTML element of code in a language.
#let language-attrs(lang) = {
  let lang = language-of(lang)
  if lang == none { (:) } else { (class: "language-" + lang) }
}

// A code block for the HTML export: `<pre class="language-LANG">TEXT</pre>`.
#let html-pre(text, lang) = html.elem("pre", attrs: language-attrs(lang), text)

// The rules for raw text, applied by the book template.
#let code-rules(body) = {
  set raw(syntaxes: SYNTAXES)
  show raw: set text(font: fonts.mono)
  show raw.where(block: false): set text(size: INLINE-CODE-SCALE / 0.8)
  show raw.where(block: true): set text(size: CODE-SIZE)
  show raw.where(block: true): set par(justify: false)
  show raw.where(block: true): set block(
    width: 100%,
    fill: CODE-FILL,
    stroke: 0.5pt + CODE-STROKE,
    inset: (x: 8pt, y: 6.5pt),
    radius: 2pt,
    above: 1em,
    below: 1.1em,
  )
  show raw.where(block: true): it => context {
    if is-html() { html-pre(it.text, it.lang) } else { it }
  }
  show raw.where(block: false): it => context {
    if is-html() {
      html.elem("code", attrs: language-attrs(it.lang), it.text)
    } else { it }
  }
  body
}

// --- Linked code -------------------------------------------------------------
//
// A linked block is an ordinary raw block plus a table of the tokens that
// link somewhere (`ref`) or are a link target (`def`). The table lists the
// tokens in reading order, each as `KIND SKIP TOKEN TARGET` (tab-separated):
// a token is placed at the eligible occurrence of TOKEN after skipping SKIP
// eligible ones, searching from the end of the previous token. Eligible:
// outside comments, and not cutting an identifier in two. These are the
// rules of the Verso edition's SFVerso.CoqLinks (in the git history,
// sfverso/SFVerso/CoqLinks.lean of commit 88771b8).

// Characters of identifiers (as SFVerso.CoqLinks.isIdentChar).
#let IDENT-CHARS = "A-Za-z0-9_À-ÖØ-öø-ɏͰ-Ͽ₀-₉"
#let IDENT-RUN = regex("[" + IDENT-CHARS + "]+")
#let IDENT-FIRST = regex("^[" + IDENT-CHARS + "]")
#let IDENT-LAST = regex("[" + IDENT-CHARS + "]$")
#let LABEL-NAME = regex("^[A-Za-z0-9_-]+$")

// Comment syntax by language: the delimiters to scan for, and what they are.
#let COMMENT-RULES = (
  coq: (pattern: regex("\(\*|\*\)|\""), open: "(*", close: "*)", line: none),
  ocaml: (pattern: regex("\(\*|\*\)|\""), open: "(*", close: "*)", line: none),
  lean: (
    pattern: regex("\\\\.|/-|-/|--|\"|\n"),
    open: "/-",
    close: "-/",
    line: "--",
  ),
)

// The byte ranges of the comments of `code` (nested block comments, line
// comments), ignoring comment openers inside string literals.
#let comment-ranges(code, lang) = {
  let rule = COMMENT-RULES.at(lang, default: none)
  if rule == none { return () }
  let ranges = ()
  let depth = 0
  let in-string = false
  let in-line = false
  let start = 0
  for m in code.matches(rule.pattern) {
    let t = m.text
    if in-line {
      if t == "\n" {
        in-line = false
        ranges.push((start, m.start))
      }
    } else if depth > 0 {
      if t == rule.open { depth += 1 } else if (
        t == rule.close
          or (t == rule.line and code.slice(m.start + 1).starts-with(rule.close))
      ) {
        depth -= 1
        if depth == 0 { ranges.push((start, m.end + int(t != rule.close))) }
      }
    } else if in-string {
      if t == "\"" { in-string = false }
    } else if t == rule.open {
      depth = 1
      start = m.start
    } else if t == "\"" { in-string = true } else if t == rule.line {
      in-line = true
      start = m.start
    }
  }
  if depth > 0 or in-line { ranges.push((start, code.len())) }
  ranges
}

// Whether a token can overlap itself (`::` in `:::`); such tokens are
// searched for at every position, others with a fast literal search.
#let self-overlapping(token) = {
  let cs = token.clusters()
  range(1, cs.len()).any(i => token.starts-with(cs.slice(i).join()))
}

// The start of every occurrence of `token` in `code`.
#let occurrences(code, token) = {
  if not self-overlapping(token) {
    return code.matches(token).map(m => m.start)
  }
  let starts = ()
  let from = 0
  let step = token.clusters().first().len()
  while true {
    let found = code.slice(from).position(token)
    if found == none { break }
    starts.push(from + found)
    from += found + step
  }
  starts
}

// The characters of a URL that need no escaping: the unreserved and the
// reserved ones of RFC 3986 (`#` and `%` included; `%` is handled apart).
#let URL-SAFE = regex("^[A-Za-z0-9\\-._~:/?#\\[\\]@!$&'()*+,;=]$")

// A URL with what it may not hold written as percent escapes (`<` as
// `%3C`, `>` as `%3E`, a space, a non-ASCII letter as its UTF-8 bytes …);
// an escape already there (`%3C`) stays as it is.
#let url-encode(url) = {
  let cs = url.clusters()
  let out = ()
  let hex(b) = (if b < 16 { "0" } else { "" }) + upper(str(b, base: 16))
  for (i, c) in cs.enumerate() {
    let escaped = c == "%" and cs.slice(i + 1, calc.min(i + 3, cs.len())).join().match(regex("^[0-9A-Fa-f]{2}$")) != none
    if escaped or c.match(URL-SAFE) != none { out.push(c) } else {
      out.push(array(bytes(c)).map(b => "%" + hex(b)).join())
    }
  }
  out.join()
}

// Reads link tables: `[KEY]` lines start a table, entries are
// `KIND\tSKIP\tTOKEN\tTARGET` (an external target is a URL, written to the
// document percent-encoded), blank lines and `//` lines are skipped.
// Returns a dictionary from key to an array of entries.
#let parse-link-tables(source, name: "link table") = {
  let tables = (:)
  let key = none
  let entries = ()
  for (n, raw-line) in source.split("\n").enumerate() {
    let line = raw-line.trim("\r", at: end)
    let where = name + ", line " + str(n + 1)
    if line.trim() == "" or line.starts-with("//") { continue }
    if not line.contains("\t") {
      if not (line.starts-with("[") and line.ends-with("]")) {
        panic(where + ": expected `[KEY]` or a tab-separated entry: " + line)
      }
      if key != none { tables.insert(key, entries) }
      key = line.slice(1, -1)
      entries = ()
      continue
    }
    let fields = line.split("\t")
    if fields.len() != 4 {
      panic(where + ": an entry needs four tab-separated fields: " + line)
    }
    let (kind, skip, token, target) = fields
    if kind not in ("ref", "def") {
      panic(where + ": unknown kind '" + kind + "'")
    }
    if token == "" or target == "" {
      panic(where + ": empty token or target")
    }
    let dest = if kind == "def" { target } else if (
      target.starts-with("<") and target.ends-with(">")
    ) { label(target.slice(1, -1)) } else { url-encode(target) }
    let name-to-check = if kind == "def" { target } else if type(dest) == label {
      str(dest)
    } else { none }
    if name-to-check != none and name-to-check.match(LABEL-NAME) == none {
      panic(where + ": label '" + name-to-check + "' may only use A-Z a-z 0-9 _ -")
    }
    entries.push((kind: kind, skip: int(skip), token: token, dest: dest))
  }
  if key != none { tables.insert(key, entries) }
  else if entries.len() > 0 { tables.insert("", entries) }
  tables
}

// Places the entries of a table in `code`: the pieces
// `(start, end, kind, dest)` in order, or a panic naming the first entry
// that has no place.
#let place-links(code, lang, entries, name: "link table") = {
  let comments = comment-ranges(code, lang)
  let run-starts = (:)
  let run-ends = (:)
  for run in code.matches(IDENT-RUN) {
    run-starts.insert(str(run.start), true)
    run-ends.insert(str(run.end), true)
  }
  let found-at = (:)
  let cursors = (:)
  let pieces = ()
  let pos = 0
  for (i, entry) in entries.enumerate() {
    let token = entry.token
    if token not in found-at {
      found-at.insert(token, occurrences(code, token))
      cursors.insert(token, 0)
    }
    let starts = found-at.at(token)
    let first-ident = token.match(IDENT-FIRST) != none
    let last-ident = token.match(IDENT-LAST) != none
    let left = entry.skip
    let place = none
    let k = cursors.at(token)
    while k < starts.len() and starts.at(k) < pos { k += 1 }
    cursors.insert(token, k)
    while k < starts.len() {
      let start = starts.at(k)
      let end = start + token.len()
      k += 1
      if first-ident and str(start) not in run-starts { continue }
      if last-ident and str(end) not in run-ends { continue }
      if comments.len() > 0 and comments.any(c => c.at(0) < end and start < c.at(1)) {
        continue
      }
      if left == 0 {
        place = start
        break
      }
      left -= 1
    }
    if place == none {
      panic(
        name + ": entry " + str(i + 1) + " ('" + token + "' after skipping "
          + str(entry.skip) + ") is not in the code",
      )
    }
    pieces.push((
      start: place,
      end: place + token.len(),
      kind: entry.kind,
      dest: entry.dest,
    ))
    pos = place + token.len()
  }
  pieces
}

// An anchor for the HTML: `<span id="NAME">body</span>`, labelled. The id
// is written out because Typst only writes the ids of labels that some link
// in the document points to.
#let html-anchor(name, body) = [#html.elem("span", attrs: (id: name), body)#label(name)]

// An anchor for the PDF: an invisible, labelled point.
#let pdf-anchor(name) = [#metadata(none)#label(name)]

// A linked token for the PDF.
#let decorate(piece, it, first) = {
  if piece.kind == "ref" { link(piece.dest, it) } else if first {
    pdf-anchor(piece.dest) + it
  } else { it }
}

// One highlighted line of a linked block, with its links laid over: each
// highlighted run inside a link is wrapped in it; a run that a link cuts is
// split, and its parts keep the run's style.
#let link-line(line, spans) = {
  let pos = 0
  let out = ()
  let first = 0 // the first span that may still meet a run
  for run in children-of(line.body) {
    let run-text = if run.has("child") and run.child.has("text") {
      run.child.text
    } else { plain(run) }
    let (s, e) = (pos, pos + run-text.len())
    pos = e
    while first < spans.len() and spans.at(first).end <= s { first += 1 }
    let hits = ()
    let k = first
    while k < spans.len() and spans.at(k).start < e {
      hits.push(spans.at(k))
      k += 1
    }
    if hits.len() == 0 {
      out.push(run)
      continue
    }
    let hit = hits.first()
    if hits.len() == 1 and hit.start <= s and e <= hit.end {
      out.push(decorate(hit, run, hit.start == s))
      continue
    }
    // A link cuts the run: split its text, keeping its style.
    let parts = ()
    let at = s
    for h in hits {
      let (a, b) = (calc.max(h.start, s), calc.min(h.end, e))
      if a > at { parts.push(run-text.slice(at - s, a - s)) }
      parts.push(decorate(h, run-text.slice(a - s, b - s), h.start == a))
      at = b
    }
    if at < e { parts.push(run-text.slice(at - s)) }
    let replacement = parts.join()
    // The run is `styled(child: text)`: replacing the text inside it keeps
    // its colour.
    out.push({
      show run-text: replacement
      run
    })
  }
  out.join()
}

// A raw block with its links: HTML `<pre class="language-LANG">` with `<a>`
// and `<span id>`; PDF the highlighted block with links laid over.
#let linked-raw(it, pieces) = context {
  let code = it.text
  if is-html() {
    let out = ()
    let pos = 0
    for p in pieces {
      if p.start > pos { out.push(code.slice(pos, p.start)) }
      let token = code.slice(p.start, p.end)
      out.push(if p.kind == "ref" { link(p.dest, token) } else {
        html-anchor(p.dest, token)
      })
      pos = p.end
    }
    if pos < code.len() { out.push(code.slice(pos)) }
    return html-pre(out.join(), it.lang)
  }
  let line-starts = (0,) + code.matches("\n").map(m => m.end)
  let by-line = (:)
  let index = 0
  for p in pieces {
    while index + 1 < line-starts.len() and line-starts.at(index + 1) <= p.start {
      index += 1
    }
    let base = line-starts.at(index)
    let key = str(index + 1)
    by-line.insert(
      key,
      by-line.at(key, default: ())
        + ((start: p.start - base, end: p.end - base, kind: p.kind, dest: p.dest),),
    )
  }
  show raw.line: line => {
    let spans = by-line.at(str(line.number), default: none)
    if spans == none { line } else { link-line(line, spans) }
  }
  it
}

// The raw element inside a content (the body of `linked`).
#let find-raw(body) = {
  if body.func() == raw { return body }
  for child in children-of(body) {
    if child.func() == raw { return child }
    if child.has("body") and type(child.body) == content {
      let found = find-raw(child.body)
      if found != none { return found }
    }
  }
  none
}

// A raw block with an explicit table:
// `#linked-code("def\t0\tday\tlf-coq-Basics-day")[```coq …```]`.
#let linked-code(table, body, name: "linked-code") = {
  let it = find-raw(body)
  if it == none { panic(name + ": the body has no raw block") }
  let tables = parse-link-tables(table, name: name)
  let entries = tables.values().join()
  if entries == none { entries = () }
  linked-raw(it, place-links(it.text, language-of(it.lang), entries, name: name))
}

// The link tables of a chapter, read once:
// `#let linked = link-table(read("basics.links.tsv"))`, then
// `#linked(2)[```coq …```]` for the block of table `[2]`.
#let link-table(source, name: "link table") = {
  let tables = parse-link-tables(source, name: name)
  (key, body) => {
    let key = str(key)
    let it = find-raw(body)
    let where = name + " [" + key + "]"
    if it == none { panic(where + ": the body has no raw block") }
    if key not in tables { panic(where + ": no such table") }
    linked-raw(
      it,
      place-links(it.text, language-of(it.lang), tables.at(key), name: where),
    )
  }
}

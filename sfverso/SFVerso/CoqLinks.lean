/-!
Placing the identifier links of a Coq code block.

The text of a Coq block is plain Coq. Its links and definition anchors come
from a separate table that lists, in reading order, the linked tokens of the
block. Each entry is found in the text by searching forward from the end of
the previous entry for the next *eligible* occurrence of its token, after
skipping as many eligible occurrences as the entry says. An occurrence is
eligible when it lies outside Coq comments and does not cut an identifier in
two. Because comments are never searched, translating or editing a comment
never moves a link.

`tools/sfko/verso_links.py` implements the same rules; the two must agree.

A table is text with one entry per line, its four fields separated by tabs:

```
KIND SKIP TOKEN TARGET
```

* `KIND` is `ref` (a link) or `def` (a definition anchor).
* `SKIP` is the number of eligible occurrences of `TOKEN` to pass over.
* `TOKEN` is the exact text of the link in the block.
* `TARGET` of a `ref` is `#ANCHOR` (an anchor of this book), `@TAG` (a chapter
  or section of this book), or any other URL, which is used as it is. The
  `TARGET` of a `def` is the anchor's id.

Blank lines are ignored.
-/

namespace SFVerso.CoqLinks

/-- What a linked token of a Coq block is. -/
inductive Piece where
  /-- Plain text. -/
  | text (text : String)
  /-- A link to `target` (see the module documentation for its forms). -/
  | link (text : String) (target : String)
  /-- The definition site that anchor `id` marks. -/
  | anchor (text : String) (id : String)
deriving Repr, BEq, Inhabited

/-- One line of a link table. -/
structure Entry where
  isDef : Bool
  skip : Nat
  token : String
  target : String
deriving Repr, BEq, Inhabited

/--
Characters that make up identifiers: ASCII letters and digits, `_`, Latin
and Greek letters, and subscript digits. The prime is left out: coqdoc links
it as a token of its own in notations such as `'p`.
-/
def isIdentChar (c : Char) : Bool :=
  c.isAlphanum || c == '_' ||
    ('À' ≤ c && c ≤ 'Ö') || ('Ø' ≤ c && c ≤ 'ö') ||
    ('ø' ≤ c && c ≤ 'ɏ') || ('Ͱ' ≤ c && c ≤ 'Ͽ') ||
    ('₀' ≤ c && c ≤ '₉')

/--
Marks the characters that belong to Coq comments, which nest. Comment openers
inside string literals do not count; quotes inside comments are not special.
-/
def commentMask (cs : Array Char) : Array Bool := Id.run do
  let n := cs.size
  let mut mask := Array.replicate n false
  let mut i := 0
  let mut depth := 0
  let mut inString := false
  while i < n do
    let c := cs[i]!
    let next := cs.getD (i + 1) ' '
    if depth > 0 then
      mask := mask.set! i true
      if c == '(' && next == '*' then
        mask := mask.set! (i + 1) true
        depth := depth + 1
        i := i + 2
      else if c == '*' && next == ')' then
        mask := mask.set! (i + 1) true
        depth := depth - 1
        i := i + 2
      else
        i := i + 1
    else if inString then
      if c == '"' then inString := false
      i := i + 1
    else if c == '(' && next == '*' then
      mask := (mask.set! i true).set! (i + 1) true
      depth := 1
      i := i + 2
    else
      if c == '"' then inString := true
      i := i + 1
  return mask

/-- Whether `token` occurs at `i` in a way that a link may be placed there. -/
def eligible (cs : Array Char) (mask : Array Bool) (token : Array Char) (i : Nat) : Bool :=
  let m := token.size
  let n := cs.size
  m > 0 && i + m ≤ n &&
    (List.range m).all (fun k => cs[i + k]! == token[k]! && !mask[i + k]!) &&
    (!isIdentChar token[0]! || i == 0 || !isIdentChar cs[i - 1]!) &&
    (!isIdentChar token[m - 1]! || i + m == n || !isIdentChar cs[i + m]!)

/-- The position of the eligible occurrence of `token` after `skip` others, from `start`. -/
def find (cs : Array Char) (mask : Array Bool) (token : Array Char) (start skip : Nat) :
    Option Nat := Id.run do
  let mut left := skip
  for i in [start:cs.size] do
    if eligible cs mask token i then
      if left == 0 then return some i
      left := left - 1
  return none

/-- Reads one line of a link table. -/
def parseEntry (line : String) : Except String Entry := do
  match line.splitOn "\t" with
  | [kind, skip, token, target] =>
    let isDef ← match kind with
      | "ref" => pure false
      | "def" => pure true
      | other => throw s!"unknown kind '{other}' in link entry '{line}'"
    let some skip := skip.toNat?
      | throw s!"bad skip count '{skip}' in link entry '{line}'"
    if token.isEmpty || target.isEmpty then
      throw s!"empty token or target in link entry '{line}'"
    pure { isDef, skip, token, target }
  | _ => throw s!"a link entry needs four tab-separated fields: '{line}'"

/-- Reads a link table. -/
def parseTable (table : String) : Except String (Array Entry) :=
  (table.splitOn "\n").toArray.filter (!·.trimAscii.isEmpty) |>.mapM parseEntry

private def slice (cs : Array Char) (start stop : Nat) : String :=
  String.ofList (cs.extract start stop).toList

/-- Cuts `code` into pieces at the places where the entries of a link table fall. -/
def place (code : String) (entries : Array Entry) : Except String (Array Piece) := do
  let cs := code.toList.toArray
  let mask := commentMask cs
  let mut pieces : Array Piece := #[]
  let mut pos := 0
  for h : k in [0:entries.size] do
    let e := entries[k]
    let token := e.token.toList.toArray
    let some i := find cs mask token pos e.skip
      | throw s!"link entry {k + 1} ('{e.token}' after skipping {e.skip}) is not in the code \
          after offset {pos}; the code no longer matches its link table"
    if i > pos then pieces := pieces.push (.text (slice cs pos i))
    pieces := pieces.push <|
      if e.isDef then .anchor e.token e.target else .link e.token e.target
    pos := i + token.size
  if pos < cs.size then pieces := pieces.push (.text (slice cs pos cs.size))
  return pieces

end SFVerso.CoqLinks

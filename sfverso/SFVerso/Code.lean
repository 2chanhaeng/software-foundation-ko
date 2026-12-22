import VersoManual
import SFVerso.Anchor
import SFVerso.CoqLinks

/-!
Code in other languages than Lean.

* ```` ```coq ```` is Coq (Rocq) code. With `(links := N)`, the identifier
  links and definition anchors of the block come from the link table `N` of the
  chapter (see `SFVerso.CoqLinks`): the string constant
  `<chapter module>.CoqLinks.b<N>`, defined in the module
  `<chapter module>.CoqLinks`, which the chapter imports.
* ```` ```ocaml ```` is OCaml code.

Both become `<pre class="language-LANG">` with the code as text. In a Coq block,
a link is `<a href="ADDRESS">TOKEN</a>` and a definition anchor is
`<span id="ID">TOKEN</span>`; nothing else is added.
-/

open Lean Elab
open Verso ArgParse Doc Elab Genre.Manual
open Verso.Output Html
open SFVerso.CoqLinks (Piece)

namespace SFVerso

/-- A piece of a Coq block as JSON-friendly strings. -/
def Piece.encode : Piece → Array String
  | .text s => #["t", s]
  | .link s target => #["l", s, target]
  | .anchor s id => #["d", s, id]

/-- A `pre` element whose class names the language of its code. -/
def languagePre (language : String) (content : Html) : Html :=
  Html.element "pre" #[("class", s!"language-{language}")] content

private def pieceHtml (state : TraverseState) (piece : Array String) :
    Except String Html :=
  match piece with
  | #["t", s] => pure (Html.text s)
  | #["l", s, target] => do
    let href ← resolveTarget state target
    pure (Html.element "a" #[("href", href)] (Html.text s))
  | #["d", s, id] => pure (Html.element "span" #[("id", id)] (Html.text s))
  | other => throw s!"Malformed piece of a Coq block: {other}"

/--
The pieces of a Coq block, which travel as one JSON string: a string literal
keeps the elaborated term small however long the block is.
-/
def decodePieces (data : Json) : Except String (Array (Array String)) := do
  let .str encoded := data | throw s!"expected a string, got {data.compress}"
  FromJson.fromJson? (← Json.parse encoded)

block_extension Block.coq (encoded : String) where
  data := Json.str encoded
  traverse _ data _ := do
    match decodePieces data with
    | .error err => reportError s!"Malformed Coq block: {err}"
    | .ok pieces =>
      for piece in pieces do
        if let #["d", _, id] := piece then registerAnchor id
    pure none
  toTeX := none
  toHtml := some fun _ _ _ data _ => do
    let .ok pieces := decodePieces data
      | reportError s!"Malformed Coq block: {data.compress}"
        return .empty
    let state ← Doc.Html.HtmlT.state
    let mut parts : Array Html := #[]
    for piece in pieces do
      match pieceHtml state piece with
      | .ok html => parts := parts.push html
      | .error err =>
        reportError s!"In a Coq block: {err}"
        parts := parts.push (Html.text (piece[1]?.getD ""))
    return languagePre "coq" (.seq parts)

block_extension Block.otherCode (language : String) (code : String) where
  data := Json.arr #[.str language, .str code]
  traverse _ _ _ := pure none
  toTeX := none
  toHtml := some fun _ _ _ data _ => do
    let .arr #[.str language, .str code] := data
      | reportError s!"Malformed code block: {data.compress}"
        return .empty
    return languagePre language (Html.text code)

/-- The arguments of a Coq block. -/
structure CoqArgs where
  /-- The number of the block's link table, if it has one. -/
  links : Option Nat

instance : FromArgs CoqArgs DocElabM where
  fromArgs := CoqArgs.mk <$> .named `links .nat true

/-- The link table `n` of the chapter being elaborated. -/
def linkTable (n : Nat) : DocElabM String := do
  let name := (← getMainModule) ++ `CoqLinks ++ Name.mkSimple s!"b{n}"
  let some info := (← getEnv).find? name
    | throwError m!"There is no link table {name}; is the chapter's CoqLinks module imported?"
  match info.value?.map (·.consumeMData) with
  | some (Expr.lit (Literal.strVal table)) => pure table
  | _ => throwError m!"The link table {name} is not a string literal"

/-- Coq code, with the links of its link table if one is given. -/
@[code_block]
def coq : CodeBlockExpanderOf CoqArgs
  | {links}, str => do
    let code := str.getVersoCodeBlock
    let pieces ← match links with
      | none => pure #[Piece.text code]
      | some n =>
        match CoqLinks.parseTable (← linkTable n) >>= CoqLinks.place code with
        | .ok pieces => pure pieces
        | .error err => throwError m!"Coq block (links := {n}): {err}"
    let encoded := (ToJson.toJson (pieces.map Piece.encode)).compress
    ``(Verso.Doc.Block.other (Block.coq $(quote encoded)) #[Verso.Doc.Block.code $(quote code)])

/-- OCaml code. -/
@[code_block]
def ocaml : CodeBlockExpanderOf Unit
  | (), str =>
    ``(Verso.Doc.Block.other (Block.otherCode "ocaml" $(quote str.getVersoCodeBlock))
        #[Verso.Doc.Block.code $(quote str.getVersoCodeBlock)])

end SFVerso

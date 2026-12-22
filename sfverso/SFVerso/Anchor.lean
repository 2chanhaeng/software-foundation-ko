import VersoManual

/-!
Anchors: link targets inside the text that are not sections, such as the
entries of a bibliography and the definitions in Coq code.

An anchor has an id that is a valid slug (ASCII letters, digits, `-`, `_`). The
id is registered in the domain `SFVerso.anchor` and becomes the element's HTML
id, so a link to it is resolved by Verso to whichever page the anchor ends up
on.

* `{anchor "ID"}[text]` marks `text` as the anchor `ID`.
* `{anchorRef "ID"}[text]` links `text` to the anchor `ID`.
-/

open Lean Elab
open Verso ArgParse Doc Elab Genre.Manual
open Verso.Output Html

namespace SFVerso

/-- The domain in which anchors are registered. -/
def anchorDomain : Name := `SFVerso.anchor

/--
Registers the anchor `slug` on the current page, once: traversal runs several
times, and an anchor that is already registered is left alone.
-/
def registerAnchor [Monad m] [MonadStateOf TraverseState m] [MonadState TraverseState m] [MonadReaderOf TraverseContext m]
    [MonadBuildLog m] (slug : String) : m Unit := do
  if slug.sluggify.toString != slug then
    reportError s!"Anchor id '{slug}' may only contain ASCII letters, digits, '-' and '_'"
  else if ((← get).getDomainObject? anchorDomain slug).isNone then
    let id ← freshId
    let path := (← readThe TraverseContext).path
    if (← providedTag id path slug).isSome then
      modify (·.saveDomainObject anchorDomain slug id)

/--
The address of a link target: `#ID` is an anchor and `@TAG` a part (chapter or
section) of this book; anything else is an address already.
-/
def resolveTarget (state : TraverseState) (target : String) : Except String String :=
  match target.toList with
  | '#' :: rest => (·.relativeLink) <$> state.resolveDomainObject anchorDomain (String.ofList rest)
  | '@' :: rest => (·.relativeLink) <$> state.resolveDomainObject sectionDomain (String.ofList rest)
  | _ => pure target

inline_extension Inline.anchor (slug : String) where
  data := Json.str slug
  traverse _ data _ := do
    match data with
    | .str slug => registerAnchor slug
    | other => reportError s!"Expected an anchor id, got {other.compress}"
    pure none
  toTeX := none
  toHtml := some fun go _ data content => do
    let .str slug := data
      | reportError s!"Expected an anchor id, got {data.compress}"
        return .seq (← content.mapM go)
    pure (Html.element "span" #[("id", slug)] (.seq (← content.mapM go)))

/-- The arguments of `anchor` and `anchorRef`. -/
structure AnchorArgs where
  slug : String

instance : FromArgs AnchorArgs DocElabM where
  fromArgs := AnchorArgs.mk <$> .positional `slug .string

/-- Marks its content as the anchor with the given id. -/
@[role]
def anchor : RoleExpanderOf AnchorArgs
  | {slug}, content => do
    let content ← content.mapM elabInline
    ``(Verso.Doc.Inline.other (Inline.anchor $(quote slug)) #[$content,*])

/-- Links its content to the anchor with the given id. -/
@[role]
def anchorRef : RoleExpanderOf AnchorArgs
  | {slug}, content => do
    let content ← content.mapM elabInline
    ``(Verso.Doc.Inline.other (Verso.Genre.Manual.Inline.ref $(quote slug) (some SFVerso.anchorDomain) none)
        #[$content,*])

end SFVerso

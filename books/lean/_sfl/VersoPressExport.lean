/-
Copyright (c) 2026 verso-press contributors. Released under the MIT License.
-/
-- A copy of `export/VersoPressExport.lean` of verso-press (commit 9813129), adapted to the Verso
-- that Software Foundations in Lean is built with (`v4.34.0-patch1`, commit 8ac48dd), which
-- verso-press's step does not compile against. Verso 8ac48dd calls its HTML `Verso.Output.Html`
-- (`text`/`tag`/`seq`) rather than `Lean.Html` (`text`/`raw`/`element`/`seq`), has no
-- `partHeading`, its `Html.titlePage` takes the title rather than a heading, and it has no
-- `Html.Hoist`. So this copy converts the other constructors to the same JSON, builds the heading
-- of a page itself (`pageHeading`, `titlePage`), and writes the `id` of the part on it as Verso
-- a40afc8 does, so that links to a page lead to an anchor in the EPUB. Nothing else is changed. Replace this file with verso-press's own package once the book moves to that Verso.
module
public import VersoManual

/-!
# The pages of a book, for verso-press

A step for a book's `manualMain` that writes the content of every page of the multi-page
build as data, so that verso-press can read the book without parsing the HTML files.

The step renders the book a second time with Verso's own functions, in the same way as
`emitHtmlMulti` does, and keeps the content of each page (the `section` inside
`main > div.content-wrapper`) as a `Verso.Output.Html` tree instead of rendering it to text. The trees
are written as JSON to `<destination>/verso-press/pages.json` in the format that
`docs/lean-port/ARCHITECTURE.md` of verso-press describes:

```json
{"format": 1, "source": "https://…" | null,
 "pages": [{"path": "", "content": [NODE, …]}, {"path": "Chapter/", …}, …]}
```

where a `NODE` is a JSON string (text, not escaped), `{"raw": "…"}` (markup copied verbatim),
or `["tag", [["name", "value"], …], [NODE, …]]` (an element). Sequences are flattened into the
list of their parent's children. The pages are in reading order, which is the order of the
`next` buttons of the HTML pages.

A book uses it by adding the step to its `main`:

```lean
import VersoPressExport

def main := manualMain (%doc Book) (config := config)
  (extraSteps := [VersoPress.Export.step])
```

This module depends on Verso's internal functions (`partHeading`, `toc`, `Html.titlePage`, …)
and must be checked again whenever the supported revision of Verso changes. It writes nothing
else and changes nothing that Verso wrote.
-/

public section

namespace VersoPress.Export

open Lean (Json ToJson)
open Verso Genre Manual
open Verso.Doc
open Verso.Multi (AllRemotes)
open Verso.Code (LinkTargets)
open Verso.Code.Hover (State)

/-- The version of the format of the file. verso-press refuses a file of another version. -/
def FORMAT_VERSION : Nat := 1

/-- The directory under the build's destination that holds the file. -/
def EXPORT_DIRECTORY : String := "verso-press"

/-- The name of the file. -/
def PAGES_FILE : String := "pages.json"

/-- The key of a node of markup that is copied verbatim. -/
def RAW_KEY : String := "raw"

/-- A page of the multi-page build: its directory relative to the root (`""` for the front page,
`"A/B/"` for a section), and its content. -/
structure Page where
  path : String
  content : Verso.Output.Html

/-- The monad in which Verso renders the parts of a manual to HTML. -/
abbrev RenderM :=
  StateT (State Verso.Output.Html) (ReaderT AllRemotes (ReaderT ExtensionImpls (BuildLogT IO)))

/-- The JSON nodes of HTML: a sequence is flattened into its items. -/
def htmlNodes : Verso.Output.Html → Array Json
  | .text true s => #[.str s]
  | .text false s => #[Json.mkObj [(RAW_KEY, .str s)]]
  | .tag tag attrs children =>
    #[.arr #[.str tag, .arr (attrs.map fun (name, value) => .arr #[.str name, .str value]),
      .arr (htmlNodes children)]]
  | .seq items => items.attach.flatMap fun ⟨item, _⟩ => htmlNodes item

/-- The JSON of a page. -/
def Page.toJson (page : Page) : Json :=
  Json.mkObj [("path", .str page.path), ("content", .arr (htmlNodes page.content))]

/-- The path of a directory of the site, as the name of a page: `""` or `"A/B/"`. -/
def pagePath (path : Array String) : String :=
  String.join (path.toList.map (· ++ "/"))

/-- The name of the directory of a part's page, as `emitHtmlMulti` chooses it. -/
def partFile (part : Part Manual) : String :=
  part.metadata.bind (·.file) |>.getD (part.titleString.sluggify.toString)

/-- The heading of a part's page: its number, its title, and its permalink, with the `id` that its
tag has, as `partHeading` of Verso a40afc8 makes it. -/
def pageHeading (state : TraverseState) (ctxt : TraverseContext) (id : Option InternalId)
    (title : Verso.Output.Html) : Verso.Output.Html :=
  let attrs := id.map state.htmlId |>.getD #[]
  let permalinkHtml := id.map (permalink · state) |>.getD .empty
  .tag "h1" attrs (sectionHtml ctxt ++ title ++ permalinkHtml)

/-- The title page of the front page, as `Html.titlePage` of Verso a40afc8 writes it. -/
def titlePage (heading : Verso.Output.Html) (authors : List String) (authorshipNote : Option String)
    (intro : Verso.Output.Html) : Verso.Output.Html :=
  open Verso.Output.Html in {{
    <div class="titlepage">
      {{heading}}
      <div class="authors">
        {{authors.toArray.map ({{ <span class="author">{{Coe.coe ·}}</span> }})}}
        {{if let some note := authorshipNote then {{<p class="note">{{note}}</p>}} else .empty }}
      </div>
      {{intro}}
    </div>
  }}

/--
The pages of a part and of the parts below it, in reading order, rendered as `emitPart` of
`emitHtmlMulti` renders them.
-/
def partPages (config : Config) (linkTargets : LinkTargets Manual.TraverseContext)
    (authors : List String) (authorshipNote : Option String)
    (opts : Html.Options) (ctxt : TraverseContext) (state : TraverseState)
    (definitionIds : Lean.NameMap String)
    (root : Bool) (depth : Nat) (part : Part Manual) : RenderM (Array Page) := do
  let render {α} [Html.ToHtml Manual (ReaderT AllRemotes (ReaderT ExtensionImpls (BuildLogT IO))) α]
      (opts : Html.Options) (ctxt : TraverseContext) (x : α) : RenderM Verso.Output.Html :=
    Manual.toHtml opts ctxt state definitionIds linkTargets {} x
  let titleHtml ← Verso.Output.Html.seq <$> part.title.mapM (render opts ctxt)
  let heading := pageHeading state ctxt (part.metadata.bind (·.id)) titleHtml
  let introHtml ← Verso.Output.Html.seq <$> part.content.mapM (render opts ctxt)
  let whole := depth == 0 || part.htmlSplit == .never
  let contents ←
    if whole then
      Verso.Output.Html.seq <$> part.subParts.mapM fun p =>
        render {opts with headerLevel := 2} (ctxt.inPart p) p
    else pure .empty
  let subToc ← part.subParts.mapM fun p =>
    toc depth opts (ctxt.inPart p) state definitionIds linkTargets p
  let pageContent : Verso.Output.Html :=
    open Verso.Output.Html in
    if root then
      let subTocHtml := if subToc.size > 0 then {{
          <section>
          <h2>"Contents"</h2>
          <ol class="section-toc">{{subToc.map (·.html config.rootTocDepth)}}</ol>
          </section>
        }}
      else .empty
      let titlePage := titlePage heading authors authorshipNote introHtml
      {{<section>{{titlePage ++ contents}}{{subTocHtml}}</section>}}
    else
      let subTocHtml :=
        if !whole && subToc.size > 0 && part.htmlToc then
          {{<ol class="section-toc">{{subToc.map (·.html config.sectionTocDepth)}}</ol>}}
        else .empty
      {{<section>{{heading}}{{introHtml}}{{contents}}{{subTocHtml}}</section>}}
  let page : Page := {
    path := pagePath ctxt.path,
    content := relativizeLinks pageContent
  }
  if _h : whole then
    return #[page]
  else
  let children ← part.subParts.attach.mapM fun ⟨p, _⟩ =>
    partPages config linkTargets authors authorshipNote opts
      ({ctxt with path := ctxt.path.push (partFile p)}.inPart p) state definitionIds false
      (depth - 1) p
  return #[page] ++ children.flatten
termination_by depth
decreasing_by grind

/-- The pages of a book, from the text and state that Verso's traversal gave. -/
def bookPages (config : Config) (linkTargets : LinkTargets Manual.TraverseContext)
    (text : Part Manual) (state : TraverseState) : RenderM (Array Page) := do
  let authors := text.metadata.map (·.authors) |>.getD []
  let authorshipNote := text.metadata.bind (·.authorshipNote)
  let ctxt : TraverseContext := {}
  partPages config linkTargets authors authorshipNote {} ctxt state (state.definitionIds ctxt)
    true config.htmlDepth text

/-- The content of the file. -/
def pagesJson (config : Config) (pages : Array Page) : Json :=
  Json.mkObj [
    ("format", ToJson.toJson FORMAT_VERSION),
    ("source", ToJson.toJson config.sourceLink),
    ("pages", .arr (pages.map Page.toJson))
  ]

/--
The step that writes the pages of the multi-page build for verso-press. Add it to the
`extraSteps` of `manualMain`.

Rendering again reports nothing: whatever Verso reports about the content, it reported while
writing the HTML.
-/
def step (impls : ExtensionImpls := by exact extension_impls%)
    (linkTargets : TraverseState → AllRemotes → LinkTargets Manual.TraverseContext :=
      (·.localTargets ++ ·.remoteTargets)) : ExtraStep := fun mode config state text => do
  match mode with
  | .single => pure ()
  | .multi =>
    let remotes ← Verso.Multi.updateRemotes false config.remoteConfigFile (fun _ => pure ())
    let render := bookPages config (linkTargets state remotes) text state
    let (pages, _) ← (((render.run {}).run remotes).run impls).run default
    let dir := config.destination / EXPORT_DIRECTORY
    IO.FS.createDirAll dir
    IO.FS.writeFile (dir / PAGES_FILE) (pagesJson config pages).compress

end VersoPress.Export

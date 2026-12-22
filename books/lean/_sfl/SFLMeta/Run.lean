import VersoManual
-- Import the full `SFLMeta` aggregate (not just `Variant`): `manualMain`'s
-- default `extension_impls%`, and that of verso-press's export step, collect
-- the registered block/inline extensions from the environment of the module
-- that calls them, so every `block_extension` (`:::instructors`, `:::hide`,
-- `:::gradeTheorem`, …) must be in scope in a book's `Main.lean`, which imports
-- this module, or HTML rendering panics with "No block traversal implementation
-- found".  (This module is deliberately *not* part of the `SFLMeta` aggregate,
-- so importing it back is not a cycle.)
import SFLMeta

open Verso Genre Manual

namespace SFLMeta

/-!
# Building a volume of the Korean edition

Upstream builds each volume in four variants through `runVolume`, and extracts
`.lean` files for students with the saver.  The Korean edition publishes the
reading text only, through verso-press: each book's `Main.lean` renders the
*student* variant (full prose, solutions elided) into the default `_out/`
(multi-page HTML with one page per chapter, as upstream; the single-page HTML
when `--with-html-single` asks for it) and runs verso-press's export step last:

```lean
def main (args : List String) : IO UInt32 := do
  SFLMeta.setCurrVariant .student
  manualMain (SFLMeta.tagSections (%doc LF)) (options := args)
    (config := SFLMeta.bookConfig)
    (extraSteps := [SFLMeta.localizeTocHeading, VersoPress.Export.step])
```

`args` are `manualMain`'s options, such as verso-press's `--depth 2
--with-html-single`.  The upstream theme (`sfTheme`) and build stamp are left
out: verso-press gives the site its own theme, which follows the reader's light
or dark scheme, and stamps the version of the build on every page.
-/

/-- The render configuration of every volume of the Korean edition. -/
def bookConfig : RenderConfig where
  emitTeX := false
  emitHtmlSingle := .no
  emitHtmlMulti := .immediately
  htmlDepth := 2

/-- What separates the tag of a part from the place of a section below it in the tags that
`tagSections` makes. Tags that authors write do not have it. -/
def SECTION_TAG_SEPARATOR : String := "--"

/-- The heading of the table of contents in every page that Verso `v4.34.0-patch1` writes. -/
def VERSO_TOC_HEADING : String := "<span class=\"\">Table of Contents</span>"

/-- The end of the heading of the table of contents that opens the single page, which Verso writes
as `<h2>`, the indentation of the page, and this. -/
def VERSO_TOC_TITLE_END : String := "Table of Contents</h2>"

/-- The directory of the HTML that Verso writes in each mode, below the destination. -/
def htmlDirectory : Mode → System.FilePath
  | .single => "html-single"
  | .multi => "html-multi"

/-- `text` with `TABLE_OF_CONTENTS` in place of the English text of every `<h2>` heading that
ends with `VERSO_TOC_TITLE_END`. -/
def localizeTocTitles (text : String) : String :=
  match text.splitOn VERSO_TOC_TITLE_END with
  | [] => text
  | first :: rest =>
    rest.foldl (init := first) fun before after =>
      let heading := (before.dropEndWhile Char.isWhitespace).endsWith "<h2>"
      before ++ (if heading then s!"{TABLE_OF_CONTENTS}</h2>" else VERSO_TOC_TITLE_END) ++ after

/--
An extra step that puts `TABLE_OF_CONTENTS` in place of Verso's English headings of the table of
contents in the pages that Verso has just written (the site's pages and the single page that the
PDF is printed from).

verso-press translates these headings itself, but it looks for the markup of the Verso that it
was made with (`<span class>` and `<h2>Table of Contents</h2>`), and Verso `v4.34.0-patch1`
writes `<span class="">` and puts the indentation of the page inside the `<h2>`. The step must
come before verso-press's export step, which checks that its pages are newer than the HTML.
-/
def localizeTocHeading : ExtraStep := fun mode config _ _ => do
  let korean := s!"<span class=\"\">{TABLE_OF_CONTENTS}</span>"
  let files ← (config.destination / htmlDirectory mode).walkDir
  for file in files.filter (·.extension == some "html") do
    let text ← IO.FS.readFile file
    let localized := localizeTocTitles (text.replace VERSO_TOC_HEADING korean)
    unless localized == text do
      IO.FS.writeFile file localized

/--
`part`, with a tag for every part below it that has none: the tag of the nearest part above it that
has one, `--`, and the numbers of its place below that part, `Basics--2-1` for the first subsection
of the second section of the chapter `Basics`.

Verso makes the `id` of an untagged heading, and the tag that links to it, from its title, and in
the Korean edition nearly every heading is untagged and Korean. Verso's slugs replace every
character beyond ASCII with `___`, so these `id`s would be unreadable, and Verso `v4.34.0-patch1`
gives two headings under the same parts whose titles have the same length (`소개` and `요약`, not
only two `연습문제`) the same internal tag and then fails the build with "Duplicate tag" (its
`freshTag` looks for a provided tag instead of an internal one when it makes a tag unique). The tags
made here are unique, are the same in the English and the Korean text, which have the same
headings, and do not change when a title is translated or corrected.
-/
partial def tagSections (part : Doc.Part Manual) : Doc.Part Manual :=
  { part with subParts := tagBelow ((part.metadata.bind (·.tag)).getD "") #[] part.subParts }
where
  tagBelow (base : String) (place : Array Nat) (parts : Array (Doc.Part Manual)) :
      Array (Doc.Part Manual) :=
    parts.mapIdx fun i part =>
      let place := place.push (i + 1)
      match part.metadata.bind (·.tag) with
      | some tag => { part with subParts := tagBelow tag #[] part.subParts }
      | none =>
        let tag := base ++ SECTION_TAG_SEPARATOR ++ "-".intercalate (place.map toString).toList
        { part with
          metadata := some { part.metadata.getD {} with tag := some tag }
          subParts := tagBelow base place part.subParts }

end SFLMeta

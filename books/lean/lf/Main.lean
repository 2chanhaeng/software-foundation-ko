import VersoManual
import VersoPressExport
import SFLMeta.Run
import LF

open Verso.Genre Manual

/--
Renders Logical Foundations for verso-press: the student variant (full prose, solutions
elided) into `_out/`, with `manualMain`'s options such as `--depth 2
--with-html-single`, and the pages for verso-press last. Sections without a tag
get one from their place (`SFLMeta.tagSections`), and the heading of the table of
contents is in Korean (`SFLMeta.localizeTocHeading`); see `SFLMeta/Run.lean`.
-/
def main (args : List String) : IO UInt32 := do
  SFLMeta.setCurrVariant .student
  manualMain (SFLMeta.tagSections (%doc LF)) (options := args)
    (config := SFLMeta.bookConfig)
    (extraSteps := [SFLMeta.localizeTocHeading, VersoPress.Export.step])

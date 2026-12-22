import VersoManual
import VersoPressExport
import SECF

open Verso.Genre Manual

/-- verso-press asks for the multi-page and single-page HTML. -/
def config : RenderConfig where
  emitTeX := false
  emitHtmlSingle := .no
  emitHtmlMulti := .immediately
  htmlDepth := 2

/-- The export step comes last: it writes the pages for verso-press
after Verso has written the HTML. -/
def main := manualMain (%doc SECF) (config := config)
  (extraSteps := [VersoPress.Export.step])

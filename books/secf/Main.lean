import VersoManual
import SECF

open Verso.Genre Manual

/-- verso-press asks for the multi-page and single-page HTML. -/
def config : RenderConfig where
  emitTeX := false
  emitHtmlSingle := .no
  emitHtmlMulti := .immediately
  htmlDepth := 2

def main := manualMain (%doc SECF) (config := config)

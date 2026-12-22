import VersoManual

/-!
SVG drawings kept as vector graphics.

`{svgFigure "PATH"}` puts the SVG file at `PATH`, relative to the Lean file
that uses it, into the page as `<div class="diagram"><svg …>…</svg></div>`,
the form in which Verso writes its own diagrams. The file is read when the
chapter is elaborated; Lake does not notice changes to it, so touch the Lean
file (or clean the build) after editing a drawing.
-/

open Lean Elab
open Verso ArgParse Doc Elab Genre.Manual
open Verso.Output Html

namespace SFVerso

block_extension Block.svgFigure (svg : String) where
  data := Json.str svg
  traverse _ _ _ := pure none
  toTeX := none
  toHtml := some fun _ _ _ data _ => do
    let .str svg := data
      | reportError s!"Malformed SVG figure: {data.compress}"
        return .empty
    return Html.element "div" #[("class", "diagram")] (Html.raw svg)

/-- The arguments of `svgFigure`. -/
structure FigureArgs where
  path : String

instance : FromArgs FigureArgs DocElabM where
  fromArgs := FigureArgs.mk <$> .positional `path .string

/-- Inserts an SVG file as a drawing. -/
@[block_command]
def svgFigure : BlockCommandOf FigureArgs
  | {path} => do
    let source : System.FilePath := ← getFileName
    let file := (source.parent.getD ".") / path
    let svg ← IO.FS.readFile file
    unless svg.trimAsciiStart.startsWith "<svg" do
      throwError m!"{file} must start with an <svg> element"
    ``(Verso.Doc.Block.other (Block.svgFigure $(quote svg.trimAscii.copy)) #[])

end SFVerso

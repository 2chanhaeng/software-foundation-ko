/-
Copyright (c) 2026 ChanHaeng Lee. Released under the MIT License (see LICENSE).

The file system: the project's files, and the copy qctool tests.
-/

open System

namespace QCTool.Files

/-- Directories of a project that qctool neither reads nor copies (`.lake`, `.git`, …). -/
def skipped (name : String) : Bool := name.startsWith "." || name.startsWith "_qc_"

/-- The files under `root` (paths relative to it, sorted), outside directories `skip` names. -/
partial def list (root : FilePath) (skip : String → Bool) : IO (Array FilePath) := do
  let rec walk (rel : FilePath) : IO (Array FilePath) := do
    let entries ← (root / rel).readDir
    entries.foldlM (init := #[]) fun acc entry => do
      let path := if rel.toString.isEmpty then FilePath.mk entry.fileName else rel / entry.fileName
      if ← (root / path).isDir then
        if skip entry.fileName then return acc else return acc ++ (← walk path)
      else return acc.push path
  return (← walk "").qsort (·.toString < ·.toString)

/-- Writes `bytes` to `path` unless it holds them already; tells whether it wrote. -/
def writeIfChanged (path : FilePath) (bytes : ByteArray) : IO Bool := do
  if ← path.pathExists then
    if (← IO.FS.readBinFile path) == bytes then return false
  if let some dir := path.parent then IO.FS.createDirAll dir
  IO.FS.writeBinFile path bytes
  return true

/-- Copies the directory `src` to `dst`, everything in it included (empty directories
too: a Git checkout needs them). -/
partial def copyTree (src dst : FilePath) : IO Unit := do
  IO.FS.createDirAll dst
  for entry in ← src.readDir do
    if ← entry.path.isDir then copyTree entry.path (dst / entry.fileName)
    else IO.FS.writeBinFile (dst / entry.fileName) (← IO.FS.readBinFile entry.path)

/-- The path as qctool shows it, `./Exp.lean`. -/
def display (rel : FilePath) : String := "./" ++ "/".intercalate rel.components

/-- The module of a Lean file at `rel`: `StackCompiler/Exp.lean` is `StackCompiler.Exp`. -/
def moduleOf (rel : FilePath) : String := ".".intercalate (rel.withExtension "").components

end QCTool.Files

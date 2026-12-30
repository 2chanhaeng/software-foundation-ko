/-
Copyright (c) 2026 ChanHaeng Lee. Released under the MIT License (see LICENSE).

What qctool does: read the annotations of a Lake project, copy the project
next to it (`../_qc_<DIRNAME>.tmp`), and test the base and every mutant
there, one at a time: write the files of that version, `lake build`, and run
the tests (`lake env lean --run QCTop.lean`). The base must pass every test,
and every mutant must fail at least one (the mutant is killed); anything
else is an unexpected result.
-/

import QCTool.Files
import QCTool.Options
import QCTool.Runner
import QCTool.Syntax

open System

namespace QCTool

/-- A Lean file of the project. -/
structure Source where
  /-- Its path, relative to the project's directory. -/
  path : FilePath
  module : String
  parsed : Parsed
  deriving Inhabited

/-- A mutant: its number, its file (an index of the sources) and where it is in the file. -/
structure Mutant where
  id : Nat
  source : Nat
  ref : MutantRef

/-- How to print: ANSI colours or not. -/
inductive Style where
  | header | failure | success

private def styleCodes : Style → String
  | .header => "\x1b[31m\x1b[43m\x1b[1m"
  | .failure => "\x1b[37m\x1b[41m\x1b[1m"
  | .success => "\x1b[30m\x1b[42m\x1b[1m"

private def highlight (opts : Options) (style : Style) (s : String) : IO Unit :=
  IO.println (if opts.color then styleCodes style ++ s ++ "\x1b[m" else s)

/-- What one version of the project gave. -/
inductive Outcome where
  | buildFailed
  | ran (passed failed inconclusive : Nat)

/-- The command that runs Lake: the one that runs qctool, if Lake runs it. -/
private def lakeCommand : IO String := return (← IO.getEnv "LAKE").getD "lake"

/-- Runs Lake in the copy `dir`, without the paths of a Lake that may be running qctool.
Lake's artifact cache, kept in the copy, lets a version of a file that was built before
(the base, after a mutant) come back without being built again; Lake restores its
artifacts into the build directory, where the runner finds them. -/
private def lake (dir : FilePath) (args : Array String) : IO IO.Process.Output := do
  IO.Process.output {
    cmd := ← lakeCommand, args, cwd := dir
    env := #[("LEAN_PATH", none), ("LEAN_SRC_PATH", none), ("LAKE_ARTIFACT_CACHE", some "true"),
      ("LAKE_RESTORE_ARTIFACTS", some "true"),
      ("LAKE_CACHE_DIR", some (dir / ".lake" / "qctool-cache").toString)] }

private def lines (s : String) : List String := (s.splitOn "\n").filter (!·.isEmpty)

/-- The project's modules that Lake says it built: `✔ [3/5] Built Exp (1.2s)` is `Exp`. -/
private def builtModules (output : String) (modules : Array String) : List String :=
  (lines output).filterMap fun line =>
    match (line.splitOn " Built ").drop 1 with
    | rest :: _ => (rest.splitOn " ").head?.filter modules.contains
    | [] => none

private def readSources (root : FilePath) : IO (Array Source) := do
  let paths := (← Files.list root Files.skipped).filter fun p =>
    p.extension == some "lean" && p.toString != "lakefile.lean"
  paths.mapM fun path => do
    match parse (← IO.FS.readFile (root / path)) with
    | .ok parsed => return { path, module := Files.moduleOf path, parsed }
    | .error e => throw <| .userError s!"{Files.display path}: {e}"

/-- Every section and the sections it extends, from every file. -/
private def sectionGraph (sources : Array Source) : List (String × List String) :=
  sources.foldl (init := []) fun graph src =>
    src.parsed.sections.foldl (init := graph) fun graph d =>
      match graph.lookup d.name with
      | some ps => (d.name, ps ++ d.parents.filter (!ps.contains ·)) :: graph.filter (·.1 != d.name)
      | none => graph ++ [(d.name, d.parents)]

/-- The sections a run tests: `s` and, transitively, every section it extends. -/
private partial def sectionsUnder (graph : List (String × List String)) (s : String) :
    Except String (List String) :=
  let rec go (todo seen : List String) : Except String (List String) :=
    match todo with
    | [] => .ok seen
    | t :: rest =>
      if seen.contains t then go rest seen
      else match graph.lookup t with
        | some ps => go (ps ++ rest) (seen ++ [t])
        | none => .error s!"no section called `{t}` (sections: {", ".intercalate (graph.map (·.1))})"
  go [s] []

private def inSections (sections : Option (List String)) (s : Option String) : Bool :=
  match sections, s with
  | none, _ => true
  | some ss, some s => ss.contains s
  | some _, none => false

/-- The header of a mutant: `mutant 0 (./Exp.lean: line 20): Plus-copy-paste-error`. -/
private def Mutant.describe (m : Mutant) (sources : Array Source) : String :=
  let name := match m.ref.tag with
    | some t => s!": {t}"
    | none => ""
  s!"mutant {m.id} ({Files.display sources[m.source]!.path}: line {m.ref.line}){name}"

/-- Counts what the runner reports. -/
private def tally (output : String) : Nat × Nat × Nat × Nat :=
  (lines output).foldl (init := (0, 0, 0, 0)) fun (checks, passed, failed, inconclusive) line =>
    if line.startsWith "Checking " then (checks + 1, passed, failed, inconclusive)
    else if line.startsWith "+++ Passed" then (checks, passed + 1, failed, inconclusive)
    else if line.startsWith "*** Failed" then (checks, passed, failed + 1, inconclusive)
    else if line.startsWith "*** Gave up" || line.startsWith "*** Error" then
      (checks, passed, failed, inconclusive + 1)
    else (checks, passed, failed, inconclusive)

/-- Writes one version of the project into the copy, builds it and runs the tests. -/
private def testVersion (opts : Options) (copy : FilePath) (sources : Array Source)
    (texts : Array String) : IO Outcome := do
  for (src, text) in sources.zip texts do
    if ← Files.writeIfChanged (copy / src.path) text.toUTF8 then
      if opts.verbose then IO.println s!"Writing {Files.display src.path}"
  IO.println "lake build"
  let build ← lake copy #["build"]
  let buildOutput := build.stdout ++ build.stderr
  if opts.verbose || build.exitCode != 0 then (lines buildOutput).forM IO.println
  else (builtModules buildOutput (sources.map (·.module))).forM (IO.println s!"Built {·}")
  if build.exitCode != 0 then return .buildFailed
  IO.println s!"lake env lean --run {Runner.fileName}"
  let run ← lake copy #["env", "lean", "--run", Runner.fileName]
  (lines run.stdout).forM IO.println
  let (checks, passed, failed, inconclusive) := tally run.stdout
  let missing := checks - (passed + failed + inconclusive)
  if run.exitCode != 0 then
    (lines run.stderr).forM IO.println
    highlight opts .failure s!"Exited with status {run.exitCode}"
    return .ran passed failed (inconclusive + missing + 1)
  return .ran passed failed (inconclusive + missing)

/-- The message for a result the run did not expect, if it is one. -/
private def unexpected (isBase : Bool) : Outcome → Option String
  | .buildFailed => some (if isBase then "Build failed" else "Build failed for this mutant")
  | .ran _ failed inconclusive =>
    if inconclusive > 0 then some "Inconclusive test"
    else if isBase && failed > 0 then some "Test failed in base"
    else if !isBase && failed == 0 then some "No tests failed for this mutant"
    else none

/-- Makes the copy of the project: `../_qc_<DIRNAME>.tmp`, with the project's
dependencies, the files of the project and the runner. -/
private def prepareCopy (opts : Options) (root : FilePath) (entries : Array Runner.Entry) :
    IO FilePath := do
  let some parent := root.parent
    | throw <| .userError "qctool: the project's directory has no parent directory"
  let copy := parent / s!"_qc_{root.fileName.getD "project"}.tmp"
  IO.FS.createDirAll copy
  let packages := root / ".lake" / "packages"
  if (← packages.isDir) && !(← (copy / ".lake" / "packages").isDir) then
    Files.copyTree packages (copy / ".lake" / "packages")
  let files ← Files.list root Files.skipped
  for rel in files do
    discard <| Files.writeIfChanged (copy / rel) (← IO.FS.readBinFile (root / rel))
  for rel in ← Files.list copy Files.skipped do
    if rel.toString != Runner.fileName && !files.contains rel then IO.FS.removeFile (copy / rel)
  discard <| Files.writeIfChanged (copy / Runner.fileName) (Runner.source opts entries).toUTF8
  if opts.verbose then IO.println s!"Testing in {copy}"
  return copy

/-- Runs qctool in the project at `root`; the result is the exit code. -/
def run (opts : Options) (root : FilePath) : IO UInt32 := do
  unless (← (root / "lakefile.toml").pathExists) || (← (root / "lakefile.lean").pathExists) do
    throw <| .userError "qctool: no lakefile.toml or lakefile.lean here; run qctool in a Lake project"
  let sources ← readSources root
  let graph := sectionGraph sources
  let sections ← match opts.section?.map (sectionsUnder graph) with
    | none => pure none
    | some (.ok ss) => pure (some ss)
    | some (.error e) => throw <| .userError s!"qctool: {e}"
  let entries := sources.foldl (init := #[]) fun acc src =>
    acc ++ (src.parsed.tests.filter (inSections sections ·.section?)).map fun t =>
      { module := src.module, scope := t.scope, property := t.property
        origin := s!"{Files.display src.path}, line {t.line}" }
  let mutants := (sources.zipIdx.foldl (init := #[]) fun acc (src, i) =>
    acc ++ src.parsed.mutants.map ((i, ·))).zipIdx.map fun ((i, ref), id) => { id, source := i, ref }
  let chosen := mutants.filter fun m =>
    inSections sections m.ref.section? &&
    opts.mutant?.all (· == m.id) &&
    opts.tag?.all fun t => m.ref.tag.any (·.startsWith t)
  if opts.verbose then
    IO.println s!"Sections under test: {sections.getD (graph.map (·.1))}"
  let copy ← prepareCopy opts root entries
  let base := sources.map (·.parsed.base)
  let stop (message : String) : IO UInt32 := do
    highlight opts .failure s!"Unexpected result: {message}"
    highlight opts .failure "At least one of the tests above produced an unexpected result."
    return 1
  let testBase := !opts.noBase && opts.mutant?.isNone && opts.tag?.isNone
  let baseProblem ← if testBase then do
      highlight opts .header "Testing base..."
      let outcome ← testVersion opts copy sources base
      pure (unexpected true outcome)
    else pure none
  if let some (problem) := baseProblem then
    if opts.failFast || problem == "Build failed" then return ← stop problem
    highlight opts .failure s!"Unexpected result: {problem}"
  let rec loop (todo : List Mutant) (killed : Nat) (others : Array String) :
      IO (Option UInt32 × Nat × Array String) := do
    match todo with
    | [] => return (none, killed, others)
    | m :: rest =>
      IO.println ""
      highlight opts .header s!"Testing {m.describe sources}"
      let texts := base.set! m.source (sources[m.source]!.parsed.mutate m.ref)
      let outcome ← testVersion opts copy sources texts
      match unexpected false outcome with
      | none => loop rest (killed + 1) others
      | some problem =>
        if opts.failFast then return (some (← stop problem), killed, others)
        highlight opts .failure s!"Unexpected result: {problem}"
        loop rest killed (others.push (m.describe sources))
  let (stopped, killed, others) ← loop chosen.toList 0 #[]
  if let some code := stopped then return code
  if !chosen.isEmpty then
    IO.println ""
    IO.println s!"Mutants killed: {killed} of {chosen.size}"
    others.forM (IO.println s!"Not killed: {·}")
  if baseProblem.isSome || !others.isEmpty then
    highlight opts .failure "At least one of the tests above produced an unexpected result."
    return 1
  highlight opts .success "All tests produced the expected results"
  return 0

/-- qctool's `main`, for the directory it runs in. -/
def main (args : List String) : IO UInt32 := do
  match Options.parse args {} with
  | .error e =>
    IO.eprintln s!"qctool: {e}"
    return 2
  | .ok opts =>
    if opts.help then
      IO.println usage
      return 0
    try run opts (← IO.currentDir)
    catch e =>
      IO.eprintln (toString e)
      return 1

end QCTool

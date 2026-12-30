/-
Copyright (c) 2026 ChanHaeng Lee. Released under the MIT License (see LICENSE).

qctool's tests (`lake test`, in this directory): the annotation parser and the
command line, then qctool itself on a copy of `tests/fixture`, a project with
one mutant its tests kill and one they cannot kill (an equivalent mutant).

The fixture needs Plausible. The tests copy a checkout of it into the copy of
the fixture, from `$QCTOOL_PLAUSIBLE` or from `../.lake/packages/plausible`
(the checking harness of the Korean edition) if there is one; otherwise Lake
downloads it.
-/

import QCTool

open System QCTool

/-- A check: `none` if it holds, else what went wrong. -/
abbrev Failure := Option String

private def check (name : String) (ok : Bool) (detail : String := "") : Failure :=
  if ok then none else some (if detail.isEmpty then name else s!"{name}\n{detail}")

private def parsed (text : String) : Parsed :=
  match parse text with
  | .ok p => p
  | .error _ => {}

private def failsToParse (text : String) : Bool :=
  match parse text with
  | .ok _ => false
  | .error _ => true

/-! ### The parser -/

private def single : String :=
  "def double (n : Nat) : Nat :=\n/-? -/\n  n + n\n/-?? times-three -/\n/-? n + n + n -/\n\ndef x := 1\n"

private def multi : String :=
  "def f : Nat → Nat\n  | 0 => 1\n/-? -/\n  | n + 1 => n\n/-?? off -/\n/-?\n  | n + 1 => n + 2\n-/\n"

private def nested : String :=
  "namespace A.B\n/-? test p -/\nend A.B\n/-? section s extends t u -/\n/-? test q -/\n"

private def hidden : String :=
  "def s := \"/-? test p -/\"\n-- /-? test q -/\n/- /-? test r -/ -/\ndef c := '\"'\n/-? test real -/\n"

private def parserChecks : List Failure :=
  let p := parsed single
  let m := parsed multi
  let sc := parsed nested
  [ check "the base is the file itself" (p.base == single && m.base == multi),
    check "one mutant, named" (p.mutants.size == 1 && p.mutants[0]!.tag == some "times-three"),
    check "a one-line mutation keeps the original's indentation and the line numbers"
      (p.mutate p.mutants[0]! ==
        "def double (n : Nat) : Nat :=\n  n + n + n\n\n\n\n\ndef x := 1\n")
      (p.mutate p.mutants[0]!),
    check "a mutation over lines replaces the original lines"
      (m.mutate m.mutants[0]! == "def f : Nat → Nat\n  | 0 => 1\n  | n + 1 => n + 2\n\n\n\n\n\n")
      (m.mutate m.mutants[0]!),
    check "the line of a mutant is the line of its mutation" (m.mutants[0]!.line == 6),
    check "tests know their namespaces"
      ((sc.tests.map (·.scope)).toList == [["A", "B"], []]),
    check "sections and what they extend"
      (sc.sections.size == 1 && sc.sections[0]!.parents == ["t", "u"] &&
        sc.tests[1]!.section? == some "s" && sc.tests[0]!.section? == none),
    check "strings and comments hide annotations"
      (((parsed hidden).tests.map (·.property)).toList == ["real"]),
    check "a mutation needs `/-? -/` before the original code" (failsToParse "x\n/-? y -/\n"),
    check "`/-? -/` needs a mutation" (failsToParse "/-? -/\nx\n"),
    check "a mutant name needs a mutation" (failsToParse "/-? -/\nx\n/-?? n -/\ny\n"),
    check "a section needs a name" (failsToParse "/-? section -/\n"),
    check "a test names one property" (failsToParse "/-? test a b -/\n") ]

/-! ### The command line -/

private def optionChecks : List Failure :=
  let parsed? (args : List String) := Options.parse args {}
  [ check "flags"
      (match parsed? ["-s", "x", "-color", "-seed", "3", "-N", "5", "-m", "1", "-nobase"] with
        | .ok o => o.section? == some "x" && o.color && o.seed? == some 3 && o.numTests == 5 &&
          o.mutant? == some 1 && o.noBase
        | .error _ => false),
    check "defaults" (match parsed? [] with
      | .ok o => o.numTests == 100 && o.maxSize == 7 && o.seed?.isNone && !o.color
      | .error _ => false),
    check "a flag without its argument" (match parsed? ["-s"] with
      | .ok _ => false
      | .error _ => true),
    check "an unknown flag" (match parsed? ["-frobnicate"] with
      | .ok _ => false
      | .error _ => true) ]

/-! ### qctool on the fixture -/

/-- Runs qctool in `dir` and returns its exit code and what it printed. -/
private def runIn (dir : FilePath) (args : List String) : IO (UInt32 × String) := do
  let buffer ← IO.mkRef ({} : IO.FS.Stream.Buffer)
  let code ← IO.withStdout (IO.FS.Stream.ofBuffer buffer) do
    match Options.parse args {} with
    | .ok opts => try run opts dir catch e => do IO.println s!"error: {e}"; pure 99
    | .error e => do IO.println s!"error: {e}"; pure 98
  return (code, String.fromUTF8! (← buffer.get).data)

private def has (out : String) (s : String) : Bool := (out.splitOn s).length > 1

private def replaceIn (path : FilePath) (old new : String) : IO Unit := do
  IO.FS.writeFile path ((← IO.FS.readFile path).replace old new)

/-- The copy of the fixture the tests run in, with Plausible in it. -/
private def prepare (root : FilePath) : IO FilePath := do
  let work := root / ".lake" / "qctool-test"
  if ← work.pathExists then IO.FS.removeDirAll work
  let dir := work / "fixture"
  Files.copyTree (root / "tests" / "fixture") dir
  let plausible ← match ← IO.getEnv "QCTOOL_PLAUSIBLE" with
    | some p => pure (some (FilePath.mk p))
    | none =>
      let p := root / ".." / ".lake" / "packages" / "plausible"
      pure (if ← p.isDir then some p else none)
  if let some p := plausible then
    unless ← (dir / ".lake" / "packages" / "plausible").isDir do
      Files.copyTree p (dir / ".lake" / "packages" / "plausible")
  return dir

private def fixtureChecks (root : FilePath) : IO (List Failure) := do
  let dir ← prepare root
  let (code, all) ← runIn dir ["-seed", "42"]
  let (codeArith, arith) ← runIn dir ["-s", "arith", "-seed", "42"]
  let (codeArith', arith') ← runIn dir ["-s", "arith", "-seed", "42"]
  let (codeOne, one) ← runIn dir ["-m", "1"]
  let (codeTag, tag) ← runIn dir ["-tag", "times"]
  let (codeNoSection, noSection) ← runIn dir ["-s", "nosuch"]
  let results (out : String) := (out.splitOn "\n").filter fun l =>
    l.startsWith "e :=" || l.startsWith "n :=" || l.startsWith "***" || l.startsWith "+++"
  let file := dir / "Fixture.lean"
  replaceIn file "/-? n + n + n -/" "/-? n + \"x\" -/"
  let (codeBroken, broken) ← runIn dir ["-s", "arith"]
  replaceIn file "  n + n\n" "  n + n + 1\n"
  let (codeBase, base) ← runIn dir ["-s", "arith", "-seed", "42"]
  return [
    check "all sections: the equivalent mutant survives" (code == 1 &&
      has all "Testing base..." && has all "Checking Fixture.doubleEven..." &&
      has all "Checking Fixture.largerComm..." && has all "Checking Fixture.largerLe..." &&
      !has all "Test failed in base" && !has all "Inconclusive" &&
      has all "Testing mutant 0 (./Fixture.lean: line 11): times-three" &&
      has all "Testing mutant 1 (./Fixture.lean: line 24): equivalent" &&
      has all "Unexpected result: No tests failed for this mutant" &&
      has all "Mutants killed: 1 of 2" &&
      has all "Not killed: mutant 1 (./Fixture.lean: line 24): equivalent" &&
      has all "At least one of the tests above produced an unexpected result.") all,
    check "-s: one section, its mutant killed" (codeArith == 0 &&
      !has arith "largerComm" && has arith "Mutants killed: 1 of 1" &&
      has arith "All tests produced the expected results") arith,
    check "-seed: the same results again" (codeArith' == 0 && results arith == results arith')
      (arith ++ arith'),
    check "a second run builds nothing again" (!has arith' "Built "),
    check "-m: one mutant and no base"
      (codeOne == 1 && !has one "Testing base" && has one "Testing mutant 1"),
    check "-tag: the mutants of a name"
      (codeTag == 0 && has tag "Testing mutant 0" && !has tag "Testing mutant 1") tag,
    check "-s with an unknown section" (codeNoSection == 99 &&
      has noSection "no section called `nosuch` (sections: arith, order)") noSection,
    check "a mutant that does not compile is reported" (codeBroken == 1 &&
      has broken "Unexpected result: Build failed for this mutant") broken,
    check "a failing base is reported" (codeBase == 1 &&
      has base "Unexpected result: Test failed in base") base ]

def main : IO UInt32 := do
  let root ← IO.currentDir
  unless ← (root / "QCToolTest.lean").pathExists do
    IO.eprintln "run the tests in qctool's directory: lake test"
    return 2
  let failures := (parserChecks ++ optionChecks ++ (← fixtureChecks root)).filterMap id
  failures.forM fun f => IO.eprintln s!"FAILED: {f}\n"
  if failures.isEmpty then
    IO.println "qctool: all tests passed"
    return 0
  return 1

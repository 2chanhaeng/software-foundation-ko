/-
Copyright (c) 2026 ChanHaeng Lee. Released under the MIT License (see LICENSE).

qctool's command line. The flags follow QuickChick's `quickChick` tool where
it has the same option (`-s`, `-color`, `-m`, `-tag`, `-N`, `-nobase`,
`-failfast`, `-v`); `-seed` and `-size` are Plausible's `randomSeed` and
`maxSize`.
-/

namespace QCTool

/-- What the command line asks for. -/
structure Options where
  /-- Test only this section and the sections it extends. -/
  section? : Option String := none
  color : Bool := false
  verbose : Bool := false
  failFast : Bool := false
  noBase : Bool := false
  /-- Test only the mutant of this number. -/
  mutant? : Option Nat := none
  /-- Test only the mutants whose name starts with this. -/
  tag? : Option String := none
  /-- Plausible's `numInst`: how many tests each property gets (Plausible's default). -/
  numTests : Nat := 100
  /-- Plausible's `maxSize`; QuickChick's default, small enough for derived generators
  of recursive types (Plausible's 100 makes them build huge values). -/
  maxSize : Nat := 7
  /-- Plausible's `randomSeed`; `none` is a new seed every run. -/
  seed? : Option Nat := none
  help : Bool := false
  deriving Repr, Inhabited

/-- The help text. -/
def usage : String :=
  "usage: qctool [options]

Batch and mutation testing for a Lean project that tests with Plausible.
Run it in the project's directory, where its lakefile is.

  -s SECTION   test only SECTION and the sections it extends
  -color       use colours on an ANSI terminal
  -seed N      fix the random seed (default: a new seed on every run)
  -N N         run N tests of each property (default: 100)
  -size N      generate values up to size N (default: 7)
  -m N         test only mutant number N (and not the base)
  -tag NAME    test only the mutants whose name starts with NAME
  -nobase      do not test the base (the code without mutations)
  -failfast    stop at the first unexpected result
  -v           verbose: show what Lake and the tests print
  -h           show this help"

private def number (flag value : String) : Except String Nat :=
  match value.toNat? with
  | some n => .ok n
  | none => .error s!"{flag} needs a number, not `{value}`"

/-- Reads the command line. -/
def Options.parse : List String → Options → Except String Options
  | [], o => .ok o
  | "-s" :: s :: rest, o => Options.parse rest { o with section? := some s }
  | "-color" :: rest, o => Options.parse rest { o with color := true }
  | "-v" :: rest, o => Options.parse rest { o with verbose := true }
  | "-failfast" :: rest, o => Options.parse rest { o with failFast := true }
  | "-nobase" :: rest, o => Options.parse rest { o with noBase := true }
  | "-tag" :: t :: rest, o => Options.parse rest { o with tag? := some t }
  | "-m" :: n :: rest, o => do Options.parse rest { o with mutant? := some (← number "-m" n) }
  | "-N" :: n :: rest, o => do Options.parse rest { o with numTests := ← number "-N" n }
  | "-size" :: n :: rest, o => do Options.parse rest { o with maxSize := ← number "-size" n }
  | "-seed" :: n :: rest, o => do Options.parse rest { o with seed? := some (← number "-seed" n) }
  | arg :: rest, o =>
    if ["-h", "-help", "--help"].contains arg then Options.parse rest { o with help := true }
    else if rest.isEmpty && ["-s", "-tag", "-m", "-N", "-size", "-seed"].contains arg then
      .error s!"{arg} needs an argument"
    else .error s!"unknown option `{arg}` (qctool -h lists the options)"

end QCTool

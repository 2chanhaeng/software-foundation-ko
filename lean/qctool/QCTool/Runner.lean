/-
Copyright (c) 2026 ChanHaeng Lee. Released under the MIT License (see LICENSE).

The test runner: a Lean file qctool writes into the copy of the project and
runs with `lake env lean --run`. It imports the modules with tests and
Plausible, and checks every test of the sections under test. Its output is
what qctool reads: `+++ Passed …`, `*** Failed …`, `*** Gave up! …` or
`*** Error: …` for each test.
-/

import QCTool.Options

namespace QCTool.Runner

/-- The file name of the runner, in the root of the copy. -/
def fileName : String := "QCTop.lean"

/-- A test as the runner needs it. -/
structure Entry where
  /-- The module whose file has the annotation. -/
  module : String
  /-- The namespaces around the annotation, outermost first. -/
  scope : List String
  property : String
  /-- Where the annotation is: `./Exp.lean, line 42`. -/
  origin : String
  deriving Repr, Inhabited

/-- The part of the runner that does not depend on the tests. -/
def prelude : String := r#"
namespace QCTool.Top

open Lean Elab Term Meta Plausible

/-- What testing a property found. -/
inductive Outcome where
  | passed (tests discards : Nat)
  | failed (tests shrinks discards : Nat) (counterexample : List String)
  | gaveUp (tests discards : Nat)

/-- `Plausible.retry`, which also counts the cases it discards. -/
def retry {p : Prop} (cmd : Gen (TestResult p)) : Nat → Nat → Gen (TestResult p × Nat)
  | 0, d => return (.gaveUp 1, d)
  | n + 1, d => do
    match ← cmd with
    | .gaveUp _ => retry cmd n (d + 1)
    | r => return (r, d)

/-- `Plausible.Testable.runSuite`, which also counts the tests it runs. -/
def runSuite (p : Prop) [Testable p] (cfg : Configuration) : Gen Outcome :=
  go cfg.numInst 0 0
where
  go : Nat → Nat → Nat → Gen Outcome
    | 0, tests, discards =>
      return if tests = 0 then .gaveUp tests discards else .passed tests discards
    | n + 1, tests, discards => do
      let size (_ : Nat) := (cfg.numInst - n - 1) * cfg.maxSize / cfg.numInst
      let (r, d) ← retry ((Testable.runProp p cfg true).resize size) cfg.numRetries 0
      match r with
      | .success (.inl ()) => go n (tests + 1) (discards + d)
      | .success (.inr _) => return .passed (tests + 1) (discards + d)
      | .gaveUp _ => go n tests (discards + d)
      | .failure _ xs shrinks => return .failed (tests + 1) shrinks (discards + d) xs

/-- The lines that report an outcome. -/
def report : Outcome → List String
  | .passed tests discards => [s!"+++ Passed {tests} tests ({discards} discards)"]
  | .failed tests shrinks discards xs =>
    xs ++ [s!"*** Failed after {tests} tests and {shrinks} shrinks. ({discards} discards)"]
  | .gaveUp tests discards => [s!"*** Gave up! Passed only {tests} tests ({discards} discards)"]

open Decorations in
/-- Tests `p`, the proposition of the property `name`, and prints what it finds. -/
def check (name : String) (p : Prop) (cfg : Configuration)
    (p' : DecorationsOf p := by mk_decorations) [Testable p'] : IO Unit := do
  IO.println s!"Checking {name}..."
  try
    let outcome ← match cfg.randomSeed with
      | none => Gen.run (runSuite p' cfg) 0
      | some seed => runRandWith seed (runSuite p' cfg)
    (report outcome).forM IO.println
  catch e => IO.println s!"*** Error: {e}"

/-- The proposition a property stands for: `∀ x₁ … xₙ, p x₁ … xₙ` for a property
`p` of `n` arguments (`n` may be 0), with `= true` if it gives a `Bool`; if it
gives a `Prop`, `p x₁ … xₙ` is unfolded once, so that instances see its statement. -/
def propositionOf (e : Expr) : MetaM Expr := do
  forallTelescope (← inferType e) fun xs body => do
    let app := mkAppN e xs
    let prop ← if body.isConstOf ``Bool then mkEq app (toExpr true)
      else if body.isProp then pure ((← unfoldDefinition? app).getD app)
      else pure app
    mkForallFVars xs prop
"#

/-- The part of the runner after the configuration. -/
def elaborator : String := r#"
/-- `qctool_test% p` tests the property named `p`. -/
elab "qctool_test% " p:ident : term => do
  let e ← instantiateMVars (← elabTerm p none)
  let some name := e.getAppFn.constName?
    | throwErrorAt p "qctool: `{p}` does not name a property"
  let prop ← propositionOf e
  let check ← `(QCTool.Top.check $(quote name.toString) $(← exprToSyntax prop) QCTool.Top.config)
  elabTerm check none

end QCTool.Top
"#

private def configLine (opts : Options) : String :=
  let seed := match opts.seed? with
    | some s => s!"some {s}"
    | none => "none"
  s!"\n/-- The configuration of every test, from qctool's options. -/\n\
    def config : Configuration :=\n  \
    \{ numInst := {opts.numTests}, maxSize := {opts.maxSize}, randomSeed := {seed} }\n"

private def testDecl (i : Nat) (e : Entry) : String :=
  let decl := s!"/-- {e.origin} -/\ndef _root_.QCTool.Top.test{i} : IO Unit := \
    qctool_test% {e.property}\n"
  match e.scope with
  | [] => decl
  | scope =>
    let ns := ".".intercalate scope
    s!"namespace {ns}\n{decl}end {ns}\n"

/-- The source of the runner for these tests. -/
def source (opts : Options) (entries : Array Entry) : String :=
  let modules := entries.foldl (fun ms e => if ms.contains e.module then ms else ms.push e.module) #[]
  let imports := String.join ("Plausible" :: modules.toList |>.map (s!"import {·}\n"))
  let tests := String.join (entries.toList.zipIdx.map fun (e, i) => "\n" ++ testDecl i e)
  let calls := String.join ((List.range entries.size).map (s!"  QCTool.Top.test{·}\n"))
  "-- Written by qctool on every run: the tests of the sections under test.\n" ++
    imports ++ prelude ++ configLine opts ++ elaborator ++ tests ++
    s!"\ndef main : IO UInt32 := do\n{calls}  return 0\n"

end QCTool.Runner

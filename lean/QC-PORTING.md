# Porting QuickChick (QC, vol. 4) to Lean with Plausible

Companion to `PORTING.md`. The QC volume teaches QuickChick, a Rocq plugin;
the Lean edition teaches [Plausible](https://github.com/leanprover-community/plausible),
Lean's property-based testing library, with the same chapters, examples and
exercises wherever the idea carries over, and Korean `[[prose]]` passages
where the two tools differ.

## 1. Files and status

| Chapter | Staging | Notes |
|---|---|---|
| Preface | `staging/QC/Preface.toml` | prose only (`integrate.py QC.Preface --prose-only`) |
| Introduction | `Introduction.{lean,toml}` | |
| Typeclasses | `Typeclasses.{lean,toml}` | imports `Batteries.Tactic.Instances` (`#instances`) |
| QC | `QC.{lean,toml}` | the core chapter; TImp imports it |
| TImp | `TImp.{lean,toml}` | imports `QC.QC` |
| QuickChickInterface | `QuickChickInterface.{lean,toml}` | rewritten as a reference for Plausible |
| QuickChickTool | `QuickChickTool.{lean,toml}` | presents `qctool` (`lean/qctool/`), the command-line tool this edition wrote in place of QuickChick's `quickChick`; its example is `lean/qctool/examples/stack-compiler` |
| Postscript, Bib | `Postscript.toml`, `Bib.toml` | prose only |

Integration needs a Lean volume `typst/lean/qc/` (`volume.typ`, `main.typ`,
`modules.toml`, a license chapter), made as VFA's was; labels are `qc-…`.
Integrate in the Coq order, with Bib first (Typeclasses cites
`<qc-Bib-Wadler-and_Blott_1989>`): Bib, Preface, Introduction, Typeclasses,
QC, TImp, QuickChickInterface, Postscript; QuickChickTool came last
(2026-12-23, `integrate.py QC.QuickChickTool --before
quickchickinterface.typ`), after which the Preface, the Introduction's
overview, TImp's mutation-testing paragraph, QuickChickInterface's last
section (a token makes its heading `qctool`'s) and the license chapter
were rewritten to say so. Links from a chapter to a later
one are written `#pending-link(…)` in `lean` texts, or mapped to `""` in
`[links]` (Introduction → TImp, Postscript); run `audit.py links --fix`
after the last one.

## 2. Dependency

`lakefile.toml` requires `plausible` at `rev = "v4.37.0"` (Plausible tags
follow Lean releases) and declares `[[lean_lib]] QC` like the other
volumes. The manifest pins commit `a8bf4891…`; it was added with
`lake update plausible`, which left batteries at its pinned commit.
Chapters say `--@ import Plausible`; no Mathlib, no aesop.

## 3. QuickChick → Plausible

| QuickChick | Plausible / Lean | Notes |
|---|---|---|
| `G A` | `Gen α` | `RandT (ReaderT (ULift Nat) (Except GenError))`: size reader, RNG state, failure |
| `returnGen`, `bindGen`, ExtLib `Monad G` | `pure`, `bind`, core `Monad Gen` | `do` notation |
| `choose (lo, hi)` | `Gen.choose α lo hi (h : lo ≤ hi)` | returns a subtype; QC defines `choose lo hi (h := by omega) : Gen Nat` |
| `ChoosableFromInterval` | `BoundedRandom Id α` | instances for `Nat`, `Int`, `Fin (n+1)` |
| `listOf` | `Gen.listOf` (`Gen.arrayOf`) | length chosen in `0..size` |
| `vectorOf` | — | QC defines it |
| `elems_ d l` / `elems [..]` | `Gen.elements xs (h : 0 < xs.length)` | proof, not default; QC defines `elems xs (h := by decide)` |
| `oneOf_ d gs` / `oneOf [..]` | `Gen.oneOfWithDefault d gs`; `Gen.oneOf #[..]` | `oneOf`'s `by decide` fails if the array mentions variables |
| `freq_ d gs` / `freq [..]` | `Gen.frequency d gs` | |
| `backtrack` | `Gen.backtrack` | failure is a `Gen` error, not `None` |
| `sized`, `resize n` | `Gen.sized`, `Gen.resize f` (takes a function), `Gen.getSize` | |
| `bindGenOpt`, `suchThatMaybe` | — | `throw (.genError _)`; a failing generator discards the case |
| `Sample g` | `#sample g` / `#sample T` | 10 samples, sizes 0–9, random; `Gen.printSamples g` for values `#sample` rejects (e.g. an `abbrev` of `Gen _`) |
| `QuickChick p` | `#test p`; `Testable.check p cfg`; tactic `plausible (config := …)` | `#test` takes no configuration |
| `Args`, `Extract Constant` | `Configuration` `{numInst 100, maxSize 100, numRetries 10, randomSeed, trace…}` | QuickChick: 10000 tests, size 7; `numRetries` is per case (vs. `maxDiscard` overall); no shrink cap |
| `Show` | core `Repr` | derived `Repr` prints full names (`QC.QC.Tree.node`) |
| `Gen` class | `Arbitrary` | |
| `GenSized` | `ArbitraryFueled` (→ `Arbitrary` via `Gen.sized`) | `deriving Arbitrary` makes one |
| `Shrink` | `Shrinkable` | default `shrink` is `[]` |
| `Arbitrary` (bundle) | `SampleableExt` (proxy, `Repr`, `Shrinkable`, `Arbitrary`, `interp`) | default `SampleableExt.selfContained` |
| `Checker`, `Checkable A` | `TestResult p`, `Testable p` | indexed by the proposition |
| `forAll`, `forAllShrink` | — | generator and shrinker come from `SampleableExt α`; override with a `local instance` |
| `==>`, `implication` | `→` with a decidable premise (`decGuardTestable`) | discarded cases are not counted in the output |
| `GenSuchThat` | `SampleableExt {x // p x}` (`subtypeVarTestable`) | used for `∀ x, p x → β x`; nothing derives it |
| `conjoin`/`disjoin` | instances for `∧`, `∨`, `↔` | |
| `Dec`, `P ?`, `dec_eq` | `Decidable`, `decide` (automatic coercion), `deriving DecidableEq` | |
| `Derive`/`QCDerive Arbitrary, Show` | `deriving Arbitrary, Shrinkable` (Plausible), `deriving Repr` (core) | traces: `trace.plausible.deriving.arbitrary`/`.shrinkable` |
| `collect`, `whenFail`, `expectFailure`, `tag` | — | QC defines a `collect n g` statistics helper |
| `semGen`, `forAllProof`, derived generator proofs, `Derive ArbitrarySizedSuchThat` | — | |
| `quickChick` tool (mutants, sections, flags) | `qctool` (`lean/qctool/`, this edition's) | annotations `/-? … -/` for `(*! … *)`; `lake build` + `lean --run` for make/extraction; flags `-s -color -v -failfast -nobase -m -tag -N`, plus `-seed -size`; no `-top -cmd -ocamlbuild -include -exclude -analysis` (`lean/qctool/README.md`) |

## 4. Reproducibility convention

Lean's global RNG (`IO.stdGenRef`) is seeded randomly at startup (two runs
of `#sample Nat` differ; Plausible's doc comment saying otherwise is
stale). So:

- A passing test whose message does not depend on the seed is `#test p`
  with its output pinned (`Unable to find a counter-example`).
- A failing test whose report is shown is `#eval Testable.check (∀ …) {
  randomSeed := some 42 }` (plus `maxSize := 7` where a fuel-sized
  recursive generator is involved) as an `error` block with a pinned
  `severity=error` output. The seed is 42 unless the prose needs a
  particular counterexample; then pick another and record it as a
  `[[deviation]]` (TImp's soundness tests use 17, so that the derived
  shrinker visibly produces an ill-typed term; the entry is in
  `lean/deviations/qc/timp.toml`, PORTING.md §5.10). The proposition is
  written out: `#test RemoveP` finds no `Testable` instance ("failed to
  synthesize"), since the decorations do not unfold a `def` or `abbrev`.
  Introduction keeps one bare `#test` (`error expect="Found a
  counter-example!"`) with an illustrative `[[fence]]`.
- `#sample` output is pinned only when the generator is constant; otherwise
  the `[[fence]]` shows a run after `IO.setRandSeed 42` (made in scratch with
  `IO.setRandSeed 42; Gen.printSamples g`) and the note says other runs
  differ.
- Statistics go through QC's `collect n g (size := 10) (seed := 42)`,
  which runs the generator with `runRandWith`, so its output is pinned.
- Discard counts, which Plausible does not print, were counted in scratch
  with `traceDiscarded := true` (stderr, via `dbgTrace`) and are quoted in
  the prose with their seed.
- A test that only gives up emits a warning ("Gave up after …"), which
  `check` rejects without `allow-warning`; none of the chapters needs one.
  Plausible gives up only if no case passed its guards.

## 5. Naming

Namespace `QC.<Chapter>`, opened in the first block with `open Plausible`;
the last block closes it in place of the timestamp. Types and Props
PascalCase (`Color`, `Path`, `RemoveP`, `EveryColorIsRed`), constructors
lowercase (`.red`, `.leaf`), functions camelCase (`ternMirror`,
`traverseNode`). Exercise boxes keep the Coq names (their blanks declare
nothing).

## 6. Pitfalls

- Derived (or fuel-sized) recursive generators at the default `maxSize`
  100 build enormous trees and do not finish: give `maxSize := 7`; never
  `#sample` them.
- List, Array, Option and Prod have their own `SampleableExt` instances, so
  a local `Arbitrary (List Nat)` is ignored by tests (checked: the discard
  count did not change); define a local `SampleableExt (List Nat)` from
  `selfContained` instead. For your own types a local `Arbitrary` works.
- Bool properties report `issue: false does not hold`; propositions
  without a `PrintableProp` instance (membership) print as `⋯`.
- The `plausible` tactic closes the goal with `sorry` (a warning) when it
  finds no counterexample; only a failing use belongs in a chapter.
- Shrinking (`minimizeAux`) is a `partial def`: a shrinker that does not
  decrease can loop.
- `instance` bodies cannot use themselves; recursive `Repr`/`Shrinkable`
  instances use `let rec` or a top-level auxiliary function.
- QuickChick's partial generators (`G (option A)`, `ret None`,
  `bindGenOpt`, `backtrack` over options) become generators that `throw`,
  with `Gen.backtrack` catching the failures (TImp).
- Nested `forAll`s with dependent generators (TImp's soundness test) become
  a structure of the generated values with its own `Arbitrary`,
  `Shrinkable` and `Repr` instances, so the test is a single `∀`.
- The size schedule is `(numInst - n - 1) * maxSize / numInst`: it starts
  at 0, grows once, and never reaches `maxSize` (at most 2 with
  `maxSize := 3`).
- In the gen'd module an `error` block has no `-- block` marker line, so a
  tool mapping messages to blocks by those markers attributes them to the
  block before. To see what Lean says in each error block, run
  `python3 lean/tools/sfl.py check --messages <Module>`.

# SLF (Separation Logic Foundations) — porting conventions

Companion to `lean/PORTING.md` (the contract; read it first). This file
records what the SLF volume settled in waves 0–1 so that wave-2 porters can
work in parallel without re-deciding anything. Lean v4.37.1, core +
batteries only (no Mathlib, no `Std.Do`/`mvcgen`, no iris-lean).

## 1. Status

| Module | Coq blocks | State |
|---|---|---|
| `SLF.TLC` (support) | — | shim: `math`, `downto`/`upto`, `induction_wf`, `LtacMark`/`genUntilMark`, `Boxer`, label attribute `triple` |
| `SLF.LibSepSimpl` | 66 | **integrated** (`typst/lean/slf/libsepsimpl.typ`; edit the manuscript, PORTING.md §1, round 2). Was done: `check` OK, built. `xsimpl`, `xpull`, `xchange(s)`, `rew_heap`, demos |
| `SLF.LibSepFmap` | 56 | **integrated** (`typst/lean/slf/libsepfmap.typ`; edit the manuscript, PORTING.md §1, round 2). Was done: `check` OK, built. `Map`/`Fmap` API in `namespace Fmap` (fresh-location lemmas are `Fmap.exists_fresh` …); `\+`, `\#`; `rew_disjoint`, `fmap_disjoint`, `rew_fmap`, `fmap_eq`, `jauto_set` |
| `SLF.LibSepVar` | 15 | **integrated** (`typst/lean/slf/libsepvar.typ`; edit the manuscript, PORTING.md §1, round 2). Was done: `check` OK, built. `Var := String`, `var_eq(_spec)`, `case_var`, `Vars`, `var_fresh`, `nat_to_var`, `var_seq`, `DefinitionsForVariables` (`a` … `z3`) |
| `SLF.LibSepReference` | 190 | **integrated** (`typst/lean/slf/libsepreference.typ`; edit the manuscript, PORTING.md §1, round 2). Was done: `check` OK (0 warnings), built; `check` verifies the 17 `--@ axioms` names (the axiom check skipped them until the §10 16:21 `sfl.py` fix: the 17-name list wraps over lines). See §7 |
| `SLF.Basic` | 101 | **integrated** (`typst/lean/slf/basic.typ`; edit the manuscript, PORTING.md §1). Was done: `check` OK, built; blanks Coq 14 / Lean 14 (5 statement blanks `--  여기를 채우세요`, 9 `sorry`), all 14 solved in scratch against the built library and discarded. Imports LibSepReference only, `open SLF.LibSepReference.DemoPrograms` (the `@[triple]` specs of `incr`/`decr` …). 7 axioms (Coq's Parameters: `triple_ref`, `triple_ref'`, `triple_ref_with_frame`, `triple_rand`, `Facto.facto`/`facto_init`/`facto_step`); `triple_ref` and `triple_rand` shadow the library's proved lemmas inside the chapter. `check` verifies exactly the 7 names (0 warnings since the §10 16:21 `sfl.py` fix). Scripts keep Coq's x-tactic steps one for one (after the 3 library fixes of §10); 4 `Abort` attempts are error blocks with their goals pinned |
| `SLF.Hprop` | 57 | **integrated** (`typst/lean/slf/hprop.typ`; edit the manuscript, PORTING.md §1). Was done: `check` OK, built; blanks Coq 5 / Lean 5. Redefines the heap predicates in `namespace SLF.Hprop` (only `Fmap`, `Val`, `Loc` taken from the library; own scoped notations). 7 axioms (Coq's Parameters + `predicate_extensionality`, kept as an axiom for the final exercise). `check` verifies exactly the 7 listed names (0 warnings since the §10 16:21 `sfl.py` fix) |
| `SLF.Himpl` | 55 | **integrated** (`typst/lean/slf/himpl.typ`; edit the manuscript, PORTING.md §1). Was done: `check` OK (0 warnings), built; blanks Coq 14 / Lean 14. Blocks 3–17 extend `namespace SLF.Hprop` (mirrors `Require Export Hprop`); `XsimplTactic`/`EntailmentRulesProofs` live in `SLF.Himpl`. 1 axiom (`SLF.Hprop.himpl_frame_l`, Coq Parameter). 16 `Abort` demos are error blocks with their goals pinned |
| `SLF.Arrays` | 93 | **integrated** (`typst/lean/slf/arrays.typ`; edit the manuscript, PORTING.md §1). Was done: `check` OK, built; blanks Coq 6 / Lean 6, all 6 solved in scratch and discarded. Imports LibSepReference only. 87 blocks + 1 added (`coq=-`: the `LibList` helpers `list_middle_inv`, `nth_middle`, `update_middle`, `update_nth_same`, `nth_map` over core `List` with `[i]!`/`set`) + 6 drops (Coq-only hint/`Transparent`/`Ltac` blocks). TLC `nth`/`update`/`make`/`abs` → `L[i]!`/`L.set i v`/`List.replicate`/`Int.natAbs`. 31 axioms (Coq's Parameters); `check` verifies exactly the 31 names (0 warnings since the §10 16:21 `sfl.py` fix). Realization uses the §10 `xapp_side` hook |
| `SLF.Records` | 48 | **integrated** (`typst/lean/slf/records.typ`; edit the manuscript, PORTING.md §1). Was done: `check` OK, built; no blanks. Imports `SLF.Arrays`, `open SLF.Arrays.Realization` (not `SLF.Arrays`: `hheader` would be ambiguous). The record syntax (`` `{…} ``, `~~~>`, `` t `.k ``, `` t `.k := t' ``, `` `{ k₁ := v₁; k₂ := v₂ } ``) is LibSepReference's; the chapter adds `scoped macro_rules` pointing it at its own `hrecord`/`valGetField`/… (and Realization's in Realization). 10 axioms (Coq's Parameters); `check` verifies exactly the 10. `hfield` is `[irreducible]`, `[local semireducible]` in Realization; 1 `Abort` demo is an error block; the `xapp_nosubst_for_records` hook is re-pointed by a scoped rule and was exercised in scratch |
| `SLF.Triples` | 91 | **integrated** (`typst/lean/slf/triples.typ`; edit the manuscript, PORTING.md §1). Was done: `check` OK, built; blanks Coq 16 / Lean 16, all 16 solved in scratch and discarded. Imports LibSepReference and Basic (Basic not opened, as Coq's `Require Basic`). 88 blocks + 3 drops (`Set Implicit Arguments`, two `Implicit Types`). The chapter's own `Val`/`Trm`/`Heap`/`subst` live in `namespace Syntax` and shadow the library's there; `Big`/`Eval`/`Step`/`Steps`/`SEval`/`Terminates` and the triples (`Triple`, `STriple`, `Hoare`, `BTriple`, `BTripleLowlevel`) are stated over LibSepReference's `Val`/`Trm` (`Prim.ref` …). 6 axioms (Coq's Parameters: `StructuralRules.triple_frame`/`triple_conseq`/`triple_hpure`/`triple_hexists`, `BakedInFrame.BEval`/`beval_let`); `check` verifies exactly the 6 (0 warnings since the §10 16:21 `sfl.py` fix). No library fix |
| `SLF.Rules` | 83 | **integrated** (`typst/lean/slf/rules.typ`; edit the manuscript, PORTING.md §1). Was done: `check` OK, built; blanks Coq 16 / Lean 16 (1 statement blank `--  여기를 채우세요`, 15 `sorry`), all 16 solved in scratch and discarded. Imports LibSepReference and Basic (Basic not opened; `ExamplePrograms2` opens `SLF.Basic.Facto`). 82 blocks + 1 drop (the display `Proof using.`); block 2 recalls `Triple`. Re-proves 20 library rules in `SLF.Rules` (`triple_seq` … `triple_set`, `eval_add`/`eval_div`/`eval_rand` as axioms), which shadow LibSepReference's inside the chapter, so `triple_incr` uses the chapter's `triple_set` exercise as Coq does. `eval_like` → `ProofsSameSemantics.EvalLike`; programs `incr`, `incr'`, `succUsingIncr`, `factorec`. 9 axioms (Coq's Parameters); `check` verifies exactly the 9 (0 warnings since the §10 16:21 `sfl.py` fix). No library fix. Downstream: do not `open SLF.Rules` beside `SLF.LibSepReference` (the 20 names are ambiguous); qualify, or `open SLF.Rules.ProofsSameSemantics (eta_same_triples)` |
| `SLF.WPsem` | 72 | **integrated** (`typst/lean/slf/wpsem.typ`; edit the manuscript, PORTING.md §1). Was done: `check` OK, built; blanks Coq 9 / Lean 9 (1 statement blank, 8 `sorry`), all 9 solved in scratch and discarded. Imports LibSepReference and Rules (Rules not opened: the chapter uses LibSepReference's `triple_get`/`triple_set`/`triple_free`, Coq Rules'). Defines its own `SLF.WPsem.wp` (the library's body) and proves `wp_equiv`, `wp_frame`, … `wp_app_fix` about it; 15 axioms (Coq's Parameters); `check` verifies exactly the 15 (0 warnings since the §10 16:21 `sfl.py` fix). No library fix. Downstream (WPgen/WPsound `Require Import WPsem`): `SLF.WPsem.wp` and `SLF.LibSepReference.wp` are different constants (defeq: `apply`/`exact` unify them, `rw`/`simp` do not); opening both namespaces makes `wp`, `wp_equiv`, … ambiguous. Tested: `open SLF.LibSepReference hiding wp wp_app_fix wp_app_fun wp_conseq wp_conseq_frame wp_equiv wp_fix wp_frame wp_fun wp_if wp_let wp_ramified wp_ramified_trans wp_seq wp_val`, then `open SLF.WPsem (wp wp_pre wp_weakest …)` with the same names |
| `SLF.Repr` | 104 | **integrated** (`typst/lean/slf/repr.typ`; edit the manuscript, PORTING.md §1). Was done: `check` OK (0 warnings), built; blanks Coq 22 / Lean 22 (3 statement blanks `--  여기를 채우세요`, 19 `sorry`), all 22 solved in scratch against the built library and discarded. Imports LibSepReference and Basic (`open SLF.Basic (getAndFree)` only; `open SLF.LibSepReference.DemoPrograms`). 105 blocks: 103 mapped, 2 added (`coq=-`: the TLC shims `case_if`/`rew_list`/`math_rewrite`; TLC's `list_sub` as `ListSub` with `list_sub_wf`, a `wf_auto` rule and two `xapp_side` rules), 1 drop (a lone `}`), 4 display. No axioms. Library fix §10 16:19 (`xapp` on an `xfun` hypothesis) |
| `SLF.Wand` | 92 | **integrated** (`typst/lean/slf/wand.typ`; edit the manuscript, PORTING.md §1). Was done: `check` OK (0 warnings), built; blanks Coq 13 / Lean 13 (all `sorry`), all 13 solved in scratch and discarded. Imports LibSepReference and Repr (Repr opened in `HorExample` only, `open scoped SLF.Repr` for `case_if`). The modules `Hforall`/`Hor`/`Hand`/`Hwand`/`Qwand` redefine 27 library names: L001 opens LibSepReference `hiding` them, `Qwand`/`QwandEquiv` reopen the library's by name where Coq sees them; the chapter's `\forall`/`\-*`/`\--*` are scoped with `priority := high`. 91 blocks + 1 drop (the `Abort` attempt of block 80, in the error block of 79); 5 error blocks (4 `XsimplDemo` `Abort`s, `triple_ref_extended`). 3 axioms (`RamifiedFrame`'s Parameters), verified by `check`. No library fix |
| `SLF.LibSepMinimal` | 37 | **integrated** (`typst/lean/slf/libsepminimal.typ`; edit the manuscript, PORTING.md §1). Standalone: imports `Lean`, `SLF.TLC`, `SLF.LibSepFmap` (its own language, heaps and `xsimpl`); no axioms |
| `SLF.Affine` | 88 | **integrated** (`typst/lean/slf/affine.typ`; edit the manuscript, PORTING.md §1, round 2). Was done: `check` OK (0 warnings), built; blanks Coq 14 / Lean 14 (all `sorry`; `wp_haffine_pre` and `wp_ramified` share Coq's one exercise `wp_haffine_pre`), all 14 solved in scratch and discarded. Imports LibSepReference and Rules (Rules not opened: `Rules.triple_let`/`Rules.triple_val`). 93 blocks, every Coq block mapped (no drops, no added blocks): 2 `recall` (old `Triple`, old `mkstruct`), 3 `recall-statement` (XGC's `mkstruct_hgc`, the display of `haffine_hexists`/`haffine_hforall`), 5 `Abort` demos as error blocks. The chapter's `hgc` with `scoped notation (priority := high) "\\GC"`; `NewTriples` redefines `Triple`/`wp`/`mkstruct` (shadowing the library's); `xwp` (in `NewTriples`) and `xaffine` (in `Xaffine`) are extended by `scoped macro_rules`; `XsimplExtended` declares a scoped high-priority `XsimplParams HProp` instance with the chapter's `hgc`/`haffine` (Coq imports LibSepReference there, whose `haffine` holds of everything); XGC is `NewTriples.XGC` (the library's `mkstruct` is linear: Coq's `Parameter mkstruct_hgc` is false for it), `xgc`/`xgc_keep` are `elab`s over a helper for `eapply L; [xsimpl | xaffine | ]`. 8 axioms (the consistent Parameters: `Preview.*`, `heap_affine*`, `xwp_lemma`, `eta_same_triples`), verified by `check`; the 9 Parameters that are false or contradictory (`triple_hany_post`/`_pre`, `triple_hgc_post`, the two `heap_affine_def`, `haffine_hany`, `triple_hgc_pre`/`_post`) are section/namespace `variable`s with `include … in` (§9). `xgc_keep_demo`'s hypothesis `haffine H1` corrected to `haffine H₂` (Coq error, deviation 79). No library fix |
| `SLF.WPgen` | 163 | **integrated** (`typst/lean/slf/wpgen.typ`; edit the manuscript, PORTING.md §1, round 2). Was done: `check` OK (0 warnings), built; blanks Coq 10 / Lean 10 (all `sorry`), all 10 solved in scratch against the built library and discarded. Imports WPsem (`open SLF.LibSepReference hiding` the names the chapter redefines). 155 blocks (Coq 100 split in two) + 9 drops (97–99, 101–105, 157); 38 display, 5 recall, 5 error blocks with 5 outputs (L024 is Lean's termination error for Coq's non-structural `Fixpoint wpgen` that recurses on `subst`; the prose around it is rewritten for Lean: structural vs well-founded recursion). The chapter's `Formula`, `mkstruct`, `wpgen*`, `Ctx`/`lookup`/`rem`/`isubst` live in the namespaces of Coq's Modules and shadow the library's; its `<[ … ]>` forms are `macro_rules` on the library's `wp` syntax plus local delaborators. The x-tactics (`xstruct`, `xwp`, `xval`, `xlet`, `xseq`, `xapp`, `xapp_nosubst`, `xletval`, `xfun`, …) are `local macro`s, and `local elab`s where they inspect the goal or search the specs (`xstruct_if_needed`, `xseq_xlet_if_needed`, `xapp_nosubst`, `xapp_try_subst`), inside `section XTactics`, which shadow the library's tactics there (verified by trace); Coq's `Import LibSepReference` (block 156) is the `end XTactics`, after which `ExampleLocalFunWpgenRec` uses the library's `xfun`. 11 axioms (Coq's Parameters), verified by `check`. No library fix |
| `SLF.WPsound` | 40 | **integrated** (`typst/lean/slf/wpsound.typ`; edit the manuscript, PORTING.md §1, round 2). Was done: `check` OK (0 warnings), built; blanks Coq 1 / Lean 2 (`mkstruct_idempotent`: one `sorry` per `himpl_antisym` bullet, `blanks=2`), solved in scratch and discarded. Imports WPgen (`open SLF.WPgen hiding wpgen triple_app_fun_from_wpgen`, `open SLF.WPgen.WPgenRec`, WPsem's `wp*` by name, LibSepReference `hiding` 45 names). 42 blocks: 40 mapped (5 display), 2 added (`coq=-`): after block 18, `lookup_eq_lib`/`rem_eq_lib`/`isubst_eq_lib` and `isubst_rem_2` restated for WPgen's `isubst` (Coq's blocks 19 and 23 use LibSepReference's `isubst_rem_2` by conversion, §9); after block 37, `IsubstProp.ctx_disjoint_equiv_app` for the chapter's `lookup`/`CtxDisjoint`/`CtxEquiv` (block 38 uses the library's). Block 20 uses `wpgen_sound_induct` where Coq's script names LibSepReference's `wpgen_sound` (deviation). 5 axioms (Coq's Parameters `wpgen_sound_seq_1/2/3`, `isubst_nil`, `isubst_rem`), verified by `check`. `mkstruct_wp` and everything after it rest on WPsem's exercise `wp_conseq_frame` (`sorry`), as Coq's on its `Admitted`. No library fix |

Integrated (2026-12-23, `integrate.py`, PORTING.md §5.8), in two rounds:
first the ten course chapters up to WPsem with Arrays, Records and
LibSepMinimal, plus the prose-only Roadmap, Preface, Postscript and Bib
(`[prose.*]` in `typst/lean/slf/modules.toml`); then WPgen, WPsound,
Affine and the four library modules (LibSepReference, LibSepFmap,
LibSepVar, LibSepSimpl). Every chapter of the Coq volume is now in the Lean
volume `typst/lean/slf/` (volume 6 of the Lean edition), in the Coq order,
and `lean/staging/` holds no SLF file: edit the manuscripts. The support
module `SLF.TLC` stays in `lean/support/SLF/` (harness code, not a chapter;
PORTING.md §5.9). Both rounds corrected, in the Lean text only, slips of
the original that the Lean edition would repeat; PORTING.md §5.9 (SLF)
lists them.

Note: Coq's `'x` variable notation cannot exist in Lean (the scanner reads
`'x` as an unclosed character literal); LibSepVar drops that block. The
term syntax of §7 must spell variables otherwise (the
`DefinitionsForVariables` names, string literals, or identifiers inside the
`<{ … }>` entry). `fmap_disjoint_pre` belongs to LibSepReference.

## 2. Layout

- `lean/support/SLF/TLC.lean` → module `SLF.TLC`: the TLC replacement
  (plain Lean, copied verbatim to `_gen/`). Add to it only small, generic
  helpers several chapters need; say so in your report.
- Chapters: `lean/staging/SLF/<Chapter>.{lean,toml}`, `--@ chapter SLF.<Chapter>`,
  `--@ coq slf/<chapter>.typ` (lower-case file name, e.g. `slf/libsepsimpl.typ`).
- `lakefile.toml` has one `[[lean_lib]] name = "SLF"` (globs `SLF.+`).
- Imports, on the `--@ import` line: library chapters import what Coq
  imports (`SLF.LibSepReference` imports `SLF.LibSepSimpl SLF.LibSepFmap
  SLF.LibSepVar`); course chapters import `SLF.LibSepReference` and the
  course chapters Coq requires (`Repr` imports `SLF.Basic`, …).
- Build only your module: `python3 lean/tools/sfl.py build SLF.<Chapter>`;
  then `check`. Never clean `.lake`/`_gen`.

## 3. Namespaces, `open`, naming

- Each chapter: `namespace SLF.<Chapter>` … `end SLF.<Chapter>` (closing `end`
  stands for the timestamp block, `coq=-` with reason or as the last block).
- Coq `Module X … End X` inside a chapter → `namespace X … end X`.
- Library chapters export through namespaces; a course chapter opens:
  ```lean
  open SLF.TLC SLF.LibSepFmap SLF.LibSepVar SLF.LibSepReference
  open scoped SLF.LibSepSimpl
  ```
  Do **not** `open SLF.LibSepSimpl` in course chapters: its generic lemmas
  (`himpl_of_eq`, `qimpl_refl`, …, stated over `[XsimplParams hprop]`) would
  clash with LibSepReference's concrete ones. `open scoped` brings only the
  tactics.
- Names: types PascalCase (`Val`, `Trm`, `Prim`, `Heap`, `HProp`, `Loc`,
  `Var`); Prop-valued definitions PascalCase (`Triple`, `Eval`, `Fmap.Disjoint`,
  `Fmap.Indom`); functions camelCase; constructors `Val.int`, `Trm.app`, …;
  **theorems keep their Coq snake_case names** (`triple_frame`,
  `himpl_trans`). Every rename gets a token in the side file.
- `Definition foo : Prop := …` used as a predicate → `def Foo … : Prop`;
  a `Definition` whose type is a `Prop` statement → `theorem`.

## 4. Notations (Coq → Lean)

Lean precedence runs the other way (higher binds tighter); the relative
order is Coq's. Generic forms are `scoped` in `SLF.LibSepSimpl.XsimplOps`;
LibSepReference re-declares the same spellings for its concrete operators
(scoped in `SLF.LibSepReference`), so `open SLF.LibSepReference` gives them.

| Coq | Lean | Lean level |
|---|---|---|
| `H1 ==> H2`, `Q1 ===> Q2` | same | `infix:55` |
| `H1 \* H2` | same | `infixr:57` |
| `H1 \-* H2`, `Q1 \--* Q2` | same | `infixr:56` |
| `Q \*+ H` | same | `notation:58` (args 59) |
| `\[]`, `\[P]`, `\Top`, `\GC` | same | atoms |
| `\exists x y, H`, `\forall x, H` | same (`explicitBinders`, body `term:56`) | macro |
| `x ~> R` | same | `notation:60` (args 61) |
| `p ~~> v` | same | `notation:60` (args 61) |
| `h1 \+ h2` (Fmap union) | same | `infixr:65` |
| `\# h1 h2`, `\# h1 h2 h3` | same | in `NotationForFmapDisjoint` |

`\exists`/`\forall` print back as `\exists x, H` (app unexpanders).
Coercion `Int → Val` exists (`Val.int`); `r = n + 1` with `r : Val` needs
`(n + 1 : Int)` or `↑(n + 1)` (Lean's binop elaborator).

## 5. LibSepSimpl: what it exports and how to instantiate it

- `class XsimplOps (hprop)` (operators; `qwand`/`hexists`/`hforall` over
  `{A : Type}`), `class XsimplParams (hprop) extends XsimplOps hprop`
  (properties: Coq's `Module Type XsimplParams`). `def qimpl`, `def repr`,
  `def Id`, `def protect`, `def Xsimpl` (irreducible).
- Generic lemmas (Coq's functor body) under
  `variable {hprop : Type} [XsimplParams hprop]`: `himpl_of_eq(_sym)`,
  `himpl_hstar_trans_l`, `qimpl_refl/trans/antisym`, `hstar_comm_assoc`,
  `repr_eq`, `repr_id`, `star_post_empty`, `xchange_lemma`, the `hstars_*`,
  `xsimpl_*` transition lemmas.
- **Instance** (LibSepReference, Coq `Module Export HS := XsimplSetup(SepSimplArgs)`):
  ```lean
  instance : SLF.LibSepSimpl.XsimplParams HProp where
    himpl := himpl; hempty := hempty; hstar := hstar; hpure := hpure
    htop := htop; hgc := hgc; hwand := hwand; qwand := qwand
    hexists := @hexists.{1}; hforall := @hforall.{1}; haffine := haffine
    himpl_refl := himpl_refl; …   -- every property, from the concrete proofs
  ```
  The concrete operators stay ordinary definitions (mark them
  `@[irreducible]`/`attribute [irreducible]` once their basic lemmas are
  proved, like Coq's `Global Opaque`). `hexists` may be universe-polymorphic
  (`{A : Sort u}`, needed for `hpure P := \exists (p:P), \[]`); the engine
  treats `hexists`/`hforall`/`qwand` over a non-`Type` domain as atoms.
  The engine recognises both the class projections and the concrete
  constants the instance maps them to (via `unfoldProjInst?`), and a
  concrete `qimpl` by the last component of its name (`…qimpl`). It handles
  `hprop` being a function type (`Heap → Prop`).
- Concrete restatements: LibSepReference must state concretely (same names,
  proofs by the generic ones) whatever later chapters use by name:
  `himpl_of_eq`, `himpl_of_eq_sym`, `qimpl_refl`, `qimpl_trans`,
  `qimpl_antisym`, `hstar_comm_assoc`, `xchange_lemma`, … (grep the Coq
  chapters for uses).
- Extension points (Coq `::=` redefinitions):
  - `xsimpl_hook` (scoped syntax; default rule fails): add an `elab_rules :
    tactic | `(tactic| xsimpl_hook) => …` that inspects the first item of
    the goal's right accumulator `Hrt` (`getXGoal`) and, for `p ~~> v`,
    picks `p ~~> _` on the left and applies the cancel lemma (Coq's
    `xsimpl_hook_hsingle`). Rules are tried before the default; a failing
    rule falls through.
  - `xaffine` (scoped syntax): extend with `macro_rules` (Coq `xaffine_core ::=`).
  - `math` (in `SLF.TLC`, `lia` by default): extend with `macro_rules`
    (Coq `math_0 ::=`, e.g. unfold `downto`, `Val.int` injectivity).
  - `xsimpl_lr_cancel_eq_repr_post`: extend for records.

## 6. Tactics (Coq → Lean)

| Coq / TLC | Lean | Notes |
|---|---|---|
| `xsimpl`, `xsimpl X1 X2` | `xsimpl`, `xsimpl X1 X2` | hints elaborated lazily at each existential's type; a hint that does not fit is kept for the next existential; `_` skips |
| `xsimpl~`, `xsimpl*` | `xsimpl` then the closing tactic | no `auto_tilde`/`auto_star` |
| `xpull` | `xpull` | |
| `xchange E`, `xchange <- E`, `xchange -> E`, `xchanges E`, `xchange_nosimpl E`, `xchange E1, E2` | same | `(>> L a b)` → `L a b`; remaining args become metavariables; Prop args left open by unification become goals *before* the main goals, as in Coq (`xchange E. { premise. } main.` → `xchange E` then `· premise`, then the main goal; since 2026-12-23 16:13, §10) |
| `rew_heap`, `rew_heap in H/in *` | `rew_heap`, `rew_heap at H/at *` | `simp only`, never fails |
| `math` | `math` | `SLF.TLC`'s default is `lia`; LibSepReference's hook (what course chapters get) is `focus ((try dsimp only [Loc] at *) <;> (simp -failIfUnchanged only [downto, upto, Val.int.injEq] at *) <;> lia +ring)`: `lia +ring` normalises products as Coq's `lia` does, `focus` keeps `math` on the one goal even when the preprocessing closes it |
| `induction_wf IH: (downto 0) n` | `induction_wf IH : (downto 0) n` | `unfold downto at IH` as in Coq |
| `introv`, `intros` | `intro x y` / `intros` | name what Coq names |
| `applys`/`eapply`/`lets`/`forwards` | `apply`/`refine`/`have`/`obtain` | |
| `inverts H` | `cases H` / `injection` / `obtain ⟨⟩ := H` | |
| `case_if`, `tests` | `split` / `by_cases` | |
| `fequals` | `congr 1` | |
| `gen x` | `revert x` | |
| `splits` | `refine ⟨?_, ?_⟩` / `and_intros` | |
| `tryfalse` | `try contradiction` | |
| `auto`, `eauto` | `assumption`, `simp`, `exact`, `solve_by_elim` | say so in a token/prose note if the prose names auto |
| `dup`, `demo` | separate `example`s; unfinished ones in `error` blocks | |
| `Abort` | `error` block, `expect="unsolved goals"` | if Lean actually finishes the proof, a plain `example` |
| `Parameter`/`Axiom`/`Admitted` in Coq | `axiom` + `--@ axioms` | |
| `functional_extensionality`, `propositional_extensionality` | `funext`, `propext` | built in; no axioms |
| `If P then a else b` (TLC classical) | `if P then a else b` with `open Classical`, `noncomputable` | |
| `Inhab`, `arbitrary` | `Inhabited`, `default` | |
| `mem`, `noduplicates` | `∈`, `List.Nodup` | |

Goals after `have …` or `intro x ⟨a, b⟩` (wrapped in `Expr.mdata`) are
fine for every heap tactic (`xsimpl`, `xpull`, `xchange*`, `hstars_simpl`)
and x-tactic (`xwp`, `xapp`, `xval`, …) since 2026-12-23 16:13 (§10).

Behavioural limits of the Lean `xsimpl` (documented in LibSepSimpl):
hstars operations support up to 9 items like Coq (beyond that the
accumulators are not flipped back); `xsimpl` does not simplify inner
`\[] \-* H` (same as Coq); evars are Lean metavariables — a metavariable
created by an earlier tactic is assignable only if it is a natural one
(`apply`/`refine _`, not `?_`/`?x`). Cancellation (`xsimpl_pick_same`)
unifies an item first at default transparency, then, like Coq's `unify`,
through irreducible definitions (`.all`): `\forall r, Q₁ r \-* Q₂ r` cancels
against `Q₁ \--* Q₂` (since 2026-12-23 16:28, §10).

## 7. Object-language terms (LibSepReference §Notation for Concrete Terms)

As built by the LibSepReference port (see its staging file for the exact
grammar):

- Syntax category `trm`, entered with `<{ … }>`. Variables and binders:
  `` `x `` (Lean name literal; Coq's `'x` cannot be a Lean token), a
  `Var`-typed identifier (e.g. from `DefinitionsForVariables`), `{t}` (a Lean
  term), or a string `"x"` in variable position.
- Forms: application (level 70), `if … then … else …`, `if … then … end`,
  `t1; t2`, `let x = …`, `let f xs = …`, `let rec f xs = …`,
  `fun`/`fix`/`fun_`/`fix_ xs => t`, `()`, `begin … end`, numerals;
  `ref`, `free`, `not`, `delete` are names; `!` an atom; `:=` at 33;
  `+ - = <>` at 42; `* / mod`, prefix `-` at 43; `<= < >= >` at 40.
  Records: `` t`.k ``, `` t`.k := t2 ``, `` `{ k := v; … } `` (up to 3 fields).
- Characteristic formulas: category `wp` in `<[ … ]>` with `Fail`, `Val`,
  `Let … := … in`, `Seq …; …`, `App`, `If_ … Then … Else`, `Fun`, `Fix`;
  Coq's `` ` F `` (mkstruct) is `‵ F` (U+2035). Goals print as
  `PRE … CODE … POST`.
- Macros expand to `Trm`/`Val` constructors; delaborators print `Trm`,
  `Val.fun`/`Val.fix` and wpgen goals back in this syntax.
- x-tactics (`xwp`, `xval`, `xlet`, `xseq`, `xif`, `xapp`, `xapp E`,
  `xapp_nosubst`, `xfun`, `xtriple`, `xvars`, `xstruct`, …) are Lean
  tactics keeping Coq's script shape. Specs are registered with the
  `@[triple]` label attribute (replaces Coq's `triple` hint database;
  registered in `SLF.TLC`). No `xapp*`. With `xapp E` (and
  `xapp_nosubst E`), premises of `E` that unification leaves open come
  *before* the goals left after the call, in Coq's (TLC `forwards`) order
  (§10, 13:46): Coq's `xapp E. { math. }` is `xapp E` then `· math`.
  Plain `xapp` uses a `@[triple]` lemma or a hypothesis only if each of its
  side conditions closes by `assumption`, by `himpl_refl` (Coq's global
  hint; §10, 16:19) or by the scoped hook tactic `xapp_side` (default rule:
  `fail`); Coq's `#[local] Hint Extern 1 (_ >= _)
  => math : triple` becomes ``local macro_rules | `(tactic| xapp_side) =>
  `(tactic| math)`` (§10, 14:13; Arrays). Failing that, it `eapply`s the most
  recent hypothesis that fits, whose open premises come first.
  `xfun` handles one-argument functions (as Coq).
- Renames course porters need tokens for: `val_get_field` → `valGetField`,
  `val_set_field` → `valSetField`, `val_alloc_hrecord` → `valAllocHrecord`,
  `val_new_hrecord_2/3` → `valNewHrecord2/3`, `val_dealloc_hrecord` →
  `valDeallocHrecord`, `project_32(_rec)` → `project32(Rec)`; constructors
  are namespaced (`Prim.ptrAdd`, `Step.seqCtx`, `Eval.appArg1`, …);
  `Trm.ind'` is the induction principle for the mutual `Val`/`Trm`.

## 8. Wave 2: suggested split

Dependencies (Coq `Require`): everything needs LibSepReference;
`Repr` ← Basic; `Himpl` ← Hprop; `Rules` ← Basic; `WPsem` ← Rules;
`WPgen` ← WPsem; `WPsound` ← WPsem, WPgen; `Wand` ← Repr; `Affine` ← Rules;
`Triples` ← Basic; `Records` ← Arrays; LibSepMinimal is standalone (its own
small construction over LibSepFmap).

Parallel tracks (start each when its prerequisites are integrated):

1. `Hprop` → `Himpl` (heap-predicate basics; small, 19 blanks).
2. `Rules` → `WPsem` → `WPgen` → `WPsound` (the core logic track; WPgen is
   the largest chapter, 2400 lines).
3. `Repr` → `Wand` (representation predicates, magic wand).
4. `Affine`, `Triples` (each needs only Rules/Basic).
5. `Arrays` → `Records`.
6. `LibSepMinimal` (independent of LibSepReference).
7. Prose-only: `Preface`, `Postscript`, `Bib`.

## 9. Pitfalls found so far

- Lean `notation` levels: give argument precedences explicitly
  (`p:61 " ~~> " v:61`), else the right argument swallows `\*`.
- A tactic run from inside another (meta code) must use
  `withMainContext`/`g.withContext`; MetaM code that builds goals must set
  the local context of the goal it works on.
- `XCtx`-based meta code must not `whnfR` the heap-predicate type (it is a
  function type, `Heap → Prop`).
- `omit [XsimplParams hprop] in` before a theorem that does not use the
  section instance (unused-instance linter warning).
- `simp only [Xsimpl]` does not unfold an irreducible definition: use the
  `Xsimpl_*` lemmas or `unfold`.
- `String.trim` does not exist at v4.37.1; check
  String/List API names by compiling.
- `exists x` closes trivial goals (`3 = 3`); use `refine ⟨x, ?_⟩` to leave
  the goal as Coq's `exists` does.
- (Hprop/Himpl) A chapter that redefines library names (`hstar`, `himpl`, …)
  must not `open SLF.LibSepReference` wholesale: its scoped notations (`\*`,
  `==>`, `~~>`, `\[]`) are then active beside the chapter's and every use is
  an "Ambiguous term" error. `open SLF.LibSepReference (Val Loc)` brings the
  names only and does **not** activate scoped notations. Declarations of the
  current namespace shadow opened ones without ambiguity, so a nested
  `namespace … Proofs` may restate a lemma under the same name.
- A `scoped notation` declared in namespace `N` stays active in all of
  `N`'s sub-namespaces (`N.XsimplTactic`), even inside a `section`. To switch
  to the library's notations (Coq's `Module X. Import LibSepReference.`), close
  `N` and open the sub-namespace outside it (Himpl: `end SLF.Hprop`,
  `namespace SLF.Himpl.XsimplTactic`, `open SLF.LibSepReference`).
- There is no `hnf` tactic; `unfold hempty` (also `at M`) does what Coq's
  `hnf` does on these goals. After `attribute [irreducible]` (Coq's
  `Opaque`), `unfold` still works but `exact`, `rcases` and anonymous
  constructors no longer see through the definition.
- A Coq quiz of `Parameter`s that are partly false (Himpl's EntailmentQuiz)
  must become `def … : Prop := …`, never `axiom`s.
- An `Abort` demo whose goal keeps an unassigned metavariable
  (`xsimpl` on a right-hand `\exists`, `xsimpl _ 9`) also reports
  "(kernel) declaration has metavariables"; pin only the `unsolved goals`
  message as the output.
- The unused-variable linter flags a named binder that the body does not use
  in a theorem statement or `def` (`\exists (p : P), \[]`); write `(_ : P)`.
- (Basic) `\[r = 2 * n]` fails ("failed to synthesize HMul Nat Int Val"):
  the binop elaborator does not insert the `Int → Val` coercion inside
  arithmetic. Write `\[r = ↑(2 * n)]`; `\[r = v]`, `\[r = facto n]` work.
- (Basic) `p ~~> n + 1` is `p ~~> ↑(n + 1)` (`~~>` is at 60, `+` at 65), so
  the Coq text's "parenthesise `n+1`" is not a Lean requirement.
- (Basic) Coq's `rewrite H. math. math.` → Lean `rewrite [H]; math; math`,
  not `rw`: `rw` tries `rfl` and closes `↑1 = ↑1`, leaving the second `math`
  with no goal. Use `rw` where Coq's `rewrite*`/`auto` closes the goal.
- (Basic) `rw [lemma (by math)]` fails when the argument is still a
  metavariable (`by` runs before the rewrite unifies): give the explicit
  arguments (`facto_init 1 (by math)`), Coq's `rewrite facto_init; [|math]`.
- (Basic) Lean's `intros` names nothing (`n✝`); name what Coq names
  (`intro n Hm`) and keep binders before the colon except where the proof
  introduces variables itself before an induction (`∀` after the colon).
- (Basic) `xsimpl` leaves the `Val` equalities of the frame (`↑q = ↑q`)
  before the pure goals of the right-hand side (`↑q = ↑q`, then
  `n + 1 > n`); close them with `rfl` (Coq's `auto`).
- (Basic) `isDefEq` unfolds definitions, so a `@[triple]` spec stated for a
  library program (`DemoPrograms.triple_incr`) also applies to a chapter's
  program with the same body (`Basic.incr`); harmless, but which lemma
  `xapp` picked is not visible.
- (Basic) The current namespace wins over `open`ed ones: an `axiom
  triple_ref` in `SLF.Basic` shadows `SLF.LibSepReference.triple_ref`
  without ambiguity, as Coq's `Parameter` does.
- (Basic) core `lia` is linear only (`f i * (i + 1) = (i + 1) * f i` fails,
  as does `omega`); `lia +ring` (now in `math`) normalises the products as
  Coq's `lia` does.
- (Arrays) The `have` tactic wraps the goal in mdata; after it `xsimpl`,
  `xpull`, `xchange` fail ("cannot find the type of heap predicates" / "not
  a goal for xsimpl") — `XCtx.ofGoal` and `xsimplHandleQimpl` read the raw
  target. Use `obtain H := e` / `obtain H : T := by …` (no mdata). Likewise
  `intro x ⟨a, b⟩` breaks `xsimpl`; use `rintro x ⟨a, b⟩`. `simp only … at *`
  does not strip the mdata. **Fixed 2026-12-23 16:13, see §10**: the heap
  tactics and x-tactics strip the goal's outer mdata, so `have` and
  `intro x ⟨a, b⟩` work before them.
- (Arrays) `xchange E` still leaves `E`'s premises *after* the main goal
  (unlike `xapp E` since 13:46): `xchange E; rotate_right` then `· tac` for
  Coq's `xchange E. { tac. }`. `on_goal`/`pick_goal` do not exist (core has
  `rotate_left`/`rotate_right`). **Fixed 2026-12-23 16:13, see §10**:
  `xchange E` now leaves the premises first, as Coq; write `xchange E` then
  `· tac` (Arrays' scripts no longer rotate).
- (Arrays) Coq `t1; t2` is Lean `t1 <;> t2`; Lean `t1; t2` runs `t2` on the
  first goal only.
- (Arrays) A heap predicate with a `let` needs `let v := e;` with the `;`;
  after `xchange` with such a lemma, `dsimp only` removes the `let`.
- (Arrays) A `def` that mentions an `axiom` (`valAlloc`, `valPtrAdd`, …)
  must be `noncomputable`.
- (Arrays) Lean `++` is `infixl 65`: Coq's `L₁ ++ x :: L₂ ++ [y]` must be
  written as Coq parses it when a lemma is stated with right nesting
  (`L₁ ++ (x :: L₂ ++ [y])`), or reassociate with `List.append_assoc`.
- (Arrays) `lia` treats `(x :: L).length` and `(L₁ ++ L₂).length` as atoms:
  `simp only [List.length_cons, List.length_append] at *` first.
- (Arrays) Core has no `List.Forall`, `getElem!_set`, `getElem!_map`,
  `set_getElem!_self`, `dropLast_append_getLast`; it has
  `exists_cons_of_length_pos`, `eq_nil_or_concat`, `forall_mem_cons`/
  `_append`/`_singleton`. `grind` proves `(l.map f)[n]! = f l[n]!`;
  `simp [h]` proves `l.set n l[n]! = l`.
- (Arrays) "No goals" errors: `simp`/`xsimpl`/`math` often close what Coq's
  counterpart leaves (Coq `simpl. math.` → Lean `simp` alone); drop the
  following step rather than wrapping it in `try`.
- (Records) Scoped `macro_rules` added to a library syntax (Records'
  `~~~>`, `` `. ``, `xapp_nosubst_for_records`) win only if they are
  activated *after* the library's: the most recently activated rule is
  tried first. Inside the chapter that holds (L001 opens LibSepReference
  first). A file that imports `SLF.Records` must `open SLF.LibSepReference`
  *before* `namespace SLF.Records`/`open SLF.Records`, else `p ~~~> kvs`
  silently means `SLF.LibSepReference.hrecord`.
- (Records) A notation or macro body resolves names at its definition site:
  Realization re-declares the `` t `.k `` rules after its own
  `valGetField`/`valSetField` so that its programs use them.
- (Triples) A structural `def` whose recursive calls go through a local
  `let aux t := f … t` fails ("failed to eliminate recursive application");
  inline the calls (a non-recursive local `let`, like `if_y_eq`, is fine).
- (Triples) In a constructor whose conclusion wants a `Trm`, Coq's
  `(Fmap.read s p)` (coerced val → trm) makes Lean elaborate `Fmap.read` at
  `Fmap Loc Trm`; write `(Fmap.read s p : Val)`.
- (Triples) `obtain ⟨M₁, HP⟩ := lemma _ _ M₁` and then `subst` on a variable
  the old `M₁` mentions: `subst` re-introduces the old `M₁` after the new one,
  so `M₁` names the old hypothesis again. `replace M₁ := lemma _ _ M₁` first.
- (Triples) `case tag x₁ … xₙ =>` (like `rename_i`) names the *last* n
  inaccessible hypotheses; to name an earlier variable, pad with `_`
  (`case seqCtx t₁ _ _ R₁ IHR`).
- (Triples) Inverting a step of an applied primitive (`Prim.rand (Val.int
  n)`, `Prim.get (Val.loc p)`) leaves `appFun`/`appFix` with a hypothesis
  `Val.prim … = Val.fun …`: `cases R <;> try contradiction` is Coq's
  `inverts K; tryfalse`. For two arguments (`Prim.add n₁ n₂`) the inner
  application is no value, and plain `cases R` suffices, as Coq's `inverts K`.
- (Triples) Coq's `gen_eq su: (s \u h2). gen s. induction R; intros; subst`
  → `generalize E : s \u h₂ = su at R` then `induction R generalizing s <;>
  subst E`; `cuts H: P` → `suffices H : P by …`; `constructors*` /
  `hint L; constructors*` → `solve_by_elim (maxDepth := 10) [L, C.c₁, …]`.
- (Triples) `unfold C` fails when `C` does not occur in the goal (Coq's
  `unfold` does nothing); the Coq script of `btriple_iff_btriple_lowlevel`
  unfolds `triple` by mistake.
- (Triples) v4.37.1 has `coinductive` (a copy of `Eval` declared
  `coinductive` compiles), so prose contrasting `Inductive`/`CoInductive`
  can say `inductive`/`coinductive`.
- (Rules) Inside a bullet, `apply L` fails ("unsolved goals ⊢ Val") when an
  explicit argument of `L` occurs only where the goal still has a
  metavariable: `triple_conseq_frame`'s `?H₁` hides `triple_set`'s old
  content `w` and `triple_get`'s `v`. Coq's `{ applys triple_set. }`
  keeps an evar that the next bullet's `xsimpl` fills; Lean makes it a goal of
  the bullet. Give it: `· apply triple_set n`, `· apply triple_get v`,
  `· apply triple_free _ v`. (`exact L _ _ _` cannot synthesize it either;
  batteries' `eapply` is not built in this project.)
- (Rules) `simp [subst, var_eq]` is Coq's `simpl` after `triple_let` /
  `triple_app_fun`: it computes the substitution and decides the `String`
  comparisons; `simp only [subst, var_eq]` leaves `if "n" = "p" …`.
- (Rules) `split` cannot reach an `if` under binders (`∀ v₁ s₂, … → Eval
  s₂ (if decide (x = x) = true then …) Q`); Coq's `case_if` can. Use
  `simp only [decide_true, ↓reduceIte]` (after `rewrite [var_eq_spec]`).
- (WPsem) `qwand` is `[irreducible]`, so `xsimpl` does not cancel
  `\forall r, Q₁ r \-* Q₂ r` on the left against `Q₁ \--* Q₂` on the right,
  which Coq's `xsimpl` does by unfolding `qwand` (`wp_ref_2`); `unfold qwand`
  first. **Fixed 2026-12-23 16:28, see §10**: `xsimpl` cancels them as Coq's
  does, and `wp_ref_2` is plain `xsimpl` again. `xsimpl~` leaves `∀ x, vof x =
  vof x` in Lean: `exact fun _ => rfl`.
- (WPsem) A chapter `def wp` with the library's body is a different constant:
  `apply wp_conseq_frame` (the library's lemma, which Coq's `wp_ramified`
  also uses before the chapter states its own) unifies through both
  definitions, `rw`/`simp` with library `wp` lemmas would not.
- (WPsem) An unused `∀` binder of a Coq statement (`wp_free' : ∀ v w p Q`)
  trips the unused-variable linter in a theorem's binders: write
  `(v _ : Val)`.
- (Repr) Record field names are `Nat` constants (`head` = `data` = `item` = 0):
  `xchange <- MList_cons` with its arguments left as metavariables can fold
  the wrong record; give the location (`xchange <- (MList_cons p)`).
- (Repr) `repeat` is a keyword: a program named `repeat` is `«repeat»`.
  Core has no `not_not` (Mathlib); use `Classical.not_not`. `unfold f` on a
  recursive `f` unfolds every occurrence; `simp only [f]` takes one step of
  the equations, as Coq's `simpl`/`unfold` on the head occurrence.
- (Repr) After `xif` on `p = null` the hypothesis is `↑p = ↑null` (or its
  negation), at type `Val`: `congrArg`/`Val.loc.injEq` turn it into `p = null`.
- (Repr) Named arguments work on local hypotheses: Coq's `xapp (>> IH H')`
  is `xapp (IH (H := H'))`, and `xapp (IH _ _ (F := fun a => ..))` leaves
  the `_` premises as goals.
- (Wand) A chapter whose modules redefine library names and open one
  another (Coq: a later `Import` shadows the earlier one) cannot use plain
  `open`s: two opened namespaces with one name make every use ambiguous.
  `open SLF.LibSepReference hiding a b …` once, then `open
  SLF.LibSepReference (a b)` inside the namespaces where Coq sees the
  library's copy. The chapter's notations beat the library's (still active)
  with `scoped infixr:56 (priority := high) " \\-* " => hwand` and `scoped
  macro (priority := high) "\\forall" …`; give the library's level, not Coq's.
- (Wand) A root declaration of core (`if_neg`, …) makes a chapter's
  `Hor.if_neg` ambiguous wherever `Hor` is opened (not inside `Hor`
  itself): write `Hor.if_neg` there.
- (Wand) `apply L` fails ("could not unify the conclusion … `?m ?h`") when
  `L`'s conclusion is `H ==> ?X` with `?X` still a metavariable: `apply`
  unfolds `==>` and, the head of `?X h` being a metavariable, tries only the
  full arity. Give the argument (`apply (hwand_equiv H₀ H₁ H₂).mp`) or use
  `refine L _ _ _ W ?_` (TLC's `applys himpl_trans W`).
- (Wand) `have K := f ?_` leaves the main goal *first* and the premise after,
  the reverse of TLC's `forwards K: f. { premise. }`: prove the premise in
  place, `have K := f (by …)`.
- (Wand) LibSepReference's `xsimpl_hook` for `hsingle` assigns a location
  metavariable (Coq's `match H' with hsingle p ?v'` matches only the same
  evar): a right-hand `\exists p, \[x = p] \* p ~~> v` against several
  left-hand `~~>` cells may take the wrong cell and leave `v' = v`. Give the
  witness (`xpull; intro p E; xsimpl p`). Fixed since (§10, 2026-12-23
  round 2): the hook no longer assigns the location, and Wand's
  `triple_ref_extended'` is back to Coq's `intro x; xsimpl; …`.
- (Wand) `xsimpl` treats a chapter's copy of `hwand` (same body as the
  library's) as an opaque item, as Coq's does, but cancels it against the
  library's `\-*` that `xchange` builds (through unfolding, §10 16:28), so
  `xchange (hwand_cancel H₁ H₂)` closes `H₂ \* (H₂ \-* H₃) ==> H₃` as in Coq.
- (Wand) Lean's `exists x` cannot prove `H ==> \exists x, J x` or
  `(\exists x, J x) h` (`==>` is a function type, `hexists` irreducible):
  `xsimpl x`, `apply himpl_hexists_r x`, `apply hexists_intro x`; to destruct
  `(H₁ \* H₂) h` or `(\exists x, J x) h` use `hstar_inv`/`hexists_inv`.
- (Affine) A Coq `Parameter` that is false for the library's definitions
  (`triple_hany_post` for the linear `Triple`) or contradicts another one
  (`FullyAffineLogic`/`FullyLinearLogic`'s `heap_affine_def`) must not be an
  `axiom` (§6's row is for consistent ones): make it a `variable` of a
  `section` (or of the namespace standing for Coq's `Module`) and `include
  name in` before each theorem that uses it. Lean does not apply section
  variables to earlier theorems for you: `rw [haffine_equiv heap_affine_def]`.
  A variable never included gives no warning; `include x` for a whole
  section warns in each theorem that does not use it.
- (Affine) Lean's `repeat t` runs `t` again only on the *first* goal `t`
  leaves; Coq's `repeat` (an `xaffine` that splits `haffine (H₁ \* H₂)`)
  needs `repeat'`.
- (Affine) Coq's `t; [t₁ | t₂ | ]` has no core form (Batteries'
  `SeqFocus` `<;> [ ]` is not in the built Batteries modules): write a small
  `TacticM` helper (`MVarId.apply`, then `setGoals [g₁]; evalTactic …`). Note
  that `MVarId.apply` returns the unassigned metavariables of the elaborated
  term as goals too (`xgc_lemma _ H₂` gives an extra goal for `_`).
- (Affine) Coq's `set (X := hgc) at 3. replace X with (\GC \* \GC)` →
  `rw (occs := .pos [3]) [← hstar_hgc_hgc]`.
- (Affine) `\*+` (`notation:58 Q:59 " \\*+ " H:59`) does not chain:
  Coq's `Q \*+ H₂ \*+ H₃` is `(Q \*+ H₂) \*+ H₃`.
- (Affine) A scoped `XsimplParams HProp` instance (`priority := high`) makes
  `xsimpl` use a chapter's `hgc`/`haffine`; list every field — `{
  inferInstance with hgc := … }` gives an instance `xsimpl` does not
  recognise ("not a goal for xsimpl/xpull"). A `scoped macro_rules` for
  `xaffine`/`xwp` is tried before the library's rules (and falls back to
  them if it fails).
- (Affine) Two opened namespaces declaring one name (`NewTriples.mkstruct`,
  `SLF.LibSepReference.mkstruct`) make it ambiguous; a namespace nested in
  the chapter's (`namespace NewTriples.XGC`) sees its parent's name first.
- (WPgen) A chapter can build its own x-tactics with the library's tokens:
  `local macro "xwp" : tactic => …` inside a `section` is the one used
  there (the newest syntax wins), and the library's comes back after `end`.
  A tactic with a term argument wants `local macro "xfun" ppSpace colGt
  S:term:max : tactic`, or the next line's tactic is read as its argument.
- (WPgen) Lean rejects Coq's non-structural `Fixpoint` (recursing on
  `subst x v t`); keep it as an error block with Lean's termination message
  and rewrite the prose about Coq's fixpoint checker for Lean. In a `def`
  over `Val`/`Trm`, annotate binders that a coercion could type as `Trm`
  (`fun (vf : Val) (vx : Val) => …`).
- (WPsound) A chapter's copy of a library `def` (WPgen's `lookup`, `rem`,
  `isubst`, LibSepReference's) is a different constant that `exact`/`rw`/
  `erw` do not unify with the library's, where Coq's conversion does: Coq's
  `rewrite <- isubst_rem_2` and `applys ctx_disjoint_equiv_app` silently
  use the library's lemma. Prove `lookup x E = LibSepReference.lookup x E`
  (and so on) by induction and restate the lemma, or prove it again, in a
  `coq=-` block.
- (WPsound) `refine himpl_trans_r _ _ _ ?_ ?_` fails (the middle predicate
  cannot be synthesized); `apply himpl_trans_r` then bullets, as Coq's
  `applys himpl_trans_r. { applys wp_app_fun. } { … }`. Coq's
  `2:{ applys wp_seq. }` → `rotate_left; · apply wp_seq`.
- (WPsound) `simp only [wpgen]` leaves `wpgenVar x E` folded: `unfold
  wpgenVar` (a separate `def`, unlike Coq's `match` in the body).
  LibSepVar's `case_var` splits the `if`s of the goal only; after `rw
  [lookup_rem] at K₁ K₂` use `split at K₁` (Coq's `case_var` after
  `rewrite … in *` splits them too).

## 10. Library fixes log

- 2026-12-23 13:46 — `staging/SLF/LibSepReference.lean` (block L108, `xapp_nosubst E`), with `LibSepReference.toml` (passage after 116, deviation 117): the premises of `E` left open by unification now come *before* the goals `xapp_simpl` leaves (`setGoals (side ++ …)`), as TLC's `forwards` (`assert`) puts them — Basic's `xapp triple_rand. { math. }` and `xapp triple_factoimp_aux_zero. { math. } { math. } { … }` need that order; plain `xapp` already did. (SLF.Basic)
- 2026-12-23 13:46 — `staging/SLF/LibSepReference.lean` (block L106, `xapp_try_clear_unit_result`): `intro _` → `intro r; clear r`, so the unused result of a call is dropped from the context as Coq's `intros _` does (Lean's `intro _` kept an `x✝ : Val` in every goal after a call in a sequence). (SLF.Basic)
- 2026-12-23 13:58 — `staging/SLF/LibSepReference.lean` (block L047, the `math` hook): the body is wrapped in `focus` and its steps chained with `<;>`, so that when `dsimp`/`simp` close the goal (`↑1 = ↑1`) `math` stops instead of running on the next goal (Basic's `rewrite facto_init. math. math.` closed both goals at the first `math`); `lia` → `lia +ring`, which normalises products as Coq's `lia` does (`facto i * (i + 1) = (i + 1) * facto i`, needed by the `triple_factoimp_aux` exercises). (SLF.Basic)
- 2026-12-23 14:09 — `staging/SLF/LibSepReference.toml` (deviation 54): the `math` deviation now names `lia +ring` and `focus` (the 13:58 fix). (SLF.Basic)
- 2026-12-23 14:13 — `staging/SLF/LibSepReference.lean` (block L108, `xappApplySpec`): new scoped tactic `xapp_side` (default rule: `fail`); plain `xapp`'s first loop (`solve [eauto with triple]`) now closes a side condition by assumption *or* by `xapp_side` (`closeAll` runs in `TacticM`). A chapter adds ``local macro_rules | `(tactic| xapp_side) => `(tactic| math)`` for Coq's `#[local] Hint Extern 1 (_ >= _) => math : triple` (Arrays' `xapp` on `triple_ptr_add_nonneg`/`triple_alloc` with `n ≥ 0`); without a rule nothing changes. (SLF.Arrays)
- 2026-12-23 16:13 — `staging/SLF/LibSepSimpl.lean` (blocks L025, L026, L029, L035, L042, L051, L057): `have …` and `intro x ⟨a, b⟩` leave the goal wrapped in `Expr.mdata` (`noImplicitLambda`), and `xsimpl`/`xpull`/`xchange`/`hstars_simpl` failed ("cannot find the type of heap predicates") because `XCtx.ofGoal`, `XCtx.himpl?`, `qimpl?` (in `xsimplHandleQimpl` and `xchangeCore`) and `getXGoal` matched the raw target — fixing `XCtx.ofGoal` alone then failed at `xsimplHandleQimpl` ("not a goal for xsimpl/xpull"). New `cleanGoal`/`cleanMainGoal` (instantiate, `cleanupAnnotations`, `replaceTargetDefEq`), called at the entry of `xsimpl`/`xpull` (`xsimplHandleQimpl`), `xchange*` (after `intros`) and `hstars_simpl_start`; the recognisers (`XCtx.ofGoal`, `XCtx.himpl?`, `getXGoal`, `hstarsFlip`, `removeEmptyHeapsHaffine`) read through `cleanupAnnotations`. `have`, `intro x ⟨…⟩` before the heap tactics now work; `obtain`/`rintro` are no longer needed for that. (all SLF chapters)
- 2026-12-23 16:13 — `staging/SLF/LibSepReference.lean` (block L104, `betaMainGoal`): also strips the goal's outer annotations, so every x-tactic that inspects the goal (`xval`, `xlet`, `xseq`, `xif`, `xapp*`, `xfun`, `xtriple_if_needed`, …) sees it without mdata. They already worked after `have` (they go through `goalRhs?`/`refine`/`apply`); this makes it uniform. (all SLF chapters)
- 2026-12-23 16:13 — `staging/SLF/LibSepSimpl.lean` (block L057, `xchangePerform`): the premises of `E` that unification leaves open now come *before* the goals `xchange`'s continuation leaves (`setGoals (side ++ gs)`), for `xchange`, `xchanges`, `xchange_nosimpl`, `xchange <-`/`->` and `xchange E1, E2` (which runs `try xchange E2` on every goal, as Coq's `;`). Coq's order: `xchange_perform` calls TLC's `forwards_nounfold_then` → `build_app_alls` → `app_assert t P cont` = `assert (H : P); [ | cont (t H) ]`, so `P` is the first goal; the course scripts write it first (`Arrays.v`: `xchange (hseg_focus_relative (abs (i-j))). { math. }`, `xchange hseg_last_r. { rew_listx. math. }`; `LibSepReference.v` `wpgen_fun_sound`: `xchange hwand_hpure_l. { (premise) } { applys wp_fun. }`). Scripts changed: `LibSepReference.lean` `wpgen_fun_sound`/`wpgen_fix_sound` (bullets swapped to Coq's order), `Arrays.lean` (6× `xchange E; rotate_right` → `xchange E`), `Arrays.toml` (deviation 63 removed). (SLF.LibSepReference, SLF.Arrays; porters: write the premise bullet first, as Coq does)
- 2026-12-23 16:16 — `staging/SLF/LibSepSimpl.lean` (block L058, `XchangeModifier.ofSyntax`): `xchange -> E` behaved as `xchange <- E` — the modifier's atom sits inside a `token.« -> »` node, so `m.raw[0].getAtomVal` was `""` for both; now reads `m.raw[0][0]`. No finished chapter used `->`. (SLF.LibSepSimpl)
- 2026-12-23 16:16 — `staging/SLF/LibSepMinimal.lean` (block L027, `xsimpl_step`/`xsimpl`): the goal is read through `cleanupAnnotations`, so LibSepMinimal's own `xsimpl` and `xchange` work after `have`. (SLF.LibSepMinimal)
- 2026-12-23 16:19 — `staging/SLF/LibSepReference.lean` (block L108 `xappApplySpec`, block L107 `xapp_simpl`): plain `xapp` on a hypothesis `Hf` from `xfun` (`∀ vx H' Q', PRE H' CODE B POST Q' → Triple (f vx) H' Q'`) left `PRE (?F Q) CODE B POST Q` and `H ==> ?F Q`, on which the next x-tactic fails (`?F Q` on the left). As in Coq, the first loop (`solve [eauto with triple]`) now also closes a side condition by `himpl_refl` (Coq's `#[global] Hint Resolve himpl_refl`), so `?H'` becomes `B ?Q'`, and `xapp_simpl` takes `xapp_simpl_lemma` also for `F ?Q₁ \* (?Q₁ \--* protect Q)` (Coq's `eapply xapp_simpl_lemma`), leaving `PRE H CODE B POST Q`. Repr's `triple_create_counter` (`xapp. xapp. xapp.`) and the `xfun` exercises (`mlength_using_miter`, CPS) need it. No finished chapter used `xapp` on an `xfun` hypothesis. (SLF.Repr)
- 2026-12-23 16:21 — `lean/tools/sfl.py` (`check_axioms`, new `probed_axioms`, constant `AXIOM_LIST`): the axiom probe's `AXIOMS [a,\n b, …]` wraps over lines when the list is long, and `re.search(r'AXIOMS (#?\[.*\]|\?)')` without `re.S` found nothing, so `check` reported "axiom check skipped: module not built" for built modules (LibSepReference 17, Hprop 7, Basic 7, Arrays 31, Records 10, Triples 6, Rules 9, WPsem 15 names; Himpl's 1 fit on a line). Now `re.S` with a non-greedy `.*?`; `check` verifies all of them (0 warnings). Also `check_side`: a `[[deviation]]` whose `coq` is not a Coq block number (1..n) is an error. Tests: `tools/tests/test_lean_integrate.py` (`test_the_axiom_probe_reads_a_wrapped_list`, `test_a_deviation_names_a_coq_block`). (tool)
- 2026-12-23 16:28 — `staging/SLF/LibSepSimpl.lean` (block L046, new `unifyHlaItem` used by `xsimplPickUnifiable`, hence `xsimpl_pick_same`/cancellation): Coq's `xsimpl_pick_unifiable` uses Ltac `unify`, which unfolds every constant (`TransparentState.full`), `Global Opaque` ones included; Lean's `[irreducible]` blocks `isDefEq` at default transparency. Coq's `wp_ref_2` (`applys himpl_trans wp_ref_1. xsimpl.`) is closed only by `xsimpl_cancel_same` unifying `(funloc p => p ~~> v) \--* Q` with `\forall r, (…) \-* Q r` through `qwand`'s definition (the other path, `xsimpl_lr_qwand`, leaves `p ~~> v \* \forall … ==> Q x`). Now: default `isDefEq` first; if it fails, `withTransparency .all`; an item matched only so is rewritten to the right-hand item in the goal (`replaceTargetDefEq`), so the cancel lemma applies at default transparency. Scripts changed: `WPsem.lean` `wp_ref_2` (`unfold qwand; xsimpl` → `xsimpl`), `WPsem.toml` (deviation 63). (SLF.WPsem; all chapters: `xsimpl` may now cancel items equal only up to unfolding `qwand`/`hwand`/…, as Coq's does)
- 2026-12-23 (round 2) — `staging/SLF/LibSepReference.lean` (block L045, `xsimplHookHsingle`), with `LibSepReference.toml` (deviation 52): the hook compared the locations with `isDefEq` under `withReducible`, which assigns a location metavariable, so for a right-hand `?p ~~> v` it picked the first left-hand `l' ~~> v'` and left the false goal `v' = v`. Coq's Ltac pattern `hsingle p ?v'` matches only the same location (an evar matches only itself). Now the comparison runs under `withNewMCtxDepth`, so it assigns nothing; when the right-hand location is a metavariable the hook picks nothing and `xsimpl`'s ordinary cancellation finds the cell whose value unifies too, as in Coq. Rebuilt and checked every SLF module (11 in the manuscripts, 7 in staging): all OK, no script broke. Script changed: Wand's `triple_ref_extended'` (block 81, `typst/lean/slf/wand.typ`) `intro x; xpull; intro p E; xsimpl p; exact E` → `intro x; xsimpl; intro _ E; exact E` (Coq: `intros x. xsimpl. auto.`); its deviation (Coq block 81) is in `lean/deviations/slf/wand.toml`: the side file integration had set aside still gave the old script, so that entry is `superseded` and the one after it, written from this entry, `reconstructed` (PORTING.md §5.10). (SLF.Wand; all chapters) LibSepReference was integrated later that day: the hook is now in `typst/lean/slf/libsepreference.typ`.

# The Lean checking harness, and porting Coq chapters to Lean

This directory checks the Lean code of the Korean Lean edition. It is a
**harness, not a home for book content**. It holds:

- the Lake project (toolchain, dependencies);
- support code that is not book text (`support/`);
- the tools: `tools/sfl.py` extracts, generates, checks and compares;
  `tools/integrate.py` (with `tools/shareport.py`) moves a finished port into
  the manuscripts; `tools/deviations.py` keeps what the manuscripts do not
  hold of a port; `tools/audit.py` checks across chapters; `tools/record.py`
  writes and applies change records;
- the records of changes the manuscripts must receive (`records/`);
- per integrated port, what the manuscripts do not keep of it: where its
  code differs from the Coq chapter and why, its dropped blocks, its notes
  (`deviations/`, §5.10);
- `qctool/`, the command-line tool that QC's QuickChickTool chapter
  presents (a Lake project of its own, with its own README and tests);
- this guide.

The Lean chapter code lives in the manuscripts under `typst/lean/`. Every
port is integrated: `staging/` holds no chapter, only its README (§1).

Toolchain: `leanprover/lean4:v4.37.1` with batteries `v4.37.0`. There is no
Mathlib, and no chapter has needed it so far. `lake` and `elan` are in
`~/.elan/bin`, and the tools add that directory to `PATH` themselves.

## 1. The two phases

| | Phase 1 (staging) | Phase 2 (manuscripts) |
|---|---|---|
| Chapter code lives in | `staging/<VOL>/<Chapter>.lean` (+ `.toml` side file) | `typst/lean/<vol>/<chapter>.typ` (```` ```lean ```` blocks, markers, `parts` of shared chapters) |
| You edit | the staging file | the manuscript |
| Then | `sfl.py check <Module>` | `sfl.py check <Module>` (it extracts the chapter from the manuscript itself) |
| `_gen/` holds | the module rendered from staging | the module rendered from the extraction |
| Who | porting agents, one file each | anyone, after integration |

**Phase 2 is in force for every chapter in a `typst/lean/<vol>/modules.toml`**:
the 24 base chapters, and each port once it is integrated (§5.8). The
manuscript is the only copy of the code. Edit it, then:

```sh
python3 lean/tools/sfl.py extract LF.Rel --out /tmp/x  # optional: see the blocks as the harness reads them
python3 lean/tools/sfl.py check LF.Rel                 # extract + render + compile + every check
python3 lean/tools/sfl.py build LF.Rel                 # .olean for importers, axiom check
```

`extract` compiles the volume with `typst eval` and queries, in reading order,
the ```` ```lean ```` blocks and the markers of `typst/lib/check.typ` (§3). It
gives the same block list a staging file gives, so `render`, `check` and the
lock work unchanged.

**Phase 1 remains the way to add a chapter.** Every chapter ported so far is
integrated (the last, QC's QuickChickTool, on 2026-12-23), so `staging/` is
empty but for its README; a new port starts there as
`staging/<VOL>/<Chapter>.lean` (+ `.toml`), the porter creating the volume's
directory (Git keeps no empty directory, and the tools need none). A staging
file wins over the manuscripts, so a chapter is never read from both.
Porting agents work exactly as before (§5.1–§5.7). Integration (§5.8) moves
a finished port into the manuscripts and deletes its staging files; what the
manuscripts do not keep of them (the deviations from the Coq chapter and
their reasons, the dropped blocks, the notes) it writes into the chapter's
record in `deviations/` (§5.10), the only copy the repository keeps.

**The two phases import each other.** An integrated chapter may import a
port still in staging, and a port may import an integrated chapter: each
module is rendered from wherever its chapter is, and Lake builds them alike.
SLF relied on it while it was integrated in two rounds: its first chapters
imported `SLF.LibSepReference` and the other library modules from staging,
and the ports left in staging imported integrated chapters (`SLF.Repr`,
`SLF.Wand`).

**`tools/sf_typst.py` can no longer write into `typst/`.** It regenerates
manuscripts from the Verso pages, which would overwrite every change made in
`typst/` since. It now requires `--out DIR` outside `typst/` and refuses
otherwise. The Verso edition (the manuscripts, whose Lean volumes were at
v4.34.0, and their tooling) has been removed; it remains in the git history
(commit `88771b8`, the manuscripts under `books/`), and without it the
converter has nothing to read.

## 2. Layout, dependencies, building

```
lean/
  lean-toolchain, lakefile.toml, lake-manifest.json
  support/             SFLCompat (sf_recall, sf_expect_failure_in, sf_experiment),
                       LF/CustomTactics, PLF/StlcCommon, PLF/AttributeDecls
  staging/<VOL>/       ports not integrated yet (<Chapter>.lean + <Chapter>.toml)
  base.lock.json       blank sites and locked warnings, per chapter
  records/             change records for the manuscripts (+ their inputs)
  deviations/<vol>/<chapter>.toml
                       per integrated port, what the manuscripts do not keep
                       of it (§5.10); <vol>/<chapter> is the Coq chapter's
  tools/sfl.py, tools/integrate.py, tools/shareport.py, tools/record.py,
  tools/typblocks.py, tools/deviations.py, tools/audit.py
  qctool/              qctool, the command-line tool that QC's QuickChickTool
                       chapter presents: a Lake project of its own (MIT;
                       qctool/README.md, `cd lean/qctool && lake test`)
  _gen/  .lake/        generated / build output (git-ignored)
typst/lean/<vol>/modules.toml   a volume's chapters with code, in reading order
```

- **Libraries.** `SFLCompat`, `LF`, `PLF`, `VFA`, `QC`, `SECF` and
  `SLF` are Lake libraries over `_gen/`, with globs `LF.+` and so on. Module `LF.Maps` is
  `_gen/LF/Maps.lean`, rendered from `typst/lean/lf/maps.typ` (or from
  `staging/LF/Maps.lean` while it is staged). Add a library to
  `lakefile.toml` when a new volume starts.
- **`modules.toml`.** One per Lean volume. `[chapters.<Name>]` gives a
  chapter with code: `file`, `imports`, `axioms` (ports), and `ported-from`
  (the Coq chapter, for ported chapters; the license chapter lists these
  under MIT), or `upstream` (the volume of Software Foundations in Lean a
  base chapter was translated from, `lf`, `hl` or `ts`; the license chapter
  lists these under Apache-2.0; a chapter with both keys is listed under
  both). `[prose.<Name>]` gives a chapter without code (`file`, and
  `ported-from` or `upstream`); the harness does not read it. The module is
  `<VOL>.<Name>`. `integrate.py` writes these entries.
- **Base.** The 24 chapters the Lean edition translated from upstream's
  three volumes (LF, Hoare Logic, Type Systems), in upstream's *student*
  variant (exercise blanks in place, no solutions), upgraded to v4.37.1;
  since 2026-12-23 they sit in the original series' volumes, LF and PLF
  (§5.9). A port reuses them by importing them, for example
  `--@ import LF.IndProp PLF.Stlc`. Chapters import modules, never copy
  definitions out of them.
- **Volumes for ports.**
  - A Coq chapter goes to the Lean volume of its Coq volume's id, in its
    own library: LF to `LF`, PLF to `PLF`, and VFA, SLF, QC and SECF each
    to theirs (`typst/lean/vfa/`, `typst/lean/qc/`, `typst/lean/slf/`,
    `typst/lean/secf/`). The edition's volumes are the original series',
    in its order and with its numbers: 1 LF, 2 PLF, 3 VFA, 4 QC, 5 VC,
    6 SLF, 7 SECF (`typst/lean/main.typ`). Volume 5 (`typst/lean/vc/`) is
    a notice: VC is not ported (no counterpart of VST exists for Lean), and
    its one chapter says what the volume is and where to read it. It has no
    Lean code and no `modules.toml`, so the harness does not read it.
  - **Dependencies.** Batteries, and Plausible for QC (both pinned in
    `lake-manifest.json`; Plausible's tag follows the Lean release,
    `v4.37.0` for Lean 4.37.1).
- **What the base provides.**
  - `LF.Typeclasses` has `TotalMap`/`PartialMap`; Lean's LF has no Maps
    chapter.
  - `LF.Automation` has the regexp development.
  - `LF.Imp` has Imp (`Com`, `EvalR`, `imp {…}`, capitalised variables,
    `whileDo`).
  - `PLF.Stlc`, `PLF.StlcProp`, `PLF.MoreStlc`, `PLF.Sub`, `PLF.References`
    and `PLF.Types` each have their own `Tm` in their own namespace.
  - Any LF and PLF modules can be imported together without clashes.

**Building.**

```sh
python3 lean/tools/sfl.py build LF PLF       # once, sequentially: the base and the LF and PLF ports
python3 lean/tools/sfl.py check LF.Maps      # compile + all checks for one chapter
python3 lean/tools/sfl.py build LF.Maps      # write LF.Maps' .olean (needed by importers, axiom check)
```

**Parallel work.** This was tested: two `lake build`s of different new modules
run concurrently and both succeed.

- Build the base once before agents start. Never edit a base chapter or
  `support/` while others are working.
- Each agent edits only its own staging files. `check M` and `gen M` parse
  and regenerate only `M` (plus `support/`); `build M` also the staged
  chapters `M` imports; `_gen` writes are atomic. Another agent's broken file
  never stops you.
- Iterate with `check`. It runs `lake env lean`, writes no `.olean`, and never
  builds another agent's module.
- Run `build <own module>` to make your module importable and to run the axiom
  check. Never run a bare `build`, `build LF` and so on while others work: it
  builds their half-finished modules.
- Import only finished ports (built and checked). When chapter B needs chapter
  A, the agent doing B waits for A or takes over both.

## 3. Chapter source format, and code that does not compile as written

A staging file is a list of blocks. Marker lines start with `--@`:

```
--@ chapter LF.Rel
--@ coq lf/rel.typ                  (ports: the Coq chapter, under typst/coq/)
--@ import LF.IndProp               (modules; SFLCompat is always imported, with or without this line)
--@ axioms Foo.bar                  (ports: axioms the chapter may declare)
--@ block L001 coq=1
…Lean code, exactly as the book shows it…
--@ block L002 error coq=2
…code Lean must reject…
--@ output O001 of=L002 severity=error
…the message, exactly as the book shows it…
--@ drop D001 coq=3 reason="Coq `Require Export` chatter; Lean imports are not shown"
```

`sfl.py gen` renders each file into `_gen/<VOL>/<Chapter>.lean` line for line.
A diagnostic at line N of the module is therefore about line N of the staging
file.

| Attribute | Rendered as | Meaning (upstream Verso flag) |
|---|---|---|
| *(none)* | code | normal block |
| `expect="…"` | (with `error`) `sf_expect_failure_in?` | a message of the block must contain the substring |
| `hidden` | code | in the student file, not shown (`-show`); key `H…` |
| `error` | `sf_expect_failure_in` (with an output attached: `sf_expect_failure_in?`, whose messages become infos) | Lean must reject it (`+error`); the block leaves no trace |
| `experiment` | `sf_experiment` | runs but leaves no trace (`-keep`) |
| `recall`, `recall-strict`, `recall-statement`, `recall-source` | `sf_recall …` | restatement of a library declaration, checked against it |
| `display` | commented out | shown as a ```` ```lean ```` block, not compiled (goal displays) |
| `unsaved` | code | shown (quiz solution, `:::ignore`) but not in upstream's student file |
| `name=…`, `exercise=…`, `in=…` | — | informational (Verso output name, exercise, enclosing directive) |
| `coq=N`, `coq=4,5`, `coq=7-9`, `coq=-` | — | ports: the Coq block(s) this block stands for; `-` = added (needs `reason="…"`) |
| `blanks=N` + `reason="…"` | — | ports: a deliberate blank-count difference (§5.3) |
| `allow-warning="a\|b"` | — | ports: warnings this block may produce, `\|`-separated substrings (justify them in the report) |

An output belongs to the block right before it, and `of=` names that block.
The text is compared with the messages Lean reports in that block, with
whitespace normalised and `?m.N`/`?u.N` numbering ignored.

**How the manuscripts mark Lean code** (`typst/lean/**/*.typ`; the markers
are in `typst/lib/check.typ` and render nothing):

| In the manuscript | Extracted as |
|---|---|
| ```` ```lean ```` | a block, compiled as it stands |
| `#code-role("error")[```lean …```]`, also `expect: "…"` | `error` (`expect="…"`) |
| `#code-role("experiment" \| "recall" \| "recall-strict" \| "recall-statement" \| "recall-source" \| "display" \| "unsaved")[…]` | that attribute |
| `#hidden-code(```lean …```)` | a `hidden` block (renders nothing) |
| `#output(severity: "…", ```…```)` | an output of the block before it |
| `#display(…)`, plain fences, ```` ```bnf ```` | nothing: prose |

In a shared chapter, a side's `parts` hold the same forms
(`"name": code-role("error")[```lean …```]`); query order is reading order.
The 24 base chapters carry 133 roles (error 67, experiment 5, recall 21,
recall-statement 2, display 5, unsaved 33) and 15 hidden blocks.

Not carried by the manuscripts: `coq=`, `name=`, `exercise=`, `in=`,
`blanks=` and `allow-warning=`. Once a chapter is in the manuscripts, its
blank sites and accepted warnings are in `base.lock.json` (integration runs
`sfl.py lock`), and `check` compares against the lock as it does for the
base. What a port said with them, with `reason=` and with its `--@ drop`
lines, is in the chapter's record (§5.10), keyed by the block as `extract`
numbers it.

## 4. Base chapters and the v4.37.1 upgrade

The base was produced from upstream's own machinery. The Verso book was
traversed in the student variant, which turns `solution!` into `sorry` and
`-- SOLUTION … -- END SOLUTION` into `--  여기를 채우세요`. Each block was
saved as upstream's student file would have it.

`base.lock.json` records, per chapter in the manuscripts (base chapters and
integrated ports):

- the blank sites of each block;
- the warnings upstream's student code produces at v4.37.1. These are
  unused-variable warnings in proofs whose solution is elided, and one
  ambiguous-namespace warning. Upstream has them at v4.34.0 too.

`check` fails on:

- a changed blank count;
- any warning that is not locked.

Rerun `sfl.py lock <Module>` only deliberately.

The upgrade is in `records/upgrade-v4.37.1.jsonl` (§7). It has been applied
to `typst/lean/` (18 code, 6 output and 2 prose entries); the manuscripts
then gave 24/24 chapters OK in `check` and 85 build jobs OK, and the 24 base
staging files were deleted.

## 5. Porting a Coq chapter

### 5.1 Procedure

1. Run `python3 lean/tools/sfl.py coq lf/rel.typ --tokens`. It numbers the
   chapter's Coq blocks as `coq=` refers to them.
   - `code` blocks are `#linked`; `display` blocks are plain fences. Both are
     numbered, so `coq=N` is *not* the manuscript's `#linked(N)` number.
   - `+` marks a block with no prose before it.
   - The list ends with the inline code of the prose (token candidates).
2. Create `staging/<VOL>/<Chapter>.lean` with the header (§3) and
   `staging/<VOL>/<Chapter>.toml` (§5.6).
3. Write the Lean blocks in Coq order, each with `coq=`.
   - Number keys `L001`, `L002`, … in order. Ports have no hidden blocks
     unless unavoidable, because every block should be shown.
   - Several Lean blocks may stand for one Coq block, and one Lean block for
     several adjacent Coq blocks.
   - A Lean block may not span prose. The checker rejects `coq=4,5` when prose
     separates Coq blocks 4 and 5, because each stretch of code between prose
     becomes one `part` of the shared chapter.
   - Every Coq block is accounted for: by a Lean block, by `coq=` of a merged
     block, or by a `--@ drop … reason="…"`. A dropped block that holds Coq
     blanks needs `blanks-to=<key>`, the Lean block that has them now.
   - A declaration may run over several consecutive blocks when the Coq text
     splits it with prose (statement / hint / `Proof. … Admitted.`): the
     statement block ends with `:= by`, the next block holds `  sorry`. The
     checker treats such a run as one declaration. `error`, `experiment`
     and `recall` blocks cannot be split this way (they are wrapped).
   - An added block (`coq=-`) belongs to the part of the Coq block before it,
     or to the first part when it opens the chapter (namespace, `open`). The
     closing `end` may stand for the final Coq timestamp block
     (`(* 2026-… *)`) with a reason, or be added; otherwise drop the
     timestamp with `reason="timestamp"`.
4. Run `sfl.py check <Module>` until it passes, then `sfl.py build <Module>`
   and `check` again (axiom check).
5. Do the exercise sanity check (§5.5).

### 5.2 Writing the Lean code

- **v4.37.1 idioms, upstream style.** Follow upstream's `STYLE-CODE.md`
  (in the Software Foundations in Lean repository).
  - Always `:= by …`.
  - `cases … with`/`induction … with`, with `| ctor … =>` alternatives on
    their own unindented lines.
  - Arguments and named hypotheses go before the colon.
  - Every declaration binder carries its type (`(n : Nat)`, `{α : Type}`);
    `fun` binders may stay bare where upstream leaves them bare.
  - Naming: `snake_case` theorems, `PascalCase` types and `Prop`s,
    `camelCase` functions. Operations go in the type's namespace
    (`TotalMap.update`).
  - `example` for throwaway statements.
  - Exception: where the chapter's subject is the shape of statements or
    proof terms (IndPrinciples, ProofObjects-like sections), keep `∀` in the
    statement and write term-mode proofs as the text needs.
  - `@[simp]` on theorems, never on definitions. No `abbrev` for functions;
    `abbrev` *is* right for a type synonym that must stay interchangeable
    with its definition (`abbrev PartialMap α := TotalMap (Option α)`;
    with `def`, `rw` across it fails), as upstream's Hoare Logic and Type
    Systems do.
- **Tactic budget.**
  - A port's place in its Lean volume is its Coq position: after the Lean
    counterpart of the Coq chapter before it (Maps after IndProp, Rel after
    IndPrinciples after ProofObjects; ImpCEvalFun after Imp). Use only
    tactics introduced by the Lean chapters before that place, per upstream's
    table:
    `lia` from Automation on, `decide` from Typeclasses on, `simp_all` and
    `fun_induction` from Slang on, `apply_rules` from Hoare on.
  - No `omega`, `grind` or `aesop` in LF and PLF. Plumbing upstream uses
    without listing it (`rcases`, `split at`, `first`, `done`, `try`) is
    fine; say in the report which unlisted tactics you used.
  - Later volumes (VFA, SLF, …) may use any core or batteries tactic. Pick the
    one closest to the Coq text.
  - Exception: the automation chapters (LF.Auto, LF.AltAuto) are about proof
    automation. Where the Coq chapter uses `auto`, `eauto`, `Hint`, `Ltac` or
    `match goal`, they use `solve_by_elim`, `grind`, `exact?`, `apply_rules`,
    `repeat'`/`first`, and tactics the chapter writes with `macro`/`elab`.
    The prose introduces each one.
- **Available at v4.37.1** (core unless noted). Verified by running.

  | Kind | Names |
  |---|---|
  | Arithmetic and automation | `lia`, `omega`, `decide`, `native_decide`, `simp`, `simp_all`, `grind`, `solve_by_elim`, `apply_rules`, `apply_assumption`, `exact?` |
  | Hypotheses and goals | `rcases`/`obtain`/`rintro`, `subst_vars`, `injections`, `and_intros`, `exists`, `exfalso`, `nofun`, `congr`, `ac_rfl` |
  | Induction, cases, control | `fun_induction`, `split`, `by_cases`, `generalize`, `iterate`, `first`, `fail_if_success` |
  | Batteries only | `<;> [t₁; t₂]`, `split_ands`, `by_contra`, `absurd`, `eapply`, `on_goal`/`pick_goal`/`swap`, `trans` |
  | Missing (Mathlib only) | `tauto`, `aesop`, `intuition`, `cc`, `congruence`, `convert`, `set`, `use`, `ring`, `linarith`, `split_ifs`, `push_neg`; also Ltac's `match goal` |

  Replace a missing tactic with `macro`/`syntax`+`macro_rules`, and use `elab`
  when a pattern must bind.
- **v4.37.1 traps.**
  - `Decidable` is a one-field class (`decide`, `reflects_decide`). `isTrue`
    and `isFalse` are match patterns, not constructors.
  - `constructor` warns when a later constructor also matches. Name the
    constructor instead, or use `constructor!` for the first match.
  - `inductive … :=` is deprecated: use `where`.
  - `Lean.levelZero` → `Lean.Level.zero`.
  - `List.Chain` is gone (`List.IsChain`).
  - `Nat.lt_iff_le_not_le` → `Nat.lt_iff_le_and_not_ge`.
  - `cases` on an inductive family with non-variable indices may fail.
    Generalise the index first: `generalize h : idx = v at H`.
  - `induction` refuses mutual inductives. Write a non-mutual eliminator
    (`motive_1 := True`) and use `induction t using T.ind'`.
  - `namespace Sort` is a syntax error (`Sort` is a keyword); use `«Sort»`.
  - `register_label_attr`/`register_simp_attr` attributes cannot be used in
    the file that declares them. Put them in `support/`, like
    `PLF/AttributeDecls`.
  - `if_pos`/`if_neg` are deprecated: case on the condition with `split`
    (or use `ite_eq_left`/`ite_eq_right`, or `bif` with
    `Bool.cond_true`/`Bool.cond_false`); bare `cond_true` is deprecated for
    `Bool.cond_true`.
  - A Coq inductive parameter that varies between constructors (`x` in
    `clos_refl_trans_1n`) must become an index.
  - A `scoped notation` declared inside a nested namespace is gone after that
    namespace's `end`; declare it in the namespace readers will `open`.
  - Opening a port namespace can clash with core names: after
    `open VFA.Sort`, `insert` is core's `Insert.insert`, and after
    `open VFA.Multiset`, `singleton` is `Singleton.singleton` (no error;
    the wrong function). Write `VFA.Sort.insert`, `VFA.Multiset.singleton`
    (also in `unfold`/`simp only`), and say so in the prose where a reader
    meets it. `VFA.Sort.sort` does not clash. `Equivalence` does.
  - `<{ … }>` term syntax cannot be a `match` pattern; match on `.ctor …`.
  - The equation lemma of a wildcard arm carries side conditions
    (`f.eq_2 : ∀ x, (x = T.a → False) → f x = none`), so `rw [f] at h`
    leaves goals; use `simp only [f] at h`.
  - In a `macro` quotation, a label name (`apply_rules using L`) is broken by
    hygiene; use `set_option hygiene false in` or `$(mkIdent `L)`.
  - `solve_by_elim`'s default `maxDepth := 6` counts all applications; a rule
    with three premises can exceed it. Use `apply_rules` or `(maxDepth := 8)`.
  - In `cases … with | c x => tac` (and `induction … with`), `tac` must close
    the goal; to leave named cases open use `rcases h : e with …`, or
    `case'`.
  - `dif_pos` is deprecated too (`dite_eq_left`); `simp only [h]` leaves
    `if True then …`: add `↓reduceIte`.
  - Precedence differs from Coq: `::` (67) binds tighter than `++` (65), so
    `5 :: 6 :: a ++ b` is `(5 :: 6 :: a) ++ b`.
  - `lia` understands `decide (a > b) = true` but not `Nat.blt b a = true`;
    state comparisons as `Prop`s.
  - No `change t with u` (change the whole goal), no `#print prefix`, no
    `Search` (point readers to `exact?`/`apply?` and the docs).
  - A `def` whose type is a `Prop` (a proof) triggers `linter.defProp`; use
    `theorem` (also for a blank: `theorem t : P := by sorry`).
  - `inductive.autoPromoteIndices` (default true) turns uniform indices into
    parameters and so changes the recursor; set it `false` where the text
    contrasts the two.
  - `induction` refuses nested inductives as well as mutual ones.
  - `induction … using r with | name …`: the case names are `r`'s binder
    names, so name the minor premises; `exact T.rec` needs `@T.rec`.
  - Recursors put every induction hypothesis after all fields, and the
    `motive` of a `Prop` family is dependent (`Even.rec`); `apply Nat.rec`
    gives `Nat.zero`/`n.succ` goals, `induction` uses `Nat.recAux` (`0`,
    `n + 1`).
  - Error messages print full names (`IndPrinciples.TTree`), `#check`
    output short ones: the chapter namespace shows in the book's outputs.
  - A constructor named by a keyword is written `| «name» …` in
    `induction … with` (and `cases … with`).
  - Defining `not`/`true`/`and` (and the like) inside a namespace shadows the
    root names there; write patterns dotted (`.true`), or qualify.
  - A Coq inductive in `Type` whose inhabitants the chapter states with
    `Theorem` is ported to `Prop`.
  - PLF's assertion notation (Hoare): `{{ wp c Q }}` parses as `wp c (Q st)`; write
    `{{ fun st => wp c Q st }}`.
  - VFA's `lia` is a front end to `grind` and proves more than Coq's `lia`;
    an exercise that Coq leaves to reasoning by hand must not collapse to
    one `lia` by accident (§5.5).
  - In exercise skeletons, use `bdestruct h : p` (a named hypothesis), so
    the student's proof does not depend on generated names.
  - Definitions by well-founded recursion are irreducible: unfold them with
    `simp [f]` or `rw [f.eq_def]`, not `rfl`/`unfold`. A decreasing proof
    that depends on a blank makes `#eval` refuse the function: show the
    output with a structural helper, or run it with `#eval!` and say in the
    prose why (VFA.Color's `color`).
  - `rfl`/`decide` on goals with free variables may time out instead of
    failing.
  - The unused-variable linter ignores uses inside `decreasing_by`: a
    `match h : …` hypothesis used only there is flagged. Name it `_h`, or
    `allow-warning` it where the text names it `h`.
  - `simp only [f]` turns a `let (a, b) := …` in `f` into projections
    (`(…).1`); state lemmas about it with projections.
  - Coq `Check t : T` with implicit arguments becomes
    `example : T := by exact t` (`example : T := t` may not elaborate them).
  - A constructor whose first explicit argument has its own type is printed
    with dot notation (`t.cons x`); add `attribute [pp_nodot]` to keep the
    book's outputs readable.
  - `sf_recall` checks meaning, not text: it compares the restatement with
    the original up to definitional equality (a theorem by its statement),
    so a restatement spelled differently from the library still passes;
    the reader sees your spelling. `sf_recall_source` (`recall-source`)
    compares the source text and fails on core declarations that have doc
    comments; use `recall` for those.
  - Library lemmas a port must prove (core lacks them, the Coq chapter only
    uses them): a shown block (`coq=-`, `reason="…"`) before the first use,
    with a proof, not a blank. Only when showing it would mislead, a
    `hidden-code` block in the chapter. A lemma several chapters of a volume
    need goes in the volume's first chapter, or in `lean/support/<VOL>/`
    (not book text; add it to `lakefile.toml`).
  - Notations and parsing:
    - `st =[ c ]=> st'` takes a following `→` into its right-hand side:
      write `(st =[ c ]=> st') → …`.
    - `try a <;> b` is `try (a <;> b)`; write `(try a) <;> b` for the other.
    - `public` and other names that became keywords are `«public»` in match
      arms; `&"kw"` cannot start an `imp_com` (ImpParser).
    - A relation with its own notation (SECF's `L ⊢a- a ∈ l`,
      `L ;; pc ⊢ni- c`): open a `section`, declare the notation
      `set_option hygiene false in local notation …` so the constructors can
      use it, then the `inductive`, `end`, and the same notation again as
      `scoped notation` for the chapter's readers and importers. A notation
      of several places that `notation` cannot express (SECF's
      `st =[ c ]=> st', bs`) is a `scoped syntax` before the `section`, a
      `local macro_rules` under `set_option hygiene false in` inside it, and
      the same `scoped macro_rules` after `end` (StaticIFC's `CfEvalR`).
    - A chapter-local `Com` (StaticIFC's `Output.Com`, with an `output`
      command) does not get LF.Imp's `imp {…}` syntax for free: add the new
      command as a `scoped syntax … : imp_com`, give a `scoped macro_rules`
      for `imp { $s }` that builds the local constructors (reusing
      `Imp.Elab`'s helpers), and re-attach LF.Imp's unexpanders to the local
      constructors (`attribute [app_unexpander Com.skip] unexpandComSkip`, …)
      plus one for the new constructor, so outputs print as `imp {…}`.
    - A command (`#check`) cannot stand inside a proof: a Coq `Check` given as
      a hint mid-proof moves after the declaration.
    - Inside syntax brackets that turn capitalised identifiers into string
      literals (SpecCT's `exp {…}`/`com {…}`, like LF.Imp's `imp {…}`), `s["W"]`
      and `s[W]` are different terms to `omega`/`simp`: restate the
      hypothesis in the form the goal uses (`have : s[W] < 2 := hlt`).
    - In a `com {…}` pattern an unused variable cannot be written `_x`; use
      the constructor pattern instead (`.aLoad y _ i`).
    - Core operators (`>>=`, `>>`) can be read differently inside a namespace
      by `scoped macro_rules` (SpecCT's interpreter monad).
  - Tactics:
    - `rw … at h` may close the main goal by `rfl`, which changes how many
      bullets follow.
    - `repeat t` stops only when `t` fails: `repeat skip` never ends.
    - `solve_by_elim` counts each `intro` toward its depth: `intros` first.
    - Inside `first`, a failing `obtain … := ‹…›` leaves an error and
      "succeeds" with `sorry`, so `repeat' first | …` loops; use `cases ‹…›`.
    - A hole that only a `by rfl` argument fixes cannot be left to
      `refine ⟨_, …⟩`; give the term at once
      (`exact ⟨_, _, _, h (by rfl)⟩`).
    - `rcases`/`obtain` patterns count a constructor's implicit fields,
      `cases … with` arms only its explicit ones.
    - With `induction … generalizing`, the induction hypothesis takes its
      premises in local-context order; hypotheses from `generalize … at`
      come last.
    - `cases inst with | isTrue h => …` on a `Decidable` leaves a `match` in
      the goal; `simp only []` reduces it.
    - `rw [TotalMap.getElem_mk]` fails by structure eta; use `simp only`.
    - Side conditions between a string literal and an `abbrev` variable
      (`"X" ≠ Y`) are closed by `simp +decide`.
    - VFA: `lia` proves `Int64` order comparisons, not equalities or
      disequalities (rewrite with `Int64.toInt_inj` first); `apply`/
      `assumption` with metavariables can time out on `Int64` comparisons
      (use `solve_by_elim`).
  - Definitions:
    - Mutually recursive `Prop`-valued definitions (Norm's `St`/`Sv`) are
      accepted by well-founded recursion and are irreducible, like any such
      definition.
    - A wildcard arm that no case reaches is an error ("Wildcard alternative
      is not needed"): write the blank as a line `--  여기를 채우세요`.
    - `let x := …` before a `foldl` whose function uses `x` may be computed
      again at every step after specialisation; make `x` an argument.
  - Outputs:
    - Trace messages at one syntax position come as one output.
    - An output that contains source positions cannot be pinned; give the
      block `expect="…"` instead.
    - `check` accepts an info `#check` with no output block, and an error
      block with neither output nor `expect=`. Pin an output wherever the
      book shows a stuck goal. `check --messages` shows what Lean says in
      each error block (it compiles a copy in which `sf_expect_failure_in`
      reports what it catches).
  - Plausible (QC):
    - List, Array, Option and Prod have dedicated `SampleableExt`
      instances built from their elements' instances, so a local
      `Arbitrary (List Nat)` is ignored by `#test`; give the local
      `SampleableExt` instance itself (`SampleableExt.selfContained` over
      your generator).
    - A `Prop` named by `def` or `abbrev` is not `Testable`: `#test` and
      `Testable.check` do not look behind the name for its `∀`; write the
      proposition itself (QC's Introduction names `RemoveP` and tests the
      statement).
    - The `plausible` tactic closes the goal with `sorry` when it finds no
      counter-example, so the block gets the `sorry` warning; use it only
      where the text shows it (with the warning allowed), or use `#test`.
    - Derived (or fuel-sized) recursive generators do not finish at the
      default `maxSize` 100; give `maxSize := 7` (QuickChick's default) and
      never `#sample` them.
  - When a core or Std lemma makes an exercise immediate, keep the
    statement and do not name the lemma in hints (§5.5).
- **Coq → Lean equivalents.**

  | Coq | Lean |
  |---|---|
  | `Module X … End X` | `namespace X … end X` |
  | `Parameter`/`Axiom` | `axiom` (list it in `--@ axioms`) |
  | `Fixpoint` with `{measure}` | `termination_by`/`decreasing_by` |
  | `Fail …` | an `error` block |
  | `Check t : T` | `example : T := t` or `#check (t : T)` |
  | `Print`/`Compute`/`Eval` | `#print`/`#eval`/`#reduce` |
  | `Search` | no command; say so in the prose note |
  | `Abort` | an unfinished `error` block (upstream convention) |
  | `Hint Constructors`+`auto` | `solve_by_elim [ctors]` |
  | `Check T_ind.` | `#check @T.rec` + `--@ output` |
  | `Print T_ind.` / `Print T.` | `#print T.rec` / `#print T` |
  | `inversion` | `cases`, or `inversion` from `LF.CustomTactics` |

- **Names.**
  - Keep the Coq name when it fits Lean's conventions; otherwise rename per
    the conventions and add a token (§5.6).
  - Do not redefine what core or the base already provides, unless the Coq
    chapter defines it in the text. In that case define it in the chapter's
    namespace, as the Coq chapter does, even if the base has an equivalent
    (Rel's `clos_refl_trans` beside IndProp's `ReflTransGen`). `recall`
    blocks are for restating *library* declarations, not base chapters.
  - Wrap each port chapter in a namespace named after the chapter (or after
    its types), so ports never clash with each other. A port that builds on
    a base language nests inside that language's namespace
    (`namespace Stlc.Typechecking`, `namespace StlcExtended.Typechecking`):
    `open Stlc` from outside is ambiguous with `PLF.Smallstep`'s root `Tm`,
    `Step`, `IsValue`. "Importable together" (§2) means no declaration
    clashes, not that every `open` is unambiguous.
  - Tactics and syntax a chapter defines are `scoped` (`scoped macro …`);
    a plain `syntax`/`macro` makes its keyword (`analyze`, …) leak into every
    importer. Tactics a whole volume shares live in its first chapter and
    later chapters `open scoped` it (`open scoped VFA.Perm` for `bdestruct`,
    `inv`). Likewise a scoped tactic of an imported chapter is reused with
    `open scoped`, without opening the chapter's names (SLF.Wand's
    `open scoped SLF.Repr` for `case_if`).
  - A chapter that re-defines library names, as the Coq chapter's modules
    do, opens the library `hiding` them (`open SLF.LibSepReference hiding
    hforall … qwand_specialize` in SLF.Wand): an `open` does not shadow an
    earlier `open` as Coq's later `Import` does, and two opened namespaces
    with the same name make every use ambiguous. A section where the Coq
    text uses the library's copy again re-opens those names explicitly
    (`open SLF.LibSepReference (qwand qwand_cancel …)` in Wand's
    `QwandEquiv`).
  - `exercise=` takes the Coq exercise name; renames go in `[exercises]`.
- **Comments in code are Korean.** Reuse the Korean Coq manuscript's comment
  text where it carries over. Follow `translation-guide-lean.md` and
  `glossary.md` for terms.

### 5.3 The exercise-blank rule

Wherever the Coq chapter leaves a blank, the Lean block leaves a blank in
upstream's student-visible form. **Never write a solution into the repository,
not even in a comment.** Everything the Coq text proves in full is proved in
full in Lean. Later text must compile against the blanks, which it does
because a blank is `sorry`.

| Coq student form | Lean student form |
|---|---|
| proof: `Proof. (* 여기를 채우세요 *) Admitted.` | `:= by` + newline + `  sorry` |
| proof hole mid-proof: `admit.` | `sorry` at that point |
| definition body: `(* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.` / `Definition f … . (* FILL IN HERE *) Admitted.` | `def f … := sorry` |
| test of an exercise definition: `Example test : f 3 = 5. (* FILL IN HERE *) Admitted.` | `example : f 3 = 5 := by` + `  sorry` (upstream puts such tests under `solution!`) |
| constructors of an `Inductive` left to the student: `Inductive R : … := (* FILL IN HERE *) .` | `inductive R : … where` + `--  여기를 채우세요` (Lean accepts an `inductive` with no constructors) |
| "state and prove" / free-form `(* FILL IN HERE *)` between declarations | a line `--  여기를 채우세요` |
| blank inside a `match` arm / term | `sorry` in that position |
| automation prefix + one blank for the rest: `induction H; try (… auto). (* 여기를 채우세요 *) Admitted.` | `induction h with (pre-tactic)` + `\| _ => sorry` (an unused `\| _ => sorry` is accepted silently: sanity-check that some case reaches it) |
| some cases given, the rest left: given cases + `(* 여기를 채우세요 *)` | the given alternatives + a `--  여기를 채우세요` line where the cases go + a final `\| _ => sorry` if Lean needs the match closed (count both, declare with `blanks=`) |
| `\| _ ⇒ None (* 이 줄을 지우세요 *)` (catch-all the student deletes) | keep the wildcard arm with the same comment; once all cases are filled, Lean reports it redundant, as the comment says |
| tactics before the blank (`induction S; simpl. (* 여기를 채우세요 *)`) | keep them as a pre-tactic: `induction s with (simp only [f])` + the alternatives' `sorry`s |
| blank after `induction … as [|n IH]` (one Coq blank for all subgoals) | `induction … with` + one `sorry` per alternative, declared `blanks=N reason="one per alternative"` |
| informal-proof blank in a display fence (`(* 여기를 채우세요 *)` in plain text) | a compiled block holding only `--  여기를 채우세요` (display blocks count 0 blanks) |
| `Definition manual_grade_for_x : option (nat*string) := None.` | omit the line (with its "다음 줄은 수정하지 마세요" comment and the `☐`); if the Coq block holds nothing else, `--@ drop … reason="grading scaffold"` |
| a display fence holding only comments | an ordinary block with the same comments (not `display`, which is for goal displays) |
| a Prop-valued blank (`Definition foo_ind_principle : Prop := …` / a principle to state) | `theorem … := by sorry`, or `def … : Prop := sorry` when the blank *is* the proposition |

Coq **display** blocks (plain fences): if Lean can print or check the same
thing, port them as compiled blocks (`#check`/`#print` + output, or
`recall`); if they are schematic (principle shapes, informal rules), use a
`display` block; if they are Coq-only syntax, drop them and rewrite the prose.
An `error` block without an output should carry `expect="…"` (a substring of
the expected message), so that it cannot fail for the wrong reason.

The blank comment is exactly `--  여기를 채우세요` (two spaces), as upstream's
`--  FILL IN HERE` is in the Korean edition. Write `sorry` only as a blank.

**Check.** `check` counts blank sites per group of corresponding blocks. A
blank site is a `sorry` token outside comments and strings, or a
`--  여기를 채우세요` line. The Coq count is the number of
`(* 여기를 채우세요 *)`/`(* FILL IN HERE *)`/`_여러분의_정의_` in the
corresponding Coq blocks. The counts must be equal.

When a faithful port legitimately has a different count, declare it with
`blanks=N reason="…"` on a block of the group. For example, Lean needs
`sorry` for one Coq blank that covers both a definition and its proof.

`check` also fails on a `declaration uses sorry` warning outside a blank
block. The only exception is a use of a definition that itself contains a
blank, such as `rw [subst]` generating equation lemmas.

### 5.4 Statements that cannot be ported literally

- Prefer the closest faithful statement.
- **Substitute** a library notion when the Coq one does not exist (for
  example, `Permutation` → `List.Perm`). Record the substitution in the
  side file (`[[deviation]]`) and in the tokens.
- When the Coq statement is false, trivial or meaningless in Lean, **rewrite**
  the exercise around the same skill, so that its blank count stays the same.
  - Examples: Lean's `Nat` is not unary. `Decidable` is already "bool +
    reflect". A library lemma solves the exercise in one line, so do not
    mention that lemma in hints. A decidable statement that `decide` closes
    keeps its statement; do not hint at `decide`.
  - Record it under `[[deviation]]` with `coq` block number, `what`, `why`
    (integration keeps it in the chapter's record, §5.10). Do not name the
    library lemma there either: the record is in the repository.
  - **Sanity-check it (§5.5).**
- When something cannot be ported at all, drop the block with `reason` and
  rewrite the prose around it (`[[prose]]`).

### 5.5 Sanity-checking exercises

Solve exercise statements in a scratch directory outside the repository
(one per chapter):

1. Copy the `_gen` module or import the built one.
2. Replace the `sorry`s with your solutions and compile.
3. Discard the solutions.

The repository never sees them, and reports say only *which* exercises were
solved.

Solving is **mandatory**:

- for every exercise whose statement or surrounding definitions deviate from
  the Coq text (§5.4);
- for every exercise whose blank is a definition used by later proved text;
- for every ★★★ or harder exercise in a chapter whose library was substituted;
- for every exercise in a pilot port.

Otherwise, solve at least one exercise per section to catch a wrong
transcription.

When an exercise depends on earlier exercises (base or port) whose student
form is a blank (MoreStlc's pair/let/fix rules and `subst` for
Typechecking's extension), complete those first in the scratch copy; never
in the repository.

### 5.6 The side file (`<Chapter>.toml`)

It carries what the Lean side of the shared chapter needs besides code; integration (§5.8) reads it.

```toml
[tokens]
# key: the Coq prose's inline code, exactly (the plain text of the span);
# lean: Typst markup of the Lean spelling; batchim: does the Lean spelling,
# read aloud in Korean, end in a final consonant; rieul: is it ㄹ.
"total_map" = { lean = "`TotalMap`", batchim = true }          # 토털맵
"t_update"  = { lean = "`TotalMap.update`", batchim = false }  # …업데이트
"nat"       = { lean = "`Nat`", batchim = true }               # 냇
"S n"       = { lean = "`n + 1`", batchim = true }             # 엔 플러스 원

[[prose]]
after = 4            # the passage lies after Coq block 4 (0 = before the first)
coq = "`Require Import` 하지 않습니다"   # an excerpt, unique in the Coq prose
note = "Lean imports modules; there is no Require"
lean = '''…Korean replacement, Typst markup…'''   # '' = the Lean edition drops it

[[fence]]
after = 7            # as for [[prose]]
line = 212           # optional: the line of typst/coq/<vol>/<ch>.typ the fence opens on
coq = "Γ ⊢ t ∈ T"    # an excerpt, once among the chapter's fences that are not Coq blocks
note = "the judgement is written with Lean's notation"
lean = '''Γ ⊢ t : T'''   # the Lean fence's text; '' = the Lean edition drops the fence
lang = "lean"        # optional: the Lean fence's language (default: the Coq fence's)

[[keep-name]]
coq = "Jasmin 컴파일러는 Rocq로 형식 검증되었는데"   # an excerpt, unique in the Coq prose
note = "the Jasmin compiler is verified in Rocq"

[links]
# Coq label the shared prose links to = Lean label, when integration cannot
# find it (a chapter of another name, a section); "" = no Lean target yet
"lf-Imp-lab426" = "lf-Imp--1-1"
"vfa-Redblack" = ""

[exercises]
# Coq exercise name (as in the heading) = Lean name, when they differ
le_S_n = "le_of_succ_le_succ"
# two exercises of the same Coq name: one Lean name each, in their order
hor_comm = ["hor_comm", "MList_using_hor"]

[[deviation]]
coq = 12
what = "Permutation → List.Perm"
why = "no Permutation in core; List.Perm has the same constructors"
```

- Add a token only when the Lean spelling differs. Read each spelling aloud
  to set `batchim`/`rieul`: `Nat` 냇 → true; `TotalMap.update` …데이트 →
  false; `Γ` 감마 → false; `fill` 필 → true, rieul true. Subscripts and
  digits are read as Korean numbers (`τ₁₁` 타우 일일 → true, rieul true;
  `τ₂` 타우 이 → false); symbols as their usual names (`→` 화살표 → false,
  `'` 프라임 → true, `?` 물음표 → false, `*` 곱하기 → false).
- When one Coq spelling needs two Lean spellings, add a second key `"S (2)"`
  with `coq = "S"` and `at = "an excerpt of the sentence"`.
- A key is the plain text of a run of inline code spans (`` `head` `:=` ``
  is `head :=`). A backtick inside a call's string (Repr's
  ``#raw("`{")``) opens no span; a Lean spelling that needs one is written
  the same way (``lean = '#raw("`x;")'``).
- A prose passage's `lean` replaces **the whole paragraph** that contains the
  excerpt (a paragraph = text between blank lines or blocks; list items not
  separated by blank lines are one paragraph; a heading line is its own
  paragraph, and its replacement is a heading of the same level, whose label
  integration sets (write none: integration stops on a label, `check`
  warns); the chapter heading too, `= <Name>: …`, which becomes the
  token `장 제목`). Use one entry
  per paragraph. Write `lean` as a TOML literal string (`'''…'''`), so
  Typst escapes such as `\...` survive. Links use the Lean edition's labels
  (`#link(<lf-IndProp>)`; links to another volume use `#xlink(<lf-…>)`, as
  the Coq manuscripts do); `check` does not compile the Typst, integration
  does (§5.8).
- `[exercises]` renames the exercise headings, which the shared text takes
  from the Coq edition. The box shows the name of the Lean declaration the
  reader defines or proves (`t_update_eq` → `TotalMap.update_eq`,
  `le_trans_hard_way` → `lt_trans'`, `type_check_defn` → `typeCheck`,
  `booltree_ind` → `BoolTree.rec`); an exercise of several declarations, or
  of none (a written answer), keeps its Coq name. When the original titles
  two exercises alike (SLF Wand's `hor_comm`, Rules'
  `eval_like_eta_expansion`), the value is a list of one Lean name per
  exercise of that name, in their order; a plain name renames them all. `check` warns when the
  blocks marked `exercise=X` declare one name and the box would show another;
  integration and `audit.py exercises` look at the box's blocks with blanks
  when it has any (a definition the exercise gives, like `insert` beside
  `insertP`'s blank, does not name it).
- Sentences that differ only in the language's name need no passage: the
  shared text writes `#langname()`. That covers only "Rocq"
  (the Coq manuscripts' name for the language): a sentence that still says
  "Coq" stays as it is in both editions, so it needs a `[[prose]]` passage
  unless the Lean edition says the same of Coq. Integration lists every such
  paragraph, with its file and line, in its notes (`--dry-run` too).
- `[[keep-name]]`: where "Rocq" names the tool itself, not the edition's
  language (a research project done in Rocq, SECF's Postscript), give an
  excerpt that holds that "Rocq" (and `note`): the shared text keeps it as
  written, so both editions say "Rocq" there. The excerpt must be found once
  in the Coq prose and lie outside the `[[prose]]` passages; `check` and
  integration stop otherwise.
- Tokens are needed only for spans outside prose passages (a passage's `lean`
  spells its own code). A token key is one inline code span or a run of them
  in one paragraph (`"∀ n, n × 0 = 0"` for `` `∀` `n,` `n` `×` `0` `=` `0` ``),
  as a `#t[…]` body would hold; `check` rejects anything else.
- Particles written after a closing parenthesis (`` `ev'`(…)가 ``) cannot be
  fixed by a token; list them under `[[prose]]` if the Lean spelling changes
  the particle.
- A prose passage is any sentence the Lean edition cannot say as written:
  - Coq commands, tactics or library names in running text that are not
    simple tokens;
  - claims about Coq's behaviour;
  - `Require`/`Module`/extraction remarks.

  Write the Korean replacement (`lean`) in the chapter's style, or `""` to
  drop the passage.
- `[[fence]]` is for a fence of the prose that is not a Coq block: a plain
  ```` ``` ```` display (a diagram, a goal, a session), a ```` ```bnf ````
  grammar. Its `lean` becomes the Lean side's fence; the shared text gets a
  `#part` there. A display with Coq syntax that the Lean edition keeps as it
  is needs no entry. A diagram that has no Lean counterpart is dropped with
  `lean = ''`, or kept by leaving it out of the side file.
- `[links]`: integration maps a link of the shared prose to the Lean
  edition's label of the same chapter (`<lf-Maps>`, or a section of a chapter
  already integrated, by its heading). When it cannot (another chapter's
  section, a chapter the Lean edition has under another name, or not at all)
  it stops and lists the labels; map them here, or put their paragraph under
  `[[prose]]`. `""` is for a chapter the Lean edition does not have yet: the
  Coq edition keeps the link, the Lean edition shows its text unlinked (a
  part `링크 <label>` whose Lean entry is `body => body`). The Lean text you
  write (`lean`) may link only to labels that exist; for a chapter still to
  come write `#pending-link(<label>)[text]`, which shows the text only.
  Chapters that link each other (SearchTree ↔ Redblack, Priqueue ↔ Binom):
  the first one in defers its links this way. After each integration
  `integrate.py` prints the deferred links whose target is now in; `audit.py
  links --fix` turns them into links (`link`, or `xlink` across volumes).
  Read the sentence again then: it may still say the chapter is missing.
- A passage that is the first paragraph of a list item whose item continues
  after it (an indented paragraph or block) is replaced paragraph by
  paragraph: `lean` must have as many paragraphs, and keep each paragraph's
  list marker (`- `, `+ `, `1. `) and indentation.
- Inline code that the Coq prose splits word by word (`` `fail` `to` `show` ``)
  cannot be matched by a multi-word token key; put the sentence under
  `[[prose]]`.
- `check` verifies that every token key occurs in the Coq prose and every
  excerpt occurs exactly once, after the stated block; for fences also the
  line, and for `[links]` that the Coq prose links to the label and the value
  is a label.
- `[[fence]]` `line`: when the excerpt occurs in more than one fence (two
  identical displays), give the line the wanted fence opens on; integration
  and `check` then take that fence.
- `[[prose]]` `line`: likewise, when the excerpt occurs in more than one
  paragraph, give a line of the wanted paragraph (1-based, in the Coq
  chapter); integration and `check` then take that paragraph, in which the
  excerpt must occur once.
- A chapter of prose only (Preface, Postscript, Bib) has a side file and no
  `.lean`; its `coq = "<vol>/<chapter>.typ"` names the Coq chapter. `check`
  checks its entries as it does a port's (`sfl.py check QC.Postscript`);
  integrate it with `--prose-only`.
- Integration puts the tokens, `[links]`, `[exercises]` and the passages'
  `lean` into the manuscripts, and keeps the rest — `[[deviation]]`, the
  passages' excerpts and `note`s, `[[keep-name]]` and the file's comments —
  in the chapter's record (§5.10). Write `why`, `note` and comments for a
  reader of the record: they are what the repository keeps of the reasons.
  No `why` or `note` may hold an exercise solution or name the lemma that
  solves one (§5.3, §5.4).

### 5.7 Acceptance criteria

`sfl.py check <Module>` passes and `sfl.py build <Module>` succeeds. `check`
enforces:

- no errors;
- error blocks really fail and outputs match;
- no warnings except locked upstream ones (base) or `allow-warning`;
- no `sorry` outside blank sites;
- every Coq block accounted for, in order, and not spanning prose;
- blank counts equal per group (or declared);
- side-file tokens and excerpts found;
- the module declares no axioms beyond `--@ axioms`. `sorryAx`,
  `propext`, `Quot.sound` and `Classical.choice` are standard. The check
  lists the axioms the module itself declares, not those its theorems
  depend on: a theorem that uses a base chapter's exercise blank
  (LF.Typeclasses' `PartialMap.update_*`, LF.Imp's `loop_never_stops`)
  depends on `sorryAx`, as a Coq proof that uses an `Admitted` lemma does,
  and is accepted.

Also:

- the exercise sanity check is done (§5.5);
- the report lists deviations, dropped blocks and prose passages.

### 5.8 Integration (run by the coordinator, mechanical)

```sh
python3 lean/tools/integrate.py LF.Rel [--after FILE | --before FILE] [--dry-run]
python3 lean/tools/integrate.py VFA.Preface --prose-only   # a chapter with no Lean code
```

It takes the port (`staging/<VOL>/<Chapter>.lean` + `.toml`) and the Coq
chapter it names, and writes three files and a record:

- `typst/common/<vol>/<chapter>.typ`: the shared text, a function
  `(id, t, part) => [...]` named after the file (`<chapter>-chapter` when
  that is a Typst keyword or a library name: `auto-chapter`,
  `color-chapter`). Prose both editions say alike is written once,
  with `#t[`code`][josa]` for tokens, `#langname("josa")` for the language's
  name, `#link(id("key"))` for links. Everything else is a `#part("name")`:
  each run of Coq code between prose (named after its first new Coq
  definition, else `<section> N`), each exercise box (`연습문제 <name>`),
  each `[[prose]]` passage and `[[fence]]`.
- the Coq side at its old path (`typst/coq/<vol>/<chapter>.typ`): its labels,
  its blocks and passages as written, the exercise boxes as wrappers; no
  tokens. **Its HTML is byte-identical to the Coq chapter's.**
- the Lean side `typst/lean/<lvol>/<chapter>.typ`: Lean labels (§ numbers
  as the Lean edition makes them), the Lean blocks with their markers (§3)
  and outputs, `none` where every Coq block of a part was dropped, the
  `exercise(…)` wrappers (with `[exercises]` names), the passages' `lean`,
  and the tokens.
- the record `lean/deviations/<vol>/<chapter>.toml` (§5.10): what the
  manuscripts do not keep of the port.

It adds the chapter to the Lean volume's `volume.typ` (after `--after`,
before `--before`, else after the chapter that precedes it in the Coq volume
and is in the Lean volume, else before the license chapter) and to
`modules.toml` (§2).

**It verifies, on a copy of `typst/`, before changing anything:**

1. the port passes `sfl.py check` in staging;
2. the Coq volume's HTML is byte for byte what it was;
3. the whole Lean edition (`typst/lean/main.typ`) compiles to HTML, and its
   labels are unique and each starts with its volume's id (`audit.py
   labels`);
4. the code extracted from the new Lean manuscript equals the port block
   by block (kind, role, `expect`, text, outputs and their blocks, severity);
5. the record resolves against the new manuscripts (`audit.py deviations`'s
   checks, §5.10).

Then it installs the files and the record, sets the staging files aside,
runs `sfl.py build`, `lock` and `check` on the module **from the
manuscript**, and deletes the staging files. A copy of them stays in the
work directory it prints, which is temporary: the record is what the
repository keeps of them. If any step fails it restores the files, the lock
and the staging files, and removes the record. `--dry-run` leaves the texts
and the record in the work directory (`texts/`, `record/`). Last it lists
the deferred links of other chapters that the new chapter resolves (§5.6).

**It stops, with a message and before any change, when:**

- a `[[prose]]` or `[[fence]]` excerpt is not found exactly once, lies after
  another Coq block than `after` says, overlaps another passage, or would cut
  a bracket or a list item badly; a list-item replacement does not keep its
  paragraphs and markers; a `[[keep-name]]` excerpt does not hold the
  language's name or is not found exactly once outside the passages;
- a replaced heading is not a heading of the same level; a passage finds no
  place in the shared text;
- an output does not follow its block, or one Lean block stands for Coq
  blocks that prose separates;
- an `[exercises]` name is not an exercise of the chapter;
- a heading passage carries a label; a label of the new chapter is not
  `<lvol>-<Name>…` of its Lean volume, or is in the edition already;
- the shared prose links to a label the Lean edition does not have (all such
  labels are listed with their lines; map them in `[links]`, put the
  paragraph under `[[prose]]`, or integrate the target first), or links to an
  exercise heading; the Lean text links to a label that does not exist;
- the chapter has a record already (`lean/deviations/<vol>/<chapter>.toml`);
- any of the five checks fails.

`--prose-only` is for a chapter without Lean code (a preface, a
bibliography, a roadmap): only `<VOL>/<Name>.toml` with
`coq = "<vol>/<chapter>.typ"` and passages; it goes under `[prose.<Name>]` in
`modules.toml`. A figure the Lean side needs lives under
`typst/lean/<lvol>/figures/` (VFA's `roadmap.svg`), the passage's `image`
path relative to the Lean side.

What stays phase 1: every port not yet integrated, in `staging/` (none
now: every port is integrated, §1). A chapter is never both.

### 5.9 Volume conventions settled by the pilots

- **Where ported chapters go, and in what order.** Each Lean volume follows
  the Coq order of the chapters it has; integration places a chapter after
  the one that precedes it in the Coq volume. Orders now (ported chapters
  in bold):
  - LF (the original's volume 1; regrouped on 2026-12-23, below):
    **Roadmap** and **Preface** (prose only; the Preface is the original's,
    with Software Foundations in Lean's text where the Lean edition says
    something else) → Basics → Induction → UsingLean → Lists → Poly →
    Tactics → Logic → IndProp → **Maps** → ProofObjects →
    **IndPrinciples** → **CurryHoward** → **Rel** → Automation →
    Typeclasses → Slang → Imp → **ImpParser** → **ImpCEvalFun** →
    **Extraction** → **Auto** → **AltAuto** → Postscript → **Bib** (prose
    only: CurryHoward cites it) → License. UsingLean, Automation,
    Typeclasses and Slang are Software Foundations in Lean's own chapters,
    at its places; the volume's front matter says they are the edition's
    additions.
  - PLF (the original's volume 2): **Roadmap** and **Preface** (prose only)
    → Equiv → Hoare → Hoare2 → **HoareAsLogic** → Slang → Smallstep →
    Types → Stlc → StlcProp → MoreStlc → Sub → **Typechecking** →
    **Records** → References → **RecordSub** → **Norm** → **PE** →
    **Postscript** and **Bib** (prose only) → License. Slang is LF's
    chapter again (Software Foundations in Lean has it in both its Hoare
    Logic and Type Systems volumes): only its first paragraph differs,
    a part of each side of `typst/lean/common/slang.typ`. The original's
    LibTactics, UseTactics and UseAuto (after Bib) are not ported: they are
    Rocq's tactic library and automation. In their places are notice
    chapters of the edition's own prose (`[notice.<Name>]` in
    `modules.toml`): what the chapter is, the Lean tactics that do the same
    (each in core Lean 4.37.1, and where LF teaches it), and where to read
    the original. Their titles are shared with the Coq chapters
    (`typst/common/plf/libtactics.typ` and the like).
  - The Roadmaps of LF and PLF are the Coq figures with the Lean edition's
    chapters added (`typst/lean/lf/figures/roadmap.svg`,
    `typst/lean/plf/figures/roadmap.svg`): UsingLean, Automation,
    Typeclasses and Slang in a colour of their own, named in the legend.
    They are kept by hand, like the Coq figures.
  - VFA (a volume of this edition only, `typst/lean/vfa/`): **Roadmap** and
    **Preface** (prose only) → **Perm** → **Sort** → **Multiset** →
    **BagPerm** → **Selection** → **Merge** → **Maps** → **SearchTree** →
    **ADT** → **Extract** → **Redblack** → **Trie** → **Priqueue** →
    **Binom** → **Decide** → **Color** → License: every chapter of the Coq
    volume. The Roadmap is the Coq one's figure, the Lean volume's own copy
    (Extract's Lean subtitle).
  - SECF (a volume of this edition only, `typst/lean/secf/`): **Roadmap** and
    **Preface** (prose only) → **Noninterference** → **StaticIFC** →
    **SpecCT** → **Postscript** and **Bib** (prose only) → License: every
    chapter of the Coq volume. StaticIFC and Postscript deferred their links
    to SpecCT (`[links] "secf-SpecCT" = ""`) until it came in; `audit.py
    links --fix` resolved them. The Roadmap is the Coq figure, with
    Lean-edition text.
  - QC (a volume of this edition only, `typst/lean/qc/`, about Plausible
    instead of QuickChick): **Preface** (prose only) → **Introduction** →
    **Typeclasses** → **QC** → **TImp** → **QuickChickInterface** →
    **Postscript** and **Bib** (prose only) → License: every chapter of the
    Coq volume. **QuickChickTool** (after TImp) documents QuickChick's
    command-line tool; Plausible has none, so this edition wrote `qctool`
    (`lean/qctool/`, a Lake executable, MIT) and the chapter presents it,
    with `lean/qctool/examples/stack-compiler` as its running example. The
    Preface, the Introduction's overview, TImp's mutation-testing
    paragraph, QuickChickInterface's last section and the license chapter
    say so. Its Typeclasses (`<qc-Typeclasses>`) is another
    chapter than LF's (`<lf-Typeclasses>`): the QC text calls LF's
    "_Logical Foundations_의 Typeclasses 장".
  - SLF (a volume of this edition only, `typst/lean/slf/`, volume 6):
    **Roadmap** and **Preface** (prose only) → **Basic** → **Repr** →
    **Hprop** → **Himpl** → **Triples** → **Rules** → **Wand** → **WPsem**
    → **WPgen** → **WPsound** → **Affine** → **Arrays** → **Records** →
    **Postscript** and **Bib** (prose only) → **LibSepReference** →
    **LibSepFmap** → **LibSepVar** → **LibSepSimpl** → **LibSepMinimal** →
    License: every chapter of the Coq volume, in its order, all at the
    default place. It came in two rounds (2026-12-23): the chapters up to
    WPsem, Arrays, Records, the prose chapters and LibSepMinimal first, with
    deferred links to the rest (`[links] … = ""`, the Preface's
    `#pending-link`s) and a front note saying which chapters were missing;
    then WPgen, WPsound, Affine and the four libraries, after which the
    front note's paragraph was deleted and `audit.py links --fix` made the
    links. The Roadmap is the Coq figure, the Lean volume's own copy with
    the Lean edition's title.
- **Labels.** A chapter's labels follow the Lean volume it is in, which is
  now always the Coq volume it came from (`<lf-Auto>`, `<plf-Bib-Pierce-2002>`);
  integration gives the headings their labels and links the shared prose to
  the Lean label of the same name, if the Lean edition has it. Every
  label is unique in the whole Lean edition. Integration enforces both, and
  `audit.py labels` checks the edition.
- **Exercise names**: the Lean name the reader defines or proves, else the
  Coq name (§5.6). The integrated chapters follow it (IndPrinciples' `RGB`,
  `BoolTree.rec`, `Toy.rec`, `Tree`, `MyType`, `Foo`, `Foo'`, `TTree`; Rel's
  `lt_trans'`; Typechecking's `typeCheck`, `valuef`, `stepf`,
  `type_checking_sound`, `type_checking_complete`). Perm's
  `Permutation_properties` (a written answer) and the groups (CurryHoward's
  `more_provable_propositions`, BagPerm's `bag_eqv_properties`) keep the Coq
  name; `audit.py exercises` lists the boxes that break the rule.
- **Licensing.** Ported chapters are MIT (the Coq series' license), the rest
  of the Lean edition Apache-2.0. `typst/lean/common/ported.typ` lists, in
  each volume's license chapter, the chapters whose `modules.toml` entry has
  `ported-from`, and gives the MIT notice; nothing to do per chapter. The
  notice chapters (`[notice.<Name>]` with `notice-of`, PLF's LibTactics,
  UseTactics and UseAuto) are the edition's own prose, MIT, listed by
  `notice-chapters`; VC's license chapter is written out.
- **VFA** (from Perm/Sort):
  - Namespace `VFA.<Chapter>`; the first block opens it, together with
    `open scoped List` (the `~` notation) and `open scoped VFA.Perm`.
  - Comparisons are `Prop`s in `if` (`<?` → `<`, `<=?` → `≤`, `=?` → `=`);
    `decide (x < y)` where a `Bool` is needed (rfl-equal to `Nat.blt x y`).
  - `reflect P b` → `b.Reflects P`, `iff_reflect` → `Bool.Reflects.of_imp`;
    the `*_reflect` theorems keep their Coq names.
  - `bdestruct (p)` / `bdestruct h : p` and `inv h` are `scoped` tactics of
    `VFA.Perm`.
  - `Forall f l` → `∀ x ∈ l, f x`; `Permutation` → `List.Perm` (`~`), with
    library names written qualified (`List.Perm.cons`, `List.perm_append_comm`,
    …); no `open List` (clashes with `insert`).
  - `nth i l d` → `l.getD i d`; `nth_error l i` → `l[i]?`.
  - `lia` (VFA's own, a front end to `grind`: stronger than Coq's, §5.2),
    `simp`, `decide`; no `omega`.
  - Skeletons use `bdestruct h : p`.
  - Write `VFA.Sort.insert` and `VFA.Multiset.singleton` in full (§5.2).
- **SECF** (from Noninterference/StaticIFC):
  - Namespace `SECF.<Chapter>`; the first block opens it and LF.Imp's Imp
    (`open scoped HasEval MyGetElem Com`, `open Com`); later chapters also
    `open SECF.Noninterference`.
  - Names: functions `camelCase` (`secureCom`, `niTypeChecker`, `pubSlice`),
    `Prop`-valued definitions and relations `PascalCase` (`PubEquiv`,
    `NoninterferentCom`, `NiWellTyped`, `TsniCom`), theorems keep their Coq
    names (`ni_well_typed_noninterferent`). Tokens give the prose the Lean
    names; `[exercises]` renames the boxes of definitions
    (`ts_type_checker` → `tsTypeChecker`).
  - `Label`'s constructors are `«public»` (a keyword, §5.2) and `secret`;
    code and tokens write them `.public`/`.secret`.
  - Relations with notation (`⊢a-`, `⊢b-`, `⊢cf-`, `;; ⊢ni-`, `;; ⊢ts-`) and
    the instrumented `st =[ c ]=> st', bs` follow §5.2's section pattern;
    StaticIFC's `Output` exercise re-wires `imp {…}` for its own `Com`
    (§5.2). Rule displays (`[[fence]]`) name the Lean constructors
    (`(NiWellTyped.whileDo)`) and use Lean's Imp syntax
    (`while (b) {c}`); two identical displays are told apart by `line`.
  - Postscript keeps "Rocq" where it names the tool of the research
    projects it surveys (`[[keep-name]]`, §5.6).
  - Exception, SpecCT: like the Coq chapter it defines its own `Exp`, `Com`
    (with arrays), `State`, `Label`, `PubEquiv`, … and its own brackets
    `exp {…}`/`com {…}`, so its first block is only `namespace SECF.SpecCT`
    and `open scoped MyGetElem` (it imports `SECF.StaticIFC` but opens
    neither LF.Imp's `Com` nor `SECF.Noninterference`). Division is written
    `x := e₁ / e₂`, not with a `div` keyword (which would break the names
    `Com.div` and `Observation.div`).
- **QC** (lean/QC-PORTING.md has the details: the QuickChick → Plausible
  table, the seeds, the pitfalls):
  - Namespace `QC.<Chapter>`, opened in the first block together with
    `open Plausible`; the last block closes it in place of the timestamp.
  - Header `--@ import Plausible` (and the earlier QC chapters it uses);
    `--@ import Batteries.Tactic.Instances` where a block runs `#instances`.
  - Seeds (QC-PORTING.md §4): Lean seeds its RNG at random, so a shown
    failing run is a seeded `#eval Testable.check (∀ …) { randomSeed :=
    some 42 }` error block with its output pinned; another seed only where
    the prose needs a particular counter-example, recorded as a
    `[[deviation]]` (TImp's soundness runs use 17, and its prose says so).
    A passing `#test` pins its seed-independent output; a `#sample` of a
    random generator is a `[[fence]]` showing a run after
    `IO.setRandSeed 42`.
  - Exercise boxes keep the Coq names (`insertP`, `Dec_All`): their blanks
    declare nothing; the definitions the boxes give (`insert`, `All`) are
    not what the reader writes (§5.6).
  - The chapter titles that name QuickChick say Plausible in the Lean
    edition (`QC: Plausible의 핵심`, `QuickChickInterface: Plausible 참조
    매뉴얼`); QuickChick stays where the text compares the two tools or
    reports what the original does ("원문은 …").
- **SLF** (lean/SLF-PORTING.md has the details: namespaces, notations,
  tactics, the library fixes):
  - `triple` is `Triple`, read 트리플: `batchim = true, rieul = true` (플
    ends in ㄹ: "`Triple`을", "`Triple`로"); likewise `STriple`, `BTriple`
    and the tokens that begin with them (`(Triple`, `\[Triple`).
  - TLC is not ported. The Lean code uses core Lean (`Classical`,
    `Inhabited`, `lia`, …) and the support module `SLF.TLC`
    (`lean/support/SLF/TLC.lean`: `math`, `downto`/`upto`, `induction_wf`,
    `LtacMark`, `Boxer`, the label attribute `triple`). Like
    `PLF.StlcCommon` it is harness code, not book text: the volume does not
    show it, and the front note, the Preface (its TLC paragraphs) and the
    license chapter say what stands in for TLC. Coq's `LibSepTLCbuffer` has
    no counterpart and no chapter (the Coq volume has none either). If
    readers need to see `SLF.TLC`, the way is a prose-and-code appendix
    after LibSepMinimal, with the module moved into a chapter (the chapters
    would import it under its new name); not done.
  - The original's errors that the Lean text would repeat in Lean names
    are corrected there and noted in the side file ("the Coq text …"): a
    token names the right Lean lemma or argument order (Basic's
    `triple_factorec'` → `triple_factorec`; Triples' `triple H t Q` →
    `Triple t H Q`, `hoare_named_heap` → `triple_named_heap`; Rules'
    `repeat_incr` → `factorec`; WPsem's `wk_weakest` → `wp_weakest`; Repr's
    `Mlist q L` → `MList L q`), a passage the sentence (Himpl's
    left/right-hand sides, Wand's "논리합" for `∧`), an `[exercises]` name
    the box (Repr's `Triple_mfree`, Wand's second `hor_comm`, Rules' first
    `eval_like_eta_expansion`, which proves `triple_eval_like`). The Coq
    edition stays as the original has it. Code names stay the original's
    even where they are slips (Wand's `ReaminingOperatorsDerived`, its
    `QwandEquiv.hwand_characterization_1_eq_2`, WPgen's
    `triple_incrtwice_using_xletva_and_xapp_fun`), and so do statements the
    text discusses (Himpl's `case_study_9`).
  - The second round's chapters, likewise. WPgen: tokens for the prose's
    `wgen`, `wgpen` → `wpgen`, `wgpgen_app` → `wpgenApp`, `wp_seq` (for
    `wpgen_seq`) → `wpgenSeq`, the `xval` that the text says it defines
    (it defines `xletval`), the `fun` it refines (`xfun`), `myincr` (the
    program is `incrtwice`); passages for `xapp_subst` (`xapp_nosubst`) and
    the broken "\[wpgen\]" paragraph; the displays of `wpgen` write `t₁`
    where Coq's `trm_fun`/`trm_fix` cases write `t`, `\exists H` for Coq's
    `∃ H`, and bind the `E` Coq leaves unbound (blocks 20, 24, 31, 32).
    WPsound: the token `wpgen_sound_seq` → `wpgen_seq_sound`; a passage for
    the broken markup "triple\_of\_wpgen\]"; the proof of `wpgen_sound`
    uses the chapter's `wpgen_sound_induct` where Coq's (block 20) applies
    the library's `wpgen_sound`, with a code comment. Affine: the exercise
    boxes `(triple_frame)` → `hgc_intro`, `(himpl_hgc_absorb)` →
    `himpl_hgc_absorb_r`, the second `(wp_haffine_pre)` → `wp_ramified`
    (`[exercises]`, list form); tokens `triple_htop_post` →
    `triple_hgc_post`, `triple_haffine_hpost` → `triple_haffine_post`,
    `triple_haffine_hpre` → `triple_haffine_pre`, the heap-level `∃` →
    `\exists`; passages for `xc_keep` (`xgc_keep`), "완전한 아핀 논리" said of
    the fully linear logic, `triples` (`Triple`); Coq's `Parameter
    mkstruct_hgc` (block 75), false for the library's linear `mkstruct`, is
    a recall-statement of the chapter's `NewTriples.mkstruct_hgc`, and the
    second `xgc_keep_demo` (block 79) assumes `haffine H₂` where Coq's
    `haffine H1` leaves `haffine H₂` unproved (code comment). Code that
    readers compile against is correct, with a comment or a passage saying
    where it departs from the original.
  - The original series' volume 5 (Verifiable C) is not ported: the Preface
    and Postscript name it "원래 시리즈 _Software Foundations_의 5권", link
    its web page and this edition's volume 5, a notice
    (`#xlink(<vc-Notice>)`); prerequisites are this edition's LF and PLF's
    Hoare chapters (`#xlink(<plf-Hoare>)`, `#xlink(<plf-Hoare2>)`).
- **LF ports** (Maps, Rel, IndPrinciples): namespace named after the chapter;
  Logic-level tactics only.
- **PLF type-system ports** (Typechecking): nest in the base language's namespace
  (`Stlc.Typechecking`, `StlcExtended.Typechecking`); labels
  `ExtStlcTyping`/`ExtStlcEval` from `PLF.AttributeDecls`. A chapter that
  defines a new language (Records, RecordSub, Norm) uses a namespace of its
  own (`StlcExtendedRecords`, `RecordSub`, `Norm`). Records and RecordSub
  each show their record-syntax elaborator (about 150 lines) as a block of
  the chapter, for their own constructors (RecordSub adds `⊤`); the common
  part is `lean/support/PLF/StlcCommon`, and the rest stays in the chapters,
  since it is text the chapters show.
- **Automation chapters** (LF.Auto, LF.AltAuto): any core tactic (§5.2).
- **VFA modules** (Priqueue, ADT): `Module Type S` is a `structure S` whose
  fields are the types, operations and laws; `Module M <: S` is
  `namespace M` plus a bundle `def m : S where …`; an `End` before all
  fields are given is an error block ("Fields missing"). A functor is a
  `namespace F` of definitions taking `VT`, plus a bundle
  `def f (VT : ValType) : S where …`. `Include` is `extends` on the
  signature side and `export`/`toTable := …` on the implementation side.
  Full sealing (`M : S`) is an `opaque` constant; partial sealing (`<:`)
  uses `@[irreducible]` wrappers, whose weakness the prose explains.
- **VFA keys from Extract on** are `Int64` (Extract, Redblack): `lia` and
  `Int64.toInt_inj` as in §5.2; Color uses `Std.TreeSet`/`Std.TreeMap`
  (no new dependency), with the library facts it needs in shown `coq=-`
  blocks.

### 5.10 Deviation records (`lean/deviations/`)

The manuscripts keep a port's code, its modes and outputs, its prose and
tokens, its links and exercise names; `modules.toml` keeps its imports and
axioms. They do not keep where the port deliberately differs from the Coq
chapter, or why. That is in the chapter's record, one TOML file per
integrated port, named after the Coq chapter as its shared text is:
`lean/deviations/lf/rel.toml` for `typst/common/lf/rel.typ` (the
`ported-from` of the chapter's `modules.toml` entry). `integrate.py` writes
it (§5.8); after that it is edited by hand, as the manuscripts are.

```toml
module = "LF.Rel"         # the module the chapter is now
coq = "lf/rel.typ"        # its Coq chapter (the record's own path)
source = "integrate.py, 2026-12-23"
comments = '''
# the side file's comment lines as written, a key's value elided:
"nat" = …  # 냇
'''

[[deviation]]             # the side file's entries, as written
coq = 3                   # a Coq block, as `sfl.py coq lf/rel.typ` numbers them
what = "…"
why = "…"
part = "관계 2"            # the part of the shared chapter that holds the block

[[drop]]                  # a `--@ drop` line: its attributes
coq = "1"
reason = "…"
part = "Rel 2"

[[prose]]                 # a passage without its `lean` (that is in the manuscript)
after = 0
coq = "Rocq에서 이항 관계에 관한"
note = "…"
part = "Rel 1"            # `token = "장 제목"` for the chapter heading
# [[fence]] likewise; [[keep-name]] as written

[blocks]                  # per Lean block, keyed as `sfl.py extract` numbers them
L019 = { coq = "20", exercise = "le_antisymmetric" }
```

- **Only what is nowhere else.** `[blocks]` holds a block's `coq=`,
  `name=`, `exercise=`, `in=`, `blanks=`, `allow-warning=`, `reason=` (the
  manuscript keeps its modes and `expect`); a passage keeps its excerpt,
  which finds it, not its Lean text. Nothing else is copied from the
  manuscripts or from `modules.toml`.
- **No solutions.** A record is in the repository: no `why`, `note` or
  comment may hold an exercise solution or name the lemma that solves one
  (§5.3–§5.5). An entry that left such a name out says so in `redacted`.
- **When the code changes after integration** so that an entry no longer
  says what the manuscript does, correct the entry, or keep it with
  `superseded = "…"` (when and why) and add the entry that holds now. An
  entry written from other sources than a side file has `reconstructed =
  "from …"` (SLF.Wand's `triple_ref_extended'`, SLF-PORTING.md §10).
- **`audit.py deviations`** lists (and exits 1) what does not resolve: a
  ported chapter (`ported-from`) without a record, or a record without a
  chapter; `module` or `coq` that are not the chapter's; a `coq` number
  that is not a Coq block of the chapter, or whose block is not in `part`;
  a passage whose `part` is not in both sides, does not hold the excerpt's
  first paragraph or follows another number of Coq blocks than `after`; a
  `token` passage that is not the chapter heading; a `[[keep-name]]`
  excerpt not in the shared text; `[blocks]` keys that are not the
  manuscript chapter's blocks in order, or a block not in the part of its
  Coq blocks (an added `coq=-` block: of the block before it); a
  `blanks-to` that is not a block. After a manuscript change that adds,
  removes or moves a block, renumber the record's keys (`sfl.py extract M`)
  and parts (`sfl.py coq <vol>/<chapter>.typ` lists the Coq blocks of a
  shared chapter's Coq side with their parts).
- **Regrouping Lean volumes.** The records are keyed by the Coq chapter,
  not by the Lean volume, so moving a chapter to another Lean volume
  changes only `module`: move the chapter in the manuscripts and the
  `modules.toml` files, run `audit.py deviations --fix` (it writes each
  chapter's new module into its record), then `audit.py deviations`, and
  correct the notes the move makes wrong. So it went on 2026-12-23, when
  the Lean edition gave up Software Foundations in Lean's volumes (LF,
  Hoare Logic, Type Systems: labels `hl-`/`ts-`, modules `HL.`/`TS.`) for
  the original's (LF, PLF): the Hoare Logic chapters that the original has
  in LF (Slang, Imp, ImpParser, ImpCEvalFun, Extraction, Auto) went to LF,
  the rest and Type Systems' to PLF. A part that the move made the same as
  the Coq text stays a part, with a note saying so. A
  Coq chapter ported as two Lean chapters would need records keyed
  otherwise; none is.
- The records of the 72 chapters integrated before 2026-12-23 were
  recovered from the side files and ports `integrate.py` had left in its
  work directories (their `source` says so).

## 6. Commands

| Command | Does |
|---|---|
| `sfl.py gen [M…]` | render sources to `_gen/` (support always; all chapters if none named) |
| `sfl.py extract [M…] [--out DIR] [--root R]` | read chapters from the manuscripts (`typst eval`); print their blocks or write them as source files |
| `sfl.py check M… \| --all [-v]` | compile with `lake env lean --json` and run every check; it shows the blank count, `-v` every note |
| `sfl.py build [T…]` | gen all, then `lake build T…` |
| `sfl.py blocks M` | list a chapter's blocks (line, size, blanks, attributes) |
| `sfl.py coq <vol>/<ch>.typ [--tokens]` | number the Coq blocks (of a shared chapter's Coq side too, with their parts); list prose inline code |
| `sfl.py lock M…` | record a chapter's blanks and warnings in `base.lock.json` |
| `sfl.py typst [VOL…] [--root DIR] [--json F]` | compare the chapters (staging wins) with the manuscripts' rendered ```` ```lean ```` blocks (1:1, reading order) |
| `integrate.py M [--after F \| --before F] [--dry-run] [--prose-only]` | move a finished port into the manuscripts (§5.8) |
| `audit.py links [--fix]` | list (and make) the deferred links whose target the Lean edition now has (§5.6) |
| `audit.py exercises` | list exercise boxes of ported chapters whose name breaks §5.6's rule |
| `audit.py labels` | list labels of the Lean edition that are duplicated or not after their volume (§5.9) |
| `audit.py deviations [--fix]` | list what the deviation records do not resolve against the manuscripts; `--fix` writes the chapters' current modules first (§5.10) |
| `record.py BASE_STAGING BASE_SUPPORT NOTES OUT` | write a change record (§7) |
| `record.py apply RECORD ROOT` | apply a record's manuscript entries to a copy rooted at `ROOT` |

## 7. Change records

`records/upgrade-v4.37.1.jsonl` has one JSON object per change. The fields
are:

- `kind`: one of
  - `code`: a ```` ```lean ```` block;
  - `output`: an `#output` text;
  - `prose`: a passage the change makes wrong;
  - `support`: a file in `lean/support/`, not book text;
  - `hidden`: a block not shown;
- `chapter`, `key`, `index`: the block's position among the chapter's
  ```` ```lean ```` blocks;
- `file`: the manuscript file;
- `part`: the `parts` entry, for shared chapters;
- `old`: exact text as the manuscript has it;
- `new`: the replacement text;
- `occurrences`: 1 means `old` occurs exactly once in `file`;
- `reason`.

Reasons and prose passages are written by hand in
`records/upgrade-v4.37.1.notes.toml`. `record.py` finds the code and output
differences itself by comparing the manuscripts with the sources. Applying the
record to a copy of `typst/` and running `sfl.py typst --root <copy>` gives
1,702 of 1,702 blocks byte-identical to the sources.

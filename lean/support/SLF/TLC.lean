import Lean

/-!
# SLF.TLC — Separation Logic Foundations가 쓰는 TLC 기능의 대체물

Coq판 SLF는 TLC 라이브러리(`LibCore`, `LibTactics`, `LibInt`, `LibWf`, …)에
기대고 있습니다. Lean판은 TLC를 옮기지 않고, 코어 Lean과 batteries에 같은 것이
있으면 그것을 쓰며(`Inhabited`/`default`, `List.Nodup`, `x ∈ l`, `decide`,
`Classical` 등), 그렇지 않은 것만 여기에 둡니다.

- `math`: TLC의 `math` (산술 결정 절차). 기본 구현은 `lia`이고,
  `LibSepReference`가 `macro_rules`로 전처리를 덧붙입니다(Coq의 `math_0` 훅).
- `downto`, `upto`와 그 정초성(well-foundedness) 정리.
- `induction_wf IH : R x`: 정초 관계 `R`에 대한 귀납법.
  `R`의 정초성 증명은 `wf_auto` 택틱이 찾습니다(`macro_rules`로 확장 가능).
- `Boxer`: 서로 다른 타입의 값을 한 리스트에 담는 상자(TLC의 `Boxer`).
- `@[triple]`: `xapp`가 쓰는 명세의 라벨 속성(Coq의 `Hint Resolve … : triple`).

이 파일의 택틱은 모두 `SLF.TLC` 이름공간에 `scoped`로 선언되어 있으므로,
쓰려면 `open SLF.TLC`(또는 `open scoped SLF.TLC`)를 해야 합니다.
-/

namespace SLF.TLC

open Lean Elab Tactic Meta

/-! ## `math` -/

/-- `math`: 정수와 자연수에 대한 선형 산술 목표를 풉니다(TLC의 `math`).
    기본 구현은 `lia`입니다. 다른 장에서 `macro_rules`로 전처리를 덧붙일 수
    있습니다. 나중에 선언된 규칙이 먼저 시도되고, 실패하면 앞의 규칙으로
    넘어갑니다. -/
scoped syntax (name := mathTac) "math" : tactic

macro_rules
  | `(tactic| math) => `(tactic| lia)

/-! ## 정수 위의 정초 관계 `downto`, `upto` -/

/-- `downto b n m`: `b ≤ n < m`. 하한 `b` 위에서 내려가는 관계입니다. -/
def downto (b : Int) (n m : Int) : Prop :=
  b ≤ n ∧ n < m

/-- `upto b n m`: `m < n ≤ b`. 상한 `b` 아래에서 올라가는 관계입니다. -/
def upto (b : Int) (n m : Int) : Prop :=
  n ≤ b ∧ m < n

theorem wf_downto (b : Int) : WellFounded (downto b) := by
  apply Subrelation.wf (r := InvImage (· < ·) (fun n : Int => (n - b).toNat))
  · intro n m ⟨h1, h2⟩
    show (n - b).toNat < (m - b).toNat
    lia
  · exact InvImage.wf _ Nat.lt_wfRel.wf

theorem wf_upto (b : Int) : WellFounded (upto b) := by
  apply Subrelation.wf (r := InvImage (· < ·) (fun n : Int => (b - n).toNat))
  · intro n m ⟨h1, h2⟩
    show (b - n).toNat < (b - m).toNat
    lia
  · exact InvImage.wf _ Nat.lt_wfRel.wf

/-! ## `induction_wf` -/

/-- `wf_auto`: `WellFounded R` 꼴의 목표를 풉니다. `induction_wf`가 씁니다.
    `macro_rules`로 규칙을 덧붙일 수 있습니다. -/
scoped syntax (name := wfAutoTac) "wf_auto" : tactic

macro_rules
  | `(tactic| wf_auto) => `(tactic| exact wf_downto _)
macro_rules
  | `(tactic| wf_auto) => `(tactic| exact wf_upto _)
macro_rules
  | `(tactic| wf_auto) => `(tactic| exact Nat.lt_wfRel.wf)
macro_rules
  | `(tactic| wf_auto) => `(tactic| assumption)

/-- `induction_wf IH : R x`: 정초 관계 `R`에 대한 `x`의 귀납법(TLC의
    `induction_wf`). 목표 `P x`를 `x`로 일반화한 뒤 `WellFounded.induction`을
    적용하고, 새 `x`와 귀납 가설 `IH : ∀ y, R y x → P y`를 도입합니다.
    `R`의 정초성은 `wf_auto`로 증명합니다. Coq판처럼 `x`가 다른 가설에
    나타나면 실패합니다. -/
scoped syntax (name := inductionWf) "induction_wf " ident " : " term:max ident : tactic

@[tactic inductionWf] def evalInductionWf : Tactic := fun stx => do
  let `(tactic| induction_wf $ih:ident : $r:term $x:ident) := stx
    | throwUnsupportedSyntax
  withMainContext do
    let goal ← getMainGoal
    let xFVar ← getFVarId x
    let xExpr := mkFVar xFVar
    let lctx ← getLCtx
    for decl in lctx do
      if decl.fvarId != xFVar && !decl.isImplementationDetail then
        if (← instantiateMVars decl.type).containsFVar xFVar then
          throwError "induction_wf: {x} appears in the hypothesis {decl.userName}"
    let α ← inferType xExpr
    let rel ← elabTermEnsuringType r (← mkArrow α (← mkArrow α (mkSort .zero)))
    Term.synthesizeSyntheticMVarsNoPostponing
    let rel ← instantiateMVars rel
    let target ← instantiateMVars (← goal.getType)
    let motive ← mkLambdaFVars #[xExpr] target
    -- 정초성 증명
    let wfGoal ← mkFreshExprMVar (← mkAppM ``WellFounded #[rel])
    let wfGoals ← evalTacticAt (← `(tactic| wf_auto)) wfGoal.mvarId!
    unless wfGoals.isEmpty do
      throwError "induction_wf: cannot prove that the relation is well-founded"
    -- 단계 목표: ∀ x, (∀ y, R y x → P y) → P x
    let stepType ← withLocalDeclD x.getId α fun x' => do
      let ihType ← withLocalDeclD `y α fun y => do
        mkForallFVars #[y] (← mkArrow (mkApp2 rel y x') (motive.beta #[y]))
      mkForallFVars #[x'] (← mkArrow ihType (motive.beta #[x']))
    let step ← mkFreshExprSyntheticOpaqueMVar stepType (← goal.getTag)
    let u ← getLevel α
    let proof := mkAppN (mkConst ``WellFounded.induction [u])
      #[α, rel, wfGoal, motive, xExpr, step]
    goal.assign proof
    let stepGoal : MVarId ← step.mvarId!.clear xFVar
    let (_, stepGoal) ← stepGoal.intro x.getId
    let (_, stepGoal) ← stepGoal.intro ih.getId
    replaceMainGoal [stepGoal]

/-! ## `LtacMark` -/

/-- `LtacMark`: 맥락에 표시를 남기기 위한 타입(TLC의 `ltac_Mark`). 택틱이
    시작할 때 이 타입의 가설을 넣어 두었다가, 끝날 때 그 뒤에 생긴 가설들을
    목표로 되돌려 보냅니다(TLC의 `gen_until_mark`). -/
inductive LtacMark : Type where
  | mark

/-- 주 목표의 맥락에 표시 가설을 넣습니다(TLC의 `pose ltac_mark`). -/
def markMain : TacticM Unit := withMainContext do
  let g ← getMainGoal
  let g ← g.assert `mark (mkConst ``LtacMark) (mkConst ``LtacMark.mark)
  let (_, g) ← g.intro1
  replaceMainGoal [g]

/-- 표시 가설 `mark`를 지웁니다. 목표에 남은 메타변수의 맥락에 `mark`가 있으면,
    `mark`가 없는 맥락의 새 메타변수로 바꾼 뒤에 지웁니다(Coq가 evar의 맥락을
    줄이는 것에 해당). -/
def clearMark (g : MVarId) (mark : FVarId) : MetaM MVarId := g.withContext do
  let t ← instantiateMVars (← g.getType)
  for m in (← getMVars t) do
    if ← m.isAssigned then continue
    let decl ← m.getDecl
    if decl.lctx.contains mark then
      let ty ← instantiateMVars decl.type
      unless ty.containsFVar mark do
        let m' ← withLCtx (decl.lctx.erase mark) decl.localInstances do
          mkFreshExprMVar ty decl.kind decl.userName
        m.assign m'
  try g.clear mark catch _ => return g

/-- 가장 최근의 표시 가설 뒤에 있는 가설들을 마지막 것부터 차례로 목표로
    되돌리고(`revert`), 표시 가설을 지웁니다. `drop`이 참이면, 명제가 아니고
    목표가 의존하지 않는 가설은 되돌리는 대신 지웁니다. -/
def genUntilMarkCore (drop : Bool) (g : MVarId) : MetaM MVarId := g.withContext do
  let decls := (← getLCtx).decls.toList.filterMap id
  let some mark := decls.reverse.find? (·.type.isConstOf ``LtacMark)
    | return g
  let after := (decls.dropWhile (·.fvarId != mark.fvarId)).drop 1
  let mut g := g
  for d in after.reverse do
    if d.isImplementationDetail then continue
    let present ← g.withContext do return (← getLCtx).contains d.fvarId
    unless present do continue
    let isPropHyp ← g.withContext do isProp d.type
    let tgt ← instantiateMVars (← g.getType)
    if drop && !isPropHyp && !tgt.containsFVar d.fvarId then
      try
        g ← g.clear d.fvarId
        continue
      catch _ => pure ()
    let (_, g') ← g.revert #[d.fvarId] (preserveOrder := true)
    g := g'
  clearMark g mark.fvarId

/-- TLC의 `gen_until_mark` -/
def genUntilMark : TacticM Unit := do
  replaceMainGoal [← genUntilMarkCore false (← getMainGoal)]

/-! ## `Boxer` -/

/-- `Boxer`: 타입이 서로 다른 값들을 한 리스트에 담기 위한 상자입니다(TLC의
    `Boxer`). `xsimpl`의 힌트 목록에 쓰입니다. -/
structure Boxer : Type 1 where
  boxer ::
  {A : Type}
  val : A

/-! ## 명세 데이터베이스 `@[triple]` -/

/-- `@[triple]`: `xapp`가 찾아 쓰는 명세를 모으는 라벨 속성입니다(Coq의
    `Hint Resolve … : triple`). 같은 파일에서는 쓸 수 없으므로 여기에 둡니다. -/
register_label_attr triple

end SLF.TLC

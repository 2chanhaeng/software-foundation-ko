// ImpCEvalFun: Imp를 위한 평가 함수: 이 판의 몫. 본문은 /common/lf/impcevalfun.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/lf/impcevalfun.typ": impcevalfun
#show: chapter

#let ids = (
  "ImpCEvalFun": <lf-ImpCEvalFun>,
  "망가진 평가기": <lf-ImpCEvalFun--1>,
  "단계 인덱스 평가기": <lf-ImpCEvalFun--2>,
  "관계 평가 대 단계 인덱스 평가": <lf-ImpCEvalFun--3>,
  "평가의 결정성 다시 보기": <lf-ImpCEvalFun--4>,
)

#let tokens = (
  "ceval_step1": (body: [`cevalStep1`], batchim: true, rieul: true),
  "ceval__ceval_step": (body: [`ceval__cevalStep`], batchim: true),
  "state": (body: [`State`], batchim: false),
  "option": (body: [`Option`], batchim: true),
  "test_ceval": (body: [`testCeval`], batchim: true, rieul: true),
  "ceval_step__ceval": (body: [`cevalStep__ceval`], batchim: true, rieul: true),
  "ceval_step_more": (body: [`cevalStep_more`], batchim: false),
  "plus": (body: [`+`], batchim: false),
)

#let parts = (
  // ImpCEvalFun
  "ImpCEvalFun 1": [
#link(<lf-Imp>)[Imp] 장에서는 Imp의 평가를 나타내는 함수를 순진하게 정의하려 하면 어떤 어려움에 부딪히는지 살펴보았습니다. 그때는 평가를 함수로 정의하는 대신 관계로 정의하는 쪽으로 방향을 바꾸어 문제를 해결했습니다. 선택 사항인 이 장에서는 함수로 정의하는 접근법을 제대로 동작하게 만드는 전략을 생각해 봅니다.
],
  // 망가진 평가기
  "망가진 평가기 1": ```lean
namespace ImpCEvalFun

open scoped MyGetElem Com HasEval
open Com
```,
  "ceval_step1": ```lean
def cevalStep1 (st : State) (c : Com) : State :=
  match c with
  | imp {skip} =>
      st
  | imp {x := a₁} =>
      (x →ₜ a₁.eval st ; st)
  | imp {c₁; c₂} =>
      let st' := cevalStep1 st c₁
      cevalStep1 st' c₂
  | imp {if (b) {c₁} else {c₂}} =>
      if b.eval st
        then cevalStep1 st c₁
        else cevalStep1 st c₂
  | .whileDo _ _ =>
      st  -- 엉터리
```,
  "망가진 평가기 2": [
#link(<lf-Imp>)[Imp] 장에서 말했듯이, ML이나 Haskell 같은 전통적인 함수형 프로그래밍 언어라면 while 경우를 다음과 같이 작성할 수 있을 것입니다.
],
  "망가진 평가기 3": ```
    | imp {while (b₁) {c₁}} =>
        if b₁.eval st then
          cevalStep1 st (imp {c₁; while (b₁) {c₁}})
        else st
```,
  "망가진 평가기 4": [
Lean은 이런 정의를 받아들이지 않습니다(`fail` `to` `show` `termination` `for` `ImpCEvalFun.cevalStep1`). 우리가 정의하려는 함수가 종료한다는 보장이 없기 때문입니다. 실제로 이렇게 바꾼 `cevalStep1` 함수를 #link(<lf-Imp>)[Imp] 장의 `loop` 프로그램에 적용하면 영원히 종료하지 않습니다. Lean은 단순한 함수형 프로그래밍 언어가 아니라 일관된 논리이기도 하므로, 종료하지 않을 가능성이 있는 함수는 모두 거부해야 합니다. 다음은 Lean이 종료하지 않는 재귀 함수를 허용한다면 무엇이 잘못되는지 보여 주는, (올바르지 않은!) Lean 프로그램입니다.
],
  "망가진 평가기 5": ```
     theorem loop_false (n : Nat) : False := loop_false n
```,
  // 단계 인덱스 평가기
  "ceval_step2": ```lean
def cevalStep2 (st : State) (c : Com) (i : Nat) : State :=
  match i with
  | 0 => ∅
  | i' + 1 =>
    match c with
    | imp {skip} =>
        st
    | imp {x := a₁} =>
        (x →ₜ a₁.eval st ; st)
    | imp {c₁; c₂} =>
        let st' := cevalStep2 st c₁ i'
        cevalStep2 st' c₂ i'
    | imp {if (b) {c₁} else {c₂}} =>
        if b.eval st
          then cevalStep2 st c₁ i'
          else cevalStep2 st c₂ i'
    | imp {while (b₁) {c₁}} =>
        if b₁.eval st
        then let st' := cevalStep2 st c₁ i'
             cevalStep2 st' c i'
        else st
```,
  "ceval_step3": ```lean
def cevalStep3 (st : State) (c : Com) (i : Nat) :
    Option State :=
  match i with
  | 0 => none
  | i' + 1 =>
    match c with
    | imp {skip} =>
        some st
    | imp {x := a₁} =>
        some (x →ₜ a₁.eval st ; st)
    | imp {c₁; c₂} =>
        match cevalStep3 st c₁ i' with
        | some st' => cevalStep3 st' c₂ i'
        | none => none
    | imp {if (b) {c₁} else {c₂}} =>
        if b.eval st
          then cevalStep3 st c₁ i'
          else cevalStep3 st c₂ i'
    | imp {while (b₁) {c₁}} =>
        if b₁.eval st
        then match cevalStep3 st c₁ i' with
             | some st' => cevalStep3 st' c i'
             | none => none
        else some st
```,
  "단계 인덱스 평가기 1": [
옵션 상태에 대해 거듭 매칭하는 데 드는 번거로운 연결 코드를 감추면 이 버전의 가독성을 높일 수 있습니다. Lean에서는 `Option`이 이미 모나드이므로, 이를 위한 보조 표기법을 따로 도입할 필요 없이 `do` 표기법을 그대로 쓰면 됩니다. `Option`에 대해 `do let x ← e₁; e₂ x`는 `e₁`에 대한 다음 패턴 매칭과 같습니다. 이 표기법으로 `cevalStep3`을 다시 쓴 것이 `cevalStep`입니다.
],
  "ceval_step": [
```lean
example (e₁ : Option State) (e₂ : State → Option State) :
    (do let x ← e₁; e₂ x) =
      (match e₁ with
       | some x => e₂ x
       | none => none) := by
  cases e₁ <;> rfl
```

```lean
def cevalStep (st : State) (c : Com) (i : Nat) :
    Option State :=
  match i with
  | 0 => none
  | i' + 1 =>
    match c with
    | imp {skip} =>
        some st
    | imp {x := a₁} =>
        some (x →ₜ a₁.eval st ; st)
    | imp {c₁; c₂} => do
        let st' ← cevalStep st c₁ i'
        cevalStep st' c₂ i'
    | imp {if (b) {c₁} else {c₂}} =>
        if b.eval st
          then cevalStep st c₁ i'
          else cevalStep st c₂ i'
    | imp {while (b₁) {c₁}} =>
        if b₁.eval st
        then do
          let st' ← cevalStep st c₁ i'
          cevalStep st' c i'
        else some st

def testCeval (st : State) (c : Com) : Option (Nat × Nat × Nat) :=
  match cevalStep st c 500 with
  | none    => none
  | some st => some (st[X], st[Y], st[Z])

example :
    testCeval ∅
      (imp {
        X := 2;
        if (X ≤ 1) {
          Y := 3
        } else {
          Z := 4
        }
      })
    = some (2, 0, 4) := by
  rfl
```
],
  "연습문제 pup_to_n": body => exercise(stars: 1, name: "pupToN", optional: true, body),
  "pup_to_n": ```lean
def pupToN : Com := sorry

example : testCeval (X →ₜ 5) pupToN = some (0, 15, 0) := by
  -- `pupToN`을 정의한 다음에는 이 증명을 `rfl`로 끝낼 수 있습니다
  sorry
```,
  "연습문제 peven": body => exercise(stars: 2, name: "peven", optional: true, body),
  "단계 인덱스 평가기 2": ```lean
--  여기를 채우세요
```,
  // 관계 평가 대 단계 인덱스 평가
  "ceval_step__ceval": ```lean
theorem cevalStep__ceval (c : Com) (st st' : State)
    (h : ∃ i, cevalStep st c i = some st') :
    st =[ c ]=> st' := by
  obtain ⟨i, e⟩ := h
  induction i generalizing c st st' with
  | zero =>
    -- i = 0 — 모순인 경우
    simp [cevalStep] at e
  | succ i' ih =>
    -- i = i' + 1
    cases c with
    | skip =>
      simp [cevalStep] at e
      subst e
      exact EvalR.skip
    | asgn x a =>
      simp [cevalStep] at e
      subst e
      exact EvalR.asgn rfl
    | seq c₁ c₂ =>
      cases h₁ : cevalStep st c₁ i' with
      | some s =>
        -- c₁의 평가가 정상적으로 종료하는 경우
        simp [cevalStep, h₁] at e
        exact EvalR.seq (ih c₁ st s h₁) (ih c₂ s st' e)
      | none =>
        -- 그렇지 않은 경우 — 모순
        simp [cevalStep, h₁] at e
    | cond b c₁ c₂ =>
      cases hb : b.eval st with
      | true =>
        simp [cevalStep, hb] at e
        exact EvalR.ifTrue hb (ih c₁ st st' e)
      | false =>
        simp [cevalStep, hb] at e
        exact EvalR.ifFalse hb (ih c₂ st st' e)
    | whileDo b c =>
      cases hb : b.eval st with
      | true =>
        cases h₁ : cevalStep st c i' with
        | some s =>
          simp [cevalStep, hb, h₁] at e
          exact EvalR.whileTrue hb (ih c st s h₁) (ih _ s st' e)
        | none =>
          simp [cevalStep, hb, h₁] at e
      | false =>
        simp [cevalStep, hb] at e
        subst e
        exact EvalR.whileFalse hb
```,
  "연습문제 ceval_step__ceval_inf": body => exercise(stars: 4, name: "cevalStep__ceval_inf", level: "advanced", manual: true, body),
  "manual_grade_for_ceval_step__ceval_inf": ```lean
--  여기를 채우세요
```,
  "ceval_step_more": ```lean
theorem cevalStep_more (i₁ i₂ : Nat) (st st' : State) (c : Com)
    (hle : i₁ ≤ i₂) (hceval : cevalStep st c i₁ = some st') :
    cevalStep st c i₂ = some st' := by
  induction i₁ generalizing i₂ st st' c with
  | zero =>
    -- i₁ = 0
    simp [cevalStep] at hceval
  | succ i₁' ih =>
    -- i₁ = i₁' + 1
    cases i₂ with
    | zero => lia
    | succ i₂' =>
      have hle' : i₁' ≤ i₂' := by lia
      cases c with
      | skip =>
        simp [cevalStep] at hceval ⊢
        exact hceval
      | asgn x a =>
        simp [cevalStep] at hceval ⊢
        exact hceval
      | seq c₁ c₂ =>
        cases h₁ : cevalStep st c₁ i₁' with
        | some st₁ =>
          simp [cevalStep, h₁] at hceval
          simp [cevalStep, ih i₂' st st₁ c₁ hle' h₁]
          exact ih i₂' st₁ st' c₂ hle' hceval
        | none =>
          simp [cevalStep, h₁] at hceval
      | cond b c₁ c₂ =>
        cases hb : b.eval st with
        | true =>
          simp [cevalStep, hb] at hceval ⊢
          exact ih i₂' st st' c₁ hle' hceval
        | false =>
          simp [cevalStep, hb] at hceval ⊢
          exact ih i₂' st st' c₂ hle' hceval
      | whileDo b c =>
        cases hb : b.eval st with
        | true =>
          cases h₁ : cevalStep st c i₁' with
          | some st₁ =>
            simp [cevalStep, hb, h₁] at hceval
            simp [cevalStep, hb, ih i₂' st st₁ c hle' h₁]
            exact ih i₂' st₁ st' _ hle' hceval
          | none =>
            simp [cevalStep, hb, h₁] at hceval
        | false =>
          simp [cevalStep, hb] at hceval ⊢
          exact hceval
```,
  "연습문제 ceval__ceval_step": body => exercise(stars: 3, name: "ceval__cevalStep", body),
  "ceval__ceval_step": ```lean
theorem ceval__cevalStep (c : Com) (st st' : State)
    (hce : st =[ c ]=> st') :
    ∃ i, cevalStep st c i = some st' := by
  induction hce with
  | skip => sorry
  | asgn h => sorry
  | seq h₁ h₂ ih₁ ih₂ => sorry
  | ifTrue hb hc ih => sorry
  | ifFalse hb hc ih => sorry
  | whileFalse hb => sorry
  | whileTrue hb hc hloop ih₁ ih₂ => sorry
```,
  "ceval_and_ceval_step_coincide": ```lean
theorem ceval_and_cevalStep_coincide (c : Com) (st st' : State) :
    (st =[ c ]=> st') ↔ ∃ i, cevalStep st c i = some st' := by
  constructor
  · apply ceval__cevalStep
  · apply cevalStep__ceval
```,
  // 평가의 결정성 다시 보기
  "ceval_deterministic'": ```lean
theorem ceval_deterministic' (c : Com) (st st₁ st₂ : State)
    (he₁ : st =[ c ]=> st₁) (he₂ : st =[ c ]=> st₂) :
    st₁ = st₂ := by
  apply ceval__cevalStep at he₁
  apply ceval__cevalStep at he₂
  obtain ⟨i₁, e₁⟩ := he₁
  obtain ⟨i₂, e₂⟩ := he₂
  apply cevalStep_more (i₂ := i₁ + i₂) at e₁
  apply cevalStep_more (i₂ := i₁ + i₂) at e₂
  rw [e₁] at e₂
  inversion e₂
  rfl
  lia
  lia

end ImpCEvalFun
```,
)

#impcevalfun(..side(ids, parts, tokens: tokens))

// Typechecking: STLC 타입 검사기: 이 판의 몫. 본문은 /common/plf/typechecking.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/plf/typechecking.typ": typechecking
#show: chapter

#let ids = (
  "Typechecking": <plf-Typechecking>,
  "타입 비교": <plf-Typechecking--1>,
  "타입 검사기": <plf-Typechecking--2>,
  "여담: 표기법 개선하기": <plf-Typechecking--3>,
  "성질": <plf-Typechecking--4>,
  "연습문제": <plf-Typechecking--5>,
  "MoreStlc": <plf-MoreStlc>,
)

#let tokens = (
  "has_type": (body: [`HasType`], batchim: true),
  "type_check": (body: [`typeCheck`], batchim: false),
  "Some": (body: [`some`], batchim: true),
  "None": (body: [`none`], batchim: true),
  "T": (body: [`τ`], batchim: false),
  "T₁₁": (body: [`τ₁₁`], batchim: true, rieul: true),
  "T₁₂": (body: [`τ₁₂`], batchim: false),
  "T₁₁→T₁₂": (body: [`τ₁₁ → τ₁₂`], batchim: false),
  "tm": (body: [`Tm`], batchim: true),
  "option": (body: [`Option`], batchim: true),
  "step": (body: [`Step`], batchim: true),
)

#let parts = (
  // Typechecking
  "Typechecking 1": ```lean
namespace Stlc.Typechecking

open scoped MyGetElem Elab
```,
  // 타입 비교
  "eqb_ty": ```lean
def eqbTy (τ₁ τ₂ : Ty) : Bool :=
  match τ₁, τ₂ with
  | .bool, .bool =>
      true
  | .arrow τ₁₁ τ₁₂, .arrow τ₂₁ τ₂₂ =>
      eqbTy τ₁₁ τ₂₁ && eqbTy τ₁₂ τ₂₂
  | _, _ =>
      false
```,
  "타입 비교 1": [
\... 그리고 `eqbTy`가 반환하는 불리언 결과와 그 입력들이 같다는 논리적 명제 사이에 늘 하던 양방향 연결을 세워야 합니다. (사실 Lean에서는 `deriving instance DecidableEq for Ty`라고 쓰기만 해도 이런 비교와 그 올바름이 `DecidableEq` 인스턴스로 자동으로 만들어집니다. 여기서는 그 안에서 일어나는 일을 직접 해 봅니다.)
],
  "eqb_ty_refl": ```lean
theorem eqbTy_refl (τ : Ty) : eqbTy τ τ = true := by
  induction τ with
  | bool => rfl
  | arrow τ₁ τ₂ ih₁ ih₂ => rw [eqbTy, ih₁, ih₂]; rfl

theorem eq_of_eqbTy (τ₁ τ₂ : Ty) (h : eqbTy τ₁ τ₂ = true) : τ₁ = τ₂ := by
  induction τ₁ generalizing τ₂ with
  | bool =>
    cases τ₂ with
    | bool => rfl
    | arrow => contradiction
  | arrow τ₁₁ τ₁₂ ih₁ ih₂ =>
    cases τ₂ with
    | bool => contradiction
    | arrow τ₂₁ τ₂₂ =>
      rw [eqbTy, Bool.and_eq_true] at h
      obtain ⟨h₁, h₂⟩ := h
      rw [ih₁ τ₂₁ h₁, ih₂ τ₂₂ h₂]
```,
  // 타입 검사기
  "type_check": ```lean
namespace FirstTry

def typeCheck (Γ : Context) (t : Tm) : Option Ty :=
  match t with
  | .var x =>
      Γ[x]
  | .abs x τ₂ t₁ =>
      match typeCheck <{ x ↦ τ₂ ; Γ }> t₁ with
      | some τ₁ => some <{ τ₂ → τ₁ }>
      | _ => none
  | .app t₁ t₂ =>
      match typeCheck Γ t₁, typeCheck Γ t₂ with
      | some (.arrow τ₁₁ τ₁₂), some τ₂ =>
          if eqbTy τ₁₁ τ₂ then some τ₁₂ else none
      | _, _ => none
  | .tru =>
      some <{ Bool }>
  | .fls =>
      some <{ Bool }>
  | .ite guard t f =>
      match typeCheck Γ guard with
      | some .bool =>
          match typeCheck Γ t, typeCheck Γ f with
          | some τ₁, some τ₂ =>
              if eqbTy τ₁ τ₂ then some τ₁ else none
          | _, _ => none
      | _ => none

end FirstTry
```,
  // 여담: 표기법 개선하기
  "여담: 표기법 개선하기 1": [
이 알고리즘의 성질을 살펴보기 전에, Haskell 스타일의 "모나드" 표기법을 써서 옵션을 이리저리 넘기는 배관 작업을 간소화해 좀 더 깔끔하게 다시 써 봅시다. Lean에서는 `Option`이 이미 모나드이므로, 이런 표기법을 따로 정의하지 않고 `do` 표기법을 그대로 쓰면 됩니다. 실패할 수도 있는(즉, 옵션을 반환하는) 두 계산을 합성하는 `do let x ← e₁; e₂ x`는 `e₁`에 대한 다음 패턴 매칭과 같습니다.
],
  "여담: 표기법 개선하기 2": ```lean
example (e₁ : Option Nat) (e₂ : Nat → Option Nat) :
    (do let x ← e₁; e₂ x) =
      (match e₁ with
       | some x => e₂ x
       | none => none) := by
  cases e₁ <;> rfl
```,
  "여담: 표기법 개선하기 3": [
또 `Option`에서 `return`과 `failure`는 각각 `some`, `none`과 같습니다.
],
  "여담: 표기법 개선하기 4": ```lean
example : (return 3 : Option Nat) = some 3 := by rfl

example : (failure : Option Nat) = none := by rfl

namespace StlcChecker
```,
  "여담: 표기법 개선하기 5": ```lean
def typeCheck (Γ : Context) (t : Tm) : Option Ty := do
  match t with
  | .var x =>
      match Γ[x] with
      | some τ => return τ
      | none => failure
  | .abs x τ₂ t₁ =>
      let τ₁ ← typeCheck <{ x ↦ τ₂ ; Γ }> t₁
      return <{ τ₂ → τ₁ }>
  | .app t₁ t₂ =>
      let τ₁ ← typeCheck Γ t₁
      let τ₂ ← typeCheck Γ t₂
      match τ₁ with
      | .arrow τ₁₁ τ₁₂ =>
          if eqbTy τ₁₁ τ₂ then return τ₁₂ else failure
      | _ => failure
  | .tru =>
      return <{ Bool }>
  | .fls =>
      return <{ Bool }>
  | .ite guard t₁ t₂ =>
      let τguard ← typeCheck Γ guard
      let τ₁ ← typeCheck Γ t₁
      let τ₂ ← typeCheck Γ t₂
      match τguard with
      | .bool =>
          if eqbTy τ₁ τ₂ then return τ₁ else failure
      | _ => failure
```,
  // 성질
  "type_checking_sound": ```lean
theorem type_checking_sound (Γ : Context) (t : Tm) (τ : Ty)
    (h : typeCheck Γ t = some τ) : <{ Γ ⊢ t ⦂ τ }> := by
  induction t generalizing Γ τ with
  | var x =>
    rw [typeCheck] at h
    cases hx : Γ[x] with
    | none => rw [hx] at h; contradiction
    | some τ' => rw [hx] at h; cases h; exact .var Γ x τ hx
  | app t₁ t₂ ih₁ ih₂ =>
    cases h₁ : typeCheck Γ t₁ with
    | none => simp [typeCheck, h₁] at h
    | some τ₁ =>
      cases h₂ : typeCheck Γ t₂ with
      | none => simp [typeCheck, h₁, h₂] at h
      | some τ₂ =>
        cases τ₁ with
        | bool => simp [typeCheck, h₁, h₂] at h
        | arrow τ₁₁ τ₁₂ =>
          cases heqb : eqbTy τ₁₁ τ₂ with
          | false => simp [typeCheck, h₁, h₂, heqb] at h
          | true =>
            simp [typeCheck, h₁, h₂, heqb] at h
            subst h
            apply eq_of_eqbTy at heqb
            subst heqb
            exact .app Γ τ₁₂ τ₁₁ t₁ t₂ (ih₁ Γ _ h₁) (ih₂ Γ _ h₂)
  | abs x τ₁ t₁ ih =>
    cases h₁ : typeCheck <{ x ↦ τ₁ ; Γ }> t₁ with
    | none => simp [typeCheck, h₁] at h
    | some τ₂ =>
      simp [typeCheck, h₁] at h
      subst h
      exact .abs Γ x τ₂ τ₁ t₁ (ih _ _ h₁)
  | tru => cases h; exact .tru Γ
  | fls => cases h; exact .fls Γ
  | ite t₁ t₂ t₃ ih₁ ih₂ ih₃ =>
    cases h₁ : typeCheck Γ t₁ with
    | none => simp [typeCheck, h₁] at h
    | some τc =>
      cases h₂ : typeCheck Γ t₂ with
      | none => simp [typeCheck, h₁, h₂] at h
      | some τ₂ =>
        cases h₃ : typeCheck Γ t₃ with
        | none => simp [typeCheck, h₁, h₂, h₃] at h
        | some τ₃ =>
          cases τc with
          | arrow => simp [typeCheck, h₁, h₂, h₃] at h
          | bool =>
            cases heqb : eqbTy τ₂ τ₃ with
            | false => simp [typeCheck, h₁, h₂, h₃, heqb] at h
            | true =>
              simp [typeCheck, h₁, h₂, h₃, heqb] at h
              subst h
              apply eq_of_eqbTy at heqb
              subst heqb
              exact .ite Γ t₁ t₂ t₃ τ₂ (ih₁ Γ _ h₁) (ih₂ Γ _ h₂) (ih₃ Γ _ h₃)

theorem type_checking_complete (Γ : Context) (t : Tm) (τ : Ty)
    (h : <{ Γ ⊢ t ⦂ τ }>) : typeCheck Γ t = some τ := by
  induction h with
  | var Γ x τ₁ h => rw [typeCheck, h]; rfl
  | abs Γ x τ₁ τ₂ t₁ h ih => rw [typeCheck, ih]; rfl
  | app Γ τ₁ τ₂ t₁ t₂ h₁ h₂ ih₁ ih₂ =>
    rw [typeCheck, ih₁, ih₂]
    simp [eqbTy_refl]
  | tru Γ => rfl
  | fls Γ => rfl
  | ite Γ t₁ t₂ t₃ τ₁ h₁ h₂ h₃ ih₁ ih₂ ih₃ =>
    rw [typeCheck, ih₁, ih₂, ih₃]
    simp [eqbTy_refl]

end StlcChecker

end Stlc.Typechecking
```,
  // 연습문제
  "eqb_ty__eq": ```lean
namespace StlcExtended.Typechecking

open scoped MyGetElem Elab

namespace TypecheckerExtensions

def eqbTy (τ₁ τ₂ : Ty) : Bool :=
  match τ₁, τ₂ with
  | .nat, .nat =>
      true
  | .unit, .unit =>
      true
  | .arrow τ₁₁ τ₁₂, .arrow τ₂₁ τ₂₂ =>
      eqbTy τ₁₁ τ₂₁ && eqbTy τ₁₂ τ₂₂
  | .prod τ₁₁ τ₁₂, .prod τ₂₁ τ₂₂ =>
      eqbTy τ₁₁ τ₂₁ && eqbTy τ₁₂ τ₂₂
  | .sum τ₁₁ τ₁₂, .sum τ₂₁ τ₂₂ =>
      eqbTy τ₁₁ τ₂₁ && eqbTy τ₁₂ τ₂₂
  | .list τ₁₁, .list τ₂₁ =>
      eqbTy τ₁₁ τ₂₁
  | _, _ =>
      false

theorem eqbTy_refl (τ : Ty) : eqbTy τ τ = true := by
  induction τ <;> simp [eqbTy, *]

theorem eq_of_eqbTy (τ₁ τ₂ : Ty) (h : eqbTy τ₁ τ₂ = true) : τ₁ = τ₂ := by
  induction τ₁ generalizing τ₂ with
  | nat | unit =>
    cases τ₂ <;> simp [eqbTy] at h ⊢
  | arrow τ₁₁ τ₁₂ ih₁ ih₂ | sum τ₁₁ τ₁₂ ih₁ ih₂ | prod τ₁₁ τ₁₂ ih₁ ih₂ =>
    cases τ₂ <;> simp [eqbTy] at h ⊢
    exact ⟨ih₁ _ h.1, ih₂ _ h.2⟩
  | list τ₁₁ ih =>
    cases τ₂ <;> simp [eqbTy] at h ⊢
    exact ih _ h
```,
  "연습문제 type_check_defn": body => exercise(stars: 4, name: "typeCheck", manual: true, body),
  "manual_grade_for_type_check_defn": ```lean
def typeCheck (Γ : Context) (t : Tm) : Option Ty := do
  match t with
  | .var x =>
      match Γ[x] with
      | some τ => return τ
      | none => failure
  | .abs x₁ τ₁ t₂ =>
      let τ₂ ← typeCheck <{ x₁ ↦ τ₁ ; Γ }> t₂
      return <{ τ₁ → τ₂ }>
  | .app t₁ t₂ =>
      let τ₁ ← typeCheck Γ t₁
      let τ₂ ← typeCheck Γ t₂
      match τ₁ with
      | .arrow τ₁₁ τ₁₂ =>
          if eqbTy τ₁₁ τ₂ then return τ₁₂ else failure
      | _ => failure
  | .const _ =>
      return <{ Nat }>
  | .succ t₁ =>
      let τ₁ ← typeCheck Γ t₁
      match τ₁ with
      | .nat => return <{ Nat }>
      | _ => failure
  | .pred t₁ =>
      let τ₁ ← typeCheck Γ t₁
      match τ₁ with
      | .nat => return <{ Nat }>
      | _ => failure
  | .mult t₁ t₂ =>
      let τ₁ ← typeCheck Γ t₁
      let τ₂ ← typeCheck Γ t₂
      match τ₁, τ₂ with
      | .nat, .nat => return <{ Nat }>
      | _, _ => failure
  | .ite0 guard t f =>
      let τguard ← typeCheck Γ guard
      let τ₁ ← typeCheck Γ t
      let τ₂ ← typeCheck Γ f
      match τguard with
      | .nat => if eqbTy τ₁ τ₂ then return τ₁ else failure
      | _ => failure

  -- 다음 경우들을 완성하세요.

  -- 합
  --  여기를 채우세요
  -- 리스트 (listCase는 이미 주어져 있습니다)
  --  여기를 채우세요
  | .listCase t₀ t₁ x₂₁ x₂₂ t₂ =>
      let τ₀ ← typeCheck Γ t₀
      match τ₀ with
      | .list τ =>
          let τ₁ ← typeCheck Γ t₁
          let τ₂ ← typeCheck <{ x₂₁ ↦ τ ; x₂₂ ↦ [τ] ; Γ }> t₂
          if eqbTy τ₁ τ₂ then return τ₁ else failure
      | _ => failure
  -- 유닛
  --  여기를 채우세요
  -- 쌍
  --  여기를 채우세요
  -- let
  --  여기를 채우세요
  -- fix
  --  여기를 채우세요
  | _ => none  -- ... 그리고 연습문제를 완성하면 이 줄을 지우세요.
```,
  "invert_typecheck": ```lean
section

-- 아래 택틱들은 Rocq 판과 마찬가지로 가설 `h`를 이름으로 직접 가리킵니다.
set_option hygiene false

/-- `invert_typecheck Γ t τ`는 가설 `h`에 나타나는 `typeCheck Γ t`의
결과로 경우를 나눕니다. 결과가 `none`이면 `h`에서 모순이 나오고,
`some τ`이면 `h`를 그만큼 단순화한 다음 목표를 자동으로 풀어 봅니다. -/
scoped macro "invert_typecheck " Γ:term:max t:term:max τ:ident : tactic =>
  `(tactic| (
    rcases hτ : typeCheck $Γ $t with _ | $τ:ident <;>
    simp only [hτ, Option.bind_eq_bind, Option.bind_none, Option.bind_some,
      reduceCtorEq] at h
    try (simp at h; subst h; apply_rules using ExtStlcTyping; done)))

/-- `analyze τ τ₁ τ₂`는 타입 `τ`를 생성자별로 나누고(인자에는 `τ₁`, `τ₂`라는
이름을 붙입니다), `h`가 모순이 되는 경우를 없앱니다. -/
scoped macro "analyze " τ:ident τ₁:ident τ₂:ident : tactic =>
  `(tactic| (
    rcases $τ:ident with ⟨$τ₁, $τ₂⟩ | _ | ⟨$τ₁, $τ₂⟩ | $τ₁ | _ | ⟨$τ₁, $τ₂⟩ <;>
    try (simp at h; done)))

/-- `fully_invert_typecheck Γ t τ τ₁ τ₂`는 `invert_typecheck`과
`analyze`를 차례로 한 다음 목표를 자동으로 풀어 봅니다. -/
scoped macro "fully_invert_typecheck " Γ:term:max t:term:max τ:ident τ₁:ident τ₂:ident :
    tactic =>
  `(tactic| (
    invert_typecheck $Γ $t $τ
    analyze $τ $τ₁ $τ₂ <;>
    try (simp at h; subst h; apply_rules using ExtStlcTyping; done)))

/-- `case_equality σ τ`는 `eqbTy σ τ`의 값으로 경우를 나눕니다.
`false`이면 `h`에서 모순이 나오고, `true`이면 `σ = τ`를 얻어 목표를 풉니다. -/
scoped macro "case_equality " σ:ident τ:ident : tactic =>
  `(tactic| (
    cases heqb : eqbTy $σ $τ <;> simp [heqb] at h
    subst h
    apply eq_of_eqbTy at heqb
    subst heqb
    apply_rules using ExtStlcTyping))

end
```,
  "연습문제 ext_type_checking_sound": body => exercise(stars: 2, name: "type_checking_sound", body),
  "연습문제 1": ```lean
theorem type_checking_sound (Γ : Context) (t : Tm) (τ : Ty)
    (h : typeCheck Γ t = some τ) : <{ Γ ⊢ t ⦂ τ }> := by
  induction t generalizing Γ τ with (simp only [typeCheck] at h)
  | var x =>
    cases hx : Γ[x] with
    | none => simp [hx] at h
    | some τ' =>
      simp [hx] at h
      subst h
      apply_rules using ExtStlcTyping
  | app t₁ t₂ ih₁ ih₂ =>
    invert_typecheck Γ t₁ τ₁
    invert_typecheck Γ t₂ τ₂
    analyze τ₁ τ₁₁ τ₁₂
    case_equality τ₁₁ τ₂
  | abs x τ₁ t₀ ih =>
    invert_typecheck <{ x ↦ τ₁ ; Γ }> t₀ τ₀
  | const n =>
    simp at h
    subst h
    apply_rules using ExtStlcTyping
  | succ t₁ ih =>
    fully_invert_typecheck Γ t₁ τ₁ τ₁₁ τ₁₂
  | pred t₁ ih =>
    fully_invert_typecheck Γ t₁ τ₁ τ₁₁ τ₁₂
  | mult t₁ t₂ ih₁ ih₂ =>
    invert_typecheck Γ t₁ τ₁
    invert_typecheck Γ t₂ τ₂
    analyze τ₁ τ₁₁ τ₁₂ <;> analyze τ₂ τ₂₁ τ₂₂
    simp at h
    subst h
    apply_rules using ExtStlcTyping
  | ite0 t₁ t₂ t₃ ih₁ ih₂ ih₃ =>
    invert_typecheck Γ t₁ τ₁
    invert_typecheck Γ t₂ τ₂
    invert_typecheck Γ t₃ τ₃
    cases τ₁ <;> try (simp at h; done)
    case_equality τ₂ τ₃
  -- 다음 경우들을 완성하세요.
  -- 합
  --  여기를 채우세요
  -- 리스트 (listCase는 이미 주어져 있습니다)
  --  여기를 채우세요
  | listCase t₁ t₂ x₃₁ x₃₂ t₃ ih₁ ih₂ ih₃ =>
    fully_invert_typecheck Γ t₁ τ₁ τ₁₁ τ₁₂
    invert_typecheck Γ t₂ τ₂
    invert_typecheck <{ x₃₁ ↦ τ₁₁ ; x₃₂ ↦ [τ₁₁] ; Γ }> t₃ τ₃
    case_equality τ₂ τ₃
  -- 유닛
  --  여기를 채우세요
  -- 쌍
  --  여기를 채우세요
  -- let
  --  여기를 채우세요
  -- fix
  --  여기를 채우세요
  | _ => sorry
```,
  "연습문제 ext_type_checking_complete": body => exercise(stars: 2, name: "type_checking_complete", body),
  "type_checking_complete": ```lean
theorem type_checking_complete (Γ : Context) (t : Tm) (τ : Ty)
    (h : <{ Γ ⊢ t ⦂ τ }>) : typeCheck Γ t = some τ := by
  induction h with (try simp_all [typeCheck, eqbTy_refl])
  -- 참조 해답에서는 위의 증명 스크립트면 충분합니다.
  | _ => sorry
```,
  "연습문제 2": ```lean
end TypecheckerExtensions
```,
  "연습문제 3": ```lean
namespace StepFunction
```,
  "연습문제 valuef_defn": body => exercise(stars: 2, name: "valuef", optional: true, manual: true, body),
  "valuef": ```lean
-- 먼저 `IsValue`도 함수로 다시 정의해야 합니다.
def valuef (t : Tm) : Bool :=
  match t with
  | .var _ => false
  | .abs _ _ _ => true
  | .app _ _ => false
  | .const _ => true
  | .succ _ | .pred _ | .mult _ _ | .ite0 _ _ _ => false
  -- 다음 경우들을 완성하세요
  -- 합
  --  여기를 채우세요
  | _ => false  -- ... 그리고 연습문제를 완성하면 이 줄을 지우세요.
```,
  "assert": ```lean
-- 몇 가지 불리언 성질을 간결하게 검사하기 위한 작은 도우미 함수
-- (여기서는 valuef로 어떤 항이 값인지를 검사합니다).
def assert (b : Bool) (a : Option Tm) : Option Tm :=
  if b then a else none
```,
  "연습문제 stepf_defn": body => exercise(stars: 3, name: "stepf", optional: true, manual: true, body),
  "stepf": ```lean
-- Lean 함수로 나타낸 연산 의미론.
def stepf (t : Tm) : Option Tm :=
  match t with
  -- 순수 STLC
  | .var _ => none -- `Step`은 닫힌 항에 대해서만 정의합니다
  | .abs _ _ _ => none -- 추상화는 값입니다
  | .app t₁ t₂ =>
    match stepf t₁, stepf t₂, t₁ with
    | some t₁', _, _ => some <{ t₁' t₂ }>
    -- 그렇지 않으면 t₁은 정규형입니다
    | none, some t₂', _ => assert (valuef t₁) (some <{ t₁ t₂' }>)
    -- 그렇지 않으면 t₁, t₂는 정규형입니다
    | none, none, .abs x _ t₁₁ =>
      assert (valuef t₂) (some <{ [x := t₂] t₁₁ }>)
    | _, _, _ => none
  -- 수
  | .const _ => none -- 수 값
  | .succ t₁ =>
    match stepf t₁, t₁ with
    | some t₁', _ => some <{ succ t₁' }>
    -- 그렇지 않으면 t₁은 정규형입니다
    | none, .const n => some (.const (n + 1))
    | none, _ => none
  | .pred t₁ =>
    match stepf t₁, t₁ with
    | some t₁', _ => some <{ pred t₁' }>
    -- 그렇지 않으면 t₁은 정규형입니다
    | none, .const n => some (.const (n - 1))
    | _, _ => none
  | .mult t₁ t₂ =>
    match stepf t₁, stepf t₂, t₁, t₂ with
    | some t₁', _, _, _ => some <{ t₁' * t₂ }>
    -- 그렇지 않으면 t₁은 정규형입니다
    | none, some t₂', _, _ =>
      assert (valuef t₁) (some <{ t₁ * t₂' }>)
    | none, none, .const n₁, .const n₂ => some (.const (n₁ * n₂))
    | _, _, _, _ => none
  | .ite0 guard t f =>
    match stepf guard, guard with
    | some guard', _ => some <{ if0 guard' then t else f }>
    -- 그렇지 않으면 guard는 정규형입니다
    | none, .const 0 => some t
    | none, .const (_ + 1) => some f
    | _, _ => none
  -- 다음 경우들을 완성하세요.
  -- 합
  --  여기를 채우세요
  -- 리스트 (listCase는 이미 주어져 있습니다)
  --  여기를 채우세요
  | .listCase t₀ t₁ x₂₁ x₂₂ t₂ =>
    match stepf t₀, t₀ with
    | some t₀', _ => some <{ case t₀' of nil => t₁ | x₂₁ :: x₂₂ => t₂ }>
    -- 그렇지 않으면 t₀는 정규형입니다
    | none, .listNil _ => some t₁
    | none, .listCons vh vt =>
      assert (valuef vh) (assert (valuef vt)
        (some <{ [x₂₂ := vt] ([x₂₁ := vh] t₂) }>))
    | none, _ => none
  -- 유닛
  --  여기를 채우세요
  -- 쌍
  --  여기를 채우세요
  -- let
  --  여기를 채우세요
  -- fix
  --  여기를 채우세요
  | _ => none  -- ... 그리고 연습문제를 완성하면 이 줄을 지우세요.
```,
  "연습문제 4": ```lean
-- stepf가 Step과 동치임을 증명하기 위해, 먼저
-- 중간 보조정리 몇 개부터 시작합니다.

-- valuef가 IsValue에 대해 건전하고 완전함을 보입니다.
```,
  "연습문제 sound_valuef": body => exercise(stars: 2, name: "sound_valuef", optional: true, body),
  "sound_valuef": ```lean
-- valuef는 IsValue에 대해 건전합니다
theorem sound_valuef (t : Tm) (h : valuef t = true) : t.IsValue := by
  sorry
```,
  "연습문제 complete_valuef": body => exercise(stars: 2, name: "complete_valuef", optional: true, body),
  "complete_valuef": ```lean
-- valuef는 IsValue에 대해 완전합니다.
-- 이 귀납법에 의한 증명은 단순화만으로 아주 쉽게 끝납니다.
theorem complete_valuef (t : Tm) (h : t.IsValue) : valuef t = true := by
  sorry
```,
  "sound_stepf": ```lean
-- stepf의 건전성:
--
--   theorem sound_stepf (t t' : Tm) (h : stepf t = some t') : t ⟶ t'
--
-- t에 대한 귀납법으로 증명합니다. 각 경우의 처리는 다음의
-- 택틱 auto_stepf로 자동화합니다.
scoped syntax "auto_stepf " ident : tactic

set_option hygiene false in
macro_rules
  | `(tactic| auto_stepf $h:ident) => `(tactic| first
      -- 1단계: 모든 경우에 가설 h : stepf t = some t' 의 좌변은
      -- (어떤 u에 대해) match u with ... 와 assert u (...) 의 어떤
      -- 조합으로 단순화됩니다. split은 h 안의 match나 if 하나로 경우를
      -- 나누고, assert는 펼치면 if가 됩니다. 나뉜 모든 경우에 이 단계를
      -- 할 수 있는 한 계속 반복합니다.
      | (split at $h:ident <;> auto_stepf $h)
      | (simp only [assert] at $h:ident; auto_stepf $h)
      -- 2단계: 이제 h : none = some t' 또는 some (...) = some t' 중
      -- 하나가 남습니다. 앞의 것은 모순이고, 뒤의 것은 h를 풀어 헤친 다음
      -- 귀납 가설들과 sound_valuef를 간단히 조합하기만 하면 됩니다.
      | contradiction
      | (cases $h:ident; solve_by_elim [sound_valuef] using ExtStlcEval))
```,
  "연습문제 sound_stepf": body => exercise(stars: 2, name: "sound_stepf", optional: true, body),
  "연습문제 5": ```lean
-- stepf의 건전성.
theorem sound_stepf (t t' : Tm) (h : stepf t = some t') : t ⟶ t' := by
  induction t generalizing t' with (simp only [stepf] at h; try auto_stepf h)
  -- 참조 해답에서는 위의 증명 스크립트면 충분합니다.
  | _ => sorry
```,
  "연습문제 value_stepf_nf": body => exercise(stars: 2, name: "value_stepf_nf", optional: true, body),
  "value_stepf_nf": ```lean
-- 이제 완전성을 위해서는 또 다른 보조정리가 유용합니다.
-- 모든 값은 stepf에 대해 정규형이라는 것입니다.
theorem value_stepf_nf (t : Tm) (h : t.IsValue) : stepf t = none := by
  sorry
```,
  "연습문제 complete_stepf": body => exercise(stars: 2, name: "complete_stepf", optional: true, body),
  "complete_stepf": ```lean
-- stepf의 완전성.
theorem complete_stepf (t t' : Tm) (h : t ⟶ t') : stepf t = some t' := by
  sorry
```,
  "연습문제 6": ```lean
end StepFunction
```,
  "연습문제 stlc_impl": body => exercise(stars: 5, name: "stlc_impl", optional: true, body),
  "연습문제 7": [
_Logical Foundations_의 #xlink(<lf-ImpParser>)[ImpParser] 장에서 설명한 Imp 파서를 길잡이 삼아, 문자열로 주어진 확장 STLC 프로그램을 `Tm`으로 읽어 들이는 파서를 만들어 보세요. (이 장에서 쓰는 `<{ … }>` 표기법도 파서이지만, 이것은 Lean 소스를 컴파일할 때 동작합니다. 여기서 만들 파서는 실행 중에 문자열을 읽습니다.) 그리고 이것을 위 연습문제들의 타입 검사 함수 및 단계 함수와 결합해 이 언어를 위한 완전한 타입 검사기와 인터프리터를 만드세요.
],
  "연습문제 8": ```lean
namespace StlcImpl

open TypecheckerExtensions StepFunction

--  여기를 채우세요

end StlcImpl

end StlcExtended.Typechecking
```,
  "연습문제 9": none,
)

#typechecking(..side(ids, parts, tokens: tokens))

// StlcProp: STLC의 성질: 이 판의 몫. 본문은 /common/plf/stlcprop.typ에 있고, 이 파일은 이 판의 레이블(ids),
// 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/plf/stlcprop.typ": stlcprop
#show: chapter

#let ids = (
  "StlcProp": <plf-StlcProp>,
  "정준형": <plf-StlcProp--1>,
  "진행": <plf-StlcProp--2>,
  "보존": <plf-StlcProp--3>,
  "약화 보조정리": <plf-StlcProp--3-1>,
  "치환 보조정리": <plf-StlcProp--3-2>,
  "주 정리": <plf-StlcProp--3-3>,
  "타입 건전성": <plf-StlcProp--4>,
  "타입의 유일성": <plf-StlcProp--5>,
  "문맥 불변성 (선택 사항)": <plf-StlcProp--6>,
  "추가 연습문제": <plf-StlcProp--7>,
  "연습문제: 산술이 있는 STLC": <plf-StlcProp--7-1>,
  "Types": <plf-Types>,
)

#let tokens = (
  "|-- t ∈ T": [`∅ ⊢ t ⦂ τ`],
  "T_Var": [`HasType.var`],
  "T_True, T_False, T_Abs": [`HasType.tru`, `HasType.fls`, `HasType.abs`],
  "T_App": (body: [`HasType.app`], batchim: true),
  "t₁ t₂": (body: [`t₁ t₂`], batchim: false),
  "T₂": [`τ₂`],
  "|-- t₁ ∈ T₂ → T": (body: [`∅ ⊢ t₁ ⦂ τ₂ → τ`], batchim: true),
  "|-- t₂ ∈ T₂": (body: [`∅ ⊢ t₂ ⦂ τ₂`], batchim: false),
  "ST_App1": [`Step.app1`],
  "T_If": (body: [`HasType.ite`], batchim: true),
  "t = if t₁ then t₂ else t₃": (body: [`t = if t₁ then t₂ else t₃`], batchim: true),
  "ST_If": [`Step.ifStep`],
  "ST_AppAbs": [`Step.appAbs`],
  "Gamma": (body: [`Γ`], batchim: false),
  "U": (body: [`τ'`], batchim: true),
  "T": (body: [`τ`], batchim: false),
  "x⊢>U; Gamma |-- t ∈ T": (body: [`x ↦ τ' ; Γ ⊢ t ⦂ τ`], batchim: true),
  "|-- v ∈ U": (body: [`∅ ⊢ v ⦂ τ'`], batchim: true),
  "Gamma |-- [x:=v]t ∈ T": [`Γ ⊢ [x:=v]t ⦂ τ`],
  "t = x": (body: [`t = x`], batchim: true),
  "x⊢>U; Gamma |-- x ∈ T": (body: [`x ↦ τ' ; Γ ⊢ x ⦂ τ`], batchim: false),
  "U = T": (body: [`τ' = τ`], batchim: false),
  "[x:=v]x = v": (body: [`[x:=v]x = v`], batchim: false),
  "x⊢>U; Gamma": [`x ↦ τ' ; Γ`],
  "\\y:S, t₀": (body: [`λy:σ. t₀`], batchim: true),
  "T = S→T₁": (body: [`τ = σ → τ₁`], batchim: true),
  "Gamma'": (body: [`Γ'`], batchim: true),
  "T₀": [`τ₀`],
  "x⊢>U; Gamma' |-- t₀ ∈ T₀": (body: [`x ↦ τ' ; Γ' ⊢ t₀ ⦂ τ₀`], batchim: true),
  "Gamma' |-- [x:=v]t₀ ∈ T₀": [`Γ' ⊢ [x:=v]t₀ ⦂ τ₀`],
  "y⊢>S; x⊢>U; Gamma |-- t₀ ∈ T₁": [`y ↦ σ ; x ↦ τ' ; Γ ⊢ t₀ ⦂ τ₁`],
  "x = y": (body: [`x = y`], batchim: false),
  "[x:=v]t = t": (body: [`[x:=v]t = t`], batchim: true),
  "Gamma |-- t ∈ T": [`Γ ⊢ t ⦂ τ`],
  "T_Abs": (body: [`HasType.abs`], batchim: false),
  "y⊢>S; Gamma |-- t₀ ∈ T₁": [`y ↦ σ ; Γ ⊢ t₀ ⦂ τ₁`],
  "x = y (2)": (body: [`x = y`], batchim: true),
  "x ≠ y": (body: [`x ≠ y`], batchim: false),
  "y⊢>S; Gamma |-- [x:=v]t₀ ∈ T₁": (body: [`y ↦ σ ; Γ ⊢ [x:=v]t₀ ⦂ τ₁`], batchim: true),
  "x ≠ y (2)": (body: [`x ≠ y`], batchim: true),
  "y⊢>S; x⊢>U; Gamma = x⊢>U; y⊢>S; Gamma": [`y ↦ σ ; x ↦ τ' ; Γ = x ↦ τ' ; y ↦ σ ; Γ`],
  "x⊢>U; y⊢>S; Gamma |-- t₀ ∈ T₁": [`x ↦ τ' ; y ↦ σ ; Γ ⊢ t₀ ⦂ τ₁`],
  "Gamma' = y⊢>S; Gamma": (body: [`Γ' = y ↦ σ ; Γ`], batchim: false),
  "T_Var, T_Abs, T_True, T_False": (body: [`HasType.var`, `HasType.abs`, `HasType.tru`, `HasType.fls`], batchim: false),
  "t = t₁ t₂": (body: [`t = t₁ t₂`], batchim: true),
  "|-- t₁ ∈ T₂→T": (body: [`∅ ⊢ t₁ ⦂ τ₂ → τ`], batchim: false),
  "t₁ --> t₁'": (body: [`t₁ ⟶ t₁'`], batchim: true),
  "|-- t₁' ∈ T₂→T": (body: [`∅ ⊢ t₁' ⦂ τ₂ → τ`], batchim: true),
  "t₂ --> t₂'": (body: [`t₂ ⟶ t₂'`], batchim: true),
  "|-- t₂' ∈ T₂": [`∅ ⊢ t₂' ⦂ τ₂`],
  "ST_App2": [`Step.app2`],
  "t₁ = \\x:T₀,t₀": (body: [`t₁ = λx:τ₀. t₀`], batchim: true),
  "[x₀:=t₂]t₀": [`[x:=t₂]t₀`],
  "|-- t₁ ∈ Bool, |-- t₂ ∈ T₁, |-- t₃ ∈ T₁": (body: [`∅ ⊢ t₁ ⦂ Bool`, `∅ ⊢ t₂ ⦂ τ₁`, `∅ ⊢ t₃ ⦂ τ₁`], batchim: true),
  "|-- t₁' ∈ Bool": (body: [`∅ ⊢ t₁' ⦂ Bool`], batchim: true),
  "|-- t₂' ∈ T₁": (body: [`∅ ⊢ t₂' ⦂ τ₁`], batchim: true),
  "t₃ --> t₃'": (body: [`t₃ ⟶ t₃'`], batchim: true),
  "|-- t₃' ∈ T₁": [`∅ ⊢ t₃' ⦂ τ₁`],
  "ST_IfTrue": (body: [`Step.ifTrue`], batchim: false),
  "ST_IfFalse": [`Step.ifFalse`],
  "t --> t'": (body: [`t ⟶ t'`], batchim: true),
  "empty |-- t' ∈ T": (body: [`∅ ⊢ t' ⦂ τ`], batchim: false),
  "empty |-- t ∈ T": [`∅ ⊢ t ⦂ τ`],
  "\\x:T→U, x y": [`λX:τ → τ'. X Y`],
  "y": (body: [`Y`], batchim: false),
  "x": (body: [`X`], batchim: false),
  "(\\x:T→U, x y) x": [`(λX:τ → τ'. X Y) X`],
  "\\x:T→U, \\y:T, x y": [`λX:τ → τ'. λY:τ. X Y`],
  "appears_free_in": [`∈ᶠ`],
  "afi_var": (body: [`AppearsFreeIn.var`], batchim: true),
  "afi_app1": (body: [`AppearsFreeIn.app1`], batchim: true),
  "afi_abs": [`AppearsFreeIn.abs`],
  "t = \\y:T₁,t₁": (body: [`t = λy:τ₁. t₁`], batchim: true),
  "y⊢>T₁; Gamma": (body: [`y ↦ τ₁ ; Γ`], batchim: false),
  "update_neq": (body: [`PartialMap.update_neq`], batchim: false),
  "Gamma x = T": [`Γ x = τ`],
  "Gamma' x = T": [`Γ' x = τ`],
  "Gamma' |-- t ∈ T": [`Γ' ⊢ t ⦂ τ`],
  "t = \\y:T₂, t₁": (body: [`t = λy:τ₂. t₁`], batchim: true),
  "T = T₂ → T₁": (body: [`τ = τ₂ → τ₁`], batchim: true),
  "y⊢>T₂; Gamma |-- t₁ ∈ T₁": [`y ↦ τ₂ ; Γ ⊢ t₁ ⦂ τ₁`],
  "Gamma''": (body: [`Γ''`], batchim: true),
  "y⊢>T₂; Gamma": (body: [`y ↦ τ₂ ; Γ`], batchim: false),
  "T₁": (body: [`τ₁`], batchim: true),
  "Gamma' |-- \\y:T₂, t₁ ∈ T₂ → T₁": [`Γ' ⊢ λy:τ₂. t₁ ⦂ τ₂ → τ₁`],
  "y⊢>T₂; Gamma' |-- t₁ ∈ T₁": [`y ↦ τ₂ ; Γ' ⊢ t₁ ⦂ τ₁`],
  "Gamma'' = y⊢>T₂;Gamma'": (body: [`Γ'' = y ↦ τ₂ ; Γ'`], batchim: false),
  "y⊢>T₂;Gamma": (body: [`y ↦ τ₂ ; Γ`], batchim: false),
  "y⊢>T₂;Gamma'": (body: [`y ↦ τ₂ ; Γ'`], batchim: true),
  "y⊢>T₂; Gamma'": (body: [`y ↦ τ₂ ; Γ'`], batchim: true),
  "Admitted": (body: [`sorry`], batchim: false),
  "step": [`Step`],
)

#let parts = (
  // StlcProp
  "StlcProp 1": none,
  "StlcProp 2": [
#link(<plf-Stlc>)[Stlc] 장이 끝난 곳에서 이어 가므로, 아래의 내용은 모두 그것이 다루는 정의들과 같은 네임스페이스 안에 들어 있습니다.

```lean
namespace Stlc

open scoped MyGetElem
open scoped Elab
```
],
  // 정준형
  "canonical_forms_bool": ```lean
theorem canonical_forms_bool (t : Tm)
    (hτ : <{ ∅ ⊢ t ⦂ Bool }>) (hv : t.IsValue) :
    t = <{ true }> ∨ t = <{ false }> := by
  cases hv with
  | abs x τ t₁ => cases hτ
  | tru => left; rfl
  | fls => right; rfl

theorem canonical_forms_fun (t : Tm) {τ₁ τ₂ : Ty}
    (hτ : <{ ∅ ⊢ t ⦂ τ₁ → τ₂ }>) (hv : t.IsValue) :
    ∃ x u, t = <{ λ x : τ₁ . u }> := by
  cases hv with
  | abs x τ t₁ => cases hτ with | abs _ _ _ _ _ _ =>
    exists x, t₁
  | tru => cases hτ
  | fls => cases hτ
```,
  // 진행
  "progress": none,
  "진행 1": [
- `t₁`이 값이면 `t₂`를 살펴봅니다. 두 번째 하위 유도에 대한 귀납 가설에 따르면 이 항 역시 값이거나 한 단계 진행해야 합니다.

  - `t₂`가 값이라고 합시다. `t₁`은 화살표 타입을 가진 값이므로 람다 추상화여야 합니다. 따라서 `t₁ t₂`는 `Step.appAbs`에 의해 한 단계 진행할 수 있습니다.
  - 그렇지 않으면 `t₂`가 한 단계 진행할 수 있으므로, `Step.app2`에 의해 `t₁ t₂`도 한 단계 진행할 수 있습니다.
],
  "progress 2": ```lean
theorem progress (t : Tm) (τ : Ty) (hτ : <{ ∅ ⊢ t ⦂ τ }>) :
    t.IsValue ∨ ∃ t', t ⟶ t' := by
  generalize hΓ : (∅ : Context) = Γ at hτ
  induction hτ with
  | var Γ x τ₁ h =>
    subst hΓ
    -- 모순: 빈 문맥에서는 변수에 타입을 매길 수 없습니다.
    inversion h
  | abs => left; constructor
  | tru => left; constructor
  | fls => left; constructor
  | app Γ τ₁ τ₂ t₁ t₂ h₁ h₂ ih₁ ih₂ =>
    -- `t = t₁ t₂`. `t₁`이 값인지 한 단계 진행하는지에 따라 경우를 나눕니다.
    subst hΓ
    right
    cases ih₁ (by rfl) with
    | inl hv₁ =>
      cases ih₂ (by rfl) with
      | inl hv₂ =>
        obtain ⟨x, u, rfl⟩ := canonical_forms_fun t₁ h₁ hv₁
        exists <{ [x := t₂] u }>
        constructor
        assumption
      | inr hs₂ =>
        obtain ⟨t₂', h⟩ := hs₂
        exists <{ t₁ t₂' }>
        constructor <;> assumption
    | inr hs₁ =>
      obtain ⟨t₁', h⟩ := hs₁
      exists <{ t₁' t₂ }>
      constructor <;> assumption
  | ite Γ t₁ t₂ t₃ τ₁ h₁ h₂ h₃ ih₁ ih₂ ih₃ =>
    subst hΓ
    right
    cases ih₁ (by rfl) with
    | inl hv₁ =>
      cases canonical_forms_bool t₁ h₁ hv₁ with
      | inl he =>
        subst he
        exists t₂
        constructor
      | inr he =>
        subst he
        exists t₃
        constructor
    | inr hs₁ =>
      obtain ⟨t₁', h⟩ := hs₁
      exists <{ if t₁' then t₂ else t₃ }>
      constructor
      assumption
```,
  "연습문제 progress_from_term_ind": body => exercise(stars: 3, name: "progress_from_term_ind", level: "advanced", body),
  "progress'": ```lean
theorem progress' (t : Tm) (τ : Ty) (hτ : <{ ∅ ⊢ t ⦂ τ }>) :
    t.IsValue ∨ ∃ t', t ⟶ t' := by
  sorry
```,
  "progress' 2": none,
  // 보존
  "보존 1": [
- _치환 보조정리_: 항 `t` 안의 변수 `x`를 (닫혀 있고 타입이 올바른) 항 `s`로 치환해도 `t`의 타입이 보존된다는 보조정리입니다. 증명은 `t`의 형태에 대한 귀납법으로 진행하며, 치환 정의의 모든 경우를 하나하나 살펴보아야 합니다. 이번에는 변수 경우에서, 항 `s`가 빈 문맥에서 타입 `σ`를 가진다는 사실로부터 `s`가 모든 문맥에서 타입 `σ`를 가진다는 사실을 이끌어 내야 함을 알게 됩니다. 이를 위해 다음을 증명합니다\...
],
  // 약화 보조정리
  "weakening": [
먼저 문맥 `Γ`를 "확장"해도 타이핑이 보존됨을 보입니다. (`Typeclasses` 장에서 본 맵 포함 관계 `Γ ⊆ Γ'`을 떠올려 봅시다.)

```lean
theorem weakening {Γ Γ' : Context} {t : Tm} {τ : Ty}
    (hi : Γ ⊆ Γ') (ht : <{ Γ ⊢ t ⦂ τ }>) : <{ Γ' ⊢ t ⦂ τ }> := by
  induction ht generalizing Γ' with
  | var _ x _ h =>
    constructor
    exact hi h
  | abs _ x _ _ _ _ ih =>
    constructor
    apply ih
    apply PartialMap.update_subset
    assumption
  | app _ _ _ _ _ _ _ ih₁ ih₂ =>
    constructor
    · apply ih₁
      exact hi
    · apply ih₂
      exact hi
  | tru => constructor
  | fls => constructor
  | ite _ _ _ _ _ _ _ _ ih₁ ih₂ ih₃ =>
    constructor
    · apply ih₁
      exact hi
    · apply ih₂
      exact hi
    · apply ih₃
      exact hi
```

`apply_rules`를 적절히 사용하면 이 증명을 상당 부분 자동화할 수 있습니다. `with` 뒤의 택틱은 `induction`의 모든 경우에 적용되며, `apply_rules`의 자동화로 모든 경우를 처리합니다. 이것이 동작하려면 이 택틱이 `HasType`의 모든 생성자와 `PartialMap.update_subset` 보조정리를 쓸 수 있게 해 주어야 합니다.

```lean
theorem weakening' {Γ Γ' : Context} {t : Tm} {τ : Ty}
    (hi : Γ ⊆ Γ') (ht : <{ Γ ⊢ t ⦂ τ }>) : <{ Γ' ⊢ t ⦂ τ }> := by
  induction ht generalizing Γ' with
    (apply_rules [PartialMap.update_subset] using StlcTyping)
```
],
  "weakening_empty": ```lean
theorem weakening_empty {Γ : Context} {t : Tm} {τ : Ty}
    (ht : <{ ∅ ⊢ t ⦂ τ }>) :
    <{ Γ ⊢ t ⦂ τ }> := by
  apply weakening (Γ := ∅)
  -- 빈 문맥이 모든 문맥의 부분집합임을 보이는 "수동" 방법입니다:
  -- 빈 문맥에서의 '조회'가 불가능함을 보입니다.
  · intros x b contra
    contradiction
  · assumption
```,
  // 치환 보조정리
  "substitution_preserves_typing": none,
  "치환 보조정리 1": [
- `t`가 적용 `t₁ t₂`이면, 치환의 정의와 귀납 가설들로부터 결과가 곧바로 따라 나옵니다.
],
  "substitution_preserves_typing 2": ```lean
theorem substitution_preserves_typing (Γ : Context) (x : String)
    (τ' : Ty) (t v : Tm) (τ : Ty)
    (hτ : <{ x ↦ τ' ; Γ ⊢ t ⦂ τ }>) (hv : <{ ∅ ⊢ v ⦂ τ' }>) :
    <{ Γ ⊢ [x := v] t ⦂ τ }> := by
  -- `t`에 대한 귀납법으로 증명합니다.
  -- 각 경우에서 `hτ`의 유도를 들여다봅니다.
  induction t generalizing Γ τ with
  | var y =>
    cases hτ with
    | var _ _ _ h =>
      by_cases hxy : x = y
      · subst hxy
        rw [PartialMap.update_eq, Option.some.injEq] at h
        subst h
        rw [subst_var_eq]
        apply weakening_empty
        exact hv
      · rw [PartialMap.update_neq hxy] at h
        rw [subst_var_ne _ _ _ hxy]
        constructor
        exact h
  | app t₁ t₂ ih₁ ih₂ =>
    cases hτ with
    | app _ _ _ _ _ h₁ h₂ =>
      rw [subst_app]
      constructor
      · apply ih₁
        exact h₁
      · apply ih₂
        exact h₂
  | abs y σ t₁ ih =>
    cases hτ with
    | abs _ _ _ _ _ h =>
      by_cases hxy : x = y
      · subst hxy
        rw [subst_abs_eq]
        rw [PartialMap.update_shadow] at h
        constructor
        exact h
      · rw [subst_abs_ne _ _ _ _ _ hxy]
        rw [PartialMap.update_permute (Ne.symm hxy)] at h
        constructor
        apply ih
        exact h
  | tru =>
    cases hτ with
    | tru =>
      rw [subst_tru]
      constructor
  | fls =>
    cases hτ with
    | fls =>
      rw [subst_fls]
      constructor
  | ite c t e ihc iht ihe =>
    cases hτ with
    | ite _ _ _ _ _ h₁ h₂ h₃ =>
      rw [subst_ite]
      constructor
      · apply ihc
        exact h₁
      · apply iht
        exact h₂
      · apply ihe
        exact h₃
```,
  "substitution_preserves_typing_from_typing_ind": [
치환 보조정리는 일종의 "교환 성질"로 볼 수도 있습니다. 직관적으로 말하면, 치환과 타이핑을 어느 순서로 해도 된다는 뜻입니다. 항 `t`와 `v`에 (적절한 문맥 아래에서) 따로따로 타입을 부여한 뒤 치환으로 둘을 합칠 수도 있고, 먼저 치환한 다음 `[x:=v] t`에 타입을 부여할 수도 있습니다. 어느 쪽이든 결과는 같습니다.

#exercise(stars: 3, name: "substitution_preserves_typing_from_typing_ind", level: "advanced")[
substitution#emph[preserves]typing을 항에 대한 귀납법 대신 타이핑 유도에 대한 귀납법으로도 증명할 수 있음을 보이세요.

```lean
theorem substitution_preserves_typing_from_typing_ind (Γ : Context)
    (x : String) (τ' : Ty) (t v : Tm) (τ : Ty)
    (hτ : <{ x ↦ τ' ; Γ ⊢ t ⦂ τ }>) (hv : <{ ∅ ⊢ v ⦂ τ' }>) :
    <{ Γ ⊢ [x := v] t ⦂ τ }> := by
  sorry
```
]
],
  // 주 정리
  "preservation": none,
  "주 정리 1": [
- `t₁ t₂`가 `Step.app1`에 의해 한 단계 진행하고 `t₁`이 `t₁'`으로 한 단계 진행한다면, 첫 번째 귀납 가설에 따라 `t₁'`은 `t₁`과 같은 타입을 가지며(`∅ ⊢ t₁' ⦂ τ₂ → τ`), 따라서 `HasType.app`에 의해 `t₁' t₂`는 타입 `τ`를 가집니다.
],
  "preservation 2": ```lean
theorem preservation (t t' : Tm) (τ : Ty)
    (hτ : <{ ∅ ⊢ t ⦂ τ }>) (hs : t ⟶ t') : <{ ∅ ⊢ t' ⦂ τ }> := by
  generalize hΓ : (∅ : Context) = Γ at hτ
  induction hτ generalizing t' with
  | var => cases hs
  | abs => cases hs
  | tru => cases hs
  | fls => cases hs
  | app Γ τ₁ τ₂ t₁ t₂ h₁ h₂ ih₁ ih₂ =>
    subst hΓ
    cases hs with
    | appAbs _ _ _ _ _ =>
      -- 유일하게 흥미로운 경우: 원하는 결과가 바로
      -- 치환 보조정리입니다.
      cases h₁ with
      | abs _ _ _ _ _ hb =>
        apply substitution_preserves_typing
        · exact hb
        · exact h₂
    | app1 _ t₁' _ h =>
      constructor
      · apply ih₁
        · exact h
        · rfl
      · exact h₂
    | app2 _ _ t₂' _ h =>
      constructor
      · exact h₁
      · apply ih₂
        · exact h
        · rfl
  | ite Γ t₁ t₂ t₃ τ₁ h₁ h₂ h₃ ih₁ ih₂ ih₃ =>
    subst hΓ
    cases hs with
    | ifTrue => exact h₂
    | ifFalse => exact h₃
    | ifStep _ t₁' _ _ h =>
      constructor
      · apply ih₁
        · exact h
        · rfl
      · exact h₂
      · exact h₃
```,
  "연습문제 subject_expansion_stlc": body => exercise(stars: 2, name: "subject_expansion_stlc", manual: true, body),
  "not_subject_expansion": [
```lean
theorem not_subject_expansion :
    ∃ (t t' : Tm) (τ : Ty),
      t ⟶ t' ∧ <{ ∅ ⊢ t' ⦂ τ }> ∧ ¬ <{ ∅ ⊢ t ⦂ τ }> := by
    -- 힌트: STLC에서 반례를 제시할 때는 각 증인을
    -- `exists <{ … }>`로 주세요. 이 방법은 `<{true}>`와 `<{ Bool }>`처럼
    -- 항과 타입 모두에 통합니다.
    sorry
```

다른 방식의 진술입니다.
],
  "manual_grade_for_subject_expansion_stlc": none,
  // 타입 건전성
  "타입 건전성 1": none,
  "연습문제 type_soundness": body => exercise(stars: 2, name: "type_soundness", optional: true, body),
  "Tm.IsStuck": ```lean
def Tm.IsStuck (t : Tm) : Prop := IsNormalForm Step t ∧ ¬ t.IsValue

theorem type_soundness (t t' : Tm) (τ : Ty)
    (hτ : <{ ∅ ⊢ t ⦂ τ }>) (hm : t ⟶* t') : ¬ t'.IsStuck := by
  intro hst
  obtain ⟨hnf, hnv⟩ := hst
  induction hm with
  | refl u =>
    sorry
  | step u w z h₁ _ ih =>
    sorry
```,
  "stuck": none,
  // 타입의 유일성
  "타입의 유일성 1": none,
  "연습문제 unique_types": body => exercise(stars: 3, name: "unique_types", optional: true, body),
  "unique_types": ```lean
theorem unique_types (Γ : Context) (e : Tm) (τ τ' : Ty)
    (h : <{ Γ ⊢ e ⦂ τ }>) (h' : <{ Γ ⊢ e ⦂ τ' }>) : τ = τ' := by
  sorry
```,
  "unique_types 2": none,
  // 문맥 불변성 (선택 사항)
  "문맥 불변성 (선택 사항) 1": [
좀 더 기술적으로 말하면, 항 `t` 안에 `X`로 이름 붙은 추상화 아래에 있지 않은 `X`의 출현이 하나라도 있으면, 변수 `X`가 항 `t`에 _자유롭게 나타난다_고 합니다. 예를 들면 다음과 같습니다.
],
  "appears_free_in": [
이것을 도식적으로 `x ∈ᶠ t`라고 쓰고, 이 관계를 "`x`는 `t`의 자유 변수 중 하나이다"라고 읽습니다. 형식적으로는 다음과 같습니다.

```lean
section
set_option hygiene false in
local infix:50 " ∈ᶠ " => AppearsFreeIn

inductive AppearsFreeIn (x : String) : Tm → Prop where
  | var : x ∈ᶠ (Tm.var x)
  | app1 (t₁ t₂ : Tm) (h : x ∈ᶠ t₁) : x ∈ᶠ <{ t₁ t₂ }>
  | app2 (t₁ t₂ : Tm) (h : x ∈ᶠ t₂) : x ∈ᶠ <{ t₁ t₂ }>
  | abs (y : String) (τ₁ : Ty) (t₁ : Tm) (hne : y ≠ x) (h : x ∈ᶠ t₁) :
      x ∈ᶠ <{ λ y : τ₁ . t₁ }>
  | ite1 (t₁ t₂ t₃ : Tm) (h : x ∈ᶠ t₁) :
      x ∈ᶠ <{ if t₁ then t₂ else t₃ }>
  | ite2 (t₁ t₂ t₃ : Tm) (h : x ∈ᶠ t₂) :
      x ∈ᶠ <{ if t₁ then t₂ else t₃ }>
  | ite3 (t₁ t₂ t₃ : Tm) (h : x ∈ᶠ t₃) :
      x ∈ᶠ <{ if t₁ then t₂ else t₃ }>
end

scoped infix:50 " ∈ᶠ " => AppearsFreeIn
```
],
  "closed": ```lean
def Tm.Closed (t : Tm) : Prop := ∀ x, ¬ x ∈ᶠ t
```,
  "문맥 불변성 (선택 사항) 2": none,
  "연습문제 afi": body => exercise(stars: 1, name: "afi", optional: true, manual: true, body),
  "manual_grade_for_afi": none,
  "free_in_context": none,
  "free_in_context 2": [
#exercise(stars: 2, name: "free_in_context")[
다음 증명을 완성하세요.

```lean
theorem free_in_context (x : String) (t : Tm) (τ : Ty) (Γ : Context)
    (ha : x ∈ᶠ t) (hτ : <{ Γ ⊢ t ⦂ τ }>) : ∃ τ', Γ[x] = some τ' := by
  induction ha generalizing Γ τ with
  | var =>
    cases hτ with
    | var _ _ _ h =>
      constructor
      exact h
  | app1 _ _ _ ih =>
    cases hτ with
    | app _ _ _ _ _ h₁ _ =>
      apply ih
      exact h₁
  | app2 _ _ _ ih =>
    cases hτ with
    | app _ _ _ _ _ _ h₂ =>
      apply ih
      exact h₂
  | abs y _ _ hne _ ih =>
    sorry
  | ite1 _ _ _ _ ih =>
    cases hτ with
    | ite _ _ _ _ _ h₁ _ _ =>
      apply ih
      exact h₁
  | ite2 _ _ _ _ ih =>
    cases hτ with
    | ite _ _ _ _ _ _ h₂ _ =>
      apply ih
      exact h₂
  | ite3 _ _ _ _ ih =>
    cases hτ with
    | ite _ _ _ _ _ _ _ h₃ =>
      apply ih
      exact h₃
```
]
],
  "typable_empty__closed": [
#exercise(stars: 2, name: "typable_empty_closed", optional: true)[
```lean
theorem typable_empty_closed (t : Tm) (τ : Ty)
    (hτ : <{ ∅ ⊢ t ⦂ τ }>) : t.Closed := by
  sorry
```
]

마지막으로 _문맥 불변성_을 세웁니다. 이 성질은 어떤 타이핑 관계 `Γ ⊢ t ⦂ τ`의 증명이 있는데 `Γ`를 다른 문맥 `Γ'`으로 바꿔야 하는 경우에 유용합니다. 언제 이렇게 해도 안전할까요? 직관적으로, 적어도 `Γ'`이 `t`에 자유롭게 나타나는 모든 변수에 `Γ`와 같은 타입을 부여해야 합니다. 사실 필요한 조건은 이것뿐입니다.
],
  "문맥 불변성 (선택 사항) 3": [
- 마지막 규칙이 `HasType.app`이었다면 `t = t₁ t₂`이고, `Γ ⊢ t₁ ⦂ τ₂ → τ`이며 `Γ ⊢ t₂ ⦂ τ₂`입니다. 한 귀납 가설은 모든 문맥 `Γ'`에 대해, `Γ'`이 `t₁`의 자유 변수에 대해 `Γ`와 일치하면 `Γ'` 아래에서 `t₁`이 타입 `τ₂ → τ`를 가진다고 말합니다. `t₂`에 대해서도 비슷한 귀납 가설이 있습니다. `Γ'`이 `t₁ t₂`의 모든 자유 변수에 대해 `Γ`와 일치한다는 가정 아래에서, `t₁ t₂`도 `Γ'` 아래에서 타입 `τ`를 가짐을 보여야 합니다. `HasType.app`에 의해 `t₁`과 `t₂`가 각각 `Γ'` 아래에서 `Γ` 아래에서와 같은 타입을 가짐을 보이면 충분합니다. 그런데 `t₁`의 자유 변수는 모두 `t₁ t₂`에서도 자유 변수이고 `t₂`도 마찬가지입니다. 따라서 원하는 결과는 귀납 가설들로부터 따라 나옵니다.
],
  "context_invariance": [
#exercise(stars: 3, name: "context_invariance", optional: true)[
다음 증명을 완성하세요.

```lean
theorem context_invariance (Γ Γ' : Context) (t : Tm) (τ : Ty)
    (hτ : <{ Γ ⊢ t ⦂ τ }>) (hf : ∀ x, x ∈ᶠ t → Γ[x] = Γ'[x]) :
    <{ Γ' ⊢ t ⦂ τ }> := by
  induction hτ generalizing Γ' with
  | var _ x _ h =>
    sorry
  | abs _ y _ _ _ _ ih =>
    sorry
  | app _ _ _ t₁ t₂ _ _ ih₁ ih₂ =>
    sorry
  | tru => constructor
  | fls => constructor
  | ite _ t₁ t₂ t₃ _ _ _ _ ih₁ ih₂ ih₃ =>
    constructor
    · apply ih₁
      intro z hz
      apply hf
      apply AppearsFreeIn.ite1
      exact hz
    · apply ih₂
      intro z hz
      apply hf
      apply AppearsFreeIn.ite2
      exact hz
    · apply ih₃
      intro z hz
      apply hf
      apply AppearsFreeIn.ite3
      exact hz
```
]
],
  // 추가 연습문제
  "추가 연습문제 1": none,
  "연습문제 progress_preservation_statement": body => exercise(stars: 1, name: "progress_preservation_statement", optional: true, manual: true, body),
  "progress_statement": ```
theorem progress_statement :
    FILL IN HERE := by
  apply progress

theorem preservation_statement :
    FILL IN HERE := by
  apply preservation
```,
  "manual_grade_for_progress_preservation_statement": none,
  "연습문제 stlc_variation1": body => exercise(stars: 2, name: "stlc_variation1", manual: true, body),
  "추가 연습문제 2": [
#display(centered: true, ```
-------  (zap)
t ⟶ zap
```)

타이핑 규칙은 다음과 같습니다.

#display(centered: true, ```
-----------  (zap)
Γ ⊢ zap ⦂ τ
```)
],
  "추가 연습문제 3": [
- 진행
],
  "manual_grade_for_stlc_variation1": none,
  "연습문제 stlc_variation2": body => exercise(stars: 2, name: "stlc_variation2", manual: true, body),
  "추가 연습문제 4": [
이번에는 다음과 같은 축약 규칙들을 가진 새 항 `foo`를 추가한다고 합시다.

#display(centered: true, ```
---------------   (foo1)
(λx:τ. x) ⟶ foo

----------------  (foo2)
      foo ⟶ true
```)
],
  "추가 연습문제 5": [
- 진행
],
  "추가 연습문제 6": [
#exercise(stars: 2, name: "stlc_variation3", manual: true)[
이번에는 `Step` 관계에서 `Step.app1` 규칙을 제거한다고 합시다. 이 규칙이 있을 때 STLC의 다음 성질 중 어떤 것이 여전히 성립할까요? 각 성질에 대해 "여전히 참" 또는 "거짓이 됨"이라고 적으세요. 성질이 거짓이 된다면 반례를 제시하세요.

- `Step`의 결정성

- 진행

- 보존
]

#exercise(stars: 2, name: "stlc_variation4", optional: true)[
이번에는 축약 관계에 다음과 같은 새 규칙을 추가한다고 합시다.

#display(centered: true, ```
--------------------------------  (funnyIfTrue)
(if true then t₁ else t₂) ⟶ true
```)

이 규칙이 있을 때 STLC의 다음 성질 중 어떤 것이 여전히 성립할까요? 각 성질에 대해 "여전히 참" 또는 "거짓이 됨"이라고 적으세요. 성질이 거짓이 된다면 반례를 제시하세요.

- `Step`의 결정성

- 진행

- 보존
]

#exercise(stars: 2, name: "stlc_variation5", optional: true)[
이번에는 타이핑 관계에 다음과 같은 새 규칙을 추가한다고 합시다.

#display(centered: true, ```
Γ ⊢ t₁ ⦂ Bool → Bool → Bool
       Γ ⊢ t₂ ⦂ Bool
---------------------------  (funnyApp)
     Γ ⊢ t₁ t₂ ⦂ Bool
```)

이 규칙이 있을 때 STLC의 다음 성질 중 어떤 것이 여전히 성립할까요? 각 성질에 대해 "여전히 참" 또는 "거짓이 됨"이라고 적으세요. 성질이 거짓이 된다면 반례를 제시하세요.

- `Step`의 결정성

- 진행

- 보존
]

#exercise(stars: 2, name: "stlc_variation6", optional: true)[
이번에는 타이핑 관계에 다음과 같은 새 규칙을 추가한다고 합시다.

#display(centered: true, ```
 Γ ⊢ t₁ ⦂ Bool
 Γ ⊢ t₂ ⦂ Bool
----------------  (funnyApp')
Γ ⊢ t₁ t₂ ⦂ Bool
```)

이 규칙이 있을 때 STLC의 다음 성질 중 어떤 것이 여전히 성립할까요? 각 성질에 대해 "여전히 참" 또는 "거짓이 됨"이라고 적으세요. 성질이 거짓이 된다면 반례를 제시하세요.

- `Step`의 결정성

- 진행

- 보존
]

#exercise(stars: 2, name: "stlc_variation7", optional: true)[
STLC의 타이핑 관계에 다음과 같은 새 규칙을 추가한다고 합시다.

#display(centered: true, ```
---------------------  (funnyAbs)
∅ ⊢ λx:Bool. t ⦂ Bool
```)

이 규칙이 있을 때 STLC의 다음 성질 중 어떤 것이 여전히 성립할까요? 각 성질에 대해 "여전히 참" 또는 "거짓이 됨"이라고 적으세요. 성질이 거짓이 된다면 반례를 제시하세요.

- `Step`의 결정성

- 진행

- 보존
]

`stlc_variation7`의 `funnyAbs` 규칙을 추가한 STLC 타이핑 관계와, 이 경우 진행이 성립하지 않는다는 증명입니다.

```lean
end Stlc
```
],
  // 연습문제: 산술이 있는 STLC
  "연습문제: 산술이 있는 STLC 1": [
여기서 추가하는 산술은 #link(<plf-Slang>)[Slang] 장의 산술, 곧 수 상수와 곱셈에 #link(<plf-Types>)[Types] 장의 후자(successor), 전자(predecessor), 0 검사 연산을 더한 것입니다. 새로운 것은 그 연산들이 놓인 환경입니다. 이제 이 연산들은 변수, 추상화, 적용도 갖춘 언어 안에 있으므로, 산술 계산을 함수로 묶어 값처럼 주고받을 수 있습니다.

```lean
namespace StlcArith

open scoped MyGetElem
```
],
  "ty": [
```lean
inductive Ty where
  | arrow (τ₁ τ₂ : Ty)
  | nat
```

항에는 자연수 상수와 함께 후자, 전자, 곱셈, 0 검사를 추가합니다.

```lean
inductive Tm where
  | var (x : String)
  | app (t₁ t₂ : Tm)
  | abs (x : String) (τ : Ty) (t : Tm)
  | const (n : Nat)
  | succ (t : Tm)
  | pred (t : Tm)
  | mult (t₁ t₂ : Tm)
  | ite0 (c t e : Tm)
```

`StlcArith`는 이 장의 STLC를 확장한 것이 아니라 그와는 *다른* 언어이므로, 함께 쓰는 구체 구문을 자기 나름대로 해석해야 합니다. 항과 타입에는 여전히 `<{ ... }>`를 쓰고, 식별자 규칙도 #link(<plf-Stlc>)[Stlc] 장과 같습니다. 라틴 대문자 식별자는 대상 언어(`StlcArith`)의 이름이고, 소문자 식별자와 그리스 문자 식별자는 스코프 안에 있는 Lean 변수를 직접 가리키며, 임의의 Lean 식을 쓰려면 `~` 안티쿼테이션(antiquotation)이 필요하고, 대상 언어의 식별자에는 점을 쓸 수 없습니다.

#details(summary: [표기법 구현])[
```lean
scoped syntax:max num : stlcTm
scoped syntax:60 stlcTm:60 " * " stlcTm:61 : stlcTm
scoped syntax:50 "if0 " stlcTm:51 " then " stlcTm:50 " else " stlcTm:50 : stlcTm

namespace Elab

open StlcCommon
open Lean Meta Elab Term

def language : Language where
  tyType := ``Ty
  tmType := ``Tm
  arrowCtor := ``Ty.arrow
  varCtor := ``Tm.var
  appCtor := ``Tm.app
  absCtor := ``Tm.abs

  -- 뒤에서 정의함
  subst := `StlcArith.subst
  hasType := `StlcArith.HasType

def natTyHandler : TyElabHandler :=
  fun _recur k T => do
    match T with
    | `(stlcTy| Nat) =>
        return mkConst ``Ty.nat
    | _ => k T

def tyHandlers : TyElabHandler :=
  natTyHandler.orElse (commonTyHandler language)

partial def elabTy : TyElab :=
  tyHandlers elabTy <| unsupportedTy language

def arithTmHandler : TmElabHandler :=
  fun recur k Γ free t => do
    match t with
    | `(stlcTm| $n:num) => do
        return (mkApp (mkConst ``Tm.const) (mkNatLit n.getNat), free)
    | `(stlcTm| Nat) => do
        throwError "`Nat` is not a valid term."
    | `(stlcTm| succ $e:stlcTm) => do
        let (e, free) ←  recur Γ free e
        return (mkApp (mkConst ``Tm.succ) e, free)
    | `(stlcTm| pred $e:stlcTm) => do
        let (e, free) ←  recur Γ free e
        return (mkApp (mkConst ``Tm.pred) e, free)
    | `(stlcTm| $t₁:stlcTm * $t₂:stlcTm) => do
        let (e₁, free) ←  recur Γ free t₁
        let (e₂, free) ←  recur Γ free t₂
        return (mkApp2 (mkConst ``Tm.mult) e₁ e₂, free)
    | `(stlcTm| if0 $c:stlcTm then $t:stlcTm else $e:stlcTm) => do
        let (c, free) ← recur Γ free c
        let (t, free) ← recur Γ free t
        let (e, free) ← recur Γ free e
        return (mkApp3 (mkConst ``Tm.ite0) c t e, free)
    | _ => k Γ free t

def tmHandlers : TmElabHandler :=
  arithTmHandler.orElse (commonTmHandler language elabTy)

partial def elabTm : TmElab :=
  tmHandlers elabTm unsupportedTm

def elabCtx : CtxElab := elabCtxCommon language elabTy

@[scoped term_elab StlcCommon.bracket]
def elabBracket : TermElab :=
  fun stx expectedType? => do
    let `(<{ $q:stlcQuoted }>) := stx
      | throwUnsupportedSyntax
    elabQuoted language elabTy elabTm elabCtx q expectedType?

end Elab

open scoped Elab

namespace Delab

open StlcCommon Elab Delab
open Lean PrettyPrinter Delaborator

@[app_unexpander Ty.nat]
private def Ty.unexpandNat : Unexpander
  | stx => do
    let T ← `(stlcTy| $(mkIdentFrom stx `Nat):ident)
    `(<{ $T:stlcTy }>)

@[app_unexpander Ty.arrow]
private def Ty.unexpandArrow : Unexpander := Delab.unexpandArrow

private def reservedNames : String → Bool
  | "Nat" | "succ" | "pred" | "if0" => true
  | _ => false

@[app_unexpander Tm.var]
private def Tm.unexpandVar : Unexpander :=
  Delab.unexpandVar reservedNames ``Tm.var

@[app_delab Tm.var]
private def Tm.delabVar : Delab := Delab.delabVar ``Tm.var

@[app_unexpander Tm.app]
private def Tm.unexpandApp : Unexpander := Delab.unexpandApp

@[app_unexpander Tm.abs]
private def Tm.unexpandAbs : Unexpander := Delab.unexpandAbs

@[app_unexpander Tm.ite0]
private def Tm.unexpandIte : Unexpander
  | `($_ $c $t $e) =>
      `(<{ if0 $(getTm c) then $(getTm t) else $(getTm e) }>)
  | _ => throw ()

@[app_unexpander Tm.const]
def Tm.unexpandConst : Unexpander
  | `($_ $n:num) => `(<{ $n:num }>)
  | _ => throw ()

@[app_unexpander Tm.succ]
def Tm.unexpandSucc : Unexpander
  | stx@`($_ $t) => do
    let succ := mkObjectIdentFrom stx "succ"
    `(<{ $succ:ident $(getTm t) }>)
  | _ => throw ()

@[app_unexpander Tm.pred]
def Tm.unexpandPred : Unexpander
  | stx@`($_ $t) => do
    let pred := mkObjectIdentFrom stx "pred"
    `(<{ $pred:ident $(getTm t) }>)
  | _ => throw ()

@[app_unexpander Tm.mult]
def Tm.unexpandMult : Unexpander
  | `($_ $t₁ $t₂) => do
    let t ← `(stlcTm| $(getTm t₁) * $(getTm t₂))
    let q ← `(stlcQuoted| $t:stlcTm)
    `(<{ $q:stlcQuoted }>)
  | _ => throw ()

end Delab
```
]
],
  "연습문제: 산술이 있는 STLC 2": [
STLC와 같은 규칙과 항부터 시작해서 `StlcArith`의 핵심 정의를 채우세요. 그런 다음 우리가 제시하는 핵심 보조정리와 정리를 증명하세요. 앞에서와 마찬가지로 보조 보조정리를 정의하고 증명해야 할 것입니다.
],
  "subst": [
#exercise(stars: 5, name: "StlcArith.subst")[
치환은 STLC에서와 똑같이 정의하되, 새 생성자마다 절을 하나씩 추가합니다.

```lean
def subst (x : String) (s : Tm) (t : Tm) : Tm := sorry
```

#details(summary: [표기법 구현])[
```lean
open Lean PrettyPrinter in
@[app_unexpander subst]
def unexpandSubst : Unexpander := StlcCommon.Delab.unexpandSubst
```
]

#link(<plf-Stlc>)[Stlc] 장에서처럼, 여러분의 `subst`가 각 생성자에서 어떻게 동작하는지 말해 주는 `@[simp]` 단순화 보조정리도 생성자마다 하나씩 만들어 두는 것이 좋습니다. 아래의 치환 보조정리는 정의를 펼치는 대신 이 보조정리들로 재작성하여 증명하기 때문입니다. 생성자 중 두 개는 보조정리가 각각 두 개씩 필요한데, 치환은 속박된 이름이 치환 대상 이름인지 아닌지에 따라 그 이름을 다르게 다루기 때문입니다.

```lean
section
variable (x y : String) (s t t₁ t₂ t₃ : Tm) (τ : Ty) (n : Nat)
--  여기를 채우세요
end
```

다음은 값입니다.

```lean
inductive Tm.IsValue : Tm → Prop where
--  여기를 채우세요
```

이제 축약 관계입니다.

```lean
section
set_option hygiene false in
local notation:40 t:41 " ⟶ " t':41 => Step t t'

inductive Step : Tm → Tm → Prop where
--  여기를 채우세요
end

scoped notation:40 t:41 " ⟶ " t':41 => Step t t'
scoped notation:40 t:41 " ⟶* " t':41 => Multi Step t t'
```

예제를 하나 봅시다.

```lean
--  여기를 채우세요

theorem Nat_step_example :
    ∃ t, <{ (λ X : Nat . λ Y : Nat . X * Y) 3 2 }> ⟶* t := by
  sorry
```

타이핑 문맥은 앞에서와 똑같이 변수에서 타입으로 가는 부분 맵입니다.

```lean
abbrev Context := PartialMap String Ty
```

이제 타이핑 관계입니다.

```lean
inductive HasType : Context → Tm → Ty → Prop where
--  여기를 채우세요
```

#details(summary: [표기법 구현])[
```lean
open Lean PrettyPrinter in
@[app_unexpander HasType]
def HasType.unexpand : Unexpander := StlcCommon.Delab.unexpandHasType
```
]

예제를 하나 봅시다.

```lean
theorem Nat_typing_example :
    <{ ∅ ⊢ (λ X : Nat . λ Y : Nat . X * Y) 3 2 ⦂ Nat }> := by
  sorry
```
]

==== 기술적인 정리들 <plf-StlcProp--7-1-1>
],
  "weakening 2": [
#exercise(stars: 4, name: "StlcArith.weakening")[
```lean
theorem weakening (Γ Γ' : Context) (t : Tm) (τ : Ty)
    (hi : Γ ⊆ Γ') (hτ : <{ Γ ⊢ t ⦂ τ }>) : <{ Γ' ⊢ t ⦂ τ }> := by
  sorry
```

약화 보조정리를 필요로 하는 두 보조 보조정리도 STLC에서와 똑같이 증명됩니다.

```lean
--  여기를 채우세요
```
]

==== 보존 <plf-StlcProp--7-1-2>

#exercise(stars: 4, name: "StlcArith.preservation")[
_힌트_: 앞에서 사용한 것과 같은 보조 보조정리들을 정의하고 증명해야 합니다.

```lean
theorem preservation (t t' : Tm) (τ : Ty)
    (hτ : <{ ∅ ⊢ t ⦂ τ }>) (hs : t ⟶ t') : <{ ∅ ⊢ t' ⦂ τ }> := by
  sorry
```
]

==== 진행 <plf-StlcProp--7-1-3>

#exercise(stars: 4, name: "StlcArith.progress")[
```lean
theorem progress (t : Tm) (τ : Ty) (hτ : <{ ∅ ⊢ t ⦂ τ }>) :
    t.IsValue ∨ ∃ t', t ⟶ t' := by
  sorry
```
]

```lean
end StlcArith
```
],
)

#stlcprop(..side(ids, parts, tokens: tokens))

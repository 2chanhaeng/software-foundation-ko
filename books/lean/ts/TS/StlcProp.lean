import SFLMeta

import TS.Stlc
import LF.CustomTactics

open Verso.Genre Manual
open SFLMeta

#doc (Manual) "StlcProp: STLC의 성질" =>
%%%
tag := "StlcProp"
htmlSplit := .never
file := some "StlcProp"
%%%

:::instructors
This is a good lecture to do mostly at the board (and
therefore not much work has gone into the TERSE version).  It may
be useful to distribute a one-page handout with all the STLC rules for
typing and the step relation, to avoid too much jumping back and
forth on the screen.

Here's a possible cheat sheet:
:::

::::terse
THE SIMPLY TYPED LAMBDA CALCULUS

Syntax:
```bnf
t ::= x ("variable")
    | "λ" x ":" τ "." t ("abstraction")
    | t t ("application")
    | "true" ("constant true")
    | "false" ("constant false")
    | "if" t "then" t "else" t ("conditional") ;
```
Values:
```bnf
v ::= "λ" x ":" τ "." t | "true" | "false" ;
```

Substitution:
```display
[x:=s]x               = s
[x:=s]y               = y                     if x ≠ y
[x:=s](λx:τ. t)       = λx:τ. t
[x:=s](λy:τ. t)       = λy:τ. [x:=s]t         if x ≠ y
[x:=s](t₁ t₂)         = ([x:=s]t₁) ([x:=s]t₂)
[x:=s]true            = true
[x:=s]false           = false
[x:=s](if t₁ then t₂ else t₃) =
                if [x:=s]t₁ then [x:=s]t₂ else [x:=s]t₃
```

Small-step operational semantics:
```display +centered
                    v.IsValue
              ---------------------                 (appAbs)
              (λx:τ. t) v ⟶ [x:=v]t

                     t₁ ⟶ t₁'
                  --------------                    (app1)
                  t₁ t₂ ⟶ t₁' t₂

                    v₁.IsValue
                     t₂ ⟶ t₂'
                  --------------                    (app2)
                  v₁ t₂ ⟶ v₁ t₂'

          ------------------------------            (ifTrue)
          (if true then t₁ else t₂) ⟶ t₁

         -------------------------------            (ifFalse)
         (if false then t₁ else t₂) ⟶ t₂

                     t₁ ⟶ t₁'
--------------------------------------------------  (ifStep)
(if t₁ then t₂ else t₃) ⟶ (if t₁' then t₂ else t₃)
```

Typing:
```display +centered
           Γ x = τ₁
          ----------            (var)
          Γ ⊢ x ⦂ τ₁

    x ↦ τ₂ ; Γ ⊢ t₁ ⦂ τ₁
   -----------------------      (abs)
   Γ ⊢ λx:τ₂. t₁ ⦂ τ₂ → τ₁

       Γ ⊢ t₁ ⦂ τ₂ → τ₁
         Γ ⊢ t₂ ⦂ τ₂
       ----------------         (app)
        Γ ⊢ t₁ t₂ ⦂ τ₁

       ---------------          (tru)
       Γ ⊢ true ⦂ Bool

       ----------------         (fls)
       Γ ⊢ false ⦂ Bool

        Γ ⊢ t₁ ⦂ Bool
         Γ ⊢ t₂ ⦂ τ₁
         Γ ⊢ t₃ ⦂ τ₁
------------------------------  (ite)
Γ ⊢ if t₁ then t₂ else t₃ ⦂ τ₁
```
::::

:::instructors
Ori 2020: we have slightly simplified the preservation proof.  We still need
the substitution lemma, but the latter is proved using weakening.
:::

:::dev "Benjamin Pierce (bcpierce00)" BeforeNextRelease (year := 2022)
In Wadler's "PLF in Agda", he defines an "animator" for STLC terms using the
proof terms for progress + preservation.  This would be a FANTASTIC example
(or, perhaps better, exercise!) for this chapter.
:::

이 장에서는 단순 타입 람다 계산법(STLC)의 기본 이론, 특히 타입 안전성 정리를 전개합니다.

{ref "Stlc"}[Stlc] 장이 끝난 곳에서 이어 가므로, 아래의 내용은 모두 그것이 다루는 정의들과 같은 네임스페이스 안에 들어 있습니다.

```lean
namespace Stlc

open scoped MyGetElem
open scoped Elab
```

# 정준형

::::full
{ref "Types"}[Types] 장의 아주 간단한 언어에서 보았듯이, 축약과 타입의 기본 성질을 세우는 첫 단계는 각 타입에 속하는 가능한 _정준형(canonical forms)_, 즉 타입이 올바른 값을 밝히는 것입니다. `Bool`의 경우 이번에도 불리언 값 `true`와 `false`이고, 화살표 타입의 경우에는 람다 추상화입니다.
::::

형식적으로 말하면, 이 보조정리들은 타입이 올바를 뿐 아니라 _닫힌_ 항, 즉 빈 문맥에서 타입이 올바른 항에 대해서만 필요합니다.

```lean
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
```

# 진행

::::full
_진행(progress)_ 정리는 닫혀 있고 타입이 올바른 항이 막혀 있지 않다는 것, 즉 타입이 올바른 항은 값이거나 한 단계 축약될 수 있다는 것을 말해 줍니다. 증명은 {ref "Types"}[Types] 장에서 본 진행 증명을 비교적 간단하게 확장한 것입니다. 먼저 증명을 말로 제시한 다음 형식적인 버전을 제시합니다.
::::

::::terse
The _progress_ theorem tells us that closed, well-typed
terms are not stuck.
::::

::::full
_증명_: `∅ ⊢ t ⦂ τ`의 유도에 대한 귀납법으로 증명합니다.

- 빈 문맥에서 변수는 결코 타입이 올바를 수 없으므로, 유도의 마지막 규칙은 `HasType.var`일 수 없습니다.

- `HasType.tru`, `HasType.fls`, `HasType.abs` 경우는 자명합니다. 이 경우들 각각에서 규칙을 살펴보면 `t`가 값임을 알 수 있기 때문입니다.

- 유도의 마지막 규칙이 `HasType.app`이면, 어떤 `t₁`과 `t₂`에 대해 `t`는 `t₁ t₂` 꼴이고, 어떤 타입 `τ₂`에 대해 `∅ ⊢ t₁ ⦂ τ₂ → τ`이며 `∅ ⊢ t₂ ⦂ τ₂`입니다. 첫 번째 하위 유도에 대한 귀납 가설에 따르면 `t₁`은 값이거나 한 단계 축약될 수 있습니다.

    - `t₁`이 값이면 `t₂`를 살펴봅니다. 두 번째 하위 유도에 대한 귀납 가설에 따르면 이 항 역시 값이거나 한 단계 진행해야 합니다.

        - `t₂`가 값이라고 합시다. `t₁`은 화살표 타입을 가진 값이므로 람다 추상화여야 합니다. 따라서 `t₁ t₂`는 `Step.appAbs`에 의해 한 단계 진행할 수 있습니다.

        - 그렇지 않으면 `t₂`가 한 단계 진행할 수 있으므로, `Step.app2`에 의해 `t₁ t₂`도 한 단계 진행할 수 있습니다.

    - `t₁`이 한 단계 진행할 수 있으면, `Step.app1`에 의해 `t₁ t₂`도 한 단계 진행할 수 있습니다.

- 유도의 마지막 규칙이 `HasType.ite`이면 `t = if t₁ then t₂ else t₃`이고, 여기서 `t₁`은 `Bool` 타입을 가집니다. 첫 번째 귀납 가설에 따르면 `t₁`은 값이거나 한 단계 진행합니다.

    - `t₁`이 값이면, `Bool` 타입을 가지므로 `true`이거나 `false`여야 합니다. `true`이면 `t`는 `t₂`로 한 단계 진행하고, 그렇지 않으면 `t₃`으로 한 단계 진행합니다.

    - 그렇지 않으면 `t₁`이 한 단계 진행하므로, (`Step.ifStep`에 의해) `t`도 한 단계 진행합니다.
::::

```lean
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
```

::::::full
:::::exercise (rating := 3) (name := "progress_from_term_ind") (level := Advanced)

진행 정리는 타이핑 유도에 대한 귀납법 대신 항에 대한 귀납법으로도 증명할 수 있음을 보이세요.

```lean
theorem progress' (t : Tm) (τ : Ty) (hτ : <{ ∅ ⊢ t ⦂ τ }>) :
    t.IsValue ∨ ∃ t', t ⟶ t' := by
  solution!
    induction t generalizing τ with
    | var x =>
      cases hτ with
      | var _ _ _ h => rw [PartialMap.getElem_empty] at h; cases h
    | abs x τ₂ t₁ _ =>
      left
      constructor
    | tru =>
      left
      constructor
    | fls =>
      left
      constructor
    | app t₁ t₂ ih₁ ih₂ =>
      right
      cases hτ with
      | app _ _ τ₂ _ _ h₁ h₂ =>
        cases ih₁ _ h₁ with
        | inl hv₁ =>
          obtain ⟨x, u, rfl⟩ := canonical_forms_fun t₁ h₁ hv₁
          cases ih₂ _ h₂ with
          | inl hv₂ =>
            exists <{ [x := t₂] u }>
            constructor <;> assumption
          | inr hs₂ =>
            obtain ⟨t₂', h⟩ := hs₂
            exists <{ (λ x : τ₂ . u) t₂' }>
            apply Step.app2 <;> assumption
        | inr hs₁ =>
          obtain ⟨t₁', h⟩ := hs₁
          exists <{ t₁' t₂ }>
          apply Step.app1
          assumption
    | ite t₁ t₂ t₃ ih₁ ih₂ ih₃ =>
      right
      cases hτ with
      | ite _ _ _ _ _ h₁ h₂ h₃ =>
        cases ih₁ _ h₁ with
        | inl hv₁ =>
          cases canonical_forms_bool t₁ h₁ hv₁ with
          | inl he =>
            subst he
            exists t₂
            apply Step.ifTrue
          | inr he =>
            subst he
            exists t₃
            apply Step.ifFalse
        | inr hs₁ =>
          obtain ⟨t₁', h⟩ := hs₁
          exists <{ if t₁' then t₂ else t₃ }>
          apply Step.ifStep
          assumption
```
:::gradeTheorem "3" progress'
:::
:::::
::::::

# 보존

::::full
타입 건전성 성질의 나머지 절반은 축약 과정에서 타입이 보존된다는 것입니다. 이 부분을 위해서는 변수와 치환에 관해 추론하기 위한 기술적인 장치를 마련해야 합니다. 위에서 아래로(실제로 관심 있는 고수준 성질에서부터, 더 흥미로운 증명의 여러 경우에 필요한 가장 저수준의 기술적 보조정리까지) 따라 내려가면 이야기는 다음과 같습니다.

  - _보존(preservation) 정리_는 {ref "Types"}[Types] 장에서 했던 것과 거의 같게, 타이핑 유도에 대한 귀납법과 단계 관계에 대한 경우 분석으로 증명합니다. 크게 다른 경우는 `Step.appAbs` 규칙의 경우 하나뿐인데, 이 규칙의 정의에는 치환 연산이 쓰입니다. 이 단계가 타이핑을 보존한다는 것을 알려면 치환 자체가 타이핑을 보존한다는 것을 알아야 합니다. 그래서 다음을 증명합니다...

  - _치환 보조정리_: 항 `t` 안의 변수 `x`를 (닫혀 있고 타입이 올바른) 항 `s`로 치환해도 `t`의 타입이 보존된다는 보조정리입니다. 증명은 `t`의 형태에 대한 귀납법으로 진행하며, 치환 정의의 모든 경우를 하나하나 살펴보아야 합니다. 이번에는 변수 경우에서, 항 `s`가 빈 문맥에서 타입 `σ`를 가진다는 사실로부터 `s`가 모든 문맥에서 타입 `σ`를 가진다는 사실을 이끌어 내야 함을 알게 됩니다. 이를 위해 다음을 증명합니다...

  - _약화(weakening)_ 보조정리: 문맥 `Γ`를 "확장"해도 타이핑이 보존됨을 보이는 보조정리입니다.

하지만 Lean을 만족시키려면 이 이야기를 반대 순서로, 약화부터 시작해서 형식화해야 합니다...
::::

::::terse
For preservation, we need some technical machinery for reasoning
about variables and substitution.

  - The _preservation theorem_ is proved by induction on a typing
    derivation and case analysis on the step relation,
    pretty much as we did in the {ref "Types"}[Types] chapter.

    Main novelty: `Step.appAbs` uses the substitution operation.

    To see that this step preserves typing, we need to know that
    the substitution itself does.  So we prove a...
::::

:::slidebreak
:::

::::terse
- _substitution lemma_, stating that substituting a (closed,
well-typed) term `s` for a variable `x` in a term `t`
preserves the type of `t`.

The proof goes by induction on the form of `t` and requires
looking at all the different cases in the definition of
substitution.

Tricky case: variables.

In this case, we need to deduce from the fact that a term `s`
has type `σ` in the empty context the fact that `s` has type `σ`
in every context.

For this we prove a...
::::

:::slidebreak
:::

::::terse
- _weakening_ lemma, showing that typing is preserved under
"extensions" to the context `Γ`.
::::

:::slidebreak
:::

::::terse
To make Lean happy, we need to formalize all this in the opposite
order...
::::

## 약화 보조정리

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

`apply_rules`를 적절히 사용하면 이 증명을 상당 부분 자동화할 수 있습니다. `with` 뒤의 택틱은 {tactic}`induction`의 모든 경우에 적용되며, {tactic}`apply_rules`의 자동화로 모든 경우를 처리합니다. 이것이 동작하려면 이 택틱이 `HasType`의 모든 생성자와 {name}`PartialMap.update_subset` 보조정리를 쓸 수 있게 해 주어야 합니다.

```lean
theorem weakening' {Γ Γ' : Context} {t : Tm} {τ : Ty}
    (hi : Γ ⊆ Γ') (ht : <{ Γ ⊢ t ⦂ τ }>) : <{ Γ' ⊢ t ⦂ τ }> := by
  induction ht generalizing Γ' with
    (apply_rules [PartialMap.update_subset] using StlcTyping)
```

:::slidebreak
:::

아래에서 실제로 필요한 것은 다음의 간단한 따름정리입니다.

```lean
theorem weakening_empty {Γ : Context} {t : Tm} {τ : Ty}
    (ht : <{ ∅ ⊢ t ⦂ τ }>) :
    <{ Γ ⊢ t ⦂ τ }> := by
  apply weakening (Γ := ∅)
  -- 빈 문맥이 모든 문맥의 부분집합임을 보이는 "수동" 방법입니다:
  -- 빈 문맥에서의 '조회'가 불가능함을 보입니다.
  · intros x b contra
    contradiction
  · assumption
```

## 치환 보조정리

이제 축약이 타입을 보존한다는 증명의 개념적 핵심, 즉 _치환_이 타입을 보존한다는 관찰에 이르렀습니다.

::::full
형식적으로, 이른바 _치환 보조정리_는 다음과 같이 말합니다. 자유 변수 `x`를 가진 항 `t`가 있고, `x`가 어떤 타입 `τ'`을 가진다는 가정 아래에서 `t`에 타입 `τ`를 부여했다고 합시다. 또 다른 항 `v`가 있고, `v`가 타입 `τ'`을 가짐을 보였다고 합시다. 그러면 `v`는 `t`의 타입을 정할 때 `x`에 대해 세운 가정을 만족하므로, `t` 안에 나타나는 `x`를 모두 `v`로 치환해도 여전히 타입 `τ`를 가지는 새 항을 얻을 수 있습니다.
::::

::::terse
The _substitution lemma_ says:

- Suppose we have a term `t` with a free variable `x`, and
  suppose we've been able to assign a type `τ` to `t` under the
  assumption that `x` has some type `τ'`.

- Also, suppose that we have some other term `v` and that we've
  shown that `v` has type `τ'`.

- Then we can substitute `v` for each of the occurrences of
  `x` in `t` and obtain a new term that still has type `τ`.
::::

:::slidebreak
:::

::::full
_증명_: `t`에 대한 귀납법으로, 모든 `τ`와 `Γ`에 대해 `x ↦ τ' ; Γ ⊢ t ⦂ τ`이고 `∅ ⊢ v ⦂ τ'`이면 `Γ ⊢ [x:=v]t ⦂ τ`임을 보입니다.

  - `t`가 변수이면, `t`가 `x`인지 아니면 다른 변수인지에 따라 살펴볼 경우가 둘 있습니다.

      - `t = x`이면, `x ↦ τ' ; Γ ⊢ x ⦂ τ`라는 사실로부터 `τ' = τ`라고 결론 내립니다. 빈 문맥 아래에서 `v`가 타입 `τ' = τ`를 가진다는 가정이 주어졌을 때, `[x:=v]x = v`가 `Γ` 아래에서 타입 `τ`를 가짐을 보여야 합니다. 이는 약화 보조정리로부터 따라 나옵니다.

      - `t`가 `x`와 같지 않은 어떤 변수 `y`이면, `y`가 `x ↦ τ' ; Γ` 아래에서와 `Γ` 아래에서 같은 타입을 가진다는 점만 짚으면 됩니다.

  - `t`가 추상화 `λy:σ. t₀`이면 `τ = σ → τ₁`이고, 귀납 가설은 모든 `Γ'`과 `τ₀`에 대해 `x ↦ τ' ; Γ' ⊢ t₀ ⦂ τ₀`이면 `Γ' ⊢ [x:=v]t₀ ⦂ τ₀`임을 알려 줍니다. 게다가 타이핑 규칙을 살펴보면 `y ↦ σ ; x ↦ τ' ; Γ ⊢ t₀ ⦂ τ₁`이어야 함을 알 수 있습니다.

    결론에 있는 치환은 `x`와 `y`가 같은 변수인지에 따라 다르게 동작합니다.

    먼저 `x = y`라고 합시다. 그러면 치환의 정의에 따라 `[x:=v]t = t`이므로, `Γ ⊢ t ⦂ τ`만 보이면 됩니다. `HasType.abs`를 사용하면 `y ↦ σ ; Γ ⊢ t₀ ⦂ τ₁`임을 보여야 합니다. 그런데 우리는 `y ↦ σ ; x ↦ τ' ; Γ ⊢ t₀ ⦂ τ₁`임을 알고 있고, `x = y`이므로 주장이 따라 나옵니다.

    다음으로 `x ≠ y`라고 합시다. 이번에도 `HasType.abs`를 사용하면 `y ↦ σ ; Γ ⊢ [x:=v]t₀ ⦂ τ₁`임을 보여야 합니다. `x ≠ y`이므로 `y ↦ σ ; x ↦ τ' ; Γ = x ↦ τ' ; y ↦ σ ; Γ`입니다. 따라서 `x ↦ τ' ; y ↦ σ ; Γ ⊢ t₀ ⦂ τ₁`입니다. 그러면 (`Γ' = y ↦ σ ; Γ`로 두고) 귀납 가설을 적용할 수 있고, 이로써 요구한 대로 `y ↦ σ ; Γ ⊢ [x:=v]t₀ ⦂ τ₁`을 얻습니다.

  - `t`가 적용 `t₁ t₂`이면, 치환의 정의와 귀납 가설들로부터 결과가 곧바로 따라 나옵니다.

  - 나머지 경우는 적용 경우와 비슷합니다.
::::

```lean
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
```

::::full
위 보조정리의 진술에서 기술적으로 미묘한 점 하나는 `v`가 _빈_ 문맥에서 타입 `τ'`을 가진다고, 다시 말해 `v`가 닫혀 있다고 가정한다는 것입니다. (우리는 포획 회피가 아닌 단순한 치환 정의를 쓰고 있으므로, 닫혀 있지 않은 항을 다른 항에 치환해 넣는 것은 말이 되지 않습니다. 다행히 우리에게 필요한 것은 닫힌 항뿐입니다!)

치환 보조정리는 일종의 "교환 성질"로 볼 수도 있습니다. 직관적으로 말하면, 치환과 타이핑을 어느 순서로 해도 된다는 뜻입니다. 항 `t`와 `v`에 (적절한 문맥 아래에서) 따로따로 타입을 부여한 뒤 치환으로 둘을 합칠 수도 있고, 먼저 치환한 다음 `[x:=v] t`에 타입을 부여할 수도 있습니다. 어느 쪽이든 결과는 같습니다.
::::

::::::full
:::::exercise (rating := 3) (name := "substitution_preserves_typing_from_typing_ind") (level := Advanced)

substitution_preserves_typing을 항에 대한 귀납법 대신 타이핑 유도에 대한 귀납법으로도 증명할 수 있음을 보이세요.

```lean
theorem substitution_preserves_typing_from_typing_ind (Γ : Context)
    (x : String) (τ' : Ty) (t v : Tm) (τ : Ty)
    (hτ : <{ x ↦ τ' ; Γ ⊢ t ⦂ τ }>) (hv : <{ ∅ ⊢ v ⦂ τ' }>) :
    <{ Γ ⊢ [x := v] t ⦂ τ }> := by
  solution!
    generalize hΓ : (x →ₚ τ' ; Γ) = Γ₀ at hτ
    induction hτ generalizing Γ with
    | var _ y τ₁ h =>
      subst hΓ
      by_cases hxy : x = y
      · subst hxy
        rw [PartialMap.update_eq] at h
        rw [subst_var_eq]
        have hτ'τ : τ' = τ₁ := by
          apply Option.some.inj
          exact h
        subst hτ'τ
        apply weakening_empty
        exact hv
      · rw [PartialMap.update_neq hxy] at h
        rw [subst_var_ne _ _ _ hxy]
        constructor
        exact h
    | abs _ y _ _ _ hb ih =>
      subst hΓ
      by_cases hxy : x = y
      · subst hxy
        rw [subst_abs_eq]
        rw [PartialMap.update_shadow] at hb
        constructor
        exact hb
      · rw [subst_abs_ne _ _ _ _ _ hxy]
        constructor
        apply ih
        apply PartialMap.update_permute
        exact hxy
    | app _ _ _ _ _ _ _ ih₁ ih₂ =>
      rw [subst_app]
      constructor
      · apply ih₁
        exact hΓ
      · apply ih₂
        exact hΓ
    | tru =>
      rw [subst_tru]
      constructor
    | fls =>
      rw [subst_fls]
      constructor
    | ite _ _ _ _ _ _ _ _ ih₁ ih₂ ih₃ =>
      rw [subst_ite]
      constructor
      · apply ih₁
        exact hΓ
      · apply ih₂
        exact hΓ
      · apply ih₃
        exact hΓ
```
:::gradeTheorem "3" substitution_preserves_typing_from_typing_ind
:::
:::::

::::::

## 주 정리

이제 보존 정리를 증명하는 데 필요한 재료가 모두 갖추어졌습니다. 보존 정리란, 닫혀 있고 타입이 올바른 항 `t`가 타입 `τ`를 가지고 `t'`으로 한 단계 진행하면, `t'`도 타입 `τ`를 가지는 닫힌 항이라는 것입니다. 다시 말해, 작은 걸음 축약 관계는 타입을 보존합니다.

::::full
_증명_: `∅ ⊢ t ⦂ τ`의 유도에 대한 귀납법으로 증명합니다.

- `HasType.var`, `HasType.abs`, `HasType.tru`, `HasType.fls`는 유도의 마지막 규칙에서 곧바로 제외할 수 있습니다. 이 경우들 각각에서 `t`는 한 단계 진행할 수 없기 때문입니다.

- 유도의 마지막 규칙이 `HasType.app`이면 `t = t₁ t₂`이고, `∅ ⊢ t₁ ⦂ τ₂ → τ`와 `∅ ⊢ t₂ ⦂ τ₂`를 보이는 하위 유도들과 함께 두 귀납 가설이 있습니다. (1) `t₁ ⟶ t₁'`이면 `∅ ⊢ t₁' ⦂ τ₂ → τ`이고, (2) `t₂ ⟶ t₂'`이면 `∅ ⊢ t₂' ⦂ τ₂`입니다. 이제 살펴볼 하위 경우가 셋 있는데, `t₁ t₂`가 `t'`으로 한 단계 진행함을 보이는 데 쓰일 수 있는 규칙마다 하나씩입니다.

    - `t₁ t₂`가 `Step.app1`에 의해 한 단계 진행하고 `t₁`이 `t₁'`으로 한 단계 진행한다면, 첫 번째 귀납 가설에 따라 `t₁'`은 `t₁`과 같은 타입을 가지며(`∅ ⊢ t₁' ⦂ τ₂ → τ`), 따라서 `HasType.app`에 의해 `t₁' t₂`는 타입 `τ`를 가집니다.

    - `Step.app2` 경우도 두 번째 귀납 가설을 사용하여 비슷하게 처리합니다.

    - `t₁ t₂`가 `Step.appAbs`에 의해 한 단계 진행하면 `t₁ = λx:τ₀. t₀`이고 `t₁ t₂`는 한 단계 진행하여 `[x:=t₂]t₀`에 이릅니다. 이제 원하는 결과는 치환 보조정리로부터 따라 나옵니다.

- 유도의 마지막 규칙이 `HasType.ite`이면 `t = if t₁ then t₂ else t₃`이고, `∅ ⊢ t₁ ⦂ Bool`, `∅ ⊢ t₂ ⦂ τ₁`, `∅ ⊢ t₃ ⦂ τ₁`이며, 세 귀납 가설이 있습니다. (1) `t₁ ⟶ t₁'`이면 `∅ ⊢ t₁' ⦂ Bool`이고, (2) `t₂ ⟶ t₂'`이면 `∅ ⊢ t₂' ⦂ τ₁`이며, (3) `t₃ ⟶ t₃'`이면 `∅ ⊢ t₃' ⦂ τ₁`입니다.

  이번에도 `t`가 어떻게 한 단계 진행하는지에 따라 살펴볼 하위 경우가 셋 있습니다.

    - `t`가 `Step.ifTrue`나 `Step.ifFalse`에 의해 `t₂`나 `t₃`으로 한 단계 진행하면, `t₂`와 `t₃`은 `t`와 같은 타입을 가지므로 결과가 곧바로 나옵니다.

    - 그렇지 않으면 `t`는 `Step.ifStep`에 의해 한 단계 진행하며, 원하는 결론은 첫 번째 귀납 가설로부터 바로 따라 나옵니다.
::::

```lean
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
```

::::::full
:::::exercise (rating := 2) (name := "subject_expansion_stlc") (manual := true)
{ref "Types"}[Types] 장의 한 연습문제에서는 산술식과 불리언 식으로 된 간단한 언어에 대해 _주어 확장(subject expansion)_ 성질을 물었습니다. 이 성질은 그 언어에서 성립하지 않았는데, STLC에서도 성립하지 않습니다. 즉, `t ⟶ t'`이고 `∅ ⊢ t' ⦂ τ`라고 해서 항상 `∅ ⊢ t ⦂ τ`인 것은 아닙니다. _조건문을 쓰지 않는_ 반례를 제시하여 이를 보이세요.

:::solution
For example,
`(λX:Bool → Bool. true) true` is ill typed, but it evaluates
to the well-typed term `true`.
:::
:::dev "Roger Burtonpatel (rogerburtonpatel)"
This solution has to be rewritten; it is unreadable.
:::
```lean
theorem not_subject_expansion :
    ∃ (t t' : Tm) (τ : Ty),
      t ⟶ t' ∧ <{ ∅ ⊢ t' ⦂ τ }> ∧ ¬ <{ ∅ ⊢ t ⦂ τ }> := by
    -- 힌트: STLC에서 반례를 제시할 때는 각 증인을
    -- `exists <{ … }>`로 주세요. 이 방법은 `<{true}>`와 `<{ Bool }>`처럼
    -- 항과 타입 모두에 통합니다.
    solution!(
      exists <{ (λ X : Bool → Bool . true) true }>, <{true}>, <{Bool}>
      constructor
      . constructor; constructor
      . constructor
        . constructor
        . intro contra
          inversion contra with
          | app τ h₁ h₂ =>
            inversion h₂
            . inversion h₁
      )
```

:::ignore
다른 방식의 진술입니다.

```lean -show
theorem not_subject_expansion_alt :
    ¬ (∀ (t t' : Tm) (τ : Ty),
        t ⟶ t' ∧ <{ ∅ ⊢ t' ⦂ τ }> → <{ ∅ ⊢ t ⦂ τ }>) := by
  intro hse
  have hτ : <{ ∅ ⊢ (λ X : Bool → Bool . λ Y : Bool . Y) true
      ⦂ Bool → Bool }> := by
    apply hse _ <{ λ Y : Bool . Y }>
    constructor
    · apply Step.appAbs
      constructor
    · apply HasType.abs
      apply HasType.var
      rfl
  cases hτ with
  | app _ _ _ _ _ h₁ h₂ =>
    cases h₁ with
    | abs _ _ _ _ _ _ =>
      cases h₂
```
:::

:::grade
`GRADE_MANUAL 2: subject_expansion_stlc`
:::
:::::

::::::

# 타입 건전성

:::suppressPreviousHeaderWhenTerse
:::

::::::full
:::::exercise (rating := 2) (name := "type_soundness") (optional := true)
진행과 보존을 합쳐서, 타입이 올바른 항은 _결코_ 막힌 상태에 이를 수 없음을 보이세요.

```lean
def Tm.IsStuck (t : Tm) : Prop := IsNormalForm Step t ∧ ¬ t.IsValue

theorem type_soundness (t t' : Tm) (τ : Ty)
    (hτ : <{ ∅ ⊢ t ⦂ τ }>) (hm : t ⟶* t') : ¬ t'.IsStuck := by
  intro hst
  obtain ⟨hnf, hnv⟩ := hst
  induction hm with
  | refl u =>
    solution!
      cases progress u τ hτ with
      | inl hv => exact hnv hv
      | inr hs => exact hnf hs
  | step u w z h₁ _ ih =>
    solution!
      apply ih
      · apply preservation
        · exact hτ
        · exact h₁
      · exact hnf
      · exact hnv
```
:::::

::::::

# 타입의 유일성

:::suppressPreviousHeaderWhenTerse
:::

::::::full
:::::exercise (rating := 3) (name := "unique_types") (optional := true)
STLC의 또 다른 좋은 성질은 타입이 유일하다는 것입니다. 즉, 주어진 항은 (주어진 문맥에서) 타입을 많아야 하나 가집니다.

```lean
theorem unique_types (Γ : Context) (e : Tm) (τ τ' : Ty)
    (h : <{ Γ ⊢ e ⦂ τ }>) (h' : <{ Γ ⊢ e ⦂ τ' }>) : τ = τ' := by
  solution!
    induction h generalizing τ' with
    | var _ _ _ hx =>
      cases h' with
      | var _ _ _ hx' =>
        rw [hx] at hx'
        injection hx'
    | abs _ _ τ₁ _ _ _ ih =>
      cases h' with
      | abs _ _ τ₁' _ _ hb' =>
        have heq : τ₁ = τ₁' := by
          apply ih
          exact hb'
        rw [heq]
    | app _ _ _ _ _ _ _ ih₁ _ =>
      cases h' with
      | app _ _ _ _ _ hf' _ =>
        have harrow := ih₁ _ hf'
        injection harrow
    | tru => cases h' with | tru => rfl
    | fls => cases h' with | fls => rfl
    | ite _ _ _ _ _ _ _ _ _ ih₂ _ =>
      cases h' with
      | ite _ _ _ _ _ _ h₂' _ =>
        apply ih₂
        exact h₂'
```
:::::

:::instructors
Since weakening suffices for the preservation theorem,
this whole section got demoted to optional when we changed to the
weakening presentation. But it introduces some useful terminology,
so keeping it as such.
:::
::::::

# 문맥 불변성 (선택 사항)

:::suppressPreviousHeaderWhenTerse
:::

::::::full
타입이 있는 언어와 관련된 또 하나의 표준적인 기술적 보조정리는 _문맥 불변성(context invariance)_입니다. 이 보조정리는 문맥 `Γ`에 "본질적이지 않은 변경", 특히 항의 자유 변수에 아무런 영향을 주지 않는 변경을 가해도 타이핑이 보존된다고 말합니다. 이 절에서는 우리 시스템에 대해 이 성질을 세우면서, 그 과정에서 다른 표준 용어도 몇 가지 소개합니다.

먼저 항의 _자유 변수_를 정의해야 합니다. 자유 변수란 항 안에서, 같은 이름의 변수를 바인딩하는 바깥 함수 추상화의 스코프 안에 있지 _않은_ 위치에서 쓰이는 변수입니다.

좀 더 기술적으로 말하면, 항 `t` 안에 `X`로 이름 붙은 추상화 아래에 있지 않은 `X`의 출현이 하나라도 있으면, 변수 `X`가 항 `t`에 _자유롭게 나타난다_고 합니다. 예를 들면 다음과 같습니다.
  - `λX:τ → τ'. X Y`에서 `Y`는 자유롭게 나타나지만 `X`는 그렇지 않습니다.
  - `(λX:τ → τ'. X Y) X`에서는 `X`와 `Y`가 모두 자유롭게 나타납니다.
  - `λX:τ → τ'. λY:τ. X Y`에서는 어떤 변수도 자유롭게 나타나지 않습니다.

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

항의 _자유 변수_란 그 항에 자유롭게 나타나는 변수일 뿐입니다. 이로써 _닫힌_ 항을 정의하는 또 다른 방법을 얻는데, 타입이 잘못된 항에도 적용되므로 아마 더 나은 방법이라고 할 수 있습니다. 실제로 이것이 "닫힌"이라는 용어의 표준적인 정의입니다.

```lean
def Tm.Closed (t : Tm) : Prop := ∀ x, ¬ x ∈ᶠ t
```

반대로, _열린_ 항은 자유 변수를 포함할 수도 있는 항입니다. (즉, 모든 항은 열린 항이며, 닫힌 항은 열린 항의 부분집합입니다. "열린"은 정확히 "자유 변수를 포함할 수도 있는"이라는 뜻입니다.)

:::::exercise (rating := 1) (name := "afi") (manual := true) (optional := true)
(공식적으로는 선택 사항이지만 강력히 권장합니다!) 아래 빈칸에 `∈ᶠ` 관계의 규칙들을 비형식적인 추론 규칙 표기법으로 써 보세요. (표기 관례는 마음대로 정해도 됩니다. 이 연습문제의 요점은 그저 각 규칙의 의미를 조금 생각해 보는 것입니다.) 이것은 꽤 저수준의 기술적인 정의이지만, 이를 이해하는 것은 치환과 그 성질을 이해하는 데 결정적이며, 치환과 그 성질이야말로 람다 계산법의 핵심입니다.

:::solution
LATER: Fill in an official solution
(no solution yet)
:::

:::grade
`GRADE_MANUAL 1: afi`
:::
:::::

다음으로, 변수 `x`가 항 `t`에 자유롭게 나타나고 `t`가 문맥 `Γ`에서 타입이 올바르다는 것을 안다면, `Γ`는 반드시 `x`에 타입을 부여해야 함을 보입니다.

_증명_: `x`가 `t`에 자유롭게 나타난다는 증명에 대한 귀납법으로, 모든 문맥 `Γ`에 대해 `t`가 `Γ` 아래에서 타입이 올바르면 `Γ`가 `x`에 어떤 타입을 부여함을 보입니다.

- 마지막으로 사용된 규칙이 `AppearsFreeIn.var`이면 `t = x`이고, `t`가 `Γ` 아래에서 타입이 올바르다는 가정으로부터 `Γ`가 `x`에 타입을 부여한다는 것을 곧바로 얻습니다.

- 마지막으로 사용된 규칙이 `AppearsFreeIn.app1`이면 `t = t₁ t₂`이고 `x`는 `t₁`에 자유롭게 나타납니다. `t`가 `Γ` 아래에서 타입이 올바르므로, 타이핑 규칙을 보면 `t₁`도 그래야 함을 알 수 있고, 그러면 귀납 가설에 따라 `Γ`가 `x`에 타입을 부여합니다.

- 나머지 경우도 거의 다 비슷합니다. `x`는 `t`의 어떤 부분항에 자유롭게 나타나고, `t`가 `Γ` 아래에서 타입이 올바르므로 `x`가 나타나는 `t`의 부분항도 `Γ` 아래에서 타입이 올바름을 알 수 있으며, 귀납 가설이 바로 우리가 원하는 결론을 줍니다.

- 유일하게 남은 경우는 `AppearsFreeIn.abs`입니다. 이 경우 `t = λy:τ₁. t₁`이고 `x`는 `t₁`에 자유롭게 나타나며, `x`가 `y`와 다르다는 것도 알고 있습니다. 앞의 경우들과 다른 점은, `t`는 `Γ` 아래에서 타입이 올바르지만 그 본문 `t₁`은 `y ↦ τ₁ ; Γ` 아래에서 타입이 올바르다는 것입니다. 따라서 귀납 가설로부터 확장된 문맥 `y ↦ τ₁ ; Γ`가 `x`에 어떤 타입을 부여한다고 결론 내릴 수 있습니다. `Γ`가 `x`에 타입을 부여한다고 결론 내리려면, `x`와 `y`가 서로 다른 변수임에 주목하여 보조정리 `PartialMap.update_neq`를 이용합니다.

:::::exercise (rating := 2) (name := "free_in_context")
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
    solution!
      cases hτ with
      | abs _ _ _ _ _ hb =>
        obtain ⟨τ', h⟩ := ih _ _ hb
        rw [PartialMap.update_neq hne] at h
        exists τ'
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

:::gradeTheorem 2 free_in_context
:::
:::::

`free_in_context` 보조정리로부터, 빈 문맥에서 타입이 올바른 항 `t`는 모두 닫혀 있다는 것(자유 변수가 없다는 것)이 곧바로 따라 나옵니다.

:::::exercise (rating := 2) (name := "typable_empty_closed") (optional := true)
```lean
theorem typable_empty_closed (t : Tm) (τ : Ty)
    (hτ : <{ ∅ ⊢ t ⦂ τ }>) : t.Closed := by
  solution!
    intro x ha
    obtain ⟨τ', hc⟩ := free_in_context x t τ ∅ ha hτ
    rw [PartialMap.getElem_empty] at hc
    cases hc
```
:::::

마지막으로 _문맥 불변성_을 세웁니다. 이 성질은 어떤 타이핑 관계 `Γ ⊢ t ⦂ τ`의 증명이 있는데 `Γ`를 다른 문맥 `Γ'`으로 바꿔야 하는 경우에 유용합니다. 언제 이렇게 해도 안전할까요? 직관적으로, 적어도 `Γ'`이 `t`에 자유롭게 나타나는 모든 변수에 `Γ`와 같은 타입을 부여해야 합니다. 사실 필요한 조건은 이것뿐입니다.

_증명_: `Γ ⊢ t ⦂ τ`의 유도에 대한 귀납법으로 증명합니다.

- 유도의 마지막 규칙이 `HasType.var`였다면 `t = x`이고 `Γ x = τ`입니다. 가정에 따라 `Γ' x = τ`이기도 하므로, `HasType.var`에 의해 `Γ' ⊢ t ⦂ τ`입니다.

- 마지막 규칙이 `HasType.abs`였다면 `t = λy:τ₂. t₁`이고, `τ = τ₂ → τ₁`이며 `y ↦ τ₂ ; Γ ⊢ t₁ ⦂ τ₁`입니다. 귀납 가설은 임의의 문맥 `Γ''`에 대해, `y ↦ τ₂ ; Γ`와 `Γ''`이 `t₁`의 모든 자유 변수에 같은 타입을 부여하면 `Γ''` 아래에서 `t₁`이 타입 `τ₁`을 가진다고 말합니다. `Γ'`을 `t`의 자유 변수에 대해 `Γ`와 일치하는 문맥이라고 합시다. 우리는 `Γ' ⊢ λy:τ₂. t₁ ⦂ τ₂ → τ₁`임을 보여야 합니다.

  `HasType.abs`에 의해 `y ↦ τ₂ ; Γ' ⊢ t₁ ⦂ τ₁`임을 보이면 충분합니다. 귀납 가설에 의해(`Γ'' = y ↦ τ₂ ; Γ'`로 두면), `y ↦ τ₂ ; Γ`와 `y ↦ τ₂ ; Γ'`이 `t₁`에 자유롭게 나타나는 모든 변수에 대해 일치함을 보이면 충분합니다.

  `t₁`에 자유롭게 나타나는 변수는 `y`이거나 다른 어떤 변수여야 합니다. `y ↦ τ₂ ; Γ`와 `y ↦ τ₂ ; Γ'`은 `y`에 대해서는 분명히 일치합니다. 그 밖의 경우, `t₁`에 자유롭게 나타나는 `y` 이외의 변수는 모두 `t = λy:τ₂. t₁`에도 자유롭게 나타나며, 가정에 따라 `Γ`와 `Γ'`은 그런 변수 모두에 대해 일치한다는 점에 유의하세요. 따라서 `y ↦ τ₂ ; Γ`와 `y ↦ τ₂ ; Γ'`도 일치합니다.

- 마지막 규칙이 `HasType.app`이었다면 `t = t₁ t₂`이고, `Γ ⊢ t₁ ⦂ τ₂ → τ`이며 `Γ ⊢ t₂ ⦂ τ₂`입니다. 한 귀납 가설은 모든 문맥 `Γ'`에 대해, `Γ'`이 `t₁`의 자유 변수에 대해 `Γ`와 일치하면 `Γ'` 아래에서 `t₁`이 타입 `τ₂ → τ`를 가진다고 말합니다. `t₂`에 대해서도 비슷한 귀납 가설이 있습니다. `Γ'`이 `t₁ t₂`의 모든 자유 변수에 대해 `Γ`와 일치한다는 가정 아래에서, `t₁ t₂`도 `Γ'` 아래에서 타입 `τ`를 가짐을 보여야 합니다. `HasType.app`에 의해 `t₁`과 `t₂`가 각각 `Γ'` 아래에서 `Γ` 아래에서와 같은 타입을 가짐을 보이면 충분합니다. 그런데 `t₁`의 자유 변수는 모두 `t₁ t₂`에서도 자유 변수이고 `t₂`도 마찬가지입니다. 따라서 원하는 결과는 귀납 가설들로부터 따라 나옵니다.

:::::exercise (rating := 3) (name := "context_invariance") (optional := true)
다음 증명을 완성하세요.

```lean
theorem context_invariance (Γ Γ' : Context) (t : Tm) (τ : Ty)
    (hτ : <{ Γ ⊢ t ⦂ τ }>) (hf : ∀ x, x ∈ᶠ t → Γ[x] = Γ'[x]) :
    <{ Γ' ⊢ t ⦂ τ }> := by
  induction hτ generalizing Γ' with
  | var _ x _ h =>
    solution!
      constructor
      rw [← h]
      symm
      apply hf
      constructor
  | abs _ y _ _ _ _ ih =>
    solution!
      constructor
      apply ih
      intro z hz
      by_cases hyz : y = z
      · subst hyz; rw [PartialMap.update_eq, PartialMap.update_eq]
      -- 유일하게 까다로운 단계입니다.
      · rw [PartialMap.update_neq hyz, PartialMap.update_neq hyz]
        apply hf
        apply AppearsFreeIn.abs <;> assumption
  | app _ _ _ t₁ t₂ _ _ ih₁ ih₂ =>
    solution!
      constructor
      · apply ih₁
        intro z hz
        apply hf
        apply AppearsFreeIn.app1
        exact hz
      · apply ih₂
        intro z hz
        apply hf
        apply AppearsFreeIn.app2
        exact hz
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
:::::

사실 문맥 불변성 보조정리는 앞서 진술한 핵심적인 치환 보조정리를 증명할 때 약화 보조정리 대신 사용할 수 있습니다.
::::::

# 추가 연습문제

:::suppressPreviousHeaderWhenTerse
:::

::::::full
:::::exercise (rating := 1) (name := "progress_preservation_statement") (manual := true) (optional := true)
(공식적으로는 선택 사항이지만 강력히 권장합니다!) 위의 진술을 엿보지 말고, 단순 타입 람다 계산법의 진행 정리와 보존 정리를 (Lean 정리로) 적어 보세요. 증명은 `sorry`로 두어도 됩니다.

:::dev BeforeNextRelease
At least one person was confused by what to name these. We
could simplify life by giving the names explicitly and just
omitting the bodies.  Indeed, once we do that we could autograde
this by demanding that what they write be identical to what we
wrote above! Maybe a better way to solve this would be to have the
following template.  BCP 21: Yes, do this!!
:::

```
theorem progress_statement :
    FILL IN HERE := by
  apply progress

theorem preservation_statement :
    FILL IN HERE := by
  apply preservation
```

:::solution
See `progress` and `preservation` above.  Their statements are:

```
theorem progress_statement (t : Tm) (τ : Ty) (hτ : <{ ∅ ⊢ t ⦂ τ }>) :
    t.IsValue ∨ ∃ t', t ⟶ t' := by
  sorry

theorem preservation_statement (t t' : Tm) (τ : Ty)
    (hτ : <{ ∅ ⊢ t ⦂ τ }>) (hs : t ⟶ t') : <{ ∅ ⊢ t' ⦂ τ }> := by
  sorry
```
:::

:::grade
`GRADE_MANUAL 1: progress_preservation_statement`
:::
:::::

:::::exercise (rating := 2) (name := "stlc_variation1") (manual := true)
다음과 같은 축약 규칙을 가진 새 항 `zap`을 추가한다고 합시다.

```display +centered
-------  (zap)
t ⟶ zap
```

타이핑 규칙은 다음과 같습니다.

```display +centered
-----------  (zap)
Γ ⊢ zap ⦂ τ
```

이 규칙들이 있을 때 STLC의 다음 성질 중 어떤 것이 여전히 성립할까요? 각 성질에 대해 "여전히 참" 또는 "거짓이 됨"이라고 적으세요. 성질이 거짓이 된다면 반례를 제시하세요.

- `Step`의 결정성

:::solution
Becomes false. For instance `(if true then false else true) ⟶ false`
and `(if true then false else true) ⟶ zap`.
:::

- 진행

:::solution
Remains true. Every term (including `zap`) can take a step to `zap`.
:::

- 보존

:::solution
Remains true. `zap` can have any type.
:::

:::grade
`GRADE_MANUAL 2: stlc_variation1`
:::
:::::

:::::exercise (rating := 2) (name := "stlc_variation2") (manual := true)
이번에는 다음과 같은 축약 규칙들을 가진 새 항 `foo`를 추가한다고 합시다.

```display +centered
---------------   (foo1)
(λx:τ. x) ⟶ foo

----------------  (foo2)
      foo ⟶ true
```

이 규칙이 있을 때 STLC의 다음 성질 중 어떤 것이 여전히 성립할까요? 각 성질에 대해 "여전히 참" 또는 "거짓이 됨"이라고 적으세요. 성질이 거짓이 된다면 반례를 제시하세요.

- `Step`의 결정성

:::solution
Becomes false. The term `(λX:Bool. X) true` might step
to either `true` by the rule `Step.appAbs` or
to `foo true` by the rules `Step.app1` and `Step.foo1`.
:::

- 진행

:::solution
Remains true. We are only adding to the step relation, and
this can never damage progress.
:::

- 보존

:::solution
Becomes false. For example,
`∅ ⊢ λX:Bool. X ⦂ Bool → Bool` and `(λX:Bool. X) ⟶ foo` by `Step.foo1`,
but, since we have no typing rules for `foo`, we cannot prove that
`∅ ⊢ foo ⦂ Bool → Bool`.
:::

:::grade
`GRADE_MANUAL 2: stlc_variation2`
:::
:::::

:::::exercise (rating := 2) (name := "stlc_variation3") (manual := true)
이번에는 `Step` 관계에서 `Step.app1` 규칙을 제거한다고 합시다. 이 규칙이 있을 때 STLC의 다음 성질 중 어떤 것이 여전히 성립할까요? 각 성질에 대해 "여전히 참" 또는 "거짓이 됨"이라고 적으세요. 성질이 거짓이 된다면 반례를 제시하세요.

- `Step`의 결정성

:::solution
Remains true. Removing reduction rules can only make `Step`
more deterministic.
:::

- 진행

:::solution
Becomes false. For example,
`((λX:Bool → Bool. λY:Bool → Bool. X) (λZ:Bool. Z)) (λZ:Bool. Z)`
is well typed, but stuck.
:::

- 보존

:::solution
Remains true. Removing reduction rules can't break preservation.
:::

:::grade
`GRADE_MANUAL 2: stlc_variation3`
:::
:::::

:::::exercise (rating := 2) (name := "stlc_variation4") (optional := true)
이번에는 축약 관계에 다음과 같은 새 규칙을 추가한다고 합시다.

```display +centered
--------------------------------  (funnyIfTrue)
(if true then t₁ else t₂) ⟶ true
```

이 규칙이 있을 때 STLC의 다음 성질 중 어떤 것이 여전히 성립할까요? 각 성질에 대해 "여전히 참" 또는 "거짓이 됨"이라고 적으세요. 성질이 거짓이 된다면 반례를 제시하세요.

- `Step`의 결정성

:::solution
Becomes false, for instance:
`(if true then false else false) ⟶ false` and
`(if true then false else false) ⟶ true`
:::

- 진행

:::solution
Remains true. We are only adding to the step relation, and
this can never damage progress.
:::

- 보존

:::solution
Becomes false. For example,
`∅ ⊢ if true then (λX:Bool. X) else (λX:Bool. X) ⦂ Bool → Bool`
and `(if true then (λX:Bool. X) else (λX:Bool. X)) ⟶ true`
but it's not the case that `∅ ⊢ true ⦂ Bool → Bool`.
:::
:::::

:::::exercise (rating := 2) (name := "stlc_variation5") (optional := true)
이번에는 타이핑 관계에 다음과 같은 새 규칙을 추가한다고 합시다.

```display +centered
Γ ⊢ t₁ ⦂ Bool → Bool → Bool
       Γ ⊢ t₂ ⦂ Bool
---------------------------  (funnyApp)
     Γ ⊢ t₁ t₂ ⦂ Bool
```

이 규칙이 있을 때 STLC의 다음 성질 중 어떤 것이 여전히 성립할까요? 각 성질에 대해 "여전히 참" 또는 "거짓이 됨"이라고 적으세요. 성질이 거짓이 된다면 반례를 제시하세요.

- `Step`의 결정성

:::solution
Remains true. We are only adding to the typing relation, and
this can never damage determinism of `Step`.
:::

- 진행

:::solution
Remains true. Since the new rule still requires that `t₁` is
a function we can still apply `Step.appAbs` to show progress.
:::

- 보존

:::solution
Becomes false. For example,
`∅ ⊢ (λX:Bool. λY:Bool. X) true ⦂ Bool`
and `(λX:Bool. λY:Bool. X) true ⟶ λY:Bool. true`
but it's not the case that `∅ ⊢ λY:Bool. true ⦂ Bool`
:::
:::::

:::::exercise (rating := 2) (name := "stlc_variation6") (optional := true)
이번에는 타이핑 관계에 다음과 같은 새 규칙을 추가한다고 합시다.

```display +centered
 Γ ⊢ t₁ ⦂ Bool
 Γ ⊢ t₂ ⦂ Bool
----------------  (funnyApp')
Γ ⊢ t₁ t₂ ⦂ Bool
```

이 규칙이 있을 때 STLC의 다음 성질 중 어떤 것이 여전히 성립할까요? 각 성질에 대해 "여전히 참" 또는 "거짓이 됨"이라고 적으세요. 성질이 거짓이 된다면 반례를 제시하세요.

- `Step`의 결정성

:::solution
Remains true. We are not changing the `Step` relation.
:::

- 진행

:::solution
Becomes false. For instance, `true true` is a term that
becomes typable (at type `Bool`), but which is stuck.
:::

- 보존

:::solution
Remains true. There are 3 ways `t₁ t₂` can reduce. For
`Step.app1` and `Step.app2` we can still apply the induction
hypothesis. To reduce `t₁ t₂` using `Step.appAbs`
`t₁` would need to be a function, but functions don't have
type `Bool`.
:::
:::::

:::::exercise (rating := 2) (name := "stlc_variation7") (optional := true)
STLC의 타이핑 관계에 다음과 같은 새 규칙을 추가한다고 합시다.

```display +centered
---------------------  (funnyAbs)
∅ ⊢ λx:Bool. t ⦂ Bool
```

이 규칙이 있을 때 STLC의 다음 성질 중 어떤 것이 여전히 성립할까요? 각 성질에 대해 "여전히 참" 또는 "거짓이 됨"이라고 적으세요. 성질이 거짓이 된다면 반례를 제시하세요.

- `Step`의 결정성

:::solution
Remains true. We're not changing the `Step` relation.
:::

- 진행

:::solution
Becomes false. For instance `if (λX:Bool. false) then false else false`
is a term that would become typable, although it is stuck.
:::

- 보존

:::solution
Remains true. `λx:Bool. t` doesn't step.
:::
:::::

::::::

:::ignore
`stlc_variation7`의 `funnyAbs` 규칙을 추가한 STLC 타이핑 관계와, 이 경우 진행이 성립하지 않는다는 증명입니다.

```lean -show
namespace StlcVar1

inductive HasType : Context → Tm → Ty → Prop where
  | var (Γ : Context) (x : String) (τ₁ : Ty) (h : Γ[x] = some τ₁) :
      HasType Γ (.var x) τ₁
  | abs (Γ : Context) (x : String) (τ₁ τ₂ : Ty) (t₁ : Tm)
      (h : HasType (x →ₚ τ₂ ; Γ) t₁ τ₁) :
      HasType Γ <{ λ x : τ₂ . t₁ }> <{ τ₂ → τ₁ }>
  | app (Γ : Context) (τ₁ τ₂ : Ty) (t₁ t₂ : Tm)
      (h₁ : HasType Γ t₁ <{ τ₂ → τ₁ }>) (h₂ : HasType Γ t₂ τ₂) :
      HasType Γ <{ t₁ t₂ }> τ₁
  | tru (Γ : Context) : HasType Γ <{ true }> <{ Bool }>
  | fls (Γ : Context) : HasType Γ <{ false }> <{ Bool }>
  | ite (Γ : Context) (t₁ t₂ t₃ : Tm) (τ₁ : Ty)
      (h₁ : HasType Γ t₁ <{ Bool }>) (h₂ : HasType Γ t₂ τ₁)
      (h₃ : HasType Γ t₃ τ₁) :
      HasType Γ <{ if t₁ then t₂ else t₃ }> τ₁
  | funnyAbs (x : String) (t₁ : Tm) :
      HasType ∅ <{ λ x : Bool . t₁ }> <{ Bool }>

theorem no_progress :
    ∃ t τ, HasType ∅ t τ ∧ ¬ t.IsValue ∧ ¬ ∃ t', t ⟶ t' := by
  exists <{ if (λ X : Bool . false) then false else false }>,
    <{ Bool }>
  constructor
  · apply HasType.ite
    · apply HasType.funnyAbs
    · apply HasType.fls
    · apply HasType.fls
  constructor
  · intro hv
    cases hv
  · intro ⟨t', hs⟩
    cases hs with
    | ifStep _ _ _ _ h => cases h

end StlcVar1
```
:::

```lean
end Stlc
```

## 연습문제: 산술이 있는 STLC

:::suppressPreviousHeaderWhenTerse
:::

::::full
STLC가 실제 프로그래밍 언어의 핵심으로서 어떻게 기능할 수 있는지 보기 위해, 수를 나타내는 구체적인 기본 타입과 몇 가지 상수 및 기본 연산자로 STLC를 확장해 봅시다.

여기서 추가하는 산술은 {ref "Slang"}[Slang] 장의 산술, 곧 수 상수와 곱셈에 {ref "Types"}[Types] 장의 후자(successor), 전자(predecessor), 0 검사 연산을 더한 것입니다. 새로운 것은 그 연산들이 놓인 환경입니다. 이제 이 연산들은 변수, 추상화, 적용도 갖춘 언어 안에 있으므로, 산술 계산을 함수로 묶어 값처럼 주고받을 수 있습니다.
::::

::::terse
Let's extend the STLC with a base type of numbers, some constants, and
some primitive operators.
::::

```lean
namespace StlcArith

open scoped MyGetElem
```

타입에는 자연수 기본 타입을 추가합니다(그리고 간결함을 위해 불리언은 제거합니다).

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

::::full
`StlcArith`는 이 장의 STLC를 확장한 것이 아니라 그와는 *다른* 언어이므로, 함께 쓰는 구체 구문을 자기 나름대로 해석해야 합니다. 항과 타입에는 여전히 `<{ ... }>`를 쓰고, 식별자 규칙도 {ref "Stlc"}[Stlc] 장과 같습니다. 라틴 대문자 식별자는 대상 언어(`StlcArith`)의 이름이고, 소문자 식별자와 그리스 문자 식별자는 스코프 안에 있는 Lean 변수를 직접 가리키며, 임의의 Lean 식을 쓰려면 `~` 안티쿼테이션(antiquotation)이 필요하고, 대상 언어의 식별자에는 점을 쓸 수 없습니다.
::::

::::details "표기법 구현"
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
::::

:::ignore
```lean -show
/-- info: <{ Nat }> : Ty -/
#guard_msgs in
#check <{ Nat }>

/-- info: <{ λ X : Nat . X }> : Tm -/
#guard_msgs in
#check <{ λ X : Nat . X }>

/-- info: <{ if0 X then X else X }> : Tm -/
#guard_msgs in
#check <{ if0 X then X else X }>

/-- info: <{ if0 Y X then X else X }> : Tm -/
#guard_msgs in
#check <{ if0 Y X then X else X }>

/-- info: <{ if0 Y X then X else X }> : Tm -/
#guard_msgs in
#check <{ if0 (Y X) then X else X }>

/-- info: <{ X * Y * Z }> : Tm -/
#guard_msgs in
#check <{ X * Y * Z }>

/-- info: <{ succ (pred X) }> : Tm -/
#guard_msgs in
#check <{ succ (pred X) }>

/-- info: <{ succ X Y }> : Tm -/
#guard_msgs in
#check <{ succ X Y }>

/-- info: <{ X (succ Y) }> : Tm -/
#guard_msgs in
#check <{ X (succ Y) }>

/-- info: <{ X * Y Z }> : Tm -/
#guard_msgs in
#check <{ X * Y Z }>

/-- info: <{ X * Y (succ Z) }> : Tm -/
#guard_msgs in
#check <{ X * Y (succ Z) }>

/-- info: <{ Z X Y }> : Tm -/
#guard_msgs in
#check <{ Z X Y }>

/-- info: <{ Z X * Y }> : Tm -/
#guard_msgs in
#check <{ Z X * Y }>

/-- info: <{ λ X : Nat . λ Y : Nat . if0 X then 0 else pred (X * Y) }> : Tm -/
#guard_msgs in
#check <{ λ X : Nat . λ Y : Nat . if0 X then 0 else pred (X * Y) }>

/-- info: StlcArith.Tm.var "if" : Tm -/
#guard_msgs in
#check Tm.var "if"

/-- info: StlcArith.Tm.var "succ" : Tm -/
#guard_msgs in
#check Tm.var "succ"

/-- info: StlcArith.Tm.var "x-y" : Tm -/
#guard_msgs in
#check Tm.var "x-y"

/-- info: StlcArith.Tm.var "1x" : Tm -/
#guard_msgs in
#check Tm.var "1x"

/-- info: StlcArith.Tm.var "_" : Tm -/
#guard_msgs in
#check Tm.var "_"
```
:::

::::::full
이 확장 연습문제에서 여러분이 할 일은 산술로 확장한 STLC의 정의와 성질을 마저 형식화하는 것입니다. 구체적으로는 다음과 같습니다.

STLC와 같은 규칙과 항부터 시작해서 `StlcArith`의 핵심 정의를 채우세요. 그런 다음 우리가 제시하는 핵심 보조정리와 정리를 증명하세요. 앞에서와 마찬가지로 보조 보조정리를 정의하고 증명해야 할 것입니다.

제출하기 전에 Lean이 파일 전체를 받아들이는지 꼭 확인하세요.

:::::exercise (rating := 5) (name := "StlcArith.subst")
치환은 STLC에서와 똑같이 정의하되, 새 생성자마다 절을 하나씩 추가합니다.

```lean
def subst (x : String) (s : Tm) (t : Tm) : Tm := solution!(
  match t with
  | .var y =>
      if x = y then s else t
  | .abs y τ t₁ =>
      if x = y then t else <{ λ y : τ . [x := s] t₁ }>
  | .app t₁ t₂ =>
      <{ ([x := s] t₁) ([x := s] t₂) }>
  | .const _ =>
      t
  | .succ t₁ =>
      <{ succ ([x := s] t₁) }>
  | .pred t₁ =>
      <{ pred ([x := s] t₁) }>
  | .mult t₁ t₂ =>
      <{ ([x := s] t₁) * ([x := s] t₂) }>
  | .ite0 t₁ t₂ t₃ =>
      <{ if0 [x := s] t₁ then [x := s] t₂ else [x := s] t₃ }>)
```

::::details "표기법 구현"
```lean
open Lean PrettyPrinter in
@[app_unexpander subst]
def unexpandSubst : Unexpander := StlcCommon.Delab.unexpandSubst
```
::::

{ref "Stlc"}[Stlc] 장에서처럼, 여러분의 `subst`가 각 생성자에서 어떻게 동작하는지 말해 주는 `@[simp]` 단순화 보조정리도 생성자마다 하나씩 만들어 두는 것이 좋습니다. 아래의 치환 보조정리는 정의를 펼치는 대신 이 보조정리들로 재작성하여 증명하기 때문입니다. 생성자 중 두 개는 보조정리가 각각 두 개씩 필요한데, 치환은 속박된 이름이 치환 대상 이름인지 아닌지에 따라 그 이름을 다르게 다루기 때문입니다.

```lean
section
variable (x y : String) (s t t₁ t₂ t₃ : Tm) (τ : Ty) (n : Nat)
-- SOLUTION
@[simp] theorem subst_var_eq : <{ [x := s] ~(Tm.var x) }> = s := by
  simp [subst]

@[simp] theorem subst_var_ne (h : x ≠ y) :
    <{ [x := s] ~(Tm.var y) }> = .var y := by
  simp [subst, h]

@[simp] theorem subst_abs_eq :
    <{ [x := s] (λ x : τ . t) }> = <{ λ x : τ . t }> := by
  simp [subst]

@[simp] theorem subst_abs_ne (h : x ≠ y) :
    <{ [x := s] (λ y : τ . t) }> = <{ λ y : τ . [x := s] t }> := by
  simp [subst, h]

@[simp] theorem subst_app :
    <{ [x := s] (t₁ t₂) }> =
      <{ ([x := s] t₁) ([x := s] t₂) }> := by rfl

@[simp] theorem subst_const :
    <{ [x := s] ~(Tm.const n) }> = .const n := by rfl

@[simp] theorem subst_succ :
    <{ [x := s] (succ t₁) }> = <{ succ ([x := s] t₁) }> := by rfl

@[simp] theorem subst_pred :
    <{ [x := s] (pred t₁) }> = <{ pred ([x := s] t₁) }> := by rfl

@[simp] theorem subst_mult :
    <{ [x := s] (t₁ * t₂) }> =
      <{ ([x := s] t₁) * ([x := s] t₂) }> := by rfl

@[simp] theorem subst_ite0 :
    <{ [x := s] (if0 t₁ then t₂ else t₃) }> =
      <{ if0 [x := s] t₁ then [x := s] t₂ else [x := s] t₃ }> := by rfl
-- END SOLUTION
end
```

다음은 값입니다.

```lean
inductive Tm.IsValue : Tm → Prop where
-- SOLUTION
  -- 순수한 STLC에서는 함수 추상화만 값이었지만,
  | abs (x : String) (τ₂ : Ty) (t₁ : Tm) :
      Tm.IsValue <{ λ x : τ₂ . t₁ }>
  -- 이제는 수도 값입니다.
  | const (n : Nat) : Tm.IsValue (.const n)
-- END SOLUTION
```

:::autogradedHole Tm.IsValue
:::

이제 축약 관계입니다.

```lean
section
set_option hygiene false in
local notation:40 t:41 " ⟶ " t':41 => Step t t'

inductive Step : Tm → Tm → Prop where
-- SOLUTION
  -- 적용에 관한 세 규칙은 STLC에서 가져온 것이고,
  | appAbs (x : String) (τ : Ty) (t v : Tm) (hv : v.IsValue) :
      <{ (λ x : τ . t) v }> ⟶ <{ [x := v] t }>
  | app1 (t₁ t₁' t₂ : Tm) (h : t₁ ⟶ t₁') :
      <{ t₁ t₂ }> ⟶ <{ t₁' t₂ }>
  | app2 (v₁ t₂ t₂' : Tm) (hv : v₁.IsValue) (h : t₂ ⟶ t₂') :
      <{ v₁ t₂ }> ⟶ <{ v₁ t₂' }>
  -- 나머지는 산술 연산자가 인자를 어떻게 평가하는지, 그리고
  -- 인자가 수가 되면 무엇을 계산하는지를 말해 줍니다.
  | succ (t₁ t₁' : Tm) (h : t₁ ⟶ t₁') :
      <{ succ t₁ }> ⟶ <{ succ t₁' }>
  | succConst (n : Nat) :
      <{ succ ~(Tm.const n) }> ⟶ Tm.const (1 + n)
  | pred (t₁ t₁' : Tm) (h : t₁ ⟶ t₁') :
      <{ pred t₁ }> ⟶ <{ pred t₁' }>
  | predConst (n : Nat) :
      <{ pred ~(Tm.const n) }> ⟶ Tm.const (n - 1)
  | multConst (n₁ n₂ : Nat) :
      <{ ~(Tm.const n₁) * ~(Tm.const n₂) }> ⟶ Tm.const (n₁ * n₂)
  | mult1 (t₁ t₁' t₂ : Tm) (h : t₁ ⟶ t₁') :
      <{ t₁ * t₂ }> ⟶ <{ t₁' * t₂ }>
  | mult2 (v₁ t₂ t₂' : Tm) (hv : v₁.IsValue) (h : t₂ ⟶ t₂') :
      <{ v₁ * t₂ }> ⟶ <{ v₁ * t₂' }>
  | if0Step (t₁ t₁' t₂ t₃ : Tm) (h : t₁ ⟶ t₁') :
      <{ if0 t₁ then t₂ else t₃ }> ⟶ <{ if0 t₁' then t₂ else t₃ }>
  | if0Zero (t₂ t₃ : Tm) :
      <{ if0 0 then t₂ else t₃ }> ⟶ t₂
  | if0Nonzero (n : Nat) (t₂ t₃ : Tm) :
      <{ if0 ~(Tm.const (n + 1)) then t₂ else t₃ }> ⟶ t₃
-- END SOLUTION
end

scoped notation:40 t:41 " ⟶ " t':41 => Step t t'
scoped notation:40 t:41 " ⟶* " t':41 => Multi Step t t'
```

:::autogradedHole Step
:::

예제를 하나 봅시다.

```lean
-- SOLUTION
-- 우리 해답은 [normalize]를 씁니다. 학생은 이 전략을 따라도 되고
-- 손으로 진행해도 됩니다.
attribute [StlcArithEval] Tm.IsValue.abs Tm.IsValue.const
attribute [StlcArithEval] Step.appAbs Step.app1 Step.app2 Step.succ
  Step.succConst Step.pred Step.predConst Step.multConst Step.mult1
  Step.mult2 Step.if0Step Step.if0Zero Step.if0Nonzero
-- END SOLUTION

theorem Nat_step_example :
    ∃ t, <{ (λ X : Nat . λ Y : Nat . X * Y) 3 2 }> ⟶* t := by
  solution!
    exists <{ 6 }>
    normalize using StlcArithEval
```

:::gradeTheorem "5" StlcArith.Nat_step_example
:::

:::dev BeforeNextRelease
The reduction example above ought to be joined by a bigger one — something to
replace the factorial example that used to live here.
:::

타이핑 문맥은 앞에서와 똑같이 변수에서 타입으로 가는 부분 맵입니다.

```lean
abbrev Context := PartialMap String Ty
```

이제 타이핑 관계입니다.

```lean
inductive HasType : Context → Tm → Ty → Prop where
-- SOLUTION
  -- 변수, 추상화, 적용에 관한 타이핑 규칙은
  -- STLC에서 가져온 것입니다.
  | var (Γ : Context) (x : String) (τ₁ : Ty)
      (h : Γ[x] = some τ₁) :
      <{ Γ ⊢ ~(Tm.var x) ⦂ τ₁ }>

  | abs (Γ : Context) (x : String)
      (τ₁ τ₂ : Ty) (t₁ : Tm)
      (h : <{ x ↦ τ₂ ; Γ ⊢ t₁ ⦂ τ₁ }>) :
      <{ Γ ⊢ λ x : τ₂ . t₁ ⦂ τ₂ → τ₁ }>

  | app (Γ : Context) (τ₁ τ₂ : Ty)
      (t₁ t₂ : Tm)
      (h₁ : <{ Γ ⊢ t₁ ⦂ τ₂ → τ₁ }>)
      (h₂ : <{ Γ ⊢ t₂ ⦂ τ₂ }>) :
      <{ Γ ⊢ t₁ t₂ ⦂ τ₁ }>

  -- 나머지 다섯 개는 산술식에 관한
  -- 타이핑 규칙입니다.

  | const (Γ : Context) (n : Nat) :
      <{ Γ ⊢ ~(Tm.const n) ⦂ Nat }>

  | succ (Γ : Context) (t₁ : Tm)
      (h : <{ Γ ⊢ t₁ ⦂ Nat }>) :
      <{ Γ ⊢ succ t₁ ⦂ Nat }>

  | pred (Γ : Context) (t₁ : Tm)
      (h : <{ Γ ⊢ t₁ ⦂ Nat }>) :
      <{ Γ ⊢ pred t₁ ⦂ Nat }>

  | mult (Γ : Context) (t₁ t₂ : Tm)
      (h₁ : <{ Γ ⊢ t₁ ⦂ Nat }>)
      (h₂ : <{ Γ ⊢ t₂ ⦂ Nat }>) :
      <{ Γ ⊢ t₁ * t₂ ⦂ Nat }>

  | ite0 (Γ : Context) (t₁ t₂ t₃ : Tm) (τ₀ : Ty)
      (h₁ : <{ Γ ⊢ t₁ ⦂ Nat }>)
      (h₂ : <{ Γ ⊢ t₂ ⦂ τ₀ }>)
      (h₃ : <{ Γ ⊢ t₃ ⦂ τ₀ }>) :
      <{ Γ ⊢ if0 t₁ then t₂ else t₃ ⦂ τ₀ }>

-- END SOLUTION
```

:::autogradedHole HasType
:::

::::details "표기법 구현"
```lean
open Lean PrettyPrinter in
@[app_unexpander HasType]
def HasType.unexpand : Unexpander := StlcCommon.Delab.unexpandHasType
```
::::

예제를 하나 봅시다.

```lean
theorem Nat_typing_example :
    <{ ∅ ⊢ (λ X : Nat . λ Y : Nat . X * Y) 3 2 ⦂ Nat }> := by
  solution!
    apply HasType.app (τ₂ := Ty.nat)
    · apply HasType.app (τ₂ := Ty.nat)
      · apply HasType.abs
        apply HasType.abs
        apply HasType.mult
        · apply HasType.var
          rfl
        · apply HasType.var
          rfl
      · apply HasType.const
    · apply HasType.const
```

:::gradeTheorem "5" StlcArith.Nat_typing_example
:::
:::::

::::::

### 기술적인 정리들

:::suppressPreviousHeaderWhenTerse
:::

::::::full
다음 보조정리들은 앞에서와 _똑같이_ 증명됩니다.

:::::exercise (rating := 4) (name := "StlcArith.weakening")
```lean
theorem weakening (Γ Γ' : Context) (t : Tm) (τ : Ty)
    (hi : Γ ⊆ Γ') (hτ : <{ Γ ⊢ t ⦂ τ }>) : <{ Γ' ⊢ t ⦂ τ }> := by
  solution!
    induction hτ generalizing Γ' with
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
    | const _ n => constructor
    | succ _ _ _ ih =>
      constructor
      apply ih
      exact hi
    | pred _ _ _ ih =>
      constructor
      apply ih
      exact hi
    | mult _ _ _ _ _ ih₁ ih₂ =>
      constructor
      · apply ih₁
        exact hi
      · apply ih₂
        exact hi
    | ite0 _ _ _ _ _ _ _ _ ih₁ ih₂ ih₃ =>
      constructor
      · apply ih₁
        exact hi
      · apply ih₂
        exact hi
      · apply ih₃
        exact hi
```

:::gradeTheorem "4" StlcArith.weakening
:::

약화 보조정리를 필요로 하는 두 보조 보조정리도 STLC에서와 똑같이 증명됩니다.

```lean
-- SOLUTION
theorem weakening_empty (Γ : Context) (t : Tm) (τ : Ty)
    (hτ : <{ ∅ ⊢ t ⦂ τ }>) :
    <{ Γ ⊢ t ⦂ τ }> := by
  apply weakening ∅
  · intros x b contra
    contradiction
  · assumption

theorem substitution_preserves_typing (Γ : Context) (x : String)
    (τ' : Ty) (t v : Tm) (τ : Ty)
    (hτ : <{ x ↦ τ' ; Γ ⊢ t ⦂ τ }>) (hv : <{ ∅ ⊢ v ⦂ τ' }>) :
    <{ Γ ⊢ [x := v] t ⦂ τ }> := by
  induction t generalizing Γ τ with
  | var y =>
    cases hτ with
    | var _ _ _ h =>
      by_cases hxy : x = y
      · subst hxy
        rw [PartialMap.update_eq] at h
        rw [subst_var_eq]
        have hτ'τ : τ' = τ := by
          apply Option.some.inj
          exact h
        subst hτ'τ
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
  | const n =>
    cases hτ with
    | const =>
      rw [subst_const]
      constructor
  | succ t₁ ih =>
    cases hτ with
    | succ _ _ h =>
      rw [subst_succ]
      constructor
      apply ih
      exact h
  | pred t₁ ih =>
    cases hτ with
    | pred _ _ h =>
      rw [subst_pred]
      constructor
      apply ih
      exact h
  | mult t₁ t₂ ih₁ ih₂ =>
    cases hτ with
    | mult _ _ _ h₁ h₂ =>
      rw [subst_mult]
      constructor
      · apply ih₁
        exact h₁
      · apply ih₂
        exact h₂
  | ite0 t₁ t₂ t₃ ih₁ ih₂ ih₃ =>
    cases hτ with
    | ite0 _ _ _ _ _ h₁ h₂ h₃ =>
      rw [subst_ite0]
      constructor
      · apply ih₁
        exact h₁
      · apply ih₂
        exact h₂
      · apply ih₃
        exact h₃
-- END SOLUTION
```
:::::

::::::

### 보존

:::suppressPreviousHeaderWhenTerse
:::

::::::full
:::::exercise (rating := 4) (name := "StlcArith.preservation")
_힌트_: 앞에서 사용한 것과 같은 보조 보조정리들을 정의하고 증명해야 합니다.

```lean
theorem preservation (t t' : Tm) (τ : Ty)
    (hτ : <{ ∅ ⊢ t ⦂ τ }>) (hs : t ⟶ t') : <{ ∅ ⊢ t' ⦂ τ }> := by
  solution!
    generalize hΓ : (∅ : Context) = Γ at hτ
    induction hτ generalizing t' with
    | var => cases hs
    | abs => cases hs
    | const => cases hs
    | app Γ τ₁ τ₂ t₁ t₂ h₁ h₂ ih₁ ih₂ =>
      subst hΓ
      cases hs with
      | appAbs _ _ _ _ _ =>
        -- 유일하게 흥미로운 경우입니다. 원하는 결과가 바로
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
    | succ Γ t₁ h ih =>
      subst hΓ
      cases hs with
      | succ _ t₁' hst =>
        constructor
        apply ih
        · exact hst
        · rfl
      | succConst n => constructor
    | pred Γ t₁ h ih =>
      subst hΓ
      cases hs with
      | pred _ t₁' hst =>
        constructor
        apply ih
        · exact hst
        · rfl
      | predConst n => constructor
    | mult Γ t₁ t₂ h₁ h₂ ih₁ ih₂ =>
      subst hΓ
      cases hs with
      | multConst _ _ => constructor
      | mult1 _ t₁' _ hst =>
        constructor
        · apply ih₁
          · exact hst
          · rfl
        · exact h₂
      | mult2 _ _ t₂' _ hst =>
        constructor
        · exact h₁
        · apply ih₂
          · exact hst
          · rfl
    | ite0 Γ t₁ t₂ t₃ τ₀ h₁ h₂ h₃ ih₁ ih₂ ih₃ =>
      subst hΓ
      cases hs with
      | if0Step _ t₁' _ _ hst =>
        constructor
        · apply ih₁
          · exact hst
          · rfl
        · exact h₂
        · exact h₃
      | if0Zero => exact h₂
      | if0Nonzero => exact h₃
```
:::gradeTheorem "4" StlcArith.preservation
:::
:::::

::::::

### 진행

:::suppressPreviousHeaderWhenTerse
:::

::::::full

:::::exercise (rating := 4) (name := "StlcArith.progress")
```lean
theorem progress (t : Tm) (τ : Ty) (hτ : <{ ∅ ⊢ t ⦂ τ }>) :
    t.IsValue ∨ ∃ t', t ⟶ t' := by
  solution!
    generalize hΓ : (∅ : Context) = Γ at hτ
    induction hτ with
    | var Γ x τ₁ h =>
      subst hΓ
      -- 모순: 빈 문맥에서는 변수에 타입을 매길 수 없습니다.
      rw [PartialMap.getElem_empty] at h
      cases h
    | abs =>
      left
      constructor
    | const _ n =>
      left
      constructor
    | app Γ τ₁ τ₂ t₁ t₂ h₁ h₂ ih₁ ih₂ =>
      right
      subst hΓ
      cases ih₁ (by rfl) with
      | inl hv₁ =>
        cases ih₂ (by rfl) with
        | inl hv₂ =>
          -- `t₁`은 화살표 타입의 값이므로 수가 아니라
          -- 추상화입니다.
          cases hv₁ with
          | abs x τ u =>
            exists <{ [x := t₂] u }>
            apply Step.appAbs
            assumption
          | const n => cases h₁
        | inr hs₂ =>
          obtain ⟨t₂', h⟩ := hs₂
          exists <{ t₁ t₂' }>
          apply Step.app2 <;> assumption
      | inr hs₁ =>
        obtain ⟨t₁', h⟩ := hs₁
        exists <{ t₁' t₂ }>
        apply Step.app1
        assumption
    | succ Γ t₁ h ih =>
      right
      subst hΓ
      cases ih (by rfl) with
      | inl hv =>
        cases hv with
        | abs => cases h
        | const n =>
          exists .const (1 + n)
          apply Step.succConst
      | inr hs =>
        obtain ⟨t₁', hst⟩ := hs
        exists <{ succ t₁' }>
        apply Step.succ
        assumption
    | pred Γ t₁ h ih =>
      right
      subst hΓ
      cases ih (by rfl) with
      | inl hv =>
        cases hv with
        | abs => cases h
        | const n =>
          exists .const (n - 1)
          apply Step.predConst
      | inr hs =>
        obtain ⟨t₁', hst⟩ := hs
        exists <{ pred t₁' }>
        apply Step.pred
        assumption
    | mult Γ t₁ t₂ h₁ h₂ ih₁ ih₂ =>
      right
      subst hΓ
      cases ih₁ (by rfl) with
      | inl hv₁ =>
        cases ih₂ (by rfl) with
        | inl hv₂ =>
          cases hv₁ with
          | abs => cases h₁
          | const n₁ =>
            cases hv₂ with
            | abs => cases h₂
            | const n₂ =>
              exists .const (n₁ * n₂)
              apply Step.multConst
        | inr hs₂ =>
          obtain ⟨t₂', hst⟩ := hs₂
          exists <{ t₁ * t₂' }>
          apply Step.mult2 <;> assumption
      | inr hs₁ =>
        obtain ⟨t₁', hst⟩ := hs₁
        exists <{ t₁' * t₂ }>
        apply Step.mult1
        assumption
    | ite0 Γ t₁ t₂ t₃ τ₀ h₁ h₂ h₃ ih₁ ih₂ ih₃ =>
      right
      subst hΓ
      cases ih₁ (by rfl) with
      | inl hv₁ =>
        cases hv₁ with
        | abs => cases h₁
        | const n =>
          cases n with
          | zero =>
            exists t₂
            apply Step.if0Zero
          | succ n' =>
            exists t₃
            apply Step.if0Nonzero
      | inr hs₁ =>
        obtain ⟨t₁', hst⟩ := hs₁
        exists <{ if0 t₁' then t₂ else t₃ }>
        apply Step.if0Step
        assumption
```
:::gradeTheorem "4" StlcArith.progress
:::
:::::

::::::

```lean
end StlcArith
```

:::dev PotentialImprovement
```
(a) Is there a type τ that makes
X ↦ τ ; ∅ ⊢ if0 ((λX:Nat. pred X) X.fst) then X.snd else (X.fst, X.fst) ⦂ Nat × Nat
provable? If so, what is it?
Answer: Yes: τ = Nat × (Nat × Nat).
(b) Are there types σ and τ that make
∅ ⊢ λX:τ. λY:τ. X Y ⦂ σ
provable? If so, what are they?
Answer: No; it would have to be the case that τ = τ → σ, but there can be no such
(finite) type τ.

-----------------------

(a) Suppose we add a term foo with the following evaluation rules:
(λx:τ. x) ⟶ foo    (foo1)
foo ⟶ 0            (foo2)
Do progress and preservation continue to hold after this change, or does one (or do both) fail?
Why?
Answer: Preservation fails, since we have no typing rules for foo but λx:τ. x has type τ → τ.
Progress still holds: we are only adding to the step relation, and this can never damage progress.
(b) Suppose we add a term zap, with the following evaluation rule
t ⟶ zap            (zap)
and the following typing rule:
Γ ⊢ zap ⦂ τ        (zap)
Do progress and preservation continue to hold after this change, or does one (or do both) fail?
Why?
Answer: Both properties continue to hold. Progress holds trivially: every term can take a step to
zap! Preservation holds because zap can have any type.
(c) Suppose we change appAbs to the following rule:
(λx:τ. t₁₂) t₂ ⟶ [x:=t₂]t₁₂    (appAbs')
Do progress and preservation continue to hold after this change, or does one (or do both) fail?
Why?
Answer: Both properties continue to hold. (Substitution preserves typing irrespective of whether
the term being substituted into another term is a value or not.)
```
:::

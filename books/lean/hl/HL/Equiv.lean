import SFLMeta

import LF.CustomTactics
import LF.Typeclasses
import HL.Imp

open Verso.Genre Manual
open SFLMeta

#doc (Manual) "Equiv: 프로그램 동치" =>
%%%
tag := "Equiv"
htmlSplit := .never
file := some "Equiv"
%%%

```lean
open scoped HasEval MyGetElem Com
```

이 장에서는 {ref "Imp"}[Imp]의 식과 명령에 대한 _행동 동치_(behavioral equivalence)라는 개념을 세워 나갑니다.

::::full
이 개념이 어떻게 쓰이는지 보여 주기 위해, 상수 접기 같은 프로그램 변환이 행동을 보존함을 검증합니다. 그 과정에서 두 프로그램이 동치가 _아님_을 증명하는 기법도 살펴봅니다. 마지막으로, Imp를 비결정적으로 만들면 동치가 무엇을 뜻하게 되는지 자세히 들여다보며 장을 마무리합니다.

*연습문제를 풀 때의 조언:*

- 이 장에서 여러분에게 요구하는 Lean 증명은 대부분 우리가 이미 보여 준 증명과 비슷합니다. 연습문제에 손대기 전에 시간을 들여 우리 증명을 (비형식적으로도, Lean에서도) 직접 따라가 보고 세부 사항까지 이해했는지 확인하세요. 그러면 수고를 크게 덜 수 있습니다.

- 이제 우리가 다루는 Lean 증명은 꽤 복잡해서, 이것저것 무작정 시도해 보거나 감에 의존해서는 끝내기가 사실상 불가능합니다. 그 성질이 왜 참인지, 증명이 어떻게 진행될지에 대한 생각을 먼저 갖고 시작해야 합니다. 가장 좋은 방법은 형식적 증명에 착수하기 전에 비형식적 증명을, 적어도 그 개요만이라도 종이에 써 보는 것입니다. 정리가 참이라는 것을 직관적으로 납득시켜 주는 증명이면 됩니다. 아니면 친구를 붙잡고 그 정리가 참이라고 설득해 본 뒤, 그 설명을 형식화해 보세요.

- 자동화를 써서 수고를 줄이세요! 이 장의 증명들은 모든 경우를 명시적으로 다 적으려고 하면 꽤 길어질 수 있습니다.
::::

# 행동 동치

::::full
{ref "Slang"}[Slang 장]에서 우리는 아주 단순한 프로그램 변환인 `optimize0plus` 함수의 정확성을 살펴보았습니다. 그때 다룬 프로그래밍 언어는 변수가 없는 첫 번째 버전의 산술식 언어였기 때문에, 그 설정에서는 프로그램 변환이 정확하다는 것이 무슨 뜻인지 정의하기가 아주 쉬웠습니다. 변환은 언제나 원래 프로그램과 같은 수로 평가되는 프로그램을 내놓아야 합니다.

완전한 Imp 언어, 특히 대입이 있는 언어에 대해 프로그램 변환의 정확성을 이야기하려면, 가변 상태의 역할을 고려해 더 정교한 정확성 개념을 세워야 합니다. 이를 _행동 동치_라고 부르겠습니다.
::::

::::full
예를 들면 다음과 같습니다.
::::

- `X + 2`는 `1 + X + 1`과 행동 동치입니다.
- `X - X`는 `0`과 행동 동치입니다.
- `(X - 1) + 1`은 `X`와 행동 동치가 _아닙니다_.

## 정의

::::full
변수가 있는 `Aexp`와 `Bexp`에 대해서는 우리가 원하는 정의가 분명합니다. 두 `Aexp` 또는 두 `Bexp`가 모든 상태에서 같은 결과로 평가되면 둘은 "행동 동치"입니다.
::::
행동 동치의 의미는 타입클래스 `Equiv`의 인스턴스로 표현하며, `≃` 표기법으로 나타냅니다.

```lean
class Equiv (α : Type) where
  equiv : α → α → Prop

infix:70 " ≃ " => Equiv.equiv -- `≃` 기호는 \simeq로 입력할 수 있습니다

instance : Equiv Aexp where
  equiv := fun a₁ a₂ =>
    ∀ (st : State), Aexp.eval st a₁ = Aexp.eval st a₂

instance : Equiv Bexp where
  equiv := fun b₁ b₂ =>
    ∀ (st : State), Bexp.eval st b₁ = Bexp.eval st b₂

@[simp]
theorem Aexp.equiv_def {a₁ a₂ : Aexp} :
    a₁ ≃ a₂ ↔ ∀ (st : State), a₁.eval st = a₂.eval st := by rfl

@[simp]
theorem Bexp.equiv_def {b₁ b₂ : Bexp} :
    b₁ ≃ b₂ ↔ ∀ (st : State), b₁.eval st = b₂.eval st := by rfl
```

::::full
다음은 산술식과 불리언 식의 동치에 대한 간단한 예입니다.
::::

```lean
example : aexp { X - X } ≃ aexp { 0 } := by simp
```

```lean
example : bexp { X - X = 0 } ≃ bexp { true } := by simp
```

::::full
명령의 경우에는 사정이 조금 더 미묘합니다. "두 명령을 같은 초기 상태에서 시작했을 때 항상 같은 최종 상태로 평가되면 둘은 행동 동치다"라고 간단히 말할 수는 없습니다. 어떤 명령은 어떤 시작 상태에서 실행하면 아예 어떤 최종 상태에서도 종료하지 않기 때문입니다!

대신 필요한 것은 이것입니다. 두 명령은, 어떤 시작 상태가 주어지든 (1) 둘 다 _발산_하거나(어떤 최종 상태에서도 종료하지 못하거나) (2) 둘 다 같은 최종 상태에서 종료하면 행동 동치입니다. 이를 간결하게 표현하면 "첫 번째 명령이 어떤 상태에서 종료하면 두 번째 명령도 그 상태에서 종료하고, 그 역도 마찬가지다"가 됩니다.
::::

```lean
instance : Equiv Com where
  equiv := fun c₁ c₂ =>
    ∀ {st st' : State},
    (st =[ c₁ ]=> st') ↔ st =[ c₂ ]=> st'

@[simp]
theorem Com.equiv_def {c₁ c₂ : Com} : c₁ ≃ c₂ ↔
    ∀ {st st' : State},
      (st =[ c₁ ]=> st') ↔ (st =[ c₂ ]=> st') := by rfl
```

::::quiz
다음 두 프로그램은 동치일까요?

```display
X := 1;
Y := 2
```

그리고

```display
Y := 2;
X := 1
```

(A) 예    (B) 아니요    (C) 잘 모르겠음
::::

::::quiz
이 두 프로그램은 어떨까요?

```display
X := 1;
Y := 2
```

그리고

```display
X := 2;
Y := 1
```

(A) 예    (B) 아니요    (C) 잘 모르겠음
::::

::::quiz
이 두 프로그램은 어떨까요?

```display
while (1 ≤ X) {
  X := X + 1
}
```

그리고

```display
while (2 ≤ X) {
  X := X + 1
}
```

(A) 예    (B) 아니요    (C) 잘 모르겠음

:::instructors
No. (When started in a state where variable `X` has value `1`,
the first program diverges while the second one halts.)
:::
::::

::::quiz
이 두 프로그램은요?

```display
while (true) {
  while (false) { X := X + 1 }
}
```

그리고

```display
while (false) {
  while (true) { X := X + 1 }
}
```

(A) 예    (B) 아니요    (C) 잘 모르겠음

:::instructors
No. (The first program always diverges; the second
always halts.)
:::
::::

## 간단한 예

```lean
namespace Com
```

::::full
  명령 동치의 예로, 먼저 {name}`skip`이 관련된 자명한 동치부터 살펴봅시다.
::::

```lean
theorem skip_left {c : Com} : imp { skip; c } ≃ c := by
  workinclass!
    rw [equiv_def]
    intro st st''
    constructor
    · intro h
      inversion h with
      | seq st' h1 h2 =>
        inversion h1
        exact h2
    · intro h
      exact EvalR.seq EvalR.skip h
```

::::::full
:::::exercise (rating := 2) (name := "skip_right")
명령 _뒤에_ {name}`skip`을 덧붙여도 동치인 프로그램이 됨을 증명하세요.

```lean
theorem skip_right {c : Com} : imp { c; skip } ≃ c := by
  solution!
    rw [equiv_def]
    intro st st''
    constructor
    · intro h
      inversion h with
      | seq st' h1 h2 =>
        inversion h2
        exact h1
    · intro h
      exact EvalR.seq h EvalR.skip
```

:::gradeTheorem 2 skip_right
:::
:::::
::::::

::::full
비슷하게, 다음은 `if` 명령을 최적화하는 간단한 동치입니다.
::::

```lean
theorem if_true_simple {c₁ c₂ : Com} :
    imp {if (true) {c₁} else {c₂}} ≃ c₁ := by
  rw [equiv_def]
  intro st st'
  constructor
  · intro h
    inversion h with
    | ifTrue hb hc => exact hc
    | ifFalse hb hc => simp at hb
  · intro h
    apply EvalR.ifTrue _ h
    simp
```

::::full
물론 조건이 문자 그대로 `true`인 조건문을 쓰는 프로그래머는 없을 것입니다. (적어도 사람 프로그래머는 말이죠. 컴파일러나 매크로 전처리기는 내부적으로 늘 이런 일을 합니다!) 하지만 조건이 `true`와 _동치인_ 조건문은 쓸 수도 있습니다.
::::

::::full
_정리_: `b`가 `true`와 동치이면, `if (b) {c₁} else {c₂}`는 `c₁`과 동치입니다.
_증명_:
 - (`→`) 모든 `st`와 `st'`에 대해, `st =[ imp {if (b) {c₁} else {c₂}} ]=> st'`이면 `st =[ c₁ ]=> st'`임을 보여야 합니다.

   `st =[ imp {if (b) {c₁} else {c₂}} ]=> st'`을 보이는 데 쓰였을 수 있는 규칙, 즉 {name}`Com.EvalR.ifTrue`와 {name}`Com.EvalR.ifFalse`에 대한 경우 분석으로 진행합니다.

   - `st =[ imp {if (b) {c₁} else {c₂}} ]=> st'`의 유도에서 마지막 규칙이 {name}`Com.EvalR.ifTrue`였다고 합시다. 그러면 {name}`Com.EvalR.ifTrue`의 전제에 의해 `st =[ c₁ ]=> st'`을 얻습니다. 이것이 바로 우리가 증명하려던 것입니다.

   - 반면 `st =[ imp {if (b) {c₁} else {c₂}} ]=> st'`의 유도에서 마지막 규칙이 {name}`Com.EvalR.ifFalse`였다고 합시다. 그러면 `b.eval st = false`이고 `st =[ c₂ ]=> st'`임을 압니다.

     `b`가 `true`와 동치, 즉 모든 `st`에 대해 `b.eval st = (bexp {true}).eval st`임을 떠올려 봅시다. `(bexp {true}).eval st = true`이므로, 특히 `b.eval st = true`라는 뜻입니다. 그런데 {name}`Com.EvalR.ifFalse`는 `b.eval st = false`를 요구하므로 이는 모순입니다. 따라서 마지막 규칙은 {name}`Com.EvalR.ifFalse`였을 수 없습니다.

 - (`←`) 모든 `st`와 `st'`에 대해, `st =[ c₁ ]=> st'`이면 `st =[ imp {if (b) {c₁} else {c₂}} ]=> st'`임을 보여야 합니다.

   `b`가 `true`와 동치이므로 `b.eval st = (bexp {true}).eval st = true`임을 압니다. 이를 `st =[ c₁ ]=> st'`이라는 가정과 함께 쓰면 {name}`Com.EvalR.ifTrue`를 적용해 `st =[ imp {if (b) {c₁} else {c₂}} ]=> st'`을 유도할 수 있습니다.
::::

::::full
다음은 이 증명의 형식적 버전입니다.
::::

```lean
theorem if_true {b : Bexp} {c₁ c₂ : Com} (hb : bexp {true} ≃ b ) :
    imp {if (b) {c₁} else {c₂}} ≃ c₁ := by
  rw [equiv_def]
  intro st st'
  constructor
  · intro h
    inversion h <;> simp_all
  · intro h
    apply EvalR.ifTrue _ h
    simp_all
```

:::::full
::::exercise (rating := 2) (name := "if_false_equiv")
```lean
theorem if_false {b : Bexp} {c₁ c₂ : Com} (hb : bexp {false} ≃ b) :
    imp {if (b) {c₁} else {c₂}} ≃ c₂ := by
  solution!
    rw [equiv_def]
    intro st st'
    constructor
    · intro h
      inversion h <;> simp_all
    · intro h
      apply EvalR.ifFalse _ h
      simp_all
```

:::gradeTheorem 2 if_false
:::
::::
:::::

:::::full
::::exercise (rating := 3) (name := "swap_if_branches")
조건도 함께 부정한다면 `if`의 두 갈래를 맞바꿀 수 있음을 보이세요.

```lean
theorem swap_if_branches {b : Bexp} {c₁ c₂ : Com} :
    imp {if (b) {c₁} else {c₂}} ≃
    imp {if (¬ b) {c₂} else {c₁}} := by
  solution!
    rw [equiv_def]
    intro st st'
    constructor
    · intro h
      inversion h with
      | ifTrue hb hc =>
        apply EvalR.ifFalse _ hc
        simp [hb]
      | ifFalse hb hc =>
        apply EvalR.ifTrue _ hc
        simp [hb]
    · intro h
      inversion h with
      | ifTrue hb hc =>
        apply EvalR.ifFalse _ hc
        simp_all
      | ifFalse hb hc =>
        apply EvalR.ifTrue _ hc
        simp_all
```

:::gradeTheorem 3 swap_if_branches
:::
::::
:::::

::::full
`while` 루프에 대해서도 비슷한 정리 한 쌍을 제시할 수 있습니다. 루프 조건이 {name}`false`와 동치인 루프는 {name}`skip`과 동치이고, 루프 조건이 {name}`true`와 동치인 루프는 `while (true) {skip}`(또는 종료하지 않는 다른 어떤 프로그램)과 동치입니다.
::::

::::full
이 중 첫 번째 사실은 쉽습니다.
::::

```lean
theorem while_false {b : Bexp} {c : Com} (hb : b ≃ bexp {false}) :
    imp {while (b) {c}} ≃ imp {skip} := by
  rw [equiv_def]
  intro st st''
  constructor
  · intro h
    inversion h with
    | whileFalse => exact EvalR.skip
    | whileTrue st' hb' hc hloop =>
      simp_all
  · intro h
    inversion h
    apply EvalR.whileFalse
    simp_all
```

:::::full
::::exercise (rating := 2) (name := "while_false_informal") (level := Advanced) (optional := true)
`while_false`의 비형식적 증명을 쓰세요.

:::solution
_Theorem_: For all `b` and `c`, if `b` is equivalent to `false`,
then `while (b) {c}` is equivalent to `skip`.

_Proof_:
- (`→`) We know that `b` is equivalent to `false`.  We must
  show, for all `st` and `st'`, that if
  `st =[ while (b) {c} ]=> st'` then `st =[ skip ]=> st'`.

  There are only two ways we can have `st =[ while (b) {c} ]=> st'`:
  using `Com.EvalR.whileFalse` and `Com.EvalR.whileTrue`.

  - Suppose the final rule used to show `st =[ while (b) {c} ]=> st'`
    was `Com.EvalR.whileFalse`.  We then know that `st = st'`;
    by `Com.EvalR.skip`, we know that `st =[ skip ]=> st`.

  - Suppose the final rule used to show `st =[ while (b) {c} ]=> st'`
    was `Com.EvalR.whileTrue`.  But this rule only applies when
    `b.eval st = true`.  However, we are assuming that
    `b` is equivalent to `false`, i.e., for all
    `st`, `b.eval st = (bexp {false}).eval st = false`.  So we have
    a contradiction, and the final rule could not have been
    `Com.EvalR.whileTrue` after all.

- (`←`) We know that `b` is equivalent to `false`.  We must
  show, for all `st` and `st'`, that if `st =[ skip ]=> st'`
  then `st =[ while (b) {c} ]=> st'`.

  `Com.EvalR.skip` is the only rule that could have proven
  `st =[ skip ]=> st'`, so we know that `st' = st`.  We must show
  that `st =[ while (b) {c} ]=> st`.

  Since `b` is equivalent to `false`, we know that
  `b.eval st = false`.  By `Com.EvalR.whileFalse`, then, we can derive
  that `st =[ while (b) {c} ]=> st`, and we are done.
:::
::::
:::::

::::full
두 번째 사실을 증명하려면, 루프 조건이 {name}`true`와 동치인 `while` 루프는 결코 종료하지 않는다는 보조 보조정리가 필요합니다.
::::

::::full
_보조정리_: `b`가 {name}`true`와 동치이면, `st =[ while (b) {c} ]=> st'`일 수는 없습니다.

_증명_: `st =[ while (b) {c} ]=> st'`이라고 가정합시다. 이 가정이 모순으로 이어진다는 것을 `st =[ while (b) {c} ]=> st'`의 유도에 대한 귀납법으로 보이겠습니다. 고려해야 할 경우는 {name}`Com.EvalR.whileFalse`와 {name}`Com.EvalR.whileTrue` 두 가지뿐이고, 나머지 경우는 모순입니다.

- `st =[ while (b) {c} ]=> st'`이 {name}`Com.EvalR.whileFalse` 규칙으로 증명되었다고 합시다. 그러면 가정에 의해 `b.eval st = false`입니다. 그러나 이는 `b`가 `true`와 동치라는 가정과 모순입니다.

- `st =[ while (b) {c} ]=> st'`이 {name}`Com.EvalR.whileTrue` 규칙으로 증명되었다고 합시다. 그러면 다음이 성립해야 합니다.

  1. `b.eval st = true`이고,
  2. `st =[ c ]=> st₀`이면서 `st₀ =[ while (b) {c} ]=> st'`인 어떤 `st₀`가 존재합니다.
  3. 또한 `st₀ =[ while (b) {c} ]=> st'`이 모순으로 이어진다는 귀납 가설이 주어져 있습니다.

  2와 3에 의해 모순을 얻습니다.
::::

```lean
theorem while_true_nonterm {b : Bexp} {c : Com} {st st' : State}
    (hb : b ≃ bexp {true}) :
    ¬ st =[ while (b) {c} ]=> st' := by
  workinclass!
    intro contra
    generalize heq : (imp {while (b) {c}}) = com at contra
    induction contra with
    | whileFalse hb' =>
      injection heq with hbeq hceq
      subst hbeq
      simp_all -- hb와 hb'은 서로 모순입니다
    | whileTrue hb' hc' hwhile ih1 ih2 =>
      exact ih2 heq
    | skip | asgn | seq | ifTrue | ifFalse =>
      -- `heq`는 서로 다른 명령이 같다고 말합니다
      contradiction
```

:::::full
::::exercise (rating := 2) (name := "while_true_nonterm_informal") (optional := true)
보조정리 `while_true_nonterm`이 무슨 뜻인지 말로 설명하세요.

:::solution
The lemma `while_true_nonterm` claims that if a `Bexp` `b` is
equivalent to `true` (i.e., if `∀ st, b.eval st = true`),
then it is not possible to construct a derivation
`st =[ while (b) {c} ]=> st'` for any `st`, `st'`, or `c`.

We can understand this lack of a derivation as nontermination: the
reason a derivation can't be constructed is because the
`Com.EvalR.whileTrue` rule would need to be applied infinitely many times,
but derivations are finite.
:::
::::

::::exercise (rating := 2) (name := "while_true")
다음 정리를 증명하세요. _힌트_: 여기서는 `while_true_nonterm`을 사용하는 것이 좋습니다.

```lean
theorem while_true {b : Bexp} {c : Com} (hb : b ≃ bexp {true}) :
    imp {while (b) {c}} ≃ imp {while (true) {skip}} := by
  solution!
    rw [equiv_def]
    intro st st'
    constructor
    · intro h
      exfalso
      exact while_true_nonterm hb h
    · intro h
      exfalso
      apply while_true_nonterm _ h
      rw [Bexp.equiv_def]
      intro
      rfl
```

:::gradeTheorem 2 while_true
:::
::::
:::::

::::full
`while` 명령에 관한 더 흥미로운 사실은, 루프 본문을 몇 번이든 "펼쳐도" 의미가 바뀌지 않는다는 것입니다.

루프 펼치기는 실제 컴파일러라면 어디서나 쓰는 중요한 변환이므로, 그 정확성은 단순히 학문적인 관심거리 이상입니다!
::::

```lean
theorem loop_unrolling {b : Bexp} {c : Com} :
    imp { while (b) {c} } ≃
    imp {
      if (b) {c} else {skip};
      while (b) {c}
    } := by
  workinclass!
    rw [equiv_def]
    intro st st'
    constructor
    · intro h
      inversion h with
      | whileFalse hb =>
        apply EvalR.seq (st' := st)
        · exact EvalR.ifFalse hb EvalR.skip
        · exact EvalR.whileFalse hb
      | whileTrue stmid hb hc hloop =>
        apply EvalR.seq _ hloop
        exact EvalR.ifTrue hb hc
    · intro h
      inversion h with
      | seq stmid h1 h2 =>
        inversion h1 with
        | ifTrue hb hc =>
          exact EvalR.whileTrue hb hc h2
        | ifFalse hb hc =>
          inversion hc
          exact h2
```

:::::full
::::exercise (rating := 2) (name := "seq_assoc") (optional := true)
```lean
theorem seq_assoc {c₁ c₂ c₃ : Com} :
  imp {~(imp {c₁; c₂}); c₃} ≃ imp {c₁; c₂; c₃} := by
    solution!
      intro st₁ st₂
      constructor <;> intro h
      · inversion h with
        | seq h₁ h₂ =>
            inversion h₁
            apply EvalR.seq; assumption
            apply EvalR.seq <;> assumption
      · inversion h with
        | seq h₁ h₂ =>
            inversion h₂
            apply EvalR.seq <;> try assumption
            apply EvalR.seq <;> assumption
```
::::
:::::

::::full
대입이 관련된 프로그램 성질을 증명할 때, 우리가 프로그램 상태의 동등성을 외연적으로 다루고 있다는 사실(예를 들어 `x →ₜ m[x] ; m`과 `m`은 같은 맵입니다)이 요긴하게 쓰입니다.
::::

```lean
theorem identity_assignment {x : Ident} :
    imp { x := ~(.id x) } ≃ imp { skip } := by
  rw [equiv_def]
  intro st st'
  constructor
  · intro h
    inversion h with
    | asgn n h =>
      subst h
      simp only [Aexp.eval_id, TotalMap.update_same]
      exact Com.EvalR.skip
  · intro h
    inversion h
    have h' : st =[ x := ~(.id x) ]=> x →ₜ st[x] ; st := by
      apply Com.EvalR.asgn
      simp
    simp_all [TotalMap.update_same]
```

:::::full
::::exercise (rating := 2) (name := "assign_equiv")
```lean
theorem assign_equiv {x : Ident} {a : Aexp} (ha : .id x ≃ a) :
    imp { skip } ≃ imp { x := a } := by
  solution!
    rw [equiv_def]
    rw [Aexp.equiv_def] at ha
    intro st st'
    constructor
    · intro h
      inversion h
      have h' : st =[ x := a ]=> x →ₜ st[x]; st := by
        apply Com.EvalR.asgn
        simp [← ha]
      simp_all [← ha]
    · intro h
      inversion h with
      | asgn n h =>
        subst h
        simp only [← ha, Aexp.eval_id, TotalMap.update_same]
        exact Com.EvalR.skip
```

:::gradeTheorem 2 assign_equiv
:::
::::
:::::

:::::full
::::exercise (rating := 2) (name := "equiv_classes") (optional := true)
다음 프로그램들 가운데 Imp에서 서로 동치인 것끼리 묶으세요. 답은 리스트의 리스트로 제시해야 하며, 각 하위 리스트는 서로 동치인 프로그램들의 묶음 하나를 나타냅니다. 예를 들어 프로그램 (a)부터 (h)까지는 모두 서로 동치이지만 (i)와는 동치가 아니라고 생각한다면, 답은 다음과 같은 모양이어야 합니다.

```
[ [progA, progB, progC, progD, progE, progF, progG, progH], [progI] ]
```

답은 아래의 `equiv_classes` 정의에 적으세요.

```lean
def progA : Com :=
  imp {
    while (X > 0) {
       X := X + 1
    }
  }

def progB : Com :=
  imp {
    if (X = 0) {
       X := X + 1;
       Y := 1
     } else {
       Y := 0
     };
     X := X - Y;
     Y := 0
  }

def progC : Com :=
  imp { skip }

def progD : Com :=
  imp {
    while (X ≠ 0) {
       X := (X * Y) + 1
    }
  }

def progE : Com :=
  imp { Y := 0 }

def progF : Com :=
  imp {
    Y := X + 1;
    while (X ≠ Y) {
      Y := X + 1
    }
  }

def progG : Com :=
  imp {
    while (true) {
      skip
    }
  }

def progH : Com :=
  imp {
    while (X ≠ X) {
      X := X + 1
    }
  }

def progI : Com :=
  imp {
    while (X ≠ Y) {
      X := Y + 1
    }
  }
```

```lean
def equiv_classes : List (List Com) := solution!(
  [ [progA, progD] ,
    [progB, progE] ,
    [progC, progH] ,
    [progF, progG] ,
    [progI] ]
)
```

::::
:::::

# 행동 동치의 성질

::::full
다음으로 프로그램 동치의 몇 가지 기본적인 성질을 살펴봅니다.
::::

## 동치 관계로서의 행동 동치

::::full
먼저 {name}`Aexp`, {name}`Bexp`, {name}`Com`에 대한 동치가 정말로 _동치 관계_인지, 즉 반사적이고 대칭적이며 추이적인지 확인해 봅시다. 증명은 모두 쉽습니다.

또한 각 반사성 보조정리에는 `@[refl]` 속성(attribute)을 붙입니다. 이렇게 하면 {tactic}`rfl` 택틱이 `c = c`를 닫듯이 `c ≃ c` 같은 목표도 곧바로 닫을 수 있습니다. 같은 식으로 각 대칭성 보조정리에는 `@[symm]` 속성을 붙이는데, 그러면 {tactic}`symm` 택틱이 `=`에 대해 하는 것과 똑같이 `≃`로 진술된 목표나 가설의 양변을 맞바꿀 수 있습니다.
::::

```lean
end Com

@[refl]
theorem Aexp.equiv_refl (a : Aexp) : a ≃ a := by simp_all
@[symm]
theorem Aexp.equiv_symm {a₁ a₂ : Aexp} (h : a₁ ≃ a₂) :
    a₂ ≃ a₁ := by simp_all
theorem Aexp.equiv_trans {a₁ a₂ a₃ : Aexp} (h₁ : a₁ ≃ a₂)
    (h₂ : a₂ ≃ a₃) : a₁ ≃ a₃ := by simp_all

@[refl]
theorem Bexp.equiv_refl {b : Bexp} : b ≃ b := by simp_all
@[symm]
theorem Bexp.equiv_symm {b₁ b₂ : Bexp} (h : b₁ ≃ b₂) :
    b₂ ≃ b₁ := by simp_all
theorem Bexp.equiv_trans {b₁ b₂ b₃ : Bexp} (h₁ : b₁ ≃ b₂)
    (h₂ : b₂ ≃ b₃) : b₁ ≃ b₃ := by simp_all

@[refl]
theorem Com.equiv_refl {c : Com} : c ≃ c := by simp_all
@[symm]
theorem Com.equiv_symm {c₁ c₂ : Com} (h : c₁ ≃ c₂) :
    c₂ ≃ c₁ := by simp_all
theorem Com.equiv_trans {c₁ c₂ c₃ : Com} (h₁ : c₁ ≃ c₂)
    (h₂ : c₂ ≃ c₃) : c₁ ≃ c₃ := by simp_all
```

::::full
Lean의 표준 라이브러리에는 동치 관계를 나타내는 정의가 있는데, 짐작하듯이 이름은 {name}`Equivalence`입니다. 어떤 관계가 {name}`Equivalence`임을 보이려면 위의 세 가지 성질의 증명만 제공하면 됩니다.

```lean
theorem Com.equiv_equivalence : Equivalence (Equiv.equiv (α := Com)) where
  refl := @Com.equiv_refl
  symm := Com.equiv_symm
  trans := Com.equiv_trans
```
::::

## 합동으로서의 행동 동치

::::full
덜 자명하지만, 행동 동치는 _합동_(congruence)이기도 합니다. 즉, 두 하위 프로그램이 동치이면 그것들을 품고 있는 더 큰 프로그램들도 동치입니다.

```display +centered
       a ≃ a'
----------------------
(x := a) ≃ (x := a')

      c₁ ≃ c₁'
      c₂ ≃ c₂'
----------------------
(c₁; c₂) ≃ (c₁'; c₂')
```

... 다른 형태의 명령에 대해서도 마찬가지입니다.

(여기서 추론 규칙 표기법을 쓰는 것은 귀납적 정의의 일부로서가 아니라, 몇 가지 타당한 함의를 읽기 좋은 형태로 적기 위해서일 뿐임에 유의하세요. 이 함의들은 아래에서 증명합니다.)
::::

::::full
이런 합동 성질이 왜 중요한지는 다음 절에서(`Com.foldConstants_sound`의 증명에서) 구체적인 예로 보게 됩니다. 하지만 핵심은, 합동 성질 덕분에 큰 프로그램의 작은 부분을 그와 동치인 작은 부분으로 바꾸고도, 바뀌지 않은 부분에 대해 명시적으로 증명하지 _않고_ 두 큰 프로그램 전체가 동치임을 알 수 있다는 것입니다. 즉, 큰 프로그램에 작은 변경을 가할 때의 "증명 부담"은 프로그램의 크기가 아니라 변경의 크기에 비례합니다!
::::

```lean
theorem Com.congruence_asgn {x : Ident} {a a' : Aexp} (ha : a ≃ a') :
    imp {x := a} ≃ imp {x := a'} := by
  rw [equiv_def]
  intro st st'
  constructor <;>
  · intro h
    inversion h with
    | asgn n h =>
      subst h
      apply Com.EvalR.asgn
      simp_all
```

::::full
루프에 대한 합동 성질은 귀납법이 필요하기 때문에 조금 더 흥미롭습니다.

_정리_: 동치는 `while`에 대해 합동입니다. 즉, `b`가 `b'`와 동치이고 `c`가 `c'`와 동치이면, `while (b) {c}`는 `while (b') {c'}`와 동치입니다.

_증명_: `b`가 `b'`와 동치이고 `c`가 `c'`와 동치라고 합시다. 모든 `st`와 `st'`에 대해, `st =[ while (b) {c} ]=> st'`일 때 그리고 그때에만 `st =[ while (b') {c'} ]=> st'`임을 보여야 합니다. 두 방향을 따로 살펴봅니다.

  - (`→`) `st =[ while (b) {c} ]=> st'`의 유도에 대한 귀납법으로, `st =[ while (b) {c} ]=> st'`이면 `st =[ while (b') {c'} ]=> st'`임을 보입니다. 자명하지 않은 경우는 유도의 마지막 규칙이 {name}`Com.EvalR.whileFalse`이거나 {name}`Com.EvalR.whileTrue`인 경우뿐입니다.

      - {name}`Com.EvalR.whileFalse`: 이 경우 규칙의 형태로부터 `b.eval st = false`와 `st = st'`를 얻습니다. 그런데 `b`와 `b'`가 동치이므로 `b'.eval st = false`이고, 따라서 {name}`Com.EvalR.whileFalse`를 적용할 수 있어 원하던 대로 `st =[ while (b') {c'} ]=> st'`를 얻습니다.

      - {name}`Com.EvalR.whileTrue`: 이번에는 규칙의 형태로부터 `b.eval st = true`를 얻고, 어떤 상태 `st'₀`에 대해 `st =[ c ]=> st'₀`과 `st'₀ =[ while (b) {c} ]=> st'`를 얻으며, 귀납 가설 `st'₀ =[ while (b') {c'} ]=> st'`도 얻습니다.

        `c`와 `c'`가 동치이므로 `st =[ c' ]=> st'₀`임을 압니다. 또 `b`와 `b'`가 동치이므로 `b'.eval st = true`입니다. 이제 {name}`Com.EvalR.whileTrue`를 적용할 수 있어 원하던 대로 `st =[ while (b') {c'} ]=> st'`를 얻습니다.

  - (`←`) 비슷합니다.
::::

```lean
theorem Com.congruence_while {b b' : Bexp} {c c' : Com}
    (hb : b ≃ b') (hc : c ≃ c') :
    imp {while (b) {c}} ≃ imp {while (b') {c'}} := by
  workinclass!
    rw [equiv_def]
    intro st st'
    constructor
    · intro h
      generalize heq : (imp {while (b) {c}}) = com at h
      induction h with
      | whileFalse hb' =>
        injection heq with hbeq hceq
        subst hbeq
        apply Com.EvalR.whileFalse
        rw [← hb]
        exact hb'
      | whileTrue hb' hc' hwhile _ ih2 =>
        injection heq with beq ceq
        subst beq ceq
        rw [hb] at hb'
        specialize ih2 (by rfl)
        apply Com.EvalR.whileTrue hb' _ ih2
        · rw [equiv_def] at hc
          exact hc.mp hc'
      | skip | asgn | seq | ifTrue | ifFalse =>
        contradiction
    · intro h
      generalize heq : (imp {while (b') {c'}}) = com at h
      induction h with
      | whileFalse hb' =>
        injection heq with hbeq hceq
        subst hbeq
        apply Com.EvalR.whileFalse
        rw [hb]
        exact hb'
      | whileTrue hb' hc' hwhile _ ih2 =>
        injection heq with beq ceq
        subst beq ceq
        rw [← hb] at hb'
        specialize ih2 (by rfl)
        apply Com.EvalR.whileTrue hb' _ ih2
        · rw [equiv_def] at hc
          exact hc.mpr hc'
      | skip | asgn | seq | ifTrue | ifFalse =>
        contradiction
```

:::::full
::::exercise (rating := 3) (name := "Com.congruence_seq") (optional := true)
```lean
theorem Com.congruence_seq {c₁ c₁' c₂ c₂' : Com}
    (hc₁ : c₁ ≃ c₁') (hc₂ : c₂ ≃ c₂') :
    imp {c₁ ; c₂} ≃ imp {c₁' ; c₂'} := by
  solution!(
    intro st st'
    constructor
    · intro h
      inversion h with
      | seq hc₁' hc₂' =>
        rw [equiv_def] at hc₁
        rw [equiv_def] at hc₂
        exact Com.EvalR.seq (hc₁.mp hc₁') (hc₂.mp hc₂')
    · intro h
      inversion h with
      | seq hc₁' hc₂' =>
        rw [equiv_def] at hc₁
        rw [equiv_def] at hc₂
        exact Com.EvalR.seq (hc₁.mpr hc₁') (hc₂.mpr hc₂')
  )
```
::::

::::exercise (rating := 3) (name := "Com.congruence_if")
```lean
theorem Com.congruence_if {b b' : Bexp} {c₁ c₁' c₂ c₂' : Com}
   (hb : b ≃ b') (hc₁ : c₁ ≃ c₁') (hc₂ : c₂ ≃ c₂') :
    imp {if (b) {c₁} else {c₂}} ≃
    imp {if (b') {c₁'} else {c₂'}} := by
  solution!(
    intro st st'
    constructor
    · intro h
      inversion h with
      | ifTrue hb' hc₁' =>
        rw [hb] at hb'
        apply Com.EvalR.ifTrue <;> try assumption
        · rw [equiv_def] at hc₁
          exact (hc₁.mp hc₁')
      | ifFalse hb' hc₂' =>
        rw [hb] at hb'
        apply Com.EvalR.ifFalse <;> try assumption
        · rw [equiv_def] at hc₂
          exact (hc₂.mp hc₂')
    · intro h
      inversion h with
      | ifTrue hb' hc₁' =>
        rw [← hb] at hb'
        apply Com.EvalR.ifTrue <;> try assumption
        · rw [equiv_def] at hc₁
          exact (hc₁.mpr hc₁')
      | ifFalse hb' hc₂' =>
        rw [← hb] at hb'
        apply Com.EvalR.ifFalse <;> try assumption
        · rw [equiv_def] at hc₂
          exact (hc₂.mpr hc₂')
  )
```

:::gradeTheorem 3 Com.congruence_if
:::
::::
:::::

::::full
예를 들어, 다음은 두 프로그램과 이 합동 정리들을 이용해 두 프로그램이 동치임을 보이는 증명입니다.

```lean
example :
    imp {X := 0; if (X = 0) {Y := 0} else {Y := 42}} ≃
    imp {X := 0; if (X = 0) {Y := X - X} else {Y := 42}} := by
  apply Com.congruence_seq
  · apply Com.equiv_refl
  · apply Com.congruence_if
    · apply Bexp.equiv_refl
    · apply Com.congruence_asgn
      simp
    · apply Com.equiv_refl
```
::::

:::dev "Cheng (chengz3)" PotentialImprovement (year := 2026)
This exercise is required (Advanced) in the Rocq original. It was made optional to lighten the Fall 2026 homework that bundles Slang, Imp, and Equiv in one week. If the homework grouping changes, consider making it required again; it would then need a `:::grade` block with `GRADE_MANUAL 3: not_congr`.
:::

::::::full
:::::exercise (rating := 3) (name := "not_congr") (level := Advanced) (optional := true) (manual := true)
우리는 {name}`Equiv` 관계가 명령에 대해 동치 관계이면서 합동임을 보였습니다. 동치 관계이지만 합동은 _아닌_ 명령 위의 관계를 생각해 낼 수 있나요? 그 관계를 (형식적으로) 적고, 그것이 동치 관계라는 비형식적 증명의 개요와 함께 합동이 아님을 보이는 반례를 제시하세요.

:::solution
Here's a simple one:

```lean
inductive WeirdRel : Com → Com → Prop where
  | refl {c : Com} : WeirdRel c c
  | symm {c₁ c₂ : Com} : WeirdRel c₁ c₂ → WeirdRel c₂ c₁
  | trans {c₁ c₂ c₃ : Com} :
      WeirdRel c₁ c₂ → WeirdRel c₂ c₃ → WeirdRel c₁ c₃
  | weird : WeirdRel (imp { skip }) (imp { X := X })
```

Some less contrived examples:
- `c₁` and `c₂` are related if either both terminate from an arbitrary
  starting state or both do not terminate from some starting state.
- `c₁` and `c₂` are related if `c₂` can be obtained from `c₁` by
  permuting the names of variables (e.g., renaming `X` to `Y` and `Y`
  to `X`).
:::

:::::
::::::

# 프로그램 변환

::::full
_프로그램 변환_(program transformation)이란 프로그램을 입력으로 받아 수정된 프로그램을 출력으로 내놓는 함수입니다. 상수 접기 같은 컴파일러 최적화가 대표적인 예이지만, 그 밖에도 많은 예가 있습니다.

프로그램 변환이 원래 프로그램의 행동을 보존하면 그 변환은 _건전하다_고 합니다. {name}`Aexp`, {name}`Bexp`, {name}`Com`은 모두 `Equiv` 타입클래스를 통해 `≃` 동치를 갖추고 있으므로, Imp 구문의 종류마다 건전성을 따로 적는 대신 한 번에 일반적인 형태로 진술할 수 있습니다.
::::

```lean
def TransSound {T : Type} [Equiv T] (trans : T → T) : Prop :=
  ∀ (t : T), (trans t) ≃ t

@[simp]
theorem transSound_def {T : Type} [Equiv T] {trans : T → T} :
    TransSound trans ↔ ∀ (t : T), (trans t) ≃ t := by rfl
```

## 상수 접기 변환

::::full
식에 변수 참조가 하나도 없으면 그 식은 _상수_라고 합니다.

상수 접기(constant folding)는 상수 식을 찾아 그 값으로 바꾸는 최적화입니다.
::::

```lean
def Aexp.foldConstants (a : Aexp) : Aexp :=
  match a with
  | .num n => .num n
  | .id x => .id x
  | aexp { a₁ + a₂ } =>
    match a₁.foldConstants, a₂.foldConstants with
    | .num n₁, .num n₂ => .num (n₁ + n₂)
    | a₁', a₂' => aexp { a₁' + a₂' }
  | aexp { a₁ - a₂ } =>
    match a₁.foldConstants, a₂.foldConstants with
    | .num n₁, .num n₂ => .num (n₁ - n₂)
    | a₁', a₂' => aexp { a₁' - a₂' }
  | aexp { a₁ * a₂ } =>
    match a₁.foldConstants, a₂.foldConstants with
    | .num n₁, .num n₂ => .num (n₁ * n₂)
    | a₁', a₂' => aexp { a₁' * a₂' }

@[simp]
theorem Aexp.foldConstants_num (n : Nat) :
    (Aexp.num n).foldConstants = .num n := by rfl
@[simp]
theorem Aexp.foldConstants_id (x : Ident) :
    (Aexp.id x).foldConstants = .id x := by rfl

theorem Aexp.foldConstants_cases (a₁ a₂ : Aexp) :
    (∃ n₁ n₂, a₁.foldConstants = .num n₁ ∧
      a₂.foldConstants = .num n₂) ∨
    (aexp {a₁ + a₂}).foldConstants =
      (aexp {~a₁.foldConstants + ~a₂.foldConstants}) ∧
    (aexp {a₁ - a₂}).foldConstants =
      (aexp {~a₁.foldConstants - ~a₂.foldConstants}) ∧
    (aexp {a₁ * a₂}).foldConstants =
      (aexp {~a₁.foldConstants * ~a₂.foldConstants}) := by
  cases ha₁ : a₁.foldConstants with
  | num n₁ =>
    cases ha₂ : a₂.foldConstants with
    | num n₂ =>
      left
      exists n₁, n₂
    | _ =>
      simp [foldConstants, ha₁, ha₂]
  | _ =>
    simp [foldConstants, ha₁]
```

::::full
{name}`Aexp.foldConstants_cases` 정리도 특성화 보조정리이지만, 지금까지 본 특성화 보조정리들이 언제나 등식이었던 것과는 다릅니다. 그 스타일을 지키려 했다면 다음과 같은 보조정리를 더 작성했을 수도 있습니다.
```lean
-- (실제로 simp 집합에 추가하고 싶지는 않음) @[simp]
theorem Aexp.foldConstants_add_num
  (h₁ : a₁.foldConstants = .num n₁)
  (h₂ : a₂.foldConstants = .num n₂) :
  (aexp{a₁ + a₂}).foldConstants = .num (n₁ + n₂) := by
  simp only [Aexp.foldConstants]
  simp [h₁, h₂]
-- @[simp]
theorem Aexp.foldConstants_add_other
  (h : ¬∃ n₁ n₂,
    a₁.foldConstants = .num n₁ ∧ a₂.foldConstants = .num n₂) :
  (aexp{ a₁ + a₂ }).foldConstants =
    aexp { ~a₁.foldConstants + ~a₂.foldConstants} := by sorry
-- 등등
```
이것들은 _조건부_ {tactic}`simp` 보조정리입니다. 즉, 결론의 등식이 하나 이상의 가설에 의존합니다. 이 가설들 자체가 {name}`Aexp.foldConstants`에 관한 것이어서, {tactic}`simp`는 이 가설들을 재귀적으로 단순화해야 합니다. 그런데 이 가설들은 추상적인 `a₁`에 대해 "`a₁.foldConstants`가 수 리터럴과 같다" 같은 내용을 말하고 있고, {tactic}`simp`는 이것을 더 단순화할 수 없습니다. {name}`Aexp.foldConstants_add_num`의 증명에서 `simp only [Aexp.foldConstants]` 부분 바로 뒤의 상태를 보면 이를 확인할 수 있습니다. 목표에 `match`가 남는데, 증명은 이어서 이것을 따져 보아야 합니다.

:::instructors
You can see this concretely as follows. I didn't add this because I'm not sure we've
explained the auto-equation stuff that Lean would do.

```lean (name := foldConstants_equations)
#print equations Aexp.foldConstants
```

```leanOutput foldConstants_equations
equations:
@[backward_defeq] theorem Aexp.foldConstants.eq_1 : ∀ (n : Nat), (Aexp.num n).foldConstants = Aexp.num n
@[backward_defeq] theorem Aexp.foldConstants.eq_2 : ∀ (x : Ident), (Aexp.id x).foldConstants = Aexp.id x
@[backward_defeq] theorem Aexp.foldConstants.eq_3 : ∀ (a₁ a₂ : Aexp),
  aexp {a₁ + a₂}.foldConstants =
    match a₁.foldConstants, a₂.foldConstants with
    | Aexp.num n₁, Aexp.num n₂ => Aexp.num (n₁ + n₂)
    | a₁', a₂' => aexp {a₁' + a₂'}
@[backward_defeq] theorem Aexp.foldConstants.eq_4 : ∀ (a₁ a₂ : Aexp),
  aexp {a₁ - a₂}.foldConstants =
    match a₁.foldConstants, a₂.foldConstants with
    | Aexp.num n₁, Aexp.num n₂ => Aexp.num (n₁ - n₂)
    | a₁', a₂' => aexp {a₁' - a₂'}
@[backward_defeq] theorem Aexp.foldConstants.eq_5 : ∀ (a₁ a₂ : Aexp),
  aexp {a₁ * a₂}.foldConstants =
    match a₁.foldConstants, a₂.foldConstants with
    | Aexp.num n₁, Aexp.num n₂ => Aexp.num (n₁ * n₂)
    | a₁', a₂' => aexp {a₁' * a₂'}
```
:::

{name}`Aexp.foldConstants_cases` 정리는 복합 식에 흔히 나타나는 패턴을 포착해 이 문제를 덜어 줍니다. 임의의 `a₁`과 `a₂`에 대해 가능한 경우는 둘 중 하나입니다. 접기를 하면 둘 다 수 리터럴이 되는 경우에는 `a₁ + a₂`를 (그리고 `-`와 `*`도) 접으면 하나의 수 리터럴로 줄어들고, 적어도 하나는 그렇지 않은 경우에는 `a₁ + a₂` 등을 접으면 이미 접힌 피연산자들에 연산자를 다시 붙여 식을 재구성할 뿐입니다. 이 정리는 {tactic}`cases`와 함께 써서 증명을 이 두 경우로 나누도록 만든 것입니다. 아래에서 `Aexp.foldConstants_sound`를 증명할 때 그 쓰임새를 보게 됩니다.

참고로 다음과 같은 것도 증명할 수 있습니다.
```lean
theorem Aexp.foldConstants_add_other_left (h : ¬∃ n₁, a₁.foldConstants = .num n₁) :
    aexp{ a₁ + a₂ }.foldConstants = aexp { ~a₁.foldConstants + ~a₂.foldConstants} := by
  rw [Aexp.foldConstants.eq_3]
  split
  next n₁ n₂ h₁ h₂ =>
    exfalso
    apply h
    exists n₁
  next h => rfl
```
::::

```lean
example : (aexp { (1 + 2) * X }).foldConstants =
        (aexp { 3 * X }) := by rfl
```

::::full
 이 버전의 상수 접기는 자명한 덧셈을 없애는 것(예를 들어 `0 + X`를 그냥 `X`로 재작성하는 것) 같은 다른 "뻔한" 일은 하지 않는다는 점에 유의하세요. 단순하게 하려고 최적화 하나에만 집중하는 것입니다.

식을 단순화하는 다른 방법들을 포함시키는 것도 어렵지 않습니다. 정의와 증명이 길어질 뿐입니다. 그중 몇 가지는 연습문제에서 다룹니다.
::::

```lean
example : (aexp { X - ((0 * 6) + Y) }).foldConstants =
      (aexp { X - (0 + Y) }) := by rfl
```

::::full
{name}`Aexp.foldConstants`를 ({name}`Bexp.eq`, {name}`Bexp.neq`, {name}`Bexp.le`, {name}`Bexp.gt` 경우에서) {name}`Bexp`로 끌어올릴 수 있을 뿐 아니라, 상수인 _불리언_ 식도 찾아내 그 자리에서 평가할 수 있습니다.
::::

```lean
def Bexp.foldConstants (b : Bexp) : Bexp :=
  match b with
  | bexp { true } => bexp { true }
  | bexp { false } => bexp { false }
  | bexp { a₁ = a₂ } =>
    match a₁.foldConstants, a₂.foldConstants with
    | .num n₁, .num n₂ =>
      if n₁ = n₂ then bexp { true } else bexp { false }
    | a₁', a₂' => bexp { a₁' = a₂' }
  | bexp { a₁ ≠ a₂ } =>
    match a₁.foldConstants, a₂.foldConstants with
    | .num n₁, .num n₂ =>
      if n₁ ≠ n₂ then bexp { true } else bexp { false }
    | a₁', a₂' => bexp { a₁' ≠ a₂' }
  | bexp { a₁ ≤ a₂ } =>
    match a₁.foldConstants, a₂.foldConstants with
    | .num n₁, .num n₂ =>
      if n₁ ≤ n₂ then bexp { true } else bexp { false }
    | a₁', a₂' => bexp { a₁' ≤ a₂' }
  | bexp { a₁ > a₂ } =>
    match a₁.foldConstants, a₂.foldConstants with
    | .num n₁, .num n₂ =>
      if n₁ > n₂ then bexp { true } else bexp { false }
    | a₁', a₂' => bexp { a₁' > a₂' }
  | bexp { ¬ b₁ } =>
    match b₁.foldConstants with
    | bexp { true } => bexp { false }
    | bexp { false } => bexp { true }
    | b₁' => bexp { ¬ b₁' }
  | bexp { b₁ ∧ b₂ } =>
    match b₁.foldConstants, b₂.foldConstants with
    | bexp { true }, bexp { true } => bexp { true }
    | bexp { true }, bexp { false } => bexp { false }
    | bexp { false }, bexp { true } => bexp { false }
    | bexp { false }, bexp { false } => bexp { false }
    | b₁', b₂' => bexp { b₁' ∧ b₂' }

@[simp]
theorem Bexp.foldConstants_true :
    (bexp { true }).foldConstants = (bexp { true }) := by rfl
@[simp]
theorem Bexp.foldConstants_false :
    (bexp { false }).foldConstants = (bexp { false }) := by rfl

theorem Bexp.foldConstants_comp (a₁ a₂ : Aexp) :
    (∃ n₁ n₂, a₁.foldConstants = .num n₁ ∧
      a₂.foldConstants = .num n₂) ∨
    (bexp {a₁ = a₂}).foldConstants =
      (bexp {~a₁.foldConstants = ~a₂.foldConstants}) ∧
    (bexp {a₁ ≠ a₂}).foldConstants =
      (bexp {~a₁.foldConstants ≠ ~a₂.foldConstants}) ∧
    (bexp {a₁ ≤ a₂}).foldConstants =
      (bexp {~a₁.foldConstants ≤ ~a₂.foldConstants}) ∧
    (bexp {a₁ > a₂}).foldConstants =
      (bexp {~a₁.foldConstants > ~a₂.foldConstants}) := by
  cases ha₁ : a₁.foldConstants with
  | num n₁ =>
    cases ha₂ : a₂.foldConstants with
    | num n₂ =>
      left
      exists n₁, n₂
    | _ =>
      simp [foldConstants, ha₁, ha₂]
  | _ => simp [foldConstants, ha₁]

theorem Bexp.foldConstants_unary (b : Bexp) :
    (b.foldConstants = (bexp { true }) ∨
      b.foldConstants = (bexp { false })) ∨
    (bexp { ¬b }).foldConstants =
      (bexp { ¬~(b.foldConstants)}) := by
  cases hb : b.foldConstants with
  | bool b' =>
    simp_all
  | _ =>
    simp [foldConstants, hb]

theorem Bexp.foldConstants_binary (b₁ : Bexp) (b₂ : Bexp) :
    ((b₁.foldConstants = (bexp { true }) ∨
        b₁.foldConstants = (bexp { false })) ∧
      (b₂.foldConstants = (bexp { true }) ∨
        b₂.foldConstants = (bexp { false }))) ∨
    (bexp {b₁ ∧ b₂}).foldConstants =
      (bexp {~b₁.foldConstants ∧ ~b₂.foldConstants}) := by
  cases hb₁ : b₁.foldConstants with
  | bool b₁' =>
    cases hb₂ : b₂.foldConstants with
    | bool b₂' => simp_all
    | _ => simp [foldConstants, hb₁, hb₂]
  | _ => simp [foldConstants, hb₁]
```

```lean
example : (bexp { true ∧ ¬( false ∧ true) }).foldConstants =
      (bexp { true }) := by
  rfl
example : (bexp { (X = Y) ∧ ( 0 = (2 - (1 + 1))) }).foldConstants =
      (bexp { (X = Y) ∧ true }) := by
  rfl
```

::::full
명령에서 상수를 접으려면, 그 안에 들어 있는 모든 식에 알맞은 접기 함수를 적용하기만 하면 됩니다.
::::

```lean
def Com.foldConstants (c : Com) : Com :=
  match c with
  | imp { skip } => imp { skip }
  | imp { x := a } => imp { x := ~a.foldConstants }
  | imp { c₁ ; c₂ } => imp { ~c₁.foldConstants ; ~c₂.foldConstants }
  | imp { if (b) { c₁ } else { c₂ }} =>
    match b.foldConstants with
    | bexp { true } => c₁.foldConstants
    | bexp { false } => c₂.foldConstants
    | b' =>
      imp { if (b') {~c₁.foldConstants} else { ~c₂.foldConstants} }
  | imp { while (b) {c}} =>
    match b.foldConstants with
    | bexp { true } => imp { while (true) { skip }}
    | bexp { false } => imp { skip }
    | b' => imp { while (b') {~c.foldConstants}}

example :
  (imp {
    X := 4 + 5;
    Y := X - 3;
    if ((X - Y) = (2 + 4)) {skip} else {Y := 0};
    if (0 ≤ (4 - (2 - 1))) {Y := 0} else {skip};
    while (Y = 0) {X := X+1}
  }).foldConstants =
  (imp {
    X := 9;
    Y := X - 3;
    if ((X - Y) = 6) {skip} else {Y := 0};
    Y := 0;
    while (Y = 0) {X := X+1}
  }) := by rfl
```

## 상수 접기의 건전성

::::full
이제 우리가 한 일이 올바르다는 것을 보여야 합니다.
::::

::::full
산술식에 대한 증명은 다음과 같습니다.
::::

```lean
theorem Aexp.foldConstants_sound : TransSound Aexp.foldConstants := by
  intro a st
  induction a with
  | num n | id x => rfl
  | _ a₁ a₂ _ _ =>
    -- `plus`, `minus`, `mult` 경우는 귀납 가설과
    -- 다음 관찰로부터 나옵니다.
    -- `(aexp {a₁ + a₂}).eval st = a₁.eval st + a₂.eval st`
    -- `  = (Aexp.num (a₁.eval st + a₂.eval st)).eval st`
    -- (`minus`/`-`와 `mult`/`*`도 마찬가지).
    cases Aexp.foldConstants_cases a₁ a₂ with
    | inl h =>
      obtain ⟨n₁, n₂, h₁, h₂⟩ := h
      simp_all [foldConstants]
    | inr h =>
      simp_all
```

{tactic}`fun_induction` 택틱을 쓰는 동등한 버전은 더 간단해 보입니다.
```lean
theorem Aexp.foldConstants_sound' :
    TransSound Aexp.foldConstants := by
  intro a st
  fun_induction Aexp.foldConstants <;> simp_all
```

:::::full
::::exercise (rating := 3) (optional := true) (name := "Bexp.fold_eq_informal")
다음은 불리언 식 상수 접기의 건전성 논증 가운데 `eq` 경우에 대한 비형식적 증명입니다. 주의 깊게 읽고 뒤따르는 형식적 증명과 비교해 보세요. 그런 다음 형식적 증명의 `le`와 `gt` 경우를 (가능하면 `eq` 경우를 보지 말고) 채우세요.

_정리_: 불리언 식에 대한 상수 접기 함수 {name}`Bexp.foldConstants`는 건전합니다.

_증명_: 모든 불리언 식 `b`에 대해 `b`가 `b.foldConstants`와 동치임을 보여야 합니다. `b`에 대한 귀납법으로 진행합니다. 여기서는 `b`가 `a₁ = a₂` 꼴인 경우만 보이겠습니다.

이 경우 다음을 보여야 합니다.
```
  (bexp { a₁ = a₂ }).eval st = (bexp { a₁ = a₂ }).foldConstants.eval st
```

고려할 경우는 두 가지입니다.

먼저, 어떤 `n₁`과 `n₂`에 대해 `a₁.foldConstants = aexp { n₁ }`이고 `a₂.foldConstants = aexp { n₂ }`라고 합시다. 이 경우 다음을 얻습니다.

```
  (bexp { a₁ = a₂ }).foldConstants = if (n₁ = n₂) then bexp { true } else bexp { false }
```

그리고

```
  (bexp {a₁ = a₂}).eval st = a₁.eval st = a₂.eval st.
```

산술식에 대한 상수 접기의 건전성(`Aexp.foldConstants_sound`)에 의해 다음을 압니다.

```
           a₁.eval st
         = (a₁.foldConstants).eval st
         = (aexp { n₁ }).eval st
         = n₁
```

그리고

```
           a₂.eval st
         = (a₂.foldConstants).eval st
         = (aexp { n₂ }).eval st
         = n₂
```

따라서

```
          (bexp { a₁ = a₂ }).eval st
         = a₁.eval st = a₂.eval st
         = n₁ = n₂
```

또한 (`n₁ = n₂`인 경우와 `n₁ ≠ n₂`인 경우를 따로 생각해 보면) 다음도 쉽게 알 수 있습니다.

```
          (if n₁ = n₂ then (bexp { true }) else (bexp { false }) ).eval st
         = if n₁ = n₂ then bexp { true }.eval st else bexp { false }.eval st
         = if n₁ = n₂ then true else false
         = n₁ = n₂
```

그러므로 다음이 성립하고,

```
          (bexp { a₁ = a₂ }).eval st
         = n₁ = n₂
         = (if n₁ = n₂ then (bexp { true }) else (bexp { false }) ).eval st,
```

이것이 원하던 결과입니다.

그렇지 않다면 `a₁.foldConstants`와 `a₂.foldConstants` 중 하나는 상수가 아닙니다. 이 경우 다음을 보여야 합니다.

```
           (bexp { a₁ = a₂ }).eval st
         = (bexp { (a₁.foldConstants = a₂.foldConstants) }).eval st,
```

이는 {name}`Bexp.eval`의 정의에 의해 다음을 보이는 것과 같습니다.

```
           a₁.eval st = a₂.eval st
        = (a₁.foldConstants).eval st = (a₂.foldConstants).eval st
```

그런데 산술식에 대한 상수 접기의 건전성(`Aexp.foldConstants_sound`)으로부터 다음을 얻으므로

```
         a₁.eval st = (a₁.foldConstants).eval st
         a₂.eval st = (a₂.foldConstants).eval st
```

이 경우가 완성됩니다.

```lean
theorem Bexp.foldConstants_sound :
    TransSound Bexp.foldConstants := by
  intro b st
  induction b with
  | bool b => cases b <;> rfl
  | eq a₁ a₂ =>
    have h₁ : Aexp.eval st a₁.foldConstants = Aexp.eval st a₁ :=
      Aexp.foldConstants_sound a₁ st
    have h₂ : Aexp.eval st a₂.foldConstants = Aexp.eval st a₂ :=
      Aexp.foldConstants_sound a₂ st
    cases Bexp.foldConstants_comp a₁ a₂ with
    | inl h =>
      -- 유일하게 흥미로운 경우: `a₁`과 `a₂`가 둘 다 접혀서
      -- 상수가 되는 경우
      obtain ⟨n₁, n₂, hn₁, hn₂⟩ := h
      by_cases n₁ = n₂ <;> simp_all [foldConstants]
    | inr h =>
      simp_all
  | neq a₁ a₂ =>
    have h₁ : Aexp.eval st a₁.foldConstants = Aexp.eval st a₁ :=
      Aexp.foldConstants_sound a₁ st
    have h₂ : Aexp.eval st a₂.foldConstants = Aexp.eval st a₂ :=
      Aexp.foldConstants_sound a₂ st
    cases Bexp.foldConstants_comp a₁ a₂ with
    | inl h =>
      obtain ⟨n₁, n₂, hn₁, hn₂⟩ := h
      by_cases n₁ = n₂ <;> simp_all [foldConstants]
    | inr h =>
      simp_all
  | le a₁ a₂ =>
    solution!
      have h₁ : Aexp.eval st a₁.foldConstants = Aexp.eval st a₁ :=
      Aexp.foldConstants_sound a₁ st
      have h₂ : Aexp.eval st a₂.foldConstants = Aexp.eval st a₂ :=
        Aexp.foldConstants_sound a₂ st
      cases Bexp.foldConstants_comp a₁ a₂ with
      | inl h =>
        obtain ⟨n₁, n₂, hn₁, hn₂⟩ := h
        by_cases n₁ ≤ n₂ <;>
          simp_all [foldConstants, Nat.not_le_of_gt]
      | inr h =>
        simp_all
  | gt a₁ a₂ =>
    solution!
      have h₁ : Aexp.eval st a₁.foldConstants = Aexp.eval st a₁ :=
      Aexp.foldConstants_sound a₁ st
      have h₂ : Aexp.eval st a₂.foldConstants = Aexp.eval st a₂ :=
        Aexp.foldConstants_sound a₂ st
      cases Bexp.foldConstants_comp a₁ a₂ with
      | inl h =>
        obtain ⟨n₁, n₂, hn₁, hn₂⟩ := h
        by_cases n₁ > n₂ <;>
          simp_all [foldConstants, Nat.not_lt_of_le]
      | inr h =>
        simp_all
  | not b ih =>
    cases Bexp.foldConstants_unary b with
    | inl h =>
      rcases h with h | h <;> simp_all [foldConstants]
    | inr h =>
      simp_all
  | and b₁ b₂ ih₁ ih₂ =>
    cases Bexp.foldConstants_binary b₁ b₂ with
    | inl h =>
      obtain ⟨h₁ | h₁, h₂ | h₂⟩ := h <;> simp_all [foldConstants]
    | inr h =>
      simp_all
```
::::
:::::

:::::full
::::exercise (rating := 3) (name := "Com.foldConstants_sound")
다음 증명에서 `while` 경우를 완성하세요.

```lean
theorem Com.foldConstants_sound :
    TransSound Com.foldConstants := by
  intro c
  induction c with
  | skip =>
      simp [Com.foldConstants]
  | asgn x a =>
      apply Com.congruence_asgn
      apply Aexp.foldConstants_sound
  | seq c₁ c₂ ih₁ ih₂ =>
      apply Com.congruence_seq <;> assumption
  | cond b c₁ c₂ ih₁ ih₂ =>
      simp only [Com.foldConstants]
      have hb : b.foldConstants ≃ b := by
        apply Bexp.foldConstants_sound
      -- 최적화가 `if`를 없애지 않는다면, 결과는 `ih`와
      -- `Bexp.foldConstants_sound`로부터 쉽게
      -- 증명할 수 있습니다
      cases heq : b.foldConstants <;>
        try (apply Com.congruence_if <;> simp_all)
      · case cond.bool b =>
          cases b with
          | false =>
              apply Com.equiv_trans <;> try assumption
              symm; apply Com.if_false; simp_all
          | true =>
              apply Com.equiv_trans <;> try assumption
              symm; apply Com.if_true; simp_all
  | whileDo b c ih =>
      solution!
        simp only [Com.foldConstants]
        have hb : b.foldConstants ≃ b := by
          apply Bexp.foldConstants_sound
        -- 이번에도, `Com.foldConstants`가 조건을 바꾸지 않거나
        -- 루프 본문을 바꾸지 않는 경우는 `ih`와
        -- `Bexp.foldConstants_sound`로부터 나옵니다
        cases heq : b.foldConstants <;>
          try (apply Com.congruence_while <;> simp_all)
        · case whileDo.bool b =>
          cases b with
          | false =>
              symm; apply Com.while_false; simp_all
          | true =>
              symm; apply Com.while_true; simp_all
```

:::gradeTheorem 3 Com.foldConstants_sound
:::
::::
:::::

## (0 + n) 제거의 건전성 다시 보기

:::suppressPreviousHeaderWhenTerse
:::

:::::full
::::exercise (rating := 4) (name := "optimize0plus_var") (optional := true)
{ref "Slang"}[Slang] 장에 나온 `optimize0plus`의 정의를 떠올려 봅시다.

```display
def optimize0plus (a : Aexp) : Aexp :=
  match a with
  | num   n          => num n
  | plus  (num 0) e₂ => optimize0plus e₂
  | plus  e₁      e₂ => plus  (optimize0plus e₁) (optimize0plus e₂)
  | minus e₁      e₂ => minus (optimize0plus e₁) (optimize0plus e₂)
  | mult  e₁      e₂ => mult  (optimize0plus e₁) (optimize0plus e₂)
```

이 함수는 상태가 없는 옛 버전의 `Aexp`에 대해 정의되어 있다는 점에 유의하세요.

변수를 (건드리지 않고 그대로 두는 방식으로) 처리하는 이 함수의 새 버전을 작성하고, `Bexp`와 명령에 대해서도 비슷한 함수를 작성하세요.

```
Aexp.optimize0plus
Bexp.optimize0plus
Com.optimize0plus
```

```lean
def Aexp.optimize0plus (a : Aexp) : Aexp := solution!(
  match a with
  | Aexp.num n => Aexp.num n
  | Aexp.id x => Aexp.id x
  | (aexp { 0 + a₂ }) => Aexp.optimize0plus a₂
  | (aexp { a₁ + a₂ }) =>
    (aexp { ~(Aexp.optimize0plus a₁) + ~(Aexp.optimize0plus a₂) })
  | (aexp { a₁ - a₂ }) =>
    (aexp { ~(Aexp.optimize0plus a₁) - ~(Aexp.optimize0plus a₂) })
  | (aexp { a₁ * a₂ }) =>
    (aexp { ~(Aexp.optimize0plus a₁) * ~(Aexp.optimize0plus a₂) })
)

def Bexp.optimize0plus (b : Bexp) : Bexp := solution!(
  match b with
  | (bexp { true }) => (bexp { true })
  | (bexp { false }) => (bexp { false })
  | (bexp { a₁ = a₂ }) =>
    (bexp { ~(Aexp.optimize0plus a₁) = ~(Aexp.optimize0plus a₂) })
  | (bexp { a₁ ≠ a₂ }) =>
    (bexp { ~(Aexp.optimize0plus a₁) ≠ ~(Aexp.optimize0plus a₂) })
  | (bexp { a₁ ≤ a₂ }) =>
    (bexp { ~(Aexp.optimize0plus a₁) ≤ ~(Aexp.optimize0plus a₂) })
  | (bexp { a₁ > a₂ }) =>
    (bexp { ~(Aexp.optimize0plus a₁) > ~(Aexp.optimize0plus a₂) })
  | (bexp { ¬ b₁ }) => (bexp { ¬ ~(Bexp.optimize0plus b₁) })
  | (bexp { b₁ ∧ b₂ }) =>
    (bexp { ~(Bexp.optimize0plus b₁) ∧ ~(Bexp.optimize0plus b₂) })
)

def Com.optimize0plus (c : Com) : Com := solution!(
  match c with
  | (imp { skip }) => (imp { skip })
  | (imp { x := a }) => (imp { x := ~(Aexp.optimize0plus a) })
  | (imp { c₁ ; c₂ }) =>
    imp { ~(Com.optimize0plus c₁) ; ~(Com.optimize0plus c₂) }
  | (imp { if (b) {c₁} else {c₂} }) =>
      imp { if (~(Bexp.optimize0plus b)) {~(Com.optimize0plus c₁)}
            else {~(Com.optimize0plus c₂)} }
  | (imp { while (b) {c₁} }) =>
      imp { while (~(Bexp.optimize0plus b))
              {~(Com.optimize0plus c₁)} }
)
```

```lean
theorem test_optimize0plus :
    Com.optimize0plus
       (imp { while (X ≠ 0) { X := 0 + X - 1 } }) =
    (imp { while (X ≠ 0) { X := X - 1 } }) := by
  solution!
    rfl
```

`foldConstants`에 대해 했던 것처럼, 이 세 함수가 건전함을 증명하세요. {name}`Com.optimize0plus`의 증명에서는 꼭 합동 보조정리를 사용하세요. 그렇지 않으면 증명이 _길어집니다_! `foldConstants`의 증명에서처럼 여기서도 {tactic}`fun_induction` 택틱이 도움이 될 것입니다.

```lean
theorem Aexp.optimize0plus_sound :
    TransSound Aexp.optimize0plus := by
  solution!
    intro a st
    fun_induction Aexp.optimize0plus a <;> simp_all

theorem Bexp.optimize0plus_sound :
    TransSound Bexp.optimize0plus := by
  solution!
    intro b st
    fun_induction Bexp.optimize0plus b <;>
      simp_all only [Bexp.eval] <;>
      rw [Aexp.optimize0plus_sound, Aexp.optimize0plus_sound]

theorem Com.optimize0plus_sound :
    TransSound Com.optimize0plus := by
  solution!
    intro c
    induction c with
    | skip => rfl
    | asgn x a =>
        apply Com.congruence_asgn; apply Aexp.optimize0plus_sound
    | seq c₁ c₂ ih₁ ih₂ => apply Com.congruence_seq <;> assumption
    | cond b c₁ c₂ ih₁ ih₂ =>
        apply Com.congruence_if <;> try assumption
        apply Bexp.optimize0plus_sound
    | whileDo b c ih =>
        apply Com.congruence_while <;> try assumption
        apply Bexp.optimize0plus_sound
```

마지막으로, 먼저 ({name}`Com.foldConstants`를 써서) 상수를 접은 다음 ({name}`Com.optimize0plus`를 써서) `0 + n` 항을 제거하는, 명령에 대한 복합 최적화기를 정의해 봅시다.

```lean
def optimizer (c : Com) := Com.optimize0plus (Com.foldConstants c)
```

이 최적화기가 건전함을 증명하세요.

```lean
theorem optimizer_sound : TransSound optimizer := by
  solution!
    intro c
    apply Com.equiv_trans
    · apply Com.optimize0plus_sound
    · apply Com.foldConstants_sound
```

::::
:::::

# 동치가 아님을 증명하기

다음으로 동치가 _아닌_ 프로그램을 몇 가지 살펴봅시다.

`c₁`이 다음 꼴의 명령이고

```
  X := a₁; Y := a₂
```

`c₂`가 다음 명령이라고 합시다.

```
       X := a₁; Y := a₂'
```

여기서 `a₂'`은 `a₂`에 나오는 모든 `X`를 `a₁`으로 치환해 만든 식입니다.

예를 들어 `c₁`과 `c₂`는 다음과 같을 수 있습니다.

```
       c₁  =  (X := 42 + 53;
               Y := Y + X)
       c₂  =  (X := 42 + 53;
               Y := Y + (42 + 53))
```

분명히 이 _특정한_ `c₁`과 `c₂`는 동치입니다. 일반적으로도 그럴까요?

:::full
곧 그렇지 않다는 것을 보게 되겠지만, 지금 잠시 멈추고 반례를 스스로 찾을 수 있는지 시도해 볼 만합니다.
:::

좀 더 형식적으로, 다음은 다른 식 `a` 안에 나오는 주어진 변수 `x`를 모두 산술식 `u`로 치환하는 함수입니다.

```lean
def Aexp.subst (x : Ident) (u : Aexp) (a : Aexp) : Aexp :=
  match a with
  | Aexp.num n       =>
      Aexp.num n
  | Aexp.id x'       =>
      if x = x' then u else Aexp.id x'
  | (aexp { a₁ + a₂ })  =>
      (aexp { ~(Aexp.subst x u a₁) + ~(Aexp.subst x u a₂) })
  | (aexp { a₁ - a₂ }) =>
      (aexp { ~(Aexp.subst x u a₁) - ~(Aexp.subst x u a₂) })
  | (aexp { a₁ * a₂ })  =>
      (aexp { ~(Aexp.subst x u a₁) * ~(Aexp.subst x u a₂) })

example :
  Aexp.subst X (aexp { 42 + 53 }) (aexp { Y + X })
  = (aexp { Y + (42 + 53) }) := by rfl
```

그리고 다음은 우리가 관심을 두는 성질로, 위에서 설명한 명령 `c₁`과 `c₂`가 언제나 동치라는 주장을 나타냅니다.

```lean
def SubstEquivProperty : Prop := ∀ (x₁ x₂ : Ident) (a₁ a₂ : Aexp),
  (imp { x₁ := a₁; x₂ := a₂ }) ≃
  (imp { x₁ := a₁; x₂ := ~(Aexp.subst x₁ a₁ a₂) })
```

안타깝게도 이 성질은 언제나 성립하지는 _않습니다_.

반례는 다음과 같습니다.
```
  X := X + 1; Y := X
```

치환을 수행하면 다음을 얻는데,

```
  X := X + 1; Y := X + 1
```

이는 분명히 동치가 아닙니다.

```lean
theorem subst_inequiv : ¬ SubstEquivProperty := by
  rw [SubstEquivProperty]
  intro contra

  /- 반례는 다음과 같습니다. `SubstEquivProperty`가 성립한다고
     가정하면 다음 두 프로그램이 동치임을
     증명할 수 있고… -/
  let c₁ := imp {X := X + 1; Y := X}
  let c₂ := imp {X := X + 1; Y := X + 1}
  have h : c₁ ≃ c₂ := by
    apply contra
  clear contra

  /- … 그로부터 명령 `c₂`가 서로 다른 두 최종 상태에서
     종료할 수 있음을 보일 수 있습니다.
        st₁ = (Y →ₜ 1 ; X →ₜ 1)
        st₂ = (Y →ₜ 2 ; X →ₜ 1). -/
  let st₁ := Y →ₜ 1 ; X →ₜ 1
  let st₂ := Y →ₜ 2 ; X →ₜ 1
  have h₁ : ∅ =[ c₁ ]=> st₁ := by
    constructor <;> constructor <;> rfl
  have h₂ : ∅ =[ c₂ ]=> st₂ := by
    constructor <;> constructor <;> rfl

  -- 마지막으로, 평가가 결정적이라는 사실을 이용해
  -- 모순을 이끌어 냅니다.
  apply h.mp at h₁
  apply ceval_deterministic h₁ at h₂
  have contra : st₁[Y] = st₂[Y] := by rw [h₂]
  rw [TotalMap.update_eq, TotalMap.update_eq] at contra
  contradiction
```

:::::full
::::exercise (rating := 4) (name := "better_subst_equiv") (optional := true)

위에서 염두에 두었던 동치가 완전히 터무니없는 것은 아니었습니다. 사실 거의 맞았습니다. 올바르게 만들려면 첫 번째 대입문의 우변에 변수 `X`가 나오는 경우만 제외하면 됩니다.

```lean
inductive VarNotUsedInAexp (x : Ident) : Aexp → Prop where
  | num {n : Nat} : VarNotUsedInAexp x (Aexp.num n)
  | id {y : Ident} (h : x ≠ y) : VarNotUsedInAexp x (Aexp.id y)
  | plus {a₁ a₂ : Aexp}
      (h₁ : VarNotUsedInAexp x a₁)
      (h₂ : VarNotUsedInAexp x a₂) :
      VarNotUsedInAexp x ((aexp { a₁ + a₂ }))
  | minus {a₁ a₂ : Aexp}
      (h₁ : VarNotUsedInAexp x a₁)
      (h₂ : VarNotUsedInAexp x a₂) :
      VarNotUsedInAexp x ((aexp { a₁ - a₂ }))
  | mult {a₁ a₂ : Aexp}
      (h₁ : VarNotUsedInAexp x a₁)
      (h₂ : VarNotUsedInAexp x a₂) :
      VarNotUsedInAexp x ((aexp { a₁ * a₂ }))
```

```lean
theorem Aexp.eval_weakening {x : Ident} {st : State} {a : Aexp}
  {ni : Nat}
  (h : VarNotUsedInAexp x a) :
  a.eval (x →ₜ ni ; st) = a.eval st := by

  induction a with
  | num n => rfl
  | id y =>
      inversion h; simp only [Aexp.eval]
      apply TotalMap.update_neq; assumption
  | plus a₁ a₂ ih₁ ih₂
  | minus a₁ a₂ ih₁ ih₂
  | mult a₁ a₂ ih₁ ih₂ =>
      simp only [Aexp.eval]; inversion h;
      rw [ih₁, ih₂] <;> assumption
```

`VarNotUsedInAexp`를 사용해 `SubstEquivProperty`의 올바른 버전을 형식화하고 증명하세요.

:::solution
```lean
theorem Aexp.eval_subst {x : Ident} {st : State} {a₁ a₂ : Aexp}
  (h : VarNotUsedInAexp x a₁) :
  a₂.eval (x →ₜ a₁.eval st ; st) =
    (Aexp.subst x a₁ a₂).eval (x →ₜ a₁.eval st ; st) := by

  induction a₂ generalizing a₁ st with
  | num n => rfl
  | id y =>
      simp only [Aexp.subst]
      by_cases h : x = y
      · subst_vars; symm;
        simp only [Aexp.eval_id, TotalMap.update_eq]
        apply Aexp.eval_weakening; assumption
      · simp_all
  | plus a₁ a₂ ih₁ ih₂
  | minus a₁ a₂ ih₁ ih₂
  | mult a₁ a₂ ih₁ ih₂ =>
      simp only [Aexp.eval, Aexp.subst]
      rw [ih₁, ih₂] <;> assumption

theorem subst_equiv {x₁ x₂ : Ident} {a₁ a₂ : Aexp}
  (h : VarNotUsedInAexp x₁ a₁) :
  imp { x₁ := a₁; x₂ := a₂ } ≃
  imp { x₁ := a₁; x₂ := ~(Aexp.subst x₁ a₁ a₂)} := by

  intro st st'; constructor <;> intro heval
  · inversion heval with
    | seq h₁ h₂ =>
      constructor; assumption
      inversion h₂ <;> subst_vars; constructor
      inversion h₁ <;> subst_vars; symm
      apply Aexp.eval_subst h
  · inversion heval with
    | seq h₁ h₂ =>
      constructor; assumption
      inversion h₂ <;> subst_vars; constructor
      inversion h₁ <;> subst_vars
      apply Aexp.eval_subst h
```
:::
::::
:::::

:::::full
::::exercise (rating := 3) (name := "inequiv_exercise")
무한 루프가 `skip`과 동치가 아님을 증명하세요.

```lean
theorem inequiv_exercise :
  ¬ (imp { while (true) {skip} } ≃ imp { skip }) := by

  solution!
    intro contra
    have h : ¬ (∅ =[ while (true) { skip } ]=> ∅) := by
      apply Com.while_true_nonterm; apply Bexp.equiv_refl
    apply h
    rw [@contra ∅ ∅]
    constructor
```
::::
:::::

# 확장 연습문제: 비결정적 Imp

:::suppressPreviousHeaderWhenTerse
:::

:::::full
({ref "Imp"}[Imp] 장의 정리 `ceval_deterministic`에서) 보았듯이 Imp의 평가 관계는 결정적입니다. 하지만 많은 실제 프로그래밍 언어에서 _비_결정성은 정의의 중요한 부분입니다. 예를 들어 (C와 그 친척 언어 같은) 많은 명령형 언어에서는 함수 인자를 평가하는 순서가 명시되어 있지 않습니다. 그래서 다음 프로그램 조각은

```
  x = 0;
  f(++x, x)
```

컴파일러가 순서를 어떻게 정하느냐에 따라 `f`를 인자 `(1, 0)`으로 호출할 수도 있고 `(1, 1)`로 호출할 수도 있습니다. 이는 프로그래머에게 조금 헷갈릴 수 있지만, 컴파일러 작성자에게는 유용한 자유를 줍니다.

이 연습문제에서는 Imp에 간단한 비결정적 명령을 추가하고, 이 변경이 프로그램 동치에 어떤 영향을 주는지 살펴봅니다. 새 명령의 구문은 `havoc X`이며, 여기서 `X`는 식별자입니다. `havoc X`를 실행하면 변수 `X`에 _임의의_ 수가 비결정적으로 대입됩니다. 예를 들어 다음 프로그램을 실행한 뒤에는

```display
  havoc Y;
  Z := Y * 2
```

`Y`의 값은 어떤 수든 될 수 있고, `Z`의 값은 `Y`의 두 배입니다(따라서 `Z`는 항상 짝수입니다). 결과의 _확률_에 대해서는 아무것도 말하지 않는다는 점에 유의하세요. 이 비결정적 코드를 실행한 뒤 일어날 수 있는 서로 다른 결과가 (무한히) 많다는 것만 말할 뿐입니다.

어떤 의미에서 `havoc`을 수행한 변수는 C 같은 저수준 언어의 초기화되지 않은 변수에 대략 대응합니다. `havoc`을 수행한 뒤에 그 변수는 고정되어 있지만 임의인 수를 담고 있습니다. 언어 정의에 들어 있는 비결정성의 원천은 대부분, 바로 프로그래머가 어느 쪽이 선택되든 신경 쓰지 않기 때문에 존재합니다(그래서 더 빨리 실행될 쪽을 컴파일러가 고르도록 열어 두는 것이 좋습니다).

이 새 언어를 _Himp_("`havoc`으로 확장한 Imp")라고 부르겠습니다.

```lean
namespace Himp
```

Himp를 형식화하기 위해, 먼저 명령의 정의에 절 하나를 추가합니다.

```lean
inductive Com : Type where
  | skip : Com
  | asgn : Ident → Aexp → Com
  | seq : Com → Com → Com
  | cond : Bexp → Com → Com → Com
  | whileDo : Bexp → Com → Com
  | havoc : Ident → Com  --  <--- NEW
```
:::details "표기법 구현: 명령, 매크로 규칙"
```lean
namespace Com

/-- Havoc -/
syntax:max "havoc" ppHardSpace ident : imp_com

open Lean

scoped macro_rules
  | `(imp { $s }) => do
    let stx ← match s with
      | `(imp_com| skip) => ``(Com.skip)
      | `(imp_com| havoc $x:ident) => ``(Com.havoc $x)
      | `(imp_com| $x:ident) => ``(($x : Com))
      | `(imp_com| $c₁ ; $c₂) =>
        ``(Com.seq (imp {$c₁}) (imp {$c₂}))
      | `(imp_com| $x:ident := $a) =>
        ``(Com.asgn $x (aexp {$a}))
      | `(imp_com| if ($b) {$c₁} else {$c₂}) =>
        ``(Com.cond (bexp {$b}) (imp {$c₁}) (imp {$c₂}))
      | `(imp_com| while ($b) {$c}) =>
        ``(Com.whileDo (bexp {$b}) (imp {$c}))
      | `(imp_com| ~$c) => `(($c : Com))
      | _ => Macro.throwUnsupported
    return Imp.Elab.withSourceInfoOf s stx

end Com

open scoped Com

namespace Delab
open Lean PrettyPrinter Imp.Delab

@[app_unexpander Com.havoc]
def unexpandComHavoc : Unexpander
  | `($_ $x:ident) => `(imp { havoc $x:ident })
  | _ => throw ()

attribute [app_unexpander Com.skip] unexpandComSkip
attribute [app_unexpander Com.asgn] unexpandComAsgn
attribute [app_unexpander Com.seq] unexpandComSeq
attribute [app_unexpander Com.cond] unexpandComCond
attribute [app_unexpander Com.whileDo] unexpandComWhileDo

end Delab
```

```lean
/-- info: imp {havoc X} : Com -/
#guard_msgs in
#check imp { havoc X }
```
:::

::::exercise (rating := 2) (name := "himp_eval")
이제 연산 의미론을 확장해야 합니다. 아래에 큰 걸음 의미론을 명세하는 `Com.EvalR` 관계의 틀을 마련해 두었습니다. `havoc` 명령의 행동을 형식화하려면 `Com.EvalR`의 정의에 어떤 규칙(들)을 추가해야 할까요?

```lean
inductive Com.EvalR : Com → State → State → Prop where
  | skip {st : State} : EvalR (imp {skip}) st st
  | asgn {st : State} {a : Aexp} {n : Nat} {x : Ident}
      (h : a.eval st = n) :
      EvalR (imp {x := a}) st (x →ₜ n ; st)
  | seq {c₁ c₂ : Com} {st st' st'' : State}
      (h₁ : EvalR c₁ st st') (h₂ : EvalR c₂ st' st'') :
      EvalR (imp {c₁; c₂}) st st''
  | ifTrue {st st' : State} {b : Bexp} {c₁ c₂ : Com}
      (hb : b.eval st = true) (hc : EvalR c₁ st st') :
      EvalR (imp {if (b) {c₁} else {c₂}}) st st'
  | ifFalse {st st' : State} {b : Bexp} {c₁ c₂ : Com}
      (hb : b.eval st = false) (hc : EvalR c₂ st st') :
      EvalR (imp {if (b) {c₁} else {c₂}}) st st'
  | whileFalse {b : Bexp} {st : State} {c : Com}
      (hb : b.eval st = false) :
      EvalR (imp {while (b) {c}}) st st
  | whileTrue {st st' st'' : State} {b : Bexp} {c : Com}
      (hb : b.eval st = true) (hc : EvalR c st st')
      (hloop : Com.EvalR (imp {while (b) {c}}) st' st'') :
      EvalR (imp {while (b) {c}}) st st''
-- SOLUTION
  | havoc {st : State} {x : Ident} (n : Nat) :
      EvalR (imp {havoc x}) st (x →ₜ n ; st)
-- END SOLUTION
```

:::autogradedHole Com.EvalR
:::

:::details "표기법 구현: 명령"
```lean
open scoped HasEval

instance : HasEval Com State State where
  Eval := Com.EvalR

@[simp]
theorem Com.evalR_eq {c : Com} {st st' : State} :
    EvalR c st st' ↔ st =[ c ]=> st' := by rfl
```
:::

점검 삼아, 여러분의 정의에 대해 다음 주장들을 증명할 수 있어야 합니다.

```lean
example : ∅ =[ havoc X ]=> (X →ₜ 0) := by
  solution!
    constructor
```

```lean
example : ∅ =[ skip; havoc Z ]=> (Z →ₜ 42) := by
  solution!
    apply Com.EvalR.seq; constructor; constructor
```

마지막으로, 앞에서 본 명령 동치의 정의를 다시 적습니다.

```lean
def Com.Equiv (c₁ c₂ : Com) : Prop :=
    ∀ {st st' : State},
      (st =[ c₁ ]=> st') ↔ (st =[ c₂ ]=> st')

instance : Equiv Com where
  equiv := Com.Equiv

@[simp]
theorem Com.equiv_notation {c₁ c₂ : Com} :
    c₁.Equiv c₂ ↔ c₁ ≃ c₂ := by rfl
@[simp]
theorem Com.equiv_def {c₁ c₂ : Com} : c₁ ≃ c₂ ↔
    ∀ {st st' : State},
      (st =[ c₁ ]=> st') ↔ (st =[ c₂ ]=> st') := by rfl
```

이 정의를 적용해 몇몇 비결정적 프로그램이 동치임 또는 동치가 아님을 증명해 봅시다.
::::
:::::

:::::full
::::exercise (rating := 3) (name := "havoc_swap")
다음 두 프로그램은 동치일까요?

```lean
def pXY := imp { havoc X; havoc Y }

def pYX := imp { havoc Y; havoc X }
```

동치라고 생각한다면 그것을 증명하세요. 동치가 아니라고 생각한다면 그것을 증명하세요.

:::solution
Note that this is proving something general, considering arbitrary
`x` and `y`, not just the (distinct) string constants `X` and `Y`; this is
why the case distinction is needed.

```lean
theorem pXY_approx_pYX {x y : Ident} {st st' : State}
  (h : st =[ havoc x; havoc y ]=> st') :
  st =[ havoc y; havoc x ]=> st' := by

  by_cases hid : x = y
  · subst_vars; assumption
  · inversion h with
    | seq h₁ h₂ =>
      subst_vars
      inversion h₁; inversion h₂
      constructor; constructor; assumption
      rw [TotalMap.update_permute]; constructor; lia
```
:::

```lean
theorem pXY_cequiv_pYX :
  (pXY ≃ pYX) ∨ ¬ (pXY ≃ pYX) := by
/- 힌트: 어느 시점에서 `TotalMap.update_permute`를 쓰고 싶을 수 있는데,
     그러면 아마 `X ≠ Y`가 가설로 남을 것입니다.
     이것은 `contradiction`으로 해결할 수 있습니다. -/
  solution!
    left; intro st st'
    constructor <;> apply pXY_approx_pYX
```

:::gradeTheorem 3 pXY_cequiv_pYX
:::
::::
:::::

:::::full
::::exercise (rating := 4) (name := "havoc_copy") (optional := true)
다음 두 프로그램은 동치일까요?

```lean
def ptwice :=
  (imp { havoc X; havoc Y })

def pcopy :=
  (imp { havoc X; Y := X })
```

동치라고 생각한다면 그것을 증명하세요. 동치가 아니라고 생각한다면 그것을 증명하세요. (힌트: {tactic}`have` 택틱이 유용할 수 있습니다.)

```lean
theorem ptwice_equiv_pcopy :
  (ptwice ≃ pcopy) ∨ ¬(ptwice ≃ pcopy) := by

  solution!
    right; intro contra
    have h : ∅ =[ ptwice ]=> (Y →ₜ 1 ; X →ₜ 0) := by
      apply @Com.EvalR.seq (st' := X →ₜ 0) <;> constructor
    rw [contra] at h
    inversion h with
    | seq h₁ h₂ =>
      inversion h₁; inversion h₂ with
      | asgn n x h =>
          subst_vars
          simp only [cond_eq_ite, beq_iff_eq, Aexp.eval_id,
            TotalMap.update_eq] at h
          have hy := congrFun h Y
          have hx := congrFun h X
          simp only [↓reduceIte] at hy
          simp only [TotalMap.update_eq, ite_self] at hx
          rw [←hy] at hx
          contradiction
```

::::
:::::

:::::full
여기서 사용하는 프로그램 동치의 정의는 영원히 루프를 돌 수도 있는 프로그램에 대해 미묘한 결과를 낳습니다. `Equiv`가 말하는 것은 동치인 두 프로그램의 가능한 _종료_ 결과들의 집합이 같다는 것입니다. 그런데 Himp처럼 비결정성이 있는 언어에서는 어떤 프로그램은 항상 종료하고, 어떤 프로그램은 항상 발산하며, 어떤 프로그램은 비결정적으로 어떤 실행에서는 종료하고 다른 실행에서는 발산할 수 있습니다. 다음 연습문제들 가운데 마지막 것인 `p₅_p₆_equiv`가 이 현상을 보여 줍니다.
:::::

:::::full
::::exercise (rating := 4) (name := "p₁_p₂_term") (level := Advanced)
다음 명령들을 생각해 봅시다.

```lean
def p₁ : Com :=
  imp {
    while (¬ (X = 0)) {
       havoc Y;
       X := X + 1
    }
  }

def p₂ : Com :=
  imp {
    while (¬ (X = 0)) {
       skip
    }
  }

```

직관적으로 `p₁`과 `p₂`는 종료 행동이 같습니다. 둘 다 영원히 루프를 돌거나, 시작한 상태와 같은 상태에서 종료합니다. `p₁`과 `p₂`의 종료 행동은 각각 다음 보조정리들로 포착할 수 있습니다.

```lean
theorem p₁_may_diverge (st st' : State) (h : st[X] ≠ 0) :
  ¬ (st =[ p₁ ]=> st') := by
  solution!
    intro contra
    generalize h : p₁ = p₁' at contra
    induction contra with inversion h
    | whileFalse h' => simp_all [Bexp.eval]
    | whileTrue hb hc hloop ihc ihloop =>
        apply ihloop <;> try rfl
        inversion hc with
        | seq h₁ h₂ =>
          inversion h₁; inversion h₂
          rw [TotalMap.update_eq]; simp_all; lia
```

:::gradeTheorem 3 p₁_may_diverge
:::

```lean
theorem p₂_may_diverge (st st' : State) (h : st[X] ≠ 0) :
  ¬ (st =[ p₂ ]=> st') := by
  solution!
    intro contra
    generalize h : p₂ = p₂' at contra
    induction contra with inversion h
    | whileFalse h' => simp_all [Bexp.eval]
    | whileTrue hb hc hloop ihc ihloop =>
        inversion hc; apply ihloop <;> trivial
```

:::gradeTheorem 3 p₂_may_diverge
:::
::::
:::::

:::::full
::::exercise (rating := 4) (name := "p₁_p₂_equiv") (level := Advanced)
이 두 보조정리를 사용해 `p₁`과 `p₂`가 실제로 동치임을 증명하세요.

```lean
theorem p₁_p₂_equiv : p₁ ≃ p₂ := by
  solution!
    intro st st'; constructor <;> intro h
    · cases h with
      | whileFalse h' => constructor; assumption
      | whileTrue hb hc hloop =>
          apply p₁_may_diverge at hloop; contradiction
          simp only [Bexp.eval, Aexp.eval, Bool.not_eq_eq_eq_not,
            Bool.not_true, beq_eq_false_iff_ne, ne_eq] at hb
          inversion hc with
          | seq h₁ h₂ =>
            inversion h₁; inversion h₂
            rw [TotalMap.update_eq]; simp_all; lia
    · cases h with
          | whileFalse h' => constructor; assumption
          | whileTrue hb hc hloop =>
            apply p₂_may_diverge at hloop; contradiction
            simp only [Bexp.eval, Aexp.eval, Bool.not_eq_eq_eq_not,
              Bool.not_true, beq_eq_false_iff_ne, ne_eq] at hb
            inversion hc; assumption
```

:::gradeTheorem 6 p₁_p₂_equiv
:::

::::
:::::

:::::full
::::exercise (rating := 4) (name := "p₃_p₄_inequiv") (level := Advanced)
다음 프로그램들이 동치가 _아님_을 증명하세요. (힌트: `p₃`이 종료할 때 `Z`의 값은 무엇이어야 할까요? `p₄`는 어떨까요?)

```lean
def p₃ : Com :=
  imp {
    Z := 1;
    while (X ≠ 0) {
      havoc X;
      havoc Z
    }
  }

def p₄ : Com :=
  imp {
    X := 0;
    Z := 1
  }
```

:::solution
First, note that the programs `p₃` and `p₄` are not equivalent:
when `p₃` terminates, even though `X` definitely has value `0`,
`Z` might have any natural number as the value.
:::

```lean
theorem p₃_p₄_inequiv : ¬ (p₃ ≃ p₄) := by
  solution!
    intro contra
    let st := X →ₜ 1
    have h : st =[ p₃ ]=> (Z →ₜ 0 ; X →ₜ 0 ; Z →ₜ 1 ; st) := by
      constructor
      · constructor; rfl
      · simp only [Aexp.eval_num, Com.evalR_eq]
        apply Com.EvalR.whileTrue
        · simp only [Bexp.eval_neq, Aexp.eval_id, Aexp.eval_num,
            bne_iff_ne, ne_eq]
          rw [TotalMap.update_neq, TotalMap.update_eq] <;> trivial
        · constructor
          apply Com.EvalR.havoc (n := 0)
          apply Com.EvalR.havoc (n := 0)
        · apply Com.EvalR.whileFalse
          · simp only [Bexp.eval_neq, Aexp.eval_id, Aexp.eval_num,
              bne_eq_false_iff_eq]
            rw [TotalMap.update_permute, TotalMap.update_eq]; trivial

    simp only [Com.equiv_def] at contra
    apply contra.mp at h
    inversion h with
    | seq h₁ h₂ =>
        inversion h₁
        simp_all only [Aexp.eval_num, Com.evalR_eq]; subst_vars
        rw [TotalMap.update_shadow, TotalMap.update_permute,
            TotalMap.update_shadow, TotalMap.update_permute] at h₂ <;>
          try trivial
        inversion h₂ with
        | asgn _ h _ h' =>
          have hz := congrFun h' Z
          simp only [Aexp.eval] at h; subst_vars
          simp at hz
```

:::gradeTheorem 6 p₃_p₄_inequiv
:::

::::
:::::

:::::full
::::exercise (rating := 5) (name := "p₅_p₆_equiv") (level := Advanced) (optional := true)
다음 명령들이 동치임을 증명하세요. (힌트: 앞에서 말했듯이 Himp에 대한 `Equiv`의 정의는 가능한 종료 구성들의 집합만 고려합니다. 즉, 두 프로그램은 같은 시작 상태 `st`가 주어졌을 때 가능한 종료 상태들의 집합이 두 프로그램에서 같을 때 그리고 그때에만 동치입니다. `p₅`가 종료한다면 최종 상태는 무엇이어야 할까요? 거꾸로, `p₅`를 항상 종료하게 만들 수 있을까요?)

```lean
def p₅ : Com :=
  imp {
    while (X ≠ 1) {
      havoc X
    }
  }

def p₆ : Com := imp { X := 1 }
```

:::solution
Programs `p₅` and `p₆` are equivalent although `p₅` may diverge,
while `p₆` always terminates. The definition we took for `Equiv`
cannot distinguish between these two scenarios. It accepts the two
programs as equivalent on the basis that if `p₅` terminates, it
produces the same final state as `p₆`, and there exists an
execution in which `p₅` terminates and does exactly as `p₆`.

There are two directions to the proof:

`→`: Observe that whenever `p₅` terminates, it does so with `X`
set to `1`, and no other variable changed. But this is exactly the
behavior of `p₆`. Thus given a pair of states `st` and `st'` and
that `st =[ p₅ ]=> st'`, the answer to the question
"Does `st =[ p₆ ]=> st'`?" is "Yes".

`←` (and more controversially): Given that `st =[ p₆ ]=> st'` for
some `st` and `st'`, can we show that `st =[ p₅ ]=> st'`? Observe
that we can use the hypothesis to conclude that
`st' = (X →ₜ 1 ; st)`.
Is there some execution of `p₅` starting from `st` which also
ends up in `st'`? Yes!

Hence their equivalence.

```lean
theorem p₅_summary (st st' : State) (h : st =[ p₅ ]=> st') :
    st' = (X →ₜ 1 ; st) := by

  generalize hp : p₅ = p₅' at h
  induction h with inversion hp
  | whileFalse h' =>
    simp only [Bexp.eval_neq, Aexp.eval_id, Aexp.eval_num,
      bne_eq_false_iff_eq] at h'
    rw [←h', TotalMap.update_same]
  | whileTrue hb hc hloop ihc ihloop =>
      specialize ihloop (by rfl); subst_vars
      inversion hc
      apply TotalMap.update_shadow
```
:::

```lean
theorem p₅_p₆_equiv : p₅ ≃ p₆ := by
  solution!
    intro st st'; constructor <;> intro h
    · apply p₅_summary at h; subst_vars
      constructor; rfl
    · inversion h with
      | asgn n h =>
        simp only [Aexp.eval_num] at h; rw [←h]
        by_cases hx : st[X] = 1
        · rw [←hx, TotalMap.update_same]
          apply Com.EvalR.whileFalse; simp_all
        · apply Com.EvalR.whileTrue (st' := X →ₜ 1 ; st)
          · simp_all
          · constructor
          · apply Com.EvalR.whileFalse; simp_all
```
::::

```lean
end Himp
```
:::::

# 추가 연습문제

:::suppressPreviousHeaderWhenTerse
:::

:::::full
::::exercise (rating := 3) (name := "swap_noninterfering_assignments") (optional := true)
(힌트: 어떻게 접근하느냐에 따라 이 문제에서는 `ext`를 명시적으로 사용해야 할 수도 있고 아닐 수도 있습니다.)

```lean
theorem swap_noninterfering_assignments (l₁ l₂ : Ident) (a₁ a₂ : Aexp)
  (hl : l₁ ≠ l₂)
  (h₁ : VarNotUsedInAexp l₁ a₂)
  (h₂ : VarNotUsedInAexp l₂ a₁) :
  imp { l₁ := a₁; l₂ := a₂ } ≃ imp { l₂ := a₂; l₁ := a₁ } := by
    solution!

      have hs {l₁ l₂ : Ident} {a₁ a₂ : Aexp} (hneq : l₁ ≠ l₂)
          (hne₁ : VarNotUsedInAexp l₁ a₂)
          (hne₂ : VarNotUsedInAexp l₂ a₁) {st st' : State}
          (h : st =[ l₁ := a₁; l₂ := a₂ ]=> st') :
          st =[ l₂ := a₂; l₁ := a₁ ]=> st' := by
        inversion h with
        | seq h₁ h₂ =>
          inversion h₂; inversion h₁; subst_vars
          constructor; constructor; rfl
          simp only [Com.evalR_eq]
          rw [TotalMap.update_permute]
          have heq :
              a₂.eval (l₁ →ₜ Aexp.eval st a₁ ; st) = a₂.eval st := by
            apply Aexp.eval_weakening; assumption
          rw [heq]; constructor; apply Aexp.eval_weakening
          assumption; lia

      intro st st'; constructor <;> intro h
      · apply hs hl h₁ h₂ h
      · apply hs (by lia) h₂ h₁ h
```
::::
:::::

:::::full
::::exercise (rating := 4) (name := "for_while_equiv") (optional := true)
이 연습문제는 {ref "Imp"}[Imp] 장의 선택 연습문제 `add_for_loop`를 확장한 것입니다. 그 연습문제에서는 명령 언어에 C 스타일의 `for` 루프를 추가하라고 했습니다. 다음 명령이

```
for (c₁; b; c₂) {
  c₃
}
```

다음 명령과 동치임을 증명하세요.

```
c₁;
while (b) {
  c₃;
  c₂
}
```
::::
:::::

:::::full
::::exercise (rating := 4) (name := "cApprox") (level := Advanced) (optional := true)
이 연습문제에서는 프로그램 동치의 비대칭적 변형인 _프로그램 근사_(program approximation)를 정의합니다. 프로그램 `c₁`이 종료하는 모든 초기 상태에 대해 `c₂`도 종료하고 같은 최종 상태를 내놓을 때, 프로그램 `c₁`이 프로그램 `c₂`를 _근사한다_고 합니다. 형식적으로 프로그램 근사는 다음과 같이 정의됩니다.

```lean
def Approx (c₁ c₂ : Com) : Prop := forall (st st' : State),
  (st =[ c₁ ]=> st') → (st =[ c₂ ]=> st')
```

예를 들어 다음 프로그램 `c₁`은

```
while (X ≠ 1) {
  X := X - 1
}
```

`c₂`, 즉 `X := 1`을 근사하지만, `c₂`는 `c₁`을 근사하지 않습니다. `X = 0`일 때 `c₁`은 종료하지 않지만 `c₂`는 종료하기 때문입니다. 두 프로그램이 양방향으로 서로를 근사하면 둘은 동치입니다.

어느 쪽도 다른 쪽을 근사하지 않는 두 프로그램 `c₃`과 `c₄`를 찾으세요.

```lean
def c₃ : Com := solution!(imp { X := 1 })
def c₄ : Com := solution!(imp { X := 2 })
```

```lean
theorem c₃_c₄_different : ¬ (Approx c₃ c₄) ∧ ¬ (Approx c₄ c₃) := by
  solution!
    constructor <;> intro contra
    · have h : ∅ =[ c₃ ]=> (X →ₜ 1) := by
        constructor; simp
      apply contra at h
      inversion h with
      | asgn n h _ h' =>
        have hx := congrFun h' X
        rw [←h] at hx
        simp at hx
    · have h : ∅ =[ c₄ ]=> (X →ₜ 2) := by
        constructor; simp
      apply contra at h
      inversion h with
      | asgn n h _ h' =>
        have hx := congrFun h' X
        rw [←h] at hx
        simp at hx
```

다른 모든 프로그램을 근사하는 프로그램 `cMin`을 찾으세요.

```lean
def cMin : Com := solution!(imp { while (true) { skip } })

theorem cMin_minimal (c : Com) : Approx cMin c := by
  solution!
    intro st st' h
    apply loop_never_stops at h
    contradiction
```

마지막으로, 프로그램 근사에 의해 (왼쪽에서 오른쪽으로 갈 때) 보존되는 자명하지 않은 성질을 찾으세요.

```lean
def zprop (c : Com) : Prop :=
  solution!(forall st, exists st', (st =[ c ]=> st'))
```

:::solution
Intuitively, `zprop` holds of programs that terminate on all
inputs.
:::

```lean
theorem zprop_preserving (c c' : Com) (hc : zprop c)
    (ha : Approx c c') : zprop c' := by
  solution!
    rw [zprop] at *
    intro st
    specialize hc st
    obtain ⟨st', h⟩ := hc
    apply ha at h; exists st'
```
::::
:::::

import SFLMeta

import LF.Basics
import LF.Induction
import LF.Poly
import LF.Tactics
import LF.CustomTactics

open Verso.Genre Manual
open SFLMeta

#doc (Manual) "Logic: Lean에서의 논리" =>
%%%
tag := "Logic"
htmlSplit := .never
file := some "Logic"
%%%

:::instructors
Warning: This is a LOT of material to get through in
two 80-minute lectures, and the last couple of sections are quite
meaty.  Pacing is key!
:::

:::dev BeforeNextRelease
Unlike earlier chapters, there are probably too many
WORKINCLASSes in this chapter.  BCP 20: But conversely some more
quizzes would be great!
:::

```importBlock
import LF.Basics
import LF.Induction
import LF.Poly
import LF.Tactics
import LF.CustomTactics
```

:::dev "Mike Hicks (mwhicks1)"
It would be convenient to declare the variables below so that inline prose
throughout this chapter can use `a`, `b`, `c`, `n`, `m`, `α`, `e1`, `e2`, `x`,
and `y` without repeating their type annotations, but the same problem
described elsewhere in this chapter applies: an unused `variable` is silently
added to the local context in basically every proof from here on, even when the
theorem never mentions it. Until we have a
way to declare variables visible only for inline prose (rather than for every
`lean` block), we leave this commented out:

```
-- variable (a b c : Prop) (n m : Nat) (α : Type) (e1 e2 x y : α)
```

Yipeng Liu (berberman) said: Maybe we should implement a separate scope for
declaring variables only visible to `lean` role instead of `lean` block.
:::

::::hide
```
-- QUIZ
/- We've seen that there are goals that `cases` can't solve but
    `induction` can. What about the other way around? Are there steps
    in a proof that can be solved by pure case analysis `cases`
    but not using `induction`?

    (A) No

    (B) Yes
-/
-- /QUIZ
```
::::

# {lean}`Prop` 타입

::::full
지금까지 우리는 사실에 관한 주장(즉, _명제_)과 그 주장이 참이라는 증거를 제시하는 방법(_증명_)의 예를 많이 보았습니다. 특히 등식 명제(`e1 = e2`), 함의(`a → b`), 양화된 명제(`∀ x, a`)를 폭넓게 다루어 왔습니다. 이 장에서는 Lean으로 그 밖의 익숙한 형태의 논리적 추론을 어떻게 수행할 수 있는지 살펴봅니다.

자세히 들어가기 전에, Lean에서 수학적 진술이 어떤 지위를 갖는지 잠깐 이야기해 둘 필요가 있습니다. Lean은 _타입이 있는_ 언어입니다. 즉, 의미 있는 식이라면 모두 그에 딸린 타입을 가집니다. 논리적 주장도 예외가 아닙니다. Lean에서 증명하려는 모든 진술에는 타입이 있으며, 그 타입은 바로 _명제_의 타입인 {lean}`Prop`입니다. `#check` 명령으로 이를 확인할 수 있습니다.
::::

::::terse
So far, we have seen:
- _propositions_: mathematical statements, so far only of three kinds:
  - equality propositions (`e1 = e2`)
  - implications (`a → b`)
  - quantified propositions (`∀ x, a`)
- _proofs_: ways of presenting evidence for the truth of a
   proposition

In this chapter we will introduce several more flavors of both
propositions and proofs.

Like everything in Lean, well-formed propositions have a _type_:
::::

```lean
#check (∀ n m : Nat, n + m = m + n : Prop)
```

Lean에서는 문법적으로 올바른 명제라면 참이든 아니든 _모두_ {lean}`Prop` 타입을 가진다는 점에 유의하세요.

그저 _명제이기만_ 한 것과 _증명할 수 있는_ 것은 전혀 다른 문제입니다!

```lean
#check (2 = 2 : Prop)
#check (3 = 2 : Prop)
#check (∀ n : Nat, n = 2 : Prop)
```

::::full
사실 명제는 타입을 가질 뿐 아니라, Lean 세계의 다른 모든 것과 똑같은 방식으로 다룰 수 있는 _일급_ 개체이기도 합니다.
::::

지금까지는 명제가 나타날 수 있는 곳을 한 군데만 보았습니다. 바로 `theorem` 선언입니다.

```lean
theorem plus_2_2_is_4 : 2 + 2 = 4 := by rfl
```

::::full
하지만 명제는 다른 방식으로도 쓸 수 있습니다. 예를 들어 다른 종류의 식에 이름을 붙이듯이, `def`를 사용해 명제에 이름을 붙일 수 있습니다.
::::

::::terse
Propositions are first-class entities.
For example, we can name them:
::::

```lean (name := PlusClaim)
def PlusClaim : Prop := 2 + 2 = 4

#check PlusClaim
```

```leanOutput PlusClaim
PlusClaim : Prop
```

::::full
이렇게 붙인 이름은 나중에 명제가 필요한 곳이라면 어디에서든 쓸 수 있습니다. 예를 들어 `theorem` 선언의 주장으로 쓸 수 있습니다.
::::

```lean
theorem plusClaim_is_true : PlusClaim := by rfl
```

_매개변수화된_ 명제를 작성할 수도 있습니다. 즉, 어떤 타입의 인자를 받아 명제를 반환하는 함수입니다.

::::full
예를 들어 다음 함수는 수를 하나 받아, 그 수가 3과 같다고 단언하는 명제를 반환합니다.
::::

```lean (name := IsThree)
def Nat.IsThree (n : Nat) : Prop := n = 3

#check (Nat.IsThree)
```

```leanOutput IsThree
Nat.IsThree : Nat → Prop
```

Lean에서는 명제를 반환하는 함수가 그 인자의 _성질_을 정의한다고 말합니다.

예를 들어 다음은 익숙한 개념인 _단사 함수_를 정의하는 (다형적) 성질입니다.

```lean
def Injective {α β : Type} (f : α → β) : Prop :=
  ∀ x y : α, f x = f y → x = y

theorem succ_inj' : Injective Nat.succ := by
  intro x y h
  injection h
```

:::dev "Mike Hicks (mwhicks1)"
Is it confusing that you can do `intro` _through_ the `Injective`
definition? Is it worth a word about that? Have students seen this
happen to this point?
:::

## 등식 명제

익숙한 등호 연산자 `=`는 {lean}`Prop`을 반환하는 (이항) 함수입니다. 식 `n = m`은 `Eq n m`의 표기법입니다. {name}`Eq`는 어떤 타입의 원소에도 쓸 수 있으므로 다형적이기도 합니다.

:::instructors
Actually it quantifies over {name}`Sort`, where {lean}`Prop = Sort 0`
and {lean}`Type u = Sort (u + 1)`. Not something that needs teaching
right at this moment, but they'll see {name}`Sort` when hovering.
:::

```lean (name := eq)
#check Eq
```

```leanOutput eq
Eq.{u_1} {α : Sort u_1} : α → α → Prop
```

::::full
알고 보면 동등성은 생성자가 {name}`Eq.refl` 하나뿐인, 귀납적으로 정의된 명제입니다. 이 생성자는 무엇이든 자기 자신과 같다는 증명을 나타냅니다. {ref "Tactics"}[Tactics] 장에서 배운 내용을 떠올려 봅시다. 귀납 타입의 생성자는 _단사_이고 _서로 구별되며_, {tactic}`injection`과 {tactic}`contradiction`을 쓰면 {lean}`Nat`, {lean}`List` 등에 관한 가설에서 이 사실들을 활용할 수 있었습니다. 단사성과 서로 구별됨을 이용하는 이 추론은 `a = b` 꼴의 가설에도 똑같이 적용됩니다. 사실 {tactic}`cases`는 {tactic}`injection`이나 {tactic}`contradiction`을 따로 부르지 않고도 등식 가설에 대해 바로 이 추론을 수행할 수 있습니다. 몇 가지 예를 보겠습니다.
::::

::::terse
The injectivity/disjointness principles from the `Tactics` chapter
apply to equality hypotheses too, and {tactic}`cases` can exploit them
directly:
::::

```lean
-- 치환
example (x : Nat) (h : x = 0) : Nat.succ x = 1 := by
  cases h
  rfl
```

```lean
-- 단사성
example {m n : Nat} (h : Nat.succ m = Nat.succ n) : m = n := by
  cases h
  rfl
```

::::full
(이것은 앞에서 {lean}`succ_inj'`의 {tactic}`injection` 택틱이 사용한 것과 같은 단사성 사실입니다. 여기서는 {tactic}`cases`가 같은 결론을 한 단계 만에 얻어 줍니다.)
::::

```lean
-- 서로 구별됨
example (h : (0 : Nat) = 1) : False := by
  cases h
```

```lean
-- 비순환성
example (n : Nat) (h : n = Nat.succ n) : False := by
  cases h
```

::::full
생성자가 서로 구별된다는 이 원리는 잠시 뒤 아래의 `Falsehood and Negation` 절에서 {tactic}`contradiction`을 통해 {lean}`0 ≠ 1`을 증명할 때 다시 쓰입니다.
::::

::::terse
There are more examples of this kind of reasoning yet to come.
::::

Lean은 편의를 위해 불리언을 {lean}`true`와 같다는 등식으로 만들어 명제로 변환해 줍니다. 불리언을 {lean}`Prop` 타입으로 검사해도 통과하는 것은 이 때문입니다. 다만 명확성을 위해, 이 책에서는 대체로 이런 암묵적 변환에 기대지 않겠습니다.

```lean (name := false)
#check (false : Prop)
```

```leanOutput false
false = true : Prop
```

```lean (name := true)
#check (true : Prop)
```

```leanOutput true
true = true : Prop
```

## 퀴즈

::::quiz
다음 식의 타입은 무엇일까요?

```display
Nat.pred 1 = 0
```

1. {lean}`Prop`
2. {lean}`Nat → Prop`
3. {lean}`∀ n : Nat, Prop`
4. {lean}`Nat → Nat`
5. 타입을 매길 수 없음

:::quizSolution
```lean (name := pred)
#check Nat.pred 1 = 0
```
```leanOutput pred
Nat.pred 1 = 0 : Prop
```
:::
::::

::::quiz
다음 식의 타입은 무엇일까요?

```display
∀ n : Nat, (n + 1).pred = n
```

1. {lean}`Prop`
2. {lean}`Nat → Prop`
3. {lean}`∀ n : Nat, Prop`
4. {lean}`Nat → Nat`
5. 타입을 매길 수 없음

:::quizSolution
```lean (name := succ_pred)
#check (∀ n : Nat, (n + 1).pred = n : Prop)
```
```leanOutput succ_pred
∀ (n : Nat), (n + 1).pred = n : Prop
```
:::
::::

::::quiz
다음 식의 타입은 무엇일까요?

```display
∀ n : Nat, n.pred + 1
```

1. {lean}`Prop`
2. {lean}`Nat → Prop`
3. {lean}`∀ n : Nat, Prop`
4. {lean}`Nat → Nat`
5. 타입을 매길 수 없음

:::quizSolution
```lean
#check_failure ∀ n : Nat, n.pred + 1
```
:::
::::

::::quiz
다음 식의 타입은 무엇일까요?

```display
fun n : Nat => n.pred + 1
```

1. {lean}`Prop`
2. {lean}`Nat → Prop`
3. {lean}`∀ n : Nat, Prop`
4. {lean}`Nat → Nat`
5. 타입을 매길 수 없음

:::quizSolution
```lean (name := pred_fun)
#check (fun n : Nat => n.pred + 1 : Nat → Nat)
```

```leanOutput pred_fun
fun n => n.pred + 1 : Nat → Nat
```
:::
::::

::::quiz
다음 식의 타입은 무엇일까요?

```display
fun n : Nat => n.pred + 1 = n
```

1. {lean}`Prop`
2. {lean}`Nat → Prop`
3. {lean}`∀ n : Nat, Prop`
4. {lean}`Nat → Nat`
5. 타입을 매길 수 없음

:::quizSolution
```lean (name := pred_fun2)
#check (fun n : Nat => n.pred + 1 = n : Nat → Prop)
```

```leanOutput pred_fun2
fun n => n.pred + 1 = n : Nat → Prop
```
:::
::::

::::quiz
다음 중 명제가 _아닌_ 것은 무엇일까요?

1. {lean}`3 + 2 = 4`
2. {lean}`3 + 2 = 5`
3. {lean}`3 + 2 == 5`
4. {lean}`(3 + 2 == 4) = false`
5. {lean}`∀ n, (3 + 2 == n) = true → n = 5`
6. 모두 명제임

:::quizSolution
```lean (name := add_eq)
#check (3 + 2 == 5 : Bool)
```
```leanOutput add_eq
3 + 2 == 5 : Bool
```
:::
::::

# 논리 연결사

## 논리곱

명제 `a`와 `b`의 _논리곱_, 또는 _논리적 AND_는 `a ∧ b`로 쓰며, `a`와 `b`가 모두 참이라는 주장을 나타냅니다.

```lean
example : 3 + 4 = 7 ∧ 2 * 2 = 4 := by sorry -- 증명은 아래에
```

중위 표기법 `∧`는 사실 `And a b`에 대한 문법적 설탕일 뿐입니다. 즉, {lean}`And`는 두 명제를 인자로 받아 명제를 내놓는 Lean 연산자입니다.

```lean (name := and)
#check And
```

```leanOutput and
And (a b : Prop) : Prop
```

논리곱의 유일한 생성자는 {name}`And.intro`입니다. 이 생성자는 `a`와 `b`가 각각 성립하면 `a ∧ b`라고 결론 내립니다.

```lean (name := and_intro)
#check And.intro
```

```leanOutput and_intro
And.intro {a b : Prop} (left : a) (right : b) : a ∧ b
```

{lean}`And.intro`를 {tactic}`apply`해서 증명을 진행할 수 있습니다.

```lean
example : 3 + 4 = 7 ∧ 2 * 2 = 4 := by
  apply And.intro
  · rfl /- 3 + 4 = 7 -/
  · rfl /- 2 * 2 = 4 -/
```

생성자를 적용하는 대신, 생성자에 넘길 인자를 명시적으로 채워 넣어 {tactic}`exact` 증명으로 제시할 수도 있습니다. 특히 각 인자를 `by` 키워드(증명을 시작할 때 쓰는 바로 그 키워드입니다. 우연이 아니지요!)를 써서 _하위 증명_으로 작성할 수 있습니다. 예를 들어 아래 예에서 {name}`And.intro`의 각 하위 증명은 {tactic}`rfl`로 해결되므로, {name}`And.intro`에 `(by rfl)`을 인자로 넘겨서 이 증명들을 끝낼 수 있습니다.

```lean
example : 3 + 4 = 7 ∧ 2 * 2 = 4 := by
  exact And.intro (by rfl) (by rfl)
```

Lean은 목표의 타입만 보고도 어떤 생성자를 써야 할지 알아낼 수 있으므로, 생성자 이름을 우리가 직접 적을 필요는 없습니다. {tactic}`constructor` 택틱이 자동으로 해 주는 일이 바로 이것입니다. 이 택틱은 목표 타입의 값을 만들어 내는 생성자를 찾아 적용하고, 그 생성자의 인자마다 하위 목표를 하나씩 남깁니다. {lean}`And`의 생성자는 하나뿐이므로, 여기서 {tactic}`constructor`는 언제나 그 생성자를 고릅니다.

constructor 택틱은 생성자가 많은 타입이 얽힌 증명에서 _아주_ 유용합니다. 그런 예는 {ref "IndProp"}[IndProp] 장에서 보게 됩니다.

```lean
example : 3 + 4 = 7 ∧ 2 * 2 = 4 := by
  constructor
  · rfl
  · rfl
```

Lean의 익명 생성자 표기법 `⟨..., ...⟩`도 쓸 수 있습니다. 이 표기법은 증명의 생성자에도 똑같이 통합니다.

```lean
example : 3 + 4 = 7 ∧ 2 * 2 = 4 := by
  exact ⟨(by rfl), (by rfl)⟩
```

:::::exercise (rating := 2) (name := "add_is_zero") (checkVisibility := false)
```lean
theorem Nat.add_is_zero (n m : Nat) : n + m = 0 → n = 0 ∧ m = 0 := by
  solution!
    intro h
    cases m with
    | zero =>
      rw [Nat.add_zero] at h
      constructor
      · exact h
      · rfl
    | succ =>
      rw [add_succ]
      contradiction
```

:::gradeTheorem 2 Nat.add_is_zero
:::
:::::

방금 사용한 택틱들({tactic}`constructor`, {name}`And.intro` 적용, 익명 생성자 `⟨_, _⟩`)은 모두 `a`의 증명과 `b`의 증명으로부터 `a ∧ b`를 결론 내립니다. 이를 두고 이 택틱들이 논리곱을 _도입_한다고 말합니다. 이미 가진 가설들의 논리적 귀결로서 논리곱을 이끌어 낸다는 뜻입니다.

때로는 반대 방향으로 가야 할 때도 있습니다. 즉, 논리곱 가설이 주어졌을 때 그 안에 함께 묶여 있는 두 증명을 꺼내어 다른 무언가를 증명하는 데 활용하는 것입니다. Lean에서는 이를 {tactic}`obtain`으로 합니다. 이때 {tactic}`obtain`이 논리곱을 _제거_한다고 말합니다. 논리곱을 분해해 안에 든 증명들을 드러낸다는 뜻입니다.

값을 생성자로 만들거나 생성자를 따라 해체하는 일을 가리키는 관련 용어인 _생성_과 _분해_(또는 _구조 분해_)는 이미 본 적이 있습니다. 예를 들어 {ref "Lists"}[Lists] 장에서는 쌍을 구조 분해했습니다. {name}`And.intro` 같은 생성자로 증명을 만드는 것은 명제를 도입하는 한 가지 방법이고, {tactic}`obtain`처럼 증명을 생성자 단위로 분해하는 것은 가설을 제거하는 한 가지 방법입니다. 앞으로는 문맥에 맞는 쪽의 용어를 쓰겠습니다. 연결사의 증명 규칙을 이야기할 때는 "도입"/"제거"를, 그 밑에 깔린 생성자를 이야기할 때는 "생성"/"분해"를 씁니다.

```lean
example (n m : Nat) : n = 0 ∧ m = 0 → n + m = 0 := by
  workinclass!
    intro h
    obtain ⟨hn, hm⟩ := h
    rw [hn, hm]
```

`h`를 도입한 뒤에 분해하는 대신, 도입하는 그 자리에서 바로 패턴 매칭할 수도 있습니다.

```lean
example (n m : Nat) : n = 0 ∧ m = 0 → n + m = 0 := by
  intro ⟨hn, hm⟩
  rw [hn, hm]
```

::::full
정리를 두 개의 별도 전제로 진술할 수도 있었을 텐데, 왜 굳이 두 가설 `n = 0`과 `m = 0`을 하나의 논리곱으로 묶었는지 궁금할 수도 있습니다.

```lean
example (n m : Nat) : n = 0 → m = 0 → n + m = 0 := by
  intro hn hm
  rw [hn, hm]
```
::::

::::terse
For the present example, both ways work.
But in other situations, we may wind up with a conjunctive hypothesis
in the middle of a proof...
::::

::::full
이 정리에 한해서는 두 방식 모두 괜찮습니다. 하지만 논리곱 가설을 다루는 방법을 이해하는 것은 중요합니다. 특히 규모가 큰 개발에서는 증명의 중간 단계에서 논리곱이 자주 생겨나기 때문입니다. 간단한 예를 들어 보겠습니다.
::::

```lean
example (n m : Nat) (h : n + m = 0) : n * m = 0 := by
  workinclass!
    apply Nat.add_is_zero at h
    obtain ⟨hn, hm⟩ := h
    rw [hm]
    rfl
```

::::::full
또 흔한 상황으로, `a ∧ b`는 알고 있지만 어떤 문맥에서는 `a`만, 또는 `b`만 필요한 경우가 있습니다. 이럴 때는 밑줄 패턴 `_`를 써서 필요 없는 쪽 논리곱 항은 그냥 버리라고 표시할 수 있습니다.

```lean
example (a b : Prop) (h : a ∧ b) : a := by
  obtain ⟨hP, _⟩ := h
  exact hP
```

논리곱에는 `.left`와 `.right`라는 사영이 내장되어 있어서, 패턴 매칭 대신 이것들을 쓸 수도 있습니다.

```lean
example (a b : Prop) (h : a ∧ b) : a := by
  exact h.left
```

:::::exercise (rating := 1) (name := "proj2") (optional := true)
```lean
theorem right (a b : Prop) (h : a ∧ b) : b := by
  solution!
    exact h.right
```
:::::

마지막으로, 논리곱의 순서를 바꾸거나 여러 겹 논리곱의 묶음을 바꿔야 할 때가 있습니다. 다음 교환 법칙과 결합 법칙 정리의 증명에서 그 모습을 볼 수 있습니다.

```lean
theorem and_commute (a b : Prop) (h : a ∧ b) : b ∧ a := by
  constructor
  · exact h.right
  · exact h.left
```

익명 생성자를 쓰면 증명을 훨씬 짧게 쓸 수 있습니다.

```lean
theorem and_commute' (a b : Prop) (h : a ∧ b) : b ∧ a := by
  exact ⟨h.right, h.left⟩
```

다음 결합 법칙의 증명에서 사영을 차례로 이어 붙여 중첩된 논리곱의 구성 요소를 꺼내는 방식을 눈여겨보세요. 증명을 완성하세요.

:::::exercise (rating := 1) (name := "and_associate")
```lean
theorem and_associate (a b c : Prop) (h : a ∧ (b ∧ c)) : (a ∧ b) ∧ c := by
  constructor
  · solution!
      constructor
      · exact h.left
      · exact h.right.left
  · exact h.right.right
```
:::gradeTheorem 1 and_associate
:::
:::::

::::::

## 논리합

또 하나의 중요한 연결사는 두 명제의 _논리합_, 또는 _논리적 OR_입니다. `a ∨ b`는 `a`와 `b` 중 어느 하나라도 참이면 참입니다. 이 중위 표기법은 `Or a b`를 나타내며, 여기서 `Or : Prop → Prop → Prop`입니다.

논리합 가설을 제거하려면, 즉 증명에서 사용하려면 경우 분석을 합니다. {name}`Nat` 같은 다른 데이터 타입과 마찬가지로, 경우 분석은 {tactic}`cases`로 합니다. 두 경우는 `inl`과 `inr`인데, 각각 "left injection"(왼쪽 주입) 또는 "in the left case"(왼쪽 경우), 그리고 "right injection"(오른쪽 주입) 또는 "in the right case"(오른쪽 경우)를 뜻합니다.

```lean
theorem Nat.factor_is_zero (n m : Nat)
  (h : n = 0 ∨ m = 0) : n * m = 0 := by
    cases h with
    /- `n = 0` -/
    | inl hn => rw [hn, Nat.zero_mul]
    /- `m = 0` -/
    | inr hm => rw [hm, Nat.mul_zero]
```

::::full
이 예에서 볼 수 있듯이, 논리합 `a ∨ b`에 대해 경우 분석을 하면 두 가지 증명 의무를 따로따로 해결해야 합니다. 각각은 서로 다른 가정 아래에서 결론이 성립함을 보이는 것으로, 첫 번째 하위 목표에서는 `a`를, 두 번째 하위 목표에서는 `b`를 가정합니다.
::::

{tactic}`cases`로 경우 분석을 하는 대신 {tactic}`obtain`을 써서 두 가지 가능한 주입에 대해 패턴 매칭할 수도 있습니다. `∧`에 {tactic}`obtain`을 쓸 때와 거의 같습니다.

```lean
theorem and_is_false (b1 b2 : Bool) (h : (b1 = false) ∨ (b2 = false)) :
    (b1 && b2) = false := by
  obtain hb1 | hb2 := h
  · rw [hb1, Bool.false_and]
  · rw [hb2, Bool.and_false]
```

반대로 논리합을 도입하려면, 즉 논리합이 성립함을 보이려면 어느 한쪽이 성립함을 보이는 것으로 충분합니다. 이는 {tactic}`left`와 {tactic}`right` 택틱으로 할 수 있습니다. 이름에서 알 수 있듯이 앞의 것은 논리합의 왼쪽을, 뒤의 것은 오른쪽을 증명하도록 요구합니다. 다음은 아주 간단한 사용 예입니다...

```lean
theorem or_intro_l (a b : Prop) (h : a) : a ∨ b := by
  left; exact h
```

... 그리고 다음은 {tactic}`left`와 {tactic}`right`가 모두 필요한, 조금 더 흥미로운 예입니다.

```lean
theorem Nat.zero_or_succ (n : Nat) : n = 0 ∨ n = (n - 1).succ := by
  workinclass!
    cases n with
    | zero => left; rfl
    | succ n => right; rfl
```

:::::exercise (rating := 2) (name := "mul_is_zero") (checkVisibility := false)
```lean
theorem Nat.mul_is_zero (n m : Nat) (h : n * m = 0) : n = 0 ∨ m = 0 := by
  solution!
    cases m with
    | zero => right; rfl
    | succ m' =>
      cases n with
      | zero => left; rfl
      | succ n' =>
        rw [mul_succ, add_succ] at h
        contradiction
```
:::gradeTheorem 2 Nat.mul_is_zero
:::
:::::

:::::exercise (rating := 1) (name := "or_commute") (checkVisibility := false)
```lean
theorem or_commute (a b : Prop) (h : a ∨ b) : b ∨ a := by
  solution!
    obtain ha | hb := h
    · right; exact ha
    · left; exact hb
```
:::gradeTheorem 1 or_commute
:::
:::::

## 거짓과 부정

지금까지는 주로 덧셈은 교환 법칙을 만족한다, 리스트 이어 붙이기는 결합 법칙을 만족한다 같은 "긍정적인" 진술을 증명하는 데 관심을 두었습니다. 하지만 때로는 어떤 명제가 참이 _아님_을 보이는 부정적인 결과에도 관심이 있습니다. 이런 진술은 논리 부정 연산자 `¬`로 표현하며, 이는 {lean}`Not`의 전위 표기법입니다.

부정이 어떻게 동작하는지 이해하기 위해, {ref "Tactics"}[Tactics] 장에서 본 _폭발 원리_를 떠올려 봅시다. 폭발 원리는 모순을 가정하면 다른 어떤 명제든 유도할 수 있다는 원리입니다.

이 직관을 따르면 `¬ a`("`a`가 아니다")를 `∀ c, a → c`로 정의할 수 있을 것입니다. Lean은 이와 동치이지만 조금 다른 방식을 택해, `¬ a`를 `a → False`로 정의합니다. 여기서 {lean}`False`는 표준 라이브러리에 정의된, 증명할 수 없는 특정한 명제입니다.

```lean (name := not)
#check Not
#print Not

example (a : Prop) : Not a = (a → False) := by rfl
example (a : Prop) : (¬ a) = (a → False) := by rfl
```

```leanOutput not
Not (a : Prop) : Prop
```

```leanOutput not
@[implicit_reducible] def Not : Prop → Prop :=
fun a => a → False
```

{lean}`False` 가설을 제거하는 방식은 앞의 연결사들을 제거하는 방식과 다릅니다. {lean}`False`에는 아무 정보도 담겨 있지 않으므로 꺼낼 것이 없습니다. 대신 {lean}`False`는 모순인 명제이므로 폭발 원리가 적용됩니다. 문맥에 있는 {lean}`False`에 {tactic}`cases`를 쓰면 어떤 목표든 완료할 수 있습니다.

```lean
theorem ex_falso_quodlibet (a : Prop) (h : False) : a := by
  cases h
```

::::full
라틴어 _ex falso quodlibet_는 글자 그대로 "거짓으로부터는 무엇이든 원하는 것이 따라 나온다"는 뜻이며, 폭발 원리를 가리키는 또 다른 흔한 이름입니다.
::::

::::::full
:::::exercise (rating := 2) (name := "not_implies_other_not") (optional := true)
```lean
theorem not_implies_other_not (a : Prop) (h : ¬ a) :
    (∀ c : Prop, a → c) := by
  solution!
    intro c ha
    apply ex_falso_quodlibet
    apply h
    exact ha
```
:::::

::::::

같지 않음은 부정 진술 가운데 매우 흔한 형태여서, 이를 위한 특별한 표기법 `≠`가 있습니다. 이는 {lean}`Ne`의 중위 표기법입니다.

```lean (name := ne)
#print Ne
```

```leanOutput ne
@[reducible] def Ne.{u} : {α : Sort u} → α → α → Prop :=
fun {α} a b => ¬a = b
```

```lean
theorem zero_not_one : 0 ≠ 1 := by
  /- 명제 `0 ≠ 1`은 `¬ (0 = 1)`, 즉 `Not (0 = 1)`과 정확히 같으며,
      이를 펼치면 `(0 = 1) → False`가 됩니다. -/
  /- 같지 않음을 증명하려면 반대되는 등식을 가정하고... -/
  intro contra
  /- ...그로부터 모순을 이끌어 내면 됩니다. 여기서 등식
      `0 = 1`은 `zero = succ zero`에 해당하는데, 이는 생성자
      `zero`와 `succ`가 서로 구별된다는 사실과 모순되므로
      `contradiction`이 처리해 줍니다. -/
  contradiction
```

Lean에서 부정을 다루는 데 익숙해지려면 약간의 연습이 필요합니다. 부정이 들어간 주장이 왜 성립하는지 _여러분_은 완벽하게 이해하더라도, 처음에는 Lean이 그것을 이해하게 만드는 방법을 알아내기가 조금 까다로울 수 있습니다!

몸풀기 삼아 익숙한 사실 몇 가지의 증명을 살펴봅시다.

```lean
theorem not_False : ¬ False := by
  intro h; exact h

theorem contradiction_implies_anything (a b : Prop) (h : a ∧ ¬ a) : b := by
  workinclass!
    obtain ⟨ha, hna⟩ := h
    apply hna at ha
    cases ha

theorem double_neg (a : Prop) (ha : a) : ¬ ¬ a := by
  workinclass!
    intro h; apply h; exact ha
```

::::::full
:::::exercise (rating := 2) (name := "double_neg_informal") (level := Advanced) (optional := true) (manual := true)
{name}`double_neg`의 _비형식적_ 증명을 작성하세요. _정리_: 임의의 명제 `a`에 대해, `a`는 `¬ ¬ a`를 함의합니다.

:::solution
_Proof_: Suppose some proposition `a` holds. We must show `¬ ¬ a` —
i.e., `¬ a → False`, so suppose `¬ a` as well and try to derive {name}`False`.
Then we have both `a` and `¬ a` (i.e., `a → False`) from which
we can indeed derive `False`. So `¬ ¬ a` holds.
:::

:::grade
`GRADE_MANUAL 2: double_neg_informal`
:::
:::::

:::::exercise (rating := 1) (name := "contrapositive")
```lean
theorem contrapositive (a b : Prop) (h : a → b) : (¬ b → ¬ a) := by
  solution!
    intro hnb ha
    apply hnb
    apply h
    exact ha
```
:::gradeTheorem 1 contrapositive
:::
:::::

:::::exercise (rating := 1) (name := "not_PNP_informal") (level := Advanced) (manual := true)
명제 {lean}`∀ a : Prop, ¬ (a ∧ ¬ a)`의 비형식적 증명을 작성하세요.

:::solution
_Proof_: Suppose, for some `a`, that `a ∧ ¬ a` holds.
Recall that `¬ a` is defined as `a → False`.
Given `a` and `a → False`, we can prove {name}`False`,
so `(a ∧ ¬ a) → False`, i.e. `¬ (a ∧ ¬ a)`.
:::

:::grade
`GRADE_MANUAL 1: not_PNP_informal`
:::
:::::

:::::exercise (rating := 2) (name := "de_morgan_not_or")
 Augustus De Morgan의 이름을 딴 _드모르간 법칙_은 부정이 논리곱 및 논리합과 어떻게 상호 작용하는지를 설명합니다. 다음 법칙은 "논리합의 부정은 부정들의 논리곱이다"라고 말합니다. 이와 쌍대인 법칙 `de_morgan_not_and_not`도 있는데, 이 장의 끝에서 다시 다루겠습니다.

```lean
theorem de_morgan_not_or {a b : Prop} (h : ¬ (a ∨ b)) : ¬ a ∧ ¬ b := by
  solution!
    constructor
    · intro ha
      apply h
      left
      exact ha
    · intro hb
      apply h
      right
      exact hb
```
:::gradeTheorem 2 de_morgan_not_or
:::
:::::

:::::exercise (rating := 1) (name := "not_succ_inverse_pred") (optional := true)
자연수를 다루고 있으므로, {lean}`Nat.succ`, {lean}`Nat.pred` 두 함수가 서로의 역함수라는 주장이 거짓임을 증명할 수 있습니다. 이 증명을 하려면 거짓임을 보이려는 주장에 대한 구체적인 _반례_를 직접 찾아내야 합니다.

```lean
theorem not_succ_pred_n : ¬ (∀ n : Nat, n.pred + 1 = n) := by
  solution!
    intro h
    have h0 := h 0
    rw [Nat.pred_zero] at h0
    contradiction
```
:::::

::::::

::::terse
Since inequality involves a negation, getting comfortable
with it also often requires a little practice.

A useful trick: if you are trying to prove a nonsensical goal,
apply {lean}`ex_falso_quodlibet` to change the goal to {lean}`False`. This
makes it easier to use assumptions of the form `¬ a`, and in
particular of the form `x ≠ y`.
::::

::::full
같지 않음에는 부정이 포함되어 있으므로, 이를 능숙하게 다루는 데에도 약간의 연습이 필요합니다. 유용한 요령을 하나 소개합니다.

말이 안 되는 목표(예를 들어 목표 상태가 {lean}`false = true`인 경우)를 증명하려 하고 있다면, {lean}`ex_falso_quodlibet`을 적용해 목표를 {lean}`False`로 바꾸세요.

이렇게 하면 문맥에 있을 수 있는 `¬ a` 형태의 가정, 특히 `x ≠ y` 형태의 가정을 사용하기가 쉬워집니다.
::::

```lean
theorem not_true_is_false (b : Bool) (h : b ≠ true) : b = false := by
  cases b with
  | false => rfl
  | true =>
    rw [Ne, Not] at h
    apply ex_falso_quodlibet
    apply h
    rfl
```

::::full
{lean}`ex_falso_quodlibet`을 사용하는 추론은 아주 흔하기 때문에, Lean은 이를 적용하는 택틱 {tactic}`exfalso`를 제공합니다.

```lean
theorem not_true_is_false' (b : Bool) (h : b ≠ true) : b = false := by
  cases b with
  | false => rfl
  | true =>
    exfalso
    rw [Ne, Not] at h
    apply h
    rfl
```
::::

::::quiz
다음 명제를 증명하려면 {tactic}`intro`, {tactic}`apply`, {tactic}`exact` 외에 어떤 택틱이 필요할까요?

```display
∀ α : Type, ∀ x y : α, x = y ∧ x ≠ y → False
```

1. {tactic}`intro`, {tactic}`apply`, {tactic}`exact`만으로 충분함
2. {tactic}`cases`
3. {tactic}`left`, {tactic}`right` 중 하나 또는 둘 다
4. {tactic}`cases`, 그리고 {tactic}`left`, {tactic}`right` 중 하나 또는 둘 다
5. 위의 어느 것도 아님

:::quizSolution
```lean
example (α : Type) (x y : α) : x = y ∧ x ≠ y → False := by
  intro h; cases h with
  | _ h₁ h₂ => apply h₂; exact h₁
```
:::
::::

::::quiz
다음 명제를 증명하려면 {tactic}`intro`, {tactic}`apply`, {tactic}`exact` 외에 어떤 택틱이 필요할까요?

```display
∀ a b : Prop, a ∨ b → ¬ ¬ (a ∨ b)
```

1. {tactic}`intro`, {tactic}`apply`, {tactic}`exact`만으로 충분함
2. {tactic}`cases`
3. {tactic}`left`, {tactic}`right` 중 하나 또는 둘 다
4. {tactic}`cases`, 그리고 {tactic}`left`, {tactic}`right` 중 하나 또는 둘 다
5. 위의 어느 것도 아님

:::quizSolution
```lean
example (a b : Prop) (h : a ∨ b) : ¬ ¬ (a ∨ b) := by
  intro hn; apply hn; exact h
```
:::
::::

::::quiz
다음 명제를 증명하려면 {tactic}`intro`, {tactic}`apply`, {tactic}`exact` 외에 어떤 택틱이 필요할까요?

```display
∀ a b : Prop, a → (a ∨ ¬ ¬ b)
```

1. {tactic}`intro`, {tactic}`apply`, {tactic}`exact`만으로 충분함
2. {tactic}`cases`
3. {tactic}`left`, {tactic}`right` 중 하나 또는 둘 다
4. {tactic}`cases`, 그리고 {tactic}`left`, {tactic}`right` 중 하나 또는 둘 다
5. 위의 어느 것도 아님

:::quizSolution
```lean
example (a b : Prop) : a → (a ∨ ¬ ¬ b) := by
  intro h; left; exact h
```
:::
::::

::::quiz
다음 명제를 증명하려면 {tactic}`intro`, {tactic}`apply`, {tactic}`exact` 외에 어떤 택틱이 필요할까요?

```display
∀ a b : Prop, a ∨ b → (¬ ¬ a) ∨ (¬ ¬ b)
```

1. {tactic}`intro`, {tactic}`apply`, {tactic}`exact`만으로 충분함
2. {tactic}`cases`
3. {tactic}`left`, {tactic}`right` 중 하나 또는 둘 다
4. {tactic}`cases`, 그리고 {tactic}`left`, {tactic}`right` 중 하나 또는 둘 다
5. 위의 어느 것도 아님

:::quizSolution
```lean
example (a b : Prop) : a ∨ b → (¬ ¬ a) ∨ (¬ ¬ b) := by
  intro h; cases h with
  | inl ha => left; intro hna; apply hna; exact ha
  | inr hb => right; intro hnb; apply hnb; exact hb
```
:::
::::

::::quiz
다음 명제를 증명하려면 {tactic}`intro`, {tactic}`apply`, {tactic}`exact` 외에 어떤 택틱이 필요할까요?

```display
∀ a : Prop, 1 = 0 → (a ∨ ¬ a)
```

1. {tactic}`intro`, {tactic}`apply`, {tactic}`exact`만으로 충분함
2. {tactic}`contradiction`
3. {tactic}`left`, {tactic}`right` 중 하나 또는 둘 다
4. {tactic}`contradiction`, 그리고 {tactic}`left`, {tactic}`right` 중 하나 또는 둘 다
5. 위의 어느 것도 아님

:::quizSolution
```lean
example (a : Prop) : 1 = 0 → (a ∨ ¬ a) := by
  intro h; contradiction
```
:::
::::

## 참

Lean 표준 라이브러리는 {lean}`False` 말고도 자명하게 참인 명제 {lean}`True`를 정의합니다. 이를 증명하려면 생성자 {lean}`True.intro`를 명시적으로 쓰거나, 익명 생성자 `⟨⟩`를 쓰거나, {tactic}`constructor` 택틱을 사용합니다.

```lean
example : True := by exact True.intro
example : True := by exact ⟨⟩
example : True := by constructor
```

널리 쓰이는 {lean}`False`와 달리 {lean}`True`는 비교적 드물게 쓰입니다. 목표로 나타나면 증명하기가 자명하고(그래서 재미가 없고), 가설로 나타나면 아무런 유용한 정보도 주지 않기 때문입니다.

::::::full
하지만 조건문을 사용해 복잡한 {lean}`Prop`을 정의할 때나 고차 {lean}`Prop`의 매개변수로 쓸 때는 {lean}`True`가 꽤 유용할 수 있습니다. 이에 대해서는 나중에 다시 다루겠습니다.

지금은 {tactic}`contradiction`을 직접 쓰지 않고, {lean}`True`와 {lean}`False`를 사용해 {tactic}`contradiction` 택틱과 비슷한 효과를 내는 방법을 살펴봅시다.

패턴 매칭을 쓰면 생성자마다 다른 일을 하게 할 수 있습니다. 만약 서로 다른 두 생성자를 적용한 결과가 같다고 가정한다면, {tactic}`match`를 사용해 ({lean}`False`처럼) 증명할 수 없는 진술을 ({lean}`True`처럼) 증명할 수 있는 진술로 바꿀 수 있습니다.

```lean
def DiscrFun (n : Nat) : Prop :=
  match n with
  | 0 => True
  | _ + 1 => False

theorem discrFun_zero : DiscrFun 0 := by constructor

theorem discrFun_succ (n : Nat) : ¬ DiscrFun (n + 1) := by
  rw [DiscrFun]; intro h; assumption

theorem discr_example (n : Nat) : ¬ (0 = n + 1) := by
  intro h
  have hd : DiscrFun 0 := discrFun_zero
  apply discrFun_succ 0
  rw [h] at hd
  exact hd
```

이를 다른 생성자로 일반화하려면 {lean}`DiscrFun`의 적절한 변형을 마련하기만 하면 됩니다. 다른 결론으로 일반화하려면 {tactic}`exfalso`를 써서 결론을 {lean}`False`로 바꾸면 됩니다. {tactic}`contradiction` 택틱이 이 모든 일을 대신 처리해 줍니다.

:::::exercise (rating := 2) (name := "nil_is_not_cons") (level := Advanced) (optional := true) (manual := true)
위와 같은 기법을 사용해 `[] ≠ x :: xs`임을 보이세요. {tactic}`contradiction` 택틱은 사용하지 마세요.

```lean
-- SOLUTION
def List.IsNil {α : Type} (l : List α) : Prop :=
  match l with
  | [] => True
  | _ => False

theorem isNil_nil {α : Type} : List.IsNil ([] : List α) := by constructor

theorem isNil_cons {α} (x : α) (l : List α) : ¬ List.IsNil (x :: l) := by
  rw [List.IsNil, Not]
  . intro h; assumption
  . intro h; contradiction
-- END SOLUTION

theorem nil_is_not_cons {α : Type} (x : α) (xs : List α) :
    ¬ ([] = x :: xs) := by
  solution!
    intro h
    have hn : List.IsNil ([] : List α) := isNil_nil
    apply isNil_cons x xs
    rw [←h]
    exact hn
```

:::grade
`GRADE_MANUAL 2: nil_is_not_cons`
:::
:::::

:::dev "Niklas Halonen (xhalo32)"
In `List.IsNil` changing the `_ =>` arm to `_ :: _ =>` would introduce a hidden dependency to `List.All` (and `List.In`) which is not emitted to the grading variant because it's in a solution block.
This would lead to the solution of `List.All_In` (and `List.in_mem` in IndProp) to not pass comparator because the underlying terms are different.
TLDR: Don't change `List.IsNil` to use `_ :: _ =>`.
:::

::::::

## 논리적 동치

두 명제의 참·거짓이 같다고 단언하는 편리한 "필요충분조건" 연결사는 두 방향의 함의를 담은 구조체입니다. `a ↔ b`는 `Iff a b`의 표기법입니다.

::::full
Lean에서 {lean}`Iff`는 두 필드와 생성자 하나를 묶어 놓은 구조체입니다. {lean}`Iff` 가설이 주어지면 이를 제거해 그 구성 요소인 함의에 접근합니다. "정방향"은 {lean}`Iff.mp` 필드(함의에 의한 추론을 가리키는 라틴어 이름인 _modus ponens_의 줄임말)로, "역방향"은 {lean}`Iff.mpr` 필드(_modus ponens reverse_)로 꺼냅니다.

목표가 {lean}`Iff`이면 두 방향의 함의를 모두 증명해서 이를 도입합니다. {lean}`Iff.intro` 생성자로 목표를 방향마다 하나씩 두 하위 목표로 바꾸거나, 그냥 {tactic}`constructor` 택틱을 사용하면 됩니다.
::::

::::terse
You can use {lean}`Iff.mp` to access the forward direction of the iff and
{lean}`Iff.mpr` to access the backwards direction — these eliminate an
iff — and {lean}`Iff.intro` to convert a goal of the form `a ↔ b`
to two goals of the form `a → b` and `b → a`, which
introduces an iff.
::::

```lean (name := iff)
#print Iff
```

```leanOutput iff
structure Iff (a b : Prop) : Prop
number of parameters: 2
fields:
  Iff.mp : a → b
  Iff.mpr : b → a
constructor:
  Iff.intro {a b : Prop} (mp : a → b) (mpr : b → a) : a ↔ b
```

```lean
theorem iff_sym (a b : Prop) (h : a ↔ b) : b ↔ a := by
  workinclass!
    constructor
    · exact h.mpr
    · exact h.mp

theorem not_true_iff_false (b : Bool) : b ≠ true ↔ b = false := by
  constructor
  · apply not_true_is_false
  · intro h; rw [h]; intro h'; contradiction
```

:::::exercise (rating := 1) (name := "iff_properties") (optional := true) (checkVisibility := false)
`↔`가 대칭적임을 보인 위의 증명({lean}`iff_sym`)을 참고하여, 이 연결사가 반사적이고 추이적이기도 함을 증명하세요.

```lean
theorem iff_refl (a : Prop) : a ↔ a := by
  solution!
    constructor
    · intro h; exact h
    · intro h; exact h

theorem iff_trans (a b c : Prop) (h₁ : a ↔ b) (h₂ : b ↔ c) : a ↔ c := by
  solution!
    constructor
    · intro ha; apply h₂.mp; apply h₁.mp; exact ha
    · intro hb; apply h₁.mpr; apply h₂.mpr; exact hb
```
:::::

:::::full
::::exercise (rating := 3) (name := "iff_practice")
{lean}`Iff`에 관한 다음 정리들을 증명하세요.

```lean
theorem or_associate (a b c : Prop) : a ∨ (b ∨ c) ↔ (a ∨ b) ∨ c := by
  solution!
    constructor
    · intro h
      obtain ha | (hb | hc) := h
      · left; left; exact ha
      · left; right; exact hb
      · right; exact hc
    · intro h
      obtain (ha | hb) | hc := h
      · left; exact ha
      · right; left; exact hb
      · right; right; exact hc
```

```lean
theorem mul_eq_0 (n m : Nat) :
    n * m = 0 ↔ n = 0 ∨ m = 0 := by
  solution!
    constructor
    · apply Nat.mul_is_zero
    · apply Nat.factor_is_zero
```

```lean
theorem or_distributes_over_and (a b c : Prop) :
    a ∨ (b ∧ c) ↔ (a ∨ b) ∧ (a ∨ c) := by
  solution!
    constructor
    · intro h
      obtain ha | ⟨hb, hc⟩ := h
      · constructor
        · left; exact ha
        · left; exact ha
      · constructor
        · right; exact hb
        · right; exact hc
    · intro h
      obtain ⟨ha | hb, ha | hc⟩ := h
      · left; exact ha
      · left; exact ha
      · left; exact ha
      · right; exact ⟨hb, hc⟩
```

:::gradeTheorem 1 or_associate mul_eq_0 or_distributes_over_and
:::
::::
:::::

## 존재 양화

:::dev "Mike Hicks (mwhicks1)"
It would be convenient to declare the variables below so that later code
blocks can use `α`, `β`, `x`, `y`, `l`, `f`, `g`, and `p` without repeating
their type annotations, but doing so adds all of them to every proof
context and leanOutput.

```
-- variable (α β : Type) (x x' y : α) (l l' : List α) (f g : α → β) (p : α → Prop)
```
:::

::::full
또 하나의 기본적인 논리 연결사는 _존재 양화_입니다. 타입 `α`의 어떤 `x`가 있어서 어떤 성질 `a`가 `x`에 대해 성립한다고 말하려면 `∃ x : α, a`라고 씁니다. 이는 {lean}`Exists` 연결사의 표기법이며, `Exists (fun (x : α) => a)`로 정의됩니다. `∀ x : α`와 마찬가지로, Lean이 문맥으로부터 `x`의 타입을 추론할 수 있으면 타입 표기 `: α`는 생략할 수 있습니다.

`∃ x, a` 형태의 진술을 도입하려면, `x`를 어떤 구체적인 값으로 골랐을 때 `a`가 성립함을 보여야 합니다. 이 값을 존재 진술의 _증인_이라고 합니다. 이 작업은 두 단계로 이루어집니다. 먼저 택틱 `exists y`를 호출해 어떤 증인 `y`를 염두에 두고 있는지 Lean에 명시적으로 알려 줍니다. 그런 다음 `x`가 나타나는 곳을 모두 `y`로 바꾼 뒤 `a`가 성립함을 증명합니다. {tactic}`exists` 택틱은 {tactic}`rfl`이나 {tactic}`contradiction` 같은 간단한 택틱으로 증명을 끝내려고 시도하므로, `a`를 명시적으로 증명하지 않아도 될 때가 있습니다.
::::

```lean (name := exists)
#check Exists
```

```leanOutput exists
Exists.{u} {α : Sort u} (p : α → Prop) : Prop
```

```lean (name := ep)
def Nat.Even x := ∃ n : Nat, x = Nat.double n

#check (Nat.Even)
```

```leanOutput ep
Nat.Even : Nat → Prop
```

```lean
open Nat in
example : Even 4 := by exists 2
  -- `4 = double 2`는 `rfl`로 성립하지만,
  -- `exists`가 자동으로 증명해 줍니다
```

반대로 문맥에 있는 존재 가설 `∃ x, a`를 제거하려면, 이를 구조 분해해서 증인 `x`와, `a`가 `x`에 대해 성립한다는 가설을 얻습니다.

```lean
example (n : Nat) : (∃ m, n = m + 4) → (∃ o, n = o + 2) := by
  intro ⟨m, hm⟩
  exists (m + 2)
```

::::::full
:::::exercise (rating := 1) (name := "dist_not_exists")
모든 `x`에 대해 `a`가 성립하면, `a`가 성립하지 않는 `x`는 존재하지 않음을 증명하세요. (힌트: `cases`와 `obtain`은 존재 가정에도 쓸 수 있습니다!)

```lean
theorem dist_not_exists (α : Type) (p : α → Prop) (h : ∀ x, p x) :
    ¬ (∃ x, ¬ p x) := by
  solution!
    intro ⟨x, hx⟩
    apply hx; apply h
```

:::gradeTheorem 1 dist_not_exists
:::
:::::

:::::exercise (rating := 2) (name := "dist_exists_or")
존재 양화가 논리합에 대해 분배됨을 증명하세요.

```lean
theorem dist_exists_or (α : Type) (p q : α → Prop) :
    (∃ x, p x ∨ q x) ↔ (∃ x, p x) ∨ (∃ x, q x) := by
  solution!
    constructor
    · intro h
      obtain ⟨x, hp | hq⟩ := h
      · left; exists x
      · right; exists x
    · intro h
      obtain ⟨x, hx⟩ | ⟨x, hx⟩ := h
      · exists x; left; exact hx
      · exists x; right; exact hx
```

:::gradeTheorem 2 dist_exists_or
:::
:::::

:::::hide
:::dev "Yipeng Liu (berberman)"

TODO: Convert to prop version and move to IndProp chapter.

-- exercise (rating := 3) (name := "ble_plus_exists")
```lean
theorem ble_plus_exists (n m : Nat) : (Nat.ble n m = true) → ∃ x, m = x + n := by
  solution!
    induction n generalizing m with
    | zero => intro h; exists m
    | succ n' ih =>
      cases m with
      | zero => intro h; contradiction
      | succ m' =>
        intro h
        rw [succ_ble_succ] at h
        apply ih at h
        obtain ⟨x, hx⟩ := h
        exists x
        rw [hx]
        rfl

-- SOLUTION
theorem ble_plus (n m : Nat) : Nat.ble n (m + n) = true := by
  induction n with
  | zero => rfl
  | succ n' ih => rw [Nat.add_succ m, succ_ble_succ]; exact ih
-- END SOLUTION

theorem add_exists_ble (n m : Nat) (h : ∃ x, m = x + n) : Nat.ble n m = true := by
  solution!
    obtain ⟨x, hx⟩ := h
    rw [hx]
    apply ble_plus
```
```
/- A direct proof without a lemma. -/
theorem add_exists_ble' : ∀ n m, (∃ x, m = x + n) → Nat.ble n m = true := by
  intro n
  induction n with
  | zero => intro m h; rfl
  | succ n' ih =>
    intro m ⟨x, hx⟩
    rw [hx, Nat.add_succ x, succ_ble_succ]
    apply ih; exists x
```
:::
:::::

::::::

# 되짚어 보기 — Lean의 논리 연결사

이 장에서 소개한 연결사:
- `a ∧ b` (논리곱):
  - {tactic}`constructor`로 도입
  - `intro ⟨ha, hb⟩` 또는 `obtain ⟨ha, hb⟩ := h`로 제거
- `a ∨ b` (논리합):
  - {tactic}`left`와 {tactic}`right`로 도입
  - {tactic}`cases` 또는 `obtain h | h := h`로 제거
- {lean}`False` (거짓):
  - {tactic}`cases` 또는 {tactic}`contradiction`으로 제거
- `¬ a` (부정):
  - `a → False`로 정의됨
- {lean}`True` (참):
  - {lean}`True.intro`로, 또는 {tactic}`constructor`로 도입
- `a ↔ b` (필요충분조건):
  - {tactic}`constructor`로 도입
  - `intro ⟨hab, hba⟩`, `obtain ⟨hab, hba⟩ := h`, 또는 {name}`Iff.mp`와 {lean}`Iff.mpr`로 제거
- `∃ x : α, a` (존재 양화):
  - `exists y`로 도입
  - `intro ⟨x, hx⟩` 또는 `obtain ⟨x, hx⟩ := h`로 제거

처음부터 사용해 온 기초 연결사:
- 동등성 (`x = y`)
- 함의 (`a → b`)
- 전칭 양화 (`∀ x, a`)

이 연결사와 양화사들을 모두 합친 것이 바로 흔히 _1차 논리_라고 부르는 논리의 어휘입니다. 이 장의 뒷부분에서 그것이 무슨 뜻인지, 그리고 Lean 자체의 논리는 어떻게 그 너머로 나아가는지 더 이야기하겠습니다.

# 명제로 프로그래밍하기

::::full
지금까지 본 논리 연결사들은 더 단순한 명제로부터 복잡한 명제를 정의할 수 있는 풍부한 어휘를 제공합니다. 한 가지 예로, 원소 `x`가 리스트 `l`에 나타난다는 주장을 어떻게 표현할 수 있는지 살펴봅시다. 이 성질에는 다음과 같이 단순한 재귀적 구조가 있다는 점에 주목하세요.
::::

::::terse
What does it mean to say that
"an element `x` occurs in a list `l`"?
::::

- `l`이 빈 리스트이면 `x`는 거기에 나타날 수 없으므로, "`x`가 `l`에 나타난다"는 성질은 그냥 거짓입니다.
- 그렇지 않으면 `l`은 `x' :: l'` 꼴입니다. 이 경우 `x`는 `x'`와 같거나 `l'`에 나타나면 `l`에 나타납니다.

이를 그대로 옮기면, 원소 하나와 리스트 하나를 받아서... 명제를 반환하는 간단한 재귀 함수가 됩니다!

```lean
def List.In {α : Type} (x : α) (xs : List α) : Prop :=
  match xs with
  | [] => False
  | x' :: xs' => x = x' ∨ In x xs'

theorem List.In_nil {α : Type} {x : α} : ¬ (List.In x []) := by
  rw [List.In]; intro h; assumption

theorem List.In_cons {α : Type} {x x' : α} {xs : List α} :
  List.In x (x' :: xs) = (x = x' ∨ List.In x xs) := by rfl
```

{lean}`List.In`을 구체적인 리스트에 적용하면, 중첩된 논리합들의 구체적인 나열로 펼쳐집니다.

```lean
example : List.In 4 [1, 2, 3, 4, 5] := by
  workinclass!
    rw [List.In]; right; right; right; left; rfl

example (n : Nat) (h : List.In n [2, 4]) :
  ∃ n' : Nat, n = 2 * n' := by
    workinclass!
      rw [List.In] at h
      obtain h | h | h := h
      · exists 1
      · exists 2
      . contradiction
```

{lean}`List.In`이 들어간 더 일반적인 진술에 대해서도 추론할 수 있습니다.

```lean
theorem List.In_map {α β : Type} {f : α → β} {xs : List α} {x : α}
  (h : In x xs) : In (f x) (map f xs) := by
  induction xs with
  | nil =>
    apply In_nil at h; contradiction
  | cons x' xs' ih =>
    rw [In_cons] at h
    obtain h | h := h
    · rw [h, map_cons, In_cons]; left; rfl
    · rw [map_cons, In_cons]; right; exact ih h
```

::::::full
이처럼 명제를 재귀적으로 정의하는 방식은 어떤 경우에는 매우 편리하지만, 그렇지 않은 경우도 있습니다. 특히 이 방식에는 재귀 함수 정의에 대한 일반적인 제약, 예를 들어 "명백히 종료해야 한다"는 요구 사항이 그대로 적용됩니다.

다음 장에서는 명제를 _귀납적으로_ 정의하는 방법을 살펴봅니다. 이는 나름의 장점과 한계를 지닌 또 다른 기법입니다.

:::::exercise (rating := 2) (name := "In_map_iff")
```lean
theorem List.In_map_iff {α β : Type} {f : α → β} {xs : List α} {y : β} :
    In y (map f xs) ↔ ∃ x, f x = y ∧ In x xs := by
  constructor
  · solution!
      induction xs with
      | nil =>
        intro h; rw [map_nil] at h
        exfalso; apply List.In_nil; assumption
      | cons x' xs' ih =>
        intro h
        rw [List.map_cons, In_cons] at h
        obtain h | h := h
        · rw [h]; exists x'
          constructor
          · rfl
          · rw [In_cons]; left; rfl
        · obtain ⟨x', h₁, h₂⟩ := ih h
          exists x'
          constructor
          · exact h₁
          · rw [In_cons]; right; exact h₂
  · solution!
      intro ⟨x, h₁, h₂⟩
      rw [← h₁]; apply In_map; exact h₂
```
:::gradeTheorem 2 List.In_map_iff
:::
:::::

::::::

::::::full
:::::exercise (rating := 3) (name := "All")
앞에서 명제를 반환하는 함수는 그 인자의 _성질_로 볼 수 있다고 했습니다. 예를 들어 `p`의 타입이 {lean}`Nat → Prop`이면, `p n`은 성질 `p`가 `n`에 대해 성립한다는 뜻입니다.

{lean}`List.In`에서 착안하여, 어떤 성질 `p`가 리스트 `l`의 모든 원소에 대해 성립한다는 것을 나타내는 재귀 함수 `All`을 작성하세요. 정의가 올바른지 확인하기 위해 아래의 `All_In` 보조정리를 증명하세요. (물론 여러분의 정의가 `All_In`의 좌변을 그대로 다시 쓴 것이어서는 _안_ 됩니다.)

```lean
def List.All {α : Type} (p : α → Prop) (l : List α) : Prop := solution!(
  match l with
  | [] => True
  | x :: l' => p x ∧ List.All p l')
theorem List.All_nil {α : Type} {a : α → Prop} : List.All a [] := solution!(by constructor)

theorem List.All_cons {α : Type} {p : α → Prop} {x : α} {l : List α} :
    List.All p (x :: l) = (p x ∧ All p l) := solution!(by rfl)

theorem List.All_In {α : Type} {p : α → Prop} {l : List α} :
    (∀ x : α, In x l → p x) ↔ All p l := by
  solution!
    induction l with
    | nil =>
      constructor
      · intro _; exact All_nil
      · intro _ _ h; apply In_nil at h; contradiction
    | cons x' xs' ih =>
      obtain ⟨ih₁, ih₂⟩ := ih
      constructor
      · intro h
        rw [All_cons]
        constructor
        · apply h; rw [In_cons]; left; rfl
        · apply ih₁
          intro x' hx'; apply h
          rw [In_cons]; right; exact hx'
      · rw [All_cons]
        intro ⟨hx, hp⟩ x' h
        rw [In_cons] at h
        obtain h₁ | h₂ := h
        · rw [h₁]; exact hx
        · apply ih₂; apply hp; exact h₂
```

:::autogradedHole List.All
:::
:::gradeTheorem 3 List.All_In
:::
:::::

:::dev "Yipeng Liu (berberman)"
I found this exercise combining too many awkward details for too little conceptual payoff:
1. the construction is artificial
2. before `simp` is introduced, `bif` requires noisy `rw` and Boolean case equations
:::

:::::exercise (rating := 2) (name := "CombineOddEven") (optional := true)
아래 `CombineOddEven`의 정의를 완성하세요. 이 함수는 수에 대한 두 성질 `Odd`와 `Even`을 인자로 받아, `n`이 홀수일 때는 `p n`이 `Odd n`과 동치이고 그렇지 않을 때는 `Even n`과 동치가 되는 술어 `p`를 반환해야 합니다.

```lean
def CombineOddEven (Odd Even : Nat → Prop) : Nat → Prop := solution!(
  fun n => bif Nat.odd n then Odd n else Even n)
```

정의를 시험하기 위해 다음 사실들을 증명하세요.

```lean
theorem combineOddEven_intro (Odd Even : Nat → Prop)
    (n : Nat)
    (hOdd : Nat.odd n = true → Odd n)
    (hEven : Nat.odd n = false → Even n) :
    CombineOddEven Odd Even n := by
  solution!
    rw [CombineOddEven]
    /- `cases h : Nat.odd n`은 `Nat.odd n`에 대해 경우를 나누고,
      그에 해당하는 등식을 `h`로 기록합니다. -/
    cases h : Nat.odd n with
    | false =>
      apply hEven
      rw [h]
    | true =>
      apply hOdd
      exact h

theorem combineOddEven_elim_odd
    (Odd Even : Nat → Prop)
    (n : Nat)
    (h : CombineOddEven Odd Even n)
    (hOdd : Nat.odd n = true) : Odd n := by
  solution!
    rw [CombineOddEven, hOdd, Bool.cond_true] at h
    exact h

theorem combineOddEven_elim_even
    (Odd Even : Nat → Prop)
    (n : Nat)
    (h : CombineOddEven Odd Even n)
    (hOdd : Nat.odd n = false) : Even n := by
  solution!
    rw [CombineOddEven, hOdd, Bool.cond_false] at h
    exact h
```

:::::

::::::

# 정리를 인자에 적용하기

::::full
Lean은 _증명_을 일급 객체로 취급합니다. 이에 대해서는 할 이야기가 아주 많지만, Lean을 사용하는 데 그 모든 것을 이해할 필요는 없습니다. 이 절에서는 맛보기만 보여 주고, 더 깊은 탐구는 {ref "ProofObjects"}[ProofObjects] 장으로 미룹니다.
::::

:::dev "Roger Burtonpatel (@rogerburtonpatel)" PotentialImprovement
When `IndPrinciples` exists, add a pointer to it here.
:::

::::terse
Lean also treats _proofs_ as first-class objects!
::::

앞에서 `#check`를 사용해 어떤 식이 주어진 타입을 가지는지 Lean에 검사해 달라고 요청할 수 있음을 보았습니다.

```lean
#check (Nat.add : Nat → Nat → Nat)
```

특정 식별자가 어떤 정리를 가리키는지 확인할 때에도 쓸 수 있습니다.

```lean (name := add_comm)
#check Nat.add_comm
```
```leanOutput add_comm
Nat.add_comm (n m : Nat) : n + m = m + n
```

```lean (name := add_assoc)
#check Nat.add_assoc
```
```leanOutput add_assoc
Nat.add_assoc (n m k : Nat) : n + m + k = n + (m + k)
```

Lean은 {lean}`Nat.add_comm`과 {lean}`Nat.add_assoc` 정리의 _진술_을, 임의의 항(예를 들어 {lean}`Nat.add`)의 _타입_을 검사하는 것과 똑같은 방식으로 검사합니다. 콜론과 타입을 생략하면 Lean이 InfoView에 이 타입들을 출력해 줍니다.

왜 그럴까요?

그 이유는 식별자 {lean}`Nat.add_comm`이 실제로는 _증명 객체_, 즉 진술 {lean}`∀ n m : Nat, n + m = m + n`이 참임을 확립하는 논리적 유도를 가리키기 때문입니다. 이 객체의 타입은 바로 그것이 증명하는 명제입니다.

보통의 함수에서는 그 타입이 함수로 무엇을 할 수 있는지 알려 줍니다.
  - {lean}`Nat → Nat → Nat` 타입의 항이 있으면, 두 개의 {lean}`Nat`을 인자로 주고 {lean}`Nat` 하나를 돌려받을 수 있습니다.
마찬가지로 정리의 진술은 그 정리를 무엇에 쓸 수 있는지 알려 줍니다.
  - {lean}`∀ n m : Nat, n = m → n + n = m + m` 타입의 항이 있을 때 두 수 `n`과 `m`, 그리고 `n = m` 타입의 세 번째 "인자"를 주면 `n + n = m + m` 타입의 증명 객체를 돌려받습니다.

::::full
실제 사용에서는 이 비유가 훨씬 더 멀리 나아갑니다. 정리를 마치 함수처럼 적용하면, 즉 타입이 맞는 값과 가설에 적용하면, 중간 단언에 기대지 않고도 그 결과를 특수화할 수 있습니다. 예를 들어 다음 결과를 증명하고 싶다고 해 봅시다.
::::

::::terse
Lean actually allows us to _apply_ a theorem as if it were
a function. This is often handy in proof scripts — e.g., suppose
we want to prove the following:
::::

```lean +error (name := comm)
example (x y z : Nat) : x + (y + z) = (z + y) + x := by
  rw [Nat.add_comm]
  rw [Nat.add_comm]
```

```leanOutput comm
unsolved goals
x y z : Nat
⊢ x + (y + z) = z + y + x
```

언뜻 보기에는 {lean}`Nat.add_comm`으로 두 번 재작성해서 양변을 맞추면 증명할 수 있을 것 같습니다. 문제는 두 번째 재작성이 첫 번째의 효과를 되돌려 버려서, 결국 처음 자리로 돌아오고 만다는 것입니다...

비슷한 문제를 앞의 Induction 장에서도 만난 적이 있습니다. 그때 보았듯이, 다형적 함수를 타입 인자에 적용하는 것과 거의 같은 방식으로 {lean}`Nat.add_comm`을 인스턴스화하고 싶은 인자에 적용하면 이 문제를 해결할 수 있습니다. 그러면 재작성이 정확히 원하는 곳에서 일어날 수밖에 없게 됩니다.

```lean
example (x y z : Nat) : x + (y + z) = (z + y) + x := by
  rw [Nat.add_comm]
  rw [Nat.add_comm z y]
```

::::full
정말 원한다면 두 번의 재작성 모두에 이렇게 할 수도 있습니다.

```lean
example (x y z : Nat) : x + (y + z) = (z + y) + x := by
  rw [Nat.add_comm x (y + z)]
  rw [Nat.add_comm z y]
```
::::

함의가 함수라는 사실은, 함수를 명시적으로 제시해서 함의를 증명할 수 있다는 뜻입니다.

```lean
theorem identity {a : Prop} : a → a := fun h => h
```

::::terse
```lean
namespace FunctionTheoremQuiz
```
::::

::::quiz
다음이 주어졌다고 해 봅시다.

```display
n m : Nat
h₁ : n = m
h₂ : m = 42
trans_eq : ∀ {α : Type} {x y z : α}, x = y → y = z → x = z
```

이 "증명 객체"의 타입은 무엇일까요?

```display
@trans_eq Nat n m 42 h₁ h₂
```

1. `n = m`
2. `42 = n`
3. `n = 42`
4. 타입 검사를 통과하지 못함

:::quizSolution
```lean
example (n m : Nat) (h₁ : n = m) (h₂ : m = 42)
    (trans_eq : ∀ {α : Type} {x y z : α}, x = y → y = z → x = z) : n = 42 :=
  @trans_eq Nat n m 42 h₁ h₂
```
:::
::::

::::quiz
이번에도 다음이 주어졌다고 해 봅시다.

```display
n m : Nat
h₁ : n = m
h₂ : m = 42
trans_eq : ∀ {α : Type} {x y z : α}, x = y → y = z → x = z
```

이 증명 객체의 타입은 무엇일까요?

```display
trans_eq h₁ h₂
```

1. `n = m`
2. `42 = n`
3. `n = 42`
4. 타입 검사를 통과하지 못함

:::quizSolution
```lean
example (n m : Nat) (h₁ : n = m) (h₂ : m = 42)
    (trans_eq : ∀ {α : Type} {x y z : α}, x = y → y = z → x = z) : n = 42 :=
  trans_eq h₁ h₂
```
:::
::::

::::quiz
이번에도 다음이 주어졌다고 해 봅시다.

```display
n m : Nat
h₁ : n = m
h₂ : m = 42
trans_eq : ∀ {α : Type} {x y z : α}, x = y → y = z → x = z
```

이 증명 객체의 타입은 무엇일까요?

```display
@trans_eq Nat m 42 n h₂
```

1. `m = n`
2. `m = n → 42 = n`
3. `42 = n → m = n`
4. 타입 검사를 통과하지 못함

:::quizSolution
```lean
example (n m : Nat) (h₁ : n = m) (h₂ : m = 42)
    (trans_eq : ∀ {α : Type} {x y z : α}, x = y → y = z → x = z) :
    42 = n → m = n :=
  @trans_eq Nat m 42 n h₂
```
:::
::::

::::quiz
이번에도 다음이 주어졌다고 해 봅시다.

```display
n m : Nat
h₁ : n = m
h₂ : m = 42
trans_eq : ∀ {α : Type} {x y z : α}, x = y → y = z → x = z
```

이 증명 객체의 타입은 무엇일까요?

```display
@trans_eq _ 42 n m
```

1. `n = m → m = 42 → n = 42`
2. `42 = n → n = m → 42 = m`
3. `n = 42 → 42 = m → n = m`
4. 타입 검사를 통과하지 못함

:::quizSolution
```lean
example (n m : Nat) (h₁ : n = m) (h₂ : m = 42)
    (trans_eq : ∀ {α : Type} {x y z : α}, x = y → y = z → x = z) :
    42 = n → n = m → 42 = m :=
  @trans_eq _ 42 n m
```
:::
::::

::::quiz
이번에도 다음이 주어졌다고 해 봅시다.

```display
n m : Nat
h₁ : n = m
h₂ : m = 42
trans_eq : ∀ {α : Type} {x y z : α}, x = y → y = z → x = z
```

이 증명 객체의 타입은 무엇일까요?

```display
trans_eq h₂ h₁
```

1. `m = n`
2. `42 = n`
3. `n = 42`
4. 타입 검사를 통과하지 못함

:::quizSolution
```lean +error (name := qe)
example (n m : Nat) (h₁ : n = m) (h₂ : m = 42)
    (trans_eq : ∀ {α : Type} {x y z : α}, x = y → y = z → x = z) : True := by
  have := trans_eq h₂ h₁
```

```leanOutput qe
Application type mismatch: The argument
  h₁
has type
  n = m
but is expected to have type
  42 = ?m.13
in the application
  trans_eq h₂ h₁
```

:::
::::

::::terse
```lean
end FunctionTheoremQuiz
```
::::

# 결정 가능한 성질 다루기

지금까지 Lean에서 논리적 주장을 표현하는 서로 다른 두 가지 방법을 보았습니다. 하나는 ({lean}`Bool` 타입의) _불리언_으로 표현하는 것이고, 다른 하나는 ({lean}`Prop` 타입의) _명제_로 표현하는 것입니다. {lean}`Bool`과 {lean}`Prop`의 핵심적인 차이는 다음과 같습니다.

```display +centered
|                     | `Bool` | `Prop` |
| ------------------- | ------ | ------ |
| 결정 가능?          | 예     | 아니요 |
| match에 사용 가능?  | 예     | 아니요 |
```

::::full
두 세계의 결정적인 차이는 _결정 가능성_입니다. {lean}`Bool` 타입의 (닫힌) 식은 모두 유한한 단계 안에 {lean}`true`나 {lean}`false`로 단순화될 수 있습니다. 즉, 그 식이 {lean}`true`인지 아닌지를 결정하는, 반드시 종료하는 기계적 절차가 존재합니다.

이는 예를 들어 {lean}`Nat → Bool` 타입에 속하는 것은 {lean}`Nat`을 받으면 언제나 유한한 시간 안에 {lean}`true`나 {lean}`false`를 내놓는 함수뿐이라는 뜻입니다. 그리고 이는 다시 (표준적인 계산 가능성 논증에 따라) 주어진 수가 종료하는 튜링 기계의 코드인지 검사하는 함수는 {lean}`Nat → Bool`에 _없다_는 뜻이 됩니다.

이와 달리 {lean}`Prop` 타입에는 결정 가능한 수학적 명제와 결정 불가능한 수학적 명제가 모두 포함됩니다. 특히 {lean}`Nat → Prop` 타입에는 "n번째 튜링 기계는 정지한다" 같은 성질을 나타내는 함수도 분명히 들어 있습니다.

표의 두 번째 행은 이 본질적인 차이에서 곧바로 따라 나옵니다. 불리언에 대한 패턴 매칭(또는 조건문)을 평가하려면, 검사 대상이 {lean}`true`로 평가되는지 {lean}`false`로 평가되는지 알아야 합니다. 이는 {lean}`Bool`에서만 가능하고 {lean}`Prop`에서는 불가능합니다.
::::

::::terse
Since functions in Lean by default must terminate on all inputs,
a terminating function of type {lean}`Nat → Bool` is a _decision procedure_ —
i.e., it yields {lean}`true` or {lean}`false` on all inputs.

For example, {lean}`Nat.even` is a decision procedure for the property
"is even".
::::

{lean}`Prop`에는 결정 가능한 성질과 결정 불가능한 성질이 _모두_ 포함되므로, 마침 결정 가능한 성질을 형식화하고 싶을 때는 두 가지 선택지가 있습니다. 불리언 계산으로 표현할 수도 있고, {lean}`Prop`으로 가는 함수로 표현할 수도 있습니다.

예를 들어 수 `n`이 짝수라고 주장하려면, `Nat.even n`이 `true`로 평가된다고 말할 수도 있고...

```lean
example : Nat.even 42 = true := by rfl
```

... `n = double k`를 만족하는 어떤 `k`가 존재한다고 말할 수도 있습니다.

```lean
example : Nat.Even 42 := by rw [Nat.Even]; exists 21
```

물론 짝수임을 나타내는 이 두 특성화가 같은 자연수 집합을 기술하지 않는다면 몹시 이상한 일일 것입니다! 다행히도 같은 집합을 기술합니다!

이를 증명하려면 먼저 도우미 역할을 할 보조정리 두 개가 필요합니다.

```lean
theorem even_double (k : Nat) :
    Nat.even (Nat.double k) = true := by
  induction k with
  | zero => rw [Nat.double_zero]; rfl
  | succ k' ih => rw [Nat.double_succ]; exact ih
```

:::dev "Yipeng Liu (berberman)"
Same issue as `CombineOddEven`.
:::

:::::exercise (rating := 3) (name := "even_double_conv") (checkVisibility := false)
```lean
theorem even_double_conv (n : Nat) : ∃ k : Nat,
    n = bif Nat.even n then Nat.double k else Nat.double k + 1 := by
  solution!
    induction n with
    | zero =>
      rw [Nat.even_zero]
      exists 0  -- (`0 = Nat.double 0`은 `exists`가 마지막에 수행하는 `rfl`로 닫힙니다)
    | succ n' ihn =>
      obtain ⟨k', ihk⟩ := ihn
      rw [Nat.even_succ]
      cases h : Nat.even n' with
      | false =>
        rw [h] at ihk; rw [not] at *; rw [Bool.cond_false] at ihk
        exists (k' + 1); rw [ihk, Bool.cond_true, Nat.double_succ]
      | true =>
        rw [h] at ihk; rw [not] at *; rw [Bool.cond_true] at ihk
        exists k'; congr
```
:::gradeTheorem 3 even_double_conv
:::
:::::

이제 주 정리입니다.

```lean
theorem Nat.even_bool_prop (n : Nat) : Nat.even n = true ↔ Even n := by
  constructor
  · intro h
    obtain ⟨k, hk⟩ := even_double_conv n
    rw [h] at hk; rw [Bool.cond_true] at hk; rw [Even]; exists k
  · intro ⟨k, hk⟩; rw [hk]; apply even_double
```

이 정리에 비추어 보면, 불리언 계산 `Nat.even n`이 명제 `∃ k, n = Nat.double k`의 참에 _반영_된다고 말할 수 있습니다.

::::hide
Similarly, we can state what it means for a number to be nonzero
in two different ways:

```lean
def Nonzero (n : Nat) : Prop := ∃ m, n = Nat.succ m

def nonzero (n : Nat) := not (n == 0)

theorem nonzero_bool_prop (n : Nat) :
    nonzero n = true ↔ Nonzero n := by
  workinclass!
    constructor
    · intro h
      cases n with
      | zero =>
        rw [nonzero, not] at h; contradiction
      | succ n' => rw [Nonzero]; exists n'
    · intro ⟨m, hm⟩; rw [hm]; rfl
```
::::

마찬가지로 두 수 `n`과 `m`이 같다고 진술하려면 다음 둘 중 하나로 말할 수 있습니다.

1. `n == m`이 {lean}`true`를 반환한다, 또는
2. `n = m`이다.

이번에도 이 두 개념은 동치입니다.

```lean
theorem beq_eq_true (n m : Nat) :
    (n == m) = true ↔ n = m := by
  rw [Nat.beq_eq_true_eq]
```

(`n == m`은 {inst}`DecidableEq Nat`을 감싼 것이기 때문에 {name}`Nat.beq_eq_true_eq`를 사용합니다. 이에 대해서는 {ref "Typeclasses"}[Typeclasses] 장에서 자세히 다룹니다.)

그렇다면 어떤 주장을 명제로도, 불리언 계산으로도 형식화할 수 있는 상황에서는 어떻게 해야 할까요? 어느 쪽을 골라야 할까요?

일반적으로는 _둘 다_ 유용할 수 있습니다. 예를 들어 함수를 정의할 때는 불리언이 더 유용합니다. 조건식을 써서 불리언이 참인지 판별할 수 있기 때문입니다.

```lean
def is_even_prime (n : Nat) : Bool :=
  bif n == 2 then true else false
```

::::full
계산 불가능한 성질은 일반적으로 불리언 계산으로 표현하는 것이 불가능하다는 사실 외에도, 재귀 함수 정의에는 상당한 제약이 있기 때문에 _계산 가능한_ 성질이라도 상당수는 {lean}`Bool`보다 {lean}`Prop`으로 표현하기가 더 쉽습니다. 예를 들어 {ref "Automation"}[Automation] 장에서는 정규 표현식이 주어진 문자열과 매치된다는 성질을 {lean}`Prop`으로 정의하는 방법을 보여 줍니다. 같은 일을 {lean}`Bool`로 하려면 정규 표현식 매칭 알고리즘을 작성해야 하는데, 이는 이 성질의 단순한 (알고리즘적이지 않은) 정의보다 더 복잡하고, 이해하기 어렵고, 추론하기도 어렵습니다.

반대로 사실을 불리언으로 진술할 때 얻는 중요한 부수적 이점은, 항을 계산함으로써 증명 자동화를 어느 정도 할 수 있다는 것입니다. 이 기법을 _리플렉션에 의한 증명_이라고 합니다.
::::

::::terse
An important benefit of stating facts using booleans
is enabling some proof automation through computation with terms, a
technique known as _proof by reflection_.
::::

다음 진술을 생각해 봅시다.

```display
Nat.Even 100
```

이를 증명하는 가장 직접적인 방법은 `k`의 값을 명시적으로 주는 것입니다.

```lean
example : Nat.Even 100 := by
  exists 50
```

이에 대응하는 불리언 진술의 증명은 더 간단합니다. 증인 {lean}`50`을 직접 생각해 낼 필요가 없기 때문입니다. 계산이 대신 해 줍니다!

```lean
example : Nat.even 100 = true := by rfl
```

:::dev "Mike Hicks (mwhicks1)"
Basically this is saying that computation is a good proof tactic. But this is a little confusing to me because we seem to want to eschew computation in favor of "simplification rules", which imply a preference for the Prop version, despite the downside shown here.
:::

여기서 유용한 관찰은, 두 개념이 동치이므로 불리언 형식을 사용하면 값 50을 명시적으로 언급하지 않고도 다른 쪽을 증명할 수 있다는 것입니다.

```lean
example : Nat.Even 100 := by
  obtain ⟨h, _⟩ := Nat.even_bool_prop 100
  apply h; rfl
```

이 경우에는 증명 스크립트가 간결해지는 면에서 크게 이득을 본 것이 없지만, 더 큰 증명은 리플렉션을 사용해 상당히 단순하게 만들 수 있는 경우가 많습니다.

::::full
극단적인 예로, 그보다 더 유명한 _4색 정리_에 대한 유명한 기계화된 증명은 리플렉션을 사용해 수백 가지 서로 다른 경우의 분석을 불리언 계산으로 환원합니다.
::::

불리언의 또 다른 장점은 불리언에 관한 주장의 _부정_을 진술하고 (참일 경우) 증명하기가 간단하다는 것입니다. 기대하는 불리언 결과를 뒤집기만 하면 됩니다.

```lean
example : Nat.even 101 = false := by rfl
```

이와 달리 명제의 부정은 직접 다루기 어려울 수 있습니다. 예를 들어 {lean}`101`이 짝수가 아님을 명제로 진술한다고 해 봅시다.

```display
¬ Nat.Even 101
```

이를 직접 증명하는 것, 즉 `101 = Nat.double n`을 만족하는 어떤 `n`이 있다고 가정한 다음 어떻게든 추론하여 모순에 이르는 것은 꽤 복잡할 것입니다.

하지만 이를 불리언 함수 {lean}`Nat.even`에 관한 주장으로 바꾸면 Lean에게 일을 맡길 수 있습니다.

```lean
example : ¬ Nat.Even 101 := by
  workinclass!
    intro h; apply (Nat.even_bool_prop 101).mpr at h
    rw [Nat.even] at h; contradiction
```

반대로 불리언보다 명제를 다루는 편이 더 쉬운 상황도 있습니다. 특히 `n`과 `m`이 등장하는 증명 도중에 `(n == m) = true`임을 안다는 사실은 보통 직접적으로는 별 도움이 되지 않습니다. 하지만 이 진술을 동치인 형태 `n = m`으로 바꾸면, 그것으로 쉽게 재작성할 수 있습니다.

```lean
theorem add_beq_true (n m p : Nat) (h : (n == m) = true) :
    (n + p == m + p) = true := by
  workinclass!
    apply (beq_eq_true n m).mp at h
    rw [h, BEq.refl]
```

::::full
리플렉션과 결정 가능한 명제는 이후 장에서 다시 다루겠지만, 위의 예들만으로도 불리언과 일반 명제가 각기 다른 강점을 가진다는 것을 알 수 있습니다. 불리언 세계와 명제 세계를 자유롭게 오갈 수 있으면 이후 장들에서 편리한 경우가 많을 것입니다.
::::

::::::full
:::::exercise (rating := 2) (name := "logical_connectives")
다음 정리들은 이 장에서 공부한 명제 연결사들을 그에 대응하는 불리언 연산과 연결합니다.

```lean
theorem andb_true_iff (b1 b2 : Bool) :
    (b1 && b2) = true ↔ b1 = true ∧ b2 = true := by
  solution!
    constructor
    · intro h
      cases b1 with
      | false => rw [and] at h; contradiction
      | true =>
        rw [and] at h
        exact ⟨by rfl, h⟩
    · intro h
      cases b1 with
      | false => exfalso; cases h.left
      | true => rw [and]; exact h.right

theorem orb_true_iff (b1 b2 : Bool) :
    (b1 || b2) = true ↔ b1 = true ∨ b2 = true := by
  solution!
    constructor
    · intro h
      cases b1 with
      | false => rw [or] at h; right; exact h
      | true => rw [or] at h; left; rfl
    · intro h
      cases b1 with
      | false =>
        obtain h | h := h
        · contradiction
        · rw [or]; exact h
      | true => rw [or]
```

:::gradeTheorem 1 andb_true_iff
:::

:::gradeTheorem 2 orb_true_iff
:::
:::::

:::::exercise (rating := 3) (name := "beqList")
어떤 타입 `α`의 원소들이 같은지 판별하는 불리언 연산자 `beq`가 주어지면, `α`의 원소로 이루어진 리스트들이 같은지 판별하는 함수 `beqList`를 정의할 수 있습니다. 아래 `beqList` 함수의 정의를 완성하세요. 정의가 올바른지 확인하기 위해 보조정리 `beqList_true_iff`를 증명하세요.

```lean
def beqList {α : Type} (beq : α → α → Bool) (xs ys : List α) : Bool := solution!(
  match xs, ys with
  | [], [] => true
  | x :: xs, y :: ys => beq x y && beqList beq xs ys
  | _, _ => false)

theorem beqList_nil_nil {α : Type} {beq : α → α → Bool} :
    beqList beq [] [] = true := solution!(by rfl)

theorem beqList_cons_cons {α : Type} {beq : α → α → Bool}
    {x y : α} {xs ys : List α} :
    beqList beq (x :: xs) (y :: ys) = (beq x y && beqList beq xs ys) :=
  solution!(by rfl)

theorem beqList_nil_cons {α : Type} {beq : α → α → Bool}
    {x : α} {xs : List α} : beqList beq [] (x :: xs) = false := solution!(by rfl)

theorem beqList_cons_nil {α : Type} {beq : α → α → Bool}
    {x : α} {xs : List α} : beqList beq (x :: xs) [] = false := solution!(by rfl)

theorem beqList_true_iff α (beq : α → α → Bool)
    (h : ∀ (x y : α), beq x y = true ↔ x = y) :
    ∀ {xs ys : List α}, beqList beq xs ys = true ↔ xs = ys := by
  solution!
    intro xs;
    induction xs with
    | nil =>
      intro ys
      cases ys with
      | nil =>
        rw [beqList_nil_nil]
        constructor
        · intro; rfl
        · intro; rfl
      | cons y ys =>
        rw [beqList_nil_cons]
        constructor
        · intro; contradiction
        · intro; contradiction
    | cons x xs ih =>
      intro ys
      cases ys with
      | nil =>
        rw [beqList_cons_nil]
        constructor
        · intro; contradiction
        · intro; contradiction
      | cons y ys =>
        rw [beqList_cons_cons]
        obtain ⟨h₁, h₂⟩ := andb_true_iff (beq x y) (beqList beq xs ys)
        obtain ⟨hx, hy⟩ := h x y
        obtain ⟨ih₁, ih₂⟩ := ih
        constructor
        · intro h
          congr
          · exact hx (h₁ h).left
          · exact ih₁ (h₁ h).right
        · intro h
          injection h with hxy hxsys
          apply h₂
          exact ⟨hy hxy, ih₂ hxsys⟩
```

:::autogradedHole beqList
:::
:::gradeTheorem 3 beqList_true_iff
:::
:::::

::::::

::::::full
:::::exercise (rating := 2) (name := "List.allb")
연습문제 `Tactics.forall_exists_challenge`에 나온 `List.allb`를 위에서 정의한 {lean}`List.All` 성질과 연결하는 아래 정리를 증명하세요.

이 파일을 단독으로 채점할 수 있도록, Tactics 장에 있는 `List.allb`의 정의를 여기에 복사하세요.

```lean
def List.allb {α : Type} (test : α → Bool) (l : List α) : Bool := solution!(
  match l with
  | [] => true
  | x :: xs' => test x && allb test xs')

theorem List.allb_nil {α : Type} {test : α → Bool} : allb test [] = true := solution!(by rfl)

theorem List.allb_cons {α : Type} {test : α → Bool} {x : α} {l : List α} :
    allb test (x :: l) = (test x && allb test l) := solution!(by rfl)

theorem List.allb_true_iff α {test : α → Bool} {l : List α} :
    allb test l = true ↔ All (fun x => test x = true) l := by
  solution!
    induction l with
    | nil =>
      rw [allb_nil]
      constructor
      · intro _
        apply All_nil
      · intro _
        rfl
    | cons x xs' ih =>
      obtain ⟨h₁, h₂⟩ := andb_true_iff (test x) (allb test xs')
      obtain ⟨ih₁, ih₂⟩ := ih
      rw [allb_cons, All_cons]
      constructor
      · intro h; exact ⟨(h₁ h).left, ih₁ (h₁ h).right⟩
      · intro ⟨h₁', h₂'⟩; exact h₂ ⟨h₁', ih₂ h₂'⟩
```

(채점하지 않는 생각해 볼 문제) 함수 {lean}`List.allb`의 중요한 성질 가운데 이 명세로 포착되지 않는 것이 있을까요?

:::solution
This theorem exactly captures the input-output behavior of {lean}`List.allb`.
However, it does not say anything about the running time.
:::

:::autogradedHole List.allb
:::
:::gradeTheorem 2 List.allb_true_iff
:::
:::::

::::::

# Lean의 논리

::::full
Lean의 논리적 핵심은 수학자들이 정의와 증명을 정확하고 엄밀하게 적어 내려가는 데 사용하는 다른 형식 체계들과 몇 가지 중요한 면에서 다릅니다. 특히 종이와 연필로 하는 수학의 기반으로 가장 널리 쓰이는 체르멜로-프렝켈 집합론(ZFC)과 다릅니다.

이 두 세계 사이의 가장 중요한 차이 몇 가지를 간단히 논의하며 이 장을 마치겠습니다.
::::

::::terse
Lean's logical core is a "metalanguage for mathematics" in
the same sense as familiar foundations for paper-and-pencil math, like
Zermelo–Fraenkel Set Theory (ZFC).

Mostly, the differences are not too important,
but a few points are useful to understand.
::::

## 명제 외연성

Lean의 논리는 상당히 최소주의적입니다. 그래서 핵심 논리에 공리를 추가해 보강하지 않으면, 표준적인 수학적 추론을 Lean으로 옮기는 일이 번거롭거나 심지어 불가능한 경우를 가끔 만나게 됩니다.

::::full
예를 들어 지금까지 본 동등성 단언은 대부분 귀납 타입({name}`Nat`, {name}`Bool` 등)에 관한 것이었습니다. 하지만 동등성 연산자는 다형적이므로 _어떤_ 타입에서든 쓸 수 있습니다. 특히 두 _명제_가 서로 같다고 주장하는 명제를 작성할 수 있습니다.
::::

::::terse
A first instance has to do with equality of propositions. For example:
::::

```lean
#check (∀ a b : Prop, (a ∧ b) = (b ∧ a) : Prop)
```

이것은 두 논리곱 사이의 등식이며, 그 자체로도 명제입니다. 이 명제는 좌우를 맞바꾼 논리곱이 원래 논리곱과 _같은_ 명제라고, 즉 둘이 성립하는 상황과 성립하지 않는 상황이 정확히 일치한다고 진술합니다.

::::full
하지만 이 등식은 반사성으로 증명할 수 없습니다. 양변이 같은 항으로 계산되지 않기 때문입니다. 또 `a`나 `b`는 귀납적이지 않으므로 이들에 대한 경우 분석으로 진행할 수도 없습니다.

```lean +error (name := e1)
example (a b : Prop) : a ∧ b = b ∧ a := by rfl
```

```leanOutput e1
Tactic `rfl` failed: The left-hand side
  a
is not definitionally equal to the right-hand side
  b = b ∧ a

a b : Prop
⊢ a ∧ b = b ∧ a
```

```lean +error (name := e2)
example (a b : Prop) : a ∧ b = b ∧ a := by cases a
```

```leanOutput e2
Tactic `cases` failed: major premise type is not an inductive type
  Prop

Explanation: the `cases` tactic is for constructor-based reasoning as well as for applying custom cases principles with a 'using' clause or a registered '@[cases_eliminator]' theorem. The above type neither is an inductive type nor has a registered theorem.

Consider using the 'by_cases' tactic, which does true/false reasoning for propositions.

a b : Prop
⊢ a ∧ b = b ∧ a
```
::::
::::terse
Unfortunately, we cannot _prove_ this equality directly.
::::
하지만 `a ∧ b`가 `b ∧ a`를 함의하고 그 역도 성립한다는 것은 증명할 _수 있습니다_. 앞에서 본 논리곱의 교환 법칙이 바로 이것입니다.

```lean (name := and_comm)
#check and_comm
```

```leanOutput and_comm
and_comm {a b : Prop} : a ∧ b ↔ b ∧ a
```

생각해 보면, 두 명제가 같다는 말은 곧 한쪽이 성립할 때 그리고 그때에만 다른 쪽이 성립한다는 뜻입니다. 동등성의 이런 의미를 증명에 적용해서 `↔`의 한쪽 명제를 다른 쪽 명제로 _재작성_할 수 있다면 편리할 것입니다. 이를 위해 Lean은 `↔`를 `=`로 바꾸는 공리를 제공하는데, 이를 _명제 외연성_({lean}`propext`)이라고 합니다.

```lean (name := propext)
#print propext
```

```leanOutput propext
axiom propext : ∀ {a b : Prop}, (a ↔ b) → a = b
```

::::full
(비형식적으로 말해, {deftech (key := "extensional")}_외연적_ 성질이란 관측 가능한 행동에 관련된 성질입니다. 따라서 명제 외연성이란 명제의 정체가 그 명제로부터 관측할 수 있는 것, 즉 그 명제가 성립하는지 여부에 의해 완전히 결정된다는 뜻입니다.) 이를 더 명시적으로 진술할 수 있습니다.

```lean
theorem prop_true (a : Prop) (h : a) : a = True := by
  apply propext
  constructor
  · intro _
    exact ⟨⟩
  · intro _
    exact h
```
::::

Lean은 {lean}`propext`를 대신 적용해 주는 {tactic}`ext` 택틱을 제공합니다. 이 택틱을 사용해 좌우를 맞바꾼 논리곱 명제들이 같다는 것을 보일 수 있습니다.

```lean
theorem and_comm_eq (a b : Prop) : (a ∧ b) = (b ∧ a) := by
  ext; apply and_comm
```

마찬가지로, 결합 순서를 바꾼 논리곱 명제들이 같다는 것도 이 택틱으로 보일 수 있습니다.

```lean (name := and_assoc)
#check and_assoc
```

```leanOutput and_assoc
and_assoc {a b c : Prop} : (a ∧ b) ∧ c ↔ a ∧ b ∧ c
```

```lean
theorem and_assoc_eq (a b c : Prop) : ((a ∧ b) ∧ c) = (a ∧ (b ∧ c)) := by
  ext; apply and_assoc
```

`↔` 대신 `=`를 쓰는 편이 더 편리한 예를 하나 보겠습니다. 논리곱으로 이어진 세 명제를 "뒤집을" 수 있음을 보이는 것입니다.

::::full
이를 증명하는 한 가지 방법은 `↔`를 구성하고, {lean}`and_comm`과 {lean}`and_assoc`에서 얻는 `↔`들을 분해한 다음, 그 결과로 나온 함의들을 몇 번 적용하는 것입니다. 하지만 증명 자체는 개념적으로 간단하기 때문에 이렇게 하는 것은 무척 번거롭습니다. 개념상으로는 `b`와 `c`를 뒤집고, 그 논리곱을 다시 `a`와 뒤집은 다음, 결합 법칙으로 마무리하면 그만입니다. {lean}`and_comm_eq`를 사용하면 같은 명제끼리 재작성하는 것만으로 이를 쉽게 해낼 수 있습니다.
::::

```lean
theorem and_comm_flip (a b c : Prop) : (a ∧ b ∧ c) ↔ (c ∧ b ∧ a) := by
  rw [and_comm_eq b c, and_comm_eq a, and_assoc_eq]
```

`↔`로부터 명제의 등식을 이끌어 낸 다음 그 등식으로 재작성하는 패턴은 매우 흔하기 때문에, Lean은 `↔`를 `=`로 암묵적으로 변환해서 `↔`로 직접 재작성할 수 있게 해 줍니다. {tactic}`rw`가 `a ↔ a` 꼴의 목표를 반사성으로 닫을 수도 있다는 점에 유의하세요.

```lean
theorem and_comm_flip' (a b c : Prop) : (a ∧ b ∧ c) ↔ (c ∧ b ∧ a) := by
  rw [@and_comm b c, @and_comm a, and_assoc]
```

내부적으로는 이 증명도 여전히 {lean}`propext`를 사용합니다. 선언이 사용하는 공리를 모두 물어보면 이를 확인할 수 있습니다.

```lean (name := a_and_comm_flip)
#print axioms and_comm_flip
```

```leanOutput a_and_comm_flip
'and_comm_flip' depends on axioms: [propext]
```

```lean (name := a_and_comm_flip')
#print axioms and_comm_flip'
```

```leanOutput a_and_comm_flip'
'and_comm_flip'' depends on axioms: [propext]
```

:::::exercise (rating := 1) (name := "mul_eq_0_ternary") (checkVisibility := false)
```lean
theorem mul_eq_0_ternary (n m p : Nat) :
    n * m * p = 0 ↔ n = 0 ∨ m = 0 ∨ p = 0 := by
  solution!
    rw [mul_eq_0, mul_eq_0, or_associate]
```
:::gradeTheorem 1 mul_eq_0_ternary
:::
:::::

::::::full
:::::exercise (rating := 2) (name := "In_append_iff")
```lean
theorem In_append_iff (α : Type) (l l' : List α) (x : α) :
    List.In x (l ++ l') ↔ List.In x l ∨ List.In x l' := by
  solution!
    induction l with
    | nil =>
      constructor
      · intro h; right; exact h
      · intro h; obtain ⟨⟨⟩⟩ | h := h; exact h
    | cons y ys ih => rw [List.cons_append, List.In_cons, List.In_cons, ih, or_assoc]
```
:::gradeTheorem 2 In_append_iff
:::
:::::

::::::

::::::full
:::::exercise (rating := 1) (name := "beq_neq_false")
다음 정리는 {lean}`beq_eq_true`를 "부정" 형태로 바꾸어 표현한 것으로, 특정한 상황에서 더 편리합니다. (이후 장들에서 예를 보게 됩니다.) 힌트: {lean}`not_true_iff_false`.

```lean
theorem beq_neq_false (n m : Nat) : (n == m) = false ↔ n ≠ m := by
  solution!
    rw [← not_true_iff_false, Ne, beq_eq_true n m]
```
:::gradeTheorem 1 beq_neq_false
:::
:::::

::::::

## 함수 외연성

두 _함수_가 서로 같다고 주장하는 명제도 작성할 수 있습니다. 두 함수가 모두 같은 식으로 축약된다면, 두 함수가 같다는 것을 반사성으로 증명할 수 있는 경우도 있습니다.

```lean
example : (fun x => x + 2) = (fun x => x + (Nat.pred 3)) := by rfl
```

하지만 이것이 늘 우리가 원하는 대로 되지는 않습니다.

```lean +error
example : (fun x => x + 2) = (fun x => 2 + x) := by rfl
```

일반적인 수학 관행에서는 두 함수 `f`와 `g`가 그 출력을 어떤 방식으로 계산하든 상관없이 모든 입력에 대해 같은 출력을 내면 같다고 봅니다.

```display
(∀ x, f x = g x) → f = g
```

이를 _함수 외연성_이라고 하며, Lean은 이를 {lean}`funext`로 제공합니다.

```lean
#check (fun f g => funext (f := f) (g := g) :
    ∀ {α β : Type} (f g : α → β), (∀ x, f x = g x) → f = g)
```

::::terse
Technically, `funext` is not an axiom, but its proof depends on one
(which we will not explain).
::::

::::full
함수 외연성이란 함수의 정체가 그 함수로부터 관측할 수 있는 것, 즉 함수를 적용해서 얻는 결과에 의해 완전히 결정된다는 뜻입니다. (사실 그 완전한 타입은 이보다 조금 더 일반적이고, 공리로 직접 추가된 것이 아니라 _몫_(quotient)이라는 더 근본적인 개념을 써서 정의되어 있지만, 여기서는 {lean}`funext`만 다루겠습니다. {lean}`funext`를 사용하는 정리의 공리를 출력하면 그 대신 {lean}`Quot.sound` 공리가 표시되는 것도 이 때문입니다.)
::::

```lean (name := a_funext)
#print axioms funext
```

```leanOutput a_funext
'funext' depends on axioms: [Quot.sound]
```

이제 {lean}`funext` 없이는 증명할 수 없었을, 함수에 관한 직관적으로 명백한 등식 몇 가지를 증명할 수 있습니다.

```lean
theorem add_comm_fun :
  (fun (n m : Nat) => n + m) = (fun (n m : Nat) => m + n) := by
    apply funext; intro n
    apply funext; intro m
    exact Nat.add_comm n m
```

{tactic}`ext` 택틱은 {lean}`funext`도 가능한 한 여러 번 적용하여 모든 변수를 한 번에 도입합니다. 이 택틱을 한 번만 적용하는 버전은 {tactic}`ext1`입니다.

```lean
theorem add_comm_fun' :
  (fun (n m : Nat) => n + m) = (fun (n m : Nat) => m + n) := by
    ext n m; exact Nat.add_comm n m
```

::::quiz
다음 진술은 {lean}`funext` 없이 {tactic}`rfl`만으로 증명할 수 있을까요?
```display
(fun xs => 1 :: xs) = (fun xs => [1] ++ xs)
```

1. 예
2. 아니요

:::quizSolution
```lean
example : (fun xs => 1 :: xs) = (fun xs => [1] ++ xs) := by rfl
```
:::
::::

## 그 밖의 외연성 원리

::::full
외연성 원리가 있는 것은 함수와 명제만이 아닙니다. 쌍 같은 여러 구조체에도 외연성 원리가 있습니다.
::::

::::terse
We can use {tactic}`ext` on pairs as follows:
::::

```lean
example {n : Nat} {p : Nat × Nat}
  (hx_fst : p.fst = n + 1) (hx_snd : p.snd = 0) : (n + 1, 0) = p := by
    ext -- `Prod.ext` 보조정리를 사용합니다
    · rw [hx_fst]
    · rw [hx_snd]
```

::::exercise (rating := 2) (name := "prod_ext_example") (checkVisibility := false)
이제 {tactic}`ext1`을 사용해 다음을 증명하세요. `dsimp only`는 `(a, b).fst` 같은 사영을 `a`로 단순화한다는 것을 기억하세요.

```lean
theorem prod_ext_example {m : Nat} {p : Nat × Nat}
  (hp_snd : p.snd = 4) (hp_fst : p.fst = m) :
    ((p.fst + 1, 2), (p.fst, 4)) = ((m + 1, p.snd - 2), p) := by
  solution!
    ext1
    · dsimp only
      ext1
      · dsimp only
        rw [hp_fst]
      · dsimp only
        rw [hp_snd]
    · dsimp only
      ext1
      · rfl
      · dsimp only
        rw [hp_snd]
```

:::gradeTheorem 2 prod_ext_example
:::

::::

::::::full
:::::exercise (rating := 4) (name := "trRev_correct")
리스트를 뒤집는 함수 {lean}`List.rev`의 정의에는 매 단계마다 `++`를 호출한다는 문제가 있습니다. `++`의 실행 시간은 점근적으로 리스트 크기에 선형이므로, {lean}`List.rev`는 점근적으로 이차 시간이 걸립니다.

다음과 같이 인자를 두 개 받는 정의로 이를 개선할 수 있습니다.

```lean
def revAppend {α} (xs ys : List α) : List α :=
  match xs with
  | [] => ys
  | x :: xs => revAppend xs (x :: ys)

theorem revAppend_nil {α : Type} {xs : List α} : revAppend [] xs = xs := by rfl

theorem revAppend_cons {α : Type} {x : α} {xs ys : List α} :
    revAppend (x :: xs) ys = revAppend xs (x :: ys) := by rfl

def trRev {α} (xs : List α) : List α := revAppend xs []
```

이 버전의 {lean}`List.rev`는 _꼬리 재귀적_이라고 합니다. 함수의 재귀 호출이 수행해야 할 마지막 연산이기 때문입니다(즉, 재귀 호출 뒤에 `++`를 실행할 필요가 없습니다). 이런 경우 쓸 만한 컴파일러라면 매우 효율적인 코드를 생성합니다.

두 정의가 실제로 동치임을 증명하세요.

```lean
-- SOLUTION
theorem revAppend_rev {α : Type} {xs ys : List α} :
    revAppend xs ys = xs.rev ++ ys := by
  induction xs generalizing ys with
  | nil => rw [revAppend_nil]; rfl
  | cons x xs ih =>
    rw [revAppend_cons, List.rev, ← List.append_cons]
    apply ih
-- END SOLUTION

theorem trRev_correct {α : Type} : @trRev α = @List.rev α := by
  solution!
    ext1 xs; rw [trRev, revAppend_rev, List.append_nil]
```

:::gradeTheorem 4 trRev_correct
:::
:::::

::::::

## 고전 논리 대 구성적 논리

::::full
앞에서 Lean 함수를 정의할 때 명제 `a`가 성립하는지 아닌지를 판별할 수 없다는 것을 보았습니다. 놀랍게도 비슷한 제약이 _증명_에도 적용됩니다! 다시 말해, 다음과 같은 직관적인 추론 원리는 지금까지 본 도구만으로는 Lean에서 유도할 수 없습니다.
::::

::::terse
The following reasoning principle is _not_ derivable with the tools we've seen so far:
::::

```lean
def ExcludedMiddle := ∀ a : Prop, a ∨ ¬ a
```

::::full
실제 동작 측면에서 왜 그런지 이해하기 위해, `a ∨ b` 꼴의 진술을 증명할 때 {tactic}`left`와 {tactic}`right` 택틱을 사용한다는 것을 떠올려 봅시다. 이 택틱들을 쓰려면 사실상 논리합의 어느 쪽이 성립하는지 알아야 합니다. 그런데 {lean}`ExcludedMiddle`에서 전칭 양화된 `a`는 우리가 아무것도 모르는 _임의의_ 명제입니다. {tactic}`left`와 {tactic}`right` 중 어느 것을 적용할지 고를 만큼 충분한 정보가 없습니다.

하지만 `a`가 어떤 불리언 항 `b`에 반영된다는 것을 마침 알고 있는 특수한 경우에는, 그 명제가 성립하는지 아닌지 아는 것이 자명합니다. `b`의 값을 확인하기만 하면 됩니다.

```lean
theorem restricted_excluded_middle (a : Prop) (b : Bool) (h : a ↔ b = true) :
    a ∨ ¬ a := by
  cases b with
  | false => right; rw [h]; intro; contradiction
  | true => left; rw [h]
```

특히 자연수 `n`과 `m` 사이의 등식 `n = m`에 대해서는 배중률이 타당합니다.

```lean
theorem excluded_middle_nat_eq (n m : Nat) : n = m ∨ n ≠ m := by
  apply restricted_excluded_middle (n = m) (n == m)
  symm; apply beq_eq_true
```

안타깝게도 이 요령은 결정 가능한 명제에만 통합니다.
::::

배중률이 성립하지 않는 논리 체계를 _구성적 논리_라고 합니다. 이런 이름이 붙은 것은 명제를 증명하려면 그 명제에 대한 구성을 제시해야 하기 때문입니다. 예를 들어 `∃ x, p x`는 `x`의 특정한 값을 제시함으로써 증명됩니다.

ZFC 집합론처럼 배중률이 성립하는 논리 체계는 _고전적_이라고 합니다.

고전 논리와 구성적 논리는 둘 다 _일차 논리_의 예입니다. 일차 논리에서 명제는 정해진 몇 가지 연결사(`∧`, `∨`, `¬`, `→`, `↔`)와 양화사(`∀`, `∃`)로 만들어지는데, 양화사가 범위로 삼는 것은 어떤 정의역(자연수, 리스트 등)의 개별 원소들일 뿐이고 명제나 술어 자체는 결코 아닙니다. 고전 일차 논리, 즉 일차 논리에 배중률을 더한 것은 보통 논리학 입문 강의에서 가르치는 논리이며, ZFC 같은 기반의 바탕이 됩니다.

Lean의 논리는 여기서 더 나아갑니다. 명제 자체가 {lean}`Prop` 타입의 Lean 항이므로 명제에 대해 직접 양화할 수 있기 때문입니다. 위의 {lean}`ExcludedMiddle`, 즉 `∀ a : Prop, a ∨ ¬ a`가 바로 그렇게 합니다. 이 명제는 어떤 고정된 정의역의 원소들이 아니라 _모든_ 명제에 대해 양화합니다. 개별 대상뿐 아니라 명제나 술어에 대해서도 양화할 수 있는 논리를 _고차_ 논리라고 합니다. Lean의 논리는 고차 논리이며, 일차 논리는 그 일부분입니다.

Lean은 배중률을 비롯한 고전적 추론 원리들을 `Classical` 라이브러리에서 제공합니다.

```lean (name := em)
#check Classical.em
```

```leanOutput em
Classical.em (p : Prop) : p ∨ ¬p
```

::::full
`Classical`에 있는 고전적 추론 원리는 모두 하나의 공리, 즉 선택 공리에서 유도됩니다. ZFC의 C가 바로 이것입니다.

```lean (name := choice)
#print Classical.choice
```

```leanOutput choice
axiom Classical.choice.{u} : {α : Sort u} → Nonempty α → α
```

```lean (name := a_choice)
#print axioms Classical.em
```

```leanOutput a_choice
'Classical.em' depends on axioms: [propext, Classical.choice, Quot.sound]
```

Lean은 주어진 명제에 {lean}`Classical.em`을 적용하는 {tactic}`by_cases` 택틱도 제공합니다. 이 택틱을 사용해 증명한 정리는 암묵적으로 고전 공리를 사용합니다.

```lean (name := my_em)
theorem em : ∀ a, a ∨ ¬ a := by
  intro a
  by_cases h : a
  /- h : a -/
  · left; exact h
  /- h : ¬ a -/
  · right; exact h

#print axioms em
```

```leanOutput my_em
'em' depends on axioms: [propext, Classical.choice, Quot.sound]
```

다음 예는 배중률을 가정하면 왜 구성적이지 않은 증명이 나올 수 있는지 보여 줍니다.

_주장_: `n ^ m`(`n`의 `m` 거듭제곱)이 유리수가 되는 무리수 `n`과 `m`이 존재한다.

_증명_: `sqrt 2`가 무리수임을 보이는 것은 어렵지 않습니다. 따라서 `sqrt 2 ^ sqrt 2`가 유리수라면 `n = m = sqrt 2`로 잡으면 되므로 증명이 끝납니다. 그렇지 않다면 `sqrt 2 ^ sqrt 2`는 무리수입니다. 이 경우에는 `n = sqrt 2 ^ sqrt 2`, `m = sqrt 2`로 잡으면 됩니다. `n ^ m = sqrt 2 ^ (sqrt 2 * sqrt 2) = sqrt 2 ^ 2 = 2`이기 때문입니다. ∎

여기서 무슨 일이 일어났는지 보이나요? 배중률을 사용해 `sqrt 2 ^ sqrt 2`가 유리수인 경우와 그렇지 않은 경우를 나누어 생각했는데, 실제로 어느 쪽이 성립하는지는 모르는 채였습니다! 그 때문에 증명을 마치고 나서도 그런 `n`과 `m`이 존재한다는 것은 알지만, 그 실제 값이 무엇인지는 확신할 수 없습니다.

구성적 논리는 유용하지만 한계도 있습니다. 고전 논리에서는 쉽게 증명할 수 있지만 구성적 증명은 훨씬 더 복잡한 진술이 많고, 구성적 증명이 아예 없다고 알려진 진술도 있습니다! 다행히 함수 외연성과 마찬가지로 배중률도 Lean의 논리와 양립한다고 알려져 있어서, 공리로 안전하게 추가할 수 있습니다. 하지만 Logical Foundations에서 다루는 결과들은 전부 구성적 논리 안에서 전개할 수 있습니다.

구성적 추론에서 어떤 증명 기법을 피해야 하는지 이해하려면 약간의 연습이 필요하지만, 특히 귀류법은 구성적이지 않은 증명으로 이어지기로 악명이 높습니다. 전형적인 예를 들어 보겠습니다. 어떤 성질 `p`를 가지는, 즉 `p x`를 만족하는 `x`가 존재함을 보이고 싶다고 합시다. 먼저 결론이 거짓이라고, 즉 `¬ ∃ x, p x`라고 가정합니다. 이 전제로부터 `∀ x, ¬ p x`를 유도하는 것은 어렵지 않습니다. 이것이 모순으로 이어진다는 것을 보이는 데 성공하면, `p x`가 성립하는 `x`의 값을 한 번도 제시하지 않고도 존재 증명에 도달하게 됩니다!

구성적 관점에서 볼 때 여기서의 기술적 결함은 `¬ ¬ ∃ x, p x`의 증명을 사용해 `∃ x, p x`를 증명했다고 주장했다는 점입니다. 아래 연습문제 중 하나에서 보이듯이, 임의의 진술에서 이중 부정을 제거하도록 허용하는 것은 배중률을 가정하는 것과 동치입니다.
::::

::::::full
이번에도 Lean의 `Classical` 라이브러리는 이중 부정 제거를 제공하는데, 이는 {lean}`Classical.choice` 공리에 의존합니다.

```lean (name := not_not)
#check Classical.not_not

#print axioms Classical.not_not
```

```leanOutput not_not
Classical.not_not {a : Prop} : ¬¬a ↔ a
```

```leanOutput not_not
'Classical.not_not' depends on axioms: [propext, Classical.choice, Quot.sound]
```

:::::exercise (rating := 3) (name := "excluded_middle_irrefutable")
다음 정리는 _특정한_ 명제 `a`에 대해서라면 결정 가능성 공리(즉, 배중률의 한 인스턴스)를 가정하는 것이 언제나 안전하다는 것을 함의합니다. 왜일까요? 그런 공리의 부정은 모순으로 이어지기 때문입니다. 만약 `¬ (a ∨ ¬ a)`를 증명할 수 있다면, 앞에서 증명한 {lean}`de_morgan_not_or`에 의해 `¬ a ∧ ¬ ¬ a`도 증명할 수 있게 되는데, 이는 모순입니다. 따라서 임의의 특정한 `a`에 대해 `a ∨ ¬ a`를 공리로 추가하는 것은 안전합니다.

```lean
theorem excluded_middle_irrefutable (a : Prop) : ¬ ¬ (a ∨ ¬ a) := by
  solution!
    intro h
    obtain ⟨hna, hnna⟩ := de_morgan_not_or h
    exact hnna hna
```
:::gradeTheorem 3 excluded_middle_irrefutable
:::
:::::

:::::exercise (rating := 3) (name := "not_exists_dist") (level := Advanced)
다음 두 단언이 동치라는 것은 고전 논리의 정리입니다.

```display
¬ ∃ x, ¬ p x
∀ x, p x
```

{lean}`dist_not_exists` 정리는 이 동치의 한쪽 방향을 증명합니다. 흥미롭게도 다른 쪽 방향은 구성적 논리에서 증명할 수 없지만, 여기서는 {tactic}`by_cases`를 사용해 증명할 수 있습니다.

```lean
theorem not_exists_dist (α : Type) (p : α → Prop) :
    (¬ ∃ x : α, ¬ p x) → (∀ x : α, p x) := by
  solution!
    intro h x
    by_cases hx : (p x)
    · exact hx
    · exfalso; apply h; exists x
```
:::gradeTheorem 3 not_exists_dist
:::
:::::

:::::exercise (rating := 5) (name := "classical_axioms") (optional := true)
도전을 좋아하는 분들을 위해, Bertot와 Castéran의 책 Coq'Art(123쪽)에서 가져온 연습문제를 소개합니다. 다음 다섯 가지 진술은 각각 {lean}`ExcludedMiddle`과 더불어 고전 논리를 특징짓는 것으로 볼 수 있습니다. `Classical` 없이는 Lean에서 이들 중 어느 것도 증명할 수 없지만, 이 중 _하나_를 공리로 추가하면 고전 논리로 작업할 수 있습니다.

이를 확인하기 위해 여섯 개의 명제(이 다섯 개와 {lean}`ExcludedMiddle`)가 모두 동치임을 증명하세요.

힌트: 모든 진술 쌍을 하나하나 고려하기보다는, 이들을 모두 잇는 하나의 순환하는 함의 사슬을 증명하세요. {tactic}`by_cases`는 암묵적으로 {lean}`ExcludedMiddle`에 대한 의존성을 끌어들이므로 사용하면 안 됩니다.

:::dev "Jonathan Chan"
If the hint suggests proving the implications in a loop,
why do the solutions not do this?
:::

```lean
def Peirce := ∀ a b : Prop, ((a → b) → a) → a

def NotNot := ∀ a : Prop, ¬ ¬ a → a

def DeMorganNotAndNot := ∀ a b : Prop, ¬ (¬ a ∧ ¬ b) → a ∨ b

def ImpOr := ∀ a b : Prop, (a → b) → (¬ a ∨ b)

def ConsequentiaMirabilis := ∀ a : Prop, (¬ a → a) → a

theorem ImpOr_em : ImpOr → ExcludedMiddle := by
  solution!
    intro h a
    obtain hna | ha := h a a (fun ha => ha)
    · right; exact hna
    · left; exact ha

theorem em_ImpOr : ExcludedMiddle → ImpOr := by
  solution!
    intro h a b hab
    obtain ha | hna := h a
    · right; exact hab ha
    · left; exact hna

theorem em_demorgan : ExcludedMiddle → DeMorganNotAndNot := by
  solution!
    intro h a b hnn
    obtain ha | hna := h a
    · left; exact ha
    · obtain hb | hnb := h b
      · right; exact hb
      · exfalso; exact hnn ⟨hna, hnb⟩

theorem demorgan_em : DeMorganNotAndNot → ExcludedMiddle := by
  solution!
    intro h a
    apply h a (¬ a)
    intro ⟨hna, hnna⟩
    exact hnna hna

theorem em_not_not : ExcludedMiddle → NotNot := by
  solution!
    intro h a hnna
    obtain ha | hna := h a
    · exact ha
    · exfalso; exact hnna hna

theorem not_not_em' : NotNot → ExcludedMiddle := by
  solution!
    intro h a; exact h _ (excluded_middle_irrefutable a)

theorem em_cm : ExcludedMiddle → ConsequentiaMirabilis := by
  solution!
    intro h a hnaa
    obtain ha | hna := h a
    · exact ha
    · exact (hnaa hna)

theorem cm_em : ConsequentiaMirabilis → ExcludedMiddle := by
  solution!
    intro hc a; apply hc
    intro h; right
    intro ha; apply h
    left; exact ha

theorem cm_not_not : ConsequentiaMirabilis → NotNot := by
  solution!
    intro h a hnna; apply h
    intro hna; exfalso; exact hnna hna

theorem not_not_cm : NotNot → ConsequentiaMirabilis := by
  solution!
    intro h a hnaa; apply h
    intro hna; exact hna (hnaa hna)

theorem cm_peirce : ConsequentiaMirabilis → Peirce := by
  solution!
    intro h a b haba; apply h
    intro hna; apply haba
    intro ha; contradiction

theorem peirce_cm : Peirce → ConsequentiaMirabilis := by
  solution!
    intro h a; exact h a False
```

:::::

::::::

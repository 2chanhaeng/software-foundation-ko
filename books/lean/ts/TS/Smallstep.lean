import SFLMeta

import LF.CustomTactics
import TS.Slang
import TS.AttributeDecls

open Verso.Genre Manual
open SFLMeta

#doc (Manual) "Smallstep: 작은 걸음 연산 의미론" =>
%%%
tag := "Smallstep"
htmlSplit := .never
file := some "Smallstep"
%%%

:::dev "Michael Hicks (mwhicks1)"
This chapter adapts Smallstep to follow Slang, the initial part
of Imp, on just Aexp and Bexp (without variables). This means that parts
of this chapter had to adjust: Concurrent Imp is dropped in favor of Nondeterministic
Aexp, and the stack machine is simplified to just Aexps without variables.
:::

:::dev BeforeNextRelease
In this and later chapters, we are not very consistent about
   presenting computation rules first and congruence rules after...
:::

:::instructors
This chapter is meaty, but quite short — probably too short
   for a whole week of class (though long enough that it will probably spill
   into part of a second 80-minute lecture).  Some of the material from
   Types (maybe even the whole thing) can be included in the same week (and
   perhaps the same homework assignment).

We've tried to be consistent about terminology here and in
   following chapters:
     - "steps" for the single-step relation;
     - "reduces", "executes", or "normalizes" for multi-step;
     - "evaluates" for big-step.
   One caveat for lecturers: the intuition of "abstract virtual machines" is
   fine but doesn't work well if you overdo it.  For example, real VMs don't
   generally spin off other VMs recursively, as our smallstep rules do!
:::

:::dev
HIDE: Sometime in the early 2010s, we did some mining past exams for
   exercises...
   - Loris: No interesting exercise in Finals of 2007-2009-2010-2011.
     Nothing in second midterms except for 2011.
   - 2011 midterm proposes the following exercise: give the small step
     relation of FLIP X (alternatively HAVOC, ANYTHING).  We could then ask
     to extend the proof of equivalence of big step vs small step (personally
     don't like it too much).
   - Maybe we can ask how they would adapt the definition of Hoare triple to
     small step (maybe in the exam).

HIDE: BCP: I also have a bunch of slides from earlier offerings of CIS500
   that might be good additions to the TERSE notes.

HIDE: Possible major restructuring: This chapter might better be postponed
   to later in the course.  A big-step presentation of STLC (and maybe even
   some of the extensions like subtyping?) could come first.  However, this
   would invite a much bigger change, where *all* the variants of STLC (with
   refs, with subtyping, ...) are done in big-step style.  This requires more
   thought...

HIDE: Wonder whether it would be interesting to show them how to make a
   correspondence with a "real abstract machine" at a lower level...?  There's
   a start at an exercise along these lines below.
:::

# 큰 걸음 평가와 작은 걸음 평가

::::full
{ref "Slang"}[Slang]에서 본 평가기들은 "큰 걸음" 스타일로 정식화되어 있었습니다. 즉, 주어진 식이 최종 값으로 어떻게 평가되는지를 "한 번의 큰 걸음으로 한꺼번에" 명시합니다.

```
2 + 2 + 3 * 4 ⇓ 16
```

이 스타일은 많은 용도에 간단하고 자연스럽습니다. 실제로 이 스타일을 널리 알린 Gilles Kahn은 이를 _자연 의미론_이라고 불렀습니다. 하지만 이 스타일이 잘 다루지 못하는 것들도 있습니다. 특히 _동시성_ 프로그래밍 언어에 대해 이야기할 편리한 방법을 주지 못합니다. 그런 언어에서 프로그램의 의미론, 즉 프로그램이 어떻게 동작하는지의 본질에는 어떤 입력 상태가 어떤 출력 상태로 대응되는지뿐 아니라 그 과정에서 거쳐 가는 중간 상태들도 포함됩니다. 동시에 실행되는 코드가 이 중간 상태들을 관측할 수도 있으므로 이 점은 매우 중요합니다.

큰 걸음 스타일의 또 다른 단점은 좀 더 기술적인 것이지만, 많은 상황에서 그에 못지않게 치명적입니다. 값이 숫자일 _수도_ 있고 숫자의 리스트일 _수도_ 있는 식 언어의 변형을 정의하고 싶다고 해 봅시다. 이렇게 확장한 언어의 구문에서는 `2 + nil` 같은 이상한 식을 쓸 수 있게 되고, 그러면 산술식의 의미론은 이런 식이 어떻게 동작하는지에 대해 무언가를 말해야 합니다. 한 가지 방법은 리스트를 숫자로 보는 어떤 방식을 정해서 모든 산술식이 어떤 숫자로 평가된다는 관례를 유지하는 것입니다. 예를 들어 숫자가 와야 하는 문맥에 리스트가 나타나면 그 리스트를 `0`으로 해석한다고 정할 수 있습니다. 하지만 이것은 좀 억지스러운 땜질입니다.

훨씬 더 자연스러운 접근법은 그냥 식 `2 + nil`의 동작이 _정의되지 않는다_고, 즉 그 식은 어떤 결과로도 평가되지 않는다고 말하는 것입니다. 그리고 이렇게 하기는 쉽습니다. `aeval`과 `beval`을 함수가 아니라 귀납적 명제로 정식화하기만 하면, 이들을 전함수가 아닌 부분 함수로 만들 수 있습니다.

그런데 이제, 루프가 있는 완전한 프로그래밍 언어로 넘어가면 중요해질 미묘한 문제에 부딪힙니다. 그런 언어에서 프로그램이 결과를 내지 못하는 데에는 _서로 전혀 다른 두 가지 이유_가 있을 수 있습니다. 실행이 무한 루프에 빠지기 때문일 수도 있고, 프로그램이 어느 시점에 숫자를 리스트에 더하는 것처럼 말이 안 되는 연산을 하려고 해서 어떤 평가 규칙도 적용할 수 없기 때문일 수도 있습니다.

이 두 결과, 즉 종료하지 않는 것과 잘못된 구성에서 막히는 것은 혼동해서는 안 됩니다. 특히 우리는 첫 번째는 _허용_하고 싶지만(무한 루프의 가능성을 허용하는 것은 일반적인 루프 구문으로 프로그래밍하는 편리함에 대한 대가이므로), 두 번째(이것은 그냥 잘못된 것입니다)는 예를 들어 언어에 일종의 _타입 검사_를 추가해서 _막고_ 싶습니다. 실제로 이것은 _타입_을 다루는 다음 장의 주요 주제가 될 것입니다. 그 첫걸음으로, 종료하지 않는 것과 잘못된 "막힌 상태"를 구별할 수 있게 해 주는 의미론 표현 방법이 필요합니다.

이처럼 여러 이유로, 프로그램의 동작을 정의하고 추론하는 더 세밀한 방법이 있으면 좋겠습니다. 이것이 이번 장의 주제입니다. 우리의 목표는 "큰 걸음" `Eval` 관계를, 주어진 프로그램에 대해 계산의 원자적인 단계들이 어떻게 수행되는지를 명시하는 "작은 걸음" 관계로 바꾸는 것입니다. _작은 걸음_ 스타일에서는 계산을 한 단계 수행해서 식을 더 단순한 꼴로 "축약"하는 방법을 보여 줍니다.

```
2 + 2 + 3 * 4
⟶ 2 + 2 + 12
⟶ 4 + 12
⟶ 16
```
::::

::::terse
Our semantics for expressions is written in the so-called "big-step" style.
Evaluation rules take an expression to a final answer "all in one step":

```
2 + 2 + 3 * 4 ⇓ 16
```

But big-step semantics makes it hard to talk about what happens _along the
way_.

_Small-step_ style: alternatively, we can show how to "reduce" an expression
to a simpler form by performing a single step of computation:

```
2 + 2 + 3 * 4
⟶ 2 + 2 + 12
⟶ 4 + 12
⟶ 16
```

Advantages of the small-step style include:

  - Finer-grained "abstract machine", closer to real implementations.
  - Extends smoothly to concurrent languages and languages with other sorts
    of _computational effects_.
  - Separates _divergence_ (nontermination) from _stuckness_ (run-time
    error).
::::

# 장난감 언어

::::full
논의에 드는 지면을 아끼기 위해, 상수와 덧셈만 있는 아주 단순한 언어부터 시작해 봅시다. (간결하게 하려고 생성자 이름으로 한 글자짜리 `c`와 `p`(Constant와 Plus의 머리글자)를 씁니다.) 같은 기법은 더 풍부한 언어로도 그대로 확장됩니다.
::::

```lean
inductive Tm where
  | c (n : Nat)          -- 상수
  | p (t₁ t₂ : Tm)       -- 덧셈
```

함수로 작성한 표준적인 큰 걸음 평가기입니다.

```lean
def evalF (t : Tm) : Nat :=
  match t with
  | .c n => n
  | .p t₁ t₂ => evalF t₁ + evalF t₂
```

다음은 똑같은 스타일로 작성했지만 귀납적으로 정의된 관계로 정식화한 같은 평가기입니다. "`t`가 `n`으로 평가된다"를 나타내는 표기법으로 `t ⇓ n`을 씁니다.

이 표기법은 아래의 `notation` 명령으로 선언합니다. 이 명령은 함께 정의하는 `Eval` 관계를 위한 중위 구문으로 `⇓`를 도입하며, 이 연산자가 얼마나 강하게 결합하는지를 나타내는 우선순위도 함께 지정합니다. 이것은 관계에 이름을 붙이는 가벼운 방법입니다. 뒤의 장들에서는 연산자 하나가 아니라 대상 언어 전체에 문법이 필요해지므로, 대신 `declare_syntax_cat`을 씁니다.

```display +centered
    -------                (const)
    c n ⇓ n

     t₁ ⇓ n₁
     t₂ ⇓ n₂
-----------------          (plus)
p t₁ t₂ ⇓ n₁ + n₂
```

```lean
inductive Eval : Tm → Nat → Prop where
  | const (n : Nat) : Eval (.c n) n
  | plus (t₁ t₂ : Tm) (n₁ n₂ : Nat)
      (h₁ : Eval t₁ n₁) (h₂ : Eval t₂ n₂) :
      Eval (.p t₁ t₂) (n₁ + n₂)

notation:50 t " ⇓ " n => Eval t n
```

::::full
이제 이에 대응하는 _작은 걸음_ 관계를 보겠습니다. 이 관계는 `t ⟶ t'`으로 씁니다.

```display +centered
-----------------------------   (plus)
p (c n₁) (c n₂) ⟶ c (n₁ + n₂)

             t₁ ⟶ t₁'
        ------------------      (plusLeft)
        p t₁ t₂ ⟶ p t₁' t₂

             t₂ ⟶ t₂'
    --------------------------  (plusRight)
    p (c n₁) t₂ ⟶ p (c n₁) t₂'
```
::::

```lean
namespace SimpleArith1

inductive Step : Tm → Tm → Prop where
  | plus (n₁ n₂ : Nat) :
      Step (.p (.c n₁) (.c n₂)) (.c (n₁ + n₂))
  | plusLeft (t₁ t₁' t₂ : Tm)
      (h : Step t₁ t₁') :
      Step (.p t₁ t₂) (.p t₁' t₂)
  | plusRight (n₁ : Nat) (t₂ t₂' : Tm)
      (h : Step t₂ t₂') :
      Step (.p (.c n₁) t₂) (.p (.c n₁) t₂')

scoped notation:40 t:41 " ⟶ " t':41 => Step t t'
```

::::full
눈여겨볼 점은 다음과 같습니다.

  - 우리는 `p` 노드 하나만 그 값으로 바뀌는 단일 축약 단계를 정의하고 있습니다.

  - 각 단계는 준비가 된(두 피연산자가 모두 상수인) _가장 왼쪽_ `p` 노드를 찾아 그 자리에서 재작성합니다. 첫 번째 규칙은 이 `p` 노드 자체를 어떻게 재작성하는지 알려 주고, 나머지 두 규칙은 그 노드를 어떻게 찾는지 알려 줍니다.

  - 상수일 뿐인 항은 한 단계 진행할 수 없습니다.
::::

:::terse
Notice: each step reduces the _leftmost_ `p` node that is ready to go — the first rule tells how
to rewrite it, the second and third tell where to find it — and constants do not step to anything.
:::

잠시 멈추고 단계 관계로 추론하는 예를 몇 가지 확인해 봅시다.

`t₁`이 한 단계 진행해 `t₁'`이 될 수 있으면, `p t₁ t₂`는 한 단계 진행해 `p t₁' t₂`가 됩니다.

```lean
example :
    (.p
      (.p (.c 1) (.c 3))
      (.p (.c 2) (.c 4))) ⟶
    (.p
      (.c 4)
      (.p (.c 2) (.c 4))) := by
  apply Step.plusLeft; apply Step.plus
```

::::::full
:::::exercise (rating := 1) (name := "test_step_2")
덧셈의 오른쪽은 왼쪽이 값이 된 뒤에야 한 단계 진행할 수 있습니다.

```lean
theorem test_step_2 :
    (.p
      (.c 0)
      (.p
        (.c 2)
        (.p
          (.c 1)
          (.c 3))))
      ⟶
    (.p
      (.c 0)
      (.p
        (.c 2)
        (.c 4))) := by
  solution!
    apply Step.plusRight; apply Step.plusRight; apply Step.plus
```

:::gradeTheorem 1 test_step_2
:::
:::::

::::::

::::quiz
다음 항은 한 단계 진행해 무엇이 됩니까?

```
.p
  (.p
    (.c 1)
    (.c 2))
  (.p
    (.c 1)
    (.c 2))
```

(A) `.c 6`
(B) `.p (.c 3) (.p (.c 1) (.c 2))`
(C) `.p (.p (.c 1) (.c 2)) (.c 3)`
(D) `.p (.c 3) (.c 3)`
(E) 위의 어느 것도 아님
::::

:::quizSolution
(B) `.p (.c 3) (.p (.c 1) (.c 2))`
:::

::::quiz
이 항은 어떻습니까?

```
.c 1
```

(A) `.c 1`
(B) `.p (.c 0) (.c 1)`
(C) 위의 어느 것도 아님
::::

:::quizSolution
(C) 위의 어느 것도 아님
:::

```lean
end SimpleArith1
```

# 관계

::::full
이제부터 여러 가지 단일 단계 관계를 다룰 것이므로, 조금 일반화해서 관계 일반에 대한 정의와 정리를 몇 가지 진술해 두면 도움이 됩니다. (_Logical Foundations_의 선택 장인 `Rel`에서 이런 개념 몇 가지를 좀 더 자세히 전개합니다. 여기서의 설명이 너무 간략하게 느껴진다면 그 장을 복습해 보는 것도 좋습니다.)

타입 `α` 위의 _이항 관계_는 `α`의 원소 두 개를 매개변수로 하는 명제들의 모임, 즉 `α`의 원소 쌍에 대한 명제입니다. 타입 `α` 위의 이항 관계의 타입은 `α → α → Prop`입니다.
::::

:::terse
The step relation `⟶` is an example of a binary relation on `Tm`.
:::

:::dev "Michael Hicks (mwhicks1)" BeforeNextRelease
Should we be getting this (and `Deterministic`, `Multi`, etc.
   if appropriate) from the Lean standard library? If not, should we match the
   concepts in CSLib, if they exists there?
:::

:::dev "Roger Burtonpatel (rogerburtonpatel)" BeforeNextRelease
@mwhicks1 I looked into this and there is some existing infra, but not much. Mathlib/CSlib have a few
items (determinism though Relator.RightUnique), but using their transitive closures actually puts a
step AFTER the multistep, which would change all the inductions.
We could certainly use a few of the notations for stepping, and change `IsNormalForm` to their
`Normal`.

I would say put both of these comments in a larger maybe-TODO and delete them for now.
:::

```lean
def Relation (α : Type) := α → α → Prop
```

:::full
이 장에서 다룰 그런 관계의 주요 예는 단일 단계 축약 관계 `⟶`와, 아래에서 정의할 그 다단계 변형 `⟶*`입니다. 하지만 다른 예도 많습니다. 예를 들어 숫자에 대한 "같다", "작다", "작거나 같다", "제곱이다" 관계와 리스트 및 문자열에 대한 "접두사이다" 관계가 있습니다.
:::

관계가 가질 수 있는 간단한 성질 하나는 _결정적_이라는 것입니다. Slang의 큰 걸음 평가와 마찬가지로, 각 원소가 많아야 하나의 원소와 관계를 맺는다는 뜻입니다.

_정리_: 각 `t`에 대해, `t`가 한 단계 진행해 `t'`이 되는 `t'`은 많아야 하나입니다. 이 정리는 첫 번째 단계의 유도에 대한 귀납법으로 증명합니다.

_증명 개요_: `x`가 한 단계 진행해 `y₁`도 되고 `y₂`도 된다면 `y₁`과 `y₂`가 같음을 `x ⟶ y₁`의 유도에 대한 귀납법으로 보입니다. 이 유도에서 마지막으로 쓰인 규칙과, 주어진 `x ⟶ y₂`의 유도에서 마지막으로 쓰인 규칙에 따라 따져 봐야 할 경우가 여러 가지 있습니다.

  - 둘 다 `plus`이면 결과는 바로 나옵니다.
  - 두 유도가 모두 `plusLeft`로 끝나거나 모두 `plusRight`로 끝나는 경우는 귀납 가설로부터 따라 나옵니다.
  - 하나는 `plus`이고 다른 하나는 `plusLeft`나 `plusRight`인 경우는 일어날 수 없습니다. 그렇다면 `x`가 `p t₁ t₂` 꼴이면서 (`plus`에 의해) `t₁`과 `t₂`가 모두 상수이고, _동시에_ `t₁`이나 `t₂` 중 하나가 `p _` 꼴이어야 하기 때문입니다.
  - 마찬가지로 하나는 `plusLeft`이고 다른 하나는 `plusRight`인 경우도 일어날 수 없습니다. 그렇다면 `x`가 `p t₁ t₂` 꼴이면서 `t₁`이 `p t₁₁ t₁₂` 꼴이기도 하고 `c n` 꼴이기도 해야 하기 때문입니다.

형식적으로는 다음과 같습니다.

```lean
def Deterministic {α : Type} (R : Relation α) : Prop :=
  ∀ x y₁ y₂ : α, R x y₁ → R x y₂ → y₁ = y₂

namespace SimpleArith2

theorem step_deterministic : Deterministic SimpleArith1.Step := by
  intro x y₁ y₂ h₁
  induction h₁ generalizing y₂ with
  | plus n₁ n₂ =>
      intro h₂
      cases h₂ <;> try contradiction
      rfl
  | plusLeft t₁ t₁' t₂ hs ih =>
      intro h₂
      cases h₂ <;> try contradiction
      case plusLeft.plusLeft h => rw [ih _ h]
  | plusRight n₁ t₂ t₂' hs ih =>
      intro h₂
      cases h₂ <;> try contradiction
      case plusRight.plusRight h => rw [ih _ h]

end SimpleArith2
```

## 값

::::full
다음으로, 단일 단계 축약의 정의를 "값"을 이용해 진술하도록 살짝 다시 정식화해 두면 유용합니다.

`⟶` 관계를 _추상 기계_를 정의하는 것으로 생각하면 도움이 될 수 있습니다.

  - 어느 순간이든 기계의 _상태_는 항 하나입니다.
  - 기계의 _단계_는 계산의 원자적 단위이며, 여기서는 "덧셈" 연산 한 번입니다.
  - 기계의 _정지 상태_는 더 이상 할 계산이 없는 상태입니다.

그러면 항 `t`를 다음과 같이 _실행_할 수 있습니다.

  - `t`를 기계의 시작 상태로 삼습니다.
  - `⟶` 관계를 반복해서 사용해, `t`에서 시작하여 각 상태가 한 단계 진행해 다음 상태가 되는 기계 상태의 열을 찾습니다.
  - 더 이상 축약할 수 없게 되면, 기계의 최종 상태를 실행 결과로 "읽어 냅니다".

직관적으로 볼 때, 이 기계의 최종 상태는 항상 어떤 `n`에 대해 `c n` 꼴인 항임이 분명합니다. 이런 항을 _값_이라고 부릅니다.
::::

:::terse
Final states of our machine are terms of the form `c n`.  We call such terms _values_.
:::

```lean
inductive IsValue : Tm → Prop where
  | const (n : Nat) : IsValue (.c n)
```

::::full
값이라는 개념을 도입했으니, 이를 `⟶` 관계의 정의에 사용해 `plusRight` 규칙을 조금 더 우아하게 쓸 수 있습니다.

```display +centered
-----------------------------  (plus)
p (c n₁) (c n₂) ⟶ c (n₁ + n₂)

             t₁ ⟶ t₁'
        ------------------     (plusLeft)
        p t₁ t₂ ⟶ p t₁' t₂

            IsValue v₁
             t₂ ⟶ t₂'
        ------------------     (plusRight)
        p v₁ t₂ ⟶ p v₁ t₂'
```

이번에도 비형식적 표현에서는 변수 이름이 중요한 정보를 담고 있습니다. 관례에 따라 `v₁`은 값만을 범위로 하고, `t₁`과 `t₂`는 임의의 항을 범위로 합니다.

(이 관례를 따른다면 명시적인 `IsValue` 가설은 중복이라고 볼 수도 있습니다. 비형식적 규칙을 Lean으로 옮길 때 이 가설을 어디에 추가해야 하는지 이름 짓기 관례가 알려 주기 때문입니다. 당분간은 비형식적 규칙과 Lean 규칙이 밀접하게 대응하도록 이 가설을 남겨 두겠지만, 나중에는 간결함을 위해 비형식적 규칙에서는 생략하겠습니다.)
::::

형식적인 규칙은 다음과 같습니다.

```lean
inductive Step : Tm → Tm → Prop where
  | plus (n₁ n₂ : Nat) :
      Step (.p (.c n₁) (.c n₂)) (.c (n₁ + n₂))
  | plusLeft (t₁ t₁' t₂ : Tm)
      (h : Step t₁ t₁') :
      Step (.p t₁ t₂) (.p t₁' t₂)
  | plusRight (v₁ t₂ t₂' : Tm)
      (hv : IsValue v₁)
      (h : Step t₂ t₂') :
      Step (.p v₁ t₂) (.p v₁ t₂')

notation:40 t:41 " ⟶ " t':41 => Step t t'
```

::::::full
:::::exercise (rating := 3) (name := "redo_determinism")
이렇게 바꾼 것이 제대로 되었는지 확인하는 차원에서 결정성을 다시 검증해 봅시다. 비형식적 증명은 다음과 같습니다.

_증명 개요_: `x`가 한 단계 진행해 `y₁`도 되고 `y₂`도 된다면 `y₁`과 `y₂`가 같음을 보여야 합니다. `x ⟶ y₁`과 `x ⟶ y₂`의 유도에서 마지막으로 쓰인 규칙들을 생각해 봅시다.

  - 둘 다 `plus`이면 결과는 바로 나옵니다.
  - 두 유도가 모두 `plusLeft`로 끝나거나 모두 `plusRight`로 끝나는 경우는 귀납 가설로부터 따라 나옵니다.
  - 하나는 `plus`이고 다른 하나는 `plusLeft`나 `plusRight`인 경우는 일어날 수 없습니다. 그렇다면 `x`가 `p t₁ t₂` 꼴이면서 (`plus`에 의해) `t₁`과 `t₂`가 모두 상수이고, _동시에_ `t₁`이나 `t₂` 중 하나가 `p _` 꼴이어야 하기 때문입니다.
  - 마찬가지로 하나는 `plusLeft`이고 다른 하나는 `plusRight`인 경우도 일어날 수 없습니다. 그렇다면 `x`가 `p t₁ t₂` 꼴이면서 `t₁`이 `p t₁₁ t₁₂` 꼴인 동시에 값(따라서 `c n` 꼴)이어야 하기 때문입니다.

이 증명의 대부분은 앞의 증명과 같습니다. 하지만 이 연습문제에서 최대한 많은 것을 얻으려면 형식적 증명을 처음부터 직접 써 보고, 막혔을 때만 앞의 증명을 참고하세요. 이번에는 일어날 수 없는 교차 경우들을 처리할 때 `IsValue`인 항(즉 `c n`)은 한 단계 진행할 수 없다는 사실도 함께 씁니다.

```lean
theorem step_deterministic : Deterministic Step := by
  solution!
    intro x y₁ y₂ h₁
    induction h₁ generalizing y₂ with
    | plus n₁ n₂ =>
        intro h₂; cases h₂ with try contradiction
        | plus => rfl
    | plusLeft t₁ t₁' t₂ hs ih =>
        intro h₂; cases h₂ with try contradiction
        | plusLeft _ _ _ hs₂ => rw [ih _ hs₂]
        | plusRight _ _ _ hv hs₂ => cases hv; cases hs
    | plusRight v₁ t₂ t₂' hv hs ih =>
        intro h₂; cases h₂ with try contradiction
        | plusLeft _ _ _ hs₂ => cases hv; cases hs₂
        | plusRight _ _ _ _ hs₂ => rw [ih _ hs₂]
```

:::gradeTheorem 3 step_deterministic
:::
:::::

::::::

## 강한 진행과 정규형

::::full
이 장난감 언어의 단일 단계 축약 정의는 꽤 단순하지만, 더 큰 언어라면 규칙 하나를 빠뜨려서 어떤 항이 값으로 완전히 축약되지 않았는데도 한 단계 진행할 수 없는 상황을 실수로 만들기 쉽습니다. 다음 정리는 우리가 여기서는 실제로 그런 실수를 하지 않았음을 보여 줍니다.

_정리_ (_강한 진행_): `t`가 항이면, `t`가 값이거나 `t ⟶ t'`인 항 `t'`이 존재합니다.

_증명_: `t`에 대한 귀납법으로 증명합니다.

  - `t = c n`이라고 합시다. 그러면 `t`는 값입니다.
  - `t = p t₁ t₂`라고 합시다. (귀납 가설에 의해) `t₁`은 값이거나 어떤 `t₁'`으로 한 단계 진행할 수 있고, `t₂`도 값이거나 어떤 `t₂'`으로 한 단계 진행할 수 있습니다. `p t₁ t₂`가 값이거나 어떤 `t'`으로 한 단계 진행함을 보여야 합니다.

    - `t₁`과 `t₂`가 모두 값이면, `plus`에 의해 `t`는 한 단계 진행할 수 있습니다.
    - `t₁`이 값이고 `t₂`가 한 단계 진행할 수 있으면, `plusRight`에 의해 `t`도 한 단계 진행할 수 있습니다.
    - `t₁`이 한 단계 진행할 수 있으면, `plusLeft`에 의해 `t`도 한 단계 진행할 수 있습니다.

형식적으로는 다음과 같습니다.
::::

```lean
theorem strong_progress (t : Tm) : IsValue t ∨ ∃ t', t ⟶ t' := by
  induction t with
  | c n => left; constructor
  | p t₁ t₂ ih₁ ih₂ =>
      right
      cases ih₁ with
      | inl hv₁ =>
          cases ih₂ with
          | inl hv₂ =>
              cases hv₁ with
              | const n₁ =>
                  cases hv₂ with
                  | const n₂ =>
                      exists .c (n₁ + n₂)
                      apply Step.plus
          | inr h₂ =>
              obtain ⟨t₂', ht₂⟩ := h₂
              exists .p t₁ t₂'
              apply Step.plusRight
              · exact hv₁
              · exact ht₂
      | inr h₁ =>
          obtain ⟨t₁', ht₁⟩ := h₁
          exists .p t₁' t₂
          apply Step.plusLeft
          exact ht₁
```

::::full
이 중요한 성질을 _강한 진행_(strong progress)이라고 부릅니다. 모든 항이 값이거나, 다른 어떤 항으로 한 단계 진행하여 "앞으로 나아갈(진행할)" 수 있기 때문입니다. ("강한"이라는 수식어는 뒤의 장들에서 보게 될, 그냥 _진행_(progress)이라고 부르는 더 정제된 버전과 구별하기 위한 것입니다.)

"진행한다"는 개념을 확장하면 이 언어의 값에 대해 흥미로운 사실을 알 수 있습니다. 값은 바로 이런 의미에서 진행하지 _않는_ 항들입니다. "진행할 수 없는 항"에 이름을 붙여 봅시다. 이런 항을 _정규형_(normal form)이라고 부르겠습니다.
::::

```lean
def IsNormalForm {α : Type} (R : Relation α) (t : α) : Prop :=
  ¬ ∃ t', R t t'
```

::::full
이 정의는 지금 우리가 관심을 두는 항 위의 특정한 단일 단계 축약 관계만이 아니라, 임의의 타입 `α` 위의 _임의의_ 관계 `R`에 대해 정규형이란 무엇인지를 명시한다는 점에 유의하세요. 이 과정의 뒷부분에서 다른 관계에 대해 이야기할 때도 같은 용어를 다시 쓸 것입니다.
::::

이 용어를 사용해 강한 진행 정리에서 관찰한 것을 일반화할 수 있습니다. 이 언어에서는(일반적으로 꼭 그런 것은 아니지만) 정규형과 값이 실제로 같은 것입니다.

```lean
theorem value_is_nf (v : Tm)
    (h : IsValue v) : IsNormalForm Step v := by
  intro hc
  obtain ⟨t', ht⟩ := hc
  cases h with
  | const n => cases ht

theorem nf_is_value (t : Tm)
    (h : IsNormalForm Step t) : IsValue t := by
  cases strong_progress t with
  | inl hv => exact hv
  | inr hstep => contradiction

theorem nf_same_as_value (t : Tm) :
    IsNormalForm Step t ↔ IsValue t := by
  constructor
  · apply nf_is_value
  · apply value_is_nf
```

이것이 왜 흥미로울까요? `IsValue`는 _구문적_ 개념, 즉 항이 쓰인 모양을 보고 정의되는 개념인 반면, `IsNormalForm`은 _의미론적_ 개념, 즉 항이 어떻게 한 단계 진행하는지를 보고 정의되는 개념이기 때문입니다.

이 두 개념이 같은 항들의 집합을 특징짓는다는 것은 결코 당연하지 않습니다!

실제로 정의를 (잘못) 써서 두 개념이 일치하지 _않게_ 만들기는 쉬웠을 것입니다.

예를 들어 `IsValue`를 정의할 때 축약이 끝나지 않은 항 일부까지 포함되도록 정의할 수도 있습니다. (아래의 연습문제 `value_not_same_as_normal_form1`과 그 뒤의 연습문제들을 풀지 않더라도, 그런 항의 예를 하나는 떠올릴 수 있어야 합니다.)

```lean
namespace Temp1

inductive IsValue : Tm → Prop where
  | const (n : Nat) : IsValue (.c n)
  | funny (t₁ : Tm) (n : Nat) : IsValue (.p t₁ (.c n))     -- <---

inductive Step : Tm → Tm → Prop where
  | plus (n₁ n₂ : Nat) : Step (.p (.c n₁) (.c n₂)) (.c (n₁ + n₂))
  | plusLeft (t₁ t₁' t₂ : Tm)
      (h : Step t₁ t₁') :
      Step (.p t₁ t₂) (.p t₁' t₂)
  | plusRight (v₁ t₂ t₂' : Tm)
      (hv : IsValue v₁)
      (h : Step t₂ t₂') :
      Step (.p v₁ t₂) (.p v₁ t₂')
```

::::quiz
이 잘못된 `IsValue` 정의를 쓰면, 다음 항은 0번 이상의 단계를 거쳐 서로 다른 몇 개의 값으로 축약됩니까?

```
.p (.p (.c 1) (.c 2)) (.c 3)
```

:::quizSolution
```
세 개:  `.p (.p (.c 1) (.c 2)) (.c 3)` 자체가 값이고,
`.p (.c 3) (.c 3)`도 값이고, `.c 6`도 값입니다.
```
:::
::::

::::hide
```lean
theorem testval1 : IsValue (.p (.p (.c 1) (.c 2)) (.c 3)) := by
  exact .funny _ 3
theorem testval2 :
    Step (.p (.p (.c 1) (.c 2)) (.c 3)) (.p (.c 3) (.c 3))
      ∧ IsValue (.p (.c 3) (.c 3)) := by
  constructor
  · apply Step.plusLeft
    apply Step.plus
  · apply IsValue.funny
theorem testval3 :
    Step (.p (.c 3) (.c 3)) (.c 6) ∧ IsValue (.c 6) := by
  constructor
  · apply Step.plus
  · apply IsValue.const
```
::::

::::quiz
다음 항은 `Step`에 의해 (한 단계 만에) 서로 다른 몇 개의 항으로 진행합니까?

```
.p (.p (.c 1) (.c 2)) (.p (.c 3) (.c 4))
```

:::quizSolution
```
두 개: `plusLeft`에 의한 `.p (.c 3) (.p (.c 3) (.c 4))`와
`plusRight`에 의한 `.p (.p (.c 1) (.c 2)) (.c 7)`입니다.
```
:::
::::

:::::exercise (rating := 3) (name := "value_not_same_as_normal_form1") (optional := true) (checkVisibility := false)
```lean
theorem value_not_same_as_normal_form :
    ∃ v, IsValue v ∧ ¬ IsNormalForm Step v := by
  exists .p (.c 0) (.c 0)
  constructor
  · apply IsValue.funny
  · solution!
      intro h
      apply h
      exists .c (0 + 0)
      apply Step.plus
```
:::::

```lean
end Temp1
```

:::::exercise (rating := 2) (name := "value_not_same_as_normal_form2") (optional := true) (checkVisibility := false)
또는 (역시 잘못된 방식으로) `Step`을 정의할 때 값으로 지정된 것이 더 축약될 수 있게 정의할 수도 있습니다. 이 경우에도 값과 정규형이 같다는 성질을 잃게 됩니다.

```lean
namespace Temp2

inductive IsValue : Tm → Prop where
  | const (n : Nat) : IsValue (.c n)               -- 원래 정의

inductive Step : Tm → Tm → Prop where
  | funny (n : Nat) : Step (.c n) (.p (.c n) (.c 0))     -- <--- NEW
  | plus (n₁ n₂ : Nat) : Step (.p (.c n₁) (.c n₂)) (.c (n₁ + n₂))
  | plusLeft (t₁ t₁' t₂ : Tm)
      (h : Step t₁ t₁') :
      Step (.p t₁ t₂) (.p t₁' t₂)
  | plusRight (v₁ t₂ t₂' : Tm)
      (hv : IsValue v₁)
      (h : Step t₂ t₂') :
      Step (.p v₁ t₂) (.p v₁ t₂')
```

::::quiz
이 정의에서 다음 항은 (정확히 한 단계 만에) 서로 다른 몇 개의 항으로 진행합니까?

```
.p (.c 1) (.c 3)
```

:::quizSolution
```
세 개: `plus`로는 `.c 4`가, `funny`와 함께 쓴 `plusLeft`로는
`.p (.p (.c 1) (.c 0)) (.c 3)`이, `funny`와 함께 쓴 `plusRight`로는
`.p (.c 1) (.p (.c 3) (.c 0))`이 나옵니다.
```
:::
::::

```lean
theorem value_not_same_as_normal_form :
    ∃ v, IsValue v ∧ ¬ IsNormalForm Step v := by
  exists .c 5
  constructor
  · apply IsValue.const
  · solution!
      intro h
      apply h
      exists .p (.c 5) (.c 0)
      apply Step.funny

end Temp2
```
:::::

:::::exercise (rating := 3) (name := "value_not_same_as_normal_form3") (optional := true) (checkVisibility := false)
마지막으로, 값이 _아닌데도_ 한 단계 진행할 수 _없는_ 항이 생기도록 `IsValue`와 `Step`을 정의할 수도 있습니다. 이런 항을 _막혔다_(stuck)고 합니다. 여기서는 의미론의 실수 때문에 이런 일이 생기지만, 올바른 언어 정의에서도 일부 항이 막히도록 허용하는 것이 합리적인 상황도 보게 될 것입니다. (아래에 `plusRight`가 빠져 있음에 유의하세요.)

```lean
namespace Temp3

inductive IsValue : Tm → Prop where
  | const (n : Nat) : IsValue (.c n)

inductive Step : Tm → Tm → Prop where
  | plus (n₁ n₂ : Nat) : Step (.p (.c n₁) (.c n₂)) (.c (n₁ + n₂))
  | plusLeft (t₁ t₁' t₂ : Tm)
      (h : Step t₁ t₁') :
      Step (.p t₁ t₂) (.p t₁' t₂)
```

::::quiz
이 정의에서 다음 항은 (한 단계 만에) 몇 개의 항으로 진행합니까?

```
.p (.c 1) (.p (.c 1) (.c 2))
```

:::quizSolution
하나도 없습니다!
:::
::::

```lean
theorem value_not_same_as_normal_form :
    ∃ t, ¬ IsValue t ∧ IsNormalForm Step t := by
  exists .p (.c 1) (.p (.c 1) (.c 2))
  constructor
  · solution!
      intro h; cases h
  · solution!
      intro h
      obtain ⟨t', ht⟩ := h
      cases ht with
      | plusLeft _ _ _ hs => cases hs

end Temp3
```
:::::

# 다단계 축약

::::full
지금까지는 _단일 단계 축약_ 관계 `⟶`를 다루었습니다. 이 관계는 프로그램을 실행하는 추상 기계의 개별 단계를 형식화한 것입니다. 같은 기계를 사용해 프로그램을 끝까지 축약하여 최종적으로 어떤 결과를 내는지 알아낼 수도 있습니다. 이는 다음과 같이 형식화할 수 있습니다.

  - 먼저 _다단계 축약 관계_ `⟶*`를 정의합니다. 이 관계는 `t`가 (0번을 포함해) 임의의 횟수의 단일 축약 단계를 거쳐 `t'`에 도달할 수 있을 때 항 `t`와 `t'`을 관계 짓습니다.
  - 그런 다음 항 `t`의 "결과"를 `t`가 다단계 축약으로 도달할 수 있는 정규형으로 정의합니다.

다단계 축약이라는 개념은 여러 가지 단일 단계 관계에 대해 여러 번 재사용하고 싶을 것이므로, 이 개념을 일반적으로 정의해 봅시다. 관계 `R`(예를 들어 단계 관계 `⟶`)이 주어지면, _`R`의 다단계 폐포_라고 부르는 새 관계 `Multi R`을 다음과 같이 정의합니다.
::::

```lean
inductive Multi {α : Type} (R : Relation α) : α → α → Prop where
  | refl (x : α) : Multi R x x
  | step (x y z : α) (h₁ : R x y) (h₂ : Multi R y z) : Multi R x z
```

::::full
이 정의에 따르면 `Multi R`은 다음 경우에 두 원소 `x`와 `y`를 관계 짓습니다.
- `x = y`이거나,
- `R x y`이거나,
- 다음을 만족하는 비어 있지 않은 열 `z₁`, `z₂` , ..., `zₙ`이 있는 경우.

  ```display
  R x₁ z₁,
  R z₁ z₂,
  ...,
  R zₙ y.
  ```

직관적으로 말해, `R`이 계산의 한 단계를 기술한다면 `z₁ ... zₙ`은 `x`에서 `y`로 가는 계산의 중간 단계들입니다.
::::

항에 대한 `Multi Step` 관계를 `⟶*`로 씁니다.
```lean
notation:40 t:41 " ⟶* " t':41 => Multi Step t t'
```

`Multi R` 관계에는 매우 중요한 성질이 몇 가지 있습니다.

::::full
첫째, 이 관계는 당연히 _반사적_입니다(항은 0번의 단계를 거쳐 자기 자신으로 실행될 수 있습니다). 이는 바로 `Multi.refl` 생성자가 말하는 내용이므로, 이런 목표는 언제나 `exact .refl _`로 닫을 수 있습니다. 이런 상황은 꽤 자주 나오므로, 이 생성자에 `@[refl]` 속성(attribute)을 붙여 _반사성 보조정리_로 등록해 둘 만합니다. 그러면 `rfl` 택틱이 `x = x`를 닫을 때와 똑같이 0단계 실행도 닫아 줍니다.
::::

```lean
attribute [refl] Multi.refl

example : (.c 5 : Tm) ⟶* .c 5 := by rfl
```

::::full
이렇게 해 두면 축약 열의 _끝_에서도 득을 봅니다. 마지막 `Multi.step`은 항을 자기 자신과 관계 짓는 목표를 남기는데, 이 목표를 `rfl`이 처리해 줍니다.
::::

```lean
example : (.p (.c 1) (.c 2)) ⟶* .c (1 + 2) := by
  apply Multi.step (y := .c (1 + 2))
  · exact .plus 1 2
  · rfl
```

::::full
둘째, 이 관계는 `R`을 _포함_합니다. 즉 단일 단계 축약은 다단계 실행의 특수한 경우입니다. ("`R`의 다단계 폐포"라는 용어에서 "폐포"라는 말이 정당화되는 것은 바로 이 사실 때문입니다.)
::::

```lean
theorem multi_single {α : Type} (R : Relation α) (x y : α)
    (h : R x y) : Multi R x y := by
  apply Multi.step (y := y)
  · exact h
  · rfl
```

::::full
셋째, `Multi R`은 _추이적_입니다.
::::

```lean
theorem multi_trans {α : Type} (R : Relation α) (x y z : α)
    (g : Multi R x y) (h : Multi R y z) : Multi R x z := by
  induction g with
  | refl a => exact h
  | step a b c h₁ h₂ ih =>
      apply Multi.step (y := b)
      · exact h₁
      · exact ih h
```

::::full
특히 항에 대한 `Multi Step` 관계의 경우, `t₁ ⟶* t₂`이고 `t₂ ⟶* t₃`이면 `t₁ ⟶* t₃`입니다.
::::

::::quiz
수에 대한 다음 관계 중, 어떤 `R`을 택해도 `Multi R`로 나타낼 _수 없는_ 것은 무엇입니까?

(A) 작거나 같음
(B) 엄격하게 작음
(C) 같음
(D) 위의 어느 것도 아님
::::

:::quizSolution
(B) 엄격하게 작음
:::

## 예제

```lean
example :
    (.p (.p (.c 0) (.c 3)) (.p (.c 2) (.c 4)))
      ⟶* .c ((0 + 3) + (2 + 4)) := by
  apply Multi.step (y := .p (.c (0 + 3)) (.p (.c 2) (.c 4)))
  · apply Step.plusLeft
    apply Step.plus
  apply Multi.step (y := .p (.c (0 + 3)) (.c (2 + 4)))
  · apply Step.plusRight
    · apply IsValue.const
    · apply Step.plus
  · apply multi_single
    apply Step.plus
```

::::::full
:::::exercise (rating := 1) (name := "test_multistep_2") (optional := true)
```lean
example : (.c 3 : Tm) ⟶* .c 3 := solution!(.refl _)
```
:::::

:::::exercise (rating := 1) (name := "test_multistep_3") (optional := true)
```lean
example : (.p (.c 0) (.c 3)) ⟶* .p (.c 0) (.c 3) := solution!(.refl _)
```
:::::

:::::exercise (rating := 2) (name := "test_multistep_4")
```lean
theorem test_multistep_4 :
    (.p (.c 0) (.p (.c 2) (.p (.c 0) (.c 3))))
      ⟶* (.p (.c 0) (.c (2 + (0 + 3)))) := by
  solution!
    apply Multi.step (y := .p (.c 0) (.p (.c 2) (.c (0 + 3))))
    · apply Step.plusRight
      · apply IsValue.const
      · apply Step.plusRight
        · apply IsValue.const
        · apply Step.plus
    · apply multi_single
      apply Step.plusRight
      · apply IsValue.const
      · apply Step.plus
```

:::gradeTheorem 2 test_multistep_4
:::
:::::

:::::exercise (rating := 2) (name := "test_multistep_rfl")
다음 축약을 증명하세요. 축약의 사슬은 `multi_single` 대신 `rfl`로 끝맺으세요.

```lean
theorem test_multistep_rfl :
    (.p (.p (.c 1) (.c 2)) (.c 4)) ⟶* .c ((1 + 2) + 4) := by
  solution!
    apply Multi.step (y := .p (.c (1 + 2)) (.c 4))
    · apply Step.plusLeft
      apply Step.plus
    apply Multi.step (y := .c ((1 + 2) + 4))
    · exact .plus (1 + 2) 4
    · rfl
```

:::gradeTheorem 2 test_multistep_rfl
:::
:::::

::::::

## 다시 보는 정규형

`t`가 0번 이상의 단계를 거쳐 `t'`으로 축약되고 `t'`이 정규형이면, "`t'`은 `t`의 _정규형 중 하나_이다"라고 말합니다.

```lean
def IsNormalFormOf {α : Type} (R : Relation α) (t t' : α) : Prop :=
  Multi R t t' ∧ IsNormalForm R t'
```

:::full
우리 언어에서 단일 단계 축약이 결정적이라는 것, 즉 주어진 항이 한 단계 진행하는 방법은 많아야 하나라는 것은 이미 보았습니다. 따라서 `t`가 정규형에 도달할 수 있다면 그 정규형은 유일합니다.

다시 말해 `IsNormalFormOf t t'`을 실제로 "`t'`은 `t`의 _유일한_ 정규형이다"라고 읽을 수 있습니다.
:::

:::terse
When `R` is deterministic (as for our language's semantics), its normal form is _unique_.
:::

:::dev PotentialImprovement
YOTAM: The proof can be given for the general case, i.e. that
   determinism of a relation implies the determinism of its `IsNormalFormOf`
   induced counterpart.  BCP 23: That would be a nice improvement.
:::

::::hide

:::dev "Roger Burtonpatel (rogerburtonpatel)" PotentialImprovement
Here's one I wrote that could serve as a model for YOTAM's comment.
:::
```lean
theorem nf_of_deterministic_deterministic {α : Type} {R : Relation α} (hd : Deterministic R) :
Deterministic (IsNormalFormOf R) := by
  intro t₁ t₂ t₂' hnf hnf'
  obtain ⟨hms, hnf⟩ := hnf
  obtain ⟨hms', hnf'⟩ := hnf'
  induction hms generalizing t₂' with
  | refl t => cases hms' with
    | refl => rfl
    -- Here, we have a normal form that's also in `R`: a contradiction.
    | step _ y _ h₁ => exfalso; apply hnf; exists y
  | step t₃ t₄ t₅ h₁ h₂ ih => cases hms' with
    -- Same as before:
    | refl => exfalso; apply hnf'; exists t₄
    | step _ t₆ _ h₃ h₄ =>
    -- Finally, we use determinism of `R` to conclude.
      have heq := (hd _ _ _ h₁ h₃)
      subst heq
      apply ih <;> assumption
```
::::

:::::exercise (rating := 3) (name := "normal_forms_unique") (optional := true) (checkVisibility := false)
```lean
theorem normal_forms_unique :
    Deterministic (IsNormalFormOf Step) := by
  -- 이 초기 설정을 그대로 사용하기를 권장합니다!
  intro x y₁ y₂ p₁ p₂
  obtain ⟨p₁₁, p₁₂⟩ := p₁
  obtain ⟨p₂₁, p₂₂⟩ := p₂
  solution!
    induction p₁₁ generalizing y₂ with
    | refl a =>
        cases p₂₁ with
        | refl => rfl
        | step _ b _ h₁ _ =>
          exfalso
          apply p₁₂
          exists b
    | step a b c h₁ h₂ ih =>
        cases p₂₁ with
        | refl =>
          exfalso
          apply p₂₂
          exists b
        | step _ b' _ h₁' h₂' =>
            have hbb : b = b' := step_deterministic _ _ _ h₁ h₁'
            subst hbb
            exact ih y₂ p₁₂ h₂' p₂₂
```
:::::

:::full
사실 이 언어에서는 (앞으로 볼 모든 언어에서 그런 것은 아니지만) 더 강한 사실이 성립합니다. _어떤_ 항 `t`든 그 축약은 결국 유한한 단계 안에 정규형에 도달합니다. 즉 `IsNormalFormOf`는 _전함수_입니다. 이럴 때 `Step` 관계가 _정규화한다_(normalizing)고 말합니다. 이를 증명하려면 합동 보조정리가 두어 개 필요합니다.
:::

:::terse
The `Step` relation is _normalizing_: every term reaches a normal form in
a finite number of steps. Determinism guarantees that normal form is unique.
unique.
:::

```lean
def Normalizing {α : Type} (R : Relation α) : Prop :=
  ∀ t, ∃ t', IsNormalFormOf R t t'

theorem multistep_congr_1 (t₁ t₁' t₂ : Tm) (h : t₁ ⟶* t₁') :
    (.p t₁ t₂) ⟶* (.p t₁' t₂) := by
  induction h with
  | refl x => exact .refl _
  | step x y z h₁ h₂ ih =>
      apply Multi.step (y := .p y t₂)
      · apply Step.plusLeft
        exact h₁
      · exact ih
```

:::::exercise (rating := 2) (name := "multistep_congr_2") (checkVisibility := false)
```lean
theorem multistep_congr_2 (v₁ t₂ t₂' : Tm) (hv : IsValue v₁)
    (h : t₂ ⟶* t₂') :
    (.p v₁ t₂) ⟶* (.p v₁ t₂') := by
  solution!
    induction h with
    | refl x => exact .refl _
    | step x y z h₁ h₂ ih =>
        apply Multi.step (y := .p v₁ y)
        · apply Step.plusRight
          · exact hv
          · exact h₁
        · exact ih
```

:::gradeTheorem 2 multistep_congr_2
:::
:::::

::::full
이 보조정리들이 있으면 주된 증명은 간단한 귀납법입니다.

_정리_: `Step` 관계는 정규화합니다. 즉 모든 `t`에 대해, `t`가 `t'`으로 축약되고 `t'`이 정규형인 어떤 `t'`이 존재합니다.

_증명 개요_: 항에 대한 귀납법으로 증명합니다. 따져 봐야 할 경우는 두 가지입니다.

  - 어떤 `n`에 대해 `t = c n`인 경우. 이때 `t`는 한 단계 진행하지 않으며, `t' = t`입니다. 왼쪽은 반사성으로 유도할 수 있고, 오른쪽은 (a) 값은 정규형이라는 것(`nf_same_as_value`에 의해)과 (b) `t`가 값이라는 것(`const`에 의해)을 관찰하여 유도할 수 있습니다.

  - 어떤 `t₁`과 `t₂`에 대해 `t = p t₁ t₂`인 경우. 귀납 가설에 의해 `t₁`과 `t₂`는 각각 정규형 `t₁'`과 `t₂'`으로 축약됩니다. 정규형은 값임(`nf_same_as_value`에 의해)을 떠올려 봅시다. 따라서 어떤 `n₁`과 `n₂`에 대해 `t₁' = c n₁`이고 `t₂' = c n₂`임을 압니다. `multistep_congr_1`과 `multistep_congr_2`를 사용해 `t₁`과 `t₂`에 대한 `⟶*` 유도를 결합하면, `p t₁ t₂`가 여러 단계를 거쳐 `t' = c (n₁ + n₂)`로 축약됨을 증명할 수 있습니다. 마지막으로 `c (n₁ + n₂)`는 값이고, 따라서 정규형이기도 합니다.
::::

```lean
theorem step_normalizing : Normalizing Step := by
  intro t
  induction t with
  | c n =>
      exists .c n
      constructor
      · apply Multi.refl
      · apply (nf_same_as_value _).mpr
        apply IsValue.const
  | p t₁ t₂ ih₁ ih₂ =>
      obtain ⟨t₁', hs₁, hnf₁⟩ := ih₁
      obtain ⟨t₂', hs₂, hnf₂⟩ := ih₂
      obtain ⟨n₁⟩ := (nf_same_as_value _).mp hnf₁
      obtain ⟨n₂⟩ := (nf_same_as_value _).mp hnf₂
      exists .c (n₁ + n₂)
      constructor
      · apply multi_trans _ _ _ _ (multistep_congr_1 t₁ (.c n₁) t₂ hs₁)
        apply multi_trans _ _ _ _ (multistep_congr_2 (.c n₁) t₂ (.c n₂) (.const n₁) hs₂)
        apply multi_single
        apply Step.plus
      · apply (nf_same_as_value _).mpr
        apply IsValue.const
```

## 큰 걸음과 작은 걸음의 동치

:::dev PotentialImprovement
We could really use more informal proofs in this section, at least
   in the solutions!
:::

우리의 작은 프로그래밍 언어에 대한 연산 의미론을 두 가지 방식(큰 걸음과 작은 걸음)으로 정의했으니, 이 두 정의가 실제로 같은 것을 정의하는지 묻는 것은 자연스럽습니다!

실제로 같은 것을 정의합니다. 다만 이를 보이려면 약간의 수고가 필요합니다. 세부 사항은 연습문제로 남깁니다. 두 방향의 함의를 따로 살펴봅니다. 먼저, 큰 걸음 평가는 값으로의 다단계 축약을 함의합니다.

:::::exercise (rating := 3) (name := "multistep_of_eval") (checkVisibility := false)
```lean
theorem multistep_of_eval (t : Tm) (n : Nat) (h : t ⇓ n) :
    t ⟶* .c n := by
  solution!
    induction h with
    | const n => exact .refl _
    | plus t₁ t₂ n₁ n₂ h₁ h₂ ih₁ ih₂ =>
        apply multi_trans _ _ _ _ (multistep_congr_1 t₁ (.c n₁) t₂ ih₁)
        apply multi_trans _ _ _ _ (multistep_congr_2 (.c n₁) t₂ (.c n₂) (.const n₁) ih₂)
        apply multi_single
        apply Step.plus
```

증명의 핵심 아이디어는 다음 그림에서 볼 수 있습니다.

```
p t₁ t₂ ⟶            (by plusLeft)
p t₁' t₂ ⟶           (by plusLeft)
p t₁'' t₂ ⟶          (by plusLeft)
...
p (c n₁) t₂ ⟶        (by plusRight)
p (c n₁) t₂' ⟶       (by plusRight)
p (c n₁) t₂'' ⟶      (by plusRight)
...
p (c n₁) (c n₂) ⟶    (by plus)
c (n₁ + n₂)
```

즉 `p t₁ t₂` 꼴인 항의 다단계 축약은 세 국면으로 진행됩니다.

  - 먼저 `plusLeft`를 몇 번 사용해 `t₁`을 정규형으로 축약합니다. 이 정규형은 (`nf_same_as_value`에 의해) 어떤 `n₁`에 대해 `c n₁` 꼴인 항이어야 합니다.
  - 다음으로 `plusRight`를 몇 번 사용해 `t₂`를 정규형으로 축약합니다. 이 정규형 역시 어떤 `n₂`에 대해 `c n₂` 꼴인 항이어야 합니다.
  - 마지막으로 `plus`를 한 번 사용해 `p (c n₁) (c n₂)`를 `c (n₁ + n₂)`로 축약합니다.

이 직관을 형식화하려면 앞에서 본 합동 보조정리들과 함께 `⟶*`의 몇 가지 기본 성질(반사적이고, 추이적이며, `⟶`를 포함한다는 것)을 사용해야 합니다.

:::gradeTheorem 3 multistep_of_eval
:::
:::::

::::::full
:::::exercise (rating := 3) (name := "multistep_of_eval_inf") (optional := true) (manual := true)
`multistep_of_eval`의 증명을 자세한 비형식적 증명으로 쓰세요. (종이 위에서 푸는 연습문제입니다. 여기에는 채워 넣을 Lean 증명이 없습니다.)

:::solution
```
_Theorem_: for all `t`, `n`, if `t ⇓ n` then `t ⟶* c n`.

_Proof_: By induction on a derivation of `t ⇓ n`.

  - Suppose the final rule used to show `t ⇓ n` is `const`.  Then `t = c n`.
    We must show `c n ⟶* c n`.  This holds by `refl`.

  - Suppose the final rule used to show `t ⇓ n` is `plus`.  Then
    `t = p t₁ t₂`, and we know that `t₁ ⇓ c n₁` and `t₂ ⇓ c n₂` for some
    `n₁` and `n₂`, with `n = n₁ + n₂`.  The IH tells us that `t₁ ⟶* c n₁` and
    `t₂ ⟶* c n₂`.  We must show that `p t₁ t₂ ⟶* c (n₁ + n₂)`.

    First, `p t₁ t₂ ⟶* p (c n₁) t₂` by `multistep_congr_1` and the multistep
    derivation for `t₁`.  Observing that `c n₁` is a value, we also have
    `p (c n₁) t₂ ⟶* p (c n₁) (c n₂)` by `multistep_congr_2` and the multistep
    derivation for `t₂`.  It's also easy to see by `plus` that
    `p (c n₁) (c n₂) ⟶ c (n₁ + n₂)`, and so, by `Step` and
    `refl`, that the same is true for `⟶*`.  We can now use transitivity
    of `⟶*` to stitch these derivations together, proving
    `p t₁ t₂ ⟶* c (n₁ + n₂)`.
```
:::

:::grade
```
GRADE_MANUAL 3: multistep_of_eval_inf
```
:::
:::::

::::::

반대 방향을 위해서는 단일 단계 축약과 큰 걸음 평가 사이의 관계를 세우는 보조정리가 하나 필요합니다. 한 단계를 진행해도 큰 걸음 평가의 값은 보존됩니다.

:::::exercise (rating := 3) (name := "eval_of_step") (checkVisibility := false)
```lean
theorem eval_of_step (t t' : Tm) (n : Nat) (hs : t ⟶ t')
    (he : t' ⇓ n) : t ⇓ n := by
  solution!
    induction hs generalizing n with
    | plus n₁ n₂ =>
        cases he with
        | const _ =>
            apply Eval.plus
            · apply Eval.const
            · apply Eval.const
    | plusLeft t₁ t₁' t₂ h₁ ih =>
        cases he with
        | plus _ _ m₁ m₂ he₁ he₂ =>
            apply Eval.plus
            · apply ih
              exact he₁
            · exact he₂
    | plusRight v₁ t₂ t₂' hv h₂ ih =>
        cases he with
        | plus _ _ m₁ m₂ he₁ he₂ =>
            apply Eval.plus
            · exact he₁
            · apply ih
              exact he₂
```

:::gradeTheorem 3 eval_of_step
:::
:::::

모든 정규형은 값이라는 관찰을 따로 떼어 내 두었으니, 이제 작은 걸음 축약이 큰 걸음 평가를 함의한다는 사실은 쉽게 증명할 수 있습니다. 증명은 가설 `IsNormalFormOf t t'` 안에 숨어 있는 다단계 축약 열에 대한 귀납법으로 진행합니다. (증명을 시작하기 전에 진술을 확실히 이해하세요.)

:::::exercise (rating := 3) (name := "eval_of_multistep") (checkVisibility := false)
```lean
theorem eval_of_multistep (t t' : Tm) (h : IsNormalFormOf Step t t') :
    ∃ n, t' = .c n ∧ t ⇓ n := by
  solution!
    obtain ⟨hs, hnf⟩ := h
    obtain ⟨n⟩ := (nf_same_as_value t').mp hnf
    have H : ∀ (a tc : Tm), Multi Step a tc → tc = .c n → a ⇓ n := by
      intro a tc hst
      induction hst with
      | refl b => intro heq; subst heq; exact .const n
      | step b c d h₁ h₂ ih => intro heq; exact eval_of_step b c n h₁ (ih heq)
    exists n
    constructor
    · rfl
    · apply H
      · exact hs
      · rfl
```

:::gradeTheorem 3 eval_of_multistep
:::
:::::

::::::full
:::::exercise (rating := 3) (name := "interp_tm") (optional := true)
항의 큰 걸음 평가를 함수 `evalF`로도 정의했던 것을 기억할 것입니다. 이 함수가 관계로 정의한 의미론과 동치임을 증명하세요. (힌트: 방금 `Eval`과 `multistep`이 동치임을 증명했으니, 논리적으로는 어느 쪽을 택하든 상관없습니다. 하지만 한쪽이 다른 쪽보다 더 쉬울 것입니다!)

```lean
theorem evalF_eval (t : Tm) (n : Nat) : evalF t = n ↔ t ⇓ n := by
  solution!
    constructor
    · intro hi
      subst hi
      induction t with
      | c n => exact .const n
      | p t₁ t₂ ih₁ ih₂ =>
          apply Eval.plus
          · exact ih₁
          · exact ih₂
    · intro he
      induction he with
      | const n => rfl
      | plus t₁ t₂ n₁ n₂ h₁ h₂ ih₁ ih₂ => simp only [evalF]; rw [ih₁, ih₂]
```
:::::

::::::

# 작은 걸음 Slang

::::full
이제 좀 더 본격적인 예를 봅시다. 지금까지 사용한, 생성자가 두 개뿐인 장난감 언어 대신 {ref "Slang"}[Slang] 장에서 다룬 더 풍부한 산술식과 불리언 식(뺄셈, 곱셈, 불리언 연산자까지 갖춘 식)에 대한 작은 걸음 의미론을 정의합니다.

이 식들에 대한 작은 걸음 축약 관계는 지금까지 다룬 작은 언어를 간단히 확장한 것입니다. 읽기 쉽도록 산술 단계 관계와 불리언 단계 관계에 대해 기호 표기법 `⟶a`와 `⟶b`를 도입합니다.
::::

:::terse
Small-step semantics for the richer `Slang` arithmetic and boolean
expressions.  Notations: `⟶a` (arithmetic) and `⟶b` (boolean).
:::

`Slang` 네임스페이스 안에서 작업하면서, `Slang` 장의 산술식과 불리언 식 구문(`Aexp`, `Bexp`)과 큰 걸음 평가기(`Aexp.eval`)를 다시 사용합니다.

```lean
namespace Slang
```

## 산술식

산술 _값_(아래 작은 걸음 관계의 정규형)은 그저 수 리터럴입니다.

```lean
inductive IsAValue : Aexp → Prop where
  | num (n : Nat) : IsAValue (.num n)
```

::::full
다음은 산술식에 대한 작은 걸음 관계입니다. 복합식은 먼저 왼쪽 피연산자를 축약하고, 그것이 값이 되면 오른쪽 피연산자를 축약하며, 둘 다 값이 되면 결과를 계산합니다. (여기서는 `+`에 대한 규칙만 빠짐없이 적어 보입니다. `−`와 `*`에 대한 규칙도 모양이 똑같습니다.)

```display +centered
     a₁ ⟶a a₁'
-------------------       (plusLeft)
a₁ + a₂ ⟶a a₁' + a₂

    IsAValue v₁
     a₂ ⟶a a₂'
-------------------       (plusRight)
v₁ + a₂ ⟶a v₁ + a₂'

------------------------  (plus)
n₁ + n₂ ⟶a num (n₁ + n₂)
```
::::

:::instructors
Warn students about the notational confusion with the rules plus, etc.
:::

```lean
inductive AStep : Aexp → Aexp → Prop where
  | plusLeft {a₁ a₁' a₂ : Aexp}
      (h : AStep a₁ a₁') :
      AStep (.plus a₁ a₂) (.plus a₁' a₂)
  | plusRight {v₁ a₂ a₂' : Aexp}
      (hv : IsAValue v₁)
      (h : AStep a₂ a₂') :
      AStep (.plus v₁ a₂) (.plus v₁ a₂')
  | plus (n₁ n₂ : Nat) :
      AStep (.plus (.num n₁) (.num n₂)) (.num (n₁ + n₂))
  | minusLeft {a₁ a₁' a₂ : Aexp}
      (h : AStep a₁ a₁') :
      AStep (.minus a₁ a₂) (.minus a₁' a₂)
  | minusRight {v₁ a₂ a₂' : Aexp}
      (hv : IsAValue v₁)
      (h : AStep a₂ a₂') :
      AStep (.minus v₁ a₂) (.minus v₁ a₂')
  | minus (n₁ n₂ : Nat) :
      AStep (.minus (.num n₁) (.num n₂)) (.num (n₁ - n₂))
  | multLeft {a₁ a₁' a₂ : Aexp}
      (h : AStep a₁ a₁') :
      AStep (.mult a₁ a₂) (.mult a₁' a₂)
  | multRight {v₁ a₂ a₂' : Aexp}
      (hv : IsAValue v₁)
      (h : AStep a₂ a₂') :
      AStep (.mult v₁ a₂) (.mult v₁ a₂')
  | mult (n₁ n₂ : Nat) :
      AStep (.mult (.num n₁) (.num n₂)) (.num (n₁ * n₂))

scoped notation:40 a:41 " ⟶a " a':41 => AStep a a'
```

::::full
`AStep`은 정확히 `Aexp → Aexp → Prop` 모양이라는 점에 유의하세요. 즉 앞의 _관계_ 절에서 말한 의미의 `Relation Aexp`입니다. 따라서 그 절에서 정의한 일반적인 어휘(`Deterministic`, `IsNormalForm`, 다단계 폐포 `Multi` 등)를 이 관계에 바로 적용할 수 있습니다.
::::

다음은 한 단계 축약의 예입니다. 왼쪽 피연산자 `3`이 이미 값이므로, 한 단계 진행하는 것은 오른쪽 피연산자입니다.

```lean
example :
    (Aexp.plus (.num 3) (.plus (.num 2) (.num 1)))
      ⟶a (.plus (.num 3) (.num 3)) := by
  apply AStep.plusRight
  · apply IsAValue.num
  · apply AStep.plus
```

::::::full
:::::exercise (rating := 2) (name := "strong_progress_arith")
모든 산술식은 값이거나 한 단계 진행할 수 있습니다. 장난감 언어에 대해 증명했던 것과 같은 _강한 진행_ 성질을, 이번에는 더 풍부한 `Slang` 산술식에 대해 증명합니다.

```lean
theorem strong_progress_arith (a : Aexp) :
    IsAValue a ∨ ∃ a', a ⟶a a' := by
  solution!
    induction a with
    | num n =>
        left
        apply IsAValue.num
    | plus a₁ a₂ ih₁ ih₂ =>
        right
        cases ih₁ with
        | inr h₁ =>
            obtain ⟨a₁', ha₁⟩ := h₁
            exists .plus a₁' a₂
            exact .plusLeft ha₁
        | inl hv₁ => cases hv₁ with
          | num n₁ => cases ih₂ with
            | inr h₂ =>
              obtain ⟨a₂', ha₂⟩ := h₂
              exists .plus (.num n₁) a₂'
              apply AStep.plusRight
              · apply IsAValue.num
              · exact ha₂
            | inl hv₂ => cases hv₂ with
              | num n₂ =>
                exists .num (n₁ + n₂)
                constructor
    | minus a₁ a₂ ih₁ ih₂ =>
        right
        cases ih₁ with
        | inr h₁ =>
          obtain ⟨a₁', ha₁⟩ := h₁
          exists .minus a₁' a₂
          exact .minusLeft ha₁
        | inl hv₁ => cases hv₁ with
          | num n₁ => cases ih₂ with
            | inr h₂ =>
              obtain ⟨a₂', ha₂⟩ := h₂
              exists .minus (.num n₁) a₂'
              apply AStep.minusRight
              · apply IsAValue.num
              · exact ha₂
            | inl hv₂ => cases hv₂ with
              | num n₂ =>
                exists .num (n₁ - n₂)
                exact .minus n₁ n₂
    | mult a₁ a₂ ih₁ ih₂ =>
        right
        cases ih₁ with
        | inr h₁ =>
          obtain ⟨a₁', ha₁⟩ := h₁;
          exists .mult a₁' a₂
          exact .multLeft ha₁
        | inl hv₁ => cases hv₁ with
          | num n₁ => cases ih₂ with
            | inr h₂ =>
              obtain ⟨a₂', ha₂⟩ := h₂
              exists .mult (.num n₁) a₂'
              apply AStep.multRight
              · apply IsAValue.num
              · exact ha₂
            | inl hv₂ => cases hv₂ with
              | num n₂ =>
                exists .num (n₁ * n₂)
                exact .mult n₁ n₂
```

:::gradeTheorem 2 strong_progress_arith
:::
:::::

::::::

## 불리언 식

::::full
불리언 식에 대한 작은 걸음 관계는 비교식의 산술 부분식을 (`⟶a`를 사용해) 축약한 다음 비교를 적용하고, 불리언 리터럴에 대한 `¬`와 `∧`는 단락 평가(short-circuit evaluation)로 처리합니다.

불리언 값은 굳이 정의하지 않겠습니다. 아래 `⟶b`의 정의에는 필요하지 않기 때문입니다(왜일까요?). 다만 언어가 조금 더 복잡했다면 필요했을 수도 있습니다(왜일까요?).

이번에도 대표적인 규칙만 골라 보입니다. `neq`, `le`, `gt`는 `eq`와 같은 패턴을 따릅니다.

```display +centered
        a₁ ⟶a a₁'
   -------------------   (eqLeft)
   a₁ = a₂ ⟶b a₁' = a₂

       IsAValue v₁
        a₂ ⟶a a₂'
   -------------------   (eqRight)
   v₁ = a₂ ⟶b v₁ = a₂'

   --------------------  (eq)
   n₁ = n₂ ⟶b (n₁ = n₂)

        b₁ ⟶b b₁'
      -------------      (notStep)
      ¬ b₁ ⟶b ¬ b₁'

    ---------------      (notTrue)
    ¬ true ⟶b false

-------------------      (andFalse)
false ∧ b₂ ⟶b false
```

형식적인 규칙은 다음과 같습니다.
::::

```lean
inductive BStep : Bexp → Bexp → Prop where
  | eqLeft {a₁ a₁' a₂ : Aexp}
      (h : AStep a₁ a₁') :
      BStep (.eq a₁ a₂) (.eq a₁' a₂)
  | eqRight {v₁ a₂ a₂' : Aexp}
      (hv : IsAValue v₁)
      (h : AStep a₂ a₂') :
      BStep (.eq v₁ a₂) (.eq v₁ a₂')
  | eq (n₁ n₂ : Nat) :
      BStep (.eq (.num n₁) (.num n₂)) (.bool (decide (n₁ = n₂)))
  | neqLeft {a₁ a₁' a₂ : Aexp}
      (h : AStep a₁ a₁') :
      BStep (.neq a₁ a₂) (.neq a₁' a₂)
  | neqRight {v₁ a₂ a₂' : Aexp}
      (hv : IsAValue v₁)
      (h : AStep a₂ a₂') :
      BStep (.neq v₁ a₂) (.neq v₁ a₂')
  | neq (n₁ n₂ : Nat) :
      BStep (.neq (.num n₁) (.num n₂)) (.bool (decide (n₁ ≠ n₂)))
  | leLeft {a₁ a₁' a₂ : Aexp}
      (h : AStep a₁ a₁') :
      BStep (.le a₁ a₂) (.le a₁' a₂)
  | leRight {v₁ a₂ a₂' : Aexp}
      (hv : IsAValue v₁)
      (h : AStep a₂ a₂') :
      BStep (.le v₁ a₂) (.le v₁ a₂')
  | le (n₁ n₂ : Nat) :
      BStep (.le (.num n₁) (.num n₂)) (.bool (decide (n₁ ≤ n₂)))
  | gtLeft {a₁ a₁' a₂ : Aexp}
      (h : AStep a₁ a₁') :
      BStep (.gt a₁ a₂) (.gt a₁' a₂)
  | gtRight {v₁ a₂ a₂' : Aexp}
      (hv : IsAValue v₁)
      (h : AStep a₂ a₂') :
      BStep (.gt v₁ a₂) (.gt v₁ a₂')
  | gt (n₁ n₂ : Nat) :
      BStep (.gt (.num n₁) (.num n₂)) (.bool (decide (n₁ > n₂)))
  | notStep {b₁ b₁' : Bexp}
      (h : BStep b₁ b₁') :
      BStep (.not b₁) (.not b₁')
  | notTrue : BStep (.not (.bool true)) (.bool false)
  | notFalse : BStep (.not (.bool false)) (.bool true)
  | andStep {b₁ b₁' b₂ : Bexp}
      (h : BStep b₁ b₁') :
      BStep (.and b₁ b₂) (.and b₁' b₂)
  | andTrueStep {b₂ b₂' : Bexp} (h : BStep b₂ b₂') :
      BStep (.and (.bool true) b₂) (.and (.bool true) b₂')
  | andFalse (b₂ : Bexp) : BStep (.and (.bool false) b₂) (.bool false)
  | andTrueTrue : BStep (.and (.bool true) (.bool true)) (.bool true)
  | andTrueFalse :
      BStep (.and (.bool true) (.bool false)) (.bool false)

scoped notation:40 b:41 " ⟶b " b':41 => BStep b b'
```

불리언 식의 예입니다. 비교의 왼쪽 피연산자가 먼저 축약됩니다.

```lean
example :
    (Bexp.le (.plus (.num 1) (.num 1)) (.num 3))
      ⟶b (.le (.num 2) (.num 3)) := by
  apply BStep.leLeft
  apply AStep.plus
```

::::quiz
`Slang` 식에 대한 이 작은 걸음 의미론은 다음 성질 가운데 어느 것을 만족합니까? (각각에 대해 예 또는 아니요로 답하세요.)

  - 결정성
  - 강한 진행(값이 아닌 것은 모두 한 단계 진행한다)
  - 값과 정규형이 일치한다(즉 "막힌" 항이 없다)
  - 단계 관계가 정규화한다(즉 평가가 언제나 종료한다)

:::quizSolution
네 가지 모두 예입니다. 식의 평가는 언제나 종료하므로 `⟶a`(그리고 `⟶b`)는 정규화합니다.
:::
::::

::::full
이 답 가운데 첫 번째를 실제로 증명해 봅시다. 단계 관계는 둘 다 _결정적_입니다. "오른쪽 피연산자를 한 단계 진행하는" 규칙들에 붙은 값 조건 때문에, 주어진 항에 적용되는 규칙은 언제나 많아야 하나입니다.
::::

::::::full
:::::exercise (rating := 3) (name := "astep_deterministic")
산술 단계 관계는 결정적입니다. (구조적으로 보면 장난감 언어에서 했던, 값에 기반한 결정성 증명을 `+`, `−`, `*`에 대해 되풀이한 것입니다. 두 단계가 서로 다른 규칙에서 나오는 불가능한 교차 경우들은 값 `num n`이 한 단계 진행할 수 없다는 사실로 닫힙니다.)

```lean
theorem astep_deterministic : Deterministic AStep := by
  solution!
    intro x y₁ y₂ h₁
    induction h₁ generalizing y₂ with intro h₂
    | plusLeft h ih =>
        inversion h₂ with
        | plusLeft => congr; apply ih; assumption
        | plus => inversion h
        | plusRight _ hv _ => inversion hv; inversion h
    | plusRight hv h ih =>
      inversion h₂ with
        | plusRight => congr; apply ih; assumption
        | plus => inversion h
        | plusLeft h => inversion hv; inversion h
    | plus n₁ n₂ =>
        inversion h₂ with
        | plusLeft h => inversion h
        | plus => rfl
        | plusRight _ h => inversion h
    | minusLeft h ih =>
        inversion h₂ with
        | minusLeft => congr; apply ih; assumption
        | minus => inversion h
        | minusRight _ hv _ => inversion hv; inversion h
    | minusRight hv h ih =>
        inversion h₂ with
        | minusRight => congr; apply ih; assumption
        | minus => inversion h
        | minusLeft h => inversion hv; inversion h
    | minus n₁ n₂ =>
        inversion h₂ with
        | minusLeft h => inversion h
        | minus => rfl
        | minusRight _ h => inversion h
    | multLeft h ih =>
        inversion h₂ with
        | multLeft => congr; apply ih; assumption
        | mult => inversion h
        | multRight _ hv _ => inversion hv; inversion h
    | multRight  hv h ih =>
        inversion h₂ with
        | multRight => congr; apply ih; assumption
        | mult => inversion h
        | multLeft h => inversion hv; inversion h
    | mult n₁ n₂ =>
        inversion h₂ with
        | multLeft h => inversion h
        | mult => rfl
        | multRight _ h => inversion h
```

:::gradeTheorem 3 astep_deterministic
:::
:::::

:::::exercise (rating := 3) (name := "bstep_deterministic")
불리언 단계 관계도 결정적입니다. 비교 경우들(`eq`, `neq`, `le`, `gt`)은 피연산자를 `⟶a`로 축약하므로 `astep_deterministic`에서 결정성을 물려받습니다. `¬`와 단락 평가하는 `∧`는 기저 경우만 보탭니다.

```lean
theorem bstep_deterministic : Deterministic BStep := by
  solution!
    intro x y₁ y₂ h₁
    induction h₁ generalizing y₂ with intro h₂
    | eqLeft h =>
        inversion h₂ with
        | eqLeft => congr; apply astep_deterministic <;> assumption
        | eq => inversion h
        | eqRight _ hv _ => inversion hv; inversion h
    | eqRight hv h =>
        inversion h₂ with
        | eqRight => congr; apply astep_deterministic <;> assumption
        | eq => inversion h
        | eqLeft h => inversion hv; inversion h
    | eq n₁ n₂ =>
        inversion h₂ with
        | eqLeft h => inversion h
        | eq => rfl
        | eqRight _ h => inversion h
    | neqLeft h =>
        inversion h₂ with
        | neqLeft => congr; apply astep_deterministic <;> assumption
        | neq => inversion h
        | neqRight _ hv _ => inversion hv; inversion h
    | neqRight hv h =>
        inversion h₂ with
        | neqRight => congr; apply astep_deterministic <;> assumption
        | neq => inversion h
        | neqLeft h => inversion hv; inversion h
    | neq n₁ n₂ =>
        inversion h₂ with
        | neqLeft h => inversion h
        | neq => rfl
        | neqRight _ h => inversion h
    | leLeft h =>
        inversion h₂ with
        | leLeft => congr; apply astep_deterministic <;> assumption
        | le => inversion h
        | leRight _ hv _ => inversion hv; inversion h
    | leRight hv h =>
        inversion h₂ with
        | leRight => congr; apply astep_deterministic <;> assumption
        | le => inversion h
        | leLeft h => inversion hv; inversion h
    | le n₁ n₂ =>
        inversion h₂ with
        | leLeft h => inversion h
        | le => rfl
        | leRight _ h => inversion h
    | gtLeft h =>
        inversion h₂ with
        | gtLeft => congr; apply astep_deterministic <;> assumption
        | gt => inversion h
        | gtRight _ hv _ => inversion hv; inversion h
    | gtRight hv h =>
        inversion h₂ with
        | gtRight => congr; apply astep_deterministic <;> assumption
        | gt => inversion h
        | gtLeft h => inversion hv; inversion h
    | gt n₁ n₂ =>
        inversion h₂ with
        | gtLeft h => inversion h
        | gt => rfl
        | gtRight _ h => inversion h
    | notStep h ih =>
        inversion h₂ with first
        | congr; apply ih; assumption
        | inversion h
    | notTrue =>
        inversion h₂ with
        | notStep h => inversion h
        | notTrue => rfl
    | notFalse =>
        inversion h₂ with
        | notStep h => inversion h
        | notFalse => rfl
    | andStep h ih =>
        inversion h₂ with first
        | congr; apply ih; assumption
        | inversion h
    | andTrueStep h ih =>
        inversion h₂ with
        | andStep h => inversion h
        | andTrueStep => congr; apply ih; assumption
        | andTrueTrue => inversion h
        | andTrueFalse => inversion h
    | andFalse b₂ =>
        inversion h₂ with
        | andStep h => inversion h
        | andFalse => rfl
    | andTrueTrue =>
        inversion h₂ with
        | andStep h => inversion h
        | andTrueStep h => inversion h
        | andTrueTrue => rfl
    | andTrueFalse =>
        inversion h₂ with
        | andStep h => inversion h
        | andTrueStep h => inversion h
        | andTrueFalse => rfl
```

:::gradeTheorem 3 bstep_deterministic
:::
:::::

::::::

## 비결정적 평가

::::full
위의 `⟶a` 관계에는 _왼쪽에서 오른쪽으로_ 진행하는 평가 순서가 박혀 있습니다. `plusRight` 규칙은 왼쪽 피연산자가 이미 값일 때(`IsAValue v₁`)에만 적용될 수 있습니다. 하지만 `+`의 _의미_ 자체는 이런 순서를 전혀 요구하지 않습니다. 오른쪽 피연산자를 먼저 축약해도 되고, 두 피연산자를 번갈아 축약해도 됩니다. 동시 실행 구현이나 최적화 구현이 택할 법한 것이 바로 이런 다양한 순서이므로, 그 선택이 최종 답에 영향을 줄 수 있는지 묻는 것은 자연스럽습니다.

알아봅시다. 두 번째 작은 걸음 관계 `⟶n`을 정의합니다. 이 관계는 `IsAValue` 부수 조건을 _없앤_ 것만 빼면 `⟶a`와 똑같습니다. 즉 어느 피연산자든 언제든지 한 단계 진행할 수 있습니다.
::::

:::terse
`⟶n`: like `⟶a`, but with the `IsAValue` guard on the "step the right operand"
rules removed, so the evaluation order is nondeterministic.
:::

```lean
inductive ANStep : Aexp → Aexp → Prop where
  | plusLeft {a₁ a₁' a₂ : Aexp}
      (h : ANStep a₁ a₁') :
      ANStep (.plus a₁ a₂) (.plus a₁' a₂)
  | plusRight {a₁ a₂ a₂' : Aexp}
      (h : ANStep a₂ a₂') :
      ANStep (.plus a₁ a₂) (.plus a₁ a₂')
  | plus (n₁ n₂ : Nat) :
      ANStep (.plus (.num n₁) (.num n₂)) (.num (n₁ + n₂))
  | minusLeft {a₁ a₁' a₂ : Aexp}
      (h : ANStep a₁ a₁') :
      ANStep (.minus a₁ a₂) (.minus a₁' a₂)
  | minusRight {a₁ a₂ a₂' : Aexp}
      (h : ANStep a₂ a₂') :
      ANStep (.minus a₁ a₂) (.minus a₁ a₂')
  | minus (n₁ n₂ : Nat) :
      ANStep (.minus (.num n₁) (.num n₂)) (.num (n₁ - n₂))
  | multLeft {a₁ a₁' a₂ : Aexp}
      (h : ANStep a₁ a₁') :
      ANStep (.mult a₁ a₂) (.mult a₁' a₂)
  | multRight {a₁ a₂ a₂' : Aexp}
      (h : ANStep a₂ a₂') :
      ANStep (.mult a₁ a₂) (.mult a₁ a₂')
  | mult (n₁ n₂ : Nat) :
      ANStep (.mult (.num n₁) (.num n₂)) (.num (n₁ * n₂))

scoped notation:40 a:41 " ⟶n " a':41 => ANStep a a'
```

`⟶a`와 달리 이 관계는 정말로 비결정적입니다. 어느 피연산자를 진행시키기로 하느냐에 따라 한 항이 서로 다른 두 가지 방식으로 한 단계 진행할 수 있습니다.

```lean
theorem anstep_not_deterministic : ¬ Deterministic ANStep := by
  intro hd
  have s₁ : ANStep (.plus (.plus (.num 1) (.num 1)) (.plus (.num 2) (.num 2)))
      (.plus (.num 2) (.plus (.num 2) (.num 2))) := by
    exact .plusLeft (.plus 1 1)
  have s₂ : ANStep (.plus (.plus (.num 1) (.num 1)) (.plus (.num 2) (.num 2)))
      (.plus (.plus (.num 1) (.num 1)) (.num 4)) := by
    exact .plusRight (.plus 2 2)
  have heq := hd _ _ _ s₁ s₂
  simp at heq
```

::::full
놀랍게도 이 비결정성은 최종 답에 영향을 주지 _않습니다_. 핵심은 한 단계 진행이 식의 큰 걸음 _값_을 결코 바꾸지 않는다는 관찰입니다. 어느 피연산자를 진행시키든 `eval`은 보존됩니다.
::::

:::::exercise (rating := 2) (name := "anstep_preserves_eval") (checkVisibility := false)
비결정적 단계를 한 번 진행해도 큰 걸음 값이 바뀌지 않음을 증명하세요. _힌트:_ 단계 유도에 대한 귀납법을 사용합니다. 각 경우는 `eval`과 (귀납 가설이 있는 경우에는) 귀납 가설로부터 곧바로 나옵니다.

```lean
theorem anstep_preserves_eval (a a' : Aexp) (h : a ⟶n a') :
    a.eval = a'.eval := by
  solution!
    induction h <;> simp only [Aexp.eval, *]
```

:::gradeTheorem 2 anstep_preserves_eval
:::
:::::

다단계 유도에 대한 평범한 귀납법으로 이 사실을 임의의 단계 수로 확장할 수 있습니다.

```lean
theorem multi_anstep_preserves_eval (a a' : Aexp)
    (h : Multi ANStep a a') : a.eval = a'.eval := by
  induction h with
  | refl x => rfl
  | step x y z h₁ _ ih => rw [anstep_preserves_eval x y h₁]; exact ih
```

::::full
마침내 두 의미론을 비교할 수 있습니다. 결정적 관계 `⟶a`는 `⟶n`의 _특수한 경우_입니다. 모든 `⟶a` 단계는 `⟶n` 단계이기도 합니다(다만 `IsAValue` 조건까지 지키고 있을 뿐입니다).
::::

```lean
theorem astep_imp_anstep (a a' : Aexp) (h : a ⟶a a') : a ⟶n a' := by
  induction h with
  | plusLeft _ ih => exact .plusLeft ih
  | plusRight _ _ ih => exact .plusRight ih
  | plus n₁ n₂ => exact .plus n₁ n₂
  | minusLeft _ ih => exact .minusLeft ih
  | minusRight _ _ ih => exact .minusRight ih
  | minus n₁ n₂ => exact .minus n₁ n₂
  | multLeft _ ih => exact .multLeft ih
  | multRight _ _ ih => exact .multRight ih
  | mult n₁ n₂ => exact .mult n₁ n₂

theorem multi_astep_imp_anstep (a a' : Aexp)
    (h : Multi AStep a a') : Multi ANStep a a' := by
  induction h with
  | refl x => exact .refl x
  | step x y z h₁ _ ih =>
      apply Multi.step (y := y)
      · apply astep_imp_anstep
        exact h₁
      · exact ih
```

::::::full
:::::exercise (rating := 3) (name := "astep_anstep_agree")
이제 조각들을 맞춰 봅시다. 결정적 의미론과 비결정적 의미론이 언제나 _같은_ 최종 결과를 계산한다는 것을 증명하세요. 즉 `a`가 `⟶a`로는 `.num n₁`까지, `⟶n`으로는 `.num n₂`까지 완전히 축약된다면 `n₁ = n₂`입니다.

_힌트:_ `.num n₁`과 `.num n₂`는 둘 다 `⟶n`으로 도달할 수 있고(앞의 것에는 `multi_astep_imp_anstep`을 사용하세요), `⟶n`은 `eval`을 보존합니다.

```lean
theorem astep_anstep_agree (a : Aexp) (n₁ n₂ : Nat)
    (hd : Multi AStep a (.num n₁)) (hn : Multi ANStep a (.num n₂)) :
    n₁ = n₂ := by
  solution!
    have e₁ := multi_anstep_preserves_eval a (.num n₁)
      (multi_astep_imp_anstep a (.num n₁) hd)
    have e₂ := multi_anstep_preserves_eval a (.num n₂) hn
    simp only [Aexp.eval] at e₁ e₂
    lia
```

:::gradeTheorem 3 astep_anstep_agree
:::
:::::

::::::

::::full
따라서 `⟶n`은 진정으로 비결정적이지만, 결국 만들어 내는 값은 완전히 결정되어 있습니다. 게다가 그 값은 결정적 기계(그리고 큰 걸음 평가기)가 계산하는 값과 같습니다. 이처럼 _유일한 결과로의 합류_(confluence)야말로 순수한 식의 평가 순서를 바꾸거나 병렬화할 때 바라는 바로 그 성질입니다.
::::

## 작은 걸음 스택 기계

마지막 예는 산술식을 평가하는 _스택 기계_의 작은 걸음 의미론입니다. 이 기계의 명령어는 상수를 스택에 넣거나 스택 맨 위의 두 항목을 결합합니다. 기계의 동작은 앞에서 정의한 큰 걸음 함수 `Aexp.eval`과 일치해야 합니다.

_프로그램_은 명령어의 리스트이고, _스택_은 수의 리스트입니다.

```lean
inductive SInstr where
  | push (n : Nat)
  | plus
  | minus
  | mult

abbrev Stack := List Nat
abbrev Prog := List SInstr
```

컴파일러는 위에서 대략 설명한 후위 순서로 코드를 내보냅니다.

```lean
def compile : Aexp → Prog
  | .num n => [.push n]
  | .plus a₁ a₂ => compile a₁ ++ compile a₂ ++ [.plus]
  | .minus a₁ a₂ => compile a₁ ++ compile a₂ ++ [.minus]
  | .mult a₁ a₂ => compile a₁ ++ compile a₂ ++ [.mult]

example :
    compile (.plus (.num 2) (.num 3)) =
      [.push 2, .push 3, .plus] := by
  rfl
```

이제 작은 걸음 기계 자체를 정의합니다. 각 단계는 다음 명령어를 하나 소비하고 스택을 갱신합니다.

```lean
inductive StackStep : Prog × Stack → Prog × Stack → Prop where
  | push (p : Prog) (stk : Stack) (n : Nat) :
      StackStep (.push n :: p, stk) (p, n :: stk)
  | plus (p : Prog) (stk : Stack) (n m : Nat) :
      StackStep (.plus :: p, n :: m :: stk) (p, (m + n) :: stk)
  | minus (p : Prog) (stk : Stack) (n m : Nat) :
      StackStep (.minus :: p, n :: m :: stk) (p, (m - n) :: stk)
  | mult (p : Prog) (stk : Stack) (n m : Nat) :
      StackStep (.mult :: p, n :: m :: stk) (p, (m * n) :: stk)
```

이 기계는 결정적입니다.

```lean
theorem stack_step_deterministic : Deterministic StackStep := by
  intro x y₁ y₂ h₁ h₂
  cases h₁ <;> cases h₂ <;> rfl
```

::::::full
:::::exercise (rating := 3) (name := "compiler_is_correct") (level := Advanced)
컴파일러가 올바르다는 것을 증명하세요. 즉 컴파일된 프로그램을 빈 스택에서 실행하면 몇 단계를 거쳐 식의 값 하나만 담긴 스택으로 축약됩니다.

_힌트:_ 곧바로 귀납법을 쓰면 증명이 되지 않습니다. 귀납 가설이 너무 약하기 때문입니다. 먼저 _임의의_ 스택 `stk`에서 시작해 `compile a` 뒤에 _임의의_ 나머지 프로그램 `p`가 이어진 것을 실행하는 경우에 대한 더 일반적인 진술을 증명하세요. (`List.append_assoc`으로 `++`의 결합 방향을 바꾸는 것과 `multi_trans`/`multi_single`로 단계들을 이어 붙이는 것, 필요한 것은 이 두 가지입니다.)

```lean
theorem compiler_is_correct (a : Aexp) :
    Multi StackStep (compile a, []) ([], [a.eval]) := by
  solution!
    have gen : ∀ (a : Aexp) (p : Prog) (stk : Stack),
        Multi StackStep (compile a ++ p, stk) (p, a.eval :: stk) := by
      intro a
      induction a with
      | num n =>
          intro p stk
          simp only [compile, Aexp.eval]
          apply multi_single
          apply StackStep.push
      | plus a₁ a₂ ih₁ ih₂ =>
          intro p stk
          simp only [compile, Aexp.eval, List.append_assoc]
          apply multi_trans _ _ _ _ (ih₁ _ stk)
          apply multi_trans _ _ _ _ (ih₂ _ (a₁.eval :: stk))
          apply multi_single
          apply StackStep.plus
      | minus a₁ a₂ ih₁ ih₂ =>
          intro p stk
          simp only [compile, Aexp.eval, List.append_assoc]
          apply multi_trans _ _ _ _ (ih₁ _ stk)
          apply multi_trans _ _ _ _ (ih₂ _ (a₁.eval :: stk))
          apply multi_single
          apply StackStep.minus
      | mult a₁ a₂ ih₁ ih₂ =>
          intro p stk
          simp only [compile, Aexp.eval, List.append_assoc]
          apply multi_trans _ _ _ _ (ih₁ _ stk)
          apply multi_trans _ _ _ _ (ih₂ _ (a₁.eval :: stk))
          apply multi_single
          apply StackStep.mult
    have hfin := gen a [] []
    simp only [List.append_nil] at hfin
    exact hfin
```

:::gradeTheorem 3 compiler_is_correct
:::
:::::

::::::

```lean
end Slang
```

## {tactic}`solve_by_elim`을 이용한 자동화

::::full
Lean에서 프로그래밍 언어의 정의를 가지고 실험하다 보면, 특정한 항이 무엇으로 진행하는지 알고 싶을 때가 많습니다. 즉 `t ⟶* t'` 꼴의 목표에 대한 증명을 찾고 싶어집니다. 예를 들어 작은 걸음 관계 `AStep`을 사용해 산술식을 축약하는 경우를 생각해 봅시다.
::::

::::terse
Proofs that one expression multisteps to another can be tedious...
::::

```lean
example : (.p (.c 3) (.p (.c 3) (.c 4))) ⟶* (.c 10) := by
  apply Multi.step (y := .p (.c 3) (.c 7))
  · apply Step.plusRight
    · apply IsValue.const
    · apply Step.plus
  · apply Multi.step (y := .c 10)
    · apply Step.plus
    · apply Multi.refl
```

::::full
한 항이 다른 항으로 정규화된다는 증명에서는 항이 정규형에 도달할 때까지 `Multi.step`을 되풀이해 적용해야 하고, 그 사이사이에 아주 간단한 중간 단계들이 끼어듭니다. 다행히 이 과정은 새로운 택틱 {tactic}`solve_by_elim`으로 자동화할 수 있습니다. 생성자의 리스트를 주면 `solve_by_elim [c₁, c₂, c₃, ...]`은 이 생성자들을 목표에 되풀이해 적용해 봅니다. 또한 간단한 목표를 풀기 위해 {tactic}`rfl`, {tactic}`trivial`, {tactic}`congr` 같은 간단한 택틱과 문맥의 가설도 자동으로 사용해 봅니다. 그래서 예를 들어 위의 증명은 다음과 같이 쓸 수도 있습니다.
::::

::::terse
We can automate such tedious proofs with {tactic}`solve_by_elim`:
::::

```lean
example : (.p (.c 3) (.p (.c 3) (.c 4))) ⟶* (.c 10) := by
  repeat apply Multi.step <;>
    try solve_by_elim [Step.plusRight, Step.plusLeft, Step.plus, IsValue.const]
```

이 간단한 언어의 구체적인 축약 열은 대부분 이 스크립트 하나로 증명할 수 있습니다. 다른 언어에서도 통하게 하려면 그 언어의 생성자들을 {tactic}`solve_by_elim`에 넘겨 주어야 합니다. 이 책에서 공부할 언어들은 `Step` 관계의 생성자가 아주 많아질 수 있으므로, 그 생성자들을 모두 {tactic}`solve_by_elim`에 더 쉽게 넘겨 줄 방법이 있으면 좋겠습니다. 다행히 Lean은 이를 지원합니다. `attribute` 명령으로 생성자(또는 보조정리)를 {tactic}`solve_by_elim`에서 쓰도록 등록할 수 있습니다.

:::instructors
It is deeply unfortunate that Lean does not allow you to create an attribute and then
register a constructor with it in the same file. What I have done instead
is create an `AttributeDecls` file that we can import (similarly to how we import a `CustomTactics`
file in LF) that pre-declares all the attribute names we care about. This is apparently what
Mathlib does.
:::

:::details "속성"
아래 명령은 이 생성자들 모두에 `SimpleArith` 속성을 붙입니다. 그러면 {tactic}`solve_by_elim`을 쓸 때 이 속성을 사용해 이 생성자들을 모두 자동으로 끌어올 수 있습니다. 하지만 Lean의 제약 때문에 이 속성은 다른 파일에서 미리 선언해 두어야 합니다. 여기서 속성을 만들고 곧바로 사용할 수는 없습니다.

이 책에서는 Mathlib 같은 라이브러리에서 흔히 쓰는 방식을 따라, 사용할 속성을 모두 `AttributeDecls.lean`이라는 파일에 미리 선언해 두었습니다.
:::

```lean
attribute [SimpleArith]
  Step.plusRight Step.plusLeft Step.plus IsValue.const
```

이제 다음과 같이 `using` 옵션을 주면, {tactic}`solve_by_elim`은 주어진 속성으로 등록해 둔 생성자를 모두 사용해 봅니다.

```lean
example : (.p (.c 3) (.p (.c 3) (.c 4))) ⟶* (.c 10) := by
  repeat apply Multi.step <;>
    try solve_by_elim using SimpleArith
```

이 모든 것을 축약 열을 풀기 위한 전용 택틱으로 묶을 수 있습니다. 이 택틱을 `normalize`라고 부르겠습니다.

```lean
syntax "normalize" " using " ident,+ : tactic

macro_rules
  | `(tactic| normalize using $xs,*) =>
    `(tactic|
      first
      | apply Multi.refl
      | (apply Multi.step
         · solve_by_elim (maxDepth := 15) (constructor := false) only using $xs,*
         · normalize using $xs,*))
```

짜잔!

```lean
example : (.p (.c 3) (.p (.c 3) (.c 4))) ⟶* (.c 10) := by
  normalize using SimpleArith
```

:::::full
::::exercise (rating := 1) (name := "normalize_ex")
`normalize` 택틱을 사용해 다음을 증명하세요. 항 `e'`은 직접 제시해야 합니다.

```lean
theorem normalize_ex :
    exists e', (.p (.c 3) (.p (.c 2) (.c 1))) ⟶* e' ∧ IsValue e' := by
  solution!
    exists (.c 6); constructor
    · normalize using SimpleArith
    · constructor
```

:::gradeTheorem 1 normalize_ex
:::

::::
:::::

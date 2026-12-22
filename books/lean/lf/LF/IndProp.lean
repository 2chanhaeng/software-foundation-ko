import SFLMeta

import LF.Logic
import LF.CustomTactics

open Verso.Genre Manual
open SFLMeta

#doc (Manual) "IndProp: 귀납적으로 정의된 명제" =>
%%%
tag := "IndProp"
htmlSplit := .never
file := some "IndProp"
%%%

:::instructors
```
Making time for at least a bit of discussion of ProofObjects is
pretty important, even if you don't go into it in detail.  Entirely
skipping this material leads to needless confusion and beating
around the bush in later discussions.
```
:::

:::dev BeforeNextRelease
This chapter needs more (and better!) quizzes
:::

```importBlock
import LF.Logic
import LF.CustomTactics
```

:::dev "Mike Hicks (mwhicks1)"
It would be convenient to declare the variables below so that inline
prose throughout this chapter can use `n`, `n'`, `m`, `m'`, `k`, `α`,
`x`, `y`, `l`, `l₁`, `l₂`, and `l₃` without repeating their type
annotations, but the same problem described in {ref "Logic"}[Logic]
applies: an unused `variable` is silently added to the local context
in basically every proof from here on, even when the theorem never
mentions it, which makes theorem hover-overs in the HTML book
unusable. Until we have a way to declare variables visible only for
inline prose (rather than for every `lean` block), we leave this
commented out:

```
-- variable
--   (n n' m m' k : Nat)
--   (α : Type)
--   (x y : α)
--   (l l₁ l₂ l₃ : List α)
```
:::

# 귀납적으로 정의된 명제

{ref "Logic"}[Logic] 장에서는 논리곱, 논리합, 존재 양화를 비롯해 명제를 적는 여러 방법을 살펴보았습니다.

이 장에서는 또 하나의 새로운 도구를 더합니다. 바로 _귀납적으로 정의된 명제_입니다.

먼저 몇 가지 예부터 보겠습니다...

## 예: 콜라츠 추측

_콜라츠 추측_(Collatz Conjecture)은 정수론에서 유명한 미해결 문제입니다.

진술 자체는 꽤 간단합니다. 먼저 수에 대한 함수 `collatzStep`을 다음과 같이 정의합니다.

```lean
def div2 (n : Nat) : Nat :=
  match n with
  | 0      => 0
  | 1      => 0
  | n' + 2 => div2 n' + 1

def collatzStep (n : Nat) : Nat :=
  bif n.even then div2 n
  else (3 * n) + 1
```

:::slidebreak
:::

다음으로, 주어진 시작 수에 {lean}`collatzStep`을 거듭 적용하면 어떻게 되는지 살펴봅니다. 예를 들어 {lean}`collatzStep 12`는 {lean}`6`이고 {lean}`collatzStep 6`은 {lean}`3`이므로, {lean}`collatzStep`을 거듭 적용하면 `12, 6, 3, 10, 5, 16, 8, 4, 2, 1`이라는 수열을 얻습니다.

마찬가지로 {lean}`19`에서 시작하면 `19, 58, 29, 88, 44, 22, 11, 34, 17, 52, 26, 13, 40, 20, 10, 5, 16, 8, 4, 2, 1`이라는 더 긴 수열을 얻습니다.

두 수열 모두 결국 {lean}`1`에 도달합니다. 콜라츠가 던진 질문은 이것입니다. _어떤_ 양의 자연수에서 시작하더라도 그 수열이 결국 {lean}`1`에 도달한다고 보장할 수 있을까요?

이 질문을 Lean으로 형식화하려면, 이런 수열이 `1`에 도달하기까지 걸리는 전체 단계 수를 계산하는 재귀 _함수_를 정의해 보려 할 수도 있습니다. 이 정의는 일반적인 프로그래밍 언어로는 얼마든지 쓸 수 있지만, Lean의 종료 검사기는 이 정의를 거부합니다. 재귀 호출의 인자인 `collatzStep n`이 `n`보다 "명백히 작지" 않기 때문입니다.

```lean -keep +error (name := reaches1In)
def reaches1In (n : Nat) : Nat :=
  bif n == 1 then 0
  else 1 + reaches1In (collatzStep n)
```

```leanOutput reaches1In
fail to show termination for
  reaches1In
with errors
failed to infer structural recursion:
Cannot use parameter n:
  failed to eliminate recursive application
    reaches1In (collatzStep n)


failed to prove termination, possible solutions:
  - Use `have`-expressions to prove the remaining goals
  - Use `termination_by` to specify a different well-founded relation
  - Use `decreasing_by` to specify your own tactic for discharging this kind of goal
n : Nat
⊢ collatzStep n < n
```

사실 이것은 쓸데없는 제약이 아닙니다. Lean의 함수는 논리적 일관성을 보장하기 위해 전함수여야 합니다.

게다가 더 영리한 종료 검사기를 고안한다고 해서 해결되는 문제도 아닙니다. 이 함수가 전함수인지 판정하는 일은 콜라츠 추측을 해결하는 일과 같기 때문입니다!

:::slidebreak
:::

또 다른 방법으로, "콜라츠 수열에서 결국 {lean}`1`에 도달한다"는 개념을 수에 대한 _재귀적으로 정의된 성질_ `CollatzHoldsFor : Nat → Prop`으로 표현해 볼 수도 있습니다. 이것 역시 종료 검사기가 거부합니다. 원칙적으로는 적절한 증명을 제시해서 `div2 n`이 `n`보다 작다는 것을 Lean에게 납득시킬 수 있습니다. 하지만 `(3 * n) + 1`이 `n`보다 작다고 납득시킬 수는 여전히 없습니다!

```lean -keep +error (name := CollatzHoldsFor)
def CollatzHoldsFor (n : Nat) : Prop :=
  match n with
  | 0 => False
  | 1 => True
  | _ => bif n.even then CollatzHoldsFor (div2 n)
                   else CollatzHoldsFor ((3 * n) + 1)
```

```leanOutput CollatzHoldsFor
fail to show termination for
  CollatzHoldsFor
with errors
failed to infer structural recursion:
Cannot use parameter n:
  failed to eliminate recursive application
    CollatzHoldsFor (div2 n)


failed to prove termination, possible solutions:
  - Use `have`-expressions to prove the remaining goals
  - Use `termination_by` to specify a different well-founded relation
  - Use `decreasing_by` to specify your own tactic for discharging this kind of goal
n x✝ : Nat
⊢ div2 n < x✝
```

:::slidebreak
:::

다행히 다른 방법이 있습니다. "콜라츠 수열에서 결국 {lean}`1`에 도달한다"는 개념을 수에 대한 _귀납적으로 정의된 성질_로 표현하는 것입니다. 직관적으로 말하면 이 성질은 규칙들의 집합으로 정의됩니다.

```display +centered
              ─────────────────── (one)
               CollatzHoldsFor 1

n.even = true     CollatzHoldsFor (div2 n)
─────────────────────────────────────────── (even)
               CollatzHoldsFor n

n.even = false    CollatzHoldsFor ((3 * n) + 1)
─────────────────────────────────────────────── (odd)
               CollatzHoldsFor n
```

따라서 어떤 수 `n`이 콜라츠 수열에서 결국 {lean}`1`에 도달함을 증명하는 방법은 세 가지입니다.
- `n`이 {lean}`1`이다.
- `n`이 짝수이고 `div2 n`이 결국 {lean}`1`에 도달한다.
- `n`이 홀수이고 `(3 * n) + 1`이 결국 {lean}`1`에 도달한다.

:::slidebreak
:::

이 규칙들로 (유한한) 유도를 구성하면 어떤 수가 {lean}`1`에 도달함을 증명할 수 있습니다. 예를 들어 다음은 {lean}`12`가 {lean}`1`에 도달함을 증명하는 유도입니다(짝수·홀수에 관한 전제는 생략했습니다).

```display +centered
─────────────────────── (one)
  CollatzHoldsFor 1
─────────────────────── (even)
  CollatzHoldsFor 2
─────────────────────── (even)
  CollatzHoldsFor 4
─────────────────────── (even)
  CollatzHoldsFor 8
─────────────────────── (even)
  CollatzHoldsFor 16
─────────────────────── (odd)
  CollatzHoldsFor 5
─────────────────────── (even)
  CollatzHoldsFor 10
─────────────────────── (odd)
  CollatzHoldsFor 3
─────────────────────── (even)
  CollatzHoldsFor 6
─────────────────────── (even)
  CollatzHoldsFor 12
```

:::slidebreak
:::

Lean에서 형식적으로는 `CollatzHoldsFor` 성질을 _귀납적으로 정의_합니다.

```lean
inductive CollatzHoldsFor : Nat → Prop where
  | one  : CollatzHoldsFor 1
  | even {n : Nat} (h₁ : n.even = true)
    (h₂ : CollatzHoldsFor (div2 n)) : CollatzHoldsFor n
  | odd  {n : Nat} (h₁ : n.even = false)
    (h₂ : CollatzHoldsFor ((3 * n) + 1)) : CollatzHoldsFor n
```

::::full
여기서 한 일은 Lean의 `inductive` 정의 메커니즘을 사용해 "콜라츠가 ...에 대해 성립한다"는 성질을, 그것이 성립할 수 있는 서로 다른 세 가지 방식을 진술함으로써 규정한 것입니다. (1) 콜라츠는 {lean}`1`에 대해 성립한다. (2) 콜라츠가 `div2 n`에 대해 성립하고 `n`이 짝수이면 콜라츠는 `n`에 대해 성립한다. (3) 콜라츠가 `(3 * n) + 1`에 대해 성립하고 `n`이 홀수이면 콜라츠는 `n`에 대해 성립한다. 이 Lean 정의는 위에서 비형식적으로 적은 세 규칙에 그대로 대응합니다.
::::

:::slidebreak
:::

이제 특정한 수에 대해서는 콜라츠 수열이 {lean}`1`에 도달함을 증명할 수 있습니다(이것이 어떻게 동작하는지는 이 장 뒷부분에서 더 자세히 살펴봅니다). 각 단계에서는 규칙 하나를 적용하고, 짝수 여부에 관한 불리언 전제를 {tactic}`rfl`로 처리합니다. 그다음 재귀적인 전제는 커널이 축약해 줍니다. 예를 들어 {lean}`CollatzHoldsFor (div2 12)`는 {lean}`CollatzHoldsFor 6`이 되는 식입니다.

```lean
example : CollatzHoldsFor 12 := by
  apply CollatzHoldsFor.even;  rfl
  apply CollatzHoldsFor.even;  rfl
  apply CollatzHoldsFor.odd;   rfl
  apply CollatzHoldsFor.even;  rfl
  apply CollatzHoldsFor.odd;   rfl
  apply CollatzHoldsFor.even;  rfl
  apply CollatzHoldsFor.even;  rfl
  apply CollatzHoldsFor.even;  rfl
  apply CollatzHoldsFor.even;  rfl
  exact CollatzHoldsFor.one
```

:::slidebreak
:::

그러면 콜라츠 추측은 _임의의_ 양수에서 시작하는 수열이 {lean}`1`에 도달한다는 진술이 됩니다.

```lean
def Collatz := ∀ n : Nat, n ≠ 0 → CollatzHoldsFor n
```

이 추측을 증명하는 데 성공한다면 정수론 학자로서 밝은 미래가 기다리고 있을 겁니다! 하지만 너무 오래 매달리지는 마세요. [1937년부터 풀리지 않은 문제](https://en.wikipedia.org/wiki/Collatz_conjecture)니까요.

:::dev "Chris Henson (@chenson2018)"
We may want to add an exercise later proving false if one assumes
Collatz' conjecture without the `n ≠ 0` assumption. We had that
mistake in the script for years and no one noticed, wow!

```lean
theorem Collatz0' {n : Nat} (h₀ : n = 0) : ¬ CollatzHoldsFor n := by
  intro h
  induction h with
  | one => contradiction
  | even _ _ ih => apply ih; rw [h₀]; dsimp [div2]
  | odd h _ _ => rw [h₀] at h; dsimp [Nat.even] at h; contradiction

theorem Collatz0 : ¬ (∀ n, CollatzHoldsFor n) := by
  intro h; apply Collatz0'; rfl; apply h
```
:::

## 예: 수를 비교하는 이항 관계
%%%
tag := "le-example"
%%%

집합 `α` 위의 이항 _관계_는 Lean 타입 `α → α → Prop`을 가집니다. 이는 `α`의 두 원소로 매개변수화된 명제들의 모임, 즉 `α`의 원소 쌍에 관한 명제입니다.

예를 들어 {name}`Nat` 위의 익숙한 이항 관계로 "작거나 같다" 관계인 `Le : Nat → Nat → Prop`이 있는데, 다음 두 규칙으로 귀납적으로 정의할 수 있습니다.

```display +centered
  ─────── (le_refl)
  Le n n

  Le n m
──────────── (le_step)
Le n (m + 1)
```

::::full
이 규칙들은 어떤 수가 다른 수보다 작거나 같음을 보이는 방법이 두 가지라고 말합니다. 두 수가 같은 수임을 확인하거나, 두 번째 수가 `m + 1` 꼴일 때 첫 번째 수가 `m`보다 작거나 같다는 증거를 제시하는 것입니다.
::::

```lean
namespace LePlayground

inductive Le : Nat → Nat → Prop where
  | refl {n : Nat}                : Le n n
  | step {n m : Nat} (h : Le n m) : Le n (m + 1)

scoped infix:50 (priority := high) " ≤ " => Le
```

::::full
이 정의는 {ref "Basics"}[Basics]에서 정의한 불리언 함수 {name}`Nat.ble`보다 조금 더 간단하고 우아합니다. 늘 그렇듯 {name}`Le`와 {name}`Nat.ble`은 동치이며, 이에 관한 연습문제가 뒤에 나옵니다.
::::

```lean
example : 3 ≤ 5 := by
  apply Le.step; apply Le.step; exact Le.refl

end LePlayground
```

## 예: 추이 폐포

또 다른 예를 봅시다. 관계 `r`의 _추이 폐포_(transitive closure)는 `r`을 포함하면서 추이적인 가장 작은 관계입니다. 이는 다음 두 규칙으로 정의할 수 있습니다.

```display +centered
              r x y
         ─────────────── (t_step)
         TransGen r x y

TransGen r x y    TransGen r y z
──────────────────────────────────── (t_trans)
         TransGen r x z
```

Lean으로는 다음과 같습니다.

```lean
inductive TransGen {α : Type} (r : α → α → Prop) : α → α → Prop where
  | step {x y : α} (h : r x y) : TransGen r x y
  | trans {x y z : α}
    (h₁ : TransGen r x y)
    (h₂ : TransGen r y z) :
    TransGen r x z
```

"Gen"은 "generated by"("…로 생성된")의 줄임말입니다. 즉 `TransGen r`은 `r`로 생성되는 가장 작은 추이적 관계를 뜻합니다.

:::slidebreak
:::

예를 들어, 한 무리의 사람들 사이에 "부모" 관계를 정의한다고 해 봅시다...

```lean
inductive Person : Type where
  | sage
  | cleo
  | ridley
  | moss

inductive ParentOf : Person → Person → Prop where
  | sage_cleo : ParentOf .sage .cleo
  | sage_ridley : ParentOf .sage .ridley
  | cleo_moss : ParentOf .cleo .moss
```

:::ignore
```lean -show
open Person
```
:::

::::full
이 예에서 {name}`sage`는 {name}`cleo`와 {name}`ridley` 둘 다의 부모이고, {name}`cleo`는 {name}`moss`의 부모입니다.
::::

{name}`ParentOf` 관계는 추이적이지 않지만, 그 추이 폐포로 "조상" 관계를 정의할 수 있습니다.

```lean
def AncestorOf : Person → Person → Prop := TransGen ParentOf
```

다음은 {name}`sage`가 {name}`moss`의 조상임을 보이는 유도입니다.

```display +centered
 ——————————————————— (sage_cleo) ——————————————————— (cleo_moss)
 ParentOf .sage .cleo            ParentOf .cleo .moss
————————————————————— (step)    ————————————————————— (step)
AncestorOf .sage .cleo          AncestorOf .cleo .moss
———————————————————————————————————————————————————— (trans)
                AncestorOf .sage .moss
```

```lean
example : AncestorOf .sage .moss := by
  apply TransGen.trans
  · apply TransGen.step; apply ParentOf.sage_cleo
  · apply TransGen.step; apply ParentOf.cleo_moss
```

:::dev "Chris Henson"
A simple exercise could be nice here?
:::

::::full
관계 `r`이 결정 가능하더라도 그 추이 폐포를 계산하는 일은 결정 불가능할 수 있습니다(예를 들어 아래에서 볼 `CollatzStep` 관계가 그런 경우인데, 그 폐포가 바로 `CollatzStepMulti`입니다). 그러므로 일반적으로 추이 폐포를 불리언 함수로 정의하리라고 기대할 수는 없습니다. 다행히 Lean에서는 추이 폐포를 귀납적 관계로 정의할 수 있습니다.

이항 관계의 추이 폐포는 일반적으로 1차 논리로 표현할 수 없습니다({ref "Logic"}[Logic] 장 참고). 그렇게 하려면 관계 자체에 대해 양화해야 하기 때문입니다. 하지만 Lean의 논리는 그보다 훨씬 강력해서(거기서 보았듯이 고차 논리입니다) 이런 귀납적 관계를 쉽게 정의할 수 있습니다.
::::

## 예: 반사 추이 폐포

또 다른 예로, 관계 `r`의 _반사 추이 폐포_(reflexive and transitive closure)는 `r`을 포함하면서 반사적이고 추이적인 가장 작은 관계입니다. 이는 다음 세 규칙으로 정의할 수 있습니다({name}`TransGen`에 반사성 규칙을 더한 것입니다).

```display +centered
                   r x y
         ——————————————————————— (step)
           ReflTransGen r x y

         ——————————————————————— (refl)
           ReflTransGen r x x

   ReflTransGen r x y    ReflTransGen r y z
—————————————————————————————————————————————— (trans)
           ReflTransGen r x z
```

```lean
inductive ReflTransGen {α : Type} (r : α → α → Prop) : α → α → Prop where
  | step {x y : α} (h : r x y) : ReflTransGen r x y
  | refl {x : α} : ReflTransGen r x x
  | trans {x y z : α}
    (h₁ : ReflTransGen r x y)
    (h₂ : ReflTransGen r y z) :
    ReflTransGen r x z
```

:::slidebreak
:::

예를 들어, 이것을 이용하면 콜라츠 추측을 동치인 다른 방식으로 정의할 수 있습니다. 먼저 "콜라츠 단계 함수" {name}`collatzStep`에 대응하는 이항 관계를 정의합니다.

```lean
def CollatzStep (n m : Nat) : Prop := collatzStep n = m
```

이 콜라츠 단계 관계를 반사 추이 폐포 연산과 함께 사용하면, 수 `n`이 0번 이상의 콜라츠 단계를 거쳐 다른 수 `m`에 도달함을 표현하는 _콜라츠 다단계_ 관계를 정의할 수 있습니다.

```lean
def CollatzStepMulti (n m : Nat) : Prop := ReflTransGen CollatzStep n m
def Collatz' : Prop := ∀ (n : Nat), n ≠ 0 → CollatzStepMulti n 1
```

::::full
{name}`ReflTransGen`을 써서 정의한 이 {name}`CollatzStepMulti` 관계에서는, 직접 정의한 {name}`CollatzHoldsFor` 관계의 일자형 유도보다 더 흥미로운 유도가 가능합니다.

```display +centered
collatzStep 16 = 8          collatzStep 8 = 4          collatzStep 4 = 2          collatzStep 2 = 1
────────────────── (step)   ───────────────── (step)   ───────────────── (step)   ───────────────── (step)
CollatzStepMulti 16 8       CollatzStepMulti 8 4       CollatzStepMulti 4 2       CollatzStepMulti 2 1
──────────────────────────────────────────── (trans)   ─────────────────────────────────────────── (trans)
              CollatzStepMulti 16 4                                  CollatzStepMulti 4 1
              ───────────────────────────────────────────────────────────────────────── (trans)
                                     CollatzStepMulti 16 1
```
::::

::::::full
:::::exercise (rating := 1) (name := "EqvGen") (optional := true) (manual := true)
`r`의 반사적이고 대칭적이며 추이적인 폐포를 정의하려면 위의 {name}`ReflTransGen` 정의를 어떻게 고쳐야 할까요?

참고로, 관계의 반사적이고 대칭적이며 추이적인 폐포를 그 관계의 _동치 폐포_(equivalence closure)라고도 합니다.

```lean
-- SOLUTION
inductive EqvGen {α : Type} (r : α → α → Prop) : α → α → Prop where
  | refl {x : α} : EqvGen r x x
  | step {x y : α} (h : r x y) : EqvGen r x y
  | sym {x y : α}
    (h : EqvGen r y x) :
    EqvGen r x y
  | trans {x y z : α}
    (h₁ : EqvGen r x y)
    (h₂ : EqvGen r y z) :
    EqvGen r x z
-- END SOLUTION
```
:::::

::::::

## 예: 순열

익숙한 수학 개념인 _순열_도 귀납적 관계로 우아하게 정식화할 수 있습니다. 간단하게 하기 위해 원소가 정확히 세 개인 리스트의 순열에만 집중해 봅시다.

이런 순열은 다음 규칙들로 정의할 수 있습니다.

```display +centered
   ───────────────────────── (swap12)
   Perm3 [a, b, c] [b, a, c]

   ───────────────────────── (swap23)
   Perm3 [a, b, c] [a, c, b]

Perm3 l₁ l₂       Perm3 l₂ l₃
───────────────────────────── (trans)
         Perm3 l₁ l₃
```

예를 들어 `Perm3 [1, 2, 3] [3, 2, 1]`은 다음과 같이 유도할 수 있습니다.

```display +centered
───────────────────────── (swap12)  ─────────────────────── (swap23)
Perm3 [1, 2, 3] [2, 1, 3]            Perm3 [2, 1, 3] [2, 3, 1]
─────────────────────────────────────────────────────────────────(trans)    ───────────────────── (swap12)
Perm3 [1, 2, 3] [2, 3, 1]                                                    Perm3 [2, 3, 1] [3, 2, 1]
───────────────────────────────────────────────────────────────────────────────────────────────────────── (trans)
Perm3 [1, 2, 3] [3, 2, 1]
```

::::full
이 정의가 말하는 바는 다음과 같습니다.
- `l₁`의 첫 번째 원소와 두 번째 원소를 맞바꿔 `l₂`를 얻을 수 있으면 `l₂`는 `l₁`의 순열이다.
- `l₁`의 두 번째 원소와 세 번째 원소를 맞바꿔 `l₂`를 얻을 수 있으면 `l₂`는 `l₁`의 순열이다.
- `l₂`가 `l₁`의 순열이고 `l₃`이 `l₂`의 순열이면 `l₃`은 `l₁`의 순열이다.
::::

:::slidebreak
:::

Lean에서는 `Perm3`을 다음과 같이 정의할 수 있습니다.

```lean
inductive Perm3 {α : Type} : List α → List α → Prop where
  | swap12 {x y z : α} : Perm3 [x, y, z] [y, x, z]
  | swap23 {x y z : α} : Perm3 [x, y, z] [x, z, y]
  | trans {l₁ l₂ l₃ : List α}
    (h₁₂ : Perm3 l₁ l₂)
    (h₂₃ : Perm3 l₂ l₃) :
    Perm3 l₁ l₃
```

::::::full
:::::exercise (rating := 1) (name := "perm") (optional := true) (manual := true)
이 정의에 따르면 `[1, 2, 3]`은 자기 자신의 순열일까요?

:::solution
Yes! Just apply {lean}`Perm3.swap12` twice (or {name}`Perm3.swap23` twice).
:::
:::::

::::::

## 예: 짝수 (또다시)

수 `n`이 짝수라는 명제를 진술하는 방법은 이미 두 가지를 보았습니다. 다음과 같이 말할 수 있습니다.

  (1) `Nat.even n = true` (재귀적인 불리언 함수 {name}`Nat.even`을 사용), 또는

  (2) `∃ k, n = Nat.double k` (존재 양화사를 사용).

:::slidebreak
:::

세 번째 방법은, 다음 두 규칙으로 짝수임을 _입증_할 수 있으면 그 수가 짝수라고 말하는 것입니다. 이 장에서는 이것을 간단한 예로 계속 사용하겠습니다.

```display +centered
  ────────── (zero)
    Even 0

    Even n
—————————————— (succ_succ)
  Even (n + 2)
```

::::full
직관적으로 이 규칙들은 다음을 말합니다.
- 수 {lean}`0`은 짝수이다.
- `n`이 짝수이면 `n + 2`도 짝수이다.

(이미 충분히 좋은 방법을 두 가지나 보았는데 짝수를 이런 식으로 또 정의하는 것이 좀 혼란스러워 보일 수도 있습니다. 이 정의는 단순하고 간결해서 계속 써먹기 편한 예일 뿐이고, 곧 위에서 본 더 흥미로운 예들로 돌아갈 것입니다.)
::::

이 새로운 짝수 정의가 어떻게 동작하는지 보기 위해, 이것으로 {lean}`4`가 짝수임을 보인다고 생각해 봅시다.

```display +centered
                 ──────── (zero)
                  Even 0
          ─────────────────────── (succ_succ)
          Even (.succ (.succ 0))
────────────────────────────────────────────── (succ_succ)
Even (.succ (.succ (.succ (.succ 0))))
```

::::full
말로 풀면, {lean}`4`가 짝수임을 보이려면 규칙 `succ_succ`에 의해 {lean}`2`가 짝수임을 보이면 충분합니다. 이것은 다시 {lean}`0`이 짝수임을 보일 수만 있다면 규칙 `succ_succ`로 보장됩니다. 그런데 이 마지막 사실은 `zero` 규칙에서 바로 나옵니다.
::::

:::slidebreak
:::

위의 비형식적인 짝수 정의를 형식적인 `inductive` 선언으로 옮길 수 있습니다. 여기서 "수가 짝수일 수 있는 방법" 하나하나가 각각의 생성자에 대응합니다.

```lean
inductive Even : Nat → Prop where
  | zero : Even 0
  | succ_succ {n : Nat} (h : Even n) : Even (n + 2)
```

::::terse
There are both similarities and a few differences between
inductive _properties_ like {name}`Even` and the inductive _types_ like
{name}`Nat` or {name}`List` that we have been using throughout the course:

```lean -keep +error
inductive List (α : Type) : Type where
  | nil                       : List α
  | cons (x : α) (l : List α) : List α
```

The most important difference is that the constructors of {name}`Even`,
{name}`Even.zero` and {name}`Even.succ_succ`, yield different types
({lean}`Even 0` and `Even (n + 2)`), whereas the {name}`List`
constructors both build `List α` values.
::::

::::full
이런 정의는 이전에 {name}`Nat`이나 {name}`List` 같은 귀납적 데이터 타입을 정의할 때 `inductive`를 쓰던 방식과 흥미롭게 다릅니다. 우선, 여기서 정의하는 것은 ({name}`Nat`처럼) {lean}`Type`도 아니고 ({name}`List`처럼) {lean}`Type`을 내놓는 함수도 아니며, {name}`Nat`에서 {lean}`Prop`으로 가는 함수, 즉 수의 성질입니다. 그런데 정말 새로운 점은 따로 있습니다. {name}`Even`의 {name}`Nat` 인자가 첫 줄의 콜론 _오른쪽_에 나오기 때문에, 생성자마다 그 타입에서 이 인자가 _서로 다른_ 값을 가질 수 있다는 것입니다. {lean}`Even.zero`의 타입에서는 {lean}`0`이고, {lean}`Even.succ_succ`의 타입에서는 `(n + 2)`입니다. 따라서 각 생성자의 타입을 (콜론 뒤에) 명시적으로 적어야 하며, 각 생성자의 타입은 어떤 자연수 `n`에 대해 `Even n` 꼴이어야 합니다.

이와 달리 {name}`List`의 정의를 떠올려 봅시다.

```lean -keep +error
inductive List (α : Type) : Type where
  | nil
  | cons (x : α) (l : List α)
```

또는 (동치이지만 더 명시적으로)

```lean -keep +error
inductive List (α : Type) : Type where
  | nil                       : List α
  | cons (x : α) (l : List α) : List α
```

이 정의는 매개변수 `α`를 콜론 _왼쪽_에서 _전역적으로_ 도입하므로, {lean}`List.nil`과 {lean}`List.cons`의 결과는 같은 타입(즉 `List α`)이 될 수밖에 없습니다. 그런데 {name}`Even`을 정의할 때 {name}`Nat`을 콜론 왼쪽으로 옮기려 했다면 오류가 났을 것입니다.

```lean -keep +error (name := WrongEven)
inductive WrongEven (n : Nat) : Prop where
  | zero : WrongEven 0
  | succ_succ (h : WrongEven n) : WrongEven (.succ (.succ n))
```

```leanOutput WrongEven
Mismatched inductive type parameter in
  WrongEven 0
The provided argument
  0
is not definitionally equal to the expected parameter
  n

Note: The value of parameter `n` must be fixed throughout the inductive declaration. Consider making this parameter an index if it must vary.
```

`inductive` 정의에서 타입 생성자의 콜론 왼쪽에 있는 인자는 "매개변수"라고 하고, 오른쪽에 있는 인자는 "인덱스" 또는 "주석(annotation)"이라고 합니다.

예를 들어 `inductive List (α : Type) ...`에서 `α`는 매개변수이고, `inductive Even : Nat → Prop ...`에서 이름 없는 {name}`Nat` 인자는 인덱스입니다.
::::

:::slidebreak
:::

{name}`Even`의 귀납적 정의는 Lean 성질 `Even : Nat → Prop`과 함께 두 개의 "증거 생성자"를 정의하는 것으로 볼 수 있습니다.

```lean (name := Evens)
#check (Even)
#check Even.zero
#check Even.succ_succ
```

```leanOutput Evens
Even : Nat → Prop
```

```leanOutput Evens
Even.zero : Even 0
```

```leanOutput Evens
Even.succ_succ {n : Nat} (h : Even n) : Even (n + 2)
```

:::slidebreak
:::

이 증거 생성자들은 "짝수임에 대한 기본 증거"로 생각할 수 있으며, 나중에 이미 증명된 정리처럼 사용할 수 있습니다. 특히 Lean의 {tactic}`apply` 택틱과 {tactic}`exact` 택틱에 생성자 이름을 주어 특정한 수에 대한 {name}`Even`의 증거를 얻을 수 있고...

```lean
namespace Even

example : Even 4 := by
  apply succ_succ; apply succ_succ; exact zero
```

... 함수 적용 구문으로 여러 생성자를 조합할 수도 있으며...

```lean
example : Even 4 := by
  exact succ_succ (succ_succ zero)
```

... 앞에서 본 {tactic}`constructor` 택틱으로 알맞은 귀납 생성자를 고를 수도 있습니다.

```lean
example : Even 4 := by
  constructor; constructor; constructor
```

이런 식으로 {name}`Even`이 들어간 가설이 있는 정리도 증명할 수 있습니다.

```lean
theorem plus4 (n : Nat) (h : Even n) : Even (4 + n) := by
  rw [Nat.add_comm]
  exact (succ_succ (succ_succ h))
```

::::::full
:::::exercise (rating := 1) (name := "double")
```lean
theorem double (n : Nat) : Even n.double := by
  solution!
    induction n with
    | zero =>
      rw [Nat.double_zero]; exact zero
    | succ n ih =>
      rw [Nat.double_succ]; exact succ_succ ih
```

:::gradeTheorem 1 double
:::
:::::

::::::

```lean
end Even
```

## 순열의 증거 구성하기

마찬가지로 증거 생성자들을 적용해 {lean}`Perm3 [1, 2, 3] [3, 2, 1]`의 증거를 얻을 수 있습니다.

```lean
namespace Perm3

theorem rev : Perm3 [1, 2, 3] [3, 2, 1] := by
  apply trans (l₂ := [2, 3, 1])
  · apply trans (l₂ := [2, 1, 3])
    · apply swap12
    · apply swap23
  · apply swap12
```

:::slidebreak
:::

이번에도 함수 적용 구문으로 여러 생성자를 조합하는 동치인 방법을 쓸 수 있습니다. (Lean 타입 검사기는 문맥에서 분명하면 타입뿐 아니라 {name}`Nat` 값과 {name}`List` 값도 추론할 수 있다는 점에 유의하세요.)

```lean
theorem rev' : Perm3 [1, 2, 3] [3, 2, 1] := by
  exact (trans (trans swap12 swap23) swap12)
```

그러니 위에서 그린 비형식적 유도 트리는 형식적으로 일어나는 일과 그리 동떨어져 있지 않습니다. 형식적으로는 증거 생성자를 사용해 _증거 트리_를 만드는 것인데, 이는 {name}`Nat`, {name}`List`, 이진 트리 등 데이터 타입의 생성자로 만들던 유한한 트리와 비슷합니다.

::::::full
:::::exercise (rating := 1) (name := "Perm3")
```lean
theorem ex1 : Perm3 [1, 2, 3] [2, 3, 1] := by
  solution!
    apply trans (l₂ := [2, 1, 3])
    · apply swap12
    · apply swap23

theorem refl (α : Type) (a b c : α) : Perm3 [a, b, c] [a, b, c] := by
  solution!
    apply trans (l₂ := [b, a, c])
    · apply swap12
    · apply swap12
```

:::gradeTheorem "0.5" Perm3.ex1 Perm3.refl
:::
:::::

::::::

```lean
end Perm3
```

# 증명에서 증거 사용하기

수가 짝수라는 증거를 _구성_하는 것 말고도, 그런 증거를 _분해_하여 그것이 어떻게 만들어졌을 수 있는지에 대해 추론할 수도 있습니다. 즉, {ref "Logic"}[Logic] 장에서 말한 의미로 {name}`Even`의 증거를 _도입_할 수도 있고 _제거_할 수도 있습니다.

`inductive` 선언으로 {name}`Even`을 정의하면, Lean은 생성자 {name}`Even.zero`와 {name}`Even.succ_succ`이 어떤 수가 {name}`Even`이라는 증거를 만드는 타당한 방법이라는 것뿐 아니라, 이 두 생성자가 수가 {name}`Even`이라는 증거를 만드는 _유일한_ 방법이라는 것도 알게 됩니다.

:::slidebreak
:::

다시 말해, 누군가 명제 `Even n`에 대한 증거 `e`를 준다면 `e`는 다음 둘 중 하나여야 함을 압니다.

  - `e = Even.zero`이고 `n = 0`이거나,
  - `e = Even.succ_succ n' e'`이고 `n = n' + 2`입니다. 여기서 `e'`은 `Even n'`에 대한 증거입니다.

::::full
이로 미루어 보면 `Even n` 꼴의 가설도 귀납적으로 정의된 자료 구조를 다룰 때와 거의 같은 방식으로 분석할 수 있어야 합니다. 특히 그런 증거에 대해 _경우 분석_이나 _귀납법_으로 논증할 수 있어야 합니다. 이것이 실제로 무슨 뜻인지 몇 가지 예를 통해 살펴봅시다.
::::

::::terse
This suggests that it should be possible to do _case
analysis_ and even _induction_ on evidence of evenness...
::::

## 증거 분해와 역전

::::full
수 `n`이 들어간 어떤 사실을 증명하는 중이고 가설로 `Even n`이 주어졌다고 해 봅시다. 우리는 이미 {tactic}`cases`나 {tactic}`induction`으로 `n`에 대한 경우 분석을 하여, `n = 0`인 경우와 어떤 `n'`에 대해 `n = n' + 1`인 경우에 대해 각각 하위 목표를 만드는 방법을 알고 있습니다. 하지만 어떤 증명에서는 그 대신 `Even n`에 대한 증거를 _직접_ 분석하고 싶을 수도 있습니다.

이런 증명에 쓸 도구로, 위에서 `Even n`의 증거에 대해 직관적으로 설명한 내용을 {tactic}`cases`를 이용해 형식화할 수 있습니다.
::::

::::terse
We can prove our characterization of evidence for `Even n`,
using {tactic}`cases`.
::::

```lean
theorem Even.inversion (n : Nat) (h : Even n) :
    (n = 0) ∨ ∃ n', n = n' + 2 ∧ Even n' := by
  cases h with
  | zero => left; rfl
  | @succ_succ n h => right; exists n
```

이런 사실을 흔히 "역전 보조정리"라고 부릅니다. 주어진 정보를 "역전"하여 그것이 유도되었을 수 있는 서로 다른 모든 방식에 대해 추론할 수 있게 해 주기 때문입니다.

::::::full
:::::exercise (rating := 1) (name := "le_inversion")
`Le`에 대해서도 비슷한 역전 보조정리를 증명해 봅시다.

```lean
namespace LePlayground

theorem le_inversion (n m : Nat) (h : n ≤ m) :
    (n = m) ∨ (∃ m', m = m' + 1 ∧ n ≤ m') := by
  solution!
    cases h with
    | refl => left; rfl
    | @step m h => right; exists m
```

:::gradeTheorem 1 le_inversion
:::
:::::

```lean
end LePlayground
```
::::::

::::quiz
이 목표를 증명하려면 어떤 택틱이 필요할까요?

```display
∀ (n : Nat), Even n → n = 1 → true = false
```

(A) {tactic}`cases`
(B) {tactic}`contradiction`
(C) {tactic}`cases`와 {tactic}`contradiction` 둘 다
(D) 이 택틱들만으로는 목표를 풀 수 없습니다.

:::quizSolution
```lean
example (n : Nat) (hEven : Even n) (h : n = 1) : true = false := by
  cases hEven with
  | zero => contradiction
  | succ_succ => injection h; contradiction
```
:::
::::

위에서 증명한 역전 보조정리를 사용해 증명의 구조를 잡을 수 있습니다.

```lean
theorem Even.of_succ_succ (n : Nat) (h : Even (n + 2)) : Even n := by
  apply inversion at h
  obtain ⟨⟨⟩⟩ | ⟨n', ⟨h₁, h₂⟩⟩ := h
  injections h₁ heq
  subst heq
  exact h₂
```

::::full
역전 보조정리가 {name}`Even`을 증명하는 두 방식에 대응하는 두 하위 목표를 만들어 낸다는 점을 눈여겨보세요. 첫 번째 하위 목표는 모순이므로 {tactic}`contradiction`으로 해치웁니다. 두 번째 하위 목표에서는 {tactic}`injections`와 {tactic}`subst`를 사용합니다. {tactic}`subst` 택틱은 등식 `x = t`를 받아 문맥의 가설들과 목표에서 `x`를 `t`로 바꾼 다음, 그 등식을 문맥에서 없앱니다.

우리는 이 공통 패턴을 뽑아낸 {tactic}`inversion`이라는 편리한 택틱을 정의해 두었습니다. 덕분에 `inductive` 정의를 만들 때마다 역전 보조정리를 일일이 진술하고 증명하는 수고를 덜 수 있습니다. ({tactic}`inversion`을 어떻게 구현했는지는 이 과정의 범위를 벗어납니다. Lean은 사용자가 자신만의 택틱을 작성하는 데 쓸 수 있는 [_메타프로그래밍_ 기능](https://leanprover-community.github.io/lean4-metaprogramming-book/main/01_intro.html)을 제공하는데, 이 기능은 알고리즘으로 나타낼 수 있는 추론 단계라면 거의 무엇이든 구현할 수 있을 만큼 강력합니다.)

여기서 {tactic}`inversion` 택틱은 (1) `n = 0`인 첫 번째 경우는 해당하지 않으며 (2) {name}`Even.succ_succ` 경우에 나타나는 `n'`이 `n`과 같아야 한다는 것을 알아낼 수 있습니다.

::::

:::slidebreak
:::

::::terse
Note: the {tactic}`subst` `h` rewrites both the hypotheses and the goal using
equation `h : x = t` from the context, and then drops `h`.

We've provided a handy tactic called {tactic}`inversion` that does
the work of our inversion lemma and more besides.
::::

```lean
example (n : Nat) (h : Even (n + 2)) : Even n := by
  inversion h; assumption
```

::::full
{tactic}`inversion` 택틱은 귀납적으로 정의된 성질이 들어간 "명백히 모순인" 가설에 폭발 원리를 적용할 수 있는데, 역전 보조정리로 같은 일을 하려면 조금 더 품이 듭니다. 비교해 보세요.

```lean
example : ¬ Even 1 := by
  intro h; apply Even.inversion at h
  obtain ⟨⟨⟩⟩ | ⟨n', ⟨h₁, h₂⟩⟩ := h
  injections

example : ¬ Even 1 := by
  intro h; inversion h
```
::::

::::::full
:::::exercise (rating := 1) (name := "inversion_practice")
다음 결과를 {tactic}`inversion`을 사용해 증명하세요. (더 연습하고 싶다면 역전 보조정리를 사용해서도 증명해 보세요.)

```lean
theorem Even.of_add_four {n : Nat} (h : Even (n + 4)) : Even n := by
  solution!
    inversion h with
    | succ_succ h' => apply of_succ_succ; exact h'
```

:::gradeTheorem 1 Even.of_add_four
:::

:::::

:::::exercise (rating := 1) (name := "even5_nonsense")
다음 결과를 {tactic}`inversion`을 사용해 증명하세요.

```lean
theorem Even.even5_nonsense (h : Even 5) : 2 + 2 = 9 := by
  solution!
    inversion h with
    | succ_succ h' =>
      inversion h' with
      | succ_succ h'' =>
        /- 모순입니다. 어느 생성자도 적용될 수 없으니까요... -/
        inversion h''
```

:::gradeTheorem 1 Even.even5_nonsense
:::
:::::

::::::

{ref "Logic"}[Logic] 장에서 보았듯이 동등성({name}`Eq`)도 그 자체로 귀납적으로 정의된 명제임을 떠올려 봅시다. 그러므로 {tactic}`inversion`은 동등성 명제에도 사용할 수 있습니다.

{tactic}`inversion`을 사용해 {ref "Tactics"}[Tactics] 장의 몇몇 정리를 다시 증명할 수 있습니다.

```lean
example (n m o : Nat) (h : [n, m] = [o, o]) : [n] = [m] := by
  inversion h; rfl

example (n : Nat) (h : n + 1 = 0) : 2 + 2 = 5 := by
  inversion h
```

우리가 사용하는 귀납적으로 정의된 명제에 대해서는 {tactic}`inversion`이 {tactic}`cases`와 거의 비슷하게 동작합니다. 즉, 가설이 속한 귀납 타입의 생성자들에 대해 경우 분석을 수행합니다. 하지만 인덱스가 있는 명제에 대해 경우 분석을 했더니 인덱스 사이에 _풀 수 없는_ 등식이 생기면, {tactic}`cases`는 아예 실패하는 반면 {tactic}`inversion`은 그런 등식을 문맥에 남겨 둡니다.

예를 들어 {tactic}`cases`는 `h`에 대해 곧바로 실패합니다.

```lean +error (name := elim_failed)
example (n : Nat) (h : Even (n * n)) :
  n * n = 0 ∨ ∃ m, n * n = m + 2 := by
  cases h
```

```leanOutput elim_failed
Dependent elimination failed: Failed to solve equation
  n.mul n = 0
```

반면 {tactic}`inversion`은 등식들을 문맥에 남겨 두므로, 그 등식들을 바로 사용할 수 있습니다.

```lean
example (n : Nat) (h : Even (n * n)) :
  n * n = 0 ∨ ∃ m, n * n = m + 2 := by
  inversion h with
  | zero => left; assumption
  | succ_succ m' _ _ _ => right; exists m'
```

:::full
{tactic}`inversion`을 이해하는 데 유용한 관점을 하나 소개합니다. 귀납적으로 정의된 가설 `h`에 대해 `inversion h`는 먼저 생성자마다 경우를 하나씩 만든 다음, `h`의 타입에 있는 인덱스를 이용해 불가능한 경우를 없애고 남은 경우들을 단순화합니다. 남은 경우들에서는 인덱스에 관한 등식을 풀어 어떤 식의 꼴을 확정하거나 어떤 변수를 치환합니다. 풀 수 없는 등식이 있으면 {tactic}`inversion`은 그것을 문맥에 남겨 두고, 우리는 증명의 나머지 부분에서 그 등식을 사용할 수 있습니다.
:::

::::quiz

이 목표를 증명하려면 {tactic}`apply`나 {tactic}`exact` 말고 어떤 택틱이 더 필요할까요?

```display
∀ n, Even (2 + n) → Even n
```

(A) {tactic}`inversion`
(B) {tactic}`inversion`, {tactic}`injections`
(C) {tactic}`inversion`, `rw [Nat.add_comm]`
(D) {tactic}`inversion`, `rw [Nat.add_comm]`, {tactic}`injections`

:::quizSolution
```lean
example (n : Nat) (h : Even (2 + n)) : Even n := by
  rw [Nat.add_comm] at h
  inversion h with | _ h => exact h
```
:::
::::

## 증거에 대한 귀납법

::::full
위의 {name}`Even.double` 연습문제를 이용하면, 새로운 짝수 개념이 앞의 두 개념으로부터 함의된다는 것을 쉽게 보일 수 있습니다. 사실 {ref "Logic"}[Logic] 장의 {name}`Nat.even_bool_prop`에 의해 앞의 두 개념이 서로 동치라는 것은 이미 알고 있습니다. `Nat.Even`, `Even`, `Nat.even`이 모두 일치함을 보이려면 다음 보조정리만 있으면 됩니다.
::::

::::terse
Let's try to show that our new notion of evenness implies
our earlier notion (the one based on {name}`Nat.double`).
::::

:::full
`n`에 대한 {tactic}`cases`나 {tactic}`induction`으로 진행해 볼 수도 있습니다. 하지만 전제에 {name}`Even`이 언급되어 있으므로 이 전략은 가망이 없어 보입니다. (앞에서 지적했듯이) 귀납 가설이 `n - 1`(이것은 짝수가 _아닙니다_!)에 대해 말하게 되기 때문입니다. 그러니 {name}`Even`에 대한 증거에 먼저 {tactic}`inversion`을 시도해 보는 편이 나아 보입니다.
:::

```lean +error
example (n : Nat) (h : Even n) : Nat.Even n := by
  inversion h with
  | zero => exists 0 -- 첫 번째 경우는 자명하게 풀립니다.
  | succ_succ n' h' =>
```

안타깝게도 두 번째 경우는 더 어렵습니다. `∃ n₀, n' + 2 = double n₀`을 보여야 하는데, 쓸 수 있는 가정은 `Even n'`이 성립한다는 `h'`뿐입니다. 다시 말해, 여기서 필요한 것은 바로 지금 증명하려는 결과를 더 작은 증거 `h'`에 적용한 것입니다.

이 이야기가 익숙하게 느껴진다면 우연이 아닙니다. {ref "Induction"}[Induction] 장에서도 귀납법이 필요한 결과를 경우 분석으로 증명하려다 비슷한 문제를 만났습니다. 그리고 이번에도 해법은... 귀납법입니다!

::::full
증거에 대한 {tactic}`induction`의 동작은 데이터에 대한 동작과 같습니다. Lean은 그 증거를 만드는 데 쓰였을 수 있는 생성자마다 하위 목표를 하나씩 만들고, 해당 성질이 재귀적으로 나타나는 곳마다 귀납 가설을 하나씩 제공합니다.

`n`에 대한 어떤 성질이 모든 짝수(즉 `Even n`이 성립하는 수)에 대해 성립함을 증명하려면 `Even n`에 대한 귀납법을 쓸 수 있습니다. 그러려면 `Even n`이 구성되었을 수 있는 두 가지 방식에 대응하는 두 가지를 증명해야 합니다. {lean}`Even.zero`로 구성되었다면 `n = 0`이고, 그 성질은 {lean}`0`에 대해 성립해야 합니다. {lean}`Even.succ_succ`으로 구성되었다면 `Even n`의 증거는 `Even.succ_succ n' h'` 꼴이며, 여기서 `n = n' + 2`이고 `h'`은 `Even n'`에 대한 증거입니다. 이 경우 귀납 가설은 우리가 증명하려는 성질이 `n'`에 대해 성립한다고 말해 줍니다.
::::

그 보조정리를 다시 증명해 봅시다.

```lean
theorem Even.nat_even (n : Nat) (h : Even n) : Nat.Even n := by
  induction h with
  | zero => exists 0 -- (`0 = double 0`은 `exists`가 마지막에 시도하는 `rfl`로 해결됩니다)
  | succ_succ h' ih =>
    let ⟨k, hk⟩ := ih
    exists k + 1; rw [Nat.double_succ, hk]
```

::::full
여기서 Lean이 `h`, 즉 {name}`Even`의 정의 안에서 자기 자신이 재귀적으로 나타나는 유일한 곳에 대응하는 `ih`를 만들어 냈음을 볼 수 있습니다. `h'`이 `n'`을 언급하므로, 귀납 가설은 `n`이나 다른 수가 아니라 `n'`에 대해 말합니다.
::::

::::::full
이제 짝수의 두 번째 정의와 세 번째 정의가 동치임이 따라 나옵니다.

```lean
theorem Even.iff_nat_even (n : Nat) : Even n ↔ Nat.Even n := by
  apply Iff.intro
  · intro h; exact nat_even _ h
  · intro ⟨k, hk⟩; rw [hk]; exact double k
```

뒤의 장들에서 보겠지만, 증거에 대한 귀납법은 여러 분야에서, 특히 프로그래밍 언어의 의미론을 형식화할 때 거듭 등장하는 기법입니다.

다음 연습문제들은 이 기법에 익숙해지도록 돕는 더 간단한 예입니다.

:::::exercise (rating := 2) (name := "Even.add")
```lean
theorem Even.add (n m : Nat) (hn : Even n) (hm : Even m) : Even (n + m) := by
  solution!
    induction hn with
    | zero => rw [Nat.zero_add]; exact hm
    | succ_succ h' ih =>
      rw [Nat.add_comm, Nat.add_succ, Nat.add_succ, Nat.add_comm]
      apply Even.succ_succ; exact ih
```

:::gradeTheorem 2 Even.add
:::
:::::

:::::exercise (rating := 3) (name := "Even.of_add_left") (level := Advanced)
```lean
theorem Even.of_add_left (n m : Nat) (h : Even (n + m)) (hn : Even n) : Even m := by
  /- 힌트: 여기서 귀납법을 시도해 볼 만한 증거가 두 개 있습니다.
      하나가 통하지 않으면 다른 하나를 시도해 보세요. -/
  solution!
    induction hn generalizing m with
    | zero => rw [Nat.zero_add] at h; exact h
    | succ_succ h' ih =>
      rw [Nat.add_comm, Nat.add_succ, Nat.add_succ, Nat.add_comm] at h
      inversion h; apply ih; assumption
```

:::gradeTheorem 3 Even.of_add_left
:::
:::::

:::::exercise (rating := 3) (name := "add_of_add_left") (optional := true)
이 연습문제는 귀납법이나 경우 분석 없이도 풀 수 있습니다. 하지만 영리한 `have` 하나와 지루한 재작성이 좀 필요합니다. 힌트: `(n + m) + (n + k)`는 짝수일까요?

```lean
theorem Even.add_of_add_left (n m k : Nat)
    (hₙₘ : Even (n + m))
    (hₙₖ : Even (n + k)) :
    Even (m + k) := by
  solution!
    apply of_add_left (n + n)
    · have h : n + n + (m + k) = n + m + (n + k) := by
        rw [Nat.add_assoc, Nat.add_assoc]
        congr 1
        apply Nat.add_left_comm
      rw [h]
      apply add
      · assumption
      · assumption
    · rw [← Nat.double_add]; exact Even.double n
```

:::::

::::::

:::full
재귀적으로도, 귀납적으로도 특성화할 수 있는 명제의 또 다른 예로 {ref "Logic"}[Logic] 장에서 정의한 술어 {lean}`List.In`이 있습니다. 다시 떠올려 보면, 앞에서 본 재귀적 정의는 다음과 같았습니다.
:::

:::terse
Recall the definition of {name}`List.In` from last chapter:
:::

```recall
def List.In {α : Type} (x : α) (xs : List α) : Prop :=
  match xs with
  | [] => False
  | x' :: xs' => x = x' ∨ In x xs'
```

이 정의를 다음과 같이 귀납적으로 쓸 수도 있습니다.

```lean
inductive List.In' {α : Type} (x : α) : List α → Prop
  | head {l : List α} : In' x (x :: l)
  | tail {y : α} {l : List α} (h : In' x l) : In' x (y :: l)
```

사실 Lean이 이 명제를 정의하는 방식이 바로 이것입니다. Lean은 이를 {name}`Membership.mem`이라고 부르고 `x ∈ l`로 씁니다. 그 부정 `¬ x ∈ l`은 `x ∉ l`로도 씁니다.

:::::full
증거에 대한 귀납법을 제대로 이해했는지 확인하기에 좋은 연습문제는 이 두 정의가 동치임을 증명하는 것입니다.

::::exercise (rating := 2) (name := "in_mem")
```lean
theorem List.in_iff_mem {α} (x : α) (l : List α) : List.In x l ↔ x ∈ l := by
  solution!
    constructor
    · intro h; induction l with
      | nil => apply List.In_nil at h; contradiction
      | cons x xs ih =>
        rw [List.In_cons] at h
        obtain h | h := h
        · subst h; constructor
        · constructor; exact ih h
    · intro h; induction h with
      | head l' => rw [List.In_cons]; left; rfl
      | tail h ih => rw [List.In_cons]; right; assumption
```

:::gradeTheorem 3 List.in_iff_mem
:::
::::
:::::

`∈`의 특성화 보조정리는 {name}`List.mem_nil_iff`와 {name}`List.mem_cons`입니다.

## 여러 개의 귀납 가설

:::suppressPreviousHeaderWhenTerse
:::

::::full
관계의 반사 추이 폐포 정의를 떠올려 봅시다.

```recall
inductive ReflTransGen {α : Type} (r : α → α → Prop) : α → α → Prop where
  | step {x y : α} (h : r x y) : ReflTransGen r x y
  | refl {x : α} : ReflTransGen r x x
  | trans {x y z : α}
    (h₁ : ReflTransGen r x y)
    (h₂ : ReflTransGen r y z) :
    ReflTransGen r x z
```

타입 `α` 위의 관계가 항등 관계를 세분한 것이면, 즉 `r x y`가 `x = y`를 함의하면, 그 관계를 _대각_ 관계(diagonal relation)라고 합시다.

:::dev
NDS 25: I originally wanted to do this with the empty
relation, defined inductively, but this requires introducing the
surprising behavior of uninhabited types, which I don't think have
been covered (yet?). Maybe they should be?
BCP 25: This one seems good.
:::

```lean
def Diagonal {α : Type} (r : α → α → Prop) := ∀ {x y}, r x y → x = y
```

이제 대각 관계에 관한 다음 보조정리를 생각해 봅시다.

```lean
theorem closure_of_diagonal_is_diagonal {α : Type} (r : α → α → Prop)
    (hDiag : Diagonal r) :
    Diagonal (ReflTransGen r) := by
  intro x y h
  induction h with
  | step hr => rw [hDiag hr]
  | refl => rfl
  | trans _ _ ihxy ihyz => rw [ihxy, ihyz]
```

여기서 흥미로운 일이 벌어집니다. 귀납 가설이 `ihxy`와 `ihyz` 두 개입니다! 생각해 보면 그리 이상한 일도 아닙니다. 지금은 `trans` 경우인데, 이 경우에는 재귀적인 구성 요소가 두 개, 즉 `x`를 `y`와 관계 짓는 `hxy`, 그리고 `y`를 `z`와 관계 짓는 `hyz`가 있습니다. 그러니 `hxy`에 대한 귀납 가설과 `hyz`에 대한 귀납 가설이 하나씩 필요할 법하고(실제로도 필요합니다), 여기서는 각각 `ihxy`와 `ihyz`라고 부릅니다. 일반적으로 Lean은 귀납법을 적용하는 타입의 각 생성자에 대해, 재귀적인 전제마다 귀납 가설을 하나씩 만들어 냅니다.

:::dev
HIDE: NDS comparing the previous proof to the pen-and-paper version
could be an idea to consider, as the way people tend to write it
on paper differs a bit from the mechanized proof.  BCP 25: Yes.
:::
::::

::::::full
:::::exercise (rating := 4) (name := "Even'") (level := Advanced) (optional := true)
:::instructors
This is pretty hard, unless you know the trick that
the sample proof uses!!  But at least it's marked as
advanced and optional. :-)
:::

일반적으로 어떤 성질을 귀납적으로 정의하는 방법은 여러 가지일 수 있습니다. 예를 들어 다음은 {name}`Even`의 (조금 억지스러운) 다른 정의입니다.

```lean
inductive Even' : Nat → Prop where
  | zero : Even' 0
  | two : Even' 2
  | add {n m : Nat} (h₁ : Even' n) (h₂ : Even' m) : Even' (n + m)
```

이 정의가 이전 정의와 논리적으로 동치임을 증명하세요. 증명을 간결하게 하려면 ({ref "Logic"}[Logic] 장에서 배운) 정리를 인자에 적용하는 기법을 사용하세요. 같은 기법이 귀납적으로 정의된 명제의 생성자에도 통한다는 점에 유의하세요.

```lean
theorem Even'.iff_Even n : Even' n ↔ Even n := by
  solution!
    apply Iff.intro
    · intro h; induction h
      · constructor
      · constructor; constructor
      · apply Even.add; assumption; assumption
    · intro h; induction h with
      | zero => constructor
      | @succ_succ n _ _ =>
        rw [← Nat.add_zero n]
        constructor; assumption; constructor
```

:::::

앞에서 다음과 같이 정의한 {name}`Perm3` 관계에 대해서도 비슷한 귀납적 증명을 할 수 있습니다.

```recall
inductive Perm3 {α : Type} : List α → List α → Prop where
  | swap12 {x y z : α} : Perm3 [x, y, z] [y, x, z]
  | swap23 {x y z : α} : Perm3 [x, y, z] [x, z, y]
  | trans {l₁ l₂ l₃ : List α}
    (h₁₂ : Perm3 l₁ l₂)
    (h₂₃ : Perm3 l₂ l₃) :
    Perm3 l₁ l₃
```

```lean
namespace Perm3

theorem symm {α} (l₁ l₂ : List α)
    (h : Perm3 l₁ l₂) : Perm3 l₂ l₁ := by
  induction h with
  | swap12 => constructor
  | swap23 => constructor
  | trans _ _ ih₁₂ ih₂₃ =>
    exact trans ih₂₃ ih₁₂
```

여기서 잠시 짚고 넘어가자면, `at` 절을 받는 택틱 가운데 일부는 `at` 뒤에 여러 위치를 함께 나열하여 한꺼번에 대상으로 삼을 수 있으며, 여기에는 `⊢` 기호로 적는 목표도 포함됩니다. 예를 들어 {tactic}`rw`와 {tactic}`dsimp`가 모두 이를 지원합니다.

```lean
example (n m : Nat) (h : n + 0 = m) : n = m + 0 := by
  rw [Nat.add_zero] at h ⊢
  assumption
```

특정 대상을 나열하는 대신 `at *`라고 써서 _모든_ 가설과 목표를 대상으로 삼을 수도 있습니다. 다음 연습문제와 관련된 예를 하나 더 보겠습니다.

```lean
example (hIn : x ∈ [1, 2, 3]) : x ∈ [2, 1, 3] := by
  rw [List.mem_cons, List.mem_cons] at *
  exact or_left_comm.mp hIn
```

:::::exercise (rating := 2) (name := "Perm3_In")
이 증명에서 깊게 중첩된 {tactic}`cases`와 씨름하고 있다면, {tactic}`obtain` 택틱을 배운 {ref "Logic"}[Logic] 장을 떠올려 보세요.

```lean
theorem In {α} (x : α) (l₁ l₂ : List α)
    (hPerm : Perm3 l₁ l₂) (hIn : x ∈ l₁) : x ∈ l₂ := by
  solution!
    induction hPerm with
    | swap12 =>
      rw [List.mem_cons, List.mem_cons, List.mem_cons] at *
      obtain h | h | h | h := hIn
      · right; left; assumption
      · left; assumption
      · right; right; left; assumption
      · contradiction
    | swap23 =>
      rw [List.mem_cons, List.mem_cons, List.mem_cons] at *
      obtain h | h | h | h := hIn
      · left; assumption
      · right; right; left; assumption
      · right; left; assumption
      · contradiction
    | trans _ _  ih₁₂ ih₂₃ =>
      apply ih₂₃; apply ih₁₂; apply hIn
```

:::gradeTheorem 2 In
:::
:::::

:::::exercise (rating := 1) (name := "Perm3_NotIn") (optional := true)
```lean
theorem NotIn {α} (x : α) (l₁ l₂ : List α)
    (hPerm : Perm3 l₁ l₂) (hIn : x ∉ l₁) : x ∉ l₂ := by
  solution!
    intro hContra
    apply hIn; apply In
    . apply symm; exact hPerm
    . exact hContra
```

:::::

:::::exercise (rating := 2) (name := "NotPerm3") (optional := true)
무언가가 순열이 _아님_을 증명하는 것은 꽤 까다롭습니다. {name}`Perm3.In` 같은 위의 몇몇 보조정리가 이때 유용할 수 있습니다.

```lean
theorem Not : ¬ Perm3 [1, 2, 3] [1, 2, 4] := by
  solution!
    intro h; apply (Perm3.In 3) at h
    have h4 : 3 ∉ [1, 2, 4] := by
      rw [List.mem_cons, List.mem_cons, List.mem_cons]; intro h4
      obtain h | h | h | h := h4
      · contradiction
      · contradiction
      · contradiction
      · contradiction
    apply h4; apply h
    rw [List.mem_cons, List.mem_cons, List.mem_cons]
    right; right; left; rfl
```

```lean
end Perm3
```
:::::

:::dev PotentialImprovement
Optional / advanced exercise (or exam question???): Extend
this definition to permutations on arbitrary-length lists.  Make
sure that you can prove the following...
- length-invariant
- if we filter a {name}`Nat` list and its permutation by equality to some
  number, we get the same length (indeed, this could be an
  alternate characterization, I guess)
:::
::::::

# 귀납적 관계 연습하기

:::suppressPreviousHeaderWhenTerse
:::

::::::full
```lean
namespace LePlayground
```
::::::

## `Le`에 관한 더 많은 사실

:::suppressPreviousHeaderWhenTerse
:::

::::::full
이 장의 앞부분에서 본 {ref "le-example"}[`Le` 관계]를 떠올려 봅시다. 아래에 모은 것은 `≤`, `<`, `≥` 관계에 관한 사실과 `Le`와 불리언 함수 {name}`Nat.ble`의 관계에 관한 사실 여러 가지로, 이 과정의 뒷부분에서 필요하게 될 것들입니다. 이 증명들은 지난 몇 절에서 다룬 경우 분석과 귀납법 기법을 연습하기에 좋습니다.
::::::

### `≤`에 관한 사실

:::suppressPreviousHeaderWhenTerse
:::

::::::full
:::::exercise (rating := 3) (name := "le_facts")
```lean
theorem le_trans (m n k : Nat) (h₁ : m ≤ n) (h₂ : n ≤ k) : m ≤ k := by
  solution!
    induction h₂ with
    | refl => assumption
    | step _ ih => constructor; exact ih
```

:::gradeTheorem "0.5" le_trans
:::

```lean
theorem zero_le (n : Nat) : 0 ≤ n := by
  solution!
    induction n with
    | zero => constructor
    | succ n ih => constructor; exact ih
```

:::gradeTheorem "0.5" zero_le
:::

```lean
theorem succ_le_succ (n m : Nat) (h : n ≤ m) : n + 1 ≤ m + 1 := by
  solution!
    induction h with
    | refl => constructor
    | step h ih =>
      rw [Nat.succ_add]
      constructor; exact ih
```

:::gradeTheorem "0.5" succ_le_succ
:::

```lean
theorem le_of_succ_le_succ (n m : Nat) (h : n + 1 ≤ m + 1) : n ≤ m := by
  solution!
    inversion h with
    | refl => constructor
    | step h' =>
      apply le_trans _ (n + 1) _
      · constructor; constructor
      · assumption
```

:::gradeTheorem 1 le_of_succ_le_succ
:::

```lean
theorem le_not_succ_le_self (n : Nat) : ¬ (n + 1 ≤ n) := by
  solution!
    induction n with
    | zero => intro h; contradiction
    | succ n' ih =>
      intro h
      apply ih
      apply le_of_succ_le_succ
      assumption
```

```lean
theorem le_add_right (n m : Nat) : n ≤ n + m := by
  solution!
    induction n with
    | zero => rw [Nat.zero_add]; apply zero_le
    | succ n' ih =>
      rw [Nat.succ_add]
      apply succ_le_succ
      assumption
```

:::gradeTheorem "0.5" le_add_right
:::
:::::

:::::exercise (rating := 2) (name := "le_facts1")
```lean
theorem le_and_le_of_add_le (n₁ n₂ m : Nat) (h : n₁ + n₂ ≤ m) : n₁ ≤ m ∧ n₂ ≤ m := by
  solution!
    induction h with
    | refl =>
      constructor
      · apply le_add_right
      · rw [Nat.add_comm]; apply le_add_right
    | step =>
      constructor
      · apply le_trans (n := n₁ + n₂)
        · apply le_add_right
        · apply Le.step; assumption
      · apply le_trans (n := n₁ + n₂)
        · rw [Nat.add_comm]; apply le_add_right
        · apply Le.step; assumption
```

:::gradeTheorem 1 le_and_le_of_add_le
:::

```lean
theorem le_or_le_of_add_le_add (n m p q : Nat) (h : n + m ≤ p + q) : n ≤ p ∨ m ≤ q := by
  /- 힌트: `n`에 대한 귀납법으로 증명하는 것이 가장 쉬울 것입니다. -/
  solution!
    induction n generalizing m p q with
    | zero => left; apply zero_le
    | succ n' ih =>
      cases p with
      | zero =>
        right; apply le_and_le_of_add_le at h
        have ⟨_, h⟩ := h
        rw [Nat.zero_add] at h; assumption
      | succ p' =>
        rw [Nat.succ_add, Nat.succ_add] at h
        apply le_of_succ_le_succ at h
        apply ih at h
        cases h with
        | inl => left; apply succ_le_succ; assumption
        | inr => right; assumption
```

:::gradeTheorem 1 le_or_le_of_add_le_add
:::
:::::

:::::exercise (rating := 2) (name := "plus_le_facts2")
```lean
theorem add_le_add_left (n m p : Nat) (h : n ≤ m) : p + n ≤ p + m := by
  solution!
    induction p with
    | zero =>
      rw [Nat.zero_add, Nat.zero_add]; assumption
    | succ p' ih =>
      rw [Nat.succ_add, Nat.succ_add]
      apply succ_le_succ
      assumption
```

:::gradeTheorem "0.5" add_le_add_left
:::

```lean
theorem add_le_add_right (n m p : Nat) (h : n ≤ m) : n + p ≤ m + p := by
  solution!
    rw [Nat.add_comm, Nat.add_comm m]
    apply add_le_add_left
    assumption
```

:::gradeTheorem "0.5" add_le_add_right
:::

```lean
theorem le_add_right_of_le (n m p : Nat) (h : n ≤ m) : n ≤ m + p := by
  solution!
    induction p with
    | zero => rw [Nat.add_zero]; assumption
    | succ p' ih =>
      rw [← Nat.add_assoc]; constructor; assumption
```

:::gradeTheorem 1 le_add_right_of_le
:::
:::::
::::::

### `<`와 `≥`에 관한 사실

:::suppressPreviousHeaderWhenTerse
:::

::::::full
이제 "엄격하게 작다" 관계 `n < m`을 {name}`Le`를 사용해 정의할 수 있습니다.

```lean
def Lt (n m : Nat) : Prop := Le (n + 1) m

scoped infix:50 (priority := high) " < " => Lt
```

`≥` 관계는 `≤`를 사용해 정의하므로, {tactic}`rw`로 그 정의를 펼치면 두 관계 사이를 오갈 수 있습니다.

```lean
def Ge (m n : Nat) : Prop := Le n m

scoped infix:50 (priority := high) " ≥ " => Ge

example (m n : Nat) (h : m ≥ n) : n ≤ m := by
  rw [Ge] at h
  assumption
```

:::::exercise (rating := 3) (name := "lt_facts") (optional := true)

```lean
theorem lt_not_lt_zero (n : Nat) : ¬ n < 0 := by
  intro h
  inversion h
```

```lean
theorem lt_or_ge (n m : Nat) : n < m ∨ n ≥ m := by
  solution!
    induction n generalizing m with
    | zero =>
      cases m with
      | zero => right; constructor
      | succ _ =>
        left;
        apply succ_le_succ;
        apply zero_le
    | succ n' ih =>
      cases m with
      | zero =>
        rw [Ge]; right
        apply zero_le
      | succ m' =>
        cases ih m' with
        | inl ih =>
          left
          apply succ_le_succ
          exact ih
        | inr ih =>
          right
          apply succ_le_succ
          exact ih
```

```lean
theorem le_of_lt (n m : Nat) (h : n < m) : n ≤ m := by
  solution!
    apply le_of_succ_le_succ
    constructor; assumption
```

```lean
theorem lt_and_lt_of_add_lt (n₁ n₂ m : Nat) (h : n₁ + n₂ < m) : n₁ < m ∧ n₂ < m := by
  solution!
    constructor
    · apply le_trans (n := (n₁ + n₂) + 1)
      · apply succ_le_succ
        apply le_add_right
      · exact h
    · apply le_trans (n := (n₂ + n₁) + 1)
      · apply succ_le_succ
        apply le_add_right
      · rw [Nat.add_comm n₂]; assumption
```

:::::
::::::

### `Le`와 `Nat.ble`의 관계

:::suppressPreviousHeaderWhenTerse
:::

::::::full
`Le`와 {name}`Nat.ble` 두 정의가 서로 동치라는 것을 떠올려 봅시다({ref "le-example"}[앞에서] 약속한 대로).

:::::exercise (rating := 4) (name := "ble") (optional := true)
```lean
theorem le_of_ble_eq_true (n m : Nat) (h : Nat.ble n m = true) : n ≤ m := by
  solution!
    induction n generalizing m with
    | zero => apply zero_le
    | succ n' ih =>
      cases m with
      | zero =>
        contradiction
      | succ m' =>
        rw [Nat.ble] at h
        apply succ_le_succ
        apply ih; apply h
```

```lean
theorem ble_eq_true_of_le n m (h : n ≤ m) : Nat.ble n m = true := by
  solution!
    induction n generalizing m with
    | zero => rw [Nat.ble]
    | succ n' ih =>
      cases m with
      | zero => contradiction
      | succ m' =>
        rw [Nat.ble]
        apply le_of_succ_le_succ at h
        apply ih at h
        assumption
```

힌트: 다음 두 개는 `induction`을 쓰지 않고도 쉽게 증명할 수 있습니다.

```lean
theorem ble_eq (n m : Nat) : Nat.ble n m = true ↔ n ≤ m := by
  solution!
    constructor
    · apply le_of_ble_eq_true
    · apply ble_eq_true_of_le
```

```lean
theorem ble_trans (n m k : Nat) :
    Nat.ble n m = true →
    Nat.ble m k = true →
    Nat.ble n k = true := by
  solution!
    rw [ble_eq, ble_eq, ble_eq]
    apply le_trans
```
:::::

:::dev PotentialImprovement
Another potential exercise:  m ≤ n → n = m + (n - m).
See p. 188 in CoqArt.
:::

```lean
end LePlayground
```

:::::exercise (rating := 3) (name := "R_provability") (manual := true)
삼항 관계, 사항 관계 등도 이항 관계와 똑같은 방식으로 정의할 수 있습니다. 예를 들어 수에 대한 다음 삼항 관계를 생각해 봅시다.

```lean
namespace RProvability
```

```lean
inductive R : Nat → Nat → Nat → Prop where
  | c1                                               : R  0      0       0
  | c2 {m n k : Nat} (h : R  m       n       k)      : R (m + 1) n      (k + 1)
  | c3 {m n k : Nat} (h : R  m       n       k)      : R  m     (n + 1) (k + 1)
  | c4 {m n k : Nat} (h : R (m + 1) (n + 1) (k + 2)) : R  m      n       k
  | c5 {m n k : Nat} (h : R  m       n       k)      : R  n      m       k
```

1. 다음 명제 중 증명 가능한 것은 무엇일까요?
- `R 1 1 2`
- `R 2 2 6`

2. `R`의 정의에서 생성자 `c5`를 빼면 증명 가능한 명제들의 집합이 달라질까요? 답을 간단히(한 문장으로) 설명하세요.

3. `R`의 정의에서 생성자 `c4`를 빼면 증명 가능한 명제들의 집합이 달라질까요? 답을 간단히(한 문장으로) 설명하세요.

::::solution

1. The first proposition is provable and the second is not.

```lean
example : R 1 1 2 := by
  apply R.c2
  apply R.c3
  apply R.c1
```

The key invariant here is that whenever `R m n k` holds, we must have `k = m + n`.
We can prove this invariant as follows:

```lean
theorem R.eq_add {m n k : Nat} (h : R m n k) : k = m + n := by
  induction h with lia
```

{tactic}`lia` helps us solve linear arithmetic goals.
We'll learn more about it in the {ref "Automation"}[Automation] chapter.

Now we can disprove the second proposition:

```lean
example : ¬ R 2 2 6 := by
  intro h
  apply R.eq_add at h
  contradiction
```

2. Dropping `c5` would not change the set of provable
  propositions. `c4` and `c1` don't interact with `c5`, since
  they're already symmetric in `m` and `n`; `c2` followed by
  `c5` is equivalent to `c3`, and vice versa.

3. Dropping `c4` would not change the set of provable
  propositions. This constructor just "undoes" one application
  of `c2` and one application of `c3`. More precisely, the
  only way we can construct evidence for `R (m + 1) (n + 1) (k + 2)`
  is by applying `c2` and `c3` (in either order) to evidence for
  `R m n k`, so the latter must already hold. (This can be proved
  by induction, although the proof is surprisingly tedious.)

We can prove `c4` and `c5` are redundant by redefining `R'` with only `c1`, `c2`, and `c3`,
and proving `R'` is equivalent to {name}`R`.

Another useful fact is that the converse of the above invariant, {name}`R.eq_add`, is also true:

```lean
theorem R.of_eq_add {m n k : Nat} (h : k = m + n) : R m n k := by
  subst h
  induction n with
  | zero => induction m with
    | zero => apply c1
    | succ n _ => apply c2; assumption
  | succ n _ => apply c3; assumption
```

Now we are ready to define `R'`.

```lean -keep
inductive R' : Nat → Nat → Nat → Prop where
  | c1 : R' 0 0 0
  | c2 m n k (h : R' m n k) : R' (m + 1) n (k + 1)
  | c3 m n k (h : R' m n k) : R' m (n + 1) (k + 1)

theorem R'.c5 {m n k : Nat} (h : R' m n k) : R' n m k := by
  induction h with
  | c1 => apply c1
  | c2 m n o h ih => apply c3; assumption
  | c3 m n o h ih => apply c2; assumption

theorem R'.eq_add {m n k : Nat} (h : R' m n k) : k = m + n := by
  induction h with lia

theorem R'.of_eq_add {m n : Nat} : R' m n (m + n) := by
  induction n with
  | zero => induction m with
    | zero => apply c1
    | succ n _ => apply c2; assumption
  | succ n _ => apply c3; assumption

theorem R'.c4 {m n k : Nat} (h : R' (m + 1) (n + 1) (k + 2)) : R' m n k := by
  have := eq_add h
  have hk : k = m + n := by lia
  subst hk
  exact of_eq_add

theorem R'.iff_R {m n k : Nat} : R' m n k ↔ R m n k := by
  constructor
  · intro h
    induction h with
    | c1 => apply R.c1
    | c2 m n k h ih => apply R.c2; assumption
    | c3 m n k h ih => apply R.c3; assumption
  · intro h
    induction h with
    | c1 => apply c1
    | c2 h ih => apply c2; assumption
    | c3 h ih => apply c3; assumption
    | c4 h ih => apply c4; assumption
    | c5 h ih => apply c5; assumption
```
::::

:::grade
`GRADE_MANUAL 3: R_provability`
:::
:::::

:::::exercise (rating := 3) (name := "R_fact") (optional := true)
위의 관계 {name}`R`은 사실 익숙한 함수 하나를 인코딩한 것입니다. 어떤 함수인지 알아낸 다음, 이 동치를 Lean으로 진술하고 증명하세요.

```lean
def funR : Nat → Nat → Nat
  := solution!(fun m n => m + n)

theorem funR_iff_R {m n k : Nat} : funR m n = k ↔ R m n k := by
  solution!
    constructor
    · intro h
      rw [funR] at h
      subst h
      apply R.of_eq_add
      rfl
    · intro h
      have := R.eq_add h
      rw [funR, this]
```

```lean
end RProvability
```
:::::

:::::exercise (rating := 4) (name := "subsequence") (level := Advanced)
첫 번째 리스트의 모든 원소가 두 번째 리스트에 같은 순서로 나타나면(사이사이에 다른 원소가 더 끼어 있어도 됩니다) 첫 번째 리스트를 두 번째 리스트의 _부분 수열_(subsequence)이라고 합니다. 예를 들어

```display
[1, 2, 3]
```

은 다음 리스트들 각각의 부분 수열이지만

```display
[1, 2, 3]
[1, 1, 1, 2, 2, 3]
[1, 2, 7, 3]
[5, 6, 1, 9, 9, 2, 7, 3, 8]
```

다음 리스트들 중 어느 것의 부분 수열도 _아닙니다_.

```display
[1, 2]
[1, 3]
[5, 6, 2, 1, 7, 3, 8].
```

- 부분 수열이라는 것이 무슨 뜻인지 담아내는 {lean}`List Nat` 위의 귀납적 명제 `Subseq`를 정의하세요. 올바른 방법은 여러 가지입니다. 정의가 위의 긍정적인 예와 부정적인 예 모두에 대해 올바르게 동작하는지 확인해야 하지만, 이를 형식적으로 증명할 필요는 없습니다.

- 부분 수열 관계가 반사적임을, 즉 모든 리스트가 자기 자신의 부분 수열임을 나타내는 `Subseq.refl`을 증명하세요.

- 임의의 리스트 `l₁`, `l₂`, `l₃`에 대해 `l₁`이 `l₂`의 부분 수열이면 `l₁`은 `l₂ ++ l₃`의 부분 수열이기도 하다는 `Subseq.append`를 증명하세요.

- (더 어려움) 부분 수열 관계가 추이적임을, 즉 `l₁`이 `l₂`의 부분 수열이고 `l₂`가 `l₃`의 부분 수열이면 `l₁`은 `l₃`의 부분 수열임을 나타내는 `Subseq.trans`를 증명하세요.

::::hide
```lean
/- SOONER: (BCP'20) One of my students this semester pointed out
   that there is another definition that is intuitively perhaps just
   as reasonable and that makes these properties either easy or
   trivial: -/
inductive Subseq' : List Nat → List Nat → Prop where
  | subseq'_0 {l : List Nat} : Subseq' l l
  | subseq'_inductive1 {l l₁ l₂ lx ly lz: List Nat}
    (h : Subseq' l (l₁ ++ l₂)) :
    Subseq' l (lx ++ l₁ ++ ly ++ l₂ ++ lz)
  | subseq'_inductive2 {l₁ l₂ l₃ : List Nat}
    (h₁ : Subseq' l₁ l₂)
    (h₂ : Subseq' l₂ l₃) :
    Subseq' l₁ l₃

/- SOONER: MRC 3/22: It's MUCH worse than that! a total relation
   suffices! (BCP 25: Really? It gets all the positive examples above,
   obviously, but not the negative ones... right?) Also this is
   another case where a [Fixpoint] would suffice instead of an
   inductively-defined proposition: [subseq] is definable as a
   structurally recursive function. -/
/- SOONER: FSR'25 - This definition of subseq also works, though it requires a
   lemma mirroring subseq_app that allows prepending an excess List.
   Notably, this only has two cases, in spite of the hint above.
   (BCP 25: Removed the hint.) -/
inductive Subseq'' : List Nat → List Nat → Prop where
  | sub_nil'' {l : List Nat} : Subseq'' [] l
  | sub_cons'' {l l' l₀ : List Nat} {x : Nat}
    (h : Subseq'' l l') :
    Subseq'' (x :: l) (l₀ ++ (x :: l'))
```
::::

:::dev BeforeNextRelease
```
AC'21: I think that it is more atomic to consider
[sub_nil : subseq [] []]. The benefits is that it makes calls to
[inversion] produce fewer goals. The downside is that one has to
state as a lemma [sub_nil_l : forall l, subseq [] l], however it
would be nice to have this as an exercise anyway, because otherwise
students who go for the definition of [sub_seq [] []] are required
to guess the need for [sub_nil_l].
BCP: I agree this version could be nicer to suggest, and I agree that
adding this lemma as a warm-up exercise is nice.
```

Sainati 25: I am generally not against proofs that can be
made much easier with smart inductive definitions (this is sort of the
whole ball game in a way, isn't it?) but one way to make sure students
can't trivialize the exercise is to just give them the definition we
want them to use? We could also add a (maybe optional) question
afterwards to provide a different definition that makes the proofs
easier (and maybe prove them equivalent).
:::

```lean
inductive Subseq : List Nat → List Nat → Prop where
-- SOLUTION
  | nil {l : List Nat} : Subseq [] l
  | take {x : Nat} {l₁ l₂ : List Nat}
      (h : Subseq l₁ l₂) :
      Subseq (x :: l₁) (x :: l₂)
  | skip {x : Nat} {l₁ l₂ : List Nat}
      (h : Subseq l₁ l₂) :
      Subseq l₁ (x :: l₂)
-- END SOLUTION

namespace Subseq

theorem refl (l : List Nat) : Subseq l l := by
  solution!
    induction l with
    | nil => constructor
    | cons x xs ih =>
      constructor; assumption

theorem append (l₁ l₂ l₃ : List Nat)
    (h : Subseq l₁ l₂) : Subseq l₁ (l₂ ++ l₃) := by
  solution!
    induction h with
    | nil  => constructor
    | take => constructor; assumption
    | skip => constructor; assumption
```

:::autogradedHole Subseq
:::

```lean
theorem trans (l₁ l₂ l₃ : List Nat)
    (h12 : Subseq l₁ l₂)
    (h23 : Subseq l₂ l₃) :
    Subseq l₁ l₃ := by
  /- 힌트: 무엇에 대해 귀납법을 하는지, 그리고 그 밖에 무엇을
     일반화해야 하는지 주의하세요... -/
  solution!
    induction h23 generalizing l₁ with
    | nil => inversion h12; constructor
    | take _ ih =>
      inversion h12; constructor
      · constructor; apply ih; assumption
      · constructor; apply ih; assumption
    | skip _ ih =>
      constructor; apply ih; assumption

end Subseq
```

:::gradeTheorem 1 Subseq.refl
:::

:::gradeTheorem 2 Subseq.append
:::

:::gradeTheorem 3 Subseq.trans
:::
:::::

:::::exercise (rating := 2) (name := "R_provability2") (optional := true) (manual := true)
Lean에 다음과 같은 정의를 준다고 합시다.

```lean
namespace RProvability2

inductive R : Nat → List Nat → Prop where
  | c1                                            : R  0      []
  | c2 {n : Nat} {l : List Nat} (h : R  n      l) : R (n + 1) (n :: l)
  | c3 {n : Nat} {l : List Nat} (h : R (n + 1) l) : R  n      l
```

다음 명제 중 증명 가능한 것은 무엇일까요?

- `R 2 [1, 0]`
- `R 1 [1, 2, 1, 0]`
- `R 6 [3, 2, 1, 0]`

:::solution
The first two are provable, the third is not.

```lean
example : R 2 [1, 0] := by
  apply R.c2
  apply R.c2
  apply R.c1
```

```lean
example : R 1 [1, 2, 1, 0] := by
  apply R.c3
  apply R.c2
  apply R.c3
  apply R.c3
  apply R.c2
  apply R.c2
  apply R.c2
  apply R.c1
```

In case this question puzzled you, one good way to understand
definitions like this is to explore their implications with
concrete examples, e.g.
```display
R 0 []           by c1
R 1 [0]          by c2 using R 0 []
R 2 [1, 0]       by c2 using R 1 [0]
R 3 [2, 1, 0]    by c2 using R 2 [1, 0]
R 2 [2, 1, 0]    by c3 using R 3 [2, 1, 0]
R 1 [2, 1, 0]    by c3 using R 2 [2, 1, 0]
R 2 [1, 2, 1, 0] by c2 using R 1 [2, 1, 0]
R 1 [1, 2, 1, 0] by c3 using R 2 [1, 2, 1, 0]
etc.
```
If you do a few more of these yourself, you should see the pattern
emerging.
:::

```lean
end RProvability2
```

:::::

::::::

::::::full
:::::exercise (rating := 2) (name := "total_relation") (optional := true)
모든 자연수 쌍 사이에서 성립하는 귀납적 이항 관계 `TotalRelation`을 정의하세요.

```lean
inductive TotalRelation : Nat → Nat → Prop where
  -- SOLUTION
  | tot (n m : Nat) : TotalRelation n m
  -- END SOLUTION

theorem total_relation_is_total (n m : Nat) : TotalRelation n m := by
  solution!
    constructor
```

:::::

:::::exercise (rating := 2) (name := "empty_relation") (optional := true)
(수에 대해) 절대 성립하지 않는 귀납적 이항 관계 `EmptyRelation`을 정의하세요.

:::dev "Michael Clarkson (clarksmr)" PotentialImprovement (year := 2020)
this exercise feels unsolvable given what students
already know.  I don't believe we've ever shown them that an
inductive type can have zero constructors, or what the syntax for
that would be.  (That will come when we show them how to define
False in ProofObjects.) Should a hint be added?

BCP 20: Maybe not needed since it's optional anyway? But also,
can't it be done with a inductive definition with nonzero cases but
no base case?

APT 21: Yes, although arguably that is even less obvious.
MRC 3/22: And also something I can't recall we've shown them.

MRC 3/22: `unsolvable ∧ optional → unsolvable`

MTF 6/22: A solution that more than one of my students have submitted
is using a "base" case with a built-in contradiction:
`emp n m : 0 = 1 → empty_relation n m` or
`emp n m : False → empty_relation n m`.
So, I do think that it is solvable given what students know.
:::

```lean
inductive EmptyRelation : Nat → Nat → Prop where
  -- SOLUTION
  -- END SOLUTION
```

```lean
theorem empty_relation_is_empty (n m : Nat) : ¬ EmptyRelation n m := by
  solution!
    intro contra; inversion contra
```
:::::

:::dev PotentialImprovement
A nice exercise...
  - give them a datatype of binary trees
  - ask them to write a "size" function
  - make them write an inductively defined "balanced" property
  - maybe prove something about this property (this might be hard)?

At some point, perhaps we can show them how propositions and data
can get mixed together.  E.g., we can define a type of lists of
numbers less than 10 (where each element carries a proof that it
is less than 10).  Then we can go a step further and parameterize
this definition over 10.  Similarly, we can define balanced binary
trees of height exactly n. (See CoqArt p. 181.)  Show and discuss
the induction principles for all of these.
:::
::::::

# 추가 연습문제

:::instructors
The exercises build on `Le`, which is defined in this file,
as well as `List.allb` and `List.filter`, which are defined in Logic.
Other operations, such as `List.length`, `List.append`, `List.reverse`, and `Mem`
are provided by Lean's core library.
:::

:::suppressPreviousHeaderWhenTerse
:::

::::::full
:::::exercise (rating := 3) (name := "nostutter_defn") (manual := true)
성질을 귀납적으로 정의하는 것은 이 과정에서 꼭 필요한 중요한 기술입니다. 이 연습문제는 아무 도움 없이 풀어 보세요.

리스트에 같은 원소가 연달아 반복되면 그 리스트가 "말을 더듬는다"(stutter)고 합시다. (이는 중복 원소가 없다는 것과는 다릅니다. 수열 {lean}`[1, 4, 1]`에는 원소 {lean}`1`이 두 번 나오지만 더듬지는 않습니다.) 성질 `NoStutter l`은 `l`이 더듬지 않는다는 뜻입니다. `NoStutter`의 귀납적 정의를 세우세요.

```lean
inductive NoStutter {α : Type} : List α → Prop where
 -- SOLUTION
  | nil : NoStutter []
  | singleton {x : α} : NoStutter (x :: [])
  | cons {x y : α} {l : List α}
      (hneq : x ≠ y) (h : NoStutter (y :: l)) :
      NoStutter (x :: y :: l)
 -- END SOLUTION
```

아래 테스트가 모두 성공하는지 확인하세요. 다만 (주석으로) 제시한 증명이 여러분의 정의에서 통하지 않는다면 얼마든지 바꿔도 됩니다. 여러분의 정의가 우리 것과 다르면서도 올바를 수 있고, 그럴 때는 예제에 다른 증명이 필요할 수 있습니다. (제시한 증명에는 아직 이야기하지 않은 택틱이 여럿 쓰였다는 것을 눈치챘을 텐데, {name}`NoStutter`를 정의할 수 있는 여러 방식에 대해 더 튼튼하게 동작하도록 하기 위해서입니다. 아마 주석만 풀고 그대로 써도 되겠지만, 더 기본적인 택틱으로 각 예제를 증명해도 됩니다.)

```lean
example : NoStutter [3, 1, 4, 1, 5, 6] := by
  suggested!
    constructor; intro contra; contradiction
    constructor; intro contra; contradiction
    constructor; intro contra; contradiction
    constructor; intro contra; contradiction
    constructor; intro contra; contradiction
    constructor

example : NoStutter (@List.nil Nat) := by
  suggested!
    constructor

example :  NoStutter [5] := by
  suggested!
    constructor
```

```lean
example : ¬ (NoStutter [3, 1, 1, 4]) := by
  suggested!
    intro contra
    inversion contra with
    | cons contra =>
      inversion contra with
      | cons _ h _ => contradiction
```

:::grade
`GRADE_MANUAL 3: nostutter`
:::
:::::

:::dev "Yipeng Liu (berberman)" PotentialImprovement
The proofs in the following exercises are a bit awkward to me,
because they require some "internal" `Bool` lemmas in core Lean to simplify the hypotheses.
People would normally run `simp` tactic to access them.
:::

:::::exercise (rating := 4) (name := "filter_challenge") (level := Advanced)
{ref "Poly"}[Poly] 장에서 정의한 {name}`filter`가 추상적인 명세에 들어맞음을 증명해 봅시다. 비형식적으로 말로 풀어 쓴 명세는 다음과 같습니다.

`l₁`과 `l₂`의 원소를 모두 똑같이, `l₁`과 `l₂`에서와 같은 순서로 포함하되 그 원소들이 서로 끼워 넣어져 있을 수도 있는 리스트 `l`을 `l₁`과 `l₂`의 "순서 보존 병합"(in-order merge)이라고 합니다. 예를 들어 다음 리스트는

```display
[1, 4, 6, 2, 3]
```

다음 리스트와

```display
[1, 6, 2]
```

다음 리스트의 순서 보존 병합입니다.

```display
[4, 3].
```

이제 타입 `α`, 함수 `test : α → Bool`, 그리고 타입이 `List α`인 리스트 `l`이 있다고 합시다. 또한 `l`이 두 리스트 `l₁`과 `l₂`의 순서 보존 병합이며, `l₁`의 모든 항목은 `test`를 만족하고 `l₂`의 어떤 항목도 `test`를 만족하지 않는다고 합시다. 그러면 `filter test l = l₁`입니다.

먼저 한 리스트가 다른 두 리스트의 병합이라는 것이 무슨 뜻인지 정의하세요. `def`가 아니라 `inductive` 관계로 정의해야 합니다.

```lean
inductive Merge {α : Type} : List α → List α → List α → Prop where
-- SOLUTION
  | nil : Merge [] [] []
  | left {x : α} {l₁ l₂ l₃ : List α}
      (h : Merge l₁ l₂ l₃) :
      Merge (x :: l₁) l₂ (x :: l₃)
  | right {x : α} {l₁ l₂ l₃ : List α}
      (h : Merge l₁ l₂ l₃) :
      Merge l₁ (x :: l₂) (x :: l₃)
-- END SOLUTION

theorem merge_filter (α : Type) (test : α → Bool) (l l₁ l₂ : List α)
  (h : Merge l₁ l₂ l)
  (h₁ : l₁.allb test)
  (h₂ : l₂.allb (fun x => !test x)) :
  filter test l = l₁ := by
  solution!
    induction h with
    | nil => rfl
    | left h' ih =>
      rw [List.allb_cons, Bool.and_eq_true] at h₁
      obtain ⟨htest, h₁⟩ := h₁
      rw [filter_cons_of_pos htest]
      congr 1; apply ih
      · assumption
      · assumption
    | right h' ih =>
      rw [List.allb_cons, Bool.and_eq_true,
        Bool.not_eq_eq_eq_not, Bool.not_true] at h₂
      obtain ⟨htest, h₂⟩ := h₂
      rw [filter_cons_of_neg htest]
      congr 1; apply ih
      · assumption
      · assumption
```

:::autogradedHole Merge
:::

:::gradeTheorem 6 merge_filter
:::
:::::

:::::exercise (rating := 5) (name := "filter_challenge_2") (level := Advanced) (optional := true)
{name}`filter`의 동작을 규정하는 또 다른 방법은 다음과 같습니다. `l`의 부분 수열 가운데 모든 원소에 대해 `test`가 `true`로 평가된다는 성질을 가진 것 중에서는 `filter test l`이 가장 깁니다. 이 주장을 형식화하고 증명하세요.

:::solution

```lean
namespace FilterChallenge

open LePlayground

/- Here's a polymorphic version of `Subseq` we've seen above. -/
inductive Subseq {α : Type} : List α → List α → Prop where
  | nil {l : List α} : Subseq [] l
  | take {x : α} {l₁ l₂ : List α}
      (h : Subseq l₁ l₂) :
      Subseq (x :: l₁) (x :: l₂)
  | skip {x : α} {l₁ l₂ : List α}
      (h : Subseq l₁ l₂) :
      Subseq l₁ (x :: l₂)

/- A few lemmas about subseq. -/
namespace Subseq

theorem drop_l {α : Type} {x : α} {l₁ l₂ : List α}
    (h : Subseq (x :: l₁) l₂) : Subseq l₁ l₂ := by
  induction l₂ generalizing l₁ with
  | nil => inversion h
  | cons _ _ ih =>
    inversion h with
    | take hs =>
      constructor; assumption
    | skip hs =>
      constructor; apply ih; assumption

theorem drop {α : Type} {x : α} {l₁ l₂ : List α}
    (h : Subseq (x :: l₁) (x :: l₂)) : Subseq l₁ l₂ := by
  inversion h with
  | take => assumption
  | skip => apply drop_l; assumption

end Subseq

/-- A list is _maximal_ with property `P` if it has the property, and
    every other list with the property is at most as long as it is. -/
def Maximal {α : Type} (maxList : List α) (P : List α → Prop) : Prop :=
  P maxList ∧ ∀ (l : List α), P l → l.length ≤ maxList.length

/-- A "good subsequence" for a given list `l` and a `test` is a
    subsequence of `l` all of whose members evaluate to `true` under
    the `test`. -/
def GoodSubseq {α : Type} (test : α → Bool) (l lsub : List α) :=
  Subseq lsub l ∧ lsub.allb test

/-- Good subsequences can be extended with good elements. -/
theorem GoodSubseq.extend {α : Type} {x : α}
    {l lsub : List α} {test : α → Bool} (hx : test x = true)
    (h : GoodSubseq test l lsub) :
    GoodSubseq test (x :: l) (x :: lsub) := by
  obtain ⟨hsub, hall⟩ := h
  constructor
  · constructor; assumption
  · rw [List.allb_cons, Bool.and_eq_true]
    constructor
    · assumption
    · assumption

/-- If `maxList` is a maximal good subsequence of `x :: l` and `x` is not good,
    then `maxList` is also a maximal good subsequence of `l`. -/
theorem maximal_strengthening {α : Type} {x : α}
    {maxList l : List α} {test : α → Bool} (hx : test x = false)
    (h : Maximal maxList (GoodSubseq test (x :: l))) :
    Maximal maxList (GoodSubseq test l) := by
  obtain ⟨⟨hsub, hall⟩, hlen⟩ := h
  constructor
  constructor
  · inversion hsub with
    | nil => constructor
    | take l₁ hsub =>
      rw [List.allb_cons, Bool.and_eq_true] at hall
      obtain ⟨ht, _⟩ := hall
      rw [hx] at ht; contradiction
    | skip => assumption
  · assumption
  · intro l ⟨hsub', hall'⟩; apply hlen; constructor
    · constructor; assumption
    · assumption

/- Some easy lemmas about filter: its result is a good subsequence of
    the original list. -/

theorem filter_subseq {α : Type} (l : List α) (test : α → Bool) :
    Subseq (filter test l) l := by
  induction l with
  | nil => rw [filter_nil]; constructor
  | cons x xs ih =>
    cases h : (test x)
    · rw [filter_cons_of_neg h]
      constructor; assumption
    · rw [filter_cons_of_pos h]
      constructor; assumption

theorem filter_all {α : Type} (l : List α) (test : α → Bool) :
    (filter test l).allb test := by
  induction l with
  | nil => rfl
  | cons x xs ih =>
    cases h : (test x)
    · rw [filter_cons_of_neg h]; assumption
    · rw [filter_cons_of_pos h, List.allb_cons, Bool.and_eq_true]
      constructor
      · assumption
      · assumption

/- And now for the main theorem: `lsub` is a maximal good subsequence
    of `l` if and only if `filter test l = lsub` -/
theorem filter_spec2 {α : Type} (l lsub : List α) (test : α → Bool) :
    Maximal lsub (GoodSubseq test l) ↔ filter test l = lsub := by
  constructor
  · induction l generalizing lsub with
    | nil =>
      intro ⟨⟨hsub, hall⟩, hlen⟩
      inversion hsub
      rw [filter_nil]
    | cons x xs ih =>
      cases htest : test x with
      | false =>
        rw [filter_cons_of_neg htest]
        · intro hmax; apply ih
          apply maximal_strengthening htest hmax
      | true =>
        intro ⟨⟨hsub, hall⟩, hlen⟩
        /- in this case, `lsub` must begin with `x`, since otherwise it
        wouldn't be maximal. -/
        cases lsub with
        | nil =>
          -- lsub = [] (impossible: contradicts maximality of lsub)
          have contra : [x].length ≤ ([] : List α).length := by
            apply hlen
            constructor
            · constructor; constructor
            · rw [List.allb_cons, List.allb_nil, Bool.and_true]
              assumption
          contradiction
        | cons x' xs' =>
          have heq : x = x' := by -- because of maximality again
            inversion hsub with
            | take hsub => rfl
            | skip hsub =>
              -- contradiction, since x :: x' :: xs' would be longer
              have contra : (x :: x' :: xs').length ≤ (x' :: xs').length := by
                apply hlen; constructor
                · constructor; assumption
                · rw [List.allb_cons, List.allb_cons, Bool.and_eq_true, Bool.and_eq_true]
                  rw [List.allb_cons, Bool.and_eq_true] at hall
                  constructor; assumption; assumption
              rw [List.length_cons, List.length_cons] at contra
              apply le_of_succ_le_succ at contra
              apply le_not_succ_le_self at contra
              contradiction
          subst heq; rw [filter_cons_of_pos htest]
          congr; apply ih; constructor; constructor
          · exact hsub.drop
          · rw [List.allb_cons, Bool.and_eq_true] at hall
            obtain ⟨_, _⟩ := hall; assumption
          · intro l' hgood
            rw [List.length_cons] at hlen
            apply le_of_succ_le_succ
            apply hlen (x :: l')
            exact hgood.extend htest
  · intro hfilter
    constructor; rw [← hfilter]
    constructor
    · apply filter_subseq
    · apply filter_all
    · intro l' ⟨hsub, hall⟩
      induction l generalizing l' lsub with
      | nil =>
        inversion hsub; rw [List.length_nil]
        apply zero_le
      | cons x xs ih =>
        cases htest : test x with
        | false =>
          rw [filter_cons_of_neg htest] at hfilter
          · apply ih _ hfilter _ _ hall
            inversion hsub with
            | nil => constructor
            | take l hsub =>
              rw [List.allb_cons, Bool.and_eq_true] at hall
              obtain ⟨ht, _⟩ := hall
              rw [ht] at htest
              contradiction
            | skip hsub => assumption
        | true =>
          rw [filter_cons_of_pos htest] at hfilter
          rw [← hfilter, List.length_cons]
          inversion hsub with
          | nil => rw [List.length_nil]; apply zero_le
          | take l hsub =>
            rw [List.length_cons]
            apply succ_le_succ
            apply ih _ (by rfl) _ hsub
            rw [List.allb_cons, Bool.and_eq_true] at hall
            obtain ⟨_, h⟩ := hall
            exact h
          | skip hsub =>
            apply Le.step
            apply ih _ (by rfl) _ hsub hall

end FilterChallenge
```
:::
:::::

:::::exercise (rating := 4) (name := "palindromes") (optional := true)
회문(palindrome)은 거꾸로 읽어도 바로 읽을 때와 같은 수열입니다.

- 회문이라는 것이 무슨 뜻인지 담아내는 `List α` 위의 귀납적 명제 `Pal`을 정의하세요. (힌트: 경우가 세 개 필요합니다.)

- 다음을 진술하는 `pal_append_reverse`를 증명하세요.

```display
∀ l, Pal (l ++ l.reverse).
```

- 다음을 진술하는 `pal_reverse`를 증명하세요.

```display
∀ l, Pal l → l = l.reverse.
```

추가 점수를 원한다면, 다음 타입의 생성자 _하나만_ 있는 다른 정의로 같은 정리들을 증명해 보세요.

```display
∀ l, l = l.reverse → Pal l
```

```lean
inductive Pal {α : Type} : List α → Prop where
-- SOLUTION
  | nil : Pal []
  | singleton {x : α} : Pal [x]
  | cons_snoc {x : α} {l : List α} (h : Pal l) : Pal (x :: (l ++ [x]))
-- END SOLUTION
```

```lean
example : Pal ([] : List Nat) := by
  suggested!
    constructor

example : Pal [1] := by
  suggested!
    constructor

example : Pal [1, 2, 1] := by
  suggested!
    apply Pal.cons_snoc (l := [2])
    constructor

example : Pal [1, 2, 3, 2, 1] := by
  suggested!
    apply Pal.cons_snoc (l := [2, 3, 2])
    apply Pal.cons_snoc (l := [3])
    constructor
```

```lean
theorem pal_append_reverse (α : Type) (l : List α) :
    Pal (l ++ l.reverse) := by
  solution!
    induction l with
    | nil => rw [List.reverse_nil, List.append_nil]; constructor
    | cons x xs ih =>
      rw [List.reverse_cons, List.cons_append, ← List.append_assoc]
      constructor; assumption
```

:::dev PotentialImprovement
Note that we're using some standard library stuff here...
We should at least explicitly qualify them...
:::

```lean
theorem pal_reverse {α : Type} {l : List α} (hp : Pal l) : l = l.reverse := by
  solution!
    induction hp with
    | nil => rw [List.reverse_nil]
    | singleton =>
      rw [List.reverse_cons, List.reverse_nil, List.nil_append]
    | cons_snoc h ih =>
      rw [List.reverse_cons, List.reverse_append, ← List.cons_append, ← ih]
      congr
```

:::::

:::::exercise (rating := 4) (name := "NoDup") (level := Advanced) (optional := true) (manual := true)
`∈` 성질을 사용해 명제 `Disjoint l₁ l₂`를 정의하세요. 이 명제는 `l₁`과 `l₂`가 공통 원소가 없는 (원소 타입이 `α`인) 리스트일 때 정확히 그때 증명 가능해야 합니다.

```lean
def Disjoint {α : Type} (l₁ l₂ : List α) : Prop :=
  solution!(∀ {x : α}, x ∈ l₁ → ¬ x ∈ l₂)
```

다음으로 `∈` 성질을 사용해 귀납적 명제 `NoDup l`을 정의하세요. 이 명제는 `l`이 모든 원소가 서로 다른 (원소 타입이 `α`인) 리스트일 때 정확히 그때 증명 가능해야 합니다. 예를 들어 `NoDup ([1, 2, 3, 4] : List Nat)`과 `NoDup ([] : List Bool)`은 증명 가능해야 하고, `NoDup ([1, 2, 1] : List Nat)`과 `NoDup ([true, true] : List Bool)`은 증명 가능하지 않아야 합니다.

```lean
inductive NoDup {α : Type} : List α → Prop where
-- SOLUTION
  | nil : NoDup []
  | cons {x : α} {l : List α}
    (hnin : ¬ x ∈ l) (h : NoDup l) : NoDup (x :: l)
-- END SOLUTION
```

마지막으로 `Disjoint`, `NoDup`, `++`(리스트 이어 붙이기)를 연관 짓는 흥미로운 정리를 하나 이상 진술하고 증명하세요.

:::solution

Here are some possible answers:

```lean
theorem NoDup.append {α : Type} {l₁ l₂: List α}
    (h₁ : NoDup l₁) (h₂ : NoDup l₂) (hdis : Disjoint l₁ l₂) :
    NoDup (l₁ ++ l₂) := by
  induction l₁ generalizing l₂ with
  | nil => rw [List.nil_append]; assumption
  | cons x xs ih =>
    constructor
    · intro contra
      rw [List.append_eq, List.mem_append] at contra
      cases contra with
      | inl =>
        inversion h₁ with
        | _ hdup hin => apply hin; assumption
      | inr contra =>
        apply hdis _ contra
        rw [List.mem_cons]; left; rfl
    · apply ih _ h₂ _
      · inversion h₁; assumption
      · intros x hin
        apply hdis; rw [List.mem_cons]
        right; assumption

theorem NoDup.isDisjoint {α : Type} {l₁ l₂: List α}
    (h : NoDup (l₁ ++ l₂)) : Disjoint l₁ l₂ := by
  intro x hin contra
  induction l₁ generalizing l₂ x with
  | nil => rw [List.mem_nil_iff] at hin; contradiction
  | cons x xs ih =>
    rw [List.mem_cons] at hin
    inversion h with
    | cons hdup hnin =>
      cases hin with
      | inl hin =>
        subst hin; apply hnin
        rw [List.append_eq, List.mem_append]; right; assumption
      | inr hin => exact ih hdup hin contra

/- We can also show the following results about `NoDup` and `++`
   by themselves -/
theorem NoDup.left {α : Type} {l₁ l₂: List α}
    (hdup : NoDup (l₁ ++ l₂)) : NoDup l₁ := by
  induction l₁ generalizing l₂ with
  | nil => constructor
  | cons x xs ih =>
    inversion hdup with
    | cons hdup' hin =>
      constructor
      · intro contra; apply hin
        rw [List.append_eq, List.mem_append]; left; assumption
      · exact ih hdup'

theorem NoDup.right {α : Type} {l₁ l₂ : List α}
    (h : NoDup (l₁ ++ l₂)) : NoDup l₂ := by
  induction l₁ generalizing l₂ with
  | nil => rw [List.nil_append] at h; assumption
  | cons x xs ih =>
    inversion h
    apply ih; assumption

/- This theorem combines the various lemmas to give a complete
   characterization -/
theorem NoDup.disjoint_app {α : Type} {l₁ l₂ : List α} :
    NoDup (l₁ ++ l₂) ↔
    (NoDup l₁ ∧ NoDup l₂ ∧ Disjoint l₁ l₂) := by
  constructor
  · intro hdup
    constructor; exact left hdup
    constructor; exact right hdup
    exact isDisjoint hdup
  · intro ⟨h₁, ⟨h₂, h₃⟩⟩
    exact append h₁ h₂ h₃
```

:::

:::grade
```
GRADE_MANUAL 6: NoDup
```
:::

:::::

:::::exercise (rating := 5) (name := "pigeonhole_principle") (level := Advanced) (optional := true)
_비둘기집 원리_(pigeonhole principle)는 개수 세기에 관한 기본적인 사실을 말합니다. `n`개보다 많은 물건을 `n`개의 비둘기집에 나누어 넣으면, 어떤 비둘기집에는 적어도 두 개의 물건이 들어 있어야 한다는 것입니다. 흔히 그렇듯이, 수에 관한 이 겉보기에 자명한 사실을 증명하려면 자명하지 않은 장치가 필요한데, 이제 우리에게는 그만한 장치가 있습니다...

먼저 쉽고 유용한 보조정리를 증명하세요.

```lean
theorem List.mem_split {α : Type} {x : α} {l : List α} (hin : x ∈ l) :
    ∃ l₁ l₂, l = l₁ ++ x :: l₂ := by
  solution!
    -- Lean의 코어 라이브러리에는 바로 이 보조정리가 `List.append_of_mem`이라는 이름으로 있습니다
    induction l generalizing x with
    | nil => rw [List.mem_nil_iff] at hin; contradiction
    | cons x' xs' ih =>
      rw [List.mem_cons] at hin
      cases hin with
      | inl hin =>
        subst hin
        exists []
        exists xs'
      | inr hin =>
        have ⟨l₁', ⟨l₂', ih⟩⟩ := ih hin
        subst ih
        exists x' :: l₁'
        exists l₂'
```

이제 `Repeats l`이 `l`에 반복되는 원소가 적어도 하나 있음을 단언하도록 성질 `Repeats`를 정의하세요.

```lean
inductive Repeats {α : Type} : List α → Prop where
  -- SOLUTION
  | head {x : α} {l : List α} (h : x ∈ l)     : Repeats (x :: l)
  | tail {x : α} {l : List α} (h : Repeats l) : Repeats (x :: l)
  -- END SOLUTION
```

:::grade
```
GRADE_MANUAL 2: Repeats
```
:::

이제 비둘기집 원리를 형식화하는 한 가지 방법을 소개합니다. 리스트 `l₂`는 비둘기집 레이블의 리스트를 나타내고, 리스트 `l₁`은 물건들의 리스트에 붙인 레이블들을 나타낸다고 합시다. 물건이 레이블보다 많으면 적어도 두 물건은 같은 레이블을 가져야 합니다. 즉 리스트 `l₁`에는 반복이 있어야 합니다.

배중률을 사용해 `∈` 성질이 결정 가능함을, 즉 `∀ x l, (x ∈ l) ∨ ¬ (x ∈ l)`임을 보이면 이 증명이 훨씬 쉬워집니다. {ref "Logic"}[Logic] 장에서 본 `by_cases` 택틱을 떠올려 보세요!

:::dev
HIDE: APT21: Apparently, this is really quite hard; even the strongest
students couldn't do it this year.
:::

:::dev "Yipeng Liu (berberman)"
I reworked the proof and felt the list membership reasoning is too distracting.
Maybe move to the Automation chapter for `simp`.
:::

```lean
open LePlayground in
theorem pigeonhole_principle {α : Type} {l₁ l₂ : List α}
    (hin : ∀ x, x ∈ l₁ → x ∈ l₂)
    (hlen : l₂.length < l₁.length) :
    Repeats l₁ := by
  solution!
    induction l₁ generalizing l₂ with
    | nil =>
      rw [List.length_nil] at hlen
      apply lt_not_lt_zero at hlen
      contradiction
    | cons x xs ih =>
      by_cases h : x ∈ xs
      · exact Repeats.head h
      · apply Repeats.tail
        have h₂ : x ∈ l₂ := by
          apply hin; rw [List.mem_cons]; left; rfl
        obtain ⟨l₂a, l₂b, rfl⟩ := List.mem_split h₂
        have hin₂ : ∀ y, y ∈ xs → y ∈ l₂a ++ l₂b := by
          intro y hy
          have hy₂ : y ∈ l₂a ++ x :: l₂b := by
            apply hin
            rw [List.mem_cons]
            right
            exact hy
          rw [List.mem_append] at hy₂
          obtain hya | hy₂ := hy₂
          · rw [List.mem_append]
            left
            exact hya
          · rw [List.mem_cons] at hy₂
            obtain rfl | hyb := hy₂
            · contradiction
            · rw [List.mem_append]
              right
              exact hyb
        have hlen₂ : (l₂a ++ l₂b).length < xs.length := by
          rw [List.length_append, List.length_cons,
              List.length_cons, ← Nat.add_assoc] at hlen
          rw [List.length_append]
          apply le_of_succ_le_succ
          exact hlen
        apply ih hin₂ hlen₂
```

:::dev PotentialImprovement
```
A student came up with

Definition repeats {α} (xs: List α) : Prop :=
  exists x ps qs rs,  xs = ps ++ [x] ++ qs ++ [x] ++ rs.
Should check to see how much harder this makes things.
```
:::

:::solution

Here is a different way to prove the pigeonhole principle, adapted from
proofs by Daniel Schepler and N. Raghavendra. Unlike the proof above, it
never needs to decide whether an element belongs to a list, so it does not
rely on the law of excluded middle.

```lean
-- Claude-generated solution
theorem repeats_insert {α : Type} (l₁ l₂ : List α) (x : α)
    (h : x ∈ l₁ ++ l₂) : Repeats (l₁ ++ x :: l₂) := by
  induction l₁ generalizing l₂ with
  | nil => exact Repeats.head h
  | cons y ys ih =>
    simp only [List.cons_append, List.mem_cons] at h ⊢
    obtain rfl | h := h
    · exact Repeats.head (List.mem_append.mpr (Or.inr List.mem_cons_self))
    · exact Repeats.tail (ih l₂ h)

theorem pigeonhole_aux {α : Type} (l₁ : List α) :
    ∀ (u l₂ : List α),
      (∀ x, x ∈ l₁ → x ∈ u ++ l₂) →
      l₂.length < l₁.length →
      Repeats (u ++ l₁) := by
  induction l₁ with
  | nil => intro u l₂ _ hlen; simp at hlen
  | cons x t ih =>
    intro u l₂ hin hlen
    have hx : x ∈ u ++ l₂ := hin x List.mem_cons_self
    rcases List.mem_append.mp hx with hxu | hxl₂
    · exact repeats_insert u t x (List.mem_append.mpr (Or.inl hxu))
    · obtain ⟨l₂a, l₂b, rfl⟩ := List.mem_split hxl₂
      have heq : u ++ x :: t = (u ++ [x]) ++ t := by rw [List.append_assoc]; rfl
      rw [heq]
      apply ih (u ++ [x]) (l₂a ++ l₂b)
      · intro y hy
        have hy' : y ∈ u ++ (l₂a ++ x :: l₂b) := hin y (List.mem_cons_of_mem x hy)
        simp only [List.mem_append, List.mem_cons, List.not_mem_nil, or_false] at hy' ⊢
        rcases hy' with hyu | hyl | hyx | hyb
        · exact Or.inl (Or.inl hyu)
        · exact Or.inr (Or.inl hyl)
        · exact Or.inl (Or.inr hyx)
        · exact Or.inr (Or.inr hyb)
      · simp only [List.length_append, List.length_cons] at hlen ⊢
        omega

theorem pigeonhole_principle' {α : Type} {l₁ l₂ : List α}
    (hin : ∀ x, x ∈ l₁ → x ∈ l₂) (hlen : l₂.length < l₁.length) :
    Repeats l₁ :=
  pigeonhole_aux l₁ [] l₂ hin hlen
```
:::
:::::
::::::

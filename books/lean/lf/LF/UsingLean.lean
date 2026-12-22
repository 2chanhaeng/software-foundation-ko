import SFLMeta

import LF.Basics
import LF.Induction

open Verso.Genre Manual
open SFLMeta

#doc (Manual) "UsingLean: 증명 보조기의 힘을 온전히 활용하기" =>
%%%
tag := "UsingLean"
htmlSplit := .never
file := some "UsingLean"
%%%

:::ignore
```lean -show
variable (n : Nat)
```
:::

:::instructors
This chapter introduces more idiomatic design patterns in Lean via
the standard library's natural numbers, and what Lean in the wild
might more resemble. Notable new tactics are {tactic}`calc`.
It is relatively short, and should take about 30 minutes to cover.
:::

이 장에서는 Lean이 제공하는 더 강력한 도구를 사용하여 더 관용적인 Lean 코드를 작성하는 법을 배웁니다.

:::full
여기에는 표준 라이브러리의 자연수, 표준 라이브러리에서 보조정리를 찾아 주는 택틱, 보조정리를 체계적으로 묶어 두는 네임스페이스, 그리고 증명을 더 읽기 쉽고 간결하게 만들어 주는 새 택틱 {tactic}`calc`가 포함됩니다.
:::

# 더 강력한 자연수

:::full
지금까지는 {ref "Basics"}[Basics] 장에서 정의한 `Nat` 타입을 사용해, 우리가 직접 만든 자연수로 작업해 왔습니다.

짐작했겠지만 Lean에는 자연수 타입이 내장되어 있습니다. 이름도 똑같이 {name}`Nat`이며, 기본적으로 모든 `.lean` 파일에 자동으로 임포트됩니다. 그 정의는 우리가 만든 `Nat`과 본질적으로 같지만, 유용한 정리를 모아 둔 커다란 라이브러리가 함께 딸려 옵니다. 프로그래머와 수학자는 보통 {tactic}`rewrite` 단계를 손으로 하나하나 적는 대신 이 정리들을 _자동으로_ 적용합니다. 예를 들어, 다음은 우리가 만든 `Nat`으로 등식을 증명하는 간단한 예입니다.
:::

:::terse
Whereas we performed manual {tactic}`rewrite` steps on our custom `Nat`s ...
:::

```lean
section OldNats
open NatPlayground.Nat
example : (two * two : NatPlayground.Nat) = four := by
  rewrite [two_eq_succ_one, one_eq_succ_zero]
  rewrite [mul_succ, mul_succ, mul_zero]
  rewrite [add_succ, add_succ, add_zero]
  rewrite [add_succ, add_succ, add_zero]
  rfl
```

:::full
우리는 {name}`mul`과 {name}`add` 같은 정의에 `attribute [irreducible]`을 붙여서 Lean이 이런 교육용 스타일을 강제하도록 했습니다. 그 때문에 정의를 단순화하는 대신 {tactic}`rw` 같은 택틱을 써서 증명을 작성해야 했습니다.

이런 방식은 교재에서 자연수의 구조를 이해하고 증명 작성을 일찍부터 연습하는 데에는 유용합니다. 하지만 길게 보면 지루하기도 합니다.

프로그래머와 수학자는 이렇게 하는 대신 내장된 {name}`Nat`과 Lean의 강력한 기능을 사용하여 자연수에 관한 성질을 _자동으로_ 증명하고 자연수로 계산합니다.
:::

:::terse
... we can simplify Lean's built-in {name}`Nat`s automatically.
:::

```lean
end OldNats
-- 이제 Lean에 내장된 자연수를 사용합니다.
example : (2 * 2 : Nat) = 4 := by rfl
```

:::full
`: Nat`이라는 표기는 Lean에 내장된 {name}`Nat` 타입을 사용한다는 것을 Lean에게 알려 줍니다. 내장 {name}`Nat` 라이브러리의 정의에는 `@[irreducible]`이 붙어 있지 않으므로, 자연수에 대한 함수를 _자동으로 단순화_할 수 있습니다. 함수의 저수준 동작이 증명의 주된 관심사가 아닐 때에는 이렇게 하는 것이 적절합니다.
:::
이렇게 하면 큰 수를 다룰 때 무척 편리합니다. 다음과 같은 예를 증명하는 데 필요한 수백, 수천 개의 {tactic}`rewrite` 단계를 일일이 적고 싶지는 않을 테니까요!

```lean
example : (2 * 3 + 4 * 5 : Nat) * 6 = 156 := by rfl
```

물론 항의 값을 알 수 없는 목표는 여전히 {tactic}`rfl`로 닫을 수 없습니다.

```lean
example (n m : Nat) (h : n = m) : n = m := by
  -- 여기서는 `rfl`이 통하지 않습니다!
  -- 먼저 `h`로 목표를 재작성하면 양변이 똑같아집니다.
  rw [h]
```

이제부터는 내장 {name}`Nat` 타입을 사용합니다.
:::full
`<theorem>`에 해당하는 Lean의 정리를 가리킬 때는 `Nat.<theorem>`이라고 쓰겠습니다. 관례상 어떤 타입에 관한 정리는 그 타입의 네임스페이스 안에 둡니다.
:::

# 표준 라이브러리에서 정리 찾기

::::full
내장 {name}`Nat`에 관한 정리는 우리가 직접 작성하거나 증명한 것이 아니므로, 쓸 수 있는 정리를 모두 알고 있지는(또는 기억하지는) 못할 수 있습니다.

Lean은 특정 증명을 하는 도중에 쓸모 있을 만한 정리를 표준 라이브러리에서 찾아 주는 방법을 몇 가지 제공합니다. 첫 번째 방법은 {tactic}`exact?` 택틱입니다. 이 택틱은 문맥의 가설과 함께 적용하여 현재 목표를 정확히 닫을 수 있는 정리를 표준 라이브러리에서 찾아 줍니다.
::::

::::terse
Use the {tactic}`exact?` tactic to search for relevant theorems in the standard library.
::::

```lean (name := exact?_add_comm)
example (n m : Nat) : n + m = m + n := by
  exact?
```

::::full
```leanOutput exact?_add_comm
Try this:
  [apply] exact Nat.add_comm n m
```

VS Code에서 Lean 확장을 사용하고 있다면, InfoView에 목표를 닫을 정리를 제안하는 파란색 `[apply]` 버튼이 나타납니다. 또는 VS Code가 {tactic}`exact?` 위에 인라인 제안(전구) 버튼을 보여 줄 수도 있습니다. 두 버튼 중 어느 것을 클릭해도 {tactic}`exact?`가 있던 자리가 이 택틱이 찾아낸, 증명을 완성하는 택틱으로 바뀝니다. 관용적인 Lean 코드라면 완성된 증명에 {tactic}`exact?` 택틱(또는 그 밖의 `?` 택틱)이 남아 있어서는 안 됩니다.

{tactic}`exact?` 택틱은 라이브러리 정리 하나만 있으면 증명을 끝마칠 수 있을 때에는 유용하지만, 증명의 한복판에 깊이 들어가 있거나 증명을 어떻게 시작해야 할지 고민할 때에는 그다지 도움이 되지 않습니다. 다행히 도움이 되는 다른 택틱도 있습니다.

{tactic}`rw?` 택틱은 현재 목표를 (_완성_하는 대신) _재작성_하는 데 쓸 수 있는 정리를 모두 찾아 줍니다.
::::

::::terse
You can also use {tactic}`rw?` to look for theorems to rewrite by.
::::

```lean (name := rw?_add_comm)
example (n m : Nat) : n + m = m + n := by
  rw?
```

::::full
```leanOutput rw?_add_comm (allowDiff := 1)
Try this:
  [apply] rw [Nat.add_comm]
```

하지만 {tactic}`exact?`와 달리, {tactic}`rw?`가 어떤 정리를 제안했다고 해서 그 정리가 반드시 쓸모 있다는 뜻은 아닙니다. 아래 예에서 {tactic}`rw?`가 제안하는 정리 가운데 상당수는 증명을 완성하는 방향으로 진전을 가져다주지 못합니다. 어느 제안이 쓸모 있어 보이는지 꼼꼼히 살펴보아야 합니다.
::::

:::terse
Just because {tactic}`rw?` suggests a theorem does not mean that it will be useful;
choose carefully from its suggestions (if at all).
:::

```lean +error
example (n m k : Nat) :
   (n + m) + k = m + (n + k) := by
  -- 여기서는 살펴봐야 할 제안이 아주 많습니다!
  rw?
```

:::::full
{tactic}`rw?`를 무턱대고 사용하면서 그 제안을 제대로 따져 보지도 않고 받아들이는 일은 하지 않기를 강력히 권합니다! 그렇게 증명을 작성하면 느리고 답답하기만 하다는 것을 알게 될 것입니다. 그 대신 다음 단계를 개념적으로 어떻게 진행하고 싶은지 먼저 생각해 낸 다음, {tactic}`rw?`를 사용해 그 단계를 구현하는 정리를 찾아보기를 권합니다. 그런 정리가 없다면 직접 증명해야 할 수도 있습니다.

::::exercise (rating := 1) (name := "mul_three_beq")
{name}`Nat`에 관한 다음 정리들을 증명하세요. 귀납법은 필요하지 않을 것입니다. 필요한 정리는 {tactic}`rw?`와 {tactic}`exact?`로 찾으세요.

```lean
theorem mul_three (n : Nat) :
    3 * n = n + n + n := by
  solution!
    rw [Nat.add_one_mul, Nat.two_mul]
```

:::gradeTheorem 1 mul_three
:::

```lean
theorem mul_three_beq (n : Nat) :
    (3 * n == n + n + n) = true := by
  solution!
    rw [Nat.beq_eq_true_eq]
    exact mul_three n
```

:::gradeTheorem 1 mul_three_beq
:::
::::
:::::

# {tactic}`calc`로 증명 구조 잡기

Lean 증명에서 길게 이어지는 {tactic}`rw` 사슬은 유용하지만, 중간 목표가 보이지 않아서 읽기 어려울 때가 있습니다.
::::full
게다가 증명의 항을 정확히 어떻게 변형하고 싶은지 _알고_ 있는데도, {name}`Nat.add_comm`이나 {name}`Nat.add_assoc` 같은 택틱이 어느 부분항을 재작성할지 "짐작"하게 두고 싶지 않을 때도 있습니다.
::::

{tactic}`calc` 택틱은 증명의 중간 목표를 적어 두고, 각 단계에서 어떤 재작성 규칙을 적용할지 정확히 지정할 수 있게 해 줍니다. 이 택틱은 수학 교과서의 증명 스타일을 흉내 내도록 설계되었는데, 그런 증명은 흔히 다음과 같은 모습입니다.

```display
n + (m + k)
= (n + m) + k        ...   [덧셈의 결합 법칙에 의해]
= (m + n) + k        ...   [덧셈의 교환 법칙에 의해]
= m + (n + k)        ...   [덧셈의 결합 법칙에 의해]
```
::::full
이렇게 보면 증명의 중간 단계 하나하나가 눈에 보인다는 점에 주목하세요. 이 정리(즉 `n + (m + k) = m + (n + k)`)를 Lean에서 어떻게 증명할 수 있는지 살펴봅시다.

먼저 이미 알고 있는 스타일로 증명해 보겠습니다.
::::

```lean
example (n m k : Nat) : n + (m + k) = m + (n + k) := by
  rw [← Nat.add_assoc, Nat.add_comm n m, Nat.add_assoc]
```

이번에는 같은 정리를 {tactic}`calc`로 작성해 보겠습니다. 중간 목표 하나하나가 소스 코드에 드러난다는 점에 주목하세요.

```lean
example (n m k : Nat) : n + (m + k) = m + (n + k) := by
  calc n + (m + k) /- 목표의 한쪽 변을 `calc`의 인자로 주고...
       ... 그 뒤의 각 줄은 택틱을 곁들인 변환입니다. -/
    n + (m + k) = (n + m) + k := by rw [Nat.add_assoc]
    (n + m) + k = (m + n) + k := by rw [Nat.add_comm n m]
    /- 어떤 줄이 주 목표에 있는 등식의 다른 쪽 변(여기서는 `m + (n + k)`)과
       일치하면 calc 택틱이 성공합니다. -/
    (m + n) + k = m + (n + k) := by rw [Nat.add_assoc]
```

증명을 다음과 같이 써서 조금 더 간결하게 만들 수도 있습니다.

```lean
example (n m k : Nat) : n + (m + k) = m + (n + k) := by
  calc n + (m + k)
    _ = (n + m) + k := by rw [Nat.add_assoc]
    _ = (m + n) + k := by rw [Nat.add_comm n m]
    _ = m + (n + k) := by rw [Nat.add_assoc]
```

:::::full
앞에서는 {tactic}`calc` 택틱 안의 각 등식의 좌변에 바로 앞 등식의 우변을 되풀이해 적었지만, 이제는 좌변을 통째로 `_`로 바꿀 수 있습니다. 이렇게 하니 우리의 Lean 증명이 앞에서 본 교과서의 증명과 꽤 비슷해 보입니다!

::::exercise (rating := 1) (name := "succ_mul_succ") (manual := true)
{tactic}`rw`를 사용하는 다음 증명을 살펴봅시다.
```lean
theorem succ_mul_succ (n m : Nat) :
    (n + 1) * (m + 1) = n * m + n + m + 1 := by
  rw [Nat.add_mul, Nat.one_mul, Nat.mul_add, Nat.mul_one, ← Nat.add_assoc]
```

이 증명을 {tactic}`calc`를 사용해 다시 작성하세요.
```lean
theorem succ_mul_succ' (n m : Nat) :
    (n + 1) * (m + 1) = n * m + n + m + 1 := by
  solution!
    calc (n + 1) * (m + 1)
      _ = n * (m + 1) + 1 * (m + 1) := by rw [Nat.add_mul]
      _ = n * (m + 1) + (m + 1)     := by rw [Nat.one_mul]
      _ = (n * m + n * 1) + (m + 1) := by rw [Nat.mul_add]
      _ = (n * m + n) + (m + 1)     := by rw [Nat.mul_one]
      _ = n * m + n + m + 1         := by rw [← Nat.add_assoc]
```

:::grade
```
GRADE_MANUAL 1: succ_mul_succ'
```
:::
::::
{tactic}`calc`보다 {tactic}`rw`가 더 마음에 든다면 그래도 괜찮습니다! 둘 다 저마다 쓰임새가 있고, 둘 다 점점 커져 가는 여러분의 택틱 도구 상자에 들어갈 도구입니다.
:::::

:::dev "Niklas Halonen (xhalo32)"
How to grade that `succ_mul_succ'` uses `calc` without cheating?
:::

# {tactic}`rw`로 정의 펼치기

다음은 {name}`Nat`에 관한 몇 가지 정의입니다.

```lean
def addTwice (n : Nat) : Nat := n + n
def addThrice (n : Nat) : Nat := n + n + n
```

`addThrice n`이 `addTwice n`에 `n`을 더한 것과 같음을 증명하고 싶다고 해 봅시다. {tactic}`rfl`로 진행할 수 있으리라 기대할 수도 있지만, 이 방법은 통하지 않습니다.

```lean +error (name := triple_error)
example (n : Nat) : (addThrice n) = n + (addTwice n) := by
  rfl
```

::::full
```leanOutput triple_error
Tactic `rfl` failed: The left-hand side
  addThrice n
is not definitionally equal to the right-hand side
  n + addTwice n

n✝ n : Nat
⊢ addThrice n = n + addTwice n
```
무슨 일이 일어난 걸까요?
::::
정의를 살펴보면, 우리가 증명하려는 것은 결국 다음 등식입니다.

```display
(n + n) + n = n + (n + n)
```

이 두 식은 정의상 같지 않으므로 {tactic}`rfl`만으로는 증명할 수 없습니다.
::::full
자연스러운 다음 단계는 {name}`Nat.add_assoc`으로 재작성하여, 그 결과에 {tactic}`rfl`이 통하게 만드는 것입니다.
::::
```lean +error (name := triple_comm_error)
example (n : Nat) : addThrice n = n + addTwice n := by
  rw [Nat.add_assoc]
```

::::full
이 방법도 통하지 않습니다.

```leanOutput triple_comm_error
Tactic `rewrite` failed: Did not find an occurrence of the pattern
  ?n + ?m + ?k
in the target expression
  addThrice n = n + addTwice n

n✝ n : Nat
⊢ addThrice n = n + addTwice n
```

그 까닭은 {name}`Nat.add_assoc`으로 재작성하려는 식이 정확히 `n + m + k` 꼴이 아니라 {lean}`addThrice n`이기 때문입니다.
::::
구문에만 작용하는 {tactic}`rw`가 덧셈을 볼 수 있도록, {lean}`addThrice`와 {lean}`addTwice`의 바탕이 되는 정의를 펼쳐야 합니다. 이 일은 {tactic}`rw` 택틱으로 할 수 있습니다.

```lean
example (n : Nat) : addThrice n = n + addTwice n := by
  -- `rw [addThrice]`는 `addThrice`를 펼쳐서 그 정의로 바꿉니다
  rw [addThrice]
  -- 이것도 마찬가지로 `addTwice`를 펼칩니다
  rw [addTwice]
  -- 이제 목표를 증명하는 데는 덧셈의 결합 법칙만 있으면 됩니다
  rw [Nat.add_assoc]
```

:::::full
Lean은 대부분의 정의를 자동으로 펼치지 않으므로, 증명이 진행되는 방향을 이끌기 위해 {tactic}`rw` 같은 택틱을 사용하여 목표와 가설에서 정의를 골라 가며 펼칩니다.

::::exercise (rating := 1) (name := "rwUnfold")
{tactic}`rw`를 사용해 `addThrice`의 정의를 적절히 펼쳐서 이 증명을 완성하세요.

```lean
theorem rwUnfold (n m : Nat) (h : m = n) : addThrice m = n + (n + n) := by
  solution!
    rw [h, addThrice, Nat.add_assoc]
```

:::gradeTheorem 1 rwUnfold
:::
::::
:::::

재작성은 가설처럼 {tactic}`rfl`을 쓸 수 없는 곳에서도 사용할 수 있습니다.

```lean
def square (n : Nat) : Nat := n * n

example (n : Nat) (h : square n = 16) : n * n = 16 := by
  rw [square] at h
  exact h
```

여담으로, 가설에 대해서도 `rw? at h`처럼 쓸 수 있습니다.

```lean
example (n m : Nat) (h : 2 * n = m * 2) : n + n = m + m := by
  -- rw?를 사용해 증명을 구성하세요
  workinclass!
    rw [Nat.mul_comm, Nat.mul_two, Nat.mul_two] at h
    exact h
```

::::full
재작성으로 정의를 펼칠 수 있다면 `add_zero`나 `add_succ` 같은 단순화 규칙이 왜 필요한지 궁금할 수 있습니다. 처음에 이 규칙들이 왜 필요한지 설명하면서 언급했듯이, 이 규칙들은 공학적인 이점을 몇 가지 줍니다. 정의가 바뀌더라도 규칙은 대개 그대로 유지되므로 증명이 깨지는 일을 막는 데 도움이 됩니다. 이렇게 증명이 깨지는 일을 피하는 것은 Lean 표준 라이브러리의 일부를 사용하는 증명에서 특히 중요합니다. 표준 라이브러리는 매우 효율적이지만 증명하기에는 덜 편한 방식으로 구현된 경우가 많기 때문입니다.
::::

::::terse
Unfolding should not be overused; simplification rules are (still) useful proof engineering.
::::

# {tactic}`dsimp`를 이용한 정의적 단순화

:::dev "Mike Hicks (mwhicks1)" PotentialImprovement
We will drop dsimp from here and discuss it in Lists instead, using a `NatProd`
example to motivate it. The use of the lambda term here is confusing.
:::

::::full
정의를 펼치고 나면 가설이나 목표가 알아보기 어려워질 때가 있습니다. 그럴 때는 단순화를 해 주면 도움이 될 수 있습니다. {tactic}`rfl`이 하는 것과 비슷한 단순화를 적용하되 등식 목표를 닫으려고 시도하지는 않게 하려면, `dsimp only`나 `dsimp only at h` 택틱을 사용하면 됩니다.
::::

::::terse
`dsimp only` can perform basic simplification:
::::

```lean
example : (fun x => x + 0) n = n := by
  dsimp only -- 함수를 인자에 적용합니다
  rw [Nat.add_zero]
```

여기서 재작성을 시도하기 전에 단순화하지 않으면 오류가 납니다.

```lean +error (name := dsimp_error)
example : (fun x => x + 0) n = n := by
  rw [Nat.add_zero]
```

```leanOutput dsimp_error
Tactic `rewrite` failed: Did not find an occurrence of the pattern
  ?n + 0
in the target expression
  (fun x => x + 0) n = n

n : Nat
⊢ (fun x => x + 0) n = n
```

# 첫 번째 자동화 택틱: {tactic}`repeat`

{tactic}`rw`는 정의를 펼칠 때 한 번에 한 곳씩만 펼칩니다. 그래서 정의가 나타나는 곳마다 따로 재작성해야 합니다.

```lean
example (n m k : Nat) (h : square n + square m + square k = 0) :
    n * n + m * m + k * k = 0 := by
  rw [square, square, square] at h
  exact h
```

::::full
앞에서도 `add_zero` 같은 보조정리를 쓸 때 같은 문제를 겪었고, 그 때문에 여러 번 연달아 재작성해야 하는 상황이 생겼습니다. 이런 상황을 조금 낫게 만들려면 {tactic}`repeat` 택틱 조합자를 사용할 수 있습니다. 이 조합자는 택틱 하나를 인자로 받아 그 택틱을 할 수 있는 만큼 여러 번 반복합니다.
::::

::::terse
Use {tactic}`repeat` to repeat a tactic multiple times.
::::

```lean
example (n m k : Nat) (h : square n + square m + square k = 0) :
    n * n + m * m + k * k = 0 := by
  repeat rw [square] at h
  exact h
```

::::full
{tactic}`repeat` 택틱은 {tactic}`dsimp`와 {tactic}`rfl`을 이용한 단순화와 마찬가지로 Lean에서 증명을 자동화하는 간단한 수단입니다. Lean의 전체 택틱 라이브러리와 택틱을 작성하는 메타프로그래밍 언어는 훨씬 더 많은 것을 제공합니다. {ref "Automation"}[Automation] 장에서는 강력하고 널리 쓰이는 자동화 택틱 {tactic}`simp`를 소개합니다. 이 택틱은 때로 복잡한 목표를 혼자서 해결하기도 합니다. 또한 {tactic}`repeat` 같은 다른 택틱 조합자에 대해서도 이야기할 것입니다.

하지만 지금 이런 도구를 쓰는 것은 논리적 추론, 형식적 정리 증명, 그리고 Lean을 배우는 과정에 도움이 되지 않습니다(사실은 방해가 됩니다!). 게다가 실제 Lean 프로그래머는 자동화를 조심해서 사용합니다. 자동화는 증명의 가독성을 해칠 수 있는데, 실제 현장에서 Lean은 결과를 증명하는 것만큼이나 그 결과를 _전달_하는 데에도 자주 쓰이기 때문입니다. 이 권의 대부분에서 우리는 계속 간단한 택틱과 {tactic}`rw`만 사용할 것입니다. 그렇게 해서 여러분이 작성하는 증명의 바탕에 있는 논리와, 그 논리가 명확히 드러나도록 증명을 구조화하는 방법을 모두 확실히 익히도록 하려는 것입니다.
::::

::::terse
There is much more to say about automation, covered in the
{ref "Automation"}[Automation] chapter.
::::

# 자연수에 대한 함수와 보조정리 다시 정의하기

::::full
이제 Lean 표준 라이브러리를 쓰기로 했으니, 지난 몇 장에서 만든 함수 가운데 일부를 {name}`Nat` 위에서 다시 정의할 수 있습니다. 내장 {name}`Nat` 타입에서는 패턴 {lean}`0`과 {lean}`n + 1`이 각각 {name}`Nat.zero`와 {lean}`Nat.succ n`에 대응한다는 점에 유의하세요. 마찬가지로 패턴 {lean}`n + 2`는 {lean}`n + 1 + 1`과 같습니다.

이 장에서 다룬 기법을 사용해 다음 정리 가운데 몇 개를 증명해 보세요.
::::

::::terse
Let's redefine some functions on Lean's {name}`Nat`s and prove some theorems about them.
::::

```lean
def Nat.even (n : Nat) :=
  match n with
  | 0     => true
  | 1     => false
  | n + 2 => even n

def Nat.odd (n : Nat) := !(even n)

theorem Nat.odd_def (n : Nat) : n.odd = !(n.even) := by rfl

def Nat.minusTwo (n : Nat) : Nat :=
  match n with
  | 0      => 0
  | 1      => 0
  | n' + 2 => n'

def Nat.double (n : Nat) : Nat :=
  match n with
  | 0      => 0
  | n' + 1 => double n' + 2
```

::::full
이 함수들을 {name}`Nat` 네임스페이스 안에 정의했다는 점에 주목하세요. Lean의 이름 짓기 관례에 따르면, 어떤 타입에 대한 함수는 거의 모든 경우에 그 타입의 네임스페이스 안에 정의해야 합니다.

함수를 이렇게 정의하면 Lean의 InfoView가 그 함수를 출력하는 방식에 흥미로운 일이 일어납니다. 다음 정리의 증명 안, {tactic}`rfl` 택틱 앞에서 InfoView를 살펴보세요.
::::

::::terse
Defining functions in the {name}`Nat` namespace changes how they print:
::::

```lean
theorem Nat.even_add_three (n : Nat) : even (n + 3) = even (n + 1) := by
  rfl
```

::::full
Lean은 목표를 정리의 진술에 우리가 적은 그대로 출력하지 않고 {lean}`(n + 3).even = (n + 1).even`이라고 출력합니다! 이것은 Lean의 _필드 표기법_의 한 예입니다. 필드 표기법에서는 어떤 타입의 네임스페이스 안에 있는 함수를 첫 번째 인자 _뒤에_ `.`으로 구분하여 출력합니다. 언뜻 보면 객체 지향 언어의 메서드가 동작하는 방식과 비슷해 보일 수 있지만, 실제로는 지금까지 보아 온 보통의 함수 적용 스타일을 구문만 조금 바꾼 것에 지나지 않습니다. 즉 {lean}`Nat.even n`과 {lean}`n.even`은 완전히 같은 항을 다르게 적은 것일 뿐입니다.

앞 장들에서는 각 파일 맨 위에 `set_option pp.fieldNotation false`를 넣어 이 표기법을 꺼 두었지만, 관용적인 Lean 개발에서는 필드 표기법을 권장하므로 이제부터는 켜 둔 채로 두겠습니다.

예를 들어, 다음 두 예에서 Lean이 목표를 어떻게 다르게 출력하는지 살펴보세요.
::::

::::terse
This printing style is called _field notation_ and can be enabled or disabled with the
`pp.fieldNotation` option.
::::

```lean
set_option pp.fieldNotation false

example (n : Nat) : Nat.double (n + 0) = Nat.double n := by
  rfl

set_option pp.fieldNotation true

example (n : Nat) : Nat.double (n + 0) = Nat.double n := by
  rfl
```

:::::full
::::exercise (rating := 2) (name := "even_succ")
우리가 정의한 `even n`의 불편한 점 하나는 `n = n' + 2`일 때 `n'`에 대해 재귀 호출을 한다는 것입니다. 이 때문에 `n`에 대한 귀납법으로 `even n`에 관한 증명을 하기가 더 어려워집니다. `n' + 2`에 관한 귀납 가설이 필요할 수 있는데, 귀납법은 `n' + 1`에 관한 귀납 가설만 주기 때문입니다. 다음 보조정리는 `even (n + 1)`이 홀짝성을 뒤집는다는 것을 증명하는데, 이는 귀납법과 더 잘 어울리는 또 다른 특성화를 제공합니다. 이 정리가 쓰이는 모습은 {ref "Lists"}[Lists]에서 보게 됩니다.

```lean
theorem Nat.even_succ (n : Nat) :
    (n + 1).even = !(n.even) := by
  solution!
    induction n with
    | zero =>
      rfl
    | succ n' ih =>
      rw [even, ih, Bool.not_not]
```

:::gradeTheorem 2 Nat.even_succ
:::
::::
:::::

앞에서 우리가 만든 {name}`NatPlayground.Nat`에 대해 증명했던 {name}`Nat.even`과 {name}`Nat.double`에 관한 정리 몇 개를 여기서 Lean의 {name}`Nat`에 대해 다시 증명합니다.

```lean
theorem Nat.even_zero : even 0 = true := by rfl
theorem Nat.double_zero : double 0 = 0 := by rfl
theorem Nat.double_succ (n : Nat) : (n + 1).double = n.double + 2 := by rfl
```

:::::full
::::exercise (rating := 2) (name := "double_add")
```lean
theorem Nat.double_add (n : Nat) : n.double = n + n := by
  solution!
    induction n with
    | zero =>
      rw [double_zero]
    | succ n' ih =>
      rw [double_succ, ih, succ_add n' (n' + 1), add_succ n' n']
```

:::gradeTheorem 2 Nat.double_add
:::
::::

::::exercise (rating := 2) (name := "double_mul")
```lean
theorem Nat.double_mul (n : Nat) : n.double = 2 * n := by
  solution!
    rw [double_add, Nat.two_mul]
```

:::gradeTheorem 2 Nat.double_mul
:::
::::

이 책의 나머지 부분에서는 어디서나 Lean에 내장된 자연수를 사용합니다. 또한 보조정리를 찾을 때 `rw?`와 `exact?`를 사용하기를 권합니다(단, 완성된 증명에는 이 택틱들이 남아 있으면 안 됩니다).

이런 도구를 손에 넣었으니, 이제 {ref "Lists"}`Lists`를 시작으로 더 정교한 형태의 데이터에 관한 성질을 증명해 나갈 수 있습니다.
:::::

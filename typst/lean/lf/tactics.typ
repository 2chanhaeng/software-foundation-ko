#import "/lib/sf.typ": *
#show: chapter

= Tactics: 더 많은 기본 택틱 <lf-Tactics>

이 장에서는 함수형 프로그램의 더 흥미로운 성질을 증명하기 시작할 수 있게 해 주는 몇 가지 증명 전략과 택틱을 추가로 소개합니다.

다음과 같은 내용을 살펴봅니다.

- 데이터 생성자에 대해 추론하는 방법 — 특히 생성자가 단사이고 서로 구별된다는 사실을 활용하는 방법
- 경우 분석으로 추론하는 방법에 관한 더 자세한 내용
- "순방향 방식"과 "역방향 방식" 증명 양쪽에서 보조적인 보조정리를 활용하는 방법
- 귀납 가설을 강화하는 방법, 그리고 그런 강화가 언제 필요한지

```
import LF.Poly
import LF.CustomTactics
```

== `injection` 택틱과 `contradiction` 택틱 <lf-Tactics--1>

자연수의 정의를 떠올려 봅시다.

#code-role("recall")[```lean
inductive Nat : Type where
  | zero
  | succ (n : Nat)
```]

이 정의에 따르면 모든 수는 정확히 두 가지 형태 중 하나입니다. 생성자 `0`이거나, 다른 수에 생성자 `.succ`을 적용해 만든 것입니다. 이 정의로부터 두 가지 중요한 사실이 따라 나옵니다.

- 생성자 `.succ`은 _단사_(또는 _일대일_)입니다. 즉 `n + 1 = m + 1`이면 `n = m`이어야 합니다.
- 생성자 `0`과 `.succ`은 _서로 구별됩니다_(disjoint). 즉 어떤 `n`에 대해서도 `0`은 `n + 1`과 같지 않습니다.

귀납적으로 정의된 모든 타입에 비슷한 원리가 적용됩니다. 모든 생성자는 단사이고, 서로 다른 생성자로 만든 값은 결코 같지 않습니다. 리스트의 경우 `List.cons` 생성자는 단사이고 빈 리스트 `List.nil`은 비어 있지 않은 모든 리스트와 다릅니다. 불리언의 경우 `true`와 `false`는 다릅니다. (`true`와 `false`는 인자를 받지 않으므로 이들의 단사성은 이렇다 할 의미가 없습니다.) 다른 타입도 마찬가지입니다.

=== 단사성 <lf-Tactics--1-1>

`Nat.pred` 함수를 사용하면 `Nat.succ`의 단사성을 _증명_할 수 있습니다.

```lean
example (n m : Nat)
    (h : n + 1 = m + 1) :
    n = m := by
  have : n = Nat.pred (n + 1) := by rfl
  /- 가설 이름을 지정하지 않으면 기본적으로 `this`가 됩니다. -/
  rewrite [this, h]
  rw [Nat.pred_succ]
```

단사성을 증명하는 이 기법은 `Nat.pred`에 해당하는 함수, 즉 생성자 적용 한 번을 "되돌리는" 함수를 작성함으로써 어떤 생성자에든 일반화할 수 있습니다.

더 편리한 대안으로, Lean은 임의의 생성자의 단사성을 직접 활용할 수 있게 해 주는 `injection`이라는 택틱을 제공합니다. 다음은 `injection`을 사용해 위의 정리를 다르게 증명한 것입니다.

```lean
example (n m : Nat)
    (h : n + 1 = m + 1) :
    n = m := by
  injection h
```

`injection h`라고 쓰면, 생성자의 단사성을 이용해 `h`에서 따라 나오는 모든 등식을 만들어 문맥에 추가하라고 Lean에게 지시하는 것입니다. 지금 예에서 Lean은 `n + 1 = m + 1`로부터 `n = m`을 추론할 수 있습니다.

여기서처럼 만들어진 등식이 목표와 일치하면 `injection`은 그 목표를 자동으로 닫습니다.

만들어진 등식이 목표를 바로 닫지 _못할_ 때는 대신 그 등식들이 문맥에 추가됩니다. 이때 `with`를 덧붙이면 그 등식들에 이름을 명시적으로 붙일 수 있습니다(그러지 않으면 Lean이 이름을 대신 지어 줍니다).

```lean
example (n m o : Nat)
    (h : [n, m] = [o, o]) :
    n = m := by
  injection h with h₁ h₂
  injection h₂ with h₃
  rw [h₁, h₃]
```

관련된 택틱으로 `injections`도 있습니다. 이 택틱은 모든 가설에 `injection` 택틱을 반복해서 적용합니다. 이 택틱을 사용하면 위 예제의 증명이 더 간단해집니다.

```lean
example (n m o : Nat)
    (h : [n, m] = [o, o]) :
    n = m := by
  injections h₁ _ h₃
  rw [h₁, h₃]
```

`injection`과 `injections`는 모두 단사성을 적용하기 전에 가설을 단순화한다는 점에 유의하세요. 따라서 `++` 식과 `List.reverse` 식을 단순화해야 하는 다음 예제도 이 택틱들로 풀 수 있습니다.

```lean
example (n m o : Nat)
    (h : [n] ++ [m] = List.reverse ([o] ++ [o])) :
    n = m := by
  injections h₁ _ h₃
  rw [h₁, h₃]
```

#exercise(stars: 3, name: "injection_ex3")[
```lean
theorem injection_ex3 {α : Type} (x y z : α) (l j : List α)
    (h₁ : x :: y :: l = z :: j)
    (h₂ : j = z :: l) :
    x = y := by
  sorry
```
]

=== 서로 구별됨 <lf-Tactics--1-2>

생성자의 단사성에 대해서는 이 정도로 해 둡시다. 생성자가 서로 구별된다는 성질은 어떨까요?

서로 구별됨의 원리는 서로 다른 생성자로 시작하는 두 항(`0`과 `Nat.succ`, 또는 `true`와 `false` 등)은 결코 같을 수 없다는 것입니다. 따라서 그런 두 항이 같다고 _가정_한 문맥에 놓이게 되면 언제든 원하는 어떤 결론이든 내릴 수 있습니다. 그 가정 자체가 말이 안 되기 때문입니다.

`contradiction` 택틱은 이 원리를 구현한 것입니다. 문맥에 `false = true` 같은 모순된 가설이 있으면 `contradiction`은 현재 목표를 즉시 해결합니다. 몇 가지 예를 보겠습니다.

```lean
example (n m : Nat)
    (h : false = true) :
    n = m := by
  contradiction

example (n : Nat)
    (h : n + 1 = 0) :
    2 + 2 = 5 := by
  contradiction
```

이 예들은 _폭발 원리_라고 알려진 논리 원리의 사례입니다. 폭발 원리는 모순된 가설에서는 무엇이든(심지어 명백히 거짓인 것까지도!) 따라 나온다고 말합니다.

위 예에서 `n + 1`은 생성자 적용 `Nat.succ n`을 줄여 쓴 것이므로 contradiction을 바로 적용할 수 있습니다.

생성자가 관련된 모순된 가설을 드러내려면 약간의 작업이 필요할 때도 있습니다.

예를 들어 `Nat.add`는 두 번째 인자에 대해 재귀한다는 것을 떠올려 봅시다. 그래서 `1 + n = 0`에서 바로 모순을 이끌어 낼 수는 없습니다.

#code-role("error")[```lean
example (n : Nat)
    (h : 1 + n = 0) :
    2 + 2 = 5 := by
  contradiction -- `1 + n`이 `n.succ`으로 축약되지 않기 때문에 동작하지 않습니다.
```]

이를 해결하려면 `Nat.one_add`로 재작성해 가설을 `1 + n = 0`에서 `n.succ = 0`으로 바꿉니다. 그러면 Lean은 이것이 불가능하다는 것을 바로 알아챕니다.

```lean
example (n : Nat)
    (h : 1 + n = 0) :
    2 + 2 = 5 := by
  rw [Nat.one_add] at h
  contradiction
```

폭발 원리가 헷갈린다면, 이 증명들이 단순히 진술의 결론이 성립한다는 것을 보이는 것이 _아니라는_ 점을 기억하세요. 오히려 이 증명들은 전제가 묘사하는 말도 안 되는 상황이 _만약_ 어떻게든 성립한다면 _그때는_ 말도 안 되는 결론도 성립한다는 것을 보여 줍니다(모든 진술이 참인, 일관되지 않은 세계에 살고 있는 셈이 될 테니까요).

폭발 원리는 #link(<lf-Logic>)[다음 장]에서 더 자세히 살펴보겠습니다.

#exercise(stars: 1, name: "disjoint_ex3")[
```lean
theorem disjoint_ex3 {α : Type} (x y z : α) (l : List α)
    (h : x :: y :: l = []) :
    x = z := by
  sorry
```
]

=== 퀴즈 <lf-Tactics--1-3>

앞에서 정의한 `RGB` 타입과 `Color` 타입을 떠올려 봅시다.

#code-role("recall")[```lean
inductive RGB : Type where
  | red
  | green
  | blue
```]

#code-role("recall")[```lean
inductive Color : Type where
  | black
  | white
  | primary (p: RGB)
```]

#quiz[
Lean의 증명 상태가 다음과 같다고 합시다.

#display(```
x : RGB
y : RGB
h : .primary x = .primary y
------------------------------
⊢ y = x
```)

여기서 `injection h with hxy` 택틱을 적용하면 어떻게 될까요?

(1) "No goals."(남은 목표 없음)

(2) 택틱이 실패함

(3) Lean이 가설 `hxy : x = y`를 추가하고, 목표는 `y = x` 그대로 남음

(4) 위의 어느 것도 아님

#solution[
(3)

#code-role("unsaved")[```lean
example (x y : RGB)
    (h : Color.primary x = Color.primary y) :
    y = x := by
  injection h with hxy
  symm
  assumption
```]
]
]

#quiz[
Lean의 증명 상태가 다음과 같다고 합시다.

#display(```
x : Bool
y : Bool
h : !x = !y
--------------
⊢ y = x
```)

여기서 `injection h with hxy` 택틱을 적용하면 어떻게 될까요?

(A) "No more goals."(더 이상 남은 목표 없음)

(B) 택틱이 실패함

(C) 가설 `h`가 `hxy : x = y`로 바뀜

(D) 위의 어느 것도 아님

#solution[
#code-role("error")[```lean
example (x y : Bool) (h : !x = !y) : y = x := by
  injection h with hxy
```]

#output(severity: "error", ```
Tactic `injection` failed: equality of constructor applications expected

x y : Bool
h : (!decide (x = !y)) = true
⊢ y = x
```)
]
]

#quiz[
이번에는 Lean의 증명 상태가 다음과 같다고 합시다.

#display(```
x : Nat
y : Nat
h : x + 1 = y + 1
-------------------
⊢ y = x
```)

여기서 `injection h with hxy` 택틱을 적용하면 어떻게 될까요?

(A) "No more goals."(더 이상 남은 목표 없음)

(B) 택틱이 실패함

(C) 가설 `h`가 `hxy : x = y`로 바뀜

(D) 위의 어느 것도 아님

#solution[
#code-role("unsaved")[```lean
example (x y : Nat) (h : x + 1 = y + 1) : y = x := by
  injection h with hxy
  symm
  assumption
```]
]
]

#quiz[
마지막으로 Lean의 증명 상태가 다음과 같다고 합시다.

#display(```
x : Nat
y : Nat
h : 1 + x = 1 + y
-------------------
⊢ y = x
```)

여기서 `injection h with hxy` 택틱을 적용하면 어떻게 될까요?

(A) "No more goals."(더 이상 남은 목표 없음)

(B) 택틱이 실패함

(C) 가설 `h`가 `hxy : x = y`로 바뀜

(D) 위의 어느 것도 아님

#solution[
#code-role("error")[```lean
example (x y : Nat) (h : 1 + x = 1 + y) : y = x := by
  injection h with hxy
```]

#output(severity: "error", ```
Tactic `injection` failed: equality of constructor applications expected

x y : Nat
h : 1 + x = 1 + y
⊢ y = x
```)

`1 + x`(그리고 `1 + y`)의 덧셈은 두 번째 인자 자리에 있는 변수 때문에 계산이 막힙니다. 그래서 `x.succ`으로 축약되지 않으므로, 생성자의 단사성을 바로 사용할 수 없습니다.
]
]

=== `congr` 택틱 <lf-Tactics--1-4>

생성자의 단사성 덕분에 `∀ (n m : Nat), n + 1 = m + 1 → n = m`이라고 추론할 수 있습니다. 이 함의의 역도 성립합니다.

```lean
example (n m : Nat) (h : n = m) :
    n + 1 = m + 1 := by
  rw [h]
```

이는 생성자와 함수 모두에 관한 더 일반적인 사실의 한 사례입니다.

```lean
example {α β : Type} (f : α → β) (x y : α)
    (h : x = y) : f x = f y := by
  rw [h]
```

이런 목표를 바로 증명할 수 있는 `congr`라는 택틱이 있습니다. `f a₁ ... aₙ = g b₁ ... bₙ` 꼴의 목표가 주어졌을 때 `congr`라고 쓰면 `f = g`, `a₁ = b₁`, \..., `aₙ = bₙ` 꼴의 하위 목표가 만들어집니다. 이 하위 목표 가운데 자동으로 해결될 만큼 간단한 것(예를 들어 `rfl`로 바로 증명할 수 있는 것)은 사라집니다.

```lean
example (n m : Nat) (h : n = m) :
    n + 1 = m + 1 := by
  congr
```

`congr` 택틱은 목표를 얼마나 깊이 분해할지 Lean에게 알려 주는 수 인자를 선택적으로 받습니다. 그래서 `((a, b), (c, d)) = ((e, f), (g, h))` 같은 목표가 주어지면, `congr 1`은 목표에 `congr`를 딱 한 번만 적용해 `(a, b) = (e, f)`와 `(c, d) = (g, h)`라는 두 하위 목표를 만들고, `congr 2`는 이 두 하위 목표에 `congr`를 다시 적용해 `a = e`, `b = f`, `c = g`, `d = h`라는 네 하위 목표를 만듭니다. 인자 없이 `congr`를 사용하면 목표를 가능한 한 깊이 분해합니다.

왜 이런 수준의 제어가 필요할까요? 증명하려는 것에 따라서는 `congr`를 더 깊이 적용하면 목표를 증명할 수 없게 되는 경우가 있기 때문입니다. 다음을 봅시다.

#code-role("error")[```lean
example (a b c d : Nat) (h1 : a = b + 1) (h2 : d = c + 1) :
    (a + c, true) = (b + d, true) := by
  congr
```]

이제 `a = b`와 `c = d`라는 두 목표가 생겼지만, 이 목표들은 가설로부터 증명할 수 없습니다! `congr`가 너무 깊이 들어간 것입니다.

#output(severity: "error", ```
unsolved goals
case e_fst.e_a
a b c d : Nat
h1 : a = b + 1
h2 : d = c + 1
⊢ a = b

case e_fst.e_a
a b c d : Nat
h1 : a = b + 1
h2 : d = c + 1
⊢ c = d
```)

```lean
example (a b c d : Nat) (h1 : a = b + 1) (h2 : d = c + 1) :
    (a + c, true) = (b + d, true) := by
  /- `congr`를 얕게 사용하면 증명을 마칠 수 있습니다 -/
  congr 1
  rw [h1, h2, Nat.add_assoc, Nat.add_comm 1 c]
```

== 식에 `cases` 사용하기 <lf-Tactics--2>

지금까지 `cases` 택틱으로 어떤 _변수_(예를 들어 `Bool` 타입이나 `Nat` 타입의 변수)의 값에 대해 경우 분석을 하는 예를 많이 보았습니다. 때로는 어떤 _식_의 결과에 대해 경우를 나누어 추론해야 할 때가 있습니다. 이것도 `cases`로 바로 할 수 있습니다. 예를 보겠습니다.

```lean
def chooseIf {α : Type} (test : α → Bool) (x y : α) : α :=
  bif test x then x else y

theorem chooseIf_self {α : Type} (test : α → Bool) (x : α) :
    chooseIf test x x = x := by
  rw [chooseIf]
  cases test x <;> rfl
```

위 증명에서 `chooseIf`를 펼치고 나면 `(bif test x then x else x) = x`에서 막혀 있음을 알게 됩니다. 하지만 `test x`는 `true`이거나 그렇지 않거나 둘 중 하나이므로, `cases (test x)`를 사용해 두 경우에 대해 추론할 수 있습니다.

일반적으로 `cases` 택틱은 임의의 계산 결과에 대해 경우 분석을 할 수 있습니다. `e`의 타입이 귀납적으로 정의된 타입 `T`라면, `cases e`는 `T`의 생성자마다 하위 목표를 하나씩 만들어 내며, 각 하위 목표에서는 목표가 해당 생성자에 맞게 특수화됩니다. 이때 가설 안에 있는 `e`의 출현까지 반드시 재작성되는 것은 아닙니다. 그 정보가 필요할 때는 아래에서 설명하는 대로 등식을 저장해 둘 수 있습니다.

=== 튜플 분해하기 <lf-Tactics--2-1>

`cases` 택틱은 여러 가지 중 하나일 수 있는 값을 다룰 때 유용합니다(`Bool`은 `false`이거나 `true`이고, `Nat`은 `0`이거나 `succ n`인 식입니다). 반면 _여러_ 가지를 묶은 튜플인 값에 대해 더 많은 정보를 얻고 싶을 때는 그 값의 조각들을 꺼내는 방법이 필요합니다.

문맥에 값 `v : α × β`가 있으면, 다음 택틱을 사용해 `v`의 첫 번째 성분과 두 번째 성분을 꺼내고 이름을 붙일 수 있습니다.

#display(```
let ⟨a, b⟩ := v
```)

#exercise(stars: 3, name: "zip_unzip'")[
#link(<lf-Poly>)[Poly] 장의 `unzip` 함수를 떠올려 봅시다. 그 장에서 작성한 구현을 복사해 아래에 붙여 넣으세요.

```lean
def unzip' {α β : Type} (l : List (α × β)) : List α × List β := sorry
```

`unzip'` 함수와 `zip` 함수가 다음과 같은 의미에서 서로 역함수임을 증명하세요. 쌍과 `fst`, `snd`가 들어 있는 식을 단순화할 때 `dsimp only`를 쓸 수 있다는 것을 기억하세요.

```lean
theorem zip_unzip' {α β : Type} (l : List (α × β))
    (l₁ : List α) (l₂ : List β)
    (h : unzip' l = (l₁, l₂)) :
    zip l₁ l₂ = l := by
  sorry
```
]

=== 등식을 남기며 경우 나누기 <lf-Tactics--2-2>

`cases`를 사용할 때 `cases h : ...` 구문을 쓰면, 복합 식과 그 식을 분해해서 얻은 것 사이의 등식을 기억해 두라고 Lean에게 지시할 수 있습니다. 이 단계가 결정적일 때도 있습니다. 이를 빼 버리면 증명을 완성하는 데 필요한 정보가 부족해질 수 있기 때문입니다.

예를 들어 함수 `keepIf`를 다음과 같이 정의했다고 합시다.

```lean
def keepIf {α : Type} (test : α → Bool) (x : α) : Option α :=
  bif test x then some x else none
```

이제 `keepIf`가 `some y` 꼴의 결과를 내놓으면 `x = y`라는 것을 증명하고 싶다고 합시다. 다음과 같이 (`cases`에 `h : ⋯` 없이) 증명을 시작하면\...

#code-role("error")[```lean
theorem keepIf_some {α : Type} (test : α → Bool) (x y : α)
    (h : keepIf test x = some y) :
    x = y := by
  rw [keepIf] at h
  cases (test x)
```]

#output(severity: "error", ```
unsolved goals
case false
α : Type
test : α → Bool
x y : α
h : (bif test x then some x else none) = some y
⊢ x = y

case true
α : Type
test : α → Bool
x y : α
h : (bif test x then some x else none) = some y
⊢ x = y
```)

\... 이 시점에서 막히게 됩니다. 문맥에 목표를 증명하기에 충분한 정보가 없기 때문입니다. `test x`가 목표가 아니라 가설에 나타나므로, `cases (test x)`는 `chooseIf`를 증명할 때처럼 그 식을 `false`나 `true`로 자동으로 바꿔 주지 않습니다. 여기서 원하는 것은 지금 어떤 경우에 있는지를 기록하는 등식을 문맥에 추가하는 것입니다. `h : ⋯` 한정자가 바로 이 일을 합니다.

```lean
theorem keepIf_some {α : Type} (test : α → Bool) (x y : α)
    (h : keepIf test x = some y) :
    x = y := by
  rw [keepIf] at h
  -- 이제 위에서 막혔던 시점과 같은 상태가 되었지만, 문맥에
  -- 등식 가정이 하나 더 들어 있다는 점이 다릅니다. 이 가정이
  -- 바로 진행하는 데 필요한 것입니다.
  cases hTest : test x with
  | false =>
    rw [hTest] at h
    contradiction
  | true =>
    rw [hTest] at h
    injections
```

#exercise(stars: 2, name: "bool_fn_iterate_three_eq_one")[
```lean
theorem bool_fn_iterate_three_eq_one (f : Bool → Bool) (b : Bool) :
    f (f (f b)) = f b := by
  sorry
```
]

== `apply` 택틱 <lf-Tactics--3>

증명해야 할 목표가 문맥 안의 어떤 가설이나 앞에서 증명한 어떤 보조정리와 _정확히_ 같은 상황을 자주 만나게 됩니다.

`apply` 택틱은 목표가 그런 사실 그 자체가 아니라 어떤 함의의 결론일 때 쓸모가 있습니다. 함의의 결론이 현재 목표와 맞아떨어지면 그 함의의 전제들이 증명해야 할 새 하위 목표가 됩니다.

예를 들어 가설 `h : p → q`가 있고 목표가 `q`라고 합시다. `apply h`를 사용하면 다음과 같이 목표 `q`를 전제 `p`로 바꿀 수 있습니다.

```lean
example (p q : Prop) (h : p → q) (hp : p) : q := by
  apply h
  exact hp
```

다른 예를 하나 더 보겠습니다.

```lean
example (n m o p : Nat) (hnm : n = m) (h : n = m → [n, o] = [m, p]) :
    [n, o] = [m, p] := by
  apply h
  exact hnm
```

이런 과정을 _역방향 추론_(backward reasoning)이라고 합니다. 어떤 목표 `⊢ b`를 증명하려는데 어떤 사실 `h : a → b`를 알고 있다고 합시다. 그래서 그 사실을 적용해 거꾸로 거슬러 올라가는데, 그러면 목표가 `⊢ a`로 바뀝니다.

`apply h`를 사용하면 Lean은 `h`의 타입에서 결론 부분을 현재 목표와 맞춰 보려고 합니다. 여기서 `h : n = m → [n, o] = [m, p]`의 결론은 `[n, o] = [m, p]`이고, 이는 현재 목표와 일치합니다. 그래서 Lean은 목표를 전제 `n = m`으로 바꿉니다. 그런 다음 `exact hnm`으로 목표를 해결합니다.

더 일반적으로는, `apply`에 사용하는 정리나 가설의 타입에 전칭 양화된 변수와 전제가 함께 들어 있을 수도 있습니다. Lean은 그 결론을 현재 목표와 맞춰 보면서 양화된 변수에 알맞은 값을 정하려고 합니다.

```lean
example (n m : Nat) (h₁ : (n, n) = (m, m))
    (h₂ : ∀ (q r : Nat), (q, q) = (r, r) → [q] = [r]) :
    [n] = [m] := by
  apply h₂
  exact h₁
```

#exercise(stars: 2, name: "apply_exercise", optional: true)[
다음 증명을 `apply`만 사용해 완성하세요.

```lean
theorem apply_exercise (m : Nat)
    (h₁ : ∀ (n : Nat), n.even = true → (n + 1).even = false)
    (h₂ : ∀ (n : Nat), n.even = false → n.odd = true)
    (hEven : m.even = true) :
    (m + 1).odd = true := by
  sorry
```
]

`apply`를 사용하려면 적용하는 사실의 결론이 목표와 일치해야 합니다. 예를 들어 등식의 왼쪽과 오른쪽이 뒤바뀌어 있으면 `apply`는 동작하지 않습니다.

```lean
example (n m : Nat) (h : n = 0 → n = m) (hn : n = 0) : m = n := by
  /- 여기서는 `apply`를 바로 사용할 수 없지만...
    ...목표에 있는 등식의 왼쪽과 오른쪽을 맞바꾸는 `symm` 택틱은
    사용할 수 있습니다. -/
  symm
  apply h
  exact hn
```

#exercise(stars: 2, name: "apply_exercise1")[
`apply` 택틱은 문맥 안의 가설뿐 아니라 앞에서 정의한 정리에도 사용할 수 있습니다. 이 연습문제에서는 #link(<lf-Poly>)[Poly] 장에서 앞서 정의한 `rev`에 관한 정리를 (비교적 짧은) 해답의 일부로 사용하세요. `induction`은 필요하지 않습니다.

```lean
theorem rev_exercise1 {α : Type} (l l' : List α) (h : l = l'.rev) :
    l' = l.rev := by
  sorry
```
]

#exercise(stars: 1, name: "apply_rewrite", optional: true, manual: true)[
`apply` 택틱과 `rw` 택틱의 차이를 간단히 설명하세요. 두 택틱을 모두 유용하게 적용할 수 있는 상황은 어떤 것입니까?
]

=== `apply`에 인자 제공하기 <lf-Tactics--3-1>

다음의 단순한 예는 재작성을 연달아 두 번 사용해 `[u, v]`에서 `[y, z]`에 이릅니다.

```lean
example (u v w x y z : Nat)
    (h₁ : [u, v] = [w, x])
    (h₂ : [w, x] = [y, z]) :
    [u, v] = [y, z] := by
  rw [h₁, h₂]
```

이것은 흔히 나오는 패턴이므로, 동등성이 _추이적_이라는 사실을 한 번에 확실히 기록해 두는 보조정리로 뽑아 두면 좋을 것입니다.

```lean
theorem trans_eq {α : Type} (a b c : α) :
    a = b → b = c → a = c := by
  intro h₁ h₂
  rw [h₁, h₂]
```

Lean은 바로 이 정리를 `Eq.trans`라는 이름으로 이미 제공합니다.

```lean
#check Eq.trans
```

#output(severity: "information", ```
Eq.trans.{u} {α : Sort u} {a b c : α} (h₁ : a = b) (h₂ : b = c) : a = c
```)

Lean이 제공하는 버전에서는 인자 `a`, `b`, `c`가 암묵적이라는 점에 주목하세요.

보통은 등식 가설과 목표로부터 이 인자들을 추론할 수 있기 때문입니다.

이제 우리가 만든 `trans_eq`를 사용해 위의 예를 증명해 봅시다.

그냥 `apply trans_eq`라고 쓰면 Lean은 목표로부터 일부 인자를 추론할 수 있지만, 중간 리스트나 보조정리의 전제에 필요한 가설까지는 추론하지 못합니다.

#code-role("error")[```lean
example (u v w x y z : Nat)
    (h₁ : [u, v] = [w, x])
    (h₂ : [w, x] = [y, z]) :
    [u, v] = [y, z] := by
  apply trans_eq
```]

`apply`를 실행한 뒤의 증명 상태는 다음과 같습니다.

#output(severity: "error", ```
unsolved goals
case a
u v w x y z : Nat
h₁ : [u, v] = [w, x]
h₂ : [w, x] = [y, z]
⊢ [u, v] = ?b

case a
u v w x y z : Nat
h₁ : [u, v] = [w, x]
h₂ : [w, x] = [y, z]
⊢ ?b = [y, z]

case b
u v w x y z : Nat
h₁ : [u, v] = [w, x]
h₂ : [w, x] = [y, z]
⊢ List Nat
```)

목표가 세 개라는 점에 주목하세요.

1. `[u, v] = ?b`
2. `?b = [y, z]`
3. `List Nat`

`trans_eq`가 인자를 다섯 개 받는다는 것을 떠올려 봅시다. Lean은 목표로부터 양 끝점 `a`와 `c`, 즉 `[u, v]`와 `[y, z]`를 추론할 수 있습니다. 하지만 중간 항 `b`는 여전히 알아내야 합니다.

우리가 증명하려는 것은 `[u, v] = [y, z]`입니다. 추이성에 따르면 어떤 중간 리스트 `?b`에 대해 `[u, v] = ?b`와 `?b = [y, z]`를 증명하면 충분합니다. 여기서 `?b`는 _메타변수_(metavariable), 즉 Lean이 아직 정하지 못한 값을 대신하는 자리표시자입니다. 가설 `h₂`를 주기 전까지 Lean은 이 중간 리스트가 `[w, x]`여야 한다는 것을 알지 못합니다.

증명을 진행하는 한 가지 방법은 인자와 가설을 명시적으로 넣어 주는 것입니다.

```lean
example (u v w x y z : Nat)
    (h₁ : [u, v] = [w, x])
    (h₂ : [w, x] = [y, z]) :
    [u, v] = [y, z] := by
  apply trans_eq [u, v] [w, x] [y, z] h₁ h₂
```

여기서는 `b` 자리에 `[w, x]`를, 전제 자리에 `h₁`과 `h₂`를 넣기 전에 `trans_eq`의 인자 `a`와 `c`를 먼저 지정해야 했습니다. 하지만 방금 말했듯이 Lean은 이 인자들을 추론할 수 있으므로, 우리가 직접 적어 주는 것은 다소 중복되는 (그리고 장황한) 일입니다.

다행히 Lean에서는 추론할 수 있는 위치 인자 자리에 `_`를 쓸 수 있습니다.

```lean
example (u v w x y z : Nat)
    (h₁ : [u, v] = [w, x])
    (h₂ : [w, x] = [y, z]) :
    [u, v] = [y, z] := by
  apply trans_eq _ _ _ h₁ h₂
```

또는 넣어 줄 인자의 이름(이 경우 `b`)을 안다면 그 이름을 직접 지정해서 `_`를 하나도 쓰지 않을 수도 있습니다. 이런 _이름 붙은 인자_(named argument)는 `apply`에서뿐 아니라 함수 적용 전반에서 쓸 수 있습니다.

```lean
example (u v w x y z : Nat)
    (h₁ : [u, v] = [w, x])
    (h₂ : [w, x] = [y, z]) :
    [u, v] = [y, z] := by
  apply trans_eq (b := [w, x])
  apply h₁
  apply h₂
```

다른 정리나 가설을 완전히 적용해 증명을 끝낼 때는 `apply` 대신 `exact` 택틱을 쓰는 것이 좋은 습관입니다. 그렇게 하면 증명이 _정확히_ 이 사실 하나로 해결되며 그 밖의 것은 필요 없다는 것을 읽는 사람에게 알려 줄 수 있습니다.

```lean
example (u v w x y z : Nat)
    (h₁ : [u, v] = [w, x])
    (h₂ : [w, x] = [y, z]) :
    [u, v] = [y, z] := by
  exact trans_eq _ _ _ h₁ h₂
```

이런 상황에서 쓸 수 있는 마지막 대안은 #link(<lf-UsingLean>)[UsingLean] 장에서 본 `calc` 택틱입니다. 이 택틱은 추이성을 이용해 등식들을 사슬처럼 이어 나가는 방식으로 동작하므로, 여기서는 `trans_eq`를 적용하는 것과 같은 역할을 합니다.

```lean
example (u v w x y z : Nat)
    (h₁ : [u, v] = [w, x])
    (h₂ : [w, x] = [y, z]) :
    [u, v] = [y, z] := by
  calc
  [u, v] = [w, x] := by rw [h₁]
  _ = [y, z] := by rw [h₂]
```

#exercise(stars: 3, name: "trans_eq_exercise", optional: true)[
```lean
theorem trans_eq_exercise (n m o p : Nat)
    (h₁ : m = o.minusTwo)
    (h₂ : (n + p) = m) :
    (n + p) = o.minusTwo := by
  sorry
```
]

=== `apply`를 이용한 순방향 추론 <lf-Tactics--3-2>

`apply` 택틱은 _가설_을 재작성하는 데에도 사용할 수 있습니다.

`apply t at h` 택틱은 (이를테면 `a → b` 꼴의) 함의 `t`를 지역 문맥 안의 가설 `h`와 맞춰 봅니다. 목표를 `b`와 맞춰 보고 하위 목표 `a`로 바꾸는 보통의 `apply`와 달리, `apply t at h`는 `h`의 타입을 `a`와 맞춰 보고, 맞으면 `h`를 타입이 `b`인 가설로 바꿉니다. 다시 말해 `apply t at h`는 가설에서 목표 쪽으로 나아가는 _순방향 추론_(forward reasoning)의 한 형태입니다.

반면 보통의 `apply t`는 _역방향 추론_입니다. `t : a → b`와 목표 `⊢ b`가 주어지면 목표를 `⊢ a`로 바꿉니다.

다음은 역방향 추론 대신 순방향 추론을 사용하는 증명입니다.

```lean
example (n m p q : Nat)
    (h : n = m → p = q)
    (hnm : n = m) :
    p = q := by
  apply h at hnm
  exact hnm
```

순방향 추론은 이미 알고 있는 것, 즉 전제와 앞에서 증명한 정리에서 출발해 목표에 이를 때까지 그로부터 새로운 사실을 이끌어 냅니다. 역방향 추론은 목표에서 출발해, 남은 목표가 이미 알고 있거나 가정한 사실이 될 때까지 그 목표를 증명해 줄 함의를 따라 거꾸로 거슬러 올라갑니다.

수학과 전산학의 비형식적 증명에서는 순방향 추론을 자주 씁니다. Lean에서는 대체로 역방향 추론이 더 관용적이지만, 증명에 따라서는 순방향 추론이 더 따라가기 쉽거나 더 자연스러울 때도 있습니다.

알아 두면 흥미로울 만한 사실로, `apply ... at ...` 택틱은 Lean의 핵심 택틱 모음에 들어 있지 않습니다. Lean에서는 사용자가 자기 증명 스타일에 맞는 새 택틱을 아주 쉽게 정의할 수 있어서, #link("https://github.com/leanprover-community/mathlib4")[Mathlib] 라이브러리 개발자들이 순방향 추론을 더 잘 지원하려고 `apply ... at ...` 택틱을 정의했습니다. Mathlib은 규모가 매우 커서 이 책에서 전부를 가져오지는 않지만, `apply ... at ...`는 특히 쓸모가 있어서 가져와 씁니다.

== 가설 특수화하기 <lf-Tactics--4>

`have`를 사용해 순방향 추론을 하는 방법은 앞에서 이미 보았습니다. 이 택틱을 쓰면 증명하려는 주된 목표에 더 가까이 다가가게 해 주는 유용한 사실을 진술하고 증명할 수 있습니다. 하지만 이런 사실은 이미 가지고 있는 더 일반적인 가설의 특수한 경우에 지나지 않을 때가 많습니다.

`h`가 현재 문맥 안의 양화된 가설, 즉 `h : ∀ (x : α), P x`라면 `have`를 사용해 `x`에 값을 넣어 줌으로써 `h`의 특수한 경우를 얻을 수 있습니다.

다시 말해 `have h := h e`는 `x`를 `e`로 인스턴스화한 새 `h`를 도입합니다.

예를 들면 다음과 같습니다.

```lean
example (m : Nat) (h : ∀ n, m * n = 0) : m = 0 := by
  have h := h 1
  rw [Nat.mul_one] at h
  exact h
```

여기서 눈여겨볼 점은 원래의 `h`가 새 `h`에 가려지기는 해도 여전히 문맥에 남아 있다는 것입니다.

이전 가설을 남겨 둘 필요가 없다면 대신 `replace` 택틱을 사용할 수 있습니다.

이 택틱은 `have`처럼 동작하지만, 가능하면 그 뒤에 이전 가설을 없애 준다는 점이 다릅니다.

```lean
example (m : Nat) (h : ∀ n, m * n = 0) : m = 0 := by
  replace h := h 1
  rw [Nat.mul_one] at h
  exact h
```

이런 식으로 가설을 특수화하는 일은 꽤 흔해서 Lean은 이를 위한 `specialize` 택틱을 따로 제공합니다. 예를 들어 `specialize h 1`은 `replace h := h 1`을 더 간결하게 쓰는 방법입니다.

```lean
example (m : Nat) (h : ∀ n, m * n = 0) : m = 0 := by
  specialize h 1
  rw [Nat.mul_one] at h
  exact h
```

#exercise(stars: 3, name: "nth?_always_none")[
위의 예들을 본보기로 삼아 `have`, `replace`, `specialize` 중 하나를 사용해 다음 보조정리를 증명하세요. `induction`은 사용하지 마세요.

```lean
theorem nth?_always_none {l : List α} (h : ∀ i, nth? l i = none) :
    l = [] := by
  sorry
```
]

`have`나 `replace` 같은 택틱은 당장의 증명 문맥에 있는 것뿐 아니라 이미 증명한 보조정리와 정리에도 사용할 수 있습니다. `apply`를 쓰기 전에 이런 택틱을 사용하면 `apply`가 어디에 작용할지를 조절하는 방법이 하나 더 생깁니다.

```lean
example (u v w x y z : Nat)
    (h₁ : [u, v] = [w, x])
    (h₂ : [w, x] = [y, z]) :
    [u, v] = [y, z] := by
  have h := trans_eq (b := [w, x])
  apply h
  /- 이 택틱은 목표가 문맥 어딘가에 있으면 그 목표를 해결합니다.
     이 경우에는 `exact h₁`이라고 써도 됩니다 ... -/
  assumption
  /- .. 그리고 여기서는 `exact h₂`라고 써도 됩니다 -/
  assumption
```

== 귀납 가설 일반화하기 <lf-Tactics--5>

#link(<lf-Induction>)[Induction] 장에서 본, 자연수를 두 배로 만드는 이 함수를 떠올려 봅시다.

#code-role("recall")[```lean
def Nat.double (n : Nat) : Nat :=
  match n with
  | 0 => 0
  | n' + 1 => double n' + 2
```]

때로는 `induction`이 주는 귀납 가설이 너무 특수해서 쓸모가 없을 때가 있습니다. 정리에 있는 다른 변수가 귀납법을 진행하는 동안 고정되어 있는데 귀납 단계에서는 그 변수를 다른 값으로 써야 할 때 이런 일이 생길 수 있습니다.

예를 들어 `Nat.double`이 단사라는 것, 즉 서로 다른 인자를 서로 다른 결과로 보낸다는 것을 보이고 싶다고 합시다.

#code-role("experiment")[```lean
theorem double_injective (n m : Nat) (h : n.double = m.double) : n = m := sorry
```]

이 증명은 시작하는 방식이 조금 까다롭습니다. 다음과 같이 시작하면\...

#code-role("error")[```lean
theorem double_injective (n m : Nat) (h : n.double = m.double) : n = m := by
  induction n with
  | zero =>
    cases m with
    | zero => rfl
    | succ m' =>
      rw [Nat.double_zero, Nat.double_succ] at h
      contradiction
  | succ n' ih =>
    cases m with
    | zero =>
      rw [Nat.double_zero, Nat.double_succ] at h
      contradiction
    | succ m' =>
      congr
```]

#output(severity: "error", ```
unsolved goals
case succ.succ.e_a
n' m' : Nat
ih : n'.double = (m' + 1).double → n' = m' + 1
h : (n' + 1).double = (m' + 1).double
⊢ n' = m'
```)

\...막히고 맙니다. `m`은 `induction` 택틱을 적용할 때 이미 문맥에 있었기 때문에 귀납법 전체에 걸쳐 고정되어 버립니다. 후자(successor) 경우에서 귀납 가설 `ih`는 `m`의 현재 값으로 특수화되어 있습니다. 경우를 나눈 뒤에는 그 값이 `m' + 1`이므로 귀납 가설은 다음과 같은 꼴이 됩니다.

#display(```
ih : n'.double = (m' + 1).double → n' = m' + 1
```)

`Nat.double`의 정의를 이용하면 `h`로부터 다음을 얻을 수 있고,

#code-role("display")[```lean
n'.double = m'.double
```]

목표를 증명하려면 여기에 `m'`에 대한 귀납 가설을 적용하고 싶습니다. 하지만 `ih`는 `m' + 1`로 특수화되어 있어서, 다음을 요구하고

#code-role("display")[```lean
n'.double = (m' + 1).double
```]

그로부터 내릴 수 있는 결론은 다음과 같은데,

#code-role("display")[```lean
n' = m' + 1
```]

이것은 우리에게 필요한 것이 아닙니다.

무엇이 잘못되었을까요?

문제는 `induction n`을 호출할 때 `m`이 이미 문맥에 들어 있다는 것입니다. `m`은 정리의 평범한 인자이므로 보통은 이것이 바로 우리가 원하는 바입니다. 어떤 특정한 `n`과 `m`을 가설 `n.double = m.double`과 함께 놓고 `n = m`을 증명하려는 것이니까요.

주장 자체는 완벽하게 말이 되지만, 귀납법을 진행하는 동안 `m`을 고정해 두면 문제가 생깁니다. 우리는 _모든_ `n`에 대해 다음 명제

- `P n` = "`n.double = m.double`이면 `n = m`이다"

가 성립함을 다음 두 가지를 보여서 증명하고 있습니다.

- `P 0`

  (즉 "`Nat.double 0 = m.double`이면 `0 = m`이다"), 그리고

- `P n → P (n + 1)`

  (즉 "`n.double = m.double`이면 `n = m`이다"가 "`(n + 1).double = m.double`이면 `n + 1 = m`이다"를 함의한다).

귀납 단계를 자세히 들여다보면 꽤 이상한 말을 하고 있습니다. _특정한_ `m`에 대해, 우리가

- "`n.double = m.double`이면 `n = m`이다"

를 알고 있다면 다음을 증명할 수 있다는 것입니다.

- "`(n + 1).double = m.double`이면 `n + 1 = m`이다".

이것이 왜 이상한지 알아보기 위해 특정한 `m`, 이를테면 `5`를 골라 봅시다. 그러면 이 진술은 우리가

- `Q` = "`n.double = 10`이면 `n = 5`이다"

를 알고 있다면 다음을 증명할 수 있다고 말하는 셈입니다.

- `R` = "`(n + 1).double = 10`이면 `n + 1 = 5`이다".

하지만 `Q`를 안다고 해서 `R`을 증명하는 데 조금이라도 도움이 되지는 않습니다. `Q`로부터 `R`을 증명하려 한다면 "`(n + 1).double = 10`이라고 가정하자\..." 같은 식으로 시작하겠지만 거기서 막히고 맙니다. 귀납 가설 `Q`는 `n.double = 10`일 때 어떻게 되는지만 알려 주는데 우리의 가정은 `(n + 1).double = 10`이라고 말하므로, 여기서는 `Q`가 쓸모가 없습니다.

이것이 바로 앞의 증명 상태에서 본 상황입니다.

`m`을 고정한 채 `n`에 대한 귀납법으로 이 증명을 해내려 하면 잘 되지 않습니다. 그렇게 하면 _모든_ `n`에 관한 진술이지만 `m`은 _특정한_ 하나뿐인 진술을 증명하려 하는 셈이기 때문입니다.

`double_injective`를 제대로 증명하려면 `n`에 대한 귀납법을 진행할 때 `m`을 _일반화_해서, 귀납 가설이 문맥 안의 특정한 `m` 하나가 아니라 모든 `m`에 대해 성립하도록 해야 합니다. 즉 다음과 같은 귀납 가설이 필요합니다.

#display(```
ih : ∀ m, n'.double = m.double → n' = m
```)

이렇게 일반화된 귀납 가설은 다음과 같이 써서 얻을 수 있습니다.

#display(```
induction n generalizing m with
```)

```lean
theorem double_injective (n m : Nat) (h : n.double = m.double) : n = m := by
  induction n generalizing m with
  | zero =>
    cases m with
    | zero => rfl
    | succ m' => contradiction
  | succ n' ih =>
    cases m with
    | zero => contradiction
    | succ m' =>
      congr
      apply ih -- 이제는 동작합니다
      rw [Nat.double_succ, Nat.double_succ] at h
      injections
```

이 정리의 비형식적 증명을 살펴봅시다. `generalizing m`을 사용한 것에 대응해 귀납 가설이 `m`에 대해 일반화되어 있다는 점에 주목하세요.

_정리_: 임의의 자연수 `n`과 `m`에 대해, `n.double = m.double`이면 `n = m`입니다.

_증명_: `n`에 대한 귀납법으로, _임의의_ `m`에 대해 `n.double = m.double`이면 `n = m`임을 증명합니다.

- 먼저 `n = 0`이라고 합시다. 임의의 `m`에 대해 `Nat.double 0 = m.double`이면 `0 = m`임을 보여야 합니다.

  `m`에 대해 고려할 경우는 두 가지입니다.

  1. `m = 0`이면 증명이 끝납니다.
  2. 그렇지 않고 어떤 `m'`에 대해 `m = m' + 1`이면, `Nat.double`의 정의에 의해 `Nat.double 0 = 0`이고 `(m' + 1).double = m'.double + 2`입니다. `0`은 분명히 `m'.double + 2`와 같을 수 없으므로 이 경우는 불가능합니다.

- 다음으로 `n = n' + 1`이라고 합시다. 귀납 가설에 따르면 모든 `m`에 대해 `n'.double = m.double`이면 `n' = m`입니다. 이번에도 `m`에 대해 고려할 경우는 두 가지입니다.

  1. `m = 0`이면 `Nat.double`의 정의에 의해 가정은 `n'.double + 2 = 0`이 되는데, 이는 불가능합니다.
  2. 그렇지 않으면 `m = m' + 1`이라고 합시다. 그러면 가정은 `(n' + 1).double = (m' + 1).double`입니다. `Nat.double`의 정의에 의해 이는 `n'.double + 2 = m'.double + 2`가 됩니다. `Nat.succ`의 단사성에 의해 `n'.double = m'.double`을 얻습니다. 이제 귀납 가설을 `m'`으로 인스턴스화해 `n' = m'`을 얻을 수 있습니다. 따라서 `n' + 1 = m' + 1`이라고 결론지을 수 있는데, 이것이 바로 보이려던 것입니다.

∎

이 모든 것에서 얻어야 할 교훈은, 귀납법을 사용할 때 귀납 가설이 너무 특수해지지 않도록 주의해야 한다는 것입니다. 변수 `n`과 `m`에 대해 양화된 명제를 `n`에 대한 귀납법으로 증명할 때는, 귀납 가설이 문맥 안의 특정한 `m` 하나가 아니라 모든 `m`에 적용되도록 `m`을 _일반화_하는 것이 결정적으로 중요할 때가 있습니다.

#exercise(stars: 3, name: "add_self_injective")[
다음 정리는 `double_injective`와 같은 패턴을 따릅니다.

```lean
theorem add_self_injective (n m : Nat)
    (h : n + n = m + m) :
    n = m := by
  sorry
```
]

#exercise(stars: 2, name: "add_self_injective_informal", manual: true)[
`add_self_injective`의 비형식적 증명을 꼼꼼하게 작성하세요. 귀납 가설을 명시적으로 진술하고, 모든 곳에서 양화사를 가능한 한 명시적으로 밝히세요.
]

== 조건부 진술로 재작성하기 <lf-Tactics--6>

조건부 정리로 재작성하는 것은 이 장 앞부분에서 소개한 `apply`를 이용한 역방향 추론과 기본 발상이 비슷합니다. 둘 다 정리의 전제를 새 하위 목표로 만듭니다. 다만 여기서는 `rw`가 그 일을 맡으며, 정리의 결론을 사용해 목표를 곧바로 닫는 대신 목표를 변형합니다.

두 수의 두 배가 같다는 것을 알고 있고, 이 사실을 이용해 한 수를 다른 수로 재작성하고 싶다고 합시다. 앞 절의 정리 `double_injective`를 떠올려 봅시다:

```lean
#check double_injective
```

#output(severity: "information", ```
double_injective (n m : Nat) (h : n.double = m.double) : n = m
```)

예를 들어 다음을 증명할 수 있습니다:

```lean
example (n m p q : Nat)
    (h : n.double = m.double)
    (hm : m + p = q) :
    n + p = q := by
  rw [double_injective n m]
  · assumption
  · assumption
```

여기서 `rw`를 쓰는 방식은 지금까지 본 예제와 조금 다릅니다. 정리 `double_injective`는 그냥 `n = m`이라고 말하는 것이 아니라, _만약_ `n.double = m.double`이면 `n = m`이라고 말합니다. `rw [double_injective n m]`이라고 쓰면 Lean은 결론 `n = m`으로 목표를 재작성한 다음, `double_injective`에 필요한 가설을 증명하라고 요구합니다. 그래서 목표가 두 개 생깁니다. 하나는 갱신된 주 목표 `m + p = q`이고, 다른 하나는 `double_injective`의 조건 `n.double = m.double`입니다. 두 목표는 각각 가정 `hm`과 `h`에서 곧바로 따라 나옵니다.

`P → a = b` 꼴의 조건부 진술로 재작성하면 Lean은 `a = b`로 재작성을 시도한 뒤 새 하위 목표에서 `P`를 증명하라고 요구합니다. 진술에 가정이 둘 이상 있으면 가정마다 하위 목표가 하나씩 생깁니다.

== 복습 <lf-Tactics--7>

지금까지 Lean의 가장 기본적인 택틱을 많이 다루었습니다. 앞으로 이어지는 장에서 몇 가지를 더 소개하고, 나중에는 Lean이 저수준의 세부 사항을 처리하도록 도와주는 더 강력한 _자동화_ 택틱도 보게 될 것입니다. 하지만 기본적으로 일을 해내는 데 필요한 것은 이미 갖추었습니다.

지금까지 본 택틱은 다음과 같습니다.

목표와 가설 다루기:

- `intro h`: 가정이나 양화된 변수를 목표에서 지역 문맥으로 옮깁니다
- `apply thm`: 결론이 목표와 일치하는 정리, 가설, 생성자를 사용하며, 그 전제가 새 목표가 됩니다
- `apply thm at h`: 문맥 안의 가설에 정리를 적용하고, `h`를 그 결과로 얻은 사실로 바꿉니다(순방향 추론)
- `specialize h ...`: 가설 안의 양화된 변수를 인스턴스화하여 `h`를 그 자리에서 수정합니다
- `replace h := ...`: 가설을 새로 증명한 사실로 바꿉니다
- `have h : P := ...`: 지역적인 사실 `P`를 증명하고 `h`라는 이름으로 문맥에 추가합니다
- `contradiction`: 문맥에 서로 모순되는 가정이 있을 때 현재 목표를 닫습니다

동등성, 재작성, 펼치기:

- `rfl`: (필요하면 계산을 거친 뒤) 반사성으로 성립하는 등식을 닫습니다
- `rw [h]`: 등식 가설이나 정리를 사용해 목표를 재작성합니다
- `rw [d]`: 목표 안의 정의를 펼칩니다
- `rw [h] at h'`: 등식 가설이나 정리를 사용해 가설을 재작성합니다
- `rw [d] at h'`: 가설 안의 정의를 펼칩니다
- `symm`: 등식 목표의 방향을 뒤집어 `t = u`를 `u = t`로 바꿉니다
- `symm at h`: 등식 가설의 방향을 뒤집습니다
- `calc`: 중간 단계를 차례로 제시하여 동등성이나 그 밖의 추이적 관계에 대한 목표를 증명합니다
- `congr`: 합동을 이용해, 바깥 모양이 같은 두 식 사이의 등식을 더 작은 등식으로 줄입니다. 예를 들어 목표 `f x = f y`를 `x = y`로 줄일 수 있습니다
- `injection h with ...`: 생성자의 단사성을 이용해, 생성자 적용 사이의 등식에서 등식들을 끌어냅니다
- `injections`: 문맥 안의 알맞은 등식에 생성자의 단사성을 반복해서 적용합니다

경우 분석:

- `cases x`: 귀납적으로 정의된 값이 어느 생성자로 만들어졌는지에 따라 경우마다 따로 추론합니다
- `cases h : e`: 식 `e`에 대해 경우 분석을 하고, 경우 분석의 결과를 기록하는 `h`라는 이름의 등식을 추가합니다

귀납법:

- `induction x`: 귀납적으로 정의된 값에 대한 귀납법으로 목표를 증명합니다
- `induction x generalizing y`: 나열한 지역 변수를 일반화하면서 `x`에 대해 귀납법을 적용하여, 더 일반적인 귀납 가설을 얻습니다

== 추가 연습문제 <lf-Tactics--8>

#exercise(stars: 3, name: "nth?_after_last")[
`l`에 대한 귀납법으로 이것을 증명하세요.

```lean
theorem nth?_after_last {α : Type}
    {n : Nat} {l : List α} (h : l.length = n) :
    nth? l n = none := by
  sorry
```
]

#exercise(stars: 3, name: "length_append_cons", optional: true)[
`List.length_append`를 사용하지 말고 `l₁`에 대한 귀납법으로 이것을 증명하세요.

```lean
theorem length_append_cons {α : Type} {l₁ l₂ : List α} {x : α} {n : Nat}
    (h : (l₁ ++ (x :: l₂)).length = n) :
    ((l₁ ++ l₂).length) + 1 = n := by
  sorry
```
]

#exercise(stars: 3, name: "length_append_self", optional: true)[
`List.length_append`를 사용하지 말고 `l`에 대한 귀납법으로 이것을 증명하세요. 힌트: 방금 증명한 `length_append_cons`를 사용해야 할 수도 있습니다.

```lean
theorem length_append_self {α : Type} {n : Nat} {l : List α}
    (h : l.length = n) :
    (l ++ l).length = n + n := by
  sorry
```
]

#exercise(stars: 3, name: "list_ext")[
리스트에 대한 _외연성 원리_를 증명하세요. `nth?_always_none`이 유용할 것입니다.

```lean
theorem list_ext {l₁ l₂ : List α} (h : ∀ n, nth? l₁ n = nth? l₂ n) : l₁ = l₂ := by
  sorry
```
]

#exercise(stars: 3, name: "diagonal_induction", optional: true)[
두 자연수에 대한 다음 귀납 원리를 증명하세요.

```lean
theorem diagonal_induction (p : Nat → Nat → Prop)
    (hzz : p 0 0)
    (hsz : ∀ m, p m 0 → p (m + 1) 0)
    (hzs : ∀ n, p 0 n → p 0 (n + 1))
    (hss : ∀ m n, p m n → p (m + 1) (n + 1)) :
    ∀ m n, p m n := by
  sorry
```
]

#exercise(stars: 2, name: "append_left_cancel")[
```lean
theorem append_left_cancel {α : Type} (l₁ l₂ l₃ : List α)
    (h : l₁ ++ l₂ = l₁ ++ l₃) :
    l₂ = l₃ := by
  sorry
```
]

#exercise(stars: 3, name: "map_injective_of_injective")[
#link(<lf-Poly>)[Poly]에서 정의한 `map`을 떠올려 봅시다:

#code-role("recall")[```lean
def map {α β : Type} (f : α → β) (l : List α) : List β :=
  match l with
  | [] => []
  | head :: tail => f head :: map f tail
```]

함수가 단사이면 `map`도 단사임을 증명하세요.

```lean
theorem map_injective_of_injective {α β : Type}
    (f : α → β)
    (hf : ∀ x y, f x = f y → x = y)
    (l₁ l₂ : List α)
    (h : map f l₁ = map f l₂) :
    l₁ = l₂ := by
  sorry
```
]

#exercise(stars: 3, name: "unzip'_zip", level: "advanced", manual: true)[
`zip_unzip'`에서 `unzip'`의 결과를 `zip`으로 묶으면 원래 리스트가 되돌아온다는 것을 증명했습니다. 반대 방향은 어떨까요? 다음 `unzip'_zip`을 완성하고 증명하세요:

#display(```
theorem unzip'_zip {α β : Type}
    {l₁ : List α} {l₂ : List β}
    /- 여기에 알맞은 매개변수와 가설을 추가하세요 -/ :
    unzip' (zip l₁ l₂) = (l₁, l₂) := sorry
```)

힌트: #link(<lf-Poly>)[Poly]에 있는 `zip`의 정의를 살펴보세요. 여러분의 정의는 기저 경우에서 리스트 원소 일부를 버릴 수도 있는 `zip`의 동작을 고려해야 합니다.

```lean
--  여기를 채우세요
```
]

#exercise(stars: 3, name: "test_pos_of_filter_cons", level: "advanced")[
```lean
theorem test_pos_of_filter_cons {α : Type}
    (test : α → Bool) (x : α) (l l' : List α)
    (h : filter test l = x :: l') :
    test x = true := by
  sorry
```
]

#exercise(stars: 4, name: "forall_exists_challenge", level: "advanced")[
재귀 함수 `allTrue`와 `anyTrue` 두 개를 정의하세요.

첫 번째 함수는 주어진 불리언 테스트 함수가 리스트의 모든 원소에 대해 `true`를 반환하는지 검사합니다.

```lean
def allTrue {α : Type} (test : α → Bool) (l : List α) : Bool := sorry

example : allTrue Nat.odd [1, 3, 5, 7, 9] = true := sorry
example : allTrue not [false, false] = true := sorry
example : allTrue Nat.even [0, 2, 4, 5] = false := sorry
example : allTrue Nat.even [] = true := sorry
```

두 번째 함수는 테스트 함수가 적어도 한 원소에 대해 `true`를 반환하는지 검사합니다.

```lean
def anyTrue {α : Type} (test : α → Bool) (l : List α) : Bool := sorry

example : anyTrue Nat.even [1, 3, 4, 7] = true := sorry
example : anyTrue Nat.odd [0, 2, 4, 6] = false := sorry
example : anyTrue not [true, true, false] = true := sorry
example : anyTrue Nat.even [] = false := sorry
```

다음으로, `allTrue`와 `not`을 사용해 `anyTrue`의 _비재귀적인_ 버전을 정의하세요. 이름은 `anyTrue'`입니다.

```lean
def anyTrue' {α : Type} (test : α → Bool) (l : List α) : Bool := sorry
```

마지막으로, 두 함수 `anyTrue'`, `anyTrue`의 동작이 같다는 정리 `anyTrue_eq_anyTrue`를 증명하세요.

```lean
theorem anyTrue_eq_anyTrue (α : Type) (test : α → Bool) (l : List α) :
    anyTrue test l = anyTrue' test l := by
  sorry
```
]

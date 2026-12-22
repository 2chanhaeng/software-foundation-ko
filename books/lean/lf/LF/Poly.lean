import SFLMeta

import LF.Induction
import LF.UsingLean

open Verso.Genre Manual
open SFLMeta

#doc (Manual) "Poly: 다형성과 고차 함수" =>
%%%
tag := "Poly"
htmlSplit := .never
file := some "Poly"
%%%

:::ignore
```lean -show
variable (α β γ : Type) (x : α) (y : β)
```
:::

:::instructors
To get through this plus {ref "Tactics"}[Tactics] in two 80-minute
lectures is a bit tight — if that's your plan, don't dawdle on
this chapter.

(This comment may now be misaligned with the flow of lectures in CIS5000 at least, since we've
added significant new material before we get here.)
:::

```importBlock
import LF.Induction
import LF.UsingLean
```

# 다형성

::::full
이 장에서는 함수형 프로그래밍의 기본 개념을 계속해서 다룹니다. 새로 등장하는 핵심 아이디어는 함수를 그 함수가 다루는 데이터의 타입에 대해 추상화하는 _다형성(polymorphism)_, 그리고 함수를 데이터로 다루는 _고차 함수(higher-order function)_입니다. 먼저 다형성부터 살펴봅시다.
::::

## 다형적 리스트

::::full
지난 장에서는 숫자만 담는 리스트를 다루었습니다. 하지만 흥미로운 프로그램이라면 당연히 다른 타입의 원소를 담는 리스트, 예를 들어 불리언의 리스트나 리스트의 리스트 같은 것도 다룰 수 있어야 합니다. 이런 리스트마다 새로운 귀납 데이터 타입을 하나씩 정의하는 방법도 _있기는_ 합니다. 예를 들면 이렇게요...
::::

::::terse
Instead of defining new lists for each type, like
this...
::::

```lean
inductive BoolList : Type where
  | nil
  | cons (b : Bool) (l : BoolList)
```

::::full
... 하지만 이렇게 하면 금세 지겨워집니다. 데이터 타입마다 생성자 이름을 새로 지어내야 할 뿐 아니라, 더 나쁜 것은 새 정의를 만들 때마다 리스트를 다루는 모든 함수(`length`, `++`, `reverse` 등)와 그 함수들의 모든 성질(`length_reverse`, `append_assoc` 등)도 새로 정의해야 한다는 점입니다.
::::

:::slidebreak
:::

::::full
이런 반복을 피하려면 원소의 타입 자체를 정의의 _인자_로 만들면 됩니다. Lean에서는 이런 정의를 _다형적_이라고 부릅니다. 다음은 다형적 리스트 타입입니다.
::::

::::terse
... Lean lets us give a _polymorphic_ definition that allows
list elements of any type:
::::

```lean
inductive MyList (α : Type) : Type where
  | nil : MyList α
  | cons (x : α) (l : MyList α) : MyList α
```

::::full
이 정의는 {ref "Lists"}[Lists] 장의 `Natlist` 정의와 똑같은데, 다만 첫 줄의 머리 부분에 타입 매개변수 {lean}`α`가 추가되었고, `cons` 생성자의 {name}`Nat` 인자가 이 임의의 타입 {lean}`α`로 바뀌었으며, 생성자 타입에 나오던 `Natlist`가 {lean}`MyList α`로 바뀌었다는 점만 다릅니다. 이제 전용 타입인 `NatList`를 따로 만드는 대신 {lean}`MyList Nat`이라고 쓰면 됩니다.

그렇다면 {name}`MyList` 자체는 어떤 종류의 것일까요? _타입 생성자(type constructor)_, 즉 {lean}`Type`에서 {lean}`Type`으로 가는 함수라고 생각하면 이해하기 좋습니다. 어떤 특정한 타입 {lean}`α`에 대해, 타입 {lean}`MyList α`는 원소의 타입이 {lean}`α`인 리스트들을 귀납적으로 정의한 타입입니다.
::::

::::terse
We can now write {lean}`MyList Nat` in place of a specialized
list-of-numbers type.
::::

:::slidebreak
:::

::::terse
What is {name}`MyList` itself?

It is a _type constructor_ — a function from {lean}`Type`s to {lean}`Type`s.
::::

:::dev "Yipeng Liu (berberman)"
A trick used below: parenthesizing the declaration makes it a term —
Lean elaborates it and prints its inferred function type,
instead of the declaration signature: `MyList (α : Type) : Type`.
:::

```lean (name := MyList)
#check (MyList)
```

```leanOutput MyList
MyList : Type → Type
```

:::slidebreak
:::

::::full
{name}`MyList`의 정의에 있는 {lean}`α`는 자동으로 생성자 `nil`과 `cons`의 매개변수가 됩니다. 즉 이제 `nil`과 `cons`는 다형적 생성자입니다. Lean에서 이 타입 매개변수는 기본적으로 _암묵적(implicit)_입니다. 다시 말해 Lean이 문맥에서 이를 추론합니다. 예를 들어 {name}`MyList.nil`은 빈 리스트이고, 원소의 타입은 이 리스트가 어떻게 쓰이는지를 보고 Lean이 알아냅니다.
::::

::::terse
The {lean}`α` in the definition of {name}`MyList` becomes an implicit
parameter to the list constructors `nil` and `cons`.
::::

```lean (name := nil)
#check MyList.nil
```

```leanOutput nil
MyList.nil {α : Type} : MyList α
```

::::full
`(α : Type)`처럼 보통의 소괄호를 쓰지 않고 `{α : Type}`처럼 중괄호를 썼다는 점에 유의하세요. 이는 `α`가 암묵적 매개변수라고 Lean이 알려 주는 것입니다.

또한 {name}`MyList.cons` 생성자로는 타입이 {name}`Nat`인 원소를 타입이 {lean}`MyList Nat`인 리스트에 추가할 수 있습니다. 다음은 자연수 {lean}`3` 하나만 담은 리스트를 만드는 예입니다.
::::

```lean (name := cons3)
#check MyList.cons 3 MyList.nil
```

```leanOutput cons3
MyList.cons 3 MyList.nil : MyList Nat
```

::::full
{name}`MyList.nil`의 완전한 타입은 무엇일까요? 결과 타입 {lean}`MyList α`는 정의에서 읽어 낼 수 있지만, 완전한 타입을 적으려면 {lean}`α`도 바인딩해야 합니다. 이 생성자의 타입 인자는 암묵적이므로 중괄호로 감싸서 나타냅니다.
::::

```lean (name := nil)
#check MyList.nil
```

```leanOutput nil
MyList.nil {α : Type} : MyList α
```

::::full
이 타입은 {lean}`{α : Type} → MyList α`와 동치임을 떠올려 봅시다.

{name}`MyList.cons`의 타입에도 암묵적 타입 매개변수가 들어 있습니다.
::::

```lean (name := cons)
#check MyList.cons
```

```leanOutput cons
MyList.cons {α : Type} (x : α) (l : MyList α) : MyList α
```

::::full
리스트 생성자를 쓸 때마다 매번 타입 인자를 넘겨야 한다면 꽤 번거로울 것입니다. 다행히 타입 인자가 암묵적이면 Lean은 문맥에서 그 인자를 자동으로 추론하려고 시도합니다.

이제 앞에서 작성했던 리스트 처리 함수들을 모두 다형적인 버전으로 다시 만들 수 있습니다. 예를 들어 `replicate`는 다음과 같습니다.
::::

:::slidebreak
:::

:::terse
We can now define polymorphic versions of the functions
we've already seen...
:::

```lean
def replicate (α : Type) (x : α) (count : Nat) : MyList α :=
  match count with
  | 0 => .nil
  | count' + 1 => .cons x (replicate α x count')
```

다음은 {name}`replicate`에 관한 간단한 사실 몇 가지입니다.

```lean
theorem replicate_zero (α : Type) (a : α) :
    replicate α a 0 = MyList.nil := by rfl

theorem replicate_succ (α : Type) (a : α) (count : Nat) :
    replicate α a (count + 1) = MyList.cons a (replicate α a count) := by rfl
```

::::full
{name}`replicate`는 먼저 타입에 적용하고, 그다음 그 타입의 원소(와 숫자)에 적용해서 사용할 수 있습니다.
::::

```lean
example : replicate Nat 4 2 = .cons 4 (.cons 4 .nil) := by rfl
```

::::full
{name}`replicate`로 다른 종류의 리스트를 만들려면 다른 타입과 그 타입의 원소를 넘겨 주기만 하면 됩니다.
::::

```lean
example : replicate Bool false 1 = .cons false .nil := by rfl
```

::::quiz
`MyList.cons true (MyList.cons 3 MyList.nil)`의 타입은 무엇일까요?

(A) {lean}`MyList Nat`

(B) {lean}`{α : Type} → α → MyList α → MyList α`

(C) {lean}`MyList Bool`

(D) {lean}`MyList (Nat × Bool)`

(E) 타입이 잘못됨

:::quizSolution
(E)
:::
::::

::::quiz
{name}`replicate`의 타입은 무엇일까요?

(A) {lean}`Nat → Nat → MyList Nat`

(B) {lean}`(α : Type) → α → Nat → MyList α`

(C) {lean}`(α : Type) → {β : Type} → α → Nat → MyList β`

(D) 타입이 잘못됨

:::quizSolution
(B)
:::
::::

::::quiz
`replicate 1 2`의 타입은 무엇일까요?

(A) {lean}`MyList Nat`

(B) {lean}`(α : Type) → α → Nat → MyList α`

(C) {lean}`MyList Bool`

(D) 타입이 잘못됨

:::quizSolution
(D)
:::
::::

::::full
이제부터는 Lean에 내장된 {name}`List` 타입과 그에 딸린 표기법을 사용하겠습니다.

내장 {name}`List`는 위에서 정의한 {name}`MyList`와 똑같이 정의되어 있지만, {name}`List.nil`을 나타내는 {lean}`[]`, {name}`List.cons`를 나타내는 `::`, 리스트 리터럴을 나타내는 {lean}`[1, 2, 3]` 같은 표기법이 갖춰져 있습니다. `++` 연산자는 리스트 이어 붙이기입니다. 리스트 생성자의 타입 인자는 암묵적입니다.
::::

:::slidebreak
:::

::::terse
From now on we'll use Lean's built-in {lean}`List α` type
with notations {lean}`[]`, `::`, {lean}`[1, 2, 3]`, and `++`.
::::

::::full
이제 Lean에 내장된 리스트 표기법을 사용해서 리스트를 자연스러운 방식으로 쓸 수 있습니다.
::::

```lean
example : List Nat := [1, 2, 3]
```

### 암묵적 타입 인자와 인자 합성

::::full
위의 {lean}`replicate` 함수에서는 타입 매개변수 `(α : Type)`을 보통의 소괄호로 감싸서 명시적으로 썼습니다. 이렇게 하면 다른 인자들과 함께 타입 인자도 명시적으로 넘겨 주어야 합니다. 실제로 이 함수 자신의 재귀 호출에서도 타입 {lean}`α`를 넘기고 있습니다. 하지만 {name}`replicate`의 두 번째 인자가 {lean}`α`의 원소이므로 첫 번째 인자는 {lean}`α`일 수밖에 없다는 것이 너무나 뻔해 보입니다. 굳이 이것을 명시적으로 써야 할 이유가 있을까요?

다행히 Lean에서는 이런 중복을 피할 수 있습니다. 어떤 타입 인자든 그 자리에 "구멍" `_` 기호를 쓸 수 있는데, 이는 "여기에 무엇이 들어가야 하는지 직접 알아내 주세요"라는 뜻으로 읽으면 됩니다. 더 정확히 말하면, Lean은 `_` 기호를 만나면 그 자리에서 얻을 수 있는 모든 정보, 즉 적용되는 함수의 타입, 다른 인자들의 타입, 그리고 그 적용이 나타나는 문맥이 기대하는 타입을 _단일화(unification)_하여 `_` 자리를 어떤 구체적인 타입으로 바꿔야 할지 결정하려고 시도합니다.

구멍을 사용하면 {name}`replicate` 함수를 다음과 같이 다시 쓸 수 있습니다.
::::

::::terse
Supplying every type _argument_ is also boring, but Lean
can usually infer them:
::::

```lean
def replicate' (α : Type) (x : α) (count : Nat) : List α :=
  match count with
  | 0 => []
  | count' + 1 => x :: replicate' _ x count'
```

::::full
또는 함수를 정의할 때 인자를 소괄호 대신 중괄호로 감싸서 그 인자를 암묵적이라고 선언할 수도 있습니다. Lean에서는 이쪽이 더 일반적인 방식입니다.
::::

::::terse
Alternatively, we can declare arguments implicit by
surrounding them with curly braces instead of parens:
::::

```lean
def replicate'' {α : Type} (x : α) (count : Nat) : List α :=
  match count with
  | 0 => []
  | count' + 1 => x :: replicate'' x count'
```

::::full
타입 인자를 암묵적으로 만들었으므로 이제 {name}`replicate''`의 재귀 호출에 `α`를 넘겨 줄 필요가 없습니다. Lean은 암묵적 매개변수마다 보이지 않는 구멍 `_` 인자를 자동으로 끼워 넣고, 이 구멍은 평소처럼 추론됩니다.
::::

### 타입 인자를 명시적으로 넘기기

::::full
암묵적 인자에는 작은 문제가 하나 있습니다. 가끔 Lean이 타입 인자를 결정하기에 충분한 정보를 그 자리에서 얻지 못한다는 것입니다. 이럴 때는 Lean에게 타입을 명시적으로 알려 주어야 합니다. 예를 들어 다음 정의는 Lean이 빈 리스트의 타입을 알아내지 못하기 때문에 실패합니다.
::::

::::terse
In general, it's fine to just let Lean infer all type
arguments. But occasionally this can lead to problems:
::::

```lean +error (name := nil_type_error)
def mynil := []
```

```leanOutput nil_type_error
Failed to infer type of definition `mynil`
```

이 문제는 명시적인 타입 표기로 해결할 수 있습니다.

타입 인자를 명시적으로 넘기고 싶을 때는 `@` 접두사를 씁니다. `@` 기호를 붙이면 함수의 암묵적 인자가 모두 명시적 인자가 됩니다.

```lean (name := nil2)
#check @List.nil

def myNil' := @List.nil Nat
```

```leanOutput nil2
@List.nil : {α : Type u_1} → List α
```

:::slidebreak
:::

::::quiz
Lean은 다음 식에 어떤 타입을 부여할까요? (이 퀴즈와 이어지는 퀴즈들에 나오는 대괄호는 리스트를 나타내는 괄호입니다.)

```display
[1, 2, 3]
```

(A) {lean}`List Nat`

(B) {lean}`List Bool`

(C) {name}`Bool`

(D) 어떤 타입도 부여할 수 없음
::::

:::quizSolution
(A)
:::

::::quiz
이것은 어떨까요?

```display
[3 + 4] ++ []
```

(A) {lean}`List Nat`

(B) {lean}`List Bool`

(C) {lean}`Bool`

(D) 어떤 타입도 부여할 수 없음
::::

:::quizSolution
(A)
:::

::::quiz
이것은 어떨까요?

```display
(true && false) :: []
```

(A) {lean}`List Nat`

(B) {lean}`List Bool`

(C) {name}`Bool`

(D) 어떤 타입도 부여할 수 없음
::::

:::quizSolution
(B)
:::

::::quiz
이것은 어떨까요?

```display
[1, []]
```

(A) {lean}`List Nat`

(B) {lean}`List (List Nat)`

(C) {lean}`List Bool`

(D) 어떤 타입도 부여할 수 없음
::::

:::quizSolution
(D)
:::

::::quiz
이것은 어떨까요?

```display
[[1], []]
```

(A) {lean}`List Nat`

(B) {lean}`List (List Nat)`

(C) {lean}`List Bool`

(D) 어떤 타입도 부여할 수 없음
::::

:::quizSolution
(B)
:::

::::quiz
그럼 이것은 어떨까요?

```display
[1] :: [[]]
```

(A) {lean}`List Nat`

(B) {lean}`List (List Nat)`

(C) {lean}`List Bool`

(D) 어떤 타입도 부여할 수 없음
::::

:::quizSolution
(B)
:::

::::quiz
이것은요?

```display
@List.nil Bool
```

(A) {lean}`List Nat`

(B) {lean}`List (List Nat)`

(C) {lean}`List Bool`

(D) 어떤 타입도 부여할 수 없음
::::

:::quizSolution
(C)
:::

::::::full
:::::exercise (rating := 2) (name := "mumble_grumble") (optional := true) (manual := true)
다음과 같이 귀납적으로 정의된 두 타입을 생각해 봅시다.

```lean
inductive Mumble : Type where
  | a : Mumble
  | b (x : Mumble) (y : Nat) : Mumble
  | c : Mumble

inductive Grumble (α : Type) : Type where
  | d (m : Mumble) : Grumble α
  | e (x : α) : Grumble α
```

다음 중 어떤 타입 {lean}`α`에 대해 {lean}`Grumble α`의 타입이 올바른 원소인 것은 무엇일까요? (각 줄에 YES 또는 NO를 적으세요.)
- `Grumble.d (Mumble.b Mumble.a 5)`
- `@Grumble.d Mumble (Mumble.b Mumble.a 5)`
- `@Grumble.d Bool (Mumble.b Mumble.a 5)`
- `@Grumble.e Bool true`
- `@Grumble.e Mumble (Mumble.b Mumble.c 0)`
- `@Grumble.e Bool (Mumble.b Mumble.c 0)`
- `Mumble.c`

:::solution
- YES — {lean}`Grumble.d (Mumble.b Mumble.a 5)`
- YES — {lean}`@Grumble.d Mumble (Mumble.b Mumble.a 5)`
- YES — {lean}`@Grumble.d Bool (Mumble.b Mumble.a 5)`
- YES — {lean}`@Grumble.e Bool true`
- YES — {lean}`@Grumble.e Mumble (Mumble.b Mumble.c 0)`
- NO  — `@Grumble.e Bool (Mumble.b Mumble.c 0)`
- NO  — `Mumble.c`
:::

:::::

::::::

### 연습문제

```lean
def List.rev {α : Type} (l : List α) : List α :=
  match l with
  | .nil => .nil
  | .cons h t => rev t ++ (.cons h .nil)

theorem rev_nil {α : Type} : ([] : List α).rev = [] := by rfl

theorem rev_cons {α : Type} {x : α} {l : List α} :
    (x :: l).rev = l.rev ++ [x] := by rfl
```

:::::exercise (rating := 2) (name := "poly_exercises") (checkVisibility := false)
다형성을 연습할 수 있도록 {ref "Lists"}[Lists] 장에 있던 것과 똑같은 간단한 연습문제를 몇 개 준비했습니다. 아래 증명을 완성하세요. Lean 표준 라이브러리에 있는 {name}`List.append`의 다음 특성화 보조정리들이 쓸모 있을 것입니다.

```lean (name := lemmas_append)
#check List.nil_append
#check List.cons_append
```

```leanOutput lemmas_append
List.cons_append.{u} {α : Type u} {a : α} {as bs : List α} : a :: as ++ bs = a :: (as ++ bs)
```

```leanOutput lemmas_append
List.nil_append.{u} {α : Type u} (as : List α) : [] ++ as = as
```

```lean
theorem append_nil {α : Type} {l : List α} :
    l ++ [] = l := by
  solution!
    induction l with
    | nil => rw [List.nil_append]
    | cons _ _ ih => rw [List.cons_append, ih]

theorem append_assoc {α : Type} {l₁ l₂ l₃ : List α} :
    l₁ ++ l₂ ++ l₃ = l₁ ++ (l₂ ++ l₃) := by
  solution!
    induction l₁ with
    | nil => rw [List.nil_append, List.nil_append]
    | cons _ _ ih =>
      repeat rw [List.cons_append]
      rw [ih]

theorem append_length {α : Type} {l₁ l₂ : List α} :
    (l₁ ++ l₂).length = l₁.length + l₂.length := by
  solution!
    induction l₁ with
    | nil =>
      rw [List.nil_append, List.length_nil, Nat.zero_add]
    | cons _ _ ih =>
      rw [List.length_cons, List.cons_append, List.length_cons, Nat.succ_add, ih]
```

:::gradeTheorem "0.5" append_nil
:::

:::gradeTheorem 1 append_assoc
:::

:::gradeTheorem "0.5" append_length
:::
:::::

:::::exercise (rating := 2) (name := "more_poly_exercises") (checkVisibility := false)
다음은 조금 더 흥미로운 문제들입니다...

```lean
theorem reverse_append {α : Type} {l₁ l₂ : List α} :
    (l₁ ++ l₂).rev = l₂.rev ++ l₁.rev := by
  solution!
    induction l₁ with
    | nil =>
      rw [List.nil_append, rev_nil, append_nil]
    | cons _ _ ih =>
      rw [List.cons_append, rev_cons, rev_cons, ih, append_assoc]

theorem reverse_reverse {α : Type} (l : List α) :
    l.rev.rev = l := by
  solution!
    induction l with
    | nil => rw [rev_nil, rev_nil]
    | cons _ _ ih =>
      rw [rev_cons, reverse_append, ih, rev_cons, rev_nil]
      rw [List.nil_append, List.cons_append, List.nil_append]
```

:::gradeTheorem 1 reverse_append
:::

:::gradeTheorem 1 reverse_reverse
:::
:::::

## 다형적 쌍

`inductive`와 마찬가지로 `structure`도 다형적으로 만들 수 있습니다. 지난 장에서 정의한 자연수 쌍 `NatProd`를 일반화하면, 흔히 _곱(product)_이라고 부르는 다형적 쌍을 얻습니다.

```lean
structure MyProd (α β : Type) where
  fst : α
  snd : β
```

Lean에 내장된 곱 타입 {name}`Prod`에는 생성자 {name}`Prod.mk`와, 쌍의 첫 번째 성분과 두 번째 성분에 접근하는 함수 {name}`Prod.fst`, {lean}`Prod.snd`가 있습니다. 곱을 만드는 특별한 구문도 있습니다.

```lean (name := pair)
#check (1, true)
#eval (1, true).fst
#eval (1, true).snd
```

```leanOutput pair
(1, true) : Nat × Bool
```

```leanOutput pair
1
```

```leanOutput pair
true
```

`.fst` 대신 `.1`을, `.snd` 대신 `.2`를 쓸 수도 있습니다.

```lean
example : (3, 5).1 = 3 := by rfl
example : (3, 5).2 = 5 := by rfl
```

Lean에서는 곱 타입 {lean}`Prod α β`를 {lean}`α × β`로 씁니다. VS Code에서 `×` 기호를 입력하려면 `\times`나 `\x`를 치면 됩니다.

`dsimp only` 택틱을 쓰면 `(x, y).fst`를 `x`로, `(x, y).snd`를 `y`로 단순화할 수 있습니다.

::::full
처음에는 {lean}`(x, y)`와 {lean}`α × β`를 혼동하기 쉽습니다. {lean}`(x, y)`는 다른 두 값으로 만든 _값_이고, {lean}`α × β`는 다른 두 타입으로 만든 _타입_이라는 점을 기억하세요. {lean}`x`의 타입이 {lean}`α`이고 {lean}`y`의 타입이 {lean}`β`이면 {lean}`(x, y)`의 타입은 {lean}`α × β`입니다.
::::

::::terse
Be careful not to get {lean}`(x, y)` and {lean}`α × β` confused!
::::

:::slidebreak
:::

::::full
다음 함수는 두 리스트를 받아 쌍의 리스트로 합칩니다.
::::

:::slidebreak
:::

::::terse
What does this function do?
::::

```lean
def zip {α β : Type} (l₁ : List α) (l₂ : List β) : List (α × β) :=
  match l₁, l₂ with
  | [], [] => []
  | _ :: _, [] => []
  | [], _ :: _ => []
  | x :: l₁', y :: l₂' => (x, y) :: zip l₁' l₂'

theorem zip_nil_left {α β : Type} (l₁ : List α) : zip l₁ [] = ([] : List (α × β)) := by
  cases l₁ <;> rfl

theorem zip_nil_right {α β : Type} (l₂ : List β) : zip [] l₂ = ([] : List (α × β)) := by
  cases l₂ <;> rfl

theorem zip_cons_cons {α β : Type} {x : α} {y : β} {l₁ : List α} {l₂ : List β} :
   zip (x :: l₁) (y :: l₂) = (x, y) :: zip l₁ l₂ := by rfl
```

단순화 보조정리 {name}`zip_nil_left`와 {name}`zip_nil_right`는 `rfl`만으로 증명되지 않는다는 점에 유의하세요. 그 이유는 `l₁`과 `l₂`가 변수이고, 변수에 대한 매칭은 보통 막혀 버리기 때문입니다. 앞서 {ref "Induction"}[Induction] 장에서 `zero_add` 정리를 증명할 때 본 것과 같은 현상입니다. 이를 해결하기 위해 리스트를 분해해서, `rfl` 택틱이 계산을 수행하는 동안 `match`가 어느 분기를 택해야 할지 알 수 있게 합니다.

::::::full
:::::exercise (rating := 1) (name := "zip_checks") (optional := true) (manual := true)
다음 질문에 종이 위에서 답해 보고, 그 답을 Lean으로 확인해 보세요.
- `zip`의 타입은 무엇일까요? (즉 `#check @zip`은 무엇을 출력할까요?)
- 다음 명령은
  ```display
  #eval zip [1, 2] [false, false, true, true]
  ```
  무엇을 출력할까요?
:::::
::::::

::::::full
:::::exercise (rating := 3) (name := "unzip") (manual := true)
함수 `unzip`은 {name}`zip`과 반대 방향으로 동작합니다. 즉 쌍의 리스트를 받아 리스트의 쌍을 반환합니다.

아래 `unzip`의 정의를 채우고, 이 함수를 특성화하는 단순화 규칙을 작성하세요. 주어진 단위 테스트를 통과하는지 확인하세요. `unzip_test_fst`와 `unzip_test_snd`는 `rfl`을 바로 쓰지 말고 여러분이 만든 단순화 보조정리로 재작성해서 증명하세요. 쌍의 `fst`나 `snd` 원소에 접근하는 식을 단순화할 때는 `dsimp only`를 쓸 수 있다는 점을 기억하세요.

```lean
def unzip {α : Type} {β : Type} (l : List (α × β)) : List α × List β := solution!(
  match l with
  | [] => ([], [])
  | (x, y) :: l' =>
    let (l₁, l₂) := unzip l'
    (x :: l₁, y :: l₂))
```

:::solution
```lean
-- This is a must have. One has to explicitly specify the types of the empty lists, which
-- can be done in two equivalent ways
theorem unzip_nil {α β : Type} : unzip [] = (([], []) : List α × List β) := by
  solution!
      rfl
theorem unzip_nil' {α β : Type} : unzip ([] : List (α × β)) = ([], []) := by
  solution!
      rfl

-- To characterize the cons branch, we can introduce a single `unzip_cons`...
theorem unzip_cons {α β : Type} {x : α} {y : β} {l : List (α × β)} :
    (unzip ((x, y) :: l)) = (x :: (unzip l).fst, y :: (unzip l).snd) := by
    solution!
      rfl

-- ... or introduce lemmas `unzip_cons_fst/snd` which individually give both sides of `unzip_cons`
theorem unzip_cons_fst {α β : Type} {x : α} {y : β} {l : List (α × β)} :
    (unzip ((x, y) :: l)).fst = x :: (unzip l).fst := by
    solution!
      rfl

theorem unzip_cons_snd {α β : Type} {x : α} {y : β} {l : List (α × β)} :
    (unzip ((x, y) :: l)).snd = y :: (unzip l).snd := by
    solution!
      rfl
```
:::

```lean
theorem unzip_test1 : unzip [(1, false), (2, true)] = ([1, 2], [false, true]) := by
  solution!
    rfl

theorem unzip_test_fst : (unzip [(1, false), (2, true)]).fst = [1, 2] := by
  solution!
    rw [unzip_cons_fst, unzip_cons_fst, unzip_nil]

theorem unzip_test_snd : (unzip [(1, false), (2, true)]).snd = [false, true] := by
  solution!
    · rw [unzip_cons_snd, unzip_cons_snd, unzip_nil]
```

:::solution
```lean
-- These are the same tests but with `unzip_cons` instead
theorem unzip_test_fst' : (unzip [(1, false), (2, true)]).fst = [1, 2] := by
  rw [unzip_cons, unzip_cons, unzip_nil]

theorem unzip_test_snd' : (unzip [(1, false), (2, true)]).snd = [false, true] := by
  rw [unzip_cons, unzip_cons, unzip_nil]
```
:::

:::grade
```
GRADE_MANUAL 3: unzip
```
:::
:::::
::::::

## 다형적 옵션

::::full
당분간 마지막으로 다룰 다형적 타입은 _다형적 옵션_입니다. Lean 표준 라이브러리는 생성자 {name}`none`과 {lean}`some`을 가진 {lean}`Option α`를 제공합니다. (`NatOption`은 {ref "Lists"}[Lists] 장에서 이미 보았습니다.) 정의를 잠깐 살펴봅시다.

```lean
namespace OptionPlayground

inductive Option (α : Type) : Type where
  | none : Option α
  | some (x : α) : Option α

end OptionPlayground
```
::::

:::slidebreak
:::

::::full
이제 `nth?` 함수를 어떤 타입의 리스트에서든 동작하도록 다시 작성할 수 있습니다.
::::

```lean
def nth? {α : Type} (l : List α) (n : Nat) : Option α :=
  match l with
  | [] => none
  | x :: l' => match n with
    | 0 => some x
    | n' + 1 => nth? l' n'

theorem nth?_nil {α : Type} {n : Nat} :
  nth? ([] : List α) n = none := by rfl

theorem nth?_cons_zero {α : Type} {x : α} {l' : List α} :
  nth? (x :: l') 0 = some x := by rfl

theorem nth?_cons_succ {α : Type} {x : α} {l' : List α} {n : Nat} :
  nth? (x :: l') (n + 1) = nth? l' n := by rfl
```

```lean
example : nth? [4, 5, 6, 7] 0 = some 4 := by rfl
example : nth? [[1], [2]] 1 = some [2] := by rfl
example : nth? [true] 2 = none := by rfl
```

::::::full
:::::exercise (rating := 1) (name := "head?_poly") (optional := true)
{ref "Lists"}[지난 장]에 나온 `head?` 함수의 다형적 버전의 정의를 완성하세요. 아래의 단위 테스트를 통과하는지 꼭 확인하세요.

```lean
def head? {α : Type} (l : List α) : Option α := solution!(
  match l with
  | [] => none
  | x :: _ => some x)

theorem head?_nil {α : Type} : head? ([] : List α) = none := solution!(by rfl)

theorem head?_cons {α : Type} {head : α} {tail : List α} : head? (head :: tail) = some head :=
  solution!(by rfl)
```


```lean
theorem test_head?1 : head? [1, 2] = some 1 := solution!(by rfl)

theorem test_head?2 : head? [[1], [2]] = some [1] := solution!(by rfl)
```

:::::
::::::

# 데이터로서의 함수

::::full
대부분의 현대 프로그래밍 언어, 특히 OCaml, Haskell, Racket, Scala, Clojure 등 다른 "함수형" 언어들과 마찬가지로 Lean도 함수를 일급 시민으로 다룹니다. 즉 함수를 다른 함수에 인자로 넘기거나, 결과로 반환하거나, 자료 구조에 저장하는 등의 일을 할 수 있습니다.
::::

## 고차 함수

::::full
다른 함수를 다루는 함수를 흔히 _고차_ 함수라고 부릅니다. 다음은 간단한 예입니다.
::::

::::terse
Functions that take other functions as arguments or return them
as results are called higher-order functions.
::::

```lean
def doIt3Times {α : Type} (f : α → α) (x : α) : α :=
  f (f (f x))
```

::::full
여기서 인자 `f`는 그 자체로 ({lean}`α`에서 {lean}`α`로 가는) 함수입니다. {name}`doIt3Times`의 본문은 `f`를 어떤 값 `x`에 세 번 적용합니다.
::::

```lean (name := doIt3Times)
#check doIt3Times

example : doIt3Times Nat.minusTwo 9 = 3 := by rfl

example : doIt3Times not true = false := by rfl
```

```leanOutput doIt3Times
doIt3Times {α : Type} (f : α → α) (x : α) : α
```

## 필터

:::instructors
We've tried to be careful with terminology in the rest
of the notes: "(boolean) predicate" for boolean functions and
"property" for propositions indexed by one parameter.
:::

::::full
다음은 좀 더 유용한 고차 함수입니다. 이 함수는 {lean}`α`의 리스트와 {lean}`α`에 대한 _술어_({lean}`α`에서 {name}`Bool`로 가는 함수)를 받아서, 리스트를 "걸러" 술어가 {name}`true`를 반환하는 원소만 담은 새 리스트를 내놓습니다.
::::

::::terse
A _higher-order function_ can take another function as an
argument. For example, `filter` takes a test and a list.
::::

```lean
def filter {α : Type} (test : α → Bool) (l : List α) : List α :=
  match l with
  | [] => []
  | x :: l' =>
    bif test x then x :: filter test l'
    else filter test l'
```

::::full
예를 들어 {name}`filter`를 술어 {name}`Nat.even`과 숫자 리스트에 적용하면 짝수인 원소만 담은 리스트를 반환합니다.
::::

```lean
example : filter Nat.even [1, 2, 3, 4] = [2, 4] := by rfl
```

:::slidebreak
:::

다음은 {name}`filter`의 예와 성질을 몇 가지 더 보여 줍니다.

```lean
def isLength1 {α : Type} (l : List α) : Bool :=
  l.length == 1

example : filter isLength1
    [[1, 2], [3], [4], [5, 6, 7], [], [8]]
  = [[3], [4], [8]] := by rfl

theorem filter_nil {α : Type} {test : α → Bool} :
  filter test [] = [] := by rfl

theorem filter_cons_of_pos {α : Type} {test : α → Bool} {x : α}
    {l : List α} (h : test x = true) :
    filter test (x :: l) = x :: filter test l := by
  rw [filter, h, Bool.cond_true]

theorem filter_cons_of_neg {α : Type} {test : α → Bool} {x : α}
    {l : List α} (h : test x = false) :
    filter test (x :: l) = filter test l := by
   rw [filter, h, Bool.cond_false]
```

::::full
{name}`filter_cons_of_pos`와 {name}`filter_cons_of_neg`에는 `x`나 `l`처럼, `α`와 달리 타입이 {lean}`Type`이 아닌 암묵적 매개변수가 있다는 것을 눈치챘을지도 모르겠습니다. 알고 보면 Lean에서는 타입이 {lean}`Type`인 매개변수뿐 아니라 _어떤_ 매개변수든 암묵적으로 만들 수 있습니다. {tactic}`rw`에 쓰일 법한 보조정리에서, 문맥으로부터 값을 추론할 수 있는 매개변수를 암묵적으로 두는 것은 Lean의 표준 관례입니다.

예를 들어 정리 {name}`filter_cons_of_pos`를 사용해 `filter Nat.even (3 :: rest)`를 재작성한다고 해 봅시다. 이 식을 정리의 좌변 `filter test (x :: l)`과 맞춰 보면 `test = Nat.even`, `x = 3`, `l = rest`, 그리고 {lean}`α = Nat`임이 정해집니다. 인자 `α`, `test`, `x`, `l`이 암묵적이 _아니라면_ 증명에 `rewrite [filter_cons_of_pos Nat Nat.even 3 rest]`라고 써야 할 것입니다. 하지만 이 인자들은 암묵적이므로, 정리를 적용할 때 Lean이 타입이 {lean}`Type`인 암묵적 매개변수에서와 마찬가지로 각 인자 자리에 구멍 `_`를 자동으로 끼워 넣어 문맥에서 추론되게 합니다. 그래서 대신 `rewrite [filter_cons_of_pos]`라고 쓸 수 있습니다.

`h : test x`는 암묵적이 아니라 명시적이라는 점에 유의하세요. 이 인자는 단일화로 풀 수 없기 때문입니다. 즉 Lean은 그런 식으로 `Nat.even 3 = true`를 증명할 수 없습니다. 이것은 일반적인 증명 의무입니다.

앞으로는 이 Lean 표준 관례를 따르겠습니다.
::::

::::terse
Note that `x` and `l` are implicit too, following a general convention: any
argument an equation's shape determines when applied is made implicit, so using {tactic}`rw`
lemmas requires no extra `_` arguments.
::::

:::slidebreak
:::

:::dev PotentialImprovement
This material would sink in better if it were made clearer
why map and filter and such were useful in the real world. Talk
about map/reduce, collection-oriented programming, etc. Esp in the
terse version.
:::

::::terse
The {name}`filter` function (especially when combined with some
other functions we'll see later) enables a powerful
_wholemeal_ (or _collection-oriented_) programming style.
::::

::::full
{name}`filter`를 사용하면 {ref "Lists"}[Lists] 장의 `countOddMembers` 함수를 간결하게 다시 쓸 수 있습니다.
::::

```lean
def countOddMembers (l : List Nat) : Nat := (filter Nat.odd l).length

example : countOddMembers [1, 0, 3, 1, 4, 5] = 4 := by rfl
example : countOddMembers [0, 2, 4] = 0 := by rfl
example : countOddMembers [] = 0 := by rfl
```

## 익명 함수

::::full
바로 위의 예에서 {name}`filter`에 인자로 넘기려는 목적 하나 때문에 {name}`isLength1`이라는 함수를 정의하고 이름까지 붙여야 했던 것은 좀 아쉽다고 할 만합니다. 아마 다시는 쓸 일이 없을 함수니까요. 실제로 고차 함수를 사용하다 보면 다시는 쓰지 않을 "일회용" 함수를 인자로 넘기고 싶을 때가 _자주_ 있는데, 그런 함수마다 일일이 이름을 붙여야 한다면 번거로울 것입니다.

다행히 더 좋은 방법이 있습니다. 함수를 최상위 수준에서 선언하거나 이름을 붙이지 않고도 "그 자리에서" 만들 수 있습니다. Lean은 익명 함수를 위한 구문을 두 가지 제공합니다.

- `fun n => n * n` — 전통적인 람다 구문
- `(· * ·)` — `·` 기호로 인자 자리를 표시하는 "구멍 있는 항" 구문
::::

::::terse
Functions can be constructed "on the fly" without giving
them names.
::::

```lean
example : doIt3Times (fun n => n * n) 2 = 256 := by rfl
```

::::full
식 `fun n => n * n`은 "숫자 `n`이 주어지면 `n * n`을 내놓는 함수"라고 읽을 수 있습니다.

Lean은 인자의 자리표시자로 `·` 기호를 쓰는 더 짧은 표기법도 지원합니다.
::::

::::terse
Lean also provides the shorter `·` notation for anonymous
functions.
::::

```lean
example : doIt3Times (· + 1) 0 = 3 := by rfl
```

::::full
다음은 앞의 {name}`filter` 예를 익명 함수를 사용하도록 다시 쓴 것입니다.
::::

```lean
example : filter (fun l => l.length == 1)
    [[1, 2], [3], [4], [5, 6, 7], [], [8]]
  = [[3], [4], [8]] := by rfl

example : filter (·.length == 1)
    [[1, 2], [3], [4], [5, 6, 7], [], [8]]
  = [[3], [4], [8]] := by rfl
```

::::::full
:::::exercise (rating := 2) (name := "filter_even_gt7")
(재귀적인 `def` 대신) {name}`filter`를 사용해서, 자연수 리스트를 입력으로 받아 짝수이면서 {lean}`7`보다 큰 수만 담은 리스트를 반환하는 Lean 함수 `filterEvenGt7`을 작성하세요.

```lean
def filterEvenGt7 (l : List Nat) : List Nat := solution!(
  filter (fun n => n.even && n > 7) l)

theorem test_filterEvenGt7_1 : filterEvenGt7 [1, 2, 6, 9, 10, 3, 12, 8] = [10, 12, 8] := solution!(by rfl)

theorem test_filterEvenGt7_2 : filterEvenGt7 [5, 2, 6, 19, 129] = [] := solution!(by rfl)
```

:::autogradedHole filterEvenGt7
:::

:::gradeTheorem 1 test_filterEvenGt7_1 test_filterEvenGt7_2
:::
:::::

:::::exercise (rating := 3) (name := "partition")
{name}`filter`를 사용해서 Lean 함수 `partition`을 작성하세요. 이 함수는 타입 {lean}`α`, 타입이 {lean}`α → Bool`인 술어, 그리고 {lean}`List α`를 받아서 리스트의 쌍을 반환해야 합니다. 쌍의 첫 번째 원소는 원래 리스트에서 테스트를 만족하는 원소들로 이루어진 부분 리스트이고, 두 번째 원소는 테스트를 통과하지 못한 원소들로 이루어진 부분 리스트입니다. 두 부분 리스트에서 원소의 순서는 원래 리스트에서의 순서와 같아야 합니다.

```lean
def partition {α : Type} (test : α → Bool) (l : List α) : List α × List α := solution!(
  (filter test l, filter (!test ·) l))

theorem test_partition1 : partition (· % 2 != 0) [1, 2, 3, 4, 5] = ([1, 3, 5], [2, 4]) := solution!(by rfl)
theorem test_partition2 : partition (fun _ => false) [5, 9, 0] = ([], [5, 9, 0]) := solution!(by rfl)
```

:::autogradedHole partition
:::

:::gradeTheorem "1.5" test_partition1 test_partition2
:::
:::::

::::::

## 맵

::::full
또 하나의 편리한 고차 함수로 `map`이 있습니다.
::::

```lean
def map {α β : Type} (f : α → β) (l : List α) : List β :=
  match l with
  | [] => []
  | head :: tail => f head :: map f tail
```

::::full
이 함수는 함수 `f`와 리스트 `l = [n1, n2, n3, ...]`를 받아서, `l`의 각 원소에 차례로 `f`를 적용한 리스트 `[f n1, f n2, f n3, ...]`를 반환합니다. 예를 들면 다음과 같습니다.
::::

```lean
example : map (· + 3) [2, 0, 2] = [5, 3, 5] := by rfl
```

::::full
{name}`map`은 {lean}`α`와 {lean}`β`라는 _두_ 개의 타입 인자를 받으므로 입력 리스트와 출력 리스트의 원소 타입이 같을 필요가 없습니다. 따라서 숫자 리스트와 숫자에서 불리언으로 가는 함수에 적용해서 불리언 리스트를 얻을 수도 있습니다.
::::

```lean
example : map Nat.odd [2, 1, 2, 5] = [false, true, false, true] := by rfl
```

::::full
심지어 숫자 리스트와 숫자에서 불리언 _리스트_로 가는 함수에 적용해서 불리언 _리스트의 리스트_를 얻을 수도 있습니다.
::::

```lean
example : map (fun n => [n.even, n.odd]) [2, 1, 2, 5]
  = [[true, false], [false, true], [true, false], [false, true]] := by rfl
```

::::quiz
{name}`map`의 정의를 떠올려 봅시다.

```recall
def map {α β : Type} (f : α → β) (l : List α) : List β :=
  match l with
  | [] => []
  | head :: tail => f head :: map f tail
```

`@map`의 타입은 무엇일까요?

(A) {lean}`{α β : Type} → α → β → List α → List β`

(B) {lean}`α → β → List α → List β`

(C) {lean}`{α β : Type} → (α → β) → List α → List β`

(D) {lean}`{α : Type} → (α → α) → List α → List α`
::::

:::slidebreak
:::

늘 그랬듯이 {name}`map`에 대해서도 다음과 같은 단순화 규칙을 정의합니다.

```lean
theorem map_nil {α : Type} {β : Type} {f : α → β} : map f [] = [] := by rfl

theorem map_cons {α : Type} {β : Type} {f : α → β} {x : α} {l : List α} :
    map f (x :: l) = f x :: map f l := by rfl
```

::::::full
:::::exercise (rating := 3) (name := "map_rev")
{name}`map`과 {name}`List.rev`가 교환 가능함을 보이세요. (힌트: 보조정리를 따로 정의해야 할 수도 있습니다.)

```lean
-- SOLUTION
theorem map_append {α β : Type} {f : α → β} {l l' : List α} :
    map f (l ++ l') = map f l ++ map f l' := by
  induction l with
  | nil => rw [map_nil, List.nil_append, List.nil_append]
  | cons _ _ ih => rw [List.cons_append, map_cons, map_cons, ih, List.cons_append]
-- END SOLUTION

theorem map_rev {α : Type} {β : Type} {f : α → β} {l : List α} :
    map f l.rev = (map f l).rev := by
  solution!
    induction l
    case nil =>
     rw [rev_nil, map_nil, rev_nil]
    case cons _ _ ih =>
     rw [rev_cons, map_cons, map_append, rev_cons, ih, map_cons, map_nil]
```

:::gradeTheorem 3 map_rev
:::
:::::

:::::exercise (rating := 2) (name := "flat_map")
함수 {name}`map`은 타입이 {lean}`α → β`인 함수를 사용해서 {lean}`List α`를 {lean}`List β`로 대응시킵니다. 이와 비슷하게, 타입이 {lean}`α → List β`인 함수 `f`를 사용해서 {lean}`List α`를 {lean}`List β`로 대응시키는 함수 `flatMap`을 정의할 수 있습니다. 여러분의 정의는 다음과 같이 `f`의 결과들을 '평탄화'하는 방식으로 동작해야 합니다.

```display
flatMap (fun n => [n, n + 1, n + 2]) [1, 5, 10]
  = [1, 2, 3, 5, 6, 7, 10, 11, 12]
```

```lean
def flatMap {α β : Type} (f : α → List β) (l : List α) : List β := solution!(
  match l with
  | [] => []
  | h :: t => f h ++ flatMap f t)

theorem test_flatMap : flatMap (fun n => [n, n, n]) [1, 5, 4]
  = [1, 1, 1, 5, 5, 5, 4, 4, 4] := solution!(by rfl)
```

:::autogradedHole flatMap
:::

:::gradeTheorem 2 test_flatMap
:::
:::::

```lean
theorem flatMap_nil {α : Type} {β : Type} (f : α → List β) : flatMap f [] = [] :=
   solution!(by rfl)

theorem flatMap_cons {α : Type} {β : Type} (f : α → List β) h t :
   flatMap f (h :: t) = f h ++ flatMap f t := solution!(by rfl)
```
::::::

{name}`map`이 의미가 있는 귀납 타입은 리스트만이 아닙니다. 다음은 {name}`Option` 타입을 위한 {name}`map`입니다.

```lean
def optionMap {α : Type} {β : Type} (f : α → β) (x? : Option α) : Option β :=
  match x? with
  | none => none
  | some x => some (f x)
```

::::::full
:::::exercise (rating := 2) (name := "implicit_args") (optional := true)
{name}`filter`와 {name}`map`의 정의와 사용 예에서는 여러 곳에서 암묵적 인자를 사용합니다. 암묵적 인자를 감싼 중괄호를 명시적인 소괄호로 바꾸고, 필요한 곳에 명시적인 타입 매개변수를 채워 넣은 다음, Lean으로 제대로 했는지 확인해 보세요. (이 연습문제는 제출하지 않습니다. 나중에 버려도 되는 이 파일의 _사본_에서 하는 것이 아마 가장 쉬울 것입니다.)
:::::

::::::

## 폴드

::::full
이보다 더 강력한 고차 함수로 `fold`가 있습니다. 이 함수는 Google의 map/reduce 분산 프로그래밍 프레임워크의 핵심에 있는 "reduce" 연산에 영감을 준 함수입니다.
::::

```lean
def fold {α : Type} {β : Type} (f : α → β → β) (l : List α) (b : β) : β :=
  match l with
  | [] => b
  | a :: l => f a (fold f l b)
```

::::terse
This is the "reduce" in map/reduce...
::::

:::slidebreak
:::

::::full
직관적으로 말하면 {name}`fold` 연산은 주어진 리스트의 원소들 사이사이에 주어진 이항 연산자 `f`를 끼워 넣는 동작을 합니다. 예를 들어 `fold (· + ·) [1, 2, 3, 4]`는 직관적으로 `1 + 2 + 3 + 4`를 뜻합니다. 이를 정확하게 만들려면 처음에 `f`의 두 번째 입력으로 쓰일 "시작 원소"도 필요합니다. 그래서 예를 들어

```display
fold (· + ·) [1, 2, 3, 4] 0
```

은 다음을 내놓습니다.

```display
1 + (2 + (3 + (4 + 0))).
```
::::

```lean
example : fold (· && ·) [true, true, false, true] true = false := by rfl

example : fold (· * ·) [1, 2, 3, 4] 1 = 24 := by rfl

example : fold (· ++ ·) [[1], [], [2, 3], [4]] [] = [1, 2, 3, 4] := by rfl

example : fold (fun l n => l.length + n) [[1], [], [2, 3, 2], [4]] 0 = 5 := by rfl

theorem fold_nil {α β : Type} {f : α → β → β} {b : β} :
  fold f [] b = b := by rfl

theorem fold_cons {α β : Type} {f : α → β → β} {a : α} {l : List α} {b : β} :
  fold f (a :: l) b = f a (fold f l b) := by rfl
```

::::quiz
`fold`의 정의를 다시 보면 다음과 같습니다.

```recall
def fold {α β : Type} (f : α → β → β) (l : List α) (b : β) : β :=
  match l with
  | [] => b
  | a :: l => f a (fold f l b)
```

`@fold`의 타입은 무엇일까요?

(A) `{α β : Type} → (α → β → β) → List α → β → β`

(B) `α → β → (α → β → β) → List α → β → β`

(C) `{α β : Type} → α → β → β → List α → β → β`

(D) `α → β → α → β → β → List α → β → β`

:::quizSolution
(A)
:::
::::

::::quiz
`fold (· + ·) [1, 2, 3, 4] 0`을 단순화하면 무엇이 될까요?

(A) `[1, 2, 3, 4]`

(B) `0`

(C) `10`

(D) `[3, 7, 0]`

:::quizSolution
(C)
:::
::::

::::::full
:::::exercise (rating := 1) (name := "fold_types_different") (optional := true) (manual := true)
{name}`fold`의 타입이 {lean}`α`와 {lean}`β`라는 _두_ 타입 변수로 매개변수화되어 있고, 매개변수 `f`는 {lean}`α`와 {lean}`β`를 받아 {lean}`β`를 반환하는 이항 연산자라는 점을 눈여겨보세요. 위의 예들에서 {lean}`α`와 {lean}`β`가 서로 달라서 유용한 경우를 하나 볼 수 있습니다. 다른 경우도 생각해 볼 수 있나요?

:::quizSolution
여러 가지가 있습니다. 예를 들어 {name}`fold`를 사용해 불리언 리스트에서 {name}`true`인 원소의 개수를 셀 수 있습니다. 이때 {lean}`α`는 {name}`Bool`이고 {lean}`β`는 {name}`Nat`입니다.
:::
:::::

::::::

## 함수를 만드는 함수

::::full
지금까지 이야기한 고차 함수들은 대부분 함수를 인자로 받는 것이었습니다. 이번에는 다른 함수의 결과로 함수를 _반환하는_ 예를 몇 가지 살펴봅시다. 먼저 다음 함수는 (어떤 타입 {lean}`α`에 속하는) 값 `x`를 받아서, {name}`Nat`에서 {lean}`α`로 가는 함수를 반환합니다. 반환된 함수는 호출될 때마다 {name}`Nat` 인자를 무시하고 {lean}`x`를 내놓습니다.
::::

::::terse
Here are two functions that _return_ functions as results.
::::

```lean
def constFun {α : Type} (x : α) : Nat → α :=
  fun _ => x

def fTrue := constFun true

example : fTrue 0 = true := by rfl

example : constFun 5 99 = 5 := by rfl
```

::::full
사실 앞에서 이미 본 여러 인자를 받는 함수들도 함수를 데이터로 넘기는 예입니다. 왜 그런지 알아보기 위해 덧셈의 타입을 떠올려 봅시다.
::::

:::slidebreak
:::

::::terse
A two-argument function in Lean is actually a function that
returns a function!
::::

```lean (name := add)
#check Nat.add
```

```leanOutput add
Nat.add : Nat → Nat → Nat
```

```lean (name := plus3)
def plus3 := Nat.add 3
#check plus3

example : plus3 4 = 7 := by rfl
example : doIt3Times plus3 0 = 9 := by rfl
example : doIt3Times (Nat.add 3) 0 = 9 := by rfl
```

```leanOutput plus3
plus3 : Nat → Nat
```

마찬가지로 다음과 같이 쓸 수 있습니다.

```lean (name := fold_plus)
def fold_plus : List Nat → Nat → Nat :=
  fold (· + ·)

#check fold_plus
```

```leanOutput fold_plus
fold_plus : List Nat → Nat → Nat
```

::::full
여기서 일어나는 일을 _부분 적용_(partial application)이라고 합니다. Lean에서 타입 생성자 `→`는 오른쪽 결합적입니다. 즉 {lean}`α → β → γ` 같은 함수 타입은 {lean}`α → (β → γ)`처럼, 다시 말해 "{lean}`α`에서 '{lean}`β`에서 {lean}`γ`로 가는 함수'로 가는 함수"로 파싱됩니다.

{name}`fold`는 인자 세 개를 받는 함수가 아니라, 인자 하나를 받아 다음과 같이 동작하는 함수라고 생각할 수 있습니다.

1. 타입이 {lean}`α → β → β`인 인자 `f`를 받습니다.
2. `f`를 "기억하는", 타입이 {lean}`List α → β → β`인 함수를 반환합니다.

`fold (· + ·)`라고 쓰면 {name}`fold`에 첫 번째 인자 `(· + ·)`를 넘기고, 그 대가로 어떤 숫자 리스트든 원소들을 모두 더할 수 있는 특수화된 함수를 돌려받습니다. 이 새 함수는 여전히 두 개의 인자, 즉 리스트와 시작 값을 더 기다립니다.
::::

# 추가 연습문제

:::suppressPreviousHeaderWhenTerse
:::

::::::full

:::::exercise (rating := 2) (name := "fold_length")
리스트에 대한 흔한 함수 중 상당수는 {name}`fold`를 써서 구현할 수 있습니다. 예를 들어 다음은 {name}`List.length`를 다르게 정의한 것입니다.

```lean
def foldLength {α : Type} (l : List α) : Nat :=
  fold (fun _ n => n + 1) l 0

example : foldLength [4, 7, 0] = 3 := by rfl
```

{name}`foldLength`의 정확성을 증명하세요.

힌트: `rw [foldLength, fold]`로 정의를 펼치면 도움이 될 수 있습니다.

```lean
theorem fold_length_correct {α : Type} {l : List α} :
    foldLength l = l.length := by
  solution!
    induction l with
    | nil =>
      rw [foldLength, fold_nil, List.length_nil]
    | cons _ _ ih =>
      rw [foldLength] at *
      rw [List.length_cons, fold_cons, ih]
```

:::gradeTheorem 2 fold_length_correct
:::
:::::

:::::exercise (rating := 3) (name := "fold_map") (manual := true)
{name}`map`도 {name}`fold`를 써서 정의할 수 있습니다. 아래의 `foldMap`을 완성하세요.

```lean
def foldMap {α β : Type} (f : α → β) (l : List α) : List β := solution!(
  fold (fun x l' => f x :: l') l [])
```

:::dev "Niklas Halonen (xhalo32)"
Even though `foldMap` is not autograded, we mark it as a hole just in case in the future something depended on it.
:::

:::autogradedHole foldMap
:::

{lean}`foldMap`이 올바르다는 정리 `fold_map_correct`를 작성하고 Lean에서 증명하세요.

```lean
-- SOLUTION
theorem fold_map_correct {α : Type} {β : Type} {f : α → β} {l : List α} :
    foldMap f l = map f l := by
  induction l with
  | nil =>
    rw [foldMap, fold_nil, map_nil]
  | cons _ _ ih =>
    rw [foldMap] at *
    rw [fold_cons, map_cons, ih]
-- END SOLUTION
```

:::grade
`GRADE_MANUAL 3: fold_map`
:::
:::::

:::::exercise (rating := 2) (name := "currying") (level := Advanced)
타입 {lean}`α → β → γ`는 두 인자, 즉 타입이 {lean}`α`인 인자 하나와 타입이 {lean}`β`인 인자 하나를 받아서 타입이 {lean}`γ`인 출력을 반환하는 함수를 나타낸다고 읽을 수 있습니다. 부분 적용에 대한 논의에서 보았듯이, 이 타입에 괄호를 모두 쳐서 쓰면 {lean}`α → (β → γ)`가 됩니다. 즉 `f : α → β → γ`가 있을 때 `f`에 타입이 {lean}`α`인 입력을 주면, 타입이 {lean}`β → γ`인 함수를 출력으로 돌려줍니다. 그다음 그 함수에 타입이 {lean}`β`인 입력을 주면 타입이 {lean}`γ`인 출력을 반환합니다. 다시 말해 Lean의 모든 함수는 입력을 하나만 받지만, 어떤 함수는 출력으로 함수를 반환합니다. 앞에서 {name}`plus3`의 예로 본 것처럼, 바로 이 점 덕분에 부분 적용이 가능합니다.

반면 타입이 {lean}`α × β → γ`인 함수(괄호를 모두 쳐서 쓰면 `(α × β) → γ`)는 단 하나의 입력으로 쌍을 요구합니다. 두 인자를 한꺼번에 주어야 하므로 부분 적용을 할 수 없습니다.

함수를 이 두 타입 사이에서 변환할 수 있습니다. {lean}`α × β → γ`에서 {lean}`α → β → γ`로 변환하는 것을 논리학자 Haskell Curry의 이름을 따서 _커링_(currying)이라고 부릅니다. {lean}`α → β → γ`에서 {lean}`α × β → γ`로 변환하는 것은 _언커링_(uncurrying)이라고 부릅니다.

커링은 다음과 같이 정의할 수 있습니다.

```lean
def prodCurry {α β γ : Type} (f : α × β → γ) (x : α) (y : β) : γ := f (x, y)
```

연습문제로 그 역인 `prodUncurry`를 정의하세요. 그런 다음 아래의 정리들을 증명해서 두 함수가 정말로 서로의 역임을 보이세요.

```lean
def prodUncurry {α β γ : Type} (f : α → β → γ) (p : α × β) : γ := solution!(
  f p.fst p.snd)
```

:::autogradedHole prodUncurry
:::

커링이 유용하다는 것을 보여 주는 (사소한) 예로, 커링을 사용하면 앞에서 본 예 하나를 더 짧게 쓸 수 있습니다.

```lean
example : map (Nat.add 3) [2, 0, 2] = [5, 3, 5] := by rfl
```

사고 연습문제: 다음 명령들의 출력을 보기 전에 {name}`prodCurry`와 {name}`prodUncurry`의 타입을 계산할 수 있나요?

```lean (name := c_uc)
#check @prodCurry
#check @prodUncurry
```

```leanOutput c_uc
@prodCurry : {α β γ : Type} → (α × β → γ) → α → β → γ
```

```leanOutput c_uc
@prodUncurry : {α β γ : Type} → (α → β → γ) → α × β → γ
```

```lean
theorem uncurry_curry {α β γ : Type} {x : α} {y : β} {f : α → β → γ} :
    prodCurry (prodUncurry f) x y = f x y := by
  solution!
    rfl

theorem curry_uncurry {α β γ : Type} {p : α × β} {f : α × β → γ} :
    prodUncurry (prodCurry f) p = f p := by
  solution!
    rfl
```

:::gradeTheorem 1 uncurry_curry curry_uncurry
:::
:::::

:::::exercise (rating := 2) (name := "nth_error_informal") (level := Advanced) (optional := true) (manual := true)
{name}`nth?` 함수의 정의를 떠올려 봅시다.

```recall
def nth? {α : Type} (l : List α) (n : Nat) : Option α :=
  match l with
  | [] => none
  | x :: l' => match n with
    | 0 => some x
    | n' + 1 => nth? l' n'
```

다음 정리에 대한 꼼꼼한 비형식적 증명을 작성하세요.

```display
∀ (l : List α) (n : Nat), l.length = n → nth? l n = none
```

귀납 가설을 반드시 _명시적으로_ 밝히세요.

:::solution
Theorem: For all types `α`, lists `l`, and natural numbers `n`,
if `l.length = n` then `nth? l n = none`.

Proof: By induction on `l`. There are two cases to consider:

- If `l = []`, we must show `nth? [] n = none`. This follows
  immediately from the definition of `nth?`.

- Otherwise, `l = x :: l'` for some `x` and `l'`, and the
  induction hypothesis tells us that
  `l'.length = n' → nth? l' n' = none`, for any `n'`.

  Let `n` be the length of `l`. We must show that
  `nth? (x :: l') n = none`.

  But we know that `n = l.length = (x :: l').length = l'.length + 1`.
  So it's enough to show `nth? l' l'.length = none`, which
  follows directly from the induction hypothesis, picking `l'.length`
  for `n'`.
:::

:::grade
`GRADE_MANUAL 2: informal_proof`
:::
:::::

::::::

## 처치 수 (고급)

:::suppressPreviousHeaderWhenTerse
:::

::::::full
다음 연습문제들에서는 자연수를 정의하는 또 다른 방법인 _처치 수_(Church numeral)를 살펴봅니다. 처치 수라는 이름은 이를 고안한 수학자 Alonzo Church의 이름을 딴 것입니다. 자연수 `n`은 함수 `f`를 매개변수로 받아서 `f`를 `n`번 반복한 것을 반환하는 함수로 표현할 수 있습니다.

```lean
namespace Church

def CNat := ∀ (α : Type), (α → α) → α → α
```

이 표기법으로 숫자 몇 개를 어떻게 쓰는지 살펴봅시다. 함수를 한 번 반복하는 것은 그냥 그 함수를 적용하는 것과 같아야 합니다. 따라서 다음과 같습니다.

```lean
def one : CNat :=
  fun (α : Type) (f : α → α) (x : α) => f x
```

마찬가지로 `two`는 인자에 `f`를 두 번 적용해야 합니다.

```lean
def two : CNat :=
  fun (α : Type) (f : α → α) (x : α) => f (f x)
```

`zero`를 정의하는 것은 조금 까다롭습니다. "함수를 0번 적용"하려면 어떻게 해야 할까요? 답은 사실 간단합니다. 인자를 손대지 않고 그대로 반환하면 됩니다.

```lean
def zero : CNat :=
  fun (α : Type) (_ : α → α) (x : α) => x
```

더 일반적으로 말하면, 숫자 `n`은 `f`가 `n`번 나오는 `fun α f x => f (f ... (f x) ...)`로 쓸 수 있습니다. 이를 비형식적으로 `fun α f x => f^n x`라고 적기로 하고, `f^0 x`는 그냥 `x`라고 약속합시다. 앞에서 정의한 {name}`doIt3Times` 함수가 사실은 3의 처치 표현일 뿐이라는 점에 주목하세요.

```lean
def three : CNat := @doIt3Times
```

그러므로 `n α f x`는 "그것을 `n`번 하라"를 나타냅니다. 여기서 `n`은 처치 수이고, "그것"은 `x`에서 시작해 `f`를 적용하는 것을 뜻합니다.

처치 표현을 다르게 생각해 보면, 함수 `f`는 {lean}`α`에서의 후자(successor) 연산을 나타내고 값 `x`는 {lean}`α`의 영 원소를 나타낸다고 볼 수 있습니다. 이를 더 분명히 하기 위해 그런 이름으로 다시 쓸 수도 있습니다.

```lean
def zero' : CNat :=
  fun (α : Type) (_ : α → α) (zero : α) => zero
def one' : CNat :=
  fun (α : Type) (succ : α → α) (zero : α) => succ zero
def two' : CNat :=
  fun (α : Type) (succ : α → α) (zero : α) => succ (succ zero)
```

`Nat.succ`을 `succ` 자리에, `0`을 `zero` 자리에 넘기면 그 결과로 페아노 자연수까지 얻을 수 있습니다.

```lean
example : zero Nat Nat.succ 0 = 0 := by rfl
example : one  Nat Nat.succ 0 = 1 := by rfl
example : two  Nat Nat.succ 0 = 2 := by rfl
```

처치 수가 시사하는 아주 흥미로운 점 하나는, 엄밀히 말해 함수형 프로그래밍 언어에 자연수가 내장되어 있을 필요도, 심지어 귀납 데이터 타입으로 정의할 수 있을 필요도 없다는 것입니다. (효율적이지는 않더라도) 순전히 함수만으로 자연수를 표현할 수 있습니다.

물론 숫자를 "표현"하는 것만으로는 충분하지 않습니다. 그 표현으로 산술 연산도 할 수 있어야 합니다. 다음 함수들의 정의를 완성해서 실제로 그럴 수 있음을 보이세요. 대응하는 단위 테스트를 `rfl`로 증명해서 통과하는지 확인하세요.

:::::exercise (rating := 2) (name := "church_scc") (level := Advanced)
처치 수의 후자를 계산하는 함수를 정의하세요. 처치 수 `n`이 주어졌을 때, 그 후자 `scc n`은 자신의 함수 인자를 `n`보다 한 번 더 반복해야 합니다. 즉 입력으로 `fun X f x => f^n x`가 주어지면 `scc`는 출력으로 `fun X f x => f^(n+1) x`를 내놓아야 합니다. 다시 말해 그것을 `n`번 한 다음 한 번 더 하는 것입니다.

```lean
def scc (n : CNat) : CNat := solution!(
  fun (α : Type) (f : α → α) (x : α) => f (n α f x))

example : scc zero = one := solution!(by rfl)
theorem scc_2 : scc one = two := solution!(by rfl)
theorem scc_3 : scc two = three := solution!(by rfl)
```

:::autogradedHole scc
:::

:::gradeTheorem 1 scc_2 scc_3
:::
:::::

:::::exercise (rating := 3) (name := "church_plus") (level := Advanced)
두 처치 수의 덧셈을 계산하는 함수를 정의하세요. 입력으로 `fun X f x => f^n x`와 `fun X f x => f^m x`가 주어지면 `plus`는 출력으로 `fun X f x => f^(n + m) x`를 내놓아야 합니다. 다시 말해 그것을 `n`번 한 다음 `m`번 더 하는 것입니다.

힌트: 처치 수에 넘기는 "영" 인자가 꼭 `x`일 필요는 없습니다.

```lean
def plus (n m : CNat) : CNat := solution!(
  fun (α : Type) (f : α → α) (x : α) => n α f (m α f x))

theorem plus_1 : plus zero one = one := solution!(by rfl)
theorem plus_2 : plus two three = plus three two := solution!(by rfl)
theorem plus_3 : plus (plus two two) three = plus one (plus three three) := solution!(by rfl)
```

:::autogradedHole plus
:::

:::gradeTheorem 1 plus_1 plus_2 plus_3
:::
:::::

:::::exercise (rating := 3) (name := "church_mult") (level := Advanced)
두 처치 수의 곱셈을 계산하는 함수를 정의하세요.

힌트: 처치 수에 넘기는 "후자" 인자가 꼭 `f`일 필요는 없습니다.

주의: Lean에서는 처치 수에 타입 `α` 인자로 {name}`CNat` 자체를 넘길 수 없습니다. 그렇게 하면 {lean}`Type 1`과 {lean}`Type 2` 사이에서 "sort mismatch" 오류가 납니다. 지금 당장은 이것이 무슨 뜻인지 너무 신경 쓰지 않아도 되지만, 이것이 타입이 자기 자신을 포함하는 역설을 막기 위한 Lean의 방식이라는 것은 알아 두세요. 따라서 타입 인자는 바꾸지 말고 그대로 두세요.

```lean
def mult (n m : CNat) : CNat := solution!(
  fun (α : Type) (f : α → α) (x : α) => n α (m α f) x)


theorem mult_1 : mult one one = one := solution!(by rfl)
theorem mult_2 : mult zero (plus three three) = zero := solution!(by rfl)
theorem mult_3 : mult two three = plus three three := solution!(by rfl)
```

:::autogradedHole mult
:::

:::gradeTheorem 1 mult_1 mult_2 mult_3
:::
:::::

:::::exercise (rating := 3) (name := "church_exp") (level := Advanced)
거듭제곱:

두 처치 수의 거듭제곱을 계산하는 함수를 정의하세요.

힌트: 처치 수에 넘기는 타입 인자가 꼭 {lean}`α`일 필요는 없습니다. 알맞은 타입을 찾기가 까다로울 수 있습니다.

```lean
def exp (n m : CNat) : CNat := solution!(
  fun (α : Type) (f : α → α) (x : α) => m (α → α) (n α) f x)

theorem exp_1 : exp two two = plus two two := solution!(by rfl)
theorem exp_2 : exp three zero = one := solution!(by rfl)
theorem exp_3 : exp three two = plus (mult two (mult two two)) one := solution!(by rfl)
```

:::autogradedHole exp
:::

:::gradeTheorem 1 exp_1 exp_3 exp_2
:::
:::::

```lean
end Church
```
::::::

// Poly: 다형성과 고차 함수: 이 판의 몫. 본문은 /common/lf/poly.typ에 있고, 이 파일은 이 판의 레이블(ids),
// 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/lf/poly.typ": poly
#show: chapter

#let ids = (
  "Poly": <lf-Poly>,
  "다형성": <lf-Poly--1>,
  "다형적 리스트": <lf-Poly--1-1>,
  "타입 인자를 명시적으로 넘기기": <lf-Poly--1-1-2>,
  "연습문제": <lf-Poly--1-1-3>,
  "다형적 쌍": <lf-Poly--1-2>,
  "다형적 옵션": <lf-Poly--1-3>,
  "데이터로서의 함수": <lf-Poly--2>,
  "고차 함수": <lf-Poly--2-1>,
  "필터": <lf-Poly--2-2>,
  "익명 함수": <lf-Poly--2-3>,
  "맵": <lf-Poly--2-4>,
  "폴드": <lf-Poly--2-5>,
  "함수를 만드는 함수": <lf-Poly--2-6>,
  "추가 연습문제": <lf-Poly--3>,
  "처치 수 (고급)": <lf-Poly--3-1>,
  "Lists": <lf-Lists>,
)

#let tokens = (
  "length, app, rev": [`length`, `++`, `reverse`],
  "rev_length, app_assoc": [`length_reverse`, `append_assoc`],
  "(x,y)": (body: [`(x, y)`], batchim: false),
  "X×Y": (body: [`α × β`], batchim: false),
  "x": (body: [`x`], batchim: false),
  "X": (body: [`α`], batchim: true, rieul: true),
  "y": [`y`],
  "Y": (body: [`β`], batchim: true),
  "combine": [`zip`],
  "Check @combine": (body: [`#check @zip`], batchim: true),
  "nth_error": [`nth?`],
  "doit3times": [`doIt3Times`],
  "n": [`x`],
  "bool": (body: [`Bool`], batchim: false),
  "true": (body: [`true`], batchim: false),
  "filter": (body: [`filter`], batchim: false),
  "countoddmembers": [`countOddMembers`],
  "length_is_1": (body: [`isLength1`], batchim: true),
  "(fun n ⇒ n × n)": (body: [`fun n => n * n`], batchim: true),
  "n × n": (body: [`n * n`], batchim: true),
  "map": (body: [`map`], batchim: true),
  "X (2)": (body: [`α`], batchim: false),
  "Y (2)": (body: [`β`], batchim: false),
  "rev": (body: [`List.rev`], batchim: false),
  "X → Y": [`α → β`],
  "list X": (body: [`List α`], batchim: false),
  "list Y": (body: [`List β`], batchim: false),
  "X → list Y": [`α → List β`],
  "flat_map": (body: [`flatMap`], batchim: true),
  "option": [`Option`],
  "nat": [`Nat`],
  "fold": (body: [`fold`], batchim: false),
  "fold plus": (body: [`fold (· + ·)`], batchim: false),
  "plus": (body: [`(· + ·)`], batchim: false),
  "length": (body: [`List.length`], batchim: false),
  "X → Y → Z": (body: [`α → β → γ`], batchim: false),
  "Z": [`γ`],
  "X → (Y → Z)": (body: [`α → (β → γ)`], batchim: false),
  "f : X → Y → Z": (body: [`f : α → β → γ`], batchim: false),
  "Y → Z": [`β → γ`],
  "plus3": [`plus3`],
  "X × Y → Z": [`α × β → γ`],
  "(X × Y) → Z": [`(α × β) → γ`],
  "prod_uncurry": (body: [`prodUncurry`], batchim: false),
  "nth_error (2)": [`nth?`],
  "n X f x": (body: [`n α f x`], batchim: false),
  "S": (body: [`Nat.succ`], batchim: true),
  "O": (body: [`0`], batchim: true),
  "reflexivity": (body: [`rfl`], batchim: false),
  "fun X f x ⇒ f^n x": (body: [`fun X f x => f^n x`], batchim: false),
  "fun X f x ⇒ f^m x": (body: [`fun X f x => f^m x`], batchim: false),
  "fun X f x ⇒ f^(n + m) x": (body: [`fun X f x => f^(n + m) x`], batchim: false),
)

#let parts = (
  // Poly
  "Poly 1": ```
import LF.Induction
import LF.UsingLean
```,
  // 다형성
  "다형성 1": [
이 장에서는 함수형 프로그래밍의 기본 개념을 계속해서 다룹니다. 새로 등장하는 핵심 아이디어는 함수를 그 함수가 다루는 데이터의 타입에 대해 추상화하는 _다형성(polymorphism)_, 그리고 함수를 데이터로 다루는 _고차 함수(higher-order function)_입니다. 먼저 다형성부터 살펴봅시다.
],
  // 다형적 리스트
  "boollist": [
지난 장에서는 숫자만 담는 리스트를 다루었습니다. 하지만 흥미로운 프로그램이라면 당연히 다른 타입의 원소를 담는 리스트, 예를 들어 불리언의 리스트나 리스트의 리스트 같은 것도 다룰 수 있어야 합니다. 이런 리스트마다 새로운 귀납 데이터 타입을 하나씩 정의하는 방법도 _있기는_ 합니다. 예를 들면 이렇게요\...

```lean
inductive BoolList : Type where
  | nil
  | cons (b : Bool) (l : BoolList)
```
],
  "list": [
이런 반복을 피하려면 원소의 타입 자체를 정의의 _인자_로 만들면 됩니다. Lean에서는 이런 정의를 _다형적_이라고 부릅니다. 다음은 다형적 리스트 타입입니다.

```lean
inductive MyList (α : Type) : Type where
  | nil : MyList α
  | cons (x : α) (l : MyList α) : MyList α
```

이 정의는 #link(<lf-Lists>)[Lists] 장의 `Natlist` 정의와 똑같은데, 다만 첫 줄의 머리 부분에 타입 매개변수 `α`가 추가되었고, `cons` 생성자의 `Nat` 인자가 이 임의의 타입 `α`로 바뀌었으며, 생성자 타입에 나오던 `Natlist`가 `MyList α`로 바뀌었다는 점만 다릅니다. 이제 전용 타입인 `NatList`를 따로 만드는 대신 `MyList Nat`이라고 쓰면 됩니다.

그렇다면 `MyList` 자체는 어떤 종류의 것일까요? _타입 생성자(type constructor)_, 즉 `Type`에서 `Type`으로 가는 함수라고 생각하면 이해하기 좋습니다. 어떤 특정한 타입 `α`에 대해, 타입 `MyList α`는 원소의 타입이 `α`인 리스트들을 귀납적으로 정의한 타입입니다.

```lean
#check (MyList)
```

#output(severity: "information", ```
MyList : Type → Type
```)

`MyList`의 정의에 있는 `α`는 자동으로 생성자 `nil`과 `cons`의 매개변수가 됩니다. 즉 이제 `nil`과 `cons`는 다형적 생성자입니다. Lean에서 이 타입 매개변수는 기본적으로 _암묵적(implicit)_입니다. 다시 말해 Lean이 문맥에서 이를 추론합니다. 예를 들어 `MyList.nil`은 빈 리스트이고, 원소의 타입은 이 리스트가 어떻게 쓰이는지를 보고 Lean이 알아냅니다.

```lean
#check MyList.nil
```

#output(severity: "information", ```
MyList.nil {α : Type} : MyList α
```)

`(α : Type)`처럼 보통의 소괄호를 쓰지 않고 `{α : Type}`처럼 중괄호를 썼다는 점에 유의하세요. 이는 `α`가 암묵적 매개변수라고 Lean이 알려 주는 것입니다.

또한 `MyList.cons` 생성자로는 타입이 `Nat`인 원소를 타입이 `MyList Nat`인 리스트에 추가할 수 있습니다. 다음은 자연수 `3` 하나만 담은 리스트를 만드는 예입니다.

```lean
#check MyList.cons 3 MyList.nil
```

#output(severity: "information", ```
MyList.cons 3 MyList.nil : MyList Nat
```)

`MyList.nil`의 완전한 타입은 무엇일까요? 결과 타입 `MyList α`는 정의에서 읽어 낼 수 있지만, 완전한 타입을 적으려면 `α`도 바인딩해야 합니다. 이 생성자의 타입 인자는 암묵적이므로 중괄호로 감싸서 나타냅니다.

```lean
#check MyList.nil
```

#output(severity: "information", ```
MyList.nil {α : Type} : MyList α
```)

이 타입은 `{α : Type} → MyList α`와 동치임을 떠올려 봅시다.

`MyList.cons`의 타입에도 암묵적 타입 매개변수가 들어 있습니다.

```lean
#check MyList.cons
```

#output(severity: "information", ```
MyList.cons {α : Type} (x : α) (l : MyList α) : MyList α
```)

리스트 생성자를 쓸 때마다 매번 타입 인자를 넘겨야 한다면 꽤 번거로울 것입니다. 다행히 타입 인자가 암묵적이면 Lean은 문맥에서 그 인자를 자동으로 추론하려고 시도합니다.

이제 앞에서 작성했던 리스트 처리 함수들을 모두 다형적인 버전으로 다시 만들 수 있습니다. 예를 들어 `replicate`는 다음과 같습니다.

```lean
def replicate (α : Type) (x : α) (count : Nat) : MyList α :=
  match count with
  | 0 => .nil
  | count' + 1 => .cons x (replicate α x count')
```

다음은 `replicate`에 관한 간단한 사실 몇 가지입니다.

```lean
theorem replicate_zero (α : Type) (a : α) :
    replicate α a 0 = MyList.nil := by rfl

theorem replicate_succ (α : Type) (a : α) (count : Nat) :
    replicate α a (count + 1) = MyList.cons a (replicate α a count) := by rfl
```

`replicate`는 먼저 타입에 적용하고, 그다음 그 타입의 원소(와 숫자)에 적용해서 사용할 수 있습니다.

```lean
example : replicate Nat 4 2 = .cons 4 (.cons 4 .nil) := by rfl
```

`replicate`로 다른 종류의 리스트를 만들려면 다른 타입과 그 타입의 원소를 넘겨 주기만 하면 됩니다.

```lean
example : replicate Bool false 1 = .cons false .nil := by rfl
```

#quiz[
`MyList.cons true (MyList.cons 3 MyList.nil)`의 타입은 무엇일까요?

(A) `MyList Nat`

(B) `{α : Type} → α → MyList α → MyList α`

(C) `MyList Bool`

(D) `MyList (Nat × Bool)`

(E) 타입이 잘못됨

#solution[
(E)
]
]

#quiz[
`replicate`의 타입은 무엇일까요?

(A) `Nat → Nat → MyList Nat`

(B) `(α : Type) → α → Nat → MyList α`

(C) `(α : Type) → {β : Type} → α → Nat → MyList β`

(D) 타입이 잘못됨

#solution[
(B)
]
]

#quiz[
`replicate 1 2`의 타입은 무엇일까요?

(A) `MyList Nat`

(B) `(α : Type) → α → Nat → MyList α`

(C) `MyList Bool`

(D) 타입이 잘못됨

#solution[
(D)
]
]

이제부터는 Lean에 내장된 `List` 타입과 그에 딸린 표기법을 사용하겠습니다.

내장 `List`는 위에서 정의한 `MyList`와 똑같이 정의되어 있지만, `List.nil`을 나타내는 `[]`, `List.cons`를 나타내는 `::`, 리스트 리터럴을 나타내는 `[1, 2, 3]` 같은 표기법이 갖춰져 있습니다. `++` 연산자는 리스트 이어 붙이기입니다. 리스트 생성자의 타입 인자는 암묵적입니다.

이제 Lean에 내장된 리스트 표기법을 사용해서 리스트를 자연스러운 방식으로 쓸 수 있습니다.

```lean
example : List Nat := [1, 2, 3]
```

==== 암묵적 타입 인자와 인자 합성 <lf-Poly--1-1-1>

위의 `replicate` 함수에서는 타입 매개변수 `(α : Type)`을 보통의 소괄호로 감싸서 명시적으로 썼습니다. 이렇게 하면 다른 인자들과 함께 타입 인자도 명시적으로 넘겨 주어야 합니다. 실제로 이 함수 자신의 재귀 호출에서도 타입 `α`를 넘기고 있습니다. 하지만 `replicate`의 두 번째 인자가 `α`의 원소이므로 첫 번째 인자는 `α`일 수밖에 없다는 것이 너무나 뻔해 보입니다. 굳이 이것을 명시적으로 써야 할 이유가 있을까요?
],
  "repeat''": [
구멍을 사용하면 `replicate` 함수를 다음과 같이 다시 쓸 수 있습니다.

```lean
def replicate' (α : Type) (x : α) (count : Nat) : List α :=
  match count with
  | 0 => []
  | count' + 1 => x :: replicate' _ x count'
```

또는 함수를 정의할 때 인자를 소괄호 대신 중괄호로 감싸서 그 인자를 암묵적이라고 선언할 수도 있습니다. Lean에서는 이쪽이 더 일반적인 방식입니다.

```lean
def replicate'' {α : Type} (x : α) (count : Nat) : List α :=
  match count with
  | 0 => []
  | count' + 1 => x :: replicate'' x count'
```

타입 인자를 암묵적으로 만들었으므로 이제 `replicate''`의 재귀 호출에 `α`를 넘겨 줄 필요가 없습니다. Lean은 암묵적 매개변수마다 보이지 않는 구멍 `_` 인자를 자동으로 끼워 넣고, 이 구멍은 평소처럼 추론됩니다.
],
  // 타입 인자를 명시적으로 넘기기
  "mynil": [
암묵적 인자에는 작은 문제가 하나 있습니다. 가끔 Lean이 타입 인자를 결정하기에 충분한 정보를 그 자리에서 얻지 못한다는 것입니다. 이럴 때는 Lean에게 타입을 명시적으로 알려 주어야 합니다. 예를 들어 다음 정의는 Lean이 빈 리스트의 타입을 알아내지 못하기 때문에 실패합니다.

#code-role("error")[```lean
def mynil := []
```]

#output(severity: "error", ```
Failed to infer type of definition `mynil`
```)

이 문제는 명시적인 타입 표기로 해결할 수 있습니다.

타입 인자를 명시적으로 넘기고 싶을 때는 `@` 접두사를 씁니다. `@` 기호를 붙이면 함수의 암묵적 인자가 모두 명시적 인자가 됩니다.

```lean
#check @List.nil

def myNil' := @List.nil Nat
```

#output(severity: "information", ```
@List.nil : {α : Type u_1} → List α
```)

#quiz[
Lean은 다음 식에 어떤 타입을 부여할까요? (이 퀴즈와 이어지는 퀴즈들에 나오는 대괄호는 리스트를 나타내는 괄호입니다.)

#display(```
[1, 2, 3]
```)

(A) `List Nat`

(B) `List Bool`

(C) `Bool`

(D) 어떤 타입도 부여할 수 없음

#solution[
(A)
]
]

#quiz[
이것은 어떨까요?

#display(```
[3 + 4] ++ []
```)

(A) `List Nat`

(B) `List Bool`

(C) `Bool`

(D) 어떤 타입도 부여할 수 없음

#solution[
(A)
]
]

#quiz[
이것은 어떨까요?

#display(```
(true && false) :: []
```)

(A) `List Nat`

(B) `List Bool`

(C) `Bool`

(D) 어떤 타입도 부여할 수 없음

#solution[
(B)
]
]

#quiz[
이것은 어떨까요?

#display(```
[1, []]
```)

(A) `List Nat`

(B) `List (List Nat)`

(C) `List Bool`

(D) 어떤 타입도 부여할 수 없음

#solution[
(D)
]
]

#quiz[
이것은 어떨까요?

#display(```
[[1], []]
```)

(A) `List Nat`

(B) `List (List Nat)`

(C) `List Bool`

(D) 어떤 타입도 부여할 수 없음

#solution[
(B)
]
]

#quiz[
그럼 이것은 어떨까요?

#display(```
[1] :: [[]]
```)

(A) `List Nat`

(B) `List (List Nat)`

(C) `List Bool`

(D) 어떤 타입도 부여할 수 없음

#solution[
(B)
]
]

#quiz[
이것은요?

#display(```
@List.nil Bool
```)

(A) `List Nat`

(B) `List (List Nat)`

(C) `List Bool`

(D) 어떤 타입도 부여할 수 없음

#solution[
(C)
]
]

#exercise(stars: 2, name: "mumble_grumble", optional: true, manual: true)[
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

다음 중 어떤 타입 `α`에 대해 `Grumble α`의 타입이 올바른 원소인 것은 무엇일까요? (각 줄에 YES 또는 NO를 적으세요.)

- `Grumble.d (Mumble.b Mumble.a 5)`
- `@Grumble.d Mumble (Mumble.b Mumble.a 5)`
- `@Grumble.d Bool (Mumble.b Mumble.a 5)`
- `@Grumble.e Bool true`
- `@Grumble.e Mumble (Mumble.b Mumble.c 0)`
- `@Grumble.e Bool (Mumble.b Mumble.c 0)`
- `Mumble.c`
]
],
  // 연습문제
  "app_nil_r": [
```lean
def List.rev {α : Type} (l : List α) : List α :=
  match l with
  | .nil => .nil
  | .cons h t => rev t ++ (.cons h .nil)

theorem rev_nil {α : Type} : ([] : List α).rev = [] := by rfl

theorem rev_cons {α : Type} {x : α} {l : List α} :
    (x :: l).rev = l.rev ++ [x] := by rfl
```

#exercise(stars: 2, name: "poly_exercises")[
다형성을 연습할 수 있도록 #link(<lf-Lists>)[Lists] 장에 있던 것과 똑같은 간단한 연습문제를 몇 개 준비했습니다. 아래 증명을 완성하세요. Lean 표준 라이브러리에 있는 `List.append`의 다음 특성화 보조정리들이 쓸모 있을 것입니다.

```lean
#check List.nil_append
#check List.cons_append
```

#output(severity: "information", ```
List.cons_append.{u} {α : Type u} {a : α} {as bs : List α} : a :: as ++ bs = a :: (as ++ bs)
```)

#output(severity: "information", ```
List.nil_append.{u} {α : Type u} (as : List α) : [] ++ as = as
```)

```lean
theorem append_nil {α : Type} {l : List α} :
    l ++ [] = l := by
  sorry

theorem append_assoc {α : Type} {l₁ l₂ l₃ : List α} :
    l₁ ++ l₂ ++ l₃ = l₁ ++ (l₂ ++ l₃) := by
  sorry

theorem append_length {α : Type} {l₁ l₂ : List α} :
    (l₁ ++ l₂).length = l₁.length + l₂.length := by
  sorry
```
]

#exercise(stars: 2, name: "more_poly_exercises")[
다음은 조금 더 흥미로운 문제들입니다\...

```lean
theorem reverse_append {α : Type} {l₁ l₂ : List α} :
    (l₁ ++ l₂).rev = l₂.rev ++ l₁.rev := by
  sorry

theorem reverse_reverse {α : Type} (l : List α) :
    l.rev.rev = l := by
  sorry
```
]
],
  // 다형적 쌍
  "prod": [
`inductive`와 마찬가지로 `structure`도 다형적으로 만들 수 있습니다. 지난 장에서 정의한 자연수 쌍 `NatProd`를 일반화하면, 흔히 _곱(product)_이라고 부르는 다형적 쌍을 얻습니다.

```lean
structure MyProd (α β : Type) where
  fst : α
  snd : β
```

Lean에 내장된 곱 타입 `Prod`에는 생성자 `Prod.mk`와, 쌍의 첫 번째 성분과 두 번째 성분에 접근하는 함수 `Prod.fst`, `Prod.snd`가 있습니다. 곱을 만드는 특별한 구문도 있습니다.

```lean
#check (1, true)
#eval (1, true).fst
#eval (1, true).snd
```

#output(severity: "information", ```
(1, true) : Nat × Bool
```)

#output(severity: "information", ```
1
```)

#output(severity: "information", ```
true
```)

`.fst` 대신 `.1`을, `.snd` 대신 `.2`를 쓸 수도 있습니다.

```lean
example : (3, 5).1 = 3 := by rfl
example : (3, 5).2 = 5 := by rfl
```

Lean에서는 곱 타입 `Prod α β`를 `α × β`로 씁니다. VS Code에서 `×` 기호를 입력하려면 `\times`나 `\x`를 치면 됩니다.

`dsimp only` 택틱을 쓰면 `(x, y).fst`를 `x`로, `(x, y).snd`를 `y`로 단순화할 수 있습니다.
],
  "fst": [
다음 함수는 두 리스트를 받아 쌍의 리스트로 합칩니다.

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

단순화 보조정리 `zip_nil_left`와 `zip_nil_right`는 `rfl`만으로 증명되지 않는다는 점에 유의하세요. 그 이유는 `l₁`과 `l₂`가 변수이고, 변수에 대한 매칭은 보통 막혀 버리기 때문입니다. 앞서 #link(<lf-Induction>)[Induction] 장에서 `zero_add` 정리를 증명할 때 본 것과 같은 현상입니다. 이를 해결하기 위해 리스트를 분해해서, `rfl` 택틱이 계산을 수행하는 동안 `match`가 어느 분기를 택해야 할지 알 수 있게 합니다.
],
  "연습문제 zip_checks": body => exercise(stars: 1, name: "zip_checks", optional: true, manual: true, body),
  "다형적 쌍 1": [
- 다음 명령은

  #display(```
  #eval zip [1, 2] [false, false, true, true]
  ```)

  무엇을 출력할까요?
],
  "split": [
#exercise(stars: 3, name: "unzip", manual: true)[
함수 `unzip`은 `zip`과 반대 방향으로 동작합니다. 즉 쌍의 리스트를 받아 리스트의 쌍을 반환합니다.

아래 `unzip`의 정의를 채우고, 이 함수를 특성화하는 단순화 규칙을 작성하세요. 주어진 단위 테스트를 통과하는지 확인하세요. `unzip_test_fst`와 `unzip_test_snd`는 `rfl`을 바로 쓰지 말고 여러분이 만든 단순화 보조정리로 재작성해서 증명하세요. 쌍의 `fst`나 `snd` 원소에 접근하는 식을 단순화할 때는 `dsimp only`를 쓸 수 있다는 점을 기억하세요.

```lean
def unzip {α : Type} {β : Type} (l : List (α × β)) : List α × List β := sorry
```

```lean
theorem unzip_test1 : unzip [(1, false), (2, true)] = ([1, 2], [false, true]) := by
  sorry

theorem unzip_test_fst : (unzip [(1, false), (2, true)]).fst = [1, 2] := by
  sorry

theorem unzip_test_snd : (unzip [(1, false), (2, true)]).snd = [false, true] := by
  sorry
```
]
],
  // 다형적 옵션
  "option": [
당분간 마지막으로 다룰 다형적 타입은 _다형적 옵션_입니다. Lean 표준 라이브러리는 생성자 `none`과 `some`을 가진 `Option α`를 제공합니다. (`NatOption`은 #link(<lf-Lists>)[Lists] 장에서 이미 보았습니다.) 정의를 잠깐 살펴봅시다.

```lean
namespace OptionPlayground

inductive Option (α : Type) : Type where
  | none : Option α
  | some (x : α) : Option α

end OptionPlayground
```
],
  "nth_error": [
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

#exercise(stars: 1, name: "head?_poly", optional: true)[
#link(<lf-Lists>)[지난 장]에 나온 `head?` 함수의 다형적 버전의 정의를 완성하세요. 아래의 단위 테스트를 통과하는지 꼭 확인하세요.

```lean
def head? {α : Type} (l : List α) : Option α := sorry

theorem head?_nil {α : Type} : head? ([] : List α) = none := sorry

theorem head?_cons {α : Type} {head : α} {tail : List α} : head? (head :: tail) = some head :=
  sorry
```

```lean
theorem test_head?1 : head? [1, 2] = some 1 := sorry

theorem test_head?2 : head? [[1], [2]] = some [1] := sorry
```
]
],
  // 고차 함수
  "doit3times": ```lean
def doIt3Times {α : Type} (f : α → α) (x : α) : α :=
  f (f (f x))
```,
  "test_doit3times": [
```lean
#check doIt3Times

example : doIt3Times Nat.minusTwo 9 = 3 := by rfl

example : doIt3Times not true = false := by rfl
```

#output(severity: "information", ```
doIt3Times {α : Type} (f : α → α) (x : α) : α
```)
],
  // 필터
  "filter": [
```lean
def filter {α : Type} (test : α → Bool) (l : List α) : List α :=
  match l with
  | [] => []
  | x :: l' =>
    bif test x then x :: filter test l'
    else filter test l'
```

예를 들어 `filter`를 술어 `Nat.even`과 숫자 리스트에 적용하면 짝수인 원소만 담은 리스트를 반환합니다.

```lean
example : filter Nat.even [1, 2, 3, 4] = [2, 4] := by rfl
```

다음은 `filter`의 예와 성질을 몇 가지 더 보여 줍니다.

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

`filter_cons_of_pos`와 `filter_cons_of_neg`에는 `x`나 `l`처럼, `α`와 달리 타입이 `Type`이 아닌 암묵적 매개변수가 있다는 것을 눈치챘을지도 모르겠습니다. 알고 보면 Lean에서는 타입이 `Type`인 매개변수뿐 아니라 _어떤_ 매개변수든 암묵적으로 만들 수 있습니다. `rw`에 쓰일 법한 보조정리에서, 문맥으로부터 값을 추론할 수 있는 매개변수를 암묵적으로 두는 것은 Lean의 표준 관례입니다.

예를 들어 정리 `filter_cons_of_pos`를 사용해 `filter Nat.even (3 :: rest)`를 재작성한다고 해 봅시다. 이 식을 정리의 좌변 `filter test (x :: l)`과 맞춰 보면 `test = Nat.even`, `x = 3`, `l = rest`, 그리고 `α = Nat`임이 정해집니다. 인자 `α`, `test`, `x`, `l`이 암묵적이 _아니라면_ 증명에 `rewrite [filter_cons_of_pos Nat Nat.even 3 rest]`라고 써야 할 것입니다. 하지만 이 인자들은 암묵적이므로, 정리를 적용할 때 Lean이 타입이 `Type`인 암묵적 매개변수에서와 마찬가지로 각 인자 자리에 구멍 `_`를 자동으로 끼워 넣어 문맥에서 추론되게 합니다. 그래서 대신 `rewrite [filter_cons_of_pos]`라고 쓸 수 있습니다.

`h : test x`는 암묵적이 아니라 명시적이라는 점에 유의하세요. 이 인자는 단일화로 풀 수 없기 때문입니다. 즉 Lean은 그런 식으로 `Nat.even 3 = true`를 증명할 수 없습니다. 이것은 일반적인 증명 의무입니다.

앞으로는 이 Lean 표준 관례를 따르겠습니다.
],
  "countoddmembers'": ```lean
def countOddMembers (l : List Nat) : Nat := (filter Nat.odd l).length

example : countOddMembers [1, 0, 3, 1, 4, 5] = 4 := by rfl
example : countOddMembers [0, 2, 4] = 0 := by rfl
example : countOddMembers [] = 0 := by rfl
```,
  // 익명 함수
  "test_anon_fun'": [
다행히 더 좋은 방법이 있습니다. 함수를 최상위 수준에서 선언하거나 이름을 붙이지 않고도 "그 자리에서" 만들 수 있습니다. Lean은 익명 함수를 위한 구문을 두 가지 제공합니다.

- `fun n => n * n` — 전통적인 람다 구문
- `(· * ·)` — `·` 기호로 인자 자리를 표시하는 "구멍 있는 항" 구문

```lean
example : doIt3Times (fun n => n * n) 2 = 256 := by rfl
```
],
  "익명 함수 1": [
Lean은 인자의 자리표시자로 `·` 기호를 쓰는 더 짧은 표기법도 지원합니다.

```lean
example : doIt3Times (· + 1) 0 = 3 := by rfl
```
],
  "test_filter2'": [
```lean
example : filter (fun l => l.length == 1)
    [[1, 2], [3], [4], [5, 6, 7], [], [8]]
  = [[3], [4], [8]] := by rfl

example : filter (·.length == 1)
    [[1, 2], [3], [4], [5, 6, 7], [], [8]]
  = [[3], [4], [8]] := by rfl
```

#exercise(stars: 2, name: "filter_even_gt7")[
(재귀적인 `def` 대신) `filter`를 사용해서, 자연수 리스트를 입력으로 받아 짝수이면서 `7`보다 큰 수만 담은 리스트를 반환하는 Lean 함수 `filterEvenGt7`을 작성하세요.

```lean
def filterEvenGt7 (l : List Nat) : List Nat := sorry

theorem test_filterEvenGt7_1 : filterEvenGt7 [1, 2, 6, 9, 10, 3, 12, 8] = [10, 12, 8] := sorry

theorem test_filterEvenGt7_2 : filterEvenGt7 [5, 2, 6, 19, 129] = [] := sorry
```
]

#exercise(stars: 3, name: "partition")[
`filter`를 사용해서 Lean 함수 `partition`을 작성하세요. 이 함수는 타입 `α`, 타입이 `α → Bool`인 술어, 그리고 `List α`를 받아서 리스트의 쌍을 반환해야 합니다. 쌍의 첫 번째 원소는 원래 리스트에서 테스트를 만족하는 원소들로 이루어진 부분 리스트이고, 두 번째 원소는 테스트를 통과하지 못한 원소들로 이루어진 부분 리스트입니다. 두 부분 리스트에서 원소의 순서는 원래 리스트에서의 순서와 같아야 합니다.

```lean
def partition {α : Type} (test : α → Bool) (l : List α) : List α × List α := sorry

theorem test_partition1 : partition (· % 2 != 0) [1, 2, 3, 4, 5] = ([1, 3, 5], [2, 4]) := sorry
theorem test_partition2 : partition (fun _ => false) [5, 9, 0] = ([], [5, 9, 0]) := sorry
```
]
],
  // 맵
  "map": [
```lean
def map {α β : Type} (f : α → β) (l : List α) : List β :=
  match l with
  | [] => []
  | head :: tail => f head :: map f tail
```

이 함수는 함수 `f`와 리스트 `l = [n1, n2, n3, ...]`를 받아서, `l`의 각 원소에 차례로 `f`를 적용한 리스트 `[f n1, f n2, f n3, ...]`를 반환합니다. 예를 들면 다음과 같습니다.

```lean
example : map (· + 3) [2, 0, 2] = [5, 3, 5] := by rfl
```
],
  "test_map2": ```lean
example : map Nat.odd [2, 1, 2, 5] = [false, true, false, true] := by rfl
```,
  "test_map3": [
```lean
example : map (fun n => [n.even, n.odd]) [2, 1, 2, 5]
  = [[true, false], [false, true], [true, false], [false, true]] := by rfl
```

#quiz[
`map`의 정의를 떠올려 봅시다.

#code-role("recall")[```lean
def map {α β : Type} (f : α → β) (l : List α) : List β :=
  match l with
  | [] => []
  | head :: tail => f head :: map f tail
```]

`@map`의 타입은 무엇일까요?

(A) `{α β : Type} → α → β → List α → List β`

(B) `α → β → List α → List β`

(C) `{α β : Type} → (α → β) → List α → List β`

(D) `{α : Type} → (α → α) → List α → List α`
]

늘 그랬듯이 `map`에 대해서도 다음과 같은 단순화 규칙을 정의합니다.

```lean
theorem map_nil {α : Type} {β : Type} {f : α → β} : map f [] = [] := by rfl

theorem map_cons {α : Type} {β : Type} {f : α → β} {x : α} {l : List α} :
    map f (x :: l) = f x :: map f l := by rfl
```
],
  "연습문제 map_rev": body => exercise(stars: 3, name: "map_rev", body),
  "map_rev": ```lean
--  여기를 채우세요

theorem map_rev {α : Type} {β : Type} {f : α → β} {l : List α} :
    map f l.rev = (map f l).rev := by
  sorry
```,
  "map_rev 2": none,
  "연습문제 flat_map": body => exercise(stars: 2, name: "flat_map", body),
  "flatMap": [
#display(```
flatMap (fun n => [n, n + 1, n + 2]) [1, 5, 10]
  = [1, 2, 3, 5, 6, 7, 10, 11, 12]
```)

```lean
def flatMap {α β : Type} (f : α → List β) (l : List α) : List β := sorry

theorem test_flatMap : flatMap (fun n => [n, n, n]) [1, 5, 4]
  = [1, 1, 1, 5, 5, 5, 4, 4, 4] := sorry
```
],
  "flat_map": ```lean
theorem flatMap_nil {α : Type} {β : Type} (f : α → List β) : flatMap f [] = [] :=
   sorry

theorem flatMap_cons {α : Type} {β : Type} (f : α → List β) h t :
   flatMap f (h :: t) = f h ++ flatMap f t := sorry
```,
  "option_map": [
```lean
def optionMap {α : Type} {β : Type} (f : α → β) (x? : Option α) : Option β :=
  match x? with
  | none => none
  | some x => some (f x)
```

#exercise(stars: 2, name: "implicit_args", optional: true)[
`filter`와 `map`의 정의와 사용 예에서는 여러 곳에서 암묵적 인자를 사용합니다. 암묵적 인자를 감싼 중괄호를 명시적인 소괄호로 바꾸고, 필요한 곳에 명시적인 타입 매개변수를 채워 넣은 다음, Lean으로 제대로 했는지 확인해 보세요. (이 연습문제는 제출하지 않습니다. 나중에 버려도 되는 이 파일의 _사본_에서 하는 것이 아마 가장 쉬울 것입니다.)
]
],
  // 폴드
  "fold": [
이보다 더 강력한 고차 함수로 `fold`가 있습니다. 이 함수는 Google의 map/reduce 분산 프로그래밍 프레임워크의 핵심에 있는 "reduce" 연산에 영감을 준 함수입니다.

```lean
def fold {α : Type} {β : Type} (f : α → β → β) (l : List α) (b : β) : β :=
  match l with
  | [] => b
  | a :: l => f a (fold f l b)
```

직관적으로 말하면 `fold` 연산은 주어진 리스트의 원소들 사이사이에 주어진 이항 연산자 `f`를 끼워 넣는 동작을 합니다. 예를 들어 `fold (· + ·) [1, 2, 3, 4]`는 직관적으로 `1 + 2 + 3 + 4`를 뜻합니다. 이를 정확하게 만들려면 처음에 `f`의 두 번째 입력으로 쓰일 "시작 원소"도 필요합니다. 그래서 예를 들어

#display(```
fold (· + ·) [1, 2, 3, 4] 0
```)

은 다음을 내놓습니다.

#display(```
1 + (2 + (3 + (4 + 0))).
```)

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

#quiz[
`fold`의 정의를 다시 보면 다음과 같습니다.

#code-role("recall")[```lean
def fold {α β : Type} (f : α → β → β) (l : List α) (b : β) : β :=
  match l with
  | [] => b
  | a :: l => f a (fold f l b)
```]

`@fold`의 타입은 무엇일까요?

(A) `{α β : Type} → (α → β → β) → List α → β → β`

(B) `α → β → (α → β → β) → List α → β → β`

(C) `{α β : Type} → α → β → β → List α → β → β`

(D) `α → β → α → β → β → List α → β → β`

#solution[
(A)
]
]

#quiz[
`fold (· + ·) [1, 2, 3, 4] 0`을 단순화하면 무엇이 될까요?

(A) `[1, 2, 3, 4]`

(B) `0`

(C) `10`

(D) `[3, 7, 0]`

#solution[
(C)
]
]

#exercise(stars: 1, name: "fold_types_different", optional: true, manual: true)[
`fold`의 타입이 `α`와 `β`라는 _두_ 타입 변수로 매개변수화되어 있고, 매개변수 `f`는 `α`와 `β`를 받아 `β`를 반환하는 이항 연산자라는 점을 눈여겨보세요. 위의 예들에서 `α`와 `β`가 서로 달라서 유용한 경우를 하나 볼 수 있습니다. 다른 경우도 생각해 볼 수 있나요?

#solution[
여러 가지가 있습니다. 예를 들어 `fold`를 사용해 불리언 리스트에서 `true`인 원소의 개수를 셀 수 있습니다. 이때 `α`는 `Bool`이고 `β`는 `Nat`입니다.
]
]
],
  // 함수를 만드는 함수
  "constfun": [
```lean
def constFun {α : Type} (x : α) : Nat → α :=
  fun _ => x

def fTrue := constFun true

example : fTrue 0 = true := by rfl

example : constFun 5 99 = 5 := by rfl
```

사실 앞에서 이미 본 여러 인자를 받는 함수들도 함수를 데이터로 넘기는 예입니다. 왜 그런지 알아보기 위해 덧셈의 타입을 떠올려 봅시다.

```lean
#check Nat.add
```

#output(severity: "information", ```
Nat.add : Nat → Nat → Nat
```)

```lean
def plus3 := Nat.add 3
#check plus3

example : plus3 4 = 7 := by rfl
example : doIt3Times plus3 0 = 9 := by rfl
example : doIt3Times (Nat.add 3) 0 = 9 := by rfl
```

#output(severity: "information", ```
plus3 : Nat → Nat
```)

마찬가지로 다음과 같이 쓸 수 있습니다.

```lean
def fold_plus : List Nat → Nat → Nat :=
  fold (· + ·)

#check fold_plus
```

#output(severity: "information", ```
fold_plus : List Nat → Nat → Nat
```)

여기서 일어나는 일을 _부분 적용_(partial application)이라고 합니다. Lean에서 타입 생성자 `→`는 오른쪽 결합적입니다. 즉 `α → β → γ` 같은 함수 타입은 `α → (β → γ)`처럼, 다시 말해 "`α`에서 '`β`에서 `γ`로 가는 함수'로 가는 함수"로 파싱됩니다.
],
  "함수를 만드는 함수 1": [
1. 타입이 `α → β → β`인 인자 `f`를 받습니다.
2. `f`를 "기억하는", 타입이 `List α → β → β`인 함수를 반환합니다.
],
  // 추가 연습문제
  "추가 연습문제 1": none,
  "연습문제 fold_length": body => exercise(stars: 2, name: "fold_length", body),
  "fold_length": [
```lean
def foldLength {α : Type} (l : List α) : Nat :=
  fold (fun _ n => n + 1) l 0

example : foldLength [4, 7, 0] = 3 := by rfl
```

`foldLength`의 정확성을 증명하세요.

힌트: `rw [foldLength, fold]`로 정의를 펼치면 도움이 될 수 있습니다.

```lean
theorem fold_length_correct {α : Type} {l : List α} :
    foldLength l = l.length := by
  sorry
```
],
  "fold_length_correct": [
#exercise(stars: 3, name: "fold_map", manual: true)[
`map`도 `fold`를 써서 정의할 수 있습니다. 아래의 `foldMap`을 완성하세요.

```lean
def foldMap {α β : Type} (f : α → β) (l : List α) : List β := sorry
```

`foldMap`이 올바르다는 정리 `fold_map_correct`를 작성하고 Lean에서 증명하세요.

```lean
--  여기를 채우세요
```
]
],
  "연습문제 currying": body => exercise(stars: 2, name: "currying", level: "advanced", body),
  "prod_curry": [
함수를 이 두 타입 사이에서 변환할 수 있습니다. `α × β → γ`에서 `α → β → γ`로 변환하는 것을 논리학자 Haskell Curry의 이름을 따서 _커링_(currying)이라고 부릅니다. `α → β → γ`에서 `α × β → γ`로 변환하는 것은 _언커링_(uncurrying)이라고 부릅니다.

커링은 다음과 같이 정의할 수 있습니다.

```lean
def prodCurry {α β γ : Type} (f : α × β → γ) (x : α) (y : β) : γ := f (x, y)
```
],
  "prod_uncurry": ```lean
def prodUncurry {α β γ : Type} (f : α → β → γ) (p : α × β) : γ := sorry
```,
  "uncurry_curry": [
```lean
example : map (Nat.add 3) [2, 0, 2] = [5, 3, 5] := by rfl
```

사고 연습문제: 다음 명령들의 출력을 보기 전에 `prodCurry`와 `prodUncurry`의 타입을 계산할 수 있나요?

```lean
#check @prodCurry
#check @prodUncurry
```

#output(severity: "information", ```
@prodCurry : {α β γ : Type} → (α × β → γ) → α → β → γ
```)

#output(severity: "information", ```
@prodUncurry : {α β γ : Type} → (α → β → γ) → α × β → γ
```)

```lean
theorem uncurry_curry {α β γ : Type} {x : α} {y : β} {f : α → β → γ} :
    prodCurry (prodUncurry f) x y = f x y := by
  sorry

theorem curry_uncurry {α β γ : Type} {p : α × β} {f : α × β → γ} :
    prodUncurry (prodCurry f) p = f p := by
  sorry
```
],
  "test_map1'": none,
  "연습문제 nth_error_informal": body => exercise(stars: 2, name: "nth_error_informal", level: "advanced", optional: true, manual: true, body),
  "nth?": code-role("recall")[```lean
def nth? {α : Type} (l : List α) (n : Nat) : Option α :=
  match l with
  | [] => none
  | x :: l' => match n with
    | 0 => some x
    | n' + 1 => nth? l' n'
```],
  "추가 연습문제 2": [
#display(```
∀ (l : List α) (n : Nat), l.length = n → nth? l n = none
```)
],
  "manual_grade_for_informal_proof": none,
  // 처치 수 (고급)
  "cnat": [
다음 연습문제들에서는 자연수를 정의하는 또 다른 방법인 _처치 수_(Church numeral)를 살펴봅니다. 처치 수라는 이름은 이를 고안한 수학자 Alonzo Church의 이름을 딴 것입니다. 자연수 `n`은 함수 `f`를 매개변수로 받아서 `f`를 `n`번 반복한 것을 반환하는 함수로 표현할 수 있습니다.

```lean
namespace Church

def CNat := ∀ (α : Type), (α → α) → α → α
```
],
  "one": ```lean
def one : CNat :=
  fun (α : Type) (f : α → α) (x : α) => f x
```,
  "two": ```lean
def two : CNat :=
  fun (α : Type) (f : α → α) (x : α) => f (f x)
```,
  "zero": [
```lean
def zero : CNat :=
  fun (α : Type) (_ : α → α) (x : α) => x
```

더 일반적으로 말하면, 숫자 `n`은 `f`가 `n`번 나오는 `fun α f x => f (f ... (f x) ...)`로 쓸 수 있습니다. 이를 비형식적으로 `fun α f x => f^n x`라고 적기로 하고, `f^0 x`는 그냥 `x`라고 약속합시다. 앞에서 정의한 `doIt3Times` 함수가 사실은 3의 처치 표현일 뿐이라는 점에 주목하세요.

```lean
def three : CNat := @doIt3Times
```
],
  "zero'": [
처치 표현을 다르게 생각해 보면, 함수 `f`는 `α`에서의 후자(successor) 연산을 나타내고 값 `x`는 `α`의 영 원소를 나타낸다고 볼 수 있습니다. 이를 더 분명히 하기 위해 그런 이름으로 다시 쓸 수도 있습니다.

```lean
def zero' : CNat :=
  fun (α : Type) (_ : α → α) (zero : α) => zero
def one' : CNat :=
  fun (α : Type) (succ : α → α) (zero : α) => succ zero
def two' : CNat :=
  fun (α : Type) (succ : α → α) (zero : α) => succ (succ zero)
```
],
  "zero_church_peano": ```lean
example : zero Nat Nat.succ 0 = 0 := by rfl
example : one  Nat Nat.succ 0 = 1 := by rfl
example : two  Nat Nat.succ 0 = 2 := by rfl
```,
  "scc": [
#exercise(stars: 2, name: "church_scc", level: "advanced")[
처치 수의 후자를 계산하는 함수를 정의하세요. 처치 수 `n`이 주어졌을 때, 그 후자 `scc n`은 자신의 함수 인자를 `n`보다 한 번 더 반복해야 합니다. 즉 입력으로 `fun X f x => f^n x`가 주어지면 `scc`는 출력으로 `fun X f x => f^(n+1) x`를 내놓아야 합니다. 다시 말해 그것을 `n`번 한 다음 한 번 더 하는 것입니다.

```lean
def scc (n : CNat) : CNat := sorry

example : scc zero = one := sorry
theorem scc_2 : scc one = two := sorry
theorem scc_3 : scc two = three := sorry
```
]
],
  "연습문제 church_plus": body => exercise(stars: 3, name: "church_plus", level: "advanced", body),
  "plus": ```lean
def plus (n m : CNat) : CNat := sorry

theorem plus_1 : plus zero one = one := sorry
theorem plus_2 : plus two three = plus three two := sorry
theorem plus_3 : plus (plus two two) three = plus one (plus three three) := sorry
```,
  "plus_1": [
#exercise(stars: 3, name: "church_mult", level: "advanced")[
두 처치 수의 곱셈을 계산하는 함수를 정의하세요.

힌트: 처치 수에 넘기는 "후자" 인자가 꼭 `f`일 필요는 없습니다.

주의: Lean에서는 처치 수에 타입 `α` 인자로 `CNat` 자체를 넘길 수 없습니다. 그렇게 하면 `Type 1`과 `Type 2` 사이에서 "sort mismatch" 오류가 납니다. 지금 당장은 이것이 무슨 뜻인지 너무 신경 쓰지 않아도 되지만, 이것이 타입이 자기 자신을 포함하는 역설을 막기 위한 Lean의 방식이라는 것은 알아 두세요. 따라서 타입 인자는 바꾸지 말고 그대로 두세요.

```lean
def mult (n m : CNat) : CNat := sorry


theorem mult_1 : mult one one = one := sorry
theorem mult_2 : mult zero (plus three three) = zero := sorry
theorem mult_3 : mult two three = plus three three := sorry
```
]

#exercise(stars: 3, name: "church_exp", level: "advanced")[
거듭제곱:

두 처치 수의 거듭제곱을 계산하는 함수를 정의하세요.

힌트: 처치 수에 넘기는 타입 인자가 꼭 `α`일 필요는 없습니다. 알맞은 타입을 찾기가 까다로울 수 있습니다.

```lean
def exp (n m : CNat) : CNat := sorry

theorem exp_1 : exp two two = plus two two := sorry
theorem exp_2 : exp three zero = one := sorry
theorem exp_3 : exp three two = plus (mult two (mult two two)) one := sorry
```
]

```lean
end Church
```
],
)

#poly(..side(ids, parts, tokens: tokens))

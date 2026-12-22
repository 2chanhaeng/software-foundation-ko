import SFLMeta

import LF.Induction
import LF.UsingLean

open Verso.Genre Manual
open SFLMeta

#doc (Manual) "Lists: 구조화된 데이터 다루기" =>
%%%
tag := "Lists"
htmlSplit := .never
file := some "Lists"
%%%

:::instructors
This file takes about 60 minutes to get through.
Putting it together with Induction.lean makes a reasonable
second week's homework assignment, along with UsingLean.
:::

```importBlock
import LF.Induction
import LF.UsingLean
```

::::full
이 장에서는 기본적인 자료 구조와 이를 다루는 함수를 소개합니다. Lean의 표준 라이브러리나 다른 장의 정의와 이름이 겹치지 않도록, 이 정의들은 모두 `Lists` 네임스페이스 안에 둡니다.
::::

```lean
namespace Lists
```

# 자연수의 쌍

:::dev "Mike Hicks (mwhicks1)" PotentialImprovement
This content is redundant with what's in Basics, which introduces the idea of
tuple types and structures as shorthand for them. I suspect we can drop most
of the Basics content and rely on what's here instead. If we do that, we can
introduce the term "Tuple" here.
(We do not need structures in the airport exercise, either.)
Also: introduce dsimp here to demo it for an interesting proof.
:::

::::full
`inductive` 타입 정의에서 각 생성자는 인자를 몇 개든 받을 수 있습니다. {name}`true`나 {lean}`0`처럼 하나도 받지 않을 수도 있고, {name}`Nat.succ`처럼 하나를 받을 수도 있고, {name}`Playground.Nibble`이나 다음 정의처럼 여러 개를 받을 수도 있습니다.
::::

::::terse
An inductive definition of pairs of numbers.  It has just
one constructor, taking two arguments:
::::

```lean
inductive NatProd where
  | pair (n1 n2 : Nat)
```

::::full
이 선언은 "자연수 쌍을 만드는 유일한 방법은 생성자 {name}`NatProd.pair`를 {name}`Nat` 타입의 인자 두 개에 적용하는 것이다"라고 읽을 수 있습니다.
::::

```lean
#check (NatProd.pair 3 5)
```

:::slidebreak
:::

:::dev "Mike Hicks (mwhicks1)"
I would have expected us to have `namespace NatProd` here when defining
the following functions, so we don't need qualifiers. We've already
fully explained namespaces back in Basics. Some of the text below
mentions using the `NatProd` prefix specifically, but I think you can
drop it and it will still work.
:::

그러면 쌍의 첫째 성분과 둘째 성분을 꺼내는 함수를 패턴 매칭으로 정의할 수 있습니다.

```lean
def NatProd.fst (p : NatProd) : Nat :=
  match p with
  | .pair x _ => x

def NatProd.snd (p : NatProd) : Nat :=
  match p with
  | .pair _ y => y
```

이 함수들의 이름 앞에 타입 이름 {name}`NatProd`를 붙여 정의했기 때문에 `.` 표기법으로 쓸 수 있습니다.

```lean
example : (NatProd.pair 3 5).fst = 3 := by rfl
```

:::slidebreak
:::

::::full
앞으로 쌍을 아주 많이 쓸 것이므로, `NatProd.pair n m` 대신 꺾쇠괄호 표기법 `⟨n, m⟩`으로 쓸 수 있으면 편리합니다. 이 표기법은 Lean에 내장되어 있으며 "익명 생성자 구문"이라고 부릅니다. 생성자가 하나뿐인 귀납 타입이라면 어디에나 쓸 수 있습니다. 단, 기대되는 타입이 선언되어 있거나 문맥에서 추론할 수 있어야 합니다.
::::

:::terse
A nicer notation for pairs:
:::

```lean
example : (⟨3, 5⟩ : NatProd).fst = 3 := by rfl
```

익명 생성자는 식에서도, 패턴 매칭에서도 쓸 수 있습니다.

```lean
def NatProd.fst' (p : NatProd) : Nat :=
  match p with
  | ⟨x, _⟩ => x

def NatProd.snd' (p : NatProd) : Nat :=
  match p with
  | ⟨_, y⟩ => y

def NatProd.swap (p : NatProd) : NatProd :=
  ⟨snd p, fst p⟩
```

::::full
꺾쇠괄호를 쓰는 쌍에 대한 패턴 매칭(`⟨x, y⟩`)을 앞에서 본, 괄호를 쓰지 않는 "다중 패턴" 구문(`x, y`)과 혼동하지 않도록 유의하세요. 위의 예들은 원소가 `x`와 `y`인 쌍에 대해 패턴 매칭을 하는 반면, 예를 들어 두 {name}`Nat`의 뺄셈을 하는 `sub`의 정의는 값 `n`과 `m`에 대해 패턴 매칭을 합니다.

```lean
def sub (n m : Nat) : Nat :=
  match n, m with
  | 0,        _        => 0
  | .succ _,  0        => n
  | .succ n', .succ m' => sub n' m'
```

사소한 차이지만 둘이 같지 않다는 점은 이해해 둘 만합니다. 예를 들어 다음 정의들은 올바르지 않습니다.

```lean +error (name := bad_fst)
def bad_fst (p : NatProd) : Nat :=
  match p with
  | x, y => x
```

```leanOutput bad_fst
Too many patterns in match alternative: Expected 1, but found 2:
  x, y
```

```lean +error (name := bad_sub)
def bad_sub (n m : Nat) : Nat :=
  match n, m with
  | ⟨0,        _⟩        => 0
  | ⟨.succ _,  0⟩        => n
  | ⟨.succ n', .succ m'⟩ => sub n' m'
```

```leanOutput bad_sub
Invalid `⟨...⟩` notation: The expected type `Nat` has more than one constructor

Note: This notation can only be used when the expected type is an inductive type with a single constructor
```

위의 `sub`에서 쓴 여러 인자 `match n, m with` 방식처럼 여러 값에 대해 한꺼번에 매칭하면, 원래라면 따로 나뉘었을 여러 경우를 매치 분기 하나로 합칠 수 있습니다. 그래서 이런 함수에 대해 정의하는 단순화 규칙이 그 매치 구문의 경우들과 항상 일대일로 대응하지는 않을 수 있습니다.
::::

:::slidebreak
:::

::::full
`p = ⟨p.fst, p.snd⟩` 같은 성질은 {tactic}`cases`를 쓰거나 {tactic}`intro`에서 구조 분해를 하여 쌍의 구조를 드러내면 증명할 수 있습니다.
::::

::::terse
To expose the structure of a pair, use {tactic}`cases` (or destructuring).
::::

:::dev "Yipeng Liu (berberman)" PotentialImprovement
Use better examples to show structure destruction.
`surjective_pairing` and `surjective_pairing_cases` can be closed by `rfl`
without destruction because Lean supports projection eta for structures.
:::

```lean
theorem surjective_pairing : ∀ p : NatProd,
    p = ⟨p.fst, p.snd⟩ := by
  intro ⟨n, m⟩; rfl

theorem surjective_pairing_cases (p : NatProd) :
    p = ⟨p.fst, p.snd⟩ := by
  cases p; rfl
```

::::full
{name}`Nat`에 대해서는 {tactic}`cases`가 하위 목표를 두 개 만들었지만, 여기서는 {tactic}`cases`가 하위 목표를 하나만 만든다는 점에 주목하세요. {name}`NatProd`를 만드는 방법이 한 가지뿐이기 때문입니다.
::::

::::::full
:::::exercise (rating := 1) (name := "snd_fst_is_swap")
```lean
theorem snd_fst_is_swap (p : NatProd) :
    (⟨p.snd, p.fst⟩ : NatProd) = p.swap := by
  solution!
    cases p; rfl
```
:::gradeTheorem 1 snd_fst_is_swap
:::
:::::

:::::exercise (rating := 1) (name := "fst_swap_is_snd") (optional := true)
```lean
theorem fst_swap_is_snd (p : NatProd) :
    p.swap.fst = p.snd := by
  solution!
    cases p; rfl
```
:::::

::::::

:::slidebreak
:::

## 구조체

:::full
Lean에서는 쌍처럼 생성자는 하나뿐이지만 데이터에 접근하는 방법은 여럿인 `inductive` 구조를 `structure` 키워드로 편리하게 정의할 수도 있습니다. 아래의 `NatProd'` 정의는 앞에서 본 {name}`NatProd` 정의와 같지만, Lean이 접근자 `fst`와 `snd`를 자동으로 만들어 준다는 점만 다릅니다.
:::

:::terse
Lean's `structure` is shorthand for a single-constructor
`inductive` with the accessors auto-generated.
:::

```lean
structure NatProd' where
  fst : Nat
  snd : Nat

#check (NatProd'.mk 3 5)
example : (NatProd'.mk 3 5).fst = 3 := by rfl
example : (⟨3, 5⟩ : NatProd').fst = 3 := by rfl
```

# 자연수의 리스트

::::full
쌍의 정의를 일반화하면, 자연수 _리스트_ 타입을 이렇게 설명할 수 있습니다. "리스트는 빈 리스트이거나, 자연수 하나와 또 다른 리스트의 쌍이다."
::::

:::terse
An inductive definition of _lists_ of numbers:
:::

```lean
inductive NatList : Type where
  | nil
  | cons (n : Nat) (l : NatList)
```

관례에 따라, 귀납 타입의 연산(함수)은 그 타입을 정의할 때 암묵적으로 만들어지는 네임스페이스 안에 둡니다.

```lean
namespace NatList
```

:::slidebreak
:::

::::full
쌍과 마찬가지로 리스트에도 기호 표기법을 붙여 두면 유용합니다. 다음 선언들 덕분에 `::`를 중위 `cons` 연산자로, 대괄호를 리스트를 만드는 "외위(outfix)" 표기법으로 쓸 수 있습니다.
::::

:::terse
Some notation for lists to make our lives easier: `::` as an
infix `cons` operator and square brackets as an "outfix" notation.
:::

:::details "리스트 구문"
먼저 `::`를 {name}`cons`의 오른쪽 결합 표기법으로 정의하고, 이어서 리스트 표기법을 _매크로_로 정의합니다. 그러면 {lean}`1 :: 2 :: []` 대신 {lean}`[1, 2]`라고 쓸 수 있습니다. _언익스팬더_(unexpander)는 매크로를 거꾸로 적용하여 리스트 구문을 다시 cons 구문으로 바꿉니다.

```lean
scoped infixr:65 (priority := high) " :: " => cons
scoped macro (priority := high) "[" elems:term,* "]" : term => do
  elems.getElems.foldrM (``(cons $(⟨·⟩) $(⟨·⟩))) (← ``(nil))

@[scoped app_unexpander nil]
def unexpandNil : Lean.PrettyPrinter.Unexpander
  | `($_) => `([])

@[scoped app_unexpander cons]
def unexpandCons : Lean.PrettyPrinter.Unexpander
  | `($_ $x []) => `([$x])
  | `($_ $x [$xs,*]) => `([$x, $xs,*])
  | _ => throw ()
```
:::

이제 다음은 모두 정확히 같은 뜻입니다.

```lean
def mylist1 : NatList := 1 :: (2 :: (3 :: []))
def mylist2 : NatList := 1 :: 2 :: 3 :: []
def mylist3 : NatList := [1, 2, 3]
```

:::terse
Some useful list-manipulation functions...
:::

리스트에 대한 함수를 몇 가지 정의해 봅시다.

## 반복

:::suppressPreviousHeaderWhenTerse
:::

::::full
첫 번째는 `replicate` 함수입니다. 이 함수는 수 `n`과 `count`를 받아, 모든 원소가 `n`이고 길이가 `count`인 리스트를 반환합니다.
::::

```lean
def replicate (n count : Nat) : NatList :=
  match count with
  | 0 => []
  | count' + 1 => n :: replicate n count'
```

반복에 관한 간단한 사실 몇 가지입니다.

```lean
theorem replicate_zero (n : Nat) : replicate n 0 = [] := by rfl

theorem replicate_succ (n count : Nat) :
  replicate n (count + 1) = n :: replicate n count := by rfl
```

## 길이

:::suppressPreviousHeaderWhenTerse
:::

::::full
`length` 함수는 리스트의 길이를 계산합니다.
::::

```lean
def length (l : NatList) : Nat :=
  match l with
  | [] => 0
  | _ :: t => (length t) + 1
```

리스트 길이에 관한 간단한 사실 몇 가지입니다.

```lean
theorem length_nil : [].length = 0 := by rfl

theorem length_cons (n : Nat) (l : NatList) :
  (n :: l).length = l.length + 1 := by rfl
```

## 이어 붙이기

:::suppressPreviousHeaderWhenTerse
:::

::::full
`append` 함수는 두 리스트를 이어 붙입니다(연결합니다).
::::

```lean
def append (l₁ l₂ : NatList) : NatList :=
  match l₁ with
  | [] => l₂
  | h :: t => h :: append t l₂
```

## 타입클래스와 표기법 오버로딩

::::full
지금까지 우리는 표기법을 특정 정의에 직접 묶어 정의해 왔지만, Lean의 `++`, `==`, `+` 같은 표기법은 그렇게 특정 정의에 묶여 있지 않습니다. 대신 Lean은 이런 표기법을 _타입클래스_로 정의합니다. 타입클래스는 연산을 여러 타입에 대해 _오버로딩_할 수 있게 해 주는 메커니즘입니다.

타입클래스는 {ref "Typeclasses"}[Typeclasses] 장에서 더 자세히 배웁니다. 지금은 핵심 개념만 알면 됩니다. 타입클래스는 Java의 인터페이스와 비슷하고, _인스턴스_는 그 인터페이스를 특정 타입에 대해 구현한 것입니다. 표기법을 타입클래스의 특정 멤버에 연결해 두면, 그 타입클래스의 인스턴스들은 그 멤버의 표기법을 물려받습니다.

예를 들어 `++`는 `HAppend` 타입클래스의 멤버 `hAppend`를 통해 정의됩니다. {name}`HAppend` 인스턴스를 제공하는 타입이라면 어떤 것이든 자신의 `hAppend` 구현에 `++`를 쓸 수 있습니다. Lean에 내장된 `List`에는 이미 그런 인스턴스가 있지만(`hAppend`로 {name}`List.append`를 씀), 우리는 {name}`append` 함수를 직접 정의했으므로 이 함수를 우리 네임스페이스 안에서 `++` 연산자로 등록할 수 있습니다.
::::

:::terse
Lean overloads notation like `++` via _type classes_: registering an
`HAppend` instance lets `++` mean `append` for `NatList`.
:::

```lean
instance : HAppend NatList NatList NatList where
  hAppend := append
```

이제 `NatList` 안에서 `l₁ ++ l₂`는 `append l₁ l₂`를 뜻합니다.

리스트 이어 붙이기에 관한 간단한 사실 몇 가지입니다.

```lean
theorem nil_append (l : NatList) : [] ++ l = l := by rfl

theorem cons_append (n : Nat) (l₁ l₂ : NatList) :
  (n :: l₁) ++ l₂ = n :: (l₁ ++ l₂) := by rfl

example : [1, 2, 3] ++ [4, 5] = [1, 2, 3, 4, 5] := by rfl
example : [] ++ [4, 5] = [4, 5] := by rfl
example : [1, 2, 3] ++ [] = [1, 2, 3] := by rfl
```

:::slidebreak
:::

::::full
{name}`Nat`에 대한 동등성 검사 `==`도 그런 예입니다. 이 연산은 {name}`BEq`("불리언 동등성") 타입클래스에서 옵니다. 이 연산에 관해 사소하지만 편리한 사실이 하나 있습니다. 아래의 여러 증명에서 필요하게 될 이 사실은 바로 `==`가 반사적이라는 것입니다.

```lean (name := Beqrefl)
#check (BEq.refl (α := Nat))
```

```leanOutput Beqrefl
BEq.refl : ∀ (a : Nat), (a == a) = true
```

::::

::::terse
`BEq.refl : (a == a) = true` is worth knowing by name.
::::

## 머리와 꼬리

::::full
`head` 함수는 리스트의 첫 번째 원소("머리")를 반환하고, `tail`은 첫 번째 원소를 뺀 나머지 전부("꼬리")를 반환합니다. 빈 리스트에는 첫 번째 원소가 없으므로, 그런 경우에 반환할 기본값을 인자로 넘겨줍니다.
::::

```lean
def head (default : Nat) (l : NatList) : Nat :=
  match l with
  | [] => default
  | h :: _ => h
```

{name}`head`의 동작에 관한 기본 정리입니다.

```lean
theorem head_cons (h x : Nat) (t : NatList) : (h :: t).head x = h := by rfl

theorem head_nil (x : Nat) : [].head x = x := by rfl

def tail (l : NatList) : NatList :=
  match l with
  | [] => []
  | _ :: t => t
```

{name}`tail`의 동작에 관한 기본 정리입니다.

```lean
theorem tail_cons (h : Nat) (t : NatList) : (h :: t).tail = t := by rfl

theorem tail_nil : [].tail = [] := by rfl
```

:::full
그리고 몇 가지 예입니다.
```lean
example : head 0 [1, 2, 3] = 1 := by rw [head_cons]
example : head 0 [] = 0 := by rw [head_nil]
example : [1, 2, 3].tail = [2, 3] := by rw [tail_cons]
```
:::

::::quiz
다음 함수는 무엇을 할까요?

```lean
def foo (n : Nat) : NatList :=
  match n with
  | 0 => []
  | n' + 1 => (n' + 1) :: foo n'
```
::::

## 연습문제

:::suppressPreviousHeaderWhenTerse
:::

:::dev "Michael Hicks (mwhicks1)"
The exercises below are kind of massive, with many parts. Is that really what we want,
rather than separating out the graded parts into separate exercises?
:::

:::instructors
Each exercise comes with non-graded examples followed by graded tests.
We show how to rewrite with the lemmas explicitly in the first example and the fact that one can just use {tactic}`rfl` in the second (this is only visible in the solution because it would not type-check otherwise).
The point of the graded tests is nearly always to be an {tactic}`rfl` proof that relies on a correctly formulated definition.
The characterizing lemmas are provided (as statements) but not graded.
The student is expected to also use {tactic}`rfl` as it's the easiest and most idiomatic solution.
:::

::::::full
:::::exercise (rating := 2) (name := "list_funs")
아래의 `nonZeros`, `oddMembers`, `countOddMembers` 정의를 완성하세요. 이 함수들이 무엇을 해야 하는지는 보조정리와 예를 보면 알 수 있습니다.

```lean
def nonZeros (l : NatList) : NatList := solution!(
  match l with
  | [] => []
  | 0 :: t => nonZeros t
  | h :: t => h :: nonZeros t
)
```

:::autogradedHole nonZeros
:::

여러분의 정의에 대해 다음 보조정리들이 성립해야 합니다.

```lean
theorem nonZeros_cons_zero (t : NatList) :
    nonZeros (0 :: t) = nonZeros t := solution!(by rfl)

theorem nonZeros_nil :
    nonZeros [] = [] := solution!(by rfl)

theorem nonZeros_cons_nonZero (h : Nat) (t : NatList) :
    nonZeros ((h + 1) :: t) = (h + 1) :: nonZeros t := solution!(by rfl)

theorem test_nonZeros : nonZeros [0, 1, 0] = [1] := by
  solution!
    rw [nonZeros_cons_zero]
    rw [nonZeros_cons_nonZero]
    rw [nonZeros_cons_zero]
    rw [nonZeros_nil]
```

:::gradeTheorem "0.5" test_nonZeros
:::

다음 정의에서는 불리언 검사를 위한 Lean의 조건식 `bif`를 씁니다. 식 `bif b then x else y`는 `b`가 {name}`true`이면 `x`로, `b`가 {name}`false`이면 `y`로 평가됩니다. 이 식의 동작을 규정하는 보조정리는 `cond_true`와 `cond_false`입니다.

```recall
theorem Bool.cond_true {α} (x y : α) : (bif true then x else y) = x := by
  rfl
```

```recall
theorem Bool.cond_false {α} (x y : α) : (bif false then x else y) = y := by
  rfl
```

```lean
def oddMembers (l : NatList) : NatList := solution!(
  match l with
  | [] => []
  | h :: t => bif h.odd then h :: oddMembers t else oddMembers t)

theorem oddMembers_nil :
    oddMembers [] = [] := solution!(by rfl)

theorem oddMembers_cons (h : Nat) (t : NatList) :
    oddMembers (h :: t) =
      bif h.odd then h :: oddMembers t else oddMembers t :=
  solution!(by rfl)

theorem oddMembers_cons_odd (n : Nat) (l : NatList)
    (h : n.odd = true) :
    oddMembers (n :: l) = n :: oddMembers l := by
  solution!
    rw [oddMembers_cons, h, Bool.cond_true]

theorem oddMembers_cons_not_odd (n : Nat) (l : NatList)
    (h : n.odd = false) :
    oddMembers (n :: l) = oddMembers l := by
  solution!
    rw [oddMembers_cons, h, Bool.cond_false]
```

:::autogradedHole oddMembers
:::

이제 이 보조정리들을 써서 {lean}`oddMembers [1, 2]`가 {lean}`[1]`을 반환함을 증명할 수 있습니다.

```lean
example : oddMembers [1, 2] = [1] := by
  rw [oddMembers_cons_odd]
  · rw [oddMembers_cons_not_odd]
    · rw [oddMembers_nil]
    · rw [Nat.odd_def]
      rw [Nat.even_succ, Nat.even_succ, Nat.even_zero]
      rw [Bool.not_true, Bool.not_false, Bool.not_true]
  · rw [Nat.odd, Nat.even_succ, Nat.even_zero]
    rw [Bool.not_true, Bool.not_false]
```

이렇게 하면 금세 장황해집니다. 하지만 {lean}`Nat.odd 2 = false` 같은 하위 목표는 {tactic}`rfl`로 처리할 수 있습니다.

```lean
example : oddMembers [1, 2] = [1] := by
  rw [oddMembers_cons_odd]
  · rw [oddMembers_cons_not_odd]
    · rw [oddMembers_nil]
    · rfl
  · rfl
```

사실 이 증명은 전체가 단순한 계산일 뿐이므로 `rfl` 하나로 끝낼 수 있습니다. 원소와 리스트가 모두 구체적이어서, 즉 변수가 전혀 없어서 가능한 일입니다.

```lean
example : oddMembers [1, 2] = [1] := solution!(by rfl)

theorem test_oddMembers : oddMembers [0, 1, 2, 3, 0] = [1, 3] := solution!(by rfl)
```

:::gradeTheorem "0.5" test_oddMembers
:::

다음 문제인 `countOddMembers`는 재귀 대신 이미 정의한 함수를 이용해 구현해 보기를 권합니다.

```lean
def countOddMembers (l : NatList) : Nat := solution!(
  (oddMembers l).length)

example : countOddMembers [0, 1, 2, 3, 0] = 2 := solution!(by rfl)

theorem test_countOddMembers1 : countOddMembers [0, 2, 4] = 0 := solution!(by rfl)

theorem test_countOddMembers2 : countOddMembers [] = 0 := solution!(by rfl)
```

:::autogradedHole countOddMembers
:::

:::gradeTheorem "0.5" test_countOddMembers1 test_countOddMembers2
:::
:::::

:::::exercise (rating := 3) (name := "alternate") (level := Advanced)
다음 `alternate`의 정의를 완성하세요. 이 함수는 두 리스트를 하나로 엮는데, 첫 번째 리스트의 원소와 두 번째 리스트의 원소를 번갈아 가며 가져옵니다.

힌트: `alternate`를 자연스럽게 작성하는 방법 중에는, {ref "Basics"}[Basics] 장에서 언급했듯이 모든 재귀적 정의가 _구조적 재귀_여야 한다는 Lean의 요구 사항을 만족하지 못하는 것들이 있습니다. 이런 어려움에 부딪히면 두 리스트에 대해 동시에 패턴 매칭을 하는 방법을 생각해 보세요.
```lean
def alternate (l₁ l₂ : NatList) : NatList := solution!(
  match l₁, l₂ with
  | [], _ => l₂
  | _, [] => l₁
  | h₁ :: t₁, h₂ :: t₂ => h₁ :: h₂ :: alternate t₁ t₂)

```

:::autogradedHole alternate
:::

```lean
theorem test_alternate1 :
    alternate [1, 2, 3] [4, 5, 6] = [1, 4, 2, 5, 3, 6] := solution!(by rfl)

theorem test_alternate2 :
    alternate [1] [4, 5, 6] = [1, 4, 5, 6] := solution!(by rfl)

theorem test_alternate3 :
    alternate [1, 2, 3] [4] = [1, 4, 2, 3] := solution!(by rfl)

theorem test_alternate4 :
    alternate [] [20, 30] = [20, 30] := solution!(by rfl)
```

:::gradeTheorem "3/4" test_alternate1 test_alternate2 test_alternate3 test_alternate4
:::
:::::

::::::

## 개수 세기

:::suppressPreviousHeaderWhenTerse
:::

::::::full
:::::exercise (rating := 1) (name := "counting")
{name}`NatList`에 대해, 원소 `n`이 리스트에 몇 번 나타나는지 세는 함수 `count`를 정의하세요.

```lean
def count (n : Nat) (l : NatList) : Nat := solution!(
  match l with
  | [] => 0
  | h :: t => bif n == h then count n t + 1 else count n t)
```

:::autogradedHole count
:::

이제 여러분의 정의에 대해 성립해야 하는 다음 보조정리들을 증명하세요.

```lean
theorem count_nil (n : Nat) : count n [] = 0 := solution!(by rfl)

theorem count_cons_def (n h : Nat) (t : NatList) :
    count n (h :: t) =
      bif n == h then count n t + 1 else count n t := solution!(by rfl)

theorem count_cons_same (n₁ n₂ : Nat) (t : NatList)
  (h : (n₁ == n₂) = true) :
    count n₁ (n₂ :: t) = count n₁ t + 1 := by
  solution!
    rw [count_cons_def, h, cond_true]

theorem count_cons_diff (n₁ n₂ : Nat) (t : NatList)
  (h : (n₁ == n₂) = false) :
    count n₁ (n₂ :: t) = count n₁ t := by
  solution!
    rw [count_cons_def, h, cond_false]

example : count 1 [1] = 1 := by
  rw [count_cons_same] -- `h`에 대한 하위 목표가 생기며, 이 목표는 `rfl`로 닫힙니다
  · rw [count_nil]
  · rfl

example : count 2 [2, 2] = 2 := solution!(by rfl)

theorem test_count1 : count 1 [1, 1, 4] = 2 := solution!(by rfl)

theorem test_count2 : count 5 [1, 1, 4] = 0 := solution!(by rfl)
```

:::gradeTheorem "0.5" test_count1 test_count2
:::
:::::

이번에도 이 증명들은 모두 `rfl`만으로 끝낼 수 있습니다. 등식의 양변을 계산해서 같은지 확인하기만 하면 되는, 계산상으로 단순한 증명이기 때문입니다.

```lean
example : count 1 [1, 2, 3, 1, 4, 1] = 3 := solution!(by rfl)
example : count 6 [1, 2, 3, 1, 4, 1] = 0 := solution!(by rfl)
```
::::::

## 원소 여부

:::suppressPreviousHeaderWhenTerse
:::

::::::full
:::::exercise (rating := 1) (name := "membership")

```lean
def member (n : Nat) (l : NatList) : Bool := solution!(
  match l with
  | [] => false
  | h :: t => bif n == h then true else member n t)

theorem member_nil (n : Nat) : member n [] = false := solution!(by rfl)

theorem member_cons_same (n₁ n₂ : Nat) (t : NatList)
  (h : (n₁ == n₂) = true) :
    member n₁ (n₂ :: t) = true := by
  solution!
    rw [member, h, cond_true]

theorem member_cons_diff (n₁ n₂ : Nat) (t : NatList)
  (h : (n₁ == n₂) = false) :
    member n₁ (n₂ :: t) = member n₁ t := by
  solution!
    rw [member, h, cond_false]

example : member 1 [1] = true := by
  rw [member_cons_same _ _ _ (by rfl)]

example : member 2 [1] = false := solution!(by rfl)
```

:::autogradedHole member
:::

```lean
theorem test_member1 : member 1 [1, 4, 1] = true := solution!(by rfl)

theorem test_member2 : member 2 [1, 4, 1] = false := solution!(by rfl)
```

:::gradeTheorem "0.5" test_member1 test_member2
:::
:::::
::::::

## 제거

:::suppressPreviousHeaderWhenTerse
:::

::::::full
:::::exercise (rating := 3) (name := "removeOne")
연습 삼아 작성해 볼 {name}`NatList` 함수를 몇 가지 더 소개합니다.

`removeOne`을 제거할 수가 들어 있지 않은 리스트에 적용하면, 그 리스트를 바꾸지 않고 그대로 반환해야 합니다.

```lean
def removeOne (n : Nat) (l : NatList) : NatList := solution!(
  match l with
  | [] => nil
  | h :: t => bif n == h then t else h :: removeOne n t)

theorem removeOne_nil (n : Nat) : removeOne n nil = nil := solution!(by rfl)

theorem removeOne_cons_same (n₁ n₂ : Nat) (t : NatList)
  (h : (n₁ == n₂) = true) :
    removeOne n₁ (n₂ :: t) = t := by
  solution!
    rw [removeOne, h, cond_true]

theorem removeOne_cons_diff (n₁ n₂ : Nat) (t : NatList)
  (h : (n₁ == n₂) = false) :
    removeOne n₁ (n₂ :: t) = n₂ :: removeOne n₁ t := by
  solution!
    rw [removeOne, h, cond_false]
```

:::autogradedHole removeOne
:::

```lean
example : removeOne 5 [1, 5, 4] = [1, 4] := by
  rw [removeOne_cons_diff _ _ _ (by rfl)]
  rw [removeOne_cons_same _ _ _ (by rfl)]

example : count 5 (removeOne 5 [1, 5, 4]) = 0 := solution!(by rfl)

theorem test_removeOne1 : count 4 (removeOne 5 [4, 5, 1, 4]) = 2 := solution!(by rfl)

theorem test_removeOne2 : count 5 (removeOne 5 [1, 5, 5, 4]) = 1 := solution!(by rfl)
```

:::gradeTheorem "0.5" test_removeOne1 test_removeOne2
:::
:::::

:::::exercise (rating := 3) (name := "removeAll") (optional := true)


```lean
def removeAll (n : Nat) (l : NatList) : NatList := solution!(
  match l with
  | [] => []
  | h :: t => bif n == h then removeAll n t else h :: removeAll n t)

theorem removeAll_nil (n : Nat) : removeAll n [] = [] := solution!(by rfl)

theorem removeAll_cons_same (n₁ n₂ : Nat) (t : NatList)
  (h : (n₁ == n₂) = true) :
    removeAll n₁ (n₂ :: t) = removeAll n₁ t := by
  solution!
    rw [removeAll, h, cond_true]

theorem removeAll_cons_diff (n₁ n₂ : Nat) (t : NatList)
  (h : (n₁ == n₂) = false) :
    removeAll n₁ (n₂ :: t) = n₂ :: removeAll n₁ t := by
  solution!
    rw [removeAll, h, cond_false]
```


```lean
example : count 5 (removeAll 5 [5, 1]) = 0 := by
  rw [removeAll_cons_same _ _ _ (by rfl)]
  rw [removeAll_cons_diff _ _ _ (by rfl)]
  rw [removeAll_nil]
  rw [count_cons_diff _ _ _ (by rfl)]
  rw [count_nil]

example : count 5 (removeAll 5 [5, 5]) = 0 := solution!(by rfl)

theorem test_removeAll1 : count 4 (removeAll 5 [4, 5, 4]) = 2 := solution!(by rfl)

theorem test_removeAll2 : count 5 (removeAll 5 [2, 5, 5, 5, 1]) = 0 := solution!(by rfl)
```


:::::
::::::

## 포함 여부

:::suppressPreviousHeaderWhenTerse
:::

:::instructors
The following is also a valid definition because we don't provide `included_cons_def` in the student handout:
```lean
def included (l₁ l₂ : NatList) : Bool :=
  match l₁ with
  | [] => true
  | h :: t => if member h l₂ then included t (removeOne h l₂) else false
```
:::

::::::full
:::::exercise (rating := 3) (name := "included") (optional := true)
```lean
def included (l₁ l₂ : NatList) : Bool := solution!(
  match l₁ with
  | [] => true
  | h :: t => member h l₂ && included t (removeOne h l₂))
```


```lean
theorem included_nil (l₂ : NatList) : included nil l₂ = true := solution!(by rfl)
```

```lean
theorem included_cons_member (n : Nat) (l₁ l₂ : NatList)
  (h : member n l₂ = true) :
    included (cons n l₁) l₂ = included l₁ (removeOne n l₂) := by
  solution!
    rw [included, h, Bool.true_and]

theorem included_cons_nonmember (n : Nat) (l₁ l₂ : NatList)
  (h : member n l₂ = false) :
    included (cons n l₁) l₂ = false := by
  solution!
    rw [included, h, Bool.false_and]
```

```lean
example : included [1] [2, 1] = true := by
  rw [included_cons_member]
  · exact included_nil _
  · rw [member_cons_diff _ _ _ (by rfl)]
    rw [member_cons_same _ _ _ (by rfl)]

example : included [1, 1] [2, 1, 4, 1] = true := solution!(by rfl)
```

```lean
theorem test_included1 : included [1, 2] [2, 1, 4, 1] = true := solution!(by rfl)

theorem test_included2 : included [1, 2, 2] [2, 1, 4, 1] = false := solution!(by rfl)
```

:::::
::::::

# 리스트에 관한 추론

::::full
자연수에서와 마찬가지로, 리스트를 처리하는 함수에 관한 간단한 사실은 때로는 경우 분석과 재작성만으로 완전히 증명할 수 있습니다. 다음 정리가 그런 예입니다.
::::

::::terse
As with numbers, some proofs about list functions need only
rewriting.
::::

:::slidebreak
:::

:::terse
...and some need case analysis.
:::

```lean
theorem tail_length_pred (l : NatList) :
    l.length.pred = l.tail.length := by
  cases l with
  | nil       => rw [tail_nil, length_nil]; rfl
  | cons n l' => rw [tail_cons, length_cons]; rfl
```

::::full
여기서 {name}`nil` 경우가 통하는 것은 {lean}`tail [] = []`로 정의하기로 했기 때문입니다. {name}`cons` 경우에서 `n`과 `l'`이라는 두 이름이 도입된다는 점에 주목하세요. 이는 리스트의 {name}`cons` 생성자가 인자 두 개(만들어지는 리스트의 머리와 꼬리)를 받는다는 사실에 대응합니다.
::::

하지만 리스트에 관한 흥미로운 정리를 증명하려면 대개 귀납법이 필요합니다. 그 방법을 이어서 살펴보겠습니다.

::::full
(짧은 설교: 내용이 깊어질수록 증명 스크립트를 그저 _읽기만_ 해서는 별 도움이 되지 않습니다. 그보다는 Lean으로 각 증명을 한 단계씩 자세히 따라가 보면서 각 단계가 무엇을 이루는지 생각해 보는 것이 중요합니다. 그러지 않으면 연습문제에 이르렀을 때 무슨 소리인지 전혀 알 수 없게 되리라는 것은 거의 확실합니다. 더 말하지 않겠습니다.)
::::

## 리스트에 대한 귀납법

::::full
{name}`NatList` 같은 데이터 타입에 대한 귀납법에 의한 증명은 표준적인 자연수 귀납법보다 조금 덜 익숙하지만, 아이디어는 똑같이 간단합니다. 각 `inductive` 선언은 선언된 생성자들로 쌓아 올릴 수 있는 데이터 값들의 집합을 정의합니다. 예를 들어 불리언은 {name}`true`이거나 {name}`false`이고, 자연수는 {lean}`0`이거나 다른 자연수에 {name}`Nat.succ`을 적용한 것이며, 리스트는 {lean}`[]`이거나 자연수 하나와 리스트 하나에 `::`를 적용한 것입니다. 게다가 선언된 생성자들을 서로에게 적용한 것이 귀납적으로 정의된 집합의 원소가 가질 수 있는 _유일한_ 모양입니다.

이 마지막 사실에서 곧바로 귀납적으로 정의된 집합에 관해 추론하는 방법이 나옵니다. 자연수는 {lean}`0`이거나 어떤 _더 작은_ 자연수에 {lean}`Nat.succ`을 적용한 것이고, 리스트는 {lean}`[]`이거나 어떤 자연수와 어떤 _더 작은_ 리스트에 `::`를 적용한 것이며, 다른 타입도 마찬가지입니다. 따라서 리스트 `l`을 언급하는 어떤 명제 `P`를 염두에 두고 `P`가 _모든_ 리스트에 대해 성립함을 논증하고 싶다면, 다음과 같이 추론할 수 있습니다.

- 먼저, `l`이 {lean}`[]`일 때 `P`가 `l`에 대해 참임을 보입니다.
- 그다음, 어떤 자연수 `n`과 어떤 더 작은 리스트 `l'`에 대해 `l`이 `n :: l'`일 때, `P`가 `l'`에 대해 참이라고 가정하고 `P`가 `l`에 대해 참임을 보입니다.

더 큰 리스트는 언제나 더 작은 리스트로 쪼갤 수 있고 결국에는 {lean}`[]`에 이르므로, 이 두 논증을 합치면 모든 리스트 `l`에 대해 `P`가 참임이 확립됩니다.

구체적인 예를 들어 보겠습니다.
::::

::::terse
Lean generates an induction principle for every `inductive`
definition, including lists.  We can use the {tactic}`induction` tactic on
lists to prove things like the associativity of list-append...
::::

```lean
theorem append_assoc (l₁ l₂ l₃ : NatList) :
    (l₁ ++ l₂) ++ l₃ = l₁ ++ (l₂ ++ l₃) := by
  induction l₁ with
  | nil =>
    rw [nil_append, nil_append]
  | cons n l₁' ih =>
    rw [cons_append, cons_append, cons_append, ih]
```

:::slidebreak
:::

:::terse
For comparison, here is an informal proof of the same theorem.
:::

_정리_: 모든 리스트 `l₁`, `l₂`, `l₃`에 대해 다음이 성립합니다.

```display
(l₁ ++ l₂) ++ l₃ = l₁ ++ (l₂ ++ l₃).
```

_증명_: `l₁`에 대한 귀납법으로 증명합니다.

- 먼저 `l₁ = []`인 경우를 생각해 봅시다. 우리는 다음을 보여야 합니다.

```display
([] ++ l₂) ++ l₃ = [] ++ (l₂ ++ l₃),
```

  이는 `append`의 정의에서 바로 따라 나옵니다.

- 다음으로 `l₁ = n :: l₁'`이라고 합시다. 그러면 다음과 같은 귀납 가설을 얻습니다.

```display
(l₁' ++ l₂) ++ l₃ = l₁' ++ (l₂ ++ l₃)
```

우리는 다음을 보여야 합니다.

```display
((n :: l₁') ++ l₂) ++ l₃ = (n :: l₁') ++ (l₂ ++ l₃).
```

`append`의 정의에 따라, 이는 다음 식에서 따라 나옵니다.

```display
n :: ((l₁' ++ l₂) ++ l₃) = n :: (l₁' ++ (l₂ ++ l₃)),
```

그리고 이 식은 귀납 가설에서 곧바로 얻어집니다. ∎

### 진술 일반화하기

::::full
어떤 상황에서는 진술을 귀납법으로 증명하기 위해 그 진술을 일반화해야 합니다. 직관적으로 말하면, 그 이유는 더 일반적인 진술이 더 일반적인(더 강한) 귀납 가설도 낳기 때문입니다. 다음 진술은 참이지만, 곧바로 증명할 수는 없습니다.
::::

::::terse
Sometimes statements need to be generalized to prove them
by induction:
::::

```lean +error (name := st)
theorem replicate_append_fail (c n : Nat) :
    replicate n c ++ replicate n c = replicate n (c + c) := by
  induction c with
  | zero => rw [replicate_zero, nil_append]
  | succ c' ih =>
    rw [replicate_succ, cons_append]
    -- 이제 막힌 것 같습니다.
    -- `ih`는 `c' + c'`에만 쓸 수 있는데,
    -- 우리에게 필요한 것은 `c' + 1 + (c' + 1)`입니다.
```

```leanOutput st
unsolved goals
case succ
n c' : Nat
ih : replicate n c' ++ replicate n c' = replicate n (c' + c')
⊢ n :: replicate n c' ++ (n :: replicate n c') = replicate n (c' + 1 + (c' + 1))
```

::::full
더 일반적인 귀납 가설을 얻으려면 다음과 같이 일반화하면 됩니다.
::::

:::terse
A generalization that gives a stronger induction hypothesis:
:::

```lean
theorem replicate_append_general (c₁ c₂ n : Nat) :
    replicate n c₁ ++ replicate n c₂ = replicate n (c₁ + c₂) := by
  induction c₁ with
  | zero =>
    rw [replicate_zero, Nat.zero_add, nil_append]
  | succ c1' ih =>
    rw [Nat.add_right_comm, replicate_succ, replicate_succ, cons_append, ih]
```

그런 다음, 이 더 일반적인 정리를 이용해 원래의 목표를 증명할 수 있습니다.

```lean
theorem replicate_append (c n : Nat) :
    replicate n c ++ replicate n c = replicate n (c + c) := by
  exact replicate_append_general c c n
```

### 리스트 뒤집기

::::full
리스트에 대한 귀납적 증명의 조금 더 복잡한 예로, {name}`append`를 써서 리스트를 뒤집는 함수 `reverse`를 다음과 같이 정의했다고 합시다.
::::

:::terse
A more interesting example of induction over lists:
:::

```lean
def reverse (l : NatList) : NatList :=
  match l with
  | [] => []
  | h :: t => t.reverse ++ [h]

theorem reverse_nil : [].reverse = [] := by rfl

theorem reverse_cons (h : Nat) (t : NatList) : (h :: t).reverse = t.reverse ++ [h] := by rfl

example : [1, 2, 3].reverse = [3, 2, 1] := by rfl

example : [].reverse = [] := by rfl
```

::::full
리스트를 뒤집어도 길이가 변하지 않음을 증명해 봅시다. 첫 시도는 후자 경우에서 막힙니다...
::::

:::slidebreak
:::

:::terse
Let's try to prove {lean}`∀ l : NatList, length (reverse l) = length l`.
:::

```lean +error (name := st2)
example (l : NatList) :
    l.reverse.length = l.length := by
  induction l with
  | nil => rw [reverse_nil]
  | cons n l' ih =>
    rw [reverse_cons]
    -- 이제 막힌 것 같습니다. 목표에는 `++`가 들어 있지만,
    -- 바로 앞의 문맥에도 전역 환경에도
    -- 쓸 만한 등식이
    -- 하나도 없습니다!
```

```leanOutput st2
unsolved goals
case cons
n : Nat
l' : NatList
ih : l'.reverse.length = l'.length
⊢ (l'.reverse ++ [n]).length = (n :: l').length
```

::::full
진전을 이루기 위한 첫 시도는 지금 이 지점에서 부족한 진술을 그대로 증명하는 것입니다. 하지만 이 시도는 귀납 가설이 충분히 일반적이지 않아서 실패합니다.
::::

```lean -keep +error (name := st3)
theorem length_append_succ (l : NatList) (n : Nat) :
    (l.reverse ++ [n]).length = l.reverse.length + 1 := by
  induction l with
  | nil =>
    rw [reverse_nil, nil_append, length_cons, length_nil]
  | cons m l' ih =>
    rw [reverse_cons]
    -- `ih`를 적용할 수 없음
```

```leanOutput st3
unsolved goals
case cons
n m : Nat
l' : NatList
ih : (l'.reverse ++ [n]).length = l'.reverse.length + 1
⊢ (l'.reverse ++ [m] ++ [n]).length = (l'.reverse ++ [m]).length + 1
```

::::full
알고 보면 위의 보조정리는 필요 이상으로 구체적입니다. 이 보조정리를 강화해서 뒤집힌 리스트뿐 아니라 일반적인 리스트에도 통하게 만들 수 있습니다.
::::

```lean
theorem append_length_succ (l : NatList) (n : Nat) :
    (l ++ [n]).length = l.length + 1 := by
  induction l with
  | nil => rw [nil_append, length_cons]
  | cons m l' ih =>
    rw [cons_append, length_cons, ih, length_cons]
```

:::slidebreak
:::

이제 주된 정리를 증명할 수 있습니다.

```lean
theorem length_reverse (l : NatList) :
    l.reverse.length = l.length := by
  induction l with
  | nil => rw [reverse_nil]
  | cons n l' ih =>
    rw [reverse_cons, append_length_succ, ih, length_cons]
```

:::slidebreak
:::

_임의의_ 두 리스트를 이어 붙인 결과의 길이를 알려 주는 더 일반적인 형태도 증명할 수 있습니다. {lean}`length_reverse`를 증명할 때 {lean}`append_length_succ` 대신 이 정리를 써도 됩니다.

```lean
theorem length_append (l₁ l₂ : NatList) :
    (l₁ ++ l₂).length = l₁.length + l₂.length := by
  workinclass!
    induction l₁ with
    | nil => rw [nil_append, length_nil, Nat.zero_add]
    | cons n l₁' ih =>
      rw [cons_append, length_cons, ih, length_cons, Nat.succ_add]
```

:::::terse
::::quiz
To prove the following theorem, which tactics will we need besides
{tactic}`intro`, {tactic}`rw`, and {tactic}`rfl`?

(A) none

(B) {tactic}`cases`

(C) {tactic}`induction` on `n`

(D) {tactic}`induction` on `l`

(E) can't be done with the tactics we've seen.

```display
example (n : Nat) (l : NatList) :
    replicate n 0 = l → l.length = 0
```

:::quizSolution
```lean
theorem foo1 (n : Nat) (l : NatList) :
    replicate n 0 = l → l.length = 0 := by
  intro h
  rw [← h, replicate_zero, length_nil]
```
:::
::::

::::quiz
What about the next one?

```display
example (n m : Nat) : (replicate n m).length = m
```

To prove the following theorem, which tactics will we need besides
{tactic}`intro`, {tactic}`rw`, and {tactic}`rfl`?

(A) none

(B) {tactic}`cases`

(C) {tactic}`induction` on `n`

(D) {tactic}`induction` on `m`

(E) can't be done with the tactics we've seen.

:::quizSolution
```lean
example (n m : Nat) : (replicate n m).length = m := by
  induction m with
  | zero       => rw [replicate_zero, length_nil]
  | succ m' ih => rw [replicate_succ, length_cons, ih]
```
:::
::::

:::::

::::full
비교를 위해 이 두 정리 `length_append`와 `length_reverse`의 비형식적 증명을 보이겠습니다.

_정리_: 모든 리스트 `l₁`과 `l₂`에 대해 다음이 성립합니다.

```display
(l₁ ++ l₂).length = l₁.length + l₂.length.
```

_증명_: `l₁`에 대한 귀납법으로 증명합니다.

- 먼저 `l₁ = []`인 경우를 생각해 봅시다. 우리는 다음을 보여야 합니다.

```display
([] ++ l₂).length = [].length + l₂.length,
```

  이는 `length`, `++`, `+`의 정의에서 바로 따라 나옵니다.

- 다음으로 `l₁ = n :: l₁'`이고 다음이 성립한다고 합시다.

```display
(l₁' ++ l₂).length = l₁'.length + l₂.length
```

우리는 다음을 보여야 합니다.

```display
((n :: l₁') ++ l₂).length = (n :: l₁').length + l₂.length.
```

이는 `length`와 `++`의 정의, 그리고 귀납 가설에서 바로 따라 나옵니다. ∎

_정리_: 모든 리스트 `l`에 대해 `l.reverse.length = l.length`입니다.

_증명_: `l`에 대한 귀납법으로 증명합니다.

- 먼저 `l = []`인 경우를 생각해 봅시다. 우리는 다음을 보여야 합니다.

```display
[].reverse.length = [].length,
```

  이는 `length`와 `reverse`의 정의에서 바로 따라 나옵니다.

- 다음으로 `l = n :: l'`이고 다음이 성립한다고 합시다.

```display
l'.reverse.length = l'.length
```

우리는 다음을 보여야 합니다.

```display
(n :: l').reverse.length = (n :: l').length.
```

`reverse`의 정의에 따라, 이는 다음 식에서 따라 나옵니다.

```display
(l'.reverse ++ [n]).length = l'.length + 1,
```

그리고 이 식은 앞의 보조정리에 따라 다음 식과 같습니다.

```display
l'.reverse.length + [n].length = l'.length + 1.
```

이는 귀납 가설과 `length`의 정의에서 바로 따라 나옵니다. ∎

이런 증명 스타일은 꽤 장황하고 지나치게 꼼꼼합니다. 이런 증명을 몇 개 읽고 나면, 세부 사항은 덜 적고(필요하면 머릿속이나 연습장에서 쉽게 채울 수 있는 것들입니다) 자명하지 않은 단계만 강조하는 증명이 더 따라가기 쉽다고 느낄 수도 있습니다. 이렇게 더 압축된 스타일로 쓰면 위의 증명은 다음과 같을 것입니다.

_정리_: 모든 리스트 `l`에 대해 `l.reverse.length = l.length`입니다.

_증명_: 먼저 `l₁`에 대한 간단한 귀납법으로, 임의의 `l₁`과 `l₂`에 대해 `(l₁ ++ l₂).length = l₁.length + l₂.length`임을 확인합니다. 그러면 주된 성질은 `l`에 대한 귀납법으로 따라 나오는데, `l = n' :: l'`인 경우에서 앞에서 확인한 사실과 귀납 가설을 함께 사용합니다. ∎

주어진 상황에서 어떤 스타일이 나은지는 예상 독자가 얼마나 숙련되었는지, 그리고 지금 다루는 증명이 독자에게 이미 익숙한 증명과 얼마나 비슷한지에 달려 있습니다. 지금 우리의 목적에는 더 꼼꼼한 스타일이 좋은 기본값입니다. 세부 사항을 최대한 명확히 하려 하고 있기 때문입니다.
::::

## 리스트 연습문제, 1부

:::suppressPreviousHeaderWhenTerse
:::

::::::full
:::::exercise (rating := 3) (name := "list_exercises")
리스트를 좀 더 연습해 봅시다.

```lean
theorem append_nil (l : NatList) :
    l ++ [] = l := by
  solution!
    induction l with
    | nil => rw [nil_append]
    | cons n l' ih =>
      rw [cons_append, ih]
```

:::gradeTheorem "0.5" append_nil
:::

```lean
theorem reverse_append (l₁ l₂ : NatList) :
    (l₁ ++ l₂).reverse = l₂.reverse ++ l₁.reverse := by
  solution!
    induction l₁ with
    | nil => rw [nil_append, reverse_nil, append_nil]
    | cons x l₁' ih =>
      rw [cons_append, reverse_cons, ih, reverse_cons, append_assoc]
```

:::gradeTheorem "0.5" reverse_append
:::

_대합(involution)_은 자기 자신이 역함수인 함수입니다. 즉 함수를 두 번 적용하면 원래 입력이 나옵니다.

```lean
theorem reverse_involutive (l : NatList) :
    l.reverse.reverse = l := by
  solution!
    induction l with
    | nil => rw [reverse_nil, reverse_nil]
    | cons n l' ih =>
      rw [reverse_cons, reverse_append, ih]
      rw [reverse_cons, reverse, nil_append, cons_append, nil_append]
```

:::gradeTheorem "0.5" reverse_involutive
:::

다음 문제에는 짧은 해답이 있습니다. 증명이 꼬이기 시작한다면 한발 물러서서 더 간단한 방법을 찾아보세요.

```lean
theorem append_assoc4 (l₁ l₂ l₃ l4 : NatList) :
    l₁ ++ (l₂ ++ (l₃ ++ l4)) = ((l₁ ++ l₂) ++ l₃) ++ l4 := by
  solution!
    rw [append_assoc, append_assoc]
```

:::gradeTheorem "0.5" append_assoc4
:::

여러분이 구현한 {name}`nonZeros`에 관한 연습문제입니다.

```lean
theorem nonZeros_append (l₁ l₂ : NatList) :
    nonZeros (l₁ ++ l₂) = (nonZeros l₁) ++ (nonZeros l₂) := by
  solution!
    induction l₁ with
    | nil => rw [nonZeros_nil, nil_append, nil_append]
    | cons n l₁' ih =>
      cases n with
      | zero =>
        rw [nonZeros_cons_zero, ← ih, cons_append, nonZeros_cons_zero]
      | succ n' =>
        rw [cons_append, nonZeros_cons_nonZero, nonZeros_cons_nonZero, ih, cons_append]
```

:::gradeTheorem 1 nonZeros_append
:::
:::::

:::::exercise (rating := 2) (name := "beq")
자연수 리스트가 같은지 비교하는 `beq`의 정의를 채우세요. 그리고 모든 리스트 `l`에 대해 `beq l l`이 `true`를 내놓음을 증명하세요.

```lean
def beq (l₁ l₂ : NatList) : Bool := solution!(
  match l₁, l₂ with
  | [], [] => true
  | h₁ :: t₁, h₂ :: t₂ => (h₁ == h₂) && beq t₁ t₂
  | _, _ => false)

theorem beq_nil : beq [] [] = true := solution!(by rfl)

theorem beq_cons_same (h₁ h₂ : Nat) (t₁ t₂ : NatList)
  (h : (h₁ == h₂) = true) :
    beq (h₁ :: t₁) (h₂ :: t₂) = beq t₁ t₂ := by
  solution!
    rw [beq, h, Bool.true_and]

theorem beq_cons_diff (h₁ h₂ : Nat) (t₁ t₂ : NatList)
  (h : (h₁ == h₂) = false) :
    beq (h₁ :: t₁) (h₂ :: t₂) = false := by
  solution!
    rw [beq, h, Bool.false_and]

example : beq [] [] = true := solution!(by rfl)
example : beq [1, 2, 3] [1, 2, 3] = true := solution!(by rfl)
example : beq [1, 2, 3] [1, 2, 4] = false := by
  solution!
    rw [beq_cons_same _ _ _ _ (by rfl)]
    rw [beq_cons_same _ _ _ _ (by rfl)]
    rw [beq_cons_diff _ _ _ _ (by rfl)]

theorem beq_refl (l : NatList) :
    beq l l = true := by
  solution!
    induction l with
    | nil => rw [beq_nil]
    | cons n l' ih =>
      rw [beq_cons_same _ _ _ _ (BEq.refl n)]
      exact ih
```

:::autogradedHole beq
:::

:::gradeTheorem 2 beq_refl
:::
:::::

::::::

## 리스트 연습문제, 2부

:::suppressPreviousHeaderWhenTerse
:::

```lean
open NatList
```

:::dev "Niklas Halonen (xhalo32)" PotentialImprovement
Using `rfl` to prove `Nat.ble 1 (count 1 l + 1) = true` in the following `count_member_nonZero` exercise feels like defeq abuse.
However, `Nat.ble` doesn't seem to have characterizing lemmas:
```
theorem _root_.Nat.ble_zero (m : Nat) : Nat.ble 0 m = true := by rfl
theorem _root_.Nat.ble_succ_zero (m : Nat) :
  Nat.ble (m + 1) 0 = false := by rfl
theorem _root_.Nat.ble_succ_succ (m n : Nat) (h : Nat.ble m n = true) :
  Nat.ble (m + 1) (n + 1) = true := h
theorem count_member_nonzero (l : NatList) :
    Nat.ble 1 (count 1 (1 :: l)) = true := by
  solution!
    rw [count_cons_same (by rfl)]
    rw [Nat.ble_succ_succ]
    rw [Nat.ble_zero]
theorem ble_n_Sn (n : Nat) :
    Nat.ble n (n + 1) = true := by
  induction n with
  | zero       =>
    exact Nat.ble_zero _
  | succ n' ih =>
    rw [Nat.ble_succ_succ]
    exact ih
```
:::

::::::full
위에서 여러분이 작성한 정의에 관해 증명해 볼 작은 정리 몇 가지입니다.

:::::exercise (rating := 1) (name := "count_member_nonZero")
```lean
theorem count_member_nonZero (l : NatList) :
    Nat.ble 1 (count 1 (1 :: l)) = true := by
  solution!
    rw [count_cons_same] <;> rfl
```
:::gradeTheorem 1 count_member_nonZero
:::
:::::

`Nat.ble`에 관한 아래 보조정리가 이어지는 연습문제에서 도움이 될 수 있습니다(뒤의 장들에서도 유용하게 쓰입니다).

```lean
theorem ble_self_succ (n : Nat) :
    Nat.ble n (n + 1) = true := by
  induction n with
  | zero       => rfl
  | succ n' ih => rw [Nat.ble]; exact ih
```

::::::

::::dev "Daniel Sainati (dsainati)" PotentialImprovement

There is a nicer solution to this exercise that doesn't require the contrived
theorem statement that has 0s instead of arbitrary numbers. The only issue
is that it requires using case analysis on an expression (n == n') instead
of a variable. I think we should probably teach this by this point anyway, so if we do,
then we can use the following exercise instead of the one we currently have.

```lean
theorem remove_does_not_increase_count' (n : Nat) (l : NatList) :
    Nat.ble (count n (removeOne n l)) (count n l) = true := by
  solution!
    induction l with
    | nil =>
      rw [removeOne_nil, count_nil]
      rfl
    | cons n' s' ih =>
        cases h : (n == n') with
        | false =>
          rw [removeOne_cons_diff _ _ _ h, count_cons_diff _ _ _ h, count_cons_diff _ _ _ h]
          exact ih
        | true =>
          rw [removeOne_cons_same _ _ _ h, count_cons_same _ _ _ h, ble_self_succ]
```
::::

::::::full
:::::exercise (rating := 3) (name := "remove_does_not_increase_count") (level := Advanced)
```lean
theorem remove_does_not_increase_count (l : NatList) :
    Nat.ble (count 0 (removeOne 0 l)) (count 0 l) = true := by
  solution!
    induction l with
    | nil =>
      rw [removeOne_nil, count_nil]
      rfl
    | cons n s' ih =>
      cases n with
      | zero =>
        rw [removeOne_cons_same _ _ _ (by rfl), count_cons_same _ _ _ (by rfl), ble_self_succ]
      | succ n' =>
        rw [removeOne_cons_diff _ _ _ (by rfl), count_cons_diff _ _ _ (by rfl), count_cons_diff _ _ _ (by rfl)]
        exact ih
```
:::gradeTheorem 3 remove_does_not_increase_count
:::
:::::

:::::exercise (rating := 3) (name := "count_append") (optional := true) (manual := true)
함수 {name}`count`와 {name}`append`가 들어가는 리스트에 관한 흥미로운 정리 `count_append`를 적고, 증명하세요. (증명이 얼마나 어려운지는 `count`를 어떻게 정의했느냐에 따라 달라질 수 있습니다!)

:::dev "Andrew Tolmach (AndrewTolmach)" PotentialImprovement
This is the obvious theorem, and everyone came up with
it.  But how hard it is to prove (in terms of Rocq mechanics)
depends critically on how the student defined `count` -- the
solution for which has not been given at this point, and is not so
obvious. BCP 9/16: For the moment, I've just added an explicit
warning to this effect - not sure whether we can do better. (Is
there a hint we could give about how count should have been
defined, to make this easier?  There's no problem giving a hint
here, since they'll already have solved the count exercise once
before getting to this point.) MRC 1/19: The proof uses `cases`
on a term that is not merely an identifier. That usage has not
been introduced yet. APT 21: Added a hint about that. MRC 2/22:
Even if the exercise is optional, it ought to be solvable with
the material introduced thus far. It is not. I note that BCP
has rejected the proof in the exercise above for `count_removeOne`
because it uses `cases` on a term rather than identifier.
:::

:::dev "Niklas Halonen (xhalo32)" PotentialImprovement
`cases`, `induction`, `if` and `match` all support naming.
One can write `match hv : (v == h) with` instead of `cases hv : (v == h) with`, or even
```
if hv : (v == h) then
  rw [count_cons_same _ _ _ hv, count_cons_same _ _ _ hv, Nat.succ_cons, ← ih]
else
  rw [Bool.not_eq_true] at hv
  rw [count_cons_diff _ _ _ hv, count_cons_diff _ _ _ hv]
  exact ih
```
in the following exercise.

More information in the reference: <https://lean-lang.org/doc/reference/latest/find/?domain=Verso.Genre.Manual.section&name=pattern-matching>
:::

:::solution
```lean
theorem count_append (l₁ l₂ : NatList) (n : Nat) :
    count n (l₁ ++ l₂) = (count n l₁) + (count n l₂) := by
  induction l₁ with
  | nil =>
    rw [nil_append, count_nil, Nat.zero_add]
  | cons h s1' ih =>
    rw [cons_append]
    cases hv : (n == h) with
    | false =>
      rw [count_cons_diff _ _ _ hv, count_cons_diff _ _ _ hv]
      exact ih
    | true =>
      rw [count_cons_same _ _ _ hv, count_cons_same _ _ _ hv, Nat.succ_add, ← ih]
```
:::
:::::

:::::exercise (rating := 3) (name := "involutive_injective") (level := Advanced)
모든 대합이 단사임을 증명하세요.

대합은 위의 {name}`reverse_involutive`에서 정의했습니다. _단사_ 함수는 일대일 함수입니다. 즉 서로 다른 입력을 서로 다른 출력으로 보내며, 충돌이 전혀 없습니다.

```lean
theorem involutive_injective (f : Nat → Nat)
  (hInv : ∀ n : Nat, n = f (f n)) :
    (∀ n₁ n₂ : Nat, f n₁ = f n₂ → n₁ = n₂) := by
  solution!
    intro n₁ n₂ h
    rw [hInv n₁, hInv n₂, h]
```

:::gradeTheorem 3 involutive_injective
:::
:::::

:::::exercise (rating := 2) (name := "reverse_injective") (level := Advanced)
{name}`reverse`가 단사임을 증명하세요. 귀납법으로 증명하지는 마세요. 그렇게 하면 어렵습니다. 그 대신 {name}`involutive_injective`에서 썼던 증명 기법을 다시 쓰세요. (단, 그 연습문제를 보조정리로 직접 쓰려고 하지는 마세요. 타입이 다릅니다!)

```lean
theorem reverse_injective (l₁ l₂ : NatList)
    (h : l₁.reverse = l₂.reverse) : l₁ = l₂ := by
  solution!
    rw [← reverse_involutive l₁, ← reverse_involutive l₂, h]
```

:::gradeTheorem 2 reverse_injective
:::
:::::
::::::

# 옵션

:::dev "Mike Hicks (mwhicks1)" PotentialImprovement
The `nth` name is not idiomatic in Lean. A better choice would be `get`,
which is what it was before `getElem` became the norm. Change here and
in Poly, and then again in Tactics.
:::

::::full
어떤 리스트의 `n`번째 원소를 반환하는 함수를 작성하고 싶다고 합시다. 이 함수에 {lean}`NatList → Nat → Nat` 타입을 준다면, 리스트가 너무 짧을 때 반환할 수를 하나 정해 두어야 합니다...
::::

:::terse
Suppose we'd like a function to retrieve the `n`th element
of a list.  What to do if the list is too short?
:::

```lean
def nthBad (l : NatList) (n : Nat) : Nat :=
  match l with
  | [] => 42
  | a :: l' => match n with
    | 0 => a
    | n' + 1 => nthBad l' n'
```

:::slidebreak
:::

::::full
이 해법은 그다지 좋지 않습니다. 경우에 따라서는 기본값인 `42`가 입력 리스트에 들어 있을 수도 있어서, 이 값만으로는 `n`이 리스트의 길이보다 컸다는 것을 분명하게 나타낼 수 없기 때문입니다. 더 나은 대안은 반환 타입을 바꿔서 오류 값도 가능한 결과로 포함하는 것입니다. 이 새 타입을 `NatOption`이라고 부르겠습니다.
::::

:::terse
The solution: return a `NatOption`.
:::

```lean
end NatList
```

```lean
inductive NatOption : Type where
  | some (n : Nat)
  | none
```

```lean
namespace NatList
```

::::full
이제 위의 {name}`nthBad` 정의를 고쳐서, 리스트가 너무 짧으면 {name}`NatOption.none`을 반환하고, 리스트에 원소가 충분히 있고 `n` 위치에 `a`가 있으면 `some a`를 반환하게 할 수 있습니다. 오류가 날 수 있다는 것을 나타내기 위해 이 새 함수를 `nth?`라고 부르겠습니다.
::::

```lean
def nth? (l : NatList) (n : Nat) : NatOption :=
  match l with
  | [] => .none
  | a :: l' => match n with
    | 0 => .some a
    | n' + 1 => nth? l' n'

example : nth? [4, 5, 6, 7] 0 = .some 4 := by rfl
example : nth? [4, 5, 6, 7] 3 = .some 7 := by rfl
example : nth? [4, 5, 6, 7] 9 = .none := by rfl
```

::::full
아래 함수는 {name}`NatOption`에서 {name}`Nat`을 꺼내며, `none` 경우에는 넘겨받은 기본값을 반환합니다.
::::

```lean
def NatOption.elim (d : Nat) (o : NatOption) : Nat :=
  match o with
  | .some n => n
  | .none => d

theorem NatOption.elim_none (d : Nat) : elim d .none = d := by rfl

theorem NatOption.elim_some (d₁ d₂ : Nat) : elim d₁ (.some d₂) = d₂ := by rfl
```

::::::full
:::::exercise (rating := 2) (name := "head?")
같은 아이디어를 써서 앞에서 본 {name}`head` 함수를 고쳐, {name}`nil` 경우를 위한 기본 원소를 넘기지 않아도 되게 하세요.

```lean
def head? (l : NatList) : NatOption := solution!(
  match l with
  | [] => .none
  | h :: _ => .some h)

example : head? [] = .none := solution!(by rfl)
theorem test_head?1 : head? [1] = .some 1 := solution!(by rfl)
theorem test_head?2 : head? [5, 6] = .some 5 := solution!(by rfl)
```

:::autogradedHole head?
:::

:::solution
```lean
theorem head?_nil : head? [] = .none := solution!(by rfl)

theorem head?_cons (h : Nat) (t : NatList) : head? (h :: t) = .some h := solution!(by rfl)
```
:::

:::gradeTheorem 1 test_head?1 test_head?2
:::
:::::

:::::exercise (rating := 1) (name := "option_elim_head?") (optional := true)
이 연습문제는 새로 만든 `head?`를 예전의 `head`와 연결합니다.

```lean
theorem option_elim_head? (l : NatList) (default : Nat) :
    head default l = NatOption.elim default (head? l) := by
  solution!
    cases l with
    | nil => rw [head?_nil, NatOption.elim_none, head_nil]
    | cons n l' =>
      rw [head_cons, head?_cons, NatOption.elim_some]
```

:::::

::::::

```lean
end NatList
```

::::hide
```
/- SOONER: NDS
   We would like to properly introduce the fact that multiple induction
   hypotheses may be available. We will be experimenting with introducing
   it in \CHAP{IndProp}, but if it turns out to be unsatisfactory, we may want
   to reconsider introducing this concept here. -/
/- Demonstrates the fact that, when a type has multiple
    sub-components (children?"smaller instances"?recursive instances?),
    then one gets one induction hypothesis per component, and that these
    get introduced right after said component (instead of all at the end). -/

inductive BinTree where
| leaf (n: Nat)
| fork (l: BinTree) (r: BinTree)

def mirror(t: BinTree): BinTree :=
  match t with
  | .leaf v => .leaf v
  | .fork l r => .fork (mirror r) (mirror l)

theorem mirror_involutive : ∀ t, t = mirror (mirror t) := by
  intro t
  induction t with
  | leaf => rw [mirror]
  | fork l r ihl ihr =>
    rw [mirror, ←ihl, ←ihr]

def size (t: BinTree): Nat :=
  match t with
  | .leaf _ => 1
  | .fork l r => 1 + size l + size r

theorem mirror_size t : size t = size (mirror t) := by
  induction t with
  | leaf => rw [size, mirror]
  | fork l r ihl ihr =>
    rw [size, mirror, ←ihl, ←ihr]
    have h: size l + size r = size r + size l := by
      rw [Nat.add_comm]
    rw [Nat.add_assoc, Nat.add_assoc, h]
```
::::

# 부분 맵

Lean에서 자료 구조를 어떻게 정의할 수 있는지 보여 주는 마지막 예로, 대부분의 프로그래밍 언어에 있는 맵이나 사전 자료 구조와 비슷한 간단한 _부분 맵_ 데이터 타입을 소개합니다.

먼저 부분 맵의 "키" 역할을 할 새 타입 `MyId`를 정의합니다.

```lean
structure MyId where
  val : Nat
```

내부적으로 {name}`MyId`는 그저 수 하나일 뿐입니다. 각 {name}`Nat`을 감싸서 별도의 타입을 도입하면 정의를 읽기 쉬워지고, 나중에 원한다면 표현을 바꿀 수 있는 유연성도 생깁니다.

:::slidebreak
:::

{name}`MyId`에 대한 동등성 검사도 필요합니다.

```lean
def MyId.beq (x₁ x₂ : MyId) : Bool :=
  x₁.val == x₂.val
```

:::::exercise (rating := 1) (name := "MyId.beq_refl") (checkVisibility := false)
```lean
theorem MyId.beq_refl (x : MyId) : MyId.beq x x = true := by
  solution!
    rw [beq, BEq.refl]
```

:::gradeTheorem 1 MyId.beq_refl
:::
:::::

:::slidebreak
:::

이제 부분 맵의 타입을 정의합니다.

```lean
inductive PartialMap : Type where
  | empty : PartialMap
  | record (i : MyId) (n : Nat) (m : PartialMap) : PartialMap
```

::::full
이 선언은 이렇게 읽을 수 있습니다. "`PartialMap`을 만드는 방법은 두 가지다. 생성자 `empty`를 써서 빈 부분 맵을 나타내거나, 생성자 `record`를 키, 값, 기존의 `PartialMap`에 적용해서 키-값 대응이 하나 더 추가된 `PartialMap`을 만드는 것이다."
::::

```lean
namespace PartialMap
```

:::slidebreak
:::

`update` 함수는 부분 맵에서 주어진 키의 항목을 새 항목으로 가려서 덮어씁니다(주어진 키가 아직 없다면 그냥 새 항목을 추가합니다).

```lean
def update (d : PartialMap) (x : MyId) (value : Nat) : PartialMap :=
  record x value d
```

::::full
마지막으로 `find` 함수는 {name}`PartialMap`에서 주어진 키를 찾습니다. 키를 찾지 못하면 {name}`none`을 반환하고, 키가 `val`에 연관되어 있으면 `some val`을 반환합니다. 같은 키가 여러 값에 대응되어 있다면 `find`는 처음 만나는 값을 반환합니다.
::::

:::slidebreak
:::

:::terse
We can define functions on `PartialMap`s by pattern matching.
:::

```lean
def find (x : MyId) (d : PartialMap) : NatOption :=
  match d with
  | empty => .none
  | record y n d' =>
    bif MyId.beq x y then .some n
    else find x d'
```

::::quiz
다음 주장은 참일까요, 거짓일까요?

```leanTerm
∀ (d : PartialMap) (x : MyId) (n : Nat),
-----------------------------------------
  find x (update d x n) = .some n
```

(A) 참
(B) 거짓
(C) 잘 모르겠음


:::solution
```lean
example (d : PartialMap) (x : MyId) (n : Nat) :
    find x (update d x n) = .some n := by
  rw [update, find, MyId.beq_refl, Bool.cond_true]
```
:::
::::

::::quiz
다음 주장은 참일까요, 거짓일까요?

```leanTerm
∀ (d : PartialMap) (x y : MyId) (o : Nat)
  (h : MyId.beq x y = false),
-----------------------------------------
  find x (update d y o) = find x d
```

(A) 참
(B) 거짓
(C) 잘 모르겠음

:::solution
```lean
example (d : PartialMap) (x y : MyId) (o : Nat)
    (h : MyId.beq x y = false) :
    find x (update d y o) = find x d := by
  rw [update, find, h, Bool.cond_false]
```
:::
::::

::::::full
:::::exercise (rating := 1) (name := "update_eq")
```lean
theorem update_eq (d : PartialMap) (x : MyId) (n : Nat) :
    find x (update d x n) = .some n := by
  solution!
    rw [update, find, MyId.beq_refl, cond_true]
```

:::gradeTheorem 1 update_eq
:::
:::::

:::::exercise (rating := 1) (name := "update_neq")
```lean
theorem update_neq (d : PartialMap) (x y : MyId) (o : Nat) :
    MyId.beq x y = false → find x (update d y o) = find x d := by
  solution!
    intro h
    rw [update, find, h, cond_false]
```

:::gradeTheorem 1 update_neq
:::
:::::

::::::

```lean
end PartialMap
```

::::hide
```
-- EX2M? (baz_num_elts)
/- HIDE: I'm not sure the material covered up to here suffices to
  understand that Inductive types must have finite elements and avoid
  the trap of coming up with infinite lists.  HIDE: MRC'20: I have to
  agree with the comments regarding this exercise.  It's unmotivated
  and feels like a trap.  Is there a concept we're trying to get
  across here that's necessary?  I'm proposing the exercise be
  optional.  BCP '20: Looks like someone made it optional. :-) But
  should we just drop it?  IY '20: I agree with the above comments,
  but I sort of appreciate this exercise. It gives a good
  introduction to the concept that some types may not be
  inhabited. Could we just add a hint that Inductive types must have
  finite elements?  BCP 20: That would kind of give away the answer,
  no?  I think leaving it in but leaving it optional is the best
  compromise. MRC 2/22: I don't think the exercise "introduces" the
  concept that types may be uninhabited. Instead it *demands* the
  student invent that notion on their own, which is non-obvious to
  your average OCaml (say) programmer. Also, at this point in the
  file it is a complete non-sequitur. And it has nothing to do with
  lists or other standard data types, as the rest of the file. KK:
  Also this exercise comes out of the blue without any
  motivation/introduction.  BCP 23: OK, I am removing it. -/

-- Consider the following inductive definition:

inductive Baz where
  | baz1 (x : Baz)
  | baz2 (y : Baz) (b : Bool)

/- How _many_ elements does the type `Baz` have? (Explain in words,
   in a comment.) -/

-- SOLUTION
/- None!  In order to create an element of type `Baz`, we would need
      to use one of the two constructors `baz1` and `baz2`; but both of
      these require a `Baz` as an argument.  So this definition cannot
      get off the ground: in order to create a `Baz` we would need to
      already have one. -/
-- /SOLUTION
-- LATER: Rework this exercise for easier grading?

/- LATER: KK: I am not sure whether this point should be made through a
  "manual" exercise like the one below. The students who don't know
  (or notice) that an Inductive definition needs a base case will
  just fail this exercise and will only see the reason in the grader
  comment. It is very easy for a student to falsely think that they
  have the right answer here and just move on without thinking about
  it. I think that it would be better to either add a small section
  that clearly explains this concept, or maybe add a hint similar to
  the one below: -/

/- Hint: Try to write a value of type `Baz` for which the following
     lemma `one_true_baz` holds. -/

def count_trues (x : Baz) : Nat :=
  match x with
  | .baz1 x' => count_trues x'
  | .baz2 x' true => 1 + count_trues x'
  | .baz2 x' _ => count_trues x'

-- theorem one_true_baz : count_trues (your baz here) = 1. --

-- []
```
::::

```lean
end Lists
```

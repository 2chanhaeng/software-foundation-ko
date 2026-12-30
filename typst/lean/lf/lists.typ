// Lists: 구조화된 데이터 다루기: 이 판의 몫. 본문은 /common/lf/lists.typ에 있고, 이 파일은 이 판의 레이블(ids),
// 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/lf/lists.typ": lists
#show: chapter

#let ids = (
  "Lists": <lf-Lists>,
  "자연수의 쌍": <lf-Lists--1>,
  "자연수의 리스트": <lf-Lists--2>,
  "반복": <lf-Lists--2-1>,
  "길이": <lf-Lists--2-2>,
  "이어 붙이기": <lf-Lists--2-3>,
  "머리와 꼬리": <lf-Lists--2-5>,
  "연습문제": <lf-Lists--2-6>,
  "리스트에 관한 추론": <lf-Lists--3>,
  "리스트에 대한 귀납법": <lf-Lists--3-1>,
  "진술 일반화하기": <lf-Lists--3-1-1>,
  "리스트 뒤집기": <lf-Lists--3-1-2>,
  "리스트 연습문제, 1부": <lf-Lists--3-2>,
  "리스트 연습문제, 2부": <lf-Lists--3-3>,
  "옵션": <lf-Lists--4>,
  "부분 맵": <lf-Lists--5>,
)

#let tokens = (
  "app": [`append`],
  "natlist": [`NatList`],
  "Inductive": [`inductive`],
  "true": (body: [`true`], batchim: true),
  "false": (body: [`false`], batchim: true),
  "O": (body: [`0`], batchim: true),
  "S": (body: [`Nat.succ`], batchim: true),
  "nil": (body: [`[]`], batchim: true),
  "cons": (body: [`::`], batchim: false),
  "cons n l'": [`n :: l'`],
  "length (rev l) = length l": [`l.reverse.length = l.length`],
  "eqblist": [`beq`],
  "eqblist l l": (body: [`beq l l`], batchim: true),
  "rev_involutive": [`reverse_involutive`],
  "natoption": [`NatOption`],
  "nat": (body: [`Nat`], batchim: true),
  "None": [`none`],
  "hd": [`head`],
  "nil (2)": [`nil`],
  "partial_map": (body: [`PartialMap`], batchim: true),
  "partial_map (2)": [`PartialMap`],
  "None (2)": (body: [`none`], batchim: true),
  "Some val": (body: [`some val`], batchim: true),
)

#let parts = (
  // Lists
  "Lists 1": [
```
import LF.Induction
import LF.UsingLean
```

이 장에서는 기본적인 자료 구조와 이를 다루는 함수를 소개합니다. Lean의 표준 라이브러리나 다른 장의 정의와 이름이 겹치지 않도록, 이 정의들은 모두 `Lists` 네임스페이스 안에 둡니다.

```lean
namespace Lists
```
],
  // 자연수의 쌍
  "natprod": [
`inductive` 타입 정의에서 각 생성자는 인자를 몇 개든 받을 수 있습니다. `true`나 `0`처럼 하나도 받지 않을 수도 있고, `Nat.succ`처럼 하나를 받을 수도 있고, `Playground.Nibble`이나 다음 정의처럼 여러 개를 받을 수도 있습니다.

```lean
inductive NatProd where
  | pair (n1 n2 : Nat)
```

이 선언은 "자연수 쌍을 만드는 유일한 방법은 생성자 `NatProd.pair`를 `Nat` 타입의 인자 두 개에 적용하는 것이다"라고 읽을 수 있습니다.

```lean
#check (NatProd.pair 3 5)
```
],
  "fst": [
```lean
def NatProd.fst (p : NatProd) : Nat :=
  match p with
  | .pair x _ => x

def NatProd.snd (p : NatProd) : Nat :=
  match p with
  | .pair _ y => y
```

이 함수들의 이름 앞에 타입 이름 `NatProd`를 붙여 정의했기 때문에 `.` 표기법으로 쓸 수 있습니다.

```lean
example : (NatProd.pair 3 5).fst = 3 := by rfl
```

앞으로 쌍을 아주 많이 쓸 것이므로, `NatProd.pair n m` 대신 꺾쇠괄호 표기법 `⟨n, m⟩`으로 쓸 수 있으면 편리합니다. 이 표기법은 Lean에 내장되어 있으며 "익명 생성자 구문"이라고 부릅니다. 생성자가 하나뿐인 귀납 타입이라면 어디에나 쓸 수 있습니다. 단, 기대되는 타입이 선언되어 있거나 문맥에서 추론할 수 있어야 합니다.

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

꺾쇠괄호를 쓰는 쌍에 대한 패턴 매칭(`⟨x, y⟩`)을 앞에서 본, 괄호를 쓰지 않는 "다중 패턴" 구문(`x, y`)과 혼동하지 않도록 유의하세요. 위의 예들은 원소가 `x`와 `y`인 쌍에 대해 패턴 매칭을 하는 반면, 예를 들어 두 `Nat`의 뺄셈을 하는 `sub`의 정의는 값 `n`과 `m`에 대해 패턴 매칭을 합니다.

```lean
def sub (n m : Nat) : Nat :=
  match n, m with
  | 0,        _        => 0
  | .succ _,  0        => n
  | .succ n', .succ m' => sub n' m'
```

사소한 차이지만 둘이 같지 않다는 점은 이해해 둘 만합니다. 예를 들어 다음 정의들은 올바르지 않습니다.

#code-role("error")[```lean
def bad_fst (p : NatProd) : Nat :=
  match p with
  | x, y => x
```]

#output(severity: "error", ```
Too many patterns in match alternative: Expected 1, but found 2:
  x, y
```)

#code-role("error")[```lean
def bad_sub (n m : Nat) : Nat :=
  match n, m with
  | ⟨0,        _⟩        => 0
  | ⟨.succ _,  0⟩        => n
  | ⟨.succ n', .succ m'⟩ => sub n' m'
```]

#output(severity: "error", ```
Invalid `⟨...⟩` notation: The expected type `Nat` has more than one constructor

Note: This notation can only be used when the expected type is an inductive type with a single constructor
```)

위의 `sub`에서 쓴 여러 인자 `match n, m with` 방식처럼 여러 값에 대해 한꺼번에 매칭하면, 원래라면 따로 나뉘었을 여러 경우를 매치 분기 하나로 합칠 수 있습니다. 그래서 이런 함수에 대해 정의하는 단순화 규칙이 그 매치 구문의 경우들과 항상 일대일로 대응하지는 않을 수 있습니다.

`p = ⟨p.fst, p.snd⟩` 같은 성질은 `cases`를 쓰거나 `intro`에서 구조 분해를 하여 쌍의 구조를 드러내면 증명할 수 있습니다.

```lean
theorem surjective_pairing : ∀ p : NatProd,
    p = ⟨p.fst, p.snd⟩ := by
  intro ⟨n, m⟩; rfl

theorem surjective_pairing_cases (p : NatProd) :
    p = ⟨p.fst, p.snd⟩ := by
  cases p; rfl
```

`Nat`에 대해서는 `cases`가 하위 목표를 두 개 만들었지만, 여기서는 `cases`가 하위 목표를 하나만 만든다는 점에 주목하세요. `NatProd`를 만드는 방법이 한 가지뿐이기 때문입니다.

#exercise(stars: 1, name: "snd_fst_is_swap")[
```lean
theorem snd_fst_is_swap (p : NatProd) :
    (⟨p.snd, p.fst⟩ : NatProd) = p.swap := by
  sorry
```
]

#exercise(stars: 1, name: "fst_swap_is_snd", optional: true)[
```lean
theorem fst_swap_is_snd (p : NatProd) :
    p.swap.fst = p.snd := by
  sorry
```
]

=== 구조체 <lf-Lists--1-1>

Lean에서는 쌍처럼 생성자는 하나뿐이지만 데이터에 접근하는 방법은 여럿인 `inductive` 구조를 `structure` 키워드로 편리하게 정의할 수도 있습니다. 아래의 `NatProd'` 정의는 앞에서 본 `NatProd` 정의와 같지만, Lean이 접근자 `fst`와 `snd`를 자동으로 만들어 준다는 점만 다릅니다.

```lean
structure NatProd' where
  fst : Nat
  snd : Nat

#check (NatProd'.mk 3 5)
example : (NatProd'.mk 3 5).fst = 3 := by rfl
example : (⟨3, 5⟩ : NatProd').fst = 3 := by rfl
```
],
  // 자연수의 리스트
  "natlist": [
쌍의 정의를 일반화하면, 자연수 _리스트_ 타입을 이렇게 설명할 수 있습니다. "리스트는 빈 리스트이거나, 자연수 하나와 또 다른 리스트의 쌍이다."

```lean
inductive NatList : Type where
  | nil
  | cons (n : Nat) (l : NatList)
```

관례에 따라, 귀납 타입의 연산(함수)은 그 타입을 정의할 때 암묵적으로 만들어지는 네임스페이스 안에 둡니다.

```lean
namespace NatList
```

쌍과 마찬가지로 리스트에도 기호 표기법을 붙여 두면 유용합니다. 다음 선언들 덕분에 `::`를 중위 `cons` 연산자로, 대괄호를 리스트를 만드는 "외위(outfix)" 표기법으로 쓸 수 있습니다.

#details(summary: [리스트 구문])[
먼저 `::`를 `cons`의 오른쪽 결합 표기법으로 정의하고, 이어서 리스트 표기법을 _매크로_로 정의합니다. 그러면 `1 :: 2 :: []` 대신 `[1, 2]`라고 쓸 수 있습니다. _언익스팬더_(unexpander)는 매크로를 거꾸로 적용하여 리스트 구문을 다시 cons 구문으로 바꿉니다.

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
]

이제 다음은 모두 정확히 같은 뜻입니다.

```lean
def mylist1 : NatList := 1 :: (2 :: (3 :: []))
def mylist2 : NatList := 1 :: 2 :: 3 :: []
def mylist3 : NatList := [1, 2, 3]
```

리스트에 대한 함수를 몇 가지 정의해 봅시다.
],
  // 반복
  "repeat": [
첫 번째는 `replicate` 함수입니다. 이 함수는 수 `n`과 `count`를 받아, 모든 원소가 `n`이고 길이가 `count`인 리스트를 반환합니다.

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
],
  // 길이
  "length": [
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
],
  // 이어 붙이기
  "app": [
```lean
def append (l₁ l₂ : NatList) : NatList :=
  match l₁ with
  | [] => l₂
  | h :: t => h :: append t l₂
```

=== 타입클래스와 표기법 오버로딩 <lf-Lists--2-4>

지금까지 우리는 표기법을 특정 정의에 직접 묶어 정의해 왔지만, Lean의 `++`, `==`, `+` 같은 표기법은 그렇게 특정 정의에 묶여 있지 않습니다. 대신 Lean은 이런 표기법을 _타입클래스_로 정의합니다. 타입클래스는 연산을 여러 타입에 대해 _오버로딩_할 수 있게 해 주는 메커니즘입니다.

타입클래스는 #link(<lf-Typeclasses>)[Typeclasses] 장에서 더 자세히 배웁니다. 지금은 핵심 개념만 알면 됩니다. 타입클래스는 Java의 인터페이스와 비슷하고, _인스턴스_는 그 인터페이스를 특정 타입에 대해 구현한 것입니다. 표기법을 타입클래스의 특정 멤버에 연결해 두면, 그 타입클래스의 인스턴스들은 그 멤버의 표기법을 물려받습니다.

예를 들어 `++`는 `HAppend` 타입클래스의 멤버 `hAppend`를 통해 정의됩니다. `HAppend` 인스턴스를 제공하는 타입이라면 어떤 것이든 자신의 `hAppend` 구현에 `++`를 쓸 수 있습니다. Lean에 내장된 `List`에는 이미 그런 인스턴스가 있지만(`hAppend`로 `List.append`를 씀), 우리는 `append` 함수를 직접 정의했으므로 이 함수를 우리 네임스페이스 안에서 `++` 연산자로 등록할 수 있습니다.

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

`Nat`에 대한 동등성 검사 `==`도 그런 예입니다. 이 연산은 `BEq`("불리언 동등성") 타입클래스에서 옵니다. 이 연산에 관해 사소하지만 편리한 사실이 하나 있습니다. 아래의 여러 증명에서 필요하게 될 이 사실은 바로 `==`가 반사적이라는 것입니다.

```lean
#check (BEq.refl (α := Nat))
```

#output(severity: "information", ```
BEq.refl : ∀ (a : Nat), (a == a) = true
```)
],
  // 머리와 꼬리
  "hd": [
`head` 함수는 리스트의 첫 번째 원소("머리")를 반환하고, `tail`은 첫 번째 원소를 뺀 나머지 전부("꼬리")를 반환합니다. 빈 리스트에는 첫 번째 원소가 없으므로, 그런 경우에 반환할 기본값을 인자로 넘겨줍니다.

```lean
def head (default : Nat) (l : NatList) : Nat :=
  match l with
  | [] => default
  | h :: _ => h
```

`head`의 동작에 관한 기본 정리입니다.

```lean
theorem head_cons (h x : Nat) (t : NatList) : (h :: t).head x = h := by rfl

theorem head_nil (x : Nat) : [].head x = x := by rfl

def tail (l : NatList) : NatList :=
  match l with
  | [] => []
  | _ :: t => t
```

`tail`의 동작에 관한 기본 정리입니다.

```lean
theorem tail_cons (h : Nat) (t : NatList) : (h :: t).tail = t := by rfl

theorem tail_nil : [].tail = [] := by rfl
```

그리고 몇 가지 예입니다.

```lean
example : head 0 [1, 2, 3] = 1 := by rw [head_cons]
example : head 0 [] = 0 := by rw [head_nil]
example : [1, 2, 3].tail = [2, 3] := by rw [tail_cons]
```

#quiz[
다음 함수는 무엇을 할까요?

```lean
def foo (n : Nat) : NatList :=
  match n with
  | 0 => []
  | n' + 1 => (n' + 1) :: foo n'
```
]
],
  // 연습문제
  "nonzeros": [
#exercise(stars: 2, name: "list_funs")[
아래의 `nonZeros`, `oddMembers`, `countOddMembers` 정의를 완성하세요. 이 함수들이 무엇을 해야 하는지는 보조정리와 예를 보면 알 수 있습니다.

```lean
def nonZeros (l : NatList) : NatList := sorry
```

여러분의 정의에 대해 다음 보조정리들이 성립해야 합니다.

```lean
theorem nonZeros_cons_zero (t : NatList) :
    nonZeros (0 :: t) = nonZeros t := sorry

theorem nonZeros_nil :
    nonZeros [] = [] := sorry

theorem nonZeros_cons_nonZero (h : Nat) (t : NatList) :
    nonZeros ((h + 1) :: t) = (h + 1) :: nonZeros t := sorry

theorem test_nonZeros : nonZeros [0, 1, 0] = [1] := by
  sorry
```

다음 정의에서는 불리언 검사를 위한 Lean의 조건식 `bif`를 씁니다. 식 `bif b then x else y`는 `b`가 `true`이면 `x`로, `b`가 `false`이면 `y`로 평가됩니다. 이 식의 동작을 규정하는 보조정리는 `cond_true`와 `cond_false`입니다.

#code-role("recall")[```lean
theorem Bool.cond_true {α} (x y : α) : (bif true then x else y) = x := by
  rfl
```]

#code-role("recall")[```lean
theorem Bool.cond_false {α} (x y : α) : (bif false then x else y) = y := by
  rfl
```]

```lean
def oddMembers (l : NatList) : NatList := sorry

theorem oddMembers_nil :
    oddMembers [] = [] := sorry

theorem oddMembers_cons (h : Nat) (t : NatList) :
    oddMembers (h :: t) =
      bif h.odd then h :: oddMembers t else oddMembers t :=
  sorry

theorem oddMembers_cons_odd (n : Nat) (l : NatList)
    (h : n.odd = true) :
    oddMembers (n :: l) = n :: oddMembers l := by
  sorry

theorem oddMembers_cons_not_odd (n : Nat) (l : NatList)
    (h : n.odd = false) :
    oddMembers (n :: l) = oddMembers l := by
  sorry
```

이제 이 보조정리들을 써서 `oddMembers [1, 2]`가 `[1]`을 반환함을 증명할 수 있습니다.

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

이렇게 하면 금세 장황해집니다. 하지만 `Nat.odd 2 = false` 같은 하위 목표는 `rfl`로 처리할 수 있습니다.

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
example : oddMembers [1, 2] = [1] := sorry

theorem test_oddMembers : oddMembers [0, 1, 2, 3, 0] = [1, 3] := sorry
```

다음 문제인 `countOddMembers`는 재귀 대신 이미 정의한 함수를 이용해 구현해 보기를 권합니다.

```lean
def countOddMembers (l : NatList) : Nat := sorry

example : countOddMembers [0, 1, 2, 3, 0] = 2 := sorry

theorem test_countOddMembers1 : countOddMembers [0, 2, 4] = 0 := sorry

theorem test_countOddMembers2 : countOddMembers [] = 0 := sorry
```
]

#exercise(stars: 3, name: "alternate", level: "advanced")[
다음 `alternate`의 정의를 완성하세요. 이 함수는 두 리스트를 하나로 엮는데, 첫 번째 리스트의 원소와 두 번째 리스트의 원소를 번갈아 가며 가져옵니다.

힌트: `alternate`를 자연스럽게 작성하는 방법 중에는, #link(<lf-Basics>)[Basics] 장에서 언급했듯이 모든 재귀적 정의가 _구조적 재귀_여야 한다는 Lean의 요구 사항을 만족하지 못하는 것들이 있습니다. 이런 어려움에 부딪히면 두 리스트에 대해 동시에 패턴 매칭을 하는 방법을 생각해 보세요.

```lean
def alternate (l₁ l₂ : NatList) : NatList := sorry

```

```lean
theorem test_alternate1 :
    alternate [1, 2, 3] [4, 5, 6] = [1, 4, 2, 5, 3, 6] := sorry

theorem test_alternate2 :
    alternate [1] [4, 5, 6] = [1, 4, 5, 6] := sorry

theorem test_alternate3 :
    alternate [1, 2, 3] [4] = [1, 4, 2, 3] := sorry

theorem test_alternate4 :
    alternate [] [20, 30] = [20, 30] := sorry
```
]

=== 개수 세기 <lf-Lists--2-7>

#exercise(stars: 1, name: "counting")[
`NatList`에 대해, 원소 `n`이 리스트에 몇 번 나타나는지 세는 함수 `count`를 정의하세요.

```lean
def count (n : Nat) (l : NatList) : Nat := sorry
```

이제 여러분의 정의에 대해 성립해야 하는 다음 보조정리들을 증명하세요.

```lean
theorem count_nil (n : Nat) : count n [] = 0 := sorry

theorem count_cons_def (n h : Nat) (t : NatList) :
    count n (h :: t) =
      bif n == h then count n t + 1 else count n t := sorry

theorem count_cons_same (n₁ n₂ : Nat) (t : NatList)
  (h : (n₁ == n₂) = true) :
    count n₁ (n₂ :: t) = count n₁ t + 1 := by
  sorry

theorem count_cons_diff (n₁ n₂ : Nat) (t : NatList)
  (h : (n₁ == n₂) = false) :
    count n₁ (n₂ :: t) = count n₁ t := by
  sorry

example : count 1 [1] = 1 := by
  rw [count_cons_same] -- `h`에 대한 하위 목표가 생기며, 이 목표는 `rfl`로 닫힙니다
  · rw [count_nil]
  · rfl

example : count 2 [2, 2] = 2 := sorry

theorem test_count1 : count 1 [1, 1, 4] = 2 := sorry

theorem test_count2 : count 5 [1, 1, 4] = 0 := sorry
```
]

이번에도 이 증명들은 모두 `rfl`만으로 끝낼 수 있습니다. 등식의 양변을 계산해서 같은지 확인하기만 하면 되는, 계산상으로 단순한 증명이기 때문입니다.

```lean
example : count 1 [1, 2, 3, 1, 4, 1] = 3 := sorry
example : count 6 [1, 2, 3, 1, 4, 1] = 0 := sorry
```

=== 원소 여부 <lf-Lists--2-8>

#exercise(stars: 1, name: "membership")[
```lean
def member (n : Nat) (l : NatList) : Bool := sorry

theorem member_nil (n : Nat) : member n [] = false := sorry

theorem member_cons_same (n₁ n₂ : Nat) (t : NatList)
  (h : (n₁ == n₂) = true) :
    member n₁ (n₂ :: t) = true := by
  sorry

theorem member_cons_diff (n₁ n₂ : Nat) (t : NatList)
  (h : (n₁ == n₂) = false) :
    member n₁ (n₂ :: t) = member n₁ t := by
  sorry

example : member 1 [1] = true := by
  rw [member_cons_same _ _ _ (by rfl)]

example : member 2 [1] = false := sorry
```

```lean
theorem test_member1 : member 1 [1, 4, 1] = true := sorry

theorem test_member2 : member 2 [1, 4, 1] = false := sorry
```
]

=== 제거 <lf-Lists--2-9>

#exercise(stars: 3, name: "removeOne")[
연습 삼아 작성해 볼 `NatList` 함수를 몇 가지 더 소개합니다.

`removeOne`을 제거할 수가 들어 있지 않은 리스트에 적용하면, 그 리스트를 바꾸지 않고 그대로 반환해야 합니다.

```lean
def removeOne (n : Nat) (l : NatList) : NatList := sorry

theorem removeOne_nil (n : Nat) : removeOne n nil = nil := sorry

theorem removeOne_cons_same (n₁ n₂ : Nat) (t : NatList)
  (h : (n₁ == n₂) = true) :
    removeOne n₁ (n₂ :: t) = t := by
  sorry

theorem removeOne_cons_diff (n₁ n₂ : Nat) (t : NatList)
  (h : (n₁ == n₂) = false) :
    removeOne n₁ (n₂ :: t) = n₂ :: removeOne n₁ t := by
  sorry
```

```lean
example : removeOne 5 [1, 5, 4] = [1, 4] := by
  rw [removeOne_cons_diff _ _ _ (by rfl)]
  rw [removeOne_cons_same _ _ _ (by rfl)]

example : count 5 (removeOne 5 [1, 5, 4]) = 0 := sorry

theorem test_removeOne1 : count 4 (removeOne 5 [4, 5, 1, 4]) = 2 := sorry

theorem test_removeOne2 : count 5 (removeOne 5 [1, 5, 5, 4]) = 1 := sorry
```
]

#exercise(stars: 3, name: "removeAll", optional: true)[
```lean
def removeAll (n : Nat) (l : NatList) : NatList := sorry

theorem removeAll_nil (n : Nat) : removeAll n [] = [] := sorry

theorem removeAll_cons_same (n₁ n₂ : Nat) (t : NatList)
  (h : (n₁ == n₂) = true) :
    removeAll n₁ (n₂ :: t) = removeAll n₁ t := by
  sorry

theorem removeAll_cons_diff (n₁ n₂ : Nat) (t : NatList)
  (h : (n₁ == n₂) = false) :
    removeAll n₁ (n₂ :: t) = n₂ :: removeAll n₁ t := by
  sorry
```

```lean
example : count 5 (removeAll 5 [5, 1]) = 0 := by
  rw [removeAll_cons_same _ _ _ (by rfl)]
  rw [removeAll_cons_diff _ _ _ (by rfl)]
  rw [removeAll_nil]
  rw [count_cons_diff _ _ _ (by rfl)]
  rw [count_nil]

example : count 5 (removeAll 5 [5, 5]) = 0 := sorry

theorem test_removeAll1 : count 4 (removeAll 5 [4, 5, 4]) = 2 := sorry

theorem test_removeAll2 : count 5 (removeAll 5 [2, 5, 5, 5, 1]) = 0 := sorry
```
]

=== 포함 여부 <lf-Lists--2-10>

#exercise(stars: 3, name: "included", optional: true)[
```lean
def included (l₁ l₂ : NatList) : Bool := sorry
```

```lean
theorem included_nil (l₂ : NatList) : included nil l₂ = true := sorry
```

```lean
theorem included_cons_member (n : Nat) (l₁ l₂ : NatList)
  (h : member n l₂ = true) :
    included (cons n l₁) l₂ = included l₁ (removeOne n l₂) := by
  sorry

theorem included_cons_nonmember (n : Nat) (l₁ l₂ : NatList)
  (h : member n l₂ = false) :
    included (cons n l₁) l₂ = false := by
  sorry
```

```lean
example : included [1] [2, 1] = true := by
  rw [included_cons_member]
  · exact included_nil _
  · rw [member_cons_diff _ _ _ (by rfl)]
    rw [member_cons_same _ _ _ (by rfl)]

example : included [1, 1] [2, 1, 4, 1] = true := sorry
```

```lean
theorem test_included1 : included [1, 2] [2, 1, 4, 1] = true := sorry

theorem test_included2 : included [1, 2, 2] [2, 1, 4, 1] = false := sorry
```
]
],
  // 리스트에 관한 추론
  "nil_app": [
자연수에서와 마찬가지로, 리스트를 처리하는 함수에 관한 간단한 사실은 때로는 경우 분석과 재작성만으로 완전히 증명할 수 있습니다. 다음 정리가 그런 예입니다.

```lean
theorem tail_length_pred (l : NatList) :
    l.length.pred = l.tail.length := by
  cases l with
  | nil       => rw [tail_nil, length_nil]; rfl
  | cons n l' => rw [tail_cons, length_cons]; rfl
```

여기서 `nil` 경우가 통하는 것은 `tail [] = []`로 정의하기로 했기 때문입니다. `cons` 경우에서 `n`과 `l'`이라는 두 이름이 도입된다는 점에 주목하세요. 이는 리스트의 `cons` 생성자가 인자 두 개(만들어지는 리스트의 머리와 꼬리)를 받는다는 사실에 대응합니다.
],
  // 리스트에 대한 귀납법
  "app_assoc": [
```lean
theorem append_assoc (l₁ l₂ l₃ : NatList) :
    (l₁ ++ l₂) ++ l₃ = l₁ ++ (l₂ ++ l₃) := by
  induction l₁ with
  | nil =>
    rw [nil_append, nil_append]
  | cons n l₁' ih =>
    rw [cons_append, cons_append, cons_append, ih]
```

_정리_: 모든 리스트 `l₁`, `l₂`, `l₃`에 대해 다음이 성립합니다.

#display(```
(l₁ ++ l₂) ++ l₃ = l₁ ++ (l₂ ++ l₃).
```)

_증명_: `l₁`에 대한 귀납법으로 증명합니다.

- 먼저 `l₁ = []`인 경우를 생각해 봅시다. 우리는 다음을 보여야 합니다.

#display(```
([] ++ l₂) ++ l₃ = [] ++ (l₂ ++ l₃),
```)

이는 `append`의 정의에서 바로 따라 나옵니다.

- 다음으로 `l₁ = n :: l₁'`이라고 합시다. 그러면 다음과 같은 귀납 가설을 얻습니다.

#display(```
(l₁' ++ l₂) ++ l₃ = l₁' ++ (l₂ ++ l₃)
```)

우리는 다음을 보여야 합니다.

#display(```
((n :: l₁') ++ l₂) ++ l₃ = (n :: l₁') ++ (l₂ ++ l₃).
```)

`append`의 정의에 따라, 이는 다음 식에서 따라 나옵니다.

#display(```
n :: ((l₁' ++ l₂) ++ l₃) = n :: (l₁' ++ (l₂ ++ l₃)),
```)

그리고 이 식은 귀납 가설에서 곧바로 얻어집니다. ∎
],
  // 진술 일반화하기
  "repeat_double_firsttry": [
어떤 상황에서는 진술을 귀납법으로 증명하기 위해 그 진술을 일반화해야 합니다. 직관적으로 말하면, 그 이유는 더 일반적인 진술이 더 일반적인(더 강한) 귀납 가설도 낳기 때문입니다. 다음 진술은 참이지만, 곧바로 증명할 수는 없습니다.

#code-role("error")[```lean
theorem replicate_append_fail (c n : Nat) :
    replicate n c ++ replicate n c = replicate n (c + c) := by
  induction c with
  | zero => rw [replicate_zero, nil_append]
  | succ c' ih =>
    rw [replicate_succ, cons_append]
    -- 이제 막힌 것 같습니다.
    -- `ih`는 `c' + c'`에만 쓸 수 있는데,
    -- 우리에게 필요한 것은 `c' + 1 + (c' + 1)`입니다.
```]

#output(severity: "error", ```
unsolved goals
case succ
n c' : Nat
ih : replicate n c' ++ replicate n c' = replicate n (c' + c')
⊢ n :: replicate n c' ++ (n :: replicate n c') = replicate n (c' + 1 + (c' + 1))
```)

더 일반적인 귀납 가설을 얻으려면 다음과 같이 일반화하면 됩니다.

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
],
  // 리스트 뒤집기
  "rev": [
리스트에 대한 귀납적 증명의 조금 더 복잡한 예로, `append`를 써서 리스트를 뒤집는 함수 `reverse`를 다음과 같이 정의했다고 합시다.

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

리스트를 뒤집어도 길이가 변하지 않음을 증명해 봅시다. 첫 시도는 후자 경우에서 막힙니다\...

#code-role("error")[```lean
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
```]

#output(severity: "error", ```
unsolved goals
case cons
n : Nat
l' : NatList
ih : l'.reverse.length = l'.length
⊢ (l'.reverse ++ [n]).length = (n :: l').length
```)
],
  "app_rev_length_S_firsttry": [
#code-role("error")[```lean
theorem length_append_succ (l : NatList) (n : Nat) :
    (l.reverse ++ [n]).length = l.reverse.length + 1 := by
  induction l with
  | nil =>
    rw [reverse_nil, nil_append, length_cons, length_nil]
  | cons m l' ih =>
    rw [reverse_cons]
    -- `ih`를 적용할 수 없음
```]

#output(severity: "error", ```
unsolved goals
case cons
n m : Nat
l' : NatList
ih : (l'.reverse ++ [n]).length = l'.reverse.length + 1
⊢ (l'.reverse ++ [m] ++ [n]).length = (l'.reverse ++ [m]).length + 1
```)
],
  "app_length_S": [
```lean
theorem append_length_succ (l : NatList) (n : Nat) :
    (l ++ [n]).length = l.length + 1 := by
  induction l with
  | nil => rw [nil_append, length_cons]
  | cons m l' ih =>
    rw [cons_append, length_cons, ih, length_cons]
```

이제 주된 정리를 증명할 수 있습니다.

```lean
theorem length_reverse (l : NatList) :
    l.reverse.length = l.length := by
  induction l with
  | nil => rw [reverse_nil]
  | cons n l' ih =>
    rw [reverse_cons, append_length_succ, ih, length_cons]
```

_임의의_ 두 리스트를 이어 붙인 결과의 길이를 알려 주는 더 일반적인 형태도 증명할 수 있습니다. `length_reverse`를 증명할 때 `append_length_succ` 대신 이 정리를 써도 됩니다.

```lean
theorem length_append (l₁ l₂ : NatList) :
    (l₁ ++ l₂).length = l₁.length + l₂.length := by
  induction l₁ with
  | nil => rw [nil_append, length_nil, Nat.zero_add]
  | cons n l₁' ih =>
    rw [cons_append, length_cons, ih, length_cons, Nat.succ_add]
```

비교를 위해 이 두 정리 `length_append`와 `length_reverse`의 비형식적 증명을 보이겠습니다.

_정리_: 모든 리스트 `l₁`과 `l₂`에 대해 다음이 성립합니다.

#display(```
(l₁ ++ l₂).length = l₁.length + l₂.length.
```)

_증명_: `l₁`에 대한 귀납법으로 증명합니다.

- 먼저 `l₁ = []`인 경우를 생각해 봅시다. 우리는 다음을 보여야 합니다.

#display(```
([] ++ l₂).length = [].length + l₂.length,
```)

이는 `length`, `++`, `+`의 정의에서 바로 따라 나옵니다.

- 다음으로 `l₁ = n :: l₁'`이고 다음이 성립한다고 합시다.

#display(```
(l₁' ++ l₂).length = l₁'.length + l₂.length
```)

우리는 다음을 보여야 합니다.

#display(```
((n :: l₁') ++ l₂).length = (n :: l₁').length + l₂.length.
```)

이는 `length`와 `++`의 정의, 그리고 귀납 가설에서 바로 따라 나옵니다. ∎
],
  "리스트 뒤집기 1": [
- 먼저 `l = []`인 경우를 생각해 봅시다. 우리는 다음을 보여야 합니다.

#display(```
[].reverse.length = [].length,
```)

이는 `length`와 `reverse`의 정의에서 바로 따라 나옵니다.

- 다음으로 `l = n :: l'`이고 다음이 성립한다고 합시다.

#display(```
l'.reverse.length = l'.length
```)

우리는 다음을 보여야 합니다.

#display(```
(n :: l').reverse.length = (n :: l').length.
```)

`reverse`의 정의에 따라, 이는 다음 식에서 따라 나옵니다.

#display(```
(l'.reverse ++ [n]).length = l'.length + 1,
```)

그리고 이 식은 앞의 보조정리에 따라 다음 식과 같습니다.

#display(```
l'.reverse.length + [n].length = l'.length + 1.
```)

이는 귀납 가설과 `length`의 정의에서 바로 따라 나옵니다. ∎
],
  "리스트 뒤집기 2": [
_증명_: 먼저 `l₁`에 대한 간단한 귀납법으로, 임의의 `l₁`과 `l₂`에 대해 `(l₁ ++ l₂).length = l₁.length + l₂.length`임을 확인합니다. 그러면 주된 성질은 `l`에 대한 귀납법으로 따라 나오는데, `l = n' :: l'`인 경우에서 앞에서 확인한 사실과 귀납 가설을 함께 사용합니다. ∎
],
  "리스트 뒤집기 3": none,
  // 리스트 연습문제, 1부
  "리스트 연습문제, 1부 1": none,
  "연습문제 list_exercises": body => exercise(stars: 3, name: "list_exercises", body),
  "app_nil_r": [
```lean
theorem append_nil (l : NatList) :
    l ++ [] = l := by
  sorry
```

```lean
theorem reverse_append (l₁ l₂ : NatList) :
    (l₁ ++ l₂).reverse = l₂.reverse ++ l₁.reverse := by
  sorry
```
],
  "rev_involutive": ```lean
theorem reverse_involutive (l : NatList) :
    l.reverse.reverse = l := by
  sorry
```,
  "app_assoc4": [
```lean
theorem append_assoc4 (l₁ l₂ l₃ l4 : NatList) :
    l₁ ++ (l₂ ++ (l₃ ++ l4)) = ((l₁ ++ l₂) ++ l₃) ++ l4 := by
  sorry
```

여러분이 구현한 `nonZeros`에 관한 연습문제입니다.

```lean
theorem nonZeros_append (l₁ l₂ : NatList) :
    nonZeros (l₁ ++ l₂) = (nonZeros l₁) ++ (nonZeros l₂) := by
  sorry
```
],
  "nonzeros_app": none,
  "연습문제 beq": body => exercise(stars: 2, name: "beq", body),
  "beq": ```lean
def beq (l₁ l₂ : NatList) : Bool := sorry

theorem beq_nil : beq [] [] = true := sorry

theorem beq_cons_same (h₁ h₂ : Nat) (t₁ t₂ : NatList)
  (h : (h₁ == h₂) = true) :
    beq (h₁ :: t₁) (h₂ :: t₂) = beq t₁ t₂ := by
  sorry

theorem beq_cons_diff (h₁ h₂ : Nat) (t₁ t₂ : NatList)
  (h : (h₁ == h₂) = false) :
    beq (h₁ :: t₁) (h₂ :: t₂) = false := by
  sorry

example : beq [] [] = true := sorry
example : beq [1, 2, 3] [1, 2, 3] = true := sorry
example : beq [1, 2, 3] [1, 2, 4] = false := by
  sorry

theorem beq_refl (l : NatList) :
    beq l l = true := by
  sorry
```,
  "eqblist": none,
  // 리스트 연습문제, 2부
  "count_member_nonzero": [
```lean
open NatList
```

위에서 여러분이 작성한 정의에 관해 증명해 볼 작은 정리 몇 가지입니다.

#exercise(stars: 1, name: "count_member_nonZero")[
```lean
theorem count_member_nonZero (l : NatList) :
    Nat.ble 1 (count 1 (1 :: l)) = true := by
  sorry
```
]

`Nat.ble`에 관한 아래 보조정리가 이어지는 연습문제에서 도움이 될 수 있습니다(뒤의 장들에서도 유용하게 쓰입니다).

```lean
theorem ble_self_succ (n : Nat) :
    Nat.ble n (n + 1) = true := by
  induction n with
  | zero       => rfl
  | succ n' ih => rw [Nat.ble]; exact ih
```

#exercise(stars: 3, name: "remove_does_not_increase_count", level: "advanced")[
```lean
theorem remove_does_not_increase_count (l : NatList) :
    Nat.ble (count 0 (removeOne 0 l)) (count 0 l) = true := by
  sorry
```
]

#exercise(stars: 3, name: "count_append", optional: true, manual: true)[
함수 `count`와 `append`가 들어가는 리스트에 관한 흥미로운 정리 `count_append`를 적고, 증명하세요. (증명이 얼마나 어려운지는 `count`를 어떻게 정의했느냐에 따라 달라질 수 있습니다!)
]
],
  "연습문제 involutive_injective": body => exercise(stars: 3, name: "involutive_injective", level: "advanced", body),
  "involutive_injective": ```lean
theorem involutive_injective (f : Nat → Nat)
  (hInv : ∀ n : Nat, n = f (f n)) :
    (∀ n₁ n₂ : Nat, f n₁ = f n₂ → n₁ = n₂) := by
  sorry
```,
  "involution_injective": [
#exercise(stars: 2, name: "reverse_injective", level: "advanced")[
`reverse`가 단사임을 증명하세요. 귀납법으로 증명하지는 마세요. 그렇게 하면 어렵습니다. 그 대신 `involutive_injective`에서 썼던 증명 기법을 다시 쓰세요. (단, 그 연습문제를 보조정리로 직접 쓰려고 하지는 마세요. 타입이 다릅니다!)

```lean
theorem reverse_injective (l₁ l₂ : NatList)
    (h : l₁.reverse = l₂.reverse) : l₁ = l₂ := by
  sorry
```
]
],
  // 옵션
  "nth_bad": [
어떤 리스트의 `n`번째 원소를 반환하는 함수를 작성하고 싶다고 합시다. 이 함수에 `NatList → Nat → Nat` 타입을 준다면, 리스트가 너무 짧을 때 반환할 수를 하나 정해 두어야 합니다\...

```lean
def nthBad (l : NatList) (n : Nat) : Nat :=
  match l with
  | [] => 42
  | a :: l' => match n with
    | 0 => a
    | n' + 1 => nthBad l' n'
```

이 해법은 그다지 좋지 않습니다. 경우에 따라서는 기본값인 `42`가 입력 리스트에 들어 있을 수도 있어서, 이 값만으로는 `n`이 리스트의 길이보다 컸다는 것을 분명하게 나타낼 수 없기 때문입니다. 더 나은 대안은 반환 타입을 바꿔서 오류 값도 가능한 결과로 포함하는 것입니다. 이 새 타입을 `NatOption`이라고 부르겠습니다.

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

이제 위의 `nthBad` 정의를 고쳐서, 리스트가 너무 짧으면 `NatOption.none`을 반환하고, 리스트에 원소가 충분히 있고 `n` 위치에 `a`가 있으면 `some a`를 반환하게 할 수 있습니다. 오류가 날 수 있다는 것을 나타내기 위해 이 새 함수를 `nth?`라고 부르겠습니다.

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
],
  "option_elim": ```lean
def NatOption.elim (d : Nat) (o : NatOption) : Nat :=
  match o with
  | .some n => n
  | .none => d

theorem NatOption.elim_none (d : Nat) : elim d .none = d := by rfl

theorem NatOption.elim_some (d₁ d₂ : Nat) : elim d₁ (.some d₂) = d₂ := by rfl
```,
  "연습문제 head?": body => exercise(stars: 2, name: "head?", body),
  "head?": ```lean
def head? (l : NatList) : NatOption := sorry

example : head? [] = .none := sorry
theorem test_head?1 : head? [1] = .some 1 := sorry
theorem test_head?2 : head? [5, 6] = .some 5 := sorry
```,
  "hd_error": [
#exercise(stars: 1, name: "option_elim_head?", optional: true)[
이 연습문제는 새로 만든 `head?`를 예전의 `head`와 연결합니다.

```lean
theorem option_elim_head? (l : NatList) (default : Nat) :
    head default l = NatOption.elim default (head? l) := by
  sorry
```
]

```lean
end NatList
```
],
  // 부분 맵
  "id": [
먼저 부분 맵의 "키" 역할을 할 새 타입 `MyId`를 정의합니다.

```lean
structure MyId where
  val : Nat
```

내부적으로 `MyId`는 그저 수 하나일 뿐입니다. 각 `Nat`을 감싸서 별도의 타입을 도입하면 정의를 읽기 쉬워지고, 나중에 원한다면 표현을 바꿀 수 있는 유연성도 생깁니다.

`MyId`에 대한 동등성 검사도 필요합니다.

```lean
def MyId.beq (x₁ x₂ : MyId) : Bool :=
  x₁.val == x₂.val
```

#exercise(stars: 1, name: "MyId.beq_refl")[
```lean
theorem MyId.beq_refl (x : MyId) : MyId.beq x x = true := by
  sorry
```
]

이제 부분 맵의 타입을 정의합니다.

```lean
inductive PartialMap : Type where
  | empty : PartialMap
  | record (i : MyId) (n : Nat) (m : PartialMap) : PartialMap
```
],
  "부분 맵 1": ```lean
namespace PartialMap
```,
  "update": ```lean
def update (d : PartialMap) (x : MyId) (value : Nat) : PartialMap :=
  record x value d
```,
  "find": [
```lean
def find (x : MyId) (d : PartialMap) : NatOption :=
  match d with
  | empty => .none
  | record y n d' =>
    bif MyId.beq x y then .some n
    else find x d'
```

#quiz[
다음 주장은 참일까요, 거짓일까요?

#code-role("display")[```lean
∀ (d : PartialMap) (x : MyId) (n : Nat),
-----------------------------------------
  find x (update d x n) = .some n
```]

(A) 참
(B) 거짓
(C) 잘 모르겠음
]

#quiz[
다음 주장은 참일까요, 거짓일까요?

#code-role("display")[```lean
∀ (d : PartialMap) (x y : MyId) (o : Nat)
  (h : MyId.beq x y = false),
-----------------------------------------
  find x (update d y o) = find x d
```]

(A) 참
(B) 거짓
(C) 잘 모르겠음
]

#exercise(stars: 1, name: "update_eq")[
```lean
theorem update_eq (d : PartialMap) (x : MyId) (n : Nat) :
    find x (update d x n) = .some n := by
  sorry
```
]

#exercise(stars: 1, name: "update_neq")[
```lean
theorem update_neq (d : PartialMap) (x y : MyId) (o : Nat) :
    MyId.beq x y = false → find x (update d y o) = find x d := by
  sorry
```
]

```lean
end PartialMap
```

```lean
end Lists
```
],
)

#lists(..side(ids, parts, tokens: tokens))

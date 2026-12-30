// Decide: 결정 절차를 이용한 프로그래밍: 이 판의 몫. 본문은 /common/vfa/decide.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/vfa/decide.typ": decide
#show: chapter

#let ids = (
  "Decide": <vfa-Decide>,
  "reflect로 결정 절차 특성화하기": <vfa-Decide--1>,
  "sumbool로 결정 절차 특성화하기": <vfa-Decide--2>,
  "Coq 표준 라이브러리의 sumbool": <vfa-Decide--2-1>,
  "결정 가능성과 계산 가능성": <vfa-Decide--3>,
  "Qed의 불투명성": <vfa-Decide--4>,
  "reflect와 sumbool의 장단점": <vfa-Decide--5>,
)

#let tokens = (
  "reflect": (body: [`Bool.Reflects`], batchim: false),
  "nat": (body: [`Nat`], batchim: true),
  "Z": (body: [`Int`], batchim: false),
  "list": (body: [`List`], batchim: false),
  "bool": (body: [`Bool`], batchim: true, rieul: true),
  "sumbool": (body: [`Sumbool`], batchim: true, rieul: true),
  "sumbool (3<7) (3>2)": (body: [`Sumbool (3 < 7) (3 > 2)`], batchim: false),
  "sumbool (3<7) (2>3)": (body: [`Sumbool (3 < 7) (2 > 3)`], batchim: true),
  "lt_dec": (body: [`ltDec`], batchim: true),
  "lt_dec_axiom_2": (body: [`ltDecAxiom2`], batchim: false),
  "in_dec": (body: [`List.instDecidableMemOfLawfulBEq`], batchim: false),
  "f: T→bool": (body: [`f : T → Bool`], batchim: true, rieul: true),
)

#let parts = (
  // Decide
  "Decide 1": ```lean
namespace VFA.Decide

open scoped List
open scoped VFA.Perm
-- Perm에서 증명한 리플렉션 정리를 짧은 이름으로 씁니다.
open VFA.Perm (ltb_reflect leb_reflect)
```,
  // reflect로 결정 절차 특성화하기
  "reflect로 결정 절차 특성화하기 1": [
- `a < b`(`LT.lt a b`의 표기법이며, `Nat`에서는 `Nat.lt a b`) 같은 명제(`Prop`)
- `Nat.blt a b`(`decide (a < b)`를 계산하면 이것이 됩니다) 같은 불리언(`Bool`)
],
  "reflect로 결정 절차 특성화하기 2": [
```lean
#check (Nat.lt : Nat → Nat → Prop)
#check (Nat.blt : Nat → Nat → Bool)
```

#output(severity: "information", ```
Nat.lt : Nat → Nat → Prop
```)

#output(severity: "information", ```
Nat.blt : Nat → Nat → Bool
```)
],
  "reflect로 결정 절차 특성화하기 3": [
#link(<vfa-Perm>)[Perm] 장에서는 명제 `x < y`가 참인 경우와 거짓인 경우로 나누면서 `x < y` 꼴의 가설이나 그 반대인 `y ≤ x` 꼴의 가설을 (선 위에) 넣어 주는 `bdestruct`라는 택틱을 정의했습니다. 이 택틱이 기대는 것은 `Decidable` 인스턴스, 곧 불리언 `Nat.blt x y`와 리플렉션 정리 `ltb_reflect x y`의 묶음입니다. 리플렉션 정리의 결론은 `Bool.Reflects`로 진술되어 있습니다.
],
  "reflect로 결정 절차 특성화하기 4": [
```lean
#print Bool.Reflects
```

#output(severity: "information", ```
@[reducible] def Bool.Reflects : Bool → Prop → Prop :=
fun x x_1 =>
  match x, x_1 with
  | false, p => ¬p
  | true, p => p
```)

```lean
#check ltb_reflect
```

#output(severity: "information", ```
VFA.Perm.ltb_reflect (x y : Nat) : (x.blt y).Reflects (x < y)
```)
],
  "reflect로 결정 절차 특성화하기 5": [
`Bool.Reflects`라는 이름은 논리학의 기법인 _계산적 리플렉션_(computational reflection)에서 따온 것입니다. 논리식이나 명제, 또는 술어를 하나 골라, 이 식을 논리 안의 "객체 값"으로 나타내는 구문적 임베딩을 설계합니다. 즉, 식을 다시 논리 안으로 _되비추는_(reflect) 것입니다. 그다음에는 이 구문적 객체 값을 조작하는, 논리 안에서 표현할 수 있는 계산을 설계할 수 있습니다. 마지막으로, 이 계산이 하는 변환이 논리에서의 유도(또는 동치)와 동치임을 증명합니다.
],
  "reflect로 결정 절차 특성화하기 6": [
Lean에서는 리플렉션을 하기가 쉽습니다. Lean의 논리는 귀납적 구성 계산법(Calculus of Inductive Constructions, CiC)의 한 변형이어서, 구문 트리를 쉽게 인코딩할 수 있는 귀납적 데이터 타입이 있기 때문입니다. 예를 들어 `And`, `Or` 같은 명제 연산자 몇 가지를 골라 이를 인코딩하는 `inductive` 타입을 만들고, 불리언 충족 가능성을 위한 계산적 추론 시스템을 구축할 수도 있습니다.
],
  "reflect로 결정 절차 특성화하기 7": [
이제 `Bool.Reflects`가 `Nat.lt`와 `Nat.blt` 사이의 정합성을 어떻게 표현하는지 살펴봅시다. 타입이 `(Nat.blt 3 7).Reflects (3 < 7)`인 값 `v`가 있다고 합시다. `v`는 무엇일까요? 위의 `#print` 결과처럼 `Bool.Reflects`는 불리언에 대한 `match`로 정의되어 있으므로, 불리언 `Nat.blt 3 7`이 무엇이냐에 따라 다음 둘 중 하나입니다.
],
  "reflect로 결정 절차 특성화하기 8": [
- `Nat.blt 3 7`이 `true`이면 `v`는 `3 < 7`의 증명이고,
- `Nat.blt 3 7`이 `false`이면 `v`는 `¬ 3 < 7`의 증명입니다.
],
  "reflect로 결정 절차 특성화하기 9": [
`3, 7`의 경우에는 첫 번째 경우입니다. `Nat.blt 3 7`은 계산하면 `true`이기 때문입니다.
],
  "reflect로 결정 절차 특성화하기 10": ```lean
example : Nat.blt 3 7 = true := by
  rfl
```,
  "reflect로 결정 절차 특성화하기 11": [
따라서 타입 `(Nat.blt 3 7).Reflects (3 < 7)`은 계산하면 그냥 `3 < 7`이고, `v`는 `3 < 7`의 증명일 수밖에 없습니다. 그렇다면 다음 질문은 이것입니다. 그런 값이 반드시 존재할까요? 답은 '그렇다'이며, 그것이 바로 `ltb_reflect` 정리입니다. 위에서 본 `#check ltb_reflect`의 결과는 임의의 `x, y`에 대해 타입이 정확히 `(Nat.blt x y).Reflects (x < y)`인 값 `ltb_reflect x y`가 실제로 존재한다는 뜻입니다. 그러니 그 값을 직접 들여다봅시다! 불리언 `Nat.blt 3 7`의 값을 모르는 척하고 `b`라는 이름으로 일반화한 뒤 `b`로 경우를 나누어, "경우 1"과 "경우 2"에서 `H`가 각각 무엇인지 살펴봅시다.
],
  "three_less_seven_1": ```lean
theorem three_less_seven_1 : 3 < 7 := by
  have H := ltb_reflect 3 7
  generalize hb : Nat.blt 3 7 = b at H
  cases b with
  | true =>
    -- 경우 1: H : true.Reflects (3 < 7), 곧 H : 3 < 7
    exact H
  | false =>
    -- 경우 2: H : false.Reflects (3 < 7), 곧 H : ¬ 3 < 7
    -- 하지만 Nat.blt 3 7을 계산하면 true이므로 hb는 true = false입니다.
    cases hb
```,
  "reflect로 결정 절차 특성화하기 12": [
다음은 경우를 나누지 않는 또 다른 증명입니다. `Bool.Reflects`는 불리언에 대한 `match`로 정의되어 있으므로, Lean은 `H`의 타입 `(Nat.blt 3 7).Reflects (3 < 7)`을 계산해서 `3 < 7`과 정의상 같다는 것을 알아냅니다. `false`인 경우는 이 계산 과정에서 저절로 사라집니다.
],
  "three_less_seven_2": ```lean
theorem three_less_seven_2 : 3 < 7 := by
  have H := ltb_reflect 3 7
  exact H
```,
  "reflect로 결정 절차 특성화하기 13": [
`Bool.Reflects`는 _결정 절차_(X에서 `Bool`로 가는 함수)와 술어(X에서 `Prop`으로 가는 함수)를 연관 짓는 방법입니다. 함수형 프로그램을 검증할 때 `Bool.Reflects`가 편리한 점은, 위에서처럼 불리언 `Nat.blt a b`로 경우를 나누기만 하면 `ltb_reflect a b`가 (프로그램 안의) `Nat.blt a b`를 (증명 안의) `a < b`나 `¬ a < b`와 연관 지어 준다는 것입니다. #link(<vfa-Perm>)[Perm] 장의 `bdestruct` 택틱은 이 일을 `Decidable` 인스턴스를 통해 해 줍니다. 그 장으로 돌아가서 이 택틱이 매크로로 어떻게 구현되어 있는지 살펴봐도 좋습니다.
],
  // sumbool로 결정 절차 특성화하기
  "sumbool로 결정 절차 특성화하기 1": ```lean
namespace ScratchPad
```,
  "sumbool로 결정 절차 특성화하기 2": [
결정 절차를 특성화하는 또 다른 방법은, 명제의 증명과 그 부정의 증명 가운데 하나를 담는 귀납 타입을 이용하는 것입니다. 이 절에서는 그런 타입을 직접 정의해서 `Sumbool`이라고 부르겠습니다.
],
  "sumbool로 결정 절차 특성화하기 3": [
`Q`가 명제, 즉 `Q : Prop`이라고 합시다. `Q` 또는 `¬Q`의 증명을 계산하는 알고리즘이 있으면 `Q`가 _결정 가능하다_고 말합니다. 더 일반적으로, `P`가 술어(어떤 타입 `T`에서 `Prop`으로 가는 함수)일 때 모든 `x : T`에 대해 `P x`가 결정 가능하면 `P`가 결정 가능하다고 말합니다.
],
  "sumbool로 결정 절차 특성화하기 4": [
이 개념을 귀납적 데이터 타입으로 표현해 봅시다.
],
  "sumbool": ```lean
inductive Sumbool (A B : Prop) : Type where
  | left : A → Sumbool A B
  | right : B → Sumbool A B
```,
  "t₁": ```lean
def t₁ : Type := Sumbool (3 < 7) (3 > 2)
theorem less37 : 3 < 7 := by lia
theorem greater23 : 3 > 2 := by lia

def v1a : t₁ := @Sumbool.left (3 < 7) (3 > 2) less37
def v1b : t₁ := @Sumbool.right (3 < 7) (3 > 2) greater23
```,
  "t₂": ```lean
def t₂ : Type := Sumbool (3 < 7) (2 > 3)
def v2a : t₂ := @Sumbool.left (3 < 7) (2 > 3) less37
```,
  "sumbool로 결정 절차 특성화하기 5": [
Lean 코어 라이브러리에는 `Sumbool`이라는 이름의 타입은 없습니다. 하지만 같은 모양의 타입 `PSum`이 있어서, 명제를 포함한 임의의 두 타입 `A`, `B`로 `A ⊕' B`를 만들 수 있습니다. 명제와 그 부정에 대한 경우는 다음 절에서 볼 `Decidable`이 맡습니다. 여기서는 `Sumbool`을 위한 표기법을 직접 만들어, 식 `{A} + {B}`가 `Sumbool A B`를 뜻하게 합시다.
],
  "sumbool로 결정 절차 특성화하기 6": ```lean
-- `scoped`이므로 이 표기법은 `ScratchPad` 네임스페이스 안에서만 쓰입니다.
scoped notation "{" A "}" " + " "{" B "}" => Sumbool A B
```,
  "sumbool로 결정 절차 특성화하기 7": [
`Sumbool`은 특히 명제와 그 부정에 대해 쓸모가 있습니다. 예를 들면 다음과 같습니다.
],
  "t₄": ```lean
def t₄ : Type := ∀ (a b : Nat), {a < b} + {¬ a < b}
```,
  "sumbool로 결정 절차 특성화하기 8": [
식 `∀ (a b : Nat), {a < b} + {¬ a < b}`는 임의의 자연수 `a`와 `b`에 대해 `a < b`이거나 `a ≥ b`라는 뜻입니다. 하지만 이것은 그 _이상_입니다! `Sumbool`은 두 생성자 `left`와 `right`를 가진 귀납 타입이므로, `{3 < 7} + {¬ 3 < 7}`이 주어지면 그것에 대해 패턴 매칭을 해서 어느 쪽이 참인지 _구성적으로_ 알아낼 수 있습니다.
],
  "v₃": [
```lean
def v₃ : {3 < 7} + {¬ 3 < 7} := @Sumbool.left _ _ less37

def is3Less7 : Bool :=
  match v₃ with
  | .left _ => true
  | .right _ => false

#eval is3Less7

#print t₄
```

#output(severity: "information", ```
true
```)

#output(severity: "information", ```
def VFA.Decide.ScratchPad.t₄ : Type :=
(a b : Nat) → {a < b} + {¬a < b}
```)
],
  "sumbool로 결정 절차 특성화하기 9": [
타입이 `t₄`인 값 `ltDec`이 존재한다고 해 봅시다. 그것은 자연수에 대한 미만 함수의 _결정 절차_가 될 것입니다. 임의의 자연수 `a`와 `b`에 대해 `ltDec a b`를 계산할 수 있고, 그 결과는 (`a < b`가 증명 가능하면) `Sumbool.left …` 꼴이거나 (`¬ a < b`가 증명 가능하면) `Sumbool.right …` 꼴일 것입니다.
],
  "sumbool로 결정 절차 특성화하기 10": [
그럼 `ltDec`을 실제로 구현해 봅시다. `a`가 `b`보다 작은지를 불리언으로 계산하는 함수 `Nat.blt : Nat → Nat → Bool`을 바탕으로 만들 수 있습니다. 이 불리언 함수가 명제 `a < b`와 관련되어 있다는 정리는 이미 있습니다. 그 정리가 바로 `ltb_reflect`입니다.
],
  "sumbool로 결정 절차 특성화하기 11": [
```lean
#check ltb_reflect
```

#output(severity: "information", ```
VFA.Perm.ltb_reflect (x y : Nat) : (x.blt y).Reflects (x < y)
```)
],
  "sumbool로 결정 절차 특성화하기 12": [
`ltb_reflect`를 사용해 `ltDec`을 정의하는 것은 그리 어렵지 않습니다. `Bool.Reflects`는 귀납 타입이 아니므로 증명 `ltb_reflect a b`를 생성자별로 분해할 수는 없지만, 불리언 `Nat.blt a b`와 함께 `match`하면 됩니다. `true` 분기에서는 `P`의 타입 `true.Reflects (a < b)`가 `a < b`가 되고, `false` 분기에서는 `Q`의 타입이 `¬ a < b`가 됩니다.
],
  "lt_dec": ```lean
def ltDec (a b : Nat) : {a < b} + {¬ a < b} :=
  match Nat.blt a b, ltb_reflect a b with
  | true, P => @Sumbool.left (a < b) (¬ a < b) P
  | false, Q => @Sumbool.right (a < b) (¬ a < b) Q
```,
  "sumbool로 결정 절차 특성화하기 13": [
`ltDec`을 정의하는 또 다른 동치인 방법은 택틱으로 정의하는 것입니다. 택틱 `left`와 `right`는 생성자가 둘인 귀납 타입의 목표에 첫 번째 생성자와 두 번째 생성자를 적용합니다.
],
  "lt_dec'": [
```lean
def ltDec' (a b : Nat) : {a < b} + {¬ a < b} := by
  match Nat.blt a b, ltb_reflect a b with
  | true, P => left; apply P
  | false, Q => right; apply Q

#print ltDec
#print ltDec'

theorem ltDec_equivalent : ∀ (a b : Nat), ltDec a b = ltDec' a b := by
  intro a b
  unfold ltDec ltDec'
  rfl
```

#output(severity: "information", ```
def VFA.Decide.ScratchPad.ltDec : (a b : Nat) → {a < b} + {¬a < b} :=
fun a b =>
  match a.blt b, ⋯ with
  | true, P => Sumbool.left P
  | false, Q => Sumbool.right Q
```)

#output(severity: "information", ```
def VFA.Decide.ScratchPad.ltDec' : (a b : Nat) → {a < b} + {¬a < b} :=
fun a b =>
  match a.blt b, ⋯ with
  | true, P => Sumbool.left P
  | false, Q => Sumbool.right Q
```)
],
  "sumbool로 결정 절차 특성화하기 14": [
이렇게 정의한 `ltDec`은 정리 `ltb_reflect`를 쓰고 있는데도 완전히 계산 가능합니다. 이것이 당연하지 않은 이유와 Lean에서 성립하는 이유는 아래에서 살펴봅니다.
],
  "sumbool로 결정 절차 특성화하기 15": ```lean
end ScratchPad
```,
  "sumbool로 결정 절차 특성화하기 16": [
=== Lean 코어 라이브러리의 `Decidable` <vfa-Decide--2-1>
],
  "sumbool로 결정 절차 특성화하기 17": [
```lean
namespace ScratchPad2

#print Decidable
```

#output(severity: "information", ```
class Decidable (p : Prop) : Type
number of parameters: 1
fields:
  Decidable.decide : Bool
  Decidable.reflects_decide : (decide p).Reflects p
constructor:
  Decidable.intro {p : Prop} (decide : Bool) (reflects_decide : decide.Reflects p) : Decidable p
```)

```lean
#check @isTrue
#check @isFalse
```

#output(severity: "information", ```
@isTrue : {p : Prop} → p → Decidable p
```)

#output(severity: "information", ```
@isFalse : {p : Prop} → ¬p → Decidable p
```)
],
  "sumbool로 결정 절차 특성화하기 18": [
Lean 코어 라이브러리에서 `Sumbool`이 하던 일을 맡는 것은 #xlink(<lf-Typeclasses>)[Typeclasses]에서 본 타입클래스 `Decidable`입니다. `Decidable p` 값은 `Sumbool p (¬ p)` 값처럼 `p`의 증명이나 `¬ p`의 증명 가운데 하나를 담지만, 그 밖에 어느 쪽인지를 불리언 필드 `decide`로 따로 담아 둡니다. 증명을 담는 필드 `reflects_decide`의 타입을 보세요. 바로 앞 절의 `Bool.Reflects`입니다! 즉, `Decidable`은 불리언과 리플렉션 증명을 하나로 묶은 것입니다. 두 경우의 값을 만드는 함수는 `isTrue`와 `isFalse`이고, 이 둘은 `match`의 패턴으로도 쓸 수 있습니다. 명제 `p`는 암묵적 인자이므로 `isTrue`에는 `p`의 증명 하나만 넘기면 됩니다. 따라서 다음과 같이 사용합니다.
],
  "le_dec": ```lean
def ltDec (a b : Nat) : Decidable (a < b) :=
  match Nat.blt a b, ltb_reflect a b with
  | true, P => isTrue P
  | false, Q => isFalse Q

def leDec (a b : Nat) : Decidable (a ≤ b) :=
  match Nat.ble a b, leb_reflect a b with
  | true, P => isTrue P
  | false, Q => isFalse Q
```,
  "sumbool로 결정 절차 특성화하기 19": [
이제 불리언 `Nat.ble`은 전혀 언급하지 않고, 삽입 정렬 구현에서 `leDec`을 직접 사용해 봅시다. Lean의 `if`는 `Decidable` 값이 아니라 명제를 조건으로 받으므로, `leDec x h`의 두 경우는 `match`로 나눕니다.
],
  "insert": ```lean
def insert (x : Nat) (l : List Nat) : List Nat :=
  match l with
  | [] => [x]
  | h :: t =>
    -- `if x ≤ h then … else …`라고 쓰면 타입클래스 해소가 찾아 준
    -- 코어 라이브러리의 인스턴스 `Nat.decLe x h`로 경우를 나눕니다.
    match leDec x h with
    | isTrue _ => x :: h :: t
    | isFalse _ => h :: insert x t

def sort (l : List Nat) : List Nat :=
  match l with
  | [] => []
  | h :: t => insert h (sort t)

inductive Sorted : List Nat → Prop where
  | nil : Sorted []
  | singleton {x : Nat} : Sorted [x]
  | cons {x y : Nat} {l : List Nat} (hxy : x ≤ y) (hyl : Sorted (y :: l)) :
      Sorted (x :: y :: l)
```,
  "연습문제 insert_sorted_le_dec": body => exercise(stars: 2, name: "insert_sorted", body),
  "insert_sorted": ```lean
theorem insert_sorted (a : Nat) (l : List Nat) (h : Sorted l) :
    Sorted (insert a l) := by
  induction h with
  | nil => constructor
  | @singleton x =>
    unfold insert
    cases leDec a x with
```,
  "sumbool로 결정 절차 특성화하기 20": [
아래의 `isTrue` 경우와 `isFalse` 경우에서 증명 상태를 보세요. `isTrue` 경우에는 선 위에 `hle : a ≤ x`가 있습니다. `isFalse` 경우에는 `hgt : ¬a ≤ x`가 있습니다. 이것들은 `cases leDec a x`가 자동으로 넣어 준 것입니다. (`isTrue`와 `isFalse`는 `Decidable`의 생성자가 아니라 함수이므로, 목표 안의 `match`에서는 이들이 `{ decide := true, … }` 꼴로 보입니다. `simp only []`로 이 `match`를 계산해 버릴 수 있습니다.) 이제 나머지 증명은 #link(<vfa-Sort>)[Sort]에서 했던 것처럼 진행하면 됩니다. 다만 `bdestruct (_ ≤ _)` 대신 `cases leDec _ _`를 사용합니다.
],
  "sumbool로 결정 절차 특성화하기 21": ```lean
    | isTrue hle => sorry
    | isFalse hgt => sorry
  | @cons x y l hxy hyl ih => sorry
```,
  // 결정 가능성과 계산 가능성
  "결정 가능성과 계산 가능성 1": [
고전 논리에는 공리 `∀ P, P ∨ ¬P`가 있습니다. 이 명제는 공리를 하나도 쓰지 않는 Lean 논리의 핵심부에서는 증명할 수 없습니다. 하지만 그 부정 역시 증명할 수 없습니다. 실제로 Lean 코어 라이브러리는 선택 공리 `Classical.choice`를 공리로 두고, 이로부터 배중률 `Classical.em`을 정리로 증명합니다. #xlink(<lf-Logic>)[Logic] 장에서 본 그대로입니다. 그래도 시스템은 여전히 일관됩니다(즉, `False`를 증명할 방법이 없습니다).
],
  "결정 가능성과 계산 가능성 2": [
하지만 `P ∨ ¬P`는 `Decidable P`보다 약한 진술입니다. `Decidable P` 값으로부터는 `isTrue`와 `isFalse` 중 어느 쪽인지를 실제로 _계산_할 수 있습니다(`#eval`이나 `#reduce`로). 반면 `P ∨ ¬P`의 증명으로부터는 `P`가 참인지 계산할 수 없습니다. 물론 증명 안에서는 그것을 `cases`로 나눌 수 있지만, 계산 안에서는 그럴 수 없습니다. (#xlink(<lf-Typeclasses>)[Typeclasses]에서 본 `Classical.propDecidable`처럼 공리로 만든 `Decidable` 값은 예외입니다. 그 까닭은 아래에서 봅니다.)
],
  "결정 가능성과 계산 가능성 3": [
대부분의 경우에는 고전 논리의 `P ∨ ¬P`에 기댈 필요가 없습니다. 구체적인 술어에 대해서는 `P ∨ ¬P`를 (고전 논리의 공리 없이) 정리로 증명하는 구체적인 방법이 있기 때문입니다. 예를 들어 자연수에 대한 미만 관계는 결정 가능하며, (공리가 아닌 정리로서) `ltb_reflect`나 `ltDec`이 존재한다는 사실이 이를 보여 줍니다. 코어 라이브러리의 `Decidable.em`은 `Decidable p` 인스턴스만 있으면 `p ∨ ¬p`를 증명해 줍니다.
],
  "결정 가능성과 계산 가능성 4": [
게다가 이 "책"에서 우리가 관심을 두는 것은 _알고리즘_입니다. 공리 `P ∨ ¬P`는 `P`가 참인지 계산하는 알고리즘을 주지 않습니다. 위의 `insert` 정의에서 보았듯이, `leDec`이나 `ltDec` 같은 결정 함수는 `3 < 7`이거나 `¬ 3 < 7`이라는 정리로 쓸 수 있을 뿐만 아니라 `3 < 7`인지를 계산하는 함수로도 쓸 수 있습니다. Lean에서는 공리로 계산할 수 없습니다! 직접 해 봅시다.
],
  "lt_dec_axiom_1": ```lean
axiom lt_dec_axiom_1 : ∀ (i j : Nat), i < j ∨ ¬ i < j
```,
  "max": code-role("error", expect: "can only eliminate into")[```lean
def max (i j : Nat) : Nat :=
  match lt_dec_axiom_1 i j with
  | Or.inl _ => j
  | Or.inr _ => i
```],
  "결정 가능성과 계산 가능성 5": [
이것은 동작하지 않습니다. `lt_dec_axiom_1 i j`의 타입 `i < j ∨ ¬ i < j`는 명제이고, Lean은 명제의 증명에 대한 `match`로 `Nat` 같은 데이터를 만드는 것을 허락하지 않기 때문입니다. 오류 메시지가 말하는 것(`Or.casesOn`은 `Prop`으로만 제거할 수 있다)이 바로 그 뜻입니다. 같은 명제의 증명은 모두 같은 것으로 취급되므로, 증명이 어떤 모양이냐에 따라 계산 결과가 달라져서는 안 되는 것입니다. (Lean의 `if`는 증명이 아니라 명제를 조건으로 받으므로 `if lt_dec_axiom_1 i j then j else i`라고 쓸 수도 없습니다.) 그럼 다른 공리를 시도해 봅시다.
],
  "lt_dec_axiom_2": [
```lean
axiom ltDecAxiom2 : ∀ (i j : Nat), Decidable (i < j)
```

#code-role("error")[```lean
-- 먼저 그냥 정의해 봅시다.
def maxWithAxiom (i j : Nat) : Nat :=
  match ltDecAxiom2 i j with
  | isTrue _ => j
  | isFalse _ => i
```]

#output(severity: "error", ```
`VFA.Decide.ScratchPad2.ltDecAxiom2` not supported by code generator; consider marking definition as `noncomputable`
```)

```lean
-- 오류 메시지가 권하는 대로 `noncomputable`을 붙입니다.
noncomputable def maxWithAxiom (i j : Nat) : Nat :=
  match ltDecAxiom2 i j with
  | isTrue _ => j
  | isFalse _ => i
```
],
  "결정 가능성과 계산 가능성 6": [
이번에는 타입 검사를 통과합니다. `ltDecAxiom2 i j`의 타입 `Decidable (i < j)`는 명제가 아니라 데이터의 타입이고, `isTrue`와 `isFalse`로 나누어 `Nat`을 만들 수 있기 때문입니다. 그런데 Lean은 정의를 받아들일 때 실행할 수 있는 코드로도 컴파일하는데, 공리 `ltDecAxiom2`에는 본문이 없으니 실행할 코드도 없습니다. 그래서 오류가 났습니다. 오류 메시지가 권하는 대로 `noncomputable`을 붙이면, 이 정의는 계산하지 않겠다고 선언하는 셈이 되어 정의가 받아들여집니다.
],
  "결정 가능성과 계산 가능성 7": [
```lean
#reduce maxWithAxiom 3 7
```

#output(severity: "information", ```
Bool.rec (motive := fun x =>
  (reflects_decide : x.Reflects (3 < 7)) → (fun x => Nat) { decide := x, reflects_decide := reflects_decide })
  (fun reflects_decide => 3) (fun reflects_decide => 7) (ltDecAxiom2 3 7).1 ⋯
```)

#code-role("error")[```lean
#eval maxWithAxiom 3 7
```]

#output(severity: "error", ```
failed to compile definition, consider marking it as 'noncomputable' because it depends on 'maxWithAxiom', which is 'noncomputable'
```)
],
  "결정 가능성과 계산 가능성 8": [
`#reduce`는 별로 계산을 해 주지 않았습니다! 결과의 끝부분 `(ltDecAxiom2 3 7).1`은 공리가 주는 `Decidable` 값의 불리언 필드 `decide`인데, 공리에는 본문이 없으니 이 값은 더 계산되지 않습니다. `#eval`은 아예 실행하지 못합니다. `maxWithAxiom`이 `noncomputable`이기 때문입니다. `unfold`를 써서 증명해 봅시다.
],
  "prove_with_max_axiom": ```lean
theorem prove_with_max_axiom : maxWithAxiom 3 7 = 7 := by
  unfold maxWithAxiom
  try rfl  -- 아무것도 하지 않습니다. rfl은 실패합니다
  -- 이 줄의 주석을 풀고 시도해 보세요:
  --   unfold ltDecAxiom2
  cases ltDecAxiom2 3 7 with
  | isTrue _ => rfl
  | isFalse n =>
    exfalso
    apply n
    lia
```,
  "결정 가능성과 계산 가능성 9": [
Lean에 공리(`axiom`)를 추가하는 것은 위험합니다. 일관되지 않은 공리를 추가하면 `False`를 증명할 수 있게 됩니다. 그러면 많은 것을 손쉽게 증명할 수 있어 편리하긴 하지만, 건전하지 않으므로 그 증명들은 쓸모가 없습니다.
],
  "결정 가능성과 계산 가능성 10": ```lean
end ScratchPad2
```,
  "결정 가능성과 계산 가능성 11": [
== 정리와 계산 <vfa-Decide--4>
],
  "compute_with_lt_dec": ```lean
theorem compute_with_ltDec :
    (match ScratchPad2.ltDec 3 7 with
     | isTrue _ => 7
     | isFalse _ => 3) = 7 := by
  rfl
```,
  "결정 가능성과 계산 가능성 12": [
이번에는 `rfl`로 증명됩니다! `ScratchPad2.ltDec`은 `theorem`으로 증명한 정리 `ltb_reflect`를 써서 정의했는데도 계산이 끝까지 진행된 것입니다. 이것은 당연한 일이 아닙니다. 계산이 정리의 증명을 펼쳐 봐야 한다면, 증명은 계산하라고 만든 것이 아니므로 계산이 거기서 막힐 수 있습니다. 하지만 `ltDec`은 증명 `ltb_reflect 3 7`이 아니라 불리언 `Nat.blt 3 7`로 경우를 나누고, 증명은 결과에 실어 나르기만 합니다. 마찬가지로 `match`가 `isTrue`와 `isFalse`를 가릴 때 보는 것은 `Decidable` 값의 불리언 필드 `decide`뿐이고, 증명 필드 `reflects_decide`는 들여다볼 필요가 없습니다. 게다가 Lean에서는 같은 명제의 두 증명이 언제나 정의상 같으므로(#xlink(<lf-ProofObjects>)[ProofObjects]의 증명 무관성), 계산 결과가 증명의 생김새에 따라 달라질 일도 없습니다.
],
  "결정 가능성과 계산 가능성 13": [
코어 라이브러리의 인스턴스 `Nat.decLt`로 계산해도 물론 됩니다. `if 3 < 7 then 7 else 3`의 `if`가 타입클래스 해소로 찾아 쓰는 인스턴스가 바로 `Nat.decLt 3 7`입니다. #link(<vfa-Perm>)[Perm]에서 보았듯이 `Nat.decLt a b`는 `Nat.blt a b`와 `ltb_reflect a b`의 묶음과 정의상 같으므로, 우리가 만든 `ScratchPad2.ltDec`과 사실상 같은 것입니다.
],
  "compute_with_StdLib_lt_dec": ```lean
theorem compute_with_Nat_decLt : (if 3 < 7 then 7 else 3) = 7 := by
  rfl
```,
  "결정 가능성과 계산 가능성 14": [
Lean 코어 라이브러리에는 `Decidable` 인스턴스가 많이 있습니다. Lean에는 `Search` 같은 명령이 없지만, `#synth` 명령으로 특정한 명제에 대해 타입클래스 해소가 찾아 주는 인스턴스를 확인할 수 있습니다. 그 인스턴스의 타입은 `#check`로 볼 수 있습니다. 여기 보이는 것은 일부일 뿐이며, 라이브러리 문서에서 이름에 `dec`이나 `Decidable`이 들어간 선언을 훑어보면 훨씬 더 많이 찾을 수 있습니다.
],
  "결정 가능성과 계산 가능성 15": [
```lean
#synth Decidable (3 < 7)
#synth Decidable (3 ≤ 7)
#synth Decidable (3 > 7)
#synth Decidable (3 = 7)
#synth Decidable (true = false)
#synth Decidable ((3 : Int) < 7)
#synth Decidable ([1, 3, 4] = [1, 4, 3])
#synth Decidable (4 ∈ [3, 1, 4])
```

#output(severity: "information", ```
Nat.decLt 3 7
```)

#output(severity: "information", ```
Nat.decLe 3 7
```)

#output(severity: "information", ```
Nat.decLt 7 3
```)

#output(severity: "information", ```
instDecidableEqNat 3 7
```)

#output(severity: "information", ```
instDecidableEqBool true false
```)

#output(severity: "information", ```
Int.decLt 3 7
```)

#output(severity: "information", ```
instDecidableEqList [1, 3, 4] [1, 4, 3]
```)

#output(severity: "information", ```
List.instDecidableMemOfLawfulBEq 4 [3, 1, 4]
```)

```lean
#check @Decidable.intro
#check @instDecidableEqList
#check @List.instDecidableMemOfLawfulBEq
```

#output(severity: "information", ```
@Decidable.intro : {p : Prop} → (decide : Bool) → decide.Reflects p → Decidable p
```)

#output(severity: "information", ```
@instDecidableEqList : {α : Type u_1} → [DecidableEq α] → DecidableEq (List α)
```)

#output(severity: "information", ```
@List.instDecidableMemOfLawfulBEq : {α : Type u_1} →
  [inst : BEq α] → [LawfulBEq α] → (a : α) → (as : List α) → Decidable (a ∈ as)
```)
],
  "결정 가능성과 계산 가능성 16": [
`instDecidableEqList`의 타입은 살펴볼 만합니다. 원소 타입 `α`에 대한 결정 가능한 동등성 `DecidableEq α`가 있으면, `instDecidableEqList`가 타입 `List α`에 대한 결정 가능한 동등성을 계산해 준다는 뜻입니다. 대괄호로 둘러싼 인자는 보통 타입클래스 해소가 채워 주지만, 이름 앞에 `@`를 붙이면 직접 넘길 수도 있습니다. (`Decidable.intro`는 불리언과 리플렉션 증명으로 `Decidable` 값을 만드는 생성자입니다.) 직접 해 보세요.
],
  "list_nat_eq_dec": [
```lean
def listNatEqDec : (al bl : List Nat) → Decidable (al = bl) :=
  @instDecidableEqList Nat Nat.decEq

#eval match listNatEqDec [1, 3, 4] [1, 4, 3] with
  | isTrue _ => true
  | isFalse _ => false

#eval match listNatEqDec [1, 3, 4] [1, 3, 4] with
  | isTrue _ => true
  | isFalse _ => false
```

#output(severity: "information", ```
false
```)

#output(severity: "information", ```
true
```)
],
  "연습문제 list_nat_in": body => exercise(stars: 2, name: "listNatIn", body),
  "list_nat_in": ```lean
def listNatIn (i : Nat) (al : List Nat) : Decidable (i ∈ al) :=
  sorry

example :
    (match listNatIn 4 [3, 1, 4, 1, 5, 9, 2, 6] with
     | isTrue _ => true
     | isFalse _ => false) = true := by
  -- rfl
  sorry
```,
  "결정 가능성과 계산 가능성 17": [
일반적으로 `instDecidableEqList`와 `List.instDecidableMemOfLawfulBEq`를 넘어서, Lean의 증명으로서의 프로그램(programs-as-proof) 언어와 타입클래스를 사용하면 프로그래밍 가능한 결정 가능성 계산법 전체를 구성할 수 있습니다. 실제로 코어 라이브러리가 그렇게 되어 있습니다. 예를 들어 `3 < 7 ∧ ¬ 7 ≤ 3`의 `Decidable` 인스턴스는 `instDecidableAnd`와 `instDecidableNot`이 `Nat.decLt`와 `Nat.decLe`를 조립해서 만들어 냅니다. 하지만 그게 좋은 생각일까요? 계속 읽어 보세요!
],
  "결정 가능성과 계산 가능성 18": [
== `Bool.Reflects`와 `Decidable`의 장단점 <vfa-Decide--5>
],
  "결정 가능성과 계산 가능성 19": [
지금까지 결정 절차를 프로그래밍하는 두 가지 방법을 보였습니다. 하나는 `Bool.Reflects`를 쓰는 방법이고, 다른 하나는 `Sumbool`이나 `Decidable`처럼 명제의 증명과 그 부정의 증명 가운데 하나를 돌려주는 방법입니다.
],
  "결정 가능성과 계산 가능성 20": [
- `Decidable`을 쓰면 _두_ 가지를 정의합니다. 하나는 `Nat.lt : Nat → Nat → Prop` 같은 `Prop` 위의 연산자이고, 다른 하나는 `ltDec : ∀ (i j : Nat), Decidable (i < j)` 같은 결정 가능성 "정리"입니다. "정리"에 따옴표를 친 것은 이것이 _단지_ 정리인 것만이 아니라 계산 가능한 함수이기도 하기 때문입니다.
- `Bool.Reflects`를 쓰면 _세_ 가지를 정의합니다. `Prop` 위의 연산자, (`Nat.blt : Nat → Nat → Bool` 같은) `Bool` 위의 연산자, 그리고 이 둘을 연관 짓는 (`ltb_reflect` 같은) 정리입니다.
],
  "결정 가능성과 계산 가능성 21": [
세 가지를 정의하는 것은 두 가지를 정의하는 것보다 일이 많아 보입니다. 하지만 오히려 더 쉽고 효율적일 수 있습니다. `Bool`로 프로그래밍하면 함수의 구현 방식을 더 잘 제어할 수 있고, 의존 타입을 까다롭게 써야 하는 경우가 줄어듭니다.
],
  "결정 가능성과 계산 가능성 22": [
Lean은 둘 중 하나를 고르는 대신 두 방법을 합쳤습니다. `Decidable p`는 불리언 `decide`와 그 불리언이 `p`를 반영한다는 증명 `reflects_decide : decide.Reflects p`를 하나로 묶은 것입니다. 실제로 `Nat.decLt a b`는 `Nat.blt a b`와 `ltb_reflect a b`의 묶음입니다. 그래서 인스턴스를 만들 때는 `Bool.Reflects` 방식처럼 불리언 함수와 리플렉션 정리를 따로 마련해 `Decidable.intro`로 묶을 수 있고, 쓸 때는 `if a < b then … else …`처럼 명제만 말하면 타입클래스 해소가 인스턴스를 찾아 줍니다. 계산은 불리언 필드만 보고 이루어지므로 증명이 계산을 가로막지도 않습니다. Lean 라이브러리의 결정 절차는 거의 모두 `Decidable` 인스턴스로 주어지므로, 여러분도 자주 마주칠 테고 그것이 무엇을 하는지 이해해 둘 가치가 있습니다. 두 방법 모두 증명을 곁들여 프로그래밍하는 합리적인 방법입니다.
],
  "결정 가능성과 계산 가능성 23": ```lean
end VFA.Decide
```,
)

#decide(..side(ids, parts, tokens: tokens))

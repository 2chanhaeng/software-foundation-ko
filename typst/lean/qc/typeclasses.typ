// Typeclasses: Rocq 타입클래스 길잡이: 이 판의 몫. 본문은 /common/qc/typeclasses.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/qc/typeclasses.typ": typeclasses
#show: chapter

#let ids = (
  "Typeclasses": <qc-Typeclasses>,
  "기초": <qc-Typeclasses--1>,
  "클래스와 인스턴스": <qc-Typeclasses--1-1>,
  "매개변수화된 인스턴스: 기존 타입클래스에서 새 타입클래스로": <qc-Typeclasses--1-2>,
  "클래스 계층": <qc-Typeclasses--1-3>,
  "동작 원리": <qc-Typeclasses--2>,
  "암묵적 일반화": <qc-Typeclasses--2-1>,
  "레코드는 곱이다": <qc-Typeclasses--2-2>,
  "타입클래스는 레코드다": <qc-Typeclasses--2-3>,
  "인스턴스 추론": <qc-Typeclasses--2-4>,
  "타입클래스와 증명": <qc-Typeclasses--3>,
  "명제인 타입클래스 멤버": <qc-Typeclasses--3-1>,
  "하위 구조": <qc-Typeclasses--3-2>,
  "유용한 타입클래스 몇 가지": <qc-Typeclasses--4>,
  "Dec": <qc-Typeclasses--4-1>,
  "Monad": <qc-Typeclasses--4-2>,
  "그 밖의 타입클래스": <qc-Typeclasses--4-3>,
  "인스턴스화 제어하기": <qc-Typeclasses--5>,
  "\"기본값 정하기\"": <qc-Typeclasses--5-1>,
  "힌트 데이터베이스 조작하기": <qc-Typeclasses--5-2>,
  "디버깅": <qc-Typeclasses--6>,
  "인스턴스화 실패": <qc-Typeclasses--6-1>,
  "비종료": <qc-Typeclasses--6-2>,
  "다른 구조화 메커니즘": <qc-Typeclasses--7>,
  "전문가의 조언": <qc-Typeclasses--8>,
  "Matthieu Sozeau": <qc-Typeclasses--8-1>,
  "John Wiegley": <qc-Typeclasses--8-2>,
  "Michael Soegtrop": <qc-Typeclasses--8-3>,
  "Abhishek Anand": <qc-Typeclasses--8-4>,
  "더 읽을거리": <qc-Typeclasses--9>,
  "qc-Bib-Wadler-and_Blott_1989": <qc-Bib-Wadler-and_Blott_1989>,
)

#let tokens = (
  "A": (body: [`α`], batchim: false),
  "B": (body: [`β`], batchim: false),
  "Eq": (body: [`Eqb`], batchim: false),
  "Ord": (body: [`Ordb`], batchim: false),
  "show": (body: [`Show.show`], batchim: false),
  "string": (body: [`String`], batchim: true),
  "nat": (body: [`Nat`], batchim: true),
  "bool": (body: [`Bool`], batchim: true, rieul: true),
  "option": (body: [`Option`], batchim: true),
  "None": (body: [`none`], batchim: true),
  "list": (body: [`List`], batchim: false),
  "Dec": (body: [`Decidable`], batchim: false),
  "bool→bool": (body: [`Bool → Bool`], batchim: true, rieul: true),
  "bool→A": (body: [`Bool → α`], batchim: false),
  "bool→bool→nat": (body: [`Bool → Bool → Nat`], batchim: true),
  "nat→nat": (body: [`Nat → Nat`], batchim: true),
  "Build_Point": (body: [`Point.mk`], batchim: false),
)

#let parts = (
  // Typeclasses
  "Typeclasses 1": [
- `showList : {α : Type} → (α → String) → List α → String`
- `showPair : {α β : Type} → (α → String) → (β → String) → α × β → String`
],
  "Typeclasses 2": [
이 길잡이에서는 Lean 타입클래스의 핵심 기능을 소개하고, 그것이 어떻게 구현되어 있는지 설명하며, Lean 코어 라이브러리에서 찾을 수 있는 유용한 타입클래스 몇 가지를 살펴보고, 타입클래스를 실제로 쓸 때 도움이 되는 조언을 모아 둡니다. 타입클래스의 기초는 _Logical Foundations_의 #xlink(<lf-Typeclasses>)[Typeclasses] 장에서 이미 다루었으므로, 여기서는 그 위에서 조금 더 깊이 들어가, 테스팅에 쓰이는 타입클래스와 이 권에서 쓰는 Plausible이 기대는 메커니즘을 중심으로 살펴봅니다.
],
  // 기초
  // 클래스와 인스턴스
  "Show": [
```lean
namespace QC.Typeclasses

open Plausible
```

```lean
class Show (α : Type) where
  «show» : α → String
```
],
  "클래스와 인스턴스 1": [
`Show` 타입클래스는 값을 문자열로 바꿀 수 있는 타입들, 즉 `α → String` 타입의 함수 `show`를 정의할 수 있는 타입 `α`들을 "분류"하는 것으로 생각할 수 있습니다. `show`는 Lean의 키워드이므로 필드 이름은 `«show»`처럼 프랑스식 따옴표로 감싸 씁니다. 클래스 밖에서는 이 함수를 `Show.show`라는 이름으로 부릅니다.
],
  "클래스와 인스턴스 2": [
`Bool`이 그런 타입이라는 것은, 이 함수를 증인으로 제시하는 `instance` 선언을 작성해서 밝힐 수 있습니다.
],
  "showBool": ```lean
instance showBool : Show Bool where
  «show» := fun (b : Bool) => if b then "true" else "false"
```,
  "클래스와 인스턴스 3": [
이렇게 선언한 인스턴스는 이 파일을 임포트하는 모든 곳에서 쓰입니다. 쓰이는 범위를 좁히려면 `scoped instance`(인스턴스를 선언한 네임스페이스 안에서, 또는 그 네임스페이스를 열었을 때만 쓰임)나 `local instance`(현재 섹션이나 파일 안에서만 쓰임)라고 씁니다.
],
  "클래스와 인스턴스 4": [
```lean
#eval Show.show true
```

#output(severity: "information", ```
"true"
```)
],
  "primary": [
```lean
inductive Primary where
  | red | green | blue

instance showPrimary : Show Primary where
  «show» :=
    fun (c : Primary) =>
      match c with
      | .red => "Red"
      | .green => "Green"
      | .blue => "Blue"

#eval Show.show Primary.green
```

#output(severity: "information", ```
"Green"
```)
],
  "string_of_nat_aux": [
```lean
def stringOfNatAux (time n : Nat) (acc : String) : String :=
  let d := match n % 10 with
    | 0 => "0" | 1 => "1" | 2 => "2" | 3 => "3" | 4 => "4" | 5 => "5"
    | 6 => "6" | 7 => "7" | 8 => "8" | _ => "9"
  let acc' := d ++ acc
  match time with
  | 0 => acc'
  | time' + 1 =>
    match n / 10 with
    | 0 => acc'
    | n' => stringOfNatAux time' n' acc'

def stringOfNat (n : Nat) : String :=
  stringOfNatAux n n ""

instance showNat : Show Nat where
  «show» := stringOfNat

#eval Show.show 42
```

#output(severity: "information", ```
"42"
```)
],
  "연습문제 showNatBool": body => exercise(stars: 1, name: "showNatBool", body),
  "클래스와 인스턴스 5": ```lean
--  여기를 채우세요
```,
  "showOne": [
```lean
def showOne {α : Type} [Show α] (a : α) : String :=
  "The value is " ++ Show.show a

#eval showOne true
#eval showOne 42
```

#output(severity: "information", ```
"The value is true"
```)

#output(severity: "information", ```
"The value is 42"
```)
],
  "클래스와 인스턴스 6": [
매개변수 `[Show α]`는 _클래스 제약(class constraint)_입니다. _Logical Foundations_의 #xlink(<lf-Typeclasses>)[Typeclasses] 장에서 본 인스턴스 암묵적 인자로, 함수 `showOne`이 `Show` 클래스에 속하는 타입 `α`에만 적용될 것임을 나타냅니다.
],
  "showTwo": [
```lean
def showTwo {α β : Type} [Show α] [Show β] (a : α) (b : β) : String :=
  "First is " ++ Show.show a ++ " and second is " ++ Show.show b

#eval showTwo true 42
#eval showTwo Primary.red Primary.green
```

#output(severity: "information", ```
"First is true and second is 42"
```)

#output(severity: "information", ```
"First is Red and second is Green"
```)
],
  "연습문제 missingConstraint": body => exercise(stars: 1, name: "missingConstraint", body),
  "클래스와 인스턴스 7": [
타입클래스의 또 다른 기본 예를 들어 보겠습니다. (불리언) 동등성 검사를 갖춘 타입을 나타내는 클래스입니다. Lean에서 `Eq`는 명제적 동등성 `x = y` 자체의 이름이고, 코어 라이브러리에는 이미 이런 클래스 `BEq`(연산자 `==`)가 있으므로, 우리 클래스는 `Eqb`라고 부르고 연산자는 `=?`로 쓰겠습니다.
],
  "Eq": ```lean
class Eqb (α : Type) where
  eqb : α → α → Bool

scoped infix:50 " =? " => Eqb.eqb
```,
  "eqBool": ```lean
instance eqBool : Eqb Bool where
  eqb := fun (b c : Bool) =>
    match b, c with
    | true, true => true
    | true, false => false
    | false, true => false
    | false, false => true

instance eqNat : Eqb Nat where
  eqb := Nat.beq
```,
  "연습문제 boolArrowBool": body => exercise(stars: 3, name: "boolArrowBool", optional: true, body),
  "클래스와 인스턴스 8": ```lean
--  여기를 채우세요
```,
  // 매개변수화된 인스턴스: 기존 타입클래스에서 새 타입클래스로
  "showPair": [
```lean
instance showPair {α β : Type} [Show α] [Show β] : Show (α × β) where
  «show» p :=
    let (a, b) := p
    "(" ++ Show.show a ++ "," ++ Show.show b ++ ")"

#eval Show.show (true, 42)
```

#output(severity: "information", ```
"(true,42)"
```)
],
  "eqPair": ```lean
instance eqPair {α β : Type} [Eqb α] [Eqb β] : Eqb (α × β) where
  eqb p₁ p₂ :=
    let (p1a, p1b) := p₁
    let (p2a, p2b) := p₂
    (p1a =? p2a) && (p1b =? p2b)
```,
  "매개변수화된 인스턴스: 기존 타입클래스에서 새 타입클래스로 1": [
\...리스트를 위한 `Show`는 이렇습니다. 이어서 Lean의 코어 라이브러리가 같은 목적으로 제공하는 클래스도 함께 보겠습니다. 사람이 읽을 문자열을 만드는 `ToString`(함수 `toString`)과, 값을 Lean 코드처럼 보여 주는 `Repr`(함수 `repr`)입니다. 둘 다 쌍과 리스트를 위한 매개변수화된 인스턴스를 이미 갖추고 있고, 새로 정의한 타입의 `Repr` 인스턴스는 `deriving`으로 Lean이 만들어 줍니다. `#eval`은 결과를 보여 줄 때 주로 `Repr`를 쓰고, Plausible도 반례를 보여 줄 때 `Repr`를 쓰므로, 테스트할 타입에는 `Repr` 인스턴스를 갖춰 두는 것이 좋습니다.
],
  "showListAux": [
```lean
def showListAux {α : Type} (s : α → String) (l : List α) : String :=
  match l with
  | [] => ""
  | [h] => s h
  | h :: t => (s h ++ ", ") ++ showListAux s t

instance showList {α : Type} [Show α] : Show (List α) where
  «show» l := "[" ++ (showListAux Show.show l ++ "]")
```

```lean
-- 코어 라이브러리의 `ToString`과 `Repr`
#eval toString (true, 42)
#eval toString [(1, true), (2, false)]

-- 새로 정의한 타입의 `Repr` 인스턴스는 Lean이 유도해 줍니다.
deriving instance Repr for Primary

#eval [Primary.red, Primary.blue]
```

#output(severity: "information", ```
"(true, 42)"
```)

#output(severity: "information", ```
"[(1, true), (2, false)]"
```)

#output(severity: "information", ```
[QC.Typeclasses.Primary.red, QC.Typeclasses.Primary.blue]
```)
],
  "연습문제 eqEx": body => exercise(stars: 3, name: "eqEx", body),
  "매개변수화된 인스턴스: 기존 타입클래스에서 새 타입클래스로 2": ```lean
--  여기를 채우세요
```,
  "연습문제 boolArrowA": body => exercise(stars: 3, name: "boolArrowA", optional: true, body),
  "매개변수화된 인스턴스: 기존 타입클래스에서 새 타입클래스로 3": ```lean
--  여기를 채우세요
```,
  // 클래스 계층
  "클래스 계층 1": [
타입클래스를 계층으로 구성하고 싶을 때가 많습니다. 예를 들어 동등성과 작거나 같음 비교 연산자를 모두 지원하는 "순서 있는 타입"을 위한 타입클래스를 원할 수 있습니다. (Lean 코어 라이브러리에도 두 값을 `compare`로 비교하는 `Ord` 클래스가 있으므로, 이름이 겹치지 않도록 우리 클래스는 `Ordb`라고 부르겠습니다.)
],
  "OrdBad": ```lean
class OrdBad (α : Type) where
  eqbad : α → α → Bool
  lebad : α → α → Bool
```,
  "lt": ```lean
def lt {α : Type} [Eqb α] [OrdBad α] (x y : α) : Bool :=
  OrdBad.lebad x y && !(OrdBad.eqbad x y)
```,
  "Ord": [
```lean
class Ordb (α : Type) [Eqb α] where
  le : α → α → Bool

scoped infix:50 " <=? " => Ordb.le

#check Ordb
```

#output(severity: "information", ```
QC.Typeclasses.Ordb (α : Type) [Eqb α] : Type
```)
],
  "natOrd": ```lean
instance natOrd : Ordb Nat where
  le := Nat.ble
```,
  "max": ```lean
def max {α : Type} [Eqb α] [Ordb α] (x y : α) : α :=
  if Ordb.le x y then y else x
```,
  "연습문제 missingConstraintAgain": body => exercise(stars: 1, name: "missingConstraintAgain", body),
  "연습문제 ordMisc": body => exercise(stars: 3, name: "ordMisc", body),
  "클래스 계층 2": ```lean
--  여기를 채우세요
```,
  "연습문제 ordList": body => exercise(stars: 3, name: "ordList", body),
  "클래스 계층 3": ```lean
--  여기를 채우세요
```,
  // 동작 원리
  "동작 원리 1": [
=== 자동으로 속박되는 암묵적 인자 <qc-Typeclasses--2-1>
],
  "동작 원리 2": [
가장 먼저 이해해야 할 것은 선언의 시그니처에 나타난, 속박되지 않은 이름을 Lean이 어떻게 다루는가입니다. 이것은 _자동 속박 암묵적 인자(auto-bound implicit argument)_라는 상당히 범용적인 메커니즘으로, 타입클래스를 쓰는 함수를 짧게 선언하는 데 요긴하지만 다른 곳에서도 쓸 수 있습니다.
],
  "동작 원리 3": [
기본 아이디어는, 선언의 시그니처, 즉 콜론 앞의 바인더와 콜론 뒤의 타입에 나타난 속박되지 않은 이름이 그 선언의 맨 앞에서 암묵적 인자로 자동으로 속박된다는 것입니다.
],
  "동작 원리 4": [
이 동작은 옵션 `autoImplicit`가 켜고 끕니다. Lean의 기본값은 `true`이지만, Mathlib처럼 이 옵션을 꺼 두는 프로젝트도 많으므로 여기서는 명시적으로 켜 두겠습니다.
],
  "동작 원리 5": [
```lean
set_option autoImplicit true

-- `Nat`을 `Natt`로 잘못 쳤습니다.
def sameNat (n : Natt) : Natt := n

#check @sameNat
```

#output(severity: "information", ```
@sameNat : {Natt : Sort u_1} → Natt → Natt
```)
],
  "동작 원리 6": [
위의 `sameNat`이 보여 주듯이, 이 동작에는 함정이 있습니다. 옵션 `relaxedAutoImplicit`의 기본값도 `true`여서, 한 글자짜리 이름뿐 아니라 속박되지 않은 이름이면 무엇이든 자동으로 속박됩니다. 그래서 `Nat`을 `Natt`로 잘못 치면 오류 대신 `Natt`라는 새 암묵적 인자가 생겨 버립니다. 오타 때문에 영문 모를 동작이 일어나는 것을 막으려면 `relaxedAutoImplicit`를 끄면 됩니다. 그러면 `α`, `x₁`, `β'`처럼 한 글자에 첨자나 프라임이 붙은 이름만 자동으로 속박됩니다. 물론 `autoImplicit` 자체를 끄는 것이 가장 안전합니다.
],
  "showOne1": ```lean
def showOne1 [Show α] (a : α) : String :=
  "The value is " ++ Show.show a
```,
  "동작 원리 7": [
Lean은 `[Show α]` 안에 나타난 `α`가 속박되지 않았음을 알아채고, 앞에서 우리가 명시적으로 썼던 바인딩 `{α : Type}`을 자동으로 삽입합니다. `α`의 타입이 `Type`이라는 것은 `Show`의 매개변수 타입에서 알아냅니다.
],
  "동작 원리 8": [
```lean
#print showOne1
```

#output(severity: "information", ```
def QC.Typeclasses.showOne1 : {α : Type} → [Show α] → α → String :=
fun {α} [Show α] a => "The value is " ++ Show.show a
```)
],
  "동작 원리 9": [
출력에서 자동으로 삽입된 두 바인더 `{α : Type}`과 `[Show α]`는 모두 암묵적 인자입니다. 중괄호는 보통의 암묵적 인자를, 대괄호는 인스턴스 암묵적 인자를 나타냅니다. 즉 `showOne1`을 쓸 때마다 Lean은 타입 인자 `α`를 단일화로, `Show α` 증인을 인스턴스 합성으로 채워 넣습니다. 이 자동 삽입은 `@`를 써서 끌 수 있으므로, `showOne1`만 단독으로 쓰면 `@showOne1 _ _`와 같은 뜻이 됩니다.
],
  "동작 원리 10": [
사실 `[Show α]` 꼴에도 이름 하나가 숨어 있습니다. 바로 `Show` 제약 자체의 속박된 이름으로, 우리가 이름을 붙이지 않으면 Lean이 `inst`처럼 본문에서 가리킬 수 없는 이름을 지어 붙입니다. 이름을 붙이고 싶다면 클래스 제약을 이렇게 더 명시적으로 씁니다. (`[_ : Show α]`처럼 이름 자리에 밑줄을 쓰는 것은 Lean에서 허용되지 않습니다.)
],
  "showOne2": none,
  "동작 원리 11": none,
  "showOne3": ```lean
def showOne3 [h : Show α] (a : α) : String :=
  "The value is " ++ Show.show a
```,
  "동작 원리 12": [
이 형태는 본문에서 `Show α`에 대해 제공된 증거를 `h`라는 이름으로 명시적으로 가리킬 수 있게 해 준다는 장점이 있습니다. 일이 복잡해져서 무슨 일이 일어나는지 더 잘 이해하고 통제하기 위해 코드를 더 명시적으로 만들고 싶을 때 유용할 수 있습니다.
],
  "동작 원리 13": [
한 걸음 더 나아가 `a`의 타입까지 생략할 수 있을까요? Lean에서는 그럴 수 없습니다. Lean은 선언의 시그니처를 본문보다 먼저 정교화하므로, 본문의 `Show.show a`를 보고 `a`의 타입을 알아낼 수 없기 때문입니다.
],
  "showOne4": [
#code-role("error")[```lean
def showOne4 [Show α] a : String :=
  "The value is " ++ Show.show a
```]

#output(severity: "error", ```
Failed to infer type of binder `a`

Note: Because this declaration's type has been explicitly provided, all parameter types and holes (e.g., `_`) in its header are resolved before its body is processed; information from the declaration body cannot be used to infer what these values should be
```)
],
  "동작 원리 14": [
평소에는 암묵적인 인자들까지 출력하라고(`pp.explicit`) Lean에게 시키면, `showOne1`이 내부적으로는 앞의 `showOne`과 정확히 같은 모양이라는 것을 볼 수 있습니다. 실제로 `showOne`, `showOne1`, `showOne3`이 정의상 같다는 것을 `rfl`로 확인할 수도 있습니다.
],
  "동작 원리 15": [
```lean
set_option pp.explicit true in
#print showOne1

example : @showOne = @showOne1 := by rfl
example : @showOne = @showOne3 := by rfl
```

#output(severity: "information", ```
def QC.Typeclasses.showOne1 : {α : Type} → [Show α] → α → String :=
fun {α} [inst : Show α] a =>
  @HAppend.hAppend String String String (@instHAppendOfAppend String instAppendString) "The value is "
    (@Show.show α inst a)
```)
],
  "동작 원리 16": [
지금까지 본 예들은 자동 속박이 어떻게 동작하는지 보여 줍니다. 그럼 클래스가 계층으로 구성되면 어떨까요? 예를 들어 다음은 `max` 함수를 `Ordb` 제약 하나만으로 정의해 보려는 시도입니다.
],
  "max1": [
#code-role("error")[```lean
def max1 [Ordb α] (x y : α) : α :=
  if Ordb.le x y then y else x
```]

#output(severity: "error", ```
failed to synthesize instance of type class
  Eqb α

Hint: Type class instance resolution failures can be inspected with the `set_option trace.Meta.synthInstance true` command.
```)
],
  "동작 원리 17": [
Lean은 이 정의를 거부합니다. 자동 속박은 `α`의 바인딩은 채워 넣지만, `Ordb α`가 요구하는 `Eqb α` 인스턴스 인자까지 만들어 주지는 않기 때문입니다. 아래 `#check @Ordb`가 보여 주듯이 `Eqb α`는 `Ordb`의 인스턴스 암묵적 인자일 뿐이므로, `Ordb`를 쓰는 함수는 `[Eqb α]`도 함께 받아야 합니다. 계층의 아래쪽 클래스 하나만 적고 싶다면, _Logical Foundations_의 #xlink(<lf-Typeclasses--4>)[Typeclasses] 장의 `Monoid`처럼 클래스를 `extends`로 정의합니다. 그러면 `EqOrd α` 인스턴스 하나가 부모 클래스 `Eqb α`의 인스턴스도 함께 제공합니다.
],
  "동작 원리 18": [
```lean
#check @Ordb

class EqOrd (α : Type) extends Eqb α where
  le : α → α → Bool

def max1 [EqOrd α] (x y : α) : α :=
  if EqOrd.le x y then y else x

#check @max1
```

#output(severity: "information", ```
Ordb : (α : Type) → [Eqb α] → Type
```)

#output(severity: "information", ```
@max1 : {α : Type} → [EqOrd α] → α → α → α
```)
],
  "동작 원리 19": [
빠짐없이 다루기 위해, 자동 속박에 대해 마지막으로 몇 가지만 짚어 두겠습니다. 첫째, 앞의 `sameNat`에서 보았듯이 타입클래스가 전혀 관련되지 않은 상황에서도 쓰입니다. 예를 들어, 자유 변수는 암묵적으로 양화된다는 흔한 비형식적 관례를 따라, 자유 변수를 언급하는 양화된 명제를 쓰는 데 이것을 사용할 수 있습니다. 다음 정리의 진술에서 `x`와 `y`는 속박되지 않았지만, Lean이 암묵적 인자 `{x y : Nat}`로 속박해 줍니다.
],
  "commutativity_property": [
```lean
theorem commutativity_property : (x : Nat) + y = y + x := by
  lia

#check commutativity_property
```

#output(severity: "information", ```
QC.Typeclasses.commutativity_property {x y : Nat} : x + y = y + x
```)
],
  "동작 원리 20": [
자동 속박은 선언의 시그니처에서만 일어납니다. 따라서 본문에 나타난 속박되지 않은 이름은, 말이 될 것 같은 경우에도 그냥 오류입니다.
],
  "implicit_fun": [
#code-role("error")[```lean
def implicitFun := x + y
```]

#output(severity: "error", ```
Unknown identifier `x`
```)
],
  "동작 원리 21": [
자동으로 속박된 인자는 언제나 암묵적이므로, 앞의 `commutativity_property`를 특정한 수에 적용하려면 `@`를 쓰거나 이름 붙인 인자로 넘겨야 합니다.
],
  "동작 원리 22": none,
  "동작 원리 23": none,
  "동작 원리 24": [
```lean
#check @commutativity_property 2 3
#check commutativity_property (x := 2) (y := 3)
```

#output(severity: "information", ```
commutativity_property : 2 + 3 = 3 + 2
```)

#output(severity: "information", ```
commutativity_property : 2 + 3 = 3 + 2
```)
],
  "동작 원리 25": [
자동으로 속박된 인자를 명시적 인자로 만드는 방법은 없습니다. 명시적 인자가 필요하면 `(x y : Nat)`처럼 바인더를 직접 쓰면 됩니다.
],
  "implicit_fun1": none,
  "동작 원리 26": [
=== 구조체는 곱이다 <qc-Typeclasses--2-2>
],
  "동작 원리 27": [
Lean은 레코드, 즉 _구조체(structure)_를 정의하고 사용하기 위한 편리한 구문을 제공합니다.
],
  "동작 원리 28": [
구조체 타입은 사용하기 전에 선언해야 합니다. 예를 들면 다음과 같습니다.
],
  "Point": ```lean
structure Point where
  px : Nat
  py : Nat
```,
  "동작 원리 29": [
내부적으로 이 선언은 생성자가 하나뿐인 귀납 타입이 됩니다. `#print`로 확인해 보면, 생성자의 이름은 따로 정하지 않았으므로 `Point.mk`입니다.
],
  "동작 원리 30": [
```lean
#print Point
```

#output(severity: "information", ```
structure QC.Typeclasses.Point : Type
number of parameters: 0
fields:
  QC.Typeclasses.Point.px : Nat
  QC.Typeclasses.Point.py : Nat
constructor:
  QC.Typeclasses.Point.mk (px py : Nat) : Point
```)
],
  "동작 원리 31": [
```lean
#check Point.mk 2 4
```

#output(severity: "information", ```
{ px := 2, py := 4 } : Point
```)
],
  "동작 원리 32": [
아니면 더 익숙한 구조체 인스턴스 구문 `{ … }`을 쓸 수도 있습니다. 이 구문에서는 필드에 이름을 붙이고 아무 순서로나 쓸 수 있습니다. 어느 구조체의 값인지는 기대 타입으로 정해지므로, 여기서는 타입 표기를 붙여 줍니다.
],
  "동작 원리 33": [
```lean
#check ({ px := 2, py := 4 } : Point)
#check ({ py := 4, px := 2 } : Point)
```

#output(severity: "information", ```
{ px := 2, py := 4 } : Point
```)

#output(severity: "information", ```
{ px := 2, py := 4 } : Point
```)
],
  "동작 원리 34": [
흔히 쓰는 "점 표기법"으로 구조체의 필드에 접근할 수도 있습니다.
],
  "r": [
```lean
def r : Point := { px := 2, py := 4 }

#eval r.px + r.py
```

#output(severity: "information", ```
6
```)
],
  "동작 원리 35": [
구조체 선언도 매개변수화할 수 있습니다.
],
  "LabeledPoint": ```lean
structure LabeledPoint (α : Type) where
  lx : Nat
  ly : Nat
  label : α
```,
  "동작 원리 36": [
(Lean에서 필드 이름은 구조체의 네임스페이스에 속하므로(`LabeledPoint.lx`), 서로 다른 구조체가 같은 필드 이름을 써도 됩니다. 그 대신 `{ … }` 구문은 필드 이름이 아니라 기대 타입을 보고 어느 구조체인지 정합니다. 그래서 다음처럼 타입 표기를 붙여야 하고, 매개변수 `α`는 `_`로 남겨 두면 `label` 필드의 값에서 추론됩니다. 타입 표기를 빼면 Lean은 기대 타입을 모른다며 거부합니다.)
],
  "동작 원리 37": [
```lean
#check ({ lx := 2, ly := 4, label := "hello" } : LabeledPoint _)
```

#output(severity: "information", ```
{ lx := 2, ly := 4, label := "hello" } : LabeledPoint String
```)

#code-role("error")[```lean
#check { lx := 2, ly := 4, label := "hello" }
```]

#output(severity: "error", ```
invalid {...} notation, expected type is not known
```)
],
  "연습문제 rcdParens": body => exercise(stars: 1, name: "rcdParens", body),
  "동작 원리 38": [
=== 타입클래스는 구조체다 <qc-Typeclasses--2-3>
],
  "동작 원리 39": [
그리고 타입클래스와 인스턴스도 기본적으로는 구조체 타입과 구조체 값일 뿐입니다(아래에서 설명하듯, 타입 검사 중에 인스턴스 탐색을 이용해 적절한 인스턴스를 채워 넣는 약간의 마법이 더해지긴 합니다).
],
  "동작 원리 40": [
실제로 `class` 선언은 매개변수화된 `structure` 선언에, 인스턴스 탐색의 대상이 되는 클래스라는 표시를 붙인 것입니다.
],
  "동작 원리 41": [
```lean
#print Show
```

#output(severity: "information", ```
class QC.Typeclasses.Show (α : Type) : Type
number of parameters: 1
fields:
  QC.Typeclasses.Show.show : α → String
constructor:
  QC.Typeclasses.Show.mk {α : Type} («show» : α → String) : Show α
```)
],
  "동작 원리 42": [
(출력의 첫 낱말이 `structure`가 아니라 `class`라는 점만 빼면 앞의 `Point`와 같은 모양입니다.)
],
  "동작 원리 43": [
마찬가지로, `instance` 선언은 구조체 값을 정의하는 `def`가 됩니다.
],
  "동작 원리 44": [
```lean
#print showNat
```

#output(severity: "information", ```
@[instance_reducible] def QC.Typeclasses.showNat : Show Nat :=
{ «show» := stringOfNat }
```)
],
  "동작 원리 45": [
`instance … where` 선언이 구조체 인스턴스 `{ «show» := stringOfNat }`의 정의가 된 것을 볼 수 있습니다. 여기에 이 정의를 인스턴스 탐색의 후보로 등록하는 `instance` 속성과, `@[instance_reducible]`처럼 인스턴스에 맞는 펼침 설정이 붙습니다. `instance` 선언에는 `where` 대신 `:= { … }`이나 익명 생성자 `⟨…⟩`를 써도 됩니다.
],
  "동작 원리 46": [
마찬가지로, `Show.show` 같은 오버로딩된 함수는 사실 구조체 사영일 뿐이고, 사영은 다시 생성자가 하나뿐인 귀납 타입의 값에서 특정 필드를 골라내는 함수일 뿐입니다. 출력의 `self.1`은 `self`의 첫 번째 필드라는 뜻입니다.
],
  "동작 원리 47": [
```lean
#print Show.show
```

#output(severity: "information", ```
def QC.Typeclasses.Show.show : {α : Type} → [self : Show α] → α → String :=
fun α [self : Show α] => self.1
```)
],
  // 인스턴스 추론
  "인스턴스 추론 1": [
예를 들어 `Show.show 42`라고 쓰면, 실제로 얻는 것은 `@Show.show Nat showNat 42`입니다. (출력에서 `42`가 `@OfNat.ofNat Nat (nat_lit 42) (instOfNatNat (nat_lit 42))`로 길게 표시되는 것은, Lean에서는 수 리터럴도 타입클래스 `OfNat`을 거쳐 정교화되기 때문입니다.)
],
  "eg₄₂": [
```lean
def eg₄₂ := Show.show 42

set_option pp.explicit true in
#print eg₄₂
```

#output(severity: "information", ```
def QC.Typeclasses.eg₄₂ : String :=
@Show.show Nat showNat (@OfNat.ofNat Nat (nat_lit 42) (instOfNatNat (nat_lit 42)))
```)
],
  "인스턴스 추론 2": [
먼저, `Show.show`의 첫 두 인자는 암묵적이므로, 우리가 입력한 것은 자동으로 `@Show.show _ _ 42`로 확장됩니다. 첫 번째 `_`는 `42`의 타입이어야 합니다. 그런데 Lean에서 수 리터럴 `42`는 `OfNat α 42` 인스턴스가 있는 타입 `α`라면 어떤 타입의 값도 될 수 있으므로, 처음에는 이 타입도 메타변수 `?α`입니다. 다른 단서가 없으면 Lean은 정교화가 끝날 무렵 수 리터럴의 _기본 인스턴스(default instance)_ `instOfNatNat`을 써서 `?α`를 `Nat`으로 정합니다. 그럼 두 번째 `_`는요?
],
  "인스턴스 추론 3": [
Lean은 일반적인 타입 추론으로, 식 전체의 타입이 올바르려면 `@Show.show`의 두 번째 인자가 `Show Nat` 타입의 값이어야 한다는 것을 압니다. Lean은 _타입클래스 합성_으로 그런 값을 찾거나 구성하려고 시도합니다. 합성 절차는 클래스마다 등록된 인스턴스를 차례로 적용해 보는 일종의 논리 프로그래밍 탐색으로, 같은 하위 목표를 두 번 풀지 않도록 이미 만난 목표와 그 답을 표에 기억해 둡니다(_표 기반 해소(tabled resolution)_).
],
  "연습문제 HintDb": body => exercise(stars: 1, name: "HintDb", body),
  "인스턴스 추론 4": [
Batteries 라이브러리의 `#instances` 명령은 한 클래스에 등록된 인스턴스를 모두 보여 줍니다. 다음 명령을 실행하고 출력에서 `showNat`과 `showPair`에 대한 항목을 살펴보세요.
],
  "인스턴스 추론 5": ```lean
#instances Show
```,
  "인스턴스 추론 6": [
`set_option trace.Meta.synthInstance true`를 설정하면 인스턴스 합성 과정에서 무슨 일이 일어나는지 볼 수 있습니다. (`42`의 타입을 `(42 : Nat)`처럼 적어 주지 않으면 앞에서 설명한 기본 인스턴스 처리까지 출력되어 추적이 훨씬 길어집니다. 타입을 적어 주어도 수 리터럴을 위한 `OfNat Nat 42` 인스턴스를 찾는 추적이 함께 출력되는데, 아래에는 `Show`에 대한 부분만 실었습니다.)
],
  "인스턴스 추론 7": [
```lean
set_option trace.Meta.synthInstance true in
#check Show.show (42 : Nat)
```

#output(severity: "information", ```
[Meta.synthInstance] ✅️ Show Nat
  [Meta.synthInstance] ✅️ new goal Show Nat
    [Meta.synthInstance.instances] #[showNat]
  [Meta.synthInstance.apply] ✅️ apply showNat to Show Nat
    [Meta.synthInstance.tryResolve] ✅️ Show Nat ≟ Show Nat
    [Meta.synthInstance.answer] ✅️ Show Nat
  [Meta.synthInstance] result showNat
```)
],
  "인스턴스 추론 8": [
이 간단한 예에서는 `showNat`이 `Show Nat`의 인스턴스로 등록되어 있었기 때문에 탐색이 곧바로 성공했습니다. 더 흥미로운 경우에는 탐색이 등록된 인스턴스, 즉 함수와 상수를 모두 이용해 적절한 타입의 _식_을 조립해 내야 합니다. (이는 환경에 있는 정리들을 조합해 복합적인 증명을 자동으로 조립하는 택틱으로 증명 탐색을 쓸 때 일어나는 일과 아주 비슷합니다.)
],
  "인스턴스 추론 9": [
```lean
set_option trace.Meta.synthInstance true in
#check Show.show (true, (42 : Nat))
```

#output(severity: "information", ```
[Meta.synthInstance] ✅️ Show (Bool × Nat)
  [Meta.synthInstance] ✅️ new goal Show (Bool × Nat)
    [Meta.synthInstance.instances] #[@showPair]
  [Meta.synthInstance.apply] ✅️ apply @showPair to Show (Bool × Nat)
    [Meta.synthInstance.tryResolve] ✅️ Show (Bool × Nat) ≟ Show (Bool × Nat)
    [Meta.synthInstance] ✅️ new goal Show Bool
      [Meta.synthInstance.instances] #[showBool]
  [Meta.synthInstance.apply] ✅️ apply showBool to Show Bool
    [Meta.synthInstance.tryResolve] ✅️ Show Bool ≟ Show Bool
    [Meta.synthInstance.answer] ✅️ Show Bool
  [Meta.synthInstance.resume] ✅️ propagating Show Bool to subgoal Show Bool of Show (Bool × Nat)
    [Meta.synthInstance.resume] size: 1
    [Meta.synthInstance] ✅️ new goal Show Nat
      [Meta.synthInstance.instances] #[showNat]
  [Meta.synthInstance.apply] ✅️ apply showNat to Show Nat
    [Meta.synthInstance.tryResolve] ✅️ Show Nat ≟ Show Nat
    [Meta.synthInstance.answer] ✅️ Show Nat
  [Meta.synthInstance.resume] ✅️ propagating Show Nat to subgoal Show Nat of Show (Bool × Nat)
    [Meta.synthInstance.resume] size: 2
    [Meta.synthInstance.answer] ✅️ Show (Bool × Nat)
  [Meta.synthInstance] result showPair
```)

```lean
#synth SampleableExt (Nat × Bool)
```

#output(severity: "information", ```
Prod.sampleableExt
```)
],
  "인스턴스 추론 10": [
탐색 절차는 `showPair`를 적용해 보기로 하고(`apply @showPair`), 그 결과 `Show Bool`과 `Show Nat`이라는 두 하위 목표가 생깁니다. 둘 다 앞에서처럼 곧바로 성공하고, 그 답이 원래 목표로 전달됩니다(`propagating`). Plausible도 이 메커니즘에 기댑니다. 예를 들어 `Nat × Bool` 타입의 무작위 값을 만드는 방법, 즉 `SampleableExt (Nat × Bool)` 인스턴스는 쌍을 위한 인스턴스 `Prod.sampleableExt`가 `Nat`과 `Bool`의 인스턴스로부터 조립해 냅니다.
],
  "인스턴스 추론 11": code-role("display")[```lean
Show.show 42
   ===>   { Implicit arguments }
@Show.show _ _ 42
   ===>   { Typing: the numeral is OfNat.ofNat 42 }
@Show.show (?α : Type) (?inst : Show ?α) (OfNat.ofNat 42 : ?α)
   ===>   { Default instance for numerals }
@Show.show Nat (?inst : Show Nat) 42
   ===>   { Instance search for Show Nat returns showNat }
@Show.show Nat showNat 42
```],
  // 타입클래스와 증명
  // 명제인 타입클래스 멤버
  "명제인 타입클래스 멤버 1": [
`Eqb` 타입클래스는 어떤 타입의 두 원소가 같은지 검사하는 오버로딩된 함수 하나를 정의합니다. 이것을 확장하여, 주어진 동등성 검사기가 올바르다는 증명, 즉 검사기가 `true`를 반환할 때마다 두 값이 명제적 의미에서도 실제로 같다는(그리고 그 역도 성립한다는) 증명까지 갖춘 서브클래스를 만들 수 있습니다. (코어 라이브러리의 `LawfulBEq`가 `BEq`에 대해 바로 이런 역할을 합니다.)
],
  "EqDec": ```lean
class EqDec (α : Type) [Eqb α] : Prop where
  eqb_eq : ∀ (x y : α), (x =? y) = true ↔ x = y
```,
  "eqdecNat": ```lean
instance eqdecNat : EqDec Nat where
  eqb_eq := fun _ _ => Iff.of_eq Nat.beq_eq
```,
  "명제인 타입클래스 멤버 2": [
마침 환경에 적절한 증명이 없다면, 필드 값을 `by`로 시작하는 택틱 증명으로 채우면 됩니다.
],
  "eqdecBool'": ```lean
instance eqdecBool' : EqDec Bool where
  eqb_eq := by
    intro x y
    cases x <;> cases y <;> decide
```,
  "eqb_fact": ```lean
theorem eqb_fact {α : Type} [Eqb α] [EqDec α] (x y z : α)
    (hxy : (x =? y) = true) (hyz : (y =? z) = true) : x = z := by
  rw [EqDec.eqb_eq] at hxy hyz
  subst hxy hyz
  rfl
```,
  // 하위 구조
  "하위 구조 1": [
당연히 타입클래스 인스턴스를 다른 타입클래스의 멤버로 둘 수도 있습니다. 이것을 _하위 구조(substructure)_라고 부릅니다. 다음은 Rocq 레퍼런스 매뉴얼에 있는 예를 고쳐서 Lean으로 옮긴 것입니다. Lean에서는 하위 구조를 `extends`로 선언합니다.
],
  "Reflexive": ```lean
class Reflexive (α : Type) (R : α → α → Prop) : Prop where
  reflexivity : ∀ x, R x x

class Transitive (α : Type) (R : α → α → Prop) : Prop where
  transitivity : ∀ x y z, R x y → R y z → R x z

theorem trans3 {α : Type} {R : α → α → Prop} [Transitive α R] {x y z w : α} :
    R x y → R y z → R z w → R x w := by
  intro hxy hyz hzw
  apply Transitive.transitivity x z w
  · apply Transitive.transitivity x y z
    · exact hxy
    · exact hyz
  · exact hzw

class PreOrder (α : Type) (R : α → α → Prop) : Prop
    extends Reflexive α R, Transitive α R
```,
  "하위 구조 2": [
`extends` 절은 각 `PreOrder`를 `Reflexive`이면서 `Transitive`인 관계로 볼 수 있다는 뜻입니다. Lean은 부모 클래스로 가는 사영 `PreOrder.toReflexive`와 `PreOrder.toTransitive`를 인스턴스로 등록하므로, 반사적 관계가 필요할 때면 언제든 원순서를 대신 쓸 수 있습니다.
],
  "trans3_pre": ```lean
theorem trans3_pre {α : Type} {R : α → α → Prop} [PreOrder α R] {x y z w : α} :
    R x y → R y z → R z w → R x w := by
  intro hxy hyz hzw
  exact trans3 hxy hyz hzw
```,
  // 유용한 타입클래스 몇 가지
  "유용한 타입클래스 몇 가지 1": [
=== `Decidable` <qc-Typeclasses--4-1>
],
  "유용한 타입클래스 몇 가지 2": [
Lean 코어 라이브러리는 명제 `p`가 결정 가능하다는 것의 뜻을 타입클래스 `Decidable`로 정의합니다. _Logical Foundations_의 #xlink(<lf-Typeclasses--6>)[Typeclasses] 장의 "명제 결정하기"에서 보았듯이, 이 클래스의 필드는 불리언 `decide`와, 그 불리언이 명제를 반영한다는 증명 `reflects_decide`입니다.
],
  "유용한 타입클래스 몇 가지 3": [
```lean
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
],
  "유용한 타입클래스 몇 가지 4": [
`b.Reflects p`는 `b`가 `true`이면 `p`가, `false`이면 `¬p`가 성립한다는 명제이므로, `Decidable p`의 값은 `p`와 `¬p`의 "정보를 담은 논리합(informative disjunction)"과 같은 정보를 담고 있습니다. 이런 값은 함수 `isTrue`(증명 `h : p`를 받음)나 `isFalse`(증명 `h : ¬p`를 받음)로 만들고, `match`에서는 같은 이름의 패턴으로 분해합니다.
],
  "유용한 타입클래스 몇 가지 5": [
`Decidable`은 처음부터 타입클래스이므로, 이것을 따로 클래스로 감쌀 필요는 없습니다.
],
  "Dec": none,
  "EqDec__Dec": ```lean
instance decEqOfEqDec {α : Type} [Eqb α] [EqDec α] (x y : α) : Decidable (x = y) :=
  if h : (x =? y) = true then
    isTrue ((EqDec.eqb_eq x y).mp h)
  else
    isFalse (fun c => h ((EqDec.eqb_eq x y).mpr c))
```,
  "유용한 타입클래스 몇 가지 6": [
마찬가지로, 논리곱 같은 논리 연산자를 거쳐 결정 가능성을 끌어올릴 수 있습니다. (코어 라이브러리에는 이런 인스턴스가 이미 있지만, 여기서는 직접 만들어 봅니다.)
],
  "Dec_conj": ```lean
instance decConj {P Q : Prop} [hP : Decidable P] [hQ : Decidable Q] : Decidable (P ∧ Q) :=
  match hP, hQ with
  | isTrue p, isTrue q => isTrue ⟨p, q⟩
  | isFalse np, _ => isFalse (fun h => np h.1)
  | _, isFalse nq => isFalse (fun h => nq h.2)
```,
  "연습문제 dec_neg_disj": body => exercise(stars: 3, name: "dec_neg_disj", body),
  "유용한 타입클래스 몇 가지 7": ```lean
--  여기를 채우세요
```,
  "연습문제 Dec_All": body => exercise(stars: 4, name: "Dec_All", body),
  "All": ```lean
def All {T : Type} (P : T → Prop) (l : List T) : Prop :=
  match l with
  | [] => True
  | x :: l' => P x ∧ All P l'
```,
  "유용한 타입클래스 몇 가지 8": ```lean
--  여기를 채우세요
```,
  "유용한 타입클래스 몇 가지 9": [
특히, 결정 가능한 명제 `p`를 불리언으로 바꾸는 함수 `decide`가 있으므로 따로 표기법을 정의할 필요가 없습니다.
],
  "유용한 타입클래스 몇 가지 10": [
```lean
#check @decide
#eval decide (2 = 2 ∧ 3 = 4)
```

#output(severity: "information", ```
decide : (p : Prop) → [self : Decidable p] → Bool
```)

#output(severity: "information", ```
false
```)
],
  "silly_fun1": ```lean
def sillyFun1 (x y z : Nat) : String :=
  if (x =? y) && ((y =? z) && (x =? z))
  then "all equal"
  else "not all equal"
```,
  "유용한 타입클래스 몇 가지 11": [
\... 그냥 이렇게 쓰면 되니까요. Lean의 `if`는 결정 가능한 명제를 조건으로 직접 받으므로(필요한 `Decidable` 인스턴스는 정교화할 때 찾아 채워 넣습니다), `decide`조차 쓸 필요가 없습니다.
],
  "silly_fun2": ```lean
def sillyFun2 (x y z : Nat) : String :=
  if x = y ∧ y = z ∧ x = z
  then "all equal"
  else "not all equal"
```,
  // Monad
  "Monad 1": [
Lean에서도 모나드는 많이 쓰입니다. Lean에서는 `Monad` 타입클래스가 코어 라이브러리에 있고 `do` 표기법이 언어 자체에 들어 있으므로, 모나드를 쓰려고 따로 라이브러리를 설치할 필요가 없습니다. Lean의 모나드 프로그래밍은 #link("https://lean-lang.org/functional_programming_in_lean/Monads/")[Functional Programming in Lean]에서 자세히 다룹니다.
],
  "Monad 2": none,
  "Monad 3": none,
  "Monad 4": none,
  "Monad 5": [
`Monad` 클래스가 제공하는 주된 연산은 `pure`와 `bind`이고, 타입은 다음과 같습니다.
],
  "Monad": [
```lean
#check @pure
#check @bind
```

#output(severity: "information", ```
@pure : {f : Type u_1 → Type u_2} → [self : Pure f] → {α : Type u_1} → α → f α
```)

#output(severity: "information", ```
@bind : {m : Type u_1 → Type u_2} → [self : Bind m] → {α β : Type u_1} → m α → (α → m β) → m β
```)
],
  "Monad 6": [
즉, 적절한 타입의 함수 `pure`와 `bind`를 정의할 수 있으면 타입 생성자 `m`은 `Monad` 클래스의 인스턴스입니다. (실제 정의를 `#print Monad`로 출력해 보면 더 복잡한 것이 보일 겁니다. `Monad`는 `Applicative`와 `Bind`를 `extends`하고, `map`이나 `seq` 같은 다른 연산에는 `pure`와 `bind`로 정의된 기본 구현이 들어 있기 때문입니다. 위의 출력에서 `pure`와 `bind`가 각각 `Pure`와 `Bind` 클래스의 연산으로 표시되는 것도 이 때문입니다. `u_1`, `u_2`는 Lean의 "유니버스 다형성"을 가리키는데, 여기서는 신경 쓰지 않아도 됩니다.)
],
  "Monad 7": [
예를 들어 `Option`에 대한 모나드 인스턴스는 다음과 같이 정의할 수 있습니다. (코어 라이브러리에 이미 같은 인스턴스가 있으므로, 이것은 어떻게 정의하는지 보여 주려는 것일 뿐입니다.)
],
  "optionMonad": ```lean
instance optionMonad : Monad Option where
  pure x :=
    some x
  bind m f :=
    match m with
    | none => none
    | some x => f x
```,
  "Monad 8": [
Lean의 `do` 표기법은 bind를 위한 가벼운 표기법입니다.
],
  "Monad 9": code-role("display")[```lean
bind m₁ (fun x => m₂)
```],
  "Monad 10": code-role("display")[```lean
do let x ← m₁; m₂
```],
  "Monad 11": code-role("display")[```lean
bind m₁ (fun _ => m₂)
```],
  "Monad 12": code-role("display")[```lean
do let _ ← m₁; m₂
```],
  "nth_opt": ```lean
def nthOpt {α : Type} (n : Nat) (l : List α) : Option α :=
  match l with
  | [] => none
  | h :: t => if n =? 0 then some h else nthOpt (n - 1) t
```,
  "sum3": [
```lean
def sum3 (l : List Nat) : Option Nat := do
  let x₀ ← nthOpt 0 l
  let x₁ ← nthOpt 1 l
  let x₂ ← nthOpt 2 l
  pure (x₀ + x₁ + x₂)

#eval sum3 [1, 2, 3, 4]
#eval sum3 [1, 2]
```

#output(severity: "information", ```
some 6
```)

#output(severity: "information", ```
none
```)
],
  "Monad 13": [
모나드로 프로그래밍할 때 마지막으로 편리한 것은, 일반 값에 대한 함수를 모나드 계산에 대한 함수로 "끌어올리는(lifting)" 연산자 모음입니다. 단항 함수용, 이항 함수용, 삼항 함수용 연산자를 다음과 같이 정의할 수 있습니다. (Lean 코어 라이브러리에는 이런 이름의 연산자 대신 `f <$> x`나 `f <$> x <*> y`처럼 쓰는 `Functor`와 `Applicative`의 연산자가 있습니다.)
],
  "liftM": ```lean
def liftM {m : Type → Type} [Monad m] {T U : Type} (f : T → U) : m T → m U :=
  fun x => bind x (fun x => pure (f x))

def liftM2 {m : Type → Type} [Monad m] {T U V : Type} (f : T → U → V) :
    m T → m U → m V :=
  fun x y => bind x (fun x => liftM (f x) y)

def liftM3 {m : Type → Type} [Monad m] {T U V W : Type} (f : T → U → V → W) :
    m T → m U → m V → m W :=
  fun x y z => bind x (fun x => liftM2 (f x) y z)
```,
  "sum3opt": ```lean
def sum3opt (n₁ n₂ : Option Nat) : Option Nat := do
  let x₁ ← n₁
  let x₂ ← n₂
  pure (x₁ + x₂)
```,
  "sum3opt'": ```lean
def sum3opt' (n₁ n₂ : Option Nat) : Option Nat :=
  liftM2 Nat.add n₁ n₂
```,
  "Monad 14": none,
  // 그 밖의 타입클래스
  "그 밖의 타입클래스 1": [
이 장에서 본 것 말고도 Lean 코어 라이브러리에서 자주 만나는 타입클래스로는 기본값이 있는 타입을 나타내는 `Inhabited`, 해시 함수를 위한 `Hashable`, 그리고 `+`나 수 리터럴 뒤에 있는 `HAdd`나 `OfNat` 같은 클래스가 있습니다. Plausible의 `Arbitrary`, `Shrinkable`, `SampleableExt`, `Testable`도 타입클래스로, #link(<qc-QC>)[QC] 장에서 자세히 살펴봅니다.
],
  "그 밖의 타입클래스 2": [
수학을 형식화하기 위한 훨씬 더 큰 타입클래스 모음으로는 Lean의 수학 라이브러리 Mathlib의 대수 계층이 있습니다. 수학을 위한 타입클래스를 어떻게 설계할지는 Bas Spitters와 Eelis van der Weegen이 쓴 _Type Classes for Mathematics in Type Theory_에도 설명되어 있습니다. #link("https://arxiv.org/pdf/1102.1323.pdf")
],
  // 인스턴스화 제어하기
  // "기본값 정하기"
  "\"기본값 정하기\" 1": [
```lean
#check @Eqb.eqb
```

#output(severity: "information", ```
@Eqb.eqb : {α : Type} → [self : Eqb α] → α → α → Bool
```)
],
  "\"기본값 정하기\" 2": [
\... 이 연산자가 어떤 `Eqb` 타입에 대해서든 동작한다고 말합니다. 그렇다면 다음과 같은 정의를 쓸 수 있을 것 같습니다.
],
  "foo": [
#code-role("error")[```lean
def foo x := if x =? x then "Of course" else "Impossible"
```]

#output(severity: "error", ```
typeclass instance problem is stuck
  Eqb ?m.1

Note: Lean will not try to resolve this typeclass instance problem because the type argument to `Eqb` is a metavariable. This argument must be fully determined before Lean will try to resolve the typeclass.

Hint: Adding type annotations and supplying implicit arguments to functions can give Lean more information for typeclass resolution. For example, if you have a variable `x` that you intend to be a `Nat`, but Lean reports it as having an unresolved type like `?m`, replacing `x` with `(x : Nat)` can get typeclass resolution un-stuck.
```)
],
  "\"기본값 정하기\" 3": [
Lean은 이 정의를 거부합니다. `x`의 타입을 지정하지 않았으므로 Lean은 그 자리에 메타변수 `?m.1`을 채워 넣었고, 식 `x =? x`의 타입을 검사하려면 `Eqb ?m.1` 인스턴스가 필요합니다. 그런데 Lean의 인스턴스 합성은 클래스의 인자가 아직 정해지지 않은 메타변수이면 탐색을 시작하지 않습니다. 맞는 인스턴스가 여럿일 수 있는데, 아무것이나 골라서 메타변수를 정해 버리면 안 되기 때문입니다. 오류 메시지가 알려 주듯이 `x`에 타입을 적어 주면 이 문제는 풀립니다.
],
  "\"기본값 정하기\" 4": [
다만 수 리터럴이 끼어 있으면 사정이 다릅니다.
],
  "\"기본값 정하기\" 5": [
```lean
#check fun x => if x =? 2 then "two" else "not two"
```

#output(severity: "information", ```
fun x => if (x =? 2) = true then "two" else "not two" : Nat → String
```)
],
  "\"기본값 정하기\" 6": [
`x`의 타입을 적지 않았는데도 이번에는 정의가 받아들여졌고, 게다가 `x`의 타입이 `Nat`으로 정해졌습니다. 정수나 다른 타입을 생각하고 쓴 것이었다면 놀랄 일입니다.
],
  "\"기본값 정하기\" 7": [
- `x`의 타입을 지정하지 않았으므로, Lean은 메타변수 `?α`를 채워 넣었습니다.
- 수 리터럴 `2`는 `OfNat ?α 2` 인스턴스를, 식 `x =? 2`는 `Eqb ?α` 인스턴스를 요구합니다. `?α`가 정해지지 않았으므로 두 문제는 모두 멈춰 있습니다.
- 정교화가 끝날 무렵, Lean은 멈춰 있는 문제에 기본 인스턴스를 적용해 봅니다. `OfNat`에는 `@[default_instance]` 속성이 붙은 인스턴스 `instOfNatNat`이 있으므로, 이것으로 `?α`가 `Nat`으로 인스턴스화되었습니다.
- 그러고 나니 `Eqb Nat`을 찾을 수 있었고, 함수의 타입은 `Nat → String`이 되었습니다.
],
  "연습문제 debugDefaulting": body => exercise(stars: 1, name: "debugDefaulting", body),
  "\"기본값 정하기\" 8": [
`set_option trace.Meta.synthInstance true`를 켜고 실제로 이런 일이 일어났는지 확인해 보세요. ☐
],
  "\"기본값 정하기\" 9": [
=== 인스턴스 목록 조작하기 <qc-Typeclasses--5-2>
],
  "baz": [
```lean
inductive Baz where
  | baz : Nat → Baz

instance baz1 : Show Baz where
  «show» b :=
    match b with
    | .baz n => "Baz: " ++ Show.show n

instance baz2 : Show Baz where
  «show» b :=
    match b with
    | .baz n => "[" ++ Show.show n ++ " is a Baz]"

#eval Show.show (Baz.baz 42)
```

#output(severity: "information", ```
"[42 is a Baz]"
```)
],
  "\"기본값 정하기\" 10": [
Lean은 우선순위가 같은 인스턴스가 여럿이면 나중에 선언된 것부터 시도하므로, 여기서는 두 번째 것이 쓰였습니다. 하지만 이것은 Lean이 겹침을 없애 준다는 뜻이 아니라, 정해진 순서대로 시도할 뿐이라는 뜻입니다. Lean이 겹치는 인스턴스 검사를 하지 않는 이유는 Lean의 타입 시스템이 Haskell보다 훨씬 복잡하기 때문입니다. 얼마나 복잡한가 하면, 주어진 두 인스턴스가 겹치는지를 판정하는 것이 일반적으로 매우 어려울 정도입니다.
],
  "\"기본값 정하기\" 11": [
겹치는 인스턴스를 다루는 한 가지 방법은 특정 인스턴스를 명시적으로 추가하고 제거해서 인스턴스 목록을 "관리"하는 것입니다.
],
  "\"기본값 정하기\" 12": [
인스턴스를 제거하려면 `attribute [-instance]`를 씁니다. 섹션 안에서 제거하면 그 섹션이 끝날 때 인스턴스가 되살아납니다.
],
  "\"기본값 정하기\" 13": ```lean
attribute [-instance] baz1 baz2
```,
  "\"기본값 정하기\" 14": [
다시 추가하려면(또는 클래스 타입을 가졌지만 `instance` 선언으로 만들어지지 않은 임의의 상수를 인스턴스로 등록하려면) `attribute [instance]`를 씁니다.
],
  "\"기본값 정하기\" 15": [
```lean
attribute [instance] baz1

#eval Show.show (Baz.baz 42)

attribute [-instance] baz1
```

#output(severity: "information", ```
"Baz: 42"
```)
],
  "baz3": [
```lean
instance (priority := 300) baz3 : Show Baz where
  «show» b :=
    match b with
    | .baz n => "Use me first!  " ++ Show.show n

instance (priority := 200) baz4 : Show Baz where
  «show» b :=
    match b with
    | .baz n => "Use me second!  " ++ Show.show n

#eval Show.show (Baz.baz 42)
```

#output(severity: "information", ```
"Use me first!  42"
```)
],
  "\"기본값 정하기\" 16": [
Lean에서는 우선순위의 수가 클수록 먼저 시도됩니다. 수 대신 `low`(100), `mid`(500), `default`(1000), `high`(10000) 같은 이름을 쓸 수도 있습니다.
],
  "\"기본값 정하기\" 17": [
우선순위를 지정하지 않으면 기본값은 1000입니다. 우선순위가 같으면, 앞에서 본 것처럼 나중에 선언된 인스턴스가 먼저 시도됩니다.
],
  "\"기본값 정하기\" 18": [
`attribute [instance]`에도 우선순위를 줄 수 있습니다.
],
  "\"기본값 정하기\" 19": [
```lean
attribute [instance high] baz1

#eval Show.show (Baz.baz 42)
```

#output(severity: "information", ```
"Baz: 42"
```)
],
  // 디버깅
  // 인스턴스화 실패
  "bar": [
```lean
inductive Bar where
  | bar : Nat → Bar
```

#code-role("error")[```lean
def eqBar :=
  Bar.bar 42 =? Bar.bar 43
```]

#output(severity: "error", ```
failed to synthesize instance of type class
  Eqb Bar

Hint: Type class instance resolution failures can be inspected with the `set_option trace.Meta.synthInstance true` command.
```)

#code-role("error")[```lean
def ordBarList :=
  Ordb.le [Bar.bar 42] [Bar.bar 43]
```]

#output(severity: "error", ```
failed to synthesize instance of type class
  Ordb (List Bar)

Hint: Type class instance resolution failures can be inspected with the `set_option trace.Meta.synthInstance true` command.
```)
],
  "인스턴스화 실패 1": [
- `set_option pp.explicit true`를 설정한 다음, `#check`와 `#print`를 써서 오류가 보고된 식에 들어 있는 것들의 타입을 조사합니다.
- `@` 표시를 몇 군데 붙이고, 자동으로 인스턴스화되어야 할 인자 일부를 명시적으로 채워 넣어서, 그 인자들이 무엇으로 인스턴스화되어야 하는지에 대한 자신의 이해가 맞는지 확인합니다. `#synth`로 인스턴스 문제 하나를 직접 풀어 볼 수도 있습니다.
- `set_option trace.Meta.synthInstance true`로 인스턴스 탐색 추적을 켭니다.
],
  "인스턴스화 실패 2": [
인스턴스 탐색이 시간 제한에 걸렸다는 오류가 나면, 오류 메시지가 알려 주듯이 `set_option synthInstance.maxHeartbeats`로 한도를 바꾸거나 `set_option diagnostics true`로 진단 정보를 더 볼 수 있습니다.
],
  "인스턴스화 실패 3": [
오류 메시지 때문에 헷갈릴 수 있는 또 하나의 경우는 클래스 제약을 대괄호 대신 중괄호로 썼을 때 생깁니다. 예를 들면 다음과 같습니다.
],
  "인스턴스화 실패 4": [
#code-role("error")[```lean
def max' {α : Type} {Ordb α} (x y : α) : α :=
  if Ordb.le x y then y else x
```]

#output(severity: "error", ```
Failed to infer type of binder `Ordb`

Note: Because this declaration's type has been explicitly provided, all parameter types and holes (e.g., `_`) in its header are resolved before its body is processed; information from the declaration body cannot be used to infer what these values should be
```)
],
  "인스턴스화 실패 5": [
Lean은 `{Ordb α}`를 클래스 제약이 아니라, 이름이 각각 `Ordb`와 `α`인 암묵적 인자 두 개로 읽습니다. 그래서 타입을 알 수 없는 바인더 `Ordb`가 있다는, 엉뚱해 보이는 오류가 납니다.
],
  // 비종료
  "MyMap": ```lean
class MyMap (α β : Type) where
  mymap : α → β
```,
  "MyMap1": ```lean
instance myMap1 : MyMap Bool Nat where
  mymap b := if b then 0 else 42
```,
  "비종료 1": [
\... `Nat`에서 `String`으로 가는 인스턴스를 선언합니다. `e₁`과 `e₂`에는 결과 타입을 적어 주어야 합니다. 적지 않으면 `MyMap Bool ?β`처럼 둘째 인자가 정해지지 않은 인스턴스 문제가 생기는데, 앞의 `foo`에서 보았듯이 Lean은 그런 문제를 풀려고 하지 않습니다.
],
  "MyMap2": [
```lean
instance myMap2 : MyMap Nat String where
  mymap := fun (n : Nat) =>
    if Ordb.le n 20 then "Pretty small" else "Pretty big"

def e₁ : Nat := MyMap.mymap true
#eval e₁

def e₂ : String := MyMap.mymap 42
#eval e₂
```

#output(severity: "information", ```
0
```)

#output(severity: "information", ```
"Pretty big"
```)
],
  "비종료 2": [
#code-role("error")[```lean
def e₃ : String := MyMap.mymap false
```]

#output(severity: "error", ```
failed to synthesize instance of type class
  MyMap Bool String

Hint: Type class instance resolution failures can be inspected with the `set_option trace.Meta.synthInstance true` command.
```)
],
  "비종료 3": [
`α`에서 `β`로 가는 인스턴스와 `β`에서 `γ`로 가는 인스턴스를 결합하는 제네릭 인스턴스를 정의해서 이를 고쳐 볼 수 있습니다.
],
  "MyMap_trans": [
#code-role("error")[```lean
instance myMapTrans {α β γ : Type} [MyMap α β] [MyMap β γ] : MyMap α γ where
  mymap a := MyMap.mymap (MyMap.mymap a : β)
```]

#output(severity: "error", ```
cannot find synthesization order for instance @myMapTrans with type
  {α β γ : Type} → [MyMap α β] → [MyMap β γ] → MyMap α γ
all remaining arguments have metavariables:
  MyMap α ?β
  MyMap ?β γ
```)

```lean
set_option synthInstance.checkSynthOrder false in
instance myMapTrans {α β γ : Type} [MyMap α β] [MyMap β γ] : MyMap α γ where
  mymap a := MyMap.mymap (MyMap.mymap a : β)
```
],
  "비종료 4": [
Lean은 첫 번째 선언을 거부합니다. 이 인스턴스를 쓰려면 인스턴스 인자 `[MyMap α β]`와 `[MyMap β γ]`를 풀어야 하는데, 오류 메시지가 말하듯이 어느 쪽을 먼저 풀든 `β`가 정해지지 않은 채로 남기 때문입니다. Lean은 이런 인스턴스가 탐색을 어렵게 만들 수 있다고 보고 미리 막습니다. 두 번째 선언처럼 옵션 `synthInstance.checkSynthOrder`를 꺼서 이 검사를 건너뛰면 인스턴스를 선언할 수 있고, 그러면 실제로 `Bool`에서 `String`으로 자동으로 갈 수 있습니다.
],
  "e₃": [
```lean
def e₃ : String := MyMap.mymap false
#eval e₃
```

#output(severity: "information", ```
"Pretty big"
```)
],
  "비종료 5": [
하지만 이 예가 잘 동작하는 것처럼 보였어도, 사실 우리는 위험한 상태에 있습니다. 존재하지 않는 인스턴스를 요청하면 `myMapTrans`가 `MyMap Bool ?β`, `MyMap ?β (List Nat)` 같은 하위 목표를 계속 만들어 낼 수 있기 때문입니다. 다행히 Lean의 표 기반 해소는 이미 만난 하위 목표를 기억해 두고 다시 풀지 않으므로, 아래 첫 번째 정의에서는 탐색이 곧 실패로 끝납니다. 하지만 하위 목표가 매번 새로워지는 인스턴스가 있으면 표도 소용이 없습니다. 두 번째 예의 `myMapList`는 `MyMap α β`를 얻으려고 `MyMap (List α) β`를 찾으므로, 탐색은 `MyMap (List Bool) (List Nat)`, `MyMap (List (List Bool)) (List Nat)`, …처럼 끝없이 커지는 목표를 쫓다가 한도에 걸려서야 멈춥니다.
],
  "e4": [
#code-role("error")[```lean
def e₄ : List Nat := MyMap.mymap false
```]

#output(severity: "error", ```
failed to synthesize instance of type class
  MyMap Bool (List Nat)

Hint: Type class instance resolution failures can be inspected with the `set_option trace.Meta.synthInstance true` command.
```)

#code-role("error")[```lean
instance myMapList {α β : Type} [MyMap (List α) β] : MyMap α β where
  mymap a := MyMap.mymap [a]

def e₄ : List Nat := MyMap.mymap false
```]

#output(severity: "error", ```
failed to synthesize
  MyMap Bool (List Nat)
(deterministic) timeout at `typeclass`, maximum number of heartbeats (20000) has been reached

Note: Use `set_option synthInstance.maxHeartbeats <num>` to set the limit.

Hint: Additional diagnostic information may be available using the `set_option diagnostics true` command.

Hint: Additional diagnostic information may be available using the `set_option diagnostics true` command.
```)
],
  "연습문제 nonterm": body => exercise(stars: 1, name: "nonterm", body),
  "비종료 6": [
두 번째 예에서 탐색이 정확히 왜 발산했을까요? `set_option trace.Meta.synthInstance true`를 켜고 그 정의를 다시 실행해 무엇이 출력되는지 보세요. (Lean은 한도에 걸리면 탐색을 멈추므로 프로세스를 죽일 필요는 없지만, 추적이 아주 길어질 수 있습니다. `set_option synthInstance.maxHeartbeats 2000`처럼 한도를 낮추어 두면 보기가 편합니다.)
],
  // 다른 구조화 메커니즘
  "다른 구조화 메커니즘 1": [
타입클래스는 Lean에서 대규모 개발을 구조화하는 데 쓸 수 있는 여러 메커니즘 중 하나일 뿐입니다. 다른 메커니즘으로는 다음과 같은 것이 있습니다.
],
  "다른 구조화 메커니즘 2": [
- 구조체 값을 명시적 인자로 넘기는 방법(맨 의존 레코드, bare dependent record)
- 네임스페이스와 섹션(`variable`로 여러 정의에 공통인 매개변수를 선언하는 방법 포함)
],
  "다른 구조화 메커니즘 3": [
Rocq에는 이 밖에도 정준 구조(canonical structure)와 ML 식의 모듈과 펑터가 있지만, Lean에는 이 둘이 없습니다. Rocq의 정준 구조에 대한 소개와, 정준 구조와 타입클래스의 비교는 다음에서 찾을 수 있습니다.
],
  // 전문가의 조언
  "전문가의 조언 1": [
이 장의 원문을 준비하면서 저자들은 Rocq 사용자들이 모인 `coq-club` 메일링 리스트에, 타입클래스 때문에 생기는 혼란을 예방하고 디버깅하는 최고의 요령과, 타입클래스와 모듈이나 정준 구조 같은 다른 대규모 구조화 메커니즘 사이에서 고르는 모범 사례를 물었습니다. 아래는 그 답장을 (읽기 쉽도록 약간만 다듬어서) 사실상 게시된 그대로 옮긴 것입니다. Rocq에 대한 이야기이지만 대부분은 Lean에도 그대로 들어맞습니다. Rocq의 `Set Typeclasses Debug`는 Lean의 `set_option trace.Meta.synthInstance true`에, `Set Printing All`은 `set_option pp.all true`에 해당하고, 인스턴스 우선순위와 겹치는 인스턴스에 대한 이야기는 Lean에서도 마찬가지입니다. 다만 John Wiegley가 말하는 다이아몬드 문제는, Lean에서 `extends`로 계층을 만들면 이런 형태로는 생기지 않습니다. `class Bar extends Foo`, `class Baz extends Foo`, `class Oops extends Bar, Baz`라고 선언하면 Lean이 공통 부모 `Foo`를 하나로 합치기 때문입니다.
],
  // Matthieu Sozeau
  // John Wiegley
  "John Wiegley 1": [
저를 늘 괴롭히는 것 하나는 겹치는 인스턴스를 Rocq의 아무런 경고 없이 쉽게 작성할 수 있다는 점입니다(해소가 언제나 인스턴스 하나만 고르도록 보장하는 Haskell과는 다릅니다). 그래서 저는 자주 `Typeclasses eauto := debug.`를 쓰고 \*coq\* 버퍼로 넘어가서 어느 조회가 제가 기대한 인스턴스로 해소되지 않았는지 확인해야 합니다.
],
  "John Wiegley 2": none,
  "John Wiegley 3": [
이 문제는 보통 다음 두 가지 중 하나로 고칩니다.
],
  "John Wiegley 4": [
예를 들어 펑터를 쓰는 함수 `foo`를 작성하면서 펑터를 언급하는 것을 깜빡했다고 합시다. 범주 `C`와 `D`, `C`의 대상 `x`와 `y`, 사상 `f : x ~> y`를 받아 `fmap f : fobj x ~> fobj y`를 돌려주는 정의인데, `fmap`과 `fobj`가 어느 펑터의 것인지는 어디에도 적지 않은 경우입니다.
],
  "John Wiegley 5": none,
  "John Wiegley 6": [
마지막으로, 타입클래스를 타입 인덱스가 아니라 레코드 멤버로 참조할 때 생기는 악명 높은 "다이아몬드 문제"가 있습니다. 클래스 `Bar`와 `Baz`가 저마다 `Foo`를 멤버로 갖고(`bar_is_foo :> Foo`), 클래스 `Oops`가 `Bar`와 `Baz`를 모두 멤버로 갖는 경우입니다.
],
  "Foo": none,
  "John Wiegley 7": [
`Oops`는 `Foos` 두 개를 참조하는데, 둘이 언제 같은 `Foo`인지 알려면 명시적인 증거가 필요합니다. 저는 인덱스를 써서 이 문제를 피해 갑니다. `Foo`를 `Class Bar (F : Foo)`, `Class Baz (F : Foo)`, `Class Oops (F : Foo)`처럼 세 클래스의 인덱스로 끌어올리는 것입니다.
],
  "Bar": none,
  "John Wiegley 8": [
여기서 초심자가 걸려 넘어지기 쉬운 주된 함정은, 지금 마주한 것이 다이아몬드 문제라는 것이 전혀 분명하지 않다는 점입니다. 이 문제가 터질 때 매개변수들은 숨은 인덱스여서, 결국 가설 `H : @method (@bar_is_foo (@oops_is_bar O)) A = @method F B`로 목표 `@method F A = @method F B`를 증명해야 하는 상황이 됩니다.
],
  "John Wiegley 9": none,
  "John Wiegley 10": [
여기서는 H를 단순화하지 않고서는 apply할 수 없습니다. 하지만 처음에 보이는 것은 가설 `H : method A = method B`와 목표 `method A = method B`입니다.
],
  "John Wiegley 11": none,
  // Michael Soegtrop
  // Abhishek Anand
  // 더 읽을거리
  "더 읽을거리 1": [
Lean의 타입클래스와 그 해소 알고리즘에 대해서는 다음을 보세요.

- Lean 언어 레퍼런스: #link("https://lean-lang.org/doc/reference/latest/")
- Daniel Selsam, Sebastian Ullrich, and Leonardo de Moura. Tabled Typeclass Resolution. 2020. #link("https://arxiv.org/abs/2001.04301")

이 길잡이 원문의 출처:
],
  "더 읽을거리 2": ```lean
end QC.Typeclasses
```,
)

#typeclasses(..side(ids, parts, tokens: tokens))

// Typeclasses: Rocq 타입클래스 길잡이: 이 판의 몫. 본문은 /common/qc/typeclasses.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/qc/typeclasses.typ": typeclasses
#show: chapter
#let linked = link-table(read("typeclasses.links.tsv"))

#let ids = (
  "Typeclasses": <qc-Typeclasses>,
  "기초": <qc-Typeclasses-lab9>,
  "클래스와 인스턴스": <qc-Typeclasses-lab10>,
  "매개변수화된 인스턴스: 기존 타입클래스에서 새 타입클래스로": <qc-Typeclasses-lab14>,
  "클래스 계층": <qc-Typeclasses-lab17>,
  "동작 원리": <qc-Typeclasses-lab21>,
  "암묵적 일반화": <qc-Typeclasses-lab22>,
  "레코드는 곱이다": <qc-Typeclasses-lab23>,
  "타입클래스는 레코드다": <qc-Typeclasses-lab25>,
  "인스턴스 추론": <qc-Typeclasses-lab26>,
  "타입클래스와 증명": <qc-Typeclasses-lab28>,
  "명제인 타입클래스 멤버": <qc-Typeclasses-lab29>,
  "하위 구조": <qc-Typeclasses-lab30>,
  "유용한 타입클래스 몇 가지": <qc-Typeclasses-lab31>,
  "Dec": <qc-Typeclasses-lab32>,
  "Monad": <qc-Typeclasses-lab35>,
  "그 밖의 타입클래스": <qc-Typeclasses-lab36>,
  "인스턴스화 제어하기": <qc-Typeclasses-lab37>,
  "\"기본값 정하기\"": <qc-Typeclasses-lab38>,
  "힌트 데이터베이스 조작하기": <qc-Typeclasses-lab40>,
  "디버깅": <qc-Typeclasses-lab41>,
  "인스턴스화 실패": <qc-Typeclasses-lab42>,
  "비종료": <qc-Typeclasses-lab43>,
  "다른 구조화 메커니즘": <qc-Typeclasses-lab45>,
  "전문가의 조언": <qc-Typeclasses-lab46>,
  "Matthieu Sozeau": <qc-Typeclasses-lab47>,
  "John Wiegley": <qc-Typeclasses-lab48>,
  "Michael Soegtrop": <qc-Typeclasses-lab49>,
  "Abhishek Anand": <qc-Typeclasses-lab50>,
  "더 읽을거리": <qc-Typeclasses-lab51>,
  "qc-Bib-Wadler-and_Blott_1989": <qc-Bib-Wadler-and_Blott_1989>,
)

#let parts = (
  // Typeclasses
  "Typeclasses 1": [
- `showList` `:` `{A` `:` `Type}` `(A` `→` `string)` `→` `(list` `A)` `→` `string`
- `showPair` `:` `{A` `B` `:` `Type}` `(A` `→` `string)` `→` `(B` `→` `string)` `→` `A` `×` `B` `→` `string`
],
  "Typeclasses 2": [
이 길잡이에서는 Rocq 타입클래스의 핵심 기능을 소개하고, 그것이 어떻게 구현되어 있는지 설명하며, Rocq 표준 라이브러리와 기여된 다른 라이브러리에서 찾을 수 있는 유용한 타입클래스 몇 가지를 살펴보고, 타입클래스를 실제로 쓸 때 도움이 되는 조언을 모아 둡니다.
],
  // 기초
  // 클래스와 인스턴스
  "Show": linked(1)[```coq
Class Show A : Type :=
  {
    show : A → string
  }.
```],
  "클래스와 인스턴스 1": [
`Show` 타입클래스는 값을 문자열로 바꿀 수 있는 타입들, 즉 `A` `→` `string` 타입의 함수 `show`를 정의할 수 있는 타입 `A`들을 "분류"하는 것으로 생각할 수 있습니다.
],
  "클래스와 인스턴스 2": [
`bool`이 그런 타입이라는 것은, 이 함수를 증인으로 제시하는 `Instance` 선언을 작성해서 밝힐 수 있습니다.
],
  "showBool": linked(2)[```coq
#[export] Instance showBool : Show bool :=
  {
    show := fun b:bool ⇒ if b then "true" else "false"
  }.
```],
  "클래스와 인스턴스 3": [
여기서 `export` 지시어는 이 모듈을 불러올 때마다 이 인스턴스를 내보내라고 Rocq에게 지시합니다. 다른 선택지로는 `local`(인스턴스를 절대 내보내지 않음)과 `global`(언제나 내보냄)이 있습니다.
],
  "클래스와 인스턴스 4": linked(3)[```coq
Compute (show true).
```],
  "primary": linked(4)[```coq
Inductive primary := Red | Green | Blue.

#[export] Instance showPrimary : Show primary :=
  {
    show :=
      fun c:primary ⇒
        match c with
        | Red ⇒ "Red"
        | Green ⇒ "Green"
        | Blue ⇒ "Blue"
        end
  }.

Compute (show Green).
```],
  "string_of_nat_aux": linked(5)[```coq
Fixpoint string_of_nat_aux (time n : nat) (acc : string) : string :=
  let d := match n mod 10 with
           | 0 ⇒ "0" | 1 ⇒ "1" | 2 ⇒ "2" | 3 ⇒ "3" | 4 ⇒ "4" | 5 ⇒ "5"
           | 6 ⇒ "6" | 7 ⇒ "7" | 8 ⇒ "8" | _ ⇒ "9"
           end in
  let acc' := d ++ acc in
  match time with
    | 0 ⇒ acc'
    | S time' ⇒
      match n / 10 with
        | 0 ⇒ acc'
        | n' ⇒ string_of_nat_aux time' n' acc'
      end
  end.

Definition string_of_nat (n : nat) : string :=
  string_of_nat_aux n n "".

#[export] Instance showNat : Show nat :=
  {
    show := string_of_nat
  }.

Compute (show 42).
```],
  "연습문제 showNatBool": body => [
==== 연습문제: 별 1개, 표준 (showNatBool) <qc-Typeclasses-lab11>

#body
],
  "클래스와 인스턴스 5": ```coq
(* 여기를 채우세요 *)
☐
```,
  "showOne": linked(6)[```coq
Definition showOne {A : Type} `{Show A} (a : A) : string :=
  "The value is " ++ show a.

Compute (showOne true).
Compute (showOne 42).
```],
  "클래스와 인스턴스 6": [
매개변수 #raw("`{Show") `A}`는 _클래스 제약(class constraint)_입니다. 이는 함수 `showOne`이 `Show` 클래스에 속하는 타입 `A`에만 적용될 것임을 나타냅니다.
],
  "showTwo": linked(7)[```coq
Definition showTwo {A B : Type}
           `{Show A} `{Show B} (a : A) (b : B) : string :=
  "First is " ++ show a ++ " and second is " ++ show b.

Compute (showTwo true 42).
Compute (showTwo Red Green).
```],
  "연습문제 missingConstraint": body => [
==== 연습문제: 별 1개, 표준 (missingConstraint) <qc-Typeclasses-lab12>

#body
],
  "클래스와 인스턴스 7": [
타입클래스의 또 다른 기본 예를 들어 보겠습니다. (불리언) 동등성 검사를 갖춘 타입을 나타내는 클래스 `Eq`입니다.
],
  "Eq": linked(8)[```coq
Class Eq A :=
  {
    eqb: A → A → bool;
  }.

Notation "x =? y" := (eqb x y) (at level 70).
```],
  "eqBool": linked(9)[```coq
#[export] Instance eqBool : Eq bool :=
  {
    eqb := fun (b c : bool) ⇒
       match b, c with
         | true, true ⇒ true
         | true, false ⇒ false
         | false, true ⇒ false
         | false, false ⇒ true
       end
  }.

#[export] Instance eqNat : Eq nat :=
  {
    eqb := Nat.eqb
  }.
```],
  "연습문제 boolArrowBool": body => [
==== 연습문제: 별 3개, 표준, 선택 (boolArrowBool) <qc-Typeclasses-lab13>

#body
],
  "클래스와 인스턴스 8": ```coq
(* 여기를 채우세요 *)
☐
```,
  // 매개변수화된 인스턴스: 기존 타입클래스에서 새 타입클래스로
  "showPair": linked(10)[```coq
#[export] Instance showPair {A B : Type} `{Show A} `{Show B} : Show (A × B) :=
  {
    show p :=
      let (a,b) := p in
        "(" ++ show a ++ "," ++  show b ++ ")"
  }.

Compute (show (true,42)).
```],
  "eqPair": linked(11)[```coq
#[export] Instance eqPair {A B : Type} `{Eq A} `{Eq B} : Eq (A × B) :=
  {
    eqb p₁ p₂ :=
      let (p1a,p1b) := p₁ in
      let (p2a,p2b) := p₂ in
      andb (p1a =? p2a) (p1b =? p2b)
  }.
```],
  "매개변수화된 인스턴스: 기존 타입클래스에서 새 타입클래스로 1": [
\...리스트를 위한 `Show`는 이렇습니다.
],
  "showListAux": linked(12)[```coq
Fixpoint showListAux {A : Type} (s : A → string) (l : list A) : string :=
  match l with
    | nil ⇒ ""
    | cons h nil ⇒ s h
    | cons h t ⇒ append (append (s h) ", ") (showListAux s t)
  end.

#[export] Instance showList {A : Type} `{Show A} : Show (list A) :=
  {
    show l := append "[" (append (showListAux show l) "]")
  }.
```],
  "연습문제 eqEx": body => [
==== 연습문제: 별 3개, 표준 (eqEx) <qc-Typeclasses-lab15>

#body
],
  "매개변수화된 인스턴스: 기존 타입클래스에서 새 타입클래스로 2": ```coq
(* 여기를 채우세요 *)
☐
```,
  "연습문제 boolArrowA": body => [
==== 연습문제: 별 3개, 표준, 선택 (boolArrowA) <qc-Typeclasses-lab16>

#body
],
  "매개변수화된 인스턴스: 기존 타입클래스에서 새 타입클래스로 3": ```coq
(* 여기를 채우세요 *)
☐
```,
  // 클래스 계층
  "클래스 계층 1": [
타입클래스를 계층으로 구성하고 싶을 때가 많습니다. 예를 들어 동등성과 작거나 같음 비교 연산자를 모두 지원하는 "순서 있는 타입"을 위한 타입클래스 `Ord`를 원할 수 있습니다.
],
  "OrdBad": linked(13)[```coq
Class OrdBad A :=
  {
    eqbad : A → A → bool;
    lebad : A → A → bool
  }.
```],
  "lt": linked(14)[```coq
Definition lt {A: Type} `{Eq A} `{OrdBad A} (x y : A) : bool :=
  andb (lebad x y) (negb (eqbad x y)).
```],
  "Ord": linked(15)[```coq
Class Ord A `{Eq A} : Type :=
  {
    le : A → A → bool
  }.

Notation "x <=? y" := (le x y) (at level 70).

Check Ord.
```],
  "natOrd": linked(16)[```coq
#[export] Instance natOrd : Ord nat :=
  {
    le := Nat.leb
  }.
```],
  "max": linked(17)[```coq
Definition max {A: Type} `{Eq A} `{Ord A} (x y : A) : A :=
  if le x y then y else x.
```],
  "연습문제 missingConstraintAgain": body => [
==== 연습문제: 별 1개, 표준 (missingConstraintAgain) <qc-Typeclasses-lab18>

#body
],
  "연습문제 ordMisc": body => [
==== 연습문제: 별 3개, 표준 (ordMisc) <qc-Typeclasses-lab19>

#body
],
  "클래스 계층 2": ```coq
(* 여기를 채우세요 *)
☐
```,
  "연습문제 ordList": body => [
==== 연습문제: 별 3개, 표준 (ordList) <qc-Typeclasses-lab20>

#body
],
  "클래스 계층 3": ```coq
(* 여기를 채우세요 *)
☐
```,
  // 동작 원리
  "동작 원리 1": [
=== 암묵적 일반화 <qc-Typeclasses-lab22>
],
  "동작 원리 2": [
가장 먼저 이해해야 할 것은 클래스, 인스턴스, 그리고 타입클래스를 쓰는 함수의 선언에서 "역따옴표(backtick)" 표기법이 정확히 무엇을 뜻하는가입니다. 이것은 사실 _암묵적 일반화(implicit generalization)_라는 상당히 범용적인 메커니즘으로, 타입클래스를 지원하려고 Rocq에 추가되었지만 다른 곳에서도 요긴하게 쓸 수 있습니다.
],
  "동작 원리 3": [
기본 아이디어는, #raw("`")로 표시된 바인딩 안에 언급된 속박되지 않은 변수들이 그 바인딩 앞에서 자동으로 속박된다는 것입니다.
],
  "동작 원리 4": [
특정 변수, 예를 들어 `A`에 대해 이 동작을 켜려면, 먼저 `A`를 암묵적으로 일반화 가능하다고 선언합니다.
],
  "동작 원리 5": ```coq
Generalizable Variables A.
```,
  "동작 원리 6": [
기본적으로 Rocq는 이렇게 선언된 변수만 암묵적으로 일반화합니다. 오타가 났을 때 영문 모를 동작이 일어나지 않게 하기 위해서입니다. `Generalize` `Variables` `All` 명령도 있지만, 아마 쓰지 않는 게 좋을 겁니다!
],
  "showOne1": linked(18)[```coq
Definition showOne1 `{Show A} (a : A) : string :=
  "The value is " ++ show a.
```],
  "동작 원리 7": [
Rocq는 #raw("`{...}") 안에 나타난 `A`가 속박되지 않았음을 알아채고, 앞에서 우리가 명시적으로 썼던 바인딩을 자동으로 삽입합니다.
],
  "동작 원리 8": ```coq
Print showOne1.
(* ==>
    showOne1 =
      fun (A : Type) (H : Show A) (a : A) => "The value is " ++ show a
           : forall A : Type, Show A -> A -> string

    Arguments A, H are implicit and maximally inserted
*)
```,
  "동작 원리 9": [
마지막 줄의 "implicit and maximally generalized"라는 표시는 자동으로 삽입된 바인딩이 `(...)`가 아니라 `{...}`로 쓴 것처럼 취급된다는 뜻입니다. "implicit" 부분은 타입 인자 `A`와 `Show` 증인 `H`를 보통 암묵적으로 남겨 둔다는 뜻입니다. 즉 `showOne1`을 쓸 때마다 Rocq가 단일화 변수 두 개를 처음 두 인자로 자동 삽입합니다. 이 자동 삽입은 `@`를 써서 끌 수 있으므로, `showOne1`만 단독으로 쓰면 `@showOne1` `_` `_`와 같은 뜻이 됩니다. "maximally inserted" 부분은 뒤따르는 명시적 인자가 없을 때에도 이 인자들을 자동으로 삽입해야 한다는 뜻입니다.
],
  "동작 원리 10": [
사실 #raw("`{Show") `A}` 꼴에도 암묵적 일반화가 조금 숨어 있습니다. 바로 `Show` 제약 자체의 속박된 이름입니다. 클래스 제약을 이렇게 더 명시적으로 쓴 것을 가끔 보게 될 텐데\...
],
  "showOne2": linked(19)[```coq
Definition showOne2 `{_ : Show A} (a : A) : string :=
  "The value is " ++ show a.
```],
  "동작 원리 11": [
\... 심지어 이렇게 쓰기도 합니다.
],
  "showOne3": linked(20)[```coq
Definition showOne3 `{H : Show A} (a : A) : string :=
  "The value is " ++ show a.
```],
  "동작 원리 12": [
뒤의 형태는 본문에서 `Show` `A`에 대해 제공된 증거를 명시적으로 가리킬 때 쓸 수 있는 이름을 준다는 장점이 있습니다. 일이 복잡해져서 무슨 일이 일어나는지 더 잘 이해하고 통제하기 위해 코드를 더 명시적으로 만들고 싶을 때 유용할 수 있습니다.
],
  "동작 원리 13": [
사실 한 걸음 더 나아가 뜻을 바꾸지 않고 `A`를 아예 생략할 수도 있습니다(물론 이번에도 도움이 되기보다는 더 헷갈릴 수 있습니다).
],
  "showOne4": linked(21)[```coq
Definition showOne4 `{Show} a : string :=
  "The value is " ++ show a.
```],
  "동작 원리 14": [
평소에는 암묵적인 인자들까지 출력하라고 Rocq에게 시키면, 이 정의들이 내부적으로는 모두 정확히 같다는 것을 볼 수 있습니다.
],
  "동작 원리 15": ```coq
Set Printing Implicit.
Print showOne.
Print showOne1.
Print showOne2.
Print showOne3.
Print showOne4.
(* ==>
    showOne =
        fun (A : Type) (H : Show A) (a : A) =>
          "The value is " ++ @show A H a
      : forall A : Type, Show A -> A -> string
*)
Unset Printing Implicit.
```,
  "동작 원리 16": [
지금까지 본 예들은 암묵적 일반화가 어떻게 동작하는지 보여 주지만, 이것이 Rocq에 이렇게 화려한 메커니즘을 추가하는 수고를 감수할 만큼 타자를 충분히 줄여 준다는 데에는 아직 수긍이 가지 않을 수도 있습니다. 클래스가 계층으로 구성될 때 비로소 더 설득력이 생깁니다. 예를 들어 다음은 `max` 함수의 또 다른 정의입니다.
],
  "max1": linked(22)[```coq
Definition max1 `{Ord A} (x y : A) :=
  if le x y then y else x.
```],
  "동작 원리 17": [
`max1`을 아주 자세히 출력해 보면, #raw("`{Ord") `A}` 둘레의 암묵적 일반화 때문에 Rocq가 `A`에 대한 바인딩뿐 아니라 `H`에 대한 바인딩까지 채워 넣었음을 볼 수 있습니다. Rocq는 `H`가 `Ord`의 두 번째 인자로 나타나므로 `Eq` `A` 타입이어야 함을 알 수 있습니다. (그리고 여기서 `Ord`는 왜 우리가 쓴 인자 `A` 하나가 아니라 두 인자에 적용되어 있을까요? `Ord`의 인자들이 최대로 삽입되기(maximally inserted) 때문입니다!)
],
  "동작 원리 18": linked(23)[```coq
Set Printing Implicit.
Print max1.
(* ==>
     max1 =
       fun (A : Type) (H : Eq A) (H0 : @Ord A H) (x y : A) =>
         if @le A H H0 x y then y else x

   : forall (A : Type) (H : Eq A),
       @Ord A H -> A -> A -> A
*)

Check Ord.
(* ==> Ord : forall A : Type, Eq A -> Type *)

Unset Printing Implicit.
```],
  "동작 원리 19": [
빠짐없이 다루기 위해, 암묵적 일반화에 대해 마지막으로 몇 가지만 짚어 두겠습니다. 첫째, 타입클래스가 전혀 관련되지 않은 상황에서도 쓸 수 있습니다. 예를 들어, 자유 변수는 암묵적으로 양화된다는 흔한 비형식적 관례를 따라, 자유 변수를 언급하는 양화된 명제를 쓰는 데 이것을 사용할 수 있습니다.
],
  "commutativity_property": linked(24)[```coq
Generalizable Variables x y.

Lemma commutativity_property : `{x + y = y + x}.
Proof. intros. lia. Qed.

Check commutativity_property.
```],
  "동작 원리 20": [
앞의 예들은 모두 암묵적 일반화가 forall 바인더를 채우는 데 쓰이는 경우였습니다. 말이 되는 경우라면 `fun` 바인더도 만들어 냅니다.
],
  "implicit_fun": linked(25)[```coq
Definition implicit_fun := `{x + y}.
```],
  "동작 원리 21": [
하지만 이런 식으로 함수를 정의하는 것은 그리 자연스럽지 않습니다. 특히 인자가 모두 암묵적이고 최대로 삽입되므로(정의를 출력해 보면 알 수 있습니다)\...
],
  "동작 원리 22": ```coq
Print implicit_fun.
```,
  "동작 원리 23": [
\... 함수를 실제로 적용하려면 \@를 써야 합니다.
],
  "동작 원리 24": linked(26)[```coq
(* Compute (implicit_fun 2 3). *)
(* ==>
    Error: Illegal application (Non-functional construction):
    The expression "implicit_fun" of type "nat"
    cannot be applied to the term
     "2" : "nat"
*)

Compute (@implicit_fun 2 3).
```],
  "동작 원리 25": [
중괄호 대신 괄호를 써서 #raw("`(...)")라고 쓰면, Rocq는 같은 암묵적 일반화 단계를 수행하지만 삽입된 바인더 자체를 암묵적이라고 표시하지는 _않습니다_.
],
  "implicit_fun1": linked(27)[```coq
Definition implicit_fun1 := `(x + y).
Print implicit_fun1.
Compute (implicit_fun1 2 3).
```],
  "동작 원리 26": [
=== 레코드는 곱이다 <qc-Typeclasses-lab23>
],
  "동작 원리 27": [
레코드가 Rocq의 핵심에 속하지는 않지만, Rocq는 레코드를 정의하고 사용하기 위한 간단한 문법적 설탕을 제공합니다.
],
  "동작 원리 28": [
레코드 타입은 사용하기 전에 선언해야 합니다. 예를 들면 다음과 같습니다.
],
  "Point": linked(28)[```coq
Record Point :=
  Build_Point
    {
      px : nat;
      py : nat
    }.
```],
  "동작 원리 29": [
내부적으로 이 선언은 문법적 설탕을 걷어 내면 대략 다음과 같은, 생성자가 하나뿐인 귀납 타입이 됩니다.
],
  "동작 원리 30": ```coq
Inductive Point : Set :=
  | Build_Point : nat → nat → Point.
```,
  "동작 원리 31": linked(29)[```coq
Check (Build_Point 2 4).
```],
  "동작 원리 32": [
아니면 더 익숙한 레코드 구문을 쓸 수도 있습니다. 이 구문에서는 필드에 이름을 붙이고 아무 순서로나 쓸 수 있습니다.
],
  "동작 원리 33": linked(30)[```coq
Check {| px := 2; py := 4 |}.
Check {| py := 4; px := 2 |}.
```],
  "동작 원리 34": [
흔히 쓰는 "점 표기법"으로 레코드의 필드에 접근할 수도 있습니다(구체 구문이 약간 투박하긴 합니다).
],
  "r": linked(31)[```coq
Definition r : Point := {| px := 2; py := 4 |}.

Compute (r.(px) + r.(py)).
```],
  "동작 원리 35": [
레코드 선언도 매개변수화할 수 있습니다.
],
  "LabeledPoint": linked(32)[```coq
Record LabeledPoint (A : Type) :=
  Build_LabeledPoint
    {
      lx    : nat;
      ly    : nat;
      label : A
    }.
```],
  "동작 원리 36": [
(필드 이름은 서로 달라야 한다는 점에 유의하세요. 어떤 필드 이름이든 단 하나의 레코드 타입에만 속할 수 있습니다. 이 덕분에 타입 추론이 아주 단순해집니다!)
],
  "동작 원리 37": linked(33)[```coq
Check {| lx:=2; ly:=4; label:="hello" |}.
(* ==>
     {| lx := 2; ly := 4; label := "hello" |}
        : LabeledPoint string
*)
```],
  "연습문제 rcdParens": body => [
==== 연습문제: 별 1개, 표준 (rcdParens) <qc-Typeclasses-lab24>

#body
],
  "동작 원리 38": [
=== 타입클래스는 레코드다 <qc-Typeclasses-lab25>
],
  "동작 원리 39": [
그리고 타입클래스와 인스턴스도 기본적으로는 레코드 타입과 레코드 값을 위한 문법적 설탕일 뿐입니다(아래에서 설명하듯, 타입 검사 중에 증명 탐색을 이용해 적절한 인스턴스를 채워 넣는 약간의 마법이 더해지긴 합니다).
],
  "동작 원리 40": [
내부적으로 타입클래스 선언은 매개변수화된 `Record` 선언으로 정교화(elaboration)됩니다.
],
  "동작 원리 41": ```coq
Set Printing All.
Print Show.
(* ==>
    Record Show (A : Type) : Type :=
      Build_Show
        { show : A -> string }
*)
Unset Printing All.
```,
  "동작 원리 42": [
(`Print` 명령을 직접 실행해 보면 `Show`가 실제로는 `Variant`로 표시되는 것을 볼 수 있습니다. 이것은 필드가 하나인 레코드를 가리키는 Rocq의 용어입니다.)
],
  "동작 원리 43": [
마찬가지로, `Instance` 선언은 레코드 값이 됩니다.
],
  "동작 원리 44": ```coq
Print showNat.
(* ==>
    showNat = {| show := string_of_nat |}
       : Show nat
*)
```,
  "동작 원리 45": [
레코드 값의 구문은 `Instance` 선언과 약간 다르다는 점에 유의하세요. 레코드 값은 중괄호와 세로 막대를 합친 구분자로 쓰는 반면, 여기서 `Instance` 선언은 중괄호만으로 씁니다. (정확히 말하면 `Instance` 선언에는 두 형태의 괄호가 모두 허용되고 대부분의 상황에서는 어느 쪽이든 동작합니다. 하지만 맨 중괄호를 쓸 때 타입 추론이 조금 더 잘 되는 경우가 가끔 있습니다.)
],
  "동작 원리 46": [
마찬가지로, `show` 같은 오버로딩된 함수는 사실 레코드 사영일 뿐이고, 레코드 사영은 다시 생성자가 하나인 `Inductive` 타입에서 특정 인자를 골라내는 함수일 뿐입니다.
],
  "동작 원리 47": ```coq
Set Printing All.
Print show.
(* ==>
    show =
      fun (A : Type) (Show0 : Show A) =>
        match Show0 with
          | Build_Show _ show => show
        end
   : forall (A : Type), Show A -> A -> string

   Arguments A, Show are implicit and maximally inserted  *)
Unset Printing All.
```,
  // 인스턴스 추론
  "인스턴스 추론 1": [
예를 들어 `show` `42`라고 쓰면, 실제로 얻는 것은 `@show` `nat` `showNat` `42`입니다.
],
  "eg₄₂": linked(34)[```coq
Definition eg₄₂ := show 42.

Set Printing Implicit.
Print eg₄₂.
Unset Printing Implicit.
```],
  "인스턴스 추론 2": [
먼저, `show`의 인자들은 암묵적이라고 표시되어 있으므로, 우리가 입력한 것은 자동으로 `@show` `_` `_` `42`로 확장됩니다. 첫 번째 `_`는 당연히 `nat`으로 바뀌어야 합니다. 그럼 두 번째는요?
],
  "인스턴스 추론 3": [
Rocq는 일반적인 타입 추론으로, 식 전체의 타입이 올바르려면 `@show`의 두 번째 인자가 `Show` `nat` 타입의 값이어야 한다는 것을 압니다. Rocq는 `typeclass_instances`라는 "힌트 데이터베이스"를 참조하는 `eauto` 증명 탐색 절차의 변형을 이용해 그런 값을 찾거나 구성하려고 시도합니다.
],
  "연습문제 HintDb": body => [
==== 연습문제: 별 1개, 표준 (HintDb) <qc-Typeclasses-lab27>

#body
],
  "인스턴스 추론 4": [
다음 명령의 주석을 풀고 실행해 보세요. 출력에서 "For Show"를 찾아 `showNat`과 `showPair`에 대한 항목을 살펴보세요.
],
  "인스턴스 추론 5": ```coq
(* Print HintDb typeclass_instances. *)
☐
```,
  "인스턴스 추론 6": [
`Set` `Typeclasses` `Debug` 명령을 내리면 인스턴스 추론 과정에서 무슨 일이 일어나는지 볼 수 있습니다.
],
  "인스턴스 추론 7": linked(35)[```coq
Set Typeclasses Debug.
Check (show 42).
(* ==>
     Debug: 1: looking for (Show nat) without backtracking
     Debug: 1.1: exact showNat on (Show nat), 0 subgoal(s)
*)
```],
  "인스턴스 추론 8": [
이 간단한 예에서는 `showNat`이 힌트 데이터베이스에 있었기 때문에 증명 탐색이 곧바로 성공했습니다. 더 흥미로운 경우에는 증명 탐색이 힌트 데이터베이스의 함수와 상수를 모두 이용해 적절한 타입의 _식_을 조립해 내야 합니다. (이는 환경에 있는 정리들을 조합해 복합적인 증명을 자동으로 조립하는 택틱으로 증명 탐색을 쓸 때 일어나는 일과 아주 비슷합니다.)
],
  "인스턴스 추론 9": linked(36)[```coq
Check (show (true,42)).
(* ==>
     Debug: 1: looking for (Show (bool * nat)) without backtracking
     Debug: 1.1: simple apply @showPair on (Show (bool * nat)), 2 subgoal(s)
     Debug: 1.1.3 : (Show bool)
     Debug: 1.1.3: looking for (Show bool) without backtracking
     Debug: 1.1.3.1: exact showBool on (Show bool), 0 subgoal(s)
     Debug: 1.1.3 : (Show nat)
     Debug: 1.1.3: looking for (Show nat) without backtracking
     Debug: 1.1.3.1: exact showNat on (Show nat), 0 subgoal(s)      *)

Unset Typeclasses Debug.
```],
  "인스턴스 추론 10": [
두 번째 줄에서 탐색 절차는 `showPair`를 적용해 보기로 하고, 그 결과 (약간의 단일화를 거쳐) `Show` `Nat`의 인스턴스와 `Show` `Bool`의 인스턴스를 찾아야 한다는 것이 나옵니다. 둘 다 앞에서처럼 곧바로 성공합니다.
],
  "인스턴스 추론 11": ```coq
show 42
   ===>   { Implicit arguments }
@show _ _ 42
   ===>   { Typing }
@show (?A : Type) (?Show0 : Show ?A) 42
   ===>   { Unification }
@show nat (?Show0 : Show nat) 42
   ===>   { Proof search for Show Nat returns showNat }
@show nat showNat 42
```,
  // 타입클래스와 증명
  // 명제인 타입클래스 멤버
  "명제인 타입클래스 멤버 1": [
`Eq` 타입클래스는 어떤 타입의 두 원소가 같은지 검사하는 오버로딩된 함수 하나를 정의합니다. 이것을 확장하여, 주어진 동등성 검사기가 올바르다는 증명, 즉 검사기가 `true`를 반환할 때마다 두 값이 명제적 의미에서도 실제로 같다는(그리고 그 역도 성립한다는) 증명까지 갖춘 서브클래스를 만들 수 있습니다.
],
  "EqDec": linked(37)[```coq
Class EqDec (A : Type) {H : Eq A} :=
  {
    eqb_eq : ∀ x y, x =? y = true ↔ x = y
  }.
```],
  "eqdecNat": linked(38)[```coq
#[export] Instance eqdecNat : EqDec nat :=
  {
    eqb_eq := Nat.eqb_eq
  }.
```],
  "명제인 타입클래스 멤버 2": [
마침 환경에 적절한 증명이 없다면 그냥 생략해도 됩니다. 그러면 Rocq가 증명 모드에 들어가서, 택틱을 써서 각 필드의 원소를 구성하라고 사용자에게 요청합니다.
],
  "eqdecBool'": linked(39)[```coq
#[export] Instance eqdecBool' : EqDec bool.
Proof.
  constructor.
  intros x y. destruct x; destruct y; simpl; unfold iff; auto.
Defined.
```],
  "eqb_fact": linked(40)[```coq
Lemma eqb_fact `{EqDec A} : ∀ (x y z : A),
  x =? y = true → y =? z = true → x = z.
Proof.
  intros x y z Exy Eyz.
  rewrite eqb_eq in Exy.
  rewrite eqb_eq in Eyz.
  subst. reflexivity. Qed.
```],
  // 하위 구조
  "하위 구조 1": [
당연히 타입클래스 인스턴스를 다른 타입클래스의 멤버로 둘 수도 있습니다. 이것을 _하위 구조(substructure)_라고 부릅니다. 다음은 Rocq Reference Manual에서 가져와 고친 예입니다.
],
  "Reflexive": linked(41)[```coq
From Stdlib Require Import Relations.Relation_Definitions.

Class Reflexive (A : Type) (R : relation A) :=
  {
    reflexivity : ∀ x, R x x
  }.

Class Transitive (A : Type) (R : relation A) :=
  {
    transitivity : ∀ x y z, R x y → R y z → R x z
  }.

Generalizable Variables z w R.

Lemma trans3 : ∀ `{Transitive A R},
    `{R x y → R y z → R z w → R x w}.
Proof.
  intros.
  apply (transitivity x z w). apply (transitivity x y z).
  assumption. assumption. assumption. Defined.

Class PreOrder (A : Type) (R : relation A) :=
  { PreOrder_Reflexive :: Reflexive A R ;
    PreOrder_Transitive :: Transitive A R }.
```],
  "하위 구조 2": [
`:>` 구문은 각 `PreOrder`를 `Reflexive`이면서 `Transitive`인 관계로 볼 수 있다는 뜻입니다. 따라서 반사적 관계가 필요할 때면 언제든 원순서를 대신 쓸 수 있습니다.
],
  "trans3_pre": linked(42)[```coq
Lemma trans3_pre : ∀ `{PreOrder A R},
    `{R x y → R y z → R z w → R x w}.
Proof. intros. eapply trans3; eassumption. Defined.
```],
  // 유용한 타입클래스 몇 가지
  "유용한 타입클래스 몇 가지 1": [
=== `Dec` <qc-Typeclasses-lab32>
],
  "유용한 타입클래스 몇 가지 2": [
`ssreflect` 라이브러리는 명제 `P`가 결정 가능하다는 것의 뜻을 다음과 같이 정의합니다\...
],
  "유용한 타입클래스 몇 가지 3": linked(43)[```coq
Require Import ssreflect ssrbool.

Print decidable.
(* ==>
     decidable = fun P : Prop => {P} + {~ P}
*)
```],
  "유용한 타입클래스 몇 가지 4": [
\... 여기서 `{P}` `+` `{~` `P}`는 `P`와 `¬P`의 "정보를 담은 논리합(informative disjunction)"입니다.
],
  "유용한 타입클래스 몇 가지 5": [
이것을 "결정 가능한 명제"의 타입클래스로 감싸기는 쉽습니다.
],
  "Dec": linked(44)[```coq
Class Dec (P : Prop) : Type :=
  {
    dec : decidable P
  }.
```],
  "EqDec__Dec": linked(45)[```coq
#[export] Instance EqDec__Dec {A} `{H : EqDec A} (x y : A) : Dec (x = y).
Proof.
  constructor.
  unfold decidable.
  destruct (x =? y) eqn:E.
  - left. rewrite <- eqb_eq. assumption.
  - right. intros C. rewrite <- eqb_eq in C. rewrite E in C. inversion C.
Defined.
```],
  "유용한 타입클래스 몇 가지 6": [
마찬가지로, 논리곱 같은 논리 연산자를 거쳐 결정 가능성을 끌어올릴 수 있습니다.
],
  "Dec_conj": linked(46)[```coq
#[export] Instance Dec_conj {P Q} {H : Dec P} {I : Dec Q} : Dec (P ∧ Q).
Proof.
  constructor. unfold decidable.
  destruct H as [D]; destruct D;
    destruct I as [D]; destruct D; auto;
      right; intro; destruct H; contradiction.
Defined.
```],
  "연습문제 dec_neg_disj": body => [
==== 연습문제: 별 3개, 표준 (dec\_neg\_disj) <qc-Typeclasses-lab33>

#body
],
  "유용한 타입클래스 몇 가지 7": ```coq
(* 여기를 채우세요 *)
☐
```,
  "연습문제 Dec_All": body => [
==== 연습문제: 별 4개, 표준 (Dec\_All) <qc-Typeclasses-lab34>

#body
],
  "All": linked(47)[```coq
Fixpoint All {T : Type} (P : T → Prop) (l : list T) : Prop :=
  match l with
  | [] ⇒ True
  | x :: l' ⇒ P x ∧ All P l'
  end.
```],
  "유용한 타입클래스 몇 가지 8": ```coq
(* 여기를 채우세요 *)
☐
```,
  "유용한 타입클래스 몇 가지 9": [
특히, 결정 가능한 명제 `P`를 불리언 식으로 바꾸는 표기법 `P?`를 정의할 수 있습니다.
],
  "유용한 타입클래스 몇 가지 10": linked(48)[```coq
Notation "P '?'" :=
  (match (@dec P _) with
   | left _ ⇒ true
   | right _ ⇒ false
   end)
  (at level 100).
```],
  "silly_fun1": linked(49)[```coq
Definition silly_fun1 (x y z : nat) :=
  if andb (x =? y) (andb (y =? z) (x =? z))
  then "all equal"
  else "not all equal".
```],
  "유용한 타입클래스 몇 가지 11": [
\... 그냥 이렇게 쓰면 되니까요.
],
  "silly_fun2": linked(50)[```coq
Definition silly_fun2 (x y z : nat) :=
  if (x = y ∧ y = z ∧ x = z)?
  then "all equal"
  else "not all equal".
```],
  // Monad
  "Monad 1": [
Rocq에서도 모나드는 많이 쓰입니다. 하지만 타입클래스가 Rocq에 비교적 최근에 추가되었다는 사실과, Rocq의 `Notation` 확장 메커니즘 덕분에 사용자가 모나드 스타일이 유용한 특정 상황에 맞춰 자기만의 `do` 표기법 변형을 정의할 수 있다는 사실이 겹쳐서, 모나드 정의가 우후죽순처럼 늘어났습니다. 오래된 프로젝트들은 대부분 자체 모나드와 모나드 표기법을 그냥 정의해 쓰고(타입클래스 기반일 때도 있지만 아닐 때가 많습니다), 새로운 프로젝트들은 모나드를 위한 여러 범용 라이브러리 중 하나를 씁니다. (2017년 여름 기준으로) 지금 우리가 가장 좋아하는 것은 Gregory Malecha의 `ext-lib` 패키지에 있는 모나드 타입클래스입니다.
],
  "Monad 2": [
#link("https://github.com/coq-community/coq-ext-lib/blob/master/theories/Structures/Monad.v")
],
  "Monad 3": [
(예를 들어 OPAM으로) `ext-lib` 패키지를 설치하고 나면 다음과 같이 쓸 수 있습니다.
],
  "Monad 4": ```coq
Require Export ExtLib.Structures.Monads.
Export MonadNotation.
Open Scope monad_scope.
```,
  "Monad 5": [
이 라이브러리가 제공하는 주된 정의는 다음 타입클래스입니다.
],
  "Monad": ```coq
Class Monad (M : Type → Type) : Type :=
   {
     ret : ∀ {T : Type}, T → M T ;
     bind : ∀ {T U : Type}, M T → (T → M U) → M U
   }.
```,
  "Monad 6": [
즉, 적절한 타입의 함수 `ret`와 `bind`를 정의할 수 있으면 타입 패밀리 `M`은 `Monad` 클래스의 인스턴스입니다. (실제 정의를 `Print`해 보면 `Polymorphic` `Record` `bla` `bla`\... 같은 더 복잡한 것이 보일 겁니다. `Polymorphic` 부분은 Rocq의 "유니버스 다형성"을 가리키는데, 여기서는 신경 쓰지 않아도 됩니다.)
],
  "Monad 7": [
예를 들어 `option`에 대한 모나드 인스턴스는 다음과 같이 정의할 수 있습니다.
],
  "optionMonad": linked(51)[```coq
#[export] Instance optionMonad : Monad option :=
  {
    ret T x :=
      Some x ;
    bind T U m f :=
      match m with
        None ⇒ None
      | Some x ⇒ f x
      end
  }.
```],
  "Monad 8": [
`Monad` 라이브러리에서 얻는 또 하나의 좋은 점은 bind를 위한 가벼운 표기법입니다.
],
  "Monad 9": ```coq
bind m₁ (fun x ⇒ m₂),
```,
  "Monad 10": ```coq
x <- m₁ ;; m₂.
```,
  "Monad 11": ```coq
bind m₁ (fun _ ⇒ m₂),
```,
  "Monad 12": ```coq
m₁ ;; m₂.
```,
  "nth_opt": linked(52)[```coq
Fixpoint nth_opt {A : Type} (n : nat) (l : list A) : option A :=
  match l with
    [] ⇒ None
  | h::t ⇒ if n =? 0 then Some h else nth_opt (n-1) t
  end.
```],
  "sum3": linked(53)[```coq
Definition sum3 (l : list nat) : option nat :=
  x₀ <- nth_opt 0 l ;;
  x₁ <- nth_opt 1 l ;;
  x₂ <- nth_opt 2 l ;;
  ret (x₀ + x₁ + x₂).
```],
  "Monad 13": [
모나드로 프로그래밍할 때 마지막으로 편리한 것은, 일반 값에 대한 함수를 모나드 계산에 대한 함수로 "끌어올리는(lifting)" 연산자 모음입니다. `ExtLib`은 이런 연산자를 세 개 정의하는데, 하나는 단항 함수용, 하나는 이항 함수용, 하나는 삼항 함수용입니다. 정의는 (약간 단순화하면) 다음과 같습니다.
],
  "liftM": linked(54)[```coq
Definition liftM
            {m : Type → Type}
            {M : Monad m}
            {T U : Type} (f : T → U)
          : m T → m U :=
  fun x ⇒ bind x (fun x ⇒ ret (f x)).

Definition liftM2
            {m : Type → Type}
            {M : Monad m}
            {T U V : Type} (f : T → U → V)
          : m T → m U → m V :=
    fun x y ⇒ bind x (fun x ⇒ liftM (f x) y).

Definition liftM3
            {m : Type → Type}
            {M : Monad m}
            {T U V W : Type} (f : T → U → V → W)
          : m T → m U → m V → m W :=
    fun x y z ⇒ bind x (fun x ⇒ liftM2 (f x) y z).
```],
  "sum3opt": linked(55)[```coq
Definition sum3opt (n₁ n₂ : option nat) :=
  x₁ <- n₁ ;;
  x₂ <- n₂ ;;
  ret (x₁ + x₂).
```],
  "sum3opt'": linked(56)[```coq
Definition sum3opt' (n₁ n₂ : option nat) :=
  liftM2 plus n₁ n₂.
```],
  "Monad 14": [
`ext-lib` Github 저장소(#link("https://github.com/coq-community/coq-ext-lib/blob/master/"))의 `/examples` 디렉터리에는 Rocq에서 모나드를 쓰는 예가 더 있습니다.
],
  // 그 밖의 타입클래스
  "그 밖의 타입클래스 1": [
Rocq 표준 라이브러리에서 널리 쓰이는 타입클래스 두 가지는 `Equivalence`(그리고 이와 연관된 클래스 `Reflexive`, `Transitive` 등)와 `Proper`입니다. 이들은 Castéran과 Sozeau가 쓴 _A Gentle Introduction to Type Classes and Relations in Coq_의 후반부에 설명되어 있습니다. #link("https://www.labri.fr/perso/casteran/CoqArt/TypeClassesTut/typeclassestut.pdf")\.
],
  "그 밖의 타입클래스 2": [
수학을 형식화하기 위한 훨씬 더 큰 타입클래스 모음이 Bas Spitters와 Eelis van der Weegen이 쓴 _Type Classes for Mathematics in Type Theory_에 설명되어 있습니다. #link("https://arxiv.org/pdf/1102.1323.pdf")
],
  // 인스턴스화 제어하기
  // "기본값 정하기"
  "\"기본값 정하기\" 1": linked(57)[```coq
Check @eqb.
(* ==>
     @eqb : forall A : Type, Eq A -> A -> A -> bool    *)
```],
  "\"기본값 정하기\" 2": [
\... 이 연산자가 어떤 `Eq` 타입에 대해서든 동작한다고 말합니다. 당연히 다음과 같은 정의에서 이것을 쓸 수 있고\...
],
  "foo": linked(58)[```coq
Definition foo x := if x =? x then "Of course" else "Impossible".
```],
  "\"기본값 정하기\" 3": [
\... 그러면 `foo`를 어떤 `Eq` 타입의 인자에든 적용할 수 있겠지요.
],
  "\"기본값 정하기\" 4": [
그렇죠?
],
  "\"기본값 정하기\" 5": linked(59)[```coq
Fail Check (foo true).
(* ==>
     The command has indeed failed with message:
     The term "true" has type "bool" while it is expected
       to have type "bool -> bool". *)
```],
  "\"기본값 정하기\" 6": [
엥?!
],
  "\"기본값 정하기\" 7": [
- `foo`를 정의할 때 `x`의 타입을 지정하지 않았으므로, Rocq는 단일화 변수(존재 변수, "evar") `?A`를 채워 넣었습니다.
- 식 `eqb` `x`의 타입을 검사할 때, 타입클래스 인스턴스 메커니즘은 타입이 맞는 `Eq`의 인스턴스, 즉 `Eq` `?A` 타입의 식을 찾으라는 요청을 받았습니다.
- 이 탐색은 처음 시도한 것이 통했기 때문에 곧바로 성공했는데, 그것이 마침 상수 `eqBoolBool` `:` `Eq` `(bool→bool)`이었습니다. 그 과정에서 `?A`는 `bool→bool`로 인스턴스화되었습니다.
- 그래서 `foo`에 대해 계산된 타입은 `(bool→bool)->(bool→bool)->bool`이었습니다.
],
  "연습문제 debugDefaulting": body => [
==== 연습문제: 별 1개, 표준 (debugDefaulting) <qc-Typeclasses-lab39>

#body
],
  "\"기본값 정하기\" 8": [
`Set` `Typeclasses` `Debug`를 실행하고 실제로 이런 일이 일어났는지 확인해 보세요. ☐
],
  "\"기본값 정하기\" 9": [
=== 힌트 데이터베이스 조작하기 <qc-Typeclasses-lab40>
],
  "baz": linked(60)[```coq
Inductive baz := Baz : nat → baz.

#[export] Instance baz1 : Show baz :=
  {
    show b :=
      match b with
        Baz n ⇒ "Baz: " ++ show n
      end
  }.

#[export] Instance baz2 : Show baz :=
  {
    show b :=
      match b with
        Baz n ⇒ "[" ++ show n ++ " is a Baz]"
      end
  }.

Compute (show (Baz 42)).
(* ==>
     = "42 is a Baz"
     : string   *)
```],
  "\"기본값 정하기\" 10": [
이런 경우 인스턴스 탐색 과정에서 어느 인스턴스가 먼저 발견될지는 예측할 수 없습니다. 여기서는 어쩌다 보니 두 번째 것이었습니다. Rocq가 겹치는 인스턴스 검사를 하지 않는 이유는 Rocq의 타입 시스템이 Haskell보다 훨씬 복잡하기 때문입니다. 얼마나 복잡한가 하면, 주어진 두 인스턴스가 겹치는지를 판정하는 것이 일반적으로 매우 어려울 정도입니다.
],
  "\"기본값 정하기\" 11": [
겹치는 인스턴스를 다루는 한 가지 방법은 특정 인스턴스를 명시적으로 추가하고 제거해서 힌트 데이터베이스를 "관리"하는 것입니다.
],
  "\"기본값 정하기\" 12": [
무언가를 제거하려면 `Remove` `Hints`를 씁니다. 여기서도 `local`, `global`, `export` 지시어를 붙일 수 있습니다.
],
  "\"기본값 정하기\" 13": ```coq
#[export] Remove Hints baz1 baz2 : typeclass_instances.
```,
  "\"기본값 정하기\" 14": [
다시 추가하려면(또는 인스턴스가 되기에 알맞은 타입을 가졌지만, 즉 타입이 적용된 타입클래스로 끝나지만, `Instance` 선언으로 만들어지지 않은 임의의 상수를 추가하려면) `Existing` `Instance`를 씁니다.
],
  "\"기본값 정하기\" 15": linked(61)[```coq
#[export] Existing Instance baz1.
Compute (show (Baz 42)).
(* ==>
     = "Baz: 42"
     : string    *)

#[export] Remove Hints baz1 : typeclass_instances.
```],
  "baz3": linked(62)[```coq
#[export] Instance baz3 : Show baz | 2 :=
  {
    show b :=
      match b with
        Baz n ⇒ "Use me first!  " ++ show n
      end
  }.

#[export] Instance baz4 : Show baz | 3 :=
  {
    show b :=
      match b with
        Baz n ⇒ "Use me second!  " ++ show n
      end
  }.

Compute (show (Baz 42)).
(* ==>
     = "Use me first!  42"
     : string  *)
```],
  "\"기본값 정하기\" 16": [
0이 가장 높은 우선순위입니다.
],
  "\"기본값 정하기\" 17": [
우선순위를 지정하지 않으면 기본값은 그 인스턴스의 바인더 개수입니다. (즉, 더 구체적인, 다시 말해 덜 다형적인 인스턴스가 덜 구체적인 인스턴스보다 먼저 선택됩니다.)
],
  "\"기본값 정하기\" 18": [
`Existing` `Instance` 선언에도 우선순위를 명시적으로 줄 수 있습니다.
],
  "\"기본값 정하기\" 19": linked(63)[```coq
#[export] Existing Instance baz1 | 0.
Compute (show (Baz 42)).
(* ==>
     = "Baz: 42"
     : string    *)
```],
  // 디버깅
  // 인스턴스화 실패
  "bar": linked(64)[```coq
Inductive bar :=
  Bar : nat → bar.

Fail Definition eqBar :=
  (Bar 42) =? (Bar 43).

(* ===>
    The command has indeed failed with message:
    Unable to satisfy the following constraints:
       ?Eq : "Eq bar"  *)

Fail Definition ordBarList :=
  le [Bar 42] [Bar 43].

(* ===>
    The command has indeed failed with message:
    Unable to satisfy the following constraints:
      ?H : "Eq (list bar)"
      ?Ord : "Ord (list bar)" *)
```],
  "인스턴스화 실패 1": [
- `Set` `Printing` `Implicit`을 실행한 다음, `Check`와 `Print`를 써서 오류가 보고된 식에 들어 있는 것들의 타입을 조사합니다.
- `@` 표시를 몇 군데 붙이고, 자동으로 인스턴스화되어야 할 인자 일부를 명시적으로 채워 넣어서, 그 인자들이 무엇으로 인스턴스화되어야 하는지에 대한 자신의 이해가 맞는지 확인합니다.
- `Set` `Typeclasses` `Debug.`로 인스턴스 탐색 추적을 켭니다.
],
  "인스턴스화 실패 2": [
`Set` `Typeclasses` `Debug` 명령에는 훨씬 더 많은 정보를 출력하게 하는 변형 `Set` `Typeclasses` `Debug` `Verbosity` `2.`가 있습니다. 그냥 `Set` `Typeclasses` `Debug`라고 쓰는 것은 `Set` `Typeclasses` `Debug` `Verbosity` `1.`과 같습니다.
],
  "인스턴스화 실패 3": [
오류 메시지 때문에 헷갈릴 수 있는 또 하나의 경우는 #raw("`")를 빠뜨렸을 때 생깁니다. 예를 들면 다음과 같습니다.
],
  "인스턴스화 실패 4": ```coq
Fail Definition max {A: Type} {Ord A} (x y : A) : A :=
  if le x y then y else x.
(* ===>
     The command has indeed failed with message:
     Unable to satisfy the following constraints:
     UNDEFINED EVARS:
      ?X354==A ⊢ Type (type of Ord) {?T}
      ?X357==A0 Ord A x y ⊢ Eq A (parameter H of @le) {?H}
      ?X358==A0 Ord A x y ⊢ Ord A (parameter Ord of @le) {?Ord}  *)
```,
  "인스턴스화 실패 5": [
여기서 `UNDEFINED` `EVARS`가 나오는 것은 암묵적 일반화가 자동으로 삽입해 주었을 바인더들이 빠졌기 때문입니다.
],
  // 비종료
  "MyMap": linked(65)[```coq
Class MyMap (A B : Type) : Type :=
  {
    mymap : A → B
  }.
```],
  "MyMap1": linked(66)[```coq
#[export] Instance MyMap1 : MyMap bool nat :=
  {
    mymap b := if b then 0 else 42
  }.
```],
  "비종료 1": [
\... `nat`에서 `string`으로 가는 인스턴스를 선언합니다.
],
  "MyMap2": linked(67)[```coq
#[export] Instance MyMap2 : MyMap nat string :=
  {
    mymap := fun n : nat ⇒
      if le n 20 then "Pretty small" else "Pretty big"
  }.

Definition e₁ := mymap true.
Compute e₁.

Definition e₂ := mymap 42.
Compute e₂.
```],
  "비종료 2": linked(68)[```coq
Fail Definition e₃ : string := mymap false.
```],
  "비종료 3": [
`A`에서 `B`로 가는 인스턴스와 `B`에서 `C`로 가는 인스턴스를 결합하는 제네릭 인스턴스를 정의해서 이를 고쳐 볼 수 있습니다.
],
  "MyMap_trans": linked(69)[```coq
#[export] Instance MyMap_trans {A B C : Type} `{MyMap A B} `{MyMap B C} : MyMap A C :=
  { mymap a := mymap (mymap a) }.
```],
  "비종료 4": [
이렇게 하면 실제로 `bool`에서 `string`으로 자동으로 갈 수 있습니다.
],
  "e₃": linked(70)[```coq
Definition e₃ : string := mymap false.
Compute e₃.
```],
  "비종료 5": [
하지만 이 예가 잘 동작하는 것처럼 보였어도, 사실 우리는 매우 위험한 상태에 있습니다. 혹시라도 존재하지 않는 인스턴스를 요청하면 탐색 절차가 발산해 버립니다.
],
  "e4": ```coq
(*
Definition e4 : list nat := mymap false.
*)
```,
  "연습문제 nonterm": body => [
==== 연습문제: 별 1개, 표준 (nonterm) <qc-Typeclasses-lab44>

#body
],
  "비종료 6": [
탐색이 정확히 왜 발산했을까요? 타입클래스 디버깅을 켜고 위의 `Definition`의 주석을 푼 다음, 무엇이 출력되는지 보세요. (프로세스를 죽이기 쉽도록 IDE 안보다는 명령줄에서 해 보는 것이 좋을 수 있습니다.)
],
  // 다른 구조화 메커니즘
  "다른 구조화 메커니즘 1": [
타입클래스는 Coq에서 대규모 개발을 구조화하는 데 쓸 수 있는 여러 메커니즘 중 하나일 뿐입니다. 다른 메커니즘으로는 다음과 같은 것이 있습니다.
],
  "다른 구조화 메커니즘 2": [
- 정준 구조(canonical structure)
- 맨 의존 레코드(bare dependent record)
- 모듈과 펑터
],
  "다른 구조화 메커니즘 3": [
정준 구조에 대한 소개와, 정준 구조와 타입클래스의 비교는 다음에서 찾을 수 있습니다.
],
  // 전문가의 조언
  "전문가의 조언 1": [
이 장을 준비하면서 우리는 `coq-club` 메일링 리스트 사람들에게, 타입클래스 때문에 생기는 혼란을 예방하고 디버깅하는 최고의 요령과, 타입클래스와 모듈이나 정준 구조 같은 다른 대규모 구조화 메커니즘 사이에서 고르는 모범 사례를 물었습니다. 고맙게도 여러 답장을 받았는데, 언젠가는 이를 소화해서 앞의 내용에 녹여 넣어야 할 것입니다. 지금은 사실상 게시된 그대로(읽기 쉽도록 약간만 다듬어서) 여기에 기록해 둡니다.
],
  // Matthieu Sozeau
  // John Wiegley
  "John Wiegley 1": [
저를 늘 괴롭히는 것 하나는 겹치는 인스턴스를 Rocq의 아무런 경고 없이 쉽게 작성할 수 있다는 점입니다(해소가 언제나 인스턴스 하나만 고르도록 보장하는 Haskell과는 다릅니다). 그래서 저는 자주
],
  "John Wiegley 2": ```coq
Typeclasses eauto := debug.
```,
  "John Wiegley 3": [
를 쓰고 \*coq\* 버퍼로 넘어가서 어느 조회가 제가 기대한 인스턴스로 해소되지 않았는지 확인해야 합니다. 이 문제는 보통 다음 두 가지 중 하나로 고칩니다.
],
  "John Wiegley 4": [
예를 들어 펑터를 쓰는 함수를 작성하면서 펑터를 언급하는 것을 깜빡했다고 합시다.
],
  "John Wiegley 5": ```coq
Definition foo (C D : Category) (x y : C) (f : x ~> y)
           : fobj x ~> fobj y :=
  fmap f.
```,
  "John Wiegley 6": [
마지막으로, 타입클래스를 타입 인덱스가 아니라 레코드 멤버로 참조할 때 생기는 악명 높은 "다이아몬드 문제"가 있습니다.
],
  "Foo": ```coq
Class Foo := {
  method : Type → Type
}.

Class Bar := {
  bar_is_foo :> Foo
}.

Class Baz := {
  baz_is_foo :> Foo
}.

Class Oops := {
  oops_is_bar :> Bar
  oops_is_baz :> Baz
}.
```,
  "John Wiegley 7": [
`Oops`는 `Foos` 두 개를 참조하는데, 둘이 언제 같은 `Foo`인지 알려면 명시적인 증거가 필요합니다. 저는 인덱스를 써서 이 문제를 피해 갑니다.
],
  "Bar": ```coq
Class Foo := {
  method : Type → Type
}.

Class Bar (F : Foo) := {
}.

Class Baz (F : Foo) := {
}.

Class Oops (F : Foo) := {
  oops_is_bar :> Bar F
  oops_is_baz :> Baz F
}.
```,
  "John Wiegley 8": [
여기서 초심자가 걸려 넘어지기 쉬운 주된 함정은, 지금 마주한 것이 다이아몬드 문제라는 것이 전혀 분명하지 않다는 점입니다. 이 문제가 터질 때 매개변수들은 숨은 인덱스여서, 결국 다음과 같은 목표를 얻게 됩니다.
],
  "John Wiegley 9": ```coq
A, B : Type
F : Foo
O : Oops
H : @method (@bar_is_foo (@oops_is_bar O)) A = @method F B
--------------------
@method F A = @method F B
```,
  "John Wiegley 10": [
여기서는 H를 단순화하지 않고서는 apply할 수 없습니다. 하지만 처음에 보이는 것은 다음과 같습니다.
],
  "John Wiegley 11": ```coq
A, B : Type
F : Foo
O : Oops
H : method A = method B
--------------------
method A = method B
```,
  // Michael Soegtrop
  // Abhishek Anand
  // 더 읽을거리
  "더 읽을거리 1": [
이 길잡이의 출처:
],
  "더 읽을거리 2": ```coq
(* 2026-08-24 10:31 *)
```,
)

#typeclasses(..side(ids, parts))

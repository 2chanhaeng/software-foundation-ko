import VersoManual
import SFVerso
import QC.Typeclasses.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Typeclasses: Rocq 타입클래스 길잡이" =>
%%%
tag := "Typeclasses"
file := "Typeclasses"
number := false
%%%

실제 프로그래밍에서는 여러 종류의 자료 구조를 문자열로 바꿔야 할 때가 많습니다. 화면에 출력하거나, 파일에 쓰거나, 네트워크로 보내려고 마샬링하거나, 그 밖의 무엇을 하든 말입니다. 이는 기본 타입마다 문자열 변환기를 작성하고

* `showBool` `:` `bool` `→` `string`

* `showNat` `:` `nat` `→` `string`

* 등등,

여기에 더해 `list`나 쌍 같은 구조화된 타입을 위한 조합자를 작성해서 해결할 수 있습니다.

* `showList` `:` `{A` `:` `Type}` `(A` `→` `string)` `→` `(list` `A)` `→` `string`

* `showPair` `:` `{A` `B` `:` `Type}` `(A` `→` `string)` `→` `(B` `→` `string)` `→` `A` `×` `B` `→` `string`

이 조합자들은 원소 타입의 문자열 변환기를 인자로 받습니다. 이렇게 해 두면 더 복잡한 구조화된 타입의 문자열 변환기도 이 조각들을 조립해서 만들 수 있습니다.

* `showListOfPairsOfNats` `=` `showList` `(showPair` `showNat` `showNat)`

이 관용 표현으로도 일은 해낼 수 있지만, 적어도 두 가지 면에서 좀 투박하게 느껴집니다. 첫째, 이 문자열 변환기들에 일일이 이름을 붙여야 합니다(그리고 나중에 그 이름을 기억해야 합니다!). 하지만 사실 이름은 관련된 타입에서 일정한 방식으로 그냥 생성해 낼 수 있을 것 같습니다. 게다가 `showListOfPairsOfNats` 같은 변환기의 정의는 언제나 그 타입과 소수의 기본 변환기 및 변환기 조합자들로부터 상당히 기계적인 방식으로 유도됩니다.

Haskell 설계자들은 이 투박함을 _타입클래스(typeclass)_로 해결했습니다. 타입클래스는 타입 검사기가 "타입 주도(type-driven)" 함수를 자동으로 구성하도록 지시하는 메커니즘입니다 {anchorRef "Bib-Wadler-and_Blott_1989"}[\[Wadler and Blott 1989\]]. (타입클래스에 아직 익숙하지 않은 독자라면 유의하세요. 이 낱말이 객체 지향 프로그래밍의 "클래스"와 비슷하게 들리기는 하지만, 겉보기의 이 연관성은 오히려 오해를 부르기 쉽습니다. 실제로는 Java 같은 언어의 _인터페이스_에 빗대는 편이 더 낫습니다. 하지만 무엇보다 좋은 것은 객체 지향에 대한 선입견을 내려놓고 빈 마음으로 타입클래스에 다가가 보는 것입니다!)

다른 많은 현대 언어 설계도 Haskell의 뒤를 따랐고, Rocq도 예외는 아닙니다. 하지만 Rocq의 타입 시스템은 Haskell보다 훨씬 풍부하고, Rocq에서 타입클래스는 프로그램뿐 아니라 증명까지 자동으로 구성하는 데 쓰이기 때문에, Rocq의 타입클래스는 훨씬 덜 "투명"합니다. 타입클래스를 효과적으로 쓰려면 그것이 어떻게 구현되어 있는지를 꽤 자세히 이해해야 합니다. Rocq 타입클래스는 강력한 공구입니다. 제대로 쓰면 복잡한 개발을 훨씬 우아하고 다루기 쉽게 만들어 주지만, 일이 틀어지면 엄청난 골칫거리가 될 수도 있습니다!

이 길잡이에서는 Rocq 타입클래스의 핵심 기능을 소개하고, 그것이 어떻게 구현되어 있는지 설명하며, Rocq 표준 라이브러리와 기여된 다른 라이브러리에서 찾을 수 있는 유용한 타입클래스 몇 가지를 살펴보고, 타입클래스를 실제로 쓸 때 도움이 되는 조언을 모아 둡니다.

# 기초
%%%
tag := "Typeclasses-lab9"
file := "Basics"
number := false
%%%

## 클래스와 인스턴스
%%%
tag := "Typeclasses-lab10"
number := false
%%%

여러 종류의 데이터를 문자열로 바꾸는 일을 자동화하기 위해, 먼저 `Show`라는 타입클래스를 정의합니다.

```coq (links := 1)
Class Show A : Type :=
  {
    show : A → string
  }.
```

`Show` 타입클래스는 값을 문자열로 바꿀 수 있는 타입들, 즉 `A` `→` `string` 타입의 함수 `show`를 정의할 수 있는 타입 `A`들을 "분류"하는 것으로 생각할 수 있습니다.

`bool`이 그런 타입이라는 것은, 이 함수를 증인으로 제시하는 `Instance` 선언을 작성해서 밝힐 수 있습니다.

```coq (links := 2)
#[export] Instance showBool : Show bool :=
  {
    show := fun b:bool ⇒ if b then "true" else "false"
  }.
```

여기서 `export` 지시어는 이 모듈을 불러올 때마다 이 인스턴스를 내보내라고 Rocq에게 지시합니다. 다른 선택지로는 `local`(인스턴스를 절대 내보내지 않음)과 `global`(언제나 내보냄)이 있습니다.

```coq (links := 3)
Compute (show true).
```

다른 타입에도 마찬가지로 `Show` 인스턴스를 갖출 수 있습니다. 물론 우리가 새로 정의하는 타입도 포함해서 말입니다.

```coq (links := 4)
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
```

`show` 함수는 _오버로딩되었다(overloaded)_고 말하기도 합니다. 여러 타입의 인자에 적용할 수 있고, 인자의 타입에 따라 동작이 근본적으로 다를 수도 있기 때문입니다.

자연수를 문자열로 바꾸는 것도 개념적으로는 비슷하지만, 프로그래밍이 조금 필요합니다.

```coq (links := 5)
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
```

### 연습문제: 별 1개, 표준 (showNatBool)
%%%
tag := "Typeclasses-lab11"
number := false
%%%

자연수와 불리언의 쌍을 위한 `Show` 인스턴스를 작성하세요.

```coq
(* 여기를 채우세요 *)
☐
```

다음으로, 오버로딩된 함수 `show`를 쓰는 함수를 이렇게 정의할 수 있습니다.

```coq (links := 6)
Definition showOne {A : Type} `{Show A} (a : A) : string :=
  "The value is " ++ show a.

Compute (showOne true).
Compute (showOne 42).
```

매개변수 `` `{Show `` `A}`는 _클래스 제약(class constraint)_입니다. 이는 함수 `showOne`이 `Show` 클래스에 속하는 타입 `A`에만 적용될 것임을 나타냅니다.

구체적으로 말하면, 이 제약은 `A`가 `Show`의 인스턴스라는 _증거_를 제공하는, `showOne`의 추가 매개변수로 생각해야 합니다. 즉 이것은 본질적으로 `A`를 위한 `show` 함수일 뿐이며, 식 `show` `a`가 이를 암묵적으로 호출합니다.

더 흥미로운 점은, 함수 하나에 클래스 제약이 여러 개 붙을 수도 있다는 것입니다.

```coq (links := 7)
Definition showTwo {A B : Type}
           `{Show A} `{Show B} (a : A) (b : B) : string :=
  "First is " ++ show a ++ " and second is " ++ show b.

Compute (showTwo true 42).
Compute (showTwo Red Green).
```

`showTwo`의 본문에서는 각 `show` 사용 위치마다 인자의 타입에 따라, 암묵적으로 제공된 show 함수(`A`용 또는 `B`용) 중 어느 것이 호출될지가 결정됩니다.

### 연습문제: 별 1개, 표준 (missingConstraint)
%%%
tag := "Typeclasses-lab12"
number := false
%%%

`showOne`이나 `showTwo`의 정의에서 클래스 제약을 빼먹으면 어떻게 될까요? 제약을 지워 보고 무슨 일이 일어나는지 확인해 보세요. ☐

물론 흥미로운 타입클래스가 `Show`만 있는 것은 아닙니다. `show` 같은 제네릭 함수에 주어지는 인자의 타입에 따라 특정 함수를 고를(그리고 구성할) 수 있으면 유용한 상황은 이 밖에도 많습니다. 또 하나의 전형적인 예가 동등성 검사기입니다.

타입클래스의 또 다른 기본 예를 들어 보겠습니다. (불리언) 동등성 검사를 갖춘 타입을 나타내는 클래스 `Eq`입니다.

```coq (links := 8)
Class Eq A :=
  {
    eqb: A → A → bool;
  }.

Notation "x =? y" := (eqb x y) (at level 70).
```

그리고 기본적인 인스턴스 몇 개는 다음과 같습니다.

```coq (links := 9)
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
```

여기서 생길 수 있는 혼란 하나를 짚고 넘어가야겠습니다. Rocq의 _명제적_ 동등성(`x` `=` `y`)은 완전히 제네릭한데, 왜 굳이 불리언 동등성을 위한 타입클래스를 정의해야 할까요? 답은 이렇습니다. 두 값 `x`와 `y`가 같다고 _주장_하는 것은 그 타입이 무엇이든 말이 되지만, 임의의 타입에 대해 결정 가능한 동등성 _검사기_를 작성하는 것은 불가능합니다. 특히 `nat→nat` 같은 타입에서의 동등성은 결정 불가능합니다.

### 연습문제: 별 3개, 표준, 선택 (boolArrowBool)
%%%
tag := "Typeclasses-lab13"
number := false
%%%

`bool→bool`처럼 동등성 검사가 완벽하게 말이 되는 함수 타입도 있습니다. 이 타입을 위한 `Eq` 인스턴스를 작성하세요.

```coq
(* 여기를 채우세요 *)
☐
```

## 매개변수화된 인스턴스: 기존 타입클래스에서 새 타입클래스로
%%%
tag := "Typeclasses-lab14"
number := false
%%%

쌍을 위한 `Show` 인스턴스는 어떨까요?

쌍은 어떤 타입들로도 만들 수 있으므로, `Show` 인스턴스를 두 타입으로 매개변수화해야 합니다. 게다가 두 타입이 모두 `Show`의 인스턴스가 되도록 제약을 걸어야 합니다.

```coq (links := 10)
#[export] Instance showPair {A B : Type} `{Show A} `{Show B} : Show (A × B) :=
  {
    show p :=
      let (a,b) := p in
        "(" ++ show a ++ "," ++  show b ++ ")"
  }.

Compute (show (true,42)).
```

마찬가지로, 쌍을 위한 `Eq` 인스턴스는 이렇고...

```coq (links := 11)
#[export] Instance eqPair {A B : Type} `{Eq A} `{Eq B} : Eq (A × B) :=
  {
    eqb p₁ p₂ :=
      let (p1a,p1b) := p₁ in
      let (p2a,p2b) := p₂ in
      andb (p1a =? p2a) (p1b =? p2b)
  }.
```

...리스트를 위한 `Show`는 이렇습니다.

```coq (links := 12)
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
```

### 연습문제: 별 3개, 표준 (eqEx)
%%%
tag := "Typeclasses-lab15"
number := false
%%%

리스트를 위한 `Eq` 인스턴스와, `option` 타입 생성자를 위한 `Show` 및 `Eq` 인스턴스를 작성하세요.

```coq
(* 여기를 채우세요 *)
☐
```

### 연습문제: 별 3개, 표준, 선택 (boolArrowA)
%%%
tag := "Typeclasses-lab16"
number := false
%%%

`boolArrowBool` 연습문제의 해답을 일반화하여, `A` 자체가 `Eq` 타입일 때 `bool→A` 꼴의 모든 타입에 대한 동등성 인스턴스를 만드세요. 그것이 `bool→bool→nat`에 대해 동작함을 보이세요.

```coq
(* 여기를 채우세요 *)
☐
```

## 클래스 계층
%%%
tag := "Typeclasses-lab17"
number := false
%%%

타입클래스를 계층으로 구성하고 싶을 때가 많습니다. 예를 들어 동등성과 작거나 같음 비교 연산자를 모두 지원하는 "순서 있는 타입"을 위한 타입클래스 `Ord`를 원할 수 있습니다.

가능은 하지만 나쁜 방법 하나는 연관 함수 두 개를 가진 새 클래스를 정의하는 것입니다.

```coq (links := 13)
Class OrdBad A :=
  {
    eqbad : A → A → bool;
    lebad : A → A → bool
  }.
```

이것이 나쁜 이유는, 순서 있는 값들의 동등성을 검사하려면 이제 새로운 동등성 연산자(`eqbad`)를 써야 하기 때문입니다.

```coq (links := 14)
Definition lt {A: Type} `{Eq A} `{OrdBad A} (x y : A) : bool :=
  andb (lebad x y) (negb (eqbad x y)).
```

훨씬 나은 방법은 `Ord`의 정의를 `Eq` 클래스 제약으로 매개변수화하는 것입니다.

```coq (links := 15)
Class Ord A `{Eq A} : Type :=
  {
    le : A → A → bool
  }.

Notation "x <=? y" := (le x y) (at level 70).

Check Ord.
```

(기존 클래스 `Eq`를 `Ord`의 "슈퍼클래스"라고 부르기도 하지만, 이번에도 이 용어는 혼란을 줄 수 있습니다. 객체 지향 프로그래밍에 빗대어 생각하지 않도록 해 보세요!)

`Ord`의 인스턴스를 정의할 때는 `le` 연산만 구현하면 됩니다.

```coq (links := 16)
#[export] Instance natOrd : Ord nat :=
  {
    le := Nat.leb
  }.
```

이제 `Ord`의 인스턴스로 인스턴스화될 함수에는 클래스 제약이 두 개 붙습니다. 하나는 연관된 `eqb` 연산이 있음을 보여 주는 증인이고, 다른 하나는 `le`를 위한 것입니다.

```coq (links := 17)
Definition max {A: Type} `{Eq A} `{Ord A} (x y : A) : A :=
  if le x y then y else x.
```

### 연습문제: 별 1개, 표준 (missingConstraintAgain)
%%%
tag := "Typeclasses-lab18"
number := false
%%%

`max`의 정의에서 `Ord` 클래스 제약을 빼면 Rocq는 뭐라고 할까요? `Eq` 클래스 제약을 빼면요? ☐

### 연습문제: 별 3개, 표준 (ordMisc)
%%%
tag := "Typeclasses-lab19"
number := false
%%%

옵션과 쌍을 위한 `Ord` 인스턴스를 정의하세요.

```coq
(* 여기를 채우세요 *)
☐
```

### 연습문제: 별 3개, 표준 (ordList)
%%%
tag := "Typeclasses-lab20"
number := false
%%%

조금 더 연습해 보려면, 리스트를 위한 `Ord` 인스턴스를 정의하세요.

```coq
(* 여기를 채우세요 *)
☐
```

# 동작 원리
%%%
tag := "Typeclasses-lab21"
file := "How-It-Works"
number := false
%%%

Rocq의 타입클래스는 강력한 도구이지만, Rocq 논리의 표현력 때문에 Haskell의 "겹치는 인스턴스(overlapping instances)" 탐지기 같은 온전성 검사를 구현하기가 어렵습니다.

그래서 Rocq의 타입클래스를 효과적으로 쓰려면, 그리고 일이 잘 안 될 때 무엇이 잘못되었는지 알아내려면, 그 밑에 깔린 메커니즘을 명확히 이해해야 합니다.

## 암묵적 일반화
%%%
tag := "Typeclasses-lab22"
number := false
%%%

가장 먼저 이해해야 할 것은 클래스, 인스턴스, 그리고 타입클래스를 쓰는 함수의 선언에서 "역따옴표(backtick)" 표기법이 정확히 무엇을 뜻하는가입니다. 이것은 사실 _암묵적 일반화(implicit generalization)_라는 상당히 범용적인 메커니즘으로, 타입클래스를 지원하려고 Rocq에 추가되었지만 다른 곳에서도 요긴하게 쓸 수 있습니다.

기본 아이디어는, `` ` ``로 표시된 바인딩 안에 언급된 속박되지 않은 변수들이 그 바인딩 앞에서 자동으로 속박된다는 것입니다.

특정 변수, 예를 들어 `A`에 대해 이 동작을 켜려면, 먼저 `A`를 암묵적으로 일반화 가능하다고 선언합니다.

```coq
Generalizable Variables A.
```

기본적으로 Rocq는 이렇게 선언된 변수만 암묵적으로 일반화합니다. 오타가 났을 때 영문 모를 동작이 일어나지 않게 하기 위해서입니다. `Generalize` `Variables` `All` 명령도 있지만, 아마 쓰지 않는 게 좋을 겁니다!

이제 예를 들어, `showOne` 함수의 선언에서 맨 앞의 `A` 바인딩을 생략해 선언을 짧게 할 수 있습니다.

```coq (links := 18)
Definition showOne1 `{Show A} (a : A) : string :=
  "The value is " ++ show a.
```

Rocq는 `` `{...} `` 안에 나타난 `A`가 속박되지 않았음을 알아채고, 앞에서 우리가 명시적으로 썼던 바인딩을 자동으로 삽입합니다.

```coq
Print showOne1.
(* ==>
    showOne1 =
      fun (A : Type) (H : Show A) (a : A) => "The value is " ++ show a
           : forall A : Type, Show A -> A -> string

    Arguments A, H are implicit and maximally inserted
*)
```

마지막 줄의 "implicit and maximally generalized"라는 표시는 자동으로 삽입된 바인딩이 `(...)`가 아니라 `{...}`로 쓴 것처럼 취급된다는 뜻입니다. "implicit" 부분은 타입 인자 `A`와 `Show` 증인 `H`를 보통 암묵적으로 남겨 둔다는 뜻입니다. 즉 `showOne1`을 쓸 때마다 Rocq가 단일화 변수 두 개를 처음 두 인자로 자동 삽입합니다. 이 자동 삽입은 `@`를 써서 끌 수 있으므로, `showOne1`만 단독으로 쓰면 `@showOne1` `_` `_`와 같은 뜻이 됩니다. "maximally inserted" 부분은 뒤따르는 명시적 인자가 없을 때에도 이 인자들을 자동으로 삽입해야 한다는 뜻입니다.

사실 `` `{Show `` `A}` 꼴에도 암묵적 일반화가 조금 숨어 있습니다. 바로 `Show` 제약 자체의 속박된 이름입니다. 클래스 제약을 이렇게 더 명시적으로 쓴 것을 가끔 보게 될 텐데...

```coq (links := 19)
Definition showOne2 `{_ : Show A} (a : A) : string :=
  "The value is " ++ show a.
```

... 심지어 이렇게 쓰기도 합니다.

```coq (links := 20)
Definition showOne3 `{H : Show A} (a : A) : string :=
  "The value is " ++ show a.
```

뒤의 형태는 본문에서 `Show` `A`에 대해 제공된 증거를 명시적으로 가리킬 때 쓸 수 있는 이름을 준다는 장점이 있습니다. 일이 복잡해져서 무슨 일이 일어나는지 더 잘 이해하고 통제하기 위해 코드를 더 명시적으로 만들고 싶을 때 유용할 수 있습니다.

사실 한 걸음 더 나아가 뜻을 바꾸지 않고 `A`를 아예 생략할 수도 있습니다(물론 이번에도 도움이 되기보다는 더 헷갈릴 수 있습니다).

```coq (links := 21)
Definition showOne4 `{Show} a : string :=
  "The value is " ++ show a.
```

평소에는 암묵적인 인자들까지 출력하라고 Rocq에게 시키면, 이 정의들이 내부적으로는 모두 정확히 같다는 것을 볼 수 있습니다.

```coq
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
```

지금까지 본 예들은 암묵적 일반화가 어떻게 동작하는지 보여 주지만, 이것이 Rocq에 이렇게 화려한 메커니즘을 추가하는 수고를 감수할 만큼 타자를 충분히 줄여 준다는 데에는 아직 수긍이 가지 않을 수도 있습니다. 클래스가 계층으로 구성될 때 비로소 더 설득력이 생깁니다. 예를 들어 다음은 `max` 함수의 또 다른 정의입니다.

```coq (links := 22)
Definition max1 `{Ord A} (x y : A) :=
  if le x y then y else x.
```

`max1`을 아주 자세히 출력해 보면, `` `{Ord `` `A}` 둘레의 암묵적 일반화 때문에 Rocq가 `A`에 대한 바인딩뿐 아니라 `H`에 대한 바인딩까지 채워 넣었음을 볼 수 있습니다. Rocq는 `H`가 `Ord`의 두 번째 인자로 나타나므로 `Eq` `A` 타입이어야 함을 알 수 있습니다. (그리고 여기서 `Ord`는 왜 우리가 쓴 인자 `A` 하나가 아니라 두 인자에 적용되어 있을까요? `Ord`의 인자들이 최대로 삽입되기(maximally inserted) 때문입니다!)

```coq (links := 23)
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
```

빠짐없이 다루기 위해, 암묵적 일반화에 대해 마지막으로 몇 가지만 짚어 두겠습니다. 첫째, 타입클래스가 전혀 관련되지 않은 상황에서도 쓸 수 있습니다. 예를 들어, 자유 변수는 암묵적으로 양화된다는 흔한 비형식적 관례를 따라, 자유 변수를 언급하는 양화된 명제를 쓰는 데 이것을 사용할 수 있습니다.

```coq (links := 24)
Generalizable Variables x y.

Lemma commutativity_property : `{x + y = y + x}.
Proof. intros. lia. Qed.

Check commutativity_property.
```

앞의 예들은 모두 암묵적 일반화가 forall 바인더를 채우는 데 쓰이는 경우였습니다. 말이 되는 경우라면 `fun` 바인더도 만들어 냅니다.

```coq (links := 25)
Definition implicit_fun := `{x + y}.
```

하지만 이런 식으로 함수를 정의하는 것은 그리 자연스럽지 않습니다. 특히 인자가 모두 암묵적이고 최대로 삽입되므로(정의를 출력해 보면 알 수 있습니다)...

```coq
Print implicit_fun.
```

... 함수를 실제로 적용하려면 @를 써야 합니다.

```coq (links := 26)
(* Compute (implicit_fun 2 3). *)
(* ==>
    Error: Illegal application (Non-functional construction):
    The expression "implicit_fun" of type "nat"
    cannot be applied to the term
     "2" : "nat"
*)

Compute (@implicit_fun 2 3).
```

중괄호 대신 괄호를 써서 `` `(...) ``라고 쓰면, Rocq는 같은 암묵적 일반화 단계를 수행하지만 삽입된 바인더 자체를 암묵적이라고 표시하지는 _않습니다_.

```coq (links := 27)
Definition implicit_fun1 := `(x + y).
Print implicit_fun1.
Compute (implicit_fun1 2 3).
```

## 레코드는 곱이다
%%%
tag := "Typeclasses-lab23"
number := false
%%%

레코드가 Rocq의 핵심에 속하지는 않지만, Rocq는 레코드를 정의하고 사용하기 위한 간단한 문법적 설탕을 제공합니다.

레코드 타입은 사용하기 전에 선언해야 합니다. 예를 들면 다음과 같습니다.

```coq (links := 28)
Record Point :=
  Build_Point
    {
      px : nat;
      py : nat
    }.
```

내부적으로 이 선언은 문법적 설탕을 걷어 내면 대략 다음과 같은, 생성자가 하나뿐인 귀납 타입이 됩니다.

```coq
Inductive Point : Set :=
  | Build_Point : nat → nat → Point.
```

원한다면 `Build_Point` 생성자를 직접 적용해서 이 타입의 원소를 만들 수 있습니다.

```coq (links := 29)
Check (Build_Point 2 4).
```

아니면 더 익숙한 레코드 구문을 쓸 수도 있습니다. 이 구문에서는 필드에 이름을 붙이고 아무 순서로나 쓸 수 있습니다.

```coq (links := 30)
Check {| px := 2; py := 4 |}.
Check {| py := 4; px := 2 |}.
```

흔히 쓰는 "점 표기법"으로 레코드의 필드에 접근할 수도 있습니다(구체 구문이 약간 투박하긴 합니다).

```coq (links := 31)
Definition r : Point := {| px := 2; py := 4 |}.

Compute (r.(px) + r.(py)).
```

레코드 선언도 매개변수화할 수 있습니다.

```coq (links := 32)
Record LabeledPoint (A : Type) :=
  Build_LabeledPoint
    {
      lx    : nat;
      ly    : nat;
      label : A
    }.
```

(필드 이름은 서로 달라야 한다는 점에 유의하세요. 어떤 필드 이름이든 단 하나의 레코드 타입에만 속할 수 있습니다. 이 덕분에 타입 추론이 아주 단순해집니다!)

```coq (links := 33)
Check {| lx:=2; ly:=4; label:="hello" |}.
(* ==>
     {| lx := 2; ly := 4; label := "hello" |}
        : LabeledPoint string
*)
```

### 연습문제: 별 1개, 표준 (rcdParens)
%%%
tag := "Typeclasses-lab24"
number := false
%%%

`LabeledPoint`의 정의에서 매개변수 `A`가 중괄호가 아니라 괄호로 속박되어 있다는 점에 주목하세요. 왜 이것이 더 나은 선택일까요? ☐

## 타입클래스는 레코드다
%%%
tag := "Typeclasses-lab25"
number := false
%%%

그리고 타입클래스와 인스턴스도 기본적으로는 레코드 타입과 레코드 값을 위한 문법적 설탕일 뿐입니다(아래에서 설명하듯, 타입 검사 중에 증명 탐색을 이용해 적절한 인스턴스를 채워 넣는 약간의 마법이 더해지긴 합니다).

내부적으로 타입클래스 선언은 매개변수화된 `Record` 선언으로 정교화(elaboration)됩니다.

```coq
Set Printing All.
Print Show.
(* ==>
    Record Show (A : Type) : Type :=
      Build_Show
        { show : A -> string }
*)
Unset Printing All.
```

(`Print` 명령을 직접 실행해 보면 `Show`가 실제로는 `Variant`로 표시되는 것을 볼 수 있습니다. 이것은 필드가 하나인 레코드를 가리키는 Rocq의 용어입니다.)

마찬가지로, `Instance` 선언은 레코드 값이 됩니다.

```coq
Print showNat.
(* ==>
    showNat = {| show := string_of_nat |}
       : Show nat
*)
```

레코드 값의 구문은 `Instance` 선언과 약간 다르다는 점에 유의하세요. 레코드 값은 중괄호와 세로 막대를 합친 구분자로 쓰는 반면, 여기서 `Instance` 선언은 중괄호만으로 씁니다. (정확히 말하면 `Instance` 선언에는 두 형태의 괄호가 모두 허용되고 대부분의 상황에서는 어느 쪽이든 동작합니다. 하지만 맨 중괄호를 쓸 때 타입 추론이 조금 더 잘 되는 경우가 가끔 있습니다.)

마찬가지로, `show` 같은 오버로딩된 함수는 사실 레코드 사영일 뿐이고, 레코드 사영은 다시 생성자가 하나인 `Inductive` 타입에서 특정 인자를 골라내는 함수일 뿐입니다.

```coq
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
```

## 인스턴스 추론
%%%
tag := "Typeclasses-lab26"
number := false
%%%

지금까지 본 메커니즘은 모두 꽤 단순한 문법적 설탕과 바인딩 손질에 불과했습니다. 타입클래스의 진짜 "비법 소스"는 타입 검사 중에 적절한 인스턴스가 자동으로 추론되는(그리고/또는 구성되는!) 방식에 있습니다.

예를 들어 `show` `42`라고 쓰면, 실제로 얻는 것은 `@show` `nat` `showNat` `42`입니다.

```coq (links := 34)
Definition eg₄₂ := show 42.

Set Printing Implicit.
Print eg₄₂.
Unset Printing Implicit.
```

어떻게 이렇게 될까요?

먼저, `show`의 인자들은 암묵적이라고 표시되어 있으므로, 우리가 입력한 것은 자동으로 `@show` `_` `_` `42`로 확장됩니다. 첫 번째 `_`는 당연히 `nat`으로 바뀌어야 합니다. 그럼 두 번째는요?

Rocq는 일반적인 타입 추론으로, 식 전체의 타입이 올바르려면 `@show`의 두 번째 인자가 `Show` `nat` 타입의 값이어야 한다는 것을 압니다. Rocq는 `typeclass_instances`라는 "힌트 데이터베이스"를 참조하는 `eauto` 증명 탐색 절차의 변형을 이용해 그런 값을 찾거나 구성하려고 시도합니다.

### 연습문제: 별 1개, 표준 (HintDb)
%%%
tag := "Typeclasses-lab27"
number := false
%%%

다음 명령의 주석을 풀고 실행해 보세요. 출력에서 "For Show"를 찾아 `showNat`과 `showPair`에 대한 항목을 살펴보세요.

```coq
(* Print HintDb typeclass_instances. *)
☐
```

`Set` `Typeclasses` `Debug` 명령을 내리면 인스턴스 추론 과정에서 무슨 일이 일어나는지 볼 수 있습니다.

```coq (links := 35)
Set Typeclasses Debug.
Check (show 42).
(* ==>
     Debug: 1: looking for (Show nat) without backtracking
     Debug: 1.1: exact showNat on (Show nat), 0 subgoal(s)
*)
```

이 간단한 예에서는 `showNat`이 힌트 데이터베이스에 있었기 때문에 증명 탐색이 곧바로 성공했습니다. 더 흥미로운 경우에는 증명 탐색이 힌트 데이터베이스의 함수와 상수를 모두 이용해 적절한 타입의 _식_을 조립해 내야 합니다. (이는 환경에 있는 정리들을 조합해 복합적인 증명을 자동으로 조립하는 택틱으로 증명 탐색을 쓸 때 일어나는 일과 아주 비슷합니다.)

```coq (links := 36)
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
```

두 번째 줄에서 탐색 절차는 `showPair`를 적용해 보기로 하고, 그 결과 (약간의 단일화를 거쳐) `Show` `Nat`의 인스턴스와 `Show` `Bool`의 인스턴스를 찾아야 한다는 것이 나옵니다. 둘 다 앞에서처럼 곧바로 성공합니다.

요약하자면 단계는 다음과 같습니다.

```coq
show 42
   ===>   { Implicit arguments }
@show _ _ 42
   ===>   { Typing }
@show (?A : Type) (?Show0 : Show ?A) 42
   ===>   { Unification }
@show nat (?Show0 : Show nat) 42
   ===>   { Proof search for Show Nat returns showNat }
@show nat showNat 42
```

# 타입클래스와 증명
%%%
tag := "Typeclasses-lab28"
file := "Typeclasses-and-Proofs"
number := false
%%%

Rocq에서 프로그램과 증명은 근본적으로 같은 재료로 만들어지므로, 타입클래스의 메커니즘은 클래스가 데이터와 함수뿐 아니라 증명까지 담고 있는 상황으로 자연스럽게 확장됩니다.

이것은 큰 주제라서 기초 길잡이에서 다루기에는 너무 크지만, 몇 가지만 빠르게 살펴봅시다.

## 명제인 타입클래스 멤버
%%%
tag := "Typeclasses-lab29"
number := false
%%%

`Eq` 타입클래스는 어떤 타입의 두 원소가 같은지 검사하는 오버로딩된 함수 하나를 정의합니다. 이것을 확장하여, 주어진 동등성 검사기가 올바르다는 증명, 즉 검사기가 `true`를 반환할 때마다 두 값이 명제적 의미에서도 실제로 같다는(그리고 그 역도 성립한다는) 증명까지 갖춘 서브클래스를 만들 수 있습니다.

```coq (links := 37)
Class EqDec (A : Type) {H : Eq A} :=
  {
    eqb_eq : ∀ x y, x =? y = true ↔ x = y
  }.
```

이제 `EqDec`의 인스턴스를 만들려면 적절한 증명을 제공해야 합니다.

```coq (links := 38)
#[export] Instance eqdecNat : EqDec nat :=
  {
    eqb_eq := Nat.eqb_eq
  }.
```

마침 환경에 적절한 증명이 없다면 그냥 생략해도 됩니다. 그러면 Rocq가 증명 모드에 들어가서, 택틱을 써서 각 필드의 원소를 구성하라고 사용자에게 요청합니다.

```coq (links := 39)
#[export] Instance eqdecBool' : EqDec bool.
Proof.
  constructor.
  intros x y. destruct x; destruct y; simpl; unfold iff; auto.
Defined.
```

명제인 멤버를 가진 타입클래스가 있으면, 그 타입클래스와 관련된 것을 증명할 때 이 멤버들을 쓸 수 있습니다.

예를 들어 다음은 `EqDec` 클래스에 속한 임의의 값에 대해 성립하는 성질을 증명하는, 짧은 (그리고 다소 억지스러운) 예입니다...

```coq (links := 40)
Lemma eqb_fact `{EqDec A} : ∀ (x y z : A),
  x =? y = true → y =? z = true → x = z.
Proof.
  intros x y z Exy Eyz.
  rewrite eqb_eq in Exy.
  rewrite eqb_eq in Eyz.
  subst. reflexivity. Qed.
```

Rocq에서 대규모 증명을 뒷받침하는 데 타입클래스를 어떻게 쓸 수 있는지(그리고 어떻게 쓰면 안 되는지)에 대해서는 할 이야기가 훨씬 더 많습니다. 아래의 추천 읽을거리를 참고하세요.

## 하위 구조
%%%
tag := "Typeclasses-lab30"
number := false
%%%

당연히 타입클래스 인스턴스를 다른 타입클래스의 멤버로 둘 수도 있습니다. 이것을 _하위 구조(substructure)_라고 부릅니다. 다음은 Rocq Reference Manual에서 가져와 고친 예입니다.

```coq (links := 41)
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
```

`:>` 구문은 각 `PreOrder`를 `Reflexive`이면서 `Transitive`인 관계로 볼 수 있다는 뜻입니다. 따라서 반사적 관계가 필요할 때면 언제든 원순서를 대신 쓸 수 있습니다.

```coq (links := 42)
Lemma trans3_pre : ∀ `{PreOrder A R},
    `{R x y → R y z → R z w → R x w}.
Proof. intros. eapply trans3; eassumption. Defined.
```

# 유용한 타입클래스 몇 가지
%%%
tag := "Typeclasses-lab31"
file := "Some-Useful-Typeclasses"
number := false
%%%

## `Dec`
%%%
tag := "Typeclasses-lab32"
number := false
%%%

`ssreflect` 라이브러리는 명제 `P`가 결정 가능하다는 것의 뜻을 다음과 같이 정의합니다...

```coq (links := 43)
Require Import ssreflect ssrbool.

Print decidable.
(* ==>
     decidable = fun P : Prop => {P} + {~ P}
*)
```

... 여기서 `{P}` `+` `{~` `P}`는 `P`와 `¬P`의 "정보를 담은 논리합(informative disjunction)"입니다.

이것을 "결정 가능한 명제"의 타입클래스로 감싸기는 쉽습니다.

```coq (links := 44)
Class Dec (P : Prop) : Type :=
  {
    dec : decidable P
  }.
```

이제 여러 형태의 명제가 결정 가능하다는 정보를 담은 인스턴스를 만들 수 있습니다. 예를 들어 `x`와 `y`가 `EqDec` 인스턴스를 가진 타입에 속한다면, (특정한 `x`와 `y`에 대해) 명제 `x` `=` `y`는 결정 가능합니다.

```coq (links := 45)
#[export] Instance EqDec__Dec {A} `{H : EqDec A} (x y : A) : Dec (x = y).
Proof.
  constructor.
  unfold decidable.
  destruct (x =? y) eqn:E.
  - left. rewrite <- eqb_eq. assumption.
  - right. intros C. rewrite <- eqb_eq in C. rewrite E in C. inversion C.
Defined.
```

마찬가지로, 논리곱 같은 논리 연산자를 거쳐 결정 가능성을 끌어올릴 수 있습니다.

```coq (links := 46)
#[export] Instance Dec_conj {P Q} {H : Dec P} {I : Dec Q} : Dec (P ∧ Q).
Proof.
  constructor. unfold decidable.
  destruct H as [D]; destruct D;
    destruct I as [D]; destruct D; auto;
      right; intro; destruct H; contradiction.
Defined.
```

### 연습문제: 별 3개, 표준 (dec\_neg\_disj)
%%%
tag := "Typeclasses-lab33"
number := false
%%%

`P`와 `Q`가 결정 가능한 명제이면 `¬P`와 `P∨Q`도 결정 가능함을 보이는 인스턴스 선언을 작성하세요.

```coq
(* 여기를 채우세요 *)
☐
```

### 연습문제: 별 4개, 표준 (Dec\_All)
%%%
tag := "Typeclasses-lab34"
number := false
%%%

다음 함수는 리스트를, 그 리스트의 모든 원소가 어떤 명제 `P`를 만족한다고 주장하는 명제로 바꿉니다.

```coq (links := 47)
Fixpoint All {T : Type} (P : T → Prop) (l : list T) : Prop :=
  match l with
  | [] ⇒ True
  | x :: l' ⇒ P x ∧ All P l'
  end.
```

모든 `a`에 대해 `P` `a`가 결정 가능하다는 가정 아래, `All` `P` `l`에 대한 `Dec`의 인스턴스를 만드세요.

```coq
(* 여기를 채우세요 *)
☐
```

이렇게 하는 이유 하나는, 결정 가능한 명제를 다루고 있다는 것을 알 때마다 불리언 세계와 명제 세계 사이를 쉽게 오갈 수 있게 해 주기 때문입니다.

특히, 결정 가능한 명제 `P`를 불리언 식으로 바꾸는 표기법 `P?`를 정의할 수 있습니다.

```coq (links := 48)
Notation "P '?'" :=
  (match (@dec P _) with
   | left _ ⇒ true
   | right _ ⇒ false
   end)
  (at level 100).
```

이제는 예를 들어 수의 동등성 검사가 `eqb`라는 이름이라는 것을 기억하지 않아도 됩니다. 이렇게 쓰는 대신...

```coq (links := 49)
Definition silly_fun1 (x y z : nat) :=
  if andb (x =? y) (andb (y =? z) (x =? z))
  then "all equal"
  else "not all equal".
```

... 그냥 이렇게 쓰면 되니까요.

```coq (links := 50)
Definition silly_fun2 (x y z : nat) :=
  if (x = y ∧ y = z ∧ x = z)?
  then "all equal"
  else "not all equal".
```

## `Monad`
%%%
tag := "Typeclasses-lab35"
number := false
%%%

Haskell에서 타입클래스가 아주 많이 쓰이는 곳 하나는 `Monad` 타입클래스이며, 특히 모나드 동작을 위한 Haskell의 "`do` 표기법"과 함께 쓰일 때 그렇습니다.

모나드는 계산이 결과와 함께 어떤 종류의 "효과(effect)"를 낸다고 볼 수 있는 폭넓은 상황에서 코드를 정리하고 간결하게 만들어 주는 매우 강력한 도구입니다. 가능한 효과의 예로는 다음과 같은 것이 있습니다.

* 입출력

* 상태 변경

* 실패

* 비결정성

* 무작위성

* 등등

웹에는 Haskell의 모나드 프로그래밍에 대한 좋은 길잡이가 많이 있습니다. 모나드를 처음 보는 독자라면 여기 나오는 예를 온전히 이해하기 위해 그중 하나를 참고하는 것이 좋겠습니다.

Rocq에서도 모나드는 많이 쓰입니다. 하지만 타입클래스가 Rocq에 비교적 최근에 추가되었다는 사실과, Rocq의 `Notation` 확장 메커니즘 덕분에 사용자가 모나드 스타일이 유용한 특정 상황에 맞춰 자기만의 `do` 표기법 변형을 정의할 수 있다는 사실이 겹쳐서, 모나드 정의가 우후죽순처럼 늘어났습니다. 오래된 프로젝트들은 대부분 자체 모나드와 모나드 표기법을 그냥 정의해 쓰고(타입클래스 기반일 때도 있지만 아닐 때가 많습니다), 새로운 프로젝트들은 모나드를 위한 여러 범용 라이브러리 중 하나를 씁니다. (2017년 여름 기준으로) 지금 우리가 가장 좋아하는 것은 Gregory Malecha의 `ext-lib` 패키지에 있는 모나드 타입클래스입니다.

[https://github.com/coq-community/coq-ext-lib/blob/master/theories/Structures/Monad.v](https://github.com/coq-community/coq-ext-lib/blob/master/theories/Structures/Monad.v)

(예를 들어 OPAM으로) `ext-lib` 패키지를 설치하고 나면 다음과 같이 쓸 수 있습니다.

```coq
Require Export ExtLib.Structures.Monads.
Export MonadNotation.
Open Scope monad_scope.
```

이 라이브러리가 제공하는 주된 정의는 다음 타입클래스입니다.

```coq
Class Monad (M : Type → Type) : Type :=
   {
     ret : ∀ {T : Type}, T → M T ;
     bind : ∀ {T U : Type}, M T → (T → M U) → M U
   }.
```

즉, 적절한 타입의 함수 `ret`와 `bind`를 정의할 수 있으면 타입 패밀리 `M`은 `Monad` 클래스의 인스턴스입니다. (실제 정의를 `Print`해 보면 `Polymorphic` `Record` `bla` `bla`... 같은 더 복잡한 것이 보일 겁니다. `Polymorphic` 부분은 Rocq의 "유니버스 다형성"을 가리키는데, 여기서는 신경 쓰지 않아도 됩니다.)

예를 들어 `option`에 대한 모나드 인스턴스는 다음과 같이 정의할 수 있습니다.

```coq (links := 51)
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
```

`Monad` 라이브러리에서 얻는 또 하나의 좋은 점은 bind를 위한 가벼운 표기법입니다.

```coq
bind m₁ (fun x ⇒ m₂),
```

대신

```coq
x <- m₁ ;; m₂.
```

라고 쓸 수 있습니다. 또 `m₁`의 결과가 `m₂`에서 필요하지 않다면,

```coq
bind m₁ (fun _ ⇒ m₂),
```

대신

```coq
m₁ ;; m₂.
```

라고 쓸 수 있습니다.

이 덕분에 "옵션 배관 작업"이 들어가는 함수를 아주 간결하게 쓸 수 있습니다.

예를 들어 리스트의 `n`번째 원소를 조회하되, 리스트의 원소가 `n`개보다 적으면 `None`을 반환하는 함수가 있다고 합시다.

```coq (links := 52)
Fixpoint nth_opt {A : Type} (n : nat) (l : list A) : option A :=
  match l with
    [] ⇒ None
  | h::t ⇒ if n =? 0 then Some h else nth_opt (n-1) t
  end.
```

리스트의 처음 세 원소를 더하는(리스트가 너무 짧으면 `None`을 반환하는) 함수를 다음과 같이 쓸 수 있습니다.

```coq (links := 53)
Definition sum3 (l : list nat) : option nat :=
  x₀ <- nth_opt 0 l ;;
  x₁ <- nth_opt 1 l ;;
  x₂ <- nth_opt 2 l ;;
  ret (x₀ + x₁ + x₂).
```

모나드로 프로그래밍할 때 마지막으로 편리한 것은, 일반 값에 대한 함수를 모나드 계산에 대한 함수로 "끌어올리는(lifting)" 연산자 모음입니다. `ExtLib`은 이런 연산자를 세 개 정의하는데, 하나는 단항 함수용, 하나는 이항 함수용, 하나는 삼항 함수용입니다. 정의는 (약간 단순화하면) 다음과 같습니다.

```coq (links := 54)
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
```

예를 들어 `option` `nat` 두 개가 있고, 그 합을 계산하고 싶다고 합시다(둘 중 하나가 `None`이면 결과도 `None`이기를 바랍니다). 이렇게 쓰는 대신...

```coq (links := 55)
Definition sum3opt (n₁ n₂ : option nat) :=
  x₁ <- n₁ ;;
  x₂ <- n₂ ;;
  ret (x₁ + x₂).
```

...`liftM2`를 써서 더 간결하게 쓸 수 있습니다.

```coq (links := 56)
Definition sum3opt' (n₁ n₂ : option nat) :=
  liftM2 plus n₁ n₂.
```

`ext-lib` Github 저장소([https://github.com/coq-community/coq-ext-lib/blob/master/](https://github.com/coq-community/coq-ext-lib/blob/master/))의 `/examples` 디렉터리에는 Rocq에서 모나드를 쓰는 예가 더 있습니다.

## 그 밖의 타입클래스
%%%
tag := "Typeclasses-lab36"
number := false
%%%

Rocq 표준 라이브러리에서 널리 쓰이는 타입클래스 두 가지는 `Equivalence`(그리고 이와 연관된 클래스 `Reflexive`, `Transitive` 등)와 `Proper`입니다. 이들은 Castéran과 Sozeau가 쓴 _A Gentle Introduction to Type Classes and Relations in Coq_의 후반부에 설명되어 있습니다. [https://www.labri.fr/perso/casteran/CoqArt/TypeClassesTut/typeclassestut.pdf](https://www.labri.fr/perso/casteran/CoqArt/TypeClassesTut/typeclassestut.pdf).

수학을 형식화하기 위한 훨씬 더 큰 타입클래스 모음이 Bas Spitters와 Eelis van der Weegen이 쓴 _Type Classes for Mathematics in Type Theory_에 설명되어 있습니다. [https://arxiv.org/pdf/1102.1323.pdf](https://arxiv.org/pdf/1102.1323.pdf)

# 인스턴스화 제어하기
%%%
tag := "Typeclasses-lab37"
file := "Controlling-Instantiation"
number := false
%%%

## "기본값 정하기"
%%%
tag := "Typeclasses-lab38"
number := false
%%%

오버로딩된 `eqb` 연산자의 타입은...

```coq (links := 57)
Check @eqb.
(* ==>
     @eqb : forall A : Type, Eq A -> A -> A -> bool    *)
```

... 이 연산자가 어떤 `Eq` 타입에 대해서든 동작한다고 말합니다. 당연히 다음과 같은 정의에서 이것을 쓸 수 있고...

```coq (links := 58)
Definition foo x := if x =? x then "Of course" else "Impossible".
```

... 그러면 `foo`를 어떤 `Eq` 타입의 인자에든 적용할 수 있겠지요.

그렇죠?

```coq (links := 59)
Fail Check (foo true).
(* ==>
     The command has indeed failed with message:
     The term "true" has type "bool" while it is expected
       to have type "bool -> bool". *)
```

엥?!

무슨 일이 일어났는지 봅시다.

* `foo`를 정의할 때 `x`의 타입을 지정하지 않았으므로, Rocq는 단일화 변수(존재 변수, "evar") `?A`를 채워 넣었습니다.

* 식 `eqb` `x`의 타입을 검사할 때, 타입클래스 인스턴스 메커니즘은 타입이 맞는 `Eq`의 인스턴스, 즉 `Eq` `?A` 타입의 식을 찾으라는 요청을 받았습니다.

* 이 탐색은 처음 시도한 것이 통했기 때문에 곧바로 성공했는데, 그것이 마침 상수 `eqBoolBool` `:` `Eq` `(bool→bool)`이었습니다. 그 과정에서 `?A`는 `bool→bool`로 인스턴스화되었습니다.

* 그래서 `foo`에 대해 계산된 타입은 `(bool→bool)->(bool→bool)->bool`이었습니다.

여기서 얻을 교훈은, 인스턴스 탐색 엔진에 _정확히_ 어떤 문제를 내주느냐가 매우 중요하다는 것입니다.

### 연습문제: 별 1개, 표준 (debugDefaulting)
%%%
tag := "Typeclasses-lab39"
number := false
%%%

`Set` `Typeclasses` `Debug`를 실행하고 실제로 이런 일이 일어났는지 확인해 보세요. ☐

## 힌트 데이터베이스 조작하기
%%%
tag := "Typeclasses-lab40"
number := false
%%%

Rocq의 타입클래스가 Haskell의 타입클래스와 가장 크게 다른 점 하나는, Rocq에는 "겹치는 인스턴스"를 자동으로 검사하는 기능이 없다는 것입니다.

즉, 어떤 타입을 어떤 클래스의 인스턴스로 서로 다른 두 가지 방식으로 정의하는 것이 완전히 합법입니다.

```coq (links := 60)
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
```

이런 경우 인스턴스 탐색 과정에서 어느 인스턴스가 먼저 발견될지는 예측할 수 없습니다. 여기서는 어쩌다 보니 두 번째 것이었습니다. Rocq가 겹치는 인스턴스 검사를 하지 않는 이유는 Rocq의 타입 시스템이 Haskell보다 훨씬 복잡하기 때문입니다. 얼마나 복잡한가 하면, 주어진 두 인스턴스가 겹치는지를 판정하는 것이 일반적으로 매우 어려울 정도입니다.

이것이 안타까운 이유는, 더 복잡한 상황에서는 겹치는 인스턴스가 있다는 것이 분명히 드러나지 않을 수도 있기 때문입니다.

겹치는 인스턴스를 다루는 한 가지 방법은 특정 인스턴스를 명시적으로 추가하고 제거해서 힌트 데이터베이스를 "관리"하는 것입니다.

무언가를 제거하려면 `Remove` `Hints`를 씁니다. 여기서도 `local`, `global`, `export` 지시어를 붙일 수 있습니다.

```coq
#[export] Remove Hints baz1 baz2 : typeclass_instances.
```

다시 추가하려면(또는 인스턴스가 되기에 알맞은 타입을 가졌지만, 즉 타입이 적용된 타입클래스로 끝나지만, `Instance` 선언으로 만들어지지 않은 임의의 상수를 추가하려면) `Existing` `Instance`를 씁니다.

```coq (links := 61)
#[export] Existing Instance baz1.
Compute (show (Baz 42)).
(* ==>
     = "Baz: 42"
     : string    *)

#[export] Remove Hints baz1 : typeclass_instances.
```

증명 탐색이 어떤 인스턴스를 고를지 제어하는 또 다른 방법은 겹치는 인스턴스들에 _우선순위_를 매기는 것입니다.

```coq (links := 62)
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
```

0이 가장 높은 우선순위입니다.

우선순위를 지정하지 않으면 기본값은 그 인스턴스의 바인더 개수입니다. (즉, 더 구체적인, 다시 말해 덜 다형적인 인스턴스가 덜 구체적인 인스턴스보다 먼저 선택됩니다.)

`Existing` `Instance` 선언에도 우선순위를 명시적으로 줄 수 있습니다.

```coq (links := 63)
#[export] Existing Instance baz1 | 0.
Compute (show (Baz 42)).
(* ==>
     = "Baz: 42"
     : string    *)
```

# 디버깅
%%%
tag := "Typeclasses-lab41"
file := "Debugging"
number := false
%%%

## 인스턴스화 실패
%%%
tag := "Typeclasses-lab42"
number := false
%%%

타입클래스를, 특히 여러 타입클래스를 동시에 쓸 때의 단점 하나는 오류 메시지가 알쏭달쏭해질 수 있다는 것입니다.

비교적 쉬운 것 몇 가지를 보겠습니다.

```coq (links := 64)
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
```

이런 경우에는 무엇이 문제인지가 꽤 분명합니다. 고치려면 새 인스턴스를 정의하기만 하면 됩니다. 하지만 더 복잡한 상황에서는 더 까다로울 수 있습니다.

몇 가지 간단한 요령이 큰 도움이 될 수 있습니다.

* `Set` `Printing` `Implicit`을 실행한 다음, `Check`와 `Print`를 써서 오류가 보고된 식에 들어 있는 것들의 타입을 조사합니다.

* `@` 표시를 몇 군데 붙이고, 자동으로 인스턴스화되어야 할 인자 일부를 명시적으로 채워 넣어서, 그 인자들이 무엇으로 인스턴스화되어야 하는지에 대한 자신의 이해가 맞는지 확인합니다.

* `Set` `Typeclasses` `Debug.`로 인스턴스 탐색 추적을 켭니다.

`Set` `Typeclasses` `Debug` 명령에는 훨씬 더 많은 정보를 출력하게 하는 변형 `Set` `Typeclasses` `Debug` `Verbosity` `2.`가 있습니다. 그냥 `Set` `Typeclasses` `Debug`라고 쓰는 것은 `Set` `Typeclasses` `Debug` `Verbosity` `1.`과 같습니다.

오류 메시지 때문에 헷갈릴 수 있는 또 하나의 경우는 `` ` ``를 빠뜨렸을 때 생깁니다. 예를 들면 다음과 같습니다.

```coq
Fail Definition max {A: Type} {Ord A} (x y : A) : A :=
  if le x y then y else x.
(* ===>
     The command has indeed failed with message:
     Unable to satisfy the following constraints:
     UNDEFINED EVARS:
      ?X354==A ⊢ Type (type of Ord) {?T}
      ?X357==A0 Ord A x y ⊢ Eq A (parameter H of @le) {?H}
      ?X358==A0 Ord A x y ⊢ Ord A (parameter Ord of @le) {?Ord}  *)
```

여기서 `UNDEFINED` `EVARS`가 나오는 것은 암묵적 일반화가 자동으로 삽입해 주었을 바인더들이 빠졌기 때문입니다.

## 비종료
%%%
tag := "Typeclasses-lab43"
number := false
%%%

타입클래스 인스턴스화가 잘못될 수 있는 훨씬 더 짜증스러운 경우는 그냥 발산해 버리는 것입니다. 이런 일이 어떻게 일어날 수 있는지 작은 예로 보겠습니다.

타입 매개변수 `A`와 `B` 두 개를 가진 타입클래스를 선언합니다. 이를테면 `A`에서 `B`로 가는 임의의 함수로 원소를 채울 수 있는 엉뚱한 타입클래스입니다.

```coq (links := 65)
Class MyMap (A B : Type) : Type :=
  {
    mymap : A → B
  }.
```

`bool`에서 `nat`으로 가는 인스턴스와...

```coq (links := 66)
#[export] Instance MyMap1 : MyMap bool nat :=
  {
    mymap b := if b then 0 else 42
  }.
```

... `nat`에서 `string`으로 가는 인스턴스를 선언합니다.

```coq (links := 67)
#[export] Instance MyMap2 : MyMap nat string :=
  {
    mymap := fun n : nat ⇒
      if le n 20 then "Pretty small" else "Pretty big"
  }.

Definition e₁ := mymap true.
Compute e₁.

Definition e₂ := mymap 42.
Compute e₂.
```

이 두 인스턴스만으로는 `bool`에서 `string`으로 자동으로 갈 수 없다는 점에 주목하세요.

```coq (links := 68)
Fail Definition e₃ : string := mymap false.
```

`A`에서 `B`로 가는 인스턴스와 `B`에서 `C`로 가는 인스턴스를 결합하는 제네릭 인스턴스를 정의해서 이를 고쳐 볼 수 있습니다.

```coq (links := 69)
#[export] Instance MyMap_trans {A B C : Type} `{MyMap A B} `{MyMap B C} : MyMap A C :=
  { mymap a := mymap (mymap a) }.
```

이렇게 하면 실제로 `bool`에서 `string`으로 자동으로 갈 수 있습니다.

```coq (links := 70)
Definition e₃ : string := mymap false.
Compute e₃.
```

하지만 이 예가 잘 동작하는 것처럼 보였어도, 사실 우리는 매우 위험한 상태에 있습니다. 혹시라도 존재하지 않는 인스턴스를 요청하면 탐색 절차가 발산해 버립니다.

```coq
(*
Definition e4 : list nat := mymap false.
*)
```

### 연습문제: 별 1개, 표준 (nonterm)
%%%
tag := "Typeclasses-lab44"
number := false
%%%

탐색이 정확히 왜 발산했을까요? 타입클래스 디버깅을 켜고 위의 `Definition`의 주석을 푼 다음, 무엇이 출력되는지 보세요. (프로세스를 죽이기 쉽도록 IDE 안보다는 명령줄에서 해 보는 것이 좋을 수 있습니다.)

# 다른 구조화 메커니즘
%%%
tag := "Typeclasses-lab45"
file := "Alternative-Structuring-Mechanisms"
number := false
%%%

타입클래스는 Coq에서 대규모 개발을 구조화하는 데 쓸 수 있는 여러 메커니즘 중 하나일 뿐입니다. 다른 메커니즘으로는 다음과 같은 것이 있습니다.

* 정준 구조(canonical structure)

* 맨 의존 레코드(bare dependent record)

* 모듈과 펑터

정준 구조에 대한 소개와, 정준 구조와 타입클래스의 비교는 다음에서 찾을 수 있습니다.

* Assia Mahboubi and Enrico Tassi. Canonical Structures for the working Coq user. In Sandrine Blazy, Christine Paulin, and David Pichardie, editors, ITP 2013, 4th Conference on Interactive Theorem Proving, volume 7998 of LNCS, pages 19–34, Rennes, France, 2013. Springer. [https://hal.inria.fr/hal-00816703v1/document](https://hal.inria.fr/hal-00816703v1/document)

* Gonthier et al., "How to make ad hoc proof automation less ad hoc", JFP 23 (4): 357–401, 2013. (타입클래스의 몇 가지 약점과, `mathcomp` 라이브러리에서 정준 구조를 쓰는 이유를 설명합니다.)

타입클래스와 의존 레코드를 비교한 유용한 토론은 다음에 있습니다. [https://stackoverflow.com/questions/29872260/coq-typeclasses-vs-dependent-records](https://stackoverflow.com/questions/29872260/coq-typeclasses-vs-dependent-records)

# 전문가의 조언
%%%
tag := "Typeclasses-lab46"
file := "Advice-from-Experts"
number := false
%%%

이 장을 준비하면서 우리는 `coq-club` 메일링 리스트 사람들에게, 타입클래스 때문에 생기는 혼란을 예방하고 디버깅하는 최고의 요령과, 타입클래스와 모듈이나 정준 구조 같은 다른 대규모 구조화 메커니즘 사이에서 고르는 모범 사례를 물었습니다. 고맙게도 여러 답장을 받았는데, 언젠가는 이를 소화해서 앞의 내용에 녹여 넣어야 할 것입니다. 지금은 사실상 게시된 그대로(읽기 쉽도록 약간만 다듬어서) 여기에 기록해 둡니다.

## Matthieu Sozeau
%%%
tag := "Typeclasses-lab47"
number := false
%%%

타입클래스 해소가 제약 없는 증명 탐색에 의존한다는 사실은 분명 축복이자 저주입니다. 오류는 증명 탐색이 실패했다는 것과 처음 문제가 무엇이었는지만 알려 주는데, 일반적으로는 해소 단계의 추적 기록을 들여다봐야 무엇이 빠졌는지, 최악의 경우에는 무엇이 탐색을 발산하게 만드는지 알아낼 수 있습니다. 명백히 재귀적인 인스턴스를 작성하고, 계산을 탐색과 섞지 않고(예를 들어 인스턴스가 매칭되는 데 필요한 인덱스에서 펼치기가 일어나는 경우), 의존적인 하위 목표를 만들지 않는다면, 기본적으로 Haskell 98 스타일의 인스턴스를 작성하는 것이므로 똑같은 "단순함"을 누릴 수 있을 것입니다.

더 정교한 사용 사례(인덱스 속의 항, 의존성, 계산)에서는 예상치 못한 실패를 만났을 때 디버그 출력(Set Typeclasses Debug)이 꼭 필요하다고 생각합니다. 이를테면 Check를 써서 논리 프로그램을 테스트해 보는 것은 증명 탐색 결과를 탐구하는 좋은 방법입니다. 택틱 모드로 바꿔서 `typeclasses` `eauto`의 동작을 살펴보며 대화식으로 디버깅할 수도 있습니다. 우리는 논리 프로그래밍과 똑같은 문제에 직면해 있고, 이런 프로그램을 디버깅할 은탄환은 저도 알지 못합니다.

초심자가 겪기 쉬운 흔한 문제로는, 커버리지 테스트로 예방하거나 테스트할 수 있는 인스턴스 누락, 추적 기록을 보면 이해할 수 있는 발산(보통은 추이성이나 대칭성처럼 제한하거나 제거해야 하는 위험한 인스턴스 때문이고, 가끔은 어떤 인스턴스를 언제나 적용 가능하게 만드는 변환 때문입니다), 그리고 사용자가 기대한 인스턴스를 얻지 못하는 모호성(주로 겹침 때문이며, 여기서는 우선순위가 도움이 될 수 있습니다)이 있습니다.

(타입클래스에 비해) 모듈의 장점 하나는 모든 것이 명시적이라는 점이지만, 추상화 비용이 조금 더 높습니다. 보통 개별 함수 대신 모듈 전체를 펑터로 만들어야 하고, 구현과 별도로 시그니처를 적어야 할 때가 많기 때문입니다. 경험칙 하나는, 같은 타입/인덱스에 대해 같은 인터페이스의 인스턴스가 여러 개 있을 수 있다면 모듈이 낫다는 것입니다. 하지만 인덱스를 더 추가해서 인스턴스들을 구별하는 것도 가능합니다.

## John Wiegley
%%%
tag := "Typeclasses-lab48"
number := false
%%%

저를 늘 괴롭히는 것 하나는 겹치는 인스턴스를 Rocq의 아무런 경고 없이 쉽게 작성할 수 있다는 점입니다(해소가 언제나 인스턴스 하나만 고르도록 보장하는 Haskell과는 다릅니다). 그래서 저는 자주

```coq
Typeclasses eauto := debug.
```

를 쓰고 \*coq\* 버퍼로 넘어가서 어느 조회가 제가 기대한 인스턴스로 해소되지 않았는지 확인해야 합니다. 이 문제는 보통 다음 두 가지 중 하나로 고칩니다.

* 겹치는 인스턴스의 "우선순위"를 바꿉니다(Haskell에서는 할 수 없는 일입니다).

* Instance를 Definition으로 바꿉니다. 그러면 여전히 명시적으로 넘기는 사전으로는 쓸 수 있지만, 해소 대상에서는 빠집니다.

저를 자주 물어뜯는 또 다른 시나리오는, 어떤 타입클래스의 인스턴스를 정의해 두고 나서 그 타입클래스를 쓰는 함수를 작성하려다가 그것을 인자로 제공하는 것을 깜빡하는 경우입니다. Haskell에서는 이것이 오류가 되겠지만, Rocq에서는 마지막으로 전역 정의된 인스턴스가 무엇이든 그것으로 그냥 해소되어 버립니다.

예를 들어 펑터를 쓰는 함수를 작성하면서 펑터를 언급하는 것을 깜빡했다고 합시다.

```coq
Definition foo (C D : Category) (x y : C) (f : x ~> y)
           : fobj x ~> fobj y :=
  fmap f.
```

Haskell에서는 쓸 수 있는 Functor가 없다는 오류가 납니다. Rocq에서는 스코프 안에 있는 우선순위가 가장 높은 `C` `-->` `D` 펑터 인스턴스를 써서 타입 검사가 통과됩니다. 저는 보통 `foo`를 쓰려다가 Functor가 너무 특정적이라는 것을 알게 되거나, Printing All을 켜고 \`foo\`의 정의를 들여다볼 때 이런 일이 일어났음을 발견합니다. 하지만 \`foo\`가 어떤 식의 깊숙한 곳에 있을 때도 있는데, 그러면 왜 실패하는지가 \*전혀\* 분명하지 않습니다.

이를 해결하는 다른 방법은, `C` `-->` `D`에 대한 제네릭 `Instance`처럼 겹칠 수도 있는 Instance 정의가 없고 특정 범주에서 특정 범주로 가는 인스턴스만 있도록 손수 보장하는 것입니다(물론 이번에도 저는 같은 타입의 펑터를 여러 개 정의할 수도 있습니다). 이런 상황을 오류로 만들 수 있다면 좋겠습니다.

마지막으로, 타입클래스를 타입 인덱스가 아니라 레코드 멤버로 참조할 때 생기는 악명 높은 "다이아몬드 문제"가 있습니다.

```coq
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
```

`Oops`는 `Foos` 두 개를 참조하는데, 둘이 언제 같은 `Foo`인지 알려면 명시적인 증거가 필요합니다. 저는 인덱스를 써서 이 문제를 피해 갑니다.

```coq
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
```

이렇게 끌어올려야 하는 것은 다중 상속될 수 있는 클래스뿐입니다. 반복을 피하려면 섹션을 써야 하긴 하지만, 기반 클래스를 공유한다는 사실이 명백히 드러난다는 것을 Rocq가 알 수 있게 됩니다.

여기서 초심자가 걸려 넘어지기 쉬운 주된 함정은, 지금 마주한 것이 다이아몬드 문제라는 것이 전혀 분명하지 않다는 점입니다. 이 문제가 터질 때 매개변수들은 숨은 인덱스여서, 결국 다음과 같은 목표를 얻게 됩니다.

```coq
A, B : Type
F : Foo
O : Oops
H : @method (@bar_is_foo (@oops_is_bar O)) A = @method F B
--------------------
@method F A = @method F B
```

여기서는 H를 단순화하지 않고서는 apply할 수 없습니다. 하지만 처음에 보이는 것은 다음과 같습니다.

```coq
A, B : Type
F : Foo
O : Oops
H : method A = method B
--------------------
method A = method B
```

초심자에게는 여기서 Printing All을 켜야 한다는 것이 전혀 분명하지 않지만, 뻔해 보이는 것이 뻔하지 않을 때마다 이것을 켜는 습관이 금방 들게 됩니다.

이런 점들을 빼면, 저는 제 라이브러리에서 타입클래스를 많이 쓰고 타입클래스가 주는 편리함을 매우 즐기고 있습니다. 거의 전부가 타입클래스로 이루어진 범주론 라이브러리가 있는데, "Rocq와 함께 일하며" 일이 잘 굴러가게 하는 법을 익히기 전까지 위에서 설명한 문제를 하나도 빠짐없이 모두 겪었습니다.

## Michael Soegtrop
%%%
tag := "Typeclasses-lab49"
number := false
%%%

처음에 제가 가장 애먹었던 것은 일부 타입클래스에 암묵적 매개변수가 있다는 점입니다. 이 매개변수들의 중첩 수준이 낮을 때는 꽤 잘 동작하지만, 매개변수의 중첩이 깊어지면 여러 문제가 생길 수 있습니다. 단일화가 오래 걸리고, 오류 메시지를 이해하기 어려워집니다. 또 증명 후반부에 가서 타입클래스의 서로 다른 매개변수들 사이에 어떤 관계가 필요해질 수 있는데, 처음 해소할 때는 그 관계가 명시적이지 않았기 때문에, 그 요구 사항과 호환되는 인스턴스가 있는데도 호환되지 않는 인스턴스가 선택되어 버릴 수 있습니다. 해결책은 보통 암묵적 매개변수 일부를, 특히 그 매개변수들 사이의 관계를 명시적으로 지정하는 것입니다. 어떤 것들을 명시적으로 밝히면 실제로 무슨 일이 일어나는지 이해하기 쉬워진다는 장점도 있습니다.

## Abhishek Anand
%%%
tag := "Typeclasses-lab50"
number := false
%%%

타입클래스는 증명 탐색을 이용해 일부 암묵적 인자를 추론하는 것일 뿐입니다. 그 밑에 깔린 모듈화 메커니즘, 즉 귀납을 이용해 "존재 타입"을 정의하는 능력은 Rocq에 _언제나_ 있었습니다. 타입클래스는 더 많은 인자를 자동으로 추론할 수 있게 되어 암묵적으로 둘 수 있으므로 장황함을 줄여 줄 뿐입니다. 증명 탐색에 의존하면 예측 가능성에 대한 우려가 생기는 경우가 많습니다. 그래서 증명 탐색을 길들이는 방법에 대한 안내가 아주 유용할 것입니다. Chipala의 Certified Programming with Dependent Types(CPDT) 13장은 타입클래스를 쓰기 위한 좋은 배경 지식이 될 수 있습니다. 또한 타입클래스 해소가 암묵적 인자를 인스턴스화하지 못하면 그 인자들 중 일부 또는 전부를 손수 제공할 수 있다는 점을 기억해 두면 좋습니다. 그런 암묵적 인자 하나만 제공해도 추론 엔진이 나머지를 모두 추론하기에 충분한 단서가 되는 경우가 많습니다. 타입클래스 인자는 그저 암묵적 인자일 뿐이라는 점을 강조하는 것이 중요하다고 생각합니다.

또한 타입클래스/레코드에서 또 하나의 설계 결정은 묶음을 풀지(unbundle) 여부입니다. 다음 논문은 묶음을 푸는 쪽을 아주 설득력 있게 옹호합니다. Spitters, Bas, and Eelis Van Der Weegen. “Type Classes for Mathematics in Type Theory.” MSCS 21, no. Special Issue 04 (2011): 795–825. doi:10.1017/S0960129511000119. [https://arxiv.org/pdf/1102.1323v1.pdf](https://arxiv.org/pdf/1102.1323v1.pdf).

위 논문에는 묶음을 푸는 쪽을 지지하는 논거 하나가 빠져 있다고 생각합니다. 저는 많은 라이브러리가 앞으로 _언젠가_ 필요할 _모든_ 연산(과 그 정확성 성질)을 한데 묶은 인터페이스(이를테면 I)를 만드는 것으로 시작하고, 그런 다음 라이브러리(이를테면 L)의 _모든_ 항목을 I로 매개변수화하는 것을 많이 보았습니다. 이렇게 묶는 방식의 문제는, 인터페이스 I의 연산(또는 그 연산의 논리적 성질에 대한 증명) 중 _하나라도_ 없으면, D의 일부분은 실제로 그 연산이 필요 없더라도 D의 _어떤_ 부분도 쓸 수 없다는 것입니다. 저는 어차피 L의 90퍼센트가 쓰지도 않는 연산을 도저히 지어낼 수 없는 상황에 부딪힌 적이 있습니다. 묶음을 푸는 방식을 쓰면, Rocq의 Section 메커니즘을 이용해 정의/증명이 큰 묶음 전체가 아니라 인터페이스에서 실제로 쓰는 항목에만 의존하도록 보장할 수 있습니다.

# 더 읽을거리
%%%
tag := "Typeclasses-lab51"
file := "Further-Reading"
number := false
%%%

Haskell 타입클래스의 기원에 대해서는 다음을 보세요.

* How to make ad-hoc polymorphism less ad hoc Philip Wadler and Stephen Blott. 16'th Symposium on Principles of Programming Languages, ACM Press, Austin, Texas, January 1989. [https://homepages.inf.ed.ac.uk/wadler/topics/type-classes.html](https://homepages.inf.ed.ac.uk/wadler/topics/type-classes.html)

Coq 타입클래스에 대한 최초의 논문:

* Matthieu Sozeau and Nicolas Oury. First-Class Type Classes. TPHOLs 2008. [https://link.springer.com/chapter/10.1007%2F978-3-540-71067-7\_23](https://link.springer.com/chapter/10.1007%2F978-3-540-71067-7_23)

이 길잡이의 출처:

* Rocq Reference Manual: [https://coq.inria.fr/refman/](https://coq.inria.fr/refman/)

* Casteran과 Sozeau의 "Gentle Introduction": [https://www.labri.fr/perso/casteran/CoqArt/TypeClassesTut/typeclassestut.pdf](https://www.labri.fr/perso/casteran/CoqArt/TypeClassesTut/typeclassestut.pdf)

* Sozeau가 Penn에서 한 강연의 슬라이드: [https://www.cis.upenn.edu/~bcpierce/courses/670Fall12/slides.pdf](https://www.cis.upenn.edu/~bcpierce/courses/670Fall12/slides.pdf)

Haskell 타입클래스에 대한 수많은 길잡이 중 몇 가지:

* [https://en.wikibooks.org/wiki/Haskell/Classes\_and\_types](https://en.wikibooks.org/wiki/Haskell/Classes_and_types)

* [http://learnyouahaskell.com/types-and-typeclasses](http://learnyouahaskell.com/types-and-typeclasses) 및 [http://learnyouahaskell.com/making-our-own-types-and-typeclasses](http://learnyouahaskell.com/making-our-own-types-and-typeclasses)

```coq
(* 2026-08-24 10:31 *)
```

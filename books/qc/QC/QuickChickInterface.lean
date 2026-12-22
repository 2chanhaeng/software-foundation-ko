import VersoManual
import SFVerso
import QC.QuickChickInterface.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "QuickChickInterface: QuickChick 참조 매뉴얼" =>
%%%
tag := "QuickChickInterface"
file := "QuickChickInterface"
number := false
%%%

```coq (links := 1)
From QuickChick Require Import QuickChick.
From Stdlib Require Import ZArith Strings.Ascii Strings.String.

From ExtLib.Structures Require Import Functor Applicative.
```

QuickChick 은 속성 기반 무작위 테스트를 작성하기 위한 조합자(combinator)와 표기법을 아주 많이 제공합니다. 이 파일은 공개 인터페이스 전체(모듈 타입 `QuickChickSig`)를 설명합니다.

```coq (links := 2)
Module Type QuickChickSig.
```

# `Show` 타입클래스
%%%
tag := "QuickChickInterface-lab110"
file := "The-Show-Typeclass"
number := false
%%%

`Show` 타입클래스는 테스트 케이스를 문자열로 출력할 수 있게 해 줍니다.

```coq
Class Show (A : Type) : Type :=
  {
    show : A → string
  }.
```

몇 가지 기본 타입에 대한 `Show` 인스턴스는 다음과 같습니다.

```coq (links := 3)
#[export] Declare Instance showNat    : Show nat.
#[export] Declare Instance showBool   : Show bool.
#[export] Declare Instance showZ      : Show Z.
#[export] Declare Instance showString : Show string.

#[export] Declare Instance showList :
  ∀ {A : Type} `{Show A}, Show (list A).
#[export] Declare Instance showPair :
  ∀ {A B : Type} `{Show A} `{Show B}, Show (A × B).
#[export] Declare Instance showOpt :
  ∀ {A : Type} `{Show A}, Show (option A).
#[export] Declare Instance showEx :
  ∀ {A} `{Show A} P, Show ({x : A | P x}).
```

직접 만든 데이터 타입에 대한 `Show` 인스턴스를 정의할 때, 보기 좋게 출력하려면 새 줄을 시작해야 할 때가 있습니다. `nl`은 이를 위한 약칭입니다.

```coq (links := 4)
Definition nl : string := String (ascii_of_nat 10) EmptyString.
```

# 생성기
%%%
tag := "QuickChickInterface-lab111"
file := "Generators"
number := false
%%%

## 기본 타입
%%%
tag := "QuickChickInterface-lab112"
number := false
%%%

`RandomSeed`는 의사 난수 수열의 특정한 시작점을 나타냅니다.

```coq (links := 5)
Parameter RandomSeed : Type.
```

`G` `A`는 타입 `A`에 대한 무작위 생성기의 타입입니다.

```coq (links := 6)
Parameter G : Type → Type.
```

생성기를 크기 매개변수(생성되는 A 의 최대 깊이를 나타내는 자연수)와 무작위 시드를 주어 실행합니다.

```coq (links := 7)
Parameter run  : ∀ {A : Type}, G A → nat → RandomSeed → A.
```

생성기의 의미론은 그 생성기가 낼 수 있는 결과들의 집합입니다.

```coq (links := 8)
Parameter semGen : ∀ {A : Type} (g : G A), set A.
Parameter semGenSize : ∀ {A : Type} (g : G A) (size : nat), set A.
```

## 구조적 조합자
%%%
tag := "QuickChickInterface-lab113"
number := false
%%%

생성기는 여러 범용 타입클래스의 인스턴스이기도 합니다. 편리한 생성기 조합자 상당수를 `coq-ext-lib`의 `ExtLib.Structures` 라이브러리에 있는 `Monad`, `Functor`, `Applicative`, `Foldable`, `Traversable` 모듈에서 찾을 수 있습니다.

```coq (links := 9)
#[export] Declare Instance Monad_G : Monad G.
#[export] Declare Instance Functor_G : Functor G.
#[export] Declare Instance Applicative_G : Applicative G.
```

`(G` `(option` `--))` 모나드를 위한 bind 의 변형입니다. 실패하거나 백트래킹할 수 있는 생성기들을 이어 붙일 때 유용합니다.

```coq (links := 10)
Parameter bindGenOpt : ∀ {A B : Type},
    G (option A) → (A → G (option B)) → G (option B).
```

## 기본 생성기 조합자
%%%
tag := "QuickChickInterface-lab114"
number := false
%%%

`listOf`와 `vectorOf` 조합자는 타입 `A`에 대한 생성기 `g`가 주어지면 `list` `A`에 대한 생성기를 만듭니다. `listOf` `g`는 임의 크기의 리스트(빈 리스트일 수도 있음)를 내놓고, `vectorOf` `n` `g`는 고정된 크기 `n`의 리스트를 내놓습니다.

```coq (links := 11)
Parameter listOf : ∀ {A : Type}, G A → G (list A).
Parameter vectorOf : ∀ {A : Type}, nat → G A → G (list A).
```

`elems_` `a` `l`은 리스트 `l`과 기본 원소 `a`로부터 생성기를 만듭니다. `l`이 비어 있지 않으면 이 생성기는 `l`에서 원소 하나를 균등하게 고르고, 비어 있으면 언제나 `a`를 내놓습니다.

```coq (links := 12)
Parameter elems_ : ∀ {A : Type}, A → list A → G A.
```

`elems_`와 비슷하지만, `oneOf_` `g` `l`은 `A` 값들의 리스트에서 고르는 대신 `l`이 비어 있으면 `g`를 돌려주고, 그렇지 않으면 `l`에 있는 `A`에 대한 생성기 하나를 균등하게 고릅니다.

```coq (links := 13)
Parameter oneOf_ : ∀ {A : Type}, G A → list (G A) → G A.
```

균등 분포가 아닌 다른 분포로 생성기를 고를 수도 있습니다. `freq_` `g` `l`은 `l`이 비어 있으면 `g`를 돌려주고, 그렇지 않으면 `l`에서 생성기를 하나 고르는데, 이때 각 쌍의 첫째 필드는 둘째 필드가 선택될 가능성을 나타냅니다. 예를 들어 `freq_` `z` `[(2,` `x);` `(3,` `y)]`는 40% 확률로 `x`를, 60% 확률로 `y`를 고릅니다.

```coq (links := 14)
Parameter freq_ :
  ∀ {A : Type}, G A → list (nat × G A) → G A.
```

생성기 하나가 `Some` 값을 돌려주거나 모든 생성기가 한 번씩 `None`으로 실패할 때까지 모든 생성기를 시도합니다. 생성기는 가중치에 따라(`frequency`처럼) 무작위로 선택되며, 각 생성기는 많아야 한 번 실행됩니다.

```coq (links := 15)
Parameter backtrack :
  ∀ {A : Type}, list (nat × G (option A)) → G (option A).
```

내부적으로 G 모나드는 생성기가 접근할 수 있는 `size` 매개변수를 숨기고 있습니다. `sized` 조합자는 이 매개변수에 접근하게 해 주고, `resize` 조합자는 이 값을 설정합니다.

```coq (links := 16)
Parameter sized : ∀ {A: Type}, (nat → G A) → G A.
Parameter resize : ∀ {A: Type}, nat → G A → G A.
```

사전 조건이 있는 데이터를 생성하기 위한 생성 후 검사(generate-and-test) 방식입니다.

```coq (links := 17)
Parameter suchThatMaybe :
  ∀ {A : Type}, G A → (A → bool) → G (option A).
Parameter suchThatMaybeOpt :
  ∀ {A : Type}, G (option A) → (A → bool) → G (option A).
```

`elems_`, `oneOf_`, `freq_` 조합자는 모두 기본값을 받습니다. 기본값은 리스트 인자가 비어 있을 때만 쓰이는데, 보통은 그런 일이 일어나지 않아야 합니다. `QcDefaultNotation` 하위 모듈은 이 기본값을 감추는 (밑줄이 없는) 표기법을 제공합니다.

```coq (links := 18)
Module QcDefaultNotation.
```

`elems`는 기본 인자 없이 쓰는 `elems_`의 약칭입니다.

```coq (links := 19)
  Notation " 'elems' [ x ] " :=
    (elems_ x (cons x nil)) : qc_scope.
  Notation " 'elems' [ x ; y ] " :=
    (elems_ x (cons x (cons y nil))) : qc_scope.
  Notation " 'elems' [ x ; y ; .. ; z ] " :=
    (elems_ x (cons x (cons y .. (cons z nil) ..))) : qc_scope.
```

`oneOf`는 기본 인자 없이 쓰는 `oneOf_`의 약칭입니다.

```coq (links := 20)
  Notation " 'oneOf' [ x ] " :=
    (oneOf_ x (cons x nil)) : qc_scope.
  Notation " 'oneOf' [ x ; y ] " :=
    (oneOf_ x (cons x (cons y nil))) : qc_scope.
  Notation " 'oneOf' [ x ; y ; .. ; z ] " :=
    (oneOf_ x (cons x (cons y .. (cons z nil) ..))) : qc_scope.
```

`freq`는 기본 인자 없이 쓰는 `freq_`의 약칭입니다.

```coq (links := 21)
  Notation " 'freq' [ x ] " :=
    (freq_ x (cons x nil)) : qc_scope.
  Notation " 'freq' [ ( n , x ) ; y ] " :=
    (freq_ x (cons (n, x) (cons y nil))) : qc_scope.
  Notation " 'freq' [ ( n , x ) ; y ; .. ; z ] " :=
    (freq_ x (cons (n, x) (cons y .. (cons z nil) ..))) : qc_scope.

End QcDefaultNotation.
```

QuickChick 의 초기 버전에서는 해당 조합자들의 기본 인자 버전으로 `elements`, `oneof`, `frequency`를 썼습니다. 이들은 이후 더 일관된 이름 체계를 위해 사용 중단(deprecated)되었습니다.

## 구간에서 고르기
%%%
tag := "QuickChickInterface-lab115"
number := false
%%%

위의 조합자들로는 열거와 끌어올리기(lifting)를 통해 원소를 생성할 수 있습니다. 하지만 수치 데이터 타입이라면 가능한 값을 모두 적지 않고 구간에서 고르고 싶을 때가 있습니다.

또한 무작위 함수가 주어진 어떤 구간에서든 모든 원소를 고를 수 있기를 기대합니다. 이 요구 사항은 `ChoosableFromInterval` 타입클래스에 담겨 있습니다.

QuickChick 은 구간에서 고를 수 있는 순서 있는 데이터 타입에 대해 표준 라이브러리에 있는 순서를 이용한 인스턴스를 몇 가지 제공합니다. `nat`과 `Z`가 여기에 포함됩니다.

```coq (links := 22)
#[export] Declare Instance ChooseNat : ChoosableFromInterval nat Nat.le.
#[export] Declare Instance ChooseZ : ChoosableFromInterval Z Z.le.
```

`choose` `l` `r`은 양 끝을 포함하여 `l`과 `r` 사이의 값을 생성합니다. `r` `<` `l`이면 실행 시간 오류가 납니다.

```coq (links := 23)
Parameter choose :
  ∀ {A : Type} {le} `{ChoosableFromInterval A le}, (A × A) → G A.
```

## `Gen`과 `GenSized` 타입클래스
%%%
tag := "QuickChickInterface-lab116"
number := false
%%%

`GenSized`와 `Gen`은 인스턴스를 무작위로 생성할 수 있는 타입클래스입니다. 더 구체적으로 말하면, `GenSized`는 출력의 크기를 나타내는 자연수가 주어질 때마다 쓸 생성기에 의존합니다.

```coq
Class GenSized (A : Type) := { arbitrarySized : nat → G A }.
Class Gen (A : Type) := { arbitrary : G A }.
```

`GenSized`의 인스턴스가 주어지면 `sized` 함수를 이용해 자동으로 `Gen`으로 변환할 수 있습니다.

```coq (links := 24)
#[export] Declare Instance GenOfGenSized {A} `{GenSized A} : Gen A.
```

생성기에 대한 기본 인스턴스 몇 가지는 다음과 같습니다.

```coq (links := 25)
#[export] Declare Instance genBoolSized : GenSized bool.
#[export] Declare Instance genNatSized  : GenSized nat.
#[export] Declare Instance genZSized    : GenSized Z.

#[export] Declare Instance genListSized :
  ∀ {A : Type} `{GenSized A}, GenSized (list A).
#[export] Declare Instance genList :
  ∀ {A : Type} `{Gen A}, Gen (list A).
#[export] Declare Instance genOption :
  ∀ {A : Type} `{Gen A}, Gen (option A).
#[export] Declare Instance genPairSized :
  ∀ {A B : Type} `{GenSized A} `{GenSized B}, GenSized (A×B).
#[export] Declare Instance genPair :
  ∀ {A B : Type} `{Gen A} `{Gen B}, Gen (A × B).
```

## 귀납적 술어를 만족하는 데이터를 위한 생성기
%%%
tag := "QuickChickInterface-lab117"
number := false
%%%

QuickChick 은 타입 `A`의 생성기를 위해 `GenSized`와 `Gen` 타입클래스를 제공하는 것처럼, 생성된 모든 값에 대해 `P` `:` `A` `→` `Prop`가 성립하는 타입 `A`의 생성기를 위한 제약된 변형도 제공합니다. 그런 `A` 값이 존재한다는 보장이 없으므로 이 생성기들은 부분적입니다.

```coq
Class GenSizedSuchThat (A : Type) (P : A → Prop) :=
  {
    arbitrarySizeST : nat → G (option A)
  }.

Class GenSuchThat (A : Type) (P : A → Prop) :=
  {
    arbitraryST : G (option A)
  }.
```

예를 들어 어떤 언어에 대한 타이핑 관계 `has_type` `:` `exp` `→` `type` `→` `Prop`이 있다면, 어떤 타입 `T`를 입력으로 받아 타입 `T`를 가진 식을 만들어 내는 `GenSizedSuchThat` `(fun` `e` `⇒` `has_type` `e` `T)`의 인스턴스를 직접 작성할 수 있습니다(나중에 보겠지만 자동으로 유도할 수도 있습니다).

이런 인스턴스를 통해 `arbitraryST`를 호출하려면 다음과 같이 `@arbitraryST`를 명시적으로 적용해야 합니다.

```coq
@arbitraryST _ (fun e ⇒ has_type e T) _
```

여기서 첫째 자리표시자는 식의 타입 `exp`이고, 둘째 자리표시자는 추론될 실제 인스턴스입니다.

이런 번거로움을 피할 수 있도록 QuickChick 은 생성을 제약하는 술어 `P`만 주고 호출할 수 있는 편리한 표기법도 제공합니다. 타입클래스 제약은 추론됩니다.

```coq
(*
Notation "'genST' x" := (@arbitraryST _ x _) (at level 70).
 *)
```

# 축소
%%%
tag := "QuickChickInterface-lab118"
file := "Shrinking"
number := false
%%%

## `Shrink` 타입클래스
%%%
tag := "QuickChickInterface-lab119"
number := false
%%%

`Shrink`는 큰 원소를 더 작은 원소들로 축소하는 연산을 가진 인스턴스들의 타입클래스입니다. 이 덕분에 QuickChick 은 오류가 생겼을 때 최소 반례를 찾을 수 있습니다.

```coq
Class Shrink (A : Type) :=
  {
    shrink : A → list A
  }.
```

몇 가지 기본 데이터 타입에 대한 기본 축소기는 다음과 같습니다.

```coq (links := 26)
#[export] Declare Instance shrinkBool : Shrink bool.
#[export] Declare Instance shrinkNat : Shrink nat.
#[export] Declare Instance shrinkZ : Shrink Z.

#[export] Declare Instance shrinkList {A : Type} `{Shrink A} : Shrink (list A).
#[export] Declare Instance shrinkPair {A B} `{Shrink A} `{Shrink B} : Shrink (A × B).
#[export] Declare Instance shrinkOption {A : Type} `{Shrink A} : Shrink (option A).
```

## `Arbitrary` 타입클래스
%%%
tag := "QuickChickInterface-lab120"
number := false
%%%

`Arbitrary` 타입클래스는 생성과 축소를 하나로 묶습니다.

```coq
Class Arbitrary (A : Type) `{Gen A} `{Shrink A}.
```

## 생성기 타입클래스 계층
%%%
tag := "QuickChickInterface-lab121"
number := false
%%%

```coq
GenSized
   |
   |
  Gen   Shrink
    \    /
     \  /
   Arbitrary
```

어떤 타입에 `Gen` 인스턴스와 `Shrink` 인스턴스가 있으면 `Arbitrary` 인스턴스도 자동으로 생깁니다.

```coq (links := 27)
#[export] Declare Instance ArbitraryOfGenShrink :
  ∀ {A} `{Gen A} `{Shrink A}, Arbitrary A.
```

# 검사기
%%%
tag := "QuickChickInterface-lab122"
file := "Checkers"
number := false
%%%

## 기본 정의
%%%
tag := "QuickChickInterface-lab123"
number := false
%%%

`Checker`는 QuickChick 속성의 불투명한 타입입니다.

```coq (links := 28)
Parameter Checker : Type.
```

`Checkable` 클래스는 타입 A 를 검사할 수 있음을 나타냅니다.

```coq
Class Checkable (A : Type) : Type :=
  {
    checker : A → Checker
  }.
```

불리언 검사기는 항상 통과하거나 항상 실패합니다.

```coq (links := 29)
#[export] Declare Instance testBool : Checkable bool.
```

unit 검사기는 항상 폐기됩니다(즉, 쓸모없는 테스트를 나타냅니다). 예를 들어 "함의 `Checker`" 조합자 `==>`를 구현할 때 쓰입니다.

```coq (links := 30)
#[export] Declare Instance testUnit : Checkable unit.
```

출력 가능한 `A` 값들의 생성기가 주어지면 `Checker`를 만듭니다.

```coq (links := 31)
Parameter forAll :
  ∀ {A prop : Type} `{Checkable prop} `{Show A}
         (gen : G A)  (pf : A → prop), Checker.
```

생성된 값이 생성기의 의미론에 속한다는 증거를 함께 제공하는 `forAll`의 변형입니다. (이런 증거는 범위가 제한된 정수처럼 의존 타입을 가진 데이터를 만들 때 유용할 수 있습니다.)

```coq (links := 32)
Parameter forAllProof :
  ∀ {A prop : Type} `{Checkable prop} `{Show A}
         (gen : G A)  (pf : ∀ (x : A), semGen gen x → prop), Checker.
```

출력 가능한 `A` 값들의 생성기와 축소기가 주어지면 `Checker`를 만듭니다.

```coq (links := 33)
Parameter forAllShrink :
  ∀ {A prop : Type} `{Checkable prop} `{Show A}
         (gen : G A) (shrinker : A → list A) (pf : A → prop), Checker.
```

`A`에 대한 (`Show`, `Gen`, `Shrink`) 인스턴스를 함수 `A` -> prop 에 대한 `Checker`로 끌어올립니다. 이 덕분에 (예컨대 `foo` `:=` `fun` `x` `⇒` `x` `>?` `0` 같은 예시 속성에 대해) `QuickChick` `(forAllShrink` `arbitrary` `shrink` `foo)` 대신 `QuickChick` `foo`라고 쓸 수 있습니다.

```coq (links := 34)
#[export] Declare Instance testFun :
  ∀ {A prop : Type} `{Show A} `{Arbitrary A} `{Checkable prop},
    Checkable (A → prop).
```

곱도 같은 방식으로 끌어올립니다.

```coq (links := 35)
#[export] Declare Instance testProd :
  ∀ {A : Type} {prop : A → Type} `{Show A} `{Arbitrary A}
         `{∀ x : A, Checkable (prop x)},
    Checkable (∀ (x : A), prop x).
```

다형적 함수는 'nat' 으로 인스턴스화해서 끌어올립니다. :-)

```coq (links := 36)
#[export] Declare Instance testPolyFun :
  ∀ {prop : Type → Type} `{Checkable (prop nat)},
    Checkable (∀ T, prop T).
```

## 검사기 조합자
%%%
tag := "QuickChickInterface-lab124"
number := false
%%%

속성이 실패하면 지정한 문자열을 출력합니다.

```coq (links := 37)
Parameter whenFail :
  ∀ {prop : Type} `{Checkable prop} (str : string), prop → Checker.
```

속성이 실패해야 한다는 기대를 기록합니다. 즉, 모든 테스트가 성공하면 이 속성은 실패합니다.

```coq (links := 38)
Parameter expectFailure :
  ∀ {prop: Type} `{Checkable prop} (p: prop), Checker.
```

모든 테스트에 걸친 통계를 수집합니다.

```coq (links := 39)
Parameter collect :
  ∀ {A prop : Type} `{Show A} `{Checkable prop} (x : A),
    prop → Checker.
```

실패 이유를 설정합니다. 축소 결과는 이 태그를 보존할 때만 유효한 것으로 칩니다.

```coq (links := 40)
Parameter tag :
  ∀ {prop : Type} `{Checkable prop} (t : string), prop → Checker.
```

검사기 리스트의 논리곱 / 논리합을 만듭니다.

```coq (links := 41)
Parameter conjoin : ∀ (l : list Checker), Checker.
Parameter disjoin : ∀ (l : list Checker), Checker.
```

조건부 속성에 대한 검사기를 정의합니다. 유효하지 않은 생성 입력(전건이 실패하는 입력)은 폐기됩니다.

```coq (links := 42)
Parameter implication :
  ∀ {prop : Type} `{Checkable prop} (b : bool) (p : prop), Checker.
```

함의를 위한 표기법입니다. 다른 라이브러리의 여러 표기법과 충돌하므로 별도의 모듈에 들어 있습니다. 모듈 두 개를 가져올 필요가 없도록, 이 모듈에는 위에서 본 생성기 조합자용 표기법도 포함되어 있다는 점에 유의하세요.

```coq (links := 43)
Module QcNotation.
  Export QcDefaultNotation.

  Notation "x ==> y" :=
    (implication x y) (at level 55, right associativity)
    : Checker_scope.
End QcNotation.
```

# 결정 가능성
%%%
tag := "QuickChickInterface-lab125"
file := "Decidability"
number := false
%%%

## `Dec` 타입클래스
%%%
tag := "QuickChickInterface-lab126"
number := false
%%%

ssreflect 의 'decidable' 을 이용한 결정 가능성 타입클래스입니다.

```coq
Class Dec (P : Prop) : Type := { dec : decidable P }.
```

결정 가능한 속성은 Checkable 입니다.

```coq (links := 44)
#[export] Declare Instance testDec {P} `{H : Dec P} : Checkable P.
```

논리 조합자 인스턴스입니다.

```coq (links := 45)
#[export] Declare Instance Dec_neg {P} {H : Dec P} : Dec (¬ P).
#[export] Declare Instance Dec_conj {P Q} {H : Dec P} {I : Dec Q} : Dec (P ∧ Q).
#[export] Declare Instance Dec_disj {P Q} {H : Dec P} {I : Dec Q} : Dec (P ∨ Q).
```

결정 가능한 명제를 `bool`로 강제 변환하는 편리한 표기법입니다.

```coq (links := 46)
Notation "P '?'" := (match (@dec P _) with
                     | left _ ⇒ true
                     | right _ ⇒ false
                     end) (at level 100).
```

## `Dec_Eq` 타입클래스
%%%
tag := "QuickChickInterface-lab127"
number := false
%%%

```coq
Class Dec_Eq (A : Type) :=
  {
    dec_eq : ∀ (x y : A), decidable (x = y)
  }.
```

Dec 를 위한 자동화와 변환입니다.

```coq (links := 47)
#[export] Declare Instance Eq__Dec {A} `{H : Dec_Eq A} (x y : A) : Dec (x = y).
```

동등성 판정은 테스트에서 매우 흔히 필요하므로, QuickChick 은 `Dec` `(x` `=` `y)` 꼴의 인스턴스를 정의할 수 있는 택틱을 제공합니다.

```coq
Ltac dec_eq.
```

QuickChick 은 흔히 쓰는 결정 가능 인스턴스들도 `Dec` 타입클래스로 끌어올립니다.

```coq (links := 48)
#[export] Declare Instance Dec_eq_bool (x y : bool) : Dec (x = y).
#[export] Declare Instance Dec_eq_nat (m n : nat) : Dec (m = n).
#[export] Declare Instance Dec_eq_opt (A : Type) (m n : option A)
`{_ : ∀ (x y : A), Dec (x = y)} : Dec (m = n).
#[export] Declare Instance Dec_eq_prod (A B : Type) (m n : A × B)
`{_ : ∀ (x y : A), Dec (x = y)}
`{_ : ∀ (x y : B), Dec (x = y)}
: Dec (m = n).
#[export] Declare Instance Dec_eq_list (A : Type) (m n : list A)
`{_ : ∀ (x y : A), Dec (x = y)} : Dec (m = n).

#[export] Declare Instance Dec_ascii (m n : Ascii.ascii) : Dec (m = n).
#[export] Declare Instance Dec_string (m n : string) : Dec (m = n).
```

# 인스턴스 자동 유도
%%%
tag := "QuickChickInterface-lab128"
file := "Automatic-Instance-Derivation"
number := false
%%%

QuickChick 은 단순한 타입에 대해 타입클래스 인스턴스를 자동으로 유도할 수 있게 해 줍니다.

```coq
Derive <class> for T.
```

여기서 `<class>`는 `GenSized`, `Shrink`, `Arbitrary`, `Show` 중 하나여야 하고, `T`는 귀납적으로 정의된 데이터 타입(Haskell 이나 OCaml 의 데이터 타입을 떠올리면 됩니다)이어야 합니다.

여러 클래스를 한꺼번에 유도하려면 이렇게 씁니다.

```coq
Derive (<class>,...,<class>) for T.
```

QuickChick 은 귀납적 관계 형태의 사전 조건을 만족하는 생성기도 자동으로 유도할 수 있습니다.

Derive ArbitrarySizedSuchThat for (fun x => P x₁ ... x .... xn).

<P>는 귀납적으로 정의된 관계여야 합니다. <x>는 생성할 함수입니다. <x₁...xn>은 (암묵적으로 전칭 양화된) 변수 이름들입니다.

QuickChick 은 자신이 유도한 생성기의 정확성 증명까지 자동으로 유도할 수 있습니다! 더 알고 싶다면 다음을 참고하세요.

* 넓은 범위의 귀납적 관계에 대해 QuickChick 생성기를 유도하는 방법을 다룬 논문입니다. [https://lemonidas.github.io/pdf/GeneratingGoodGenerators.pdf](https://lemonidas.github.io/pdf/GeneratingGoodGenerators.pdf)

* Leo 의 박사 학위 논문입니다. [https://lemonidas.github.io/pdf/Leo-PhD-Thesis.pdf](https://lemonidas.github.io/pdf/Leo-PhD-Thesis.pdf)

* examples/DependentTest.v

# 최상위 명령과 설정
%%%
tag := "QuickChickInterface-lab129"
file := "Top-level-Commands-and-Settings"
number := false
%%%

QuickChick 은 생성기에서 표본을 뽑고, 속성을 테스트하고, 유용한 타입클래스 인스턴스를 유도하는 최상위 명령들을 제공합니다.

`Sample` 명령은 생성기에서 표본을 뽑습니다. 인자 `g`는 출력 가능한 어떤 타입 `A`에 대해 타입 `G` `A`를 가져야 합니다.

```coq
Sample g.
```

주된 테스트 명령인 `QuickChick`은 테스트를 실행합니다. 인자 `prop`는 `Checkable`의 인스턴스인 타입에 속해야 합니다.

```coq
QuickChick prop.
```

QuickChick 은 인자를 이용해 실행 방식을 조정합니다.

```coq (links := 49)
Record Args :=
  MkArgs
    {
      (* 테스트를 다시 실행합니다. *)
      (* 기본값: None *)
      replay     : option (RandomSeed × nat);
      (* 실행할 성공 테스트의 최대 개수. *)
      (* 기본값: 10000 *)
      maxSuccess : nat;
      (* 허용할 폐기 횟수의 최댓값. *)
      (* 기본값: 20000 *)
      maxDiscard : nat;
      (* 종료하기 전에 수행할 축소 횟수의 최댓값. *)
      (* 기본값 : 1000 *)
      maxShrinks : nat;
      (* 생성할 항의 최대 크기(깊이). *)
      (* 기본값 : 7 *)
      maxSize    : nat;
      (* 출력의 자세함. 참고: 별로 하는 일은 없습니다... *)
      (* 기본값 true. *)
      chatty     : bool
    }.
```

레코드를 갱신하는 대신 추출 상수를 덮어써야 합니다.

```coq
Extract Constant defNumTests    ⇒ "10000".
Extract Constant defNumDiscards ⇒ "(2 * defNumTests)".
Extract Constant defNumShrinks  ⇒ "1000".
Extract Constant defSize        ⇒ "7".
```

# `quickChick` 명령줄 도구
%%%
tag := "QuickChickInterface-lab130"
file := "The-quickChick-Command-Line-Tool"
number := false
%%%

QuickChick 에는 다음 기능을 지원하는 명령줄 도구가 딸려 있습니다.

* 테스트의 일괄 처리, 컴파일, 실행

* 변이 테스팅

* 테스트와 변이체의 섹션 나누기

느낌표로 시작하는 주석은 QuickChick 명령줄 도구의 파서에게 특별한 의미를 가지며, 테스트나 섹션이나 변이체를 나타냅니다.

## 테스트 어노테이션
%%%
tag := "QuickChickInterface-lab131"
number := false
%%%

테스트 어노테이션(annotation)은 `QuickChick` 명령을 느낌표가 붙은 주석으로 감싼 것일 뿐입니다.

```coq
(*! QuickChick prop. *)
```

이렇게 표시된 테스트만 처리됩니다. 속성 이름만 쓸 수 있습니다.

## 변이체 어노테이션
%%%
tag := "QuickChickInterface-lab132"
number := false
%%%

변이체 어노테이션은 네 부분으로 이루어집니다. 먼저 변이체의 시작을 나타내는 어노테이션 `! *)`이 옵니다. 그 뒤에 실제 코드가 이어집니다. 다음으로, 변이체 이름에 해당하는 어노테이션을 (느낌표 두 개가 붙은 주석 안에) 선택적으로 넣을 수 있습니다. 마지막으로, 일반적인 어노테이션 주석 안에 변이들의 목록을 넣을 수 있습니다. 각 변이체는 원래 코드 자리에 구문적으로 그대로 치환해 넣을 수 있어야 합니다.

```coq
(*! *)
Normal code
(*!! mutant-name *)
(*! mutant 1 *)
(*! mutant 2 *)
... etc ...
```

## 섹션 어노테이션
%%%
tag := "QuickChickInterface-lab133"
number := false
%%%

규모가 큰 개발을 더 잘 정리하기 위해 여러 테스트와 변이체를 섹션으로 묶을 수 있습니다. 섹션 어노테이션은 섹션의 시작을 정의하는 하나의 어노테이션이며, 섹션은 다음 섹션이 나오거나 파일이 끝날 때까지 이어집니다.

```coq
(*! Section section-name *)
```

선택적으로 extends 절을 넣을 수도 있습니다.

```coq
(*! Section section-name *)(*! extends other-section-name *)
```

이는 지금 정의하는 섹션이 `other-section-name`의 모든 테스트와 변이체도 포함한다는 뜻입니다.

## 명령줄 도구 플래그
%%%
tag := "QuickChickInterface-lab134"
number := false
%%%

QuickChick 명령줄 도구에는 다음 옵션을 넘길 수 있습니다.

* `-s` `<section>`: 어느 섹션의 속성과 변이체를 테스트할지 지정합니다

* `-v`: 디버깅을 위한 상세 출력 모드

* `-failfast`: 문제가 발견되는 즉시 멈춥니다

* `-color`: ANSI 호환 터미널에서 색을 사용합니다

* `-cmd` `<command>`: 현재 디렉터리를 컴파일할 때 `make`가 아닌 다른 컴파일 명령을 쓴다면 그 명령

* `-top` `<name>`: 최상위 논리 모듈의 이름을 지정합니다. `_CoqProject`의 `-Q` 또는 `-R` 지시어에 쓴 이름이나, 기본값인 `Top`과 같아야 합니다

* `-ocamlbuild` `<args>`: 추출된 코드를 컴파일할 때 ocamlbuild 에 넘겨야 하는 인자(예를 들어 링크할 라이브러리)

* `-nobase`: 기본 변이체를 테스트하지 않으려면 이 옵션을 넘깁니다

* `-m` `<number>`: 특정 id 번호를 가진 변이체만 테스트하려면 이 옵션을 넘깁니다

* `-tag` `<name>`: 특정 태그를 가진 변이체만 테스트하려면 이 옵션을 넘깁니다

* `-include` `<name>`: 컴파일에 포함할 a 를 지정합니다

* `-exclude` `<names>`: 컴파일에서 제외할 파일을 지정합니다. 반드시 마지막 인자로 넘겨야 합니다.

```coq (links := 50)
End QuickChickSig.

(* 2026-08-24 10:31 *)
```

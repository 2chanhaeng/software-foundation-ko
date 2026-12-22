import VersoManual
import SFVerso
import LF.Poly.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Poly: 다형성과 고차 함수" =>
%%%
tag := "Poly"
file := "Poly"
number := false
%%%

```coq (links := 1)
From LF Require Export Lists.
```

# 다형성
%%%
tag := "Poly-lab118"
file := "Polymorphism"
number := false
%%%

이 장에서는 함수형 프로그래밍의 기본 개념을 계속해서 다룹니다. 이번 장에서 새로 등장하는 핵심 아이디어는 함수를 그 함수가 다루는 데이터의 타입에 대해 추상화하는 _다형성(polymorphism)_, 그리고 함수를 데이터로 다루는 _고차 함수(higher-order function)_입니다. 먼저 다형성부터 살펴봅시다.

## 다형적 리스트
%%%
tag := "Poly-lab119"
number := false
%%%

지난 장에서는 숫자만 담는 리스트를 다루었습니다. 하지만 쓸모 있는 프로그램이라면 당연히 다른 타입의 원소를 담는 리스트, 예를 들어 불리언의 리스트나 리스트의 리스트 같은 것도 다룰 수 있어야 합니다. 이런 리스트마다 새로운 귀납 데이터 타입을 하나씩 정의하는 방법도 _있기는_ 합니다. 예를 들면 이렇게요...

```coq (links := 2)
Inductive boollist : Type :=
  | bool_nil
  | bool_cons (b : bool) (l : boollist).
```

... 하지만 이렇게 하면 금세 지겨워집니다. 데이터 타입마다 생성자 이름을 새로 지어내야 할 뿐 아니라, 더 나쁜 것은 새 정의를 만들 때마다 리스트를 다루는 모든 함수(`length`, `app`, `rev` 등)와 그 함수들의 모든 성질(`rev_length`, `app_assoc` 등)도 새로 정의해야 한다는 점입니다.

이런 반복을 피할 수 있도록 Rocq는 _다형적_ 귀납 타입 정의를 지원합니다. 예를 들어 다음은 _다형적 리스트_ 데이터 타입입니다.

```coq (links := 3)
Inductive list (X:Type) : Type :=
  | nil
  | cons (x : X) (l : list X).
```

이 정의는 앞 장의 `natlist` 정의와 똑같은데, 다만 `cons` 생성자의 `nat` 인자가 임의의 타입 `X`로 바뀌었고, 첫 줄의 함수 머리에 `X`에 대한 바인딩이 추가되었으며, 생성자 타입에 나오던 `natlist`가 `list` `X`로 바뀌었다는 점만 다릅니다. 이제 `natlist` 대신 `list` `nat`이라고 쓸 수 있습니다.

그렇다면 `list` 자체는 어떤 종류의 것일까요? `list`의 정의를 `Type`에서 `Inductive` 정의로 가는 _함수_라고 생각하면 이해하기 좋습니다. 더 간단히 말하면 `list`는 `Type`에서 `Type`으로 가는 함수입니다. 어떤 특정한 타입 `X`에 대해, 타입 `list` `X`는 원소의 타입이 `X`인 리스트들을 `Inductive`로 정의한 집합입니다.

```coq (links := 4)
Check list : Type → Type.
```

`list` 정의에 있는 `X`는 자동으로 생성자 `nil`과 `cons`의 매개변수가 됩니다. 즉 이제 `nil`과 `cons`는 다형적 생성자이며, 이들을 사용할 때는 만들려는 리스트의 타입을 첫 번째 인자로 넘겨 주어야 합니다. 예를 들어 `nil` `nat`은 타입이 `nat`인 빈 리스트입니다.

```coq (links := 5)
Check (nil nat) : list nat.
```

마찬가지로 `cons` `nat`은 타입이 `nat`인 원소를 타입이 `list` `nat`인 리스트에 추가합니다. 다음은 자연수 3 하나만 담은 리스트를 만드는 예입니다.

```coq (links := 6)
Check (cons nat 3 (nil nat)) : list nat.
```

`nil`의 타입은 무엇일까요? 정의에서 타입 `list` `X`를 읽어 낼 수는 있지만, 이렇게 하면 `list`의 매개변수인 `X`에 대한 바인딩이 빠집니다. `Type` `→` `list` `X`로는 `X`가 무엇을 뜻하는지 설명되지 않습니다. `(X` `:` `Type)` `→` `list` `X`가 좀 더 가깝습니다. Rocq에서는 이런 상황을 `∀` `X` `:` `Type,` `list` `X`로 표기합니다.

```coq (links := 7)
Check nil : ∀ X : Type, list X.
```

마찬가지로 정의에서 보이는 `cons`의 타입은 `X` `→` `list` `X` `→` `list` `X`처럼 생겼지만, 위와 같은 방식으로 `X`의 뜻을 밝혀 주면 타입은 `∀` `X,` `X` `→` `list` `X` `→` `list` `X`가 됩니다.

```coq (links := 8)
Check cons : ∀ X : Type, X → list X → list X.
```

(표기법에 관한 여담: .v 파일에서는 "forall" 양화사를 글자로 풀어 씁니다. 이에 대응하는 HTML 파일에서는(그리고 일부 IDE에서는 화면 표시 설정에 따라 .v 파일을 보여 줄 때도) `∀`를 보통 수학에서 쓰는 "거꾸로 된 A" 기호로 조판하지만, 몇몇 곳에서는 여전히 "forall"이라고 풀어 쓴 형태가 보일 것입니다. 이는 조판상의 특이점일 뿐이며 뜻에는 아무런 차이가 없습니다.)

리스트 생성자를 쓸 때마다 매번 타입 인자를 넘겨야 한다면 꽤 번거로울 것입니다. 이런 표기 부담을 줄이는 방법은 곧 살펴보겠습니다.

```coq (links := 9)
Check (cons nat 2 (cons nat 1 (nil nat)))
      : list nat.
```

이제 앞에서 작성했던 리스트 처리 함수들을 모두 다형적인 버전으로 다시 만들 수 있습니다. 예를 들어 `repeat` 함수는 다음과 같습니다.

```coq (links := 10)
Fixpoint repeat (X : Type) (x : X) (count : nat) : list X :=
  match count with
  | 0 ⇒ nil X
  | S count' ⇒ cons X x (repeat X x count')
  end.
```

`nil`, `cons`와 마찬가지로 `repeat`도 먼저 타입에 적용하고, 그다음 그 타입의 원소(와 숫자)에 적용해서 사용할 수 있습니다.

```coq (links := 11)
Example test_repeat1 :
  repeat nat 4 2 = cons nat 4 (cons nat 4 (nil nat)).
Proof. reflexivity. Qed.
```

`repeat` 함수로 다른 종류의 리스트를 만들려면 알맞은 타입 매개변수로 인스턴스화하기만 하면 됩니다.

```coq (links := 12)
Example test_repeat2 :
  repeat bool false 1 = cons bool false (nil bool).
Proof. reflexivity. Qed.
```

### 연습문제: 별 2개, 표준, 선택 (mumble\_grumble)
%%%
tag := "Poly-lab120"
number := false
%%%

다음 두 귀납적으로 정의된 타입을 생각해 봅시다.

```coq (links := 13)
Module MumbleGrumble.

Inductive mumble : Type :=
  | a
  | b (x : mumble) (y : nat)
  | c.

Inductive grumble (X:Type) : Type :=
  | d (m : mumble)
  | e (x : X).
```

다음 중 어떤 타입 `X`에 대해 `grumble` `X`의 타입이 올바른 원소인 것은 무엇일까요? (각 줄에 YES 또는 NO를 적으세요.)

* `d` `(b` `a` `5)`

* `d` `mumble` `(b` `a` `5)`

* `d` `bool` `(b` `a` `5)`

* `e` `bool` `true`

* `e` `mumble` `(b` `c` `0)`

* `e` `bool` `(b` `c` `0)`

* `c`

```coq (links := 14)
(* 여기를 채우세요 *)
End MumbleGrumble.
☐
```

### 타입 표기 추론
%%%
tag := "Poly-lab121"
number := false
%%%

`repeat`의 정의를 다시 써 보되, 이번에는 인자의 타입을 하나도 지정하지 않겠습니다. 그래도 Rocq가 받아들일까요?

```coq (links := 15)
Fixpoint repeat' X x count : list X :=
  match count with
  | 0        ⇒ nil X
  | S count' ⇒ cons X x (repeat' X x count')
  end.
```

받아들입니다. Rocq가 `repeat'`에 어떤 타입을 부여했는지 봅시다...

```coq (links := 16)
Check repeat'
  : ∀ X : Type, X → nat → list X.
Check repeat
  : ∀ X : Type, X → nat → list X.
```

`repeat` 함수와 정확히 같은 타입입니다. Rocq는 _타입 추론_을 사용해서 `X`, `x`, `count`가 쓰이는 방식으로부터 각각의 타입이 무엇이어야 하는지 알아낼 수 있었습니다. 예를 들어 `X`는 `cons`의 인자로 쓰이는데, `cons`는 첫 번째 인자로 `Type`을 기대하므로 `X`는 `Type`이어야 합니다. 또 `count`를 `0` 및 `S`와 매칭하므로 `count`는 `nat`이어야 합니다. 나머지도 이런 식입니다.

이 강력한 기능 덕분에 모든 곳에 타입 표기를 명시적으로 쓸 필요는 없습니다. 하지만 명시적인 타입 표기는 문서 역할도 하고 실수를 잡아 주는 점검 수단으로도 꽤 유용하므로, 이 책에서는 대부분의 경우 계속 타입 표기를 쓰겠습니다.

### 타입 인자 합성
%%%
tag := "Poly-lab122"
number := false
%%%

다형적 함수를 사용하려면 다른 인자들과 함께 하나 이상의 타입도 넘겨 주어야 합니다. 예를 들어 위의 `repeat` 함수 본문에 있는 재귀 호출은 타입 `X`를 넘겨야 합니다. 하지만 `repeat`의 두 번째 인자가 `X`의 원소이므로 첫 번째 인자는 `X`일 수밖에 없다는 것이 너무나 뻔해 보입니다. 굳이 이것을 명시적으로 써야 할 이유가 있을까요?

다행히 Rocq에서는 이런 중복을 피할 수 있습니다. 어떤 타입 인자든 그 자리에 "구멍" `_` 기호를 쓸 수 있는데, 이는 "여기에 무엇이 들어가야 하는지 직접 알아내 주세요"라는 뜻으로 읽으면 됩니다. 더 정확히 말하면, Rocq는 `_` 기호를 만나면 그 자리에서 얻을 수 있는 모든 정보, 즉 적용되는 함수의 타입, 다른 인자들의 타입, 그리고 그 적용이 나타나는 문맥이 기대하는 타입을 _단일화(unification)_하여 `_` 자리를 어떤 구체적인 타입으로 바꿔야 할지 결정하려고 시도합니다.

이것은 타입 표기 추론과 비슷하게 들릴 수 있는데, 실제로 두 절차는 같은 내부 메커니즘에 기반합니다. 함수의 일부 인자의 타입을 다음과 같이 그냥 생략하는 대신

```coq
repeat' X x count : list X :=
```

그 타입들을 구멍으로 바꿔서

```coq
repeat' (X : _) (x : _) (count : _) : list X :=
```

Rocq에게 빠진 정보를 추론해 보라고 지시할 수도 있습니다.

구멍을 사용하면 `repeat` 함수를 다음과 같이 쓸 수 있습니다.

```coq (links := 17)
Fixpoint repeat'' X x count : list X :=
  match count with
  | 0        ⇒ nil _
  | S count' ⇒ cons _ x (repeat'' _ x count')
  end.
```

이 경우에는 `X` 대신 `_` 기호를 써서 크게 절약되는 것은 없습니다. 하지만 많은 경우 타자 수와 가독성 양쪽에서 그 차이가 결코 작지 않습니다. 예를 들어 숫자 `1`, `2`, `3`을 담은 리스트를 적고 싶다고 해 봅시다. 이렇게 쓰는 대신...

```coq (links := 18)
Definition list123 :=
  cons nat 1 (cons nat 2 (cons nat 3 (nil nat))).
```

...구멍을 사용해서 이렇게 쓸 수 있습니다.

```coq (links := 19)
Definition list123' :=
  cons _ 1 (cons _ 2 (cons _ 3 (nil _))).
```

### 암묵적 인자
%%%
tag := "Poly-lab123"
number := false
%%%

사실 한 걸음 더 나아가, 어떤 함수의 타입 인자를 _항상_ 추론하라고 Rocq에게 알려 주면 대부분의 경우 `_`조차 쓰지 않아도 됩니다.

`Arguments` 지시어에는 함수(또는 생성자)의 이름을 적고, 이어서 암묵적으로 다룰 (앞쪽) 인자 이름들을 각각 중괄호로 감싸서 나열합니다.

```coq (links := 20)
Arguments nil {X}.
Arguments cons {X}.
Arguments repeat {X}.
```

이제 위 예에서 타입 인자를 전혀 넘기지 않아도 됩니다.

```coq (links := 21)
Definition list123'' := cons 1 (cons 2 (cons 3 nil)).
```

또는 함수를 정의할 때 인자를 괄호 대신 중괄호로 감싸서 그 인자를 암묵적이라고 선언할 수도 있습니다. 예를 들면 다음과 같습니다.

```coq (links := 22)
Fixpoint repeat''' {X : Type} (x : X) (count : nat) : list X :=
  match count with
  | 0        ⇒ nil
  | S count' ⇒ cons x (repeat''' x count')
  end.
```

(`repeat'''`의 재귀 호출에도 타입 인자를 넘길 필요가 없었다는 점에 유의하세요. 실제로 Rocq가 그 인자를 기대하지 않으므로, 넘기면 오히려 잘못된 것이 됩니다.)

이 책에서는 가능하면 후자의 방식을 쓰겠지만, `Inductive` 생성자에 대해서는 계속 명시적인 `Argument` 선언을 사용하겠습니다. 귀납 타입의 매개변수를 암묵적으로 표시하면 그 생성자들뿐 아니라 타입 자체에 대해서도 암묵적이 되기 때문입니다. 예를 들어 `list` 타입을 다음과 같이 다르게 정의한 경우를 생각해 봅시다.

```coq (links := 23)
Inductive list' {X:Type} : Type :=
  | nil'
  | cons' (x : X) (l : list').
```

`X`가 `list'` 자체를 포함한 귀납적 정의 _전체_에 대해 암묵적으로 선언되었기 때문에, 이제는 숫자의 리스트든 불리언의 리스트든 그 밖의 무엇의 리스트든 `list'` `nat`이나 `list'` `bool` 등으로 쓰지 못하고 그냥 `list'`만 써야 합니다. 이는 지나친 처사입니다.

마지막으로 몇 가지 다른 표준 리스트 함수를 새로운 다형적 리스트에 맞게 다시 구현해 봅시다...

```coq (links := 24)
Fixpoint app {X : Type} (l₁ l₂ : list X) : list X :=
  match l₁ with
  | nil      ⇒ l₂
  | cons h t ⇒ cons h (app t l₂)
  end.

Fixpoint rev {X:Type} (l:list X) : list X :=
  match l with
  | nil      ⇒ nil
  | cons h t ⇒ app (rev t) (cons h nil)
  end.

Fixpoint length {X : Type} (l : list X) : nat :=
  match l with
  | nil ⇒ 0
  | cons _ l' ⇒ S (length l')
  end.

Example test_rev1 :
  rev (cons 1 (cons 2 nil)) = (cons 2 (cons 1 nil)).
Proof. reflexivity. Qed.

Example test_rev2:
  rev (cons true nil) = cons true nil.
Proof. reflexivity. Qed.

Example test_length1: length (cons 1 (cons 2 (cons 3 nil))) = 3.
Proof. reflexivity. Qed.
```

### 타입 인자를 명시적으로 넘기기
%%%
tag := "Poly-lab124"
number := false
%%%

인자를 암묵적으로 선언할 때 생기는 작은 문제 하나는, 가끔 Rocq가 타입 인자를 결정하기에 충분한 정보를 그 자리에서 얻지 못한다는 것입니다. 이럴 때는 이번만은 인자를 명시적으로 넘기겠다고 Rocq에게 알려 주어야 합니다. 예를 들어 다음과 같이 썼다고 해 봅시다.

```coq (links := 25)
Fail Definition mynil := nil.
```

(`Definition` 앞에 붙은 `Fail` 한정자는 _어떤_ 명령에든 쓸 수 있으며, 그 명령을 실행하면 정말로 실패하는지 확인하는 데 사용합니다. 명령이 실제로 실패하면 Rocq는 해당 오류 메시지를 출력하지만 파일의 나머지 부분은 계속 처리합니다.)

여기서 Rocq는 `nil`에 어떤 타입 인자를 넘겨야 할지 모르기 때문에 오류를 냅니다. 명시적인 타입 선언을 붙여 주면 Rocq를 도울 수 있습니다(그러면 Rocq가 `nil`의 "적용"에 이르렀을 때 쓸 수 있는 정보가 더 많아집니다).

```coq (links := 26)
Definition mynil : list nat := nil.
```

또는 함수 이름 앞에 `@` 기호를 붙여서 `nil`의 암묵적 인자를 해제할 수도 있습니다. 이렇게 하면 `@nil`을 알맞은 타입에 _명시적으로_ 적용할 수 있습니다.

```coq (links := 27)
Check @nil : ∀ X : Type, list X.

Definition mynil' := @nil nat.
```

(여기서 `@` 없이 그냥 `nil` `nat`이라고 쓸 수는 없다는 점에 유의하세요. 위의 `Implicit` `Arguments` 선언 때문에 Rocq는 이제 `nil` `nat`을 `@nil` `?X` `nat`으로 해석합니다. 여기서 `?X`는 암묵적 인자 합성으로 채워져야 할 어떤 알 수 없는 타입입니다.)

```coq (links := 28)
Fail Check (nil nat).
```

인자 합성과 암묵적 인자를 사용하면 앞에서처럼 리스트를 위한 편리한 표기법을 정의할 수 있습니다. 생성자의 타입 인자를 암묵적으로 만들어 두었으므로, 표기법을 사용할 때 Rocq는 이 인자들을 자동으로 추론해야 한다는 것을 압니다.

```coq (links := 29)
Notation "x :: y" := (cons x y)
                     (at level 60, right associativity).
Notation "[ ]" := nil.
Notation "[ x ; .. ; y ]" := (cons x .. (cons y []) ..).
Notation "x ++ y" := (app x y)
                     (at level 60, right associativity).
```

이제 리스트를 바라던 그대로 쓸 수 있습니다.

```coq (links := 30)
Definition list123''' := [1; 2; 3].
```

### 연습문제
%%%
tag := "Poly-lab125"
number := false
%%%

#### 연습문제: 별 2개, 표준 (poly\_exercises)
%%%
tag := "Poly-lab126"
number := false
%%%

다형성을 연습할 수 있도록 `Lists` 장에 있던 것과 똑같은 간단한 연습문제를 몇 개 준비했습니다. 아래 증명을 완성하세요.

```coq (links := 31)
Theorem app_nil_r : ∀ (X : Type), ∀ l : list X,
  l ++ [] = l.
Proof.
  (* 여기를 채우세요 *) Admitted.

Theorem app_assoc : ∀ A (l m n : list A),
  l ++ m ++ n = (l ++ m) ++ n.
Proof.
  (* 여기를 채우세요 *) Admitted.

Lemma app_length : ∀ (X : Type) (l₁ l₂ : list X),
  length (l₁ ++ l₂) = length l₁ + length l₂.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

#### 연습문제: 별 2개, 표준 (more\_poly\_exercises)
%%%
tag := "Poly-lab127"
number := false
%%%

다음은 조금 더 흥미로운 문제들입니다...

```coq (links := 32)
Theorem rev_app_distr: ∀ X (l₁ l₂ : list X),
  rev (l₁ ++ l₂) = rev l₂ ++ rev l₁.
Proof.
  (* 여기를 채우세요 *) Admitted.

Theorem rev_involutive : ∀ X : Type, ∀ l : list X,
  rev (rev l) = l.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 다형적 쌍
%%%
tag := "Poly-lab128"
number := false
%%%

같은 방식으로, 지난 장에서 정의한 숫자 쌍도 흔히 _곱(product)_이라고 부르는 _다형적 쌍_으로 일반화할 수 있습니다.

```coq (links := 33)
Inductive prod (X Y : Type) : Type :=
| pair (x : X) (y : Y).

Arguments pair {X} {Y}.
```

리스트와 마찬가지로 타입 인자를 암묵적으로 만들고, 익숙한 구체적 표기법을 정의합니다.

```coq (links := 34)
Notation "( x , y )" := (pair x y).
```

`Notation` 메커니즘을 사용해 _곱 타입_(즉 쌍의 타입)을 위한 표준 표기법도 정의할 수 있습니다.

```coq (links := 35)
Notation "X * Y" := (prod X Y) : type_scope.
```

(`:` `type_scope`라는 표기는 이 약어를 식을 파싱할 때가 아니라 타입을 파싱할 때만 사용하라고 Rocq에게 알려 줍니다. 이렇게 하면 곱셈 기호와 충돌하지 않습니다.)

처음에는 `(x,y)`와 `X×Y`를 혼동하기 쉽습니다. `(x,y)`는 다른 두 값으로 만든 _값_이고, `X×Y`는 다른 두 타입으로 만든 _타입_이라는 점을 기억하세요. `x`의 타입이 `X`이고 `y`의 타입이 `Y`이면 `(x,y)`의 타입은 `X×Y`입니다.

이제 첫 번째와 두 번째 사영 함수는 여느 함수형 프로그래밍 언어에서와 거의 같은 모습이 됩니다.

```coq (links := 36)
Definition fst {X Y : Type} (p : X × Y) : X :=
  match p with
  | (x, y) ⇒ x
  end.

Definition snd {X Y : Type} (p : X × Y) : Y :=
  match p with
  | (x, y) ⇒ y
  end.
```

다음 함수는 두 리스트를 받아 쌍의 리스트로 합칩니다. 다른 함수형 언어에서는 흔히 `zip`이라고 부르지만, 여기서는 Rocq 표준 라이브러리와 맞추기 위해 `combine`이라고 부릅니다.

```coq (links := 37)
Fixpoint combine {X Y : Type} (lx : list X) (ly : list Y)
           : list (X×Y) :=
  match lx, ly with
  | [], _ ⇒ []
  | _, [] ⇒ []
  | x :: tx, y :: ty ⇒ (x, y) :: (combine tx ty)
  end.
```

### 연습문제: 별 1개, 표준, 선택 (combine\_checks)
%%%
tag := "Poly-lab129"
number := false
%%%

다음 질문에 종이 위에서 답해 보고, 그 답을 Rocq로 확인해 보세요.

* `combine`의 타입은 무엇일까요? (즉 `Check` `@combine`은 무엇을 출력할까요?)

*

  ```coq
  Compute (combine [1;2] [false;false;true;true]).
  ```

  명령은 무엇을 출력할까요?

☐

### 연습문제: 별 2개, 표준, 특히 유용 (split)
%%%
tag := "Poly-lab130"
number := false
%%%

함수 `split`은 `combine`의 오른쪽 역함수입니다. 쌍의 리스트를 받아 리스트의 쌍을 반환합니다. 많은 함수형 언어에서는 이 함수를 `unzip`이라고 부릅니다.

아래 `split`의 정의를 채우세요. 주어진 단위 테스트를 통과하는지 확인하세요.

```coq (links := 38)
Fixpoint split {X Y : Type} (l : list (X×Y)) : (list X) × (list Y)
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Example test_split:
  split [(1,false);(2,false)] = ([1;2],[false;false]).
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```

## 다형적 옵션
%%%
tag := "Poly-lab131"
number := false
%%%

당분간 마지막으로 다룰 다형적 타입은 _다형적 옵션_으로, 앞 장의 `natoption`을 일반화한 것입니다. (표준 라이브러리에 이미 `option`이 정의되어 있고 아래에서 사용하려는 것은 그쪽이므로, 이 정의는 모듈 안에 넣어 둡니다.)

```coq (links := 39)
Module OptionPlayground.

Inductive option (X:Type) : Type :=
  | Some (x : X)
  | None.

Arguments Some {X}.
Arguments None {X}.

End OptionPlayground.
```

이제 `nth_error` 함수를 어떤 타입의 리스트에서든 동작하도록 다시 작성할 수 있습니다.

```coq (links := 40)
Fixpoint nth_error {X : Type} (l : list X) (n : nat)
                   : option X :=
  match l with
  | nil ⇒ None
  | a :: l' ⇒ match n with
               | O ⇒ Some a
               | S n' ⇒ nth_error l' n'
               end
  end.

Example test_nth_error1 : nth_error [4;5;6;7] 0 = Some 4.
Proof. reflexivity. Qed.
Example test_nth_error2 : nth_error [[1];[2]] 1 = Some [2].
Proof. reflexivity. Qed.
Example test_nth_error3 : nth_error [true] 2 = None.
Proof. reflexivity. Qed.
```

### 연습문제: 별 1개, 표준, 선택 (hd\_error\_poly)
%%%
tag := "Poly-lab132"
number := false
%%%

앞 장에 나온 `hd_error` 함수의 다형적 버전의 정의를 완성하세요. 아래의 단위 테스트를 통과하는지 꼭 확인하세요.

```coq (links := 41)
Definition hd_error {X : Type} (l : list X) : option X
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
```

이번에도 암묵적 인자를 강제로 명시적으로 만들려면 함수 이름 앞에 `@` 기호를 붙이면 됩니다.

```coq (links := 42)
Check @hd_error : ∀ X : Type, list X → option X.

Example test_hd_error1 : hd_error [1;2] = Some 1.
 (* 여기를 채우세요 *) Admitted.
Example test_hd_error2 : hd_error  [[1];[2]]  = Some [1].
 (* 여기를 채우세요 *) Admitted.
☐
```

# 데이터로서의 함수
%%%
tag := "Poly-lab133"
file := "Functions-as-Data"
number := false
%%%

대부분의 현대 프로그래밍 언어, 특히 OCaml, Haskell, Racket, Scala, Clojure 등 다른 "함수형" 언어들과 마찬가지로 Rocq도 함수를 일급 시민으로 다룹니다. 즉 함수를 다른 함수에 인자로 넘기거나, 결과로 반환하거나, 자료 구조에 저장하는 등의 일을 할 수 있습니다.

## 고차 함수
%%%
tag := "Poly-lab134"
number := false
%%%

다른 함수를 다루는 함수를 흔히 _고차_ 함수라고 부릅니다. 다음은 간단한 예입니다.

```coq (links := 43)
Definition doit3times {X : Type} (f : X → X) (n : X) : X :=
  f (f (f n)).
```

여기서 인자 `f`는 그 자체로 (`X`에서 `X`로 가는) 함수입니다. `doit3times`의 본문은 `f`를 어떤 값 `n`에 세 번 적용합니다.

```coq (links := 44)
Check @doit3times : ∀ X : Type, (X → X) → X → X.

Example test_doit3times: doit3times minustwo 9 = 3.
Proof. reflexivity. Qed.

Example test_doit3times': doit3times negb true = false.
Proof. reflexivity. Qed.
```

## 필터
%%%
tag := "Poly-lab135"
number := false
%%%

다음은 좀 더 유용한 고차 함수입니다. 이 함수는 `X`의 리스트와 `X`에 대한 _술어_(`X`에서 `bool`로 가는 함수)를 받아서, 리스트를 "걸러" 술어가 `true`를 반환하는 원소만 담은 새 리스트를 내놓습니다.

```coq (links := 45)
Fixpoint filter {X : Type} (test : X→bool) (l : list X) : list X :=
  match l with
  | [] ⇒ []
  | h :: t ⇒
    if test h then h :: (filter test t)
    else filter test t
  end.
```

예를 들어 `filter`를 술어 `even`과 숫자 리스트 `l`에 적용하면 `l`의 원소 중 짝수만 담은 리스트를 반환합니다.

```coq (links := 46)
Example test_filter1: filter even [1;2;3;4] = [2;4].
Proof. reflexivity. Qed.

Definition length_is_1 {X : Type} (l : list X) : bool :=
  (length l) =? 1.

Example test_filter2:
    filter length_is_1
           [ [1; 2]; [3]; [4]; [5;6;7]; []; [8] ]
  = [ [3]; [4]; [8] ].
Proof. reflexivity. Qed.
```

`filter`를 사용하면 {ref "Lists"}[Lists] 장의 `countoddmembers` 함수를 간결하게 다시 쓸 수 있습니다.

```coq (links := 47)
Definition countoddmembers' (l : list nat) : nat :=
  length (filter odd l).

Example test_countoddmembers'1:   countoddmembers' [1;0;3;1;4;5] = 4.
Proof. reflexivity. Qed.
Example test_countoddmembers'2:   countoddmembers' [0;2;4] = 0.
Proof. reflexivity. Qed.
Example test_countoddmembers'3:   countoddmembers' nil = 0.
Proof. reflexivity. Qed.
```

## 익명 함수
%%%
tag := "Poly-lab136"
number := false
%%%

바로 위의 예에서 `filter`에 인자로 넘기려는 목적 하나 때문에 `length_is_1`이라는 함수를 정의하고 이름까지 붙여야 했던 것은 좀 아쉽다고 할 만합니다. 아마 다시는 쓸 일이 없을 함수니까요. 실제로 고차 함수를 사용하다 보면 다시는 쓰지 않을 "일회용" 함수를 인자로 넘기고 싶을 때가 _자주_ 있는데, 그런 함수마다 일일이 이름을 붙여야 한다면 번거로울 것입니다.

다행히 더 좋은 방법이 있습니다. 함수를 최상위 수준에서 선언하거나 이름을 붙이지 않고도 "그 자리에서" 만들 수 있습니다.

```coq (links := 48)
Example test_anon_fun':
  doit3times (fun n ⇒ n × n) 2 = 256.
Proof. reflexivity. Qed.
```

식 `(fun` `n` `⇒` `n` `×` `n)`은 "숫자 `n`이 주어지면 `n` `×` `n`을 내놓는 함수"라고 읽을 수 있습니다.

다음은 앞의 `filter` 예를 익명 함수를 사용하도록 다시 쓴 것입니다.

```coq (links := 49)
Example test_filter2':
    filter (fun l ⇒ (length l) =? 1)
           [ [1; 2]; [3]; [4]; [5;6;7]; []; [8] ]
  = [ [3]; [4]; [8] ].
Proof. reflexivity. Qed.
```

### 연습문제: 별 2개, 표준 (filter\_even\_gt₇)
%%%
tag := "Poly-lab137"
number := false
%%%

(`Fixpoint` 대신) `filter`를 사용해서, 자연수 리스트를 입력으로 받아 짝수이면서 7보다 큰 수만 담은 리스트를 반환하는 Rocq 함수 `filter_even_gt₇`을 작성하세요.

```coq (links := 50)
Definition filter_even_gt₇ (l : list nat) : list nat
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Example test_filter_even_gt7_1 :
  filter_even_gt₇ [1;2;6;9;10;3;12;8] = [10;12;8].
 (* 여기를 채우세요 *) Admitted.

Example test_filter_even_gt7_2 :
  filter_even_gt₇ [5;2;6;19;129] = [].
 (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 3개, 표준 (partition)
%%%
tag := "Poly-lab138"
number := false
%%%

`filter`를 사용해서 Rocq 함수 `partition`을 작성하세요. 이 함수는 집합 `X`, 타입이 `X` `→` `bool`인 술어, 그리고 `list` `X`를 받아서 리스트의 쌍을 반환해야 합니다. 쌍의 첫 번째 원소는 원래 리스트에서 테스트를 만족하는 원소들로 이루어진 부분 리스트이고, 두 번째 원소는 테스트를 통과하지 못한 원소들로 이루어진 부분 리스트입니다. 두 부분 리스트에서 원소의 순서는 원래 리스트에서의 순서와 같아야 합니다.

```coq (links := 51)
Definition partition {X : Type}
                     (test : X → bool)
                     (l : list X)
                   : list X × list X
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Example test_partition1: partition odd [1;2;3;4;5] = ([1;3;5], [2;4]).
(* 여기를 채우세요 *) Admitted.
Example test_partition2: partition (fun x ⇒ false) [5;9;0] = ([], [5;9;0]).
(* 여기를 채우세요 *) Admitted.
☐
```

## 맵
%%%
tag := "Poly-lab139"
number := false
%%%

또 하나의 편리한 고차 함수로 `map`이 있습니다.

```coq (links := 52)
Fixpoint map {X Y : Type} (f : X→Y) (l : list X) : list Y :=
  match l with
  | []     ⇒ []
  | h :: t ⇒ (f h) :: (map f t)
  end.
```

이 함수는 함수 `f`와 리스트 `l` `=` `[n₁,` `n₂,` `n₃,` `...]` 를 받아서, `l`의 각 원소에 차례로 `f`를 적용한 리스트 `[f` `n₁,` `f` `n₂,` `f` `n₃,...]` 를 반환합니다. 예를 들면 다음과 같습니다.

```coq (links := 53)
Example test_map1: map (fun x ⇒ plus 3 x) [2;0;2] = [5;3;5].
Proof. reflexivity. Qed.
```

`map`은 `X`와 `Y`라는 _두_ 개의 타입 인자를 받으므로 입력 리스트와 출력 리스트의 원소 타입이 같을 필요가 없습니다. 따라서 숫자 리스트와 숫자에서 불리언으로 가는 함수에 적용해서 불리언 리스트를 얻을 수도 있습니다.

```coq (links := 54)
Example test_map2:
  map odd [2;1;2;5] = [false;true;false;true].
Proof. reflexivity. Qed.
```

심지어 숫자 리스트와 숫자에서 불리언 _리스트_로 가는 함수에 적용해서 불리언 _리스트의 리스트_를 얻을 수도 있습니다.

```coq (links := 55)
Example test_map3:
    map (fun n ⇒ [even n;odd n]) [2;1;2;5]
  = [[true;false];[false;true];[true;false];[false;true]].
Proof. reflexivity. Qed.
```

### 연습문제
%%%
tag := "Poly-lab140"
number := false
%%%

#### 연습문제: 별 3개, 표준 (map\_rev)
%%%
tag := "Poly-lab141"
number := false
%%%

`map`과 `rev`가 교환 가능함을 보이세요. (힌트: 보조정리를 따로 정의해야 할 수도 있습니다.)

```coq (links := 56)
Theorem map_rev : ∀ (X Y : Type) (f : X → Y) (l : list X),
  map f (rev l) = rev (map f l).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

#### 연습문제: 별 2개, 표준, 특히 유용 (flat\_map)
%%%
tag := "Poly-lab142"
number := false
%%%

함수 `map`은 타입이 `X` `→` `Y`인 함수를 사용해서 `list` `X`를 `list` `Y`로 대응시킵니다. 이와 비슷하게, 타입이 `X` `→` `list` `Y`인 함수 `f`를 사용해서 `list` `X`를 `list` `Y`로 대응시키는 함수 `flat_map`을 정의할 수 있습니다. 여러분의 정의는 다음과 같이 `f`의 결과들을 '평탄화'하는 방식으로 동작해야 합니다.

```coq
  flat_map (fun n ⇒ [n;n+1;n+2]) [1;5;10]
= [1; 2; 3; 5; 6; 7; 10; 11; 12].
```

```coq (links := 57)
Fixpoint flat_map {X Y: Type} (f: X → list Y) (l: list X)
                   : list Y
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Example test_flat_map1:
  flat_map (fun n ⇒ [n;n;n]) [1;5;4]
  = [1; 1; 1; 5; 5; 5; 4; 4; 4].
 (* 여기를 채우세요 *) Admitted.
☐
```

`map`이 의미가 있는 귀납 타입은 리스트만이 아닙니다. 다음은 `option` 타입을 위한 `map`입니다.

```coq (links := 58)
Definition option_map {X Y : Type} (f : X → Y) (xo : option X)
                      : option Y :=
  match xo with
  | None ⇒ None
  | Some x ⇒ Some (f x)
  end.
```

#### 연습문제: 별 2개, 표준, 선택 (implicit\_args)
%%%
tag := "Poly-lab143"
number := false
%%%

`filter`와 `map`의 정의와 사용 예에서는 여러 곳에서 암묵적 인자를 사용합니다. 암묵적 인자를 감싼 중괄호를 괄호로 바꾸고, 필요한 곳에 명시적인 타입 매개변수를 채워 넣은 다음, Rocq로 제대로 했는지 확인해 보세요. (이 연습문제는 제출하지 않습니다. 나중에 버려도 되는 이 파일의 _사본_에서 하는 것이 아마 가장 쉬울 것입니다.) ☐

## 폴드
%%%
tag := "Poly-lab144"
number := false
%%%

이보다 더 강력한 고차 함수로 `fold`가 있습니다. 이 함수는 Google의 map/reduce 분산 프로그래밍 프레임워크의 핵심에 있는 "`reduce`" 연산에 영감을 준 함수입니다.

```coq (links := 59)
Fixpoint fold {X Y: Type} (f : X → Y → Y) (l : list X) (b : Y)
                         : Y :=
  match l with
  | nil ⇒ b
  | h :: t ⇒ f h (fold f t b)
  end.
```

직관적으로 말하면 `fold` 연산은 주어진 리스트의 원소들 사이사이에 주어진 이항 연산자 `f`를 끼워 넣는 동작을 합니다. 예를 들어 `fold` `plus` `[1;2;3;4]` 는 직관적으로 `1+2+3+4`를 뜻합니다. 이를 정확하게 만들려면 `f`의 맨 처음 두 번째 입력으로 쓰일 "시작 원소"도 필요합니다. 그래서 예를 들어

```coq
fold plus [1;2;3;4] 0
```

은 다음을 내놓습니다.

```coq
1 + (2 + (3 + (4 + 0))).
```

```coq (links := 60)
Example fold_example1 :
  fold andb [true;true;false;true] true = false.
Proof. reflexivity. Qed.

Example fold_example2 :
  fold mult [1;2;3;4] 1 = 24.
Proof. reflexivity. Qed.

Example fold_example3 :
  fold app  [[1];[];[2;3];[4]] [] = [1;2;3;4].
Proof. reflexivity. Qed.

Example foldexample4 :
  fold (fun l n ⇒ length l + n) [[1];[];[2;3;2];[4]] 0 = 5.
Proof. reflexivity. Qed.
```

### 연습문제: 별 1개, 표준, 선택 (fold\_types\_different)
%%%
tag := "Poly-lab145"
number := false
%%%

`fold`의 타입이 `X`와 `Y`라는 _두_ 타입 변수로 매개변수화되어 있고, 매개변수 `f`는 `X`와 `Y`를 받아 `Y`를 반환하는 이항 연산자라는 점을 눈여겨보세요. 위의 예 `foldexample4`는 `X`와 `Y`가 서로 다른 것이 유용한 경우를 하나 보여 줍니다. 다른 경우도 생각해 볼 수 있나요?

```coq
(* 여기를 채우세요 *)
☐
```

## 함수를 만드는 함수
%%%
tag := "Poly-lab146"
number := false
%%%

지금까지 이야기한 고차 함수들은 대부분 함수를 인자로 받는 것이었습니다. 이번에는 다른 함수의 결과로 함수를 _반환하는_ 예를 몇 가지 살펴봅시다. 먼저 다음 함수는 (어떤 타입 `X`에 속하는) 값 `x`를 받아서, `nat`에서 `X`로 가는 함수를 반환합니다. 반환된 함수는 호출될 때마다 `nat` 인자를 무시하고 `x`를 내놓습니다.

```coq (links := 61)
Definition constfun {X : Type} (x : X) : nat → X :=
  fun (k:nat) ⇒ x.

Definition ftrue := constfun true.

Example constfun_example1 : ftrue 0 = true.
Proof. reflexivity. Qed.

Example constfun_example2 : (constfun 5) 99 = 5.
Proof. reflexivity. Qed.
```

사실 앞에서 이미 본 여러 인자를 받는 함수들도 함수를 데이터로 넘기는 예입니다. 왜 그런지 알아보기 위해 `plus`의 타입을 떠올려 봅시다.

```coq (links := 62)
Check plus : nat → nat → nat.

Definition plus3 := plus 3.
Check plus3 : nat → nat.

Example test_plus3 :    plus3 4 = 7.
Proof. reflexivity. Qed.
Example test_plus3' :   doit3times plus3 0 = 9.
Proof. reflexivity. Qed.
Example test_plus3'' :  doit3times (plus 3) 0 = 9.
Proof. reflexivity. Qed.
```

마찬가지로 다음과 같이 쓸 수 있습니다.

```coq (links := 63)
Definition fold_plus :=
  fold plus.

Check fold_plus : list nat → nat → nat.
```

여기서 일어나는 일을 \*부분 적용\*(partial application)이라고 합니다. Rocq에서 타입 생성자 `→`는 오른쪽 결합적입니다. 즉 `A` `→` `B` `→` `C` 같은 함수 타입은 `A` `→` `(B` `→` `C)`처럼, 다시 말해 "A에서 'B에서 C로 가는 함수'로 가는 함수"로 파싱됩니다.

`fold`는 인자 세 개를 받는 함수가 아니라, 인자 하나를 받아 다음과 같이 동작하는 함수라고 생각할 수 있습니다.

1\. 타입이 `X` `→` `Y` `→` `Y`인 인자 `f`를 받습니다. 2. `f`를 "기억하는", 타입이 `list` `X` `→` `Y` `→` `Y`인 함수를 반환합니다.

`fold` `plus`라고 쓰면 `fold`에 첫 번째 인자 `plus`를 넘기고, 그 대가로 어떤 숫자 리스트든 원소들을 모두 더할 수 있는 특수화된 함수를 돌려받습니다. 이 새 함수는 여전히 두 개의 인자, 즉 리스트와 시작 값을 더 기다립니다.

# 추가 연습문제
%%%
tag := "Poly-lab147"
file := "Additional-Exercises"
number := false
%%%

```coq (links := 64)
Module Exercises.
```

## 연습문제: 별 2개, 표준 (fold\_length)
%%%
tag := "Poly-lab148"
number := false
%%%

리스트에 대한 흔한 함수 중 상당수는 `fold`를 써서 구현할 수 있습니다. 예를 들어 다음은 `length`를 다르게 정의한 것입니다.

```coq (links := 65)
Definition fold_length {X : Type} (l : list X) : nat :=
  fold (fun _ n ⇒ S n) l 0.

Example test_fold_length1 : fold_length [4;7;0] = 3.
Proof. reflexivity. Qed.
```

`fold_length`의 정확성을 증명하세요.

힌트: `simpl`이 `fold_length`를 단순화할 수 있을 것 같은데 아무 일도 하지 않는 상황에 빠질 수 있습니다. 그럴 때는 `unfold` 택틱을 사용해 단순화하기 전에 함수의 정의를 그 자리에 펼칠 수 있습니다. 예를 들면 `unfold` `fold_length.` `simpl.`처럼 합니다. 이 택틱은 다음 장에서 더 자세히 다룹니다.

```coq (links := 66)
Theorem fold_length_correct : ∀ X (l : list X),
  fold_length l = length l.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 3개, 표준 (fold\_map)
%%%
tag := "Poly-lab149"
number := false
%%%

`map`도 `fold`를 써서 정의할 수 있습니다. 아래의 `fold_map`을 완성하세요.

```coq (links := 67)
Definition fold_map {X Y: Type} (f: X → Y) (l: list X) : list Y
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
```

`fold_map`이 올바르다는 정리 `fold_map_correct`를 작성하고 Rocq에서 증명하세요. (힌트: 이번에도 `simpl`로 단순화하기 전에 `unfold`로 펼치면 도움이 될 수 있다는 점을 기억하세요.)

```coq (links := 68)
(* 여기를 채우세요 *)

(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_fold_map : option (nat×string) := None.
☐
```

## 연습문제: 별 2개, 고급 (currying)
%%%
tag := "Poly-lab150"
number := false
%%%

타입 `X` `→` `Y` `→` `Z`는 두 인자, 즉 타입이 `X`인 인자 하나와 타입이 `Y`인 인자 하나를 받아서 타입이 `Z`인 출력을 반환하는 함수를 나타낸다고 읽을 수 있습니다. 부분 적용에 대한 논의에서 보았듯이, 이 타입에 괄호를 모두 쳐서 쓰면 `X` `→` `(Y` `→` `Z)`가 됩니다. 즉 `f` `:` `X` `→` `Y` `→` `Z`가 있을 때 `f`에 타입이 `X`인 입력을 주면, 타입이 `Y` `→` `Z`인 함수를 출력으로 돌려줍니다. 그다음 그 함수에 타입이 `Y`인 입력을 주면 타입이 `Z`인 출력을 반환합니다. 다시 말해 Rocq의 모든 함수는 입력을 하나만 받지만, 어떤 함수는 출력으로 함수를 반환합니다. 앞에서 `plus3`의 예로 본 것처럼, 바로 이 점 덕분에 부분 적용이 가능합니다.

반면 타입이 `X` `×` `Y` `→` `Z`인 함수(괄호를 모두 쳐서 쓰면 `(X` `×` `Y)` `→` `Z`)는 단 하나의 입력으로 쌍을 요구합니다. 두 인자를 한꺼번에 주어야 하므로 부분 적용을 할 수 없습니다.

함수를 이 두 타입 사이에서 변환할 수 있습니다. `X` `×` `Y` `→` `Z`에서 `X` `→` `Y` `→` `Z`로 변환하는 것을 논리학자 Haskell Curry의 이름을 따서 _커링(currying)_이라고 부릅니다. `X` `→` `Y` `→` `Z`에서 `X` `×` `Y` `→` `Z`로 변환하는 것은 _언커링(uncurrying)_이라고 부릅니다.

커링은 다음과 같이 정의할 수 있습니다.

```coq (links := 69)
Definition prod_curry {X Y Z : Type}
  (f : X × Y → Z) (x : X) (y : Y) : Z := f (x, y).
```

연습문제로 그 역인 `prod_uncurry`를 정의하세요. 그런 다음 아래의 정리들을 증명해서 두 함수가 정말로 서로의 역임을 보이세요.

```coq (links := 70)
Definition prod_uncurry {X Y Z : Type}
  (f : X → Y → Z) (p : X × Y) : Z
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
```

커링이 유용하다는 것을 보여 주는 (사소한) 예로, 커링을 사용하면 앞에서 본 예 하나를 더 짧게 쓸 수 있습니다.

```coq (links := 71)
Example test_map1': map (plus 3) [2;0;2] = [5;3;5].
Proof. reflexivity. Qed.
```

생각해 볼 문제: 다음 명령들을 실행하기 전에 `prod_curry`와 `prod_uncurry`의 타입을 계산할 수 있나요?

```coq (links := 72)
Check @prod_curry.
Check @prod_uncurry.

Theorem uncurry_curry : ∀ (X Y Z : Type)
                        (f : X → Y → Z)
                        x y,
  prod_curry (prod_uncurry f) x y = f x y.
Proof.
  (* 여기를 채우세요 *) Admitted.

Theorem curry_uncurry : ∀ (X Y Z : Type)
                        (f : (X × Y) → Z) (p : X × Y),
  prod_uncurry (prod_curry f) p = f p.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 고급, 선택 (nth\_error\_informal)
%%%
tag := "Poly-lab151"
number := false
%%%

`nth_error` 함수의 정의를 떠올려 봅시다.

```coq
Fixpoint nth_error {X : Type} (l : list X) (n : nat) : option X :=
  match l with
  | [] ⇒ None
  | a :: l' ⇒ if n =? O then Some a else nth_error l' (pred n)
  end.
```

다음 정리에 대한 꼼꼼한 비형식적 증명을 작성하세요.

```coq
∀ X l n, length l = n → @nth_error X l n = None
```

귀납 가설을 반드시 _명시적으로_ 밝히세요.

```coq (links := 73)
(* 여기를 채우세요 *)

(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_informal_proof : option (nat×string) := None.
☐
```

## 처치 수 (고급)
%%%
tag := "Poly-lab152"
number := false
%%%

다음 연습문제들에서는 자연수를 정의하는 또 다른 방법인 _처치 수(Church numeral)_를 살펴봅니다. 처치 수라는 이름은 이를 고안한 수학자 Alonzo Church의 이름을 딴 것입니다. 자연수 `n`은 함수 `f`를 매개변수로 받아서 `f`를 `n`번 반복한 것을 반환하는 함수로 표현할 수 있습니다.

```coq (links := 74)
Module Church.
Definition cnat := ∀ X : Type, (X → X) → X → X.
```

이 표기법으로 숫자 몇 개를 어떻게 쓰는지 살펴봅시다. 함수를 한 번 반복하는 것은 그냥 그 함수를 적용하는 것과 같아야 합니다. 따라서 다음과 같습니다.

```coq (links := 75)
Definition one : cnat :=
  fun (X : Type) (f : X → X) (x : X) ⇒ f x.
```

마찬가지로 `two`는 인자에 `f`를 두 번 적용해야 합니다.

```coq (links := 76)
Definition two : cnat :=
  fun (X : Type) (f : X → X) (x : X) ⇒ f (f x).
```

`zero`를 정의하는 것은 조금 까다롭습니다. "함수를 0번 적용"하려면 어떻게 해야 할까요? 답은 사실 간단합니다. 인자를 손대지 않고 그대로 반환하면 됩니다.

```coq (links := 77)
Definition zero : cnat :=
  fun (X : Type) (f : X → X) (x : X) ⇒ x.
```

더 일반적으로 말하면, 숫자 `n`은 `f`가 `n`번 나오는 `fun` `X` `f` `x` `⇒` `f` `(f` `...` `(f` `x)` `...)`로 쓸 수 있습니다. 이를 비형식적으로 `fun` `X` `f` `x` `⇒` `f^n` `x`라고 적기로 하고, `f^0` `x`는 그냥 `x`라고 약속합시다. 앞에서 정의한 `doit3times` 함수가 사실은 `3`의 처치 표현일 뿐이라는 점에 주목하세요.

```coq (links := 78)
Definition three : cnat := @doit3times.
```

그러므로 `n` `X` `f` `x`는 "그것을 `n`번 하라"를 나타냅니다. 여기서 `n`은 처치 수이고, "그것"은 `x`에서 시작해 `f`를 적용하는 것을 뜻합니다.

처치 표현을 다르게 생각해 보면, 함수 `f`는 `X`에서의 다음 수 연산을 나타내고 값 `x`는 `X`의 영 원소를 나타낸다고 볼 수 있습니다. 이를 더 분명히 하기 위해 그런 이름으로 다시 쓸 수도 있습니다.

```coq (links := 79)
Definition zero' : cnat :=
  fun (X : Type) (succ : X → X) (zero : X) ⇒ zero.
Definition one' : cnat :=
  fun (X : Type) (succ : X → X) (zero : X) ⇒ succ zero.
Definition two' : cnat :=
  fun (X : Type) (succ : X → X) (zero : X) ⇒ succ (succ zero).
```

`S`를 `succ` 자리에, `O`를 `zero` 자리에 넘기면 그 결과로 페아노 자연수까지 얻을 수 있습니다.

```coq (links := 80)
Example zero_church_peano : zero nat S O = 0.
Proof. reflexivity. Qed.

Example one_church_peano : one nat S O = 1.
Proof. reflexivity. Qed.

Example two_church_peano : two nat S O = 2.
Proof. reflexivity. Qed.
```

처치 수가 시사하는 아주 흥미로운 점 하나는, 엄밀히 말해 함수형 프로그래밍 언어에 자연수가 내장되어 있을 필요도, 심지어 귀납 데이터 타입으로 정의할 수 있을 필요도 없다는 것입니다. (효율적이지는 않더라도) 순전히 함수만으로 자연수를 표현할 수 있습니다.

물론 숫자를 "표현"하는 것만으로는 충분하지 않습니다. 그 표현으로 산술 연산도 할 수 있어야 합니다. 다음 함수들의 정의를 완성해서 실제로 그럴 수 있음을 보이세요. 대응하는 단위 테스트를 `reflexivity`로 증명해서 통과하는지 확인하세요.

### 연습문제: 별 2개, 고급 (church\_scc)
%%%
tag := "Poly-lab153"
number := false
%%%

처치 수의 다음 수를 계산하는 함수를 정의하세요. 처치 수 `n`이 주어졌을 때, 그다음 수 `scc` `n`은 자신의 함수 인자를 `n`보다 한 번 더 반복해야 합니다. 즉 입력으로 `fun` `X` `f` `x` `⇒` `f^n` `x`가 주어지면 `scc`는 출력으로 `fun` `X` `f` `x` `⇒` `f^(n+1)` `x`를 내놓아야 합니다. 다시 말해 그것을 `n`번 한 다음 한 번 더 하는 것입니다.

```coq (links := 81)
Definition scc (n : cnat) : cnat
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Example scc_1 : scc zero = one.
Proof. (* 여기를 채우세요 *) Admitted.

Example scc_2 : scc one = two.
Proof. (* 여기를 채우세요 *) Admitted.

Example scc_3 : scc two = three.
Proof. (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 3개, 고급 (church\_plus)
%%%
tag := "Poly-lab154"
number := false
%%%

두 처치 수의 덧셈을 계산하는 함수를 정의하세요. 입력으로 `fun` `X` `f` `x` `⇒` `f^n` `x`와 `fun` `X` `f` `x` `⇒` `f^m` `x`가 주어지면 `plus`는 출력으로 `fun` `X` `f` `x` `⇒` `f^(n` `+` `m)` `x`를 내놓아야 합니다. 다시 말해 그것을 `n`번 한 다음 `m`번 더 하는 것입니다.

힌트: 처치 수에 넘기는 "영" 인자가 꼭 `x`일 필요는 없습니다.

```coq (links := 82)
Definition plus (n m : cnat) : cnat
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Example plus_1 : plus zero one = one.
Proof. (* 여기를 채우세요 *) Admitted.

Example plus_2 : plus two three = plus three two.
Proof. (* 여기를 채우세요 *) Admitted.

Example plus_3 :
  plus (plus two two) three = plus one (plus three three).
Proof. (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 3개, 고급 (church\_mult)
%%%
tag := "Poly-lab155"
number := false
%%%

두 처치 수의 곱셈을 계산하는 함수를 정의하세요.

힌트: 처치 수에 넘기는 "다음 수" 인자가 꼭 `f`일 필요는 없습니다.

주의: Rocq에서는 처치 수에 타입 `X` 인자로 `cnat` 자체를 넘길 수 없습니다. 그렇게 하면 "Universe inconsistency" 오류가 납니다. 이는 타입이 자기 자신을 포함하는 역설을 막기 위한 Rocq의 방식입니다. 따라서 타입 인자는 바꾸지 말고 그대로 두세요.

```coq (links := 83)
Definition mult (n m : cnat) : cnat
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Example mult_1 : mult one one = one.
Proof. (* 여기를 채우세요 *) Admitted.

Example mult_2 : mult zero (plus three three) = zero.
Proof. (* 여기를 채우세요 *) Admitted.

Example mult_3 : mult two three = plus three three.
Proof. (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 3개, 고급 (church\_exp)
%%%
tag := "Poly-lab156"
number := false
%%%

거듭제곱:

두 처치 수의 거듭제곱을 계산하는 함수를 정의하세요.

힌트: 처치 수에 넘기는 타입 인자가 꼭 `X`일 필요는 없습니다. 하지만 이번에도 `cnat` 자체를 타입 인자로 넘길 수는 없습니다. 알맞은 타입을 찾기가 까다로울 수 있습니다.

```coq (links := 84)
Definition exp (n m : cnat) : cnat
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Example exp_1 : exp two two = plus two two.
Proof. (* 여기를 채우세요 *) Admitted.

Example exp_2 : exp three zero = one.
Proof. (* 여기를 채우세요 *) Admitted.

Example exp_3 : exp three two = plus (mult two (mult two two)) one.
Proof. (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 85)
End Church.
End Exercises.

(* 2026-08-24 10:03 *)
```

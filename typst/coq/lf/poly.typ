// Poly: 다형성과 고차 함수: 이 판의 몫. 본문은 /common/lf/poly.typ에 있고, 이 파일은 이 판의 레이블(ids),
// 이 판만의 블록(parts)을 줍니다 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/lf/poly.typ": poly
#show: chapter
#let linked = link-table(read("poly.links.tsv"))

#let ids = (
  "Poly": <lf-Poly>,
  "다형성": <lf-Poly-lab118>,
  "다형적 리스트": <lf-Poly-lab119>,
  "타입 인자를 명시적으로 넘기기": <lf-Poly-lab124>,
  "연습문제": <lf-Poly-lab125>,
  "다형적 쌍": <lf-Poly-lab128>,
  "다형적 옵션": <lf-Poly-lab131>,
  "데이터로서의 함수": <lf-Poly-lab133>,
  "고차 함수": <lf-Poly-lab134>,
  "필터": <lf-Poly-lab135>,
  "익명 함수": <lf-Poly-lab136>,
  "맵": <lf-Poly-lab139>,
  "폴드": <lf-Poly-lab144>,
  "함수를 만드는 함수": <lf-Poly-lab146>,
  "추가 연습문제": <lf-Poly-lab147>,
  "처치 수 (고급)": <lf-Poly-lab152>,
  "Lists": <lf-Lists>,
)

#let parts = (
  // Poly
  "Poly 1": linked(1)[```coq
From LF Require Export Lists.
```],
  // 다형성
  "다형성 1": [
이 장에서는 함수형 프로그래밍의 기본 개념을 계속해서 다룹니다. 이번 장에서 새로 등장하는 핵심 아이디어는 함수를 그 함수가 다루는 데이터의 타입에 대해 추상화하는 _다형성(polymorphism)_, 그리고 함수를 데이터로 다루는 _고차 함수(higher-order function)_입니다. 먼저 다형성부터 살펴봅시다.
],
  // 다형적 리스트
  "boollist": [
지난 장에서는 숫자만 담는 리스트를 다루었습니다. 하지만 쓸모 있는 프로그램이라면 당연히 다른 타입의 원소를 담는 리스트, 예를 들어 불리언의 리스트나 리스트의 리스트 같은 것도 다룰 수 있어야 합니다. 이런 리스트마다 새로운 귀납 데이터 타입을 하나씩 정의하는 방법도 _있기는_ 합니다. 예를 들면 이렇게요\...

#linked(2)[```coq
Inductive boollist : Type :=
  | bool_nil
  | bool_cons (b : bool) (l : boollist).
```]
],
  "list": [
이런 반복을 피할 수 있도록 Rocq는 _다형적_ 귀납 타입 정의를 지원합니다. 예를 들어 다음은 _다형적 리스트_ 데이터 타입입니다.

#linked(3)[```coq
Inductive list (X:Type) : Type :=
  | nil
  | cons (x : X) (l : list X).
```]

이 정의는 앞 장의 `natlist` 정의와 똑같은데, 다만 `cons` 생성자의 `nat` 인자가 임의의 타입 `X`로 바뀌었고, 첫 줄의 함수 머리에 `X`에 대한 바인딩이 추가되었으며, 생성자 타입에 나오던 `natlist`가 `list` `X`로 바뀌었다는 점만 다릅니다. 이제 `natlist` 대신 `list` `nat`이라고 쓸 수 있습니다.

그렇다면 `list` 자체는 어떤 종류의 것일까요? `list`의 정의를 `Type`에서 `Inductive` 정의로 가는 _함수_라고 생각하면 이해하기 좋습니다. 더 간단히 말하면 `list`는 `Type`에서 `Type`으로 가는 함수입니다. 어떤 특정한 타입 `X`에 대해, 타입 `list` `X`는 원소의 타입이 `X`인 리스트들을 `Inductive`로 정의한 집합입니다.

#linked(4)[```coq
Check list : Type → Type.
```]

`list` 정의에 있는 `X`는 자동으로 생성자 `nil`과 `cons`의 매개변수가 됩니다. 즉 이제 `nil`과 `cons`는 다형적 생성자이며, 이들을 사용할 때는 만들려는 리스트의 타입을 첫 번째 인자로 넘겨 주어야 합니다. 예를 들어 `nil` `nat`은 타입이 `nat`인 빈 리스트입니다.

#linked(5)[```coq
Check (nil nat) : list nat.
```]

마찬가지로 `cons` `nat`은 타입이 `nat`인 원소를 타입이 `list` `nat`인 리스트에 추가합니다. 다음은 자연수 3 하나만 담은 리스트를 만드는 예입니다.

#linked(6)[```coq
Check (cons nat 3 (nil nat)) : list nat.
```]

`nil`의 타입은 무엇일까요? 정의에서 타입 `list` `X`를 읽어 낼 수는 있지만, 이렇게 하면 `list`의 매개변수인 `X`에 대한 바인딩이 빠집니다. `Type` `→` `list` `X`로는 `X`가 무엇을 뜻하는지 설명되지 않습니다. `(X` `:` `Type)` `→` `list` `X`가 좀 더 가깝습니다. Rocq에서는 이런 상황을 `∀` `X` `:` `Type,` `list` `X`로 표기합니다.

#linked(7)[```coq
Check nil : ∀ X : Type, list X.
```]

마찬가지로 정의에서 보이는 `cons`의 타입은 `X` `→` `list` `X` `→` `list` `X`처럼 생겼지만, 위와 같은 방식으로 `X`의 뜻을 밝혀 주면 타입은 `∀` `X,` `X` `→` `list` `X` `→` `list` `X`가 됩니다.

#linked(8)[```coq
Check cons : ∀ X : Type, X → list X → list X.
```]

(표기법에 관한 여담: .v 파일에서는 "forall" 양화사를 글자로 풀어 씁니다. 이에 대응하는 HTML 파일에서는(그리고 일부 IDE에서는 화면 표시 설정에 따라 .v 파일을 보여 줄 때도) `∀`를 보통 수학에서 쓰는 "거꾸로 된 A" 기호로 조판하지만, 몇몇 곳에서는 여전히 "forall"이라고 풀어 쓴 형태가 보일 것입니다. 이는 조판상의 특이점일 뿐이며 뜻에는 아무런 차이가 없습니다.)

리스트 생성자를 쓸 때마다 매번 타입 인자를 넘겨야 한다면 꽤 번거로울 것입니다. 이런 표기 부담을 줄이는 방법은 곧 살펴보겠습니다.

#linked(9)[```coq
Check (cons nat 2 (cons nat 1 (nil nat)))
      : list nat.
```]

이제 앞에서 작성했던 리스트 처리 함수들을 모두 다형적인 버전으로 다시 만들 수 있습니다. 예를 들어 `repeat` 함수는 다음과 같습니다.

#linked(10)[```coq
Fixpoint repeat (X : Type) (x : X) (count : nat) : list X :=
  match count with
  | 0 ⇒ nil X
  | S count' ⇒ cons X x (repeat X x count')
  end.
```]

`nil`, `cons`와 마찬가지로 `repeat`도 먼저 타입에 적용하고, 그다음 그 타입의 원소(와 숫자)에 적용해서 사용할 수 있습니다.

#linked(11)[```coq
Example test_repeat1 :
  repeat nat 4 2 = cons nat 4 (cons nat 4 (nil nat)).
Proof. reflexivity. Qed.
```]

`repeat` 함수로 다른 종류의 리스트를 만들려면 알맞은 타입 매개변수로 인스턴스화하기만 하면 됩니다.

#linked(12)[```coq
Example test_repeat2 :
  repeat bool false 1 = cons bool false (nil bool).
Proof. reflexivity. Qed.
```]

==== 연습문제: 별 2개, 표준, 선택 (mumble\_grumble) <lf-Poly-lab120>

다음 두 귀납적으로 정의된 타입을 생각해 봅시다.

#linked(13)[```coq
Module MumbleGrumble.

Inductive mumble : Type :=
  | a
  | b (x : mumble) (y : nat)
  | c.

Inductive grumble (X:Type) : Type :=
  | d (m : mumble)
  | e (x : X).
```]

다음 중 어떤 타입 `X`에 대해 `grumble` `X`의 타입이 올바른 원소인 것은 무엇일까요? (각 줄에 YES 또는 NO를 적으세요.)

- `d` `(b` `a` `5)`
- `d` `mumble` `(b` `a` `5)`
- `d` `bool` `(b` `a` `5)`
- `e` `bool` `true`
- `e` `mumble` `(b` `c` `0)`
- `e` `bool` `(b` `c` `0)`
- `c`

#linked(14)[```coq
(* 여기를 채우세요 *)
End MumbleGrumble.
☐
```]

==== 타입 표기 추론 <lf-Poly-lab121>

`repeat`의 정의를 다시 써 보되, 이번에는 인자의 타입을 하나도 지정하지 않겠습니다. 그래도 Rocq가 받아들일까요?

#linked(15)[```coq
Fixpoint repeat' X x count : list X :=
  match count with
  | 0        ⇒ nil X
  | S count' ⇒ cons X x (repeat' X x count')
  end.
```]

받아들입니다. Rocq가 `repeat'`에 어떤 타입을 부여했는지 봅시다\...

#linked(16)[```coq
Check repeat'
  : ∀ X : Type, X → nat → list X.
Check repeat
  : ∀ X : Type, X → nat → list X.
```]

`repeat` 함수와 정확히 같은 타입입니다. Rocq는 _타입 추론_을 사용해서 `X`, `x`, `count`가 쓰이는 방식으로부터 각각의 타입이 무엇이어야 하는지 알아낼 수 있었습니다. 예를 들어 `X`는 `cons`의 인자로 쓰이는데, `cons`는 첫 번째 인자로 `Type`을 기대하므로 `X`는 `Type`이어야 합니다. 또 `count`를 `0` 및 `S`와 매칭하므로 `count`는 `nat`이어야 합니다. 나머지도 이런 식입니다.

이 강력한 기능 덕분에 모든 곳에 타입 표기를 명시적으로 쓸 필요는 없습니다. 하지만 명시적인 타입 표기는 문서 역할도 하고 실수를 잡아 주는 점검 수단으로도 꽤 유용하므로, 이 책에서는 대부분의 경우 계속 타입 표기를 쓰겠습니다.

==== 타입 인자 합성 <lf-Poly-lab122>

다형적 함수를 사용하려면 다른 인자들과 함께 하나 이상의 타입도 넘겨 주어야 합니다. 예를 들어 위의 `repeat` 함수 본문에 있는 재귀 호출은 타입 `X`를 넘겨야 합니다. 하지만 `repeat`의 두 번째 인자가 `X`의 원소이므로 첫 번째 인자는 `X`일 수밖에 없다는 것이 너무나 뻔해 보입니다. 굳이 이것을 명시적으로 써야 할 이유가 있을까요?
],
  "repeat''": [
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

#linked(17)[```coq
Fixpoint repeat'' X x count : list X :=
  match count with
  | 0        ⇒ nil _
  | S count' ⇒ cons _ x (repeat'' _ x count')
  end.
```]

이 경우에는 `X` 대신 `_` 기호를 써서 크게 절약되는 것은 없습니다. 하지만 많은 경우 타자 수와 가독성 양쪽에서 그 차이가 결코 작지 않습니다. 예를 들어 숫자 `1`, `2`, `3`을 담은 리스트를 적고 싶다고 해 봅시다. 이렇게 쓰는 대신\...

#linked(18)[```coq
Definition list123 :=
  cons nat 1 (cons nat 2 (cons nat 3 (nil nat))).
```]

\...구멍을 사용해서 이렇게 쓸 수 있습니다.

#linked(19)[```coq
Definition list123' :=
  cons _ 1 (cons _ 2 (cons _ 3 (nil _))).
```]

==== 암묵적 인자 <lf-Poly-lab123>

사실 한 걸음 더 나아가, 어떤 함수의 타입 인자를 _항상_ 추론하라고 Rocq에게 알려 주면 대부분의 경우 `_`조차 쓰지 않아도 됩니다.

`Arguments` 지시어에는 함수(또는 생성자)의 이름을 적고, 이어서 암묵적으로 다룰 (앞쪽) 인자 이름들을 각각 중괄호로 감싸서 나열합니다.

#linked(20)[```coq
Arguments nil {X}.
Arguments cons {X}.
Arguments repeat {X}.
```]

이제 위 예에서 타입 인자를 전혀 넘기지 않아도 됩니다.

#linked(21)[```coq
Definition list123'' := cons 1 (cons 2 (cons 3 nil)).
```]

또는 함수를 정의할 때 인자를 괄호 대신 중괄호로 감싸서 그 인자를 암묵적이라고 선언할 수도 있습니다. 예를 들면 다음과 같습니다.

#linked(22)[```coq
Fixpoint repeat''' {X : Type} (x : X) (count : nat) : list X :=
  match count with
  | 0        ⇒ nil
  | S count' ⇒ cons x (repeat''' x count')
  end.
```]

(`repeat'''`의 재귀 호출에도 타입 인자를 넘길 필요가 없었다는 점에 유의하세요. 실제로 Rocq가 그 인자를 기대하지 않으므로, 넘기면 오히려 잘못된 것이 됩니다.)

이 책에서는 가능하면 후자의 방식을 쓰겠지만, `Inductive` 생성자에 대해서는 계속 명시적인 `Argument` 선언을 사용하겠습니다. 귀납 타입의 매개변수를 암묵적으로 표시하면 그 생성자들뿐 아니라 타입 자체에 대해서도 암묵적이 되기 때문입니다. 예를 들어 `list` 타입을 다음과 같이 다르게 정의한 경우를 생각해 봅시다.

#linked(23)[```coq
Inductive list' {X:Type} : Type :=
  | nil'
  | cons' (x : X) (l : list').
```]

`X`가 `list'` 자체를 포함한 귀납적 정의 _전체_에 대해 암묵적으로 선언되었기 때문에, 이제는 숫자의 리스트든 불리언의 리스트든 그 밖의 무엇의 리스트든 `list'` `nat`이나 `list'` `bool` 등으로 쓰지 못하고 그냥 `list'`만 써야 합니다. 이는 지나친 처사입니다.

마지막으로 몇 가지 다른 표준 리스트 함수를 새로운 다형적 리스트에 맞게 다시 구현해 봅시다\...

#linked(24)[```coq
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
```]
],
  // 타입 인자를 명시적으로 넘기기
  "mynil": [
인자를 암묵적으로 선언할 때 생기는 작은 문제 하나는, 가끔 Rocq가 타입 인자를 결정하기에 충분한 정보를 그 자리에서 얻지 못한다는 것입니다. 이럴 때는 이번만은 인자를 명시적으로 넘기겠다고 Rocq에게 알려 주어야 합니다. 예를 들어 다음과 같이 썼다고 해 봅시다.

#linked(25)[```coq
Fail Definition mynil := nil.
```]

(`Definition` 앞에 붙은 `Fail` 한정자는 _어떤_ 명령에든 쓸 수 있으며, 그 명령을 실행하면 정말로 실패하는지 확인하는 데 사용합니다. 명령이 실제로 실패하면 Rocq는 해당 오류 메시지를 출력하지만 파일의 나머지 부분은 계속 처리합니다.)

여기서 Rocq는 `nil`에 어떤 타입 인자를 넘겨야 할지 모르기 때문에 오류를 냅니다. 명시적인 타입 선언을 붙여 주면 Rocq를 도울 수 있습니다(그러면 Rocq가 `nil`의 "적용"에 이르렀을 때 쓸 수 있는 정보가 더 많아집니다).

#linked(26)[```coq
Definition mynil : list nat := nil.
```]

또는 함수 이름 앞에 `@` 기호를 붙여서 `nil`의 암묵적 인자를 해제할 수도 있습니다. 이렇게 하면 `@nil`을 알맞은 타입에 _명시적으로_ 적용할 수 있습니다.

#linked(27)[```coq
Check @nil : ∀ X : Type, list X.

Definition mynil' := @nil nat.
```]

(여기서 `@` 없이 그냥 `nil` `nat`이라고 쓸 수는 없다는 점에 유의하세요. 위의 `Implicit` `Arguments` 선언 때문에 Rocq는 이제 `nil` `nat`을 `@nil` `?X` `nat`으로 해석합니다. 여기서 `?X`는 암묵적 인자 합성으로 채워져야 할 어떤 알 수 없는 타입입니다.)

#linked(28)[```coq
Fail Check (nil nat).
```]

인자 합성과 암묵적 인자를 사용하면 앞에서처럼 리스트를 위한 편리한 표기법을 정의할 수 있습니다. 생성자의 타입 인자를 암묵적으로 만들어 두었으므로, 표기법을 사용할 때 Rocq는 이 인자들을 자동으로 추론해야 한다는 것을 압니다.

#linked(29)[```coq
Notation "x :: y" := (cons x y)
                     (at level 60, right associativity).
Notation "[ ]" := nil.
Notation "[ x ; .. ; y ]" := (cons x .. (cons y []) ..).
Notation "x ++ y" := (app x y)
                     (at level 60, right associativity).
```]

이제 리스트를 바라던 그대로 쓸 수 있습니다.

#linked(30)[```coq
Definition list123''' := [1; 2; 3].
```]
],
  // 연습문제
  "app_nil_r": [
===== 연습문제: 별 2개, 표준 (poly\_exercises) <lf-Poly-lab126>

다형성을 연습할 수 있도록 `Lists` 장에 있던 것과 똑같은 간단한 연습문제를 몇 개 준비했습니다. 아래 증명을 완성하세요.

#linked(31)[```coq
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
```]

===== 연습문제: 별 2개, 표준 (more\_poly\_exercises) <lf-Poly-lab127>

다음은 조금 더 흥미로운 문제들입니다\...

#linked(32)[```coq
Theorem rev_app_distr: ∀ X (l₁ l₂ : list X),
  rev (l₁ ++ l₂) = rev l₂ ++ rev l₁.
Proof.
  (* 여기를 채우세요 *) Admitted.

Theorem rev_involutive : ∀ X : Type, ∀ l : list X,
  rev (rev l) = l.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]
],
  // 다형적 쌍
  "prod": [
같은 방식으로, 지난 장에서 정의한 숫자 쌍도 흔히 _곱(product)_이라고 부르는 _다형적 쌍_으로 일반화할 수 있습니다.

#linked(33)[```coq
Inductive prod (X Y : Type) : Type :=
| pair (x : X) (y : Y).

Arguments pair {X} {Y}.
```]

리스트와 마찬가지로 타입 인자를 암묵적으로 만들고, 익숙한 구체적 표기법을 정의합니다.

#linked(34)[```coq
Notation "( x , y )" := (pair x y).
```]

`Notation` 메커니즘을 사용해 _곱 타입_(즉 쌍의 타입)을 위한 표준 표기법도 정의할 수 있습니다.

#linked(35)[```coq
Notation "X * Y" := (prod X Y) : type_scope.
```]

(`:` `type_scope`라는 표기는 이 약어를 식을 파싱할 때가 아니라 타입을 파싱할 때만 사용하라고 Rocq에게 알려 줍니다. 이렇게 하면 곱셈 기호와 충돌하지 않습니다.)
],
  "fst": [
이제 첫 번째와 두 번째 사영 함수는 여느 함수형 프로그래밍 언어에서와 거의 같은 모습이 됩니다.

#linked(36)[```coq
Definition fst {X Y : Type} (p : X × Y) : X :=
  match p with
  | (x, y) ⇒ x
  end.

Definition snd {X Y : Type} (p : X × Y) : Y :=
  match p with
  | (x, y) ⇒ y
  end.
```]

다음 함수는 두 리스트를 받아 쌍의 리스트로 합칩니다. 다른 함수형 언어에서는 흔히 `zip`이라고 부르지만, 여기서는 Rocq 표준 라이브러리와 맞추기 위해 `combine`이라고 부릅니다.

#linked(37)[```coq
Fixpoint combine {X Y : Type} (lx : list X) (ly : list Y)
           : list (X×Y) :=
  match lx, ly with
  | [], _ ⇒ []
  | _, [] ⇒ []
  | x :: tx, y :: ty ⇒ (x, y) :: (combine tx ty)
  end.
```]

==== 연습문제: 별 1개, 표준, 선택 (combine\_checks) <lf-Poly-lab129>
],
  "연습문제 zip_checks": body => body,
  "다형적 쌍 1": [
-
  ```coq
  Compute (combine [1;2] [false;false;true;true]).
  ```

  명령은 무엇을 출력할까요?
],
  "split": [
☐

==== 연습문제: 별 2개, 표준, 특히 유용 (split) <lf-Poly-lab130>

함수 `split`은 `combine`의 오른쪽 역함수입니다. 쌍의 리스트를 받아 리스트의 쌍을 반환합니다. 많은 함수형 언어에서는 이 함수를 `unzip`이라고 부릅니다.

아래 `split`의 정의를 채우세요. 주어진 단위 테스트를 통과하는지 확인하세요.

#linked(38)[```coq
Fixpoint split {X Y : Type} (l : list (X×Y)) : (list X) × (list Y)
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Example test_split:
  split [(1,false);(2,false)] = ([1;2],[false;false]).
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```]
],
  // 다형적 옵션
  "option": [
당분간 마지막으로 다룰 다형적 타입은 _다형적 옵션_으로, 앞 장의 `natoption`을 일반화한 것입니다. (표준 라이브러리에 이미 `option`이 정의되어 있고 아래에서 사용하려는 것은 그쪽이므로, 이 정의는 모듈 안에 넣어 둡니다.)

#linked(39)[```coq
Module OptionPlayground.

Inductive option (X:Type) : Type :=
  | Some (x : X)
  | None.

Arguments Some {X}.
Arguments None {X}.

End OptionPlayground.
```]
],
  "nth_error": [
#linked(40)[```coq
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
```]

==== 연습문제: 별 1개, 표준, 선택 (hd\_error\_poly) <lf-Poly-lab132>

앞 장에 나온 `hd_error` 함수의 다형적 버전의 정의를 완성하세요. 아래의 단위 테스트를 통과하는지 꼭 확인하세요.

#linked(41)[```coq
Definition hd_error {X : Type} (l : list X) : option X
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
```]

이번에도 암묵적 인자를 강제로 명시적으로 만들려면 함수 이름 앞에 `@` 기호를 붙이면 됩니다.

#linked(42)[```coq
Check @hd_error : ∀ X : Type, list X → option X.

Example test_hd_error1 : hd_error [1;2] = Some 1.
 (* 여기를 채우세요 *) Admitted.
Example test_hd_error2 : hd_error  [[1];[2]]  = Some [1].
 (* 여기를 채우세요 *) Admitted.
☐
```]
],
  // 고차 함수
  "doit3times": linked(43)[```coq
Definition doit3times {X : Type} (f : X → X) (n : X) : X :=
  f (f (f n)).
```],
  "test_doit3times": linked(44)[```coq
Check @doit3times : ∀ X : Type, (X → X) → X → X.

Example test_doit3times: doit3times minustwo 9 = 3.
Proof. reflexivity. Qed.

Example test_doit3times': doit3times negb true = false.
Proof. reflexivity. Qed.
```],
  // 필터
  "filter": [
#linked(45)[```coq
Fixpoint filter {X : Type} (test : X→bool) (l : list X) : list X :=
  match l with
  | [] ⇒ []
  | h :: t ⇒
    if test h then h :: (filter test t)
    else filter test t
  end.
```]

예를 들어 `filter`를 술어 `even`과 숫자 리스트 `l`에 적용하면 `l`의 원소 중 짝수만 담은 리스트를 반환합니다.

#linked(46)[```coq
Example test_filter1: filter even [1;2;3;4] = [2;4].
Proof. reflexivity. Qed.

Definition length_is_1 {X : Type} (l : list X) : bool :=
  (length l) =? 1.

Example test_filter2:
    filter length_is_1
           [ [1; 2]; [3]; [4]; [5;6;7]; []; [8] ]
  = [ [3]; [4]; [8] ].
Proof. reflexivity. Qed.
```]
],
  "countoddmembers'": linked(47)[```coq
Definition countoddmembers' (l : list nat) : nat :=
  length (filter odd l).

Example test_countoddmembers'1:   countoddmembers' [1;0;3;1;4;5] = 4.
Proof. reflexivity. Qed.
Example test_countoddmembers'2:   countoddmembers' [0;2;4] = 0.
Proof. reflexivity. Qed.
Example test_countoddmembers'3:   countoddmembers' nil = 0.
Proof. reflexivity. Qed.
```],
  // 익명 함수
  "test_anon_fun'": [
다행히 더 좋은 방법이 있습니다. 함수를 최상위 수준에서 선언하거나 이름을 붙이지 않고도 "그 자리에서" 만들 수 있습니다.

#linked(48)[```coq
Example test_anon_fun':
  doit3times (fun n ⇒ n × n) 2 = 256.
Proof. reflexivity. Qed.
```]
],
  "익명 함수 1": none,
  "test_filter2'": [
#linked(49)[```coq
Example test_filter2':
    filter (fun l ⇒ (length l) =? 1)
           [ [1; 2]; [3]; [4]; [5;6;7]; []; [8] ]
  = [ [3]; [4]; [8] ].
Proof. reflexivity. Qed.
```]

==== 연습문제: 별 2개, 표준 (filter\_even\_gt₇) <lf-Poly-lab137>

(`Fixpoint` 대신) `filter`를 사용해서, 자연수 리스트를 입력으로 받아 짝수이면서 7보다 큰 수만 담은 리스트를 반환하는 Rocq 함수 `filter_even_gt₇`을 작성하세요.

#linked(50)[```coq
Definition filter_even_gt₇ (l : list nat) : list nat
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Example test_filter_even_gt7_1 :
  filter_even_gt₇ [1;2;6;9;10;3;12;8] = [10;12;8].
 (* 여기를 채우세요 *) Admitted.

Example test_filter_even_gt7_2 :
  filter_even_gt₇ [5;2;6;19;129] = [].
 (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 3개, 표준 (partition) <lf-Poly-lab138>

`filter`를 사용해서 Rocq 함수 `partition`을 작성하세요. 이 함수는 집합 `X`, 타입이 `X` `→` `bool`인 술어, 그리고 `list` `X`를 받아서 리스트의 쌍을 반환해야 합니다. 쌍의 첫 번째 원소는 원래 리스트에서 테스트를 만족하는 원소들로 이루어진 부분 리스트이고, 두 번째 원소는 테스트를 통과하지 못한 원소들로 이루어진 부분 리스트입니다. 두 부분 리스트에서 원소의 순서는 원래 리스트에서의 순서와 같아야 합니다.

#linked(51)[```coq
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
```]
],
  // 맵
  "map": [
#linked(52)[```coq
Fixpoint map {X Y : Type} (f : X→Y) (l : list X) : list Y :=
  match l with
  | []     ⇒ []
  | h :: t ⇒ (f h) :: (map f t)
  end.
```]

이 함수는 함수 `f`와 리스트 `l` `=` `[n₁,` `n₂,` `n₃,` `...]` 를 받아서, `l`의 각 원소에 차례로 `f`를 적용한 리스트 `[f` `n₁,` `f` `n₂,` `f` `n₃,...]` 를 반환합니다. 예를 들면 다음과 같습니다.

#linked(53)[```coq
Example test_map1: map (fun x ⇒ plus 3 x) [2;0;2] = [5;3;5].
Proof. reflexivity. Qed.
```]
],
  "test_map2": linked(54)[```coq
Example test_map2:
  map odd [2;1;2;5] = [false;true;false;true].
Proof. reflexivity. Qed.
```],
  "test_map3": [
#linked(55)[```coq
Example test_map3:
    map (fun n ⇒ [even n;odd n]) [2;1;2;5]
  = [[true;false];[false;true];[true;false];[false;true]].
Proof. reflexivity. Qed.
```]

==== 연습문제 <lf-Poly-lab140>

===== 연습문제: 별 3개, 표준 (map\_rev) <lf-Poly-lab141>
],
  "연습문제 map_rev": body => body,
  "map_rev": none,
  "map_rev 2": [
#linked(56)[```coq
Theorem map_rev : ∀ (X Y : Type) (f : X → Y) (l : list X),
  map f (rev l) = rev (map f l).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

===== 연습문제: 별 2개, 표준, 특히 유용 (flat\_map) <lf-Poly-lab142>
],
  "연습문제 flat_map": body => body,
  "flatMap": none,
  "flat_map": [
```coq
  flat_map (fun n ⇒ [n;n+1;n+2]) [1;5;10]
= [1; 2; 3; 5; 6; 7; 10; 11; 12].
```

#linked(57)[```coq
Fixpoint flat_map {X Y: Type} (f: X → list Y) (l: list X)
                   : list Y
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Example test_flat_map1:
  flat_map (fun n ⇒ [n;n;n]) [1;5;4]
  = [1; 1; 1; 5; 5; 5; 4; 4; 4].
 (* 여기를 채우세요 *) Admitted.
☐
```]
],
  "option_map": [
#linked(58)[```coq
Definition option_map {X Y : Type} (f : X → Y) (xo : option X)
                      : option Y :=
  match xo with
  | None ⇒ None
  | Some x ⇒ Some (f x)
  end.
```]

===== 연습문제: 별 2개, 표준, 선택 (implicit\_args) <lf-Poly-lab143>

`filter`와 `map`의 정의와 사용 예에서는 여러 곳에서 암묵적 인자를 사용합니다. 암묵적 인자를 감싼 중괄호를 괄호로 바꾸고, 필요한 곳에 명시적인 타입 매개변수를 채워 넣은 다음, Rocq로 제대로 했는지 확인해 보세요. (이 연습문제는 제출하지 않습니다. 나중에 버려도 되는 이 파일의 _사본_에서 하는 것이 아마 가장 쉬울 것입니다.) ☐
],
  // 폴드
  "fold": [
이보다 더 강력한 고차 함수로 `fold`가 있습니다. 이 함수는 Google의 map/reduce 분산 프로그래밍 프레임워크의 핵심에 있는 "`reduce`" 연산에 영감을 준 함수입니다.

#linked(59)[```coq
Fixpoint fold {X Y: Type} (f : X → Y → Y) (l : list X) (b : Y)
                         : Y :=
  match l with
  | nil ⇒ b
  | h :: t ⇒ f h (fold f t b)
  end.
```]

직관적으로 말하면 `fold` 연산은 주어진 리스트의 원소들 사이사이에 주어진 이항 연산자 `f`를 끼워 넣는 동작을 합니다. 예를 들어 `fold` `plus` `[1;2;3;4]` 는 직관적으로 `1+2+3+4`를 뜻합니다. 이를 정확하게 만들려면 `f`의 맨 처음 두 번째 입력으로 쓰일 "시작 원소"도 필요합니다. 그래서 예를 들어

```coq
fold plus [1;2;3;4] 0
```

은 다음을 내놓습니다.

```coq
1 + (2 + (3 + (4 + 0))).
```

#linked(60)[```coq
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
```]

==== 연습문제: 별 1개, 표준, 선택 (fold\_types\_different) <lf-Poly-lab145>

`fold`의 타입이 `X`와 `Y`라는 _두_ 타입 변수로 매개변수화되어 있고, 매개변수 `f`는 `X`와 `Y`를 받아 `Y`를 반환하는 이항 연산자라는 점을 눈여겨보세요. 위의 예 `foldexample4`는 `X`와 `Y`가 서로 다른 것이 유용한 경우를 하나 보여 줍니다. 다른 경우도 생각해 볼 수 있나요?

```coq
(* 여기를 채우세요 *)
☐
```
],
  // 함수를 만드는 함수
  "constfun": [
#linked(61)[```coq
Definition constfun {X : Type} (x : X) : nat → X :=
  fun (k:nat) ⇒ x.

Definition ftrue := constfun true.

Example constfun_example1 : ftrue 0 = true.
Proof. reflexivity. Qed.

Example constfun_example2 : (constfun 5) 99 = 5.
Proof. reflexivity. Qed.
```]

사실 앞에서 이미 본 여러 인자를 받는 함수들도 함수를 데이터로 넘기는 예입니다. 왜 그런지 알아보기 위해 `plus`의 타입을 떠올려 봅시다.

#linked(62)[```coq
Check plus : nat → nat → nat.

Definition plus3 := plus 3.
Check plus3 : nat → nat.

Example test_plus3 :    plus3 4 = 7.
Proof. reflexivity. Qed.
Example test_plus3' :   doit3times plus3 0 = 9.
Proof. reflexivity. Qed.
Example test_plus3'' :  doit3times (plus 3) 0 = 9.
Proof. reflexivity. Qed.
```]

마찬가지로 다음과 같이 쓸 수 있습니다.

#linked(63)[```coq
Definition fold_plus :=
  fold plus.

Check fold_plus : list nat → nat → nat.
```]

여기서 일어나는 일을 \*부분 적용\*(partial application)이라고 합니다. Rocq에서 타입 생성자 `→`는 오른쪽 결합적입니다. 즉 `A` `→` `B` `→` `C` 같은 함수 타입은 `A` `→` `(B` `→` `C)`처럼, 다시 말해 "A에서 'B에서 C로 가는 함수'로 가는 함수"로 파싱됩니다.
],
  "함수를 만드는 함수 1": [
1\. 타입이 `X` `→` `Y` `→` `Y`인 인자 `f`를 받습니다. 2. `f`를 "기억하는", 타입이 `list` `X` `→` `Y` `→` `Y`인 함수를 반환합니다.
],
  // 추가 연습문제
  "추가 연습문제 1": [
#linked(64)[```coq
Module Exercises.
```]

=== 연습문제: 별 2개, 표준 (fold\_length) <lf-Poly-lab148>
],
  "연습문제 fold_length": body => body,
  "fold_length": [
#linked(65)[```coq
Definition fold_length {X : Type} (l : list X) : nat :=
  fold (fun _ n ⇒ S n) l 0.

Example test_fold_length1 : fold_length [4;7;0] = 3.
Proof. reflexivity. Qed.
```]

`fold_length`의 정확성을 증명하세요.
],
  "fold_length_correct": [
힌트: `simpl`이 `fold_length`를 단순화할 수 있을 것 같은데 아무 일도 하지 않는 상황에 빠질 수 있습니다. 그럴 때는 `unfold` 택틱을 사용해 단순화하기 전에 함수의 정의를 그 자리에 펼칠 수 있습니다. 예를 들면 `unfold` `fold_length.` `simpl.`처럼 합니다. 이 택틱은 다음 장에서 더 자세히 다룹니다.

#linked(66)[```coq
Theorem fold_length_correct : ∀ X (l : list X),
  fold_length l = length l.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```]

=== 연습문제: 별 3개, 표준 (fold\_map) <lf-Poly-lab149>

`map`도 `fold`를 써서 정의할 수 있습니다. 아래의 `fold_map`을 완성하세요.

#linked(67)[```coq
Definition fold_map {X Y: Type} (f: X → Y) (l: list X) : list Y
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
```]

`fold_map`이 올바르다는 정리 `fold_map_correct`를 작성하고 Rocq에서 증명하세요. (힌트: 이번에도 `simpl`로 단순화하기 전에 `unfold`로 펼치면 도움이 될 수 있다는 점을 기억하세요.)

#linked(68)[```coq
(* 여기를 채우세요 *)

(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_fold_map : option (nat×string) := None.
☐
```]

=== 연습문제: 별 2개, 고급 (currying) <lf-Poly-lab150>
],
  "연습문제 currying": body => body,
  "prod_curry": [
함수를 이 두 타입 사이에서 변환할 수 있습니다. `X` `×` `Y` `→` `Z`에서 `X` `→` `Y` `→` `Z`로 변환하는 것을 논리학자 Haskell Curry의 이름을 따서 _커링(currying)_이라고 부릅니다. `X` `→` `Y` `→` `Z`에서 `X` `×` `Y` `→` `Z`로 변환하는 것은 _언커링(uncurrying)_이라고 부릅니다.

커링은 다음과 같이 정의할 수 있습니다.

#linked(69)[```coq
Definition prod_curry {X Y Z : Type}
  (f : X × Y → Z) (x : X) (y : Y) : Z := f (x, y).
```]
],
  "prod_uncurry": linked(70)[```coq
Definition prod_uncurry {X Y Z : Type}
  (f : X → Y → Z) (p : X × Y) : Z
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
```],
  "uncurry_curry": none,
  "test_map1'": [
#linked(71)[```coq
Example test_map1': map (plus 3) [2;0;2] = [5;3;5].
Proof. reflexivity. Qed.
```]

생각해 볼 문제: 다음 명령들을 실행하기 전에 `prod_curry`와 `prod_uncurry`의 타입을 계산할 수 있나요?

#linked(72)[```coq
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
```]

=== 연습문제: 별 2개, 고급, 선택 (nth\_error\_informal) <lf-Poly-lab151>
],
  "연습문제 nth_error_informal": body => body,
  "nth?": ```coq
Fixpoint nth_error {X : Type} (l : list X) (n : nat) : option X :=
  match l with
  | [] ⇒ None
  | a :: l' ⇒ if n =? O then Some a else nth_error l' (pred n)
  end.
```,
  "추가 연습문제 2": ```coq
∀ X l n, length l = n → @nth_error X l n = None
```,
  "manual_grade_for_informal_proof": linked(73)[```coq
(* 여기를 채우세요 *)

(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_informal_proof : option (nat×string) := None.
☐
```],
  // 처치 수 (고급)
  "cnat": [
다음 연습문제들에서는 자연수를 정의하는 또 다른 방법인 _처치 수(Church numeral)_를 살펴봅니다. 처치 수라는 이름은 이를 고안한 수학자 Alonzo Church의 이름을 딴 것입니다. 자연수 `n`은 함수 `f`를 매개변수로 받아서 `f`를 `n`번 반복한 것을 반환하는 함수로 표현할 수 있습니다.

#linked(74)[```coq
Module Church.
Definition cnat := ∀ X : Type, (X → X) → X → X.
```]
],
  "one": linked(75)[```coq
Definition one : cnat :=
  fun (X : Type) (f : X → X) (x : X) ⇒ f x.
```],
  "two": linked(76)[```coq
Definition two : cnat :=
  fun (X : Type) (f : X → X) (x : X) ⇒ f (f x).
```],
  "zero": [
#linked(77)[```coq
Definition zero : cnat :=
  fun (X : Type) (f : X → X) (x : X) ⇒ x.
```]

더 일반적으로 말하면, 숫자 `n`은 `f`가 `n`번 나오는 `fun` `X` `f` `x` `⇒` `f` `(f` `...` `(f` `x)` `...)`로 쓸 수 있습니다. 이를 비형식적으로 `fun` `X` `f` `x` `⇒` `f^n` `x`라고 적기로 하고, `f^0` `x`는 그냥 `x`라고 약속합시다. 앞에서 정의한 `doit3times` 함수가 사실은 `3`의 처치 표현일 뿐이라는 점에 주목하세요.

#linked(78)[```coq
Definition three : cnat := @doit3times.
```]
],
  "zero'": [
처치 표현을 다르게 생각해 보면, 함수 `f`는 `X`에서의 다음 수 연산을 나타내고 값 `x`는 `X`의 영 원소를 나타낸다고 볼 수 있습니다. 이를 더 분명히 하기 위해 그런 이름으로 다시 쓸 수도 있습니다.

#linked(79)[```coq
Definition zero' : cnat :=
  fun (X : Type) (succ : X → X) (zero : X) ⇒ zero.
Definition one' : cnat :=
  fun (X : Type) (succ : X → X) (zero : X) ⇒ succ zero.
Definition two' : cnat :=
  fun (X : Type) (succ : X → X) (zero : X) ⇒ succ (succ zero).
```]
],
  "zero_church_peano": linked(80)[```coq
Example zero_church_peano : zero nat S O = 0.
Proof. reflexivity. Qed.

Example one_church_peano : one nat S O = 1.
Proof. reflexivity. Qed.

Example two_church_peano : two nat S O = 2.
Proof. reflexivity. Qed.
```],
  "scc": [
==== 연습문제: 별 2개, 고급 (church\_scc) <lf-Poly-lab153>

처치 수의 다음 수를 계산하는 함수를 정의하세요. 처치 수 `n`이 주어졌을 때, 그다음 수 `scc` `n`은 자신의 함수 인자를 `n`보다 한 번 더 반복해야 합니다. 즉 입력으로 `fun` `X` `f` `x` `⇒` `f^n` `x`가 주어지면 `scc`는 출력으로 `fun` `X` `f` `x` `⇒` `f^(n+1)` `x`를 내놓아야 합니다. 다시 말해 그것을 `n`번 한 다음 한 번 더 하는 것입니다.

#linked(81)[```coq
Definition scc (n : cnat) : cnat
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Example scc_1 : scc zero = one.
Proof. (* 여기를 채우세요 *) Admitted.

Example scc_2 : scc one = two.
Proof. (* 여기를 채우세요 *) Admitted.

Example scc_3 : scc two = three.
Proof. (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 3개, 고급 (church\_plus) <lf-Poly-lab154>
],
  "연습문제 church_plus": body => body,
  "plus": none,
  "plus_1": [
#linked(82)[```coq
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
```]

==== 연습문제: 별 3개, 고급 (church\_mult) <lf-Poly-lab155>

두 처치 수의 곱셈을 계산하는 함수를 정의하세요.

힌트: 처치 수에 넘기는 "다음 수" 인자가 꼭 `f`일 필요는 없습니다.

주의: Rocq에서는 처치 수에 타입 `X` 인자로 `cnat` 자체를 넘길 수 없습니다. 그렇게 하면 "Universe inconsistency" 오류가 납니다. 이는 타입이 자기 자신을 포함하는 역설을 막기 위한 Rocq의 방식입니다. 따라서 타입 인자는 바꾸지 말고 그대로 두세요.

#linked(83)[```coq
Definition mult (n m : cnat) : cnat
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Example mult_1 : mult one one = one.
Proof. (* 여기를 채우세요 *) Admitted.

Example mult_2 : mult zero (plus three three) = zero.
Proof. (* 여기를 채우세요 *) Admitted.

Example mult_3 : mult two three = plus three three.
Proof. (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 3개, 고급 (church\_exp) <lf-Poly-lab156>

거듭제곱:

두 처치 수의 거듭제곱을 계산하는 함수를 정의하세요.

힌트: 처치 수에 넘기는 타입 인자가 꼭 `X`일 필요는 없습니다. 하지만 이번에도 `cnat` 자체를 타입 인자로 넘길 수는 없습니다. 알맞은 타입을 찾기가 까다로울 수 있습니다.

#linked(84)[```coq
Definition exp (n m : cnat) : cnat
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Example exp_1 : exp two two = plus two two.
Proof. (* 여기를 채우세요 *) Admitted.

Example exp_2 : exp three zero = one.
Proof. (* 여기를 채우세요 *) Admitted.

Example exp_3 : exp three two = plus (mult two (mult two two)) one.
Proof. (* 여기를 채우세요 *) Admitted.
☐
```]

#linked(85)[```coq
End Church.
End Exercises.

(* 2026-08-24 10:03 *)
```]
],
)

#poly(..side(ids, parts))

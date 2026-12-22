import VersoManual
import SFVerso
import LF.Maps.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Maps: 전체 맵과 부분 맵" =>
%%%
tag := "Maps"
file := "Maps"
number := false
%%%

_맵_(map) 또는 _사전_(dictionary)은 일반적인 프로그래밍에서도, 프로그래밍 언어 이론에서도 어디에나 등장하는 자료 구조입니다. 앞으로 이어질 장들에서도 여러 곳에서 필요하게 됩니다.

맵은 또한 앞 장들에서 본 개념들을 활용해 보기에 좋은 사례이기도 합니다. 고차 함수(higher-order function)로 자료 구조를 만드는 방법(`Basics`와 `Poly`에서 다룸)과 리플렉션(reflection)을 이용해 증명을 간결하게 만드는 방법(`IndProp`에서 다룸)이 그렇습니다.

여기서는 맵을 두 종류로 정의합니다. 하나는 조회하려는 키가 없을 때 돌려줄 "기본" 원소를 포함하는 _전체_ 맵(total map)이고, 다른 하나는 그 대신 성공이나 실패를 나타내는 `option`을 반환하는 _부분_ 맵(partial map)입니다. 부분 맵은 전체 맵을 이용해 정의하며, 기본 원소로는 `None`을 씁니다.

# 표준 라이브러리
%%%
tag := "Maps-lab311"
file := "The-Standard-Library"
number := false
%%%

시작하기 전에 잠깐 옆길로 새겠습니다...

지금까지 본 장들과 달리, 이 장은 바로 앞 장을(그리고 추이적으로 그 이전의 모든 장을) `Require` `Import` 하지 않습니다. 대신 이 장부터는 필요한 정의와 정리를 Rocq의 표준 라이브러리(standard library)에서 직접 가져옵니다. 그래도 큰 차이는 느끼지 못할 것입니다. 우리가 만든 정의와 정리 가운데 표준 라이브러리와 겹치는 것은 모두 표준 라이브러리에 있는 대응물과 이름을 똑같이 붙이도록 신경 써 왔기 때문입니다.

```coq (links := 1)
From Stdlib Require Import Arith.
From Stdlib Require Import Bool.
From Stdlib Require Export Strings.String.
From Stdlib Require Import FunctionalExtensionality.
From Stdlib Require Import List.
Import ListNotations.
```

표준 라이브러리의 문서는 [https://rocq-prover.org/doc/V9.0.0/stdlib/index.html](https://rocq-prover.org/doc/V9.0.0/stdlib/index.html)에서 볼 수 있습니다.

`Search` 명령은 특정 타입의 대상이 등장하는 정리를 찾을 때 유용합니다. 사용법이 기억나지 않으면 {ref "Lists"}[Lists]를 다시 참고하세요.

어떤 표기법(notation)이 어떻게, 또 어디에 정의되어 있는지 알고 싶을 때는 `Locate` 명령이 유용합니다. 예를 들어, 표준 라이브러리에서 자연수 덧셈 연산은 어디에 정의되어 있을까요?

```coq
Locate "+".
```

(`+` 표기법은 여러 곳에 쓰이지만, 자연수에 대한 것은 하나뿐입니다.)

```coq
Print Init.Nat.add.
```

`Locate`의 다른 쓰임새는 {ref "Imp"}[Imp] 장에서 더 보게 됩니다.

# 식별자
%%%
tag := "Maps-lab312"
file := "Identifiers"
number := false
%%%

맵을 정의하려면 먼저 맵을 색인하는 데 쓸 키(key)의 타입이 필요합니다. `Lists.v`에서는 비슷한 목적으로 새로운 타입 `id`를 도입했지만, 여기서부터 _Software Foundations_의 끝까지는 Rocq 표준 라이브러리의 `string` 타입을 사용합니다.

문자열을 비교할 때는 표준 라이브러리의 `String` 모듈에 있는 함수 `eqb_refl`을 사용합니다.

```coq (links := 2)
Check String.eqb_refl :
  ∀ x : string, (x =? x)%string = true.
```

문자열 동등성(equality)에 관한 몇 가지 기본 성질(property)도 자주 사용할 것입니다...

```coq (links := 3)
Check String.eqb_eq :
  ∀ n m : string, (n =? m)%string = true ↔ n = m.
Check String.eqb_neq :
  ∀ n m : string, (n =? m)%string = false ↔ n ≠ m.
Check String.eqb_spec :
  ∀ x y : string, reflect (x = y) (String.eqb x y).
```

# 전체 맵
%%%
tag := "Maps-lab313"
file := "Total-Maps"
number := false
%%%

이 장의 주된 작업은 {ref "Lists"}[Lists] 장에서 본 것과 비슷하게 동작하는 부분 맵을 정의하고, 그 동작에 관한 보조정리(lemma)들을 함께 마련하는 것입니다.

다만 이번에는 키-값 쌍의 리스트 대신 _함수_를 사용해 맵을 만듭니다. 이 표현 방식의 장점은 맵을 좀 더 "외연적(extensional)"으로 바라볼 수 있다는 것입니다. 질의에 똑같이 응답하는 두 맵은 그저 "동치인" 리스트 구조로 표현되는 것이 아니라, 정확히 같은 함수로 표현됩니다. 덕분에 맵을 사용하는 증명이 단순해집니다.

부분 맵은 두 단계에 걸쳐 만들어 갑니다. 먼저 맵에 없는 키를 조회하면 기본값을 반환하는 _전체 맵_의 타입을 정의합니다.

```coq (links := 4)
Definition total_map (A : Type) := string → A.
```

직관적으로 말해, 원소 타입 `A`에 대한 전체 맵은 `string`을 조회해서 `A`를 내놓는 데 쓸 수 있는 함수일 뿐입니다.

함수 `t_empty`는 기본 원소를 받아 빈 전체 맵을 내놓습니다. 이 맵은 어떤 문자열에 적용하든 항상 그 기본 원소를 반환합니다.

```coq (links := 5)
Definition t_empty {A : Type} (v : A) : total_map A :=
  (fun _ ⇒ v).
```

더 흥미로운 것은 맵을 갱신하는 함수입니다. 이 함수는 (늘 그렇듯) 맵 `m`, 키 `x`, 값 `v`를 받아서, `x`는 `v`로 대응시키고 나머지 모든 키는 `m`이 대응시키는 대로 대응시키는 새 맵을 반환합니다. 여기서 새로운 점은 기존 함수를 새 함수로 감싸서 이런 효과를 낸다는 것입니다.

```coq (links := 6)
Definition t_update {A : Type} (m : total_map A)
                    (x : string) (v : A) :=
  fun x' ⇒ if String.eqb x x' then v else m x'.
```

이 정의는 고차 프로그래밍(higher-order programming)의 좋은 예입니다. `t_update`는 _함수_ `m`을 받아서, 원하는 맵처럼 동작하는 새 함수, 곧 `fun` `x'` `⇒` `...` 꼴의 함수를 내놓습니다.

예를 들어 `string`을 `bool`로 대응시키는 맵 가운데 `"foo"`와 `"bar"`는 `true`로, 나머지 모든 키는 `false`로 대응시키는 맵을 다음과 같이 만들 수 있습니다.

```coq (links := 7)
Definition examplemap :=
  t_update (t_update (t_empty false) "foo" true)
           "bar" true.
```

다음으로, 맵을 다루기 편하도록 몇 가지 표기법을 도입해 봅시다.

먼저, 기본값이 주어진 빈 전체 맵을 나타내는 데 다음 표기법을 사용합니다.

```coq (links := 8)
Notation "'__' '!->' v" := (t_empty v)
  (at level 100, right associativity).

Example example_empty := ( false).
```

이어서 기존 맵에 새 바인딩(binding)을 추가해 확장하는 것을 나타내는 기호 표기법을 도입합니다.

```coq (links := 9)
Notation "x '!->' v ';' m" := (t_update m x v)
                                (at level 100, v constr at level 100, right associativity).
```

이제 위의 `examplemap`은 다음과 같이 정의할 수 있습니다.

```coq (links := 10)
Definition examplemap' :=
  ( "bar" !-> true;
    "foo" !-> true;
    __    !-> false
  ).
```

이것으로 전체 맵의 정의가 끝났습니다. 참고로 이런 맵 표현에서는 `find` 연산을 따로 정의할 필요가 없습니다. 그냥 함수 적용이니까요!

이후 장들에서 맵을 사용하려면 맵이 어떻게 동작하는지에 관한 몇 가지 기본적인 사실이 필요합니다.

다음 연습문제들을 풀지 않더라도, 보조정리들의 진술만큼은 확실히 이해해 두세요!

(일부 증명에는 {ref "Logic"}[Logic] 장에서 다룬 함수 외연성(functional extensionality) 공리가 필요합니다.)

## 연습문제: 별 1개, 표준, 선택 (t\_apply\_empty)
%%%
tag := "Maps-lab314"
number := false
%%%

먼저, 빈 맵은 모든 키에 대해 자신의 기본 원소를 반환합니다.

```coq (links := 11)
Lemma t_apply_empty : ∀ (A : Type) (x : string) (v : A),
  (__ !-> v) x = v.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 표준, 선택 (t\_update\_eq)
%%%
tag := "Maps-lab315"
number := false
%%%

다음으로, 맵 `m`에서 키 `x`의 값을 새 값 `v`로 갱신한 뒤 `update`의 결과로 얻은 맵에서 `x`를 조회하면 `v`를 돌려받습니다.

```coq (links := 12)
Lemma t_update_eq : ∀ (A : Type) (m : total_map A) x v,
  (x !-> v ; m) x = v.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 표준, 선택 (t\_update\_neq)
%%%
tag := "Maps-lab316"
number := false
%%%

반면, 맵 `m`에서 키 `x₁`의 값을 갱신한 뒤 그 결과 맵에서 _다른_ 키 `x₂`를 조회하면, `m`이 내놓았을 것과 같은 결과를 얻습니다.

```coq (links := 13)
Theorem t_update_neq : ∀ (A : Type) (m : total_map A) x₁ x₂ v,
  x₁ ≠ x₂ →
  (x₁ !-> v ; m) x₂ = m x₂.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 표준, 선택 (t\_update\_shadow)
%%%
tag := "Maps-lab317"
number := false
%%%

맵 `m`에서 키 `x`의 값을 `v₁`으로 갱신하고, 다시 같은 키 `x`의 값을 다른 값 `v₂`로 갱신하면, 그 결과 맵은 `m`에 두 번째 `update`만 수행해서 얻은 더 단순한 맵과 똑같이 동작합니다(어떤 키에 적용하든 같은 결과를 냅니다).

```coq (links := 14)
Lemma t_update_shadow : ∀ (A : Type) (m : total_map A) x v₁ v₂,
  (x !-> v₂ ; x !-> v₁ ; m) = (x !-> v₂ ; m).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 표준 (t\_update\_same)
%%%
tag := "Maps-lab318"
number := false
%%%

`string` 타입의 값 `x₁`과 `x₂`가 주어졌을 때, `destruct` `(eqb_spec` `x₁` `x₂)` 택틱을 사용하면 `String.eqb` `x₁` `x₂`의 결과에 대한 경우 분석(case analysis)을 수행하는 동시에 `x₁`과 `x₂`의 (`=`라는 의미에서의) 동등성에 관한 가설(hypothesis)들을 만들어 낼 수 있습니다. {ref "IndProp"}[IndProp] 장의 예제를 본보기로 삼아, `String.eqb_spec`을 사용해 다음 정리를 증명하세요. 이 정리는 맵을 갱신하면서 키 `x`에 그 키가 `m`에서 이미 가지고 있던 값과 같은 값을 할당하면, 결과가 `m`과 같다는 것을 말합니다.

```coq (links := 15)
Theorem t_update_same : ∀ (A : Type) (m : total_map A) x,
  (x !-> m x ; m) = m.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 3개, 표준, 특히 유용 (t\_update\_permute)
%%%
tag := "Maps-lab319"
number := false
%%%

마찬가지로 `String.eqb_spec`을 사용해 `update` 함수의 마지막 성질 하나를 증명하세요. 맵 `m`에서 서로 다른 두 키의 값을 갱신할 때는 어떤 순서로 갱신하든 상관없다는 성질입니다.

```coq (links := 16)
Theorem t_update_permute : ∀ (A : Type) (m : total_map A)
                                  v₁ v₂ x₁ x₂,
  x₂ ≠ x₁ →
  (x₁ !-> v₁ ; x₂ !-> v₂ ; m)
  =
  (x₂ !-> v₂ ; x₁ !-> v₁ ; m).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

# 부분 맵
%%%
tag := "Maps-lab320"
file := "Partial-maps"
number := false
%%%

마지막으로, 전체 맵 위에 _부분 맵_을 정의합니다. 원소 타입이 `A`인 부분 맵은 그저 원소 타입이 `option` `A`이고 기본 원소가 `None`인 전체 맵입니다.

```coq (links := 17)
Definition partial_map (A : Type) := total_map (option A).

Definition empty {A : Type} : partial_map A :=
  t_empty None.

Definition update {A : Type} (m : partial_map A)
           (x : string) (v : A) :=
  (x !-> Some v ; m).
```

부분 맵에도 비슷한 표기법을 도입합니다.

```coq (links := 18)
Notation "x '⊢>' v ';' m" := (update m x v)
  (at level 0, x constr, v at level 200, right associativity).
```

마지막 경우가 빈 맵일 때는 그 부분을 생략해서 쓸 수도 있습니다.

```coq (links := 19)
Notation "x '⊢>' v" := (update empty x v)
  (at level 0, x constr, v at level 200).

Definition examplepmap :=
  ("Church" ⊢> true ; "Turing" ⊢> false).
```

이제 전체 맵에 관한 기본 보조정리들을 모두 어렵지 않게 부분 맵으로 옮겨 옵니다.

```coq (links := 20)
Lemma apply_empty : ∀ (A : Type) (x : string),
  @empty A x = None.
Proof.
  intros. unfold empty. rewrite t_apply_empty.
  reflexivity.
Qed.

Lemma update_eq : ∀ (A : Type) (m : partial_map A) x v,
  (x ⊢> v ; m) x = Some v.
Proof.
  intros. unfold update. rewrite t_update_eq.
  reflexivity.
Qed.
```

`update_eq` 보조정리는 증명에서 매우 자주 쓰입니다. 이 보조정리를 Rocq의 전역 "힌트 데이터베이스(hint database)"에 추가해 두면 `auto` 같은 증명 자동화(proof automation) 택틱이 이를 찾아 쓸 수 있습니다.

```coq (links := 21)
#[global] Hint Resolve update_eq : core.

Theorem update_neq : ∀ (A : Type) (m : partial_map A) x₁ x₂ v,
  x₂ ≠ x₁ →
  (x₂ ⊢> v ; m) x₁ = m x₁.
Proof.
  intros A m x₁ x₂ v H.
  unfold update. rewrite t_update_neq.
  - reflexivity.
  - apply H.
Qed.

Lemma update_shadow : ∀ (A : Type) (m : partial_map A) x v₁ v₂,
  (x ⊢> v₂ ; x ⊢> v₁ ; m) = (x ⊢> v₂ ; m).
Proof.
  intros A m x v₁ v₂. unfold update. rewrite t_update_shadow.
  reflexivity.
Qed.

Theorem update_same : ∀ (A : Type) (m : partial_map A) x v,
  m x = Some v →
  (x ⊢> v ; m) = m.
Proof.
  intros A m x v H. unfold update. rewrite <- H.
  apply t_update_same.
Qed.

Theorem update_permute : ∀ (A : Type) (m : partial_map A)
                                x₁ x₂ v₁ v₂,
  x₂ ≠ x₁ →
  (x₁ ⊢> v₁ ; x₂ ⊢> v₂ ; m) = (x₂ ⊢> v₂ ; x₁ ⊢> v₁ ; m).
Proof.
  intros A m x₁ x₂ v₁ v₂. unfold update.
  apply t_update_permute.
Qed.
```

마지막으로 하나 더 있습니다. 부분 맵에 대해서는 맵 포함 관계(map inclusion)라는 개념을 도입해 두면 편리합니다. 이는 한 맵의 모든 항목이 다른 맵에도 들어 있다는 것을 말합니다.

```coq (links := 22)
Definition includedin {A : Type} (m m' : partial_map A) :=
  ∀ x v, m x = Some v → m' x = Some v.
```

그러면 맵 갱신이 맵 포함 관계를 보존한다는 것, 즉 다음을 보일 수 있습니다.

```coq (links := 23)
Lemma includedin_update : ∀ (A : Type) (m m' : partial_map A)
                                 (x : string) (vx : A),
  includedin m m' →
  includedin (x ⊢> vx ; m) (x ⊢> vx ; m').
Proof.
  unfold includedin.
  intros A m m' x vx H.
  intros y vy.
  destruct (eqb_spec x y) as [Hxy | Hxy].
  - rewrite Hxy.
    rewrite update_eq. rewrite update_eq. intro H₁. apply H₁.
  - rewrite update_neq.
    + rewrite update_neq.
      × apply H.
      × apply Hxy.
    + apply Hxy.
Qed.
```

이 성질은 변수 바인딩이 있는 언어에 대해 추론할 때 꽤 유용합니다. 예를 들어 _Programming Language Foundations_에서 보게 될 단순 타입 람다 계산법(Simply Typed Lambda Calculus)이 그런 언어인데, 거기서는 주어진 스코프(scope)에서 어떤 프로그램 변수가 정의되어 있는지 추적하는 데 맵을 사용합니다.

```coq
(* 2026-08-24 09:55 *)
```

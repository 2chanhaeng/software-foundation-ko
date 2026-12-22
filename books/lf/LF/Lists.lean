import VersoManual
import SFVerso
import LF.Lists.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Lists: 구조화된 데이터 다루기" =>
%%%
tag := "Lists"
file := "Lists"
number := false
%%%

```coq (links := 1)
From LF Require Export Induction.
Module NatList.
```

# 자연수의 쌍
%%%
tag := "Lists-lab82"
file := "Pairs-of-Numbers"
number := false
%%%

`Inductive` 타입 정의에서 각 생성자는 인자를 몇 개든 받을 수 있습니다. 하나도 받지 않을 수도 있고(`true`와 `O`처럼), 하나를 받을 수도 있고(`S`처럼), 여러 개를 받을 수도 있습니다(`nybble`이나 다음 예처럼).

```coq (links := 2)
Inductive natprod : Type :=
  | pair (n₁ n₂ : nat).
```

이 선언은 이렇게 읽을 수 있습니다. "자연수 쌍을 만드는 유일한 방법은 생성자 `pair`를 `nat` 타입의 인자 두 개에 적용하는 것이다."

```coq (links := 3)
Check (pair 3 5) : natprod.
```

그러면 쌍의 첫째 성분과 둘째 성분을 꺼내는 함수를 패턴 매칭으로 정의할 수 있습니다.

```coq (links := 4)
Definition fst (p : natprod) : nat :=
  match p with
  | pair x y ⇒ x
  end.

Definition snd (p : natprod) : nat :=
  match p with
  | pair x y ⇒ y
  end.

Compute (fst (pair 3 5)).
(* ===> 3 *)
```

쌍은 앞으로 아주 많이 쓰이므로 `pair` `x` `y` 대신 표준 수학 표기법인 `(x,y)`로 쓸 수 있으면 편리합니다. `Notation` 선언을 쓰면 Rocq가 이 표기를 허용하도록 할 수 있습니다.

```coq (links := 5)
Notation "( x , y )" := (pair x y).
```

새 표기법은 식에서도, 패턴 매칭에서도 쓸 수 있습니다.

```coq (links := 6)
Compute (fst (3,5)).

Definition fst' (p : natprod) : nat :=
  match p with
  | (x,y) ⇒ x
  end.

Definition snd' (p : natprod) : nat :=
  match p with
  | (x,y) ⇒ y
  end.

Definition swap_pair (p : natprod) : natprod :=
  match p with
  | (x,y) ⇒ (y,x)
  end.
```

쌍에 대한 패턴 매칭(괄호가 있는 `(x,` `y)`)을 앞에서 본 "다중 패턴" 구문(괄호가 없는 `x,` `y`)과 혼동하지 않도록 유의하세요. 위의 예들은 원소가 `x`와 `y`인 쌍 하나에 대해 패턴 매칭을 하는 반면, 예를 들어 {ref "Basics"}[Basics]에 나온 `minus`의 정의는 두 값 `n`과 `m`에 대해 패턴 매칭을 합니다.

```coq
Fixpoint minus (n m : nat) : nat :=
  match n, m with
  | O   , _    ⇒ O
  | S _ , O    ⇒ n
  | S n', S m' ⇒ minus n' m'
  end.
```

사소한 차이지만 둘이 같지 않다는 점은 알아 둘 만합니다. 예를 들어 다음 정의들은 올바르지 않습니다.

```coq
(* Can't match on a pair with multiple patterns: *)
Definition bad_fst (p : natprod) : nat :=
  match p with
  | x, y ⇒ x
  end.

(* Can't match on multiple values with pair patterns: *)
Definition bad_minus (n m : nat) : nat :=
  match n, m with
  | (O   , _   ) ⇒ O
  | (S _ , O   ) ⇒ n
  | (S n', S m') ⇒ bad_minus n' m'
  end.
```

쌍에 관한 성질을 조금 특이한 방식으로 진술하면 때로는 reflexivity와 그 안에 내장된 단순화만으로 증명을 끝낼 수 있습니다.

```coq (links := 7)
Theorem surjective_pairing' : ∀ (n m : nat),
  (n,m) = (fst (n,m), snd (n,m)).
Proof.
  reflexivity. Qed.
```

하지만 보조정리를 좀 더 자연스러운 방식으로 진술하면 `reflexivity`만으로는 부족합니다.

```coq (links := 8)
Theorem surjective_pairing_stuck : ∀ (p : natprod),
  p = (fst p, snd p).
Proof.
  simpl. (* 아무것도 축약하지 않습니다! *)
Abort.
```

그 대신 `simpl`이 `fst`와 `snd`의 패턴 매칭을 수행할 수 있도록 `p`의 구조를 드러내야 합니다. 이는 `destruct`로 할 수 있습니다.

```coq (links := 9)
Theorem surjective_pairing : ∀ (p : natprod),
  p = (fst p, snd p).
Proof.
  intros p. destruct p as [n m]. simpl. reflexivity. Qed.
```

`nat`에 대해 `destruct`를 쓰면 하위 목표가 두 개 생기던 것과 달리, 여기서는 `destruct`가 하위 목표를 하나만 만든다는 점에 주목하세요. `natprod`를 만드는 방법이 한 가지뿐이기 때문입니다.

## 연습문제: 별 1개, 표준 (snd\_fst\_is\_swap)
%%%
tag := "Lists-lab83"
number := false
%%%

```coq (links := 10)
Theorem snd_fst_is_swap : ∀ (p : natprod),
  (snd p, fst p) = swap_pair p.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 1개, 표준, 선택 (fst\_swap\_is\_snd)
%%%
tag := "Lists-lab84"
number := false
%%%

```coq (links := 11)
Theorem fst_swap_is_snd : ∀ (p : natprod),
  fst (swap_pair p) = snd p.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

# 자연수의 리스트
%%%
tag := "Lists-lab85"
file := "Lists-of-Numbers"
number := false
%%%

쌍의 정의를 일반화하면 자연수 _리스트_의 타입을 이렇게 기술할 수 있습니다. "리스트는 빈 리스트이거나, 자연수 하나와 다른 리스트 하나의 쌍이다."

```coq (links := 12)
Inductive natlist : Type :=
  | nil
  | cons (n : nat) (l : natlist).
```

예를 들어 원소가 세 개인 리스트는 다음과 같습니다.

```coq (links := 13)
Definition mylist := cons 1 (cons 2 (cons 3 nil)).
```

쌍과 마찬가지로 리스트도 익숙한 표기법으로 쓸 수 있으면 편리합니다. 다음 선언들을 쓰면 `::` 기호를 중위 `cons` 연산자로, 대괄호를 리스트를 만드는 "외위(outfix)" 표기법으로 쓸 수 있습니다.

```coq (links := 14)
Notation "x :: l" := (cons x l)
                     (at level 60, right associativity).
Notation "[ ]" := nil.
Notation "[ x ; .. ; y ]" := (cons x .. (cons y nil) ..).
```

이 선언들의 세부 사항을 이해할 필요는 없지만, 궁금한 분을 위해 대략 어떤 일이 일어나는지 설명하겠습니다. "`right` `associativity`" 표기는 `::` 연산자가 여러 번 쓰인 식에 괄호를 어떻게 칠지 Rocq에게 알려 줍니다. 그래서 예를 들어 다음 세 선언은 정확히 같은 뜻입니다.

```coq (links := 15)
Definition mylist1 := 1 :: (2 :: (3 :: nil)).
Definition mylist2 := 1 :: 2 :: 3 :: nil.
Definition mylist3 := [1;2;3].
```

"`at` `level` `60`" 부분은 `::` 연산자와 다른 중위 연산자가 함께 쓰인 식에 괄호를 어떻게 칠지 Rocq에게 알려 줍니다. 예를 들어 우리는 `+`를 `plus` 함수의 중위 표기법으로 레벨 50에 정의했으므로,

```coq
Notation "x + y" := (plus x y) (at level 50, left associativity).
```

`+` 연산자가 `::`보다 더 강하게 결합합니다. 따라서 `1` `+` `2` `::` `[3]`은 예상대로 `1` `+` `(2` `::` `[3])`이 아니라 `(1` `+` `2)` `::` `[3]`으로 파싱됩니다.

(`.v` 파일에서 "`1` `+` `2` `::` `[3]`" 같은 식을 읽으면 조금 헷갈릴 수 있습니다. 3을 둘러싼 안쪽 대괄호는 리스트를 나타내지만, HTML 렌더링에서는 보이지 않는 바깥쪽 대괄호는 괄호로 묶인 부분을 일반 본문이 아니라 Rocq 코드로 표시하라고 "rocq doc" 도구에 지시하는 것입니다.)

위의 두 번째와 세 번째 `Notation` 선언은 리스트를 위한 표준 대괄호 표기법을 도입합니다. 세 번째 선언의 우변은 n항 표기법을 선언하고 이를 이항 생성자의 중첩된 나열로 번역하는 Rocq의 구문을 보여 줍니다.

거듭 말하지만, 이런 파싱 세부 사항 중 알쏭달쏭한 것이 있더라도 걱정하지 마세요. 이 강의에서 필요한 표기법은 모두 미리 정의해 드립니다.

## 반복
%%%
tag := "Lists-lab86"
number := false
%%%

이제 리스트를 만들고 조작하는 함수 몇 가지를 살펴봅시다. 첫 번째는 `repeat` 함수입니다. 이 함수는 자연수 `n`과 `count`를 받아서, 모든 원소가 `n`이고 길이가 `count`인 리스트를 반환합니다.

```coq (links := 16)
Fixpoint repeat (n count : nat) : natlist :=
  match count with
  | O ⇒ nil
  | S count' ⇒ n :: (repeat n count')
  end.
```

## 길이
%%%
tag := "Lists-lab87"
number := false
%%%

`length` 함수는 리스트의 길이를 계산합니다.

```coq (links := 17)
Fixpoint length (l:natlist) : nat :=
  match l with
  | nil ⇒ O
  | h :: t ⇒ S (length t)
  end.
```

## 이어 붙이기
%%%
tag := "Lists-lab88"
number := false
%%%

`app` 함수는 두 리스트를 이어 붙입니다(연결합니다).

```coq (links := 18)
Fixpoint app (l₁ l₂ : natlist) : natlist :=
  match l₁ with
  | nil    ⇒ l₂
  | h :: t ⇒ h :: (app t l₂)
  end.
```

`app`은 아주 많이 쓰일 것이므로, 이번에도 중위 연산자를 마련해 두면 편리합니다.

```coq (links := 19)
Notation "x ++ y" := (app x y)
                     (right associativity, at level 60).

Example test_app1:             [1;2;3] ++ [4;5] = [1;2;3;4;5].
Proof. reflexivity. Qed.
Example test_app2:             nil ++ [4;5] = [4;5].
Proof. reflexivity. Qed.
Example test_app3:             [1;2;3] ++ nil = [1;2;3].
Proof. reflexivity. Qed.
```

## 머리와 꼬리
%%%
tag := "Lists-lab89"
number := false
%%%

리스트를 다룰 때 쓸모 있는 함수를 두 개 더 소개합니다. `hd` 함수는 리스트의 첫 원소("머리")를 반환하고, `tl`은 첫 원소를 뺀 나머지 전부("꼬리")를 반환합니다. 빈 리스트에는 첫 원소가 없으므로, 그런 경우에 반환할 기본값을 인자로 넘겨줍니다.

```coq (links := 20)
Definition hd (default : nat) (l : natlist) : nat :=
  match l with
  | nil ⇒ default
  | h :: t ⇒ h
  end.

Definition tl (l : natlist) : natlist :=
  match l with
  | nil ⇒ nil
  | h :: t ⇒ t
  end.

Example test_hd₁:             hd 0 [1;2;3] = 1.
Proof. reflexivity. Qed.
Example test_hd₂:             hd 0 [] = 0.
Proof. reflexivity. Qed.
Example test_tl:              tl [1;2;3] = [2;3].
Proof. reflexivity. Qed.
```

## 연습문제
%%%
tag := "Lists-lab90"
number := false
%%%

### 연습문제: 별 2개, 표준, 특히 유용 (list\_funs)
%%%
tag := "Lists-lab91"
number := false
%%%

아래의 `nonzeros`, `oddmembers`, `countoddmembers` 정의를 완성하세요. 이 함수들이 무엇을 해야 하는지는 테스트를 보면 알 수 있습니다.

```coq (links := 21)
Fixpoint nonzeros (l:natlist) : natlist
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Example test_nonzeros:
  nonzeros [0;1;0;2;3;0;0] = [1;2;3].
  (* 여기를 채우세요 *) Admitted.

Fixpoint oddmembers (l:natlist) : natlist
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Example test_oddmembers:
  oddmembers [0;1;0;2;3;0;0] = [1;3].
  (* 여기를 채우세요 *) Admitted.
```

다음 문제인 `countoddmembers`에는 `Fixpoint` 대신 `Definition` 키워드를 쓰는 머리부를 주었습니다. 문제를 이렇게 낸 이유는 재귀적 정의를 직접 작성하기보다 이미 정의된 함수들을 이용해 구현하도록 유도하기 위해서입니다.

```coq (links := 22)
Definition countoddmembers (l:natlist) : nat
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Example test_countoddmembers1:
  countoddmembers [1;0;3;1;4;5] = 4.
  (* 여기를 채우세요 *) Admitted.

Example test_countoddmembers2:
  countoddmembers [0;2;4] = 0.
  (* 여기를 채우세요 *) Admitted.

Example test_countoddmembers3:
  countoddmembers nil = 0.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 3개, 고급 (alternate)
%%%
tag := "Lists-lab92"
number := false
%%%

다음 `alternate`의 정의를 완성하세요. 이 함수는 두 리스트를 하나로 엮는데, 첫 번째 리스트에서 가져온 원소와 두 번째 리스트에서 가져온 원소를 번갈아 놓습니다. 더 구체적인 예는 아래 테스트를 보세요.

힌트: `alternate`를 자연스럽게 작성하는 방법 중에는, {ref "Basics"}[Basics]에서 언급한 대로 모든 `Fixpoint` 정의가 _구조적 재귀_여야 한다는 Rocq의 요구 사항을 만족하지 못하는 것들이 있습니다. 이 문제에 부딪힌다면, 앞에서 본 "다중 패턴" 구문을 써서 두 리스트에 대해 동시에 패턴 매칭을 하는 방법을 생각해 보세요.

```coq (links := 23)
Fixpoint alternate (l₁ l₂ : natlist) : natlist
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Example test_alternate1:
  alternate [1;2;3] [4;5;6] = [1;4;2;5;3;6].
  (* 여기를 채우세요 *) Admitted.

Example test_alternate2:
  alternate [1] [4;5;6] = [1;4;5;6].
  (* 여기를 채우세요 *) Admitted.

Example test_alternate3:
  alternate [1;2;3] [4] = [1;4;2;3].
  (* 여기를 채우세요 *) Admitted.

Example test_alternate4:
  alternate [] [20;30] = [20;30].
  (* 여기를 채우세요 *) Admitted.
☐
```

## 리스트로 표현한 백
%%%
tag := "Lists-lab93"
number := false
%%%

`bag`(또는 `multiset`)은 집합과 비슷하지만, 각 원소가 한 번만이 아니라 여러 번 나타날 수 있다는 점이 다릅니다. 자연수 백을 표현하는 한 가지 방법은 리스트로 나타내는 것입니다.

```coq (links := 24)
Definition bag := natlist.
```

### 연습문제: 별 3개, 표준, 특히 유용 (bag\_functions)
%%%
tag := "Lists-lab94"
number := false
%%%

백을 위한 함수 `count`, `sum`, `add`, `member`의 다음 정의를 완성하세요.

```coq (links := 25)
Fixpoint count (v : nat) (s : bag) : nat
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
```

이 증명들은 모두 `reflexivity`로 끝낼 수 있습니다.

```coq (links := 26)
Example test_count1:              count 1 [1;2;3;1;4;1] = 3.
 (* 여기를 채우세요 *) Admitted.
Example test_count2:              count 6 [1;2;3;1;4;1] = 0.
 (* 여기를 채우세요 *) Admitted.
```

다중집합의 `sum`은 집합의 `union`과 비슷합니다. `sum` `a` `b`는 `a`의 원소와 `b`의 원소를 모두 담고 있습니다. (수학자들은 보통 다중집합의 `union`을 조금 다르게 — 합 대신 최댓값을 써서 — 정의하는데, 그래서 이 연산을 `union`이라고 부르지 않습니다.)

인자에 명시적인 이름을 붙이지 않은 머리부를 일부러 드렸습니다. 머리부를 바꾸지 말고, 이미 정의된 함수를 이용해 `sum`을 구현하세요.

```coq (links := 27)
Definition sum : bag → bag → bag
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Example test_sum1:              count 1 (sum [1;2;3] [1;4;1]) = 3.
 (* 여기를 채우세요 *) Admitted.

Definition add (v : nat) (s : bag) : bag
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Example test_add1:                count 1 (add 1 [1;4;1]) = 3.
 (* 여기를 채우세요 *) Admitted.
Example test_add2:                count 5 (add 1 [1;4;1]) = 0.
 (* 여기를 채우세요 *) Admitted.

Fixpoint member (v : nat) (s : bag) : bool
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Example test_member1:             member 1 [1;4;1] = true.
 (* 여기를 채우세요 *) Admitted.

Example test_member2:             member 2 [1;4;1] = false.
(* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 3개, 표준, 선택 (bag\_more\_functions)
%%%
tag := "Lists-lab95"
number := false
%%%

연습 삼아 작성해 볼 `bag` 함수를 몇 가지 더 소개합니다.

`remove_one`을 제거할 수가 들어 있지 않은 백에 적용하면, 그 백을 바꾸지 않고 그대로 반환해야 합니다. (이 연습문제는 선택 사항이지만, 고급 과정을 밟는 학생은 뒤의 연습문제를 위해 `remove_one`의 정의를 채워야 합니다.)

```coq (links := 28)
Fixpoint remove_one (v : nat) (s : bag) : bag
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Example test_remove_one1:
  count 5 (remove_one 5 [2;1;5;4;1]) = 0.
  (* 여기를 채우세요 *) Admitted.

Example test_remove_one2:
  count 5 (remove_one 5 [2;1;4;1]) = 0.
  (* 여기를 채우세요 *) Admitted.

Example test_remove_one3:
  count 4 (remove_one 5 [2;1;4;5;1;4]) = 2.
  (* 여기를 채우세요 *) Admitted.

Example test_remove_one4:
  count 5 (remove_one 5 [2;1;5;4;5;1;4]) = 1.
  (* 여기를 채우세요 *) Admitted.

Fixpoint remove_all (v:nat) (s:bag) : bag
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Example test_remove_all1:  count 5 (remove_all 5 [2;1;5;4;1]) = 0.
 (* 여기를 채우세요 *) Admitted.
Example test_remove_all2:  count 5 (remove_all 5 [2;1;4;1]) = 0.
 (* 여기를 채우세요 *) Admitted.
Example test_remove_all3:  count 4 (remove_all 5 [2;1;4;5;1;4]) = 2.
 (* 여기를 채우세요 *) Admitted.
Example test_remove_all4:  count 5 (remove_all 5 [2;1;5;4;5;1;4;5;1;4]) = 0.
 (* 여기를 채우세요 *) Admitted.

Fixpoint included (s₁ : bag) (s₂ : bag) : bool
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Example test_included1:              included [1;2] [2;1;4;1] = true.
 (* 여기를 채우세요 *) Admitted.
Example test_included2:              included [1;2;2] [2;1;4;1] = false.
 (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준, 선택 (add\_inc\_count)
%%%
tag := "Lists-lab96"
number := false
%%%

백에 값을 하나 추가하면 그 값의 개수가 1 늘어나야 합니다. 이를 정리로 진술하고 Rocq에서 증명하세요.

```coq (links := 29)
(*
Theorem add_inc_count : ...
Proof.
  ...
Qed.
*)

(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_add_inc_count : option (nat×string) := None.
☐
```

# 리스트에 관한 추론
%%%
tag := "Lists-lab97"
file := "Reasoning-About-Lists"
number := false
%%%

자연수에서와 마찬가지로, 리스트를 처리하는 함수에 관한 간단한 사실은 때로는 단순화만으로 완전히 증명할 수 있습니다. 예를 들어 이 정리는 `reflexivity`만으로 충분합니다...

```coq (links := 30)
Theorem nil_app : ∀ l : natlist,
  [] ++ l = l.
Proof. reflexivity. Qed.
```

...왜냐하면 `app`의 정의에서 `[]` 값이 "조사 대상(scrutinee)"(match가 값을 "조사하는" 식)에 치환되어 match 자체를 단순화할 수 있기 때문입니다.

또한 자연수에서와 마찬가지로, 알지 못하는 리스트가 가질 수 있는 모양(비어 있거나 비어 있지 않거나)에 대해 경우 분석을 하면 도움이 될 때가 있습니다.

```coq (links := 31)
Theorem tl_length_pred : ∀ l:natlist,
  pred (length l) = length (tl l).
Proof.
  intros l. destruct l as [| n l'].
  - (* l = nil *)
    reflexivity.
  - (* l = cons n l' *)
    reflexivity. Qed.
```

여기서 `nil` 경우가 통하는 것은 `tl` `nil` `=` `nil`로 정의하기로 했기 때문입니다. 여기서 `destruct` 택틱에 붙인 `as` 표기가 `n`과 `l'`이라는 두 이름을 도입한다는 점에 주목하세요. 이는 리스트의 `cons` 생성자가 인자 두 개(만들어지는 리스트의 머리와 꼬리)를 받는다는 사실에 대응합니다.

하지만 리스트에 관한 흥미로운 정리를 증명하려면 대개 귀납법이 필요합니다. 그 방법을 이어서 살펴보겠습니다.

(짧은 설교: 내용이 깊어질수록 증명 스크립트를 그저 _읽기만_ 해서는 별 도움이 되지 않습니다. 그보다는 Rocq로 각 증명을 한 단계씩 자세히 따라가 보면서 각 단계가 무엇을 이루는지 생각해 보는 것이 중요합니다. 그러지 않으면 연습문제에 이르렀을 때 무슨 소리인지 전혀 알 수 없게 되리라는 것은 거의 확실합니다. 더 말하지 않겠습니다.)

## 리스트에 대한 귀납법
%%%
tag := "Lists-lab98"
number := false
%%%

`natlist` 같은 데이터 타입에 대한 귀납법에 의한 증명은 표준적인 자연수 귀납법보다 조금 덜 익숙하지만, 아이디어는 똑같이 간단합니다. 각 `Inductive` 선언은 선언된 생성자들로 쌓아 올릴 수 있는 데이터 값들의 집합을 정의합니다. 예를 들어 불리언은 `true`이거나 `false`이고, 자연수는 `O`이거나 다른 자연수에 `S`를 적용한 것이며, 리스트는 `nil`이거나 자연수 하나와 리스트 하나에 `cons`를 적용한 것입니다. 게다가 선언된 생성자들을 서로에게 적용한 것이 귀납적으로 정의된 집합의 원소가 가질 수 있는 _유일한_ 모양입니다.

이 마지막 사실에서 곧바로 귀납적으로 정의된 집합에 관해 추론하는 방법이 나옵니다. 자연수는 `O`이거나 어떤 _더 작은_ 자연수에 `S`를 적용한 것이고, 리스트는 `nil`이거나 어떤 자연수와 어떤 _더 작은_ 리스트에 `cons`를 적용한 것이며, 다른 타입도 마찬가지입니다. 따라서 리스트 `l`을 언급하는 어떤 명제 `P`를 염두에 두고 `P`가 _모든_ 리스트에 대해 성립함을 논증하고 싶다면, 다음과 같이 추론할 수 있습니다.

* 먼저, `l`이 `nil`일 때 `P`가 `l`에 대해 참임을 보입니다.

* 그다음, 어떤 자연수 `n`과 어떤 더 작은 리스트 `l'`에 대해 `l`이 `cons` `n` `l'`일 때, `P`가 `l'`에 대해 참이라고 가정하고 `P`가 `l`에 대해 참임을 보입니다.

더 큰 리스트는 언제나 더 작은 리스트로 쪼갤 수 있고 결국에는 `nil`에 이르므로, 이 두 논증을 합치면 모든 리스트 `l`에 대해 `P`가 참임이 확립됩니다.

구체적인 예를 들어 보겠습니다.

```coq (links := 32)
Theorem app_assoc : ∀ l₁ l₂ l₃ : natlist,
  (l₁ ++ l₂) ++ l₃ = l₁ ++ (l₂ ++ l₃).
Proof.
  intros l₁ l₂ l₃. induction l₁ as [| n l₁' IHl1'].
  - (* l1 = nil *)
    reflexivity.
  - (* l1 = cons n l1' *)
    simpl. rewrite → IHl1'. reflexivity. Qed.
```

자연수에 대한 귀납법에서 본 것처럼, `induction` 택틱에 넘긴 `as...` 절이 `cons` 경우에서 더 작은 리스트 `l₁'`에 대응하는 귀납 가설에 이름을 붙여 준다는 점에 주목하세요.

이번에도 이 Rocq 증명은 정적인 문서로서는 그다지 많은 것을 알려 주지 않습니다. 대화형 Rocq 세션에서 증명을 읽으면서 각 지점의 현재 목표와 문맥을 볼 수 있다면 무슨 일이 일어나는지 쉽게 알 수 있지만, 이 상태는 Rocq 증명의 글로 적힌 부분에는 드러나지 않습니다. 그래서 자연어 증명, 즉 사람이 읽도록 쓴 증명이라면 더 명시적인 이정표를 담을 것입니다. 특히 두 번째 경우에서 귀납 가설이 정확히 무엇인지 다시 짚어 주면 읽는 사람이 길을 잃지 않는 데 도움이 됩니다.

비교를 위해 같은 정리의 비형식적 증명을 보이겠습니다.

_정리_: 모든 리스트 `l₁`, `l₂`, `l₃`에 대해 `(l₁` `++` `l₂)` `++` `l₃` `=` `l₁` `++` `(l₂` `++` `l₃)`입니다.

_증명_: `l₁`에 대한 귀납법으로 증명합니다.

* 먼저 `l₁` `=` `[]`인 경우를 생각해 봅시다. 우리는 다음을 보여야 합니다.

  ```coq
  ([] ++ l₂) ++ l₃ = [] ++ (l₂ ++ l₃),
  ```

  이는 `++`의 정의에서 바로 따라 나옵니다.

* 다음으로 `l₁` `=` `n::l₁'`이고 다음이 성립한다고 합시다(귀납 가설).

  ```coq
  (l₁' ++ l₂) ++ l₃ = l₁' ++ (l₂ ++ l₃)
  ```

  우리는 다음을 보여야 합니다.

  ```coq
  ((n :: l₁') ++ l₂) ++ l₃ = (n :: l₁') ++ (l₂ ++ l₃).
  ```

  `++`의 정의에 따라 이는 다음 식에서 따라 나옵니다.

  ```coq
  n :: ((l₁' ++ l₂) ++ l₃) = n :: (l₁' ++ (l₂ ++ l₃)),
  ```

  그리고 이 식은 귀납 가설에서 곧바로 얻어집니다. ☐

### 진술 일반화하기
%%%
tag := "Lists-lab99"
number := false
%%%

어떤 상황에서는 진술을 귀납법으로 증명하기 위해 그 진술을 일반화해야 합니다. 직관적으로 말하면, 더 일반적인 진술이 더 일반적인(더 강한) 귀납 가설을 낳기 때문입니다. 증명하다가 막혔다면, 한발 물러서서 더 강한 진술을 증명할 수 있는지 살펴보면 도움이 될 수 있습니다.

```coq (links := 33)
Theorem repeat_double_firsttry : ∀ c n: nat,
  repeat n c ++ repeat n c = repeat n (c + c).
Proof.
  intros c. induction c as [| c' IHc'].
  - (* c = 0 *)
    intros n. simpl. reflexivity.
  - (* c = S c' *)
    intros n. simpl.
    (*  이제 막힌 것 같습니다.  IH로는
        repeat n (c' + S c')를 재작성할 수 없습니다. IH는
        repeat n (c' + c')에만 쓸 수 있기 때문입니다. 여기서 IH가 좀 더 너그러웠다면
        (예를 들어 두 번째 피가수가 무엇이든 쓸 수 있었다면)
        증명이 끝까지 진행되었을 것입니다. *)
Abort.
```

더 일반적인 귀납 가설을 얻으려면 진술을 다음과 같이 일반화하면 됩니다.

```coq (links := 34)
Theorem repeat_plus: ∀ c₁ c₂ n: nat,
    repeat n c₁ ++ repeat n c₂ = repeat n (c₁ + c₂).
Proof.
  intros c₁ c₂ n.
  induction c₁ as [| c₁' IHc1'].
  - simpl. reflexivity.
  - simpl.
    rewrite <- IHc1'.
    reflexivity.
  Qed.
```

### 리스트 뒤집기
%%%
tag := "Lists-lab100"
number := false
%%%

리스트에 대한 귀납적 증명의 조금 더 복잡한 예로, `app`을 써서 리스트를 뒤집는 함수 `rev`를 정의했다고 합시다.

```coq (links := 35)
Fixpoint rev (l:natlist) : natlist :=
  match l with
  | nil    ⇒ nil
  | h :: t ⇒ rev t ++ [h]
  end.

Example test_rev1:            rev [1;2;3] = [3;2;1].
Proof. reflexivity. Qed.
Example test_rev2:            rev nil = nil.
Proof. reflexivity. Qed.
```

조금 더 도전적인 것으로, 리스트를 뒤집어도 길이가 변하지 않음을 증명해 봅시다. 첫 시도는 후속자 경우에서 막힙니다...

```coq (links := 36)
Theorem rev_length_firsttry : ∀ l : natlist,
  length (rev l) = length l.
Proof.
  intros l. induction l as [| n l' IHl'].
  - (* l = nil *)
    reflexivity.
  - (* l = n :: l' *)
    (* 이것이 까다로운 경우입니다.  평소처럼
       단순화로 시작해 봅시다. *)
    simpl.
    (* 이제 막힌 것 같습니다. 목표는 ++가 들어 있는
       등식인데, 당장의 문맥에도 전역 환경에도
       쓸 만한 등식이 하나도
       없습니다!  IH로 목표를 재작성하면
       조금은 진전할 수 있습니다... *)
    rewrite <- IHl'.
    (* ... 하지만 이제 더는 나아갈 수 없습니다. *)
Abort.
```

진전을 이루기 위한 첫 시도는 지금 이 지점에서 부족한 진술을 그대로 증명하는 것입니다. 하지만 이 시도는 귀납 가설이 충분히 일반적이지 않아서 실패합니다.

```coq (links := 37)
Theorem app_rev_length_S_firsttry: ∀ l n,
  length (rev l ++ [n]) = S (length (rev l)).
Proof.
  intros l. induction l as [| m l' IHl'].
  - (* l =  *)
    intros n. simpl. reflexivity.
  - (* l = m:: l' *)
    intros n. simpl.
    (* IHl'을 적용할 수 없습니다. *)
Abort.
```

알고 보면 위의 보조정리는 필요 이상으로 구체적입니다. 이 보조정리를 강화해서 뒤집힌 리스트뿐 아니라 일반적인 리스트에도 통하게 만들 수 있습니다.

```coq (links := 38)
Theorem app_length_S: ∀ l n,
  length (l ++ [n]) = S (length l).
Proof.
  intros l n. induction l as [| m l' IHl'].
  - (* l =  *)
    simpl. reflexivity.
  - (* l = m:: l' *)
    simpl.
    rewrite IHl'.
    reflexivity.
Qed.
```

이제 원래의 증명을 완성할 수 있습니다.

```coq (links := 39)
Theorem rev_length : ∀ l : natlist,
  length (rev l) = length l.
Proof.
  intros l. induction l as [| n l' IHl'].
  - (* l = nil *)
    reflexivity.
  - (* l = cons *)
    simpl.
    rewrite → app_length_S.
    rewrite → IHl'.
    reflexivity.
Qed.
```

위에서 증명한 `app_length_S` 보조정리는 두 번째 리스트에 원소가 딱 하나만 있어야 한다는 점에서 적용 범위가 꽤 좁습니다. 임의의 두 리스트에 대한 더 일반적인 버전을 증명할 수 있습니다.

```coq (links := 40)
Theorem app_length : ∀ l₁ l₂ : natlist,
  length (l₁ ++ l₂) = (length l₁) + (length l₂).
Proof.
  (* 수업 시간에 풀이함 *)
  intros l₁ l₂. induction l₁ as [| n l₁' IHl1'].
  - (* l1 = nil *)
    reflexivity.
  - (* l1 = cons *)
    simpl. rewrite → IHl1'. reflexivity. Qed.
```

비교를 위해 이 두 정리의 비형식적 증명을 보이겠습니다.

_정리_: 모든 리스트 `l₁`과 `l₂`에 대해 `length` `(l₁` `++` `l₂)` `=` `length` `l₁` `+` `length` `l₂`입니다.

_증명_: `l₁`에 대한 귀납법으로 증명합니다.

* 먼저 `l₁` `=` `[]`인 경우를 생각해 봅시다. 우리는 다음을 보여야 합니다.

  ```coq
  length ([] ++ l₂) = length [] + length l₂,
  ```

  이는 `length`, `++`, `plus`의 정의에서 바로 따라 나옵니다.

* 다음으로 `l₁` `=` `n::l₁'`이고 다음이 성립한다고 합시다.

  ```coq
  length (l₁' ++ l₂) = length l₁' + length l₂.
  ```

  우리는 다음을 보여야 합니다.

  ```coq
  length ((n::l₁') ++ l₂) = length (n::l₁') + length l₂.
  ```

  이는 `length`와 `++`의 정의, 그리고 귀납 가설로부터 바로 따라 나옵니다. ☐

_정리_: 모든 리스트 `l`에 대해 `length` `(rev` `l)` `=` `length` `l`입니다.

_증명_: `l`에 대한 귀납법으로 증명합니다.

* 먼저 `l` `=` `[]`인 경우를 생각해 봅시다. 우리는 다음을 보여야 합니다.

  ```coq
  length (rev []) = length [],
  ```

  이는 `length`와 `rev`의 정의에서 바로 따라 나옵니다.

* 다음으로 `l` `=` `n::l'`이고 다음이 성립한다고 합시다.

  ```coq
  length (rev l') = length l'.
  ```

  우리는 다음을 보여야 합니다.

  ```coq
  length (rev (n :: l')) = length (n :: l').
  ```

  `rev`의 정의에 따라 이는 다음 식에서 따라 나옵니다.

  ```coq
  length ((rev l') ++ [n]) = S (length l')
  ```

  그리고 이 식은 앞의 보조정리에 의해 다음 식과 같습니다.

  ```coq
  length (rev l') + length [n] = S (length l').
  ```

  이는 귀납 가설과 `length`의 정의로부터 바로 따라 나옵니다. ☐

이런 증명 스타일은 꽤 장황하고 지나치게 꼼꼼합니다. 이런 증명을 몇 개 읽고 나면, 세부 사항은 덜 적고(필요하면 머릿속이나 연습장에서 쉽게 채울 수 있는 것들입니다) 자명하지 않은 단계만 강조하는 증명이 더 따라가기 쉽다고 느낄 수도 있습니다. 이렇게 더 압축된 스타일로 쓰면 위의 증명은 다음과 같을 것입니다.

_정리_: 모든 리스트 `l`에 대해 `length` `(rev` `l)` `=` `length` `l`입니다.

_증명_: 먼저 `l`에 대한 간단한 귀납법으로, 임의의 `l`에 대해 `length` `(l` `++` `[n])` `=` `S` `(length` `l)`임을 확인합니다. 그러면 주된 성질은 `l`에 대한 또 한 번의 귀납법으로 따라 나오는데, `l` `=` `n'::l'`인 경우에서 앞에서 확인한 사실과 귀납 가설을 함께 사용합니다. ☐

주어진 상황에서 어떤 스타일이 나은지는 예상 독자가 얼마나 숙련되었는지, 그리고 지금 다루는 증명이 독자에게 이미 익숙한 증명과 얼마나 비슷한지에 달려 있습니다. 지금 우리의 목적에는 더 꼼꼼한 스타일이 좋은 기본값입니다. 세부 사항을 최대한 명확히 하려 하고 있기 때문입니다.

## `Search`
%%%
tag := "Lists-lab101"
number := false
%%%

증명에서 이미 증명한 다른 정리를 활용할 수 있다는 것을 보았습니다. 예를 들어 `rewrite`를 쓸 수 있습니다. 하지만 정리를 가리키려면 그 이름을 알아야 합니다! 사실 어떤 정리들을 증명했는지 기억하는 것조차 어려울 때가 많고, 그 이름까지 기억하기란 더더욱 어렵습니다.

이럴 때 Rocq의 `Search` 명령이 꽤 도움이 됩니다.

`rev`에 관한 정리의 이름을 잊어버렸다고 해 봅시다. `Search` `rev` 명령을 쓰면 Rocq가 `rev`가 들어간 모든 정리의 목록을 보여 줍니다.

```coq (links := 41)
Search rev.
```

또는 덧셈이 교환 법칙을 만족함을 보이는 정리의 이름을 잊어버렸다고 해 봅시다. 패턴을 써서 두 덧셈의 동등성이 들어간 모든 정리를 검색할 수 있습니다.

```coq (links := 42)
Search (_ + _ = _ + _).
```

결과가 아주 많이 나올 텐데, 거의 전부가 표준 라이브러리에 있는 것입니다. 결과를 좁히려면 특정 모듈 안에서 검색할 수 있습니다.

```coq (links := 43)
Search (_ + _ = _ + _) inside Induction.
```

검색 패턴에 와일드카드 대신 변수를 써서 검색을 더 정확하게 할 수도 있습니다.

```coq (links := 44)
Search (?x + ?y = ?y + ?x).
```

(변수 앞의 물음표는 그것이 현재 스코프에 있으리라 기대되는 정의된 식별자가 아니라 검색 패턴 속의 변수임을 나타내기 위해 필요합니다.)

다음 연습문제를 풀 때나 이 책의 나머지 부분을 공부할 때 `Search`를 기억해 두세요. 시간을 크게 아낄 수 있습니다!

여러분이 쓰는 IDE에도 검색을 돕는 자체 기능이 있을 것입니다. 예를 들어 VSRocq에서는 `Command-Control-K`로 검색용 탭을 열 수 있습니다.

## 리스트 연습문제, 1부
%%%
tag := "Lists-lab102"
number := false
%%%

### 연습문제: 별 3개, 표준 (list\_exercises)
%%%
tag := "Lists-lab103"
number := false
%%%

리스트를 좀 더 연습해 봅시다.

```coq (links := 45)
Theorem app_nil_r : ∀ l : natlist,
  l ++ [] = l.
Proof.
  (* 여기를 채우세요 *) Admitted.

Theorem rev_app_distr: ∀ l₁ l₂ : natlist,
  rev (l₁ ++ l₂) = rev l₂ ++ rev l₁.
Proof.
  (* 여기를 채우세요 *) Admitted.
```

_대합(involution)_은 자기 자신이 역함수인 함수입니다. 즉 함수를 두 번 적용하면 원래 입력이 나옵니다.

```coq (links := 46)
Theorem rev_involutive : ∀ l : natlist,
  rev (rev l) = l.
Proof.
  (* 여기를 채우세요 *) Admitted.
```

다음 문제에는 짧은 해답이 있습니다. 증명이 꼬이기 시작한다면 한발 물러서서 더 간단한 방법을 찾아보세요.

```coq (links := 47)
Theorem app_assoc4 : ∀ l₁ l₂ l₃ l₄ : natlist,
  l₁ ++ (l₂ ++ (l₃ ++ l₄)) = ((l₁ ++ l₂) ++ l₃) ++ l₄.
Proof.
  (* 여기를 채우세요 *) Admitted.
```

여러분이 구현한 `nonzeros`에 관한 연습문제입니다.

```coq (links := 48)
Lemma nonzeros_app : ∀ l₁ l₂ : natlist,
  nonzeros (l₁ ++ l₂) = (nonzeros l₁) ++ (nonzeros l₂).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준 (eqblist)
%%%
tag := "Lists-lab104"
number := false
%%%

자연수 리스트가 같은지 비교하는 `eqblist`의 정의를 채우세요. 그리고 모든 리스트 `l`에 대해 `eqblist` `l` `l`이 `true`를 내놓음을 증명하세요.

```coq (links := 49)
Fixpoint eqblist (l₁ l₂ : natlist) : bool
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Example test_eqblist1 :
  (eqblist nil nil = true).
 (* 여기를 채우세요 *) Admitted.

Example test_eqblist2 :
  eqblist [1;2;3] [1;2;3] = true.
(* 여기를 채우세요 *) Admitted.

Example test_eqblist3 :
  eqblist [1;2;3] [1;2;4] = false.
 (* 여기를 채우세요 *) Admitted.

Theorem eqblist_refl : ∀ l:natlist,
  true = eqblist l l.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 리스트 연습문제, 2부
%%%
tag := "Lists-lab105"
number := false
%%%

위에서 정의한 백 관련 함수들에 관해 증명해 볼 작은 정리 몇 가지입니다.

### 연습문제: 별 1개, 표준 (count\_member\_nonzero)
%%%
tag := "Lists-lab106"
number := false
%%%

```coq (links := 50)
Theorem count_member_nonzero : ∀ (s : bag),
  1 <=? (count 1 (1 :: s)) = true.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

`leb`에 관한 다음 보조정리는 다음 연습문제에 도움이 될 수 있습니다(뒤의 장들에서도 유용하게 쓰입니다).

```coq (links := 51)
Theorem leb_n_Sn : ∀ n,
  n <=? (S n) = true.
Proof.
  intros n. induction n as [| n' IHn'].
  - (* 0 *)
    simpl. reflexivity.
  - (* S n' *)
    simpl. rewrite IHn'. reflexivity. Qed.
```

다음 연습문제를 풀기 전에 위의 `remove_one` 정의를 채워 두었는지 확인하세요.

### 연습문제: 별 3개, 고급 (remove\_does\_not\_increase\_count)
%%%
tag := "Lists-lab107"
number := false
%%%

```coq (links := 52)
Theorem remove_does_not_increase_count: ∀ (s : bag),
  (count 0 (remove_one 0 s)) <=? (count 0 s) = true.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 3개, 표준, 선택 (bag\_count\_sum)
%%%
tag := "Lists-lab108"
number := false
%%%

함수 `count`와 `sum`이 들어가는 백에 관한 흥미로운 정리 `bag_count_sum`을 적고, Rocq로 증명하세요. (증명이 얼마나 어려운지는 `count`를 어떻게 정의했느냐에 따라 달라질 수 있습니다!

힌트: `=?` 연산자를 써서 `count`를 정의했다면, `destruct`가 단순한 식별자뿐 아니라 임의의 식에도 쓸 수 있다는 것을 알아 두면 유용할 것입니다.)

```coq
(* 여기를 채우세요 *)
☐
```

### 연습문제: 별 3개, 고급 (involution\_injective)
%%%
tag := "Lists-lab109"
number := false
%%%

모든 대합이 단사임을 증명하세요.

대합은 위의 `rev_involutive`에서 정의했습니다. _단사_ 함수는 일대일 함수입니다. 즉 서로 다른 입력을 서로 다른 출력으로 보내며, 충돌이 전혀 없습니다.

```coq (links := 53)
Theorem involution_injective : ∀ (f : nat → nat),
    (∀ n : nat, n = f (f n)) → (∀ n₁ n₂ : nat, f n₁ = f n₂ → n₁ = n₂).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 고급 (rev\_injective)
%%%
tag := "Lists-lab110"
number := false
%%%

`rev`가 단사임을 증명하세요. 귀납법으로 증명하지는 마세요. 그러면 어렵습니다. 그 대신 `involution_injective`에서 썼던 증명 기법을 다시 쓰세요. (단, 그 연습문제를 보조정리로 직접 쓰려고 하지는 마세요. 타입이 다릅니다!)

```coq (links := 54)
Theorem rev_injective : ∀ (l₁ l₂ : natlist),
  rev l₁ = rev l₂ → l₁ = l₂.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

# 옵션
%%%
tag := "Lists-lab111"
file := "Options"
number := false
%%%

어떤 리스트의 `n`번째 원소를 반환하는 함수를 작성하고 싶다고 합시다. 이 함수에 `nat` `→` `natlist` `→` `nat` 타입을 준다면, 리스트가 너무 짧을 때 반환할 수를 무언가 골라야 합니다...

```coq (links := 55)
Fixpoint nth_bad (l:natlist) (n:nat) : nat :=
  match l with
  | nil ⇒ 42
  | a :: l' ⇒ match n with
               | 0 ⇒ a
               | S n' ⇒ nth_bad l' n'
               end
  end.
```

이 해법은 그다지 좋지 않습니다. `nth_bad`가 `42`를 반환하면, 그 값이 정말 입력에 들어 있는 것인지 아니면 인자를 잘못 준 것인지 알 수 없기 때문입니다. 더 나은 대안은 `nth_bad`의 반환 타입을 바꿔서 오류 값도 가능한 결과로 포함하는 것입니다. 이 새 타입을 `natoption`이라고 부르겠습니다.

```coq (links := 56)
Inductive natoption : Type :=
  | Some (n : nat)
  | None.

(* Rocq 표준 라이브러리의 정의를 따라 생성자 이름 None과
   Some을 대문자로 시작했다는 점에 유의하세요.  일반적으로
   생성자(와 변수) 이름은 대문자로 시작해도 되고
   소문자로 시작해도 됩니다. *)
```

이제 위의 `nth_bad` 정의를 고쳐서, 리스트가 너무 짧으면 `None`을 반환하고, 리스트에 원소가 충분히 있고 `n` 위치에 `a`가 있으면 `Some` `a`를 반환하게 할 수 있습니다. 오류를 낼 수 있다는 것을 나타내기 위해 이 새 함수를 `nth_error`라고 부르겠습니다.

(여기서 보듯이 귀납적 정의의 생성자는 대문자로 시작해도 됩니다.)

```coq (links := 57)
Fixpoint nth_error (l:natlist) (n:nat) : natoption :=
  match l with
  | nil ⇒ None
  | a :: l' ⇒ match n with
               | O ⇒ Some a
               | S n' ⇒ nth_error l' n'
               end
  end.

Example test_nth_error1 : nth_error [4;5;6;7] 0 = Some 4.
Proof. reflexivity. Qed.
Example test_nth_error2 : nth_error [4;5;6;7] 3 = Some 7.
Proof. reflexivity. Qed.
Example test_nth_error3 : nth_error [4;5;6;7] 9 = None.
Proof. reflexivity. Qed.
```

(HTML 버전에서는 이 예제들의 상투적인 증명이 생략되어 있습니다. 자세한 내용을 보고 싶으면 상자를 클릭하세요.)

아래 함수는 `natoption`에서 `nat`을 꺼내며, `None` 경우에는 넘겨받은 기본값을 반환합니다.

```coq (links := 58)
Definition option_elim (d : nat) (o : natoption) : nat :=
  match o with
  | Some n' ⇒ n'
  | None ⇒ d
  end.
```

## 연습문제: 별 2개, 표준 (hd\_error)
%%%
tag := "Lists-lab112"
number := false
%%%

같은 아이디어를 써서 앞에서 본 `hd` 함수를 고쳐, `nil` 경우를 위한 기본 원소를 넘기지 않아도 되게 하세요.

```coq (links := 59)
Definition hd_error (l : natlist) : natoption
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Example test_hd_error1 : hd_error [] = None.
 (* 여기를 채우세요 *) Admitted.

Example test_hd_error2 : hd_error [1] = Some 1.
 (* 여기를 채우세요 *) Admitted.

Example test_hd_error3 : hd_error [5;6] = Some 5.
 (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 1개, 표준, 선택 (option\_elim\_hd)
%%%
tag := "Lists-lab113"
number := false
%%%

이 연습문제는 새로 만든 `hd_error`를 예전의 `hd`와 연결합니다.

```coq (links := 60)
Theorem option_elim_hd : ∀ (l:natlist) (default:nat),
  hd default l = option_elim default (hd_error l).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 61)
End NatList.
```

# 부분 맵
%%%
tag := "Lists-lab114"
file := "Partial-Maps"
number := false
%%%

Rocq에서 자료 구조를 어떻게 정의할 수 있는지 보여 주는 마지막 예로, 대부분의 프로그래밍 언어에 있는 맵이나 사전 자료 구조와 비슷한 간단한 _부분 맵_ 데이터 타입을 소개합니다.

먼저 부분 맵의 "키" 역할을 할 새 귀납 데이터 타입 `id`를 정의합니다.

```coq (links := 62)
Inductive id : Type :=
  | Id (n : nat).
```

내부적으로 `id`는 그냥 자연수입니다. 각 nat을 `Id`라는 태그로 감싸서 별도의 타입을 도입하면 정의를 읽기 쉬워지고, 나중에 원한다면 표현을 바꿀 수 있는 유연성도 생깁니다.

`id`에 대한 동등성 검사도 필요합니다.

```coq (links := 63)
Definition eqb_id (x₁ x₂ : id) :=
  match x₁, x₂ with
  | Id n₁, Id n₂ ⇒ n₁ =? n₂
  end.
```

## 연습문제: 별 1개, 표준 (eqb\_id\_refl)
%%%
tag := "Lists-lab115"
number := false
%%%

```coq (links := 64)
Theorem eqb_id_refl : ∀ x, eqb_id x x = true.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

이제 부분 맵의 타입을 정의합니다.

```coq (links := 65)
Module PartialMap.
Export NatList. (* NatList의 정의들을 여기서 쓸 수 있게 합니다 *)

Inductive partial_map : Type :=
  | empty
  | record (i : id) (v : nat) (m : partial_map).
```

이 선언은 이렇게 읽을 수 있습니다. "`partial_map`을 만드는 방법은 두 가지다. 생성자 `empty`를 써서 빈 부분 맵을 나타내거나, 생성자 `record`를 키, 값, 기존의 `partial_map`에 적용해서 키-값 대응이 하나 더 추가된 `partial_map`을 만드는 것이다."

`update` 함수는 부분 맵에서 주어진 키의 항목을 새 항목으로 가려서 덮어씁니다(주어진 키가 아직 없다면 그냥 새 항목을 추가합니다).

```coq (links := 66)
Definition update (d : partial_map)
                  (x : id) (value : nat)
                  : partial_map :=
  record x value d.
```

마지막으로 `find` 함수는 `partial_map`에서 주어진 키를 찾습니다. 키를 찾지 못하면 `None`을 반환하고, 키가 `val`에 연관되어 있으면 `Some` `val`을 반환합니다. 같은 키가 여러 값에 대응되어 있다면 `find`는 처음 만나는 값을 반환합니다.

```coq (links := 67)
Fixpoint find (x : id) (d : partial_map) : natoption :=
  match d with
  | empty         ⇒ None
  | record y v d' ⇒ if eqb_id x y
                     then Some v
                     else find x d'
  end.
```

## 연습문제: 별 1개, 표준 (update\_eq)
%%%
tag := "Lists-lab116"
number := false
%%%

```coq (links := 68)
Theorem update_eq :
  ∀ (d : partial_map) (x : id) (v: nat),
    find x (update d x v) = Some v.
Proof.
 (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 1개, 표준 (update\_neq)
%%%
tag := "Lists-lab117"
number := false
%%%

```coq (links := 69)
Theorem update_neq :
  ∀ (d : partial_map) (x y : id) (o: nat),
    eqb_id x y = false → find x (update d y o) = find x d.
Proof.
 (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 70)
End PartialMap.

(* 2026-08-24 09:55 *)
```

// Lists: 구조화된 데이터 다루기: 이 판의 몫. 본문은 /common/lf/lists.typ에 있고, 이 파일은 이 판의 레이블(ids),
// 이 판만의 블록(parts)을 줍니다 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/lf/lists.typ": lists
#show: chapter
#let linked = link-table(read("lists.links.tsv"))

#let ids = (
  "Lists": <lf-Lists>,
  "자연수의 쌍": <lf-Lists-lab82>,
  "자연수의 리스트": <lf-Lists-lab85>,
  "반복": <lf-Lists-lab86>,
  "길이": <lf-Lists-lab87>,
  "이어 붙이기": <lf-Lists-lab88>,
  "머리와 꼬리": <lf-Lists-lab89>,
  "연습문제": <lf-Lists-lab90>,
  "리스트에 관한 추론": <lf-Lists-lab97>,
  "리스트에 대한 귀납법": <lf-Lists-lab98>,
  "진술 일반화하기": <lf-Lists-lab99>,
  "리스트 뒤집기": <lf-Lists-lab100>,
  "리스트 연습문제, 1부": <lf-Lists-lab102>,
  "리스트 연습문제, 2부": <lf-Lists-lab105>,
  "옵션": <lf-Lists-lab111>,
  "부분 맵": <lf-Lists-lab114>,
)

#let parts = (
  // Lists
  "Lists 1": linked(1)[```coq
From LF Require Export Induction.
Module NatList.
```],
  // 자연수의 쌍
  "natprod": [
`Inductive` 타입 정의에서 각 생성자는 인자를 몇 개든 받을 수 있습니다. 하나도 받지 않을 수도 있고(`true`와 `O`처럼), 하나를 받을 수도 있고(`S`처럼), 여러 개를 받을 수도 있습니다(`nybble`이나 다음 예처럼).

#linked(2)[```coq
Inductive natprod : Type :=
  | pair (n₁ n₂ : nat).
```]

이 선언은 이렇게 읽을 수 있습니다. "자연수 쌍을 만드는 유일한 방법은 생성자 `pair`를 `nat` 타입의 인자 두 개에 적용하는 것이다."

#linked(3)[```coq
Check (pair 3 5) : natprod.
```]
],
  "fst": [
#linked(4)[```coq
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
```]

쌍은 앞으로 아주 많이 쓰이므로 `pair` `x` `y` 대신 표준 수학 표기법인 `(x,y)`로 쓸 수 있으면 편리합니다. `Notation` 선언을 쓰면 Rocq가 이 표기를 허용하도록 할 수 있습니다.

#linked(5)[```coq
Notation "( x , y )" := (pair x y).
```]

새 표기법은 식에서도, 패턴 매칭에서도 쓸 수 있습니다.

#linked(6)[```coq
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
```]

쌍에 대한 패턴 매칭(괄호가 있는 `(x,` `y)`)을 앞에서 본 "다중 패턴" 구문(괄호가 없는 `x,` `y`)과 혼동하지 않도록 유의하세요. 위의 예들은 원소가 `x`와 `y`인 쌍 하나에 대해 패턴 매칭을 하는 반면, 예를 들어 #link(<lf-Basics>)[Basics]에 나온 `minus`의 정의는 두 값 `n`과 `m`에 대해 패턴 매칭을 합니다.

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

#linked(7)[```coq
Theorem surjective_pairing' : ∀ (n m : nat),
  (n,m) = (fst (n,m), snd (n,m)).
Proof.
  reflexivity. Qed.
```]

하지만 보조정리를 좀 더 자연스러운 방식으로 진술하면 `reflexivity`만으로는 부족합니다.

#linked(8)[```coq
Theorem surjective_pairing_stuck : ∀ (p : natprod),
  p = (fst p, snd p).
Proof.
  simpl. (* 아무것도 축약하지 않습니다! *)
Abort.
```]

그 대신 `simpl`이 `fst`와 `snd`의 패턴 매칭을 수행할 수 있도록 `p`의 구조를 드러내야 합니다. 이는 `destruct`로 할 수 있습니다.

#linked(9)[```coq
Theorem surjective_pairing : ∀ (p : natprod),
  p = (fst p, snd p).
Proof.
  intros p. destruct p as [n m]. simpl. reflexivity. Qed.
```]

`nat`에 대해 `destruct`를 쓰면 하위 목표가 두 개 생기던 것과 달리, 여기서는 `destruct`가 하위 목표를 하나만 만든다는 점에 주목하세요. `natprod`를 만드는 방법이 한 가지뿐이기 때문입니다.

=== 연습문제: 별 1개, 표준 (snd\_fst\_is\_swap) <lf-Lists-lab83>

#linked(10)[```coq
Theorem snd_fst_is_swap : ∀ (p : natprod),
  (snd p, fst p) = swap_pair p.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

=== 연습문제: 별 1개, 표준, 선택 (fst\_swap\_is\_snd) <lf-Lists-lab84>

#linked(11)[```coq
Theorem fst_swap_is_snd : ∀ (p : natprod),
  fst (swap_pair p) = snd p.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]
],
  // 자연수의 리스트
  "natlist": [
쌍의 정의를 일반화하면 자연수 _리스트_의 타입을 이렇게 기술할 수 있습니다. "리스트는 빈 리스트이거나, 자연수 하나와 다른 리스트 하나의 쌍이다."

#linked(12)[```coq
Inductive natlist : Type :=
  | nil
  | cons (n : nat) (l : natlist).
```]

예를 들어 원소가 세 개인 리스트는 다음과 같습니다.

#linked(13)[```coq
Definition mylist := cons 1 (cons 2 (cons 3 nil)).
```]

쌍과 마찬가지로 리스트도 익숙한 표기법으로 쓸 수 있으면 편리합니다. 다음 선언들을 쓰면 `::` 기호를 중위 `cons` 연산자로, 대괄호를 리스트를 만드는 "외위(outfix)" 표기법으로 쓸 수 있습니다.

#linked(14)[```coq
Notation "x :: l" := (cons x l)
                     (at level 60, right associativity).
Notation "[ ]" := nil.
Notation "[ x ; .. ; y ]" := (cons x .. (cons y nil) ..).
```]

이 선언들의 세부 사항을 이해할 필요는 없지만, 궁금한 분을 위해 대략 어떤 일이 일어나는지 설명하겠습니다. "`right` `associativity`" 표기는 `::` 연산자가 여러 번 쓰인 식에 괄호를 어떻게 칠지 Rocq에게 알려 줍니다. 그래서 예를 들어 다음 세 선언은 정확히 같은 뜻입니다.

#linked(15)[```coq
Definition mylist1 := 1 :: (2 :: (3 :: nil)).
Definition mylist2 := 1 :: 2 :: 3 :: nil.
Definition mylist3 := [1;2;3].
```]

"`at` `level` `60`" 부분은 `::` 연산자와 다른 중위 연산자가 함께 쓰인 식에 괄호를 어떻게 칠지 Rocq에게 알려 줍니다. 예를 들어 우리는 `+`를 `plus` 함수의 중위 표기법으로 레벨 50에 정의했으므로,

```coq
Notation "x + y" := (plus x y) (at level 50, left associativity).
```

`+` 연산자가 `::`보다 더 강하게 결합합니다. 따라서 `1` `+` `2` `::` `[3]`은 예상대로 `1` `+` `(2` `::` `[3])`이 아니라 `(1` `+` `2)` `::` `[3]`으로 파싱됩니다.

(`.v` 파일에서 "`1` `+` `2` `::` `[3]`" 같은 식을 읽으면 조금 헷갈릴 수 있습니다. 3을 둘러싼 안쪽 대괄호는 리스트를 나타내지만, HTML 렌더링에서는 보이지 않는 바깥쪽 대괄호는 괄호로 묶인 부분을 일반 본문이 아니라 Rocq 코드로 표시하라고 "rocq doc" 도구에 지시하는 것입니다.)

위의 두 번째와 세 번째 `Notation` 선언은 리스트를 위한 표준 대괄호 표기법을 도입합니다. 세 번째 선언의 우변은 n항 표기법을 선언하고 이를 이항 생성자의 중첩된 나열로 번역하는 Rocq의 구문을 보여 줍니다.

거듭 말하지만, 이런 파싱 세부 사항 중 알쏭달쏭한 것이 있더라도 걱정하지 마세요. 이 강의에서 필요한 표기법은 모두 미리 정의해 드립니다.
],
  // 반복
  "repeat": [
이제 리스트를 만들고 조작하는 함수 몇 가지를 살펴봅시다. 첫 번째는 `repeat` 함수입니다. 이 함수는 자연수 `n`과 `count`를 받아서, 모든 원소가 `n`이고 길이가 `count`인 리스트를 반환합니다.

#linked(16)[```coq
Fixpoint repeat (n count : nat) : natlist :=
  match count with
  | O ⇒ nil
  | S count' ⇒ n :: (repeat n count')
  end.
```]
],
  // 길이
  "length": linked(17)[```coq
Fixpoint length (l:natlist) : nat :=
  match l with
  | nil ⇒ O
  | h :: t ⇒ S (length t)
  end.
```],
  // 이어 붙이기
  "app": [
#linked(18)[```coq
Fixpoint app (l₁ l₂ : natlist) : natlist :=
  match l₁ with
  | nil    ⇒ l₂
  | h :: t ⇒ h :: (app t l₂)
  end.
```]

`app`은 아주 많이 쓰일 것이므로, 이번에도 중위 연산자를 마련해 두면 편리합니다.

#linked(19)[```coq
Notation "x ++ y" := (app x y)
                     (right associativity, at level 60).

Example test_app1:             [1;2;3] ++ [4;5] = [1;2;3;4;5].
Proof. reflexivity. Qed.
Example test_app2:             nil ++ [4;5] = [4;5].
Proof. reflexivity. Qed.
Example test_app3:             [1;2;3] ++ nil = [1;2;3].
Proof. reflexivity. Qed.
```]
],
  // 머리와 꼬리
  "hd": [
리스트를 다룰 때 쓸모 있는 함수를 두 개 더 소개합니다. `hd` 함수는 리스트의 첫 원소("머리")를 반환하고, `tl`은 첫 원소를 뺀 나머지 전부("꼬리")를 반환합니다. 빈 리스트에는 첫 원소가 없으므로, 그런 경우에 반환할 기본값을 인자로 넘겨줍니다.

#linked(20)[```coq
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
```]
],
  // 연습문제
  "nonzeros": [
==== 연습문제: 별 2개, 표준, 특히 유용 (list\_funs) <lf-Lists-lab91>

아래의 `nonzeros`, `oddmembers`, `countoddmembers` 정의를 완성하세요. 이 함수들이 무엇을 해야 하는지는 테스트를 보면 알 수 있습니다.

#linked(21)[```coq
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
```]

다음 문제인 `countoddmembers`에는 `Fixpoint` 대신 `Definition` 키워드를 쓰는 머리부를 주었습니다. 문제를 이렇게 낸 이유는 재귀적 정의를 직접 작성하기보다 이미 정의된 함수들을 이용해 구현하도록 유도하기 위해서입니다.

#linked(22)[```coq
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
```]

==== 연습문제: 별 3개, 고급 (alternate) <lf-Lists-lab92>

다음 `alternate`의 정의를 완성하세요. 이 함수는 두 리스트를 하나로 엮는데, 첫 번째 리스트에서 가져온 원소와 두 번째 리스트에서 가져온 원소를 번갈아 놓습니다. 더 구체적인 예는 아래 테스트를 보세요.

힌트: `alternate`를 자연스럽게 작성하는 방법 중에는, #link(<lf-Basics>)[Basics]에서 언급한 대로 모든 `Fixpoint` 정의가 _구조적 재귀_여야 한다는 Rocq의 요구 사항을 만족하지 못하는 것들이 있습니다. 이 문제에 부딪힌다면, 앞에서 본 "다중 패턴" 구문을 써서 두 리스트에 대해 동시에 패턴 매칭을 하는 방법을 생각해 보세요.

#linked(23)[```coq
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
```]

=== 리스트로 표현한 백 <lf-Lists-lab93>

`bag`(또는 `multiset`)은 집합과 비슷하지만, 각 원소가 한 번만이 아니라 여러 번 나타날 수 있다는 점이 다릅니다. 자연수 백을 표현하는 한 가지 방법은 리스트로 나타내는 것입니다.

#linked(24)[```coq
Definition bag := natlist.
```]

==== 연습문제: 별 3개, 표준, 특히 유용 (bag\_functions) <lf-Lists-lab94>

백을 위한 함수 `count`, `sum`, `add`, `member`의 다음 정의를 완성하세요.

#linked(25)[```coq
Fixpoint count (v : nat) (s : bag) : nat
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
```]

이 증명들은 모두 `reflexivity`로 끝낼 수 있습니다.

#linked(26)[```coq
Example test_count1:              count 1 [1;2;3;1;4;1] = 3.
 (* 여기를 채우세요 *) Admitted.
Example test_count2:              count 6 [1;2;3;1;4;1] = 0.
 (* 여기를 채우세요 *) Admitted.
```]

다중집합의 `sum`은 집합의 `union`과 비슷합니다. `sum` `a` `b`는 `a`의 원소와 `b`의 원소를 모두 담고 있습니다. (수학자들은 보통 다중집합의 `union`을 조금 다르게 — 합 대신 최댓값을 써서 — 정의하는데, 그래서 이 연산을 `union`이라고 부르지 않습니다.)

인자에 명시적인 이름을 붙이지 않은 머리부를 일부러 드렸습니다. 머리부를 바꾸지 말고, 이미 정의된 함수를 이용해 `sum`을 구현하세요.

#linked(27)[```coq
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
```]

==== 연습문제: 별 3개, 표준, 선택 (bag\_more\_functions) <lf-Lists-lab95>

연습 삼아 작성해 볼 `bag` 함수를 몇 가지 더 소개합니다.

`remove_one`을 제거할 수가 들어 있지 않은 백에 적용하면, 그 백을 바꾸지 않고 그대로 반환해야 합니다. (이 연습문제는 선택 사항이지만, 고급 과정을 밟는 학생은 뒤의 연습문제를 위해 `remove_one`의 정의를 채워야 합니다.)

#linked(28)[```coq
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
```]

==== 연습문제: 별 2개, 표준, 선택 (add\_inc\_count) <lf-Lists-lab96>

백에 값을 하나 추가하면 그 값의 개수가 1 늘어나야 합니다. 이를 정리로 진술하고 Rocq에서 증명하세요.

#linked(29)[```coq
(*
Theorem add_inc_count : ...
Proof.
  ...
Qed.
*)

(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_add_inc_count : option (nat×string) := None.
☐
```]
],
  // 리스트에 관한 추론
  "nil_app": [
자연수에서와 마찬가지로, 리스트를 처리하는 함수에 관한 간단한 사실은 때로는 단순화만으로 완전히 증명할 수 있습니다. 예를 들어 이 정리는 `reflexivity`만으로 충분합니다\...

#linked(30)[```coq
Theorem nil_app : ∀ l : natlist,
  [] ++ l = l.
Proof. reflexivity. Qed.
```]

\...왜냐하면 `app`의 정의에서 `[]` 값이 "조사 대상(scrutinee)"(match가 값을 "조사하는" 식)에 치환되어 match 자체를 단순화할 수 있기 때문입니다.

또한 자연수에서와 마찬가지로, 알지 못하는 리스트가 가질 수 있는 모양(비어 있거나 비어 있지 않거나)에 대해 경우 분석을 하면 도움이 될 때가 있습니다.

#linked(31)[```coq
Theorem tl_length_pred : ∀ l:natlist,
  pred (length l) = length (tl l).
Proof.
  intros l. destruct l as [| n l'].
  - (* l = nil *)
    reflexivity.
  - (* l = cons n l' *)
    reflexivity. Qed.
```]

여기서 `nil` 경우가 통하는 것은 `tl` `nil` `=` `nil`로 정의하기로 했기 때문입니다. 여기서 `destruct` 택틱에 붙인 `as` 표기가 `n`과 `l'`이라는 두 이름을 도입한다는 점에 주목하세요. 이는 리스트의 `cons` 생성자가 인자 두 개(만들어지는 리스트의 머리와 꼬리)를 받는다는 사실에 대응합니다.
],
  // 리스트에 대한 귀납법
  "app_assoc": [
#linked(32)[```coq
Theorem app_assoc : ∀ l₁ l₂ l₃ : natlist,
  (l₁ ++ l₂) ++ l₃ = l₁ ++ (l₂ ++ l₃).
Proof.
  intros l₁ l₂ l₃. induction l₁ as [| n l₁' IHl1'].
  - (* l1 = nil *)
    reflexivity.
  - (* l1 = cons n l1' *)
    simpl. rewrite → IHl1'. reflexivity. Qed.
```]

자연수에 대한 귀납법에서 본 것처럼, `induction` 택틱에 넘긴 `as...` 절이 `cons` 경우에서 더 작은 리스트 `l₁'`에 대응하는 귀납 가설에 이름을 붙여 준다는 점에 주목하세요.

이번에도 이 Rocq 증명은 정적인 문서로서는 그다지 많은 것을 알려 주지 않습니다. 대화형 Rocq 세션에서 증명을 읽으면서 각 지점의 현재 목표와 문맥을 볼 수 있다면 무슨 일이 일어나는지 쉽게 알 수 있지만, 이 상태는 Rocq 증명의 글로 적힌 부분에는 드러나지 않습니다. 그래서 자연어 증명, 즉 사람이 읽도록 쓴 증명이라면 더 명시적인 이정표를 담을 것입니다. 특히 두 번째 경우에서 귀납 가설이 정확히 무엇인지 다시 짚어 주면 읽는 사람이 길을 잃지 않는 데 도움이 됩니다.

비교를 위해 같은 정리의 비형식적 증명을 보이겠습니다.

_정리_: 모든 리스트 `l₁`, `l₂`, `l₃`에 대해 `(l₁` `++` `l₂)` `++` `l₃` `=` `l₁` `++` `(l₂` `++` `l₃)`입니다.

_증명_: `l₁`에 대한 귀납법으로 증명합니다.

- 먼저 `l₁` `=` `[]`인 경우를 생각해 봅시다. 우리는 다음을 보여야 합니다.

  ```coq
  ([] ++ l₂) ++ l₃ = [] ++ (l₂ ++ l₃),
  ```

  이는 `++`의 정의에서 바로 따라 나옵니다.

- 다음으로 `l₁` `=` `n::l₁'`이고 다음이 성립한다고 합시다(귀납 가설).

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
],
  // 진술 일반화하기
  "repeat_double_firsttry": [
어떤 상황에서는 진술을 귀납법으로 증명하기 위해 그 진술을 일반화해야 합니다. 직관적으로 말하면, 더 일반적인 진술이 더 일반적인(더 강한) 귀납 가설을 낳기 때문입니다. 증명하다가 막혔다면, 한발 물러서서 더 강한 진술을 증명할 수 있는지 살펴보면 도움이 될 수 있습니다.

#linked(33)[```coq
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
```]

더 일반적인 귀납 가설을 얻으려면 진술을 다음과 같이 일반화하면 됩니다.

#linked(34)[```coq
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
```]
],
  // 리스트 뒤집기
  "rev": [
리스트에 대한 귀납적 증명의 조금 더 복잡한 예로, `app`을 써서 리스트를 뒤집는 함수 `rev`를 정의했다고 합시다.

#linked(35)[```coq
Fixpoint rev (l:natlist) : natlist :=
  match l with
  | nil    ⇒ nil
  | h :: t ⇒ rev t ++ [h]
  end.

Example test_rev1:            rev [1;2;3] = [3;2;1].
Proof. reflexivity. Qed.
Example test_rev2:            rev nil = nil.
Proof. reflexivity. Qed.
```]

조금 더 도전적인 것으로, 리스트를 뒤집어도 길이가 변하지 않음을 증명해 봅시다. 첫 시도는 후속자 경우에서 막힙니다\...

#linked(36)[```coq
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
```]
],
  "app_rev_length_S_firsttry": linked(37)[```coq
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
```],
  "app_length_S": [
#linked(38)[```coq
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
```]

이제 원래의 증명을 완성할 수 있습니다.

#linked(39)[```coq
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
```]

위에서 증명한 `app_length_S` 보조정리는 두 번째 리스트에 원소가 딱 하나만 있어야 한다는 점에서 적용 범위가 꽤 좁습니다. 임의의 두 리스트에 대한 더 일반적인 버전을 증명할 수 있습니다.

#linked(40)[```coq
Theorem app_length : ∀ l₁ l₂ : natlist,
  length (l₁ ++ l₂) = (length l₁) + (length l₂).
Proof.
  (* 수업 시간에 풀이함 *)
  intros l₁ l₂. induction l₁ as [| n l₁' IHl1'].
  - (* l1 = nil *)
    reflexivity.
  - (* l1 = cons *)
    simpl. rewrite → IHl1'. reflexivity. Qed.
```]

비교를 위해 이 두 정리의 비형식적 증명을 보이겠습니다.

_정리_: 모든 리스트 `l₁`과 `l₂`에 대해 `length` `(l₁` `++` `l₂)` `=` `length` `l₁` `+` `length` `l₂`입니다.

_증명_: `l₁`에 대한 귀납법으로 증명합니다.

- 먼저 `l₁` `=` `[]`인 경우를 생각해 봅시다. 우리는 다음을 보여야 합니다.

  ```coq
  length ([] ++ l₂) = length [] + length l₂,
  ```

  이는 `length`, `++`, `plus`의 정의에서 바로 따라 나옵니다.

- 다음으로 `l₁` `=` `n::l₁'`이고 다음이 성립한다고 합시다.

  ```coq
  length (l₁' ++ l₂) = length l₁' + length l₂.
  ```

  우리는 다음을 보여야 합니다.

  ```coq
  length ((n::l₁') ++ l₂) = length (n::l₁') + length l₂.
  ```

  이는 `length`와 `++`의 정의, 그리고 귀납 가설로부터 바로 따라 나옵니다. ☐
],
  "리스트 뒤집기 1": [
- 먼저 `l` `=` `[]`인 경우를 생각해 봅시다. 우리는 다음을 보여야 합니다.

  ```coq
  length (rev []) = length [],
  ```

  이는 `length`와 `rev`의 정의에서 바로 따라 나옵니다.

- 다음으로 `l` `=` `n::l'`이고 다음이 성립한다고 합시다.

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
],
  "리스트 뒤집기 2": [
_증명_: 먼저 `l`에 대한 간단한 귀납법으로, 임의의 `l`에 대해 `length` `(l` `++` `[n])` `=` `S` `(length` `l)`임을 확인합니다. 그러면 주된 성질은 `l`에 대한 또 한 번의 귀납법으로 따라 나오는데, `l` `=` `n'::l'`인 경우에서 앞에서 확인한 사실과 귀납 가설을 함께 사용합니다. ☐
],
  "리스트 뒤집기 3": [
=== `Search` <lf-Lists-lab101>

증명에서 이미 증명한 다른 정리를 활용할 수 있다는 것을 보았습니다. 예를 들어 `rewrite`를 쓸 수 있습니다. 하지만 정리를 가리키려면 그 이름을 알아야 합니다! 사실 어떤 정리들을 증명했는지 기억하는 것조차 어려울 때가 많고, 그 이름까지 기억하기란 더더욱 어렵습니다.

이럴 때 Rocq의 `Search` 명령이 꽤 도움이 됩니다.

`rev`에 관한 정리의 이름을 잊어버렸다고 해 봅시다. `Search` `rev` 명령을 쓰면 Rocq가 `rev`가 들어간 모든 정리의 목록을 보여 줍니다.

#linked(41)[```coq
Search rev.
```]

또는 덧셈이 교환 법칙을 만족함을 보이는 정리의 이름을 잊어버렸다고 해 봅시다. 패턴을 써서 두 덧셈의 동등성이 들어간 모든 정리를 검색할 수 있습니다.

#linked(42)[```coq
Search (_ + _ = _ + _).
```]

결과가 아주 많이 나올 텐데, 거의 전부가 표준 라이브러리에 있는 것입니다. 결과를 좁히려면 특정 모듈 안에서 검색할 수 있습니다.

#linked(43)[```coq
Search (_ + _ = _ + _) inside Induction.
```]

검색 패턴에 와일드카드 대신 변수를 써서 검색을 더 정확하게 할 수도 있습니다.

#linked(44)[```coq
Search (?x + ?y = ?y + ?x).
```]

(변수 앞의 물음표는 그것이 현재 스코프에 있으리라 기대되는 정의된 식별자가 아니라 검색 패턴 속의 변수임을 나타내기 위해 필요합니다.)

다음 연습문제를 풀 때나 이 책의 나머지 부분을 공부할 때 `Search`를 기억해 두세요. 시간을 크게 아낄 수 있습니다!

여러분이 쓰는 IDE에도 검색을 돕는 자체 기능이 있을 것입니다. 예를 들어 VSRocq에서는 `Command-Control-K`로 검색용 탭을 열 수 있습니다.
],
  // 리스트 연습문제, 1부
  "리스트 연습문제, 1부 1": [
==== 연습문제: 별 3개, 표준 (list\_exercises) <lf-Lists-lab103>
],
  "연습문제 list_exercises": body => body,
  "app_nil_r": linked(45)[```coq
Theorem app_nil_r : ∀ l : natlist,
  l ++ [] = l.
Proof.
  (* 여기를 채우세요 *) Admitted.

Theorem rev_app_distr: ∀ l₁ l₂ : natlist,
  rev (l₁ ++ l₂) = rev l₂ ++ rev l₁.
Proof.
  (* 여기를 채우세요 *) Admitted.
```],
  "rev_involutive": linked(46)[```coq
Theorem rev_involutive : ∀ l : natlist,
  rev (rev l) = l.
Proof.
  (* 여기를 채우세요 *) Admitted.
```],
  "app_assoc4": [
#linked(47)[```coq
Theorem app_assoc4 : ∀ l₁ l₂ l₃ l₄ : natlist,
  l₁ ++ (l₂ ++ (l₃ ++ l₄)) = ((l₁ ++ l₂) ++ l₃) ++ l₄.
Proof.
  (* 여기를 채우세요 *) Admitted.
```]

여러분이 구현한 `nonzeros`에 관한 연습문제입니다.
],
  "nonzeros_app": [
#linked(48)[```coq
Lemma nonzeros_app : ∀ l₁ l₂ : natlist,
  nonzeros (l₁ ++ l₂) = (nonzeros l₁) ++ (nonzeros l₂).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 2개, 표준 (eqblist) <lf-Lists-lab104>
],
  "연습문제 beq": body => body,
  "beq": none,
  "eqblist": linked(49)[```coq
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
```],
  // 리스트 연습문제, 2부
  "count_member_nonzero": [
위에서 정의한 백 관련 함수들에 관해 증명해 볼 작은 정리 몇 가지입니다.

==== 연습문제: 별 1개, 표준 (count\_member\_nonzero) <lf-Lists-lab106>

#linked(50)[```coq
Theorem count_member_nonzero : ∀ (s : bag),
  1 <=? (count 1 (1 :: s)) = true.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

`leb`에 관한 다음 보조정리는 다음 연습문제에 도움이 될 수 있습니다(뒤의 장들에서도 유용하게 쓰입니다).

#linked(51)[```coq
Theorem leb_n_Sn : ∀ n,
  n <=? (S n) = true.
Proof.
  intros n. induction n as [| n' IHn'].
  - (* 0 *)
    simpl. reflexivity.
  - (* S n' *)
    simpl. rewrite IHn'. reflexivity. Qed.
```]

다음 연습문제를 풀기 전에 위의 `remove_one` 정의를 채워 두었는지 확인하세요.

==== 연습문제: 별 3개, 고급 (remove\_does\_not\_increase\_count) <lf-Lists-lab107>

#linked(52)[```coq
Theorem remove_does_not_increase_count: ∀ (s : bag),
  (count 0 (remove_one 0 s)) <=? (count 0 s) = true.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 3개, 표준, 선택 (bag\_count\_sum) <lf-Lists-lab108>

함수 `count`와 `sum`이 들어가는 백에 관한 흥미로운 정리 `bag_count_sum`을 적고, Rocq로 증명하세요. (증명이 얼마나 어려운지는 `count`를 어떻게 정의했느냐에 따라 달라질 수 있습니다!

힌트: `=?` 연산자를 써서 `count`를 정의했다면, `destruct`가 단순한 식별자뿐 아니라 임의의 식에도 쓸 수 있다는 것을 알아 두면 유용할 것입니다.)

```coq
(* 여기를 채우세요 *)
☐
```

==== 연습문제: 별 3개, 고급 (involution\_injective) <lf-Lists-lab109>
],
  "연습문제 involutive_injective": body => body,
  "involutive_injective": none,
  "involution_injective": [
#linked(53)[```coq
Theorem involution_injective : ∀ (f : nat → nat),
    (∀ n : nat, n = f (f n)) → (∀ n₁ n₂ : nat, f n₁ = f n₂ → n₁ = n₂).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 2개, 고급 (rev\_injective) <lf-Lists-lab110>

`rev`가 단사임을 증명하세요. 귀납법으로 증명하지는 마세요. 그러면 어렵습니다. 그 대신 `involution_injective`에서 썼던 증명 기법을 다시 쓰세요. (단, 그 연습문제를 보조정리로 직접 쓰려고 하지는 마세요. 타입이 다릅니다!)

#linked(54)[```coq
Theorem rev_injective : ∀ (l₁ l₂ : natlist),
  rev l₁ = rev l₂ → l₁ = l₂.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]
],
  // 옵션
  "nth_bad": [
어떤 리스트의 `n`번째 원소를 반환하는 함수를 작성하고 싶다고 합시다. 이 함수에 `nat` `→` `natlist` `→` `nat` 타입을 준다면, 리스트가 너무 짧을 때 반환할 수를 무언가 골라야 합니다\...

#linked(55)[```coq
Fixpoint nth_bad (l:natlist) (n:nat) : nat :=
  match l with
  | nil ⇒ 42
  | a :: l' ⇒ match n with
               | 0 ⇒ a
               | S n' ⇒ nth_bad l' n'
               end
  end.
```]

이 해법은 그다지 좋지 않습니다. `nth_bad`가 `42`를 반환하면, 그 값이 정말 입력에 들어 있는 것인지 아니면 인자를 잘못 준 것인지 알 수 없기 때문입니다. 더 나은 대안은 `nth_bad`의 반환 타입을 바꿔서 오류 값도 가능한 결과로 포함하는 것입니다. 이 새 타입을 `natoption`이라고 부르겠습니다.

#linked(56)[```coq
Inductive natoption : Type :=
  | Some (n : nat)
  | None.

(* Rocq 표준 라이브러리의 정의를 따라 생성자 이름 None과
   Some을 대문자로 시작했다는 점에 유의하세요.  일반적으로
   생성자(와 변수) 이름은 대문자로 시작해도 되고
   소문자로 시작해도 됩니다. *)
```]

이제 위의 `nth_bad` 정의를 고쳐서, 리스트가 너무 짧으면 `None`을 반환하고, 리스트에 원소가 충분히 있고 `n` 위치에 `a`가 있으면 `Some` `a`를 반환하게 할 수 있습니다. 오류를 낼 수 있다는 것을 나타내기 위해 이 새 함수를 `nth_error`라고 부르겠습니다.

(여기서 보듯이 귀납적 정의의 생성자는 대문자로 시작해도 됩니다.)

#linked(57)[```coq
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
```]

(HTML 버전에서는 이 예제들의 상투적인 증명이 생략되어 있습니다. 자세한 내용을 보고 싶으면 상자를 클릭하세요.)
],
  "option_elim": [
#linked(58)[```coq
Definition option_elim (d : nat) (o : natoption) : nat :=
  match o with
  | Some n' ⇒ n'
  | None ⇒ d
  end.
```]

=== 연습문제: 별 2개, 표준 (hd\_error) <lf-Lists-lab112>
],
  "연습문제 head?": body => body,
  "head?": none,
  "hd_error": [
#linked(59)[```coq
Definition hd_error (l : natlist) : natoption
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Example test_hd_error1 : hd_error [] = None.
 (* 여기를 채우세요 *) Admitted.

Example test_hd_error2 : hd_error [1] = Some 1.
 (* 여기를 채우세요 *) Admitted.

Example test_hd_error3 : hd_error [5;6] = Some 5.
 (* 여기를 채우세요 *) Admitted.
☐
```]

=== 연습문제: 별 1개, 표준, 선택 (option\_elim\_hd) <lf-Lists-lab113>

이 연습문제는 새로 만든 `hd_error`를 예전의 `hd`와 연결합니다.

#linked(60)[```coq
Theorem option_elim_hd : ∀ (l:natlist) (default:nat),
  hd default l = option_elim default (hd_error l).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

#linked(61)[```coq
End NatList.
```]
],
  // 부분 맵
  "id": [
먼저 부분 맵의 "키" 역할을 할 새 귀납 데이터 타입 `id`를 정의합니다.

#linked(62)[```coq
Inductive id : Type :=
  | Id (n : nat).
```]

내부적으로 `id`는 그냥 자연수입니다. 각 nat을 `Id`라는 태그로 감싸서 별도의 타입을 도입하면 정의를 읽기 쉬워지고, 나중에 원한다면 표현을 바꿀 수 있는 유연성도 생깁니다.

`id`에 대한 동등성 검사도 필요합니다.

#linked(63)[```coq
Definition eqb_id (x₁ x₂ : id) :=
  match x₁, x₂ with
  | Id n₁, Id n₂ ⇒ n₁ =? n₂
  end.
```]

=== 연습문제: 별 1개, 표준 (eqb\_id\_refl) <lf-Lists-lab115>

#linked(64)[```coq
Theorem eqb_id_refl : ∀ x, eqb_id x x = true.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

이제 부분 맵의 타입을 정의합니다.

#linked(65)[```coq
Module PartialMap.
Export NatList. (* NatList의 정의들을 여기서 쓸 수 있게 합니다 *)

Inductive partial_map : Type :=
  | empty
  | record (i : id) (v : nat) (m : partial_map).
```]
],
  "부분 맵 1": none,
  "update": linked(66)[```coq
Definition update (d : partial_map)
                  (x : id) (value : nat)
                  : partial_map :=
  record x value d.
```],
  "find": [
#linked(67)[```coq
Fixpoint find (x : id) (d : partial_map) : natoption :=
  match d with
  | empty         ⇒ None
  | record y v d' ⇒ if eqb_id x y
                     then Some v
                     else find x d'
  end.
```]

=== 연습문제: 별 1개, 표준 (update\_eq) <lf-Lists-lab116>

#linked(68)[```coq
Theorem update_eq :
  ∀ (d : partial_map) (x : id) (v: nat),
    find x (update d x v) = Some v.
Proof.
 (* 여기를 채우세요 *) Admitted.
☐
```]

=== 연습문제: 별 1개, 표준 (update\_neq) <lf-Lists-lab117>

#linked(69)[```coq
Theorem update_neq :
  ∀ (d : partial_map) (x y : id) (o: nat),
    eqb_id x y = false → find x (update d y o) = find x d.
Proof.
 (* 여기를 채우세요 *) Admitted.
☐
```]

#linked(70)[```coq
End PartialMap.

(* 2026-08-24 09:55 *)
```]
],
)

#lists(..side(ids, parts))

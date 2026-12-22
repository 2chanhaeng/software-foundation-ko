import VersoManual
import SFVerso
import VFA.BagPerm.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "BagPerm: 백을 이용한 삽입 정렬" =>
%%%
tag := "BagPerm"
file := "BagPerm"
number := false
%%%

정렬 알고리즘처럼 "컬렉션"을 다루는 알고리즘을 `Permutation`을 사용해 명세하는 방법은 이미 살펴보았습니다. 순열 대신 이런 알고리즘을 명세하는 또 다른 방법은 _백_(bag)을 사용하는 것인데, 백은 _다중집합_(multiset)이라고도 하며 [Lists](../lf/Lists/) 장에서 소개한 바 있습니다. 값들의 _집합_은 중복이 없고 순서가 상관없는 리스트와 비슷합니다. _다중집합_은 중복이 있을 수 있고 순서가 상관없는 리스트와 비슷합니다. 집합에 던지는 주된 질문이 주어진 원소가 그 안에 있느냐는 것이라면, 백에 던지는 주된 질문은 주어진 원소가 그 안에 _몇 번_ 나타나느냐는 것입니다.

```coq (links := 1)
From Stdlib Require Import Strings.String. (* 수동 채점용 *)
From Stdlib Require Import Setoid Morphisms.
From VFA Require Import Perm.
From VFA Require Import Sort.
```

이 장만으로도 내용을 따라갈 수 있도록 [Lists](../lf/Lists/)의 핵심 정의를 여기에 다시 적어 둡니다.

```coq (links := 2)
Definition bag := list nat.

Fixpoint count (v:nat) (s:bag) : nat :=
  match s with
  | nil ⇒ 0
  | h :: t ⇒
      (if h =? v then 1 else 0) + count v t
  end.
```

가능한 모든 원소에 대해 두 백이 그 원소를 같은 개수만큼 가지고 있으면, 두 백이 _동치_라고 하겠습니다.

```coq (links := 3)
Definition bag_eqv (b₁ b₂: bag) : Prop :=
  ∀ n, count n b₁ = count n b₂.
```

# 연습문제: 별 2개, 표준 (bag\_eqv\_properties)
%%%
tag := "BagPerm-lab60"
file := "Exercise-2-stars-standard-bag-eqv-properties"
number := false
%%%

```coq (links := 4)
(* bag_eqv가 동치 관계라는 것은 쉽게 증명할 수 있습니다. *)

Lemma bag_eqv_refl : ∀ b, bag_eqv b b.
Proof.
(* 여기를 채우세요 *) Admitted.

Lemma bag_eqv_sym: ∀ b₁ b₂, bag_eqv b₁ b₂ → bag_eqv b₂ b₁.
Proof.
(* 여기를 채우세요 *) Admitted.

Lemma bag_eqv_trans: ∀ b₁ b₂ b₃, bag_eqv b₁ b₂ → bag_eqv b₂ b₃ → bag_eqv b₁ b₃.
Proof.
(* 여기를 채우세요 *) Admitted.
```

다음의 작은 보조정리는 몇 군데에서 요긴하게 쓰입니다.

```coq (links := 5)
Lemma bag_eqv_cons : ∀ x b₁ b₂, bag_eqv b₁ b₂ → bag_eqv (x::b₁) (x::b₂).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

# 정확성
%%%
tag := "BagPerm-lab61"
file := "Correctness"
number := false
%%%

정렬 알고리즘은 원소들을 재배열해서 전순서로 정렬된 리스트를 만들어야 합니다. 하지만 이것을 다르게 표현해 봅시다. 알고리즘은 _값들의 다중집합이 원래와 같은_ 리스트를 만들어야 하고, 이 리스트는 전순서로 정렬되어 있어야 합니다.

```coq (links := 6)
Definition is_a_sorting_algorithm' (f: list nat → list nat) :=
  ∀ al, bag_eqv al (f al) ∧ sorted (f al).
```

## 연습문제: 별 3개, 표준 (insert\_bag)
%%%
tag := "BagPerm-lab62"
number := false
%%%

먼저 아래에서 `sort_bag`을 증명할 때 유용하게 쓸 보조정리 `insert_bag`을 증명하세요. 귀납법으로 증명하게 될 것입니다.

```coq (links := 7)
Lemma insert_bag: ∀ x l, bag_eqv (x::l) (insert x l).
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 표준 (sort\_bag)
%%%
tag := "BagPerm-lab63"
number := false
%%%

이제 sort가 백의 내용을 보존한다는 것을 증명하세요.

```coq (links := 8)
Theorem sort_bag: ∀ l, bag_eqv l (sort l).
(* 여기를 채우세요 *) Admitted.
☐
```

이제 모든 것을 하나로 묶습니다.

```coq (links := 9)
Theorem insertion_sort_correct:
  is_a_sorting_algorithm' sort.
Proof.
split. apply sort_bag. apply sort_sorted.
Qed.
```

## 연습문제: 별 1개, 표준 (permutations\_vs\_multiset)
%%%
tag := "BagPerm-lab64"
number := false
%%%

`insert_perm,` `sort_perm`에 대한 여러분의 증명과 `insert_bag,` `sort_bag`에 대한 증명을 비교해 보세요. 어느 쪽 증명이 더 간단한가요?

* 순열 쪽이 더 쉽다,

* 다중집합 쪽이 더 쉽다

* 거의 비슷하다.

"난이도"와 상관없이, 어느 쪽이 더 마음에 드나요 / 어느 쪽이 생각하기 더 쉬운가요?

* 순열 또는

* 다중집합

각 목록에서 상자 하나에 X 표시를 하세요.

```coq (links := 10)
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_permutations_vs_multiset : option (nat×string) := None.
☐
```

# 순열과 다중집합
%%%
tag := "BagPerm-lab65"
file := "Permutations-and-Multisets"
number := false
%%%

삽입 정렬의 두 명세는 동치입니다. 그 이유 중 하나는 순열과 다중집합이 서로 밀접하게 관련되어 있다는 것입니다. 우리가 증명할 것은 다음과 같습니다.

`Permutation` `al` `bl` `↔` `bag_eqv` `al` `bl.`

## 연습문제: 별 3개, 표준 (perm\_bag)
%%%
tag := "BagPerm-lab66"
number := false
%%%

정방향은 `Permutation`의 증거에 대한 귀납법으로 어렵지 않게 증명할 수 있습니다.

```coq (links := 11)
Lemma perm_bag:
  ∀ al bl : list nat,
   Permutation al bl → bag_eqv al bl.
(* 여기를 채우세요 *) Admitted.
☐
```

반대 방향인 `bag_eqv` `al` `bl` `→` `Permutation` `al` `bl`은 의외로 어렵습니다. 여기서 쓰는 증명 방법은 Zhong Sheng Hu가 고안한 것입니다. 처음 세 보조정리는 네 번째 보조정리를 증명하는 데 쓰입니다.

## 연습문제: 별 2개, 고급 (bag\_nil\_inv)
%%%
tag := "BagPerm-lab67"
number := false
%%%

```coq (links := 12)
Lemma bag_nil_inv : ∀ b, bag_eqv [] b → b = [].
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 3개, 고급 (bag\_cons\_inv)
%%%
tag := "BagPerm-lab68"
number := false
%%%

```coq (links := 13)
Lemma bag_cons_inv : ∀ l x n,
    S n = count x l →
    ∃ l₁ l₂,
      l = l₁ ++ x :: l₂
      ∧ count x (l₁ ++ l₂) = n.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 고급 (count\_insert\_other)
%%%
tag := "BagPerm-lab69"
number := false
%%%

```coq (links := 14)
Lemma count_insert_other : ∀ l₁ l₂ x y,
    y ≠ x → count y (l₁ ++ x :: l₂) = count y (l₁ ++ l₂).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 3개, 고급 (bag\_perm)
%%%
tag := "BagPerm-lab70"
number := false
%%%

```coq (links := 15)
Lemma bag_perm:
  ∀ al bl, bag_eqv al bl → Permutation al bl.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```

# 주요 정리: 다중집합과 순열의 동치
%%%
tag := "BagPerm-lab71"
file := "The-Main-Theorem-Equivalence-of-Multisets-and-Permutations"
number := false
%%%

```coq (links := 16)
Theorem bag_eqv_iff_perm:
  ∀ al bl, bag_eqv al bl ↔ Permutation al bl.
Proof.
  intros. split. apply bag_perm. apply perm_bag.
Qed.
```

따라서 정렬 알고리즘을 증명할 때 순열 방식을 쓰든 다중집합 방식을 쓰든 상관없습니다.

```coq (links := 17)
Corollary sort_specifications_equivalent:
    ∀ sort, is_a_sorting_algorithm sort ↔  is_a_sorting_algorithm' sort.
Proof.
  unfold is_a_sorting_algorithm, is_a_sorting_algorithm'.
  split; intros;
  destruct (H al); split; auto;
  apply bag_eqv_iff_perm; auto.
Qed.
```

```coq
(* 2026-08-24 09:43 *)
```

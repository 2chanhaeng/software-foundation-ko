// BagPerm: 백을 이용한 삽입 정렬: 이 판의 몫. 본문은 /common/vfa/bagperm.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/vfa/bagperm.typ": bagperm
#show: chapter
#let linked = link-table(read("bagperm.links.tsv"))

#let ids = (
  "BagPerm": <vfa-BagPerm>,
  "정확성": <vfa-BagPerm-lab61>,
  "순열과 다중집합": <vfa-BagPerm-lab65>,
  "주요 정리: 다중집합과 순열의 동치": <vfa-BagPerm-lab71>,
)

#let parts = (
  // BagPerm
  "BagPerm 1": [
정렬 알고리즘처럼 "컬렉션"을 다루는 알고리즘을 `Permutation`을 사용해 명세하는 방법은 이미 살펴보았습니다. 순열 대신 이런 알고리즘을 명세하는 또 다른 방법은 _백_(bag)을 사용하는 것인데, 백은 _다중집합_(multiset)이라고도 하며 #xlink(<lf-Lists>)[Lists] 장에서 소개한 바 있습니다. 값들의 _집합_은 중복이 없고 순서가 상관없는 리스트와 비슷합니다. _다중집합_은 중복이 있을 수 있고 순서가 상관없는 리스트와 비슷합니다. 집합에 던지는 주된 질문이 주어진 원소가 그 안에 있느냐는 것이라면, 백에 던지는 주된 질문은 주어진 원소가 그 안에 _몇 번_ 나타나느냐는 것입니다.
],
  "BagPerm 2": linked(1)[```coq
From Stdlib Require Import Strings.String. (* 수동 채점용 *)
From Stdlib Require Import Setoid Morphisms.
From VFA Require Import Perm.
From VFA Require Import Sort.
```],
  "BagPerm 3": [
이 장만으로도 내용을 따라갈 수 있도록 #xlink(<lf-Lists>)[Lists]의 핵심 정의를 여기에 다시 적어 둡니다.
],
  "bag": linked(2)[```coq
Definition bag := list nat.

Fixpoint count (v:nat) (s:bag) : nat :=
  match s with
  | nil ⇒ 0
  | h :: t ⇒
      (if h =? v then 1 else 0) + count v t
  end.
```],
  "bag_eqv": linked(3)[```coq
Definition bag_eqv (b₁ b₂: bag) : Prop :=
  ∀ n, count n b₁ = count n b₂.
```],
  "연습문제 bag_eqv_properties": body => [
== 연습문제: 별 2개, 표준 (bag\_eqv\_properties) <vfa-BagPerm-lab60>

#body
],
  "bag_eqv_refl": linked(4)[```coq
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
```],
  "bag_eqv_cons": linked(5)[```coq
Lemma bag_eqv_cons : ∀ x b₁ b₂, bag_eqv b₁ b₂ → bag_eqv (x::b₁) (x::b₂).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  // 정확성
  "is_a_sorting_algorithm'": linked(6)[```coq
Definition is_a_sorting_algorithm' (f: list nat → list nat) :=
  ∀ al, bag_eqv al (f al) ∧ sorted (f al).
```],
  "연습문제 insert_bag": body => [
=== 연습문제: 별 3개, 표준 (insert\_bag) <vfa-BagPerm-lab62>

#body
],
  "정확성 1": [
먼저 아래에서 `sort_bag`을 증명할 때 유용하게 쓸 보조정리 `insert_bag`을 증명하세요. 귀납법으로 증명하게 될 것입니다.
],
  "insert_bag": linked(7)[```coq
Lemma insert_bag: ∀ x l, bag_eqv (x::l) (insert x l).
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 sort_bag": body => [
=== 연습문제: 별 2개, 표준 (sort\_bag) <vfa-BagPerm-lab63>

#body
],
  "sort_bag": linked(8)[```coq
Theorem sort_bag: ∀ l, bag_eqv l (sort l).
(* 여기를 채우세요 *) Admitted.
☐
```],
  "insertion_sort_correct": linked(9)[```coq
Theorem insertion_sort_correct:
  is_a_sorting_algorithm' sort.
Proof.
split. apply sort_bag. apply sort_sorted.
Qed.
```],
  "연습문제 permutations_vs_multiset": body => [
=== 연습문제: 별 1개, 표준 (permutations\_vs\_multiset) <vfa-BagPerm-lab64>

#body
],
  "manual_grade_for_permutations_vs_multiset": linked(10)[```coq
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_permutations_vs_multiset : option (nat×string) := None.
☐
```],
  // 순열과 다중집합
  "연습문제 perm_bag": body => [
=== 연습문제: 별 3개, 표준 (perm\_bag) <vfa-BagPerm-lab66>

#body
],
  "perm_bag": linked(11)[```coq
Lemma perm_bag:
  ∀ al bl : list nat,
   Permutation al bl → bag_eqv al bl.
(* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 bag_nil_inv": body => [
=== 연습문제: 별 2개, 고급 (bag\_nil\_inv) <vfa-BagPerm-lab67>

#body
],
  "bag_nil_inv": linked(12)[```coq
Lemma bag_nil_inv : ∀ b, bag_eqv [] b → b = [].
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 bag_cons_inv": body => [
=== 연습문제: 별 3개, 고급 (bag\_cons\_inv) <vfa-BagPerm-lab68>

#body
],
  "bag_cons_inv": linked(13)[```coq
Lemma bag_cons_inv : ∀ l x n,
    S n = count x l →
    ∃ l₁ l₂,
      l = l₁ ++ x :: l₂
      ∧ count x (l₁ ++ l₂) = n.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 count_insert_other": body => [
=== 연습문제: 별 2개, 고급 (count\_insert\_other) <vfa-BagPerm-lab69>

#body
],
  "count_insert_other": linked(14)[```coq
Lemma count_insert_other : ∀ l₁ l₂ x y,
    y ≠ x → count y (l₁ ++ x :: l₂) = count y (l₁ ++ l₂).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 bag_perm": body => [
=== 연습문제: 별 3개, 고급 (bag\_perm) <vfa-BagPerm-lab70>

#body
],
  "bag_perm": linked(15)[```coq
Lemma bag_perm:
  ∀ al bl, bag_eqv al bl → Permutation al bl.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```],
  // 주요 정리: 다중집합과 순열의 동치
  "bag_eqv_iff_perm": linked(16)[```coq
Theorem bag_eqv_iff_perm:
  ∀ al bl, bag_eqv al bl ↔ Permutation al bl.
Proof.
  intros. split. apply bag_perm. apply perm_bag.
Qed.
```],
  "sort_specifications_equivalent": [
#linked(17)[```coq
Corollary sort_specifications_equivalent:
    ∀ sort, is_a_sorting_algorithm sort ↔  is_a_sorting_algorithm' sort.
Proof.
  unfold is_a_sorting_algorithm, is_a_sorting_algorithm'.
  split; intros;
  destruct (H al); split; auto;
  apply bag_eqv_iff_perm; auto.
Qed.
```]

```coq
(* 2026-08-24 09:43 *)
```
],
)

#bagperm(..side(ids, parts))

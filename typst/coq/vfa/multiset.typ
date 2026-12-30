// Multiset: 다중집합으로 검증하는 삽입 정렬: 이 판의 몫. 본문은 /common/vfa/multiset.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/vfa/multiset.typ": multiset
#show: chapter
#let linked = link-table(read("multiset.links.tsv"))

#let ids = (
  "Multiset": <vfa-Multiset>,
  "다중집합": <vfa-Multiset-lab39>,
  "정렬의 명세": <vfa-Multiset-lab43>,
  "삽입 정렬의 검증": <vfa-Multiset-lab44>,
  "순열 명세와 다중집합 명세의 동치": <vfa-Multiset-lab49>,
  "정방향": <vfa-Multiset-lab50>,
  "역방향 (고급)": <vfa-Multiset-lab52>,
  "주 정리": <vfa-Multiset-lab57>,
  "Sort": <vfa-Sort>,
)

#let parts = (
  // Multiset
  // 다중집합
  "value": linked(1)[```coq
Definition value := nat.

Definition multiset := value → nat.
```],
  "empty": linked(2)[```coq
Definition empty : multiset :=
  fun x ⇒ 0.
```],
  "singleton": linked(3)[```coq
Definition singleton (v: value) : multiset :=
  fun x ⇒ if x =? v then 1 else 0.
```],
  "union": linked(4)[```coq
Definition union (a b : multiset) : multiset :=
  fun x ⇒ a x + b x.
```],
  "연습문제 union_assoc": body => [
=== 연습문제: 별 1개, 표준 (union\_assoc) <vfa-Multiset-lab40>

#body
],
  "다중집합 1": [
한 다중집합이 다른 다중집합과 같음을 증명하려면 #xlink(<lf-Logic>)[Logic] 장에서 소개한 함수 외연성 공리를 사용합니다. 아래 증명은 이 공리를 적용하는 Coq 택틱 `extensionality`를 사용하는 것으로 시작합니다.
],
  "union_assoc": linked(5)[```coq
Lemma union_assoc: ∀ a b c : multiset,
   union a (union b c) = union (union a b) c.
Proof.
  intros.
  extensionality x.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 union_comm": body => [
=== 연습문제: 별 1개, 표준 (union\_comm) <vfa-Multiset-lab41>

#body
],
  "union_comm": linked(6)[```coq
Lemma union_comm: ∀ a b : multiset,
   union a b = union b a.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 union_swap": body => [
=== 연습문제: 별 2개, 표준 (union\_swap) <vfa-Multiset-lab42>

#body
],
  "union_swap": linked(7)[```coq
Lemma union_swap : ∀ a b c : multiset,
    union a (union b c) = union b (union a c).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  // 정렬의 명세
  "contents": linked(8)[```coq
Fixpoint contents (al: list value) : multiset :=
  match al with
  | [] ⇒ empty
  | a :: bl ⇒ union (singleton a) (contents bl)
  end.
```],
  "sort_pi_same_contents": linked(9)[```coq
Example sort_pi_same_contents:
  contents (sort [3;1;4;1;5;9;2;6;5;3;5]) = contents [3;1;4;1;5;9;2;6;5;3;5].
Proof.
  extensionality x.
  repeat (destruct x; try reflexivity).
  (* 이게 왜 될까요? repeat 없이 한 단계씩 해 보세요. *)
Qed.
```],
  "is_a_sorting_algorithm'": linked(10)[```coq
Definition is_a_sorting_algorithm' (f: list nat → list nat) := ∀ al,
    contents al = contents (f al) ∧ sorted (f al).
```],
  // 삽입 정렬의 검증
  "연습문제 insert_contents": body => [
=== 연습문제: 별 3개, 표준 (insert\_contents) <vfa-Multiset-lab45>

#body
],
  "삽입 정렬의 검증 1": [
귀납법으로 진행하세요. 위에서 증명한 `union`에 관한 보조정리들을 활용하면 `extensionality`가 필요 없습니다.
],
  "insert_contents": linked(11)[```coq
Lemma insert_contents: ∀ x l,
     contents (insert x l) = contents (x :: l).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 sort_contents": body => [
=== 연습문제: 별 2개, 표준 (sort\_contents) <vfa-Multiset-lab46>

#body
],
  "sort_contents": linked(12)[```coq
Theorem sort_contents: ∀ l,
    contents l = contents (sort l).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 insertion_sort_correct": body => [
=== 연습문제: 별 1개, 표준 (insertion\_sort\_correct) <vfa-Multiset-lab47>

#body
],
  "insertion_sort_correct": linked(13)[```coq
Theorem insertion_sort_correct :
  is_a_sorting_algorithm' sort.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 permutations_vs_multiset": body => [
=== 연습문제: 별 1개, 표준 (permutations\_vs\_multiset) <vfa-Multiset-lab48>

#body
],
  "manual_grade_for_permutations_vs_multiset": linked(14)[```coq
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_permutations_vs_multiset : option (nat×string) := None.
☐
```],
  // 순열 명세와 다중집합 명세의 동치
  "순열 명세와 다중집합 명세의 동치 1": ```coq
Permutation al bl ↔ contents al = contents bl
```,
  // 정방향
  "연습문제 perm_contents": body => [
==== 연습문제: 별 3개, 표준 (perm\_contents) <vfa-Multiset-lab51>

#body
],
  "perm_contents": linked(15)[```coq
Lemma perm_contents: ∀ al bl : list nat,
    Permutation al bl → contents al = contents bl.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  // 역방향 (고급)
  "연습문제 contents_nil_inv": body => [
==== 연습문제: 별 2개, 고급 (contents\_nil\_inv) <vfa-Multiset-lab53>

#body
],
  "contents_nil_inv": linked(16)[```coq
Lemma contents_nil_inv : ∀ l, (∀ x, 0 = contents l x) → l = nil.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 contents_cons_inv": body => [
==== 연습문제: 별 3개, 고급 (contents\_cons\_inv) <vfa-Multiset-lab54>

#body
],
  "contents_cons_inv": linked(17)[```coq
Lemma contents_cons_inv : ∀ l x n,
    S n = contents l x →
    ∃ l₁ l₂,
      l = l₁ ++ x :: l₂
      ∧ contents (l₁ ++ l₂) x = n.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 contents_insert_other": body => [
==== 연습문제: 별 2개, 고급 (contents\_insert\_other) <vfa-Multiset-lab55>

#body
],
  "contents_insert_other": linked(18)[```coq
Lemma contents_insert_other : ∀ l₁ l₂ x y,
    y ≠ x → contents (l₁ ++ x :: l₂) y = contents (l₁ ++ l₂) y.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 contents_perm": body => [
==== 연습문제: 별 3개, 고급 (contents\_perm) <vfa-Multiset-lab56>

#body
],
  "contents_perm": linked(19)[```coq
Lemma contents_perm: ∀ al bl,
    contents al = contents bl → Permutation al bl.
Proof.
  intros al bl H₀.
  assert (H: ∀ x, contents al x = contents bl x).
  { rewrite H₀. auto. }
  clear H₀.
  generalize dependent bl.
(* 여기를 채우세요 *) Admitted.
☐
```],
  // 주 정리
  "연습문제 same_contents_iff_perm": body => [
==== 연습문제: 별 1개, 표준 (same\_contents\_iff\_perm) <vfa-Multiset-lab58>

#body
],
  "same_contents_iff_perm": linked(20)[```coq
Theorem same_contents_iff_perm: ∀ al bl,
    contents al = contents bl ↔ Permutation al bl.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 sort_specifications_equivalent": body => [
==== 연습문제: 별 2개, 표준 (sort\_specifications\_equivalent) <vfa-Multiset-lab59>

#body
],
  "sort_specifications_equivalent": linked(21)[```coq
Theorem sort_specifications_equivalent: ∀ sort,
    is_a_sorting_algorithm sort ↔ is_a_sorting_algorithm' sort.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "주 정리 1": ```coq
(* 2026-08-24 09:43 *)
```,
)

#multiset(..side(ids, parts))

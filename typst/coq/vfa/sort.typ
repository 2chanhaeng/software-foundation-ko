// Sort: 삽입 정렬: 이 판의 몫. 본문은 /common/vfa/sort.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/vfa/sort.typ": sort
#show: chapter
#let linked = link-table(read("sort.links.tsv"))

#let ids = (
  "Sort": <vfa-Sort>,
  "삽입 정렬 프로그램": <vfa-Sort-lab26>,
  "정확성 명세": <vfa-Sort-lab27>,
  "정확성 증명": <vfa-Sort-lab28>,
  "명세 검증하기 (고급)": <vfa-Sort-lab34>,
  "다른 명세로부터 정확성 증명하기 (선택 사항)": <vfa-Sort-lab37>,
)

#let parts = (
  // Sort
  // 삽입 정렬 프로그램
  "insert": linked(1)[```coq
(* insert i l은 i를 리스트 l 안의 정렬된 자리에 삽입합니다.
   사전 조건: l은 정렬되어 있습니다. *)
Fixpoint insert (i : nat) (l : list nat) :=
  match l with
  | [] ⇒ [i]
  | h :: t ⇒ if i <=? h then i :: h :: t else h :: insert i t
  end.

Fixpoint sort (l : list nat) : list nat :=
  match l with
  | [] ⇒ []
  | h :: t ⇒ insert h (sort t)
  end.

Example sort_pi :
  sort [3;1;4;1;5;9;2;6;5;3;5]
  = [1;1;2;3;3;4;5;5;5;6;9].
Proof. simpl. reflexivity. Qed.
```],
  "삽입 정렬 프로그램 1": linked(2)[```coq
Compute insert 7 [1; 3; 4; 8; 12; 14; 18].
(* = 1; 3; 4; 7; 8; 12; 14; 18 *)
```],
  // 정확성 명세
  "정확성 명세 1": [
정렬 알고리즘은 원소들을 재배열하여 전순서로 정렬된 리스트를 만들어야 합니다. 이 개념을 Coq에서 형식적으로 표현하는 방법은 여러 가지입니다. 한 가지는 다음과 같이 말하는 귀납적으로 정의된 관계를 쓰는 것입니다.
],
  "sorted": linked(3)[```coq
Inductive sorted : list nat → Prop :=
| sorted_nil :
    sorted []
| sorted_1 : ∀ x,
    sorted [x]
| sorted_cons : ∀ x y l,
    x ≤ y → sorted (y :: l) → sorted (x :: y :: l).
```],
  "정확성 명세 2": [
리스트 `lst`의 인덱스로 생각하여 이렇게 말할 수 있습니다. 유효한 인덱스 `i`와 `j`에 대해 `i` `<` `j`이면 `index` `lst` `i` `≤` `index` `lst` `j`이다. 여기서 `index` `lst` `n`은 `lst`에서 인덱스 `n`에 있는 원소를 뜻합니다. 안타깝게도 이 개념을 형식화하면 지저분해지는데, `index`를 구현하는 Coq 함수는 무엇이든 전함수여야 하기 때문입니다. 즉 인덱스가 리스트의 범위를 벗어나더라도 어떤 결과든 반환해야 합니다. Coq 표준 라이브러리에는 그런 함수가 두 개 있습니다.
],
  "정확성 명세 3": linked(4)[```coq
Check nth : ∀ A : Type, nat → list A → A → A.
Check nth_error : ∀ A : Type, list A → nat → option A.
```],
  "정확성 명세 4": [
- `nth`는 인덱스가 범위를 벗어났을 때 반환할 `A` 타입의 인자, 즉 _기본_값을 하나 더 받습니다. 반면
- `nth_error`는 인덱스가 범위 안에 있으면 `Some` `v`를, 그렇지 않으면 오류를 뜻하는 `None`을 반환합니다.
],
  "sorted''": linked(5)[```coq
Definition sorted'' (al : list nat) := ∀ i j,
    i < j < length al →
    nth i al 0 ≤ nth j al 0.
```],
  "정확성 명세 5": [
`nth_error`를 쓴다면 전건을 더 추가해야 합니다.
],
  "sorted'": linked(6)[```coq
Definition sorted' (al : list nat) := ∀ i j iv jv,
    i < j →
    nth_error al i = Some iv →
    nth_error al j = Some jv →
    iv ≤ jv.
```],
  "정확성 명세 6": [
여기서는 `nth_error`를 호출할 때마다 `Some` 결과를 돌려받는다는 사실에 `i`와 `j`가 유효하다는 것이 암묵적으로 담겨 있습니다.
],
  "is_a_sorting_algorithm": linked(7)[```coq
Definition is_a_sorting_algorithm (f: list nat → list nat) := ∀ al,
    Permutation al (f al) ∧ sorted (f al).
```],
  // 정확성 증명
  "연습문제 insert_sorted": body => [
=== 연습문제: 별 3개, 표준 (insert\_sorted) <vfa-Sort-lab29>

#body
],
  "insert_sorted": linked(8)[```coq
(* 삽입이 정렬된 상태를 유지함을 증명하세요. Perm에서 정의한 택틱
   bdestruct를 활용하세요. *)

Lemma insert_sorted:
  ∀ a l, sorted l → sorted (insert a l).
Proof.
  intros a l S. induction S; simpl.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 sort_sorted": body => [
=== 연습문제: 별 2개, 표준 (sort\_sorted) <vfa-Sort-lab30>

#body
],
  "sort_sorted": linked(9)[```coq
Theorem sort_sorted: ∀ l, sorted (sort l).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 insert_perm": body => [
=== 연습문제: 별 3개, 표준 (insert\_perm) <vfa-Sort-lab31>

#body
],
  "정확성 증명 1": [
다음 보조정리는 곧 보조 도구로 유용하게 쓰일 것입니다. `Permutation` 라이브러리의 유용한 정리들을 활용하세요.
],
  "insert_perm": linked(10)[```coq
Lemma insert_perm: ∀ x l,
    Permutation (x :: l) (insert x l).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 sort_perm": body => [
=== 연습문제: 별 3개, 표준 (sort\_perm) <vfa-Sort-lab32>

#body
],
  "sort_perm": linked(11)[```coq
Theorem sort_perm: ∀ l, Permutation l (sort l).
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 insertion_sort_correct": body => [
=== 연습문제: 별 1개, 표준 (insertion\_sort\_correct) <vfa-Sort-lab33>

#body
],
  "insertion_sort_correct": linked(12)[```coq
Theorem insertion_sort_correct:
    is_a_sorting_algorithm sort.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  // 명세 검증하기 (고급)
  "연습문제 sorted_sorted'": body => [
=== 연습문제: 별 4개, 고급 (sorted\_sorted') <vfa-Sort-lab35>

#body
],
  "sorted_sorted'": linked(13)[```coq
Lemma sorted_sorted': ∀ al, sorted al → sorted' al.
```],
  "명세 검증하기 (고급) 1": ```coq
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```,
  "연습문제 sorted'_sorted": body => [
=== 연습문제: 별 3개, 고급 (sorted'\_sorted) <vfa-Sort-lab36>

#body
],
  "sorted'_sorted": linked(14)[```coq
Lemma sorted'_sorted : ∀ al, sorted' al → sorted al.
Proof.
```],
  "명세 검증하기 (고급) 2": ```coq
(* 여기를 채우세요 *) Admitted.
☐
```,
  // 다른 명세로부터 정확성 증명하기 (선택 사항)
  "연습문제 insert_sorted'": body => [
=== 연습문제: 별 5개, 표준, 선택 (insert\_sorted') <vfa-Sort-lab38>

#body
],
  "nth_error_insert": linked(15)[```coq
Lemma nth_error_insert : ∀ l a i iv,
    nth_error (insert a l) i = Some iv →
    a = iv ∨ ∃ i', nth_error l i' = Some iv.
Proof.
(* 여기를 채우세요 *) Admitted.

Lemma insert_sorted':
  ∀ a l, sorted' l → sorted' (insert a l).
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```],
  "sort_sorted'": linked(16)[```coq
Theorem sort_sorted': ∀ l, sorted' (sort l).
Proof.
  induction l.
  - unfold sorted'. intros. destruct i; inv H₀.
  - simpl. apply insert_sorted'. auto.
Qed.
```],
  "다른 명세로부터 정확성 증명하기 (선택 사항) 1": ```coq
(* 2026-08-24 10:11 *)
```,
)

#sort(..side(ids, parts))

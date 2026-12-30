// Selection: 선택 정렬: 이 판의 몫. 본문은 /common/vfa/selection.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/vfa/selection.typ": selection
#show: chapter
#let linked = link-table(read("selection.links.tsv"))

#let ids = (
  "Selection": <vfa-Selection>,
  "선택 정렬 프로그램": <vfa-Selection-lab72>,
  "정확성 증명": <vfa-Selection-lab73>,
  "구조적 재귀가 아닌 재귀 함수": <vfa-Selection-lab86>,
  "다중집합을 이용한 선택 정렬 (선택 사항)": <vfa-Selection-lab91>,
  "Sort": <vfa-Sort>,
  "Multiset": <vfa-Multiset>,
)

#let parts = (
  // Selection
  "Selection 1": [
#link(<vfa-Sort>)[Sort]에서 세운 정렬 알고리즘의 명세는 선택 정렬을 검증하는 데에도 쓸 수 있습니다. 선택 정렬 프로그램 자체도 흥미로운데, Coq로 이 프로그램을 작성하다 보면 함수가 종료한다는 것을 Coq에게 납득시키는 새로운 기법을 살펴보게 되기 때문입니다.
],
  // 선택 정렬 프로그램
  "선택 정렬 프로그램 1": [
리스트에 대한 선택 정렬은 삽입 정렬보다 Coq로 작성하기가 더 까다롭습니다. 먼저 가장 작은 원소를 골라내는 보조 함수를 작성합니다.
],
  "select": linked(1)[```coq
(* select x l은 (y, l')인데, 여기서 y는 x :: l의 가장 작은 원소이고
   l'은 x :: l의 나머지 원소 전부입니다. *)
Fixpoint select (x: nat) (l: list nat) : nat × list nat :=
  match l with
  | [] ⇒ (x, [])
  | h :: t ⇒
    if x <=? h
    then let (j, l') := select x t
         in (j, h :: l')
    else let (j, l') := select h t
         in (j, x :: l')
  end.
```],
  "선택 정렬 프로그램 2": linked(2)[```coq
Fail Fixpoint selsort (l : list nat) : list nat :=
  match l with
  | [] ⇒ []
  | x :: r ⇒ let (y, r') := select x r
            in y :: selsort r'
  end.
```],
  "선택 정렬 프로그램 3": [
`selsort`는 Coq의 종료 요건을 만족하지 않기 때문에 Coq가 받아들이지 않습니다. 문제는 `selsort` 안의 재귀 호출이 _구조적으로 감소_하지 않는다는 점입니다. 호출 지점에서 넘기는 인자 `r'`에 대해, 그것이 원래 입력 `l`의 더 작은 부분이라는 것을 알 수 없습니다. 실제로 `select`는 그런 리스트를 반환하지 않을 수도 있습니다. 예를 들어 `select` `1` `[0;` `2]`는 `(0,` `[1;` `2])`인데, `[1;` `2]`는 `[0;` `2]`의 일부가 아닙니다.
],
  "selsort": linked(3)[```coq
Fixpoint selsort (l : list nat) (n : nat) : list nat :=
  match l, n with
  | _, O ⇒ []  (* 연료가 바닥남 *)
  | [], _ ⇒ []
  | x :: r, S n' ⇒ let (y, r') := select x r
                  in y :: selsort r' n'
end.
```],
  "out_of_fuel": linked(4)[```coq
Example out_of_fuel: selsort [3;1;4;1;5] 3 ≠ [1;1;3;4;5].
Proof.
  simpl. intro. discriminate.
Qed.
```],
  "extra_fuel": linked(5)[```coq
Example extra_fuel: selsort [3;1;4;1;5] 10 = [1;1;3;4;5].
Proof.
  simpl. reflexivity.
Qed.
```],
  "selection_sort": linked(6)[```coq
Definition selection_sort (l : list nat) : list nat :=
  selsort l (length l).

Example sort_pi :
  selection_sort [3;1;4;1;5;9;2;6;5;3;5] = [1;1;2;3;3;4;5;5;5;6;9].
Proof.
  unfold selection_sort.
  simpl. reflexivity.
Qed.
```],
  // 정확성 증명
  "sorted": linked(7)[```coq
Inductive sorted: list nat → Prop :=
 | sorted_nil: sorted []
 | sorted_1: ∀ i, sorted [i]
 | sorted_cons: ∀ i j l, i ≤ j → sorted (j :: l) → sorted (i :: j :: l).

Hint Constructors sorted : core.

Definition is_a_sorting_algorithm (f: list nat → list nat) := ∀ al,
    Permutation al (f al) ∧ sorted (f al).
```],
  "pairs_example": linked(8)[```coq
Example pairs_example : ∀ (a c x : nat) (b d l : list nat),
    (a, b) = (let (c, d) := select x l in (c, d)) →
    (a, b) = select x l.
Proof.
  intros. destruct (select x l) as [c' d'] eqn:E. auto.
Qed.
```],
  "연습문제 select_perm": body => [
=== 연습문제: 별 2개, 표준 (select\_perm) <vfa-Selection-lab74>

#body
],
  "정확성 증명 1": [
`select`가 입력의 순열을 반환함을 증명하세요. `l`에 대한 귀납법으로 진행하세요. #link(<vfa-Perm>)[Perm]의 끝부분에서 정의한 `inv` 택틱이 도움이 될 것입니다. `eauto` 택틱\]은 `perm_trans`에 쓸 인스턴스를 찾는 데 도움이 될 것입니다.
],
  "select_perm": linked(9)[```coq
Lemma select_perm: ∀ x l y r,
    select x l = (y, r) → Permutation (x :: l) (y :: r).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 select_rest_length": body => [
=== 연습문제: 별 1개, 표준 (select\_rest\_length) <vfa-Selection-lab75>

#body
],
  "select_rest_length": linked(10)[```coq
Lemma select_rest_length : ∀ x l y r,
    select x l = (y, r) → length l = length r.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 selsort_perm": body => [
=== 연습문제: 별 3개, 표준 (selsort\_perm) <vfa-Selection-lab76>

#body
],
  "selsort_perm": linked(11)[```coq
Lemma selsort_perm: ∀ n l,
    length l = n → Permutation l (selsort l n).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 selection_sort_perm": body => [
=== 연습문제: 별 1개, 표준 (selection\_sort\_perm) <vfa-Selection-lab77>

#body
],
  "selection_sort_perm": linked(12)[```coq
Lemma selection_sort_perm: ∀ l,
    Permutation l (selection_sort l).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 select_fst_leq": body => [
=== 연습문제: 별 2개, 표준 (select\_fst\_leq) <vfa-Selection-lab78>

#body
],
  "select_fst_leq": linked(13)[```coq
Lemma select_fst_leq: ∀ al bl x y,
    select x al = (y, bl) →
    y ≤ x.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "le_all": linked(14)[```coq
Definition le_all x xs := Forall (fun y ⇒ x ≤ y) xs.
Hint Unfold le_all : core.
Infix "<=*" := le_all (at level 70, no associativity).
```],
  "연습문제 le_all__le_one": body => [
=== 연습문제: 별 1개, 표준 (le\_all\_\_le\_one) <vfa-Selection-lab79>

#body
],
  "정확성 증명 2": [
`y`가 `lst`의 어떤 원소보다도 크지 않고 `n`이 `lst`에 들어 있다면, `y`는 `n`보다 크지 않음을 증명하세요. 힌트: `Forall`과 `In`에 관한 라이브러리 정리를 쓰면 쉽게 증명할 수 있습니다.
],
  "le_all__le_one": linked(15)[```coq
Lemma le_all__le_one : ∀ lst y n,
    y <=* lst → In n lst → y ≤ n.
Proof. (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 select_smallest": body => [
=== 연습문제: 별 2개, 표준 (select\_smallest) <vfa-Selection-lab80>

#body
],
  "select_smallest": linked(16)[```coq
Lemma select_smallest: ∀ al bl x y,
    select x al = (y, bl) →
    y <=* bl.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 select_in": body => [
=== 연습문제: 별 2개, 표준 (select\_in) <vfa-Selection-lab81>

#body
],
  "select_in": linked(17)[```coq
Lemma select_in : ∀ al bl x y,
    select x al = (y, bl) →
    In y (x :: al).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 cons_of_small_maintains_sort": body => [
=== 연습문제: 별 3개, 표준 (cons\_of\_small\_maintains\_sort) <vfa-Selection-lab82>

#body
],
  "cons_of_small_maintains_sort": linked(18)[```coq
Lemma cons_of_small_maintains_sort: ∀ bl y n,
    n = length bl →
    y <=* bl →
    sorted (selsort bl n) →
    sorted (y :: selsort bl n).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 selsort_sorted": body => [
=== 연습문제: 별 2개, 표준 (selsort\_sorted) <vfa-Selection-lab83>

#body
],
  "selsort_sorted": linked(19)[```coq
Lemma selsort_sorted : ∀ n al,
    length al = n → sorted (selsort al n).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 selection_sort_sorted": body => [
=== 연습문제: 별 1개, 표준 (selection\_sort\_sorted) <vfa-Selection-lab84>

#body
],
  "selection_sort_sorted": linked(20)[```coq
Lemma selection_sort_sorted : ∀ al,
    sorted (selection_sort al).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 selection_sort_is_correct": body => [
=== 연습문제: 별 1개, 표준 (selection\_sort\_is\_correct) <vfa-Selection-lab85>

#body
],
  "selection_sort_is_correct": linked(21)[```coq
Theorem selection_sort_is_correct :
  is_a_sorting_algorithm selection_sort.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  // 구조적 재귀가 아닌 재귀 함수
  "구조적 재귀가 아닌 재귀 함수 1": [
앞에서는 연료를 써서, Coq가 종료한다고 받아들일 수 있는 구조적 재귀 버전의 `selsort`를 만들었습니다. 연료의 양은 호출할 때마다 줄어들어 결국 0에 이릅니다. 연료 인자가 구조적으로 감소하므로 Coq는 이 정의를 받아들였습니다. 하지만 그 때문에 `selsort`의 구현과 그에 관한 증명이 복잡해졌습니다.
],
  "구조적 재귀가 아닌 재귀 함수 2": [
Coq는 연료와 비슷한 아이디어를 구현하면서도 함수 정의가 구조적 재귀일 것을 요구하지 않는 `Function` 명령을 제공합니다. 그 대신 함수에 재귀 호출마다 감소하는 _척도(measure)_를 표기해 둡니다. 이런 표기를 쓰려면 라이브러리를 불러와야 합니다.
],
  "구조적 재귀가 아닌 재귀 함수 3": linked(22)[```coq
From Stdlib Require Import Recdef. (* 척도 기능에 필요함 *)
```],
  "구조적 재귀가 아닌 재귀 함수 4": [
이제 `selsort`의 정의에 `measure` 표기를 덧붙여, 재귀 호출마다 `l`의 길이가 줄어든다는 것을 Coq에게 알려 줄 수 있습니다.
],
  "selsort'": linked(23)[```coq
Function selsort' l {measure length l} :=
  match l with
  | [] ⇒ []
  | x :: r ⇒ let (y, r') := select x r
            in y :: selsort' r'
end.
```],
  "구조적 재귀가 아닌 재귀 함수 5": [
`measure` 표기는 척도 함수와 인자 이름, 이렇게 두 개의 매개변수를 받습니다. 위에서는 함수가 `length`이고 인자가 `l`입니다. 이 함수는 그 인자에 적용했을 때 `nat`을 반환해야 합니다. 그러면 Coq는 `l`에 적용한 `length`가 모든 재귀 호출에서 실제로 감소한다는 것을 증명하라고 요구합니다.
],
  "구조적 재귀가 아닌 재귀 함수 6": linked(24)[```coq
Proof.
  intros l x r HL y r' Hsel.
  apply select_rest_length in Hsel. inv Hsel. simpl. lia.
Defined.
```],
  "구조적 재귀가 아닌 재귀 함수 7": [
이 증명은 `Qed`가 아니라 `Defined`로 끝나야 합니다. 그래야 함수의 본문을 계산에 쓸 수 있습니다. 예를 들어 다음 단위 테스트는 성공하지만, `Defined`를 `Qed`로 바꾸면 어떻게 막히는지 직접 확인해 보세요.
],
  "selsort'_example": linked(25)[```coq
Example selsort'_example : selsort' [3;1;4;1;5;9;2;6;5] = [1;1;2;3;4;5;5;6;9].
Proof. reflexivity. Qed.
```],
  "구조적 재귀가 아닌 재귀 함수 8": [
`selsort'`의 정의는 `Function` 명령이 생성하는 보조 함수 `selsort'_terminate`를 써서 완성됩니다. 둘 다 증명에서 펼쳐 봐야 쓸모가 없습니다.
],
  "구조적 재귀가 아닌 재귀 함수 9": ```coq
Print selsort'.
Print selsort'_terminate.
```,
  "구조적 재귀가 아닌 재귀 함수 10": [
그 대신 `selsort'`에 대해 펼치기나 단순화를 하고 싶은 곳에서는 이제 `Function` 명령이 자동으로 정의해 준 `selsort'_equation`으로 재작성해야 합니다.
],
  "구조적 재귀가 아닌 재귀 함수 11": linked(26)[```coq
Check selsort'_equation.
```],
  "연습문제 selsort'_perm": body => [
=== 연습문제: 별 1개, 표준 (selsort'\_perm) <vfa-Selection-lab87>

#body
],
  "구조적 재귀가 아닌 재귀 함수 12": [
힌트: `selsort_perm`에서 쓴 것과 같은 전략을 따르세요. 저자들의 해답에서는 한 줄만 바뀌었습니다.
],
  "selsort'_perm": linked(27)[```coq
Lemma selsort'_perm : ∀ n l,
    length l = n → Permutation l (selsort' l).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 cons_of_small_maintains_sort'": body => [
=== 연습문제: 별 1개, 표준 (cons\_of\_small\_maintains\_sort') <vfa-Selection-lab88>

#body
],
  "구조적 재귀가 아닌 재귀 함수 13": [
힌트: `cons_of_small_maintains_sort'`에서 쓴 것과 같은 전략을 따르세요. 저자들의 해답에서는 한 줄만 바뀌었습니다.
],
  "cons_of_small_maintains_sort'": linked(28)[```coq
Lemma cons_of_small_maintains_sort': ∀ bl y,
    y <=* bl →
    sorted (selsort' bl) →
    sorted (y :: selsort' bl).
Proof. (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 selsort'_sorted": body => [
=== 연습문제: 별 1개, 표준 (selsort'\_sorted) <vfa-Selection-lab89>

#body
],
  "구조적 재귀가 아닌 재귀 함수 14": [
힌트: `selsort_sorted`에서 쓴 것과 같은 전략을 따르세요. 저자들의 해답에서는 작은 변경 세 군데만 있었습니다.
],
  "selsort'_sorted": linked(29)[```coq
Lemma selsort'_sorted : ∀ n al,
    length al = n → sorted (selsort' al).
Proof. (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 selsort'_is_correct": body => [
=== 연습문제: 별 1개, 표준 (selsort'\_is\_correct) <vfa-Selection-lab90>

#body
],
  "selsort'_is_correct": linked(30)[```coq
Theorem selsort'_is_correct :
  is_a_sorting_algorithm selsort'.
Proof. (* 여기를 채우세요 *) Admitted.
☐
```],
  // 다중집합을 이용한 선택 정렬 (선택 사항)
  "다중집합을 이용한 선택 정렬 (선택 사항) 1": linked(31)[```coq
From VFA Require Import Multiset.
```],
  "연습문제 select_contents": body => [
=== 연습문제: 별 3개, 표준, 선택 (select\_contents) <vfa-Selection-lab92>

#body
],
  "select_contents": linked(32)[```coq
Lemma select_contents : ∀ al bl x y,
  select x al = (y, bl) →
  union (singleton x) (contents al) = union (singleton y) (contents bl).
Proof. (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 selection_sort_contents": body => [
=== 연습문제: 별 3개, 표준, 선택 (selection\_sort\_contents) <vfa-Selection-lab93>

#body
],
  "selection_sort_contents": linked(33)[```coq
Lemma selection_sort_contents : ∀ n l,
  length l = n →
  contents l = contents (selection_sort l).
Proof. (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 sorted_iff_sorted": body => [
=== 연습문제: 별 2개, 표준, 선택 (sorted\_iff\_sorted) <vfa-Selection-lab94>

#body
],
  "sorted_iff_sorted": linked(34)[```coq
Lemma sorted_iff_sorted : ∀ l, sorted l ↔ Sort.sorted l.
Proof. (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 selection_sort_correct'": body => [
=== 연습문제: 별 1개, 표준, 선택 (selection\_sort\_correct') <vfa-Selection-lab95>

#body
],
  "selection_sort_correct'": linked(35)[```coq
Theorem selection_sort_correct' :
  is_a_sorting_algorithm' selection_sort.
Proof. (* 여기를 채우세요 *) Admitted.
☐
```],
  "다중집합을 이용한 선택 정렬 (선택 사항) 2": ```coq
(* 2026-08-24 09:43 *)
```,
)

#selection(..side(ids, parts))

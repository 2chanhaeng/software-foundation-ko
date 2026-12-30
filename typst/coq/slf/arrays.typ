// Arrays: 배열에 대한 추론: 이 판의 몫. 본문은 /common/slf/arrays.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/slf/arrays.typ": arrays
#show: chapter
#let linked = link-table(read("arrays.links.tsv"))

#let ids = (
  "Arrays": <slf-Arrays>,
  "첫 번째 훑어보기": <slf-Arrays-lab430>,
  "배열 연산의 큰 풋프린트 명세": <slf-Arrays-lab431>,
  "배열 연산의 작은 풋프린트 명세": <slf-Arrays-lab432>,
  "배열 세그먼트에 대한 힙 술어": <slf-Arrays-lab433>,
  "세그먼트 기반으로 유도한 배열 연산 명세": <slf-Arrays-lab434>,
  "QuickSort의 안전성 검증": <slf-Arrays-lab435>,
  "더 자세히": <slf-Arrays-lab437>,
  "정렬된 리스트의 형식화": <slf-Arrays-lab438>,
  "정수 값 배열의 형식화": <slf-Arrays-lab439>,
  "Quicksort의 함수적 정확성": <slf-Arrays-lab440>,
  "hheader와 hcell의 실현": <slf-Arrays-lab443>,
  "hseg와 harray의 실현": <slf-Arrays-lab444>,
  "배열 세그먼트에 대한 초점 보조정리": <slf-Arrays-lab446>,
  "선택 사항": <slf-Arrays-lab449>,
  "포인터 연산의 의미론": <slf-Arrays-lab450>,
  "저수준 블록 할당의 의미론": <slf-Arrays-lab451>,
  "배열의 저수준 구현": <slf-Arrays-lab452>,
  "배열에 대한 저수준 연산의 검증": <slf-Arrays-lab453>,
  "부록": <slf-Arrays-lab454>,
  "pivot 함수의 검증": <slf-Arrays-lab455>,
)

#let parts = (
  // Arrays
  "Arrays 1": linked(1)[```coq
Set Implicit Arguments.
From SLF Require Import LibSepReference LibSepTLCbuffer.
#[global] Hint Rewrite conseq_cons' : rew_listx.
Open Scope wp_scope.

Implicit Types P : Prop.
Implicit Types H : hprop.
Implicit Types Q : val→hprop.
Implicit Type p q : loc.
Implicit Type k : nat.
Implicit Type i n : int.
Implicit Type v : val.
Implicit Types z : nat.
```],
  // 첫 번째 훑어보기
  // 배열 연산의 큰 풋프린트 명세
  "harray": linked(2)[```coq
Parameter harray : ∀ (L:list val) (p:loc), hprop.
```],
  "val_array_make": linked(3)[```coq
Parameter val_array_make : val.
```],
  "triple_array_make": linked(4)[```coq
Parameter triple_array_make : ∀ n v,
  n ≥ 0 →
  triple (val_array_make n v)
    \[]
    (funloc p ⇒ harray (LibList.make (abs n) v) p).
```],
  "triple_array_make'": linked(5)[```coq
Parameter triple_array_make' : ∀ n v,
  n ≥ 0 →
  triple (val_array_make n v)
    \[]
    (funloc p ⇒ \∃ L, harray L p
                 \* \[n = length L]
                 \* \[∀ i, 0 ≤ i < n → LibList.nth (abs i) L = v]).
```],
  "val_array_length": linked(6)[```coq
Parameter val_array_length : val.
```],
  "triple_array_length": linked(7)[```coq
Parameter triple_array_length : ∀ L p,
  triple (val_array_length p)
    (harray L p)
    (fun r ⇒ \[r = length L] \* harray L p).
```],
  "val_array_get": linked(8)[```coq
Parameter val_array_get : val.
```],
  "triple_array_get": linked(9)[```coq
Parameter triple_array_get : ∀ L p i,
  0 ≤ i < length L →
  triple (val_array_get p i)
    (harray L p)
    (fun r ⇒ \[r = LibList.nth (abs i) L] \* harray L p).
```],
  "val_array_set": linked(10)[```coq
Parameter val_array_set : val.
```],
  "triple_array_set": linked(11)[```coq
Parameter triple_array_set : ∀ L p i v,
  0 ≤ i < length L →
  triple (val_array_set p i v)
    (harray L p)
    (fun _ ⇒ harray (LibList.update (abs i) v L) p).

#[global] Hint Resolve triple_array_get triple_array_set
                       triple_array_make triple_array_length : triple.
```],
  "배열 연산의 큰 풋프린트 명세 1": [
논리적 연산을 쓰면 결과 배열을 `nth` `(abs` `j)` `(update` `(abs` `i)` `w` `(make` `n` `v))`로 기술할 수 있습니다. `i` `≠` `j`이면 이 식은 재작성을 통해 `v`로 단순화됩니다. 다시 말해, 모든 추론이 가설을 전혀 쓰지 않고 제자리 재작성만으로 이루어집니다.
],
  "배열 연산의 큰 풋프린트 명세 2": [
외연적 특성화를 쓰면 연산 `Array.make` `n` `v`는 모든 유효한 인덱스 `k`에 대해 `nth` `(abs` `k)` `L` `=` `v`가 성립하는 배열 `L`로 기술됩니다. 같은 방식으로 연산 `Array.set` `t` `i` `w`는 `nth` `(abs` `i)` `L'` `=` `w`이고, `k` `≠` `i`인 모든 유효한 인덱스 `k`에 대해 `nth` `(abs` `k)` `L'` `=` `nth` `(abs` `k)` `L`인 배열 `L'`을 반환한다고 기술될 것입니다. 그러면 최종 값은 `nth` `(abs` `j)` `L'`로 기술됩니다. `i` `≠` `j`라는 가정 아래 이 값이 `v`와 같음을 증명하려면 두 가설을 하나씩 써서 재작성을 두 번 해야 합니다. `nth` `(abs` `j)` `L'`은 `nth` `(abs` `j)` `L`과 같고, 따라서 `v`와 같습니다.
],
  // 배열 연산의 작은 풋프린트 명세
  "hcell": linked(12)[```coq
Parameter hcell : ∀ (v:val) (p:loc) (i:int), hprop.
```],
  "hheader": linked(13)[```coq
Parameter hheader : ∀ (n:int) (p:loc), hprop.
```],
  "triple_array_length_hheader": linked(14)[```coq
Parameter triple_array_length_hheader : ∀ n p,
  triple (val_array_length p)
    (hheader n p)
    (fun r ⇒ \[r = (n:int)] \* hheader n p).
```],
  "triple_array_get_hcell": linked(15)[```coq
Parameter triple_array_get_hcell : ∀ p i v,
  triple (val_array_get p i)
    (hcell v p i)
    (fun r ⇒ \[r = v] \* hcell v p i).

Parameter triple_array_set_hcell : ∀ p i v w,
  triple (val_array_set p i v)
    (hcell w p i)
    (fun _ ⇒ hcell v p i).
```],
  // 배열 세그먼트에 대한 힙 술어
  "hseg": linked(16)[```coq
Fixpoint hseg (L:list val) (p:loc) (j:int) : hprop :=
  match L with
  | nil ⇒ \[]
  | x::L' ⇒ (hcell x p j) \* (hseg L' p (j+1))
  end.
```],
  "hseg_nil": linked(17)[```coq
Parameter hseg_nil : ∀ p j,
  hseg nil p j = \[].
```],
  "hseg_one": linked(18)[```coq
Parameter hseg_one : ∀ v p j,
  hseg (v::nil) p j = hcell v p j.
```],
  "hseg_app": linked(19)[```coq
Parameter hseg_app : ∀ p j L₁ L₂,
    hseg (L₁ ++ L₂) p j
  = hseg L₁ p j \* hseg L₂ p (j + length L₁).
```],
  "hseg_cons": linked(20)[```coq
Lemma hseg_cons : ∀ v p j L,
  hseg (v::L) p j = hcell v p j \* hseg L p (j+1).
Proof using. auto. Qed.

Lemma hseg_last : ∀ v p j L,
  hseg (L&v) p j = hseg L p j \* hcell v p (j+length L).
Proof using. intros. rewrite hseg_app. rewrite hseg_cons, hseg_nil. xsimpl. Qed.
```],
  "hseg_cons_r": linked(21)[```coq
Lemma hseg_cons_r : ∀ L v p j₁ j₂,
  j₂ = j₁ + 1 →
  hcell v p j₁ \* hseg L p j₂ ==> hseg (v::L) p j₁.
Proof using. intros. subst. rewrite* hseg_cons. Qed.

Lemma hseg_app_r : ∀ p L₁ L₂ j₁ j₂,
  j₂ = j₁ + length L₁ →
  hseg L₁ p j₁ \* hseg L₂ p j₂ ==> hseg (L₁ ++ L₂) p j₁.
Proof using. intros. subst. rewrite* hseg_app. Qed.

Lemma hseg_last_r : ∀ v p j L j',
  j' = (j+length L) →
  hseg L p j \* hcell v p j' ==> hseg (L&v) p j.
Proof using. intros. subst. rewrite* hseg_last. Qed.
```],
  // 세그먼트 기반으로 유도한 배열 연산 명세
  "triple_array_make_hseg": linked(22)[```coq
 Parameter triple_array_make_hseg : ∀ n v,
  n ≥ 0 →
  triple (val_array_make n v)
    \[]
    (funloc p ⇒ hheader (abs n) p \* hseg (LibList.make (abs n) v) p 0).

Parameter triple_array_get_hseg : ∀ L p i j,
  0 ≤ i - j < length L →
  triple (val_array_get p i)
    (hseg L p j)
    (fun r ⇒ \[r = LibList.nth (abs (i-j)) L] \* hseg L p j).

Parameter triple_array_set_hseg : ∀ L p i j v,
  0 ≤ i - j < length L →
  triple (val_array_set p i v)
    (hseg L p j)
    (fun _ ⇒ hseg (LibList.update (abs (i-j)) v L) p j).
```],
  // QuickSort의 안전성 검증
  "QuickSort의 안전성 검증 1": linked(23)[```coq
Module QuickSort.
Export NotationForVariables.
```],
  "val_pivot": linked(24)[```coq
Parameter val_pivot : val.

Parameter triple_pivot_safety : ∀ p i n L,
  n = length L →
  n ≥ 1 →
  triple (val_pivot p i n)
    (hseg L p i)
    (fun r ⇒ \∃ (j:int), \[r = val_int j] \*
              \∃ (x:int) (L' L₁ L₂:list val), hseg L' p i \* \[
                  length L' = length L
               ∧ L' = L₁ ++ val_int x :: L₂
               ∧ j - i = length L₁ ]).
```],
  "val_quicksort": linked(25)[```coq
Definition val_quicksort : val :=
  <{ fix 'f 'p 'i 'n ⇒
       let 'b = 'n > 1 in
       if 'b then
         let 'j = val_pivot 'p 'i 'n in
         let 'n₁ = 'j - 'i in
         'f 'p 'i 'n₁;
         let 'i₂ = 'j + 1 in
         let 'n₃ = 'n - 'n₁ in
         let 'n₂ = 'n₃ - 1 in
         'f 'p 'i₂ 'n₂
       end }>.
```],
  "연습문제 triple_quicksort_safety": body => [
==== 연습문제: 별 4개, 표준, 특히 유용 (triple\_quicksort\_safety) <slf-Arrays-lab436>

#body
],
  "triple_quicksort_safety": linked(26)[```coq
Lemma triple_quicksort_safety : ∀ p i n L,
  n = length L →
  i ≥ 0 →
  triple (val_quicksort p i n)
    (hseg L p i)
    (fun _ ⇒ \∃ L', \[length L' = length L] \* hseg L' p i).
Proof using.
  introv Hn Hi. gen i L. induction_wf IH: (downto 0) n. intros.
 (* 여기를 채우세요 *) Admitted.
☐
```],
  // 더 자세히
  // 정렬된 리스트의 형식화
  "정렬된 리스트의 형식화 1": linked(27)[```coq
Section SortedLists.
```],
  "permut": linked(28)[```coq
Inductive permut (A:Type) : list A → list A → Prop :=
  | permut_mid : ∀ L₁ L₂ L₃ L₄,
      permut (L₁ ++ L₂ ++ L₃ ++ L₄) (L₁ ++ L₃ ++ L₂ ++ L₄)
  | permut_trans : ∀ L₃ L₁ L₂,
      permut L₁ L₂ →
      permut L₂ L₃ →
      permut L₁ L₃.
```],
  "permut_refl": linked(29)[```coq
Lemma permut_refl : ∀ A (L:list A),
  permut L L.
Proof using. intros. applys permut_mid (@nil A) (@nil A) (@nil A) L. Qed.

Lemma permut_sym : ∀ A (L₁ L₂: list A),
  permut L₁ L₂ →
  permut L₂ L₁.
Proof using.
  introv M. induction M.
  { applys* permut_mid. }
  { applys* permut_trans IHM2. }
Qed.

#[local] Hint Resolve permut_refl.
```],
  "permut_length": linked(30)[```coq
Lemma permut_length : ∀ A (L L':list A),
  permut L L' →
  length L = length L'.
Proof using. introv M. induction M; rew_list in *; try math. Qed.
```],
  "permut_app": linked(31)[```coq
Lemma permut_app : ∀ A (L₁ L₂ L₁' L₂':list A),
  permut L₁ L₁' →
  permut L₂ L₂' →
  permut (L₁ ++ L₂) (L₁' ++ L₂').
Proof using.
  introv M₁ M₂. applys permut_trans (L₁' ++ L₂).
  { clear M₂. induction M₁.
    { rew_list. applys permut_mid. }
    { applys* permut_trans IHM1_2. } }
  { clear M₁. induction M₂.
    { repeat rewrite <- (app_assoc L₁'). applys permut_mid. }
    { applys* permut_trans IHM2_2. } }
Qed.
```],
  "permut_cons": linked(32)[```coq
Lemma permut_cons : ∀ A (x:A) L₁ L₁',
  permut L₁ L₁' →
  permut (x :: L₁) (x :: L₁').
Proof using. intros. applys* permut_app (x::nil) L₁ (x::nil) L₁'. Qed.

Lemma permut_last : ∀ A (x:A) L₁ L₁',
  permut L₁ L₁' →
  permut (L₁ & x) (L₁' & x).
Proof using. intros. applys* permut_app L₁ (x::nil) L₁' (x::nil). Qed.
```],
  "permut_swap_first_two": linked(33)[```coq
Lemma permut_swap_first_two : ∀ A (x y : A) (L:list A),
  permut (x :: y :: L) (y :: x :: L).
Proof using.
  intros. applys permut_mid (@nil A) (x::nil) (y::nil) L.
Qed.

Lemma permut_swap_first_last : ∀ A (x : A) (L:list A),
  permut (x::L) (L&x).
Proof using.
  intros. applys_eq (>> permut_mid (@nil A) (x::nil) L (@nil A)). rew_list*.
Qed.
```],
  "permut_Forall": linked(34)[```coq
Lemma permut_Forall : ∀ A (P:A→Prop) L L',
  Forall P L →
  permut L L' →
  Forall P L'.
Proof using.
  introv N M. gen N. induction M; intros; auto.
  { repeat rewrite Forall_app_eq in *. autos*. }
Qed.
```],
  "sorted": linked(35)[```coq
Inductive sorted : list int → Prop :=
  | sorted_nil :
     sorted nil
  | sorted_one : ∀ x,
     sorted (x :: nil)
  | sorted_cons : ∀ x y L,
     x ≤ y →
     sorted (y :: L) →
     sorted (x :: y :: L).
```],
  "list_of_gt": linked(36)[```coq
Definition list_of_gt (x:int) (L:list int) : Prop :=
  Forall (fun y ⇒ y > x) L.

Definition list_of_le (x:int) (L:list int) : Prop :=
  Forall (fun y ⇒ y ≤ x) L.
```],
  "sorted_cons_gt": linked(37)[```coq
Lemma sorted_cons_gt : ∀ x L,
  list_of_gt x L →
  sorted L →
  sorted (x :: L).
Proof using.
  introv N M. destruct L as [|].
  { applys sorted_one. }
  { lets (Hv&_): Forall_cons_inv N. applys* sorted_cons. math. }
Qed.
```],
  "sorted_app_le": linked(38)[```coq
Lemma sorted_app_le : ∀ x L₁ L₂,
  list_of_le x L₁ →
  sorted L₁ →
  sorted (x :: L₂) →
  sorted (L₁ ++ x :: L₂).
Proof using.
  introv N M₁ M₂. induction M₁; rew_list in *. { auto. }
  { lets (Hv&_): Forall_cons_inv N. applys* sorted_cons. }
  { lets (_&N'): Forall_cons_inv N. applys* sorted_cons. }
Qed.

End SortedLists.
```],
  // 정수 값 배열의 형식화
  "vals_int": linked(39)[```coq
Definition vals_int (L:list int) : list val :=
  LibList.map val_int L.
```],
  "정수 값 배열의 형식화 1": [
`vals_int`에 대한 추론을 쉽게 하기 위해, 아래에 진술한 재작성 규칙들을 택틱 `rew_list`와 `rew_listx`에 추가합니다. 이 택틱들은 Rocq의 `autorewrite` 택틱을 이용해 정규화를 수행합니다. 이상적으로는 리스트에 관한 모든 재작성 규칙을 `rew_list`라는 택틱 하나로 처리하면 좋을 것입니다. 안타깝게도 `autorewrite`는 큰 재작성 규칙 데이터베이스를 다룰 때 곤란할 만큼 느립니다. 그래서 TLC 라이브러리는 2단 구성을 택합니다. 택틱 `rew_list`는 가장 자주 쓰이는 재작성 규칙만 다루고, 택틱 `rew_listx`는 더 느리지만 모든 재작성 규칙을 다룹니다.
],
  "vals_int_nil": linked(40)[```coq
Lemma vals_int_nil :
  vals_int nil = nil.
Proof using. intros. unfold vals_int. rew_listx*. Qed.

Lemma vals_int_cons : ∀ x L,
  vals_int (x :: L) = val_int x :: vals_int L.
Proof using. intros. unfold vals_int. rew_listx*. Qed.

Lemma vals_int_app : ∀ L₁ L₂,
  vals_int (L₁ ++ L₂) = vals_int L₁ ++ vals_int L₂.
Proof using. intros. unfold vals_int. rew_listx*. Qed.

Lemma vals_int_last : ∀ x L,
  vals_int (L & x) = vals_int L & val_int x.
Proof using. intros. unfold vals_int. rew_listx*. Qed.

Lemma length_vals_int : ∀ L,
  length (vals_int L) = length L.
Proof using. intros. unfold vals_int. rew_listx*. Qed.

#[export] Hint Rewrite vals_int_nil vals_int_cons vals_int_app
    vals_int_last length_vals_int : rew_list.
#[export] Hint Rewrite vals_int_nil vals_int_cons vals_int_app
    vals_int_last length_vals_int : rew_listx.
```],
  // Quicksort의 함수적 정확성
  "triple_pivot": linked(41)[```coq
Parameter triple_pivot : ∀ n p i L,
  n = length L →
  n ≥ 1 →
  triple (val_pivot p i n)
    (hseg (vals_int L) p i)
    (fun r ⇒ \∃ j, \[r = val_int j] \*
              \∃ x L' L₁ L₂, hseg (vals_int L') p i \* \[
                  permut L L'
               ∧ L' = L₁ ++ x :: L₂
               ∧ j - i = length L₁
               ∧ list_of_le x L₁
               ∧ list_of_gt x L₂ ]).
```],
  "연습문제 triple_quicksort": body => [
==== 연습문제: 별 5개, 표준, 선택 (triple\_quicksort) <slf-Arrays-lab441>

#body
],
  "triple_quicksort": linked(42)[```coq
Lemma triple_quicksort : ∀ p i n L,
  n = length L →
  i ≥ 0 →
  triple (val_quicksort p i n)
    (hseg (vals_int L) p i)
    (fun _ ⇒ \∃ L', \[permut L L' ∧ sorted L']
                          \* hseg (vals_int L') p i).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "val_quicksort_full": linked(43)[```coq
Definition val_quicksort_full : val :=
  <{ fun 'p ⇒
       let 'n = val_array_length 'p in
       val_quicksort 'p 0 'n }>.
```],
  "harray_eq": linked(44)[```coq
Parameter harray_eq : ∀ p L,
  harray L p = \∃ n, \[n = length L] \* hheader n p \* hseg L p 0.
```],
  "연습문제 triple_quicksort_full": body => [
==== 연습문제: 별 2개, 표준, 선택 (triple\_quicksort\_full) <slf-Arrays-lab442>

#body
],
  "triple_quicksort_full": linked(45)[```coq
Lemma triple_quicksort_full : ∀ p L,
  triple (val_quicksort_full p)
    (harray (vals_int L) p)
    (fun _ ⇒ \∃ L', \[permut L L' ∧ sorted L']
              \* harray (vals_int L') p).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "Quicksort의 함수적 정확성 1": linked(46)[```coq
End QuickSort.
```],
  // hheader와 hcell의 실현
  "hheader와 hcell의 실현 1": linked(47)[```coq
Module Realization.
```],
  "hheader와 hcell의 실현 2": linked(48)[```coq
Definition hheader (n:int) (p:loc) : hprop :=
  p ~~> (val_int n).
```],
  "hheader와 hcell의 실현 3": [
Rocq의 `fold` 연산은 사용자가 기대하는 대로 적용되는 일이 드물기 때문에, `hheader`의 정의를 등식으로 다시 쓴 보조정리를 진술합니다. 이 보조정리를 써서 `rewrite`를 수행하면 방향에 따라 `unfold` 연산이나 `fold` 연산에 해당하는 효과를 얻습니다. 더 일반적으로, 모든 표현 술어에 대해 그 정의를 등식으로 다시 써 두기를 강력히 권장합니다.
],
  "hheader_eq": linked(49)[```coq
Lemma hheader_eq : ∀ p n,
  (hheader n p) = (p ~~> (val_int n)).
Proof using. auto. Qed.
```],
  "hheader와 hcell의 실현 4": linked(50)[```coq
Definition hcell (v:val) (p:loc) (i:int) : hprop :=
  ((p + 1 + abs i)%nat ~~> v) \* \[i ≥ 0].
```],
  "hcell_eq": linked(51)[```coq
Lemma hcell_eq : ∀ v p i,
  (hcell v p i) = ((p + 1 + abs i)%nat ~~> v) \* \[i ≥ 0].
Proof using. auto. Qed.
```],
  "hcell_nonneg": linked(52)[```coq
Lemma hcell_nonneg : ∀ v p i,
  hcell v p i ==> hcell v p i \* \[i ≥ 0].
Proof using. unfold hcell. xsimpl*. Qed.
```],
  // hseg와 harray의 실현
  "hseg와 harray의 실현 1": linked(53)[```coq
Fixpoint hseg (L:list val) (p:loc) (j:int) : hprop :=
  match L with
  | nil ⇒ \[]
  | x::L' ⇒ (hcell x p j) \* (hseg L' p (j+1))
  end.
```],
  "hseg와 harray의 실현 2": linked(54)[```coq
Definition harray (L:list val) (p:loc) : hprop :=
  hheader (length L) p \* hseg L p 0.
```],
  "hseg와 harray의 실현 3": linked(55)[```coq
Lemma harray_eq : ∀ p L,
  harray L p = \∃ n, \[n = length L] \* hheader n p \* hseg L p 0.
Proof using. unfold harray. xsimpl*. { intros; subst*. } Qed.
```],
  "hseg와 harray의 실현 4": [
`hseg` `L` `p` `j`에 관한 성질을 증명하다 보면 `hseg` `L` `p` `j₁`과 `hseg` `L` `p` `j₂`가 서로 맞지 않는 상황을 자주 만나는데, 이때 `j₁`과 `j₂`는 같다고 증명할 수는 있지만 단일화되지는 않습니다. 증명을 어지럽히지 않으려면 다음 보조정리와 그에 연관된 힌트가 아주 유용합니다.
],
  "hseg_start_eq": linked(56)[```coq
Lemma hseg_start_eq : ∀ L p j₁ j₂,
  j₁ = j₂ →
  hseg L p j₁ ==> hseg L p j₂.
Proof using. intros. subst*. Qed.

#[local] Hint Extern 1 (hseg ?L ?p ?j₁ ==> hseg ?L ?p ?j₂) ⇒
  apply hseg_start_eq; math.
```],
  "hseg와 harray의 실현 5": linked(57)[```coq
Lemma hseg_nil : ∀ p j,
  hseg nil p j = \[].
Proof using. auto. Qed.

Lemma hseg_one : ∀ v p j,
  hseg (v::nil) p j = hcell v p j.
Proof using. intros. simpl. xsimpl*. Qed.

Lemma hseg_cons : ∀ v p j L,
  hseg (v::L) p j = hcell v p j \* hseg L p (j+1).
Proof using. intros. simpl. xsimpl*. Qed.
```],
  "연습문제 hseg_app": body => [
==== 연습문제: 별 3개, 표준, 특히 유용 (hseg\_app) <slf-Arrays-lab445>

#body
],
  "hseg와 harray의 실현 6": linked(58)[```coq
Lemma hseg_app : ∀ L₁ L₂ p j,
    hseg (L₁ ++ L₂) p j
  = hseg L₁ p j \* hseg L₂ p (j + length L₁).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  // 배열 세그먼트에 대한 초점 보조정리
  "harray_focus_read'": linked(59)[```coq
Parameter harray_focus_read' : ∀ i L p,
  0 ≤ i < length L →
      harray L p
  ==> let v := LibList.nth (abs i) L in
      (hcell v p i) \* (hcell v p i \−∗ harray L p).
```],
  "harray_focus'": linked(60)[```coq
Parameter harray_focus' : ∀ i L p,
  0 ≤ i < length L →
      harray L p
  ==> let v := LibList.nth (abs i) L in
         (hcell v p i)
      \* (\∀ w, hcell w p i \−∗ harray (LibList.update (abs i) w L) p).
```],
  "연습문제 hseg_focus": body => [
==== 연습문제: 별 4개, 표준, 특히 유용 (hseg\_focus) <slf-Arrays-lab447>

#body
],
  "배열 세그먼트에 대한 초점 보조정리 1": [
배열 _세그먼트_에 대한 다음 초점 보조정리를 증명하세요. 힌트: 귀납법에 의한 증명도 가능하지만, `LibList.list_middle_inv`, `LibList.nth_middle`, `LibList.update_middle`을 활용하면 더 간단하게 증명할 수 있습니다. 또한 보조정리 `Inhab_val`이 `Inhab` `val`을 증명한다는 것을 떠올려 봅시다.
],
  "hseg_focus_relative": linked(61)[```coq
Lemma hseg_focus_relative : ∀ (k:nat) L p j,
  0 ≤ k < length L →
      hseg L p j
  ==> let v := LibList.nth k L in
         hcell v p (j+k)
      \* (\∀ w, hcell w p (j+k) \−∗ hseg (LibList.update k w L) p j).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "배열 세그먼트에 대한 초점 보조정리 2": linked(62)[```coq
Arguments hseg_focus_relative : clear implicits.
```],
  "hseg_focus": linked(63)[```coq
Lemma hseg_focus : ∀ i L p j,
  0 ≤ i-j < length L →
      hseg L p j
  ==> let v := LibList.nth (abs (i-j)) L in
         hcell v p i
      \* (\∀ w, hcell w p i \−∗ hseg (LibList.update (abs (i-j)) w L) p j).
Proof using.
  introv Hk. xchange (hseg_focus_relative (abs (i-j))). { math. }
  math_rewrite (j + abs (i - j) = i). xsimpl.
Qed.

Arguments hseg_focus : clear implicits.
```],
  "harray_focus": linked(64)[```coq
Lemma harray_focus : ∀ i L p,
  0 ≤ i < length L →
      harray L p
  ==> let v := LibList.nth (abs i) L in
         hcell v p i
      \* (\∀ w, hcell w p i \−∗ harray (LibList.update (abs i) w L) p).
Proof using.
  introv Hi. unfold harray. xchange (hseg_focus i). { math. }
  math_rewrite (i - 0 = i). xsimpl. intros w.
  xchange (hforall_specialize w). xsimpl.
  rewrite* LibList.length_update.
Qed.

Arguments harray_focus : clear implicits.
```],
  "연습문제 harray_focus_read": body => [
==== 연습문제: 별 3개, 표준, 선택 (harray\_focus\_read) <slf-Arrays-lab448>

#body
],
  "harray_focus_read": linked(65)[```coq
Lemma harray_focus_read : ∀ i L p,
  0 ≤ i < length L →
      harray L p
  ==> let v := LibList.nth (abs i) L in
      hcell v p i \* (hcell v p i \−∗ harray L p).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "배열 세그먼트에 대한 초점 보조정리 3": linked(66)[```coq
Arguments harray_focus_read : clear implicits.
```],
  // 선택 사항
  // 포인터 연산의 의미론
  "val_ptr_add": linked(67)[```coq
Parameter val_ptr_add : prim.
```],
  "eval_ptr_add": linked(68)[```coq
Parameter eval_ptr_add : ∀ p n s Q,
  p + n ≥ 0 →
  Q (val_loc (abs (p + n))) s →
  eval s (val_ptr_add (val_loc p) (val_int n)) Q.

Lemma triple_ptr_add : ∀ (p:loc) (n:int),
  p + n ≥ 0 →
  triple (val_ptr_add p n)
    \[]
    (fun r ⇒ \[r = val_loc (abs (p + n))]).
Proof using.
  introv R Hs. applys* eval_ptr_add. lets ->: hempty_inv Hs.
  applys hpure_intro. auto.
Qed.
```],
  "포인터 연산의 의미론 1": [
TLC 라이브러리가 제공하는 `math` 택틱이 `val_ptr_add` 호출에 쓰이는 `p+n` 형태의 식을 포함한 목표에서 잘 동작하게 하려면 약간의 조정이 필요합니다. `math` 택틱의 훅 하나를 인스턴스화하여, 이 택틱이 `loc`을 투명한 타입으로 취급하도록 등록합니다.
],
  "is_additional_arith_type": linked(69)[```coq
Ltac is_additional_arith_type T ::=
  match T with
  | loc ⇒ constr:(true)
  end.
```],
  "triple_ptr_add_nonneg": linked(70)[```coq
Lemma triple_ptr_add_nonneg : ∀ (p:loc) (n:int),
  n ≥ 0 →
  triple (val_ptr_add p n)
    \[]
    (fun r ⇒ \[r = val_loc (p + abs n)%nat]).
Proof using.
  introv Hn. applys triple_conseq triple_ptr_add.
  { math. } { xsimpl. } { xsimpl. intros ? →. fequal. math. }
Qed.

#[export]Hint Resolve triple_ptr_add_nonneg : triple.
```],
  // 저수준 블록 할당의 의미론
  "val_alloc": linked(71)[```coq
Parameter val_alloc : val.

Parameter eval_alloc : ∀ n sa Q,
  n ≥ 0 →
  (∀ p sb,
    sb = Fmap.conseq (LibList.make (abs n) val_uninit) p →
    p ≠ null →
    Fmap.disjoint sa sb →
    Q (val_loc p) (sb \u sa)) →
  eval sa (val_alloc (val_int n)) Q.
```],
  "hrange": linked(72)[```coq
Fixpoint hrange (L:list val) (p:loc) : hprop :=
  match L with
  | nil ⇒ \[]
  | x::L' ⇒ (p ~~> x) \* (hrange L' (p+1)%nat)
  end.

Lemma hrange_intro : ∀ L p,
  (hrange L p) (Fmap.conseq L p).
Proof using.
  intros L. induction L as [|L']; intros; rew_listx.
  { applys hempty_intro. }
  { simpl. applys hstar_intro.
    { applys* hsingle_intro. }
    { applys IHL. }
    { applys Fmap.disjoint_single_conseq. left. math. } }
Qed.
```],
  "triple_alloc": linked(73)[```coq
Lemma triple_alloc : ∀ n,
  n ≥ 0 →
  triple (val_alloc n)
    \[]
    (funloc p ⇒ hrange (LibList.make (abs n) val_uninit) p \* \[p ≠ null]).
Proof using.
  introv Hn Hsa. applys* eval_alloc. intros p sb Esb Hp D.
  lets ->: hempty_inv Hsa. applys hexists_intro p.
  rewrite hstar_hpure_l. split*. rewrite Fmap.union_empty_r.
  rewrite hstar_hpure_r. split*. subst sb. applys* hrange_intro.
Qed.

#[export]Hint Resolve triple_alloc : triple.
```],
  // 배열의 저수준 구현
  "배열의 저수준 구현 1": linked(74)[```coq
Import NotationForVariables.
```],
  "배열의 저수준 구현 2": linked(75)[```coq
Definition val_array_length : val :=
  <{ fun 'p ⇒ val_get 'p }>.
```],
  "배열의 저수준 구현 3": linked(76)[```coq
Definition val_array_get : val :=
  <{ fun 'p 'i ⇒
       let 'p₁ = val_ptr_add 'p 1 in
       let 'q = val_ptr_add 'p₁ 'i in
       val_get 'q }>.
```],
  "배열의 저수준 구현 4": linked(77)[```coq
Definition val_array_set : val :=
  <{ fun 'p 'i 'v ⇒
       let 'p₁ = val_ptr_add 'p 1 in
       let 'q = val_ptr_add 'p₁ 'i in
       val_set 'q 'v }>.
```],
  "val_array_fill": linked(78)[```coq
Definition val_array_fill : val :=
  <{ fix 'f 'p 'i 'n 'v ⇒
       let 'b = 'n > 0 in
       if 'b then
         val_array_set 'p 'i 'v;
         let 'm = 'n - 1 in
         let 'j = 'i + 1 in
         'f 'p 'j 'm 'v
       end }>.
```],
  "배열의 저수준 구현 5": linked(79)[```coq
Definition val_array_make : val :=
  <{ fun 'n 'v ⇒
       let 'm = 'n + 1 in
       let 'p = val_alloc 'm in
       val_set 'p 'n;
       val_array_fill 'p 0 'n 'v;
       'p }>.
```],
  // 배열에 대한 저수준 연산의 검증
  "배열에 대한 저수준 연산의 검증 1": [
이제 앞에서 소개한 `length`, `get`, `set`, `make`의 구현이 이 장 앞부분에서 공리로 둔 명세를 실제로 만족함을 증명할 수 있습니다. 이 증명들을 위해서는 `hheader`의 정의를 투명하게 설정해야 합니다.
],
  "배열에 대한 저수준 연산의 검증 2": linked(80)[```coq
Global Transparent hheader.
```],
  "배열에 대한 저수준 연산의 검증 3": [
또한 `val_ptr_add`와 `val_alloc` 호출에서 생기는 산술 사전 조건을 자동으로 처리하도록 `xapp`을 위한 힌트를 추가합니다.
],
  "배열에 대한 저수준 연산의 검증 4": ```coq
#[local] Hint Extern 1 (_ ≥ _) ⇒ math : triple.
```,
  "배열에 대한 저수준 연산의 검증 5": [
더 나아가 Rocq 택틱 뒤에 붙는 "\*" 접미사의 동작을 바꾸어, 이 기호가 `eauto`를 호출하는 대신 `eauto` `with` `maths`를 호출하도록 합니다.
],
  "auto_star": ```coq
Local Ltac auto_star ::= eauto with maths.
```,
  "triple_array_set_hcell": linked(81)[```coq
Lemma triple_array_length_hheader : ∀ n p,
  triple (val_array_length p)
    (hheader n p)
    (fun r ⇒ \[r = n] \* hheader n p).
Proof using. xwp. unfold hheader. xapp. xsimpl*. Qed.

Lemma triple_array_get_hcell : ∀ v p i,
  triple (val_array_get p i)
    (hcell v p i)
    (fun r ⇒ \[r = v] \* hcell v p i).
Proof using.
  xwp. unfold hcell. xpull. intros Hi. xapp. xapp. xapp. xsimpl*.
Qed.

Lemma triple_array_set_hcell : ∀ p i v w,
  triple (val_array_set p i v)
    (hcell w p i)
    (fun _ ⇒ hcell v p i).
Proof using.
  xwp. unfold hcell. xpull. intros Hi. xapp. xapp. xapp. xsimpl*.
Qed.
```],
  "triple_array_get_hseg": linked(82)[```coq
Lemma triple_array_get_hseg : ∀ L p i j,
  0 ≤ i - j < length L →
  triple (val_array_get p i)
    (hseg L p j)
    (fun r ⇒ \[r = LibList.nth (abs (i-j)) L] \* hseg L p j).
Proof using.
  introv M. xtriple. xchange* (hseg_focus i).
  xapp triple_array_get_hcell.
  xchange (hforall_specialize (nth (abs (i - j)) L)).
  rewrite* update_nth_same. { xsimpl*. }
Qed.

Lemma triple_array_set_hseg : ∀ L p i j v,
  0 ≤ i - j < length L →
  triple (val_array_set p i v)
    (hseg L p j)
    (fun _ ⇒ hseg (LibList.update (abs (i-j)) v L) p j).
Proof using.
  introv M. xtriple. xchange* (hseg_focus i).
  xapp triple_array_set_hcell. xchange (hforall_specialize v).
Qed.

Lemma hseg_eq_hrange : ∀ L p,
  hseg L p 0 = hrange L (p+1)%nat.
Proof using.
  asserts M: (∀ L (k:nat) p, hseg L p k = hrange L (p+1+k)%nat).
  { intros L. induction L; intros; simpl.
    { auto. }
    { math_rewrite (p + 1 + k + 1 = p + 1 + (k + 1))%nat.
      rewrite <- IHL. unfold hcell. xsimpl.
      { intros _. applys himpl_of_eq; fequals_rec; math. }
      { math. }
      { applys himpl_of_eq; fequals_rec; math. } } }
  intros. rewrite (M L 0%nat). fequals. math.
Qed.

Lemma triple_array_fill : ∀ n L p i v,
  n = length L →
  triple (val_array_fill p i n v)
    (hseg L p i)
    (fun _ ⇒ hseg (LibList.make (abs n) v) p i).
Proof using.
  intros n. induction_wf IH: (downto 0) n.
  introv Hn. xwp. xapp. xif; intros C.
  { xapp triple_array_set_hseg. { math. }
    math_rewrite (abs (i - i) = 0%nat).
   destruct L as [|x L']; rew_list in *. { false. math. }
   rew_listx. xchange hseg_cons. xapp. xapp.
    xapp; try math. xchange <- hseg_cons.
    rewrites* (>> LibList.make_pos (abs n) v).
    math_rewrite* (abs (n-1) = abs n - 1)%nat. }
  { xval. math_rewrite (n = 0) in *.
    destruct L; rew_listx in *; tryfalse. auto. }
Qed.

Lemma triple_array_make_hseg : ∀ n v,
  n ≥ 0 →
  triple (val_array_make n v)
    \[]
    (funloc p ⇒ hheader (abs n) p \* hseg (LibList.make (abs n) v) p 0).
Proof using.
  introv Hn. xwp. xapp. xapp. intros q Hq.
  math_rewrite (abs (n+1) = S (abs n)). rew_listx. simpl.
  xapp. xchange* <- (hheader_eq q). xchange <- hseg_eq_hrange.
  xapp triple_array_fill. rew_listx*. xval. xsimpl*.
  applys himpl_of_eq; fequals_rec; math.
Qed.
```],
  "배열에 대한 저수준 연산의 검증 6": linked(83)[```coq
Lemma triple_array_get : ∀ L p i,
  0 ≤ i < length L →
  triple (val_array_get p i)
    (harray L p)
    (fun r ⇒ \[r = LibList.nth (abs i) L] \* harray L p).
Proof using.
  introv M. xtriple. unfold harray. xapp triple_array_get_hseg. { math. }
  math_rewrite (i - 0 = i). xsimpl*.
Qed.

Lemma triple_array_set : ∀ L p i v,
  0 ≤ i < length L →
  triple (val_array_set p i v)
    (harray L p)
    (fun _ ⇒ harray (LibList.update (abs i) v L) p).
Proof using.
  introv M. xtriple. unfold harray. xapp triple_array_set_hseg. { math. }
  math_rewrite (i - 0 = i). rew_listx. xsimpl*.
Qed.

Lemma triple_array_length : ∀ L p,
  triple (val_array_length p)
    (harray L p)
    (fun r ⇒ \[r = length L] \* harray L p).
Proof using.
  intros. xtriple. unfold harray. xapp triple_array_length_hheader. xsimpl*.
Qed.

Lemma triple_array_make : ∀ n v,
  n ≥ 0 →
  triple (val_array_make n v)
    \[]
    (funloc p ⇒ harray (LibList.make (abs n) v) p).
Proof using.
  intros. xtriple. unfold harray. xapp triple_array_make_hseg. { math. }
  rew_listx. xsimpl*.
Qed.

End Realization.
```],
  // 부록
  // pivot 함수의 검증
  "pivot 함수의 검증 1": linked(84)[```coq
Module Pivot.
Import QuickSort.
Local Ltac auto_star ::= eauto with maths.
```],
  "val_array_swap": linked(85)[```coq
Definition val_array_swap : val :=
  <{ fun 'p 'j₁ 'j₂ ⇒
      let 'x₁ = val_array_get 'p 'j₁ in
      let 'x₂ = val_array_get 'p 'j₂ in
      val_array_set 'p 'j₁ 'x₂;
      val_array_set 'p 'j₂ 'x₁ }>.

Definition val_pivot : val :=
  <{ fix 'f 'p 'i 'n ⇒
       let 'b = 'n < 2 in
       if 'b then
         'i
       else
         let 'x = val_array_get 'p 'i in
         let 'j = 'i + 1 in
         let 'y = val_array_get 'p 'j in
         let 'm = 'n - 1 in
         let 'c = 'y ≤ 'x in
         if 'c then
           val_array_swap 'p 'i 'j;
           'f 'p 'j 'm
         else
           let 'k = 'i + 'm in
           val_array_swap 'p 'j 'k;
           'f 'p 'i 'm }>.
```],
  "triple_array_get_hseg_vals_int": linked(86)[```coq
Lemma triple_array_get_hseg_vals_int : ∀ (L:list int) p i j,
  0 ≤ i - j < length L →
  triple (val_array_get p i)
    (hseg (vals_int L) p j)
    (fun r ⇒ \[r = LibList.nth (abs (i-j)) L] \* hseg (vals_int L) p j).
Proof using.
  introv M. xtriple. xapp triple_array_get_hseg. { rew_list. math. }
  xsimpl. unfolds vals_int. rewrite nth_map. fequals. math.
Qed.
```],
  "triple_array_swap_seg": linked(87)[```coq
Lemma triple_array_swap_seg : ∀ p i j₁ j₂ (L:list val),
  0 ≤ j₁-i < length L →
  0 ≤ j₂-i < length L →
  triple (val_array_swap p j₁ j₂)
    (hseg L p i)
    (fun _ ⇒
      hseg (LibList.update (abs (j₂-i)) (LibList.nth (abs (j₁-i)) L)
           (LibList.update (abs (j₁-i)) (LibList.nth (abs (j₂-i)) L) L)) p i).
Proof using.
  introv Hj₁ Hj₂. xwp.
  xapp triple_array_get_hseg. { math. }
  xapp triple_array_get_hseg. { math. }
  xapp triple_array_set_hseg. { math. }
  xapp triple_array_set_hseg. { rew_listx. math. } xsimpl.
Qed.
```],
  "triple_array_swap_seg_lists": linked(88)[```coq
Lemma triple_array_swap_seg_lists : ∀ L₁ L₂ L₃ x y p i j₁ j₂,
  j₁ = i + length L₁ →
  j₂ = i + length L₁ + 1 + length L₂ →
  triple (val_array_swap p j₁ j₂)
    (hseg (L₁ ++ x :: L₂ ++ y :: L₃) p i)
    (fun _ ⇒ hseg (L₁ ++ y :: L₂ ++ x :: L₃) p i).
Proof using.
  hint Inhab_val. introv H₁ H₂. xapp triple_array_swap_seg; rew_list*.
  applys himpl_of_eq. fequal.
  math_rewrite (abs (j₁ - i) = length L₁).
  math_rewrite (abs (j₂ - i) = (length L₁ + 1 + length L₂)%nat).
  rewrite nth_middle; [|rew_list*].
  asserts_rewrite (L₁ ++ x :: L₂ ++ y :: L₃ = (L₁ ++ x :: L₂) ++ y :: L₃).
  { rew_list*. }
  rewrite nth_middle; [|rew_list*]. rew_list.
  rewrite* update_middle.
  asserts_rewrite (L₁ & y ++ L₂ ++ y :: L₃ = (L₁ & y ++ L₂) ++ y :: L₃).
  { rew_list*. }
  rewrite* update_middle; rew_list*.
Qed.
```],
  "triple_array_swap_seg_self": linked(89)[```coq
Lemma triple_array_swap_seg_self : ∀ L p i j₁ j₂,
  0 ≤ j₁ - i < length L →
  j₂ = j₁ →
  triple (val_array_swap p j₁ j₂)
    (hseg L p i)
    (fun _ ⇒ hseg L p i).
Proof using.
  introv H₁ →. xapp* triple_array_swap_seg.
  do 2 rewrite* LibList.update_nth_same.
Qed.
```],
  "triple_pivot'": linked(90)[```coq
Lemma triple_pivot' : ∀ n p i L,
  n = length L →
  n ≥ 1 →
  triple (val_pivot p i n)
    (hseg (vals_int L) p i)
    (fun r ⇒ \∃ j, \[r = val_int j] \*
              \∃ x L' L₁ L₂, hseg (vals_int L') p i \* \[
                  permut L L'
               ∧ x = LibList.nth 0%nat L
               ∧ L' = L₁ ++ x :: L₂
               ∧ j - i = length L₁
               ∧ list_of_le x L₁
               ∧ list_of_gt x L₂ ]).
Proof using.
  intros n. induction_wf IH: (downto 0) n; introv HL Hn. xwp.
  xapp. xif; intros C.
  { xval. xsimpl (>> i (LibList.nth 0%nat L) L (@nil int) (@nil int)).
    { auto. }
    { destruct L as [|x [|]]; rew_list in *; try (false; math). splits.
      { applys permut_refl. }
      { rew_listx*. }
      { rew_listx*. }
      { math. }
      { applys Forall_nil. }
      { applys Forall_nil. } } }
  { xapp* triple_array_get_hseg_vals_int.
    xapp. xapp* triple_array_get_hseg_vals_int.
    xapp. xapp.
    math_rewrite (abs (i - i) = 0%nat).
    math_rewrite (abs (i + 1 - i) = 1%nat).
    lets* (x&L'&->): length_pos_inv_cons L. rew_list in *.
    lets* (y&L''&->): length_pos_inv_cons L'. rew_listx.
    xif; intros C'.
    { xapp (>> triple_array_swap_seg_lists
             (@nil val) (@nil val) (vals_int L'')); rew_list*.
      xchange hseg_cons. rew_list in *. xapp (>> IH (x::L'')); rew_list*.
      intros j' x' L' L₁' L₂' (HP&Hx&HE&Hji&Hle&Hgt). rew_listx in Hx. subst x'.
      xchange <- hseg_cons. xsimpl* (>> j' x (y::L') (y::L₁') L₂'). splits.
      { subst L'. applys permut_trans. applys permut_swap_first_two.
        applys* permut_cons. }
      { subst L'. rew_list*. }
      { subst L'. rew_list*. }
      { rew_list*. }
      { applys* Forall_cons. }
      { auto. } }
    { xapp. tests Cend: (L'' = nil).
      { rew_listx in *. xapp triple_array_swap_seg_self; rew_list*.
        change (val_int x::val_int y::nil) with ((val_int x::nil) & val_int y).
        xchange hseg_last. xapp (>> IH (x::nil)); rew_list*.
        intros j' L' x' L₁' L₂' (HP&Hx&HE&Hji&Hle&Hgt).
        lets HEQ: permut_length HP. subst L'. subst x'. rew_list in *.
        asserts ->: (L₁' = nil). applys* length_zero_inv.
        asserts ->: (L₂' = nil). applys* length_zero_inv.
        xchange hseg_last_r. { rew_listx. math. } rew_listx.
        xsimpl* (>> j' x (x::y::nil) (@nil int) (y::nil)); rew_listx. splits*.
        { applys permut_refl. }
        { applys* Forall_cons. } }
      { lets* (z&L'''&->): list_neq_nil_inv_last L''. rew_listx in *.
         xapp (>> triple_array_swap_seg_lists (val_int x :: nil)
          (vals_int L''') (@nil val) y z); rew_list*.
         replace (val_int x :: val_int z :: vals_int L''' & val_int y)
           with ((val_int x :: val_int z :: vals_int L''') & val_int y);
           [|rew_list*].
         xchange hseg_last.
         xapp (>> IH (x::z::L''')); rew_list*.
         intros j' x' L' L₁' L₂' (HP&Hx&HE&Hji&Hle&Hgt).
         lets HEQ: permut_length HP. rew_listx in *. subst x'.
         xchange hseg_last_r. { rew_list*. }
         xsimpl* (>> j' x (L₁' ++ x :: L₂' & y) L₁' (L₂'&y)). splits*.
         { subst L'. applys permut_trans. applys permut_swap_first_two.
           applys permut_trans. applys permut_swap_first_last.
           asserts_rewrite (L₁' ++ x :: L₂' & y = (L₁' ++ x :: L₂') & y).
           { rew_list*. }
           applys permut_last. applys permut_trans HP. applys permut_cons.
           applys permut_sym. applys permut_swap_first_last. }
         { subst L'. applys* Forall_last. }
         { subst L'. rew_listx*. } } } }
Qed.
```],
  "pivot 함수의 검증 2": linked(91)[```coq
End Pivot.

(* 2026-08-24 10:09 *)
```],
)

#arrays(..side(ids, parts))

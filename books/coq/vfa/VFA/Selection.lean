import VersoManual
import SFVerso
import VFA.Selection.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Selection: 선택 정렬" =>
%%%
tag := "Selection"
file := "Selection"
number := false
%%%

선택 정렬이 기억나지 않거나 오랫동안 보지 못했다면 위키백과나 아무 표준 교재나 찾아 보세요. 몇 가지 추천 자료가 {ref "Sort"}[Sort]에 있습니다.

{ref "Sort"}[Sort]에서 세운 정렬 알고리즘의 명세는 선택 정렬을 검증하는 데에도 쓸 수 있습니다. 선택 정렬 프로그램 자체도 흥미로운데, Coq로 이 프로그램을 작성하다 보면 함수가 종료한다는 것을 Coq에게 납득시키는 새로운 기법을 살펴보게 되기 때문입니다.

효율에 관해 몇 가지 짚어 둘 점이 있습니다.

* 선택 정렬은 삽입 정렬처럼 이차 시간에 실행됩니다. 하지만 선택 정렬은 보통 삽입 정렬보다 비교를 훨씬 많이 하므로, 작은 입력을 정렬할 때는 대개 삽입 정렬이 더 낫습니다. 원소를 맞바꾸는 비용이 비교하는 비용보다 엄청나게 크다면 선택 정렬이 삽입 정렬을 이길 수도 있지만, 함수형 리스트에는 해당하지 않는 이야기입니다.

* 정말로 절대 쓰지 말아야 할 것은 버블 정렬입니다. "버블 정렬은 잘못된 선택일 겁니다." 이건 누구나 알아야 합니다! 이에 대한 결정적인 발언은 이 영상에서 확인하세요: [https://www.youtube.com/watch?v=k4RRi\_ntQc8&t=34](https://www.youtube.com/watch?v=k4RRi_ntQc8&t=34)

# 선택 정렬 프로그램
%%%
tag := "Selection-lab72"
file := "The-Selection-Sort-Program"
number := false
%%%

리스트에 대한 선택 정렬은 삽입 정렬보다 Coq로 작성하기가 더 까다롭습니다. 먼저 가장 작은 원소를 골라내는 보조 함수를 작성합니다.

```coq (links := 1)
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
```

선택 정렬은 가장 작은 원소를 거듭 뽑아내어 그 결과들로 리스트를 만들어야 합니다. 그런데 다음과 같이 정의하려고 하면 실패합니다.

```coq (links := 2)
Fail Fixpoint selsort (l : list nat) : list nat :=
  match l with
  | [] ⇒ []
  | x :: r ⇒ let (y, r') := select x r
            in y :: selsort r'
  end.
```

`selsort`는 Coq의 종료 요건을 만족하지 않기 때문에 Coq가 받아들이지 않습니다. 문제는 `selsort` 안의 재귀 호출이 _구조적으로 감소_하지 않는다는 점입니다. 호출 지점에서 넘기는 인자 `r'`에 대해, 그것이 원래 입력 `l`의 더 작은 부분이라는 것을 알 수 없습니다. 실제로 `select`는 그런 리스트를 반환하지 않을 수도 있습니다. 예를 들어 `select` `1` `[0;` `2]`는 `(0,` `[1;` `2])`인데, `[1;` `2]`는 `[0;` `2]`의 일부가 아닙니다.

이 문제를 고치는 방법은 여러 가지입니다. 그중 한 가지 프로그래밍 패턴은 _연료(fuel)_를 주는 것입니다. 연료란 재귀의 양을 제한하는 것 말고는 알고리즘에서 아무 쓸모가 없는 추가 인자입니다. 아래에서는 인자 `n`이 연료입니다. 이 값이 `0`에 이르면 재귀가 종료합니다.

```coq (links := 3)
Fixpoint selsort (l : list nat) (n : nat) : list nat :=
  match l, n with
  | _, O ⇒ []  (* 연료가 바닥남 *)
  | [], _ ⇒ []
  | x :: r, S n' ⇒ let (y, r') := select x r
                  in y :: selsort r' n'
end.
```

연료가 바닥나면 잘못된 결과가 나옵니다.

```coq (links := 4)
Example out_of_fuel: selsort [3;1;4;1;5] 3 ≠ [1;1;3;4;5].
Proof.
  simpl. intro. discriminate.
Qed.
```

하지만 연료가 남는 것은 문제가 되지 않습니다.

```coq (links := 5)
Example extra_fuel: selsort [3;1;4;1;5] 10 = [1;1;3;4;5].
Proof.
  simpl. reflexivity.
Qed.
```

꼭 필요한 연료의 양은 입력 리스트의 길이입니다. 그래서 `selection_sort`를 다음과 같이 정의합니다.

```coq (links := 6)
Definition selection_sort (l : list nat) : list nat :=
  selsort l (length l).

Example sort_pi :
  selection_sort [3;1;4;1;5;9;2;6;5;3;5] = [1;1;2;3;3;4;5;5;5;6;9].
Proof.
  unfold selection_sort.
  simpl. reflexivity.
Qed.
```

# 정확성 증명
%%%
tag := "Selection-lab73"
file := "Proof-of-Correctness"
number := false
%%%

먼저 {ref "Sort"}[Sort]에 나온 올바른 정렬 알고리즘의 명세를 다시 적습니다. 정렬 알고리즘은 원소들을 재배열하여 전순서로 정렬된 리스트로 만들어야 합니다.

```coq (links := 7)
Inductive sorted: list nat → Prop :=
 | sorted_nil: sorted []
 | sorted_1: ∀ i, sorted [i]
 | sorted_cons: ∀ i j l, i ≤ j → sorted (j :: l) → sorted (i :: j :: l).

Hint Constructors sorted : core.

Definition is_a_sorting_algorithm (f: list nat → list nat) := ∀ al,
    Permutation al (f al) ∧ sorted (f al).
```

다음 연습문제들에서는 선택 정렬이 올바른 정렬 알고리즘임을 증명합니다. 증명한 보조정리들을 기록해 두면 나중에 그것들을 쓸 곳을 찾아내는 데 도움이 될 것입니다.

_Software Foundations_를 어떤 경로로 공부해 왔느냐에 따라 쌍을 다뤄 본 지 꽤 되었을 수도 있습니다. 쌍을 구성 요소로 분해할 때 `destruct`를 어떻게 쓰는지 간단히 상기해 봅시다. 뒤따르는 증명 중 상당수에서 비슷한 기법이 필요할 것입니다.

```coq (links := 8)
Example pairs_example : ∀ (a c x : nat) (b d l : list nat),
    (a, b) = (let (c, d) := select x l in (c, d)) →
    (a, b) = select x l.
Proof.
  intros. destruct (select x l) as [c' d'] eqn:E. auto.
Qed.
```

## 연습문제: 별 2개, 표준 (select\_perm)
%%%
tag := "Selection-lab74"
number := false
%%%

`select`가 입력의 순열을 반환함을 증명하세요. `l`에 대한 귀납법으로 진행하세요. {ref "Perm"}[Perm]의 끝부분에서 정의한 `inv` 택틱이 도움이 될 것입니다. `eauto` 택틱\]은 `perm_trans`에 쓸 인스턴스를 찾는 데 도움이 될 것입니다.

```coq (links := 9)
Lemma select_perm: ∀ x l y r,
    select x l = (y, r) → Permutation (x :: l) (y :: r).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 1개, 표준 (select\_rest\_length)
%%%
tag := "Selection-lab75"
number := false
%%%

`select`가 올바른 길이의 리스트를 반환함을 증명하세요. `select_perm`을 활용하면 귀납법 없이도 증명할 수 있습니다.

```coq (links := 10)
Lemma select_rest_length : ∀ x l y r,
    select x l = (y, r) → length l = length r.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 3개, 표준 (selsort\_perm)
%%%
tag := "Selection-lab76"
number := false
%%%

연료를 충분히 주면 `selsort`가 순열을 만들어 냄을 증명하세요. `n`에 대한 귀납법으로 진행하세요.

```coq (links := 11)
Lemma selsort_perm: ∀ n l,
    length l = n → Permutation l (selsort l n).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 1개, 표준 (selection\_sort\_perm)
%%%
tag := "Selection-lab77"
number := false
%%%

`selection_sort`가 순열을 만들어 냄을 증명하세요.

```coq (links := 12)
Lemma selection_sort_perm: ∀ l,
    Permutation l (selection_sort l).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 표준 (select\_fst\_leq)
%%%
tag := "Selection-lab78"
number := false
%%%

`select` `x` `_`의 첫 번째 성분이 `x`보다 크지 않음을 증명하세요. `al`에 대한 귀납법으로 진행하세요.

```coq (links := 13)
Lemma select_fst_leq: ∀ al bl x y,
    select x al = (y, bl) →
    y ≤ x.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

수와 리스트를 비교한다는 개념을 나타내기 위해 새로운 표기법을 도입합니다.

```coq (links := 14)
Definition le_all x xs := Forall (fun y ⇒ x ≤ y) xs.
Hint Unfold le_all : core.
Infix "<=*" := le_all (at level 70, no associativity).
```

## 연습문제: 별 1개, 표준 (le\_all\_\_le\_one)
%%%
tag := "Selection-lab79"
number := false
%%%

`y`가 `lst`의 어떤 원소보다도 크지 않고 `n`이 `lst`에 들어 있다면, `y`는 `n`보다 크지 않음을 증명하세요. 힌트: `Forall`과 `In`에 관한 라이브러리 정리를 쓰면 쉽게 증명할 수 있습니다.

```coq (links := 15)
Lemma le_all__le_one : ∀ lst y n,
    y <=* lst → In n lst → y ≤ n.
Proof. (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 표준 (select\_smallest)
%%%
tag := "Selection-lab80"
number := false
%%%

`select` `_` `_`의 첫 번째 성분이 두 번째 성분의 어떤 원소보다도 크지 않음을 증명하세요. `al`에 대한 귀납법으로 진행하세요.

```coq (links := 16)
Lemma select_smallest: ∀ al bl x y,
    select x al = (y, bl) →
    y <=* bl.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 표준 (select\_in)
%%%
tag := "Selection-lab81"
number := false
%%%

`select`가 반환하는 원소는 반드시 입력의 원소 중 하나임을 증명하세요. `al`에 대한 귀납법으로 진행하세요.

```coq (links := 17)
Lemma select_in : ∀ al bl x y,
    select x al = (y, bl) →
    In y (x :: al).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 3개, 표준 (cons\_of\_small\_maintains\_sort)
%%%
tag := "Selection-lab82"
number := false
%%%

선택 정렬로 정렬된 리스트의 맨 앞에 원소를 하나 덧붙여도, 그 원소가 충분히 작고 연료가 충분히 주어지기만 하면 정렬된 상태가 유지됨을 증명하세요. 귀납법은 필요하지 않습니다.

```coq (links := 18)
Lemma cons_of_small_maintains_sort: ∀ bl y n,
    n = length bl →
    y <=* bl →
    sorted (selsort bl n) →
    sorted (y :: selsort bl n).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 표준 (selsort\_sorted)
%%%
tag := "Selection-lab83"
number := false
%%%

연료를 충분히 주면 `selsort`가 정렬된 리스트를 만들어 냄을 증명하세요. `n`에 대한 귀납법으로 진행하세요. 이 증명에서는 앞에서 증명한 보조정리 몇 개를 활용하게 됩니다.

```coq (links := 19)
Lemma selsort_sorted : ∀ n al,
    length al = n → sorted (selsort al n).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 1개, 표준 (selection\_sort\_sorted)
%%%
tag := "Selection-lab84"
number := false
%%%

`selection_sort`가 정렬된 리스트를 만들어 냄을 증명하세요.

```coq (links := 20)
Lemma selection_sort_sorted : ∀ al,
    sorted (selection_sort al).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 1개, 표준 (selection\_sort\_is\_correct)
%%%
tag := "Selection-lab85"
number := false
%%%

정확성 증명을 마무리하세요!

```coq (links := 21)
Theorem selection_sort_is_correct :
  is_a_sorting_algorithm selection_sort.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

# 구조적 재귀가 아닌 재귀 함수
%%%
tag := "Selection-lab86"
file := "Recursive-Functions-That-are-Not-Structurally-Recursive"
number := false
%%%

앞에서는 연료를 써서, Coq가 종료한다고 받아들일 수 있는 구조적 재귀 버전의 `selsort`를 만들었습니다. 연료의 양은 호출할 때마다 줄어들어 결국 0에 이릅니다. 연료 인자가 구조적으로 감소하므로 Coq는 이 정의를 받아들였습니다. 하지만 그 때문에 `selsort`의 구현과 그에 관한 증명이 복잡해졌습니다.

Coq는 연료와 비슷한 아이디어를 구현하면서도 함수 정의가 구조적 재귀일 것을 요구하지 않는 `Function` 명령을 제공합니다. 그 대신 함수에 재귀 호출마다 감소하는 _척도(measure)_를 표기해 둡니다. 이런 표기를 쓰려면 라이브러리를 불러와야 합니다.

```coq (links := 22)
From Stdlib Require Import Recdef. (* 척도 기능에 필요함 *)
```

이제 `selsort`의 정의에 `measure` 표기를 덧붙여, 재귀 호출마다 `l`의 길이가 줄어든다는 것을 Coq에게 알려 줄 수 있습니다.

```coq (links := 23)
Function selsort' l {measure length l} :=
  match l with
  | [] ⇒ []
  | x :: r ⇒ let (y, r') := select x r
            in y :: selsort' r'
end.
```

`measure` 표기는 척도 함수와 인자 이름, 이렇게 두 개의 매개변수를 받습니다. 위에서는 함수가 `length`이고 인자가 `l`입니다. 이 함수는 그 인자에 적용했을 때 `nat`을 반환해야 합니다. 그러면 Coq는 `l`에 적용한 `length`가 모든 재귀 호출에서 실제로 감소한다는 것을 증명하라고 요구합니다.

```coq (links := 24)
Proof.
  intros l x r HL y r' Hsel.
  apply select_rest_length in Hsel. inv Hsel. simpl. lia.
Defined.
```

이 증명은 `Qed`가 아니라 `Defined`로 끝나야 합니다. 그래야 함수의 본문을 계산에 쓸 수 있습니다. 예를 들어 다음 단위 테스트는 성공하지만, `Defined`를 `Qed`로 바꾸면 어떻게 막히는지 직접 확인해 보세요.

```coq (links := 25)
Example selsort'_example : selsort' [3;1;4;1;5;9;2;6;5] = [1;1;2;3;4;5;5;6;9].
Proof. reflexivity. Qed.
```

`selsort'`의 정의는 `Function` 명령이 생성하는 보조 함수 `selsort'_terminate`를 써서 완성됩니다. 둘 다 증명에서 펼쳐 봐야 쓸모가 없습니다.

```coq
Print selsort'.
Print selsort'_terminate.
```

그 대신 `selsort'`에 대해 펼치기나 단순화를 하고 싶은 곳에서는 이제 `Function` 명령이 자동으로 정의해 준 `selsort'_equation`으로 재작성해야 합니다.

```coq (links := 26)
Check selsort'_equation.
```

## 연습문제: 별 1개, 표준 (selsort'\_perm)
%%%
tag := "Selection-lab87"
number := false
%%%

힌트: `selsort_perm`에서 쓴 것과 같은 전략을 따르세요. 저자들의 해답에서는 한 줄만 바뀌었습니다.

```coq (links := 27)
Lemma selsort'_perm : ∀ n l,
    length l = n → Permutation l (selsort' l).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 1개, 표준 (cons\_of\_small\_maintains\_sort')
%%%
tag := "Selection-lab88"
number := false
%%%

힌트: `cons_of_small_maintains_sort'`에서 쓴 것과 같은 전략을 따르세요. 저자들의 해답에서는 한 줄만 바뀌었습니다.

```coq (links := 28)
Lemma cons_of_small_maintains_sort': ∀ bl y,
    y <=* bl →
    sorted (selsort' bl) →
    sorted (y :: selsort' bl).
Proof. (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 1개, 표준 (selsort'\_sorted)
%%%
tag := "Selection-lab89"
number := false
%%%

힌트: `selsort_sorted`에서 쓴 것과 같은 전략을 따르세요. 저자들의 해답에서는 작은 변경 세 군데만 있었습니다.

```coq (links := 29)
Lemma selsort'_sorted : ∀ n al,
    length al = n → sorted (selsort' al).
Proof. (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 1개, 표준 (selsort'\_is\_correct)
%%%
tag := "Selection-lab90"
number := false
%%%

정확성 증명을 마무리하세요!

```coq (links := 30)
Theorem selsort'_is_correct :
  is_a_sorting_algorithm selsort'.
Proof. (* 여기를 채우세요 *) Admitted.
☐
```

# 다중집합을 이용한 선택 정렬 (선택 사항)
%%%
tag := "Selection-lab91"
file := "Selection-Sort-with-Multisets-Optional"
number := false
%%%

이 절은 {ref "Multiset"}[Multiset]에 의존합니다.

```coq (links := 31)
From VFA Require Import Multiset.
```

순열 대신 다중집합을 써서 `selection_sort`의 정확성을 증명해 봅시다. 이 연습문제들과 그 증명은 William Ma가 기여했습니다.

## 연습문제: 별 3개, 표준, 선택 (select\_contents)
%%%
tag := "Selection-lab92"
number := false
%%%

```coq (links := 32)
Lemma select_contents : ∀ al bl x y,
  select x al = (y, bl) →
  union (singleton x) (contents al) = union (singleton y) (contents bl).
Proof. (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 3개, 표준, 선택 (selection\_sort\_contents)
%%%
tag := "Selection-lab93"
number := false
%%%

```coq (links := 33)
Lemma selection_sort_contents : ∀ n l,
  length l = n →
  contents l = contents (selection_sort l).
Proof. (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 표준, 선택 (sorted\_iff\_sorted)
%%%
tag := "Selection-lab94"
number := false
%%%

```coq (links := 34)
Lemma sorted_iff_sorted : ∀ l, sorted l ↔ Sort.sorted l.
Proof. (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 1개, 표준, 선택 (selection\_sort\_correct')
%%%
tag := "Selection-lab95"
number := false
%%%

```coq (links := 35)
Theorem selection_sort_correct' :
  is_a_sorting_algorithm' selection_sort.
Proof. (* 여기를 채우세요 *) Admitted.
☐
```

```coq
(* 2026-08-24 09:43 *)
```

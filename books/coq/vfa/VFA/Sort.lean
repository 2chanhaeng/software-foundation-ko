import VersoManual
import SFVerso
import VFA.Sort.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Sort: 삽입 정렬" =>
%%%
tag := "Sort"
file := "Sort"
number := false
%%%

정렬은 여러 알고리즘(퀵 정렬, 병합 정렬, 힙 정렬 등)으로 평균 O(N log N) 시간에 할 수 있습니다. 하지만 입력이 작은 편이라면 삽입 정렬처럼 단순한 이차 시간 알고리즘이 실제로는 더 빠를 수도 있습니다. 구현하기도 확실히 더 쉽고, 검증하기도 더 쉽습니다.

삽입 정렬이 기억나지 않거나 본 지 오래되었다면 Wikipedia나 아무 표준 교재를 참고하세요. 예를 들면 다음과 같습니다.

* Sedgewick, Wayne의 _Algorithms, Fourth Edition_(Addison Wesley, 2011) 2.0절과 2.1절, 또는

* Cormen, Leiserson, Rivest의 _Introduction to Algorithms, 3rd Edition_(MIT Press, 2009) 2.1절.

# 삽입 정렬 프로그램
%%%
tag := "Sort-lab26"
file := "The-Insertion-Sort-Program"
number := false
%%%

삽입 정렬은 보통 배열을 다루는 명령형 프로그램으로 소개됩니다. 하지만 연결 리스트를 다루는 함수형 프로그램으로도 똑같이 잘 동작합니다.

```coq (links := 1)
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
```

Sedgewick/Wayne과 Cormen/Leiserson/Rivest가 언급하지 않는 점은, 배열과 맞바꾸기(swap)로 이루어진 정렬 모델이 세상에 유일한 모델은 아니라는 것입니다. 우리는 _함수형 프로그램_을 작성하고 있습니다. 여기서 수열은 (대개) 연결 리스트로 표현되며, 원소를 그 리스트에 파괴적으로 끼워 넣는 일은 _하지 않습니다_.

함수형 리스트에서 늘 그렇듯이, `sort`의 출력은 입력과 메모리를 공유할 수 있습니다. 예를 들어 봅시다.

```coq (links := 2)
Compute insert 7 [1; 3; 4; 8; 12; 14; 18].
(* = 1; 3; 4; 7; 8; 12; 14; 18 *)
```

이 리스트의 꼬리인 `12` `::` `14` `::` `18` `::` `[]` 부분은 `insert` 알고리즘에 의해 건드려지거나 다시 만들어지지 않습니다. 머리 `1` `::` `3` `::` `4` `::` `7` `::` `...`에는 `insert`가 새로 만든 노드가 들어 있습니다. 옛 리스트의 처음 세 노드인 `1` `::` `3` `::` `4` `::` `...` 부분은 다른 자료 구조가 여전히 가리키고 있지 않다면 가비지 컬렉션으로 회수될 가능성이 높습니다. 따라서 이 전형적인 경우에는 다음과 같습니다.

* 시간 비용 = 4X

* 공간 비용 = (4-3)Y = Y

여기서 X와 Y는 꼬리의 길이와 무관한 상수입니다. 값 Y는 리스트 노드 하나의 바이트 수로, 구현이 생성자 태그를 어떻게 처리하느냐에 따라 2~4워드입니다. (4-3)이라고 쓴 것은 리스트 노드 네 개가 새로 만들어지는 한편, 리스트 노드 세 개가 가비지 컬렉션 대상이 된다는 뜻입니다.

이런 시간·공간 비용에 관한 사실을 증명하지는 않겠지만, 그래도 사실은 사실이므로 염두에 두어야 합니다.

# 정확성 명세
%%%
tag := "Sort-lab27"
file := "Specification-of-Correctness"
number := false
%%%

정렬 알고리즘은 원소들을 재배열하여 전순서로 정렬된 리스트를 만들어야 합니다. 이 개념을 Coq에서 형식적으로 표현하는 방법은 여러 가지입니다. 한 가지는 다음과 같이 말하는 귀납적으로 정의된 관계를 쓰는 것입니다.

* 빈 리스트는 정렬되어 있다.

* 원소가 하나뿐인 리스트는 모두 정렬되어 있다.

* 이웃한 두 원소는 반드시 올바른 순서로 놓여 있어야 한다.

```coq (links := 3)
Inductive sorted : list nat → Prop :=
| sorted_nil :
    sorted []
| sorted_1 : ∀ x,
    sorted [x]
| sorted_cons : ∀ x y l,
    x ≤ y → sorted (y :: l) → sorted (x :: y :: l).
```

이 정의가 가장 자연스럽게 떠오르는 정의는 아닐 수도 있습니다. 아마 더 익숙할 다른 정의는 이럴 것입니다. 리스트의 어떤 두 원소든(이웃해 있는지와 상관없이) 올바른 순서로 놓여 있어야 한다. 이것을 형식화해 봅시다.

리스트 `lst`의 인덱스로 생각하여 이렇게 말할 수 있습니다. 유효한 인덱스 `i`와 `j`에 대해 `i` `<` `j`이면 `index` `lst` `i` `≤` `index` `lst` `j`이다. 여기서 `index` `lst` `n`은 `lst`에서 인덱스 `n`에 있는 원소를 뜻합니다. 안타깝게도 이 개념을 형식화하면 지저분해지는데, `index`를 구현하는 Coq 함수는 무엇이든 전함수여야 하기 때문입니다. 즉 인덱스가 리스트의 범위를 벗어나더라도 어떤 결과든 반환해야 합니다. Coq 표준 라이브러리에는 그런 함수가 두 개 있습니다.

```coq (links := 4)
Check nth : ∀ A : Type, nat → list A → A → A.
Check nth_error : ∀ A : Type, list A → nat → option A.
```

이 두 함수는 서로 다른 방식으로 전함수임을 보장합니다.

* `nth`는 인덱스가 범위를 벗어났을 때 반환할 `A` 타입의 인자, 즉 _기본_값을 하나 더 받습니다. 반면

* `nth_error`는 인덱스가 범위 안에 있으면 `Some` `v`를, 그렇지 않으면 오류를 뜻하는 `None`을 반환합니다.

`nth`를 쓴다면 인덱스가 범위 안에 있음을 보장해야 합니다.

```coq (links := 5)
Definition sorted'' (al : list nat) := ∀ i j,
    i < j < length al →
    nth i al 0 ≤ nth j al 0.
```

기본값을 무엇으로 고르는지(여기서는 0)는 중요하지 않습니다. 우리가 넘기는 `i`와 `j`에 대해서는 결코 기본값이 반환되지 않기 때문입니다.

`nth_error`를 쓴다면 전건을 더 추가해야 합니다.

```coq (links := 6)
Definition sorted' (al : list nat) := ∀ i j iv jv,
    i < j →
    nth_error al i = Some iv →
    nth_error al j = Some jv →
    iv ≤ jv.
```

여기서는 `nth_error`를 호출할 때마다 `Some` 결과를 돌려받는다는 사실에 `i`와 `j`가 유효하다는 것이 암묵적으로 담겨 있습니다.

정렬됨을 나타내는 세 정의 모두 타당합니다. 실제로는 `sorted'` 쪽이 `sorted''` 쪽보다 다루기 쉬운데, `length` 함수를 언급할 필요가 없기 때문입니다. 그리고 `sorted`가 가장 쉬운데, 인덱스를 언급할 필요가 없기 때문입니다.

`sorted`를 사용해 올바른 정렬 알고리즘이란 무엇인지 명세해 봅시다.

```coq (links := 7)
Definition is_a_sorting_algorithm (f: list nat → list nat) := ∀ al,
    Permutation al (f al) ∧ sorted (f al).
```

`f` `al`이 `sorted`를 만족하고 입력의 순열이면 함수 `f`는 올바른 정렬 알고리즘입니다.

# 정확성 증명
%%%
tag := "Sort-lab28"
file := "Proof-of-Correctness"
number := false
%%%

다음 연습문제들에서 삽입 정렬의 정확성을 증명합니다.

## 연습문제: 별 3개, 표준 (insert\_sorted)
%%%
tag := "Sort-lab29"
number := false
%%%

```coq (links := 8)
(* 삽입이 정렬된 상태를 유지함을 증명하세요. Perm에서 정의한 택틱
   bdestruct를 활용하세요. *)

Lemma insert_sorted:
  ∀ a l, sorted l → sorted (insert a l).
Proof.
  intros a l S. induction S; simpl.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 표준 (sort\_sorted)
%%%
tag := "Sort-lab30"
number := false
%%%

`insert_sorted`를 사용해 삽입 정렬이 리스트를 정렬된 상태로 만든다는 것을 증명하세요.

```coq (links := 9)
Theorem sort_sorted: ∀ l, sorted (sort l).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 3개, 표준 (insert\_perm)
%%%
tag := "Sort-lab31"
number := false
%%%

다음 보조정리는 곧 보조 도구로 유용하게 쓰일 것입니다. `Permutation` 라이브러리의 유용한 정리들을 활용하세요.

```coq (links := 10)
Lemma insert_perm: ∀ x l,
    Permutation (x :: l) (insert x l).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 3개, 표준 (sort\_perm)
%%%
tag := "Sort-lab32"
number := false
%%%

`insert_perm`을 사용해 `sort`가 순열임을 증명하세요.

```coq (links := 11)
Theorem sort_perm: ∀ l, Permutation l (sort l).
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 1개, 표준 (insertion\_sort\_correct)
%%%
tag := "Sort-lab33"
number := false
%%%

정확성 증명을 마무리하세요!

```coq (links := 12)
Theorem insertion_sort_correct:
    is_a_sorting_algorithm sort.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

# 명세 검증하기 (고급)
%%%
tag := "Sort-lab34"
file := "Validating-the-Specification-Advanced"
number := false
%%%

프로그램이 명세를 만족한다는 것은 증명할 수 있지만, 그 명세가 올바르다는 것은 어떻게 증명할 수 있을까요? 사실 증명할 수 없습니다. 명세란 여러분의 머릿속에 있는 비형식적인 요구 사항이기 때문입니다. Alan Perlis가 재치 있게 말했듯이 "형식적인 수단으로는 비형식적인 것에서 형식적인 것으로 나아갈 수 없다."

하지만 명세에 대한 확신을 쌓는 한 가지 방법은 명세를 서로 다른 두 가지 방식으로 진술한 다음, 둘이 동치임을 증명하는 것입니다.

## 연습문제: 별 4개, 고급 (sorted\_sorted')
%%%
tag := "Sort-lab35"
number := false
%%%

```coq (links := 13)
Lemma sorted_sorted': ∀ al, sorted al → sorted' al.
```

힌트: 리스트 `al`에 대한 귀납법 대신 `al`이 정렬되어 있다는 사실에 대한 귀납법을 사용하세요. 이 증명은 조금 까다로우니, 어떻게 접근할지 생각해 보고 한두 가지 다른 아이디어를 시도해 봐야 할 수도 있습니다.

```coq
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 3개, 고급 (sorted'\_sorted)
%%%
tag := "Sort-lab36"
number := false
%%%

```coq (links := 14)
Lemma sorted'_sorted : ∀ al, sorted' al → sorted al.
Proof.
```

여기서는 리스트가 정렬되어 있다는 사실에 대한 귀납법을 쓸 수 없습니다. `sorted'` 술어는 귀납적 술어가 아니기 때문입니다. 하지만 이 증명은 앞의 증명보다 덜 까다롭습니다.

```coq
(* 여기를 채우세요 *) Admitted.
☐
```

# 다른 명세로부터 정확성 증명하기 (선택 사항)
%%%
tag := "Sort-lab37"
file := "Proving-Correctness-from-the-Alternative-Spec-Optional"
number := false
%%%

프로그램의 명세를 어떻게 작성하느냐에 따라 정확성을 증명하기가 더 어려워질 수도, 쉬워질 수도 있습니다. 앞에서 `sorted` 술어와 `sorted'` 술어가 동치임을 보았습니다. 그렇지만 `sorted'` 명세로부터 삽입 정렬의 정확성을 직접 증명하는 것은 훨씬 더 어렵습니다.

한번 시도해 보세요! 우리가 아는 가장 좋은 증명은 보조 보조정리 `nth_error_insert`를 핵심적으로 사용하므로, 그것부터 증명하는 것이 좋을 것입니다. 다른 보조 보조정리도 몇 가지 필요할 수 있습니다. 하지만 어쩌면 여러분이 더 간단한 접근법을 찾아낼지도 모릅니다!

이 증명들에서는 `sorted_sorted'`, `sorted'_sorted`, `insert_sorted`, `sort_sorted`를 절대 사용하지 마세요. 그러면 이 연습의 의미가 없어집니다!

## 연습문제: 별 5개, 표준, 선택 (insert\_sorted')
%%%
tag := "Sort-lab38"
number := false
%%%

```coq (links := 15)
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
```

```coq (links := 16)
Theorem sort_sorted': ∀ l, sorted' (sort l).
Proof.
  induction l.
  - unfold sorted'. intros. destruct i; inv H₀.
  - simpl. apply insert_sorted'. auto.
Qed.
```

위의 증명들을 완성해 보면, `sorted` `al` `↔` `sorted'` `al`인데도 `insert_sorted`의 증명이 `insert_sorted'`의 증명에 비해 비교적 쉽다는 것을 알게 될 것입니다. 그러니 누군가 여러분에게 `sort_sorted'` 정리를 증명해 달라고 했다고 해 봅시다. 이를 직접 증명하는 대신, 술어 `sorted`를 설계한 다음 `sort_sorted`와 `sorted_sorted'` 두 가지를 증명하는 편이 훨씬 쉬울 것입니다.

따라서 이 이야기의 교훈은 이렇습니다. _기능 명세를 어떻게 표현하느냐에 따라 정확성 증명의 난이도가 크게 달라질 수 있습니다_.

```coq
(* 2026-08-24 10:11 *)
```

import VersoManual
import SFVerso
import VFA.Color.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Color: 그래프 색칠" =>
%%%
tag := "Color"
file := "Color"
number := false
%%%

필독 자료: [Kempe's graph-coloring algorithm](https://www.cs.princeton.edu/~appel/Color.pdf), Andrew W. Appel, 2016.

추천 자료: [Formal Verification of Coalescing Graph-Coloring Register Allocation](https://www.cs.princeton.edu/~appel/papers/regalloc.pdf), Sandrine Blazy, Benoit Robillard, Andrew W. Appel. ESOP 2010: 19th European Symposium on Programming, pp. 145-164, March 2010.

무방향 그래프를 _색칠한다_는 것은 간선으로 직접 연결된 두 노드가 언제나 서로 다른 색을 갖도록 각 노드에 색을 하나씩 배정하는 것을 말합니다. 그래프의 _채색수_(chromatic number)는 그 그래프를 색칠하는 데 필요한 색의 최소 개수입니다. 그래프 색칠은 NP-완전 문제이므로 다항 시간 알고리즘이 없습니다. 그래도 컴파일러의 레지스터 할당 같은 응용 때문에 어떻게든 해내야 합니다. 그래서 흔히 완전하지 않은 알고리즘, 즉 특정한 부류의 그래프에서만 동작하거나 모든 노드가 아닌 _대부분의_ 노드만 색칠하는 알고리즘을 씁니다. 중요한 응용에서는 이런 알고리즘으로도 충분한 경우가 많습니다.

이 장에서는 그래프를 K개의 색으로 색칠하는 Kempe의 알고리즘을 공부합니다. 이 알고리즘은 Alfred Kempe가 1879년에 4색 정리(모든 평면 그래프는 4가지 색으로 색칠할 수 있다는 정리)를 증명하려는 시도에 쓰려고 고안한 것입니다. 그의 4색 증명에는 버그가 있었지만, 그 알고리즘은 지금도 쓸모가 있습니다. 1976년에 4색 정리를 성공적으로 증명할 때 이 알고리즘을 (크게) 변형한 것이 쓰였고, 1979년에는 Gregory Chaitin이 Kempe의 알고리즘을 레지스터 할당에 응용할 수 있도록 손질했습니다. 여기서 우리가 증명할 것이 바로 이 Kempe-Chaitin 알고리즘입니다.

우리는 무방향 그래프를 K개의 색으로 색칠하되, 경우에 따라 일부 노드는 색칠하지 않은 채로 남겨 두는 프로그램을 구현합니다. 레지스터 할당 문제에서 그래프의 노드는 프로그램의 변수에, 색은 레지스터에 대응하고, 그래프의 간선은 간섭 제약, 즉 간선으로 연결된 두 노드에는 같은 색을 배정할 수 없다는 제약입니다. 색칠되지 않은 노드는 "스필(spill)"된다고 합니다. 즉 레지스터 할당기는 그런 노드를 레지스터 대신 메모리 위치에 둡니다. 색칠되지 않은 노드는 적을수록 좋겠지만, 이 바람은 형식적으로 명세하지 않습니다.

이 연습에서는 단순하고 소박한 알고리즘을 보여 줍니다. (위에서 인용한) Blazy 등이 설명한 프로그램은 여러 면에서 더 정교한데, 예를 들어 더 좋은 결과를 얻으려고 "레지스터 병합(register coalescing)"을 사용하고, 더 빨리 실행되도록 작업 리스트(worklist)를 사용합니다.

그래도 우리 알고리즘은 적어도 무방향 그래프, 인접 집합 등을 표현할 때 효율적인 자료 구조를 사용합니다.

# 준비: 그래프 표현하기
%%%
tag := "Color-lab294"
file := "Preliminaries-Representing-Graphs"
number := false
%%%

{ref "Trie"}[Trie] 장에서는 Coq에서 키가 `positive` 수인 효율적인 맵(조회 테이블)을 표현하는 방법을 보았습니다. 그런 트라이는 Coq 표준 라이브러리에 함수형 맵인 `FMaps`로 구현되어 있으며, 우리는 표준 라이브러리의 것을 그대로 사용하겠습니다. `FMaps`는 _부분 함수_, 즉 어떤 `t`에 대해 키를 `option(t)`로 대응시키는 함수를 표현합니다.

키의 효율적인 집합인 `FSets`도 사용합니다. 이것은 키에서 `unit`으로 가는 FMaps로, `None`은 없음을, `Some` `tt`는 있음을 뜻한다고 _생각해도_ 됩니다. 다만 실제 구현은 그보다 조금 더 효율적입니다.

```coq (links := 1)
From Stdlib Require Import List.
From Stdlib Require Import Setoid. (* 일반화된 재작성 *)
From Stdlib Require Import FSets. (* 효율적인 함수형 집합 *)
From Stdlib Require Import FMaps. (* 효율적인 함수형 맵 *)
From Stdlib Require Import PArith. (* 양의 정수 *)
From VFA Require Import Perm. (* <? 표기법과 bdestruct 택틱을 쓰기 위함 *)
```

우리 그래프의 노드에는 양의 정수로 이름을 붙입니다. `FSets`와 `FMaps`는 어떤 원소 타입 위의 집합과 맵에 대한 인터페이스입니다. 그 인스턴스 중 하나가 원소 타입이 `positive`이고, 트라이에서 쉽게 조회할 수 있게 해 주는 특정한 비교 연산자를 갖춘 것입니다. 이 원소 타입을 (그 전순서와 함께) 담은 Coq 모듈이 `PositiveOrderedTypeBits`입니다. 이 모듈 이름을 줄여서 `E`라고 부르겠습니다.

```coq (links := 2)
Module E := PositiveOrderedTypeBits.
Print Module E.
Print E.t.
```

`Module` `Type` `FSetInterface.S`는 "함수형 집합"의 API를 제공합니다. 그 인스턴스 중 하나인 `PositiveSet`은 키가 양의 정수입니다. 이것을 줄여서 `Module` `S`라고 하겠습니다.

```coq (links := 3)
Module S <: FSetInterface.S := PositiveSet.
Print Module S.
Print S.elt.
```

양의 정수 위의 함수형 맵도 마찬가지입니다.

```coq (links := 4)
Module M <: FMapInterface.S := PositiveMap.
Print Module M.
Print M.E.
```

# 집합과 맵에 관한 보조정리
%%%
tag := "Color-lab295"
file := "Lemmas-About-Sets-and-Maps"
number := false
%%%

그래프 색칠 알고리즘에 대해 추론하려면 "유한 맵에서 원소 하나(정의역->치역 바인딩 하나)를 제거하면, 그 결과는 정의역의 원소가 더 적은 새 유한 맵이다" 같은 보조정리를 증명해야 합니다. (당연하죠!) 하지만 이것을 증명하려면 몇 가지 정의와 보조정리를 쌓아 올려야 합니다. 먼저 FMaps에 대해 이미 증명된 성질들을 담은 모듈 몇 개를 가져오는 것부터 시작합시다.

```coq (links := 5)
Module WF := WFacts_fun E M. (* 맵에 관한 유용한 보조정리 라이브러리 *)
Module WP := WProperties_fun E M. (* 맵에 관한 그 밖의 유용한 것들 *)
Print Module WF.
Print Module WP.

Check E.lt. (*   : positive -> positive -> Prop *)
```

`E.lt`는 `positive` 수에 대한 비교 술어입니다. 이것은 보통의 미만 연산자가 _아닙니다_. Positive 트라이가 키를 배열하는 순서와 더 잘 맞는, 다른 순서입니다. 맵과 집합에 관한 몇몇 보조정리를 적용할 때, `E.lt`가 `StrictOrder`(비반사적이고 추이적)이며 동등성에 대한 합동을 보존한다(`eq` `==>` `eq` `==>` `iff`에 대해 `Proper`이다)는 사실이 필요합니다. 여기서 보듯이, 이 사실들은 `M`의 하위 모듈의 하위 모듈의 하위 모듈에서 찾아 꺼내 오기만 하면 됩니다.

```coq (links := 6)
Lemma lt_strict: StrictOrder E.lt.
Proof. exact M.ME.MO.IsTO.lt_strorder. Qed.

Lemma lt_proper: Proper (eq ==> eq ==> iff) E.lt.
Proof. exact M.ME.MO.IsTO.lt_compat. Qed.
```

맵의 정의역은 `Some(_)`로 대응되는 원소들의 집합입니다. 정의역을 계산하려면 `FMaps` 추상 데이터 타입에 딸린 연산인 `M.fold`를 쓰면 됩니다. 이 연산은 맵 `m`, 함수 `f`, 기본값 `b`를 받아 `f` `x₁` `y₁` `(f` `x₂` `y₂` `(f` `x₃` `y₃` `(...` `(f` `xn` `yn` `b)...)))`를 계산합니다. 여기서 `(xi,yi)`는 `m`의 개별 원소입니다. 즉 각 `i`에 대해 `M.find` `xi` `m` `=` `Some` `yi`입니다.

따라서 정의역을 계산하려면 `xi`를 집합에 추가하는 함수를 `f`로 쓰기만 하면 됩니다. 이것을 모든 노드에 대해 적용하면 `m`의 모든 키가 집합 `S.empty`에 추가됩니다.

```coq (links := 7)
Definition Mdomain {A} (m: M.t A) : S.t :=
   M.fold (fun n _ s ⇒ S.add n s) m S.empty.
```

예: _노드_(`positive`로 표현)에서 _노드의 집합_(`S.t`로 표현)으로 가는 맵을 만들어 봅시다. 이 맵에서 노드 `3,9,2`는 각각 빈 집합으로 대응되고, 그 밖의 노드는 아무것에도 대응되지 않습니다.

```coq (links := 8)
Definition example_map : M.t S.t :=
(M.add 3%positive S.empty
  (M.add 9%positive S.empty
   (M.add 2%positive S.empty (M.empty S.t   )))).

Example domain_example_map:
    S.elements (Mdomain example_map) = [2;9;3]%positive.
Proof. compute. reflexivity. Qed.
```

## equivlistA
%%%
tag := "Color-lab296"
number := false
%%%

```coq
Print equivlistA. (*
   fun {A : Type} (eqA : A -> A -> Prop) (l l' : list A) =>
            forall x : A, InA eqA x l <-> InA eqA x l'
   : forall {A:Type}, (A->A->Prop) -> list A -> list A -> Prop *)
```

두 리스트 `al,bl`이 같은 원소들을 담고 있다고 합시다. 순서까지 같을 필요는 없습니다. 즉 `∀` `x:A,` `In` `x` `al` `↔` `In` `x` `bl`입니다. 사실 이 정의를 보면 `al`과 `bl`에서 어떤 원소가 반복되는 횟수가 서로 달라도 된다는 것을 알 수 있습니다. 이럴 때 두 리스트가 "동치"라고 합니다.

이것을 일반화할 수 있습니다. 값 `x`가 리스트 `al`에 있다는 뜻인 `In` `x` `al` 대신, 그 `A` 위의 다른 동치 관계를 쓴다고 해 봅시다. 즉 `InA` `eqA` `x` `al`은 동치 관계 `eqA`를 기준으로 `al`의 어떤 원소가 `x`와 _동치_라는 뜻입니다. 예를 들면 다음과 같습니다.

```coq (links := 9)
Definition same_mod_10 (i j: nat) := i mod 10 = j mod 10.
Example InA_example:  InA same_mod_10 27 [3;17;2].
Proof. right. left. compute. reflexivity. Qed.
```

술어 `equivlistA` `eqA` `al` `bl`은 동치 관계 `eqA`를 기준으로 리스트 `al`과 `bl`의 원소 집합이 서로 동치라는 뜻입니다. 예를 들면 다음과 같습니다.

```coq (links := 10)
Example equivlistA_example: equivlistA same_mod_10 [3; 17] [7; 3; 27].
Proof.
split; intro.
inv H. right; left. auto.
inv H₁. left. apply H₀.
inv H₀.
inv H. right; left. apply H₁.
inv H₁. left. apply H₀.
inv H₀. right. left. apply H₁.
inv H₁.
Qed.
```

## SortA\_equivlistA\_eqlistA
%%%
tag := "Color-lab297"
number := false
%%%

두 리스트 `al,bl`이 "동치"라고 합시다. 즉 두 리스트가 (원소 위의 동치 관계 `eqA`를 기준으로, 순서가 다를 수도 있고 반복 횟수가 다를 수도 있지만) 같은 원소 집합을 담고 있다고 합시다. 다시 말해 `equivlistA` `eqA` `al` `bl`이라고 가정합니다.

그리고 리스트 `al`이 (같은 동치 관계 `eqA`를 보존하는) 어떤 엄격한 전순서로 정렬되어 있다고 합시다. 리스트 `bl`도 정렬되어 있다고 합시다. 그러면 두 리스트는 (`eqA`를 기준으로) _같아야_ 합니다.

생각하기 쉽도록 `eqA`가 그냥 보통의 동등성이라고 합시다. 그러면 `al`과 `bl`이 (순서는 바뀌었을지 몰라도) 같은 원소 집합을 담고 있고 각 리스트가 (_작거나 같음_이 아니라 _작음_을 기준으로) 정렬되어 있다면, 두 리스트는 같아야 합니다. 당연하죠.

Coq 라이브러리의 정리 `SortA_equivlistA_eqlistA`가 말하는 것이 바로 이것입니다.

```coq (links := 11)
Check SortA_equivlistA_eqlistA. (*
     : forall (A : Type) (eqA : A -> A -> Prop),
       Equivalence eqA ->
       forall ltA : A -> A -> Prop,
       StrictOrder ltA ->
       Proper (eqA ==> eqA ==> iff) ltA ->
       forall l l' : list A,
       Sorted ltA l ->
       Sorted ltA l' -> equivlistA eqA l l' -> eqlistA eqA l l'  *)
```

즉 `eqA`가 타입 `A` 위의 동치 관계, 다시 말해 `eqA`가 반사적이고 대칭적이며 추이적이라고 합시다. 그리고 `ltA`가 엄격한 순서, 즉 비반사적이고 추이적이라고 합시다. 또 `ltA`가 그 동치 관계를 보존한다고, 즉 `eqA` `x` `x'`이고 `eqA` `y` `y'`이면 `ltA` `x` `y` `↔` `ltA` `x'` `y'`이라고 합시다. 그러면 `l`이 (비교 `ltA`를 기준으로) 정렬되어 있고 l'도 정렬되어 있으며 `l,l'`이 동치인 원소 집합을 담고 있을 때, `l,l'`은 그 동치 관계를 기준으로 같은 리스트여야 합니다.

생각하기 쉽도록 eqA로 보통의 동등성을 써 봅시다. 우리는 "노드" 타입 `E.t` 위의 집합과 맵을 만들 텐데, 이 타입은 그냥 `positive` 타입입니다. 따라서 동치 관계 `E.eq:` `E.t` `→` `E.t` `→` `Prop`은 `eq`와 똑같습니다.

```coq (links := 12)
Goal E.t = positive. Proof. reflexivity. Qed.
Goal E.eq = @eq positive. Proof. reflexivity. Qed.
```

그러므로 `eqlistA` `E.eq` `al` `bl`은 `al=bl`과 같은 뜻입니다.

```coq (links := 13)
Lemma eqlistA_Eeq_eq: ∀ al bl, eqlistA E.eq al bl ↔ al=bl.
Proof.
split; intro.
× induction H. reflexivity. unfold E.eq in H. subst. reflexivity.
× subst. induction bl. constructor. constructor.
   unfold E.eq. reflexivity. assumption.
Qed.
```

이제 정리입니다. `al`과 `bl`이 정렬되어 있고 "같은" 원소들을 담고 있다면, 둘은 같습니다.

```coq (links := 14)
Lemma SortE_equivlistE_eqlistE:
 ∀ al bl, Sorted E.lt al →
                   Sorted E.lt bl →
                   equivlistA E.eq al bl → eqlistA E.eq al bl.
Proof.
  apply SortA_equivlistA_eqlistA; auto.
  apply lt_strict.
  apply lt_proper.
Qed.
```

리스트 `l`이 정렬되어 있을 때 `List.filter`를 적용해 `f`가 `false`인 원소들을 제거해도 결과는 여전히 정렬되어 있습니다. 당연하죠.

```coq (links := 15)
Lemma filter_sortE: ∀ f l,
     Sorted E.lt l → Sorted E.lt (List.filter f l).
Proof.
  apply filter_sort with E.eq; auto.
  apply lt_strict.
  apply lt_proper.
Qed.
```

## S.remove와 S.elements
%%%
tag := "Color-lab298"
number := false
%%%

`FSets` 인터페이스(따라서 우리의 `Module` `S`)는 다음 두 함수를 제공합니다.

```coq (links := 16)
Check S.remove. (* : S.elt -> S.t -> S.t *)
Check S.elements. (* : S.t -> list S.elt *)
```

물론 모듈 `S`에서는 `S.elt=positive`입니다. 양의 정수의 집합이니까요.

`S.remove`와 `S.elements` 사이의 다음 관계는 곧 유용하게 쓰입니다.

```coq (links := 17)
Lemma Sremove_elements:  ∀ (i: E.t) (s: S.t),
  S.In i s →
     S.elements (S.remove i s) =
         List.filter (fun x ⇒ if E.eq_dec x i then false else true) (S.elements s).
Abort. (* 이것을 증명하기 전에 해 둘 준비 작업이 있습니다. *)
```

즉 `i`가 집합 `s`에 있으면, `S.remove` `i` `s`의 원소들은 `S.elements` `s`에서 `i`를 걸러 내서 얻은 리스트입니다. 직접 증명해 보세요!

### 연습문제: 별 3개, 표준 (Sremove\_elements)
%%%
tag := "Color-lab299"
number := false
%%%

```coq (links := 18)
Lemma Proper_eq_eq:
  ∀ f, Proper (E.eq ==> @eq bool) f.
Proof.
unfold Proper. unfold respectful.
(* 여기를 채우세요 *) Admitted.

Lemma Sremove_elements:  ∀ (i: E.t) (s: S.t),
  S.In i s →
     S.elements (S.remove i s) =
         List.filter (fun x ⇒ if E.eq_dec x i then false else true) (S.elements s).
Proof.
intros.
apply eqlistA_Eeq_eq.
apply SortE_equivlistE_eqlistE.
× (* 이것을 증명하려면 S.elements로 Search 해 보세요 *)
(* 여기를 채우세요 *) admit.
× (* 이것은 filter_sortE를 써서 증명하세요 *)
(* 여기를 채우세요 *) admit.
×
intro j.
rewrite filter_InA; [ | apply Proper_eq_eq].
destruct (E.eq_dec j i).
(* 이것을 증명하려면 S.remove_1, S.remove_2, S.remove_3,
    S.elements_1, S.elements_2가 필요합니다. *)
 + (* j=i *)
(* 여기를 채우세요 *) admit.
 + (* j <> i *)
(* 여기를 채우세요 *) admit.
(* 여기를 채우세요 *) Admitted.
☐
```

## (키,값) 쌍의 리스트
%%%
tag := "Color-lab300"
number := false
%%%

양의 정수에서 타입 A로 가는 유한 맵의 원소들(즉 `M.t` `A`의 `M.elements`)은 `(positive×A)` 쌍의 리스트입니다.

```coq (links := 19)
Check M.elements. (*  : forall A : Type, M.t A -> list (positive * A) *)
```

쌍의 리스트에 관한 작은 보조정리부터 시작해 봅시다. `l:` `list` `(positive×A)`라고 합시다. 그러면 `j`가 `map` `fst` `l`에 있을 필요충분조건은 (j,e)가 l에 있는 어떤 e가 존재하는 것입니다.

### 연습문제: 별 2개, 표준 (InA\_map\_fst\_key)
%%%
tag := "Color-lab301"
number := false
%%%

```coq (links := 20)
Lemma InA_map_fst_key:
 ∀ A j l,
 InA E.eq j (map (@fst M.E.t A) l) ↔ ∃ e, InA (@M.eq_key_elt A) (j,e) l.
(* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 3개, 표준 (Sorted\_lt\_key)
%%%
tag := "Color-lab302"
number := false
%%%

함수 `M.lt_key`는 `M.elements` 리스트의 두 원소, 즉 `positive×A` 타입의 두 쌍을 비교하는데, 그냥 첫 번째 원소끼리 `E.lt`로 비교합니다. 따라서 (`list(positive×A)` 타입의) 원소 리스트가 `M.lt_key`에 대해 `Sorted`일 필요충분조건은 그 리스트의 첫 번째 원소들의 리스트가 `E.lt`에 대해 `Sorted`인 것입니다.

```coq (links := 21)
Lemma Sorted_lt_key:
  ∀ A (al: list (positive×A)),
   Sorted (@M.lt_key A) al ↔  Sorted E.lt (map (@fst positive A) al).
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```

## 기수
%%%
tag := "Color-lab303"
number := false
%%%

집합의 _기수_(cardinality)는 서로 다른 원소의 개수입니다. 유한 맵의 기수는 본질적으로 그 정의역 집합의 기수입니다.

### 연습문제: 별 4개, 표준 (cardinal\_map)
%%%
tag := "Color-lab304"
number := false
%%%

```coq (links := 22)
Lemma cardinal_map:  ∀ A B (f: A → B) g,
     M.cardinal (M.map f g) = M.cardinal g.
```

힌트: 저는 이 정리를 증명할 때 다음 보조정리들을 사용했습니다. 여러분은 다른 방법을 찾을 수도 있습니다.

```coq (links := 23)
Check M.cardinal_1.
Check M.elements_1.
Check M.elements_2.
Check M.elements_3.
Check length_map.
Check eqlistA_length.
Check SortE_equivlistE_eqlistE.
Check InA_map_fst_key.
Check WF.map_mapsto_iff.
Check Sorted_lt_key.

(* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 4개, 표준 (Sremove\_cardinal\_less)
%%%
tag := "Color-lab305"
number := false
%%%

```coq (links := 24)
Lemma Sremove_cardinal_less: ∀ i s,
        S.In i s →    S.cardinal (S.remove i s) < S.cardinal s.
Proof.
intros.
repeat rewrite S.cardinal_1.
generalize (Sremove_elements _ _ H); intro.
rewrite H₀; clear H₀.
(* 여기를 채우세요 *) Admitted.
☐
```

임의의 동치 관계와 임의의 전순서 관계에 대해 (둘이 서로 호환되기만 하면) 성립하는 보조정리 `SortA_equivlistA_eqlistA`가 있습니다. 다음은 이것을 특정한 동치 관계(`M.eq_key_elt`)와 순서(`M.lt_key`)로 특수화한 것입니다.

```coq (links := 25)
Lemma specialize_SortA_equivlistA_eqlistA:
  ∀ A al bl,
  Sorted (@M.lt_key A) al →
  Sorted (@M.lt_key A) bl →
  equivlistA (@M.eq_key_elt A) al bl →
  eqlistA (@M.eq_key_elt A) al bl.
Proof.
intros.
apply SortA_equivlistA_eqlistA with (@M.lt_key A); auto.
apply M.eqke_equiv.
apply M.ltk_strorder.
clear.
repeat intro.
unfold M.lt_key, M.eq_key_elt in ×.
destruct H, H₀. rewrite H,H₀. split; auto.
Qed.

Lemma Proper_eq_key_elt:
 ∀ A,
   Proper (@M.eq_key_elt A ==> @M.eq_key_elt A ==> iff)
                (fun x y : E.t × A ⇒ E.lt (fst x) (fst y)).
Proof.
 repeat intro. destruct H,H₀. rewrite H,H₀. split; auto.
Qed.
```

### 연습문제: 별 4개, 표준 (Mremove\_elements)
%%%
tag := "Color-lab306"
number := false
%%%

```coq (links := 26)
Lemma Mremove_elements:  ∀ A i s,
  M.In i s →
     eqlistA (@M.eq_key_elt A) (M.elements (M.remove i s))
              (List.filter (fun x ⇒ if E.eq_dec (fst x) i then false else true) (M.elements s)).

(* 힌트: *)
Check specialize_SortA_equivlistA_eqlistA.
Check M.elements_1.
Check M.elements_2.
Check M.elements_3.
Check M.remove_1.
Check M.eqke_equiv.
Check M.ltk_strorder.
Check Proper_eq_key_elt.
Check filter_InA.

(* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 3개, 표준 (Mremove\_cardinal\_less)
%%%
tag := "Color-lab307"
number := false
%%%

```coq (links := 27)
Lemma Mremove_cardinal_less: ∀ A i (s: M.t A), M.In i s →
        M.cardinal (M.remove i s) < M.cardinal s.
```

`Sremove_cardinal_less`를 증명하는 데 성공했다면, 그 증명을 보면서 이 보조정리를 어떻게 증명할지 아이디어를 얻어 보세요.

```coq
(* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준 (two\_little\_lemmas)
%%%
tag := "Color-lab308"
number := false
%%%

```coq (links := 28)
Lemma fold_right_rev_left:
  ∀ (A B: Type) (f: A → B → A) (l: list B) (i: A),
  fold_left f l i = fold_right (fun x y ⇒ f y x) i (rev l).
(* 여기를 채우세요 *) Admitted.

Lemma Snot_in_empty: ∀ n, ¬ S.In n S.empty.
(* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 3개, 표준 (Sin\_domain)
%%%
tag := "Color-lab309"
number := false
%%%

```coq (links := 29)
Lemma Sin_domain: ∀ A n (g: M.t A), S.In n (Mdomain g) ↔ M.In n g.
```

`Mdomain`의 정의에 쓰인 `M.fold`에 대해 추론할 때는 `WP.fold_rec_bis` 정리가 유용합니다.

```coq
(* 여기를 채우세요 *) Admitted.
☐
```

# 이제 그래프 색칠 프로그램을 시작합니다
%%%
tag := "Color-lab310"
file := "Now-Begins-the-Graph-Coloring-Program"
number := false
%%%

```coq (links := 30)
Definition node := E.t.
Definition nodeset := S.t.
Definition nodemap: Type → Type := M.t.
Definition graph := nodemap nodeset.

Definition adj (g: graph) (i: node) : nodeset :=
  match M.find i g with Some a ⇒ a | None ⇒ S.empty end.

Definition undirected (g: graph) :=
   ∀ i j, S.In j (adj g i) → S.In i (adj g j).

Definition no_selfloop (g: graph) := ∀ i, ¬ S.In i (adj g i).

Definition nodes (g: graph) := Mdomain g.

Definition subset_nodes
                    (P: node → nodeset → bool)
                    (g: graph) :=
   M.fold (fun n adj s ⇒ if P n adj then S.add n s else s) g S.empty.
```

어떤 노드의 인접 집합의 기수가 `K`보다 작으면 그 노드는 "차수가 낮다"고 합니다.

```coq (links := 31)
Definition low_deg (K: nat) (n: node) (adj: nodeset) : bool := S.cardinal adj <? K.

Definition remove_node (n: node) (g: graph) : graph :=
  M.map (S.remove n) (M.remove n g).
```

## 종료를 뒷받침하는 몇 가지 증명
%%%
tag := "Color-lab311"
number := false
%%%

실제로 `Function`을 정의하기 전에, 알고리즘의 종료와 관련된 보조정리 몇 개를 증명해야 합니다.

### 연습문제: 별 3개, 표준 (subset\_nodes\_sub)
%%%
tag := "Color-lab312"
number := false
%%%

```coq (links := 32)
Lemma subset_nodes_sub:  ∀ P g, S.Subset (subset_nodes P g) (nodes g).
(* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 3개, 표준 (select\_terminates)
%%%
tag := "Color-lab313"
number := false
%%%

```coq (links := 33)
Lemma select_terminates:
  ∀ (K: nat) (g : graph) (n : S.elt),
   S.choose (subset_nodes (low_deg K) g) = Some n →
   M.cardinal (remove_node n g) < M.cardinal g.
(* 여기를 채우세요 *) Admitted.
☐
```

## 알고리즘의 나머지 부분
%%%
tag := "Color-lab314"
number := false
%%%

```coq (links := 34)
From Stdlib Require Import Recdef. (* Function 기능을 쓰려면 이것을 가져와야 합니다 *)

Function select (K: nat) (g: graph) {measure M.cardinal g}: list node :=
  match S.choose (subset_nodes (low_deg K) g) with
  | Some n ⇒ n :: select K (remove_node n g)
  | None ⇒ nil
  end.
Proof. apply select_terminates.
Defined. (* Function에는 Qed를 쓰지 마세요. 그러면 Compute가 동작하지 않습니다! *)

Definition coloring := M.t node.

Definition colors_of (f: coloring) (s: S.t) : S.t :=
   S.fold (fun n s ⇒ match M.find n f with Some c ⇒ S.add c s | None ⇒ s end) s S.empty.

Definition color1 (palette: S.t) (g: graph) (n: node) (f: coloring) : coloring :=
   match S.choose (S.diff palette (colors_of f (adj g n))) with
   | Some c ⇒ M.add n c f
   | None ⇒ f
   end.

Definition color (palette: S.t) (g: graph) : coloring :=
  fold_right (color1 palette g)  (M.empty _) (select (S.cardinal palette) g).
```

# 알고리즘의 정확성 증명
%%%
tag := "Color-lab315"
file := "Proof-of-Correctness-of-the-Algorithm"
number := false
%%%

`color` 함수가 만들어 내는 색칠이 실제로 간섭 제약을 지킨다는 것을 보이려고 합니다. 이 성질을 `coloring_ok`라고 부릅니다.

```coq (links := 35)
Definition coloring_ok (palette: S.t) (g: graph) (f: coloring) :=
 ∀ i j, S.In j (adj g i) →
     (∀ ci, M.find i f = Some ci → S.In ci palette) ∧
     (∀ ci cj, M.find i f = Some ci → M.find j f = Some cj → ci≠cj).
```

## 연습문제: 별 2개, 표준 (adj\_ext)
%%%
tag := "Color-lab316"
number := false
%%%

```coq (links := 36)
Lemma adj_ext: ∀ g i j, E.eq i j → S.eq (adj g i) (adj g j).
(* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 3개, 표준 (in\_colors\_of\_1)
%%%
tag := "Color-lab317"
number := false
%%%

```coq (links := 37)
Lemma in_colors_of_1:
  ∀ i s f c, S.In i s → M.find i f = Some c → S.In c (colors_of f s).
(* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 4개, 표준 (color\_correct)
%%%
tag := "Color-lab318"
number := false
%%%

```coq (links := 38)
Theorem color_correct:
  ∀ palette g,
       no_selfloop g →
       undirected g →
       coloring_ok palette g (color palette g).
(* 여기를 채우세요 *) Admitted.
☐
```

이것으로 알고리즘이 올바르다는 증명을 마칩니다.

# 실제 테스트 사례로 알고리즘 실행해 보기
%%%
tag := "Color-lab319"
file := "Trying-Out-the-Algorithm-on-an-Actual-Test-Case"
number := false
%%%

```coq (links := 39)
Local Open Scope positive.
(* 이제 1,2,3 등은 양의 정수를 나타내는 표기법입니다. *)
(* 색은 세 가지만 써 봅시다 *)
Definition palette: S.t := fold_right S.add S.empty [1; 2; 3].

Definition add_edge (e: (E.t×E.t)) (g: graph) : graph :=
 M.add (fst e) (S.add (snd e) (adj g (fst e)))
  (M.add (snd e) (S.add (fst e) (adj g (snd e))) g).

Definition mk_graph (el: list (E.t×E.t)) :=
  fold_right add_edge (M.empty _) el.

Definition G :=
    mk_graph [ (5,6); (6,2); (5,2); (1,5); (1,2); (2,4); (1,4)].

Compute (S.elements (Mdomain G)). (* = 4; 2; 6; 1; 5 *)

Compute (M.elements (color palette G)). (* = (4, 1); (2, 3); (6, 2); (1, 2); (5, 1) *)
```

이것이 우리 그래프의 색칠입니다. 노드 `4`는 색 `1`로, 노드 `2`는 색 `3`으로, 노드 `6`과 `1`은 `2`로, 노드 `5`는 색 `1`로 칠해졌습니다.

```coq
(* 2026-08-24 09:43 *)
```

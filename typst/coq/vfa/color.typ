// Color: 그래프 색칠: 이 판의 몫. 본문은 /common/vfa/color.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/vfa/color.typ": color-chapter
#show: chapter
#let linked = link-table(read("color.links.tsv"))

#let ids = (
  "Color": <vfa-Color>,
  "준비: 그래프 표현하기": <vfa-Color-lab294>,
  "집합과 맵에 관한 보조정리": <vfa-Color-lab295>,
  "equivlistA": <vfa-Color-lab296>,
  "SortA_equivlistA_eqlistA": <vfa-Color-lab297>,
  "S.remove와 S.elements": <vfa-Color-lab298>,
  "(키,값) 쌍의 리스트": <vfa-Color-lab300>,
  "기수": <vfa-Color-lab303>,
  "이제 그래프 색칠 프로그램을 시작합니다": <vfa-Color-lab310>,
  "종료를 뒷받침하는 몇 가지 증명": <vfa-Color-lab311>,
  "알고리즘의 나머지 부분": <vfa-Color-lab314>,
  "알고리즘의 정확성 증명": <vfa-Color-lab315>,
  "실제 테스트 사례로 알고리즘 실행해 보기": <vfa-Color-lab319>,
)

#let parts = (
  // Color
  // 준비: 그래프 표현하기
  "준비: 그래프 표현하기 1": [
#link(<vfa-Trie>)[Trie] 장에서는 Coq에서 키가 `positive` 수인 효율적인 맵(조회 테이블)을 표현하는 방법을 보았습니다. 그런 트라이는 Coq 표준 라이브러리에 함수형 맵인 `FMaps`로 구현되어 있으며, 우리는 표준 라이브러리의 것을 그대로 사용하겠습니다. `FMaps`는 _부분 함수_, 즉 어떤 `t`에 대해 키를 `option(t)`로 대응시키는 함수를 표현합니다.
],
  "준비: 그래프 표현하기 2": [
키의 효율적인 집합인 `FSets`도 사용합니다. 이것은 키에서 `unit`으로 가는 FMaps로, `None`은 없음을, `Some` `tt`는 있음을 뜻한다고 _생각해도_ 됩니다. 다만 실제 구현은 그보다 조금 더 효율적입니다.
],
  "준비: 그래프 표현하기 3": linked(1)[```coq
From Stdlib Require Import List.
From Stdlib Require Import Setoid. (* 일반화된 재작성 *)
From Stdlib Require Import FSets. (* 효율적인 함수형 집합 *)
From Stdlib Require Import FMaps. (* 효율적인 함수형 맵 *)
From Stdlib Require Import PArith. (* 양의 정수 *)
From VFA Require Import Perm. (* <? 표기법과 bdestruct 택틱을 쓰기 위함 *)
```],
  "준비: 그래프 표현하기 4": [
우리 그래프의 노드에는 양의 정수로 이름을 붙입니다. `FSets`와 `FMaps`는 어떤 원소 타입 위의 집합과 맵에 대한 인터페이스입니다. 그 인스턴스 중 하나가 원소 타입이 `positive`이고, 트라이에서 쉽게 조회할 수 있게 해 주는 특정한 비교 연산자를 갖춘 것입니다. 이 원소 타입을 (그 전순서와 함께) 담은 Coq 모듈이 `PositiveOrderedTypeBits`입니다. 이 모듈 이름을 줄여서 `E`라고 부르겠습니다.
],
  "준비: 그래프 표현하기 5": linked(2)[```coq
Module E := PositiveOrderedTypeBits.
Print Module E.
Print E.t.
```],
  "준비: 그래프 표현하기 6": [
`Module` `Type` `FSetInterface.S`는 "함수형 집합"의 API를 제공합니다. 그 인스턴스 중 하나인 `PositiveSet`은 키가 양의 정수입니다. 이것을 줄여서 `Module` `S`라고 하겠습니다.
],
  "준비: 그래프 표현하기 7": linked(3)[```coq
Module S <: FSetInterface.S := PositiveSet.
Print Module S.
Print S.elt.
```],
  "준비: 그래프 표현하기 8": [
양의 정수 위의 함수형 맵도 마찬가지입니다.
],
  "준비: 그래프 표현하기 9": linked(4)[```coq
Module M <: FMapInterface.S := PositiveMap.
Print Module M.
Print M.E.
```],
  // 집합과 맵에 관한 보조정리
  "집합과 맵에 관한 보조정리 1": [
그래프 색칠 알고리즘에 대해 추론하려면 "유한 맵에서 원소 하나(정의역->치역 바인딩 하나)를 제거하면, 그 결과는 정의역의 원소가 더 적은 새 유한 맵이다" 같은 보조정리를 증명해야 합니다. (당연하죠!) 하지만 이것을 증명하려면 몇 가지 정의와 보조정리를 쌓아 올려야 합니다. 먼저 FMaps에 대해 이미 증명된 성질들을 담은 모듈 몇 개를 가져오는 것부터 시작합시다.
],
  "집합과 맵에 관한 보조정리 2": linked(5)[```coq
Module WF := WFacts_fun E M. (* 맵에 관한 유용한 보조정리 라이브러리 *)
Module WP := WProperties_fun E M. (* 맵에 관한 그 밖의 유용한 것들 *)
Print Module WF.
Print Module WP.

Check E.lt. (*   : positive -> positive -> Prop *)
```],
  "집합과 맵에 관한 보조정리 3": [
`E.lt`는 `positive` 수에 대한 비교 술어입니다. 이것은 보통의 미만 연산자가 _아닙니다_. Positive 트라이가 키를 배열하는 순서와 더 잘 맞는, 다른 순서입니다. 맵과 집합에 관한 몇몇 보조정리를 적용할 때, `E.lt`가 `StrictOrder`(비반사적이고 추이적)이며 동등성에 대한 합동을 보존한다(`eq` `==>` `eq` `==>` `iff`에 대해 `Proper`이다)는 사실이 필요합니다. 여기서 보듯이, 이 사실들은 `M`의 하위 모듈의 하위 모듈의 하위 모듈에서 찾아 꺼내 오기만 하면 됩니다.
],
  "lt_strict": linked(6)[```coq
Lemma lt_strict: StrictOrder E.lt.
Proof. exact M.ME.MO.IsTO.lt_strorder. Qed.

Lemma lt_proper: Proper (eq ==> eq ==> iff) E.lt.
Proof. exact M.ME.MO.IsTO.lt_compat. Qed.
```],
  "집합과 맵에 관한 보조정리 4": [
맵의 정의역은 `Some(_)`로 대응되는 원소들의 집합입니다. 정의역을 계산하려면 `FMaps` 추상 데이터 타입에 딸린 연산인 `M.fold`를 쓰면 됩니다. 이 연산은 맵 `m`, 함수 `f`, 기본값 `b`를 받아 `f` `x₁` `y₁` `(f` `x₂` `y₂` `(f` `x₃` `y₃` `(...` `(f` `xn` `yn` `b)...)))`를 계산합니다. 여기서 `(xi,yi)`는 `m`의 개별 원소입니다. 즉 각 `i`에 대해 `M.find` `xi` `m` `=` `Some` `yi`입니다.
],
  "Mdomain": linked(7)[```coq
Definition Mdomain {A} (m: M.t A) : S.t :=
   M.fold (fun n _ s ⇒ S.add n s) m S.empty.
```],
  "example_map": linked(8)[```coq
Definition example_map : M.t S.t :=
(M.add 3%positive S.empty
  (M.add 9%positive S.empty
   (M.add 2%positive S.empty (M.empty S.t   )))).

Example domain_example_map:
    S.elements (Mdomain example_map) = [2;9;3]%positive.
Proof. compute. reflexivity. Qed.
```],
  "집합과 맵에 관한 보조정리 5": [
=== equivlistA <vfa-Color-lab296>
],
  "집합과 맵에 관한 보조정리 6": ```coq
Print equivlistA. (*
   fun {A : Type} (eqA : A -> A -> Prop) (l l' : list A) =>
            forall x : A, InA eqA x l <-> InA eqA x l'
   : forall {A:Type}, (A->A->Prop) -> list A -> list A -> Prop *)
```,
  "same_mod_10": linked(9)[```coq
Definition same_mod_10 (i j: nat) := i mod 10 = j mod 10.
Example InA_example:  InA same_mod_10 27 [3;17;2].
Proof. right. left. compute. reflexivity. Qed.
```],
  "equivlistA_example": linked(10)[```coq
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
```],
  "집합과 맵에 관한 보조정리 7": [
=== SortA\_equivlistA\_eqlistA <vfa-Color-lab297>
],
  "집합과 맵에 관한 보조정리 8": [
Coq 라이브러리의 정리 `SortA_equivlistA_eqlistA`가 말하는 것이 바로 이것입니다.
],
  "집합과 맵에 관한 보조정리 9": linked(11)[```coq
Check SortA_equivlistA_eqlistA. (*
     : forall (A : Type) (eqA : A -> A -> Prop),
       Equivalence eqA ->
       forall ltA : A -> A -> Prop,
       StrictOrder ltA ->
       Proper (eqA ==> eqA ==> iff) ltA ->
       forall l l' : list A,
       Sorted ltA l ->
       Sorted ltA l' -> equivlistA eqA l l' -> eqlistA eqA l l'  *)
```],
  "집합과 맵에 관한 보조정리 10": [
생각하기 쉽도록 eqA로 보통의 동등성을 써 봅시다. 우리는 "노드" 타입 `E.t` 위의 집합과 맵을 만들 텐데, 이 타입은 그냥 `positive` 타입입니다. 따라서 동치 관계 `E.eq:` `E.t` `→` `E.t` `→` `Prop`은 `eq`와 똑같습니다.
],
  "집합과 맵에 관한 보조정리 11": linked(12)[```coq
Goal E.t = positive. Proof. reflexivity. Qed.
Goal E.eq = @eq positive. Proof. reflexivity. Qed.
```],
  "eqlistA_Eeq_eq": linked(13)[```coq
Lemma eqlistA_Eeq_eq: ∀ al bl, eqlistA E.eq al bl ↔ al=bl.
Proof.
split; intro.
× induction H. reflexivity. unfold E.eq in H. subst. reflexivity.
× subst. induction bl. constructor. constructor.
   unfold E.eq. reflexivity. assumption.
Qed.
```],
  "SortE_equivlistE_eqlistE": linked(14)[```coq
Lemma SortE_equivlistE_eqlistE:
 ∀ al bl, Sorted E.lt al →
                   Sorted E.lt bl →
                   equivlistA E.eq al bl → eqlistA E.eq al bl.
Proof.
  apply SortA_equivlistA_eqlistA; auto.
  apply lt_strict.
  apply lt_proper.
Qed.
```],
  "filter_sortE": linked(15)[```coq
Lemma filter_sortE: ∀ f l,
     Sorted E.lt l → Sorted E.lt (List.filter f l).
Proof.
  apply filter_sort with E.eq; auto.
  apply lt_strict.
  apply lt_proper.
Qed.
```],
  "집합과 맵에 관한 보조정리 12": [
=== S.remove와 S.elements <vfa-Color-lab298>
],
  "집합과 맵에 관한 보조정리 13": [
`FSets` 인터페이스(따라서 우리의 `Module` `S`)는 다음 두 함수를 제공합니다.
],
  "집합과 맵에 관한 보조정리 14": linked(16)[```coq
Check S.remove. (* : S.elt -> S.t -> S.t *)
Check S.elements. (* : S.t -> list S.elt *)
```],
  "집합과 맵에 관한 보조정리 15": [
물론 모듈 `S`에서는 `S.elt=positive`입니다. 양의 정수의 집합이니까요.
],
  "Sremove_elements": linked(17)[```coq
Lemma Sremove_elements:  ∀ (i: E.t) (s: S.t),
  S.In i s →
     S.elements (S.remove i s) =
         List.filter (fun x ⇒ if E.eq_dec x i then false else true) (S.elements s).
Abort. (* 이것을 증명하기 전에 해 둘 준비 작업이 있습니다. *)
```],
  "연습문제 Sremove_elements": body => [
==== 연습문제: 별 3개, 표준 (Sremove\_elements) <vfa-Color-lab299>

#body
],
  "Proper_eq_eq": linked(18)[```coq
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
```],
  // (키,값) 쌍의 리스트
  "(키,값) 쌍의 리스트 1": [
양의 정수에서 타입 A로 가는 유한 맵의 원소들(즉 `M.t` `A`의 `M.elements`)은 `(positive×A)` 쌍의 리스트입니다.
],
  "(키,값) 쌍의 리스트 2": linked(19)[```coq
Check M.elements. (*  : forall A : Type, M.t A -> list (positive * A) *)
```],
  "연습문제 InA_map_fst_key": body => [
==== 연습문제: 별 2개, 표준 (InA\_map\_fst\_key) <vfa-Color-lab301>

#body
],
  "InA_map_fst_key": linked(20)[```coq
Lemma InA_map_fst_key:
 ∀ A j l,
 InA E.eq j (map (@fst M.E.t A) l) ↔ ∃ e, InA (@M.eq_key_elt A) (j,e) l.
(* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 Sorted_lt_key": body => [
==== 연습문제: 별 3개, 표준 (Sorted\_lt\_key) <vfa-Color-lab302>

#body
],
  "(키,값) 쌍의 리스트 3": [
함수 `M.lt_key`는 `M.elements` 리스트의 두 원소, 즉 `positive×A` 타입의 두 쌍을 비교하는데, 그냥 첫 번째 원소끼리 `E.lt`로 비교합니다. 따라서 (`list(positive×A)` 타입의) 원소 리스트가 `M.lt_key`에 대해 `Sorted`일 필요충분조건은 그 리스트의 첫 번째 원소들의 리스트가 `E.lt`에 대해 `Sorted`인 것입니다.
],
  "Sorted_lt_key": linked(21)[```coq
Lemma Sorted_lt_key:
  ∀ A (al: list (positive×A)),
   Sorted (@M.lt_key A) al ↔  Sorted E.lt (map (@fst positive A) al).
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```],
  // 기수
  "연습문제 cardinal_map": body => [
==== 연습문제: 별 4개, 표준 (cardinal\_map) <vfa-Color-lab304>

#body
],
  "cardinal_map": linked(22)[```coq
Lemma cardinal_map:  ∀ A B (f: A → B) g,
     M.cardinal (M.map f g) = M.cardinal g.
```],
  "기수 1": linked(23)[```coq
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
```],
  "연습문제 Sremove_cardinal_less": body => [
==== 연습문제: 별 4개, 표준 (Sremove\_cardinal\_less) <vfa-Color-lab305>

#body
],
  "Sremove_cardinal_less": linked(24)[```coq
Lemma Sremove_cardinal_less: ∀ i s,
        S.In i s →    S.cardinal (S.remove i s) < S.cardinal s.
Proof.
intros.
repeat rewrite S.cardinal_1.
generalize (Sremove_elements _ _ H); intro.
rewrite H₀; clear H₀.
(* 여기를 채우세요 *) Admitted.
☐
```],
  "specialize_SortA_equivlistA_eqlistA": linked(25)[```coq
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
```],
  "연습문제 Mremove_elements": body => [
==== 연습문제: 별 4개, 표준 (Mremove\_elements) <vfa-Color-lab306>

#body
],
  "Mremove_elements": linked(26)[```coq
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
```],
  "연습문제 Mremove_cardinal_less": body => [
==== 연습문제: 별 3개, 표준 (Mremove\_cardinal\_less) <vfa-Color-lab307>

#body
],
  "Mremove_cardinal_less": linked(27)[```coq
Lemma Mremove_cardinal_less: ∀ A i (s: M.t A), M.In i s →
        M.cardinal (M.remove i s) < M.cardinal s.
```],
  "기수 2": ```coq
(* 여기를 채우세요 *) Admitted.
☐
```,
  "연습문제 two_little_lemmas": body => [
==== 연습문제: 별 2개, 표준 (two\_little\_lemmas) <vfa-Color-lab308>

#body
],
  "fold_right_rev_left": linked(28)[```coq
Lemma fold_right_rev_left:
  ∀ (A B: Type) (f: A → B → A) (l: list B) (i: A),
  fold_left f l i = fold_right (fun x y ⇒ f y x) i (rev l).
(* 여기를 채우세요 *) Admitted.

Lemma Snot_in_empty: ∀ n, ¬ S.In n S.empty.
(* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 Sin_domain": body => [
==== 연습문제: 별 3개, 표준 (Sin\_domain) <vfa-Color-lab309>

#body
],
  "Sin_domain": linked(29)[```coq
Lemma Sin_domain: ∀ A n (g: M.t A), S.In n (Mdomain g) ↔ M.In n g.
```],
  "기수 3": [
`Mdomain`의 정의에 쓰인 `M.fold`에 대해 추론할 때는 `WP.fold_rec_bis` 정리가 유용합니다.
],
  "기수 4": ```coq
(* 여기를 채우세요 *) Admitted.
☐
```,
  // 이제 그래프 색칠 프로그램을 시작합니다
  "node": linked(30)[```coq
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
```],
  "low_deg": linked(31)[```coq
Definition low_deg (K: nat) (n: node) (adj: nodeset) : bool := S.cardinal adj <? K.

Definition remove_node (n: node) (g: graph) : graph :=
  M.map (S.remove n) (M.remove n g).
```],
  // 종료를 뒷받침하는 몇 가지 증명
  "종료를 뒷받침하는 몇 가지 증명 1": [
실제로 `Function`을 정의하기 전에, 알고리즘의 종료와 관련된 보조정리 몇 개를 증명해야 합니다.
],
  "연습문제 subset_nodes_sub": body => [
==== 연습문제: 별 3개, 표준 (subset\_nodes\_sub) <vfa-Color-lab312>

#body
],
  "subset_nodes_sub": linked(32)[```coq
Lemma subset_nodes_sub:  ∀ P g, S.Subset (subset_nodes P g) (nodes g).
(* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 select_terminates": body => [
==== 연습문제: 별 3개, 표준 (select\_terminates) <vfa-Color-lab313>

#body
],
  "select_terminates": linked(33)[```coq
Lemma select_terminates:
  ∀ (K: nat) (g : graph) (n : S.elt),
   S.choose (subset_nodes (low_deg K) g) = Some n →
   M.cardinal (remove_node n g) < M.cardinal g.
(* 여기를 채우세요 *) Admitted.
☐
```],
  // 알고리즘의 나머지 부분
  "select": linked(34)[```coq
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
```],
  // 알고리즘의 정확성 증명
  "coloring_ok": linked(35)[```coq
Definition coloring_ok (palette: S.t) (g: graph) (f: coloring) :=
 ∀ i j, S.In j (adj g i) →
     (∀ ci, M.find i f = Some ci → S.In ci palette) ∧
     (∀ ci cj, M.find i f = Some ci → M.find j f = Some cj → ci≠cj).
```],
  "연습문제 adj_ext": body => [
=== 연습문제: 별 2개, 표준 (adj\_ext) <vfa-Color-lab316>

#body
],
  "adj_ext": linked(36)[```coq
Lemma adj_ext: ∀ g i j, E.eq i j → S.eq (adj g i) (adj g j).
(* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 in_colors_of_1": body => [
=== 연습문제: 별 3개, 표준 (in\_colors\_of\_1) <vfa-Color-lab317>

#body
],
  "in_colors_of_1": linked(37)[```coq
Lemma in_colors_of_1:
  ∀ i s f c, S.In i s → M.find i f = Some c → S.In c (colors_of f s).
(* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 color_correct": body => [
=== 연습문제: 별 4개, 표준 (color\_correct) <vfa-Color-lab318>

#body
],
  "color_correct": linked(38)[```coq
Theorem color_correct:
  ∀ palette g,
       no_selfloop g →
       undirected g →
       coloring_ok palette g (color palette g).
(* 여기를 채우세요 *) Admitted.
☐
```],
  // 실제 테스트 사례로 알고리즘 실행해 보기
  "palette": linked(39)[```coq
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
```],
  "실제 테스트 사례로 알고리즘 실행해 보기 1": [
이것이 우리 그래프의 색칠입니다. 노드 `4`는 색 `1`로, 노드 `2`는 색 `3`으로, 노드 `6`과 `1`은 `2`로, 노드 `5`는 색 `1`로 칠해졌습니다.
],
  "실제 테스트 사례로 알고리즘 실행해 보기 2": ```coq
(* 2026-08-24 09:43 *)
```,
)

#color-chapter(..side(ids, parts))

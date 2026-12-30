// Rel: 관계의 성질: 이 판의 몫. 본문은 /common/lf/rel.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/lf/rel.typ": rel
#show: chapter
#let linked = link-table(read("rel.links.tsv"))

#let ids = (
  "Rel": <lf-Rel>,
  "관계": <lf-Rel-lab405>,
  "기본 성질": <lf-Rel-lab406>,
  "부분 함수": <lf-Rel-lab407>,
  "반사적 관계": <lf-Rel-lab410>,
  "추이적 관계": <lf-Rel-lab411>,
  "대칭적 관계와 반대칭적 관계": <lf-Rel-lab417>,
  "동치 관계": <lf-Rel-lab421>,
  "부분 순서와 원순서": <lf-Rel-lab422>,
  "반사 추이 폐포": <lf-Rel-lab423>,
  "IndProp": <lf-IndProp>,
)

#let parts = (
  // Rel
  "Rel 1": [
이 짧은 (선택 사항인) 장에서는 Rocq에서 이항 관계에 관한 몇 가지 기본 정의와 정리를 전개합니다. 핵심 정의는 실제로 쓰이는 곳(_Programming Language Foundations_의 #xlink(<plf-Smallstep>)[Smallstep] 장)에서 다시 나오므로, 이런 개념에 이미 익숙한 독자는 이 장을 훑어보기만 하거나 건너뛰어도 괜찮습니다. 하지만 관계는 Rocq의 기본 추론 기능을 능숙하게 다루는 연습을 하기에도 좋은 소재이므로, `IndProp` 장을 마친 직후에 이 내용을 살펴보는 것도 도움이 될 것입니다.
],
  "Rel 2": linked(1)[```coq
Set Warnings "-notation-overridden".
From LF Require Export IndProp.
```],
  // 관계
  "relation": linked(2)[```coq
Definition relation (X: Type) := X → X → Prop.
```],
  "관계 1": [
조금 혼란스럽게도, Rocq 표준 라이브러리는 "관계"라는 일반적인 용어를 이 개념의 특정한 한 경우를 가리키는 데 가져다 씁니다. 라이브러리와 일관성을 유지하기 위해 우리도 똑같이 하겠습니다. 따라서 앞으로 Rocq 식별자 `relation`은 언제나 어떤 집합 _위의_ (그 집합과 자기 자신 사이의) 이항 관계를 가리킵니다. 반면 일상적인 수학 영어에서 "관계(relation)"라는 말은 이 특정한 개념을 가리킬 수도 있고, 서로 다를 수도 있는 임의 개수의 집합들 사이의 관계라는 더 일반적인 개념을 가리킬 수도 있습니다. 어느 쪽을 뜻하는지는 언제나 논의의 맥락에서 분명히 드러날 것입니다.
],
  "관계 2": linked(3)[```coq
Print le.
(* ====> Inductive le (n : nat) : nat -> Prop :=
             le_n : n <= n
           | le_S : forall m : nat, n <= m -> n <= S m *)
Check le : nat → nat → Prop.
Check le : relation nat.
```],
  "관계 3": [
(왜 `Inductive` `le` `:` `relation` `nat...`로 시작하지 않고 이렇게 썼을까요? 첫 번째 `nat`을 `:`의 왼쪽에 두고 싶었기 때문입니다. 그렇게 하면 Rocq가 `≤`에 관해 추론할 때 쓰기에 조금 더 좋은 귀납 원리를 만들어 줍니다.)
],
  // 기본 성질
  // 부분 함수
  "partial_function": linked(4)[```coq
Definition partial_function {X: Type} (R: relation X) :=
  ∀ x y₁ y₂ : X, R x y₁ → R x y₂ → y₁ = y₂.
```],
  "next_nat": linked(5)[```coq
Inductive next_nat : nat → nat → Prop :=
  | nn n : next_nat n (S n).

Check next_nat : relation nat.

Theorem next_nat_partial_function :
  partial_function next_nat.
Proof.
  unfold partial_function.
  intros x y₁ y₂ H₁ H₂.
  inversion H₁. inversion H₂.
  reflexivity. Qed.
```],
  "le_not_a_partial_function": linked(6)[```coq
Theorem le_not_a_partial_function :
  ¬ (partial_function le).
Proof.
  unfold not. unfold partial_function. intros Hc.
  assert (0 = 1) as Nonsense. {
    apply Hc with (x := 0).
    - apply le_n.
    - apply le_S. apply le_n. }
  discriminate Nonsense. Qed.
```],
  "연습문제 total_relation_not_partial_function": body => [
==== 연습문제: 별 2개, 표준, 선택 (total\_relation\_not\_partial\_function) <lf-Rel-lab408>

#body
],
  "total_relation": linked(7)[```coq
Inductive total_relation : nat → nat → Prop :=
  (* 여기를 채우세요 *)
.

Theorem total_relation_not_partial_function :
  ¬ (partial_function total_relation).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 empty_relation_partial_function": body => [
==== 연습문제: 별 2개, 표준, 선택 (empty\_relation\_partial\_function) <lf-Rel-lab409>

#body
],
  "empty_relation": linked(8)[```coq
Inductive empty_relation : nat → nat → Prop :=
  (* 여기를 채우세요 *)
.

Theorem empty_relation_partial_function :
  partial_function empty_relation.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  // 반사적 관계
  "reflexive": linked(9)[```coq
Definition reflexive {X: Type} (R: relation X) :=
  ∀ a : X, R a a.

Theorem le_reflexive :
  reflexive le.
Proof.
  unfold reflexive. intros n. apply le_n. Qed.
```],
  // 추이적 관계
  "transitive": linked(10)[```coq
Definition transitive {X: Type} (R: relation X) :=
  ∀ a b c : X, (R a b) → (R b c) → (R a c).

Theorem le_trans :
  transitive le.
Proof.
  intros n m o Hnm Hmo.
  induction Hmo.
  - (* le_n *) apply Hnm.
  - (* le_S *) apply le_S. apply IHHmo. Qed.

Theorem lt_trans:
  transitive lt.
Proof.
  unfold lt. unfold transitive.
  intros n m o Hnm Hmo.
  apply le_S in Hnm.
  apply le_trans with (a := (S n)) (b := (S m)) (c := o).
  apply Hnm.
  apply Hmo. Qed.
```],
  "연습문제 le_trans_hard_way": body => [
==== 연습문제: 별 2개, 표준, 선택 (le\_trans\_hard\_way) <lf-Rel-lab412>

#body
],
  "lt_trans'": linked(11)[```coq
Theorem lt_trans' :
  transitive lt.
Proof.
  (* m이 o보다 작다는 증거에 대한 귀납법으로 증명하세요. *)
  unfold lt. unfold transitive.
  intros n m o Hnm Hmo.
  induction Hmo as [| m' Hm'o].
    (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 lt_trans''": body => [
==== 연습문제: 별 2개, 표준, 선택 (lt\_trans'') <lf-Rel-lab413>

#body

☐
],
  "lt_trans''": linked(12)[```coq
Theorem lt_trans'' :
  transitive lt.
Proof.
  unfold lt. unfold transitive.
  intros n m o Hnm Hmo.
  induction o as [| o'].
  (* 여기를 채우세요 *) Admitted.
```],
  "le_Sn_le": linked(13)[```coq
Theorem le_Sn_le : ∀ n m, S n ≤ m → n ≤ m.
Proof.
  intros n m H. apply le_trans with (S n).
  - apply le_S. apply le_n.
  - apply H.
Qed.
```],
  "연습문제 le_S_n": body => [
==== 연습문제: 별 1개, 표준, 선택 (le\_S\_n) <lf-Rel-lab414>

#body
],
  "le_S_n": linked(14)[```coq
Theorem le_S_n : ∀ n m,
  (S n ≤ S m) → (n ≤ m).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 le_Sn_n_inf": body => [
==== 연습문제: 별 2개, 표준, 선택 (le\_Sn\_n\_inf) <lf-Rel-lab415>

#body
],
  "추이적 관계 1": [
정리: 모든 `n`에 대해 `¬` `(S` `n` `≤` `n)`입니다.
],
  "추이적 관계 2": ```coq
    (* 여기를 채우세요 *)
☐
```,
  "연습문제 le_Sn_n": body => [
==== 연습문제: 별 1개, 표준, 선택 (le\_Sn\_n) <lf-Rel-lab416>

#body
],
  "le_Sn_n": linked(15)[```coq
Theorem le_Sn_n : ∀ n,
  ¬ (S n ≤ n).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "추이적 관계 3": [
반사성과 추이성은 이후 장들에서 필요한 주요 개념입니다. 하지만 Rocq에서 관계를 다루는 연습을 조금 더 해 보기 위해 흔히 쓰이는 다른 성질 몇 가지도 살펴봅시다\...
],
  // 대칭적 관계와 반대칭적 관계
  "symmetric": linked(16)[```coq
Definition symmetric {X: Type} (R: relation X) :=
  ∀ a b : X, (R a b) → (R b a).
```],
  "연습문제 le_not_symmetric": body => [
==== 연습문제: 별 2개, 표준, 선택 (le\_not\_symmetric) <lf-Rel-lab418>

#body
],
  "le_not_symmetric": linked(17)[```coq
Theorem le_not_symmetric :
  ¬ (symmetric le).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "antisymmetric": linked(18)[```coq
Definition antisymmetric {X: Type} (R: relation X) :=
  ∀ a b : X, (R a b) → (R b a) → a = b.
```],
  "연습문제 le_antisymmetric": body => [
==== 연습문제: 별 2개, 표준, 선택 (le\_antisymmetric) <lf-Rel-lab419>

#body
],
  "le_antisymmetric": linked(19)[```coq
Theorem le_antisymmetric :
  antisymmetric le.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 le_step": body => [
==== 연습문제: 별 2개, 표준, 선택 (le\_step) <lf-Rel-lab420>

#body
],
  "le_step": linked(20)[```coq
Theorem le_step : ∀ n m p,
  n < m →
  m ≤ S p →
  n ≤ p.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  // 동치 관계
  "equivalence": linked(21)[```coq
Definition equivalence {X:Type} (R: relation X) :=
  (reflexive R) ∧ (symmetric R) ∧ (transitive R).
```],
  // 부분 순서와 원순서
  "부분 순서와 원순서 1": [
반사적이고 _반_대칭적이며 추이적인 관계를 _부분 순서_(partial order)라고 합니다. Rocq 표준 라이브러리에서는 줄여서 그냥 "순서(order)"라고 부릅니다.
],
  "order": linked(22)[```coq
Definition order {X:Type} (R: relation X) :=
  (reflexive R) ∧ (antisymmetric R) ∧ (transitive R).
```],
  "preorder": linked(23)[```coq
Definition preorder {X:Type} (R: relation X) :=
  (reflexive R) ∧ (transitive R).

Theorem le_order :
  order le.
Proof.
  unfold order. split.
    - (* refl *) apply le_reflexive.
    - split.
      + (* antisym *) apply le_antisymmetric.
      + (* transitive. *) apply le_trans. Qed.
```],
  // 반사 추이 폐포
  "반사 추이 폐포 1": [
관계 `R`의 _반사 추이 폐포_(reflexive, transitive closure)란 `R`을 포함하면서 반사적이고 추이적이기도 한 가장 작은 관계입니다. 형식적으로는 Rocq 표준 라이브러리의 Relations 모듈에 다음과 같이 정의되어 있습니다.
],
  "clos_refl_trans": linked(24)[```coq
Inductive clos_refl_trans {A: Type} (R: relation A) : relation A :=
  | rt_step x y (H : R x y) : clos_refl_trans R x y
  | rt_refl x : clos_refl_trans R x x
  | rt_trans x y z
        (Hxy : clos_refl_trans R x y)
        (Hyz : clos_refl_trans R y z) :
        clos_refl_trans R x z.
```],
  "next_nat_closure_is_le": linked(25)[```coq
Theorem next_nat_closure_is_le : ∀ n m,
  (n ≤ m) ↔ ((clos_refl_trans next_nat) n m).
Proof.
  intros n m. split.
  - (* -> *)
    intro H. induction H.
    + (* le_n *) apply rt_refl.
    + (* le_S *)
      apply rt_trans with m. apply IHle. apply rt_step.
      apply nn.
  - (* <- *)
    intro H. induction H.
    + (* rt_step *) inversion H. apply le_S. apply le_n.
    + (* rt_refl *) apply le_n.
    + (* rt_trans *)
      apply le_trans with y.
      apply IHclos_refl_trans1.
      apply IHclos_refl_trans2. Qed.
```],
  "clos_refl_trans_1n": linked(26)[```coq
Inductive clos_refl_trans_1n {A : Type}
                             (R : relation A) (x : A)
                             : A → Prop :=
  | rt1n_refl : clos_refl_trans_1n R x x
  | rt1n_trans (y z : A)
      (Hxy : R x y) (Hrest : clos_refl_trans_1n R y z) :
      clos_refl_trans_1n R x z.
```],
  "rsc_R": linked(27)[```coq
Lemma rsc_R : ∀ (X:Type) (R:relation X) (x y : X),
  R x y → clos_refl_trans_1n R x y.
Proof.
  intros X R x y H.
  apply rt1n_trans with y. apply H. apply rt1n_refl. Qed.
```],
  "연습문제 rsc_trans": body => [
=== 연습문제: 별 2개, 표준, 선택 (rsc\_trans) <lf-Rel-lab424>

#body
],
  "rsc_trans": linked(28)[```coq
Lemma rsc_trans :
  ∀ (X:Type) (R: relation X) (x y z : X),
      clos_refl_trans_1n R x y  →
      clos_refl_trans_1n R y z →
      clos_refl_trans_1n R x z.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 rtc_rsc_coincide": body => [
=== 연습문제: 별 3개, 표준, 선택 (rtc\_rsc\_coincide) <lf-Rel-lab425>

#body
],
  "rtc_rsc_coincide": linked(29)[```coq
Theorem rtc_rsc_coincide :
  ∀ (X:Type) (R: relation X) (x y : X),
    clos_refl_trans R x y ↔ clos_refl_trans_1n R x y.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "반사 추이 폐포 2": ```coq
(* 2026-08-24 09:55 *)
```,
)

#rel(..side(ids, parts))

// Wand: 마법 지팡이와 그 밖의 연산자: 이 판의 몫. 본문은 /common/slf/wand.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/slf/wand.typ": wand
#show: chapter
#let linked = link-table(read("wand.links.tsv"))

#let ids = (
  "Wand": <slf-Wand>,
  "첫 번째 훑어보기": <slf-Wand-lab240>,
  "hforall 연산자의 정의": <slf-Wand-lab241>,
  "hor 연산자의 정의": <slf-Wand-lab242>,
  "hand 연산자의 정의": <slf-Wand-lab246>,
  "마법 지팡이 연산자의 정의: hwand": <slf-Wand-lab249>,
  "hwand의 정의": <slf-Wand-lab250>,
  "hwand의 특성 동치": <slf-Wand-lab251>,
  "hwand의 추가 성질": <slf-Wand-lab252>,
  "사후 조건용 마법 지팡이 연산자의 정의: qwand": <slf-Wand-lab259>,
  "xsimpl을 이용한 마법 지팡이 단순화": <slf-Wand-lab262>,
  "모든 분리 논리 연산자 요약": <slf-Wand-lab263>,
  "분기 프레임 규칙": <slf-Wand-lab264>,
  "더 자세한 내용": <slf-Wand-lab265>,
  "분기 프레임 규칙의 이점": <slf-Wand-lab266>,
  "그럴듯하지만 거짓인 마법 지팡이의 성질들": <slf-Wand-lab267>,
  "선택 사항": <slf-Wand-lab268>,
  "마법 지팡이의 여러 정의 사이의 동치": <slf-Wand-lab269>,
  "사후 조건용 마법 지팡이에 대한 동치 결과": <slf-Wand-lab270>,
  "역사적 배경": <slf-Wand-lab271>,
)

#let parts = (
  // Wand
  "Wand 1": linked(1)[```coq
Set Implicit Arguments.
From SLF Require Import LibSepReference.
From SLF Require Repr.
Close Scope trm_scope.

Implicit Types h : heap.
Implicit Types P : Prop.
Implicit Types H : hprop.
Implicit Types Q : val→hprop.
```],
  // 첫 번째 훑어보기
  // hforall 연산자의 정의
  "hforall 연산자의 정의 1": linked(2)[```coq
Module Hforall.
```],
  "hforall": linked(3)[```coq
Definition hforall (A : Type) (J : A → hprop) : hprop :=
  fun h ⇒ ∀ x, J x h.

Notation "'\forall' x₁ .. xn , H" :=
  (hforall (fun x₁ ⇒ .. (hforall (fun xn ⇒ H)) ..))
  (at level 39, x₁ binder, H at level 50, right associativity,
   format "'[' '\forall' '/ '  x₁  ..  xn , '/ '  H ']'").
```],
  "hforall_intro": linked(4)[```coq
Lemma hforall_intro : ∀ A (J:A→hprop) h,
  (∀ x, J x h) →
  (hforall J) h.
Proof using. introv M. applys* M. Qed.

Lemma hforall_inv : ∀ A (J:A→hprop) h,
  (hforall J) h →
  ∀ x, J x h.
Proof using. introv M. applys* M. Qed.
```],
  "himpl_hforall_r": linked(5)[```coq
Lemma himpl_hforall_r : ∀ A (J:A→hprop) H,
  (∀ x, H ==> J x) →
  H ==> (\∀ x, J x).
Proof using. introv M. intros h K x. apply¬M. Qed.
```],
  "hforall_specialize": linked(6)[```coq
Lemma hforall_specialize : ∀ A (v:A) (J:A→hprop),
  (\∀ x, J x) ==> (J v).
Proof using. intros. intros h K. apply* K. Qed.
```],
  "himpl_hforall_l": linked(7)[```coq
Lemma himpl_hforall_l : ∀ A (v:A) (J:A→hprop) H,
  J v ==> H →
  (\∀ x, J x) ==> H.
Proof using. introv M. applys himpl_trans_r M. applys hforall_specialize. Qed.
```],
  "triple_hforall": linked(8)[```coq
Lemma triple_hforall : ∀ A (v:A) t (J:A→hprop) Q,
  triple t (J v) Q →
  triple t (\∀ x, J x) Q.
Proof.
  introv M. applys triple_conseq M.
  { applys hforall_specialize. }
  { applys qimpl_refl. }
Qed.

End Hforall.
```],
  // hor 연산자의 정의
  "hor 연산자의 정의 1": linked(9)[```coq
Module Hor.
```],
  "hor'": linked(10)[```coq
Definition hor' (H₁ H₂ : hprop) : hprop :=
  fun h ⇒ H₁ h ∨ H₂ h.
```],
  "hor": linked(11)[```coq
Definition hor (H₁ H₂ : hprop) : hprop :=
  \∃ (b:bool), if b then H₁ else H₂.
```],
  "연습문제 hor_eq_hor'": body => [
==== 연습문제: 별 3개, 표준, 선택 (hor\_eq\_hor') <slf-Wand-lab243>

#body
],
  "hor_eq_hor'": linked(12)[```coq
Lemma hor_eq_hor' :
  hor = hor'.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "himpl_hor_r_l": linked(13)[```coq
Lemma himpl_hor_r_l : ∀ H₁ H₂,
  H₁ ==> hor H₁ H₂.
Proof using. intros. unfolds hor. ∃* true. Qed.

Lemma himpl_hor_r_r : ∀ H₁ H₂,
  H₂ ==> hor H₁ H₂.
Proof using. intros. unfolds hor. ∃* false. Qed.
```],
  "himpl_hor_r_l_trans": linked(14)[```coq
Lemma himpl_hor_r_l_trans : ∀ H₁ H₂ H₃,
  H₃ ==> H₁ →
  H₃ ==> hor H₁ H₂.
Proof using. introv W. applys himpl_trans W. applys himpl_hor_r_l. Qed.

Lemma himpl_hor_r_r_trans : ∀ H₁ H₂ H₃,
  H₃ ==> H₂ →
  H₃ ==> hor H₁ H₂.
Proof using. introv W. applys himpl_trans W. applys himpl_hor_r_r. Qed.
```],
  "himpl_hor_l": linked(15)[```coq
Lemma himpl_hor_l : ∀ H₁ H₂ H₃,
  H₁ ==> H₃ →
  H₂ ==> H₃ →
  hor H₁ H₂ ==> H₃.
Proof using.
  introv M₁ M₂. unfolds hor. applys himpl_hexists_l. intros b. case_if*.
Qed.
```],
  "if_neg": linked(16)[```coq
Lemma if_neg : ∀ (b:bool) A (X Y:A),
  (if b then X else Y) = (if neg b then Y else X).
Proof using. intros. case_if*. Qed.
```],
  "연습문제 hor_comm": body => [
==== 연습문제: 별 2개, 표준, 특히 유용 (hor\_comm) <slf-Wand-lab244>

#body
],
  "hor_comm": linked(17)[```coq
Lemma hor_comm : ∀ H₁ H₂,
  hor H₁ H₂ = hor H₂ H₁.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "hor 연산자의 정의 2": linked(18)[```coq
Module HorExample.
Import Repr.
Implicit Types q : loc.
```],
  "연습문제 hor_comm 2": body => [
==== 연습문제: 별 4개, 표준, 특히 유용 (hor\_comm) <slf-Wand-lab245>

#body
],
  "MList_using_hor": linked(19)[```coq
Lemma MList_using_hor : ∀ L p,
  MList L p =
     hor (\[L = nil ∧ p = null])
         (\∃ x q L', \[L = x::L']
                       \* (p ~~~>`{ head := x; tail := q})
                       \* (MList L' q)).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "hor 연산자의 정의 3": linked(20)[```coq
End HorExample.
End Hor.
```],
  // hand 연산자의 정의
  "hand 연산자의 정의 1": linked(21)[```coq
Module Hand.
Import Hforall Hor.
```],
  "hand 연산자의 정의 2": [
힙 술어 `hand` `H₁` `H₂`는 `H₁`을 만족하면서 동시에 `H₂`도 만족하는 하나의 힙을 기술합니다. 다시 말해, 힙 술어 `hand` `H₁` `H₂`는 논리합 연산자 `P₁` `∧` `P₂`를 `Prop`에서 `hprop`으로 끌어올린 것입니다. 힙 술어 `hand`는 힙에 대한 함수로 직접 정의할 수도 있습니다.
],
  "hand'": linked(22)[```coq
Definition hand' (H₁ H₂ : hprop) : hprop :=
  fun h ⇒ H₁ h ∧ H₂ h.
```],
  "hand": linked(23)[```coq
Definition hand (H₁ H₂ : hprop) : hprop :=
  \∀ (b:bool), if b then H₁ else H₂.
```],
  "연습문제 hand_eq_hand'": body => [
==== 연습문제: 별 2개, 표준, 특히 유용 (hand\_eq\_hand') <slf-Wand-lab247>

#body
],
  "hand_eq_hand'": linked(24)[```coq
Lemma hand_eq_hand' :
  hand = hand'.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "himpl_hand_l_r": linked(25)[```coq
Lemma himpl_hand_l_r : ∀ H₁ H₂,
  hand H₁ H₂ ==> H₁.
Proof using. intros. unfolds hand. applys* himpl_hforall_l true. Qed.

Lemma himpl_hand_l_l : ∀ H₁ H₂,
  hand H₁ H₂ ==> H₂.
Proof using. intros. unfolds hand. applys* himpl_hforall_l false. Qed.

Lemma himpl_hand_r : ∀ H₁ H₂ H₃,
  H₃ ==> H₁ →
  H₃ ==> H₂ →
  H₃ ==> hand H₁ H₂.
Proof using. introv M₁ M₂ Hh. intros b. case_if*. Qed.
```],
  "연습문제 hand_comm": body => [
==== 연습문제: 별 1개, 표준, 특히 유용 (hand\_comm) <slf-Wand-lab248>

#body
],
  "hand 연산자의 정의 3": [
`hand`가 대칭적임을 증명하세요. 힌트: `hprop_op_comm`과 `rewrite` `if_neg`를 사용하거나, `hand`에서 나오는 불리언 값에 대해 경우 분석을 하세요.
],
  "hand_comm": linked(26)[```coq
Lemma hand_comm : ∀ H₁ H₂,
  hand H₁ H₂ = hand H₂ H₁.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "hand 연산자의 정의 4": linked(27)[```coq
End Hand.
```],
  // 마법 지팡이 연산자의 정의: hwand
  "마법 지팡이 연산자의 정의: hwand 1": linked(28)[```coq
Module Hwand.
```],
  // hwand의 정의
  "hwand의 정의 1": ```coq
H₁ \* (H₁ \−∗ H₂) ==> H₂.
```,
  "hwand'": linked(29)[```coq
Definition hwand' (H₁ H₂:hprop) : hprop :=
  fun h ⇒ ∀ h', Fmap.disjoint h h' → H₁ h' → H₂ (h \u h').
```],
  "hwand": linked(30)[```coq
Definition hwand (H₁ H₂:hprop) : hprop :=
  \∃ H₀, H₀ \* \[ H₁ \* H₀ ==> H₂ ].

Notation "H₁ \−∗ H₂" := (hwand H₁ H₂) (at level 43, right associativity).
```],
  // hwand의 특성 동치
  "hwand_equiv": linked(31)[```coq
Lemma hwand_equiv : ∀ H₀ H₁ H₂,
  (H₀ ==> H₁ \−∗ H₂) ↔ (H₁ \* H₀ ==> H₂).
Proof using.
  unfold hwand. iff M.
  { xchange M. intros H N. xchange N. }
  { xsimpl H₀. xchange M. }
Qed.
```],
  "himpl_hwand_r": linked(32)[```coq
Lemma himpl_hwand_r : ∀ H₀ H₁ H₂,
  (H₁ \* H₀) ==> H₂ →
  H₀ ==> (H₁ \−∗ H₂).
Proof using. introv M. applys hwand_equiv. applys M. Qed.
```],
  "himpl_hwand_r_inv": linked(33)[```coq
Lemma himpl_hwand_r_inv : ∀ H₀ H₁ H₂,
  H₀ ==> (H₁ \−∗ H₂) →
  (H₁ \* H₀) ==> H₂.
Proof using. introv M. applys hwand_equiv. applys M. Qed.
```],
  "hwand_cancel": linked(34)[```coq
Lemma hwand_cancel : ∀ H₁ H₂,
  H₁ \* (H₁ \−∗ H₂) ==> H₂.
Proof using. intros. applys himpl_hwand_r_inv. applys himpl_refl. Qed.

Arguments hwand_cancel : clear implicits.
```],
  // hwand의 추가 성질
  "hwand_himpl": linked(35)[```coq
Lemma hwand_himpl : ∀ H₁ H₁' H₂ H₂',
  H₁' ==> H₁ →
  H₂ ==> H₂' →
  (H₁ \−∗ H₂) ==> (H₁' \−∗ H₂').
Proof using.
  introv M₁ M₂. applys himpl_hwand_r. xchange M₁.
  xchange (hwand_cancel H₁ H₂). applys M₂.
Qed.
```],
  "hwand_trans_elim": linked(36)[```coq
Lemma hwand_trans_elim : ∀ H₁ H₂ H₃,
  (H₁ \−∗ H₂) \* (H₂ \−∗ H₃) ==> (H₁ \−∗ H₃).
Proof using.
  intros. applys himpl_hwand_r. xchange (hwand_cancel H₁ H₂).
Qed.
```],
  "himpl_hempty_hwand_same": linked(37)[```coq
Lemma himpl_hempty_hwand_same : ∀ H,
  \[] ==> (H \−∗ H).
Proof using. intros. apply himpl_hwand_r. xsimpl. Qed.
```],
  "hwand_hempty_l": linked(38)[```coq
Lemma hwand_hempty_l : ∀ H,
  (\[] \−∗ H) = H.
Proof using.
  intros. unfold hwand. xsimpl.
  { intros H₀ M. xchange M. }
  { xsimpl. }
Qed.
```],
  "연습문제 hwand_hpure_l": body => [
===== 연습문제: 별 2개, 표준, 특히 유용 (hwand\_hpure\_l) <slf-Wand-lab253>

#body
],
  "hwand_hpure_l": linked(39)[```coq
Lemma hwand_hpure_l : ∀ P H,
  P →
  (\[P] \−∗ H) = H.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "himpl_hwand_hpure_r": linked(40)[```coq
Lemma himpl_hwand_hpure_r : ∀ H₁ H₂ P,
  (P → H₁ ==> H₂) →
  H₁ ==> (\[P] \−∗ H₂).
Proof using. introv M. applys himpl_hwand_r. xsimpl. applys M. Qed.
```],
  "연습문제 himpl_hwand_hpure_lr": body => [
===== 연습문제: 별 2개, 표준, 선택 (himpl\_hwand\_hpure\_lr) <slf-Wand-lab254>

#body
],
  "himpl_hwand_hpure_lr": linked(41)[```coq
Lemma himpl_hwand_hpure_lr : ∀ (P₁ P₂:Prop),
  \[P₁ → P₂] ==> (\[P₁] \−∗ \[P₂]).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "hwand_curry_eq": linked(42)[```coq
Lemma hwand_curry_eq : ∀ H₁ H₂ H₃,
  (H₁ \* H₂) \−∗ H₃ = H₁ \−∗ (H₂ \−∗ H₃).
Proof using.
  intros. applys himpl_antisym.
  { apply himpl_hwand_r. apply himpl_hwand_r.
    xchange (hwand_cancel (H₁ \* H₂) H₃). }
  { apply himpl_hwand_r. xchange (hwand_cancel H₁ (H₂ \−∗ H₃)).
    xchange (hwand_cancel H₂ H₃). }
Qed.
```],
  "hstar_hwand": linked(43)[```coq
Lemma hstar_hwand : ∀ H₁ H₂ H₃,
  (H₁ \−∗ H₂) \* H₃ ==> H₁ \−∗ (H₂ \* H₃).
Proof using.
  intros. applys himpl_hwand_r. xsimpl. xchange (hwand_cancel H₁ H₂).
Qed.
```],
  "연습문제 himpl_hwand_hstar_same_r": body => [
===== 연습문제: 별 1개, 표준, 특히 유용 (himpl\_hwand\_hstar\_same\_r) <slf-Wand-lab255>

#body
],
  "himpl_hwand_hstar_same_r": linked(44)[```coq
Lemma himpl_hwand_hstar_same_r : ∀ H₁ H₂,
  H₁ ==> (H₂ \−∗ (H₂ \* H₁)).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 hwand_cancel_part": body => [
===== 연습문제: 별 2개, 표준, 특히 유용 (hwand\_cancel\_part) <slf-Wand-lab256>

#body
],
  "hwand_cancel_part": linked(45)[```coq
Lemma hwand_cancel_part : ∀ H₁ H₂ H₃,
  H₁ \* ((H₁ \* H₂) \−∗ H₃) ==> (H₂ \−∗ H₃).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 hwand_frame": body => [
===== 연습문제: 별 3개, 표준, 선택 (hwand\_frame) <slf-Wand-lab257>

#body
],
  "hwand_frame": linked(46)[```coq
Lemma hwand_frame : ∀ H₁ H₂ H₃,
  H₁ \−∗ H₂ ==> (H₁ \* H₃) \−∗ (H₂ \* H₃).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 hwand_inv": body => [
===== 연습문제: 별 3개, 표준, 선택 (hwand\_inv) <slf-Wand-lab258>

#body
],
  "hwand_inv": linked(47)[```coq
Lemma hwand_inv : ∀ h₁ h₂ H₁ H₂,
  (H₁ \−∗ H₂) h₂ →
  H₁ h₁ →
  Fmap.disjoint h₁ h₂ →
  H₂ (h₁ \u h₂).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "hwand의 추가 성질 1": linked(48)[```coq
End Hwand.
```],
  // 사후 조건용 마법 지팡이 연산자의 정의: qwand
  "사후 조건용 마법 지팡이 연산자의 정의: qwand 1": linked(49)[```coq
Module Qwand.
Import Hwand.
```],
  "qwand'": linked(50)[```coq
Definition qwand' (Q₁ Q₂:val→hprop) : hprop :=
  \∃ H₀, H₀ \* \[ Q₁ \*+ H₀ ===> Q₂ ].
```],
  "qwand": linked(51)[```coq
Definition qwand (Q₁ Q₂:val→hprop) : hprop :=
  \∀ v, (Q₁ v) \−∗ (Q₂ v).

Notation "Q₁ \−−∗ Q₂" := (qwand Q₁ Q₂) (at level 43).
```],
  "qwand_specialize": linked(52)[```coq
Lemma qwand_specialize : ∀ (v:val) (Q₁ Q₂:val→hprop),
  (Q₁ \−−∗ Q₂) ==> (Q₁ v \−∗ Q₂ v).
Proof using.
  intros. unfold qwand. applys himpl_hforall_l v. xsimpl.
Qed.
```],
  "qwand_equiv": linked(53)[```coq
Lemma qwand_equiv : ∀ H Q₁ Q₂,
      H ==> (Q₁ \−−∗ Q₂)
  ↔ (Q₁ \*+ H) ===> Q₂.
Proof using.
  intros. iff M.
  { intros x. xchange M. xchange (qwand_specialize x).
    xchange (hwand_cancel (Q₁ x)). }
  { applys himpl_hforall_r. intros x. applys himpl_hwand_r.
    xchange (M x). }
Qed.
```],
  "qwand_cancel": linked(54)[```coq
Lemma qwand_cancel : ∀ Q₁ Q₂,
  Q₁ \*+ (Q₁ \−−∗ Q₂) ===> Q₂.
Proof using. intros. rewrite <- qwand_equiv. applys qimpl_refl. Qed.
```],
  "qwand_himpl": linked(55)[```coq
Lemma qwand_himpl : ∀ Q₁ Q₁' Q₂ Q₂',
  Q₁' ===> Q₁ →
  Q₂ ===> Q₂' →
  (Q₁ \−−∗ Q₂) ==> (Q₁' \−−∗ Q₂').
Proof using.
  introv M₁ M₂. rewrite qwand_equiv. intros x.
  xchange (qwand_specialize x). xchange M₁.
  xchange (hwand_cancel (Q₁ x)). xchange M₂.
Qed.
```],
  "hstar_qwand": linked(56)[```coq
Lemma hstar_qwand : ∀ Q₁ Q₂ H,
  (Q₁ \−−∗ Q₂) \* H ==> Q₁ \−−∗ (Q₂ \*+ H).
Proof using.
  intros. rewrite qwand_equiv. xchange (@qwand_cancel Q₁).
Qed.
```],
  "연습문제 himpl_qwand_hstar_same_r": body => [
==== 연습문제: 별 1개, 표준, 특히 유용 (himpl\_qwand\_hstar\_same\_r) <slf-Wand-lab260>

#body
],
  "himpl_qwand_hstar_same_r": linked(57)[```coq
Lemma himpl_qwand_hstar_same_r : ∀ H Q,
  H ==> Q \−−∗ (Q \*+ H).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 qwand_cancel_part": body => [
==== 연습문제: 별 2개, 표준, 선택 (qwand\_cancel\_part) <slf-Wand-lab261>

#body
],
  "qwand_cancel_part": linked(58)[```coq
Lemma qwand_cancel_part : ∀ H Q₁ Q₂,
  H \* ((Q₁ \*+ H) \−−∗ Q₂) ==> (Q₁ \−−∗ Q₂).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "사후 조건용 마법 지팡이 연산자의 정의: qwand 2": linked(59)[```coq
End Qwand.
```],
  // xsimpl을 이용한 마법 지팡이 단순화
  "xsimpl을 이용한 마법 지팡이 단순화 1": linked(60)[```coq
Module XsimplDemo.
```],
  "xsimpl_demo_hwand_cancel": linked(61)[```coq
Lemma xsimpl_demo_hwand_cancel : ∀ H₁ H₂ H₃ H₄ H₅,
  H₁ \* (H₂ \−∗ H₃) \* H₄ \* H₂ ==> H₅.
Proof using. intros. xsimpl. Abort.
```],
  "xsimpl_demo_hwand_cancel_partial": linked(62)[```coq
Lemma xsimpl_demo_hwand_cancel_partial : ∀ H₁ H₂ H₃ H₄ H₅ H₆,
  ((H₁ \* H₂ \* H₃) \−∗ H₄) \* H₅ \* H₂ ==> H₆.
Proof using. intros. xsimpl. Abort.
```],
  "xsimpl_demo_himpl_hwand_r": linked(63)[```coq
Lemma xsimpl_demo_himpl_hwand_r : ∀ H₁ H₂ H₃ H₄ H₅,
  H₁ \* H₂ ==> H₁ \* (H₃ \−∗ (H₄ \* H₅)).
Proof using. intros. xsimpl. Abort.
```],
  "xsimpl_demo_hwand_iter": linked(64)[```coq
Lemma xsimpl_demo_hwand_iter : ∀ H₁ H₂ H₃ H₄ H₅,
  H₄ \* H₃ ==> H₅ →
  H₂ \* (H₁ \−∗ H₃) \* H₄ \* (H₂ \−∗ H₁) ==> H₅.
Proof using. intros. xsimpl. auto. Qed.
```],
  "xsimpl_demo_hwand_iter_2": linked(65)[```coq
Lemma xsimpl_demo_hwand_iter_2 : ∀ H₁ H₂ H₃ H₄ H₅,
  H₁ \* H₂ \* ((H₁ \* H₃) \−∗ (H₄ \−∗ H₅)) \* H₄ ==> ((H₂ \−∗ H₃) \−∗ H₅).
Proof using. intros. xsimpl. Qed.
```],
  "xsimpl_demo_qwand_cancel": linked(66)[```coq
Lemma xsimpl_demo_qwand_cancel : ∀ v (Q₁ Q₂:val→hprop) H₁ H₂,
  (Q₁ \−−∗ Q₂) \* H₁ \* (Q₁ v) ==> H₂.
Proof using. intros. xsimpl. Abort.
```],
  "xsimpl_hwand_frame": linked(67)[```coq
Lemma xsimpl_hwand_frame : ∀ H₁ H₂ H₃,
  (H₁ \−∗ H₂) ==> ((H₁ \* H₃) \−∗ (H₂ \* H₃)).
Proof using.
  intros.
  (* xsimpl은 첫 단계로 목표를 다음과 같이 바꿉니다.
     (H1 \−∗ H2) \* (H1 \* H3) ==> (H2 \* H3). *)
  xsimpl.
Qed.

End XsimplDemo.
```],
  // 모든 분리 논리 연산자 요약
  "모든 분리 논리 연산자 요약 1": linked(68)[```coq
Module SummaryHprop.
```],
  "hempty": linked(69)[```coq
  Definition hempty : hprop :=
    fun h ⇒ (h = Fmap.empty).

  Definition hsingle (p:loc) (v:val) : hprop :=
    fun h ⇒ (h = Fmap.single p v).

  Definition hstar (H₁ H₂ : hprop) : hprop :=
    fun h ⇒ ∃ h₁ h₂, H₁ h₁
                                ∧ H₂ h₂
                                ∧ Fmap.disjoint h₁ h₂
                                ∧ h = Fmap.union h₁ h₂.

  Definition hexists A (J:A→hprop) : hprop :=
    fun h ⇒ ∃ x, J x h.

  Definition hforall (A : Type) (J : A → hprop) : hprop :=
    fun h ⇒ ∀ x, J x h.
```],
  "hpure": linked(70)[```coq
Module ReaminingOperatorsDerived.

  Definition hpure (P:Prop) : hprop :=
    \∃ (p:P), \[].

  Definition hand (H₁ H₂ : hprop) : hprop :=
    \∀ (b:bool), if b then H₁ else H₂.

  Definition hor (H₁ H₂ : hprop) : hprop :=
    \∃ (b:bool), if b then H₁ else H₂.

  Definition hwand (H₁ H₂ : hprop) : hprop :=
    \∃ H₀, H₀ \* \[ (H₁ \* H₀) ==> H₂ ].

  Definition qwand (Q₁ Q₂ : val→hprop) : hprop :=
    \∀ v, (Q₁ v) \−∗ (Q₂ v).

End ReaminingOperatorsDerived.
```],
  "모든 분리 논리 연산자 요약 2": linked(71)[```coq
Module ReaminingOperatorsDirect.

  Definition hpure (P:Prop) : hprop :=
    fun h ⇒ (h = Fmap.empty) ∧ P.

  Definition hor (H₁ H₂ : hprop) : hprop :=
    fun h ⇒ H₁ h ∨ H₂ h.

  Definition hand (H₁ H₂ : hprop) : hprop :=
    fun h ⇒ H₁ h ∧ H₂ h.
  Definition hwand (H₁ H₂:hprop) : hprop :=
    fun h ⇒ ∀ h', Fmap.disjoint h h' → H₁ h' → H₂ (h \u h').

  Definition qwand (Q₁ Q₂:val→hprop) : hprop :=
    fun h ⇒ ∀ v h', Fmap.disjoint h h' → Q₁ v h' → Q₂ v (h \u h').

End ReaminingOperatorsDirect.

End SummaryHprop.
```],
  // 분기 프레임 규칙
  "분기 프레임 규칙 1": linked(72)[```coq
Module RamifiedFrame.
Import Hwand Qwand.
```],
  "triple_conseq_frame": linked(73)[```coq
Parameter triple_conseq_frame : ∀ H₂ H₁ Q₁ t H Q,
  triple t H₁ Q₁ →
  H ==> H₁ \* H₂ →
  Q₁ \*+ H₂ ===> Q →
  triple t H Q.
```],
  "분기 프레임 규칙 2": [
이 규칙에는 실용적인 문제가 있는데, 뒤에서 구체적인 예를 통해 자세히 설명하겠습니다. 하지만 큰 틀에서 보면, 이 문제는 규칙을 적용할 때 `H₂`를 인스턴스화해야 한다는 사실에서 비롯됩니다. `H₂`를 손으로 제공하는 것은 실용적이지 않으므로 이를 추론해 내야 합니다. `H₂`의 값은 `H`에서 `H₁`을 뺀 것으로 계산할 수 있습니다. 그렇게 얻은 값은 마지막 전제에서 `Q₁` `\*+` `H₂`를 구성하는 데 활용할 수 있습니다. 이렇게 `H₂`를 통해 한 하위 목표에서 다른 하위 목표로 정보를 전달하는 것은 `H₂`에 대해 "evar"(Rocq의 단일화 변수)를 도입하면 가능합니다. 하지만 이 방법은 `H`에 존재 양화사가 들어 있는 경우에는 잘 작동하지 않습니다. 그런 존재 양화사는 보통 `xsimpl` 택틱이 함축 `H` `==>` `H₁` `\*` `H₂`에서 먼저 추출해 내기 때문입니다. 그런데 이렇게 존재 양화된 변수들은 `H₂`의 스코프 안에 있지 않으므로, `H₂`에 연관된 evar의 인스턴스화는 대개 실패합니다.
],
  "triple_ramified_frame": linked(74)[```coq
Lemma triple_ramified_frame : ∀ H₁ Q₁ t H Q,
  triple t H₁ Q₁ →
  H ==> H₁ \* (Q₁ \−−∗ Q) →
  triple t H Q.
Proof using.
  introv M W. applys triple_conseq_frame (Q₁ \−−∗ Q) M.
  { applys W. } { applys qwand_cancel. }
Qed.
```],
  "triple_conseq_frame_of_ramified_frame": linked(75)[```coq
Lemma triple_conseq_frame_of_ramified_frame : ∀ H₂ H₁ Q₁ t H Q,
  triple t H₁ Q₁ →
  H ==> H₁ \* H₂ →
  Q₁ \*+ H₂ ===> Q →
  triple t H Q.
Proof using.
  introv M WH WQ. applys triple_ramified_frame M.
  xchange WH. xsimpl. rewrite qwand_equiv. applys WQ.
Qed.
```],
  // 더 자세한 내용
  // 분기 프레임 규칙의 이점
  "분기 프레임 규칙의 이점 1": [
앞에서 우리는 귀결-프레임 규칙이 실제로 증명을 수행하는 데 그다지 적합하지 않다는 주장을 간략히 제시했습니다. 규칙 속의 힙 술어 `H₂`를 인스턴스화하기 위해 evar를 다루는 데 문제가 있기 때문이었습니다. 이 점으로 돌아가 구체적인 예를 통해 문제를 깊이 있게 설명하고, 분기 프레임 규칙이 그 예를 어떻게 매끄럽게 처리하는지 보여 드리겠습니다.
],
  "triple_conseq_frame'": linked(76)[```coq
Parameter triple_conseq_frame' : ∀ H₂ H₁ Q₁ t H Q,
  triple t H₁ Q₁ →
  H ==> H₁ \* H₂ →
  Q₁ \*+ H₂ ===> Q →
  triple t H Q.
```],
  "분기 프레임 규칙의 이점 2": [
이 규칙의 실용적인 주의점 하나는 `H`와 `H₁`의 차이에 해당하는 `H₂`를 결정해야 한다는 것입니다. 실제로 `H₂`를 명시적으로 제공하는 일은 극도로 지루합니다. 대안은 `H₂`를 evar로 남겨 두고, `xsimpl` 택틱을 `H` `==>` `H₁` `\*` `H₂`에 적용하면 `H₂`가 올바르게 인스턴스화되리라는 사실에 기대는 것입니다. 이 방법은 단순한 경우에는 통하지만, 특히 `H`에 존재 양화사가 들어 있는 경우에는 실패합니다.
],
  "triple_ref": linked(77)[```coq
Parameter triple_ref : ∀ (v:val),
  triple (val_ref v)
    \[]
    (funloc p ⇒ p ~~> v).
```],
  "triple_ref_extended": linked(78)[```coq
Lemma triple_ref_extended : ∀ (v:val),
  triple (val_ref v)
    (\∃ l' v', l' ~~> v')
    (funloc p ⇒ p ~~> v \* \∃ l' v', l' ~~> v').
```],
  "분기 프레임 규칙의 이점 3": linked(79)[```coq
Proof using.
  intros. applys triple_conseq_frame.
  (* 두 번째와 세 번째 하위 목표에 나타나는 evar ?H2를 살펴보세요 *)
  { applys triple_ref. }
  { (* 여기서 이론적으로는 ?H2가 좌변으로 인스턴스화되어야 합니다.
       하지만 xsimpl의 전략은 먼저 좌변에서 양화사를
       추출하는 것입니다. 그 뒤에는 ?H2의 인스턴스화가 실패하는데,
       좌변에 evar ?H2가 도입되던 시점의 스코프에서는 정의되지 않은
       변수가 들어 있기 때문입니다. *)
    xsimpl.
Abort.
```],
  "triple_ref_extended'": linked(80)[```coq
Lemma triple_ref_extended' : ∀ (v:val),
  triple (val_ref v)
    (\∃ l' v', l' ~~> v')
    (funloc p ⇒ p ~~> v \* \∃ l' v', l' ~~> v').
Proof using.
  intros. applys triple_ramified_frame.
  { applys triple_ref. }
  { xsimpl.
    (* 여기서도 xsimpl의 전략은 좌변에서 존재 양화된 변수들을
       끄집어냅니다. 하지만 여기서는 잘 작동하는데, 나머지 추론이
       같은 하위 목표 안에서, 즉 확장된 Rocq 문맥의 스코프 안에서
       이루어지기 때문입니다. *)
    intros l' v'.
     (* 증명 의무는 (l' ~~> v) ==> (Q1 \−−∗ Q2) 꼴이며,
        이는 보조정리 qwand_equiv에 따라 Q1 \*+ (l' ~~> v) ===> Q2와
        동치입니다. *)
    rewrite qwand_equiv. (* apply qwand_equiv와 같음 *)
    intros x. xsimpl. auto. }
Qed.

End RamifiedFrame.
```],
  // 그럴듯하지만 거짓인 마법 지팡이의 성질들
  "그럴듯하지만 거짓인 마법 지팡이의 성질들 1": linked(81)[```coq
Module HwandFalse.
Import Hwand.
```],
  "himpl_hwand_same_hempty_counterexample": linked(82)[```coq
Lemma himpl_hwand_same_hempty_counterexample :
  ¬ (∀ H, (H \−∗ H) ==> \[]).
Proof using.
  rew_logic. (* "not forall"을 "exists not"으로 재작성 *)
  ∃ \[False]. intros M.
  lets (h,Hh): (@Fmap.exists_not_empty val _).
  forwards K: M h.
  { applys* himpl_hwand_r (fun h ⇒ h ≠ Fmap.empty). xsimpl*. }
  lets: hempty_inv K. false* Hh.
Qed.
```],
  "not_himpl_hwand_r_inv_reciprocal": linked(83)[```coq
Lemma not_himpl_hwand_r_inv_reciprocal : ∃ H₁ H₂,
  ¬ (H₂ ==> H₁ \* (H₁ \−∗ H₂)).
Proof using.
  ∃ \[False] \[]. intros N. forwards K: N (Fmap.empty:heap).
  applys hempty_intro. rewrite hstar_hpure_l in K. destruct K. auto.
Qed.
```],
  "그럴듯하지만 거짓인 마법 지팡이의 성질들 2": linked(84)[```coq
End HwandFalse.
```],
  // 선택 사항
  // 마법 지팡이의 여러 정의 사이의 동치
  "마법 지팡이의 여러 정의 사이의 동치 1": linked(85)[```coq
Module HwandEquiv.
Implicit Type op : hprop→hprop→hprop.
```],
  "마법 지팡이의 여러 정의 사이의 동치 2": [
다음에서는 지금까지 제시한 `hwand` `H₁` `H₂`의 세 가지 특성화가 동치임을 증명합니다.
],
  "hwand_characterization_1": linked(86)[```coq
Definition hwand_characterization_1 (op:hprop→hprop→hprop) :=
  op = (fun H₁ H₂ ⇒
         (fun h ⇒ ∀ h', Fmap.disjoint h h' → H₁ h' → H₂ (h' \u h))).

Definition hwand_characterization_2 (op:hprop→hprop→hprop) :=
  op = (fun H₁ H₂ ⇒ \∃ H₀, H₀ \* \[ H₁ \* H₀ ==> H₂ ]).

Definition hwand_characterization_3 (op:hprop→hprop→hprop) :=
  ∀ H₀ H₁ H₂, (H₀ ==> op H₁ H₂) ↔ (H₁ \* H₀ ==> H₂).

Definition hwand_characterization_4 (op:hprop→hprop→hprop) :=
     (∀ H₀ H₁ H₂, (H₁ \* H₀ ==> H₂) → (H₀ ==> op H₁ H₂))
  ∧ (∀ H₁ H₂, (H₁ \* (op H₁ H₂) ==> H₂)).
```],
  "hwand_characterization_1_eq_2": linked(87)[```coq
Lemma hwand_characterization_1_eq_2 :
  hwand_characterization_1 = hwand_characterization_2.
Proof using.
  applys pred_ext_1. intros op.
  unfold hwand_characterization_1, hwand_characterization_2.
  asserts K: (∀ A B, A = B → (op = A ↔ op = B)).
  { intros. iff; subst*. } apply K; clear K.
  apply pred_ext_3. intros H₁ H₂ h. iff M.
  { ∃ (=h). rewrite hstar_hpure_r. split.
    { auto. }
    { intros h₃ K₃. rewrite hstar_comm in K₃.
      destruct K₃ as (h₁&h₂&K₁&K₂&D&U). subst h₁ h₃.
      rewrites (>> union_comm_of_disjoint D). applys M D K₂. } }
  { (* 이 방향은 hwand_inv의 증명을 그대로 재현합니다. *)
    intros h₁ D K₁. destruct M as (H₀&M).
    destruct M as (h₀&h₂&K₀&K₂&D'&U).
    lets (N&E): hpure_inv (rm K₂). subst h h₂.
    rewrite Fmap.union_empty_r in *.
    applys N. applys hstar_intro K₁ K₀. applys disjoint_sym D. }
Qed.

Lemma hwand_characterization_2_eq_3 :
  hwand_characterization_2 = hwand_characterization_3.
Proof using.
  applys pred_ext_1. intros op.
  unfold hwand_characterization_2, hwand_characterization_3. iff K.
  { subst. intros. (* apply hwand_equiv. *) iff M.
    { xchange M. intros H₃ N. xchange N. }
    { xsimpl H₀. xchange M. } }
  { apply fun_ext_2. intros H₁ H₂. apply himpl_antisym.
    { lets (M&_): (K (op H₁ H₂) H₁ H₂). xsimpl (op H₁ H₂).
      applys M. applys himpl_refl. }
    { xsimpl. intros H₀ M. rewrite K. applys M. } }
Qed.

Lemma hwand_characterization_3_eq_4 :
  hwand_characterization_3 = hwand_characterization_4.
Proof using.
  applys pred_ext_1. intros op.
  unfold hwand_characterization_3, hwand_characterization_4. iff K.
  { split.
    { introv M. apply <- K. apply M. }
    { intros. apply K. auto. } }
  { destruct K as (K₁&K₂). intros. split.
    { introv M. xchange M. xchange (K₂ H₁ H₂). }
    { introv M. applys K₁. applys M. } }
Qed.

End HwandEquiv.
```],
  // 사후 조건용 마법 지팡이에 대한 동치 결과
  "사후 조건용 마법 지팡이에 대한 동치 결과 1": linked(88)[```coq
Module QwandEquiv.
Implicit Type op : (val→hprop)->(val→hprop)->hprop.
```],
  "qwand_characterization_1": linked(89)[```coq
Definition qwand_characterization_1 op :=
  op = (fun Q₁ Q₂ ⇒ (fun h ⇒ ∀ v h', Fmap.disjoint h h' →
                                            Q₁ v h' → Q₂ v (h \u h'))).

Definition qwand_characterization_2 op :=
  op = (fun Q₁ Q₂ ⇒ \∃ H₀, H₀ \* \[ Q₁ \*+ H₀ ===> Q₂ ]).

Definition qwand_characterization_3 op :=
  op = (fun Q₁ Q₂ ⇒ \∀ v, (Q₁ v) \−∗ (Q₂ v)).

Definition qwand_characterization_4 op :=
  ∀ H₀ Q₁ Q₂, (H₀ ==> op Q₁ Q₂) ↔ (Q₁ \*+ H₀ ===> Q₂).

Definition qwand_characterization_5 op :=
     (∀ H₀ Q₁ Q₂, (Q₁ \*+ H₀ ===> Q₂) → (H₀ ==> op Q₁ Q₂))
  ∧ (∀ Q₁ Q₂, (Q₁ \*+ (op Q₁ Q₂) ===> Q₂)).
```],
  "qwand_characterization_2_eq_3": linked(90)[```coq
Lemma hwand_characterization_1_eq_2 :
  qwand_characterization_1 = qwand_characterization_2.
Proof using.
  applys pred_ext_1. intros op.
  unfold qwand_characterization_1, qwand_characterization_2.
  asserts K: (∀ A B, A = B → (op = A ↔ op = B)).
  { intros. iff; subst*. } apply K; clear K.
  apply pred_ext_3. intros Q₁ Q₂ h. iff M.
  { ∃ (=h). rewrite hstar_hpure_r. split.
    { auto. }
    { intros v h₃ K₃. rewrite hstar_comm in K₃.
      destruct K₃ as (h₁&h₂&K₁&K₂&D&U). subst h₁ h₃. applys M D K₂. } }
  { intros v h₁ D K₁. destruct M as (H₀&M).
    destruct M as (h₀&h₂&K₀&K₂&D'&U).
    lets (N&E): hpure_inv (rm K₂). subst h h₂.
    rewrite Fmap.union_empty_r in *.
    applys N. rewrite hstar_comm. applys hstar_intro K₀ K₁ D. }
Qed.

Lemma qwand_characterization_2_eq_3 :
  qwand_characterization_2 = qwand_characterization_3.
Proof using.
  applys pred_ext_1. intros op.
  unfold qwand_characterization_2, qwand_characterization_3.
  asserts K: (∀ A B, A = B → (op = A ↔ op = B)).
  { intros. iff; subst*. } apply K; clear K.
  apply fun_ext_2. intros Q₁ Q₂. apply himpl_antisym.
  { xpull. intros H₀ M. applys himpl_hforall_r. intros v.
    rewrite hwand_equiv. xchange M. }
  { xsimpl (qwand Q₁ Q₂). applys qwand_cancel. }
Qed.

Lemma qwand_characterization_2_eq_4 :
  qwand_characterization_2 = qwand_characterization_4.
Proof using.
  applys pred_ext_1. intros op.
  unfold qwand_characterization_2, qwand_characterization_4. iff K.
  { subst. intros. iff M.
    { xchange M. intros v H₃ N. xchange N. }
    { xsimpl H₀. xchange M. } }
  { apply fun_ext_2. intros H₁ H₂. apply himpl_antisym.
    { lets (M&_): (K (op H₁ H₂) H₁ H₂). xsimpl (op H₁ H₂).
      applys M. applys himpl_refl. }
    { xsimpl. intros H₀ M. rewrite K. applys M. } }
Qed.

Lemma qwand_characterization_4_eq_5 :
  qwand_characterization_4 = qwand_characterization_5.
Proof using.
  applys pred_ext_1. intros op.
  unfold qwand_characterization_4, qwand_characterization_5. iff K.
  { split.
    { introv M. apply <- K. apply M. }
    { intros. apply K. auto. } }
  { destruct K as (K₁&K₂). intros. split.
    { introv M. xchange M. xchange (K₂ Q₁ Q₂). }
    { introv M. applys K₁. applys M. } }
Qed.

End QwandEquiv.
```],
  // 역사적 배경
  "역사적 배경 1": ```coq
(* 2026-08-24 10:09 *)
```,
  // Lean 판에 처음에 없던 장으로 가는 링크 (Lean 판은 그 장이 들어오기 전까지 글자만 씁니다)
  "링크 slf-WPgen": body => link(<slf-WPgen>, body),
  "링크 slf-Himpl": body => link(<slf-Himpl>, body),
  "링크 slf-Repr": body => link(<slf-Repr>, body),
  "링크 slf-Bib-Krishnaswami_2c_-Birkedal_2c__and_Aldrich_2010": body => link(<slf-Bib-Krishnaswami_2c_-Birkedal_2c__and_Aldrich_2010>, body),
  "링크 slf-Bib-Hobor-and_Villard_2013": body => link(<slf-Bib-Hobor-and_Villard_2013>, body),
)

#wand(..side(ids, parts))

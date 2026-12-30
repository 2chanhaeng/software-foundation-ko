// WPsem: 최약 사전 조건의 의미론: 이 판의 몫. 본문은 /common/slf/wpsem.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/slf/wpsem.typ": wpsem
#show: chapter
#let linked = link-table(read("wpsem.links.tsv"))

#let ids = (
  "WPsem": <slf-WPsem>,
  "첫 번째 훑어보기": <slf-WPsem-lab272>,
  "최약 사전 조건의 정의": <slf-WPsem-lab273>,
  "최약 사전 조건 스타일의 구조 규칙": <slf-WPsem-lab274>,
  "프레임 규칙": <slf-WPsem-lab275>,
  "귀결 규칙": <slf-WPsem-lab276>,
  "추출 규칙": <slf-WPsem-lab277>,
  "분기 프레임 규칙": <slf-WPsem-lab278>,
  "최약 사전 조건 스타일의 항에 대한 추론 규칙": <slf-WPsem-lab281>,
  "값": <slf-WPsem-lab282>,
  "순차": <slf-WPsem-lab283>,
  "let 바인딩": <slf-WPsem-lab284>,
  "함수": <slf-WPsem-lab285>,
  "조건문": <slf-WPsem-lab286>,
  "함수 적용에 대한 규칙": <slf-WPsem-lab288>,
  "더 자세히": <slf-WPsem-lab289>,
  "결합된 구조 규칙": <slf-WPsem-lab290>,
  "선택 사항": <slf-WPsem-lab293>,
  "삼중쌍으로부터 유도한 최약 사전 조건, 첫 번째 방법": <slf-WPsem-lab294>,
  "삼중쌍으로부터 유도한 최약 사전 조건, 두 번째 방법": <slf-WPsem-lab296>,
  "wp의 동치인 특성화": <slf-WPsem-lab298>,
  "텍사스 삼중쌍": <slf-WPsem-lab300>,
  "1. 예제": <slf-WPsem-lab301>,
  "2. 일반적인 패턴": <slf-WPsem-lab302>,
  "3. 추가 예제": <slf-WPsem-lab303>,
  "4. 연습문제": <slf-WPsem-lab304>,
  "역사적 배경": <slf-WPsem-lab306>,
)

#let parts = (
  // WPsem
  "WPsem 1": linked(1)[```coq
Set Implicit Arguments.
From SLF Require Export Rules.

Implicit Types f : var.
Implicit Types b : bool.
Implicit Types v w : val.
Implicit Types p : loc.
Implicit Types h : heap.
Implicit Types P : Prop.
Implicit Types H : hprop.
Implicit Types Q : val→hprop.
```],
  // 첫 번째 훑어보기
  // 최약 사전 조건의 정의
  "triple": ```coq
Definition triple (t:trm) (H:hprop) (Q:val→hprop) : Prop :=
  ∀ s, H s → eval s t Q.
```,
  "wp": linked(2)[```coq
Definition wp (t : trm) (Q : val→hprop) : hprop :=
  fun s ⇒ eval s t Q.
```],
  "wp_equiv": linked(3)[```coq
Lemma wp_equiv : ∀ t H Q,
  (H ==> wp t Q) ↔ (triple t H Q).
Proof using.
  iff M. { introv Hs. applys M Hs. } { introv Hs. applys M Hs. }
Qed.
```],
  "wp_pre": linked(4)[```coq
Lemma wp_pre : ∀ t Q,
  triple t (wp t Q) Q.
Proof using. intros. rewrite <- wp_equiv. applys himpl_refl. Qed.
```],
  "wp_weakest": linked(5)[```coq
Lemma wp_weakest : ∀ t H Q,
  triple t H Q →
  H ==> wp t Q.
Proof using. introv M. rewrite wp_equiv. applys M. Qed.
```],
  // 최약 사전 조건 스타일의 구조 규칙
  // 프레임 규칙
  "wp_frame": linked(6)[```coq
Lemma wp_frame : ∀ t H Q,
  (wp t Q) \* H ==> wp t (Q \*+ H).
```],
  "프레임 규칙 1": linked(7)[```coq
Proof using.
  intros. unfold wp. intros h HF.
  lets (h₁&h₂&M₁&M₂&MD&MU): hstar_inv HF.
  subst. applys eval_conseq.
  { applys eval_frame M₁ MD. }
  { xsimpl. intros h' →. applys M₂. }
Qed.
```],
  "프레임 규칙 2": ```coq
triple t H₁ Q →
triple t (H₁ \* H) (Q \*+ H)
```,
  "wp_frame_trans": linked(8)[```coq
Lemma wp_frame_trans : ∀ t H₁ Q H,
  H₁ ==> wp t Q →
  (H₁ \* H) ==> wp t (Q \*+ H).
```],
  "프레임 규칙 3": linked(9)[```coq
Proof using. introv M. xchange M. applys* wp_frame. Qed.
```],
  // 귀결 규칙
  "wp_conseq": linked(10)[```coq
Lemma wp_conseq : ∀ t Q₁ Q₂,
  Q₁ ===> Q₂ →
  wp t Q₁ ==> wp t Q₂.
Proof using. unfold wp. introv M. intros s Hs. applys* eval_conseq. Qed.
```],
  "귀결 규칙 1": ```coq
triple t H₁ Q₁ →
H₂ ==> H₁ →
Q₁ ===> Q₂ →
triple t H₂ Q₂
```,
  "wp_conseq_trans": linked(11)[```coq
Lemma wp_conseq_trans : ∀ t H₁ H₂ Q₁ Q₂,
  H₁ ==> wp t Q₁ →
  H₂ ==> H₁ →
  Q₁ ===> Q₂ →
  H₂ ==> wp t Q₂.
```],
  "귀결 규칙 2": linked(12)[```coq
Proof using.
  introv M WH WQ. xchange WH. xchange M. applys wp_conseq WQ.
Qed.
```],
  // 추출 규칙
  "triple_hpure": linked(13)[```coq
Parameter triple_hpure : ∀ t (P:Prop) H Q,
  (P → triple t H Q) →
  triple t (\[P] \* H) Q.
```],
  "triple_hpure_with_wp": linked(14)[```coq
Lemma triple_hpure_with_wp : ∀ t H Q (P:Prop),
  (P → (H ==> wp t Q)) →
  (\[P] \* H) ==> wp t Q.
```],
  "추출 규칙 1": [
```coq
(P → (H ==> H')) →
(\[P] \* H) ==> H'.
```

#linked(15)[```coq
Proof using. introv M. applys himpl_hstar_hpure_l M. Qed.
```]
],
  // 분기 프레임 규칙
  "triple_ramified_frame": linked(16)[```coq
Parameter triple_ramified_frame : ∀ H₁ Q₁ t H Q,
  triple t H₁ Q₁ →
  H ==> H₁ \* (Q₁ \−−∗ Q) →
  triple t H Q.
```],
  "wp_ramified": linked(17)[```coq
Lemma wp_ramified : ∀ t Q₁ Q₂,
  (wp t Q₁) \* (Q₁ \−−∗ Q₂) ==> (wp t Q₂).
Proof using. intros. applys wp_conseq_frame. applys qwand_cancel. Qed.
```],
  "wp_ramified_trans": linked(18)[```coq
Lemma wp_ramified_trans : ∀ t H Q₁ Q₂,
  H ==> (wp t Q₁) \* (Q₁ \−−∗ Q₂) →
  H ==> (wp t Q₂).
Proof using. introv M. xchange M. applys wp_ramified. Qed.
```],
  "연습문제 wp_conseq_of_wp_ramified": body => [
===== 연습문제: 별 3개, 표준, 특히 유용 (wp\_conseq\_of\_wp\_ramified) <slf-WPsem-lab279>

#body
],
  "wp_conseq_of_wp_ramified": linked(19)[```coq
Lemma wp_conseq_of_wp_ramified : ∀ t Q₁ Q₂,
  Q₁ ===> Q₂ →
  wp t Q₁ ==> wp t Q₂.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 wp_frame_of_wp_ramified": body => [
===== 연습문제: 별 2개, 표준, 특히 유용 (wp\_frame\_of\_wp\_ramified) <slf-WPsem-lab280>

#body
],
  "wp_frame_of_wp_ramified": linked(20)[```coq
Lemma wp_frame_of_wp_ramified : ∀ t H Q,
  (wp t Q) \* H ==> wp t (Q \*+ H).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  // 최약 사전 조건 스타일의 항에 대한 추론 규칙
  // 값
  "triple_val": linked(21)[```coq
Parameter triple_val : ∀ v H Q,
  H ==> Q v →
  triple (trm_val v) H Q.
```],
  "값 1": ```coq
H ==> Q v →
H ==> wp (trm_val v) Q.
```,
  "wp_val": linked(22)[```coq
Lemma wp_val : ∀ v Q,
  Q v ==> wp (trm_val v) Q.
Proof using. unfold wp. intros. intros h K. applys* eval_val. Qed.
```],
  // 순차
  "triple_seq": linked(23)[```coq
Parameter triple_seq : ∀ t₁ t₂ H Q H₁,
  triple t₁ H (fun _ ⇒ H₁) →
  triple t₂ H₁ Q →
  triple (trm_seq t₁ t₂) H Q.
```],
  "순차 1": ```coq
H ==> (wp t₁) (fun _ ⇒ H₁) →
H₁ ==> (wp t₂) Q →
H ==> wp (trm_seq t₁ t₂) Q.
```,
  "wp_seq": linked(24)[```coq
Lemma wp_seq : ∀ t₁ t₂ Q,
  wp t₁ (fun v ⇒ wp t₂ Q) ==> wp (trm_seq t₁ t₂) Q.
Proof using. unfold wp. intros. intros h K. applys* eval_seq. Qed.
```],
  // let 바인딩
  "triple_let": linked(25)[```coq
Parameter triple_let : ∀ x t₁ t₂ Q₁ H Q,
  triple t₁ H Q₁ →
  (∀ v₁, triple (subst x v₁ t₂) (Q₁ v₁) Q) →
  triple (trm_let x t₁ t₂) H Q.
```],
  "wp_let": linked(26)[```coq
Lemma wp_let : ∀ x t₁ t₂ Q,
  wp t₁ (fun v₁ ⇒ wp (subst x v₁ t₂) Q) ==> wp (trm_let x t₁ t₂) Q.
Proof using. unfold wp. intros. intros h K. applys* eval_let. Qed.
```],
  // 함수
  "triple_fun": linked(27)[```coq
Parameter triple_fun : ∀ x t₁ H Q,
  H ==> Q (val_fun x t₁) →
  triple (trm_fun x t₁) H Q.
```],
  "wp_fun": linked(28)[```coq
Lemma wp_fun : ∀ x t Q,
  Q (val_fun x t) ==> wp (trm_fun x t) Q.
Proof using. unfold wp. intros. intros h K. applys* eval_fun. Qed.
```],
  "wp_fix": linked(29)[```coq
Lemma wp_fix : ∀ f x t Q,
  Q (val_fix f x t) ==> wp (trm_fix f x t) Q.
Proof using. unfold wp. intros. intros h K. applys* eval_fix. Qed.
```],
  // 조건문
  "triple_if": linked(30)[```coq
Parameter triple_if : ∀ b t₁ t₂ H Q,
  triple (if b then t₁ else t₂) H Q →
  triple (trm_if (val_bool b) t₁ t₂) H Q.
```],
  "조건문 1": ```coq
H ==> wp (if b then t₁ else t₂) Q →
H ==> wp (trm_if (val_bool b) t₁ t₂) Q
```,
  "조건문 2": ```coq
wp (if b then t₁ else t₂) Q ==> wp (trm_if (val_bool b) t₁ t₂) Q.
```,
  "wp_if": linked(31)[```coq
Lemma wp_if : ∀ b t₁ t₂ Q,
  wp (if b then t₁ else t₂) Q ==> wp (trm_if (val_bool b) t₁ t₂) Q.
Proof using. unfold wp. intros. intros h K. applys* eval_if. Qed.
```],
  "연습문제 wp_if'": body => [
===== 연습문제: 별 1개, 표준, 선택 (wp\_if') <slf-WPsem-lab287>

#body
],
  "wp_if'": linked(32)[```coq
Lemma wp_if' : ∀ b t₁ t₂ Q,
  (if b then (wp t₁ Q) else (wp t₂ Q)) ==> wp (trm_if b t₁ t₂) Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  // 함수 적용에 대한 규칙
  "triple_app_fun": linked(33)[```coq
Parameter triple_app_fun : ∀ x v₁ v₂ t₁ H Q,
  v₁ = val_fun x t₁ →
  triple (subst x v₂ t₁) H Q →
  triple (trm_app v₁ v₂) H Q.
```],
  "wp_app_fun": linked(34)[```coq
Lemma wp_app_fun : ∀ x v₁ v₂ t₁ Q,
  v₁ = val_fun x t₁ →
  wp (subst x v₂ t₁) Q ==> wp (trm_app v₁ v₂) Q.
Proof using. unfold wp. intros. intros h K. applys* eval_app_fun. Qed.
```],
  "wp_app_fix": linked(35)[```coq
Lemma wp_app_fix : ∀ f x v₁ v₂ t₁ Q,
  v₁ = val_fix f x t₁ →
  wp (subst x v₂ (subst f v₁ t₁)) Q ==> wp (trm_app v₁ v₂) Q.
Proof using. unfold wp. intros. intros h K. applys* eval_app_fix. Qed.
```],
  // 더 자세히
  // 결합된 구조 규칙
  "triple_conseq_frame": linked(36)[```coq
Parameter triple_conseq_frame : ∀ H₂ H₁ Q₁ t H Q,
  triple t H₁ Q₁ →
  H ==> H₁ \* H₂ →
  Q₁ \*+ H₂ ===> Q →
  triple t H Q.
```],
  "연습문제 wp_conseq_frame_trans": body => [
==== 연습문제: 별 2개, 표준, 특히 유용 (wp\_conseq\_frame\_trans) <slf-WPsem-lab291>

#body
],
  "wp_conseq_frame_trans": linked(37)[```coq
Lemma wp_conseq_frame_trans : ∀ t H H₁ H₂ Q₁ Q,
  H₁ ==> wp t Q₁ →
  H ==> H₁ \* H₂ →
  Q₁ \*+ H₂ ===> Q →
  H ==> wp t Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 wp_conseq_frame": body => [
==== 연습문제: 별 2개, 표준, 특히 유용 (wp\_conseq\_frame) <slf-WPsem-lab292>

#body
],
  "wp_conseq_frame": linked(38)[```coq
Lemma wp_conseq_frame : ∀ t H Q₁ Q₂,
  Q₁ \*+ H ===> Q₂ →
  (wp t Q₁) \* H ==> (wp t Q₂).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "결합된 구조 규칙 1": ```coq
Lemma wp_ramified : ∀ t Q₁ Q₂,
  (wp t Q₁) \* (Q₁ \−−∗ Q₂) ==> (wp t Q₂).
```,
  // 선택 사항
  // 삼중쌍으로부터 유도한 최약 사전 조건, 첫 번째 방법
  "삼중쌍으로부터 유도한 최약 사전 조건, 첫 번째 방법 1": linked(39)[```coq
Module WpFromTriple.
```],
  "wp_1": linked(40)[```coq
Definition wp_1 (t:trm) (Q:val→hprop) : hprop :=
  \∃ (H:hprop), H \* \[triple t H Q].
```],
  "연습문제 wp_equiv_1": body => [
==== 연습문제: 별 3개, 표준, 특히 유용 (wp\_equiv\_1) <slf-WPsem-lab295>

#body
],
  "wp_equiv_1": linked(41)[```coq
Lemma wp_equiv_1 : ∀ t H Q,
  (H ==> wp_1 t Q) ↔ (triple t H Q).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "삼중쌍으로부터 유도한 최약 사전 조건, 첫 번째 방법 2": linked(42)[```coq
End WpFromTriple.
```],
  // 삼중쌍으로부터 유도한 최약 사전 조건, 두 번째 방법
  "삼중쌍으로부터 유도한 최약 사전 조건, 두 번째 방법 1": linked(43)[```coq
Module WpFromTriple2.
```],
  "wp_2": linked(44)[```coq
Definition wp_2 (t:trm) (Q:val→hprop) : hprop :=
  fun (h:heap) ⇒ triple t (fun h' ⇒ (h' = h)) Q.
```],
  "연습문제 wp_equiv_2": body => [
==== 연습문제: 별 4개, 표준, 선택 (wp\_equiv\_2) <slf-WPsem-lab297>

#body
],
  "wp_equiv_2": linked(45)[```coq
Lemma wp_equiv_2 : ∀ t H Q,
  (H ==> wp_2 t Q) ↔ (triple t H Q).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "삼중쌍으로부터 유도한 최약 사전 조건, 두 번째 방법 2": linked(46)[```coq
End WpFromTriple2.
```],
  // wp의 동치인 특성화
  "wp_unique": linked(47)[```coq
Lemma wp_unique : ∀ wp₁ wp₂,
  (∀ t H Q, (triple t H Q) ↔ (H ==> wp₁ t Q)) →
  (∀ t H Q, (triple t H Q) ↔ (H ==> wp₂ t Q)) →
  wp₁ = wp₂.
Proof using.
  introv M₁ M₂. applys fun_ext_2. intros t Q. applys himpl_antisym.
  { rewrite <- M₂. rewrite M₁. auto. }
  { rewrite <- M₁. rewrite M₂. auto. }
Qed.
```],
  "연습문제 wp_equiv_iff_wp_pre_and_wp_weakest": body => [
==== 연습문제: 별 2개, 표준, 특히 유용 (wp\_equiv\_iff\_wp\_pre\_and\_wp\_weakest) <slf-WPsem-lab299>

#body
],
  "wp_equiv_iff_wp_pre_and_wp_weakest": linked(48)[```coq
Lemma wp_equiv_iff_wp_pre_and_wp_weakest : ∀ wp',
  (   (∀ t Q, triple t (wp' t Q) Q) (* wp_pre *)
   ∧ (∀ t H Q, triple t H Q → H ==> wp' t Q)) (* wp_weakest *)
  ↔
  (∀ t H Q, H ==> wp' t Q ↔ triple t H Q). (* wp_equiv *)
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  // 텍사스 삼중쌍
  "텍사스 삼중쌍 1": linked(49)[```coq
Module TexanTriples.
```],
  // 1. 예제
  "triple_ref": linked(50)[```coq
Parameter triple_ref : ∀ v,
  triple (val_ref v)
    \[]
    (funloc p ⇒ p ~~> v).
```],
  "wp_ref": linked(51)[```coq
Parameter wp_ref : ∀ Q v,
  \[] \* (\∀ p, p ~~> v \−∗ Q (val_loc p)) ==> wp (val_ref v) Q.
```],
  "wp_ref_0": linked(52)[```coq
Lemma wp_ref_0 : ∀ v,
  \[] ==> wp (val_ref v) (funloc p ⇒ p ~~> v).
Proof using. intros. rewrite wp_equiv. applys triple_ref. Qed.
```],
  "wp_ref_1": linked(53)[```coq
Lemma wp_ref_1 : ∀ Q v,
  ((funloc p ⇒ p ~~> v) \−−∗ Q) ==> wp (val_ref v) Q.
Proof using. intros. xchange (wp_ref_0 v). applys wp_ramified. Qed.
```],
  "wp_ref_2": linked(54)[```coq
Lemma wp_ref_2 : ∀ Q v,
  (\∀ r,     (\∃ p, \[r = val_loc p] \* p ~~> v) \−∗ Q r)
              ==> wp (val_ref v) Q.
Proof using. intros. applys himpl_trans wp_ref_1. xsimpl. Qed.
```],
  "wp_ref_3": linked(55)[```coq
Lemma wp_ref_3 : ∀ Q v,
  (\∀ p, (p ~~> v) \−∗ Q (val_loc p)) ==> wp (val_ref v) Q.
Proof using.
  intros. applys himpl_trans_r wp_ref_2. xsimpl. intros ? p →.
  xchange (hforall_specialize p).
Qed.
```],
  // 2. 일반적인 패턴
  "texan_triple_equiv": linked(56)[```coq
Lemma texan_triple_equiv : ∀ t H A (Hof:val→A→hprop) (vof:A→val),
      (triple t H (fun r ⇒ \∃ x, \[r = vof x] \* Hof r x))
  ↔ (∀ Q, H \* (\∀ x, Hof (vof x) x \−∗ Q (vof x)) ==> wp t Q).
Proof using.
  intros. rewrite <- wp_equiv. iff M.
  { intros Q. xchange M. applys wp_ramified_trans.
    xsimpl. intros r x →.
    xchange (hforall_specialize x). }
  { applys himpl_trans_r M. xsimpl¬. }
Qed.
```],
  // 3. 추가 예제
  "3. 추가 예제 1": linked(57)[```coq
Section WpSpecRef.
```],
  "wp_get": linked(58)[```coq
Lemma wp_get : ∀ v p Q,
  (p ~~> v) \* (p ~~> v \−∗ Q v) ==> wp (val_get p) Q.
Proof using.
  intros. rewrite wp_equiv. applys triple_conseq_frame.
  { applys triple_get. } { applys himpl_refl. } { xsimpl. intros ? →. auto. }
Qed.

Lemma wp_set : ∀ v w p Q,
  (p ~~> v) \* (\∀ r, p ~~> w \−∗ Q r) ==> wp (val_set p w) Q.
Proof using.
  intros. rewrite wp_equiv. applys triple_conseq_frame.
  { applys triple_set. } { applys himpl_refl. }
  { intros r. xchange (hforall_specialize r). xsimpl. }
Qed.

Lemma wp_free : ∀ v p Q,
  (p ~~> v) \* (\∀ r, Q r) ==> wp (val_free p) Q.
Proof using.
  intros. rewrite wp_equiv. applys triple_conseq_frame.
  { applys triple_free. } { applys himpl_refl. }
  { intros r. xchange (hforall_specialize r). }
Qed.
```],
  "triple_set'": linked(59)[```coq
Parameter triple_set' : ∀ w p v,
  triple (val_set p w)
    (p ~~> v)
    (fun r ⇒ \[r = val_unit] \* p ~~> w).

Lemma wp_set' : ∀ v w p Q,
  (p ~~> v) \* (p ~~> w \−∗ Q val_unit) ==> wp (val_set p w) Q.
Proof using.
  intros. rewrite wp_equiv. applys triple_conseq_frame.
  { applys triple_set'. }
  { applys himpl_refl. }
  { xsimpl. intros ? →. auto. }
Qed.

Parameter triple_free' : ∀ p v,
  triple (val_free p)
    (p ~~> v)
    (fun r ⇒ \[r = val_unit]).

Lemma wp_free' : ∀ v w p Q,
  (p ~~> v) \* (Q val_unit) ==> wp (val_free p) Q.
Proof using.
  intros. rewrite wp_equiv. applys triple_conseq_frame.
  { applys triple_free'. }
  { applys himpl_refl. }
  { xsimpl. intros ? →. auto. }
Qed.

End WpSpecRef.
```],
  // 4. 연습문제
  "incr": linked(60)[```coq
Parameter incr : val.

Parameter triple_incr : ∀ (p:loc) (n:int),
  triple (incr p)
    (p ~~> n)
    (fun v ⇒ \[v = val_unit] \* (p ~~> (n+1))).
```],
  "연습문제 wp_incr": body => [
===== 연습문제: 별 3개, 표준, 특히 유용 (wp\_incr) <slf-WPsem-lab305>

#body
],
  "4. 연습문제 1": ```coq
(* 여기를 채우세요 *)
☐
```,
  "4. 연습문제 2": linked(61)[```coq
End TexanTriples.
```],
  // 역사적 배경
  "역사적 배경 1": ```coq
(* 2026-08-24 10:09 *)
```,
  // Lean 판에 처음에 없던 장으로 가는 링크 (Lean 판은 그 장이 들어오기 전까지 글자만 씁니다)
  "링크 slf-Triples": body => link(<slf-Triples>, body),
  "링크 slf-Bib-Dijstra-1975": body => link(<slf-Bib-Dijstra-1975>, body),
)

#wpsem(..side(ids, parts))

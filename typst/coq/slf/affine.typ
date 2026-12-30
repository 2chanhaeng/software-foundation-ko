// Affine: 아핀 분리 논리: 이 판의 몫. 본문은 /common/slf/affine.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/slf/affine.typ": affine
#show: chapter
#let linked = link-table(read("affine.links.tsv"))

#let ids = (
  "Affine": <slf-Affine>,
  "첫 번째 훑어보기": <slf-Affine-lab387>,
  "폐기 규칙의 필요성": <slf-Affine-lab388>,
  "폐기 규칙의 진술": <slf-Affine-lab389>,
  "수거 가능한 술어의 세밀한 제어": <slf-Affine-lab390>,
  "heap_affine과 haffine의 공리화": <slf-Affine-lab391>,
  "heap_affine의 정의와 성질": <slf-Affine-lab392>,
  "아핀 탑 힙 술어: GC": <slf-Affine-lab393>,
  "아핀 탑 술어의 정의": <slf-Affine-lab394>,
  "아핀 탑 술어의 성질": <slf-Affine-lab397>,
  "heap_affine의 인스턴스화 예": <slf-Affine-lab399>,
  "완전한 아핀 논리를 위한 heap_affine의 인스턴스화": <slf-Affine-lab400>,
  "완전한 선형 논리를 위한 heap_affine의 인스턴스화": <slf-Affine-lab401>,
  "부분적 아핀 분리 논리의 정의": <slf-Affine-lab402>,
  "삼중쌍 정의의 개선": <slf-Affine-lab403>,
  "기존 규칙의 건전성": <slf-Affine-lab404>,
  "폐기 규칙의 건전성": <slf-Affine-lab405>,
  "결합된 구조 규칙": <slf-Affine-lab410>,
  "더 자세히": <slf-Affine-lab413>,
  "WP 스타일의 폐기 규칙": <slf-Affine-lab414>,
  "부분적 아핀 분리 논리를 위한 WP의 정의": <slf-Affine-lab415>,
  "증명에서 폐기 규칙 활용하기": <slf-Affine-lab419>,
  "아핀 분리 논리에서의 증명 예": <slf-Affine-lab420>,
  "mkstruct의 수정된 정의": <slf-Affine-lab421>,
  "xaffine 택틱과 GC에 대한 xsimpl의 동작": <slf-Affine-lab424>,
  "폐기 규칙 적용을 위한 택틱": <slf-Affine-lab425>,
  "선택 자료": <slf-Affine-lab426>,
  "양화사에 대한 haffine 분배의 다른 진술": <slf-Affine-lab427>,
  "GC-Pre 규칙에서 GC-Post 규칙 유도하기": <slf-Affine-lab428>,
  "역사적 배경": <slf-Affine-lab429>,
  "Basic": <slf-Basic>,
  "Rules": <slf-Rules>,
  "Wand": <slf-Wand>,
  "WPsem": <slf-WPsem>,
  "slf-Bib-Gu_e9_neau_2c_-Jourdan_2c__Chargu_e9_raud_2c__and_Pottier_2019": <slf-Bib-Gu_e9_neau_2c_-Jourdan_2c__Chargu_e9_raud_2c__and_Pottier_2019>,
)

#let parts = (
  // Affine
  "Affine 1": linked(1)[```coq
Set Implicit Arguments.
From SLF Require Rules.
From SLF Require Export LibSepReference.

Implicit Types f : var.
Implicit Types b : bool.
Implicit Types v : val.
Implicit Types h : heap.
Implicit Types P : Prop.
Implicit Types H : hprop.
Implicit Types Q : val→hprop.
```],
  // 첫 번째 훑어보기
  // 폐기 규칙의 필요성
  "폐기 규칙의 필요성 1": linked(2)[```coq
Module MotivatingExample.
Export DemoPrograms.
```],
  "succ_using_incr": linked(3)[```coq
Definition succ_using_incr :=
  <{ fun 'n ⇒
       let 'p = ref 'n in
       incr 'p;
       ! 'p }>.
```],
  "triple_succ_using_incr": linked(4)[```coq
Lemma triple_succ_using_incr : ∀ (n:int),
  triple (succ_using_incr n)
    \[]
    (fun r ⇒ \[r = n+1] \* \∃ p, (p ~~> (n+1))).
Proof using.
  xwp. xapp. intros p. xapp. xapp. xsimpl. auto.
Qed.
```],
  "triple_succ_using_incr'": linked(5)[```coq
Lemma triple_succ_using_incr' : ∀ (n:int),
  triple (succ_using_incr n)
    \[]
    (fun r ⇒ \[r = n+1]).
Proof using.
  xwp. xapp. intros p. xapp. xapp. xsimpl. { auto. } (* 여기서 막힘 *)
Abort.
```],
  "폐기 규칙의 필요성 2": linked(6)[```coq
End MotivatingExample.
```],
  // 폐기 규칙의 진술
  "triple_hany_post": linked(7)[```coq
Parameter triple_hany_post : ∀ t H H' Q,
  triple t H (Q \*+ H') →
  triple t H Q.
```],
  "폐기 규칙의 진술 1": [
`triple_hany_post` 규칙을 사용하면, 남은 사후 조건을 언급하는 명세로부터 동기 예제에 대해 원하는 명세를 유도할 수 있음을 보여 봅시다.
],
  "폐기 규칙의 진술 2": linked(8)[```coq
Module MotivatingExampleSolved.
Export MotivatingExample.

Lemma triple_succ_using_incr' : ∀ (n:int),
  triple (succ_using_incr n)
    \[]
    (fun r ⇒ \[r = n+1]).
Proof using.
  intros. applys triple_hany_post. applys triple_succ_using_incr.
Qed.

End MotivatingExampleSolved.
```],
  "triple_hany_pre": linked(9)[```coq
Parameter triple_hany_pre : ∀ t H H' Q,
  triple t H Q →
  triple t (H \* H') Q.
```],
  // 수거 가능한 술어의 세밀한 제어
  // heap_affine과 haffine의 공리화
  "haffine": linked(10)[```coq
Module Preview.

Parameter haffine : hprop → Prop.

Parameter triple_haffine_post : ∀ t H H' Q,
  haffine H' →
  triple t H (Q \*+ H') →
  triple t H Q.

Parameter triple_haffine_pre : ∀ t H H' Q,
  haffine H' →
  triple t H Q →
  triple t (H \* H') Q.

End Preview.
```],
  "heap_affine": linked(11)[```coq
Parameter heap_affine : heap → Prop.
```],
  "heap_affine_empty": linked(12)[```coq
Parameter heap_affine_empty :
  heap_affine Fmap.empty.

Parameter heap_affine_union : ∀ h₁ h₂,
  heap_affine h₁ →
  heap_affine h₂ →
  Fmap.disjoint h₁ h₂ →
  heap_affine (Fmap.union h₁ h₂).
```],
  // heap_affine의 정의와 성질
  "heap_affine의 정의와 성질 1": linked(13)[```coq
Definition haffine (H:hprop) : Prop :=
  ∀ h, H h → heap_affine h.
```],
  "haffine_hempty": linked(14)[```coq
Lemma haffine_hempty :
  haffine \[].
Proof using.
  introv K. lets E: hempty_inv K. subst. applys heap_affine_empty.
Qed.

Lemma haffine_hpure : ∀ P,
  haffine \[P].
Proof using.
  intros. intros h K. lets (HP&M): hpure_inv K.
  subst. applys heap_affine_empty.
Qed.

Lemma haffine_hstar : ∀ H₁ H₂,
  haffine H₁ →
  haffine H₂ →
  haffine (H₁ \* H₂).
Proof using.
  introv M₁ M₂ K. lets (h₁&h₂&K₁&K₂&D&U): hstar_inv K.
  subst. applys* heap_affine_union.
Qed.

Lemma haffine_hexists : ∀ A (J:A→hprop),
  (∀ x, haffine (J x)) →
  haffine (\∃ x, (J x)).
Proof using. introv F₁ (x&Hx). applys* F₁. Qed.

Lemma haffine_hforall' : ∀ A (J:A→hprop),
  (∃ x, haffine (J x)) →
  haffine (\∀ x, (J x)).
Proof using.
  introv (x&Hx) M. lets N: hforall_inv M. applys* Hx.
Qed.
```],
  "haffine_hforall": linked(15)[```coq
Lemma haffine_hforall : ∀ A `{Inhab A} (J:A→hprop),
  (∀ x, haffine (J x)) →
  haffine (\∀ x, (J x)).
Proof using.
  introv IA M. applys haffine_hforall'. ∃ (arbitrary (A:=A)). applys M.
Qed.
```],
  "haffine_hstar_hpure_l": linked(16)[```coq
Lemma haffine_hstar_hpure_l : ∀ P H,
  (P → haffine H) →
  haffine (\[P] \* H).
Proof using. introv M. intros h K. rewrite hstar_hpure_l in K. applys* M. Qed.
```],
  // 아핀 탑 힙 술어: GC
  // 아핀 탑 술어의 정의
  "hgc": linked(17)[```coq
Definition hgc : hprop :=
  \∃ H, \[haffine H] \* H.

Declare Scope hgc_scope.
Open Scope hgc_scope.

Notation "\GC" := (hgc) : hgc_scope.
```],
  "연습문제 triple_frame": body => [
===== 연습문제: 별 2개, 표준, 특히 유용 (triple\_frame) <slf-Affine-lab395>

#body
],
  "hgc_intro": linked(18)[```coq
Lemma hgc_intro : ∀ h,
  heap_affine h →
  \GC h.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 hgc_inv": body => [
===== 연습문제: 별 2개, 표준, 선택 (hgc\_inv) <slf-Affine-lab396>

#body
],
  "hgc_inv": linked(19)[```coq
Lemma hgc_inv : ∀ h,
  \GC h →
  heap_affine h.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "hgc_eq_heap_affine": linked(20)[```coq
Lemma hgc_eq_heap_affine :
  hgc = heap_affine.
Proof using.
  intros. applys himpl_antisym.
  { intros h M. applys* hgc_inv. }
  { intros h M. applys* hgc_intro. }
Qed.
```],
  // 아핀 탑 술어의 성질
  "hstar_hgc_hgc": linked(21)[```coq
Lemma hstar_hgc_hgc :
  (\GC \* \GC) = \GC.
Proof using.
  unfold hgc. applys himpl_antisym.
  { xpull. intros H₁ K₁ H₂ K₂. xsimpl (H₁ \* H₂). applys* haffine_hstar. }
  { xpull. intros H K. xsimpl H \[]. auto. applys haffine_hempty. }
Qed.
```],
  "haffine_hgc": linked(22)[```coq
Lemma haffine_hgc :
  haffine \GC.
Proof using.
  applys haffine_hexists. intros H. applys haffine_hstar_hpure_l. auto.
Qed.
```],
  "himpl_hgc_r": linked(23)[```coq
Lemma himpl_hgc_r : ∀ H,
  haffine H →
  H ==> \GC.
Proof using. introv M. intros h K. applys hgc_intro. applys M K. Qed.
```],
  "hempty_himpl_hgc": linked(24)[```coq
Lemma hempty_himpl_hgc :
  \[] ==> \GC.
Proof using. applys himpl_hgc_r. applys haffine_hempty. Qed.
```],
  "연습문제 himpl_hgc_absorb": body => [
===== 연습문제: 별 3개, 표준, 특히 유용 (himpl\_hgc\_absorb) <slf-Affine-lab398>

#body
],
  "himpl_hgc_absorb_r": linked(25)[```coq
Lemma himpl_hgc_absorb_r : ∀ H,
  haffine H →
  \GC \* H ==> \GC.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "triple_hgc_post": linked(26)[```coq
Parameter triple_hgc_post : ∀ t H Q,
  triple t H (Q \*+ \GC) →
  triple t H Q.
```],
  // heap_affine의 인스턴스화 예
  // 완전한 아핀 논리를 위한 heap_affine의 인스턴스화
  "완전한 아핀 논리를 위한 heap_affine의 인스턴스화 1": linked(27)[```coq
Module FullyAffineLogic.
```],
  "완전한 아핀 논리를 위한 heap_affine의 인스턴스화 2": [
완전한 아핀 논리를 구성하려면, 모든 힙에 대해 성립하도록 `heap_affine`을 정의합니다.
],
  "heap_affine_def": linked(28)[```coq
Parameter heap_affine_def : ∀ h,
  heap_affine h = True.
```],
  "heap_affine_union": linked(29)[```coq
Lemma heap_affine_empty :
  heap_affine Fmap.empty.
Proof using. rewrite* heap_affine_def. Qed.

Lemma heap_affine_union : ∀ h₁ h₂,
  heap_affine h₁ →
  heap_affine h₂ →
  Fmap.disjoint h₁ h₂ →
  heap_affine (Fmap.union h₁ h₂).
Proof using. intros. rewrite* heap_affine_def. Qed.
```],
  "haffine_equiv": linked(30)[```coq
Lemma haffine_equiv : ∀ H,
  (haffine H) ↔ True.
Proof using.
  intros. iff M.
  { auto. }
  { unfold haffine. intros. rewrite* heap_affine_def. }
Qed.
```],
  "htop": linked(31)[```coq
Definition htop : hprop :=
  \∃ H, H.

Lemma hgc_eq_htop : hgc = htop.
Proof using.
  unfold hgc, htop. applys himpl_antisym.
  { xsimpl. }
  { xsimpl. intros. rewrite* haffine_equiv. }
Qed.

End FullyAffineLogic.
```],
  // 완전한 선형 논리를 위한 heap_affine의 인스턴스화
  "완전한 선형 논리를 위한 heap_affine의 인스턴스화 1": linked(32)[```coq
Module FullyLinearLogic.
```],
  "완전한 선형 논리를 위한 heap_affine의 인스턴스화 2": [
완전한 아핀 논리를 구성하려면, 빈 힙에 대해서만 성립하도록 `heap_affine`을 정의합니다.
],
  "완전한 선형 논리를 위한 heap_affine의 인스턴스화 3": linked(33)[```coq
Parameter heap_affine_def : ∀ h,
  heap_affine h = (h = Fmap.empty).
```],
  "완전한 선형 논리를 위한 heap_affine의 인스턴스화 4": linked(34)[```coq
Lemma heap_affine_empty :
  heap_affine Fmap.empty.
Proof using. rewrite* heap_affine_def. Qed.

Lemma heap_affine_union : ∀ h₁ h₂,
  heap_affine h₁ →
  heap_affine h₂ →
  Fmap.disjoint h₁ h₂ →
  heap_affine (Fmap.union h₁ h₂).
Proof using.
  introv K₁ K₂ D. rewrite heap_affine_def in *.
  subst. rewrite* Fmap.union_empty_r.
Qed.
```],
  "완전한 선형 논리를 위한 heap_affine의 인스턴스화 5": linked(35)[```coq
Lemma haffine_equiv : ∀ H,
  haffine H ↔ (H ==> \[]).
Proof using.
  intros. unfold haffine. iff M.
  { intros h K. specializes M K. rewrite heap_affine_def in M.
    subst. applys hempty_intro. }
  { intros h K. specializes M K. rewrite heap_affine_def.
    applys hempty_inv M. }
Qed.
```],
  "hgc_eq_hempty": linked(36)[```coq
Lemma hgc_eq_hempty : hgc = hempty.
Proof using.
  unfold hgc. applys himpl_antisym.
  { xpull. introv N. rewrite* haffine_equiv in N. }
  { xsimpl \[]. applys haffine_hempty. }
Qed.

End FullyLinearLogic.
```],
  // 부분적 아핀 분리 논리의 정의
  // 삼중쌍 정의의 개선
  "삼중쌍 정의의 개선 1": linked(37)[```coq
Module NewTriples.
```],
  "triple": ```coq
Definition triple (t:trm) (H:hprop) (Q:val→hprop) : Prop :=
  ∀ s, H s → eval s t Q.
```,
  "삼중쌍 정의의 개선 2": linked(38)[```coq
Definition triple (t:trm) (H:hprop) (Q:val→hprop) : Prop :=
  ∀ s, H s → eval s t (Q \*+ \GC).
```],
  // 기존 규칙의 건전성
  "기존 규칙의 건전성 1": [
`triples`의 정의에 `\GC`가 추가된 것을 반영하도록 분리 논리 규칙들의 건전성 증명을 갱신해 봅시다. 모든 규칙은 이전과 똑같은 증명 스크립트로 증명되며, 다만 `xsimpl`이 함축의 양쪽에 나타나는 `\GC`를 상쇄하기 위해 추가 작업을 할 수도 있습니다.
],
  "triple_conseq": linked(39)[```coq
Lemma triple_conseq : ∀ t H' Q' H Q,
  triple t H' Q' →
  H ==> H' →
  Q' ===> Q →
  triple t H Q.
Proof using.
  unfolds triple. introv M MH MQ HF. applys* eval_conseq. xsimpl*.
Qed.

Lemma triple_frame : ∀ t H Q H',
  triple t H Q →
  triple t (H \* H') (Q \*+ H').
Proof using.
  introv M HF. lets (h₁&h₂&M₁&M₂&MD&MU): hstar_inv (rm HF).
  subst. specializes M M₁. applys eval_conseq.
  { applys eval_frame M MD. } { xsimpl. intros h' →. applys M₂. }
Qed.

Lemma triple_hpure : ∀ t (P:Prop) H Q,
  (P → triple t H Q) →
  triple t (\[P] \* H) Q.
Proof using.
  introv M. intros h (h₁&h₂&M₁&M₂&D&U). destruct M₁ as (M₁&HP).
  lets E: hempty_inv HP. subst. rewrite Fmap.union_empty_l. applys¬M.
Qed.

Lemma triple_hexists : ∀ t (A:Type) (J:A→hprop) Q,
  (∀ (x:A), triple t (J x) Q) →
  triple t (hexists J) Q.
Proof using. introv M (x&K). applys M K. Qed.
```],
  "triple_seq": linked(40)[```coq
Lemma triple_seq : ∀ t₁ t₂ H Q H₁,
  triple t₁ H (fun v ⇒ H₁) →
  triple t₂ H₁ Q →
  triple (trm_seq t₁ t₂) H Q.
Proof using.
```],
  "기존 규칙의 건전성 2": linked(41)[```coq
  unfold triple. introv M₁ M₂. intros s Hs. applys eval_seq.
  { applys M₁ Hs. }
  { simpl. intros v₁ s₂ Hs₂. lets (h₁&h₂&N₁&N₂&D&->): hstar_inv (rm Hs₂).
    applys eval_conseq. { applys eval_frame D. applys* M₂. }
```],
  "기존 규칙의 건전성 3": linked(42)[```coq
    asserts R: ((= h₂) ==> \GC). { intros ? →. auto. } xchange (rm R).
    xchange hstar_hgc_hgc. xsimpl. }
Qed.
```],
  // 폐기 규칙의 건전성
  "연습문제 triple_hgc_post": body => [
===== 연습문제: 별 3개, 표준, 특히 유용 (triple\_hgc\_post) <slf-Affine-lab406>

#body
],
  "폐기 규칙의 건전성 1": linked(43)[```coq
Lemma triple_hgc_post : ∀ t H Q,
  triple t H (Q \*+ \GC) →
  triple t H Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 triple_haffine_post": body => [
===== 연습문제: 별 1개, 표준, 특히 유용 (triple\_haffine\_post) <slf-Affine-lab407>

#body
],
  "triple_haffine_post": linked(44)[```coq
Lemma triple_haffine_post : ∀ t H H' Q,
  haffine H' →
  triple t H (Q \*+ H') →
  triple t H Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 triple_hgc_post_from_triple_haffine_post": body => [
===== 연습문제: 별 1개, 표준, 선택 (triple\_hgc\_post\_from\_triple\_haffine\_post) <slf-Affine-lab408>

#body
],
  "triple_hgc_post_from_triple_haffine_post": linked(45)[```coq
Lemma triple_hgc_post_from_triple_haffine_post : ∀ t H Q,
  triple t H (Q \*+ \GC) →
  triple t H Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 triple_haffine_pre": body => [
===== 연습문제: 별 1개, 표준, 선택 (triple\_haffine\_pre) <slf-Affine-lab409>

#body
],
  "triple_haffine_pre": linked(46)[```coq
Lemma triple_haffine_pre : ∀ t H H' Q,
  haffine H' →
  triple t H Q →
  triple t (H \* H') Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  // 결합된 구조 규칙
  "연습문제 triple_conseq_frame_hgc": body => [
===== 연습문제: 별 2개, 표준, 선택 (triple\_conseq\_frame\_hgc) <slf-Affine-lab411>

#body
],
  "triple_conseq_frame_hgc": linked(47)[```coq
Lemma triple_conseq_frame_hgc : ∀ H₂ H₁ Q₁ t H Q,
  triple t H₁ Q₁ →
  H ==> H₁ \* H₂ →
  Q₁ \*+ H₂ ===> Q \*+ \GC →
  triple t H Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 triple_ramified_frame_hgc": body => [
===== 연습문제: 별 1개, 표준, 선택 (triple\_ramified\_frame\_hgc) <slf-Affine-lab412>

#body
],
  "triple_ramified_frame_hgc": linked(48)[```coq
Lemma triple_ramified_frame_hgc : ∀ H₁ Q₁ t H Q,
  triple t H₁ Q₁ →
  H ==> H₁ \* (Q₁ \−−∗ (Q \*+ \GC)) →
  triple t H Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  // 더 자세히
  // WP 스타일의 폐기 규칙
  // 부분적 아핀 분리 논리를 위한 WP의 정의
  "wp": linked(49)[```coq
Definition wp (t:trm) (Q:val→hprop) : hprop :=
  fun s ⇒ eval s t (Q \*+ \GC).
```],
  "wp_equiv": linked(50)[```coq
Lemma wp_equiv : ∀ t H Q,
  (H ==> wp t Q) ↔ (triple t H Q).
Proof using. iff M; introv Hs; applys M Hs. Qed.
```],
  "wp_conseq": linked(51)[```coq
Lemma wp_conseq : ∀ t Q₁ Q₂,
  Q₁ ===> Q₂ →
  wp t Q₁ ==> wp t Q₂.
Proof using.
  unfold wp. introv M. intros s Hs. applys* eval_conseq. xsimpl*.
Qed.

Lemma wp_frame : ∀ t H Q,
  (wp t Q) \* H ==> wp t (Q \*+ H).
Proof using.
  intros. unfold wp. intros h HF.
  lets (h₁&h₂&M₁&M₂&MD&MU): hstar_inv (rm HF).
  subst. applys eval_conseq.
  { applys eval_frame M₁ MD. }
  { xsimpl. intros h' →. applys M₂. }
Qed.
```],
  "연습문제 wp_hgc_post": body => [
===== 연습문제: 별 1개, 표준, 선택 (wp\_hgc\_post) <slf-Affine-lab416>

#body
],
  "wp_hgc_post": linked(52)[```coq
Lemma wp_hgc_post : ∀ t Q,
  wp t (Q \*+ \GC) ==> wp t Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 wp_haffine_pre": body => [
===== 연습문제: 별 3개, 표준, 선택 (wp\_haffine\_pre) <slf-Affine-lab417>

#body
],
  "wp_haffine_pre": linked(53)[```coq
Lemma wp_haffine_pre : ∀ t H Q,
  haffine H →
  (wp t Q) \* H ==> wp t Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 wp_haffine_pre 2": body => [
===== 연습문제: 별 3개, 표준, 선택 (wp\_haffine\_pre) <slf-Affine-lab418>

#body
],
  "wp_ramified": linked(54)[```coq
Lemma wp_ramified : ∀ Q₁ Q₂ t,
  (wp t Q₁) \* (Q₁ \−−∗ (Q₂ \*+ \GC)) ==> (wp t Q₂).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  // 증명에서 폐기 규칙 활용하기
  "xwp_lemma": linked(55)[```coq
Parameter xwp_lemma : ∀ v₁ v₂ x t₁ H Q,
  v₁ = val_fun x t₁ →
  H ==> wpgen ((x,v₂)::nil) t₁ Q →
  triple (trm_app v₁ v₂) H Q.
```],
  "xwp_lemma'": linked(56)[```coq
Lemma xwp_lemma' : ∀ v₁ v₂ x t₁ H Q,
  v₁ = val_fun x t₁ →
  H ==> wpgen ((x,v₂)::nil) t₁ (Q \*+ \GC) →
  triple (trm_app v₁ v₂) H Q.
Proof using. introv E M. applys triple_hgc_post. applys* xwp_lemma. Qed.
```],
  "증명에서 폐기 규칙 활용하기 1": linked(57)[```coq
Tactic Notation "xwp" :=
  intros; applys xwp_lemma';
  [ reflexivity | simpl; unfold wpgen_var; simpl ].
```],
  // 아핀 분리 논리에서의 증명 예
  "아핀 분리 논리에서의 증명 예 1": linked(58)[```coq
Module MotivatingExampleWithUpdatedXwp.
Export MotivatingExample.
```],
  "아핀 분리 논리에서의 증명 예 2": [
완전한 아핀 논리를 가정합니다.
],
  "haffine_hany": linked(59)[```coq
Parameter haffine_hany : ∀ (H:hprop),
  haffine H.
```],
  "아핀 분리 논리에서의 증명 예 3": linked(60)[```coq
Lemma triple_succ_using_incr : ∀ (n:int),
  triple (succ_using_incr n)
    \[]
    (fun r ⇒ \[r = n+1]).
Proof using.
  xwp. xapp. intros r. xapp. xapp. xsimpl. { auto. }
  (* 남은 참조를 \GC 술어에 흡수시키는 일만 남았습니다 *)
  applys himpl_hgc_r. applys haffine_hany.
Qed.
```],
  "아핀 분리 논리에서의 증명 예 4": linked(61)[```coq
End MotivatingExampleWithUpdatedXwp.
```],
  // mkstruct의 수정된 정의
  "mkstruct": ```coq
Definition mkstruct (F:formula) : formula :=
  fun Q ⇒ \∃ Q', (F Q') \* (Q' \−−∗ Q).
```,
  "mkstruct의 수정된 정의 1": linked(62)[```coq
Definition mkstruct (F:formula) : formula :=
  fun Q ⇒ \∃ Q', F Q' \* (Q' \−−∗ (Q \*+ \GC)).
```],
  "mkstruct_hgc": linked(63)[```coq
Lemma mkstruct_hgc : ∀ Q F,
  mkstruct F (Q \*+ \GC) ==> mkstruct F Q.
Proof using.
  intros. unfold mkstruct. set (X := hgc) at 3. replace X with (\GC \* \GC).
  { xsimpl. } { subst X. apply hstar_hgc_hgc. }
Qed.
```],
  "mkstruct_erase": linked(64)[```coq
Lemma mkstruct_erase : ∀ F Q,
  F Q ==> mkstruct F Q.
Proof using.
  intros. unfold mkstruct. xsimpl Q. apply himpl_hgc_r. apply haffine_hempty.
Qed.

Lemma mkstruct_conseq : ∀ F Q₁ Q₂,
  Q₁ ===> Q₂ →
  mkstruct F Q₁ ==> mkstruct F Q₂.
Proof using.
  introv WQ. unfold mkstruct. xpull. intros Q'. xsimpl Q'. xchange WQ.
Qed.

Lemma mkstruct_frame : ∀ F H Q,
  (mkstruct F Q) \* H ==> mkstruct F (Q \*+ H).
Proof using.
  intros. unfold mkstruct. xpull. intros Q'. xsimpl Q'.
Qed.

Lemma mkstruct_monotone : ∀ F₁ F₂ Q,
  (∀ Q, F₁ Q ==> F₂ Q) →
  mkstruct F₁ Q ==> mkstruct F₂ Q.
Proof using.
  introv WF. unfolds mkstruct. xpull. intros Q'. xchange WF. xsimpl Q'.
Qed.
```],
  "연습문제 mkstruct_haffine_post": body => [
==== 연습문제: 별 2개, 표준, 선택 (mkstruct\_haffine\_post) <slf-Affine-lab422>

#body
],
  "mkstruct_haffine_post": linked(65)[```coq
Lemma mkstruct_haffine_post : ∀ H Q F,
  haffine H →
  mkstruct F (Q \*+ H) ==> mkstruct F Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 mkstruct_haffine_pre": body => [
==== 연습문제: 별 2개, 표준, 선택 (mkstruct\_haffine\_pre) <slf-Affine-lab423>

#body
],
  "mkstruct_haffine_pre": linked(66)[```coq
Lemma mkstruct_haffine_pre : ∀ H Q F,
  haffine H →
  (mkstruct F Q) \* H ==> mkstruct F Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "mkstruct의 수정된 정의 2": linked(67)[```coq
End NewTriples.
```],
  // xaffine 택틱과 GC에 대한 xsimpl의 동작
  "xaffine 택틱과 GC에 대한 xsimpl의 동작 1": linked(68)[```coq
Module Xaffine.
```],
  "xaffine 택틱과 GC에 대한 xsimpl의 동작 2": [
`xaffine` 택틱은 `haffine` `H` 형태의 목표에 적용됩니다. 이 택틱은 `haffine`에 연관된 모든 분배 규칙을 사용해 목표를 단순화합니다. 마지막에는 `eauto` `with` `haffine`를 호출하는데, 이를 통해 현재 쓰고 있는 분리 논리 설정에서 `haffine`의 정의에 특화된 지식을 활용할 수 있습니다.
],
  "xaffine_demo": linked(69)[```coq
Create HintDb haffine.

Tactic Notation "xaffine" :=
  repeat match goal with ⊢ haffine ?H ⇒
    match H with
    | (hempty) ⇒ apply haffine_hempty
    | (hpure _) ⇒ apply haffine_hpure
    | (hstar _ _) ⇒ apply haffine_hstar
    | (hexists _) ⇒ apply haffine_hexists
    | (hforall _) ⇒ apply haffine_hforall
    | (hgc) ⇒ apply haffine_hgc
    | _ ⇒ eauto with haffine
    end
  end.

Lemma xaffine_demo : ∀ H₁ H₂ H₃,
  haffine H₁ →
  haffine H₃ →
  haffine (H₁ \* H₂ \* H₃).
Proof using. introv K₁ KJ. xaffine. (* haffine H2 가 남음 *) Abort.

End Xaffine.

Module XsimplExtended.
Import LibSepReference.
```],
  "xaffine 택틱과 GC에 대한 xsimpl의 동작 3": [
`xsimpl` 택틱은 보조정리 `himpl_hgc_r`를 사용해 `H` `==>` `\GC` 형태의 목표를 `haffine` `H`로 단순화하는 기능을 갖추도록 확장되어 있습니다. 예를 들어 `xsimpl`은 목표 `H₁` `\*` `H₂` `==>` `H₂` `\*` `\GC`를 `haffine` `H₁` 하나로 단순화할 수 있습니다.
],
  "xsimpl_xgc_demo": linked(70)[```coq
Lemma xsimpl_xgc_demo : ∀ H₁ H₂,
  H₁ \* H₂ ==> H₂ \* \GC.
Proof using. intros. xsimpl. (* haffine H1 이 남음 *) Abort.
```],
  "xsimpl_xaffine_demo": linked(71)[```coq
Lemma xsimpl_xaffine_demo : ∀ H₁ H₂,
  haffine H₁ →
  H₁ \* H₂ ==> H₂ \* \GC.
Proof using. introv K₁. xsimpl. Qed.

End XsimplExtended.
```],
  // 폐기 규칙 적용을 위한 택틱
  "폐기 규칙 적용을 위한 택틱 1": linked(72)[```coq
Module XGC.
Import LibSepReference.
```],
  "폐기 규칙 적용을 위한 택틱 2": [
이 절에서는 폐기 택틱 `xgc`, `xc_keep`, `xgc_post`를 소개합니다. 이 택틱들의 구현은 아래에 다시 적은 `mkstruct`의 폐기 성질을 활용합니다.
],
  "폐기 규칙 적용을 위한 택틱 3": linked(73)[```coq
Parameter mkstruct_hgc : ∀ Q F,
  mkstruct F (Q \*+ \GC) ==> mkstruct F Q.
```],
  "xgc_lemma": linked(74)[```coq
Lemma xgc_lemma: ∀ H₁ H₂ H F Q,
  H ==> H₁ \* H₂ →
  haffine H₁ →
  H₂ ==> mkstruct F Q →
  H ==> mkstruct F Q.
Proof using.
  introv WH K M. xchange WH. xchange M.
  applys himpl_trans mkstruct_frame.
  applys himpl_trans_r mkstruct_hgc.
  applys mkstruct_conseq. xsimpl.
Qed.

Tactic Notation "xgc" constr(H) :=
  eapply (@xgc_lemma H); [ xsimpl | xaffine | ].

Lemma xgc_demo : ∀ H₁ H₂ H₃ F Q,
  haffine H₂ →
  (H₁ \* H₂ \* H₃) ==> mkstruct F Q.
Proof using. introv K₂. xgc H₂. (* H2 를 지움 *) Abort.
```],
  "xgc_keep_demo": linked(75)[```coq
Tactic Notation "xgc_keep" constr(H) :=
  eapply (@xgc_lemma _ H); [ xsimpl | xaffine | ].

Lemma xgc_keep_demo : ∀ H₁ H₂ H₃ F Q,
  haffine H₁ →
  haffine H₃ →
  (H₁ \* H₂ \* H₃) ==> mkstruct F Q.
Proof using. introv K₁ K₃. xgc_keep H₂. Abort.
```],
  "xgc_post_lemma": linked(76)[```coq
Lemma xgc_post_lemma : ∀ H Q F,
  H ==> mkstruct F (Q \*+ \GC) →
  H ==> mkstruct F Q.
Proof using. introv M. xchange M. applys mkstruct_hgc. Qed.

Tactic Notation "xgc_post" :=
  apply xgc_post_lemma.
```],
  "폐기 규칙 적용을 위한 택틱 4": linked(77)[```coq
Lemma xgc_keep_demo : ∀ H₁ H₂ H₃ F Q,
  haffine H₁ →
  haffine H₃ →
  H₁ ==> mkstruct F (Q \*+ H₂ \*+ H₃) →
  H₁ ==> mkstruct F Q.
Proof using.
  introv K₁ K₃ M.
  xgc_post. (* 사후 조건 Q 에 \GC 를 추가 *)
  xchange M. applys mkstruct_conseq.
  xsimpl.
Qed.

End XGC.
```],
  // 선택 자료
  // 양화사에 대한 haffine 분배의 다른 진술
  "양화사에 대한 haffine 분배의 다른 진술 1": linked(78)[```coq
Module HaffineQuantifiers.
```],
  "haffine_hexists": ```coq
Lemma haffine_hexists : ∀ A (J:A→hprop),
  (∀ x, haffine (J x)) →
  haffine (\∃ x, (J x)).
Lemma haffine_hforall : ∀ A `{Inhab A} (J:A→hprop),
  (∀ x, haffine (J x)) →
  haffine (\∀ x, (J x)).
```,
  "haffine_post": linked(79)[```coq
Definition haffine_post (A:Type) (J:A→hprop) : Prop :=
  ∀ x, haffine (J x).
```],
  "양화사에 대한 haffine 분배의 다른 진술 2": linked(80)[```coq
Lemma haffine_hexists : ∀ A (J:A→hprop),
  haffine_post J →
  haffine (hexists J).
Proof using. introv F₁ (x&Hx). applys* F₁. Qed.

Lemma haffine_hforall : ∀ A `{Inhab A} (J:A→hprop),
  haffine_post J →
  haffine (hforall J).
Proof using.
  introv IA F₁ Hx. lets N: hforall_inv Hx. applys* F₁ (arbitrary (A:=A)).
Qed.

End HaffineQuantifiers.
```],
  // GC-Pre 규칙에서 GC-Post 규칙 유도하기
  "GC-Pre 규칙에서 GC-Post 규칙 유도하기 1": linked(81)[```coq
Module FromPreToPostGC.
Import Rules ProofsSameSemantics.
```],
  "GC-Pre 규칙에서 GC-Post 규칙 유도하기 2": [
앞에서 우리는 프레임 규칙을 한 번 적용하는 것만으로 `triple_hgc_pre`를 `triple_hgc_post`로부터 유도할 수 있음을 증명했습니다. 그리고 거꾸로 규칙 `triple_hgc_post`도 `triple_hgc_pre`로부터 유도할 수 있지만 증명은 조금 더 복잡하다고 적었습니다. 이제 그 증명을 소개하겠습니다. 구체적으로, `triple_hgc_pre`를 가정하고 결과 `triple_hgc_post`를 증명해 봅시다.
],
  "triple_hgc_pre": linked(82)[```coq
Parameter triple_hgc_pre : ∀ t H Q,
  triple t H Q →
  triple t (H \* \GC) Q.

Parameter triple_hgc_post : ∀ t H Q,
  triple t H (Q \*+ \GC) →
  triple t H Q.
```],
  "eta_same_triples": linked(83)[```coq
Parameter eta_same_triples : ∀ (t:trm) (x:var) H Q,
   triple t H Q ↔ triple (trm_let x t x) H Q.
```],
  "triple_hgc_post_from_hgc_pre": linked(84)[```coq
Lemma triple_hgc_post_from_hgc_pre : ∀ t H Q,
  triple t H (Q \*+ \GC) →
  triple t H Q.
Proof using.
  introv M. rewrite (eta_same_triples t "x"). applys triple_let.
  { applys M. }
  { intros v. simpl. applys triple_hgc_pre. applys triple_val. auto. }
Qed.

End FromPreToPostGC.
```],
  // 역사적 배경
  "역사적 배경 1": ```coq
(* 2026-08-24 10:09 *)
```,
)

#affine(..side(ids, parts))

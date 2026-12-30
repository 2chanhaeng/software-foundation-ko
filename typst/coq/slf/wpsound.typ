// WPsound: 최약 사전 조건 생성기의 건전성: 이 판의 몫. 본문은 /common/slf/wpsound.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/slf/wpsound.typ": wpsound
#show: chapter
#let linked = link-table(read("wpsound.links.tsv"))

#let ids = (
  "WPsound": <slf-WPsound>,
  "더 자세한 내용": <slf-WPsound-lab376>,
  "술어 formula_sound의 정의": <slf-WPsound-lab377>,
  "순차의 경우의 건전성": <slf-WPsound-lab378>,
  "나머지 항 구성 요소에 대한 건전성": <slf-WPsound-lab379>,
  "술어 변환기 mkstruct의 건전성": <slf-WPsound-lab380>,
  "반복 치환의 성질을 담은 보조정리": <slf-WPsound-lab382>,
  "wpgen 건전성 증명의 주 귀납법": <slf-WPsound-lab383>,
  "닫힌 항에 대한 wpgen 건전성의 진술": <slf-WPsound-lab384>,
  "선택 사항": <slf-WPsound-lab385>,
  "반복 치환의 성질에 대한 증명": <slf-WPsound-lab386>,
)

#let parts = (
  // WPsound
  "WPsound 1": linked(1)[```coq
Set Implicit Arguments.
From SLF Require Import WPsem WPgen.
Import WPgenRec.

Implicit Types f : var.
Implicit Types b : bool.
Implicit Types v : val.
Implicit Types h : heap.
Implicit Types P : Prop.
Implicit Types H : hprop.
Implicit Types Q : val→hprop.
```],
  // 더 자세한 내용
  // 술어 formula_sound의 정의
  "wpgen_sound": ```coq
Parameter wpgen_sound : ∀ E t Q,
  wpgen E t Q ==> wp (isubst E t) Q.
```,
  "formula_sound": linked(2)[```coq
Definition formula_sound (t:trm) (F:formula) : Prop :=
  ∀ Q, F Q ==> wp t Q.
```],
  "술어 formula_sound의 정의 1": ```coq
Parameter wpgen_sound : ∀ E t,
  formula_sound (isubst E t) (wpgen E t).
```,
  // 순차의 경우의 건전성
  "wpgen_sound_seq_1": linked(3)[```coq
Parameter wpgen_sound_seq_1 : ∀ E t₁ t₂,
  formula_sound (isubst E (trm_seq t₁ t₂))
                (wpgen E (trm_seq t₁ t₂)).
```],
  "wpgen_sound_seq_2": linked(4)[```coq
Parameter wpgen_sound_seq_2 : ∀ E t₁ t₂,
  formula_sound (trm_seq (isubst E t₁) (isubst E t₂))
                (wpgen_seq (wpgen E t₁) (wpgen E t₂)).
```],
  "wpgen_sound_seq_3": linked(5)[```coq
Parameter wpgen_sound_seq_3 : ∀ E t₁ t₂,
  formula_sound (isubst E t₁) (wpgen E t₁) →
  formula_sound (isubst E t₂) (wpgen E t₂) →
  formula_sound (trm_seq (isubst E t₁) (isubst E t₂))
                (wpgen_seq (wpgen E t₁) (wpgen E t₂)).
```],
  "wpgen_seq_sound": linked(6)[```coq
Lemma wpgen_seq_sound : ∀ t₁' t₂' F₁ F₂,
  formula_sound t₁' F₁ →
  formula_sound t₂' F₂ →
  formula_sound (trm_seq t₁' t₂') (wpgen_seq F₁ F₂).
```],
  "순차의 경우의 건전성 1": linked(7)[```coq
Proof using.
  introv S₁ S₂.
  (* 건전성 진술을 드러냅니다 *)
  unfolds formula_sound.
  (* 사후 조건 Q를 하나 생각합니다 *)
  intros Q.
  (* wpgen_seq F1 F2를 드러냅니다. 이는 F1 (fun v ⇒ F2 Q)로 정의되어 있습니다. *)
  unfolds wpgen_seq.
  (* 함축의 추이성에 의해 *)
  applys himpl_trans.
  (* 순차에 대한 wp 스타일 추론 규칙을 적용합니다:
     wp t1 (fun v ⇒ wp t2 Q) ==> wp (trm_seq t1 t2) Q. *)
  2:{ applys wp_seq. }
  (* 귀납 가설을 활용해 마무리합니다 *)
  { applys himpl_trans.
    { applys S₁. }
    { applys wp_conseq. intros v. applys S₂. } }
Qed.
```],
  // 나머지 항 구성 요소에 대한 건전성
  "wpgen_val_sound": linked(8)[```coq
Lemma wpgen_val_sound : ∀ v,
  formula_sound (trm_val v) (wpgen_val v).
Proof using. intros. intros Q. unfolds wpgen_val. applys wp_val. Qed.

Lemma wpgen_let_sound : ∀ F₁ F2of x t₁ t₂,
  formula_sound t₁ F₁ →
  (∀ v, formula_sound (subst x v t₂) (F2of v)) →
  formula_sound (trm_let x t₁ t₂) (wpgen_let F₁ F2of).
Proof using.
  introv S₁ S₂. intros Q. unfolds wpgen_let. applys himpl_trans_r wp_let.
  applys himpl_trans S₁. applys wp_conseq. intros v. applys S₂.
Qed.

Lemma wpgen_if_sound : ∀ F₁ F₂ t₀ t₁ t₂,
  formula_sound t₁ F₁ →
  formula_sound t₂ F₂ →
  formula_sound (trm_if t₀ t₁ t₂) (wpgen_if t₀ F₁ F₂).
Proof using.
  introv S₁ S₂. intros Q. unfold wpgen_if. xpull. intros b →.
  applys himpl_trans_r wp_if. case_if. { applys S₁. } { applys S₂. }
Qed.

Lemma wpgen_app_sound : ∀ t,
  formula_sound t (wpgen_app t).
Proof using.
  intros t Q. unfold wpgen_app. xpull. intros H M. rewrite wp_equiv. apply M.
Qed.

Lemma wpgen_fail_sound : ∀ t,
  formula_sound t wpgen_fail.
Proof using. intros. intros Q. unfold wpgen_fail. xpull. Qed.

Lemma wpgen_fun_sound : ∀ x t₁ Fof,
  (∀ vx, formula_sound (subst x vx t₁) (Fof vx)) →
  formula_sound (trm_fun x t₁) (wpgen_fun Fof).
Proof using.
  introv M. intros Q. unfolds wpgen_fun. applys himpl_hforall_l (val_fun x t₁).
  xchange hwand_hpure_l.
  { intros. applys himpl_trans_r. { applys* wp_app_fun. } { applys* M. } }
  { applys wp_fun. }
Qed.

Lemma wpgen_fix_sound : ∀ f x t₁ Fof,
  (∀ vf vx, formula_sound (subst x vx (subst f vf t₁)) (Fof vf vx)) →
  formula_sound (trm_fix f x t₁) (wpgen_fix Fof).
Proof using.
  introv M. intros Q. unfolds wpgen_fix.
  applys himpl_hforall_l (val_fix f x t₁). xchange hwand_hpure_l.
  { intros. applys himpl_trans_r. { applys* wp_app_fix. } { applys* M. } }
  { applys wp_fix. }
Qed.
```],
  "wpgen_fun_val_sound": linked(9)[```coq
Lemma wpgen_fun_val_sound : ∀ x t,
  formula_sound (trm_fun x t) (wpgen_val (val_fun x t)).
Proof using. intros. intros Q. unfolds wpgen_val. applys wp_fun. Qed.

Lemma wpgen_fix_val_sound : ∀ f x t,
  formula_sound (trm_fix f x t) (wpgen_val (val_fix f x t)).
Proof using. intros. intros Q. unfolds wpgen_val. applys wp_fix. Qed.
```],
  // 술어 변환기 mkstruct의 건전성
  "mkstruct_sound": ```coq
Lemma mkstruct_sound : ∀ t F,
  formula_sound t F →
  formula_sound t (mkstruct F).
```,
  "mkstruct_wp": linked(10)[```coq
Lemma mkstruct_wp : ∀ t,
  mkstruct (wp t) = (wp t).
Proof using.
  intros. applys fun_ext_1. intros Q. applys himpl_antisym.
  { unfold mkstruct. xpull. intros H Q' M. applys wp_conseq_frame M. xsimpl. }
  { applys mkstruct_erase. }
Qed.
```],
  "술어 변환기 mkstruct의 건전성 1": linked(11)[```coq
Lemma mkstruct_sound : ∀ t F,
  formula_sound t F →
  formula_sound t (mkstruct F).
Proof using.
  introv M. unfolds formula_sound. intros Q.
  rewrite <- mkstruct_wp. applys mkstruct_monotone. applys M.
Qed.
```],
  "mkstruct_sound'": linked(12)[```coq
Lemma mkstruct_sound' : ∀ t F,
  formula_sound t F →
  formula_sound t (mkstruct F).
Proof using.
  introv M. unfolds formula_sound.
  (* 사후 조건 Q를 하나 생각합니다 *)
  intros Q.
  (* mkstruct의 정의를 드러냅니다 *)
  unfolds mkstruct.
  (* mkstruct의 정의에서 양화된 Q'를 꺼냅니다 *)
  xsimpl. intros Q'.
  (* ∀ Q, F Q ==> wp t Q에 대한 가정을 활용합니다 *)
  xchange (M Q').
  (* wp에 대한 구조 규칙을 써서 마무리합니다. *)
  applys wp_ramified.
Qed.
```],
  "연습문제 mkstruct_idempotent": body => [
==== 연습문제: 별 3개, 표준, 특히 유용 (mkstruct\_idempotent) <slf-WPsound-lab381>

#body
],
  "mkstruct_idempotent": linked(13)[```coq
Lemma mkstruct_idempotent : ∀ F,
  mkstruct (mkstruct F) = mkstruct F.
Proof using.
  intros. apply fun_ext_1. intros Q. applys himpl_antisym.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  // 반복 치환의 성질을 담은 보조정리
  "isubst_nil": linked(14)[```coq
Parameter isubst_nil : ∀ t,
  isubst nil t = t.
```],
  "isubst_rem": linked(15)[```coq
Parameter isubst_rem : ∀ x v E t,
  isubst ((x,v)::E) t = subst x v (isubst (rem x E) t).
```],
  // wpgen 건전성 증명의 주 귀납법
  "wpgen_sound_induct": linked(16)[```coq
Lemma wpgen_sound_induct : ∀ E t,
  formula_sound (isubst E t) (wpgen E t).
Proof using.
  intros. gen E. induction t; intros; simpl;
   applys mkstruct_sound. (* 모든 경우에 공통 *)
  { applys wpgen_val_sound. }
  { rename v into x. unfold wpgen_var. case_eq (lookup x E).
    { intros v EQ. applys wpgen_val_sound. }
    { intros N. applys wpgen_fail_sound. } }
  { applys wpgen_fun_sound.
     { intros vx. rewrite <- isubst_rem. applys IHt. } }
  { introv IH. applys wpgen_fix_sound IH.
    { intros vf vx. rewrite <- isubst_rem_2. applys IHt. } }
  { applys wpgen_app_sound. }
  { applys wpgen_seq_sound. { applys IHt1. } { applys IHt2. } }
  { rename v into x. applys wpgen_let_sound.
    { applys IHt1. }
    { intros v. rewrite <- isubst_rem. applys IHt2. } }
  { applys wpgen_if_sound. { applys IHt2. } { applys IHt3. } }
Qed.
```],
  // 닫힌 항에 대한 wpgen 건전성의 진술
  "닫힌 항에 대한 wpgen 건전성의 진술 1": linked(17)[```coq
Lemma wpgen_sound : ∀ t Q,
  wpgen nil t Q ==> wp t Q.
Proof using.
  introv M. lets N: (wpgen_sound nil t). rewrite isubst_nil in N. applys* N.
Qed.
```],
  "triple_of_wpgen": linked(18)[```coq
Lemma triple_of_wpgen : ∀ t H Q,
  H ==> wpgen nil t Q →
  triple t H Q.
Proof using.
  introv M. rewrite <- wp_equiv. xchange M. applys wpgen_sound.
Qed.
```],
  "닫힌 항에 대한 wpgen 건전성의 진술 2": [
보조정리 `triple_app_fun_from_wpgen`은 택틱 `xwp` 구현의 핵심입니다. 이 보조정리는 triple\_of\_wpgen\]을 함수 적용에 대한 삼중쌍을 세우는 데 맞게 특수화한 버전입니다. 본질적으로 이 보조정리는 규칙 `triple_app_fun`을 다시 표현한 것이지만, 함수 본문에 대해 `wpgen`의 평가를 일으킨다는 점이 다릅니다.
],
  "triple_app_fun_from_wpgen": linked(19)[```coq
Lemma triple_app_fun_from_wpgen : ∀ v₁ v₂ x t₁ H Q,
  v₁ = val_fun x t₁ →
  H ==> wpgen ((x,v₂)::nil) t₁ Q →
  triple (trm_app v₁ v₂) H Q.
Proof using.
  introv M₁ M₂. applys triple_app_fun M₁.
  asserts_rewrite (subst x v₂ t₁ = isubst ((x,v₂)::nil) t₁).
  { rewrite isubst_rem. rewrite* isubst_nil. }
  rewrite <- wp_equiv. xchange M₂. applys wpgen_sound_induct.
Qed.
```],
  "triple_app_fix_from_wpgen": linked(20)[```coq
Lemma triple_app_fix_from_wpgen : ∀ v₁ v₂ f x t₁ H Q,
  v₁ = val_fix f x t₁ →
  H ==> wpgen ((f,v₁)::(x,v₂)::nil) t₁ Q →
  triple (trm_app v₁ v₂) H Q.
Proof using.
  introv M₁ M₂. applys triple_app_fix M₁.
  asserts_rewrite (subst x v₂ (subst f v₁ t₁)
                 = isubst ((f,v₁)::(x,v₂)::nil) t₁).
  { rewrite isubst_rem_2. rewrite* isubst_nil. }
  rewrite <- wp_equiv. xchange M₂. applys wpgen_sound_induct.
Qed.
```],
  // 선택 사항
  // 반복 치환의 성질에 대한 증명
  "반복 치환의 성질에 대한 증명 1": linked(21)[```coq
Module IsubstProp.

Open Scope liblist_scope.

Implicit Types E : ctx.
```],
  "반복 치환의 성질에 대한 증명 2": ```coq
isubst nil t = t

subst x v (isubst (rem x E) t) = isubst ((x,v)::E) t
```,
  "반복 치환의 성질에 대한 증명 3": [
첫 번째 보조정리는 귀납법으로 간단히 증명됩니다. TLC 택틱 `fequals`는 Rocq의 택틱 `f_equal`을 강화한 변형입니다.
],
  "반복 치환의 성질에 대한 증명 4": linked(22)[```coq
Lemma isubst_nil : ∀ t,
  isubst nil t = t.
Proof using.
  intros t. induction t; simpl; fequals.
Qed.
```],
  "반복 치환의 성질에 대한 증명 5": [
시작하기 전에, 변수 동등성에 대한 경우 분석을 도와주는 택틱 `case_var`를 설명하고, 바인딩 하나를 제거한 문맥에서 조회한 결과를 기술하는 보조 보조정리를 증명합니다. 이 택틱은 `LibSepVar.v` 파일에 다음과 같이 정의되어 있습니다.
],
  "반복 치환의 성질에 대한 증명 6": ```coq
Tactic Notation "case_var" :=
  repeat rewrite var_eq_spec in *; repeat case_if.
```,
  "반복 치환의 성질에 대한 증명 7": [
택틱 `case_var*`는 `case_var` 다음에 자동화(본질적으로 `eauto`)를 실행하는 것의 약칭입니다.
],
  "subst_eq_isubst_one": linked(23)[```coq
Lemma subst_eq_isubst_one : ∀ x v t,
  subst x v t = isubst ((x,v)::nil) t.
Proof using.
  intros. induction t; simpl.
  { fequals. }
  { case_var*. }
  { fequals. case_var*. { rewrite* isubst_nil. } }
  { fequals. case_var; try case_var; simpl; try case_var;
              try rewrite isubst_nil; auto. }
  { fequals*. }
  { fequals*. }
  { fequals*. case_var*. { rewrite* isubst_nil. } }
  { fequals*. }
Qed.
```],
  "lookup_rem": linked(24)[```coq
Lemma lookup_rem : ∀ x y E,
  lookup x (rem y E) = if var_eq x y then None else lookup x E.
Proof using.
  intros. induction E as [|(z,v) E'].
  { simpl. case_var*. }
  { simpl. case_var*; simpl; case_var*. }
Qed.
```],
  "rem_app": linked(25)[```coq
Lemma rem_app : ∀ x E₁ E₂,
  rem x (E₁ ++ E₂) = rem x E₁ ++ rem x E₂.
Proof using.
  intros. induction E₁ as [|(y,w) E₁']; rew_list; simpl. { auto. }
  { case_var*. { rew_list. fequals. } }
Qed.
```],
  "ctx_equiv": linked(26)[```coq
Definition ctx_equiv E₁ E₂ :=
  ∀ x, lookup x E₁ = lookup x E₂.
```],
  "ctx_equiv_rem": linked(27)[```coq
Lemma ctx_equiv_rem : ∀ x E₁ E₂,
  ctx_equiv E₁ E₂ →
  ctx_equiv (rem x E₁) (rem x E₂).
Proof using.
  introv M. unfolds ctx_equiv. intros y.
  do 2 rewrite lookup_rem. case_var*.
Qed.
```],
  "isubst_ctx_equiv": linked(28)[```coq
Lemma isubst_ctx_equiv : ∀ t E₁ E₂,
  ctx_equiv E₁ E₂ →
  isubst E₁ t = isubst E₂ t.
Proof using.
  hint ctx_equiv_rem.
  intros t. induction t; introv EQ; simpl; fequals*.
  { rewrite EQ. auto. }
Qed.
```],
  "ctx_disjoint": linked(29)[```coq
Definition ctx_disjoint E₁ E₂ :=
  ∀ x v₁ v₂, lookup x E₁ = Some v₁ → lookup x E₂ = Some v₂ → False.
```],
  "ctx_disjoint_rem": linked(30)[```coq
Lemma ctx_disjoint_rem : ∀ x E₁ E₂,
  ctx_disjoint E₁ E₂ →
  ctx_disjoint (rem x E₁) (rem x E₂).
Proof using.
  introv D. intros y v₁ v₂ K₁ K₂. rewrite lookup_rem in *.
  case_var. applys* D K₁ K₂.
Qed.
```],
  "lookup_app": linked(31)[```coq
Lemma lookup_app : ∀ x E₁ E₂,
  lookup x (E₁ ++ E₂) = match lookup x E₁ with
                        | None ⇒ lookup x E₂
                        | Some v ⇒ Some v
                        end.
Proof using.
  introv. induction E₁ as [|(y,w) E₁']; rew_list; simpl; intros.
  { auto. }
  { case_var*. }
Qed.
```],
  "isubst_app": linked(32)[```coq
Lemma isubst_app : ∀ t E₁ E₂,
  isubst (E₁ ++ E₂) t = isubst E₂ (isubst E₁ t).
Proof using.
  hint ctx_disjoint_rem.
  intros t. induction t; simpl; intros.
  { fequals. }
  { rename v into x. rewrite* lookup_app.
    case_eq (lookup x E₁); introv K₁; case_eq (lookup x E₂); introv K₂; auto.
    { simpl. rewrite* K₂. }
    { simpl. rewrite* K₂. } }
  { fequals. rewrite* rem_app. }
  { fequals. do 2 rewrite* rem_app. }
  { fequals*. }
  { fequals*. }
  { fequals*. { rewrite* rem_app. } }
  { fequals*. }
Qed.
```],
  "isubst_app_swap": linked(33)[```coq
Lemma isubst_app_swap : ∀ t E₁ E₂,
  ctx_disjoint E₁ E₂ →
  isubst (E₁ ++ E₂) t = isubst (E₂ ++ E₁) t.
Proof using.
  introv D. applys isubst_ctx_equiv. applys* ctx_disjoint_equiv_app.
Qed.
```],
  "반복 치환의 성질에 대한 증명 8": linked(34)[```coq
Lemma isubst_rem : ∀ x v E t,
  isubst ((x, v)::E) t = subst x v (isubst (rem x E) t).
Proof using.
  intros. rewrite subst_eq_isubst_one. rewrite <- isubst_app.
  rewrite isubst_app_swap.
  { applys isubst_ctx_equiv. intros y. rew_list. simpl. case_var*.
    { rewrite lookup_rem. case_var*. } }
  { intros y v₁ v₂ K₁ K₂. simpls. case_var.
    { subst. rewrite lookup_rem in K₁. case_var*. } }
Qed.
```],
  "isubst_rem_2": linked(35)[```coq
Lemma isubst_rem_2 : ∀ f x vf vx E t,
    isubst ((f,vf)::(x,vx)::E) t
  = subst x vx (subst f vf (isubst (rem x (rem f E)) t)).
Proof using.
  intros. do 2 rewrite subst_eq_isubst_one. do 2 rewrite <- isubst_app.
  rewrite isubst_app_swap.
  { applys isubst_ctx_equiv. intros y. rew_list. simpl.
    do 2 rewrite lookup_rem. case_var*. }
  { intros y v₁ v₂ K₁ K₂. rew_listx in *. simpls.
    do 2 rewrite lookup_rem in K₁. case_var. }
Qed.

End IsubstProp.

(* 2026-08-24 10:09 *)
```],
)

#wpsound(..side(ids, parts))

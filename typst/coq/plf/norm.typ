// Norm: STLC의 정규화: 이 판의 몫. 본문은 /common/plf/norm.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/plf/norm.typ": norm
#show: chapter
#let linked = link-table(read("norm.links.tsv"))

#let ids = (
  "Norm": <plf-Norm>,
  "언어": <plf-Norm-lab488>,
  "구문과 연산 의미론": <plf-Norm-lab489>,
  "치환": <plf-Norm-lab490>,
  "축약": <plf-Norm-lab491>,
  "타이핑": <plf-Norm-lab492>,
  "약화": <plf-Norm-lab493>,
  "치환 (2)": <plf-Norm-lab494>,
  "보존": <plf-Norm-lab495>,
  "자유 변수와 닫힌 항": <plf-Norm-lab496>,
  "결정성": <plf-Norm-lab497>,
  "정규화": <plf-Norm-lab498>,
  "첫 번째 증명 시도": <plf-Norm-lab501>,
  "N 관계": <plf-Norm-lab502>,
  "N_T 소속 여부의 축약 불변성": <plf-Norm-lab504>,
  "두 번째 증명 시도": <plf-Norm-lab507>,
  "닫는 다중 치환과 인스턴스화": <plf-Norm-lab508>,
  "치환에 관한 추가 사실": <plf-Norm-lab509>,
  "다중 치환의 성질": <plf-Norm-lab513>,
  "인스턴스화의 일반적인 성질": <plf-Norm-lab516>,
  "N 인스턴스화의 성질": <plf-Norm-lab519>,
  "다단계 진행에 대한 합동 보조정리": <plf-Norm-lab521>,
  "N을 이용한 완성된 증명": <plf-Norm-lab523>,
  "논리적 술어를 통한 타입 안전성 (선택 사항)": <plf-Norm-lab525>,
  "첫 번째 증명 시도 (2)": <plf-Norm-lab526>,
  "St 술어와 Sv 술어": <plf-Norm-lab527>,
  "의미론적 타이핑": <plf-Norm-lab530>,
  "의미론적 타이핑의 예": <plf-Norm-lab531>,
  "치환과 인스턴스화의 추가 성질": <plf-Norm-lab532>,
  "다단계 진행에 관한 역전 보조정리": <plf-Norm-lab534>,
  "구문적 타이핑은 의미론적 타이핑을 함의한다": <plf-Norm-lab537>,
  "안전성 정리": <plf-Norm-lab539>,
  "plf-Bib-Pierce-2002": <plf-Bib-Pierce-2002>,
  "plf-Bib-Ahmed-2015": <plf-Bib-Ahmed-2015>,
  "MoreStlc": <plf-MoreStlc>,
  "Smallstep": <plf-Smallstep>,
  "plf-Bib-Mitchell-1996": <plf-Bib-Mitchell-1996>,
  "StlcProp": <plf-StlcProp>,
)

#let parts = (
  // Norm
  "Norm 1": linked(1)[```coq
(* 이 장은 Andrew Tolmach가 쓰고 관리합니다 *)

Set Warnings "-notation-overridden,-parsing,-deprecated-hint-without-locality".
From Stdlib Require Import List.
From Stdlib Require Import Strings.String.
From PLF Require Import Maps.
From PLF Require Import Smallstep.

Hint Constructors multi : core.
```],
  "연습문제 norm_fail": body => [
== 연습문제: 별 2개, 표준 (norm\_fail) <plf-Norm-lab487>

#body
],
  "manual_grade_for_norm_fail": linked(2)[```coq
(* 여기를 채우세요 *)

(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_norm_fail : option (nat×string) := None.
☐
```],
  // 언어
  "inv": ```coq
(* 편리한 택틱. *)
Ltac inv H := inversion H; subst; clear H.

Open Scope string.
```,
  // 구문과 연산 의미론
  "ty": linked(3)[```coq
Inductive ty : Type :=
  | Ty_Bool : ty
  | Ty_Arrow : ty → ty → ty
  | Ty_Prod  : ty → ty → ty.

Inductive tm : Type :=
    (* 순수 STLC *)
  | tm_var : string → tm
  | tm_app : tm → tm → tm
  | tm_abs : string → ty → tm → tm
    (* 불리언 *)
  | tm_true : tm
  | tm_false : tm
  | tm_if : tm → tm → tm → tm
    (* 쌍 *)
  | tm_pair : tm → tm → tm
  | tm_fst : tm → tm
  | tm_snd : tm → tm.

Declare Custom Entry stlc.

Notation "<{ e }>" := e (e custom stlc at level 99).
Notation "( x )" := x (in custom stlc, x at level 99).
Notation "x" := x (in custom stlc at level 0, x constr at level 0).
Notation "S -> T" := (Ty_Arrow S T) (in custom stlc at level 50, right associativity).
Notation "x y" := (tm_app x y) (in custom stlc at level 1, left associativity).
Notation "\ x : t , y" :=
  (tm_abs x t y) (in custom stlc at level 90, x at level 99,
                     t custom stlc at level 99,
                     y custom stlc at level 99,
                     left associativity).
Coercion tm_var : string >-> tm.

Notation "{ x }" := x (in custom stlc at level 1, x constr).

Notation "'Bool'" := Ty_Bool (in custom stlc at level 0).
Notation "'if' x 'then' y 'else' z" :=
  (tm_if x y z) (in custom stlc at level 89,
                    x custom stlc at level 99,
                    y custom stlc at level 99,
                    z custom stlc at level 99,
                    left associativity).
Notation "'true'"  := true (at level 1).
Notation "'true'"  := tm_true (in custom stlc at level 0).
Notation "'false'"  := false (at level 1).
Notation "'false'"  := tm_false (in custom stlc at level 0).

Notation "X * Y" :=
  (Ty_Prod X Y) (in custom stlc at level 2, X custom stlc, Y custom stlc at level 0).
Notation "( x ',' y )" := (tm_pair x y) (in custom stlc at level 0,
                                                x custom stlc at level 99,
                                                y custom stlc at level 99).
Notation "t '.fst'" := (tm_fst t) (in custom stlc at level 1).
Notation "t '.snd'" := (tm_snd t) (in custom stlc at level 1).
```],
  // 치환
  "subst": linked(4)[```coq
Reserved Notation "'[' x ':=' s ']' t" (in custom stlc at level 20, x constr).

Fixpoint subst (x : string) (s : tm) (t : tm) : tm :=
  match t with
  | tm_var y ⇒
      if x =? y then s else t
  | <{ \ y : T, t₁ }> ⇒
      if x =? y then t else <{ \y:T, [x:=s] t₁ }>
  | <{t₁ t₂}> ⇒
      <{ ([x:=s]t₁) ([x:=s]t₂)}>
  | <{true}> ⇒
      <{true}>
  | <{false}> ⇒
      <{false}>
  | <{if t₁ then t₂ else t₃}> ⇒
      <{if ([x:=s] t₁) then ([x:=s] t₂) else ([x:=s] t₃)}>
  | <{(t₁, t₂)}> ⇒
      <{( ([x:=s] t₁), ([x:=s] t₂) )}>
  | <{t₀.fst}> ⇒
      <{ ([x:=s] t₀).fst}>
  | <{t₀.snd}> ⇒
      <{ ([x:=s] t₀).snd}>
  end

  where "'[' x ':=' s ']' t" := (subst x s t) (in custom stlc).
```],
  // 축약
  "value": linked(5)[```coq
Inductive value : tm → Prop :=
  | v_abs : ∀ x T₂ t₁,
      value <{\x:T₂, t₁}>
  | v_true :
      value <{true}>
  | v_false :
      value <{false}>
  | v_pair : ∀ v₁ v₂,
      value v₁ →
      value v₂ →
      value <{(v₁, v₂)}>.

Hint Constructors value : core.

Reserved Notation "t '-->' t'" (at level 40).

Inductive step : tm → tm → Prop :=
  | ST_AppAbs : ∀ x T₂ t₁ v₂,
         value v₂ →
         <{(\x:T₂, t₁) v₂}> --> <{ [x:=v₂]t₁ }>
  | ST_App1 : ∀ t₁ t₁' t₂,
         t₁ --> t₁' →
         <{t₁ t₂}> --> <{t₁' t₂}>
  | ST_App2 : ∀ v₁ t₂ t₂',
         value v₁ →
         t₂ --> t₂' →
         <{v₁ t₂}> --> <{v₁  t₂'}>
  | ST_IfTrue : ∀ t₁ t₂,
      <{if true then t₁ else t₂}> --> t₁
  | ST_IfFalse : ∀ t₁ t₂,
      <{if false then t₁ else t₂}> --> t₂
  | ST_If : ∀ t₁ t₁' t₂ t₃,
      t₁ --> t₁' →
      <{if t₁ then t₂ else t₃}> --> <{if t₁' then t₂ else t₃}>
  | ST_Pair1 : ∀ t₁ t₁' t₂,
        t₁ --> t₁' →
        <{ (t₁,t₂) }> --> <{ (t₁' , t₂) }>
  | ST_Pair2 : ∀ v₁ t₂ t₂',
        value v₁ →
        t₂ --> t₂' →
        <{ (v₁, t₂) }> -->  <{ (v₁, t₂') }>
  | ST_Fst1 : ∀ t₀ t₀',
        t₀ --> t₀' →
        <{ t₀.fst }> --> <{ t₀'.fst }>
  | ST_FstPair : ∀ v₁ v₂,
        value v₁ →
        value v₂ →
        <{ (v₁,v₂).fst }> --> v₁
  | ST_Snd1 : ∀ t₀ t₀',
        t₀ --> t₀' →
        <{ t₀.snd }> --> <{ t₀'.snd }>
  | ST_SndPair : ∀ v₁ v₂,
        value v₁ →
        value v₂ →
        <{ (v₁,v₂).snd }> --> v₂

where "t '-->' t'" := (step t t').

Hint Constructors step : core.

Notation multistep := (multi step).
Notation "t₁ '-->*' t₂" := (multistep t₁ t₂) (at level 40).

Notation step_normal_form := (normal_form step).

Lemma value__normal : ∀ {t}, value t → step_normal_form t.
Proof with eauto.
  intros t H; induction H; intros [t' ST]; inversion ST...
Qed.
```],
  // 타이핑
  "context": linked(6)[```coq
Definition context := partial_map ty.

Reserved Notation "Gamma '|--' t '∈' T" (at level 40,
                                          t custom stlc, T custom stlc at level 0).

Inductive has_type : context → tm → ty → Prop :=
  (* 앞에서와 같음: *)
  (* 순수 STLC *)
  | T_Var : ∀ Gamma x T₁,
      Gamma x = Some T₁ →
      Gamma |-- x \in T₁
  | T_Abs : ∀ Gamma x T₁ T₂ t₁,
      (x ⊢> T₂ ; Gamma) |-- t₁ \in T₁ →
      Gamma |-- \x:T₂, t₁ \in (T₂ → T₁)
  | T_App : ∀ T₁ T₂ Gamma t₁ t₂,
      Gamma |-- t₁ \in (T₂ → T₁) →
      Gamma |-- t₂ \in T₂ →
      Gamma |-- t₁ t₂ \in T₁
  | T_True : ∀ Gamma,
       Gamma |-- true \in Bool
  | T_False : ∀ Gamma,
       Gamma |-- false \in Bool
  | T_If : ∀ t₁ t₂ t₃ T₁ Gamma,
      Gamma |-- t₁ \in Bool →
      Gamma |-- t₂ \in T₁ →
      Gamma |-- t₃ \in T₁ →
      Gamma |-- if t₁ then t₂ else t₃ \in T₁
  | T_Pair : ∀ Gamma t₁ t₂ T₁ T₂,
      Gamma |-- t₁ \in T₁ →
      Gamma |-- t₂ \in T₂ →
      Gamma |-- (t₁, t₂) \in (T₁ × T₂)
  | T_Fst : ∀ Gamma t₀ T₁ T₂,
      Gamma |-- t₀ \in (T₁ × T₂) →
      Gamma |-- t₀.fst \in T₁
  | T_Snd : ∀ Gamma t₀ T₁ T₂,
      Gamma |-- t₀ \in (T₁ × T₂) →
      Gamma |-- t₀.snd \in T₂

where "Gamma '|--' t '∈' T" := (has_type Gamma t T).

Hint Constructors has_type : core.
```],
  // 약화
  "weakening": linked(7)[```coq
Lemma weakening : ∀ {Gamma Gamma' t T},
     includedin Gamma Gamma' →
     Gamma  |-- t \in T  →
     Gamma' |-- t \in T.
Proof.
  intros Gamma Gamma' t T H Ht.
  generalize dependent Gamma'.
  induction Ht; eauto using includedin_update.
Qed.

Lemma weakening_empty : ∀ {Gamma t T},
     empty |-- t \in T  →
     Gamma |-- t \in T.
Proof.
  intros Gamma t T.
  eapply weakening.
  discriminate.
Qed.
```],
  // 치환 (2)
  "substitution_preserves_typing": linked(8)[```coq
Lemma substitution_preserves_typing : ∀ Gamma x U t v T,
  (x ⊢> U ; Gamma) |-- t \in T →
  empty |-- v \in U   →
  Gamma |-- [x:=v]t \in T.
Proof with eauto.
  intros Gamma x U t v T Ht Hv.
  generalize dependent Gamma. generalize dependent T.
  induction t; intros T Gamma H;
  (* 각 경우에서 H의 유도를 살펴보려 합니다 *)
    inv H; simpl; eauto.
  - (* var *)
    rename s into y. destruct (eqb_spec x y); subst.
    + (* x=y *)
      rewrite update_eq in H₂.
      injection H₂ as H₂; subst.
      apply weakening_empty. assumption.
    + (* x<>y *)
      apply T_Var. rewrite update_neq in H₂; auto.
  - (* abs *)
    rename s into y, t into S.
    destruct (eqb_spec x y); subst; apply T_Abs.
    + (* x=y *)
      rewrite update_shadow in H₅. assumption.
    + (* x<>y *)
      apply IHt.
      rewrite update_permute; auto.
Qed.
```],
  // 보존
  "preservation": linked(9)[```coq
 Theorem preservation : ∀ {t t' T},
   empty |-- t \in T  →
   t --> t'  →
   empty |-- t' \in T.
Proof with eauto.
  intros t t' T HT. generalize dependent t'.
  remember empty as Gamma.
  induction HT;
    intros t' HE; subst; inversion HE; subst...
  - (* T_App *)
    inversion HE; subst...
    + (* ST_AppAbs *)
      apply substitution_preserves_typing with T₂...
      inversion HT₁...
  - (* T_Fst *)
    inversion HT...
  - (* T_Snd *)
    inversion HT...
Qed.
```],
  // 자유 변수와 닫힌 항
  "appears_free_in": linked(10)[```coq
Inductive appears_free_in : string → tm → Prop :=
  | afi_var : ∀ (x : string),
      appears_free_in x <{ x }>
  | afi_app1 : ∀ x t₁ t₂,
      appears_free_in x t₁ → appears_free_in x <{ t₁ t₂ }>
  | afi_app2 : ∀ x t₁ t₂,
      appears_free_in x t₂ → appears_free_in x <{ t₁ t₂ }>
  | afi_abs : ∀ x y T₁₁ t₁₂,
        y ≠ x  →
        appears_free_in x t₁₂ →
        appears_free_in x <{ \y : T₁₁, t₁₂ }>
  (* 불리언 *)
  | afi_if₀ : ∀ x t₀ t₁ t₂,
      appears_free_in x t₀ →
      appears_free_in x <{ if t₀ then t₁ else t₂ }>
  | afi_if₁ : ∀ x t₀ t₁ t₂,
      appears_free_in x t₁ →
      appears_free_in x <{ if t₀ then t₁ else t₂ }>
  | afi_if₂ : ∀ x t₀ t₁ t₂,
      appears_free_in x t₂ →
      appears_free_in x <{ if t₀ then t₁ else t₂ }>
  (* 쌍 *)
  | afi_pair1 : ∀ x t₁ t₂,
      appears_free_in x t₁ →
      appears_free_in x <{ (t₁, t₂) }>
  | afi_pair2 : ∀ x t₁ t₂,
      appears_free_in x t₂ →
      appears_free_in x <{ (t₁ , t₂) }>
  | afi_fst : ∀ x t,
      appears_free_in x t →
      appears_free_in x <{ t.fst }>
  | afi_snd : ∀ x t,
      appears_free_in x t →
      appears_free_in x <{ t.snd }>.

Hint Constructors appears_free_in : core.

Definition closed (t:tm) :=
  ∀ x, ¬ appears_free_in x t.

Lemma free_in_context : ∀ x {t T Gamma},
   appears_free_in x t →
   Gamma |-- t \in T →
   Gamma x ≠ None.
Proof with eauto.
  intros x t T Gamma Hafi Htyp.
  induction Htyp; inv Hafi...
  - (* T_Var *)
    rewrite H; intro X; inv X.
  - (* T_Abs *)
    pose proof (IHHtyp H₄). rewrite update_neq in H; auto.
Qed.

Corollary typable_empty__closed : ∀ {t T},
    empty |-- t \in T  →
    closed t.
Proof.
  intros. unfold closed. intros x H₁.
  eapply free_in_context; eauto.
Qed.
```],
  // 결정성
  "solve_by_value_nf": linked(11)[```coq
Ltac solve_by_value_nf :=
  match goal with | H : value ?v, H' : ?v --> ?v' ⊢ _ ⇒
  exfalso; apply value__normal in H; eauto
  end.

Lemma step_deterministic :
   deterministic step.
Proof with eauto.
   unfold deterministic.
   intros t t' t'' E₁ E₂.
   generalize dependent t''.
   induction E₁; intros t'' E₂; inv E₂;
   try solve_by_invert; try f_equal; try solve_by_value_nf; eauto.
   - inv E₁; solve_by_value_nf.
   - inv H₂; solve_by_value_nf.
   - inv E₁; solve_by_value_nf.
   - inv H₂; solve_by_value_nf.
Qed.
```],
  // 정규화
  "halts": linked(12)[```coq
Definition halts  (t:tm) : Prop :=  ∃ t', t -->* t' ∧  value t'.
```],
  "연습문제 value_halts": body => [
=== 연습문제: 별 2개, 표준 (value\_halts) <plf-Norm-lab499>

#body

☐
],
  "value_halts": linked(13)[```coq
Lemma value_halts : ∀ {v}, value v → halts v.
Proof.
  (* 여기를 채우세요 *) Admitted.
```],
  "연습문제 step_preserves_halting": body => [
=== 연습문제: 별 3개, 표준 (step\_preserves\_halting) <plf-Norm-lab500>

#body

☐
],
  "step_preserves_halting": linked(14)[```coq
Lemma step_preserves_halting :
  ∀ {t t'}, (t --> t') → (halts t ↔ halts t').
Proof.
 intros t t' ST. unfold halts.
 split.
 (* 여기를 채우세요 *) Admitted.
```],
  // 첫 번째 증명 시도
  "normalization_try1": linked(15)[```coq
Theorem normalization_try1: ∀ {t T},
    empty |-- t \in T →
    halts t.
Proof.
  intros t T HT.
  (* 타이핑 가설에 대해 귀납법을 쓰려고 합니다. Rocq의
     induction 택틱을 쓰려면 먼저 임의의 문맥 Gamma로
     일반화하고, Gamma가 실제로는 언제나 비어 있다는
     사실을 따로 기억해 두어야 한다는 점을 떠올려 봅시다. *)
  remember empty as Gamma.
  induction HT; subst Gamma; intros.
  - (* Var *)
    (* 맨 변수는 빈 환경에서 타입을 가질 수 없으므로
       이 경우는 일어날 수 없습니다. *)
    rewrite apply_empty in H. inv H.
  - (* Abs *)
    (* 추상화는 이미 값이므로 이 경우는 바로 해결됩니다 *)
    apply value_halts.
    econstructor.
  - (* App *)
    unfold halts.
    (* 어려운 (사실은 불가능한) 경우이지만, 어디까지 갈 수
       있는지 봅시다. 적용이 값으로 축약될 수 있는 유일한
       방법은 어떻게든 ST_AppAbs 규칙을 쓰는 것입니다(그렇지
       않으면 축약 순서열은 여전히 적용인 항, 즉 결코 값이
       아닌 항에서 막혀 버립니다). 그 규칙을 적용할 수 있으려면
       t1은 추상화 항으로 축약되어야 하고 t2는 값으로
       축약되어야 합니다. 귀납 가설이 거의 그 지점까지
       데려다줍니다... *)
    destruct (IHHT1 eq_refl) as [v₁ [ST₁ V₁]].
    destruct (IHHT2 eq_refl) as [v₂ [ST₂ V₂]].
    (* 여전히 v1이 추상화 항이라는 것을 보여야 하는데,
       이는 보존 정리를 반복해서 쓰고 정준형에 대해 약간
       추론하면 할 수 있습니다. *)
    assert (HTV1: empty |-- v₁ \in (T₂ → T₁)).
    { clear - HT₁ ST₁. induction ST₁; eauto using preservation. }
    assert (V1ABS: ∃ x, ∃ t, v₁ = <{ \ x : T₂ , t }>).
    { inv V₁; inv HTV1; eauto. }
    destruct V1ABS as [x [t E]]. subst v₁.
    (* 이제 ST_App1과 ST_App2를 반복해서 쓰면 축약이 실제로
       ST_AppAbs를 쓰는 지점에 도달한다는 것을 보일 수 있습니다. *)
    assert (ST₁₁: <{ t₁ t₂ }> -->* <{ (\ x : T₂, t)  t₂ }>).
    { clear - ST₁. induction ST₁; eauto. (* ST_App1 사용 *) }
    assert (ST₂₂: <{ (\ x: T₂, t) t₂ }> -->* <{ (\ x : T₂, t) v₂ }>).
    { clear - ST₂. induction ST₂; eauto. (* ST_App2 사용 *) }
    assert (ST₂₃: <{ t₁ t₂ }> -->* <{ (\ x : T₂, t)  v₂ }>).
    { eapply multi_trans; eauto. }
    assert (STT: <{ t₁ t₂ }> -->* <{ [ x:= v₂ ] t }>).
    { eapply multi_trans; eauto. (* ST_AppAbs 사용 *) }
    (* 하지만 여기까지가 한계입니다. <{ [x := v2] t >}는
       원래 항의 구문적 부분 항이 아니므로 귀납 가설은
       이 항에 대해 아무것도 알려 주지 않습니다. 따라서
       이 항이 결국 값으로 축약된다는 것을 보일 방법이 없고,
       이 경우에서는 더 이상 할 수 있는 것이 없습니다. (덧붙이자면,
       나머지 경우들은 실제로 성공적으로 증명됩니다.) *)
Abort.
```],
  // N 관계
  "N 관계 1": [
Rocq에서 `N`의 정의를 형식화하려 하면 문제에 부딪힙니다. 가장 뻔한 형식화는 다음과 같은 매개변수화된 Inductive 명제일 것입니다.
],
  "N": ```coq
Inductive N : ty → tm → Prop :=
| N_bool : ∀ b t, empty |-- t \in <{ Bool }> →
                halts t →
                N <{ Bool }> t
| N_arrow : ∀ T₁ T₂ t, empty |-- t \in <{ T₁ → T₂ }> →
                halts t →
                (∀ s, N T₁ s → N T₂ <{t s}>) →
                N <{ T₁ → T₂ }> t.
```,
  "N 관계 2": [
안타깝게도 Rocq는 이 정의를 거부합니다. 귀납적 정의에 대한 _엄격한 양성 조건(strict positivity requirement)_을 어기기 때문인데, 이 조건은 정의하려는 타입이 생성자 인자의 타입 안에서 화살표의 왼쪽에 나타나면 안 된다는 것입니다. 여기서는 `N_arrow`의 세 번째 인자인 `(∀` `s,` `N` `T₁` `s` `→` `N` `T₂` `<{t` `s}>)`, 구체적으로는 그 안의 `N` `T₁` `s` 부분이 이 규칙을 어깁니다. (이 규칙을 적용할 때 생성자 인자들을 구분하는 가장 바깥쪽 화살표는 따지지 않습니다. 그것까지 따진다면 진정한 귀납적 성질은 아예 정의할 수 없을 것입니다!) 이런 규칙이 있는 이유는, 양성이 아닌 재귀로 정의된 타입을 쓰면 종료하지 않는 함수를 만들 수 있고, 알다시피 이는 Rocq의 논리적 건전성에 재앙이 되기 때문입니다. 이 경우 우리가 원하는 관계는 전혀 해롭지 않을 수도 있지만, 양성 검사를 통과하지 못하므로 Rocq는 여전히 이를 거부합니다.
],
  "연습문제 N_products": body => [
==== 연습문제: 별 3개, 표준, 특히 유용 (N\_products) <plf-Norm-lab503>

#body
],
  "manual_grade_for_N_products": linked(16)[```coq
Fixpoint N (T:ty) (t:tm) : Prop :=
  empty |-- t \in T ∧ halts t ∧
  (match T with
   | <{ Bool }>  ⇒ True
   | <{ T₁ → T₂ }> ⇒ (∀ s, N T₁ s → N T₂ <{t s}> )

   (* ... 곱을 다룰 때 다음 줄을 고치세요 *)
   | <{ T₁ × T₂ }> ⇒ False    (* 여기를 채우세요 *)
   end).
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_N_products : option (nat×string) := None.
☐
```],
  "N_halts": linked(17)[```coq
Lemma N_halts : ∀ {T t}, N T t → halts t.
Proof.
  intros.
  destruct T; unfold N in H; destruct H as [_ [H _]]; assumption.
Qed.

Lemma N_typable_empty : ∀ {T t}, N T t → empty |-- t \in T.
Proof.
  intros.
  destruct T; unfold N in H; destruct H as [H _]; assumption.
Qed.
```],
  // N_T 소속 여부의 축약 불변성
  "연습문제 step_preserves_N": body => [
==== 연습문제: 별 3개, 표준 (step\_preserves\_N) <plf-Norm-lab505>

#body

☐
],
  "step_preserves_N": linked(18)[```coq
Lemma step_preserves_N: ∀ {T t t'}, (t --> t') → N T t → N T t'.
Proof.
 induction T;  intros t t' E Nt; simpl in Nt ⊢ *;
               destruct Nt as [typable_empty_t [halts_t NN]].
  - (* Bool *)
    split;[|split].
    + eapply preservation; eauto.
    + apply (step_preserves_halting E); eauto.
    + auto.
  - (* Arrow *)
    split;[|split].
    + eapply preservation; eauto.
    + apply (step_preserves_halting E); eauto.
    + intros.
      eapply IHT2.
      × apply ST_App1. apply E.
      × apply NN; auto.
  (* 여기를 채우세요 *) Admitted.
```],
  "multistep_preserves_N": linked(19)[```coq
Lemma multistep_preserves_N : ∀ {T t t'},
  (t -->* t') → N T t → N T t'.
Proof.
  intros T t t' STM; induction STM; intros.
  - assumption.
  - apply IHSTM. eapply step_preserves_N.
    + apply H.
    + assumption.
Qed.
```],
  "연습문제 step_preserves_N'": body => [
==== 연습문제: 별 4개, 표준, 특히 유용 (step\_preserves\_N') <plf-Norm-lab506>

#body

☐
],
  "step_preserves_N'": linked(20)[```coq
Lemma step_preserves_N' : ∀ {T t t'},
  empty |-- t \in T → (t --> t') → N T t' → N T t.
Proof.
  (* 여기를 채우세요 *) Admitted.
```],
  "multistep_preserves_N'": linked(21)[```coq
Lemma multistep_preserves_N' : ∀ {T t} t',
  empty |-- t \in T → (t -->* t') → N T t' → N T t.
Proof.
  intros T t t' HT STM.
  induction STM; intros.
    assumption.
    eapply step_preserves_N'. assumption. apply H. apply IHSTM.
    eapply preservation;  eauto. auto.
Qed.
```],
  // 두 번째 증명 시도
  "typable_N_try1": linked(22)[```coq
Lemma typable_N_try1: ∀ t T,
    empty |-- t \in T →
    N T t.
Proof.
  intros t T HT.
  remember empty as Gamma. (* 앞에서와 마찬가지로 HT에 대해 귀납법을 쓰려면
                               이렇게 해야 합니다. *)
  induction HT; subst Gamma; intros.
  - (* Var *)
    (* t가 닫힌 항이므로 이 경우도 역시 일어날 수 없습니다. *)
    rewrite apply_empty in H. inv H.
  - (* Abs *)
    simpl; split; [| split].
    + econstructor; eauto.
    + eapply value_halts. econstructor.
    + intros s NS.
      (* 이제 이것이 어려운 (하위) 경우입니다.
         알고 있는 것을 정리해 보면, 먼저
         s가 값 v로 축약된다는 것을 알 수 있습니다 *)
      destruct (N_halts NS) as [v [STV V]].
      (* 게다가 축약에 대한 N의 불변성을 이용하면
         v가 N T2에 속한다는 것을 압니다. *)
      assert (NV: N T₂ v) by (eapply multistep_preserves_N; eauto).
      (* 또한 목표에 있는 적용은 치환으로 축약됩니다. *)
      assert (ST: <{ (\ x : T₂, t₁) s }> -->* <{ [x := v] t₁ }>).
      { eapply multi_trans with <{ (\ x : T₂, t₁) v }>.
        - clear - STV. induction STV; eauto. (* ST_App2 사용 *)
        - eapply multi_trans.
          + eapply multi_R; eapply ST_AppAbs; auto.
          + eapply multi_refl.
      }
      (* 그리고 목표에 있는 적용은 타입이 올바릅니다 *)
      assert (empty |-- (\x : T₂, t₁) s \in T₁).
      { econstructor.
        - econstructor; eauto.
        - eapply N_typable_empty; eauto.
      }
      (* 이제 역방향 단계에 대한 N의 불변성을 이용해
         목표를 단순화할 수 있습니다. *)
      eapply multistep_preserves_N'; eauto.
      (* 아쉽게도 이 목표를 증명할 방법이 없습니다! t1이 N에
         속한다는 것을 안다면 목표는 그럴듯해 보입니다. N 본문에
         N 항을 치환하면 N 결과가 나와야 "마땅"하니까요. 그리고
         t1은 원래 적용의 부분 항이므로, 귀납 가설이 그에 대해
         쓸모 있는 무언가를 알려 주리라 기대할 수도 있습니다.
         하지만 실제로 귀납 가설 IHHT는 전혀 쓸모가 없습니다.
         그 가정 ((x) ⊢> T2) = empty가 거짓이기 때문입니다! 게다가
         IHHT의 결론 N T1 t1은 애초에 말이 되지 않습니다. N에
         속한 항은 모두 닫힌 항인데 t1에는 x가 자유롭게 나타날 수 있으니까요.
         이 모든 것은 열린 항에 대해 말하는, 훨씬 더 일반적인
         귀납 가설이 필요하다는 것을 시사합니다. *)
      admit. (* 불가능! *)
  - (* App *)
    (* 적어도 이 경우는 예상대로 이제 바로 해결됩니다 *)
    eapply IHHT1; eauto.
Abort.
```],
  // 닫는 다중 치환과 인스턴스화
  "env": linked(23)[```coq
Definition env := list (string × tm).

Fixpoint msubst (ss:env) (t:tm) : tm :=
match ss with
| nil ⇒ t
| ((x,s)::ss') ⇒ msubst ss' <{ [x:=s]t }>
end.
```],
  "닫는 다중 치환과 인스턴스화 1": [
(변수, 타입) 쌍의 리스트를 사용해 타이핑 문맥을 거듭 확장하는 것에 대해 말하려면 비슷한 장치가 필요합니다. 이 리스트를 _타입 할당(type assignment)_이라고 부릅니다. 이는 지금까지 써 온 (#xlink(<lf-Maps>)[Maps]에서 개발한) 부분 맵보다 타이핑 문맥을 더 구체적으로 표현한 것입니다. 맵을 함수로 표현하는 방식은 여러 용도에서 매력적일 만큼 단순하지만, 큰 단점이 하나 있습니다. 맵의 정의역을 열거하거나 그에 대해 귀납법을 쓸 수 없다는 것입니다. 타입 할당에 대해서는 귀납법을 쓸 _수_ 있으며, 이것이 매우 유용한 것으로 드러납니다.
],
  "tass": linked(24)[```coq
Definition tass := list (string × ty).

Fixpoint mupdate (Gamma : context) (xts : tass) : context :=
  match xts with
  | nil ⇒ Gamma
  | ((x,v)::xts') ⇒ update (mupdate Gamma xts') x v
  end.
```],
  "tass_context": linked(25)[```coq
Definition tass_context (c:tass) := mupdate empty c.
Hint Unfold tass_context : core.
```],
  "R_closed": linked(26)[```coq
Definition R_closed (R: ty → tm → Prop) :=
  ∀ T t, R T t → closed t.
Hint Unfold R_closed : core.

Inductive instantiation (R: ty → tm → Prop)  (RC: R_closed R) :
                                            tass → env → Prop :=
| V_nil :
    instantiation R RC nil nil
| V_cons : ∀ x T v c e,
    value v → R T v →
    instantiation R RC c e →
    instantiation R RC ((x,T)::c) ((x,v)::e).
Hint Constructors instantiation: core.
```],
  // 치환에 관한 추가 사실
  "연습문제 vacuous_substitution": body => [
===== 연습문제: 별 3개, 표준, 선택 (vacuous\_substitution) <plf-Norm-lab510>

#body

☐
],
  "vacuous_substitution": linked(27)[```coq
Lemma vacuous_substitution : ∀ {t x},
     ¬ appears_free_in x t  →
     ∀ t', <{ [x:=t']t }> = t.
Proof with eauto.
  induction t; intros; simpl...
  (* 여기를 채우세요 *) Admitted.
```],
  "subst_closed": linked(28)[```coq
Lemma subst_closed: ∀ {t},
     closed t  →
     ∀ x t', <{ [x:=t']t }> = t.
Proof.
  intros. apply vacuous_substitution; auto.
Qed.
```],
  "연습문제 subst_not_afi": body => [
===== 연습문제: 별 3개, 표준, 선택 (subst\_not\_afi) <plf-Norm-lab511>

#body

☐
],
  "subst_not_afi": linked(29)[```coq
Lemma subst_not_afi : ∀ {t x v},
    closed v →  ¬ appears_free_in x <{ [x:=v]t }>.
Proof.
  (* 여기를 채우세요 *) Admitted.
```],
  "duplicate_subst": linked(30)[```coq
Lemma duplicate_subst : ∀ {t' x t v},
  closed v → <{ [x:=t]([x:=v]t') }> = <{ [x:=v]t' }>.
Proof.
  intros.
  eapply vacuous_substitution.
  apply subst_not_afi; auto.
Qed.
```],
  "연습문제 swap_subst": body => [
===== 연습문제: 별 3개, 표준 (swap\_subst) <plf-Norm-lab512>

#body

☐
],
  "swap_subst": linked(31)[```coq
Lemma swap_subst : ∀ {t x x₁ v v₁},
    x ≠ x₁ →
    closed v → closed v₁ →
    <{ [x₁:=v₁]([x:=v]t) }> = <{ [x:=v]([x₁:=v₁]t) }>.
Proof with eauto.
 induction t; intros; simpl.
  - (* var *)
   destruct (eqb_spec x s); destruct (eqb_spec x₁ s).
   + subst. exfalso...
   + subst. simpl. rewrite eqb_refl. apply subst_closed...
   + subst. simpl. rewrite eqb_refl. symmetry. apply subst_closed...
   + simpl. rewrite <- eqb_neq in n; rewrite n.
     rewrite <- eqb_neq in n₀; rewrite n₀...
  (* 여기를 채우세요 *) Admitted.
```],
  // 다중 치환의 성질
  "closed_env": linked(32)[```coq
Fixpoint closed_env (e:env) :=
  match e with
  | nil ⇒ True
  | (_,t)::e' ⇒ closed t ∧ closed_env e'
  end.

Fixpoint remove (n:string) (e: env) : env :=
  match e with
    | nil ⇒ nil
    | ((n',x)::nxs') ⇒
        if n' =? n then remove n nxs'
        else (n',x)::(remove n nxs')
  end.
```],
  "연습문제 msubst_subst": body => [
===== 연습문제: 별 3개, 표준, 특히 유용 (msubst\_subst) <plf-Norm-lab514>

#body

☐
],
  "msubst_subst": linked(33)[```coq
Lemma msubst_subst: ∀ {e x v t},
    closed v →
    closed_env e →
    msubst e <{ [x:=v]t }> = <{ [x:=v]  { msubst (remove x e) t }  }> .
Proof.
  (* 여기를 채우세요 *) Admitted.
```],
  "msubst_closed": linked(34)[```coq
Lemma msubst_closed: ∀ {t},
    closed t →
    ∀ {ss}, msubst ss t = t.
Proof.
  induction ss.
  - reflexivity.
  - destruct a. simpl. rewrite subst_closed; assumption.
Qed.
```],
  "msubst_abs": linked(35)[```coq
Lemma msubst_abs: ∀ {ss x T t},
  msubst ss <{ \ x : T, t }> = <{ \x : T, {msubst (remove x ss) t} }>.
Proof.
  induction ss; intros.
  - reflexivity.
  - destruct a. simpl. destruct (s =? x); simpl; auto.
Qed.
```],
  "연습문제 msubst_app": body => [
===== 연습문제: 별 2개, 표준, 특히 유용 (msubst\_app) <plf-Norm-lab515>

#body

☐
],
  "msubst_app": linked(36)[```coq
Lemma msubst_app : ∀ {ss t₁ t₂},
    msubst ss <{ t₁ t₂ }> = <{ {msubst ss t₁} ({msubst ss t₂}) }>.
Proof.
(* 여기를 채우세요 *) Admitted.
```],
  // 인스턴스화의 일반적인 성질
  "연습문제 instantiation_msubst": body => [
===== 연습문제: 별 3개, 표준, 특히 유용 (instantiation\_msubst) <plf-Norm-lab517>

#body

☐
],
  "instantiation_msubst": linked(37)[```coq
Lemma instantiation_msubst : ∀ {R RC c e},
    instantiation R RC c e →
    ∀ x T,
      tass_context c x = Some T →
      R T (msubst e x).
Proof.
  intros R RC c e V.
  induction V; intros x' T' G.
  (* 여기를 채우세요 *) Admitted.
```],
  "연습문제 instantiation_env_closed": body => [
===== 연습문제: 별 2개, 표준 (instantiation\_env\_closed) <plf-Norm-lab518>

#body

☐
],
  "instantiation_env_closed": linked(38)[```coq
Lemma instantiation_env_closed : ∀ {R RC c e},
    instantiation R RC c e →
    closed_env e.
Proof.
  (* 여기를 채우세요 *) Admitted.
```],
  // N 인스턴스화의 성질
  "N_closed": linked(39)[```coq
Lemma N_closed: R_closed N.
Proof.
  unfold R_closed. intros.
  eapply typable_empty__closed.
  eapply N_typable_empty; eauto.
Qed.
```],
  "연습문제 N_instantiation_preserves_typing": body => [
==== 연습문제: 별 3개, 표준 (N\_instantiation\_preserves\_typing) <plf-Norm-lab520>

#body

☐
],
  "N_instantiation_preserves_typing": linked(40)[```coq
Lemma N_instantiation_preserves_typing : ∀ {c e},
     instantiation N N_closed c e →
     ∀ Gamma t S, (mupdate Gamma c) |-- t \in S →
     Gamma |-- { (msubst e t) } \in S.
Proof.
    (* 여기를 채우세요 *) Admitted.
```],
  // 다단계 진행에 대한 합동 보조정리
  "연습문제 multistep_App2": body => [
==== 연습문제: 별 2개, 표준, 특히 유용 (multistep\_App2) <plf-Norm-lab522>

#body

☐
],
  "multistep_App2": linked(41)[```coq
Lemma multistep_App2 : ∀ {v t t'},
  value v → (t -->* t') → <{ v t }> -->* <{ v t' }>.
Proof.
(* 여기를 채우세요 *) Admitted.
```],
  // N을 이용한 완성된 증명
  "연습문제 typable_N": body => [
==== 연습문제: 별 5개, 표준, 특히 유용 (typable\_N) <plf-Norm-lab524>

#body

☐
],
  "typable_N": linked(42)[```coq
Lemma typable_N : ∀ c {t T},
    tass_context c |-- t \in T →
    ∀ e,
    instantiation N N_closed c e →
    N T (msubst e t).
Proof.
  intros c t T HT.
  (* 귀납법을 쓰기 전에 가설의 형태를
     조금 일반화해야 합니다 *)
  remember (tass_context c) as Gamma.
  generalize dependent c.
  induction HT; intros c HeqGamma e V;
    try rewrite HeqGamma in *; clear HeqGamma.
  - (* T_Var *)
    eapply instantiation_msubst; eauto.
  - (* T_Abs *)
    simpl.
    split;[|split].
    + eapply N_instantiation_preserves_typing; eauto.
    + rewrite msubst_abs. apply value_halts. apply v_abs.
    + intros.
      destruct (N_halts H) as [v [P Q]].
      pose proof (multistep_preserves_N P H).
      apply multistep_preserves_N' with (msubst ((x,v)::e) t₁).
      × eapply T_App.
        -- eapply N_instantiation_preserves_typing; eauto.
        -- eapply N_typable_empty; auto.
      × rewrite msubst_abs.
        eapply multi_trans.
        -- eapply multistep_App2; eauto.
        -- eapply multi_R.
           simpl. rewrite msubst_subst.
           ++ eapply ST_AppAbs; eauto.
           ++ eapply typable_empty__closed.
              apply (N_typable_empty H₀).
           ++ eapply instantiation_env_closed; eauto.
     × eapply (IHHT ((x,T₂)::c)).
       -- auto.
       -- constructor; auto.

  - (* T_App *)
    rewrite msubst_app.
    edestruct IHHT1 as [_ [_ P₁]]; eauto. fold N in P₁.
    apply P₁. eapply IHHT2; auto.

  (* 여기를 채우세요 *) Admitted.
```],
  "normalization": linked(43)[```coq
Theorem normalization : ∀ t T, empty |-- t \in T → halts t.
Proof.
  intros.
  replace t with (msubst nil t) by reflexivity.
  eapply N_halts.
  apply (typable_N nil); eauto.
Qed.
```],
  // 논리적 술어를 통한 타입 안전성 (선택 사항)
  "safe": linked(44)[```coq
Definition safe  (t:tm) : Prop :=
  ∀ t', t -->* t' → step_normal_form t' → value t'.
```],
  // 첫 번째 증명 시도 (2)
  "type_soundness_try1": linked(45)[```coq
Theorem type_soundness_try1: ∀ t T, empty |-- t \in T → safe t.
Proof.
  remember empty as Gamma. (* 앞에서와 마찬가지로 HT에 대해 귀납법을 쓰려면
                              이렇게 해야 합니다. *)
  intros t T HT.
  unfold safe.
  induction HT; subst Gamma; intros t' ST.
  - (* T_Var *)
    (* t가 빈 환경에서 타입을 가질 수 있으므로 이 경우는
       일어날 수 없습니다. *)
    inv H.
  - (* T_Abs *)
    (* t가 이미 값이므로(그리고 더 이상 진행할 수 없으므로)
       이 경우는 바로 해결됩니다. *)
    inv ST.
    + econstructor.
    + inv H.
  - (* T_App *)
    intros NFt'.
    (* 이것이 어려운 경우입니다. t'이 값일 수 있는 유일한 방법은
       ST 순서열이 어떻게든 ST_AppAbs 규칙을 쓰는 것입니다(그렇지 않으면
       결코 값이 아닌 어떤 적용 항에서 막혀 버립니다).
       그 규칙을 적용할 수 있으려면 t1은 추상화 항으로 축약되어야 하고
       t2는 값으로 축약되어야 합니다. 약간의 노력을 들이면
       이 사실들을 확립할 수 있습니다... *)
    (* 먼저 ST를 분석하면 t1이 t'에 이르는 도중 어딘가에서
       (ST_App1을 0번 이상 써서) 정규형으로 진행해야 한다는
       것을 알 수 있습니다. *)
    assert (N₁: ∃ t₁', t₁ -->* t₁'
                            ∧ step_normal_form t₁'
                            ∧ <{ t₁' t₂ }> -->* t').
    { admit. (* 이것은 ST에 대한 귀납법으로 증명할 수 있습니다 *) }
    destruct N₁ as [t₁' [ST₁ [NF₁ RST1]]].
    (* 첫 번째 귀납 가설에 따르면 t1'은 값이어야 합니다. *)
    assert (V₁: value t₁') by (eapply IHHT1; eauto).
    (* 이제 보존 정리를 써서 t1'이 Ty_Arrow 타입을 가진다는 것을 보일 수 있습니다. *)
    assert (HT₁': empty |-- t₁' \in (T₂ → T₁)).
    { clear - HT₁ ST₁. induction ST₁; eauto using preservation. }
    (* 그리고 Ty_Arrow 타입의 값은 추상화 항이어야 합니다. *)
    inversion HT₁'; subst; try (inv V₁; fail).
    (* 이제 RST1을 분석하면 t2가 t1'에 이르는 도중 어딘가에서
       (ST_App2를 0번 이상 써서) 정규형으로 진행해야 한다는
       것을 알 수 있습니다. *)
    assert (N₂: ∃ t₂', t₂ -->* t₂'
                            ∧ step_normal_form t₂'
                             ∧ <{ (\ x: T₂, t₀) t₂' }> -->* t').
    { admit. (* 이것은 RST1에 대한 귀납법으로 증명할 수 있습니다 *) }
    destruct N₂ as [t₂' [ST₂ [NF₂ RST2]]].
    (* 그리고 두 번째 귀납 가설에 따라 t2'은 값이어야 합니다. *)
    assert (V₂: value t₂') by (eapply IHHT2; eauto).
    (* 이제 드디어 St_AppAbs 규칙을 적용할 만큼
       사실이 충분히 모였습니다. *)
    assert (ONE:  <{ (\ x: T₂, t₀) t₂' }> --> <{ [x := t₂'] t₀ }>).
    { apply ST_AppAbs; eauto. }
    (* 하지만 안타깝게도 t0의 동작에 대해, 하물며 [x := t2'] t0
       (이것은 원래 t의 구문적 부분 항조차 아닙니다)에 대해
       무언가를 알려 주는 귀납 가설은 전혀 없습니다.
       따라서 이 경우에서는 더 이상 나아갈 수 없습니다. (나머지
       경우들은 실제로 성공적으로 증명됩니다.) *)
Abort.
```],
  // St 술어와 Sv 술어
  "St": ```coq
Fixpoint St (T:ty) (t: tm) : Prop :=
   ∀ t', t -->* t' → step_normal_form t' → Sv T t'
with Sv (T:ty) (t:tm) {struct T}  : Prop :=
   closed t ∧
      (match T with
       | <{ Bool }> ⇒ (t = <{ true }> ∨ t = <{ false }> )
       | <{ T₁ → T₂ }> ⇒
              ∃ x t₂,
                  t = <{ \x:T₁,t₂ }> ∧
                  ∀ s, Sv T₁ s → St T₂ <{ [x:=s] t₂ }>
       | <{ T₁ × T₂ }> ⇒ ... (* left for you to fill in *)
       end).
```,
  "St 술어와 Sv 술어 1": [
안타깝게도 Rocq는 이 정의들이 우리가 주장한 대로 (`T`에 대해) 구조적 재귀라는 것을 스스로 납득하지 못하므로 이 정의들을 거부합니다. 이 문제를 피하기 위해 `St`의 정의를 `Sv` 안에 인라인하는 표준적인 기법을 써서 아래의 정의를 얻습니다.
],
  "연습문제 Sv_products": body => [
==== 연습문제: 별 3개, 표준, 특히 유용 (Sv\_products) <plf-Norm-lab528>

#body
],
  "Sv": linked(46)[```coq
Fixpoint Sv (T:ty) (t:tm) {struct T}  : Prop :=
  closed t ∧
    (match T with
     | <{ Bool }> ⇒ (t = <{ true }> ∨ t = <{ false }> )
     | <{ T₁ → T₂ }> ⇒
         ∃ x t₂, t = <{ \x:T₁,t₂ }> ∧
                 (∀ s, Sv T₁ s →
                        (∀ t', <{ [x := s] t₂ }> -->* t' →
                               step_normal_form t' →
                               Sv T₂ t'))

   (* ... 곱을 다룰 때 다음 줄을 고치세요 *)
   | <{ T₁ × T₂ }> ⇒ False    (* 여기를 채우세요 *)
     end).
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_Sv_products : option (nat×string) := None.
☐
```],
  "St 술어와 Sv 술어 2": linked(47)[```coq
Definition St (T:ty) (t: tm) : Prop :=
  ∀ t', t -->* t' → step_normal_form t' → Sv T t'.
```],
  "연습문제 Sv_val": body => [
==== 연습문제: 별 2개, 표준 (Sv\_val) <plf-Norm-lab529>

#body

☐
],
  "Sv_val": linked(48)[```coq
Lemma Sv_val : ∀ {T t}, Sv T t → value t.
Proof.
  induction T; intros.
  - inv H. destruct H₁; subst; auto.
  - inv H. destruct H₁  as [x [t₂ [E _]]]; subst; auto.
  (* 여기를 채우세요 *) Admitted.
```],
  "Sv_St": linked(49)[```coq
Lemma Sv_St : ∀ {T t}, Sv T t → St T t.
Proof.
  intros.
  unfold St.
  intros. pose proof (Sv_val H). eapply value__normal in H₂.
  inv H₀; auto.
  exfalso; eapply H₂. eexists;  eauto.
Qed.
```],
  "St_safe": linked(50)[```coq
Lemma St_safe: ∀ {T t}, St T t → safe t.
Proof.
  intros.
  unfold safe.
  intros.
  unfold St in H.
  eapply Sv_val; eauto.
Qed.
```],
  "Sv_closed": linked(51)[```coq
Lemma Sv_closed: R_closed Sv.
Proof.
  unfold R_closed.
  intros. destruct T; destruct H; auto.
Qed.
```],
  // 의미론적 타이핑
  "의미론적 타이핑 1": [
주요 결과를 간결하게 진술하기 위해, 임의의 열린 항에 대한 "의미론적 타입" 개념을 정의하고 이를 `Gamma` `|=` `T` ∈ `t`로 씁니다. 그러면 우리의 주된 목표는 `Gamma` `⊢` `T` ∈ `t` `→` `Gamma` `|=` `T` ∈ `t`를 증명하는 것이 됩니다.
],
  "has_semantic_type": linked(52)[```coq
Definition has_semantic_type (Gamma: context) (t:tm) (T:ty) : Prop :=
  ∀ (c:tass), Gamma = tass_context c →
              ∀ (e:env), instantiation Sv Sv_closed c e →
                         St T (msubst e t).

Notation "Gamma '|==' t '∈' T" := (has_semantic_type Gamma t T) (at level 40,
                                          t custom stlc, T custom stlc at level 0).
```],
  // 의미론적 타이핑의 예
  "의미론적 타이핑의 예 1": linked(53)[```coq
Module Examples.
```],
  "empty_context": linked(54)[```coq
  Lemma empty_context : ∀ {R RC c e},
      instantiation R RC c e →
      tass_context c = empty →
      e = nil.
  Proof.
    intros.
    destruct c.
    - inv H. auto.
    - exfalso.
      unfold tass_context in H₀.
      simpl in H₀. destruct p.
      assert (((s) ⊢> t; (mupdate empty c) s) = empty s) by (rewrite H₀; auto).
      rewrite update_eq in H₁. rewrite apply_empty in H₁. inv H₁.
  Qed.
```],
  "hst_ex₁": linked(55)[```coq
  Remark hst_ex₁ : empty |== <{ if true then false else (false,false) }> \in Ty_Bool.
  Proof.
    unfold has_semantic_type.
    intros.
    erewrite empty_context; eauto.
    simpl.
    unfold St.
    intros.
    inv H₁.
    + unfold step_normal_form in H₂. exfalso; apply H₂; eauto.
    + inv H₃.
      × inv H₄.
        -- unfold Sv. split.
           ++ unfold closed. intros. intro. inv H₁.
           ++ right; auto.
        -- inv H₁.
      × inv H₈.
  Qed.
```],
  "x": linked(56)[```coq
  Definition x : string := "x".
  Hint Unfold x : core.
  Remark hst_ex₂: ∀ T, empty |== <{ (\ x : Bool, (x x)) (\x : Bool, (x x)) }> \in T.
  Proof.
    unfold has_semantic_type.
    intros.
    erewrite empty_context; eauto.
    simpl.
    unfold St.
    intros.
    remember <{ (\ x : Bool, (x x)) (\ x : Bool, (x x)) }> as t.
    induction H₁.
    + subst x₀. unfold step_normal_form in H₂. exfalso; apply H₂. eexists. eauto.
    + subst x₀. inv H₁.
      × simpl in H₃. simpl <{ [x := \ x : Bool, x x] x x }>  in IHmulti.
        eauto.
      × inv H₇.
      × inv H₈.
  Qed.

End Examples.
```],
  // 치환과 인스턴스화의 추가 성질
  "연습문제 instantiation_closes": body => [
==== 연습문제: 별 4개, 표준 (instantiation\_closes) <plf-Norm-lab533>

#body

☐
],
  "instantiation_closes": linked(57)[```coq
Lemma instantiation_closes: ∀ R RC c e,
    instantiation R RC c e →
    ∀ t T, tass_context c |-- t \in T →
    closed (msubst e t).
Proof.
  (* 힌트: 귀납 가설을 적절히 일반화하는 방법을 찾고 나면
     이 증명은 꽤 간단합니다. *)
  (* 여기를 채우세요 *) Admitted.
```],
  // 다단계 진행에 관한 역전 보조정리
  "다단계 진행에 관한 역전 보조정리 1": [
먼저 값인지 여부와 진행 가능 여부의 결정 가능성에 관한 기본적인 사실 몇 가지입니다. 고전 논리에서는 이 보조정리들이 배중률에서 곧바로 따라 나오지만, Rocq의 구성적 논리 환경에서는 직접 증명해야 한다는 점에 유의하세요. 두 번째 보조정리의 경우, 구성적 증명은 유용한 결과 항 `t'`을 줍니다. 이 증명을 자동화하는 데 사용자 정의 택틱을 써 보는 것도 생각해 보세요.
],
  "value_dec": linked(58)[```coq
Lemma value_dec : ∀ t, value t ∨ ¬ value t.
Proof.
  induction t; try (right; intro X; inv X; fail); try (left; auto; fail).
  destruct IHt1; destruct IHt2;
    try (right; intro X; inv X; contradiction);
    try (left; auto; fail).
Qed.
```],
  "연습문제 nf_dec": body => [
==== 연습문제: 별 3개, 표준, 특히 유용 (nf\_dec) <plf-Norm-lab535>

#body

☐
],
  "nf_dec": linked(59)[```coq
Lemma nf_dec : ∀ t, step_normal_form t ∨ ∃ t', t --> t'.
Proof with eauto.
(* 여기를 채우세요 *) Admitted.
```],
  "norm_App1": linked(60)[```coq
Lemma norm_App1 : ∀ {t₁ t₂ t'},
    <{ t₁ t₂ }> -->* t' → step_normal_form t' →
    ∃ t₁', t₁ -->* t₁'
                ∧ step_normal_form t₁'
                ∧ <{ t₁' t₂ }> -->* t'.
Proof.
  intros until 1.
  remember <{ t₁ t₂ }> as t.
  generalize dependent t₁.
  induction H; intros; subst x.
  - ∃ t₁.
    split; [|split]; eauto.
    intros [t' P]; eauto.
  - destruct (nf_dec t₁) as [P|[t₁' P]]; eauto.
    edestruct (IHmulti t₁') as [t₁'' [P₁ [P₂ P₃]]]; eauto.
    eapply step_deterministic; eauto.
Qed.
```],
  "연습문제 norm_App2": body => [
==== 연습문제: 별 2개, 표준 (norm\_App2) <plf-Norm-lab536>

#body

☐
],
  "norm_App2": linked(61)[```coq
Lemma norm_App2 : ∀ {v₁ t₂ t'},
    <{ v₁ t₂ }> -->* t' → value v₁ →
    step_normal_form t' →
    ∃ t₂', t₂ -->* t₂'
                ∧ step_normal_form t₂'
                ∧ <{ v₁ t₂' }> -->* t'.
Proof.
  (* 여기를 채우세요 *) Admitted.
```],
  // 구문적 타이핑은 의미론적 타이핑을 함의한다
  "연습문제 syntactic_type_semantic": body => [
==== 연습문제: 별 5개, 표준, 특히 유용 (syntactic\_type\_semantic) <plf-Norm-lab538>

#body

☐
],
  "syntactic_type_semantic": linked(62)[```coq
Lemma syntactic_type_semantic : ∀ {Gamma t T},
    Gamma |-- t \in T →
    Gamma |== t \in T.
Proof.
  unfold has_semantic_type.
  intros Gamma t T HT.
  induction HT; intros c E e V; try rewrite E in *; clear E.

  - (* T_Var *)
    eapply Sv_St.
    eapply instantiation_msubst; eauto.

  - (* T_Abs *)
    unfold St.
    rewrite msubst_abs.
    intros.
    inv H; [| inv H₁].
    unfold Sv; fold Sv; split.
    + rewrite <- msubst_abs. eapply instantiation_closes; eauto.
    + eexists. eexists. split; [eauto|].
      intros s H.
      pose proof (Sv_closed _ _ H).
      pose proof (instantiation_env_closed V).
      intros.
      rewrite <- msubst_subst in H₃; auto.
      replace (msubst e <{ [x := s] t₁ }>)
           with (msubst ((x,s)::e) t₁) in H₃ by auto.
      eapply (IHHT ((x,T₂)::c)); eauto.
      constructor; auto. eapply Sv_val; eauto.

  - (* T_App *)
    pose proof (IHHT1 _ eq_refl _ V).
    pose proof (IHHT2 _ eq_refl _ V).
    unfold St.
    rewrite msubst_app.
    intros.
    destruct (norm_App1 H₁ H₂) as [t₁' [S₁ [S₂ S₃]]].
    pose proof (H _ S₁ S₂).
    inv H₃. destruct H₅ as [x [t₁₁ [E P]]].
    subst t₁'.
    assert (value <{ \x : T₂, t₁₁ }>) by eauto.
    destruct (norm_App2 S₃ H₃ H₂) as [t₂' [Q₁ [Q₂ Q₃]]].
    pose proof (H₀ _ Q₁ Q₂).
    pose proof (P _ H₅).
    eapply H₆; auto.
    pose proof (Sv_val H₅).
    pose proof (ST_AppAbs x T₂ t₁₁ t₂' H₇).
    inv Q₃.
    + exfalso. eapply H₂. eexists; eauto.
    + erewrite (step_deterministic _ _ _ H₉ H₈) in H₁₀.
      eauto.

  (* 여기를 채우세요 *) Admitted.
```],
  // 안전성 정리
  "type_soundness": linked(63)[```coq
Theorem type_soundness : ∀ t T, empty |-- t \in T → safe t.
Proof.
  intros.
  eapply St_safe.
  eapply syntactic_type_semantic in H.
  unfold has_semantic_type in H.
  assert (empty = mupdate empty nil) by reflexivity.
  eapply (H nil H₀ nil). eauto.
Qed.

(* 2026-08-24 09:57 *)
```],
)

#norm(..side(ids, parts))

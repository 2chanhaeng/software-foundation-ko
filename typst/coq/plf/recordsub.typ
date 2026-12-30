// RecordSub: 레코드와 서브타이핑: 이 판의 몫. 본문은 /common/plf/recordsub.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/plf/recordsub.typ": recordsub
#show: chapter
#let linked = link-table(read("recordsub.links.tsv"))

#let ids = (
  "RecordSub": <plf-RecordSub>,
  "핵심 정의": <plf-RecordSub-lab456>,
  "구문": <plf-RecordSub-lab457>,
  "올바른 형태": <plf-RecordSub-lab458>,
  "치환": <plf-RecordSub-lab459>,
  "축약": <plf-RecordSub-lab460>,
  "서브타이핑": <plf-RecordSub-lab461>,
  "정의": <plf-RecordSub-lab462>,
  "예제": <plf-RecordSub-lab463>,
  "서브타이핑의 성질": <plf-RecordSub-lab468>,
  "올바른 형태 (2)": <plf-RecordSub-lab469>,
  "필드 조회": <plf-RecordSub-lab470>,
  "역전 보조정리": <plf-RecordSub-lab472>,
  "타이핑": <plf-RecordSub-lab474>,
  "타이핑 예제": <plf-RecordSub-lab475>,
  "타이핑의 성질": <plf-RecordSub-lab479>,
  "올바른 형태 (3)": <plf-RecordSub-lab480>,
  "필드 조회 (2)": <plf-RecordSub-lab481>,
  "진행": <plf-RecordSub-lab482>,
  "역전 보조정리 (2)": <plf-RecordSub-lab484>,
  "약화": <plf-RecordSub-lab485>,
  "보존": <plf-RecordSub-lab486>,
  "Records": <plf-Records>,
  "Sub": <plf-Sub>,
)

#let parts = (
  // RecordSub
  "RecordSub 1": linked(1)[```coq
Set Warnings "-notation-overridden,-parsing,-deprecated-hint-without-locality".
From Stdlib Require Import Strings.String.
From PLF Require Import Maps.
From PLF Require Import Smallstep.

Module RecordSub.
```],
  // 핵심 정의
  // 구문
  "ty": linked(2)[```coq
Inductive ty : Type :=
  (* 본래의 타입 *)
  | Ty_Top   : ty
  | Ty_Base  : string → ty
  | Ty_Arrow : ty → ty → ty
  (* 레코드 타입 *)
  | Ty_RNil : ty
  | Ty_RCons : string → ty → ty → ty.

Inductive tm : Type :=
  (* 본래의 항 *)
  | tm_var : string → tm
  | tm_app : tm → tm → tm
  | tm_abs : string → ty → tm → tm
  | tm_rproj : tm → string → tm
  (* 레코드 항 *)
  | tm_rnil :  tm
  | tm_rcons : string → tm → tm → tm.

Declare Custom Entry stlc.
Declare Custom Entry stlc_ty.

Notation "<{ e }>" := e (e custom stlc at level 99).
Notation "<{{ e }}>" := e (e custom stlc_ty at level 99).
Notation "( x )" := x (in custom stlc, x at level 99).
Notation "( x )" := x (in custom stlc_ty, x at level 99).
Notation "x" := x (in custom stlc at level 0, x constr at level 0).
Notation "x" := x (in custom stlc_ty at level 0, x constr at level 0).
Notation "S -> T" := (Ty_Arrow S T) (in custom stlc_ty at level 50, right associativity).
Notation "x y" := (tm_app x y) (in custom stlc at level 1, left associativity).
Notation "\ x : t , y" :=
  (tm_abs x t y) (in custom stlc at level 90, x at level 99,
                     t custom stlc_ty at level 99,
                     y custom stlc at level 99,
                     left associativity).
Coercion tm_var : string >-> tm.

Notation "{ x }" := x (in custom stlc at level 1, x constr).

Notation "'Base' x" := (Ty_Base x) (in custom stlc_ty at level 0).

Notation "  l ':' t₁  '::' t₂" := (Ty_RCons l t₁ t₂) (in custom stlc_ty at level 3, right associativity).
Notation " l := e₁ '::' e₂" := (tm_rcons l e₁ e₂) (in custom stlc at level 3, right associativity).
Notation "'nil'" := (Ty_RNil) (in custom stlc_ty).
Notation "'nil'" := (tm_rnil) (in custom stlc).
Notation "o --> l" := (tm_rproj o l) (in custom stlc at level 0).

Notation "'Top'" := (Ty_Top) (in custom stlc_ty at level 0).
```],
  // 올바른 형태
  "record_ty": linked(3)[```coq
Inductive record_ty : ty → Prop :=
  | RTnil :
        record_ty <{{ nil }}>
  | RTcons : ∀ i T₁ T₂,
        record_ty <{{ i : T₁ :: T₂ }}>.

Inductive record_tm : tm → Prop :=
  | rtnil :
        record_tm <{ nil }>
  | rtcons : ∀ i t₁ t₂,
        record_tm <{ i := t₁ :: t₂ }>.

Inductive well_formed_ty : ty → Prop :=
  |  wfTop :
        well_formed_ty <{{ Top }}>
  | wfBase : ∀ (i : string),
        well_formed_ty <{{ Base i }}>
  | wfArrow : ∀ T₁ T₂,
        well_formed_ty T₁ →
        well_formed_ty T₂ →
        well_formed_ty <{{ T₁ → T₂ }}>
  | wfRNil :
        well_formed_ty <{{ nil }}>
  | wfRCons : ∀ i T₁ T₂,
        well_formed_ty T₁ →
        well_formed_ty T₂ →
        record_ty T₂ →
        well_formed_ty <{{ i : T₁ :: T₂ }}>.

Hint Constructors record_ty record_tm well_formed_ty : core.
```],
  // 치환
  "subst": linked(4)[```coq
Reserved Notation "'[' x ':=' s ']' t" (in custom stlc at level 20, x constr).

Fixpoint subst (x : string) (s : tm) (t : tm) : tm :=
  match t with
  | tm_var y ⇒
      if String.eqb x y then s else t
  | <{\y:T, t₁}> ⇒
      if String.eqb x y then t else <{\y:T, [x:=s] t₁}>
  | <{t₁ t₂}> ⇒
      <{([x:=s] t₁) ([x:=s] t₂)}>
  | <{ t₁ --> i }> ⇒
      <{ ( [x := s] t₁) --> i }>
  | <{ nil }> ⇒
      <{ nil }>
  | <{ i := t₁ :: tr }> ⇒
     <{ i :=  [x := s] t₁ :: ( [x := s] tr) }>
  end

where "'[' x ':=' s ']' t" := (subst x s t) (in custom stlc).
```],
  // 축약
  "value": linked(5)[```coq
Inductive value : tm → Prop :=
  | v_abs : ∀ x T₂ t₁,
      value  <{ \ x : T₂, t₁ }>
  | v_rnil : value <{ nil }>
  | v_rcons : ∀ i v₁ vr,
      value v₁ →
      value vr →
      value <{ i := v₁ :: vr }>.

Hint Constructors value : core.

Fixpoint Tlookup (i:string) (Tr:ty) : option ty :=
  match Tr with
  | <{{ i' : T :: Tr' }}> ⇒
      if String.eqb i i' then Some T else Tlookup i Tr'
  | _ ⇒ None
  end.

Fixpoint tlookup (i:string) (tr:tm) : option tm :=
  match tr with
  | <{ i' := t :: tr' }> ⇒
      if String.eqb i i' then Some t else tlookup i tr'
  | _ ⇒ None
  end.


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
  | ST_Proj1 : ∀ t₁ t₁' i,
        t₁ --> t₁' →
        <{ t₁ --> i }> --> <{ t₁' --> i }>
  | ST_ProjRcd : ∀ tr i vi,
        value tr →
        tlookup i tr = Some vi →
        <{ tr --> i }> --> vi
  | ST_Rcd_Head : ∀ i t₁ t₁' tr₂,
        t₁ --> t₁' →
        <{ i := t₁ :: tr₂ }> --> <{ i := t₁' :: tr₂ }>
  | ST_Rcd_Tail : ∀ i v₁ tr₂ tr₂',
        value v₁ →
        tr₂ --> tr₂' →
        <{ i := v₁ :: tr₂ }> --> <{ i := v₁ :: tr₂' }>

where "t '-->' t'" := (step t t').

Hint Constructors step : core.
```],
  // 서브타이핑
  // 정의
  "subtype": linked(6)[```coq
Inductive subtype : ty → ty → Prop :=
  (* 본래의 타입 사이의 서브타이핑 *)
  | S_Refl : ∀ T,
    well_formed_ty T →
    T <: T
  | S_Trans : ∀ S U T,
    S <: U →
    U <: T →
    S <: T
  | S_Top : ∀ S,
    well_formed_ty S →
    S <: <{{ Top }}>
  | S_Arrow : ∀ S₁ S₂ T₁ T₂,
    T₁ <: S₁ →
    S₂ <: T₂ →
    <{{ S₁ → S₂ }}> <: <{{ T₁ → T₂ }}>
  (* 레코드 타입 사이의 서브타이핑 *)
  | S_RcdWidth : ∀ i T₁ T₂,
    well_formed_ty <{{ i : T₁ :: T₂ }}> →
    <{{ i : T₁ :: T₂ }}> <: <{{ nil }}>
  | S_RcdDepth : ∀ i S₁ T₁ Sr₂ Tr₂,
    S₁ <: T₁ →
    Sr₂ <: Tr₂ →
    record_ty Sr₂ →
    record_ty Tr₂ →
    <{{ i : S₁ :: Sr₂ }}> <: <{{ i : T₁ :: Tr₂ }}>
  | S_RcdPerm : ∀ i₁ i₂ T₁ T₂ Tr₃,
    well_formed_ty <{{ i₁ : T₁ :: i₂ : T₂ :: Tr₃ }}> →
    i₁ ≠ i₂ →
       <{{ i₁ : T₁ :: i₂ : T₂ :: Tr₃ }}>
    <: <{{ i₂ : T₂ :: i₁ : T₁ :: Tr₃ }}>

where "T '<:' U" := (subtype T U).

Hint Constructors subtype : core.
```],
  // 예제
  "TRcd_j": linked(7)[```coq
Module Examples.
Open Scope string_scope.

Notation x := "x".
Notation y := "y".
Notation z := "z".
Notation j := "j".
Notation k := "k".
Notation i := "i".
Notation A := <{{ Base "A" }}>.
Notation B := <{{ Base "B" }}>.
Notation C := <{{ Base "C" }}>.

Definition TRcd_j  :=
  <{{ j  : (B → B) :: nil }}>. (* {j:B->B} *)
Definition TRcd_kj :=
  <{{ k : (A → A) :: TRcd_j }}>. (* {k:C->C,j:B->B} *)

Example subtyping_example_0 :
  <{{ C → TRcd_kj }}> <: <{{ C → nil }}>.
Proof.
  apply S_Arrow.
    apply S_Refl. auto.
    unfold TRcd_kj, TRcd_j. apply S_RcdWidth; auto.
Qed.
```],
  "연습문제 subtyping_example_1": body => [
==== 연습문제: 별 2개, 표준 (subtyping\_example\_1) <plf-RecordSub-lab464>

#body
],
  "subtyping_example_1": linked(8)[```coq
Example subtyping_example_1 :
  TRcd_kj <: TRcd_j.
(* {k:A->A,j:B->B} <: {j:B->B} *)
Proof with eauto.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 subtyping_example_2": body => [
==== 연습문제: 별 1개, 표준 (subtyping\_example\_2) <plf-RecordSub-lab465>

#body
],
  "subtyping_example_2": linked(9)[```coq
Example subtyping_example_2 :
  <{{ Top → TRcd_kj }}> <:
          <{{ (C → C) → TRcd_j }}>.
Proof with eauto.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 subtyping_example_3": body => [
==== 연습문제: 별 1개, 표준 (subtyping\_example\_3) <plf-RecordSub-lab466>

#body
],
  "subtyping_example_3": linked(10)[```coq
Example subtyping_example_3 :
  <{{ nil → (j : A :: nil) }}> <:
          <{{ (k : B :: nil) → nil }}>.
(* {}->{j:A} <: {k:B}->{} *)
Proof with eauto.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 subtyping_example_4": body => [
==== 연습문제: 별 2개, 표준 (subtyping\_example\_4) <plf-RecordSub-lab467>

#body
],
  "subtyping_example_4": linked(11)[```coq
Example subtyping_example_4 :
  <{{ x : A :: y : B :: z : C :: nil }}> <:
  <{{ z : C :: y : B :: x : A :: nil }}>.
Proof with eauto.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "예제 1": linked(12)[```coq
End Examples.
```],
  // 서브타이핑의 성질
  // 올바른 형태 (2)
  "subtype__wf": linked(13)[```coq
Lemma subtype__wf : ∀ S T,
  subtype S T →
  well_formed_ty T ∧ well_formed_ty S.
Proof with eauto.
  intros S T Hsub.
  induction Hsub;
    intros; try (destruct IHHsub1; destruct IHHsub2)...
  - (* S_RcdPerm *)
    split... inversion H. subst. inversion H₅... Qed.

Lemma wf_rcd_lookup : ∀ i T Ti,
  well_formed_ty T →
  Tlookup i T = Some Ti →
  well_formed_ty Ti.
Proof with eauto.
  intros i T.
  induction T; intros; try solve_by_invert.
  - (* RCons *)
    inversion H. subst. unfold Tlookup in H₀.
    destruct (String.eqb i s)... inversion H₀; subst... Qed.
```],
  // 필드 조회
  "rcd_types_match": linked(14)[```coq
Lemma rcd_types_match : ∀ S T i Ti,
  subtype S T →
  Tlookup i T = Some Ti →
  ∃ Si, Tlookup i S = Some Si ∧ subtype Si Ti.
Proof with (eauto using wf_rcd_lookup).
  intros S T i Ti Hsub Hget. generalize dependent Ti.
  induction Hsub; intros Ti Hget;
    try solve_by_invert.
  - (* S_Refl *)
    ∃ Ti...
  - (* S_Trans *)
    destruct (IHHsub2 Ti) as [Ui Hui]... destruct Hui.
    destruct (IHHsub1 Ui) as [Si Hsi]... destruct Hsi.
    ∃ Si...
  - (* S_RcdDepth *)
    rename i₀ into k.
    unfold Tlookup. unfold Tlookup in Hget.
    destruct (String.eqb i k)...
    + (* i = k -- 첫 번째 필드를 조회하는 경우 *)
      inversion Hget. subst. ∃ S₁...
  - (* S_RcdPerm *)
    ∃ Ti. split.
    + (* 조회 *)
      unfold Tlookup. unfold Tlookup in Hget.
      destruct (eqb_spec i i₁)...
      × (* i = i1 -- 첫 번째 필드를 조회하는 경우 *)
        destruct (eqb_spec i i₂)...
        (* i = i2 -- 모순 *)
        destruct H₀.
        subst...
    + (* 서브타입 *)
      inversion H. subst. inversion H₅. subst... Qed.
```],
  "연습문제 rcd_types_match_informal": body => [
===== 연습문제: 별 3개, 표준 (rcd\_types\_match\_informal) <plf-RecordSub-lab471>

#body
],
  "manual_grade_for_rcd_types_match_informal": linked(15)[```coq
(* 여기를 채우세요 *)

(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_rcd_types_match_informal : option (nat×string) := None.
☐
```],
  // 역전 보조정리
  "연습문제 sub_inversion_arrow": body => [
===== 연습문제: 별 3개, 표준, 선택 (sub\_inversion\_arrow) <plf-RecordSub-lab473>

#body
],
  "sub_inversion_arrow": linked(16)[```coq
Lemma sub_inversion_arrow : ∀ U V₁ V₂,
     U <: <{{ V₁ → V₂ }}> →
     ∃ U₁ U₂,
       (U= <{{ U₁ → U₂ }}> ) ∧ (V₁ <: U₁) ∧ (U₂ <: V₂).
Proof with eauto.
  intros U V₁ V₂ Hs.
  remember <{{ V₁ → V₂ }}> as V.
  generalize dependent V₂. generalize dependent V₁.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  // 타이핑
  "context": linked(17)[```coq
Definition context := partial_map ty.


Inductive has_type : context → tm → ty → Prop :=
  | T_Var : ∀ Gamma (x : string) T,
      Gamma x = Some T →
      well_formed_ty T →
      Gamma |-- x \in T
  | T_Abs : ∀ Gamma x T₁₁ T₁₂ t₁₂,
      well_formed_ty T₁₁ →
      (x ⊢> T₁₁; Gamma) |-- t₁₂ \in T₁₂ →
      Gamma |-- (\ x : T₁₁, t₁₂) \in (T₁₁ → T₁₂)
  | T_App : ∀ T₁ T₂ Gamma t₁ t₂,
      Gamma |-- t₁ \in (T₁ → T₂) →
      Gamma |-- t₂ \in T₁ →
      Gamma |-- t₁ t₂ \in T₂
  | T_Proj : ∀ Gamma i t T Ti,
      Gamma |-- t \in T →
      Tlookup i T = Some Ti →
      Gamma |-- t --> i \in Ti
  (* 포섭 *)
  | T_Sub : ∀ Gamma t S T,
      Gamma |-- t \in S →
      subtype S T →
      Gamma |-- t \in T
  (* 레코드 항에 대한 규칙 *)
  | T_RNil : ∀ Gamma,
      Gamma |-- nil \in nil
  | T_RCons : ∀ Gamma i t T tr Tr,
      Gamma |-- t \in T →
      Gamma |-- tr \in Tr →
      record_ty Tr →
      record_tm tr →
      Gamma |-- i := t :: tr \in (i : T :: Tr)

where "Gamma '|--' t '∈' T" := (has_type Gamma t T).

Hint Constructors has_type : core.
```],
  // 타이핑 예제
  "타이핑 예제 1": linked(18)[```coq
Module Examples2.
Import Examples.
```],
  "연습문제 typing_example_0": body => [
==== 연습문제: 별 1개, 표준 (typing\_example\_0) <plf-RecordSub-lab476>

#body
],
  "trcd_kj": linked(19)[```coq
Definition trcd_kj :=
  <{ k := (\z : A, z) :: j := (\z : B, z) :: nil }>.

Example typing_example_0 :
  empty |-- trcd_kj \in TRcd_kj.
(* empty |-- {k=(\z:A.z), j=(\z:B.z)} : {k:A->A,j:B->B} *)
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 typing_example_1": body => [
==== 연습문제: 별 2개, 표준 (typing\_example\_1) <plf-RecordSub-lab477>

#body
],
  "typing_example_1": linked(20)[```coq
Example typing_example_1 :
  empty |-- (\x : TRcd_j, x --> j) trcd_kj \in (B → B).
(* empty |-- (\x:{k:A->A,j:B->B}, x.j)
              {k=(\z:A,z), j=(\z:B,z)}
         : B->B *)
Proof with eauto.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 typing_example_2": body => [
==== 연습문제: 별 2개, 표준, 선택 (typing\_example\_2) <plf-RecordSub-lab478>

#body
],
  "typing_example_2": linked(21)[```coq
Example typing_example_2 :
  empty |-- (\ z : (C → C) → TRcd_j, (z (\ x : C, x) ) --> j )
            ( \z : (C → C), trcd_kj ) \in (B → B).
(* empty |-- (\z:(C->C)->{j:B->B}, (z (\x:C,x)).j)
              (\z:C->C, {k=(\z:A,z), j=(\z:B,z)})
           : B->B *)
Proof with eauto.
  (* 여기를 채우세요 *) Admitted.
☐
End Examples2.
```],
  // 타이핑의 성질
  // 올바른 형태 (3)
  "has_type__wf": linked(22)[```coq
Lemma has_type__wf : ∀ Gamma t T,
  has_type Gamma t T → well_formed_ty T.
Proof with eauto.
  intros Gamma t T Htyp.
  induction Htyp...
  - (* T_App *)
    inversion IHHtyp1...
  - (* T_Proj *)
    eapply wf_rcd_lookup...
  - (* T_Sub *)
    apply subtype__wf in H.
    destruct H...
Qed.

Lemma step_preserves_record_tm : ∀ tr tr',
  record_tm tr →
  tr --> tr' →
  record_tm tr'.
Proof.
  intros tr tr' Hrt Hstp.
  inversion Hrt; subst; inversion Hstp; subst; eauto.
Qed.
```],
  // 필드 조회 (2)
  "lookup_field_in_value": linked(23)[```coq
Lemma lookup_field_in_value : ∀ v T i Ti,
  value v →
  empty |-- v \in T →
  Tlookup i T = Some Ti →
  ∃ vi, tlookup i v = Some vi ∧ empty |-- vi \in Ti.
Proof with eauto.
  remember empty as Gamma.
  intros t T i Ti Hval Htyp. generalize dependent Ti.
  induction Htyp; intros; subst; try solve_by_invert.
  - (* T_Sub *)
    apply (rcd_types_match S) in H₀...
    destruct H₀ as [Si [HgetSi Hsub]].
    eapply IHHtyp in HgetSi...
    destruct HgetSi as [vi [Hget Htyvi]]...
  - (* T_RCons *)
    simpl in H₀. simpl. simpl in H₁.
    destruct (String.eqb i i₀).
    + (* i가 첫 번째 필드인 경우 *)
      injection H₁ as H₁. subst. ∃ t...
    + (* i가 꼬리에 있는 경우 *)
      eapply IHHtyp2 in H₁...
      inversion Hval... Qed.
```],
  // 진행
  "연습문제 canonical_forms_of_arrow_types": body => [
===== 연습문제: 별 3개, 표준 (canonical\_forms\_of\_arrow\_types) <plf-RecordSub-lab483>

#body
],
  "canonical_forms_of_arrow_types": linked(24)[```coq
Lemma canonical_forms_of_arrow_types : ∀ Gamma s T₁ T₂,
     Gamma |-- s \in (T₁ → T₂) →
     value s →
     ∃ x S₁ s₂,
        s = <{ \ x  : S₁, s₂ }>.
Proof with eauto.
  (* 여기를 채우세요 *) Admitted.
☐
Theorem progress : ∀ t T,
     empty |-- t \in T →
     value t ∨ ∃ t', t --> t'.
Proof with eauto.
  intros t T Ht.
  remember empty as Gamma.
  revert HeqGamma.
  induction Ht;
    intros HeqGamma; subst...
  - (* T_Var *)
    inversion H.
  - (* T_App *)
    right.
    destruct IHHt1; subst...
    + (* t1이 값인 경우 *)
      destruct IHHt2; subst...
      × (* t2가 값인 경우 *)
        destruct (canonical_forms_of_arrow_types empty t₁ T₁ T₂)
          as [x [S₁ [t₁₂ Heqt1]]]...
        subst. ∃ <{ [x:=t₂] t₁₂ }>...
      × (* t2가 한 단계 진행하는 경우 *)
        destruct H₀ as [t₂' Hstp]. ∃ <{ t₁ t₂' }> ...
    + (* t1이 한 단계 진행하는 경우 *)
      destruct H as [t₁' Hstp]. ∃ <{ t₁' t₂ }>...
  - (* T_Proj *)
    right. destruct IHHt...
    + (* rcd가 값인 경우 *)
      destruct (lookup_field_in_value t T i Ti)
        as [t' [Hget Ht']]...
    + (* rcd_steps *)
      destruct H₀ as [t' Hstp]. ∃ <{ t' --> i }>...
  - (* T_RCons *)
    destruct IHHt1...
    + (* 머리가 값인 경우 *)
      destruct IHHt2...
      × (* 꼬리가 한 단계 진행하는 경우 *)
        right. destruct H₂ as [tr' Hstp].
        ∃ <{ i := t :: tr' }>...
    + (* 머리가 한 단계 진행하는 경우 *)
      right. destruct H₁ as [t' Hstp].
      ∃ <{ i := t' :: tr}>... Qed.
```],
  // 역전 보조정리 (2)
  "typing_inversion_abs": linked(25)[```coq
Lemma typing_inversion_abs : ∀ Gamma x S₁ t₂ T,
     Gamma |-- \ x : S₁, t₂ \in T →
     (∃ S₂, <{{ S₁ → S₂ }}> <: T
              ∧ (x ⊢> S₁; Gamma) |-- t₂ \in S₂).
Proof with eauto.
  intros Gamma x S₁ t₂ T H.
  remember <{ \ x : S₁, t₂ }> as t.
  induction H;
    inversion Heqt; subst; intros; try solve_by_invert.
  - (* T_Abs *)
    assert (Hwf := has_type__wf _ _ _ H₀).
    ∃ T₁₂...
  - (* T_Sub *)
    destruct IHhas_type as [S₂ [Hsub Hty]]...
    Qed.

Lemma abs_arrow : ∀ x S₁ s₂ T₁ T₂,
  empty |-- \x : S₁, s₂ \in (T₁ → T₂) →
     T₁ <: S₁
  ∧ (x ⊢> S₁) |-- s₂ \in T₂.
Proof with eauto.
  intros x S₁ s₂ T₁ T₂ Hty.
  apply typing_inversion_abs in Hty.
  destruct Hty as [S₂ [Hsub Hty]].
  apply sub_inversion_arrow in Hsub.
  destruct Hsub as [U₁ [U₂ [Heq [Hsub1 Hsub2]]]].
  inversion Heq; subst... Qed.
```],
  // 약화
  "weakening": linked(26)[```coq
Lemma weakening : ∀ Gamma Gamma' t T,
     includedin Gamma Gamma' →
     Gamma  |-- t \in T  →
     Gamma' |-- t \in T.
Proof.
  intros Gamma Gamma' t T H Ht.
  generalize dependent Gamma'.
  induction Ht; eauto using includedin_update.
Qed.

Lemma weakening_empty : ∀ Gamma t T,
     empty |-- t \in T  →
     Gamma |-- t \in T.
Proof.
  intros Gamma t T.
  eapply weakening.
  discriminate.
Qed.
```],
  // 보존
  "substitution_preserves_typing": linked(27)[```coq
Lemma substitution_preserves_typing : ∀ Gamma x U t v T,
   (x ⊢> U ; Gamma) |-- t \in T →
   empty |-- v \in U   →
   Gamma |-- [x:=v]t \in T.
Proof.
  intros Gamma x U t v T Ht Hv.
  remember (x ⊢> U; Gamma) as Gamma'.
  generalize dependent Gamma.
  induction Ht; intros Gamma' G; simpl; eauto.
  - (* T_Var *)
    rename x₀ into y.
    destruct (eqb_spec x y) as [Hxy|Hxy]; subst.
    + (* x = y *)
      rewrite update_eq in H.
      injection H as H. subst.
      apply weakening_empty. assumption.
    + (* x<>y *)
      apply T_Var; [|assumption].
      rewrite update_neq in H; assumption.
  - (* T_Abs *)
    rename x₀ into y. subst.
    destruct (eqb_spec x y) as [Hxy|Hxy]; apply T_Abs; try assumption.
    + (* x=y *)
      subst. rewrite update_shadow in Ht. assumption.
    + (* x <> y *)
      subst. apply IHHt.
      rewrite update_permute; auto.
      - (* rcons *)   (* <=== 순수 STLC와 비교해 유일하게 새로 생긴 경우 *)
      apply T_RCons; eauto.
      inversion H₀; subst; simpl; auto.
Qed.

Theorem preservation : ∀ t t' T,
     empty |-- t \in T  →
     t --> t'  →
     empty |-- t' \in T.
Proof with eauto.
  intros t t' T HT. generalize dependent t'.
  remember empty as Gamma.
  induction HT;
       intros t' HE; subst;
       try solve [inversion HE; subst; eauto].
  - (* T_App *)
    inversion HE; subst...
    + (* ST_AppAbs *)
      destruct (abs_arrow _ _ _ _ _ HT₁) as [HA₁ HA₂].
      apply substitution_preserves_typing with T₀...
  - (* T_Proj *)
    inversion HE; subst...
    destruct (lookup_field_in_value _ _ _ _ H₂ HT H)
      as [vi [Hget Hty]].
    rewrite H₄ in Hget. inversion Hget. subst...
  - (* T_RCons *)
    inversion HE; subst...
    eauto using step_preserves_record_tm. Qed.
```],
  "보존 1": linked(28)[```coq
End RecordSub.

(* 2026-08-24 09:57 *)
```],
)

#recordsub(..side(ids, parts))

// Records: STLC에 레코드 추가하기: 이 판의 몫. 본문은 /common/plf/records.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/plf/records.typ": records
#show: chapter
#let linked = link-table(read("records.links.tsv"))

#let ids = (
  "Records": <plf-Records>,
  "레코드 추가하기": <plf-Records-lab401>,
  "레코드 형식화하기": <plf-Records-lab402>,
  "구문과 연산 의미론": <plf-Records-lab403>,
  "올바른 형태": <plf-Records-lab404>,
  "치환": <plf-Records-lab405>,
  "축약": <plf-Records-lab406>,
  "타이핑": <plf-Records-lab407>,
  "예제": <plf-Records-lab408>,
  "타이핑의 성질": <plf-Records-lab410>,
  "올바른 형태 (2)": <plf-Records-lab411>,
  "필드 조회": <plf-Records-lab412>,
  "진행": <plf-Records-lab413>,
  "약화": <plf-Records-lab414>,
  "보존": <plf-Records-lab415>,
  "MoreStlc": <plf-MoreStlc>,
)

#let parts = (
  // Records
  "Records 1": linked(1)[```coq
Set Warnings "-notation-overridden,-parsing,-deprecated-hint-without-locality".
From Stdlib Require Import Strings.String.
From PLF Require Import Maps.
From PLF Require Import Smallstep.
From PLF Require Import Stlc.
```],
  // 레코드 추가하기
  "레코드 추가하기 1": linked(2)[```coq
t ::=                          Terms:
    | {i=t, ..., i=t}             record
    | t.i                         projection
    | ...

v ::=                          Values:
    | {i=v, ..., i=v}             record value
    | ...

T ::=                          Types:
    | {i:T, ..., i:T}             record type
    | ...
```],
  // 레코드 형식화하기
  "레코드 형식화하기 1": linked(3)[```coq
Module STLCExtendedRecords.
```],
  // 구문과 연산 의미론
  "alist": linked(4)[```coq
Module FirstTry.

Definition alist (X : Type) := list (string × X).

Inductive ty : Type :=
  | Base     : string → ty
  | Arrow    : ty → ty → ty
  | TRcd     : (alist ty) → ty.
```],
  "구문과 연산 의미론 1": [
안타깝게도 여기서 Rocq의 한계에 부딪힙니다. 이 타입은 우리가 기대하는 귀납 원리를 자동으로 만들어 주지 않습니다. `TRcd` 경우의 귀납 가설이 리스트에 들어 있는 `ty` 원소들에 대해 아무 정보도 주지 않기 때문에, 우리가 하려는 증명에는 쓸모가 없습니다.
],
  "구문과 연산 의미론 2": linked(5)[```coq
(* Check ty_ind.
   ====>
    ty_ind :
      forall P : ty -> Prop,
        (forall i : id, P (Base i)) ->
        (forall t : ty, P t -> forall t0 : ty, P t0
                            -> P (Arrow t t0)) ->
        (forall a : alist ty, P (TRcd a)) ->    (* ??? *)
        forall t : ty, P t
*)

End FirstTry.
```],
  "구문과 연산 의미론 3": [
Rocq에서 더 나은 귀납 원리를 얻어 내는 것이 불가능하지는 않지만, 그 방법의 세부 사항은 그리 깔끔하지 않고, 그렇게 얻은 원리도 단순한 `Inductive` 정의에 대해 Rocq가 자동으로 만들어 주는 원리만큼 직관적으로 쓰기는 어렵습니다.
],
  "ty": linked(6)[```coq
Inductive ty : Type :=
  | Ty_Base : string → ty
  | Ty_Arrow : ty → ty → ty
  | Ty_RNil : ty
  | Ty_RCons : string → ty → ty → ty.
```],
  "tm": linked(7)[```coq
Inductive tm : Type :=
  | tm_var : string → tm
  | tm_app : tm → tm → tm
  | tm_abs : string → ty → tm → tm
  (* 레코드 *)
  | tm_rproj : tm → string → tm
  | tm_rnil :  tm
  | tm_rcons : string → tm → tm → tm.

Notation "x" := x (in custom stlc_ty at level 0, x global) : stlc_scope.

Notation "<{{ x }}>" := x (x custom stlc_ty).

Notation "( t )" := t (in custom stlc_ty at level 0, t custom stlc_ty) : stlc_scope.
Notation "S -> T" := (Ty_Arrow S T) (in custom stlc_ty at level 99, right associativity) : stlc_scope.

Notation "$( t )" := t (in custom stlc_ty at level 0, t constr) : stlc_scope.

Notation "$( x )" := x (in custom stlc_tm at level 0, x constr, only parsing) : stlc_scope.
Notation "x" := x (in custom stlc_tm at level 0, x constr at level 0) : stlc_scope.
Notation "<{ e }>" := e (e custom stlc_tm at level 200) : stlc_scope.
Notation "( x )" := x (in custom stlc_tm at level 0, x custom stlc_tm) : stlc_scope.

Notation "x y" := (tm_app x y) (in custom stlc_tm at level 10, left associativity) : stlc_scope.
Notation "\ x : t , y" :=
  (tm_abs x t y) (in custom stlc_tm at level 200, x global,
                     t custom stlc_ty,
                     y custom stlc_tm at level 200,
                     left associativity).
Coercion tm_var : string >-> tm.
Arguments tm_var _%_string.

Notation "'Base' x" := (Ty_Base x) (in custom stlc_ty at level 0, x constr at level 0) : stlc_scope.

Notation "  l ':' t₁  '::' t₂" := (Ty_RCons l t₁ t₂) (in custom stlc_ty at level 0, l global, t₁ custom stlc_ty at level 0, right associativity).
Notation " l := e₁ '::' e₂" := (tm_rcons l e₁ e₂) (in custom stlc_tm at level 3, right associativity).
Notation "'nil'" := (Ty_RNil) (in custom stlc_ty).
Notation "'nil'" := (tm_rnil) (in custom stlc_tm).
Notation "o --> l" := (tm_rproj o l) (in custom stlc_tm at level 0).
```],
  "구문과 연산 의미론 4": [
몇 가지 예를 들어 보면\...
],
  "구문과 연산 의미론 5": linked(8)[```coq
Open Scope string_scope.
Open Scope stlc_scope.

Notation a := "a".
Notation f := "f".
Notation g := "g".
Notation l := "l".
Notation A := <{{ Base "A" }}>.
Notation B := <{{ Base "B" }}>.
Notation k := "k".
Notation i₁ := "i₁".
Notation i₂ := "i₂".
```],
  "구문과 연산 의미론 6": ```coq
(* Check (RCons i1 A RNil). *)
```,
  "구문과 연산 의미론 7": ```coq
(* Check (RCons i1 (Arrow A B)
           (RCons i2 A RNil)). *)
```,
  // 올바른 형태
  "올바른 형태 1": linked(9)[```coq
Check <{{ nil → nil }}>.
```],
  "weird_type": linked(10)[```coq
Definition weird_type := <{{  a : A  :: B }}>.
```],
  "record_ty": linked(11)[```coq
Inductive record_ty : ty → Prop :=
  | RTnil :
        record_ty <{{ nil }}>
  | RTcons : ∀ i T₁ T₂,
        record_ty <{{ i : T₁ :: T₂ }}>.
```],
  "well_formed_ty": linked(12)[```coq
Inductive well_formed_ty : ty → Prop :=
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

Hint Constructors record_ty well_formed_ty : core.
```],
  "wf_ty_example": linked(13)[```coq
Lemma wf_ty_example: well_formed_ty <{{  i₁ : (A → A) ::  i₂ : (B → B) :: nil }}>.
Proof.
  auto.
Qed.

Inductive record_tm : tm → Prop :=
  | rtnil :
        record_tm <{ nil }>
  | rtcons : ∀ i t₁ t₂,
        record_tm <{ i := t₁ :: t₂ }>.

Hint Constructors record_tm : core.
```],
  // 치환
  "subst": linked(14)[```coq
Reserved Notation "'[' x ':=' s ']' t" (in custom stlc_tm at level 5, x global, s custom stlc_tm,
      t custom stlc_tm at next level, right associativity).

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

where "'[' x ':=' s ']' t" := (subst x s t) (in custom stlc_tm).
```],
  // 축약
  "value": linked(15)[```coq
Inductive value : tm → Prop :=
  | v_abs : ∀ x T₂ t₁,
      value  <{ \ x : T₂, t₁ }>
  | v_rnil : value <{ nil }>
  | v_rcons : ∀ i v₁ vr,
      value v₁ →
      value vr →
      value <{ i := v₁ :: vr }>.

Hint Constructors value : core.
```],
  "tlookup": linked(16)[```coq
Fixpoint tlookup (i:string) (tr:tm) : option tm :=
  match tr with
  | <{ i' := t :: tr'}> ⇒ if String.eqb i i' then Some t else tlookup i tr'
  | _ ⇒ None
  end.
```],
  "step": linked(17)[```coq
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

Notation multistep := (multi step).
Notation "t₁ '-->*' t₂" := (multistep t₁ t₂) (at level 40).

Hint Constructors step : core.
```],
  // 타이핑
  "Tlookup": linked(18)[```coq
Fixpoint Tlookup (i:string) (Tr:ty) : option ty :=
  match Tr with
  | <{{ i' : T :: Tr' }}> ⇒
      if String.eqb i i' then Some T else Tlookup i Tr'
  | _ ⇒ None
  end.

Definition context := partial_map ty.


Inductive has_type (Gamma : context) :tm → ty → Prop :=
  | T_Var : ∀ x T,
      Gamma x = Some T →
      well_formed_ty T →
      <{ Gamma |-- x \in T }>
  | T_Abs : ∀ x T₁₁ T₁₂ t₁₂,
      well_formed_ty T₁₁ →
      <{ x ⊢> T₁₁; Gamma |-- t₁₂ \in T₁₂ }> →
      <{ Gamma |-- \x : T₁₁, t₁₂ \in T₁₁ → T₁₂ }>
  | T_App : ∀ T₁ T₂ t₁ t₂,
      <{ Gamma |-- t₁ \in T₁ → T₂ }> →
      <{ Gamma |-- t₂ \in T₁ }> →
      <{ Gamma |-- ( t₁ t₂) \in T₂ }>
  (* 레코드: *)
  | T_Proj : ∀ i t Ti Tr,
      <{ Gamma |-- t \in Tr }> →
      Tlookup i Tr = Some Ti →
      <{ Gamma |-- (t --> i) \in Ti }>
  | T_RNil :
      <{ Gamma |-- nil \in nil }>
  | T_RCons : ∀ i t T tr Tr,
      <{ Gamma |-- t \in T }> →
      <{ Gamma |-- tr \in Tr }> →
      record_ty Tr →
      record_tm tr →
      <{ Gamma |-- ( i := t :: tr) \in i : T :: Tr }>

where "<{ Gamma '|--' t '∈' T }>" := (has_type Gamma t T).

Hint Constructors has_type : core.
```],
  // 예제
  "연습문제 examples": body => [
==== 연습문제: 별 2개, 표준 (examples) <plf-Records-lab409>

#body
],
  "예제 1": [
아래 증명을 완성하세요. 이 증명에서는 Rocq의 자동화 기능을 마음껏 써도 됩니다. 하지만 타입 시스템이 어떻게 동작하는지 자신이 없다면, 먼저 기본 기능(특히 `eapply` 대신 `apply`)만으로 증명을 해 본 다음, 필요하면 자동화를 이용해 증명을 압축하는 편이 좋을 수도 있습니다.
],
  "typing_example_2": linked(19)[```coq
Lemma typing_example_2 :
  <{ empty |-- (\a : ( i₁ : (A → A) :: i₂ : (B → B) :: nil), a --> i₂)
            ( i₁ := (\a : A, a) :: i₂ := (\a : B,a ) :: nil )  \in B → B }>.
Proof.
  (* 여기를 채우세요 *) Admitted.

Example typing_nonexample :
  ¬ ∃ T,
     <{ (a ⊢> <{{  i₂ : (A → A) :: nil   }}>) |--
       ( i₁ := (\a : B, a) :: a ) \in
               T }>.
Proof.
  (* 여기를 채우세요 *) Admitted.

Example typing_nonexample_2 : ∀ y,
  ¬ ∃ T,
   <{ (y ⊢> A) |--
     (\a : ( i₁ : A  :: nil ), a --> i₁ )
      ( i₁ := y :: i₂ := y :: nil )  \in T }>.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  // 타이핑의 성질
  // 올바른 형태 (2)
  "wf_rcd_lookup": linked(20)[```coq
Lemma wf_rcd_lookup : ∀ i T Ti,
  well_formed_ty T →
  Tlookup i T = Some Ti →
  well_formed_ty Ti.
Proof with eauto.
  intros i T.
  induction T; intros; try solve_by_invert.
  - (* RCons *)
    inversion H. subst. unfold Tlookup in H₀.
    destruct (String.eqb i s)...
    inversion H₀. subst... Qed.

Lemma step_preserves_record_tm : ∀ tr tr',
  record_tm tr →
  tr --> tr' →
  record_tm tr'.
Proof.
  intros tr tr' Hrt Hstp.
  inversion Hrt; subst; inversion Hstp; subst; auto.
Qed.

Lemma has_type__wf : ∀ Gamma t T,
  <{ Gamma |-- t \in T }> → well_formed_ty T.
Proof with eauto.
  intros Gamma t T Htyp.
  induction Htyp...
  - (* T_App *)
    inversion IHHtyp1...
  - (* T_Proj *)
    eapply wf_rcd_lookup...
Qed.
```],
  // 필드 조회
  "필드 조회 1": [
보조정리: `empty` `|--` `v` `:` `T`이고 `Tlookup` `i` `T`가 `Some` `Ti`를 반환하면, `empty` `|--` `ti` ∈ `Ti`를 만족하는 어떤 항 `ti`에 대해 `tlookup` `i` `v`는 `Some` `ti`를 반환합니다.
],
  "필드 조회 2": linked(21)[```coq
Tlookup i T = Tlookup i Tr
```],
  "필드 조회 3": linked(22)[```coq
tlookup i t = tlookup i tr,
```],
  "lookup_field_in_value": linked(23)[```coq
Lemma lookup_field_in_value : ∀ v T i Ti,
  value v →
  <{ empty |-- v \in T }> →
  Tlookup i T = Some Ti →
  ∃ ti, tlookup i v = Some ti ∧ <{ empty |-- ti \in Ti }>.
Proof with eauto.
  intros v T i Ti Hval Htyp Hget.
  remember empty as Gamma.
  induction Htyp; subst; try solve_by_invert...
  - (* T_RCons *)
    simpl in Hget. simpl. destruct (String.eqb i i₀).
    + (* i가 첫 번째인 경우 *)
      simpl. injection Hget as Hget. subst.
      ∃ t...
    + (* 꼬리에서 찾는 경우 *)
      destruct IHHtyp2 as [vi [Hgeti Htypi] ]...
      inversion Hval... Qed.
```],
  // 진행
  "progress": linked(24)[```coq
Theorem progress : ∀ t T,
     <{ empty |-- t \in T }> →
     value t ∨ ∃ t', t --> t'.
Proof with eauto.
  (* 정리: empty |-- t : T라고 가정합시다. 그러면 다음 중 하나가 성립합니다.
       1. t는 값이거나,
       2. 어떤 t'에 대해 t --> t'입니다.
     증명: 주어진 타이핑 유도에 대한 귀납법으로 증명합니다. *)
  intros t T Ht.
  remember empty as Gamma.
  generalize dependent HeqGamma.
  induction Ht; intros HeqGamma; subst.
  - (* T_Var *)
    (* 주어진 타이핑 유도의 마지막 규칙은
       T_Var일 수 없습니다. (문맥이 비어 있으므로)
       empty |-- x : T인 경우는 결코 있을 수 없기 때문입니다. *)
    inversion H.
  - (* T_Abs *)
    (* 마지막으로 사용된 규칙이 T_Abs라면
       t = abs x T11 t12이고, 이는 값입니다. *)
    left...
  - (* T_App *)
    (* 마지막으로 적용된 규칙이 T_App이라면 t = t1 t2이고,
       규칙의 형태로부터 다음을 알 수 있습니다.
         empty |-- t1 : T1 → T2
         empty |-- t2 : T1
       귀납 가설에 의해 t1과 t2는 각각 값이거나
       한 단계 진행할 수 있습니다. *)
    right.
    destruct IHHt1; subst...
    + (* t1이 값인 경우 *)
      destruct IHHt2; subst...
      × (* t2가 값인 경우 *)
      (* t1과 t2가 모두 값이면, 화살표 타입을 가질 수 있는
         값은 추상화뿐이므로 t1 = abs x T11 t12임을
         알 수 있습니다. 그런데
         ST_AppAbs에 의해 (abs x T11 t12) t2 --> [x:=t2]t12입니다. *)
        inversion H; subst; try solve_by_invert.
        ∃ <{ [x:=t₂]t₀ }>...
      × (* t2가 한 단계 진행하는 경우 *)
        (* t1이 값이고 t2 --> t2'이면,
           ST_App2에 의해 t1 t2 --> t1 t2'입니다. *)
        destruct H₀ as [t₂' Hstp]. ∃ <{ t₁ t₂' }>...
    + (* t1이 한 단계 진행하는 경우 *)
      (* 마지막으로, t1 --> t1'이면 ST_App1에 의해
         t1 t2 --> t1' t2입니다. *)
      destruct H as [t₁' Hstp]. ∃ <{ t₁' t₂ }>...
  - (* T_Proj *)
    (* 주어진 유도의 마지막 규칙이 T_Proj라면
       t = rproj t i이고
           empty |-- t : (TRcd Tr)
       입니다. 귀납 가설에 의해 t는 값이거나 한 단계 진행합니다. *)
    right. destruct IHHt...
    + (* rcd가 값인 경우 *)
      (* t가 값이면 보조정리 lookup_field_in_value를
         이용해 어떤 ti에 대해 tlookup i t = Some ti임을 보일 수 있고,
         이로부터 ST_ProjRcd에 의해 rproj i t --> ti를
         얻습니다. *)
      destruct (lookup_field_in_value _ _ _ _ H₀ Ht H)
        as [ti [Hlkup _] ].
      ∃ ti...
    + (* rcd_steps *)
      (* 반면 t --> t'이면,
         ST_Proj1에 의해 rproj t i --> rproj t' i입니다. *)
      destruct H₀ as [t' Hstp]. ∃ <{ t' --> i }>...
  - (* T_RNil *)
    (* 주어진 유도의 마지막 규칙이 T_RNil이라면,
       t = trnil이고, 이는 값입니다. *)
    left...
  - (* T_RCons *)
    (* 마지막 규칙이 T_RCons라면 t = rcons i t tr이고
         empty |-- t : T
         empty |-- tr : Tr
       입니다. 귀납 가설에 의해 t와 tr은 각각 값이거나 한 단계
       진행할 수 있습니다. *)
    destruct IHHt1...
    + (* 머리가 값인 경우 *)
      destruct IHHt2; try reflexivity.
      × (* 꼬리가 값인 경우 *)
      (* t와 tr이 모두 값이면 rcons i t tr도
         값입니다. *)
        left...
      × (* 꼬리가 한 단계 진행하는 경우 *)
        (* t가 값이고 tr --> tr'이면,
           ST_Rcd_Tail에 의해
           rcons i t tr --> rcons i t tr'입니다. *)
        right. destruct H₂ as [tr' Hstp].
        ∃ <{ i := t :: tr'}>...
    + (* 머리가 한 단계 진행하는 경우 *)
      (* t --> t'이면,
         ST_Rcd_Head에 의해
         rcons i t tr --> rcons i t' tr입니다. *)
      right. destruct H₁ as [t' Hstp].
      ∃ <{ i := t' :: tr }>... Qed.
```],
  // 약화
  "weakening": linked(25)[```coq
Lemma weakening : ∀ Gamma Gamma' t T,
     includedin Gamma Gamma' →
     <{ Gamma  |-- t \in T }> →
     <{ Gamma' |-- t \in T }>.
Proof.
  intros Gamma Gamma' t T H Ht.
  generalize dependent Gamma'.
  induction Ht; eauto using includedin_update.
Qed.

Lemma weakening_empty : ∀ Gamma t T,
     <{ empty |-- t \in T }> →
     <{ Gamma |-- t \in T }>.
Proof.
  intros Gamma t T.
  eapply weakening.
  discriminate.
Qed.
```],
  // 보존
  "보존 1": [
앞에서처럼 치환 보조정리는 항 t에 대한 귀납법으로 증명합니다. (StlcProp.v의 증명과 비교해) 새로 생긴 경우는 rcons 경우 하나뿐입니다. 이 경우에는 항에 치환을 해도 그 항이 레코드 항인지 아닌지가 바뀌지 않는다는 것을 보이기 위해 약간의 추가 작업을 해야 합니다.
],
  "substitution_preserves_typing": linked(26)[```coq
Lemma substitution_preserves_typing : ∀ Gamma x U t v T,
  <{ x ⊢> U ; Gamma |-- t \in T }> →
  <{ empty |-- v \in U }>  →
  <{ Gamma |-- [x:=v]t \in T }>.
Proof.
  intros Gamma x U t v T Ht Hv.
  generalize dependent Gamma. generalize dependent T.
  induction t; intros T Gamma H;
  (* 각 경우에서 H의 유도를 살펴볼 것입니다 *)
    inversion H; clear H; subst; simpl; eauto.
  - (* var *)
    rename s into y. destruct (eqb_spec x y); subst.
    + (* x=y *)
      rewrite update_eq in H₁.
      injection H₁ as H₁; subst.
      apply weakening_empty. assumption.
    + (* x<>y *)
      apply T_Var. rewrite update_neq in H₁; auto. assumption.
  - (* abs *)
    rename s into y, t into T.
    destruct (eqb_spec x y); subst; apply T_Abs; try assumption.
    + (* x=y *)
      rewrite update_shadow in H₅. assumption.
    + (* x<>y *)
      apply IHt.
      rewrite update_permute; auto.
  - (* rcons *)   (* <=== 순수 STLC와 비교해 유일하게 새로운 경우 *)
     apply T_RCons; eauto.
     inversion H₇; subst; simpl; auto.
Qed.

Theorem preservation : ∀ t t' T,
  <{ empty |-- t \in T }>  →
  t --> t'  →
  <{ empty |-- t' \in T }>.
Proof with eauto.
  intros t t' T HT. generalize dependent t'.
  remember empty as Gamma.
  induction HT;
       intros t' HE; subst;
       try solve [inversion HE; subst; auto].
  - (* T_App *)
    inversion HE; subst...
    + (* ST_AppAbs *)
      apply substitution_preserves_typing with T₁...
      inversion HT₁...
  - (* T_Proj *) (* <=== 순수 STLC와 비교해 새로운 경우 *)
    (* 마지막 규칙이 T_Proj였다면 t = rproj t1 i입니다.
       t --> t'을 일으킬 수 있는 규칙은 T_Proj1과
       T_ProjRcd 두 가지입니다. 전자의 경우 t'의 타이핑은
       귀납 가설로부터 따라 나오므로 T_ProjRcd만 살펴봅니다.

       이 경우 t는 레코드 값입니다. 규칙
       T_Proj가 사용되었으므로, 어떤 i와 Tr에 대해 empty |-- t ∈ Tr이고
       Tlookup i Tr = Some Ti임을 압니다.
       따라서 보조정리 lookup_field_in_value를 적용해
       이 사영이 한 단계 진행하여 도달하는 레코드 원소를 찾을 수 있습니다. *)
    inversion HE; subst...
    destruct (lookup_field_in_value _ _ _ _ H₂ HT H)
      as [vi [Hget Htyp] ].
    rewrite H₄ in Hget. injection Hget as Hget. subst...
  - (* T_RCons *) (* <=== 순수 STLC와 비교해 새로운 경우 *)
    (* 마지막 규칙이 T_RCons였다면, record_tm tr을 만족하는 어떤 i, t, tr에 대해
       t = rcons i t tr입니다. 그 단계가
       ST_Rcd_Head에 의한 것이라면 결과는 귀납 가설에서 바로
       나옵니다. 그 단계가 ST_Rcd_Tail에 의한 것이라면 어떤 tr2'에 대해 tr --> tr2'이고,
       record_tm tr2'임을 보이려면 보조정리 step_preserves_record_tm도
       사용해야 합니다. *)
    inversion HE; subst...
    apply T_RCons... eapply step_preserves_record_tm...
Qed.

End STLCExtendedRecords.

(* 2026-08-24 09:57 *)
```],
)

#records(..side(ids, parts))

import VersoManual
import SFVerso
import PLF.RecordSub.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "RecordSub: 레코드와 서브타이핑" =>
%%%
tag := "RecordSub"
file := "RecordSub"
number := false
%%%

이 장에서는 순수 STLC의 중요한 두 가지 확장인 레코드({ref "Records"}[Records] 장)와 서브타이핑({ref "Sub"}[Sub] 장)을 결합하고, 둘이 어떻게 상호작용하는지 살펴봅니다. 개념 대부분은 앞의 두 장에서 이미 다루었으므로 여기서는 설명을 다소 간략하게 합니다. 표준적이지 않은 부분에만 설명을 덧붙입니다.

```coq (links := 1)
Set Warnings "-notation-overridden,-parsing,-deprecated-hint-without-locality".
From Stdlib Require Import Strings.String.
From PLF Require Import Maps.
From PLF Require Import Smallstep.

Module RecordSub.
```

# 핵심 정의
%%%
tag := "RecordSub-lab456"
file := "Core-Definitions"
number := false
%%%

## 구문
%%%
tag := "RecordSub-lab457"
number := false
%%%

```coq (links := 2)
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
```

## 올바른 형태
%%%
tag := "RecordSub-lab458"
number := false
%%%

항과 타입의 구문은 조금 느슨합니다. 예를 들어 마지막 "꼬리"가 `Nil`이 아니라 `Top`이거나 어떤 화살표 타입인 레코드 타입 같은 것도 허용합니다. 이런 경우를 피하려면, 우리가 다루는 모든 레코드 타입과 레코드 항이 몇 가지 간단한 올바른 형태(well-formedness) 조건을 따른다고 가정하는 것이 유용합니다.

```coq (links := 3)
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
```

## 치환
%%%
tag := "RecordSub-lab459"
number := false
%%%

치환과 축약은 이전과 같습니다.

```coq (links := 4)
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
```

## 축약
%%%
tag := "RecordSub-lab460"
number := false
%%%

```coq (links := 5)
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
```

# 서브타이핑
%%%
tag := "RecordSub-lab461"
file := "Subtyping"
number := false
%%%

이제 흥미로운 부분입니다. 지금까지 추가한 기능들이 서로 상호작용하기 시작합니다. 먼저 서브타이핑 관계를 정의하고, 그 관계의 중요한 기술적 성질 몇 가지를 전개합니다.

## 정의
%%%
tag := "RecordSub-lab462"
number := false
%%%

서브타이핑의 정의는 본질적으로 {ref "Sub"}[Sub] 장에서 레코드 서브타이핑을 논의하며 대략 그려 본 것과 같습니다. 다만 일부 규칙에는 올바른 형태에 관한 부가 조건을 더해야 합니다. 또한 "n항" 너비, 깊이, 순열 서브타이핑 규칙을 첫 번째 필드만 다루는 이항 규칙으로 바꿉니다.

```coq (links := 6)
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
```

## 예제
%%%
tag := "RecordSub-lab463"
number := false
%%%

```coq (links := 7)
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
```

다음 사실들은 대부분 Rocq에서 쉽게 증명할 수 있습니다. 제대로 공부가 되도록, 종이 위에서도 어떻게 증명하는지 꼭 이해해 두세요!

### 연습문제: 별 2개, 표준 (subtyping\_example\_1)
%%%
tag := "RecordSub-lab464"
number := false
%%%

```coq (links := 8)
Example subtyping_example_1 :
  TRcd_kj <: TRcd_j.
(* {k:A->A,j:B->B} <: {j:B->B} *)
Proof with eauto.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 1개, 표준 (subtyping\_example\_2)
%%%
tag := "RecordSub-lab465"
number := false
%%%

```coq (links := 9)
Example subtyping_example_2 :
  <{{ Top → TRcd_kj }}> <:
          <{{ (C → C) → TRcd_j }}>.
Proof with eauto.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 1개, 표준 (subtyping\_example\_3)
%%%
tag := "RecordSub-lab466"
number := false
%%%

```coq (links := 10)
Example subtyping_example_3 :
  <{{ nil → (j : A :: nil) }}> <:
          <{{ (k : B :: nil) → nil }}>.
(* {}->{j:A} <: {k:B}->{} *)
Proof with eauto.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준 (subtyping\_example\_4)
%%%
tag := "RecordSub-lab467"
number := false
%%%

```coq (links := 11)
Example subtyping_example_4 :
  <{{ x : A :: y : B :: z : C :: nil }}> <:
  <{{ z : C :: y : B :: x : A :: nil }}>.
Proof with eauto.
  (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 12)
End Examples.
```

## 서브타이핑의 성질
%%%
tag := "RecordSub-lab468"
number := false
%%%

### 올바른 형태
%%%
tag := "RecordSub-lab469"
number := false
%%%

서브타이핑에 관한 사실을 증명하기 시작하려면 기술적인 보조정리가 두어 개 필요합니다. 직관적으로 말해 이 보조정리들은 (1) 서브타이핑 유도 안에 들어 있는 올바른 형태 가정을 꺼낼 수 있게 해 주고, (2) 올바른 형태의 레코드 타입의 필드는 그 자체로 올바른 형태의 타입이라는 사실을 기록해 둡니다.

```coq (links := 13)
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
```

### 필드 조회
%%%
tag := "RecordSub-lab470"
number := false
%%%

서브타이핑이 있으면 레코드 매칭 보조정리는 두 가지 이유로 조금 더 복잡해집니다. 첫째, 레코드 타입이 더 이상 대응하는 항의 정확한 구조를 그대로 기술한다고 할 수 없습니다. 둘째, 타이핑이 더 이상 구문 주도적(syntax directed)이지 않기 때문에, 타이핑 유도에 대한 귀납법으로 추론하기가 일반적으로 더 어려워집니다.

```coq (links := 14)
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
```

#### 연습문제: 별 3개, 표준 (rcd\_types\_match\_informal)
%%%
tag := "RecordSub-lab471"
number := false
%%%

`rcd_types_match` 보조정리의 비형식적 증명을 꼼꼼하게 작성하세요.

```coq (links := 15)
(* 여기를 채우세요 *)

(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_rcd_types_match_informal : option (nat×string) := None.
☐
```

### 역전 보조정리
%%%
tag := "RecordSub-lab472"
number := false
%%%

#### 연습문제: 별 3개, 표준, 선택 (sub\_inversion\_arrow)
%%%
tag := "RecordSub-lab473"
number := false
%%%

```coq (links := 16)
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
```

# 타이핑
%%%
tag := "RecordSub-lab474"
file := "Typing"
number := false
%%%

```coq (links := 17)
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
```

## 타이핑 예제
%%%
tag := "RecordSub-lab475"
number := false
%%%

```coq (links := 18)
Module Examples2.
Import Examples.
```

### 연습문제: 별 1개, 표준 (typing\_example\_0)
%%%
tag := "RecordSub-lab476"
number := false
%%%

```coq (links := 19)
Definition trcd_kj :=
  <{ k := (\z : A, z) :: j := (\z : B, z) :: nil }>.

Example typing_example_0 :
  empty |-- trcd_kj \in TRcd_kj.
(* empty |-- {k=(\z:A.z), j=(\z:B.z)} : {k:A->A,j:B->B} *)
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준 (typing\_example\_1)
%%%
tag := "RecordSub-lab477"
number := false
%%%

```coq (links := 20)
Example typing_example_1 :
  empty |-- (\x : TRcd_j, x --> j) trcd_kj \in (B → B).
(* empty |-- (\x:{k:A->A,j:B->B}, x.j)
              {k=(\z:A,z), j=(\z:B,z)}
         : B->B *)
Proof with eauto.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준, 선택 (typing\_example\_2)
%%%
tag := "RecordSub-lab478"
number := false
%%%

```coq (links := 21)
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
```

## 타이핑의 성질
%%%
tag := "RecordSub-lab479"
number := false
%%%

### 올바른 형태
%%%
tag := "RecordSub-lab480"
number := false
%%%

```coq (links := 22)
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
```

### 필드 조회
%%%
tag := "RecordSub-lab481"
number := false
%%%

```coq (links := 23)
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
```

### 진행
%%%
tag := "RecordSub-lab482"
number := false
%%%

#### 연습문제: 별 3개, 표준 (canonical\_forms\_of\_arrow\_types)
%%%
tag := "RecordSub-lab483"
number := false
%%%

```coq (links := 24)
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
```

_정리_: 임의의 항 `t`와 타입 `T`에 대해, `empty` `|--` `t` `:` `T`이면 `t`는 값이거나, 어떤 항 `t'`에 대해 `t` `-->` `t'`입니다.

_증명_: `empty` `|--` `t` `:` `T`를 만족하는 `t`와 `T`가 주어졌다고 합시다. 주어진 타이핑 유도에 대한 귀납법으로 진행합니다.

* 타이핑 유도의 마지막 단계가 `T_Abs`나 `T_RNil`인 경우는 추상화와 `{}` 모두 항상 값이므로 바로 성립합니다. `T_Var` 경우는 빈 문맥에서는 변수에 타입을 줄 수 없으므로 일어날 수 없습니다.

* 타이핑 유도의 마지막 단계가 `T_App`에 의한 것이라면, `t` `=` `t₁` `t₂`, `T` `=` `T₂`, `empty` `|--` `t₁` `:` `T₁` `→` `T₂`, `empty` `|--` `t₂` `:` `T₁`을 만족하는 항 `t₁` `t₂`와 타입 `T₁` `T₂`가 있습니다.

  이 타이핑 유도들에 대한 귀납 가설로부터 `t₁`은 값이거나 한 단계 진행하고, `t₂`도 값이거나 한 단계 진행한다는 사실을 얻습니다.

  * 어떤 항 `t₁'`에 대해 `t₁` `-->` `t₁'`이라고 합시다. 그러면 `ST_App1`에 의해 `t₁` `t₂` `-->` `t₁'` `t₂`입니다.

  * 그렇지 않다면 `t₁`은 값입니다.

    * 어떤 항 `t₂'`에 대해 `t₂` `-->` `t₂'`이라고 합시다. 그러면 `t₁`이 값이므로 규칙 `ST_App2`에 의해 `t₁` `t₂` `-->` `t₁` `t₂'`입니다.

    * 그렇지 않다면 `t₂`는 값입니다. 보조정리 `canonical_forms_for_arrow_types`에 의해, 어떤 `x`, `S₁`, `s₂`에 대해 `t₁` `=` `\x:S₁,s₂`입니다. 그런데 그러면 `t₂`가 값이므로 `ST_AppAbs`에 의해 `(\x:S₁,s₂)` `t₂` `-->` `[x:=t₂]s₂`입니다.

* 유도의 마지막 단계가 `T_Proj`에 의한 것이라면, `t` `=` `tr.i`, `empty` `|--` `tr` `:` `Tr`, `Tlookup` `i` `Tr` `=` `Some` `T`를 만족하는 항 `tr`, 타입 `Tr`, 레이블 `i`가 있습니다.

  귀납 가설에 의해 `tr`은 값이거나 한 단계 진행합니다. 어떤 항 `tr'`에 대해 `tr` `-->` `tr'`이라면, 규칙 `ST_Proj1`에 의해 `tr.i` `-->` `tr'.i`입니다.

  `tr`이 값이라면, 보조정리 `lookup_field_in_value`로부터 `tlookup` `i` `tr` `=` `Some` `ti`를 만족하는 항 `ti`가 존재한다는 사실을 얻습니다. 따라서 규칙 `ST_ProjRcd`에 의해 `tr.i` `-->` `ti`입니다.

* 유도의 마지막 단계가 `T_Sub`에 의한 것이라면, `S` `<:` `T`와 `empty` `|--` `t` `:` `S`를 만족하는 타입 `S`가 있습니다. 원하는 결과는 정확히 타이핑 하위 유도에 대한 귀납 가설입니다.

* 유도의 마지막 단계가 `T_RCons`에 의한 것이라면, `t` `=` `{i=t₁,` `tr}`, `T` `=` `{i:T₁,` `Tr}`, `record_ty` `tr`, `record_tm` `Tr`, `empty` `|--` `t₁` `:` `T₁`, `empty` `|--` `tr` `:` `Tr`을 만족하는 항 `t₁` `tr`, 타입 `T₁` `Tr`, 레이블 `t`가 존재합니다.

  이 타이핑 유도들에 대한 귀납 가설로부터 `t₁`은 값이거나 한 단계 진행하고, `tr`도 값이거나 한 단계 진행한다는 사실을 얻습니다. 각 경우를 살펴봅시다.

  * 어떤 항 `t₁'`에 대해 `t₁` `-->` `t₁'`이라고 합시다. 그러면 규칙 `ST_Rcd_Head`에 의해 `{i=t₁,` `tr}` `-->` `{i=t₁',` `tr}`입니다.

  * 그렇지 않다면 `t₁`은 값입니다.

    * 어떤 항 `tr'`에 대해 `tr` `-->` `tr'`이라고 합시다. 그러면 `t₁`이 값이므로 규칙 `ST_Rcd_Tail`에 의해 `{i=t₁,` `tr}` `-->` `{i=t₁,` `tr'}`입니다.

    * 그렇지 않다면 `tr`도 값입니다. 따라서 `v_rcons`에 의해 레코드 `{i=t₁,` `tr}` 역시 값입니다.

### 역전 보조정리
%%%
tag := "RecordSub-lab484"
number := false
%%%

```coq (links := 25)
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
```

## 약화
%%%
tag := "RecordSub-lab485"
number := false
%%%

약화 보조정리는 순수 STLC에서와 같은 방식으로 증명합니다.

```coq (links := 26)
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
```

### 보존
%%%
tag := "RecordSub-lab486"
number := false
%%%

```coq (links := 27)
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
```

_정리_: 항 `t`, `t'`와 타입 `T`가 `empty` `|--` `t` `:` `T`와 `t` `-->` `t'`을 만족하면, `empty` `|--` `t'` `:` `T`입니다.

_증명_: `empty` `|--` `t` `:` `T`를 만족하는 `t`와 `T`가 주어졌다고 합시다. `t'`은 일반적인 채로 남겨 두고, 이 타이핑 유도의 구조에 대한 귀납법으로 진행합니다. 추상화와 `{}` 모두 한 단계 진행하지 않으므로 `T_Abs`와 `T_RNil` 경우는 일어날 수 없습니다. 문맥이 비어 있으므로 `T_Var` 경우도 마찬가지로 일어날 수 없습니다.

* 유도의 마지막 단계가 `T_App`에 의한 것이라면, `t` `=` `t₁` `t₂`, `T` `=` `T₂`, `empty` `|--` `t₁` `:` `T₁` `→` `T₂`, `empty` `|--` `t₂` `:` `T₁`을 만족하는 항 `t₁` `t₂`와 타입 `T₁` `T₂`가 있습니다.

  단계 관계의 정의를 살펴보면 `t₁` `t₂`가 한 단계 진행하는 방법은 세 가지입니다. `ST_App1`과 `ST_App2` 경우는 타이핑 하위 유도에 대한 귀납 가설과 `T_App`을 한 번 사용하면 바로 따라 나옵니다.

  이번에는 `t₁` `t₂`가 `ST_AppAbs`에 의해 한 단계 진행한다고 합시다. 그러면 어떤 타입 `S`와 항 `t₁₂`에 대해 `t₁` `=` `\x:S,t₁₂`이고, `t'` `=` `[x:=t₂]t₁₂`입니다.

  보조정리 `abs_arrow`에 의해 `T₁` `<:` `S`이고 `x:S₁` `|--` `s₂` `:` `T₂`입니다. 그러면 보조정리 `substitution_preserves_typing`에 의해, 원하는 대로 `empty` `|--` `[x:=t₂]` `t₁₂` `:` `T₂`가 따라 나옵니다.

* 유도의 마지막 단계가 `T_Proj`에 의한 것이라면, `t` `=` `tr.i`, `empty` `|--` `tr` `:` `Tr`, `Tlookup` `i` `Tr` `=` `Some` `T`를 만족하는 항 `tr`, 타입 `Tr`, 레이블 `i`가 있습니다.

  타이핑 유도에 대한 귀납 가설로부터, 임의의 항 `tr'`에 대해 `tr` `-->` `tr'`이면 `empty` `|--` `tr'` `Tr`이라는 사실을 얻습니다. 단계 관계의 정의를 살펴보면 사영이 한 단계 진행하는 방법은 두 가지입니다. `ST_Proj1` 경우는 귀납 가설에서 바로 따라 나옵니다.

  이번에는 `tr` `-->` `i`가 `ST_ProjRcd`에 의해 한 단계 진행한다고 합시다. 그러면 `tr`은 값이고, `tlookup` `i` `tr` `=` `Some` `vi`와 `t'` `=` `vi`를 만족하는 어떤 항 `vi`가 존재합니다. 그런데 보조정리 `lookup_field_in_value`에 의해, 원하는 대로 `empty` `|--` `vi` `:` `Ti`입니다.

* 유도의 마지막 단계가 `T_Sub`에 의한 것이라면, `S` `<:` `T`와 `empty` `|--` `t` `:` `S`를 만족하는 타입 `S`가 있습니다. 타이핑 하위 유도에 대한 귀납 가설과 `T_Sub`을 한 번 적용하면 결과가 바로 나옵니다.

* 유도의 마지막 단계가 `T_RCons`에 의한 것이라면, `t` `=` `i:=t₁` `::` `tr}`, `T` `=` `i:T₁` `::` `Tr`, `record_ty` `tr`, `record_tm` `Tr`, `empty` `|--` `t₁` `:` `T₁`, `empty` `|--` `tr` `:` `Tr`을 만족하는 항 `t₁` `tr`, 타입 `T₁` `Tr`, 레이블 `t`가 존재합니다.

  단계 관계의 정의에 따라 `t`는 `ST_Rcd_Head` 또는 `ST_Rcd_Tail`에 의해 한 단계 진행했어야 합니다. 첫 번째 경우에는 `t₁`의 타이핑 유도에 대한 귀납 가설과 `T_RCons`로부터 결과가 따라 나옵니다. 두 번째 경우에는 `tr`의 타이핑 유도에 대한 귀납 가설, `T_RCons`, 그리고 `step_preserves_record_tm` 보조정리를 사용하면 결과가 따라 나옵니다.

```coq (links := 28)
End RecordSub.

(* 2026-08-24 09:57 *)
```

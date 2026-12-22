import VersoManual
import SFVerso
import PLF.Records.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Records: STLC에 레코드 추가하기" =>
%%%
tag := "Records"
file := "Records"
number := false
%%%

```coq (links := 1)
Set Warnings "-notation-overridden,-parsing,-deprecated-hint-without-locality".
From Stdlib Require Import Strings.String.
From PLF Require Import Maps.
From PLF Require Import Smallstep.
From PLF Require Import Stlc.
```

# 레코드 추가하기
%%%
tag := "Records-lab401"
file := "Adding-Records"
number := false
%%%

{ref "MoreStlc"}[MoreStlc] 장에서 레코드를 곱의 중첩 사용에 대한 문법적 설탕으로 다룰 수 있음을 보았습니다. 간단한 예제라면 이것으로 충분하지만, 이 인코딩은 비형식적이고(실제로 레코드를 이렇게 다룬다면 이 변환은 파서에서 이루어질 텐데, 여기서는 그 부분을 생략하고 있습니다), 어차피 그다지 효율적이지도 않으며 타입 검사기가 거부하는 프로그램에 대해 좋은 오류 메시지를 내주지도 못합니다. 그러니 레코드를 언어의 일급 구성원으로 다루는 방법을 살펴보는 것도 흥미로운 일입니다. 이 장에서는 그 방법을 보여 줍니다.

앞에서 제시했던 비형식적 정의를 떠올려 봅시다.

구문:

```coq (links := 2)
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
```

축약:

```
                             tn ==> tn'
--------------------------------------------------------------------  (ST_Rcd)
{i₁=v₁, ..., im=vm, in=tn, ...} ==> {i₁=v₁, ..., im=vm, in=tn', ...}
```

```
  t₁ ==> t₁'
--------------  (ST_Proj1)
t₁.i ==> t₁'.i
```

```
-------------------------  (ST_ProjRcd)
{..., i=vi, ...}.i ==> vi
```

타이핑:

```
  Gamma |-- t₁ : T₁     ...     Gamma |-- tn : Tn
---------------------------------------------------  (T_Rcd)
Gamma |-- {i₁=t₁, ..., in=tn} : {i₁:T₁, ..., in:Tn}
```

```
Gamma |-- t₀ : {..., i:Ti, ...}
-------------------------------  (T_Proj)
      Gamma |-- t₀.i : Ti
```

# 레코드 형식화하기
%%%
tag := "Records-lab402"
file := "Formalizing-Records"
number := false
%%%

```coq (links := 3)
Module STLCExtendedRecords.
```

## 구문과 연산 의미론
%%%
tag := "Records-lab403"
number := false
%%%

레코드 타입의 구문을 형식화하는 가장 뻔한 방법은 다음과 같을 것입니다.

```coq (links := 4)
Module FirstTry.

Definition alist (X : Type) := list (string × X).

Inductive ty : Type :=
  | Base     : string → ty
  | Arrow    : ty → ty → ty
  | TRcd     : (alist ty) → ty.
```

안타깝게도 여기서 Rocq의 한계에 부딪힙니다. 이 타입은 우리가 기대하는 귀납 원리를 자동으로 만들어 주지 않습니다. `TRcd` 경우의 귀납 가설이 리스트에 들어 있는 `ty` 원소들에 대해 아무 정보도 주지 않기 때문에, 우리가 하려는 증명에는 쓸모가 없습니다.

```coq (links := 5)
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
```

Rocq에서 더 나은 귀납 원리를 얻어 내는 것이 불가능하지는 않지만, 그 방법의 세부 사항은 그리 깔끔하지 않고, 그렇게 얻은 원리도 단순한 `Inductive` 정의에 대해 Rocq가 자동으로 만들어 주는 원리만큼 직관적으로 쓰기는 어렵습니다.

다행히 레코드를 형식화하는 다른 방법이 있는데, 어떤 면에서는 이쪽이 오히려 더 단순하고 자연스럽습니다. 표준 Rocq `list` 타입을 쓰는 대신, 사실상 그 생성자("nil"과 "cons")를 우리 타입의 구문 안에 직접 끌어들이는 것입니다.

```coq (links := 6)
Inductive ty : Type :=
  | Ty_Base : string → ty
  | Ty_Arrow : ty → ty → ty
  | Ty_RNil : ty
  | Ty_RCons : string → ty → ty → ty.
```

마찬가지로 항 수준에서는 빈 레코드를 나타내는 생성자 `trnil`과, 필드 리스트의 맨 앞에 필드 하나를 덧붙이는 생성자 `rcons`를 둡니다.

```coq (links := 7)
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
```

몇 가지 예를 들어 보면...

```coq (links := 8)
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
```

`{` `i₁:A` `}`

```coq
(* Check (RCons i1 A RNil). *)
```

`{` `i₁:A→B,` `i₂:A` `}`

```coq
(* Check (RCons i1 (Arrow A B)
           (RCons i2 A RNil)). *)
```

## 올바른 형태
%%%
tag := "Records-lab404"
number := false
%%%

```coq (links := 9)
Check <{{ nil → nil }}>.
```

레코드의 추상 구문을 리스트에서 nil/cons 표현으로 일반화하면 한 가지 문제가 생기는데, 다음과 같은 이상한 타입을 쓸 수 있게 된다는 점입니다...

```coq (links := 10)
Definition weird_type := <{{  a : A  :: B }}>.
```

여기서 레코드 타입의 "꼬리"는 실제로는 레코드 타입이 아닙니다!

우리는 `weird_type` 같은 잘못된 형태의(ill-formed) 타입이 항에 절대 부여되지 않도록 타이핑 판단을 구성할 것입니다. 이를 위해 레코드 타입과 레코드 항을 식별하는 술어 `record_ty`와 `record_tm`, 그리고 잘못된 형태의 타입을 배제하는 `well_formed_ty`를 정의합니다.

먼저, 어떤 타입의 가장 바깥 수준이 `RNil`이나 `RCons`로만 만들어져 있으면 그 타입은 레코드 타입입니다.

```coq (links := 11)
Inductive record_ty : ty → Prop :=
  | RTnil :
        record_ty <{{ nil }}>
  | RTcons : ∀ i T₁ T₂,
        record_ty <{{ i : T₁ :: T₂ }}>.
```

이를 이용하면 올바른 형태의(well-formed) 타입을 정의할 수 있습니다.

```coq (links := 12)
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
```

`record_ty`는 재귀적이지 않다는 점에 유의하세요. 이 술어는 가장 바깥의 생성자만 검사합니다. 반면 `well_formed_ty` 성질은 모든 레코드의 꼬리(`RCons`의 두 번째 인자)가 레코드라는 의미에서 타입 전체가 올바른 형태인지를 검증합니다.

물론 타입뿐 아니라 잘못된 형태의 항에도 신경을 써야 합니다. 하지만 타입 검사는 이미 항의 구조를 살펴보기 때문에, 별도의 `well_formed_tm` 정의 없이도 그런 항을 걸러 낼 수 있습니다. 필요한 것은 `record_ty`에 대응하는 술어 하나뿐인데, 어떤 항이 `trnil`과 `rcons`로 만들어져 있으면 그 항은 레코드 항이라고 말해 주는 술어입니다.

```coq (links := 13)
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
```

## 치환
%%%
tag := "Records-lab405"
number := false
%%%

치환은 쉽게 확장됩니다.

```coq (links := 14)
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
```

## 축약
%%%
tag := "Records-lab406"
number := false
%%%

레코드는 모든 필드가 값이면 값입니다.

```coq (links := 15)
Inductive value : tm → Prop :=
  | v_abs : ∀ x T₂ t₁,
      value  <{ \ x : T₂, t₁ }>
  | v_rnil : value <{ nil }>
  | v_rcons : ∀ i v₁ vr,
      value v₁ →
      value vr →
      value <{ i := v₁ :: vr }>.

Hint Constructors value : core.
```

축약을 정의하려면 레코드 항에서 필드 하나를 꺼내는 보조 함수가 필요합니다.

```coq (links := 16)
Fixpoint tlookup (i:string) (tr:tm) : option tm :=
  match tr with
  | <{ i' := t :: tr'}> ⇒ if String.eqb i i' then Some t else tlookup i tr'
  | _ ⇒ None
  end.
```

`step` 함수는 사영 규칙에서 이 항 수준 조회 함수를 사용합니다.

```coq (links := 17)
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
```

## 타이핑
%%%
tag := "Records-lab407"
number := false
%%%

다음으로 타이핑 규칙을 정의합니다. 이 규칙들은 위에서 본 추론 규칙을 거의 그대로 옮겨 적은 것입니다. 눈에 띄는 차이는 `well_formed_ty`를 사용한다는 점 하나뿐입니다. 비형식적 표현에서는 올바른 형태의 레코드 타입만 허용하는 문법을 썼기 때문에 별도의 검사를 추가할 필요가 없었습니다.

우리가 지키고 싶은 기본적인 정합성 조건 하나는 `has_type` `Gamma` `t` `T`가 성립할 때마다 `well_formed_ty` `T`도 성립해서, `has_type`이 잘못된 형태의 타입을 항에 절대 부여하지 않는 것입니다. 실제로 아래에서 이 정리를 증명합니다. 하지만 `has_type`의 정의를 불필요한 `well_formed_ty` 사용으로 어지럽히고 싶지는 않습니다. 그 대신 `well_formed_ty` 검사를 꼭 필요한 곳, 즉 `has_type`에 대한 귀납적 호출이 타입의 올바른 형태를 미리 검사해 주지 않는 곳에만 둡니다. 예를 들어 `T_Var` 경우에서는 `well_formed_ty` `T`를 검사하는데, 이를 강제해 줄 귀납적 `has_type` 호출이 없기 때문입니다. 마찬가지로 `T_Abs` 경우에서는 `well_formed_ty` `T₁₁`의 증명을 요구하는데, `has_type`에 대한 귀납적 호출은 `T₁₂`가 올바른 형태라는 것만 보장하기 때문입니다.

```coq (links := 18)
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
```

## 예제
%%%
tag := "Records-lab408"
number := false
%%%

### 연습문제: 별 2개, 표준 (examples)
%%%
tag := "Records-lab409"
number := false
%%%

아래 증명을 완성하세요. 이 증명에서는 Rocq의 자동화 기능을 마음껏 써도 됩니다. 하지만 타입 시스템이 어떻게 동작하는지 자신이 없다면, 먼저 기본 기능(특히 `eapply` 대신 `apply`)만으로 증명을 해 본 다음, 필요하면 자동화를 이용해 증명을 압축하는 편이 좋을 수도 있습니다.

_무엇이든_ 증명을 시작하기 전에, 그 명제가 무슨 말을 하는지 먼저 이해했는지 확인하세요. :-)

```coq (links := 19)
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
```

## 타이핑의 성질
%%%
tag := "Records-lab410"
number := false
%%%

이 시스템에 대한 진행(progress)과 보존(preservation)의 증명은 순수한 단순 타입 람다 계산법(STLC)의 경우와 본질적으로 같지만, 레코드와 관련된 기술적인 보조정리를 몇 가지 추가해야 합니다.

### 올바른 형태
%%%
tag := "Records-lab411"
number := false
%%%

```coq (links := 20)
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
```

### 필드 조회
%%%
tag := "Records-lab412"
number := false
%%%

보조정리: `empty` `|--` `v` `:` `T`이고 `Tlookup` `i` `T`가 `Some` `Ti`를 반환하면, `empty` `|--` `ti` ∈ `Ti`를 만족하는 어떤 항 `ti`에 대해 `tlookup` `i` `v`는 `Some` `ti`를 반환합니다.

증명: 타이핑 유도 `Htyp`에 대한 귀납법으로 증명합니다. `Tlookup` `i` `T` `=` `Some` `Ti`이므로 `T`는 레코드 타입이어야 하고, 이 사실과 `v`가 값이라는 사실로부터 대부분의 경우는 살펴보기만 해도 제외되어 `T_RCons` 경우만 남습니다.

타이핑 유도의 마지막 단계가 `T_RCons`에 의한 것이라면, 어떤 `i₀`, `t`, `tr`, `T`, `Tr`에 대해 `t` `=` `rcons` `i₀` `t` `tr`이고 `T` `=` `RCons` `i₀` `T` `Tr`입니다.

그러면 고려할 가능성은 두 가지, 즉 `i₀` `=` `i`인 경우와 그렇지 않은 경우가 남습니다.

* `i` `=` `i₀`이라면, `Tlookup` `i` `(RCons` `i₀` `T` `Tr)` `=` `Some` `Ti`이므로 `T` `=` `Ti`입니다. 따라서 `t` 자체가 정리를 만족합니다.

* 반면 `i` `≠` `i₀`이라고 가정합시다. 그러면

  ```coq (links := 21)
  Tlookup i T = Tlookup i Tr
  ```

  이고

  ```coq (links := 22)
  tlookup i t = tlookup i tr,
  ```

  그러므로 결과는 귀납 가설로부터 따라 나옵니다. ☐

형식적 진술은 다음과 같습니다.

```coq (links := 23)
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
```

### 진행
%%%
tag := "Records-lab413"
number := false
%%%

```coq (links := 24)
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
```

## 약화
%%%
tag := "Records-lab414"
number := false
%%%

약화 보조정리는 순수 STLC에서와 같은 방식으로 증명합니다.

```coq (links := 25)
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
```

### 보존
%%%
tag := "Records-lab415"
number := false
%%%

앞에서처럼 치환 보조정리는 항 t에 대한 귀납법으로 증명합니다. (StlcProp.v의 증명과 비교해) 새로 생긴 경우는 rcons 경우 하나뿐입니다. 이 경우에는 항에 치환을 해도 그 항이 레코드 항인지 아닌지가 바뀌지 않는다는 것을 보이기 위해 약간의 추가 작업을 해야 합니다.

```coq (links := 26)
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
```

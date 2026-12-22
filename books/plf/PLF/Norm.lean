import VersoManual
import SFVerso
import PLF.Norm.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Norm: STLC의 정규화" =>
%%%
tag := "Norm"
file := "Norm"
number := false
%%%

```coq (links := 1)
(* 이 장은 Andrew Tolmach가 쓰고 관리합니다 *)

Set Warnings "-notation-overridden,-parsing,-deprecated-hint-without-locality".
From Stdlib Require Import List.
From Stdlib Require Import Strings.String.
From PLF Require Import Maps.
From PLF Require Import Smallstep.

Hint Constructors multi : core.
```

이 선택 사항 장은 {anchorRef "Bib-Pierce-2002"}[\[Pierce 2002\]]의 12장과 {anchorRef "Bib-Ahmed-2015"}[\[Ahmed 2015\]]를 바탕으로 합니다. 이 참고 문헌들에는 여기서 되풀이하지 않는 설명과 비형식적 증명이 일부 담겨 있으므로 함께 살펴보면 도움이 될 것입니다.

이 장에서는 단순 타입 람다 계산법(STLC)의 또 다른 근본적인 이론적 성질을 살펴봅니다. 바로 타입이 올바른 프로그램의 평가는 유한한 단계 안에 반드시 정지한다는 사실, 즉 타입이 올바른 모든 항은 _정규화 가능하다(normalizable)_는 사실입니다.

지금까지 살펴본 타입 안전성 성질과 달리, 정규화 성질은 본격적인 프로그래밍 언어로 확장되지 않습니다. 그런 언어에는 거의 언제나 일반 재귀({ref "MoreStlc"}[MoreStlc] 장 참고)나 재귀 타입처럼 종료하지 않는 프로그램을 작성하는 데 쓸 수 있는 기능이 들어 있기 때문입니다. 그러나 System F-omega 같은 다형적 람다 계산법의 메타이론을 다룰 때에는 정규화 문제가 _타입_ 수준에서 다시 등장합니다. 이 시스템에서는 타입의 언어 안에 사실상 단순 타입 람다 계산법의 사본이 들어 있으므로, 타입 검사 알고리즘이 종료하느냐는 타입 식에 대한 "정규화" 연산이 반드시 종료한다는 사실에 달려 있습니다.

정규화 증명을 공부할 또 다른 이유는, 그것이 타입 이론 문헌에서 찾아볼 수 있는 가장 아름다운 — 그리고 머리가 터질 듯한 — 수학에 속하며, (여기서처럼) _논리적 관계(logical relations)_라는 근본적인 증명 기법을 쓰는 경우가 많기 때문입니다. 독자가 이 증명 기법을 더 많이 접해 볼 수 있도록, 이 장의 끝에서는 이 기법으로 타입 안전성의 또 다른 증명도 전개해 봅니다.

여기서 다룰 계산법은 기본 타입 `bool` 하나와 쌍을 갖춘 단순 타입 람다 계산법입니다. 개발 과정의 세부 사항은 대부분 `bool`을 해석되지 않은 기본 타입으로 취급하는 기본 람다 계산법 항에 대해서만 제시하고, 불리언 연산자와 쌍으로의 확장은 독자에게 맡깁니다. 기본 계산법만 놓고 보더라도 정규화를 증명하는 일은 간단하지 않습니다. 항을 한 번 축약할 때마다 부분 항 안의 축약 대상식(redex)이 복제될 수 있기 때문입니다.

# 연습문제: 별 2개, 표준 (norm\_fail)
%%%
tag := "Norm-lab487"
file := "Exercise-2-stars-standard-norm-fail"
number := false
%%%

타입이 올바른 항의 크기에 대한 단순한 귀납법으로 정규화를 증명하려 하면 어디에서 막힐까요?

```coq (links := 2)
(* 여기를 채우세요 *)

(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_norm_fail : option (nat×string) := None.
☐
```

이처럼 복잡한 증명을 이해하는 가장 좋은 방법은 (1) 빈 곳을 직접 채워 보는 것과 (2) 증명을 확장해 보는 것입니다. 아래의 개발 과정에서는 일부 보조정리의 증명과 곱 및 조건문이 관련된 모든 경우를 포함한 몇몇 부분을 생략하고 연습문제로 남겨 두었습니다.

# 언어
%%%
tag := "Norm-lab488"
file := "Language"
number := false
%%%

먼저 우리가 쓸 STLC 변형의 정의를 다시 적는 것으로 시작합니다. 이 정의는 {ref "MoreStlc"}[MoreStlc] 장의 것과 비슷하며, 타입 보존(preservation)과 단계의 결정성을 비롯한 보조 결과도 함께 적습니다. (진행(progress) 정리는 필요하지 않습니다.) 바로 정규화 절로 건너뛰어도 좋습니다...

```coq
(* 편리한 택틱. *)
Ltac inv H := inversion H; subst; clear H.

Open Scope string.
```

## 구문과 연산 의미론
%%%
tag := "Norm-lab489"
number := false
%%%

```coq (links := 3)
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
```

## 치환
%%%
tag := "Norm-lab490"
number := false
%%%

```coq (links := 4)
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
```

## 축약
%%%
tag := "Norm-lab491"
number := false
%%%

```coq (links := 5)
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
```

여담: 다시 떠올려 보면, 보조정리 진술에서 하나 이상의 매개변수를 중괄호로 감싸면 그 매개변수는 나머지 매개변수로부터 _추론_된다는 뜻입니다. 예를 들어 위 보조정리에서 Rocq는 주어진 `value` `t`로부터 `t`를 추론할 수 있습니다. 이는 일반적인 다형 함수에서 타입 인자를 추론하는 것과 완전히 같은 방식이며, 보조정리를 명시적으로 적용할 때 거추장스러운 부분을 줄여 줍니다. 이 장의 나머지 부분에서는 대부분의 보조정리 진술에 이 스타일을 씁니다.

## 타이핑
%%%
tag := "Norm-lab492"
number := false
%%%

```coq (links := 6)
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
```

## 약화
%%%
tag := "Norm-lab493"
number := false
%%%

약화 보조정리는 순수 STLC에서와 같은 방식으로 증명합니다.

```coq (links := 7)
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
```

## 치환
%%%
tag := "Norm-lab494"
number := false
%%%

```coq (links := 8)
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
```

## 보존
%%%
tag := "Norm-lab495"
number := false
%%%

```coq (links := 9)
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
```

## 자유 변수와 닫힌 항
%%%
tag := "Norm-lab496"
number := false
%%%

```coq (links := 10)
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
```

## 결정성
%%%
tag := "Norm-lab497"
number := false
%%%

결정성을 증명하기 위해, 값이 한 단계 진행하는 경우를 찾아내 `value__normal`을 써서 해결해 주는 유용한 택틱을 도입합니다.

```coq (links := 11)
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
```

# 정규화
%%%
tag := "Norm-lab498"
file := "Normalization"
number := false
%%%

이제 실제 정규화 증명으로 들어갑시다.

우리의 목표는 타입이 올바른 모든 항이 정규형으로 축약된다는 것을 증명하는 것입니다. {ref "Smallstep"}[Smallstep] 장의 용어로 말하면 `normalizing` `step`을 보이려는 것입니다. 사실은 이보다 조금 더 강한 것, 즉 타입이 올바른 모든 항이 _값_으로 축약된다는 것을 증명하는 편이 편리합니다. 이 성질은 진행 정리를 거치면 더 약한 성질로부터 따라 나오지만(왜일까요?), 그 밖에는 진행 정리가 필요하지 않으므로 위에서 굳이 다시 증명하지 않았습니다.

핵심 정의는 다음과 같습니다.

```coq (links := 12)
Definition halts  (t:tm) : Prop :=  ∃ t', t -->* t' ∧  value t'.
```

## 연습문제: 별 2개, 표준 (value\_halts)
%%%
tag := "Norm-lab499"
number := false
%%%

이 간단하지만 유용한 사실의 증명을 완성하세요.

```coq (links := 13)
Lemma value_halts : ∀ {v}, value v → halts v.
Proof.
  (* 여기를 채우세요 *) Admitted.
```

☐

## 연습문제: 별 3개, 표준 (step\_preserves\_halting)
%%%
tag := "Norm-lab500"
number := false
%%%

유용하면서도 시사하는 바가 큰 사실이 또 하나 있습니다. 정지한다는 성질은 축약 단계를 한 번 진행하거나 _또는_ 축약 단계를 한 번 "되돌려도" 보존됩니다. 이 보조정리의 증명을 완성하세요.

(이 증명은 단계 관계의 정확한 세부 사항에 의존하지 않지만, 한쪽 방향에서는 `value__normal`과 `step_deterministic`을 쓰게 될 것입니다. 비결정적 언어에서도 이 보조정리는 여전히 참일 수 있지만, 증명은 더 어려워질 것입니다!)

```coq (links := 14)
Lemma step_preserves_halting :
  ∀ {t t'}, (t --> t') → (halts t ↔ halts t').
Proof.
 intros t t' ST. unfold halts.
 split.
 (* 여기를 채우세요 *) Admitted.
```

☐

## 첫 번째 증명 시도
%%%
tag := "Norm-lab501"
number := false
%%%

정규화 증명은 꽤 복잡하며, 여러 종류의 보조 장치가 필요합니다. 이런 장치가 왜 필요한지 이해하려면 실패한 증명 시도를 몇 가지 살펴보는 것이 도움이 됩니다.

먼저 타이핑 판단에 대한 귀납법만으로 정규화를 바로 증명해 봅시다. 성공하리라 기대하지는 않지만, 정확히 어디에서 잘못되는지 보는 것은 유용합니다.

```coq (links := 15)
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
```

## `N` 관계
%%%
tag := "Norm-lab502"
number := false
%%%

(귀납법에 의한 여러 증명에서와 마찬가지로) 정규화 증명의 핵심 문제는 충분히 강한 귀납 가설을 찾는 것입니다. 이를 위해 먼저 각 타입 `T`마다 타입 `T`를 가지는 닫힌 항들의 집합 `N_T`를 정의합니다. 여기서 N은 "정규화하는(normalizing)"을 뜻합니다. 이 집합들은 관계 `N`로 명세하며, `t`가 `N_T`에 속할 때 `N` `T` `t`라고 씁니다. (집합 `N_T`를 _포화 집합(saturated sets)_ 또는 _축약 가능성 후보(reducibility candidates)_라고 부르기도 합니다.)

기본 언어에 대한 `N`의 정의는 다음과 같습니다.

* `N` `bool` `t`는 `t`가 타입 `bool`의 닫힌 항이고 `t`가 값으로 정지할 때 그리고 그때에만 성립합니다

* `N` `(T₁` `→` `T₂)` `t`는 `t`가 타입 `T₁` `→` `T₂`의 닫힌 항이고, `t`가 값으로 정지하며, _그리고_ `N` `T₁` `s`인 임의의 항 `s`에 대해 `N` `T₂` `(t` `s)`가 성립할 때 그리고 그때에만 성립합니다.

이 정의가 바로 우리에게 필요한 강화된 귀납 가설을 제공합니다. 우리의 주된 목표는 모든 _프로그램_, 즉 기본 타입의 모든 닫힌 항이 정지한다는 것을 보이는 것입니다. 그러나 기본 타입의 닫힌 항에도 함수 타입의 부분 항이 들어 있을 수 있으므로, 이런 부분 항에 대해서도 무언가를 알아야 합니다. 게다가 이런 부분 항이 정지한다는 것만 알아서는 충분하지 않습니다. 정규화된 함수를 정규화된 인자에 적용하면 치환이 일어나고, 그 치환 때문에 축약 단계가 더 생길 수 있기 때문입니다. 그래서 함수 타입의 항에는 더 강한 조건이 필요합니다. 그런 항은 스스로 정지해야 할 뿐 아니라, 정지하는 인자에 적용했을 때 정지하는 결과를 내야 합니다.

언어에 있는 다른 모든 타입, 우리 경우에는 곱 타입에 대해서도 술어를 정의해야 합니다. (위 증명 시도에서 곱을 다루는 경우들은 문제가 없었지만, 함수를 제대로 다루기 위해 `N`을 도입하기로 한 이상, `N`이 다른 _모든_ 타입과 어떻게 상호작용하는지 고려해야 합니다. 예를 들어 함수들의 곱을 생각해 보세요.) `N` 정의의 이 부분과 이를 다루는 이후의 증명 경우들은 여러분의 연습문제로 남겨 둡니다.

`N`의 형태는 _논리적 관계_ 증명 기법의 특징입니다. 타입 `A`의 모든 닫힌 항에 대해 어떤 성질 `P`를 증명하고 싶다면, 타입에 대한 귀납법으로 다음을 증명해 나갑니다. 타입 `A`의 모든 항은 성질 `P`를 _가지고_, 타입 `A→A`의 모든 항은 성질 `P`를 _보존하며_, 타입 `(A→A)->(A→A)`의 모든 항은 성질 `P`를 _보존하는 성질을 보존하고_, 이런 식으로 계속됩니다. 이는 타입으로 인덱스된 술어족을 정의하여 이루어집니다. 기본 타입 `A`에 대해서는 술어가 단순히 성질 `P`를 요구합니다. 함수 타입에 대해서는 함수가 입력 타입에서 성질을 만족하는 값을 출력 타입에서 성질을 만족하는 값으로 보내야 한다고 말합니다.

용어에 관한 주의 사항: "논리적 관계"는 아주 특별한 의미에서 "논리적"인 관계를 가리키며, "타입으로 인덱스된 귀납적 관계"가 더 나은 이름일지도 모릅니다. 일반적으로 논리적 관계는 둘 이상의 항 사이의 관계로 연구할 수 있지만, 여기서는 하나의 항만 다루므로 엄밀히는 _논리적 술어(logical predicates)_라고 해야 합니다. (헷갈리게도, 이 술어들은 타입으로 인덱스되어 있으므로 타입과 항 사이의 관계 꼴을 띠지만, 이것은 "논리적" 관계가 아닙니다!) 논리적 술어 기법으로 정규화를 증명하는 것 외에도, 이 장의 끝에서는 이 기법을 적용해 타입 안전성의 또 다른 증명을 제시할 것입니다. 논리적 관계에 대한 더 자세한 내용과 응용은 {anchorRef "Bib-Ahmed-2015"}[\[Ahmed 2015\]]와 {anchorRef "Bib-Mitchell-1996"}[\[Mitchell 1996\]]를 참고하세요.

Rocq에서 `N`의 정의를 형식화하려 하면 문제에 부딪힙니다. 가장 뻔한 형식화는 다음과 같은 매개변수화된 Inductive 명제일 것입니다.

```coq
Inductive N : ty → tm → Prop :=
| N_bool : ∀ b t, empty |-- t \in <{ Bool }> →
                halts t →
                N <{ Bool }> t
| N_arrow : ∀ T₁ T₂ t, empty |-- t \in <{ T₁ → T₂ }> →
                halts t →
                (∀ s, N T₁ s → N T₂ <{t s}>) →
                N <{ T₁ → T₂ }> t.
```

안타깝게도 Rocq는 이 정의를 거부합니다. 귀납적 정의에 대한 _엄격한 양성 조건(strict positivity requirement)_을 어기기 때문인데, 이 조건은 정의하려는 타입이 생성자 인자의 타입 안에서 화살표의 왼쪽에 나타나면 안 된다는 것입니다. 여기서는 `N_arrow`의 세 번째 인자인 `(∀` `s,` `N` `T₁` `s` `→` `N` `T₂` `<{t` `s}>)`, 구체적으로는 그 안의 `N` `T₁` `s` 부분이 이 규칙을 어깁니다. (이 규칙을 적용할 때 생성자 인자들을 구분하는 가장 바깥쪽 화살표는 따지지 않습니다. 그것까지 따진다면 진정한 귀납적 성질은 아예 정의할 수 없을 것입니다!) 이런 규칙이 있는 이유는, 양성이 아닌 재귀로 정의된 타입을 쓰면 종료하지 않는 함수를 만들 수 있고, 알다시피 이는 Rocq의 논리적 건전성에 재앙이 되기 때문입니다. 이 경우 우리가 원하는 관계는 전혀 해롭지 않을 수도 있지만, 양성 검사를 통과하지 못하므로 Rocq는 여전히 이를 거부합니다.

다행히 아래에서 보듯이 `Fixpoint`를 써서 `N`을 정의_할 수_ 있습니다.

### 연습문제: 별 3개, 표준, 특히 유용 (N\_products)
%%%
tag := "Norm-lab503"
number := false
%%%

이 정의의 곱 경우를 고치세요.

참고 1: 이를 해결하는 올바른 방법은 하나가 아닙니다. 첫 시도가 뒤의 증명들에서 잘 들어맞지 않는다면 다른 방법을 시도해 보세요!

참고 2: 뒤의 증명들을 확장할 준비가 될 때까지 이 연습문제는 건너뛰어도 됩니다.

```coq (links := 16)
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
```

이 정의에서 바로 따라 나오는 결과로, 모든 집합 `N_T`의 모든 원소는 값으로 정지하며 타입 `T`를 가지는 닫힌 항입니다.

```coq (links := 17)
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
```

## `N_T` 소속 여부의 축약 불변성
%%%
tag := "Norm-lab504"
number := false
%%%

`N_T`에는 정규화 증명에 꼭 필요한 더 깊은 성질이 있습니다. 바로 `N_T`에 속하는지 여부가 축약에 대해 _불변_이라는 성질입니다. 이 성질은 양방향 모두 필요합니다. 즉 `N_T`에 속한 항이 앞으로 한 단계 진행해도 여전히 `N_T`에 속한다는 것과, 한 단계 진행한 뒤 `N_T`에 속하게 되는 항은 처음부터 `N_T`에 속해 있었어야 한다는 것을 모두 보여야 합니다. 이는 축약 사슬 안의 어떤 항이 `N_T`에 속하면 (타입이 올바른) 다른 모든 항도 그렇다는 뜻입니다. 이를 이용해 타입이 올바른 추상화 항이 실제로 `N_T`에 속한다는 것을 증명할 것입니다.

이 보조정리는 앞에서 제시한 `step_preserves_halting` 성질과 비슷하지만, 타입의 구조를 본질적으로 이용하기 때문에 증명이 더 복잡합니다. 보조정리의 각 방향은 타입 `T`에 대한 귀납법으로 증명합니다.

`N_T`에 계속 속하기 위한 요건 중 하나는 계속 타입 `T`를 가지는 것입니다. 순방향에서는 이를 일반적인 타입 보존 정리에서 얻습니다. 곱 경우는 여러분의 연습문제로 남겨 둡니다.

### 연습문제: 별 3개, 표준 (step\_preserves\_N)
%%%
tag := "Norm-lab505"
number := false
%%%

```coq (links := 18)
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
```

☐

여러 단계로 일반화하는 것은 간단합니다.

```coq (links := 19)
Lemma multistep_preserves_N : ∀ {T t t'},
  (t -->* t') → N T t → N T t'.
Proof.
  intros T t t' STM; induction STM; intros.
  - assumption.
  - apply IHSTM. eapply step_preserves_N.
    + apply H.
    + assumption.
Qed.
```

역방향에서는 `t`가 진행하기 _전에_ 타입 `T`를 가진다는 사실을 추가 가설로 넣어야 합니다. 이 언어에서는 _주어 확장(subject expansion)_이 성립하지 않기 때문입니다({ref "StlcProp"}[StlcProp] 참고).

### 연습문제: 별 4개, 표준, 특히 유용 (step\_preserves\_N')
%%%
tag := "Norm-lab506"
number := false
%%%

```coq (links := 20)
Lemma step_preserves_N' : ∀ {T t t'},
  empty |-- t \in T → (t --> t') → N T t' → N T t.
Proof.
  (* 여기를 채우세요 *) Admitted.
```

☐

```coq (links := 21)
Lemma multistep_preserves_N' : ∀ {T t} t',
  empty |-- t \in T → (t -->* t') → N T t' → N T t.
Proof.
  intros T t t' HT STM.
  induction STM; intros.
    assumption.
    eapply step_preserves_N'. assumption. apply H. apply IHSTM.
    eapply preservation;  eauto. auto.
Qed.
```

## 두 번째 증명 시도
%%%
tag := "Norm-lab507"
number := false
%%%

`N_halts` 보조정리가 있으므로, 정규화를 증명하는 일은 타입이 올바르고 타입 `T`를 가지는 모든 닫힌 항이 `N_T`에 속한다는 것을 증명하는 일로 귀결됩니다. 그러니 다시 타이핑 유도에 대한 귀납법으로 이 사실을 증명해 봅시다. 결국에는 또 막히겠지만, 이번에도 실패한 증명 스케치에서 배울 점이 있습니다.

앞의 시도와 달리 이번 증명에서 어려운 부분은 `Abs` 경우이고, `App` 경우는 `N_T`의 정의에서 곧바로 따라 나옵니다.

```coq (links := 22)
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
```

## 닫는 다중 치환과 인스턴스화
%%%
tag := "Norm-lab508"
number := false
%%%

이 실패한 증명 시도에서 얻은 결론은 `typable_N`을 제대로 진술하고 증명하려면 또 다른 일반화가 필요하다는 것입니다. 정리해 보면 이렇습니다. 우리는 귀납법으로 논증하고 있으므로, 항 `\x` `:` `T₁,` `t₂`가 `N_(T₁→T₂)`에 속한다는 것을 보이려면 귀납 가설을 적용해 `t₂`가 `N_T₂`에 속한다는 것을 보여야 합니다. 그러나 `N_T₂`는 _닫힌_ 항들의 집합으로 정의되어 있는 반면 `t₂`에는 `x`가 자유롭게 나타날 수 있으므로, 이는 말이 되지 않습니다.

이 문제는 귀납 가설을 적절히 일반화하는 표준적인 기법으로 해결합니다. 닫힌 항에 관한 진술을 증명하는 대신, 열린 항 `t`의 닫힌 _인스턴스_ 가운데 N을 만족하는 모든 것을 다루도록 진술을 일반화하는 것입니다. 비형식적으로 쓰면 보조정리의 진술은 다음과 같습니다.

`x₁:T₁,..xn:Tn` `|--` `t` `:` `T`이고 `v₁,...,vn`이 `N` `T₁` `v₁`, `N` `T₂` `v₂`, ..., `N` `Tn` `vn`을 만족하는 값이면, `N` `T` `([x₁:=v₁][x₂:=v₂]...[xn:=vn]t)`입니다.

증명은 타이핑 유도 `x₁:T₁,..xn:Tn` `|--` `t` `:` `T`에 대한 귀납법으로 진행하며, 가장 흥미로운 경우는 추상화 경우입니다.

하지만 보조정리의 진술과 증명을 형식화하기에 앞서, 항 `t`에 _여러 번_ 치환을 하고 타이핑 문맥을 _여러 번_ 확장한다는 사실을 다루기 위한 (꽤 지루한) 장치를 만들러 잠시 돌아가야 합니다. 특히 치환이 어떤 순서로 일어나고 서로 어떻게 작용하는지를 정확히 밝혀야 합니다. 비형식적인 종이 증명에서는 이런 세부 사항을 그냥 생략하는 경우가 많지만, 물론 Rocq는 그렇게 하도록 내버려 두지 않습니다. 여기서는 닫힌 항을 치환하므로, 한 치환이 다른 치환이 넣은 항에 어떤 영향을 줄지는 걱정할 필요가 없습니다. 그러나 치환의 _순서_는 여전히 신경 써야 합니다. 같은 변수 이름이 `x₁,...xn` 가운데 여러 번, 서로 다른 `vi` 및 `Ti`와 연관되어 나타날 수 있기 때문입니다.

모든 것을 정확히 하기 위해, 타이핑 문맥의 갱신은 오른쪽에서 왼쪽으로, 여러 항 치환은 왼쪽에서 오른쪽으로 수행한다고 가정합니다. 이것이 일관됨을 보기 위해 `...,y:Bool,...,y:Bool×Bool,...`로 쓰인 타입 할당과 그에 대응하는 `...[y:=true]...[y:=(false,false)]...t`로 쓰인 항 치환이 있다고 해 봅시다. 문맥은 오른쪽에서 왼쪽으로 확장되므로 바인딩 `y:Bool`이 바인딩 `y:Bool×Bool`을 가립니다. 치환은 왼쪽에서 오른쪽으로 수행되므로 치환 `y:=true`를 먼저 하게 되고, 따라서 치환 `y:=(false,false)`는 아무 효과가 없습니다. 이렇게 해서 치환은 항의 타입을 올바르게 보존합니다.

이런 점들을 염두에 두면 다음 정의들이 이해될 것입니다.

_다중 치환(multi-substitution)_은 치환의 리스트를 적용한 결과이며, 이 리스트를 _환경(environment)_이라고 부릅니다.

```coq (links := 23)
Definition env := list (string × tm).

Fixpoint msubst (ss:env) (t:tm) : tm :=
match ss with
| nil ⇒ t
| ((x,s)::ss') ⇒ msubst ss' <{ [x:=s]t }>
end.
```

(변수, 타입) 쌍의 리스트를 사용해 타이핑 문맥을 거듭 확장하는 것에 대해 말하려면 비슷한 장치가 필요합니다. 이 리스트를 _타입 할당(type assignment)_이라고 부릅니다. 이는 지금까지 써 온 ([Maps](../lf/Maps/)에서 개발한) 부분 맵보다 타이핑 문맥을 더 구체적으로 표현한 것입니다. 맵을 함수로 표현하는 방식은 여러 용도에서 매력적일 만큼 단순하지만, 큰 단점이 하나 있습니다. 맵의 정의역을 열거하거나 그에 대해 귀납법을 쓸 수 없다는 것입니다. 타입 할당에 대해서는 귀납법을 쓸 _수_ 있으며, 이것이 매우 유용한 것으로 드러납니다.

```coq (links := 24)
Definition tass := list (string × ty).

Fixpoint mupdate (Gamma : context) (xts : tass) : context :=
  match xts with
  | nil ⇒ Gamma
  | ((x,v)::xts') ⇒ update (mupdate Gamma xts') x v
  end.
```

타입 할당은 손쉽게 타이핑 문맥으로 변환할 수 있습니다.

```coq (links := 25)
Definition tass_context (c:tass) := mupdate empty c.
Hint Unfold tass_context : core.
```

마지막으로, 정의역이 같고 대응하는 타입 원소와 값 원소가 서로 관계를 맺는 타입 할당과 값 환경의 조합을 기술합니다. 이를 _인스턴스화(instantiation)_라고 부릅니다. 인스턴스화의 성질 가운데 상당수는 R을 구체적으로 무엇으로 고르느냐에 의존하지 않으므로, 이 정의를 닫힌 항에 대한 임의의 타입 인덱스 술어 R로 매개변수화합니다. (이렇게 하면 이 장의 뒷부분에서 N 말고 다른 논리적 술어에도 이 정의와 성질을 재사용할 수 있습니다.)

```coq (links := 26)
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
```

이제 이 정의들의 여러 성질을 증명해 나갑니다.

### 치환에 관한 추가 사실
%%%
tag := "Norm-lab509"
number := false
%%%

먼저 (일반적인) 치환에 관한 보조정리가 몇 개 더 필요합니다. 이것들은 결국 단일 치환과 다중 치환이 어떻게 교환되는지에 관한 보조정리를 뒷받침하게 됩니다.

#### 연습문제: 별 3개, 표준, 선택 (vacuous\_substitution)
%%%
tag := "Norm-lab510"
number := false
%%%

(자유롭게) 나타나지 않는 변수에 대한 치환은 아무 효과가 없음을 보이세요.

```coq (links := 27)
Lemma vacuous_substitution : ∀ {t x},
     ¬ appears_free_in x t  →
     ∀ t', <{ [x:=t']t }> = t.
Proof with eauto.
  induction t; intros; simpl...
  (* 여기를 채우세요 *) Admitted.
```

☐

닫힌 항에 치환을 해도 아무 효과가 없습니다.

```coq (links := 28)
Lemma subst_closed: ∀ {t},
     closed t  →
     ∀ x t', <{ [x:=t']t }> = t.
Proof.
  intros. apply vacuous_substitution; auto.
Qed.
```

#### 연습문제: 별 3개, 표준, 선택 (subst\_not\_afi)
%%%
tag := "Norm-lab511"
number := false
%%%

(닫힌 항으로) 어떤 변수를 치환하고 나면 그 변수는 더 이상 자유 변수가 아님을 보이세요. 증명은 `t`에 대한 귀납법으로 합니다.

```coq (links := 29)
Lemma subst_not_afi : ∀ {t x v},
    closed v →  ¬ appears_free_in x <{ [x:=v]t }>.
Proof.
  (* 여기를 채우세요 *) Admitted.
```

☐

같은 변수를 두 번 치환해도 아무 효과가 없습니다.

```coq (links := 30)
Lemma duplicate_subst : ∀ {t' x t v},
  closed v → <{ [x:=t]([x:=v]t') }> = <{ [x:=v]t' }>.
Proof.
  intros.
  eapply vacuous_substitution.
  apply subst_not_afi; auto.
Qed.
```

#### 연습문제: 별 3개, 표준 (swap\_subst)
%%%
tag := "Norm-lab512"
number := false
%%%

서로 다른 변수에 대한 두 (닫힌) 치환의 순서를 바꿔도 아무 효과가 없습니다. 다음 증명을 완성하세요.

```coq (links := 31)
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
```

☐

### 다중 치환의 성질
%%%
tag := "Norm-lab513"
number := false
%%%

치환되는 항이 모두 닫힌 항이라면 `msubst`를 `subst`에 분배할 수 있습니다. 다만 다중 치환에 중복된 변수 이름이 있을 가능성을 고려해 우변의 환경을 조정해야 합니다.

```coq (links := 32)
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
```

#### 연습문제: 별 3개, 표준, 특히 유용 (msubst\_subst)
%%%
tag := "Norm-lab514"
number := false
%%%

`e`에 대한 귀납법으로 다음 증명을 완성하세요. 힌트: 위에서 증명한 치환에 관한 보조정리들을 쓰세요!

```coq (links := 33)
Lemma msubst_subst: ∀ {e x v t},
    closed v →
    closed_env e →
    msubst e <{ [x:=v]t }> = <{ [x:=v]  { msubst (remove x e) t }  }> .
Proof.
  (* 여기를 채우세요 *) Admitted.
```

☐

닫힌 항에 다중 치환을 해도 아무 효과가 없습니다.

```coq (links := 34)
Lemma msubst_closed: ∀ {t},
    closed t →
    ∀ {ss}, msubst ss t = t.
Proof.
  induction ss.
  - reflexivity.
  - destruct a. simpl. rewrite subst_closed; assumption.
Qed.
```

다음은 `msubst`가 각 항 형태에 어떻게 분배되는지를 기술하는 쉬운 보조정리들입니다

```coq (links := 35)
Lemma msubst_abs: ∀ {ss x T t},
  msubst ss <{ \ x : T, t }> = <{ \x : T, {msubst (remove x ss) t} }>.
Proof.
  induction ss; intros.
  - reflexivity.
  - destruct a. simpl. destruct (s =? x); simpl; auto.
Qed.
```

#### 연습문제: 별 2개, 표준, 특히 유용 (msubst\_app)
%%%
tag := "Norm-lab515"
number := false
%%%

```coq (links := 36)
Lemma msubst_app : ∀ {ss t₁ t₂},
    msubst ss <{ t₁ t₂ }> = <{ {msubst ss t₁} ({msubst ss t₂}) }>.
Proof.
(* 여기를 채우세요 *) Admitted.
```

☐

아래 주 보조정리의 곱 경우들을 완성하려면 다른 모든 항 생성자에 대해서도 비슷한 결과가 필요할 것입니다. 증명은 `msubst_app`과 거의 똑같습니다.

### 인스턴스화의 일반적인 성질
%%%
tag := "Norm-lab516"
number := false
%%%

이 성질들은 바탕이 되는 술어 R에 의존하지 않으며, 증명도 간단합니다.

#### 연습문제: 별 3개, 표준, 특히 유용 (instantiation\_msubst)
%%%
tag := "Norm-lab517"
number := false
%%%

R의 인스턴스화에서 나온 다중 치환을 타입 `T`의 변수에 적용하면 R T t를 만족하는 항 `t`가 나옵니다.

```coq (links := 37)
Lemma instantiation_msubst : ∀ {R RC c e},
    instantiation R RC c e →
    ∀ x T,
      tass_context c x = Some T →
      R T (msubst e x).
Proof.
  intros R RC c e V.
  induction V; intros x' T' G.
  (* 여기를 채우세요 *) Admitted.
```

☐

#### 연습문제: 별 2개, 표준 (instantiation\_env\_closed)
%%%
tag := "Norm-lab518"
number := false
%%%

인스턴스화의 환경은 언제나 닫혀 있습니다.

```coq (links := 38)
Lemma instantiation_env_closed : ∀ {R RC c e},
    instantiation R RC c e →
    closed_env e.
Proof.
  (* 여기를 채우세요 *) Admitted.
```

☐

## N 인스턴스화의 성질
%%%
tag := "Norm-lab519"
number := false
%%%

치환에 대해 타이핑이 보존된다는 핵심 보조정리를 N에 특화된 인스턴스화로 끌어올릴 수 있습니다.

```coq (links := 39)
Lemma N_closed: R_closed N.
Proof.
  unfold R_closed. intros.
  eapply typable_empty__closed.
  eapply N_typable_empty; eauto.
Qed.
```

### 연습문제: 별 3개, 표준 (N\_instantiation\_preserves\_typing)
%%%
tag := "Norm-lab520"
number := false
%%%

```coq (links := 40)
Lemma N_instantiation_preserves_typing : ∀ {c e},
     instantiation N N_closed c e →
     ∀ Gamma t S, (mupdate Gamma c) |-- t \in S →
     Gamma |-- { (msubst e t) } \in S.
Proof.
    (* 여기를 채우세요 *) Admitted.
```

☐

## 다단계 진행에 대한 합동 보조정리
%%%
tag := "Norm-lab521"
number := false
%%%

### 연습문제: 별 2개, 표준, 특히 유용 (multistep\_App2)
%%%
tag := "Norm-lab522"
number := false
%%%

적용의 오른쪽을 축약할 수 있으면 적용 전체를 축약할 수 있습니다.

```coq (links := 41)
Lemma multistep_App2 : ∀ {v t t'},
  value v → (t -->* t') → <{ v t }> -->* <{ v t' }>.
Proof.
(* 여기를 채우세요 *) Admitted.
```

☐

아래 주 보조정리의 조건문 경우와 곱 경우를 완성하려면 비슷한 보조정리들이 필요할 것입니다. 필요할 때마다 추가하세요(증명은 사실상 똑같습니다).

## N을 이용한 완성된 증명
%%%
tag := "Norm-lab523"
number := false
%%%

### 연습문제: 별 5개, 표준, 특히 유용 (typable\_N)
%%%
tag := "Norm-lab524"
number := false
%%%

드디어 주 보조정리입니다! 조건문 경우와 곱 경우는 여러분에게 남겨 둡니다.

```coq (links := 42)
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
```

☐

그리고 최종 정리입니다.

```coq (links := 43)
Theorem normalization : ∀ t T, empty |-- t \in T → halts t.
Proof.
  intros.
  replace t with (msubst nil t) by reflexivity.
  eapply N_halts.
  apply (typable_N nil); eauto.
Qed.
```

# 논리적 술어를 통한 타입 안전성 (선택 사항)
%%%
tag := "Norm-lab525"
file := "Type-Safety-via-a-Logical-Predicate-Optional"
number := false
%%%

이 절에서는 단순 타입 람다 계산법의 타입 안전성 증명을 전개하면서 논리적 술어라는 증명 기법을 더 자세히 보여 줍니다. 이 증명은 {ref "StlcProp"}[StlcProp]에서 공부한, 진행과 보존에 기반한 표준적인 증명과는 상당히 다르게 동작합니다. 이 대안적인 접근에서는 _의미론적(semantic)_ 타입 안전성이라는 개념을 항에 대한 논리적 술어로 정의하는데, 이 술어는 평가가 막힐 수 없다는 성질을 자명하게 함의합니다. 그런 다음 구문적으로 타입이 올바른 항이 이 술어를 만족한다는 것을 증명합니다.

이 증명의 전체적인 모양은 정규화 증명과 비슷합니다. 기술적인 세부 사항은 조금 다르지만, 이번에도 논리적 술어의 정의가 함수(그리고 불리언과 쌍)에 대해 추론하기 위한 더 강한 귀납 가설을 제공합니다. 열린 항을 다루기 위해서는 이 장의 앞부분에서 개발한 다중 치환과 인스턴스화 장치를 재사용할 수 있습니다. 이 증명을 공부하고 완성하다 보면 논리적 술어(그리고 더 일반적으로 논리적 관계)를 어떻게 활용할 수 있는지 더 깊이 이해하게 될 것입니다.

게다가 이 증명은 "의미론적 타이핑(semantic typing)"이라는 아이디어를 소개하는 역할도 합니다. 의미론적 타이핑을 쓰면 올바른 구문적 타입이 없는 여러 항에도 타입을 줄 수 있습니다. 아래에서 몇 가지 예를 볼 것입니다. 그리고 STLC의 의미론적 안전성 증명은 진행과 보존을 쓰는 표준적인 구문적 증명보다 분명 더 복잡하지만, 캡슐화된 _안전하지 않은(unsafe)_ 계산을 지원하는 Rust 같은 복잡한 실제 언어로 더 잘 일반화될 수도 있습니다(다만 그런 내용은 이 장의 범위를 벗어납니다).

먼저 항이 _안전하다_는 것, 즉 결코 막히지 않는다는 것이 무슨 뜻인지를 간결하게 특징짓는 것으로 시작합니다.

```coq (links := 44)
Definition safe  (t:tm) : Prop :=
  ∀ t', t -->* t' → step_normal_form t' → value t'.
```

## 첫 번째 증명 시도
%%%
tag := "Norm-lab526"
number := false
%%%

우리의 최종 목표는 구문적으로 타입이 올바른 모든 항이 이런 의미에서 안전하다는 것을 보이는 것입니다. 진행과 보존을 번갈아 쓰면 이를 해낼 수 있다는 것은 알고 있지만, 이번에도 직접 귀납적 증명을 시도해 보고 논증이 어디에서 통하지 않는지 보는 것이 도움이 됩니다.

사실 여기서는 보존 정리를 따로 증명해 두었다고 잠시 가정하겠습니다. 그러니 이 정리는 사실상 진행 보조정리의 대안으로, 한 번에 한 단계씩만 다루는 대신 정규형에 이르는 단계 순서열 전체를 다루는 것이라고 볼 수 있습니다.

```coq (links := 45)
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
```

## `St` 술어와 `Sv` 술어
%%%
tag := "Norm-lab527"
number := false
%%%

이 실패한 시도를 살펴보면, (적절한 인자를 치환한 뒤의) 추상화 _본문_의 동작에 대해 말해 주는 더 강한 귀납 가설이 필요하다는 것을 알 수 있습니다. 이는 정규화 증명에서 한 일과 비슷하며, 이번에도 이 목적으로 논리적 술어를 쓸 것입니다.

앞에서와 마찬가지로 논리적 술어 `St`는 닫힌 항에 대한 타입 인덱스 술어입니다. `St`에 속한 항은 모두 안전해야 하며, 더 나아가 그 항이 추상화로 평가된다면 그 추상화를 (안전한 값에) 적용한 결과도 안전해야 하고, 이런 식으로 계속됩니다. (쌍에도 비슷한 고려 사항이 적용됩니다. 앞에서처럼 이 경우는 여러분에게 맡깁니다.) 그래서 이런 "강하게 안전한" 값을 특징짓는 또 다른 논리적 술어 `Sv`를 만들어 냅니다. `St`와 `Sv`의 정의는 상호 재귀적이어야 하므로 다음과 같이 쓰고 싶을 것입니다.

```coq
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
```

안타깝게도 Rocq는 이 정의들이 우리가 주장한 대로 (`T`에 대해) 구조적 재귀라는 것을 스스로 납득하지 못하므로 이 정의들을 거부합니다. 이 문제를 피하기 위해 `St`의 정의를 `Sv` 안에 인라인하는 표준적인 기법을 써서 아래의 정의를 얻습니다.

### 연습문제: 별 3개, 표준, 특히 유용 (Sv\_products)
%%%
tag := "Norm-lab528"
number := false
%%%

이 정의의 곱 경우를 고치세요. 참고: 뒤의 증명들을 확장할 준비가 될 때까지 이 연습문제는 건너뛰어도 됩니다.

```coq (links := 46)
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
```

```coq (links := 47)
Definition St (T:ty) (t: tm) : Prop :=
  ∀ t', t -->* t' → step_normal_form t' → Sv T t'.
```

`Sv` `T`와 `St` `T`를 각각 타입 `T`의 "값 해석(value interpretation)"과 "항(또는 식) 해석(term interpretation)"이라고 부르기도 합니다. 이 술어들은 그 타입의 원소라면 마땅히 그래야 하는 대로 _동작하는_ 값과 항을 특징짓습니다.

이 술어들은 (구문적으로) 타입이 올바를 것을 요구하지 _않는다는_ 점에 유의하세요. 논리적 술어를 이용한 증명에서는 드문 일이지만, 여기서는 적절합니다. 어쨌든 우리는 새로운 원리로부터 타입 안전성을 증명하려는 것이니까요. 타입이 올바를 것을 요구하더라도 증명을 완성할 수는 있지만, 그러려면 보존을 증명하는 데 필요한 주된 결과인 `substitution_preserves_typing` 보조정리의 도움을 받아야만 합니다. 여기서 택한 접근 방식에서는 진행도 보존도 필요하지 않습니다.

하지만 `Sv`에는 닫힌 항만 들어 있도록 명시적으로 요구합니다. (`St`에도 같은 요구 조건을 걸어도 증명은 통하지만, 그렇게 해서 얻는 이득은 없습니다.)

이 정의들에서 바로 따라 나오는 간단한 결과 몇 가지로 시작합니다.

### 연습문제: 별 2개, 표준 (Sv\_val)
%%%
tag := "Norm-lab529"
number := false
%%%

`Sv`의 곱 경우를 정의했다면, `Sv`에 속한 항이 값이라는 이 증명을 완성하세요.

```coq (links := 48)
Lemma Sv_val : ∀ {T t}, Sv T t → value t.
Proof.
  induction T; intros.
  - inv H. destruct H₁; subst; auto.
  - inv H. destruct H₁  as [x [t₂ [E _]]]; subst; auto.
  (* 여기를 채우세요 *) Admitted.
```

☐

`Sv`에 속한 항은 `St`에도 속합니다.

```coq (links := 49)
Lemma Sv_St : ∀ {T t}, Sv T t → St T t.
Proof.
  intros.
  unfold St.
  intros. pose proof (Sv_val H). eapply value__normal in H₂.
  inv H₀; auto.
  exfalso; eapply H₂. eexists;  eauto.
Qed.
```

이렇게 해서 `St`로 안전성을 성공적으로 포착했습니다. (이를 `St`에 대한 "적합성(adequacy)" 정리라고 부르기도 합니다.)

```coq (links := 50)
Lemma St_safe: ∀ {T t}, St T t → safe t.
Proof.
  intros.
  unfold safe.
  intros.
  unfold St in H.
  eapply Sv_val; eauto.
Qed.
```

정규화 증명에서와 마찬가지로, 열린 항은 닫는 치환을 정의해서 다뤄야 합니다. 인스턴스화 장치는 `N`에서와 똑같이 `Sv`에서도 동작합니다.

```coq (links := 51)
Lemma Sv_closed: R_closed Sv.
Proof.
  unfold R_closed.
  intros. destruct T; destruct H; auto.
Qed.
```

## 의미론적 타이핑
%%%
tag := "Norm-lab530"
number := false
%%%

주요 결과를 간결하게 진술하기 위해, 임의의 열린 항에 대한 "의미론적 타입" 개념을 정의하고 이를 `Gamma` `|=` `T` ∈ `t`로 씁니다. 그러면 우리의 주된 목표는 `Gamma` `⊢` `T` ∈ `t` `→` `Gamma` `|=` `T` ∈ `t`를 증명하는 것이 됩니다.

```coq (links := 52)
Definition has_semantic_type (Gamma: context) (t:tm) (T:ty) : Prop :=
  ∀ (c:tass), Gamma = tass_context c →
              ∀ (e:env), instantiation Sv Sv_closed c e →
                         St T (msubst e t).

Notation "Gamma '|==' t '∈' T" := (has_semantic_type Gamma t T) (at level 40,
                                          t custom stlc, T custom stlc at level 0).
```

### 의미론적 타이핑의 예
%%%
tag := "Norm-lab531"
number := false
%%%

구문적 타이핑이 의미론적 타이핑을 함의한다는 증명으로 넘어가기 전에, 그 역도 성립하는지, 즉 구문적 타이핑과 의미론적 타이핑이 정확히 같은 것인지 잠시 궁금해할 수 있습니다. 결론부터 말하면 둘은 같지 않습니다. 구문적으로는 타입이 올바르지 않지만 올바르게 "동작"하므로 의미론적으로는 타입이 올바른 항의 예를 몇 가지 들어 이를 보여 드리겠습니다.

```coq (links := 53)
Module Examples.
```

먼저 편리한 보조정리 하나입니다.

```coq (links := 54)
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
```

첫 번째 예에서는 조건문의 두 갈래가 서로 다른 타입을 가지지만, 식 전체는 `Bool` 값으로 축약됩니다.

```coq (links := 55)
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
```

두 번째 예에서는 항이 아예 값으로 축약되지 않습니다(사실은 자기 자신으로 축약됩니다!). 따라서 이 항은 구문적으로 타입이 잘못되었을 뿐 아니라, 정규화 정리에 따르면 변수 바인딩의 타입을 어떻게 고르더라도 이 항을 구문적으로 타입이 올바르게 _만들_ 수 없습니다. 하지만 이 항에는 원하는 어떤 의미론적 타입이든 줄 수 있습니다.

```coq (links := 56)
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
```

## 치환과 인스턴스화의 추가 성질
%%%
tag := "Norm-lab532"
number := false
%%%

이제 구문적 --> 의미론적 증명으로 넘어갑니다. 늘 그렇듯 몇 가지 기술적인 준비 작업부터 시작합니다.

먼저 (임의의 관계 술어에 대한) 인스턴스화에 관한 기본적인 사실이 하나 더 필요합니다. 문맥 `Gamma`와 환경 `e`를 관계 짓는 인스턴스화가 주어졌을 때, `t`가 `Gamma` 아래에서 타입이 올바르면 `t`에 `msubst` `e`를 적용한 결과는 닫힌 항입니다.

### 연습문제: 별 4개, 표준 (instantiation\_closes)
%%%
tag := "Norm-lab533"
number := false
%%%

```coq (links := 57)
Lemma instantiation_closes: ∀ R RC c e,
    instantiation R RC c e →
    ∀ t T, tass_context c |-- t \in T →
    closed (msubst e t).
Proof.
  (* 힌트: 귀납 가설을 적절히 일반화하는 방법을 찾고 나면
     이 증명은 꽤 간단합니다. *)
  (* 여기를 채우세요 *) Admitted.
```

☐

## 다단계 진행에 관한 역전 보조정리
%%%
tag := "Norm-lab534"
number := false
%%%

나머지 준비 작업은 안전성을 증명하려던 처음의 실패한 시도에 나타난 `admit`들에서 착안한 것입니다. 정규형에 이르는 다단계 관계를 역전하는 보조정리 묶음이 필요합니다. 이 보조정리들은 간단하지만 꽤 지루합니다.

먼저 값인지 여부와 진행 가능 여부의 결정 가능성에 관한 기본적인 사실 몇 가지입니다. 고전 논리에서는 이 보조정리들이 배중률에서 곧바로 따라 나오지만, Rocq의 구성적 논리 환경에서는 직접 증명해야 한다는 점에 유의하세요. 두 번째 보조정리의 경우, 구성적 증명은 유용한 결과 항 `t'`을 줍니다. 이 증명을 자동화하는 데 사용자 정의 택틱을 써 보는 것도 생각해 보세요.

```coq (links := 58)
Lemma value_dec : ∀ t, value t ∨ ¬ value t.
Proof.
  induction t; try (right; intro X; inv X; fail); try (left; auto; fail).
  destruct IHt1; destruct IHt2;
    try (right; intro X; inv X; contradiction);
    try (left; auto; fail).
Qed.
```

### 연습문제: 별 3개, 표준, 특히 유용 (nf\_dec)
%%%
tag := "Norm-lab535"
number := false
%%%

```coq (links := 59)
Lemma nf_dec : ∀ t, step_normal_form t ∨ ∃ t', t --> t'.
Proof with eauto.
(* 여기를 채우세요 *) Admitted.
```

☐

이제 역전 보조정리 자체로 넘어갈 수 있습니다. 증명들은 모두 거의 똑같습니다.

```coq (links := 60)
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
```

### 연습문제: 별 2개, 표준 (norm\_App2)
%%%
tag := "Norm-lab536"
number := false
%%%

```coq (links := 61)
Lemma norm_App2 : ∀ {v₁ t₂ t'},
    <{ v₁ t₂ }> -->* t' → value v₁ →
    step_normal_form t' →
    ∃ t₂', t₂ -->* t₂'
                ∧ step_normal_form t₂'
                ∧ <{ v₁ t₂' }> -->* t'.
Proof.
  (* 여기를 채우세요 *) Admitted.
```

☐

아래 주 증명에서 필요한 대로 다른 항 형태에 대해서도 비슷한 보조정리를 추가하세요.

## 구문적 타이핑은 의미론적 타이핑을 함의한다
%%%
tag := "Norm-lab537"
number := false
%%%

### 연습문제: 별 5개, 표준, 특히 유용 (syntactic\_type\_semantic)
%%%
tag := "Norm-lab538"
number := false
%%%

드디어 주 보조정리에 이르렀습니다. 이번에도 조건문 경우와 곱 경우는 여러분에게 남겨 둡니다.

```coq (links := 62)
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
```

☐

## 안전성 정리
%%%
tag := "Norm-lab539"
number := false
%%%

이 모든 것을 합치면 타입 건전성의 또 다른 증명을 얻습니다.

```coq (links := 63)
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
```

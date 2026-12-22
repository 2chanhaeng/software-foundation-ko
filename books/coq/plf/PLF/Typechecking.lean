import VersoManual
import SFVerso
import PLF.Typechecking.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Typechecking: STLC 타입 검사기" =>
%%%
tag := "Typechecking"
file := "Typechecking"
number := false
%%%

STLC의 `has_type` 관계는 (어떤 문맥에서) 항이 어떤 타입에 속한다는 것이 무슨 뜻인지를 정의합니다. 하지만 이 관계만으로는 항의 타입이 올바른지 아닌지를 _검사하는_ 알고리즘이 나오지 않습니다.

다행히 `has_type`을 정의하는 규칙들은 _구문 지향적(syntax directed)_입니다. 즉, 언어의 구문 형태마다 그 형태의 항에 타입을 줄 때 쓸 수 있는 규칙이 딱 하나씩만 있습니다. 덕분에 타이핑 규칙을 타입 검사 _함수_의 각 절로 그대로 옮기기가 쉽습니다. 이 함수는 항과 문맥을 받아서 그 항의 타입을 반환하거나, 항에 타입을 줄 수 없다는 신호를 보냅니다.

이 짧은 장에서는 그런 함수를 만들고 그것이 올바름을 증명합니다.

```coq (links := 1)
Set Warnings "-notation-overridden,-parsing,-deprecated-hint-without-locality".
Set Warnings "-non-recursive".
From Stdlib Require Import Bool.
From PLF Require Import Maps.
From PLF Require Import Smallstep.
From PLF Require Import Stlc.
From PLF Require MoreStlc.

Module STLCTypes.
Export STLC.
```

# 타입 비교
%%%
tag := "Typechecking-lab385"
file := "Comparing-Types"
number := false
%%%

먼저 두 타입이 같은지 비교하는 함수가 필요합니다...

```coq (links := 2)
Fixpoint eqb_ty (T₁ T₂:ty) : bool :=
  match T₁,T₂ with
  | <{{ Bool }}> , <{{ Bool }}> ⇒
      true
  | <{{ T₁₁→T₁₂ }}>, <{{ T₂₁→T₂₂ }}> ⇒
      andb (eqb_ty T₁₁ T₂₁) (eqb_ty T₁₂ T₂₂)
  | _,_ ⇒
      false
  end.
```

... 그리고 `eqb_ty`가 반환하는 불리언 결과와 그 입력들이 같다는 논리적 명제 사이에 늘 하던 양방향 연결을 세워야 합니다.

```coq (links := 3)
Lemma eqb_ty_refl : ∀ T,
  eqb_ty T T = true.
Proof.
  intros T. induction T; simpl.
    reflexivity.
    rewrite IHT1. rewrite IHT2. reflexivity. Qed.

Lemma eqb_ty__eq : ∀ T₁ T₂,
  eqb_ty T₁ T₂ = true → T₁ = T₂.
Proof with auto.
  intros T₁. induction T₁; intros T₂ Hbeq; destruct T₂; inversion Hbeq.
  - (* T1=Bool *)
    reflexivity.
  - (* T₁ = T1_1->T1_2 *)
    rewrite andb_true_iff in H₀. inversion H₀ as [Hbeq1 Hbeq2].
    apply IHT1_1 in Hbeq1. apply IHT1_2 in Hbeq2. subst... Qed.
End STLCTypes.
```

# 타입 검사기
%%%
tag := "Typechecking-lab386"
file := "The-Typechecker"
number := false
%%%

타입 검사기는 주어진 항의 구조를 따라 내려가면서 `Some` `T` 또는 `None`을 반환하는 방식으로 동작합니다. 부분항의 타입을 알아내려고 재귀 호출을 할 때마다, 그 결과에 패턴 매칭을 해서 `None`이 아닌지 확인해야 합니다. 또한 `app` 경우에는 패턴 매칭을 써서 함수의 화살표 타입의 왼쪽과 오른쪽을 꺼냅니다(함수의 타입이 어떤 `T₁₁`과 `T₁₂`에 대해 `T₁₁→T₁₂` 꼴이 아니면 실패합니다).

```coq (links := 4)
Module FirstTry.
Import STLCTypes.

Fixpoint type_check (Gamma : context) (t : tm) : option ty :=
  match t with
  | tm_var x ⇒
      Gamma x
  | <{\x:T₂, t₁}> ⇒
      match type_check (x ⊢> T₂ ; Gamma) t₁ with
      | Some T₁ ⇒ Some <{{ T₂→T₁ }}>
      | _ ⇒ None
      end
  | <{t₁ t₂}> ⇒
      match type_check Gamma t₁, type_check Gamma t₂ with
      | Some <{{ T₁₁→T₁₂ }}>, Some T₂ ⇒
          if eqb_ty T₁₁ T₂ then Some T₁₂ else None
      | _,_ ⇒ None
      end
  | <{true}> ⇒
      Some <{{ Bool }}>
  | <{false}> ⇒
      Some <{{ Bool }}>
  | <{if guard then t else f}> ⇒
      match type_check Gamma guard with
      | Some <{{ Bool }}> ⇒
          match type_check Gamma t, type_check Gamma f with
          | Some T₁, Some T₂ ⇒
              if eqb_ty T₁ T₂ then Some T₁ else None
          | _,_ ⇒ None
          end
      | _ ⇒ None
      end
  end.

End FirstTry.
```

# 여담: 표기법 개선하기
%%%
tag := "Typechecking-lab387"
file := "Digression-Improving-the-Notation"
number := false
%%%

이 알고리즘의 성질을 살펴보기 전에, Haskell 스타일의 "모나드" 표기법을 써서 옵션을 이리저리 넘기는 배관 작업을 간소화해 좀 더 깔끔하게 다시 써 봅시다. 먼저, 실패할 수도 있는(즉, 옵션을 반환하는) 두 계산을 합성하는 표기법을 정의합니다.

```coq (links := 5)
Notation " x <- e₁ ;; e₂" := (match e₁ with
                              | Some x ⇒ e₂
                              | None ⇒ None
                              end)
         (right associativity, at level 60).
```

다음으로, `return`과 `fail`을 각각 `Some`과 `None`의 동의어로 정의합니다.

```coq (links := 6)
Notation " 'return' e "
  := (Some e) (at level 60).

Notation " 'fail' "
  := None.

Module STLCChecker.
Import STLCTypes.
```

이제 이 표기법들을 써서 같은 타입 검사 함수를 좀 더 명령형처럼 보이는 스타일로 작성할 수 있습니다.

```coq (links := 7)
Fixpoint type_check (Gamma : context) (t : tm) : option ty :=
  match t with
  | tm_var x ⇒
      match Gamma x with
      | Some T ⇒ return T
      | None   ⇒ fail
      end
  | <{\x:T₂, t₁}> ⇒
      T₁ <- type_check (x ⊢> T₂ ; Gamma) t₁ ;;
      return <{{ T₂→T₁ }}>
  | <{t₁ t₂}> ⇒
      T₁ <- type_check Gamma t₁ ;;
      T₂ <- type_check Gamma t₂ ;;
      match T₁ with
      | <{{ T₁₁→T₁₂ }}> ⇒
          if eqb_ty T₁₁ T₂ then return T₁₂ else fail
      | _ ⇒ fail
      end
  | <{ true }> ⇒
      return <{{ Bool }}>
  | <{ false }> ⇒
      return <{{ Bool }}>
  | <{ if guard then t₁ else t₂ }> ⇒
      Tguard <- type_check Gamma guard ;;
      T₁ <- type_check Gamma t₁ ;;
      T₂ <- type_check Gamma t₂ ;;
      match Tguard with
      | <{{ Bool }}> ⇒
          if eqb_ty T₁ T₂ then return T₁ else fail
      | _ ⇒ fail
      end
  end.
```

# 성질
%%%
tag := "Typechecking-lab388"
file := "Properties"
number := false
%%%

타입 검사 알고리즘이 올바른지 검증하기 위해, 이 알고리즘이 원래의 `has_type` 관계에 대해 _건전_하고 _완전_함을 보입니다. 즉, `type_check`와 `has_type`이 같은 부분 함수를 정의한다는 것입니다.

```coq (links := 8)
Theorem type_checking_sound : ∀ Gamma t T,
  type_check Gamma t = Some T → has_type Gamma t T.
Proof with eauto.
  intros Gamma t. generalize dependent Gamma.
  induction t; intros Gamma T Htc; inversion Htc.
  - (* var *) rename s into x. destruct (Gamma x) eqn:H.
    rename t into T'. inversion H₀. subst. eauto. solve_by_invert.
  - (* app *)
    remember (type_check Gamma t₁) as TO₁.
    destruct TO₁ as [T₁|]; try solve_by_invert;
    destruct T₁ as [|T₁₁ T₁₂]; try solve_by_invert;
    remember (type_check Gamma t₂) as TO₂;
    destruct TO₂ as [T₂|]; try solve_by_invert.
    destruct (eqb_ty T₁₁ T₂) eqn: Heqb.
    apply eqb_ty__eq in Heqb.
    inversion H₀; subst...
    inversion H₀.
  - (* abs *)
    rename s into x, t into T₁.
    remember (x ⊢> T₁ ; Gamma) as G'.
    remember (type_check G' t₀) as TO₂.
    destruct TO₂; try solve_by_invert.
    inversion H₀; subst...
  - (* tru *) eauto.
  - (* fls *) eauto.
  - (* test *)
    remember (type_check Gamma t₁) as TOc.
    remember (type_check Gamma t₂) as TO₁.
    remember (type_check Gamma t₃) as TO₂.
    destruct TOc as [Tc|]; try solve_by_invert.
    destruct Tc; try solve_by_invert;
    destruct TO₁ as [T₁|]; try solve_by_invert;
    destruct TO₂ as [T₂|]; try solve_by_invert.
    destruct (eqb_ty T₁ T₂) eqn:Heqb;
    try solve_by_invert.
    apply eqb_ty__eq in Heqb.
    inversion H₀. subst. subst...
Qed.

Theorem type_checking_complete : ∀ Gamma t T,
  has_type Gamma t T → type_check Gamma t = Some T.
Proof with auto.
  intros Gamma t T Hty.
  induction Hty; simpl.
  - (* T_Var *) destruct (Gamma _) eqn:H₀; assumption.
  - (* T_Abs *) rewrite IHHty...
  - (* T_App *)
    rewrite IHHty1. rewrite IHHty2.
    rewrite (eqb_ty_refl T₂)...
  - (* T_True *) eauto.
  - (* T_False *) eauto.
  - (* T_If *) rewrite IHHty1. rewrite IHHty2.
    rewrite IHHty3. rewrite (eqb_ty_refl T₁)...
Qed.

End STLCChecker.
```

# 연습문제
%%%
tag := "Typechecking-lab389"
file := "Exercises"
number := false
%%%

이 연습문제에서는 {ref "MoreStlc"}[MoreStlc] 장에서 다룬 확장 기능들을 처리하도록 타입 검사기를 확장합니다. 여러분이 할 일은 아래에서 빠진 경우들을 채우는 것입니다.

```coq (links := 9)
Module TypecheckerExtensions.
Import MoreStlc.
Import STLCExtended.

Fixpoint eqb_ty (T₁ T₂ : ty) : bool :=
  match T₁,T₂ with
  | <{{Nat}}>, <{{Nat}}> ⇒
      true
  | <{{Unit}}>, <{{Unit}}> ⇒
      true
  | <{{T₁₁ → T₁₂}}>, <{{T₂₁ → T₂₂}}> ⇒
      andb (eqb_ty T₁₁ T₂₁) (eqb_ty T₁₂ T₂₂)
  | <{{T₁₁ × T₁₂}}>, <{{T₂₁ × T₂₂}}> ⇒
      andb (eqb_ty T₁₁ T₂₁) (eqb_ty T₁₂ T₂₂)
  | <{{T₁₁ + T₁₂}}>, <{{T₂₁ + T₂₂}}> ⇒
      andb (eqb_ty T₁₁ T₂₁) (eqb_ty T₁₂ T₂₂)
  | <{{List T₁₁}}>, <{{List T₂₁}}> ⇒
      eqb_ty T₁₁ T₂₁
  | _,_ ⇒
      false
  end.

Lemma eqb_ty_refl : ∀ T,
  eqb_ty T T = true.
Proof.
  intros T.
  induction T; simpl; auto;
    rewrite IHT1; rewrite IHT2; reflexivity. Qed.

Lemma eqb_ty__eq : ∀ T₁ T₂,
  eqb_ty T₁ T₂ = true → T₁ = T₂.
Proof.
  intros T₁.
  induction T₁; intros T₂ Hbeq; destruct T₂; inversion Hbeq;
    try reflexivity;
    try (rewrite andb_true_iff in H₀; inversion H₀ as [Hbeq1 Hbeq2];
         apply IHT1_1 in Hbeq1; apply IHT1_2 in Hbeq2; subst; auto);
    try (apply IHT1 in Hbeq; subst; auto).
 Qed.
```

## 연습문제: 별 4개, 표준 (type\_check\_defn)
%%%
tag := "Typechecking-lab390"
number := false
%%%

```coq (links := 10)
Fixpoint type_check (Gamma : context) (t : tm) : option ty :=
  match t with
  | tm_var x ⇒
      match Gamma x with
      | Some T ⇒ return T
      | None   ⇒ fail
      end
  | <{ \ x₁ : T₁, t₂ }> ⇒
      T₂ <- type_check (x₁ ⊢> T₁ ; Gamma) t₂ ;;
      return <{{T₁ → T₂}}>
  | <{ t₁ t₂ }> ⇒
      T₁ <- type_check Gamma t₁ ;;
      T₂ <- type_check Gamma t₂ ;;
      match T₁ with
      | <{{T₁₁ → T₁₂}}> ⇒
          if eqb_ty T₁₁ T₂ then return T₁₂ else fail
      | _ ⇒ fail
      end
  | tm_const _ ⇒
      return <{{Nat}}>
  | <{ succ t₁ }> ⇒
      T₁ <- type_check Gamma t₁ ;;
      match T₁ with
      | <{{Nat}}> ⇒ return <{{Nat}}>
      | _ ⇒ fail
      end
  | <{ pred t₁ }> ⇒
      T₁ <- type_check Gamma t₁ ;;
      match T₁ with
      | <{{Nat}}> ⇒ return <{{Nat}}>
      | _ ⇒ fail
      end
  | <{ t₁ × t₂ }> ⇒
      T₁ <- type_check Gamma t₁ ;;
      T₂ <- type_check Gamma t₂ ;;
      match T₁, T₂ with
      | <{{Nat}}>, <{{Nat}}> ⇒ return <{{Nat}}>
      | _,_        ⇒ fail
      end
  | <{ if₀ guard then t else f }> ⇒
      Tguard <- type_check Gamma guard ;;
      T₁ <- type_check Gamma t ;;
      T₂ <- type_check Gamma f ;;
      match Tguard with
      | <{{Nat}}> ⇒ if eqb_ty T₁ T₂ then return T₁ else fail
      | _ ⇒ fail
      end

  (* 다음 경우들을 완성하세요. *)
  
  (* 합 *)
  (* 여기를 채우세요 *)
  (* 리스트 (tm_lcase는 이미 주어져 있습니다) *)
  (* 여기를 채우세요 *)
  | <{ case t₀ of | nil ⇒ t₁ | x₂₁ :: x₂₂ ⇒ t₂ }> ⇒
      T₀ <- type_check Gamma t₀ ;;
      match T₀ with
      | <{{List T}}> ⇒
          T₁ <- type_check Gamma t₁ ;;
          T₂ <- type_check (x₂₁ ⊢> T ; x₂₂ ⊢> <{{List T}}> ; Gamma) t₂ ;;
          if eqb_ty T₁ T₂ then return T₁ else fail
      | _ ⇒ fail
      end
  (* 유닛 *)
  (* 여기를 채우세요 *)
  (* 쌍 *)
  (* 여기를 채우세요 *)
  (* let *)
  (* 여기를 채우세요 *)
  (* fix *)
  (* 여기를 채우세요 *)
  | _ ⇒ None  (* ... 그리고 연습문제를 완성하면 이 줄을 지우세요. *)
  end.
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_type_check_defn : option (nat×string) := None.
☐
```

재미 삼아, 이번에는 다음 "메가 택틱"들을 써서 위에서보다 자동화를 조금 더 활용해 건전성 증명을 해 보겠습니다.

```coq (links := 11)
Ltac invert_typecheck Gamma t T :=
  remember (type_check Gamma t) as TO;
  destruct TO as [T|];
  try solve_by_invert; try (inversion H₀; eauto); try (subst; eauto).

Ltac analyze T T₁ T₂ :=
  destruct T as [T₁ T₂| |T₁ T₂|T₁| |T₁ T₂]; try solve_by_invert.

Ltac fully_invert_typecheck Gamma t T T₁ T₂ :=
  let TX := fresh T in
  remember (type_check Gamma t) as TO;
  destruct TO as [TX|]; try solve_by_invert;
  destruct TX as [T₁ T₂| |T₁ T₂|T₁| |T₁ T₂];
  try solve_by_invert; try (inversion H₀; eauto); try (subst; eauto).

Ltac case_equality S T :=
  destruct (eqb_ty S T) eqn: Heqb;
  inversion H₀; apply eqb_ty__eq in Heqb; subst; subst; eauto.
```

## 연습문제: 별 2개, 표준 (ext\_type\_checking\_sound)
%%%
tag := "Typechecking-lab391"
number := false
%%%

```coq (links := 12)
Theorem type_checking_sound : ∀ Gamma t T,
  type_check Gamma t = Some T →
  has_type Gamma t T.
Proof with eauto.
  intros Gamma t. generalize dependent Gamma.
  induction t; intros Gamma T Htc; inversion Htc.
  - (* var *) rename s into x. destruct (Gamma x) eqn:H.
    rename t into T'. inversion H₀. subst. eauto. solve_by_invert.
  - (* app *)
    invert_typecheck Gamma t₁ T₁.
    invert_typecheck Gamma t₂ T₂.
    analyze T₁ T₁₁ T₁₂.
    case_equality T₁₁ T₂.
  - (* abs *)
    rename s into x, t into T₁.
    remember (x ⊢> T₁ ; Gamma) as Gamma'.
    invert_typecheck Gamma' t₀ T₀.
  - (* const *) eauto.
  - (* scc *)
    rename t into t₁.
    fully_invert_typecheck Gamma t₁ T₁ T₁₁ T₁₂.
  - (* prd *)
    rename t into t₁.
    fully_invert_typecheck Gamma t₁ T₁ T₁₁ T₁₂.
  - (* mlt *)
    invert_typecheck Gamma t₁ T₁.
    invert_typecheck Gamma t₂ T₂.
    analyze T₁ T₁₁ T₁₂; analyze T₂ T₂₁ T₂₂.
    inversion H₀. subst. eauto.
  - (* test0 *)
    invert_typecheck Gamma t₁ T₁.
    invert_typecheck Gamma t₂ T₂.
    invert_typecheck Gamma t₃ T₃.
    destruct T₁; try solve_by_invert.
    case_equality T₂ T₃.
  (* 다음 경우들을 완성하세요. *)
  (* 합 *)
  (* 여기를 채우세요 *)
  (* 리스트 (tm_lcase는 이미 주어져 있습니다) *)
  (* 여기를 채우세요 *)
  - (* tlcase *)
    rename s into x₃₁, s₀ into x₃₂.
    fully_invert_typecheck Gamma t₁ T₁ T₁₁ T₁₂.
    invert_typecheck Gamma t₂ T₂.
    remember (x₃₁ ⊢> T₁₁ ; x₃₂ ⊢> <{{List T₁₁}}> ; Gamma) as Gamma'2.
    invert_typecheck Gamma'2 t₃ T₃.
    case_equality T₂ T₃.
  (* 유닛 *)
  (* 여기를 채우세요 *)
  (* 쌍 *)
  (* 여기를 채우세요 *)
  (* let *)
  (* 여기를 채우세요 *)
  (* fix *)
  (* 여기를 채우세요 *)
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 표준 (ext\_type\_checking\_complete)
%%%
tag := "Typechecking-lab392"
number := false
%%%

```coq (links := 13)
Theorem type_checking_complete : ∀ Gamma t T,
  has_type Gamma t T →
  type_check Gamma t = Some T.
Proof.
  intros Gamma t T Hty.
  induction Hty; simpl;
    try (rewrite IHHty);
    try (rewrite IHHty1);
    try (rewrite IHHty2);
    try (rewrite IHHty3);
    try (rewrite (eqb_ty_refl T₀));
    try (rewrite (eqb_ty_refl T₁));
    try (rewrite (eqb_ty_refl T₂));
    try (rewrite (eqb_ty_refl T₃));
    eauto.
    - destruct (Gamma _); [assumption| solve_by_invert].
  (* 참조 해답에서는 위의 증명 스크립트면 충분합니다. *)
  (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 14)
End TypecheckerExtensions.
```

위에서 우리는 타입 검사 함수를 작성하고 그것이 타이핑 관계에 대해 건전하고 완전함을 증명하는 방법을 보였습니다. 연산 의미론에 대해서도 같은 일을 해 보세요. 즉, `tm` `→` `option` `tm` 타입의 _함수_ `stepf`를 작성하고, 그것이 {ref "MoreStlc"}[MoreStlc] 장의 `step`에 대해 건전하고 완전함을 증명하세요.

```coq (links := 15)
Module StepFunction.
Import MoreStlc.
Import STLCExtended.
```

## 연습문제: 별 2개, 표준, 선택 (valuef\_defn)
%%%
tag := "Typechecking-lab393"
number := false
%%%

```coq (links := 16)
(* 먼저 value도 함수로 다시 정의해야 합니다. *)
Fixpoint valuef (t : tm) : bool :=
  match t with
  | tm_var _ ⇒ false
  | <{ \ x : T, _ }> ⇒ true
  | <{ _ _ }> ⇒ false
  | tm_const _ ⇒ true
  | <{ succ _ }> | <{ pred _ }> | <{ _ × _ }> | <{ if₀ _ then _ else _ }> ⇒ false
  (* 다음 경우들을 완성하세요 *)
  (* 합 *)
  (* 여기를 채우세요 *)
  | _ ⇒ false  (* ... 그리고 연습문제를 완성하면 이 줄을 지우세요. *)
  end.
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_valuef_defn : option (nat×string) := None.
☐
```

```coq (links := 17)
(* 몇 가지 불리언 성질을 간결하게 검사하기 위한 작은 도우미 함수
   (여기서는 valuef로 어떤 항이 값인지를 검사합니다). *)
Definition assert (b : bool) (a : option tm) : option tm :=
  if b then a else None.
```

## 연습문제: 별 3개, 표준, 선택 (stepf\_defn)
%%%
tag := "Typechecking-lab394"
number := false
%%%

```coq (links := 18)
(* Rocq 함수로 나타낸 연산 의미론. *)
Fixpoint stepf (t : tm) : option tm :=
  match t with
  (* 순수 STLC *)
  | tm_var x ⇒ None (* step은 닫힌 항에 대해서만 정의합니다 *)
  | <{ \x₁:T₁, t₂ }> ⇒ None (* 추상화는 값입니다 *)
  | <{ t₁ t₂ }> ⇒
    match stepf t₁, stepf t₂, t₁ with
    | Some t₁', _, _ ⇒ Some <{ t₁' t₂ }>
    (* 그렇지 않으면 t1은 정규형입니다 *)
    | None, Some t₂', _ ⇒ assert (valuef t₁) (Some <{ t₁ t₂' }>)
    (* 그렇지 않으면 t1, t2는 정규형입니다 *)
    | None, None, <{ \x:T, t₁₁ }> ⇒
      assert (valuef t₂) (Some <{ [x:=t₂]t₁₁ }>)
    | _, _, _ ⇒ None
    end
  (* 수 *)
  | tm_const _ ⇒ None (* 수 값 *)
  | <{ succ t₁ }> ⇒
    match stepf t₁, t₁ with
    | Some t₁', _ ⇒ Some <{ succ t₁' }>
    (* 그렇지 않으면 t1은 정규형입니다 *)
    | None, tm_const n ⇒ Some (tm_const (S n))
    | None, _ ⇒ None
    end
  | <{ pred t₁ }> ⇒
    match stepf t₁, t₁ with
    | Some t₁', _ ⇒ Some <{ pred t₁' }>
    (* 그렇지 않으면 t1은 정규형입니다 *)
    | None, tm_const n ⇒ Some (tm_const (n - 1))
    | _, _ ⇒ None
    end
  | <{ t₁ × t₂ }>  ⇒
    match stepf t₁, stepf t₂, t₁, t₂ with
    | Some t₁', _, _, _ ⇒ Some <{ t₁' × t₂ }>
    (* 그렇지 않으면 t1은 정규형입니다 *)
    | None, Some t₂', _, _ ⇒
      assert (valuef t₁) (Some <{ t₁ × t₂' }>)
    | None, None, tm_const n₁, tm_const n₂ ⇒ Some (tm_const (mult n₁ n₂))
    | _, _, _, _ ⇒ None
    end
  | <{ if₀ guard then t else f }> ⇒
    match stepf guard, guard with
    | Some guard', _ ⇒ Some <{ if₀ guard' then t else f }>
    (* 그렇지 않으면 guard는 정규형입니다 *)
    | None, tm_const 0 ⇒ Some t
    | None, tm_const (S _) ⇒ Some f
    | _, _ ⇒ None
    end
  (* 다음 경우들을 완성하세요. *)
  (* 합 *)
  (* 여기를 채우세요 *)
  (* 리스트 (tm_lcase는 이미 주어져 있습니다) *)
  (* 여기를 채우세요 *)
  | <{ case t₀ of | nil ⇒ t₁ | x₂₁ :: x₂₂ ⇒ t₂ }> ⇒
    match stepf t₀, t₀ with
    | Some t₀', _ ⇒ Some <{ case t₀' of | nil ⇒ t₁ | x₂₁ :: x₂₂ ⇒ t₂ }>
    (* 그렇지 않으면 t0는 정규형입니다 *)
    | None, <{ nil T }> ⇒ Some t₁
    | None, <{ vh :: vt }> ⇒
      assert (valuef vh) (assert (valuef vt)
        (Some <{ [x₂₂:=vt]([x₂₁:=vh]t₂) }> ))
    | None, _ ⇒ None
    end
  (* 유닛 *)
  (* 여기를 채우세요 *)
  (* 쌍 *)
  (* 여기를 채우세요 *)
  (* let *)
  (* 여기를 채우세요 *)
  (* fix *)
  (* 여기를 채우세요 *)
   | _ ⇒ None  (* ... 그리고 연습문제를 완성하면 이 줄을 지우세요. *)
  end.
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_stepf_defn : option (nat×string) := None.
☐
```

```coq
(* stepf가 step과 동치임을 증명하기 위해, 먼저
   중간 보조정리 몇 개부터 시작합니다. *)

(* valuef가 value에 대해 건전하고 완전함을 보입니다. *)
```

## 연습문제: 별 2개, 표준, 선택 (sound\_valuef)
%%%
tag := "Typechecking-lab395"
number := false
%%%

```coq (links := 19)
(* valuef는 value에 대해 건전합니다 *)
Lemma sound_valuef : ∀ t,
    valuef t = true → value t.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 표준, 선택 (complete\_valuef)
%%%
tag := "Typechecking-lab396"
number := false
%%%

```coq (links := 20)
(* valuef는 value에 대해 완전합니다.
   이 귀납법에 의한 증명은 단순화만으로 아주 쉽게 끝납니다. *)
Lemma complete_valuef : ∀ t,
    value t → valuef t = true.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 21)
(* stepf의 건전성:

   Theorem sound_stepf : forall t t',
       stepf t = Some t'  ->  t --> t'.

   t에 대한 귀납법으로 증명합니다. 각 경우의 처리는 다음의
   택틱 auto_stepf로 자동화합니다. *)

Tactic Notation "auto_stepf" ident(H) :=
  (* 1단계: 모든 경우에 가설
     H : stepf t = Some t' 의 좌변은 (어떤 u에 대해)
     match u with ... end 와 assert u (...) 의 어떤 조합으로 단순화됩니다.
     그러면 택틱 auto_stepf가 필요에 따라 u를 destruct합니다.
     이 단계를 할 수 있는 한 계속 반복합니다. *)
  repeat
    match type of H with
    | (match ?u with _ ⇒ _ end = _) ⇒
      let e := fresh "e" in
      destruct u eqn:e
    | (assert ?u _ = _) ⇒
      (* 이 경우 u는 항상 어떤 항 t0에 대해 valuef t0 꼴입니다.
         valuef t0 = true 이면 sound_valuef를 통해 곧바로
         value t0를 이끌어 냅니다. valuef t0 = false 이면
         그 등식은 None = Some t' 로 단순화되는데, 이는
         모순이므로 discriminate로 제거할 수 있습니다. *)
      let e := fresh "e" in
      destruct u eqn:e;
      simpl in H; (* assert true (...) 는 명시적으로
                     단순화해야 합니다. *)
      [apply sound_valuef in e | discriminate]
    end;
  (* 2단계: 이제 H : None = Some t' 또는
     Some (...) = Some t' 중 하나가 남으며, 나머지 증명은
     귀납 가설들을 간단히 조합하기만 하면 됩니다. *)
  (discriminate + (inversion H; subst; auto)).
```

## 연습문제: 별 2개, 표준, 선택 (sound\_stepf)
%%%
tag := "Typechecking-lab397"
number := false
%%%

```coq (links := 22)
(* stepf의 건전성. *)
Theorem sound_stepf : ∀ t t',
    stepf t = Some t'  →  t --> t'.
Proof.
  intros t.
  induction t; simpl; intros t' H;
    auto_stepf H.
 (* 참조 해답에서는 위의 증명 스크립트면 충분합니다. *)
 (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 표준, 선택 (value\_stepf\_nf)
%%%
tag := "Typechecking-lab398"
number := false
%%%

```coq (links := 23)
(* 이제 완전성을 위해서는 또 다른 보조정리가 유용합니다.
   모든 값은 stepf에 대해 정규형이라는 것입니다. *)
Lemma value_stepf_nf : ∀ t,
    value t → stepf t = None.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 표준, 선택 (complete\_stepf)
%%%
tag := "Typechecking-lab399"
number := false
%%%

```coq (links := 24)
(* stepf의 완전성. *)
Theorem complete_stepf : ∀ t t',
    t --> t'  →  stepf t = Some t'.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 25)
End StepFunction.
```

## 연습문제: 별 5개, 표준, 선택 (stlc\_impl)
%%%
tag := "Typechecking-lab400"
number := false
%%%

_Logical Foundations_의 [ImpParser](../lf/ImpParser/) 장에서 설명한 Imp 파서를 길잡이 삼아, 확장된 STLC 프로그램을 위한 파서를 만들어 보세요. 그리고 이것을 위 연습문제들의 타입 검사 함수 및 단계 함수와 결합해 이 언어를 위한 완전한 타입 검사기와 인터프리터를 만드세요.

```coq (links := 26)
Module StlcImpl.
Import StepFunction.

(* 여기를 채우세요 *)
End StlcImpl.
☐
```

```coq
(* 2026-08-24 09:57 *)
```

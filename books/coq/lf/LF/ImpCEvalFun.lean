import VersoManual
import SFVerso
import LF.ImpCEvalFun.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "ImpCEvalFun: Imp를 위한 평가 함수" =>
%%%
tag := "ImpCEvalFun"
file := "ImpCEvalFun"
number := false
%%%

{ref "Imp"}[Imp] 장에서는 Imp의 평가를 나타내는 함수를 순진하게 정의하려 하면 어떤 어려움에 부딪히는지 살펴보았습니다. 그때는 평가를 함수로 정의하는 대신 관계로 정의하는 쪽으로 방향을 바꾸어 문제를 해결했습니다. 선택 사항인 이 장에서는 함수로 정의하는 접근법을 제대로 동작하게 만드는 전략을 생각해 봅니다.

# 망가진 평가기
%%%
tag := "ImpCEvalFun-lab490"
file := "A-Broken-Evaluator"
number := false
%%%

```coq (links := 1)
Set Warnings "-notation-overridden,-notation-incompatible-prefix".
From Stdlib Require Import Lia.
From Stdlib Require Import Arith.
From Stdlib Require Import PeanoNat.
Import Nat.
From Stdlib Require Import EqNat.
From LF Require Import Imp Maps.
Local Open Scope com_scope.
```

다음은 명령에 대한 평가 함수를 처음 시도했던 것으로, `while`은 빠져 있습니다.

```coq (links := 2)
Fixpoint ceval_step1 (st : state) (c : com) : state :=
  match c with
    | <{ skip }> ⇒
        st
    | <{ l := a₁ }> ⇒
        (l !-> aeval st a₁ ; st)
    | <{ c₁ ; c₂ }> ⇒
        let st' := ceval_step1 st c₁ in
        ceval_step1 st' c₂
    | <{ if b then c₁ else c₂ end }> ⇒
        if (beval st b)
          then ceval_step1 st c₁
          else ceval_step1 st c₂
    | <{ while b₁ do c₁ end }> ⇒
        st  (* 엉터리 *)
  end.
```

{ref "Imp"}[Imp] 장에서 말했듯이, ML이나 Haskell 같은 전통적인 함수형 프로그래밍 언어라면 while 경우를 다음과 같이 작성할 수 있을 것입니다.

```
    | while b1 do c1 end =>
        if (beval st b1) then
          ceval_step1 st <{ c1; while b1 do c1 end }>
        else st
```

Rocq는 이런 정의를 받아들이지 않습니다(`Error:` `Cannot` `guess` `decreasing` `argument` `of` `fix`). 우리가 정의하려는 함수가 종료한다는 보장이 없기 때문입니다. 실제로 이렇게 바꾼 `ceval_step1` 함수를 `Imp.v`의 `loop` 프로그램에 적용하면 영원히 종료하지 않습니다. Rocq는 단순한 함수형 프로그래밍 언어가 아니라 일관된 논리이기도 하므로, 종료하지 않을 가능성이 있는 함수는 모두 거부해야 합니다. 다음은 Rocq가 종료하지 않는 재귀 함수를 허용한다면 무엇이 잘못되는지 보여 주는, (올바르지 않은!) Rocq 프로그램입니다.

```
     Fixpoint loop_false (n : nat) : False := loop_false n.
```

즉, `False` 같은 명제를 증명할 수 있게 되어 버리고(예를 들어 `loop_false` `0`이 `False`의 증명이 됩니다), 이는 Rocq의 논리적 일관성에 재앙이 될 것입니다.

따라서 모든 입력에 대해 종료하지는 않으므로, `ceval_step1`의 완전한 버전은 Rocq로 작성할 수 없습니다. 적어도 요령을 하나 더 쓰지 않는 한은 말입니다...

# 단계 인덱스 평가기
%%%
tag := "ImpCEvalFun-lab491"
file := "A-Step-Indexed-Evaluator"
number := false
%%%

우리에게 필요한 요령은 평가 함수에 얼마나 오래 실행할지를 알려 주는 매개변수를 _하나 더_ 넘기는 것입니다. 비형식적으로 말하면, 평가기의 연료 탱크에 일정량의 "연료(gas)"를 채워 출발시키고, 평가기가 보통의 방식으로 종료하거나 _아니면_ 연료가 바닥날 때까지 실행되도록 둡니다. 연료가 바닥나면 그 자리에서 그냥 평가를 멈추고 최종 결과는 빈 메모리라고 말합니다. (평가기가 연료를 다 쓴 시점의 현재 상태를 결과라고 해도 됩니다. 어느 쪽이든 결과는 틀린 것이 될 테니 별 상관은 없습니다!)

```coq (links := 3)
Fixpoint ceval_step2 (st : state) (c : com) (i : nat) : state :=
  match i with
  | O ⇒ empty_st
  | S i' ⇒
    match c with
      | <{ skip }> ⇒
          st
      | <{ l := a₁ }> ⇒
          (l !-> aeval st a₁ ; st)
      | <{ c₁ ; c₂ }> ⇒
          let st' := ceval_step2 st c₁ i' in
          ceval_step2 st' c₂ i'
      | <{ if b then c₁ else c₂ end }> ⇒
          if (beval st b)
            then ceval_step2 st c₁ i'
            else ceval_step2 st c₂ i'
      | <{ while b₁ do c₁ end }> ⇒
          if (beval st b₁)
          then let st' := ceval_step2 st c₁ i' in
               ceval_step2 st' c i'
          else st
    end
  end.
```

_참고_: 여기서 인덱스 `i`가 "평가 단계의 수"를 세고 있다고 생각하기 쉽습니다. 하지만 자세히 들여다보면 그렇지 않다는 것을 알 수 있습니다. 예를 들어 순차 실행 규칙에서는 같은 `i`가 두 재귀 호출 모두에 전달됩니다. `i`가 정확히 어떻게 다루어지는지 이해하는 것은 아래 연습문제로 주어진 `ceval__ceval_step`의 증명에서 중요해질 것입니다.

이 평가기에서 그다지 좋지 않은 점 하나는, 결과만 보고서는 프로그램이 정상적으로 종료해서 멈춘 것인지 연료가 떨어져서 멈춘 것인지 알 수 없다는 것입니다. 다음 버전은 그냥 `state`가 아니라 `option` `state`를 반환하여 정상 종료와 비정상 종료를 구별할 수 있게 합니다.

```coq (links := 4)
Fixpoint ceval_step3 (st : state) (c : com) (i : nat)
                    : option state :=
  match i with
  | O ⇒ None
  | S i' ⇒
    match c with
      | <{ skip }> ⇒
          Some st
      | <{ l := a₁ }> ⇒
          Some (l !-> aeval st a₁ ; st)
      | <{ c₁ ; c₂ }> ⇒
          match (ceval_step3 st c₁ i') with
          | Some st' ⇒ ceval_step3 st' c₂ i'
          | None ⇒ None
          end
      | <{ if b then c₁ else c₂ end }> ⇒
          if (beval st b)
            then ceval_step3 st c₁ i'
            else ceval_step3 st c₂ i'
      | <{ while b₁ do c₁ end }> ⇒
          if (beval st b₁)
          then match (ceval_step3 st c₁ i') with
               | Some st' ⇒ ceval_step3 st' c i'
               | None ⇒ None
               end
          else Some st
    end
  end.
```

옵션 상태에 대해 거듭 매칭하는 데 드는 번거로운 연결 코드를 감추는 보조 표기법을 조금 도입하면, 이 버전의 가독성을 높일 수 있습니다.

```coq (links := 5)
Notation "'LETOPT' x <== e₁ 'IN' e₂"
   := (match e₁ with
         | Some x ⇒ e₂
         | None ⇒ None
       end)
   (right associativity, at level 60).

Fixpoint ceval_step (st : state) (c : com) (i : nat)
                    : option state :=
  match i with
  | O ⇒ None
  | S i' ⇒
    match c with
      | <{ skip }> ⇒
          Some st
      | <{ l := a₁ }> ⇒
          Some (l !-> aeval st a₁ ; st)
      | <{ c₁ ; c₂ }> ⇒
          LETOPT st' <== ceval_step st c₁ i' IN
          ceval_step st' c₂ i'
      | <{ if b then c₁ else c₂ end }> ⇒
          if (beval st b)
            then ceval_step st c₁ i'
            else ceval_step st c₂ i'
      | <{ while b₁ do c₁ end }> ⇒
          if (beval st b₁)
          then LETOPT st' <== ceval_step st c₁ i' IN
               ceval_step st' c i'
          else Some st
    end
  end.

Definition test_ceval (st:state) (c:com) :=
  match ceval_step st c 500 with
  | None    ⇒ None
  | Some st ⇒ Some (st X, st Y, st Z)
  end.

Example example_test_ceval :
     test_ceval empty_st

     <{ X := 2;
        if (X ≤ 1)
        then Y := 3
        else Z := 4
        end }>

     = Some (2, 0, 4).
Proof. reflexivity. Qed.
```

## 연습문제: 별 1개, 표준, 선택 (pup\_to\_n)
%%%
tag := "ImpCEvalFun-lab492"
number := false
%%%

`1`부터 `X`까지(양 끝 포함, 즉 `1` `+` `2` `+` `...` `+` `X`)의 수를 더한 합을 변수 `Y`에 담는 Imp 프로그램을 작성하세요. 여러분의 답이 이어지는 테스트를 통과하는지 확인하세요.

```coq (links := 6)
Definition pup_to_n : com
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Example pup_to_n_1 :
  test_ceval (X !-> 5) pup_to_n
  = Some (0, 15, 0).
(* 여기를 채우세요 *) Admitted.
(*
Proof. reflexivity. Qed.
*)
☐
```

## 연습문제: 별 2개, 표준, 선택 (peven)
%%%
tag := "ImpCEvalFun-lab493"
number := false
%%%

`X`가 짝수이면 `Z`를 `0`으로, 그렇지 않으면 `Z`를 `1`로 설정하는 `Imp` 프로그램을 작성하세요. `test_ceval`을 사용해 프로그램을 테스트하세요.

```coq
(* 여기를 채우세요 *)
☐
```

# 관계 평가 대 단계 인덱스 평가
%%%
tag := "ImpCEvalFun-lab494"
file := "Relational-vs-Step-Indexed-Evaluation"
number := false
%%%

산술식과 불리언 식에서 그랬듯이, 평가에 대한 두 가지 정의가 결국에는 같은 것이 되기를 기대합니다. 이 절에서는 실제로 그렇다는 것을 보입니다.

```coq (links := 7)
Theorem ceval_step__ceval: ∀ c st st',
      (∃ i, ceval_step st c i = Some st') →
      st =[ c ]=> st'.
Proof.
  intros c st st' H.
  inversion H as [i E].
  clear H.
  generalize dependent st'.
  generalize dependent st.
  generalize dependent c.
  induction i as [| i' ].

  - (* i = 0 — 모순인 경우 *)
    intros c st st' H. discriminate H.

  - (* i = S i' *)
    intros c st st' H.
    destruct c;
           simpl in H; inversion H; subst; clear H.
      + (* skip *) apply E_Skip.
      + (* := *) apply E_Asgn. reflexivity.

      + (* ; *)
        destruct (ceval_step st c₁ i') eqn:Heqr1.
        × (* r1의 평가가 정상적으로 종료하는 경우 *)
          apply E_Seq with s.
            apply IHi'. rewrite Heqr1. reflexivity.
            apply IHi'. assumption.
        × (* 그렇지 않은 경우 — 모순 *)
          discriminate H₁.

      + (* if *)
        destruct (beval st b) eqn:Heqr.
        × (* r = true *)
          apply E_IfTrue. rewrite Heqr. reflexivity.
          apply IHi'. assumption.
        × (* r = false *)
          apply E_IfFalse. rewrite Heqr. reflexivity.
          apply IHi'. assumption.

      + (* while *) destruct (beval st b) eqn :Heqr.
        × (* r = true *)
         destruct (ceval_step st c i') eqn:Heqr1.
         { (* r1 = Some s *)
           apply E_WhileTrue with s. rewrite Heqr.
           reflexivity.
           apply IHi'. rewrite Heqr1. reflexivity.
           apply IHi'. assumption. }
         { (* r1 = None *) discriminate H₁. }
        × (* r = false *)
          injection H₁ as H₂. rewrite <- H₂.
          apply E_WhileFalse. apply Heqr. Qed.
```

## 연습문제: 별 4개, 고급 (ceval\_step\_\_ceval\_inf)
%%%
tag := "ImpCEvalFun-lab495"
number := false
%%%

늘 쓰던 틀을 따라 `ceval_step__ceval`의 비형식적 증명을 작성하세요. (귀납적으로 정의된 값에 대한 경우 분석의 틀은 귀납법의 틀과 같아 보여야 하며, 다만 귀납 가설이 없다는 점만 다릅니다.) 형식적 증명의 단계를 그대로 옮겨 적지 말고, 사람이 읽었을 때 핵심 아이디어가 전달되도록 증명을 쓰세요.

```coq (links := 8)
(* 여기를 채우세요 *)

(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_ceval_step__ceval_inf : option (nat×string) := None.
☐
```

```coq (links := 9)
Theorem ceval_step_more: ∀ i₁ i₂ st st' c,
  i₁ ≤ i₂ →
  ceval_step st c i₁ = Some st' →
  ceval_step st c i₂ = Some st'.
Proof.
induction i₁ as [|i₁']; intros i₂ st st' c Hle Hceval.
  - (* i₁ = 0 *)
    simpl in Hceval. discriminate Hceval.
  - (* i₁ = S i₁' *)
    destruct i₂ as [|i₂']. inversion Hle.
    assert (Hle': i₁' ≤ i₂') by lia.
    destruct c.
    + (* skip *)
      simpl in Hceval. inversion Hceval.
      reflexivity.
    + (* := *)
      simpl in Hceval. inversion Hceval.
      reflexivity.
    + (* ; *)
      simpl in Hceval. simpl.
      destruct (ceval_step st c₁ i₁') eqn:Heqst1'o.
      × (* st1'o = Some *)
        apply (IHi1' i₂') in Heqst1'o; try assumption.
        rewrite Heqst1'o.
        apply (IHi1' i₂') in Hceval; try assumption.
      × (* st1'o = None *)
        discriminate Hceval.

    + (* if *)
      simpl in Hceval. simpl.
      destruct (beval st b); apply (IHi1' i₂') in Hceval;
        assumption.

    + (* while *)
      simpl in Hceval. simpl.
      destruct (beval st b); try assumption.
      destruct (ceval_step st c i₁') eqn: Heqst1'o.
      × (* st1'o = Some *)
        apply (IHi1' i₂') in Heqst1'o; try assumption.
        rewrite → Heqst1'o.
        apply (IHi1' i₂') in Hceval; try assumption.
      × (* i1'o = None *)
        discriminate Hceval. Qed.
```

## 연습문제: 별 3개, 표준, 특히 유용 (ceval\_\_ceval\_step)
%%%
tag := "ImpCEvalFun-lab496"
number := false
%%%

다음 증명을 완성하세요. 몇 군데에서 `ceval_step_more`가 필요하고, `≤`, `plus`에 관한 기본적인 사실도 몇 가지 필요할 것입니다.

```coq (links := 10)
Theorem ceval__ceval_step: ∀ c st st',
      st =[ c ]=> st' →
      ∃ i, ceval_step st c i = Some st'.
Proof.
  intros c st st' Hce.
  induction Hce.
  (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 11)
Theorem ceval_and_ceval_step_coincide: ∀ c st st',
      st =[ c ]=> st'
  ↔ ∃ i, ceval_step st c i = Some st'.
Proof.
  intros c st st'.
  split. apply ceval__ceval_step. apply ceval_step__ceval.
Qed.
```

# 평가의 결정성 다시 보기
%%%
tag := "ImpCEvalFun-lab497"
file := "Determinism-of-Evaluation-Again"
number := false
%%%

평가의 관계 정의와 단계 인덱스 정의가 같다는 사실을 이용하면, 평가 _관계_가 결정적이라는 것을 더 깔끔하게 증명할 수 있습니다.

```coq (links := 12)
Theorem ceval_deterministic' : ∀ c st st₁ st₂,
     st =[ c ]=> st₁ →
     st =[ c ]=> st₂ →
     st₁ = st₂.
Proof.
  intros c st st₁ st₂ He₁ He₂.
  apply ceval__ceval_step in He₁.
  apply ceval__ceval_step in He₂.
  inversion He₁ as [i₁ E₁].
  inversion He₂ as [i₂ E₂].
  apply ceval_step_more with (i₂ := i₁ + i₂) in E₁.
  apply ceval_step_more with (i₂ := i₁ + i₂) in E₂.
  rewrite E₁ in E₂. inversion E₂. reflexivity.
  lia. lia. Qed.

(* 2026-08-24 09:55 *)
```

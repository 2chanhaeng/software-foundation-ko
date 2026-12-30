// ImpCEvalFun: Imp를 위한 평가 함수: 이 판의 몫. 본문은 /common/lf/impcevalfun.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/lf/impcevalfun.typ": impcevalfun
#show: chapter
#let linked = link-table(read("impcevalfun.links.tsv"))

#let ids = (
  "ImpCEvalFun": <lf-ImpCEvalFun>,
  "망가진 평가기": <lf-ImpCEvalFun-lab490>,
  "단계 인덱스 평가기": <lf-ImpCEvalFun-lab491>,
  "관계 평가 대 단계 인덱스 평가": <lf-ImpCEvalFun-lab494>,
  "평가의 결정성 다시 보기": <lf-ImpCEvalFun-lab497>,
)

#let parts = (
  // ImpCEvalFun
  "ImpCEvalFun 1": [
#link(<lf-Imp>)[Imp] 장에서는 Imp의 평가를 나타내는 함수를 순진하게 정의하려 하면 어떤 어려움에 부딪히는지 살펴보았습니다. 그때는 평가를 함수로 정의하는 대신 관계로 정의하는 쪽으로 방향을 바꾸어 문제를 해결했습니다. 선택 사항인 이 장에서는 함수로 정의하는 접근법을 제대로 동작하게 만드는 전략을 생각해 봅니다.
],
  // 망가진 평가기
  "망가진 평가기 1": linked(1)[```coq
Set Warnings "-notation-overridden,-notation-incompatible-prefix".
From Stdlib Require Import Lia.
From Stdlib Require Import Arith.
From Stdlib Require Import PeanoNat.
Import Nat.
From Stdlib Require Import EqNat.
From LF Require Import Imp Maps.
Local Open Scope com_scope.
```],
  "ceval_step1": linked(2)[```coq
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
```],
  "망가진 평가기 2": [
#link(<lf-Imp>)[Imp] 장에서 말했듯이, ML이나 Haskell 같은 전통적인 함수형 프로그래밍 언어라면 while 경우를 다음과 같이 작성할 수 있을 것입니다.
],
  "망가진 평가기 3": ```
    | while b1 do c1 end =>
        if (beval st b1) then
          ceval_step1 st <{ c1; while b1 do c1 end }>
        else st
```,
  "망가진 평가기 4": [
Rocq는 이런 정의를 받아들이지 않습니다(`Error:` `Cannot` `guess` `decreasing` `argument` `of` `fix`). 우리가 정의하려는 함수가 종료한다는 보장이 없기 때문입니다. 실제로 이렇게 바꾼 `ceval_step1` 함수를 `Imp.v`의 `loop` 프로그램에 적용하면 영원히 종료하지 않습니다. Rocq는 단순한 함수형 프로그래밍 언어가 아니라 일관된 논리이기도 하므로, 종료하지 않을 가능성이 있는 함수는 모두 거부해야 합니다. 다음은 Rocq가 종료하지 않는 재귀 함수를 허용한다면 무엇이 잘못되는지 보여 주는, (올바르지 않은!) Rocq 프로그램입니다.
],
  "망가진 평가기 5": ```
     Fixpoint loop_false (n : nat) : False := loop_false n.
```,
  // 단계 인덱스 평가기
  "ceval_step2": linked(3)[```coq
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
```],
  "ceval_step3": linked(4)[```coq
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
```],
  "단계 인덱스 평가기 1": [
옵션 상태에 대해 거듭 매칭하는 데 드는 번거로운 연결 코드를 감추는 보조 표기법을 조금 도입하면, 이 버전의 가독성을 높일 수 있습니다.
],
  "ceval_step": linked(5)[```coq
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
```],
  "연습문제 pup_to_n": body => [
=== 연습문제: 별 1개, 표준, 선택 (pup\_to\_n) <lf-ImpCEvalFun-lab492>

#body
],
  "pup_to_n": linked(6)[```coq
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
```],
  "연습문제 peven": body => [
=== 연습문제: 별 2개, 표준, 선택 (peven) <lf-ImpCEvalFun-lab493>

#body
],
  "단계 인덱스 평가기 2": ```coq
(* 여기를 채우세요 *)
☐
```,
  // 관계 평가 대 단계 인덱스 평가
  "ceval_step__ceval": linked(7)[```coq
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
```],
  "연습문제 ceval_step__ceval_inf": body => [
=== 연습문제: 별 4개, 고급 (ceval\_step\_\_ceval\_inf) <lf-ImpCEvalFun-lab495>

#body
],
  "manual_grade_for_ceval_step__ceval_inf": linked(8)[```coq
(* 여기를 채우세요 *)

(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_ceval_step__ceval_inf : option (nat×string) := None.
☐
```],
  "ceval_step_more": linked(9)[```coq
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
```],
  "연습문제 ceval__ceval_step": body => [
=== 연습문제: 별 3개, 표준, 특히 유용 (ceval\_\_ceval\_step) <lf-ImpCEvalFun-lab496>

#body
],
  "ceval__ceval_step": linked(10)[```coq
Theorem ceval__ceval_step: ∀ c st st',
      st =[ c ]=> st' →
      ∃ i, ceval_step st c i = Some st'.
Proof.
  intros c st st' Hce.
  induction Hce.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "ceval_and_ceval_step_coincide": linked(11)[```coq
Theorem ceval_and_ceval_step_coincide: ∀ c st st',
      st =[ c ]=> st'
  ↔ ∃ i, ceval_step st c i = Some st'.
Proof.
  intros c st st'.
  split. apply ceval__ceval_step. apply ceval_step__ceval.
Qed.
```],
  // 평가의 결정성 다시 보기
  "ceval_deterministic'": linked(12)[```coq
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
```],
)

#impcevalfun(..side(ids, parts))

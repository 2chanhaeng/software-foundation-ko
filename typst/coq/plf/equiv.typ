// Equiv: 프로그램 동치: 이 판의 몫. 본문은 /common/plf/equiv.typ에 있고, 이 파일은 이 판의 레이블(ids),
// 이 판만의 블록(parts)을 줍니다 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/plf/equiv.typ": equiv
#show: chapter
#let linked = link-table(read("equiv.links.tsv"))

#let ids = (
  "Equiv": <plf-Equiv>,
  "행동 동치": <plf-Equiv-lab12>,
  "정의": <plf-Equiv-lab13>,
  "간단한 예": <plf-Equiv-lab14>,
  "행동 동치의 성질": <plf-Equiv-lab24>,
  "동치 관계로서의 행동 동치": <plf-Equiv-lab25>,
  "합동으로서의 행동 동치": <plf-Equiv-lab26>,
  "프로그램 변환": <plf-Equiv-lab30>,
  "상수 접기 변환": <plf-Equiv-lab31>,
  "상수 접기의 건전성": <plf-Equiv-lab32>,
  "(0 + n) 제거의 건전성 다시 보기": <plf-Equiv-lab35>,
  "동치가 아님을 증명하기": <plf-Equiv-lab37>,
  "확장 연습문제: 비결정적 Imp": <plf-Equiv-lab40>,
  "추가 연습문제": <plf-Equiv-lab48>,
)

#let parts = (
  // Equiv
  "Equiv 1": [
#linked(1)[```coq
Set Warnings "-notation-overridden".
From PLF Require Import Maps.
From Stdlib Require Import Bool.
From Stdlib Require Import Arith.
From Stdlib Require Import Init.Nat.
From Stdlib Require Import PeanoNat. Import Nat.
From Stdlib Require Import EqNat.
From Stdlib Require Import Lia.
From Stdlib Require Import List. Import ListNotations.
From Stdlib Require Import FunctionalExtensionality.
From PLF Require Export Imp.
```]

== 시작하기 전에: <plf-Equiv-lab10>

- 이 권을 위한 새 디렉터리를 만드세요. 이 권의 파일과 _Logical Foundations_의 파일을 같은 디렉터리에 섞어 두지 마세요. 그 결과는 여러분을 기쁘게 하지 않을 것입니다.

  빈 디렉터리에서 시작해 아래 나열한 파일들(그리고 진행하면서 필요한 다른 파일들)을 채워 넣어도 되고, PLF zip 파일 전체를 내려받아 압축을 풀어도 됩니다.

- 새 디렉터리에는 적어도 다음 파일들이 있어야 합니다.

  - `Imp.v` (LF의 것이 아니라 PLF 배포판의 것인지 꼭 확인하세요. 둘은 조금 다릅니다)

  - `Maps.v` (마찬가지)

  - `Equiv.v` (이 파일)

  - 다음 줄이 들어 있는 `_CoqProject`:

    ```coq
    -Q . PLF
    ```

- 다음과 같은 오류가 보인다면…

  ```coq
  Compiled library PLF.Maps (in file .../plf/Maps.vo)
  makes inconsistent assumptions over library Rocq.Init.Logic
  ```

  … 위 단계 중 어딘가가 잘못되었다는 뜻일 수 있습니다. "`make` `clean`"을 실행하면(또는 `.v` 파일과 `_CoqProject` 파일을 제외한 모든 것을 직접 지우면) 도움이 될 수 있습니다.

- VSCoq 확장을 설치한 VSCode를 사용한다면, VSCode에서 새 창을 열고 `Open` `Folder` `>` `plf`를 클릭한 다음 `make`를 실행하면 됩니다. "Cannot find a physical path\..." 같은 오류가 난다면, plf를 직접 열지 않았기 때문일 수 있습니다(예를 들어 lf와 plf를 모두 담은 폴더를 열었다든가).

== 연습문제를 풀 때의 조언: <plf-Equiv-lab11>
],
  // 행동 동치
  "행동 동치 1": [
앞 장에서 우리는 아주 단순한 프로그램 변환인 `optimize_0plus` 함수의 정확성을 살펴보았습니다. 그때 다룬 프로그래밍 언어는 변수가 없는 첫 번째 버전의 산술식 언어였기 때문에, 그 설정에서는 프로그램 변환이 정확하다는 것이 무슨 뜻인지 정의하기가 아주 쉬웠습니다. 변환은 언제나 원래 프로그램과 같은 수로 평가되는 프로그램을 내놓아야 합니다.

완전한 Imp 언어, 특히 대입이 있는 언어에 대해 프로그램 변환의 정확성을 이야기하려면, 가변 상태의 역할을 고려해 더 정교한 정확성 개념을 세워야 합니다. 이를 _행동 동치_(behavioral equivalence)라고 부르겠습니다.

예를 들어,
],
  // 정의
  "aequiv": linked(2)[```coq
Definition aequiv (a₁ a₂ : aexp) : Prop :=
  ∀ (st : state),
    aeval st a₁ = aeval st a₂.

Definition bequiv (b₁ b₂ : bexp) : Prop :=
  ∀ (st : state),
    beval st b₁ = beval st b₂.
```],
  "aequiv_example": linked(3)[```coq
Theorem aequiv_example:
  aequiv
    <{ X - X }>
    <{ 0 }>.
Proof.
  intros st. simpl. lia.
Qed.

Theorem bequiv_example:
  bequiv
    <{ X - X = 0 }>
    <{ true }>.
Proof.
  intros st. unfold beval.
  rewrite aequiv_example. reflexivity.
Qed.
```],
  "cequiv": [
대신 필요한 것은 이것입니다. 두 명령은, 어떤 시작 상태가 주어지든 (1) 둘 다 발산하거나 (2) 둘 다 같은 최종 상태에서 종료하면 행동 동치입니다. 이를 간결하게 표현하면 "첫 번째 명령이 어떤 상태에서 종료하면 두 번째 명령도 그 상태에서 종료하고, 그 역도 마찬가지다"가 됩니다.

#linked(4)[```coq
Definition cequiv (c₁ c₂ : com) : Prop :=
  ∀ (st st' : state),
    (st =[ c₁ ]=> st') ↔ (st =[ c₂ ]=> st').
```]
],
  // 간단한 예
  "간단한 예 1": none,
  "skip_left": [
#linked(5)[```coq
Theorem skip_left : ∀ c,
  cequiv
    <{ skip; c }>
    c.
Proof.
  (* 수업 시간에 풀이함 *)
  intros c st st'.
  split; intros H.
  - (* -> *)
    inversion H. subst.
    inversion H₂. subst.
    assumption.
  - (* <- *)
    apply E_Seq with st.
    + apply E_Skip.
    + assumption.
Qed.
```]

==== 연습문제: 별 2개, 표준 (skip\_right) <plf-Equiv-lab15>

명령 _뒤에_ `skip`을 덧붙여도 동치인 프로그램이 됨을 증명하세요.

#linked(6)[```coq
Theorem skip_right : ∀ c,
  cequiv
    <{ c; skip }>
    c.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]
],
  "if_true_simple": [
#linked(7)[```coq
Theorem if_true_simple : ∀ c₁ c₂,
  cequiv
    <{ if true then c₁ else c₂ end }>
    c₁.
Proof.
  intros c₁ c₂.
  split; intros H.
  - (* -> *)
    inversion H; subst.
    + assumption.
    + discriminate.
  - (* <- *)
    apply E_IfTrue.
    + reflexivity.
    + assumption. Qed.
```]

물론 조건이 문자 그대로 `true`인 조건문을 쓰는 프로그래머는 없을 것입니다. (적어도 사람 프로그래머는 말이죠. 컴파일러나 매크로 전처리기는 내부적으로 늘 이런 일을 합니다!) 하지만 조건이 true와 _동치인_ 조건문은 쓸 수도 있습니다.

_정리_: `b`가 `true`와 동치이면, `if` `b` `then` `c₁` `else` `c₂` `end`는 `c₁`과 동치입니다.

_증명_:
],
  "간단한 예 2": [
`b`가 `true`와 동치, 즉 모든 `st`에 대해 `beval` `st` `b` `=` `beval` `st` `<{true}>` 임을 떠올려 봅시다. `beval` `st` `<{true}>` `=` `true`이므로, 특히 `beval` `st` `b` `=` `true`라는 뜻입니다. 그런데 `E_IfFalse`는 `beval` `st` `b` `=` `false`를 요구하므로 이는 모순입니다. 따라서 마지막 규칙은 `E_IfFalse`였을 수 없습니다.
],
  "간단한 예 3": [
`b`가 `true`와 동치이므로 `beval` `st` `b` = `beval` `st` `<{true}>` = `true`임을 압니다. 이를 `st` `=[` `c₁` `]=>` `st'`라는 가정과 함께 쓰면 `E_IfTrue`를 적용해 `st` `=[` `if` `b` `then` `c₁` `else` `c₂` `end` `]=>` `st'`를 유도할 수 있습니다. ☐
],
  "if_true": [
#linked(8)[```coq
Theorem if_true: ∀ b c₁ c₂,
  bequiv b <{true}>  →
  cequiv
    <{ if b then c₁ else c₂ end }>
    c₁.
Proof.
  intros b c₁ c₂ Hb.
  split; intros H.
  - (* -> *)
    inversion H; subst.
    + (* b가 true로 평가되는 경우 *)
      assumption.
    + (* b가 false로 평가되는 경우 (모순) *)
      unfold bequiv in Hb. simpl in Hb.
      rewrite Hb in H₅.
      discriminate.
  - (* <- *)
    apply E_IfTrue; try assumption.
    unfold bequiv in Hb. simpl in Hb.
    apply Hb. Qed.
```]

==== 연습문제: 별 2개, 표준, 특히 유용 (if\_false) <plf-Equiv-lab16>

#linked(9)[```coq
Theorem if_false : ∀ b c₁ c₂,
  bequiv b <{false}> →
  cequiv
    <{ if b then c₁ else c₂ end }>
    c₂.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 3개, 표준 (swap\_if\_branches) <plf-Equiv-lab17>

`if`의 조건을 부정하면 두 갈래를 맞바꿀 수 있음을 보이세요.

#linked(10)[```coq
Theorem swap_if_branches : ∀ b c₁ c₂,
  cequiv
    <{ if b   then c₁ else c₂ end }>
    <{ if ¬ b then c₂ else c₁ end }>.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

`while` 루프에 대해서도 비슷한 정리 한 쌍을 제시할 수 있습니다. 루프 조건이 `false`와 동치인 루프는 `skip`과 동치이고, 루프 조건이 `true`와 동치인 루프는 `while` `true` `do` `skip` `end`(또는 종료하지 않는 다른 어떤 프로그램)와 동치입니다.

이 중 첫 번째 사실은 쉽습니다.

#linked(11)[```coq
Theorem while_false : ∀ b c,
  bequiv b <{false}> →
  cequiv
    <{ while b do c end }>
    <{ skip }>.
Proof.
  intros b c Hb. split; intros H.
  - (* -> *)
    inversion H; subst.
    + (* E_WhileFalse *)
      apply E_Skip.
    + (* E_WhileTrue *)
      rewrite Hb in H₂. discriminate.
  - (* <- *)
    inversion H. subst.
    apply E_WhileFalse.
    apply Hb. Qed.
```]

==== 연습문제: 별 2개, 고급, 선택 (while\_false\_informal) <plf-Equiv-lab18>

`while_false`의 비형식적 증명을 쓰세요.

`(* 여기를 채우세요 *)`

☐
],
  "간단한 예 4": [
1\. `beval` `st` `b` `=` `true`이고, 2. `st` `=[` `c` `]=>` `st₀`이면서 `st₀` `=[` `while` `b` `do` `c` `end` `]=>` `st'`인 어떤 `st₀`가 존재합니다. 3. 또한 `st₀` `=[` `while` `b` `do` `c` `end` `]=>` `st'`가 모순으로 이어진다는 귀납 가설이 주어져 있습니다.

2와 3에 의해 모순을 얻습니다. ☐
],
  "while_true_nonterm": [
#linked(12)[```coq
Lemma while_true_nonterm : ∀ b c st st',
  bequiv b <{true}> →
  ~( st =[ while b do c end ]=> st' ).
Proof.
  (* 수업 시간에 풀이함 *)
  intros b c st st' Hb.
  intros H.
  remember <{ while b do c end }> as cw eqn:Heqcw.
  induction H;
  (* 대부분의 규칙은 적용되지 않으므로 inversion으로 배제합니다: *)
  inversion Heqcw; subst; clear Heqcw.
  (* 흥미로운 경우는 while 루프에 대한 두 경우입니다: *)
  - (* E_WhileFalse *) (* 모순 — b는 언제나 true입니다! *)
    unfold bequiv in Hb.
    (* rewrite는 st에 대한 양화사를 인스턴스화할 수 있습니다 *)
    rewrite Hb in H. discriminate.
  - (* E_WhileTrue *) (* 귀납 가설로부터 바로 나옵니다 *)
    apply IHceval2. reflexivity. Qed.
```]

==== 연습문제: 별 2개, 표준, 선택 (while\_true\_nonterm\_informal) <plf-Equiv-lab19>

보조정리 `while_true_nonterm`이 무슨 뜻인지 말로 설명하세요.

`(* 여기를 채우세요 *)`

☐

==== 연습문제: 별 2개, 표준, 특히 유용 (while\_true) <plf-Equiv-lab20>

다음 정리를 증명하세요. _힌트_: 여기서는 `while_true_nonterm`을 사용하는 것이 좋습니다.

#linked(13)[```coq
Theorem while_true : ∀ b c,
  bequiv b <{true}>  →
  cequiv
    <{ while b do c end }>
    <{ while true do skip end }>.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]
],
  "loop_unrolling": [
#linked(14)[```coq
Theorem loop_unrolling : ∀ b c,
  cequiv
    <{ while b do c end }>
    <{ if b then c ; while b do c end else skip end }>.
Proof.
  (* 수업 시간에 풀이함 *)
  intros b c st st'.
  split; intros Hce.
  - (* -> *)
    inversion Hce; subst.
    + (* 루프가 실행되지 않는 경우 *)
      apply E_IfFalse.
      × assumption.
      × apply E_Skip.
    + (* 루프가 실행되는 경우 *)
      apply E_IfTrue.
      × assumption.
      × apply E_Seq with (st' := st'0).
        -- assumption.
        -- assumption.
  - (* <- *)
    inversion Hce; subst.
    + (* 루프가 실행되는 경우 *)
      inversion H₅; subst.
      apply E_WhileTrue with (st' := st'0).
      × assumption.
      × assumption.
      × assumption.
    + (* 루프가 실행되지 않는 경우 *)
      inversion H₅; subst. apply E_WhileFalse. assumption. Qed.
```]

==== 연습문제: 별 2개, 표준, 선택 (seq\_assoc) <plf-Equiv-lab21>

#linked(15)[```coq
Theorem seq_assoc : ∀ c₁ c₂ c₃,
  cequiv <{(c₁;c₂);c₃}> <{c₁;(c₂;c₃)}>.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]
],
  "identity_assignment": [
#linked(16)[```coq
Theorem identity_assignment : ∀ x,
  cequiv
    <{ x := x }>
    <{ skip }>.
Proof.
  intros.
  split; intro H; inversion H; subst; clear H.
  - (* -> *)
    rewrite t_update_same.
    apply E_Skip.
  - (* <- *)
    assert (Hx : st' =[ x := x ]=> (x !-> st' x ; st')).
    { apply E_Asgn. reflexivity. }
    rewrite t_update_same in Hx.
    apply Hx.
Qed.
```]

==== 연습문제: 별 2개, 표준, 특히 유용 (assign\_aequiv) <plf-Equiv-lab22>

#linked(17)[```coq
Theorem assign_aequiv : ∀ (X : string) (a : aexp),
  aequiv <{ X }> a →
  cequiv <{ skip }> <{ X := a }>.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 2개, 표준, 선택 (equiv\_classes) <plf-Equiv-lab23>
],
  "연습문제 equiv_classes": body => body,
  "progA": [
```coq
[ [prog_a;prog_b;prog_c;prog_d;prog_e;prog_f;prog_g;prog_h] ;
  [prog_i] ]
```

답은 아래의 `equiv_classes` 정의에 적으세요.
],
  "prog_a": linked(18)[```coq
Definition prog_a : com :=
  <{ while X > 0 do
       X := X + 1
     end }>.

Definition prog_b : com :=
  <{ if (X = 0) then
       X := X + 1;
       Y := 1
     else
       Y := 0
     end;
     X := X - Y;
     Y := 0 }>.

Definition prog_c : com :=
  <{ skip }> .

Definition prog_d : com :=
  <{ while X ≠ 0 do
       X := (X × Y) + 1
     end }>.

Definition prog_e : com :=
  <{ Y := 0 }>.

Definition prog_f : com :=
  <{ Y := X + 1;
     while X ≠ Y do
       Y := X + 1
     end }>.

Definition prog_g : com :=
  <{ while true do
       skip
     end }>.

Definition prog_h : com :=
  <{ while X ≠ X do
       X := X + 1
     end }>.

Definition prog_i : com :=
  <{ while X ≠ Y do
       X := Y + 1
     end }>.

Definition equiv_classes : list (list com)
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_equiv_classes : option (nat×string) := None.
☐
```],
  // 동치 관계로서의 행동 동치
  "refl_aequiv": linked(19)[```coq
Lemma refl_aequiv : ∀ (a : aexp),
  aequiv a a.
Proof.
  intros a st. reflexivity. Qed.

Lemma sym_aequiv : ∀ (a₁ a₂ : aexp),
  aequiv a₁ a₂ → aequiv a₂ a₁.
Proof.
  intros a₁ a₂ H. intros st. symmetry. apply H. Qed.

Lemma trans_aequiv : ∀ (a₁ a₂ a₃ : aexp),
  aequiv a₁ a₂ → aequiv a₂ a₃ → aequiv a₁ a₃.
Proof.
  unfold aequiv. intros a₁ a₂ a₃ H₁₂ H₂₃ st.
  rewrite (H₁₂ st). rewrite (H₂₃ st). reflexivity. Qed.

Lemma refl_bequiv : ∀ (b : bexp),
  bequiv b b.
Proof.
  unfold bequiv. intros b st. reflexivity. Qed.

Lemma sym_bequiv : ∀ (b₁ b₂ : bexp),
  bequiv b₁ b₂ → bequiv b₂ b₁.
Proof.
  unfold bequiv. intros b₁ b₂ H. intros st. symmetry. apply H. Qed.

Lemma trans_bequiv : ∀ (b₁ b₂ b₃ : bexp),
  bequiv b₁ b₂ → bequiv b₂ b₃ → bequiv b₁ b₃.
Proof.
  unfold bequiv. intros b₁ b₂ b₃ H₁₂ H₂₃ st.
  rewrite (H₁₂ st). rewrite (H₂₃ st). reflexivity. Qed.

Lemma refl_cequiv : ∀ (c : com),
  cequiv c c.
Proof.
  unfold cequiv. intros c st st'. reflexivity. Qed.

Lemma sym_cequiv : ∀ (c₁ c₂ : com),
  cequiv c₁ c₂ → cequiv c₂ c₁.
Proof.
  unfold cequiv. intros c₁ c₂ H st st'.
  rewrite H. reflexivity.
Qed.

Lemma trans_cequiv : ∀ (c₁ c₂ c₃ : com),
  cequiv c₁ c₂ → cequiv c₂ c₃ → cequiv c₁ c₃.
Proof.
  unfold cequiv. intros c₁ c₂ c₃ H₁₂ H₂₃ st st'.
  rewrite H₁₂. apply H₂₃.
Qed.
```],
  // 합동으로서의 행동 동치
  "합동으로서의 행동 동치 1": [
```
       aequiv a a'
-------------------------
cequiv (x := a) (x := a')
```

```
     cequiv c₁ c₁'
     cequiv c₂ c₂'
------------------------
cequiv (c₁;c₂) (c₁';c₂')
```

… 다른 형태의 명령에 대해서도 마찬가지입니다.
],
  "CAsgn_congruence": linked(20)[```coq
Theorem CAsgn_congruence : ∀ x a a',
  aequiv a a' →
  cequiv <{x := a}> <{x := a'}>.
Proof.
  intros x a a' Heqv st st'.
  split; intros Hceval.
  - (* -> *)
    inversion Hceval. subst. apply E_Asgn.
    rewrite Heqv. reflexivity.
  - (* <- *)
    inversion Hceval. subst. apply E_Asgn.
    rewrite Heqv. reflexivity. Qed.
```],
  "합동으로서의 행동 동치 2": [
- (`<-`) 비슷합니다. ☐
],
  "CWhile_congruence": [
#linked(21)[```coq
Theorem CWhile_congruence : ∀ b b' c c',
  bequiv b b' → cequiv c c' →
  cequiv <{ while b do c end }> <{ while b' do c' end }>.
Proof.
  (* 수업 시간에 풀이함 *)

  (* 한쪽 방향을 "assert" 안에서 증명해 두고
     반대 방향에서 재사용하겠습니다. *)
  assert (A: ∀ (b b' : bexp) (c c' : com) (st st' : state),
             bequiv b b' → cequiv c c' →
             st =[ while b do c end ]=> st' →
             st =[ while b' do c' end ]=> st').
  { unfold bequiv,cequiv.
    intros b b' c c' st st' Hbe Hc1e Hce.
    remember <{ while b do c end }> as cwhile
      eqn:Heqcwhile.
    induction Hce; inversion Heqcwhile; subst.
    + (* E_WhileFalse *)
      apply E_WhileFalse. rewrite <- Hbe. apply H.
    + (* E_WhileTrue *)
      apply E_WhileTrue with (st' := st').
      × (* 루프가 실행됨을 보임 *) rewrite <- Hbe. apply H.
      × (* 본문 실행 *)
        apply (Hc1e st st'). apply Hce1.
      × (* 이후의 루프 실행 *)
        apply IHHce2. reflexivity. }

  intros. split.
  - apply A; assumption.
  - apply A.
    + apply sym_bequiv. assumption.
    + apply sym_cequiv. assumption.
Qed.
```]

==== 연습문제: 별 3개, 표준, 선택 (CSeq\_congruence) <plf-Equiv-lab27>

#linked(22)[```coq
Theorem CSeq_congruence : ∀ c₁ c₁' c₂ c₂',
  cequiv c₁ c₁' → cequiv c₂ c₂' →
  cequiv <{ c₁;c₂ }> <{ c₁';c₂' }>.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 3개, 표준 (CIf\_congruence) <plf-Equiv-lab28>

#linked(23)[```coq
Theorem CIf_congruence : ∀ b b' c₁ c₁' c₂ c₂',
  bequiv b b' → cequiv c₁ c₁' → cequiv c₂ c₂' →
  cequiv <{ if b then c₁ else c₂ end }>
         <{ if b' then c₁' else c₂' end }>.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

예를 들어, 다음은 두 프로그램과 이 합동 정리들을 이용해 두 프로그램이 동치임을 보이는 증명입니다…

#linked(24)[```coq
Example congruence_example:
  cequiv
    (* 프로그램 1: *)
    <{ X := 0;
       if X = 0 then Y := 0
       else Y := 42 end }>
    (* 프로그램 2: *)
    <{ X := 0;
       if X = 0 then Y := X - X   (* <--- 여기를 바꿨습니다 *)
       else Y := 42 end }>.
Proof.
  apply CSeq_congruence.
  - apply refl_cequiv.
  - apply CIf_congruence.
    + apply refl_bequiv.
    + apply CAsgn_congruence. unfold aequiv. simpl.
      symmetry. apply sub_diag.
    + apply refl_cequiv.
Qed.
```]

==== 연습문제: 별 3개, 고급 (not\_congr) <plf-Equiv-lab29>
],
  "연습문제 not_congr": body => body,
  "manual_grade_for_not_congr": linked(25)[```coq
(* 여기를 채우세요 *)
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_not_congr : option (nat×string) := None.
☐
```],
  // 프로그램 변환
  "atrans_sound": [
프로그램 변환이 원래 프로그램의 행동을 보존하면 그 변환은 _건전하다_고 합니다.

#linked(26)[```coq
Definition atrans_sound (atrans : aexp → aexp) : Prop :=
  ∀ (a : aexp),
    aequiv a (atrans a).

Definition btrans_sound (btrans : bexp → bexp) : Prop :=
  ∀ (b : bexp),
    bequiv b (btrans b).

Definition ctrans_sound (ctrans : com → com) : Prop :=
  ∀ (c : com),
    cequiv c (ctrans c).
```]
],
  // 상수 접기 변환
  "fold_constants_aexp": linked(27)[```coq
Fixpoint fold_constants_aexp (a : aexp) : aexp :=
  match a with
  | ANum n       ⇒ ANum n
  | AId x        ⇒ AId x
  | <{ a₁ + a₂ }>  ⇒
    match (fold_constants_aexp a₁,
           fold_constants_aexp a₂)
    with
    | (ANum n₁, ANum n₂) ⇒ ANum (n₁ + n₂)
    | (a₁', a₂') ⇒ <{ a₁' + a₂' }>
    end
  | <{ a₁ - a₂ }> ⇒
    match (fold_constants_aexp a₁,
           fold_constants_aexp a₂)
    with
    | (ANum n₁, ANum n₂) ⇒ ANum (n₁ - n₂)
    | (a₁', a₂') ⇒ <{ a₁' - a₂' }>
    end
  | <{ a₁ × a₂ }>  ⇒
    match (fold_constants_aexp a₁,
           fold_constants_aexp a₂)
    with
    | (ANum n₁, ANum n₂) ⇒ ANum (n₁ × n₂)
    | (a₁', a₂') ⇒ <{ a₁' × a₂' }>
    end
  end.

Example fold_aexp_ex₁ :
    fold_constants_aexp <{ (1 + 2) × X }>
  = <{ 3 × X }>.
Proof. reflexivity. Qed.
```],
  "fold_aexp_ex₂": linked(28)[```coq
Example fold_aexp_ex₂ :
  fold_constants_aexp <{ X - ((0 × 6) + Y) }> = <{ X - (0 + Y) }>.
Proof. reflexivity. Qed.
```],
  "fold_constants_bexp": linked(29)[```coq
Fixpoint fold_constants_bexp (b : bexp) : bexp :=
  match b with
  | <{true}>        ⇒ <{true}>
  | <{false}>       ⇒ <{false}>
  | <{ a₁ = a₂ }>  ⇒
      match (fold_constants_aexp a₁,
             fold_constants_aexp a₂) with
      | (ANum n₁, ANum n₂) ⇒
          if n₁ =? n₂ then <{true}> else <{false}>
      | (a₁', a₂') ⇒
          <{ a₁' = a₂' }>
      end
  | <{ a₁ ≠ a₂ }>  ⇒
      match (fold_constants_aexp a₁,
             fold_constants_aexp a₂) with
      | (ANum n₁, ANum n₂) ⇒
          if negb (n₁ =? n₂) then <{true}> else <{false}>
      | (a₁', a₂') ⇒
          <{ a₁' ≠ a₂' }>
      end
  | <{ a₁ ≤ a₂ }>  ⇒
      match (fold_constants_aexp a₁,
             fold_constants_aexp a₂) with
      | (ANum n₁, ANum n₂) ⇒
          if n₁ <=? n₂ then <{true}> else <{false}>
      | (a₁', a₂') ⇒
          <{ a₁' ≤ a₂' }>
      end
  | <{ a₁ > a₂ }>  ⇒
      match (fold_constants_aexp a₁,
             fold_constants_aexp a₂) with
      | (ANum n₁, ANum n₂) ⇒
          if n₁ <=? n₂ then <{false}> else <{true}>
      | (a₁', a₂') ⇒
          <{ a₁' > a₂' }>
      end
  | <{ ¬ b₁ }>  ⇒
      match (fold_constants_bexp b₁) with
      | <{true}> ⇒ <{false}>
      | <{false}> ⇒ <{true}>
      | b₁' ⇒ <{ ¬ b₁' }>
      end
  | <{ b₁ && b₂ }>  ⇒
      match (fold_constants_bexp b₁,
             fold_constants_bexp b₂) with
      | (<{true}>, <{true}>) ⇒ <{true}>
      | (<{true}>, <{false}>) ⇒ <{false}>
      | (<{false}>, <{true}>) ⇒ <{false}>
      | (<{false}>, <{false}>) ⇒ <{false}>
      | (b₁', b₂') ⇒ <{ b₁' && b₂' }>
      end
  end.

Example fold_bexp_ex₁ :
  fold_constants_bexp <{ true && ¬(false && true) }>
  = <{ true }>.
Proof. reflexivity. Qed.

Example fold_bexp_ex₂ :
  fold_constants_bexp <{ (X = Y) && (0 = (2 - (1 + 1))) }>
  = <{ (X = Y) && true }>.
Proof. reflexivity. Qed.
```],
  "fold_constants_com": linked(30)[```coq
Fixpoint fold_constants_com (c : com) : com :=
  match c with
  | <{ skip }> ⇒
      <{ skip }>
  | <{ x := a }> ⇒
      <{ x := (fold_constants_aexp a) }>
  | <{ c₁ ; c₂ }>  ⇒
      <{ fold_constants_com c₁ ; fold_constants_com c₂ }>
  | <{ if b then c₁ else c₂ end }> ⇒
      match fold_constants_bexp b with
      | <{true}>  ⇒ fold_constants_com c₁
      | <{false}> ⇒ fold_constants_com c₂
      | b' ⇒ <{ if b' then fold_constants_com c₁
                       else fold_constants_com c₂ end}>
      end
  | <{ while b do c₁ end }> ⇒
      match fold_constants_bexp b with
      | <{true}> ⇒ <{ while true do skip end }>
      | <{false}> ⇒ <{ skip }>
      | b' ⇒ <{ while b' do (fold_constants_com c₁) end }>
      end
  end.

Example fold_com_ex₁ :
  fold_constants_com
    (* 원래 프로그램: *)
    <{ X := 4 + 5;
       Y := X - 3;
       if (X - Y) = (2 + 4) then skip
       else Y := 0 end;
       if 0 ≤ (4 - (2 + 1)) then Y := 0
       else skip end;
       while Y = 0 do
         X := X + 1
       end }>
  = (* 상수 접기 후: *)
    <{ X := 9;
       Y := X - 3;
       if (X - Y) = 6 then skip
       else Y := 0 end;
       Y := 0;
       while Y = 0 do
         X := X + 1
       end }>.
Proof. reflexivity. Qed.
```],
  // 상수 접기의 건전성
  "fold_constants_aexp_sound": [
#linked(31)[```coq
Theorem fold_constants_aexp_sound :
  atrans_sound fold_constants_aexp.
Proof.
  unfold atrans_sound. intros a. unfold aequiv. intros st.
  induction a; simpl;
    (* ANum과 AId는 바로 나옵니다 *)
    try reflexivity;
    (* APlus, AMinus, AMult는 귀납 가설과
       다음 관찰로부터 나옵니다.
              aeval st (<{ a1 + a2 }>)
            = ANum ((aeval st a1) + (aeval st a2))
            = aeval st (ANum ((aeval st a1) + (aeval st a2)))
       (AMinus/minus와 AMult/mult도 마찬가지) *)
    try (destruct (fold_constants_aexp a₁);
         destruct (fold_constants_aexp a₂);
         rewrite IHa1; rewrite IHa2; reflexivity). Qed.
```]

==== 연습문제: 별 3개, 표준, 선택 (fold\_bexp\_Eq\_informal) <plf-Equiv-lab33>

다음은 불리언 식 상수 접기의 건전성 논증 가운데 `BEq` 경우에 대한 비형식적 증명입니다. 주의 깊게 읽고 뒤따르는 형식적 증명과 비교해 보세요. 그런 다음 형식적 증명의 `BLe` 경우를 (가능하면 `BEq` 경우를 보지 말고) 채우세요.
],
  "연습문제 Bexp.fold_eq_informal": body => body,
  "상수 접기의 건전성 1": none,
  "Bexp.foldConstants_sound": [
```coq
  beval st <{ a₁ = a₂ }>
= beval st (fold_constants_bexp <{ a₁ = a₂ }>).
```

고려할 경우는 두 가지입니다.
],
  "fold_constants_bexp_sound": [
- 먼저, 어떤 `n₁`과 `n₂`에 대해 `fold_constants_aexp` `a₁` `=` `ANum` `n₁`이고 `fold_constants_aexp` `a₂` `=` `ANum` `n₂`라고 합시다.

  이 경우 다음을 얻습니다.

  ```coq
    fold_constants_bexp <{ a₁ = a₂ }>
  = if n₁ =? n₂ then <{true}> else <{false}>
  ```

  그리고

  ```coq
    beval st <{a₁ = a₂}>
  = (aeval st a₁) =? (aeval st a₂).
  ```

  산술식에 대한 상수 접기의 건전성(보조정리 `fold_constants_aexp_sound`)에 의해 다음을 압니다.

  ```coq
    aeval st a₁
  = aeval st (fold_constants_aexp a₁)
  = aeval st (ANum n₁)
  = n₁
  ```

  그리고

  ```coq
    aeval st a₂
  = aeval st (fold_constants_aexp a₂)
  = aeval st (ANum n₂)
  = n₂,
  ```

  따라서

  ```coq
    beval st <{a₁ = a₂}>
  = (aeval a₁) =? (aeval a₂)
  = n₁ =? n₂.
  ```

  또한 (`n₁` `=` `n₂`인 경우와 `n₁` `≠` `n₂`인 경우를 따로 생각해 보면) 다음도 쉽게 알 수 있습니다.

  ```coq
    beval st (if n₁ =? n₂ then <{true}> else <{false}>)
  = if n₁ =? n₂ then beval st <{true}> else beval st <{false}>
  = if n₁ =? n₂ then true else false
  = n₁ =? n₂.
  ```

  그러므로 원하던 대로 다음이 성립합니다.

  ```coq
    beval st (<{ a₁ = a₂ }>)
  = n₁ =? n₂.
  = beval st (if n₁ =? n₂ then <{true}> else <{false}>),
  ```

- 그렇지 않다면 `fold_constants_aexp` `a₁`과 `fold_constants_aexp` `a₂` 중 하나는 상수가 아닙니다. 이 경우 다음을 보여야 합니다.

  ```coq
    beval st <{a₁ = a₂}>
  = beval st (<{ (fold_constants_aexp a₁) =
                  (fold_constants_aexp a₂) }>),
  ```

  이는 `beval`의 정의에 의해 다음을 보이는 것과 같습니다.

  ```coq
    (aeval st a₁) =? (aeval st a₂)
  = (aeval st (fold_constants_aexp a₁)) =?
            (aeval st (fold_constants_aexp a₂)).
  ```

  그런데 산술식에 대한 상수 접기의 건전성(`fold_constants_aexp_sound`)으로부터 다음을 얻으므로

  ```coq
  aeval st a₁ = aeval st (fold_constants_aexp a₁)
  aeval st a₂ = aeval st (fold_constants_aexp a₂),
  ```

  이 경우가 완성됩니다. ☐

#linked(32)[```coq
Theorem fold_constants_bexp_sound:
  btrans_sound fold_constants_bexp.
Proof.
  unfold btrans_sound. intros b. unfold bequiv. intros st.
  induction b;
    (* true와 false는 바로 나옵니다 *)
    try reflexivity.
  - (* BEq *)
    simpl.
    remember (fold_constants_aexp a₁) as a₁' eqn:Heqa1'.
    remember (fold_constants_aexp a₂) as a₂' eqn:Heqa2'.
    replace (aeval st a₁) with (aeval st a₁') by
       (subst a₁'; rewrite <- fold_constants_aexp_sound; reflexivity).
    replace (aeval st a₂) with (aeval st a₂') by
       (subst a₂'; rewrite <- fold_constants_aexp_sound; reflexivity).
    destruct a₁'; destruct a₂'; try reflexivity.
    (* 흥미로운 경우는 a1과 a2가 접기 후에
       둘 다 상수가 되는 경우뿐입니다 *)
      simpl. destruct (n =? n₀); reflexivity.
  - (* BNeq *)
    simpl.
    remember (fold_constants_aexp a₁) as a₁' eqn:Heqa1'.
    remember (fold_constants_aexp a₂) as a₂' eqn:Heqa2'.
    replace (aeval st a₁) with (aeval st a₁') by
       (subst a₁'; rewrite <- fold_constants_aexp_sound; reflexivity).
    replace (aeval st a₂) with (aeval st a₂') by
       (subst a₂'; rewrite <- fold_constants_aexp_sound; reflexivity).
    destruct a₁'; destruct a₂'; try reflexivity.
    (* 흥미로운 경우는 a1과 a2가 접기 후에
       둘 다 상수가 되는 경우뿐입니다 *)
      simpl. destruct (n =? n₀); reflexivity.
  - (* BLe *)
    (* 여기를 채우세요 *) admit.
  - (* BGt *)
    (* 여기를 채우세요 *) admit.
  - (* BNot *)
    simpl. remember (fold_constants_bexp b) as b' eqn:Heqb'.
    rewrite IHb.
    destruct b'; reflexivity.
  - (* BAnd *)
    simpl.
    remember (fold_constants_bexp b₁) as b₁' eqn:Heqb1'.
    remember (fold_constants_bexp b₂) as b₂' eqn:Heqb2'.
    rewrite IHb1. rewrite IHb2.
    destruct b₁'; destruct b₂'; reflexivity.
(* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 3개, 표준 (fold\_constants\_com\_sound) <plf-Equiv-lab34>

다음 증명에서 `while` 경우를 완성하세요.

#linked(33)[```coq
Theorem fold_constants_com_sound :
  ctrans_sound fold_constants_com.
Proof.
  unfold ctrans_sound. intros c.
  induction c; simpl.
  - (* skip *) apply refl_cequiv.
  - (* := *) apply CAsgn_congruence.
              apply fold_constants_aexp_sound.
  - (* ; *) apply CSeq_congruence; assumption.
  - (* if *)
    assert (bequiv b (fold_constants_bexp b)). {
      apply fold_constants_bexp_sound. }
    destruct (fold_constants_bexp b) eqn:Heqb;
      try (apply CIf_congruence; assumption).
      (* (최적화가 if를 없애지 않는다면, 결과는 귀납 가설과
          fold_constants_bexp_sound로부터 쉽게
          증명할 수 있습니다.) *)
    + (* b가 항상 true인 경우 *)
      apply trans_cequiv with c₁; try assumption.
      apply if_true; assumption.
    + (* b가 항상 false인 경우 *)
      apply trans_cequiv with c₂; try assumption.
      apply if_false; assumption.
  - (* while *)
    (* 여기를 채우세요 *) Admitted.
☐
```]
],
  // (0 + n) 제거의 건전성 다시 보기
  "optimize_0plus": [
==== 연습문제: 별 4개, 표준, 선택 (optimize\_0plus\_var) <plf-Equiv-lab36>

_Logical Foundations_의 #xlink(<lf-Imp>)[Imp] 장에 나온 `optimize_0plus`의 정의를 떠올려 봅시다.

```coq
Fixpoint optimize_0plus (a:aexp) : aexp :=
  match a with
  | ANum n ⇒
      ANum n
  | <{ 0 + a₂ }> ⇒
      optimize_0plus a₂
  | <{ a₁ + a₂ }> ⇒
      <{ (optimize_0plus a₁) + (optimize_0plus a₂) }>
  | <{ a₁ - a₂ }> ⇒
      <{ (optimize_0plus a₁) - (optimize_0plus a₂) }>
  | <{ a₁ × a₂ }> ⇒
      <{ (optimize_0plus a₁) × (optimize_0plus a₂) }>
  end.
```
],
  "연습문제 optimize0plus_var": body => body,
  "(0 + n) 제거의 건전성 다시 보기 1": none,
  "optimize_0plus_aexp": [
```coq
optimize_0plus_aexp
optimize_0plus_bexp
optimize_0plus_com
```

#linked(34)[```coq
Fixpoint optimize_0plus_aexp (a : aexp) : aexp
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Fixpoint optimize_0plus_bexp (b : bexp) : bexp
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Fixpoint optimize_0plus_com (c : com) : com
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Example test_optimize_0plus:
    optimize_0plus_com
       <{ while X ≠ 0 do X := 0 + X - 1 end }>
  =    <{ while X ≠ 0 do X := X - 1 end }>.
Proof.
  (* 여기를 채우세요 *) Admitted.
```]

`fold_constants_×`에 대해 했던 것처럼, 이 세 함수가 건전함을 증명하세요. `optimize_0plus_com`의 증명에서는 꼭 합동 보조정리를 사용하세요. 그렇지 않으면 증명이 _길어집니다_!

#linked(35)[```coq
Theorem optimize_0plus_aexp_sound:
  atrans_sound optimize_0plus_aexp.
Proof.
  (* 여기를 채우세요 *) Admitted.

Theorem optimize_0plus_bexp_sound :
  btrans_sound optimize_0plus_bexp.
Proof.
  (* 여기를 채우세요 *) Admitted.

Theorem optimize_0plus_com_sound :
  ctrans_sound optimize_0plus_com.
Proof.
  (* 여기를 채우세요 *) Admitted.
```]
],
  "optimizer": [
#linked(36)[```coq
Definition optimizer (c : com) := optimize_0plus_com (fold_constants_com c).
```]

이 최적화기가 건전함을 증명하세요.
],
  "optimizer_sound": linked(37)[```coq
Theorem optimizer_sound :
  ctrans_sound optimizer.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  // 동치가 아님을 증명하기
  "동치가 아님을 증명하기 1": [
`c₁`이

```coq
X := a₁; Y := a₂
```

꼴의 명령이고, `c₂`가

```coq
X := a₁; Y := a₂'
```

명령이라고 합시다. 여기서 `a₂'`은 `a₂`에 나오는 모든 `X`를 `a₁`으로 치환해 만든 식입니다.
],
  "동치가 아님을 증명하기 2": ```coq
c₁  =  (X := 42 + 53;
        Y := Y + X)
c₂  =  (X := 42 + 53;
        Y := Y + (42 + 53))
```,
  "subst_aexp": linked(38)[```coq
Fixpoint subst_aexp (x : string) (u : aexp) (a : aexp) : aexp :=
  match a with
  | ANum n       ⇒
      ANum n
  | AId x'       ⇒
      if String.eqb x x' then u else AId x'
  | <{ a₁ + a₂ }>  ⇒
      <{ (subst_aexp x u a₁) + (subst_aexp x u a₂) }>
  | <{ a₁ - a₂ }> ⇒
      <{ (subst_aexp x u a₁) - (subst_aexp x u a₂) }>
  | <{ a₁ × a₂ }>  ⇒
      <{ (subst_aexp x u a₁) × (subst_aexp x u a₂) }>
  end.

Example subst_aexp_ex :
  subst_aexp X <{42 + 53}> <{Y + X}>
  = <{ Y + (42 + 53)}>.
Proof. simpl. reflexivity. Qed.
```],
  "subst_equiv_property": linked(39)[```coq
Definition subst_equiv_property : Prop := ∀ x₁ x₂ a₁ a₂,
  cequiv <{ x₁ := a₁; x₂ := a₂ }>
         <{ x₁ := a₁; x₂ := subst_aexp x₁ a₁ a₂ }>.
```],
  "subst_inequiv": [
```coq
X := X + 1; Y := X
```

치환을 수행하면 다음을 얻는데,

```coq
X := X + 1; Y := X + 1
```

이는 분명히 동치가 아닙니다.

#linked(40)[```coq
Theorem subst_inequiv :
  ¬ subst_equiv_property.
Proof.
  unfold subst_equiv_property.
  intros Contra.

  (* 반례는 다음과 같습니다. subst_equiv_property가 성립한다고
     가정하면 다음 두 프로그램이 동치임을
     증명할 수 있고… *)
  remember <{ X := X + 1;
              Y := X }>
      as c₁.
  remember <{ X := X + 1;
              Y := X + 1 }>
      as c₂.
  assert (cequiv c₁ c₂) by (subst; apply Contra).
  clear Contra.

  (* … 그로부터 명령 c2가 서로 다른 두 최종 상태에서
     종료할 수 있음을 보일 수 있습니다.
        st1 = (Y !-> 1 ; X !-> 1)
        st2 = (Y !-> 2 ; X !-> 1). *)
  remember (Y !-> 1 ; X !-> 1) as st₁.
  remember (Y !-> 2 ; X !-> 1) as st₂.
  assert (H₁ : empty_st =[ c₁ ]=> st₁);
  assert (H₂ : empty_st =[ c₂ ]=> st₂);
  try (subst;
       apply E_Seq with (st' := (X !-> 1));
       apply E_Asgn; reflexivity).
  clear Heqc1 Heqc2.

  apply H in H₁.
  clear H.

  (* 마지막으로, 평가가 결정적이라는 사실을 이용해
     모순을 이끌어 냅니다. *)
  assert (Hcontra : st₁ = st₂)
    by (apply (ceval_deterministic c₂ empty_st); assumption).
  clear H₁ H₂.

  assert (Hcontra' : st₁ Y = st₂ Y)
    by (rewrite Hcontra; reflexivity).
  subst. discriminate. Qed.
```]

=== 연습문제: 별 4개, 표준, 선택 (better\_subst\_equiv) <plf-Equiv-lab38>
],
  "연습문제 better_subst_equiv": body => body,
  "var_not_used_in_aexp": linked(41)[```coq
Inductive var_not_used_in_aexp (x : string) : aexp → Prop :=
  | VNUNum : ∀ n, var_not_used_in_aexp x (ANum n)
  | VNUId : ∀ y, x ≠ y → var_not_used_in_aexp x (AId y)
  | VNUPlus : ∀ a₁ a₂,
      var_not_used_in_aexp x a₁ →
      var_not_used_in_aexp x a₂ →
      var_not_used_in_aexp x (<{ a₁ + a₂ }>)
  | VNUMinus : ∀ a₁ a₂,
      var_not_used_in_aexp x a₁ →
      var_not_used_in_aexp x a₂ →
      var_not_used_in_aexp x (<{ a₁ - a₂ }>)
  | VNUMult : ∀ a₁ a₂,
      var_not_used_in_aexp x a₁ →
      var_not_used_in_aexp x a₂ →
      var_not_used_in_aexp x (<{ a₁ × a₂ }>).

Lemma aeval_weakening : ∀ x st a ni,
  var_not_used_in_aexp x a →
  aeval (x !-> ni ; st) a = aeval st a.
Proof.
  (* 여기를 채우세요 *) Admitted.
```],
  "inequiv_exercise": [
```coq
(* 여기를 채우세요 *)
☐
```

=== 연습문제: 별 3개, 표준 (inequiv\_exercise) <plf-Equiv-lab39>

무한 루프가 `skip`과 동치가 아님을 증명하세요.

#linked(42)[```coq
Theorem inequiv_exercise:
  ¬ cequiv <{ while true do skip end }> <{ skip }>.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]
],
  // 확장 연습문제: 비결정적 Imp
  "확장 연습문제: 비결정적 Imp 1": [
(`Imp` 장의 정리 `ceval_deterministic`에서) 보았듯이 Imp의 평가 관계는 결정적입니다. 하지만 많은 실제 프로그래밍 언어에서 _비_결정성은 정의의 중요한 부분입니다. 예를 들어 (C와 그 친척 언어 같은) 많은 명령형 언어에서는 함수 인자를 평가하는 순서가 명시되어 있지 않습니다. 그래서 프로그램 조각

```coq
x = 0;
f(++x, x)
```

는 컴파일러가 순서를 어떻게 정하느냐에 따라 `f`를 인자 `(1,` `0)`으로 호출할 수도 있고 `(1,` `1)`로 호출할 수도 있습니다. 이는 프로그래머에게 조금 헷갈릴 수 있지만, 컴파일러 작성자에게는 유용한 자유를 줍니다.
],
  "확장 연습문제: 비결정적 Imp 2": ```coq
HAVOC Y;
Z := Y × 2
```,
  "확장 연습문제: 비결정적 Imp 3": [
어떤 의미에서 `HAVOC`을 수행한 변수는 C 같은 저수준 언어의 초기화되지 않은 변수에 대략 대응합니다. `HAVOC` 뒤에 그 변수는 고정되었지만 임의인 수를 담고 있습니다. 언어 정의에 들어 있는 비결정성의 원천은 대부분, 프로그래머가 어느 쪽이 선택되든 신경 쓰지 않기 때문에 존재합니다(그래서 더 빨리 실행될 쪽을 컴파일러가 고르도록 열어 두는 것이 좋습니다).
],
  "확장 연습문제: 비결정적 Imp 4": linked(43)[```coq
Module Himp.
```],
  "com": [
#linked(44)[```coq
Inductive com : Type :=
  | CSkip : com
  | CAsgn : string → aexp → com
  | CSeq : com → com → com
  | CIf : bexp → com → com → com
  | CWhile : bexp → com → com
  | CHavoc : string → com. (* <--- 새로 추가 *)

Notation "'havoc' l" := (CHavoc l)
                          (in custom com at level 60, l constr at level 0).
Notation "'skip'"  := CSkip
  (in custom com at level 0) : com_scope.
Notation "x := y"  := (CAsgn x y)
  (in custom com at level 0, x constr at level 0, y at level 85, no associativity,
    format "x  :=  y") : com_scope.
Notation "x ; y" := (CSeq x y)
  (in custom com at level 90,
    right associativity,
    format "'[v' x ; '/' y ']'") : com_scope.
Notation "'if' x 'then' y 'else' z 'end'" := (CIf x y z)
  (in custom com at level 89, x at level 99, y at level 99, z at level 99,
    format "'[v' 'if'  x  'then' '/  ' y '/' 'else' '/  ' z '/' 'end' ']'") : com_scope.
Notation "'while' x 'do' y 'end'" := (CWhile x y)
  (in custom com at level 89, x at level 99, y at level 99,
    format "'[v' 'while'  x  'do' '/  ' y '/' 'end' ']'") : com_scope.
```]

=== 연습문제: 별 2개, 표준 (himp\_ceval) <plf-Equiv-lab41>
],
  "연습문제 himp_eval": body => body,
  "ceval": linked(45)[```coq
Inductive ceval : com → state → state → Prop :=
  | E_Skip : ∀ st,
      st =[ skip ]=> st
  | E_Asgn  : ∀ st a n x,
      aeval st a = n →
      st =[ x := a ]=> (x !-> n ; st)
  | E_Seq : ∀ c₁ c₂ st st' st'',
      st  =[ c₁ ]=> st'  →
      st' =[ c₂ ]=> st'' →
      st  =[ c₁ ; c₂ ]=> st''
  | E_IfTrue : ∀ st st' b c₁ c₂,
      beval st b = true →
      st =[ c₁ ]=> st' →
      st =[ if b then c₁ else c₂ end ]=> st'
  | E_IfFalse : ∀ st st' b c₁ c₂,
      beval st b = false →
      st =[ c₂ ]=> st' →
      st =[ if b then c₁ else c₂ end ]=> st'
  | E_WhileFalse : ∀ b st c,
      beval st b = false →
      st =[ while b do c end ]=> st
  | E_WhileTrue : ∀ st st' st'' b c,
      beval st b = true →
      st  =[ c ]=> st' →
      st' =[ while b do c end ]=> st'' →
      st  =[ while b do c end ]=> st''
(* 여기를 채우세요 *)

  where "st =[ c ]=> st'" := (ceval c st st').
```],
  "havoc_example1": linked(46)[```coq
Example havoc_example1 : empty_st =[ havoc X ]=> (X !-> 0).
Proof.
(* 여기를 채우세요 *) Admitted.

Example havoc_example2 :
  empty_st =[ skip; havoc Z ]=> (Z !-> 42).
Proof.
(* 여기를 채우세요 *) Admitted.

(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_Check_rule_for_HAVOC : option (nat×string) := None.
☐
```],
  "Com.Equiv": linked(47)[```coq
Definition cequiv (c₁ c₂ : com) : Prop := ∀ st st' : state,
  st =[ c₁ ]=> st' ↔ st =[ c₂ ]=> st'.
```],
  "확장 연습문제: 비결정적 Imp 5": [
=== 연습문제: 별 3개, 표준 (havoc\_swap) <plf-Equiv-lab42>
],
  "연습문제 havoc_swap": body => body,
  "pXY": linked(48)[```coq
Definition pXY :=
  <{ havoc X ; havoc Y }>.

Definition pYX :=
  <{ havoc Y; havoc X }>.
```],
  "pXY_cequiv_pYX": none,
  "pXY_cequiv_pYX 2": [
#linked(49)[```coq
Theorem pXY_cequiv_pYX :
  cequiv pXY pYX ∨ ¬cequiv pXY pYX.
Proof.
  (* 힌트: 어느 시점에서 t_update_permute를 쓰고 싶을 수 있는데,
     그러면 아마 X ≠ Y가 가설로 남을 것입니다.
     이것은 discriminate로 해결할 수 있습니다. *)
  (* 여기를 채우세요 *) Admitted.
☐
```]

=== 연습문제: 별 4개, 표준, 선택 (havoc\_copy) <plf-Equiv-lab43>
],
  "연습문제 havoc_copy": body => body,
  "ptwice": linked(50)[```coq
Definition ptwice :=
  <{ havoc X; havoc Y }>.

Definition pcopy :=
  <{ havoc X; Y := X }>.
```],
  "ptwice_equiv_pcopy": none,
  "ptwice_cequiv_pcopy": [
#linked(51)[```coq
Theorem ptwice_cequiv_pcopy :
  cequiv ptwice pcopy ∨ ¬cequiv ptwice pcopy.
Proof. (* 여기를 채우세요 *) Admitted.
☐
```]

여기서 사용하는 프로그램 동치의 정의는 영원히 루프를 돌 수도 있는 프로그램에 대해 미묘한 결과를 낳습니다. `cequiv`가 말하는 것은 동치인 두 프로그램의 가능한 _종료_ 결과들의 집합이 같다는 것입니다. 그런데 Himp처럼 비결정성이 있는 언어에서는 어떤 프로그램은 항상 종료하고, 어떤 프로그램은 항상 발산하며, 어떤 프로그램은 비결정적으로 어떤 실행에서는 종료하고 다른 실행에서는 발산할 수 있습니다. 다음 연습문제의 마지막 부분이 이 현상을 보여 줍니다.

=== 연습문제: 별 4개, 고급 (p1\_p2\_term) <plf-Equiv-lab44>
],
  "연습문제 p₁_p₂_term": body => body,
  "p₁": linked(52)[```coq
Definition p₁ : com :=
  <{ while ¬ (X = 0) do
       havoc Y;
       X := X + 1
     end }>.

Definition p₂ : com :=
  <{ while ¬ (X = 0) do
       skip
     end }>.
```],
  "p₁_may_diverge": none,
  "p1_may_diverge": [
#linked(53)[```coq
Lemma p1_may_diverge : ∀ st st', st X ≠ 0 →
  ¬ st =[ p₁ ]=> st'.
Proof. (* 여기를 채우세요 *) Admitted.

Lemma p2_may_diverge : ∀ st st', st X ≠ 0 →
  ¬ st =[ p₂ ]=> st'.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```]

=== 연습문제: 별 4개, 고급 (p1\_p2\_equiv) <plf-Equiv-lab45>

이 두 보조정리를 사용해 `p₁`과 `p₂`가 실제로 동치임을 증명하세요.

#linked(54)[```coq
Theorem p1_p2_equiv : cequiv p₁ p₂.
Proof. (* 여기를 채우세요 *) Admitted.
☐
```]

=== 연습문제: 별 4개, 고급 (p3\_p4\_inequiv) <plf-Equiv-lab46>
],
  "연습문제 p₃_p₄_inequiv": body => body,
  "p₃": none,
  "p₄": [
#linked(55)[```coq
Definition p₃ : com :=
  <{ Z := 1;
     while X ≠ 0 do
       havoc X;
       havoc Z
     end }>.

Definition p₄ : com :=
  <{ X := 0;
     Z := 1 }>.

Theorem p3_p4_inequiv : ¬ cequiv p₃ p₄.
Proof. (* 여기를 채우세요 *) Admitted.
☐
```]

=== 연습문제: 별 5개, 고급, 선택 (p5\_p6\_equiv) <plf-Equiv-lab47>
],
  "연습문제 p₅_p₆_equiv": body => body,
  "p₅": none,
  "p₆": [
#linked(56)[```coq
Definition p₅ : com :=
  <{ while X ≠ 1 do
       havoc X
     end }>.

Definition p₆ : com :=
  <{ X := 1 }>.

Theorem p5_p6_equiv : cequiv p₅ p₆.
Proof. (* 여기를 채우세요 *) Admitted.
☐
```]

#linked(57)[```coq
End Himp.
```]
],
  // 추가 연습문제
  "추가 연습문제 1": [
=== 연습문제: 별 3개, 표준, 선택 (swap\_noninterfering\_assignments) <plf-Equiv-lab49>
],
  "연습문제 swap_noninterfering_assignments": body => body,
  "swap_noninterfering_assignments": none,
  "swap_noninterfering_assignments 2": [
#linked(58)[```coq
Theorem swap_noninterfering_assignments: ∀ l₁ l₂ a₁ a₂,
  l₁ ≠ l₂ →
  var_not_used_in_aexp l₁ a₂ →
  var_not_used_in_aexp l₂ a₁ →
  cequiv
    <{ l₁ := a₁; l₂ := a₂ }>
    <{ l₂ := a₂; l₁ := a₁ }>.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```]

=== 연습문제: 별 4개, 표준, 선택 (for\_while\_equiv) <plf-Equiv-lab50>

이 연습문제는 #xlink(<lf-Imp>)[Imp] 장의 선택 연습문제 `add_for_loop`를 확장한 것입니다. 그 연습문제에서는 명령 언어에 C 스타일의 `for` 루프를 추가하라고 했습니다. 다음 명령이

```coq
for (c₁; b; c₂) {
    c₃
}
```

다음 명령과 동치임을 증명하세요.

```coq
c₁;
while b do
  c₃;
  c₂
end
```

```coq
(* 여기를 채우세요 *)
☐
```

=== 연습문제: 별 4개, 고급, 선택 (capprox) <plf-Equiv-lab51>
],
  "연습문제 cApprox": body => body,
  "capprox": [
#linked(59)[```coq
Definition capprox (c₁ c₂ : com) : Prop := ∀ (st st' : state),
  st =[ c₁ ]=> st' → st =[ c₂ ]=> st'.
```]

예를 들어 프로그램

```coq
c₁ = while X ≠ 1 do
       X := X - 1
     end
```

는 `c₂` `=` `X` `:=` `1`을 근사하지만, `c₂`는 `c₁`을 근사하지 않습니다. `X` `=` `0`일 때 `c₁`은 종료하지 않지만 `c₂`는 종료하기 때문입니다. 두 프로그램이 양방향으로 서로를 근사하면 둘은 동치입니다.
],
  "c₃": linked(60)[```coq
Definition c₃ : com
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
Definition c₄ : com
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Theorem c3_c4_different : ¬ capprox c₃ c₄ ∧ ¬ capprox c₄ c₃.
Proof. (* 여기를 채우세요 *) Admitted.
```],
  "cmin": linked(61)[```coq
Definition cmin : com
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Theorem cmin_minimal : ∀ c, capprox cmin c.
Proof. (* 여기를 채우세요 *) Admitted.
```],
  "zprop": none,
  "zprop_preserving": [
#linked(62)[```coq
Definition zprop (c : com) : Prop
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Theorem zprop_preserving : ∀ c c',
  zprop c → capprox c c' → zprop c'.
Proof. (* 여기를 채우세요 *) Admitted.
☐
```]

```coq
(* 2026-08-24 09:57 *)
```
],
)

#equiv(..side(ids, parts))

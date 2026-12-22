import VersoManual
import SFVerso
import PLF.Equiv.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Equiv: 프로그램 동치" =>
%%%
tag := "Equiv"
file := "Equiv"
number := false
%%%

```coq (links := 1)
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
```

# 시작하기 전에:
%%%
tag := "Equiv-lab10"
file := "Before-You-Get-Started"
number := false
%%%

* 이 권을 위한 새 디렉터리를 만드세요. 이 권의 파일과 _Logical Foundations_의 파일을 같은 디렉터리에 섞어 두지 마세요. 그 결과는 여러분을 기쁘게 하지 않을 것입니다.

  빈 디렉터리에서 시작해 아래 나열한 파일들(그리고 진행하면서 필요한 다른 파일들)을 채워 넣어도 되고, PLF zip 파일 전체를 내려받아 압축을 풀어도 됩니다.

* 새 디렉터리에는 적어도 다음 파일들이 있어야 합니다.

  * `Imp.v` (LF의 것이 아니라 PLF 배포판의 것인지 꼭 확인하세요. 둘은 조금 다릅니다)

  * `Maps.v` (마찬가지)

  * `Equiv.v` (이 파일)

  * 다음 줄이 들어 있는 `_CoqProject`:

    ```coq
    -Q . PLF
    ```

* 다음과 같은 오류가 보인다면…

  ```coq
  Compiled library PLF.Maps (in file .../plf/Maps.vo)
  makes inconsistent assumptions over library Rocq.Init.Logic
  ```

  … 위 단계 중 어딘가가 잘못되었다는 뜻일 수 있습니다. "`make` `clean`"을 실행하면(또는 `.v` 파일과 `_CoqProject` 파일을 제외한 모든 것을 직접 지우면) 도움이 될 수 있습니다.

* VSCoq 확장을 설치한 VSCode를 사용한다면, VSCode에서 새 창을 열고 `Open` `Folder` `>` `plf`를 클릭한 다음 `make`를 실행하면 됩니다. "Cannot find a physical path..." 같은 오류가 난다면, plf를 직접 열지 않았기 때문일 수 있습니다(예를 들어 lf와 plf를 모두 담은 폴더를 열었다든가).

# 연습문제를 풀 때의 조언:
%%%
tag := "Equiv-lab11"
file := "Advice-for-Working-on-Exercises"
number := false
%%%

* 이 장에서 여러분에게 요구하는 Rocq 증명은 대부분 우리가 이미 보여 준 증명과 비슷합니다. 연습문제에 손대기 전에 시간을 들여 우리 증명을 (비형식적으로도, Rocq에서도) 직접 따라가 보고 세부 사항까지 이해했는지 확인하세요. 그러면 수고를 크게 덜 수 있습니다.

* 이제 우리가 다루는 Rocq 증명은 꽤 복잡해서, 이것저것 무작정 시도해 보거나 감에 의존해서는 끝내기가 사실상 불가능합니다. 그 성질이 왜 참인지, 증명이 어떻게 진행될지에 대한 생각을 먼저 갖고 시작해야 합니다. 가장 좋은 방법은 형식적 증명에 착수하기 전에 비형식적 증명을, 적어도 그 개요만이라도 종이에 써 보는 것입니다. 정리가 참이라는 것을 직관적으로 납득시켜 주는 증명이면 됩니다. 아니면 친구를 붙잡고 그 정리가 참이라고 설득해 본 뒤, 그 설명을 형식화해 보세요.

* 자동화를 써서 수고를 줄이세요! 이 장의 증명들은 모든 경우를 명시적으로 다 적으려고 하면 꽤 길어질 수 있습니다.

# 행동 동치
%%%
tag := "Equiv-lab12"
file := "Behavioral-Equivalence"
number := false
%%%

앞 장에서 우리는 아주 단순한 프로그램 변환인 `optimize_0plus` 함수의 정확성을 살펴보았습니다. 그때 다룬 프로그래밍 언어는 변수가 없는 첫 번째 버전의 산술식 언어였기 때문에, 그 설정에서는 프로그램 변환이 정확하다는 것이 무슨 뜻인지 정의하기가 아주 쉬웠습니다. 변환은 언제나 원래 프로그램과 같은 수로 평가되는 프로그램을 내놓아야 합니다.

완전한 Imp 언어, 특히 대입이 있는 언어에 대해 프로그램 변환의 정확성을 이야기하려면, 가변 상태의 역할을 고려해 더 정교한 정확성 개념을 세워야 합니다. 이를 _행동 동치_(behavioral equivalence)라고 부르겠습니다.

예를 들어,

* `X` `+` `2`는 `1` `+` `X` `+` `1`과 행동 동치입니다.

* `X` `-` `X`는 `0`과 행동 동치입니다.

* `(X` `-` `1)` `+` `1`은 `X`와 행동 동치가 _아닙니다_.

## 정의
%%%
tag := "Equiv-lab13"
number := false
%%%

변수가 있는 `aexp`와 `bexp`에 대해서는 우리가 원하는 정의가 분명합니다. 두 `aexp` 또는 두 `bexp`가 모든 상태에서 같은 결과로 평가되면 둘은 "행동 동치"입니다.

```coq (links := 2)
Definition aequiv (a₁ a₂ : aexp) : Prop :=
  ∀ (st : state),
    aeval st a₁ = aeval st a₂.

Definition bequiv (b₁ b₂ : bexp) : Prop :=
  ∀ (st : state),
    beval st b₁ = beval st b₂.
```

다음은 산술식과 불리언 식의 동치에 대한 간단한 예입니다.

```coq (links := 3)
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
```

명령의 경우에는 사정이 조금 더 미묘합니다. "두 명령을 같은 초기 상태에서 시작했을 때 항상 같은 최종 상태로 평가되면 둘은 행동 동치다"라고 간단히 말할 수는 없습니다. 어떤 명령은 어떤 시작 상태에서 실행하면 아예 어떤 최종 상태에서도 종료하지 않기 때문입니다!

대신 필요한 것은 이것입니다. 두 명령은, 어떤 시작 상태가 주어지든 (1) 둘 다 발산하거나 (2) 둘 다 같은 최종 상태에서 종료하면 행동 동치입니다. 이를 간결하게 표현하면 "첫 번째 명령이 어떤 상태에서 종료하면 두 번째 명령도 그 상태에서 종료하고, 그 역도 마찬가지다"가 됩니다.

```coq (links := 4)
Definition cequiv (c₁ c₂ : com) : Prop :=
  ∀ (st st' : state),
    (st =[ c₁ ]=> st') ↔ (st =[ c₂ ]=> st').
```

## 간단한 예
%%%
tag := "Equiv-lab14"
number := false
%%%

명령 동치의 예로, 먼저 `skip`이 관련된 자명한 동치부터 살펴봅시다.

```coq (links := 5)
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
```

### 연습문제: 별 2개, 표준 (skip\_right)
%%%
tag := "Equiv-lab15"
number := false
%%%

명령 _뒤에_ `skip`을 덧붙여도 동치인 프로그램이 됨을 증명하세요.

```coq (links := 6)
Theorem skip_right : ∀ c,
  cequiv
    <{ c; skip }>
    c.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

비슷하게, 다음은 `if` 명령을 최적화하는 간단한 동치입니다.

```coq (links := 7)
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
```

물론 조건이 문자 그대로 `true`인 조건문을 쓰는 프로그래머는 없을 것입니다. (적어도 사람 프로그래머는 말이죠. 컴파일러나 매크로 전처리기는 내부적으로 늘 이런 일을 합니다!) 하지만 조건이 true와 _동치인_ 조건문은 쓸 수도 있습니다.

_정리_: `b`가 `true`와 동치이면, `if` `b` `then` `c₁` `else` `c₂` `end`는 `c₁`과 동치입니다.

_증명_:

* (`→`) 모든 `st`와 `st'`에 대해, `st` `=[` `if` `b` `then` `c₁` `else` `c₂` `end` `]=>` `st'`이면 `st` `=[` `c₁` `]=>` `st'`임을 보여야 합니다.

  `st` `=[` `if` `b` `then` `c₁` `else` `c₂` `end` `]=>` `st'`를 보이는 데 쓰였을 수 있는 규칙, 즉 `E_IfTrue`와 `E_IfFalse`에 대한 경우 분석으로 진행합니다.

  * `st` `=[` `if` `b` `then` `c₁` `else` `c₂` `end` `]=>` `st'`의 유도에서 마지막 규칙이 `E_IfTrue`였다고 합시다. 그러면 `E_IfTrue`의 전제에 의해 `st` `=[` `c₁` `]=>` `st'`를 얻습니다. 이것이 바로 우리가 증명하려던 것입니다.

  * 반면 `st` `=[` `if` `b` `then` `c₁` `else` `c₂` `end` `]=>` `st'`의 유도에서 마지막 규칙이 `E_IfFalse`였다고 합시다. 그러면 `beval` `st` `b` `=` `false`이고 `st` `=[` `c₂` `]=>` `st'`임을 압니다.

    `b`가 `true`와 동치, 즉 모든 `st`에 대해 `beval` `st` `b` `=` `beval` `st` `<{true}>` 임을 떠올려 봅시다. `beval` `st` `<{true}>` `=` `true`이므로, 특히 `beval` `st` `b` `=` `true`라는 뜻입니다. 그런데 `E_IfFalse`는 `beval` `st` `b` `=` `false`를 요구하므로 이는 모순입니다. 따라서 마지막 규칙은 `E_IfFalse`였을 수 없습니다.

* (`<-`) 모든 `st`와 `st'`에 대해, `st` `=[` `c₁` `]=>` `st'`이면 `st` `=[` `if` `b` `then` `c₁` `else` `c₂` `end` `]=>` `st'`임을 보여야 합니다.

  `b`가 `true`와 동치이므로 `beval` `st` `b` = `beval` `st` `<{true}>` = `true`임을 압니다. 이를 `st` `=[` `c₁` `]=>` `st'`라는 가정과 함께 쓰면 `E_IfTrue`를 적용해 `st` `=[` `if` `b` `then` `c₁` `else` `c₂` `end` `]=>` `st'`를 유도할 수 있습니다. ☐

다음은 이 증명의 형식적 버전입니다.

```coq (links := 8)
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
```

### 연습문제: 별 2개, 표준, 특히 유용 (if\_false)
%%%
tag := "Equiv-lab16"
number := false
%%%

```coq (links := 9)
Theorem if_false : ∀ b c₁ c₂,
  bequiv b <{false}> →
  cequiv
    <{ if b then c₁ else c₂ end }>
    c₂.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 3개, 표준 (swap\_if\_branches)
%%%
tag := "Equiv-lab17"
number := false
%%%

`if`의 조건을 부정하면 두 갈래를 맞바꿀 수 있음을 보이세요.

```coq (links := 10)
Theorem swap_if_branches : ∀ b c₁ c₂,
  cequiv
    <{ if b   then c₁ else c₂ end }>
    <{ if ¬ b then c₂ else c₁ end }>.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

`while` 루프에 대해서도 비슷한 정리 한 쌍을 제시할 수 있습니다. 루프 조건이 `false`와 동치인 루프는 `skip`과 동치이고, 루프 조건이 `true`와 동치인 루프는 `while` `true` `do` `skip` `end`(또는 종료하지 않는 다른 어떤 프로그램)와 동치입니다.

이 중 첫 번째 사실은 쉽습니다.

```coq (links := 11)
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
```

### 연습문제: 별 2개, 고급, 선택 (while\_false\_informal)
%%%
tag := "Equiv-lab18"
number := false
%%%

`while_false`의 비형식적 증명을 쓰세요.

`(* 여기를 채우세요 *)`

☐

두 번째 사실을 증명하려면, 루프 조건이 `true`와 동치인 `while` 루프는 결코 종료하지 않는다는 보조 보조정리가 필요합니다.

_보조정리_: `b`가 `true`와 동치이면, `st` `=[` `while` `b` `do` `c` `end` `]=>` `st'`일 수는 없습니다.

_증명_: `st` `=[` `while` `b` `do` `c` `end` `]=>` `st'`라고 가정합시다. 이 가정이 모순으로 이어진다는 것을 `st` `=[` `while` `b` `do` `c` `end` `]=>` `st'`의 유도에 대한 귀납법으로 보이겠습니다. 고려해야 할 경우는 `E_WhileFalse`와 `E_WhileTrue` 두 가지뿐이고, 나머지 경우는 모순입니다.

* `st` `=[` `while` `b` `do` `c` `end` `]=>` `st'`가 `E_WhileFalse` 규칙으로 증명되었다고 합시다. 그러면 가정에 의해 `beval` `st` `b` `=` `false`입니다. 그러나 이는 `b`가 `true`와 동치라는 가정과 모순입니다.

* `st` `=[` `while` `b` `do` `c` `end` `]=>` `st'`가 `E_WhileTrue` 규칙으로 증명되었다고 합시다. 그러면 다음이 성립해야 합니다.

  1\. `beval` `st` `b` `=` `true`이고, 2. `st` `=[` `c` `]=>` `st₀`이면서 `st₀` `=[` `while` `b` `do` `c` `end` `]=>` `st'`인 어떤 `st₀`가 존재합니다. 3. 또한 `st₀` `=[` `while` `b` `do` `c` `end` `]=>` `st'`가 모순으로 이어진다는 귀납 가설이 주어져 있습니다.

  2와 3에 의해 모순을 얻습니다. ☐

```coq (links := 12)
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
```

### 연습문제: 별 2개, 표준, 선택 (while\_true\_nonterm\_informal)
%%%
tag := "Equiv-lab19"
number := false
%%%

보조정리 `while_true_nonterm`이 무슨 뜻인지 말로 설명하세요.

`(* 여기를 채우세요 *)`

☐

### 연습문제: 별 2개, 표준, 특히 유용 (while\_true)
%%%
tag := "Equiv-lab20"
number := false
%%%

다음 정리를 증명하세요. _힌트_: 여기서는 `while_true_nonterm`을 사용하는 것이 좋습니다.

```coq (links := 13)
Theorem while_true : ∀ b c,
  bequiv b <{true}>  →
  cequiv
    <{ while b do c end }>
    <{ while true do skip end }>.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

`while` 명령에 관한 더 흥미로운 사실은, 루프 본문을 몇 번이든 "펼쳐도" 의미가 바뀌지 않는다는 것입니다.

루프 펼치기는 실제 컴파일러라면 어디서나 쓰는 중요한 변환이므로, 그 정확성은 단순히 학문적인 관심거리 이상입니다!

```coq (links := 14)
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
```

### 연습문제: 별 2개, 표준, 선택 (seq\_assoc)
%%%
tag := "Equiv-lab21"
number := false
%%%

```coq (links := 15)
Theorem seq_assoc : ∀ c₁ c₂ c₃,
  cequiv <{(c₁;c₂);c₃}> <{c₁;(c₂;c₃)}>.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

대입이 관련된 프로그램 성질을 증명할 때, 우리가 프로그램 상태의 동등성을 외연적으로 다루고 있다는 사실(예를 들어 `x` `!->` `m` `x` `;` `m`과 `m`은 같은 맵입니다)이 요긴하게 쓰입니다.

```coq (links := 16)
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
```

### 연습문제: 별 2개, 표준, 특히 유용 (assign\_aequiv)
%%%
tag := "Equiv-lab22"
number := false
%%%

```coq (links := 17)
Theorem assign_aequiv : ∀ (X : string) (a : aexp),
  aequiv <{ X }> a →
  cequiv <{ skip }> <{ X := a }>.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준, 선택 (equiv\_classes)
%%%
tag := "Equiv-lab23"
number := false
%%%

다음 프로그램들 가운데 Imp에서 서로 동치인 것끼리 묶으세요. 답은 리스트의 리스트로 제시해야 하며, 각 하위 리스트는 서로 동치인 프로그램들의 묶음 하나를 나타냅니다. 예를 들어 프로그램 (a)부터 (h)까지는 모두 서로 동치이지만 (i)와는 동치가 아니라고 생각한다면, 답은 다음과 같은 모양이어야 합니다.

```coq
[ [prog_a;prog_b;prog_c;prog_d;prog_e;prog_f;prog_g;prog_h] ;
  [prog_i] ]
```

답은 아래의 `equiv_classes` 정의에 적으세요.

```coq (links := 18)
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
```

# 행동 동치의 성질
%%%
tag := "Equiv-lab24"
file := "Properties-of-Behavioral-Equivalence"
number := false
%%%

다음으로 프로그램 동치의 몇 가지 기본적인 성질을 살펴봅니다.

## 동치 관계로서의 행동 동치
%%%
tag := "Equiv-lab25"
number := false
%%%

먼저 `aexps`, `bexps`, `com`에 대한 동치가 정말로 _동치 관계_인지, 즉 반사적이고 대칭적이며 추이적인지 확인해 봅시다. 증명은 모두 쉽습니다.

```coq (links := 19)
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
```

## 합동으로서의 행동 동치
%%%
tag := "Equiv-lab26"
number := false
%%%

덜 자명하지만, 행동 동치는 _합동_(congruence)이기도 합니다. 즉, 두 하위 프로그램이 동치이면 그것들을 품고 있는 더 큰 프로그램들도 동치입니다.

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

(여기서 추론 규칙 표기법을 쓰는 것은 귀납적 정의의 일부로서가 아니라, 몇 가지 타당한 함의를 읽기 좋은 형태로 적기 위해서일 뿐임에 유의하세요. 이 함의들은 아래에서 증명합니다.)

이런 합동 성질이 왜 중요한지는 다음 절에서(`fold_constants_com_sound`의 증명에서) 구체적인 예로 보게 됩니다. 하지만 핵심은, 합동 성질 덕분에 큰 프로그램의 작은 부분을 그와 동치인 작은 부분으로 바꾸고도, 바뀌지 않은 부분에 대해 명시적으로 증명하지 _않고_ 두 큰 프로그램 전체가 동치임을 알 수 있다는 것입니다. 즉, 큰 프로그램에 작은 변경을 가할 때의 "증명 부담"은 프로그램의 크기가 아니라 변경의 크기에 비례합니다!

```coq (links := 20)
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
```

루프에 대한 합동 성질은 귀납법이 필요하기 때문에 조금 더 흥미롭습니다.

_정리_: 동치는 `while`에 대해 합동입니다. 즉, `b`가 `b'`와 동치이고 `c`가 `c'`와 동치이면, `while` `b` `do` `c` `end`는 `while` `b'` `do` `c'` `end`와 동치입니다.

_증명_: `b`가 `b'`와 동치이고 `c`가 `c'`와 동치라고 합시다. 모든 `st`와 `st'`에 대해, `st` `=[` `while` `b` `do` `c` `end` `]=>` `st'`일 때 그리고 그때에만 `st` `=[` `while` `b'` `do` `c'` `end` `]=>` `st'`임을 보여야 합니다. 두 방향을 따로 살펴봅니다.

* (`→`) `st` `=[` `while` `b` `do` `c` `end` `]=>` `st'`의 유도에 대한 귀납법으로, `st` `=[` `while` `b` `do` `c` `end` `]=>` `st'`이면 `st` `=[` `while` `b'` `do` `c'` `end` `]=>` `st'`임을 보입니다. 자명하지 않은 경우는 유도의 마지막 규칙이 `E_WhileFalse`이거나 `E_WhileTrue`인 경우뿐입니다.

  * `E_WhileFalse`: 이 경우 규칙의 형태로부터 `beval` `st` `b` `=` `false`와 `st` `=` `st'`를 얻습니다. 그런데 `b`와 `b'`가 동치이므로 `beval` `st` `b'` `=` `false`이고, 따라서 `E_WhileFalse`를 적용할 수 있어 원하던 대로 `st` `=[` `while` `b'` `do` `c'` `end` `]=>` `st'`를 얻습니다.

  * `E_WhileTrue`: 이번에는 규칙의 형태로부터 `beval` `st` `b` `=` `true`를 얻고, 어떤 상태 `st'0`에 대해 `st` `=[` `c` `]=>` `st'0`과 `st'0` `=[` `while` `b` `do` `c` `end` `]=>` `st'`를 얻으며, 귀납 가설 `st'0` `=[` `while` `b'` `do` `c'` `end` `]=>` `st'`도 얻습니다.

    `c`와 `c'`가 동치이므로 `st` `=[` `c'` `]=>` `st'0`임을 압니다. 또 `b`와 `b'`가 동치이므로 `beval` `st` `b'` `=` `true`입니다. 이제 `E_WhileTrue`를 적용할 수 있어 원하던 대로 `st` `=[` `while` `b'` `do` `c'` `end` `]=>` `st'`를 얻습니다.

* (`<-`) 비슷합니다. ☐

```coq (links := 21)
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
```

### 연습문제: 별 3개, 표준, 선택 (CSeq\_congruence)
%%%
tag := "Equiv-lab27"
number := false
%%%

```coq (links := 22)
Theorem CSeq_congruence : ∀ c₁ c₁' c₂ c₂',
  cequiv c₁ c₁' → cequiv c₂ c₂' →
  cequiv <{ c₁;c₂ }> <{ c₁';c₂' }>.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 3개, 표준 (CIf\_congruence)
%%%
tag := "Equiv-lab28"
number := false
%%%

```coq (links := 23)
Theorem CIf_congruence : ∀ b b' c₁ c₁' c₂ c₂',
  bequiv b b' → cequiv c₁ c₁' → cequiv c₂ c₂' →
  cequiv <{ if b then c₁ else c₂ end }>
         <{ if b' then c₁' else c₂' end }>.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

예를 들어, 다음은 두 프로그램과 이 합동 정리들을 이용해 두 프로그램이 동치임을 보이는 증명입니다…

```coq (links := 24)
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
```

### 연습문제: 별 3개, 고급 (not\_congr)
%%%
tag := "Equiv-lab29"
number := false
%%%

우리는 `cequiv` 관계가 명령에 대해 동치 관계이면서 합동임을 보였습니다. 동치 관계이지만 합동은 _아닌_ 명령 위의 관계를 생각해 낼 수 있나요? 그 관계를 (형식적으로) 적고, 그것이 동치 관계라는 비형식적 증명의 개요와 함께 합동이 아님을 보이는 반례를 제시하세요.

```coq (links := 25)
(* 여기를 채우세요 *)
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_not_congr : option (nat×string) := None.
☐
```

# 프로그램 변환
%%%
tag := "Equiv-lab30"
file := "Program-Transformations"
number := false
%%%

_프로그램 변환_(program transformation)이란 프로그램을 입력으로 받아 수정된 프로그램을 출력으로 내놓는 함수입니다. 상수 접기 같은 컴파일러 최적화가 대표적인 예이지만, 그 밖에도 많은 예가 있습니다.

프로그램 변환이 원래 프로그램의 행동을 보존하면 그 변환은 _건전하다_고 합니다.

```coq (links := 26)
Definition atrans_sound (atrans : aexp → aexp) : Prop :=
  ∀ (a : aexp),
    aequiv a (atrans a).

Definition btrans_sound (btrans : bexp → bexp) : Prop :=
  ∀ (b : bexp),
    bequiv b (btrans b).

Definition ctrans_sound (ctrans : com → com) : Prop :=
  ∀ (c : com),
    cequiv c (ctrans c).
```

## 상수 접기 변환
%%%
tag := "Equiv-lab31"
number := false
%%%

식에 변수 참조가 하나도 없으면 그 식은 _상수_라고 합니다.

상수 접기(constant folding)는 상수 식을 찾아 그 값으로 바꾸는 최적화입니다.

```coq (links := 27)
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
```

이 버전의 상수 접기는 자명한 덧셈을 없애는 것(예를 들어 `0` `+` `X`를 그냥 `X`로 재작성하는 것) 같은 다른 "뻔한" 일은 하지 않는다는 점에 유의하세요. 단순하게 하려고 최적화 하나에만 집중하는 것입니다.

식을 단순화하는 다른 방법들을 포함시키는 것도 어렵지 않습니다. 정의와 증명이 길어질 뿐입니다. 그중 몇 가지는 연습문제에서 다룹니다.

```coq (links := 28)
Example fold_aexp_ex₂ :
  fold_constants_aexp <{ X - ((0 × 6) + Y) }> = <{ X - (0 + Y) }>.
Proof. reflexivity. Qed.
```

`fold_constants_aexp`를 (`BEq`, `BNeq`, `BLe` 경우에서) `bexp`로 끌어올릴 수 있을 뿐 아니라, 상수인 _불리언_ 식도 찾아내 그 자리에서 평가할 수 있습니다.

```coq (links := 29)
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
```

명령에서 상수를 접으려면, 그 안에 들어 있는 모든 식에 알맞은 접기 함수를 적용하기만 하면 됩니다.

```coq (links := 30)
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
```

## 상수 접기의 건전성
%%%
tag := "Equiv-lab32"
number := false
%%%

이제 우리가 한 일이 올바르다는 것을 보여야 합니다.

산술식에 대한 증명은 다음과 같습니다.

```coq (links := 31)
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
```

### 연습문제: 별 3개, 표준, 선택 (fold\_bexp\_Eq\_informal)
%%%
tag := "Equiv-lab33"
number := false
%%%

다음은 불리언 식 상수 접기의 건전성 논증 가운데 `BEq` 경우에 대한 비형식적 증명입니다. 주의 깊게 읽고 뒤따르는 형식적 증명과 비교해 보세요. 그런 다음 형식적 증명의 `BLe` 경우를 (가능하면 `BEq` 경우를 보지 말고) 채우세요.

_정리_: 불리언 식에 대한 상수 접기 함수 `fold_constants_bexp`는 건전합니다.

_증명_: 모든 불리언 식 `b`에 대해 `b`가 `fold_constants_bexp` `b`와 동치임을 보여야 합니다. `b`에 대한 귀납법으로 진행합니다. 여기서는 `b`가 `a₁` `=` `a₂` 꼴인 경우만 보이겠습니다.

이 경우 다음을 보여야 합니다.

```coq
  beval st <{ a₁ = a₂ }>
= beval st (fold_constants_bexp <{ a₁ = a₂ }>).
```

고려할 경우는 두 가지입니다.

* 먼저, 어떤 `n₁`과 `n₂`에 대해 `fold_constants_aexp` `a₁` `=` `ANum` `n₁`이고 `fold_constants_aexp` `a₂` `=` `ANum` `n₂`라고 합시다.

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

* 그렇지 않다면 `fold_constants_aexp` `a₁`과 `fold_constants_aexp` `a₂` 중 하나는 상수가 아닙니다. 이 경우 다음을 보여야 합니다.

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

```coq (links := 32)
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
```

### 연습문제: 별 3개, 표준 (fold\_constants\_com\_sound)
%%%
tag := "Equiv-lab34"
number := false
%%%

다음 증명에서 `while` 경우를 완성하세요.

```coq (links := 33)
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
```

## (0 + n) 제거의 건전성 다시 보기
%%%
tag := "Equiv-lab35"
number := false
%%%

### 연습문제: 별 4개, 표준, 선택 (optimize\_0plus\_var)
%%%
tag := "Equiv-lab36"
number := false
%%%

_Logical Foundations_의 [Imp](../lf/Imp/) 장에 나온 `optimize_0plus`의 정의를 떠올려 봅시다.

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

이 함수는 상태가 없는 옛 버전의 `aexp`에 대해 정의되어 있다는 점에 유의하세요.

변수를 (건드리지 않고 그대로 두는 방식으로) 처리하는 이 함수의 새 버전을 작성하고, `bexp`와 명령에 대해서도 비슷한 함수를 작성하세요.

```coq
optimize_0plus_aexp
optimize_0plus_bexp
optimize_0plus_com
```

```coq (links := 34)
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
```

`fold_constants_×`에 대해 했던 것처럼, 이 세 함수가 건전함을 증명하세요. `optimize_0plus_com`의 증명에서는 꼭 합동 보조정리를 사용하세요. 그렇지 않으면 증명이 _길어집니다_!

```coq (links := 35)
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
```

마지막으로, 먼저 (`fold_constants_com`을 써서) 상수를 접은 다음 (`optimize_0plus_com`을 써서) `0` `+` `n` 항을 제거하는, 명령에 대한 복합 최적화기를 정의해 봅시다.

```coq (links := 36)
Definition optimizer (c : com) := optimize_0plus_com (fold_constants_com c).
```

이 최적화기가 건전함을 증명하세요.

```coq (links := 37)
Theorem optimizer_sound :
  ctrans_sound optimizer.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

# 동치가 아님을 증명하기
%%%
tag := "Equiv-lab37"
file := "Proving-Inequivalence"
number := false
%%%

다음으로 동치가 _아닌_ 프로그램을 몇 가지 살펴봅시다.

`c₁`이

```coq
X := a₁; Y := a₂
```

꼴의 명령이고, `c₂`가

```coq
X := a₁; Y := a₂'
```

명령이라고 합시다. 여기서 `a₂'`은 `a₂`에 나오는 모든 `X`를 `a₁`으로 치환해 만든 식입니다.

예를 들어 `c₁`과 `c₂`는 다음과 같을 수 있습니다.

```coq
c₁  =  (X := 42 + 53;
        Y := Y + X)
c₂  =  (X := 42 + 53;
        Y := Y + (42 + 53))
```

분명히 이 _특정한_ `c₁`과 `c₂`는 동치입니다. 일반적으로도 그럴까요?

곧 그렇지 않다는 것을 보게 되겠지만, 지금 잠시 멈추고 반례를 스스로 찾을 수 있는지 시도해 볼 만합니다.

좀 더 형식적으로, 다음은 다른 식 `a` 안에 나오는 주어진 변수 `x`를 모두 산술식 `u`로 치환하는 함수입니다.

```coq (links := 38)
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
```

그리고 다음은 우리가 관심을 두는 성질로, 위에서 설명한 명령 `c₁`과 `c₂`가 언제나 동치라는 주장을 나타냅니다.

```coq (links := 39)
Definition subst_equiv_property : Prop := ∀ x₁ x₂ a₁ a₂,
  cequiv <{ x₁ := a₁; x₂ := a₂ }>
         <{ x₁ := a₁; x₂ := subst_aexp x₁ a₁ a₂ }>.
```

안타깝게도 이 성질은 언제나 성립하지는 _않습니다_.

반례는 다음과 같습니다.

```coq
X := X + 1; Y := X
```

치환을 수행하면 다음을 얻는데,

```coq
X := X + 1; Y := X + 1
```

이는 분명히 동치가 아닙니다.

```coq (links := 40)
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
```

## 연습문제: 별 4개, 표준, 선택 (better\_subst\_equiv)
%%%
tag := "Equiv-lab38"
number := false
%%%

위에서 염두에 두었던 동치가 완전히 터무니없는 것은 아니었습니다. 사실 거의 맞았습니다. 올바르게 만들려면 첫 번째 대입문의 우변에 변수 `X`가 나오는 경우만 제외하면 됩니다.

```coq (links := 41)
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
```

`var_not_used_in_aexp`를 사용해 `subst_equiv_property`의 올바른 버전을 형식화하고 증명하세요.

```coq
(* 여기를 채우세요 *)
☐
```

## 연습문제: 별 3개, 표준 (inequiv\_exercise)
%%%
tag := "Equiv-lab39"
number := false
%%%

무한 루프가 `skip`과 동치가 아님을 증명하세요.

```coq (links := 42)
Theorem inequiv_exercise:
  ¬ cequiv <{ while true do skip end }> <{ skip }>.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

# 확장 연습문제: 비결정적 Imp
%%%
tag := "Equiv-lab40"
file := "Extended-Exercise-Nondeterministic-Imp"
number := false
%%%

(`Imp` 장의 정리 `ceval_deterministic`에서) 보았듯이 Imp의 평가 관계는 결정적입니다. 하지만 많은 실제 프로그래밍 언어에서 _비_결정성은 정의의 중요한 부분입니다. 예를 들어 (C와 그 친척 언어 같은) 많은 명령형 언어에서는 함수 인자를 평가하는 순서가 명시되어 있지 않습니다. 그래서 프로그램 조각

```coq
x = 0;
f(++x, x)
```

는 컴파일러가 순서를 어떻게 정하느냐에 따라 `f`를 인자 `(1,` `0)`으로 호출할 수도 있고 `(1,` `1)`로 호출할 수도 있습니다. 이는 프로그래머에게 조금 헷갈릴 수 있지만, 컴파일러 작성자에게는 유용한 자유를 줍니다.

이 연습문제에서는 Imp에 간단한 비결정적 명령을 추가하고, 이 변경이 프로그램 동치에 어떤 영향을 주는지 살펴봅니다. 새 명령의 구문은 `HAVOC` `X`이며, 여기서 `X`는 식별자입니다. `HAVOC` `X`를 실행하면 변수 `X`에 _임의의_ 수가 비결정적으로 대입됩니다. 예를 들어 다음 프로그램을 실행한 뒤에는

```coq
HAVOC Y;
Z := Y × 2
```

`Y`의 값은 어떤 수든 될 수 있고, `Z`의 값은 `Y`의 두 배입니다(따라서 `Z`는 항상 짝수입니다). 결과의 _확률_에 대해서는 아무것도 말하지 않는다는 점에 유의하세요. 이 비결정적 코드를 실행한 뒤 일어날 수 있는 서로 다른 결과가 (무한히) 많다는 것만 말할 뿐입니다.

어떤 의미에서 `HAVOC`을 수행한 변수는 C 같은 저수준 언어의 초기화되지 않은 변수에 대략 대응합니다. `HAVOC` 뒤에 그 변수는 고정되었지만 임의인 수를 담고 있습니다. 언어 정의에 들어 있는 비결정성의 원천은 대부분, 프로그래머가 어느 쪽이 선택되든 신경 쓰지 않기 때문에 존재합니다(그래서 더 빨리 실행될 쪽을 컴파일러가 고르도록 열어 두는 것이 좋습니다).

이 새 언어를 _Himp_("`HAVOC`으로 확장한 Imp")라고 부르겠습니다.

```coq (links := 43)
Module Himp.
```

Himp를 형식화하기 위해, 먼저 명령의 정의에 절 하나를 추가합니다.

```coq (links := 44)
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
```

## 연습문제: 별 2개, 표준 (himp\_ceval)
%%%
tag := "Equiv-lab41"
number := false
%%%

이제 연산 의미론을 확장해야 합니다. 아래에 큰 걸음 의미론을 명세하는 `ceval` 관계의 틀을 마련해 두었습니다. `HAVOC` 명령의 행동을 형식화하려면 `ceval`의 정의에 어떤 규칙(들)을 추가해야 할까요?

```coq (links := 45)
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
```

점검 삼아, 여러분의 정의에 대해 다음 주장들을 증명할 수 있어야 합니다.

```coq (links := 46)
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
```

마지막으로, 앞에서 본 명령 동치의 정의를 다시 적습니다.

```coq (links := 47)
Definition cequiv (c₁ c₂ : com) : Prop := ∀ st st' : state,
  st =[ c₁ ]=> st' ↔ st =[ c₂ ]=> st'.
```

이 정의를 적용해 몇몇 비결정적 프로그램이 동치임 또는 동치가 아님을 증명해 봅시다.

## 연습문제: 별 3개, 표준 (havoc\_swap)
%%%
tag := "Equiv-lab42"
number := false
%%%

다음 두 프로그램은 동치일까요?

```coq (links := 48)
Definition pXY :=
  <{ havoc X ; havoc Y }>.

Definition pYX :=
  <{ havoc Y; havoc X }>.
```

동치라고 생각한다면 그것을 증명하세요. 동치가 아니라고 생각한다면 그것을 증명하세요.

```coq (links := 49)
Theorem pXY_cequiv_pYX :
  cequiv pXY pYX ∨ ¬cequiv pXY pYX.
Proof.
  (* 힌트: 어느 시점에서 t_update_permute를 쓰고 싶을 수 있는데,
     그러면 아마 X ≠ Y가 가설로 남을 것입니다.
     이것은 discriminate로 해결할 수 있습니다. *)
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 4개, 표준, 선택 (havoc\_copy)
%%%
tag := "Equiv-lab43"
number := false
%%%

다음 두 프로그램은 동치일까요?

```coq (links := 50)
Definition ptwice :=
  <{ havoc X; havoc Y }>.

Definition pcopy :=
  <{ havoc X; Y := X }>.
```

동치라고 생각한다면 그것을 증명하세요. 동치가 아니라고 생각한다면 그것을 증명하세요. (힌트: `assert` 택틱이 유용할 수 있습니다.)

```coq (links := 51)
Theorem ptwice_cequiv_pcopy :
  cequiv ptwice pcopy ∨ ¬cequiv ptwice pcopy.
Proof. (* 여기를 채우세요 *) Admitted.
☐
```

여기서 사용하는 프로그램 동치의 정의는 영원히 루프를 돌 수도 있는 프로그램에 대해 미묘한 결과를 낳습니다. `cequiv`가 말하는 것은 동치인 두 프로그램의 가능한 _종료_ 결과들의 집합이 같다는 것입니다. 그런데 Himp처럼 비결정성이 있는 언어에서는 어떤 프로그램은 항상 종료하고, 어떤 프로그램은 항상 발산하며, 어떤 프로그램은 비결정적으로 어떤 실행에서는 종료하고 다른 실행에서는 발산할 수 있습니다. 다음 연습문제의 마지막 부분이 이 현상을 보여 줍니다.

## 연습문제: 별 4개, 고급 (p1\_p2\_term)
%%%
tag := "Equiv-lab44"
number := false
%%%

다음 명령들을 생각해 봅시다.

```coq (links := 52)
Definition p₁ : com :=
  <{ while ¬ (X = 0) do
       havoc Y;
       X := X + 1
     end }>.

Definition p₂ : com :=
  <{ while ¬ (X = 0) do
       skip
     end }>.
```

직관적으로 `p₁`과 `p₂`는 종료 행동이 같습니다. 둘 다 영원히 루프를 돌거나, 시작한 상태와 같은 상태에서 종료합니다. `p₁`과 `p₂`의 종료 행동은 각각 다음 보조정리들로 포착할 수 있습니다.

```coq (links := 53)
Lemma p1_may_diverge : ∀ st st', st X ≠ 0 →
  ¬ st =[ p₁ ]=> st'.
Proof. (* 여기를 채우세요 *) Admitted.

Lemma p2_may_diverge : ∀ st st', st X ≠ 0 →
  ¬ st =[ p₂ ]=> st'.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 4개, 고급 (p1\_p2\_equiv)
%%%
tag := "Equiv-lab45"
number := false
%%%

이 두 보조정리를 사용해 `p₁`과 `p₂`가 실제로 동치임을 증명하세요.

```coq (links := 54)
Theorem p1_p2_equiv : cequiv p₁ p₂.
Proof. (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 4개, 고급 (p3\_p4\_inequiv)
%%%
tag := "Equiv-lab46"
number := false
%%%

다음 프로그램들이 동치가 _아님_을 증명하세요. (힌트: `p₃`이 종료할 때 `Z`의 값은 무엇이어야 할까요? `p₄`는 어떨까요?)

```coq (links := 55)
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
```

## 연습문제: 별 5개, 고급, 선택 (p5\_p6\_equiv)
%%%
tag := "Equiv-lab47"
number := false
%%%

다음 명령들이 동치임을 증명하세요. (힌트: 앞에서 말했듯이 Himp에 대한 `cequiv`의 정의는 가능한 종료 구성들의 집합만 고려합니다. 즉, 두 프로그램은 같은 시작 상태 `st`가 주어졌을 때 가능한 종료 상태들의 집합이 두 프로그램에서 같을 때 그리고 그때에만 동치입니다. `p₅`가 종료한다면 최종 상태는 무엇이어야 할까요? 거꾸로, `p₅`를 항상 종료하게 만들 수 있을까요?)

```coq (links := 56)
Definition p₅ : com :=
  <{ while X ≠ 1 do
       havoc X
     end }>.

Definition p₆ : com :=
  <{ X := 1 }>.

Theorem p5_p6_equiv : cequiv p₅ p₆.
Proof. (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 57)
End Himp.
```

# 추가 연습문제
%%%
tag := "Equiv-lab48"
file := "Additional-Exercises"
number := false
%%%

## 연습문제: 별 3개, 표준, 선택 (swap\_noninterfering\_assignments)
%%%
tag := "Equiv-lab49"
number := false
%%%

(힌트: 어떻게 접근하느냐에 따라 이 문제에서는 `functional_extensionality`를 명시적으로 사용해야 할 수도 있고 아닐 수도 있습니다.)

```coq (links := 58)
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
```

## 연습문제: 별 4개, 표준, 선택 (for\_while\_equiv)
%%%
tag := "Equiv-lab50"
number := false
%%%

이 연습문제는 [Imp](../lf/Imp/) 장의 선택 연습문제 `add_for_loop`를 확장한 것입니다. 그 연습문제에서는 명령 언어에 C 스타일의 `for` 루프를 추가하라고 했습니다. 다음 명령이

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

## 연습문제: 별 4개, 고급, 선택 (capprox)
%%%
tag := "Equiv-lab51"
number := false
%%%

이 연습문제에서는 프로그램 동치의 비대칭적 변형인 _프로그램 근사_(program approximation)를 정의합니다. 프로그램 `c₁`이 종료하는 모든 초기 상태에 대해 `c₂`도 종료하고 같은 최종 상태를 내놓을 때, 프로그램 `c₁`이 프로그램 `c₂`를 _근사한다_고 합니다. 형식적으로 프로그램 근사는 다음과 같이 정의됩니다.

```coq (links := 59)
Definition capprox (c₁ c₂ : com) : Prop := ∀ (st st' : state),
  st =[ c₁ ]=> st' → st =[ c₂ ]=> st'.
```

예를 들어 프로그램

```coq
c₁ = while X ≠ 1 do
       X := X - 1
     end
```

는 `c₂` `=` `X` `:=` `1`을 근사하지만, `c₂`는 `c₁`을 근사하지 않습니다. `X` `=` `0`일 때 `c₁`은 종료하지 않지만 `c₂`는 종료하기 때문입니다. 두 프로그램이 양방향으로 서로를 근사하면 둘은 동치입니다.

어느 쪽도 다른 쪽을 근사하지 않는 두 프로그램 `c₃`과 `c₄`를 찾으세요.

```coq (links := 60)
Definition c₃ : com
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
Definition c₄ : com
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Theorem c3_c4_different : ¬ capprox c₃ c₄ ∧ ¬ capprox c₄ c₃.
Proof. (* 여기를 채우세요 *) Admitted.
```

다른 모든 프로그램을 근사하는 프로그램 `cmin`을 찾으세요.

```coq (links := 61)
Definition cmin : com
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Theorem cmin_minimal : ∀ c, capprox cmin c.
Proof. (* 여기를 채우세요 *) Admitted.
```

마지막으로, 프로그램 근사에 의해 (왼쪽에서 오른쪽으로 갈 때) 보존되는 자명하지 않은 성질을 찾으세요.

```coq (links := 62)
Definition zprop (c : com) : Prop
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Theorem zprop_preserving : ∀ c c',
  zprop c → capprox c c' → zprop c'.
Proof. (* 여기를 채우세요 *) Admitted.
☐
```

```coq
(* 2026-08-24 09:57 *)
```

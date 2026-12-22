import VersoManual
import SFVerso
import PLF.UseTactics.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "UseTactics: Tactic Library for Rocq: 부드러운 입문" =>
%%%
tag := "UseTactics"
file := "UseTactics"
number := false
%%%

```coq
(* 이 장은 Arthur Chargueraud 가 쓰고 관리합니다 *)
```

Rocq에는 `reflexivity`, `intros`, `inversion` 등 여러 내장 택틱이 들어 있습니다. 이 택틱들만으로도 증명을 해 나갈 수는 있지만, 더 강력한 택틱을 갖추고 작업하면 생산성을 크게 높일 수 있습니다. 이 장에서는 이런 유용한 택틱 몇 가지를 설명합니다. 이 택틱들은 여러 가지 이유로 아직 Rocq에 기본으로 들어 있지 않으며, `LibTactics.v` 파일에 정의되어 있습니다.

```coq (links := 1)
Set Warnings "-notation-overridden,-parsing,-deprecated-hint-without-locality".

From Stdlib Require Import Arith.

From PLF Require Maps.
From PLF Require Stlc.
From PLF Require Types.
From PLF Require Smallstep.
From PLF Require LibTactics.
From PLF Require Equiv.
From PLF Require References.
From PLF Require Hoare.
From PLF Require Sub.

Import LibTactics.
```

참고: SSReflect 역시 강력한 택틱을 제공하는 패키지입니다. "LibTactics" 라이브러리는 두 가지 점에서 "SSReflect"와 다릅니다.

* "SSReflect"는 주로 수학 정리를 증명하려고 개발된 반면, "LibTactics"는 주로 프로그래밍 언어에 관한 정리를 증명하려고 개발되었습니다. 특히 "LibTactics"는 "SSReflect" 패키지에 대응하는 것이 없는 유용한 택틱을 여럿 제공합니다.

* "SSReflect"는 택틱을 표현하는 방식 자체를 완전히 새로 설계한 반면, "LibTactics"는 대체로 Rocq 택틱의 전통적인 표현 방식을 따르면서 택틱 몇 가지를 더해 줄 뿐입니다. 그래서 "LibTactics"가 "SSReflect"보다 처음 시작하기에는 아마 더 쉬울 것입니다.

이 장은 "LibTactics" 라이브러리에서 가장 유용한 기능을 중심으로 한 튜토리얼입니다. "LibTactics"의 모든 기능을 소개하려는 것은 아닙니다. 택틱의 자세한 명세는 소스 파일 `LibTactics.v`에서 볼 수 있습니다. 그 밖의 문서와 데모는 [https://www.chargueraud.org/softs/tlc/](https://www.chargueraud.org/softs/tlc/)에 있습니다.

이 튜토리얼에서는 "Software Foundations" 과정의 핵심 장들에서 가져온 예제로 택틱을 소개합니다. 한 택틱을 쓰는 여러 가지 방법을 보여 주기 위해, 주어진 목표를 복제하는 택틱을 사용합니다. 정확히 말하면 `dup`은 현재 목표의 사본을 두 개 만들고, `dup` `n`은 사본을 `n`개 만듭니다.

# 이름 붙이기와 inversion 수행을 위한 택틱
%%%
tag := "UseTactics-lab641"
file := "Tactics-for-Naming-and-Performing-Inversion"
number := false
%%%

이 절에서는 다음 택틱을 소개합니다.

* `introv`: 가설에 더 효율적으로 이름을 붙이는 택틱

* `inverts`: `inversion` 택틱을 개선한 택틱

## `introv` 택틱
%%%
tag := "UseTactics-lab642"
number := false
%%%

```coq (links := 2)
Module IntrovExamples.

Import Maps.
Import Imp.
Import Equiv.
Import Stlc.
```

`introv` 택틱은 정리의 변수를 자동으로 도입하고, 관련된 가설에는 명시적으로 이름을 붙일 수 있게 해 줍니다. 다음 예제에서 결정성 진술에 등장하는 변수 `c`, `st`, `st₁`, `st₂`에는 따로 이름을 붙일 필요가 없습니다. 보조정리의 진술에서 이미 이름이 주어졌기 때문입니다. 반면 두 가설에는 이름을 붙여 주는 것이 좋으므로, 각각 `E₁`과 `E₂`라고 이름 붙입니다.

```coq (links := 3)
Theorem ceval_deterministic: ∀ c st st₁ st₂,
  st =[ c ]=> st₁ →
  st =[ c ]=> st₂ →
  st₁ = st₂.
Proof.
  introv E₁ E₂. (* 원래는 intros c st st1 st2 E1 E2 *)
Abort.
```

이름 붙일 가설이 없을 때는 `introv`를 인자 없이 호출하면 됩니다.

```coq (links := 4)
Theorem dist_exists_or : ∀ (X:Type) (P Q : X → Prop),
  (∃ x, P x ∨ Q x) ↔ (∃ x, P x) ∨ (∃ x, Q x).
Proof.
  introv. (* 원래는 intros X P Q *)
Abort.
```

`introv` 택틱은 `∀`와 `→`가 번갈아 나오는 진술에도 쓸 수 있습니다.

```coq (links := 5)
Theorem ceval_deterministic': ∀ c st st₁,
  (st =[ c ]=> st₁) →
  ∀ st₂,
  (st =[ c ]=> st₂) →
  st₁ = st₂.
Proof.
  introv E₁ E₂. (* 원래는 intros c st st1 E1 st2 E2 *)
Abort.
```

`intros`의 인자와 마찬가지로 `introv`의 인자도 구조화된 패턴일 수 있습니다.

```coq (links := 6)
Theorem exists_impl: ∀ X (P : X → Prop) (Q : Prop) (R : Prop),
  (∀ x, P x → Q) →
  ((∃ x, P x) → Q).
Proof.
  introv [x H₂]. eauto.
  (* intros X P Q R H1 [x H2]. 와 같고, 이는 다시
     intros X P Q R H1 H2. destruct H2 as [x H2]. 를 줄인 것 *)
Qed.
```

참고: `introv` 택틱은 가설을 드러내기 위해 정의를 펼쳐야 하는 경우에도 동작합니다.

```coq (links := 7)
End IntrovExamples.
```

## `inverts` 택틱
%%%
tag := "UseTactics-lab643"
number := false
%%%

```coq (links := 8)
Module InvertsExamples.
Import Maps.
Import Imp.
Import Equiv.
```

Rocq의 `inversion` 택틱은 세 가지 이유로 그다지 만족스럽지 않습니다. 첫째, 등식을 잔뜩 만들어 내는데, 보통은 이것들을 `subst`로 치환해 없애고 싶어집니다. 둘째, 가설에 의미 없는 이름을 붙입니다. 셋째, 대부분의 경우 가설은 inversion을 한 뒤에는 더 이상 필요 없는데도, `inversion` `H`를 호출해도 문맥에서 `H`가 지워지지 않습니다. `inverts` 택틱은 이 세 가지 문제를 모두 해결합니다. 이 택틱은 `inversion` 택틱 대신 쓰도록 만든 것입니다.

다음 예제는 `inverts` `H` 택틱이 대체로 `inversion` `H`처럼 동작하되, `inversion`이 만들어 내는 자명한 등식을 없애기 위해 치환을 몇 번 수행한다는 점만 다르다는 것을 보여 줍니다.

```coq (links := 9)
Theorem skip_left: ∀ c,
  cequiv <{skip; c}> c.
Proof.
  introv. split; intros H.
  dup. (* 비교를 위해 목표를 복제함 *)
  (* 원래는... *)
  - inversion H. subst. inversion H₂. subst. assumption.
  (* 이제는... *)
  - inverts H. inverts H₂. assumption.
Abort.
```

조금 더 흥미로운 예제가 이어집니다.

```coq (links := 10)
Theorem ceval_deterministic: ∀ c st st₁ st₂,
  st =[ c ]=> st₁  →
  st =[ c ]=> st₂ →
  st₁ = st₂.
Proof.
  introv E₁ E₂. generalize dependent st₂.
  induction E₁; intros st₂ E₂.
  admit. admit. (* 기본적인 경우 몇 개는 건너뜀 *)
  dup. (* 비교를 위해 목표를 복제함 *)
  (* 원래는: *)
  - inversion E₂. subst. admit.
  (* 이제는: *)
  - inverts E₂. admit.
Abort.
```

`inverts` `H` `as.` 택틱은 `inverts` `H`와 비슷하지만, 새로 생기는 변수와 가설을 문맥이 아니라 목표에 둔다는 점이 다릅니다. 이렇게 하면 `intros`나 `introv`를 써서 새 변수와 가설에 명시적으로 이름을 붙일 수 있습니다.

```coq (links := 11)
Theorem ceval_deterministic': ∀ c st st₁ st₂,
  st =[ c ]=> st₁  →
  st =[ c ]=> st₂ →
  st₁ = st₂.
Proof.
  introv E₁ E₂. generalize dependent st₂.
  induction E₁; intros st₂ E₂;
    inverts E₂ as.
  - (* E_Skip *) reflexivity.
  - (* E_Asgn *)
    (* 변수 n이 자동으로 치환되지 않는다는 점을
       눈여겨보세요. inversion E2; subst 와 달리
       inverts E2 택틱은 inversion을 실행하기 전부터
       있던 등식은 치환하지 않기 때문입니다. *)
    (* 새로 추가: *) subst n.
    reflexivity.
  - (* E_Seq *)
    (* 여기서는 새로 생긴 변수를 intros로 도입할 수
       있으므로, 의미 있는 이름을 붙일 수 있습니다.
       예를 들어 st'0 대신 st3 같은 이름입니다. *)
    (* 새로 추가: *) intros st₃ Red1 Red2.
    assert (st' = st₃) as EQ₁.
    { (* 단언의 증명 *) apply IHE1_1; assumption. }
    subst st₃.
    apply IHE1_2. assumption.
  (* E_IfTrue *)
  - (* b1이 true로 축약됨 *)
    (* 이처럼 쉬운 경우에는 의미 있는 이름을 붙일
       필요가 없으므로, 그냥 intros를 쓰면 됩니다 *)
    (* 새로 추가: *) intros.
    apply IHE1. assumption.
  - (* b1이 false로 축약됨 (모순) *)
    (* 새로 추가: *) intros.
    rewrite H in H₅. inversion H₅.
  (* 나머지 경우도 비슷함 *)
Abort.
```

`inversion` 호출이 하위 목표를 하나만 만들어 내는 특별한 경우에는, `inverts` `H` `as` `H₁` `H₂` `H₃` 구문으로 `inverts`를 호출하면서 새 가설에 `H₁`, `H₂`, `H₃`라는 이름을 붙일 수 있습니다. 다시 말해 `inverts` `H` `as` `H₁` `H₂` `H₃` 택틱은 `inverts` `H` `as;` `introv` `H₁` `H₂` `H₃` 호출과 같습니다. 예제를 보겠습니다.

```coq (links := 12)
Theorem skip_left': ∀ c,
  cequiv <{ skip ; c}> c.
Proof.
  introv. split; intros H.
  inverts H as U V. (* 새 가설의 이름은 U와 V *)
  inverts U. assumption.
Abort.

End InvertsExamples.
```

더 복잡한 예제가 이어집니다. 특히 이 예제는 inversion 대상인 가설의 이름을 다시 쓸 수 있다는 것을 보여 줍니다.

```coq (links := 13)
Module InvertsExamples1.
Import Types.
Import Stlc.
Import STLC.
Import Maps.

Example typing_nonexample_1 :
  ¬ ∃ T,
     <{ empty |--
        \x:Bool,
            \y:Bool,
               (x y) \in
        T }>.
Proof.
  dup 3.

  (* 예전 증명: *)
  -  intros Hc. destruct Hc as [T Hc].
  inversion Hc; subst; clear Hc.
  inversion H₄; subst; clear H₄.
  inversion H₅; subst; clear H₅ H₄.
  inversion H₂; subst; clear H₂.
  discriminate H₁.

  (* 새 증명: *)
  - intros C. destruct C.
  inverts H as H₁.
  inverts H₁ as H₂.
  inverts H₂ as H₃ H₄.
  inverts H₃ as H₅.
  inverts H₅.

  (* 새 증명, 다른 방식: *)
  - intros C. destruct C.
  inverts H as H.
  inverts H as H.
  inverts H as H₁ H₂.
  inverts H₁ as H₁.
  inverts H₁.
Qed.

End InvertsExamples1.
```

참고: 드물지만 가설 `H`에 inversion을 수행하면서도 `H`를 문맥에서 지우지 않아야 하는 경우에는 `inverts` `keep` `H` 택틱을 쓸 수 있습니다. 여기서 키워드 `keep`는 가설을 문맥에 남겨 두라는 뜻입니다.

# n항 논리 연결사를 위한 택틱
%%%
tag := "UseTactics-lab644"
file := "Tactics-for-N-ary-Connectives"
number := false
%%%

Rocq는 논리곱과 논리합을 이항 생성자 `∧`와 `∨`로 표현하기 때문에, 사실 `N`개의 논리곱이나 논리합을 다루는 일은 꽤 번거로울 때가 있습니다. 그래서 "LibTactics"는 n항 논리곱과 n항 논리합을 직접 다룰 수 있는 택틱을 제공합니다. n항 존재 양화도 직접 다룰 수 있습니다.

이 절에서는 다음 택틱을 소개합니다.

* `splits`: n항 논리곱을 분해하는 택틱

* `branch`: n항 논리합을 분해하는 택틱

```coq (links := 14)
Module NaryExamples.
  Import References.
  Import Smallstep.
  Import STLCRef.
```

## `splits` 택틱
%%%
tag := "UseTactics-lab645"
number := false
%%%

`splits` 택틱은 `n`개 명제의 논리곱으로 이루어진 목표에 적용되어 하위 목표 `n`개를 만들어 냅니다. 예를 들어 `G₁` `∧` `G₂` `∧` `G₃` 꼴의 목표를 분해해 `G₁`, `G₂`, `G₃` 세 하위 목표를 만듭니다.

```coq (links := 15)
Lemma demo_splits : ∀ n m,
  n > 0 ∧ n < m ∧ m < n+10 ∧ m ≠ 3.
Proof.
  intros. splits.
Abort.
```

`splits`는 `repeat` `split`보다 덜 공격적이라는 점에 유의하세요. `repeat` `split`은 술어를 예상치 못하게 펼쳐 버릴 수 있습니다.

## `branch` 택틱
%%%
tag := "UseTactics-lab646"
number := false
%%%

`branch` `k` 택틱은 n항 논리합을 증명하는 데 쓸 수 있습니다. 예를 들어 목표가 `G₁` `∨` `G₂` `∨` `G₃` 꼴이면, `branch` `2` 택틱은 `G₂`만 하위 목표로 남깁니다. 다음 예제는 `branch` 택틱의 동작을 보여 줍니다.

```coq (links := 16)
Lemma demo_branch : ∀ n m,
  n < m ∨ n = m ∨ m < n.
Proof.
  intros.
  destruct (lt_eq_lt_dec n m) as [ [H₁|H₂]|H₃].
  - branch 1. apply H₁.
  - branch 2. apply H₂.
  - branch 3. apply H₃.
Qed.

End NaryExamples.
```

# 동등성을 다루기 위한 택틱
%%%
tag := "UseTactics-lab647"
file := "Tactics-for-Working-with-Equality"
number := false
%%%

다른 대화형 증명 보조기와 비교했을 때 Rocq의 큰 약점 중 하나는 동등성을 써서 추론하는 기능이 상대적으로 빈약하다는 것입니다. 이어서 설명할 택틱들은 증명 스크립트에서 동등성을 다루는 부분을 단순하게 만드는 것을 목표로 합니다.

이 절에서는 다음 택틱을 소개합니다.

* `asserts_rewrite`: 재작성에 쓸 등식을 도입하는 택틱

* `fequals`: `f_equal` 택틱을 개선한 택틱

* `applys_eq`: 가설 `P` `x` `z`를 써서 `P` `x` `y`를 증명하며, 등식 `y` `=` `z`를 하위 목표로 자동으로 만들어 내는 택틱

```coq (links := 17)
Module EqualityExamples.
```

## `asserts_rewrite` 택틱
%%%
tag := "UseTactics-lab648"
number := false
%%%

`asserts_rewrite` 택틱은 `replace`의 강화판입니다. `asserts_rewrite` `(E₁` `=` `E₂)`를 호출하면 먼저 목표 `E₁` `=` `E₂`를 만들고, 그다음 목표에서 `E₁`을 `E₂`로 바꿉니다.

```coq (links := 18)
Theorem mult_0_plus : ∀ n m : nat,
  (0 + n) × m = n × m.
Proof.
  dup.
  (* 예전 증명: *)
  intros n m.
  assert (H: 0 + n = n). reflexivity. rewrite → H.
  reflexivity.

  (* 새 증명: *)
  intros n m.
  asserts_rewrite (0 + n = n).
    reflexivity. (* 하위 목표 0+n = n *)
    reflexivity. (* 하위 목표 n×m = n×m *)
Qed.
```

`replace`와 달리 `asserts_rewrite` 택틱에는 보조정리의 진술을 인자로 줄 수 있습니다. 예를 들어 `asserts_rewrite` `(∀` `a` `b,` `a*(S` `b)` `=` `a×b+a)`라고 쓸 수 있습니다. 이렇게 쓰면 `a`와 `b`가 큰 항일 때 그 내용을 되풀이해 적을 필요가 없어서 유용합니다.

```coq (links := 19)
Theorem mult_0_plus'' : ∀ u v w x y z: nat,
  (u + v) × (S (w × x + y)) = z.
Proof.
  intros. asserts_rewrite (∀ a b, a*(S b) = a×b+a).
    (* 첫째 하위 목표:  ∀ a b, a*(S b) = a×b+a *)
    (* 둘째 하위 목표: (u + v) × (w × x + y) + (u + v) = z *)
Abort.
```

`asserts_rewrite` `(E₁` `=` `E₂)` `in` `H` 구문을 쓰면 목표 대신 가설 `H`에서 재작성할 수 있습니다. `cuts_rewrite` 택틱은 `asserts_write`와 비슷하지만, 만들어지는 두 하위 목표의 순서가 서로 바뀌어 있다는 점이 다릅니다.

## `fequals` 택틱
%%%
tag := "UseTactics-lab649"
number := false
%%%

`fequals` 택틱은 `f_equal`과 비슷하지만, 만들어지는 자명한 하위 목표를 모두 곧바로 처리해 버린다는 점이 다릅니다. 게다가 `fequals` 택틱은 튜플 사이의 등식도 더 잘 다룹니다.

```coq (links := 20)
Lemma demo_fequals : ∀ (a b c d e : nat) (f : nat→nat→nat→nat→nat),
  a = 1 →
  b = e →
  e = 2 →
  f a b c d = f 1 2 c 4.
Proof.
  intros. fequals.
  (* 하위 목표 a = 1, b = 2, c = c는 증명되고, d = 4가 남음 *)
Abort.
```

## `applys_eq` 택틱
%%%
tag := "UseTactics-lab650"
number := false
%%%

`applys_eq` 택틱은 `eapply`의 변형으로, 단일화되지 않는 부분항에 대해 등식을 도입합니다. 예를 들어 목표가 명제 `P` `x` `y`이고, `P` `x` `z`가 성립한다는 가정 `H`가 있다고 합시다. 그리고 `y`가 `z`와 같다는 것은 증명할 수 있다는 것을 알고 있습니다. 그러면 `assert_rewrite` `(y` `=` `z)` 택틱을 호출해 목표를 `P` `x` `z`로 바꿀 수도 있지만, 그러려면 `y`와 `z`의 값을 복사해 붙여 넣어야 합니다. `applys_eq` 택틱을 쓰면 `applys_eq` `H`를 호출하는 것으로 목표를 증명하고 하위 목표 `y` `=` `z`만 남길 수 있습니다.

```coq (links := 21)
Axiom big_expression_using : nat→nat. (* 예제에서 사용함 *)

Lemma demo_applys_eq_1 : ∀ (P:nat→nat→Prop) x y z,
  P x (big_expression_using z) →
  P x (big_expression_using y).
Proof.
  introv H. dup.

  (* 예전 증명: *)
  assert (Eq: big_expression_using y = big_expression_using z).
    admit. (* 이 등식은 어떻게든 증명할 수 있다고 가정합시다. *)
  rewrite Eq. apply H.

  (* 새 증명: *)
  applys_eq H.
    admit. (* 이 등식은 어떻게든 증명할 수 있다고 가정합시다. *)
Abort.
```

두 인자가 맞지 않으면 `applys_eq` 택틱은 등식 두 개를 만들어 냅니다. 다음 예제를 봅시다.

```coq (links := 22)
Lemma demo_applys_eq_2 : ∀ (P:nat→nat→Prop) x₁ x₂ y₁ y₂,
  P (big_expression_using x₂) (big_expression_using y₂) →
  P (big_expression_using x₁) (big_expression_using y₁).
Proof.
  introv H. applys_eq H.
  (* 하위 목표 두 개를 만들어 냄:
     big_expression_using x1 = big_expression_using x2
     big_expression_using y1 = big_expression_using y2 *)
Abort.

End EqualityExamples.
```

# 편리한 약칭 몇 가지
%%%
tag := "UseTactics-lab651"
file := "Some-Convenient-Shorthands"
number := false
%%%

튜토리얼의 이 절에서는 증명 스크립트를 더 짧고 읽기 쉽게 만들어 주는 택틱 몇 가지를 소개합니다.

* `unfolds` (인자 없이): 맨 앞의 정의를 펼치는 택틱

* `false`: 목표를 `False`로 바꾸는 택틱

* `gen`: `generalize` `dependent`의 약칭

* `admits`: 인정한(admitted) 사실에 이름을 붙이는 택틱

* `admit_rewrite`: 인정한 등식으로 재작성하는 택틱

* `admit_goal`: 어떤 순서가 감소한다는 근거를 건너뛰고 귀납법에 의한 증명을 준비하는 택틱

* `sort`: 모든 명제를 아래쪽으로 옮겨 증명 문맥을 재정렬하는 택틱

## `unfolds` 택틱
%%%
tag := "UseTactics-lab652"
number := false
%%%

```coq (links := 23)
Module UnfoldsExample.
  Import Hoare.
```

`unfolds` 택틱은 (인자 없이 쓰면) 목표의 맨 앞에 있는 상수를 펼칩니다. 이 택틱을 쓰면 상수의 이름을 명시적으로 적지 않아도 됩니다.

```coq (links := 24)
Lemma bexp_eval_true : ∀ b st,
  beval st b = true →
  (bassertion b) st.
Proof.
  intros b st Hbe. dup.

  (* 예전 증명: *)
  unfold bassertion. assumption.

  (* 새 증명: *)
  unfolds. assumption.
Qed.
```

참고: 여러 상수를 펼칠 수도 있는 `hnf` 택틱과 달리, `unfolds`는 펼치기를 딱 한 단계만 수행합니다.

참고: `unfolds` `in` `H` 택틱으로 가설 `H`의 맨 앞에 있는 정의를 펼칠 수 있습니다.

```coq (links := 25)
End UnfoldsExample.
```

## `false` 택틱과 `tryfalse` 택틱
%%%
tag := "UseTactics-lab653"
number := false
%%%

`false` 택틱은 어떤 목표든 `False`로 바꾸는 데 쓸 수 있습니다. 간단히 말해 `exfalso`의 약칭입니다. 게다가 `false`는 목표에 `False`나 `0` `=` `S` `n` 같은 터무니없는 가정이 있거나, `x` `=` `true`와 `x` `=` `false`처럼 서로 모순되는 가정이 있으면 목표를 증명해 버립니다.

```coq (links := 26)
Lemma demo_false : ∀ n,
  S n = 1 →
  n = 0.
Proof.
  intros. destruct n. reflexivity. false.
Qed.
```

`false` 택틱에는 인자를 줄 수 있습니다. `false` `H`는 목표를 `False`로 바꾼 다음 `H`를 적용합니다.

```coq (links := 27)
Lemma demo_false_arg :
  (∀ n, n < 0 → False) →
  3 < 0 →
  4 < 0.
Proof.
  intros H L. false H. apply L.
Qed.
```

`tryfalse` 택틱은 `try` `solve` `[false]`의 약칭으로, 목표에서 모순을 찾아보려고 시도합니다. `tryfalse` 택틱은 보통 경우 분석 뒤에 호출합니다.

```coq (links := 28)
Lemma demo_tryfalse : ∀ n,
  S n = 1 →
  n = 0.
Proof.
  intros. destruct n; tryfalse. reflexivity.
Qed.
```

## `gen` 택틱
%%%
tag := "UseTactics-lab654"
number := false
%%%

`gen` 택틱은 `generalize` `dependent`의 약칭으로, 인자를 한 번에 여러 개 받을 수 있습니다. 이 택틱은 `gen` `x` `y` `z` 꼴로 호출합니다.

```coq (links := 29)
Module GenExample.
  Import Stlc.
  Import STLC.
  Import Maps.

Lemma substitution_preserves_typing : ∀ Gamma x U t v T,
  <{ x ⊢> U ; Gamma |-- t \in T }> →
  <{ empty |-- v \in U }>  →
  <{ Gamma |-- [x:=v]t \in T }>.
Proof.
  dup.

  (* 예전 증명: *)
  - intros Gamma x U t v T Ht Hv.
  generalize dependent Gamma. generalize dependent T.
  induction t; intros T Gamma H;
    inversion H; clear H; subst; simpl; eauto.
  admit. admit.

  (* 새 증명: *)
  - introv Ht Hv. gen Gamma T.
  induction t; intros S Gamma H;
    inversion H; clear H; subst; simpl; eauto.
  admit. admit.
Abort.

End GenExample.
```

## `admits`, `admit_rewrite`, `admit_goal` 택틱
%%%
tag := "UseTactics-lab655"
number := false
%%%

증명을 구성할 때 주어진 하위 목표를 일단 인정하고 넘어가는 것은 매우 유용합니다. 내장 택틱 `admit`을 감싸 쓰기 편하게 만든 택틱이 여러 개 제공됩니다.

```coq (links := 30)
Module SkipExample.
```

`admits` `H:` `P` 택틱은 명제 `P`가 참인지 확인하지 않고 가설 `H:` `P`를 문맥에 추가합니다. 어떤 사실을 먼저 활용하고 그 증명은 나중으로 미룰 때 유용합니다. 참고: `admits` `H:` `P`는 그저 `assert` `(H:P).` `admit.`의 약칭일 뿐입니다.

```coq (links := 31)
Theorem demo_admits : True.
Proof.
  admits H: (∀ n m : nat, (0 + n) × m = n × m).
Abort.
```

`admit_rewrite` `(E₁` `=` `E₂)` 택틱은 `E₁`이 실제로 `E₂`와 같은지 확인하지 않고 목표에서 `E₁`을 `E₂`로 바꿉니다.

```coq (links := 32)
Theorem mult_plus_0 : ∀ n m : nat,
  (n + 0) × m = n × m.
Proof.
  dup 3.

  (* 예전 증명: *)
  intros n m.
  assert (H: n + 0 = n). admit. rewrite → H. clear H.
  reflexivity.

  (* 새 증명: *)
  intros n m.
  admit_rewrite (n + 0 = n).
  reflexivity.

  (* 참고: admit_rewrite에도 asserts_rewrite처럼 보조정리의
   진술을 인자로 줄 수 있습니다. 예를 들면: *)
  intros n m.
  admit_rewrite (∀ a, a + 0 = a).
  reflexivity.
Admitted.
```

`admit_goal` 택틱은 현재 목표를 가설로 추가합니다. 이 속임수는 귀납 가설이 더 작은 인자에만 적용되는지 신경 쓰지 않고 귀납법에 의한 증명의 뼈대를 세울 때 유용합니다. `skip_goal`을 쓰면 증명을 두 단계로 구성할 수 있습니다. 먼저 귀납 가설의 세부 사항을 바로잡느라 시간을 허비하지 않고 주된 논증이 통하는지 확인한 다음, 귀납 가설을 호출하는 부분을 바로잡는 데 집중하는 것입니다.

```coq (links := 33)
Import Imp.
Theorem ceval_deterministic: ∀ c st st₁ st₂,
  st =[ c ]=> st₁ →
  st =[ c ]=> st₂ →
  st₁ = st₂.
Proof.
  (* admit_goal 택틱은 ceval_deterministic의 진술이 참이라고
     단언하는 IH라는 가설을 만듭니다. *)
  admit_goal.
  (* 물론 여기서 assumption을 호출하면 목표가 바로 풀리지만,
     요점은 증명을 직접 해 나가면서 귀납 가설이 필요한
     곳에서만 IH를 쓰는 것입니다. *)
  introv E₁ E₂. gen st₂.
  induction E₁; introv E₂; inverts E₂ as.
  - (* E_Skip *) reflexivity.
  - (* E_Asgn *)
    subst n.
    reflexivity.
  - (* E_Seq *)
    intros st₃ Red1 Red2.
    assert (st' = st₃) as EQ₁.
    { (* 단언의 증명 *)
      (* 원래는: apply IHE1_1; assumption. *)
      (* 새로 추가: *) eapply IH. eapply E1_1. eapply Red1. }
    subst st₃.
    (* 원래는: apply IHE1_2. assumption. *)
    (* 새로 추가: *) eapply IH. eapply E1_2. eapply Red2.
  (* 나머지 경우도 비슷함. *)
Abort.

End SkipExample.
```

## `sort` 택틱
%%%
tag := "UseTactics-lab656"
number := false
%%%

```coq (links := 34)
Module SortExamples.
  Import Imp.
```

`sort` 택틱은 모든 변수를 위쪽에, 모든 가설을 아래쪽에 두도록 증명 문맥을 재배치해서 증명 문맥을 더 읽기 쉽게 만들어 줍니다.

```coq (links := 35)
Theorem ceval_deterministic: ∀ c st st₁ st₂,
  st =[ c ]=> st₁ →
  st =[ c ]=> st₂ →
  st₁ = st₂.
Proof.
  intros c st st₁ st₂ E₁ E₂.
  generalize dependent st₂.
  induction E₁; intros st₂ E₂; inverts E₂.
  admit. admit. (* 자명한 경우 몇 개는 건너뜀 *)
  sort. (* 문맥이 어떻게 재배치되는지 살펴보세요 *)
Abort.

End SortExamples.
```

# 보조정리의 고급 인스턴스화를 위한 택틱
%%%
tag := "UseTactics-lab657"
file := "Tactics-for-Advanced-Lemma-Instantiation"
number := false
%%%

마지막 절에서는 보조정리의 인자 중 일부만 주고 나머지는 암묵적으로 남겨 두어 보조정리를 인스턴스화하는 메커니즘을 설명합니다. 인스턴스화할 값을 주지 않은 변수는 존재 변수가 되고, 인스턴스화할 값을 주지 않은 사실은 하위 목표가 됩니다.

참고: 이 인스턴스화 메커니즘은 "Implicit Arguments" 메커니즘의 능력을 훨씬 뛰어넘습니다. 이 절에서 설명하는 인스턴스화 메커니즘의 요점은, 밑줄 기호를 몇 개 적어야 하는지 따지느라 더 이상 시간을 쓰지 않아도 된다는 것입니다.

이 절에서는 논리곱과 존재 양화를 분해하는 데 쓰이는 Rocq의 유용한 기능을 사용합니다. 간단히 말해 `intros`나 `destruct` 같은 택틱에 `(H₁` `&` `H₂` `&` `H₃` `&` `H₄` `&` `H₅)`라는 패턴을 줄 수 있는데, 이는 `[H₁` `[H₂` `[H₃` `[H₄` `H₅]` `]` `]` `]` 의 약칭입니다. 예를 들어 `destruct` `(H` `_` `_` `_` `Htypt)` `as` `[T` `[Hctx` `Hsub]].`는 `destruct` `(H` `_` `_` `_` `Htypt)` `as` `(T` `&` `Hctx` `&` `Hsub).` 꼴로 바꿔 쓸 수 있습니다.

## `lets`의 동작
%%%
tag := "UseTactics-lab658"
number := false
%%%

활용하고 싶은 보조정리(또는 가정)가 있을 때, 그 보조정리에 인자를 명시적으로 주어야 하는 경우가 많습니다. 이를테면 `destruct` `(typing_inversion_var` `_` `_` `_` `Htypt)` `as` `(T` `&` `Hctx` `&` `Hsub).` 같은 식으로 씁니다. "밑줄" 기호를 여러 번 적어야 하는 것은 지루한 일입니다. 몇 개를 적어야 하는지 따져 봐야 할 뿐 아니라, 증명 스크립트도 꽤 보기 흉해집니다. `lets` 택틱을 쓰면 간단히 `lets` `(T` `&` `Hctx` `&` `Hsub):` `typing_inversion_var` `Htypt.`라고 쓰면 됩니다.

간단히 말해 이 `lets` 택틱은 보조정리를 여러 변수와 가설로 특수화할 수 있게 해 줍니다. 구문은 `lets` `I:` `E₀` `E₁` `..` `EN` 꼴이며, 사실 `E₀`에 인자 `E₁`부터 `EN`까지를 적용해 `I`라는 이름의 가설을 만듭니다. 인자를 모두 줄 필요는 없지만, 주는 인자는 올바른 순서대로 주어야 합니다. 이 택틱은 주어진 인자로 보조정리를 어떻게 인스턴스화할지 알아내기 위해, 타입에 기반해 처음으로 맞아떨어지는 것을 고르는 알고리즘을 사용합니다.

```coq (links := 36)
Module ExamplesLets.

(* lets의 동작을 보여 주기 위해, 다음 보조정리를
   활용하고 싶다고 가정합시다. *)

Import Maps.
Import Sub.STLCSub.
Import String.

Axiom typing_inversion_var : ∀ Gamma (x:string) T,
  <{ Gamma |-- x \in T }> →
  ∃ S,
    Gamma x = Some S ∧ S <: T.
```

먼저 `has_type` `G` `(var` `x)` `T` 꼴의 타입을 가진 가정 `H`가 있다고 합시다. 다음과 같이 `lets` `K:` `typing_inversion_var` `H` 택틱을 호출하면 보조정리 `typing_inversion_var`의 결론을 얻을 수 있습니다.

```coq (links := 37)
Lemma demo_lets_1 : ∀ (G:context) (x:string) (T:ty),
  <{ G |-- x \in T }> →
  True.
Proof.
  intros G x T H. dup.

  (* 한 단계씩: *)
  lets K: typing_inversion_var H.
  destruct K as (S & Eq & Sub).
  admit.

  (* 한꺼번에: *)
  lets (S & Eq & Sub): typing_inversion_var H.
  admit.
Abort.
```

이제 `G`, `x`, `T`의 값을 알고 있고, `S`를 얻으면서 `has_type` `G` `(var` `x)` `T`는 하위 목표로 만들어지게 하고 싶다고 합시다. `typing_inversion_var`의 나머지 인자를 모두 하위 목표로 만들고 싶다는 것을 나타낼 때는 세 겹 밑줄 기호 `___`를 씁니다. (세 겹 밑줄을 적지 않아도 되도록, 나중에 `forwards`라는 약칭 택틱을 소개할 것입니다.)

```coq (links := 38)
Lemma demo_lets_2 : ∀ (G:context) (x:string) (T:ty), True.
Proof.
  intros G x T.
  lets (S & Eq & Sub): typing_inversion_var G x T ___.
Abort.
```

보통은 `has_type` `G` `(tm_var` `x)` `T`를 증명하기에 알맞은 문맥 `G`와 타입 `T`가 하나씩밖에 없으므로, 굳이 `G`와 `T`를 명시적으로 줄 필요는 없습니다. `lets` `(S` `&` `Eq` `&` `Sub):` `typing_inversion_var` `x`를 호출하는 것으로 충분합니다. 그러면 변수 `G`와 `T`는 존재 변수로 인스턴스화됩니다.

```coq (links := 39)
Lemma demo_lets_3 : ∀ (x:string), True.
Proof.
  intros x.
  lets (S & Eq & Sub): typing_inversion_var x ___.
Abort.
```

더 나아가 `typing_inversion_var`를 인스턴스화할 인자를 하나도 주지 않을 수도 있습니다. 이 경우에는 단일화 변수 세 개가 도입됩니다.

```coq (links := 40)
Lemma demo_lets_4 : True.
Proof.
  lets (S & Eq & Sub): typing_inversion_var ___.
Abort.
```

참고: `lets`에 보조정리의 이름만 인자로 주면, 인자를 하나도 인스턴스화하려 하지 않고 그 보조정리를 그대로 증명 문맥에 추가합니다.

```coq (links := 41)
Lemma demo_lets_5 : True.
Proof.
  lets H: typing_inversion_var.
Abort.
```

`lets`의 마지막 유용한 기능은 두 겹 밑줄 기호로, 같은 타입의 인자가 여럿 있을 때 인자 하나를 건너뛸 수 있게 해 줍니다. 다음 예제에서 가정은 두 변수 `n`과 `m`에 대해 양화되어 있고, 두 변수 모두 타입이 `nat`입니다. `n`의 값은 지정하지 않고 `m`만 값 `3`으로 인스턴스화하고 싶다고 합시다. 이는 `lets` `K:` `H` `__` `3`이라고 써서 해낼 수 있습니다.

```coq (links := 42)
Lemma demo_lets_underscore :
  (∀ n m, n ≤ m → n < m+1) →
  True.
Proof.
  intros H.

  (* 두 겹 밑줄을 쓰지 않으면 첫 번째 인자인
     n이 3으로 인스턴스화됩니다. *)
  lets K: H 3. (* 타입이 ∀ m, 3 ≤ m → 3 < m+1 인 K를 얻음 *)
    clear K.

  (* 3 앞의 두 겹 밑줄은 타입이 nat인 값 하나를
     건너뛰고 싶다는 뜻입니다(3의 타입이
     nat이기 때문). 그래서 변수 m이 3으로 인스턴스화됩니다. *)
  lets K: H __ 3. (* 타입이 ?X ≤ 3 → ?X < 3+1 인 K를 얻음 *)
    clear K.
Abort.
```

참고: `lets` `H:` `E₀` `E₁` `E₂` 대신 `lets:` `E₀` `E₁` `E₂`라고 쓸 수도 있습니다. 이 경우 이름 `H`는 임의로 정해집니다.

참고: `lets` 택틱은 인자를 다섯 개까지 받습니다. 인자를 다섯 개보다 많이 주기 위한 구문도 따로 있습니다. 특수 기호 `>>`로 시작하는 리스트를 쓰는 것으로, 예를 들면 `lets` `H:` `(>>` `E₀` `E₁` `E₂` `E₃` `E₄` `E₅` `E₆` `E₇` `E₈` `E₉` `10)`처럼 씁니다.

```coq (links := 43)
End ExamplesLets.
```

## `applys`, `forwards`, `specializes`의 동작
%%%
tag := "UseTactics-lab659"
number := false
%%%

`applys`, `forwards`, `specializes` 택틱은 특정한 작업을 할 때 `lets` 대신 쓸 수 있는 약칭입니다.

* `forwards`는 보조정리의 모든 인자를

인스턴스화하는 약칭입니다. 정확히 말하면 `forwards` `H:` `E₀` `E₁` `E₂` `E₃` 호출은 `lets` `H:` `E₀` `E₁` `E₂` `E₃` `___` 호출과 같습니다. 여기서 세 겹 밑줄은 앞에서 설명한 것과 같은 뜻입니다.

* `applys`는 보조정리를 고급 인스턴스화

모드의 `lets`로 만든 다음, 그 보조정리를 곧바로 적용합니다. 따라서 `applys` `E₀` `E₁` `E₂` `E₃` 호출은 `lets` `H:` `E₀` `E₁` `E₂` `E₃` 다음에 `eapply` `H`, 이어서 `clear` `H`를 실행하는 것과 같습니다.

* `specializes`는 문맥에 있는 가정을 특정 인자로

그 자리에서 인스턴스화하는 약칭입니다. 정확히 말하면 `specializes` `H` `E₀` `E₁` 호출은 `lets` `H':` `H` `E₀` `E₁` 다음에 `clear` `H`와 `rename` `H'` `into` `H`를 실행하는 것과 같습니다.

`applys`를 쓰는 예는 뒤에서 나옵니다. `forwards`를 쓰는 예는 튜토리얼 장 {ref "UseAuto"}[UseAuto]에서 여럿 볼 수 있습니다.

# 요약
%%%
tag := "UseTactics-lab660"
file := "Summary"
number := false
%%%

이 장에서는 증명 스크립트를 더 간결하게, 그리고 변경에 더 튼튼하게 만들어 주는 택틱을 여럿 소개했습니다.

* `introv`와 `inverts`는 이름 붙이기와 inversion을 개선합니다.

* `false`와 `tryfalse`는 터무니없는 목표를 처리하는 데 도움이 됩니다.

* `unfolds`는 맨 앞의 정의에 대해 `unfold`를 자동으로 호출합니다.

* `gen`은 귀납법을 위해 목표를 준비하는 데 도움이 됩니다.

* `splits`와 `branch`는 n항 구성을 다루는 데 씁니다.

* `asserts_rewrite`, `cuts_rewrite`, `fequals`는 동등성을 다루는 데 도움이 됩니다.

* `lets`, `forwards`, `specializes`, `applys`는 보조정리를 아주 편리하게 인스턴스화하는 수단을 제공합니다.

* `applys_eq`를 쓰면 보조정리를 적용하기 전에 재작성 단계를 손으로 수행하지 않아도 됩니다.

* `admits`, `admit_rewrite`, `admit_goal`은 어떤 하위 목표부터 처리해 볼지 유연하게 고를 수 있게 해 줍니다.

이 택틱들을 활용하면 Rocq 증명의 생산성을 크게 높일 수 있습니다.

여러분의 개발에서 `LibTactics.v`를 쓰고 싶다면, 반드시 다음 주소에서 최신 버전을 받으세요: [https://www.chargueraud.org/softs/tlc/](https://www.chargueraud.org/softs/tlc/).

```coq
(* 2026-08-24 09:57 *)
```

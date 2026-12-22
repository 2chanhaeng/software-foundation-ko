import VersoManual
import SFVerso
import LF.Auto.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Auto: 더 많은 자동화" =>
%%%
tag := "Auto"
file := "Auto"
number := false
%%%

```coq (links := 1)
Set Warnings "-notation-overridden,-notation-incompatible-prefix".
From Stdlib Require Import Arith List.
From Stdlib Require Import Lia.
From Stdlib Require Import Strings.String.
From LF Require Import Maps.
From LF Require Import Imp.
Set Default Goal Selector "!".
```

지금까지 우리는 Rocq 택틱 기능 가운데 수동으로 쓰는 부분만 사용했습니다. 이 장에서는 Rocq의 강력한 자동화 기능 몇 가지를 더 배웁니다. `auto` 택틱을 통한 증명 탐색, `Ltac`의 가설 매칭 장치를 이용한 자동 순방향 추론, 그리고 `eapply`와 `eauto`를 이용한 존재 변수의 지연된 인스턴스화가 그것입니다. 이 기능들을 Ltac의 스크립트 작성 기능과 함께 쓰면 몇몇 증명을 놀라울 만큼 짧게 만들 수 있습니다! 제대로 쓰기만 하면 증명을 유지 보수하기 쉽게 만들고, 바탕이 되는 정의가 바뀌어도 잘 깨지지 않게 만들 수도 있습니다. `auto`와 `eauto`를 더 깊이 다룬 내용은 _Programming Language Foundations_의 `UseAuto` 장에서 찾을 수 있습니다.

아직 많이 다루지 않은 자동화의 주요 범주가 하나 더 있는데, 바로 특정한 종류의 문제를 위한 내장 결정 절차입니다. `lia`가 그 한 예이고, 이 장의 끝에서는 `congruence`라는 것을 하나 더 소개합니다.

하지만 먼저 `auto` 택틱부터 시작합시다. 동기가 되는 예제는 다음 증명으로, {ref "Imp"}[Imp] 장에 나온 것을 몇 군데만 조금 바꿔 다시 실었습니다. 이 증명을 여러 단계에 걸쳐 단순화해 나가겠습니다.

```coq (links := 2)
Theorem ceval_deterministic: ∀ c st st₁ st₂,
  st =[ c ]=> st₁  →
  st =[ c ]=> st₂ →
  st₁ = st₂.
Proof.
  intros c st st₁ st₂ E₁ E₂;
  generalize dependent st₂;
  induction E₁; intros st₂ E₂; inversion E₂; subst.
  - (* E_Skip *) reflexivity.
  - (* E_Asgn *) reflexivity.
  - (* E_Seq *)
    rewrite (IHE1_1 st'0 H₁) in ×.
    apply IHE1_2. assumption.
  (* E_IfTrue *)
  - (* b가 true로 평가됨 *)
    apply IHE1. assumption.
  - (* b가 false로 평가됨 (모순) *)
    rewrite H in H₅. discriminate.
  (* E_IfFalse *)
  - (* b가 true로 평가됨 (모순) *)
    rewrite H in H₅. discriminate.
  - (* b가 false로 평가됨 *)
    apply IHE1. assumption.
  (* E_WhileFalse *)
  - (* b가 false로 평가됨 *)
    reflexivity.
  - (* b가 true로 평가됨 (모순) *)
    rewrite H in H₂. discriminate.
  (* E_WhileTrue *)
  - (* b가 false로 평가됨 (모순) *)
    rewrite H in H₄. discriminate.
  - (* b가 true로 평가됨 *)
    rewrite (IHE1_1 st'0 H₃) in ×.
    apply IHE1_2. assumption. Qed.
```

# `auto` 택틱
%%%
tag := "Auto-lab503"
file := "The-auto-Tactic"
number := false
%%%

지금까지 우리의 증명 스크립트는 대부분 관련된 가설이나 보조정리를 이름으로 지정해 한 번에 하나씩 목표에 적용하면서 역방향으로 진행했습니다.

```coq (links := 3)
Example auto_example_1 : ∀ (P Q R: Prop),
  (P → Q) → (Q → R) → P → R.
Proof.
  intros P Q R HPQ HQR HP.
  apply HQR. apply HPQ. assumption.
Qed.
```

`auto` 택틱은 목표를 최종적으로 증명해 줄 적용의 순서를 _탐색_함으로써 이런 고된 작업에서 우리를 해방시켜 주려 합니다.

```coq (links := 4)
Example auto_example_1' : ∀ (P Q R: Prop),
  (P → Q) → (Q → R) → P → R.
Proof.
  auto.
Qed.
```

`auto` 택틱은 `intros`와 `apply`를 어떻게든 조합해서 풀 수 있는 목표라면 모두 풀어 냅니다.

`auto`는 절대 실패하지 않고 증명 상태를 바꾸지도 않는다는 의미에서 언제나 "안전"하게 쓸 수 있습니다. 현재 목표를 완전히 풀거나, 아니면 아무것도 하지 않습니다.

`auto`의 위력을 보여 주는 더 큰 예제입니다.

```coq (links := 5)
Example auto_example_2 : ∀ P Q R S T U : Prop,
  (P → Q) →
  (P → R) →
  (T → R) →
  (S → T → U) →
  ((P → Q) → (P → S)) →
  T →
  P →
  U.
Proof. auto. Qed.
```

직관적으로는 `auto` 택틱이 다음과 같은 역방향 탐색 단계를 재귀적으로 수행한다고 이해할 수 있습니다.

* `assumption`으로 목표가 닫히면 끝납니다.

* 목표가 함의(`→`)이거나 전칭 양화사(`∀`)이면 `intro` 택틱(`intros`의 단항 버전)을 호출하고 새 목표로 계속 진행합니다.

* 그렇지 않으면 결론이 목표와 단일화되는 가설을 적용하고, 새로 생긴 하위 목표들에 대해 재귀합니다. 어떤 하위 목표를 닫을 수 없으면 되돌아가서(backtrack) 목표와 단일화되는 다른 가설을 시도합니다.

어떤 후보 경로도 완전한 증명으로 이어지지 않으면 `auto`는 아무것도 하지 않고 목표를 그대로 둡니다.

`auto`가 기대한 대로 목표를 풀지 못하면 `debug` `auto`를 써서 추적 기록을 볼 수 있습니다. 사실 `debug` `auto`는 `auto`가 _성공_할 때에도 탐색 추적 전체를 출력하므로, `auto`가 되돌아가는 모습을 지켜보는 데에도 쓸 수 있습니다.

```coq (links := 6)
Example auto_algorithm : ∀ (P Q R: Prop),
  (Q → R) → (* HQR : Q가 필요함 — 막다른 길 *)
  ((P → P) → R) → (* HPPR : P → P가 필요함 — intro와
                                                    assumption으로 증명됨 *)
  R.
Proof. intros P Q R HQR HPPR. debug auto. Qed.
```

증명 탐색은 원리적으로는 얼마든지 오래 걸릴 수 있으므로, `auto`가 탐색할 깊이에는 한계가 있습니다(기본값은 5).

```coq (links := 7)
Example auto_example_3 : ∀ (P Q R S T U: Prop),
  (P → Q) →
  (Q → R) →
  (R → S) →
  (S → T) →
  (T → U) →
  P →
  U.
Proof.
  intros P Q R S T U HPQ HQR HRS HST HTU HP.
  (* 풀 수 있어 보이는데도 auto는 이 목표에 대해 아무것도 하지 않음 *)
  auto.

  (* debug 키워드를 붙여서 기본 탐색 깊이 5로 auto가
     무엇을 하는지 살펴봅시다: *)
  debug auto.

  (* auto가 한 일은 이렇습니다: *)
  (* apply HTU. *)
  (* apply HST. *)
  (* apply HRS. *)
  (* apply HQR. *)
  (* apply HPQ. *)
  (* 하지만 그다음에는 P를 가설로 가지고 있었는데도
     P를 증명하지 못했습니다 *)

  (* auto에 선택 인자를 주면 최대 탐색 깊이를 바꿀 수
     있습니다. 이 경우에는 깊이 6이면 충분합니다: *)
  auto 6.
Qed.
```

현재 목표의 증명이 될 만한 것을 탐색할 때, `auto`는 현재 문맥의 가설들과 함께 다른 보조정리와 생성자들을 모아 둔 _힌트 데이터베이스_를 고려합니다. 동등성과 논리 연산자에 관한 흔한 보조정리 몇 가지는 기본적으로 이 힌트 데이터베이스에 등록되어 있습니다.

```coq (links := 8)
Example auto_example_4 : ∀ P Q R : Prop,
  Q →
  (Q → R) →
  P ∨ (Q ∧ R).
Proof. auto. Qed.
```

`auto`가 어떤 사실들을 쓰고 있는지 보고 싶다면 대신 `info_auto`를 쓰면 됩니다. 실패한 경로까지 출력하는 `debug` `auto`와 달리, `info_auto`는 성공한 증명 경로만 보여 줍니다.

```coq (links := 9)
Example auto_example_4' : ∀ P Q R : Prop,
  Q →
  (Q → R) →
  P ∨ (Q ∧ R).
Proof.
  info_auto.
Qed.
```

`auto`는 기본 힌트 데이터베이스에서 다음 사실들을 사용했습니다.

```coq (links := 10)
Check or_intror : ∀ A B : Prop, B → A ∨ B.
Check conj : ∀ A B : Prop, A → B → A ∧ B.

Example auto_example_5: 2 = 2.
Proof.
  info_auto.
Qed.
```

`eq_refl`이 기본 힌트 데이터베이스에 있는 사실이므로 `auto`는 reflexivity가 하는 일을 포괄합니다.

```coq (links := 11)
Check @eq_refl : ∀ A (x:A), x = x.
```

"`auto` `using` `...`"라고 쓰면 `auto`를 한 번 적용하는 동안에만 힌트 데이터베이스를 확장할 수 있습니다.

```coq (links := 12)
Lemma le_antisym : ∀ n m: nat, (n ≤ m ∧ m ≤ n) → n = m.
Proof. lia. Qed.

Example auto_example_6 : ∀ n m p q : nat,
  (p = q → (n ≤ m ∧ m ≤ n)) →
  p = q →
  n = m.
Proof.
  auto using le_antisym.
Qed.
```

물론 어떤 개발에서든 증명에 아주 자주 쓰이는 특정한 생성자와 보조정리가 몇 가지 있기 마련입니다. 최상위 수준에서

```coq
Hint Resolve T : core.
```

라고 쓰면 이런 것들을 전역 힌트 데이터베이스에 추가할 수 있습니다. 여기서 `T`는 최상위 정리이거나 귀납적으로 정의된 명제의 생성자입니다(즉, 타입이 함의인 것이면 무엇이든 됩니다). 줄여 쓰는 방법으로,

```coq
Hint Constructors c : core.
```

라고 쓰면 `c`의 귀납적 정의에 있는 생성자 _전부_에 대해 `Hint` `Resolve`를 하라고 Rocq에 지시할 수 있습니다.

```coq
Hint Unfold d : core.
```

를 추가해야 할 때도 있습니다. 여기서 `d`는 정의된 기호로, 이렇게 하면 `auto`가 `d`가 쓰인 곳을 펼칠 줄 알게 되어 자신이 아는 보조정리를 적용할 가능성이 더 넓어집니다.

(`core` 외에) 필요할 때만 활성화할 수 있는 특화된 힌트 데이터베이스를 정의하는 것도 가능합니다. 실제로 `core`를 어지럽히는 대신 자기만의 힌트 데이터베이스를 만드는 것이 좋은 스타일입니다.

자세한 내용은 Rocq 참조 매뉴얼을 보세요.

```coq (links := 13)
Hint Resolve le_antisym : core.

Example auto_example_6' : ∀ n m p q : nat,
  (p = q → (n ≤ m ∧ m ≤ n)) →
  p = q →
  n = m.
Proof.
  auto. (* 데이터베이스에서 힌트를 가져옴 *)
Qed.

Definition is_fortytwo x := (x = 42).

Example auto_example_7: ∀ x,
  (x ≤ 42 ∧ 42 ≤ x) → is_fortytwo x.
Proof.
  auto. (* 아무것도 하지 않음 *)
Abort.

Hint Unfold is_fortytwo : core.

Example auto_example_7' : ∀ x,
  (x ≤ 42 ∧ 42 ≤ x) → is_fortytwo x.
Proof.
  auto. (* 이것도 시도해 보세요: info_auto. *)
Qed.
```

예제 위에 있는 `Hint` `Unfold` `is_fortytwo` 명령이 필요하다는 점에 유의하세요. 보통의 `apply` 택틱과 달리, `auto`가 수행하는 `simple` `apply` 단계는 자동 펼치기를 전혀 하지 않기 때문입니다.

`auto`를 써서 증명 스크립트를 단순화하면서 `ceval_deterministic`을 한 차례 다듬어 봅시다.

```coq (links := 14)
Theorem ceval_deterministic': ∀ c st st₁ st₂,
  st =[ c ]=> st₁  →
  st =[ c ]=> st₂ →
  st₁ = st₂.
Proof.
  intros c st st₁ st₂ E₁ E₂.
  generalize dependent st₂.
  induction E₁; intros st₂ E₂;
    inversion E₂; subst; (* <- ;로 끝남 *)
    auto. (* <---- 여기가 auto를 시도해 보기 좋은 곳 하나 *)
  - (* E_Seq *)
    rewrite (IHE1_1 st'0 H₁) in ×.
    auto. (* <---- 여기도 하나 *)
  - (* E_IfTrue *)
    rewrite H in H₅. discriminate.
  - (* E_IfFalse *)
    rewrite H in H₅. discriminate.
  - (* E_WhileFalse *)
    rewrite H in H₂. discriminate.
  - (* E_WhileTrue, b가 false인 경우 *)
    rewrite H in H₄. discriminate.
  - (* E_WhileTrue, b가 true인 경우 *)
    rewrite (IHE1_1 st'0 H₃) in ×.
    auto. (* <---- 그리고 또 하나 *)
Qed.
```

증명 안에서 특정 택틱을 여러 번 쓸 때는 `Proof` 명령의 변형을 써서 그 택틱을 증명 안의 기본 택틱으로 만들 수 있습니다. `Proof` `with` `t`라고 쓰면(`t`는 임의의 택틱) 증명 안에서 `t₁...`이라고 쓴 것이 `t₁;t`를 줄여 쓴 것으로 취급됩니다. 예시로, 앞의 증명을 `Proof` `with` `auto`를 써서 다시 쓴 버전을 보입니다.

```coq (links := 15)
Theorem ceval_deterministic'_alt: ∀ c st st₁ st₂,
  st =[ c ]=> st₁ →
  st =[ c ]=> st₂ →
  st₁ = st₂.
Proof with auto.
  intros c st st₁ st₂ E₁ E₂.
  generalize dependent st₂.
  induction E₁; intros st₂ E₂;
    inversion E₂; subst...
  - (* E_Seq *)
    rewrite (IHE1_1 st'0 H₁) in ×...
  - (* E_IfTrue *)
    rewrite H in H₅. discriminate.
  - (* E_IfFalse *)
    rewrite H in H₅. discriminate.
  - (* E_WhileFalse *)
    rewrite H in H₂. discriminate.
  - (* E_WhileTrue, b가 false인 경우 *)
    rewrite H in H₄. discriminate.
  - (* E_WhileTrue, b가 true인 경우 *)
    rewrite (IHE1_1 st'0 H₃) in ×...
Qed.
```

## 연습문제
%%%
tag := "Auto-lab504"
number := false
%%%

```coq (links := 16)
From LF Require IndProp.

Module Exercises.

Import IndProp. Import Pumping.
```

### 연습문제: 별 1개, 표준 (pumping\_constant\_ge\_1\_redux)
%%%
tag := "Auto-lab505"
number := false
%%%

`auto`, `lia`, `;`을 써서 이 보조정리를 "한" 줄로 다시 증명해 보세요. {ref "IndProp"}[IndProp]에 있는 "공식" 증명은 열두 줄쯤 됩니다.

```coq (links := 17)
Lemma pumping_constant_ge_1 :
  ∀ T (re : reg_exp T),
    pumping_constant re ≥ 1.
(* 여기를 채우세요 *) Admitted.
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_pumping_constant_ge_1_redux : option (nat×string) := None.
☐
```

### 정규 표현식 최적화 연습문제
%%%
tag := "Auto-lab506"
number := false
%%%

#### 연습문제: 별 3개, 표준 (re\_opt\_match\_auto)
%%%
tag := "Auto-lab507"
number := false
%%%

자동화의 이점을 보여 주는 간단한 예로, {ref "IndProp"}[IndProp]에서 형식화했던 정규 표현식에 관한 문제를 하나 더 생각해 봅시다. 주어진 문자열 집합은 서로 다른 여러 정규 표현식으로 나타낼 수 있습니다. 예를 들어 `App` `EmptyString` `re`는 `re`와 정확히 같은 문자열들에 매치됩니다. 이 사실을 정규 표현식 전체에 걸쳐 적용해서, 임의의 정규 표현식을 더 단순할 수도 있는 정규 표현식으로 "최적화"하는 함수를 작성할 수 있습니다. (단순하게 하려고, 이 함수는 다른 최적화의 결과로 생겨나는 식은 최적화하지 않는다는 점에 유의하세요.)

```coq (links := 18)
Fixpoint re_opt {T:Type} (re: reg_exp T) : reg_exp T :=
  match re with
  | App _ EmptySet ⇒ EmptySet
  | App EmptyStr re₂ ⇒ re_opt re₂
  | App re₁ EmptyStr ⇒ re_opt re₁
  | App re₁ re₂ ⇒ App (re_opt re₁) (re_opt re₂)
  | Union EmptySet re₂ ⇒ re_opt re₂
  | Union re₁ EmptySet ⇒ re_opt re₁
  | Union re₁ re₂ ⇒ Union (re_opt re₁) (re_opt re₂)
  | Star EmptySet ⇒ EmptyStr
  | Star EmptyStr ⇒ EmptyStr
  | Star re ⇒ Star (re_opt re)
  | EmptySet ⇒ EmptySet
  | EmptyStr ⇒ EmptyStr
  | Char x ⇒ Char x
  end.
```

우리는 정규 표현식과 그 "최적화된" 형태가 동치임을 보이고 싶습니다. 다음은 그 정확성을 (한 방향으로) 보이는, 믿을 수 없을 만큼 지루한 수동 증명입니다.

```coq (links := 19)
Lemma re_opt_match : ∀ T (re: reg_exp T) s,
  s =~ re → s =~ re_opt re.
Proof.
  intros T re s M.
  induction M
    as [| x'
       | s₁ re₁ s₂ re₂ Hmatch1 IH₁ Hmatch2 IH₂
       | s₁ re₁ re₂ Hmatch IH | s₂ re₁ re₂ Hmatch IH
       | re | s₁ s₂ re Hmatch1 IH₁ Hmatch2 IH₂].
  - (* MEmpty *) simpl. apply MEmpty.
  - (* MChar *) simpl. apply MChar.
  - (* MApp *) simpl.
    destruct re₁.
    + inversion IH₁.
    + inversion IH₁. simpl. destruct re₂.
      × apply IH₂.
      × apply IH₂.
      × apply IH₂.
      × apply IH₂.
      × apply IH₂.
      × apply IH₂.
    + destruct re₂.
      × inversion IH₂.
      × inversion IH₂. rewrite app_nil_r. apply IH₁.
      × apply MApp.
        -- apply IH₁.
        -- apply IH₂.
      × apply MApp.
        -- apply IH₁.
        -- apply IH₂.
      × apply MApp.
        -- apply IH₁.
        -- apply IH₂.
      × apply MApp.
        -- apply IH₁.
        -- apply IH₂.
    + destruct re₂.
      × inversion IH₂.
      × inversion IH₂. rewrite app_nil_r. apply IH₁.
      × apply MApp.
        -- apply IH₁.
        -- apply IH₂.
      × apply MApp.
        -- apply IH₁.
        -- apply IH₂.
      × apply MApp.
        -- apply IH₁.
        -- apply IH₂.
      × apply MApp.
        -- apply IH₁.
        -- apply IH₂.
    + destruct re₂.
      × inversion IH₂.
      × inversion IH₂. rewrite app_nil_r. apply IH₁.
      × apply MApp.
        -- apply IH₁.
        -- apply IH₂.
      × apply MApp.
        -- apply IH₁.
        -- apply IH₂.
      × apply MApp.
        -- apply IH₁.
        -- apply IH₂.
      × apply MApp.
        -- apply IH₁.
        -- apply IH₂.
    + destruct re₂.
      × inversion IH₂.
      × inversion IH₂. rewrite app_nil_r. apply IH₁.
      × apply MApp.
        -- apply IH₁.
        -- apply IH₂.
      × apply MApp.
        -- apply IH₁.
        -- apply IH₂.
      × apply MApp.
        -- apply IH₁.
        -- apply IH₂.
      × apply MApp.
        -- apply IH₁.
        -- apply IH₂.
  - (* MUnionL *) simpl.
    destruct re₁.
    + inversion IH.
    + destruct re₂.
      × apply IH.
      × apply MUnionL. apply IH.
      × apply MUnionL. apply IH.
      × apply MUnionL. apply IH.
      × apply MUnionL. apply IH.
      × apply MUnionL. apply IH.
    + destruct re₂.
      × apply IH.
      × apply MUnionL. apply IH.
      × apply MUnionL. apply IH.
      × apply MUnionL. apply IH.
      × apply MUnionL. apply IH.
      × apply MUnionL. apply IH.
    + destruct re₂.
      × apply IH.
      × apply MUnionL. apply IH.
      × apply MUnionL. apply IH.
      × apply MUnionL. apply IH.
      × apply MUnionL. apply IH.
      × apply MUnionL. apply IH.
    + destruct re₂.
      × apply IH.
      × apply MUnionL. apply IH.
      × apply MUnionL. apply IH.
      × apply MUnionL. apply IH.
      × apply MUnionL. apply IH.
      × apply MUnionL. apply IH.
    + destruct re₂.
      × apply IH.
      × apply MUnionL. apply IH.
      × apply MUnionL. apply IH.
      × apply MUnionL. apply IH.
      × apply MUnionL. apply IH.
      × apply MUnionL. apply IH.
  - (* MUnionR *) simpl.
    destruct re₁.
    + apply IH.
    + destruct re₂.
      × inversion IH.
      × apply MUnionR. apply IH.
      × apply MUnionR. apply IH.
      × apply MUnionR. apply IH.
      × apply MUnionR. apply IH.
      × apply MUnionR. apply IH.
    + destruct re₂.
      × inversion IH.
      × apply MUnionR. apply IH.
      × apply MUnionR. apply IH.
      × apply MUnionR. apply IH.
      × apply MUnionR. apply IH.
      × apply MUnionR. apply IH.
    + destruct re₂.
      × inversion IH.
      × apply MUnionR. apply IH.
      × apply MUnionR. apply IH.
      × apply MUnionR. apply IH.
      × apply MUnionR. apply IH.
      × apply MUnionR. apply IH.
    + destruct re₂.
      × inversion IH.
      × apply MUnionR. apply IH.
      × apply MUnionR. apply IH.
      × apply MUnionR. apply IH.
      × apply MUnionR. apply IH.
      × apply MUnionR. apply IH.
    + destruct re₂.
      × inversion IH.
      × apply MUnionR. apply IH.
      × apply MUnionR. apply IH.
      × apply MUnionR. apply IH.
      × apply MUnionR. apply IH.
      × apply MUnionR. apply IH.
 - (* MStar0 *) simpl.
    destruct re.
    + apply MEmpty.
    + apply MEmpty.
    + apply MStar0.
    + apply MStar0.
    + apply MStar0.
    + simpl.
      destruct re.
      × apply MStar0.
      × apply MStar0.
      × apply MStar0.
      × apply MStar0.
      × apply MStar0.
      × apply MStar0.
 - (* MStarApp *) simpl.
   destruct re.
   + inversion IH₁.
   + inversion IH₁. inversion IH₂. apply MEmpty.
   + apply star_app.
     × apply MStar1. apply IH₁.
     × apply IH₂.
   + apply star_app.
     × apply MStar1. apply IH₁.
     × apply IH₂.
   + apply star_app.
     × apply MStar1. apply IH₁.
     × apply IH₂.
   + apply star_app.
     × apply MStar1. apply IH₁.
     × apply IH₂.
Qed.
```

`auto`를 써서 이 증명을 줄여 보세요. 위의 증명은 200줄 정도입니다. 이를 비슷한 밀도로 50줄 이하로 줄이세요. `apply`를 쓰는 곳을 모두 없애서, 정규 표현식에 관한 특정 생성자와 보조정리의 이름을 일일이 댈 필요가 없게 만드세요.

힌트: 상향식으로 접근하면 됩니다. 먼저 아래에 증명 전체를 복사해 붙여 넣습니다. 그런 다음 가장 안쪽의 글머리 기호부터 자동화하면서 바깥쪽으로 나아갑니다. 증명 전체가 여전히 컴파일되는지 자주 다시 확인하세요. 컴파일되지 않으면, 컴파일되는 증명으로 돌아갈 때까지 가장 최근에 한 변경을 되돌리세요.

```coq (links := 20)
Lemma re_opt_match'' : ∀ T (re: reg_exp T) s,
  s =~ re → s =~ re_opt re.
Proof.
(* 여기를 채우세요 *) Admitted.
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_re_opt_match'' : option (nat×string) := None.
☐
```

### 선택 사항인 펌핑 연습문제
%%%
tag := "Auto-lab508"
number := false
%%%

#### 연습문제: 별 3개, 고급, 선택 (pumping\_redux\_strong)
%%%
tag := "Auto-lab509"
number := false
%%%

`auto`, `lia`, `repeat`, `;`, `try` 등을 써서 {ref "IndProp"}[IndProp]의 선택 연습문제였던 더 강한 펌핑 보조정리의 공식 증명을 줄여 보세요.

```coq (links := 21)
Lemma pumping : ∀ T (re : reg_exp T) s,
    s =~ re →
    pumping_constant re ≤ length s →
    ∃ s₁ s₂ s₃,
      s = s₁ ++ s₂ ++ s₃ ∧
        s₂ ≠ [] ∧
        length s₁ + length s₂ ≤ pumping_constant re ∧
        ∀ m, s₁ ++ napp m s₂ ++ s₃ =~ re.
Proof.
  (* 여기를 채우세요 *) Admitted.
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_pumping_redux_strong : option (nat×string) := None.
☐
```

```coq (links := 22)
End Exercises.
```

# 가설 찾기
%%%
tag := "Auto-lab510"
file := "Searching-For-Hypotheses"
number := false
%%%

증명이 더 단순해지긴 했지만 여전히 짜증스러울 만큼 반복이 많습니다. 먼저 모순인 경우들부터 처리해 봅시다. 이 경우들은 모두

```coq
H₁: beval st b = false
```

와

```coq
H₂: beval st b = true
```

를 둘 다 가설로 가진 상황에서 나타납니다. 모순은 뻔하지만 그것을 보이는 일은 조금 번거롭습니다. 두 가설 `H₁`과 `H₂`를 찾아낸 다음 `rewrite`를 하고 이어서 `discriminate`를 해야 합니다. 이 과정을 자동화하고 싶습니다.

(사실 Rocq에는 이 경우의 일을 해 주는 `congruence`라는 내장 택틱이 있습니다. 순방향 탐색 택틱을 손으로 만드는 방법을 보여 주기 위해, 지금은 이 택틱을 무시하겠습니다.)

첫 단계로, Ltac으로 작은 함수를 작성해서 문제의 스크립트 조각을 추상화할 수 있습니다.

```coq (links := 23)
Ltac rwd H₁ H₂ := rewrite H₁ in H₂; discriminate.

Theorem ceval_deterministic'': ∀ c st st₁ st₂,
  st =[ c ]=> st₁  →
  st =[ c ]=> st₂ →
  st₁ = st₂.
Proof.
  intros c st st₁ st₂ E₁ E₂.
  generalize dependent st₂;
  induction E₁; intros st₂ E₂; inversion E₂; subst; auto.
  - (* E_Seq *)
    rewrite (IHE1_1 st'0 H₁) in ×.
    auto.
  - (* E_IfTrue *)
    rwd H H₅. (* <----- *)
  - (* E_IfFalse *)
    rwd H H₅. (* <----- *)
  - (* E_WhileFalse *)
    rwd H H₂. (* <----- *)
  - (* E_WhileTrue - b가 false *)
    rwd H H₄. (* <----- *)
  - (* EWhileTrue - b가 true *)
    rewrite (IHE1_1 st'0 H₃) in ×.
    auto. Qed.
```

조금 나아졌지만, 우리가 정말 원하는 것은 Rocq가 관련된 가설을 대신 찾아 주는 것입니다. Ltac의 `match` `goal` 기능을 쓰면 그렇게 할 수 있습니다.

```coq (links := 24)
Ltac find_rwd :=
  match goal with
    H₁: ?E = true, H₂: ?E = false ⊢ _
       ⇒
    rwd H₁ H₂
  end.
```

이 `match` `goal`은 등식 형태를 가진 서로 다른 두 가설, 즉 왼쪽에는 같은 임의의 식 `E`가 있고 오른쪽에는 서로 충돌하는 불리언 값이 있는 두 가설을 찾습니다. 그런 가설들을 찾으면 그 이름을 `H₁`과 `H₂`에 바인딩하고, `H₁`과 `H₂`에 `rwd` 택틱을 적용합니다.

귀납법의 각 경우마다 호출하는 택틱들에 이 택틱을 추가하면 모순인 경우가 모두 처리됩니다.

```coq (links := 25)
Theorem ceval_deterministic''': ∀ c st st₁ st₂,
  st =[ c ]=> st₁  →
  st =[ c ]=> st₂ →
  st₁ = st₂.
Proof.
  intros c st st₁ st₂ E₁ E₂.
  generalize dependent st₂;
  induction E₁; intros st₂ E₂; inversion E₂; subst;
       try find_rwd;                                  (* <------ *)
       auto.
  - (* E_Seq *)
    rewrite (IHE1_1 st'0 H₁) in ×.
    auto.
  - (* E_WhileTrue - b가 true *)
    rewrite (IHE1_1 st'0 H₃) in ×.
    auto. Qed.
```

남은 경우들을 살펴봅시다. 이들은 모두 필요한 조건을 가설에 넣어 준 뒤 그 가설로 재작성하는 일을 포함합니다. 재작성에 쓸 관련 가설을 찾는 작업을 자동화할 수 있습니다.

```coq (links := 26)
Ltac find_eqn :=
  match goal with
    H₁: ∀ x, ?P x → ?L = ?R,
    H₂: ?P ?X
    ⊢ _
    ⇒ rewrite (H₁ X H₂) in ×
  end.
```

패턴 `∀` `x,` `?P` `x` `→` `?L` `=` `?R`은 "모든 `x`에 대해, _`x`에 관한 어떤 성질_이 _어떤 등식_을 함의한다"라는 형태의 가설이면 무엇에든 매치됩니다. `x`의 성질은 패턴 변수 `P`에 바인딩되고, 등식의 좌변과 우변은 `L`과 `R`에 바인딩됩니다. 이 가설의 이름은 `H₁`에 바인딩됩니다. 그다음 패턴 `?P` `?X`는 어떤 구체적인 `X`에 대해 `P`가 성립한다는 증거를 제공하는 가설이면 무엇에든 매치됩니다. 두 패턴이 모두 성공하면 (양화된 `x`를 `X`로 인스턴스화하고 `P` `X`에 필요한 증거로 `H₂`를 넘겨서) 모든 가설과 목표에 `rewrite` 택틱을 적용합니다.

```coq (links := 27)
Theorem ceval_deterministic'''': ∀ c st st₁ st₂,
  st =[ c ]=> st₁  →
  st =[ c ]=> st₂ →
  st₁ = st₂.
Proof.
  intros c st st₁ st₂ E₁ E₂.
  generalize dependent st₂;
  induction E₁; intros st₂ E₂; inversion E₂; subst;
    try find_rwd;
    try find_eqn;    (* <------- *)
    auto.
Qed.
```

이 접근법의 큰 소득은 새 증명 스크립트가 언어의 변화에 더 잘 견딘다는 점입니다. 이를 시험해 보기 위해, 언어에 `REPEAT` 명령을 추가해 봅시다.

```coq (links := 28)
Module Repeat.

Inductive com : Type :=
  | CSkip
  | CAsgn (x : string) (a : aexp)
  | CSeq (c₁ c₂ : com)
  | CIf (b : bexp) (c₁ c₂ : com)
  | CWhile (b : bexp) (c : com)
  | CRepeat (c : com) (b : bexp).
```

`REPEAT`는 `while`과 비슷하게 동작하지만, 루프 조건을 본문을 한 번 실행할 때마다 그 _뒤에_ 검사하고, 조건이 _거짓_인 동안 루프를 반복한다는 점이 다릅니다. 이 때문에 본문은 언제나 적어도 한 번은 실행됩니다.

```coq (links := 29)
Notation "'repeat' x 'until' y 'end'" :=
         (CRepeat x y)
            (in custom com at level 0,
             x at level 99, y at level 99).
Notation "'skip'"  :=
         CSkip (in custom com at level 0).
Notation "x := y"  :=
         (CAsgn x y)
            (in custom com at level 0, x constr at level 0,
             y at level 85, no associativity).
Notation "x ; y" :=
         (CSeq x y)
           (in custom com at level 90, right associativity).
Notation "'if' x 'then' y 'else' z 'end'" :=
         (CIf x y z)
           (in custom com at level 89, x at level 99,
            y at level 99, z at level 99).
Notation "'while' x 'do' y 'end'" :=
         (CWhile x y)
            (in custom com at level 89, x at level 99, y at level 99).

Reserved Notation "st '=[' c ']=>' st'"
         (at level 40, c custom com at level 99, st' constr at next level).

Inductive ceval : com → state → state → Prop :=
  | E_Skip : ∀ st,
      st =[ skip ]=> st
  | E_Asgn  : ∀ st a₁ n x,
      aeval st a₁ = n →
      st =[ x := a₁ ]=> (x !-> n ; st)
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
  | E_RepeatEnd : ∀ st st' b c,
      st  =[ c ]=> st' →
      beval st' b = true →
      st  =[ repeat c until b end ]=> st'
  | E_RepeatLoop : ∀ st st' st'' b c,
      st  =[ c ]=> st' →
      beval st' b = false →
      st' =[ repeat c until b end ]=> st'' →
      st  =[ repeat c until b end ]=> st''

  where "st =[ c ]=> st'" := (ceval c st st').
```

결정성 증명을 처음 시도해 보면 완전히 성공하지는 못합니다. `E_RepeatEnd`와 `E_RepeatLoop` 경우를 앞서 만든 자동화가 처리하지 못합니다.

```coq (links := 30)
Theorem ceval_deterministic: ∀ c st st₁ st₂,
  st =[ c ]=> st₁  →
  st =[ c ]=> st₂ →
  st₁ = st₂.
Proof.
  intros c st st₁ st₂ E₁ E₂.
  generalize dependent st₂;
  induction E₁;
    intros st₂ E₂; inversion E₂; subst; try find_rwd; try find_eqn; auto.
  - (* E_RepeatEnd *)
    + (* b가 false로 평가됨 (모순) *)
       find_rwd.
       (* 이런: find_rwd가 왜 이걸 이미 풀어 주지 않았을까?
          답: 순서를 잘못 썼기 때문입니다. *)
  - (* E_RepeatLoop *)
     + (* b가 true로 평가됨 (모순) *)
        find_rwd.
Qed.
```

다행히 이를 고치려면 `find_eqn`과 `find_rwd`를 호출하는 순서만 맞바꾸면 됩니다.

```coq (links := 31)
Theorem ceval_deterministic': ∀ c st st₁ st₂,
  st =[ c ]=> st₁  →
  st =[ c ]=> st₂ →
  st₁ = st₂.
Proof.
  intros c st st₁ st₂ E₁ E₂.
  generalize dependent st₂;
  induction E₁;
    intros st₂ E₂; inversion E₂; subst; try find_eqn; try find_rwd; auto.
Qed.

End Repeat.
```

이 예제들은 Rocq에서 "초자동화(hyper-automation)"로 무엇을 할 수 있는지 맛보기로 보여 줄 뿐입니다. `match` `goal`의 세부 사항은 조금 까다롭습니다(그리고 솔직히 말해, 이를 쓰는 스크립트를 디버깅하는 일은 그다지 즐겁지 않습니다). 하지만 지루함을 피하고 증명을 "미래에도 끄떡없게" 만들기 위해, 적어도 간단한 용도로라도 증명에 넣어 볼 가치는 충분합니다.

# `eapply`와 `eauto` 택틱
%%%
tag := "Auto-lab511"
file := "The-eapply-and-eauto-tactics"
number := false
%%%

이 장을 마무리하면서 Rocq의 편의 기능을 하나 더 살펴봅시다. 바로 양화사의 인스턴스화를 뒤로 미루는 기능입니다. 이 기능이 왜 필요한지 보기 위해, {ref "Imp"}[Imp] 장에 나온 다음 예제를 떠올려 봅시다.

```coq (links := 32)
Example ceval_example1:
  empty_st =[
    X := 2;
    if (X ≤ 1)
      then Y := 3
      else Z := 4
    end
  ]=> (Z !-> 4 ; X !-> 2).
Proof.
  (* 중간 상태 st'의 값을 우리가 직접 제공합니다... *)
  apply E_Seq with (st' := X !-> 2).
  - apply E_Asgn. reflexivity.
  - apply E_IfFalse.
    + reflexivity.
    + apply E_Asgn. reflexivity.
Qed.
```

증명의 첫 단계에서 우리는 Rocq가 `E_Seq` 생성자의 "숨은" 인자를 인스턴스화할 수 있도록 꽤 긴 식을 명시적으로 제공해야 했습니다. 그래야 했던 이유는 `E_Seq`의 정의...

```coq
E_Seq : ∀ c₁ c₂ st st' st'',
  st  =[ c₁ ]=> st'  →
  st' =[ c₂ ]=> st'' →
  st  =[ c₁ ; c₂ ]=> st''
```

에서는 결론에 나타나지 않는 변수 `st'`에 대해 양화가 이루어지므로, 결론을 목표 상태와 단일화해도 Rocq가 이 변수에 알맞은 값을 찾는 데 도움이 되지 않기 때문입니다. `with`를 빼면 이 단계는 실패합니다("Error: Unable to find an instance for the variable `st'`").

이 오류가 어처구니없는 이유는, `st'`에 알맞은 값이 바로 다음 단계, 즉 `E_Asgn`을 적용하는 단계에서 사실 뻔히 드러나기 때문입니다. Rocq가 그 단계에 이를 때까지 그냥 기다려 줄 수 있다면 우리가 값을 명시적으로 줄 필요가 없을 것입니다. `eapply` 택틱이 바로 이것을 가능하게 해 줍니다.

```coq (links := 33)
Example ceval'_example1:
  empty_st =[
    X := 2;
    if (X ≤ 1)
      then Y := 3
      else Z := 4
    end
  ]=> (Z !-> 4 ; X !-> 2).
Proof.
  (* 1 *) eapply E_Seq. (* 존재 변수 ?st' 도입 *)
  - (* 2 *) apply E_Asgn. (* ?st' 자리를 X !-> ?n으로 인스턴스화함;
                       새 존재 변수 ?n을 사용 *)
    (* 3 *) simpl. reflexivity. (* ?n을 2로 인스턴스화함 *)
  - (* 4 *) apply E_IfFalse.
    + reflexivity.
    + apply E_Asgn. reflexivity.
Qed.
```

`eapply` `H` 택틱은 `apply` `H`와 똑같이 동작하지만, 목표 상태를 `H`의 결론과 단일화하고 나서, 그 과정에서 도입된 변수들이 단일화 중에 모두 구체적인 값을 얻었는지 검사하는 일을 건너뛴다는 점이 다릅니다.

위의 증명을 한 단계씩 실행해 보면, 위치 `1`의 목표 상태에서 생성된 두 하위 목표 모두에 _존재 변수_ `?st'`에 대한 언급이 들어 있는 것을 볼 수 있습니다. 다음 단계(위치 `2`로 넘어가는 단계)는 `?st'` 자리를 구체적인 값으로 채웁니다. 이 새 값에는 새로운 존재 변수 `?n`이 들어 있는데, 이 변수는 이어지는 위치 `3`의 `reflexivity` 단계에서 인스턴스화됩니다. 두 번째 하위 목표(위치 `4`)에 대한 작업을 시작하면, 이 하위 목표에 나타난 `?st'` 자리가 첫 번째 하위 목표를 처리하는 동안 주어진 값으로 바뀌어 있는 것을 볼 수 있습니다.

지금까지 본 택틱 가운데 몇몇, 예를 들어 `∃`, `constructor`, `auto`에도 `eapply`와 비슷한 변형이 있습니다.

예를 들어 Rocq는 `∃` 외에 `eexists` 택틱도 제공합니다. `∃` `x,` `P` `x` 형태의 목표를 증명할 때, `∃` `t` 택틱은 구체적인 항 `t`를 제공하도록 요구하고 목표를 `P` `t`로 바꿉니다. 반면 `eexists` 택틱은 그 자리에 새 존재 변수 `?x`를 도입해서 목표 `P` `?x`를 남깁니다. `?x`의 값은 나중의 어떤 증명 단계에서 단일화를 통해 정해져야 합니다.

```coq (links := 34)
Example eexists_example : ∃ s',
  (Y !-> 1 ; X !-> 2) =[
    if (X ≤ Y)
      then Z := Y - X
      else Y := X + Z
    end
  ]=> s'.
Proof.
  eexists. eapply E_IfFalse.
  - reflexivity.
  - eapply E_Asgn. reflexivity.
Qed.
```

마찬가지로, `eapply`와 `apply`의 관계는 `econstructor`와 `constructor`의 관계와 같습니다. `ceval'_example1`의 증명에서 `eapply` `E_Seq` 대신 `econstructor`라고 쓸 수도 있었습니다. 그러면 Rocq가 맞는 생성자(`E_Seq`)를 고르고, 중간 상태는 나중 단계에서 정해지도록 존재 변수로 남겨 둡니다. `econstructor`를 써서 그 증명을 다시 쓰면 다음과 같습니다.

```coq (links := 35)
Example econstructor_example :
  empty_st =[
    X := 2;
    if (X ≤ 1)
      then Y := 3
      else Z := 4
    end
  ]=> (Z !-> 4 ; X !-> 2).
Proof.
  econstructor.
  - apply E_Asgn. reflexivity.
  - apply E_IfFalse.
    + reflexivity.
    + apply E_Asgn. reflexivity.
Qed.
```

`eauto` 택틱은 `auto`처럼 동작하지만 `apply` 대신 `eapply`를 사용합니다. 예제에서 써 보기 전에, `eauto`가 증명 탐색의 일부로 `ceval`의 생성자들과 `state` 및 `total_map`의 정의를 사용하도록 힌트를 몇 가지 줍니다.

```coq (links := 36)
Hint Constructors ceval : core.
(* HIDE CH: `Hint Transparent`가 필요 없는 다른 예제를 고르는 편이
   더 나을 것 같습니다 *)
Hint Transparent state total_map : core.

Example eauto_example : ∃ s',
  (Y !-> 1 ; X !-> 2) =[
    if (X ≤ Y)
      then Z := Y - X
      else Y := X + Z
    end
  ]=> s'.
Proof. info_eauto. Qed.
```

`info_eauto`를 쓰면 `eauto`가 어떤 사실들을 사용하는지 볼 수 있습니다.

전문가의 팁: `eapply`와 `eauto`가 `apply`와 `auto`보다 강력하니 언제나 이것들만 쓰면 되겠다고 생각할 수도 있습니다. 안타깝게도 이것들은 상당히 더 느리기도 하며, 특히 `eauto`가 그렇습니다. Rocq 전문가들은 대개 `apply`와 `auto`를 쓰고, 보통 버전으로 일이 해결되지 않을 때만 `e` 버전으로 바꾸는 경향이 있습니다.

# 존재 변수에 대한 제약
%%%
tag := "Auto-lab512"
file := "Constraints-on-Existential-Variables"
number := false
%%%

`Qed`가 성공하려면 증명이 끝날 때까지 모든 존재 변수가 정해져야 합니다. 그렇지 않으면 Rocq는 (당연하게도) 증명을 받아들이지 않습니다. Rocq 택틱은 증명 객체를 만들어 내며, 존재 변수가 들어 있는 증명 객체는 완전하지 않다는 점을 기억하세요.

```coq (links := 37)
Lemma silly1 : ∀ (P : nat → nat → Prop) (Q : nat → Prop),
  (∀ x y : nat, P x y) →
  (∀ x y : nat, P x y → Q x) →
  Q 42.
Proof.
  intros P Q HP HQ. eapply HQ. apply HP. Unshelve. exact 0.
```

Rocq는 `apply` `HP` 다음에 경고를 냅니다. "All the remaining goals are on the shelf"라는 경고는 최상위 증명 의무는 모두 끝냈지만 그 과정에서 나중에 하려고 몇 가지를 선반에 치워 두었고, 그것들을 아직 끝내지 않았다는 뜻입니다. 이 상태에서 `Qed`로 증명을 닫으려고 하면 오류가 납니다. (직접 해 보세요!)

```coq
Abort.
```

또 다른 제약은, 존재 변수가 만들어진 시점에 존재하지 않던 일반 변수를 포함하는 항으로는 그 존재 변수를 인스턴스화할 수 없다는 것입니다. (이런 기술적 제약을 두는 이유는, 그런 인스턴스화를 허용하면 Rocq 논리의 일관성이 깨지기 때문입니다.)

```coq (links := 38)
Lemma silly2 :
  ∀ (P : nat → nat → Prop) (Q : nat → Prop),
  (∃ y, P 42 y) →
  (∀ x y : nat, P x y → Q x) →
  Q 42.
Proof.
  intros P Q HP HQ. eapply HQ. destruct HP as [y HP'].
  Fail apply HP'.
```

세부 사항을 일부 생략하면 우리가 받는 오류는 다음과 같습니다.

```coq
cannot instantiate "?y" because "y" is not in its scope
```

이 경우에는 쉽게 고칠 수 있습니다. `eapply` `HQ`를 하기 _전에_ `destruct` `HP`를 하면 됩니다.

```coq (links := 39)
Abort.

Lemma silly2_fixed :
  ∀ (P : nat → nat → Prop) (Q : nat → Prop),
  (∃ y, P 42 y) →
  (∀ x y : nat, P x y → Q x) →
  Q 42.
Proof.
  intros P Q HP HQ. destruct HP as [y HP'].
  eapply HQ. apply HP'.
Qed.
```

마지막 단계의 `apply` `HP'` 택틱은 목표의 존재 변수를 변수 `y`와 단일화합니다.

이 경우에는 `assumption` 택틱이 통하지 않는다는 점에 유의하세요. 이 택틱은 존재 변수를 다루지 못하기 때문입니다. 하지만 Rocq는 `eassumption` 택틱도 제공하는데, 이 택틱은 전제 중 하나가 존재 변수의 인스턴스화를 고려했을 때 목표와 매치되면 그 목표를 풀어 줍니다. 원한다면 `apply` `HP'` 대신 이것을 쓸 수 있습니다.

```coq (links := 40)
Lemma silly2_eassumption : ∀ (P : nat → nat → Prop) (Q : nat → Prop),
  (∃ y, P 42 y) →
  (∀ x y : nat, P x y → Q x) →
  Q 42.
Proof.
  intros P Q HP HQ. destruct HP as [y HP']. eapply HQ. eassumption.
Qed.
```

`eauto` 택틱은 `eapply`와 `eassumption`을 사용하므로 증명을 한층 더 간결하게 만들어 줍니다.

```coq (links := 41)
Lemma silly2_eauto : ∀ (P : nat → nat → Prop) (Q : nat → Prop),
  (∃ y, P 42 y) →
  (∀ x y : nat, P x y → Q x) →
  Q 42.
Proof.
  intros P Q HP HQ. destruct HP as [y HP']. eauto.
Qed.
```

# 등식 해결기: `congruence` 택틱
%%%
tag := "Auto-lab513"
file := "Solver-for-Equalities-The-congruence-Tactic"
number := false
%%%

Rocq에는 특정 수학·논리 분야를 위한 알고리즘에 기반해서 특정한 종류의 목표를 자동으로 풀 수 있는 특수 목적 택틱이 여럿 있습니다. 그런 택틱 가운데 하나인 `lia`는 이미 {ref "Imp"}[Imp]에서 소개했고, 여기서는 하나를 더 배웁니다. 바로 `congruence`입니다.

`lia` 택틱은 덧셈과 곱셈에 관한 사실을 이용해 등식을 증명합니다. 이런 식을 다루는 더 기본적인 방법은, 식에 나타나는 모든 함수를 블랙박스로, 즉 함수의 동작에 대해 아무것도 알려져 있지 않은 것으로 간주하는 것입니다. 그래도 동등성 자체의 성질에 기대면 몇몇 식은 증명할 수 있습니다. 예를 들어 `f`나 `g`에 대해 아무것도 모르더라도 `y` `=` `f` `x` `→` `g` `y` `=` `g` `(f` `x)`는 증명할 수 있습니다.

```coq (links := 42)
Theorem eq_example1 :
  ∀ (A B C : Type) (f : A → B) (g : B → C) (x : A) (y : B),
    y = f x → g y = g (f x).
Proof.
  intros. rewrite H. reflexivity.
Qed.
```

동등성의 본질적인 성질은 다음과 같습니다.

* 반사적입니다

* 대칭적입니다

* 추이적입니다

* _합동_(congruence)입니다. 즉, 함수 적용과 술어 적용을 거쳐도 보존됩니다.

위의 증명에서 `rewrite`를 할 때 사용하는 것이 바로 이 합동 성질입니다. 즉, `a` `=` `b`이면 `f` `a` `=` `f` `b`입니다. ({ref "ProofObjects"}[ProofObjects] 장에서는 이 아이디어를 "라이프니츠 동등성"이라는 이름으로 더 깊이 살펴봅니다.)

`congruence` 택틱은 해석되지 않은 함수와 그 밖의 기호들이 있는 동등성에 대한 결정 절차입니다.

```coq (links := 43)
Theorem eq_example1' :
  ∀ (A B C : Type) (f : A → B) (g : B → C) (x : A) (y : B),
    y = f x → g y = g (f x).
Proof.
  congruence.
Qed.
```

`congruence` 택틱은 생성자도 다룰 수 있어서, 생성자의 단사성과 생성자가 서로 구별된다는 사실까지 활용합니다.

```coq (links := 44)
Theorem eq_example2 : ∀ (n m o p : nat),
    (n, o) = (m, p) →
    n = m.
Proof.
  congruence.
Qed.

Theorem eq_example3 : ∀ (X : Type) (h : X) (t : list X),
    nil ≠ h :: t.
Proof.
  congruence.
Qed.
```

이로써 결정성 증명을 단순화하는 또 다른 방법이 생깁니다. 직접 만든 택틱을 쓰지 않고도 증명이 꽤 짧아집니다.

```coq (links := 45)
Theorem ceval_deterministic_congruence: ∀ c st st₁ st₂,
  st =[ c ]=> st₁  →
  st =[ c ]=> st₂ →
  st₁ = st₂.
Proof.
  intros c st st₁ st₂ E₁ E₂.
  generalize dependent st₂.
  induction E₁; intros st₂ E₂;
    inversion E₂; subst;
    auto;
    try congruence. (* <---- 이것이 이전에 rewrite와 discriminate로 증명했던
                             4가지 경우를 해결함 *)
  - (* E_Seq *)
    rewrite (IHE1_1 st'0 H₁) in ×.
    auto.
  - (* E_WhileTrue, b가 true인 경우 *)
    rewrite (IHE1_1 st'0 H₃) in ×.
    auto.
Qed.
```

## 연습문제: 별 2개, 표준 (automatic\_solvers)
%%%
tag := "Auto-lab514"
number := false
%%%

아래 연습문제들은 (비교적) 긴 수동 증명 스크립트로 증명할 수도 있지만, 각각 우리가 배운 자동 해결기(`congruence`나 `lia`)를 한 번 호출하는 것만으로 풀 수 있습니다.

```coq (links := 46)
Theorem cons_equal : ∀ {X} (n m: X) (l: list X),
    n = m → n :: l = m :: l.
Proof. (* 여기를 채우세요 *) Admitted.

Theorem plus_le_cancel_r : ∀ n m p : nat,
    n + p ≤ m + p → n ≤ m.
Proof. (* 여기를 채우세요 *) Admitted.

Theorem no_half : ∀ n,
    2 × n ≠ 1.
Proof. (* 여기를 채우세요 *) Admitted.

Theorem pair_equal : ∀ {X} (a b c d: X) (e: X × X),
    (a, (b, c)) = (d, e) →
    e = (d, c) →
    b = d.
Proof. (* 여기를 채우세요 *) Admitted.
☐
```

```coq
(* 2026-08-24 10:03 *)
```

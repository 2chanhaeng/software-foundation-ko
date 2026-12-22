import VersoManual
import SFVerso
import LF.Rel.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Rel: 관계의 성질" =>
%%%
tag := "Rel"
file := "Rel"
number := false
%%%

이 짧은 (선택 사항인) 장에서는 Rocq에서 이항 관계에 관한 몇 가지 기본 정의와 정리를 전개합니다. 핵심 정의는 실제로 쓰이는 곳(_Programming Language Foundations_의 [Smallstep](../plf/Smallstep/) 장)에서 다시 나오므로, 이런 개념에 이미 익숙한 독자는 이 장을 훑어보기만 하거나 건너뛰어도 괜찮습니다. 하지만 관계는 Rocq의 기본 추론 기능을 능숙하게 다루는 연습을 하기에도 좋은 소재이므로, `IndProp` 장을 마친 직후에 이 내용을 살펴보는 것도 도움이 될 것입니다.

```coq (links := 1)
Set Warnings "-notation-overridden".
From LF Require Export IndProp.
```

# 관계
%%%
tag := "Rel-lab405"
file := "Relations"
number := false
%%%

집합 `X` 위의 이항 _관계_란 `X`의 원소 두 개를 매개변수로 받는 명제들의 모임, 즉 `X`의 원소 쌍에 관한 명제입니다.

```coq (links := 2)
Definition relation (X: Type) := X → X → Prop.
```

조금 혼란스럽게도, Rocq 표준 라이브러리는 "관계"라는 일반적인 용어를 이 개념의 특정한 한 경우를 가리키는 데 가져다 씁니다. 라이브러리와 일관성을 유지하기 위해 우리도 똑같이 하겠습니다. 따라서 앞으로 Rocq 식별자 `relation`은 언제나 어떤 집합 _위의_ (그 집합과 자기 자신 사이의) 이항 관계를 가리킵니다. 반면 일상적인 수학 영어에서 "관계(relation)"라는 말은 이 특정한 개념을 가리킬 수도 있고, 서로 다를 수도 있는 임의 개수의 집합들 사이의 관계라는 더 일반적인 개념을 가리킬 수도 있습니다. 어느 쪽을 뜻하는지는 언제나 논의의 맥락에서 분명히 드러날 것입니다.

`nat` 위의 관계의 예로 "작거나 같다" 관계인 `le`가 있습니다. 보통 `n₁` `≤` `n₂`로 씁니다.

```coq (links := 3)
Print le.
(* ====> Inductive le (n : nat) : nat -> Prop :=
             le_n : n <= n
           | le_S : forall m : nat, n <= m -> n <= S m *)
Check le : nat → nat → Prop.
Check le : relation nat.
```

(왜 `Inductive` `le` `:` `relation` `nat...`로 시작하지 않고 이렇게 썼을까요? 첫 번째 `nat`을 `:`의 왼쪽에 두고 싶었기 때문입니다. 그렇게 하면 Rocq가 `≤`에 관해 추론할 때 쓰기에 조금 더 좋은 귀납 원리를 만들어 줍니다.)

# 기본 성질
%%%
tag := "Rel-lab406"
file := "Basic-Properties"
number := false
%%%

학부 이산수학 과목을 들어 본 사람이라면 누구나 알듯이, 관계 일반에 대해서는 할 이야기가 많습니다. 관계를 (반사적, 추이적 등으로) 분류하는 방법, 특정 종류의 관계에 대해 일반적으로 증명할 수 있는 정리, 한 관계에서 다른 관계를 만들어 내는 구성법 등이 있습니다. 예를 들면...

## 부분 함수
%%%
tag := "Rel-lab407"
number := false
%%%

집합 `X` 위의 관계 `R`이 _부분 함수_(partial function)라는 것은 모든 `x`에 대해 `R` `x` `y`를 만족하는 `y`가 많아야 하나라는 뜻입니다. 즉 `R` `x` `y₁`과 `R` `x` `y₂`가 함께 성립하면 `y₁` `=` `y₂`입니다.

```coq (links := 4)
Definition partial_function {X: Type} (R: relation X) :=
  ∀ x y₁ y₂ : X, R x y₁ → R x y₂ → y₁ = y₂.
```

예를 들어 `next_nat` 관계는 부분 함수입니다.

```coq (links := 5)
Inductive next_nat : nat → nat → Prop :=
  | nn n : next_nat n (S n).

Check next_nat : relation nat.

Theorem next_nat_partial_function :
  partial_function next_nat.
Proof.
  unfold partial_function.
  intros x y₁ y₂ H₁ H₂.
  inversion H₁. inversion H₂.
  reflexivity. Qed.
```

하지만 수에 대한 `≤` 관계는 부분 함수가 아닙니다. (모순을 이끌어 내기 위해 `≤`가 부분 함수라고 가정해 봅시다. 그러면 `0` `≤` `0`이고 `0` `≤` `1`이므로 `0` `=` `1`이 됩니다. 이는 말이 안 되므로 우리의 가정은 모순입니다.)

```coq (links := 6)
Theorem le_not_a_partial_function :
  ¬ (partial_function le).
Proof.
  unfold not. unfold partial_function. intros Hc.
  assert (0 = 1) as Nonsense. {
    apply Hc with (x := 0).
    - apply le_n.
    - apply le_S. apply le_n. }
  discriminate Nonsense. Qed.
```

### 연습문제: 별 2개, 표준, 선택 (total\_relation\_not\_partial\_function)
%%%
tag := "Rel-lab408"
number := false
%%%

{ref "IndProp"}[IndProp]\(의 연습문제)에서 정의한 `total_relation`이 부분 함수가 아님을 보이세요.

이 파일만 따로 채점할 수 있도록 여러분의 {ref "IndProp"}[IndProp]에 있는 `total_relation`의 정의를 여기에 복사해 넣으세요.

```coq (links := 7)
Inductive total_relation : nat → nat → Prop :=
  (* 여기를 채우세요 *)
.

Theorem total_relation_not_partial_function :
  ¬ (partial_function total_relation).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준, 선택 (empty\_relation\_partial\_function)
%%%
tag := "Rel-lab409"
number := false
%%%

{ref "IndProp"}[IndProp]\(의 연습문제)에서 정의한 `empty_relation`이 부분 함수임을 보이세요.

이 파일만 따로 채점할 수 있도록 여러분의 {ref "IndProp"}[IndProp]에 있는 `empty_relation`의 정의를 여기에 복사해 넣으세요.

```coq (links := 8)
Inductive empty_relation : nat → nat → Prop :=
  (* 여기를 채우세요 *)
.

Theorem empty_relation_partial_function :
  partial_function empty_relation.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 반사적 관계
%%%
tag := "Rel-lab410"
number := false
%%%

집합 `X` 위의 _반사적_ 관계란 `X`의 모든 원소가 자기 자신과 관계를 맺는 관계입니다.

```coq (links := 9)
Definition reflexive {X: Type} (R: relation X) :=
  ∀ a : X, R a a.

Theorem le_reflexive :
  reflexive le.
Proof.
  unfold reflexive. intros n. apply le_n. Qed.
```

## 추이적 관계
%%%
tag := "Rel-lab411"
number := false
%%%

`R` `a` `b`와 `R` `b` `c`가 성립할 때마다 `R` `a` `c`도 성립하면 관계 `R`은 _추이적_이라고 합니다.

```coq (links := 10)
Definition transitive {X: Type} (R: relation X) :=
  ∀ a b c : X, (R a b) → (R b c) → (R a c).

Theorem le_trans :
  transitive le.
Proof.
  intros n m o Hnm Hmo.
  induction Hmo.
  - (* le_n *) apply Hnm.
  - (* le_S *) apply le_S. apply IHHmo. Qed.

Theorem lt_trans:
  transitive lt.
Proof.
  unfold lt. unfold transitive.
  intros n m o Hnm Hmo.
  apply le_S in Hnm.
  apply le_trans with (a := (S n)) (b := (S m)) (c := o).
  apply Hnm.
  apply Hmo. Qed.
```

### 연습문제: 별 2개, 표준, 선택 (le\_trans\_hard\_way)
%%%
tag := "Rel-lab412"
number := false
%%%

`le_trans`를 쓰지 않고 귀납법으로 `lt_trans`를 좀 더 수고스럽게 증명할 수도 있습니다. 그렇게 해 보세요.

```coq (links := 11)
Theorem lt_trans' :
  transitive lt.
Proof.
  (* m이 o보다 작다는 증거에 대한 귀납법으로 증명하세요. *)
  unfold lt. unfold transitive.
  intros n m o Hnm Hmo.
  induction Hmo as [| m' Hm'o].
    (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준, 선택 (lt\_trans'')
%%%
tag := "Rel-lab413"
number := false
%%%

같은 것을 이번에는 `o`에 대한 귀납법으로 다시 증명하세요.

```coq (links := 12)
Theorem lt_trans'' :
  transitive lt.
Proof.
  unfold lt. unfold transitive.
  intros n m o Hnm Hmo.
  induction o as [| o'].
  (* 여기를 채우세요 *) Admitted.
```

☐

한편 `le`의 추이성을 이용하면 나중에 (예를 들어 아래의 반대칭성 증명에서) 쓸모 있을 몇 가지 사실을 증명할 수 있습니다...

```coq (links := 13)
Theorem le_Sn_le : ∀ n m, S n ≤ m → n ≤ m.
Proof.
  intros n m H. apply le_trans with (S n).
  - apply le_S. apply le_n.
  - apply H.
Qed.
```

### 연습문제: 별 1개, 표준, 선택 (le\_S\_n)
%%%
tag := "Rel-lab414"
number := false
%%%

```coq (links := 14)
Theorem le_S_n : ∀ n m,
  (S n ≤ S m) → (n ≤ m).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준, 선택 (le\_Sn\_n\_inf)
%%%
tag := "Rel-lab415"
number := false
%%%

다음 정리의 비형식적 증명을 제시하세요.

정리: 모든 `n`에 대해 `¬` `(S` `n` `≤` `n)`입니다.

이 정리의 형식적 증명은 아래에 선택 연습문제로 나와 있지만, 형식적 증명을 먼저 하지 말고 비형식적 증명부터 써 보세요.

증명:

```coq
    (* 여기를 채우세요 *)
☐
```

### 연습문제: 별 1개, 표준, 선택 (le\_Sn\_n)
%%%
tag := "Rel-lab416"
number := false
%%%

```coq (links := 15)
Theorem le_Sn_n : ∀ n,
  ¬ (S n ≤ n).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

반사성과 추이성은 이후 장들에서 필요한 주요 개념입니다. 하지만 Rocq에서 관계를 다루는 연습을 조금 더 해 보기 위해 흔히 쓰이는 다른 성질 몇 가지도 살펴봅시다...

## 대칭적 관계와 반대칭적 관계
%%%
tag := "Rel-lab417"
number := false
%%%

`R` `a` `b`가 `R` `b` `a`를 함의하면 관계 `R`은 _대칭적_이라고 합니다.

```coq (links := 16)
Definition symmetric {X: Type} (R: relation X) :=
  ∀ a b : X, (R a b) → (R b a).
```

### 연습문제: 별 2개, 표준, 선택 (le\_not\_symmetric)
%%%
tag := "Rel-lab418"
number := false
%%%

```coq (links := 17)
Theorem le_not_symmetric :
  ¬ (symmetric le).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

`R` `a` `b`와 `R` `b` `a`가 함께 `a` `=` `b`를 함의하면, 다시 말해 `R` 안의 "순환"이 자명한 것뿐이면 관계 `R`은 _반대칭적_이라고 합니다.

```coq (links := 18)
Definition antisymmetric {X: Type} (R: relation X) :=
  ∀ a b : X, (R a b) → (R b a) → a = b.
```

### 연습문제: 별 2개, 표준, 선택 (le\_antisymmetric)
%%%
tag := "Rel-lab419"
number := false
%%%

```coq (links := 19)
Theorem le_antisymmetric :
  antisymmetric le.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준, 선택 (le\_step)
%%%
tag := "Rel-lab420"
number := false
%%%

```coq (links := 20)
Theorem le_step : ∀ n m p,
  n < m →
  m ≤ S p →
  n ≤ p.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 동치 관계
%%%
tag := "Rel-lab421"
number := false
%%%

반사적이고 대칭적이며 추이적인 관계를 _동치 관계_라고 합니다.

```coq (links := 21)
Definition equivalence {X:Type} (R: relation X) :=
  (reflexive R) ∧ (symmetric R) ∧ (transitive R).
```

## 부분 순서와 원순서
%%%
tag := "Rel-lab422"
number := false
%%%

반사적이고 _반_대칭적이며 추이적인 관계를 _부분 순서_(partial order)라고 합니다. Rocq 표준 라이브러리에서는 줄여서 그냥 "순서(order)"라고 부릅니다.

```coq (links := 22)
Definition order {X:Type} (R: relation X) :=
  (reflexive R) ∧ (antisymmetric R) ∧ (transitive R).
```

원순서(preorder)는 부분 순서와 거의 같지만 반대칭적일 필요는 없습니다.

```coq (links := 23)
Definition preorder {X:Type} (R: relation X) :=
  (reflexive R) ∧ (transitive R).

Theorem le_order :
  order le.
Proof.
  unfold order. split.
    - (* refl *) apply le_reflexive.
    - split.
      + (* antisym *) apply le_antisymmetric.
      + (* transitive. *) apply le_trans. Qed.
```

# 반사 추이 폐포
%%%
tag := "Rel-lab423"
file := "Reflexive-Transitive-Closure"
number := false
%%%

관계 `R`의 _반사 추이 폐포_(reflexive, transitive closure)란 `R`을 포함하면서 반사적이고 추이적이기도 한 가장 작은 관계입니다. 형식적으로는 Rocq 표준 라이브러리의 Relations 모듈에 다음과 같이 정의되어 있습니다.

```coq (links := 24)
Inductive clos_refl_trans {A: Type} (R: relation A) : relation A :=
  | rt_step x y (H : R x y) : clos_refl_trans R x y
  | rt_refl x : clos_refl_trans R x x
  | rt_trans x y z
        (Hxy : clos_refl_trans R x y)
        (Hyz : clos_refl_trans R y z) :
        clos_refl_trans R x z.
```

예를 들어 `next_nat` 관계의 반사 추이 폐포는 `le` 관계와 일치합니다.

```coq (links := 25)
Theorem next_nat_closure_is_le : ∀ n m,
  (n ≤ m) ↔ ((clos_refl_trans next_nat) n m).
Proof.
  intros n m. split.
  - (* -> *)
    intro H. induction H.
    + (* le_n *) apply rt_refl.
    + (* le_S *)
      apply rt_trans with m. apply IHle. apply rt_step.
      apply nn.
  - (* <- *)
    intro H. induction H.
    + (* rt_step *) inversion H. apply le_S. apply le_n.
    + (* rt_refl *) apply le_n.
    + (* rt_trans *)
      apply le_trans with y.
      apply IHclos_refl_trans1.
      apply IHclos_refl_trans2. Qed.
```

위의 반사 추이 폐포 정의는 자연스럽습니다. `R`의 반사 추이 폐포가 `R`을 포함하면서 반사성 규칙과 추이성 규칙에 대해 닫혀 있는 가장 작은 관계라는 것을 명시적으로 말해 주기 때문입니다. 하지만 이 정의는 증명을 할 때 그다지 편리하지 않습니다. `rt_trans` 규칙의 "비결정성" 때문에 귀납법이 까다로워지는 경우가 있기 때문입니다. 다음은 더 쓸모 있는 정의입니다.

```coq (links := 26)
Inductive clos_refl_trans_1n {A : Type}
                             (R : relation A) (x : A)
                             : A → Prop :=
  | rt1n_refl : clos_refl_trans_1n R x x
  | rt1n_trans (y z : A)
      (Hxy : R x y) (Hrest : clos_refl_trans_1n R y z) :
      clos_refl_trans_1n R x z.
```

반사 추이 폐포의 새 정의는 `rt_step` 규칙과 `rt_trans` 규칙을 하나의 단계 규칙으로 "묶어" 놓았습니다. 이 단계의 왼쪽 전제는 `R`을 한 번 쓰는 것이어서, 훨씬 단순한 귀납 원리가 나옵니다.

더 나아가기 전에, 두 정의가 정말로 같은 관계를 정의하는지 확인해야 합니다...

먼저 `clos_refl_trans_1n`이 "빠진" 두 `clos_refl_trans` 생성자의 동작을 흉내 낸다는 것을 보이는 보조정리 두 개를 증명합니다.

```coq (links := 27)
Lemma rsc_R : ∀ (X:Type) (R:relation X) (x y : X),
  R x y → clos_refl_trans_1n R x y.
Proof.
  intros X R x y H.
  apply rt1n_trans with y. apply H. apply rt1n_refl. Qed.
```

## 연습문제: 별 2개, 표준, 선택 (rsc\_trans)
%%%
tag := "Rel-lab424"
number := false
%%%

```coq (links := 28)
Lemma rsc_trans :
  ∀ (X:Type) (R: relation X) (x y z : X),
      clos_refl_trans_1n R x y  →
      clos_refl_trans_1n R y z →
      clos_refl_trans_1n R x z.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

그런 다음 이 사실들을 이용해 반사 추이 폐포의 두 정의가 정말로 같은 관계를 정의한다는 것을 증명합니다.

## 연습문제: 별 3개, 표준, 선택 (rtc\_rsc\_coincide)
%%%
tag := "Rel-lab425"
number := false
%%%

```coq (links := 29)
Theorem rtc_rsc_coincide :
  ∀ (X:Type) (R: relation X) (x y : X),
    clos_refl_trans R x y ↔ clos_refl_trans_1n R x y.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

```coq
(* 2026-08-24 09:55 *)
```

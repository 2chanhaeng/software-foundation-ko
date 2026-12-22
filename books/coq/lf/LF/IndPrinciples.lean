import VersoManual
import SFVerso
import LF.IndPrinciples.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "IndPrinciples: 귀납 원리" =>
%%%
tag := "IndPrinciples"
file := "IndPrinciples"
number := false
%%%

새로운 `Inductive` 데이터 타입을 선언할 때마다 Rocq는 그 타입에 대한 _귀납 원리_를 자동으로 만들어 냅니다. 이 귀납 원리는 다른 정리와 다를 바 없는 정리입니다. `t`가 귀납적으로 정의되어 있다면 그에 대응하는 귀납 원리의 이름은 `t_ind`입니다.

# 기초
%%%
tag := "IndPrinciples-lab352"
file := "Basics"
number := false
%%%

자연수에 대한 귀납 원리는 다음과 같습니다.

```coq (links := 1)
Check nat_ind :
  ∀ P : nat → Prop,
    P 0 →
    (∀ n : nat, P n → P (S n)) →
    ∀ n : nat, P n.
```

말로 풀어 보면 이렇습니다. `P`가 자연수의 성질이라고 합시다(즉, 모든 `n`에 대해 `P` `n`이 `Prop`입니다). 모든 `n`에 대해 `P` `n`이 성립함을 보이려면 다음을 보이는 것으로 충분합니다.

* `0`에 대해 `P`가 성립한다.

* 임의의 `n`에 대해, `n`에 대해 `P`가 성립하면 `S` `n`에 대해서도 `P`가 성립한다.

`induction` 택틱은 그 핵심만 보면 그저 `apply` `t_ind`를 수행하는 단순한 래퍼(wrapper)에 불과합니다. 이를 더 분명히 확인하기 위해, `induction` 택틱 대신 `apply` `nat_ind`를 직접 써서 몇 가지 증명을 해 봅시다. 예를 들어 다음은 {ref "Induction"}[Induction] 장에서 보았던 정리를 다른 방식으로 증명한 것입니다.

```coq (links := 2)
Theorem mul_0_r' : ∀ n:nat,
  n × 0 = 0.
Proof.
  apply nat_ind.
  - (* n = O *) reflexivity.
  - (* n = S n' *) simpl. intros n' IHn'. rewrite → IHn'.
    reflexivity. Qed.
```

이 증명은 앞의 증명과 사실상 같지만, 몇 가지 사소한 차이점은 짚어 둘 만합니다.

첫째, 증명의 귀납 단계(`S` 경우)에서 `induction`이 자동으로 해 주던 약간의 뒷정리(`intros`)를 손으로 직접 해야 합니다.

둘째, `nat_ind`를 적용하기 전에 `n`을 문맥으로 도입하지 않습니다. `nat_ind`의 결론은 양화된 식이고, `apply`는 이 결론이 양화사까지 포함해 목표의 모양과 정확히 일치해야 하기 때문입니다. 반면 `induction` 택틱은 문맥에 있는 변수로도, 목표 안의 양화된 변수로도 동작합니다.

셋째, `apply`를 쓸 때는 귀납 원리의 이름을 손으로 적어 줘야 했지만, `induction`은 그것을 스스로 알아냅니다.

이런 편의 기능 덕분에 실제로는 `nat_ind` 같은 귀납 원리를 직접 적용하는 것보다 `induction`을 쓰는 편이 더 편합니다. 하지만 이런 자잘한 뒷정리를 빼고 나면, 우리가 실제로 하고 있는 일은 `nat_ind`를 적용하는 것이라는 점을 꼭 알아 두어야 합니다.

## 연습문제: 별 2개, 표준 (plus\_one\_r')
%%%
tag := "IndPrinciples-lab353"
number := false
%%%

`induction` 택틱을 쓰지 않고 이 증명을 완성하세요.

```coq (links := 3)
Theorem plus_one_r' : ∀ n:nat,
  n + 1 = S n.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

Rocq는 `Inductive`로 정의한 모든 데이터 타입에 대해 귀납 원리를 만들어 내며, 재귀적이지 않은 타입도 예외가 아닙니다. 물론 재귀적이지 않은 데이터 타입의 성질을 증명할 때 귀납법이라는 증명 기법이 필요하지는 않지만, 그런 타입에도 귀납 원리라는 개념은 여전히 의미가 있습니다. 귀납 원리는 어떤 성질이 그 타입의 모든 값에 대해 성립함을 증명하는 방법을 제공하기 때문입니다.

이렇게 만들어진 원리들은 비슷한 패턴을 따릅니다. 생성자 `c₁` ... `cn`을 가진 타입 `t`를 정의하면, Rocq는 다음과 같은 모양의 정리를 만들어 냅니다.

```coq
t_ind : ∀ P : t → Prop,
          ... case for c₁ ... →
          ... case for c₂ ... → ...
          ... case for cn ... →
          ∀ n : t, P n
```

각 경우의 구체적인 모양은 대응하는 생성자의 인자에 따라 달라집니다.

일반적인 규칙을 적어 보기 전에 예를 몇 가지 더 살펴봅시다. 먼저 생성자들이 인자를 받지 않는 예입니다.

```coq (links := 4)
Inductive time : Type :=
  | day
  | night.

Check time_ind :
  ∀ P : time → Prop,
    P day →
    P night →
    ∀ t : time, P t.
```

## 연습문제: 별 1개, 표준, 선택 (rgb)
%%%
tag := "IndPrinciples-lab354"
number := false
%%%

다음 데이터 타입에 대해 Rocq가 만들어 낼 귀납 원리를 적어 보세요. 답을 종이에 적거나 주석 안에 입력한 다음, Rocq가 출력하는 것과 비교해 보세요.

```coq (links := 5)
Inductive rgb : Type :=
  | red
  | green
  | blue.
Check rgb_ind.
☐
```

또 다른 예입니다. 이번에는 생성자 중 하나가 인자를 받습니다.

```coq (links := 6)
Inductive natlist : Type :=
  | nnil
  | ncons (n : nat) (l : natlist).

Check natlist_ind :
  ∀ P : natlist → Prop,
    P nnil  →
    (∀ (n : nat) (l : natlist),
        P l → P (ncons n l)) →
    ∀ l : natlist, P l.
```

일반적으로 귀납 타입 `t`에 대해 자동으로 만들어지는 귀납 원리는 다음과 같이 구성됩니다.

* 각 생성자 `c`는 원리의 경우 하나씩을 만들어 냅니다.

* `c`가 인자를 받지 않으면 그 경우는 다음과 같습니다.

  ```coq
  "P holds of c"
  ```

* `c`가 인자 `x₁:a₁` ... `xn:an`을 받으면 그 경우는 다음과 같습니다.

  ```coq
  "For all x₁:a₁ ... xn:an,
      if [P] holds of each of the arguments of type [t],
      then [P] holds of [c x₁ ... xn]"
  ```

  하지만 이것은 살짝 지나치게 단순화한 설명입니다. 실제로는 타입이 `t`인 인자 `x`에 대해 `P`가 성립한다는 가정이 `x`의 양화 바로 뒤에 나옵니다.

예를 들어 `natlist`의 정의를 조금 다르게 썼다고 해 봅시다.

```coq (links := 7)
Inductive natlist' : Type :=
  | nnil'
  | nsnoc (l : natlist') (n : nat).
```

이제 `nsnoc`에 대한 귀납 원리의 경우는 앞에서 본 `ncons`의 경우와 조금 다릅니다.

```coq (links := 8)
Check natlist'_ind :
  ∀ P : natlist' → Prop,
    P nnil' →
    (∀ l : natlist', P l → ∀ n : nat, P (nsnoc l n)) →
    ∀ n : natlist', P n.
```

## 연습문제: 별 2개, 표준 (booltree\_ind)
%%%
tag := "IndPrinciples-lab355"
number := false
%%%

다음은 각 리프와 가지마다 불리언 값을 담고 있는 트리의 타입입니다.

```coq (links := 9)
Inductive booltree : Type :=
  | bt_empty
  | bt_leaf (b : bool)
  | bt_branch (b : bool) (t₁ t₂ : booltree).
```

`booltree`의 귀납 원리는 무엇일까요? 물론 Rocq에게 물어볼 수도 있지만 그러지 않도록 해 보세요. 대신 종이에 직접 적어 보세요. 그런 다음 아래에 있는 `booltree_ind_type`의 정의를 보세요. 이 정의에는 빠진 조각이 세 개 있는데, 그 조각들은 지금 이 자리와 그 정의 사이에 있는 정의들이 채워 줍니다. 종이에 적은 내용을 바탕으로 그 정의들을 채우세요.

```coq (links := 10)
Definition booltree_property_type : Type := booltree → Prop.

Definition base_case (P : booltree_property_type) : Prop
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Definition leaf_case (P : booltree_property_type) : Prop
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Definition branch_case (P : booltree_property_type) : Prop
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Definition booltree_ind_type :=
  ∀ (P : booltree_property_type),
    base_case P →
    leaf_case P →
    branch_case P →
    ∀ (b : booltree), P b.
```

이제 다음 정리를 증명해서 답이 맞는지 확인하세요. 답이 맞다면 택틱 하나, 곧 `exact` `booltree_ind`만으로 증명을 끝낼 수 있습니다. 자동으로 만들어진 귀납 원리 `booltree_ind`가 방금 여러분이 정의한 것과 같은 타입을 가지기 때문에 이렇게 할 수 있습니다.

```coq (links := 11)
Theorem booltree_ind_type_correct : booltree_ind_type.
Proof. (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 표준 (toy\_ind)
%%%
tag := "IndPrinciples-lab356"
number := false
%%%

다음은 장난감 타입에 대한 귀납 원리입니다.

```coq
∀ P : Toy → Prop,
  (∀ b : bool, P (con1 b)) →
  (∀ (n : nat) (t : Toy), P t → P (con2 n t)) →
  ∀ t : Toy, P t
```

Rocq가 만들어 내는 귀납 원리가 위와 같아지도록 `Toy`의 `Inductive` 정의를 작성하세요.

```coq (links := 12)
Inductive Toy : Type :=
  (* 여기를 채우세요 *)
.
```

다음 정리를 증명해서 여러분의 정의가 올바름을 보이세요. `f`와 `g`를 여러분이 만든 두 생성자로 인스턴스화한 다음, 곧바로 `exact` `Toy_ind`로 증명을 끝낼 수 있어야 합니다. 앞의 연습문제와 마찬가지로, 자동으로 만들어진 귀납 원리 `Toy_ind`가 같은 타입을 가지기 때문에 이렇게 할 수 있습니다.

```coq (links := 13)
Theorem Toy_correct : ∃ f g,
  ∀ P : Toy → Prop,
    (∀ b : bool, P (f b)) →
    (∀ (n : nat) (t : Toy), P t → P (g n t)) →
    ∀ t : Toy, P t.
Proof. (* 여기를 채우세요 *) Admitted.
☐
```

# 다형성
%%%
tag := "IndPrinciples-lab357"
file := "Polymorphism"
number := false
%%%

다형적 데이터 타입은 어떨까요?

다형적 리스트의 귀납적 정의

```coq
Inductive list (X:Type) : Type :=
  | nil : list X
  | cons : X → list X → list X.
```

는 `natlist`의 정의와 매우 비슷합니다. 주된 차이점은 여기서는 정의 전체가 집합 `X`에 대해 _매개변수화_되어 있다는 것입니다. 즉, 우리는 각 `X`마다 하나씩 있는 귀납 타입 `list` `X`의 _모임_을 정의하고 있습니다. (선언 본문에서 `list`가 나오는 곳마다 언제나 매개변수 `X`에 적용되어 있다는 점에 유의하세요.)

귀납 원리도 마찬가지로 `X`에 대해 매개변수화되어 있습니다.

```coq
list_ind :
  ∀ (X : Type) (P : list X → Prop),
     P [] →
     (∀ (x : X) (l : list X), P l → P (x :: l)) →
     ∀ l : list X, P l
```

귀납 원리 _전체_가 `X`에 대해 매개변수화되어 있다는 점에 유의하세요. 즉, `list_ind`는 타입 `X`에 적용하면 타입 `list` `X`에 특수화된 귀납 원리를 돌려주는 다형적 함수라고 생각할 수 있습니다.

## 연습문제: 별 1개, 표준, 선택 (tree)
%%%
tag := "IndPrinciples-lab358"
number := false
%%%

다음 데이터 타입에 대해 Rocq가 만들어 낼 귀납 원리를 적어 보세요. 여러분의 답을 Rocq가 출력하는 것과 비교해 보세요.

```coq (links := 14)
Inductive tree (X:Type) : Type :=
  | leaf (x : X)
  | node (t₁ t₂ : tree X).
Check tree_ind.
☐
```

## 연습문제: 별 1개, 표준, 선택 (mytype)
%%%
tag := "IndPrinciples-lab359"
number := false
%%%

다음 귀납 원리가 나오게 하는 귀납적 정의를 찾아보세요.

```coq
mytype_ind :
  ∀ (X : Type) (P : mytype X → Prop),
      (∀ x : X, P (constr1 X x)) →
      (∀ n : nat, P (constr2 X n)) →
      (∀ m : mytype X, P m →
         ∀ n : nat, P (constr3 X m n)) →
      ∀ m : mytype X, P m
```

☐

## 연습문제: 별 1개, 표준, 선택 (foo)
%%%
tag := "IndPrinciples-lab360"
number := false
%%%

다음 귀납 원리가 나오게 하는 귀납적 정의를 찾아보세요.

```coq
foo_ind :
  ∀ (X Y : Type) (P : foo X Y → Prop),
       (∀ x : X, P (bar X Y x)) →
       (∀ y : Y, P (baz X Y y)) →
       (∀ f₁ : nat → foo X Y,
         (∀ n : nat, P (f₁ n)) → P (quux X Y f₁)) →
       ∀ f₂ : foo X Y, P f₂
```

☐

## 연습문제: 별 1개, 표준, 선택 (foo')
%%%
tag := "IndPrinciples-lab361"
number := false
%%%

다음 귀납적 정의를 생각해 봅시다.

```coq (links := 15)
Inductive foo' (X:Type) : Type :=
  | C₁ (l : list X) (f : foo' X)
  | C₂.
```

Rocq는 `foo'`에 대해 어떤 귀납 원리를 만들어 낼까요? (빈칸을 채운 다음 Rocq로 답을 확인해 보세요.)

```coq
foo'_ind :
   ∀ (X : Type) (P : foo' X → Prop),
         (∀ (l : list X) (f : foo' X),
               _______________________ →
               _______________________   ) →
        ___________________________________________ →
        ∀ f : foo' X, ________________________
```

☐

# 귀납 가설
%%%
tag := "IndPrinciples-lab362"
file := "Induction-Hypotheses"
number := false
%%%

"귀납 가설"이라는 말은 이 이야기의 어디에 들어맞을까요?

자연수에 대한 귀납 원리

```coq
∀ P : nat → Prop,
     P 0  →
     (∀ n : nat, P n → P (S n))  →
     ∀ n : nat, P n
```

는 모든 명제 `P`에 대해(엄밀히 말하면, 수 `n`으로 인덱스가 붙은 명제 `P`의 모든 모임에 대해) 성립하는 일반적인 진술입니다. 이 원리를 쓸 때마다 우리는 `P`를 타입이 `nat` `→` `Prop`인 특정한 식으로 고르는 셈입니다.

이 식에 이름을 붙이면 귀납법에 의한 증명을 더 명시적으로 만들 수 있습니다. 예를 들어 정리 `mul_0_r`을 "`∀` `n,` `n` `×` `0` `=` `0`"로 진술하는 대신 "`∀` `n,` `P_m0r` `n`"으로 쓸 수 있는데, 여기서 `P_m0r`는 다음과 같이 정의됩니다...

```coq (links := 16)
Definition P_m0r (n:nat) : Prop :=
  n × 0 = 0.
```

... 또는 같은 뜻으로 이렇게 정의할 수도 있습니다.

```coq (links := 17)
Definition P_m0r' : nat → Prop :=
  fun n ⇒ n × 0 = 0.
```

이제 증명에서 `P_m0r`이 어디에 나타나는지 더 쉽게 볼 수 있습니다.

```coq (links := 18)
Theorem mul_0_r'' : ∀ n:nat,
  P_m0r n.
Proof.
  apply nat_ind.
  - (* n = O *) reflexivity.
  - (* n = S n' *)
    (* 이 시점의 증명 상태를 눈여겨보세요! *)
    intros n IHn.
    unfold P_m0r in IHn. unfold P_m0r. simpl. apply IHn. Qed.
```

이렇게 이름을 따로 붙이는 단계는 평소 증명에서 하는 일은 아니지만, 한두 가지 예에서 명시적으로 해 보면 귀납 가설이 정확히 무엇인지 볼 수 있어서 유용합니다. `∀` `n,` `P_m0r` `n`을 `n`에 대한 귀납법으로(`induction`을 쓰든 `apply` `nat_ind`를 쓰든) 증명하면, 첫 번째 하위 목표에서는 `P_m0r` `0`("0에 대해 `P`가 성립한다")을 증명해야 하고, 두 번째 하위 목표에서는 `∀` `n',` `P_m0r` `n'` `→` `P_m0r` `(S` `n')`(즉, "`n'`에 대해 `P`가 성립하면 `S` `n'`에 대해서도 성립한다", 더 멋지게 말하면 "`P`는 `S`에 의해 보존된다")를 증명해야 합니다. _귀납 가설_은 바로 이 뒤쪽 함의의 전제, 즉 `n'`에 대해 `P`가 성립한다는 가정이며, `S` `n'`에 대해 `P`가 성립함을 증명할 때 이 가정을 쓸 수 있습니다.

# `induction` 택틱 더 알아보기
%%%
tag := "IndPrinciples-lab363"
file := "More-on-the-induction-Tactic"
number := false
%%%

사실 `induction` 택틱은 앞에서 이야기한 것보다 더 많은 저수준 뒷정리를 대신 해 줍니다.

자연수에 대한 귀납 원리의 비형식적 진술을 떠올려 봅시다.

* `P` `n`이 자연수 n에 관한 어떤 명제이고, P가 _모든_ 수 n에 대해 성립함을 보이고 싶다면 다음과 같이 추론할 수 있습니다.

  * `P` `O`가 성립함을 보인다.

  * `P` `n'`이 성립하면 `P` `(S` `n')`도 성립함을 보인다.

  * 모든 n에 대해 `P` `n`이 성립한다고 결론짓는다.

따라서 증명을 `intros` `n`으로 시작한 다음 `induction` `n`을 하면, 우리는 먼저 Rocq에게 (그것을 문맥으로 도입함으로써) _특정한_ `n`을 생각하라고 한 다음, (귀납법을 써서) _모든_ 수에 대해 무언가를 증명하라고 하는 셈입니다.

이런 상황에서 Rocq가 내부적으로 실제로 하는 일은 귀납법을 적용할 변수를 "다시 일반화"하는 것입니다. 예를 들어 `plus`가 결합적임을 보인 원래의 증명에서는...

```coq (links := 19)
Theorem add_assoc' : ∀ n m p : nat,
  n + (m + p) = (n + m) + p.
Proof.
  (* ...먼저 세 변수를 모두 문맥으로 도입합니다.
     이는 "임의의 n, m,
     p를 생각해 보자..."라고 말하는 것과 같습니다. *)
  intros n m p.
  (* ...이제 induction 택틱을 써서 _모든_ n에 대해
     P n(즉, n + (m + p) = (n + m) + p)을 증명하고,
     따라서 지금 문맥에 있는 특정한 n에 대해서도
     증명합니다. *)
  induction n as [| n'].
  - (* n = O *) reflexivity.
  - (* n = S n' *)
    simpl. rewrite → IHn'. reflexivity. Qed.
```

목표 안에서 양화된 변수에 `induction`을 적용해도 됩니다.

```coq (links := 20)
Theorem add_comm' : ∀ n m : nat,
  n + m = m + n.
Proof.
  induction n as [| n'].
  - (* n = O *) intros m. rewrite → add_0_r. reflexivity.
  - (* n = S n' *) intros m. simpl. rewrite → IHn'.
    rewrite <- plus_n_Sm. reflexivity. Qed.
```

`induction` `n`을 해도 `m`은 여전히 목표 안에 속박되어 있다는 점에 유의하세요. 즉, 우리가 귀납적으로 증명하는 것은 `∀` `m`으로 시작하는 진술입니다.

목표에서 다른 양화사들 _뒤에_ 양화된 변수에 대해 `induction`을 하면, `induction` 택틱은 그 양화사들이 속박하는 변수들을 자동으로 문맥에 도입합니다.

```coq (links := 21)
Theorem add_comm'' : ∀ n m : nat,
  n + m = m + n.
Proof.
  (* 이번에는 n 대신 m에 대해 귀납법을 써 봅시다... *)
  induction m as [| m']. (* n은 이미 문맥에 도입되어 있습니다 *)
  - (* m = O *) simpl. rewrite → add_0_r. reflexivity.
  - (* m = S m' *) simpl. rewrite <- IHm'.
    rewrite <- plus_n_Sm. reflexivity. Qed.
```

## 연습문제: 별 1개, 표준, 선택 (plus\_explicit\_prop)
%%%
tag := "IndPrinciples-lab364"
number := false
%%%

`add_assoc'`과 `add_comm'`을 증명과 함께 위의 `mul_0_r''`과 같은 스타일로 다시 작성하세요. 즉, 각 정리마다 귀납법으로 증명할 명제를 명시적인 `Definition`으로 정의하고, 그 정의된 명제를 써서 정리와 증명을 진술하세요.

```coq
(* 여기를 채우세요 *)
☐
```

# 명제에 대한 귀납 원리
%%%
tag := "IndPrinciples-lab365"
file := "Induction-Principles-for-Propositions"
number := false
%%%

명제를 귀납적으로 정의해도 Rocq는 귀납 원리를 만들어 냅니다. 예를 들어 {ref "IndProp"}[IndProp]에서 본 명제 `ev`를 떠올려 봅시다.

```coq (links := 22)
Print ev.

(* ===>

  Inductive ev : nat -> Prop :=
  | ev_0 : ev 0
  | ev_SS : forall n : nat, ev n -> ev (S (S n)))

*)

Check ev_ind :
  ∀ P : nat → Prop,
    P 0 →
    (∀ n : nat, ev n → P n → P (S (S n))) →
    ∀ n : nat, ev n → P n.
```

`ev_ind`를 말로 풀어 보면 이렇습니다. `P`가 자연수의 성질이라고 합시다. `n`이 짝수일 때마다 `P` `n`이 성립함을 보이려면 다음을 보이는 것으로 충분합니다.

* `0`에 대해 `P`가 성립한다.

* 임의의 `n`에 대해, `n`이 짝수이고 `n`에 대해 `P`가 성립하면 `S` `(S` `n)`에 대해서도 `P`가 성립한다.

예상대로 `induction`을 쓰는 대신 `ev_ind`를 직접 적용할 수 있습니다. 예를 들어 이를 써서 `ev'`({ref "IndProp"}[IndProp] 장의 연습문제에서 보았던, 짝수성에 대한 조금 어색한 대안 정의)가 더 깔끔한 귀납적 정의 `ev`와 동치임을 보일 수 있습니다.

```coq (links := 23)
Inductive ev' : nat → Prop :=
  | ev'_0 : ev' 0
  | ev'_2 : ev' 2
  | ev'_sum n m (Hn : ev' n) (Hm : ev' m) : ev' (n + m).

Theorem ev_ev' : ∀ n, ev n → ev' n.
Proof.
  apply ev_ind.
  - (* ev_0 *)
    apply ev'_0.
  - (* ev_SS *)
    intros m Hm IH.
    apply (ev'_sum 2 m).
    + apply ev'_2.
    + apply IH.
Qed.
```

`Inductive` 정의를 정확히 어떤 형태로 쓰느냐에 따라 Rocq가 만들어 내는 귀납 원리가 달라질 수 있습니다.

```coq (links := 24)
Inductive le₁ : nat → nat → Prop :=
  | le1_n : ∀ n, le₁ n n
  | le1_S : ∀ n m, (le₁ n m) → (le₁ n (S m)).

Notation "m <=1 n" := (le₁ m n) (at level 70).
```

이 정의에서 왼쪽 인자 `n`이 정의의 모든 곳에서 똑같다는 점에 주목하면 정의를 조금 더 간결하게 다듬을 수 있습니다. 즉, 이 인자를 각 생성자의 인자로 두는 대신 정의 전체의 "일반 매개변수"로 만들 수 있습니다.

```coq (links := 25)
Inductive le₂ (n:nat) : nat → Prop :=
  | le2_n : le₂ n n
  | le2_S m (H : le₂ n m) : le₂ n (S m).

Notation "m <=2 n" := (le₂ m n) (at level 70).
```

두 번째 정의는 덜 대칭적으로 보이지만 더 좋습니다. 왜일까요? 더 단순한 귀납 원리를 주기 때문입니다.

```coq (links := 26)
Check le1_ind :
  ∀ P : nat → nat → Prop,
    (∀ n : nat, P n n) →
    (∀ n m : nat, n <=1 m → P n m → P n (S m)) →
    ∀ n n₀ : nat, n <=1 n₀ → P n n₀.

Check le2_ind :
  ∀ (n : nat) (P : nat → Prop),
    P n →
    (∀ m : nat, n <=2 m → P m → P (S m)) →
    ∀ n₀ : nat, n <=2 n₀ → P n₀.
```

# 명제에 대한 귀납 원리의 또 다른 형태 (선택 사항)
%%%
tag := "IndPrinciples-lab366"
file := "Another-Form-of-Induction-Principles-on-Propositions"
number := false
%%%

Rocq가 `ev`에 대해 만들어 낸 귀납 원리는 자연수 `n`에 대해 매개변수화되어 있었습니다. 여기에 더해 `n`이 짝수라는 증거에 대해서도 매개변수화될 수 있었는데, 그랬다면 다음과 같은 귀납 원리가 나왔을 것입니다.

```coq
∀ P : (∀ n : nat, ev'' n → Prop),
  P O ev_0 →
  (∀ (m : nat) (E : ev'' m),
    P m E → P (S (S m)) (ev_SS m E)) →
  ∀ (n : nat) (E : ev'' n), P n E
```

... 그 이유는 다음과 같습니다.

* `ev`는 수 `n`으로 인덱스가 붙어 있으므로(모든 `ev` 객체 `E`는 어떤 특정한 수 `n`이 짝수라는 증거입니다), 명제 `P`는 `n`과 `E` 모두에 대해 매개변수화됩니다. 즉, 이 귀납 원리는 짝수와 그 수가 짝수라는 증거를 모두 포함하는 단언을 증명하는 데 쓸 수 있습니다.

* 짝수라는 증거를 주는 방법이 두 가지이므로(`even`에는 생성자가 두 개 있습니다), 귀납 원리를 적용하면 하위 목표가 두 개 생깁니다.

  * `O`와 `ev_0`에 대해 `P`가 성립함을 증명해야 합니다.

  * `m`이 짝수이고 `E`가 그 수가 짝수라는 증거일 때마다, `m`과 `E`에 대해 `P`가 성립하면 `S` `(S` `m)`과 `ev_SS` `m` `E`에 대해서도 성립함을 증명해야 합니다.

* 이 하위 목표들을 증명할 수 있으면, 귀납 원리에 따라 _모든_ 짝수 `n`과 그 수가 짝수라는 증거 `E`에 대해 `P`가 참입니다.

이는 우리가 보통 필요로 하거나 원하는 것보다 지나치게 유연합니다. 이 원리는 짝수라는 _증거_의 성질이 들어간 논리적 단언을 증명하는 방법을 제공하지만, 우리가 정말로 관심을 두는 것은 짝수인 _수_의 성질을 증명하는 일입니다. 우리가 관심 있는 것은 증거에 대한 단언이 아니라 수에 대한 단언입니다. 그러므로 `n`에 대해서만 매개변수화된 명제 `P`를 증명하는 귀납 원리, 그리고 그 결론이 모든 짝수 `n`에 대해 `P`를 확립하는 귀납 원리가 있으면 더 편리할 것입니다.

```coq
∀ P : nat → Prop,
  ... →
∀ n : nat,
  even n → P n
```

그래서 Rocq는 실제로 앞에서 본 귀납 원리 `ev_ind`를 만들어 냅니다.

# 귀납법에 의한 형식적 증명과 비형식적 증명
%%%
tag := "IndPrinciples-lab367"
file := "Formal-vs-Informal-Proofs-by-Induction"
number := false
%%%

질문: 명제 `P`의 형식적 증명과 같은 명제 `P`의 비형식적 증명 사이에는 어떤 관계가 있을까요?

답: 비형식적 증명은 독자가 형식적 증명을 만들어 낼 수 있으려면 이해해야 하는 모든 것을 독자에게 _가르쳐_ 주어야 합니다.

질문: 그러려면 얼마나 자세해야 할까요?

안타깝게도 정답이 하나로 정해져 있지는 않습니다. 오히려 여러 선택지가 있습니다.

한쪽 끝에서는 사실상 형식적 증명 전체를 독자에게 줄 수 있습니다(즉, "비형식적" 증명이란 형식적 증명을 말로 옮겨 적은 것에 지나지 않게 됩니다). 이렇게 하면 독자가 형식적 증명을 스스로 재현할 수는 있겠지만, 아마 독자에게 별로 _가르쳐_ 주는 것은 없을 것입니다.

반대쪽 끝에서는 "이 정리는 참이고, 충분히 열심히 생각해 보면 왜 그런지 스스로 알아낼 수 있다"라고 말할 수 있습니다. 이 역시 좋은 교육 전략이 아닙니다. 증명을 쓰려면 증명하려는 대상에 대한 중요한 통찰이 하나 이상 필요한 경우가 많은데, 대부분의 독자는 우리가 얻었던 통찰을 모두 다시 발견하기 전에 포기해 버릴 것이기 때문입니다.

그 중간에 황금률이 있습니다. 바로 핵심적인 통찰을 모두 담고(처음에 증명을 찾아내느라 우리가 겪었던 고생을 독자가 되풀이하지 않도록), 더 일상적인 부분에 대해서는 독자가 그것을 재구성하느라 너무 많은 시간을 쓰지 않도록 높은 수준의 길잡이(예를 들어 귀납 가설이 무엇을 말하는지, 귀납적 증명의 각 경우에서 무엇을 보여야 하는지)를 주되, 주된 아이디어가 가려질 만큼 지나치게 자세하지는 않은 증명입니다.

이 장의 많은 부분을 귀납법에 의한 형식적 증명의 "내부"를 들여다보는 데 썼으니, 이제 귀납법에 의한 _비형식적_ 증명에 대해 조금 이야기해 보기 좋은 때입니다.

실제 수학적 소통의 세계에서 글로 쓴 증명은 극도로 장황하고 현학적인 것부터 극도로 짧고 전보문 같은 것까지 다양합니다. 이상적인 것은 그 사이 어딘가에 있지만, 이런 스타일에 익숙해지는 동안에는 현학적인 쪽에서 시작하는 편이 낫습니다. 또 배우는 단계에서는 비교해 볼 수 있는 분명한 기준이 있으면 아마 도움이 될 것입니다. 이런 점을 염두에 두고 두 가지 틀을 제시합니다. 하나는 _데이터_에 대한 귀납법에 의한 증명(즉, 귀납법을 적용하는 대상이 `Type`에 속하는 경우)을 위한 것이고, 다른 하나는 _증거_에 대한 귀납법에 의한 증명(즉, 귀납적으로 정의된 대상이 `Prop`에 속하는 경우)을 위한 것입니다.

## 귀납적으로 정의된 집합에 대한 귀납법
%%%
tag := "IndPrinciples-lab368"
number := false
%%%

_틀_:

* _정리_: <"모든 `n:S`에 대해 `P(n)`"꼴의 전칭 양화된 명제. 여기서 `S`는 귀납적으로 정의된 어떤 집합.>

  _증명_: `n`에 대한 귀납법으로 증명합니다.

  <`S`의 각 생성자 `c`마다 경우 하나씩...>

  * `n` `=` `c` `a₁` `...` `ak`라고 합시다. 여기서 <...타입이 `S`인 `a`가 있다면 그 각각에 대한 귀납 가설을 여기서 진술합니다>. <...여기서 `P(c` `a₁` `...` `ak)`를 다시 진술합니다>를 보여야 합니다.

    <계속해서 `P(n)`을 증명해 이 경우를 마무리합니다...>

  * <다른 경우도 비슷하게...> ☐

_예_:

* _정리_: 모든 집합 `X`, 리스트 `l` `:` `list` `X`, 수 `n`에 대해, `length` `l` `=` `n`이면 `index` `(S` `n)` `l` `=` `None`입니다.

  _증명_: `l`에 대한 귀납법으로 증명합니다.

  * `l` `=` `[]`라고 합시다. 모든 수 `n`에 대해, `length` `[]` `=` `n`이면 `index` `(S` `n)` `[]` `=` `None`임을 보여야 합니다.

    이는 `index`의 정의로부터 곧바로 나옵니다.

  * 어떤 `x`와 `l'`에 대해 `l` `=` `x` `::` `l'`이라고 합시다. 여기서 임의의 수 `n'`에 대해 `length` `l'` `=` `n'`이면 `index` `(S` `n')` `l'` `=` `None`입니다. 모든 `n`에 대해, `length` `(x::l')` `=` `n`이면 `index` `(S` `n)` `(x::l')` `=` `None`임을 보여야 합니다.

    `n`을 `length` `l` `=` `n`인 수라고 합시다.

    ```coq
    length l = length (x::l') = S (length l'),
    ```

    이므로 다음을 보이는 것으로 충분합니다.

    ```coq
    index (S (length l')) l' = None.
    ```

    그런데 이는 `n'`을 `length` `l'`으로 잡으면 귀납 가설로부터 바로 나옵니다. ☐

## 귀납적으로 정의된 명제에 대한 귀납법
%%%
tag := "IndPrinciples-lab369"
number := false
%%%

귀납적으로 정의된 증명 객체를 흔히 "유도 트리"라고 부르기 때문에, 이런 형태의 증명은 _유도에 대한 귀납법_이라고도 합니다.

_틀_:

* _정리_: <"`Q` `→` `P`"꼴의 명제. 여기서 `Q`는 귀납적으로 정의된 어떤 명제(더 일반적으로는 "모든 `x` `y` `z`에 대해 `Q` `x` `y` `z` `→` `P` `x` `y` `z`")>

  _증명_: `Q`의 유도에 대한 귀납법으로 증명합니다. <또는 더 일반적으로, "`x`, `y`, `z`가 주어졌다고 합시다. `Q` `x` `y` `z`의 유도에 대한 귀납법으로 `Q` `x` `y` `z`가 `P` `x` `y` `z`를 함의함을 보입니다"...>

  <`Q`의 각 생성자 `c`마다 경우 하나씩...>

  * `Q`를 보이는 데 마지막으로 쓰인 규칙이 `c`라고 합시다. 그러면 <...여기서 모든 `a`의 타입을, 생성자의 정의로부터 나오는 등식들, 그리고 타입이 `Q`인 `a`가 있다면 그 각각에 대한 귀납 가설과 함께 진술합니다>. <...여기서 `P`를 다시 진술합니다>를 보여야 합니다.

    <계속해서 `P`를 증명해 이 경우를 마무리합니다...>

  * <다른 경우도 비슷하게...> ☐

_예_

* _정리_: `≤` 관계는 추이적입니다. 즉, 모든 수 `n`, `m`, `o`에 대해, `n` `≤` `m`이고 `m` `≤` `o`이면 `n` `≤` `o`입니다.

  _증명_: `m` `≤` `o`의 유도에 대한 귀납법으로 증명합니다.

  * `m` `≤` `o`를 보이는 데 마지막으로 쓰인 규칙이 `le_n`이라고 합시다. 그러면 `m` `=` `o`이고, `n` `≤` `m`임을 보여야 하는데 이는 가설에 의해 바로 성립합니다.

  * `m` `≤` `o`를 보이는 데 마지막으로 쓰인 규칙이 `le_S`라고 합시다. 그러면 `m` `≤` `o'`인 어떤 `o'`에 대해 `o` `=` `S` `o'`입니다. `n` `≤` `S` `o'`임을 보여야 합니다. 귀납 가설에 의해 `n` `≤` `o'`입니다.

    그러면 `le_S`에 의해 `n` `≤` `S` `o'`입니다. ☐

# 귀납법을 위한 명시적 증명 객체
%%%
tag := "IndPrinciples-lab370"
file := "Explicit-Proof-Objects-for-Induction"
number := false
%%%

보통은 택틱 기반 증명이 다루기가 훨씬 쉽지만, 증명 항을 직접 쓸 수 있으면 때때로 매우 편리합니다. 특히 Rocq에게 약간 비표준적인 일을 시키고 싶을 때 그렇습니다.

`nat`의 Inductive 선언으로부터 Rocq가 자동으로 만들어 주는 자연수에 대한 귀납 원리를 다시 떠올려 봅시다.

```coq (links := 27)
Check nat_ind :
  ∀ P : nat → Prop,
    P 0 →
    (∀ n : nat, P n → P (S n)) →
    ∀ n : nat, P n.
```

이 귀납 보조정리에 마법 같은 것은 전혀 없습니다. 그저 증명이 필요한 또 하나의 Rocq 보조정리일 뿐입니다. Rocq는 그 증명도 자동으로 만들어 냅니다...

```coq
Print nat_ind.
```

이를 다음과 같이 더 깔끔하게 다시 쓸 수 있습니다.

```coq (links := 28)
Fixpoint build_proof
         (P : nat → Prop)
         (evPO : P 0)
         (evPS : ∀ n : nat, P n → P (S n))
         (n : nat) : P n :=
  match n with
  | 0 ⇒ evPO
  | S k ⇒ evPS k (build_proof P evPO evPS k)
  end.

Definition nat_ind_tidy := build_proof.
```

`build_proof`는 다음과 같이 읽을 수 있습니다. 0에 대해 `P`가 성립한다는 증거 `evPO`와 `∀` `n:nat,` `P` `n` `→` `P` `(S` `n)`이라는 증거 `evPS`가 있다고 합시다. 그러면 `n`에 대해 패턴 매칭을 하는 재귀 함수 `build_proof`를 써서 임의의 nat `n`에 대해 `P`가 성립함을 증명할 수 있습니다.

* `n`이 0이면 `build_proof`는 `P` `n`이 성립함을 보이기 위해 `evPO`를 반환합니다.

* `n`이 `S` `k`이면 `build_proof`는 `k`에 대해 자기 자신을 재귀적으로 적용해 `P` `k`가 성립한다는 증거를 얻습니다. 그런 다음 그 증거에 `evPS`를 적용해 `P` `(S` `n)`이 성립함을 보입니다.

이처럼 재귀 함수 `build_proof`는 `n`에 대해 패턴 매칭을 하면서 0까지 재귀적으로 내려가고, 반환하면서 증명을 쌓아 올립니다.

Rocq가 만들어 내는 실제 `nat_ind`는 `Fixpoint` 대신 `fix`로 정의한 재귀 함수 `F`를 사용합니다.

평소의 `induction` 택틱의 변형인 `induction` `...` `using` `...`을 쓰면 자동으로 만들어진 귀납 원리 대신 우리가 직접 작성한 귀납 원리를 사용할 수 있습니다.

```coq (links := 29)
Theorem mul_0_r''' : ∀ n:nat,
  n × 0 = 0.
Proof.
  induction n as [ | n' IHn'] using nat_ind_tidy.
  - reflexivity.
  - simpl. rewrite → IHn'. reflexivity.
Qed.
```

`nat_ind`를 증명하는 이 방식을 응용하면 _비표준적인_ 귀납 원리를 증명하는 데도 도움을 받을 수 있습니다. 동기를 부여하는 예로, {ref "IndProp"}[IndProp]에서 정의한 술어 `ev`와 {ref "Basics"}[Basics]에서 정의한 함수 `even`을 직접 연결하는 다음 보조정리를 증명하고 싶다고 해 봅시다.

```coq (links := 30)
Lemma even_ev : ∀ n: nat, even n = true → ev n.
Proof.
  induction n; intros.
  - apply ev_0.
  - destruct n.
    + simpl in H. inversion H.
    + simpl in H.
      apply ev_SS.
Abort.
```

`n`에 대한 표준적인 귀납법으로 이를 증명하려고 하면 `S` `(S` `n)` 경우에서 실패합니다. 귀납 가설이 `S` `n`에 대해서만 무언가를 알려 주는데, 그것은 쓸모가 없기 때문입니다. 이 문제를 우회하는 방법은 여러 가지가 있습니다. 예를 들어 `n`에 대한 평범한 귀납법으로도 이를 증명할 _수는 있습니다_(직접 해 보세요!).

`Lemma` `even_ev'` `:` `∀` `n` `:` `nat,` `(even` `n` `=` `true` `→` `ev` `n)` `∧` `(even` `(S` `n)` `=` `true` `→` `ev` `(S` `n))`.

하지만 "두 칸씩" 나아가는 비표준적인 귀납 원리를 정의하고 증명하면 훨씬 더 나은 증명을 만들 수 있습니다.

```coq (links := 31)
Definition nat_ind2 :
  ∀ (P : nat → Prop),
  P 0 →
  P 1 →
  (∀ n : nat, P n → P (S(S n))) →
  ∀ n : nat , P n :=
    fun P ⇒ fun P₀ ⇒ fun P₁ ⇒ fun PSS ⇒
      fix f (n:nat) := match n with
                         0 ⇒ P₀
                       | 1 ⇒ P₁
                       | S (S n') ⇒ PSS n' (f n')
                       end.
```

요령을 익히고 나면 이런 귀납 원리에 대해 명시적인 증명 항을 주는 것은 아주 간단합니다. 이를 택틱으로 보조정리처럼 증명하는 것은 훨씬 덜 직관적입니다.

`induction` `...` `using` 택틱 변형을 쓰면 이런 비표준적인 귀납 원리를 편리하게 활용할 수 있습니다.

```coq (links := 32)
Lemma even_ev : ∀ n, even n = true → ev n.
Proof.
  intros.
  induction n as [ | |n'] using nat_ind2.
  - apply ev_0.
  - simpl in H.
    inversion H.
  - simpl in H.
    apply ev_SS.
    apply IHn'.
    apply H.
Qed.
```

## 연습문제: 별 4개, 표준 (t\_tree)
%%%
tag := "IndPrinciples-lab371"
number := false
%%%

이진 트리를 다음과 같이, 노드의 자식들과 값을 하나의 튜플로 묶는 생성자를 써서 정의하고 싶다면 어떨까요?

```coq (links := 33)
Notation "( x , y , .. , z )" := (pair .. (pair x y) .. z) : core_scope.

Inductive t_tree (X : Type) : Type :=
| t_leaf
| t_branch : (t_tree X × X × t_tree X) → t_tree X.

Arguments t_leaf {X}.
Arguments t_branch {X}.
```

안타깝게도 자동으로 만들어진 귀납 원리는 우리에게 필요한 만큼 강하지 않습니다. 하위 트리에 대한 귀납 가설을 도입해 주지 않습니다.

```coq (links := 34)
Check t_tree_ind.
```

이 때문에 `reflect`가 대합(involution)이라는 것처럼 무언가를 귀납법으로 증명하려 할 때 곤란해집니다.

```coq (links := 35)
Fixpoint reflect {X : Type} (t : t_tree X) : t_tree X :=
  match t with
  | t_leaf ⇒ t_leaf
  | t_branch (l, v, r) ⇒ t_branch (reflect r, v, reflect l)
  end.

Theorem reflect_involution : ∀ (X : Type) (t : t_tree X),
    reflect (reflect t) = t.
Proof.
  intros X t. induction t.
  - reflexivity.
  - destruct p as [[l v] r]. simpl. Abort.
```

`l`이나 `r`에 대한 귀납 가설이 없으므로 증명이 막힙니다. 따라서 우리만의 귀납 원리를 정의하고, 그것을 써서 증명을 완성해야 합니다.

먼저 사용하고 싶은 귀납 원리의 타입을 정의하세요. 가능한 답은 여러 가지입니다. 정의의 일부로 `match`를 쓸 수 있다는 점을 떠올려 보세요.

```coq (links := 36)
Definition better_t_tree_ind_type : Prop
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
```

다음으로, 그 타입을 가진 항을 주어 귀납 원리를 정의하세요. 위에서 본 `nat`에 대한 예들을 본보기로 삼으세요.

```coq (links := 37)
Definition better_t_tree_ind : better_t_tree_ind_type
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
```

마지막으로 정리를 증명하세요. `induction...using`이 "Cannot recognize an induction scheme"이라는 오류를 내더라도 걱정하지 마세요. `induction` 택틱은 넘겨받는 정리의 모양에 까다롭지만, 그 모양의 무엇이 잘못되었는지 디버깅할 만한 정보는 별로 주지 않습니다. 이 파일의 처음에서 보았듯이 대신 `apply`를 쓸 수 있습니다.

```coq (links := 38)
Theorem reflect_involution : ∀ (X : Type) (t : t_tree X),
    reflect (reflect t) = t.
Proof. (* 여기를 채우세요 *) Admitted.
☐
```

```coq
(* 2026-08-24 10:03 *)
```

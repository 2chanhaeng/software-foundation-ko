import VersoManual
import SFVerso
import LF.Imp.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Imp: 간단한 명령형 프로그램" =>
%%%
tag := "Imp"
file := "Imp"
number := false
%%%

이 장에서는 Rocq를 다른 대상을 연구하는 도구로 쓰는 방법을 좀 더 본격적으로 살펴봅니다. 사례 연구로 삼을 대상은 Imp라는 _간단한 명령형 프로그래밍 언어_로, C나 Java 같은 흔히 쓰이는 주류 언어의 아주 작은 핵심 부분만을 담고 있습니다.

다음은 Imp로 작성한, 익숙한 수학 함수입니다.

```coq
Z := X;
Y := 1;
while Z ≠ 0 do
  Y := Y × Z;
  Z := Z - 1
end
```

여기서는 Imp의 _구문_과 _의미론_을 정의하는 데 집중합니다. 나중에 _Programming Language Foundations_(_Software Foundations_ 2권)에서는 _프로그램 동치_에 관한 이론을 전개하고, 명령형 프로그램에 대해 추론하는 데 널리 쓰이는 논리인 _호어 논리_를 소개합니다.

```coq (links := 1)
Set Warnings "-notation-overridden".
From Stdlib Require Import Bool.
From Stdlib Require Import Init.Nat.
From Stdlib Require Import Arith.
From Stdlib Require Import EqNat. Import Nat.
From Stdlib Require Import Lia.
From Stdlib Require Import List. Import ListNotations.
From Stdlib Require Import Strings.String.
From LF Require Import Maps.
```

# 산술식과 불리언 식
%%%
tag := "Imp-lab426"
file := "Arithmetic-and-Boolean-Expressions"
number := false
%%%

Imp는 세 부분으로 나누어 소개합니다. 먼저 _산술식과 불리언 식_으로 이루어진 핵심 언어를 다루고, 다음으로 이 식들에 _변수_를 더해 확장하고, 마지막으로 대입, 조건문, 순차 실행, 루프를 포함하는 _명령_의 언어를 다룹니다.

## 구문
%%%
tag := "Imp-lab427"
number := false
%%%

```coq (links := 2)
Module AExp.
```

다음 두 정의는 산술식과 불리언 식의 _추상 구문_을 명세합니다.

```coq (links := 3)
Inductive aexp : Type :=
  | ANum (n : nat)
  | APlus (a₁ a₂ : aexp)
  | AMinus (a₁ a₂ : aexp)
  | AMult (a₁ a₂ : aexp).

Inductive bexp : Type :=
  | BTrue
  | BFalse
  | BEq (a₁ a₂ : aexp)
  | BNeq (a₁ a₂ : aexp)
  | BLe (a₁ a₂ : aexp)
  | BGt (a₁ a₂ : aexp)
  | BNot (b : bexp)
  | BAnd (b₁ b₂ : bexp).
```

이 장에서는 프로그래머가 실제로 작성하는 구체 구문을 이러한 추상 구문 트리로 옮기는 과정, 예를 들어 문자열 `"1` `+` `2` `×` `3"`을 AST

```coq
APlus (ANum 1) (AMult (ANum 2) (ANum 3)).
```

로 옮기는 과정은 대부분 생략합니다. 선택 사항인 {ref "ImpParser"}[ImpParser] 장에서 이 변환을 수행할 수 있는 간단한 어휘 분석기와 파서를 만들어 봅니다. 이 장을 이해하는 데 그 장을 이해할 필요는 없지만, 이런 기법을 다루는 수업(예를 들어 컴파일러 수업)을 아직 들어 보지 않았다면 한번 훑어보는 것도 좋습니다.

비교를 위해, 같은 추상 구문을 정의하는 전통적인 BNF(Backus-Naur Form) 문법을 보입니다.

```coq
a := nat
    | a + a
    | a - a
    | a × a

b := true
    | false
    | a = a
    | a ≠ a
    | a ≤ a
    | a > a
    | ¬b
    | b && b
```

위의 Rocq 버전과 비교하면…

* BNF는 더 비형식적입니다. 예를 들어 BNF는 식의 표면 구문에 대해 몇 가지 힌트를 주지만(덧셈 연산을 중위 연산자 `+`로 쓴다는 사실 등), 어휘 분석과 구문 분석의 다른 측면(`+`, `-`, `×` 사이의 상대적 우선순위, 하위 식을 묶을 때 괄호를 쓰는 방식 등)은 정하지 않은 채로 둡니다. 이 서술을 (예를 들어 컴파일러를 구현하기 위해) 형식적 정의로 바꾸려면 추가 정보, 그리고 사람의 지능이 얼마간 필요합니다.

  Rocq 버전은 이런 정보를 모두 일관되게 생략하고 오직 추상 구문에만 집중합니다.

* 반대로 BNF 버전은 더 가볍고 읽기 쉽습니다. 비형식적이기 때문에 유연한데, 칠판 앞에서 토론할 때처럼 모든 세부 사항을 정확히 못박기보다 전반적인 아이디어를 전달하는 것이 더 중요한 상황에서는 이것이 큰 장점입니다.

  실제로 BNF와 비슷한 표기법은 수십 가지가 있고, 사람들은 그 사이를 자유롭게 오갑니다. 보통은 어떤 종류의 BNF를 쓰는지 굳이 밝히지도 않는데, 그럴 필요가 없기 때문입니다. 대략적인 비형식적 이해만 있으면 충분합니다.

두 종류의 표기법 모두에 익숙해지는 것이 좋습니다. 비형식적인 표기법은 사람 사이의 소통에, 형식적인 표기법은 구현과 증명을 수행하는 데 쓰입니다.

## 평가
%%%
tag := "Imp-lab428"
number := false
%%%

산술식을 _평가_하면 수가 나옵니다.

```coq (links := 4)
Fixpoint aeval (a : aexp) : nat :=
  match a with
  | ANum n ⇒ n
  | APlus  a₁ a₂ ⇒ (aeval a₁) + (aeval a₂)
  | AMinus a₁ a₂ ⇒ (aeval a₁) - (aeval a₂)
  | AMult  a₁ a₂ ⇒ (aeval a₁) × (aeval a₂)
  end.

Example test_aeval1:
  aeval (APlus (ANum 2) (ANum 2)) = 4.
Proof. reflexivity. Qed.
```

마찬가지로 불리언 식을 평가하면 불리언이 나옵니다.

```coq (links := 5)
Fixpoint beval (b : bexp) : bool :=
  match b with
  | BTrue       ⇒ true
  | BFalse      ⇒ false
  | BEq a₁ a₂   ⇒ (aeval a₁) =? (aeval a₂)
  | BNeq a₁ a₂  ⇒ negb ((aeval a₁) =? (aeval a₂))
  | BLe a₁ a₂   ⇒ (aeval a₁) <=? (aeval a₂)
  | BGt a₁ a₂   ⇒ negb ((aeval a₁) <=? (aeval a₂))
  | BNot b₁     ⇒ negb (beval b₁)
  | BAnd b₁ b₂  ⇒ andb (beval b₁) (beval b₂)
  end.
```

## 최적화
%%%
tag := "Imp-lab429"
number := false
%%%

아직 정의한 것은 많지 않지만, 이 정의들만으로도 벌써 쓸모 있는 일을 할 수 있습니다. 산술식을 받아 살짝 단순화하는 함수를 정의한다고 해 봅시다. 이 함수는 `0` `+` `e`(즉 `(APlus` `(ANum` `0)` `e`)가 나타나는 곳을 모두 그냥 `e`로 바꿉니다.

```coq (links := 6)
Fixpoint optimize_0plus (a:aexp) : aexp :=
  match a with
  | ANum n ⇒ ANum n
  | APlus (ANum 0) e₂ ⇒ optimize_0plus e₂
  | APlus  e₁ e₂ ⇒ APlus  (optimize_0plus e₁) (optimize_0plus e₂)
  | AMinus e₁ e₂ ⇒ AMinus (optimize_0plus e₁) (optimize_0plus e₂)
  | AMult  e₁ e₂ ⇒ AMult  (optimize_0plus e₁) (optimize_0plus e₂)
  end.
```

이 최적화가 올바르게 동작한다는 확신을 얻으려면 몇 가지 예제로 테스트해 보고 출력이 괜찮아 보이는지 확인할 수 있습니다.

```coq (links := 7)
Example test_optimize_0plus:
  optimize_0plus (APlus (ANum 2)
                        (APlus (ANum 0)
                               (APlus (ANum 0) (ANum 1))))
  = APlus (ANum 2) (ANum 1).
Proof. reflexivity. Qed.
```

하지만 최적화가 올바르다는 것, 즉 최적화된 식을 평가하면 _언제나_ 원래 식과 같은 결과가 나온다는 것을 확실히 하고 싶다면 증명해야 합니다!

```coq (links := 8)
Theorem optimize_0plus_sound: ∀ a,
  aeval (optimize_0plus a) = aeval a.
Proof.
  intros a. induction a.
  - (* ANum *) reflexivity.
  - (* APlus *) destruct a₁ eqn:Ea₁.
    + (* a1 = ANum n *) destruct n eqn:En.
      × (* n = 0 *)  simpl. apply IHa2.
      × (* n <> 0 *) simpl. rewrite IHa2. reflexivity.
    + (* a1 = APlus a1_1 a1_2 *)
      simpl. simpl in IHa1. rewrite IHa1.
      rewrite IHa2. reflexivity.
    + (* a1 = AMinus a1_1 a1_2 *)
      simpl. simpl in IHa1. rewrite IHa1.
      rewrite IHa2. reflexivity.
    + (* a1 = AMult a1_1 a1_2 *)
      simpl. simpl in IHa1. rewrite IHa1.
      rewrite IHa2. reflexivity.
  - (* AMinus *)
    simpl. rewrite IHa1. rewrite IHa2. reflexivity.
  - (* AMult *)
    simpl. rewrite IHa1. rewrite IHa2. reflexivity. Qed.
```

# Rocq 자동화
%%%
tag := "Imp-lab430"
file := "Rocq-Automation"
number := false
%%%

방금 본 증명에는 반복이 많아서 조금 성가십니다. 게다가 산술식 언어나 건전성을 증명하려는 최적화가 훨씬 더 복잡했다면 이 반복은 실제로 문제가 되기 시작했을 것입니다.

지금까지 우리는 Rocq 택틱 중 몇 가지만 써서 모든 증명을 해 왔고, 증명의 일부를 자동으로 구성해 주는 Rocq의 강력한 기능은 완전히 무시해 왔습니다. 이 절에서는 그런 기능 몇 가지를 소개하고, 이어지는 몇 장에서 더 많은 기능을 살펴봅니다. 이 기능들에 익숙해지려면 어느 정도 노력이 필요하지만(Rocq의 자동화는 강력한 전동 공구입니다), 익숙해지고 나면 지루하고 반복적인 저수준 세부 사항에 압도되지 않고도 더 복잡한 정의와 더 흥미로운 성질로 작업 규모를 키울 수 있습니다.

## 택티컬
%%%
tag := "Imp-lab431"
number := false
%%%

_택티컬_(tactical)은 다른 택틱을 인자로 받는 택틱을 가리키는 Rocq의 용어입니다. 말하자면 "고차 택틱"인 셈입니다.

### `try` 택티컬
%%%
tag := "Imp-lab432"
number := false
%%%

`T`가 택틱이라면 `try` `T`는 `T`와 똑같이 동작하는 택틱입니다. 다만 `T`가 실패하면 `try` `T`는 (실패하는 대신) 아무 일도 하지 않고 _성공_합니다.

```coq (links := 9)
Theorem silly1 : ∀ (P : Prop), P → P.
Proof.
  intros P HP.
  try reflexivity. (* 그냥 reflexivity를 썼다면 실패했을 것입니다. *)
  apply HP. (* 그래도 다른 방법으로 증명을 마칠 수 있습니다. *)
Qed.

Theorem silly2 : ∀ ae, aeval ae = aeval ae.
Proof.
    try reflexivity. (* 이것은 그냥 reflexivity를 수행합니다. *)
Qed.
```

이처럼 완전히 손으로 하는 증명에서는 `try`를 쓸 이유가 별로 없지만, 다음에 살펴볼 `;` 택티컬과 함께 쓰면 자동화된 증명을 할 때 아주 유용합니다.

### `;` 택티컬 (단순한 형태)
%%%
tag := "Imp-lab433"
number := false
%%%

가장 흔한 형태의 `;` 택티컬은 택틱 두 개를 인자로 받습니다. 복합 택틱 `T;T'`는 먼저 `T`를 수행한 다음, `T`가 만들어 낸 _각 하위 목표_마다 택틱 `T'`를 수행합니다.

예를 들어 다음의 자명한 보조정리를 생각해 봅시다.

```coq (links := 10)
Lemma foo : ∀ n, 0 <=? n = true.
Proof.
  intros.
  destruct n.
    (* 하위 목표가 두 개 남는데, 둘 다 똑같은 방법으로 해결됩니다...  *)
    - (* n=0 *) simpl. reflexivity.
    - (* n=Sn' *) simpl. reflexivity.
Qed.
```

`;` 택티컬을 쓰면 이 증명을 단순하게 만들 수 있습니다.

```coq (links := 11)
Lemma foo' : ∀ n, 0 <=? n = true.
Proof.
  intros.
  (* 현재 목표를 destruct하고 *)
  destruct n;
  (* 그 결과로 생긴 각 하위 목표에 simpl을 적용한 뒤 *)
  simpl;
  (* 그 결과로 생긴 각 하위 목표에 reflexivity를 수행합니다 *)
  reflexivity.
Qed.
```

`try`와 `;`를 함께 쓰면 조금 전에 우리를 성가시게 했던 증명 속의 반복을 없앨 수 있습니다.

```coq (links := 12)
Theorem optimize_0plus_sound': ∀ a,
  aeval (optimize_0plus a) = aeval a.
Proof.
  intros a.
  induction a;
    (* 대부분의 경우는 귀납 가설에서 바로 따라 나옵니다... *)
    try (simpl; rewrite IHa1; rewrite IHa2; reflexivity).
    (* ... 하지만 나머지 경우인 ANum과 APlus는
       다릅니다: *)
  - (* ANum *) reflexivity.
  - (* APlus *)
    destruct a₁ eqn:Ea₁;
      (* 이번에도 대부분의 경우는 귀납 가설에서 바로 따라 나옵니다: *)
      try (simpl; simpl in IHa1; rewrite IHa1;
           rewrite IHa2; reflexivity).
    (* try...가 아무 일도 하지 않는 흥미로운 경우는
       e1 = ANum n일 때입니다. 이 경우에는
       (최적화가 적용되는지 알아보기 위해) n을
       destruct하고 귀납 가설로 재작성해야
       합니다. *)
    + (* a1 = ANum n *) destruct n eqn:En;
      simpl; rewrite IHa2; reflexivity. Qed.
```

Rocq 전문가들은 `induction` 같은 택틱 뒤에 이 "`...;` `try...` " 관용구를 붙여 비슷한 경우 여럿을 한꺼번에 처리하곤 합니다. 실제로 이런 관행은 비형식적 증명에도 비슷한 것이 있습니다. 예를 들어 다음은 형식적 증명의 구조와 맞아떨어지는, 최적화 정리의 비형식적 증명입니다.

_정리_: 모든 산술식 `a`에 대해

```coq
aeval (optimize_0plus a) = aeval a.
```

_증명_: `a`에 대한 귀납법으로 증명합니다. 대부분의 경우는 귀납 가설에서 바로 따라 나옵니다. 나머지 경우는 다음과 같습니다.

* 어떤 `n`에 대해 `a` `=` `ANum` `n`이라고 합시다. 다음을 보여야 합니다.

  ```coq
  aeval (optimize_0plus (ANum n)) = aeval (ANum n).
  ```

  이것은 `optimize_0plus`의 정의에서 바로 나옵니다.

* 어떤 `a₁`과 `a₂`에 대해 `a` `=` `APlus` `a₁` `a₂`라고 합시다. 다음을 보여야 합니다.

  ```coq
  aeval (optimize_0plus (APlus a₁ a₂)) = aeval (APlus a₁ a₂).
  ```

  `a₁`이 가질 수 있는 형태를 생각해 봅시다. 대부분의 형태에서 `optimize_0plus`는 하위 식에 대해 자기 자신을 재귀적으로 호출하고 `a₁`과 같은 형태의 새 식을 다시 만들 뿐입니다. 이런 경우에는 결과가 귀납 가설에서 바로 따라 나옵니다.

  흥미로운 경우는 어떤 `n`에 대해 `a₁` `=` `ANum` `n`일 때입니다. `n` `=` `0`이면

  ```coq
  optimize_0plus (APlus a₁ a₂) = optimize_0plus a₂
  ```

  이고, `a₂`에 대한 귀납 가설이 정확히 우리에게 필요한 것입니다. 반면에 어떤 `n'`에 대해 `n` `=` `S` `n'`이면, 이번에도 `optimize_0plus`는 자기 자신을 재귀적으로 호출할 뿐이고, 결과는 귀납 가설에서 따라 나옵니다. ☐

하지만 이 증명은 아직 개선할 여지가 있습니다. 첫 번째 경우(`a` `=` `ANum` `n`인 경우)는 아주 자명한데(귀납 가설에서 그냥 따라 나온다고 했던 경우들보다도 더 자명합니다), 우리는 그것을 굳이 전부 풀어 썼습니다. 이 경우를 빼 버리고 맨 앞에서 "대부분의 경우는 자명하거나 귀납 가설에서 바로 나온다. 흥미로운 경우는 `APlus`의 경우 하나뿐이다..."라고 말하는 편이 더 낫고 명료할 것입니다. 형식적 증명에서도 같은 개선을 할 수 있습니다. 다음과 같습니다.

```coq (links := 13)
Theorem optimize_0plus_sound'': ∀ a,
  aeval (optimize_0plus a) = aeval a.
Proof.
  intros a.
  induction a;
    (* 대부분의 경우는 귀납 가설에서 바로 따라 나오거나 *)
    try (simpl; rewrite IHa1; rewrite IHa2; reflexivity);
    (* ... 정의에 의해 자명합니다 *)
    try reflexivity.
  (* 흥미로운 경우는 a = APlus a1 a2일 때입니다. *)
  - (* APlus *)
    destruct a₁; try (simpl; simpl in IHa1; rewrite IHa1;
                      rewrite IHa2; reflexivity).
    + (* a1 = ANum n *) destruct n;
      simpl; rewrite IHa2; reflexivity. Qed.
```

### `;` 택티컬 (일반적인 형태)
%%%
tag := "Imp-lab434"
number := false
%%%

`;` 택티컬에는 앞에서 본 단순한 `T;T'`보다 더 일반적인 형태도 있습니다. `T`, `T₁`, ..., `Tn`이 택틱이라면

```coq
T; [T₁ | T₂ | ... | Tn]
```

은 먼저 `T`를 수행한 다음, `T`가 만들어 낸 첫 번째 하위 목표에 `T₁`을, 두 번째 하위 목표에 `T₂`를 수행하는 식으로 동작하는 택틱입니다.

따라서 `T;T'` 형태는 모든 `Ti`가 같은 택틱인 경우를 위한 특별한 표기법일 뿐입니다. 즉 `T;T'` 형태는 다음을 줄여 쓴 것입니다.

```coq
T; [T' | T' | ... | T']
```

### `repeat` 택티컬
%%%
tag := "Imp-lab435"
number := false
%%%

`repeat` 택티컬은 다른 택틱을 받아서, 그 택틱이 실패하거나, 성공하더라도 아무 진전이 없을 때까지 그 택틱을 계속 적용합니다.

다음은 `repeat`를 써서 `10`이 긴 리스트 안에 있음을 증명하는 예입니다.

```coq (links := 14)
Theorem In₁₀ : In 10 [1;2;3;4;5;6;7;8;9;10].
Proof.
  repeat (try (left; reflexivity); right).
Qed.
```

택틱 `repeat` `T`는 절대 실패하지 않습니다. 택틱 `T`가 원래 목표에 적용되지 않으면, repeat는 목표를 전혀 바꾸지 않은 채 _성공_합니다(즉 0번 반복합니다).

```coq (links := 15)
Theorem In₁₀' : In 10 [1;2;3;4;5;6;7;8;9;10].
Proof.
  repeat simpl.
  repeat (left; reflexivity).
  repeat (right; try (left; reflexivity)).
Qed.
```

택틱 `repeat` `T`는 `T`를 적용하는 횟수에 상한이 없습니다. `T`가 _항상_ 성공하는(그리고 진전을 만드는) 택틱이라면 repeat `T`는 영원히 루프를 돕니다.

```coq (links := 16)
Theorem repeat_loop : ∀ (m n : nat),
  m + n = n + m.
Proof.
  intros m n.
  (* 다음 줄의 주석을 풀면 무한 루프가 일어나는 것을 볼 수 있습니다.
     그러면 Rocq가 다시 여러분 말을 듣게 하려면 실행을 중단시켜야
     합니다. (Proof General에서는 C-c C-c가 그 일을 합니다.) *)
  (* repeat rewrite Nat.add_comm. *)
Admitted.
```

잠깐, 방금 Rocq에서 무한 루프를 작성한 건가요?!?!

그런 셈입니다.

Rocq의 항 언어인 Gallina에서의 평가는 종료가 보장되지만, _택틱_의 평가는 그렇지 않습니다. 하지만 이 사실이 Rocq의 논리적 일관성에 영향을 주지는 않습니다. `repeat`를 비롯한 택틱의 역할은 Rocq가 증명을 구성하도록 안내하는 것이기 때문입니다. 구성 과정이 발산한다면(즉 종료하지 않는다면), 그것은 단지 증명을 구성하는 데 아예 실패했다는 뜻일 뿐, 잘못된 증명을 구성했다는 뜻이 아닙니다.

#### 연습문제: 별 3개, 표준 (optimize\_0plus\_b\_sound)
%%%
tag := "Imp-lab436"
number := false
%%%

`optimize_0plus` 변환은 `aexp`의 값을 바꾸지 않으므로, `bexp` 안에 나타나는 모든 `aexp`에 이 변환을 적용해도 `bexp`의 값은 바뀌지 않아야 합니다. `bexp`에 대해 이 변환을 수행하는 함수를 작성하고 그 함수가 건전함을 증명하세요. 방금 살펴본 택티컬을 활용해 증명을 최대한 짧고 우아하게 만들어 보세요.

```coq (links := 17)
Fixpoint optimize_0plus_b (b : bexp) : bexp
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Example optimize_0plus_b_test1:
  optimize_0plus_b (BNot (BGt (APlus (ANum 0) (ANum 4)) (ANum 8))) =
                   (BNot (BGt (ANum 4) (ANum 8))).
Proof. (* 여기를 채우세요 *) Admitted.

Example optimize_0plus_b_test2:
  optimize_0plus_b (BAnd (BLe (APlus (ANum 0) (ANum 4)) (ANum 5)) BTrue) =
                   (BAnd (BLe (ANum 4) (ANum 5)) BTrue).
Proof. (* 여기를 채우세요 *) Admitted.

Theorem optimize_0plus_b_sound : ∀ b,
  beval (optimize_0plus_b b) = beval b.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

#### 연습문제: 별 4개, 표준, 선택 (optimize)
%%%
tag := "Imp-lab437"
number := false
%%%

_설계 연습문제_: `optimize_0plus` 함수가 구현하는 최적화는 산술식과 불리언 식에 적용할 수 있는 수많은 최적화 가운데 하나일 뿐입니다. 더 정교한 최적화기를 작성하고 그것이 올바름을 증명하세요. (작게 시작하는 것이 가장 쉬울 것입니다. 간단한 최적화 하나와 그 정확성 증명만 추가한 다음, 조금씩 더 흥미로운 것으로 키워 나가세요.)

```coq
(* 여기를 채우세요 *)
☐
```

## 새 택틱 정의하기
%%%
tag := "Imp-lab438"
number := false
%%%

Rocq는 택틱 스크립트 안에서 "프로그래밍"할 수 있는 기능도 제공합니다.

아래에 보인 `Ltac` 관용구를 쓰면 여러 택틱을 명령 하나로 묶은 "단축 택틱"을 간편하게 정의할 수 있습니다.

Ltac에는 목표와 문맥에 대한 구문적 패턴 매칭은 물론, 일반적인 프로그래밍 기능도 들어 있습니다.

Ltac은 증명 자동화에 유용하며, Ltac으로 프로그래밍하는 데에는 몇 가지 관용구가 있습니다. 여러분이 처음 보는 스타일의 언어일 수 있으므로, 교재 "Certified Programming with dependent types" `CPDT`를 참고하면 좋습니다. 이 교재는 이 수업에서 필요한 수준보다 더 고급 내용을 다루지만, 많은 사람들이 Ltac 프로그래밍에 관한 최고의 참고서로 꼽습니다.

나중을 위해 참고로 말해 두자면, Rocq에는 새 택틱을 정의하는 방법이 두 가지 더 있습니다. 하나는 `Tactic` `Notation` 명령으로, 새 택틱의 구체 구문을 원하는 대로 정해 가며 정의할 수 있게 해 줍니다. 다른 하나는 Rocq의 내부 구조를 직접 조작하는 택틱을 만들 수 있는 저수준 API입니다. 지금 우리 목적에는 둘 다 필요하지 않습니다.

다음은 `invert`라는 `Ltac` 스크립트의 예입니다.

```coq
Ltac invert H :=
  inversion H; subst; clear H.
```

이 코드는 가설 `H`를 인자로 받아 명령들 `inversion` `H;` `subst;` `clear` `H`를 차례로 수행하는 새 택틱 `invert`를 정의합니다. 이렇게 하면 증거와 생성자에 대해 inversion을 수행하고, 그 결과로 생긴 등식으로 재작성한 뒤, 마지막에 불필요해진 가설을 지우는 일을 빠르게 할 수 있습니다.

```coq (links := 18)
Lemma invert_example1: ∀ {a b c: nat}, [a ;b] = [a;c] → b = c.
  intros.
  invert H.
  reflexivity.
Qed.
```

## `lia` 택틱
%%%
tag := "Imp-lab439"
number := false
%%%

`lia` 택틱은 명제 논리와 산술의 부분집합인 정수 선형 산술에 대한 결정 절차를 구현한 것입니다.

목표가 다음으로 이루어진 전칭 양화된 식이라면

* 수치 상수, 덧셈(`+`와 `S`), 뺄셈(`-`와 `pred`), 상수 곱셈(이것 때문에 프레스버거 산술이 됩니다),

* 동등성(`=`와 `≠`)과 순서(`≤`와 `>`), 그리고

* 논리 연결사 `∧`, `∨`, `¬`, `→`,

`lia`를 호출했을 때 목표를 해결하거나, 아니면 실패합니다. 실패한다면 목표가 실제로 거짓이라는 뜻입니다. (목표가 이런 형태가 _아니라면_ `lia`는 실패합니다.)

```coq (links := 19)
Example silly_presburger_example : ∀ m n o p,
  m + n ≤ n + o ∧ o + 3 = p + 3 →
  m ≤ p.
Proof.
  intros. lia.
Qed.

Example add_comm__lia : ∀ m n,
    m + n = n + m.
Proof.
  intros. lia.
Qed.

Example add_assoc__lia : ∀ m n p,
    m + (n + p) = m + n + p.
Proof.
  intros. lia.
Qed.
```

(이 파일 맨 위에 있는 `From` `Stdlib` `Require` `Import` `Lia.`에 유의하세요. 이 줄이 있어야 `lia`를 쓸 수 있습니다.)

## 편리한 택틱 몇 가지 더
%%%
tag := "Imp-lab440"
number := false
%%%

마지막으로, 쓸모 있을 만한 잡다한 택틱 몇 가지를 소개합니다.

* `clear` `H`: 문맥에서 가설 `H`를 지웁니다.

* `subst` `x`: 변수 `x`가 주어지면 문맥에서 가정 `x` `=` `e`나 `e` `=` `x`를 찾아, 문맥과 현재 목표 전체에서 `x`를 `e`로 바꾸고 그 가정을 지웁니다.

* `subst`: `x` `=` `e`나 `e` `=` `x` 형태(`x`는 변수)의 가정을 _모두_ 치환해서 없앱니다.

* `rename...` `into...`: 증명 문맥에 있는 가설의 이름을 바꿉니다. 예를 들어 문맥에 `x`라는 변수가 있으면 `rename` `x` `into` `y`는 `x`가 나타나는 곳을 모두 `y`로 바꿉니다.

* `assumption`: 문맥에서 목표와 정확히 일치하는 가설 `H`를 찾아보고, 찾으면 목표를 해결합니다.

* `contradiction`: 문맥에서 `False`와 논리적으로 동치인 가설 `H`를 찾아보고, 찾으면 목표를 해결합니다.

* `constructor`: (현재 환경에 있는 어떤 `Inductive` 정의의) 생성자 중에서 현재 목표를 해결하는 데 적용할 수 있는 생성자 `c`를 찾아보고, 찾으면 `apply` `c`처럼 동작합니다.

앞으로 진행하면서 이 택틱들을 쓰는 예를 모두 보게 될 것입니다.

# 관계로서의 평가
%%%
tag := "Imp-lab441"
file := "Evaluation-as-a-Relation"
number := false
%%%

지금까지 `aeval`과 `beval`을 `Fixpoint`로 정의한 함수로 제시했습니다. 평가를 바라보는 또 다른 방법, 흔히 더 유연한 방법은 평가를 식과 그 값 사이의 _관계_로 보는 것입니다. 이 관점에서는 다음과 같은 `Inductive` 정의가 나옵니다...

```coq (links := 20)
Module aevalR_first_try.

Inductive aevalR : aexp → nat → Prop :=
  | E_ANum (n : nat) :
      aevalR (ANum n) n
  | E_APlus (e₁ e₂ : aexp) (n₁ n₂ : nat) :
      aevalR e₁ n₁ →
      aevalR e₂ n₂ →
      aevalR (APlus e₁ e₂) (n₁ + n₂)
  | E_AMinus (e₁ e₂ : aexp) (n₁ n₂ : nat) :
      aevalR e₁ n₁ →
      aevalR e₂ n₂ →
      aevalR (AMinus e₁ e₂) (n₁ - n₂)
  | E_AMult (e₁ e₂ : aexp) (n₁ n₂ : nat) :
      aevalR e₁ n₁ →
      aevalR e₂ n₂ →
      aevalR (AMult e₁ e₂) (n₁ × n₂).

Module HypothesisNames.
```

표기에 관해 잠깐 덧붙이자면, `aevalR`의 정의를 다음과 같이 각 경우의 가설에 이름을 명시적으로 붙여 쓸 수도 있습니다.

```coq (links := 21)
Inductive aevalR : aexp → nat → Prop :=
  | E_ANum (n : nat) :
      aevalR (ANum n) n
  | E_APlus (e₁ e₂ : aexp) (n₁ n₂ : nat)
      (H₁ : aevalR e₁ n₁)
      (H₂ : aevalR e₂ n₂) :
      aevalR (APlus e₁ e₂) (n₁ + n₂)
  | E_AMinus (e₁ e₂ : aexp) (n₁ n₂ : nat)
      (H₁ : aevalR e₁ n₁)
      (H₂ : aevalR e₂ n₂) :
      aevalR (AMinus e₁ e₂) (n₁ - n₂)
  | E_AMult (e₁ e₂ : aexp) (n₁ n₂ : nat)
      (H₁ : aevalR e₁ n₁)
      (H₂ : aevalR e₂ n₂) :
      aevalR (AMult e₁ e₂) (n₁ × n₂).
```

이런 스타일로 쓰면 정의가 조금 장황해지는 대신, `aevalR`이 관련된 증명에서 Rocq가 고르는 이름을 더 잘 통제할 수 있습니다.

```coq (links := 22)
End HypothesisNames.
```

`aevalR`에 대한 중위 표기법이 있으면 편리할 것입니다. 산술식 `e`가 값 `n`으로 평가된다는 뜻으로 `e` `==>` `n`이라고 쓰겠습니다.

```coq (links := 23)
Notation "e '==>' n"
         := (aevalR e n)
            (at level 90, left associativity)
         : type_scope.

End aevalR_first_try.
```

{ref "IndProp"}[IndProp] 장의 정규 표현식 사례 연구에서 보았듯이, Rocq에서는 이 표기법을 `aevalR`의 정의 자체에서 쓸 수 있습니다.

```coq (links := 24)
Inductive aevalR : aexp → nat → Prop :=
  | E_ANum (n : nat) :
      (ANum n) ==> n
  | E_APlus (e₁ e₂ : aexp) (n₁ n₂ : nat) :
      (e₁ ==> n₁) →
      (e₂ ==> n₂) →
      (APlus e₁ e₂)  ==> (n₁ + n₂)
  | E_AMinus (e₁ e₂ : aexp) (n₁ n₂ : nat) :
      (e₁ ==> n₁) →
      (e₂ ==> n₂) →
      (AMinus e₁ e₂) ==> (n₁ - n₂)
  | E_AMult (e₁ e₂ : aexp) (n₁ n₂ : nat) :
      (e₁ ==> n₁) →
      (e₂ ==> n₂) →
      (AMult e₁ e₂)  ==> (n₁ × n₂)

  where "e '==>' n" := (aevalR e n) : type_scope.
```

## 추론 규칙 표기법
%%%
tag := "Imp-lab442"
number := false
%%%

비형식적으로 논의할 때는 `aevalR`이나 그와 비슷한 관계의 규칙을 더 읽기 쉬운 그림 형태인 _추론 규칙_으로 쓰는 것이 편리합니다. 추론 규칙에서는 선 위에 있는 전제들이 선 아래에 있는 결론을 정당화합니다.

예를 들어 생성자 `E_APlus`는...

```coq
| E_APlus : ∀ (e₁ e₂ : aexp) (n₁ n₂ : nat),
    aevalR e₁ n₁ →
    aevalR e₂ n₂ →
    aevalR (APlus e₁ e₂) (n₁ + n₂)
```

...다음과 같이 추론 규칙으로 쓸 수 있습니다.

```
      e₁ ==> n₁
      e₂ ==> n₂
---------------------  (E_APlus)
APlus e₁ e₂ ==> n₁+n₂
```

형식적으로 보면 추론 규칙에는 심오한 것이 전혀 없습니다. 그저 함의일 뿐입니다.

오른쪽의 규칙 이름은 생성자 이름으로 읽고, 선 위의 전제들 사이의 줄바꿈 하나하나(그리고 선 자체)는 `→`로 읽으면 됩니다.

규칙에 등장하는 모든 변수(`e₁`, `n₁` 등)는 맨 앞의 전칭 양화사에 암묵적으로 속박되어 있습니다. (이런 변수를 우리가 정의하는 언어의 변수와 구별하기 위해 흔히 _메타변수_라고 부릅니다. 지금은 우리의 산술식에 변수가 없지만, 곧 추가할 것입니다.)

규칙 전체는 하나의 `Inductive` 선언으로 감싸여 있는 것으로 이해합니다. 비형식적인 글에서는 이를 "`aevalR`을 다음 규칙들에 대해 닫혀 있는 가장 작은 관계라고 하자..."와 같은 식으로 나타내기도 합니다.

예를 들어 `==>`를 다음 규칙들에 대해 닫혀 있는 가장 작은 관계로 정의할 수 있습니다.

```
------------  (E_ANum)
ANum n ==> n
```

```
      e₁ ==> n₁
      e₂ ==> n₂
---------------------  (E_APlus)
APlus e₁ e₂ ==> n₁+n₂
```

```
      e₁ ==> n₁
      e₂ ==> n₂
----------------------  (E_AMinus)
AMinus e₁ e₂ ==> n₁-n₂
```

```
      e₁ ==> n₁
      e₂ ==> n₂
---------------------  (E_AMult)
AMult e₁ e₂ ==> n₁*n₂
```

### 연습문제: 별 1개, 표준, 선택 (beval\_rules)
%%%
tag := "Imp-lab443"
number := false
%%%

`beval` 함수의 Rocq 정의를 다시 보입니다.

```coq
Fixpoint beval (e : bexp) : bool :=
  match e with
  | BTrue       ⇒ true
  | BFalse      ⇒ false
  | BEq a₁ a₂   ⇒ (aeval a₁) =? (aeval a₂)
  | BNeq a₁ a₂  ⇒ negb ((aeval a₁) =? (aeval a₂))
  | BLe a₁ a₂   ⇒ (aeval a₁) <=? (aeval a₂)
  | BGt a₁ a₂   ⇒ negb ((aeval a₁) <=? (aeval a₂))
  | BNot b      ⇒ negb (beval b)
  | BAnd b₁ b₂  ⇒ andb (beval b₁) (beval b₂)
  end.
```

이에 대응하는, 관계로서의 불리언 평가 정의를 (추론 규칙 표기법으로) 써 보세요.

```coq (links := 25)
(* 여기를 채우세요 *)

(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_beval_rules : option (nat×string) := None.
☐
```

## 두 정의의 동치
%%%
tag := "Imp-lab444"
number := false
%%%

평가의 관계적 정의와 함수적 정의가 일치한다는 것은 어렵지 않게 증명할 수 있습니다.

```coq (links := 26)
Theorem aevalR_iff_aeval : ∀ a n,
  (a ==> n) ↔ aeval a = n.
Proof.
  split.
  - (* -> *)
    intros H.
    induction H; simpl.
    + (* E_ANum *)
      reflexivity.
    + (* E_APlus *)
      rewrite IHaevalR1. rewrite IHaevalR2. reflexivity.
    + (* E_AMinus *)
      rewrite IHaevalR1. rewrite IHaevalR2. reflexivity.
    + (* E_AMult *)
      rewrite IHaevalR1. rewrite IHaevalR2. reflexivity.
  - (* <- *)
    generalize dependent n.
    induction a;
       simpl; intros; subst.
    + (* ANum *)
      apply E_ANum.
    + (* APlus *)
      apply E_APlus.
      × apply IHa1. reflexivity.
      × apply IHa2. reflexivity.
    + (* AMinus *)
      apply E_AMinus.
      × apply IHa1. reflexivity.
      × apply IHa2. reflexivity.
    + (* AMult *)
      apply E_AMult.
      × apply IHa1. reflexivity.
      × apply IHa2. reflexivity.
Qed.
```

이번에도 택티컬 몇 가지를 쓰면 증명을 꽤 짧게 만들 수 있습니다.

```coq (links := 27)
Theorem aevalR_iff_aeval' : ∀ a n,
  (a ==> n) ↔ aeval a = n.
Proof.
  (* 수업 시간에 풀이함 *)
  split.
  - (* -> *)
    intros H; induction H; subst; reflexivity.
  - (* <- *)
    generalize dependent n.
    induction a; simpl; intros; subst; constructor;
       try apply IHa1; try apply IHa2; reflexivity.
Qed.
```

### 연습문제: 별 3개, 표준 (bevalR)
%%%
tag := "Imp-lab445"
number := false
%%%

`aevalR`과 같은 스타일로 관계 `bevalR`을 작성하고, 그것이 `beval`과 동치임을 증명하세요.

```coq (links := 28)
Inductive bevalR: bexp → bool → Prop :=
(* 여기를 채우세요 *)
where "e '==>b' b" := (bevalR e b) : type_scope
.

Lemma bevalR_iff_beval : ∀ b bv,
  b ==>b bv ↔ beval b = bv.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 29)
End AExp.
```

## 계산적 정의와 관계적 정의
%%%
tag := "Imp-lab446"
number := false
%%%

산술식과 불리언 식의 평가를 정의할 때 함수적 정의를 쓸지 관계적 정의를 쓸지는 주로 취향의 문제입니다. 어느 쪽이든 잘 동작합니다.

하지만 평가를 관계로 정의하는 편이 함수로 정의하는 것보다 훨씬 잘 맞는 상황도 많습니다.

```coq (links := 30)
Module aevalR_division.
```

예를 들어 산술 연산에 나눗셈을 추가하고 싶다고 해 봅시다.

```coq (links := 31)
Inductive aexp : Type :=
  | ANum (n : nat)
  | APlus (a₁ a₂ : aexp)
  | AMinus (a₁ a₂ : aexp)
  | AMult (a₁ a₂ : aexp)
  | ADiv (a₁ a₂ : aexp). (* <--- 새로 추가 *)
```

이 새 연산을 처리하도록 `aeval`의 정의를 확장하기는 간단하지 않을 것입니다(`ADiv` `(ANum` `5)` `(ANum` `0)`의 결과로 무엇을 반환해야 할까요?). 하지만 `aevalR`을 확장하는 것은 아주 쉽습니다.

```coq (links := 32)
Inductive aevalR : aexp → nat → Prop :=
  | E_ANum (n : nat) :
      (ANum n) ==> n
  | E_APlus (a₁ a₂ : aexp) (n₁ n₂ : nat) :
      (a₁ ==> n₁) → (a₂ ==> n₂) → (APlus a₁ a₂) ==> (n₁ + n₂)
  | E_AMinus (a₁ a₂ : aexp) (n₁ n₂ : nat) :
      (a₁ ==> n₁) → (a₂ ==> n₂) → (AMinus a₁ a₂) ==> (n₁ - n₂)
  | E_AMult (a₁ a₂ : aexp) (n₁ n₂ : nat) :
      (a₁ ==> n₁) → (a₂ ==> n₂) → (AMult a₁ a₂) ==> (n₁ × n₂)
  | E_ADiv (a₁ a₂ : aexp) (n₁ n₂ n₃ : nat) :          (* <----- 새로 추가 *)
      (a₁ ==> n₁) → (a₂ ==> n₂) → (n₂ > 0) →
      (mult n₂ n₃ = n₁) → (ADiv a₁ a₂) ==> n₃

where "a '==>' n" := (aevalR a n) : type_scope.
```

이 평가 관계는 _부분_ 함수에 대응한다는 점에 유의하세요. 출력을 정해 주지 않는 입력이 있습니다.

```coq (links := 33)
End aevalR_division.

Module aevalR_extended.
```

또는 산술 연산에, 평가하면 아무 수나 낼 수 있는 비결정적 수 생성기 `any`를 추가하고 싶다고 해 봅시다.

(이것은 가능한 모든 수 가운데 하나를 _확률적으로_ 고르는 것과는 다르다는 점에 유의하세요. 결과에 대해 특정한 확률 분포를 정하는 것이 아니라, 어떤 결과가 _가능한지_만 말하는 것입니다.)

```coq (links := 34)
Inductive aexp : Type :=
  | AAny                           (* <--- 새로 추가 *)
  | ANum (n : nat)
  | APlus (a₁ a₂ : aexp)
  | AMinus (a₁ a₂ : aexp)
  | AMult (a₁ a₂ : aexp).
```

이번에도 `aeval`을 확장하기는 까다로울 것입니다. 이제 평가는 식에서 수로 가는 결정적 함수가 _아니기_ 때문입니다. 하지만 `aevalR`을 확장하는 데에는 아무 문제가 없습니다...

```coq (links := 35)
Inductive aevalR : aexp → nat → Prop :=
  | E_Any (n : nat) :
      AAny ==> n                        (* <--- 새로 추가 *)
  | E_ANum (n : nat) :
      (ANum n) ==> n
  | E_APlus (a₁ a₂ : aexp) (n₁ n₂ : nat) :
      (a₁ ==> n₁) → (a₂ ==> n₂) → (APlus a₁ a₂) ==> (n₁ + n₂)
  | E_AMinus (a₁ a₂ : aexp) (n₁ n₂ : nat) :
      (a₁ ==> n₁) → (a₂ ==> n₂) → (AMinus a₁ a₂) ==> (n₁ - n₂)
  | E_AMult (a₁ a₂ : aexp) (n₁ n₂ : nat) :
      (a₁ ==> n₁) → (a₂ ==> n₂) → (AMult a₁ a₂) ==> (n₁ × n₂)

where "a '==>' n" := (aevalR a n) : type_scope.

End aevalR_extended.
```

이쯤 되면 이런 궁금증이 들 수도 있습니다. 기본적으로는 어느 스타일을 써야 할까?

방금 본 예에서는 관계적 정의가 함수적 정의보다 더 유용했습니다. 이처럼 정의하려는 대상을 함수로 표현하기 쉽지 않거나, 아예 함수가 _아닌_ 상황에서는 사실상 선택의 여지가 없습니다. 그렇다면 두 스타일이 모두 가능할 때는 어떨까요?

관계적 정의가 유리한 점 하나는 더 우아하고 이해하기 쉬울 수 있다는 것입니다.

또 하나는 Rocq가 `Inductive` 정의로부터 쓸 만한 역전 원리와 귀납 원리를 자동으로 만들어 준다는 것입니다.

반면에 함수적 정의가 더 편리한 경우도 많습니다.

* 함수는 자동으로 결정적이고 전함수입니다. 관계적 정의라면 이런 성질이 필요할 때 명시적으로 _증명_해야 합니다.

* 함수를 쓰면 증명 도중에 Rocq의 계산 메커니즘을 활용해 식을 단순화할 수도 있습니다.

게다가 함수는 Gallina에서 OCaml이나 Haskell의 실행 가능한 코드로 바로 "추출"할 수 있습니다.

결국 이 선택은 특정 상황의 구체적인 사정에 달려 있거나, 그냥 취향의 문제인 경우가 많습니다. 실제로 대규모 Rocq 개발에서는 하나의 정의를 함수적 스타일과 관계적 스타일 _두 가지 모두_로 제시하고, 둘이 일치한다는 보조정리를 함께 두어서, 이후의 증명에서 필요에 따라 한 관점에서 다른 관점으로 자유롭게 넘나들 수 있게 하는 경우를 흔히 볼 수 있습니다.

# 변수가 있는 식
%%%
tag := "Imp-lab447"
file := "Expressions-With-Variables"
number := false
%%%

다시 Imp를 정의하는 일로 돌아갑시다. 다음으로 할 일은 산술식과 불리언 식에 변수를 더하는 것입니다.

단순하게 하기 위해, 모든 변수는 전역 변수이고 수만 담는다고 가정하겠습니다.

## 상태
%%%
tag := "Imp-lab448"
number := false
%%%

변수를 조회해서 현재 값을 알아내야 하므로, {ref "Maps"}[Maps] 장의 전체 맵을 사용하겠습니다.

_기계 상태_(또는 그냥 _상태_)는 프로그램 실행 중 어느 시점에서의 모든 변수의 현재 값을 나타냅니다.

단순하게 하기 위해, 어떤 프로그램이든 유한 개의 변수만 언급할 수 있는데도 상태는 _모든_ 변수에 대해 정의되어 있다고 가정합니다. 각 변수는 자연수를 저장하므로 상태를 문자열(변수 이름)에서 `nat`로 가는 전체 맵으로 나타낼 수 있고, 저장소의 기본값으로는 `0`을 쓰겠습니다.

```coq (links := 36)
Definition state := total_map nat.
```

## 구문
%%%
tag := "Imp-lab449"
number := false
%%%

앞에서 다룬 산술식에 생성자 하나만 더 넣으면 변수를 추가할 수 있습니다.

```coq (links := 37)
Inductive aexp : Type :=
  | ANum (n : nat)
  | AId (x : string)              (* <--- 새로 추가 *)
  | APlus (a₁ a₂ : aexp)
  | AMinus (a₁ a₂ : aexp)
  | AMult (a₁ a₂ : aexp).
```

변수 이름 몇 개를 줄임 표기로 정의해 두면 예제를 읽기가 더 쉬워집니다.

```coq (links := 38)
Definition W : string := "W".
Definition X : string := "X".
Definition Y : string := "Y".
Definition Z : string := "Z".
```

(프로그램 변수 이름을 이렇게 짓는 관례(`X`, `Y`, `Z`)는 앞에서 대문자를 타입에 쓰던 방식과 약간 충돌합니다. 하지만 Imp를 다루는 장들에서는 다형성을 많이 쓰지 않으므로, 이렇게 겹쳐 쓰더라도 헷갈릴 일은 없을 것입니다.)

`bexp`의 정의는 바뀌지 않습니다(다만 이제 새로운 `aexp`를 참조합니다).

```coq (links := 39)
Inductive bexp : Type :=
  | BTrue
  | BFalse
  | BEq (a₁ a₂ : aexp)
  | BNeq (a₁ a₂ : aexp)
  | BLe (a₁ a₂ : aexp)
  | BGt (a₁ a₂ : aexp)
  | BNot (b : bexp)
  | BAnd (b₁ b₂ : bexp).
```

## 표기법
%%%
tag := "Imp-lab450"
number := false
%%%

Imp 프로그램을 더 쉽게 읽고 쓸 수 있도록 표기법 몇 가지와 암묵적 강제 변환을 도입합니다.

이 선언들이 정확히 무슨 일을 하는지 이해할 필요는 없습니다.

그래도 간단히 설명하자면 다음과 같습니다.

* `Coercion` 선언은 타입 시스템이 어떤 함수(또는 생성자)를 암묵적으로 사용해 입력 타입의 값을 출력 타입의 값으로 강제 변환할 수 있음을 정합니다. 예를 들어 `AId`에 대한 강제 변환 선언 덕분에 `aexp`가 와야 할 자리에 그냥 문자열을 쓸 수 있습니다. 그 문자열은 암묵적으로 `AId`로 감싸집니다.

* `Declare` `Custom` `Entry` `com`은 Imp 식과 프로그램을 파싱하기 위한 새로운 "사용자 정의 문법"을 만들라고 Rocq에 지시합니다. 그 뒤에 나오는 첫 번째 표기법 선언은 `<{`와 `}>` 사이에 있는 것은 모두 Imp 문법으로 파싱해야 한다고 Rocq에 알려 줍니다. 이번에도 세부 사항을 이해할 필요는 없지만, `<{`와 `}>` 사이에 나타나는 `+`, `-`, `×`, `=`, `≤` 같은 익숙한 연산자에 _새로운_ 해석을 정의하고 있다는 점은 알아 두어야 합니다.

```coq (links := 40)
Coercion AId : string >-> aexp.
Coercion ANum : nat >-> aexp.

Declare Custom Entry com.
Declare Scope com_scope.

Notation "<{ e }>" := e
  (e custom com, format "'[hv' <{ '/  ' '[v' e ']' '/' }> ']'") : com_scope.

Notation "( x )" := x (in custom com, x at level 99).
Notation "x" := x (in custom com at level 0, x constr at level 0).

Notation "f x .. y" := (.. (f x) .. y)
                  (in custom com at level 0, only parsing,
                  f constr at level 0, x constr at level 1,
                      y constr at level 1).
Notation "x + y"   := (APlus x y) (in custom com at level 50, left associativity).
Notation "x - y"   := (AMinus x y) (in custom com at level 50, left associativity).
Notation "x * y"   := (AMult x y) (in custom com at level 40, left associativity).
Notation "'true'"  := true (at level 1).
Notation "'true'"  := BTrue (in custom com at level 0).
Notation "'false'" := false (at level 1).
Notation "'false'" := BFalse (in custom com at level 0).
Notation "x <= y"  := (BLe x y) (in custom com at level 70, no associativity).
Notation "x > y"   := (BGt x y) (in custom com at level 70, no associativity).
Notation "x = y"   := (BEq x y) (in custom com at level 70, no associativity).
Notation "x <> y"  := (BNeq x y) (in custom com at level 70, no associativity).
Notation "x && y"  := (BAnd x y) (in custom com at level 80, left associativity).
Notation "'~' b"   := (BNot b) (in custom com at level 75, right associativity).

Open Scope com_scope.
```

이제 `APlus` `3` `(AMult` `X` `2)` 대신 `3` `+` `(X` `×` `2)`라고 쓰고, `BAnd` `true` `(BNot` `(BLe` `X` `4))` 대신 `true` `&&` `~(X` `≤` `4)`라고 쓸 수 있습니다.

```coq (links := 41)
Definition example_aexp : aexp := <{ 3 + (X × 2) }>.
Definition example_bexp : bexp := <{ true && ¬(X ≤ 4) }>.
```

## 평가
%%%
tag := "Imp-lab451"
number := false
%%%

이제 산술 평가기와 불리언 평가기를 확장해서, 상태 `st`를 추가 인자로 받아 변수를 당연한 방식으로 처리하게 해야 합니다.

```coq (links := 42)
Fixpoint aeval (st : state) (* <--- 새로 추가 *)
               (a : aexp) : nat :=
  match a with
  | ANum n ⇒ n
  | AId x ⇒ st x                                (* <--- 새로 추가 *)
  | <{a₁ + a₂}> ⇒ (aeval st a₁) + (aeval st a₂)
  | <{a₁ - a₂}> ⇒ (aeval st a₁) - (aeval st a₂)
  | <{a₁ × a₂}> ⇒ (aeval st a₁) × (aeval st a₂)
  end.

Fixpoint beval (st : state) (* <--- 새로 추가 *)
               (b : bexp) : bool :=
  match b with
  | <{true}>      ⇒ true
  | <{false}>     ⇒ false
  | <{a₁ = a₂}>   ⇒ (aeval st a₁) =? (aeval st a₂)
  | <{a₁ ≠ a₂}>  ⇒ negb ((aeval st a₁) =? (aeval st a₂))
  | <{a₁ ≤ a₂}>  ⇒ (aeval st a₁) <=? (aeval st a₂)
  | <{a₁ > a₂}>   ⇒ negb ((aeval st a₁) <=? (aeval st a₂))
  | <{¬ b₁}>      ⇒ negb (beval st b₁)
  | <{b₁ && b₂}>  ⇒ andb (beval st b₁) (beval st b₂)
  end.
```

상태라는 특정한 경우에도 전체 맵의 표기법을 쓸 수 있습니다. 즉 빈 상태를 `(__` `!->` `0)`으로 씁니다.

```coq (links := 43)
Definition empty_st := (__ !-> 0).
```

또한 변수 하나만 어떤 값에 바인딩된 "단일 원소 상태"를 위한 표기법을 추가할 수 있습니다.

```coq (links := 44)
Notation "x '!->' v" := (x !-> v ; empty_st) (at level 100, right associativity).

Example aexp1 :
    aeval (X !-> 5) <{ 3 + (X × 2) }>
  = 13.
Proof. reflexivity. Qed.
Example aexp2 :
    aeval (X !-> 5 ; Y !-> 4) <{ Z + (X × Y) }>
  = 20.
Proof. reflexivity. Qed.

Example bexp1 :
    beval (X !-> 5) <{ true && ¬(X ≤ 4) }>
  = true.
Proof. reflexivity. Qed.
```

# 명령
%%%
tag := "Imp-lab452"
file := "Commands"
number := false
%%%

이제 Imp _명령_(또는 _문_)의 구문과 동작을 정의할 준비가 되었습니다.

## 구문
%%%
tag := "Imp-lab453"
number := false
%%%

비형식적으로, 명령 `c`는 다음 BNF 문법으로 기술됩니다.

```coq
c := skip
   | x := a
   | c ; c
   | if b then c else c end
   | while b do c end
```

다음은 명령의 추상 구문에 대한 형식적 정의입니다.

```coq (links := 45)
Inductive com : Type :=
  | CSkip
  | CAsgn (x : string) (a : aexp)
  | CSeq (c₁ c₂ : com)
  | CIf (b : bexp) (c₁ c₂ : com)
  | CWhile (b : bexp) (c : com).
```

식에서 그랬던 것처럼, `Notation` 선언 몇 개를 써서 Imp 프로그램을 더 편하게 읽고 쓸 수 있습니다.

```coq (links := 46)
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

예를 들어 다음은 팩토리얼 함수를 다시 Rocq의 형식적 정의로 쓴 것입니다. 이 명령이 종료하면 변수 `Y`에는 `X`의 초기값의 팩토리얼이 들어 있습니다.

```coq (links := 47)
Definition fact_in_coq : com :=
  <{ Z := X;
     Y := 1;
     while Z ≠ 0 do
       Y := Y × Z;
       Z := Z - 1
     end }>.
```

## 표기법 풀어 보기
%%%
tag := "Imp-lab454"
number := false
%%%

Rocq는 강제 변환이나 표기법처럼, 다루는 대상이 점점 복잡해지는 것을 관리할 수 있도록 풍부한 기능을 제공합니다. 하지만 이런 기능을 많이 쓰면 우리가 입력한 식이 실제로 무엇을 뜻하는지 파악하기 어려워질 수 있습니다. 그럴 때는 다음 명령들로 이 기능들을 "꺼서" 좀 더 기초적인 모습을 보는 것이 도움이 될 때가 많습니다.

* `Unset` `Printing` `Notations` (되돌리려면 `Set` `Printing` `Notations`)

* `Set` `Printing` `Coercions` (되돌리려면 `Unset` `Printing` `Coercions`)

* `Set` `Printing` `All` (되돌리려면 `Unset` `Printing` `All`)

이 명령들은 증명 도중에도 쓸 수 있으며, 현재 목표와 문맥을 자세히 펼쳐 보여 줍니다.

```coq
Unset Printing Notations.
Print fact_in_coq.
(* ===>
   fact_in_coq =
   CSeq (CAsgn Z X)
        (CSeq (CAsgn Y (S O))
              (CWhile (BNot (BEq Z O))
                      (CSeq (CAsgn Y (AMult Y Z))
                            (CAsgn Z (AMinus Z (S O))))))
        : com *)
Set Printing Notations.

Print example_bexp.
(* ===> example_bexp = <{(true && ~ (X <= 4))}> *)

Set Printing Coercions.
Print example_bexp.
(* ===> example_bexp = <{(true && ~ (AId X <= ANum 4))}> *)

Print fact_in_coq.
(* ===>
  fact_in_coq =
  <{ Z := (AId X);
     Y := (ANum 1);
     while ~ (AId Z) = (ANum 0) do
       Y := (AId Y) * (AId Z);
       Z := (AId Z) - (ANum 1)
     end }>
       : com *)
Unset Printing Coercions.
```

## `Locate` 다시 보기
%%%
tag := "Imp-lab455"
number := false
%%%

### 식별자 찾기
%%%
tag := "Imp-lab456"
number := false
%%%

식별자와 함께 쓰면 `Locate`는 스코프 안에 있는 같은 이름의 값마다 전체 경로를 출력합니다. 변수 가림(shadowing) 때문에 생기는 문제를 해결할 때 유용합니다.

```coq
Locate aexp.
(* ===>
     Inductive LF.Imp.aexp
     Inductive LF.Imp.AExp.aexp
       (shorter name to refer to it in current context is AExp.aexp)
     Inductive LF.Imp.aevalR_division.aexp
       (shorter name to refer to it in current context is aevalR_division.aexp)
     Inductive LF.Imp.aevalR_extended.aexp
       (shorter name to refer to it in current context is aevalR_extended.aexp)
*)
```

### 표기법 찾기
%%%
tag := "Imp-lab457"
number := false
%%%

모르는 표기법을 만나면, 그 표기법의 기호 하나를 담은 문자열로 `Locate`를 써서 가능한 해석들을 볼 수 있습니다.

```coq
Locate "&&".
(* ===>
    Notation
      "x && y" := BAnd x y (default interpretation)
      "x && y" := andb x y : bool_scope (default interpretation)
*)
Locate ";".
(* ===>
    Notation
      "x '⊢>' v ';' m" := (update m x v) (default interpretation)
      "x ; y" := (CSeq x y) (default interpretation)
      "x '!->' v ';' m" := (t_update m x v) (default interpretation)
      " x ; y ; .. ; z " := cons x (cons y .. (cons z nil) ..) : list_scope
      (default interpretation) *)

Locate "while".
(* ===>
    Notation
      "'while' x 'do' y 'end'" :=
          (CWhile x y) (default interpretation)
*)
```

## 더 많은 예제
%%%
tag := "Imp-lab458"
number := false
%%%

### 대입:
%%%
tag := "Imp-lab459"
number := false
%%%

```coq (links := 48)
Definition plus2 : com :=
  <{ X := X + 2 }>.

Definition XtimesYinZ : com :=
  <{ Z := X × Y }>.
```

### 루프
%%%
tag := "Imp-lab460"
number := false
%%%

```coq (links := 49)
Definition subtract_slowly_body : com :=
  <{ Z := Z - 1 ;
     X := X - 1 }>.

Definition subtract_slowly : com :=
  <{ while X ≠ 0 do
       subtract_slowly_body
     end }>.

Definition subtract_3_from_5_slowly : com :=
  <{ X := 3 ;
     Z := 5 ;
     subtract_slowly }>.
```

### 무한 루프:
%%%
tag := "Imp-lab461"
number := false
%%%

```coq (links := 50)
Definition loop : com :=
  <{ while true do
       skip
     end }>.
```

# 명령 평가하기
%%%
tag := "Imp-lab462"
file := "Evaluating-Commands"
number := false
%%%

다음으로 Imp 명령을 평가한다는 것이 무슨 뜻인지 정의해야 합니다. 그런데 `while` 루프가 반드시 종료하지는 않는다는 사실 때문에 평가 함수를 정의하기가 까다롭습니다...

## 함수로서의 평가 (실패한 시도)
%%%
tag := "Imp-lab463"
number := false
%%%

다음은 명령에 대한 평가 함수를 정의하려는 시도입니다(`while` 경우는 엉터리입니다).

```coq (links := 51)
Fixpoint ceval_fun_no_while (st : state) (c : com) : state :=
  match c with
    | <{ skip }> ⇒
        st
    | <{ x := a }> ⇒
        (x !-> aeval st a ; st)
    | <{ c₁ ; c₂ }> ⇒
        let st' := ceval_fun_no_while st c₁ in
        ceval_fun_no_while st' c₂
    | <{ if b then c₁ else c₂ end}> ⇒
        if (beval st b)
          then ceval_fun_no_while st c₁
          else ceval_fun_no_while st c₂
    | <{ while b do c end }> ⇒
        st  (* 엉터리 *)
  end.
```

OCaml이나 Haskell 같은 좀 더 전통적인 함수형 프로그래밍 언어라면 `while` 경우를 다음과 같이 추가할 수 있을 것입니다.

```
        Fixpoint ceval_fun (st : state) (c : com) : state :=
          match c with
            ...
            | <{ while b do c end}> =>
                if (beval st b)
                  then ceval_fun st <{c ; while b do c end}>
                  else st
          end.
```

Rocq는 이런 정의를 받아들이지 않습니다("Error: Cannot guess decreasing argument of fix"). 정의하려는 함수가 종료한다는 보장이 없기 때문입니다. 실제로 이 함수는 항상 종료하지는 _않습니다_. 예를 들어 `ceval_fun` 함수의 완전한 버전을 위의 `loop` 프로그램에 적용하면 절대 종료하지 않습니다. Rocq는 함수형 프로그래밍 언어일 뿐 아니라 일관된 논리이기도 하려고 하므로, 종료하지 않을 가능성이 있는 함수는 모두 거부해야 합니다.

다음은 Rocq가 종료하지 않는 재귀 함수를 허용한다면 무엇이 잘못될지 보여 주는 예입니다.

```
         Fixpoint loop_false (n : nat) : False := loop_false n.
```

즉 `False` 같은 명제를 증명할 수 있게 되는데(`loop_false` `0`이 `False`의 증명이 됩니다), 이는 Rocq의 논리적 일관성에 재앙이 될 것입니다.

따라서 `ceval_fun`은 모든 입력에 대해 종료하지는 않으므로 Rocq로 작성할 수 없습니다. 적어도 추가적인 요령과 우회 방법 없이는 말이지요(궁금하다면 {ref "ImpCEvalFun"}[ImpCEvalFun] 장을 보세요).

## 관계로서의 평가
%%%
tag := "Imp-lab464"
number := false
%%%

더 나은 방법이 있습니다. `ceval`을 _함수_가 아닌 _관계_로 정의하는 것입니다. 즉 앞에서 `aevalR`에 대해 한 것처럼, 결과를 `state`가 아닌 `Prop`로 만듭니다.

이것은 중요한 변화입니다. 어색한 우회 방법에서 벗어나게 해 줄 뿐 아니라, 정의에 훨씬 더 큰 유연성을 줍니다. 예를 들어 언어에 `any` 같은 비결정적 기능을 추가한다면 평가의 정의도 비결정적이어야 합니다. 즉 전함수가 아닐 뿐 아니라 아예 함수조차 아니게 됩니다!

`ceval` 관계에는 `st` `=[` `c` `]=>` `st'`이라는 표기법을 쓰겠습니다. `st` `=[` `c` `]=>` `st'`은 시작 상태 `st`에서 프로그램 `c`를 실행하면 끝 상태 `st'`이 된다는 뜻입니다. 이것은 "`c`는 상태 `st`를 `st'`으로 옮긴다"라고 읽을 수 있습니다.

### 연산 의미론
%%%
tag := "Imp-lab465"
number := false
%%%

다음은 평가의 비형식적 정의로, 읽기 쉽도록 추론 규칙으로 나타냈습니다.

```
-----------------  (E_Skip)
st =[ skip ]=> st
```

```
        aeval st a = n
-------------------------------  (E_Asgn)
st =[ x := a ]=> (x !-> n ; st)
```

```
  st =[ c₁ ]=> st'
 st' =[ c₂ ]=> st''
--------------------  (E_Seq)
st =[ c₁;c₂ ]=> st''
```

```
          beval st b = true
           st =[ c₁ ]=> st'
--------------------------------------  (E_IfTrue)
st =[ if b then c₁ else c₂ end ]=> st'
```

```
          beval st b = false
           st =[ c₂ ]=> st'
--------------------------------------  (E_IfFalse)
st =[ if b then c₁ else c₂ end ]=> st'
```

```
     beval st b = false
-----------------------------  (E_WhileFalse)
st =[ while b do c end ]=> st
```

```
       beval st b = true
        st =[ c ]=> st'
st' =[ while b do c end ]=> st''
--------------------------------  (E_WhileTrue)
st =[ while b do c end ]=> st''
```

다음은 형식적 정의입니다. 이것이 추론 규칙과 어떻게 대응하는지 꼭 이해하고 넘어가세요.

```coq (links := 52)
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
      st =[ if b then c₁ else c₂ end]=> st'
  | E_IfFalse : ∀ st st' b c₁ c₂,
      beval st b = false →
      st =[ c₂ ]=> st' →
      st =[ if b then c₁ else c₂ end]=> st'
  | E_WhileFalse : ∀ b st c,
      beval st b = false →
      st =[ while b do c end ]=> st
  | E_WhileTrue : ∀ st st' st'' b c,
      beval st b = true →
      st  =[ c ]=> st' →
      st' =[ while b do c end ]=> st'' →
      st  =[ while b do c end ]=> st''

  where "st₀ =[ c ]=> st₁" := (ceval c st₀ st₁).
```

평가를 함수 대신 관계로 정의하는 데 따르는 대가는, 어떤 프로그램이 어떤 결과 상태로 평가된다는 것을 그냥 Rocq의 계산 메커니즘에 맡길 수 없고 직접 _증명_을 구성해야 한다는 점입니다.

```coq (links := 53)
Example ceval_example1:
  empty_st =[
     X := 2;
     if (X ≤ 1)
       then Y := 3
       else Z := 4
     end
  ]=> (Z !-> 4 ; X !-> 2).
Proof.
  (* 중간 상태를 직접 제공해야 합니다 *)
  apply E_Seq with (X !-> 2).
  - (* 대입 명령 *)
    apply E_Asgn. reflexivity.
  - (* if 명령 *)
    apply E_IfFalse.
    + reflexivity.
    + apply E_Asgn. reflexivity.
Qed.
```

#### 연습문제: 별 2개, 표준 (ceval\_example2)
%%%
tag := "Imp-lab466"
number := false
%%%

```coq (links := 54)
Example ceval_example2:
  empty_st =[
    X := 0;
    Y := 1;
    Z := 2
  ]=> (Z !-> 2 ; Y !-> 1 ; X !-> 0).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 55)
Set Printing Implicit.
Check @ceval_example2.
```

#### 연습문제: 별 3개, 표준, 선택 (pup\_to\_n)
%%%
tag := "Imp-lab467"
number := false
%%%

`1`부터 `X`까지의 수의 합(`X`를 포함하여 `1` `+` `2` `+` `...` `+` `X`)을 변수 `Y`에 구하는 Imp 프로그램을 작성하세요. 여러분의 프로그램은 정리 `pup_to_2_ceval`에 나온 대로 상태를 갱신해야 하므로, 이 정리를 거꾸로 분석해서 작성해야 할 프로그램을 알아낼 수 있습니다. 이 정리의 증명은 꽤 길어질 것입니다.

```coq (links := 56)
Definition pup_to_n : com
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Theorem pup_to_2_ceval :
  (X !-> 2) =[
    pup_to_n
  ]=> (X !-> 0 ; Y !-> 3 ; X !-> 1 ; Y !-> 2 ; Y !-> 0 ; X !-> 2).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 평가의 결정성
%%%
tag := "Imp-lab468"
number := false
%%%

평가를 계산적 정의에서 관계적 정의로 바꾼 것은 좋은 선택입니다. 평가가 전함수여야 한다는 인위적인 요구 조건에서 벗어나게 해 주기 때문입니다. 하지만 이로 인해 질문이 하나 생깁니다. 두 번째 평가 정의는 정말로 부분 _함수_일까요? 아니면 같은 상태 `st`에서 시작해 어떤 명령 `c`를 서로 다른 방식으로 평가해서 서로 다른 두 출력 상태 `st₁`과 `st₂`에 도달할 수도 있을까요?

사실 그런 일은 일어날 수 없습니다. `ceval`은 부분 함수가 _맞습니다_.

```coq (links := 57)
Theorem ceval_deterministic: ∀ c st st₁ st₂,
     st =[ c ]=> st₁  →
     st =[ c ]=> st₂ →
     st₁ = st₂.
Proof.
  intros c st st₁ st₂ E₁ E₂.
  generalize dependent st₂.
  induction E₁; intros st₂ E₂; inversion E₂; subst.
  - (* E_Skip *) reflexivity.
  - (* E_Asgn *) reflexivity.
  - (* E_Seq *)
    rewrite (IHE1_1 st'0 H₁) in ×.
    apply IHE1_2. assumption.
  - (* E_IfTrue, b가 true로 평가되는 경우 *)
      apply IHE1. assumption.
  - (* E_IfTrue,  b가 false로 평가되는 경우 (모순) *)
      rewrite H in H₅. discriminate.
  - (* E_IfFalse, b가 true로 평가되는 경우 (모순) *)
      rewrite H in H₅. discriminate.
  - (* E_IfFalse, b가 false로 평가되는 경우 *)
      apply IHE1. assumption.
  - (* E_WhileFalse, b가 false로 평가되는 경우 *)
    reflexivity.
  - (* E_WhileFalse, b가 true로 평가되는 경우 (모순) *)
    rewrite H in H₂. discriminate.
  - (* E_WhileTrue, b가 false로 평가되는 경우 (모순) *)
    rewrite H in H₄. discriminate.
  - (* E_WhileTrue, b가 true로 평가되는 경우 *)
    rewrite (IHE1_1 st'0 H₃) in ×.
    apply IHE1_2. assumption. Qed.
```

# Imp 프로그램에 대한 추론
%%%
tag := "Imp-lab469"
file := "Reasoning-About-Imp-Programs"
number := false
%%%

Imp 프로그램에 대해 추론하는 더 체계적이고 강력한 기법은 _Programming Language Foundations_에서 다루겠지만, 지금도 날것 그대로의 정의만 가지고 (다소 저수준의 방식이기는 해도) 몇 가지를 해 볼 수 있습니다. 이 절에서는 그런 예를 몇 가지 살펴봅니다.

```coq (links := 58)
Theorem plus2_spec : ∀ st n st',
  st X = n →
  st =[ plus2 ]=> st' →
  st' X = n + 2.
Proof.
  intros st n st' HX Heval.
```

`Heval`에 inversion을 적용하면 사실상 Rocq가 `ceval` 계산을 한 단계 펼치게 됩니다. 이 경우에는 `plus2`가 대입이므로 `st'`이 `st`에 `X`의 새 값을 덧붙인 상태여야 한다는 사실이 드러납니다.

```coq (links := 59)
  inversion Heval. subst. clear Heval. simpl.
  apply t_update_eq. Qed.
```

## 연습문제: 별 3개, 표준, 선택 (XtimesYinZ\_spec)
%%%
tag := "Imp-lab470"
number := false
%%%

`XtimesYinZ`의 명세를 진술하고 증명하세요.

```coq (links := 60)
(* 여기를 채우세요 *)

(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_XtimesYinZ_spec : option (nat×string) := None.
☐
```

## 연습문제: 별 3개, 표준, 특히 유용 (loop\_never\_stops)
%%%
tag := "Imp-lab471"
number := false
%%%

```coq (links := 61)
Theorem loop_never_stops : ∀ st st',
  ~(st =[ loop ]=> st').
Proof.
  intros st st' contra. unfold loop in contra.
  remember <{ while true do skip end }> as loopdef
           eqn:Heqloopdef.
```

`loopdef`가 종료한다는 것을 보여 주는, 가정된 유도에 대한 귀납법으로 진행하세요. 대부분의 경우는 곧바로 모순이므로 `discriminate` 한 번으로 해결할 수 있습니다.

```coq
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 3개, 표준 (no\_whiles\_eqv)
%%%
tag := "Imp-lab472"
number := false
%%%

다음 함수를 생각해 봅시다.

```coq (links := 62)
Fixpoint no_whiles (c : com) : bool :=
  match c with
  | <{ skip }> ⇒
      true
  | <{ _ := _ }> ⇒
      true
  | <{ c₁ ; c₂ }> ⇒
      andb (no_whiles c₁) (no_whiles c₂)
  | <{ if _ then ct else cf end }> ⇒
      andb (no_whiles ct) (no_whiles cf)
  | <{ while _ do _ end }>  ⇒
      false
  end.
```

이 술어는 while 루프가 없는 프로그램에 대해서만 `true`를 냅니다. `Inductive`를 사용해서, `c`가 while 루프가 없는 프로그램일 때 그리고 그때에만 `no_whilesR` `c`를 증명할 수 있는 성질 `no_whilesR`을 작성하세요. 그런 다음 그것이 `no_whiles`와 동치임을 증명하세요.

```coq (links := 63)
Inductive no_whilesR: com → Prop :=
 (* 여기를 채우세요 *)
.

Theorem no_whiles_eqv:
  ∀ c, no_whiles c = true ↔ no_whilesR c.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 4개, 표준 (no\_whiles\_terminating)
%%%
tag := "Imp-lab473"
number := false
%%%

while 루프가 없는 Imp 프로그램은 항상 종료합니다. 이를 나타내는 정리 `no_whiles_terminating`을 진술하고 증명하세요. `no_whiles`와 `no_whilesR` 중 마음에 드는 쪽을 쓰면 됩니다.

```coq (links := 64)
(* 여기를 채우세요 *)

(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_no_whiles_terminating : option (nat×string) := None.
☐
```

# 추가 연습문제
%%%
tag := "Imp-lab474"
file := "Additional-Exercises"
number := false
%%%

## 연습문제: 별 3개, 표준 (stack\_compiler)
%%%
tag := "Imp-lab475"
number := false
%%%

예전 HP 계산기, Forth나 Postscript 같은 프로그래밍 언어, 그리고 Java Virtual Machine 같은 추상 기계는 모두 _스택_을 이용해 산술식을 평가합니다. 예를 들어 다음 식은

```
      (2*3)+(3*(4-2))
```

다음과 같이 쓰이고

```
      2 3 * 3 4 2 - * +
```

다음과 같이 평가됩니다(오른쪽에는 평가 중인 프로그램을, 왼쪽에는 스택의 내용을 보였습니다).

```
      [ ]           |    2 3 * 3 4 2 - * +
      [2]           |    3 * 3 4 2 - * +
      [3, 2]        |    * 3 4 2 - * +
      [6]           |    3 4 2 - * +
      [3, 6]        |    4 2 - * +
      [4, 3, 6]     |    2 - * +
      [2, 4, 3, 6]  |    - * +
      [2, 3, 6]     |    * +
      [6, 6]        |    +
      [12]          |
```

이 연습문제의 목표는 `aexp`를 스택 기계 명령어로 번역하는 작은 컴파일러를 작성하는 것입니다.

우리 스택 언어의 명령어 집합은 다음 명령어들로 이루어집니다.

* `SPush` `n`: 수 `n`을 스택에 넣습니다.

* `SLoad` `x`: 저장소에서 식별자 `x`의 값을 읽어 와 스택에 넣습니다.

* `SPlus`: 스택 맨 위의 수 두 개를 꺼내서 더한 다음, 결과를 스택에 넣습니다.

* `SMinus`: 비슷하지만, 두 번째 수에서 첫 번째 수를 뺍니다.

* `SMult`: 비슷하지만, 곱합니다.

```coq (links := 65)
Inductive sinstr : Type :=
| SPush (n : nat)
| SLoad (x : string)
| SPlus
| SMinus
| SMult.
```

스택 언어로 된 프로그램을 평가하는 함수를 작성하세요. 이 함수는 상태, 수의 리스트로 나타낸 스택(스택의 맨 위 항목이 리스트의 머리입니다), 명령어의 리스트로 나타낸 프로그램을 입력으로 받아서, 프로그램을 실행한 뒤의 스택을 반환해야 합니다. 아래 예제로 여러분의 함수를 테스트해 보세요.

스택에 원소가 두 개보다 적을 때 `SPlus`, `SMinus`, `SMult` 명령어를 만나면 무엇을 해야 하는지는 정해져 있지 않다는 점에 유의하세요. 어떤 의미에서는 무엇을 하든 상관없습니다. 올바른 컴파일러라면 이런 잘못된 프로그램을 절대 내놓지 않을 테니까요. 하지만 뒤에 나올 연습문제를 위해서는 문제가 되는 명령어를 건너뛰고 다음 명령어로 계속 진행하는 것이 가장 좋습니다.

```coq (links := 66)
Fixpoint s_execute (st : state) (stack : list nat)
                   (prog : list sinstr)
                 : list nat
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Check s_execute.

Example s_execute1 :
     s_execute empty_st []
       [SPush 5; SPush 3; SPush 1; SMinus]
   = [2; 5].
(* 여기를 채우세요 *) Admitted.

Example s_execute2 :
     s_execute (X !-> 3) [3;4]
       [SPush 4; SLoad X; SMult; SPlus]
   = [15; 4].
(* 여기를 채우세요 *) Admitted.
```

다음으로, `aexp`를 스택 기계 프로그램으로 컴파일하는 함수를 작성하세요. 이 프로그램을 실행한 효과는 식의 값을 스택에 넣는 것과 같아야 합니다.

```coq (links := 67)
Fixpoint s_compile (e : aexp) : list sinstr
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
```

`s_compile`을 정의했으면, 다음을 증명해서 제대로 동작하는지 테스트하세요.

```coq (links := 68)
Example s_compile1 :
  s_compile <{ X - (2 × Y) }>
  = [SLoad X; SPush 2; SLoad Y; SMult; SMinus].
(* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 3개, 표준 (execute\_app)
%%%
tag := "Imp-lab476"
number := false
%%%

실행은 다음과 같은 의미에서 분해할 수 있습니다. 스택 프로그램 `p₁` `++` `p₂`를 실행하는 것은 `p₁`을 실행하고, 그 결과로 나온 스택을 가지고 그 스택에서부터 `p₂`를 실행하는 것과 같습니다. 이 사실을 증명하세요.

```coq (links := 69)
Theorem execute_app : ∀ st p₁ p₂ stack,
  s_execute st stack (p₁ ++ p₂) = s_execute st (s_execute st stack p₁) p₂.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 3개, 표준 (stack\_compiler\_correct)
%%%
tag := "Imp-lab477"
number := false
%%%

이제 앞의 연습문제에서 구현한 컴파일러의 정확성을 증명하겠습니다. 먼저 다음 보조정리를 증명하세요. 어려워진다면 `s_execute`나 `s_compile`의 구현을 더 단순하게 만들 수 있지 않은지 생각해 보세요.

```coq (links := 70)
Lemma s_compile_correct_aux : ∀ st e stack,
  s_execute st stack (s_compile e) = aeval st e :: stack.
Proof.
  (* 여기를 채우세요 *) Admitted.
```

주 정리는 이 보조정리에서 아주 쉽게 따라 나오는 따름정리일 것입니다.

```coq (links := 71)
Theorem s_compile_correct : ∀ (st : state) (e : aexp),
  s_execute st [] (s_compile e) = [ aeval st e ].
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 3개, 표준, 선택 (short\_circuit)
%%%
tag := "Imp-lab478"
number := false
%%%

대부분의 현대 프로그래밍 언어는 불리언 `and`에 "단락(short-circuit)" 평가 규칙을 씁니다. `BAnd` `b₁` `b₂`를 평가하려면 먼저 `b₁`을 평가합니다. 그것이 `false`로 평가되면 `b₂`를 평가하지 않고 곧바로 `BAnd` 식 전체가 `false`로 평가됩니다. 그렇지 않으면 `b₂`를 평가해서 `BAnd` 식의 결과를 정합니다.

이런 방식으로 `BAnd`를 단락 평가하는 `beval`의 다른 버전을 작성하고, 그것이 `beval`과 동치임을 증명하세요. (참고: 이것이 성립하는 것은 Imp의 식 평가가 꽤 단순하기 때문일 뿐입니다. 식의 평가가 발산할 수도 있는 더 큰 언어에서는 단락 평가하는 `BAnd`가 원래 것과 동치가 _아닙니다_. 더 많은 프로그램을 종료하게 만들기 때문입니다.)

```coq
(* 여기를 채우세요 *)
☐
```

```coq (links := 72)
Module BreakImp.
```

## 연습문제: 별 4개, 표준, 선택 (break\_imp)
%%%
tag := "Imp-lab479"
number := false
%%%

C나 Java 같은 명령형 언어에는 루프의 실행을 중단하는 `break`나 그와 비슷한 문이 있는 경우가 많습니다. 이 연습문제에서는 Imp에 `break`를 추가하는 방법을 생각해 봅니다. 먼저 명령의 언어에 경우를 하나 더 추가해야 합니다.

```coq (links := 73)
Inductive com : Type :=
  | CSkip
  | CBreak                        (* <--- 새로 추가 *)
  | CAsgn (x : string) (a : aexp)
  | CSeq (c₁ c₂ : com)
  | CIf (b : bexp) (c₁ c₂ : com)
  | CWhile (b : bexp) (c : com).

Notation "'break'" := CBreak (in custom com at level 0) : com_scope.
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

다음으로 `break`의 동작을 정의해야 합니다. 비형식적으로 말하면, 명령의 순차 안에서 `break`가 실행될 때마다 그 순차의 실행을 멈추고, 자신을 감싸는 가장 안쪽 루프가 종료해야 한다는 신호를 보냅니다. (감싸는 루프가 하나도 없으면 프로그램 전체가 그냥 종료합니다.) 최종 상태는 `break` 문이 실행된 시점의 상태와 같아야 합니다.

한 가지 중요한 점은 어떤 `break`를 감싸는 루프가 여러 개일 때 어떻게 할 것인가입니다. 이런 경우 `break`는 _가장 안쪽_ 루프만 종료해야 합니다. 따라서 다음을 실행한 뒤에는...

```coq
X := 0;
Y := 1;
while 0 ≠ Y do
  while true do
    break
  end;
  X := 1;
  Y := Y - 1
end
```

... `X`의 값이 `0`이 아니라 `1`이어야 합니다.

이 동작을 표현하는 한 가지 방법은, 명령의 평가가 `break` 문을 실행하는지를 나타내는 매개변수를 평가 관계에 하나 더 추가하는 것입니다.

```coq (links := 74)
Inductive result : Type :=
  | SContinue
  | SBreak.
```

직관적으로 `st` `=[` `c` `]=>` `st'` `/` `s`는 `c`를 상태 `st`에서 시작하면 상태 `st'`에서 종료하고, 그와 함께 자신을 둘러싼 가장 안쪽 루프(또는 프로그램 전체)가 즉시 빠져나가야 한다는 신호(`s` `=` `SBreak`)나 실행을 정상적으로 계속해야 한다는 신호(`s` `=` `SContinue`) 중 하나를 보낸다는 뜻입니다.

"`st` `=[` `c` `]=>` `st'` `/` `s`" 관계의 정의는 앞에서 보인 일반적인 평가 관계(`st` `=[` `c` `]=>` `st'`)의 정의와 아주 비슷합니다. 종료 신호만 적절히 처리해 주면 됩니다.

* 명령이 `skip`이면 상태는 바뀌지 않고, 감싸는 루프가 있다면 그 실행은 정상적으로 계속될 수 있습니다.

* 명령이 `break`이면 상태는 바뀌지 않지만 `SBreak` 신호를 보냅니다.

* 명령이 대입이면 상태에서 그 변수의 바인딩을 그에 맞게 갱신하고, 실행을 정상적으로 계속할 수 있다는 신호를 보냅니다.

* 명령이 `if` `b` `then` `c₁` `else` `c₂` `end` 형태라면 원래의 Imp 의미론과 같은 방식으로 상태를 갱신합니다. 다만 선택된 분기를 실행해서 나온 신호도 함께 전파합니다.

* 명령이 순차 `c₁` `;` `c₂`라면 먼저 `c₁`을 실행합니다. 그 결과가 `SBreak`라면 `c₂`의 실행을 건너뛰고 `SBreak` 신호를 둘러싼 문맥으로 전파합니다. 이때 결과 상태는 `c₁`만 실행해서 얻은 상태와 같습니다. 그렇지 않다면 `c₁`을 실행한 뒤에 얻은 상태에서 `c₂`를 실행하고, 거기서 나온 신호를 전파합니다.

* 마지막으로 `while` `b` `do` `c` `end` 형태의 루프의 의미론은 이전과 거의 같습니다. 유일한 차이는 `b`가 참으로 평가될 때 `c`를 실행하고 그것이 보내는 신호를 확인한다는 점입니다. 그 신호가 `SContinue`이면 원래의 의미론처럼 실행을 진행합니다. 그렇지 않으면 루프의 실행을 멈추고, 결과 상태는 현재 반복을 실행해서 나온 상태와 같습니다. 어느 경우든 `break`는 가장 안쪽 루프만 종료하므로, `while`은 `SContinue` 신호를 보냅니다.

위 설명을 바탕으로 `ceval` 관계의 정의를 완성하세요.

```coq (links := 75)
Inductive ceval : com → state → result → state → Prop :=
  | E_Skip : ∀ st,
      st =[ CSkip ]=> st / SContinue
  (* 여기를 채우세요 *)

  where "st '=[' c ']=>' st' '/' s" := (ceval c st s st').
```

이제 여러분이 정의한 `ceval`에 대해 다음 성질들을 증명하세요.

```coq (links := 76)
Theorem break_ignore : ∀ c st st' s,
     st =[ break; c ]=> st' / s →
     st = st'.
Proof.
  (* 여기를 채우세요 *) Admitted.

Theorem while_continue : ∀ b c st st' s,
  st =[ while b do c end ]=> st' / s →
  s = SContinue.
Proof.
  (* 여기를 채우세요 *) Admitted.

Theorem while_stops_on_break : ∀ b c st st',
  beval st b = true →
  st =[ c ]=> st' / SBreak →
  st =[ while b do c end ]=> st' / SContinue.
Proof.
  (* 여기를 채우세요 *) Admitted.

Theorem seq_continue : ∀ c₁ c₂ st st' st'',
  st =[ c₁ ]=> st' / SContinue →
  st' =[ c₂ ]=> st'' / SContinue →
  st =[ c₁ ; c₂ ]=> st'' / SContinue.
Proof.
  (* 여기를 채우세요 *) Admitted.

Theorem seq_stops_on_break : ∀ c₁ c₂ st st',
  st =[ c₁ ]=> st' / SBreak →
  st =[ c₁ ; c₂ ]=> st' / SBreak.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 3개, 고급, 선택 (while\_break\_true)
%%%
tag := "Imp-lab480"
number := false
%%%

```coq (links := 77)
Theorem while_break_true : ∀ b c st st',
  st =[ while b do c end ]=> st' / SContinue →
  beval st' b = true →
  ∃ st'', st'' =[ c ]=> st' / SBreak.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 4개, 고급, 선택 (ceval\_deterministic)
%%%
tag := "Imp-lab481"
number := false
%%%

```coq (links := 78)
Theorem ceval_deterministic: ∀ (c:com) st st₁ st₂ s₁ s₂,
     st =[ c ]=> st₁ / s₁ →
     st =[ c ]=> st₂ / s₂ →
     st₁ = st₂ ∧ s₁ = s₂.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 79)
End BreakImp.
```

## 연습문제: 별 4개, 표준, 선택 (add\_for\_loop)
%%%
tag := "Imp-lab482"
number := false
%%%

명령의 언어에 C 스타일의 `for` 루프를 추가하고, `for` 루프의 의미론을 정의하도록 `ceval`의 정의를 갱신한 다음, 이 파일의 모든 증명이 Rocq에서 통과되도록 필요한 곳에 `for` 루프에 대한 경우를 추가하세요.

`for` 루프는 다음을 매개변수로 가져야 합니다. (a) 처음에 실행되는 문, (b) 루프를 계속할지 정하기 위해 루프의 매 반복마다 실행되는 검사, (c) 루프의 각 반복이 끝날 때 실행되는 문, (d) 루프의 본문을 이루는 문. (`for` 루프를 위한 구체적인 Notation을 만드는 것까지 신경 쓸 필요는 없지만, 원한다면 그것도 자유롭게 시도해 보세요.)

```coq
(* 여기를 채우세요 *)
☐
```

```coq
(* 2026-08-24 10:03 *)
```

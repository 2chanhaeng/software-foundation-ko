import VersoManual
import SFVerso
import PLF.Types.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Types: 타입 시스템" =>
%%%
tag := "Types"
file := "Types"
number := false
%%%

다음으로 다룰 큰 주제는 _타입 시스템_, 즉 식을 그 결과의 "모양"에 따라 분류하는 정적 프로그램 분석입니다. 상상할 수 있는 가장 단순한 언어에 타입을 붙인 버전부터 시작해서, 타입과 타이핑 규칙의 기본 개념, 그리고 타입 시스템에 관한 핵심 정리인 _타입 보존(type preservation)_과 _진행(progress)_을 소개하겠습니다. {ref "Stlc"}[Stlc] 장에서는 모든 현대 함수형 프로그래밍 언어(Rocq도 예외가 아닙니다!)의 핵심에 자리한 _단순 타입 람다 계산법(STLC)_으로 넘어갑니다.

```coq (links := 1)
Set Warnings "-notation-overridden,-parsing,-deprecated-hint-without-locality".
From Stdlib Require Import Arith.
From PLF Require Import Maps.
From PLF Require Import Smallstep.
Set Default Goal Selector "!".

Hint Constructors multi : core.
```

# 타입이 있는 산술식
%%%
tag := "Types-lab186"
file := "Typed-Arithmetic-Expressions"
number := false
%%%

타입 시스템 이야기를 시작하기 위해, 늘 그렇듯 아주 작은 장난감 언어부터 살펴봅시다. 이 언어에서는 프로그램이 실행 시간 타입 오류 때문에 잘못될 가능성이 있어야 하므로, {ref "Smallstep"}[Smallstep] 장에서 사용한 상수와 덧셈만 있는 언어보다는 조금 더 복잡한 것이 필요합니다. 데이터의 종류가 하나뿐이면(예를 들어 숫자만 있으면) 너무 단순하지만, 두 종류(숫자와 불리언)만 있어도 흥미로운 이야기를 풀어 가기에 충분합니다.

언어 정의는 전혀 새로울 것이 없습니다.

## 구문
%%%
tag := "Types-lab187"
number := false
%%%

비형식적으로 적은 구문은 다음과 같습니다.

```coq (links := 2)
t ::= true
    | false
    | if t then t else t
    | 0
    | succ t
    | pred t
    | iszero t
```

그리고 형식적으로는 다음과 같습니다.

```coq (links := 3)
Module TM.

Inductive tm : Type :=
  | tru : tm
  | fls : tm
  | ite : tm → tm → tm → tm
  | zro : tm
  | scc : tm → tm
  | prd : tm → tm
  | iszro : tm → tm.

Declare Custom Entry tm.
Declare Scope tm_scope.
Notation "'true'"  := true (at level 1): tm_scope.
Notation "'true'" := (tru) (in custom tm at level 0): tm_scope.
Notation "'false'"  := false (at level 1): tm_scope.
Notation "'false'" := (fls) (in custom tm at level 0): tm_scope.
Notation "<{ e }>" := e (e custom tm at level 99): tm_scope.
Notation "( x )" := x (in custom tm, x at level 99): tm_scope.
Notation "x" := x (in custom tm at level 0, x constr at level 0): tm_scope.
Notation "'0'" := (zro) (in custom tm at level 0): tm_scope.
Notation "'0'"  := 0 (at level 1): tm_scope.
Notation "'succ' x" := (scc x) (in custom tm at level 90, x custom tm at level 80): tm_scope.
Notation "'pred' x" := (prd x) (in custom tm at level 90, x custom tm at level 80): tm_scope.
Notation "'iszero' x" := (iszro x) (in custom tm at level 80, x custom tm at level 70): tm_scope.
Notation "'if' c 'then' t 'else' e" := (ite c t e)
                 (in custom tm at level 90, c custom tm at level 80,
                  t custom tm at level 80, e custom tm at level 80): tm_scope.
Local Open Scope tm_scope.
```

_값_은 `true`, `false`, 그리고 숫자 값들입니다...

```coq (links := 4)
Inductive bvalue : tm → Prop :=
  | bv_true : bvalue <{ true }>
  | bv_false : bvalue <{ false }>.

Inductive nvalue : tm → Prop :=
  | nv_0 : nvalue <{ 0 }>
  | nv_succ : ∀ t, nvalue t → nvalue <{ succ t }>.

Definition value (t : tm) := bvalue t ∨ nvalue t.

Hint Constructors bvalue nvalue : core.
Hint Unfold value : core.
```

## 연산 의미론
%%%
tag := "Types-lab188"
number := false
%%%

먼저 단일 단계 관계를 비형식적으로 적으면 다음과 같고...

```
------------------------------  (ST_IfTrue)
if true then t₁ else t₂ --> t₁
```

```
-------------------------------  (ST_IfFalse)
if false then t₁ else t₂ --> t₂
```

```
                   t₁ --> t₁'
------------------------------------------------  (ST_If)
if t₁ then t₂ else t₃ --> if t₁' then t₂ else t₃
```

```
     t₁ --> t₁'
--------------------  (ST_Succ)
succ t₁ --> succ t₁'
```

```
------------  (ST_Pred0)
pred 0 --> 0
```

```
  numeric value v
-------------------  (ST_PredSucc)
pred (succ v) --> v
```

```
     t₁ --> t₁'
--------------------  (ST_Pred)
pred t₁ --> pred t₁'
```

```
-----------------  (ST_IsZero0)
iszero 0 --> true
```

```
     numeric value v
-------------------------  (ST_IsZeroSucc)
iszero (succ v) --> false
```

```
       t₁ --> t₁'
------------------------  (ST_IsZero)
iszero t₁ --> iszero t₁'
```

... 형식적으로는 다음과 같습니다.

```coq (links := 5)
Reserved Notation "t '-->' t'" (at level 40).

Inductive step : tm → tm → Prop :=
  | ST_IfTrue : ∀ t₁ t₂,
      <{ if true then t₁ else t₂ }> --> t₁
  | ST_IfFalse : ∀ t₁ t₂,
      <{ if false then t₁ else t₂ }> --> t₂
  | ST_If : ∀ c c' t₂ t₃,
      c --> c' →
      <{ if c then t₂ else t₃ }> --> <{ if c' then t₂ else t₃ }>
  | ST_Succ : ∀ t₁ t₁',
      t₁ --> t₁' →
      <{ succ t₁ }> --> <{ succ t₁' }>
  | ST_Pred0 :
      <{ pred 0 }> --> <{ 0 }>
  | ST_PredSucc : ∀ v,
      nvalue v →
      <{ pred (succ v) }> --> v
  | ST_Pred : ∀ t₁ t₁',
      t₁ --> t₁' →
      <{ pred t₁ }> --> <{ pred t₁' }>
  | ST_IsZero0 :
      <{ iszero 0 }> --> <{ true }>
  | ST_IsZeroSucc : ∀ v,
       nvalue v →
      <{ iszero (succ v) }> --> <{ false }>
  | ST_IsZero : ∀ t₁ t₁',
      t₁ --> t₁' →
      <{ iszero t₁ }> --> <{ iszero t₁' }>

where "t '-->' t'" := (step t t').

Hint Constructors step : core.
```

`ST_PredSucc`와 `ST_IszeroSucc`에 있는 `nvalue` 조건은 결정성을 위해 필요합니다(아래의 선택 연습문제에서 증명합니다).

`step` 관계는 한 단계 진행하는 식이 전체적으로 말이 되는지는 신경 쓰지 않는다는 점에 주목하세요. 단지 _다음_ 축약 단계의 연산이 올바른 종류의 피연산자에 적용되는지만 확인합니다. 예를 들어 `succ` `true`라는 항은 한 단계 진행할 수 없지만, 거의 그만큼 뻔히 터무니없는 항인

```coq (links := 6)
succ (if true then true else true)
```

는 (막히기 전에 한 번) 한 단계 진행할 수 있습니다.

## 정규형과 값
%%%
tag := "Types-lab189"
number := false
%%%

이 `step` 관계에서 처음으로 눈여겨볼 흥미로운 점은 {ref "Smallstep"}[Smallstep] 장의 강한 진행 정리가 여기서는 성립하지 않는다는 것입니다. 즉 정규형이지만(한 단계 진행할 수 없지만) 값은 아닌(가능한 "축약 결과"에 대한 우리의 정의에 포함되지 않는) 항이 있습니다.

이런 항을 _막힌_ 항이라고 합니다.

```coq (links := 7)
Notation step_normal_form := (normal_form step).

Definition stuck (t : tm) : Prop :=
  step_normal_form t ∧ ¬ value t.

Hint Unfold stuck : core.
```

### 연습문제: 별 2개, 표준 (some\_term\_is\_stuck)
%%%
tag := "Types-lab190"
number := false
%%%

```coq (links := 8)
Example some_term_is_stuck :
  ∃ t, stuck t.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

이 언어에서 값과 정규형이 같은 것은 _아니지만_, 그래도 값의 집합은 정규형 집합의 부분집합입니다.

이 사실이 중요한 이유는, 어떤 값이 여전히 한 단계 진행할 수 있도록 실수로 정의하지 않았음을 보여 주기 때문입니다.

### 연습문제: 별 3개, 표준 (value\_is\_nf)
%%%
tag := "Types-lab191"
number := false
%%%

```coq (links := 9)
Lemma value_is_nf : ∀ t,
  value t → step_normal_form t.
Proof.
  (* 여기를 채우세요 *) Admitted.
```

(힌트: 이 증명을 진행하다 보면 숫자 값이라고 알려진 항에 대해 추론하기 위해 귀납법을 써야 하는 지점에 이르게 됩니다. 이 귀납법은 항 자체에 대해 할 수도 있고, 그 항이 숫자 값이라는 증거에 대해 할 수도 있습니다. 어느 쪽으로도 증명은 되지만, 한쪽이 다른 쪽보다 꽤 짧다는 것을 알게 될 것입니다. 연습을 위해 두 방법 모두로 증명을 완성해 보세요.) ☐

### 연습문제: 별 3개, 표준, 선택 (step\_deterministic)
%%%
tag := "Types-lab192"
number := false
%%%

`value_is_nf`를 사용해 `step` 관계도 결정적임을 보이세요.

```coq (links := 10)
Theorem step_deterministic:
  deterministic step.
Proof with eauto.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 타이핑
%%%
tag := "Types-lab193"
number := false
%%%

다음으로 중요한 관찰은, 이 언어에 막힌 항이 있기는 하지만 그런 항은 언제나 터무니없는 것들, 즉 불리언과 숫자를 우리가 애초에 의미를 부여하고 _싶지도_ 않은 방식으로 뒤섞은 것들이라는 점입니다. 항을 그 최종 결과의 타입(숫자 또는 불리언)과 연관 짓는 _타이핑 관계_를 정의하면 이런 타입이 잘못된 항을 쉽게 배제할 수 있습니다.

```coq (links := 11)
Inductive ty : Type :=
  | Bool : ty
  | Nat : ty.
```

비형식적 표기법에서 타이핑 관계는 흔히 `|--` `t` ∈ `T`로 쓰고 "`t`는 타입 `T`를 가진다"라고 읽습니다. `|--` 기호는 "턴스타일(turnstile)"이라고 부릅니다. 뒤에서는 턴스타일 왼쪽에 하나 이상의 "문맥" 인자를 추가로 적는, 더 풍부한 타이핑 관계를 보게 됩니다. 지금은 문맥이 항상 비어 있습니다.

```
---------------  (T_True)
|-- true ∈ Bool
```

```
----------------  (T_False)
|-- false ∈ Bool
```

```
|-- t₁ ∈ Bool    |-- t₂ ∈ T    |-- t₃ ∈ T
-----------------------------------------  (T_If)
      |-- if t₁ then t₂ else t₃ ∈ T
```

```
-----------  (T_0)
|-- 0 ∈ Nat
```

```
  |-- t₁ ∈ Nat
-----------------  (T_Succ)
|-- succ t₁ ∈ Nat
```

```
  |-- t₁ ∈ Nat
-----------------  (T_Pred)
|-- pred t₁ ∈ Nat
```

```
    |-- t₁ ∈ Nat
--------------------  (T_IsZero)
|-- iszero t₁ ∈ Bool
```

```coq (links := 12)
Inductive has_type : tm → ty → Prop :=
  | T_True :
       <{ |-- true \in Bool }>
  | T_False :
       <{ |-- false \in Bool }>
  | T_If : ∀ t₁ t₂ t₃ T,
       <{ |-- t₁ \in Bool }> →
       <{ |-- t₂ \in T }> →
       <{ |-- t₃ \in T }> →
       <{ |-- if t₁ then t₂ else t₃ \in T }>
  | T_0 :
       <{ |-- 0 \in Nat }>
  | T_Succ : ∀ t₁,
       <{ |-- t₁ \in Nat }> →
       <{ |-- succ t₁ \in Nat }>
  | T_Pred : ∀ t₁,
       <{ |-- t₁ \in Nat }> →
       <{ |-- pred t₁ \in Nat }>
  | T_Iszero : ∀ t₁,
       <{ |-- t₁ \in Nat }> →
       <{ |-- iszero t₁ \in Bool }>

where "<{ '|--' t '∈' T }>" := (has_type t T).

Hint Constructors has_type : core.

Example has_type_1 :
  <{ |-- if false then 0 else (succ 0) \in Nat }>.
Proof.
  apply T_If.
  - apply T_False.
  - apply T_0.
  - apply T_Succ. apply T_0.
Qed.
```

(타이핑 관계의 생성자를 모두 힌트 데이터베이스에 넣어 두었으므로, 실제로는 `auto` 택틱이 이 증명을 자동으로 찾아낼 수 있습니다.)

타이핑 관계가 _보수적인_(또는 _정적인_) 근사라는 점을 깨닫는 것이 중요합니다. 타이핑 관계는 항이 축약될 때 무슨 일이 일어나는지는 고려하지 않습니다. 특히 항의 정규형의 타입을 계산하지 않습니다.

```coq (links := 13)
Example not_has_type :
  ¬ <{ |-- if false then 0 else true \in Bool }>.
Proof.
  intros Contra. solve_by_inverts 2. Qed.

Example not_has_type' :
  ¬ <{ |-- if iszero (succ 0) then succ false else true \in Bool }>.
Proof.
  intros Contra. solve_by_inverts 2. Qed.
```

### 연습문제: 별 1개, 표준, 선택 (succ\_hastype\_nat\_\_hastype\_nat)
%%%
tag := "Types-lab194"
number := false
%%%

```coq (links := 14)
Example succ_hastype_nat__hastype_nat : ∀ t,
  <{ |--  succ t \in Nat }> →
  <{ |-- t \in Nat }>.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 정준형
%%%
tag := "Types-lab195"
number := false
%%%

다음 두 보조정리는 불리언 값과 숫자 값의 정의가 타이핑 관계와 일치한다는 근본적인 사실을 담고 있습니다.

```coq (links := 15)
Lemma bool_canonical : ∀ t,
  <{ |-- t \in Bool }> → value t → bvalue t.
Proof.
  intros t HT [Hb | Hn].
  - assumption.
  - destruct Hn as [ | Hs].
    + inversion HT.
    + inversion HT.
Qed.

Lemma nat_canonical : ∀ t,
  <{ |-- t \in Nat }> → value t → nvalue t.
Proof.
  intros t HT [Hb | Hn].
  - inversion Hb; subst; inversion HT.
  - assumption.
Qed.
```

## 진행
%%%
tag := "Types-lab196"
number := false
%%%

타이핑 관계에는 결정적으로 중요한 성질이 두 가지 있습니다.

첫째는 타입이 올바른 정규형은 막혀 있지 않다는 것입니다. 거꾸로 말하면, 항의 타입이 올바르다면 그 항은 값이거나 적어도 한 단계 진행할 수 있습니다. 이 성질을 _진행_이라고 합니다.

### 연습문제: 별 3개, 표준 (finish\_progress)
%%%
tag := "Types-lab197"
number := false
%%%

```coq (links := 16)
Theorem progress : ∀ t T,
  <{ |-- t \in T }> →
  value t ∨ ∃ t', t --> t'.
```

`progress` 성질의 형식적 증명을 완성하세요. (시작하기 전에 다음 연습문제에서 미리 제시한 비형식적 증명 부분을 꼭 이해하고 넘어가세요. 시간을 많이 아낄 수 있습니다.)

```coq (links := 17)
Proof.
  intros t T HT.
  induction HT; auto.
  (* T_True나 T_False처럼 명백히 값인 경우는
     auto가 곧바로 해치웁니다 *)
  - (* T_If *)
    right. destruct IHHT1.
    + (* t1이 값인 경우 *)
    apply (bool_canonical t₁ HT₁) in H.
    destruct H.
      × ∃ t₂. auto.
      × ∃ t₃. auto.
    + (* t1이 한 단계 진행할 수 있는 경우 *)
      destruct H as [t₁' H₁].
      ∃ <{ if t₁' then t₂ else t₃ }>. auto.
  (* 여기를 채우세요 *) Admitted.
```

☐

### 연습문제: 별 3개, 고급, 선택 (finish\_progress\_informal)
%%%
tag := "Types-lab198"
number := false
%%%

이에 대응하는 비형식적 증명을 완성하세요.

_정리_: `|--` `t` ∈ `T`이면, `t`는 값이거나, 아니면 어떤 `t'`에 대해 `t` `-->` `t'`입니다.

_증명_: `|--` `t` ∈ `T`의 유도에 대한 귀납법으로 증명합니다.

* 유도의 마지막 규칙이 `T_If`이면 `t` `=` `if` `t₁` `then` `t₂` `else` `t₃`이고, `|--` `t₁` ∈ `Bool`, `|--` `t₂` ∈ `T`, `|--` `t₃` ∈ `T`입니다. 귀납 가설에 의해 `t₁`은 값이거나, 아니면 `t₁`이 어떤 `t₁'`으로 한 단계 진행할 수 있습니다.

  * `t₁`이 값이면, 정준형 보조정리들과 `|--` `t₁` ∈ `Bool`이라는 사실로부터 `t₁`이 `bvalue`임을, 즉 `true`이거나 `false`임을 알 수 있습니다. `t₁` `=` `true`이면 `ST_IfTrue`에 의해 `t`는 `t₂`로 한 단계 진행하고, `t₁` `=` `false`이면 `ST_IfFalse`에 의해 `t`는 `t₃`로 한 단계 진행합니다. 어느 쪽이든 `t`는 한 단계 진행할 수 있으며, 이것이 바로 보이려던 것입니다.

  * `t₁` 자체가 한 단계 진행할 수 있다면, `ST_If`에 의해 `t`도 한 단계 진행할 수 있습니다.

* `(* 여기를 채우세요 *)`

```coq (links := 18)
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_finish_progress_informal : option (nat×string) := None.
☐
```

이 정리는 _모든_ 정규형이 값이었던 {ref "Smallstep"}[Smallstep] 장의 강한 진행 정리보다 더 흥미롭습니다. 여기서는 항이 막힐 수 있지만, 그것은 항의 타입이 잘못된 경우뿐입니다.

## 타입 보존
%%%
tag := "Types-lab199"
number := false
%%%

타이핑의 두 번째 핵심 성질은, 타입이 올바른 항이 한 단계 진행하면 그 결과도 (같은 타입의) 타입이 올바른 항이라는 것입니다.

### 연습문제: 별 2개, 표준 (finish\_preservation)
%%%
tag := "Types-lab200"
number := false
%%%

```coq (links := 19)
Theorem preservation : ∀ t t' T,
  <{ |-- t \in T }> →
  t --> t' →
  <{ |-- t' \in T }>.
```

`preservation` 성질의 형식적 증명을 완성하세요. (이번에도 먼저 다음 연습문제의 비형식적 증명 조각을 꼭 이해하고 넘어가세요.)

```coq (links := 20)
Proof.
  intros t t' T HT HE.
  generalize dependent t'.
  induction HT;
    (* 모든 경우에 몇 가지를 도입해야 하고... *)
       intros t' HE;
    (* 불가능한 경우 여러 개를 한꺼번에 처리할 수 있습니다... *)
       try solve_by_invert.
    - (* T_If *) inversion HE; subst; clear HE.
      + (* ST_IFTrue *) assumption.
      + (* ST_IfFalse *) assumption.
      + (* ST_If *) apply T_If; try assumption.
        apply IHHT1; assumption.
    (* 여기를 채우세요 *) Admitted.
```

☐

### 연습문제: 별 3개, 고급, 선택 (finish\_preservation\_informal)
%%%
tag := "Types-lab201"
number := false
%%%

다음 비형식적 증명을 완성하세요.

_정리_: `|--` `t` ∈ `T`이고 `t` `-->` `t'`이면, `|--` `t'` ∈ `T`입니다.

_증명_: `|--` `t` ∈ `T`의 유도에 대한 귀납법으로 증명합니다.

* 유도의 마지막 규칙이 `T_If`이면 `t` `=` `if` `t₁` `then` `t₂` `else` `t₃`이고, `|--` `t₁` ∈ `Bool`, `|--` `t₂` ∈ `T`, `|--` `t₃` ∈ `T`입니다.

  작은 걸음 축약 관계의 규칙들을 살펴보고 `t`가 `if` `...` 꼴이라는 점을 떠올리면, `t` `-->` `t'`을 증명하는 데 쓰였을 수 있는 규칙은 `ST_IfTrue`, `ST_IfFalse`, `ST_If`뿐임을 알 수 있습니다.

  * 마지막 규칙이 `ST_IfTrue`였다면 `t'` `=` `t₂`입니다. 그런데 `|--` `t₂` ∈ `T`임을 알고 있으므로 증명이 끝납니다.

  * 마지막 규칙이 `ST_IfFalse`였다면 `t'` `=` `t₃`입니다. 그런데 `|--` `t₃` ∈ `T`임을 알고 있으므로 증명이 끝납니다.

  * 마지막 규칙이 `ST_If`였다면 `t'` `=` `if` `t₁'` `then` `t₂` `else` `t₃`이고, 여기서 `t₁` `-->` `t₁'`입니다. `|--` `t₁` ∈ `Bool`임을 알고 있으므로, 귀납 가설에 의해 `|--` `t₁'` ∈ `Bool`입니다. 그러면 `T_If` 규칙에 의해 원하던 대로 `|--` `if` `t₁'` `then` `t₂` `else` `t₃` ∈ `T`를 얻습니다.

* `(* 여기를 채우세요 *)`

```coq (links := 21)
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_finish_preservation_informal : option (nat×string) := None.
☐
```

### 연습문제: 별 3개, 표준 (preservation\_alternate\_proof)
%%%
tag := "Types-lab202"
number := false
%%%

이번에는 같은 성질을 타이핑 유도가 아니라 _평가_ 유도에 대한 귀납법으로 다시 증명하세요. 먼저 위 증명들의 처음 몇 줄을 주의 깊게 읽고 생각해 보면서, 각 줄이 무슨 일을 하는지 확실히 이해하세요. 이 증명의 준비 과정은 비슷하지만 완전히 같지는 않습니다.

```coq (links := 22)
Theorem preservation' : ∀ t t' T,
  <{ |-- t \in T }> →
  t --> t' →
  <{ |-- t' \in T }>.
Proof with eauto.
  (* 여기를 채우세요 *) Admitted.
☐
```

보존 정리는 흔히 _주어 축약(subject reduction)_이라고도 부릅니다. 타이핑 관계의 "주어"가 축약될 때 무슨 일이 일어나는지 알려 주기 때문입니다. 이 용어는 타이핑 진술을 하나의 문장으로 보고, 항을 주어로, 타입을 술어로 생각하는 데서 나왔습니다.

## 타입 건전성
%%%
tag := "Types-lab203"
number := false
%%%

진행과 보존을 합치면, 타입이 올바른 항은 결코 막힌 상태에 이를 수 없음을 알 수 있습니다.

```coq (links := 23)
Definition multistep := (multi step).
Notation "t₁ '-->*' t₂" := (multistep t₁ t₂) (at level 40).

Corollary soundness : ∀ t t' T,
  <{ |-- t \in T }> →
  t -->* t' →
  ~(stuck t').
Proof.
  intros t t' T HT P. induction P; intros [R S].
  - apply progress in HT. destruct HT; auto.
  - apply IHP.
    + apply preservation with (t := x); auto.
    + unfold stuck. split; auto.
Qed.
```

## 추가 연습문제
%%%
tag := "Types-lab204"
number := false
%%%

### 연습문제: 별 3개, 표준, 특히 유용 (subject\_expansion)
%%%
tag := "Types-lab205"
number := false
%%%

주어 축약 성질을 보고 나면, 그 반대 성질인 주어 _확장(expansion)_도 성립하는지 궁금해질 수 있습니다. 즉 `t` `-->` `t'`이고 `|--` `t'` ∈ `T`이면 언제나 `|--` `t` ∈ `T`일까요? 그렇다면 증명하세요. 그렇지 않다면 반례를 드세요.

`(* 여기를 채우세요 *)`

```coq (links := 24)
Theorem subject_expansion:
  (∀ t t' T, t --> t' ∧ <{ |-- t' \in T }> → <{ |-- t \in T }>)
  ∨
  ¬ (∀ t t' T, t --> t' ∧ <{ |-- t' \in T }> → <{ |-- t \in T }>).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준 (variation1)
%%%
tag := "Types-lab206"
number := false
%%%

타이핑 관계에 다음과 같은 새 규칙을 추가한다고 합시다.

```coq
| T_SuccBool : ∀ t,
     <{ |-- t \in Bool }> →
     <{ |--  succ t \in Bool }>
```

이 규칙이 있을 때 다음 성질 중 어떤 것이 여전히 참일까요? 각 성질에 대해 "여전히 참" 또는 "거짓이 됨"이라고 적으세요. 거짓이 되는 성질에는 반례를 드세요.

* `step`의 결정성 `(* 여기를 채우세요 *)`

* 진행 `(* 여기를 채우세요 *)`

* 보존 `(* 여기를 채우세요 *)`

```coq (links := 25)
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_variation1 : option (nat×string) := None.
☐
```

### 연습문제: 별 2개, 표준 (variation2)
%%%
tag := "Types-lab207"
number := false
%%%

이번에는 그 대신 `step` 관계에 다음과 같은 새 규칙을 추가한다고 합시다.

```coq
| ST_Funny1 : ∀ t₂ t₃,
     (<{ if true then t₂ else t₃ }>) --> t₃
```

이 규칙이 있을 때 위의 성질 중 어떤 것이 거짓이 될까요? 거짓이 되는 성질마다 반례를 드세요. `(* 여기를 채우세요 *)`

```coq (links := 26)
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_variation2 : option (nat×string) := None.
☐
```

### 연습문제: 별 2개, 표준, 선택 (variation3)
%%%
tag := "Types-lab208"
number := false
%%%

이번에는 그 대신 다음 규칙을 추가한다고 합시다.

```coq
| ST_Funny2 : ∀ t₁ t₂ t₂' t₃,
     t₂ --> t₂' →
     (<{ if t₁ then t₂ else t₃ }>) --> (<{ if t₁ then t₂' else t₃ }>)
```

이 규칙이 있을 때 위의 성질 중 어떤 것이 거짓이 될까요? 거짓이 되는 성질마다 반례를 드세요. `(* 여기를 채우세요 *)`

☐

### 연습문제: 별 2개, 표준, 선택 (variation4)
%%%
tag := "Types-lab209"
number := false
%%%

이번에는 그 대신 다음 규칙을 추가한다고 합시다.

```coq
| ST_Funny3 :
    (<{pred false}>) --> (<{ pred (pred false)}>)
```

이 규칙이 있을 때 위의 성질 중 어떤 것이 거짓이 될까요? 거짓이 되는 성질마다 반례를 드세요. `(* 여기를 채우세요 *)`

☐

### 연습문제: 별 2개, 표준, 선택 (variation5)
%%%
tag := "Types-lab210"
number := false
%%%

이번에는 그 대신 다음 규칙을 추가한다고 합시다.

```coq
| T_Funny4 :
      |-- <{ 0 }> \in Bool
```

이 규칙이 있을 때 위의 성질 중 어떤 것이 거짓이 될까요? 거짓이 되는 성질마다 반례를 드세요. `(* 여기를 채우세요 *)`

☐

### 연습문제: 별 2개, 표준, 선택 (variation6)
%%%
tag := "Types-lab211"
number := false
%%%

이번에는 그 대신 다음 규칙을 추가한다고 합시다.

```coq
| T_Funny5 :
      |--  pred 0 }> \in Bool
```

이 규칙이 있을 때 위의 성질 중 어떤 것이 거짓이 될까요? 거짓이 되는 성질마다 반례를 드세요. `(* 여기를 채우세요 *)`

☐

### 연습문제: 별 3개, 표준, 선택 (more\_variations)
%%%
tag := "Types-lab212"
number := false
%%%

위와 같은 식으로 여러분만의 연습문제를 만들어 보세요. 성질을 골라서 깨뜨리는 방법, 즉 성질 중 하나만 깨뜨리고 나머지는 그대로 두도록 정의를 바꾸는 방법을 찾아보세요.

```coq
(* 여기를 채우세요 *)
☐
```

### 연습문제: 별 1개, 표준 (remove\_pred0)
%%%
tag := "Types-lab213"
number := false
%%%

축약 규칙 `ST_Pred0`은 조금 직관에 어긋납니다. `0`의 직전 수(predecessor)를 `0`으로 정의하기보다는 정의되지 않은 것으로 두는 편이 더 자연스럽다고 느낄 수도 있습니다. `step`의 정의에서 이 규칙을 그냥 제거하는 것만으로 그렇게 만들 수 있을까요? 그렇게 하면 다른 곳에 어떤 문제가 생길까요?

`(* 여기를 채우세요 *)`

```coq (links := 27)
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_remove_pred0  : option (nat×string) := None.
☐
```

### 연습문제: 별 4개, 고급 (prog\_pres\_bigstep)
%%%
tag := "Types-lab214"
number := false
%%%

평가 관계가 큰 걸음 방식으로 정의되어 있다고 합시다. 진행 성질과 보존 성질에 적절히 대응하는 성질을 진술하세요. (증명할 필요는 없습니다.)

여러분이 진술한 두 성질에 어떤 한계가 있는지 보이나요? 종료하지 않는 프로그램도 허용하나요? 보존과 진행을 진술할 때 작은 걸음 의미론을 선호하는 이유는 무엇일까요?

`(* 여기를 채우세요 *)`

```coq (links := 28)
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_prog_pres_bigstep : option (nat×string) := None.
☐
```

```coq (links := 29)
End TM.

(* 2026-08-24 09:57 *)
```

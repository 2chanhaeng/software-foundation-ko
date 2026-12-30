// Types: 타입 시스템: 이 판의 몫. 본문은 /common/plf/types.typ에 있고, 이 파일은 이 판의 레이블(ids),
// 이 판만의 블록(parts)을 줍니다 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/plf/types.typ": types
#show: chapter
#let linked = link-table(read("types.links.tsv"))

#let ids = (
  "Types": <plf-Types>,
  "타입이 있는 산술식": <plf-Types-lab186>,
  "구문": <plf-Types-lab187>,
  "연산 의미론": <plf-Types-lab188>,
  "정규형과 값": <plf-Types-lab189>,
  "타이핑": <plf-Types-lab193>,
  "진행": <plf-Types-lab196>,
  "타입 보존": <plf-Types-lab199>,
  "타입 건전성": <plf-Types-lab203>,
  "Smallstep": <plf-Smallstep>,
)

#let parts = (
  // Types
  "Types 1": [
다음으로 다룰 큰 주제는 _타입 시스템_, 즉 식을 그 결과의 "모양"에 따라 분류하는 정적 프로그램 분석입니다. 상상할 수 있는 가장 단순한 언어에 타입을 붙인 버전부터 시작해서, 타입과 타이핑 규칙의 기본 개념, 그리고 타입 시스템에 관한 핵심 정리인 _타입 보존(type preservation)_과 _진행(progress)_을 소개하겠습니다. #link(<plf-Stlc>)[Stlc] 장에서는 모든 현대 함수형 프로그래밍 언어(Rocq도 예외가 아닙니다!)의 핵심에 자리한 _단순 타입 람다 계산법(STLC)_으로 넘어갑니다.

#linked(1)[```coq
Set Warnings "-notation-overridden,-parsing,-deprecated-hint-without-locality".
From Stdlib Require Import Arith.
From PLF Require Import Maps.
From PLF Require Import Smallstep.
Set Default Goal Selector "!".

Hint Constructors multi : core.
```]
],
  // 타입이 있는 산술식
  "타입이 있는 산술식 1": [
타입 시스템 이야기를 시작하기 위해, 늘 그렇듯 아주 작은 장난감 언어부터 살펴봅시다. 이 언어에서는 프로그램이 실행 시간 타입 오류 때문에 잘못될 가능성이 있어야 하므로, #link(<plf-Smallstep>)[Smallstep] 장에서 사용한 상수와 덧셈만 있는 언어보다는 조금 더 복잡한 것이 필요합니다. 데이터의 종류가 하나뿐이면(예를 들어 숫자만 있으면) 너무 단순하지만, 두 종류(숫자와 불리언)만 있어도 흥미로운 이야기를 풀어 가기에 충분합니다.
],
  // 구문
  "tm": [
비형식적으로 적은 구문은 다음과 같습니다.

#linked(2)[```coq
t ::= true
    | false
    | if t then t else t
    | 0
    | succ t
    | pred t
    | iszero t
```]

그리고 형식적으로는 다음과 같습니다.

#linked(3)[```coq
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
```]

_값_은 `true`, `false`, 그리고 숫자 값들입니다\...

#linked(4)[```coq
Inductive bvalue : tm → Prop :=
  | bv_true : bvalue <{ true }>
  | bv_false : bvalue <{ false }>.

Inductive nvalue : tm → Prop :=
  | nv_0 : nvalue <{ 0 }>
  | nv_succ : ∀ t, nvalue t → nvalue <{ succ t }>.

Definition value (t : tm) := bvalue t ∨ nvalue t.

Hint Constructors bvalue nvalue : core.
Hint Unfold value : core.
```]
],
  // 연산 의미론
  "step": [
먼저 단일 단계 관계를 비형식적으로 적으면 다음과 같고\...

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

\... 형식적으로는 다음과 같습니다.

#linked(5)[```coq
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
```]

`ST_PredSucc`와 `ST_IszeroSucc`에 있는 `nvalue` 조건은 결정성을 위해 필요합니다(아래의 선택 연습문제에서 증명합니다).
],
  "연산 의미론 1": linked(6)[```coq
succ (if true then true else true)
```],
  // 정규형과 값
  "stuck": [
#linked(7)[```coq
Notation step_normal_form := (normal_form step).

Definition stuck (t : tm) : Prop :=
  step_normal_form t ∧ ¬ value t.

Hint Unfold stuck : core.
```]

==== 연습문제: 별 2개, 표준 (some\_term\_is\_stuck) <plf-Types-lab190>

#linked(8)[```coq
Example some_term_is_stuck :
  ∃ t, stuck t.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]
],
  "value_is_nf": [
==== 연습문제: 별 3개, 표준 (value\_is\_nf) <plf-Types-lab191>

#linked(9)[```coq
Lemma value_is_nf : ∀ t,
  value t → step_normal_form t.
Proof.
  (* 여기를 채우세요 *) Admitted.
```]

(힌트: 이 증명을 진행하다 보면 숫자 값이라고 알려진 항에 대해 추론하기 위해 귀납법을 써야 하는 지점에 이르게 됩니다. 이 귀납법은 항 자체에 대해 할 수도 있고, 그 항이 숫자 값이라는 증거에 대해 할 수도 있습니다. 어느 쪽으로도 증명은 되지만, 한쪽이 다른 쪽보다 꽤 짧다는 것을 알게 될 것입니다. 연습을 위해 두 방법 모두로 증명을 완성해 보세요.) ☐

==== 연습문제: 별 3개, 표준, 선택 (step\_deterministic) <plf-Types-lab192>

`value_is_nf`를 사용해 `step` 관계도 결정적임을 보이세요.

#linked(10)[```coq
Theorem step_deterministic:
  deterministic step.
Proof with eauto.
  (* 여기를 채우세요 *) Admitted.
☐
```]
],
  // 타이핑
  "ty": [
#linked(11)[```coq
Inductive ty : Type :=
  | Bool : ty
  | Nat : ty.
```]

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

#linked(12)[```coq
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
```]

(타이핑 관계의 생성자를 모두 힌트 데이터베이스에 넣어 두었으므로, 실제로는 `auto` 택틱이 이 증명을 자동으로 찾아낼 수 있습니다.)
],
  "not_has_type": [
#linked(13)[```coq
Example not_has_type :
  ¬ <{ |-- if false then 0 else true \in Bool }>.
Proof.
  intros Contra. solve_by_inverts 2. Qed.

Example not_has_type' :
  ¬ <{ |-- if iszero (succ 0) then succ false else true \in Bool }>.
Proof.
  intros Contra. solve_by_inverts 2. Qed.
```]

==== 연습문제: 별 1개, 표준, 선택 (succ\_hastype\_nat\_\_hastype\_nat) <plf-Types-lab194>

#linked(14)[```coq
Example succ_hastype_nat__hastype_nat : ∀ t,
  <{ |--  succ t \in Nat }> →
  <{ |-- t \in Nat }>.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 정준형 <plf-Types-lab195>

다음 두 보조정리는 불리언 값과 숫자 값의 정의가 타이핑 관계와 일치한다는 근본적인 사실을 담고 있습니다.

#linked(15)[```coq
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
```]
],
  // 진행
  "progress": [
==== 연습문제: 별 3개, 표준 (finish\_progress) <plf-Types-lab197>

#linked(16)[```coq
Theorem progress : ∀ t T,
  <{ |-- t \in T }> →
  value t ∨ ∃ t', t --> t'.
```]
],
  "연습문제 finish_progress": body => body,
  "progress 2": none,
  "진행 1": [
#linked(17)[```coq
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
```]

☐

==== 연습문제: 별 3개, 고급, 선택 (finish\_progress\_informal) <plf-Types-lab198>
],
  "연습문제 finish_progress_informal": body => body,
  "진행 2": [
- `t₁`이 값이면, 정준형 보조정리들과 `|--` `t₁` ∈ `Bool`이라는 사실로부터 `t₁`이 `bvalue`임을, 즉 `true`이거나 `false`임을 알 수 있습니다. `t₁` `=` `true`이면 `ST_IfTrue`에 의해 `t`는 `t₂`로 한 단계 진행하고, `t₁` `=` `false`이면 `ST_IfFalse`에 의해 `t`는 `t₃`로 한 단계 진행합니다. 어느 쪽이든 `t`는 한 단계 진행할 수 있으며, 이것이 바로 보이려던 것입니다.
],
  "진행 3": [
- `(* 여기를 채우세요 *)`
],
  "manual_grade_for_finish_progress_informal": linked(18)[```coq
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_finish_progress_informal : option (nat×string) := None.
☐
```],
  "진행 4": none,
  // 타입 보존
  "preservation": [
==== 연습문제: 별 2개, 표준 (finish\_preservation) <plf-Types-lab200>

#linked(19)[```coq
Theorem preservation : ∀ t t' T,
  <{ |-- t \in T }> →
  t --> t' →
  <{ |-- t' \in T }>.
```]
],
  "연습문제 finish_preservation": body => body,
  "preservation 2": none,
  "타입 보존 1": [
#linked(20)[```coq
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
```]

☐

==== 연습문제: 별 3개, 고급, 선택 (finish\_preservation\_informal) <plf-Types-lab201>
],
  "연습문제 finish_preservation_informal": body => body,
  "타입 보존 2": [
_정리_: `|--` `t` ∈ `T`이고 `t` `-->` `t'`이면, `|--` `t'` ∈ `T`입니다.
],
  "타입 보존 3": [
- 마지막 규칙이 `ST_If`였다면 `t'` `=` `if` `t₁'` `then` `t₂` `else` `t₃`이고, 여기서 `t₁` `-->` `t₁'`입니다. `|--` `t₁` ∈ `Bool`임을 알고 있으므로, 귀납 가설에 의해 `|--` `t₁'` ∈ `Bool`입니다. 그러면 `T_If` 규칙에 의해 원하던 대로 `|--` `if` `t₁'` `then` `t₂` `else` `t₃` ∈ `T`를 얻습니다.
],
  "타입 보존 4": [
- `(* 여기를 채우세요 *)`
],
  "manual_grade_for_finish_preservation_informal": [
#linked(21)[```coq
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_finish_preservation_informal : option (nat×string) := None.
☐
```]

==== 연습문제: 별 3개, 표준 (preservation\_alternate\_proof) <plf-Types-lab202>
],
  "연습문제 preservation_alternate_proof": body => body,
  "preservation'": none,
  "preservation' 2": linked(22)[```coq
Theorem preservation' : ∀ t t' T,
  <{ |-- t \in T }> →
  t --> t' →
  <{ |-- t' \in T }>.
Proof with eauto.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  // 타입 건전성
  "multistep": [
#linked(23)[```coq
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
```]

=== 추가 연습문제 <plf-Types-lab204>

==== 연습문제: 별 3개, 표준, 특히 유용 (subject\_expansion) <plf-Types-lab205>
],
  "연습문제 subject_expansion": body => body,
  "subject_expansion": none,
  "subject_expansion 2": [
`(* 여기를 채우세요 *)`

#linked(24)[```coq
Theorem subject_expansion:
  (∀ t t' T, t --> t' ∧ <{ |-- t' \in T }> → <{ |-- t \in T }>)
  ∨
  ¬ (∀ t t' T, t --> t' ∧ <{ |-- t' \in T }> → <{ |-- t \in T }>).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 2개, 표준 (variation1) <plf-Types-lab206>
],
  "연습문제 variation1": body => body,
  "타입 건전성 1": ```coq
| T_SuccBool : ∀ t,
     <{ |-- t \in Bool }> →
     <{ |--  succ t \in Bool }>
```,
  "타입 건전성 2": none,
  "manual_grade_for_variation1": [
- `step`의 결정성 `(* 여기를 채우세요 *)`
- 진행 `(* 여기를 채우세요 *)`
- 보존 `(* 여기를 채우세요 *)`

#linked(25)[```coq
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_variation1 : option (nat×string) := None.
☐
```]

==== 연습문제: 별 2개, 표준 (variation2) <plf-Types-lab207>

이번에는 그 대신 `step` 관계에 다음과 같은 새 규칙을 추가한다고 합시다.

```coq
| ST_Funny1 : ∀ t₂ t₃,
     (<{ if true then t₂ else t₃ }>) --> t₃
```

이 규칙이 있을 때 위의 성질 중 어떤 것이 거짓이 될까요? 거짓이 되는 성질마다 반례를 드세요. `(* 여기를 채우세요 *)`

#linked(26)[```coq
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_variation2 : option (nat×string) := None.
☐
```]

==== 연습문제: 별 2개, 표준, 선택 (variation3) <plf-Types-lab208>

이번에는 그 대신 다음 규칙을 추가한다고 합시다.

```coq
| ST_Funny2 : ∀ t₁ t₂ t₂' t₃,
     t₂ --> t₂' →
     (<{ if t₁ then t₂ else t₃ }>) --> (<{ if t₁ then t₂' else t₃ }>)
```

이 규칙이 있을 때 위의 성질 중 어떤 것이 거짓이 될까요? 거짓이 되는 성질마다 반례를 드세요. `(* 여기를 채우세요 *)`

☐

==== 연습문제: 별 2개, 표준, 선택 (variation4) <plf-Types-lab209>

이번에는 그 대신 다음 규칙을 추가한다고 합시다.

```coq
| ST_Funny3 :
    (<{pred false}>) --> (<{ pred (pred false)}>)
```

이 규칙이 있을 때 위의 성질 중 어떤 것이 거짓이 될까요? 거짓이 되는 성질마다 반례를 드세요. `(* 여기를 채우세요 *)`

☐

==== 연습문제: 별 2개, 표준, 선택 (variation5) <plf-Types-lab210>

이번에는 그 대신 다음 규칙을 추가한다고 합시다.

```coq
| T_Funny4 :
      |-- <{ 0 }> \in Bool
```

이 규칙이 있을 때 위의 성질 중 어떤 것이 거짓이 될까요? 거짓이 되는 성질마다 반례를 드세요. `(* 여기를 채우세요 *)`

☐

==== 연습문제: 별 2개, 표준, 선택 (variation6) <plf-Types-lab211>

이번에는 그 대신 다음 규칙을 추가한다고 합시다.

```coq
| T_Funny5 :
      |--  pred 0 }> \in Bool
```

이 규칙이 있을 때 위의 성질 중 어떤 것이 거짓이 될까요? 거짓이 되는 성질마다 반례를 드세요. `(* 여기를 채우세요 *)`

☐

==== 연습문제: 별 3개, 표준, 선택 (more\_variations) <plf-Types-lab212>
],
  "연습문제 more_variations": body => body,
  "manual_grade_for_remove_pred0": [
```coq
(* 여기를 채우세요 *)
☐
```

==== 연습문제: 별 1개, 표준 (remove\_pred0) <plf-Types-lab213>

축약 규칙 `ST_Pred0`은 조금 직관에 어긋납니다. `0`의 직전 수(predecessor)를 `0`으로 정의하기보다는 정의되지 않은 것으로 두는 편이 더 자연스럽다고 느낄 수도 있습니다. `step`의 정의에서 이 규칙을 그냥 제거하는 것만으로 그렇게 만들 수 있을까요? 그렇게 하면 다른 곳에 어떤 문제가 생길까요?

`(* 여기를 채우세요 *)`

#linked(27)[```coq
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_remove_pred0  : option (nat×string) := None.
☐
```]

==== 연습문제: 별 4개, 고급 (prog\_pres\_bigstep) <plf-Types-lab214>
],
  "연습문제 prog_pres_bigstep": body => body,
  "타입 건전성 3": none,
  "manual_grade_for_prog_pres_bigstep": [
여러분이 진술한 두 성질에 어떤 한계가 있는지 보이나요? 종료하지 않는 프로그램도 허용하나요? 보존과 진행을 진술할 때 작은 걸음 의미론을 선호하는 이유는 무엇일까요?

`(* 여기를 채우세요 *)`

#linked(28)[```coq
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_prog_pres_bigstep : option (nat×string) := None.
☐
```]

#linked(29)[```coq
End TM.

(* 2026-08-24 09:57 *)
```]
],
)

#types(..side(ids, parts))

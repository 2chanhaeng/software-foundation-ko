// Smallstep: 작은 걸음 연산 의미론: 이 판의 몫. 본문은 /common/plf/smallstep.typ에 있고, 이 파일은 이 판의 레이블(ids),
// 이 판만의 블록(parts)을 줍니다 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/plf/smallstep.typ": smallstep
#show: chapter
#let linked = link-table(read("smallstep.links.tsv"))

#let ids = (
  "Smallstep": <plf-Smallstep>,
  "장난감 언어": <plf-Smallstep-lab145>,
  "관계": <plf-Smallstep-lab147>,
  "값": <plf-Smallstep-lab148>,
  "강한 진행과 정규형": <plf-Smallstep-lab150>,
  "다단계 축약": <plf-Smallstep-lab160>,
  "예제": <plf-Smallstep-lab161>,
  "다시 보는 정규형": <plf-Smallstep-lab165>,
  "큰 걸음과 작은 걸음의 동치": <plf-Smallstep-lab168>,
)

#let parts = (
  // Smallstep
  "FILL_IN_HERE": [
#linked(1)[```coq
Set Warnings "-notation-overridden".
From Stdlib Require Import Arith.
From Stdlib Require Import EqNat.
From Stdlib Require Import Init.Nat.
From Stdlib Require Import Lia.
From Stdlib Require Import List. Import ListNotations.
From PLF Require Import Maps.
From PLF Require Import Imp.

Definition FILL_IN_HERE := <{True}>.
```]

지금까지 살펴본 평가기들(`aexp`, `bexp`, 명령 등에 대한 평가기)은 "큰 걸음" 스타일로 정식화되어 있었습니다. 즉, 주어진 식이 최종 값으로 어떻게 평가되는지(또는 명령과 저장소가 최종 저장소로 어떻게 평가되는지)를 "한 번의 큰 걸음으로 한꺼번에" 명시했습니다.
],
  "Smallstep 1": [
큰 걸음 스타일의 또 다른 단점은 좀 더 기술적인 것이지만, 많은 상황에서 그에 못지않게 치명적입니다.

변수가 숫자_나_ 숫자의 리스트 _중 하나_를 담을 수 있는 Imp의 변형을 정의하고 싶다고 해 봅시다. 이렇게 확장한 언어의 구문에서는 `2` `+` `nil` 같은 이상한 식을 쓸 수 있게 되고, 그러면 산술식의 의미론은 이런 식이 어떻게 동작하는지에 대해 무언가를 말해야 합니다. 한 가지 방법은 리스트를 숫자로 보는 어떤 방식을 정해서 모든 산술식이 어떤 숫자로 평가된다는 관례를 유지하는 것입니다. 예를 들어 숫자가 와야 하는 문맥에 리스트가 나타나면 그 리스트를 `0`으로 해석한다고 정할 수 있습니다. 하지만 이것은 좀 억지스러운 땜질입니다.

훨씬 더 자연스러운 접근법은 그냥 식 `2+nil`의 동작이 _정의되지 않는다_고, 즉 그 식은 어떤 결과로도 평가되지 않는다고 말하는 것입니다. 그리고 이렇게 하기는 쉽습니다. `aeval`과 `beval`을 `Fixpoint`가 아니라 `Inductive` 명제로 정식화하기만 하면, 이들을 전함수가 아닌 부분 함수로 만들 수 있습니다.

그런데 이제 심각한 결함에 부딪힙니다. 이 언어에서 명령이 주어진 시작 상태를 어떤 종료 상태로도 대응시키지 못하는 데에는 _서로 전혀 다른 두 가지 이유_가 있을 수 있습니다. 실행이 무한 루프에 빠지기 때문일 수도 있고, 프로그램이 어느 시점에 숫자를 리스트에 더하는 것처럼 말이 안 되는 연산을 하려고 해서 어떤 평가 규칙도 적용할 수 없기 때문일 수도 있습니다.

이 두 결과, 즉 종료하지 않는 것과 잘못된 구성에서 막히는 것은 혼동해서는 안 됩니다. 특히 우리는 첫 번째는 _허용_하고 싶지만(무한 루프의 가능성을 허용하는 것은 `while` 같은 일반적인 루프 구문으로 프로그래밍하는 편리함에 대한 대가이므로), 두 번째(이것은 그냥 잘못된 것입니다)는 예를 들어 언어에 일종의 _타입 검사_를 추가해서 _막고_ 싶습니다. 실제로 이것은 이 과정의 나머지 부분에서 주요 주제가 될 것입니다. 그 첫걸음으로, 종료하지 않는 것과 잘못된 "막힌 상태"를 구별할 수 있게 해 주는 의미론 표현 방법이 필요합니다.

이처럼 여러 이유로, 프로그램의 동작을 정의하고 추론하는 더 세밀한 방법이 있으면 좋겠습니다. 이것이 이번 장의 주제입니다. 우리의 목표는 "큰 걸음" `eval` 관계를, 주어진 프로그램에 대해 계산의 원자적인 단계들이 어떻게 수행되는지를 명시하는 "작은 걸음" 관계로 바꾸는 것입니다.
],
  // 장난감 언어
  "tm": [
논의에 드는 지면을 아끼기 위해, 상수와 덧셈만 있는 아주 단순한 언어부터 시작해 봅시다. (간결하게 하려고 생성자 이름으로 한 글자짜리 `C`와 `P`(Constant와 Plus의 머리글자)를 씁니다.) 이 장의 끝에서는 같은 기법을 Imp 언어 전체에 적용하는 방법을 살펴봅니다.

#linked(2)[```coq
Inductive tm : Type :=
  | C : nat → tm         (* 상수 *)
  | P : tm → tm → tm. (* 덧셈 *)
```]

다음은 이 언어에 대한 표준적인 평가기로, 지금까지 써 온 큰 걸음 스타일로 작성한 것입니다.

#linked(3)[```coq
Fixpoint evalF (t : tm) : nat :=
  match t with
  | C n ⇒ n
  | P t₁ t₂ ⇒ evalF t₁ + evalF t₂
  end.
```]
],
  "eval": [
```
---------  (E_C)
C n ==> n
```

```
     t₁ ==> n₁
     t₂ ==> n₂
-------------------  (E_P)
P t₁ t₂ ==> n₁ + n₂
```

#linked(4)[```coq
Reserved Notation " t '==>' n " (at level 50, left associativity).

Inductive eval : tm → nat → Prop :=
  | E_C : ∀ n,
      C n ==> n
  | E_P : ∀ t₁ t₂ n₁ n₂,
      t₁ ==> n₁ →
      t₂ ==> n₂ →
      P t₁ t₂ ==> (n₁ + n₂)

where " t '==>' n " := (eval t n).

Module SimpleArith1.
```]

이제 이에 대응하는 _작은 걸음_ 평가 관계를 보겠습니다.

```
-------------------------------  (ST_PCC)
P (C n₁) (C n₂) --> C (n₁ + n₂)
```

```
     t₁ --> t₁'
--------------------  (ST_P₁)
P t₁ t₂ --> P t₁' t₂
```

```
         t₂ --> t₂'
----------------------------  (ST_P₂)
P (C n₁) t₂ --> P (C n₁) t₂'
```

#linked(5)[```coq
Reserved Notation " t '-->' t' " (at level 40).

Inductive step : tm → tm → Prop :=
  | ST_PCC : ∀ n₁ n₂,
      P (C n₁) (C n₂) --> C (n₁ + n₂)
  | ST_P₁ : ∀ t₁ t₁' t₂,
      t₁ --> t₁' →
      P t₁ t₂ --> P t₁' t₂
  | ST_P₂ : ∀ n₁ t₂ t₂',
      t₂ --> t₂' →
      P (C n₁) t₂ --> P (C n₁) t₂'

  where " t '-->' t' " := (step t t').
```]
],
  "장난감 언어 1": [
잠시 멈추고 `step` 관계로 추론하는 예를 몇 가지 확인해 봅시다\...
],
  "test_step_1": [
#linked(6)[```coq
Example test_step_1 :
      P
        (P (C 1) (C 3))
        (P (C 2) (C 4))
      -->
      P
        (C 4)
        (P (C 2) (C 4)).
Proof.
  apply ST_P₁. apply ST_PCC. Qed.
```]

=== 연습문제: 별 1개, 표준 (test\_step\_2) <plf-Smallstep-lab146>

합의 오른쪽은 왼쪽이 끝났을 때만 한 단계 진행할 수 있습니다. `t₂`가 한 단계 진행해 `t₂'`이 될 수 있으면, `P` `(C` `n)` `t₂`는 한 단계 진행해 `P` `(C` `n)` `t₂'`이 됩니다.

#linked(7)[```coq
Example test_step_2 :
      P
        (C 0)
        (P
          (C 2)
          (P (C 1) (C 3)))
      -->
      P
        (C 0)
        (P
          (C 2)
          (C 4)).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

#linked(8)[```coq
End SimpleArith1.
```]
],
  // 관계
  "relation": [
집합 `X` 위의 _이항 관계_는 `X`의 원소 두 개를 매개변수로 하는 명제들의 모임, 즉 `X`의 원소 쌍에 대한 명제입니다.

#linked(9)[```coq
Definition relation (X : Type) := X → X → Prop.
```]
],
  "관계 1": [
`-->` 관계의 간단한 성질 하나는, Imp의 큰 걸음 평가 관계와 마찬가지로 _결정적_이라는 것입니다.

_정리_: 각 `t`에 대해, `t`가 한 단계 진행해 `t'`이 되는(즉 `t` `-->` `t'`이 증명 가능한) `t'`은 많아야 하나입니다.
],
  "관계 2": [
- 마찬가지로 하나는 `ST_P₁`이고 다른 하나는 `ST_P₂`인 경우도 일어날 수 없습니다. 그렇다면 `x`가 `P` `t₁` `t₂` 꼴이면서 `t₁`이 `P` `t₁₁` `t₁₂` 꼴이기도 하고 `C` `n` 꼴이기도 해야 하기 때문입니다. ☐
],
  "deterministic": [
#linked(10)[```coq
Definition deterministic {X : Type} (R : relation X) :=
  ∀ x y₁ y₂ : X, R x y₁ → R x y₂ → y₁ = y₂.

Module SimpleArith2.
Import SimpleArith1.

Theorem step_deterministic:
  deterministic step.
Proof.
  unfold deterministic. intros x y₁ y₂ Hy₁.
  generalize dependent y₂.
  induction Hy₁; intros y₂ Hy₂.
  - (* ST_PCC *) inversion Hy₂; subst.
    + (* ST_PCC *) reflexivity.
    + (* ST_P₁ *) inversion H₂.
    + (* ST_P₂ *) inversion H₂.
  - (* ST_P₁ *) inversion Hy₂; subst.
    + (* ST_PCC *)
      inversion Hy₁.
    + (* ST_P₁ *)
      apply IHHy1 in H₂. rewrite H₂. reflexivity.
    + (* ST_P₂ *)
      inversion Hy₁.
  - (* ST_P₂ *) inversion Hy₂; subst.
    + (* ST_PCC *)
      inversion Hy₁.
    + (* ST_P₁ *) inversion H₂.
    + (* ST_P₂ *)
      apply IHHy1 in H₂. rewrite H₂. reflexivity.
Qed.

End SimpleArith2.
```]

이 증명에는 성가신 반복이 좀 있습니다. `inversion` `Hy₂`를 쓸 때마다 하위 경우가 세 개씩 생기는데, 그중 관련 있는 것은 (`Hy₁`에 대한 귀납법에서 현재 경우와 맞아떨어지는) 하나뿐입니다. 나머지 두 하위 경우는 가설들 가운데 모순을 찾아 그것에 inversion을 수행해서 처리해야 합니다.

다음의 사용자 정의 택틱 `solve_by_inverts`가 이런 경우에 도움이 됩니다. 이 택틱은 어떤 가설을 역전(inversion)해서 목표를 풀 수 있으면 목표를 풀고, 그렇지 않으면 실패합니다.

#linked(11)[```coq
Ltac solve_by_inverts n :=
  match goal with | H : ?T ⊢ _ ⇒
  match type of T with Prop ⇒
    solve [
      inversion H;
      match n with S (S (?n')) ⇒ subst; solve_by_inverts (S n') end ]
  end end.
```]

이것이 어떻게 동작하는지 세부 사항은 중요하지 않지만, 특수 목적 택틱을 프로그램으로 정의하는 Rocq의 `Ltac` 언어가 얼마나 강력한지 보여 줍니다. 이 택틱은 현재 증명 상태에서 `Prop` 타입(두 번째 `match`)인 가설 `H`(첫 번째 `match`)를 찾는데, 이 가설은 `H`에 inversion을 수행하면(그리고 인자 `n`이 1보다 크면 같은 택틱을 재귀적으로 호출하면) 현재 목표가 완전히 풀리는 것이어야 합니다. 그런 가설이 없으면 실패합니다.

보통은 `solve_by_inverts`를 인자 `1`로 호출하게 될 것이므로(특히 인자가 크면 증명 검사가 매우 느려질 수 있습니다), 이 경우를 위한 줄임말로 `solve_by_invert`를 정의합니다.

```coq
Ltac solve_by_invert :=
  solve_by_inverts 1.
```

이제 앞 정리의 증명을 단순화할 수 있습니다\...

#linked(12)[```coq
Module SimpleArith3.
Import SimpleArith1.

Theorem step_deterministic_alt: deterministic step.
Proof.
  intros x y₁ y₂ Hy₁.
  generalize dependent y₂.
  induction Hy₁; intros y₂ Hy₂;
    inversion Hy₂; subst; try solve_by_invert.
  - (* ST_PCC *) reflexivity.
  - (* ST_P₁ *)
    apply IHHy1 in H₂. rewrite H₂. reflexivity.
  - (* ST_P₂ *)
    apply IHHy1 in H₂. rewrite H₂. reflexivity.
Qed.

End SimpleArith3.
```]
],
  // 값
  "value": linked(13)[```coq
Inductive value : tm → Prop :=
  | v_C : ∀ n, value (C n).
```],
  "값 1": [
```
-------------------------------  (ST_PCC)
P (C n₁) (C n₂) --> C (n₁ + n₂)
```

```
     t₁ --> t₁'
--------------------  (ST_P₁)
P t₁ t₂ --> P t₁' t₂
```

```
      value v₁
     t₂ --> t₂'
--------------------  (ST_P₂)
P v₁ t₂ --> P v₁ t₂'
```
],
  "step": [
#linked(14)[```coq
Reserved Notation " t '-->' t' " (at level 40).

Inductive step : tm → tm → Prop :=
  | ST_PCC : ∀ n₁ n₂,
          P (C n₁) (C n₂)
      --> C (n₁ + n₂)
  | ST_P₁ : ∀ t₁ t₁' t₂,
        t₁ --> t₁' →
        P t₁ t₂ --> P t₁' t₂
  | ST_P₂ : ∀ v₁ t₂ t₂',
        value v₁ →                     (* <--- n.b. *)
        t₂ --> t₂' →
        P v₁ t₂ --> P v₁ t₂'

  where " t '-->' t' " := (step t t').
```]

==== 연습문제: 별 3개, 표준, 특히 유용 (redo\_determinism) <plf-Smallstep-lab149>
],
  "연습문제 redo_determinism": body => body,
  "값 2": [
- 마찬가지로 하나는 `ST_P₁`이고 다른 하나는 `ST_P₂`인 경우도 일어날 수 없습니다. 그렇다면 `x`가 `P` `t₁` `t₂` 꼴이면서 `t₁`이 `P` `t₁₁` `t₁₂` 꼴인 동시에 값(따라서 `C` `n` 꼴)이어야 하기 때문입니다. ☐
],
  "step_deterministic": none,
  "step_deterministic 2": [
이 증명의 대부분은 앞의 증명과 같습니다. 하지만 이 연습문제에서 최대한 많은 것을 얻으려면 형식적 증명을 처음부터 직접 써 보고, 막혔을 때만 앞의 증명을 참고하세요.

#linked(15)[```coq
Theorem step_deterministic :
  deterministic step.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]
],
  // 강한 진행과 정규형
  "강한 진행과 정규형 1": [
- `t₁`이 한 단계 진행할 수 있으면, `ST_P₁`에 의해 `t`도 한 단계 진행할 수 있습니다. ☐
],
  "strong_progress": linked(16)[```coq
Theorem strong_progress : ∀ t,
  value t ∨ (∃ t', t --> t').
Proof.
  induction t.
  - (* C 경우 *) left. apply v_C.
  - (* P 경우 *) right. destruct IHt1 as [IHt1 | [t₁' Ht₁] ].
    + (* t1이 값인 경우 *) destruct IHt2 as [IHt2 | [t₂' Ht₂] ].
      × (* t2가 값인 경우 *) inversion IHt1. inversion IHt2.
        ∃ (C (n + n₀)).
        apply ST_PCC.
      × (* t2가 한 단계 진행하는 경우 *)
        ∃ (P t₁ t₂').
        apply ST_P₂; auto.
    + (* t1이 한 단계 진행하는 경우 *)
      ∃ (P t₁' t₂).
      apply ST_P₁. apply Ht₁.
Qed.
```],
  "normal_form": [
"진행한다"는 개념을 확장하면 이 언어의 값에 대해 흥미로운 사실을 알 수 있습니다. 값은 바로 이런 의미에서 진행하지 _않는_ 항들입니다.

이 관찰을 형식적으로 진술하기 위해 먼저 "진행할 수 없는 항"에 이름을 붙여 봅시다. 이런 항을 _정규형_(normal form)이라고 부르겠습니다.

#linked(17)[```coq
Definition normal_form {X : Type}
              (R : relation X) (t : X) : Prop :=
  ¬ ∃ t', R t t'.
```]

이 정의는 지금 우리가 관심을 두는 항 위의 특정한 단일 단계 축약 관계만이 아니라, 임의의 집합 `X` 위의 _임의의_ 관계 `R`에 대해 정규형이란 무엇인지를 명시한다는 점에 유의하세요. 이 과정의 뒷부분에서 다른 관계에 대해 이야기할 때도 같은 용어를 다시 쓸 것입니다.
],
  "value_is_nf": [
#linked(18)[```coq
Lemma value_is_nf : ∀ v,
  value v → normal_form step v.
Proof.
  unfold normal_form. intros v H contra.
  destruct contra. destruct H. inversion H₀.
Qed.

Lemma nf_is_value : ∀ t,
  normal_form step t → value t.
Proof. (* strong_progress의 따름정리... *)
  unfold normal_form. intros t H.
  assert (G : value t ∨ ∃ t', t --> t').
  { apply strong_progress. }
  destruct G as [G | G].
  - (* l *) apply G.
  - (* r *) contradiction.
Qed.

Corollary nf_same_as_value : ∀ t,
  normal_form step t ↔ value t.
Proof.
  split.
  - apply nf_is_value.
  - apply value_is_nf.
Qed.
```]

이것이 왜 흥미로울까요?

`value`는 구문적 개념, 즉 항이 쓰인 모양을 보고 정의되는 개념인 반면, `normal_form`은 의미론적 개념, 즉 항이 어떻게 한 단계 진행하는지를 보고 정의되는 개념이기 때문입니다.
],
  "value_not_same_as_normal_form": [
실제로 정의를 (잘못) 써서 두 개념이 일치하지 _않게_ 만들기는 쉬웠을 것입니다\...

==== 연습문제: 별 3개, 표준, 선택 (value\_not\_same\_as\_normal\_form1) <plf-Smallstep-lab151>

예를 들어 `value`를 정의할 때 축약이 끝나지 않은 항 일부까지 포함되도록 정의할 수도 있습니다. (이 연습문제와 다음 연습문제들을 Rocq로 풀지 않더라도, 그런 항의 예를 하나는 떠올릴 수 있어야 합니다.)

#linked(19)[```coq
Module Temp1.

Inductive value : tm → Prop :=
  | v_C : ∀ n, value (C n)
  | v_funny : ∀ t₁ n,
                value (P t₁ (C n)). (* <--- *)

Inductive step : tm → tm → Prop :=
  | ST_PCC : ∀ n₁ n₂,
      P (C n₁) (C n₂) --> C (n₁ + n₂)
  | ST_P₁ : ∀ t₁ t₁' t₂,
      t₁ --> t₁' →
      P t₁ t₂ --> P t₁' t₂
  | ST_P₂ : ∀ v₁ t₂ t₂',
      value v₁ →
      t₂ --> t₂' →
      P v₁ t₂ --> P v₁ t₂'

  where " t '-->' t' " := (step t t').

Lemma value_not_same_as_normal_form :
  ∃ v, value v ∧ ¬ normal_form step v.
Proof.
  (* 여기를 채우세요 *) Admitted.
End Temp1.
☐
```]

==== 연습문제: 별 2개, 표준, 선택 (value\_not\_same\_as\_normal\_form2) <plf-Smallstep-lab152>

또는 (역시 잘못된 방식으로) `step`을 정의할 때 값으로 지정된 것이 더 축약될 수 있게 정의할 수도 있습니다.

#linked(20)[```coq
Module Temp2.

Inductive value : tm → Prop :=
  | v_C : ∀ n, value (C n). (* 원래 정의 *)

Reserved Notation " t '-->' t' " (at level 40).

Inductive step : tm → tm → Prop :=
  | ST_Funny : ∀ n,
      C n --> P (C n) (C 0)                  (* <--- 새로 추가 *)
  | ST_PCC : ∀ n₁ n₂,
      P (C n₁) (C n₂) --> C (n₁ + n₂)
  | ST_P₁ : ∀ t₁ t₁' t₂,
      t₁ --> t₁' →
      P t₁ t₂ --> P t₁' t₂
  | ST_P₂ : ∀ v₁ t₂ t₂',
      value v₁ →
      t₂ --> t₂' →
      P v₁ t₂ --> P v₁ t₂'

  where " t '-->' t' " := (step t t').

Lemma value_not_same_as_normal_form :
  ∃ v, value v ∧ ¬ normal_form step v.
Proof.
  (* 여기를 채우세요 *) Admitted.
End Temp2.
☐
```]

==== 연습문제: 별 3개, 표준, 선택 (value\_not\_same\_as\_normal\_form3) <plf-Smallstep-lab153>

마지막으로, 값이 아닌데도 `step` 관계에서 한 단계 진행할 수 없는 항이 생기도록 `value`와 `step`을 정의할 수도 있습니다. 이런 항을 _막혔다_(stuck)고 합니다. 여기서는 의미론의 실수 때문에 이런 일이 생기지만, 올바른 언어 정의에서도 일부 항이 막히도록 허용하는 것이 합리적인 상황도 보게 될 것입니다.

#linked(21)[```coq
Module Temp3.

Inductive value : tm → Prop :=
  | v_C : ∀ n, value (C n).

Reserved Notation " t '-->' t' " (at level 40).

Inductive step : tm → tm → Prop :=
  | ST_PCC : ∀ n₁ n₂,
      P (C n₁) (C n₂) --> C (n₁ + n₂)
  | ST_P₁ : ∀ t₁ t₁' t₂,
      t₁ --> t₁' →
      P t₁ t₂ --> P t₁' t₂

  where " t '-->' t' " := (step t t').
```]

(`ST_P₂`가 빠져 있음에 유의하세요.)

#linked(22)[```coq
Lemma value_not_same_as_normal_form :
  ∃ t, ¬ value t ∧ normal_form step t.
Proof.
  (* 여기를 채우세요 *) Admitted.

End Temp3.
☐
```]

==== 추가 연습문제 <plf-Smallstep-lab154>

#linked(23)[```coq
Module Temp4.
```]

다음은 또 다른 아주 단순한 언어입니다. 이 언어의 항은 덧셈 식과 숫자가 아니라 불리언 true와 false, 그리고 조건식뿐입니다\...

#linked(24)[```coq
Inductive tm : Type :=
  | tru : tm
  | fls : tm
  | test : tm → tm → tm → tm.

Inductive value : tm → Prop :=
  | v_tru : value tru
  | v_fls : value fls.


Inductive step : tm → tm → Prop :=
  | ST_IfTrue : ∀ t₁ t₂,
      test tru t₁ t₂ --> t₁
  | ST_IfFalse : ∀ t₁ t₂,
      test fls t₁ t₂ --> t₂
  | ST_If : ∀ t₁ t₁' t₂ t₃,
      t₁ --> t₁' →
      test t₁ t₂ t₃ --> test t₁' t₂ t₃

  where " t '-->' t' " := (step t t').
```]

===== 연습문제: 별 1개, 표준, 선택 (smallstep\_bools) <plf-Smallstep-lab155>

다음 명제 중 증명 가능한 것은 무엇일까요? (그냥 생각해 보는 연습이지만, 추가 도전으로 답을 Rocq로 증명해 봐도 좋습니다.)

#linked(25)[```coq
Definition bool_step_prop1 :=
  fls --> fls.

(* 여기를 채우세요 *)

Definition bool_step_prop2 :=
     test
       tru
       (test tru tru tru)
       (test fls fls fls)
  -->
     tru.

(* 여기를 채우세요 *)

Definition bool_step_prop3 :=
     test
       (test tru tru tru)
       (test tru tru tru)
       fls
   -->
     test
       tru
       (test tru tru tru)
       fls.

(* 여기를 채우세요 *)

(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_smallstep_bools : option (nat×string) := None.
☐
```]

===== 연습문제: 별 3개, 표준, 선택 (strong\_progress\_bool) <plf-Smallstep-lab156>

덧셈 식에 대해 진행 정리를 증명했던 것처럼, 불리언 식에 대해서도 증명할 수 있습니다.

#linked(26)[```coq
Theorem strong_progress_bool : ∀ t,
  value t ∨ (∃ t', t --> t').
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

===== 연습문제: 별 2개, 표준, 선택 (step\_deterministic) <plf-Smallstep-lab157>

#linked(27)[```coq
Theorem step_deterministic : deterministic step.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

#linked(28)[```coq
Module Temp5.
```]

===== 연습문제: 별 2개, 표준 (smallstep\_bool\_shortcut) <plf-Smallstep-lab158>

불리언 식에 대한 단계 관계에 "단락(short circuit)" 규칙을 추가해서, 조건식의 `then` 가지와 `else` 가지가 같은 값(`tru`이거나 `fls`)일 때 이를 알아채고, 조건이 아직 값으로 축약되지 않았더라도 조건식 전체를 한 단계 만에 그 값으로 축약하도록 하고 싶다고 해 봅시다. 예를 들어 다음 명제가 증명 가능하기를 바랍니다.

```coq
    test
       (test tru tru tru)
       fls
       fls
-->
    fls.
```

이런 효과를 내는 절을 단계 관계에 하나 더 쓰고 `bool_step_prop4`를 증명하세요.

#linked(29)[```coq
Inductive step : tm → tm → Prop :=
  | ST_IfTrue : ∀ t₁ t₂,
      test tru t₁ t₂ --> t₁
  | ST_IfFalse : ∀ t₁ t₂,
      test fls t₁ t₂ --> t₂
  | ST_If : ∀ t₁ t₁' t₂ t₃,
      t₁ --> t₁' →
      test t₁ t₂ t₃ --> test t₁' t₂ t₃
  (* 여기를 채우세요 *)

  where " t '-->' t' " := (step t t').

Definition bool_step_prop4 :=
         test
            (test tru tru tru)
            fls
            fls
     -->
         fls.

Example bool_step_prop4_holds :
  bool_step_prop4.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

===== 연습문제: 별 3개, 표준, 선택 (properties\_of\_altered\_step) <plf-Smallstep-lab159>

강의 노트에 있는 단계 관계에 대한 결정성 정리와 강한 진행 정리가 위에서 정의한 `step`에 대해서도 성립함을 보일 수 있습니다.

`ST_ShortCircuit` 절을 추가하고 나면\...

- `step` 관계는 여전히 결정적일까요? 예 또는 아니요로 답하고 그 이유를 간단히(한 문장으로) 설명하세요.

  선택 사항: 여러분의 답이 맞음을 Rocq로 증명하세요.

```coq
(* 여기를 채우세요 *)
```

- 강한 진행 정리가 성립할까요? 예 또는 아니요로 답하고 그 이유를 간단히(한 문장으로) 설명하세요.

  선택 사항: 여러분의 답이 맞음을 Rocq로 증명하세요.

```coq
(* 여기를 채우세요 *)
```

- 일반적으로, 원래의 단계 관계에서 생성자를 하나 이상 없애서 강한 진행이 성립하지 않게 만들 수 있는 방법이 있을까요? 예 또는 아니요로 답하고 그 이유를 간단히(한 문장으로) 설명하세요.

`(* 여기를 채우세요 *)`

#linked(30)[```coq
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_properties_of_altered_step : option (nat×string) := None.
☐
```]

#linked(31)[```coq
End Temp5.
End Temp4.
```]
],
  // 다단계 축약
  "다단계 축약 1": [
지금까지는 _단일 단계 축약_ 관계 `-->`를 다루었습니다. 이 관계는 프로그램을 실행하는 추상 기계의 개별 단계를 형식화한 것입니다.

같은 기계를 사용해 프로그램을 끝까지 축약하여 최종적으로 어떤 결과를 내는지 알아낼 수도 있습니다. 이는 다음과 같이 형식화할 수 있습니다.
],
  "multi": [
다단계 축약이라는 개념은 여러 가지 단일 단계 관계에 대해 여러 번 재사용하고 싶을 것이므로, 잠시 멈추고 이 개념을 일반적으로 정의해 봅시다.

관계 `R`(예를 들어 단계 관계 `-->`)이 주어지면, _`R`의 다단계 폐포_라고 부르는 새 관계 `multi` `R`을 다음과 같이 정의합니다.

#linked(32)[```coq
Inductive multi {X : Type} (R : relation X) : relation X :=
  | multi_refl : ∀ (x : X), multi R x x
  | multi_step : ∀ (x y z : X),
                    R x y →
                    multi R y z →
                    multi R x z.
```]

(_Logical Foundations_의 #xlink(<lf-Rel>)[Rel] 장과 Rocq 표준 라이브러리에서는 이 관계를 `clos_refl_trans_1n`이라고 부릅니다. 여기서는 읽기 쉽도록 더 짧은 이름을 붙입니다.)
],
  "다단계 축약 2": ```coq
R x z₁
R z₁ z₂
...
R zn y.
```,
  "다단계 축약 3": linked(33)[```coq
Notation " t '-->*' t' " := (multi step t t') (at level 40).
```],
  "multi_R": [
첫째, 이 관계는 당연히 _반사적_입니다(즉 `∀` `x,` `multi` `R` `x` `x`). `-->*`(즉 `multi` `step`) 관계의 경우, 이는 항이 0번의 축약 단계를 거쳐 자기 자신으로 실행될 수 있다는 직관에 해당합니다.

둘째, 이 관계는 `R`을 포함합니다. 즉 단일 단계 축약은 다단계 실행의 특수한 경우입니다. ("`R`의 다단계 폐포"라는 용어에서 "폐포"라는 말이 정당화되는 것은 바로 이 사실 때문입니다.)

#linked(34)[```coq
Theorem multi_R : ∀ (X : Type) (R : relation X) (x y : X),
    R x y → (multi R) x y.
Proof.
  intros X R x y H.
  apply multi_step with y.
  - apply H.
  - apply multi_refl.
Qed.
```]

셋째, `multi` `R`은 _추이적_입니다.

#linked(35)[```coq
Theorem multi_trans :
  ∀ (X : Type) (R : relation X) (x y z : X),
      multi R x y  →
      multi R y z →
      multi R x z.
Proof.
  intros X R x y z G H.
  induction G.
    - (* multi_refl *) assumption.
    - (* multi_step *)
      apply multi_step with y.
      + assumption.
      + apply IHG. assumption.
Qed.
```]
],
  "다단계 축약 4": none,
  // 예제
  "test_multistep_1": [
다음은 `multi` `step` 관계의 구체적인 사례입니다.

#linked(36)[```coq
Lemma test_multistep_1:
      P
        (P (C 0) (C 3))
        (P (C 2) (C 4))
   -->*
      C ((0 + 3) + (2 + 4)).
Proof.
  apply multi_step with
            (P (C (0 + 3))
               (P (C 2) (C 4))).
  { apply ST_P₁. apply ST_PCC. }
  apply multi_step with
            (P (C (0 + 3))
               (C (2 + 4))).
  { apply ST_P₂.
    - apply v_C.
    - apply ST_PCC. }
  apply multi_R.
  apply ST_PCC.
Qed.
```]

다음은 같은 사실에 대한 다른 증명으로, `eapply`를 사용해 중간 항들을 모두 명시적으로 구성하지 않아도 되게 합니다.

#linked(37)[```coq
Lemma test_multistep_1':
      P
        (P (C 0) (C 3))
        (P (C 2) (C 4))
  -->*
      C ((0 + 3) + (2 + 4)).
Proof.
  eapply multi_step. { apply ST_P₁. apply ST_PCC. }
  eapply multi_step. { apply ST_P₂.
                       - apply v_C.
                       - apply ST_PCC. }
  eapply multi_step. { apply ST_PCC. }
  apply multi_refl.
Qed.
```]

==== 연습문제: 별 1개, 표준, 선택 (test\_multistep\_2) <plf-Smallstep-lab162>

#linked(38)[```coq
Lemma test_multistep_2:
  C 3 -->* C 3.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 1개, 표준, 선택 (test\_multistep\_3) <plf-Smallstep-lab163>

#linked(39)[```coq
Lemma test_multistep_3:
      P (C 0) (C 3)
   -->*
      P (C 0) (C 3).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 2개, 표준 (test\_multistep\_4) <plf-Smallstep-lab164>

#linked(40)[```coq
Lemma test_multistep_4:
      P
        (C 0)
        (P
          (C 2)
          (P (C 0) (C 3)))
  -->*
      P
        (C 0)
        (C (2 + (0 + 3))).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]
],
  // 다시 보는 정규형
  "normal_form_of": [
`t`가 0번 이상의 단계를 거쳐 `t'`으로 축약되고 `t'`이 정규형이면, "`t'`은 `t`의 정규형이다"라고 말합니다.

#linked(41)[```coq
Definition normal_form_of {X : Type} (R : relation X)  (t t' : X) :=
  ((multi R) t t' ∧ normal_form R t').
```]
],
  "normal_forms_unique": [
==== 연습문제: 별 3개, 표준, 선택 (normal\_forms\_unique) <plf-Smallstep-lab166>

#linked(42)[```coq
Theorem normal_forms_unique:
  deterministic (normal_form_of step).
Proof.
  (* 이 초기 설정을 그대로 사용하기를 권장합니다! *)
  unfold deterministic. unfold normal_form_of.
  intros x y₁ y₂ P₁ P₂.
  destruct P₁ as [P₁₁ P₁₂].
  destruct P₂ as [P₂₁ P₂₂].
  (* 여기를 채우세요 *) Admitted.
```]

☐

사실 이 언어에서는 (앞으로 볼 모든 언어에서 그런 것은 아니지만) 더 강한 사실이 성립합니다. _어떤_ 항 `t`든 그 축약은 결국 유한한 단계 안에 정규형에 도달합니다. 즉 `normal_form_of`는 _전함수_입니다. 이럴 때 `step` 관계가 _정규화한다_(normalizing)고 말합니다.

#linked(43)[```coq
Definition normalizing {X : Type} (R : relation X) :=
  ∀ t, ∃ t', normal_form_of R t t'.
```]

`step`이 정규화한다는 것을 증명하려면 보조정리가 몇 개 필요합니다. 먼저, `t`가 여러 단계를 거쳐 `t'`으로 축약된다면, `t`가 `P`의 첫 번째 인자로 나타날 때도 `t` 안에서 같은 축약 단계의 열이 가능하고, `t`가 `P`의 두 번째 인자로 나타날 때도 (첫 번째 인자가 값이라면) 마찬가지임을 관찰합니다.

#linked(44)[```coq
Lemma multistep_congr_1 : ∀ t₁ t₁' t₂,
     t₁ -->* t₁' →
     P t₁ t₂ -->* P t₁' t₂.
Proof.
  intros t₁ t₁' t₂ H. induction H.
  - (* multi_refl *) apply multi_refl.
  - (* multi_step *) apply multi_step with (P y t₂).
    + apply ST_P₁. apply H.
    + apply IHmulti.
Qed.
```]

==== 연습문제: 별 2개, 표준 (multistep\_congr\_2) <plf-Smallstep-lab167>

#linked(45)[```coq
Lemma multistep_congr_2 : ∀ v₁ t₂ t₂',
     value v₁ →
     t₂ -->* t₂' →
     P v₁ t₂ -->* P v₁ t₂'.
Proof.
  (* 여기를 채우세요 *) Admitted.
```]

☐
],
  "다시 보는 정규형 1": [
_정리_: `step` 함수는 정규화합니다. 즉 모든 `t`에 대해, `t`가 `t'`으로 축약되고 `t'`이 정규형인 어떤 `t'`이 존재합니다.
],
  "step_normalizing": [
- 어떤 `n`에 대해 `t` `=` `C` `n`인 경우. 이때 `t`는 한 단계 진행하지 않으며, `t'` `=` `t`입니다. 왼쪽은 반사성으로 유도할 수 있고, 오른쪽은 (a) 값은 정규형이라는 것(`nf_same_as_value`에 의해)과 (b) `t`가 값이라는 것(`v_C`에 의해)을 관찰하여 유도할 수 있습니다.

- 어떤 `t₁`과 `t₂`에 대해 `t` `=` `P` `t₁` `t₂`인 경우. 귀납 가설에 의해 `t₁`과 `t₂`는 각각 정규형 `t₁'`과 `t₂'`으로 축약됩니다. 정규형은 값임(`nf_same_as_value`에 의해)을 떠올려 봅시다. 따라서 어떤 `n₁`과 `n₂`에 대해 `t₁'` `=` `C` `n₁`이고 `t₂'` `=` `C` `n₂`임을 압니다. `multi_congr_1`과 `multi_congr_2`를 사용해 `t₁`과 `t₂`에 대한 `-->*` 유도를 결합하면, `P` `t₁` `t₂`가 여러 단계를 거쳐 `t'` `=` `C` `(n₁` `+` `n₂)`로 축약됨을 증명할 수 있습니다.

  마지막으로 `C` `(n₁` `+` `n₂)`는 값이고, 따라서 `nf_same_as_value`에 의해 정규형입니다. ☐

#linked(46)[```coq
Theorem step_normalizing :
  normalizing step.
Proof.
  unfold normalizing.
  induction t.
  - (* C 경우 *)
    ∃ (C n).
    split.
    + (* l *) apply multi_refl.
    + (* r *)
      (* 등식뿐 아니라 "iff" 진술로도
           rewrite를 쓸 수 있습니다: *)
      apply nf_same_as_value. apply v_C.

  - (* P 경우 *)
    destruct IHt1 as [t₁' [Hsteps1 Hnormal1] ].
    destruct IHt2 as [t₂' [Hsteps2 Hnormal2] ].
    apply nf_same_as_value in Hnormal1.
    apply nf_same_as_value in Hnormal2.
    destruct Hnormal1 as [n₁].
    destruct Hnormal2 as [n₂].
    ∃ (C (n₁ + n₂)).
    split.
    + (* l *)
      apply multi_trans with (P (C n₁) t₂).
      × apply multistep_congr_1. apply Hsteps1.
      × apply multi_trans with (P (C n₁) (C n₂)).
        { apply multistep_congr_2.
          - apply v_C.
          - apply Hsteps2. }
        apply multi_R. apply ST_PCC.
    + (* r *)
      apply nf_same_as_value. apply v_C.
Qed.
```]
],
  // 큰 걸음과 작은 걸음의 동치
  "eval__multistep": [
실제로 같은 것을 정의합니다. 다만 이를 보이려면 약간의 수고가 필요합니다. 세부 사항은 연습문제로 남깁니다. 두 방향의 함의를 따로 살펴봅니다.

==== 연습문제: 별 3개, 표준 (eval\_\_multistep) <plf-Smallstep-lab169>

#linked(47)[```coq
Theorem eval__multistep : ∀ t n,
  t ==> n → t -->* C n.
```]
],
  "연습문제 multistep_of_eval": body => body,
  "multistep_of_eval": none,
  "큰 걸음과 작은 걸음의 동치 1": ```coq
P t₁ t₂ -->            (by ST_P₁)
P t₁' t₂ -->           (by ST_P₁)
P t₁'' t₂ -->          (by ST_P₁)
...
P (C n₁) t₂ -->        (by ST_P₂)
P (C n₁) t₂' -->       (by ST_P₂)
P (C n₁) t₂'' -->      (by ST_P₂)
...
P (C n₁) (C n₂) -->    (by ST_PCC)
C (n₁ + n₂)
```,
  "큰 걸음과 작은 걸음의 동치 2": none,
  "manual_grade_for_eval__multistep_inf": [
이 직관을 형식화하려면 앞에서 본 합동 보조정리들(언제 유용한지 알아볼 수 있도록 지금 다시 훑어봐도 좋습니다)과 함께 `-->*`의 몇 가지 기본 성질(반사적이고, 추이적이며, `-->`를 포함한다는 것)을 사용해야 합니다.

```coq
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

==== 연습문제: 별 3개, 고급, 선택 (eval\_\_multistep\_inf) <plf-Smallstep-lab170>

`eval__multistep`의 증명을 자세한 비형식적 증명으로 쓰세요.

`(* 여기를 채우세요 *)`

#linked(48)[```coq
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_eval__multistep_inf : option (nat×string) := None.
☐
```]

반대 방향을 위해서는 단일 단계 축약과 큰 걸음 평가 사이의 관계를 세우는 보조정리가 하나 필요합니다.

==== 연습문제: 별 3개, 표준 (step\_\_eval) <plf-Smallstep-lab171>

#linked(49)[```coq
Lemma step__eval : ∀ t t' n,
     t --> t' →
     t' ==> n →
     t  ==> n.
Proof.
  intros t t' n Hs. generalize dependent n.
  (* 여기를 채우세요 *) Admitted.
☐
```]

이제 작은 걸음 축약이 큰 걸음 평가를 함의한다는 사실은 쉽게 증명할 수 있습니다.

증명은 가설 `normal_form_of` `t` `t'` 안에 숨어 있는 다단계 축약 열에 대한 귀납법으로 진행합니다.

증명을 시작하기 전에 진술을 확실히 이해하세요.

==== 연습문제: 별 3개, 표준 (multistep\_\_eval) <plf-Smallstep-lab172>

#linked(50)[```coq
Theorem multistep__eval : ∀ t t',
  normal_form_of step t t' → ∃ n, t' = C n ∧ t ==> n.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

=== 추가 연습문제 <plf-Smallstep-lab173>

==== 연습문제: 별 3개, 표준, 선택 (interp\_tm) <plf-Smallstep-lab174>

항의 큰 걸음 평가를 함수 `evalF`로도 정의했던 것을 기억할 것입니다. 이 함수가 기존 의미론과 동치임을 증명하세요. (힌트: 방금 `eval`과 `multistep`이 동치임을 증명했으니, 논리적으로는 어느 쪽을 택하든 상관없습니다. 하지만 한쪽이 다른 쪽보다 더 쉬울 것입니다!)

#linked(51)[```coq
Theorem evalF_eval : ∀ t n,
  evalF t = n ↔ t ==> n.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

지금까지 산술식과 조건식을 따로 살펴보았습니다. 이 연습문제에서는 둘이 어떻게 상호작용하는지 탐구합니다.

#linked(52)[```coq
Module Combined.

Inductive tm : Type :=
  | C : nat → tm
  | P : tm → tm → tm
  | tru : tm
  | fls : tm
  | test : tm → tm → tm → tm.

Inductive value : tm → Prop :=
  | v_C : ∀ n, value (C n)
  | v_tru : value tru
  | v_fls : value fls.


Inductive step : tm → tm → Prop :=
  | ST_PCC : ∀ n₁ n₂,
      P (C n₁) (C n₂) --> C (n₁ + n₂)
  | ST_P₁ : ∀ t₁ t₁' t₂,
      t₁ --> t₁' →
      P t₁ t₂ --> P t₁' t₂
  | ST_P₂ : ∀ v₁ t₂ t₂',
      value v₁ →
      t₂ --> t₂' →
      P v₁ t₂ --> P v₁ t₂'
  | ST_IfTrue : ∀ t₁ t₂,
      test tru t₁ t₂ --> t₁
  | ST_IfFalse : ∀ t₁ t₂,
      test fls t₁ t₂ --> t₂
  | ST_If : ∀ t₁ t₁' t₂ t₃,
      t₁ --> t₁' →
      test t₁ t₂ t₃ --> test t₁' t₂ t₃

  where " t '-->' t' " := (step t t').
```]

앞에서 우리는 덧셈 식과 if 식 각각에 대해 다음을 따로 증명했습니다\...

- 단계 관계가 결정적이라는 것, 그리고
- 모든 항은 값이거나 한 단계 진행할 수 있다는 강한 진행 보조정리.

결합된 언어에 대해 이 두 성질을 형식적으로 증명하거나 반증하세요.

==== 연습문제: 별 3개, 표준 (combined\_step\_deterministic) <plf-Smallstep-lab175>

#linked(53)[```coq
Theorem combined_step_deterministic: (deterministic step) ∨ ¬ (deterministic step).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 3개, 표준 (combined\_strong\_progress) <plf-Smallstep-lab176>

#linked(54)[```coq
Theorem combined_strong_progress :
  (∀ t, value t ∨ (∃ t', t --> t'))
  ∨ ¬ (∀ t, value t ∨ (∃ t', t --> t')).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

#linked(55)[```coq
End Combined.
```]

== 작은 걸음 Imp <plf-Smallstep-lab177>

이제 좀 더 본격적인 예를 봅시다. Imp 연산 의미론의 작은 걸음 버전입니다.

산술식과 불리언 식에 대한 작은 걸음 축약 관계는 지금까지 다룬 작은 언어를 간단히 확장한 것입니다. 읽기 쉽도록 산술 단계 관계와 불리언 단계 관계에 대해 기호 표기법 `-->a`와 `-->b`를 도입합니다.

#linked(56)[```coq
Inductive aval : aexp → Prop :=
  | av_num : ∀ n, aval (ANum n).
```]

불리언 값은 굳이 정의하지 않겠습니다. 아래의 `-->b` 정의에 필요하지 않기 때문입니다(왜일까요?). 다만 언어가 조금 더 복잡하다면 필요할 수도 있습니다(왜일까요?).

#linked(57)[```coq
Inductive astep (st : state) : aexp → aexp → Prop :=
  | AS_Id : ∀ (i : string),
      i / st -->a ANum (st i)
  | AS_P₁ : ∀ a₁ a₁' a₂,
      a₁ / st -->a a₁' →
      <{ a₁ + a₂ }> / st -->a <{ a₁' + a₂ }>
  | AS_P₂ : ∀ v₁ a₂ a₂',
      aval v₁ →
      a₂ / st -->a a₂' →
      <{ v₁ + a₂ }>  / st -->a <{ v₁ + a₂' }>
  | AS_P : ∀ (v₁ v₂ : nat),
      <{ v₁ + v₂ }> / st -->a ANum (v₁ + v₂)
  | AS_Minus1 : ∀ a₁ a₁' a₂,
      a₁ / st -->a a₁' →
      <{ a₁ - a₂ }> / st -->a <{ a₁' - a₂ }>
  | AS_Minus2 : ∀ v₁ a₂ a₂',
      aval v₁ →
      a₂ / st -->a a₂' →
      <{ v₁ - a₂ }>  / st -->a <{ v₁ - a₂' }>
  | AS_Minus : ∀ (v₁ v₂ : nat),
      <{ v₁ - v₂ }> / st -->a ANum (v₁ - v₂)
  | AS_Mult1 : ∀ a₁ a₁' a₂,
      a₁ / st -->a a₁' →
      <{ a₁ × a₂ }> / st -->a <{ a₁' × a₂ }>
  | AS_Mult2 : ∀ v₁ a₂ a₂',
      aval v₁ →
      a₂ / st -->a a₂' →
      <{ v₁ × a₂ }>  / st -->a <{ v₁ × a₂' }>
  | AS_Mult : ∀ (v₁ v₂ : nat),
      <{ v₁ × v₂ }> / st -->a ANum (v₁ × v₂)

    where " a '/' st '-->a' a' " := (astep st a a').

Inductive bstep (st : state) : bexp → bexp → Prop :=
| BS_Eq₁ : ∀ a₁ a₁' a₂,
    a₁ / st -->a a₁' →
    <{ a₁ = a₂ }> / st -->b <{ a₁' = a₂ }>
| BS_Eq₂ : ∀ v₁ a₂ a₂',
    aval v₁ →
    a₂ / st -->a a₂' →
    <{ v₁ = a₂ }> / st -->b <{ v₁ = a₂' }>
| BS_Eq : ∀ (v₁ v₂ : nat),
    <{ v₁ = v₂ }> / st -->b
    (if (v₁ =? v₂) then BTrue else BFalse)
| BS_LtEq1 : ∀ a₁ a₁' a₂,
    a₁ / st -->a a₁' →
    <{ a₁ ≤ a₂ }> / st -->b <{ a₁' ≤ a₂ }>
| BS_LtEq2 : ∀ v₁ a₂ a₂',
    aval v₁ →
    a₂ / st -->a a₂' →
    <{ v₁ ≤ a₂ }> / st -->b <{ v₁ ≤ a₂' }>
| BS_LtEq : ∀ (v₁ v₂ : nat),
    <{ v₁ ≤ v₂ }> / st -->b
    (if (v₁ <=? v₂) then BTrue else BFalse)
| BS_NotStep : ∀ b₁ b₁',
    b₁ / st -->b b₁' →
    <{ ¬ b₁ }> / st -->b <{ ¬ b₁' }>
| BS_NotTrue  : <{ ¬ true }> / st  -->b <{ false }>
| BS_NotFalse : <{ ¬ false }> / st -->b <{ true }>
| BS_AndStep : ∀ b₁ b₁' b₂,
    b₁ / st -->b b₁' →
    <{ b₁ && b₂ }> / st -->b <{ b₁' && b₂ }>
| BS_AndTrueStep : ∀ b₂ b₂',
    b₂ / st -->b b₂' →
    <{ true && b₂ }> / st -->b <{ true && b₂' }>
| BS_AndFalse : ∀ b₂,
    <{ false && b₂ }> / st -->b <{ false }>
| BS_AndTrueTrue  : <{ true && true  }> / st -->b <{ true }>
| BS_AndTrueFalse : <{ true && false }> / st -->b <{ false }>

where " b '/' st '-->b' b' " := (bstep st b b').
```]

명령의 의미론이 흥미로운 부분입니다. 이를 제대로 동작하게 하려면 작은 요령 두 가지가 필요합니다.

- `skip`을 "명령 값", 즉 정규형에 도달한 명령으로 사용합니다.

  - 대입 명령은 `skip`(과 갱신된 상태)으로 축약됩니다.
  - 순차 실행 명령은 왼쪽 하위 명령이 `skip`으로 축약될 때까지 기다렸다가, 그것을 버리고 오른쪽 하위 명령으로 축약을 이어 갑니다.

- `while` 명령은 조건문 뒤에 같은 `while`이 이어지는 형태로 변환하여 한 단계 축약합니다.

(뒤의 요령과 같은 효과를 내는 다른 방법도 있지만, 모두 루프 본문의 사본 하나가 축약되는 동안 원래의 `while` 명령을 어딘가에 보관해 둔다는 특징을 공유합니다.)

#linked(58)[```coq
Inductive cstep : (com × state) → (com × state) → Prop :=
  | CS_AsgnStep : ∀ st i a₁ a₁',
      a₁ / st -->a a₁' →
      <{ i := a₁ }> / st --> <{ i := a₁' }> / st
  | CS_Asgn : ∀ st i (n : nat),
      <{ i := n }> / st --> <{ skip }> / (i !-> n ; st)
  | CS_SeqStep : ∀ st c₁ c₁' st' c₂,
      c₁ / st --> c₁' / st' →
      <{ c₁ ; c₂ }> / st --> <{ c₁' ; c₂ }> / st'
  | CS_SeqFinish : ∀ st c₂,
      <{ skip ; c₂ }> / st --> c₂ / st
  | CS_IfStep : ∀ st b₁ b₁' c₁ c₂,
      b₁ / st -->b b₁' →
      <{ if b₁ then c₁ else c₂ end }> / st
      -->
      <{ if b₁' then c₁ else c₂ end }> / st
  | CS_IfTrue : ∀ st c₁ c₂,
      <{ if true then c₁ else c₂ end }> / st --> c₁ / st
  | CS_IfFalse : ∀ st c₁ c₂,
      <{ if false then c₁ else c₂ end }> / st --> c₂ / st
  | CS_While : ∀ st b₁ c₁,
      <{ while b₁ do c₁ end }> / st
      -->
      <{ if b₁ then c₁; while b₁ do c₁ end else skip end }> / st

  where " t '/' st '-->' t' '/' st' " := (cstep (t,st) (t',st')).
```]

== 동시성 Imp <plf-Smallstep-lab178>

마지막으로 이런 정의 스타일의 위력을 보여 주기 위해, 두 하위 명령을 병렬로 실행하고 둘 다 종료하면 종료하는 새로운 형태의 명령으로 Imp를 확장해 봅시다. 스케줄링의 예측 불가능성을 반영하여 하위 명령들의 동작은 임의의 순서로 끼어들 수 있지만, 하위 명령들은 같은 메모리를 공유하며 같은 변수를 읽고 써서 서로 통신할 수 있습니다.

예를 들면 다음과 같습니다.

- 이 프로그램은 한 스레드에서는 `X`를 `0`으로, 다른 스레드에서는 `1`로 설정하므로, 끝났을 때 `X`는 `0`이나 `1` 중 하나로 설정되어 있습니다.

  ```coq
  X := 0 || X := 1
  ```

- 이 프로그램은 끝났을 때 `X`를 `0`, `1`, `2`, `3` 중 하나로 설정된 상태로 남깁니다.

  ```coq
  X := 0; (X := X+2 || X := X+1 || X := 0)
  ```

#linked(59)[```coq
Module CImp.

Inductive com : Type :=
  | CSkip : com
  | CAsgn : string → aexp → com
  | CSeq : com → com → com
  | CIf : bexp → com → com → com
  | CWhile : bexp → com → com
  | CPar : com → com → com. (* <--- 새로 추가: c1||c2 *)

Notation "x '||' y" := (CPar x y)
  (in custom com at level 100, right associativity,
    format "'[v'   x '/' '||' '/ '  y ']'").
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

Inductive cstep : (com × state)  → (com × state) → Prop :=
    (* 기존 부분: *)
  | CS_AsgnStep : ∀ st i a₁ a₁',
      a₁ / st -->a a₁' →
      <{ i := a₁ }> / st --> <{ i := a₁' }> / st
  | CS_Asgn : ∀ st i (n : nat),
      <{ i := n }> / st --> <{ skip }> / (i !-> n ; st)
  | CS_SeqStep : ∀ st c₁ c₁' st' c₂,
      c₁ / st --> c₁' / st' →
      <{ c₁ ; c₂ }> / st --> <{ c₁' ; c₂ }> / st'
  | CS_SeqFinish : ∀ st c₂,
      <{ skip ; c₂ }> / st --> c₂ / st
  | CS_IfStep : ∀ st b₁ b₁' c₁ c₂,
      b₁ / st -->b b₁' →
      <{ if b₁ then c₁ else c₂ end }> / st
      -->
      <{ if b₁' then c₁ else c₂ end }> / st
  | CS_IfTrue : ∀ st c₁ c₂,
      <{ if true then c₁ else c₂ end }> / st --> c₁ / st
  | CS_IfFalse : ∀ st c₁ c₂,
      <{ if false then c₁ else c₂ end }> / st --> c₂ / st
  | CS_While : ∀ st b₁ c₁,
      <{ while b₁ do c₁ end }> / st
      -->
      <{ if b₁ then c₁; while b₁ do c₁ end else skip end }> / st
    (* 새 부분: *)
  | CS_Par1 : ∀ st c₁ c₁' c₂ st',
      c₁ / st --> c₁' / st' →
      <{ c₁ || c₂ }> / st --> <{ c₁' || c₂ }> / st'
  | CS_Par2 : ∀ st c₁ c₂ c₂' st',
      c₂ / st --> c₂' / st' →
      <{ c₁ || c₂ }> / st --> <{ c₁ || c₂' }> / st'
  | CS_ParDone : ∀ st,
      <{ skip || skip }> / st --> <{ skip }> / st

  where " t '/' st '-->' t' '/' st' " := (cstep (t,st) (t',st')).

Notation " t '/' st '-->*' t' '/' st' " :=
   (multi cstep  (t,st) (t',st'))
   (at level 40, st at next level, t' at next level, left associativity).
```]

이 언어의 흥미로운 성질 가운데 하나는 다음 프로그램이 변수 `X`를 아무 값으로나 설정한 채 종료할 수 있다는 사실입니다.

#linked(60)[```coq
Definition par_loop : com :=
  <{
      Y := 1
    ||
      while (Y = 0) do X := X + 1 end
   }>.
```]

특히 `X`를 `0`으로 설정한 채 종료할 수 있습니다.

#linked(61)[```coq
Example par_loop_example_0:
  ∃ st',
       par_loop / empty_st  -->* <{skip}> / st'
    ∧ st' X = 0.
Proof.
  unfold par_loop.
  eexists. split.
  - eapply multi_step.
    + apply CS_Par1. apply CS_Asgn.
    + eapply multi_step.
      × apply CS_Par2. apply CS_While.
      × eapply multi_step.
        -- apply CS_Par2. apply CS_IfStep.
           apply BS_Eq₁. apply AS_Id.
        -- eapply multi_step.
           ++ apply CS_Par2. apply CS_IfStep.
              apply BS_Eq.
           ++ simpl. eapply multi_step.
              ** apply CS_Par2. apply CS_IfFalse.
              ** eapply multi_step.
               --- apply CS_ParDone.
               --- eapply multi_refl.
  - reflexivity.
Qed.
```]

`X`를 `2`로 설정한 채 종료할 수도 있습니다.

다음 증명들은 특히 "깊습니다". 원하는 동작을 보여 주려면 특정한 전략에 따라 작은 걸음 의미론을 따라가야 합니다. 그래서 "강제 불릿(forced bullets)"으로 쓰기에는 좀 어색합니다. 그런데도 이 증명들을 남겨 두는 것은, 작은 걸음 의미론에 의한 평가의 증인이 진행한 단계 수에 비례하는 크기를 가진다는 점을 강조해 주기 때문입니다. 이런 증명을 구성하는 일을 자동화하는 데 도움이 되는 Rocq 택틱을 작성해 보는 것도 흥미로운 연습이 되겠지만, 그런 택틱은 수많은 가능성 가운데서 "탐색"을 해야 할 것입니다.

#linked(62)[```coq
Example par_loop_example_2:
  ∃ st',
       par_loop / empty_st -->* <{skip}> / st'
    ∧ st' X = 2.
Proof.
  unfold par_loop.
  eexists. split.
  - eapply multi_step.
    + apply CS_Par2. apply CS_While.
    + eapply multi_step.
      × apply CS_Par2. apply CS_IfStep.
        apply BS_Eq₁. apply AS_Id.
      × eapply multi_step.
        -- apply CS_Par2. apply CS_IfStep.
           apply BS_Eq.
        -- simpl. eapply multi_step.
           ++ apply CS_Par2. apply CS_IfTrue.
           ++ eapply multi_step.
              ** apply CS_Par2. apply CS_SeqStep.
                 apply CS_AsgnStep. apply AS_P₁. apply AS_Id.
              ** eapply multi_step.
                 --- apply CS_Par2. apply CS_SeqStep.
                     apply CS_AsgnStep. apply AS_P.
                 --- eapply multi_step.
                     +++ apply CS_Par2. apply CS_SeqStep.
                         apply CS_Asgn.
                     +++ eapply multi_step.
                         *** apply CS_Par2. apply CS_SeqFinish.
                         *** eapply multi_step.
                             ---- apply CS_Par2. apply CS_While.
                             ---- eapply multi_step.
                                  ++++ apply CS_Par2. apply CS_IfStep.
                                       apply BS_Eq₁. apply AS_Id.
                                  ++++ eapply multi_step.
                                       **** apply CS_Par2. apply CS_IfStep.
                                            apply BS_Eq.
                                       **** simpl.
                                            eapply multi_step.
                                            ----- apply CS_Par2. apply CS_IfTrue.
                                            ----- eapply multi_step.
                                            +++++ apply CS_Par2. apply CS_SeqStep.
                                            apply CS_AsgnStep. apply AS_P₁. apply AS_Id.
                                            +++++ eapply multi_step.
                                            ***** apply CS_Par2. apply CS_SeqStep.
                                            apply CS_AsgnStep. apply AS_P.
                                            ***** eapply multi_step.
                                            ------ apply CS_Par2. apply CS_SeqStep.
                                            apply CS_Asgn.
                                            ------ eapply multi_step.
                                            ++++++ apply CS_Par1. apply CS_Asgn.
                                            ++++++ eapply multi_step.
                                            ****** apply CS_Par2. apply CS_SeqFinish.
                                            ****** eapply multi_step.
                                            ------- apply CS_Par2. apply CS_While.
                                            ------- eapply multi_step.
                                            +++++++ apply CS_Par2. apply CS_IfStep.
                                            apply BS_Eq₁. apply AS_Id.
                                            +++++++ eapply multi_step.
                                            ******* apply CS_Par2. apply CS_IfStep.
                                            apply BS_Eq.
                                            ******* simpl. eapply multi_step.
                                            -------- apply CS_Par2. apply CS_IfFalse.
                                            -------- eapply multi_step.
                                            ++++++++ apply CS_ParDone.
                                            ++++++++ eapply multi_refl.
  - reflexivity. Qed.
```]

더 일반적으로는\...

=== 연습문제: 별 3개, 표준, 선택 (par\_body\_n\_\_Sn) <plf-Smallstep-lab179>

#linked(63)[```coq
Lemma par_body_n__Sn : ∀ n st,
  st X = n ∧ st Y = 0 →
  par_loop / st -->* par_loop / (X !-> S n ; st).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

=== 연습문제: 별 3개, 표준, 선택 (par\_body\_n) <plf-Smallstep-lab180>

#linked(64)[```coq
Lemma par_body_n : ∀ n st,
  st X = 0 ∧ st Y = 0 →
  ∃ st',
    par_loop / st -->*  par_loop / st' ∧ st' X = n ∧ st' Y = 0.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

\... 위의 루프는 `X`가 어떤 값이든 가진 채로 빠져나올 수 있습니다.

#linked(65)[```coq
Theorem par_loop_any_X:
  ∀ n, ∃ st',
    par_loop / empty_st -->*  <{skip}> / st'
    ∧ st' X = n.
Proof.
  intros n.
  destruct (par_body_n n empty_st).
  - split; reflexivity.
  - rename x into st.
  inversion H as [H' [HX HY] ]; clear H.
  ∃ (Y !-> 1 ; st). split.
    + eapply multi_trans with (par_loop,st).
      × apply H'.
      × eapply multi_step.
        -- apply CS_Par1. apply CS_Asgn.
        -- eapply multi_step.
           ++ apply CS_Par2. apply CS_While.
           ++ eapply multi_step.
              ** apply CS_Par2. apply CS_IfStep.
                 apply BS_Eq₁. apply AS_Id.
              ** rewrite t_update_eq.
                 eapply multi_step.
                 --- apply CS_Par2. apply CS_IfStep.
                     apply BS_Eq.
                 --- simpl. eapply multi_step.
                     +++ apply CS_Par2. apply CS_IfFalse.
                     +++ eapply multi_step.
                         *** apply CS_ParDone.
                         *** apply multi_refl.
    + rewrite t_update_neq.
      × assumption.
      × intro X; inversion X.
Qed.

End CImp.
```]

== 작은 걸음 스택 기계 <plf-Smallstep-lab181>

마지막 예는 _Logical Foundations_의 #xlink(<lf-Imp>)[Imp] 장에 나온 스택 기계 예제에 대한 작은 걸음 의미론입니다.

#linked(66)[```coq
Definition stack := list nat.
Definition prog  := list sinstr.

Inductive stack_step (st : state) : prog × stack → prog × stack → Prop :=
  | SS_Push : ∀ stk n p,
    stack_step st (SPush n :: p, stk)      (p, n :: stk)
  | SS_Load : ∀ stk i p,
    stack_step st (SLoad i :: p, stk)      (p, st i :: stk)
  | SS_P : ∀ stk n m p,
    stack_step st (SPlus :: p, n::m::stk)  (p, (m+n)::stk)
  | SS_Minus : ∀ stk n m p,
    stack_step st (SMinus :: p, n::m::stk) (p, (m-n)::stk)
  | SS_Mult : ∀ stk n m p,
    stack_step st (SMult :: p, n::m::stk)  (p, (m×n)::stk).

Theorem stack_step_deterministic : ∀ st,
  deterministic (stack_step st).
Proof.
  unfold deterministic. intros st x y₁ y₂ H₁ H₂.
  induction H₁; inversion H₂; reflexivity.
Qed.

Definition stack_multistep st := multi (stack_step st).
```]

=== 연습문제: 별 3개, 고급 (compiler\_is\_correct) <plf-Smallstep-lab182>

_Logical Foundations_의 #xlink(<lf-Imp>)[Imp] 장에서 `aexp`에 대해 정의한 `compile`을 떠올려 봅시다. 이제 스택 기계에 대해 `s_compile`이 올바름을 증명하려고 합니다.

Imp에서 작성한 `s_compile` 정의를 여기에 복사한 다음, 스택 기계의 작은 걸음 의미론에 따라 컴파일러가 올바르다는 것이 무엇을 뜻하는지 진술하고, 그것을 증명하세요.

#linked(67)[```coq
(* ...여기에 여러분의 s_compile 정의를 넣으세요... *)

Definition compiler_is_correct_statement : Prop
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Theorem compiler_is_correct : compiler_is_correct_statement.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```]

== 여담: `normalize` 택틱 <plf-Smallstep-lab183>

Rocq에서 프로그래밍 언어의 정의를 가지고 실험할 때, 특정한 구체적인 항이 무엇으로 진행하는지 보고 싶을 때가 많습니다. 즉 `t`가 완전히 구체적인 항이고 `t'`은 알려지지 않은 `t` `-->*` `t'` 꼴의 목표에 대한 증명을 찾고 싶은 것입니다. 이런 증명을 손으로 하기는 꽤 지루합니다. 예를 들어 작은 걸음 관계 `astep`을 사용해 산술식을 축약하는 경우를 생각해 봅시다.

#linked(68)[```coq
Example step_example1 :
  (P (C 3) (P (C 3) (C 4)))
  -->* (C 10).
Proof.
  apply multi_step with (P (C 3) (C 7)).
  - apply ST_P₂.
    + apply v_C.
    + apply ST_PCC.
  - apply multi_step with (C 10).
    + apply ST_PCC.
    + apply multi_refl.
Qed.
```]

한 항이 다른 항으로 정규화됨을 보이는 증명에서는 항이 정규형에 도달할 때까지 `multi_step`을 반복해서 적용해야 합니다. 다행히 중간 단계에 대한 하위 증명들은 충분히 단순해서, 적절한 힌트만 있으면 `auto`로 풀 수 있습니다.

#linked(69)[```coq
Hint Constructors step value : core.
Example step_example1' :
  (P (C 3) (P (C 3) (C 4)))
  -->* (C 10).
Proof.
  eapply multi_step; auto. simpl.
  eapply multi_step; auto. simpl.
  apply multi_refl.
Qed.
```]

다음의 사용자 정의 `Tactic` `Notation` 정의는 이 패턴을 담아냅니다. 또한 항이 어떻게 축약되는지 따라갈 수 있도록 각 단계 전에 현재 목표를 출력합니다.

#linked(70)[```coq
Tactic Notation "print_goal" :=
  match goal with ⊢ ?x ⇒ idtac x end.

Tactic Notation "normalize" :=
  repeat (print_goal; eapply multi_step ;
            [ (eauto 10; fail) | simpl]);
  apply multi_refl.

Example step_example1'' :
  (P (C 3) (P (C 3) (C 4)))
  -->* (C 10).
Proof.
  normalize.
  (* normalize 택틱 안의 print_goal은
     식이 어떻게 축약되었는지 그 과정을 보여 줍니다...
         (P (C 3) (P (C 3) (C 4)) -->* C 10)
         (P (C 3) (C 7) -->* C 10)
         (C 10 -->* C 10)
  *)
Qed.
```]

`normalize` 택틱은 존재 양화로 속박된 변수가 있는 목표에서 시작하여 항의 정규형을 계산하는 간단한 방법도 제공합니다.

#linked(71)[```coq
Example step_example1''' : ∃ e',
  (P (C 3) (P (C 3) (C 4)))
  -->* e'.
Proof.
  eexists. normalize.
Qed.
```]

이번에는 과정이 다음과 같습니다.

```coq
(P (C 3) (P (C 3) (C 4)) -->* ?e')
(P (C 3) (C 7) -->* ?e')
(C 10 -->* ?e')
```

여기서 `?e'`은 eapply가 "추측한" 변수입니다.

=== 연습문제: 별 1개, 표준 (normalize\_ex) <plf-Smallstep-lab184>

#linked(72)[```coq
Theorem normalize_ex : ∃ e',
  (P (C 3) (P (C 2) (C 1)))
  -->* e' ∧ value e'.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

=== 연습문제: 별 1개, 표준, 선택 (normalize\_ex') <plf-Smallstep-lab185>

비교를 위해 `eapply` 대신 `apply`를 사용해 증명해 보세요.

#linked(73)[```coq
Theorem normalize_ex' : ∃ e',
  (P (C 3) (P (C 2) (C 1)))
  -->* e' ∧ value e'.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

```coq
(* 2026-08-24 09:57 *)
```
],
)

#smallstep(..side(ids, parts))

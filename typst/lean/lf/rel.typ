// Rel: 관계의 성질: 이 판의 몫. 본문은 /common/lf/rel.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/lf/rel.typ": rel
#show: chapter

#let ids = (
  "Rel": <lf-Rel>,
  "관계": <lf-Rel--1>,
  "기본 성질": <lf-Rel--2>,
  "부분 함수": <lf-Rel--2-1>,
  "반사적 관계": <lf-Rel--2-2>,
  "추이적 관계": <lf-Rel--2-3>,
  "대칭적 관계와 반대칭적 관계": <lf-Rel--2-4>,
  "동치 관계": <lf-Rel--2-5>,
  "부분 순서와 원순서": <lf-Rel--2-6>,
  "반사 추이 폐포": <lf-Rel--3>,
  "IndProp": <lf-IndProp>,
)

#let tokens = (
  "nat": (body: [`Nat`], batchim: true),
  "le": (body: [`Nat.le`], batchim: false),
  "X": (body: [`α`], batchim: false),
  "next_nat": (body: [`NextNat`], batchim: true),
  "total_relation": (body: [`TotalRelation`], batchim: true),
  "empty_relation": (body: [`EmptyRelation`], batchim: true),
  "clos_refl_trans": (body: [`ClosReflTrans`], batchim: false),
  "clos_refl_trans_1n": (body: [`ClosReflTrans1n`], batchim: true),
  "rt_step": (body: [`ClosReflTrans.step`], batchim: true),
  "rt_trans": (body: [`ClosReflTrans.trans`], batchim: false),
)

#let parts = (
  // Rel
  "Rel 1": [
이 짧은 (선택 사항인) 장에서는 Lean에서 이항 관계에 관한 몇 가지 기본 정의와 정리를 전개합니다. 핵심 정의는 실제로 쓰이는 곳(_Programming Language Foundations_의 #xlink(<plf-Smallstep>)[Smallstep] 장)에서 다시 나오므로, 이런 개념에 이미 익숙한 독자는 이 장을 훑어보기만 하거나 건너뛰어도 괜찮습니다. 하지만 관계는 Lean의 기본 추론 기능을 능숙하게 다루는 연습을 하기에도 좋은 소재이므로, `IndProp` 장을 마친 직후에 이 내용을 살펴보는 것도 도움이 될 것입니다.
],
  "Rel 2": none,
  // 관계
  "relation": ```lean
namespace Rel

def Relation (α : Type) : Type := α → α → Prop
```,
  "관계 1": [
조금 혼란스럽게도, 여기서는 "관계"라는 일반적인 용어를 이 개념의 특정한 한 경우를 가리키는 데 쓰겠습니다. _Programming Language Foundations_의 #xlink(<plf-Smallstep>)[Smallstep] 장도 같은 정의를 씁니다. 따라서 앞으로 Lean 식별자 `Relation`은 언제나 어떤 집합 _위의_ (그 집합과 자기 자신 사이의) 이항 관계를 가리킵니다. 반면 일상적인 수학 영어에서 "관계(relation)"라는 말은 이 특정한 개념을 가리킬 수도 있고, 서로 다를 수도 있는 임의 개수의 집합들 사이의 관계라는 더 일반적인 개념을 가리킬 수도 있습니다. 어느 쪽을 뜻하는지는 언제나 논의의 맥락에서 분명히 드러날 것입니다.
],
  "관계 2": [
```lean
#print Nat.le
#check (Nat.le : Nat → Nat → Prop)
#check (Nat.le : Relation Nat)
```

#output(severity: "information", ```
protected inductive Nat.le : Nat → Nat → Prop
number of parameters: 1
constructors:
Nat.le.refl : ∀ {n : Nat}, n.le n
Nat.le.step : ∀ {n m : Nat}, n.le m → n.le m.succ
```)
],
  "관계 3": [
(출력의 `number of parameters: 1`은 첫 번째 `Nat` 인자가 매개변수라는 뜻입니다. 즉 표준 라이브러리는 `Nat.le`를 `inductive Nat.le (n : Nat) : Nat → Prop`처럼 정의합니다. 왜 `inductive Nat.le : Relation Nat`으로 시작하지 않고 이렇게 썼을까요? 첫 번째 `Nat`을 `:`의 왼쪽에 두고 싶었기 때문입니다. 그렇게 하면 Lean이 `≤`에 관해 추론할 때 쓰기에 조금 더 좋은 귀납 원리를 만들어 줍니다.)
],
  // 기본 성질
  // 부분 함수
  "partial_function": ```lean
def PartialFunction {α : Type} (R : Relation α) : Prop :=
  ∀ (x y₁ y₂ : α), R x y₁ → R x y₂ → y₁ = y₂
```,
  "next_nat": ```lean
inductive NextNat : Nat → Nat → Prop where
  | nn (n : Nat) : NextNat n (n + 1)

#check (NextNat : Relation Nat)

theorem next_nat_partial_function :
    PartialFunction NextNat := by
  unfold PartialFunction
  intro x y₁ y₂ h₁ h₂
  cases h₁
  cases h₂
  rfl
```,
  "le_not_a_partial_function": ```lean
theorem le_not_a_partial_function :
    ¬ (PartialFunction Nat.le) := by
  unfold Not
  unfold PartialFunction
  intro hc
  have nonsense : 0 = 1 := by
    apply hc (x := 0)
    · apply Nat.le.refl
    · apply Nat.le.step
      apply Nat.le.refl
  contradiction
```,
  "연습문제 total_relation_not_partial_function": body => exercise(stars: 2, name: "total_relation_not_partial_function", optional: true, body),
  "total_relation": ```lean
inductive TotalRelation : Nat → Nat → Prop where
  --  여기를 채우세요

theorem total_relation_not_partial_function :
    ¬ (PartialFunction TotalRelation) := by
  sorry
```,
  "연습문제 empty_relation_partial_function": body => exercise(stars: 2, name: "empty_relation_partial_function", optional: true, body),
  "empty_relation": ```lean
inductive EmptyRelation : Nat → Nat → Prop where
  --  여기를 채우세요

theorem empty_relation_partial_function :
    PartialFunction EmptyRelation := by
  sorry
```,
  // 반사적 관계
  "reflexive": ```lean
def Reflexive {α : Type} (R : Relation α) : Prop :=
  ∀ (a : α), R a a

theorem le_reflexive :
    Reflexive Nat.le := by
  unfold Reflexive
  intro n
  apply Nat.le.refl
```,
  // 추이적 관계
  "transitive": ```lean
def Transitive {α : Type} (R : Relation α) : Prop :=
  ∀ (a b c : α), (R a b) → (R b c) → (R a c)

theorem le_trans :
    Transitive Nat.le := by
  intro n m o hnm hmo
  induction hmo with
  | refl =>
    apply hnm
  | step _ ih =>
    apply Nat.le.step
    apply ih

theorem lt_trans :
    Transitive Nat.lt := by
  unfold Nat.lt
  unfold Transitive
  intro n m o hnm hmo
  apply Nat.le.step at hnm
  apply le_trans (a := n + 1) (b := m + 1) (c := o)
  · apply hnm
  · apply hmo
```,
  "연습문제 le_trans_hard_way": body => exercise(stars: 2, name: "lt_trans'", optional: true, body),
  "lt_trans'": ```lean
theorem lt_trans' :
    Transitive Nat.lt := by
  -- m이 o보다 작다는 증거에 대한 귀납법으로 증명하세요.
  unfold Nat.lt
  unfold Transitive
  intro n m o hnm hmo
  induction hmo with
  | refl => sorry
  | @step m' hm'o ih => sorry
```,
  "연습문제 lt_trans''": body => exercise(stars: 2, name: "lt_trans''", optional: true, body),
  "lt_trans''": ```lean
theorem lt_trans'' :
    Transitive Nat.lt := by
  unfold Nat.lt
  unfold Transitive
  intro n m o hnm hmo
  induction o with
  | zero => sorry
  | succ o' ih => sorry
```,
  "le_Sn_le": ```lean
theorem le_of_succ_le (n m : Nat) (h : n + 1 ≤ m) : n ≤ m := by
  apply le_trans (b := n + 1)
  · apply Nat.le.step
    apply Nat.le.refl
  · apply h
```,
  "연습문제 le_S_n": body => exercise(stars: 1, name: "le_of_succ_le_succ", optional: true, body),
  "le_S_n": ```lean
theorem le_of_succ_le_succ (n m : Nat) (h : n + 1 ≤ m + 1) : n ≤ m := by
  sorry
```,
  "연습문제 le_Sn_n_inf": body => exercise(stars: 2, name: "le_not_succ_le_self_inf", optional: true, body),
  "추이적 관계 1": [
정리: 모든 `n`에 대해 `¬(n + 1 ≤ n)`입니다.
],
  "추이적 관계 2": ```lean
--  여기를 채우세요
```,
  "연습문제 le_Sn_n": body => exercise(stars: 1, name: "le_not_succ_le_self", optional: true, body),
  "le_Sn_n": ```lean
theorem le_not_succ_le_self (n : Nat) : ¬ (n + 1 ≤ n) := by
  sorry
```,
  "추이적 관계 3": [
반사성과 추이성은 이후 장들에서 필요한 주요 개념입니다. 하지만 Lean에서 관계를 다루는 연습을 조금 더 해 보기 위해 흔히 쓰이는 다른 성질 몇 가지도 살펴봅시다\...
],
  // 대칭적 관계와 반대칭적 관계
  "symmetric": ```lean
def Symmetric {α : Type} (R : Relation α) : Prop :=
  ∀ (a b : α), (R a b) → (R b a)
```,
  "연습문제 le_not_symmetric": body => exercise(stars: 2, name: "le_not_symmetric", optional: true, body),
  "le_not_symmetric": ```lean
theorem le_not_symmetric :
    ¬ (Symmetric Nat.le) := by
  sorry
```,
  "antisymmetric": ```lean
def Antisymmetric {α : Type} (R : Relation α) : Prop :=
  ∀ (a b : α), (R a b) → (R b a) → a = b
```,
  "연습문제 le_antisymmetric": body => exercise(stars: 2, name: "le_antisymmetric", optional: true, body),
  "le_antisymmetric": ```lean
theorem le_antisymmetric :
    Antisymmetric Nat.le := by
  sorry
```,
  "연습문제 le_step": body => exercise(stars: 2, name: "le_step", optional: true, body),
  "le_step": ```lean
theorem le_step (n m p : Nat) (h₁ : n < m) (h₂ : m ≤ p + 1) : n ≤ p := by
  sorry
```,
  // 동치 관계
  "equivalence": ```lean
def Equivalence {α : Type} (R : Relation α) : Prop :=
  (Reflexive R) ∧ (Symmetric R) ∧ (Transitive R)
```,
  // 부분 순서와 원순서
  "부분 순서와 원순서 1": [
반사적이고 _반_대칭적이며 추이적인 관계를 _부분 순서_(partial order)라고 합니다. 여기서는 줄여서 그냥 "순서(order)"라고 부르겠습니다.
],
  "order": ```lean
def Order {α : Type} (R : Relation α) : Prop :=
  (Reflexive R) ∧ (Antisymmetric R) ∧ (Transitive R)
```,
  "preorder": ```lean
def Preorder {α : Type} (R : Relation α) : Prop :=
  (Reflexive R) ∧ (Transitive R)

theorem le_order :
    Order Nat.le := by
  unfold Order
  constructor
  · -- 반사성
    apply le_reflexive
  · constructor
    · -- 반대칭성
      apply le_antisymmetric
    · -- 추이성
      apply le_trans
```,
  // 반사 추이 폐포
  "반사 추이 폐포 1": [
관계 `R`의 _반사 추이 폐포_(reflexive, transitive closure)란 `R`을 포함하면서 반사적이고 추이적이기도 한 가장 작은 관계입니다. 형식적으로는 다음과 같이 정의합니다. (#link(<lf-IndProp>)[IndProp] 장의 `ReflTransGen`과 같은 정의인데, 여기서는 생성자가 인자를 명시적으로 받습니다.)
],
  "clos_refl_trans": ```lean
inductive ClosReflTrans {α : Type} (R : Relation α) : Relation α where
  | step (x y : α) (h : R x y) : ClosReflTrans R x y
  | refl (x : α) : ClosReflTrans R x x
  | trans (x y z : α)
      (hxy : ClosReflTrans R x y)
      (hyz : ClosReflTrans R y z) :
      ClosReflTrans R x z
```,
  "next_nat_closure_is_le": ```lean
theorem next_nat_closure_is_le (n m : Nat) :
    (n ≤ m) ↔ ((ClosReflTrans NextNat) n m) := by
  constructor
  · -- →
    intro h
    induction h with
    | refl =>
      apply ClosReflTrans.refl
    | @step m _ ih =>
      apply ClosReflTrans.trans (y := m)
      · apply ih
      · apply ClosReflTrans.step
        apply NextNat.nn
  · -- ←
    intro h
    induction h with
    | step x y h =>
      cases h
      apply Nat.le.step
      apply Nat.le.refl
    | refl x =>
      apply Nat.le.refl
    | trans x y z _ _ ih₁ ih₂ =>
      apply le_trans (b := y)
      · apply ih₁
      · apply ih₂
```,
  "clos_refl_trans_1n": ```lean
inductive ClosReflTrans1n {α : Type} (R : Relation α) : α → α → Prop where
  | refl (x : α) : ClosReflTrans1n R x x
  | trans (x y z : α)
      (hxy : R x y) (hrest : ClosReflTrans1n R y z) :
      ClosReflTrans1n R x z
```,
  "rsc_R": ```lean
theorem rsc_R {α : Type} (R : Relation α) (x y : α) (h : R x y) :
    ClosReflTrans1n R x y := by
  apply ClosReflTrans1n.trans (y := y)
  · apply h
  · apply ClosReflTrans1n.refl
```,
  "연습문제 rsc_trans": body => exercise(stars: 2, name: "rsc_trans", optional: true, body),
  "rsc_trans": ```lean
theorem rsc_trans {α : Type} (R : Relation α) (x y z : α)
    (h₁ : ClosReflTrans1n R x y)
    (h₂ : ClosReflTrans1n R y z) :
    ClosReflTrans1n R x z := by
  sorry
```,
  "연습문제 rtc_rsc_coincide": body => exercise(stars: 3, name: "rtc_rsc_coincide", optional: true, body),
  "rtc_rsc_coincide": ```lean
theorem rtc_rsc_coincide {α : Type} (R : Relation α) (x y : α) :
    ClosReflTrans R x y ↔ ClosReflTrans1n R x y := by
  sorry

end Rel
```,
  "반사 추이 폐포 2": none,
)

#rel(..side(ids, parts, tokens: tokens))

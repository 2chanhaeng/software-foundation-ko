// Smallstep: 작은 걸음 연산 의미론: 이 판의 몫. 본문은 /common/plf/smallstep.typ에 있고, 이 파일은 이 판의 레이블(ids),
// 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/plf/smallstep.typ": smallstep
#show: chapter

#let ids = (
  "Smallstep": <plf-Smallstep>,
  "장난감 언어": <plf-Smallstep--2>,
  "관계": <plf-Smallstep--3>,
  "값": <plf-Smallstep--3-1>,
  "강한 진행과 정규형": <plf-Smallstep--3-2>,
  "다단계 축약": <plf-Smallstep--4>,
  "예제": <plf-Smallstep--4-1>,
  "다시 보는 정규형": <plf-Smallstep--4-2>,
  "큰 걸음과 작은 걸음의 동치": <plf-Smallstep--4-3>,
)

#let tokens = (
  "t ==> n": (body: [`t ⇓ n`], batchim: true),
  "P": [`p`],
  "P t₁ t₂": (body: [`p t₁ t₂`], batchim: false),
  "P t₁' t₂": (body: [`p t₁' t₂`], batchim: false),
  "Rel.v": [`Rel`],
  "-->": (body: [`⟶`], batchim: false),
  "-->*": (body: [`⟶*`], batchim: false),
  "step x y₁": (body: [`x ⟶ y₁`], batchim: true),
  "step x y₂": [`x ⟶ y₂`],
  "ST_PCC": (body: [`plus`], batchim: true),
  "ST_P₁": (body: [`plusLeft`], batchim: false),
  "ST_P₂": (body: [`plusRight`], batchim: false),
  "P _": [`p _`],
  "C n": [`c n`],
  "value": [`IsValue`],
  "t --> t'": [`t ⟶ t'`],
  "t = C n": (body: [`t = c n`], batchim: true),
  "t = P t₁ t₂": (body: [`t = p t₁ t₂`], batchim: false),
  "multi R": (body: [`Multi R`], batchim: true),
  "x = y": (body: [`x = y`], batchim: true),
  "R x y": (body: [`R x y`], batchim: true),
  "z₁, z₂, ..., zn": (body: [`z₁`, `z₂` , \..., `zₙ`], batchim: true),
  "z₁ ... zn": (body: [`z₁ ... zₙ`], batchim: true),
  "multi step": [`Multi Step`],
  "t₁ -->* t₂": (body: [`t₁ ⟶* t₂`], batchim: true),
  "t₂ -->* t₃": (body: [`t₂ ⟶* t₃`], batchim: true),
  "t₁ -->* t₃": [`t₁ ⟶* t₃`],
  "normal_form t t'": (body: [`IsNormalFormOf t t'`], batchim: true),
  "C n₁": [`c n₁`],
  "C n₂": [`c n₂`],
  "ST_PCC (2)": (body: [`plus`], batchim: false),
  "P (C n₁) (C n₂)": (body: [`p (c n₁) (c n₂)`], batchim: false),
  "C (n₁ + n₂)": (body: [`c (n₁ + n₂)`], batchim: false),
)

#let parts = (
  // Smallstep
  "FILL_IN_HERE": [
== 큰 걸음 평가와 작은 걸음 평가 <plf-Smallstep--1>

#link(<plf-Slang>)[Slang]에서 본 평가기들은 "큰 걸음" 스타일로 정식화되어 있었습니다. 즉, 주어진 식이 최종 값으로 어떻게 평가되는지를 "한 번의 큰 걸음으로 한꺼번에" 명시합니다.

```
2 + 2 + 3 * 4 ⇓ 16
```
],
  "Smallstep 1": [
큰 걸음 스타일의 또 다른 단점은 좀 더 기술적인 것이지만, 많은 상황에서 그에 못지않게 치명적입니다. 값이 숫자일 _수도_ 있고 숫자의 리스트일 _수도_ 있는 식 언어의 변형을 정의하고 싶다고 해 봅시다. 이렇게 확장한 언어의 구문에서는 `2 + nil` 같은 이상한 식을 쓸 수 있게 되고, 그러면 산술식의 의미론은 이런 식이 어떻게 동작하는지에 대해 무언가를 말해야 합니다. 한 가지 방법은 리스트를 숫자로 보는 어떤 방식을 정해서 모든 산술식이 어떤 숫자로 평가된다는 관례를 유지하는 것입니다. 예를 들어 숫자가 와야 하는 문맥에 리스트가 나타나면 그 리스트를 `0`으로 해석한다고 정할 수 있습니다. 하지만 이것은 좀 억지스러운 땜질입니다.

훨씬 더 자연스러운 접근법은 그냥 식 `2 + nil`의 동작이 _정의되지 않는다_고, 즉 그 식은 어떤 결과로도 평가되지 않는다고 말하는 것입니다. 그리고 이렇게 하기는 쉽습니다. `aeval`과 `beval`을 함수가 아니라 귀납적 명제로 정식화하기만 하면, 이들을 전함수가 아닌 부분 함수로 만들 수 있습니다.

그런데 이제, 루프가 있는 완전한 프로그래밍 언어로 넘어가면 중요해질 미묘한 문제에 부딪힙니다. 그런 언어에서 프로그램이 결과를 내지 못하는 데에는 _서로 전혀 다른 두 가지 이유_가 있을 수 있습니다. 실행이 무한 루프에 빠지기 때문일 수도 있고, 프로그램이 어느 시점에 숫자를 리스트에 더하는 것처럼 말이 안 되는 연산을 하려고 해서 어떤 평가 규칙도 적용할 수 없기 때문일 수도 있습니다.

이 두 결과, 즉 종료하지 않는 것과 잘못된 구성에서 막히는 것은 혼동해서는 안 됩니다. 특히 우리는 첫 번째는 _허용_하고 싶지만(무한 루프의 가능성을 허용하는 것은 일반적인 루프 구문으로 프로그래밍하는 편리함에 대한 대가이므로), 두 번째(이것은 그냥 잘못된 것입니다)는 예를 들어 언어에 일종의 _타입 검사_를 추가해서 _막고_ 싶습니다. 실제로 이것은 _타입_을 다루는 다음 장의 주요 주제가 될 것입니다. 그 첫걸음으로, 종료하지 않는 것과 잘못된 "막힌 상태"를 구별할 수 있게 해 주는 의미론 표현 방법이 필요합니다.

이처럼 여러 이유로, 프로그램의 동작을 정의하고 추론하는 더 세밀한 방법이 있으면 좋겠습니다. 이것이 이번 장의 주제입니다. 우리의 목표는 "큰 걸음" `Eval` 관계를, 주어진 프로그램에 대해 계산의 원자적인 단계들이 어떻게 수행되는지를 명시하는 "작은 걸음" 관계로 바꾸는 것입니다. _작은 걸음_ 스타일에서는 계산을 한 단계 수행해서 식을 더 단순한 꼴로 "축약"하는 방법을 보여 줍니다.

```
2 + 2 + 3 * 4
⟶ 2 + 2 + 12
⟶ 4 + 12
⟶ 16
```
],
  // 장난감 언어
  "tm": [
논의에 드는 지면을 아끼기 위해, 상수와 덧셈만 있는 아주 단순한 언어부터 시작해 봅시다. (간결하게 하려고 생성자 이름으로 한 글자짜리 `c`와 `p`(Constant와 Plus의 머리글자)를 씁니다.) 같은 기법은 더 풍부한 언어로도 그대로 확장됩니다.

```lean
inductive Tm where
  | c (n : Nat)          -- 상수
  | p (t₁ t₂ : Tm)       -- 덧셈
```

함수로 작성한 표준적인 큰 걸음 평가기입니다.

```lean
def evalF (t : Tm) : Nat :=
  match t with
  | .c n => n
  | .p t₁ t₂ => evalF t₁ + evalF t₂
```
],
  "eval": [
이 표기법은 아래의 `notation` 명령으로 선언합니다. 이 명령은 함께 정의하는 `Eval` 관계를 위한 중위 구문으로 `⇓`를 도입하며, 이 연산자가 얼마나 강하게 결합하는지를 나타내는 우선순위도 함께 지정합니다. 이것은 관계에 이름을 붙이는 가벼운 방법입니다. 뒤의 장들에서는 연산자 하나가 아니라 대상 언어 전체에 문법이 필요해지므로, 대신 `declare_syntax_cat`을 씁니다.

#display(centered: true, ```
    -------                (const)
    c n ⇓ n

     t₁ ⇓ n₁
     t₂ ⇓ n₂
-----------------          (plus)
p t₁ t₂ ⇓ n₁ + n₂
```)

```lean
inductive Eval : Tm → Nat → Prop where
  | const (n : Nat) : Eval (.c n) n
  | plus (t₁ t₂ : Tm) (n₁ n₂ : Nat)
      (h₁ : Eval t₁ n₁) (h₂ : Eval t₂ n₂) :
      Eval (.p t₁ t₂) (n₁ + n₂)

notation:50 t " ⇓ " n => Eval t n
```

이제 이에 대응하는 _작은 걸음_ 관계를 보겠습니다. 이 관계는 `t ⟶ t'`으로 씁니다.

#display(centered: true, ```
-----------------------------   (plus)
p (c n₁) (c n₂) ⟶ c (n₁ + n₂)

             t₁ ⟶ t₁'
        ------------------      (plusLeft)
        p t₁ t₂ ⟶ p t₁' t₂

             t₂ ⟶ t₂'
    --------------------------  (plusRight)
    p (c n₁) t₂ ⟶ p (c n₁) t₂'
```)

```lean
namespace SimpleArith1

inductive Step : Tm → Tm → Prop where
  | plus (n₁ n₂ : Nat) :
      Step (.p (.c n₁) (.c n₂)) (.c (n₁ + n₂))
  | plusLeft (t₁ t₁' t₂ : Tm)
      (h : Step t₁ t₁') :
      Step (.p t₁ t₂) (.p t₁' t₂)
  | plusRight (n₁ : Nat) (t₂ t₂' : Tm)
      (h : Step t₂ t₂') :
      Step (.p (.c n₁) t₂) (.p (.c n₁) t₂')

scoped notation:40 t:41 " ⟶ " t':41 => Step t t'
```
],
  "장난감 언어 1": [
잠시 멈추고 단계 관계로 추론하는 예를 몇 가지 확인해 봅시다.
],
  "test_step_1": [
```lean
example :
    (.p
      (.p (.c 1) (.c 3))
      (.p (.c 2) (.c 4))) ⟶
    (.p
      (.c 4)
      (.p (.c 2) (.c 4))) := by
  apply Step.plusLeft; apply Step.plus
```

#exercise(stars: 1, name: "test_step_2")[
덧셈의 오른쪽은 왼쪽이 값이 된 뒤에야 한 단계 진행할 수 있습니다.

```lean
theorem test_step_2 :
    (.p
      (.c 0)
      (.p
        (.c 2)
        (.p
          (.c 1)
          (.c 3))))
      ⟶
    (.p
      (.c 0)
      (.p
        (.c 2)
        (.c 4))) := by
  sorry
```
]

#quiz[
다음 항은 한 단계 진행해 무엇이 됩니까?

```
.p
  (.p
    (.c 1)
    (.c 2))
  (.p
    (.c 1)
    (.c 2))
```

(A) `.c 6`
(B) `.p (.c 3) (.p (.c 1) (.c 2))`
(C) `.p (.p (.c 1) (.c 2)) (.c 3)`
(D) `.p (.c 3) (.c 3)`
(E) 위의 어느 것도 아님

#solution[
(B) `.p (.c 3) (.p (.c 1) (.c 2))`
]
]

#quiz[
이 항은 어떻습니까?

```
.c 1
```

(A) `.c 1`
(B) `.p (.c 0) (.c 1)`
(C) 위의 어느 것도 아님

#solution[
(C) 위의 어느 것도 아님
]
]

```lean
end SimpleArith1
```
],
  // 관계
  "relation": [
타입 `α` 위의 _이항 관계_는 `α`의 원소 두 개를 매개변수로 하는 명제들의 모임, 즉 `α`의 원소 쌍에 대한 명제입니다. 타입 `α` 위의 이항 관계의 타입은 `α → α → Prop`입니다.

```lean
def Relation (α : Type) := α → α → Prop
```
],
  "관계 1": [
관계가 가질 수 있는 간단한 성질 하나는 _결정적_이라는 것입니다. Slang의 큰 걸음 평가와 마찬가지로, 각 원소가 많아야 하나의 원소와 관계를 맺는다는 뜻입니다.

_정리_: 각 `t`에 대해, `t`가 한 단계 진행해 `t'`이 되는 `t'`은 많아야 하나입니다. 이 정리는 첫 번째 단계의 유도에 대한 귀납법으로 증명합니다.
],
  "관계 2": [
- 마찬가지로 하나는 `plusLeft`이고 다른 하나는 `plusRight`인 경우도 일어날 수 없습니다. 그렇다면 `x`가 `p t₁ t₂` 꼴이면서 `t₁`이 `p t₁₁ t₁₂` 꼴이기도 하고 `c n` 꼴이기도 해야 하기 때문입니다.
],
  "deterministic": ```lean
def Deterministic {α : Type} (R : Relation α) : Prop :=
  ∀ x y₁ y₂ : α, R x y₁ → R x y₂ → y₁ = y₂

namespace SimpleArith2

theorem step_deterministic : Deterministic SimpleArith1.Step := by
  intro x y₁ y₂ h₁
  induction h₁ generalizing y₂ with
  | plus n₁ n₂ =>
      intro h₂
      cases h₂ <;> try contradiction
      rfl
  | plusLeft t₁ t₁' t₂ hs ih =>
      intro h₂
      cases h₂ <;> try contradiction
      case plusLeft.plusLeft h => rw [ih _ h]
  | plusRight n₁ t₂ t₂' hs ih =>
      intro h₂
      cases h₂ <;> try contradiction
      case plusRight.plusRight h => rw [ih _ h]

end SimpleArith2
```,
  // 값
  "value": ```lean
inductive IsValue : Tm → Prop where
  | const (n : Nat) : IsValue (.c n)
```,
  "값 1": [
#display(centered: true, ```
-----------------------------  (plus)
p (c n₁) (c n₂) ⟶ c (n₁ + n₂)

             t₁ ⟶ t₁'
        ------------------     (plusLeft)
        p t₁ t₂ ⟶ p t₁' t₂

            IsValue v₁
             t₂ ⟶ t₂'
        ------------------     (plusRight)
        p v₁ t₂ ⟶ p v₁ t₂'
```)
],
  "step": ```lean
inductive Step : Tm → Tm → Prop where
  | plus (n₁ n₂ : Nat) :
      Step (.p (.c n₁) (.c n₂)) (.c (n₁ + n₂))
  | plusLeft (t₁ t₁' t₂ : Tm)
      (h : Step t₁ t₁') :
      Step (.p t₁ t₂) (.p t₁' t₂)
  | plusRight (v₁ t₂ t₂' : Tm)
      (hv : IsValue v₁)
      (h : Step t₂ t₂') :
      Step (.p v₁ t₂) (.p v₁ t₂')

notation:40 t:41 " ⟶ " t':41 => Step t t'
```,
  "연습문제 redo_determinism": body => exercise(stars: 3, name: "redo_determinism", body),
  "값 2": [
- 마찬가지로 하나는 `plusLeft`이고 다른 하나는 `plusRight`인 경우도 일어날 수 없습니다. 그렇다면 `x`가 `p t₁ t₂` 꼴이면서 `t₁`이 `p t₁₁ t₁₂` 꼴인 동시에 값(따라서 `c n` 꼴)이어야 하기 때문입니다.
],
  "step_deterministic": [
이 증명의 대부분은 앞의 증명과 같습니다. 하지만 이 연습문제에서 최대한 많은 것을 얻으려면 형식적 증명을 처음부터 직접 써 보고, 막혔을 때만 앞의 증명을 참고하세요. 이번에는 일어날 수 없는 교차 경우들을 처리할 때 `IsValue`인 항(즉 `c n`)은 한 단계 진행할 수 없다는 사실도 함께 씁니다.

```lean
theorem step_deterministic : Deterministic Step := by
  sorry
```
],
  "step_deterministic 2": none,
  // 강한 진행과 정규형
  "강한 진행과 정규형 1": [
- `t₁`이 한 단계 진행할 수 있으면, `plusLeft`에 의해 `t`도 한 단계 진행할 수 있습니다.
],
  "strong_progress": ```lean
theorem strong_progress (t : Tm) : IsValue t ∨ ∃ t', t ⟶ t' := by
  induction t with
  | c n => left; constructor
  | p t₁ t₂ ih₁ ih₂ =>
      right
      cases ih₁ with
      | inl hv₁ =>
          cases ih₂ with
          | inl hv₂ =>
              cases hv₁ with
              | const n₁ =>
                  cases hv₂ with
                  | const n₂ =>
                      exists .c (n₁ + n₂)
                      apply Step.plus
          | inr h₂ =>
              obtain ⟨t₂', ht₂⟩ := h₂
              exists .p t₁ t₂'
              apply Step.plusRight
              · exact hv₁
              · exact ht₂
      | inr h₁ =>
          obtain ⟨t₁', ht₁⟩ := h₁
          exists .p t₁' t₂
          apply Step.plusLeft
          exact ht₁
```,
  "normal_form": [
"진행한다"는 개념을 확장하면 이 언어의 값에 대해 흥미로운 사실을 알 수 있습니다. 값은 바로 이런 의미에서 진행하지 _않는_ 항들입니다. "진행할 수 없는 항"에 이름을 붙여 봅시다. 이런 항을 _정규형_(normal form)이라고 부르겠습니다.

```lean
def IsNormalForm {α : Type} (R : Relation α) (t : α) : Prop :=
  ¬ ∃ t', R t t'
```

이 정의는 지금 우리가 관심을 두는 항 위의 특정한 단일 단계 축약 관계만이 아니라, 임의의 타입 `α` 위의 _임의의_ 관계 `R`에 대해 정규형이란 무엇인지를 명시한다는 점에 유의하세요. 이 과정의 뒷부분에서 다른 관계에 대해 이야기할 때도 같은 용어를 다시 쓸 것입니다.
],
  "value_is_nf": [
```lean
theorem value_is_nf (v : Tm)
    (h : IsValue v) : IsNormalForm Step v := by
  intro hc
  obtain ⟨t', ht⟩ := hc
  cases h with
  | const n => cases ht

theorem nf_is_value (t : Tm)
    (h : IsNormalForm Step t) : IsValue t := by
  cases strong_progress t with
  | inl hv => exact hv
  | inr hstep => contradiction

theorem nf_same_as_value (t : Tm) :
    IsNormalForm Step t ↔ IsValue t := by
  constructor
  · apply nf_is_value
  · apply value_is_nf
```

이것이 왜 흥미로울까요? `IsValue`는 _구문적_ 개념, 즉 항이 쓰인 모양을 보고 정의되는 개념인 반면, `IsNormalForm`은 _의미론적_ 개념, 즉 항이 어떻게 한 단계 진행하는지를 보고 정의되는 개념이기 때문입니다.
],
  "value_not_same_as_normal_form": [
실제로 정의를 (잘못) 써서 두 개념이 일치하지 _않게_ 만들기는 쉬웠을 것입니다.

예를 들어 `IsValue`를 정의할 때 축약이 끝나지 않은 항 일부까지 포함되도록 정의할 수도 있습니다. (아래의 연습문제 `value_not_same_as_normal_form1`과 그 뒤의 연습문제들을 풀지 않더라도, 그런 항의 예를 하나는 떠올릴 수 있어야 합니다.)

```lean
namespace Temp1

inductive IsValue : Tm → Prop where
  | const (n : Nat) : IsValue (.c n)
  | funny (t₁ : Tm) (n : Nat) : IsValue (.p t₁ (.c n))     -- <---

inductive Step : Tm → Tm → Prop where
  | plus (n₁ n₂ : Nat) : Step (.p (.c n₁) (.c n₂)) (.c (n₁ + n₂))
  | plusLeft (t₁ t₁' t₂ : Tm)
      (h : Step t₁ t₁') :
      Step (.p t₁ t₂) (.p t₁' t₂)
  | plusRight (v₁ t₂ t₂' : Tm)
      (hv : IsValue v₁)
      (h : Step t₂ t₂') :
      Step (.p v₁ t₂) (.p v₁ t₂')
```

#quiz[
이 잘못된 `IsValue` 정의를 쓰면, 다음 항은 0번 이상의 단계를 거쳐 서로 다른 몇 개의 값으로 축약됩니까?

```
.p (.p (.c 1) (.c 2)) (.c 3)
```

#solution[
```
세 개:  `.p (.p (.c 1) (.c 2)) (.c 3)` 자체가 값이고,
`.p (.c 3) (.c 3)`도 값이고, `.c 6`도 값입니다.
```
]
]

#quiz[
다음 항은 `Step`에 의해 (한 단계 만에) 서로 다른 몇 개의 항으로 진행합니까?

```
.p (.p (.c 1) (.c 2)) (.p (.c 3) (.c 4))
```

#solution[
```
두 개: `plusLeft`에 의한 `.p (.c 3) (.p (.c 3) (.c 4))`와
`plusRight`에 의한 `.p (.p (.c 1) (.c 2)) (.c 7)`입니다.
```
]
]

#exercise(stars: 3, name: "value_not_same_as_normal_form1", optional: true)[
```lean
theorem value_not_same_as_normal_form :
    ∃ v, IsValue v ∧ ¬ IsNormalForm Step v := by
  exists .p (.c 0) (.c 0)
  constructor
  · apply IsValue.funny
  · sorry
```
]

```lean
end Temp1
```

#exercise(stars: 2, name: "value_not_same_as_normal_form2", optional: true)[
또는 (역시 잘못된 방식으로) `Step`을 정의할 때 값으로 지정된 것이 더 축약될 수 있게 정의할 수도 있습니다. 이 경우에도 값과 정규형이 같다는 성질을 잃게 됩니다.

```lean
namespace Temp2

inductive IsValue : Tm → Prop where
  | const (n : Nat) : IsValue (.c n)               -- 원래 정의

inductive Step : Tm → Tm → Prop where
  | funny (n : Nat) : Step (.c n) (.p (.c n) (.c 0))     -- <--- NEW
  | plus (n₁ n₂ : Nat) : Step (.p (.c n₁) (.c n₂)) (.c (n₁ + n₂))
  | plusLeft (t₁ t₁' t₂ : Tm)
      (h : Step t₁ t₁') :
      Step (.p t₁ t₂) (.p t₁' t₂)
  | plusRight (v₁ t₂ t₂' : Tm)
      (hv : IsValue v₁)
      (h : Step t₂ t₂') :
      Step (.p v₁ t₂) (.p v₁ t₂')
```

#quiz[
이 정의에서 다음 항은 (정확히 한 단계 만에) 서로 다른 몇 개의 항으로 진행합니까?

```
.p (.c 1) (.c 3)
```

#solution[
```
세 개: `plus`로는 `.c 4`가, `funny`와 함께 쓴 `plusLeft`로는
`.p (.p (.c 1) (.c 0)) (.c 3)`이, `funny`와 함께 쓴 `plusRight`로는
`.p (.c 1) (.p (.c 3) (.c 0))`이 나옵니다.
```
]
]

```lean
theorem value_not_same_as_normal_form :
    ∃ v, IsValue v ∧ ¬ IsNormalForm Step v := by
  exists .c 5
  constructor
  · apply IsValue.const
  · sorry

end Temp2
```
]

#exercise(stars: 3, name: "value_not_same_as_normal_form3", optional: true)[
마지막으로, 값이 _아닌데도_ 한 단계 진행할 수 _없는_ 항이 생기도록 `IsValue`와 `Step`을 정의할 수도 있습니다. 이런 항을 _막혔다_(stuck)고 합니다. 여기서는 의미론의 실수 때문에 이런 일이 생기지만, 올바른 언어 정의에서도 일부 항이 막히도록 허용하는 것이 합리적인 상황도 보게 될 것입니다. (아래에 `plusRight`가 빠져 있음에 유의하세요.)

```lean
namespace Temp3

inductive IsValue : Tm → Prop where
  | const (n : Nat) : IsValue (.c n)

inductive Step : Tm → Tm → Prop where
  | plus (n₁ n₂ : Nat) : Step (.p (.c n₁) (.c n₂)) (.c (n₁ + n₂))
  | plusLeft (t₁ t₁' t₂ : Tm)
      (h : Step t₁ t₁') :
      Step (.p t₁ t₂) (.p t₁' t₂)
```

#quiz[
이 정의에서 다음 항은 (한 단계 만에) 몇 개의 항으로 진행합니까?

```
.p (.c 1) (.p (.c 1) (.c 2))
```

#solution[
하나도 없습니다!
]
]

```lean
theorem value_not_same_as_normal_form :
    ∃ t, ¬ IsValue t ∧ IsNormalForm Step t := by
  exists .p (.c 1) (.p (.c 1) (.c 2))
  constructor
  · sorry
  · sorry

end Temp3
```
]
],
  // 다단계 축약
  "다단계 축약 1": [
지금까지는 _단일 단계 축약_ 관계 `⟶`를 다루었습니다. 이 관계는 프로그램을 실행하는 추상 기계의 개별 단계를 형식화한 것입니다. 같은 기계를 사용해 프로그램을 끝까지 축약하여 최종적으로 어떤 결과를 내는지 알아낼 수도 있습니다. 이는 다음과 같이 형식화할 수 있습니다.
],
  "multi": [
다단계 축약이라는 개념은 여러 가지 단일 단계 관계에 대해 여러 번 재사용하고 싶을 것이므로, 이 개념을 일반적으로 정의해 봅시다. 관계 `R`(예를 들어 단계 관계 `⟶`)이 주어지면, _`R`의 다단계 폐포_라고 부르는 새 관계 `Multi R`을 다음과 같이 정의합니다.

```lean
inductive Multi {α : Type} (R : Relation α) : α → α → Prop where
  | refl (x : α) : Multi R x x
  | step (x y z : α) (h₁ : R x y) (h₂ : Multi R y z) : Multi R x z
```
],
  "다단계 축약 2": [
#display(```
R x₁ z₁,
R z₁ z₂,
...,
R zₙ y.
```)
],
  "다단계 축약 3": ```lean
notation:40 t:41 " ⟶* " t':41 => Multi Step t t'
```,
  "multi_R": [
첫째, 이 관계는 당연히 _반사적_입니다(항은 0번의 단계를 거쳐 자기 자신으로 실행될 수 있습니다). 이는 바로 `Multi.refl` 생성자가 말하는 내용이므로, 이런 목표는 언제나 `exact .refl _`로 닫을 수 있습니다. 이런 상황은 꽤 자주 나오므로, 이 생성자에 `@[refl]` 속성(attribute)을 붙여 _반사성 보조정리_로 등록해 둘 만합니다. 그러면 `rfl` 택틱이 `x = x`를 닫을 때와 똑같이 0단계 실행도 닫아 줍니다.

```lean
attribute [refl] Multi.refl

example : (.c 5 : Tm) ⟶* .c 5 := by rfl
```

이렇게 해 두면 축약 열의 _끝_에서도 득을 봅니다. 마지막 `Multi.step`은 항을 자기 자신과 관계 짓는 목표를 남기는데, 이 목표를 `rfl`이 처리해 줍니다.

```lean
example : (.p (.c 1) (.c 2)) ⟶* .c (1 + 2) := by
  apply Multi.step (y := .c (1 + 2))
  · exact .plus 1 2
  · rfl
```

둘째, 이 관계는 `R`을 _포함_합니다. 즉 단일 단계 축약은 다단계 실행의 특수한 경우입니다. ("`R`의 다단계 폐포"라는 용어에서 "폐포"라는 말이 정당화되는 것은 바로 이 사실 때문입니다.)

```lean
theorem multi_single {α : Type} (R : Relation α) (x y : α)
    (h : R x y) : Multi R x y := by
  apply Multi.step (y := y)
  · exact h
  · rfl
```

셋째, `Multi R`은 _추이적_입니다.

```lean
theorem multi_trans {α : Type} (R : Relation α) (x y z : α)
    (g : Multi R x y) (h : Multi R y z) : Multi R x z := by
  induction g with
  | refl a => exact h
  | step a b c h₁ h₂ ih =>
      apply Multi.step (y := b)
      · exact h₁
      · exact ih h
```
],
  "다단계 축약 4": [
#quiz[
수에 대한 다음 관계 중, 어떤 `R`을 택해도 `Multi R`로 나타낼 _수 없는_ 것은 무엇입니까?

(A) 작거나 같음
(B) 엄격하게 작음
(C) 같음
(D) 위의 어느 것도 아님

#solution[
(B) 엄격하게 작음
]
]
],
  // 예제
  "test_multistep_1": [
```lean
example :
    (.p (.p (.c 0) (.c 3)) (.p (.c 2) (.c 4)))
      ⟶* .c ((0 + 3) + (2 + 4)) := by
  apply Multi.step (y := .p (.c (0 + 3)) (.p (.c 2) (.c 4)))
  · apply Step.plusLeft
    apply Step.plus
  apply Multi.step (y := .p (.c (0 + 3)) (.c (2 + 4)))
  · apply Step.plusRight
    · apply IsValue.const
    · apply Step.plus
  · apply multi_single
    apply Step.plus
```

#exercise(stars: 1, name: "test_multistep_2", optional: true)[
```lean
example : (.c 3 : Tm) ⟶* .c 3 := sorry
```
]

#exercise(stars: 1, name: "test_multistep_3", optional: true)[
```lean
example : (.p (.c 0) (.c 3)) ⟶* .p (.c 0) (.c 3) := sorry
```
]

#exercise(stars: 2, name: "test_multistep_4")[
```lean
theorem test_multistep_4 :
    (.p (.c 0) (.p (.c 2) (.p (.c 0) (.c 3))))
      ⟶* (.p (.c 0) (.c (2 + (0 + 3)))) := by
  sorry
```
]

#exercise(stars: 2, name: "test_multistep_rfl")[
다음 축약을 증명하세요. 축약의 사슬은 `multi_single` 대신 `rfl`로 끝맺으세요.

```lean
theorem test_multistep_rfl :
    (.p (.p (.c 1) (.c 2)) (.c 4)) ⟶* .c ((1 + 2) + 4) := by
  sorry
```
]
],
  // 다시 보는 정규형
  "normal_form_of": [
`t`가 0번 이상의 단계를 거쳐 `t'`으로 축약되고 `t'`이 정규형이면, "`t'`은 `t`의 _정규형 중 하나_이다"라고 말합니다.

```lean
def IsNormalFormOf {α : Type} (R : Relation α) (t t' : α) : Prop :=
  Multi R t t' ∧ IsNormalForm R t'
```
],
  "normal_forms_unique": [
#exercise(stars: 3, name: "normal_forms_unique", optional: true)[
```lean
theorem normal_forms_unique :
    Deterministic (IsNormalFormOf Step) := by
  -- 이 초기 설정을 그대로 사용하기를 권장합니다!
  intro x y₁ y₂ p₁ p₂
  obtain ⟨p₁₁, p₁₂⟩ := p₁
  obtain ⟨p₂₁, p₂₂⟩ := p₂
  sorry
```
]

사실 이 언어에서는 (앞으로 볼 모든 언어에서 그런 것은 아니지만) 더 강한 사실이 성립합니다. _어떤_ 항 `t`든 그 축약은 결국 유한한 단계 안에 정규형에 도달합니다. 즉 `IsNormalFormOf`는 _전함수_입니다. 이럴 때 `Step` 관계가 _정규화한다_(normalizing)고 말합니다. 이를 증명하려면 합동 보조정리가 두어 개 필요합니다.

```lean
def Normalizing {α : Type} (R : Relation α) : Prop :=
  ∀ t, ∃ t', IsNormalFormOf R t t'

theorem multistep_congr_1 (t₁ t₁' t₂ : Tm) (h : t₁ ⟶* t₁') :
    (.p t₁ t₂) ⟶* (.p t₁' t₂) := by
  induction h with
  | refl x => exact .refl _
  | step x y z h₁ h₂ ih =>
      apply Multi.step (y := .p y t₂)
      · apply Step.plusLeft
        exact h₁
      · exact ih
```

#exercise(stars: 2, name: "multistep_congr_2")[
```lean
theorem multistep_congr_2 (v₁ t₂ t₂' : Tm) (hv : IsValue v₁)
    (h : t₂ ⟶* t₂') :
    (.p v₁ t₂) ⟶* (.p v₁ t₂') := by
  sorry
```
]
],
  "다시 보는 정규형 1": [
_정리_: `Step` 관계는 정규화합니다. 즉 모든 `t`에 대해, `t`가 `t'`으로 축약되고 `t'`이 정규형인 어떤 `t'`이 존재합니다.
],
  "step_normalizing": [
- 어떤 `n`에 대해 `t = c n`인 경우. 이때 `t`는 한 단계 진행하지 않으며, `t' = t`입니다. 왼쪽은 반사성으로 유도할 수 있고, 오른쪽은 (a) 값은 정규형이라는 것(`nf_same_as_value`에 의해)과 (b) `t`가 값이라는 것(`const`에 의해)을 관찰하여 유도할 수 있습니다.
- 어떤 `t₁`과 `t₂`에 대해 `t = p t₁ t₂`인 경우. 귀납 가설에 의해 `t₁`과 `t₂`는 각각 정규형 `t₁'`과 `t₂'`으로 축약됩니다. 정규형은 값임(`nf_same_as_value`에 의해)을 떠올려 봅시다. 따라서 어떤 `n₁`과 `n₂`에 대해 `t₁' = c n₁`이고 `t₂' = c n₂`임을 압니다. `multistep_congr_1`과 `multistep_congr_2`를 사용해 `t₁`과 `t₂`에 대한 `⟶*` 유도를 결합하면, `p t₁ t₂`가 여러 단계를 거쳐 `t' = c (n₁ + n₂)`로 축약됨을 증명할 수 있습니다. 마지막으로 `c (n₁ + n₂)`는 값이고, 따라서 정규형이기도 합니다.

```lean
theorem step_normalizing : Normalizing Step := by
  intro t
  induction t with
  | c n =>
      exists .c n
      constructor
      · apply Multi.refl
      · apply (nf_same_as_value _).mpr
        apply IsValue.const
  | p t₁ t₂ ih₁ ih₂ =>
      obtain ⟨t₁', hs₁, hnf₁⟩ := ih₁
      obtain ⟨t₂', hs₂, hnf₂⟩ := ih₂
      obtain ⟨n₁⟩ := (nf_same_as_value _).mp hnf₁
      obtain ⟨n₂⟩ := (nf_same_as_value _).mp hnf₂
      exists .c (n₁ + n₂)
      constructor
      · apply multi_trans _ _ _ _ (multistep_congr_1 t₁ (.c n₁) t₂ hs₁)
        apply multi_trans _ _ _ _ (multistep_congr_2 (.c n₁) t₂ (.c n₂) (.const n₁) hs₂)
        apply multi_single
        apply Step.plus
      · apply (nf_same_as_value _).mpr
        apply IsValue.const
```
],
  // 큰 걸음과 작은 걸음의 동치
  "eval__multistep": [
실제로 같은 것을 정의합니다. 다만 이를 보이려면 약간의 수고가 필요합니다. 세부 사항은 연습문제로 남깁니다. 두 방향의 함의를 따로 살펴봅니다. 먼저, 큰 걸음 평가는 값으로의 다단계 축약을 함의합니다.
],
  "연습문제 multistep_of_eval": body => exercise(stars: 3, name: "multistep_of_eval", body),
  "multistep_of_eval": ```lean
theorem multistep_of_eval (t : Tm) (n : Nat) (h : t ⇓ n) :
    t ⟶* .c n := by
  sorry
```,
  "큰 걸음과 작은 걸음의 동치 1": ```
p t₁ t₂ ⟶            (by plusLeft)
p t₁' t₂ ⟶           (by plusLeft)
p t₁'' t₂ ⟶          (by plusLeft)
...
p (c n₁) t₂ ⟶        (by plusRight)
p (c n₁) t₂' ⟶       (by plusRight)
p (c n₁) t₂'' ⟶      (by plusRight)
...
p (c n₁) (c n₂) ⟶    (by plus)
c (n₁ + n₂)
```,
  "큰 걸음과 작은 걸음의 동치 2": [
이 직관을 형식화하려면 앞에서 본 합동 보조정리들과 함께 `⟶*`의 몇 가지 기본 성질(반사적이고, 추이적이며, `⟶`를 포함한다는 것)을 사용해야 합니다.
],
  "manual_grade_for_eval__multistep_inf": [
#exercise(stars: 3, name: "multistep_of_eval_inf", optional: true, manual: true)[
`multistep_of_eval`의 증명을 자세한 비형식적 증명으로 쓰세요. (종이 위에서 푸는 연습문제입니다. 여기에는 채워 넣을 Lean 증명이 없습니다.)
]

반대 방향을 위해서는 단일 단계 축약과 큰 걸음 평가 사이의 관계를 세우는 보조정리가 하나 필요합니다. 한 단계를 진행해도 큰 걸음 평가의 값은 보존됩니다.

#exercise(stars: 3, name: "eval_of_step")[
```lean
theorem eval_of_step (t t' : Tm) (n : Nat) (hs : t ⟶ t')
    (he : t' ⇓ n) : t ⇓ n := by
  sorry
```
]

모든 정규형은 값이라는 관찰을 따로 떼어 내 두었으니, 이제 작은 걸음 축약이 큰 걸음 평가를 함의한다는 사실은 쉽게 증명할 수 있습니다. 증명은 가설 `IsNormalFormOf t t'` 안에 숨어 있는 다단계 축약 열에 대한 귀납법으로 진행합니다. (증명을 시작하기 전에 진술을 확실히 이해하세요.)

#exercise(stars: 3, name: "eval_of_multistep")[
```lean
theorem eval_of_multistep (t t' : Tm) (h : IsNormalFormOf Step t t') :
    ∃ n, t' = .c n ∧ t ⇓ n := by
  sorry
```
]

#exercise(stars: 3, name: "interp_tm", optional: true)[
항의 큰 걸음 평가를 함수 `evalF`로도 정의했던 것을 기억할 것입니다. 이 함수가 관계로 정의한 의미론과 동치임을 증명하세요. (힌트: 방금 `Eval`과 `multistep`이 동치임을 증명했으니, 논리적으로는 어느 쪽을 택하든 상관없습니다. 하지만 한쪽이 다른 쪽보다 더 쉬울 것입니다!)

```lean
theorem evalF_eval (t : Tm) (n : Nat) : evalF t = n ↔ t ⇓ n := by
  sorry
```
]

== 작은 걸음 Slang <plf-Smallstep--5>

이제 좀 더 본격적인 예를 봅시다. 지금까지 사용한, 생성자가 두 개뿐인 장난감 언어 대신 #link(<plf-Slang>)[Slang] 장에서 다룬 더 풍부한 산술식과 불리언 식(뺄셈, 곱셈, 불리언 연산자까지 갖춘 식)에 대한 작은 걸음 의미론을 정의합니다.

이 식들에 대한 작은 걸음 축약 관계는 지금까지 다룬 작은 언어를 간단히 확장한 것입니다. 읽기 쉽도록 산술 단계 관계와 불리언 단계 관계에 대해 기호 표기법 `⟶a`와 `⟶b`를 도입합니다.

`Slang` 네임스페이스 안에서 작업하면서, `Slang` 장의 산술식과 불리언 식 구문(`Aexp`, `Bexp`)과 큰 걸음 평가기(`Aexp.eval`)를 다시 사용합니다.

```lean
namespace Slang
```

=== 산술식 <plf-Smallstep--5-1>

산술 _값_(아래 작은 걸음 관계의 정규형)은 그저 수 리터럴입니다.

```lean
inductive IsAValue : Aexp → Prop where
  | num (n : Nat) : IsAValue (.num n)
```

다음은 산술식에 대한 작은 걸음 관계입니다. 복합식은 먼저 왼쪽 피연산자를 축약하고, 그것이 값이 되면 오른쪽 피연산자를 축약하며, 둘 다 값이 되면 결과를 계산합니다. (여기서는 `+`에 대한 규칙만 빠짐없이 적어 보입니다. `−`와 `*`에 대한 규칙도 모양이 똑같습니다.)

#display(centered: true, ```
     a₁ ⟶a a₁'
-------------------       (plusLeft)
a₁ + a₂ ⟶a a₁' + a₂

    IsAValue v₁
     a₂ ⟶a a₂'
-------------------       (plusRight)
v₁ + a₂ ⟶a v₁ + a₂'

------------------------  (plus)
n₁ + n₂ ⟶a num (n₁ + n₂)
```)

```lean
inductive AStep : Aexp → Aexp → Prop where
  | plusLeft {a₁ a₁' a₂ : Aexp}
      (h : AStep a₁ a₁') :
      AStep (.plus a₁ a₂) (.plus a₁' a₂)
  | plusRight {v₁ a₂ a₂' : Aexp}
      (hv : IsAValue v₁)
      (h : AStep a₂ a₂') :
      AStep (.plus v₁ a₂) (.plus v₁ a₂')
  | plus (n₁ n₂ : Nat) :
      AStep (.plus (.num n₁) (.num n₂)) (.num (n₁ + n₂))
  | minusLeft {a₁ a₁' a₂ : Aexp}
      (h : AStep a₁ a₁') :
      AStep (.minus a₁ a₂) (.minus a₁' a₂)
  | minusRight {v₁ a₂ a₂' : Aexp}
      (hv : IsAValue v₁)
      (h : AStep a₂ a₂') :
      AStep (.minus v₁ a₂) (.minus v₁ a₂')
  | minus (n₁ n₂ : Nat) :
      AStep (.minus (.num n₁) (.num n₂)) (.num (n₁ - n₂))
  | multLeft {a₁ a₁' a₂ : Aexp}
      (h : AStep a₁ a₁') :
      AStep (.mult a₁ a₂) (.mult a₁' a₂)
  | multRight {v₁ a₂ a₂' : Aexp}
      (hv : IsAValue v₁)
      (h : AStep a₂ a₂') :
      AStep (.mult v₁ a₂) (.mult v₁ a₂')
  | mult (n₁ n₂ : Nat) :
      AStep (.mult (.num n₁) (.num n₂)) (.num (n₁ * n₂))

scoped notation:40 a:41 " ⟶a " a':41 => AStep a a'
```

`AStep`은 정확히 `Aexp → Aexp → Prop` 모양이라는 점에 유의하세요. 즉 앞의 _관계_ 절에서 말한 의미의 `Relation Aexp`입니다. 따라서 그 절에서 정의한 일반적인 어휘(`Deterministic`, `IsNormalForm`, 다단계 폐포 `Multi` 등)를 이 관계에 바로 적용할 수 있습니다.

다음은 한 단계 축약의 예입니다. 왼쪽 피연산자 `3`이 이미 값이므로, 한 단계 진행하는 것은 오른쪽 피연산자입니다.

```lean
example :
    (Aexp.plus (.num 3) (.plus (.num 2) (.num 1)))
      ⟶a (.plus (.num 3) (.num 3)) := by
  apply AStep.plusRight
  · apply IsAValue.num
  · apply AStep.plus
```

#exercise(stars: 2, name: "strong_progress_arith")[
모든 산술식은 값이거나 한 단계 진행할 수 있습니다. 장난감 언어에 대해 증명했던 것과 같은 _강한 진행_ 성질을, 이번에는 더 풍부한 `Slang` 산술식에 대해 증명합니다.

```lean
theorem strong_progress_arith (a : Aexp) :
    IsAValue a ∨ ∃ a', a ⟶a a' := by
  sorry
```
]

=== 불리언 식 <plf-Smallstep--5-2>

불리언 식에 대한 작은 걸음 관계는 비교식의 산술 부분식을 (`⟶a`를 사용해) 축약한 다음 비교를 적용하고, 불리언 리터럴에 대한 `¬`와 `∧`는 단락 평가(short-circuit evaluation)로 처리합니다.

불리언 값은 굳이 정의하지 않겠습니다. 아래 `⟶b`의 정의에는 필요하지 않기 때문입니다(왜일까요?). 다만 언어가 조금 더 복잡했다면 필요했을 수도 있습니다(왜일까요?).

이번에도 대표적인 규칙만 골라 보입니다. `neq`, `le`, `gt`는 `eq`와 같은 패턴을 따릅니다.

#display(centered: true, ```
        a₁ ⟶a a₁'
   -------------------   (eqLeft)
   a₁ = a₂ ⟶b a₁' = a₂

       IsAValue v₁
        a₂ ⟶a a₂'
   -------------------   (eqRight)
   v₁ = a₂ ⟶b v₁ = a₂'

   --------------------  (eq)
   n₁ = n₂ ⟶b (n₁ = n₂)

        b₁ ⟶b b₁'
      -------------      (notStep)
      ¬ b₁ ⟶b ¬ b₁'

    ---------------      (notTrue)
    ¬ true ⟶b false

-------------------      (andFalse)
false ∧ b₂ ⟶b false
```)

형식적인 규칙은 다음과 같습니다.

```lean
inductive BStep : Bexp → Bexp → Prop where
  | eqLeft {a₁ a₁' a₂ : Aexp}
      (h : AStep a₁ a₁') :
      BStep (.eq a₁ a₂) (.eq a₁' a₂)
  | eqRight {v₁ a₂ a₂' : Aexp}
      (hv : IsAValue v₁)
      (h : AStep a₂ a₂') :
      BStep (.eq v₁ a₂) (.eq v₁ a₂')
  | eq (n₁ n₂ : Nat) :
      BStep (.eq (.num n₁) (.num n₂)) (.bool (decide (n₁ = n₂)))
  | neqLeft {a₁ a₁' a₂ : Aexp}
      (h : AStep a₁ a₁') :
      BStep (.neq a₁ a₂) (.neq a₁' a₂)
  | neqRight {v₁ a₂ a₂' : Aexp}
      (hv : IsAValue v₁)
      (h : AStep a₂ a₂') :
      BStep (.neq v₁ a₂) (.neq v₁ a₂')
  | neq (n₁ n₂ : Nat) :
      BStep (.neq (.num n₁) (.num n₂)) (.bool (decide (n₁ ≠ n₂)))
  | leLeft {a₁ a₁' a₂ : Aexp}
      (h : AStep a₁ a₁') :
      BStep (.le a₁ a₂) (.le a₁' a₂)
  | leRight {v₁ a₂ a₂' : Aexp}
      (hv : IsAValue v₁)
      (h : AStep a₂ a₂') :
      BStep (.le v₁ a₂) (.le v₁ a₂')
  | le (n₁ n₂ : Nat) :
      BStep (.le (.num n₁) (.num n₂)) (.bool (decide (n₁ ≤ n₂)))
  | gtLeft {a₁ a₁' a₂ : Aexp}
      (h : AStep a₁ a₁') :
      BStep (.gt a₁ a₂) (.gt a₁' a₂)
  | gtRight {v₁ a₂ a₂' : Aexp}
      (hv : IsAValue v₁)
      (h : AStep a₂ a₂') :
      BStep (.gt v₁ a₂) (.gt v₁ a₂')
  | gt (n₁ n₂ : Nat) :
      BStep (.gt (.num n₁) (.num n₂)) (.bool (decide (n₁ > n₂)))
  | notStep {b₁ b₁' : Bexp}
      (h : BStep b₁ b₁') :
      BStep (.not b₁) (.not b₁')
  | notTrue : BStep (.not (.bool true)) (.bool false)
  | notFalse : BStep (.not (.bool false)) (.bool true)
  | andStep {b₁ b₁' b₂ : Bexp}
      (h : BStep b₁ b₁') :
      BStep (.and b₁ b₂) (.and b₁' b₂)
  | andTrueStep {b₂ b₂' : Bexp} (h : BStep b₂ b₂') :
      BStep (.and (.bool true) b₂) (.and (.bool true) b₂')
  | andFalse (b₂ : Bexp) : BStep (.and (.bool false) b₂) (.bool false)
  | andTrueTrue : BStep (.and (.bool true) (.bool true)) (.bool true)
  | andTrueFalse :
      BStep (.and (.bool true) (.bool false)) (.bool false)

scoped notation:40 b:41 " ⟶b " b':41 => BStep b b'
```

불리언 식의 예입니다. 비교의 왼쪽 피연산자가 먼저 축약됩니다.

```lean
example :
    (Bexp.le (.plus (.num 1) (.num 1)) (.num 3))
      ⟶b (.le (.num 2) (.num 3)) := by
  apply BStep.leLeft
  apply AStep.plus
```

#quiz[
`Slang` 식에 대한 이 작은 걸음 의미론은 다음 성질 가운데 어느 것을 만족합니까? (각각에 대해 예 또는 아니요로 답하세요.)

- 결정성
- 강한 진행(값이 아닌 것은 모두 한 단계 진행한다)
- 값과 정규형이 일치한다(즉 "막힌" 항이 없다)
- 단계 관계가 정규화한다(즉 평가가 언제나 종료한다)

#solution[
네 가지 모두 예입니다. 식의 평가는 언제나 종료하므로 `⟶a`(그리고 `⟶b`)는 정규화합니다.
]
]

이 답 가운데 첫 번째를 실제로 증명해 봅시다. 단계 관계는 둘 다 _결정적_입니다. "오른쪽 피연산자를 한 단계 진행하는" 규칙들에 붙은 값 조건 때문에, 주어진 항에 적용되는 규칙은 언제나 많아야 하나입니다.

#exercise(stars: 3, name: "astep_deterministic")[
산술 단계 관계는 결정적입니다. (구조적으로 보면 장난감 언어에서 했던, 값에 기반한 결정성 증명을 `+`, `−`, `*`에 대해 되풀이한 것입니다. 두 단계가 서로 다른 규칙에서 나오는 불가능한 교차 경우들은 값 `num n`이 한 단계 진행할 수 없다는 사실로 닫힙니다.)

```lean
theorem astep_deterministic : Deterministic AStep := by
  sorry
```
]

#exercise(stars: 3, name: "bstep_deterministic")[
불리언 단계 관계도 결정적입니다. 비교 경우들(`eq`, `neq`, `le`, `gt`)은 피연산자를 `⟶a`로 축약하므로 `astep_deterministic`에서 결정성을 물려받습니다. `¬`와 단락 평가하는 `∧`는 기저 경우만 보탭니다.

```lean
theorem bstep_deterministic : Deterministic BStep := by
  sorry
```
]

=== 비결정적 평가 <plf-Smallstep--5-3>

위의 `⟶a` 관계에는 _왼쪽에서 오른쪽으로_ 진행하는 평가 순서가 박혀 있습니다. `plusRight` 규칙은 왼쪽 피연산자가 이미 값일 때(`IsAValue v₁`)에만 적용될 수 있습니다. 하지만 `+`의 _의미_ 자체는 이런 순서를 전혀 요구하지 않습니다. 오른쪽 피연산자를 먼저 축약해도 되고, 두 피연산자를 번갈아 축약해도 됩니다. 동시 실행 구현이나 최적화 구현이 택할 법한 것이 바로 이런 다양한 순서이므로, 그 선택이 최종 답에 영향을 줄 수 있는지 묻는 것은 자연스럽습니다.

알아봅시다. 두 번째 작은 걸음 관계 `⟶n`을 정의합니다. 이 관계는 `IsAValue` 부수 조건을 _없앤_ 것만 빼면 `⟶a`와 똑같습니다. 즉 어느 피연산자든 언제든지 한 단계 진행할 수 있습니다.

```lean
inductive ANStep : Aexp → Aexp → Prop where
  | plusLeft {a₁ a₁' a₂ : Aexp}
      (h : ANStep a₁ a₁') :
      ANStep (.plus a₁ a₂) (.plus a₁' a₂)
  | plusRight {a₁ a₂ a₂' : Aexp}
      (h : ANStep a₂ a₂') :
      ANStep (.plus a₁ a₂) (.plus a₁ a₂')
  | plus (n₁ n₂ : Nat) :
      ANStep (.plus (.num n₁) (.num n₂)) (.num (n₁ + n₂))
  | minusLeft {a₁ a₁' a₂ : Aexp}
      (h : ANStep a₁ a₁') :
      ANStep (.minus a₁ a₂) (.minus a₁' a₂)
  | minusRight {a₁ a₂ a₂' : Aexp}
      (h : ANStep a₂ a₂') :
      ANStep (.minus a₁ a₂) (.minus a₁ a₂')
  | minus (n₁ n₂ : Nat) :
      ANStep (.minus (.num n₁) (.num n₂)) (.num (n₁ - n₂))
  | multLeft {a₁ a₁' a₂ : Aexp}
      (h : ANStep a₁ a₁') :
      ANStep (.mult a₁ a₂) (.mult a₁' a₂)
  | multRight {a₁ a₂ a₂' : Aexp}
      (h : ANStep a₂ a₂') :
      ANStep (.mult a₁ a₂) (.mult a₁ a₂')
  | mult (n₁ n₂ : Nat) :
      ANStep (.mult (.num n₁) (.num n₂)) (.num (n₁ * n₂))

scoped notation:40 a:41 " ⟶n " a':41 => ANStep a a'
```

`⟶a`와 달리 이 관계는 정말로 비결정적입니다. 어느 피연산자를 진행시키기로 하느냐에 따라 한 항이 서로 다른 두 가지 방식으로 한 단계 진행할 수 있습니다.

```lean
theorem anstep_not_deterministic : ¬ Deterministic ANStep := by
  intro hd
  have s₁ : ANStep (.plus (.plus (.num 1) (.num 1)) (.plus (.num 2) (.num 2)))
      (.plus (.num 2) (.plus (.num 2) (.num 2))) := by
    exact .plusLeft (.plus 1 1)
  have s₂ : ANStep (.plus (.plus (.num 1) (.num 1)) (.plus (.num 2) (.num 2)))
      (.plus (.plus (.num 1) (.num 1)) (.num 4)) := by
    exact .plusRight (.plus 2 2)
  have heq := hd _ _ _ s₁ s₂
  simp at heq
```

놀랍게도 이 비결정성은 최종 답에 영향을 주지 _않습니다_. 핵심은 한 단계 진행이 식의 큰 걸음 _값_을 결코 바꾸지 않는다는 관찰입니다. 어느 피연산자를 진행시키든 `eval`은 보존됩니다.

#exercise(stars: 2, name: "anstep_preserves_eval")[
비결정적 단계를 한 번 진행해도 큰 걸음 값이 바뀌지 않음을 증명하세요. _힌트:_ 단계 유도에 대한 귀납법을 사용합니다. 각 경우는 `eval`과 (귀납 가설이 있는 경우에는) 귀납 가설로부터 곧바로 나옵니다.

```lean
theorem anstep_preserves_eval (a a' : Aexp) (h : a ⟶n a') :
    a.eval = a'.eval := by
  sorry
```
]

다단계 유도에 대한 평범한 귀납법으로 이 사실을 임의의 단계 수로 확장할 수 있습니다.

```lean
theorem multi_anstep_preserves_eval (a a' : Aexp)
    (h : Multi ANStep a a') : a.eval = a'.eval := by
  induction h with
  | refl x => rfl
  | step x y z h₁ _ ih => rw [anstep_preserves_eval x y h₁]; exact ih
```

마침내 두 의미론을 비교할 수 있습니다. 결정적 관계 `⟶a`는 `⟶n`의 _특수한 경우_입니다. 모든 `⟶a` 단계는 `⟶n` 단계이기도 합니다(다만 `IsAValue` 조건까지 지키고 있을 뿐입니다).

```lean
theorem astep_imp_anstep (a a' : Aexp) (h : a ⟶a a') : a ⟶n a' := by
  induction h with
  | plusLeft _ ih => exact .plusLeft ih
  | plusRight _ _ ih => exact .plusRight ih
  | plus n₁ n₂ => exact .plus n₁ n₂
  | minusLeft _ ih => exact .minusLeft ih
  | minusRight _ _ ih => exact .minusRight ih
  | minus n₁ n₂ => exact .minus n₁ n₂
  | multLeft _ ih => exact .multLeft ih
  | multRight _ _ ih => exact .multRight ih
  | mult n₁ n₂ => exact .mult n₁ n₂

theorem multi_astep_imp_anstep (a a' : Aexp)
    (h : Multi AStep a a') : Multi ANStep a a' := by
  induction h with
  | refl x => exact .refl x
  | step x y z h₁ _ ih =>
      apply Multi.step (y := y)
      · apply astep_imp_anstep
        exact h₁
      · exact ih
```

#exercise(stars: 3, name: "astep_anstep_agree")[
이제 조각들을 맞춰 봅시다. 결정적 의미론과 비결정적 의미론이 언제나 _같은_ 최종 결과를 계산한다는 것을 증명하세요. 즉 `a`가 `⟶a`로는 `.num n₁`까지, `⟶n`으로는 `.num n₂`까지 완전히 축약된다면 `n₁ = n₂`입니다.

_힌트:_ `.num n₁`과 `.num n₂`는 둘 다 `⟶n`으로 도달할 수 있고(앞의 것에는 `multi_astep_imp_anstep`을 사용하세요), `⟶n`은 `eval`을 보존합니다.

```lean
theorem astep_anstep_agree (a : Aexp) (n₁ n₂ : Nat)
    (hd : Multi AStep a (.num n₁)) (hn : Multi ANStep a (.num n₂)) :
    n₁ = n₂ := by
  sorry
```
]

따라서 `⟶n`은 진정으로 비결정적이지만, 결국 만들어 내는 값은 완전히 결정되어 있습니다. 게다가 그 값은 결정적 기계(그리고 큰 걸음 평가기)가 계산하는 값과 같습니다. 이처럼 _유일한 결과로의 합류_(confluence)야말로 순수한 식의 평가 순서를 바꾸거나 병렬화할 때 바라는 바로 그 성질입니다.

=== 작은 걸음 스택 기계 <plf-Smallstep--5-4>

마지막 예는 산술식을 평가하는 _스택 기계_의 작은 걸음 의미론입니다. 이 기계의 명령어는 상수를 스택에 넣거나 스택 맨 위의 두 항목을 결합합니다. 기계의 동작은 앞에서 정의한 큰 걸음 함수 `Aexp.eval`과 일치해야 합니다.

_프로그램_은 명령어의 리스트이고, _스택_은 수의 리스트입니다.

```lean
inductive SInstr where
  | push (n : Nat)
  | plus
  | minus
  | mult

abbrev Stack := List Nat
abbrev Prog := List SInstr
```

컴파일러는 위에서 대략 설명한 후위 순서로 코드를 내보냅니다.

```lean
def compile : Aexp → Prog
  | .num n => [.push n]
  | .plus a₁ a₂ => compile a₁ ++ compile a₂ ++ [.plus]
  | .minus a₁ a₂ => compile a₁ ++ compile a₂ ++ [.minus]
  | .mult a₁ a₂ => compile a₁ ++ compile a₂ ++ [.mult]

example :
    compile (.plus (.num 2) (.num 3)) =
      [.push 2, .push 3, .plus] := by
  rfl
```

이제 작은 걸음 기계 자체를 정의합니다. 각 단계는 다음 명령어를 하나 소비하고 스택을 갱신합니다.

```lean
inductive StackStep : Prog × Stack → Prog × Stack → Prop where
  | push (p : Prog) (stk : Stack) (n : Nat) :
      StackStep (.push n :: p, stk) (p, n :: stk)
  | plus (p : Prog) (stk : Stack) (n m : Nat) :
      StackStep (.plus :: p, n :: m :: stk) (p, (m + n) :: stk)
  | minus (p : Prog) (stk : Stack) (n m : Nat) :
      StackStep (.minus :: p, n :: m :: stk) (p, (m - n) :: stk)
  | mult (p : Prog) (stk : Stack) (n m : Nat) :
      StackStep (.mult :: p, n :: m :: stk) (p, (m * n) :: stk)
```

이 기계는 결정적입니다.

```lean
theorem stack_step_deterministic : Deterministic StackStep := by
  intro x y₁ y₂ h₁ h₂
  cases h₁ <;> cases h₂ <;> rfl
```

#exercise(stars: 3, name: "compiler_is_correct", level: "advanced")[
컴파일러가 올바르다는 것을 증명하세요. 즉 컴파일된 프로그램을 빈 스택에서 실행하면 몇 단계를 거쳐 식의 값 하나만 담긴 스택으로 축약됩니다.

_힌트:_ 곧바로 귀납법을 쓰면 증명이 되지 않습니다. 귀납 가설이 너무 약하기 때문입니다. 먼저 _임의의_ 스택 `stk`에서 시작해 `compile a` 뒤에 _임의의_ 나머지 프로그램 `p`가 이어진 것을 실행하는 경우에 대한 더 일반적인 진술을 증명하세요. (`List.append_assoc`으로 `++`의 결합 방향을 바꾸는 것과 `multi_trans`/`multi_single`로 단계들을 이어 붙이는 것, 필요한 것은 이 두 가지입니다.)

```lean
theorem compiler_is_correct (a : Aexp) :
    Multi StackStep (compile a, []) ([], [a.eval]) := by
  sorry
```
]

```lean
end Slang
```

=== `solve_by_elim`을 이용한 자동화 <plf-Smallstep--5-5>

Lean에서 프로그래밍 언어의 정의를 가지고 실험하다 보면, 특정한 항이 무엇으로 진행하는지 알고 싶을 때가 많습니다. 즉 `t ⟶* t'` 꼴의 목표에 대한 증명을 찾고 싶어집니다. 예를 들어 작은 걸음 관계 `AStep`을 사용해 산술식을 축약하는 경우를 생각해 봅시다.

```lean
example : (.p (.c 3) (.p (.c 3) (.c 4))) ⟶* (.c 10) := by
  apply Multi.step (y := .p (.c 3) (.c 7))
  · apply Step.plusRight
    · apply IsValue.const
    · apply Step.plus
  · apply Multi.step (y := .c 10)
    · apply Step.plus
    · apply Multi.refl
```

한 항이 다른 항으로 정규화된다는 증명에서는 항이 정규형에 도달할 때까지 `Multi.step`을 되풀이해 적용해야 하고, 그 사이사이에 아주 간단한 중간 단계들이 끼어듭니다. 다행히 이 과정은 새로운 택틱 `solve_by_elim`으로 자동화할 수 있습니다. 생성자의 리스트를 주면 `solve_by_elim [c₁, c₂, c₃, ...]`은 이 생성자들을 목표에 되풀이해 적용해 봅니다. 또한 간단한 목표를 풀기 위해 `rfl`, `trivial`, `congr` 같은 간단한 택틱과 문맥의 가설도 자동으로 사용해 봅니다. 그래서 예를 들어 위의 증명은 다음과 같이 쓸 수도 있습니다.

```lean
example : (.p (.c 3) (.p (.c 3) (.c 4))) ⟶* (.c 10) := by
  repeat apply Multi.step <;>
    try solve_by_elim [Step.plusRight, Step.plusLeft, Step.plus, IsValue.const]
```

이 간단한 언어의 구체적인 축약 열은 대부분 이 스크립트 하나로 증명할 수 있습니다. 다른 언어에서도 통하게 하려면 그 언어의 생성자들을 `solve_by_elim`에 넘겨 주어야 합니다. 이 책에서 공부할 언어들은 `Step` 관계의 생성자가 아주 많아질 수 있으므로, 그 생성자들을 모두 `solve_by_elim`에 더 쉽게 넘겨 줄 방법이 있으면 좋겠습니다. Lean에는 `auto`가 쓰는 힌트 데이터베이스가 없으므로 Rocq처럼 생성자를 `Hint Constructors`로 등록할 수는 없습니다. 다만 이 장에서는 속성(attribute)과 `solve_by_elim`의 `using` 옵션을 이용해 어느 정도 대체합니다. `attribute` 명령으로 생성자(또는 보조정리)를 `solve_by_elim`에서 쓰도록 등록할 수 있습니다.

#details(summary: [속성])[
아래 명령은 이 생성자들 모두에 `SimpleArith` 속성을 붙입니다. 그러면 `solve_by_elim`을 쓸 때 이 속성을 사용해 이 생성자들을 모두 자동으로 끌어올 수 있습니다. 하지만 Lean의 제약 때문에 이 속성은 다른 파일에서 미리 선언해 두어야 합니다. 여기서 속성을 만들고 곧바로 사용할 수는 없습니다.

이 책에서는 Mathlib 같은 라이브러리에서 흔히 쓰는 방식을 따라, 사용할 속성을 모두 `AttributeDecls.lean`이라는 파일에 미리 선언해 두었습니다.
]

```lean
attribute [SimpleArith]
  Step.plusRight Step.plusLeft Step.plus IsValue.const
```

이제 다음과 같이 `using` 옵션을 주면, `solve_by_elim`은 주어진 속성으로 등록해 둔 생성자를 모두 사용해 봅니다.

```lean
example : (.p (.c 3) (.p (.c 3) (.c 4))) ⟶* (.c 10) := by
  repeat apply Multi.step <;>
    try solve_by_elim using SimpleArith
```

이 모든 것을 축약 열을 풀기 위한 전용 택틱으로 묶을 수 있습니다. 이 택틱을 `normalize`라고 부르겠습니다.

```lean
syntax "normalize" " using " ident,+ : tactic

macro_rules
  | `(tactic| normalize using $xs,*) =>
    `(tactic|
      first
      | apply Multi.refl
      | (apply Multi.step
         · solve_by_elim (maxDepth := 15) (constructor := false) only using $xs,*
         · normalize using $xs,*))
```

짜잔!

```lean
example : (.p (.c 3) (.p (.c 3) (.c 4))) ⟶* (.c 10) := by
  normalize using SimpleArith
```

#exercise(stars: 1, name: "normalize_ex")[
`normalize` 택틱을 사용해 다음을 증명하세요. 항 `e'`은 직접 제시해야 합니다.

```lean
theorem normalize_ex :
    exists e', (.p (.c 3) (.p (.c 2) (.c 1))) ⟶* e' ∧ IsValue e' := by
  sorry
```
]
],
)

#smallstep(..side(ids, parts, tokens: tokens))

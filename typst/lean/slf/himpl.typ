// Himpl: 힙 함축: 이 판의 몫. 본문은 /common/slf/himpl.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/slf/himpl.typ": himpl
#show: chapter

#let ids = (
  "Himpl": <slf-Himpl>,
  "첫 번째 훑어보기": <slf-Himpl--1>,
  "함축의 정의": <slf-Himpl--1-1>,
  "사후 조건에 대한 함축": <slf-Himpl--1-2>,
  "함축에 대한 프레임 규칙": <slf-Himpl--1-3>,
  "함축을 증명하는 규칙": <slf-Himpl--1-4>,
  "연습문제: 별 2개, 표준, 특히 유용 (himpl_hstar_hpure_r).": <slf-Himpl--1-4-1>,
  "연습문제: 별 2개, 표준, 특히 유용 (himpl_hstar_hpure_l).": <slf-Himpl--1-4-2>,
  "연습문제: 별 2개, 표준, 선택 (himpl_hexists_r).": <slf-Himpl--1-4-3>,
  "연습문제: 별 2개, 표준, 특히 유용 (himpl_hexists_l).": <slf-Himpl--1-4-4>,
  "힙 술어에서 정보 추출하기": <slf-Himpl--1-5>,
  "힙에 이름을 붙이는 규칙": <slf-Himpl--1-5-1>,
  "xsimpl 택틱": <slf-Himpl--1-6>,
  "좌변의 순수 사실과 양화사를 추출하는 xsimpl": <slf-Himpl--1-6-1>,
  "좌변과 우변의 힙 술어를 소거하는 xsimpl": <slf-Himpl--1-6-2>,
  "우변의 순수 사실과 양화사를 인스턴스화하는 xsimpl": <slf-Himpl--1-6-3>,
  "사후 조건 사이의 함축에 대한 xsimpl": <slf-Himpl--1-6-4>,
  "예: xpull와 xsimpl를 이용한 함축 증명": <slf-Himpl--1-6-5>,
  "xchange 택틱": <slf-Himpl--1-7>,
  "참인 함축과 거짓인 함축 가려내기": <slf-Himpl--1-8>,
  "더 자세히": <slf-Himpl--2>,
  "함축을 손으로 증명하기": <slf-Himpl--2-1>,
  "xchange 택틱의 내부": <slf-Himpl--2-2>,
  "선택 학습 자료": <slf-Himpl--3>,
  "함축 규칙의 증명": <slf-Himpl--3-1>,
  "역사적 배경": <slf-Himpl--3-2>,
)

#let tokens = (
  "hprop": (body: [`HProp`], batchim: true),
  "\\∃": (body: [`\exists`], batchim: false),
  "(\\∃": (body: [`(\exists`], batchim: false),
  "triple": (body: [`Triple`], batchim: true, rieul: true),
  "LibSepSimpl.v": (body: [`LibSepSimpl.lean`], batchim: true),
  "functional_extensionality": (body: [`funext`], batchim: false),
  "A→hprop": (body: [`A → HProp`], batchim: true),
  "\\{p}": (body: [`{p}`], batchim: false),
  "\\∃ (H₀:hprop), H₀": (body: [`\exists (H₀ : HProp), H₀`], batchim: true),
  "\\∃ h, \\[H h] \\* (= h))": (body: [`\exists h, \[H h] \* (· = h)`], batchim: false),
  "rewrite": (body: [`rw`], batchim: false),
)

#let parts = (
  // Himpl
  "Himpl 1": ```lean
-- 이 장의 앞부분은 앞 장의 네임스페이스 `SLF.Hprop`에 이어서 정의를
-- 덧붙입니다. 그래서 `open SLF.Hprop` 하나로 두 장의 힙 술어와 함축을 함께
-- 쓸 수 있습니다. 뒤의 `XsimplTactic`과 `EntailmentRulesProofs`는 이 장의
-- 네임스페이스 `SLF.Himpl` 안에 둡니다.
namespace SLF.Hprop

open SLF.LibSepFmap (Fmap)
open SLF.LibSepReference (Val Loc)
```,
  // 첫 번째 훑어보기
  "triple_conseq_frame": code-role("display")[```lean
theorem triple_conseq_frame (H₂ H₁ : HProp) (Q₁ : Val → HProp) (t : Trm) (H : HProp)
    (Q : Val → HProp) :
    Triple t H₁ Q₁ →
    H ==> H₁ \* H₂ →
    Q₁ \*+ H₂ ===> Q →
    Triple t H Q
```],
  "첫 번째 훑어보기 1": [
이 장의 스크립트는 Lean의 `apply`, `exact`, `refine`을 그대로 씁니다. TLC의 `applys`는 보조정리에 인자 몇 개를 (처음으로 맞아떨어지는 자리부터 차례로) 넘기는 `eapply`의 강화판인데, Lean에서는 `exact L _ _ x _ y`처럼 이름을 대지 않는 인자 자리에 밑줄을 쓰면 같은 효과를 얻습니다. 밑줄 자리는 단일화로 채워지고, `?_`로 쓴 자리는 새 하위 목표가 됩니다.
],
  // 함축의 정의
  "himpl": ```lean
def himpl (H₁ H₂ : HProp) : Prop :=
  ∀ (h : Heap), H₁ h → H₂ h

scoped infix:55 " ==> " => himpl
```,
  "himpl_refl": ```lean
theorem himpl_refl (H : HProp) :
    H ==> H := by
  intro h M
  exact M

theorem himpl_trans (H₂ H₁ H₃ : HProp) :
    (H₁ ==> H₂) →
    (H₂ ==> H₃) →
    (H₁ ==> H₃) := by
  intro M₁ M₂ h H1h
  exact M₂ h (M₁ h H1h)
```,
  "연습문제 himpl_antisym": body => exercise(stars: 1, name: "himpl_antisym", optional: true, body),
  "himpl_antisym": ```lean
theorem himpl_antisym (H₁ H₂ : HProp) :
    (H₁ ==> H₂) →
    (H₂ ==> H₁) →
    H₁ = H₂ := by
  sorry
```,
  // 사후 조건에 대한 함축
  "qimpl": ```lean
def qimpl (Q₁ Q₂ : Val → HProp) : Prop :=
  ∀ (v : Val), Q₁ v ==> Q₂ v

scoped infix:55 " ===> " => qimpl
```,
  "qimpl_refl": ```lean
theorem qimpl_refl (Q : Val → HProp) :
    Q ===> Q := by
  intro v
  apply himpl_refl

theorem qimpl_trans (Q₂ Q₁ Q₃ : Val → HProp) :
    (Q₁ ===> Q₂) →
    (Q₂ ===> Q₃) →
    (Q₁ ===> Q₃) := by
  intro M₁ M₂ v
  exact himpl_trans _ _ _ (M₁ v) (M₂ v)
```,
  "연습문제 qimpl_antisym": body => exercise(stars: 1, name: "qimpl_antisym", optional: true, body),
  "qimpl_antisym": ```lean
theorem qimpl_antisym (Q₁ Q₂ : Val → HProp) :
    (Q₁ ===> Q₂) →
    (Q₂ ===> Q₁) →
    (Q₁ = Q₂) := by
  sorry
```,
  // 함축에 대한 프레임 규칙
  "himpl_frame_l": ```lean
axiom himpl_frame_l (H₂ H₁ H₁' : HProp) :
    H₁ ==> H₁' →
    (H₁ \* H₂) ==> (H₁' \* H₂)
```,
  // 함축을 증명하는 규칙
  // 연습문제: 별 2개, 표준, 특히 유용 (himpl_hstar_hpure_r).
  "himpl_hstar_hpure_r": ```lean
theorem himpl_hstar_hpure_r (P : Prop) (H H' : HProp) :
    P →
    (H ==> H') →
    H ==> (\[P] \* H') := by
  sorry
```,
  // 연습문제: 별 2개, 표준, 특히 유용 (himpl_hstar_hpure_l).
  "himpl_hstar_hpure_l": ```lean
theorem himpl_hstar_hpure_l (P : Prop) (H H' : HProp) :
    (P → H ==> H') →
    (\[P] \* H) ==> H' := by
  sorry
```,
  // 연습문제: 별 2개, 표준, 선택 (himpl_hexists_r).
  "himpl_hexists_r": ```lean
theorem himpl_hexists_r {A : Type} (x : A) (H : HProp) (J : A → HProp) :
    (H ==> J x) →
    H ==> (\exists x, J x) := by
  sorry
```,
  // 연습문제: 별 2개, 표준, 특히 유용 (himpl_hexists_l).
  "himpl_hexists_l": ```lean
theorem himpl_hexists_l {A : Type} (H : HProp) (J : A → HProp) :
    (∀ x, J x ==> H) →
    (\exists x, J x) ==> H := by
  sorry
```,
  // 힙 술어에서 정보 추출하기
  "hstar_hsingle_same_loc": ```lean
theorem hstar_hsingle_same_loc (p : Loc) (v₁ v₂ : Val) :
    (p ~~> v₁) \* (p ~~> v₂) ==> \[False] := by
```,
  "힙 술어에서 정보 추출하기 1": code-role("display")[```lean
example : ∀ (p : Loc) (v₁ v₂ : Val),
    Fmap.Disjoint (Fmap.single p v₁) (Fmap.single p v₂) →
    False := by
  exact Fmap.disjoint_single_single_same_inv
```],
  "힙 술어에서 정보 추출하기 2": ```lean
  unfold hsingle
  rintro h ⟨h₁, h₂, E₁, E₂, D, E⟩
  exfalso
  subst E₁ E₂
  exact Fmap.disjoint_single_single_same_inv _ _ _ D
```,
  // 힙에 이름을 붙이는 규칙
  "힙에 이름을 붙이는 규칙 1": [
`(· = h)`는 `fun h' => h' = h`의 줄임 표기로, `h`와 정확히 같은 힙만 받아들이는 힙 술어를 뜻합니다.
],
  "연습문제 hexists_named_eq": body => exercise(stars: 3, name: "hexists_named_eq", optional: true, body),
  "hexists_named_eq": ```lean
theorem hexists_named_eq (H : HProp) :
    H = (\exists h, \[H h] \* (· = h)) := by
  sorry
```,
  // xsimpl 택틱
  "xsimpl 택틱 1": [
`xsimpl` 택틱을 쓸 수 있도록, 네임스페이스 `XsimplTactic` 안에서 `SLF.LibSepReference`를 열고(`open`) `SLF.LibSepSimpl`의 택틱을 `open scoped`로 가져옵니다. 이 네임스페이스는 `SLF.Hprop` 바깥에 있으므로, 분리 논리 연산자와 함축은 `SLF.LibSepReference`의 정의를 가리키게 됩니다. 이 정의들은 `Hprop`과 이 장의 앞부분에서 제시한 정의와 본질적으로 같습니다.
],
  "xsimpl 택틱 2": ```lean
end SLF.Hprop

-- `SLF.Himpl.XsimplTactic`은 `SLF.Hprop` 바깥에 있으므로, 여기서
-- `SLF.LibSepReference`를 열면 연산자와 보조정리의 이름이 모두 라이브러리의
-- 것을 가리킵니다.
namespace SLF.Himpl

namespace XsimplTactic

open SLF.TLC SLF.LibSepFmap SLF.LibSepVar SLF.LibSepReference
open scoped SLF.LibSepSimpl
```,
  // 좌변의 순수 사실과 양화사를 추출하는 xsimpl
  "xsimpl_demo_lhs_hpure": [
#code-role("error")[```lean
theorem xsimpl_demo_lhs_hpure (H₁ H₂ H₃ H₄ : HProp) (n : Int) :
    H₁ \* H₂ \* \[n > 0] \* H₃ ==> H₄ := by
  xsimpl
  intro Hn
```]

#output(severity: "error", ```
unsolved goals
H₁ H₂ H₃ H₄ : HProp
n : Int
Hn : n > 0
⊢ H₁ \* H₂ \* H₃ ==> H₄
```)
],
  "좌변의 순수 사실과 양화사를 추출하는 xsimpl 1": ```lean
theorem xsimpl_demo_lhs_hpure (H₁ H₂ H₃ H₄ : HProp) :
    H₁ \* H₂ \* \[False] \* H₃ ==> H₄ := by
  xsimpl
```,
  "xsimpl_demo_lhs_hexists": [
#code-role("error")[```lean
theorem xsimpl_demo_lhs_hexists (H₁ H₂ H₃ H₄ : HProp) (p : Loc) :
    H₁ \* \exists (n : Int), (p ~~> n \* H₂) \* H₃ ==> H₄ := by
  xsimpl
  intro n
```]

#output(severity: "error", ```
unsolved goals
H₁ H₂ H₃ H₄ : HProp
p : Loc
n : Int
⊢ H₁ \* p ~~> ↑n \* H₂ \* H₃ ==> H₄
```)
],
  "xsimpl_demo_lhs_several": [
#code-role("error")[```lean
theorem xsimpl_demo_lhs_several (H₁ H₂ H₃ H₄ : HProp) (p q : Loc) :
    H₁ \* \exists (n : Int), (p ~~> n \* \[n > 0] \* H₂) \* \[p ≠ q] \* H₃ ==> H₄ := by
  xsimpl
  intro n Hn Hp
```]

#output(severity: "error", ```
unsolved goals
H₁ H₂ H₃ H₄ : HProp
p q : Loc
n : Int
Hn : n > 0
Hp : p ≠ q
⊢ H₁ \* p ~~> ↑n \* H₂ \* H₃ ==> H₄
```)
],
  // 좌변과 우변의 힙 술어를 소거하는 xsimpl
  "xsimpl_demo_cancel_one": [
#code-role("error")[```lean
theorem xsimpl_demo_cancel_one (H₁ H₂ H₃ H₄ H₅ H₆ H₇ : HProp) :
    H₁ \* H₂ \* H₃ \* H₄ ==> H₅ \* H₆ \* H₂ \* H₇ := by
  xsimpl
```]

#output(severity: "error", ```
unsolved goals
H₁ H₂ H₃ H₄ H₅ H₆ H₇ : HProp
⊢ H₁ \* H₃ \* H₄ ==> H₅ \* H₆ \* H₇
```)
],
  "xsimpl_demo_cancel_many": [
#code-role("error")[```lean
theorem xsimpl_demo_cancel_many (H₁ H₂ H₃ H₄ H₅ : HProp) :
    H₁ \* H₂ \* H₃ \* H₄ ==> H₄ \* H₃ \* H₅ \* H₂ := by
  xsimpl
```]

#output(severity: "error", ```
unsolved goals
H₁ H₂ H₃ H₄ H₅ : HProp
⊢ H₁ ==> H₅
```)
],
  "xsimpl_demo_cancel_all": ```lean
theorem xsimpl_demo_cancel_all (H₁ H₂ H₃ H₄ : HProp) :
    H₁ \* H₂ \* H₃ \* H₄ ==> H₄ \* H₃ \* H₁ \* H₂ := by
  xsimpl
```,
  // 우변의 순수 사실과 양화사를 인스턴스화하는 xsimpl
  "xsimpl_demo_rhs_hpure": [
#code-role("error")[```lean
theorem xsimpl_demo_rhs_hpure (H₁ H₂ H₃ : HProp) (n : Int) :
    H₁ ==> H₂ \* \[n > 0] \* H₃ := by
  xsimpl
```]

#output(severity: "error", ```
unsolved goals
H₁ H₂ H₃ : HProp
n : Int
⊢ n > 0

H₁ H₂ H₃ : HProp
n : Int
⊢ H₁ ==> H₂ \* H₃
```)
],
  "우변의 순수 사실과 양화사를 인스턴스화하는 xsimpl 1": [
우변에서 존재 양화사를 만나면 `xsimpl` 택틱은 물음표로 표시되는 단일화 변수, 즉 Lean 용어로 "메타 변수(metavariable)"를 도입합니다. 여기서 `xsimpl`는 `\exists n, .. p ~~> n ..`을 `.. p ~~> ?n ..`로 바꾸는데, 이때 `?n`이 메타 변수입니다.
],
  "xsimpl_demo_rhs_hexists": [
#code-role("error")[```lean
theorem xsimpl_demo_rhs_hexists (H₁ H₂ H₃ H₄ : HProp) (p : Loc) :
    H₁ ==> H₂ \* \exists (n : Int), (p ~~> n \* H₃) \* H₄ := by
  xsimpl
```]

#output(severity: "error", ```
unsolved goals
H₁ H₂ H₃ H₄ : HProp
p : Loc
⊢ H₁ ==> H₂ \* p ~~> ↑?n \* H₃ \* H₄
```)
],
  "우변의 순수 사실과 양화사를 인스턴스화하는 xsimpl 2": [
위의 남은 목표에 보이는 `?n`은 `Int` 타입의 메타 변수로, 존재 양화된 변수 `n`에 할당될 값에 해당합니다.
],
  "우변의 순수 사실과 양화사를 인스턴스화하는 xsimpl 3": none,
  "우변의 순수 사실과 양화사를 인스턴스화하는 xsimpl 4": [
메타 변수는 이후 소거 단계의 결과로 인스턴스화되는 경우가 많습니다. 예를 들어 아래 예에서 `xsimpl`는 존재 양화된 변수 `n`을 `?n`으로 인스턴스화한 다음, 우변의 `p ~~> ?n`을 좌변의 `p ~~> 3`과 맞대어 소거하며, 그 과정에서 `?n`을 `3`과 단일화합니다. 그 결과 메타 변수 `?n`은 한 번도 눈에 보이지 않습니다.
],
  "xsimpl_demo_rhs_hexists_unify": [
#code-role("error")[```lean
theorem xsimpl_demo_rhs_hexists_unify (H₁ H₂ H₃ H₄ : HProp) (p : Loc) :
    H₁ \* (p ~~> 3) ==> H₂ \* \exists (n : Int), (p ~~> n \* H₃) \* H₄ := by
  xsimpl
```]

#output(severity: "error", ```
unsolved goals
H₁ H₂ H₃ H₄ : HProp
p : Loc
⊢ H₁ ==> H₂ \* H₃ \* H₄
```)
],
  "우변의 순수 사실과 양화사를 인스턴스화하는 xsimpl 5": [
메타 변수의 인스턴스화는 함축 안에 같은 변수가 한 번 더 나타날 때에만 관찰할 수 있습니다. 앞의 예를 다듬은 다음 예에서, 우변에 나타나는 단언 `n > 0`이 증명 의무 `3 > 0`으로 바뀌는 것을 눈여겨보세요. 이는 `p ~~> n`을 `p ~~> 3`과 맞대어 소거할 때 `n`이 `3`과 단일화되기 때문입니다.
],
  "xsimpl_demo_rhs_hexists_unify_view": [
#code-role("error")[```lean
theorem xsimpl_demo_rhs_hexists_unify_view (H₁ H₂ H₄ : HProp) (p : Loc) :
    H₁ \* (p ~~> 3) ==> H₂ \* \exists (n : Int), (p ~~> n \* \[n > 0]) \* H₄ := by
  xsimpl
```]

#output(severity: "error", ```
unsolved goals
H₁ H₂ H₄ : HProp
p : Loc
⊢ 3 > 0

H₁ H₂ H₄ : HProp
p : Loc
⊢ H₁ ==> H₂ \* H₄
```)
],
  "우변의 순수 사실과 양화사를 인스턴스화하는 xsimpl 6": [
실제로는 대부분의 경우 `xsimpl`가 우변의 존재 양화사를 인스턴스화한 다음, 함축에서 남은 부분을 처리합니다. 전형적인 예 두 가지를 보겠습니다.
],
  "xsimpl_demo_rhs_exists_solved_1": ```lean
theorem xsimpl_demo_rhs_exists_solved_1 (p : Loc) :
    p ~~> 3 ==>
    \exists (n : Int), p ~~> n := by
  xsimpl

theorem xsimpl_demo_rhs_exists_solved_2 (p q : Loc) :
    p ~~> 3 \* q ~~> 3 ==>
    \exists (n : Int), p ~~> n \* q ~~> n := by
  xsimpl
```,
  "xsimpl_demo_rhs_hints": [
#code-role("error")[```lean
theorem xsimpl_demo_rhs_hints (H₁ : HProp) (p q : Loc) :
    H₁ ==> \exists (n m : Int), (p ~~> n \* q ~~> m) := by
  xsimpl 8 9
```]

#output(severity: "error", ```
unsolved goals
H₁ : HProp
p q : Loc
⊢ H₁ ==> p ~~> ↑8 \* q ~~> ↑9
```)
],
  "우변의 순수 사실과 양화사를 인스턴스화하는 xsimpl 7": [
두 존재 양화사가 같은 타입의 변수를 양화할 때, `xsimpl`의 첫 번째 인자로 밑줄 `_`를 넘기면 두 번째 양화사에만 값을 제공할 수 있습니다. 다음 예는 `\exists n m, ...` 형태의 우변에서 택틱 `xsimpl _ 9`가 `m`을 `9`로 인스턴스화하고 `n`은 해결되지 않은 메타 변수 `?n`으로 남겨 두는 모습을 보여 줍니다.
],
  "xsimpl_demo_rhs_hints_evar": [
#code-role("error")[```lean
theorem xsimpl_demo_rhs_hints_evar (H₁ : HProp) (p q : Loc) :
    H₁ ==> \exists (n m : Int), (p ~~> n \* q ~~> m) := by
  xsimpl _ 9
```]

#output(severity: "error", ```
unsolved goals
H₁ : HProp
p q : Loc
⊢ H₁ ==> p ~~> ↑?n \* q ~~> ↑9
```)
],
  // 사후 조건 사이의 함축에 대한 xsimpl
  "qimpl_example_1": [
#code-role("error")[```lean
theorem qimpl_example_1 (Q₁ Q₂ : Val → HProp) (H₂ H₃ : HProp) :
    Q₁ \*+ H₂ ===> (Q₂ \*+ H₂) \*+ H₃ := by
  xsimpl
  intro r
```]

#output(severity: "error", ```
unsolved goals
Q₁ Q₂ : Val → HProp
H₂ H₃ : HProp
r : Val
⊢ Q₁ r ==> Q₂ r \* H₃
```)
],
  // 예: xpull와 xsimpl를 이용한 함축 증명
  "xpull_example_1": [
#code-role("error")[```lean
theorem xpull_example_1 (p : Loc) :
    \exists (n : Int), p ~~> n ==>
    \exists (m : Int), p ~~> (m + 1) := by
  xpull
```]

#output(severity: "error", ```
unsolved goals
p : Loc
⊢ ∀ (n : Int), p ~~> ↑n ==> \exists m, p ~~> ↑(m + 1)
```)

```lean
theorem xpull_example_2 (H : HProp) :
    \[False] ==> H := by
  xpull
```
],
  "xpull_example_3": ```lean
theorem xpull_example_3 (p : Loc) :
    (\exists (n : Int), p ~~> n) ==>
    (\exists (m : Int), p ~~> (m + 1)) := by
  -- xsimpl
```,
  "예: xpull와 xsimpl를 이용한 함축 증명 1": [
여기서 `xsimpl`를 호출하면 `∀ (n : Int), ↑n = ↑(?m.75 n + 1)` 같은 목표가 남습니다(`↑`는 정수를 값으로 바꾸는 변환입니다). `?m.75`를 `fun n => n - 1`로 인스턴스화할 수 있으므로 이 진술은 엄밀히 말하면 증명 가능합니다. 하지만 속박 변수 `n`에 의존하는 메타 변수가 들어 있는 이런 증명 의무를 처리하는 일은 꽤 번거롭고 실용적이지 않습니다. 이런 종류의 함축을 푸는 올바른 길은 먼저 `\exists n`을 문맥으로 추출한 다음, `xsimpl (n - 1)`을 사용해 `m`을 `n - 1`로 인스턴스화해야 한다는 힌트를 `xsimpl`에 제공하는 것입니다.
],
  "예: xpull와 xsimpl를 이용한 함축 증명 2": ```lean
  xpull
  intro n
  xsimpl (n - 1)
  math
```,
  // xchange 택틱
  "xchange_demo_base": [
#code-role("error")[```lean
theorem xchange_demo_base (H₁ H₂ H₂' H₃ H₄ : HProp) :
    H₂ ==> H₂' →
    H₁ \* H₂ \* H₃ ==> H₄ := by
  intro M
  xchange M
  -- 새로 만들어진 항목은 앞쪽에 나타난다는 점에 유의하세요
```]

#output(severity: "error", ```
unsolved goals
H₁ H₂ H₂' H₃ H₄ : HProp
M : H₂ ==> H₂'
⊢ H₂' \* H₁ \* H₃ ==> H₄
```)
],
  "xchange_demo_eq": [
#code-role("error")[```lean
theorem xchange_demo_eq (H₁ H₂ H₃ H₄ H₅ : HProp) :
    H₁ \* H₃ = H₅ →
    H₁ \* H₂ \* H₃ ==> H₄ := by
  intro M
  xchange M
  xchange <- M
```]

#output(severity: "error", ```
unsolved goals
H₁ H₂ H₃ H₄ H₅ : HProp
M : H₁ \* H₃ = H₅
⊢ H₁ \* H₃ \* H₂ ==> H₄
```)
],
  "xchange_demo_inst": [
#code-role("error")[```lean
theorem xchange_demo_inst (H₁ : HProp) (J J' : Int → HProp) (H₃ H₄ : HProp) :
    (∀ n, J n = J' (n + 1)) →
    H₁ \* J 3 \* H₃ ==> H₄ := by
  intro M
  xchange M
```]

#output(severity: "error", ```
unsolved goals
H₁ : HProp
J J' : Int → HProp
H₃ H₄ : HProp
M : ∀ (n : Int), J n = J' (n + 1)
⊢ J' (3 + 1) \* H₁ \* H₃ ==> H₄
```)
],
  // 참인 함축과 거짓인 함축 가려내기
  "case_study_1": ```lean
namespace EntailmentQuiz

def case_study_1 : Prop := ∀ (p q : Loc),
      p ~~> 3 \* q ~~> 4
  ==> q ~~> 4 \* p ~~> 3

def case_study_2 : Prop := ∀ (p q : Loc),
      p ~~> 3
  ==> q ~~> 4 \* p ~~> 3

def case_study_3 : Prop := ∀ (p q : Loc),
      q ~~> 4 \* p ~~> 3
  ==> p ~~> 3

def case_study_4 : Prop := ∀ (p q : Loc),
      \[False] \* p ~~> 3
  ==> p ~~> 4 \* q ~~> 4

def case_study_5 : Prop := ∀ (p q : Loc),
      p ~~> 3 \* q ~~> 4
  ==> \[False]

def case_study_6 : Prop := ∀ (p : Loc),
      p ~~> 3 \* p ~~> 4
  ==> \[False]

def case_study_7 : Prop := ∀ (p : Loc),
      p ~~> 3 \* p ~~> 3
  ==> \[False]

def case_study_8 : Prop := ∀ (p : Loc),
      p ~~> 3
  ==> \exists (n : Int), p ~~> n

def case_study_9 : Prop := ∀ (p : Loc),
      ∃ (n : Int), p ~~> n
  ==> p ~~> 3

def case_study_10 : Prop := ∀ (p : Loc),
      \exists (n : Int), p ~~> n \* \[n > 0]
  ==> \exists (n : Int), \[n > 1] \* p ~~> (n - 1)

def case_study_11 : Prop := ∀ (p q : Loc),
      p ~~> 3 \* q ~~> 3
  ==> \exists (n : Int), p ~~> n \* q ~~> n

def case_study_12 : Prop := ∀ (p : Loc) (n : Int),
      p ~~> n \* \[n > 0] \* \[n < 0]
  ==> p ~~> n \* p ~~> n

end EntailmentQuiz

namespace EntailmentQuizAnswers
```,
  "case_study_4": ```lean
theorem case_study_1 (p q : Loc) :
      p ~~> 3 \* q ~~> 4
  ==> q ~~> 4 \* p ~~> 3 := by
  xsimpl

theorem case_study_4 (p q : Loc) :
      \[False] \* p ~~> 3
  ==> p ~~> 4 \* q ~~> 4 := by
  xsimpl

theorem case_study_6 (p : Loc) :
      p ~~> 3 \* p ~~> 4
  ==> \[False] := by
  xchange (hstar_hsingle_same_loc p)

theorem case_study_7 (p : Loc) :
      p ~~> 3 \* p ~~> 3
  ==> \[False] := by
  xchange (hstar_hsingle_same_loc p)

theorem case_study_8 (p : Loc) :
      p ~~> 3
  ==> \exists (n : Int), p ~~> n := by
  xsimpl

theorem case_study_10 (p : Loc) :
      \exists (n : Int), p ~~> n \* \[n > 0]
  ==> \exists (n : Int), \[n > 1] \* p ~~> (n - 1) := by
  xpull
  intro n Hn
  xsimpl (n + 1)
  · math
  · math

theorem case_study_11 (p q : Loc) :
      p ~~> 3 \* q ~~> 3
  ==> \exists (n : Int), p ~~> n \* q ~~> n := by
  xsimpl

theorem case_study_12 (p : Loc) (n : Int) :
    p ~~> n \* \[n > 0] \* \[n < 0] ==> p ~~> n \* p ~~> n := by
  xsimpl
  intro Hn₁ Hn₂
  exfalso
  math

end EntailmentQuizAnswers
```,
  // 더 자세히
  // 함축을 손으로 증명하기
  "함축을 손으로 증명하기 1": ```lean
namespace EntailmentProofs
```,
  "연습문제 himpl_example_1": body => exercise(stars: 3, name: "himpl_example_1", optional: true, body),
  "himpl_example_1": ```lean
theorem himpl_example_1 (p₁ p₂ p₃ p₄ : Loc) :
      p₁ ~~> 6 \* p₂ ~~> 7 \* p₃ ~~> 8 \* p₄ ~~> 9
  ==> p₄ ~~> 9 \* p₃ ~~> 8 \* p₂ ~~> 7 \* p₁ ~~> 6 := by
  sorry
```,
  "연습문제 himpl_example_2": body => exercise(stars: 2, name: "himpl_example_2", optional: true, body),
  "himpl_example_2": ```lean
theorem himpl_example_2 (p₁ p₂ p₃ : Loc) (n : Int) :
      p₁ ~~> 6 \* \[n > 0] \* p₂ ~~> 7 \* \[n < 0]
  ==> p₃ ~~> 8 := by
  sorry
```,
  "연습문제 himpl_example_3": body => exercise(stars: 2, name: "himpl_example_3", optional: true, body),
  "함축을 손으로 증명하기 2": [
아래 예제 함축을 증명하세요. 힌트: 순수 사실과 양화사를 다루려면 `himpl_hexists_r`, `himpl_hexists_l`, `himpl_hstar_hpure_l`, `himpl_hstar_hpure_r` 가운데 필요한 것을 사용하세요. 여기서는 `rw [show n + 1 - 1 = n by math]`가 도움이 될 수 있습니다.
],
  "himpl_example_3": ```lean
theorem himpl_example_3 (p : Loc) :
      \exists (n : Int), p ~~> n \* \[n > 0]
  ==> \exists (n : Int), \[n > 1] \* p ~~> (n - 1) := by
  sorry
```,
  "함축을 손으로 증명하기 3": ```lean
end EntailmentProofs
```,
  // xchange 택틱의 내부
  "연습문제 xchange_lemma": body => exercise(stars: 2, name: "xchange_lemma", body),
  "xchange_lemma": ```lean
theorem xchange_lemma (H₁ H₁' H H' H₂ : HProp) :
    H₁ ==> H₁' →
    H ==> H₁ \* H₂ →
    H₁' \* H₂ ==> H' →
    H ==> H' := by
  sorry
```,
  "xchange 택틱의 내부 1": ```lean
end XsimplTactic
```,
  // 선택 학습 자료
  // 함축 규칙의 증명
  "함축 규칙의 증명 1": ```lean
namespace EntailmentRulesProofs

open SLF.LibSepFmap (Fmap)
open SLF.Hprop
```,
  "연습문제 himpl_frame_l": body => exercise(stars: 1, name: "himpl_frame_l", body),
  "함축 규칙의 증명 2": ```lean
theorem himpl_frame_l (H₂ H₁ H₁' : HProp) :
    H₁ ==> H₁' →
    (H₁ \* H₂) ==> (H₁' \* H₂) := by
  sorry
```,
  "연습문제 himpl_frame_r": body => exercise(stars: 1, name: "himpl_frame_r", body),
  "himpl_frame_r": ```lean
theorem himpl_frame_r (H₁ H₂ H₂' : HProp) :
    H₂ ==> H₂' →
    (H₁ \* H₂) ==> (H₁ \* H₂') := by
  sorry
```,
  "연습문제 himpl_frame_lr": body => exercise(stars: 1, name: "himpl_frame_lr", body),
  "himpl_frame_lr": ```lean
theorem himpl_frame_lr (H₁ H₁' H₂ H₂' : HProp) :
    H₁ ==> H₁' →
    H₂ ==> H₂' →
    (H₁ \* H₂) ==> (H₁' \* H₂') := by
  sorry
```,
  "함축 규칙의 증명 3": ```lean
end EntailmentRulesProofs
```,
  // 역사적 배경
  "역사적 배경 1": ```lean
end SLF.Himpl
```,
  // 이 장보다 나중에 이 판에 들어온 장으로 가는 링크
  "링크 slf-Affine": body => link(<slf-Affine>, body),
)

#himpl(..side(ids, parts, tokens: tokens))

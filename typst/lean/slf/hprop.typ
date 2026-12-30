// Hprop: 힙 술어: 이 판의 몫. 본문은 /common/slf/hprop.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/slf/hprop.typ": hprop
#show: chapter

#let ids = (
  "Hprop": <slf-Hprop>,
  "첫 번째 훑어보기": <slf-Hprop--1>,
  "메모리 상태의 기술": <slf-Hprop--1-1>,
  "힙 술어": <slf-Hprop--1-2>,
  "힙 술어의 외연성": <slf-Hprop--1-3>,
  "연산자의 기본 성질": <slf-Hprop--1-4>,
  "사후 조건: 타입, 구문, 외연성": <slf-Hprop--1-5>,
  "기본 연산자의 도입 보조정리와 역전 보조정리": <slf-Hprop--1-6>,
  "기본 성질의 증명": <slf-Hprop--1-7>,
  "존재 양화사의 추출": <slf-Hprop--1-7-1>,
  "분리 논리곱의 항등원": <slf-Hprop--1-7-2>,
  "분리 논리곱의 교환 법칙": <slf-Hprop--1-7-3>,
  "분리 논리곱의 결합 법칙": <slf-Hprop--1-7-4>,
  "분리 논리곱에서 순수 사실 추출하기": <slf-Hprop--1-7-5>,
  "더 자세히": <slf-Hprop--2>,
  "힙 술어의 다른 정의": <slf-Hprop--2-1>,
  "선택 학습 자료": <slf-Hprop--3>,
  "존재 양화사의 정의 더 알아보기": <slf-Hprop--3-1>,
  "외연성 공리의 공식화": <slf-Hprop--3-2>,
  "역사적 배경": <slf-Hprop--3-3>,
)

#let tokens = (
  "heap": (body: [`Heap`], batchim: true),
  "hprop": (body: [`HProp`], batchim: true),
  "heap→Prop": (body: [`Heap → Prop`], batchim: true),
  "val": (body: [`Val`], batchim: true, rieul: true),
  "loc": (body: [`Loc`], batchim: true),
  "val→hprop": (body: [`Val → HProp`], batchim: true),
  "Fmap.disjoint": (body: [`Fmap.Disjoint`], batchim: false),
  "\\∃": (body: [`\exists`], batchim: false),
  "⇒": (body: [`=>`], batchim: false),
  "(h:heap),": (body: [`(h : Heap),`], batchim: true),
  "(p:P),": (body: [`(_ : P),`], batchim: false),
  "(p:P)": (body: [`(_ : P)`], batchim: false),
  "(n:int),": (body: [`(n : Int),`], batchim: false),
  "(val_int": (body: [`(Val.int`], batchim: false),
  "LibSepFmap.v": (body: [`LibSepFmap.lean`], batchim: true),
  "triple": (body: [`Triple`], batchim: true, rieul: true),
  "propositional_extensionality": (body: [`propext`], batchim: false),
  "functional_extensionality": (body: [`funext`], batchim: false),
  "Corelib.Init.Logic": (body: [`Init.NotationExtra`], batchim: false),
  "ex": (body: [`Exists`], batchim: false),
)

#let parts = (
  // Hprop
  "Hprop 1": ```lean
-- 이 장은 힙 술어를 처음부터 다시 정의합니다. 이 장의 이름은 모두
-- 네임스페이스 `SLF.Hprop`에 두어 `SLF.LibSepReference`의 같은 이름과 겹치지
-- 않게 합니다. 라이브러리에서는 유한 맵의 타입 `Fmap`(연산은 `Fmap.union`처럼
-- `Fmap.` 접두사를 붙여 씁니다), 값의 타입 `Val`, 위치의 타입 `Loc`만
-- 가져옵니다.
namespace SLF.Hprop

open SLF.LibSepFmap (Fmap)
open SLF.LibSepReference (Val Loc)
```,
  // 첫 번째 훑어보기
  // 메모리 상태의 기술
  "메모리 상태의 기술 1": [
`Heap`은 위치에서 값으로 가는 유한 맵입니다. `LibSepFmap.lean` 파일은 유한 맵의 독립적인 형식화를 제공합니다. `Fmap A B` 타입의 객체는 `A` 타입의 키를 `B` 타입의 값에 바인딩하는 유한 맵을 표현합니다. 타입 `Heap`은 `Loc` 타입인 위치에서 `Val` 타입인 프로그램 값으로 가는 맵으로 정의합니다. 내부적으로 `Fmap A B`는 LF 권의 #xlink(<lf-Maps>)[Maps] 장에서처럼 `A → Option B` 타입의 함수로 구현되며, 그 정의역이 유한하다는 증명이 함께 붙어 있습니다.
],
  "heap": ```lean
abbrev Heap : Type := Fmap Loc Val
```,
  "메모리 상태의 기술 2": [
`LibSepFmap.lean` 파일은 유한 맵의 연산을 네임스페이스 `Fmap`에 둡니다. 이 장의 첫머리에서 `open SLF.LibSepFmap`을 했으므로 `Fmap.union`처럼 씁니다. 유한 맵과 관련된 핵심 연산은 다음과 같습니다.
],
  "메모리 상태의 기술 3": ```lean
scoped infixr:65 " \\u " => Fmap.union
```,
  // 힙 술어
  "hprop": ```lean
abbrev HProp : Type := Heap → Prop
```,
  "힙 술어 1": [
`H`는 힙 술어를 나타내는 변수로 씁니다. Lean에는 암묵적 타입(implicit types) 선언이 없으므로, 아래의 선언에서는 바인더마다 타입을 적습니다.
],
  "힙 술어 2": none,
  "hempty": ```lean
def hempty : HProp :=
  fun (h : Heap) => (h = Fmap.empty)

scoped notation "\\[]" => hempty
```,
  "hpure": ```lean
def hpure (P : Prop) : HProp :=
  fun (h : Heap) => (h = Fmap.empty) ∧ P

scoped notation "\\[" P "]" => hpure P
```,
  "hsingle": ```lean
def hsingle (p : Loc) (v : Val) : HProp :=
  fun (h : Heap) => (h = Fmap.single p v)

scoped notation:60 p:61 " ~~> " v:61 => hsingle p v
```,
  "hstar": ```lean
def hstar (H₁ H₂ : HProp) : HProp :=
  fun (h : Heap) => ∃ h₁ h₂, H₁ h₁
                           ∧ H₂ h₂
                           ∧ Fmap.Disjoint h₁ h₂
                           ∧ h = h₁ \u h₂

scoped infixr:57 " \\* " => hstar
```,
  "hexists": ```lean
-- `A`는 `Sort u`입니다. 그래야 `\exists (p : P), …`처럼 명제 `P`의 증명에
-- 대해서도 양화할 수 있습니다.
def hexists {A : Sort u} (J : A → HProp) : HProp :=
  fun (h : Heap) => ∃ x, J x h

open Lean in
scoped macro "\\exists" xs:explicitBinders ", " b:term:56 : term => do
  return ⟨← expandExplicitBinders ``hexists xs b⟩

-- 목표에서 `hexists fun x => H`를 `\exists x, H`로 보여 줍니다.
@[scoped app_unexpander hexists]
def unexpandHexists : Lean.PrettyPrinter.Unexpander
  | `($_ fun $x:ident => $b) => `(\exists $x:ident, $b)
  | `($_ fun ($x:ident : $t) => $b) => `(\exists ($x:ident : $t), $b)
  | _ => throw ()
```,
  "힙 술어 3": [
위의 모든 정의는 적절한 도입 보조정리와 제거 보조정리를 확립한 뒤 결국 `SLF.LibSepReference`에서 `attribute [irreducible]`로 불투명하게 만들어집니다. 그러면 이를테면 `exact`나 `rcases` 같은 택틱이 `hstar`의 정의를 더는 들여다보지 못합니다(정의를 명시적으로 펼치는 `unfold hstar`는 여전히 쓸 수 있습니다). 불투명성은 증명이 정의의 세부 사항에 의존하지 않도록 보장하는 데 필수적입니다.
],
  // 힙 술어의 외연성
  "hstar_assoc_statement": ```lean
axiom hstar_assoc_statement (H₁ H₂ H₃ : HProp) :
    ((H₁ \* H₂) \* H₃) = (H₁ \* (H₂ \* H₃))
```,
  "힙 술어의 외연성 1": [
외연성의 특수한 형태인 이 추론 원리는 Lean의 논리에 이미 들어 있는 두 원리, 즉 명제 외연성 `propext`와 함수 외연성 `funext`에서 따라 나옵니다. 그 유도는 이 장 끝의 연습문제로 남겨 두고, 여기서는 이 원리를 "술어 외연성(predicate extensionality)"이라는 공리로 선언해 씁니다.
],
  "predicate_extensionality": ```lean
axiom predicate_extensionality {A : Type} (P Q : A → Prop) :
    (∀ x, P x ↔ Q x) →
    P = Q
```,
  "hprop_eq": ```lean
theorem hprop_eq (H₁ H₂ : HProp) :
    (∀ (h : Heap), H₁ h ↔ H₂ h) →
    H₁ = H₂ := by
  apply predicate_extensionality
```,
  // 연산자의 기본 성질
  "연산자의 기본 성질 1": [
외연성을 활용하면 분리 논리 연산자의 다음 성질들을 확립할 수 있습니다. 이 성질들은 이 장의 뒷부분에서 증명하므로, 여기서는 진술만 공리(`axiom`)로 선언해 둡니다.
],
  "hstar_assoc": ```lean
axiom hstar_assoc (H₁ H₂ H₃ : HProp) :
    (H₁ \* H₂) \* H₃ = H₁ \* (H₂ \* H₃)
```,
  "hstar_comm": ```lean
axiom hstar_comm (H₁ H₂ : HProp) :
    H₁ \* H₂ = H₂ \* H₁
```,
  "hstar_hempty_l": ```lean
axiom hstar_hempty_l (H : HProp) :
    \[] \* H = H
```,
  "hstar_hexists": ```lean
axiom hstar_hexists {A : Type} (J : A → HProp) (H : HProp) :
    (\exists x, J x) \* H = \exists x, (J x \* H)
```,
  "hstar_hpure_l": ```lean
axiom hstar_hpure_l (P : Prop) (H : HProp) (h : Heap) :
    (\[P] \* H) h = (P ∧ H h)
```,
  // 사후 조건: 타입, 구문, 외연성
  "사후 조건: 타입, 구문, 외연성 1": [
예를 들어 OCaml에서 `!p`로 적는, 위치 `p`에서의 읽기는 `Triple (Prim.get p) (p ~~> v) (fun r => (p ~~> v) \* \[r = v])`로 명세됩니다.
],
  "사후 조건: 타입, 구문, 외연성 2": none,
  "사후 조건: 타입, 구문, 외연성 3": ```lean
scoped notation:58 Q:59 " \\*+ " H:59 => fun x => hstar (Q x) H
```,
  "사후 조건: 타입, 구문, 외연성 4": [
이번에 필요한 외연성 성질은 Lean에 들어 있습니다. 코어 라이브러리의 정리 `funext`가 바로 "함수 외연성"입니다(`funext`는 공리 `Quot.sound`로부터 증명됩니다).
],
  "functional_extensionality": [
```lean
#check @funext
```

#output(severity: "information", ```
@funext : ∀ {α : Sort u_1} {β : α → Sort u_2} {f g : (x : α) → β x}, (∀ (x : α), f x = g x) → f = g
```)
],
  "사후 조건: 타입, 구문, 외연성 5": [
사후 조건에 대해 원하던 동등성 성질은 이 정리에서 곧바로 따라 나옵니다.
],
  "qprop_eq": ```lean
theorem qprop_eq (Q₁ Q₂ : Val → HProp) :
    (∀ (v : Val), Q₁ v = Q₂ v) →
    Q₁ = Q₂ := by
  apply funext
```,
  // 기본 연산자의 도입 보조정리와 역전 보조정리
  "기본 연산자의 도입 보조정리와 역전 보조정리 1": none,
  "hempty_intro": ```lean
theorem hempty_intro :
    \[] Fmap.empty := by
```,
  "기본 연산자의 도입 보조정리와 역전 보조정리 2": [
택틱 `unfold hempty`는 정의 `hempty`를 펼칩니다. 그러면 목표는 `Fmap.empty = Fmap.empty`가 되고, `rfl`로 닫힙니다.
],
  "hpure_intro": ```lean
  unfold hempty
  rfl

theorem hpure_intro (P : Prop) :
    P →
    \[P] Fmap.empty := by
  intro M
  unfold hpure
  exact ⟨rfl, M⟩

theorem hsingle_intro (p : Loc) (v : Val) :
    (p ~~> v) (Fmap.single p v) := by
  unfold hsingle
  rfl

theorem hstar_intro (H₁ H₂ : HProp) (h₁ h₂ : Heap) :
    H₁ h₁ →
    H₂ h₂ →
    Fmap.Disjoint h₁ h₂ →
    (H₁ \* H₂) (h₁ \u h₂) := by
  intro M₁ M₂ D
  exact ⟨h₁, h₂, M₁, M₂, D, rfl⟩

theorem hexists_intro {A : Type} (x : A) (J : A → HProp) (h : Heap) :
    J x h →
    (\exists x, J x) h := by
  intro M
  unfold hexists
  exact ⟨x, M⟩
```,
  "hempty_inv": ```lean
theorem hempty_inv (h : Heap) :
    \[] h →
    h = Fmap.empty := by
  intro M
  unfold hempty at M
  exact M

theorem hpure_inv (P : Prop) (h : Heap) :
    \[P] h →
    P ∧ h = Fmap.empty := by
  intro M
  unfold hpure at M
  exact ⟨M.2, M.1⟩

theorem hsingle_inv (p : Loc) (v : Val) (h : Heap) :
    (p ~~> v) h →
    h = Fmap.single p v := by
  intro M
  unfold hsingle at M
  exact M

theorem hstar_inv (H₁ H₂ : HProp) (h : Heap) :
    (H₁ \* H₂) h →
    ∃ h₁ h₂, H₁ h₁ ∧ H₂ h₂ ∧ Fmap.Disjoint h₁ h₂ ∧ h = h₁ \u h₂ := by
  intro M
  unfold hstar at M
  exact M

theorem hexists_inv {A : Type} (J : A → HProp) (h : Heap) :
    (\exists x, J x) h →
    ∃ x, J x h := by
  intro M
  unfold hexists at M
  exact M
```,
  // 기본 성질의 증명
  "기본 성질의 증명 1": [
분리 논리 연산자의 기본 성질들은 이 장의 앞부분에서 진술했습니다. 이 절에서는 그 증명을 제시합니다. 이름 충돌을 피하기 위해 새 진술들을 네임스페이스 `HpropProofs`로 감쌉니다. 그 안에서는 `hstar_comm` 같은 이름이 앞에서 공리로 선언한 진술이 아니라 이 네임스페이스의 정리를 가리킵니다.
],
  "기본 성질의 증명 2": ```lean
namespace HpropProofs
```,
  // 존재 양화사의 추출
  "존재 양화사의 추출 1": [
Lean은 목표를 보여 줄 때 필요한 괄호만 넣습니다. 좌변은 `(\exists x, J x) \* H`로, 우변은 `\exists x, J x \* H`로 보이는데, `\exists`의 본문은 가능한 한 멀리 뻗으므로 우변은 `\exists x, (J x \* H)`를 뜻합니다.
],
  "존재 양화사의 추출 2": ```lean
theorem hstar_hexists {A : Type} (J : A → HProp) (H : HProp) :
    (\exists x, J x) \* H = \exists x, (J x \* H) := by
```,
  "존재 양화사의 추출 3": ```lean
  apply hprop_eq
  intro h
  constructor
```,
  "존재 양화사의 추출 4": ```lean
  · rintro ⟨h₁, h₂, M₁, M₂, D, U⟩
    obtain ⟨x, M₁⟩ := M₁
    exact ⟨x, h₁, h₂, M₁, M₂, D, U⟩
  · rintro ⟨x, M⟩
    obtain ⟨h₁, h₂, M₁, M₂, D, U⟩ := M
    refine ⟨h₁, h₂, ?_, M₂, D, U⟩
    exact ⟨x, M₁⟩
```,
  // 분리 논리곱의 항등원
  "연습문제 hstar_hempty_l": body => exercise(stars: 3, name: "hstar_hempty_l", body),
  "분리 논리곱의 항등원 1": [
```lean
example : ∀ (h : Heap), Fmap.empty \u h = h := by
  exact Fmap.union_empty_l
```

```lean
theorem hstar_hempty_l (H : HProp) :
    \[] \* H = H := by
  sorry
```
],
  // 분리 논리곱의 교환 법칙
  "hprop_op_comm": ```lean
theorem hprop_op_comm (op : HProp → HProp → HProp) :
    (∀ H₁ H₂ h, op H₁ H₂ h → op H₂ H₁ h) →
    (∀ H₁ H₂, op H₁ H₂ = op H₂ H₁) := by
  intro M H₁ H₂
  apply hprop_eq
  intro h
  constructor <;> apply M
```,
  "분리 논리곱의 교환 법칙 1": ```lean
example : ∀ (h₁ h₂ : Heap),
    Fmap.Disjoint h₁ h₂ →
    h₁ \u h₂ = h₂ \u h₁ := by
  exact Fmap.union_comm_of_disjoint
```,
  "분리 논리곱의 교환 법칙 2": ```lean
theorem hstar_comm (H₁ H₂ : HProp) :
    H₁ \* H₂ = H₂ \* H₁ := by
  -- 대칭성을 활용합니다.
  apply hprop_op_comm
  -- 스타의 정의를 펼칩니다.
  rintro H₁ H₂ h ⟨h₁, h₂, M₁, M₂, D, U⟩
  subst U
  refine ⟨h₂, h₁, M₂, M₁, Fmap.disjoint_sym _ _ D, ?_⟩
  -- 서로소 합집합의 교환 법칙을 활용합니다
  rw [Fmap.union_comm_of_disjoint _ _ D]
```,
  // 분리 논리곱의 결합 법칙
  "분리 논리곱의 결합 법칙 1": ```lean
example : ∀ (h₁ h₂ h₃ : Heap),
    (h₁ \u h₂) \u h₃ = h₁ \u (h₂ \u h₃) := by
  exact Fmap.union_assoc

example : ∀ (h₁ h₂ h₃ : Heap),
    Fmap.Disjoint (h₂ \u h₃) h₁
    = (Fmap.Disjoint h₁ h₂ ∧ Fmap.Disjoint h₁ h₃) := by
  exact Fmap.disjoint_union_eq_l

example : ∀ (h₁ h₂ h₃ : Heap),
    Fmap.Disjoint h₁ (h₂ \u h₃)
    = (Fmap.Disjoint h₁ h₂ ∧ Fmap.Disjoint h₁ h₃) := by
  exact Fmap.disjoint_union_eq_r
```,
  "연습문제 hstar_assoc": body => exercise(stars: 1, name: "hstar_assoc", optional: true, body),
  "분리 논리곱의 결합 법칙 2": ```lean
theorem hstar_assoc (H₁ H₂ H₃ : HProp) :
    (H₁ \* H₂) \* H₃ = H₁ \* (H₂ \* H₃) := by
  apply hprop_eq
  intro h
  constructor
  · rintro ⟨h', h₃, M₁, M₂, D, U⟩
    obtain ⟨h₁, h₂, M₃, M₄, D', U'⟩ := M₁
    subst h'
    rw [Fmap.disjoint_union_eq_l] at D
    refine ⟨h₁, h₂ \u h₃, ?_, ?_, ?_, ?_⟩
    · exact M₃
    · exact ⟨h₂, h₃, M₄, M₂, Fmap.disjoint_sym _ _ D.2, rfl⟩
    · rw [Fmap.disjoint_union_eq_r]
      exact ⟨D', Fmap.disjoint_sym _ _ D.1⟩
    · rw [Fmap.union_assoc] at U
      exact U
  · sorry
```,
  "hstar_hempty_r": ```lean
theorem hstar_hempty_r (H : HProp) :
    H \* \[] = H := by
  rw [hstar_comm, hstar_hempty_l]
```,
  "연습문제 hstar_comm_assoc": body => exercise(stars: 1, name: "hstar_comm_assoc", body),
  "hstar_comm_assoc": ```lean
theorem hstar_comm_assoc (H₁ H₂ H₃ : HProp) :
    H₁ \* H₂ \* H₃ = H₂ \* H₁ \* H₃ := by
  sorry
```,
  // 분리 논리곱에서 순수 사실 추출하기
  "연습문제 hstar_hpure_l": body => exercise(stars: 4, name: "hstar_hpure_l", body),
  "분리 논리곱에서 순수 사실 추출하기 1": ```lean
example : ∀ (h : Heap), Fmap.empty \u h = h := by
  exact Fmap.union_empty_l

example : ∀ (h : Heap), Fmap.Disjoint Fmap.empty h := by
  exact Fmap.disjoint_empty_l
```,
  "분리 논리곱에서 순수 사실 추출하기 2": [
Lean에는 `auto`가 쓰는 힌트 데이터베이스가 없으므로 `Fmap.disjoint_empty_l`은 직접 적용해야 합니다.
],
  "분리 논리곱에서 순수 사실 추출하기 3": ```lean
theorem hstar_hpure_l (P : Prop) (H : HProp) (h : Heap) :
    (\[P] \* H) h = (P ∧ H h) := by
  sorry
```,
  "분리 논리곱에서 순수 사실 추출하기 4": ```lean
end HpropProofs
```,
  // 더 자세히
  // 힙 술어의 다른 정의
  "hempty_eq_hpure_true": ```lean
theorem hempty_eq_hpure_true :
    \[] = \[True] := by
  unfold hempty hpure
  apply hprop_eq
  intro h
  constructor <;> intro Hh
  · exact ⟨Hh, trivial⟩
  · obtain ⟨Hh, _⟩ := Hh
    exact Hh
```,
  "hempty'": ```lean
def hempty' : HProp :=
  \[True]
```,
  "hpure_eq_hexists_proof": ```lean
theorem hpure_eq_hexists_proof (P : Prop) :
    \[P] = (\exists (_ : P), \[]) := by
  unfold hempty hpure hexists
  apply hprop_eq
  intro h
  constructor <;> intro Hh
  · obtain ⟨E, p⟩ := Hh
    exact ⟨p, E⟩
  · obtain ⟨p, E⟩ := Hh
    exact ⟨E, p⟩
```,
  "hpure'": ```lean
def hpure' (P : Prop) : HProp :=
  \exists (_ : P), \[]
```,
  "힙 술어의 다른 정의 1": code-role("display")[```lean
def hpure (P : Prop) : HProp :=
  \exists (_ : P), \[]
```],
  // 선택 학습 자료
  // 존재 양화사의 정의 더 알아보기
  "존재 양화사의 정의 더 알아보기 1": ```lean
example (p : Loc) : HProp :=
  \exists (n : Int), p ~~> (Val.int n)
```,
  "존재 양화사의 정의 더 알아보기 2": [
```lean
#check @Exists
```

#output(severity: "information", ```
@Exists : {α : Sort u_1} → (α → Prop) → Prop
```)
],
  "존재 양화사의 정의 더 알아보기 3": [
```lean
#check @hexists
```

#output(severity: "information", ```
@hexists : {A : Sort u_1} → (A → HProp) → HProp
```)
],
  "존재 양화사의 정의 더 알아보기 4": code-role("display")[```lean
macro "∃" xs:explicitBinders ", " b:term : term => expandExplicitBinders ``Exists xs b

scoped macro "\\exists" xs:explicitBinders ", " b:term:56 : term => do
  return ⟨← expandExplicitBinders ``hexists xs b⟩
```],
  // 외연성 공리의 공식화
  "외연성 공리의 공식화 1": ```lean
namespace Extensionality
```,
  "외연성 공리의 공식화 2": [
함축의 외연성을 확립하기 위해 우리는 술어 외연성 공리를 사용했습니다. 사실 이 공리는 "함수 외연성"과 "명제 외연성"을 결합해 유도할 수 있으며, Lean에는 둘 다 처음부터 들어 있습니다. "명제 외연성"은 Lean의 공리 `propext`로, 논리적으로 동치인 두 명제, 즉 서로가 서로를 함의하는 두 명제는 같다고 볼 수 있다고 단언합니다.
],
  "propositional_extensionality": [
```lean
#check @propext
```

#output(severity: "information", ```
@propext : ∀ {a b : Prop}, (a ↔ b) → a = b
```)
],
  "외연성 공리의 공식화 3": [
앞에서 보았듯이 "함수 외연성" `funext`는 두 함수가 모든 인자에 대해 같은 결과를 내면 두 함수가 같다고 단언합니다. Lean에서 `funext`는 공리가 아니라 코어 라이브러리의 정리입니다.
],
  "외연성 공리의 공식화 4": [
```lean
#check @funext
```

#output(severity: "information", ```
@funext : ∀ {α : Sort u_1} {β : α → Sort u_2} {f g : (x : α) → β x}, (∀ (x : α), f x = g x) → f = g
```)
],
  "연습문제 predicate_extensionality_derived": body => exercise(stars: 1, name: "predicate_extensionality_derived", body),
  "predicate_extensionality_derived": ```lean
theorem predicate_extensionality_derived {A : Type} (P Q : A → Prop) :
    (∀ x, P x ↔ Q x) →
    P = Q := by
  sorry
```,
  "외연성 공리의 공식화 5": ```lean
end Extensionality
```,
  // 역사적 배경
  "역사적 배경 1": ```lean
end SLF.Hprop
```,
  // 이 장보다 나중에 이 판에 들어온 장으로 가는 링크
  "링크 slf-Rules": body => link(<slf-Rules>, body),
  "링크 slf-Wand": body => link(<slf-Wand>, body),
  "링크 slf-Bib-Yu_2c_-Hamid_2c__and_Shao_2003": body => link(<slf-Bib-Yu_2c_-Hamid_2c__and_Shao_2003>, body),
  "링크 slf-Bib-Weber-2004": body => link(<slf-Bib-Weber-2004>, body),
)

#hprop(..side(ids, parts, tokens: tokens))

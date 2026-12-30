// Maps: 전체 맵과 부분 맵: 이 판의 몫. 본문은 /common/lf/maps.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/lf/maps.typ": maps
#show: chapter

#let ids = (
  "Maps": <lf-Maps>,
  "표준 라이브러리": <lf-Maps--1>,
  "식별자": <lf-Maps--2>,
  "전체 맵": <lf-Maps--3>,
  "부분 맵": <lf-Maps--4>,
  "Lists": <lf-Lists>,
)

#let tokens = (
  "string": (body: [`String`], batchim: true),
  "t_empty": (body: [`TotalMap.empty`], batchim: false),
  "t_update": (body: [`TotalMap.update`], batchim: false),
  "examplemap": (body: [`exampleMap`], batchim: true),
  "bool": (body: [`Bool`], batchim: true, rieul: true),
  "option": (body: [`Option`], batchim: true),
  "None": (body: [`none`], batchim: true),
  "A": (body: [`α`], batchim: false),
  "⇒": (body: [`=>`], batchim: false),
  "String.eqb_spec": (body: [`by_cases`], batchim: false),
)

#let parts = (
  // Maps
  "Maps 1": [
맵은 또한 앞 장들에서 본 개념들을 활용해 보기에 좋은 사례이기도 합니다. 고차 함수(higher-order function)로 자료 구조를 만드는 방법(`Basics`와 `Poly`에서 다룸)과 불리언 비교와 명제 사이를 오가며 경우를 나누어 증명하는 방법(`Logic`에서 다룸)이 그렇습니다.
],
  // 표준 라이브러리
  "표준 라이브러리 1": [
지금까지 본 장들과 달리, 이 장은 앞 장들의 모듈을 가져오지(import) 않습니다. 필요한 정의와 정리는 모두 Lean의 표준 라이브러리에서 직접 가져옵니다. 그래도 큰 차이는 느끼지 못할 것입니다. 우리가 만든 정의와 정리 가운데 표준 라이브러리와 겹치는 것은 대부분 표준 라이브러리에 있는 대응물과 이름을 똑같이 붙여 왔기 때문입니다.
],
  "표준 라이브러리 2": none,
  "표준 라이브러리 3": [
Lean 언어와 표준 라이브러리에 관한 문서는 #link("https://lean-lang.org/doc/reference/latest/")[Lean 언어 레퍼런스]에서 볼 수 있습니다.
],
  "표준 라이브러리 4": [
쓸 만한 정리를 표준 라이브러리에서 찾을 때는 `exact?`나 `rw?` 택틱이 유용합니다. 사용법이 기억나지 않으면 #link(<lf-UsingLean>)[UsingLean]을 다시 참고하세요.
],
  "표준 라이브러리 5": [
어떤 표기법(notation)이 무엇을 나타내는지 알고 싶을 때는 `pp.notation` 옵션을 꺼서 Lean이 표기법을 쓰지 않고 출력하게 하면 됩니다. (편집기에서 표기법 위에 마우스 포인터를 올려 보아도 됩니다.) 예를 들어, 자연수 덧셈 `+`는 실제로 무엇일까요?
],
  "표준 라이브러리 6": ```lean
set_option pp.notation false in
#check fun (n m : Nat) => n + m
```,
  "표준 라이브러리 7": [
(`+`는 여러 타입에 두루 쓰이도록 오버로딩된 연산 `HAdd.hAdd`의 표기법입니다. 자연수에 대해서는 결국 `Nat.add`가 쓰이며, `#print`로 그 정의를 출력해 볼 수 있습니다.)
],
  "표준 라이브러리 8": ```lean
#print Nat.add
```,
  "표준 라이브러리 9": none,
  // 식별자
  "식별자 1": [
맵을 정의하려면 먼저 맵을 색인하는 데 쓸 키(key)의 타입이 필요합니다. #link(<lf-Lists>)[Lists] 장에서는 비슷한 목적으로 새로운 타입 `MyId`를 도입했지만, 여기서는 Lean 표준 라이브러리의 `String` 타입을 사용합니다.
],
  "식별자 2": [
문자열을 비교할 때는 `==` 연산자를 사용합니다. 어떤 문자열이든 자기 자신과 비교하면 `true`가 나온다는 사실은 표준 라이브러리의 `beq_self_eq_true`입니다.
],
  "식별자 3": ```lean
#check (beq_self_eq_true : ∀ (x : String), (x == x) = true)
```,
  "식별자 4": ```lean
#check (beq_iff_eq : ∀ {x y : String}, (x == y) = true ↔ x = y)
#check (beq_eq_false_iff_ne : ∀ {x y : String}, (x == y) = false ↔ x ≠ y)
#check (String.decEq : ∀ (x y : String), Decidable (x = y))
```,
  // 전체 맵
  "total_map": ```lean
namespace Maps

-- `abbrev`는 `def`와 같지만, `rw` 같은 택틱도 이 정의를 펼쳐 볼 수 있게 해 줍니다.
abbrev TotalMap (α : Type) : Type := String → α
```,
  "t_empty": ```lean
def TotalMap.empty {α : Type} (v : α) : TotalMap α :=
  fun _ => v
```,
  "t_update": ```lean
def TotalMap.update {α : Type} (m : TotalMap α)
    (x : String) (v : α) : TotalMap α :=
  fun x' => bif x == x' then v else m x'
```,
  "examplemap": ```lean
def exampleMap : TotalMap Bool :=
  TotalMap.update (TotalMap.update (TotalMap.empty false) "foo" true)
    "bar" true
```,
  "example_empty": ```lean
-- `scoped` 표기법은 네임스페이스 `Maps` 안에서만(밖에서는 `open Maps` 한 뒤에만) 쓸 수 있습니다.
scoped notation:10 "_" " !-> " v:10 => TotalMap.empty v

example : TotalMap Bool := (_ !-> false)
```,
  "전체 맵 1": ```lean
scoped notation:10 x:11 " !-> " v:11 " ; " m:10 => TotalMap.update m x v
```,
  "examplemap'": ```lean
def exampleMap' : TotalMap Bool :=
  ( "bar" !-> true;
    "foo" !-> true;
    _     !-> false
  )
```,
  "전체 맵 2": [
(일부 증명에는 #link(<lf-Logic>)[Logic] 장에서 다룬 함수 외연성(functional extensionality) 원리 `funext`가 필요합니다.)
],
  "연습문제 t_apply_empty": body => exercise(stars: 1, name: "TotalMap.apply_empty", optional: true, body),
  "t_apply_empty": ```lean
theorem TotalMap.apply_empty {α : Type} (x : String) (v : α) :
    (_ !-> v) x = v := by
  sorry
```,
  "연습문제 t_update_eq": body => exercise(stars: 2, name: "TotalMap.update_eq", optional: true, body),
  "t_update_eq": ```lean
theorem TotalMap.update_eq {α : Type} (m : TotalMap α) (x : String) (v : α) :
    (x !-> v ; m) x = v := by
  sorry
```,
  "연습문제 t_update_neq": body => exercise(stars: 2, name: "TotalMap.update_neq", optional: true, body),
  "t_update_neq": ```lean
theorem TotalMap.update_neq {α : Type} (m : TotalMap α) (x₁ x₂ : String) (v : α)
    (h : x₁ ≠ x₂) :
    (x₁ !-> v ; m) x₂ = m x₂ := by
  sorry
```,
  "연습문제 t_update_shadow": body => exercise(stars: 2, name: "TotalMap.update_shadow", optional: true, body),
  "t_update_shadow": ```lean
theorem TotalMap.update_shadow {α : Type} (m : TotalMap α) (x : String) (v₁ v₂ : α) :
    (x !-> v₂ ; x !-> v₁ ; m) = (x !-> v₂ ; m) := by
  sorry
```,
  "연습문제 t_update_same": body => exercise(stars: 2, name: "TotalMap.update_same", body),
  "전체 맵 3": [
`String` 타입의 값 `x₁`과 `x₂`가 주어졌을 때, `by_cases h : x₁ = x₂` 택틱을 사용하면 두 값이 같은 경우와 같지 않은 경우로 나누어 경우 분석(case analysis)을 수행하면서 그에 맞는 가설 `h`를 만들어 낼 수 있습니다. 같은 경우에는 `subst h`로 한쪽을 다른 쪽으로 바꿔 쓴 다음 `beq_self_eq_true`로 `x₁ == x₁`을 `true`로 바꿀 수 있고, 같지 않은 경우에는 `beq_eq_false_iff_ne`로 `x₁ == x₂`를 `false`로 바꿀 수 있습니다. #link(<lf-Logic>)[Logic] 장의 예제를 본보기로 삼아, `by_cases`를 사용해 다음 정리를 증명하세요. 이 정리는 맵을 갱신하면서 키 `x`에 그 키가 `m`에서 이미 가지고 있던 값과 같은 값을 할당하면, 결과가 `m`과 같다는 것을 말합니다.
],
  "t_update_same": ```lean
theorem TotalMap.update_same {α : Type} (m : TotalMap α) (x : String) :
    (x !-> m x ; m) = m := by
  sorry
```,
  "연습문제 t_update_permute": body => exercise(stars: 3, name: "TotalMap.update_permute", body),
  "t_update_permute": ```lean
theorem TotalMap.update_permute {α : Type} (m : TotalMap α)
    (v₁ v₂ : α) (x₁ x₂ : String) (h : x₂ ≠ x₁) :
    (x₁ !-> v₁ ; x₂ !-> v₂ ; m)
    =
    (x₂ !-> v₂ ; x₁ !-> v₁ ; m) := by
  sorry
```,
  // 부분 맵
  "partial_map": ```lean
abbrev PartialMap (α : Type) : Type := TotalMap (Option α)

def PartialMap.empty {α : Type} : PartialMap α :=
  TotalMap.empty none

def PartialMap.update {α : Type} (m : PartialMap α)
    (x : String) (v : α) : PartialMap α :=
  (x !-> some v ; m)
```,
  "부분 맵 1": ```lean
scoped notation:10 x:11 " |-> " v:11 " ; " m:10 => PartialMap.update m x v
```,
  "examplepmap": ```lean
scoped notation:10 x:11 " |-> " v:11 => PartialMap.update PartialMap.empty x v

def examplePmap : PartialMap Bool :=
  ("Church" |-> true ; "Turing" |-> false)
```,
  "apply_empty": ```lean
theorem PartialMap.apply_empty {α : Type} (x : String) :
    @empty α x = none := by
  unfold empty
  rw [TotalMap.apply_empty]

theorem PartialMap.update_eq {α : Type} (m : PartialMap α) (x : String) (v : α) :
    (x |-> v ; m) x = some v := by
  unfold update
  rw [TotalMap.update_eq]
```,
  "부분 맵 2": [
`PartialMap.update_eq` 보조정리는 증명에서 매우 자주 쓰입니다. Lean에는 `auto`가 쓰는 힌트 데이터베이스가 없으므로 Rocq처럼 이 보조정리를 `Hint Resolve`로 등록할 수는 없습니다. 다만 이 장에서는 `simp` 속성(attribute)을 이용해 어느 정도 대체합니다. 이 보조정리에 `simp` 속성을 붙여 두면 `simp` 같은 증명 자동화(proof automation) 택틱이 이를 찾아 쓸 수 있습니다.
],
  "update_neq": ```lean
attribute [simp] PartialMap.update_eq

theorem PartialMap.update_neq {α : Type} (m : PartialMap α) (x₁ x₂ : String) (v : α)
    (h : x₂ ≠ x₁) :
    (x₂ |-> v ; m) x₁ = m x₁ := by
  unfold update
  rw [TotalMap.update_neq]
  exact h

theorem PartialMap.update_shadow {α : Type} (m : PartialMap α) (x : String) (v₁ v₂ : α) :
    (x |-> v₂ ; x |-> v₁ ; m) = (x |-> v₂ ; m) := by
  unfold update
  rw [TotalMap.update_shadow]

theorem PartialMap.update_same {α : Type} (m : PartialMap α) (x : String) (v : α)
    (h : m x = some v) :
    (x |-> v ; m) = m := by
  unfold update
  rw [← h]
  apply TotalMap.update_same

theorem PartialMap.update_permute {α : Type} (m : PartialMap α)
    (x₁ x₂ : String) (v₁ v₂ : α) (h : x₂ ≠ x₁) :
    (x₁ |-> v₁ ; x₂ |-> v₂ ; m) = (x₂ |-> v₂ ; x₁ |-> v₁ ; m) := by
  unfold update
  apply TotalMap.update_permute
  exact h
```,
  "includedin": ```lean
def PartialMap.IncludedIn {α : Type} (m m' : PartialMap α) : Prop :=
  ∀ (x : String) (v : α), m x = some v → m' x = some v
```,
  "includedin_update": ```lean
theorem PartialMap.includedIn_update {α : Type} (m m' : PartialMap α)
    (x : String) (vx : α) (h : IncludedIn m m') :
    IncludedIn (x |-> vx ; m) (x |-> vx ; m') := by
  unfold IncludedIn
  intro y vy
  by_cases hxy : x = y
  · rw [hxy]
    rw [update_eq]
    rw [update_eq]
    intro h₁
    exact h₁
  · rw [update_neq]
    · rw [update_neq]
      · apply h
      · exact hxy
    · exact hxy

end Maps
```,
  "부분 맵 3": [
이 성질은 변수 바인딩이 있는 언어에 대해 추론할 때 꽤 유용합니다. 예를 들어 _Programming Language Foundations_에서 보게 될 단순 타입 람다 계산법(Simply Typed Lambda Calculus)이 그런 언어인데, 거기서는 주어진 스코프(scope)에서 어떤 프로그램 변수가 정의되어 있는지 추적하는 데 맵을 사용합니다.
],
  "부분 맵 4": none,
)

#maps(..side(ids, parts, tokens: tokens))

// BagPerm: 백을 이용한 삽입 정렬: 이 판의 몫. 본문은 /common/vfa/bagperm.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/vfa/bagperm.typ": bagperm
#show: chapter

#let ids = (
  "BagPerm": <vfa-BagPerm>,
  "정확성": <vfa-BagPerm--1>,
  "순열과 다중집합": <vfa-BagPerm--2>,
  "주요 정리: 다중집합과 순열의 동치": <vfa-BagPerm--3>,
)

#let tokens = (
  "Permutation": (body: [`List.Perm`], batchim: true),
  "Permutation al bl ↔ bag_eqv al bl.": (body: [`al ~ bl ↔ BagEqv al bl`.], batchim: true, rieul: true),
  "bag_eqv al bl → Permutation al bl": (body: [`BagEqv al bl → al ~ bl`], batchim: true, rieul: true),
)

#let parts = (
  // BagPerm
  "BagPerm 1": [
정렬 알고리즘처럼 "컬렉션"을 다루는 알고리즘을 `List.Perm`을 사용해 명세하는 방법은 이미 살펴보았습니다. 순열 대신 이런 알고리즘을 명세하는 또 다른 방법은 _백_(bag)을 사용하는 것인데, 백은 _다중집합_(multiset)이라고도 합니다. 값들의 _집합_은 중복이 없고 순서가 상관없는 리스트와 비슷합니다. _다중집합_은 중복이 있을 수 있고 순서가 상관없는 리스트와 비슷합니다. 집합에 던지는 주된 질문이 주어진 원소가 그 안에 있느냐는 것이라면, 백에 던지는 주된 질문은 주어진 원소가 그 안에 _몇 번_ 나타나느냐는 것입니다. #xlink(<lf-Lists>)[Lists] 장의 연습문제에서 정의한 `count`가 바로 리스트에 이 질문을 던지는 함수였습니다.
],
  "BagPerm 2": ```lean
namespace VFA.BagPerm

open scoped List
open scoped VFA.Perm
-- Sort 장의 정의와 정리를 이름만으로 쓸 수 있게 합니다. 다만 `insert`는
-- 코어 라이브러리의 `insert`와 이름이 겹치므로 `VFA.Sort.insert`로 씁니다.
open VFA.Sort
```,
  "BagPerm 3": [
이 장만으로도 내용을 따라갈 수 있도록 백과 `count`를 여기서 정의해 둡니다. 백은 자연수의 리스트일 뿐이고, `count`는 #xlink(<lf-Lists>)[Lists]에서 `NatList`에 대해 정의한 것과 같은 일을 합니다.
],
  "bag": ```lean
abbrev Bag := List Nat

def count (v : Nat) (s : Bag) : Nat :=
  match s with
  | [] => 0
  | h :: t =>
    (if h = v then 1 else 0) + count v t
```,
  "bag_eqv": ```lean
def BagEqv (b₁ b₂ : Bag) : Prop :=
  ∀ (n : Nat), count n b₁ = count n b₂
```,
  "연습문제 bag_eqv_properties": body => exercise(stars: 2, name: "bag_eqv_properties", body),
  "bag_eqv_refl": ```lean
-- `BagEqv`가 동치 관계라는 것은 쉽게 증명할 수 있습니다.

theorem bagEqv_refl (b : Bag) : BagEqv b b := by
  sorry

theorem bagEqv_symm (b₁ b₂ : Bag) (h : BagEqv b₁ b₂) : BagEqv b₂ b₁ := by
  sorry

theorem bagEqv_trans (b₁ b₂ b₃ : Bag) (h₁ : BagEqv b₁ b₂) (h₂ : BagEqv b₂ b₃) :
    BagEqv b₁ b₃ := by
  sorry
```,
  "bag_eqv_cons": ```lean
theorem bagEqv_cons (x : Nat) (b₁ b₂ : Bag) (h : BagEqv b₁ b₂) :
    BagEqv (x :: b₁) (x :: b₂) := by
  sorry
```,
  // 정확성
  "is_a_sorting_algorithm'": ```lean
def IsASortingAlgorithm' (f : List Nat → List Nat) : Prop :=
  ∀ (al : List Nat), BagEqv al (f al) ∧ Sorted (f al)
```,
  "연습문제 insert_bag": body => exercise(stars: 3, name: "insert_bag", body),
  "정확성 1": [
먼저 아래에서 `sort_bag`을 증명할 때 유용하게 쓸 보조정리 `insert_bag`을 증명하세요. 귀납법으로 증명하게 될 것입니다. `open VFA.Sort`를 해 두었지만 `insert`라는 이름은 코어 라이브러리의 `insert`와 겹치므로, 진술에서는 `VFA.Sort.insert`라고 전체 이름을 썼습니다. 이 함수를 펼칠 때도 `unfold VFA.Sort.insert`나 `simp only [VFA.Sort.insert]`처럼 씁니다.
],
  "insert_bag": ```lean
theorem insert_bag (x : Nat) (l : List Nat) :
    BagEqv (x :: l) (VFA.Sort.insert x l) := by
  sorry
```,
  "연습문제 sort_bag": body => exercise(stars: 2, name: "sort_bag", body),
  "sort_bag": ```lean
theorem sort_bag (l : List Nat) : BagEqv l (sort l) := by
  sorry
```,
  "insertion_sort_correct": ```lean
theorem insertion_sort_correct : IsASortingAlgorithm' sort := by
  intro al
  constructor
  · apply sort_bag
  · apply sort_sorted
```,
  "연습문제 permutations_vs_multiset": body => exercise(stars: 1, name: "permutations_vs_multiset", manual: true, body),
  "manual_grade_for_permutations_vs_multiset": none,
  // 순열과 다중집합
  "연습문제 perm_bag": body => exercise(stars: 3, name: "perm_bag", body),
  "perm_bag": ```lean
theorem perm_bag (al bl : List Nat) (h : al ~ bl) : BagEqv al bl := by
  sorry
```,
  "연습문제 bag_nil_inv": body => exercise(stars: 2, name: "bag_nil_inv", level: "advanced", body),
  "bag_nil_inv": ```lean
theorem bag_nil_inv (b : Bag) (h : BagEqv [] b) : b = [] := by
  sorry
```,
  "연습문제 bag_cons_inv": body => exercise(stars: 3, name: "bag_cons_inv", level: "advanced", body),
  "bag_cons_inv": ```lean
theorem bag_cons_inv (l : List Nat) (x n : Nat)
    (h : n + 1 = count x l) :
    ∃ (l₁ l₂ : List Nat),
      l = l₁ ++ x :: l₂
      ∧ count x (l₁ ++ l₂) = n := by
  sorry
```,
  "연습문제 count_insert_other": body => exercise(stars: 2, name: "count_insert_other", level: "advanced", body),
  "count_insert_other": ```lean
theorem count_insert_other (l₁ l₂ : List Nat) (x y : Nat) (h : y ≠ x) :
    count y (l₁ ++ x :: l₂) = count y (l₁ ++ l₂) := by
  sorry
```,
  "연습문제 bag_perm": body => exercise(stars: 3, name: "bag_perm", level: "advanced", body),
  "bag_perm": ```lean
theorem bag_perm (al bl : List Nat) (h : BagEqv al bl) : al ~ bl := by
  sorry
```,
  // 주요 정리: 다중집합과 순열의 동치
  "bag_eqv_iff_perm": ```lean
theorem bagEqv_iff_perm (al bl : List Nat) : BagEqv al bl ↔ al ~ bl := by
  constructor
  · apply bag_perm
  · apply perm_bag
```,
  "sort_specifications_equivalent": [
```lean
theorem sort_specifications_equivalent (sort : List Nat → List Nat) :
    IsASortingAlgorithm sort ↔ IsASortingAlgorithm' sort := by
  unfold IsASortingAlgorithm IsASortingAlgorithm'
  constructor
  · intro h al
    obtain ⟨h₁, h₂⟩ := h al
    exact ⟨(bagEqv_iff_perm al (sort al)).mpr h₁, h₂⟩
  · intro h al
    obtain ⟨h₁, h₂⟩ := h al
    exact ⟨(bagEqv_iff_perm al (sort al)).mp h₁, h₂⟩
```

```lean
end VFA.BagPerm
```
],
)

#bagperm(..side(ids, parts, tokens: tokens))

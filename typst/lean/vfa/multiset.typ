// Multiset: 다중집합으로 검증하는 삽입 정렬: 이 판의 몫. 본문은 /common/vfa/multiset.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/vfa/multiset.typ": multiset
#show: chapter

#let ids = (
  "Multiset": <vfa-Multiset>,
  "다중집합": <vfa-Multiset--1>,
  "정렬의 명세": <vfa-Multiset--2>,
  "삽입 정렬의 검증": <vfa-Multiset--3>,
  "순열 명세와 다중집합 명세의 동치": <vfa-Multiset--4>,
  "정방향": <vfa-Multiset--4-1>,
  "역방향 (고급)": <vfa-Multiset--4-2>,
  "주 정리": <vfa-Multiset--4-3>,
  "Sort": <vfa-Sort>,
)

#let tokens = (
  "sorted": (body: [`Sorted`], batchim: false),
  "[1; 1; 2]": (body: [`[1, 1, 2]`], batchim: false),
  "[2; 1; 1]": (body: [`[2, 1, 1]`], batchim: true, rieul: true),
  "nat": (body: [`Nat`], batchim: true),
  "value": (body: [`Value`], batchim: false),
  "extensionality": (body: [`funext`], batchim: false),
  "is_a_sorting_algorithm": (body: [`IsASortingAlgorithm`], batchim: true),
  "is_a_sorting_algorithm'": (body: [`IsASortingAlgorithm'`], batchim: true),
  "Permutation": (body: [`List.Perm`], batchim: true),
  "Permutation al bl": (body: [`al ~ bl`], batchim: true, rieul: true),
)

#let parts = (
  // Multiset
  // 다중집합
  "value": [
```lean
namespace VFA.Multiset

open scoped List
open scoped VFA.Perm
-- Sort 장의 정의와 정리를 이름만으로 쓸 수 있게 합니다. 다만 `insert`는
-- 코어 라이브러리의 `insert`와 이름이 겹치므로 `VFA.Sort.insert`로 씁니다.
open VFA.Sort
```

```lean
abbrev Value := Nat

abbrev Multiset := Value → Nat
```
],
  "empty": ```lean
def empty : Multiset :=
  fun _ => 0
```,
  "singleton": ```lean
def singleton (v : Value) : Multiset :=
  fun x => if x = v then 1 else 0
```,
  "union": ```lean
def union (a b : Multiset) : Multiset :=
  fun x => a x + b x
```,
  "연습문제 union_assoc": body => exercise(stars: 1, name: "union_assoc", body),
  "다중집합 1": [
한 다중집합이 다른 다중집합과 같음을 증명하려면 #xlink(<lf-Logic>)[Logic] 장에서 소개한 함수 외연성 `funext`를 사용합니다. 아래 증명은 이 원리를 적용하는 택틱 `funext`를 사용하는 것으로 시작합니다. `funext x`는 `apply funext`와 `intro x`를 한꺼번에 하는 택틱으로, 목표 `f = g`를 `f x = g x`로 바꿉니다.
],
  "union_assoc": ```lean
theorem union_assoc (a b c : Multiset) :
    union a (union b c) = union (union a b) c := by
  funext x
  sorry
```,
  "연습문제 union_comm": body => exercise(stars: 1, name: "union_comm", body),
  "union_comm": ```lean
theorem union_comm (a b : Multiset) : union a b = union b a := by
  sorry
```,
  "연습문제 union_swap": body => exercise(stars: 2, name: "union_swap", body),
  "union_swap": ```lean
theorem union_swap (a b c : Multiset) :
    union a (union b c) = union b (union a c) := by
  sorry
```,
  // 정렬의 명세
  "contents": ```lean
def contents (al : List Value) : Multiset :=
  match al with
  | [] => empty
  | a :: bl => union (singleton a) (contents bl)
```,
  "sort_pi_same_contents": ```lean
example :
    contents (sort [3, 1, 4, 1, 5, 9, 2, 6, 5, 3, 5])
    = contents [3, 1, 4, 1, 5, 9, 2, 6, 5, 3, 5] := by
  funext x
  rcases x with _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | x <;> rfl
  -- 이게 왜 될까요? `<;> rfl` 없이 경우를 하나씩 확인해 보세요.
```,
  "is_a_sorting_algorithm'": ```lean
def IsASortingAlgorithm' (f : List Nat → List Nat) : Prop :=
  ∀ (al : List Nat), contents al = contents (f al) ∧ Sorted (f al)
```,
  // 삽입 정렬의 검증
  "연습문제 insert_contents": body => exercise(stars: 3, name: "insert_contents", body),
  "삽입 정렬의 검증 1": [
귀납법으로 진행하세요. 위에서 증명한 `union`에 관한 보조정리들을 활용하면 `funext`가 필요 없습니다. `open VFA.Sort`를 해 두었지만 `insert`라는 이름은 코어 라이브러리의 `insert`와 겹치므로, 위 진술처럼 `VFA.Sort.insert`라고 전체 이름을 써야 합니다. 이 함수를 펼칠 때도 `unfold VFA.Sort.insert`나 `simp only [VFA.Sort.insert]`처럼 씁니다.
],
  "insert_contents": ```lean
theorem insert_contents (x : Nat) (l : List Nat) :
    contents (VFA.Sort.insert x l) = contents (x :: l) := by
  sorry
```,
  "연습문제 sort_contents": body => exercise(stars: 2, name: "sort_contents", body),
  "sort_contents": ```lean
theorem sort_contents (l : List Nat) : contents l = contents (sort l) := by
  sorry
```,
  "연습문제 insertion_sort_correct": body => exercise(stars: 1, name: "insertion_sort_correct", body),
  "insertion_sort_correct": ```lean
theorem insertion_sort_correct : IsASortingAlgorithm' sort := by
  sorry
```,
  "연습문제 permutations_vs_multiset": body => exercise(stars: 1, name: "permutations_vs_multiset", manual: true, body),
  "manual_grade_for_permutations_vs_multiset": none,
  // 순열 명세와 다중집합 명세의 동치
  "순열 명세와 다중집합 명세의 동치 1": code-role("display")[```lean
al ~ bl ↔ contents al = contents bl
```],
  // 정방향
  "연습문제 perm_contents": body => exercise(stars: 3, name: "perm_contents", body),
  "perm_contents": ```lean
theorem perm_contents (al bl : List Nat) (h : al ~ bl) :
    contents al = contents bl := by
  sorry
```,
  // 역방향 (고급)
  "연습문제 contents_nil_inv": body => exercise(stars: 2, name: "contents_nil_inv", level: "advanced", body),
  "contents_nil_inv": ```lean
theorem contents_nil_inv (l : List Nat) (h : ∀ (x : Nat), 0 = contents l x) :
    l = [] := by
  sorry
```,
  "연습문제 contents_cons_inv": body => exercise(stars: 3, name: "contents_cons_inv", level: "advanced", body),
  "contents_cons_inv": ```lean
theorem contents_cons_inv (l : List Nat) (x n : Nat)
    (h : n + 1 = contents l x) :
    ∃ (l₁ l₂ : List Nat),
      l = l₁ ++ x :: l₂
      ∧ contents (l₁ ++ l₂) x = n := by
  sorry
```,
  "연습문제 contents_insert_other": body => exercise(stars: 2, name: "contents_insert_other", level: "advanced", body),
  "contents_insert_other": ```lean
theorem contents_insert_other (l₁ l₂ : List Nat) (x y : Nat) (h : y ≠ x) :
    contents (l₁ ++ x :: l₂) y = contents (l₁ ++ l₂) y := by
  sorry
```,
  "연습문제 contents_perm": body => exercise(stars: 3, name: "contents_perm", level: "advanced", body),
  "contents_perm": ```lean
theorem contents_perm (al bl : List Nat) (h₀ : contents al = contents bl) :
    al ~ bl := by
  have h : ∀ (x : Nat), contents al x = contents bl x := by
    intro x
    rw [h₀]
  clear h₀
  revert bl
  sorry
```,
  // 주 정리
  "연습문제 same_contents_iff_perm": body => exercise(stars: 1, name: "same_contents_iff_perm", body),
  "same_contents_iff_perm": ```lean
theorem same_contents_iff_perm (al bl : List Nat) :
    contents al = contents bl ↔ al ~ bl := by
  sorry
```,
  "연습문제 sort_specifications_equivalent": body => exercise(stars: 2, name: "sort_specifications_equivalent", body),
  "sort_specifications_equivalent": ```lean
theorem sort_specifications_equivalent (sort : List Nat → List Nat) :
    IsASortingAlgorithm sort ↔ IsASortingAlgorithm' sort := by
  sorry
```,
  "주 정리 1": ```lean
end VFA.Multiset
```,
)

#multiset(..side(ids, parts, tokens: tokens))

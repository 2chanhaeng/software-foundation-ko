// Sort: 삽입 정렬: 이 판의 몫. 본문은 /common/vfa/sort.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/vfa/sort.typ": sort
#show: chapter

#let ids = (
  "Sort": <vfa-Sort>,
  "삽입 정렬 프로그램": <vfa-Sort--1>,
  "정확성 명세": <vfa-Sort--2>,
  "정확성 증명": <vfa-Sort--3>,
  "명세 검증하기 (고급)": <vfa-Sort--4>,
  "다른 명세로부터 정확성 증명하기 (선택 사항)": <vfa-Sort--5>,
)

#let tokens = (
  "sorted": (body: [`Sorted`], batchim: false),
  "sorted'": (body: [`Sorted'`], batchim: true),
  "sorted''": (body: [`Sorted''`], batchim: true),
  "length": (body: [`List.length`], batchim: false),
  "nth": (body: [`List.getD`], batchim: false),
  "nth_error_insert": (body: [`getElem?_insert`], batchim: false),
)

#let parts = (
  // Sort
  // 삽입 정렬 프로그램
  "insert": [
```lean
namespace VFA.Sort

open scoped List
open scoped VFA.Perm
```

```lean
-- `insert i l`은 `i`를 리스트 `l` 안의 정렬된 자리에 삽입합니다.
-- 사전 조건: `l`은 정렬되어 있습니다.
def insert (i : Nat) (l : List Nat) : List Nat :=
  match l with
  | [] => [i]
  | h :: t => if i ≤ h then i :: h :: t else h :: insert i t

def sort (l : List Nat) : List Nat :=
  match l with
  | [] => []
  | h :: t => insert h (sort t)

example :
    sort [3, 1, 4, 1, 5, 9, 2, 6, 5, 3, 5]
    = [1, 1, 2, 3, 3, 4, 5, 5, 5, 6, 9] := by
  rfl
```
],
  "삽입 정렬 프로그램 1": [
```lean
#eval insert 7 [1, 3, 4, 8, 12, 14, 18]
```

#output(severity: "information", ```
[1, 3, 4, 7, 8, 12, 14, 18]
```)
],
  // 정확성 명세
  "정확성 명세 1": [
정렬 알고리즘은 원소들을 재배열하여 전순서로 정렬된 리스트를 만들어야 합니다. 이 개념을 Lean에서 형식적으로 표현하는 방법은 여러 가지입니다. 한 가지는 다음과 같이 말하는 귀납적으로 정의된 관계를 쓰는 것입니다.
],
  "sorted": ```lean
inductive Sorted : List Nat → Prop where
  | nil : Sorted []
  | singleton {x : Nat} : Sorted [x]
  | cons {x y : Nat} {l : List Nat} (hxy : x ≤ y) (hyl : Sorted (y :: l)) :
      Sorted (x :: y :: l)
```,
  "정확성 명세 2": [
리스트 `lst`의 인덱스로 생각하여 이렇게 말할 수 있습니다. 유효한 인덱스 `i`와 `j`에 대해 `i < j`이면 `index lst i ≤ index lst j`이다. 여기서 `index lst n`은 `lst`에서 인덱스 `n`에 있는 원소를 뜻합니다. 안타깝게도 이 개념을 형식화하면 지저분해지는데, `index`를 구현하는 Lean 함수는 무엇이든 전함수여야 하기 때문입니다. 즉 인덱스가 리스트의 범위를 벗어나더라도 어떤 결과든 반환해야 합니다. (인덱스가 범위 안에 있다는 증명을 함께 받는 `lst[i]`도 있지만, 여기서는 쓰지 않습니다.) Lean 코어 라이브러리에는 그런 함수가 두 개 있습니다.
],
  "정확성 명세 3": ```lean
example {α : Type} : List α → Nat → α → α := List.getD
example {α : Type} : List α → Nat → Option α := fun l i => l[i]?
```,
  "정확성 명세 4": [
- `List.getD`는 인덱스가 범위를 벗어났을 때 반환할 `α` 타입의 인자, 즉 _기본_값을 하나 더 받습니다. 반면
- `l[i]?`는 인덱스 `i`가 범위 안에 있으면 `some v`를, 그렇지 않으면 오류를 뜻하는 `none`을 반환합니다.
],
  "sorted''": ```lean
def Sorted'' (al : List Nat) : Prop :=
  ∀ (i j : Nat),
    i < j ∧ j < al.length →
    al.getD i 0 ≤ al.getD j 0
```,
  "정확성 명세 5": [
`l[i]?`를 쓴다면 전건을 더 추가해야 합니다.
],
  "sorted'": ```lean
def Sorted' (al : List Nat) : Prop :=
  ∀ (i j iv jv : Nat),
    i < j →
    al[i]? = some iv →
    al[j]? = some jv →
    iv ≤ jv
```,
  "정확성 명세 6": [
여기서는 `al[i]?`와 `al[j]?`가 `some` 결과를 돌려준다는 사실에 `i`와 `j`가 유효하다는 것이 암묵적으로 담겨 있습니다.
],
  "is_a_sorting_algorithm": ```lean
def IsASortingAlgorithm (f : List Nat → List Nat) : Prop :=
  ∀ (al : List Nat), al ~ f al ∧ Sorted (f al)
```,
  // 정확성 증명
  "연습문제 insert_sorted": body => exercise(stars: 3, name: "insert_sorted", body),
  "insert_sorted": ```lean
-- 삽입이 정렬된 상태를 유지함을 증명하세요. Perm에서 정의한 택틱
-- `bdestruct`를 활용하세요.

theorem insert_sorted (a : Nat) (l : List Nat) (h : Sorted l) :
    Sorted (insert a l) := by
  induction h with
  | nil => sorry
  | @singleton x => sorry
  | @cons x y l hxy hyl ih => sorry
```,
  "연습문제 sort_sorted": body => exercise(stars: 2, name: "sort_sorted", body),
  "sort_sorted": ```lean
theorem sort_sorted (l : List Nat) : Sorted (sort l) := by
  sorry
```,
  "연습문제 insert_perm": body => exercise(stars: 3, name: "insert_perm", body),
  "정확성 증명 1": [
다음 보조정리는 곧 보조 도구로 유용하게 쓰일 것입니다. 코어 라이브러리에 있는 `List.Perm`에 관한 유용한 정리들을 활용하세요.
],
  "insert_perm": ```lean
theorem insert_perm (x : Nat) (l : List Nat) : x :: l ~ insert x l := by
  sorry
```,
  "연습문제 sort_perm": body => exercise(stars: 3, name: "sort_perm", body),
  "sort_perm": ```lean
theorem sort_perm (l : List Nat) : l ~ sort l := by
  sorry
```,
  "연습문제 insertion_sort_correct": body => exercise(stars: 1, name: "insertion_sort_correct", body),
  "insertion_sort_correct": ```lean
theorem insertion_sort_correct : IsASortingAlgorithm sort := by
  sorry
```,
  // 명세 검증하기 (고급)
  "연습문제 sorted_sorted'": body => exercise(stars: 4, name: "sorted_sorted'", level: "advanced", body),
  "sorted_sorted'": ```lean
theorem sorted_sorted' (al : List Nat) (h : Sorted al) : Sorted' al := by
```,
  "명세 검증하기 (고급) 1": ```lean
  sorry
```,
  "연습문제 sorted'_sorted": body => exercise(stars: 3, name: "sorted'_sorted", level: "advanced", body),
  "sorted'_sorted": ```lean
theorem sorted'_sorted (al : List Nat) (h : Sorted' al) : Sorted al := by
```,
  "명세 검증하기 (고급) 2": ```lean
  sorry
```,
  // 다른 명세로부터 정확성 증명하기 (선택 사항)
  "연습문제 insert_sorted'": body => exercise(stars: 5, name: "insert_sorted'", optional: true, body),
  "nth_error_insert": ```lean
theorem getElem?_insert (l : List Nat) (a i iv : Nat)
    (h : (insert a l)[i]? = some iv) :
    a = iv ∨ ∃ (i' : Nat), l[i']? = some iv := by
  sorry

theorem insert_sorted' (a : Nat) (l : List Nat) (h : Sorted' l) :
    Sorted' (insert a l) := by
  sorry
```,
  "sort_sorted'": ```lean
theorem sort_sorted' (l : List Nat) : Sorted' (sort l) := by
  induction l with
  | nil =>
    unfold Sorted'
    intro i j iv jv _ h₀
    cases i <;> inv h₀
  | cons x l ih =>
    simp only [sort]
    apply insert_sorted'
    exact ih
```,
  "다른 명세로부터 정확성 증명하기 (선택 사항) 1": ```lean
end VFA.Sort
```,
)

#sort(..side(ids, parts, tokens: tokens))

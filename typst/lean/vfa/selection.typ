// Selection: 선택 정렬: 이 판의 몫. 본문은 /common/vfa/selection.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/vfa/selection.typ": selection
#show: chapter

#let ids = (
  "Selection": <vfa-Selection>,
  "선택 정렬 프로그램": <vfa-Selection--1>,
  "정확성 증명": <vfa-Selection--2>,
  "구조적 재귀가 아닌 재귀 함수": <vfa-Selection--3>,
  "다중집합을 이용한 선택 정렬 (선택 사항)": <vfa-Selection--4>,
  "Sort": <vfa-Sort>,
  "Multiset": <vfa-Multiset>,
)

#let tokens = (
  "selection_sort": (body: [`selectionSort`], batchim: false),
  "destruct": (body: [`cases`], batchim: false),
)

#let parts = (
  // Selection
  "Selection 1": [
#link(<vfa-Sort>)[Sort]에서 세운 정렬 알고리즘의 명세는 선택 정렬을 검증하는 데에도 쓸 수 있습니다. 선택 정렬 프로그램 자체도 흥미로운데, Lean으로 이 프로그램을 작성하다 보면 함수가 종료한다는 것을 Lean에게 납득시키는 새로운 기법을 살펴보게 되기 때문입니다.
],
  // 선택 정렬 프로그램
  "선택 정렬 프로그램 1": [
리스트에 대한 선택 정렬은 삽입 정렬보다 Lean으로 작성하기가 더 까다롭습니다. 먼저 가장 작은 원소를 골라내는 보조 함수를 작성합니다.
],
  "select": [
```lean
namespace VFA.Selection

open scoped List
open scoped VFA.Perm
```

```lean
-- `select x l`은 `(y, l')`인데, 여기서 `y`는 `x :: l`의 가장 작은 원소이고
-- `l'`은 `x :: l`의 나머지 원소 전부입니다.
def select (x : Nat) (l : List Nat) : Nat × List Nat :=
  match l with
  | [] => (x, [])
  | h :: t =>
    if x ≤ h then
      let (j, l') := select x t
      (j, h :: l')
    else
      let (j, l') := select h t
      (j, x :: l')
```
],
  "선택 정렬 프로그램 2": [
#code-role("error")[```lean
def selsort (l : List Nat) : List Nat :=
  match l with
  | [] => []
  | x :: r =>
    let (y, r') := select x r
    y :: selsort r'
```]

#output(severity: "error", ```
fail to show termination for
  VFA.Selection.selsort
with errors
failed to infer structural recursion:
Cannot use parameter l:
  failed to eliminate recursive application
    selsort r'


failed to prove termination, possible solutions:
  - Use `have`-expressions to prove the remaining goals
  - Use `termination_by` to specify a different well-founded relation
  - Use `decreasing_by` to specify your own tactic for discharging this kind of goal
x : Nat
r r' : List Nat
⊢ sizeOf r' < 1 + x + sizeOf r
```)
],
  "선택 정렬 프로그램 3": [
`selsort`는 Lean의 종료 요건을 만족하지 않기 때문에 Lean이 받아들이지 않습니다. 문제는 `selsort` 안의 재귀 호출이 _구조적으로 감소_하지 않는다는 점입니다. 호출 지점에서 넘기는 인자 `r'`에 대해, 그것이 원래 입력 `l`의 더 작은 부분이라는 것을 알 수 없습니다. 실제로 `select`는 그런 리스트를 반환하지 않을 수도 있습니다. 예를 들어 `select 1 [0, 2]`는 `(0, [1, 2])`인데, `[1, 2]`는 `[0, 2]`의 일부가 아닙니다. (구조적 재귀를 찾지 못하면 Lean은 재귀 호출마다 인자의 크기 `sizeOf`가 줄어든다는 것을 스스로 증명해 보기도 합니다. 오류 메시지 끝에 있는 목표가 Lean이 증명하지 못한 바로 그 목표입니다.)
],
  "selsort": ```lean
def selsort (l : List Nat) (n : Nat) : List Nat :=
  match l, n with
  | _, 0 => []  -- 연료가 바닥남
  | [], _ => []
  | x :: r, n' + 1 =>
    let (y, r') := select x r
    y :: selsort r' n'
```,
  "out_of_fuel": ```lean
example : selsort [3, 1, 4, 1, 5] 3 ≠ [1, 1, 3, 4, 5] := by
  intro h
  contradiction
```,
  "extra_fuel": ```lean
example : selsort [3, 1, 4, 1, 5] 10 = [1, 1, 3, 4, 5] := by
  rfl
```,
  "selection_sort": ```lean
def selectionSort (l : List Nat) : List Nat :=
  selsort l l.length

example :
    selectionSort [3, 1, 4, 1, 5, 9, 2, 6, 5, 3, 5]
    = [1, 1, 2, 3, 3, 4, 5, 5, 5, 6, 9] := by
  unfold selectionSort
  rfl
```,
  // 정확성 증명
  "sorted": ```lean
inductive Sorted : List Nat → Prop where
  | nil : Sorted []
  | singleton {x : Nat} : Sorted [x]
  | cons {x y : Nat} {l : List Nat} (hxy : x ≤ y) (hyl : Sorted (y :: l)) :
      Sorted (x :: y :: l)

def IsASortingAlgorithm (f : List Nat → List Nat) : Prop :=
  ∀ (al : List Nat), al ~ f al ∧ Sorted (f al)
```,
  "pairs_example": ```lean
example (a x : Nat) (b l : List Nat)
    (h : (a, b) = (let (c, d) := select x l; (c, d))) :
    (a, b) = select x l := by
  cases e : select x l with
  | mk c' d' =>
    rw [e] at h
    exact h
```,
  "연습문제 select_perm": body => exercise(stars: 2, name: "select_perm", body),
  "정확성 증명 1": [
`select`가 입력의 순열을 반환함을 증명하세요. `l`에 대한 귀납법으로 진행하세요. #link(<vfa-Perm>)[Perm]의 끝부분에서 정의한 `inv` 택틱이 도움이 될 것입니다. `List.Perm.trans`를 적용할 때 가운데 리스트를 Lean이 알아내지 못하면 `List.Perm.trans (l₂ := …)`처럼 직접 지정하세요. 참고로 `simp only [select] at h`로 `select`를 펼치면 `let (j, l') := select x t`로 분해하던 쌍이 `(select x t).fst`와 `(select x t).snd`로 바뀝니다. 이런 쌍은 바로 위의 예처럼 `cases e : select x t with`로 분해할 수 있습니다.
],
  "select_perm": ```lean
theorem select_perm (x : Nat) (l : List Nat) (y : Nat) (r : List Nat)
    (h : select x l = (y, r)) : x :: l ~ y :: r := by
  sorry
```,
  "연습문제 select_rest_length": body => exercise(stars: 1, name: "select_rest_length", body),
  "select_rest_length": ```lean
theorem select_rest_length (x : Nat) (l : List Nat) (y : Nat) (r : List Nat)
    (h : select x l = (y, r)) : l.length = r.length := by
  sorry
```,
  "연습문제 selsort_perm": body => exercise(stars: 3, name: "selsort_perm", body),
  "selsort_perm": ```lean
theorem selsort_perm (n : Nat) (l : List Nat) (h : l.length = n) :
    l ~ selsort l n := by
  sorry
```,
  "연습문제 selection_sort_perm": body => exercise(stars: 1, name: "selectionSort_perm", body),
  "selection_sort_perm": ```lean
theorem selectionSort_perm (l : List Nat) : l ~ selectionSort l := by
  sorry
```,
  "연습문제 select_fst_leq": body => exercise(stars: 2, name: "select_fst_leq", body),
  "select_fst_leq": ```lean
theorem select_fst_leq (al bl : List Nat) (x y : Nat)
    (h : select x al = (y, bl)) : y ≤ x := by
  sorry
```,
  "le_all": ```lean
def LeAll (x : Nat) (xs : List Nat) : Prop :=
  ∀ y ∈ xs, x ≤ y

scoped infix:50 " ≤* " => LeAll
```,
  "연습문제 le_all__le_one": body => exercise(stars: 1, name: "leAll__le_one", body),
  "정확성 증명 2": [
`y`가 `lst`의 어떤 원소보다도 크지 않고 `n`이 `lst`에 들어 있다면, `y`는 `n`보다 크지 않음을 증명하세요. 힌트: `LeAll`의 정의를 떠올려 보세요.
],
  "le_all__le_one": ```lean
theorem leAll__le_one (lst : List Nat) (y n : Nat)
    (h₁ : y ≤* lst) (h₂ : n ∈ lst) : y ≤ n := by
  sorry
```,
  "연습문제 select_smallest": body => exercise(stars: 2, name: "select_smallest", body),
  "select_smallest": ```lean
theorem select_smallest (al bl : List Nat) (x y : Nat)
    (h : select x al = (y, bl)) : y ≤* bl := by
  sorry
```,
  "연습문제 select_in": body => exercise(stars: 2, name: "select_in", body),
  "select_in": ```lean
theorem select_in (al bl : List Nat) (x y : Nat)
    (h : select x al = (y, bl)) : y ∈ x :: al := by
  sorry
```,
  "연습문제 cons_of_small_maintains_sort": body => exercise(stars: 3, name: "cons_of_small_maintains_sort", body),
  "cons_of_small_maintains_sort": ```lean
theorem cons_of_small_maintains_sort (bl : List Nat) (y n : Nat)
    (h₁ : n = bl.length) (h₂ : y ≤* bl) (h₃ : Sorted (selsort bl n)) :
    Sorted (y :: selsort bl n) := by
  sorry
```,
  "연습문제 selsort_sorted": body => exercise(stars: 2, name: "selsort_sorted", body),
  "selsort_sorted": ```lean
theorem selsort_sorted (n : Nat) (al : List Nat) (h : al.length = n) :
    Sorted (selsort al n) := by
  sorry
```,
  "연습문제 selection_sort_sorted": body => exercise(stars: 1, name: "selectionSort_sorted", body),
  "selection_sort_sorted": ```lean
theorem selectionSort_sorted (al : List Nat) : Sorted (selectionSort al) := by
  sorry
```,
  "연습문제 selection_sort_is_correct": body => exercise(stars: 1, name: "selectionSort_is_correct", body),
  "selection_sort_is_correct": ```lean
theorem selectionSort_is_correct : IsASortingAlgorithm selectionSort := by
  sorry
```,
  // 구조적 재귀가 아닌 재귀 함수
  "구조적 재귀가 아닌 재귀 함수 1": [
앞에서는 연료를 써서, Lean이 종료한다고 받아들일 수 있는 구조적 재귀 버전의 `selsort`를 만들었습니다. 연료의 양은 호출할 때마다 줄어들어 결국 0에 이릅니다. 연료 인자가 구조적으로 감소하므로 Lean은 이 정의를 받아들였습니다. 하지만 그 때문에 `selsort`의 구현과 그에 관한 증명이 복잡해졌습니다.
],
  "구조적 재귀가 아닌 재귀 함수 2": [
Lean은 연료와 비슷한 아이디어를 구현하면서도 함수 정의가 구조적 재귀일 것을 요구하지 않는 _정초 재귀_(well-founded recursion)를 지원합니다. 그 대신 함수 정의 뒤에 `termination_by`로 재귀 호출마다 감소하는 _척도(measure)_를 표기해 둡니다. 이 기능은 Lean에 들어 있으므로 따로 불러올 라이브러리는 없습니다.
],
  "구조적 재귀가 아닌 재귀 함수 3": none,
  "구조적 재귀가 아닌 재귀 함수 4": [
이제 `selsort`의 정의에 `termination_by` 표기를 덧붙여, 재귀 호출마다 `l`의 길이가 줄어든다는 것을 Lean에게 알려 줄 수 있습니다. 재귀 호출이 감소한다는 증명에는 `select x r = (y, r')`이라는 등식이 필요하므로, `let` 대신 `match _hs : select x r with`처럼 이름을 붙인 매치로 쌍을 분해해 그 등식을 문맥에 넣어 둡니다. 이름 앞의 밑줄은 이 이름을 함수 본문에서는 쓰지 않는다는 표시입니다. 밑줄이 없으면 Lean은 `decreasing_by`의 증명에서만 쓰이는 이 이름을 쓰이지 않는 변수라고 경고합니다.
],
  "selsort'": ```lean
def selsort' (l : List Nat) : List Nat :=
  match l with
  | [] => []
  | x :: r =>
    -- `_hs`는 `decreasing_by`의 증명에서 쓸 등식 `select x r = (y, r')`의 이름입니다.
    match _hs : select x r with
    | (y, r') => y :: selsort' r'
termination_by l.length
```,
  "구조적 재귀가 아닌 재귀 함수 5": [
`termination_by` 뒤에는 재귀 호출마다 감소하는 척도를 함수의 인자로 나타낸 식을 씁니다. 위에서는 `l.length`입니다. 이 식의 값은 `Nat`처럼 정초 순서가 있는 타입에 속해야 합니다. 그러면 Lean은 모든 재귀 호출에서 이 값이 실제로 감소한다는 것을 증명하라고 요구합니다. 그 증명은 정의 바로 뒤에 `decreasing_by`로 이어 씁니다. 증명을 시작할 때의 목표는 `r'.length < (x :: r).length`이고, 문맥에는 `x`, `r`, `y`, `r'`과 등식 `_hs`가 있습니다. (`decreasing_by`를 생략하면 Lean은 이 목표를 자동으로 증명해 보려다가 실패합니다.)
],
  "구조적 재귀가 아닌 재귀 함수 6": ```lean
decreasing_by
  have hl := select_rest_length x r y r' _hs
  simp only [List.length_cons]
  lia
```,
  "구조적 재귀가 아닌 재귀 함수 7": [
Lean은 이렇게 정초 재귀로 정의한 함수를 `@[irreducible]`로 표시합니다. 그래서 `rfl`이나 `decide`는 이 함수의 정의를 펼쳐 계산하지 않으므로, 다음 첫 번째 단위 테스트는 실패합니다. 이런 함수에 관해 증명할 때는 아래에서 볼 등식 보조정리로 정의를 한 단계씩 펼쳐야 합니다. 두 번째 단위 테스트처럼 `simp`에 `selsort'`과 `select`를 넘기면 `simp`가 그 일을 대신 해 줍니다.
],
  "selsort'_example": [
#code-role("error", expect: "is not definitionally equal")[```lean
example : selsort' [3, 1, 4, 1, 5, 9, 2, 6, 5] = [1, 1, 2, 3, 4, 5, 5, 6, 9] := by
  rfl
```]

```lean
example : selsort' [3, 1, 4, 1, 5, 9, 2, 6, 5] = [1, 1, 2, 3, 4, 5, 5, 6, 9] := by
  simp [selsort', select]
```
],
  "구조적 재귀가 아닌 재귀 함수 8": [
아래처럼 `#print`로 출력해 보면 `selsort'`은 `WellFounded.Nat.fix`라는 정초 재귀 연산자로 정의되어 있고, 재귀 호출에는 감소한다는 증명(`⋯`)이 인자로 붙어 있습니다. 이 정의를 증명에서 그대로 펼쳐 봐야 쓸모가 없습니다.
],
  "구조적 재귀가 아닌 재귀 함수 9": [
```lean
#print selsort'
```

#output(severity: "information", ```
@[irreducible] def VFA.Selection.selsort' : List Nat → List Nat :=
WellFounded.Nat.fix (fun x => x.length) fun l a =>
  (match (motive :=
      (l : List Nat) → ((y : List Nat) → InvImage (fun x1 x2 => x1 < x2) (fun x => x.length) y l → List Nat) → List Nat)
      l with
    | [] => fun x => []
    | x :: r => fun x_1 =>
      match _hs : select x r with
      | (y, r') => y :: x_1 r' ⋯)
    a
```)
],
  "구조적 재귀가 아닌 재귀 함수 10": [
그 대신 `selsort'`에 대해 펼치기나 단순화를 하고 싶은 곳에서는 Lean이 자동으로 만들어 주는 등식 보조정리를 씁니다. `selsort'.eq_def`는 정의 전체를 펼치는 등식이고, `selsort'.eq_1`과 `selsort'.eq_2`는 매치의 분기 하나씩에 대한 등식입니다. `rw [selsort']`, `simp only [selsort']`, `unfold selsort'`은 모두 이 보조정리들을 써서 펼칩니다.
],
  "구조적 재귀가 아닌 재귀 함수 11": [
```lean
#check selsort'.eq_def
```

#output(severity: "information", ```
VFA.Selection.selsort'.eq_def (l : List Nat) :
  selsort' l =
    match l with
    | [] => []
    | x :: r =>
      match _hs : select x r with
      | (y, r') => y :: selsort' r'
```)
],
  "연습문제 selsort'_perm": body => exercise(stars: 1, name: "selsort'_perm", body),
  "구조적 재귀가 아닌 재귀 함수 12": [
힌트: `selsort_perm`에서 쓴 것과 같은 전략을 따르세요. `selsort`를 펼치던 곳에서 `simp only [selsort']`으로 `selsort'`을 펼치면, 나머지는 거의 그대로 쓸 수 있습니다.
],
  "selsort'_perm": ```lean
theorem selsort'_perm (n : Nat) (l : List Nat) (h : l.length = n) :
    l ~ selsort' l := by
  sorry
```,
  "연습문제 cons_of_small_maintains_sort'": body => exercise(stars: 1, name: "cons_of_small_maintains_sort'", body),
  "구조적 재귀가 아닌 재귀 함수 13": [
힌트: `cons_of_small_maintains_sort`에서 쓴 것과 같은 전략을 따르세요. 이번에도 `selsort'`을 펼치는 방법만 다릅니다.
],
  "cons_of_small_maintains_sort'": ```lean
theorem cons_of_small_maintains_sort' (bl : List Nat) (y : Nat)
    (h₁ : y ≤* bl) (h₂ : Sorted (selsort' bl)) :
    Sorted (y :: selsort' bl) := by
  sorry
```,
  "연습문제 selsort'_sorted": body => exercise(stars: 1, name: "selsort'_sorted", body),
  "구조적 재귀가 아닌 재귀 함수 14": [
힌트: `selsort_sorted`에서 쓴 것과 같은 전략을 따르세요. `selsort'`을 펼치는 곳과, 연료에 관한 전제가 없는 `cons_of_small_maintains_sort'`을 쓰는 곳 정도만 바뀝니다.
],
  "selsort'_sorted": ```lean
theorem selsort'_sorted (n : Nat) (al : List Nat) (h : al.length = n) :
    Sorted (selsort' al) := by
  sorry
```,
  "연습문제 selsort'_is_correct": body => exercise(stars: 1, name: "selsort'_is_correct", body),
  "selsort'_is_correct": ```lean
theorem selsort'_is_correct : IsASortingAlgorithm selsort' := by
  sorry
```,
  // 다중집합을 이용한 선택 정렬 (선택 사항)
  "다중집합을 이용한 선택 정렬 (선택 사항) 1": ```lean
open VFA.Multiset
-- `singleton`은 코어 라이브러리의 `singleton`과 이름이 겹치므로, `unfold`나
-- `simp only`로 펼칠 때는 `VFA.Multiset.singleton`처럼 전체 이름을 씁니다.
```,
  "연습문제 select_contents": body => exercise(stars: 3, name: "select_contents", optional: true, body),
  "select_contents": ```lean
theorem select_contents (al bl : List Nat) (x y : Nat)
    (h : select x al = (y, bl)) :
    union (singleton x) (contents al) = union (singleton y) (contents bl) := by
  sorry
```,
  "연습문제 selection_sort_contents": body => exercise(stars: 3, name: "selectionSort_contents", optional: true, body),
  "selection_sort_contents": ```lean
theorem selectionSort_contents (n : Nat) (l : List Nat) (h : l.length = n) :
    contents l = contents (selectionSort l) := by
  sorry
```,
  "연습문제 sorted_iff_sorted": body => exercise(stars: 2, name: "sorted_iff_sorted", optional: true, body),
  "sorted_iff_sorted": ```lean
theorem sorted_iff_sorted (l : List Nat) : Sorted l ↔ VFA.Sort.Sorted l := by
  sorry
```,
  "연습문제 selection_sort_correct'": body => exercise(stars: 1, name: "selectionSort_correct'", optional: true, body),
  "selection_sort_correct'": ```lean
theorem selectionSort_correct' : IsASortingAlgorithm' selectionSort := by
  sorry
```,
  "다중집합을 이용한 선택 정렬 (선택 사항) 2": ```lean
end VFA.Selection
```,
)

#selection(..side(ids, parts, tokens: tokens))

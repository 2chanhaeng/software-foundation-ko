// Merge: 병합 정렬과 그 명세 및 정확성 증명: 이 판의 몫. 본문은 /common/vfa/merge.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/vfa/merge.typ": merge
#show: chapter

#let ids = (
  "Merge": <vfa-Merge>,
  "split과 그 성질": <vfa-Merge--1>,
  "merge 정의하기": <vfa-Merge--2>,
  "mergesort 정의하기": <vfa-Merge--3>,
  "정확성: 정렬됨": <vfa-Merge--4>,
  "정확성: 순열": <vfa-Merge--5>,
  "Multiset": <vfa-Multiset>,
  "BagPerm": <vfa-BagPerm>,
)

#let tokens = (
  "list_ind2_principle": (body: [`ListInd2Principle`], batchim: true, rieul: true),
  "Permutation": (body: [`List.Perm`], batchim: true),
)

#let parts = (
  // Merge
  "Merge 1": ```lean
namespace VFA.Merge

open scoped List
open scoped VFA.Perm
-- Sort 장의 `Sorted`와 `IsASortingAlgorithm`을 이름만으로 쓸 수 있게 합니다.
open VFA.Sort (Sorted IsASortingAlgorithm)
```,
  "Merge 2": code-role("display")[```lean
mergesort xs =
  split xs into ys,zs;
  ys' = mergesort ys;
  zs' = mergesort zs;
  return (merge ys' zs')
```],
  // split과 그 성질
  "split과 그 성질 1": [
병합 정렬의 Lean 코드를 적어 봅시다. 첫 단계는 쪼개는 함수를 작성하는 것입니다. 결과의 크기가 (대략) 같기만 하면 정확히 어떤 방법으로 쪼개는지는 중요하지 않으므로, 이를 구현하는 방법은 여러 가지입니다. 예를 들어 리스트의 길이를 알고 있다면 그것을 이용해 중간 지점에서 쪼갤 수 있습니다. 하지만 여기서는 매력적인 대안을 소개합니다. 원소를 왼쪽 부분 리스트와 오른쪽 부분 리스트에 번갈아 배정하기만 하는 방법입니다.
],
  "split": ```lean
def split {α : Type} (l : List α) : List α × List α :=
  match l with
  | [] => ([], [])
  | [x] => ([x], [])
  | x₁ :: x₂ :: l' =>
    let (l₁, l₂) := split l'
    (x₁ :: l₁, x₂ :: l₂)
```,
  "split_len_first_try": [
#code-role("error")[```lean
theorem split_len_first_try {α : Type} (l l₁ l₂ : List α)
    (h : split l = (l₁, l₂)) :
    l₁.length ≤ l.length ∧ l₂.length ≤ l.length := by
  induction l generalizing l₁ l₂ with
  | nil =>
    inv h
    lia
  | cons a l ih =>
    cases l with
    | nil =>
      inv h
      constructor <;> simp
    | cons x l' =>
      rcases e : split l' with ⟨l₁', l₂'⟩
      simp only [split, e] at h
      inv h
      -- 막혔습니다! ih는 split (x :: l')에 관해 말하지만 우리가
      -- 아는 것은 split (a :: x :: l'), 즉 split l'뿐입니다.
```]

#output(severity: "error", ```
unsolved goals
case refl
α : Type
a x : α
l' : List α
ih : ∀ (l₁ l₂ : List α), split (x :: l') = (l₁, l₂) → l₁.length ≤ (x :: l').length ∧ l₂.length ≤ (x :: l').length
l₁' l₂' : List α
e : split l' = (l₁', l₂')
⊢ (a :: l₁').length ≤ (a :: x :: l').length ∧ (x :: l₂').length ≤ (a :: x :: l').length
```)
],
  "list_ind2_principle": ```lean
def ListInd2Principle : Prop :=
  ∀ (α : Type) (P : List α → Prop),
    (nil : P []) →
    (singleton : ∀ (a : α), P [a]) →
    (cons_cons : ∀ (a b : α) (l : List α), P l → P (a :: b :: l)) →
    ∀ (l : List α), P l
```,
  "split과 그 성질 2": [
이 "비표준" 귀납 원리가 올바르다고 가정하면, 사용할 귀납 원리를 지정할 수 있는 형태의 `induction` 택틱(`induction … using …`)을 써서 `split_len`을 쉽게 증명할 수 있습니다. 원리의 세 전제에 `nil`, `singleton`, `cons_cons`라는 이름을 붙여 두었으므로, `with` 뒤에서 각 경우를 그 이름으로 부를 수 있습니다.
],
  "split_len'": ```lean
theorem split_len' (ip : ListInd2Principle) {α : Type} (l l₁ l₂ : List α)
    (h : split l = (l₁, l₂)) :
    l₁.length ≤ l.length ∧ l₂.length ≤ l.length := by
  unfold ListInd2Principle at ip
  induction l using ip generalizing l₁ l₂ with
  | nil =>
    inv h
    lia
  | singleton a =>
    inv h
    simp
  | cons_cons a b l ih =>
    rcases e : split l with ⟨l₁', l₂'⟩
    simp only [split, e] at h
    inv h
    have := ih l₁' l₂' e
    simp only [List.length_cons]
    lia
```,
  "list_ind2": ```lean
theorem list_ind2 :
    ∀ (α : Type) (P : List α → Prop),
      (nil : P []) →
      (singleton : ∀ (a : α), P [a]) →
      (cons_cons : ∀ (a b : α) (l : List α), P l → P (a :: b :: l)) →
      ∀ (l : List α), P l :=
  fun (α : Type) (P : List α → Prop) (h : P [])
      (h₀ : ∀ (a : α), P [a])
      (h₁ : ∀ (a b : α) (l : List α), P l → P (a :: b :: l)) =>
    let rec ih (l : List α) : P l :=
      match l with
      | [] => h
      | [x] => h₀ x
      | x :: y :: l' => h₁ x y l' (ih l')
    ih
```,
  "split과 그 성질 3": [
여기서 `let rec`은 타입이 `∀ (l : List α), P l`인 지역 재귀 함수 `ih`를 정의하며, 이 함수가 `list_ind2` 전체의 값으로 반환됩니다. 늘 그렇듯이 이 함수는 Lean이 보기에 명백히 종료해야 하고(재귀 호출이 원래 인자 `l`의 부분 리스트 `l'`에 대해 이루어지므로 실제로 그렇습니다), `match`는 가능한 모든 리스트를 빠짐없이 다뤄야 합니다(분명히 그렇습니다).
],
  "split_len": ```lean
theorem split_len {α : Type} (l l₁ l₂ : List α)
    (h : split l = (l₁, l₂)) :
    l₁.length ≤ l.length ∧ l₂.length ≤ l.length := by
  exact split_len' list_ind2 l l₁ l₂ h
```,
  "연습문제 split_perm": body => exercise(stars: 3, name: "split_perm", body),
  "split_perm": ```lean
theorem split_perm {α : Type} (l l₁ l₂ : List α)
    (h : split l = (l₁, l₂)) : l ~ l₁ ++ l₂ := by
  induction l using list_ind2 generalizing l₁ l₂ with
  | nil => sorry
  | singleton x => sorry
  | cons_cons x₁ x₂ l' ih => sorry
```,
  // merge 정의하기
  "merge": code-role("error", expect: "Could not find a decreasing measure")[```lean
def merge (l₁ l₂ : List Nat) : List Nat :=
  match l₁, l₂ with
  | [], _ => l₂
  | _, [] => l₁
  | a₁ :: l₁', a₂ :: l₂' =>
    if a₁ ≤ a₂ then a₁ :: merge l₁' l₂ else a₂ :: merge l₁ l₂'
```],
  "merge 정의하기 1": [
하지만 Lean은 이 정의를 거부합니다. 오류 메시지는 꽤 길지만 두 부분으로 나뉩니다. 앞부분(`failed to infer structural recursion`)은 `l₁`에 대한 구조적 재귀가 호출 `merge l₁ l₂'` 때문에, `l₂`에 대한 구조적 재귀가 호출 `merge l₁' l₂` 때문에 통하지 않는다고 알려 줍니다. 뒷부분(`Could not find a decreasing measure`)은 다른 방법으로도 종료를 보이지 못했다는 뜻인데, 이에 관해서는 곧 다시 이야기하겠습니다.
],
  "merge 정의하기 2": none,
  "merge 정의하기 3": [
Lean은 재귀 정의를 받으면 먼저 그 정의가 어떤 인자에 대해 _구조적으로_ 재귀적인지 살펴봅니다. 즉, 재귀 호출할 때마다 호출되는 쪽에 전달되는 값이 호출하는 쪽 인자 값의 부분 항인, 그런 인자가 있는지 찾습니다. 그런 인자가 있으면 함수가 실제로 종료함이 보장됩니다.
],
  "merge 정의하기 4": [
이 함수가 실제로 종료한다는 것은 꽤 명백합니다. 호출할 때마다 `l₁`이나 `l₂` 중 하나에 원래 값의 꼬리가 전달되기 때문입니다. 하지만 안타깝게도 구조적 재귀에서는 재귀 호출이 언제나 _고정된 하나의_ 인자에 대해 감소해야 하는데, `l₁`도 `l₂`도 그 조건을 만족하지 않습니다. 그러면 Lean은 _정초 재귀_(well-founded recursion)를 시도합니다. 인자의 크기나 그 사전식 조합처럼 재귀 호출마다 줄어드는 _척도_(measure)를 찾아, 정말로 줄어드는지 증명해 보는 것입니다. 여기서는 쌍 `(l₁, l₂)`의 사전식 순서가 알맞아 보입니다. 첫 번째 호출에서는 `l₁`이 줄어들고, 두 번째 호출에서는 `l₁`이 그대로이고 `l₂`가 줄어들기 때문입니다. 그런데 Lean은 두 번째 호출 `merge l₁ l₂'`에서 `l₁`이 그대로라는 것조차 보이지 못합니다. 패턴 매칭이 `l₁`을 `a₁ :: l₁'`로 나누었지만, 종료를 증명할 때는 재귀 호출에 넘긴 `l₁`이 바로 그 `a₁ :: l₁'`이라는 사실을 쓸 수 없기 때문입니다.
],
  "merge 정의하기 5": [
함수가 실제로 종료한다는 것을 Lean에게 납득시키는 방법은 여러 가지가 있습니다. (척도를 `termination_by`로 직접 지정하고 그 증명을 직접 쓰는 방법은 아래 `mergesort`에서 보겠습니다.) 이 경우에는 두 번째 재귀 호출에 `l₁` 대신 `a₁ :: l₁'`을 넘기기만 하면 됩니다.
],
  "merge 정의하기 6": ```lean
def merge (l₁ l₂ : List Nat) : List Nat :=
  match l₁, l₂ with
  | [], _ => l₂
  | _, [] => l₁
  | a₁ :: l₁', a₂ :: l₂' =>
    if a₁ ≤ a₂ then a₁ :: merge l₁' l₂ else a₂ :: merge (a₁ :: l₁') l₂'
```,
  "merge 정의하기 7": [
이번에는 Lean이 이 정의를 받아들입니다. 구조적 재귀는 여전히 불가능하지만, 정초 재귀로 넘어가 쌍 `(l₁, l₂)`의 사전식 순서가 재귀 호출마다 줄어든다는 것을 스스로 찾아내어 증명했기 때문입니다. (정의 끝에 `termination_by?`를 붙이면 Lean이 찾아낸 척도를 `termination_by (l₁, l₂)`처럼 알려 줍니다.)
],
  "merge 정의하기 8": [
이 정의는 꽤 잘 동작하는 것으로 드러납니다. 유일하게 성가신 점은, 정초 재귀로 정의한 함수는 증명 안에서 계산으로 펼쳐지지 않는다는 것입니다. 예를 들어 `merge [1, 4] [2] = [1, 2, 4]`조차 `rfl`이나 `decide`로는 증명할 수 없습니다. (`#eval`로 실행하는 데는 아무 문제가 없습니다.) 그 대신 Lean이 정의와 함께 만들어 두는 _등식 보조정리_로 한 단계씩 펼쳐야 합니다.
],
  "merge 정의하기 9": [
등식 보조정리는 `merge`의 매치 분기마다 하나씩 있으며, `rw [merge]`와 `simp only [merge]`가 이를 씁니다.
],
  "merge 정의하기 10": ```lean
#check @merge.eq_1
#check @merge.eq_2
#check @merge.eq_3
```,
  "merge 정의하기 11": [
\==>
],
  "merge 정의하기 12": [
#code-role("recall-statement")[```lean
merge.eq_1 : ∀ (l₂ : List Nat), merge [] l₂ = l₂
```]

#code-role("recall-statement")[```lean
merge.eq_2 : ∀ (l₁ : List Nat), (l₁ = [] → False) → merge l₁ [] = l₁
```]

#code-role("recall-statement")[```lean
merge.eq_3 : ∀ (a₁ : Nat) (l₁' : List Nat) (a₂ : Nat) (l₂' : List Nat),
  merge (a₁ :: l₁') (a₂ :: l₂') =
    if a₁ ≤ a₂ then a₁ :: merge l₁' (a₂ :: l₂') else a₂ :: merge (a₁ :: l₁') l₂'
```]
],
  "merge 정의하기 13": [
두 번째 등식 보조정리에는 `l₁ = [] → False`라는 부수 조건이 붙어 있습니다. 두 번째 분기의 패턴 `_, []`가 첫 번째 분기의 패턴 `[], _`와 겹치므로, 첫 번째 분기에 해당하지 않을 때에만 두 번째 분기가 쓰이기 때문입니다. 이제 `merge`에 관한 다음의 간단한 보조정리들을 증명해 봅시다.
],
  "merge2": ```lean
theorem merge2 (x₁ x₂ : Nat) (r₁ r₂ : List Nat) (h : x₁ ≤ x₂) :
    merge (x₁ :: r₁) (x₂ :: r₂) = x₁ :: merge r₁ (x₂ :: r₂) := by
  rw [merge]  -- 세 번째 등식 보조정리로 왼쪽의 merge를 한 단계 펼칩니다.
  bdestruct h₀ : x₁ ≤ x₂
  -- 참인 경우는 bdestruct가 이미 해결했습니다.
  -- h와 h₀이 서로 모순이므로 남은 경우는 lia로 해결됩니다.
  -- 하지만 (그 점은 잠시 제쳐 두고) r₂에 어떤 구조를 부여하면
  -- 펼치기를 더 진행시킬 수 있다는 점에 주목하세요.
  try simp only [merge]  -- 아무 일도 하지 않음: 맞는 등식 보조정리가 없습니다
  cases r₂ <;> simp only [merge]  -- 어느 정도 진전이 있음
  · lia
  · lia

theorem merge_nil_l (l : List Nat) : merge [] l = l := by
  -- 첫 번째 등식 보조정리가 그대로 들어맞으므로, 이번에는 l을 분해하지
  -- 않아도 됩니다.
  rw [merge]
```,
  "merge 정의하기 14": [
(1) 정초 재귀로 정의한 함수는 계산으로 펼쳐지지 않으므로, 등식 보조정리(`rw [merge]`, `simp only [merge]`)로 펼치세요.
],
  "merge 정의하기 15": [
(2) 등식 보조정리가 들어맞지 않으면(인자가 아직 패턴의 모양을 갖추지 않았으면) 인자를 분해해 보세요.
],
  // mergesort 정의하기
  "mergesort": [
#code-role("error")[```lean
def mergesort (l : List Nat) : List Nat :=
  let (l₁, l₂) := split l
  merge (mergesort l₁) (mergesort l₂)
```]

#output(severity: "error", ```
fail to show termination for
  VFA.Merge.mergesort
with errors
failed to infer structural recursion:
Cannot use parameter l:
  failed to eliminate recursive application
    mergesort l₁


failed to prove termination, possible solutions:
  - Use `have`-expressions to prove the remaining goals
  - Use `termination_by` to specify a different well-founded relation
  - Use `decreasing_by` to specify your own tactic for discharging this kind of goal
l l₁ : List Nat
⊢ sizeOf l₁ < sizeOf l
```)
],
  "mergesort 정의하기 1": [
이 함수에는 인자가 하나뿐이므로 Lean은 먼저 그 인자에 대한 구조적 재귀를 시도하고, 다음으로 인자의 크기(`sizeOf l`)를 척도로 삼는 정초 재귀를 시도합니다. 하지만 이번에도 위와 같은 불평과 함께 정의를 거부합니다.
],
  "mergesort 정의하기 2": none,
  "mergesort 정의하기 3": [
이번에도 문제는 `l₁`과 `l₂`가 `l`보다 "작다"는 것을 Lean이 알 방법이 없다는 것입니다(위 메시지의 마지막 줄 `sizeOf l₁ < sizeOf l`이 Lean이 증명하지 못한 목표입니다). 그리고 이번에는 Lean이 멍청하다고 불평하기도 어렵습니다. `split`이 전달받은 리스트보다 작은 리스트를 반환한다는 사실은 결코 자명하지 않기 때문입니다.
],
  "mergesort 정의하기 4": [
사실 이것은 참이 아닙니다! 빈 리스트나 원소가 하나인 리스트에서 `split`이 어떻게 동작하는지 생각해 보세요\... 이는 Lean이 함수의 전체성(totality)을 요구하는 덕분에 오히려 코드의 정의를 바로잡을 수 있게 되는 경우입니다. 우리가 정말로 작성하고 싶은 것은 다음에 더 가까운 코드입니다.
],
  "mergesort 정의하기 5": code-role("error", expect: "failed to prove termination")[```lean
def mergesort (l : List Nat) : List Nat :=
  match l with
  | [] => []
  | [x] => [x]
  | _ =>
    let (l₁, l₂) := split l
    merge (mergesort l₁) (mergesort l₂)
```],
  "mergesort 정의하기 6": [
이제 이 함수는 정말로 종료합니다! 하지만 Lean은 여전히 이 정의를 거부합니다. `split`이 돌려준 `l₁`이 `l`보다 짧다는 것을 스스로 증명하지 못하기 때문입니다. 그러니 척도를 직접 지정하고, 함수가 더 작은 인자에 대해서만 자기 자신을 호출한다는 것을 명시적으로 증명해야 합니다. 그 증명에 필요한 정보가 남도록 정의도 두 군데 고칩니다. 세 번째 분기의 패턴을 `_` 대신 `x₁ :: x₂ :: l'`로 적어 리스트에 원소가 두 개 이상 있다는 사실을 남기고, 구조 분해 `let` 대신 `match h : split (x₁ :: x₂ :: l') with`를 써서 `split`의 결과에 관한 등식에 `h`라는 이름을 붙입니다.
],
  "mergesort 정의하기 7": ```lean
def mergesort (l : List Nat) : List Nat :=
  match l with
  | [] => []
  | [x] => [x]
  | x₁ :: x₂ :: l' =>
    -- h는 아래 decreasing_by에서 씁니다.
    match h : split (x₁ :: x₂ :: l') with
    | (l₁, l₂) => merge (mergesort l₁) (mergesort l₂)
termination_by l.length
```,
  "mergesort 정의하기 8": [
`termination_by l.length`는 인자 `l`의 길이가 감소하는 _척도_ 역할을 한다는 뜻입니다. Lean은 재귀 호출마다 이 척도가 정말로 줄어든다는 증명 목표를 만듭니다. 보통은 기본 택틱으로 이런 목표를 스스로 풀지만, 여기서는 `split`의 성질이 필요하므로 그럴 수 없습니다. 그래서 `decreasing_by` 뒤에 증명을 직접 적습니다. 목표는 재귀 호출마다 하나씩, 모두 두 개입니다. 다행히 필요한 사실은 이미 증명해 두었습니다. (Lean은 `h`가 쓰이지 않는다고 경고하는데, 이 경고는 `decreasing_by` 안에서 쓰인 것을 세지 않습니다.)
],
  "mergesort 정의하기 9": [
```lean
decreasing_by
  · -- l₁에 대한 재귀 호출
    rcases e : split l' with ⟨l₁', l₂'⟩
    simp only [split, e] at h
    inv h
    have := split_len l' l₁' l₂' e
    simp only [List.length_cons]
    lia
  · -- l₂에 대한 재귀 호출
    rcases e : split l' with ⟨l₁', l₂'⟩
    simp only [split, e] at h
    inv h
    have := split_len l' l₁' l₂' e
    simp only [List.length_cons]
    lia

#eval mergesort [3, 1, 4, 1, 5, 9, 2, 6, 5, 3, 5]
```

#output(severity: "information", ```
[1, 1, 2, 3, 3, 4, 5, 5, 5, 6, 9]
```)
],
  "mergesort 정의하기 10": [
`decreasing_by`의 증명은 `mergesort`의 계산에 끼어들지 않으므로, 위에서처럼 `#eval`로 `mergesort`를 실행할 수 있습니다. 하지만 `merge`와 마찬가지로 `mergesort`도 증명 안에서는 계산으로 펼쳐지지 않습니다. 예를 들어 `mergesort [2, 1] = [1, 2]`는 `rfl`로 증명할 수 없습니다.
],
  "mergesort 정의하기 11": [
그 대신 `merge` 때처럼 Lean은 이 함수를 다룰 때 필요한 몇 가지 유용한 보조 정의를 자동으로 만들어 줍니다. 첫째로, 함수를 한 단계 펼쳐 주는 보조정리 `mergesort.eq_def`를 얻습니다.
],
  "mergesort 정의하기 12": ```lean
#check @mergesort.eq_def
```,
  "mergesort 정의하기 13": code-role("recall-statement")[```lean
mergesort.eq_def : ∀ (l : List Nat),
  mergesort l =
    match l with
    | [] => []
    | [x] => [x]
    | x₁ :: x₂ :: l' =>
      match h : split (x₁ :: x₂ :: l') with
      | (l₁, l₂) => merge (mergesort l₁) (mergesort l₂)
```],
  "mergesort 정의하기 14": [
`mergesort` 호출을 펼칠 때는 `rw [mergesort.eq_def]`(또는 같은 일을 하는 `unfold mergesort`)를 쓰거나, 매치 분기별 등식 보조정리 `mergesort.eq_1`, `mergesort.eq_2`, `mergesort.eq_3`을 쓰는 `rw [mergesort]`, `simp only [mergesort]`를 쓰면 됩니다. `rfl`이나 `decide`로 계산해서 펼치려고 해서는 안 됩니다.
],
  "mergesort 정의하기 15": [
둘째로, 귀납 원리 `mergesort.induct_unfolding`을 얻습니다. 이 원리는 `mergesort`의 재귀 구조를 그대로 따르며, 경우마다 `mergesort l`을 이미 한 단계 펼쳐 둡니다. `fun_induction mergesort l` 택틱이 바로 이 원리로 귀납법을 씁니다. 이 원리를 이용해 귀납법을 쓰는 것이 인자 `l`에 대해 리스트 귀납법을 쓰려고 애쓰는 것보다 훨씬 쉬울 수 있습니다. (`mergesort l`을 펼쳐 두지 않는 `mergesort.induct`도 있습니다.)
],
  "mergesort 정의하기 16": ```lean
#check @mergesort.induct_unfolding
```,
  "mergesort 정의하기 17": code-role("recall-statement")[```lean
mergesort.induct_unfolding : ∀ (motive : List Nat → List Nat → Prop),
  motive [] [] →
    (∀ (x : Nat), motive [x] [x]) →
      (∀ (x₁ x₂ : Nat) (l' l₁ l₂ : List Nat),
          split (x₁ :: x₂ :: l') = (l₁, l₂) →
            motive l₁ (mergesort l₁) →
              motive l₂ (mergesort l₂) →
                motive (x₁ :: x₂ :: l') (merge (mergesort l₁) (mergesort l₂))) →
        ∀ (l : List Nat), motive l (mergesort l)
```],
  // 정확성: 정렬됨
  "정확성: 정렬됨 1": code-role("display")[```lean
IsASortingAlgorithm mergesort
```],
  "연습문제 sorted_merge1": body => exercise(stars: 2, name: "sorted_merge1", body),
  "sorted_merge1": ```lean
theorem sorted_merge1 (x x₁ : Nat) (l₁ : List Nat) (x₂ : Nat) (l₂ : List Nat)
    (h₁ : x ≤ x₁) (h₂ : x ≤ x₂)
    (h : Sorted (merge (x₁ :: l₁) (x₂ :: l₂))) :
    Sorted (x :: merge (x₁ :: l₁) (x₂ :: l₂)) := by
  sorry
```,
  "연습문제 sorted_merge": body => exercise(stars: 4, name: "sorted_merge", body),
  "sorted_merge": ```lean
theorem sorted_merge (l₁ : List Nat) (h₁ : Sorted l₁)
    (l₂ : List Nat) (h₂ : Sorted l₂) :
    Sorted (merge l₁ l₂) := by
  -- 힌트: 이것은 Sorted l₁이 아니라 l₁에 대해 귀납법을 쓰는 편이 _훨씬_
  -- 쉬운 보기 드문 경우입니다. l₂에 대한 중첩된 귀납법도
  -- 써야 할 것입니다.
  sorry
```,
  "연습문제 mergesort_sorts": body => exercise(stars: 2, name: "mergesort_sorts", body),
  "mergesort_sorts": ```lean
theorem mergesort_sorts (l : List Nat) : Sorted (mergesort l) := by
  fun_induction mergesort l with  -- 특별한 귀납 원리를 사용한다는 점에 유의하세요.
  | case1 => sorry
  | case2 x => sorry
  | case3 x₁ x₂ l' l₁ l₂ h ih₁ ih₂ => sorry
```,
  // 정확성: 순열
  "연습문제 merge_perm": body => exercise(stars: 3, name: "merge_perm", level: "advanced", body),
  "merge_perm": ```lean
theorem merge_perm (l₁ l₂ : List Nat) : l₁ ++ l₂ ~ merge l₁ l₂ := by
  -- 힌트: l₂에 대한 중첩된 귀납법이 필요합니다.
  sorry
```,
  "연습문제 mergesort_perm": body => exercise(stars: 3, name: "mergesort_perm", level: "advanced", body),
  "mergesort_perm": ```lean
theorem mergesort_perm (l : List Nat) : l ~ mergesort l := by
  sorry
```,
  "mergesort_correct": [
```lean
theorem mergesort_correct : IsASortingAlgorithm mergesort := by
  intro l
  constructor
  · apply mergesort_perm
  · apply mergesort_sorts
```

```lean
end VFA.Merge
```
],
)

#merge(..side(ids, parts, tokens: tokens))

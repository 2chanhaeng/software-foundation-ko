// Priqueue: 우선순위 큐: 이 판의 몫. 본문은 /common/vfa/priqueue.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/vfa/priqueue.typ": priqueue
#show: chapter

#let ids = (
  "Priqueue": <vfa-Priqueue>,
  "모듈 시그니처": <vfa-Priqueue--1>,
  "구현": <vfa-Priqueue--2>,
  "몇 가지 준비": <vfa-Priqueue--2-1>,
  "프로그램": <vfa-Priqueue--2-2>,
  "우선순위 큐에 대한 술어": <vfa-Priqueue--3>,
  "표현 불변식": <vfa-Priqueue--3-1>,
  "추상화 관계에 대한 기본 점검": <vfa-Priqueue--3-2>,
  "큐 연산의 특성": <vfa-Priqueue--3-3>,
)

#let tokens = (
  "delete_max": (body: [`deleteMax`], batchim: false),
)

#let parts = (
  // Priqueue
  "Priqueue 1": [
- `empty : Priqueue`
- `insert : Key → Priqueue → Priqueue`
- `deleteMax : Priqueue → Option (Key × Priqueue)`
],
  "Priqueue 2": [
- `merge : Priqueue → Priqueue → Priqueue`
],
  "Priqueue 3": [
== 시그니처 <vfa-Priqueue--1>
],
  "Priqueue 4": [
다음은 키가 자연수인 우선순위 큐의 올바른 구현이 갖춰야 할 "시그니처"입니다. Lean에서는 시그니처를 구조체 `PriorityQueue`로 나타냅니다. 우선순위 큐의 타입 `Priqueue`와 각 연산이 필드이고, 표현 불변식 `Priq`과 추상화 관계 `Abs`, 그리고 연산이 지켜야 할 법칙들도 저마다 필드입니다. 법칙 필드의 타입은 명제이므로, 이 필드를 채우려면 그 법칙을 증명해야 합니다. 그래서 이 구조체의 값 하나는 곧 _올바른_ 우선순위 큐 구현 하나입니다. 키의 타입 `Key`는 구조체 앞에서 `Nat`으로 정의해 둡니다. Lean의 `Nat`은 컴파일된 코드에서 이진 표현을 쓰므로 비교가 효율적이지만, 어느 쪽이든 이번 장(그리고 #link(<vfa-Binom>)[Binom] 장)에서는 비교 한 번에 드는 시간은 신경 쓰지 않겠습니다.
],
  "priqueue": [
```lean
namespace VFA.Priqueue

open scoped List
open scoped VFA.Perm
```

```lean
abbrev Key : Type := Nat

structure PriorityQueue where
  -- 우선순위 큐의 타입과 연산
  Priqueue : Type
  empty : Priqueue
  insert : Key → Priqueue → Priqueue
  deleteMax : Priqueue → Option (Key × Priqueue)
  merge : Priqueue → Priqueue → Priqueue
  -- 표현 불변식과 추상화 관계
  Priq : Priqueue → Prop
  Abs : Priqueue → List Key → Prop
  -- 법칙
  can_relate (p : Priqueue) : Priq p → ∃ al, Abs p al
  abs_perm (p : Priqueue) (al bl : List Key) :
    Priq p → Abs p al → Abs p bl → al ~ bl
  empty_priq : Priq empty
  empty_relate : Abs empty []
  insert_priq (k : Key) (p : Priqueue) : Priq p → Priq (insert k p)
  insert_relate (p : Priqueue) (al : List Key) (k : Key) :
    Priq p → Abs p al → Abs (insert k p) (k :: al)
  deleteMax_none_relate (p : Priqueue) :
    Priq p → (Abs p [] ↔ deleteMax p = none)
  deleteMax_some_priq (p q : Priqueue) (k : Key) :
    Priq p → deleteMax p = some (k, q) → Priq q
  deleteMax_some_relate (p q : Priqueue) (k : Key) (pl ql : List Key) :
    Priq p →
    Abs p pl →
    deleteMax p = some (k, q) →
    Abs q ql →
    pl ~ k :: ql ∧ ∀ x ∈ ql, k ≥ x
  merge_priq (p q : Priqueue) : Priq p → Priq q → Priq (merge p q)
  merge_relate (p q : Priqueue) (pl ql al : List Key) :
    Priq p → Priq q →
    Abs p pl → Abs q ql → Abs (merge p q) al →
    al ~ pl ++ ql
```
],
  // 구현
  "구현 1": ```lean
-- 구현의 정의와 정리는 네임스페이스 `ListPriqueue`에 모읍니다.
namespace ListPriqueue
```,
  "구현 2": [
이제 우리가 할 일은 시그니처의 필드마다 그에 맞는 것을 내놓는 것입니다. 타입과 연산의 필드에는 정의를, 법칙의 필드에는 그 법칙을 증명한 정리를 내놓아야 합니다. 이 장에서는 그것들을 방금 연 네임스페이스 `ListPriqueue` 안에서 하나씩 정의하고 증명한 다음, 장의 맨 끝에서 모두 묶어 `PriorityQueue` 타입의 값 `listPriqueue`를 만듭니다. 그 값을 만들 때 Lean은 모든 필드가 채워졌는지, 그리고 채운 것들의 타입이 시그니처의 타입과 맞아떨어지는지 확인합니다. 모든 것을 제공하기 전에 `PriorityQueue` 값을 만들려고 하면 오류가 납니다. 아직 아무것도 정의하지 않은 지금 만들려고 하면, Lean은 빠진 필드를 모두 나열합니다.
],
  "구현 3": [
#code-role("error")[```lean
example : PriorityQueue where
```]

#output(severity: "error", ```
Fields missing: `Priqueue`, `empty`, `insert`, `deleteMax`, `merge`, `Priq`, `Abs`, `can_relate`, `abs_perm`, `empty_priq`, `empty_relate`, `insert_priq`, `insert_relate`, `deleteMax_none_relate`, `deleteMax_some_priq`, `deleteMax_some_relate`, `merge_priq`, `merge_relate`
```)
],
  // 몇 가지 준비
  "몇 가지 준비 1": [
#link(<vfa-Selection>)[Selection] 장에 있는 `select` 함수를 복사하되, 최소 원소 대신 최대 원소를 고르도록 바꾼 것입니다.
],
  "select": ```lean
def select (i : Nat) (l : List Nat) : Nat × List Nat :=
  match l with
  | [] => (i, [])
  | h :: t =>
    if i ≥ h then
      let (j, l') := select i t
      (j, h :: l')
    else
      let (j, l') := select h t
      (j, i :: l')
```,
  "연습문제 select_perm_and_friends": body => exercise(stars: 3, name: "select_perm_and_friends", body),
  "select_perm": ```lean
theorem select_perm (i : Nat) (l : List Nat) :
    let (j, r) := select i l
    i :: l ~ j :: r := by
  -- Selection 장에 있는 증명을 복사한 뒤 한 글자만 바꾸세요.
  induction l generalizing i with (simp only [select])
  | nil => sorry
  | cons a l ih => sorry

theorem select_biggest_aux (i : Nat) (al : List Nat) (j : Nat) (bl : List Nat)
    (h₁ : ∀ x ∈ bl, j ≥ x) (h₂ : select i al = (j, bl)) :
    j ≥ i := by
  -- Selection 장에 있는 `select_smallest_aux`의 증명을 복사해서 고치세요.
  sorry

theorem select_biggest (i : Nat) (al : List Nat) (j : Nat) (bl : List Nat)
    (h : select i al = (j, bl)) :
    ∀ x ∈ bl, j ≥ x := by
  -- Selection 장에 있는 `select_smallest`의 증명을 복사해서 고치세요.
  induction al generalizing i j bl with (simp only [select] at h)
  | nil =>
    sorry
  | cons a al ih =>
    bdestruct hia : i ≥ a
    · rcases e : select i al with ⟨j', bl'⟩
      sorry
    sorry
```,
  // 프로그램
  "key": ```lean
-- 키의 타입으로는 시그니처와 함께 정의한 `Key`를 그대로 씁니다.

abbrev Priqueue : Type := List Key

def empty : Priqueue := []

def insert (k : Key) (p : Priqueue) : Priqueue := k :: p

def deleteMax (p : Priqueue) : Option (Key × Priqueue) :=
  match p with
  | i :: p' => some (select i p')
  | [] => none

def merge (p q : Priqueue) : Priqueue := p ++ q
```,
  // 우선순위 큐에 대한 술어
  // 표현 불변식
  "priq": ```lean
def Priq (_ : Priqueue) : Prop := True
```,
  "Abs'": ```lean
inductive Abs' : Priqueue → List Key → Prop where
  | intro (p : Priqueue) : Abs' p p

def Abs : Priqueue → List Key → Prop := Abs'
```,
  // 추상화 관계에 대한 기본 점검
  "can_relate": ```lean
theorem can_relate (p : Priqueue) : Priq p → ∃ al, Abs p al := by
  intro _
  exists p
  constructor
```,
  "abs_perm": ```lean
theorem abs_perm (p : Priqueue) (al bl : List Key) :
    Priq p → Abs p al → Abs p bl → al ~ bl := by
  intro _ ha hb
  inv ha
  inv hb
  apply List.Perm.refl
```,
  // 큐 연산의 특성
  "empty_priq": ```lean
theorem empty_priq : Priq empty := by
  constructor

theorem empty_relate : Abs empty [] := by
  constructor

theorem insert_priq (k : Key) (p : Priqueue) : Priq p → Priq (insert k p) := by
  intro _
  constructor

theorem insert_relate (p : Priqueue) (al : List Key) (k : Key) :
    Priq p → Abs p al → Abs (insert k p) (k :: al) := by
  intro _ h
  unfold insert
  inv h
  constructor

theorem deleteMax_some_priq (p q : Priqueue) (k : Key) :
    Priq p → deleteMax p = some (k, q) → Priq q := by
  intro _ _
  constructor
```,
  "연습문제 simple_priq_proofs": body => exercise(stars: 2, name: "simple_priq_proofs", body),
  "delete_max_None_relate": ```lean
theorem deleteMax_none_relate (p : Priqueue) :
    Priq p → (Abs p [] ↔ deleteMax p = none) := by
  sorry

theorem deleteMax_some_relate (p q : Priqueue) (k : Key) (pl ql : List Key) :
    Priq p →
    Abs p pl →
    deleteMax p = some (k, q) →
    Abs q ql →
    pl ~ k :: ql ∧ ∀ x ∈ ql, k ≥ x := by
  sorry

theorem merge_priq (p q : Priqueue) : Priq p → Priq q → Priq (merge p q) := by
  intro _ _
  constructor

theorem merge_relate (p q : Priqueue) (pl ql al : List Key) :
    Priq p → Priq q →
    Abs p pl → Abs q ql → Abs (merge p q) al →
    al ~ pl ++ ql := by
  sorry
```,
  "큐 연산의 특성 1": ```lean
end ListPriqueue

-- 시그니처의 필드마다 `ListPriqueue`에서 정의하거나 증명한 것을 채워 넣습니다.
-- 빠진 필드가 있거나 타입이 맞지 않으면 Lean이 오류를 냅니다.
def listPriqueue : PriorityQueue where
  Priqueue := ListPriqueue.Priqueue
  empty := ListPriqueue.empty
  insert := ListPriqueue.insert
  deleteMax := ListPriqueue.deleteMax
  merge := ListPriqueue.merge
  Priq := ListPriqueue.Priq
  Abs := ListPriqueue.Abs
  can_relate := ListPriqueue.can_relate
  abs_perm := ListPriqueue.abs_perm
  empty_priq := ListPriqueue.empty_priq
  empty_relate := ListPriqueue.empty_relate
  insert_priq := ListPriqueue.insert_priq
  insert_relate := ListPriqueue.insert_relate
  deleteMax_none_relate := ListPriqueue.deleteMax_none_relate
  deleteMax_some_priq := ListPriqueue.deleteMax_some_priq
  deleteMax_some_relate := ListPriqueue.deleteMax_some_relate
  merge_priq := ListPriqueue.merge_priq
  merge_relate := ListPriqueue.merge_relate

end VFA.Priqueue
```,
)

#priqueue(..side(ids, parts, tokens: tokens))

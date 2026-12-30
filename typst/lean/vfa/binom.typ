// Binom: 이항 큐: 이 판의 몫. 본문은 /common/vfa/binom.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/vfa/binom.typ": binom
#show: chapter

#let ids = (
  "Binom": <vfa-Binom>,
  "필수 읽을거리": <vfa-Binom--1>,
  "프로그램": <vfa-Binom--2>,
  "특성 술어": <vfa-Binom--3>,
  "알고리즘의 정확성 증명": <vfa-Binom--4>,
  "여러 함수가 표현 불변식을 보존함": <vfa-Binom--4-1>,
  "추상화 관계": <vfa-Binom--4-2>,
  "추상화 관계에 대한 온전성 검사": <vfa-Binom--4-3>,
  "여러 함수가 추상화 관계를 보존함": <vfa-Binom--4-4>,
  "선택 연습문제": <vfa-Binom--4-5>,
  "측정": <vfa-Binom--5>,
)

#let tokens = (
  "Leaf": (body: [`leaf`], batchim: false),
  "tree": (body: [`Tree`], batchim: false),
  "pow2heap": (body: [`Pow2Heap`], batchim: true),
  "priq": (body: [`Priq`], batchim: true),
  "tree_elems": (body: [`TreeElems`], batchim: false),
  "priqueue_elems": (body: [`PriqueueElems`], batchim: false),
  "tree_elems_ext": (body: [`treeElems_ext`], batchim: false),
  "priqueue_elems_ext": (body: [`priqueueElems_ext`], batchim: false),
)

#let parts = (
  // Binom
  "Binom 1": [
연산 `empty`는 상수 시간이고, `insert`, `deleteMax`, `merge`는 logN 시간입니다. (Lean의 `Nat`은 컴파일된 코드에서 이진 표현을 쓰므로, 키를 한 번 비교하는 데 선형 시간이 걸리지도 않습니다.)
],
  // 필수 읽을거리
  // 프로그램
  "key": [
```lean
namespace VFA.Binom

open scoped List
open scoped VFA.Perm
open VFA.Priqueue (Key PriorityQueue)
```

```lean
-- 구현의 정의와 정리는 네임스페이스 `BinomQueue`에 모읍니다.
-- 키의 타입으로는 Priqueue 장에서 시그니처와 함께 정의한 `Key`를 씁니다.
namespace BinomQueue

inductive Tree : Type where
  | node (k : Key) (l r : Tree) : Tree
  | leaf : Tree

-- 생성자를 `Tree.node`, `Tree.leaf` 대신 `node`, `leaf`로 쓸 수 있게 합니다.
open Tree (node leaf)
```
],
  "priqueue": [
```lean
abbrev Priqueue : Type := List Tree

def empty : Priqueue := []

def smash (t u : Tree) : Tree :=
  match t, u with
  | node x t₁ leaf, node y u₁ leaf =>
    if x > y then node x (node y u₁ t₁) leaf
    else node y (node x t₁ u₁) leaf
  | _, _ => leaf  -- 임의의 가짜 트리

def carry (q : List Tree) (t : Tree) : List Tree :=
  match q, t with
  | [], leaf => []
  | [], _ => [t]
  | leaf :: q', _ => t :: q'
  | u :: q', leaf => u :: q'
  | u :: q', _ => leaf :: carry q' (smash t u)

def insert (x : Key) (q : Priqueue) : Priqueue :=
  carry q (node x leaf leaf)

#reduce List.foldl (fun x q => insert q x) empty [3, 1, 4, 1, 5, 9, 2, 3, 5]
```

#output(severity: "information", ```
[node 5 leaf leaf, leaf, leaf,
  node 9 (node 4 (node 3 (node 1 leaf leaf) (node 1 leaf leaf)) (node 3 (node 2 leaf leaf) (node 5 leaf leaf))) leaf]
```)
],
  "프로그램 1": none,
  "join": ```lean
def join (p q : Priqueue) (c : Tree) : Priqueue :=
  match p, q, c with
  | [], _, _ => carry q c
  | _, [], _ => carry p c
  | leaf :: p', leaf :: q', _ => c :: join p' q' leaf
  | leaf :: p', q₁ :: q', leaf => q₁ :: join p' q' leaf
  | leaf :: p', q₁ :: q', node _ _ _ => leaf :: join p' q' (smash c q₁)
  | p₁ :: p', leaf :: q', leaf => p₁ :: join p' q' leaf
  | p₁ :: p', leaf :: q', node _ _ _ => leaf :: join p' q' (smash c p₁)
  | p₁ :: p', q₁ :: q', _ => c :: join p' q' (smash p₁ q₁)

def unzip (t : Tree) (cont : Priqueue → Priqueue) : Priqueue :=
  match t with
  | node x t₁ t₂ => unzip t₂ (fun q => node x t₁ leaf :: cont q)
  | leaf => cont []

def heapDeleteMax (t : Tree) : Priqueue :=
  match t with
  | node _ t₁ leaf => unzip t₁ (fun u => u)
  | _ => []  -- 형태가 잘못되었거나 비어 있는 트리에 대한 가짜 값

def findMax' (current : Key) (q : Priqueue) : Key :=
  match q with
  | [] => current
  | leaf :: q' => findMax' current q'
  | node x _ _ :: q' => findMax' (if x > current then x else current) q'

def findMax (q : Priqueue) : Option Key :=
  match q with
  | [] => none
  | leaf :: q' => findMax q'
  | node x _ _ :: q' => some (findMax' x q')

def deleteMaxAux (m : Key) (p : Priqueue) : Priqueue × Priqueue :=
  match p with
  | leaf :: p' =>
    let (j, k) := deleteMaxAux m p'
    (leaf :: j, k)
  | node x t₁ leaf :: p' =>
    if m > x then
      let (j, k) := deleteMaxAux m p'
      (node x t₁ leaf :: j, k)
    else
      (leaf :: p', heapDeleteMax (node x t₁ leaf))
  | _ => ([], [])  -- 가짜 값

def deleteMax (q : Priqueue) : Option (Key × Priqueue) :=
  match findMax q with
  | none => none
  | some m =>
    let (p', q') := deleteMaxAux m q
    some (m, join p' q' leaf)

def merge (p q : Priqueue) : Priqueue := join p q leaf
```,
  // 특성 술어
  "pow2heap'": ```lean
def Pow2Heap' (n : Nat) (m : Key) (t : Tree) : Prop :=
  match n, m, t with
  | 0, _, leaf => True
  | 0, _, node _ _ _ => False
  | _ + 1, _, leaf => False
  | n' + 1, m, node k l r => m ≥ k ∧ Pow2Heap' n' k l ∧ Pow2Heap' n' m r
```,
  "pow2heap": ```lean
def Pow2Heap (n : Nat) (t : Tree) : Prop :=
  match t with
  | node m t₁ leaf => Pow2Heap' n m t₁
  | _ => False
```,
  "priq'": ```lean
def Priq' (i : Nat) (l : List Tree) : Prop :=
  match l with
  | t :: l' => (t = leaf ∨ Pow2Heap i t) ∧ Priq' (i + 1) l'
  | [] => True
```,
  "priq": ```lean
def Priq (q : Priqueue) : Prop := Priq' 0 q
```,
  // 알고리즘의 정확성 증명
  // 여러 함수가 표현 불변식을 보존함
  "연습문제 empty_priq": body => exercise(stars: 1, name: "empty_priq", body),
  "empty_priq": ```lean
theorem empty_priq : Priq empty := by
  sorry
```,
  "연습문제 smash_valid": body => exercise(stars: 2, name: "smash_valid", body),
  "smash_valid": ```lean
theorem smash_valid (n : Nat) (t u : Tree)
    (ht : Pow2Heap n t) (hu : Pow2Heap n u) :
    Pow2Heap (n + 1) (smash t u) := by
  sorry
```,
  "연습문제 carry_valid": body => exercise(stars: 3, name: "carry_valid", body),
  "carry_valid": ```lean
theorem carry_valid (n : Nat) (q : List Tree) (hq : Priq' n q)
    (t : Tree) (ht : t = leaf ∨ Pow2Heap n t) :
    Priq' n (carry q t) := by
  sorry
```,
  "연습문제 insert_valid": body => exercise(stars: 2, name: "insert_priq", optional: true, body),
  "insert_priq": ```lean
theorem insert_priq (x : Key) (q : Priqueue) : Priq q → Priq (insert x q) := by
  sorry
```,
  "연습문제 join_valid": body => exercise(stars: 3, name: "join_valid", optional: true, body),
  "join_valid": ```lean
-- 이 증명은 꽤 길지만, 각 단계는 비교적 간단합니다.
-- 귀납법은 맨 처음에 딱 한 번만 하면 됩니다.
theorem join_valid (p q : Priqueue) (c : Tree) (n : Nat)
    (hp : Priq' n p) (hq : Priq' n q) (hc : c = leaf ∨ Pow2Heap n c) :
    Priq' n (join p q c) := by
  sorry
```,
  "merge_priq": ```lean
theorem merge_priq (p q : Priqueue) : Priq p → Priq q → Priq (merge p q) := by
  intro hp hq
  unfold merge
  apply join_valid
  · exact hp
  · exact hq
  · left
    rfl
```,
  "연습문제 delete_max_Some_priq": body => exercise(stars: 5, name: "deleteMax_some_priq", optional: true, body),
  "delete_max_Some_priq": ```lean
theorem deleteMax_some_priq (p q : Priqueue) (k : Key) :
    Priq p → deleteMax p = some (k, q) → Priq q := by
  sorry
```,
  // 추상화 관계
  "tree_elems": ```lean
inductive TreeElems : Tree → List Key → Prop where
  | leaf : TreeElems leaf []
  | node {bl br : List Key} {v : Key} {tl tr : Tree} {b : List Key}
      (hl : TreeElems tl bl)
      (hr : TreeElems tr br)
      (hb : b ~ v :: (bl ++ br)) :
      TreeElems (node v tl tr) b
```,
  "연습문제 priqueue_elems": body => exercise(stars: 3, name: "PriqueueElems", manual: true, body),
  "priqueue_elems": ```lean
inductive PriqueueElems : List Tree → List Key → Prop where
  --  여기를 채우세요
```,
  "Abs": ```lean
def Abs (p : Priqueue) (al : List Key) : Prop := PriqueueElems p al
```,
  // 추상화 관계에 대한 온전성 검사
  "연습문제 tree_elems_ext": body => exercise(stars: 2, name: "treeElems_ext", body),
  "추상화 관계에 대한 온전성 검사 1": [
`TreeElems` 관계의 외연성 정리
],
  "tree_elems_ext": ```lean
theorem treeElems_ext (t : Tree) (e₁ e₂ : List Key)
    (h : e₁ ~ e₂) (ht : TreeElems t e₁) : TreeElems t e₂ := by
  sorry
```,
  "연습문제 tree_perm": body => exercise(stars: 2, name: "tree_perm", body),
  "tree_perm": ```lean
theorem tree_perm (t : Tree) (e₁ e₂ : List Key)
    (h₁ : TreeElems t e₁) (h₂ : TreeElems t e₂) : e₁ ~ e₂ := by
  sorry
```,
  "연습문제 priqueue_elems_ext": body => exercise(stars: 2, name: "priqueueElems_ext", body),
  "priqueue_elems_ext": ```lean
theorem priqueueElems_ext (q : List Tree) (e₁ e₂ : List Key)
    (h : e₁ ~ e₂) (hq : PriqueueElems q e₁) : PriqueueElems q e₂ := by
  sorry
```,
  "연습문제 abs_perm": body => exercise(stars: 2, name: "abs_perm", body),
  "abs_perm": ```lean
theorem abs_perm (p : Priqueue) (al bl : List Key) :
    Priq p → Abs p al → Abs p bl → al ~ bl := by
  sorry
```,
  "연습문제 can_relate": body => exercise(stars: 2, name: "can_relate", body),
  "tree_can_relate": ```lean
theorem tree_can_relate (t : Tree) : ∃ al, TreeElems t al := by
  sorry

theorem can_relate (p : Priqueue) : Priq p → ∃ al, Abs p al := by
  sorry
```,
  // 여러 함수가 추상화 관계를 보존함
  "연습문제 empty_relate": body => exercise(stars: 1, name: "empty_relate", body),
  "empty_relate": ```lean
theorem empty_relate : Abs empty [] := by
  sorry
```,
  "연습문제 smash_elems": body => exercise(stars: 3, name: "smash_elems", body),
  "smash_elems": ```lean
theorem smash_elems (n : Nat) (t u : Tree) (bt bu : List Key)
    (ht : Pow2Heap n t) (hu : Pow2Heap n u)
    (hbt : TreeElems t bt) (hbu : TreeElems u bu) :
    TreeElems (smash t u) (bt ++ bu) := by
  sorry
```,
  // 선택 연습문제
  "연습문제 carry_elems": body => exercise(stars: 4, name: "carry_elems", optional: true, body),
  "carry_elems": ```lean
theorem carry_elems (n : Nat) (q : List Tree) (hq : Priq' n q)
    (t : Tree) (ht : t = leaf ∨ Pow2Heap n t)
    (eq et : List Key) (heq : PriqueueElems q eq) (het : TreeElems t et) :
    PriqueueElems (carry q t) (eq ++ et) := by
  sorry
```,
  "연습문제 insert_elems": body => exercise(stars: 2, name: "insert_relate", optional: true, body),
  "insert_relate": ```lean
theorem insert_relate (p : Priqueue) (al : List Key) (k : Key) :
    Priq p → Abs p al → Abs (insert k p) (k :: al) := by
  sorry
```,
  "연습문제 join_elems": body => exercise(stars: 4, name: "join_elems", optional: true, body),
  "join_elems": ```lean
theorem join_elems (p q : Priqueue) (c : Tree) (n : Nat)
    (hp : Priq' n p) (hq : Priq' n q) (hc : c = leaf ∨ Pow2Heap n c)
    (pe qe ce : List Key)
    (hpe : PriqueueElems p pe) (hqe : PriqueueElems q qe) (hce : TreeElems c ce) :
    PriqueueElems (join p q c) (ce ++ (pe ++ qe)) := by
  sorry
```,
  "연습문제 merge_relate": body => exercise(stars: 2, name: "merge_relate", optional: true, body),
  "merge_relate": ```lean
theorem merge_relate (p q : Priqueue) (pl ql al : List Key) :
    Priq p → Priq q →
    Abs p pl → Abs q ql → Abs (merge p q) al →
    al ~ pl ++ ql := by
  sorry
```,
  "연습문제 delete_max_None_relate": body => exercise(stars: 5, name: "deleteMax_none_relate", optional: true, body),
  "delete_max_None_relate": ```lean
theorem deleteMax_none_relate (p : Priqueue) :
    Priq p → (Abs p [] ↔ deleteMax p = none) := by
  sorry
```,
  "연습문제 delete_max_Some_relate": body => exercise(stars: 5, name: "deleteMax_some_relate", optional: true, body),
  "delete_max_Some_relate": ```lean
theorem deleteMax_some_relate (p q : Priqueue) (k : Key) (pl ql : List Key) :
    Priq p →
    Abs p pl →
    deleteMax p = some (k, q) →
    Abs q ql →
    pl ~ k :: ql ∧ ∀ x ∈ ql, k ≥ x := by
  sorry
```,
  "선택 연습문제 1": [
다음 정의로 끝입니다! 우리는 이항 큐가 병합 가능한 우선순위 큐의 올바른 구현임을 보였습니다. 즉, 시그니처 `PriorityQueue`를 만족하는 값 `binomQueue`를 만들어 보였습니다.
],
  "선택 연습문제 2": ```lean
end BinomQueue

-- 시그니처의 필드마다 `BinomQueue`에서 정의하거나 증명한 것을 채워 넣습니다.
def binomQueue : PriorityQueue where
  Priqueue := BinomQueue.Priqueue
  empty := BinomQueue.empty
  insert := BinomQueue.insert
  deleteMax := BinomQueue.deleteMax
  merge := BinomQueue.merge
  Priq := BinomQueue.Priq
  Abs := BinomQueue.Abs
  can_relate := BinomQueue.can_relate
  abs_perm := BinomQueue.abs_perm
  empty_priq := BinomQueue.empty_priq
  empty_relate := BinomQueue.empty_relate
  insert_priq := BinomQueue.insert_priq
  insert_relate := BinomQueue.insert_relate
  deleteMax_none_relate := BinomQueue.deleteMax_none_relate
  deleteMax_some_priq := BinomQueue.deleteMax_some_priq
  deleteMax_some_relate := BinomQueue.deleteMax_some_relate
  merge_priq := BinomQueue.merge_priq
  merge_relate := BinomQueue.merge_relate
```,
  // 측정
  "연습문제 binom_measurement": body => exercise(stars: 5, name: "binom_measurement", optional: true, body),
  "측정 1": [
Lean에서는 프로그램을 다른 언어로 추출할 필요 없이 그대로 컴파일해 실행할 수 있습니다. 무작위 입력으로 이 장의 프로그램을 실행해 보는 Lean 프로그램을 작성하세요. 그 실행 시간을 #link(<vfa-Priqueue>)[Priqueue]의 구현과 비교해 보세요.
],
  "측정 2": ```lean
end VFA.Binom
```,
)

#binom(..side(ids, parts, tokens: tokens))

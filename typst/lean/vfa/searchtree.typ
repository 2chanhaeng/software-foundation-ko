// SearchTree: 이진 탐색 트리: 이 판의 몫. 본문은 /common/vfa/searchtree.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/vfa/searchtree.typ": searchtree
#show: chapter

#let ids = (
  "SearchTree": <vfa-SearchTree>,
  "BST 구현": <vfa-SearchTree--1>,
  "BST 불변식": <vfa-SearchTree--2>,
  "BST 연산의 정확성": <vfa-SearchTree--3>,
  "BST와 고차 함수 비교 (선택 사항)": <vfa-SearchTree--4>,
  "BST를 리스트로 변환하기": <vfa-SearchTree--5>,
  "1부: 같은 바인딩": <vfa-SearchTree--5-1>,
  "2부: 정렬됨 (고급)": <vfa-SearchTree--5-2>,
  "3부: 중복 없음 (고급, 선택)": <vfa-SearchTree--5-3>,
  "더 빠른 elements 구현": <vfa-SearchTree--6>,
  "elements의 대수적 명세": <vfa-SearchTree--7>,
  "모델 기반 명세": <vfa-SearchTree--8>,
  "또 다른 추상화 관계 (선택, 고급)": <vfa-SearchTree--9>,
  "탐색 트리의 효율": <vfa-SearchTree--10>,
  "Lists": <lf-Lists>,
  "Maps": <lf-Maps>,
  "Maps (2)": <vfa-Maps>,
  "IndProp": <lf-IndProp>,
)

#let tokens = (
  "nat": (body: [`Nat`], batchim: true),
  "<=?": (body: [`≤`], batchim: false),
  "tree": (body: [`Tree`], batchim: false),
  "empty_tree": (body: [`emptyTree`], batchim: false),
  "×": (body: [`*`], batchim: false),
  "t_apply_empty": (body: [`TotalMap.apply_empty`], batchim: false),
  "t_update_eq": (body: [`TotalMap.update_eq`], batchim: false),
  "t_update_neq": (body: [`TotalMap.update_neq`], batchim: false),
  "∃": (body: [`exists`], batchim: false),
  "NoDup": (body: [`List.Nodup`], batchim: true),
  "map": (body: [`List.map`], batchim: true),
  "fast_elements": (body: [`fastElements`], batchim: false),
  "kvs_insert": (body: [`kvsInsert`], batchim: false),
  "update": (body: [`PartialMap.update`], batchim: false),
  "empty": (body: [`PartialMap.empty`], batchim: false),
  "update_eq": (body: [`PartialMap.update_eq`], batchim: false),
  "None": (body: [`none`], batchim: true),
  "option": (body: [`Option`], batchim: true),
  "Abs": (body: [`abs`], batchim: false),
)

#let parts = (
  // SearchTree
  // BST 구현
  "key": [
```lean
namespace VFA.SearchTree

open scoped List
open scoped VFA.Perm
open VFA.Maps
```

```lean
abbrev Key : Type := Nat
```
],
  "tree": ```lean
inductive Tree (V : Type) : Type where
  | E : Tree V
  | T (l : Tree V) (k : Key) (v : V) (r : Tree V) : Tree V

-- 생성자를 `Tree.E`, `Tree.T` 대신 `E`, `T`로 쓸 수 있게 합니다.
open Tree (E T)

-- `T l k v r`를 `l.T k v r`로 출력하지 않게 합니다.
attribute [pp_nodot] Tree.T
```,
  "ex_tree": ```lean
def exTree : Tree String :=
  T (T E 2 "two" E) 4 "four" (T E 5 "five" E)
```,
  "empty_tree": ```lean
def emptyTree {V : Type} : Tree V :=
  E
```,
  "bound": ```lean
def bound {V : Type} (k : Key) (t : Tree V) : Bool :=
  match t with
  | E => false
  | T l x _ r => if k < x then bound k l
                 else if k > x then bound k r
                 else true
```,
  "lookup": ```lean
def lookup {V : Type} (d : V) (k : Key) (t : Tree V) : V :=
  match t with
  | E => d
  | T l x v r => if k < x then lookup d k l
                 else if k > x then lookup d k r
                 else v
```,
  "insert": ```lean
def insert {V : Type} (k : Key) (v : V) (t : Tree V) : Tree V :=
  match t with
  | E => T E k v E
  | T l x v' r => if k < x then T (insert k v l) x v' r
                  else if k > x then T l x v' (insert k v r)
                  else T l k v r
```,
  "BST 구현 1": ```lean
namespace Tests
```,
  "bst_ex₁": ```lean
example :
    insert 5 "five" (insert 2 "two" (insert 4 "four" emptyTree)) = exTree := by
  rfl

example : lookup "" 5 exTree = "five" := by rfl

example : lookup "" 3 exTree = "" := by rfl

example : bound 3 exTree = false := by rfl

end Tests
```,
  // BST 불변식
  "t": ```lean
namespace NotBst

def t : Tree String :=
  T (T E 5 "five" E) 4 "four" (T E 2 "two" E)
```,
  "not_bst_lookup_wrong": ```lean
example : lookup "" 2 t ≠ "two" := by
  simp only [lookup, t]
  intro contra
  contradiction

end NotBst
```,
  "ForallT": ```lean
def ForallT {V : Type} (P : Key → V → Prop) (t : Tree V) : Prop :=
  match t with
  | E => True
  | T l k v r => P k v ∧ ForallT P l ∧ ForallT P r
```,
  "BST": ```lean
inductive BST {V : Type} : Tree V → Prop where
  | empty : BST E
  | node {l : Tree V} {x : Key} {v : V} {r : Tree V}
      (hl : ForallT (fun y _ => y < x) l)
      (hr : ForallT (fun y _ => y > x) r)
      (hbl : BST l)
      (hbr : BST r) :
      BST (T l x v r)
```,
  "is_BST_ex": ```lean
example : BST exTree := by
  unfold exTree
  repeat (constructor <;> try simp [ForallT])

example : ¬ BST NotBst.t := by
  unfold NotBst.t
  intro contra
  cases contra with
  | node hl _ _ _ =>
    simp only [ForallT] at hl
    lia
```,
  "연습문제 empty_tree_BST": body => exercise(stars: 1, name: "emptyTree_bst", body),
  "empty_tree_BST": ```lean
theorem emptyTree_bst {V : Type} : BST (@emptyTree V) := by
  sorry
```,
  "연습문제 insert_BST": body => exercise(stars: 3, name: "insert_bst", body),
  "ForallT_insert": ```lean
theorem forallT_insert {V : Type} (P : Key → V → Prop) (t : Tree V)
    (h : ForallT P t) (k : Key) (v : V) (hkv : P k v) :
    ForallT P (insert k v t) := by
  sorry
```,
  "insert_BST": ```lean
theorem insert_bst {V : Type} (k : Key) (v : V) (t : Tree V) (h : BST t) :
    BST (insert k v t) := by
  sorry
```,
  "BST 불변식 1": [
BST를 만드는 연산은 `emptyTree`와 `insert`뿐이므로, `T`로 직접 만든 것이 아니라면 어떤 `Tree`든 BST임이 보장됩니다. 따라서 `T`를 외부에 드러내기보다는 트리 연산 내부에서만 쓰도록 제한하는 것이 합리적입니다. Lean에서는 생성자를 `private`으로 선언하거나 트리를 구조체(structure)로 감싸서, 그 정의가 있는 파일 밖에서는 생성자를 직접 쓸 수 없게 하는 식으로 이렇게 할 수 있습니다. 자세한 내용은 #link(<vfa-ADT>)[ADT]를 참고하세요.
],
  // BST 연산의 정확성
  "BST 연산의 정확성 1": code-role("display")[```lean
(a + b) + c = a + (b + c)
a + b = b + a
a + 0 = a
(a * b) * c = a * (b * c)
a * b = b * a
a * 1 = a
a * 0 = 0
a * (b + c) = a * b + a * c
```],
  "BST 연산의 정확성 2": code-role("display")[```lean
lookup d k emptyTree = d
```],
  "BST 연산의 정확성 3": code-role("display")[```lean
lookup d k (insert k v t) = v
```],
  "BST 연산의 정확성 4": code-role("display")[```lean
lookup d k' (insert k v t) = lookup d k' t      if k ≠ k'
```],
  "lookup_empty": ```lean
theorem lookup_empty {V : Type} (d : V) (k : Key) :
    lookup d k emptyTree = d := by
  rfl

theorem lookup_insert_eq {V : Type} (t : Tree V) (d : V) (k : Key) (v : V) :
    lookup d k (insert k v t) = v := by
  induction t with
  | E =>
    simp only [insert, lookup]
    bdestruct (k < k) <;> bdestruct (k > k) <;> lia
  | T l x w r ihl ihr =>
    simp only [insert]
    bdestruct (k < x) <;> bdestruct (k > x) <;> simp only [lookup] <;> lia
```,
  "BST 연산의 정확성 5": [
이 증명의 기본 방법은 눈에 보이는 비교를 모두 `bdestruct`한 다음 `lia`를 아낌없이 쓰는 것입니다. Lean의 `lia`는 선형 산술만 다루는 것이 아니라, 목표에 남은 `if`를 그 조건에 따라 나누어 보고 귀납 가설처럼 가설에 있는 등식도 활용합니다. 그래서 `lookup`을 펼쳐 새로 드러난 `if`까지 일일이 `bdestruct`하지 않아도 증명이 끝납니다. 이 과정을 자동화해 봅시다. 목표에서 `if`를 찾아 그 조건으로 경우를 나누는 일은 Lean의 `split` 택틱이 해 줍니다.
],
  "bdestruct_guard": ```lean
-- `split`은 목표에서 첫 번째 `if`를 찾아, 그 조건이 참인 경우와 거짓인
-- 경우로 목표를 나눕니다.
scoped macro "bdall" : tactic =>
  `(tactic| repeat ((try simp only [bound, lookup, insert]); split <;> try lia))

theorem lookup_insert_eq' {V : Type} (t : Tree V) (d : V) (k : Key) (v : V) :
    lookup d k (insert k v t) = v := by
  induction t <;> bdall
```,
  "lookup_insert_neq": ```lean
theorem lookup_insert_neq {V : Type} (t : Tree V) (d : V) (k k' : Key) (v : V)
    (h : k ≠ k') :
    lookup d k' (insert k v t) = lookup d k' t := by
  induction t <;> bdall
```,
  "연습문제 bound_correct": body => exercise(stars: 3, name: "bound_correct", optional: true, manual: true, body),
  "manual_grade_for_bound_correct": ```lean
--  여기를 채우세요
```,
  "연습문제 bound_default": body => exercise(stars: 1, name: "bound_default", optional: true, body),
  "bound_default": ```lean
theorem bound_default {V : Type} (k : Key) (d : V) (t : Tree V)
    (h : bound k t = false) :
    lookup d k t = d := by
  sorry
```,
  // BST와 고차 함수 비교 (선택 사항)
  "BST와 고차 함수 비교 (선택 사항) 1": ```lean
example : ∀ {V : Type} (d : V) (k : Key),
    lookup d k emptyTree = d := by
  exact lookup_empty

example : ∀ {V : Type} (k : Key) (d : V),
    TotalMap.empty d k = d := by
  exact TotalMap.apply_empty
```,
  "BST와 고차 함수 비교 (선택 사항) 2": ```lean
example : ∀ {V : Type} (t : Tree V) (d : V) (k : Key) (v : V),
    lookup d k (insert k v t) = v := by
  exact lookup_insert_eq

example : ∀ {V : Type} (m : TotalMap V) (k : Key) (v : V),
    (TotalMap.update m k v) k = v := by
  exact TotalMap.update_eq
```,
  "BST와 고차 함수 비교 (선택 사항) 3": ```lean
example : ∀ {V : Type} (t : Tree V) (d : V) (k k' : Key) (v : V),
    k ≠ k' → lookup d k' (insert k v t) = lookup d k' t := by
  exact lookup_insert_neq

example : ∀ {V : Type} (v : V) (k k' : Key) (m : TotalMap V),
    k ≠ k' → (TotalMap.update m k v) k' = m k' := by
  exact TotalMap.update_neq
```,
  "BST와 고차 함수 비교 (선택 사항) 4": ```lean
example : ∀ {V : Type} (m : TotalMap V) (v₁ v₂ : V) (k : Key),
    TotalMap.update (TotalMap.update m k v₁) k v₂ = TotalMap.update m k v₂ := by
  exact TotalMap.update_shadow

example : ∀ {V : Type} (k : Key) (m : TotalMap V),
    TotalMap.update m k (m k) = m := by
  exact TotalMap.update_same

example : ∀ {V : Type} (v₁ v₂ : V) (k₁ k₂ : Key) (m : TotalMap V),
    k₂ ≠ k₁ →
    TotalMap.update (TotalMap.update m k₂ v₂) k₁ v₁
    = TotalMap.update (TotalMap.update m k₁ v₁) k₂ v₂ := by
  exact TotalMap.update_permute
```,
  "연습문제 lookup_insert_shadow": body => exercise(stars: 2, name: "lookup_insert_shadow", optional: true, body),
  "lookup_insert_shadow": ```lean
theorem lookup_insert_shadow {V : Type} (t : Tree V) (v v' d : V) (k k' : Key) :
    lookup d k' (insert k v (insert k v' t)) = lookup d k' (insert k v t) := by
  bdestruct h : k = k'
  · sorry
  · sorry
```,
  "연습문제 lookup_insert_same": body => exercise(stars: 2, name: "lookup_insert_same", optional: true, body),
  "lookup_insert_same": ```lean
theorem lookup_insert_same {V : Type} (k k' : Key) (d : V) (t : Tree V) :
    lookup d k' (insert k (lookup d k t) t) = lookup d k' t := by
  sorry
```,
  "연습문제 lookup_insert_permute": body => exercise(stars: 2, name: "lookup_insert_permute", optional: true, body),
  "lookup_insert_permute": ```lean
theorem lookup_insert_permute {V : Type} (v₁ v₂ d : V) (k₁ k₂ k' : Key) (t : Tree V)
    (h : k₁ ≠ k₂) :
    lookup d k' (insert k₁ v₁ (insert k₂ v₂ t))
    = lookup d k' (insert k₂ v₂ (insert k₁ v₁ t)) := by
  sorry
```,
  "insert_shadow_equality": ```lean
theorem insert_shadow_equality {V : Type} (t : Tree V) (k : Key) (v v' : V) :
    insert k v (insert k v' t) = insert k v t := by
  induction t <;> bdall
```,
  "연습문제 direct_equalities_break": body => exercise(stars: 2, name: "direct_equalities_break", optional: true, body),
  "insert_same_equality_breaks": ```lean
theorem insert_same_equality_breaks :
    ∃ (V : Type) (d : V) (t : Tree V) (k : Key),
      insert k (lookup d k t) t ≠ t := by
  sorry

theorem insert_permute_equality_breaks :
    ∃ (V : Type) (v₁ v₂ : V) (k₁ k₂ : Key) (t : Tree V),
      k₁ ≠ k₂ ∧ insert k₁ v₁ (insert k₂ v₂ t) ≠ insert k₂ v₂ (insert k₁ v₁ t) := by
  sorry
```,
  // BST를 리스트로 변환하기
  "elements": ```lean
def elements {V : Type} (t : Tree V) : List (Key × V) :=
  match t with
  | E => []
  | T l k v r => elements l ++ ([(k, v)] ++ elements r)

example :
    elements exTree = [(2, "two"), (4, "four"), (5, "five")] := by
  rfl
```,
  // 1부: 같은 바인딩
  "elements_complete_broken_spec": ```lean
def ElementsCompleteBrokenSpec : Prop :=
  ∀ (V : Type) (k : Key) (v d : V) (t : Tree V),
    BST t →
    lookup d k t = v →
    (k, v) ∈ elements t
```,
  "elements_complete_broken": [
#code-role("error")[```lean
theorem elements_complete_broken : ElementsCompleteBrokenSpec := by
  unfold ElementsCompleteBrokenSpec
  intro V k v d t hbst hlookup
  induction t
  · -- t = E
    simp only [elements]
```]

#output(severity: "error", ```
unsolved goals
case E
V : Type
k : Key
v d : V
hbst : BST E
hlookup : lookup d k E = v
⊢ (k, v) ∈ []
```)
],
  "1부: 같은 바인딩 1": none,
  "elements_complete_spec": ```lean
def ElementsCompleteSpec : Prop :=
  ∀ (V : Type) (k : Key) (v d : V) (t : Tree V),
    bound k t = true →
    lookup d k t = v →
    (k, v) ∈ elements t
```,
  "연습문제 elements_complete": body => exercise(stars: 3, name: "elements_complete", body),
  "elements_complete": ```lean
theorem elements_complete : ElementsCompleteSpec := by
  sorry
```,
  "elements_correct_spec": ```lean
def ElementsCorrectSpec : Prop :=
  ∀ (V : Type) (k : Key) (v d : V) (t : Tree V),
    BST t →
    (k, v) ∈ elements t →
    bound k t = true ∧ lookup d k t = v
```,
  "1부: 같은 바인딩 2": [
`BST`는 `ForallT`를 사용해 왼쪽/오른쪽 서브트리의 모든 노드가 루트보다 작은/큰 키를 가진다는 것을 표현합니다. 모든 노드가 어떤 성질을 만족한다는 것을 표현하는 `ForallT`를, 리스트의 모든 원소가 어떤 성질을 만족한다는 것을 표현하는 `∀ x ∈ l, P x` 꼴의 명제와 연결해야 합니다.
],
  "1부: 같은 바인딩 3": [
코어 라이브러리에는 이런 명제에 관한 유용한 보조정리가 있습니다.
],
  "1부: 같은 바인딩 4": [
```lean
#check List.forall_mem_append
```

#output(severity: "information", ```
List.forall_mem_append.{u_1} {α : Type u_1} {p : α → Prop} {l₁ l₂ : List α} :
  (∀ (x : α), x ∈ l₁ ++ l₂ → p x) ↔ (∀ (x : α), x ∈ l₁ → p x) ∧ ∀ (x : α), x ∈ l₂ → p x
```)
],
  "연습문제 elements_preserves_forall": body => exercise(stars: 2, name: "elements_preserves_forall", body),
  "1부: 같은 바인딩 5": [
`ForallT`에 있는 `P`는 키와 값을 따로따로 받지만 `elements` `t`의 원소는 키와 값의 쌍이라서, `P`를 리스트의 원소에 적용하려면 _언커링_(uncurry)해야 합니다. (언커링에 대한 자세한 내용은 #xlink(<lf-Poly>)[Poly]를 참고하세요.) 아래의 `fun (a, b) => f a b`처럼, Lean에서는 `fun`의 인자 자리에서 바로 패턴 매칭을 할 수 있습니다.
],
  "uncurry": ```lean
def uncurry {α β γ : Type} (f : α → β → γ) : α × β → γ :=
  fun (a, b) => f a b

theorem elements_preserves_forall {V : Type} (P : Key → V → Prop) (t : Tree V)
    (h : ForallT P t) :
    ∀ p ∈ elements t, uncurry P p := by
  sorry
```,
  "연습문제 elements_preserves_relation": body => exercise(stars: 2, name: "elements_preserves_relation", body),
  "1부: 같은 바인딩 6": [
힌트: 귀납법은 필요하지 않습니다. 곧바로 `elements_preserves_forall`을 활용할 방법을 찾아보세요.
],
  "elements_preserves_relation": ```lean
theorem elements_preserves_relation {V : Type} (k k' : Key) (v : V) (t : Tree V)
    (R : Key → Key → Prop)
    (h : ForallT (fun y _ => R y k') t)
    (hin : (k, v) ∈ elements t) :
    R k k' := by
  sorry
```,
  "연습문제 elements_correct": body => exercise(stars: 4, name: "elements_correct", body),
  "elements_correct": ```lean
theorem elements_correct : ElementsCorrectSpec := by
  sorry
```,
  "1부: 같은 바인딩 7": ```lean
-- 실제로 그런지 증명해 봅시다.
```,
  "연습문제 elements_complete_inverse": body => exercise(stars: 2, name: "elements_complete_inverse", level: "advanced", body),
  "elements_complete_inverse": ```lean
theorem elements_complete_inverse {V : Type} (k : Key) (v : V) (t : Tree V)
    (h : BST t) (hb : bound k t = false) :
    (k, v) ∉ elements t := by
  sorry
```,
  "연습문제 elements_correct_inverse": body => exercise(stars: 4, name: "elements_correct_inverse", level: "advanced", body),
  "bound_value": ```lean
theorem bound_value {V : Type} (k : Key) (t : Tree V) (h : bound k t = true) :
    ∃ v, ∀ d, lookup d k t = v := by
  sorry
```,
  "elements_correct_inverse": ```lean
theorem elements_correct_inverse {V : Type} (k : Key) (t : Tree V)
    (h : ∀ v, (k, v) ∉ elements t) :
    bound k t = false := by
  sorry
```,
  // 2부: 정렬됨 (고급)
  "연습문제 sorted_app": body => exercise(stars: 3, name: "sorted_app", level: "advanced", body),
  "sorted_app": ```lean
theorem sorted_app (l₁ l₂ : List Nat) (x : Nat)
    (h₁ : VFA.Sort.Sorted l₁) (h₂ : VFA.Sort.Sorted l₂)
    (hlt : ∀ n ∈ l₁, n < x) (hgt : ∀ n ∈ l₂, n > x) :
    VFA.Sort.Sorted (l₁ ++ x :: l₂) := by
  sorry
```,
  "연습문제 sorted_elements": body => exercise(stars: 4, name: "sorted_elements", level: "advanced", body),
  "list_keys": ```lean
def listKeys {V : Type} (lst : List (Key × V)) : List Key :=
  List.map Prod.fst lst
```,
  "sorted_elements": ```lean
theorem sorted_elements {V : Type} (t : Tree V) (h : BST t) :
    VFA.Sort.Sorted (listKeys (elements t)) := by
  sorry
```,
  // 3부: 중복 없음 (고급, 선택)
  "3부: 중복 없음 (고급, 선택) 1": [
`elements` `t`에 중복된 키 바인딩이 없음을 보이려고 합니다. 트리 `t` 자체에 중복이 있을 수 없으므로, `elements`가 만들어 내는 리스트에도 중복이 없어야 합니다. 코어 라이브러리에는 이미 유용한 명제 `List.Nodup`이 있습니다. `List.Nodup`은 리스트에서 앞뒤로 놓인 어느 두 원소도 서로 같지 않다는 것을 귀납적 명제 `List.Pairwise`로 나타내며, `List.nodup_cons`를 쓰면 리스트의 머리와 꼬리에 대한 조건으로 풀어 쓸 수 있습니다.
],
  "3부: 중복 없음 (고급, 선택) 2": [
```lean
#print List.Nodup

#check List.nodup_cons
```

#output(severity: "information", ```
def List.Nodup.{u} : {α : Type u} → List α → Prop :=
fun {α} => List.Pairwise fun x1 x2 => x1 ≠ x2
```)

#output(severity: "information", ```
List.nodup_cons.{u_1} {α : Type u_1} {a : α} {l : List α} : (a :: l).Nodup ↔ ¬a ∈ l ∧ l.Nodup
```)
],
  "3부: 중복 없음 (고급, 선택) 3": [
`List.Nodup`과 `++`에 관한 정리를 하나 직접 증명해 봅시다. 그 정리를 진술하려면 먼저 두 리스트가 서로소라는 것이 무슨 뜻인지 형식화해야 합니다.
],
  "disjoint": ```lean
def Disjoint {α : Type} (l₁ l₂ : List α) : Prop :=
  ∀ (x : α), x ∈ l₁ → x ∉ l₂
```,
  "연습문제 NoDup_append": body => exercise(stars: 3, name: "nodup_append", level: "advanced", optional: true, body),
  "NoDup_append": ```lean
theorem nodup_append {α : Type} (l₁ l₂ : List α)
    (h₁ : l₁.Nodup) (h₂ : l₂.Nodup) (hd : Disjoint l₁ l₂) :
    (l₁ ++ l₂).Nodup := by
  sorry
```,
  "연습문제 elements_nodup_keys": body => exercise(stars: 4, name: "elements_nodup_keys", level: "advanced", optional: true, body),
  "elements_nodup_keys": ```lean
theorem elements_nodup_keys {V : Type} (t : Tree V) (h : BST t) :
    (listKeys (elements t)).Nodup := by
  sorry
```,
  // 더 빠른 elements 구현
  "fast_elements_tr": ```lean
def fastElementsTr {V : Type} (t : Tree V)
    (acc : List (Key × V)) : List (Key × V) :=
  match t with
  | E => acc
  | T l k v r => fastElementsTr l ((k, v) :: fastElementsTr r acc)

def fastElements {V : Type} (t : Tree V) : List (Key × V) :=
  fastElementsTr t []
```,
  "연습문제 fast_elements_eq_elements": body => exercise(stars: 3, name: "fastElements_eq_elements", body),
  "fast_elements_tr_helper": ```lean
theorem fastElementsTr_helper {V : Type} (t : Tree V) (lst : List (Key × V)) :
    fastElementsTr t lst = elements t ++ lst := by
  sorry

theorem fastElements_eq_elements {V : Type} (t : Tree V) :
    fastElements t = elements t := by
  sorry
```,
  "fast_elements_correct": ```lean
theorem fastElements_correct {V : Type} (k : Key) (v d : V) (t : Tree V)
    (h : BST t) (hin : (k, v) ∈ fastElements t) :
    bound k t = true ∧ lookup d k t = v := by
  rw [fastElements_eq_elements] at hin
  apply elements_correct <;> assumption
```,
  // elements의 대수적 명세
  "elements의 대수적 명세 1": code-role("display")[```lean
elements emptyTree = ...
elements (insert k v t) = ... (elements t) ...
```],
  "elements_empty": ```lean
theorem elements_empty {V : Type} :
    @elements V emptyTree = [] := by
  rfl
```,
  "kvs_insert": ```lean
def kvsInsert {V : Type} (k : Key) (v : V)
    (kvs : List (Key × V)) : List (Key × V) :=
  match kvs with
  | [] => [(k, v)]
  | (k', v') :: kvs' =>
    if k < k' then (k, v) :: kvs
    else if k > k' then (k', v') :: kvsInsert k v kvs'
    else (k, v) :: kvs'
```,
  "연습문제 kvs_insert_split": body => exercise(stars: 3, name: "kvsInsert_split", optional: true, body),
  "kvs_insert_split": ```lean
theorem kvsInsert_split {V : Type} (v v₀ : V) (e₁ e₂ : List (Key × V)) (k k₀ : Key)
    (h₁ : ∀ p ∈ e₁, p.1 < k₀)
    (h₂ : ∀ p ∈ e₂, p.1 > k₀) :
    kvsInsert k v (e₁ ++ (k₀, v₀) :: e₂) =
    if k < k₀ then
      kvsInsert k v e₁ ++ (k₀, v₀) :: e₂
    else if k > k₀ then
      e₁ ++ (k₀, v₀) :: kvsInsert k v e₂
    else
      e₁ ++ (k, v) :: e₂ := by
  sorry
```,
  "연습문제 kvs_insert_elements": body => exercise(stars: 3, name: "kvsInsert_elements", optional: true, body),
  "kvs_insert_elements": ```lean
theorem kvsInsert_elements {V : Type} (t : Tree V) (h : BST t) (k : Key) (v : V) :
    elements (insert k v t) = kvsInsert k v (elements t) := by
  sorry
```,
  // 모델 기반 명세
  "map_of_list": ```lean
def mapOfList {V : Type} (el : List (Key × V)) : PartialMap V :=
  match el with
  | [] => PartialMap.empty
  | (k, v) :: el' => PartialMap.update (mapOfList el') k v

def abs {V : Type} (t : Tree V) : PartialMap V :=
  mapOfList (elements t)
```,
  "find": ```lean
def find {V : Type} (d : V) (k : Key) (m : PartialMap V) : V :=
  match m k with
  | some v => v
  | none => d
```,
  "map_bound": ```lean
def mapBound {V : Type} (k : Key) (m : PartialMap V) : Bool :=
  match m k with
  | some _ => true
  | none => false
```,
  "모델 기반 명세 1": code-role("display")[```lean
concrete        abstract
--------        --------
emptyTree       PartialMap.empty
bound           mapBound
lookup          find
insert          PartialMap.update
```],
  "연습문제 in_fst": body => exercise(stars: 2, name: "in_fst", optional: true, body),
  "in_fst": ```lean
theorem in_fst {α β : Type} (lst : List (α × β)) (x : α) (y : β)
    (h : (x, y) ∈ lst) :
    x ∈ List.map Prod.fst lst := by
  sorry
```,
  "연습문제 in_map_of_list": body => exercise(stars: 2, name: "in_mapOfList", optional: true, body),
  "in_map_of_list": ```lean
theorem in_mapOfList {V : Type} (el : List (Key × V)) (k : Key) (v : V)
    (hnd : (List.map Prod.fst el).Nodup) (hin : (k, v) ∈ el) :
    (mapOfList el) k = some v := by
  sorry
```,
  "연습문제 not_in_map_of_list": body => exercise(stars: 2, name: "not_in_mapOfList", optional: true, body),
  "not_in_map_of_list": ```lean
theorem not_in_mapOfList {V : Type} (el : List (Key × V)) (k : Key)
    (h : k ∉ List.map Prod.fst el) :
    (mapOfList el) k = none := by
  sorry
```,
  "empty_relate": ```lean
theorem empty_relate {V : Type} :
    @abs V emptyTree = PartialMap.empty := by
  rfl
```,
  "연습문제 bound_relate": body => exercise(stars: 3, name: "bound_relate", optional: true, body),
  "bound_relate": ```lean
theorem bound_relate {V : Type} (t : Tree V) (k : Key) (h : BST t) :
    mapBound k (abs t) = bound k t := by
  sorry
```,
  "연습문제 lookup_relate": body => exercise(stars: 3, name: "lookup_relate", optional: true, body),
  "lookup_relate": ```lean
theorem lookup_relate {V : Type} (t : Tree V) (d : V) (k : Key) (h : BST t) :
    find d k (abs t) = lookup d k t := by
  sorry
```,
  "연습문제 insert_relate": body => exercise(stars: 3, name: "insert_relate", optional: true, body),
  "insert_relate": ```lean
theorem insert_relate {V : Type} (t : Tree V) (k : Key) (v : V) (h : BST t) :
    abs (insert k v t) = PartialMap.update (abs t) k v := by
  unfold abs
  rw [kvsInsert_elements t h]
  generalize elements t = l
  clear h t -- l에 관한 것이 아닌 것은 모두 지웁니다
  -- 힌트: l에 대한 귀납법으로 진행하세요.
  sorry
```,
  "모델 기반 명세 2": code-role("display")[```lean
update' k v m = PartialMap.update m k v
```],
  "elements_relate": ```lean
theorem elements_relate {V : Type} (t : Tree V) :
    BST t →
    mapOfList (elements t) = abs t := by
  unfold abs
  intro _
  rfl
```,
  // 또 다른 추상화 관계 (선택, 고급)
  "union": ```lean
def union {α : Type} (m₁ m₂ : PartialMap α) : PartialMap α :=
  fun k =>
    match (m₁ k, m₂ k) with
    | (none, none) => none
    | (none, some v) => some v
    | (some v, none) => some v
    | (some _, some _) => none
```,
  "연습문제 union_collapse": body => exercise(stars: 2, name: "union_collapse", optional: true, body),
  "union_left": ```lean
theorem union_left {α : Type} (m₁ m₂ : PartialMap α) (k : Key)
    (h : m₂ k = none) :
    union m₁ m₂ k = m₁ k := by
  sorry

theorem union_right {α : Type} (m₁ m₂ : PartialMap α) (k : Key)
    (h : m₁ k = none) :
    union m₁ m₂ k = m₂ k := by
  sorry

theorem union_both {α : Type} (m₁ m₂ : PartialMap α) (k : Key) (v₁ v₂ : α)
    (h₁ : m₁ k = some v₁)
    (h₂ : m₂ k = some v₂) :
    union m₁ m₂ k = none := by
  sorry
```,
  "연습문제 union_update": body => exercise(stars: 3, name: "union_update", optional: true, body),
  "union_update_right": ```lean
theorem union_update_right {α : Type} (m₁ m₂ : PartialMap α) (k : Key) (v : α)
    (h : m₁ k = none) :
    PartialMap.update (union m₁ m₂) k v = union m₁ (PartialMap.update m₂ k v) := by
  sorry

theorem union_update_left {α : Type} (m₁ m₂ : PartialMap α) (k : Key) (v : α)
    (h : m₂ k = none) :
    PartialMap.update (union m₁ m₂) k v = union (PartialMap.update m₁ k v) m₂ := by
  sorry
```,
  "map_of_tree": ```lean
def mapOfTree {V : Type} (t : Tree V) : PartialMap V :=
  match t with
  | E => PartialMap.empty
  | T l k v r => PartialMap.update (union (mapOfTree l) (mapOfTree r)) k v
```,
  "연습문제 map_of_tree_prop": body => exercise(stars: 3, name: "mapOfTree_prop", level: "advanced", optional: true, body),
  "map_of_tree_prop": ```lean
theorem mapOfTree_prop {V : Type} (P : Key → V → Prop) (t : Tree V)
    (h : ForallT P t) (k : Key) (v : V) (hkv : (mapOfTree t) k = some v) :
    P k v := by
  sorry
```,
  "Abs'": ```lean
def abs' {V : Type} (t : Tree V) : PartialMap V :=
  mapOfTree t

theorem empty_relate' {V : Type} :
    @abs' V emptyTree = PartialMap.empty := by
  rfl
```,
  "연습문제 bound_relate'": body => exercise(stars: 3, name: "bound_relate'", level: "advanced", optional: true, body),
  "bound_relate'": ```lean
theorem bound_relate' {V : Type} (t : Tree V) (k : Key) (h : BST t) :
    mapBound k (abs' t) = bound k t := by
  sorry
```,
  "연습문제 lookup_relate'": body => exercise(stars: 3, name: "lookup_relate'", level: "advanced", optional: true, body),
  "lookup_relate'": ```lean
theorem lookup_relate' {V : Type} (d : V) (t : Tree V) (k : Key) (h : BST t) :
    find d k (abs' t) = lookup d k t := by
  sorry
```,
  "연습문제 insert_relate'": body => exercise(stars: 4, name: "insert_relate'", level: "advanced", optional: true, body),
  "insert_relate'": ```lean
theorem insert_relate' {V : Type} (k : Key) (v : V) (t : Tree V) (h : BST t) :
    abs' (insert k v t) = PartialMap.update (abs' t) k v := by
  sorry
```,
  "연습문제 map_of_list_app": body => exercise(stars: 3, name: "mapOfList_app", level: "advanced", optional: true, body),
  "map_of_list_app": ```lean
theorem mapOfList_app {V : Type} (el₁ el₂ : List (Key × V))
    (h : Disjoint (List.map Prod.fst el₁) (List.map Prod.fst el₂)) :
    mapOfList (el₁ ++ el₂) = union (mapOfList el₁) (mapOfList el₂) := by
  sorry
```,
  "연습문제 elements_relate'": body => exercise(stars: 4, name: "elements_relate'", level: "advanced", optional: true, body),
  "elements_relate'": ```lean
theorem elements_relate' {V : Type} (t : Tree V) (h : BST t) :
    mapOfList (elements t) = abs' t := by
  sorry
```,
  // 탐색 트리의 효율
  "탐색 트리의 효율 1": [
2\. 우리의 키는 자연수입니다. 자연수가 정의대로 `zero`와 `succ`만으로 표현된다면 비교 한 번에 선형 시간이 걸릴 것입니다. 즉 (j \< k)를 계산하는 데 `k - j`의 값에 비례하는 시간이 걸릴 것입니다. 하지만 Lean의 컴파일된 코드와 커널은 `Nat`을 이진 표현의 임의 정밀도 정수로 처리하므로, 실제로는 비교 한 번이 수의 자릿수에 비례하는 시간에 끝납니다.
],
  "탐색 트리의 효율 2": [
- 해결책: 더 효율적인 비교 연산자를 가진 데이터 타입으로 키를 표현합니다. Lean의 `Nat`은 이미 그런 타입이므로, 이 장에서는 다루기 쉬운 `Nat`을 그대로 썼습니다.
],
  "탐색 트리의 효율 3": [
3\. Lean의 논리에도 실행 시간이라는 개념이 없습니다. 즉 Lean 함수가 "평가하는 데 N 단계가 걸린다"는 것이 무슨 뜻인지 Lean 안에서 말할 수 없습니다. 따라서 이진 탐색 트리가 효율적이라는 것을 증명할 수 없습니다.
],
  "탐색 트리의 효율 4": [
- 해결책 1: 효율적이라는 것은 (Lean에서) 증명하지 말고, 정확하다는 것만 증명합니다. 효율에 관한 사실은 연필과 종이를 들고 예전 방식대로 증명합니다.
- 해결책 2: 트리의 효율과 직접 관련된, 트리의 높이에 관한 몇 가지 사실을 Lean에서 증명합니다. #link(<vfa-Redblack>)[Redblack]에서 이를 살펴볼 것입니다.
- 해결책 3: 프로그램의 실행 시간에 대해 추론하는 최첨단 프레임워크를 적용합니다.
],
  "탐색 트리의 효율 5": [
4\. 우리가 증명한 것은 Lean 함수에 관한 사실입니다. 실제로 실행되는 구현이 우리가 증명한 Lean 함수와 다르다면 어떻게 할까요?
],
  "탐색 트리의 효율 6": [
- 해결책: Lean은 그 자체로 프로그래밍 언어이므로, 증명의 대상이 된 바로 그 Lean 함수를 컴파일해 실행합니다. 실행되는 구현과 우리가 증명한 함수가 따로 있지 않은 것입니다. `#eval`로 값을 계산할 때도 Lean은 정의를 단계별로 펼쳐 가는 대신 컴파일한 코드를 실행합니다. 증명한 프로그램을 효율적으로 실행하는 방법은 #link(<vfa-Extract>)[Extract]에서 살펴볼 것입니다.
],
  "탐색 트리의 효율 7": ```lean
end VFA.SearchTree
```,
  // 이 장보다 나중에 이 판에 들어온 장으로 가는 링크
  "링크 vfa-Redblack": body => link(<vfa-Redblack>, body),
)

#searchtree(..side(ids, parts, tokens: tokens))

// Redblack: 레드-블랙 트리: 이 판의 몫. 본문은 /common/vfa/redblack.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/vfa/redblack.typ": redblack
#show: chapter

#let ids = (
  "Redblack": <vfa-Redblack>,
  "구현": <vfa-Redblack--1>,
  "경우 분석 자동화": <vfa-Redblack--2>,
  "BST 불변식": <vfa-Redblack--3>,
  "검증": <vfa-Redblack--4>,
  "효율": <vfa-Redblack--5>,
  "추출한 코드의 성능": <vfa-Redblack--6>,
  "SearchTree": <vfa-SearchTree>,
  "Extract": <vfa-Extract>,
)

#let tokens = (
  "int": (body: [`Int64`], batchim: false),
  "nat": (body: [`Nat`], batchim: true),
  "color": (body: [`Color`], batchim: false),
  "Black": (body: [`.black`], batchim: true),
  "balance_BST": (body: [`balance_bst`], batchim: false),
)

#let parts = (
  // Redblack
  "Redblack 1": [
이 장은 Rocq 표준 라이브러리 모듈 `MSetRBT`를 바탕으로 합니다. 이 모듈은 `https://coq.inria.fr/distrib/current/stdlib/Coq.MSets.MSetRBT.html`에서 볼 수 있습니다. 그 모듈의 설계 결정은 다음 논문에 설명되어 있습니다.
],
  // 구현
  "구현 1": [
키 타입으로는 #link(<vfa-Extract>)[Extract]에서 쓴 기계어 정수 `Int64`를 사용합니다.
],
  "key": [
```lean
namespace VFA.Redblack

open scoped List
open scoped VFA.Perm
```

```lean
abbrev Key : Type := Int64

inductive Color where
  | red
  | black

inductive Tree (V : Type) : Type where
  | E : Tree V
  | T (c : Color) (l : Tree V) (k : Key) (v : V) (r : Tree V) : Tree V

-- 생성자를 `Tree.E`, `Tree.T` 대신 `E`, `T`로 쓸 수 있게 합니다.
open Tree (E T)

-- `T c l k v r`를 `c.T l k v r`로 출력하지 않게 합니다.
attribute [pp_nodot] Tree.T

def emptyTree {V : Type} : Tree V :=
  E
```
],
  "lookup": ```lean
def lookup {V : Type} (d : V) (x : Key) (t : Tree V) : V :=
  match t with
  | E => d
  | T _ tl k v tr => if x < k then lookup d x tl
                     else if x > k then lookup d x tr
                     else v
```,
  "balance": ```lean
def balance {V : Type} (c : Color) (t₁ : Tree V) (k : Key) (vk : V)
    (t₂ : Tree V) : Tree V :=
  match c with
  | .red => T .red t₁ k vk t₂
  | _ => match t₁ with
    | T .red (T .red a x vx b) y vy c =>
      T .red (T .black a x vx b) y vy (T .black c k vk t₂)
    | T .red a x vx (T .red b y vy c) =>
      T .red (T .black a x vx b) y vy (T .black c k vk t₂)
    | _ => match t₂ with
      | T .red (T .red b y vy c) z vz d =>
        T .red (T .black t₁ k vk b) y vy (T .black c z vz d)
      | T .red b y vy (T .red c z vz d) =>
        T .red (T .black t₁ k vk b) y vy (T .black c z vz d)
      | _ => T .black t₁ k vk t₂

def ins {V : Type} (x : Key) (vx : V) (t : Tree V) : Tree V :=
  match t with
  | E => T .red E x vx E
  | T c a y vy b => if x < y then balance c (ins x vx a) y vy b
                    else if x > y then balance c a y vy (ins x vx b)
                    else T c a x vx b

def makeBlack {V : Type} (t : Tree V) : Tree V :=
  match t with
  | E => E
  | T _ a x vx b => T .black a x vx b

def insert {V : Type} (x : Key) (vx : V) (t : Tree V) : Tree V :=
  makeBlack (ins x vx t)
```,
  "elements_aux": ```lean
def elementsAux {V : Type} (t : Tree V) (acc : List (Key × V)) :
    List (Key × V) :=
  match t with
  | E => acc
  | T _ l k v r => elementsAux l ((k, v) :: elementsAux r acc)

def elements {V : Type} (t : Tree V) : List (Key × V) :=
  elementsAux t []
```,
  // 경우 분석 자동화
  "ins_not_E": [
#code-role("error", expect: "unsolved goals")[```lean
theorem ins_not_E {V : Type} (x : Key) (vx : V) (t : Tree V) :
    ins x vx t ≠ E := by
  cases t with
  | E => unfold ins; nofun
  | T c l k v r =>
    unfold ins
    -- 가장 바깥의 경우인 `x < k`에 대해 경우를 나눠 봅시다. `split`은
    -- 목표에서 첫 번째 `if`를 찾아 그 조건이 참인 경우와 거짓인 경우로
    -- 목표를 나눕니다.
    split
    · unfold balance
      -- 엄청나게 큰 목표입니다! 이 목표의 증명은 색에 대한 매칭으로
      -- 시작합니다. `split`은 `match`로도 경우를 나눕니다.
      split
      · nofun
      · -- 또 매칭입니다. 이번에는 트리에 대한 것입니다.
        split
        · nofun
        · nofun
        · -- 트리에 대한 매칭이 또 나옵니다. 이 패턴은 자동화할 만합니다.
          -- `repeat' split`은 나눌 `if`나 `match`가 없어질 때까지 모든
          -- 하위 목표에 `split`을 되풀이합니다.
          repeat' split
          -- 이제 기저 경우까지 내려왔습니다. `T _ _ _ _ _ ≠ E` 꼴의
          -- 목표는 `nofun`으로 끝낼 수 있습니다.
          all_goals nofun
    -- `x < k`가 아닌 경우가 아직 남았습니다. 이 자동화를 반영하도록 증명을
    -- 다시 시작해 봅시다.
```]

```lean
theorem ins_not_E {V : Type} (x : Key) (vx : V) (t : Tree V) :
    ins x vx t ≠ E := by
  cases t with
  | E => unfold ins; nofun
  | T c l k v r =>
    unfold ins balance
    repeat' (first | split | nofun)
```
],
  // BST 불변식
  "ForallT": ```lean
def ForallT {V : Type} (P : Key → V → Prop) (t : Tree V) : Prop :=
  match t with
  | E => True
  | T _ l k v r => P k v ∧ ForallT P l ∧ ForallT P r

inductive BST {V : Type} : Tree V → Prop where
  | empty : BST E
  | node {c : Color} {l : Tree V} {k : Key} {v : V} {r : Tree V}
      (hl : ForallT (fun k' _ => k' < k) l)
      (hr : ForallT (fun k' _ => k' > k) r)
      (hbl : BST l)
      (hbr : BST r) :
      BST (T c l k v r)

theorem emptyTree_bst {V : Type} : BST (@emptyTree V) := by
  unfold emptyTree
  exact BST.empty
```,
  "insert_BST": [
#code-role("error")[```lean
theorem insert_bst {V : Type} (t : Tree V) (v : V) (k : Key) (h : BST t) :
    BST (insert k v t) := by
  unfold insert
```]

#output(severity: "error", ```
unsolved goals
V : Type
t : Tree V
v : V
k : Key
h : BST t
⊢ BST (makeBlack (ins k v t))
```)
],
  "balance_BST": code-role("error", expect: "unsolved goals")[```lean
theorem balance_bst {V : Type} (c : Color) (l : Tree V) (k : Key) (v : V)
    (r : Tree V)
    (hl : ForallT (fun k' _ => k' < k) l)
    (hr : ForallT (fun k' _ => k' > k) r)
    (hbl : BST l) (hbr : BST r) :
    BST (balance c l k v r) := by
  unfold balance
  repeat' split
  -- 6개 경우가 남았습니다.
  · exact BST.node hl hr hbl hbr
  · -- 이제 트리가 커지고, 증명도 더 복잡해집니다. 먼저 `split`이 만든
    -- 이름 없는 변수들에 이름을 붙입니다.
    rename_i b y vy c' z vz d
    simp only [ForallT] at hl
    obtain ⟨hzk, ⟨hyk, hbk, hck⟩, hdk⟩ := hl
    cases hbl with
    | node hlz hrz hbl' hbd =>
      cases hbl' with
      | node hly hry hbb hbc =>
        apply BST.node
        case hl =>
          simp only [ForallT] at hlz ⊢
          exact hlz
        case hbl => exact BST.node hly hry hbb hbc
        case hbr => exact BST.node hdk hr hbd hbr
        case hr =>
          simp only [ForallT]
          refine ⟨by lia, hrz, ?_⟩
          -- 남은 목표는 `ForallT (fun k' _ => k' > z) r`입니다. 이 목표는
          -- 잠시 미뤄 둡시다.
  -- 4개 경우가 남았습니다. 이대로라면 한참 걸리겠군요...
```],
  "BST 불변식 1": code-role("display")[```lean
ForallT _ (T _ _ _ _ _)
```],
  "BST 불변식 2": code-role("display")[```lean
BST (T _ _ _ _ _)
```],
  "BST 불변식 3": code-role("display")[```lean
ForallT _ (T _ _ _ _ _)
```],
  "BST 불변식 4": [
꼴의 가설이 있으면 `simp only [ForallT] at *`로 펼친 뒤 `cases`로 쪼갤 수 있습니다. 나머지는 모두 `apply BST.node`, `assumption`, `lia`로 끝낼 수 있을 것 같습니다. Lean에는 Rocq의 `match goal`이 없지만, 이런 일에는 `first`가 잘 맞습니다. `first | t₁ | t₂ | …`는 택틱 `t₁`, `t₂`, …를 차례로 시도해서 처음으로 성공한 것을 적용합니다. 이것을 `repeat'`로 감싸면, 적용할 수 있는 택틱이 없어질 때까지 모든 하위 목표에 이 일을 되풀이합니다. 또 `‹BST (T _ _ _ _ _)›`는 그 꼴의 가설을 찾아 줍니다. 이것으로 얼마나 멀리 갈 수 있는지 봅시다\...
],
  "BST 불변식 5": code-role("error", expect: "unsolved goals")[```lean
theorem balance_bst {V : Type} (c : Color) (l : Tree V) (k : Key) (v : V)
    (r : Tree V)
    (hl : ForallT (fun k' _ => k' < k) l)
    (hr : ForallT (fun k' _ => k' > k) r)
    (hbl : BST l) (hbr : BST r) :
    BST (balance c l k v r) := by
  unfold balance
  repeat' (first
    | split
    | cases ‹BST (T _ _ _ _ _)›
    | cases ‹_ ∧ _›
    | apply BST.node
    | simp only [ForallT] at *
    | refine ⟨?_, ?_⟩
    | assumption
    | lia)
```],
  "BST 불변식 6": [
6개 목표가 남았습니다. 더 많이 처리하지 못한 것은 조금 실망스럽습니다. 왜 막혔는지 살펴봅시다.
],
  "BST 불변식 7": code-role("display")[```lean
hr : ForallT (fun k' x => k' > k) r
left✝² : z✝ < k
⊢ ForallT (fun k' x => k' > z✝) r
```],
  "BST 불변식 8": none,
  "ForallT_imp": ```lean
theorem forallT_imp {V : Type} (P Q : Key → V → Prop) (t : Tree V)
    (h : ForallT P t) (hpq : ∀ (k : Key) (v : V), P k v → Q k v) :
    ForallT Q t := by
  induction t with
  | E => trivial
  | T c l k v r ihl ihr =>
    obtain ⟨hkv, hl, hr⟩ := h
    exact ⟨hpq k v hkv, ihl hl, ihr hr⟩

theorem forallT_greater {V : Type} (t : Tree V) (k k₀ : Key)
    (h : ForallT (fun k' _ => k' > k) t) (hk : k > k₀) :
    ForallT (fun k' _ => k' > k₀) t := by
  apply forallT_imp _ _ t h
  intro k' _ hk'
  lia

theorem forallT_less {V : Type} (t : Tree V) (k k₀ : Key)
    (h : ForallT (fun k' _ => k' < k) t) (hk : k < k₀) :
    ForallT (fun k' _ => k' < k₀) t := by
  apply forallT_imp _ _ t h
  intro k' _ hk'
  lia
```,
  "BST 불변식 9": ```lean
theorem balance_bst {V : Type} (c : Color) (l : Tree V) (k : Key) (v : V)
    (r : Tree V)
    (hl : ForallT (fun k' _ => k' < k) l)
    (hr : ForallT (fun k' _ => k' > k) r)
    (hbl : BST l) (hbr : BST r) :
    BST (balance c l k v r) := by
  unfold balance
  repeat' (first
    | split
    | cases ‹BST (T _ _ _ _ _)›
    | cases ‹_ ∧ _›
    | apply BST.node
    | simp only [ForallT] at *
    | refine ⟨?_, ?_⟩
    | assumption
    | lia)
  -- `all_goals t`는 모든 하위 목표에 `t`를 적용합니다. `solve_by_elim`은
  -- 주어진 보조정리와 가설을 되풀이해 적용해서 목표를 끝내 봅니다.
  all_goals solve_by_elim [forallT_greater, forallT_less]
```,
  "연습문제 balanceP": body => exercise(stars: 2, name: "balanceP", body),
  "BST 불변식 10": [
`balance`가 `ForallT` `P`를 보존함을 증명하세요. `repeat'`와 `first`, 또는 `all_goals`, 또는 둘 다를 이용한 증명 자동화를 사용하세요.
],
  "balanceP": ```lean
theorem balanceP {V : Type} (P : Key → V → Prop) (c : Color) (l r : Tree V)
    (k : Key) (v : V) (hl : ForallT P l) (hr : ForallT P r) (hkv : P k v) :
    ForallT P (balance c l k v r) := by
  sorry
```,
  "연습문제 insP": body => exercise(stars: 2, name: "insP", body),
  "insP": ```lean
theorem insP {V : Type} (P : Key → V → Prop) (t : Tree V) (k : Key) (v : V)
    (ht : ForallT P t) (hkv : P k v) :
    ForallT P (ins k v t) := by
  sorry
```,
  "연습문제 ins_BST": body => exercise(stars: 3, name: "ins_bst", body),
  "ins_BST": ```lean
theorem ins_bst {V : Type} (t : Tree V) (k : Key) (v : V) (h : BST t) :
    BST (ins k v t) := by
  sorry
```,
  "연습문제 insert_BST": body => exercise(stars: 2, name: "insert_bst", body),
  "BST 불변식 11": ```lean
theorem insert_bst {V : Type} (t : Tree V) (v : V) (k : Key) (h : BST t) :
    BST (insert k v t) := by
  sorry
```,
  // 검증
  "검증 1": code-role("display")[```lean
lookup d k emptyTree = d
lookup d k (insert k v t) = v
lookup d k' (insert k v t) = lookup d k' t       if k ≠ k'
```],
  "lookup_empty": ```lean
theorem lookup_empty {V : Type} (d : V) (k : Key) :
    lookup d k (@emptyTree V) = d := by
  rfl
```,
  "연습문제 balance_lookup": body => exercise(stars: 4, name: "balance_lookup", body),
  "balance_lookup": ```lean
theorem balance_lookup {V : Type} (d : V) (c : Color) (k k' : Key) (v : V)
    (l r : Tree V) (hbl : BST l) (hbr : BST r)
    (hl : ForallT (fun k' _ => k' < k) l)
    (hr : ForallT (fun k' _ => k' > k) r) :
    lookup d k' (balance c l k v r) =
      if k' < k then lookup d k' l
      else if k' > k then lookup d k' r
      else v := by
  sorry
```,
  "연습문제 lookup_ins_eq": body => exercise(stars: 3, name: "lookup_ins_eq", body),
  "lookup_ins_eq": ```lean
theorem lookup_ins_eq {V : Type} (d : V) (t : Tree V) (k : Key) (v : V)
    (h : BST t) :
    lookup d k (ins k v t) = v := by
  sorry
```,
  "연습문제 lookup_ins_neq": body => exercise(stars: 3, name: "lookup_ins_neq", body),
  "lookup_ins_neq": ```lean
theorem lookup_ins_neq {V : Type} (d : V) (t : Tree V) (k k' : Key) (v : V)
    (h : BST t) (hne : k ≠ k') :
    lookup d k' (ins k v t) = lookup d k' t := by
  sorry
```,
  "연습문제 lookup_insert": body => exercise(stars: 2, name: "lookup_insert", body),
  "lookup_insert_eq": ```lean
theorem lookup_insert_eq {V : Type} (d : V) (t : Tree V) (k : Key) (v : V)
    (h : BST t) :
    lookup d k (insert k v t) = v := by
  sorry

theorem lookup_insert_neq {V : Type} (d : V) (t : Tree V) (k k' : Key) (v : V)
    (h : BST t) (hne : k ≠ k') :
    lookup d k' (insert k v t) = lookup d k' t := by
  sorry
```,
  "검증 2": ```lean
example : ∀ (V : Type), BST (@emptyTree V) := by
  exact @emptyTree_bst

example : ∀ (V : Type) (t : Tree V) (v : V) (k : Key),
    BST t → BST (insert k v t) := by
  exact @insert_bst

example : ∀ (V : Type) (d : V) (k : Key),
    lookup d k (@emptyTree V) = d := by
  exact @lookup_empty

example : ∀ (V : Type) (d : V) (t : Tree V) (k : Key) (v : V),
    BST t → lookup d k (insert k v t) = v := by
  exact @lookup_insert_eq

example : ∀ (V : Type) (d : V) (t : Tree V) (k k' : Key) (v : V),
    BST t →
    k ≠ k' →
    lookup d k' (insert k v t) = lookup d k' t := by
  exact @lookup_insert_neq
```,
  // 효율
  "효율 1": [
Lean에는 실행에 대한 형식적인 시간 비용 모델이 없으므로, 그 로그 실행 시간을 Lean에서 검증할 수는 없습니다. 하지만 트리가 대략 균형 잡혀 있음은 증명할 수 있습니다.
],
  "RB": ```lean
inductive RB {V : Type} : Tree V → Color → Nat → Prop where
  | leaf {c : Color} : RB E c 0
  | red {l r : Tree V} {k : Key} {v : V} {n : Nat}
      (hl : RB l .red n)
      (hr : RB r .red n) :
      RB (T .red l k v r) .black n
  | black {c : Color} {l r : Tree V} {k : Key} {v : V} {n : Nat}
      (hl : RB l .black n)
      (hr : RB r .black n) :
      RB (T .black l k v r) c (n + 1)
```,
  "연습문제 RB_blacken_parent": body => exercise(stars: 1, name: "rb_blacken_parent", body),
  "RB_blacken_parent": ```lean
theorem rb_blacken_parent {V : Type} (t : Tree V) (n : Nat) (h : RB t .red n) :
    RB t .black n := by
  sorry
```,
  "NearlyRB": ```lean
inductive NearlyRB {V : Type} : Tree V → Nat → Prop where
  | red {l r : Tree V} {k : Key} {v : V} {n : Nat}
      (hl : RB l .black n)
      (hr : RB r .black n) :
      NearlyRB (T .red l k v r) n
  | black {l r : Tree V} {k : Key} {v : V} {n : Nat}
      (hl : RB l .black n)
      (hr : RB r .black n) :
      NearlyRB (T .black l k v r) (n + 1)
```,
  "연습문제 ins_RB": body => exercise(stars: 4, name: "ins_rb", body),
  "효율 2": [
증명은 `prove_RB` 택틱만 빼고 이미 완성되어 있습니다. `prove_RB`의 정의에 있는 `sorry`를 여러분이 직접 작성한 증명 자동화로 바꾸세요. 택틱을 여러 개 쓰려면 `(t₁; t₂)`처럼 괄호로 감싸세요. `ins_not_E`와 `balance_lookup`에서와 비슷한 기법을 사용하세요. 즉, `split`, `cases`, `RB.red`와 `NearlyRB.black` 같은 생성자의 적용, 그리고 앞에서 증명한 보조정리를 쓸 기회를 찾아내는 `repeat'` `first`를 작성하세요. 그것으로 끝나지 않는 목표는 `all_goals`로 마무리하는데, 이때는 `grind`가 도움이 될 수 있습니다.
],
  "prove_RB": ```lean
scoped macro "prove_RB" : tactic => `(tactic| sorry)

theorem ins_rb {V : Type} (k : Key) (v : V) (t : Tree V) (n : Nat) :
    (RB t .black n → NearlyRB (ins k v t) n) ∧
      (RB t .red n → RB (ins k v t) .black n) := by
  induction t generalizing n with
  | E =>
    constructor <;> intro h <;> cases h
    · exact NearlyRB.red RB.leaf RB.leaf
    · exact RB.red RB.leaf RB.leaf
  | T c l k' v' r ihl ihr =>
    constructor
    · intro h
      cases h with
      | red hl hr =>
        -- 귀납 가설을 인스턴스화합니다.
        have hl' := (ihl _).2 hl
        have hr' := (ihr _).2 hr
        -- `ins k v l`과 `ins k v r`을 새 변수로 바꿔, 귀납 가설에서
        -- 필요한 사실만 남깁니다.
        simp only [ins]
        generalize ins k v l = a at *
        generalize ins k v r = b at *
        -- 자동화로 마무리합니다.
        prove_RB
      | black hl hr =>
        have hl' := (ihl _).1 hl
        have hr' := (ihr _).1 hr
        simp only [ins]
        generalize ins k v l = a at *
        generalize ins k v r = b at *
        prove_RB
    · intro h
      cases h with
      | black hl hr =>
        have hl' := (ihl _).1 hl
        have hr' := (ihr _).1 hr
        simp only [ins]
        generalize ins k v l = a at *
        generalize ins k v r = b at *
        prove_RB
  -- 여기서 더 채울 것은 없습니다. `prove_RB`를 완성하면 이 증명도
  -- 완성됩니다.
```,
  "ins_red": ```lean
theorem ins_red {V : Type} (t : Tree V) (k : Key) (v : V) (n : Nat)
    (h : RB t .red n) :
    RB (ins k v t) .black n := by
  exact (ins_rb k v t n).2 h
```,
  "연습문제 RB_blacken_root": body => exercise(stars: 1, name: "rb_blacken_root", body),
  "RB_blacken_root": ```lean
theorem rb_blacken_root {V : Type} (t : Tree V) (n : Nat) (h : RB t .black n) :
    ∃ (n' : Nat), RB (makeBlack t) .red n' := by
  sorry
```,
  "연습문제 insert_RB": body => exercise(stars: 1, name: "insert_rb", body),
  "insert_RB": ```lean
theorem insert_rb {V : Type} (t : Tree V) (k : Key) (v : V) (n : Nat)
    (h : RB t .red n) :
    ∃ (n' : Nat), RB (insert k v t) .red n' := by
  sorry
```,
  "연습문제 redblack_bound": body => exercise(stars: 4, name: "redblack_bound", level: "advanced", manual: true, body),
  "height": ```lean
def height {V : Type} (t : Tree V) : Nat :=
  sorry

def minDepth {V : Type} (t : Tree V) : Nat :=
  sorry

theorem redblack_balanced {V : Type} (t : Tree V) (c : Color) (n : Nat)
    (h : RB t c n) :
    height t ≤ 2 * minDepth t + 1 := by
  sorry
```,
  "효율 3": [
== 컴파일한 코드의 성능 <vfa-Redblack--6>
],
  "효율 4": [
#link(<vfa-Extract>)[Extract]의 성능 시험 프로그램을 레드-블랙 트리로 다시 써 봅시다.
],
  "효율 5": ```lean
-- Extract 장의 시험 프로그램을 레드-블랙 트리로 다시 씁니다. 키 배열은
-- 그 장의 `randomKeys`와 `consecutiveKeys`로 만듭니다.
def insertAll (keys : Array Key) : Tree Nat :=
  keys.foldl (fun t k => insert k 1 t) emptyTree

def countFound (keys : Array Key) (t : Tree Nat) : Nat :=
  keys.foldl (fun n k => if lookup 0 k t = 1 then n + 1 else n) 0

def printTest (name : String) (keys : Array Key) : IO Unit := do
  let start ← IO.monoNanosNow
  let t ← IO.lazyPure fun _ => insertAll keys
  let found ← IO.lazyPure fun _ => countFound keys t
  let stop ← IO.monoNanosNow
  let seconds := (stop - start).toFloat / 1e9
  IO.println s!"Insert and lookup {found} {name} integers in {seconds} seconds."

def runTests : IO Unit := do
  printTest "random" (← VFA.Extract.randomKeys 1000000)
  printTest "random" (← VFA.Extract.randomKeys 20000)
  printTest "consecutive" (VFA.Extract.consecutiveKeys 20000)
```,
  "효율 6": [
#link(<vfa-Extract>)[Extract]에서처럼 Lake 프로젝트 안에 `RedblackTest.lean`이라는 파일을 만들고, `import VFA.Redblack` 다음 줄에 `def main : IO Unit := VFA.Redblack.runTests`라고 쓴 다음, 다음 명령으로 실행해 보세요.
],
  "효율 7": ```
$ lake env lean --run RedblackTest.lean
```,
  "효율 8": [
Apple M5 칩을 탑재한 컴퓨터에서는 다음이 출력됩니다.
],
  "효율 9": ```
Insert and lookup 1000000 random integers in 5.277360 seconds.
Insert and lookup 20000 random integers in 0.068807 seconds.
Insert and lookup 20000 consecutive integers in 0.089821 seconds.
```,
  "효율 10": [
`lean --run`은 `main`을 Lean의 인터프리터로 실행합니다. 기계어로 컴파일하면 성능이 훨씬 좋아집니다. #link(<vfa-Extract>)[Extract]에서처럼 `lakefile.toml`에 이 파일을 `lean_exe` 대상으로 등록하고(`[[lean_exe]]` 아래에 `name = "redblack-test"`와 `root = "RedblackTest"`를 씁니다), 빌드한 다음 실행합니다.
],
  "효율 11": ```
$ lake build redblack-test
$ ./.lake/build/bin/redblack-test
```,
  "효율 12": ```
Insert and lookup 1000000 random integers in 0.840127 seconds.
Insert and lookup 20000 random integers in 0.004702 seconds.
Insert and lookup 20000 consecutive integers in 0.003897 seconds.
```,
  "효율 13": [
- 무작위 삽입에서는 레드-블랙 트리가 일반 BST보다 느립니다. 이 측정에서는 인터프리터로 실행할 때 1.4배쯤, 기계어로 컴파일했을 때 2.4배쯤 느렸고, 그 차이는 주로 삽입에서 생깁니다. (Rocq판의 OCaml 측정에서는 둘이 거의 같습니다.)
- 연속된 값을 삽입할 때는 레드-블랙 트리가 일반 BST보다 _훨씬_ 빠릅니다.
- 레드-블랙 트리는 연속 삽입에서도 무작위 삽입에서와 거의 같은 속도를 냅니다.
],
  "효율 14": ```lean
end VFA.Redblack
```,
)

#redblack(..side(ids, parts, tokens: tokens))

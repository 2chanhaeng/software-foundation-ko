// Color: 그래프 색칠: 이 판의 몫. 본문은 /common/vfa/color.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/vfa/color.typ": color-chapter
#show: chapter

#let ids = (
  "Color": <vfa-Color>,
  "준비: 그래프 표현하기": <vfa-Color--1>,
  "집합과 맵에 관한 보조정리": <vfa-Color--2>,
  "equivlistA": <vfa-Color--2-1>,
  "SortA_equivlistA_eqlistA": <vfa-Color--2-2>,
  "S.remove와 S.elements": <vfa-Color--2-3>,
  "(키,값) 쌍의 리스트": <vfa-Color--2-4>,
  "기수": <vfa-Color--2-5>,
  "이제 그래프 색칠 프로그램을 시작합니다": <vfa-Color--3>,
  "종료를 뒷받침하는 몇 가지 증명": <vfa-Color--3-1>,
  "알고리즘의 나머지 부분": <vfa-Color--3-2>,
  "알고리즘의 정확성 증명": <vfa-Color--4>,
  "실제 테스트 사례로 알고리즘 실행해 보기": <vfa-Color--5>,
)

#let tokens = (
  "positive": (body: [`Nat`], batchim: true),
  "S.t": (body: [`TreeSet Nat`], batchim: true),
  "S.empty": (body: [`∅`], batchim: true),
  "A": (body: [`α`], batchim: false),
  "∀ x:A, In x al ↔ In x bl": (body: [`∀ x : α, x ∈ al ↔ x ∈ bl`], batchim: true, rieul: true),
  "In x al": (body: [`x ∈ al`], batchim: true, rieul: true),
  "equivlistA": (body: [`EquivlistA`], batchim: false),
  "eqlistA E.eq al bl": (body: [`EqlistA (· = ·) al bl`], batchim: true, rieul: true),
  "S.remove": (body: [`TreeSet.erase`], batchim: false),
  "S.elements": (body: [`TreeSet.toList`], batchim: false),
  "S.remove i s": (body: [`s.erase i`], batchim: false),
  "S.elements s": (body: [`s.toList`], batchim: false),
  "SortA_equivlistA_eqlistA": (body: [`sortA_equivlistA_eqlistA`], batchim: false),
  "M.eq_key_elt": (body: [`EqKeyElt`], batchim: false),
  "M.lt_key": (body: [`LtKey`], batchim: false),
  "Sremove_cardinal_less": (body: [`sremove_cardinal_less`], batchim: false),
  "coloring_ok": (body: [`ColoringOk`], batchim: false),
  "l: list (positive×A)": (body: [`l : List (Nat × α)`], batchim: false),
  "map fst l": (body: [`l.map Prod.fst`], batchim: false),
)

#let parts = (
  // Color
  // 준비: 그래프 표현하기
  "준비: 그래프 표현하기 1": [
#link(<vfa-Trie>)[Trie] 장에서는 키가 양수인 효율적인 맵(조회 테이블)을 표현하는 방법을 보았습니다. Lean의 코어 라이브러리에는 그런 트라이가 없지만, 그 대신 균형 잡힌 이진 탐색 트리로 구현한 함수형 맵 `Std.TreeMap`이 있으며, 우리는 이것을 그대로 사용하겠습니다. `TreeMap α β`는 _부분 함수_, 즉 타입 `α`의 키를 `Option β`로 대응시키는 함수를 표현합니다. 맵 `m`에서 키 `k`에 대응하는 값은 `m[k]?`로 조회합니다.
],
  "준비: 그래프 표현하기 2": [
키의 효율적인 집합인 `Std.TreeSet`도 사용합니다. 이것은 키에서 `Unit`으로 가는 `TreeMap`으로, `none`은 없음을, `some ()`은 있음을 뜻한다고 생각하면 됩니다. 실제로 `TreeSet α`는 `TreeMap α Unit` 하나를 감싼 구조체로 구현되어 있습니다.
],
  "준비: 그래프 표현하기 3": [
```lean
namespace VFA.Color

open scoped List
open scoped VFA.Perm
```

```lean
-- 효율적인 함수형 집합과 맵
open Std (TreeSet TreeMap)
```
],
  "준비: 그래프 표현하기 4": [
우리 그래프의 노드에는 자연수로 이름을 붙입니다. `TreeSet`과 `TreeMap`은 원소(키)의 타입과, 원소를 비교하는 함수 `cmp`를 매개변수로 받는 집합과 맵입니다. 트리는 이 비교 함수가 정하는 순서대로 원소를 늘어놓습니다. 비교 함수를 생략하면 원소 타입의 `compare`를 쓰는데, `Nat`의 `compare`는 보통의 크기 순서로 비교해서 `Ordering.lt`, `Ordering.eq`, `Ordering.gt` 중 하나를 돌려줍니다.
],
  "준비: 그래프 표현하기 5": [
```lean
#check (compare : Nat → Nat → Ordering)
#eval compare 3 9
```

#output(severity: "information", ```
compare : Nat → Nat → Ordering
```)

#output(severity: "information", ```
Ordering.lt
```)
],
  "준비: 그래프 표현하기 6": [
`Std.TreeSet α cmp`는 "함수형 집합"의 API를 제공합니다. 우리는 자연수의 집합 `TreeSet Nat`을 씁니다. 비교 함수 `cmp`의 기본값이 `compare`라는 것을 아래 출력에서 볼 수 있습니다.
],
  "준비: 그래프 표현하기 7": [
```lean
#check TreeSet
```

#output(severity: "information", ```
Std.TreeSet.{u} (α : Type u) (cmp : α → α → Ordering := by exact compare) : Type u
```)
],
  "준비: 그래프 표현하기 8": [
자연수 위의 함수형 맵도 마찬가지입니다. 우리는 `TreeMap Nat α`를 씁니다.
],
  "준비: 그래프 표현하기 9": [
```lean
#check TreeMap
```

#output(severity: "information", ```
Std.TreeMap.{u, v} (α : Type u) (β : Type v) (cmp : α → α → Ordering := by exact compare) : Type (max u v)
```)
],
  // 집합과 맵에 관한 보조정리
  "집합과 맵에 관한 보조정리 1": [
그래프 색칠 알고리즘에 대해 추론하려면 "유한 맵에서 원소 하나(정의역->치역 바인딩 하나)를 제거하면, 그 결과는 정의역의 원소가 더 적은 새 유한 맵이다" 같은 보조정리를 증명해야 합니다. (당연하죠!) 하지만 이것을 증명하려면 몇 가지 정의와 보조정리를 쌓아 올려야 합니다. `TreeMap`과 `TreeSet`에 관해 이미 증명된 성질들은 Std 라이브러리의 네임스페이스 `Std.TreeMap`과 `Std.TreeSet`에 들어 있으므로, 따로 가져올 것은 없습니다. 예를 들어 다음은 맵과 집합에서 원소 하나를 지운 결과에 관한 정리입니다.
],
  "집합과 맵에 관한 보조정리 2": [
```lean
#check TreeMap.mem_erase
#check TreeSet.mem_erase

#check (Nat.lt : Nat → Nat → Prop)
```

#output(severity: "information", ```
Std.TreeMap.mem_erase.{u, v} {α : Type u} {β : Type v} {cmp : α → α → Ordering} {t : TreeMap α β cmp} [Std.TransCmp cmp]
  {k a : α} : a ∈ t.erase k ↔ cmp k a ≠ Ordering.eq ∧ a ∈ t
```)

#output(severity: "information", ```
Std.TreeSet.mem_erase.{u} {α : Type u} {cmp : α → α → Ordering} {t : TreeSet α cmp} [Std.TransCmp cmp] {k a : α} :
  a ∈ t.erase k ↔ cmp k a ≠ Ordering.eq ∧ a ∈ t
```)

#output(severity: "information", ```
Nat.lt : Nat → Nat → Prop
```)
],
  "집합과 맵에 관한 보조정리 3": [
`Nat.lt`, 즉 `<`는 자연수에 대한 보통의 미만 연산자입니다. `TreeSet Nat`과 `TreeMap Nat α`가 원소를 늘어놓는 순서도 바로 이 순서입니다. 맵과 집합에 관한 몇몇 보조정리를 적용할 때, `<`가 `StrictOrder`(비반사적이고 추이적)이며 동등성에 대한 합동을 보존한다(`@Eq Nat ==> @Eq Nat ==> Iff`에 대해 `Proper`이다)는 사실이 필요합니다. Lean의 코어 라이브러리에는 `StrictOrder`나 `Proper` 같은 개념이 없으므로, Rocq 라이브러리의 정의를 본떠 직접 정의하고 두 사실을 증명합니다.
],
  "lt_strict": ```lean
-- 비반사적이고 추이적인 관계입니다.
structure StrictOrder {α : Type} (R : α → α → Prop) : Prop where
  irrefl : ∀ x, ¬ R x x
  trans : ∀ x y z, R x y → R y z → R x z

-- `R`로 관계된 인자를 받으면 `R'`으로 관계된 결과를 내는 두 함수의 관계입니다.
def Respectful {α β : Type} (R : α → α → Prop) (R' : β → β → Prop)
    (f g : α → β) : Prop :=
  ∀ x y, R x y → R' (f x) (g y)

scoped infixr:55 " ==> " => Respectful

def Proper {α : Type} (R : α → α → Prop) (m : α) : Prop := R m m

theorem lt_strict : StrictOrder (· < · : Nat → Nat → Prop) := by
  constructor
  · intro x; lia
  · intro x y z; lia

theorem lt_proper : Proper (@Eq Nat ==> @Eq Nat ==> Iff) (· < ·) := by
  intro x x' hx y y' hy
  subst hx hy
  exact Iff.rfl
```,
  "집합과 맵에 관한 보조정리 4": [
맵의 정의역은 `some _`로 대응되는 키들의 집합입니다. 정의역을 계산하려면 `TreeMap`에 딸린 연산인 `TreeMap.foldl`을 쓰면 됩니다. `m.foldl f b`는 맵 `m`, 함수 `f`, 초깃값 `b`를 받아 `f (... (f (f b x₁ y₁) x₂ y₂) ...) xn yn`을 계산합니다. 여기서 `(xi, yi)`는 `m`의 개별 원소를 키 순서대로 늘어놓은 것입니다. 즉 각 `i`에 대해 `m[xi]? = some yi`입니다.
],
  "Mdomain": ```lean
def Mdomain {α : Type} (m : TreeMap Nat α) : TreeSet Nat :=
  m.foldl (fun s n _ => s.insert n) ∅
```,
  "example_map": ```lean
def exampleMap : TreeMap Nat (TreeSet Nat) :=
  (((∅ : TreeMap Nat (TreeSet Nat)).insert 2 ∅).insert 9 ∅).insert 3 ∅

example : (Mdomain exampleMap).toList = [2, 3, 9] := by rfl
```,
  "집합과 맵에 관한 보조정리 5": [
=== EquivlistA <vfa-Color--2-1>
],
  "집합과 맵에 관한 보조정리 6": ```lean
inductive InA {α : Type} (eqA : α → α → Prop) (x : α) : List α → Prop where
  | head : ∀ {y l}, eqA x y → InA eqA x (y :: l)
  | tail : ∀ {y l}, InA eqA x l → InA eqA x (y :: l)

def EquivlistA {α : Type} (eqA : α → α → Prop) (l l' : List α) : Prop :=
  ∀ x, InA eqA x l ↔ InA eqA x l'
```,
  "same_mod_10": ```lean
def sameMod10 (i j : Nat) : Prop := i % 10 = j % 10

example : InA sameMod10 27 [3, 17, 2] := by
  right; left; unfold sameMod10; rfl
```,
  "equivlistA_example": [
```lean
example : EquivlistA sameMod10 [3, 17] [7, 3, 27] := by
  intro x
  constructor <;> intro h
  · cases h with
    | head h => right; left; exact h
    | tail h =>
      cases h with
      | head h => left; exact h
      | tail h => cases h
  · cases h with
    | head h => right; left; exact h
    | tail h =>
      cases h with
      | head h => left; exact h
      | tail h =>
        cases h with
        | head h => right; left; exact h
        | tail h => cases h
```

```lean
-- Lean의 코어 라이브러리에는 다음 정의와 정리가 없으므로 여기서 정의하고 증명합니다.
-- 증명은 읽지 않아도 됩니다!

-- `l`의 첫 원소가 있다면 `a`와 그 원소 사이에 `R`이 성립합니다.
inductive HdRel {α : Type} (R : α → α → Prop) (a : α) : List α → Prop where
  | nil : HdRel R a []
  | cons : ∀ {b l}, R a b → HdRel R a (b :: l)

-- 이웃한 두 원소마다 `R`이 성립합니다.
inductive Sorted {α : Type} (R : α → α → Prop) : List α → Prop where
  | nil : Sorted R []
  | cons : ∀ {a l}, Sorted R l → HdRel R a l → Sorted R (a :: l)

-- 같은 자리의 원소끼리 `eqA`로 동치인, 길이가 같은 두 리스트입니다.
inductive EqlistA {α : Type} (eqA : α → α → Prop) : List α → List α → Prop where
  | nil : EqlistA eqA [] []
  | cons : ∀ {x x' l l'}, eqA x x' → EqlistA eqA l l' → EqlistA eqA (x :: l) (x' :: l')

theorem eq_equivalence {α : Type} : Equivalence (@Eq α) :=
  ⟨Eq.refl, Eq.symm, Eq.trans⟩

theorem inA_iff {α : Type} {eqA : α → α → Prop} {x : α} {l : List α} :
    InA eqA x l ↔ ∃ y ∈ l, eqA x y := by
  induction l with
  | nil =>
    constructor
    · intro h; cases h
    · intro ⟨_, hy, _⟩; cases hy
  | cons z l ih =>
    constructor
    · intro h
      cases h with
      | head h => exact ⟨z, by simp, h⟩
      | tail h =>
        obtain ⟨y, hy, hxy⟩ := ih.mp h
        exact ⟨y, by simp [hy], hxy⟩
    · intro ⟨y, hy, hxy⟩
      cases hy with
      | head => exact InA.head hxy
      | tail _ hy => exact InA.tail (ih.mpr ⟨y, hy, hxy⟩)

theorem inA_eq_iff {α : Type} {x : α} {l : List α} : InA (· = ·) x l ↔ x ∈ l := by
  rw [inA_iff]
  constructor
  · intro ⟨y, hy, hxy⟩; subst hxy; exact hy
  · intro h; exact ⟨x, h, rfl⟩

theorem sorted_iff_pairwise {α : Type} {R : α → α → Prop}
    (htrans : ∀ x y z, R x y → R y z → R x z) {l : List α} :
    Sorted R l ↔ List.Pairwise R l := by
  constructor
  · intro h
    induction h with
    | nil => exact List.Pairwise.nil
    | @cons a l _ hhd ih =>
      refine List.Pairwise.cons ?_ ih
      intro b hb
      cases l with
      | nil => cases hb
      | cons c l =>
        cases hhd with
        | cons hac =>
          cases hb with
          | head => exact hac
          | tail _ hb => exact htrans _ _ _ hac ((List.pairwise_cons.mp ih).1 b hb)
  · intro h
    induction h with
    | nil => exact Sorted.nil
    | @cons a l hall _ ih =>
      refine Sorted.cons ih ?_
      cases l with
      | nil => exact HdRel.nil
      | cons b l => exact HdRel.cons (hall b (by simp))

theorem sortA_equivlistA_eqlistA {α : Type} (eqA : α → α → Prop) (heq : Equivalence eqA)
    (ltA : α → α → Prop) (hlt : StrictOrder ltA) (hp : Proper (eqA ==> eqA ==> Iff) ltA)
    (l l' : List α) :
    Sorted ltA l → Sorted ltA l' → EquivlistA eqA l l' → EqlistA eqA l l' := by
  intro hl hl' hequiv
  rw [sorted_iff_pairwise hlt.trans] at hl hl'
  have hcompat : ∀ a a' b b', eqA a a' → eqA b b' → ltA a b → ltA a' b' :=
    fun a a' b b' ha hb h => (hp a a' ha b b' hb).mp h
  induction l generalizing l' with
  | nil =>
    cases l' with
    | nil => exact EqlistA.nil
    | cons y l' =>
      have h := (hequiv y).mpr (InA.head (heq.refl y))
      cases h
  | cons x l ih =>
    cases l' with
    | nil =>
      have h := (hequiv x).mp (InA.head (heq.refl x))
      cases h
    | cons y l' =>
      rw [List.pairwise_cons] at hl hl'
      have hxy : eqA x y := by
        have hx := (hequiv x).mp (InA.head (heq.refl x))
        cases hx with
        | head h => exact h
        | tail hx =>
          obtain ⟨z, hz, hxz⟩ := inA_iff.mp hx
          have hy := (hequiv y).mpr (InA.head (heq.refl y))
          cases hy with
          | head h => exact heq.symm h
          | tail hy =>
            obtain ⟨w, hw, hyw⟩ := inA_iff.mp hy
            have hyx : ltA y x := hcompat y y z x (heq.refl y) (heq.symm hxz) (hl'.1 z hz)
            have hxy : ltA x y := hcompat x x w y (heq.refl x) (heq.symm hyw) (hl.1 w hw)
            exact absurd (hlt.trans _ _ _ hxy hyx) (hlt.irrefl x)
      refine EqlistA.cons hxy (ih l' hl.2 hl'.2 ?_)
      intro a
      constructor
      · intro ha
        cases (hequiv a).mp (InA.tail ha) with
        | head hay =>
          obtain ⟨w, hw, haw⟩ := inA_iff.mp ha
          have hwx : eqA w x := heq.trans (heq.symm haw) (heq.trans hay (heq.symm hxy))
          exact absurd (hcompat x x w x (heq.refl x) hwx (hl.1 w hw)) (hlt.irrefl x)
        | tail h => exact h
      · intro ha
        cases (hequiv a).mpr (InA.tail ha) with
        | head hax =>
          obtain ⟨w, hw, haw⟩ := inA_iff.mp ha
          have hwy : eqA w y := heq.trans (heq.symm haw) (heq.trans hax hxy)
          exact absurd (hcompat y y w y (heq.refl y) hwy (hl'.1 w hw)) (hlt.irrefl y)
        | tail h => exact h

theorem filter_sort {α : Type} (eqA : α → α → Prop) (_heq : Equivalence eqA)
    (ltA : α → α → Prop) (hlt : StrictOrder ltA) (_hp : Proper (eqA ==> eqA ==> Iff) ltA)
    (f : α → Bool) (l : List α) : Sorted ltA l → Sorted ltA (l.filter f) := by
  rw [sorted_iff_pairwise hlt.trans, sorted_iff_pairwise hlt.trans]
  exact List.Pairwise.filter f

theorem filter_inA {α : Type} {eqA : α → α → Prop} (_heq : Equivalence eqA) {f : α → Bool}
    (hf : Proper (eqA ==> Eq) f) (l : List α) (x : α) :
    InA eqA x (l.filter f) ↔ InA eqA x l ∧ f x = true := by
  rw [inA_iff, inA_iff]
  constructor
  · intro ⟨y, hy, hxy⟩
    rw [List.mem_filter] at hy
    exact ⟨⟨y, hy.1, hxy⟩, (hf x y hxy).trans hy.2⟩
  · intro ⟨⟨y, hy, hxy⟩, hfx⟩
    exact ⟨y, List.mem_filter.mpr ⟨hy, (hf x y hxy).symm.trans hfx⟩, hxy⟩

theorem eqlistA_length {α : Type} {eqA : α → α → Prop} {l l' : List α} :
    EqlistA eqA l l' → l.length = l'.length := by
  intro h
  induction h with
  | nil => rfl
  | cons _ _ ih => simp [ih]
```
],
  "집합과 맵에 관한 보조정리 7": [
=== sortA\_equivlistA\_eqlistA <vfa-Color--2-2>
],
  "집합과 맵에 관한 보조정리 8": [
Rocq 라이브러리의 정리 `SortA_equivlistA_eqlistA`가 말하는 것이 바로 이것입니다. Lean의 코어 라이브러리에는 이 정리도, 여기에 쓰이는 정렬된 리스트(`Sorted`)나 리스트의 동치(`EqlistA`) 같은 정의도 없으므로, Rocq 라이브러리를 본떠 다음과 같이 직접 정의하고 증명합니다. 앞으로 쓸 다른 라이브러리 정리 몇 개도 함께 증명해 둡니다. 증명은 읽지 않아도 됩니다.
],
  "집합과 맵에 관한 보조정리 9": [
```lean
#check sortA_equivlistA_eqlistA
```

#output(severity: "information", ```
VFA.Color.sortA_equivlistA_eqlistA {α : Type} (eqA : α → α → Prop) (heq : Equivalence eqA) (ltA : α → α → Prop)
  (hlt : StrictOrder ltA) (hp : Proper (eqA ==> eqA ==> Iff) ltA) (l l' : List α) :
  Sorted ltA l → Sorted ltA l' → EquivlistA eqA l l' → EqlistA eqA l l'
```)
],
  "집합과 맵에 관한 보조정리 10": [
생각하기 쉽도록 `eqA`로 보통의 동등성을 써 봅시다. 우리는 "노드" 타입 `Nat` 위의 집합과 맵을 만들 것이고, 노드의 동치 관계로는 그냥 `=`를 씁니다.
],
  "집합과 맵에 관한 보조정리 11": none,
  "eqlistA_Eeq_eq": ```lean
theorem eqlistA_eq_iff : ∀ al bl : List Nat, EqlistA (· = ·) al bl ↔ al = bl := by
  intro al bl
  constructor <;> intro h
  · induction h with
    | nil => rfl
    | cons hxy _ ih => subst hxy; rw [ih]
  · subst h
    induction al with
    | nil => exact EqlistA.nil
    | cons a al ih => exact EqlistA.cons rfl ih
```,
  "SortE_equivlistE_eqlistE": ```lean
theorem sortE_equivlistE_eqlistE :
    ∀ al bl : List Nat, Sorted (· < ·) al → Sorted (· < ·) bl →
      EquivlistA (· = ·) al bl → EqlistA (· = ·) al bl := by
  apply sortA_equivlistA_eqlistA
  · apply eq_equivalence
  · apply lt_strict
  · apply lt_proper
```,
  "filter_sortE": ```lean
theorem filter_sortE :
    ∀ (f : Nat → Bool) (l : List Nat), Sorted (· < ·) l → Sorted (· < ·) (l.filter f) := by
  apply filter_sort (· = ·)
  · apply eq_equivalence
  · apply lt_strict
  · apply lt_proper
```,
  "집합과 맵에 관한 보조정리 12": [
=== TreeSet.erase와 TreeSet.toList <vfa-Color--2-3>
],
  "집합과 맵에 관한 보조정리 13": [
`TreeSet`은 다음 두 함수를 제공합니다.
],
  "집합과 맵에 관한 보조정리 14": [
```lean
#check TreeSet.erase
#check TreeSet.toList
```

#output(severity: "information", ```
Std.TreeSet.erase.{u} {α : Type u} {cmp : α → α → Ordering} (t : TreeSet α cmp) (a : α) : TreeSet α cmp
```)

#output(severity: "information", ```
Std.TreeSet.toList.{u} {α : Type u} {cmp : α → α → Ordering} (t : TreeSet α cmp) : List α
```)

```lean
-- 집합의 원소 리스트는 정렬되어 있습니다.
-- 이 증명은 읽지 않아도 됩니다!
theorem sorted_toList (s : TreeSet Nat) : Sorted (· < ·) s.toList := by
  rw [sorted_iff_pairwise lt_strict.trans]
  exact TreeSet.ordered_toList.imp Nat.compare_eq_lt.mp
```
],
  "집합과 맵에 관한 보조정리 15": [
물론 `TreeSet Nat`에서는 `α`가 `Nat`입니다. 자연수의 집합이니까요. 그리고 `toList`가 돌려주는 리스트는 늘 정렬되어 있습니다. 위의 `sorted_toList`가 바로 그 사실입니다. (Std 라이브러리는 이 사실을 `TreeSet.ordered_toList`라는 이름으로, `List.Pairwise`를 써서 표현하므로, 우리의 `Sorted`로 옮겨 증명해 두었습니다.)
],
  "Sremove_elements": [
```lean
#check ∀ (i : Nat) (s : TreeSet Nat), i ∈ s →
  (s.erase i).toList = s.toList.filter (fun x => if x = i then false else true)
```

#output(severity: "information", ```
∀ (i : Nat) (s : TreeSet Nat compare),
  i ∈ s → (s.erase i).toList = List.filter (fun x => if x = i then false else true) s.toList : Prop
```)
],
  "연습문제 Sremove_elements": body => exercise(stars: 3, name: "sremove_elements", body),
  "Proper_eq_eq": ```lean
theorem proper_eq_eq (f : Nat → Bool) : Proper (@Eq Nat ==> @Eq Bool) f := by
  unfold Proper Respectful
  sorry

theorem sremove_elements (i : Nat) (s : TreeSet Nat) (h : i ∈ s) :
    (s.erase i).toList = s.toList.filter (fun x => if x = i then false else true) := by
  apply (eqlistA_eq_iff _ _).mp
  apply sortE_equivlistE_eqlistE
  · -- 이것을 증명하려면 `exact?`로 `toList`에 관한 정리를 찾아보세요.
    sorry
  · -- 이것은 `filter_sortE`를 써서 증명하세요.
    sorry
  · intro j
    rw [filter_inA eq_equivalence (proper_eq_eq _)]
    by_cases hji : j = i
    -- 이것을 증명하려면 `TreeSet.mem_erase`, `TreeSet.mem_toList`,
    -- `inA_eq_iff`가 필요합니다.
    · -- j = i
      sorry
    · -- j ≠ i
      sorry
```,
  // (키,값) 쌍의 리스트
  "(키,값) 쌍의 리스트 1": [
자연수에서 타입 `α`로 가는 유한 맵의 원소들(즉 `TreeMap Nat α`의 `toList`)은 `(Nat × α)` 쌍의 리스트입니다. 이런 리스트를 다룰 때는 쌍에 관한 두 관계, 즉 키와 값이 모두 같다는 `EqKeyElt`와 키끼리 비교하는 `LtKey`, 그리고 이 관계들과 맵의 원소 리스트에 관한 몇 가지 사실이 필요합니다. Rocq에서는 FMaps 라이브러리가 제공하는 것들이지만, Lean에서는 아래에서 직접 정의하고 증명합니다.
],
  "(키,값) 쌍의 리스트 2": [
```lean
#check TreeMap.toList
```

#output(severity: "information", ```
Std.TreeMap.toList.{u, v} {α : Type u} {β : Type v} {cmp : α → α → Ordering} (t : TreeMap α β cmp) : List (α × β)
```)

```lean
-- (키,값) 쌍의 두 관계와, 맵의 원소 리스트에 관한 사실들입니다.
-- 증명은 읽지 않아도 됩니다!
def EqKeyElt {α : Type} (p p' : Nat × α) : Prop := p.1 = p'.1 ∧ p.2 = p'.2

def LtKey {α : Type} (p p' : Nat × α) : Prop := p.1 < p'.1

theorem eqKeyElt_equiv {α : Type} : Equivalence (@EqKeyElt α) := by
  constructor
  · intro p; exact ⟨rfl, rfl⟩
  · intro p q ⟨h₁, h₂⟩; exact ⟨h₁.symm, h₂.symm⟩
  · intro p q r ⟨h₁, h₂⟩ ⟨h₃, h₄⟩; exact ⟨h₁.trans h₃, h₂.trans h₄⟩

theorem ltKey_strictOrder {α : Type} : StrictOrder (@LtKey α) := by
  constructor
  · intro p; unfold LtKey; lia
  · intro p q r; unfold LtKey; lia

theorem inA_eqKeyElt_iff {α : Type} {p : Nat × α} {l : List (Nat × α)} :
    InA EqKeyElt p l ↔ p ∈ l := by
  rw [inA_iff]
  constructor
  · intro ⟨q, hq, h₁, h₂⟩
    have : p = q := Prod.ext h₁ h₂
    subst this; exact hq
  · intro h; exact ⟨p, h, rfl, rfl⟩

theorem inA_toList_iff {α : Type} (m : TreeMap Nat α) (k : Nat) (v : α) :
    InA EqKeyElt (k, v) m.toList ↔ m[k]? = some v := by
  rw [inA_eqKeyElt_iff, TreeMap.mem_toList_iff_getElem?_eq_some]

theorem sorted_ltKey_toList {α : Type} (m : TreeMap Nat α) : Sorted LtKey m.toList := by
  rw [sorted_iff_pairwise ltKey_strictOrder.trans]
  exact TreeMap.ordered_keys_toList.imp Nat.compare_eq_lt.mp
```
],
  "연습문제 InA_map_fst_key": body => exercise(stars: 2, name: "inA_map_fst_key", body),
  "InA_map_fst_key": ```lean
theorem inA_map_fst_key {α : Type} (j : Nat) (l : List (Nat × α)) :
    InA (· = ·) j (l.map Prod.fst) ↔ ∃ e, InA EqKeyElt (j, e) l := by
  sorry
```,
  "연습문제 Sorted_lt_key": body => exercise(stars: 3, name: "sorted_lt_key", body),
  "(키,값) 쌍의 리스트 3": [
함수 `LtKey`는 `toList` 리스트의 두 원소, 즉 `Nat × α` 타입의 두 쌍을 비교하는데, 그냥 첫 번째 원소끼리 `<`로 비교합니다. 따라서 (`List (Nat × α)` 타입의) 원소 리스트가 `LtKey`에 대해 `Sorted`일 필요충분조건은 그 리스트의 첫 번째 원소들의 리스트가 `<`에 대해 `Sorted`인 것입니다.
],
  "Sorted_lt_key": ```lean
theorem sorted_lt_key {α : Type} (al : List (Nat × α)) :
    Sorted LtKey al ↔ Sorted (· < ·) (al.map Prod.fst) := by
  sorry
```,
  // 기수
  "연습문제 cardinal_map": body => exercise(stars: 4, name: "cardinal_map", body),
  "cardinal_map": ```lean
theorem cardinal_map {α β : Type} (f : α → β) (g : TreeMap Nat α) :
    (g.map (fun _ v => f v)).size = g.size := by
```,
  "기수 1": ```lean
  sorry

#check TreeMap.length_toList
#check inA_toList_iff
#check sorted_ltKey_toList
#check List.length_map
#check eqlistA_length
#check sortE_equivlistE_eqlistE
#check inA_map_fst_key
#check TreeMap.getElem?_map
#check sorted_lt_key
```,
  "연습문제 Sremove_cardinal_less": body => exercise(stars: 4, name: "sremove_cardinal_less", body),
  "Sremove_cardinal_less": ```lean
theorem sremove_cardinal_less (i : Nat) (s : TreeSet Nat) (h : i ∈ s) :
    (s.erase i).size < s.size := by
  repeat rw [← TreeSet.length_toList]
  have h₀ := sremove_elements _ _ h
  rw [h₀]; clear h₀
  sorry
```,
  "specialize_SortA_equivlistA_eqlistA": ```lean
theorem specialize_sortA_equivlistA_eqlistA {α : Type} :
    ∀ al bl : List (Nat × α),
      Sorted LtKey al →
      Sorted LtKey bl →
      EquivlistA EqKeyElt al bl →
      EqlistA EqKeyElt al bl := by
  intro al bl h₁ h₂ h₃
  apply sortA_equivlistA_eqlistA (ltA := LtKey) <;> try assumption
  · apply eqKeyElt_equiv
  · apply ltKey_strictOrder
  · clear al bl h₁ h₂ h₃
    intro x x' hx y y' hy
    unfold LtKey EqKeyElt at *
    rw [hx.1, hy.1]

theorem proper_eq_key_elt {α : Type} :
    Proper (@EqKeyElt α ==> @EqKeyElt α ==> Iff) (fun x y : Nat × α => x.1 < y.1) := by
  intro x x' hx y y' hy
  obtain ⟨hx, _⟩ := hx
  obtain ⟨hy, _⟩ := hy
  show x.1 < y.1 ↔ x'.1 < y'.1
  rw [hx, hy]
```,
  "연습문제 Mremove_elements": body => exercise(stars: 4, name: "mremove_elements", body),
  "Mremove_elements": ```lean
theorem mremove_elements {α : Type} (i : Nat) (s : TreeMap Nat α) (h : i ∈ s) :
    EqlistA EqKeyElt (s.erase i).toList
      (s.toList.filter (fun x => if x.1 = i then false else true)) := by
  sorry

-- 힌트:
#check specialize_sortA_equivlistA_eqlistA
#check inA_toList_iff
#check sorted_ltKey_toList
#check TreeMap.getElem?_erase
#check eqKeyElt_equiv
#check ltKey_strictOrder
#check proper_eq_key_elt
#check filter_inA
```,
  "연습문제 Mremove_cardinal_less": body => exercise(stars: 3, name: "mremove_cardinal_less", body),
  "Mremove_cardinal_less": ```lean
theorem mremove_cardinal_less {α : Type} (i : Nat) (s : TreeMap Nat α) (h : i ∈ s) :
    (s.erase i).size < s.size := by
```,
  "기수 2": ```lean
  sorry
```,
  "연습문제 two_little_lemmas": body => exercise(stars: 2, name: "two_little_lemmas", body),
  "fold_right_rev_left": ```lean
theorem fold_right_rev_left {α β : Type} (f : α → β → α) (l : List β) (i : α) :
    l.foldl f i = l.reverse.foldr (fun x y => f y x) i := by
  sorry

theorem snot_in_empty (n : Nat) : n ∉ (∅ : TreeSet Nat) := by
  sorry
```,
  "연습문제 Sin_domain": body => exercise(stars: 3, name: "sin_domain", body),
  "Sin_domain": ```lean
theorem sin_domain {α : Type} (n : Nat) (g : TreeMap Nat α) : n ∈ Mdomain g ↔ n ∈ g := by
```,
  "기수 3": [
`Mdomain`의 정의에 쓰인 `TreeMap.foldl`에 대해 추론할 때는 `TreeMap.foldl_eq_foldl_toList`로 `List.foldl`로 바꾼 다음, 누적값을 일반화해서 리스트에 대한 귀납법을 쓰면 됩니다.
],
  "기수 4": ```lean
  sorry
```,
  // 이제 그래프 색칠 프로그램을 시작합니다
  "node": ```lean
abbrev Node : Type := Nat
abbrev NodeSet : Type := TreeSet Node
abbrev NodeMap (α : Type) : Type := TreeMap Node α
abbrev Graph : Type := NodeMap NodeSet

def adj (g : Graph) (i : Node) : NodeSet :=
  match g[i]? with
  | some a => a
  | none => ∅

def Undirected (g : Graph) : Prop :=
  ∀ i j, j ∈ adj g i → i ∈ adj g j

def NoSelfloop (g : Graph) : Prop := ∀ i, i ∉ adj g i

def nodes (g : Graph) : NodeSet := Mdomain g

def subsetNodes (P : Node → NodeSet → Bool) (g : Graph) : NodeSet :=
  g.foldl (fun s n adj => if P n adj then s.insert n else s) ∅
```,
  "low_deg": ```lean
def lowDeg (K : Nat) (_n : Node) (adj : NodeSet) : Bool := decide (adj.size < K)

def removeNode (n : Node) (g : Graph) : Graph :=
  (g.erase n).map (fun _ s => s.erase n)
```,
  // 종료를 뒷받침하는 몇 가지 증명
  "종료를 뒷받침하는 몇 가지 증명 1": [
실제로 `select` 함수를 정의하기 전에, 알고리즘의 종료와 관련된 보조정리 몇 개를 증명해야 합니다.
],
  "연습문제 subset_nodes_sub": body => exercise(stars: 3, name: "subsetNodes_sub", body),
  "subset_nodes_sub": ```lean
theorem subsetNodes_sub (P : Node → NodeSet → Bool) (g : Graph) :
    ∀ x, x ∈ subsetNodes P g → x ∈ nodes g := by
  sorry
```,
  "연습문제 select_terminates": body => exercise(stars: 3, name: "select_terminates", body),
  "select_terminates": ```lean
theorem select_terminates (K : Nat) (g : Graph) (n : Node) :
    (subsetNodes (lowDeg K) g).min? = some n → (removeNode n g).size < g.size := by
  sorry
```,
  // 알고리즘의 나머지 부분
  "select": ```lean
def select (K : Nat) (g : Graph) : List Node :=
  match _h : (subsetNodes (lowDeg K) g).min? with
  | some n => n :: select K (removeNode n g)
  | none => []
termination_by g.size
decreasing_by
  -- 재귀 호출마다 맵의 크기 `g.size`가 줄어든다는 것을 `select_terminates`로 보입니다.
  exact select_terminates K g n _h

abbrev Coloring : Type := TreeMap Node Node

def colorsOf (f : Coloring) (s : NodeSet) : NodeSet :=
  s.foldl (fun s n => match f[n]? with | some c => s.insert c | none => s) ∅

def color1 (palette : NodeSet) (g : Graph) (n : Node) (f : Coloring) : Coloring :=
  match (palette \ colorsOf f (adj g n)).min? with
  | some c => f.insert n c
  | none => f

def color (palette : NodeSet) (g : Graph) : Coloring :=
  (select palette.size g).foldr (color1 palette g) ∅
```,
  // 알고리즘의 정확성 증명
  "coloring_ok": ```lean
def ColoringOk (palette : NodeSet) (g : Graph) (f : Coloring) : Prop :=
  ∀ i j, j ∈ adj g i →
    (∀ ci, f[i]? = some ci → ci ∈ palette) ∧
    (∀ ci cj, f[i]? = some ci → f[j]? = some cj → ci ≠ cj)
```,
  "연습문제 adj_ext": body => exercise(stars: 2, name: "adj_ext", body),
  "adj_ext": ```lean
theorem adj_ext (g : Graph) (i j : Node) (h : i = j) :
    ∀ x, x ∈ adj g i ↔ x ∈ adj g j := by
  sorry
```,
  "연습문제 in_colors_of_1": body => exercise(stars: 3, name: "in_colorsOf_1", body),
  "in_colors_of_1": ```lean
theorem in_colorsOf_1 (i : Node) (s : NodeSet) (f : Coloring) (c : Node) :
    i ∈ s → f[i]? = some c → c ∈ colorsOf f s := by
  sorry
```,
  "연습문제 color_correct": body => exercise(stars: 4, name: "color_correct", body),
  "color_correct": ```lean
theorem color_correct (palette : NodeSet) (g : Graph) :
    NoSelfloop g →
    Undirected g →
    ColoringOk palette g (color palette g) := by
  sorry
```,
  // 실제 테스트 사례로 알고리즘 실행해 보기
  "palette": [
```lean
-- 색은 세 가지만 써 봅시다.
def palette : NodeSet := [1, 2, 3].foldr (fun c s => s.insert c) ∅

def addEdge (e : Node × Node) (g : Graph) : Graph :=
  (g.insert e.2 ((adj g e.2).insert e.1)).insert e.1 ((adj g e.1).insert e.2)

def mkGraph (el : List (Node × Node)) : Graph :=
  el.foldr addEdge ∅

def G : Graph :=
  mkGraph [(5, 6), (6, 2), (5, 2), (1, 5), (1, 2), (2, 4), (1, 4)]

#eval (Mdomain G).toList

#eval! (color palette G).toList
```

#output(severity: "information", ```
[1, 2, 4, 5, 6]
```)

#output(severity: "information", ```
[(1, 1), (2, 3), (4, 2), (5, 2), (6, 1)]
```)
],
  "실제 테스트 사례로 알고리즘 실행해 보기 1": [
이것이 우리 그래프의 색칠입니다. 노드 `1`과 `6`은 색 `1`로, 노드 `4`와 `5`는 색 `2`로, 노드 `2`는 색 `3`으로 칠해졌습니다. 마지막 명령이 `#eval`이 아니라 `#eval!`인 것에 주목하세요. `color`가 쓰는 `select`의 종료 증명은 연습문제 `select_terminates`에 기대고 있습니다. 이 정리가 아직 `sorry`이면 Lean은 `sorry`에 기대는 식을 `#eval`로 실행하기를 거부하는데, `#eval!`은 그래도 실행하라는 명령입니다. 컴파일된 코드는 종료 증명을 쓰지 않으므로 결과는 같습니다.
],
  "실제 테스트 사례로 알고리즘 실행해 보기 2": ```lean
end VFA.Color
```,
)

#color-chapter(..side(ids, parts, tokens: tokens))

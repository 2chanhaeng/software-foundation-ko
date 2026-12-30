// LibSepFmap: 부록 - 유한 맵: 이 판의 몫. 본문은 /common/slf/libsepfmap.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/slf/libsepfmap.typ": libsepfmap
#show: chapter

#let ids = (
  "LibSepFmap": <slf-LibSepFmap>,
  "유한 맵의 표현": <slf-LibSepFmap--1>,
  "무한할 수도 있는 맵을 부분 함수로 표현하기": <slf-LibSepFmap--1-1>,
  "표현": <slf-LibSepFmap--1-1-1>,
  "연산": <slf-LibSepFmap--1-1-2>,
  "성질": <slf-LibSepFmap--1-1-3>,
  "유한 맵을 의존 쌍으로 표현하기": <slf-LibSepFmap--1-2>,
  "표현 (2)": <slf-LibSepFmap--1-2-1>,
  "연산 (2)": <slf-LibSepFmap--1-2-2>,
  "유한 맵에 대한 술어": <slf-LibSepFmap--1-3>,
  "유한 맵 연산의 성질": <slf-LibSepFmap--2>,
  "동등성": <slf-LibSepFmap--2-1>,
  "정의역": <slf-LibSepFmap--2-2>,
  "서로소성과 정의역": <slf-LibSepFmap--2-3>,
  "서로소성": <slf-LibSepFmap--2-4>,
  "합집합": <slf-LibSepFmap--2-5>,
  "호환성": <slf-LibSepFmap--2-6>,
  "읽기": <slf-LibSepFmap--2-7>,
  "갱신": <slf-LibSepFmap--2-8>,
  "제거": <slf-LibSepFmap--2-9>,
  "유한 맵을 위한 택틱": <slf-LibSepFmap--3>,
  "서로소성 결과를 증명하는 택틱 disjoint": <slf-LibSepFmap--3-1>,
  "식을 정규화하는 택틱 rew_map": <slf-LibSepFmap--3-2>,
  "등식을 증명하는 택틱 fmap_eq": <slf-LibSepFmap--3-3>,
  "새 위치의 존재": <slf-LibSepFmap--4>,
  "연속된 위치": <slf-LibSepFmap--4-1>,
  "새 위치의 존재 (2)": <slf-LibSepFmap--4-2>,
  "가장 작은 새 위치의 존재": <slf-LibSepFmap--4-3>,
  "비어 있지 않은 힙의 존재": <slf-LibSepFmap--4-4>,
)

#let tokens = (
  "disjoint": (body: [`Fmap.Disjoint`], batchim: false),
  "agree": (body: [`Fmap.Agree`], batchim: false),
  "disjoint (2)": (body: [`fmap_disjoint`], batchim: false),
  "disjoint (3)": (body: [`fmap_disjoint`], batchim: false),
  "fmap": (body: [`Fmap`], batchim: true),
  "option": (body: [`Option`], batchim: true),
  "rew_map": (body: [`rew_fmap`], batchim: true),
  "eq": (body: [`fmap_eq`], batchim: false),
  "nat": (body: [`Nat`], batchim: true),
)

#let parts = (
  // LibSepFmap
  "LibSepFmap 1": ```lean
namespace SLF.LibSepFmap

open scoped Classical
open scoped SLF.TLC
```,
  // 유한 맵의 표현
  // 무한할 수도 있는 맵을 부분 함수로 표현하기
  // 표현
  "map": ```lean
abbrev Map (A B : Type) : Type :=
  A → Option B
```,
  // 연산
  "map_union": ```lean
def Map.union {A B : Type} (f1 f2 : Map A B) : Map A B :=
  fun (x : A) => match f1 x with
    | some y => some y
    | none => f2 x
```,
  "map_remove": ```lean
noncomputable def Map.remove {A B : Type} (f : Map A B) (k : A) : Map A B :=
  fun (x : A) => if x = k then none else f x
```,
  "map_finite": ```lean
def Map.Finite {A B : Type} (f : Map A B) : Prop :=
  ∃ (L : List A), ∀ (x : A), f x ≠ none → x ∈ L
```,
  "map_disjoint": ```lean
def Map.Disjoint {A B : Type} (f1 f2 : Map A B) : Prop :=
  ∀ (x : A), f1 x = none ∨ f2 x = none
```,
  "map_agree": ```lean
def Map.Agree {A B : Type} (f1 f2 : Map A B) : Prop :=
  ∀ x v1 v2,
  f1 x = some v1 →
  f2 x = some v2 →
  v1 = v2
```,
  "map_indom": ```lean
def Map.Indom {A B : Type} (f1 : Map A B) : A → Prop :=
  fun (x : A) => f1 x ≠ none
```,
  "map_filter": ```lean
noncomputable def Map.filter {A B : Type} (F : A → B → Prop) (f : Map A B) : Map A B :=
  fun (x : A) => match f x with
    | none => none
    | some y => if F x y then some y else none
```,
  "map_map": ```lean
def Map.map {A B1 B2 : Type} (F : A → B1 → B2) (f : Map A B1) : Map A B2 :=
  fun (x : A) => match f x with
    | none => none
    | some y => some (F x y)
```,
  // 성질
  "성질 1": ```lean
section MapOps

variable {A B : Type}
```,
  "map_disjoint_eq": ```lean
theorem map_disjoint_eq (f1 f2 : Map A B) :
    Map.Disjoint f1 f2 = (∀ x, Map.Indom f1 x → Map.Indom f2 x → False) := by
  unfold Map.Disjoint Map.Indom
  apply propext
  refine ⟨fun M x => ?_, fun M x => ?_⟩
  · intro N1 N2
    rcases M x with E | E
    · exact N1 E
    · exact N2 E
  · by_cases E : f1 x = none
    · exact Or.inl E
    · exact Or.inr (Classical.byContradiction (M x E))
```,
  "map_disjoint_sym": ```lean
theorem map_disjoint_sym (f1 f2 : Map A B) :
    Map.Disjoint f1 f2 → Map.Disjoint f2 f1 := by
  intro H z
  rcases H z with E | E
  · exact Or.inr E
  · exact Or.inl E
```,
  "map_union_comm": ```lean
theorem map_union_comm (f1 f2 : Map A B) :
    Map.Disjoint f1 f2 →
    Map.union f1 f2 = Map.union f2 f1 := by
  intro H
  funext x
  unfold Map.union
  rcases H x with E | E <;> rw [E] <;> cases f2 x <;> cases f1 x <;> simp_all
```,
  "map_union_finite": ```lean
theorem map_union_finite (f1 f2 : Map A B) :
    Map.Finite f1 →
    Map.Finite f2 →
    Map.Finite (Map.union f1 f2) := by
  intro ⟨L1, F1⟩ ⟨L2, F2⟩
  refine ⟨L1 ++ L2, fun x M => ?_⟩
  unfold Map.union at M
  rw [List.mem_append]
  cases E : f1 x with
  | some y => exact Or.inl (F1 x (by simp [E]))
  | none => rw [E] at M; exact Or.inr (F2 x M)
```,
  "map_remove_finite": ```lean
theorem map_remove_finite (x : A) (f : Map A B) :
    Map.Finite f →
    Map.Finite (Map.remove f x) := by
  intro ⟨L, F⟩
  refine ⟨L, fun x' M => ?_⟩
  unfold Map.remove at M
  by_cases E : x' = x
  · simp [E] at M
  · simp only [E, ↓reduceIte] at M
    exact F x' M
```,
  "map_filter_finite": ```lean
theorem map_filter_finite (F : A → B → Prop) (f : Map A B) :
    Map.Finite f →
    Map.Finite (Map.filter F f) := by
  intro ⟨L, N⟩
  refine ⟨L, fun x' M => ?_⟩
  unfold Map.filter at M
  cases E : f x' with
  | none => simp [E] at M
  | some y => exact N x' (by simp [E])
```,
  "map_map_finite": ```lean
theorem map_map_finite {C : Type} (F : A → B → C) (f : Map A B) :
    Map.Finite f →
    Map.Finite (Map.map F f) := by
  intro ⟨L, N⟩
  refine ⟨L, fun x' M => ?_⟩
  unfold Map.map at M
  cases E : f x' with
  | none => simp [E] at M
  | some y => exact N x' (by simp [E])

end MapOps
```,
  // 유한 맵을 의존 쌍으로 표현하기
  // 표현 (2)
  "fmap": ```lean
structure Fmap (A B : Type) : Type where
  make ::
  data : Map A B
  finite : Map.Finite data

-- Coq의 `fmap_data :>`처럼, `h : Fmap A B`를 함수 `h.data`로 쓸 수 있게 합니다.
instance {A B : Type} : CoeFun (Fmap A B) (fun _ => Map A B) :=
  ⟨Fmap.data⟩
```,
  // 연산 (2)
  "연산 (2) 1": none,
  "indom": ```lean
-- 아래에서 Coq가 `Fmap.indom`처럼 부르는 이름은 모두 이름공간 `Fmap`에 둡니다.
namespace Fmap

def Indom {A B : Type} (h : Fmap A B) : A → Prop :=
  Map.Indom h.data
```,
  "empty": ```lean
def empty {A B : Type} : Fmap A B :=
  make (fun _ => none) (by exists []; intro _ h; exact absurd rfl h)
```,
  "single": ```lean
noncomputable def single {A B : Type} (x : A) (v : B) : Fmap A B :=
  make (fun x' => if x = x' then some v else none) (by
    exists [x]
    intro x' h
    by_cases E : x = x'
    · subst E; exact List.mem_singleton.2 rfl
    · simp [E] at h)
```,
  "union": ```lean
def union {A B : Type} (h1 h2 : Fmap A B) : Fmap A B :=
  make (Map.union h1.data h2.data) (by
    cases h1; cases h2; apply map_union_finite <;> assumption)

end Fmap

scoped infixr:65 " \\+ " => Fmap.union

namespace Fmap
```,
  "update": ```lean
noncomputable def update {A B : Type} (h : Fmap A B) (x : A) (v : B) : Fmap A B :=
  union (single x v) h
  -- 참고: 합집합 연산은 첫 번째 인자에서 먼저 읽습니다.
```,
  "read": ```lean
def read {A B : Type} [Inhabited B] (h : Fmap A B) (x : A) : B :=
  match h.data x with
  | some y => y
  | none => default
```,
  "remove": ```lean
noncomputable def remove {A B : Type} (h : Fmap A B) (x : A) : Fmap A B :=
  make (Map.remove h.data x) (by cases h; apply map_remove_finite; assumption)
```,
  "filter": ```lean
noncomputable def filter {A B : Type} (F : A → B → Prop) (h : Fmap A B) : Fmap A B :=
  make (Map.filter F h.data) (by cases h; apply map_filter_finite; assumption)
```,
  "map_": ```lean
def map_ {A B1 B2 : Type} (F : A → B1 → B2) (h : Fmap A B1) : Fmap A B2 :=
  make (Map.map F h.data) (by cases h; apply map_map_finite; assumption)
```,
  "Inhab_fmap": ```lean
instance inhabFmap {A B : Type} : Inhabited (Fmap A B) :=
  ⟨@empty A B⟩
```,
  // 유한 맵에 대한 술어
  "agree": ```lean
def Agree {A B : Type} (h1 h2 : Fmap A B) : Prop :=
  Map.Agree h1.data h2.data
```,
  "disjoint": ```lean
def Disjoint {A B : Type} (h1 h2 : Fmap A B) : Prop :=
  Map.Disjoint h1.data h2.data
```,
  "disjoint_3": ```lean
def Disjoint3 {A B : Type} (h1 h2 h3 : Fmap A B) : Prop :=
     Disjoint h1 h2
  ∧ Disjoint h2 h3
  ∧ Disjoint h1 h3
```,
  "유한 맵에 대한 술어 1": ```lean
end Fmap

namespace NotationForFmapDisjoint

scoped syntax:60 "\\# " term:max ppSpace term:max : term

scoped syntax:60 "\\# " term:max ppSpace term:max ppSpace term:max : term

macro_rules
  | `(\# $h1 $h2) => `(Fmap.Disjoint $h1 $h2)
  | `(\# $h1 $h2 $h3) => `(Fmap.Disjoint3 $h1 $h2 $h3)

-- 목표를 보여 줄 때도 `\#` 표기법으로 출력합니다.
@[scoped app_unexpander Fmap.Disjoint]
def unexpandDisjoint : Lean.PrettyPrinter.Unexpander
  | `($_ $h1 $h2) => `(\# $h1 $h2)
  | _ => throw ()

@[scoped app_unexpander Fmap.Disjoint3]
def unexpandDisjoint3 : Lean.PrettyPrinter.Unexpander
  | `($_ $h1 $h2 $h3) => `(\# $h1 $h2 $h3)
  | _ => throw ()

end NotationForFmapDisjoint

open NotationForFmapDisjoint
```,
  // 유한 맵 연산의 성질
  "유한 맵 연산의 성질 1": ```lean
namespace Fmap

section FmapProp

variable {A B : Type}
```,
  // 동등성
  "make_eq": ```lean
theorem make_eq (f1 f2 : Map A B) (F1 : Map.Finite f1) (F2 : Map.Finite f2) :
    (∀ x, f1 x = f2 x) →
    make f1 F1 = make f2 F2 := by
  intro H
  have : f1 = f2 := funext H
  subst this
  rfl -- 참고: 증명 무관성이 쓰입니다

theorem eq_inv_fmap_data_eq (h1 h2 : Fmap A B) :
    h1 = h2 →
    ∀ x, h1.data x = h2.data x := by
  intro E x
  rw [E]

theorem fmap_extens (h1 h2 : Fmap A B) :
    (∀ x, h1.data x = h2.data x) →
    h1 = h2 := by
  cases h1; cases h2
  intro M
  exact make_eq _ _ _ _ M
```,
  // 정의역
  "indom_single_eq": ```lean
theorem indom_single_eq (x y : A) (v : B) :
    Indom (single x v) y = (x = y) := by
  unfold single Indom Map.Indom
  apply propext
  by_cases E : x = y <;> simp [E]

theorem indom_single (x : A) (v : B) :
    Indom (single x v) x := by
  rw [indom_single_eq]

theorem indom_union_eq (h1 h2 : Fmap A B) (x : A) :
    Indom (union h1 h2) x = (Indom h1 x ∨ Indom h2 x) := by
  simp only [Indom, union, Map.Indom, Map.union]
  apply propext
  cases h1.data x <;> cases h2.data x <;> simp

theorem indom_union_l (h1 h2 : Fmap A B) (x : A) :
    Indom h1 x →
    Indom (union h1 h2) x := by
  intro M
  rw [indom_union_eq]
  exact Or.inl M

theorem indom_union_r (h1 h2 : Fmap A B) (x : A) :
    Indom h2 x →
    Indom (union h1 h2) x := by
  intro M
  rw [indom_union_eq]
  exact Or.inr M

theorem indom_update_eq (h : Fmap A B) (x : A) (v : B) (y : A) :
    Indom (update h x v) y = (x = y ∨ Indom h y) := by
  unfold update
  rw [indom_union_eq, indom_single_eq]

theorem indom_remove_eq (h : Fmap A B) (x y : A) :
    Indom (remove h x) y = (x ≠ y ∧ Indom h y) := by
  unfold Indom remove Map.Indom Map.remove
  apply propext
  by_cases E : y = x
  · subst E; simp
  · simp [E, Ne.symm E]
```,
  // 서로소성과 정의역
  "disjoint_eq": ```lean
theorem disjoint_eq (h1 h2 : Fmap A B) :
    Disjoint h1 h2 = (∀ x, Indom h1 x → Indom h2 x → False) := by
  cases h1; cases h2
  apply map_disjoint_eq

theorem disjoint_eq' (h1 h2 : Fmap A B) :
    Disjoint h1 h2 = (∀ x, Indom h1 x → Indom h2 x → False) := by
  apply propext
  refine ⟨fun D x M1 M2 => ?_, fun E x => ?_⟩
  · rcases D x with N | N
    · exact M1 N
    · exact M2 N
  · have E := E x
    unfold Indom Map.Indom at E
    by_cases N : h1.data x = none
    · exact Or.inl N
    · exact Or.inr (Classical.byContradiction (E N))

theorem disjoint_of_not_indom_both (h1 h2 : Fmap A B) :
    (∀ x, Indom h1 x → Indom h2 x → False) →
    Disjoint h1 h2 := by
  intro M
  rw [disjoint_eq]
  exact M

theorem disjoint_inv_not_indom_both (h1 h2 : Fmap A B) (x : A) :
    Disjoint h1 h2 →
    Indom h1 x →
    Indom h2 x →
    False := by
  rw [disjoint_eq]
  intro D
  exact D x

theorem disjoint_single_of_not_indom (h : Fmap A B) (x : A) (v : B) :
    ¬ Indom h x →
    Disjoint (single x v) h := by
  intro N
  unfold Disjoint Map.Disjoint
  unfold single Indom Map.Indom at *
  simp only [Classical.not_not] at N
  intro l'
  by_cases E : x = l'
  · subst E; exact Or.inr N
  · simp [E]
```,
  // 서로소성
  "disjoint_sym": ```lean
theorem disjoint_sym (h1 h2 : Fmap A B) :
    \# h1 h2 →
    \# h2 h1 := by
  cases h1; cases h2
  apply map_disjoint_sym

theorem disjoint_comm (h1 h2 : Fmap A B) :
    \# h1 h2 = \# h2 h1 := by
  apply propext
  exact ⟨disjoint_sym h1 h2, disjoint_sym h2 h1⟩

theorem disjoint_empty_l (h : Fmap A B) :
    \# empty h := by
  intro x
  exact Or.inl rfl

theorem disjoint_empty_r (h : Fmap A B) :
    \# h empty := by
  intro x
  exact Or.inr rfl

-- Lean에는 `auto`가 쓰는 힌트 데이터베이스가 없으므로 Coq의
-- `Hint Immediate`/`Hint Resolve`에 해당하는 것은 아래 택틱 `fmap_disjoint`가
-- 시도하는 보조정리 목록입니다.

theorem disjoint_union_eq_r (h1 h2 h3 : Fmap A B) :
    \# h1 (h2 \+ h3) =
    (\# h1 h2 ∧ \# h1 h3) := by
  unfold Disjoint union Map.Disjoint Map.union
  apply propext
  refine ⟨fun M => ⟨fun x => ?_, fun x => ?_⟩, fun ⟨M1, M2⟩ x => ?_⟩
  · rcases M x with E | E
    · exact Or.inl E
    · cases E2 : h2.data x with
      | none => exact Or.inr rfl
      | some y => simp [E2] at E
  · rcases M x with E | E
    · exact Or.inl E
    · cases E2 : h2.data x with
      | none => simp only [E2] at E; exact Or.inr E
      | some y => simp [E2] at E
  · rcases M1 x with E | E
    · exact Or.inl E
    · simp only [E]
      exact M2 x

theorem disjoint_union_eq_l (h1 h2 h3 : Fmap A B) :
    \# (h2 \+ h3) h1 =
    (\# h1 h2 ∧ \# h1 h3) := by
  rw [disjoint_comm]
  apply disjoint_union_eq_r

theorem disjoint_single_single (x1 x2 : A) (v1 v2 : B) :
    x1 ≠ x2 →
    \# (single x1 v1) (single x2 v2) := by
  intro N x
  simp only [single]
  by_cases E1 : x1 = x
  · subst E1; simp [Ne.symm N]
  · simp [E1]

theorem disjoint_single_single_same_inv (x : A) (v1 v2 : B) :
    \# (single x v1) (single x v2) →
    False := by
  intro D
  rcases D x with E | E <;> simp [single] at E

theorem disjoint_3_unfold (h1 h2 h3 : Fmap A B) :
    \# h1 h2 h3 = (\# h1 h2 ∧ \# h2 h3 ∧ \# h1 h3) := by
  rfl

theorem disjoint_single_set (h : Fmap A B) (l : A) (v1 v2 : B) :
    \# (single l v1) h →
    \# (single l v2) h := by
  intro M l'
  rcases M l' with E | E
  · simp only [single] at E ⊢
    by_cases E' : l = l'
    · simp [E'] at E
    · exact Or.inl (by simp [E'])
  · exact Or.inr E

theorem disjoint_update_l (h1 h2 : Fmap A B) (x : A) (v : B) :
    Disjoint h1 h2 →
    Indom h1 x →
    Disjoint (update h1 x v) h2 := by
  intro HD Hx
  rw [disjoint_eq] at *
  intro y Hy1 Hy2
  rw [indom_update_eq] at Hy1
  rcases Hy1 with E | Hy1
  · subst E; exact HD x Hx Hy2
  · exact HD y Hy1 Hy2

theorem disjoint_update_not_r (h1 h2 : Fmap A B) (x : A) (v : B) :
    Disjoint h1 h2 →
    ¬ Indom h2 x →
    Disjoint (update h1 x v) h2 := by
  intro HD Hx
  rw [disjoint_eq] at *
  intro y Hy1 Hy2
  rw [indom_update_eq] at Hy1
  rcases Hy1 with E | Hy1
  · subst E; exact Hx Hy2
  · exact HD y Hy1 Hy2

theorem disjoint_remove_l (h1 h2 : Fmap A B) (x : A) :
    Disjoint h1 h2 →
    Disjoint (remove h1 x) h2 := by
  intro M
  rw [disjoint_eq] at *
  intro y Hy1 Hy2
  rw [indom_remove_eq] at Hy1
  exact M y Hy1.2 Hy2
```,
  // 합집합
  "union_self": ```lean
theorem union_self (h : Fmap A B) :
    h \+ h = h := by
  cases h with
  | make f F =>
    apply make_eq
    intro x
    simp only [Map.union]
    cases f x <;> rfl

theorem union_empty_l (h : Fmap A B) :
    empty \+ h = h := by
  cases h with
  | make f F =>
    unfold union Map.union empty
    apply make_eq
    intro x
    rfl

theorem union_empty_r (h : Fmap A B) :
    h \+ empty = h := by
  cases h with
  | make f F =>
    apply make_eq
    intro x
    simp only [empty, Map.union]
    cases f x <;> rfl

theorem union_eq_empty_inv_l (h1 h2 : Fmap A B) :
    h1 \+ h2 = empty →
    h1 = empty := by
  cases h1 with
  | make f1 F1 =>
    cases h2 with
    | make f2 F2 =>
      intro M
      injection M with M
      apply make_eq
      intro l
      have E := congrFun M l
      unfold Map.union at E
      cases E1 : f1 l with
      | none => rfl
      | some y => simp [E1] at E

theorem union_eq_empty_inv_r (h1 h2 : Fmap A B) :
    h1 \+ h2 = empty →
    h2 = empty := by
  cases h1 with
  | make f1 F1 =>
    cases h2 with
    | make f2 F2 =>
      intro M
      injection M with M
      apply make_eq
      intro l
      have E := congrFun M l
      unfold Map.union at E
      cases E1 : f1 l with
      | none => simpa [E1] using E
      | some y => simp [E1] at E

theorem union_comm_of_disjoint (h1 h2 : Fmap A B) :
    \# h1 h2 →
    h1 \+ h2 = h2 \+ h1 := by
  cases h1 with
  | make f1 F1 =>
    cases h2 with
    | make f2 F2 =>
      intro H
      apply make_eq
      intro x
      rw [map_union_comm _ _ H]

theorem union_comm_of_agree (h1 h2 : Fmap A B) :
    Agree h1 h2 →
    h1 \+ h2 = h2 \+ h1 := by
  cases h1 with
  | make f1 F1 =>
    cases h2 with
    | make f2 F2 =>
      intro H
      apply make_eq
      intro l
      simp only [Map.union]
      cases E1 : f1 l <;> cases E2 : f2 l
      · rfl
      · rfl
      · rfl
      · rw [H l _ _ E1 E2]

theorem union_assoc (h1 h2 h3 : Fmap A B) :
    (h1 \+ h2) \+ h3 = h1 \+ (h2 \+ h3) := by
  cases h1 with
  | make f1 F1 =>
    apply make_eq
    intro x
    simp only [union, Map.union]
    cases f1 x <;> rfl

theorem union_eq_inv_of_disjoint (h2 h1 h1' : Fmap A B) :
    \# h1 h2 →
    \# h1' h2 →
    h1 \+ h2 = h1' \+ h2 →
    h1 = h1' := by
  cases h1 with
  | make f1 F1 =>
    cases h1' with
    | make f1' F1' =>
      intro D D' E
      apply make_eq
      intro x
      have D := D x
      have D' := D' x
      have E' := eq_inv_fmap_data_eq _ _ E x
      simp only [union, Map.union] at E' D D'
      cases E1 : f1 x <;> cases E1' : f1' x <;> simp only [E1, E1'] at E' D D' ⊢
      · rcases D' with D' | D'
        · contradiction
        · rw [D'] at E'; contradiction
      · rcases D with D | D
        · contradiction
        · rw [D] at E'; contradiction
      · exact E'
```,
  // 호환성
  "agree_refl": ```lean
theorem agree_refl (h : Fmap A B) :
    Agree h h := by
  intro x v1 v2 M1 M2
  rw [M1] at M2
  injection M2

theorem agree_sym (f1 f2 : Fmap A B) :
    Agree f1 f2 →
    Agree f2 f1 := by
  intro M l v1 v2 E1 E2
  exact (M l v2 v1 E2 E1).symm

theorem agree_of_disjoint (h1 h2 : Fmap A B) :
    Disjoint h1 h2 →
    Agree h1 h2 := by
  intro HD l v1 v2 M1 M2
  rcases HD l with E | E
  · rw [M1] at E; contradiction
  · rw [M2] at E; contradiction

theorem agree_empty_l (h : Fmap A B) :
    Agree empty h := by
  intro l v1 v2 E1 E2
  contradiction

theorem agree_empty_r (h : Fmap A B) :
    Agree h empty := by
  exact agree_sym _ _ (agree_empty_l h)

theorem agree_union_l (f1 f2 f3 : Fmap A B) :
    Agree f1 f3 →
    Agree f2 f3 →
    Agree (f1 \+ f2) f3 := by
  intro M1 M2 l v1 v2 E1 E2
  simp only [union, Map.union] at E1
  cases E : f1.data l with
  | some y =>
    simp only [E] at E1
    injection E1 with E1
    subst E1
    exact M1 l y v2 E E2
  | none =>
    simp only [E] at E1
    exact M2 l v1 v2 E1 E2

theorem agree_union_r (f1 f2 f3 : Fmap A B) :
    Agree f1 f2 →
    Agree f1 f3 →
    Agree f1 (f2 \+ f3) := by
  intro M1 M2
  exact agree_sym _ _ (agree_union_l _ _ _ (agree_sym _ _ M1) (agree_sym _ _ M2))

theorem agree_union_lr (f1 g1 f2 g2 : Fmap A B) :
    Agree g1 g2 →
    \# f1 f2 (g1 \+ g2) →
    Agree (f1 \+ g1) (f2 \+ g2) := by
  intro M1 ⟨M2a, M2b, M2c⟩
  rw [disjoint_union_eq_r] at *
  apply agree_union_l <;> apply agree_union_r
  · exact agree_of_disjoint _ _ M2a
  · exact agree_of_disjoint _ _ M2c.2
  · exact agree_sym _ _ (agree_of_disjoint _ _ M2b.1)
  · exact M1

theorem agree_union_ll_inv (f1 f2 f3 : Fmap A B) :
    Agree (f1 \+ f2) f3 →
    Agree f1 f3 := by
  intro M l v1 v2 E1 E2
  have M := M l
  simp only [union, Map.union] at M
  rw [E1] at M
  exact M v1 v2 rfl E2

theorem agree_union_rl_inv (f1 f2 f3 : Fmap A B) :
    Agree f1 (f2 \+ f3) →
    Agree f1 f2 := by
  intro M
  exact agree_sym _ _ (agree_union_ll_inv _ _ _ (agree_sym _ _ M))

theorem agree_union_lr_inv_agree_agree (f1 f2 f3 : Fmap A B) :
    Agree (f1 \+ f2) f3 →
    Agree f1 f2 →
    Agree f2 f3 := by
  intro M D
  rw [union_comm_of_agree f1 f2 D] at M
  exact agree_union_ll_inv _ _ _ M

theorem agree_union_rr_inv_agree (f1 f2 f3 : Fmap A B) :
    Agree f1 (f2 \+ f3) →
    Agree f2 f3 →
    Agree f1 f3 := by
  intro M D
  exact agree_sym _ _
    (agree_union_lr_inv_agree_agree _ _ _ (agree_sym _ _ M) D)

theorem agree_union_l_inv (f1 f2 f3 : Fmap A B) :
    Agree (f1 \+ f2) f3 →
    Agree f1 f2 →
       Agree f1 f3
    ∧ Agree f2 f3 := by
  intro M1 M2
  exact ⟨agree_union_ll_inv _ _ _ M1, agree_union_lr_inv_agree_agree _ _ _ M1 M2⟩

theorem agree_union_r_inv (f1 f2 f3 : Fmap A B) :
    Agree f1 (f2 \+ f3) →
    Agree f2 f3 →
       Agree f1 f2
    ∧ Agree f1 f3 := by
  intro M1 M2
  have ⟨N1, N2⟩ := agree_union_l_inv f2 f3 f1 (agree_sym _ _ M1) M2
  exact ⟨agree_sym _ _ N1, agree_sym _ _ N2⟩
```,
  // 읽기
  "read_single": ```lean
theorem read_single [Inhabited B] (x : A) (v : B) :
    read (single x v) x = v := by
  simp [read, single]

theorem read_union_l [Inhabited B] (h1 h2 : Fmap A B) (x : A) :
    Indom h1 x →
    read (union h1 h2) x = read h1 x := by
  intro M
  simp only [read, union, Map.union]
  cases E : h1.data x with
  | some y => rfl
  | none => exact absurd E M

theorem read_union_r [Inhabited B] (h1 h2 : Fmap A B) (x : A) :
    ¬ Indom h1 x →
    read (union h1 h2) x = read h2 x := by
  intro H
  simp only [read, union, Map.union]
  cases E : h1.data x with
  | some v => exact absurd (by simp [Indom, Map.Indom, E]) H
  | none => rfl
```,
  // 갱신
  "update_eq_union_single": ```lean
theorem update_eq_union_single (h : Fmap A B) (x : A) (v : B) :
    update h x v = union (single x v) h := by
  rfl

theorem update_empty (x : A) (v : B) :
    update empty x v = single x v := by
  rw [update_eq_union_single]
  rw [union_empty_r]

theorem update_single (x : A) (v w : B) :
    update (single x v) x w = single x w := by
  rw [update_eq_union_single]
  apply make_eq
  intro y
  unfold Map.union single
  by_cases E : x = y <;> simp [E]

theorem update_union_l (h1 h2 : Fmap A B) (x : A) (v : B) :
    Indom h1 x →
    update (union h1 h2) x v = union (update h1 x v) h2 := by
  intro _
  rw [update_eq_union_single, update_eq_union_single]
  apply make_eq
  intro y
  unfold Map.union union Map.union
  by_cases E : x = y <;> simp [single, E]

theorem update_union_r (h1 h2 : Fmap A B) (x : A) (v : B) :
    ¬ Indom h1 x →
    update (union h1 h2) x v = union h1 (update h2 x v) := by
  intro M
  rw [update_eq_union_single, update_eq_union_single]
  apply make_eq
  intro y
  unfold Map.union union Map.union
  by_cases E : x = y
  · subst E
    cases E' : h1.data x with
    | none => simp [single]
    | some w => exact absurd (by simp [Indom, Map.Indom, E']) M
  · simp [single, E]

theorem update_union_not_r (h1 h2 : Fmap A B) (x : A) (v : B) :
    ¬ Indom h2 x →
    update (union h1 h2) x v = union (update h1 x v) h2 := by
  intro _
  rw [update_eq_union_single, update_eq_union_single]
  apply make_eq
  intro y
  unfold Map.union union Map.union
  by_cases E : x = y <;> simp [single, E]

theorem update_union_not_l (h1 h2 : Fmap A B) (x : A) (v : B) :
    ¬ Indom h1 x →
    update (union h1 h2) x v = union h1 (update h2 x v) := by
  intro M
  rw [update_eq_union_single, update_eq_union_single]
  apply make_eq
  intro y
  unfold Map.union union Map.union
  by_cases E : x = y
  · subst E
    cases E' : h1.data x with
    | none => simp [single]
    | some w => exact absurd (by simp [Indom, Map.Indom, E']) M
  · simp [single, E]
```,
  // 제거
  "remove_single": ```lean
theorem remove_single (x : A) (v : B) :
    remove (single x v) x = empty := by
  apply fmap_extens
  intro y
  unfold remove Map.remove single empty
  by_cases E : y = x
  · simp [E]
  · simp [E, Ne.symm E]

theorem remove_disjoint_union_l (h1 h2 : Fmap A B) (x : A) :
    Indom h1 x →
    Disjoint h1 h2 →
    remove (union h1 h2) x = union (remove h1 x) h2 := by
  intro M D
  apply fmap_extens
  intro y
  rw [disjoint_eq] at D
  have D' : ¬ Indom h2 x := D x M
  unfold remove Map.remove union Map.union
  by_cases E : y = x
  · subst E
    unfold Indom Map.Indom at D'
    simp only [Classical.not_not] at D'
    simp [D']
  · simp [E]

theorem remove_union_single_l (h : Fmap A B) (x : A) (v : B) :
    ¬ Indom h x →
    remove (union (single x v) h) x = h := by
  intro M
  apply fmap_extens
  intro y
  unfold remove Map.remove union Map.union single
  by_cases E : y = x
  · subst E
    unfold Indom Map.Indom at M
    simp only [Classical.not_not] at M
    simp [M]
  · simp [E, Ne.symm E]

end FmapProp
```,
  "제거 1": none,
  "제거 2": none,
  // 유한 맵을 위한 택틱
  // 서로소성 결과를 증명하는 택틱 disjoint
  "fmap_disjoint_pre": ```lean
end Fmap

/-- TLC의 `jauto_set`: 가설의 `∧`와 `∃`를 쪼개고 목표의 `∧`를 나눕니다. -/
scoped syntax (name := jautoSet) "jauto_set" : tactic

open Lean Elab Tactic Meta in
/-- 가설 가운데 `∧`나 `∃` 꼴인 것을 모두 쪼갭니다. -/
partial def jautoSetHyps (g : MVarId) : MetaM MVarId := g.withContext do
  for d in (← getLCtx) do
    if d.isImplementationDetail then continue
    let t ← instantiateMVars d.type
    if t.isAppOfArity ``And 2 || t.isAppOfArity ``Exists 2 then
      if let some gs ← observing? (g.cases d.fvarId) then
        if h : gs.size = 1 then
          return ← jautoSetHyps gs[0].mvarId
  return g

open Lean Elab Tactic Meta in
elab_rules : tactic
  | `(tactic| jauto_set) => do
    evalTactic (← `(tactic| intros))
    liftMetaTactic fun g => return [← jautoSetHyps g]
    evalTactic (← `(tactic| try and_intros))

/-- `rew_disjoint`: 가설과 목표의 서로소성을 이항 꼴로 펼칩니다. -/
scoped syntax (name := rewDisjoint) "rew_disjoint" : tactic

macro_rules
  | `(tactic| rew_disjoint) =>
    `(tactic| simp -failIfUnchanged only [Fmap.disjoint_union_eq_l,
        Fmap.disjoint_union_eq_r, Fmap.disjoint_3_unfold] at *)

/-- `fmap_disjoint`: `\# h1 h2`와 `\# h1 h2 h3` 꼴의 목표를 증명합니다.
    Coq의 `auto`가 힌트 `disjoint_sym`, `disjoint_empty_l`, `disjoint_empty_r`로
    하던 일은 마지막의 `first`가 합니다. -/
scoped syntax (name := fmapDisjoint) "fmap_disjoint" : tactic

macro_rules
  | `(tactic| fmap_disjoint) =>
    `(tactic| focus
               subst_vars
               rew_disjoint
               jauto_set
               all_goals first
                 | assumption
                 | exact Fmap.disjoint_empty_l _
                 | exact Fmap.disjoint_empty_r _
                 | exact Fmap.disjoint_sym _ _ (by assumption)
               done)

theorem disjoint_demo {A B : Type} (h1 h2 h3 h4 h5 : Fmap A B) :
    h1 = h2 \+ h3 →
    \# h2 h3 →
    \# h1 h4 h5 →
    \# h3 h2 h5 ∧ \# h4 h5 := by
  intros
  fmap_disjoint

example {A B : Type} (h1 h2 h3 h4 h5 : Fmap A B) :
    h1 = h2 \+ h3 →
    \# h2 h3 →
    \# h1 h4 h5 →
    \# h3 h2 h5 ∧ \# h4 h5 := by
  intros
  subst_vars
  rew_disjoint
  jauto_set
  · exact Fmap.disjoint_sym _ _ (by assumption)
  · exact Fmap.disjoint_sym _ _ (by assumption)
  · exact Fmap.disjoint_sym _ _ (by assumption)
  · assumption
```,
  // 식을 정규화하는 택틱 rew_map
  "식을 정규화하는 택틱 rew_map 1": ```lean
/-- `rew_fmap`: 합집합을 결합 법칙으로 정규화하고 빈 맵을 지웁니다. -/
scoped syntax (name := rewFmap) "rew_fmap" : tactic

macro_rules
  | `(tactic| rew_fmap) =>
    `(tactic| simp -failIfUnchanged only [Fmap.union_assoc, Fmap.union_empty_l,
        Fmap.union_empty_r] at *)
```,
  // 등식을 증명하는 택틱 fmap_eq
  "등식을 증명하는 택틱 fmap_eq 1": ```lean
namespace Fmap

section StateEq

variable {A B : Type}
```,
  "union_eq_cancel_1": ```lean
theorem union_eq_cancel_1 (h1 h2 h2' : Fmap A B) :
    h2 = h2' →
    h1 \+ h2 = h1 \+ h2' := by
  intro E; subst E; rfl

theorem union_eq_cancel_1' (h1 : Fmap A B) :
    h1 = h1 := by
  rfl

theorem union_eq_cancel_2 (h1 h1' h2 h2' : Fmap A B) :
    \# h1 h1' →
    h2 = h1' \+ h2' →
    h1 \+ h2 = h1' \+ h1 \+ h2' := by
  intro D E; subst E
  rw [← union_assoc]
  rw [union_comm_of_disjoint h1 h1' D]
  rw [union_assoc]

theorem union_eq_cancel_2' (h1 h1' h2 : Fmap A B) :
    \# h1 h1' →
    h2 = h1' →
    h1 \+ h2 = h1' \+ h1 := by
  intro D E; subst E
  exact union_comm_of_disjoint _ _ D

theorem union_eq_cancel_3 (h1 h1' h2 h2' h3' : Fmap A B) :
    \# h1 (h1' \+ h2') →
    h2 = h1' \+ h2' \+ h3' →
    h1 \+ h2 = h1' \+ h2' \+ h1 \+ h3' := by
  intro D E; subst E
  rw [← union_assoc h1' h2' h3']
  rw [← union_assoc h1' h2' (h1 \+ h3')]
  exact union_eq_cancel_2 _ _ _ _ D rfl

theorem union_eq_cancel_3' (h1 h1' h2 h2' : Fmap A B) :
    \# h1 (h1' \+ h2') →
    h2 = h1' \+ h2' →
    h1 \+ h2 = h1' \+ h2' \+ h1 := by
  intro D E; subst E
  rw [← union_assoc h1' h2' h1]
  exact union_eq_cancel_2' _ _ _ D rfl

theorem union_eq_cancel_4 (h1 h1' h2 h2' h3' h4' : Fmap A B) :
    \# h1 ((h1' \+ h2') \+ h3') →
    h2 = h1' \+ h2' \+ h3' \+ h4' →
    h1 \+ h2 = h1' \+ h2' \+ h3' \+ h1 \+ h4' := by
  intro D E; subst E
  rw [← union_assoc h1' h2' (h3' \+ h4')]
  rw [← union_assoc h1' h2' (h3' \+ h1 \+ h4')]
  exact union_eq_cancel_3 _ _ _ _ _ D rfl

theorem union_eq_cancel_4' (h1 h1' h2 h2' h3' : Fmap A B) :
    \# h1 (h1' \+ h2' \+ h3') →
    h2 = h1' \+ h2' \+ h3' →
    h1 \+ h2 = h1' \+ h2' \+ h3' \+ h1 := by
  intro D E; subst E
  rw [← union_assoc h2' h3' h1]
  exact union_eq_cancel_3' _ _ _ _ D rfl

end StateEq

end Fmap

/-- `fmap_eq_step`: `h1 \+ h2 = …` 꼴의 목표에서, 우변의 네 번째 자리까지
    `h1`을 찾아 상쇄합니다(Coq의 `match goal`처럼 구문적으로 비교합니다). -/
scoped syntax (name := fmapEqStep) "fmap_eq_step" : tactic

open Lean Elab Tactic Meta in
/-- `Fmap.union a b`이면 `(a, b)` -/
def unionArgs? (e : Expr) : Option (Expr × Expr) :=
  if e.isAppOfArity ``Fmap.union 4 then some (e.getArg! 2, e.getArg! 3) else none

open Lean Elab Tactic Meta in
/-- 우변의 모양에 따라 쓸 보조정리를 고릅니다. -/
def fmapEqStepLemma (lhs rhs : Expr) : Option Name := Id.run do
  if lhs == rhs then return some ``Fmap.union_eq_cancel_1'
  let some (h1, _) := unionArgs? lhs | return none
  let some (r1, r2) := unionArgs? rhs | return none
  if r1 == h1 then return some ``Fmap.union_eq_cancel_1
  if r2 == h1 then return some ``Fmap.union_eq_cancel_2'
  let some (r21, r22) := unionArgs? r2 | return none
  if r21 == h1 then return some ``Fmap.union_eq_cancel_2
  if r22 == h1 then return some ``Fmap.union_eq_cancel_3'
  let some (r221, r222) := unionArgs? r22 | return none
  if r221 == h1 then return some ``Fmap.union_eq_cancel_3
  if r222 == h1 then return some ``Fmap.union_eq_cancel_4'
  let some (r2221, _) := unionArgs? r222 | return none
  if r2221 == h1 then return some ``Fmap.union_eq_cancel_4
  return none

open Lean Elab Tactic Meta in
elab_rules : tactic
  | `(tactic| fmap_eq_step) => withMainContext do
    let t ← instantiateMVars (← getMainTarget)
    let some (_, lhs, rhs) := t.eq? | throwError "fmap_eq_step: not an equality"
    let some lem := fmapEqStepLemma lhs rhs | throwError "fmap_eq_step: no pattern applies"
    let gs ← (← getMainGoal).apply (← mkConstWithFreshMVarLevels lem)
    replaceMainGoal gs

/-- 목표가 `\# _ _`이나 `\# _ _ _` 꼴이 아니면 실패합니다. -/
scoped syntax (name := fmapIsDisjointGoal) "fmap_is_disjoint_goal" : tactic

open Lean Elab Tactic Meta in
elab_rules : tactic
  | `(tactic| fmap_is_disjoint_goal) => withMainContext do
    let t ← instantiateMVars (← getMainTarget)
    unless t.isAppOfArity ``Fmap.Disjoint 4 || t.isAppOfArity ``Fmap.Disjoint3 5 do
      throwError "fmap_is_disjoint_goal: not a disjointness goal"

/-- `fmap_eq`: 합집합 사이의 등식을 결합 법칙과 교환 법칙을 감안해 증명하고,
    생기는 서로소성 부수 조건을 `fmap_disjoint`로 풀어 봅니다. -/
scoped syntax (name := fmapEq) "fmap_eq" : tactic

macro_rules
  | `(tactic| fmap_eq) =>
    `(tactic| focus
               subst_vars
               simp -failIfUnchanged only [Fmap.union_assoc, Fmap.union_empty_l,
                 Fmap.union_empty_r]
               repeat' fmap_eq_step
               all_goals try (fmap_is_disjoint_goal; fmap_disjoint))

theorem fmap_eq_demo {A B : Type} (h1 h2 h3 h4 h5 : Fmap A B) :
    \# h1 h2 h3 →
    \# (h1 \+ h2 \+ h3) h4 h5 →
    h1 = h2 \+ h3 →
    h4 \+ h1 \+ h5 = h2 \+ h5 \+ h4 \+ h3 := by
  intros
  fmap_eq

example {A B : Type} (h1 h2 h3 h4 h5 : Fmap A B) :
    \# h1 h2 h3 →
    \# (h1 \+ h2 \+ h3) h4 h5 →
    h1 = h2 \+ h3 →
    h4 \+ h1 \+ h5 = h2 \+ h5 \+ h4 \+ h3 := by
  intros
  subst_vars
  rew_fmap
  fmap_eq_step
  fmap_disjoint
  fmap_eq_step
  fmap_eq_step
  fmap_disjoint
  rfl
```,
  // 새 위치의 존재
  // 연속된 위치
  "conseq": ```lean
namespace Fmap

noncomputable def conseq {B : Type} (vs : List B) (l : Nat) : Fmap Nat B :=
  match vs with
  | [] => empty
  | v :: vs' => (single l v) \+ (conseq vs' (Nat.succ l))

theorem conseq_nil {B : Type} (l : Nat) :
    conseq ([] : List B) l = empty := by
  rfl

theorem conseq_cons {B : Type} (l : Nat) (v : B) (vs : List B) :
    conseq (v :: vs) l = (single l v) \+ (conseq vs (Nat.succ l)) := by
  rfl

theorem conseq_cons' {B : Type} (l : Nat) (v : B) (vs : List B) :
    conseq (v :: vs) l = (single l v) \+ (conseq vs (l + 1)) := by
  exact conseq_cons l v vs

-- Coq의 `Global Opaque conseq`
attribute [irreducible] conseq
```,
  // 새 위치의 존재 (2)
  "loc_fresh_gen": ```lean
def locFreshGen (L : List Nat) : Nat :=
  1 + List.foldr (· + ·) 0 L

theorem loc_fresh_ind (l : Nat) (L : List Nat) :
    l ∈ L →
    l < locFreshGen L := by
  unfold locFreshGen
  induction L with
  | nil => intro M; cases M
  | cons a L IHL =>
    intro M
    simp only [List.foldr_cons]
    cases M with
    | head => math
    | tail _ M => have := IHL M; math

theorem loc_fresh_nat_ge (L : List Nat) :
    ∃ (l : Nat), ∀ (i : Nat), ¬ (l + i) ∈ L := by
  refine ⟨locFreshGen L, fun i M => ?_⟩
  have := loc_fresh_ind _ _ M
  math
```,
  "loc_fresh_nat": ```lean
theorem loc_fresh_nat (L : List Nat) :
    ∃ (l : Nat), ¬ l ∈ L := by
  have ⟨l, P⟩ := loc_fresh_nat_ge L
  refine ⟨l, fun M => ?_⟩
  apply P 0
  rw [Nat.add_zero]
  exact M

section FmapFresh

variable {B : Type}
```,
  "exists_fresh": ```lean
theorem exists_fresh (null : Nat) (h : Fmap Nat B) :
    ∃ l, ¬ Indom h l ∧ l ≠ null := by
  cases h with
  | make m F =>
    have ⟨L, M⟩ := F
    unfold Indom Map.Indom
    have ⟨l, F⟩ := loc_fresh_nat (null :: L)
    refine ⟨l, ?_, ?_⟩
    · intro E
      exact F (List.mem_cons_of_mem _ (M l E))
    · intro E
      subst E
      exact F List.mem_cons_self
```,
  "single_fresh": ```lean
theorem single_fresh (null : Nat) (h : Fmap Nat B) (v : B) :
    ∃ l, \# (single l v) h ∧ l ≠ null := by
  have ⟨l, F, N⟩ := exists_fresh null h
  exact ⟨l, disjoint_single_of_not_indom _ _ _ F, N⟩

theorem conseq_fresh (null : Nat) (h : Fmap Nat B) (vs : List B) :
    ∃ l, \# (conseq vs l) h ∧ l ≠ null := by
  cases h with
  | make m F =>
    have ⟨L, M⟩ := F
    unfold Disjoint Map.Disjoint
    have ⟨l, F⟩ := loc_fresh_nat_ge (null :: L)
    refine ⟨l, ?_, ?_⟩
    · intro l'
      induction vs generalizing l with
      | nil => rw [conseq_nil]; exact Or.inl rfl
      | cons v vs' IHvs' =>
        rw [conseq_cons]
        rcases IHvs' (Nat.succ l) (by
          intro i N
          apply F (Nat.succ i)
          rw [Nat.add_succ, ← Nat.succ_add]
          exact N) with E | E
        · simp only [union, Map.union, single]
          by_cases C : l = l'
          · subst C
            right
            apply Classical.byContradiction
            intro H
            apply F 0
            rw [Nat.add_zero]
            exact List.mem_cons_of_mem _ (M l H)
          · simp only [C, ↓reduceIte]
            exact Or.inl E
        · exact Or.inr E
    · intro E
      subst E
      apply F 0
      rw [Nat.add_zero]
      exact List.mem_cons_self

theorem disjoint_single_conseq (l l' : Nat) (L : List B) (v : B) :
    l < l' ∨ l ≥ l' + L.length →
    \# (single l v) (conseq L l') := by
  intro N
  induction L generalizing l' with
  | nil =>
    rw [conseq_nil]
    exact disjoint_empty_r _
  | cons L' L IHL =>
    simp only [List.length_cons] at N
    rw [conseq_cons]
    rew_disjoint
    constructor
    · apply disjoint_single_single
      rcases N with N | N <;> math
    · apply IHL
      rcases N with N | N
      · left; math
      · right; math
```,
  // 가장 작은 새 위치의 존재
  "fresh": ```lean
def Fresh (null : Nat) (h : Fmap Nat B) (l : Nat) : Prop :=
  ¬ Indom h l ∧ l ≠ null

def SmallestFresh (null : Nat) (h : Fmap Nat B) (l : Nat) : Prop :=
  Fresh null h l ∧ (∀ l', l' < l → ¬ Fresh null h l')

theorem exists_smallest_fresh (null : Nat) (h : Fmap Nat B) :
    ∃ l, SmallestFresh null h l := by
  suffices M : ∀ l0, Fresh null h l0 →
      ∃ l, Fresh null h l
        ∧ (∀ l', l' < l → ¬ Fresh null h l') by
    have ⟨l0, F, N⟩ := exists_fresh null h
    exact M l0 ⟨F, N⟩
  intro l0
  induction_wf IH : (· < ·) l0
  intro F
  by_cases C : ∀ l', l' < l0 → ¬ Fresh null h l'
  · exact ⟨l0, F, C⟩
  · simp only [Classical.not_forall, Classical.not_not] at C
    have ⟨l0', L, F'⟩ := C
    exact IH l0' L F'
```,
  // 비어 있지 않은 힙의 존재
  "exists_not_empty": ```lean
theorem exists_not_empty [Inhabited B] :
    ∃ (h : Fmap Nat B), h ≠ empty := by
  let l : Nat := 0
  let h := single l (default : B)
  refine ⟨h, fun N => ?_⟩
  let h' : Fmap Nat B := empty
  have M1 : Indom h l := indom_single _ _
  have M2 : ¬ Indom h' l := by
    unfold Indom Map.Indom h' empty
    simp
  rw [N] at M1
  exact M2 M1

end FmapFresh

end Fmap

end SLF.LibSepFmap
```,
)

#libsepfmap(..side(ids, parts, tokens: tokens))

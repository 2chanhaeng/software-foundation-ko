// PE: 부분 평가: 이 판의 몫. 본문은 /common/plf/pe.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/plf/pe.typ": pe
#show: chapter

#let ids = (
  "PE": <plf-PE>,
  "상수 접기의 일반화": <plf-PE--1>,
  "부분 상태": <plf-PE--1-1>,
  "산술식": <plf-PE--1-2>,
  "불리언 식": <plf-PE--1-3>,
  "루프가 없는 명령의 부분 평가": <plf-PE--2>,
  "대입": <plf-PE--2-1>,
  "조건문": <plf-PE--2-2>,
  "부분 평가 관계": <plf-PE--2-3>,
  "예제": <plf-PE--2-4>,
  "부분 평가의 정확성": <plf-PE--2-5>,
  "루프의 부분 평가": <plf-PE--3>,
  "예제 (2)": <plf-PE--3-1>,
  "정확성": <plf-PE--3-2>,
  "순서도 프로그램의 부분 평가": <plf-PE--4>,
  "기본 블록": <plf-PE--4-1>,
  "순서도 프로그램": <plf-PE--4-2>,
  "기본 블록과 순서도 프로그램의 부분 평가": <plf-PE--4-3>,
  "Equiv": <plf-Equiv>,
)

#let tokens = (
  "ANum": (body: [`Aexp.num`], batchim: true),
  "string": (body: [`String`], batchim: true),
  "nat": (body: [`Nat`], batchim: true),
  "option": (body: [`Option`], batchim: true),
  "list": (body: [`List`], batchim: false),
  "None": (body: [`none`], batchim: true),
  "pe_state": (body: [`PeState`], batchim: false),
  "pe_lookup": (body: [`peLookup`], batchim: true),
  "empty_pe_state": (body: [`emptyPeState`], batchim: false),
  "In a l": (body: [`a ∈ l`], batchim: true, rieul: true),
  "aexp": (body: [`Aexp`], batchim: false),
  "bexp": (body: [`Bexp`], batchim: false),
  "fold_constants_aexp": (body: [`Aexp.foldConstants`], batchim: false),
  "pe_aexp": (body: [`peAexp`], batchim: false),
  "pe_bexp": (body: [`peBexp`], batchim: false),
  "st:state": (body: [`st : State`], batchim: false),
  "pe_st:pe_state": (body: [`peSt : PeState`], batchim: false),
  "pe_st": (body: [`peSt`], batchim: false),
  "pe_aexp pe_st a": (body: [`peAexp peSt a`], batchim: false),
  "pe_aexp pe_st a = a": (body: [`peAexp peSt a = a`], batchim: false),
  "pe_aexp_correct_weak": (body: [`peAexp_correct_weak`], batchim: false),
  "aeval st (pe_aexp pe_st a)": (body: [`(peAexp peSt a).eval st`], batchim: false),
  "pe_override": (body: [`peUpdate`], batchim: false),
  "pe_update": (body: [`peUpdate`], batchim: false),
  "pe_consistent": (body: [`PeConsistent`], batchim: false),
  "Y := Z × (X + X)": (body: [`Y := Z * (X + X)`], batchim: false),
  "pe_add": (body: [`peAdd`], batchim: false),
  "pe_remove": (body: [`peRemove`], batchim: false),
  "pe_add_correct": (body: [`peAdd_correct`], batchim: false),
  "pe_remove_correct": (body: [`peRemove_correct`], batchim: false),
  "if b₁ then c₁ else c₂ end": (body: [`if (b₁) {c₁} else {c₂}`], batchim: false),
  "BTrue": (body: [`bexp { true }`], batchim: false),
  "BFalse": (body: [`bexp { false }`], batchim: false),
  "pe_disagree_domain": (body: [`peDisagreeAt_domain`], batchim: true),
  "pe_compare": (body: [`peCompare`], batchim: false),
  "pe_compare_correct": (body: [`peCompare_correct`], batchim: false),
  "pe_unique": (body: [`peUnique`], batchim: false),
  "pe_removes": (body: [`peRemoves`], batchim: false),
  "pe_compare_removes": (body: [`peCompare_removes`], batchim: false),
  "pe_compare_update": (body: [`peCompare_update`], batchim: false),
  "assign pe_st ids": (body: [`assign peSt ids`], batchim: false),
  "PE_AsgnDynamic": (body: [`PeCom.asgnDynamic`], batchim: true),
  "PE_If": (body: [`PeCom.ifDynamic`], batchim: true),
  "pe_com": (body: [`PeCom`], batchim: true),
  "block": (body: [`Block`], batchim: true),
  "Assign": (body: [`assign`], batchim: false),
  "If": (body: [`cond`], batchim: true),
  "Goto": (body: [`goto`], batchim: false),
  "program": (body: [`Program`], batchim: true),
  "option (block L)": (body: [`Option (Block L)`], batchim: true, rieul: true),
  "peval": (body: [`Peval`], batchim: true, rieul: true),
  "pe_state × L": (body: [`PeState × L`], batchim: true, rieul: true),
  "pe_block": (body: [`peBlock`], batchim: true),
  "pe_program": (body: [`peProgram`], batchim: true),
)

#let parts = (
  // PE
  "PE 1": ```lean
-- 이 장은 Chung-chieh Shan 이 쓰고 관리합니다
```,
  "PE 2": code-role("display")[```lean
X := 3; Y := X + 1
```],
  "PE 3": code-role("display")[```lean
X := 3; Y := 4
```],
  "PE 4": code-role("display")[```lean
X := 3; Y := (X + 1) - Y
```],
  "PE 5": code-role("display")[```lean
X := 3; Y := 4 - Y
```],
  "PE 6": ```lean
namespace PE

open scoped Com HasEval MyGetElem
```,
  // 상수 접기의 일반화
  // 부분 상태
  "pe_state": ```lean
abbrev PeState := List (String × Nat)
```,
  "pe_lookup": ```lean
def peLookup (peSt : PeState) (V : String) : Option Nat :=
  match peSt with
  | [] => none
  | (V', n') :: peSt =>
    if V = V' then some n'
    else peLookup peSt V
```,
  "empty_pe_state": ```lean
def emptyPeState : PeState := []
```,
  "부분 상태 1": code-role("display")[```lean
compare V V'
```],
  "부분 상태 2": [
는 `V = V'`인지 아닌지에 대한 경우 분석(`by_cases`)으로 추론한다는 뜻입니다. `V = V'`인 경우에는 이 택틱이 모든 곳에서 `V'`를 `V`로 치환합니다.
],
  "pe_domain": ```lean
set_option hygiene false in
scoped macro "compare " i:ident j:ident : tactic =>
  `(tactic| (by_cases heq : $i = $j; subst heq))

theorem pe_domain (peSt : PeState) (V : String) (n : Nat)
    (h : peLookup peSt V = some n) : V ∈ peSt.map Prod.fst := by
  induction peSt with
  | nil => cases h
  | cons p peSt ih =>
    obtain ⟨V', n'⟩ := p
    simp only [peLookup] at h
    simp only [List.map, List.mem_cons]
    compare V V'
    · left
      rfl
    · simp only [heq, ↓reduceIte] at h
      right
      exact ih h
```,
  "부분 상태 3": [
앞으로 표준 라이브러리의 리스트 소속 관계 `∈`(`List.Mem`)를 많이 사용할 것입니다. #xlink(<lf-Logic>)[Logic] 장에서 정의한 `List.In`과 뜻은 같지만, 표준 라이브러리에서는 재귀 함수가 아니라 귀납적 명제로 정의되어 있습니다.
],
  "부분 상태 4": [
```lean
#print List.Mem
```

#output(severity: "information", ```
inductive List.Mem.{u} : {α : Type u} → α → List α → Prop
number of parameters: 2
constructors:
List.Mem.head : ∀ {α : Type u} {a : α} (as : List α), List.Mem a (a :: as)
List.Mem.tail : ∀ {α : Type u} {a : α} (b : α) {as : List α}, List.Mem a as → List.Mem a (b :: as)
```)
],
  "부분 상태 5": [
이미 만나 본 `∈`에 관한 여러 보조정리 외에, (표준 라이브러리에서 가져온) 다음 보조정리도 유용할 것입니다.
],
  "부분 상태 6": [
```lean
#check @List.mem_filter
```

#output(severity: "information", ```
@List.mem_filter : ∀ {α : Type u_1} {p : α → Bool} {as : List α} {x : α},
  x ∈ List.filter p as ↔ x ∈ as ∧ p x = true
```)
],
  "inb": ```lean
def inb {A : Type} (eqb : A → A → Bool) (a : A) (l : List A) : Bool :=
  match l with
  | [] => false
  | a' :: l' => eqb a a' || inb eqb a l'
```,
  "부분 상태 7": [
`Bool.Reflects` 성질을 이용하면 `inb`와 `∈`의 관계를 쉽게 밝힐 수 있습니다. 문자열의 `==`가 이 성질을 만족한다는 정리 `eqb_spec`도 함께 증명해 둡니다.
],
  "inbP": ```lean
theorem inbP (A : Type) (eqb : A → A → Bool)
    (beqP : ∀ a₁ a₂, (eqb a₁ a₂).Reflects (a₁ = a₂)) :
    ∀ a l, (inb eqb a l).Reflects (a ∈ l) := by
  intro a l
  induction l with
  | nil =>
    intro h
    cases h
  | cons a' l' ih =>
    simp only [inb]
    have hb := beqP a a'
    cases heqb : eqb a a' <;> rw [heqb] at hb
    · cases hin : inb eqb a l' <;> rw [hin] at ih
      · intro h
        cases h with
        | head => exact hb rfl
        | tail _ h => exact ih h
      · exact .tail _ ih
    · subst hb
      exact .head _

-- 문자열의 `==`는 `=`를 반영합니다
theorem eqb_spec (x y : String) : (x == y).Reflects (x = y) :=
  .of_imp beq_iff_eq.mp beq_iff_eq.mpr
```,
  // 산술식
  "pe_aexp": ```lean
def peAexp (peSt : PeState) (a : Aexp) : Aexp :=
  match a with
  | .num n => .num n
  | .id i =>
    match peLookup peSt i with -- <----- 새로 추가
    | some n => .num n
    | none => .id i
  | aexp { a₁ + a₂ } =>
    match peAexp peSt a₁, peAexp peSt a₂ with
    | .num n₁, .num n₂ => .num (n₁ + n₂)
    | a₁', a₂' => aexp { a₁' + a₂' }
  | aexp { a₁ - a₂ } =>
    match peAexp peSt a₁, peAexp peSt a₂ with
    | .num n₁, .num n₂ => .num (n₁ - n₂)
    | a₁', a₂' => aexp { a₁' - a₂' }
  | aexp { a₁ * a₂ } =>
    match peAexp peSt a₁, peAexp peSt a₂ with
    | .num n₁, .num n₂ => .num (n₁ * n₂)
    | a₁', a₂' => aexp { a₁' * a₂' }
```,
  "test_pe_aexp1": ```lean
theorem test_peAexp1 :
    peAexp [(X, 3)] (aexp { X + 1 + Y }) = aexp { 4 + Y } := by
  rfl

theorem text_peAexp2 :
    peAexp [(Y, 3)] (aexp { X + 1 + Y }) = aexp { X + 1 + 3 } := by
  rfl
```,
  "pe_consistent": ```lean
def PeConsistent (st : State) (peSt : PeState) : Prop :=
  ∀ V n, some n = peLookup peSt V → st[V] = n

theorem peAexp_correct_weak (st : State) (peSt : PeState)
    (h : PeConsistent st peSt) (a : Aexp) :
    a.eval st = (peAexp peSt a).eval st := by
  unfold PeConsistent at h
  induction a with
  | num n => rfl
  -- Aexp.foldConstants_sound 와 비교하면,
  -- 흥미로운 경우는 id 하나뿐입니다
  | id x =>
    simp only [peAexp]
    cases hl : peLookup peSt x with
    | some n =>
      simp only [Aexp.eval_id, Aexp.eval_num]
      exact h x n hl.symm
    | none => rfl
  | plus a₁ a₂ ih₁ ih₂ | minus a₁ a₂ ih₁ ih₂ | mult a₁ a₂ ih₁ ih₂ =>
    simp only [peAexp, Aexp.eval_plus, Aexp.eval_minus, Aexp.eval_mult,
      ih₁, ih₂]
    cases peAexp peSt a₁ <;> cases peAexp peSt a₂ <;> rfl
```,
  "산술식 1": code-role("display")[```lean
X := 3; Y := X - Y; X := 4
```],
  "산술식 2": code-role("display")[```lean
Y := 3 - Y; X := 4
```],
  "산술식 3": code-role("display")[```lean
peAexp [(X, 3)] (aexp { X - Y })
```],
  "산술식 4": code-role("display")[```lean
X := 3; Y := X - Y; X := 4
```],
  "산술식 5": code-role("display")[```lean
Y := X - Y; X := 4
```],
  "pe_update": ```lean
def peUpdate (st : State) (peSt : PeState) : State :=
  match peSt with
  | [] => st
  | (V, n) :: peSt => V →ₜ n ; peUpdate st peSt

theorem test_peUpdate :
    peUpdate (Y →ₜ 1) [(X, 3), (Z, 2)] = (X →ₜ 3 ; Z →ₜ 2 ; Y →ₜ 1) := by
  rfl
```,
  "false_eqb_string": ```lean
-- beq_eq_false_iff_ne 에서 바로 얻을 수 있는 편리한 결과
theorem false_eqb_string (x y : String) (h : x ≠ y) : (x == y) = false := by
  rw [beq_eq_false_iff_ne]
  exact h

theorem peUpdate_correct (st : State) (peSt : PeState) (V₀ : String) :
    (peUpdate st peSt)[V₀] =
      match peLookup peSt V₀ with
      | some n => n
      | none => st[V₀] := by
  induction peSt with
  | nil => rfl
  | cons p peSt ih =>
    obtain ⟨V, n⟩ := p
    simp only [peUpdate, peLookup, TotalMap.update_apply]
    compare V₀ V
    · simp only [beq_self_eq_true, Bool.cond_true, ↓reduceIte]
    · rw [false_eqb_string V V₀ (Ne.symm heq)]
      simp only [Bool.cond_false, heq, ↓reduceIte]
      exact ih
```,
  "pe_update_consistent": ```lean
theorem peUpdate_consistent (st : State) (peSt : PeState) :
    PeConsistent (peUpdate st peSt) peSt := by
  intro V n h
  rw [peUpdate_correct, ← h]

theorem peConsistent_update (st : State) (peSt : PeState)
    (h : PeConsistent st peSt) (V : String) :
    st[V] = (peUpdate st peSt)[V] := by
  rw [peUpdate_correct]
  cases hl : peLookup peSt V with
  | some n => exact h V n hl.symm
  | none => rfl
```,
  "pe_aexp_correct": ```lean
theorem peAexp_correct (peSt : PeState) (a : Aexp) (st : State) :
    a.eval (peUpdate st peSt) = (peAexp peSt a).eval st := by
  induction a with
  | num n => rfl
  -- Aexp.foldConstants_sound 와 비교하면,
  -- 흥미로운 경우는 id 하나뿐입니다.
  | id x =>
    simp only [Aexp.eval_id, peAexp]
    rw [peUpdate_correct]
    cases peLookup peSt x <;> rfl
  | plus a₁ a₂ ih₁ ih₂ | minus a₁ a₂ ih₁ ih₂ | mult a₁ a₂ ih₁ ih₂ =>
    simp only [peAexp, Aexp.eval_plus, Aexp.eval_minus, Aexp.eval_mult,
      ih₁, ih₂]
    cases peAexp peSt a₁ <;> cases peAexp peSt a₂ <;> rfl
```,
  // 불리언 식
  "pe_bexp": ```lean
def peBexp (peSt : PeState) (b : Bexp) : Bexp :=
  match b with
  | bexp { true } => bexp { true }
  | bexp { false } => bexp { false }
  | bexp { a₁ = a₂ } =>
    match peAexp peSt a₁, peAexp peSt a₂ with
    | .num n₁, .num n₂ =>
      if n₁ = n₂ then bexp { true } else bexp { false }
    | a₁', a₂' => bexp { a₁' = a₂' }
  | bexp { a₁ ≠ a₂ } =>
    match peAexp peSt a₁, peAexp peSt a₂ with
    | .num n₁, .num n₂ =>
      if n₁ ≠ n₂ then bexp { true } else bexp { false }
    | a₁', a₂' => bexp { a₁' ≠ a₂' }
  | bexp { a₁ ≤ a₂ } =>
    match peAexp peSt a₁, peAexp peSt a₂ with
    | .num n₁, .num n₂ =>
      if n₁ ≤ n₂ then bexp { true } else bexp { false }
    | a₁', a₂' => bexp { a₁' ≤ a₂' }
  | bexp { a₁ > a₂ } =>
    match peAexp peSt a₁, peAexp peSt a₂ with
    | .num n₁, .num n₂ =>
      if n₁ ≤ n₂ then bexp { false } else bexp { true }
    | a₁', a₂' => bexp { a₁' > a₂' }
  | bexp { ¬ b₁ } =>
    match peBexp peSt b₁ with
    | bexp { true } => bexp { false }
    | bexp { false } => bexp { true }
    | b₁' => bexp { ¬ b₁' }
  | bexp { b₁ ∧ b₂ } =>
    match peBexp peSt b₁, peBexp peSt b₂ with
    | bexp { true }, bexp { true } => bexp { true }
    | bexp { true }, bexp { false } => bexp { false }
    | bexp { false }, bexp { true } => bexp { false }
    | bexp { false }, bexp { false } => bexp { false }
    | b₁', b₂' => bexp { b₁' ∧ b₂' }

theorem test_peBexp1 :
    peBexp [(X, 3)] (bexp { ¬(X ≤ 3) }) = bexp { false } := by
  rfl

theorem test_peBexp2 (b : Bexp) (h : b = bexp { ¬(X ≤ (X + 1)) }) : peBexp [] b = b := by
  rw [h]
  rfl
```,
  "pe_bexp_correct": ```lean
theorem peBexp_correct (peSt : PeState) (b : Bexp) (st : State) :
    b.eval (peUpdate st peSt) = (peBexp peSt b).eval st := by
  induction b with
  | bool b => cases b <;> rfl
  | eq a₁ a₂ | neq a₁ a₂ | le a₁ a₂ | gt a₁ a₂ =>
    simp only [peBexp, Bexp.eval_eq, Bexp.eval_neq, Bexp.eval_le,
      Bexp.eval_gt, peAexp_correct]
    cases peAexp peSt a₁ <;> cases peAexp peSt a₂ <;>
      first
      | rfl
      | (simp only [Aexp.eval_num]; split <;> simp_all <;> lia)
  | not b ih =>
    simp only [peBexp, Bexp.eval_not, ih]
    split <;> simp_all
  | and b₁ b₂ ih₁ ih₂ =>
    simp only [peBexp, Bexp.eval_and, ih₁, ih₂]
    split <;> simp_all
```,
  // 루프가 없는 명령의 부분 평가
  "루프가 없는 명령의 부분 평가 1": code-role("display")[```lean
c₁ / st ==> c₁' / st'
```],
  "루프가 없는 명령의 부분 평가 2": code-role("display")[```lean
imp { X := 3; Y := Z * (X + X) } / [] ==> imp { Y := Z * 6 } / [(X, 3)]
```],
  "루프가 없는 명령의 부분 평가 3": [
(`st =[ c₁ ]=> c₁' / st'`처럼 쓰면 #xlink(<lf-Imp>)[Imp]에서 쓰는 표기법에 더 가까울 것입니다. 아마 이렇게 바꿔야 할지도 모르겠습니다!)
],
  // 대입
  "pe_remove": ```lean
def peRemove (peSt : PeState) (V : String) : PeState :=
  match peSt with
  | [] => []
  | (V', n') :: peSt =>
    if V = V' then peRemove peSt V
    else (V', n') :: peRemove peSt V

theorem peRemove_correct (peSt : PeState) (V V₀ : String) :
    peLookup (peRemove peSt V) V₀ =
      if V = V₀ then none else peLookup peSt V₀ := by
  induction peSt with
  | nil =>
    simp only [peRemove, peLookup]
    split <;> rfl
  | cons p peSt ih =>
    obtain ⟨V', n'⟩ := p
    simp only [peRemove]
    compare V V'
    · -- 같음
      simp only [↓reduceIte]
      rw [ih]
      simp only [peLookup]
      by_cases h : V = V₀
      · simp only [h, ↓reduceIte]
      · simp only [h, Ne.symm h, ↓reduceIte]
    · -- 같지 않음
      simp only [heq, ↓reduceIte, peLookup]
      compare V₀ V'
      · -- 같음
        simp only [heq, ↓reduceIte]
      · -- 같지 않음
        rw [ih]
        simp only [heq, ↓reduceIte]

def peAdd (peSt : PeState) (V : String) (n : Nat) : PeState :=
  (V, n) :: peRemove peSt V

theorem peAdd_correct (peSt : PeState) (V : String) (n : Nat) (V₀ : String) :
    peLookup (peAdd peSt V n) V₀ =
      if V = V₀ then some n else peLookup peSt V₀ := by
  simp only [peAdd, peLookup]
  compare V V₀
  · -- 같음
    simp only [↓reduceIte]
  · -- 같지 않음
    rw [peRemove_correct]
    simp only [heq, Ne.symm heq, ↓reduceIte]
```,
  "pe_update_update_remove": ```lean
theorem peUpdate_update_remove (st : State) (peSt : PeState)
    (V : String) (n : Nat) :
    (V →ₜ n ; peUpdate st peSt) = peUpdate (V →ₜ n ; st) (peRemove peSt V) := by
  ext V₀
  simp only [TotalMap.update_apply, peUpdate_correct, peRemove_correct]
  by_cases h : V = V₀
  · subst h
    simp only [beq_self_eq_true, Bool.cond_true, ↓reduceIte]
  · simp only [false_eqb_string V V₀ h, Bool.cond_false, h, ↓reduceIte]

theorem peUpdate_update_add (st : State) (peSt : PeState)
    (V : String) (n : Nat) :
    (V →ₜ n ; peUpdate st peSt) = peUpdate st (peAdd peSt V n) := by
  ext V₀
  simp only [TotalMap.update_apply, peUpdate_correct, peAdd_correct]
  by_cases h : V = V₀
  · subst h
    simp only [beq_self_eq_true, Bool.cond_true, ↓reduceIte]
  · simp only [false_eqb_string V V₀ h, Bool.cond_false, h, ↓reduceIte]
```,
  // 조건문
  "조건문 1": code-role("display")[```lean
X := 3;
if (Y ≤ 4) {
  Y := 4;
  if (X ≤ Y) { Y := 999 } else { skip }
} else { skip }
```],
  "조건문 2": code-role("display")[```lean
skip;
if (Y ≤ 4) {
  skip;
  skip;
  Y := 4
} else { skip }
```],
  "pe_disagree_at": ```lean
def peDisagreeAt (peSt₁ peSt₂ : PeState) (V : String) : Bool :=
  match peLookup peSt₁ V, peLookup peSt₂ V with
  | some x, some y => !(x == y)
  | none, none => false
  | _, _ => true

theorem peDisagreeAt_domain (peSt₁ peSt₂ : PeState) (V : String)
    (h : true = peDisagreeAt peSt₁ peSt₂ V) :
    V ∈ peSt₁.map Prod.fst ++ peSt₂.map Prod.fst := by
  unfold peDisagreeAt at h
  rw [List.mem_append]
  cases hl₁ : peLookup peSt₁ V with
  | some n₁ =>
    left
    exact pe_domain peSt₁ V n₁ hl₁
  | none =>
    cases hl₂ : peLookup peSt₂ V with
    | some n₂ =>
      right
      exact pe_domain peSt₂ V n₂ hl₂
    | none =>
      rw [hl₁, hl₂] at h
      cases h
```,
  "pe_unique": ```lean
def peUnique (l : List String) : List String :=
  match l with
  | [] => []
  | x :: l =>
    x :: List.filter (fun y => if x = y then false else true) (peUnique l)

theorem peUnique_correct (l : List String) (x : String) :
    x ∈ l ↔ x ∈ peUnique l := by
  induction l with
  | nil => rfl
  | cons h t ih =>
    simp only [peUnique, List.mem_cons]
    constructor
    · -- ->
      intro hx
      rcases hx with hx | hx
      · left
        exact hx
      · by_cases hhx : h = x
        · left
          exact hhx.symm
        · right
          rw [List.mem_filter]
          constructor
          · exact ih.mp hx
          · simp only [hhx, ↓reduceIte]
    · -- <-
      intro hx
      rcases hx with hx | hx
      · left
        exact hx
      · rw [List.mem_filter] at hx
        right
        exact ih.mpr hx.1

def peCompare (peSt₁ peSt₂ : PeState) : List String :=
  peUnique (List.filter (peDisagreeAt peSt₁ peSt₂)
    (peSt₁.map Prod.fst ++ peSt₂.map Prod.fst))

theorem peCompare_correct (peSt₁ peSt₂ : PeState) (V : String) :
    peLookup peSt₁ V = peLookup peSt₂ V ↔ V ∉ peCompare peSt₁ peSt₂ := by
  unfold peCompare
  rw [← peUnique_correct, List.mem_filter]
  constructor
  · -- ->
    intro heq ⟨_, h⟩
    unfold peDisagreeAt at h
    rw [heq] at h
    cases hl : peLookup peSt₂ V <;> rw [hl] at h
    · cases h
    · simp only [beq_self_eq_true, Bool.not_true] at h
      cases h
  · -- <-
    intro hn
    have hagree : peDisagreeAt peSt₁ peSt₂ V = false := by
      -- 단언의 증명
      cases hd : peDisagreeAt peSt₁ peSt₂ V
      · rfl
      · exfalso
        apply hn
        exact ⟨peDisagreeAt_domain peSt₁ peSt₂ V hd.symm, hd⟩
    unfold peDisagreeAt at hagree
    cases h₁ : peLookup peSt₁ V <;> cases h₂ : peLookup peSt₂ V <;>
      simp only [h₁, h₂] at hagree
    · rfl
    · cases hagree
    · cases hagree
    · simp only [Bool.not_eq_false', beq_iff_eq] at hagree
      rw [hagree]
```,
  "pe_removes": ```lean
def peRemoves (peSt : PeState) (ids : List String) : PeState :=
  match ids with
  | [] => peSt
  | V :: ids => peRemove (peRemoves peSt ids) V

theorem peRemoves_correct (peSt : PeState) (ids : List String) (V : String) :
    peLookup (peRemoves peSt ids) V =
      if inb (· == ·) V ids then none else peLookup peSt V := by
  induction ids with
  | nil => rfl
  | cons V' ids ih =>
    simp only [peRemoves, inb]
    rw [peRemove_correct, ih]
    compare V' V
    · simp only [↓reduceIte, beq_self_eq_true, Bool.true_or]
    · simp only [heq, ↓reduceIte, false_eqb_string V V' (Ne.symm heq),
        Bool.false_or]

theorem peCompare_removes (peSt₁ peSt₂ : PeState) (V : String) :
    peLookup (peRemoves peSt₁ (peCompare peSt₁ peSt₂)) V =
      peLookup (peRemoves peSt₂ (peCompare peSt₁ peSt₂)) V := by
  rw [peRemoves_correct, peRemoves_correct]
  have h := inbP _ _ eqb_spec V (peCompare peSt₁ peSt₂)
  cases hb : inb (· == ·) V (peCompare peSt₁ peSt₂) <;> rw [hb] at h
  · simp only [Bool.false_eq_true, ↓reduceIte]
    exact (peCompare_correct peSt₁ peSt₂ V).mpr h
  · rfl

theorem peCompare_update (peSt₁ peSt₂ : PeState) (st : State) :
    peUpdate st (peRemoves peSt₁ (peCompare peSt₁ peSt₂)) =
      peUpdate st (peRemoves peSt₂ (peCompare peSt₁ peSt₂)) := by
  ext V
  rw [peUpdate_correct, peUpdate_correct, peCompare_removes]
```,
  "assign": ```lean
def assign (peSt : PeState) (ids : List String) : Com :=
  match ids with
  | [] => imp { skip }
  | V :: ids =>
    match peLookup peSt V with
    | some n => imp { ~(assign peSt ids); ~(.asgn V (.num n)) }
    | none => assign peSt ids
```,
  "assigned": ```lean
def assigned (peSt : PeState) (ids : List String) (st : State) : State :=
  { inner := fun (V : String) =>
      if inb (· == ·) V ids then
        match peLookup peSt V with
        | some n => n
        | none => st[V]
      else st[V] }

theorem assign_removes (peSt : PeState) (ids : List String) (st : State) :
    peUpdate st peSt = peUpdate (assigned peSt ids st) (peRemoves peSt ids) := by
  ext V
  rw [peUpdate_correct, peUpdate_correct, peRemoves_correct]
  simp only [assigned, TotalMap.getElem_def, TotalMap.get_def]
  cases inb (· == ·) V ids <;> cases peLookup peSt V <;> rfl

theorem ceval_extensionality (c : Com) (st st₁ st₂ : State)
    (h : st =[ c ]=> st₁) (heq : ∀ V : String, st₁[V] = st₂[V]) : st =[ c ]=> st₂ := by
  have h₁₂ : st₁ = st₂ := TotalMap.ext heq
  rw [← h₁₂]
  exact h

theorem eval_assign (peSt : PeState) (ids : List String) (st : State) :
    st =[ ~(assign peSt ids) ]=> assigned peSt ids st := by
  induction ids with
  | nil =>
    apply ceval_extensionality _ _ _ _ .skip
    intro V
    rfl
  | cons V ids ih =>
    simp only [assign]
    cases hl : peLookup peSt V with
    | some n =>
      apply Com.EvalR.seq ih
      apply ceval_extensionality _ _ _ _ (.asgn rfl)
      intro V₀
      rw [TotalMap.update_apply]
      simp only [Aexp.eval_num, assigned, TotalMap.getElem_def,
        TotalMap.get_def, inb]
      compare V V₀
      · -- 같음
        simp only [beq_self_eq_true, Bool.cond_true, Bool.true_or,
          ↓reduceIte, hl]
      · -- 같지 않음
        simp only [false_eqb_string V V₀ heq,
          false_eqb_string V₀ V (Ne.symm heq), Bool.cond_false,
          Bool.false_or]
    | none =>
      apply ceval_extensionality _ _ _ _ ih
      intro V₀
      simp only [assigned, TotalMap.getElem_def, TotalMap.get_def, inb]
      compare V V₀
      · -- 같음
        simp only [hl, beq_self_eq_true, Bool.true_or, ↓reduceIte]
        cases inb (· == ·) V ids <;> rfl
      · -- 같지 않음
        simp only [false_eqb_string V₀ V (Ne.symm heq), Bool.false_or]
```,
  // 부분 평가 관계
  "pe_com": ```lean
section
set_option hygiene false in
local notation:40 c:71 " / " st:71 " ==> " c':71 " / " st':71 =>
  PeCom c st c' st'

inductive PeCom : Com → PeState → Com → PeState → Prop where
  | skip {peSt : PeState} :
      imp { skip } / peSt ==> imp { skip } / peSt
  | asgnStatic {peSt : PeState} {a₁ : Aexp} {n₁ : Nat} {l : String}
      (h : peAexp peSt a₁ = .num n₁) :
      imp { l := a₁ } / peSt ==> imp { skip } / peAdd peSt l n₁
  | asgnDynamic {peSt : PeState} {a₁ a₁' : Aexp} {l : String}
      (h : peAexp peSt a₁ = a₁')
      (hn : ∀ n : Nat, a₁' ≠ .num n) :
      imp { l := a₁ } / peSt ==> imp { l := a₁' } / peRemove peSt l
  | seq {peSt peSt' peSt'' : PeState} {c₁ c₂ c₁' c₂' : Com}
      (h₁ : c₁ / peSt ==> c₁' / peSt')
      (h₂ : c₂ / peSt' ==> c₂' / peSt'') :
      imp { c₁; c₂ } / peSt ==> imp { c₁'; c₂' } / peSt''
  | ifTrue {peSt peSt' : PeState} {b₁ : Bexp} {c₁ c₂ c₁' : Com}
      (hb : peBexp peSt b₁ = bexp { true })
      (h : c₁ / peSt ==> c₁' / peSt') :
      imp { if (b₁) { c₁ } else { c₂ } } / peSt ==> c₁' / peSt'
  | ifFalse {peSt peSt' : PeState} {b₁ : Bexp} {c₁ c₂ c₂' : Com}
      (hb : peBexp peSt b₁ = bexp { false })
      (h : c₂ / peSt ==> c₂' / peSt') :
      imp { if (b₁) { c₁ } else { c₂ } } / peSt ==> c₂' / peSt'
  | ifDynamic {peSt peSt₁ peSt₂ : PeState} {b₁ : Bexp} {c₁ c₂ c₁' c₂' : Com}
      (hnt : peBexp peSt b₁ ≠ bexp { true })
      (hnf : peBexp peSt b₁ ≠ bexp { false })
      (h₁ : c₁ / peSt ==> c₁' / peSt₁)
      (h₂ : c₂ / peSt ==> c₂' / peSt₂) :
      imp { if (b₁) { c₁ } else { c₂ } } / peSt
        ==> imp {
              if (~(peBexp peSt b₁)) {
                c₁'; ~(assign peSt₁ (peCompare peSt₁ peSt₂))
              } else {
                c₂'; ~(assign peSt₂ (peCompare peSt₁ peSt₂))
              }
            }
          / peRemoves peSt₁ (peCompare peSt₁ peSt₂)
end

scoped notation:40 c:71 " / " st:71 " ==> " c':71 " / " st':71 =>
  PeCom c st c' st'
```,
  // 예제
  "예제 1": [
아래는 부분 평가기를 사용하는 몇 가지 예입니다. `PeCom` 관계를 자동 부분 평가에 실제로 쓸 수 있게 하려면 Lean에서 자동화 택틱을 더 정의해야 할 것입니다. 그렇게 하는 것이 어렵지는 않지만 여기서는 필요하지 않습니다. 다만 세 번째 예처럼 잔여 명령과 최종 부분 상태가 계산을 거쳐야 정해지는 경우에는, 이 둘을 먼저 계산하고 나중에 주어진 것과 비교하게 해 주는 보조정리 `PeCom.of_eq`를 사용합니다.
],
  "pe_example1": ```lean
-- 잔여 명령과 최종 부분 상태를 먼저 계산하고 나중에 비교하게 해 주는
-- 보조정리입니다
theorem PeCom.of_eq {c c' c'' : Com} {peSt peSt' peSt'' : PeState}
    (h : c / peSt ==> c' / peSt') (hc : c' = c'') (hs : peSt' = peSt'') :
    c / peSt ==> c'' / peSt'' := by
  rw [← hc, ← hs]
  exact h

theorem pe_example1 :
    imp { X := 3; Y := Z * (X + X) } / []
      ==> imp { skip; Y := Z * 6 } / [(X, 3)] := by
  apply PeCom.seq
  · apply PeCom.asgnStatic
    rfl
  · apply PeCom.asgnDynamic
    · rfl
    · intro n h
      cases h

theorem pe_example2 :
    imp { X := 3; if (X ≤ 4) { X := 4 } else { skip } } / []
      ==> imp { skip; skip } / [(X, 4)] := by
  apply PeCom.seq
  · apply PeCom.asgnStatic
    rfl
  · apply PeCom.ifTrue
    · rfl
    · apply PeCom.asgnStatic
      rfl

theorem pe_example3 :
    imp {
      X := 3;
      if (Y ≤ 4) {
        Y := 4;
        if (X = Y) { Y := 999 } else { skip }
      } else { skip }
    } / []
      ==> imp {
            skip;
            if (Y ≤ 4) {
              ~(imp { skip; skip }); skip; Y := 4
            } else { skip; skip }
          } / [(X, 3)] := by
  apply PeCom.of_eq
  · apply PeCom.seq
    · apply PeCom.asgnStatic
      rfl
    · apply PeCom.ifDynamic
      · intro h
        cases h
      · intro h
        cases h
      · apply PeCom.seq
        · apply PeCom.asgnStatic
          rfl
        · apply PeCom.ifFalse
          · rfl
          · exact .skip
      · exact .skip
  · rfl
  · rfl
```,
  // 부분 평가의 정확성
  "pe_ceval": ```lean
inductive PeCeval (c' : Com) (peSt' : PeState) (st st'' : State) : Prop where
  | intro (st' : State) :
      (st =[ c' ]=> st') →
      peUpdate st' peSt' = st'' →
      PeCeval c' peSt' st st''

scoped notation:40 c':71 " / " peSt':71 " / " st:71 " ==> " st'':71 =>
  PeCeval c' peSt' st st''

theorem peCom_complete {c : Com} {peSt peSt' : PeState} {c' : Com}
    (hpe : c / peSt ==> c' / peSt') (st st'' : State)
    (heval : peUpdate st peSt =[ c ]=> st'') :
    c' / peSt' / st ==> st'' := by
  induction hpe generalizing st st'' with
  | skip =>
    cases heval
    exact .intro st .skip rfl
  | asgnStatic h =>
    cases heval with
    | asgn ha =>
      refine .intro st .skip ?_
      rw [← peUpdate_update_add, ← ha, peAexp_correct, h, Aexp.eval_num]
  | asgnDynamic h hn =>
    cases heval with
    | asgn ha =>
      refine .intro _ (Com.EvalR.asgn rfl) ?_
      rw [← peUpdate_update_remove, ← ha, peAexp_correct, h]
  | seq h₁ h₂ ih₁ ih₂ =>
    cases heval with
    | seq e₁ e₂ =>
      obtain ⟨st₁, hc₁, hst₁⟩ := ih₁ _ _ e₁
      subst hst₁
      obtain ⟨st₂, hc₂, hst₂⟩ := ih₂ _ _ e₂
      exact .intro st₂ (.seq hc₁ hc₂) hst₂
  | ifTrue hb h ih =>
    cases heval with
    | ifTrue hb' e => exact ih _ _ e
    | ifFalse hb' e =>
      rw [peBexp_correct, hb] at hb'
      cases hb'
  | ifFalse hb h ih =>
    cases heval with
    | ifTrue hb' e =>
      rw [peBexp_correct, hb] at hb'
      cases hb'
    | ifFalse hb' e => exact ih _ _ e
  | ifDynamic hnt hnf h₁ h₂ ih₁ ih₂ =>
    cases heval with
    | ifTrue hb e =>
      obtain ⟨st', hc, hst'⟩ := ih₁ _ _ e
      refine .intro _ (.ifTrue ?_ (.seq hc (eval_assign _ _ _))) ?_
      · rw [← peBexp_correct]
        exact hb
      · rw [← assign_removes]
        exact hst'
    | ifFalse hb e =>
      obtain ⟨st', hc, hst'⟩ := ih₂ _ _ e
      refine .intro _ (.ifFalse ?_ (.seq hc (eval_assign _ _ _))) ?_
      · rw [← peBexp_correct]
        exact hb
      · rw [peCompare_update, ← assign_removes]
        exact hst'

theorem peCom_sound {c : Com} {peSt peSt' : PeState} {c' : Com}
    (hpe : c / peSt ==> c' / peSt') (st st'' : State)
    (heval : c' / peSt' / st ==> st'') :
    peUpdate st peSt =[ c ]=> st'' := by
  obtain ⟨st', heval, heq⟩ := heval
  subst heq
  induction hpe generalizing st st' with
  | skip =>
    cases heval
    exact .skip
  | asgnStatic h =>
    cases heval
    rw [← peUpdate_update_add]
    apply Com.EvalR.asgn
    rw [peAexp_correct, h, Aexp.eval_num]
  | asgnDynamic h hn =>
    cases heval with
    | asgn ha =>
      rw [← peUpdate_update_remove]
      apply Com.EvalR.asgn
      rw [peAexp_correct, h, ha]
  | seq h₁ h₂ ih₁ ih₂ =>
    cases heval with
    | seq e₁ e₂ => exact .seq (ih₁ _ _ e₁) (ih₂ _ _ e₂)
  | ifTrue hb h ih =>
    apply Com.EvalR.ifTrue
    · rw [peBexp_correct, hb, Bexp.eval_bool]
    · exact ih _ _ heval
  | ifFalse hb h ih =>
    apply Com.EvalR.ifFalse
    · rw [peBexp_correct, hb, Bexp.eval_bool]
    · exact ih _ _ heval
  | ifDynamic hnt hnf h₁ h₂ ih₁ ih₂ =>
    cases heval with
    | ifTrue hb e =>
      cases e with
      | seq e₁ e₂ =>
        have h := ceval_deterministic e₂ (eval_assign _ _ _)
        subst h
        rw [← assign_removes]
        apply Com.EvalR.ifTrue
        · rw [peBexp_correct]
          exact hb
        · exact ih₁ _ _ e₁
    | ifFalse hb e =>
      cases e with
      | seq e₁ e₂ =>
        have h := ceval_deterministic e₂ (eval_assign _ _ _)
        subst h
        rw [peCompare_update, ← assign_removes]
        apply Com.EvalR.ifFalse
        · rw [peBexp_correct]
          exact hb
        · exact ih₂ _ _ e₁
```,
  "pe_com_correct": ```lean
theorem peCom_correct {c : Com} {peSt peSt' : PeState} {c' : Com}
    (h : c / peSt ==> c' / peSt') (st st'' : State) :
    (peUpdate st peSt =[ c ]=> st'') ↔ (c' / peSt' / st ==> st'') := by
  constructor
  · -- ->
    exact peCom_complete h st st''
  · -- <-
    exact peCom_sound h st st''
```,
  // 루프의 부분 평가
  "루프의 부분 평가 1": code-role("display")[```lean
while (1 ≤ X) {
  Y := Y * Y;
  X := X - 1
}
```],
  "루프의 부분 평가 2": code-role("display")[```lean
Y := Y * Y;
Y := Y * Y;
Y := Y * Y
```],
  "루프의 부분 평가 3": code-role("display")[```lean
X := 0;
while (1 ≤ Y) {
  Y := Y - 1;
  X := 1 - X
}
```],
  "루프의 부분 평가 4": code-role("display")[```lean
while (1 ≤ Y) {
  Y := Y - 1;
  if (1 ≤ Y) {
    Y := Y - 1
  } else {
    X := 1; EXIT
  }
};
X := 0
```],
  "루프의 부분 평가 5": ```lean
namespace Loop

section
set_option hygiene false in
local notation:40 c:71 " / " st:71 " ==> " c':71 " / " st':71 " / " c'':71 =>
  PeCom c st c' st' c''

inductive PeCom : Com → PeState → Com → PeState → Com → Prop where
  | skip {peSt : PeState} :
      imp { skip } / peSt ==> imp { skip } / peSt / imp { skip }
  | asgnStatic {peSt : PeState} {a₁ : Aexp} {n₁ : Nat} {l : String}
      (h : peAexp peSt a₁ = .num n₁) :
      imp { l := a₁ } / peSt ==> imp { skip } / peAdd peSt l n₁ / imp { skip }
  | asgnDynamic {peSt : PeState} {a₁ a₁' : Aexp} {l : String}
      (h : peAexp peSt a₁ = a₁')
      (hn : ∀ n : Nat, a₁' ≠ .num n) :
      imp { l := a₁ } / peSt ==> imp { l := a₁' } / peRemove peSt l / imp { skip }
  | seq {peSt peSt' peSt'' : PeState} {c₁ c₂ c₁' c₂' c'' : Com}
      (h₁ : c₁ / peSt ==> c₁' / peSt' / imp { skip })
      (h₂ : c₂ / peSt' ==> c₂' / peSt'' / c'') :
      imp { c₁; c₂ } / peSt ==> imp { c₁'; c₂' } / peSt'' / c''
  | ifTrue {peSt peSt' : PeState} {b₁ : Bexp} {c₁ c₂ c₁' c'' : Com}
      (hb : peBexp peSt b₁ = bexp { true })
      (h : c₁ / peSt ==> c₁' / peSt' / c'') :
      imp { if (b₁) { c₁ } else { c₂ } } / peSt ==> c₁' / peSt' / c''
  | ifFalse {peSt peSt' : PeState} {b₁ : Bexp} {c₁ c₂ c₂' c'' : Com}
      (hb : peBexp peSt b₁ = bexp { false })
      (h : c₂ / peSt ==> c₂' / peSt' / c'') :
      imp { if (b₁) { c₁ } else { c₂ } } / peSt ==> c₂' / peSt' / c''
  | ifDynamic {peSt peSt₁ peSt₂ : PeState} {b₁ : Bexp} {c₁ c₂ c₁' c₂' c'' : Com}
      (hnt : peBexp peSt b₁ ≠ bexp { true })
      (hnf : peBexp peSt b₁ ≠ bexp { false })
      (h₁ : c₁ / peSt ==> c₁' / peSt₁ / c'')
      (h₂ : c₂ / peSt ==> c₂' / peSt₂ / c'') :
      imp { if (b₁) { c₁ } else { c₂ } } / peSt
        ==> imp {
              if (~(peBexp peSt b₁)) {
                c₁'; ~(assign peSt₁ (peCompare peSt₁ peSt₂))
              } else {
                c₂'; ~(assign peSt₂ (peCompare peSt₁ peSt₂))
              }
            }
          / peRemoves peSt₁ (peCompare peSt₁ peSt₂)
          / c''
  | whileFalse {peSt : PeState} {b₁ : Bexp} {c₁ : Com}
      (hb : peBexp peSt b₁ = bexp { false }) :
      imp { while (b₁) { c₁ } } / peSt ==> imp { skip } / peSt / imp { skip }
  | whileTrue {peSt peSt' peSt'' : PeState} {b₁ : Bexp} {c₁ c₁' c₂' c₂'' : Com}
      (hb : peBexp peSt b₁ = bexp { true })
      (h₁ : c₁ / peSt ==> c₁' / peSt' / imp { skip })
      (h₂ : imp { while (b₁) { c₁ } } / peSt' ==> c₂' / peSt'' / c₂'')
      (hne : peCompare peSt peSt'' ≠ []) :
      imp { while (b₁) { c₁ } } / peSt ==> imp { c₁'; c₂' } / peSt'' / c₂''
  | whileDynamic {peSt peSt' peSt'' : PeState} {b₁ : Bexp}
      {c₁ c₁' c₂' c₂'' : Com}
      (hnf : peBexp peSt b₁ ≠ bexp { false })
      (hnt : peBexp peSt b₁ ≠ bexp { true })
      (h₁ : c₁ / peSt ==> c₁' / peSt' / imp { skip })
      (h₂ : imp { while (b₁) { c₁ } } / peSt' ==> c₂' / peSt'' / c₂'')
      (hne : peCompare peSt peSt'' ≠ [])
      (hc₂'' : c₂'' = imp { skip } ∨ c₂'' = imp { while (b₁) { c₁ } }) :
      imp { while (b₁) { c₁ } } / peSt
        ==> imp {
              if (~(peBexp peSt b₁)) {
                c₁'; c₂'; ~(assign peSt'' (peCompare peSt peSt''))
              } else {
                ~(assign peSt (peCompare peSt peSt''))
              }
            }
          / peRemoves peSt (peCompare peSt peSt'')
          / c₂''
  | whileFixedEnd {peSt : PeState} {b₁ : Bexp} {c₁ : Com}
      (hnf : peBexp peSt b₁ ≠ bexp { false }) :
      imp { while (b₁) { c₁ } } / peSt
        ==> imp { skip } / peSt / imp { while (b₁) { c₁ } }
  | whileFixedLoop {peSt peSt' peSt'' : PeState} {b₁ : Bexp} {c₁ c₁' c₂' : Com}
      (hb : peBexp peSt b₁ = bexp { true })
      (h₁ : c₁ / peSt ==> c₁' / peSt' / imp { skip })
      (h₂ : imp { while (b₁) { c₁ } } / peSt'
        ==> c₂' / peSt'' / imp { while (b₁) { c₁ } })
      (heq : peCompare peSt peSt'' = []) :
      imp { while (b₁) { c₁ } } / peSt
        ==> imp { while (true) { skip } } / peSt / imp { skip }
      -- 무한 루프가 있으므로, 사실은 프로그램의
      -- 나머지 부분을 버리기 시작해야 합니다:
      -- imp { while (b₁) { c₁ } } / peSt
      -- ==> imp { skip } / peSt / imp { while (true) { skip } }
  | whileFixed {peSt peSt' peSt'' : PeState} {b₁ : Bexp} {c₁ c₁' c₂' : Com}
      (hnf : peBexp peSt b₁ ≠ bexp { false })
      (hnt : peBexp peSt b₁ ≠ bexp { true })
      (h₁ : c₁ / peSt ==> c₁' / peSt' / imp { skip })
      (h₂ : imp { while (b₁) { c₁ } } / peSt'
        ==> c₂' / peSt'' / imp { while (b₁) { c₁ } })
      (heq : peCompare peSt peSt'' = []) :
      imp { while (b₁) { c₁ } } / peSt
        ==> imp { while (~(peBexp peSt b₁)) { c₁'; c₂' } } / peSt / imp { skip }
end

scoped notation:40 c:71 " / " st:71 " ==> " c':71 " / " st':71 " / " c'':71 =>
  PeCom c st c' st' c''
```,
  // 예제 (2)
  "step": ```lean
-- 루프의 부분 평가를 한 걸음 진행하는 택틱
scoped macro "step " i:ident : tactic => `(tactic|
  (apply $i <;>
    (try first
      | rfl
      | (intro h; cases h; done)
      | (left; rfl)) <;>
    repeat (first
      | apply PeCom.seq
      | (apply PeCom.asgnStatic; rfl)
      | (apply PeCom.asgnDynamic; rfl; intro n h; cases h))))

-- 잔여 명령과 최종 부분 상태를 먼저 계산하고 나중에 비교하게 해 주는
-- 보조정리입니다
theorem PeCom.of_eq {c c' c'' c₀ : Com} {peSt peSt' peSt'' : PeState}
    (h : c / peSt ==> c' / peSt' / c₀) (hc : c' = c'') (hs : peSt' = peSt'') :
    c / peSt ==> c'' / peSt'' / c₀ := by
  rw [← hc, ← hs]
  exact h

def squareLoop : Com := imp {
  while (1 ≤ X) {
    Y := Y * Y;
    X := X - 1
  }
}

theorem pe_loop_example1 :
    squareLoop / []
      ==> imp {
            while (1 ≤ X) {
              ~(imp { Y := Y * Y; X := X - 1 }); skip
            }
          } / [] / imp { skip } := by
  apply PeCom.of_eq
  step PeCom.whileFixed
  step PeCom.whileFixedEnd
  rfl
  rfl
  rfl

theorem pe_loop_example2 :
    imp { X := 3; ~squareLoop } / []
      ==> imp {
            skip;
            ~(imp { Y := Y * Y; skip });
            ~(imp { Y := Y * Y; skip });
            ~(imp { Y := Y * Y; skip });
            skip
          } / [(X, 0)] / imp { skip } := by
  apply PeCom.of_eq
  apply PeCom.seq
  apply PeCom.asgnStatic
  rfl
  step PeCom.whileTrue
  step PeCom.whileTrue
  step PeCom.whileTrue
  step PeCom.whileFalse
  intro h; cases h
  intro h; cases h
  intro h; cases h
  rfl
  rfl

theorem pe_loop_example3 :
    imp { Z := 3; ~subtract_slowly } / []
      ==> imp {
            skip;
            if (X ≠ 0) {
              ~(imp { skip; X := X - 1 });
              if (X ≠ 0) {
                ~(imp { skip; X := X - 1 });
                if (X ≠ 0) {
                  ~(imp { skip; X := X - 1 });
                  while (X ≠ 0) {
                    ~(imp { skip; X := X - 1 }); skip
                  };
                  skip; Z := 0
                } else { skip; Z := 1 }; skip
              } else { skip; Z := 2 }; skip
            } else { skip; Z := 3 }
          } / [] / imp { skip } := by
  apply PeCom.of_eq
  apply PeCom.seq
  apply PeCom.asgnStatic
  rfl
  step PeCom.whileDynamic
  step PeCom.whileDynamic
  step PeCom.whileDynamic
  step PeCom.whileFixed
  step PeCom.whileFixedEnd
  rfl
  intro h; cases h
  intro h; cases h
  intro h; cases h
  rfl
  rfl

theorem pe_loop_example4 :
    imp {
      X := 0;
      while (X ≤ 2) {
        X := 1 - X
      }
    } / [] ==> imp { skip; while (true) { skip } } / [(X, 0)] / imp { skip } := by
  apply PeCom.of_eq
  apply PeCom.seq
  apply PeCom.asgnStatic
  rfl
  step PeCom.whileFixedLoop
  step PeCom.whileTrue
  step PeCom.whileFixedEnd
  intro h; cases h
  rfl
  rfl
  rfl
```,
  // 정확성
  "ceval_count": ```lean
section
set_option hygiene false in
local notation:40 c:71 " / " st:71 " ==> " st':71 " # " n:71 =>
  CevalCount c st st' n

inductive CevalCount : Com → State → State → Nat → Prop where
  | skip {st : State} :
      imp { skip } / st ==> st # 0
  | asgn {st : State} {a₁ : Aexp} {n : Nat} {l : String}
      (h : a₁.eval st = n) :
      imp { l := a₁ } / st ==> (l →ₜ n ; st) # 0
  | seq {c₁ c₂ : Com} {st st' st'' : State} {n₁ n₂ : Nat}
      (h₁ : c₁ / st ==> st' # n₁)
      (h₂ : c₂ / st' ==> st'' # n₂) :
      imp { c₁; c₂ } / st ==> st'' # (n₁ + n₂)
  | ifTrue {st st' : State} {b₁ : Bexp} {c₁ c₂ : Com} {n : Nat}
      (hb : b₁.eval st = true)
      (h : c₁ / st ==> st' # n) :
      imp { if (b₁) { c₁ } else { c₂ } } / st ==> st' # n
  | ifFalse {st st' : State} {b₁ : Bexp} {c₁ c₂ : Com} {n : Nat}
      (hb : b₁.eval st = false)
      (h : c₂ / st ==> st' # n) :
      imp { if (b₁) { c₁ } else { c₂ } } / st ==> st' # n
  | whileFalse {b₁ : Bexp} {st : State} {c₁ : Com}
      (hb : b₁.eval st = false) :
      imp { while (b₁) { c₁ } } / st ==> st # 0
  | whileTrue {st st' st'' : State} {b₁ : Bexp} {c₁ : Com} {n₁ n₂ : Nat}
      (hb : b₁.eval st = true)
      (h₁ : c₁ / st ==> st' # n₁)
      (h₂ : imp { while (b₁) { c₁ } } / st' ==> st'' # n₂) :
      imp { while (b₁) { c₁ } } / st ==> st'' # (n₁ + n₂ + 1)
end

scoped notation:40 c:71 " / " st:71 " ==> " st':71 " # " n:71 =>
  CevalCount c st st' n

theorem cevalCount_complete {c : Com} {st st' : State}
    (heval : st =[ c ]=> st') : ∃ n, c / st ==> st' # n := by
  induction heval with
  | skip => exact ⟨0, .skip⟩
  | asgn h => exact ⟨0, .asgn h⟩
  | seq _ _ ih₁ ih₂ =>
    obtain ⟨n₁, h₁⟩ := ih₁
    obtain ⟨n₂, h₂⟩ := ih₂
    exact ⟨n₁ + n₂, .seq h₁ h₂⟩
  | ifTrue hb _ ih =>
    obtain ⟨n, h⟩ := ih
    exact ⟨n, .ifTrue hb h⟩
  | ifFalse hb _ ih =>
    obtain ⟨n, h⟩ := ih
    exact ⟨n, .ifFalse hb h⟩
  | whileFalse hb => exact ⟨0, .whileFalse hb⟩
  | whileTrue hb _ _ ih₁ ih₂ =>
    obtain ⟨n₁, h₁⟩ := ih₁
    obtain ⟨n₂, h₂⟩ := ih₂
    exact ⟨n₁ + n₂ + 1, .whileTrue hb h₁ h₂⟩

theorem cevalCount_sound {c : Com} {st st' : State} {n : Nat}
    (heval : c / st ==> st' # n) : st =[ c ]=> st' := by
  induction heval with
  | skip => exact .skip
  | asgn h => exact .asgn h
  | seq _ _ ih₁ ih₂ => exact .seq ih₁ ih₂
  | ifTrue hb _ ih => exact .ifTrue hb ih
  | ifFalse hb _ ih => exact .ifFalse hb ih
  | whileFalse hb => exact .whileFalse hb
  | whileTrue hb _ _ ih₁ ih₂ => exact .whileTrue hb ih₁ ih₂

theorem peCompare_nil_lookup (peSt₁ peSt₂ : PeState)
    (h : peCompare peSt₁ peSt₂ = []) (V : String) :
    peLookup peSt₁ V = peLookup peSt₂ V := by
  apply (peCompare_correct peSt₁ peSt₂ V).mpr
  rw [h]
  intro h₀
  cases h₀

theorem peCompare_nil_update (peSt₁ peSt₂ : PeState)
    (h : peCompare peSt₁ peSt₂ = []) (st : State) :
    peUpdate st peSt₁ = peUpdate st peSt₂ := by
  ext V
  rw [peUpdate_correct, peUpdate_correct, peCompare_nil_lookup peSt₁ peSt₂ h V]

inductive PeCevalCount (c' : Com) (peSt' : PeState) (c'' : Com)
    (st st'' : State) (n : Nat) : Prop where
  | intro (st' : State) (n' : Nat) :
      (st =[ c' ]=> st') →
      (c'' / peUpdate st' peSt' ==> st'' # n') →
      n' ≤ n →
      PeCevalCount c' peSt' c'' st st'' n

scoped notation:40 c':71 " / " peSt':71 " / " c'':71 " / " st:71 " ==> " st'':71
    " # " n:71 => PeCevalCount c' peSt' c'' st st'' n

theorem peCevalCount_le {c' : Com} {peSt' : PeState} {c'' : Com}
    {st st'' : State} {n n' : Nat} (hle : n' ≤ n)
    (h : c' / peSt' / c'' / st ==> st'' # n') :
    c' / peSt' / c'' / st ==> st'' # n := by
  obtain ⟨st', n'', h₁, h₂, h₃⟩ := h
  exact .intro st' n'' h₁ h₂ (by lia)

theorem peCom_complete {c : Com} {peSt peSt' : PeState} {c' c'' : Com}
    (hpe : c / peSt ==> c' / peSt' / c'') (st st'' : State) (n : Nat)
    (heval : c / peUpdate st peSt ==> st'' # n) :
    c' / peSt' / c'' / st ==> st'' # n := by
  induction hpe generalizing st st'' n with
  | skip =>
    cases heval
    exact .intro st 0 .skip .skip (Nat.le_refl 0)
  | asgnStatic h =>
    cases heval with
    | asgn ha =>
      refine .intro st 0 .skip ?_ (Nat.le_refl 0)
      rw [← peUpdate_update_add, ← ha, peAexp_correct, h, Aexp.eval_num]
      exact .skip
  | asgnDynamic h hn =>
    cases heval with
    | asgn ha =>
      refine .intro _ 0 (Com.EvalR.asgn rfl) ?_ (Nat.le_refl 0)
      rw [← peUpdate_update_remove, ← ha, peAexp_correct, h]
      exact .skip
  | seq h₁ h₂ ih₁ ih₂ =>
    cases heval with
    | seq e₁ e₂ =>
      obtain ⟨st₁, n₁, hc₁, hskip, hle₁⟩ := ih₁ _ _ _ e₁
      cases hskip
      obtain ⟨st₂, n₂, hc₂, hrest, hle₂⟩ := ih₂ _ _ _ e₂
      exact .intro st₂ n₂ (.seq hc₁ hc₂) hrest (by lia)
  | ifTrue hb h ih =>
    cases heval with
    | ifTrue hb' e => exact ih _ _ _ e
    | ifFalse hb' e =>
      rw [peBexp_correct, hb] at hb'
      cases hb'
  | ifFalse hb h ih =>
    cases heval with
    | ifTrue hb' e =>
      rw [peBexp_correct, hb] at hb'
      cases hb'
    | ifFalse hb' e => exact ih _ _ _ e
  | ifDynamic hnt hnf h₁ h₂ ih₁ ih₂ =>
    cases heval with
    | ifTrue hb e =>
      obtain ⟨st', n', hc, hrest, hle⟩ := ih₁ _ _ _ e
      refine .intro _ n' (.ifTrue ?_ (.seq hc (eval_assign _ _ _))) ?_ hle
      · rw [← peBexp_correct]
        exact hb
      · rw [← assign_removes]
        exact hrest
    | ifFalse hb e =>
      obtain ⟨st', n', hc, hrest, hle⟩ := ih₂ _ _ _ e
      refine .intro _ n' (.ifFalse ?_ (.seq hc (eval_assign _ _ _))) ?_ hle
      · rw [← peBexp_correct]
        exact hb
      · rw [peCompare_update, ← assign_removes]
        exact hrest
  | whileFalse hb =>
    cases heval with
    | whileFalse hb' => exact .intro st 0 .skip .skip (Nat.le_refl 0)
    | whileTrue hb' e₁ e₂ =>
      rw [peBexp_correct, hb] at hb'
      cases hb'
  | whileTrue hb h₁ h₂ hne ih₁ ih₂ =>
    cases heval with
    | whileFalse hb' =>
      rw [peBexp_correct, hb] at hb'
      cases hb'
    | whileTrue hb' e₁ e₂ =>
      obtain ⟨st₁, n₁, hc₁, hskip, hle₁⟩ := ih₁ _ _ _ e₁
      cases hskip
      obtain ⟨st₂, n₂, hc₂, hrest, hle₂⟩ := ih₂ _ _ _ e₂
      exact .intro st₂ n₂ (.seq hc₁ hc₂) hrest (by lia)
  | whileDynamic hnf hnt h₁ h₂ hne hc₂'' ih₁ ih₂ =>
    cases heval with
    | whileFalse hb =>
      refine .intro _ 0 (.ifFalse ?_ (eval_assign _ _ _)) ?_ (Nat.le_refl 0)
      · rw [← peBexp_correct]
        exact hb
      · rw [← assign_removes]
        rcases hc₂'' with hc₂'' | hc₂'' <;> rw [hc₂'']
        · exact .skip
        · exact .whileFalse hb
    | whileTrue hb e₁ e₂ =>
      obtain ⟨st₁, n₁, hc₁, hskip, hle₁⟩ := ih₁ _ _ _ e₁
      cases hskip
      obtain ⟨st₂, n₂, hc₂, hrest, hle₂⟩ := ih₂ _ _ _ e₂
      refine .intro _ n₂
        (.ifTrue ?_ (.seq hc₁ (.seq hc₂ (eval_assign _ _ _)))) ?_ (by lia)
      · rw [← peBexp_correct]
        exact hb
      · rw [peCompare_update, ← assign_removes]
        exact hrest
  | whileFixedEnd hnf =>
    exact .intro st n .skip heval (Nat.le_refl n)
  | whileFixedLoop hb h₁ h₂ heq ih₁ ih₂ =>
    exfalso
    induction n using Nat.strongRecOn generalizing st with
    | ind n ihn =>
      cases heval with
      | whileFalse hb' =>
        rw [peBexp_correct, hb] at hb'
        cases hb'
      | whileTrue hb' e₁ e₂ =>
        obtain ⟨st₁, n₁, hc₁, hskip, hle₁⟩ := ih₁ _ _ _ e₁
        cases hskip
        obtain ⟨st₂, n₂, hc₂, hrest, hle₂⟩ := ih₂ _ _ _ e₂
        rw [← peCompare_nil_update _ _ heq] at hrest
        exact ihn n₂ (by lia) _ hrest
  | whileFixed hnf hnt h₁ h₂ heq ih₁ ih₂ =>
    induction n using Nat.strongRecOn generalizing st with
    | ind n ihn =>
      cases heval with
      | whileFalse hb =>
        rw [peBexp_correct] at hb
        exact .intro _ 0 (.whileFalse hb) .skip (Nat.zero_le _)
      | whileTrue hb e₁ e₂ =>
        rw [peBexp_correct] at hb
        obtain ⟨st₁, n₁, hc₁, hskip, hle₁⟩ := ih₁ _ _ _ e₁
        cases hskip
        obtain ⟨st₂, n₂, hc₂, hrest, hle₂⟩ := ih₂ _ _ _ e₂
        rw [← peCompare_nil_update _ _ heq] at hrest
        obtain ⟨st₃, n₃, hc₃, hrest', hle₃⟩ := ihn n₂ (by lia) _ hrest
        exact .intro st₃ n₃ (.whileTrue hb (.seq hc₁ hc₂) hc₃) hrest' (by lia)

theorem peCom_sound {c : Com} {peSt peSt' : PeState} {c' c'' : Com}
    (hpe : c / peSt ==> c' / peSt' / c'') (st st'' : State) (n : Nat)
    (heval : c' / peSt' / c'' / st ==> st'' # n) :
    peUpdate st peSt =[ c ]=> st'' := by
  obtain ⟨st', n', heval, heval', hle⟩ := heval
  clear hle
  induction hpe generalizing st st' st'' n' with
  | skip =>
    cases heval
    cases heval'
    exact .skip
  | asgnStatic h =>
    cases heval
    cases heval'
    rw [← peUpdate_update_add]
    apply Com.EvalR.asgn
    rw [peAexp_correct, h, Aexp.eval_num]
  | asgnDynamic h hn =>
    cases heval with
    | asgn ha =>
      cases heval'
      rw [← peUpdate_update_remove]
      apply Com.EvalR.asgn
      rw [peAexp_correct, h, ha]
  | seq h₁ h₂ ih₁ ih₂ =>
    cases heval with
    | seq e₁ e₂ => exact .seq (ih₁ _ _ _ _ e₁ .skip) (ih₂ _ _ _ _ e₂ heval')
  | ifTrue hb h ih =>
    apply Com.EvalR.ifTrue
    · rw [peBexp_correct, hb, Bexp.eval_bool]
    · exact ih _ _ _ _ heval heval'
  | ifFalse hb h ih =>
    apply Com.EvalR.ifFalse
    · rw [peBexp_correct, hb, Bexp.eval_bool]
    · exact ih _ _ _ _ heval heval'
  | ifDynamic hnt hnf h₁ h₂ ih₁ ih₂ =>
    cases heval with
    | ifTrue hb e =>
      cases e with
      | seq e₁ e₂ =>
        have h := ceval_deterministic e₂ (eval_assign _ _ _)
        subst h
        rw [← assign_removes] at heval'
        apply Com.EvalR.ifTrue
        · rw [peBexp_correct]
          exact hb
        · exact ih₁ _ _ _ _ e₁ heval'
    | ifFalse hb e =>
      cases e with
      | seq e₁ e₂ =>
        have h := ceval_deterministic e₂ (eval_assign _ _ _)
        subst h
        rw [peCompare_update, ← assign_removes] at heval'
        apply Com.EvalR.ifFalse
        · rw [peBexp_correct]
          exact hb
        · exact ih₂ _ _ _ _ e₁ heval'
  | whileFalse hb =>
    cases heval
    cases heval'
    apply Com.EvalR.whileFalse
    rw [peBexp_correct, hb, Bexp.eval_bool]
  | whileTrue hb h₁ h₂ hne ih₁ ih₂ =>
    cases heval with
    | seq e₁ e₂ =>
      apply Com.EvalR.whileTrue
      · rw [peBexp_correct, hb, Bexp.eval_bool]
      · exact ih₁ _ _ _ _ e₁ .skip
      · exact ih₂ _ _ _ _ e₂ heval'
  | whileDynamic hnf hnt h₁ h₂ hne hc₂'' ih₁ ih₂ =>
    cases heval with
    | ifTrue hb e =>
      cases e with
      | seq e₁ e₂₃ =>
        cases e₂₃ with
        | seq e₂ e₃ =>
          have h := ceval_deterministic e₃ (eval_assign _ _ _)
          subst h
          rw [peCompare_update, ← assign_removes] at heval'
          apply Com.EvalR.whileTrue
          · rw [peBexp_correct]
            exact hb
          · exact ih₁ _ _ _ _ e₁ .skip
          · exact ih₂ _ _ _ _ e₂ heval'
    | ifFalse hb e =>
      replace heval' := cevalCount_sound heval'
      have h := ceval_deterministic e (eval_assign _ _ _)
      subst h
      rw [← assign_removes] at heval'
      rcases hc₂'' with hc₂'' | hc₂'' <;> rw [hc₂''] at heval'
      · -- c₂'' = skip
        cases heval'
        apply Com.EvalR.whileFalse
        rw [peBexp_correct]
        exact hb
      · -- c₂'' = while (b₁) { c₁ }
        exact heval'
  | whileFixedEnd hnf =>
    cases heval
    exact cevalCount_sound heval'
  | whileFixedLoop hb h₁ h₂ heq ih₁ ih₂ =>
    exact absurd heval (loop_never_stops st st')
  | whileFixed hnf hnt h₁ h₂ heq ih₁ ih₂ =>
    cases heval'
    generalize hcw : imp { while (~(peBexp _ _)) { ~_; ~_ } } = cw at heval
    induction heval with
    | whileFalse hb =>
      cases hcw
      apply Com.EvalR.whileFalse
      rw [peBexp_correct]
      exact hb
    | whileTrue hb hc hloop _ ihloop =>
      cases hcw
      obtain ⟨m, hcount⟩ := cevalCount_complete (ihloop rfl)
      cases hc with
      | seq hc₁ hc₂ =>
        apply Com.EvalR.whileTrue
        · rw [peBexp_correct]
          exact hb
        · exact ih₁ _ _ _ _ hc₁ .skip
        · apply ih₂ _ _ _ m hc₂
          rw [← peCompare_nil_update _ _ heq]
          exact hcount
    | _ => cases hcw

theorem peCom_correct {c : Com} {peSt peSt' : PeState} {c' : Com}
    (h : c / peSt ==> c' / peSt' / imp { skip }) (st st'' : State) :
    (peUpdate st peSt =[ c ]=> st'') ↔
      (∃ st', (st =[ c' ]=> st') ∧ peUpdate st' peSt' = st'') := by
  constructor
  · -- ->
    intro heval
    obtain ⟨n, heval'⟩ := cevalCount_complete heval
    obtain ⟨st', n', hc, hskip, _⟩ := peCom_complete h st st'' n heval'
    cases hskip
    exact ⟨st', hc, rfl⟩
  · -- <-
    intro ⟨st', heval, heq⟩
    subst heq
    exact peCom_sound h st (peUpdate st' peSt') 0
      (.intro st' 0 heval .skip (Nat.le_refl 0))

end Loop
```,
  // 순서도 프로그램의 부분 평가
  // 기본 블록
  "block": ```lean
inductive Block (Label : Type) : Type where
  | goto : Label → Block Label
  | cond : Bexp → Label → Label → Block Label
  | assign : String → Aexp → Block Label → Block Label
```,
  "parity_label": ```lean
inductive ParityLabel : Type where
  | entry : ParityLabel
  | loop : ParityLabel
  | body : ParityLabel
  | done : ParityLabel
```,
  "parity_body": ```lean
def parityBody : Block ParityLabel :=
  .assign Y (aexp { Y - 1 })
    (.assign X (aexp { 1 - X })
      (.goto .loop))
```,
  "keval": ```lean
def keval {L : Type} (st : State) (k : Block L) : State × L :=
  match k with
  | .goto l => (st, l)
  | .cond b l₁ l₂ => (st, if b.eval st then l₁ else l₂)
  | .assign i a k => keval (i →ₜ a.eval st ; st) k

theorem keval_example :
    keval ∅ parityBody = ((X →ₜ 1 ; Y →ₜ 0), .loop) := by
  rfl
```,
  // 순서도 프로그램
  "program": ```lean
abbrev Program (L : Type) : Type := L → Option (Block L)

def parity : Program ParityLabel := fun l =>
  match l with
  | .entry => some (.assign X (.num 0) (.goto .loop))
  | .loop => some (.cond (bexp { 1 ≤ Y }) .body .done)
  | .body => some parityBody
  | .done => none -- 정지
```,
  "peval": ```lean
inductive Peval {L : Type} (p : Program L) : State → L → State → L → Prop where
  | none {st : State} {l : L}
      (h : p l = none) :
      Peval p st l st l
  | some {st : State} {l : L} {k : Block L} {st' : State} {l' : L}
      {st'' : State} {l'' : L}
      (h : p l = some k)
      (hk : keval st k = (st', l'))
      (hp : Peval p st' l' st'' l'') :
      Peval p st l st'' l''

theorem parity_eval : Peval parity ∅ .entry ∅ .done := by
  have hst : (X →ₜ 0 : State) = ∅ := by
    ext i
    rw [TotalMap.update_apply]
    cases X == i <;> rfl
  have h : Peval parity ∅ .entry (X →ₜ 0) .done := by
    apply Peval.some rfl rfl
    apply Peval.some rfl rfl
    apply Peval.none
    rfl
  rw [hst] at h
  exact h
```,
  // 기본 블록과 순서도 프로그램의 부분 평가
  "pe_block": ```lean
def peBlock {L : Type} (peSt : PeState) (k : Block L) : Block (PeState × L) :=
  match k with
  | .goto l => .goto (peSt, l)
  | .cond b l₁ l₂ =>
    match peBexp peSt b with
    | bexp { true } => .goto (peSt, l₁)
    | bexp { false } => .goto (peSt, l₂)
    | b' => .cond b' (peSt, l₁) (peSt, l₂)
  | .assign i a k =>
    match peAexp peSt a with
    | .num n => peBlock (peAdd peSt i n) k
    | a' => .assign i a' (peBlock (peRemove peSt i) k)

theorem peBlock_example :
    peBlock [(X, 0)] parityBody
      = .assign Y (aexp { Y - 1 }) (.goto ([(X, 1)], .loop)) := by
  rfl

theorem peBlock_correct (L : Type) (st : State) (peSt : PeState) (k : Block L)
    (st' : State) (peSt' : PeState) (l' : L)
    (h : keval st (peBlock peSt k) = (st', (peSt', l'))) :
    keval (peUpdate st peSt) k = (peUpdate st' peSt', l') := by
  induction k generalizing st peSt with
  | goto l =>
    simp only [peBlock, keval] at h
    cases h
    rfl
  | cond b l₁ l₂ =>
    have hk : keval st (peBlock peSt (.cond b l₁ l₂))
        = keval st (.cond (peBexp peSt b) (peSt, l₁) (peSt, l₂)) := by
      simp only [peBlock]
      generalize peBexp peSt b = b'
      cases b' with
      | bool bv => cases bv <;> rfl
      | _ => rfl
    rw [hk] at h
    simp only [keval] at h ⊢
    rw [peBexp_correct]
    cases hb : (peBexp peSt b).eval st <;>
      simp only [hb, Bool.false_eq_true, ↓reduceIte] at h ⊢ <;>
      cases h <;>
      rfl
  | assign i a k ih =>
    simp only [peBlock, keval] at h ⊢
    rw [peAexp_correct]
    generalize peAexp peSt a = a' at h ⊢
    cases a' <;> simp only [keval] at h <;>
      first
      | (rw [Aexp.eval_num, peUpdate_update_add]; exact ih _ _ h)
      | (rw [peUpdate_update_remove]; exact ih _ _ h)

def peProgram {L : Type} (p : Program L) : Program (PeState × L) :=
  fun peL =>
    match peL with
    | (peSt, l) => Option.map (peBlock peSt) (p l)

inductive PePeval {L : Type} (p : Program L) (st : State) (peSt : PeState)
    (l : L) (st'o : State) (l' : L) : Prop where
  | intro (st' : State) (peSt' : PeState) :
      Peval (peProgram p) st (peSt, l) st' (peSt', l') →
      peUpdate st' peSt' = st'o →
      PePeval p st peSt l st'o l'

theorem peProgram_correct (L : Type) (p : Program L) (st : State)
    (peSt : PeState) (l : L) (st'o : State) (l' : L) :
    Peval p (peUpdate st peSt) l st'o l' ↔ PePeval p st peSt l st'o l' := by
  constructor
  · -- ->
    intro heval
    generalize hsto : peUpdate st peSt = sto at heval
    induction heval generalizing st peSt with
    | @none sto l hlookup =>
      subst hsto
      refine .intro st peSt (.none ?_) rfl
      simp only [peProgram, hlookup, Option.map_none]
    | @some sto l k st'o l' st''o l'' hlookup hkeval heval ih =>
      subst hsto
      rcases hx : keval st (peBlock peSt k) with ⟨st', peSt', l'_⟩
      rw [peBlock_correct L st peSt k st' peSt' l'_ hx] at hkeval
      cases hkeval
      obtain ⟨st'', peSt'', heval'', heq⟩ := ih st' peSt' rfl
      refine .intro st'' peSt'' (.some ?_ hx heval'') heq
      simp only [peProgram, hlookup, Option.map_some]
  · -- <-
    intro ⟨st', peSt', heval, heq⟩
    subst heq
    generalize hl : (peSt, l) = pl at heval
    generalize hl' : (peSt', l') = pl' at heval
    induction heval generalizing peSt l with
    | @none st₀ pl₀ hlookup =>
      subst hl
      cases hl'
      apply Peval.none
      simp only [peProgram] at hlookup
      exact Option.map_eq_none_iff.mp hlookup
    | @some st₀ pl₀ pk st₁ pl₁ st₂ pl₂ hlookup hkeval heval ih =>
      subst hl
      obtain ⟨peSt₁, l₁⟩ := pl₁
      simp only [peProgram] at hlookup
      cases hp : p l with
      | none =>
        rw [hp] at hlookup
        cases hlookup
      | some k =>
        rw [hp] at hlookup
        cases hlookup
        exact .some hp (peBlock_correct L st₀ peSt k st₁ peSt₁ l₁ hkeval)
          (ih peSt₁ l₁ rfl hl')

end PE
```,
)

#pe(..side(ids, parts, tokens: tokens))

// CurryHoward: 커리-하워드 대응의 형식적 전개: 이 판의 몫. 본문은 /common/lf/curryhoward.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/lf/curryhoward.typ": curryhoward
#show: chapter

#let ids = (
  "CurryHoward": <lf-CurryHoward>,
  "논리": <lf-CurryHoward--1>,
  "명제": <lf-CurryHoward--1-1>,
  "증명": <lf-CurryHoward--1-2>,
  "프로그램": <lf-CurryHoward--2>,
  "구문": <lf-CurryHoward--2-1>,
  "타입 검사": <lf-CurryHoward--2-2>,
  "대응": <lf-CurryHoward--3>,
  "화살표 제거": <lf-CurryHoward--3-1>,
  "화살표 도입": <lf-CurryHoward--3-2>,
  "가정": <lf-CurryHoward--3-3>,
  "대응의 증명": <lf-CurryHoward--3-4>,
  "더 큰 체계로 대응 확장하기": <lf-CurryHoward--4>,
  "논리: 논리곱과 논리합 추가하기": <lf-CurryHoward--4-1>,
  "프로그램: 곱, 합, 빈 타입 추가하기": <lf-CurryHoward--4-2>,
  "확장된 대응의 증명": <lf-CurryHoward--4-3>,
  "대응의 두 번째 주요 정리 (고급)": <lf-CurryHoward--5>,
  "더 나아간 확장": <lf-CurryHoward--6>,
  "lf-Bib-S_f8_rensen-and_Urzyczyn_2006": <lf-Bib-S_f8_rensen-and_Urzyczyn_2006>,
  "Logic": <lf-Logic>,
)

#let tokens = (
  "string": (body: [`String`], batchim: true),
  "fun (x : t) ⇒ e": (body: [`fun (x : t) => e`], batchim: false),
  "fun (x : t₁) ⇒ e": (body: [`fun (x : t₁) => e`], batchim: false),
  "hastype": (body: [`HasType`], batchim: true),
  "t_var": (body: [`HasType.var`], batchim: false),
  "t_abs": (body: [`HasType.abs`], batchim: false),
  "t_app": (body: [`HasType.app`], batchim: true),
  "t_magic": (body: [`HasType.magic`], batchim: true),
  "t_pair": (body: [`HasType.pair`], batchim: false),
  "t_fst": (body: [`HasType.fst`], batchim: false),
  "t_snd": (body: [`HasType.snd`], batchim: false),
  "t_inl": (body: [`HasType.inl`], batchim: true, rieul: true),
  "t_inr": (body: [`HasType.inr`], batchim: true, rieul: true),
  "t_case": (body: [`HasType.case`], batchim: false),
  "sum": (body: [`Sum`], batchim: true),
)

#let parts = (
  // CurryHoward
  "CurryHoward 1": [
#link(<lf-ProofObjects>)[ProofObjects] 장에서 우리는 Lean 택틱이 _증명 객체_를 구성한다는 것을 배웠습니다. 증명 객체란 Lean의 항 언어로 쓴, 증거를 다루는 프로그램입니다. 택틱의 각 단계는 프로그램의 한 조각을 만드는 일에 해당하고, 완성된 증명은 증명하려는 진술을 타입으로 가지는, 완전히 구성된 항입니다. 이런 의미에서 정리를 증명하는 일은 단순히 논리적 추론의 문제가 아니라 프로그램을 작성하는 행위이기도 합니다.
],
  "CurryHoward 2": none,
  "CurryHoward 3": ```lean
namespace CurryHoward

namespace Implicational
```,
  // 논리
  // 명제
  "proposition": ```lean
inductive Proposition where
  | atom (id : String)
  | implies (p q : Proposition)
  | false

open Proposition
```,
  "not": ```lean
def not (p : Proposition) : Proposition :=
  implies p false

def true : Proposition :=
  implies false false
```,
  "ex_P": ```lean
def ex_P : Proposition :=
  -- P → P
  implies (atom "P") (atom "P")

def ex_PQ : Proposition :=
  -- P → Q → P
  implies (atom "P") (implies (atom "Q") (atom "P"))

def ex_PQR : Proposition :=
  -- (P → Q → R) → (P → Q) → P → R
  implies
    (implies (atom "P") (implies (atom "Q") (atom "R")))
    (implies (implies (atom "P") (atom "Q")) (implies (atom "P") (atom "R")))
```,
  // 증명
  "provable": ```lean
inductive Provable : List Proposition → Proposition → Prop where
  | axiom (A : List Proposition) (p : Proposition)
      (h : List.In p A) :
      Provable A p
  | implies_intro (A : List Proposition) (p q : Proposition)
      (h : Provable (p :: A) q) :
      Provable A (implies p q)
  | implies_elim (A : List Proposition) (p q : Proposition)
      (h₁ : Provable A (implies p q))
      (h₂ : Provable A p) :
      Provable A q
  | false_elim (A : List Proposition) (p : Proposition)
      (h : Provable A false) :
      Provable A p
```,
  "ex_P_provable": ```lean
theorem ex_P_provable : Provable [] ex_P := by
  /-
           -------------------- (axiom)
                  p ⊢ p
           -------------------- (implies intro)
                ⊢ p -> p
  -/
  unfold ex_P; apply Provable.implies_intro
  apply Provable.axiom; rw [List.In]; left; rfl

theorem ex_PQ_provable : Provable [] ex_PQ := by
  /-
        ------------------- (axiom)
             P, Q ⊢ P
        ------------------- (implies intro)
            P ⊢ Q -> P
        ------------------- (implies intro)
          ⊢ P -> Q -> P
  -/
  -- 수업 시간에 풀이함
  unfold ex_PQ; apply Provable.implies_intro; apply Provable.implies_intro
  apply Provable.axiom; rw [List.In]; right; left; rfl

theorem ex_mp (P Q : String) :
    Provable [implies (atom P) (atom Q), atom P] (atom Q) := by
  /-
      ------------------- (axiom)     -------------- (axiom)
      P -> Q, P ⊢ P -> Q             P -> Q, P ⊢ P
      ---------------------------------------------- (implies elim)
                     P -> Q, P ⊢ Q
  -/
  -- 수업 시간에 풀이함
  apply Provable.implies_elim (p := atom P)
  · apply Provable.axiom; rw [List.In]; left; rfl
  · apply Provable.axiom; rw [List.In]; right; left; rfl
```,
  "증명 1": [
`axiom` 규칙을 쓰고 나서 `List.In`에 대해 추론하는 일은 금세 지루해집니다. 다음과 같은 작은 사용자 정의 택틱으로 이를 자동화할 수 있습니다. 이 택틱은 먼저 `constructor!`로 목표에 들어맞는 첫 번째 생성자(여기서는 `axiom`)를 적용합니다. (`constructor`도 같은 생성자를 적용하지만, 뒤의 `implies_elim`이나 `false_elim`처럼 목표에 들어맞는 생성자가 더 있으면 경고를 냅니다. `constructor!`는 경고 없이 첫 번째 것을 고릅니다.) `List.In p (h :: t)`는 정의에 따라 `p = h ∨ List.In p t`이므로, 그다음에는 리스트의 맨 앞 원소가 찾는 명제이면 `left; rfl`로 끝내고 아니면 `right`로 나머지 리스트로 넘어가는 일을 되풀이합니다. 리스트 끝까지 가도 찾지 못하면 오류 메시지를 내며 실패합니다. 여기에 쓰인 `repeat`와 `first` 같은 택틱 조합자는 #link(<lf-Automation>)[Automation] 장에서 자세히 설명합니다.
],
  "by_assumption": [
```lean
scoped macro "by_assumption" : tactic =>
  `(tactic| (
    constructor!
    repeat (first | (left; rfl) | right)
    first
    | done
    | fail "by_assumption failed: not in assumptions"))

example : Provable [atom "P"] (atom "P") := by
  by_assumption
```

#code-role("error")[```lean
example : Provable [atom "Q"] (atom "P") := by
  by_assumption
```]

#output(severity: "error", ```
by_assumption failed: not in assumptions
⊢ List.In (atom "P") []
```)

```lean
theorem ex_P_provable' : Provable [] ex_P := by
  unfold ex_P; apply Provable.implies_intro
  by_assumption
```
],
  "연습문제 ex_PQR_provable": body => exercise(stars: 2, name: "ex_PQR_provable", body),
  "ex_PQR_provable_rocq": ```lean
theorem ex_PQR_provable_lean (P Q R : Prop) :
    (P → Q → R) → (P → Q) → P → R := by
  sorry
```,
  "ex_PQR_provable_nd": ```lean
theorem ex_PQR_provable_nd : Provable [] ex_PQR := by
  sorry
```,
  "연습문제 more_provable_propositions": body => exercise(stars: 3, name: "more_provable_propositions", body),
  "implies_trans": ```lean
theorem implies_trans (P Q R : String) :
    Provable []
      (implies (implies (atom P) (atom Q))
               (implies (implies (atom Q) (atom R))
                        (implies (atom P) (atom R)))) := by
  sorry

theorem exfalso_quodlibet (P : String) :
    Provable [] (implies false (atom P)) := by
  sorry

theorem contrapositive (P Q : String) :
    Provable []
      (implies (implies (atom P) (atom Q))
               (implies (not (atom Q)) (not (atom P)))) := by
  sorry
```,
  // 프로그램
  // 구문
  "구문 1": [
- _타입 변수_는 알려지지 않은 타입을 나타내며, Lean에서 다형적 리스트를 정의할 때 쓴 `α : Type`의 `α`와 매우 비슷합니다. 이번에도 식별자로는 Lean의 `String`을 사용합니다.
- _화살표_는 Lean의 `t₁ → t₂`처럼 함수 타입을 나타냅니다.
],
  "type": ```lean
inductive Ty where
  | tvar (id : String)
  | arrow (t₁ t₂ : Ty)

open Ty
```,
  "expr": ```lean
inductive Expr where
  | var (id : String)
  | abs (id : String) (t : Ty) (e : Expr)
  | app (e₁ e₂ : Expr)

open Expr
```,
  "e_I": ```lean
def e_I : Expr :=
  -- fun (x : T) => x
  abs "x" (tvar "T") (var "x")

def e_K : Expr :=
  -- fun (x : T) (y : U) => x
  abs "x" (tvar "T") (abs "y" (tvar "U") (var "x"))

def e_S : Expr :=
  -- fun (x : T → U → V) (y : T → U) (z : T) => x z (y z)
  abs "x" (arrow (tvar "T") (arrow (tvar "U") (tvar "V")))
    (abs "y" (arrow (tvar "T") (tvar "U"))
      (abs "z" (tvar "T")
        (app (app (var "x") (var "z"))
             (app (var "y") (var "z")))))
```,
  // 타입 검사
  "tenv": ```lean
abbrev TEnv := List (String × Ty)
```,
  "hastype": ```lean
inductive HasType : TEnv → Expr → Ty → Prop where
  | var (E : TEnv) (x : String) (t : Ty)
      (h : List.In (x, t) E) :
      HasType E (var x) t
  | abs (E : TEnv) (x : String) (t₁ : Ty) (e : Expr) (t₂ : Ty)
      (h : HasType ((x, t₁) :: E) e t₂) :
      HasType E (abs x t₁ e) (arrow t₁ t₂)
  | app (E : TEnv) (e₁ : Expr) (t₁ t₂ : Ty) (e₂ : Expr)
      (h₁ : HasType E e₁ (arrow t₁ t₂))
      (h₂ : HasType E e₂ t₁) :
      HasType E (app e₁ e₂) t₂
```,
  "e_I_typable": ```lean
theorem e_I_typable :
    HasType [] e_I (arrow (tvar "T") (tvar "T")) := by
  /-
          ---------------------------- (t-var)
                 x : T ⊢ x : T
          ---------------------------- (t-abs)
          ⊢ fun (x : T) => x : T -> T
  -/
  unfold e_I; apply HasType.abs; by_assumption

theorem e_K_typable :
    HasType [] e_K (arrow (tvar "T") (arrow (tvar "U") (tvar "T"))) := by
  /-
        ------------------------------------------------ (t-var)
                     x : T, y : U ⊢ x : T
        ------------------------------------------------ (t-abs)
              x : T ⊢ fun (y : U) => x : U -> T
        ------------------------------------------------ (t-abs)
        ⊢ fun (x : T) => fun (y : U) => x : T -> U -> T
  -/
  -- 수업 시간에 풀이함
  unfold e_K; apply HasType.abs; apply HasType.abs; by_assumption
```,
  "연습문제 e_S_typable": body => exercise(stars: 2, name: "e_S_typable", body),
  "e_S_typable": ```lean
theorem e_S_typable :
    HasType [] e_S
      (arrow (arrow (tvar "T") (arrow (tvar "U") (tvar "V")))
             (arrow (arrow (tvar "T") (tvar "U"))
                    (arrow (tvar "T") (tvar "V")))) := by
  sorry
```,
  "연습문제 more_typable_programs": body => exercise(stars: 3, name: "more_typable_programs", body),
  "prog_B": ```lean
def prog_B : Expr :=
  (abs "g" (arrow (tvar "Y") (tvar "Z"))
    (abs "f" (arrow (tvar "X") (tvar "Y"))
      (abs "x" (tvar "X")
        (app (var "g") (app (var "f") (var "x"))))))

theorem prog_B_typable : ∃ (T : Ty),
    HasType [] prog_B T := by
  sorry

def prog_C : Expr :=
  (abs "f" (arrow (tvar "X") (arrow (tvar "Y") (tvar "Z")))
    (abs "y" (tvar "Y")
      (abs "x" (tvar "X")
        (app (app (var "f") (var "x")) (var "y")))))

theorem prog_C_typable : ∃ (T : Ty),
    HasType [] prog_C T := by
  sorry

def prog_W_type : Ty :=
  arrow (arrow (tvar "X") (arrow (tvar "X") (tvar "Y")))
        (arrow (tvar "X") (tvar "Y"))

theorem prog_W_typable : ∃ (e : Expr),
    HasType [] e prog_W_type := by
  sorry
```,
  // 대응
  // 화살표 제거
  // 화살표 도입
  // 가정
  // 대응의 증명
  "proposition_of_type": ```lean
def propositionOfTy (t : Ty) : Proposition :=
  match t with
  | tvar x => atom x
  | arrow t₁ t₂ =>
    implies (propositionOfTy t₁) (propositionOfTy t₂)

example :
    propositionOfTy
      (arrow (tvar "X") (arrow (tvar "Y") (tvar "X")))
    =
      (implies (atom "X") (implies (atom "Y") (atom "X"))) := by
  rfl
```,
  "assumptions_of_tenv": ```lean
def assumptionsOfTEnv (E : TEnv) : List Proposition :=
  List.map propositionOfTy (List.map Prod.snd E)

example :
    assumptionsOfTEnv [("x", tvar "X"), ("y", tvar "Y")]
    =
      [atom "X", atom "Y"] := by
  rfl
```,
  "연습문제 in_snd": body => exercise(stars: 2, name: "in_snd", body),
  "in_snd": ```lean
theorem in_snd {α β γ : Type} (x : α) (y : β) (f : β → γ)
    (l : List (α × β)) (h : List.In (x, y) l) :
    List.In (f y) (List.map f (List.map Prod.snd l)) := by
  sorry
```,
  "연습문제 curry_howard": body => exercise(stars: 3, name: "curry_howard", body),
  "curry_howard": ```lean
theorem curry_howard (E : TEnv) (e : Expr) (t : Ty)
    (h : HasType E e t) :
    Provable (assumptionsOfTEnv E) (propositionOfTy t) := by
  sorry
```,
  "대응의 증명 1": ```lean
end Implicational
```,
  // 더 큰 체계로 대응 확장하기
  "더 큰 체계로 대응 확장하기 1": ```lean
namespace Propositional
```,
  // 논리: 논리곱과 논리합 추가하기
  "true": ```lean
inductive Proposition where
  | atom (id : String)
  | implies (p q : Proposition)
  | and (p q : Proposition)
  | or (p q : Proposition)
  | false

open Proposition

def not (f : Proposition) : Proposition :=
  implies f false

def true : Proposition :=
  implies false false

def iff (p q : Proposition) : Proposition :=
  and (implies p q) (implies q p)
```,
  "논리: 논리곱과 논리합 추가하기 1": ```lean
inductive Provable : List Proposition → Proposition → Prop where
  -- 처음 네 규칙은 앞에서 전개한 내용에 있던 것입니다.
  | axiom (A : List Proposition) (p : Proposition)
      (h : List.In p A) :
      Provable A p
  | implies_intro (A : List Proposition) (p q : Proposition)
      (h : Provable (p :: A) q) :
      Provable A (implies p q)
  | implies_elim (A : List Proposition) (p q : Proposition)
      (h₁ : Provable A (implies p q))
      (h₂ : Provable A p) :
      Provable A q
  | false_elim (A : List Proposition) (p : Proposition)
      (h : Provable A false) :
      Provable A p
  -- 다음 여섯 규칙은 새로운 것입니다.
  | and_intro (A : List Proposition) (p q : Proposition)
      (h₁ : Provable A p)
      (h₂ : Provable A q) :
      Provable A (and p q)
  | and_elim_L (A : List Proposition) (p q : Proposition)
      (h : Provable A (and p q)) :
      Provable A p
  | and_elim_R (A : List Proposition) (p q : Proposition)
      (h : Provable A (and p q)) :
      Provable A q
  | or_intro_L (A : List Proposition) (p q : Proposition)
      (h : Provable A p) :
      Provable A (or p q)
  | or_intro_R (A : List Proposition) (p q : Proposition)
      (h : Provable A q) :
      Provable A (or p q)
  | or_elim (A : List Proposition) (p q r : Proposition)
      (h₁ : Provable (p :: A) r)
      (h₂ : Provable (q :: A) r)
      (h₃ : Provable A (or p q)) :
      Provable A r

scoped macro "by_assumption" : tactic =>
  `(tactic| (
    constructor!
    repeat (first | (left; rfl) | right)
    first
    | done
    | fail "by_assumption failed: not in assumptions"))
```,
  "연습문제 false_iff_inconsistency": body => exercise(stars: 2, name: "false_iff_inconsistency", body),
  "false_iff_inconsistency": ```lean
theorem false_iff_inconsistency (p : Proposition) :
    Provable [] (iff false (and p (not p))) := by
  sorry
```,
  "연습문제 and_comm": body => exercise(stars: 2, name: "and_comm", body),
  "and_comm": ```lean
theorem and_comm (p q : Proposition) :
    Provable [] (iff (and p q) (and q p)) := by
  sorry
```,
  "연습문제 or_comm": body => exercise(stars: 2, name: "or_comm", body),
  "or_comm": ```lean
theorem or_comm (p q : Proposition) :
    Provable [] (iff (or p q) (or q p)) := by
  sorry
```,
  "연습문제 and_distr_or": body => exercise(stars: 3, name: "and_distr_or", body),
  "and_distr_or": ```lean
theorem and_distr_or (p q r : Proposition) :
    Provable [] (iff (and p (or q r)) (or (and p q) (and p r))) := by
  sorry
```,
  "연습문제 or_distr_and": body => exercise(stars: 3, name: "or_distr_and", optional: true, body),
  "or_distr_and": ```lean
theorem or_distr_and (p q r : Proposition) :
    Provable [] (iff (or p (and q r)) (and (or p q) (or p r))) := by
  sorry
```,
  // 프로그램: 곱, 합, 빈 타입 추가하기
  "sum": code-role("recall")[```lean
inductive Sum (T₁ T₂ : Type) where
  | inl : T₁ → Sum T₁ T₂
  | inr : T₂ → Sum T₁ T₂
```],
  "프로그램: 곱, 합, 빈 타입 추가하기 1": code-role("display")[```lean
match e with | .inl (x₁ : t₁) => e₁ | .inr (x₂ : t₂) => e₂
```],
  "프로그램: 곱, 합, 빈 타입 추가하기 2": ```lean
inductive Ty where
  | tvar (id : String)
  | arrow (t₁ t₂ : Ty)
  | product (t₁ t₂ : Ty)
  | sum (t₁ t₂ : Ty)
  | empty

open Ty

inductive Expr where
  | var (id : String)
  | abs (id : String) (t : Ty) (e : Expr)
  | app (e₁ e₂ : Expr)
  | magic (t : Ty) (e : Expr)
  | pair (e₁ e₂ : Expr)
  | fst (e : Expr)
  | snd (e : Expr)
  | inl (e₁ : Expr)
  | inr (e₂ : Expr)
  | case (e : Expr) (id₁ : String) (t₁ : Ty) (e₁ : Expr)
                    (id₂ : String) (t₂ : Ty) (e₂ : Expr)

open Expr
```,
  "프로그램: 곱, 합, 빈 타입 추가하기 3": ```lean
abbrev TEnv := List (String × Ty)

inductive HasType : TEnv → Expr → Ty → Prop where
  -- 처음 세 규칙은 앞에서 전개한 내용에 있던 것입니다.
  | var (E : TEnv) (x : String) (t : Ty)
      (h : List.In (x, t) E) :
      HasType E (var x) t
  | abs (E : TEnv) (x : String) (t₁ : Ty) (e : Expr) (t₂ : Ty)
      (h : HasType ((x, t₁) :: E) e t₂) :
      HasType E (abs x t₁ e) (arrow t₁ t₂)
  | app (E : TEnv) (e₁ : Expr) (t₁ t₂ : Ty) (e₂ : Expr)
      (h₁ : HasType E e₁ (arrow t₁ t₂))
      (h₂ : HasType E e₂ t₁) :
      HasType E (app e₁ e₂) t₂
  -- 다음 일곱 규칙은 새로운 것입니다.
  | magic (E : TEnv) (e : Expr) (t : Ty)
      (h : HasType E e empty) :
      HasType E (magic t e) t
  | pair (E : TEnv) (e₁ e₂ : Expr) (t₁ t₂ : Ty)
      (h₁ : HasType E e₁ t₁)
      (h₂ : HasType E e₂ t₂) :
      HasType E (pair e₁ e₂) (product t₁ t₂)
  | fst (E : TEnv) (e : Expr) (t₁ t₂ : Ty)
      (h : HasType E e (product t₁ t₂)) :
      HasType E (fst e) t₁
  | snd (E : TEnv) (e : Expr) (t₁ t₂ : Ty)
      (h : HasType E e (product t₁ t₂)) :
      HasType E (snd e) t₂
  | inl (E : TEnv) (e : Expr) (t₁ t₂ : Ty)
      (h : HasType E e t₁) :
      HasType E (inl e) (sum t₁ t₂)
  | inr (E : TEnv) (e : Expr) (t₁ t₂ : Ty)
      (h : HasType E e t₂) :
      HasType E (inr e) (sum t₁ t₂)
  | case (E : TEnv) (e : Expr) (x₁ : String) (t₁ : Ty) (e₁ : Expr)
      (x₂ : String) (t₂ : Ty) (e₂ : Expr) (t : Ty)
      (h : HasType E e (sum t₁ t₂))
      (h₁ : HasType ((x₁, t₁) :: E) e₁ t)
      (h₂ : HasType ((x₂, t₂) :: E) e₂ t) :
      HasType E (Expr.case e x₁ t₁ e₁ x₂ t₂ e₂) t
```,
  "연습문제 swap_product": body => exercise(stars: 2, name: "swap_product", body),
  "swap_product": ```lean
theorem swap_product (t₁ t₂ : Ty) :
    ∃ (e : Expr),
      HasType [] e (arrow (product t₁ t₂) (product t₂ t₁)) := by
  sorry
```,
  "연습문제 swap_sum": body => exercise(stars: 2, name: "swap_sum", body),
  "swap_sum": ```lean
theorem swap_sum (t₁ t₂ : Ty) :
    ∃ (e : Expr),
      HasType [] e (arrow (sum t₁ t₂) (sum t₂ t₁)) := by
  sorry
```,
  "연습문제 product_of_sum__sum_of_product": body => exercise(stars: 3, name: "product_of_sum__sum_of_product", body),
  "product_of_sum__sum_of_product": ```lean
theorem product_of_sum__sum_of_product (t₁ t₂ t₃ : Ty) :
    ∃ (e : Expr),
      HasType [] e (arrow (product t₁ (sum t₂ t₃))
                          (sum (product t₁ t₂) (product t₁ t₃))) := by
  sorry
```,
  // 확장된 대응의 증명
  "확장된 대응의 증명 1": ```lean
def propositionOfTy (t : Ty) : Proposition :=
  match t with
  | tvar x => atom x
  | arrow t₁ t₂ =>
    implies (propositionOfTy t₁) (propositionOfTy t₂)
  | product t₁ t₂ =>
    and (propositionOfTy t₁) (propositionOfTy t₂)
  | sum t₁ t₂ =>
    or (propositionOfTy t₁) (propositionOfTy t₂)
  | empty => false

def assumptionsOfTEnv (E : TEnv) : List Proposition :=
  List.map propositionOfTy (List.map Prod.snd E)
```,
  "연습문제 curry_howard_extended": body => exercise(stars: 3, name: "curry_howard_extended", body),
  "curry_howard_extended": ```lean
theorem curry_howard_extended (E : TEnv) (e : Expr) (t : Ty)
    (h : HasType E e t) :
    Provable (assumptionsOfTEnv E) (propositionOfTy t) := by
  sorry
```,
  // 대응의 두 번째 주요 정리 (고급)
  "string_of_proposition": ```lean
def stringOfProposition (p : Proposition) : String :=
  match p with
  | .atom id => "(" ++ id ++ ")"
  | .implies p q =>
    "(implies " ++ (stringOfProposition p) ++ " "
                ++ (stringOfProposition q) ++ ")"
  | .and p q =>
    "(and " ++ (stringOfProposition p) ++ " "
            ++ (stringOfProposition q) ++ ")"
  | .or p q =>
    "(or " ++ (stringOfProposition p) ++ " "
           ++ (stringOfProposition q) ++ ")"
  | .false => "(false)"
```,
  "type_of_proposition": ```lean
def tyOfProposition (p : Proposition) : Ty :=
  match p with
  | .atom id => tvar id
  | .implies p q => arrow (tyOfProposition p) (tyOfProposition q)
  | .and p q => product (tyOfProposition p) (tyOfProposition q)
  | .or p q => sum (tyOfProposition p) (tyOfProposition q)
  | .false => empty
```,
  "tenv_of_assumptions": ```lean
def tenvOfAssumptions (A : List Proposition) : TEnv :=
  List.map (fun p => (stringOfProposition p, tyOfProposition p)) A
```,
  "연습문제 curry_howard_converse": body => exercise(stars: 4, name: "curry_howard_converse", level: "advanced", body),
  "대응의 두 번째 주요 정리 (고급) 1": [
힌트: `p`가 증명 가능하다는 증거에 대한 귀납법으로 진행하세요. (여러 개의) 귀납 경우에서는 귀납 가설을 사용해 몇몇 부분식이 존재함을 이끌어 낸 다음, 그것들을 조립해 필요한 타입을 가진 식을 만드세요. `axiom`은 Lean의 키워드이므로, `induction … with`에서 이 경우의 이름을 쓸 때는 `| «axiom» A p h => …`처럼 `«` `»`로 감싸야 합니다.
],
  "curry_howard_converse": ```lean
theorem curry_howard_converse (A : List Proposition) (p : Proposition)
    (h : Provable A p) :
    ∃ e, HasType (tenvOfAssumptions A) e (tyOfProposition p) := by
  sorry
```,
  "대응의 두 번째 주요 정리 (고급) 2": ```lean
end Propositional

end CurryHoward
```,
  // 더 나아간 확장
  "더 나아간 확장 1": none,
)

#curryhoward(..side(ids, parts, tokens: tokens))

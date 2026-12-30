// LibSepMinimal: 부록 - 최소한의 건전성 증명: 이 판의 몫. 본문은 /common/slf/libsepminimal.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/slf/libsepminimal.typ": libsepminimal
#show: chapter

#let ids = (
  "LibSepMinimal": <slf-LibSepMinimal>,
  "소스 언어": <slf-LibSepMinimal--1>,
  "구문": <slf-LibSepMinimal--1-1>,
  "의미론": <slf-LibSepMinimal--1-2>,
  "옴니 큰 걸음 의미론의 정의": <slf-LibSepMinimal--1-3>,
  "힙 동등성과 힙 서로소성을 위한 자동화": <slf-LibSepMinimal--1-4>,
  "힙 술어와 함축": <slf-LibSepMinimal--2>,
  "외연성 공리": <slf-LibSepMinimal--2-1>,
  "핵심 힙 술어": <slf-LibSepMinimal--2-2>,
  "함축": <slf-LibSepMinimal--2-3>,
  "hstar의 성질": <slf-LibSepMinimal--2-4>,
  "hpure의 성질": <slf-LibSepMinimal--2-5>,
  "hexists의 성질": <slf-LibSepMinimal--2-6>,
  "hforall의 성질": <slf-LibSepMinimal--2-7>,
  "hsingle의 성질": <slf-LibSepMinimal--2-8>,
  "함축을 단순화하는 기본 택틱": <slf-LibSepMinimal--2-9>,
  "분리 논리": <slf-LibSepMinimal--3>,
  "분리 논리 삼중쌍의 정의": <slf-LibSepMinimal--3-1>,
  "옴니 큰 걸음 의미론의 핵심 성질": <slf-LibSepMinimal--3-2>,
  "구조 규칙": <slf-LibSepMinimal--3-3>,
  "항에 대한 추론 규칙": <slf-LibSepMinimal--3-4>,
  "기본 연산의 명세": <slf-LibSepMinimal--3-5>,
  "보너스: 증명 예제": <slf-LibSepMinimal--4>,
)

#let tokens = (
  "hprop": (body: [`HProp`], batchim: true),
  "\\∃ x, H": (body: [`\exists x, H`], batchim: false),
  "\\∀ x, H": (body: [`\forall x, H`], batchim: false),
)

#let parts = (
  // LibSepMinimal
  // 소스 언어
  // 구문
  "구문 1": ```lean
-- 이 장의 이름은 모두 네임스페이스 `SLF.LibSepMinimal`에 둡니다. Coq의
-- `Module Fmap := LibSepFmap`처럼, 유한 맵의 연산은 `Fmap.union`처럼
-- `Fmap.` 접두사를 붙여 씁니다.
namespace SLF.LibSepMinimal

open SLF.LibSepFmap
```,
  "var": ```lean
abbrev Var : Type := String

def var_eq (x y : Var) : Bool :=
  decide (x = y)
```,
  "loc": ```lean
abbrev Loc : Type := Nat
```,
  "prim": ```lean
inductive Prim : Type where
  | ref : Prim
  | get : Prim
  | set : Prim
  | free : Prim
  | add : Prim
  | div : Prim
  | rand : Prim
```,
  "val": ```lean
mutual

inductive Val : Type where
  | unit : Val
  | bool : Bool → Val
  | int : Int → Val
  | loc : Loc → Val
  | prim : Prim → Val
  | fix : Var → Var → Trm → Val
```,
  "구문 2": ```lean
inductive Trm : Type where
  | val : Val → Trm
  | var : Var → Trm
  | fix : Var → Var → Trm → Trm
  | app : Trm → Trm → Trm
  | «let» : Var → Trm → Trm → Trm
  | «if» : Trm → Trm → Trm → Trm

end
```,
  "구문 3": ```lean
instance : Coe Bool Val := ⟨Val.bool⟩
instance : Coe Int Val := ⟨Val.int⟩
instance : Coe Loc Val := ⟨Val.loc⟩
instance : Coe Prim Val := ⟨Val.prim⟩

instance : Coe Val Trm := ⟨Trm.val⟩
instance : Coe Var Trm := ⟨Trm.var⟩
instance : CoeFun Trm (fun _ => Trm → Trm) := ⟨Trm.app⟩

-- Lean은 `Coe`와 `CoeFun`을 이어 붙이지 않으므로, 값과 기본 연산을 함수처럼
-- 적용하는 강제 변환을 따로 둡니다.
instance : CoeFun Val (fun _ => Trm → Trm) := ⟨fun v => Trm.app (Trm.val v)⟩
instance : CoeFun Prim (fun _ => Trm → Trm) := ⟨fun op => Trm.app (Trm.val (Val.prim op))⟩

attribute [coe] Val.bool Val.int Val.loc Val.prim Trm.val Trm.var
```,
  "Inhab_val": ```lean
instance inhabVal : Inhabited Val := ⟨Val.unit⟩
```,
  "구문 4": [
힙, 다른 말로 힙은 위치에서 값으로 가는 유한 맵으로 이루어집니다. 유한 맵은 `SLF.LibSepFmap` 모듈에서 형식화합니다.
],
  "heap": ```lean
abbrev Heap : Type := Fmap Loc Val
```,
  "구문 5": [
Lean에는 암묵적 타입(implicit types) 선언이 없으므로, 아래의 선언에서는 바인더마다 타입을 적습니다.
],
  "구문 6": none,
  // 의미론
  "subst": ```lean
-- Coq의 지역 정의 `aux`는 풀어서 씁니다. 그래야 Lean이 구조적 재귀임을
-- 알아봅니다.
def subst (y : Var) (w : Val) (t : Trm) : Trm :=
  let if_y_eq (x : Var) (t₁ t₂ : Trm) := if var_eq x y then t₁ else t₂
  match t with
  | Trm.val v => Trm.val v
  | Trm.var x => if_y_eq x (Trm.val w) t
  | Trm.fix f x t₁ => Trm.fix f x (if_y_eq f t₁ (if_y_eq x t₁ (subst y w t₁)))
  | Trm.app t₁ t₂ => Trm.app (subst y w t₁) (subst y w t₂)
  | Trm.let x t₁ t₂ => Trm.let x (subst y w t₁) (if_y_eq x t₂ (subst y w t₂))
  | Trm.if t₀ t₁ t₂ => Trm.if (subst y w t₀) (subst y w t₁) (subst y w t₂)
```,
  // 옴니 큰 걸음 의미론의 정의
  "eval": ```lean
inductive Eval : Heap → Trm → (Val → Heap → Prop) → Prop where
  | val {s : Heap} {v : Val} {Q : Val → Heap → Prop} :
      Q v s →
      Eval s (Trm.val v) Q
  | fix {s : Heap} {f x : Var} {t₁ : Trm} {Q : Val → Heap → Prop} :
      Q (Val.fix f x t₁) s →
      Eval s (Trm.fix f x t₁) Q
  | appFix {s : Heap} {v₁ v₂ : Val} {f x : Var} {t₁ : Trm} {Q : Val → Heap → Prop} :
      v₁ = Val.fix f x t₁ →
      Eval s (subst x v₂ (subst f v₁ t₁)) Q →
      Eval s (Trm.app v₁ v₂) Q
  | «let» {Q₁ : Val → Heap → Prop} {s : Heap} {x : Var} {t₁ t₂ : Trm}
      {Q : Val → Heap → Prop} :
      Eval s t₁ Q₁ →
      (∀ v₁ s₂, Q₁ v₁ s₂ → Eval s₂ (subst x v₁ t₂) Q) →
      Eval s (Trm.let x t₁ t₂) Q
  | «if» {s : Heap} {b : Bool} {t₁ t₂ : Trm} {Q : Val → Heap → Prop} :
      Eval s (if b then t₁ else t₂) Q →
      Eval s (Trm.if (Val.bool b) t₁ t₂) Q
  | add {s : Heap} {n₁ n₂ : Int} {Q : Val → Heap → Prop} :
      Q (Val.int (n₁ + n₂)) s →
      Eval s (Prim.add (Val.int n₁) (Val.int n₂)) Q
  | div {s : Heap} {n₁ n₂ : Int} {Q : Val → Heap → Prop} :
      n₂ ≠ 0 →
      Q (Val.int (Int.tdiv n₁ n₂)) s →
      Eval s (Prim.div (Val.int n₁) (Val.int n₂)) Q
  | rand {s : Heap} {n : Int} {Q : Val → Heap → Prop} :
      n > 0 →
      (∀ n₁, 0 ≤ n₁ ∧ n₁ < n → Q n₁ s) →
      Eval s (Prim.rand (Val.int n)) Q
  | ref {s : Heap} {v : Val} {Q : Val → Heap → Prop} :
      (∀ p, ¬ Fmap.Indom s p →
          Q (Val.loc p) (Fmap.update s p v)) →
      Eval s (Prim.ref v) Q
  | get {s : Heap} {p : Loc} {Q : Val → Heap → Prop} :
      Fmap.Indom s p →
      Q (Fmap.read s p) s →
      Eval s (Prim.get (Val.loc p)) Q
  | set {s : Heap} {p : Loc} {v : Val} {Q : Val → Heap → Prop} :
      Fmap.Indom s p →
      Q Val.unit (Fmap.update s p v) →
      Eval s (Prim.set (Val.loc p) v) Q
  | free {s : Heap} {p : Loc} {Q : Val → Heap → Prop} :
      Fmap.Indom s p →
      Q Val.unit (Fmap.remove s p) →
      Eval s (Prim.free (Val.loc p)) Q
```,
  // 힙 동등성과 힙 서로소성을 위한 자동화
  "힙 동등성과 힙 서로소성을 위한 자동화 1": [
힙 사이의 동등성을 단언하는 목표, 즉 `h₁ = h₂` 꼴의 목표를 위해 몇 가지 정리 작업을 수행하는 택틱 `heap_eq`를 정의합니다. 치환, 빈 힙 제거, 결합 법칙에 따른 정규화가 그것입니다. Lean에는 `auto`가 쓰는 힌트 데이터베이스가 없으므로, 이 택틱은 증명에서 직접 부릅니다.
],
  "힙 동등성과 힙 서로소성을 위한 자동화 2": ```lean
-- Lean에는 `auto`가 쓰는 힌트 데이터베이스가 없으므로, Coq의 `Hint Rewrite`와
-- `Hint Extern`이 하는 정리 작업을 택틱 `heap_eq`로 정의하고 증명에서 직접
-- 부릅니다.
scoped macro "heap_eq" : tactic =>
  `(tactic| (subst_vars
             simp -failIfUnchanged only [Fmap.union_assoc, Fmap.union_empty_l,
               Fmap.union_empty_r]))
```,
  "힙 동등성과 힙 서로소성을 위한 자동화 3": [
힙 사이의 서로소성을 단언하는 목표, 즉 `Fmap.Disjoint h₁ h₂` 꼴의 목표를 위해서는 단순화를 수행하는 택틱 `heap_disjoint`를 정의합니다. 치환, 힙의 합집합에 대한 서로소 술어의 분배 법칙 활용, 빈 힙과의 서로소성 활용이 그것입니다. 여기서 쓰는 택틱 `rew_disjoint`와 `jauto_set`은 `SLF.LibSepFmap`에서 온 것입니다. `jauto_set`은 TLC 라이브러리의 같은 이름의 택틱을 옮긴 것으로, 본질적으로 논리곱과 존재 양화를 분해합니다.
],
  "힙 동등성과 힙 서로소성을 위한 자동화 4": ```lean
-- 마찬가지로 서로소성 목표를 위한 택틱 `heap_disjoint`를 정의합니다.
-- `rew_disjoint`와 `jauto_set`은 `SLF.LibSepFmap`의 택틱입니다. 마지막 단계는
-- Coq의 `Hint Resolve`(그리고 `LibSepFmap`의 `disjoint_sym` 힌트)가 하는 일을
-- 합니다.
scoped macro "heap_disjoint" : tactic =>
  `(tactic| (subst_vars
             rew_disjoint
             jauto_set
             all_goals first
               | assumption
               | exact Fmap.disjoint_empty_l _
               | exact Fmap.disjoint_empty_r _
               | exact Fmap.disjoint_sym _ _ (by assumption)))
```,
  // 힙 술어와 함축
  // 외연성 공리
  "외연성 공리 1": [
외연성 원리는 `HProp` 타입의 힙 술어 사이의 동등성, 그리고 `Val → HProp` 타입의 사후 조건 사이의 동등성을 단언하는 데 꼭 필요합니다. Lean에는 둘 다 처음부터 들어 있으므로 공리를 따로 선언하지 않습니다. 함수 외연성 `funext`는 코어 라이브러리의 정리이고(공리 `Quot.sound`에서 얻습니다), 명제 외연성 `propext`는 Lean의 공리입니다.
],
  "functional_extensionality": [
```lean
#check @funext
```

#output(severity: "information", ```
@funext : ∀ {α : Sort u_1} {β : α → Sort u_2} {f g : (x : α) → β x}, (∀ (x : α), f x = g x) → f = g
```)

```lean
#check @propext
```

#output(severity: "information", ```
@propext : ∀ {a b : Prop}, (a ↔ b) → a = b
```)
],
  // 핵심 힙 술어
  "hprop": ```lean
abbrev HProp : Type := Heap → Prop
```,
  "핵심 힙 술어 1": none,
  "핵심 힙 술어 2": none,
  "hempty": ```lean
def hempty : HProp :=
  fun h => (h = Fmap.empty)

def hsingle (p : Loc) (v : Val) : HProp :=
  fun h => (h = Fmap.single p v)

def hstar (H₁ H₂ : HProp) : HProp :=
  fun h => ∃ h₁ h₂, H₁ h₁
                  ∧ H₂ h₂
                  ∧ Fmap.Disjoint h₁ h₂
                  ∧ h = Fmap.union h₁ h₂

-- `hpure`가 명제 위의 존재 양화를 쓰므로 `A`는 `Sort u`입니다.
def hexists {A : Sort u} (J : A → HProp) : HProp :=
  fun h => ∃ x, J x h

def hforall {A : Type} (J : A → HProp) : HProp :=
  fun h => ∀ x, J x h

def hpure (P : Prop) : HProp := -- \exists (p:P), \[] 로 인코딩함
  hexists (fun (_ : P) => hempty)

scoped notation "\\[]" => hempty

scoped notation "\\[" P "]" => hpure P

scoped notation:60 p:61 " ~~> " v:61 => hsingle p v

scoped infixr:57 " \\* " => hstar

scoped notation:58 Q:59 " \\*+ " H:59 => fun x => hstar (Q x) H

open Lean in
scoped macro "\\exists" xs:explicitBinders ", " b:term:56 : term => do
  return ⟨← expandExplicitBinders ``hexists xs b⟩

open Lean in
scoped macro "\\forall" xs:explicitBinders ", " b:term:56 : term => do
  return ⟨← expandExplicitBinders ``hforall xs b⟩

-- 목표에서 `hexists fun x => H`를 `\exists x, H`로 보여 줍니다(`\forall`도
-- 마찬가지입니다).
@[scoped app_unexpander hexists]
def unexpandHexists : Lean.PrettyPrinter.Unexpander
  | `($_ fun $x:ident => $b) => `(\exists $x:ident, $b)
  | `($_ fun ($x:ident : $t) => $b) => `(\exists ($x:ident : $t), $b)
  | _ => throw ()

@[scoped app_unexpander hforall]
def unexpandHforall : Lean.PrettyPrinter.Unexpander
  | `($_ fun $x:ident => $b) => `(\forall $x:ident, $b)
  | `($_ fun ($x:ident : $t) => $b) => `(\forall ($x:ident : $t), $b)
  | _ => throw ()
```,
  // 함축
  "함축 1": none,
  "himpl": ```lean
def himpl (H₁ H₂ : HProp) : Prop :=
  ∀ h, H₁ h → H₂ h

scoped infix:55 " ==> " => himpl
```,
  "qimpl": ```lean
def qimpl {A : Type} (Q₁ Q₂ : A → HProp) : Prop :=
  ∀ (v : A), Q₁ v ==> Q₂ v

scoped infix:55 " ===> " => qimpl
```,
  "himpl_refl": ```lean
theorem himpl_refl (H : HProp) :
    H ==> H := by
  intro h M
  exact M

theorem himpl_trans (H₂ H₁ H₃ : HProp) :
    (H₁ ==> H₂) →
    (H₂ ==> H₃) →
    (H₁ ==> H₃) := by
  intro M₁ M₂
  unfold himpl at *
  intro h K
  exact M₂ h (M₁ h K)

theorem himpl_antisym (H₁ H₂ : HProp) :
    (H₁ ==> H₂) →
    (H₂ ==> H₁) →
    (H₁ = H₂) := by
  intro M₁ M₂
  funext h
  exact propext ⟨M₁ h, M₂ h⟩

theorem qimpl_refl {A : Type} (Q : A → HProp) :
    Q ===> Q := by
  intro v
  apply himpl_refl

-- Lean에는 `auto`가 쓰는 힌트 데이터베이스가 없으므로 Coq의 `Hint Resolve`는
-- 옮기지 않습니다.
```,
  // hstar의 성질
  "hstar_intro": ```lean
theorem hstar_intro (H₁ H₂ : HProp) (h₁ h₂ : Heap) :
    H₁ h₁ →
    H₂ h₂ →
    Fmap.Disjoint h₁ h₂ →
    (H₁ \* H₂) (Fmap.union h₁ h₂) := by
  intro M₁ M₂ D
  exact ⟨h₁, h₂, M₁, M₂, D, rfl⟩

theorem hstar_comm (H₁ H₂ : HProp) :
    H₁ \* H₂ = H₂ \* H₁ := by
  unfold hstar
  apply himpl_antisym
  · rintro h ⟨h₁, h₂, M₁, M₂, D, U⟩
    rw [Fmap.union_comm_of_disjoint _ _ D] at U
    exact ⟨h₂, h₁, M₂, M₁, Fmap.disjoint_sym _ _ D, U⟩
  · rintro h ⟨h₁, h₂, M₁, M₂, D, U⟩
    rw [Fmap.union_comm_of_disjoint _ _ D] at U
    exact ⟨h₂, h₁, M₂, M₁, Fmap.disjoint_sym _ _ D, U⟩

theorem hstar_assoc (H₁ H₂ H₃ : HProp) :
    (H₁ \* H₂) \* H₃ = H₁ \* (H₂ \* H₃) := by
  apply himpl_antisym <;> intro h
  · rintro ⟨h', h₃, ⟨h₁, h₂, M₃, M₄, D', U'⟩, M₂, D, U⟩
    subst h'
    refine ⟨h₁, h₂ \+ h₃, M₃, ?_, ?_, ?_⟩
    · exact hstar_intro _ _ _ _ M₄ M₂ (by heap_disjoint)
    · heap_disjoint
    · heap_eq
  · rintro ⟨h₁, h', M₁, ⟨h₂, h₃, M₃, M₄, D', U'⟩, D, U⟩
    subst h'
    refine ⟨h₁ \+ h₂, h₃, ?_, M₄, ?_, ?_⟩
    · exact hstar_intro _ _ _ _ M₁ M₃ (by heap_disjoint)
    · heap_disjoint
    · heap_eq

theorem hstar_hempty_l (H : HProp) :
    \[] \* H = H := by
  apply himpl_antisym <;> intro h
  · rintro ⟨h₁, h₂, M₁, M₂, D, U⟩
    unfold hempty at M₁
    subst M₁ U
    rw [Fmap.union_empty_l]
    exact M₂
  · intro M
    refine ⟨Fmap.empty, h, ?_, M, ?_, ?_⟩
    · rfl
    · heap_disjoint
    · heap_eq

theorem hstar_hexists {A : Sort u} (J : A → HProp) (H : HProp) :
    (hexists J) \* H = hexists (fun x => (J x) \* H) := by
  apply himpl_antisym <;> intro h
  · rintro ⟨h₁, h₂, ⟨x, M₁⟩, M₂, D, U⟩
    exact ⟨x, h₁, h₂, M₁, M₂, D, U⟩
  · rintro ⟨x, ⟨h₁, h₂, M₁, M₂, D, U⟩⟩
    refine ⟨h₁, h₂, ?_, M₂, D, U⟩
    exact ⟨x, M₁⟩

theorem hstar_hforall (H : HProp) {A : Type} (J : A → HProp) :
    (hforall J) \* H ==> hforall (J \*+ H) := by
  intro h M
  obtain ⟨h₁, h₂, M₁, M₂, D, U⟩ := M
  intro x
  exact ⟨h₁, h₂, M₁ x, M₂, D, U⟩

theorem himpl_frame_l (H₂ H₁ H₁' : HProp) :
    H₁ ==> H₁' →
    (H₁ \* H₂) ==> (H₁' \* H₂) := by
  rintro W h ⟨h₁, h₂, M₁, M₂, D, U⟩
  exact ⟨h₁, h₂, W h₁ M₁, M₂, D, U⟩
```,
  "hstar_hempty_r": ```lean
-- TLC의 `neutral_r_of_comm_neutral_l` 대신 교환 법칙으로 바로 증명합니다.
theorem hstar_hempty_r (H : HProp) :
    H \* \[] = H := by
  rw [hstar_comm]
  apply hstar_hempty_l

theorem himpl_frame_r (H₁ H₂ H₂' : HProp) :
    H₂ ==> H₂' →
    (H₁ \* H₂) ==> (H₁ \* H₂') := by
  intro M
  rw [hstar_comm H₁, hstar_comm H₁]
  exact himpl_frame_l _ _ _ M
```,
  // hpure의 성질
  "hstar_hpure_l": ```lean
theorem hstar_hpure_l (P : Prop) (H : HProp) (h : Heap) :
    (\[P] \* H) h = (P ∧ H h) := by
  apply propext
  unfold hpure
  rw [hstar_hexists]
  rw [hstar_hempty_l]
  exact ⟨fun ⟨p, M⟩ => ⟨p, M⟩, fun ⟨p, M⟩ => ⟨p, M⟩⟩

theorem himpl_hstar_hpure_r (P : Prop) (H H' : HProp) :
    P →
    (H ==> H') →
    H ==> (\[P] \* H') := by
  intro HP W h K
  rw [hstar_hpure_l]
  exact ⟨HP, W h K⟩

theorem himpl_hstar_hpure_l (P : Prop) (H H' : HProp) :
    (P → H ==> H') →
    (\[P] \* H) ==> H' := by
  intro W h Hh
  rw [hstar_hpure_l] at Hh
  exact W Hh.1 h Hh.2
```,
  // hexists의 성질
  "himpl_hexists_l": ```lean
theorem himpl_hexists_l {A : Type} (H : HProp) (J : A → HProp) :
    (∀ x, J x ==> H) →
    (hexists J) ==> H := by
  intro W h ⟨x, Hh⟩
  exact W x h Hh

theorem himpl_hexists_r {A : Type} (x : A) (H : HProp) (J : A → HProp) :
    (H ==> J x) →
    H ==> (hexists J) := by
  intro W h K
  exact ⟨x, W h K⟩

theorem himpl_hexists {A : Type} (J₁ J₂ : A → HProp) :
    J₁ ===> J₂ →
    hexists J₁ ==> hexists J₂ := by
  intro W
  apply himpl_hexists_l
  intro x
  exact himpl_hexists_r x _ _ (W x)
```,
  // hforall의 성질
  "himpl_hforall_r": ```lean
theorem himpl_hforall_r {A : Type} (J : A → HProp) (H : HProp) :
    (∀ x, H ==> J x) →
    H ==> (hforall J) := by
  intro M h Hh x
  exact M x h Hh

theorem himpl_hforall_l {A : Type} (x : A) (J : A → HProp) (H : HProp) :
    (J x ==> H) →
    (hforall J) ==> H := by
  intro M h Hh
  exact M h (Hh x)

theorem himpl_hforall {A : Type} (J₁ J₂ : A → HProp) :
    J₁ ===> J₂ →
    hforall J₁ ==> hforall J₂ := by
  intro W
  apply himpl_hforall_r
  intro x
  exact himpl_hforall_l x _ _ (W x)
```,
  // hsingle의 성질
  "hstar_hsingle_same_loc": ```lean
theorem hstar_hsingle_same_loc (p : Loc) (v₁ v₂ : Val) :
    (p ~~> v₁) \* (p ~~> v₂) ==> \[False] := by
  unfold hsingle
  rintro h ⟨h₁, h₂, E₁, E₂, D, E⟩
  exfalso
  subst E₁ E₂
  exact Fmap.disjoint_single_single_same_inv _ _ _ D
```,
  // 함축을 단순화하는 기본 택틱
  "함축을 단순화하는 기본 택틱 1": ```lean
-- Lean에는 `auto`가 쓰는 힌트 데이터베이스가 없으므로 Coq의
-- `Hint Rewrite … : hstar`와 `autorewrite with hstar`는 `simp only`로 옮깁니다.
-- `match goal`의 패턴은 아래의 `xsimpl_step`이 비교합니다.

/-- `xsimpl_step`: 목표 `H₁ ==> H₂`의 모양을 Coq `xsimpl`의 `match goal`과
    같은 순서로 (구문적으로) 비교해 처음으로 맞는 규칙을 적용합니다. 맞는
    규칙이 없으면 실패합니다. -/
scoped syntax (name := xsimplStep) "xsimpl_step" : tactic

open Lean Elab Tactic Meta in
/-- `hstar a b`이면 `(a, b)` -/
def hstarArgs? (e : Expr) : Option (Expr × Expr) :=
  if e.isAppOfArity ``hstar 2 then some (e.getArg! 0, e.getArg! 1) else none

open Lean Elab Tactic Meta in
elab_rules : tactic
  | `(tactic| xsimpl_step) => withMainContext do
    -- `have` 뒤의 목표는 주석(`mdata`)에 싸여 있으므로 벗겨 내고 비교합니다.
    let t := (← instantiateMVars (← getMainTarget)).cleanupAnnotations
    unless t.isAppOfArity ``himpl 2 do
      throwError "xsimpl_step: the goal is not an entailment"
    let l := t.getArg! 0
    let r := t.getArg! 1
    let mut alts : Array (TSyntax `tactic) := #[]
    if let (some (l₁, l₂), some (r₁, r₂)) := (hstarArgs? l, hstarArgs? r) then
      if l₁ == r₁ then alts := alts.push (← `(tactic| apply himpl_frame_r))
      if l₂ == r₂ then alts := alts.push (← `(tactic| apply himpl_frame_l))
      if l₂ == r₁ then alts := alts.push (← `(tactic| (rw [hstar_comm]; apply himpl_frame_r)))
      if l₁ == r₂ then alts := alts.push (← `(tactic| (rw [hstar_comm]; apply himpl_frame_l)))
    if l == r then alts := alts.push (← `(tactic| apply himpl_refl))
    if r.isMVar then alts := alts.push (← `(tactic| apply himpl_refl))
    for alt in alts do
      let s ← saveState
      try
        evalTactic alt
        return
      catch _ =>
        s.restore
    throwError "xsimpl_step: no pattern applies"

/-- `xsimpl`: 함축 관계에 대해 즉각적인 단순화를 수행합니다. -/
scoped syntax (name := xsimplTac) "xsimpl" : tactic

open Lean Elab Tactic Meta in
elab_rules : tactic
  | `(tactic| xsimpl) => focus do
    -- try solve [ apply qimpl_refl ]
    evalTactic (← `(tactic| try (apply qimpl_refl; done)))
    if (← getGoals).isEmpty then return
    -- try match goal with ⊢ _ ===> _ => intros ? end
    if (← instantiateMVars (← getMainTarget)).cleanupAnnotations.isAppOf ``qimpl then
      evalTactic (← `(tactic| intro _))
    -- autorewrite with hstar
    evalTactic (← `(tactic| simp -failIfUnchanged only [hstar_assoc, hstar_hempty_l,
      hstar_hempty_r]))
    -- repeat match goal with …
    evalTactic (← `(tactic| repeat xsimpl_step))

-- Coq의 `xsimpl*`(`xsimpl; auto_star`)는 옮기지 않습니다. `xsimpl` 뒤에 필요한
-- 택틱을 직접 씁니다.
```,
  "xchange_lemma": ```lean
theorem xchange_lemma (H₁ H₁' : HProp) :
    H₁ ==> H₁' → ∀ (H H' H₂ : HProp),
    H ==> H₁ \* H₂ →
    H₁' \* H₂ ==> H' →
    H ==> H' := by
  intro M₁ H H' H₂ M₂ M₃
  refine himpl_trans _ _ _ M₂ ?_
  refine himpl_trans _ _ _ ?_ M₃
  apply himpl_frame_l
  exact M₁

/-- `xchange M`: `M : H₁ ==> H₁'`로 함축의 좌변을 바꿉니다. Coq판과 달리 `M`의
    남은 인자를 채워 주지 않으므로, `xchange (L p v₁ v₂)`처럼 인자를 밝혀
    씁니다. -/
scoped macro "xchange " M:term : tactic =>
  `(tactic| (apply xchange_lemma _ _ $M <;> xsimpl))
```,
  // 분리 논리
  // 분리 논리 삼중쌍의 정의
  "triple": ```lean
def Triple (t : Trm) (H : HProp) (Q : Val → HProp) : Prop :=
  ∀ s, H s → Eval s t Q
```,
  // 옴니 큰 걸음 의미론의 핵심 성질
  "eval_conseq": ```lean
theorem eval_conseq (s : Heap) (t : Trm) (Q₁ Q₂ : Val → HProp) :
    Eval s t Q₁ →
    Q₁ ===> Q₂ →
    Eval s t Q₂ := by
  intro M W
  have W' : ∀ v h, Q₁ v h → Q₂ v h := W
  clear W
  induction M <;> solve_by_elim (maxDepth := 10) [Eval.val, Eval.fix, Eval.appFix, Eval.let,
    Eval.if, Eval.add, Eval.div, Eval.rand, Eval.ref, Eval.get, Eval.set, Eval.free]

theorem eval_frame (h₁ h₂ : Heap) (t : Trm) (Q : Val → HProp) :
    Eval h₁ t Q →
    Fmap.Disjoint h₁ h₂ →
    Eval (Fmap.union h₁ h₂) t (Q \*+ (· = h₂)) := by
  intro M HD
  induction M generalizing h₂ <;>
    try solve_by_elim (maxDepth := 10) [hstar_intro, Eval.val, Eval.fix, Eval.appFix, Eval.if,
      Eval.add, Eval.div, Eval.rand]
  case «let» M₁ M₂ IH₁ IH₂ =>
    have IH₁ := IH₁ _ HD
    apply Eval.let IH₁
    intro v₁ s₂ HK
    obtain ⟨h₁', h₂', K₁', K₂', KD, KU⟩ := HK
    subst K₂' KU
    exact IH₂ _ _ K₁' _ KD
  case ref M =>
    apply Eval.ref
    intro p Hp
    rw [Fmap.indom_union_eq] at Hp
    simp only [not_or] at Hp
    obtain ⟨Hp₁, Hp₂⟩ := Hp
    rw [Fmap.update_union_not_r _ _ _ _ Hp₂]
    apply hstar_intro
    · exact M _ Hp₁
    · rfl
    · exact Fmap.disjoint_update_not_r _ _ _ _ HD Hp₂
  case get D K =>
    apply Eval.get
    · rw [Fmap.indom_union_eq]
      exact Or.inl D
    · rw [Fmap.read_union_l _ _ _ D]
      exact hstar_intro _ _ _ _ K rfl HD
  case set D K =>
    apply Eval.set
    · rw [Fmap.indom_union_eq]
      exact Or.inl D
    · rw [Fmap.update_union_l _ _ _ _ D]
      apply hstar_intro
      · exact K
      · rfl
      · exact Fmap.disjoint_update_l _ _ _ _ HD D
  case free D K =>
    apply Eval.free
    · rw [Fmap.indom_union_eq]
      exact Or.inl D
    · rw [Fmap.remove_disjoint_union_l _ _ _ D HD]
      apply hstar_intro
      · exact K
      · rfl
      · exact Fmap.disjoint_remove_l _ _ _ HD
```,
  // 구조 규칙
  "triple_conseq": ```lean
theorem triple_conseq (t : Trm) (H' : HProp) (Q' : Val → HProp) (H : HProp)
    (Q : Val → HProp) :
    Triple t H' Q' →
    H ==> H' →
    Q' ===> Q →
    Triple t H Q := by
  unfold Triple
  intro M MH MQ s HF
  exact eval_conseq _ _ _ _ (M s (MH s HF)) MQ

theorem triple_frame (t : Trm) (H : HProp) (Q : Val → HProp) (H' : HProp) :
    Triple t H Q →
    Triple t (H \* H') (Q \*+ H') := by
  intro M h HF
  obtain ⟨h₁, h₂, M₁, M₂, MD, MU⟩ := HF
  subst MU
  have M := M _ M₁
  apply eval_conseq
  · exact eval_frame _ _ _ _ M MD
  · xsimpl
    rintro h' rfl
    exact M₂

theorem triple_hexists (t : Trm) {A : Type} (J : A → HProp) (Q : Val → HProp) :
    (∀ (x : A), Triple t (J x) Q) →
    Triple t (hexists J) Q := by
  intro M h ⟨x, Hh⟩
  exact M x h Hh

theorem triple_hpure (t : Trm) (P : Prop) (H : HProp) (Q : Val → HProp) :
    (P → Triple t H Q) →
    Triple t (\[P] \* H) Q := by
  intro M h ⟨h₁, h₂, M₁, M₂, D, U⟩
  obtain ⟨M₁, HP⟩ := M₁
  unfold hempty at HP
  subst HP U
  rw [Fmap.union_empty_l]
  exact M M₁ _ M₂
```,
  // 항에 대한 추론 규칙
  "triple_val": ```lean
theorem triple_val (v : Val) (H : HProp) (Q : Val → HProp) :
    H ==> Q v →
    Triple (Trm.val v) H Q := by
  intro M s Hs
  exact Eval.val (M s Hs)

theorem triple_fix (f x : Var) (t₁ : Trm) (H : HProp) (Q : Val → HProp) :
    H ==> Q (Val.fix f x t₁) →
    Triple (Trm.fix f x t₁) H Q := by
  intro M s Hs
  exact Eval.fix (M s Hs)

theorem triple_if (b : Bool) (t₁ t₂ : Trm) (H : HProp) (Q : Val → HProp) :
    Triple (if b then t₁ else t₂) H Q →
    Triple (Trm.if b t₁ t₂) H Q := by
  intro M s Hs
  exact Eval.if (M s Hs)

theorem triple_app_fix (v₁ v₂ : Val) (f x : Var) (t₁ : Trm) (H : HProp)
    (Q : Val → HProp) :
    v₁ = Val.fix f x t₁ →
    Triple (subst x v₂ (subst f v₁ t₁)) H Q →
    Triple (Trm.app v₁ v₂) H Q := by
  intro E M s Hs
  exact Eval.appFix E (M s Hs)

theorem triple_let (x : Var) (t₁ t₂ : Trm) (Q₁ : Val → HProp) (H : HProp)
    (Q : Val → HProp) :
    Triple t₁ H Q₁ →
    (∀ v₁, Triple (subst x v₁ t₂) (Q₁ v₁) Q) →
    Triple (Trm.let x t₁ t₂) H Q := by
  intro M₁ M₂ s Hs
  exact Eval.let (M₁ s Hs) (fun v₁ s₂ K => M₂ v₁ s₂ K)
```,
  // 기본 연산의 명세
  "triple_add": ```lean
theorem triple_add (n₁ n₂ : Int) :
    Triple (Prim.add n₁ n₂)
      \[]
      (fun r => \[r = Val.int (n₁ + n₂)]) := by
  intro s Hs
  apply Eval.add
  exact ⟨rfl, Hs⟩

theorem triple_div (n₁ n₂ : Int) :
    n₂ ≠ 0 →
    Triple (Prim.div n₁ n₂)
      \[]
      (fun r => \[r = Val.int (Int.tdiv n₁ n₂)]) := by
  intro Hn₂ s Hs
  apply Eval.div Hn₂
  exact ⟨rfl, Hs⟩

theorem triple_rand (n : Int) :
    n > 0 →
    Triple (Prim.rand n)
      \[]
      (fun r => \[∃ n₁, r = Val.int n₁ ∧ 0 ≤ n₁ ∧ n₁ < n]) := by
  intro Hn₂ s Hs
  apply Eval.rand Hn₂
  intro n₁ Hn₁
  exact ⟨⟨n₁, rfl, Hn₁⟩, Hs⟩

theorem triple_ref (v : Val) :
    Triple (Prim.ref v)
      \[]
      (fun r => \exists p, \[r = Val.loc p] \* p ~~> v) := by
  intro s₁ K
  apply Eval.ref
  intro p D
  unfold hempty at K
  subst K
  rw [Fmap.update_empty]
  refine ⟨p, ?_⟩
  dsimp only
  rw [hstar_hpure_l]
  exact ⟨rfl, rfl⟩

theorem triple_get (v : Val) (p : Loc) :
    Triple (Prim.get p)
      (p ~~> v)
      (fun r => \[r = v] \* (p ~~> v)) := by
  intro s K
  unfold hsingle at K
  subst K
  apply Eval.get
  · exact Fmap.indom_single _ _
  · rw [hstar_hpure_l]
    refine ⟨?_, rfl⟩
    rw [Fmap.read_single]

theorem triple_set (w : Val) (p : Loc) (v : Val) :
    Triple (Prim.set (Val.loc p) v)
      (p ~~> w)
      (fun _ => (p ~~> v)) := by
  intro s₁ K
  unfold hsingle at K
  subst K
  apply Eval.set
  · exact Fmap.indom_single _ _
  · rw [Fmap.update_single]
    rfl

theorem triple_free (p : Loc) (v : Val) :
    Triple (Prim.free (Val.loc p))
      (p ~~> v)
      (fun _ => \[]) := by
  intro s₁ K
  unfold hsingle at K
  subst K
  apply Eval.free
  · exact Fmap.indom_single _ _
  · rw [Fmap.remove_single]
    rfl
```,
  // 보너스: 증명 예제
  "incr": ```lean
def incr : Val :=
  Val.fix "f" "p" (
    Trm.let "n" (Trm.app Prim.get (Trm.var "p")) (
    Trm.let "m" (Trm.app (Trm.app Prim.add
                             (Trm.var "n")) (Val.int 1)) (
    Trm.app (Trm.app Prim.set (Trm.var "p")) (Trm.var "m"))))
```,
  "triple_incr": ```lean
theorem triple_incr (p : Loc) (n : Int) :
    Triple (Trm.app incr p)
      (p ~~> n)
      (fun _ => p ~~> ↑(n + 1)) := by
```,
  "보너스: 증명 예제 1": ```lean
  apply triple_app_fix
  · rfl
  simp [subst, var_eq]
  apply triple_let
  · apply triple_get
  intro n'
  simp [subst, var_eq]
  apply triple_hpure
  rintro rfl
  apply triple_let
  · apply triple_conseq _ _ _ _ _ (triple_frame _ _ _ _ (triple_add _ _))
    · xsimpl
    · xsimpl
  intro m'
  simp [subst, var_eq]
  apply triple_hpure
  rintro rfl
  apply triple_set

end SLF.LibSepMinimal
```,
  // 이 장보다 나중에 이 판에 들어온 장으로 가는 링크
  "링크 slf-Triples": body => link(<slf-Triples>, body),
  "링크 slf-Rules": body => link(<slf-Rules>, body),
)

#libsepminimal(..side(ids, parts, tokens: tokens))

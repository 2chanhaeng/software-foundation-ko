// Norm: STLC의 정규화: 이 판의 몫. 본문은 /common/plf/norm.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/plf/norm.typ": norm
#show: chapter

#let ids = (
  "Norm": <plf-Norm>,
  "언어": <plf-Norm--1>,
  "구문과 연산 의미론": <plf-Norm--1-1>,
  "치환": <plf-Norm--1-2>,
  "축약": <plf-Norm--1-3>,
  "타이핑": <plf-Norm--1-4>,
  "약화": <plf-Norm--1-5>,
  "치환 (2)": <plf-Norm--1-6>,
  "보존": <plf-Norm--1-7>,
  "자유 변수와 닫힌 항": <plf-Norm--1-8>,
  "결정성": <plf-Norm--1-9>,
  "정규화": <plf-Norm--2>,
  "첫 번째 증명 시도": <plf-Norm--2-1>,
  "N 관계": <plf-Norm--2-2>,
  "N_T 소속 여부의 축약 불변성": <plf-Norm--2-3>,
  "두 번째 증명 시도": <plf-Norm--2-4>,
  "닫는 다중 치환과 인스턴스화": <plf-Norm--2-5>,
  "치환에 관한 추가 사실": <plf-Norm--2-5-1>,
  "다중 치환의 성질": <plf-Norm--2-5-2>,
  "인스턴스화의 일반적인 성질": <plf-Norm--2-5-3>,
  "N 인스턴스화의 성질": <plf-Norm--2-6>,
  "다단계 진행에 대한 합동 보조정리": <plf-Norm--2-7>,
  "N을 이용한 완성된 증명": <plf-Norm--2-8>,
  "논리적 술어를 통한 타입 안전성 (선택 사항)": <plf-Norm--3>,
  "첫 번째 증명 시도 (2)": <plf-Norm--3-1>,
  "St 술어와 Sv 술어": <plf-Norm--3-2>,
  "의미론적 타이핑": <plf-Norm--3-3>,
  "의미론적 타이핑의 예": <plf-Norm--3-3-1>,
  "치환과 인스턴스화의 추가 성질": <plf-Norm--3-4>,
  "다단계 진행에 관한 역전 보조정리": <plf-Norm--3-5>,
  "구문적 타이핑은 의미론적 타이핑을 함의한다": <plf-Norm--3-6>,
  "안전성 정리": <plf-Norm--3-7>,
  "plf-Bib-Pierce-2002": <plf-Bib-Pierce-2002>,
  "plf-Bib-Ahmed-2015": <plf-Bib-Ahmed-2015>,
  "MoreStlc": <plf-MoreStlc>,
  "Smallstep": <plf-Smallstep>,
  "plf-Bib-Mitchell-1996": <plf-Bib-Mitchell-1996>,
  "StlcProp": <plf-StlcProp>,
)

#let tokens = (
  "bool": (body: [`Bool`], batchim: true, rieul: true),
  "value t": (body: [`t.IsValue`], batchim: false),
  "value__normal": (body: [`value_normal`], batchim: true, rieul: true),
  "normalizing step": (body: [`Normalizing Step`], batchim: true),
  "T": (body: [`τ`], batchim: false),
  "T₁": (body: [`τ₁`], batchim: true, rieul: true),
  "T₂": (body: [`τ₂`], batchim: false),
  "(T₁": (body: [`(τ₁`], batchim: true, rieul: true),
  "T₂)": (body: [`τ₂)`], batchim: false),
  "Ti": (body: [`τi`], batchim: false),
  "Tn": (body: [`τn`], batchim: true),
  "N_T": (body: [`N_τ`], batchim: false),
  "N_T₂": (body: [`N_τ₂`], batchim: false),
  "N_(T₁→T₂)": (body: [`N_(τ₁→τ₂)`], batchim: false),
  "\\x : T₁, t₂": (body: [`λ x : τ₁ . t₂`], batchim: false),
  "x₁:T₁,..xn:Tn |-- t : T": (body: [`x₁:τ₁, …, xn:τn ⊢ t ⦂ τ`], batchim: false),
  "Abs": (body: [`abs`], batchim: false),
  "App": (body: [`app`], batchim: true),
  "Fixpoint": (body: [`def`], batchim: false),
  "Gamma": (body: [`Γ`], batchim: false),
)

#let parts = (
  // Norm
  "Norm 1": ```lean
-- 이 장은 Andrew Tolmach가 쓰고 관리합니다

namespace Norm

open scoped MyGetElem
```,
  "연습문제 norm_fail": body => exercise(stars: 2, name: "norm_fail", manual: true, body),
  "manual_grade_for_norm_fail": ```lean
--  여기를 채우세요
```,
  // 언어
  "inv": none,
  // 구문과 연산 의미론
  "ty": [
```lean
inductive Ty where
  | bool
  | arrow (τ₁ τ₂ : Ty)
  | prod (τ₁ τ₂ : Ty)

inductive Tm where
  -- 순수 STLC
  | var (x : String)
  | app (t₁ t₂ : Tm)
  | abs (x : String) (τ : Ty) (t : Tm)
  -- 불리언
  | tru
  | fls
  | ite (t₁ t₂ t₃ : Tm)
  -- 쌍
  | pair (t₁ t₂ : Tm)
  | fst (t : Tm)
  | snd (t : Tm)
```

```lean
scoped syntax:50 stlcTy:51 " × " stlcTy:50 : stlcTy
scoped syntax:max " ( " stlcTm:60 " , " stlcTm:60 " ) " : stlcTm

namespace Elab

open StlcCommon
open Lean Meta Elab Term

def language : Language where
  tyType := ``Ty
  tmType := ``Tm
  arrowCtor := ``Ty.arrow
  varCtor := ``Tm.var
  appCtor := ``Tm.app
  absCtor := ``Tm.abs
  -- 뒤에서 정의함
  subst := `Norm.subst
  hasType := `Norm.HasType

def normTyHandler : TyElabHandler :=
  fun recur k T => do
    match T with
    | `(stlcTy| Bool) =>
        return mkConst ``Ty.bool
    | `(stlcTy| $T₁:stlcTy × $T₂:stlcTy) => do
        let T₁ ← recur T₁
        let T₂ ← recur T₂
        return mkApp2 (mkConst ``Ty.prod) T₁ T₂
    | _ => k T

def tyHandlers : TyElabHandler :=
  normTyHandler.orElse (commonTyHandler language)

partial def elabTy : TyElab :=
  tyHandlers elabTy <| unsupportedTy language

def normTmHandler : TmElabHandler :=
  fun recur k Γ free t => do
    match t with
    | `(stlcTm| true) =>
        return (mkConst ``Tm.tru, free)
    | `(stlcTm| false) =>
        return (mkConst ``Tm.fls, free)
    | `(stlcTm| Bool) =>
        throwError "`Bool` is not a valid term."
    | `(stlcTm| if $c:stlcTm then $t:stlcTm else $e:stlcTm) => do
        let (c, free) ← recur Γ free c
        let (t, free) ← recur Γ free t
        let (e, free) ← recur Γ free e
        return (mkApp3 (mkConst ``Tm.ite) c t e, free)
    | `(stlcTm| ($t₁:stlcTm, $t₂:stlcTm)) => do
        let (t₁, free) ← recur Γ free t₁
        let (t₂, free) ← recur Γ free t₂
        return (mkApp2 (mkConst ``Tm.pair) t₁ t₂, free)
    | `(stlcTm| fst $t:stlcTm) => do
        let (t, free) ← recur Γ free t
        return (mkApp (mkConst ``Tm.fst) t, free)
    | `(stlcTm| snd $t:stlcTm) => do
        let (t, free) ← recur Γ free t
        return (mkApp (mkConst ``Tm.snd) t, free)
    | _ => k Γ free t

def tmHandlers : TmElabHandler :=
  normTmHandler.orElse (commonTmHandler language elabTy)

partial def elabTm : TmElab :=
  tmHandlers elabTm unsupportedTm

def elabCtx : CtxElab := elabCtxCommon language elabTy

@[scoped term_elab StlcCommon.bracket]
def elabBracket : TermElab :=
  fun stx expectedType? => do
    let `(<{ $q:stlcQuoted }>) := stx
      | throwUnsupportedSyntax
    elabQuoted language elabTy elabTm elabCtx q expectedType?

end Elab

open scoped Elab

namespace Delab

open StlcCommon Elab Delab
open Lean PrettyPrinter Delaborator

@[app_unexpander Ty.bool]
private def Ty.unexpandBool : Unexpander
  | stx => do
      let Bool := mkObjectIdentFrom stx "Bool"
      let T ← `(stlcTy| $Bool:ident)
      `(<{ $T:stlcTy }>)

@[app_unexpander Ty.arrow]
private def Ty.unexpandArrow : Unexpander := Delab.unexpandArrow

@[app_unexpander Ty.prod]
private def Ty.unexpandProd : Unexpander
  | `($_ $T₁ $T₂) => do
      let T₁' := getTy T₁
      let T₂' := getTy T₂
      `(<{ $T₁':stlcTy × $T₂':stlcTy }>)
  | _ => throw ()

private def reservedNames : String → Bool
  | "true" | "false" | "Bool" | "fst" | "snd" => true
  | _ => false

@[app_unexpander Tm.var]
private def Tm.unexpandVar : Unexpander :=
  Delab.unexpandVar reservedNames ``Tm.var

@[app_delab Tm.var]
private def Tm.delabVar : Delab := Delab.delabVar ``Tm.var

@[app_unexpander Tm.app]
private def Tm.unexpandApp : Unexpander := Delab.unexpandApp

@[app_unexpander Tm.abs]
private def Tm.unexpandAbs : Unexpander := Delab.unexpandAbs

@[app_unexpander Tm.tru]
private def Tm.unexpandTru : Unexpander
  | stx => do
      let tru := mkObjectIdentFrom stx "true"
      let t ← `(stlcTm| $tru:ident)
      `(<{ $t:stlcTm }>)

@[app_unexpander Tm.fls]
private def Tm.unexpandFls : Unexpander
  | stx => do
      let fls := mkObjectIdentFrom stx "false"
      let t ← `(stlcTm| $fls:ident)
      `(<{ $t:stlcTm }>)

@[app_unexpander Tm.ite]
private def Tm.unexpandIte : Unexpander
  | `($_ $c $t $e) => do
      let c' := getTm c
      let t' := getTm t
      let e' := getTm e
      `(<{ if $c':stlcTm then $t':stlcTm else $e':stlcTm }>)
  | _ => throw ()

@[app_unexpander Tm.pair]
private def Tm.unexpandPair : Unexpander
  | `($_ $t₁ $t₂) => do
      let t₁' := getTm t₁
      let t₂' := getTm t₂
      `(<{ ($t₁':stlcTm, $t₂':stlcTm) }>)
  | _ => throw ()

@[app_unexpander Tm.fst]
private def Tm.unexpandFst : Unexpander
  | stx@`($_ $t) => do
      let fst := mkObjectIdentFrom stx "fst"
      let t' := getTm t
      `(<{ $fst:ident $t':stlcTm }>)
  | _ => throw ()

@[app_unexpander Tm.snd]
private def Tm.unexpandSnd : Unexpander
  | stx@`($_ $t) => do
      let snd := mkObjectIdentFrom stx "snd"
      let t' := getTm t
      `(<{ $snd:ident $t':stlcTm }>)
  | _ => throw ()

end Delab
```
],
  // 치환
  "subst": [
```lean
def subst (x : String) (s : Tm) (t : Tm) : Tm :=
  match t with
  | .var y =>
      if x = y then s else t
  | .abs y τ t₁ =>
      if x = y then t else <{ λ y : τ . [x := s] t₁ }>
  | .app t₁ t₂ =>
      <{ ([x := s] t₁) ([x := s] t₂) }>
  | .tru =>
      <{ true }>
  | .fls =>
      <{ false }>
  | .ite t₁ t₂ t₃ =>
      <{ if [x := s] t₁ then [x := s] t₂ else [x := s] t₃ }>
  | .pair t₁ t₂ =>
      <{ ([x := s] t₁, [x := s] t₂) }>
  | .fst t₀ =>
      <{ fst ([x := s] t₀) }>
  | .snd t₀ =>
      <{ snd ([x := s] t₀) }>
```

```lean
open Lean PrettyPrinter in
@[app_unexpander subst]
def unexpandSubst : Unexpander := StlcCommon.Delab.unexpandSubst
```
],
  // 축약
  "value": ```lean
inductive Tm.IsValue : Tm → Prop where
  | abs (x : String) (τ₂ : Ty) (t₁ : Tm) :
      IsValue <{ λ x : τ₂ . t₁ }>
  | tru :
      IsValue <{ true }>
  | fls :
      IsValue <{ false }>
  | pair (v₁ v₂ : Tm) (hv₁ : v₁.IsValue) (hv₂ : v₂.IsValue) :
      IsValue <{ (v₁, v₂) }>

section
set_option hygiene false in
local notation:40 t:41 " ⟶ " t':41 => Step t t'

inductive Step : Tm → Tm → Prop where
  | appAbs (x : String) (τ₂ : Ty) (t₁ v₂ : Tm) (hv : v₂.IsValue) :
      <{ (λ x : τ₂ . t₁) v₂ }> ⟶ <{ [x := v₂] t₁ }>
  | app1 (t₁ t₁' t₂ : Tm) (h : t₁ ⟶ t₁') :
      <{ t₁ t₂ }> ⟶ <{ t₁' t₂ }>
  | app2 (v₁ t₂ t₂' : Tm) (hv : v₁.IsValue) (h : t₂ ⟶ t₂') :
      <{ v₁ t₂ }> ⟶ <{ v₁ t₂' }>
  | ifTrue (t₁ t₂ : Tm) :
      <{ if true then t₁ else t₂ }> ⟶ t₁
  | ifFalse (t₁ t₂ : Tm) :
      <{ if false then t₁ else t₂ }> ⟶ t₂
  | ifStep (t₁ t₁' t₂ t₃ : Tm) (h : t₁ ⟶ t₁') :
      <{ if t₁ then t₂ else t₃ }> ⟶ <{ if t₁' then t₂ else t₃ }>
  | pair1 (t₁ t₁' t₂ : Tm) (h : t₁ ⟶ t₁') :
      <{ (t₁, t₂) }> ⟶ <{ (t₁', t₂) }>
  | pair2 (v₁ t₂ t₂' : Tm) (hv : v₁.IsValue) (h : t₂ ⟶ t₂') :
      <{ (v₁, t₂) }> ⟶ <{ (v₁, t₂') }>
  | fst1 (t₀ t₀' : Tm) (h : t₀ ⟶ t₀') :
      <{ fst t₀ }> ⟶ <{ fst t₀' }>
  | fstPair (v₁ v₂ : Tm) (hv₁ : v₁.IsValue) (hv₂ : v₂.IsValue) :
      <{ fst (v₁, v₂) }> ⟶ v₁
  | snd1 (t₀ t₀' : Tm) (h : t₀ ⟶ t₀') :
      <{ snd t₀ }> ⟶ <{ snd t₀' }>
  | sndPair (v₁ v₂ : Tm) (hv₁ : v₁.IsValue) (hv₂ : v₂.IsValue) :
      <{ snd (v₁, v₂) }> ⟶ v₂
end

scoped notation:40 t:41 " ⟶ " t':41 => Step t t'
scoped notation:40 t:41 " ⟶* " t':41 => Multi Step t t'

theorem value_normal {t : Tm} (h : t.IsValue) : IsNormalForm Step t := by
  induction h with
  | abs | tru | fls =>
    intro ⟨t', hs⟩
    cases hs
  | pair v₁ v₂ _ _ ih₁ ih₂ =>
    intro ⟨t', hs⟩
    cases hs with
    | pair1 _ t₁' _ h => exact ih₁ ⟨t₁', h⟩
    | pair2 _ _ t₂' _ h => exact ih₂ ⟨t₂', h⟩
```,
  // 타이핑
  "context": [
```lean
abbrev Context := PartialMap String Ty

inductive HasType : Context → Tm → Ty → Prop where
  -- 순수 STLC
  | var (Γ : Context) (x : String) (τ₁ : Ty) (h : Γ[x] = some τ₁) :
      <{ Γ ⊢ ~(Tm.var x) ⦂ τ₁ }>
  | abs (Γ : Context) (x : String) (τ₁ τ₂ : Ty) (t₁ : Tm)
      (h : <{ x ↦ τ₂ ; Γ ⊢ t₁ ⦂ τ₁ }>) :
      <{ Γ ⊢ λ x : τ₂ . t₁ ⦂ τ₂ → τ₁ }>
  | app (Γ : Context) (τ₁ τ₂ : Ty) (t₁ t₂ : Tm)
      (h₁ : <{ Γ ⊢ t₁ ⦂ τ₂ → τ₁ }>) (h₂ : <{ Γ ⊢ t₂ ⦂ τ₂ }>) :
      <{ Γ ⊢ t₁ t₂ ⦂ τ₁ }>
  -- 불리언
  | tru (Γ : Context) :
      <{ Γ ⊢ true ⦂ Bool }>
  | fls (Γ : Context) :
      <{ Γ ⊢ false ⦂ Bool }>
  | ite (Γ : Context) (t₁ t₂ t₃ : Tm) (τ₁ : Ty)
      (h₁ : <{ Γ ⊢ t₁ ⦂ Bool }>) (h₂ : <{ Γ ⊢ t₂ ⦂ τ₁ }>)
      (h₃ : <{ Γ ⊢ t₃ ⦂ τ₁ }>) :
      <{ Γ ⊢ if t₁ then t₂ else t₃ ⦂ τ₁ }>
  -- 쌍
  | pair (Γ : Context) (t₁ t₂ : Tm) (τ₁ τ₂ : Ty)
      (h₁ : <{ Γ ⊢ t₁ ⦂ τ₁ }>) (h₂ : <{ Γ ⊢ t₂ ⦂ τ₂ }>) :
      <{ Γ ⊢ (t₁, t₂) ⦂ τ₁ × τ₂ }>
  | fst (Γ : Context) (t₀ : Tm) (τ₁ τ₂ : Ty)
      (h : <{ Γ ⊢ t₀ ⦂ τ₁ × τ₂ }>) :
      <{ Γ ⊢ fst t₀ ⦂ τ₁ }>
  | snd (Γ : Context) (t₀ : Tm) (τ₁ τ₂ : Ty)
      (h : <{ Γ ⊢ t₀ ⦂ τ₁ × τ₂ }>) :
      <{ Γ ⊢ snd t₀ ⦂ τ₂ }>
```

```lean
open Lean PrettyPrinter in
@[app_unexpander HasType]
def HasType.unexpand : Unexpander := StlcCommon.Delab.unexpandHasType
```
],
  // 약화
  "weakening": ```lean
theorem weakening {Γ Γ' : Context} {t : Tm} {τ : Ty}
    (hi : Γ ⊆ Γ') (ht : <{ Γ ⊢ t ⦂ τ }>) : <{ Γ' ⊢ t ⦂ τ }> := by
  induction ht generalizing Γ' with
    (apply_rules [PartialMap.update_subset, HasType.var, HasType.abs,
      HasType.app, HasType.tru, HasType.fls, HasType.ite, HasType.pair,
      HasType.fst, HasType.snd])

theorem weakening_empty {Γ : Context} {t : Tm} {τ : Ty}
    (ht : <{ ∅ ⊢ t ⦂ τ }>) : <{ Γ ⊢ t ⦂ τ }> := by
  apply weakening _ ht
  intro x b h
  contradiction
```,
  // 치환 (2)
  "substitution_preserves_typing": ```lean
theorem substitution_preserves_typing (Γ : Context) (x : String)
    (τ' : Ty) (t v : Tm) (τ : Ty)
    (ht : <{ x ↦ τ' ; Γ ⊢ t ⦂ τ }>) (hv : <{ ∅ ⊢ v ⦂ τ' }>) :
    <{ Γ ⊢ [x := v] t ⦂ τ }> := by
  induction t generalizing Γ τ with
  | var y =>
    cases ht with
    | var _ _ _ h =>
      by_cases hxy : x = y
      · -- x = y
        subst hxy
        rw [PartialMap.update_eq, Option.some.injEq] at h
        subst h
        simp only [subst, ↓reduceIte]
        exact weakening_empty hv
      · -- x ≠ y
        rw [PartialMap.update_neq hxy] at h
        simp only [subst, hxy, ↓reduceIte]
        exact .var _ _ _ h
  | abs y σ t₁ ih =>
    cases ht with
    | abs _ _ _ _ _ h =>
      by_cases hxy : x = y
      · -- x = y
        subst hxy
        rw [PartialMap.update_shadow] at h
        simp only [subst, ↓reduceIte]
        exact .abs _ _ _ _ _ h
      · -- x ≠ y
        rw [PartialMap.update_permute (Ne.symm hxy)] at h
        simp only [subst, hxy, ↓reduceIte]
        exact .abs _ _ _ _ _ (ih _ _ h)
  | _ =>
    -- 나머지 경우는 `ht`의 유도를 한 단계 벗기고 귀납 가설을 쓰면 됩니다
    cases ht <;> simp only [subst] <;> constructor <;> solve_by_elim
```,
  // 보존
  "preservation": ```lean
theorem preservation {t t' : Tm} {τ : Ty}
    (ht : <{ ∅ ⊢ t ⦂ τ }>) (hs : t ⟶ t') : <{ ∅ ⊢ t' ⦂ τ }> := by
  generalize hΓ : (∅ : Context) = Γ at ht
  induction ht generalizing t' with
  | var | abs | tru | fls => cases hs
  | app Γ τ₁ τ₂ t₁ t₂ h₁ h₂ ih₁ ih₂ =>
    subst hΓ
    cases hs with
    | appAbs x _ t₁ _ _ =>
      cases h₁ with
      | abs _ _ _ _ _ h =>
        exact substitution_preserves_typing _ _ _ _ _ _ h h₂
    | app1 _ t₁' _ h => exact .app _ _ _ _ _ (ih₁ h rfl) h₂
    | app2 _ _ t₂' _ h => exact .app _ _ _ _ _ h₁ (ih₂ h rfl)
  | ite Γ t₁ t₂ t₃ τ₁ h₁ h₂ h₃ ih₁ =>
    subst hΓ
    cases hs with
    | ifTrue => exact h₂
    | ifFalse => exact h₃
    | ifStep _ t₁' _ _ h => exact .ite _ _ _ _ _ (ih₁ h rfl) h₂ h₃
  | pair Γ t₁ t₂ τ₁ τ₂ h₁ h₂ ih₁ ih₂ =>
    subst hΓ
    cases hs with
    | pair1 _ t₁' _ h => exact .pair _ _ _ _ _ (ih₁ h rfl) h₂
    | pair2 _ _ t₂' _ h => exact .pair _ _ _ _ _ h₁ (ih₂ h rfl)
  | fst Γ t₀ τ₁ τ₂ h ih =>
    subst hΓ
    cases hs with
    | fst1 _ t₀' hs => exact .fst _ _ _ _ (ih hs rfl)
    | fstPair => cases h with | pair _ _ _ _ _ h₁ _ => exact h₁
  | snd Γ t₀ τ₁ τ₂ h ih =>
    subst hΓ
    cases hs with
    | snd1 _ t₀' hs => exact .snd _ _ _ _ (ih hs rfl)
    | sndPair => cases h with | pair _ _ _ _ _ _ h₂ => exact h₂
```,
  // 자유 변수와 닫힌 항
  "appears_free_in": ```lean
section
set_option hygiene false in
local infix:50 " ∈ᶠ " => AppearsFreeIn

inductive AppearsFreeIn (x : String) : Tm → Prop where
  | var : x ∈ᶠ (Tm.var x)
  | app1 (t₁ t₂ : Tm) (h : x ∈ᶠ t₁) : x ∈ᶠ <{ t₁ t₂ }>
  | app2 (t₁ t₂ : Tm) (h : x ∈ᶠ t₂) : x ∈ᶠ <{ t₁ t₂ }>
  | abs (y : String) (τ₁₁ : Ty) (t₁₂ : Tm) (hne : y ≠ x) (h : x ∈ᶠ t₁₂) :
      x ∈ᶠ <{ λ y : τ₁₁ . t₁₂ }>
  -- 불리언
  | ite1 (t₁ t₂ t₃ : Tm) (h : x ∈ᶠ t₁) :
      x ∈ᶠ <{ if t₁ then t₂ else t₃ }>
  | ite2 (t₁ t₂ t₃ : Tm) (h : x ∈ᶠ t₂) :
      x ∈ᶠ <{ if t₁ then t₂ else t₃ }>
  | ite3 (t₁ t₂ t₃ : Tm) (h : x ∈ᶠ t₃) :
      x ∈ᶠ <{ if t₁ then t₂ else t₃ }>
  -- 쌍
  | pair1 (t₁ t₂ : Tm) (h : x ∈ᶠ t₁) : x ∈ᶠ <{ (t₁, t₂) }>
  | pair2 (t₁ t₂ : Tm) (h : x ∈ᶠ t₂) : x ∈ᶠ <{ (t₁, t₂) }>
  | fst (t : Tm) (h : x ∈ᶠ t) : x ∈ᶠ <{ fst t }>
  | snd (t : Tm) (h : x ∈ᶠ t) : x ∈ᶠ <{ snd t }>
end

scoped infix:50 " ∈ᶠ " => AppearsFreeIn

def Tm.Closed (t : Tm) : Prop := ∀ x, ¬ x ∈ᶠ t

theorem free_in_context (x : String) {t : Tm} {τ : Ty} {Γ : Context}
    (ha : x ∈ᶠ t) (ht : <{ Γ ⊢ t ⦂ τ }>) : Γ[x] ≠ none := by
  induction ht with
  | var _ _ _ h =>
    cases ha
    rw [h]
    intro hc
    cases hc
  | abs _ y _ _ _ _ ih =>
    cases ha with
    | abs _ _ _ hne h =>
      have hx := ih h
      rwa [PartialMap.update_neq hne] at hx
  | _ => cases ha <;> solve_by_elim

theorem typable_empty_closed {t : Tm} {τ : Ty}
    (ht : <{ ∅ ⊢ t ⦂ τ }>) : t.Closed := by
  intro x h
  exact free_in_context x h ht rfl
```,
  // 결정성
  "solve_by_value_nf": ```lean
-- 값은 한 단계도 진행하지 않으므로, 값이 진행한다는 가설은 모순입니다
theorem value_step_false {t t' : Tm} (hs : t ⟶ t') (hv : t.IsValue) : False := by
  exact value_normal hv ⟨t', hs⟩

scoped macro "solve_by_value_nf" : tactic =>
  `(tactic| (exfalso; solve_by_elim [value_step_false, Tm.IsValue.abs,
    Tm.IsValue.tru, Tm.IsValue.fls, Tm.IsValue.pair]))

theorem step_deterministic : Deterministic Step := by
  intro t t' t'' h₁ h₂
  induction h₁ generalizing t'' <;> cases h₂ <;>
    first
    | rfl
    | solve_by_value_nf
    | (congr 1; solve_by_elim)
```,
  // 정규화
  "halts": ```lean
def Halts (t : Tm) : Prop := ∃ t', t ⟶* t' ∧ t'.IsValue
```,
  "연습문제 value_halts": body => exercise(stars: 2, name: "value_halts", body),
  "value_halts": ```lean
theorem value_halts {v : Tm} (hv : v.IsValue) : Halts v := by
  sorry
```,
  "연습문제 step_preserves_halting": body => exercise(stars: 3, name: "step_preserves_halting", body),
  "step_preserves_halting": ```lean
theorem step_preserves_halting {t t' : Tm} (hs : t ⟶ t') :
    Halts t ↔ Halts t' := by
  unfold Halts
  constructor
  · sorry
  · sorry
```,
  // 첫 번째 증명 시도
  "normalization_try1": code-role("error", expect: "unsolved goals")[```lean
theorem normalization_try1 {t : Tm} {τ : Ty}
    (ht : <{ ∅ ⊢ t ⦂ τ }>) : Halts t := by
  -- 타이핑 가설에 대해 귀납법을 쓰려고 합니다. 귀납법을 쓰려면 먼저
  -- 임의의 문맥 Γ로 일반화하고, Γ가 실제로는 언제나 비어 있다는
  -- 사실을 따로 기억해 두어야 한다는 점을 떠올려 봅시다.
  generalize hΓ : (∅ : Context) = Γ at ht
  induction ht
  case var x _ h =>
    -- 맨 변수는 빈 환경에서 타입을 가질 수 없으므로
    -- 이 경우는 일어날 수 없습니다.
    subst hΓ
    cases h
  case abs =>
    -- 추상화는 이미 값이므로 이 경우는 바로 해결됩니다
    apply value_halts
    exact .abs ..
  case app τ₁ τ₂ t₁ t₂ h₁ h₂ ih₁ ih₂ =>
    subst hΓ
    unfold Halts
    -- 어려운 (사실은 불가능한) 경우이지만, 어디까지 갈 수
    -- 있는지 봅시다. 적용이 값으로 축약될 수 있는 유일한
    -- 방법은 어떻게든 appAbs 규칙을 쓰는 것입니다(그렇지
    -- 않으면 축약 순서열은 여전히 적용인 항, 즉 결코 값이
    -- 아닌 항에서 막혀 버립니다). 그 규칙을 적용할 수 있으려면
    -- t₁은 추상화 항으로 축약되어야 하고 t₂는 값으로
    -- 축약되어야 합니다. 귀납 가설이 거의 그 지점까지
    -- 데려다줍니다...
    obtain ⟨v₁, hs₁, hv₁⟩ := ih₁ rfl
    obtain ⟨v₂, hs₂, hv₂⟩ := ih₂ rfl
    -- 여전히 v₁이 추상화 항이라는 것을 보여야 하는데,
    -- 이는 보존 정리를 반복해서 쓰고 정준형에 대해 약간
    -- 추론하면 할 수 있습니다.
    have htv₁ : <{ ∅ ⊢ v₁ ⦂ τ₂ → τ₁ }> := by
      clear hv₁ ih₁
      induction hs₁ with
      | refl => exact h₁
      | step _ _ _ hs _ ih => exact ih (preservation h₁ hs)
    have hv₁abs : ∃ x t, v₁ = <{ λ x : τ₂ . t }> := by
      cases hv₁ <;> cases htv₁
      exact ⟨_, _, rfl⟩
    obtain ⟨x, t, rfl⟩ := hv₁abs
    -- 이제 app1과 app2를 반복해서 쓰면 축약이 실제로
    -- appAbs를 쓰는 지점에 도달한다는 것을 보일 수 있습니다.
    have hs₁₁ : <{ t₁ t₂ }> ⟶* <{ (λ x : τ₂ . t) t₂ }> := by
      clear h₁ ih₁ hv₁ htv₁
      generalize <{ λ x : τ₂ . t }> = v₁ at hs₁
      induction hs₁ with
      | refl => rfl
      | step _ _ _ hs _ ih => exact .step _ _ _ (.app1 _ _ _ hs) ih
    have hs₂₂ : <{ (λ x : τ₂ . t) t₂ }> ⟶* <{ (λ x : τ₂ . t) v₂ }> := by
      clear h₂ ih₂ hv₂ hs₁₁
      induction hs₂ with
      | refl => rfl
      | step _ _ _ hs _ ih =>
        exact .step _ _ _ (.app2 _ _ _ (.abs _ _ _) hs) ih
    have hs₂₃ : <{ t₁ t₂ }> ⟶* <{ (λ x : τ₂ . t) v₂ }> :=
      multi_trans _ _ _ _ hs₁₁ hs₂₂
    have hst : <{ t₁ t₂ }> ⟶* <{ [x := v₂] t }> :=
      multi_trans _ _ _ _ hs₂₃ (multi_single _ _ _ (.appAbs _ _ _ _ hv₂))
    -- 하지만 여기까지가 한계입니다. <{ [x := v₂] t }>는
    -- 원래 항의 구문적 부분 항이 아니므로 귀납 가설은
    -- 이 항에 대해 아무것도 알려 주지 않습니다. 따라서
    -- 이 항이 결국 값으로 축약된다는 것을 보일 방법이 없고,
    -- 이 경우에서는 더 이상 할 수 있는 것이 없습니다. (덧붙이자면,
    -- 나머지 경우들은 실제로 성공적으로 증명됩니다.)
```],
  // N 관계
  "N 관계 1": [
Lean에서 `N`의 정의를 형식화하려 하면 문제에 부딪힙니다. 가장 뻔한 형식화는 다음과 같은 매개변수화된 귀납적 명제(`inductive`)일 것입니다.
],
  "N": code-role("error", expect: "non positive occurrence")[```lean
inductive N : Ty → Tm → Prop where
  | bool (t : Tm) :
      <{ ∅ ⊢ t ⦂ Bool }> →
      Halts t →
      N <{ Bool }> t
  | arrow (τ₁ τ₂ : Ty) (t : Tm) :
      <{ ∅ ⊢ t ⦂ τ₁ → τ₂ }> →
      Halts t →
      (∀ s, N τ₁ s → N τ₂ <{ t s }>) →
      N <{ τ₁ → τ₂ }> t
```],
  "N 관계 2": [
안타깝게도 Lean은 이 정의를 거부합니다. 귀납적 정의에 대한 _엄격한 양성 조건(strict positivity requirement)_을 어기기 때문인데, 이 조건은 정의하려는 타입이 생성자 인자의 타입 안에서 화살표의 왼쪽에 나타나면 안 된다는 것입니다. 여기서는 `N.arrow`의 세 번째 가설인 `(∀ s, N τ₁ s → N τ₂ <{ t s }>)`, 구체적으로는 그 안의 `N τ₁ s` 부분이 이 규칙을 어깁니다. (Lean의 오류 메시지는 앞의 `τ₁`, `τ₂`, `t`까지 세어서 이것을 여섯 번째 인자(`arg #6`)라고 부릅니다. 이 규칙을 적용할 때 생성자 인자들을 구분하는 가장 바깥쪽 화살표는 따지지 않습니다. 그것까지 따진다면 진정한 귀납적 성질은 아예 정의할 수 없을 것입니다!) 이런 규칙이 있는 이유는, 양성이 아닌 재귀로 정의된 타입을 쓰면 종료하지 않는 함수를 만들 수 있고, 알다시피 이는 Lean의 논리적 건전성에 재앙이 되기 때문입니다. 이 경우 우리가 원하는 관계는 전혀 해롭지 않을 수도 있지만, 양성 검사를 통과하지 못하므로 Lean은 여전히 이를 거부합니다.
],
  "연습문제 N_products": body => exercise(stars: 3, name: "N", manual: true, body),
  "manual_grade_for_N_products": ```lean
def N (τ : Ty) (t : Tm) : Prop :=
  <{ ∅ ⊢ t ⦂ τ }> ∧ Halts t ∧
    (match τ with
     | .bool => True
     | .arrow τ₁ τ₂ => ∀ s, N τ₁ s → N τ₂ <{ t s }>
     -- ... 곱을 다룰 때 다음 줄을 고치세요
     | .prod τ₁ τ₂ => False
     --  여기를 채우세요
    )
```,
  "N_halts": ```lean
theorem N_halts {τ : Ty} {t : Tm} (h : N τ t) : Halts t := by
  unfold N at h
  exact h.2.1

theorem N_typable_empty {τ : Ty} {t : Tm} (h : N τ t) : <{ ∅ ⊢ t ⦂ τ }> := by
  unfold N at h
  exact h.1
```,
  // N_T 소속 여부의 축약 불변성
  "연습문제 step_preserves_N": body => exercise(stars: 3, name: "step_preserves_N", body),
  "step_preserves_N": ```lean
theorem step_preserves_N {τ : Ty} {t t' : Tm} (hs : t ⟶ t') (h : N τ t) :
    N τ t' := by
  induction τ generalizing t t' with
    (simp only [N] at h ⊢; obtain ⟨ht, hh, hN⟩ := h)
  | bool =>
    refine ⟨?_, ?_, ?_⟩
    · exact preservation ht hs
    · exact (step_preserves_halting hs).mp hh
    · trivial
  | arrow τ₁ τ₂ _ ih₂ =>
    refine ⟨?_, ?_, ?_⟩
    · exact preservation ht hs
    · exact (step_preserves_halting hs).mp hh
    · intro s hs'
      apply ih₂ (.app1 _ _ _ hs)
      exact hN s hs'
  | prod τ₁ τ₂ ih₁ ih₂ =>
    sorry
```,
  "multistep_preserves_N": ```lean
theorem multistep_preserves_N {τ : Ty} {t t' : Tm} (hs : t ⟶* t') (h : N τ t) :
    N τ t' := by
  induction hs with
  | refl => exact h
  | step _ _ _ h₁ _ ih =>
    apply ih
    exact step_preserves_N h₁ h
```,
  "연습문제 step_preserves_N'": body => exercise(stars: 4, name: "step_preserves_N'", body),
  "step_preserves_N'": ```lean
theorem step_preserves_N' {τ : Ty} {t t' : Tm}
    (ht : <{ ∅ ⊢ t ⦂ τ }>) (hs : t ⟶ t') (h : N τ t') : N τ t := by
  sorry
```,
  "multistep_preserves_N'": ```lean
theorem multistep_preserves_N' {τ : Ty} {t : Tm} (t' : Tm)
    (ht : <{ ∅ ⊢ t ⦂ τ }>) (hs : t ⟶* t') (h : N τ t') : N τ t := by
  induction hs with
  | refl => exact h
  | step _ _ _ h₁ _ ih =>
    apply step_preserves_N' ht h₁
    apply ih
    · exact preservation ht h₁
    · exact h
```,
  // 두 번째 증명 시도
  "typable_N_try1": code-role("error", expect: "unsolved goals")[```lean
theorem typable_N_try1 (t : Tm) (τ : Ty) (ht : <{ ∅ ⊢ t ⦂ τ }>) :
    N τ t := by
  -- 앞에서와 마찬가지로 ht에 대해 귀납법을 쓰려면 이렇게 해야 합니다.
  generalize hΓ : (∅ : Context) = Γ at ht
  induction ht
  case var x _ h =>
    -- t가 닫힌 항이므로 이 경우도 역시 일어날 수 없습니다.
    subst hΓ
    cases h
  case abs x τ₁ τ₂ t₁ h ih =>
    subst hΓ
    simp only [N]
    refine ⟨?_, ?_, ?_⟩
    · exact .abs _ _ _ _ _ h
    · exact value_halts (.abs _ _ _)
    · intro s hNs
      -- 이제 이것이 어려운 (하위) 경우입니다.
      -- 알고 있는 것을 정리해 보면, 먼저
      -- s가 값 v로 축약된다는 것을 알 수 있습니다
      obtain ⟨v, hsv, hv⟩ := N_halts hNs
      -- 게다가 축약에 대한 N의 불변성을 이용하면
      -- v가 N τ₂에 속한다는 것을 압니다.
      have hNv : N τ₂ v := multistep_preserves_N hsv hNs
      -- 또한 목표에 있는 적용은 치환으로 축약됩니다.
      have hst : <{ (λ x : τ₂ . t₁) s }> ⟶* <{ [x := v] t₁ }> := by
        apply multi_trans _ _ <{ (λ x : τ₂ . t₁) v }>
        · clear hv hNv hNs
          induction hsv with
          | refl => rfl
          | step _ _ _ hs _ ih =>
            exact .step _ _ _ (.app2 _ _ _ (.abs _ _ _) hs) ih
        · apply multi_trans
          · exact multi_single _ _ _ (.appAbs _ _ _ _ hv)
          · rfl
      -- 그리고 목표에 있는 적용은 타입이 올바릅니다
      have hts : <{ ∅ ⊢ (λ x : τ₂ . t₁) s ⦂ τ₁ }> :=
        .app _ _ _ _ _ (.abs _ _ _ _ _ h) (N_typable_empty hNs)
      -- 이제 역방향 단계에 대한 N의 불변성을 이용해
      -- 목표를 단순화할 수 있습니다.
      apply multistep_preserves_N' _ hts hst
      -- 아쉽게도 이 목표를 증명할 방법이 없습니다! t₁이 N에
      -- 속한다는 것을 안다면 목표는 그럴듯해 보입니다. N 본문에
      -- N 항을 치환하면 N 결과가 나와야 "마땅"하니까요. 그리고
      -- t₁은 원래 적용의 부분 항이므로, 귀납 가설이 그에 대해
      -- 쓸모 있는 무언가를 알려 주리라 기대할 수도 있습니다.
      -- 하지만 실제로 귀납 가설 ih는 전혀 쓸모가 없습니다.
      -- 그 가정 ∅ = <{ x ↦ τ₂ ; ∅ }>가 거짓이기 때문입니다! 게다가
      -- ih의 결론 N τ₁ t₁은 애초에 말이 되지 않습니다. N에
      -- 속한 항은 모두 닫힌 항인데 t₁에는 x가 자유롭게 나타날 수 있으니까요.
      -- 이 모든 것은 열린 항에 대해 말하는, 훨씬 더 일반적인
      -- 귀납 가설이 필요하다는 것을 시사합니다.
      -- (불가능!)
  case app τ₁ τ₂ t₁ t₂ h₁ h₂ ih₁ ih₂ =>
    -- 적어도 이 경우는 예상대로 이제 바로 해결됩니다
    have hN₁ := ih₁ hΓ
    simp only [N] at hN₁
    exact hN₁.2.2 t₂ (ih₂ hΓ)
```],
  // 닫는 다중 치환과 인스턴스화
  "env": ```lean
abbrev Env := List (String × Tm)

def msubst (ss : Env) (t : Tm) : Tm :=
  match ss with
  | [] => t
  | (x, s) :: ss' => msubst ss' <{ [x := s] t }>
```,
  "닫는 다중 치환과 인스턴스화 1": [
(변수, 타입) 쌍의 리스트를 사용해 타이핑 문맥을 거듭 확장하는 것에 대해 말하려면 비슷한 장치가 필요합니다. 이 리스트를 _타입 할당(type assignment)_이라고 부릅니다. 이는 지금까지 써 온 (#xlink(<lf-Typeclasses>)[Typeclasses] 장에서 개발한) 부분 맵 `PartialMap`보다 타이핑 문맥을 더 구체적으로 표현한 것입니다. 맵을 함수로 표현하는 방식은 여러 용도에서 매력적일 만큼 단순하지만, 큰 단점이 하나 있습니다. 맵의 정의역을 열거하거나 그에 대해 귀납법을 쓸 수 없다는 것입니다. 타입 할당에 대해서는 귀납법을 쓸 _수_ 있으며, 이것이 매우 유용한 것으로 드러납니다.
],
  "tass": ```lean
abbrev Tass := List (String × Ty)

def mupdate (Γ : Context) (xts : Tass) : Context :=
  match xts with
  | [] => Γ
  | (x, v) :: xts' => x →ₚ v ; mupdate Γ xts'
```,
  "tass_context": ```lean
def tassContext (c : Tass) : Context := mupdate ∅ c
```,
  "R_closed": ```lean
def RClosed (R : Ty → Tm → Prop) : Prop :=
  ∀ τ t, R τ t → t.Closed

inductive Instantiation (R : Ty → Tm → Prop) (hR : RClosed R) :
    Tass → Env → Prop where
  | nil :
      Instantiation R hR [] []
  | cons (x : String) (τ : Ty) (v : Tm) (c : Tass) (e : Env) :
      v.IsValue → R τ v →
      Instantiation R hR c e →
      Instantiation R hR ((x, τ) :: c) ((x, v) :: e)
```,
  // 치환에 관한 추가 사실
  "연습문제 vacuous_substitution": body => exercise(stars: 3, name: "vacuous_substitution", optional: true, body),
  "vacuous_substitution": ```lean
theorem vacuous_substitution {t : Tm} {x : String} (h : ¬ x ∈ᶠ t) (t' : Tm) :
    <{ [x := t'] t }> = t := by
  induction t <;> simp only [subst]
  all_goals sorry
```,
  "subst_closed": ```lean
theorem subst_closed {t : Tm} (ht : t.Closed) (x : String) (t' : Tm) :
    <{ [x := t'] t }> = t := by
  apply vacuous_substitution
  exact ht x
```,
  "연습문제 subst_not_afi": body => exercise(stars: 3, name: "subst_not_afi", optional: true, body),
  "subst_not_afi": ```lean
theorem subst_not_afi {t : Tm} {x : String} {v : Tm} (hv : v.Closed) :
    ¬ x ∈ᶠ <{ [x := v] t }> := by
  sorry
```,
  "duplicate_subst": ```lean
theorem duplicate_subst {t' : Tm} {x : String} {t v : Tm} (hv : v.Closed) :
    <{ [x := t] ([x := v] t') }> = <{ [x := v] t' }> := by
  apply vacuous_substitution
  exact subst_not_afi hv
```,
  "연습문제 swap_subst": body => exercise(stars: 3, name: "swap_subst", body),
  "swap_subst": ```lean
theorem swap_subst {t : Tm} {x x₁ : String} {v v₁ : Tm} (hne : x ≠ x₁)
    (hv : v.Closed) (hv₁ : v₁.Closed) :
    <{ [x₁ := v₁] ([x := v] t) }> = <{ [x := v] ([x₁ := v₁] t) }> := by
  induction t with
  | var y =>
    by_cases h : x = y <;> by_cases h₁ : x₁ = y
    · subst h h₁
      exact absurd rfl hne
    · subst h
      simp only [subst, h₁, ↓reduceIte]
      exact subst_closed hv _ _
    · subst h₁
      simp only [subst, h, ↓reduceIte]
      exact (subst_closed hv₁ _ _).symm
    · simp only [subst, h, h₁, ↓reduceIte]
  | _ => sorry
```,
  // 다중 치환의 성질
  "closed_env": ```lean
def ClosedEnv (e : Env) : Prop :=
  match e with
  | [] => True
  | (_, t) :: e' => t.Closed ∧ ClosedEnv e'

def remove (n : String) (e : Env) : Env :=
  match e with
  | [] => []
  | (n', x) :: nxs' =>
    if n' = n then remove n nxs'
    else (n', x) :: remove n nxs'
```,
  "연습문제 msubst_subst": body => exercise(stars: 3, name: "msubst_subst", body),
  "msubst_subst": ```lean
theorem msubst_subst {e : Env} {x : String} {v t : Tm}
    (hv : v.Closed) (he : ClosedEnv e) :
    msubst e <{ [x := v] t }> = <{ [x := v] ~(msubst (remove x e) t) }> := by
  sorry
```,
  "msubst_closed": ```lean
theorem msubst_closed {t : Tm} (ht : t.Closed) {ss : Env} :
    msubst ss t = t := by
  induction ss with
  | nil => rfl
  | cons a ss ih =>
    obtain ⟨x, s⟩ := a
    simp only [msubst]
    rw [subst_closed ht]
    exact ih
```,
  "msubst_abs": ```lean
theorem msubst_abs {ss : Env} {x : String} {τ : Ty} {t : Tm} :
    msubst ss <{ λ x : τ . t }> = <{ λ x : τ . ~(msubst (remove x ss) t) }> := by
  induction ss generalizing t with
  | nil => rfl
  | cons a ss ih =>
    obtain ⟨y, s⟩ := a
    by_cases h : y = x <;> simp only [msubst, subst, remove, h, ↓reduceIte, ih]
```,
  "연습문제 msubst_app": body => exercise(stars: 2, name: "msubst_app", body),
  "msubst_app": ```lean
theorem msubst_app {ss : Env} {t₁ t₂ : Tm} :
    msubst ss <{ t₁ t₂ }> = <{ ~(msubst ss t₁) ~(msubst ss t₂) }> := by
  sorry
```,
  // 인스턴스화의 일반적인 성질
  "연습문제 instantiation_msubst": body => exercise(stars: 3, name: "instantiation_msubst", body),
  "instantiation_msubst": ```lean
theorem instantiation_msubst {R : Ty → Tm → Prop} {hR : RClosed R}
    {c : Tass} {e : Env} (hV : Instantiation R hR c e) :
    ∀ x τ, (tassContext c)[x] = some τ → R τ (msubst e (Tm.var x)) := by
  induction hV with
  | nil =>
    intro x' τ' hG
    sorry
  | cons x τ v c e hv hR' hV ih =>
    intro x' τ' hG
    sorry
```,
  "연습문제 instantiation_env_closed": body => exercise(stars: 2, name: "instantiation_env_closed", body),
  "instantiation_env_closed": ```lean
theorem instantiation_env_closed {R : Ty → Tm → Prop} {hR : RClosed R}
    {c : Tass} {e : Env} (hV : Instantiation R hR c e) : ClosedEnv e := by
  sorry
```,
  // N 인스턴스화의 성질
  "N_closed": ```lean
theorem N_closed : RClosed N := by
  unfold RClosed
  intro τ t h
  apply typable_empty_closed
  exact N_typable_empty h
```,
  "연습문제 N_instantiation_preserves_typing": body => exercise(stars: 3, name: "N_instantiation_preserves_typing", body),
  "N_instantiation_preserves_typing": ```lean
theorem N_instantiation_preserves_typing {c : Tass} {e : Env}
    (hV : Instantiation N N_closed c e) :
    ∀ Γ t σ, <{ ~(mupdate Γ c) ⊢ t ⦂ σ }> → <{ Γ ⊢ ~(msubst e t) ⦂ σ }> := by
  sorry
```,
  // 다단계 진행에 대한 합동 보조정리
  "연습문제 multistep_App2": body => exercise(stars: 2, name: "multistep_app2", body),
  "multistep_App2": ```lean
theorem multistep_app2 {v t t' : Tm} (hv : v.IsValue) (hs : t ⟶* t') :
    <{ v t }> ⟶* <{ v t' }> := by
  sorry
```,
  // N을 이용한 완성된 증명
  "연습문제 typable_N": body => exercise(stars: 5, name: "typable_N", body),
  "typable_N": ```lean
theorem typable_N (c : Tass) {t : Tm} {τ : Ty}
    (ht : <{ ~(tassContext c) ⊢ t ⦂ τ }>) :
    ∀ e, Instantiation N N_closed c e → N τ (msubst e t) := by
  -- 귀납법을 쓰기 전에 가설의 형태를
  -- 조금 일반화해야 합니다
  generalize hΓ : tassContext c = Γ at ht
  induction ht generalizing c with
    (intro e hV; subst hΓ)
  | var Γ x τ₁ h =>
    exact instantiation_msubst hV x τ₁ h
  | abs Γ x τ₁ τ₂ t₁ h ih =>
    simp only [N]
    refine ⟨?_, ?_, ?_⟩
    · exact N_instantiation_preserves_typing hV _ _ _ (.abs _ _ _ _ _ h)
    · rw [msubst_abs]
      apply value_halts
      exact .abs ..
    · intro s hNs
      obtain ⟨v, hsv, hv⟩ := N_halts hNs
      have hNv := multistep_preserves_N hsv hNs
      apply multistep_preserves_N' (msubst ((x, v) :: e) t₁)
      · apply HasType.app
        · exact N_instantiation_preserves_typing hV _ _ _ (.abs _ _ _ _ _ h)
        · exact N_typable_empty hNs
      · rw [msubst_abs]
        apply multi_trans
        · exact multistep_app2 (.abs ..) hsv
        · apply multi_single
          simp only [msubst]
          rw [msubst_subst]
          · exact .appAbs _ _ _ _ hv
          · exact typable_empty_closed (N_typable_empty hNv)
          · exact instantiation_env_closed hV
      · apply ih ((x, τ₂) :: c)
        · rfl
        · exact .cons _ _ _ _ _ hv hNv hV
  | app Γ τ₁ τ₂ t₁ t₂ h₁ h₂ ih₁ ih₂ =>
    rw [msubst_app]
    have hN₁ := ih₁ c rfl e hV
    simp only [N] at hN₁
    apply hN₁.2.2
    exact ih₂ c rfl e hV
  | _ => sorry
```,
  "normalization": ```lean
theorem normalization (t : Tm) (τ : Ty) (ht : <{ ∅ ⊢ t ⦂ τ }>) : Halts t := by
  show Halts (msubst [] t)
  apply N_halts
  exact typable_N [] ht [] .nil
```,
  // 논리적 술어를 통한 타입 안전성 (선택 사항)
  "safe": ```lean
def Safe (t : Tm) : Prop :=
  ∀ t', t ⟶* t' → IsNormalForm Step t' → t'.IsValue
```,
  // 첫 번째 증명 시도 (2)
  "type_soundness_try1": code-role("error", expect: "unsolved goals")[```lean
theorem type_soundness_try1 (t : Tm) (τ : Ty) (ht : <{ ∅ ⊢ t ⦂ τ }>) :
    Safe t := by
  -- 앞에서와 마찬가지로 ht에 대해 귀납법을 쓰려면 이렇게 해야 합니다.
  generalize hΓ : (∅ : Context) = Γ at ht
  unfold Safe
  induction ht
  case var x _ h =>
    -- t가 빈 환경에서 타입을 가질 수 있으므로 이 경우는
    -- 일어날 수 없습니다.
    subst hΓ
    cases h
  case abs =>
    -- t가 이미 값이므로(그리고 더 이상 진행할 수 없으므로)
    -- 이 경우는 바로 해결됩니다.
    intro t' hs _
    cases hs with
    | refl => exact .abs ..
    | step _ _ _ h => cases h
  case app τ₁ τ₂ t₁ t₂ h₁ h₂ ih₁ ih₂ =>
    subst hΓ
    intro t' hs hnf
    -- 이것이 어려운 경우입니다. t'이 값일 수 있는 유일한 방법은
    -- hs 순서열이 어떻게든 appAbs 규칙을 쓰는 것입니다(그렇지 않으면
    -- 결코 값이 아닌 어떤 적용 항에서 막혀 버립니다).
    -- 그 규칙을 적용할 수 있으려면 t₁은 추상화 항으로 축약되어야 하고
    -- t₂는 값으로 축약되어야 합니다. 약간의 노력을 들이면
    -- 이 사실들을 확립할 수 있습니다...
    -- 먼저 hs를 분석하면 t₁이 t'에 이르는 도중 어딘가에서
    -- (app1을 0번 이상 써서) 정규형으로 진행해야 한다는
    -- 것을 알 수 있습니다.
    have hN₁ : ∃ t₁', t₁ ⟶* t₁' ∧ IsNormalForm Step t₁' ∧
        <{ t₁' t₂ }> ⟶* t' := by
      admit -- 이것은 hs에 대한 귀납법으로 증명할 수 있습니다
    obtain ⟨t₁', hs₁, hnf₁, hrst₁⟩ := hN₁
    -- 첫 번째 귀납 가설에 따르면 t₁'은 값이어야 합니다.
    have hv₁ : t₁'.IsValue := ih₁ rfl t₁' hs₁ hnf₁
    -- 이제 보존 정리를 써서 t₁'이 화살표 타입을 가진다는 것을 보일 수 있습니다.
    have ht₁' : <{ ∅ ⊢ t₁' ⦂ τ₂ → τ₁ }> := by
      clear hv₁ hnf₁ hrst₁ ih₁ hs
      induction hs₁ with
      | refl => exact h₁
      | step _ _ _ hs _ ih => exact ih (preservation h₁ hs)
    -- 그리고 화살표 타입의 값은 추상화 항이어야 합니다.
    obtain ⟨x, t₀, rfl⟩ : ∃ x t₀, t₁' = <{ λ x : τ₂ . t₀ }> := by
      cases hv₁ <;> cases ht₁'
      exact ⟨_, _, rfl⟩
    -- 이제 hrst₁을 분석하면 t₂가 t₁'에 이르는 도중 어딘가에서
    -- (app2를 0번 이상 써서) 정규형으로 진행해야 한다는
    -- 것을 알 수 있습니다.
    have hN₂ : ∃ t₂', t₂ ⟶* t₂' ∧ IsNormalForm Step t₂' ∧
        <{ (λ x : τ₂ . t₀) t₂' }> ⟶* t' := by
      admit -- 이것은 hrst₁에 대한 귀납법으로 증명할 수 있습니다
    obtain ⟨t₂', hs₂, hnf₂, hrst₂⟩ := hN₂
    -- 그리고 두 번째 귀납 가설에 따라 t₂'은 값이어야 합니다.
    have hv₂ : t₂'.IsValue := ih₂ rfl t₂' hs₂ hnf₂
    -- 이제 드디어 appAbs 규칙을 적용할 만큼
    -- 사실이 충분히 모였습니다.
    have hone : <{ (λ x : τ₂ . t₀) t₂' }> ⟶ <{ [x := t₂'] t₀ }> :=
      .appAbs _ _ _ _ hv₂
    -- 하지만 안타깝게도 t₀의 동작에 대해, 하물며 [x := t₂'] t₀
    -- (이것은 원래 t의 구문적 부분 항조차 아닙니다)에 대해
    -- 무언가를 알려 주는 귀납 가설은 전혀 없습니다.
    -- 따라서 이 경우에서는 더 이상 나아갈 수 없습니다. (나머지
    -- 경우들은 실제로 성공적으로 증명됩니다.)
```],
  // St 술어와 Sv 술어
  "St": code-role("experiment")[```lean
mutual
  def St (τ : Ty) (t : Tm) : Prop :=
    ∀ t', t ⟶* t' → IsNormalForm Step t' → Sv τ t'

  def Sv (τ : Ty) (t : Tm) : Prop :=
    t.Closed ∧
      (match τ with
       | .bool => t = <{ true }> ∨ t = <{ false }>
       | .arrow τ₁ τ₂ =>
         ∃ x t₂,
           t = <{ λ x : τ₁ . t₂ }> ∧
           ∀ s, Sv τ₁ s → St τ₂ <{ [x := s] t₂ }>
       | .prod _ _ => False) -- ... 여러분이 채울 부분입니다
end
```],
  "St 술어와 Sv 술어 1": [
Lean은 이 정의들을 받아들입니다. 하지만 우리가 바란 대로 `τ`에 대한 구조적 재귀로 받아들이는 것은 아닙니다. `St τ`는 같은 타입 `τ`로 `Sv`를 부르므로 구조적 재귀가 될 수 없고, 그래서 Lean은 종료 척도를 스스로 찾아 _정초 재귀(well-founded recursion)_로 정의합니다. 이렇게 정의한 함수는 기본적으로 정의가 저절로 펼쳐지지 않는(irreducible) 상수가 되므로 증명에서 다루기가 더 번거롭습니다. 그래서 위 정의는 실험으로만 두고, `St`의 정의를 `Sv` 안에 인라인하는 표준적인 기법을 써서 `τ`에 대한 구조적 재귀인 아래의 정의를 얻습니다.
],
  "연습문제 Sv_products": body => exercise(stars: 3, name: "Sv", manual: true, body),
  "Sv": ```lean
def Sv (τ : Ty) (t : Tm) : Prop :=
  t.Closed ∧
    (match τ with
     | .bool => t = <{ true }> ∨ t = <{ false }>
     | .arrow τ₁ τ₂ =>
       ∃ x t₂, t = <{ λ x : τ₁ . t₂ }> ∧
         (∀ s, Sv τ₁ s →
           (∀ t', <{ [x := s] t₂ }> ⟶* t' →
             IsNormalForm Step t' →
             Sv τ₂ t'))
     -- ... 곱을 다룰 때 다음 줄을 고치세요
     | .prod τ₁ τ₂ => False
     --  여기를 채우세요
    )
```,
  "St 술어와 Sv 술어 2": ```lean
def St (τ : Ty) (t : Tm) : Prop :=
  ∀ t', t ⟶* t' → IsNormalForm Step t' → Sv τ t'
```,
  "연습문제 Sv_val": body => exercise(stars: 2, name: "Sv_val", body),
  "Sv_val": ```lean
theorem Sv_val {τ : Ty} {t : Tm} (h : Sv τ t) : t.IsValue := by
  induction τ generalizing t with
    (simp only [Sv] at h)
  | bool =>
    obtain ⟨_, h₁⟩ := h
    rcases h₁ with rfl | rfl
    · exact .tru
    · exact .fls
  | arrow τ₁ τ₂ =>
    obtain ⟨_, x, t₂, rfl, _⟩ := h
    exact .abs ..
  | prod τ₁ τ₂ ih₁ ih₂ =>
    sorry
```,
  "Sv_St": ```lean
theorem Sv_St {τ : Ty} {t : Tm} (h : Sv τ t) : St τ t := by
  unfold St
  intro t' hs hnf
  have hnf' := value_normal (Sv_val h)
  cases hs with
  | refl => exact h
  | step _ _ _ h₁ =>
    exfalso
    exact hnf' ⟨_, h₁⟩
```,
  "St_safe": ```lean
theorem St_safe {τ : Ty} {t : Tm} (h : St τ t) : Safe t := by
  unfold Safe
  intro t' hs hnf
  unfold St at h
  exact Sv_val (h t' hs hnf)
```,
  "Sv_closed": ```lean
theorem Sv_closed : RClosed Sv := by
  unfold RClosed
  intro τ t h
  cases τ <;> simp only [Sv] at h <;> exact h.1
```,
  // 의미론적 타이핑
  "의미론적 타이핑 1": [
주요 결과를 간결하게 진술하기 위해, 임의의 열린 항에 대한 "의미론적 타입" 개념을 정의하고 이를 `Γ ⊨ t ⦂ τ`로 씁니다. 그러면 우리의 주된 목표는 `Γ ⊢ t ⦂ τ → Γ ⊨ t ⦂ τ`를 증명하는 것이 됩니다.
],
  "has_semantic_type": [
```lean
def HasSemanticType (Γ : Context) (t : Tm) (τ : Ty) : Prop :=
  ∀ c : Tass, Γ = tassContext c →
    ∀ e : Env, Instantiation Sv Sv_closed c e →
      St τ (msubst e t)
```

```lean
scoped syntax (name := quotedSemJudge)
  stlcCtx " ⊨ " stlcTm " ⦂ " stlcTy : stlcQuoted

namespace Elab

open StlcCommon
open Lean Meta Elab Term

@[scoped term_elab StlcCommon.bracket]
def elabSemBracket : TermElab :=
  fun stx _ => do
    let `(<{ $Γ:stlcCtx ⊨ $t:stlcTm ⦂ $T:stlcTy }>) := stx
      | throwUnsupportedSyntax
    let (Γ, scope) ← elabCtx Γ
    let (t, _) ← elabTm scope [] t
    let T ← elabTy T
    return mkApp3 (mkConst ``HasSemanticType) Γ t T

end Elab

open scoped Elab

open Lean PrettyPrinter in
@[app_unexpander HasSemanticType]
def HasSemanticType.unexpand : Unexpander
  | `($_ $Γ $t $T) => do
      let Γ' ← StlcCommon.Delab.unexpandCtx Γ
      let t' := StlcCommon.Delab.getTm t
      let T' := StlcCommon.Delab.getTy T
      `(<{ $Γ':stlcCtx ⊨ $t':stlcTm ⦂ $T':stlcTy }>)
  | _ => throw ()
```
],
  // 의미론적 타이핑의 예
  "의미론적 타이핑의 예 1": ```lean
namespace Examples
```,
  "empty_context": ```lean
theorem empty_context {R : Ty → Tm → Prop} {hR : RClosed R}
    {c : Tass} {e : Env} (hV : Instantiation R hR c e)
    (hc : tassContext c = ∅) : e = [] := by
  cases c with
  | nil =>
    cases hV
    rfl
  | cons p c =>
    exfalso
    unfold tassContext at hc
    simp only [mupdate] at hc
    obtain ⟨x, τ⟩ := p
    have h : (x →ₚ τ ; mupdate ∅ c)[x] = (∅ : Context)[x] := by
      rw [hc]
    rw [PartialMap.update_eq, PartialMap.getElem_empty] at h
    cases h
```,
  "hst_ex₁": ```lean
theorem hst_ex₁ :
    <{ ∅ ⊨ if true then false else (false, false) ⦂ Bool }> := by
  unfold HasSemanticType
  intro c hc e hV
  rw [empty_context hV hc.symm]
  simp only [msubst]
  unfold St
  intro t' hs hnf
  cases hs with
  | refl =>
    exfalso
    exact hnf ⟨_, .ifTrue _ _⟩
  | step _ _ _ h₁ h₂ =>
    cases h₁ with
    | ifTrue =>
      cases h₂ with
      | refl =>
        unfold Sv
        constructor
        · intro x h
          cases h
        · right
          rfl
      | step _ _ _ h => cases h
    | ifStep _ _ _ _ h => cases h
```,
  "x": ```lean
theorem hst_ex₂ (τ : Ty) :
    <{ ∅ ⊨ (λ X : Bool . X X) (λ X : Bool . X X) ⦂ τ }> := by
  unfold HasSemanticType
  intro c hc e hV
  rw [empty_context hV hc.symm]
  simp only [msubst]
  unfold St
  intro t' hs hnf
  generalize ht : <{ (λ X : Bool . X X) (λ X : Bool . X X) }> = t at hs
  induction hs with
  | refl =>
    subst ht
    exfalso
    exact hnf ⟨_, .appAbs _ _ _ _ (.abs _ _ _)⟩
  | step _ _ _ h₁ _ ih =>
    subst ht
    cases h₁ with
    | appAbs =>
      simp only [subst, ↓reduceIte] at ih
      exact ih hnf trivial
    | app1 _ _ _ h => cases h
    | app2 _ _ _ _ h => cases h

end Examples
```,
  // 치환과 인스턴스화의 추가 성질
  "연습문제 instantiation_closes": body => exercise(stars: 4, name: "instantiation_closes", body),
  "instantiation_closes": ```lean
theorem instantiation_closes (R : Ty → Tm → Prop) (hR : RClosed R)
    (c : Tass) (e : Env) (hV : Instantiation R hR c e)
    (t : Tm) (τ : Ty) (ht : <{ ~(tassContext c) ⊢ t ⦂ τ }>) :
    (msubst e t).Closed := by
  -- 힌트: 귀납 가설을 적절히 일반화하는 방법을 찾고 나면
  -- 이 증명은 꽤 간단합니다.
  sorry
```,
  // 다단계 진행에 관한 역전 보조정리
  "다단계 진행에 관한 역전 보조정리 1": [
먼저 값인지 여부와 진행 가능 여부의 결정 가능성에 관한 기본적인 사실 몇 가지입니다. 고전 논리에서는 이 보조정리들이 배중률에서 곧바로 따라 나옵니다. Lean에서도 `Classical.em`을 쓰면 실제로 그렇게 할 수 있지만, 여기서는 배중률 없이 항의 구조를 따라 직접 증명해 봅시다. 그런 증명은 주어진 항이 값인지, 진행할 수 있는지를 실제로 판정하며, 두 번째 보조정리의 경우에는 결과 항 `t'`을 구체적으로 찾아냅니다. 이 증명을 자동화하는 데 사용자 정의 택틱을 써 보는 것도 생각해 보세요.
],
  "value_dec": ```lean
theorem value_dec (t : Tm) : t.IsValue ∨ ¬ t.IsValue := by
  induction t with
  | pair t₁ t₂ ih₁ ih₂ =>
    rcases ih₁ with h₁ | h₁ <;> rcases ih₂ with h₂ | h₂ <;>
      first
      | (left; exact .pair _ _ h₁ h₂)
      | (right; intro h; cases h; contradiction)
  | _ =>
    first
    | (right; intro h; cases h; done)
    | (left; constructor)
```,
  "연습문제 nf_dec": body => exercise(stars: 3, name: "nf_dec", body),
  "nf_dec": ```lean
theorem nf_dec (t : Tm) : IsNormalForm Step t ∨ ∃ t', t ⟶ t' := by
  sorry
```,
  "norm_App1": ```lean
theorem norm_app1 {t₁ t₂ t' : Tm}
    (hs : <{ t₁ t₂ }> ⟶* t') (hnf : IsNormalForm Step t') :
    ∃ t₁', t₁ ⟶* t₁' ∧ IsNormalForm Step t₁' ∧ <{ t₁' t₂ }> ⟶* t' := by
  generalize ht : <{ t₁ t₂ }> = t at hs
  induction hs generalizing t₁ with
  | refl =>
    subst ht
    refine ⟨t₁, .refl _, ?_, .refl _⟩
    intro ⟨t', h⟩
    exact hnf ⟨_, .app1 _ _ _ h⟩
  | step x y z h₁ h₂ ih =>
    subst ht
    rcases nf_dec t₁ with h | ⟨t₁', h⟩
    · exact ⟨t₁, .refl _, h, .step _ _ _ h₁ h₂⟩
    · have he := step_deterministic _ _ _ (.app1 _ _ _ h) h₁
      obtain ⟨t₁'', hs₁, hnf₁, hs₂⟩ := ih hnf he
      exact ⟨t₁'', .step _ _ _ h hs₁, hnf₁, hs₂⟩
```,
  "연습문제 norm_App2": body => exercise(stars: 2, name: "norm_app2", body),
  "norm_App2": ```lean
theorem norm_app2 {v₁ t₂ t' : Tm}
    (hs : <{ v₁ t₂ }> ⟶* t') (hv : v₁.IsValue)
    (hnf : IsNormalForm Step t') :
    ∃ t₂', t₂ ⟶* t₂' ∧ IsNormalForm Step t₂' ∧ <{ v₁ t₂' }> ⟶* t' := by
  sorry
```,
  // 구문적 타이핑은 의미론적 타이핑을 함의한다
  "연습문제 syntactic_type_semantic": body => exercise(stars: 5, name: "syntactic_type_semantic", body),
  "syntactic_type_semantic": ```lean
theorem syntactic_type_semantic {Γ : Context} {t : Tm} {τ : Ty}
    (ht : <{ Γ ⊢ t ⦂ τ }>) : <{ Γ ⊨ t ⦂ τ }> := by
  unfold HasSemanticType
  induction ht with
    (intro c hE e hV; subst hE)
  | var Γ x τ₁ h =>
    apply Sv_St
    exact instantiation_msubst hV x τ₁ h
  | abs Γ x τ₁ τ₂ t₁ h ih =>
    unfold St
    rw [msubst_abs]
    intro t' hs hnf
    cases hs with
    | step _ _ _ h₁ => cases h₁
    | refl =>
    simp only [Sv]
    constructor
    · rw [← msubst_abs]
      exact instantiation_closes _ _ _ _ hV _ _ (.abs _ _ _ _ _ h)
    · refine ⟨_, _, rfl, ?_⟩
      intro s hs
      have hcs := Sv_closed _ _ hs
      have hce := instantiation_env_closed hV
      intro t' hst hnf'
      rw [← msubst_subst hcs hce] at hst
      have he : msubst e <{ [x := s] t₁ }> = msubst ((x, s) :: e) t₁ := rfl
      rw [he] at hst
      apply ih ((x, τ₂) :: c) rfl ((x, s) :: e)
      · exact .cons _ _ _ _ _ (Sv_val hs) hs hV
      · exact hst
      · exact hnf'
  | app Γ τ₁ τ₂ t₁ t₂ h₁ h₂ ih₁ ih₂ =>
    have hS₁ := ih₁ _ rfl _ hV
    have hS₂ := ih₂ _ rfl _ hV
    unfold St
    rw [msubst_app]
    intro t' hs hnf
    obtain ⟨t₁', hs₁, hnf₁, hs₃⟩ := norm_app1 hs hnf
    have hSv₁ := hS₁ _ hs₁ hnf₁
    simp only [Sv] at hSv₁
    obtain ⟨_, x, t₁₁, rfl, hP⟩ := hSv₁
    have hv₁ : <{ λ x : τ₂ . t₁₁ }>.IsValue := .abs ..
    obtain ⟨t₂', hq₁, hq₂, hq₃⟩ := norm_app2 hs₃ hv₁ hnf
    have hSv₂ := hS₂ _ hq₁ hq₂
    apply hP _ hSv₂ _ ?_ hnf
    have hab := Step.appAbs x τ₂ t₁₁ t₂' (Sv_val hSv₂)
    cases hq₃ with
    | refl =>
      exfalso
      exact hnf ⟨_, hab⟩
    | step _ _ _ h₃ h₄ =>
      rw [step_deterministic _ _ _ h₃ hab] at h₄
      exact h₄
  | _ => sorry
```,
  // 안전성 정리
  "type_soundness": ```lean
theorem type_soundness (t : Tm) (τ : Ty) (ht : <{ ∅ ⊢ t ⦂ τ }>) :
    Safe t := by
  apply St_safe (τ := τ)
  have h := syntactic_type_semantic ht
  unfold HasSemanticType at h
  have h₀ : (∅ : Context) = mupdate ∅ [] := rfl
  exact h [] h₀ [] .nil

end Norm
```,
)

#norm(..side(ids, parts, tokens: tokens))

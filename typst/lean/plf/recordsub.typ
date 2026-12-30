// RecordSub: 레코드와 서브타이핑: 이 판의 몫. 본문은 /common/plf/recordsub.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/plf/recordsub.typ": recordsub
#show: chapter

#let ids = (
  "RecordSub": <plf-RecordSub>,
  "핵심 정의": <plf-RecordSub--1>,
  "구문": <plf-RecordSub--1-1>,
  "올바른 형태": <plf-RecordSub--1-2>,
  "치환": <plf-RecordSub--1-3>,
  "축약": <plf-RecordSub--1-4>,
  "서브타이핑": <plf-RecordSub--2>,
  "정의": <plf-RecordSub--2-1>,
  "예제": <plf-RecordSub--2-2>,
  "서브타이핑의 성질": <plf-RecordSub--2-3>,
  "올바른 형태 (2)": <plf-RecordSub--2-3-1>,
  "필드 조회": <plf-RecordSub--2-3-2>,
  "역전 보조정리": <plf-RecordSub--2-3-3>,
  "타이핑": <plf-RecordSub--3>,
  "타이핑 예제": <plf-RecordSub--3-1>,
  "타이핑의 성질": <plf-RecordSub--3-2>,
  "올바른 형태 (3)": <plf-RecordSub--3-2-1>,
  "필드 조회 (2)": <plf-RecordSub--3-2-2>,
  "진행": <plf-RecordSub--3-2-3>,
  "역전 보조정리 (2)": <plf-RecordSub--3-2-4>,
  "약화": <plf-RecordSub--3-3>,
  "보존": <plf-RecordSub--3-3-1>,
  "Records": <plf-Records>,
  "Sub": <plf-Sub>,
)

#let tokens = (
  "Nil": (body: [`nil`], batchim: true, rieul: true),
  "Top": (body: [`⊤`], batchim: true),
  "T": (body: [`τ`], batchim: false),
  "T₁": (body: [`τ₁`], batchim: true, rieul: true),
  "T₂": (body: [`τ₂`], batchim: false),
  "Ti": (body: [`τi`], batchim: false),
  "Tr": (body: [`τr`], batchim: true, rieul: true),
  "S": (body: [`σ`], batchim: false),
  "S₁": (body: [`σ₁`], batchim: true, rieul: true),
  "empty": (body: [`∅`], batchim: true),
  "|--": (body: [`⊢`], batchim: true, rieul: true),
  ":": (body: [`⦂`], batchim: true),
  "-->": (body: [`⟶`], batchim: false),
  "Some": (body: [`some`], batchim: true),
  "Tlookup": (body: [`Ty.lookup`], batchim: true),
  "tlookup": (body: [`Tm.lookup`], batchim: true),
  "{}": (body: [`nil`], batchim: true, rieul: true),
  "T_Var": (body: [`HasType.var`], batchim: false),
  "T_Abs": (body: [`HasType.abs`], batchim: false),
  "T_App": (body: [`HasType.app`], batchim: true),
  "T_Proj": (body: [`HasType.proj`], batchim: true),
  "T_Sub": (body: [`HasType.sub`], batchim: false),
  "T_RNil": (body: [`HasType.rnil`], batchim: true, rieul: true),
  "T_RCons": (body: [`HasType.rcons`], batchim: false),
  "ST_App1": (body: [`Step.app1`], batchim: true, rieul: true),
  "ST_App2": (body: [`Step.app2`], batchim: false),
  "ST_AppAbs": (body: [`Step.appAbs`], batchim: false),
  "ST_Proj1": (body: [`Step.proj1`], batchim: true, rieul: true),
  "ST_ProjRcd": (body: [`Step.projRcd`], batchim: false),
  "ST_Rcd_Head": (body: [`Step.rcdHead`], batchim: false),
  "ST_Rcd_Tail": (body: [`Step.rcdTail`], batchim: true, rieul: true),
  "v_rcons": (body: [`Tm.IsValue.rcons`], batchim: false),
  "canonical_forms_for_arrow_types": (body: [`canonical_forms_of_arrow_types`], batchim: false),
  "\\x:S₁,s₂": (body: [`λ x : σ₁ . s₂`], batchim: false),
  "(\\x:S₁,s₂)": (body: [`(λ x : σ₁ . s₂)`], batchim: false),
  "[x:=t₂]s₂": (body: [`[x := t₂] s₂`], batchim: false),
  "\\x:S,t₁₂": (body: [`λ x : σ . t₁₂`], batchim: false),
  "[x:=t₂]t₁₂": (body: [`[x := t₂] t₁₂`], batchim: false),
  "[x:=t₂]": (body: [`[x := t₂]`], batchim: false),
  "x:S₁": (body: [`x ↦ σ₁ ; ∅`], batchim: true),
  "tr --> i": (body: [`tr.i`], batchim: false),
  "{i:T₁, Tr}": (body: [`{i:τ₁, τr}`], batchim: false),
  "i:=t₁ :: tr}": (body: [`i := t₁ :: tr`], batchim: true, rieul: true),
  "i:T₁ :: Tr": (body: [`i : τ₁ :: τr`], batchim: true, rieul: true),
  "record_ty tr": (body: [`tr.IsRecord`], batchim: false),
  "record_tm Tr": (body: [`τr.IsRecord`], batchim: false),
)

#let parts = (
  // RecordSub
  "RecordSub 1": ```lean
namespace RecordSub

open scoped MyGetElem
```,
  // 핵심 정의
  // 구문
  "ty": [
```lean
inductive Ty : Type where
  -- 본래의 타입
  | top : Ty
  | base : String → Ty
  | arrow : Ty → Ty → Ty
  -- 레코드 타입
  | rnil : Ty
  | rcons : String → Ty → Ty → Ty

inductive Tm : Type where
  -- 본래의 항
  | var : String → Tm
  | app : Tm → Tm → Tm
  | abs : String → Ty → Tm → Tm
  | rproj : Tm → String → Tm
  -- 레코드 항
  | rnil : Tm
  | rcons : String → Tm → Tm → Tm
```

```lean
scoped syntax:max " ⊤ " : stlcTy
scoped syntax:60 stlcVar " : " stlcTy:61 " :: " stlcTy:60 : stlcTy
scoped syntax:60 stlcVar " := " stlcTm:61 " :: " stlcTm:60 : stlcTm
scoped syntax:max stlcTm:max noWs "." noWs stlcVar : stlcTm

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
  subst := `RecordSub.subst
  hasType := `RecordSub.HasType

def recordSubTyHandler : TyElabHandler :=
  fun recur k T => do
    match T with
    | `(stlcTy| ⊤) =>
        return mkConst ``Ty.top
    | `(stlcTy| nil) =>
        return mkConst ``Ty.rnil
    | `(stlcTy| $i:stlcVar : $T₁:stlcTy :: $T₂:stlcTy) => do
        let i ← elabStlcVarName language i
        let T₁ ← recur T₁
        let T₂ ← recur T₂
        return mkApp3 (mkConst ``Ty.rcons) i T₁ T₂
    | _ => k T

/--
대문자로 시작하는 나머지 타입 식별자는 "기본 타입"으로 읽습니다.
`commonTyHandler` 다음에 실행되어야 하므로, `τ : Ty` 같은 Lean 변수는
그 전에 이미 안티쿼테이션으로 처리됩니다.
-/
def baseTyHandler : TyElabHandler :=
  fun _recur k T => do
    match T with
    | `(stlcTy| $id:ident) => do
        match classifyIdent? id with
        | some (.object, name) =>
          return mkApp (mkConst ``Ty.base) (mkStrLit name)
        | _ => k T
    | _ => k T

def tyHandlers : TyElabHandler :=
  recordSubTyHandler.orElse
    ((commonTyHandler language).orElse baseTyHandler)

partial def elabTy : TyElab :=
  tyHandlers elabTy <| unsupportedTy language

/-- 점이 들어간 식별자 `X.I₁.I₂`를 성분별 식별자로 나눕니다. -/
def splitIdent (id : Ident) : List Ident :=
  match id.getId.eraseMacroScopes.components with
  | [_] => [id]
  | ns => ns.map fun n =>
      ⟨Syntax.ident id.raw.getHeadInfo n.toString.toRawSubstring n []⟩

/-- 항 `t`에 레이블 `ls`로 차례로 사영을 적용합니다. -/
def elabProj (t : Expr) (ls : List Ident) : TermElabM Expr :=
  ls.foldlM (init := t) fun t l => do
    let i ← elabStlcVarName language (← `(stlcVar| $l:ident))
    return mkApp2 (mkConst ``Tm.rproj) t i

def recordTmHandler : TmElabHandler :=
  fun recur k Γ free t => do
    match t with
    | `(stlcTm| nil) =>
        return (mkConst ``Tm.rnil, free)
    | `(stlcTm| $i:stlcVar := $t₁:stlcTm :: $t₂:stlcTm) => do
        let i ← elabStlcVarName language i
        let (t₁, free) ← recur Γ free t₁
        let (t₂, free) ← recur Γ free t₂
        return (mkApp3 (mkConst ``Tm.rcons) i t₁ t₂, free)
    | `(stlcTm| $t₁:stlcTm.$i:stlcVar) => do
        let (t₁, free) ← recur Γ free t₁
        match i with
        | `(stlcVar| $id:ident) => return (← elabProj t₁ (splitIdent id), free)
        | _ =>
            let i ← elabStlcVarName language i
            return (mkApp2 (mkConst ``Tm.rproj) t₁ i, free)
    -- `X.I`나 `t.i`는 Lean에게는 점이 들어간 식별자 하나입니다.
    -- 첫 성분은 항으로, 나머지 성분은 레이블로 읽습니다.
    | `(stlcTm| $id:ident) =>
        match splitIdent id with
        | head :: ls@(_ :: _) => do
            let (t₁, free) ← recur Γ free (← `(stlcTm| $head:ident))
            return (← elabProj t₁ ls, free)
        | _ => k Γ free t
    | _ => k Γ free t

def tmHandlers : TmElabHandler :=
  recordTmHandler.orElse (commonTmHandler language elabTy)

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

/-- 레이블: 문자열 리터럴은 대문자 이름으로, Lean 변수는 그대로 -/
def getLabel (stx : Term) : TSyntax `stlcVar :=
  match stx with
  | `($id:ident) =>
      match classifyIdent? id with
      | some (.metavar, _) => ⟨id.raw⟩
      | _ => getVar stx
  | _ => getVar stx

@[app_unexpander Ty.top]
private def Ty.unexpandTop : Unexpander
  | _ => `(<{ ⊤ }>)

@[app_unexpander Ty.arrow]
private def Ty.unexpandArrow : Unexpander := Delab.unexpandArrow

@[app_unexpander Ty.base]
private def Ty.unexpandBase : Unexpander
  | stx@`($_ $s:str) => do
      let id := mkObjectIdentFrom stx s.getString
      match classifyIdent? id with
      | some (.object, _) =>
          let T ← `(stlcTy| $id:ident)
          `(<{ $T:stlcTy }>)
      | _ => throw ()
  | _ => throw ()

@[app_unexpander Ty.rnil]
private def Ty.unexpandRNil : Unexpander
  | stx => do
      let nil := mkObjectIdentFrom stx "nil"
      let T ← `(stlcTy| $nil:ident)
      `(<{ $T:stlcTy }>)

@[app_unexpander Ty.rcons]
private def Ty.unexpandRCons : Unexpander
  | `($_ $i $T₁ $T₂) => do
      let T ← `(stlcTy| $(getLabel i):stlcVar : $(getTy T₁) :: $(getTy T₂))
      `(<{ $T:stlcTy }>)
  | _ => throw ()

@[app_unexpander Tm.var]
private def Tm.unexpandVar : Unexpander :=
  Delab.unexpandVar (fun _ => false) ``Tm.var

@[app_delab Tm.var]
private def Tm.delabVar : Delab := Delab.delabVar ``Tm.var

@[app_unexpander Tm.app]
private def Tm.unexpandApp : Unexpander := Delab.unexpandApp

@[app_unexpander Tm.abs]
private def Tm.unexpandAbs : Unexpander := Delab.unexpandAbs

@[app_unexpander Tm.rproj]
private def Tm.unexpandRProj : Unexpander
  | `($_ $t $i) => do
      let t ← `(stlcTm| $(getTm t).$(getLabel i):stlcVar)
      `(<{ $t:stlcTm }>)
  | _ => throw ()

@[app_unexpander Tm.rnil]
private def Tm.unexpandRNil : Unexpander
  | stx => do
      let nil := mkObjectIdentFrom stx "nil"
      let t ← `(stlcTm| $nil:ident)
      `(<{ $t:stlcTm }>)

@[app_unexpander Tm.rcons]
private def Tm.unexpandRCons : Unexpander
  | `($_ $i $t₁ $t₂) => do
      let t ← `(stlcTm| $(getLabel i):stlcVar := $(getTm t₁) :: $(getTm t₂))
      `(<{ $t:stlcTm }>)
  | _ => throw ()

end Delab
```
],
  // 올바른 형태
  "record_ty": ```lean
inductive Ty.IsRecord : Ty → Prop where
  | rnil :
      IsRecord <{ nil }>
  | rcons (i : String) (τ₁ τ₂ : Ty) :
      IsRecord <{ i : τ₁ :: τ₂ }>

inductive Tm.IsRecord : Tm → Prop where
  | rnil :
      IsRecord <{ nil }>
  | rcons (i : String) (t₁ t₂ : Tm) :
      IsRecord <{ i := t₁ :: t₂ }>

inductive Ty.WellFormed : Ty → Prop where
  | top :
      WellFormed <{ ⊤ }>
  | base (i : String) :
      WellFormed (.base i)
  | arrow (τ₁ τ₂ : Ty) (h₁ : WellFormed τ₁) (h₂ : WellFormed τ₂) :
      WellFormed <{ τ₁ → τ₂ }>
  | rnil :
      WellFormed <{ nil }>
  | rcons (i : String) (τ₁ τ₂ : Ty)
      (h₁ : WellFormed τ₁) (h₂ : WellFormed τ₂) (hr : τ₂.IsRecord) :
      WellFormed <{ i : τ₁ :: τ₂ }>
```,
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
  | .rproj t₁ i =>
      <{ ([x := s] t₁).i }>
  | .rnil =>
      <{ nil }>
  | .rcons i t₁ tr =>
      <{ i := [x := s] t₁ :: [x := s] tr }>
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
  | rnil :
      IsValue <{ nil }>
  | rcons (i : String) (v₁ vr : Tm) (h₁ : v₁.IsValue) (hr : vr.IsValue) :
      IsValue <{ i := v₁ :: vr }>

def Ty.lookup (i : String) (τr : Ty) : Option Ty :=
  match τr with
  | .rcons i' τ τr' => if i = i' then some τ else Ty.lookup i τr'
  | _ => none

def Tm.lookup (i : String) (tr : Tm) : Option Tm :=
  match tr with
  | .rcons i' t tr' => if i = i' then some t else Tm.lookup i tr'
  | _ => none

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
  | proj1 (t₁ t₁' : Tm) (i : String) (h : t₁ ⟶ t₁') :
      <{ t₁.i }> ⟶ <{ t₁'.i }>
  | projRcd (tr : Tm) (i : String) (vi : Tm)
      (hv : tr.IsValue) (hl : tr.lookup i = some vi) :
      <{ tr.i }> ⟶ vi
  | rcdHead (i : String) (t₁ t₁' tr₂ : Tm) (h : t₁ ⟶ t₁') :
      <{ i := t₁ :: tr₂ }> ⟶ <{ i := t₁' :: tr₂ }>
  | rcdTail (i : String) (v₁ tr₂ tr₂' : Tm)
      (hv : v₁.IsValue) (h : tr₂ ⟶ tr₂') :
      <{ i := v₁ :: tr₂ }> ⟶ <{ i := v₁ :: tr₂' }>
end

scoped notation:40 t:41 " ⟶ " t':41 => Step t t'
scoped notation:40 t:41 " ⟶* " t':41 => Multi Step t t'
```,
  // 서브타이핑
  // 정의
  "subtype": ```lean
section
set_option hygiene false in
local notation:40 τ:41 " <: " τ':41 => Subtype τ τ'

inductive Subtype : Ty → Ty → Prop where
  -- 본래의 타입 사이의 서브타이핑
  | refl {τ : Ty}
      (hwf : τ.WellFormed) :
      τ <: τ
  | trans {σ υ τ : Ty}
      (h₁ : σ <: υ)
      (h₂ : υ <: τ) :
      σ <: τ
  | top {σ : Ty}
      (hwf : σ.WellFormed) :
      σ <: <{ ⊤ }>
  | arrow {σ₁ σ₂ τ₁ τ₂ : Ty}
      (h₁ : τ₁ <: σ₁)
      (h₂ : σ₂ <: τ₂) :
      <{ σ₁ → σ₂ }> <: <{ τ₁ → τ₂ }>
  -- 레코드 타입 사이의 서브타이핑
  | rcdWidth {i : String} {τ₁ τ₂ : Ty}
      (hwf : Ty.WellFormed <{ i : τ₁ :: τ₂ }>) :
      <{ i : τ₁ :: τ₂ }> <: <{ nil }>
  | rcdDepth {i : String} {σ₁ τ₁ σr₂ τr₂ : Ty}
      (h₁ : σ₁ <: τ₁)
      (h₂ : σr₂ <: τr₂)
      (hσ : σr₂.IsRecord)
      (hτ : τr₂.IsRecord) :
      <{ i : σ₁ :: σr₂ }> <: <{ i : τ₁ :: τr₂ }>
  | rcdPerm {i₁ i₂ : String} {τ₁ τ₂ τr₃ : Ty}
      (hwf : Ty.WellFormed <{ i₁ : τ₁ :: i₂ : τ₂ :: τr₃ }>)
      (hne : i₁ ≠ i₂) :
      <{ i₁ : τ₁ :: i₂ : τ₂ :: τr₃ }>
        <: <{ i₂ : τ₂ :: i₁ : τ₁ :: τr₃ }>
end

scoped notation:40 τ:41 " <: " τ':41 => Subtype τ τ'
```,
  // 예제
  "TRcd_j": ```lean
namespace Examples

def tyRcdJ : Ty :=
  <{ J : (B → B) :: nil }>  -- {J:B→B}
def tyRcdKJ : Ty :=
  <{ K : (A → A) :: tyRcdJ }>  -- {K:A→A, J:B→B}

theorem subtyping_example_0 :
    <{ C → tyRcdKJ }> <: <{ C → nil }> := by
  apply Subtype.arrow
  · exact .refl (.base _)
  · unfold tyRcdKJ tyRcdJ
    apply Subtype.rcdWidth
    repeat constructor
```,
  "연습문제 subtyping_example_1": body => exercise(stars: 2, name: "subtyping_example_1", body),
  "subtyping_example_1": ```lean
theorem subtyping_example_1 :
    tyRcdKJ <: tyRcdJ := by
  -- {K:A→A, J:B→B} <: {J:B→B}
  sorry
```,
  "연습문제 subtyping_example_2": body => exercise(stars: 1, name: "subtyping_example_2", body),
  "subtyping_example_2": ```lean
theorem subtyping_example_2 :
    <{ ⊤ → tyRcdKJ }> <:
      <{ (C → C) → tyRcdJ }> := by
  sorry
```,
  "연습문제 subtyping_example_3": body => exercise(stars: 1, name: "subtyping_example_3", body),
  "subtyping_example_3": ```lean
theorem subtyping_example_3 :
    <{ nil → (J : A :: nil) }> <:
      <{ (K : B :: nil) → nil }> := by
  -- {}→{J:A} <: {K:B}→{}
  sorry
```,
  "연습문제 subtyping_example_4": body => exercise(stars: 2, name: "subtyping_example_4", body),
  "subtyping_example_4": ```lean
theorem subtyping_example_4 :
    <{ X : A :: Y : B :: Z : C :: nil }> <:
      <{ Z : C :: Y : B :: X : A :: nil }> := by
  sorry
```,
  "예제 1": ```lean
end Examples
```,
  // 서브타이핑의 성질
  // 올바른 형태 (2)
  "subtype__wf": ```lean
theorem subtype_wf {σ τ : Ty} (hs : σ <: τ) :
    τ.WellFormed ∧ σ.WellFormed := by
  induction hs with
  | refl hwf => exact ⟨hwf, hwf⟩
  | trans _ _ ih₁ ih₂ => exact ⟨ih₂.1, ih₁.2⟩
  | top hwf => exact ⟨.top, hwf⟩
  | arrow _ _ ih₁ ih₂ =>
    exact ⟨.arrow _ _ ih₁.2 ih₂.1, .arrow _ _ ih₁.1 ih₂.2⟩
  | rcdWidth hwf => exact ⟨.rnil, hwf⟩
  | rcdDepth _ _ hσ hτ ih₁ ih₂ =>
    exact ⟨.rcons _ _ _ ih₁.1 ih₂.1 hτ, .rcons _ _ _ ih₁.2 ih₂.2 hσ⟩
  | rcdPerm hwf _ =>
    refine ⟨?_, hwf⟩
    cases hwf with
    | rcons _ _ _ hwf₁ hwf₂ _ =>
      cases hwf₂ with
      | rcons _ _ _ hwf₂ hwf₃ hr₃ =>
        exact .rcons _ _ _ hwf₂ (.rcons _ _ _ hwf₁ hwf₃ hr₃) (.rcons _ _ _)

theorem wf_rcd_lookup (i : String) (τ τi : Ty)
    (hwf : τ.WellFormed) (hl : τ.lookup i = some τi) : τi.WellFormed := by
  induction τ with
  | top => cases hl
  | base => cases hl
  | arrow => cases hl
  | rnil => cases hl
  | rcons i' τ₁ τ₂ _ ih₂ =>
    cases hwf with
    | rcons _ _ _ hwf₁ hwf₂ _ =>
      simp only [Ty.lookup] at hl
      by_cases h : i = i'
      · simp only [h, ↓reduceIte, Option.some.injEq] at hl
        subst hl
        exact hwf₁
      · simp only [h, ↓reduceIte] at hl
        exact ih₂ hwf₂ hl
```,
  // 필드 조회
  "rcd_types_match": ```lean
theorem rcd_types_match (σ τ : Ty) (i : String) (τi : Ty)
    (hs : σ <: τ) (hl : τ.lookup i = some τi) :
    ∃ σi, σ.lookup i = some σi ∧ σi <: τi := by
  induction hs generalizing τi with
  | refl hwf =>
    exact ⟨τi, hl, .refl (wf_rcd_lookup _ _ _ hwf hl)⟩
  | trans _ _ ih₁ ih₂ =>
    obtain ⟨υi, hυ, hs₂⟩ := ih₂ τi hl
    obtain ⟨σi, hσ, hs₁⟩ := ih₁ υi hυ
    exact ⟨σi, hσ, .trans hs₁ hs₂⟩
  | top => cases hl
  | arrow => cases hl
  | rcdWidth => cases hl
  | @rcdDepth k σ₁ τ₁ σr₂ τr₂ h₁ _ _ _ _ ih₂ =>
    simp only [Ty.lookup] at hl ⊢
    by_cases h : i = k
    · -- `i = k`: 첫 번째 필드를 조회하는 경우
      simp only [h, ↓reduceIte, Option.some.injEq] at hl ⊢
      subst hl
      exact ⟨σ₁, rfl, h₁⟩
    · simp only [h, ↓reduceIte] at hl ⊢
      exact ih₂ τi hl
  | @rcdPerm i₁ i₂ τ₁ τ₂ τr₃ hwf hne =>
    refine ⟨τi, ?_, ?_⟩
    · -- 조회
      simp only [Ty.lookup] at hl ⊢
      by_cases h₁ : i = i₁
      · -- `i = i₁`: 첫 번째 필드를 조회하는 경우
        subst h₁
        by_cases h₂ : i = i₂
        · -- `i = i₂`: 모순
          exact absurd h₂ hne
        · simp only [h₂, ↓reduceIte] at hl ⊢
          exact hl
      · simp only [h₁, ↓reduceIte] at hl ⊢
        exact hl
    · -- 서브타입
      exact .refl (wf_rcd_lookup _ _ _ (subtype_wf (.rcdPerm hwf hne)).1 hl)
```,
  "연습문제 rcd_types_match_informal": body => exercise(stars: 3, name: "rcd_types_match_informal", manual: true, body),
  "manual_grade_for_rcd_types_match_informal": ```lean
--  여기를 채우세요
```,
  // 역전 보조정리
  "연습문제 sub_inversion_arrow": body => exercise(stars: 3, name: "sub_inversion_arrow", optional: true, body),
  "sub_inversion_arrow": ```lean
theorem sub_inversion_arrow {σ τ₁ τ₂ : Ty} (hs : σ <: <{ τ₁ → τ₂ }>) :
    ∃ σ₁ σ₂, σ = <{ σ₁ → σ₂ }> ∧ τ₁ <: σ₁ ∧ σ₂ <: τ₂ := by
  generalize hτ : <{ τ₁ → τ₂ }> = τ at hs
  revert τ₁ τ₂
  sorry
```,
  // 타이핑
  "context": [
```lean
abbrev Context := PartialMap String Ty

inductive HasType : Context → Tm → Ty → Prop where
  | var (Γ : Context) (x : String) (τ : Ty)
      (h : Γ[x] = some τ) (hwf : τ.WellFormed) :
      <{ Γ ⊢ ~(Tm.var x) ⦂ τ }>
  | abs (Γ : Context) (x : String) (τ₁₁ τ₁₂ : Ty) (t₁₂ : Tm)
      (hwf : τ₁₁.WellFormed) (h : <{ x ↦ τ₁₁ ; Γ ⊢ t₁₂ ⦂ τ₁₂ }>) :
      <{ Γ ⊢ λ x : τ₁₁ . t₁₂ ⦂ τ₁₁ → τ₁₂ }>
  | app (Γ : Context) (τ₁ τ₂ : Ty) (t₁ t₂ : Tm)
      (h₁ : <{ Γ ⊢ t₁ ⦂ τ₁ → τ₂ }>) (h₂ : <{ Γ ⊢ t₂ ⦂ τ₁ }>) :
      <{ Γ ⊢ t₁ t₂ ⦂ τ₂ }>
  | proj (Γ : Context) (i : String) (t : Tm) (τ τi : Ty)
      (h : <{ Γ ⊢ t ⦂ τ }>) (hl : τ.lookup i = some τi) :
      <{ Γ ⊢ t.i ⦂ τi }>
  -- 포섭
  | sub (Γ : Context) (t : Tm) (σ τ : Ty)
      (h : <{ Γ ⊢ t ⦂ σ }>) (hs : σ <: τ) :
      <{ Γ ⊢ t ⦂ τ }>
  -- 레코드 항에 대한 규칙
  | rnil (Γ : Context) :
      <{ Γ ⊢ nil ⦂ nil }>
  | rcons (Γ : Context) (i : String) (t : Tm) (τ : Ty) (tr : Tm) (τr : Ty)
      (h : <{ Γ ⊢ t ⦂ τ }>) (hr : <{ Γ ⊢ tr ⦂ τr }>)
      (hτr : τr.IsRecord) (htr : tr.IsRecord) :
      <{ Γ ⊢ (i := t :: tr) ⦂ i : τ :: τr }>
```

```lean
open Lean PrettyPrinter in
@[app_unexpander HasType]
def HasType.unexpand : Unexpander := StlcCommon.Delab.unexpandHasType
```
],
  // 타이핑 예제
  "타이핑 예제 1": ```lean
namespace Examples2

open Examples
```,
  "연습문제 typing_example_0": body => exercise(stars: 1, name: "typing_example_0", body),
  "trcd_kj": ```lean
def tmRcdKJ : Tm :=
  <{ K := (λ Z : A . Z) :: J := (λ Z : B . Z) :: nil }>

theorem typing_example_0 :
    <{ ∅ ⊢ tmRcdKJ ⦂ tyRcdKJ }> := by
  -- ∅ ⊢ {K=(λZ:A.Z), J=(λZ:B.Z)} ⦂ {K:A→A, J:B→B}
  sorry
```,
  "연습문제 typing_example_1": body => exercise(stars: 2, name: "typing_example_1", body),
  "typing_example_1": ```lean
theorem typing_example_1 :
    <{ ∅ ⊢ (λ X : tyRcdJ . X.J) tmRcdKJ ⦂ B → B }> := by
  -- ∅ ⊢ (λX:{K:A→A, J:B→B}. X.J)
  --       {K=(λZ:A.Z), J=(λZ:B.Z)}
  --     ⦂ B→B
  sorry
```,
  "연습문제 typing_example_2": body => exercise(stars: 2, name: "typing_example_2", optional: true, body),
  "typing_example_2": ```lean
theorem typing_example_2 :
    <{ ∅ ⊢ (λ Z : (C → C) → tyRcdJ . (Z (λ X : C . X)).J)
            (λ Z : (C → C) . tmRcdKJ) ⦂ B → B }> := by
  -- ∅ ⊢ (λZ:(C→C)→{J:B→B}. (Z (λX:C.X)).J)
  --       (λZ:C→C. {K=(λZ:A.Z), J=(λZ:B.Z)})
  --     ⦂ B→B
  sorry

end Examples2
```,
  // 타이핑의 성질
  // 올바른 형태 (3)
  "has_type__wf": ```lean
theorem hasType_wf (Γ : Context) (t : Tm) (τ : Ty)
    (ht : <{ Γ ⊢ t ⦂ τ }>) : τ.WellFormed := by
  induction ht with
  | var _ _ _ _ hwf => exact hwf
  | abs _ _ _ _ _ hwf _ ih => exact .arrow _ _ hwf ih
  | app _ _ _ _ _ _ _ ih₁ _ =>
    cases ih₁ with
    | arrow _ _ _ hwf₂ => exact hwf₂
  | proj _ i _ _ _ _ hl ih => exact wf_rcd_lookup i _ _ ih hl
  | sub _ _ _ _ _ hs _ => exact (subtype_wf hs).1
  | rnil => exact .rnil
  | rcons _ _ _ _ _ _ _ _ hτr _ ih₁ ih₂ => exact .rcons _ _ _ ih₁ ih₂ hτr

theorem step_preserves_record_tm (tr tr' : Tm)
    (hrt : tr.IsRecord) (hs : tr ⟶ tr') : tr'.IsRecord := by
  cases hrt with
  | rnil => cases hs
  | rcons => cases hs <;> constructor
```,
  // 필드 조회 (2)
  "lookup_field_in_value": ```lean
theorem lookup_field_in_value (v : Tm) (τ : Ty) (i : String) (τi : Ty)
    (hv : v.IsValue) (ht : <{ ∅ ⊢ v ⦂ τ }>) (hl : τ.lookup i = some τi) :
    ∃ vi, v.lookup i = some vi ∧ <{ ∅ ⊢ vi ⦂ τi }> := by
  generalize hΓ : (∅ : Context) = Γ at ht
  induction ht generalizing τi with
  | var => cases hv
  | abs => cases hl
  | app => cases hv
  | proj => cases hv
  | sub Γ t σ τ h hs ih =>
    obtain ⟨σi, hσ, hsi⟩ := rcd_types_match _ _ _ _ hs hl
    obtain ⟨vi, hget, hty⟩ := ih σi hv hσ hΓ
    exact ⟨vi, hget, .sub _ _ _ _ hty hsi⟩
  | rnil => cases hl
  | rcons Γ i₀ t τ tr τr h hr _ _ _ ihr =>
    subst hΓ
    simp only [Ty.lookup] at hl
    simp only [Tm.lookup]
    by_cases hi : i = i₀
    · -- `i`가 첫 번째 필드인 경우
      simp only [hi, ↓reduceIte, Option.some.injEq] at hl ⊢
      subst hl
      exists t
    · -- `i`가 꼬리에 있는 경우
      simp only [hi, ↓reduceIte] at hl ⊢
      cases hv with
      | rcons _ _ _ _ hvr => exact ihr τi hvr hl rfl
```,
  // 진행
  "연습문제 canonical_forms_of_arrow_types": body => exercise(stars: 3, name: "canonical_forms_of_arrow_types", body),
  "canonical_forms_of_arrow_types": ```lean
theorem canonical_forms_of_arrow_types {Γ : Context} {s : Tm} {τ₁ τ₂ : Ty}
    (ht : <{ Γ ⊢ s ⦂ τ₁ → τ₂ }>) (hv : s.IsValue) :
    ∃ x σ₁ s₂, s = <{ λ x : σ₁ . s₂ }> := by
  sorry

theorem progress (t : Tm) (τ : Ty) (ht : <{ ∅ ⊢ t ⦂ τ }>) :
    t.IsValue ∨ ∃ t', t ⟶ t' := by
  generalize hΓ : (∅ : Context) = Γ at ht
  induction ht with
  | var Γ x τ h _ =>
    subst hΓ
    cases h
  | abs =>
    left
    constructor
  | app Γ τ₁ τ₂ t₁ t₂ h₁ h₂ ih₁ ih₂ =>
    subst hΓ
    right
    cases ih₁ rfl with
    | inl hv₁ =>
      -- `t₁`이 값인 경우
      cases ih₂ rfl with
      | inl hv₂ =>
        -- `t₂`가 값인 경우
        obtain ⟨x, σ₁, t₁₂, heq⟩ := canonical_forms_of_arrow_types h₁ hv₁
        subst heq
        exists <{ [x := t₂] t₁₂ }>
        exact .appAbs _ _ _ _ hv₂
      | inr hs₂ =>
        -- `t₂`가 한 단계 진행하는 경우
        obtain ⟨t₂', hs⟩ := hs₂
        exists <{ t₁ t₂' }>
        exact .app2 _ _ _ hv₁ hs
    | inr hs₁ =>
      -- `t₁`이 한 단계 진행하는 경우
      obtain ⟨t₁', hs⟩ := hs₁
      exists <{ t₁' t₂ }>
      exact .app1 _ _ _ hs
  | proj Γ i t τ τi h hl ih =>
    subst hΓ
    right
    cases ih rfl with
    | inl hv =>
      -- 레코드가 값인 경우
      obtain ⟨ti, hget, _⟩ := lookup_field_in_value _ _ _ _ hv h hl
      exists ti
      exact .projRcd _ _ _ hv hget
    | inr hs =>
      -- 레코드가 한 단계 진행하는 경우
      obtain ⟨t', hs⟩ := hs
      exists <{ t'.i }>
      exact .proj1 _ _ _ hs
  | sub _ _ _ _ _ _ ih => exact ih hΓ
  | rnil =>
    left
    constructor
  | rcons Γ i t τ tr τr h hr _ _ ih ihr =>
    subst hΓ
    cases ih rfl with
    | inl hv =>
      -- 머리가 값인 경우
      cases ihr rfl with
      | inl hvr =>
        left
        exact .rcons _ _ _ hv hvr
      | inr hsr =>
        -- 꼬리가 한 단계 진행하는 경우
        right
        obtain ⟨tr', hs⟩ := hsr
        exists <{ i := t :: tr' }>
        exact .rcdTail _ _ _ _ hv hs
    | inr hs =>
      -- 머리가 한 단계 진행하는 경우
      right
      obtain ⟨t', hs⟩ := hs
      exists <{ i := t' :: tr }>
      exact .rcdHead _ _ _ _ hs
```,
  // 역전 보조정리 (2)
  "typing_inversion_abs": ```lean
theorem typing_inversion_abs {Γ : Context} {x : String} {σ₁ : Ty}
    {t₂ : Tm} {τ : Ty}
    (h : <{ Γ ⊢ λ x : σ₁ . t₂ ⦂ τ }>) :
    ∃ σ₂, <{ σ₁ → σ₂ }> <: τ ∧ <{ x ↦ σ₁ ; Γ ⊢ t₂ ⦂ σ₂ }> := by
  generalize heq : <{ λ x : σ₁ . t₂ }> = t at h
  induction h with
  | var => cases heq
  | abs Γ _ _ τ₁₂ _ hwf h =>
    cases heq
    exact ⟨τ₁₂, .refl (.arrow _ _ hwf (hasType_wf _ _ _ h)), h⟩
  | app => cases heq
  | proj => cases heq
  | sub _ _ _ _ _ hs ih =>
    obtain ⟨σ₂, hs', ht'⟩ := ih heq
    exact ⟨σ₂, .trans hs' hs, ht'⟩
  | rnil => cases heq
  | rcons => cases heq

theorem abs_arrow {x : String} {σ₁ : Ty} {s₂ : Tm} {τ₁ τ₂ : Ty}
    (h : <{ ∅ ⊢ λ x : σ₁ . s₂ ⦂ τ₁ → τ₂ }>) :
    τ₁ <: σ₁ ∧ <{ x ↦ σ₁ ; ∅ ⊢ s₂ ⦂ τ₂ }> := by
  obtain ⟨σ₂, hs, ht⟩ := typing_inversion_abs h
  obtain ⟨υ₁, υ₂, heq, hs₁, hs₂⟩ := sub_inversion_arrow hs
  cases heq
  exact ⟨hs₁, .sub _ _ _ _ ht hs₂⟩
```,
  // 약화
  "weakening": ```lean
theorem weakening {Γ Γ' : Context} {t : Tm} {τ : Ty}
    (hi : Γ ⊆ Γ') (ht : <{ Γ ⊢ t ⦂ τ }>) : <{ Γ' ⊢ t ⦂ τ }> := by
  induction ht generalizing Γ' with
  | var _ _ _ h hwf => exact .var _ _ _ (hi h) hwf
  | abs _ _ _ _ _ hwf _ ih =>
    exact .abs _ _ _ _ _ hwf (ih (PartialMap.update_subset _ _ _ _ hi))
  | app _ _ _ _ _ _ _ ih₁ ih₂ => exact .app _ _ _ _ _ (ih₁ hi) (ih₂ hi)
  | proj _ _ _ _ _ _ hl ih => exact .proj _ _ _ _ _ (ih hi) hl
  | sub _ _ _ _ _ hs ih => exact .sub _ _ _ _ (ih hi) hs
  | rnil => exact .rnil _
  | rcons _ _ _ _ _ _ _ _ hτr htr ih ihr =>
    exact .rcons _ _ _ _ _ _ (ih hi) (ihr hi) hτr htr

theorem weakening_empty {Γ : Context} {t : Tm} {τ : Ty}
    (ht : <{ ∅ ⊢ t ⦂ τ }>) : <{ Γ ⊢ t ⦂ τ }> := by
  apply weakening (Γ := ∅)
  · intros x b contra
    contradiction
  · assumption
```,
  // 보존
  "substitution_preserves_typing": ```lean
theorem substitution_preserves_typing {Γ : Context} {x : String}
    {υ : Ty} {t v : Tm} {τ : Ty}
    (ht : <{ x ↦ υ ; Γ ⊢ t ⦂ τ }>) (hv : <{ ∅ ⊢ v ⦂ υ }>) :
    <{ Γ ⊢ [x := v] t ⦂ τ }> := by
  generalize heq : x →ₚ υ ; Γ = Γ' at ht
  induction ht generalizing Γ with
  | var _ y τ h hwf =>
    subst heq
    by_cases hxy : x = y
    · -- `x = y`
      subst hxy
      rw [PartialMap.update_eq, Option.some.injEq] at h
      subst h
      simp only [subst, ↓reduceIte]
      exact weakening_empty hv
    · -- `x ≠ y`
      rw [PartialMap.update_neq hxy] at h
      simp only [subst, hxy, ↓reduceIte]
      exact .var _ _ _ h hwf
  | abs _ y _ _ _ hwf h ih =>
    subst heq
    by_cases hxy : x = y
    · -- `x = y`
      subst hxy
      rw [PartialMap.update_shadow] at h
      simp only [subst, ↓reduceIte]
      exact .abs _ _ _ _ _ hwf h
    · -- `x ≠ y`
      simp only [subst, hxy, ↓reduceIte]
      exact .abs _ _ _ _ _ hwf (ih (PartialMap.update_permute hxy))
  | app _ _ _ _ _ _ _ ih₁ ih₂ => exact .app _ _ _ _ _ (ih₁ heq) (ih₂ heq)
  | proj _ _ _ _ _ _ hl ih => exact .proj _ _ _ _ _ (ih heq) hl
  | sub _ _ _ _ _ hs ih => exact .sub _ _ _ _ (ih heq) hs
  | rnil => exact .rnil _
  | rcons _ _ _ _ _ _ _ _ hτr htr ih ihr =>
    -- 순수 STLC와 비교해 유일하게 새로 생긴 경우
    apply HasType.rcons
    · exact ih heq
    · exact ihr heq
    · exact hτr
    · cases htr <;> constructor

theorem preservation {t t' : Tm} {τ : Ty}
    (ht : <{ ∅ ⊢ t ⦂ τ }>) (hs : t ⟶ t') : <{ ∅ ⊢ t' ⦂ τ }> := by
  generalize hΓ : (∅ : Context) = Γ at ht
  induction ht generalizing t' with
  | var => cases hs
  | abs => cases hs
  | app Γ τ₁ τ₂ t₁ t₂ h₁ h₂ ih₁ ih₂ =>
    subst hΓ
    cases hs with
    | appAbs =>
      obtain ⟨hs₁, hb⟩ := abs_arrow h₁
      exact substitution_preserves_typing hb (.sub _ _ _ _ h₂ hs₁)
    | app1 _ t₁' _ hs => exact .app _ _ _ _ _ (ih₁ hs rfl) h₂
    | app2 _ _ t₂' _ hs => exact .app _ _ _ _ _ h₁ (ih₂ hs rfl)
  | proj Γ i t τ τi h hl ih =>
    subst hΓ
    cases hs with
    | proj1 _ t₁' _ hs => exact .proj _ _ _ _ _ (ih hs rfl) hl
    | projRcd _ _ vi hv hget =>
      obtain ⟨vi', hget', hty⟩ := lookup_field_in_value _ _ _ _ hv h hl
      rw [hget, Option.some.injEq] at hget'
      subst hget'
      exact hty
  | sub _ _ _ _ _ hs' ih => exact .sub _ _ _ _ (ih hs hΓ) hs'
  | rnil => cases hs
  | rcons Γ i t₁ τ tr τr h hr hτr htr ih ihr =>
    subst hΓ
    cases hs with
    | rcdHead _ _ t₁' _ hs => exact .rcons _ _ _ _ _ _ (ih hs rfl) hr hτr htr
    | rcdTail _ _ _ tr₂' _ hs =>
      exact .rcons _ _ _ _ _ _ h (ihr hs rfl) hτr
        (step_preserves_record_tm _ _ htr hs)
```,
  "보존 1": ```lean
end RecordSub
```,
)

#recordsub(..side(ids, parts, tokens: tokens))

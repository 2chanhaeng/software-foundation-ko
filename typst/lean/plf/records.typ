// Records: STLC에 레코드 추가하기: 이 판의 몫. 본문은 /common/plf/records.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/plf/records.typ": records
#show: chapter

#let ids = (
  "Records": <plf-Records>,
  "레코드 추가하기": <plf-Records--1>,
  "레코드 형식화하기": <plf-Records--2>,
  "구문과 연산 의미론": <plf-Records--2-1>,
  "올바른 형태": <plf-Records--2-2>,
  "치환": <plf-Records--2-3>,
  "축약": <plf-Records--2-4>,
  "타이핑": <plf-Records--2-5>,
  "예제": <plf-Records--2-6>,
  "타이핑의 성질": <plf-Records--2-7>,
  "올바른 형태 (2)": <plf-Records--2-7-1>,
  "필드 조회": <plf-Records--2-7-2>,
  "진행": <plf-Records--2-7-3>,
  "약화": <plf-Records--2-8>,
  "보존": <plf-Records--2-8-1>,
  "MoreStlc": <plf-MoreStlc>,
)

#let tokens = (
  "list": (body: [`List`], batchim: false),
  "trnil": (body: [`Tm.rnil`], batchim: true, rieul: true),
  "rcons": (body: [`Tm.rcons`], batchim: false),
  "{ i₁:A }": (body: [`{I₁:A}`], batchim: false),
  "{ i₁:A→B, i₂:A }": (body: [`{I₁:A→B, I₂:A}`], batchim: false),
  "weird_type": (body: [`weirdType`], batchim: true),
  "record_ty": (body: [`Ty.IsRecord`], batchim: false),
  "record_tm": (body: [`Tm.IsRecord`], batchim: false),
  "well_formed_ty": (body: [`Ty.WellFormed`], batchim: false),
  "well_formed_tm": (body: [`Tm.WellFormed`], batchim: false),
  "RNil": (body: [`Ty.rnil`], batchim: true, rieul: true),
  "RCons": (body: [`Ty.rcons`], batchim: false),
  "step": (body: [`Step`], batchim: true),
  "has_type": (body: [`HasType`], batchim: true),
  "Gamma": (body: [`Γ`], batchim: false),
  "T": (body: [`τ`], batchim: false),
  "T_Var": (body: [`HasType.var`], batchim: false),
  "T_Abs": (body: [`HasType.abs`], batchim: false),
  "T_RCons": (body: [`HasType.rcons`], batchim: false),
  "T₁₁": (body: [`τ₁₁`], batchim: true, rieul: true),
  "T₁₂": (body: [`τ₁₂`], batchim: false),
  "Htyp": (body: [`ht`], batchim: false),
  "Tlookup": (body: [`Ty.lookup`], batchim: true),
  "Some": (body: [`some`], batchim: true),
  "Ti": (body: [`τi`], batchim: false),
  "Tr": (body: [`τr`], batchim: true, rieul: true),
  "(RCons": (body: [`(Ty.rcons`], batchim: false),
  "Tr)": (body: [`τr)`], batchim: true, rieul: true),
)

#let parts = (
  // Records
  "Records 1": none,
  // 레코드 추가하기
  "레코드 추가하기 1": code-role("display")[```lean
t ::=                          Terms:
    | {i=t, ..., i=t}             record
    | t.i                         projection
    | ...

v ::=                          Values:
    | {i=v, ..., i=v}             record value
    | ...

τ ::=                          Types:
    | {i:τ, ..., i:τ}             record type
    | ...
```],
  // 레코드 형식화하기
  "레코드 형식화하기 1": ```lean
namespace StlcExtendedRecords

open scoped MyGetElem
```,
  // 구문과 연산 의미론
  "alist": ```lean
namespace FirstTry

inductive Ty : Type where
  | base : String → Ty
  | arrow : Ty → Ty → Ty
  | rcd : List (String × Ty) → Ty
```,
  "구문과 연산 의미론 1": [
Lean은 이런 _중첩 귀납 타입_(nested inductive type), 곧 정의하는 타입이 `List` 같은 다른 귀납 타입의 인자로 나타나는 타입도 받아들이고 재귀자도 만들어 줍니다. 하지만 이 재귀자는 우리가 기대하는 모양이 아닙니다. 아래에서 보듯 `motive`가 세 개입니다. `Ty`에 대한 `motive_1` 말고도 리스트 `List (String × Ty)`에 대한 `motive_2`와 그 원소인 쌍 `String × Ty`에 대한 `motive_3`이 따로 있어서, 이 재귀자를 쓰려면 리스트와 쌍에 대해 무엇을 증명할지도 직접 정해 주어야 합니다. 게다가 `induction` 택틱은 중첩 귀납 타입을 아예 지원하지 않습니다.
],
  "구문과 연산 의미론 2": [
```lean
#check @Ty.rec
```

#output(severity: "information", ```
@Ty.rec : {motive_1 : Ty → Sort u_1} →
  {motive_2 : List (String × Ty) → Sort u_1} →
    {motive_3 : String × Ty → Sort u_1} →
      ((a : String) → motive_1 (Ty.base a)) →
        ((a a_1 : Ty) → motive_1 a → motive_1 a_1 → motive_1 (a.arrow a_1)) →
          ((a : List (String × Ty)) → motive_2 a → motive_1 (Ty.rcd a)) →
            motive_2 [] →
              ((head : String × Ty) →
                  (tail : List (String × Ty)) → motive_3 head → motive_2 tail → motive_2 (head :: tail)) →
                ((fst : String) → (snd : Ty) → motive_1 snd → motive_3 (fst, snd)) → (t : Ty) → motive_1 t
```)

#code-role("error")[```lean
example (τ : Ty) : τ = τ := by
  induction τ
```]

#output(severity: "error", ```
The `induction` tactic does not support the type `StlcExtendedRecords.FirstTry.Ty` because it is a nested inductive type

Hint: Consider using the `cases` tactic instead
```)

```lean
end FirstTry
```
],
  "구문과 연산 의미론 3": [
`@Ty.rec`에 `motive` 세 개를 모두 직접 주어 적용하거나, 중첩 귀납 타입에 대한 구조적 재귀로 정리를 증명하는 방법이 없지는 않지만, 그 세부 사항은 그리 깔끔하지 않고, 단순한 `inductive` 정의에 대해 `induction` 택틱으로 하는 증명만큼 직관적으로 쓰기는 어렵습니다.
],
  "ty": ```lean
inductive Ty : Type where
  | base : String → Ty
  | arrow : Ty → Ty → Ty
  | rnil : Ty
  | rcons : String → Ty → Ty → Ty
```,
  "tm": [
```lean
inductive Tm : Type where
  | var : String → Tm
  | app : Tm → Tm → Tm
  | abs : String → Ty → Tm → Tm
  -- 레코드
  | rproj : Tm → String → Tm
  | rnil : Tm
  | rcons : String → Tm → Tm → Tm
```

```lean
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
  subst := `StlcExtendedRecords.subst
  hasType := `StlcExtendedRecords.HasType

def recordTyHandler : TyElabHandler :=
  fun recur k T => do
    match T with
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
  recordTyHandler.orElse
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
  "구문과 연산 의미론 4": [
이 장의 `<{ … }>` 표기법은 #link(<plf-Stlc>)[Stlc] 장의 공용 표기법을 따릅니다. 항 자리에 오는 라틴 대문자 식별자는 변수이고, 타입 자리에 오는 라틴 대문자 식별자는 `A`, `B`처럼 `Ty.base`로 만든 기본 타입이며, 레이블 자리에 오는 라틴 대문자 식별자 `I₁`, `I₂` 등은 같은 이름의 문자열 레이블 `"I₁"`, `"I₂"`입니다. 소문자 식별자와 그리스 문자 식별자는 스코프 안에 있는 Lean 변수를 가리킵니다. 그래서 이름마다 표기법을 따로 정의해 둘 필요가 없습니다. 레코드 타입은 `I₁ : A :: I₂ : B :: nil`처럼, 레코드 항은 `I₁ := t₁ :: I₂ := t₂ :: nil`처럼 쓰고, 사영은 `t.I₁`처럼 씁니다. 몇 가지 예를 들어 보면\...
],
  "구문과 연산 의미론 5": none,
  "구문과 연산 의미론 6": [
```lean
#check Ty.rcons "I₁" (.base "A") .rnil
```

#output(severity: "information", ```
<{ I₁ : A :: nil }> : Ty
```)
],
  "구문과 연산 의미론 7": [
```lean
#check Ty.rcons "I₁" (.arrow (.base "A") (.base "B"))
  (.rcons "I₂" (.base "A") .rnil)
```

#output(severity: "information", ```
<{ I₁ : (A → B) :: I₂ : A :: nil }> : Ty
```)
],
  // 올바른 형태
  "올바른 형태 1": [
```lean
#check <{ nil → nil }>
```

#output(severity: "information", ```
<{ nil → nil }> : Ty
```)
],
  "weird_type": ```lean
def weirdType : Ty := <{ I : A :: B }>
```,
  "record_ty": ```lean
inductive Ty.IsRecord : Ty → Prop where
  | rnil :
      IsRecord <{ nil }>
  | rcons (i : String) (τ₁ τ₂ : Ty) :
      IsRecord <{ i : τ₁ :: τ₂ }>
```,
  "well_formed_ty": ```lean
inductive Ty.WellFormed : Ty → Prop where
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
  "wf_ty_example": ```lean
theorem wf_ty_example :
    Ty.WellFormed <{ I₁ : (A → A) :: I₂ : (B → B) :: nil }> := by
  repeat constructor

inductive Tm.IsRecord : Tm → Prop where
  | rnil :
      IsRecord <{ nil }>
  | rcons (i : String) (t₁ t₂ : Tm) :
      IsRecord <{ i := t₁ :: t₂ }>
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
```,
  "tlookup": ```lean
def Tm.lookup (i : String) (tr : Tm) : Option Tm :=
  match tr with
  | .rcons i' t tr' => if i = i' then some t else Tm.lookup i tr'
  | _ => none
```,
  "step": ```lean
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
  // 타이핑
  "Tlookup": [
```lean
def Ty.lookup (i : String) (τr : Ty) : Option Ty :=
  match τr with
  | .rcons i' τ τr' => if i = i' then some τ else Ty.lookup i τr'
  | _ => none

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
  -- 레코드:
  | proj (Γ : Context) (i : String) (t : Tm) (τi τr : Ty)
      (h : <{ Γ ⊢ t ⦂ τr }>) (hl : τr.lookup i = some τi) :
      <{ Γ ⊢ t.i ⦂ τi }>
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
  // 예제
  "연습문제 examples": body => exercise(stars: 2, name: "examples", body),
  "예제 1": [
아래 증명을 완성하세요. 이 증명에서는 Lean의 자동화 기능(타이핑 규칙들을 넘겨준 `apply_rules`나 `solve_by_elim` 등)을 마음껏 써도 됩니다. 하지만 타입 시스템이 어떻게 동작하는지 자신이 없다면, 먼저 기본 기능(특히 `apply HasType.app (τ₁ := …)`처럼 Lean이 스스로 알아낼 수 없는 타입을 직접 적어 주는 `apply`)만으로 증명을 해 본 다음, 필요하면 자동화를 이용해 증명을 압축하는 편이 좋을 수도 있습니다.
],
  "typing_example_2": ```lean
theorem typing_example_2 :
    <{ ∅ ⊢ (λ X : (I₁ : (A → A) :: I₂ : (B → B) :: nil) . X.I₂)
            (I₁ := (λ X : A . X) :: I₂ := (λ X : B . X) :: nil) ⦂ B → B }> := by
  sorry

theorem typing_nonexample :
    ¬ ∃ τ,
      <{ X ↦ (I₂ : (A → A) :: nil) ; ∅ ⊢
          (I₁ := (λ X : B . X) :: X) ⦂ τ }> := by
  sorry

theorem typing_nonexample_2 (y : String) :
    ¬ ∃ τ,
      <{ y ↦ A ; ∅ ⊢
          (λ X : (I₁ : A :: nil) . X.I₁)
            (I₁ := ~(Tm.var y) :: I₂ := ~(Tm.var y) :: nil) ⦂ τ }> := by
  sorry
```,
  // 타이핑의 성질
  // 올바른 형태 (2)
  "wf_rcd_lookup": ```lean
theorem wf_rcd_lookup (i : String) (τ τi : Ty)
    (hwf : τ.WellFormed) (hl : τ.lookup i = some τi) : τi.WellFormed := by
  induction τ with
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

theorem step_preserves_record_tm (tr tr' : Tm)
    (hrt : tr.IsRecord) (hs : tr ⟶ tr') : tr'.IsRecord := by
  cases hrt with
  | rnil => cases hs
  | rcons => cases hs <;> constructor

theorem hasType_wf (Γ : Context) (t : Tm) (τ : Ty)
    (ht : <{ Γ ⊢ t ⦂ τ }>) : τ.WellFormed := by
  induction ht with
  | var _ _ _ _ hwf => exact hwf
  | abs _ _ _ _ _ hwf _ ih => exact .arrow _ _ hwf ih
  | app _ _ _ _ _ _ _ ih₁ _ =>
    cases ih₁ with
    | arrow _ _ _ hwf₂ => exact hwf₂
  | proj _ i _ _ _ _ hl ih => exact wf_rcd_lookup i _ _ ih hl
  | rnil => exact .rnil
  | rcons _ _ _ _ _ _ _ _ hτr _ ih₁ ih₂ => exact .rcons _ _ _ ih₁ ih₂ hτr
```,
  // 필드 조회
  "필드 조회 1": [
보조정리: `∅ ⊢ v ⦂ τ`이고 `Ty.lookup i τ`가 `some τi`를 반환하면, `∅ ⊢ ti ⦂ τi`를 만족하는 어떤 항 `ti`에 대해 `Tm.lookup i v`는 `some ti`를 반환합니다.
],
  "필드 조회 2": code-role("display")[```lean
Ty.lookup i τ = Ty.lookup i τr
```],
  "필드 조회 3": code-role("display")[```lean
Tm.lookup i t = Tm.lookup i tr,
```],
  "lookup_field_in_value": ```lean
theorem lookup_field_in_value (v : Tm) (τ : Ty) (i : String) (τi : Ty)
    (hv : v.IsValue) (ht : <{ ∅ ⊢ v ⦂ τ }>) (hl : τ.lookup i = some τi) :
    ∃ ti, v.lookup i = some ti ∧ <{ ∅ ⊢ ti ⦂ τi }> := by
  generalize hΓ : (∅ : Context) = Γ at ht
  induction ht with
  | var => cases hv
  | abs => cases hl
  | app => cases hv
  | proj => cases hv
  | rnil => cases hl
  | rcons Γ i₀ t τ tr τr h hr _ _ _ ihr =>
    subst hΓ
    simp only [Ty.lookup] at hl
    simp only [Tm.lookup]
    by_cases hi : i = i₀
    · -- `i`가 첫 번째인 경우
      simp only [hi, ↓reduceIte, Option.some.injEq] at hl ⊢
      subst hl
      exists t
    · -- 꼬리에서 찾는 경우
      simp only [hi, ↓reduceIte] at hl ⊢
      cases hv with
      | rcons _ _ _ _ hvr => exact ihr hvr hl rfl
```,
  // 진행
  "progress": ```lean
theorem progress (t : Tm) (τ : Ty) (ht : <{ ∅ ⊢ t ⦂ τ }>) :
    t.IsValue ∨ ∃ t', t ⟶ t' := by
  -- 정리: `∅ ⊢ t ⦂ τ`라고 가정합시다. 그러면 다음 중 하나가 성립합니다.
  --   1. `t`는 값이거나,
  --   2. 어떤 `t'`에 대해 `t ⟶ t'`입니다.
  -- 증명: 주어진 타이핑 유도에 대한 귀납법으로 증명합니다.
  generalize hΓ : (∅ : Context) = Γ at ht
  induction ht with
  | var Γ x τ h _ =>
    -- 주어진 타이핑 유도의 마지막 규칙은 `HasType.var`일 수 없습니다.
    -- (문맥이 비어 있으므로) `∅ ⊢ x ⦂ τ`인 경우는 결코 있을 수
    -- 없기 때문입니다.
    subst hΓ
    cases h
  | abs =>
    -- 마지막으로 사용된 규칙이 `HasType.abs`라면
    -- `t = λ x : τ₁₁ . t₁₂`이고, 이는 값입니다.
    left
    constructor
  | app Γ τ₁ τ₂ t₁ t₂ h₁ h₂ ih₁ ih₂ =>
    -- 마지막으로 적용된 규칙이 `HasType.app`이라면 `t = t₁ t₂`이고,
    -- 규칙의 형태로부터 다음을 알 수 있습니다.
    --   `∅ ⊢ t₁ ⦂ τ₁ → τ₂`
    --   `∅ ⊢ t₂ ⦂ τ₁`
    -- 귀납 가설에 의해 `t₁`과 `t₂`는 각각 값이거나
    -- 한 단계 진행할 수 있습니다.
    subst hΓ
    right
    cases ih₁ rfl with
    | inl hv₁ =>
      -- `t₁`이 값인 경우
      cases ih₂ rfl with
      | inl hv₂ =>
        -- `t₂`가 값인 경우
        -- `t₁`과 `t₂`가 모두 값이면, 화살표 타입을 가질 수 있는
        -- 값은 추상화뿐이므로 `t₁ = λ x : τ₁₁ . t₁₂`임을
        -- 알 수 있습니다. 그런데 `Step.appAbs`에 의해
        -- `(λ x : τ₁₁ . t₁₂) t₂ ⟶ [x := t₂] t₁₂`입니다.
        cases hv₁ with
        | abs x τ₁₁ t₁₂ =>
          exists <{ [x := t₂] t₁₂ }>
          exact .appAbs _ _ _ _ hv₂
        | rnil => cases h₁
        | rcons => cases h₁
      | inr hs₂ =>
        -- `t₂`가 한 단계 진행하는 경우
        -- `t₁`이 값이고 `t₂ ⟶ t₂'`이면,
        -- `Step.app2`에 의해 `t₁ t₂ ⟶ t₁ t₂'`입니다.
        obtain ⟨t₂', hs⟩ := hs₂
        exists <{ t₁ t₂' }>
        exact .app2 _ _ _ hv₁ hs
    | inr hs₁ =>
      -- `t₁`이 한 단계 진행하는 경우
      -- 마지막으로, `t₁ ⟶ t₁'`이면 `Step.app1`에 의해
      -- `t₁ t₂ ⟶ t₁' t₂`입니다.
      obtain ⟨t₁', hs⟩ := hs₁
      exists <{ t₁' t₂ }>
      exact .app1 _ _ _ hs
  | proj Γ i t τi τr h hl ih =>
    -- 주어진 유도의 마지막 규칙이 `HasType.proj`라면
    -- `t = t.i`이고
    --     `∅ ⊢ t ⦂ τr`
    -- 입니다. 귀납 가설에 의해 `t`는 값이거나 한 단계 진행합니다.
    subst hΓ
    right
    cases ih rfl with
    | inl hv =>
      -- `t`가 값인 경우
      -- `t`가 값이면 보조정리 `lookup_field_in_value`를
      -- 이용해 어떤 `ti`에 대해 `Tm.lookup i t = some ti`임을 보일 수 있고,
      -- 이로부터 `Step.projRcd`에 의해 `t.i ⟶ ti`를
      -- 얻습니다.
      obtain ⟨ti, hget, _⟩ := lookup_field_in_value _ _ _ _ hv h hl
      exists ti
      exact .projRcd _ _ _ hv hget
    | inr hs =>
      -- `t`가 한 단계 진행하는 경우
      -- 반면 `t ⟶ t'`이면,
      -- `Step.proj1`에 의해 `t.i ⟶ t'.i`입니다.
      obtain ⟨t', hs⟩ := hs
      exists <{ t'.i }>
      exact .proj1 _ _ _ hs
  | rnil =>
    -- 주어진 유도의 마지막 규칙이 `HasType.rnil`이라면,
    -- `t = nil`이고, 이는 값입니다.
    left
    constructor
  | rcons Γ i t τ tr τr h hr _ _ ih ihr =>
    -- 마지막 규칙이 `HasType.rcons`라면 `t = (i := t :: tr)`이고
    --   `∅ ⊢ t ⦂ τ`
    --   `∅ ⊢ tr ⦂ τr`
    -- 입니다. 귀납 가설에 의해 `t`와 `tr`은 각각 값이거나 한 단계
    -- 진행할 수 있습니다.
    subst hΓ
    cases ih rfl with
    | inl hv =>
      -- 머리가 값인 경우
      cases ihr rfl with
      | inl hvr =>
        -- 꼬리가 값인 경우
        -- `t`와 `tr`이 모두 값이면 `i := t :: tr`도
        -- 값입니다.
        left
        exact .rcons _ _ _ hv hvr
      | inr hsr =>
        -- 꼬리가 한 단계 진행하는 경우
        -- `t`가 값이고 `tr ⟶ tr'`이면,
        -- `Step.rcdTail`에 의해
        -- `(i := t :: tr) ⟶ (i := t :: tr')`입니다.
        right
        obtain ⟨tr', hs⟩ := hsr
        exists <{ i := t :: tr' }>
        exact .rcdTail _ _ _ _ hv hs
    | inr hs =>
      -- 머리가 한 단계 진행하는 경우
      -- `t ⟶ t'`이면,
      -- `Step.rcdHead`에 의해
      -- `(i := t :: tr) ⟶ (i := t' :: tr)`입니다.
      right
      obtain ⟨t', hs⟩ := hs
      exists <{ i := t' :: tr }>
      exact .rcdHead _ _ _ _ hs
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
  "보존 1": [
앞에서처럼 치환 보조정리는 항 `t`에 대한 귀납법으로 증명합니다. (#link(<plf-StlcProp>)[StlcProp] 장의 증명과 비교해) 새로 생긴 경우는 `rcons` 경우 하나뿐입니다. 이 경우에는 항에 치환을 해도 그 항이 레코드 항인지 아닌지가 바뀌지 않는다는 것을 보이기 위해 약간의 추가 작업을 해야 합니다.
],
  "substitution_preserves_typing": ```lean
theorem substitution_preserves_typing (Γ : Context) (x : String)
    (τ' : Ty) (t v : Tm) (τ : Ty)
    (ht : <{ x ↦ τ' ; Γ ⊢ t ⦂ τ }>) (hv : <{ ∅ ⊢ v ⦂ τ' }>) :
    <{ Γ ⊢ [x := v] t ⦂ τ }> := by
  -- 각 경우에서 `ht`의 유도를 살펴볼 것입니다.
  induction t generalizing Γ τ with
  | var y =>
    cases ht with
    | var _ _ _ h hwf =>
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
  | app t₁ t₂ ih₁ ih₂ =>
    cases ht with
    | app _ _ _ _ _ h₁ h₂ => exact .app _ _ _ _ _ (ih₁ _ _ h₁) (ih₂ _ _ h₂)
  | abs y σ t₁ ih =>
    cases ht with
    | abs _ _ _ _ _ hwf h =>
      by_cases hxy : x = y
      · -- `x = y`
        subst hxy
        rw [PartialMap.update_shadow] at h
        simp only [subst, ↓reduceIte]
        exact .abs _ _ _ _ _ hwf h
      · -- `x ≠ y`
        rw [PartialMap.update_permute (Ne.symm hxy)] at h
        simp only [subst, hxy, ↓reduceIte]
        exact .abs _ _ _ _ _ hwf (ih _ _ h)
  | rproj t₁ i ih =>
    cases ht with
    | proj _ _ _ _ _ h hl => exact .proj _ _ _ _ _ (ih _ _ h) hl
  | rnil =>
    cases ht with
    | rnil => exact .rnil _
  | rcons i t₁ tr ih₁ ihr =>
    -- 순수 STLC와 비교해 유일하게 새로운 경우
    cases ht with
    | rcons _ _ _ _ _ _ h hr hτr htr =>
      apply HasType.rcons
      · exact ih₁ _ _ h
      · exact ihr _ _ hr
      · exact hτr
      · cases htr <;> constructor

theorem preservation (t t' : Tm) (τ : Ty)
    (ht : <{ ∅ ⊢ t ⦂ τ }>) (hs : t ⟶ t') : <{ ∅ ⊢ t' ⦂ τ }> := by
  generalize hΓ : (∅ : Context) = Γ at ht
  induction ht generalizing t' with
  | var => cases hs
  | abs => cases hs
  | app Γ τ₁ τ₂ t₁ t₂ h₁ h₂ ih₁ ih₂ =>
    subst hΓ
    cases hs with
    | appAbs =>
      cases h₁ with
      | abs _ _ _ _ _ _ hb =>
        exact substitution_preserves_typing _ _ _ _ _ _ hb h₂
    | app1 _ t₁' _ hs => exact .app _ _ _ _ _ (ih₁ _ hs rfl) h₂
    | app2 _ _ t₂' _ hs => exact .app _ _ _ _ _ h₁ (ih₂ _ hs rfl)
  | proj Γ i t τi τr h hl ih =>
    -- 순수 STLC와 비교해 새로운 경우
    -- 마지막 규칙이 `HasType.proj`였다면 `t = t₁.i`입니다.
    -- `t ⟶ t'`을 일으킬 수 있는 규칙은 `Step.proj1`과
    -- `Step.projRcd` 두 가지입니다. 전자의 경우 `t'`의 타이핑은
    -- 귀납 가설로부터 따라 나오므로 `Step.projRcd`만 살펴봅니다.
    --
    -- 이 경우 `t`는 레코드 값입니다. 규칙
    -- `HasType.proj`가 사용되었으므로, 어떤 `i`와 `τr`에 대해
    -- `∅ ⊢ t ⦂ τr`이고 `τr.lookup i = some τi`임을 압니다.
    -- 따라서 보조정리 `lookup_field_in_value`를 적용해
    -- 이 사영이 한 단계 진행하여 도달하는 레코드 원소를 찾을 수 있습니다.
    subst hΓ
    cases hs with
    | proj1 _ t₁' _ hs => exact .proj _ _ _ _ _ (ih _ hs rfl) hl
    | projRcd _ _ vi hv hget =>
      obtain ⟨vi', hget', hty⟩ := lookup_field_in_value _ _ _ _ hv h hl
      rw [hget, Option.some.injEq] at hget'
      subst hget'
      exact hty
  | rnil => cases hs
  | rcons Γ i t₁ τ tr τr h hr hτr htr ih ihr =>
    -- 순수 STLC와 비교해 새로운 경우
    -- 마지막 규칙이 `HasType.rcons`였다면, `tr.IsRecord`를 만족하는
    -- 어떤 `i`, `t₁`, `tr`에 대해 `t = (i := t₁ :: tr)`입니다. 그 단계가
    -- `Step.rcdHead`에 의한 것이라면 결과는 귀납 가설에서 바로
    -- 나옵니다. 그 단계가 `Step.rcdTail`에 의한 것이라면 어떤 `tr₂'`에 대해
    -- `tr ⟶ tr₂'`이고, `tr₂'.IsRecord`임을 보이려면 보조정리
    -- `step_preserves_record_tm`도 사용해야 합니다.
    subst hΓ
    cases hs with
    | rcdHead _ _ t₁' _ hs => exact .rcons _ _ _ _ _ _ (ih _ hs rfl) hr hτr htr
    | rcdTail _ _ _ tr₂' _ hs =>
      exact .rcons _ _ _ _ _ _ h (ihr _ hs rfl) hτr
        (step_preserves_record_tm _ _ htr hs)

end StlcExtendedRecords
```,
)

#records(..side(ids, parts, tokens: tokens))

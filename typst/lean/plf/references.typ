// References: 가변 참조의 타이핑: 이 판의 몫. 본문은 /common/plf/references.typ에 있고, 이 파일은 이 판의 레이블(ids),
// 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/plf/references.typ": references
#show: chapter

#let ids = (
  "References": <plf-References>,
  "정의": <plf-References--1>,
  "타입": <plf-References--1-2>,
  "항": <plf-References--1-3>,
  "타이핑 (미리 보기)": <plf-References--1-4>,
  "값과 치환": <plf-References--1-5>,
  "실용적인 측면": <plf-References--2>,
  "부수 효과와 순차 실행": <plf-References--2-1>,
  "참조와 별칭": <plf-References--2-2>,
  "공유 상태": <plf-References--2-3>,
  "객체": <plf-References--2-4>,
  "복합 타입에 대한 참조": <plf-References--2-5>,
  "널 참조": <plf-References--2-6>,
  "가비지 컬렉션": <plf-References--2-7>,
  "연산 의미론": <plf-References--3>,
  "위치": <plf-References--3-1>,
  "저장소": <plf-References--3-2>,
  "축약": <plf-References--3-3>,
  "타이핑": <plf-References--4>,
  "저장소 타이핑": <plf-References--4-1>,
  "타이핑 관계": <plf-References--4-2>,
  "성질": <plf-References--5>,
  "타입이 올바른 저장소": <plf-References--5-1>,
  "참조와 비종료": <plf-References--6>,
  "추가 연습문제": <plf-References--8>,
  "MoreStlc": <plf-MoreStlc>,
)

#let tokens = (
  "ref 5": (body: [`ref 5`], batchim: false),
  "r := 7": (body: [`r := 7`], batchim: true),
  "T": (body: [`τ`], batchim: false),
  "Ref T": (body: [`Ref τ`], batchim: false),
  "ref t": [`ref t`],
  "t": (body: [`τ`], batchim: false),
  "deref t": [`deref t`],
  "t₁ := t₂": [`t₁ := t₂`],
  "assign t₁ t₂": [`assign t₁ t₂`],
  "loc l": [`loc l`],
  "r": (body: [`R`], batchim: true),
  "s": (body: [`S`], batchim: false),
  "5": (body: [`4`], batchim: false),
  "incc": (body: [`Incc`], batchim: false),
  "decc": (body: [`Decc`], batchim: false),
  "c": (body: [`C`], batchim: false),
  "c, incc, decc": (body: [`C`, `Incc`, `Decc`], batchim: false),
  "newcounter": (body: [`Newcounter`], batchim: false),
  "Ref (Nat→Nat)": (body: [`Ref (Nat→Nat)`], batchim: true),
  "equal": [`Equal`],
  "update": [`Update`],
  "Option (Ref T)": [`Option (Ref τ)`],
  "Ref Nat": (body: [`Ref Nat`], batchim: true),
  "Ref Bool": [`Ref Bool`],
  "float": (body: [`Float`], batchim: false),
  "ref t₁": [`ref t₁`],
  "st": (body: [`ρ`], batchim: false),
  "store_lookup n st": (body: [`ρ[n]`], batchim: true),
  "replace": [`List.set`],
  "t --> t'": [`t ⟶ t'`],
  "t / st --> t' / st'": (body: [`t / ρ ⟶ t' / ρ'`], batchim: true),
  "st, st'": [`ρ`, `ρ'`],
  "[l:=v]st": (body: [`[l:=v]ρ`], batchim: false),
  "st.": (body: [`ρ`], batchim: false),
  "|st|": (body: [`ρ.length`], batchim: false),
  "st,v": (body: [`ρ, v`], batchim: false),
  "st ++ v::nil": (body: [`ρ.concat v`], batchim: false),
  "!(loc 1)": (body: [`!(loc 1)`], batchim: true),
  "[unit, unit]": [`unit, unit`],
  "[unit, \\x:Unit,x]": [`unit, λX:Unit.X`],
  "\\x:Unit,x": [`λX:Unit.X`],
  "T₁": (body: [`τ₁`], batchim: true),
  "Ref T₁": [`Ref τ₁`],
  "Gamma; st |-- t : T": [`Γ; ρ ⊢ t : τ`],
  "ST": (body: [`δ`], batchim: false),
  "[Unit, Unit→Unit]": (body: [`Unit, Unit→Unit`], batchim: true),
  "Gamma |-- t : T": (body: [`Γ / δ ⊢ t : T`], batchim: true),
  "Gamma": [`Γ`],
  "ST₁ |-- st": (body: [`δ₁ ⊢ ρ`], batchim: false),
  "ST₂ |-- st": (body: [`δ₂ ⊢ ρ`], batchim: false),
  "ST₁, ST₂": (body: [`δ₁`, `δ₂`], batchim: false),
  "ST_RefValue": (body: [`refValue`], batchim: false),
  "st'": [`ρ'`],
  "ST ++ T": (body: [`δ ++ δ'`], batchim: false),
  "extends": (body: [`Extends`], batchim: false),
  "ST_Assign": [`assign`],
  "T_App, T_Deref, T_Assign, T_Ref": [`app`, `deref`, `assign`, `ref`],
  "ref (\\x:Unit,unit)": (body: [`ref (λX:Unit.unit)`], batchim: true),
  "Unit → Unit": [`Unit → Unit`],
  "\\x:Unit,(!r) unit": (body: [`λX:Unit.(!R) unit`], batchim: true),
  "(!r) unit": (body: [`(!r) unit`], batchim: true),
  "-->+": (body: [`⟶+`], batchim: false),
  "-->*": (body: [`⟶*`], batchim: false),
  "t -->+ t'": [`t ⟶+ t'`],
  "loop": (body: [`loop`], batchim: false),
  "!(loc 0) unit": (body: [`!(loc 0) unit`], batchim: true),
  "[r:=(loc 0)]loop_fun": (body: [`[R:=(loc 0)] loop_fun`], batchim: true),
  "normalize": [`normalize`],
  "multi_refl": (body: [`Multi.refl`], batchim: false),
)

#let parts = (
  // References
  "References 1": [
지금까지 우리는 다양한 _순수_ 언어 기능을 살펴보았습니다. 함수 추상화, 숫자와 불리언 같은 기본 타입, 레코드와 배리언트 같은 구조화된 타입 등이 그것입니다. 이런 기능은 대부분의 프로그래밍 언어에서 뼈대를 이룹니다. Haskell 같은 순수 함수형 언어와 ML 같은 "대체로 함수형인" 언어는 물론이고, C 같은 명령형 언어와 Java, C\#, Scala 같은 객체 지향 언어도 마찬가지입니다.
],
  "References 2": none,
  // 정의
  "정의 1": [
거의 모든 프로그래밍 언어는 앞서 할당된 저장 공간의 내용을 바꾸는 대입 연산을 어떤 형태로든 제공합니다. (Lean은 보기 드문 예외입니다!)
],
  "정의 2": [
=== 구문 <plf-References--1-1>
],
  "정의 3": ```lean
namespace STLCRef

open scoped MyGetElem
```,
  "정의 4": [
- 이 셀의 현재 값을 읽으려면 역참조 연산자 `!`를 씁니다.

  예를 들어 `!(ref 5)`는 `5`로 축약됩니다.
],
  // 타입
  "ty": [
```bnf
τ ::= Nat
    | Unit
    | τ "→" τ
    | "Ref" τ ;
```

```lean
inductive Ty : Type where
  | nat : Ty
  | unit : Ty
  | arrow : Ty → Ty → Ty
  | ref : Ty → Ty
```
],
  // 항
  "tm": [
```bnf
t ::= "ref" t ("참조")
    | "!" t ("역참조")
    | t ":=" t ("대입")
    | l ("위치") ;
```

```lean
inductive Tm  : Type where
  -- 숫자를 갖춘 STLC:
  | var    : String → Tm
  | app    : Tm → Tm → Tm
  | abs    : String → Ty → Tm → Tm
  | const  : Nat → Tm
  | succ    : Tm → Tm
  | pred    : Tm → Tm
  | mult    : Tm → Tm → Tm
  | ite0  : Tm → Tm → Tm → Tm
  -- 새로운 항:
  | unit   : Tm
  | ref    : Tm → Tm
  | deref  : Tm → Tm
  | assign : Tm → Tm → Tm
  | loc    : Nat → Tm
```

#details(summary: [표기법])[
```lean
scoped syntax:max num : stlcTm
scoped syntax:60 stlcTm:60 " * " stlcTm:61 : stlcTm
scoped syntax:50 "if0 " stlcTm:51 " then " stlcTm:50 " else " stlcTm:50 : stlcTm

scoped syntax:60 stlcTm:60 " := " stlcTm:61 : stlcTm
scoped syntax:60 "Ref " stlcTy:61 : stlcTy
scoped syntax:60 "ref " stlcTm:61 : stlcTm
scoped syntax:60 "loc " stlcTm:61 : stlcTm
scoped syntax:60 "!" stlcTm:61 : stlcTm
scoped syntax:55 stlcTm:56 " ; " stlcTm:55 : stlcTm

scoped syntax stlcCtx " / " term:max " ⊢ " stlcTm " ⦂ " stlcTy : stlcQuoted

abbrev Tm.tseq t₁ t₂ :=
  Tm.app (.abs "X" .unit t₂) t₁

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
  subst := `STLCRef.subst
  hasType := `STLCRef.HasType

def extendedTyHandler : TyElabHandler :=
  fun recur k T => do
    match T with
    | `(stlcTy| Nat) =>
        return mkConst ``Ty.nat
    | `(stlcTy| Unit) =>
        return mkConst ``Ty.unit
    | `(stlcTy| Ref $τ:stlcTy) => do
        let τ ← recur τ
        return mkApp (mkConst ``Ty.ref) τ
    | _ => k T

def tyHandlers : TyElabHandler :=
  extendedTyHandler.orElse (commonTyHandler language)

partial def elabTy : TyElab :=
  tyHandlers elabTy <| unsupportedTy language

def extendedTmHandler : TmElabHandler :=
  fun recur k Γ free t => do
    match t with
    | `(stlcTm| $n:num) => do
        return (mkApp (mkConst ``Tm.const) (mkNatLit n.getNat), free )

    | `(stlcTm| Nat) => do
        throwError "`Nat` is not a valid term."

    | `(stlcTm| succ $t:stlcTm) => do
        let (t, free) ← recur Γ free t
        return (mkApp (mkConst ``Tm.succ) t, free)

    | `(stlcTm| pred $t:stlcTm) => do
        let (t, free) ← recur Γ free t
        return (mkApp (mkConst ``Tm.pred) t, free)

    | `(stlcTm| $t₁:stlcTm * $t₂:stlcTm) => do
        let (t₁, free) ← recur Γ free t₁
        let (t₂, free) ← recur Γ free t₂
        return (mkApp2 (mkConst ``Tm.mult) t₁ t₂, free)

    | `(stlcTm| if0 $c:stlcTm then $t:stlcTm else $e:stlcTm) => do
        let (c, free) ← recur Γ free c
        let (t, free) ← recur Γ free t
        let (e, free) ← recur Γ free e
        return (mkApp3 (mkConst ``Tm.ite0) c t e, free)

    | `(stlcTm| Unit) => do
        throwError "`Unit` is not a valid term."

    | `(stlcTm| unit) => do
        return (mkConst ``Tm.unit, free)

    | `(stlcTm| ref $t:stlcTm) => do
        let (t, free) ← recur Γ free t
        return (mkApp (mkConst ``Tm.ref) t, free)

    | `(stlcTm| !$t:stlcTm) => do
        let (t, free) ← recur Γ free t
        return (mkApp (mkConst ``Tm.deref) t, free)

    | `(stlcTm| loc $n:num) => do
        return (mkApp (mkConst ``Tm.loc) (mkNatLit n.getNat), free )

    | `(stlcTm| $t₁:stlcTm := $t₂:stlcTm) => do
        let (t₁, free) ← recur Γ free t₁
        let (t₂, free) ← recur Γ free t₂
        return (mkApp2 (mkConst ``Tm.assign) t₁ t₂, free)

    | `(stlcTm| $t₁:stlcTm ; $t₂:stlcTm) => do
        let (t₁, free) ← recur Γ free t₁
        let (t₂, free) ← recur Γ free t₂
        return (mkApp2 (mkConst ``Tm.tseq) t₁ t₂, free)

    | _ => k Γ free t

def tmHandlers : TmElabHandler :=
  extendedTmHandler.orElse (commonTmHandler language elabTy)

partial def elabTm : TmElab :=
  tmHandlers elabTm unsupportedTm

def elabCtx : CtxElab := elabCtxCommon language elabTy

-- `HasType`은 저장소 타이핑을 추가로 첫 번째 인자로 받으므로,
-- 타이핑 판단을 `elabQuoted`가 아니라 여기서 만든다.
def mkHasType (δ Γ t T : Expr) : TermElabM Expr := do
  let some hasType ← resolveId? (mkIdent language.hasType)
    | throwError "unknown declaration `{language.hasType}`"
  return mkApp4 hasType δ Γ t T

@[scoped term_elab StlcCommon.bracket]
def elabBracket : TermElab :=
  fun stx expectedType? => do
    match stx with
    | `(<{ $Γ:stlcCtx / $δ:term ⊢ $t:stlcTm ⦂ $T:stlcTy }>) => do
        let (Γ, scope) ← elabCtx Γ
        let (t, _) ← elabTm scope [] t
        let T ← elabTy T
        let δ ← elabTermEnsuringType δ (mkApp (mkConst ``List [Level.zero]) (mkConst ``Ty))
        mkHasType δ Γ t T
    | `(<{ $_:stlcCtx ⊢ $_:stlcTm ⦂ $_:stlcTy }>) =>
        throwError "typing judgments need a store typing: write `Γ / δ ⊢ t ⦂ τ`"
    | `(<{ $q:stlcQuoted }>) =>
        elabQuoted language elabTy elabTm elabCtx q expectedType?
    | _ => throwUnsupportedSyntax

end Elab

open scoped Elab

namespace Delab

open StlcCommon Elab Delab
open Lean PrettyPrinter Delaborator

@[app_unexpander Ty.nat]
private def Ty.unexpandNat : Unexpander
  | stx => do
    let Nat := mkObjectIdentFrom stx "Nat"
    let T ← `(stlcTy| $Nat:ident)
    `(<{ $T:stlcTy }>)

@[app_unexpander Ty.unit]
private def Ty.unexpandUnit : Unexpander
  | stx => do
    let Unit := mkObjectIdentFrom stx "Unit"
    let T ← `(stlcTy| $Unit:ident)
    `(<{ $T:stlcTy }>)

@[app_unexpander Ty.arrow]
private def Ty.unexpandArrow : Unexpander := Delab.unexpandArrow

@[app_unexpander Ty.ref]
private def Ty.unexpandRef : Unexpander
  | `($_ $T) => do
      let T' := getTy T
      `(<{ Ref $T':stlcTy }>)
  | _ => throw ()

private def reservedNames : String → Bool
  | "Nat" | "Unit" | "succ" | "pred"
  | "if0" | "ref" | "loc" | "Ref"
  | "unit" => true
  | _ => false

@[app_unexpander Tm.var]
private def Tm.unexpandVar : Unexpander := Delab.unexpandVar reservedNames ``Tm.var

@[app_delab Tm.var]
private def Tm.delabVar : Delab := Delab.delabVar ``Tm.var

@[app_unexpander Tm.app]
private def Tm.unexpandApp : Unexpander := Delab.unexpandApp

@[app_unexpander Tm.abs]
private def Tm.unexpandAbs : Unexpander := Delab.unexpandAbs

@[app_unexpander Tm.const]
private def Tm.unexpandConst : Unexpander
  | `($_ $n:num) => `(<{ $n:num }>)
  | _ => throw ()

@[app_unexpander Tm.succ]
private def Tm.unexpandSucc : Unexpander
  | stx@`($_ $t) => do
      let succ := mkObjectIdentFrom stx "succ"
      let t' := getTm t
      `(<{ $succ:ident $t':stlcTm }>)
  | _ => throw ()

@[app_unexpander Tm.pred]
private def Tm.unexpandPred : Unexpander
  | stx@`($_ $t) => do
      let pred := mkObjectIdentFrom stx "pred"
      let t' := getTm t
      `(<{ $pred:ident $t':stlcTm }>)
  | _ => throw ()

@[app_unexpander Tm.mult]
private def Tm.unexpandMult : Unexpander
  | `($_ $t₁ $t₂) => do
      let t₁' := getTm t₁
      let t₂' := getTm t₂
      `(<{ $t₁':stlcTm * $t₂':stlcTm }>)
  | _ => throw ()

@[app_unexpander Tm.tseq]
private def Tm.unexpandTseq : Unexpander
  | `($_ $t₁ $t₂) => do
      let t₁' := getTm t₁
      let t₂' := getTm t₂
      `(<{ $t₁':stlcTm ; $t₂':stlcTm }>)
  | _ => throw ()

@[app_unexpander Tm.ite0]
private def Tm.unexpandIte0 : Unexpander
  | `($_ $c $t $e) => do
      let c' := getTm c
      let t' := getTm t
      let e' := getTm e
      `(<{ if0 $c':stlcTm then $t':stlcTm else $e':stlcTm }>)
  | _ => throw ()

@[app_unexpander Tm.unit]
private def Tm.unexpandUnit : Unexpander
  | stx => do
      let unit := mkObjectIdentFrom stx "unit"
      let t ← `(stlcTm| $unit:ident)
      `(<{ $t:stlcTm }>)

@[app_unexpander Tm.assign]
private def Tm.unexpandAssign : Unexpander
  | `($_ $t₁ $t₂) => do
      let t₁' := getTm t₁
      let t₂' := getTm t₂
      `(<{ $t₁':stlcTm := $t₂':stlcTm }>)
  | _ => throw ()

@[app_unexpander Tm.ref]
private def Tm.unexpandRef : Unexpander
  | `($_ $t₁) => do
      let t₁' := getTm t₁
      `(<{ ref $t₁':stlcTm }>)
  | _ => throw ()

@[app_unexpander Tm.deref]
private def Tm.unexpandDeref : Unexpander
  | `($_ $t₁) => do
      let t₁' := getTm t₁
      `(<{ !$t₁':stlcTm }>)
  | _ => throw ()

@[app_unexpander Tm.loc]
private def Tm.unexpandLoc : Unexpander
  | `($_ $n:num) => `(<{ loc $n:num }>)
  | _ => throw ()

end Delab
```
]
],
  // 타이핑 (미리 보기)
  "타이핑 (미리 보기) 1": [
#display(centered: true, ```
      Γ ⊢ t₁ ⦂ τ₁
---------------------  (ref)
  Γ ⊢ ref t₁ ⦂ Ref τ₁

      Γ ⊢ t₁ ⦂ Ref τ₁
---------------------  (deref)
     Γ ⊢ !t₁ ⦂ τ₁

      Γ ⊢ t₁ ⦂ Ref τ₂
      Γ ⊢ t₂ ⦂ τ₂
---------------------  (assign)
Γ ⊢ t₁ := t₂ ⦂ Unit
```)
],
  // 값과 치환
  "value": [
```lean
inductive Tm.IsValue : Tm → Prop where
  | abs : forall x τ₂ t₁,
      IsValue <{λx : τ₂. t₁}>
  | nat : forall (n : Nat),
      IsValue (.const n)
  | unit :
      IsValue <{ unit }>
  | loc_ : forall (l : Nat),
      IsValue (.loc l)

-- Lean에는 `auto`가 쓰는 힌트 데이터베이스가 없으므로 Rocq의
-- `Hint Constructors`는 그대로 옮기지 않습니다. 다만 이 장에서는 레이블 속성
-- `StlcRefEval`을 이용해 어느 정도 대체합니다.
attribute [StlcRefEval] Tm.IsValue.abs Tm.IsValue.nat Tm.IsValue.unit Tm.IsValue.loc_
```

이 생성자의 이름이 `loc`이 아니라 `loc_`인 것은 `loc`이 참조를 위한 `<{ ... }>` 표기법이 도입한 키워드이기 때문입니다. 끝에 붙은 밑줄 덕분에 `induction`/`cases`에서 이 경우에 이름을 붙일 때 충돌이 일어나지 않습니다. 뒤에 나오는 `ref_`도 마찬가지입니다.
],
  "subst": [
```lean
def subst (x : String) (s : Tm) (t : Tm) : Tm :=
  match t with
  -- 순수 STLC
  | .var y =>
      if x = y then s else t
  | .abs y τ t₁ =>
      if x = y then t else <{ λ y : τ . [x := s] t₁ }>
  | .app t₁ t₂ =>
      <{ ([x := s] t₁) ([x := s] t₂) }>
  -- 숫자
  | .const _ =>
      t
  | .succ t₁ =>
      <{ succ ([x := s] t₁) }>
  | .pred t₁ =>
      <{ pred ([x := s] t₁) }>
  | .mult t₁ t₂ =>
      <{ ([x := s] t₁) * ([x := s] t₂) }>
  | .ite0 t₁ t₂ t₃ =>
      <{
        if0 [x := s] t₁
        then [x := s] t₂
        else [x := s] t₃
      }>
  -- 유닛
  | .unit => <{ unit }>
  -- 참조
  | .ref t₁ =>  <{ ref ([x := s] t₁) }>
  | .deref t₁ =>  <{ !([x := s] t₁) }>
  | .loc n => .loc n
  | .assign t₁ t₂ =>
      <{ ([x := s] t₁) := ([x := s] t₂) }>
```

#details(summary: [표기법 구현])[
```lean
open Lean PrettyPrinter in
@[app_unexpander subst]
def unexpandSubst : Unexpander := StlcCommon.Delab.unexpandSubst
```
]
],
  // 부수 효과와 순차 실행
  "부수 효과와 순차 실행 1": [
```
R:=succ(!R); !R
```

라고 쓰면 다음 식의 약식 표기가 됩니다.

```
(λX:Unit. !R) (R:=succ(!R))
```
],
  "x": [
```
R:=succ(!R); R:=succ(!R); R:=succ(!R); R:=succ(!R); !R
```

형식적으로는 순차 실행을 추상화와 적용으로 펼쳐지는 _유도 형식(derived form)_ `tseq`로 도입합니다.

#code-role("recall")[```lean
abbrev Tm.tseq (t₁ t₂ : Tm) : Tm :=
  Tm.app (.abs "X" .unit t₂) t₁
```]

또한 세미콜론을 쓰는 순차 실행 전용 표기법도 마련해 둡니다.

```lean
/-- info: <{ R := succ (!R) ; !R }> : Tm -/
#guard_msgs in
#check Tm.tseq <{R := succ (!R)}> <{!R}>
```
],
  // 참조와 별칭
  "참조와 별칭 1": [
#display(```
let R = ref 4 in
let S = R in
S := 82;
(!R)+1
```)
],
  "참조와 별칭 2": [
#display(```
R := 4; R := !S
```)
],
  "참조와 별칭 3": [
#display(```
R := !S
```)
],
  "참조와 별칭 4": [
#display(```
let R = ref 0 in
let S = R in
R := 4; R := !S
```)
],
  // 공유 상태
  "공유 상태 1": [
#display(```
let C = ref 0 in
let Incc = λ_:Unit. (C := succ (!C); !C) in
let Decc = λ_:Unit. (C := pred (!C); !C) in
  ...
```)
],
  "공유 상태 2": [
이 선언들이 있는 문맥에서 `Incc`를 호출하면 `C`가 바뀌고, 그 변화는 `Decc`를 호출하여 관측할 수 있습니다. 예를 들어 `...` 자리에 `(Incc unit; Incc unit; Decc unit)`을 넣으면 프로그램 전체의 결과는 `1`이 됩니다.
],
  // 객체
  "객체 1": ```
Newcounter =
  λ_:Unit.
      let C = ref 0 in
      let Incc = λ_:Unit. (C := succ (!C); !C) in
      let Decc = λ_:Unit. (C := pred (!C); !C) in
      {i=Incc, d=Decc}
```,
  "객체 2": [
```
let C₁ = newcounter unit in
let C₂ = newcounter unit in
// 이제 서로 다른 저장 셀 두 개를 할당했습니다!
let R₁ = C₁.i unit in
let R₂ = C₂.i unit in
R₂  // 2가 아니라 1이 나옵니다!
```

#exercise(stars: 1, name: "store_draw", manual: true)[
처음 두 `let`이 끝나고 세 번째가 막 시작하려는 실행 시점에서 저장소의 내용을 (종이에) 그려 보세요.
]
],
  // 복합 타입에 대한 참조
  "복합 타입에 대한 참조 1": [
#display(```
Equal =
  fix
    (λEq:Nat→Nat→Bool.
        λM:Nat. λN:Nat.
          if M=0 then iszero n
          else if N=0 then false
          else Eq (pred m) (pred n))
```)
],
  "복합 타입에 대한 참조 2": [
#display(```
Newarray = λ_:Unit. ref (λN:Nat.0)
```)
],
  "복합 타입에 대한 참조 3": [
#display(```
Lookup = λA:NatArray. λN:Nat. (!A) N
```)
],
  "복합 타입에 대한 참조 4": ```
Update = λA:NatArray. λM:Nat. λV:Nat.
  let Oldf = !A in
  A := (λN:Nat. if Equal M N then V else Oldf N);
```,
  "manual_grade_for_compact_update": [
#exercise(stars: 2, name: "compact_update", manual: true)[
`Update`를 다음과 같이 더 간결하게 정의한다면

#display(```
Update = λA:NatArray. λM:Nat. λV:Nat.
    A := (λN:Nat. if Equal M N then V else (!A) N);
```)

똑같이 동작할까요?
]
],
  // 널 참조
  "널 참조 1": [
우리의 참조와 C 스타일의 가변 변수 사이에는 마지막으로 중요한 차이가 하나 더 있습니다. C 같은 언어에서는 힙을 가리키는 포인터를 담은 변수가 때때로 `NULL` 값을 가질 수 있습니다. 이런 "널 포인터"를 역참조하는 것은 오류이며, 그 결과 깔끔한 예외가 발생하거나(Java와 C\#) 임의적이고 어쩌면 안전하지 않은 동작이 일어납니다(C, 그리고 C++ 같은 친척 언어). 널 포인터는 C 같은 언어에서 상당한 골칫거리입니다. 어떤 포인터든 널일 수 있다는 사실은 곧 프로그램 안의 어떤 역참조 연산이든 실패할 가능성이 있다는 뜻이기 때문입니다.
],
  "널 참조 2": [
먼저 합을 사용하여 _Logical Foundations_의 Lists 장에서 도입한 `option` 타입과 비슷한 것을 만들 수 있습니다. `Option τ`를 `Unit + τ`의 약식 표기로 정의합니다.
],
  // 가비지 컬렉션
  "가비지 컬렉션 1": [
이는 언어 설계에서의 취향 문제만은 _아닙니다_. 명시적인 해제 연산이 있으면 타입 안전성을 달성하기가 극도로 어렵습니다. 이를 실용적으로 해낸 언어는 Rust뿐인데, 그 대가로 별칭을 만들고 쓰는 일을 상당히 제약합니다.
],
  "manual_grade_for_type_safety_violation": [
#exercise(stars: 2, name: "type_safety_violation", manual: true)[
이로 인해 어떻게 타입 안전성이 깨질 수 있는지 보이세요.
]
],
  // 저장소
  "store": ```lean
abbrev Store := List Tm
```,
  "store_lookup": ```lean
open scoped MyGetElem
instance : MyGetElem Store Nat Tm where
  getElem ρ n := ρ.getD n <{unit}>

@[simp]
theorem Store_get_succ_tl (hd : Tm) (tl : Store) (n : Nat) :
  (hd :: tl)[n + 1] = tl[n] := by rfl

@[simp]
theorem Store_get_zero_hd (hd : Tm) (tl : Store) :
  (hd :: tl)[0] = hd := by rfl
```,
  "replace": [
#display(```
def List.set : (l : List α) → (n : Nat) → (a : α) → List α
  | cons _ as, 0,          b => cons b as
  | cons a as, Nat.succ n, b => cons a (set as n b)
  | nil,       _,          _ => nil
```)

예상할 수 있듯이 기술적인 보조정리도 몇 가지 필요합니다. 증명은 간단합니다.

```lean
theorem Store_get_set_eq (ρ : Store) (l : Nat) (x : Tm)
  (h : l < ρ.length) :
  (ρ.set l x)[l] = x := by
  induction ρ generalizing l with
  | nil => simp_all
  | cons hd tl ih => cases l <;> simp_all

theorem Store_get_set_neq (l₁ l₂ : Nat) (t : Tm) (ρ : Store) :
  l₁ ≠ l₂ ->
  (ρ.set l₂ t)[l₁] = ρ[l₁] := by
  induction ρ generalizing l₁ l₂ with
  | nil => simp
  | cons hd tl ih => cases l₁ <;> cases l₂ <;> simp_all
```
],
  // 축약
  "축약 1": none,
  "축약 2": [
#display(centered: true, ```
            v₂.IsValue
---------------------------------- (appAbs)
(λx:τ₂.t₁) v₂ / ρ ⟶ [x:=v₂]t₁ / ρ

           t₁ / ρ ⟶ t₁' / ρ'
--------------------------------   (app₁)
        t₁ t₂ / ρ ⟶ t₁' t₂ / ρ'

           v₁.IsValue
           t₂ / ρ ⟶ t₂' / ρ'
--------------------------------   (app₂)
        v₁ t₂ / ρ ⟶ v₁ t₂' / ρ'
```)
],
  "축약 3": [
이제 `ref` 식을 축약한 결과는 새로운 위치가 됩니다. 항의 구문과 값의 집합에 위치를 포함한 것은 이 때문입니다. 반드시 짚어 두어야 할 점은, 항의 구문을 이렇게 확장했다고 해서 _프로그래머_가 명시적이고 구체적인 위치가 들어간 항을 직접 쓰기를 의도하는 것은 아니라는 것입니다. 그런 항은 축약 도중의 중간 결과로만 나타납니다. 이상해 보일 수도 있지만, 이는 모든 축약 단계의 결과를 수정된 _항_으로 나타내기로 한 우리의 설계 결정에서 자연스럽게 따라 나옵니다. 예를 들어 바인딩된 식별자의 값을 담는 명시적인 스택을 두는 식으로 좀 더 "기계 같은" 모델을 택했다면, 허용되는 값의 집합에 위치를 추가한다는 발상이 더 당연해 보였을 것입니다.
],
  "축약 4": [
#display(centered: true, ```
 t₁ / ρ ⟶ t₁' / ρ'
-------------------- (deref)
!t₁ / ρ ⟶ !t₁' / ρ'
```)

`t₁`의 축약이 끝나면 `!l` 꼴의 식이 남아야 하며, 여기서 `l`은 어떤 위치입니다. (함수나 `unit` 같은 다른 종류의 값을 역참조하려는 항은 잘못된 것이며, 현재 할당된 저장소의 크기 ρ.length보다 큰 위치를 역참조하려는 항도 마찬가지입니다. 이런 경우 축약 규칙은 그냥 막혀 버립니다. 아래에서 확립할 타입 안전성 성질들은 타입이 올바른 항이 절대 이런 식으로 잘못 동작하지 않음을 보장해 줍니다.)

#display(centered: true, ```
     l < ρ.length
------------------------ (derefLoc)
!(loc l) / ρ ⟶ ρ[l] / ρ
```)
],
  "축약 5": [
#display(centered: true, ```
      t₁ / ρ ⟶ t₁' / ρ'
------------------------------ (assign₁)
t₁ := t₂ / ρ ⟶ t₁' := t₂ / ρ'

         v₁.IsValue
      t₂ / ρ ⟶ t₂' / ρ'
------------------------------ (assign₂)
v₁ := t₂ / ρ ⟶ v₁ := t₂' / ρ'
```)
],
  "축약 6": [
#display(centered: true, ```
           v.IsValue
         l < ρ.length
-------------------------------- (assign)
loc l := v / ρ ⟶ unit / [l:=v]ρ
```)
],
  "축약 7": [
#display(centered: true, ```
    t₁ / ρ ⟶ t₁' / ρ'
-------------------------- (ref)
ref t₁ / ρ ⟶ ref t₁' / ρ'
```)
],
  "축약 8": [
#display(centered: true, ```
           v.IsValue
-------------------------------- (refValue)
ref v / ρ ⟶ loc ρ.length / ρ, v
```)
],
  "step": [
#details(summary: [표기법])[
```lean
section
set_option hygiene false in
local notation:40
  t:71 " / " ρ:41 " ⟶ " t':71 " / " ρ':41 =>
  Step (t, ρ) (t', ρ')
```
]

```lean
inductive Step : Tm × Store → Tm × Store → Prop where
  -- 순수 STLC
  | appAbs {x : String} {τ₂ : Ty} {t₁ v₂ : Tm} {ρ : Store}
      (h : v₂.IsValue) :
      <{(λ x : τ₂ . t₁) v₂}> / ρ ⟶
      <{ [x := v₂] t₁ }> / ρ
  | app₁ {t₁ t₁' t₂ : Tm} {ρ ρ' : Store}
      (h : t₁ / ρ ⟶ t₁' / ρ') :
      <{t₁ t₂}> / ρ ⟶ <{t₁' t₂}> / ρ'
  | app₂ {v₁ t₂ t₂' : Tm} {ρ ρ' : Store}
      (h₁ : v₁.IsValue)
      (h₂ : t₂ / ρ ⟶ t₂' / ρ') :
      <{v₁ t₂}> / ρ ⟶ <{v₁ t₂'}> / ρ'
  -- 숫자
  | succNat {n : Nat} {ρ : Store} :
      <{ succ ~(Tm.const n) }> / ρ ⟶ Tm.const (n + 1) / ρ
  | succ {t₁ t₁' : Tm} {ρ ρ' : Store}
      (h : t₁ / ρ ⟶ t₁' / ρ') :
      <{ succ t₁ }> / ρ ⟶ <{ succ t₁' }> / ρ'
  | predConst {n : Nat} {ρ : Store} :
      <{ pred ~(Tm.const n) }> / ρ ⟶ Tm.const (n - 1) / ρ
  | pred {t₁ t₁' : Tm} {ρ ρ' : Store}
      (h : t₁ / ρ ⟶ t₁' / ρ') :
      <{ pred t₁ }> / ρ ⟶ <{ pred t₁' }> / ρ'
  | multConst {n₁ n₂ : Nat} {ρ : Store} :
      <{ ~(Tm.const n₁) * ~(Tm.const n₂) }> / ρ ⟶
      Tm.const (n₁ * n₂) / ρ
  | mult₁ {t₁ t₁' t₂ : Tm} {ρ ρ' : Store}
      (h : t₁ / ρ ⟶ t₁' / ρ') :
      <{ t₁ * t₂ }> / ρ ⟶ <{ t₁' * t₂ }> / ρ'
  | mult₂ {v₁ t₂ t₂' : Tm} {ρ ρ' : Store}
      (h₁ : v₁.IsValue)
      (h₂ : t₂ / ρ ⟶ t₂' / ρ') :
      <{ v₁ * t₂ }> / ρ ⟶ <{ v₁ * t₂' }> / ρ'
  | if0Step {t₁ t₁' t₂ t₃ : Tm} {ρ ρ' : Store}
      (h : t₁ / ρ ⟶ t₁' / ρ') :
      <{ if0 t₁ then t₂ else t₃ }> / ρ ⟶
      <{ if0 t₁' then t₂ else t₃ }> / ρ'
  | if0Zero {t₂ t₃ : Tm} {ρ : Store} :
      <{ if0 0 then t₂ else t₃ }> / ρ ⟶ t₂ / ρ
  | if0Nonzero {n : Nat} {t₂ t₃ : Tm} {ρ : Store} :
      <{ if0 ~(Tm.const (n + 1)) then t₂ else t₃ }> / ρ ⟶
      t₃ / ρ
  -- 참조
  | refValue {v : Tm} {ρ : Store}
      (h : v.IsValue) :
      <{ ref v }> / ρ ⟶ Tm.loc ρ.length / ρ.concat v
  | ref_ {t₁ t₁' : Tm} {ρ ρ' : Store}
      (h : t₁ / ρ ⟶ t₁' / ρ') :
      <{ ref t₁ }> / ρ ⟶ <{ ref t₁' }> / ρ'
  | derefLoc {l : Nat} {ρ : Store}
      (h : l < ρ.length) :
      <{ !~(Tm.loc l) }> / ρ ⟶ ρ[l] / ρ
  | deref {t₁ t₁' : Tm} {ρ ρ' : Store}
      (h : t₁ / ρ ⟶ t₁' / ρ') :
      <{ !t₁ }> / ρ ⟶ <{ !t₁' }> / ρ'
  | assign {v : Tm} {l : Nat} {ρ : Store}
      (h₁ : v.IsValue)
      (h₂ : l < ρ.length) :
      <{ ~(Tm.loc l) := v }> / ρ ⟶ <{ unit }> / ρ.set l v
  | assign₁ {t₁ t₁' t₂ : Tm} {ρ ρ' : Store}
      (h : t₁ / ρ ⟶ t₁' / ρ') :
      <{ t₁ := t₂ }> / ρ ⟶ <{ t₁' := t₂ }> / ρ'
  | assign₂ {v₁ t₂ t₂' : Tm} {ρ ρ' : Store}
      (h₁ : v₁.IsValue)
      (h₂ : t₂ / ρ ⟶ t₂' / ρ') :
      <{ v₁ := t₂ }> / ρ ⟶ <{ v₁ := t₂' }> / ρ'
end

attribute [StlcRefEval] Step.appAbs Step.app₁ Step.app₂
    Step.succ Step.succNat Step.pred Step.predConst
    Step.multConst Step.mult₁ Step.mult₂
    Step.if0Step Step.if0Zero Step.if0Nonzero
    Step.refValue Step.ref_ Step.derefLoc Step.deref Step.assign
    Step.assign₁ Step.assign₂
```

#details(summary: [표기법])[
```lean
scoped notation:40
  t:71 " / " ρ:41 " ⟶ " t':71 " / " ρ':41 =>
  Step (t, ρ) (t', ρ')
scoped notation:40
  t:71 " / " ρ:41 " ⟶* " t':71 " / " ρ':41 =>
  Multi Step (t, ρ) (t', ρ')
```
]
],
  // 타이핑
  "context": ```lean
abbrev Context := PartialMap String Ty
```,
  // 저장소 타이핑
  "저장소 타이핑 1": [
#display(centered: true, ```
 Γ ⊢ ρ[l] : τ₁
------------------
Γ ⊢ loc l : Ref τ₁
```)

그런데 `ρ`는 어디에서 오는 것일까요?
],
  "저장소 타이핑 2": [
#display(centered: true, ```
 Γ; ρ ⊢ ρ[l] : τ₁
---------------------
Γ; ρ ⊢ loc l : Ref τ₁
```)
],
  "cyclic_store": [
하지만 이 규칙으로는 충분하지 않습니다. 우선 타입 검사가 상당히 비효율적입니다. 위치 `l`의 타입을 계산하려면 `l`의 현재 내용 `v`의 타입을 계산해야 하기 때문입니다. `l`이 항 `τ`에 여러 번 나타나면, `τ`에 대한 타이핑 유도를 구성하는 동안 `v`의 타입을 여러 번 다시 계산하게 됩니다. 더 나쁜 것은, `v` 자체가 위치를 담고 있다면 _그 위치들_의 타입도 나타날 때마다 다시 계산해야 한다는 점입니다. 그보다 더 나쁜 것은, 저장소에 _순환_이 있으면 제안한 위치 타이핑 규칙으로는 아무것도 유도하지 못할 수도 있다는 점입니다. 예를 들어 다음 저장소에 대해서는 위치 `0`에 대한 유한한 타이핑 유도가 존재하지 않습니다.

```
λX:Nat. (!(loc 1)) X, λX:Nat. (!(loc 0)) X
```

#exercise(stars: 3, name: "cyclic_store", manual: true)[
축약하면 바로 이 순환 저장소를 만들어 내는 항을 찾을 수 있나요?

```lean
theorem cyclic_store:
  ∃ t,
    t / [] ⟶*
    <{ unit }> / (<{ λX:Nat. (!(loc 1)) X }> :: <{ λX:Nat. (!(loc 0)) X }> :: []) := by
  sorry
```
]
],
  "store_ty": [
```lean
abbrev StoreTy := List Ty
```

```lean
open scoped MyGetElem
instance : MyGetElem StoreTy Nat Ty where
  getElem δ n := δ.getD n <{Unit}>

@[simp]
theorem StoreTy_get_succ_tl (hd : Ty) (tl : StoreTy) (n : Nat) :
  (hd :: tl)[n + 1] = tl[n] := by rfl

@[simp]
theorem StoreTy_get_zero_hd (hd : Ty) (tl : StoreTy) :
  (hd :: tl)[0] = hd := by rfl
```
],
  "저장소 타이핑 3": [
#display(centered: true, ```
     l < δ.length
-----------------------
Γ; δ ⊢ loc l : Ref δ[l]
```)
],
  // 타이핑 관계
  "has_type": [
#display(centered: true, ```
     l < δ.length
-----------------------  (loc)
Γ; δ ⊢ loc l : Ref δ[l]

    Γ; δ ⊢ t₁ : τ₁
----------------------   (ref)
Γ; δ ⊢ ref t₁ : Ref τ₁

  Γ; δ ⊢ t₁ : Ref τ₁
  ------------------     (deref)
  Γ; δ ⊢ !t₁ : τ₁

  Γ; δ ⊢ t₁ : Ref τ₂
    Γ; δ ⊢ t₂ : τ₂
----------------------   (assign)
Γ; δ ⊢ t₁ := t₂ : Unit
```)

```lean
inductive HasType (δ : StoreTy) : Context → Tm → Ty → Prop where
  -- 순수 STLC
  | var {Γ : Context} {x : String} {τ₁ : Ty}
      (h : Γ[x] = some τ₁) :
      <{ Γ / δ ⊢ ~(Tm.var x) ⦂ τ₁ }>
  | abs {Γ : Context} {x : String} {τ₁ τ₂ : Ty} {t₁ : Tm}
      (h : <{ x ↦ τ₂ ; Γ / δ ⊢ t₁ ⦂ τ₁ }>) :
      <{ Γ / δ ⊢ λ x : τ₂ . t₁ ⦂ τ₂ → τ₁ }>
  | app {Γ : Context} {τ₁ τ₂ : Ty} {t₁ t₂ : Tm}
      (h₁ : <{ Γ / δ ⊢ t₁ ⦂ τ₂ → τ₁ }>)
      (h₂ : <{ Γ / δ ⊢ t₂ ⦂ τ₂ }>) :
      <{ Γ / δ ⊢ t₁ t₂ ⦂ τ₁ }>
  -- 숫자
  | const {Γ : Context} {n : Nat} :
      <{ Γ / δ ⊢ ~(Tm.const n) ⦂ Nat }>
  | succ {Γ : Context} {t₁ : Tm}
      (h : <{ Γ / δ ⊢ t₁ ⦂ Nat }>) :
      <{ Γ / δ ⊢ succ t₁ ⦂ Nat }>
  | pred {Γ : Context} {t₁ : Tm}
      (h : <{ Γ / δ ⊢ t₁ ⦂ Nat }>) :
      <{ Γ / δ ⊢ pred t₁ ⦂ Nat }>
  | mult {Γ : Context} {t₁ t₂ : Tm}
      (h₁ : <{ Γ / δ ⊢ t₁ ⦂ Nat }>)
      (h₂ : <{ Γ / δ ⊢ t₂ ⦂ Nat }>) :
      <{ Γ / δ ⊢ t₁ * t₂ ⦂ Nat }>
  | ite0 {Γ : Context} {t₁ t₂ t₃ : Tm} {τ : Ty}
      (h₁ : <{ Γ / δ ⊢ t₁ ⦂ Nat }>)
      (h₂ : <{ Γ / δ ⊢ t₂ ⦂ τ }>)
      (h₃ : <{ Γ / δ ⊢ t₃ ⦂ τ }>) :
      <{ Γ / δ ⊢ if0 t₁ then t₂ else t₃ ⦂ τ }>
  -- 유닛
  | unit {Γ : Context} :
      <{ Γ / δ ⊢ unit ⦂ Unit }>
  -- 참조
  | loc_ {Γ : Context} {l : Nat}
      (h : l < δ.length) :
      <{ Γ / δ ⊢ ~(Tm.loc l) ⦂ Ref ~(δ[l]) }>
  | ref_ {Γ : Context} {t₁ : Tm} {τ₁ : Ty}
      (h : <{ Γ / δ ⊢ t₁ ⦂ τ₁ }>) :
      <{ Γ / δ ⊢ ref t₁ ⦂ Ref τ₁ }>
  | deref {Γ : Context} {t₁ : Tm} {τ₁ : Ty}
      (h : <{ Γ / δ ⊢ t₁ ⦂ Ref τ₁ }>) :
      <{ Γ / δ ⊢ !t₁ ⦂ τ₁ }>
  | assign {Γ : Context} {t₁ t₂ : Tm} {τ₂ : Ty}
      (h₁ : <{ Γ / δ ⊢ t₁ ⦂ Ref τ₂ }>)
      (h₂ : <{ Γ / δ ⊢ t₂ ⦂ τ₂ }>) :
      <{ Γ / δ ⊢ t₁ := t₂ ⦂ Unit }>

attribute [StlcRefTyping] HasType.var HasType.abs HasType.app
    HasType.const HasType.succ HasType.pred HasType.mult
    HasType.ite0 HasType.unit
    HasType.loc_ HasType.ref_ HasType.deref HasType.assign
```

#details(summary: [표기법 구현])[
```lean
open Lean PrettyPrinter StlcCommon.Delab in
@[app_unexpander HasType]
def HasType.unexpand : Unexpander
  | `($_ $δ $Γ $t $T) => do
      let Γ' ← unexpandCtx Γ
      `(<{ $Γ':stlcCtx / $δ ⊢ $(getTm t):stlcTm ⦂ $(getTy T):stlcTy }>)
  | _ => throw ()
```
]
],
  // 성질
  "성질 1": [
마지막 과제는 표준적인 타입 안전성 성질들이 참조를 갖춘 STLC에서도 여전히 성립하는지 확인하는 것입니다. 진행 정리("타입이 올바른 항은 막히지 않는다")는 STLC에서와 거의 같게 진술하고 증명할 수 있습니다. 새 구성 요소를 처리하기 위해 증명에 간단한 경우 몇 가지만 추가하면 되므로, 먼저 이것부터 해치웁시다. 보존 정리는 조금 더 흥미롭고, 올바르게 진술하는 데에도 품이 조금 더 듭니다.
],
  // 타입이 올바른 저장소
  "preservation_wrong": [
축약 관계(시작 저장소와 끝 저장소)와 타이핑 관계(저장소 타이핑)를 모두 확장했으므로, 이 둘을 서로 관련지을 방법이 필요합니다. `ρ`와 `δ` 사이를 전혀 연결하지 않고 두 관계를 지금 모습 그대로만 써서 진행 정리를 진술하려 한다고 생각해 봅시다. 다음은 틀린 진술입니다.

#code-role("error")[```lean
theorem progress_wrong (δ : StoreTy) (t : Tm) (τ : Ty) (ρ : Store)
    (hTy : <{ ∅ / δ ⊢ t ⦂ τ }>) :
    (t.IsValue ∨ ∃ t' ρ', t / ρ ⟶ t' / ρ') := by
```]

문제는 `hTy`가 우리가 축약에 쓰는 실제 저장소 `ρ`에 대해 아무것도 말해 주지 않는다는 것입니다. 예를 들어 `δ[0] = Nat`이라고 하면 `!(loc 0)`은 타입 `Nat`을 가지는, 타입이 올바른 항입니다. 그런데 `ρ`를 빈 저장소로 잡으면 `ρ[0]`은 정의되지 않습니다. 그러면 `!(loc 0)`은 막힙니다. 값이 아니면서, `ρ`에 조회할 위치 `0`이 없으니 한 단계 진행할 수도 없기 때문입니다. 이런 경우를 배제하려면 `ρ`가 자신에 대한 `δ`의 가정을 실제로 만족하도록 요구해야 합니다. 저장소 `ρ`의 각 위치 `l`에 있는 항이 `δ`의 위치 `l`에 있는 타입을 가지면, 저장소 `ρ`가 저장소 타이핑 `δ`에 대해 _타입이 올바르다_고 합니다. 위치에 저장되는 것은 닫힌 항뿐이므로(왜일까요?) 빈 문맥에서 타입을 매기는 것으로 충분합니다. 다음 `StoreWellTyped` 정의가 이를 형식화합니다.

```lean
def StoreWellTyped (δ:StoreTy) (ρ:Store) :=
  δ.length = ρ.length ∧
  (∀ (l : Nat), l < ρ.length → <{ ∅ / δ ⊢ ~(ρ[l]) ⦂ ~(δ[l]) }>)
```

비형식적으로는 `StoreWellTyped δ ρ`를 `δ ⊢ ρ`라고 쓰겠습니다.

```lean
scoped notation:40 δ:41 " ⊢ " ρ:41 => StoreWellTyped δ ρ
```
],
  "타입이 올바른 저장소 1": none,
  "연습문제 store_not_unique": body => exercise(stars: 3, name: "store_not_unique", body),
  "store_not_unique": ```lean
theorem store_not_unique:
  exists ρ, exists δ₁, exists δ₂,
    δ₁ ⊢ ρ ∧ δ₂ ⊢ ρ ∧ δ₁ ≠ δ₂ := by
  sorry
```,
  "preservation_lesswrong": [
=== 진행 <plf-References--5-2>

진행 증명은 STLC의 진행 증명과 아주 비슷하며, 새로운 구문 구성 요소를 위한 경우가 몇 가지 추가될 뿐입니다. `hStoreTy`가 쓰이는 곳은 `deref`와 `assign` 경우입니다.

```lean
theorem progress (δ : StoreTy) (t : Tm) (τ : Ty) (ρ : Store)
  (hTy : <{ ∅ / δ ⊢ t ⦂ τ }>)
  (hStoreTy : δ ⊢ ρ) :
  (t.IsValue ∨ ∃ t' ρ', t / ρ ⟶ t' / ρ') := by
    have ⟨hLen, _⟩ := hStoreTy
    generalize heq : (∅ : Context) = Γ at hTy
    induction hTy with (subst_vars; first
      | contradiction
      -- `t`가 명백히 값인 경우를 처리합니다
      | try (left; constructor; done))
    | app h₁ _ ih₁ ih₂ =>
      right; cases ih₁ (by rfl) with
      -- t₁이 값인 경우
      | inl hv₁ =>
        cases ih₂ (by rfl) with
        -- t₂가 값인 경우
        | inl hv₂ =>
          cases hv₁ <;> try contradiction
          apply Exists.intro; apply Exists.intro; solve_by_elim using StlcRefEval
        -- t₂가 한 단계 진행하는 경우
        | inr hs₂ =>
          have ⟨t₂', ρ', hs₂⟩ := hs₂
          apply Exists.intro; apply Exists.intro; solve_by_elim using StlcRefEval
      -- t₁이 한 단계 진행하는 경우
      | inr hs₁ =>
        have ⟨t₁', ρ', hs₁⟩ := hs₁
        apply Exists.intro; apply Exists.intro; solve_by_elim using StlcRefEval
    | succ h ih
    | pred h ih =>
      -- 이 두 경우는 똑같습니다
      right; cases ih (by rfl) with
      -- t₁이 값인 경우
      | inl hv =>
        cases hv <;> try contradiction
        apply Exists.intro; apply Exists.intro; solve_by_elim using StlcRefEval
      -- t₁이 한 단계 진행하는 경우
      | inr hs =>
        have ⟨t₁', ρ', hs⟩ := hs
        apply Exists.intro; apply Exists.intro; solve_by_elim using StlcRefEval
    | mult h₁ h₂ ih₁ ih₂ =>
      right; cases ih₁ (by rfl) with
      -- t₁이 값인 경우
      | inl hv₁ =>
        cases ih₂ (by rfl) with
        -- t₂가 값인 경우
        | inl hv₂ =>
          cases hv₁ <;> try contradiction
          cases hv₂ <;> try contradiction
          apply Exists.intro; apply Exists.intro; solve_by_elim using StlcRefEval
        -- t₂가 한 단계 진행하는 경우
        | inr hs₂ =>
          have ⟨t₂', ρ', hs₂⟩ := hs₂
          apply Exists.intro; apply Exists.intro; solve_by_elim using StlcRefEval
      -- t₁이 한 단계 진행하는 경우
      | inr hs₁ =>
        have ⟨t₁', ρ', hs₁⟩ := hs₁
        apply Exists.intro; apply Exists.intro; solve_by_elim using StlcRefEval
    | ite0 h₁ _ _ ih₁ _ _ =>
      right; cases ih₁ (by rfl) with
      -- t₁이 값인 경우
      | inl hv₁ =>
        cases hv₁ with (try contradiction)
        | nat n =>
          cases n <;> (apply Exists.intro; apply Exists.intro; solve_by_elim using StlcRefEval)
      -- t₁이 한 단계 진행하는 경우
      | inr hs₁ =>
        have ⟨t₁', ρ', hs₁⟩ := hs₁
        apply Exists.intro; apply Exists.intro; solve_by_elim using StlcRefEval
    | ref_ _ ih =>
      right; cases ih (by rfl) with
      -- t₁이 값인 경우
      | inl hv =>
        apply Exists.intro; apply Exists.intro; solve_by_elim using StlcRefEval
      -- t₁이 한 단계 진행하는 경우
      | inr hs =>
        have ⟨t₁', ρ', hs⟩ := hs
        apply Exists.intro; apply Exists.intro; solve_by_elim using StlcRefEval
    | deref h ih =>
      right; cases ih (by rfl) with
      -- t₁이 값인 경우. t₁의 타이핑에서 `l < δ.length`를 알 수 있고,
      -- `hLen`이 이를 `l < ρ.length`로 바꿔 주므로 `ρ[l]`이
      -- 실제로 정의되어 있어 그쪽으로 한 단계 진행할 수 있습니다
      | inl hv =>
        cases hv with (inversion h)
        | loc_ l => exists ρ[l], ρ; apply Step.derefLoc; lia
      -- t₁이 한 단계 진행하는 경우
      | inr hs =>
        have ⟨t₁', ρ', hs⟩ := hs
        apply Exists.intro; apply Exists.intro; solve_by_elim using StlcRefEval
    | @assign _ _ t₂ _ h₁ _ ih₁ ih₂ =>
      right; cases ih₁ (by rfl) with
      -- t₁이 값인 경우
      | inl hv₁ =>
        cases ih₂ (by rfl) with
        -- t₂가 값인 경우
        | inl hv₂ =>
          -- `deref`에서처럼 `hLen`이 `l < δ.length`를
          -- `l < ρ.length`로 바꿔 주므로 `ρ.set l t₂`가 잘 정의됩니다
          cases hv₁ with (inversion h₁)
          | loc_ l => exists <{ unit }>, ρ.set l t₂; apply Step.assign hv₂; lia
        -- t₂가 한 단계 진행하는 경우
        | inr hs₂ =>
          have ⟨_, _, _⟩ := hs₂
          apply Exists.intro; apply Exists.intro; solve_by_elim using StlcRefEval
      -- t₁이 한 단계 진행하는 경우
      | inr hs₁ =>
        have ⟨t₁', ρ', hs₁⟩ := hs₁
        apply Exists.intro; apply Exists.intro; solve_by_elim using StlcRefEval
```

이 증명은 꽤 길고, 여러 경우가 되풀이됩니다. 자동화를 적절히 활용하면 훨씬 짧게 만들 수 있습니다.

```lean
theorem progress_shorter (δ : StoreTy) (t : Tm) (τ : Ty) (ρ : Store)
  (hTy : <{ ∅ / δ ⊢ t ⦂ τ }>)
  (hStoreTy : δ ⊢ ρ) :
  (t.IsValue ∨ ∃ t' ρ', t / ρ ⟶ t' / ρ') := by
    have ⟨hLen, _⟩ := hStoreTy
    generalize heq : (∅ : Context) = Γ at hTy
    induction hTy with (
      subst_vars; first
      | contradiction
      -- `t`가 명백히 값인 경우를 처리합니다
      | (left; constructor; done)
      -- 그 밖의 경우에는 `t`가 한 단계 진행합니다
      | (right
         -- 귀납 가설을 적용하고 싶지만 자동화 안에서는 그 이름을
         -- 부를 수 없습니다. 대신 원하는 결과를 다시 진술하고,
         -- 이름 없는 `ih`로 그것을 증명하는 방법은
         -- `solve_by_elim`이 찾아내게 합니다
         (obtain hv | ⟨t', ρ', hs⟩ : Tm.IsValue _ ∨ ∃ t' ρ', _ / ρ ⟶ t' / ρ' := by
           solve_by_elim) <;>
         -- `t`의 타입으로부터 가능한 값이 하나로 정해지는
         -- 간단한 경우를 처리합니다
         try
           (try (cases hv <;> try contradiction)) <;>
           (apply Exists.intro; apply Exists.intro; solve_by_elim using StlcRefEval)))
    | app h₁ _ _ ih₂ =>
      cases hv <;> inversion h₁
      obtain hv₂ | ⟨t₂', ρ', hs₂⟩ := ih₂ (by rfl) <;>
      (apply Exists.intro; apply Exists.intro; solve_by_elim using StlcRefEval)
    | mult h₁ h₂ _ ih₂ =>
      cases hv <;> try contradiction
      cases ih₂ (by rfl) with
      | inl hv₂ =>
        cases hv₂ <;> try contradiction
        apply Exists.intro; apply Exists.intro; solve_by_elim using StlcRefEval
      | inr hs₂ =>
        have ⟨t₂', ρ', hs₂⟩ := hs₂
        apply Exists.intro; apply Exists.intro; solve_by_elim using StlcRefEval
    | ite0 h₁ =>
      cases hv with (inversion h₁)
      | nat n =>
        cases n <;>
        (apply Exists.intro; apply Exists.intro; solve_by_elim using StlcRefEval)
    | deref h =>
      cases hv <;> inversion h
      apply Exists.intro; apply Exists.intro; apply Step.derefLoc; lia
    | assign h₁ _ _ ih₂ =>
      cases hv <;> inversion h₁
      cases ih₂ (by rfl) with
      | inl hv₂ =>
        apply Exists.intro; apply Exists.intro; apply Step.assign hv₂; lia
      | inr hs₂ =>
        have ⟨t₂', ρ', hs₂⟩ := hs₂
        apply Exists.intro; apply Exists.intro; solve_by_elim using StlcRefEval
```

=== 저장소 타이핑의 확장 <plf-References--5-3>

진행을 증명했으니 이제 보존으로 눈을 돌려 봅시다. 방금 정의한 `StoreWellTyped` 관계를 써서 보존을 진술해 본 첫 시도는 다음과 같습니다.

#code-role("error")[```lean
theorem preservation_wrong (δ : StoreTy) (τ : Ty) (t t' : Tm) (ρ ρ' : Store) :
  <{ ∅ / δ ⊢ t ⦂ τ }> →
  t / ρ ⟶ t' / ρ' →
  δ ⊢ ρ →
  <{ ∅ / δ ⊢ t' ⦂ τ }> := by
```]
],
  "extends": [
축약 도중에 저장소의 크기가 커질 수 있으므로, 분명히 저장소 _타이핑_도 축약 도중에 커질 수 있도록 허용해야 합니다. 이것이 다음 정의의 동기입니다. `δ'`가 그저 `δ`의 끝에 새 타입 몇 개를 덧붙인 것일 때, 저장소 타입 `δ'`가 `δ`를 _확장한다_고 말합니다.

```lean
inductive Extends : StoreTy → StoreTy → Prop where
  | nil (δ' : StoreTy) : Extends δ' []
  | cons (τ : Ty) {δ' δ : StoreTy} (h : Extends δ' δ) :
      Extends (τ::δ') (τ::δ)

attribute [StlcRefTyping] Extends.nil Extends.cons
```

예를 들어 타입이 `Nat`인 위치 하나만 있는 저장소 타이핑 `[Nat]`은 빈 저장소 타이핑을 확장합니다.

확장된 문맥에 관한 기술적인 보조정리가 몇 가지 필요합니다. 첫째, 확장된 저장소 타이핑에서 타입을 조회하면 원래 저장소 타이핑에서와 같은 결과가 나옵니다.

```lean
theorem extends_lookup {l : Nat} {δ δ' : StoreTy}
  (h₁ : l < δ.length)
  (h₂ : Extends δ' δ) :
  δ'[l] = δ[l] := by

    induction δ generalizing l δ' with
    | nil => simp_all
    | cons hd tl ih =>
      cases δ' with
      | nil => inversion h₂
      | cons hd' tl' =>
        inversion h₂
        cases l with
        | zero => rfl
        | succ l =>
          simp only [StoreTy_get_succ_tl]; apply ih
          · simp_all
          · assumption
```

다음으로, `δ'`가 `δ`를 확장하면 `δ'`의 길이는 `δ`의 길이 이상입니다.

```lean
theorem length_extends {l : Nat} {δ δ' : StoreTy}
  (h₁ : l < δ.length)
  (h₂ : Extends δ' δ) :
  l < δ'.length := by
    induction h₂ generalizing l with
    | nil => simp_all
    | cons τ h ih =>
        simp only [List.length_cons]
        cases l with
        | zero => lia
        | succ l' =>
          apply Nat.succ_lt_succ; apply ih
          simp_all
```
],
  "extends_app": [
```lean
theorem extends_app (δ δ' : StoreTy) : Extends (δ ++ δ') δ := by
  induction δ generalizing δ' <;> apply_rules using StlcRefTyping

theorem extends_refl (δ : StoreTy) : Extends δ δ := by
  induction δ <;> apply_rules using StlcRefTyping
```

=== 보존 <plf-References--5-4>

이제 타입 보존 성질의 올바른 진술을 제시할 수 있습니다.

```lean
def preservation_theorem {δ : StoreTy} {t t' : Tm} {τ : Ty} {ρ ρ' : Store} :=
  (hTy : <{ ∅ / δ ⊢ t ⦂ τ }>) →
  (hStoreTy : δ ⊢ ρ) →
  (hEval : t / ρ ⟶ t' / ρ') →
    ∃ δ', Extends δ' δ ∧ (<{ ∅ / δ' ⊢ t' ⦂ τ }>) ∧ (δ' ⊢ ρ')
```

보존 정리가 주장하는 것은 `δ`를 확장하는(즉 모든 기존 위치의 값에 대해 `δ`와 일치하는) _어떤_ 저장소 타이핑 `δ'`의 존재와, 새 항 `t'`의 타입이 그 `δ'`에 대해 올바르다는 사실뿐이며, `δ'`가 정확히 무엇인지는 알려 주지 않는다는 점에 유의하세요. 물론 직관적으로는 `δ'`가 `δ`이거나, 아니면 정확히 `δ ++ [τ₁]`이라는 것이 분명합니다. 여기서 `τ₁`은 확장된 저장소 `ρ ++ [v₁]`에 있는 값 `v₁`의 타입입니다. 하지만 이를 명시적으로 진술하면 정리의 진술이 복잡해질 뿐 더 유용해지지는 않습니다. 위의 더 약한 버전도 (결론이 가설을 함의하므로) 이미 "크랭크를 돌리듯" 반복 적용하여 모든 축약 단계의 _순차_가 타입의 올바름을 보존한다고 결론 내리기에 알맞은 형태이기 때문입니다. 이것을 진행 성질과 결합하면 "타입이 올바른 프로그램은 결코 잘못되지 않는다"는 익숙한 보장을 얻습니다.
],
  "타입이 올바른 저장소 2": [
==== 치환 보조정리 <plf-References--5-4-1>
],
  "weakening": [
```lean
theorem weakening {Γ Γ' : Context} {δ : StoreTy} {t : Tm} {τ: Ty}
    (hi : Γ ⊆ Γ')
    (ht : <{ Γ / δ ⊢ t ⦂ τ }>) :
     <{ Γ' / δ ⊢ t ⦂ τ }> := by
  induction ht generalizing Γ' with (apply_rules [PartialMap.update_subset] using StlcRefTyping)
```

```lean
theorem weakening_empty {Γ : Context} {δ : StoreTy} {t : Tm} {τ: Ty}
    (ht :<{ ∅ / δ ⊢ t ⦂ τ }>) :
    <{ Γ / δ ⊢ t ⦂ τ }> := by
  apply weakening (Γ := ∅)
  · intros x b contra
    contradiction
  · assumption
```

```lean
theorem substitution_preserves_typing (Γ : Context) (δ : StoreTy) (x : String)
    (τ₁ : Ty) (t v : Tm) (τ : Ty)
    (ht : <{ x ↦ τ₁ ; Γ / δ⊢ t ⦂ τ }>)
    (hv : <{ ∅ / δ ⊢ v ⦂ τ₁ }>) :
    <{ Γ / δ ⊢ [x := v] t ⦂ τ }> := by
  induction t generalizing Γ τ with (
    rw [subst]; try (inversion ht; apply_rules using StlcRefTyping; done))
    | var y =>
        inversion ht with | _ h =>
        by_cases h₁ : x = y
        · subst h₁; simp at h; subst h;
          apply weakening_empty at hv
          simp; assumption
        · rw [PartialMap.update_neq] at h <;> simp_all
          apply_rules using StlcRefTyping
    | abs y _ _ ih =>
        inversion ht with | _ h =>
        by_cases h₁ : x = y
        · simp_all [PartialMap.update_shadow]; apply_rules using StlcRefTyping
        · rw [PartialMap.update_permute] at h
          · simp_all; apply_rules using StlcRefTyping
          · lia
```

==== 대입은 저장소 타이핑을 보존한다 <plf-References--5-4-2>
],
  "assign_pres_store_typing": [
```lean
theorem assign_pres_store_typing {δ : StoreTy} {ρ : Store} {l : Nat} {t : Tm}
  (hLen : l < ρ.length)
  (hStoreTy : δ ⊢ ρ)
  (hTy : <{ ∅ / δ ⊢ t ⦂ ~(δ[l]) }>) :
  δ ⊢ ρ.set l t := by
    have ⟨h₁, h₂⟩ := hStoreTy
    constructor
    · simp_all [List.length_set]
    · intro l' hLen'
      by_cases h₁ : l' = l
      · subst_vars
        rw [Store_get_set_eq] <;> assumption
      · rw [Store_get_set_neq] <;> try assumption
        apply h₂
        simp_all [List.length_set]
```

==== 저장소에 대한 약화 <plf-References--5-4-3>
],
  "store_weakening": [
```lean
theorem store_weakening {Γ : Context} {δ δ' : StoreTy} {t : Tm} {τ : Ty}
  (hExt : Extends δ' δ)
  (hTy : <{ Γ / δ ⊢ t ⦂ τ }>) :
  <{ Γ / δ' ⊢ t ⦂ τ }> := by
    induction hTy with (try (apply_rules using StlcRefTyping; done))
    | loc_ h =>
        rw [←extends_lookup] <;> try assumption
        apply HasType.loc_
        apply length_extends <;> assumption
```

`store_weakening` 보조정리를 사용하면, 어떤 저장소가 저장소 타이핑에 대해 타입이 올바를 때, 그 저장소를 새 항 `t₁`로 확장한 것도 저장소 타이핑을 `t₁`의 타입 `τ₁`로 확장한 것에 대해 여전히 타입이 올바르다는 것을 증명할 수 있습니다.

```lean
theorem store_well_typed_app {δ : StoreTy} {ρ : Store} {t₁ : Tm} {τ₁ : Ty}
  (hStoreTy : δ ⊢ ρ)
  (hTy : <{ ∅ / δ ⊢ t₁ ⦂ τ₁ }>) :
  (δ.concat τ₁) ⊢ (ρ.concat t₁) := by
    have ⟨h₁, h₂⟩ := hStoreTy
    simp_all only [List.concat_eq_append]
    constructor
    · simp_all
    · simp_all only [List.length_append, List.length_cons, List.length_nil, Nat.zero_add]
      intro l hl
      inversion hl with
      | refl =>
          apply store_weakening <;> try assumption
          apply extends_app
          simp_all [MyGetElem.getElem]
      | step hl =>
          apply store_weakening <;> try assumption
          · apply extends_app
          · have hl' : l < ρ.length := by lia
            simp_all [MyGetElem.getElem, List.getElem?_append_left]
```

==== 증명! <plf-References--5-4-4>

모든 준비를 제대로 갖추었으니, 보존의 증명은 사실 꽤 간단합니다. 진행의 `deref`와 `assign` 경우에는 위치가 저장소에 _존재_하기만 하면 되었지만, 보존의 이 경우들에서는 그 위치의 _내용_이 실제로 `δ`가 주장하는 타입을 가진다는 것까지 알아야 합니다.

```lean
theorem preservation {δ : StoreTy} {t t' : Tm} {τ : Ty} {ρ ρ' : Store}
  (hTy : <{ ∅ / δ ⊢ t ⦂ τ }>)
  (hStoreTy : δ ⊢ ρ)
  (hEval : t / ρ ⟶ t' / ρ') :
    ∃ δ', Extends δ' δ ∧ (<{ ∅ / δ' ⊢ t' ⦂ τ }>) ∧ (δ' ⊢ ρ') := by

    generalize heq : (∅ : Context) = Γ at hTy
    -- `t`가 한 단계 진행하지 않는 목표를 처리합니다
    induction hTy generalizing t' with (
      subst_vars; try (inversion hEval; done))
    | app h₁ h₂ ih₁ ih₂ =>
      inversion hEval with
      | appAbs =>
        inversion h₁ with | abs h =>
        exists δ; constructor
        apply extends_refl; constructor
        apply_rules [substitution_preserves_typing, extends_refl]
          using StlcRefTyping
        assumption
      | app₁ hs =>
        have ⟨δ', hExt, hTy', hStoreTy'⟩ := ih₁ hs rfl
        exists δ'; constructor
        assumption; constructor
        solve_by_elim [store_weakening] using StlcRefTyping
        assumption
      | app₂ _ hs =>
        have ⟨δ', hExt, hTy', hStoreTy'⟩ := ih₂ hs rfl
        exists δ'; constructor
        assumption; constructor
        solve_by_elim [store_weakening] using StlcRefTyping
        assumption
    | succ _ ih =>
      inversion hEval with
      | succNat =>
        exists δ; constructor
        apply extends_refl; constructor
        constructor
        assumption
      | succ hs =>
        have ⟨δ', hExt, hTy', hStoreTy'⟩ := ih hs rfl
        exists δ'; constructor
        assumption; constructor
        solve_by_elim [store_weakening] using StlcRefTyping
        assumption
    | pred _ ih =>
      inversion hEval with
      | predConst =>
        exists δ; constructor
        apply extends_refl; constructor
        constructor
        assumption
      | pred hs =>
        have ⟨δ', hExt, hTy', hStoreTy'⟩ := ih hs rfl
        exists δ'; constructor
        assumption; constructor
        solve_by_elim [store_weakening] using StlcRefTyping
        assumption
    | mult h₁ h₂ ih₁ ih₂ =>
      inversion hEval with
      | multConst =>
        exists δ; constructor
        apply extends_refl; constructor
        constructor
        assumption
      | mult₁ hs =>
        have ⟨δ', hExt, hTy', hStoreTy'⟩ := ih₁ hs rfl
        exists δ'; constructor
        assumption; constructor
        solve_by_elim [store_weakening] using StlcRefTyping
        assumption
      | mult₂ _ hs =>
        have ⟨δ', hExt, hTy', hStoreTy'⟩ := ih₂ hs rfl
        exists δ'; constructor
        assumption; constructor
        solve_by_elim [store_weakening] using StlcRefTyping
        assumption
    | ite0 _ h₂ h₃ ih₁ _ _ =>
      inversion hEval with
      | if0Step hs =>
        have ⟨δ', hExt, hTy', hStoreTy'⟩ := ih₁ hs rfl
        exists δ'; constructor
        assumption; constructor
        constructor <;> solve_by_elim [store_weakening] using StlcRefTyping
        assumption
      | if0Zero =>
        exists δ; constructor
        apply extends_refl; constructor <;> assumption
      | if0Nonzero =>
        exists δ; constructor
        apply extends_refl; constructor <;> assumption
    | @ref_ _ _ τ₁ h ih =>
      inversion hEval with
      | refValue =>
        exists δ.concat τ₁; constructor
        · rw [List.concat_eq_append]; apply extends_app
        · constructor
          · have h : <{Ref τ₁}> = <{Ref ~((δ.concat τ₁)[ρ.length])}> := by
              simp_all [StoreWellTyped, MyGetElem.getElem]
            rw [h]
            constructor
            simp [StoreWellTyped] at hStoreTy ⊢; lia
          · apply store_well_typed_app <;> assumption
      | ref_ hs =>
        have ⟨δ', hExt, hTy', hStoreTy'⟩ := ih hs rfl
        exists δ'; constructor
        assumption; constructor
        solve_by_elim [store_weakening] using StlcRefTyping
        assumption
    | deref h ih =>
      inversion hEval with
      | derefLoc hl =>
        inversion h
        exists δ; constructor
        apply extends_refl; constructor
        -- `h₂`는 바로 `ρ[l]`의 타입이 `δ`가 주장하는
        -- 그 타입이라는 사실입니다
        have ⟨h₁, h₂⟩ := hStoreTy
        apply h₂ <;> assumption
        assumption
      | deref hs =>
        have ⟨δ', hExt, hTy', hStoreTy'⟩ := ih hs rfl
        exists δ'; constructor
        assumption; constructor
        solve_by_elim [store_weakening] using StlcRefTyping
        assumption
    | assign h₁ h₂ ih₁ ih₂ =>
      inversion hEval with
      | assign _ hl =>
        inversion h₁
        exists δ; constructor
        apply extends_refl; constructor
        constructor
        -- `assign_pres_store_typing`을 쓰려면 새 값의 타입이
        -- `δ[l]`과 일치해야 합니다
        apply assign_pres_store_typing <;> assumption
      | assign₁ hs =>
        have ⟨δ', hExt, hTy', hStoreTy'⟩ := ih₁ hs rfl
        exists δ'; constructor
        assumption; constructor
        solve_by_elim [store_weakening] using StlcRefTyping
        assumption
      | assign₂ _ hs =>
        have ⟨δ', hExt, hTy', hStoreTy'⟩ := ih₂ hs rfl
        exists δ'; constructor
        assumption; constructor
        solve_by_elim [store_weakening] using StlcRefTyping
        assumption
```

이 증명은 꽤 깁니다. 이번에도 자동화를 적절히 활용하면 훨씬 짧게 만들 수 있습니다.

```lean
theorem preservation_shorter {δ : StoreTy} {t t' : Tm} {τ : Ty}
  {ρ ρ' : Store}
  (hTy : <{ ∅ / δ ⊢ t ⦂ τ }>)
  (hStoreTy : δ ⊢ ρ)
  (hEval : t / ρ ⟶ t' / ρ') :
    ∃ δ', Extends δ' δ ∧ (<{ ∅ / δ' ⊢ t' ⦂ τ }>) ∧ (δ' ⊢ ρ') := by

      generalize heq : (∅ : Context) = Γ at hTy
      induction hTy generalizing t' with (
        subst_vars <;>
        -- `t`가 한 단계 진행하지 않는 목표를 처리합니다
        inversion hEval <;>
        -- 저장소 타이핑이 커지기는 하지만 흥미로울 것 없는 방식으로
        -- 커지는 합동 경우들을 처리합니다
        (try
          -- 이름 없는 `ih`를 우회하려고 위의 진행 증명에서와
          -- 같은 요령을 씁니다
          obtain ⟨δ', hExt, hTy', hStoreTy'⟩ :
              ∃ δ', Extends δ' δ ∧ _ ∧ (δ' ⊢ ρ') := by
            solve_by_elim
          exists δ'; constructor
          assumption; constructor
          constructor <;>
            solve_by_elim [store_weakening] using StlcRefTyping
          assumption) <;>
        -- 저장소가 커지지 않는 경우들을 처리합니다
        (try
          exists δ; constructor
          apply extends_refl; constructor
          solve_by_elim using StlcRefTyping
          assumption))
    | app h₁ h₂ ih₁ ih₂ =>
      inversion h₁
      exists δ; constructor
      apply extends_refl; constructor
      apply_rules [substitution_preserves_typing] using StlcRefTyping
      assumption
    | @ref_ _ _ τ₁ =>
      exists δ.concat τ₁; constructor
      · rw [List.concat_eq_append]; apply extends_app
      · constructor
        · have h : <{Ref τ₁}> = <{Ref ~((δ.concat τ₁)[ρ.length])}> := by
            simp_all [StoreWellTyped, MyGetElem.getElem]
          rw [h]
          constructor
          simp [StoreWellTyped] at hStoreTy ⊢; lia
        · apply store_well_typed_app <;> assumption
    | deref h =>
      inversion h
      exists δ; constructor
      apply extends_refl; constructor
      have ⟨_, h₂⟩ := hStoreTy; apply h₂; assumption
      assumption
    | assign h₁ =>
      inversion h₁
      exists δ; constructor
      apply extends_refl; constructor
      constructor
      apply assign_pres_store_typing <;> assumption
```

이 짧은 증명은 흥미로운 경우(`app`, `deref`, `assign`, `ref`)만 손으로 다루고, 기계적인 경우는 모두 자동으로 해결합니다.
],
  "연습문제 preservation_informal": body => exercise(stars: 3, name: "preservation_informal", manual: true, body),
  "manual_grade_for_preservation_informal": none,
  // 참조와 비종료
  "참조와 비종료 1": [
STLC에 관한 중요한 사실 하나는 STLC가 _정규화_ 성질을 가진다는 것입니다. 즉 타입이 올바른 모든 항은 유한한 단계 안에 값으로 축약될 수 있습니다.
],
  "참조와 비종료 2": [
#display(```
(λR : Ref (Unit → Unit).
    R := (λX:Unit. (!R) unit); (!R) unit)
(ref (λX:Unit. unit))
```)
],
  "y": [
```lean
namespace RefsAndNontermination

def loop_fun := <{ λX : Unit. (!R) unit }>

def loop :=
  <{ (λR : Ref (Unit → Unit). (( R := (λX : Unit. (!R) unit) );  ( (! R) unit ) ))
     (ref (λX : Unit. unit)) }>
```

이 항은 타입이 올바릅니다.

```lean
theorem loop_typeable : ∃ τ, <{ ∅ / [] ⊢ loop ⦂ τ }> := by
  apply Exists.intro
  apply_rules using StlcRefTyping
```
],
  "step_closure": ```lean
inductive StepClosure {X:Type} (R: Relation X) : X → X → Prop where
  | one {x y : X} (h₁ : R x y) : StepClosure R x y
  | step {x y z : X} (h₁ : R x y) (h₂ : StepClosure R y z) : StepClosure R x z

scoped notation:40
  t:71 " / " ρ:41 " ⟶+ " t':71 " / " ρ':41 =>
  StepClosure Step (t, ρ) (t', ρ')
```,
  "print_goal": [
```lean
syntax "reduce" " using " ident,+ : tactic

macro_rules
  | `(tactic| reduce using $xs,*) =>
    `(tactic|
      repeat
        (apply Multi.step
         · solve_by_elim (maxDepth := 15) (constructor := false) [Nat.le.refl, Nat.le.step] using $xs,*
         try apply Multi.refl))
```

다음으로 `reduce`를 사용하여, ∅ 저장소에서 시작하면 `loop`가 `!(loc 0) unit`으로 진행함을 보입니다.

```lean
theorem loop_steps_to_loop_fun :
  loop / [] ⟶*  <{ (! (loc 0)) unit }> / [<{ [R := loc 0] loop_fun }>] := by
    reduce using StlcRefEval
```
],
  "loop_fun_step_self": [
```lean
theorem loop_fun_step_self :
  <{ (! (loc 0)) unit }> / [<{ [R := loc 0] loop_fun }>] ⟶+
  <{ (! (loc 0)) unit }> / [<{ [R := loc 0] loop_fun }>] := by
    apply StepClosure.step; solve_by_elim using StlcRefEval
    apply StepClosure.one; solve_by_elim using StlcRefEval
```

#exercise(stars: 4, name: "factorial_ref")[
위의 아이디어를 사용하여 참조를 갖춘 STLC로 팩토리얼 함수를 구현하세요. (그것이 정말 팩토리얼처럼 동작한다는 것을 형식적으로 증명할 필요는 없습니다. 아래 예제를 완성해서, 인자 `4`에 적용했을 때 올바른 결과가 나오는지만 확인하세요.)

```lean
def factorial : Tm :=
  sorry

theorem factorial_type : <{ ∅ / [] ⊢ factorial ⦂ (Nat → Nat) }> := by
  sorry
```

정의가 올바르다면 아래 예제를 완성할 수 있을 것입니다. 증인을 제시하고 나면, 증명은 `reduce` 택틱을 써서 완전히 자동으로 이루어질 것입니다.

```lean
theorem factorial_4 : ∃ (ρ : Store), <{ factorial 4 }> / [] ⟶* .const 24 / ρ := by
  sorry
```
]

```lean
end RefsAndNontermination
```

== 참조와 서브타이핑 <plf-References--7>

객체 지향 언어에서 흔히 볼 수 있는, #link(<plf-Sub>)[서브타이핑]을 갖춘 타입 시스템에는 참조가 어떻게 들어맞을까요?

=== 서브타이핑 돌아보기 <plf-References--7-1>

지금까지 타입 `τ`의 문법은 `Nat`, `Unit`, 화살표 타입, 참조 타입으로 이루어져 있었음을 떠올려 봅시다. 여기에 기본 타입을 하나 더 추가해 문법을 확장합니다. 바로 서브타입 관계의 최대 원소인 `⊤`입니다.

```bnf
τ ::= "..." ("나머지 형태는 그대로")
    | "⊤" ;
```

(#link(<plf-Sub>)[서브타이핑] 장에서 본) 포섭 규칙을 떠올려 봅시다. 이 규칙 덕분에 항을 그 항에 대해 유도된 타입의 슈퍼타입으로도 쓸 수 있습니다.

#display(centered: true, ```
Γ ⊢ t₁ ⦂ τ₁
 τ₁ <: τ₂
-----------  (sub)
Γ ⊢ t₁ ⦂ τ₂
```)

이 타입 `τ`들에 대한 서브타이핑 규칙도 떠올려 봅시다. 반사성과 추이성, `⊤`에 대한 규칙, 그리고 화살표 타입에 대한 규칙이 있는데, 화살표 타입 규칙은 인자 타입에 대해서는 반변이고 결과 타입에 대해서는 공변입니다.

#display(centered: true, ```
      σ <: υ
      υ <: τ
      ------        (trans)
      σ <: τ

      ------        (refl)
      τ <: τ

      ------        (⊤)
      σ <: ⊤

     τ₁ <: σ₁
     σ₂ <: τ₂
------------------  (arrow)
σ₁ → σ₂ <: τ₁ → τ₂
```)

=== 참조 타입의 서브타이핑 <plf-References--7-2>

`Ref τ`에 대한 서브타이핑 규칙은 무엇이어야 할까요? 그럴듯한 추측은 `Ref`를 공변으로 다루는 것입니다.

#display(centered: true, ```
    τ <: τ'
---------------  (ref_co_wrong)
Ref τ <: Ref τ'
```)

즉 두 참조 타입의 내용물 타입이 서브타입 관계에 있으면 참조 타입끼리도 서브타입 관계에 있다는 것입니다. 직관적으로 보이기는 하지만, 이 규칙은 건전하지 않습니다. 그 까닭을 알아보기 위해 `Ref ⊤ → ⊤ → Unit` 타입을 가지는 다음 함수를 생각해 봅시다.

#display(```
λx:Ref ⊤. λy:⊤. x := y
```)

이제 이 함수를 사용하는 프로그램을 생각해 봅시다.

#display(```
let f:Ref ⊤ → ⊤ → Unit = λx:Ref ⊤. λy:⊤. x := y in
let x:Ref (Unit → Unit) = ref (λx:Unit. x) in
f x 1
```)

이 프로그램은 타입 검사를 통과합니다. 항 `ref (λx:Unit. x)`는 `Ref (Unit → Unit)` 타입을 가지고, 규칙 `ref_co_wrong`에 따라 이를 `Ref ⊤`의 서브타입으로 다룰 수 있으므로, 호출 `f x`는 타입이 올바릅니다. 이 프로그램은 (유닛 값을 내며) 안전하게 평가되기는 하지만 어딘가 수상합니다. 참조를 함수로 초기화해 놓고는 거기에 숫자를 대입했기 때문입니다. 이것이 잘못될 수 있을까요? 그렇습니다. 프로그램을 다음과 같이 확장해 보면 알 수 있습니다.

#display(```
let f:Ref ⊤ → ⊤ → Unit = λx:Ref ⊤. λy:⊤. x := y in
let x:Ref (Unit → Unit) = ref (λx:Unit. x) in
f x 1;
!x ()
```)

이 프로그램도 타입 검사를 통과합니다. 변수 `x`는 `Ref (Unit → Unit)` 타입을 가지므로 `!x`는 `Unit`을 받는 함수이고, 따라서 `!x ()`는 타입 검사를 통과하며 프로그램 전체는 `Unit` 타입을 가집니다. 하지만 이 프로그램은 평가 도중에 막혀 버립니다. 바로 윗줄의 대입 때문에 `x`가 가리키는 위치에 든 값이 함수가 아니라 숫자 `1`이기 때문입니다!

무슨 일이 일어난 걸까요?

이렇게 생각해 보면 좋습니다. 규칙 `(ref_co_wrong)`은 위치를 _읽는_ 문맥에서만 건전합니다. `Ref ⊤`를 기대하는 문맥에서 `Ref Nat` 타입의 위치를 역참조하는 것은 안전합니다. 그 저장 공간을 역참조하면 `Nat`이 나오고, 이것은 (서브타이핑에 의해) `⊤`가 필요한 곳 어디에서나 쓸 수 있기 때문입니다. 우리 예제에서 일어난 일은 이 규칙을 위치에 _쓰는_ 문맥에서 적용했다는 것입니다. 대입은 타이핑 유도의 다른 곳에서 같은 위치의 타입에 대해 세운 가정을 깨뜨릴 수 있습니다. 유도의 한 지점(`f x 1` 호출)에서는 그 위치의 타입을 `Ref Nat <: Ref ⊤`로 다루지만, 다른 지점에서는 `Ref (Nat → Nat) <: Ref ⊤`로 다룹니다. 문제는 `f`가 자기 가정에 따라 행동하여 그 위치에 내용물을 써 넣고, 그 때문에 프로그램의 다른 지점에서 세운 가정이 깨진다는 것입니다.

해결책은 참조에 대한 서브타이핑 규칙을 _무공변(invariant)_으로 바꾸는 것입니다.

#display(centered: true, ```
    τ₁ = τ₂
----------------  (ref)
Ref τ₁ <: Ref τ₂
```)

=== 읽기 전용 참조 <plf-References--7-3>

무공변 규칙은 문제가 되는 우리 프로그램을 막아 주지만, `Ref Nat`이 `Ref ⊤`의 서브타입이 아니기 때문에 `(λx:Ref ⊤. !x) (ref 1)` 같은 안전한 프로그램까지 막아 버립니다. _읽기 전용_ 참조를 위한 타입을 하나 더 도입하면 잃어버린 표현력을 어느 정도 되찾을 수 있습니다. 이 타입을 `RefRO τ`로 적습니다.

이상한 해결책처럼 보일 수도 있습니다. 참조의 요점이 바로 값을 바꾸는 데 있는데, 쓸 수 없는 참조가 왜 필요할까요? 그 이유는 참조를 읽기만 하는 코드에 대해서는 서브타이핑(공변) 다형성을 얻으면서도, 다른 문맥에서는 여전히 참조에 쓸 수 있게 하기 위해서입니다. C에서 함수 매개변수에 `const T*` 타입을 주거나 Rust에서 `&T` 타입을 주는 것도 같은 생각입니다. 피호출자 쪽에서는 데이터를 읽는 것만 허용되지만, 호출자는 (호출이 반환되면) 그 객체에 대한 모든 권한을 그대로 유지합니다.

읽기 전용 참조를 지원하려면 시스템을 세 군데 바꾸어야 합니다.

첫째, `!t`에 대한 타이핑 규칙을 바꾸어 `t`가 `Ref τ` 대신 `RefRO τ` 타입을 가지도록 요구합니다. 다른 참조 타이핑 규칙은 그대로입니다.

#display(centered: true, ```
Γ ⊢ t₁ ⦂ RefRO τ₁
-----------------  (derefRO)
Γ ⊢ !t₁ ⦂ τ₁
```)

둘째, 모든 참조는 읽기 전용 참조이기도 하다는 서브타이핑 규칙을 추가합니다.

#display(centered: true, ```
----------------  (refRO_of_ref)
Ref τ <: RefRO τ
```)

셋째, 읽기 전용 참조는 읽히기만 하므로, `RefRO`를 공변으로 만드는 서브타이핑 규칙을 추가합니다.

#display(centered: true, ```
      τ₁ <: τ₂
--------------------  (refRO)
RefRO τ₁ <: RefRO τ₂
```)

이제 앞의 안전한 프로그램이 타입 검사를 통과합니다. `Ref ⊤` 대신 `RefRO ⊤`를 통해 읽으면 됩니다.

#display(```
-- (λx:Ref ⊤. !x) (ref 1) 타입이 잘못됨
(λx:RefRO ⊤. !x) (ref 1) -- 문제없음!
```)

인자 `ref 1`은 `Ref Nat` 타입을 가집니다. 규칙 `refRO_of_ref`에 의해 `Ref Nat <: RefRO Nat`이고, 규칙 `refRO`와 추이성에 의해 `RefRO Nat <: RefRO ⊤`이므로, 이 적용은 포섭에 의해 타입 검사를 통과합니다. 그러면 본문 `!x`는 새 규칙 `derefRO`에 의해 타입 검사를 통과합니다.

위에서 설명한 관용구를 좀 더 현실적인 예로 보여 드리겠습니다. #link(<plf-Sub>)[서브타이핑] 장의 `Person`/`Student` 레코드를 다시 사용하며, 여기서 `Student <: Person`입니다.

#display(```
let bob: Ref Student = ... in
let age: RefRO Person → Nat = λp:RefRO Person. (!p).age in
let x:Nat = age bob in
bob.gpa := 2
```)

적용 `age bob`이 타입 검사를 통과하는 것은, 이 적용이 요구하는 `bob : RefRO Person`을 포섭으로 증명할 수 있기 때문입니다. 서브타이핑 규칙 `refRO_of_ref`에 의해 `Ref Student <: RefRO Student`이고, `Student <: Person`이므로 규칙 `refRO`에 의해 `RefRO Student <: RefRO Person`입니다. 추이성에 의해 `Ref Student <: RefRO Person`입니다. 결정적으로, 이 적용은 호출 뒤의 `bob`의 타이핑에 영향을 주지 않습니다. 여전히 `Ref Student` 타입을 가지므로 `bob`을 통해 `gpa`에 대입할 수 있습니다. 만약 그 타입이 `Ref Student`가 아니라 `RefRO Person`이었다면 이렇게 할 수 없었을 것입니다.

#exercise(stars: 2, name: "refro_soundness_informal", optional: true, manual: true)[
`RefRO`를 추가한 확장이 왜 건전한지 비형식적으로 논증하세요. `Progress`에 필요하고 `Preservation`이 보존해야 하는, 저장소 타이핑에 대한 불변식은 무엇일까요?
]

#exercise(stars: 3, name: "refwo_design", optional: true, manual: true)[
이와 쌍대인 _쓰기 전용_ 참조 타입 `RefWO τ`를 추가했다고 해 봅시다. 이 타입은 대입은 허용하지만 역참조는 허용하지 않습니다.

1. `RefWO` 자체에 대한 서브타이핑 규칙은 무엇이어야 할까요?
2. `Ref`와 `RefWO`를 잇는 서브타이핑 규칙은 무엇이어야 하며, 대입에 대한 타이핑 규칙은 어떻게 바뀌어야 할까요?
3. 이 새 규칙들을 사용하면 타입 검사를 통과하지만 이 규칙들이 없으면 통과하지 못하는 예제 프로그램을 제시하세요.
4. 이 새 규칙들이 왜 건전한지 비형식적으로 논증하세요.
]

=== 간략한 역사 <plf-References--7-4>

가변 위치의 서브타이핑이라는 문제에는 흥미로운 역사가 있습니다. 객체 지향 프로그래밍 언어 Eiffel의 초기 버전은 참조에 대해 잘못된 공변 서브타이핑 규칙을 가지고 있었습니다(다른 서브타이핑 오류들도 있었습니다. #citation[Cook (1989)][William R. Cook (1989). “A Proposal for Making Eiffel Type-safe”. _The Computer Journal._ *32*(4), pp. 305–311.] 참고).

Java 프로그래밍 언어는 참조 타입의 배열에 대해 이 건전하지 않은 규칙을 적용합니다.

#display(centered: true, ```
      τ₁ <: τ₂
--------------------  (array)
Array τ₁ <: Array τ₂
```)

Java는 동적 검사를 넣어서 이 건전하지 않은 점을 해결합니다. 배열 내용물의 선언된 타입을 배열의 실행 시간 표현에 포함시키고, 실행 중에 배열에 대입하려는 값이 이 타입의 서브타입이 아니면 (위의 문제 있는 예제라면 바로 그런 경우일 것입니다) 그 대입을 거부하고 예외를 던집니다. 이 방식은 타입 시스템을 더 단순하게 만들지만, 그 대가로 실행 시간 오버헤드가 생기고 실패를 처리해야 하는 부담이 따릅니다.
],
  // 추가 연습문제
  "추가 연습문제 1": [
#exercise(stars: 5, name: "garbage_collector", optional: true)[
도전 문제: 우리의 형식화를 수정하여 가비지 컬렉션에 대한 설명을 포함시키고, 그것이 만족하는 좋은 성질 가운데 증명할 만하다고 생각되는 것은 무엇이든 증명하세요.
]

```lean
end STLCRef
```
],
)

#references(..side(ids, parts, tokens: tokens))

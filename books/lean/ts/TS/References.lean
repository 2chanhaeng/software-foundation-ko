import SFLMeta

import TS.Stlc
import TS.Smallstep
import LF.CustomTactics

open Verso.Genre Manual
open SFLMeta

#doc (Manual) "References: 가변 참조의 타이핑" =>
%%%
tag := "References"
htmlSplit := .never
file := some "References"
%%%

::::instructors
The proof of preservation for this system is actually
very interesting.  It is given as an exercise, but if there's
enough class time it would be well worth devoting a lecture to
it!
::::

::::dev PotentialImprovement
The text in this chapter — especially the terse version —
does not do a great job, early on, of connecting the concepts to
things that students will already know about. This makes the later
parts unnecessarily puzzling.  (Also, the terse slides have way too
much text and not NEARLY enough examples, quizzes, etc.)
Sampsa:
The exercise `factorial_ref` is tricky,
because the definition of `tseq` is unhygienic
with respect to the variable `x`.
Thus, the following does not work unless the variable `x` is renamed.

```
fact = λx : Nat , (λr : Ref (Nat → Nat) ,
  r := λx : Nat , if x == 0 then 1 else x * !r (pred x);
  !r x) (ref (λx : Nat , 0))
```

For the TERSE version, there are a bunch of slides in the
two 2006 Chapter 13 lectures that would be great to include
here.

The UPenn 2011 final exam has some good simple questions that
should be repeated here (question 5).

More of the exercises should be marked recommended.
::::

::::full
지금까지 우리는 다양한 _순수_ 언어 기능을 살펴보았습니다. 함수 추상화, 숫자와 불리언 같은 기본 타입, 레코드와 배리언트 같은 구조화된 타입 등이 그것입니다. 이런 기능은 대부분의 프로그래밍 언어에서 뼈대를 이룹니다. Haskell 같은 순수 함수형 언어와 ML 같은 "대체로 함수형인" 언어는 물론이고, C 같은 명령형 언어와 Java, C#, Scala 같은 객체 지향 언어도 마찬가지입니다.

실용적인 언어는 대부분 지금까지 사용해 온 단순한 의미론적 틀로는 기술할 수 없는 여러 _비순수_ 기능도 갖추고 있습니다. 특히 이런 언어에서 계산은 결과를 내놓는 것 외에도 가변 변수(참조 셀, 배열, 가변 레코드 필드 등)에 대입하거나, 파일·화면·네트워크 연결로 입출력을 하거나, 예외·점프·계속(continuation)을 통해 비지역적으로 제어를 옮기거나, 프로세스 간 동기화와 통신에 관여하는 등의 일을 할 수 있습니다. 프로그래밍 언어 문헌에서는 계산의 이런 "부수 효과"를 통틀어 _계산 효과(computational effect)_라고 부릅니다.

이 장에서는 계산 효과의 한 종류인 가변 참조를 지금까지 공부한 계산법에 어떻게 추가할 수 있는지 살펴봅니다. 핵심이 되는 확장은 _저장소_(또는 _힙_)와 저장소 위치에 이름을 붙이는 _포인터_를 명시적으로 다루는 것입니다. 이 확장은 정의하기가 꽤 간단하며, 가장 흥미로운 부분은 타입 보존 정리의 진술을 다듬어야 한다는 점입니다.
::::

::::terse
Most real languages include _impure_ features
("computational effects")...
- mutable pointer structures
- non-local control constructs (exceptions, continuations, etc.)
- inter-process synchronization and communication
- etc.

Goal for this chapter: Formalize pointers.
::::

# 정의

::::full
거의 모든 프로그래밍 언어는 앞서 할당된 저장 공간의 내용을 바꾸는 대입 연산을 어떤 형태로든 제공합니다. (Lean은 보기 드문 예외입니다!)

어떤 언어에서는, 특히 ML과 그 친척 언어들에서는, 이름을 바인딩하는 메커니즘과 대입하는 메커니즘이 분리되어 있습니다. _값_이 숫자 `5`인 변수 `x`를 가질 수도 있고, 현재 내용이 `5`인 가변 셀에 대한 _참조_(또는 _포인터_)를 값으로 갖는 변수 `y`를 가질 수도 있습니다. 이 둘은 서로 다른 것이며, 그 차이는 프로그래머에게도 보입니다. `x`는 다른 숫자에 더할 수 있지만 거기에 대입할 수는 없습니다. `y`를 사용하면 그것이 가리키는 셀에 새 값을 대입할 수 있지만(`y:=84`라고 쓰면 됩니다), `y`를 `+` 같은 연산의 인자로 직접 쓸 수는 없습니다. 대신 `!y`라고 써서 명시적으로 _역참조_하여 현재 내용을 얻어야 합니다.

그 밖의 대부분의 언어에서는, 특히 Java를 포함한 C 계열의 모든 언어에서는, _모든_ 변수 이름이 가변 셀을 가리키며, 변수를 역참조하여 현재 내용을 얻는 연산은 암묵적으로 일어납니다.

형식적으로 연구하려면 이 메커니즘들을 분리해 두는 편이 유용합니다. 이 장의 전개는 ML의 모델을 충실히 따릅니다. 여기서 배운 교훈을 C 같은 언어에 적용하는 것은 간단한 일입니다. 몇 가지 구분을 없애고, 역참조 같은 일부 연산을 명시적이 아닌 암묵적인 것으로 바꾸기만 하면 됩니다.
::::

::::terse
In most real-world programming languages, the mechanisms of
_name binding_ and _storage allocation_ are (intentionally)
confused: every name refers to a mutable piece of storage.

Conceptually, it's cleaner to separate the two:
    - use the mechanisms we already have for name binding
      (abstraction, let);
    - introduce new operations for allocating, changing,
      and looking up the contents of references (pointers).
::::

## 구문

::::full
이 장에서는 자연수를 갖춘 단순 타입 람다 계산법에 가변 참조를 추가하는 방법을 공부합니다.
::::

```lean
namespace STLCRef

open scoped MyGetElem
```

참조에 대한 기본 연산은 _할당_, _역참조_, _대입_입니다.

- 참조를 할당하려면 `ref` 연산자를 쓰고, 새 셀의 초기값을 제공합니다.

  예를 들어 `ref 5`는 값 `5`를 담은 새 셀을 만들고, 그 셀에 대한 참조로 축약됩니다.

- 이 셀의 현재 값을 읽으려면 역참조 연산자 `!`를 씁니다.

  예를 들어 `!(ref 5)`는 `5`로 축약됩니다.

- 셀에 저장된 값을 바꾸려면 대입 연산자를 씁니다.

  `r`이 참조라면 `r := 7`은 `r`이 참조하는 셀에 값 `7`을 저장합니다.

## 타입

::::full
자연수 위의 단순 타입 람다 계산법에서 시작합니다. 기본 자연수 타입과 화살표 타입 외에, 참조를 다루기 위해 타입 두 개를 더 추가합니다. 먼저 대입 연산의 결과 타입으로 쓸 _유닛 타입_이 필요합니다. 그다음 _참조 타입_을 추가합니다.
::::

`τ`가 타입이면 `Ref τ`는 타입 `τ`의 값을 담는 셀에 대한 참조의 타입입니다.

```bnf
τ ::= Nat
    | Unit
    | τ "→" τ
    | "Ref" τ ;
```

```lean
inductive Ty : Type :=
  | nat : Ty
  | unit : Ty
  | arrow : Ty → Ty → Ty
  | ref : Ty → Ty
```

## 항

일반적인 변수, 추상화, 적용, 자연수 관련 항, 그리고 `unit` 외에, 가변 참조를 다루려면 네 가지 종류의 항이 더 필요합니다.

```bnf
t ::= "ref" t    ("참조")
    | "!"t       ("역참조")
    | t ":=" t   ("대입")
    | l          ("위치");
```

```lean
inductive Tm  : Type :=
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

::::details "표기법"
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
        let δ ← elabTermEnsuringType δ (mkApp (mkConst ``List [levelZero]) (mkConst ``Ty))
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
::::

:::ignore
```lean -show
/-- info: <{ unit }> : Tm -/
#guard_msgs in
#check <{ unit }>

/-- info: <{ Nat }> : Ty -/
#guard_msgs in
#check (Ty.nat : Ty)

/-- info: <{ Ref Nat }> : Ty -/
#guard_msgs in
#check (Ty.ref Ty.nat : Ty)

/-- info: <{ Unit }> : Ty -/
#guard_msgs in
#check (Ty.unit : Ty)

/-- info: <{ unit }> : Tm -/
#guard_msgs in
#check (Tm.unit : Tm)

/-- info: <{ 0 }> : Tm -/
#guard_msgs in
#check (Tm.const 0 : Tm)

example (x : Tm) : (<{ x }> : Tm) = x := by rfl

/-- info: <{ λ X : Nat . X }> : Tm -/
#guard_msgs in
#check <{ λ X : Nat. X }>

/-- info: <{ if0 X then X else X }> : Tm -/
#guard_msgs in
#check <{ if0 X then X else X }>

/-- info: <{ if0 Y X then X else X }> : Tm -/
#guard_msgs in
#check <{ if0 Y X then X else X }>

/-- info: <{ if0 Y X then X else X }> : Tm -/
#guard_msgs in
#check <{ if0 (Y X) then X else X }>

/-- info: <{ X * Y * Z }> : Tm -/
#guard_msgs in
#check <{ X * Y * Z }>

/-- info: <{ succ (pred X) }> : Tm -/
#guard_msgs in
#check <{ succ (pred X) }>

/-- info: <{ succ X Y }> : Tm -/
#guard_msgs in
#check <{ succ X Y }>

/-- info: <{ ref (λ X : Unit . X) }> : Tm -/
#guard_msgs in
#check <{ ref (λ X : Unit . X) }>

/-- info: <{ !X }> : Tm -/
#guard_msgs in
#check <{ !X }>

/-- info: <{ loc 3 }> : Tm -/
#guard_msgs in
#check <{ loc 3 }>
```
:::

::::full
직관적으로 설명하면 다음과 같습니다.
- `ref t`(형식적으로는 `ref t`)는 값 `τ`를 담은 새 참조 셀을 할당하고, 새로 할당된 셀의 위치로 축약됩니다.

- `!t`(형식적으로는 `deref t`)는 `τ`가 참조하는 셀의 내용으로 축약됩니다.

- `t₁ := t₂`(형식적으로는 `assign t₁ t₂`)는 `t₁`이 참조하는 셀에 `t₂`를 대입합니다.

- `l`(형식적으로는 `loc l`)은 위치 `l`에 있는 셀에 대한 참조입니다. 위치에 대해서는 나중에 논의합니다.
::::

::::full
비형식적인 예제에서는 {ref "MoreStlc"}[MoreStlc] 장에서 만든 STLC 확장들도 자유롭게 사용하겠습니다. 하지만 증명을 작게 유지하기 위해 여기서 그것들을 다시 형식화하지는 않겠습니다. (그렇게 하기는 쉬울 것입니다. 그 기능들과 참조 사이에는 그다지 흥미로운 상호작용이 없기 때문입니다.)
::::

## 타이핑 (미리 보기)

비형식적으로 보면, 할당·역참조·대입에 대한 타이핑 규칙은 대략 다음과 같습니다.

```display +centered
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
```

위치에 대한 규칙에는 장치가 조금 더 필요하며, 이 때문에 다른 규칙들도 몇 가지 바꾸게 됩니다. 이 문제는 나중에 다시 다루겠습니다.

## 값과 치환

추상화, 숫자, 유닛 값 외에 새로운 종류의 값이 하나 있습니다. 바로 위치입니다.

위치는 구체적인 포인터 값입니다. 메모리 주소 같은 것이라고 생각하면 됩니다. 프로그래머가 위치를 직접 써서는 안 되며, 위치는 참조를 사용하는 프로그램의 중간 상태를 추적하는 데 쓰입니다. 특히 `ref` 식의 결과가 위치입니다.

```lean
inductive Tm.IsValue : Tm → Prop :=
  | abs : forall x τ₂ t₁,
      IsValue <{λx : τ₂. t₁}>
  | nat : forall (n : Nat),
      IsValue (.const n)
  | unit :
      IsValue <{ unit }>
  | loc_ : forall (l : Nat),
      IsValue (.loc l)

attribute [StlcRefEval] Tm.IsValue.abs Tm.IsValue.nat Tm.IsValue.unit Tm.IsValue.loc_
```

이 생성자의 이름이 `loc`이 아니라 `loc_`인 것은 `loc`이 참조를 위한 `<{ ... }>` 표기법이 도입한 키워드이기 때문입니다. 끝에 붙은 밑줄 덕분에 `induction`/`cases`에서 이 경우에 이름을 붙일 때 충돌이 일어나지 않습니다. 뒤에 나오는 `ref_`도 마찬가지입니다.

새 항 구문을 다루도록 치환을 확장하는 일은 간단합니다. 포인터에 치환을 해도 포인터는 바뀌지 않습니다.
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

:::details "표기법 구현"
```lean
open Lean PrettyPrinter in
@[app_unexpander subst]
def unexpandSubst : Unexpander := StlcCommon.Delab.unexpandSubst
```
:::

# 실용적인 측면

## 부수 효과와 순차 실행

::::full
대입 식의 결과를 자명한 값 `unit`으로 정했기 때문에 _순차 실행_을 위한 편리한 약식 표기를 쓸 수 있습니다. 예를 들어

```
R:=succ(!R); !R
```

라고 쓰면 다음 식의 약식 표기가 됩니다.

```
(λX:Unit. !R) (R:=succ(!R))
```

이렇게 하면 두 식을 차례로 축약하고 두 번째 식의 값을 반환하는 효과가 납니다. 첫 번째 식의 타입을 `Unit`으로 제한하면, 첫 번째 값이 정말로 자명하다고 보장될 때만 그 값을 버릴 수 있으므로 타입 검사기가 어리석은 실수를 일부 잡아낼 수 있습니다.

두 번째 식도 대입이라면 순차 전체의 타입이 `Unit`이 되므로, 이를 다른 `;`의 왼쪽에 놓아도 타당하다는 점에 유의하세요. 이렇게 하면 더 긴 대입의 순차를 만들 수 있습니다.

```
R:=succ(!R); R:=succ(!R); R:=succ(!R); R:=succ(!R); !R
```
::::

::::terse
We can write (for example)

```
R := succ (!R); !R
```

as an abbreviation for

```
(λX:Unit. !R) (r := succ(!R)).
```
::::

::::full
형식적으로는 순차 실행을 추상화와 적용으로 펼쳐지는 _유도 형식(derived form)_ `tseq`로 도입합니다.
::::

```recall
abbrev Tm.tseq (t₁ t₂ : Tm) : Tm :=
  Tm.app (.abs "X" .unit t₂) t₁
```

::::full
또한 세미콜론을 쓰는 순차 실행 전용 표기법도 마련해 둡니다.
::::

```lean
/-- info: <{ R := succ (!R) ; !R }> : Tm -/
#guard_msgs in
#check Tm.tseq <{R := succ (!R)}> <{!R}>
```

## 참조와 별칭

어떤 변수 `r`에 바인딩된 _참조_와, 이 참조가 가리키는 저장소 안의 _셀_의 차이를 염두에 두는 것이 중요합니다.

`r`의 사본을 만들면, 예를 들어 그 값을 다른 변수 `s`에 바인딩하면, 복사되는 것은 참조뿐이고 셀의 내용 자체는 복사되지 않습니다.

예를 들어 다음 식을 축약하고 나면

```display
let R = ref 4 in
let S = R in
S := 82;
(!R)+1
```

`R`이 참조하는 셀에는 값 `82`가 들어 있고, 식 전체의 결과는 `83`이 됩니다. 이때 참조 `R`과 `S`를 같은 셀에 대한 _별칭(alias)_이라고 합니다.

별칭이 생길 수 있다는 사실 때문에 참조를 쓰는 프로그램은 추론하기가 꽤 까다로워질 수 있습니다. 예를 들어 다음 식은

```display
R := 4; R := !S
```

`R`에 `4`를 대입한 다음 곧바로 그것을 `S`의 현재 값으로 덮어씁니다. 이는 다음과 같은 대입 한 번과 정확히 같은 효과를 냅니다.

```display
R := !S
```
단, 이 일을 `R`과 `S`가 같은 셀의 별칭인 문맥에서 하게 되는 경우는 _예외_입니다!

```display
let R = ref 0 in
let S = R in
R := 4; R := !S
```

## 공유 상태

물론 별칭은 참조를 유용하게 만드는 큰 이유이기도 합니다. 특히 별칭을 이용하면 프로그램의 서로 다른 부분 사이에 "암묵적인 통신 채널", 즉 공유 상태를 마련할 수 있습니다. 예를 들어 참조 셀 하나와 그 내용을 조작하는 함수 두 개를 다음과 같이 정의한다고 해 봅시다.

```display
let C = ref 0 in
let Incc = λ_:Unit. (C := succ (!C); !C) in
let Decc = λ_:Unit. (C := pred (!C); !C) in
  ...
```

::::full
`Incc`와 `Decc`의 정의에 있는 추상화들은 인자 타입이 `Unit`이므로, 그 인자가 함수 본문에 아무런 유용한 정보도 제공하지 않는다는 점에 유의하세요(속박 변수의 이름으로 와일드카드 `_`를 쓴 것도 이 점을 상기시키기 위해서입니다). 이 추상화들의 목적은 오히려 함수 본문의 실행을 "늦추는" 데 있습니다. 함수 추상화는 값이므로, 두 `let`은 실제로 `C`를 증가시키거나 감소시키는 것이 아니라 이 함수들을 이름 `Incc`와 `Decc`에 바인딩하기만 하고 실행을 마칩니다. 나중에 이 함수 중 하나를 호출할 때마다 그 본문이 한 번 실행되어 `C`에 적절한 변경을 가합니다. 이런 함수를 흔히 _썽크(thunk)_라고 부릅니다.

이 선언들이 있는 문맥에서 `Incc`를 호출하면 `C`가 바뀌고, 그 변화는 `Decc`를 호출하여 관측할 수 있습니다. 예를 들어 `...` 자리에 `(Incc unit; Incc unit; Decc unit)`을 넣으면 프로그램 전체의 결과는 `1`이 됩니다.
::::

::::terse
The `Unit`-abstractions ("thunks") are used here to prevent
reduction until later.
::::

## 객체

한 걸음 더 나아가, `C`, `Incc`, `Decc`를 만들고 `Incc`와 `Decc`를 레코드 하나로 묶어 그 레코드를 반환하는 _함수_를 작성할 수도 있습니다.
```
Newcounter =
  λ_:Unit.
      let C = ref 0 in
      let Incc = λ_:Unit. (C := succ (!C); !C) in
      let Decc = λ_:Unit. (C := pred (!C); !C) in
      {i=Incc, d=Decc}
```

이제 `Newcounter`를 호출할 때마다, 같은 저장 셀 `C`에 대한 접근을 공유하는 함수들의 새 레코드를 얻습니다. `Newcounter`를 호출한 쪽에서는 이 저장 셀에 직접 접근할 수 없지만, 두 함수를 호출하여 간접적으로 영향을 줄 수는 있습니다. 다시 말해 우리는 단순한 형태의 _객체_를 만든 것입니다.
```
let C₁ = newcounter unit in
let C₂ = newcounter unit in
// 이제 서로 다른 저장 셀 두 개를 할당했습니다!
let R₁ = C₁.i unit in
let R₂ = C₂.i unit in
R₂  // 2가 아니라 1이 나옵니다!
```

:::::full
::::exercise (rating := 1) (name := "store_draw") (manual := true)
처음 두 `let`이 끝나고 세 번째가 막 시작하려는 실행 시점에서 저장소의 내용을 (종이에) 그려 보세요.
::::

:::grade
`GRADE_MANUAL 1: store_draw`
:::
:::::

## 복합 타입에 대한 참조

참조 셀에 숫자만 담을 필요는 없습니다. 위에서 정의한 기본 연산을 쓰면 함수를 포함해 어떤 타입의 값에 대한 참조든 만들 수 있습니다. 예를 들어 함수에 대한 참조를 사용하여 숫자 배열을 (비효율적으로) 다음과 같이 구현할 수 있습니다.

타입 `Ref (Nat→Nat)`을 `NatArray`라고 적겠습니다.

::::full
{ref "MoreStlc"}[MoreStlc] 장의 `Equal` 함수를 떠올려 봅시다.
```display
Equal =
  fix
    (λEq:Nat→Nat→Bool.
        λM:Nat. λN:Nat.
          if M=0 then iszero n
          else if N=0 then false
          else Eq (pred m) (pred n))
```
::::

새 배열을 만들려면 참조 셀을 하나 할당하고, 어떤 인덱스가 주어지든 항상 `0`을 반환하는 함수로 그 셀을 채웁니다.

```display
Newarray = λ_:Unit. ref (λN:Nat.0)
```

배열의 원소를 조회하려면 원하는 인덱스에 그 함수를 적용합니다.
```display
Lookup = λA:NatArray. λN:Nat. (!A) N
```

이 인코딩에서 흥미로운 부분은 `Update` 함수입니다. 이 함수는 배열과 인덱스, 그리고 그 인덱스에 저장할 새 값을 받습니다. 그리고 새 함수를 만들어 (참조에 저장함으로써) 일을 합니다. 이 새 함수는 바로 그 인덱스의 값을 요청받으면 `Update`에 주어진 새 값을 반환하고, 다른 모든 인덱스에 대해서는 앞서 참조에 저장되어 있던 함수에 조회를 넘깁니다.
```
Update = λA:NatArray. λM:Nat. λV:Nat.
  let Oldf = !A in
  A := (λN:Nat. if Equal M N then V else Oldf N);
```

다른 참조를 담은 값에 대한 참조도 아주 유용할 수 있습니다. 이를 이용하면 가변 리스트나 트리 같은 자료 구조를 정의할 수 있습니다.

:::::full
::::exercise (rating := 2) (name := "compact_update") (manual := true)

`Update`를 다음과 같이 더 간결하게 정의한다면
```display
Update = λA:NatArray. λM:Nat. λV:Nat.
    A := (λN:Nat. if Equal M N then V else (!A) N);
```
똑같이 동작할까요?

:::solution
No: calls to `Lookup` with any index other than the one given to
`Update` will now diverge.  The point is that we need to make sure
we look up the value stored in `A` _before_ we overwrite it with
the new function.  Otherwise, when we get around to doing the
lookup, we will find the new function, not the original one.
:::

:::grade
`GRADE_MANUAL 2: compact_update`
:::
::::
:::::

## 널 참조

::::full
우리의 참조와 C 스타일의 가변 변수 사이에는 마지막으로 중요한 차이가 하나 더 있습니다. C 같은 언어에서는 힙을 가리키는 포인터를 담은 변수가 때때로 `NULL` 값을 가질 수 있습니다. 이런 "널 포인터"를 역참조하는 것은 오류이며, 그 결과 깔끔한 예외가 발생하거나(Java와 C#) 임의적이고 어쩌면 안전하지 않은 동작이 일어납니다(C, 그리고 C++ 같은 친척 언어). 널 포인터는 C 같은 언어에서 상당한 골칫거리입니다. 어떤 포인터든 널일 수 있다는 사실은 곧 프로그램 안의 어떤 역참조 연산이든 실패할 가능성이 있다는 뜻이기 때문입니다.

ML 같은 언어에서도 손에 쥔 포인터가 유효할 수도 있고 아닐 수도 있는 상황이 이따금 생깁니다. 다행히 이런 상황을 표현하기 위해 참조의 기본 메커니즘을 확장할 필요는 없습니다. {ref "MoreStlc"}[MoreStlc] 장에서 도입한 합 타입이 이미 필요한 것을 제공하기 때문입니다.

먼저 합을 사용하여 _Logical Foundations_의 Lists 장에서 도입한 `option` 타입과 비슷한 것을 만들 수 있습니다. `Option τ`를 `Unit + τ`의 약식 표기로 정의합니다.

그러면 "`τ`에 대한 널이 될 수 있는 참조"는 그저 타입 `Option (Ref τ)`의 원소입니다.
::::

::::terse
One more difference between our references and C-style
mutable variables: _null pointers_.

- In C, a pointer variable can contain either a valid pointer
into the heap or the special value `NULL`.

- A source of many errors and much tricky reasoning:
  - (any pointer may potentially be "not there")
  - but occasionally useful

- Nullable pointers are easy to implement using references
plus options (which can be built out of disjoint sum types):

```display
Option τ       =  Unit + τ
NullableRef τ  =  Ref (Option τ)
```
::::

## 가비지 컬렉션

참조의 형식화로 넘어가기 전에 짚고 넘어가야 할 마지막 문제는 저장 공간의 _해제_입니다. 우리는 더 이상 필요 없는 참조 셀을 해제하는 기본 연산을 제공하지 않았습니다. 그 대신 (OCaml, Haskell, Java 등을 비롯한) 많은 현대 언어처럼, 프로그램이 더 이상 도달할 수 없는 셀을 자동으로 찾아내 재사용하는 _가비지 컬렉션_을 런타임 시스템이 수행한다고 가정합니다.

이는 언어 설계에서의 취향 문제만은 _아닙니다_. 명시적인 해제 연산이 있으면 타입 안전성을 달성하기가 극도로 어렵습니다. 이를 실용적으로 해낸 언어는 Rust뿐인데, 그 대가로 별칭을 만들고 쓰는 일을 상당히 제약합니다.

그 이유 하나는 익히 알려진 _허상 참조(dangling reference)_ 문제입니다. 숫자를 담은 셀을 할당하고, 그 셀에 대한 참조를 어떤 자료 구조에 저장해 두고, 한동안 사용한 뒤, 셀을 해제하고 불리언을 담은 새 셀을 할당하는데, 이때 같은 저장 공간이 재사용될 수 있습니다. 그러면 같은 저장 셀에 이름이 둘 생길 수 있습니다. 하나는 타입이 `Ref Nat`이고 다른 하나는 타입이 `Ref Bool`입니다.

:::::full
::::exercise (rating := 2) (name := "type_safety_violation") (manual := true)
이로 인해 어떻게 타입 안전성이 깨질 수 있는지 보이세요.

:::solution
Suppose the language provides a primitive `free` that takes a
reference cell as argument and releases its storage so that (say)
the very next allocation of a reference cell will obtain the same
piece of memory.  Then the program
```
    let R = ref 0 in
    let S = R in
    free R;
    let T = ref true in
    T := false;
    succ (!S)
```
will reduce to the stuck term `succ false`.  Note that aliasing
plays a crucial role here in setting up the problem, since it
prevents us from detecting invalid deallocations by simply making
`free r` illegal if the variable `R` appears free in the remainder
of the expression.

This sort of example is easy to mimic in a language like C with
manual memory management (our `ref` constructor corresponds to C's
`malloc`, our `free` to a simplified version of C's `free`).
:::

:::grade
`GRADE_MANUAL 2: type_safety_violation`
:::
::::
:::::

# 연산 의미론

## 위치

::::full
참조를 다룰 때 가장 미묘한 측면은 참조의 연산적 동작을 어떻게 형식화할지 고민할 때 드러납니다. 그 이유를 이해하는 한 가지 방법은 "타입 `Ref τ`의 _값_은 무엇이어야 하는가?"라고 물어보는 것입니다. 여기서 고려해야 할 결정적인 관찰은 `ref` 연산자를 축약하면 무언가를 _해야_ 한다는 것, 즉 저장 공간을 할당해야 한다는 것이고, 그 연산의 결과는 이 저장 공간에 대한 참조여야 한다는 것입니다.

그렇다면 참조란 무엇일까요?

대부분의 프로그래밍 언어 구현에서 런타임 저장소는 본질적으로 커다란 바이트 배열일 뿐입니다. 런타임 시스템은 이 배열의 어느 부분이 현재 사용 중인지 추적합니다. 새 참조 셀을 할당해야 할 때는 저장소의 빈 영역에서 충분히 큰 구간(정수 셀이면 4바이트, `Float`를 저장하는 셀이면 8바이트 등)을 할당하고, 그 구간이 사용 중이라고 어딘가에 기록한 뒤, 새로 할당된 영역의 시작 인덱스(보통 32비트나 64비트 정수)를 반환합니다. 이 인덱스가 바로 참조입니다.

지금 우리 목적에는 이렇게까지 구체적일 필요가 없습니다. 값마다 런타임 표현의 크기가 다르다는 점을 추상화하여, 저장소를 바이트 배열이 아니라 _값_의 배열로 생각할 수 있습니다. 그러면 참조는 그저 저장소에 대한 인덱스입니다. (원한다면 이 인덱스가 숫자라는 사실까지 추상화할 수도 있지만, Lean에서 형식화하기에는 숫자를 쓰는 편이 편리합니다.) 이런 추상적인 성격을 강조하기 위해 _참조_나 _포인터_ 대신 _위치_라는 낱말을 씁니다.

이렇게 위치를 추상적으로 다루면 C 같은 저수준 언어에 있는 _포인터 산술_을 모델링할 수 없게 됩니다. 이 제약은 의도한 것입니다. 포인터 산술은 가비지 컬렉터 같은 저수준 서비스를 구현할 때 특히 아주 유용할 때가 있지만, 대부분의 타입 시스템으로는 추적할 수 없습니다. 저장소의 위치 `n`에 `Float`가 들어 있다는 사실을 안다고 해서 위치 `n+4`의 타입에 대해 유용한 정보를 얻을 수는 없습니다. C에서 포인터 산술은 타입 안전성 위반의 악명 높은 원천입니다.
::::

::::terse
A reference names a location in the _store_ (a.k.a. heap).

What is the store?

  - Concretely: An array of 8-bit bytes, indexed by 32-bit integers.

  - More abstractly: a list or array of values

  - Even more abstractly: a partial function from locations to values.

We'll choose the middle way here: A store is a list of values, and
a location is a natural-number index into this list.
::::

## 저장소

::::full
Imp의 작은 걸음 연산 의미론에서는 단계 관계가 실행 중인 프로그램 외에 보조 상태도 함께 가지고 다녀야 했음을 떠올려 봅시다. 마찬가지로 STLC에 참조 셀을 추가하고 나면, 단계 관계는 참조 셀의 내용을 추적하기 위해 저장소를 함께 가지고 다녀야 합니다.

Imp에서 상태에 썼던 것과 같은 함수 표현을 재사용할 수도 있지만, 이 장의 증명을 수행하기에는 저장소를 그냥 값의 _리스트_로 표현하는 편이 사실 더 편리합니다. (전에는 이 표현을 쓰지 않은 이유는, Imp에서는 프로그램이 언제든 어떤 위치든 수정할 수 있었기 때문에 상태가 _어떤_ 변수든 값에 대응시킬 준비가 되어 있어야 했기 때문입니다. 하지만 참조를 갖춘 STLC에서 참조 셀을 만드는 유일한 방법은 `ref t₁`뿐이며, 이것은 `t₁`의 값을 새 참조 셀에 넣고 새로 만든 참조 셀의 위치로 축약됩니다. 이런 식을 축약할 때는 저장소를 나타내는 리스트의 끝에 새 참조 셀을 덧붙이기만 하면 됩니다.)
::::

::::terse
A store is just a _list_ of values.  (This more concrete
representation will be more convenient for proofs than the
functional representation we used in Imp.) We will use the Greek letter ρ
to represent stores.
::::

```lean
abbrev Store := List Tm
```

저장소 `ρ`의 위치 `n`에 있는 참조 셀의 값을 가져올 때는 `ρ[n]`을 씁니다. 너무 큰 인덱스를 조회하려는 경우에 대비해 `nth`에 기본값을 주어야 한다는 점에 유의하세요. (사실 실제로 그런 일은 절대 일어나지 않지만, 그런 일이 없다는 것을 _증명_하려면 약간의 수고가 필요합니다.)

```lean
open scoped MyGetElem
instance : MyGetElem Store Nat Tm where
  getElem ρ n := ρ.getD n <{unit}>

@[simp]
theorem Store_get_succ_tl (hd : Tm) (tl : Store) (n : Nat) :
  (hd :: tl)[n + 1] = tl[n] := by rfl

@[simp]
theorem Store_get_zero_hd (hd : Tm) (tl : Store) :
  (hd :: tl)[0] = hd := by rfl
```

저장소를 갱신할 때는 특정 인덱스에 있는 셀의 내용을 바꾸는 {lean}`List.set` 함수를 씁니다.

```display
def List.set : (l : List α) → (n : Nat) → (a : α) → List α
  | cons _ as, 0,          b => cons b as
  | cons a as, Nat.succ n, b => cons a (set as n b)
  | nil,       _,          _ => nil
```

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
## 축약

::::terse
First, we augment existing reduction rules with stores:
```display +centered
            v₂.IsValue
------------------------------------ (appAbs)
(λx:τ₂. t₁) v₂ / ρ ⟶ [x:=v₂] t₁ / ρ

            t₁ / ρ ⟶ t₁' / ρ'
---------------------------------    (app₁)
         t₁ t₂ / ρ ⟶ t₁' t₂ / ρ'

           v₁.IsValue
            t₂ / ρ ⟶ t₂' / ρ'
---------------------------------    (app₂)
         v₁ t₂ / ρ ⟶ v₁ t₂' / ρ'
```

Now we can give the rules for the new constructs:

```display +centered
             v.IsValue
------------------------------------    (refValue)
     ref v / ρ ⟶ loc ρ.length / ρ,v

        t₁ / ρ ⟶ t₁' / ρ'
------------------------------          (ref)
    ref t₁ / ρ ⟶ ref t₁' / ρ'

      l < ρ.length
--------------------------              (derefLoc)
  !(loc l) / ρ ⟶ ρ[l] / ρ

        t₁ / ρ ⟶ t₁' / ρ'
---------------------------             (deref)
       !t₁ / ρ ⟶ !t₁' / ρ'

               v.IsValue
             l < ρ.length
--------------------------------------- (assign)
loc l := v / ρ ⟶ unit / List.set ρ l v

        t₁ / ρ ⟶ t₁' / ρ'
--------------------------------        (assign₁)
  t₁ := t₂ / ρ ⟶ t₁' := t₂ / ρ'

           v₁.IsValue
        t₂ / ρ ⟶ t₂' / ρ'
--------------------------------        (assign₂)
  v₁ := t₂ / ρ ⟶ v₁ := t₂' / ρ'
```
::::

::::full
다음으로, 연산 의미론을 확장하여 저장소를 고려하도록 해야 합니다. 식을 축약한 결과는 일반적으로 그 식이 축약되는 저장소의 내용에 따라 달라지므로, 평가 규칙은 항뿐 아니라 저장소도 인자로 받아야 합니다. 게다가 항을 축약하면 저장소에 부수 효과가 생길 수 있고, 이 부수 효과가 나중에 다른 항의 축약에 영향을 줄 수 있으므로, 축약 규칙은 새 저장소를 반환해야 합니다. 따라서 단일 단계 축약 관계의 모양을 `t ⟶ t'`에서 `t / ρ ⟶ t' / ρ'`으로 바꾸어야 합니다. 여기서 저장소의 시작 상태와 끝 상태가 각각 `ρ`, `ρ'`입니다.

이렇게 바꾸려면 먼저 기존의 축약 규칙 모두에 저장소를 덧붙여야 합니다.

```display +centered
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
```

여기서 첫 번째 규칙은 저장소를 바꾸지 않고 그대로 반환한다는 점에 유의하세요. 함수 적용 자체에는 부수 효과가 없기 때문입니다. 나머지 두 규칙은 부수 효과를 전제에서 결론으로 전달하기만 합니다.

이제 `ref` 식을 축약한 결과는 새로운 위치가 됩니다. 항의 구문과 값의 집합에 위치를 포함한 것은 이 때문입니다. 반드시 짚어 두어야 할 점은, 항의 구문을 이렇게 확장했다고 해서 _프로그래머_가 명시적이고 구체적인 위치가 들어간 항을 직접 쓰기를 의도하는 것은 아니라는 것입니다. 그런 항은 축약 도중의 중간 결과로만 나타납니다. 이상해 보일 수도 있지만, 이는 모든 축약 단계의 결과를 수정된 _항_으로 나타내기로 한 우리의 설계 결정에서 자연스럽게 따라 나옵니다. 예를 들어 바인딩된 식별자의 값을 담는 명시적인 스택을 두는 식으로 좀 더 "기계 같은" 모델을 택했다면, 허용되는 값의 집합에 위치를 추가한다는 발상이 더 당연해 보였을 것입니다.

이렇게 확장한 구문을 바탕으로, 위치와 저장소를 조작하는 새 구성 요소에 대한 축약 규칙을 기술할 수 있습니다. 먼저 역참조 식 `!t₁`을 축약하려면, 먼저 `t₁`을 값이 될 때까지 축약해야 합니다.

```display +centered
 t₁ / ρ ⟶ t₁' / ρ'
-------------------- (deref)
!t₁ / ρ ⟶ !t₁' / ρ'
```
`t₁`의 축약이 끝나면 `!l` 꼴의 식이 남아야 하며, 여기서 `l`은 어떤 위치입니다. (함수나 `unit` 같은 다른 종류의 값을 역참조하려는 항은 잘못된 것이며, 현재 할당된 저장소의 크기 ρ.length보다 큰 위치를 역참조하려는 항도 마찬가지입니다. 이런 경우 축약 규칙은 그냥 막혀 버립니다. 아래에서 확립할 타입 안전성 성질들은 타입이 올바른 항이 절대 이런 식으로 잘못 동작하지 않음을 보장해 줍니다.)

```display +centered
     l < ρ.length
------------------------ (derefLoc)
!(loc l) / ρ ⟶ ρ[l] / ρ
```

다음으로 대입 식 `t₁:=t₂`를 축약하려면, 먼저 `t₁`을 값(위치)이 될 때까지 축약한 다음 `t₂`를 (어떤 종류든) 값이 될 때까지 축약해야 합니다.

```display +centered
      t₁ / ρ ⟶ t₁' / ρ'
------------------------------ (assign₁)
t₁ := t₂ / ρ ⟶ t₁' := t₂ / ρ'

         v₁.IsValue
      t₂ / ρ ⟶ t₂' / ρ'
------------------------------ (assign₂)
v₁ := t₂ / ρ ⟶ v₁ := t₂' / ρ'
```

`t₁`과 `t₂`를 다 처리하고 나면 `l:=v` 꼴의 식이 남는데, 이 식은 저장소를 갱신하여 위치 `l`이 `v`를 담도록 함으로써 실행합니다.

```display +centered
           v.IsValue
         l < ρ.length
-------------------------------- (assign)
loc l := v / ρ ⟶ unit / [l:=v]ρ
```

표기 `[l:=v]ρ`는 "`l`을 `v`에 대응시키고, 그 밖의 모든 위치는 `ρ`와 같은 것에 대응시키는 저장소"를 뜻합니다. 이 축약 단계의 결과로 나오는 항은 그저 `unit`일 뿐이라는 점에 유의하세요. 흥미로운 결과는 갱신된 저장소입니다.

마지막으로 `ref t₁` 꼴의 식을 축약하려면, 먼저 `t₁`을 값이 될 때까지 축약합니다.

```display +centered
    t₁ / ρ ⟶ t₁' / ρ'
-------------------------- (ref)
ref t₁ / ρ ⟶ ref t₁' / ρ'
```

그다음 `ref` 자체를 축약하기 위해, 현재 저장소의 끝에서 새로운 위치, 즉 위치 `ρ.length`를 고르고, `ρ`를 새 값 `v`로 확장한 새 저장소를 내놓습니다.

```display +centered
           v.IsValue
-------------------------------- (refValue)
ref v / ρ ⟶ loc ρ.length / ρ, v
```

이 단계의 결과로 나오는 값은 새로 할당된 위치 자체입니다. (형식적으로 `ρ, v`는 `ρ.concat v`를 뜻합니다. 즉 저장소에 새 참조 셀을 추가하려면 끝에 이어 붙입니다.)

이 축약 규칙들은 어떤 종류의 가비지 컬렉션도 수행하지 않는다는 점에 유의하세요. 축약이 진행되는 동안 저장소가 한없이 계속 커지도록 그냥 놔둡니다. 이것이 축약 결과의 정확성에는 영향을 주지 않지만(어쨌든 "쓰레기"의 정의가 바로 더 이상 도달할 수 없어서 축약에서 아무 역할도 할 수 없는 저장소 부분이니까요), 평가기를 순진하게 구현하면 메모리가 바닥날 수 있다는 뜻이기는 합니다. 더 정교한 평가기라면 내용이 쓰레기가 된 위치를 재사용하여 계속 진행할 수 있는 상황에서도 말입니다.

이 규칙들을 형식적으로 다시 적으면 다음과 같습니다.
::::

::::details "표기법"
```lean
section
set_option hygiene false in
local notation:40
  t:71 " / " ρ:41 " ⟶ " t':71 " / " ρ':41 =>
  Step (t, ρ) (t', ρ')
```
::::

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

::::details "표기법"
```lean
scoped notation:40
  t:71 " / " ρ:41 " ⟶ " t':71 " / " ρ':41 =>
  Step (t, ρ) (t', ρ')
scoped notation:40
  t:71 " / " ρ:41 " ⟶* " t':71 " / " ρ':41 =>
  Multi Step (t, ρ) (t', ρ')
```
::::

# 타이핑

자유 변수에 타입을 부여하는 문맥은 STLC의 경우와 정확히 같습니다. 식별자에서 타입으로 가는 부분 맵입니다.

```lean
abbrev Context := PartialMap String Ty
```

## 저장소 타이핑

::::full
참조를 수용하도록 구문과 축약 규칙을 확장했으니, 마지막으로 할 일은 새 구성 요소에 대한 타이핑 규칙을 적는 것입니다(그리고 물론 이 규칙들이 건전한지 확인하는 것입니다!).

당연히 핵심 질문은 "위치의 타입은 무엇인가?"입니다.
::::
::::terse
Naturally, the key question is, "What is the type of a location?"
::::

::::full
우선, 프로그래머가 실제로 작성하는 항을 타입 검사할 때는 이 질문이 생기지 않는다는 점에 주목하세요. 구체적인 위치 상수는 축약의 중간 결과인 항에만 나타나며, 프로그래머가 작성하는 언어에는 들어 있지 않습니다. 따라서 위치의 타입을 정해야 하는 것은 진행 보조정리나 보존 보조정리를 적용하려 할 때처럼 축약 과정의 한가운데에 있을 때뿐입니다. 그러므로 보통은 타이핑을 프로그램의 _정적_ 성질로 생각하지만, 위치의 타이핑은 프로그램의 _동적_ 진행에도 의존하는 것이 타당합니다.

첫 시도로, 구체적인 위치가 들어 있는 항을 축약할 때 결과의 타입은 처음 시작하는 저장소의 내용에 따라 달라진다는 점에 주목합시다. 예를 들어 항 `!(loc 1)`을 저장소 `unit, unit`에서 축약하면 결과는 `unit`이고, 같은 항을 저장소 `unit, λX:Unit.X`에서 축약하면 결과는 `λX:Unit.X`입니다. 앞의 저장소에 대해서는 위치 `1`의 타입이 `Unit`이고, 뒤의 저장소에 대해서는 타입이 `Unit→Unit`입니다. 이 관찰에서 곧바로 위치에 대한 타이핑 규칙의 첫 시도가 나옵니다.
::::

::::terse
As a first try, observe that the type of a location is connected to the contents of the store `ρ`.
::::

```display +centered
 Γ ⊢ ρ[l] : τ₁
------------------
Γ ⊢ loc l : Ref τ₁
```

그런데 `ρ`는 어디에서 오는 것일까요?

::::full
즉 위치 `l`의 타입을 알아내려면 저장소에서 `l`의 현재 내용을 조회하고 그 내용의 타입 `τ₁`을 계산합니다. 그러면 위치의 타입은 `Ref τ₁`입니다.

이렇게 시작했으니, 일관된 상태에 이르려면 조금 더 나아가야 합니다. 사실상 항의 타입이 저장소에 의존하도록 만들었으므로, 타이핑 관계를 (문맥, 항, 타입 사이의) 삼항 관계에서 (문맥, _저장소_, 항, 타입 사이의) 사항 관계로 바꾼 셈입니다. 직관적으로 저장소는 항의 타입을 계산하는 문맥의 일부이므로, 이 사항 관계를 쓸 때 저장소를 턴스타일(turnstile)의 왼쪽에 적겠습니다. `Γ; ρ ⊢ t : τ`처럼 말입니다. 이제 참조를 타이핑하는 규칙은 다음과 같은 모양이 되고
::::

::::terse
We could try adding `ρ` to the judgment: `Γ; ρ ⊢ t : τ`, which gives us this rule:
::::

```display +centered
 Γ; ρ ⊢ ρ[l] : τ₁
---------------------
Γ; ρ ⊢ loc l : Ref τ₁
```

::::terse
But that means the _whole_ store `ρ`, including all dynamically
created values, is needed _during typechecking_.  This does not seem
like something we want.

Worse yet, it doesn't work at all for _cyclic_ stores.
::::

::::full
시스템의 나머지 타이핑 규칙도 모두 비슷하게 저장소를 덧붙여 확장합니다. (다른 규칙들은 저장소로 흥미로운 일을 할 필요가 없습니다. 그저 전제에서 결론으로 넘겨주기만 하면 됩니다.)

하지만 이 규칙으로는 충분하지 않습니다. 우선 타입 검사가 상당히 비효율적입니다. 위치 `l`의 타입을 계산하려면 `l`의 현재 내용 `v`의 타입을 계산해야 하기 때문입니다. `l`이 항 `τ`에 여러 번 나타나면, `τ`에 대한 타이핑 유도를 구성하는 동안 `v`의 타입을 여러 번 다시 계산하게 됩니다. 더 나쁜 것은, `v` 자체가 위치를 담고 있다면 _그 위치들_의 타입도 나타날 때마다 다시 계산해야 한다는 점입니다. 그보다 더 나쁜 것은, 저장소에 _순환_이 있으면 제안한 위치 타이핑 규칙으로는 아무것도 유도하지 못할 수도 있다는 점입니다. 예를 들어 다음 저장소에 대해서는 위치 `0`에 대한 유한한 타이핑 유도가 존재하지 않습니다.
::::

::::terse
For example, what is the type of location `0` in the following store?
::::

```
λX:Nat. (!(loc 1)) X, λX:Nat. (!(loc 0)) X
```

:::::full
::::exercise (rating := 3) (name := "cyclic_store") (manual := true)
축약하면 바로 이 순환 저장소를 만들어 내는 항을 찾을 수 있나요?

```lean
theorem cyclic_store:
  ∃ t,
    t / [] ⟶*
    <{ unit }> / (<{ λX:Nat. (!(loc 1)) X }> :: <{ λX:Nat. (!(loc 0)) X }> :: []) := by
  solution!
    -- `(λR:τ. t₂) t₁`은 `let R : τ = t₁ in t₂`처럼 동작합니다
    exists <{
      (λR₀ : Ref (Nat → Nat).
        (λR₁ : Ref (Nat → Nat).
          R₀ := (λX:Nat. (!R₁) X))
        (ref (λX:Nat. (!R₀) X)))
      (ref (λX:Nat. X)) }>
      -- `let R₀ : Ref (Nat → Nat) = ref (λX:Nat. X) in`
      -- `let R₁ : Ref (Nat → Nat) = ref (λX:Nat. (!R₀) X) in`
      -- `R₀ := (λX:Nat. (!R₁) X)`
    repeat
      apply Multi.step
      solve_by_elim using StlcRefEval
    apply Multi.refl
```
::::

:::grade
`GRADE_MANUAL 3: cyclic_store`
:::
:::::

::::full
이런 문제가 생기는 것은 우리가 제안한 위치 타이핑 규칙 때문에 항에서 위치를 언급할 때마다 그 위치의 타입을 다시 계산해야 하기 때문입니다. 하지만 직관적으로 보면 그럴 필요는 없어야 합니다. 어쨌든 위치가 처음 만들어질 때 우리는 거기에 저장하는 초기값의 타입을 알고 있습니다. 주어진 위치에 담긴 값의 타입은 _절대 바뀌지 않는다_는 불변식을 강제하기로 한다고 해 봅시다. 즉 나중에 이 위치에 다른 값을 저장할 수는 있지만, 그 다른 값들은 항상 초기값과 같은 타입을 가집니다. 다시 말해 저장소의 모든 위치에 대해 우리는 항상 하나의 확정된 타입을 염두에 두고 있으며, 그 타입은 위치가 할당될 때 정해집니다. 그러면 이렇게 의도한 타입들을 모아 _저장소 타이핑(store typing)_, 즉 위치를 타입에 대응시키는 유한 함수로 만들 수 있습니다.

지금까지 본 다른 타입 시스템과 마찬가지로, 허용되는 갱신에 이런 보수적인 타이핑 제약을 두면 막히지 않고 아무 문제 없이 축약될 수 있는 프로그램 중 일부를 타입이 잘못된 것으로 배제하게 됩니다.

저장소에서 그랬듯이 저장소 타입도 그냥 타입의 리스트로 표현합니다. 인덱스 `i`에 있는 타입은 셀 `i`에 저장되리라 기대하는 값의 타입을 기록합니다.
::::

::::terse
Instead, we establish an _invariant_ that the type of
value stored in a location never changes.

This _static_ representation of the store contents is called a
_store typing_:
::::

```lean
abbrev StoreTy := List Ty
```

:::terse
Here we represent locations as indices into a _list_ of
types so the type at index `i` is the type of the values stored in
cell `i`.
:::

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

::::full
어떤 항 `τ`가 축약될 저장소 `ρ`를 기술하는 저장소 타이핑 `δ`가 주어졌다고 합시다. 그러면 `ρ`를 직접 들여다보지 않고도 `δ`를 사용하여 `τ`의 결과 타입을 계산할 수 있습니다. 예를 들어 `δ`가 `Unit, Unit→Unit`이면 `!(loc 1)`의 타입이 `Unit→Unit`이라는 것을 곧바로 추론할 수 있습니다. 더 일반적으로, 위치에 대한 타이핑 규칙을 저장소 타이핑을 써서 다음과 같이 다시 정식화할 수 있습니다.
::::

::::terse
We can use the store typing `δ` to give a type to
any location `l` like this:
::::

```display +centered
     l < δ.length
-----------------------
Γ; δ ⊢ loc l : Ref δ[l]
```

즉 `l`이 유효한 위치이기만 하면 `δ`에서 조회하는 것만으로 `l`의 타입을 계산할 수 있습니다. 타이핑은 다시 사항 관계가 되지만, 구체적인 저장소가 아니라 저장소 _타이핑_을 매개변수로 받습니다. 나머지 타이핑 규칙도 마찬가지로 저장소 타이핑을 덧붙여 확장합니다.

## 타이핑 관계

::::full
이제 참조를 갖춘 STLC의 타이핑 관계를 형식화할 수 있습니다. (숫자와 `Unit`을 갖춘) 기본 STLC에 추가하는 규칙을 다시 적으면 다음과 같습니다.
::::

```display +centered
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
```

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

:::details "표기법 구현"
```lean
open Lean PrettyPrinter StlcCommon.Delab in
@[app_unexpander HasType]
def HasType.unexpand : Unexpander
  | `($_ $δ $Γ $t $T) => do
      let Γ' ← unexpandCtx Γ
      `(<{ $Γ':stlcCtx / $δ ⊢ $(getTm t):stlcTm ⦂ $(getTy T):stlcTy }>)
  | _ => throw ()
```
:::

:::ignore
```lean -show
/-- info: <{ ∅ / [] ⊢ ref 3 ⦂ Ref Nat }> : Prop -/
#guard_msgs in
#check <{ ∅ / [] ⊢ ref 3 ⦂ Ref Nat }>

/-- info: <{ X ↦ Ref Nat ; ∅ / (List.concat δ (<{ Nat }>)) ⊢ !X ⦂ Nat }> : Prop -/
#guard_msgs in
variable (δ : StoreTy) in
#check <{ X ↦ Ref Nat ; ∅ / (δ.concat <{ Nat }>) ⊢ !X ⦂ Nat }>

/-- error: typing judgments need a store typing: write `Γ / δ ⊢ t ⦂ τ` -/
#guard_msgs in
#check <{ ∅ ⊢ unit ⦂ Unit }>

example : <{ ∅ / [<{ Nat }>] ⊢ !(loc 0) ⦂ Nat }> := by
  apply_rules using StlcRefTyping
  simp

example : <{ ∅ / [] ⊢ (λ X : Ref Nat . X := 2) (ref 1) ⦂ Unit }> := by
  apply_rules using StlcRefTyping
```
:::

::::full
물론 이 타이핑 규칙들이 축약 결과를 정확하게 예측하는 것은 축약 중에 쓰이는 구체적인 저장소가 타입 검사를 위해 가정한 저장소 타이핑에 실제로 들어맞을 때뿐입니다. 이 단서는 기본 STLC에서 자유 변수가 처한 상황과 정확히 평행합니다. 치환 보조정리는 `Γ / δ ⊢ t : T`이면 `τ`의 자유 변수를 `Γ`에 나열된 타입의 값으로 바꾸어 타입 `τ`의 닫힌 항을 얻을 수 있다고 약속하며, 타입 보존 정리에 따르면 이 닫힌 항은 어떤 결과든 내놓는다면 타입 `τ`의 최종 결과로 축약됩니다. 저장소와 저장소 타이핑에 대해 이와 비슷한 직관을 어떻게 형식화하는지는 아래에서 살펴보겠습니다.

하지만 프로그래머가 실제로 작성하는 항을 타입 검사할 때는 어떤 저장소 타이핑을 써야 할지 추측하기 위해 까다로운 일을 할 필요가 없습니다. 구체적인 위치는 축약의 중간 결과인 항에만 나타나며, 프로그래머가 작성하는 언어에는 들어 있지 않습니다. 따라서 프로그래머의 항은 그냥 _빈_ 저장소 타이핑에 대해 타입 검사하면 됩니다. 축약이 진행되면서 새 위치가 만들어질 때, 새로 할당된 셀에 들어가는 초기값의 타입을 보면 저장소 타이핑을 어떻게 확장해야 할지 언제나 알 수 있습니다. 이 직관은 아래 타입 보존 정리의 진술에서 형식화됩니다.
::::

# 성질

::::full
마지막 과제는 표준적인 타입 안전성 성질들이 참조를 갖춘 STLC에서도 여전히 성립하는지 확인하는 것입니다. 진행 정리("타입이 올바른 항은 막히지 않는다")는 STLC에서와 거의 같게 진술하고 증명할 수 있습니다. 새 구성 요소를 처리하기 위해 증명에 간단한 경우 몇 가지만 추가하면 되므로, 먼저 이것부터 해치웁시다. 보존 정리는 조금 더 흥미롭고, 올바르게 진술하는 데에도 품이 조금 더 듭니다.
::::

::::terse
Standard theorems...
- Progress — pretty much same as always
- Preservation — needs to be stated more carefully!
::::

## 타입이 올바른 저장소

::::full
축약 관계(시작 저장소와 끝 저장소)와 타이핑 관계(저장소 타이핑)를 모두 확장했으므로, 이 둘을 서로 관련지을 방법이 필요합니다. `ρ`와 `δ` 사이를 전혀 연결하지 않고 두 관계를 지금 모습 그대로만 써서 진행 정리를 진술하려 한다고 생각해 봅시다. 다음은 틀린 진술입니다.
::::

::::terse
The evaluation and typing relations take more parameters
now, but nothing yet relates them...
::::

```lean +error
theorem progress_wrong (δ : StoreTy) (t : Tm) (τ : Ty) (ρ : Store)
    (hTy : <{ ∅ / δ ⊢ t ⦂ τ }>) :
    (t.IsValue ∨ ∃ t' ρ', t / ρ ⟶ t' / ρ') := by
```

::::full
문제는 `hTy`가 우리가 축약에 쓰는 실제 저장소 `ρ`에 대해 아무것도 말해 주지 않는다는 것입니다. 예를 들어 `δ[0] = Nat`이라고 하면 `!(loc 0)`은 타입 `Nat`을 가지는, 타입이 올바른 항입니다. 그런데 `ρ`를 빈 저장소로 잡으면 `ρ[0]`은 정의되지 않습니다. 그러면 `!(loc 0)`은 막힙니다. 값이 아니면서, `ρ`에 조회할 위치 `0`이 없으니 한 단계 진행할 수도 없기 때문입니다. 이런 경우를 배제하려면 `ρ`가 자신에 대한 `δ`의 가정을 실제로 만족하도록 요구해야 합니다. 저장소 `ρ`의 각 위치 `l`에 있는 항이 `δ`의 위치 `l`에 있는 타입을 가지면, 저장소 `ρ`가 저장소 타이핑 `δ`에 대해 _타입이 올바르다_고 합니다. 위치에 저장되는 것은 닫힌 항뿐이므로(왜일까요?) 빈 문맥에서 타입을 매기는 것으로 충분합니다. 다음 `StoreWellTyped` 정의가 이를 형식화합니다.
::::

::::terse
Obviously wrong: no relation between assumed store typing
and provided store!

We need a way of saying "this store satisfies the
assumptions of that store typing"...
::::

```lean
def StoreWellTyped (δ:StoreTy) (ρ:Store) :=
  δ.length = ρ.length ∧
  (∀ (l : Nat), l < ρ.length → <{ ∅ / δ ⊢ ~(ρ[l]) ⦂ ~(δ[l]) }>)
```

비형식적으로는 `StoreWellTyped δ ρ`를 `δ ⊢ ρ`라고 쓰겠습니다.

```lean
scoped notation:40 δ:41 " ⊢ " ρ:41 => StoreWellTyped δ ρ
```

직관적으로, 저장소의 모든 값이 저장소 타이핑이 예측하는 타입을 가지면 저장소 `ρ`는 저장소 타이핑 `δ`와 일관됩니다. 유일하게 미묘한 점은 저장소의 값들에 타입을 매길 때 타이핑 관계에 바로 그 저장소 타이핑을 넘겨준다는 사실입니다. 덕분에 위에서 본 것 같은 순환 저장소에도 타입을 매길 수 있습니다.

:::::full
::::exercise (rating := 3) (name := "store_not_unique")
`δ₁ ⊢ ρ`와 `δ₂ ⊢ ρ`가 둘 다 성립하는 저장소 `ρ`와 서로 다른 두 저장소 타이핑 `δ₁`, `δ₂`를 찾을 수 있나요?

:::solution
Let `ρ` be a store with a single location `0`, such that
  `ρ`  =  `λX:Unit. (!(loc 0))(X)`.
Then `ρ` is well typed with
respect to both of the following store typings:
  δ₁  =  `Unit → Unit`
  δ₂  =  `Unit → (Unit→Unit)`.
In fact, it is well typed with respect to any store typing of the form
  δ   =  `Unit → τ`
for any type `τ`.
:::

```lean
theorem store_not_unique:
  exists ρ, exists δ₁, exists δ₂,
    δ₁ ⊢ ρ ∧ δ₂ ⊢ ρ ∧ δ₁ ≠ δ₂ := by
  solution!
    exists (<{ λX:Unit. (!(loc 0)) X }> :: []);
    exists (<{ Unit → Unit }> :: []);
    exists (<{ Unit → Nat }> :: []);
    constructor
    · simp [StoreWellTyped]
      apply_rules using StlcRefTyping
      simp
    · constructor
      · simp [StoreWellTyped]
        apply_rules using StlcRefTyping
        simp
      · simp
```

:::gradeTheorem 3 store_not_unique
:::
::::
:::::

## 진행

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

::::full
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
::::

## 저장소 타이핑의 확장

진행을 증명했으니 이제 보존으로 눈을 돌려 봅시다. 방금 정의한 `StoreWellTyped` 관계를 써서 보존을 진술해 본 첫 시도는 다음과 같습니다.

```lean +error
theorem preservation_wrong (δ : StoreTy) (τ : Ty) (t t' : Tm) (ρ ρ' : Store) :
  <{ ∅ / δ ⊢ t ⦂ τ }> →
  t / ρ ⟶ t' / ρ' →
  δ ⊢ ρ →
  <{ ∅ / δ ⊢ t' ⦂ τ }> := by
```

::::full
이 진술은 할당 규칙 `refValue`를 제외한 모든 축약 규칙에 대해 문제가 없습니다. 문제는 이 규칙이 처음 저장소보다 정의역이 더 큰 저장소를 내놓는다는 것이며, 이 때문에 위 진술의 결론이 거짓이 됩니다. `ρ'` 안에 새로운 위치 `l`에 대한 바인딩이 들어 있다면 `l`은 `δ`의 정의역에 있을 수 없고, 따라서 (분명히 `l`을 언급하는) `t'`에는 `δ` 아래에서 타입을 매길 수 없습니다.
::::

::::terse
This works... for all but _one_ of the reduction rules! (Which?)
::::

::::terse
The `refValue` rule is the problem
```display +centered
           v.IsValue
------------------------------- (refValue)
ref v / ρ ⟶ loc ρ.length / ρ,v
```

It allocates a fresh location `l` and adds it to the store, but
the store typing `δ` doesn't know about `l`, so `t'` won't be
typeable under `δ`.

For example, the term `ref 5` is typeable in the ∅ context and
∅ store typing, but it steps to `loc 0`, which is not typeable
with an ∅ store typing.
::::

::::full
축약 도중에 저장소의 크기가 커질 수 있으므로, 분명히 저장소 _타이핑_도 축약 도중에 커질 수 있도록 허용해야 합니다. 이것이 다음 정의의 동기입니다. `δ'`가 그저 `δ`의 끝에 새 타입 몇 개를 덧붙인 것일 때, 저장소 타입 `δ'`가 `δ`를 _확장한다_고 말합니다.
::::

::::terse
Intuition: Since the store can grow during reduction, we
need to let the store _typing_ grow too...
::::

::::dev "Michael Hicks (mwhicks1)" PotentialImprovement
Can we use ⊆ notation here for store typings, just like we do
for contexts Γ? That will create a nice symmetry. We would just
reuse the notation, since store typings are lists, and contexts
are partial maps (functions).
::::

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

마지막으로, `δ ++ δ'`는 `δ`를 확장하며, `Extends`는 반사적입니다.

```lean
theorem extends_app (δ δ' : StoreTy) : Extends (δ ++ δ') δ := by
  induction δ generalizing δ' <;> apply_rules using StlcRefTyping

theorem extends_refl (δ : StoreTy) : Extends δ δ := by
  induction δ <;> apply_rules using StlcRefTyping
```

## 보존

이제 타입 보존 성질의 올바른 진술을 제시할 수 있습니다.

```lean
def preservation_theorem {δ : StoreTy} {t t' : Tm} {τ : Ty} {ρ ρ' : Store} :=
  (hTy : <{ ∅ / δ ⊢ t ⦂ τ }>) →
  (hStoreTy : δ ⊢ ρ) →
  (hEval : t / ρ ⟶ t' / ρ') →
    ∃ δ', Extends δ' δ ∧ (<{ ∅ / δ' ⊢ t' ⦂ τ }>) ∧ (δ' ⊢ ρ')
```

::::full
보존 정리가 주장하는 것은 `δ`를 확장하는(즉 모든 기존 위치의 값에 대해 `δ`와 일치하는) _어떤_ 저장소 타이핑 `δ'`의 존재와, 새 항 `t'`의 타입이 그 `δ'`에 대해 올바르다는 사실뿐이며, `δ'`가 정확히 무엇인지는 알려 주지 않는다는 점에 유의하세요. 물론 직관적으로는 `δ'`가 `δ`이거나, 아니면 정확히 `δ ++ [τ₁]`이라는 것이 분명합니다. 여기서 `τ₁`은 확장된 저장소 `ρ ++ [v₁]`에 있는 값 `v₁`의 타입입니다. 하지만 이를 명시적으로 진술하면 정리의 진술이 복잡해질 뿐 더 유용해지지는 않습니다. 위의 더 약한 버전도 (결론이 가설을 함의하므로) 이미 "크랭크를 돌리듯" 반복 적용하여 모든 축약 단계의 _순차_가 타입의 올바름을 보존한다고 결론 내리기에 알맞은 형태이기 때문입니다. 이것을 진행 성질과 결합하면 "타입이 올바른 프로그램은 결코 잘못되지 않는다"는 익숙한 보장을 얻습니다.

이를 증명하려면 늘 그렇듯 보조정리가 몇 가지 필요합니다.
::::

::::terse
This gives us just what we need to "turn the
crank" when applying the theorem to multi-step reduction
sequences.
::::

### 치환 보조정리

::::terse
To prove preservation, we need to re-develop the rest of
the machinery that we saw for the pure STLC (plus a couple of new
things about store typings and extension)...
::::

::::full
먼저 표준 치환 보조정리를 간단히 확장한 것이 필요하며, STLC의 치환 보조정리를 증명할 때 썼던 문맥 불변성에 관한 장치도 함께 필요합니다.
::::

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

### 대입은 저장소 타이핑을 보존한다

다음으로, 저장소에 있는 셀의 내용을 적절한 타입의 새 값으로 바꾸어도 저장소의 전체 타입이 바뀌지 않음을 보여야 합니다. (`assign` 규칙에 이것이 필요합니다.)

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

### 저장소에 대한 약화

마지막으로, 저장소 타이핑에 관한 보조정리가 필요합니다. 저장소 타이핑을 새 위치로 확장해도, 확장된 저장소 타이핑에서 여전히 원래와 같은 항에 같은 타입을 부여할 수 있다는 내용입니다.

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

### 증명!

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

::::full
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
::::

:::::full
::::exercise (rating := 3) (name := "preservation_informal") (manual := true)
`app`, `deref`, `assign`, `ref` 경우에 집중하여 보존 정리의 비형식적 증명을 꼼꼼하게 작성하세요.

:::solution
_Proof_: By induction on a derivation of `∅ / [] ⊢ t : τ`.

- If the last rule in the derivation is `app`, then `t = t₁ t₂`
  for some `t₁` and `t₂` and `τ = τ₁₂`, with `∅ / δ ⊢ t₁ : τ₁₁ → τ₁₂`
  and `∅ / δ ⊢ t₂ : τ₁₁`.  There are three cases to
  consider, one for each rule that could have been used to show
  that `t₁ t₂` takes a step to `t'`.

    - Suppose `t₁ t₂` takes a step by `app₁`, with `t₁`
      stepping to `t₁'` and new store `ρ'`.  Then by the IH there
      is some store typing `δ'` such that `δ'` extends `δ`,
      `ρ'` is well typed with respect to `δ'`, and `∅ / δ' ⊢ t₁' : τ₁₁ → τ₁₂`.
      We also know `∅ / δ' ⊢ t₂ : τ₁₁`
      by the `store_weakening` lemma.  Hence, `∅ / δ' ⊢ t₁' t₂` by `app`.

    - The `app₂` case is similar.

    - Suppose `t₁ t₂` takes a step by `appAbs`.  Then `t₁ = λx:τ₁₁. t₁₂`
      and `t₁ t₂` steps to `[x:=t₂] t₁₂`; the
      desired result now follows from the substitution lemma,
      taking `δ' = δ`.

- If the last rule in the derivation is `ref`, then `t = ref t₁`
  for some `t₁` and `∅ / δ ⊢ t₁ : τ₁` for some `τ₁`, with `τ = Ref τ₁`.
  There are two cases to consider, one for each rule
  that could have been used to show that `ref t₁` takes a step to
  `t'`.

    - Suppose `ref t₁` takes a step by `ref`, with `t₁`
      stepping to `t₁'` and new store `ρ'`.  Then by the IH there
      is some store typing `δ'` such that `δ'` extends `δ`,
      `ρ'` is well typed with respect to `δ'`, and `∅ / δ' ⊢ t₁' : τ₁`.
      Hence, `∅ / δ' ⊢ ref t₁' : Ref τ₁` by `ref`.

    - Suppose `ref t₁` takes a step by `refValue`.  Then `t₁`
      is a value, `ρ' = ρ.concat t₁`, and `t'` is the length of
      `ρ` - i.e., the location of `t₁` in `ρ'`.  If we choose
      `δ' = δ.concat τ₁`, we obtain
          - `δ'` extends `δ` by construction
          - `ρ'` is well typed with respect to `δ'` because `ρ`
            is well typed with respect to `δ` and the last
            element, `t₁`, has type `τ₁` under `δ`,
            hence also under `δ'` by the store
            weakening lemma
          - `∅ / δ' ⊢ l : Ref τ₁` by `loc` as required.

- If the last rule in the derivation is `deref`, then `t = !t₁`
  for some `t₁` and `∅ / δ ⊢ t₁ : Ref τ`.  There are two
  cases to consider, one for each rule that could have been used
  to show that `!t₁` takes a step to `t'`.

    - Suppose `!t₁` takes a step by `deref`, with `t₁` stepping
      to `t₁'` and new store `ρ'`.  Then by the IH there is some
      store typing `δ'` such that `δ'` extends `δ`, `ρ'` is
      well typed with respect to `δ'`, and `∅ / δ' ⊢ t₁' : Ref τ`.
      Hence, `∅ / δ' ⊢ !t₁' : τ` by `deref`.

    - Suppose `ref t₁` takes a step by `derefLoc`.  Then `t₁`
      is some location `l` and `t'` is the contents of `ρ` at
      location `l`.  Moreover, the typing rule used to derive
      `∅ / δ ⊢ l : Ref τ` must be `loc`, so the contents of
      `δ` at location `l` is `τ`.  Now, since `ρ` is well typed
      with respect to `δ`, we know that `∅ / δ ⊢ t' : τ`, as
      required.

- If the last rule in the derivation is `assign`, then `t = t₁ := t₂`
  for some `t₁` and `t₂`, with `∅ / δ ⊢ t₁ : Ref τ₂`
  and `∅ / δ ⊢ t₂ : τ₂` for some `τ₂`; moreover, `τ = Unit`.
  There are now three cases to consider, one for each rule that
  could have been used to show that `t₁ := t₂` takes a step to
  `t'`.

    - The cases where `t₁ := t₂` takes a step by either
      `assign₁` or `assign₂` are similar to the congruence
      rule cases above.

    - Suppose `t₁ := t₂` takes a step by `assign`.  Then `t₁`
      is some location `l`, `t₂` is some value, `t'` is `unit`,
      and `ρ'` is formed from `ρ` by updating the contents of
      location `l` with `t₂`.

      Moreover, the typing rule used to derive `∅ / δ ⊢ l : Ref τ₂`
      must be `loc`, so the contents of `δ` at location
      `l` is `τ₂`.  Now, `∅ / δ ⊢ unit : Unit` by `unit`.
      Moreover, since `ρ` is well typed with respect to `δ` and
      we know `∅ / δ ⊢ t₂ : τ₂`, we know that `ρ'` is well
      typed with respect to `δ` by lemma
      `assign_pres_store_typing`.  So we can take `δ' = δ` and
      finish this case.

    - (Other cases elided...)

_QED_.
:::

:::grade
`GRADE_MANUAL 3: preservation_informal`
:::

::::
:::::

# 참조와 비종료

STLC에 관한 중요한 사실 하나는 STLC가 _정규화_ 성질을 가진다는 것입니다. 즉 타입이 올바른 모든 항은 유한한 단계 안에 값으로 축약될 수 있습니다.

STLC + 참조는 어떨까요? 놀랍게도 참조를 추가하면 정규화 성질을 잃게 됩니다. STLC + 참조에는 정규형에 도달하지 않고 영원히 계속 축약될 수 있는 타입이 올바른 항이 존재합니다!

그런 항을 어떻게 만들 수 있을까요? 핵심 아이디어는 자기 자신을 호출하는 함수를 만드는 것입니다. 먼저 참조 셀에 저장된 다른 함수를 호출하는 함수를 만듭니다. 그런 다음 그 셀에 자기 자신에 대한 참조를 몰래 넣는 것이 요령입니다!

```display
(λR : Ref (Unit → Unit).
    R := (λX:Unit. (!R) unit); (!R) unit)
(ref (λX:Unit. unit))
```

::::full
먼저 `ref (λX:Unit.unit)`은 타입 `Unit → Unit`의 셀에 대한 참조를 만듭니다. 그런 다음 이 참조를 어떤 함수에 인자로 넘기는데, 이 함수는 그 참조를 이름 `R`에 바인딩하고 거기에 함수 `λX:Unit.(!R) unit`을 대입합니다. 이 함수는 자기 인자를 무시하고 `R`에 저장된 함수를 인자 `unit`에 대해 호출하는 함수인데, 물론 그 함수는 바로 자기 자신입니다! 발산하는 루프를 시작하려면 `(!r) unit`을 평가하여 셀에 저장된 함수를 실행합니다.

Lean으로 쓴 발산하는 항은 다음과 같습니다.
::::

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

이 항이 발산함을 형식적으로 보이기 위해, 먼저 단일 단계 축약 관계의 `step_closure`를 정의하고 `⟶+`로 적습니다. 이것은 단일 단계 축약의 반사적 단계 폐포(지금까지 `⟶*`로 적어 온 것)와 똑같되, 반사적이지 않다는 점만 다릅니다. `t ⟶+ t'`의 뜻은 `τ`가 _한 번 이상_의 축약 단계를 거쳐 `t'`에 도달할 수 있다는 것입니다.

```lean
inductive StepClosure {X:Type} (R: Relation X) : X → X → Prop :=
  | one {x y : X} (h₁ : R x y) : StepClosure R x y
  | step {x y z : X} (h₁ : R x y) (h₂ : StepClosure R y z) : StepClosure R x z

scoped notation:40
  t:71 " / " ρ:41 " ⟶+ " t':71 " / " ρ':41 =>
  StepClosure Step (t, ρ) (t', ρ')
```

이제 식 {lean}`loop`가 식 `!(loc 0) unit`과 크기가 1인 저장소 `[R:=(loc 0)] loop_fun`으로 축약됨을 보일 수 있습니다.

편의를 위해 {tactic}`normalize` 택틱을 조금 변형한 `reduce`라는 택틱을 도입합니다. 이 택틱은 목표를 더 이상 축약할 수 없을 때까지 기다리는 대신, 각 단계마다 {lean}`Multi.refl`로 목표를 풀어 보려 합니다. 물론 요점은 {lean}`loop`가 정규화되지 않는다는 것이므로, 예전 {tactic}`normalize` 택틱은 그 항을 영원히 축약하며 무한 루프에 빠져 버릴 것입니다!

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

다음으로 {tactic}`reduce`를 사용하여, ∅ 저장소에서 시작하면 {lean}`loop`가 `!(loc 0) unit`으로 진행함을 보입니다.

```lean
theorem loop_steps_to_loop_fun :
  loop / [] ⟶*  <{ (! (loc 0)) unit }> / [<{ [R := loc 0] loop_fun }>] := by
    reduce using StlcRefEval
```

마지막으로, 뒤의 식이 두 단계 만에 자기 자신으로 축약됨을 보입니다!

```lean
theorem loop_fun_step_self :
  <{ (! (loc 0)) unit }> / [<{ [R := loc 0] loop_fun }>] ⟶+
  <{ (! (loc 0)) unit }> / [<{ [R := loc 0] loop_fun }>] := by
    apply StepClosure.step; solve_by_elim using StlcRefEval
    apply StepClosure.one; solve_by_elim using StlcRefEval
```

:::::full
::::exercise (rating := 4) (name := "factorial_ref")
위의 아이디어를 사용하여 참조를 갖춘 STLC로 팩토리얼 함수를 구현하세요. (그것이 정말 팩토리얼처럼 동작한다는 것을 형식적으로 증명할 필요는 없습니다. 아래 예제를 완성해서, 인자 `4`에 적용했을 때 올바른 결과가 나오는지만 확인하세요.)

```lean
def factorial : Tm :=
  solution!(
    <{(λR : (Ref (Nat → Nat) ).
            (R := (λX : Nat. if0 X then 1 else (X * ( (!R) (pred X) ) ))); !R  )
      (ref (λX : Nat. X)) }>)

theorem factorial_type : <{ ∅ / [] ⊢ factorial ⦂ (Nat → Nat) }> := by
  solution!
    apply_rules using StlcRefTyping
```

:::autogradedHole factorial
:::

:::gradeTheorem "3" factorial_type
:::

정의가 올바르다면 아래 예제를 완성할 수 있을 것입니다. 증인을 제시하고 나면, 증명은 `reduce` 택틱을 써서 완전히 자동으로 이루어질 것입니다.

```lean
theorem factorial_4 : ∃ (ρ : Store), <{ factorial 4 }> / [] ⟶* .const 24 / ρ := by
  solution!
    exists [<{ λX : Nat. if0 X then 1 else (X * ((!(loc 0)) (pred X))) }>]
    reduce using StlcRefEval
```

:::gradeTheorem "1" factorial_4
:::
::::
:::::

::::dev "Mike Hicks (mwhicks1)" PotentialImprovement
We develop a fixed-point combinator in terms of references to make
the connection to iteration even more plain. Here is an example
in OCaml that we could flesh out (or make into an exercise) as
our lambda-calc with references:
```display
let fixnat f =
  let r = ref (fun x -> 0) in
  let c = f (fun x -> !r x) in
  r := c;
  c
;;

let fact' f n =
  if n = 0 then 1
  else n * (f (n-1))
;;

let fact = fixnat fact'
;;
```
::::

```lean
end RefsAndNontermination
```

# 참조와 서브타이핑

:::terse
How does subtyping interact with mutable references? Making `Ref`
covariant, the way the result of an arrow type is, turns out to be
unsound: it lets a write through one view of a location violate
what another view assumes about its contents.
:::

::::full
객체 지향 언어에서 흔히 볼 수 있는, {ref "Sub"}[서브타이핑]을 갖춘 타입 시스템에는 참조가 어떻게 들어맞을까요?
::::

## 서브타이핑 돌아보기

::::full
지금까지 타입 `τ`의 문법은 `Nat`, `Unit`, 화살표 타입, 참조 타입으로 이루어져 있었음을 떠올려 봅시다. 여기에 기본 타입을 하나 더 추가해 문법을 확장합니다. 바로 서브타입 관계의 최대 원소인 `⊤`입니다.
::::

```bnf
τ ::= "..." ("나머지 형태는 그대로")
    | "⊤" ;
```

::::full
({ref "Sub"}[서브타이핑] 장에서 본) 포섭 규칙을 떠올려 봅시다. 이 규칙 덕분에 항을 그 항에 대해 유도된 타입의 슈퍼타입으로도 쓸 수 있습니다.
::::

```display +centered
Γ ⊢ t₁ ⦂ τ₁
 τ₁ <: τ₂
-----------  (sub)
Γ ⊢ t₁ ⦂ τ₂
```

::::full
이 타입 `τ`들에 대한 서브타이핑 규칙도 떠올려 봅시다. 반사성과 추이성, `⊤`에 대한 규칙, 그리고 화살표 타입에 대한 규칙이 있는데, 화살표 타입 규칙은 인자 타입에 대해서는 반변이고 결과 타입에 대해서는 공변입니다.
::::

```display +centered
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
```

## 참조 타입의 서브타이핑

`Ref τ`에 대한 서브타이핑 규칙은 무엇이어야 할까요? 그럴듯한 추측은 `Ref`를 공변으로 다루는 것입니다.

```display +centered
    τ <: τ'
---------------  (ref_co_wrong)
Ref τ <: Ref τ'
```

::::full
즉 두 참조 타입의 내용물 타입이 서브타입 관계에 있으면 참조 타입끼리도 서브타입 관계에 있다는 것입니다. 직관적으로 보이기는 하지만, 이 규칙은 건전하지 않습니다. 그 까닭을 알아보기 위해 `Ref ⊤ → ⊤ → Unit` 타입을 가지는 다음 함수를 생각해 봅시다.
::::

```display
λx:Ref ⊤. λy:⊤. x := y
```

::::full
이제 이 함수를 사용하는 프로그램을 생각해 봅시다.
::::

```display
let f:Ref ⊤ → ⊤ → Unit = λx:Ref ⊤. λy:⊤. x := y in
let x:Ref (Unit → Unit) = ref (λx:Unit. x) in
f x 1
```

::::terse
This program typechecks and behaves safely, evaluating to `Unit`.
What about the following program?
::::

::::full
이 프로그램은 타입 검사를 통과합니다. 항 `ref (λx:Unit. x)`는 `Ref (Unit → Unit)` 타입을 가지고, 규칙 `ref_co_wrong`에 따라 이를 `Ref ⊤`의 서브타입으로 다룰 수 있으므로, 호출 `f x`는 타입이 올바릅니다. 이 프로그램은 (유닛 값을 내며) 안전하게 평가되기는 하지만 어딘가 수상합니다. 참조를 함수로 초기화해 놓고는 거기에 숫자를 대입했기 때문입니다. 이것이 잘못될 수 있을까요? 그렇습니다. 프로그램을 다음과 같이 확장해 보면 알 수 있습니다.
::::

```display
let f:Ref ⊤ → ⊤ → Unit = λx:Ref ⊤. λy:⊤. x := y in
let x:Ref (Unit → Unit) = ref (λx:Unit. x) in
f x 1;
!x ()
```

::::terse
This program also typechecks, but gets stuck when evaluated: the
assignment overwrites `x`'s contents with the number `1`, so `!x ()`
ends up trying to call `1` as if it were a function.
::::

::::full
이 프로그램도 타입 검사를 통과합니다. 변수 `x`는 `Ref (Unit → Unit)` 타입을 가지므로 `!x`는 `Unit`을 받는 함수이고, 따라서 `!x ()`는 타입 검사를 통과하며 프로그램 전체는 `Unit` 타입을 가집니다. 하지만 이 프로그램은 평가 도중에 막혀 버립니다. 바로 윗줄의 대입 때문에 `x`가 가리키는 위치에 든 값이 함수가 아니라 숫자 `1`이기 때문입니다!

무슨 일이 일어난 걸까요?

이렇게 생각해 보면 좋습니다. 규칙 `(ref_co_wrong)`은 위치를 _읽는_ 문맥에서만 건전합니다. `Ref ⊤`를 기대하는 문맥에서 `Ref Nat` 타입의 위치를 역참조하는 것은 안전합니다. 그 저장 공간을 역참조하면 `Nat`이 나오고, 이것은 (서브타이핑에 의해) `⊤`가 필요한 곳 어디에서나 쓸 수 있기 때문입니다. 우리 예제에서 일어난 일은 이 규칙을 위치에 _쓰는_ 문맥에서 적용했다는 것입니다. 대입은 타이핑 유도의 다른 곳에서 같은 위치의 타입에 대해 세운 가정을 깨뜨릴 수 있습니다. 유도의 한 지점(`f x 1` 호출)에서는 그 위치의 타입을 `Ref Nat <: Ref ⊤`로 다루지만, 다른 지점에서는 `Ref (Nat → Nat) <: Ref ⊤`로 다룹니다. 문제는 `f`가 자기 가정에 따라 행동하여 그 위치에 내용물을 써 넣고, 그 때문에 프로그램의 다른 지점에서 세운 가정이 깨진다는 것입니다.
::::

해결책은 참조에 대한 서브타이핑 규칙을 _무공변(invariant)_으로 바꾸는 것입니다.

```display +centered
    τ₁ = τ₂
----------------  (ref)
Ref τ₁ <: Ref τ₂
```

## 읽기 전용 참조

무공변 규칙은 문제가 되는 우리 프로그램을 막아 주지만, `Ref Nat`이 `Ref ⊤`의 서브타입이 아니기 때문에 `(λx:Ref ⊤. !x) (ref 1)` 같은 안전한 프로그램까지 막아 버립니다. _읽기 전용_ 참조를 위한 타입을 하나 더 도입하면 잃어버린 표현력을 어느 정도 되찾을 수 있습니다. 이 타입을 `RefRO τ`로 적습니다.

::::full
이상한 해결책처럼 보일 수도 있습니다. 참조의 요점이 바로 값을 바꾸는 데 있는데, 쓸 수 없는 참조가 왜 필요할까요? 그 이유는 참조를 읽기만 하는 코드에 대해서는 서브타이핑(공변) 다형성을 얻으면서도, 다른 문맥에서는 여전히 참조에 쓸 수 있게 하기 위해서입니다. C에서 함수 매개변수에 `const T*` 타입을 주거나 Rust에서 `&T` 타입을 주는 것도 같은 생각입니다. 피호출자 쪽에서는 데이터를 읽는 것만 허용되지만, 호출자는 (호출이 반환되면) 그 객체에 대한 모든 권한을 그대로 유지합니다.
::::

읽기 전용 참조를 지원하려면 시스템을 세 군데 바꾸어야 합니다.

::::full
첫째, `!t`에 대한 타이핑 규칙을 바꾸어 `t`가 `Ref τ` 대신 `RefRO τ` 타입을 가지도록 요구합니다. 다른 참조 타이핑 규칙은 그대로입니다.
::::

```display +centered
Γ ⊢ t₁ ⦂ RefRO τ₁
-----------------  (derefRO)
Γ ⊢ !t₁ ⦂ τ₁
```

::::full
둘째, 모든 참조는 읽기 전용 참조이기도 하다는 서브타이핑 규칙을 추가합니다.
::::

```display +centered
----------------  (refRO_of_ref)
Ref τ <: RefRO τ
```

::::full
셋째, 읽기 전용 참조는 읽히기만 하므로, `RefRO`를 공변으로 만드는 서브타이핑 규칙을 추가합니다.
::::

```display +centered
      τ₁ <: τ₂
--------------------  (refRO)
RefRO τ₁ <: RefRO τ₂
```

이제 앞의 안전한 프로그램이 타입 검사를 통과합니다. `Ref ⊤` 대신 `RefRO ⊤`를 통해 읽으면 됩니다.

```display
-- (λx:Ref ⊤. !x) (ref 1) 타입이 잘못됨
(λx:RefRO ⊤. !x) (ref 1) -- 문제없음!
```

::::full
인자 `ref 1`은 `Ref Nat` 타입을 가집니다. 규칙 `refRO_of_ref`에 의해 `Ref Nat <: RefRO Nat`이고, 규칙 `refRO`와 추이성에 의해 `RefRO Nat <: RefRO ⊤`이므로, 이 적용은 포섭에 의해 타입 검사를 통과합니다. 그러면 본문 `!x`는 새 규칙 `derefRO`에 의해 타입 검사를 통과합니다.
::::

::::full
위에서 설명한 관용구를 좀 더 현실적인 예로 보여 드리겠습니다. {ref "Sub"}[서브타이핑] 장의 `Person`/`Student` 레코드를 다시 사용하며, 여기서 `Student <: Person`입니다.
::::

```display
let bob: Ref Student = ... in
let age: RefRO Person → Nat = λp:RefRO Person. (!p).age in
let x:Nat = age bob in
bob.gpa := 2
```

::::full
적용 `age bob`이 타입 검사를 통과하는 것은, 이 적용이 요구하는 `bob : RefRO Person`을 포섭으로 증명할 수 있기 때문입니다. 서브타이핑 규칙 `refRO_of_ref`에 의해 `Ref Student <: RefRO Student`이고, `Student <: Person`이므로 규칙 `refRO`에 의해 `RefRO Student <: RefRO Person`입니다. 추이성에 의해 `Ref Student <: RefRO Person`입니다. 결정적으로, 이 적용은 호출 뒤의 `bob`의 타이핑에 영향을 주지 않습니다. 여전히 `Ref Student` 타입을 가지므로 `bob`을 통해 `gpa`에 대입할 수 있습니다. 만약 그 타입이 `Ref Student`가 아니라 `RefRO Person`이었다면 이렇게 할 수 없었을 것입니다.
::::

:::::full
::::exercise (rating := 2) (name := "refro_soundness_informal") (optional := true) (manual := true)
`RefRO`를 추가한 확장이 왜 건전한지 비형식적으로 논증하세요. `Progress`에 필요하고 `Preservation`이 보존해야 하는, 저장소 타이핑에 대한 불변식은 무엇일까요?

:::solution
The store-typing invariant does not need to change at all. Recall
that a store `ρ` is well typed with respect to a store typing `δ` —
written `δ ⊢ ρ` — when every location `l` satisfies
`∅ / δ ⊢ ρ[l] ⦂ δ[l]` under the (now subtyping-enriched) typing
relation `⊢`. Because `⊢` already includes the rule of subsumption,
this already says that `ρ[l]` has *at least* type `δ[l]` — exactly
the same definition used before subtyping was added.

`progress` only needs `δ ⊢ ρ` to guarantee that whenever a derivation
bottoms out at `loc l`, `l` is actually a valid index into `ρ`, so
that `!(loc l)` and `loc l := v` can always take a step. Adding
`RefRO` does not change which terms elaborate to a `loc l` in the
first place, so this part of the argument is untouched.

Preservation is where the real argument is needed, for the new
`derefRO` case. Any derivation of `t ⦂ RefRO τ` for a `t` that reduces
to `loc l` must, by induction on the derivation, bottom out at
`loc l ⦂ Ref δ[l]` — the only rule that directly types a location —
followed by `refRO_of_ref` and then some number of `refRO`/`trans`
steps. Each `refRO` step only *widens* the type, so the net effect is
`δ[l] <: τ`. Since `ρ` is well typed, `ρ[l]` has type `δ[l]`, and
`δ[l] <: τ` lets subsumption give `ρ[l]` type `τ` as well — exactly
what `derefRO` needs. Because `Ref` itself stays invariant, the
`assign` case is untouched: whatever is written at `loc l` still has
(exactly) type `δ[l]`, so `δ ⊢ ρ` continues to hold after the step.
:::

:::grade
`GRADE_MANUAL 2: refro_soundness_informal`
:::
::::
:::::

:::::full
::::exercise (rating := 3) (name := "refwo_design") (optional := true) (manual := true)
이와 쌍대인 _쓰기 전용_ 참조 타입 `RefWO τ`를 추가했다고 해 봅시다. 이 타입은 대입은 허용하지만 역참조는 허용하지 않습니다.

1. `RefWO` 자체에 대한 서브타이핑 규칙은 무엇이어야 할까요?
2. `Ref`와 `RefWO`를 잇는 서브타이핑 규칙은 무엇이어야 하며, 대입에 대한 타이핑 규칙은 어떻게 바뀌어야 할까요?
3. 이 새 규칙들을 사용하면 타입 검사를 통과하지만 이 규칙들이 없으면 통과하지 못하는 예제 프로그램을 제시하세요.
4. 이 새 규칙들이 왜 건전한지 비형식적으로 논증하세요.

:::solution
1. A write-only reference is used only to accept values, so it should
be _contravariant_: a reference that accepts at least `τ₁`-typed
writes can safely be treated as one that only ever accepts
narrower `τ₂`-typed writes, whenever `τ₂ <: τ₁`.

```display +centered
      τ₂ <: τ₁
--------------------  (refWO)
RefWO τ₁ <: RefWO τ₂
```

2. Every reference is also a write-only reference:

```display +centered
----------------  (refWO_of_ref)
Ref τ <: RefWO τ
```

The typing rule for assignment now requires `t₁` to have
type `RefWO τ₂` instead of `Ref τ₂` (mirroring how `!t` came to
require `RefRO τ`):

```display +centered
Γ ⊢ t₁ ⦂ RefWO τ₂
Γ ⊢ t₂ ⦂ τ₂
-------------------  (assignWO)
Γ ⊢ t₁ := t₂ ⦂ Unit
```

3. Without `RefWO`, the only way to type an assignment is to use a
reference's exact `Ref` type. With `RefWO` it is more expressive.
For example:

```display
let f:RefWO Nat → Unit = λx:RefWO Nat. x := 5 in
let r:Ref ⊤ = ref (λz:Unit. z) in
f r
```

Typing `r`'s initial value `λz:Unit. z` at `⊤` (by subsumption,
since `Unit → Unit <: ⊤`) before applying the `ref` rule gives
`r ⦂ Ref ⊤`. Then `Ref ⊤ <: RefWO ⊤` by `refWO_of_ref`, and
`RefWO ⊤ <: RefWO Nat` by `refWO` (since `Nat <: ⊤`), so `r`
typechecks as `f`'s argument, and the function writes
`5` into the location. This call would not have been allowed
before, i.e., in which `f` is typed as `Ref Nat → Unit`, the
invariant (ref) rule would _not_ allow `Ref ⊤ <: Ref Nat`.

What stops us from also reading back through `r`, after the assignment
by `f`, and hitting the same problem as before?
`r` has one static type fixed when it was constructed — individual occurrences
may raise that type further by subsumption, but none can recover a narrower type
like `Ref (Nat → Nat)`. This means we cannot typecheck the problematic
program, slightly adjusted to add the `RefWO` type:

```display
let f:RefWO Nat → Unit = λx:RefWO Nat. x := 5 in
let r:Ref ⊤ = ref (λz:Unit. z) in
f r;
!r ()
```

For `!r ()` to typecheck, `r` would need some type
`RefRO (τ' → τ'')`. But the only type reachable from `r`'s fixed
`Ref ⊤` is `RefRO ⊤` (via `refRO_of_ref`), and `⊤` is not a
subtype of any arrow type, so no `refRO` step can narrow it to one.
The capability that let us write through `r` and a function-typed
read of `r` are mutually exclusive in the same scope.

4. The argument mirrors the one for `RefRO`. Following any derivation
of `t ⦂ RefWO τ` for a `t` reducing to `loc l` back to the `loc`
rule, through `refWO_of_ref` and any number of `refWO`/`trans`
steps, each `refWO` step only *narrows* the type, so the net effect
is `τ <: δ[l]`. When `assignWO` is then used to write a
`τ₂`-typed value with `τ₂ <: τ`, transitivity gives `τ₂ <: δ[l]`,
so by subsumption the value written also has type `δ[l]` — exactly
what `δ ⊢ ρ` requires at `l` after the step. Since `Ref` is
unchanged and still invariant, a location's *declared* type `δ[l]`
is never altered, only the type of the (always compatible) value
stored there, so `δ ⊢ ρ` is preserved exactly as before.
:::

:::grade
`GRADE_MANUAL 3: refwo_design`
:::
::::
:::::

## 간략한 역사

::::full
가변 위치의 서브타이핑이라는 문제에는 흥미로운 역사가 있습니다. 객체 지향 프로그래밍 언어 Eiffel의 초기 버전은 참조에 대해 잘못된 공변 서브타이핑 규칙을 가지고 있었습니다(다른 서브타이핑 오류들도 있었습니다. {citet Bib.cook1989}[] 참고).
::::

Java 프로그래밍 언어는 참조 타입의 배열에 대해 이 건전하지 않은 규칙을 적용합니다.

```display +centered
      τ₁ <: τ₂
--------------------  (array)
Array τ₁ <: Array τ₂
```

Java는 동적 검사를 넣어서 이 건전하지 않은 점을 해결합니다. 배열 내용물의 선언된 타입을 배열의 실행 시간 표현에 포함시키고, 실행 중에 배열에 대입하려는 값이 이 타입의 서브타입이 아니면 (위의 문제 있는 예제라면 바로 그런 경우일 것입니다) 그 대입을 거부하고 예외를 던집니다. 이 방식은 타입 시스템을 더 단순하게 만들지만, 그 대가로 실행 시간 오버헤드가 생기고 실패를 처리해야 하는 부담이 따릅니다.

# 추가 연습문제

:::suppressPreviousHeaderWhenTerse
:::

:::::full
::::exercise (rating := 5) (name := "garbage_collector") (optional := true)
도전 문제: 우리의 형식화를 수정하여 가비지 컬렉션에 대한 설명을 포함시키고, 그것이 만족하는 좋은 성질 가운데 증명할 만하다고 생각되는 것은 무엇이든 증명하세요.
::::
:::::

```lean
end STLCRef
```

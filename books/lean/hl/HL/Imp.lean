import SFLMeta

import LF.CustomTactics
import LF.Typeclasses

import Lean.PrettyPrinter.Delaborator
import Lean.PrettyPrinter.Parenthesizer

open Verso.Genre Manual
open SFLMeta

#doc (Manual) "Imp: 간단한 명령형 프로그램" =>
%%%
tag := "Imp"
htmlSplit := .never
file := some "Imp"
%%%

:::instructors
This chapter plus `Typeclasses` takes a little more than one
   80-minute lecture.  It could be streamlined a bit further without
   losing much, by removing (for example) the inference rules and BNF
   notations from the terse version.

   (BCP 21: ... Actually, I tried removing inference rules from the
   TERSE version; eventually decided that it makes some of the
   definitions harder to talk about.)
:::

:::dev BeforeNextRelease
Needs some WORKINCLASSes and some quizzes

LATER: Another nice challenge exercise at some point would be to add
   C-style arrays (i.e., indirect read/write).  This sets up some
   really nice challenge problems in Hoare (reasoning about arrays /
   aliasing / etc.).

SOONER: BCP 25: Maybe we should write /\ instead of && in assertions,
   to save a mismatch in the `dec_minimum` exercise in Hoare₂?

   At some point we could consider moving material from the old
   HoareLists to this chapter (and into later files, as
   appropriate).  We haven't done it yet because it's a shame to
   complicate the nice simple presentation here when it's used as the
   basis for applications like Xavier's static analysis lectures.
   Also, we now have a whole volume on real separation logic...
:::

::::full
이 장에서는 Lean을 다른 대상을 연구하는 도구로 쓰는 방법을 좀 더 본격적으로 살펴봅니다. 사례 연구로 삼을 대상은 Imp라는 _간단한 명령형 프로그래밍 언어_로, C나 Java 같은 흔히 쓰이는 주류 언어의 아주 작은 핵심 부분만을 담고 있습니다.

다음은 Imp로 작성한, 익숙한 수학 함수입니다.

```display
Z := X;
Y := 1;
while (Z ≠ 0) {
  Y := Y * Z;
  Z := Z - 1
}
```
::::

여기서는 Imp의 _구문_과 _의미론_을 정의하는 데 집중합니다. 이 권의 뒷부분에서는 _프로그램 동치_에 관한 이론을 전개하고, 명령형 프로그램에 대해 추론하는 데 널리 쓰이는 논리인 _호어 논리_를 소개합니다.

::::full
Imp는 세 층으로 나누어 쌓아 올립니다. 첫 번째 층인 _산술식과 불리언 식_의 핵심 언어는 별도의 장인 {ref "Slang"}[_Slang_]에서 다루므로, 그 장을 먼저 읽으세요. 그 장에서는 산술식(`Aexp`)과 불리언 식(`Bexp`)의 추상 구문, 재귀 _함수_와 귀납적 _관계_라는 두 가지 방식으로 정의한 평가(둘이 동치임도 증명합니다), 그리고 작은 프로그램 변환인 `optimize0plus`와 그 정확성 증명을 다룹니다. 그 장의 식에는 _변수가 없습니다_.

이 장은 거기서 이어집니다. 먼저 식에 _변수_를 더해 확장하고, 그다음에 대입, 조건문, 순차 실행, 루프로 이루어진 _명령_의 언어를 추가합니다.
::::

# 변수가 있는 식

::::full
다시 Imp를 정의하는 일로 돌아갑시다. 다음으로 할 일은 산술식과 불리언 식에 변수를 더하는 것입니다. 단순하게 하기 위해, 모든 변수는 전역 변수이고 수만 담는다고 가정하겠습니다.
::::

## 상태

:::dev PotentialImprovement
Maybe this section needs a little preface talking about "what is
   the meaning of an expression with variables?"...

LATER: (Note copied from Equiv right before the `assign_aequiv`
   exercise): Some or all of this discussion should really happen when
   states are introduced in this chapter, and the whole idea of treating states as
   an ADT should be raised there.
:::

변수를 조회해서 현재 값을 알아내야 하므로, _Logical Foundations_의 `Typeclasses` 장에 나온 전체 맵을 사용하겠습니다. _기계 상태_(또는 그냥 _상태_)는 프로그램 실행 중 어느 시점에서의 모든 변수의 현재 값을 나타냅니다.

::::full
단순하게 하기 위해, 어떤 프로그램이든 유한 개의 변수만 언급할 수 있는데도 상태는 _모든_ 변수에 대해 정의되어 있다고 가정합니다. 각 변수는 자연수를 저장하므로 상태를 문자열(변수 이름)에서 {name}`Nat`으로 가는 전체 맵으로 나타내고, 저장소의 기본값으로는 `0`을 쓰겠습니다.
::::

변수 식별자의 타입에 `Ident`라는 이름을 붙입니다. 지금은 그냥 {name}`String`일 뿐이지만, 이름을 붙여 두면 의도가 더 분명해집니다.

```lean
open scoped MyGetElem

abbrev Ident := String
abbrev State := TotalMap Ident Nat
```

## 구문

::::full
앞에서 다룬 산술식에 생성자 하나만 더 넣으면 변수를 추가할 수 있습니다. (이것은 {ref "Slang"}[Slang] 장의 변수 없는 버전을 대신하는 새로운 `Aexp`입니다.)
::::

```lean
inductive Aexp where
  | num (n : Nat)
  | id (x : Ident)                -- NEW
  | plus (a₁ a₂ : Aexp)
  | minus (a₁ a₂ : Aexp)
  | mult (a₁ a₂ : Aexp)
```

:::dev "Chris Henson (chenson2018)" PotentialImprovement
Rather than define identifiers as Ident, a more general approach is
to use a *type variable* with `DecidableEq` (as the
`Maps` chapter does), threaded through `Aexp`/`Bexp`/`Com`/`State`.  Stashed
for a future decision; the parameterized version would look like:

```
inductive Aexp (V : Type) where
  | num (n : Nat)
  | id (x : V)
  | plus (a₁ a₂ : Aexp V)
  | minus (a₁ a₂ : Aexp V)
  | mult (a₁ a₂ : Aexp V)
-- … then `Bexp V`, `Com V`, `abbrev State (V) [DecidableEq V] :=
-- TotalMap V Nat`, and `[DecidableEq V]` wherever a lookup/update is
-- performed.
```
:::

`Bexp`의 정의는 이제 새로운 {name}`Aexp`를 참조한다는 점만 빼면 바뀌지 않습니다.

```lean
inductive Bexp where
  | bool (b : Bool)
  | eq (a₁ a₂ : Aexp)
  | neq (a₁ a₂ : Aexp)
  | le (a₁ a₂ : Aexp)
  | gt (a₁ a₂ : Aexp)
  | not (b : Bexp)
  | and (b₁ b₂ : Bexp)
```

변수 이름 몇 개를 줄임 표기로 정의해 두면 예제를 읽기가 더 쉬워집니다.

```lean
abbrev W : Ident := "W"
abbrev X : Ident := "X"
abbrev Y : Ident := "Y"
abbrev Z : Ident := "Z"
```

## 표기법
%%%
tag := "imp-notations"
%%%

Imp 프로그램을 더 쉽게 읽고 쓸 수 있도록 표기법을 몇 가지 도입합니다.

::::full
관례상, 우리의 표기법은 라틴 대문자로 시작하는 식별자를 언제나 글자 그대로 Imp의 이름으로 취급합니다. 따라서 `X`, `Y`, `Z`는 Imp 변수입니다. 한편 (`a`나 `c`처럼) 라틴 소문자로 시작하는 이름은 Lean 변수로 취급하는데, {name}`Bexp` 리터럴인 `true`/`false`만은 예외입니다. Imp 프로그램 안에 Lean 변수를 쓸 수 있으면 나중에 Imp 프로그램에 관한 정리를 써야 할 때 쓸모가 있습니다. 변수가 아닌 Lean 항 `e`의 경우, `~e`라고 쓰면 `e`를 Imp 구문 안에 끼워 넣을 수 있습니다. 이 책에서 이 기능을 쓸 일은 드물며, 쓰게 되면 그때마다 짚어 드리겠습니다.
::::

::::terse
By convention, `X`, `Y`, and `Z` are Imp variables, and  `a`, `b`, and `c` are Lean
variables, with the exception of `true`/`false`. Syntax `~e` splices `e` into Imp syntax.
::::

::::details "표기법 구현: 산술식"
:::full
아래 블록들이 어떻게 맞물리는지 간단히 설명하면 다음과 같습니다.

- `declare_syntax_cat` 지시어는 Lean의 문법에 `imp_aexp`라는 새 비단말 기호를 추가합니다. 비단말 기호는 아래에서 더 추가할 것입니다.
- 각 `syntax` 지시어는 문법의 생성 규칙 하나를 정의합니다. 그중 일곱 개는 `imp_aexp` 범주 자체를 만듭니다. 처음 두 개는 수 리터럴과 식별자를 `imp_aexp`로 만들고, 다음 세 개는 (우선순위와 결합성을 정하는 표시를 달고) 더 큰 식을 만들며, 마지막 두 개는 묶기 위한 괄호와, Lean으로 되돌아가는 탈출 기호 `~`입니다. 여덟 번째인 `aexp { … }`는 Lean 자체의 `term` 범주에 속하는 생성 규칙으로, 이것 덕분에 보통의 Lean 코드 안에 Imp 식을 쓸 수 있습니다.
- 마지막으로 `macro_rules`를 써서 `imp_aexp` 비단말 기호의 각 생성 규칙을 Lean 식으로 번역합니다.
:::

```lean
/-- Arithmetic expressions of Imp -/
declare_syntax_cat imp_aexp
/-- Numeric literal -/
syntax:max num : imp_aexp
/-- `Ident` or Lean identifier -/
syntax:max ident : imp_aexp
/-- Addition -/
syntax:65 imp_aexp:65 " + " imp_aexp:66 : imp_aexp
/-- Subtraction -/
syntax:65 imp_aexp:65 " - " imp_aexp:66 : imp_aexp
/-- Multiplication -/
syntax:70 imp_aexp:70 " * " imp_aexp:71 : imp_aexp
/-- Parentheses for grouping -/
syntax:max "(" imp_aexp ")" : imp_aexp
/-- Escape to Lean -/
syntax:max "~" term:max : imp_aexp

/-- Embed an Imp arithmetic expression into a Lean term -/
syntax:80 "aexp " "{" imp_aexp "}" : term
```

:::instructors
A bare identifier is resolved by its type.
An {name}`Ident` such as {name}`X` becomes {name}`Aexp.id`,
while an {name}`Aexp` is inserted directly.
A consequence is that object-language variables must
be declared {name}`Ident` constants — as {name}`W`/{name}`X`/{name}`Y`/{name}`Z` are,
but Lean variables of type {name}`Aexp` can be referred to without antiquotation.
:::

```lean
namespace Imp.Elab

open Lean Elab Term Meta

def withSourceInfoOf {kind : Name} (ref : Syntax) (stx : TSyntax kind)
    (canonical := true) : TSyntax kind :=
  let info := SourceInfo.fromRef ref (canonical := canonical)
  ⟨stx.raw.setInfo info⟩

def isGreek (c : Char) : Bool :=
  let n := c.val.toNat
  decide (
    (0x0370 ≤ n ∧ n ≤ 0x03ff) ∨
    (0x1f00 ≤ n ∧ n ≤ 0x1fff))

inductive IdentKind where
  | object
  | metavar
  deriving BEq

def classifyIdent? (id : Lean.Ident) : Option (IdentKind × String) := do
  let Name.str .anonymous s := id.getId.eraseMacroScopes
    | failure
  if s.isEmpty || s.contains '.' then failure
  let c := s.front
  if c.isUpper then return (.object, s)
  else if c.isLower || isGreek c then return (.metavar, s)
  else failure

def mkObjectIdentFrom (ref : Syntax) (name : String) : Lean.Ident :=
  mkIdentFrom ref (Name.mkSimple name)

def elabMetavarOnlyIdent (what : String) (expectedType : Term) (x : Lean.Ident) :
    MacroM Term := do
  match classifyIdent? x with
  | some (.metavar, _) => `(($x : $expectedType))
  | some (.object, name) =>
      Macro.throwErrorAt x
        s!"no Imp {what} named `{name}`; capitalized bare names are always \
read as Imp identifiers — use a lowercase name or escape with `~` to refer to Lean name"
  | none => Macro.throwErrorAt x "invalid bare identifier"

macro_rules
  | `(aexp { $exp:imp_aexp }) => do
    let stx ← match exp with
      | `(imp_aexp| $n:num) => ``(Aexp.num $n)
      | `(imp_aexp| ~$e:term) => ``(($e : Aexp))
      | `(imp_aexp| $x:ident) =>
          match classifyIdent? x with
          | some (.object, name) =>
              let nameLit : Term := ⟨Syntax.mkStrLit name⟩
              ``(Aexp.id $nameLit)
          | some (.metavar, _) => ``(($x : Aexp))
          | none => Macro.throwErrorAt x "invalid bare identifier"
      | `(imp_aexp| $a + $b) => ``(Aexp.plus (aexp {$a}) (aexp {$b}))
      | `(imp_aexp| $a - $b) => ``(Aexp.minus (aexp {$a}) (aexp {$b}))
      | `(imp_aexp| $a * $b) => ``(Aexp.mult (aexp {$a}) (aexp {$b}))
      | `(imp_aexp| ($a)) => ``(aexp {$a})
      | _ => Lean.Macro.throwUnsupported
    return withSourceInfoOf exp stx

end Imp.Elab
```
::::

:::instructors
The literals `true`/`false` are accepted through the bare-identifier form
(`syntax:max ident : imp_bexp`) and turned into {name}`Bexp.bool` by the macro
below. Any other bare identifier is inserted as a Lean {name}`Bexp`.
We take this route rather than
declaring `true`/`false` as symbols: as reserved keywords they would break
ordinary Lean uses of `true`/`false`, and as non-reserved symbols they would
clash with the bare-identifier form of `imp_aexp`.
:::

::::details "표기법 구현: 불리언 식"
```lean
/-- Boolean expressions of Imp -/
declare_syntax_cat imp_bexp
/-- Boolean literal (`true` or `false`) and Lean identifier -/
syntax:max ident : imp_bexp
/-- Equality of arithmetic expressions -/
syntax:50 imp_aexp:51 " = " imp_aexp:51 : imp_bexp
/-- Disequality of arithmetic expressions -/
syntax:50 imp_aexp:51 " ≠ " imp_aexp:51 : imp_bexp
/-- Less than or equal -/
syntax:50 imp_aexp:51 " ≤ " imp_aexp:51 : imp_bexp
/-- Greater than -/
syntax:50 imp_aexp:51 " > " imp_aexp:51 : imp_bexp
/-- Boolean negation -/
syntax:70 "¬ " imp_bexp:70 : imp_bexp
/-- Boolean conjunction (right associative) -/
syntax:35 imp_bexp:36 " ∧ " imp_bexp:35 : imp_bexp
/-- Parentheses for grouping -/
syntax:max "(" imp_bexp ")" : imp_bexp
/-- Escape to Lean -/
syntax:max "~" term:max : imp_bexp

/-- Embed an Imp boolean expression into a Lean term -/
syntax:80 "bexp " "{" imp_bexp "}" : term
```
::::

::::details "표기법 구현: 불리언 식, 매크로 규칙"
```lean
namespace Imp.Elab

open Lean

macro_rules
  | `(bexp { $exp:imp_bexp }) => do
    let stx ← match exp with
      | `(imp_bexp| true) => ``(Bexp.bool true)
      | `(imp_bexp| false) => ``(Bexp.bool false)
      | `(imp_bexp| $x:ident) => do elabMetavarOnlyIdent "boolean" (← ``(Bexp)) x
      | `(imp_bexp| ~$e:term) => ``(($e : Bexp))
      | `(imp_bexp| $a:imp_aexp = $b:imp_aexp) => ``(Bexp.eq (aexp {$a}) (aexp {$b}))
      | `(imp_bexp| $a:imp_aexp ≠ $b:imp_aexp) => ``(Bexp.neq (aexp {$a}) (aexp {$b}))
      | `(imp_bexp| $a:imp_aexp ≤ $b:imp_aexp) => ``(Bexp.le (aexp {$a}) (aexp {$b}))
      | `(imp_bexp| $a:imp_aexp > $b:imp_aexp) => ``(Bexp.gt (aexp {$a}) (aexp {$b}))
      | `(imp_bexp| ¬ $b:imp_bexp) => ``(Bexp.not (bexp {$b}))
      | `(imp_bexp| $b₁:imp_bexp ∧ $b₂:imp_bexp) => ``(Bexp.and (bexp {$b₁}) (bexp {$b₂}))
      | `(imp_bexp| ($b:imp_bexp)) => ``(bexp {$b})
      | _ => Macro.throwUnsupported
    return withSourceInfoOf exp stx

end Imp.Elab
```
::::

```lean
#check aexp { 3 + (X * 2) }
#check bexp { true ∧ ¬(X ≤ 4) }
#check fun x:Aexp => aexp { 3 + x }
#check fun x:Aexp => aexp { 3 + ~(Aexp.mult x x) }
```

::::details "표기법 구현: 식을 다시 출력하기"
:::full
여기서는 {name}`Aexp`와 {name}`Bexp`를 위한 _역정교화기_(delaborator)를 한 벌 작성합니다. 역정교화기는 `macro_rules`의 반대쯤 되는 것으로, _정교화_(elaboration)를 거친 항을 사용자에게 다시 보기 좋게 출력하는 데 쓰입니다.
:::

```lean
namespace Imp.Delab

open Lean PrettyPrinter Delaborator SubExpr Parenthesizer Imp.Elab

@[category_parenthesizer imp_aexp]
def imp_aexp.parenthesizer : CategoryParenthesizer := fun prec => do
  maybeParenthesize `imp_aexp true wrapParens prec <|
    parenthesizeCategoryCore `imp_aexp prec
where
  wrapParens (stx : Syntax) : Syntax := Unhygienic.run do
    let stxInfo := SourceInfo.fromRef stx
    let stx := stx.setInfo .none
    let pstx ← `(imp_aexp| ($(⟨stx⟩)))
    return pstx.raw.setInfo stxInfo

@[category_parenthesizer imp_bexp]
def imp_bexp.parenthesizer : CategoryParenthesizer := fun prec => do
  Parenthesizer.maybeParenthesize `imp_bexp true wrapParens prec <|
    Parenthesizer.parenthesizeCategoryCore `imp_bexp prec
where
  wrapParens (stx : Syntax) : Syntax := Unhygienic.run do
    let stxInfo := SourceInfo.fromRef stx
    let stx := stx.setInfo .none
    let pstx ← `(imp_bexp| ($(⟨stx⟩)))
    return pstx.raw.setInfo stxInfo

/--
Recognizes a term as being an `aexp { ... }` expression.
-/
def getAexp (stx : Term) : TSyntax `imp_aexp :=
  withSourceInfoOf (canonical := false) stx <| Unhygienic.run do
    match stx with
    | `(aexp { $e:imp_aexp }) => return e
    | `($id:ident) =>
        match classifyIdent? id with
        | some (.metavar, _) => `(imp_aexp| $id:ident)
        | _ => `(imp_aexp| ~$stx)
    | _ => `(imp_aexp| ~$stx)

@[app_unexpander Aexp.num]
private def Aexp.unexpandNum : Unexpander
  | `($_ $n:num) => `(aexp { $n:num })
  | _ => throw ()

@[app_unexpander Aexp.id]
private def Aexp.unexpandId : Unexpander
  | `($_ $s:str) => do
      let id := mkObjectIdentFrom s.raw s.getString
      match classifyIdent? id with
      | some (.object, _) => `(aexp { $id:ident })
      | _ => throw ()
  | _ => throw ()

@[app_unexpander Aexp.plus]
private def Aexp.unexpandPlus : Unexpander
  | `($_ $a $b) => `(aexp { $(getAexp a) + $(getAexp b) })
  | _ => throw ()

@[app_unexpander Aexp.minus]
private def Aexp.unexpandMinus : Unexpander
  | `($_ $a $b) => `(aexp { $(getAexp a) - $(getAexp b) })
  | _ => throw ()

@[app_unexpander Aexp.mult]
private def Aexp.unexpandMult : Unexpander
  | `($_ $a $b) => `(aexp { $(getAexp a) * $(getAexp b) })
  | _ => throw ()

/--
Recognizes a term as being an `bexp { ... }` expression.
-/
def getBexp (stx : Term) : TSyntax `imp_bexp :=
  withSourceInfoOf (canonical := false) stx <| Unhygienic.run do
    match stx with
    | `(bexp { $e:imp_bexp }) => return e
    | `($id:ident) =>
        match classifyIdent? id with
        | some (.metavar, _) => `(imp_bexp| $id:ident)
        | _ => `(imp_bexp| ~$stx)
    | _ => `(imp_bexp| ~$stx)

/--
Delaborator for `Bexp.bool`. This is needed since we want to be sure we are
matching on the actual `true`/`false` expressions, rather than matching on the
delaborated identifiers `true`/`false` (which might not be accurate).
-/
@[app_delab Bexp.bool]
private def BExp.delabBool : Delab := whenPPOption getPPNotation do
  let e ← getExpr
  guard <| e.isAppOfArity ``Bexp.bool 1
  match_expr e.appArg! with
  | true => `(bexp { $(mkIdent `true):ident })
  | false => `(bexp { $(mkIdent `false):ident })
  | _ => failure

@[app_unexpander Bexp.eq]
private def Bexp.unexpandEq : Unexpander
  | `($_ $a $b) => `(bexp { $(getAexp a):imp_aexp = $(getAexp b):imp_aexp })
  | _ => throw ()

@[app_unexpander Bexp.neq]
private def Bexp.unexpandNeq : Unexpander
  | `($_ $a $b) => `(bexp { $(getAexp a):imp_aexp ≠ $(getAexp b):imp_aexp })
  | _ => throw ()

@[app_unexpander Bexp.le]
private def Bexp.unexpandLe : Unexpander
  | `($_ $a $b) => `(bexp { $(getAexp a):imp_aexp ≤ $(getAexp b):imp_aexp })
  | _ => throw ()

@[app_unexpander Bexp.gt]
private def Bexp.unexpandGt : Unexpander
  | `($_ $a $b) => `(bexp { $(getAexp a):imp_aexp > $(getAexp b):imp_aexp })
  | _ => throw ()

@[app_unexpander Bexp.not]
private def Bexp.unexpandNot : Unexpander
  | `($_ $a) => `(bexp { ¬ $(getBexp a):imp_bexp })
  | _ => throw ()

@[app_unexpander Bexp.and]
private def Bexp.unexpandAnd : Unexpander
  | `($_ $a $b) => `(bexp { $(getBexp a):imp_bexp ∧ $(getBexp b):imp_bexp })
  | _ => throw ()

end Imp.Delab
```
::::

:::ignore
```lean -show -keep

def a₁ : Aexp := aexp { X + 1 }
def a₂ : Aexp := aexp { a₁ * 5 }

/-- info: aexp {1 * (2 + 3)} : Aexp -/
#guard_msgs in #check aexp { 1 * (2 + 3) }
/-- info: aexp {(1 + 2) * 3} : Aexp -/
#guard_msgs in #check aexp { (1 + 2) * 3 }
/-- info: aexp {X + a₁} : Aexp -/
#guard_msgs in #check aexp { X + a₁ }

def b₁ := bexp { true ∧ ¬(X ≤ 4) }
def b₂ := bexp { b₁ ∧ (¬ (X ≤ (4 + 2))) }

/-- info: bexp {1 = X} : Bexp -/
#guard_msgs in #check bexp { 1 = X }
/-- info: bexp {1 ≠ X} : Bexp -/
#guard_msgs in #check bexp { 1 ≠ X }
/-- info: bexp {1 ≤ X} : Bexp -/
#guard_msgs in #check bexp { 1 ≤ X }
/-- info: bexp {1 > X} : Bexp -/
#guard_msgs in #check bexp { 1 > X }
/-- info: bexp {¬ true} : Bexp -/
#guard_msgs in #check bexp { ¬ true }
/-- info: bexp {true ∧ false} : Bexp -/
#guard_msgs in #check bexp { true ∧ false }

/-- info: bexp {b₁ ∧ b₂ ∧ a₁ + a₂ = a₂ + 1} : Bexp -/
#guard_msgs in #check bexp { b₁ ∧ b₂ ∧ (a₁ + a₂) = (a₂ + 1) }

```
:::

::::full
식을 보기 좋게 출력한 결과가 원래 형태와 정확히 일치하지 않을 수도 있습니다. 예를 들어 `aexp { 3 + (X * 2) }`에서 `X * 2`를 둘러싼 괄호는 출력되지 않는데, 이 괄호가 불필요하다는 것을 괄호 삽입기(parenthesizer)가 알고 있기 때문입니다.
::::

```lean
/-- info: aexp {3 + X * 2} : Aexp -/
#guard_msgs in
#check aexp { 3 + (X * 2) }

/-- info: bexp {true ∧ ¬ (X ≤ 4)} : Bexp -/
#guard_msgs in
#check bexp { true ∧ ¬(X ≤ 4) }
```

## 평가

::::full
이제 산술 평가기와 불리언 평가기를 확장해서, 상태 `st`를 추가 인자로 받아 변수를 처리하게 해야 합니다. 변수는 Logical Foundations 책의 `Typeclasses` 장에 나온 맵 인덱싱 표기법 `st[x]`로 상태에서 조회합니다. 이 표기법이 동작하도록 앞에서 `open scoped MyGetElem`을 썼는데, 이렇게 하면 모듈에서 표기법처럼 스코프가 한정된 항목만 열립니다.
::::

:::terse
Now we need to add an `st` parameter to both evaluation functions:
:::

```lean
def Aexp.eval (st : State) (a : Aexp) : Nat :=
  match a with
  | num   n     =>  n
  | id    x     =>  st[x]                    -- NEW
  | plus  a₁ a₂ =>  a₁.eval st + a₂.eval st
  | minus a₁ a₂ =>  a₁.eval st - a₂.eval st
  | mult  a₁ a₂ =>  a₁.eval st * a₂.eval st

def Bexp.eval (st : State) (b : Bexp) : Bool :=
  match b with
  | bool b      =>  b
  | eq   a₁ a₂  =>  a₁.eval st == a₂.eval st
  | neq  a₁ a₂  =>  a₁.eval st != a₂.eval st
  | le   a₁ a₂  =>  a₁.eval st ≤  a₂.eval st
  | gt   a₁ a₂  =>  a₁.eval st >  a₂.eval st
  | not  b₁     =>  !b₁.eval st
  | and  b₁ b₂  =>  b₁.eval st && b₂.eval st

@[simp] theorem Aexp.eval_num (st : State) (n : Nat) :
    (num n).eval st = n := by rfl
@[simp] theorem Aexp.eval_id (st : State) (x : Ident) :
    (Aexp.id x).eval st = st[x] := by rfl
@[simp] theorem Aexp.eval_plus (st : State) (a₁ a₂ : Aexp) :
    (plus a₁ a₂).eval st = a₁.eval st + a₂.eval st := by rfl
@[simp] theorem Aexp.eval_minus (st : State) (a₁ a₂ : Aexp) :
    (minus a₁ a₂).eval st = a₁.eval st - a₂.eval st := by rfl
@[simp] theorem Aexp.eval_mult (st : State) (a₁ a₂ : Aexp) :
    (mult a₁ a₂).eval st = a₁.eval st * a₂.eval st := by rfl

@[simp] theorem Bexp.eval_bool (st : State) (b : Bool) :
    (bool b).eval st = b := by rfl
@[simp] theorem Bexp.eval_eq (st : State) (a₁ a₂ : Aexp) :
    (eq a₁ a₂).eval st = (a₁.eval st == a₂.eval st) := by rfl
@[simp] theorem Bexp.eval_neq (st : State) (a₁ a₂ : Aexp) :
    (neq a₁ a₂).eval st = (a₁.eval st != a₂.eval st) := by rfl
@[simp] theorem Bexp.eval_le (st : State) (a₁ a₂ : Aexp) :
    (le a₁ a₂).eval st = (a₁.eval st ≤ a₂.eval st : Bool) := by rfl
@[simp] theorem Bexp.eval_gt (st : State) (a₁ a₂ : Aexp) :
    (gt a₁ a₂).eval st = (a₁.eval st > a₂.eval st : Bool) := by rfl
@[simp] theorem Bexp.eval_not (st : State) (b : Bexp) :
    (not b).eval st = !b.eval st := by rfl
@[simp] theorem Bexp.eval_and (st : State) (b₁ b₂ : Bexp) :
    (and b₁ b₂).eval st = (b₁.eval st && b₂.eval st) := by rfl
```

상태에도 전체 맵의 표기법(`x →ₜ v` 등)을 그대로 씁니다.

```lean
example : aexp { 3 + (X * 2) }.eval (X →ₜ 5) = 13 := by rfl

example : aexp { Z + (X * Y) }.eval (X →ₜ 5 ; Y →ₜ 4) = 20 := by rfl

example : bexp { true ∧ ¬(X ≤ 4) }.eval (X →ₜ 5) = true := by rfl
```

# 명령

::::full
이제 Imp _명령_(또는 _문_)의 구문과 동작을 정의할 준비가 되었습니다. 비형식적으로, 명령 `c`는 다음 BNF 문법으로 기술됩니다.

```bnf
c ::= "skip"
    | x ":=" a
    | c ";" c
    | "if" "(" b ")" "{" c "}" "else" "{" c "}"
    | "while" "(" b ")" "{" c "}" ;
```

다음은 명령의 추상 구문에 대한 형식적 정의입니다.
::::

```lean
inductive Com where
  | skip
  | asgn (x : Ident) (a : Aexp)
  | seq (c₁ c₂ : Com)
  | cond (b : Bexp) (c₁ c₂ : Com)
  | whileDo (b : Bexp) (c : Com)
```

:::instructors
We don't make `skip` a reserved keyword on purpose because otherwise `skip` couldn't be used
as a name and {name}`Com.skip` would not work.
:::

::::details "표기법 구현: 명령, 매크로 규칙"
```lean
/-- Imp commands -/
declare_syntax_cat imp_com
/-- The command that does nothing (`skip`) -/
syntax:max ident : imp_com
/-- Sequencing: one command after another (right associative; min + 1 = 11) -/
syntax:80 imp_com:11 Lean.Parser.semicolonOrLinebreak ppHardSpace imp_com:min : imp_com
/-- Assignment -/
syntax:max ident ppHardSpace ":=" ppHardSpace imp_aexp : imp_com
/-- Conditional -/
syntax:max "if " "(" imp_bexp ")" ppHardSpace "{" imp_com "}" ppHardSpace "else" ppHardSpace "{" imp_com "}" : imp_com
/-- Loop -/
syntax:max "while " "(" imp_bexp ")" ppHardSpace "{" imp_com "}" : imp_com
/-- Escape to Lean -/
syntax:max "~" term:max : imp_com

/-- Include an Imp command in Lean code -/
syntax:80 "imp" ppHardSpace "{" imp_com "}" : term

namespace Com

open Lean Imp.Elab

scoped macro_rules
  | `(imp { $s }) => do
    let stx ← match s with
      | `(imp_com| skip) => ``(Com.skip)
      | `(imp_com| $x:ident) => do elabMetavarOnlyIdent "command" (← ``(Com)) x
      | `(imp_com| $c₁ ; $c₂) =>
        ``(Com.seq (imp {$c₁}) (imp {$c₂}))
      | `(imp_com| $x:ident := $a) =>
          match classifyIdent? x with
          | some (.object, name) =>
              let nameLit : Term := ⟨Syntax.mkStrLit name⟩
              ``(Com.asgn $nameLit (aexp {$a}))
          | some (.metavar, _) => ``(Com.asgn $x (aexp {$a}))
          | none => Macro.throwErrorAt x "invalid bare identifier"
      | `(imp_com| if ($b) {$c₁} else {$c₂}) =>
        ``(Com.cond (bexp {$b}) (imp {$c₁}) (imp {$c₂}))
      | `(imp_com| while ($b) {$c}) =>
        ``(Com.whileDo (bexp {$b}) (imp {$c}))
      | `(imp_com| ~$c) => `(($c : Com))
      | _ => Macro.throwUnsupported
    return withSourceInfoOf s stx

end Com

open scoped Com
```
::::

::::details "표기법 구현: 명령을 다시 출력하기"
```lean
namespace Imp.Delab
open Lean PrettyPrinter Delaborator SubExpr Imp.Elab

/--
Recognizes a term as being an `imp { ... }` expression.
-/
def getImp (stx : Term) : TSyntax `imp_com :=
  withSourceInfoOf (canonical := false) stx <| Unhygienic.run do
    match stx with
    | `(imp { $e:imp_com }) => return e
    | `($id:ident) =>
        match classifyIdent? id with
        | some (.metavar, _) => `(imp_com| $id:ident)
        | _ => `(imp_com| ~$stx)
    | _ => `(imp_com| ~$stx)

@[app_unexpander Com.skip]
def unexpandComSkip : Unexpander
  | _ => `(imp { $(mkIdent `skip):ident })

@[app_unexpander Com.asgn]
def unexpandComAsgn : Unexpander
  | `($_ $x:ident $a) => `(imp { $x:ident := $(getAexp a) })
  | `($_ $s:str $a) => do
      let id := mkObjectIdentFrom s.raw s.getString
      match classifyIdent? id with
      | some (.object, _) => `(imp { $id:ident := $(getAexp a) })
      | _ => throw ()
  | _ => throw ()

@[app_unexpander Com.seq]
def unexpandComSeq : Unexpander
  | `($_ $a $b) =>
    match a with
    | `(imp { $_ ; $_ }) =>
      -- seq 구문은 오른쪽 결합적이므로 `a`를 인용해야 합니다
      `(imp { ~$a ; $(getImp b):imp_com })
    | _ =>
      `(imp { $(getImp a):imp_com ; $(getImp b):imp_com })
  | _ => throw ()

@[app_unexpander Com.cond]
def unexpandComCond : Unexpander
  | `($_ $b $c₁ $c₂) => `(imp { if ($(getBexp b)) { $(getImp c₁) } else { $(getImp c₂) } })
  | _ => throw ()

@[app_unexpander Com.whileDo]
def unexpandComWhileDo : Unexpander
  | `($_ $b $c) => `(imp { while ($(getBexp b)) { $(getImp c) } })
  | _ => throw ()

end Imp.Delab
```
::::

:::ignore
```lean -show
section
/-- info: imp {skip} : Com -/
#guard_msgs in
#check imp { skip }

/-- info: imp {skip; if (true) {X := 1} else {X := 2}} : Com -/
#guard_msgs in
#check imp { skip; if (true) {X := 1} else {X:=2} }

variable (x : Ident) (a : Aexp)
/-- info: imp {x := a} : Com -/
#guard_msgs in
#check imp { x := a }

/-- info: imp {x := a} : Com -/
#guard_msgs in
#check imp { ~(Com.asgn x a) }

/-- info: Com.asgn (if true = true then x else x) a : Com -/
#guard_msgs in
#check imp { ~(Com.asgn (if true then x else x) a) }

/-- info: imp {if (true) {skip} else {~(Com.asgn (if true = true then x else x) a)}} : Com -/
#guard_msgs in
#check imp { if (true) { skip } else{ ~(Com.asgn (if true then x else x) a)}}

variable (b : Bexp) (c c₁ c₂ : Com)

/-- info: imp {x := a} : Com -/
#guard_msgs in
#check imp { x := a }

/-- info: imp {if (b) {c₁} else {c₂}} : Com -/
#guard_msgs in
#check imp { if (b) {c₁} else {c₂} }

/-- info: c : Com -/
#guard_msgs in
#check imp { c }

/-- info: imp {c₁; c₂} : Com -/
#guard_msgs in
#check imp {c₁;c₂}

example : (
  match imp { skip; c } with
    | imp { skip; c' } => c' -- `~c'`라고 쓸 필요가 없습니다
    | _ => imp { skip }) = c := by rfl

example : (
  match imp { X := X + 1 } with
    | imp { x := a } => (x, a)
    | _ => (X, aexp {0})) = (X, aexp {X + 1}) := by rfl

variable (b : Bool) (y : Ident)

/--
info: imp {if
    (~(Bexp.bool
        b)) {if (true) {y := ~(Aexp.num (3 + 4))} else {~(Com.asgn (if b = true then x else y) a)}} else {skip}} : Com
-/
#guard_msgs in
#check
  Com.cond (Bexp.bool b)
    (.cond (Bexp.bool true)
      (.asgn y (.num <| 3 + 4))
      (.asgn (if b then x else y) a)
    ) (.skip)

end
```
:::

::::full
예를 들어 다음은 팩토리얼 함수를 다시 형식적 정의로 쓴 것입니다. 이 명령이 종료하면 변수 `Y`에는 `X`의 초기값의 팩토리얼이 들어 있습니다. (이 장의 맨 처음에 나온 구체적인 Imp 프로그램과 비교해 보세요.)
::::

```lean
def fact_in_lean : Com := imp {
  Z := X
  Y := 1
  while (Z ≠ 0) {
    Y := Y * Z
    Z := Z - 1
  }
}
```

::::full
역정교화기를 등록해 두었으므로, 정의해 둔 프로그램을 `#print`로 살펴볼 수 있습니다. 이 명령은 저장된 정의를 같은 구문으로 보기 좋게 출력합니다(즉 역정교화합니다).
::::

```lean (name := fact_in_lean)
#print fact_in_lean
```

```leanOutput fact_in_lean
def fact_in_lean : Com :=
imp {Z := X; Y := 1; while (Z ≠ 0) {Y := Y * Z; Z := Z - 1}}
```

## 표기법 풀어 보기

표기법은 큰 그림을 파악하는 데 유용하지만, 때로는 표기법을 꺼서 파싱된 구조를 평범한 항으로 보는 것이 도움이 됩니다. 다음과 같이 (`Typeclasses` 장에서 잠깐 언급한) `set_option pp.notation false`를 쓰면 됩니다.

```lean (name := imp1)
#check imp { X := X + 1 }
```

```leanOutput imp1
imp {X := X + 1} : Com
```

```lean (name := imp2)
set_option pp.notation false in
#check imp { X := X + 1 }
```

```leanOutput imp2
Com.asgn "X" ((Aexp.id "X").plus (Aexp.num 1)) : Com
```

## 더 많은 예제

예제를 몇 개 더 보겠습니다.

:::slidebreak
:::

대입:

```lean
def plus2 : Com := imp { X := X + 2 }
def multXandYinZ : Com := imp { Z := X * Y }
```

:::slidebreak
:::

루프:

```lean
def subtract_slowly_body : Com := imp {
  Z := Z - 1;
  X := X - 1
}

def subtract_slowly : Com := imp {
  while (X ≠ 0) {
    subtract_slowly_body
  }
}

def subtract_3_from_5_slowly : Com := imp {
  X := 3;
  Z := 5;
  subtract_slowly
}
```

:::slidebreak
:::

무한 루프:

```lean
def loop : Com := imp { while (true) { skip } }
```

:::hide
```
/- Exponentiation: -/
def exp_body : Com := imp {
  Z := Z * X;
  Y := Y - 1
}
def pexp : Com := imp {
  while (Y ≠ 0) {
    exp_body
  }
}
/- (Note that `pexp` should be run in a state where `Z` is `1`.) -/
```
:::

# 명령 평가하기

::::full
다음으로 Imp 명령을 평가한다는 것이 무슨 뜻인지 정의해야 합니다. 그런데 `while` 루프가 반드시 종료하지는 않는다는 사실 때문에 평가 함수를 정의하기가 까다롭습니다.
::::

## 함수로서의 평가 (실패한 시도)

:::dev PotentialImprovement
In SmallStep we need to package the state and command into a pair,
   so that we can talk about normal forms and such. Probably we should do it
   here too, for consistency. (Won't change much except the type
   declarations, but we'll need to add a comment why we wrote them this
   way.)
:::

좀 더 전통적인 언어였다면 평가 함수를 다음과 같이 정의할 수 있을 것입니다.

```lean -keep +error (name := eval_fail)
def Com.eval (st : State) (c : Com) : State :=
  match c with
  | imp {skip} => st
  | imp {x := a} => (x →ₜ a.eval st ; st)
  | imp {c₁; c₂} =>
      let st' := eval st c₁
      eval st' c₂
  | imp {if (b) {c₁} else {c₂}} =>
      if b.eval st then eval st c₁
      else eval st c₂
  | imp {while (b) {c}} =>
      if b.eval st then eval st (imp { c; while (b) {c}})
      --                ^-- 감소 인자가 없는 재귀 호출
      else st
```

```leanOutput eval_fail
fail to show termination for
  Com.eval
with errors
failed to infer structural recursion:
Cannot use parameter st:
  the type TotalMap Ident Nat does not have a `.brecOn` recursor
Cannot use parameter c:
  failed to eliminate recursive application
    eval st (imp {c; while (b) {c}})


failed to prove termination, possible solutions:
  - Use `have`-expressions to prove the remaining goals
  - Use `termination_by` to specify a different well-founded relation
  - Use `decreasing_by` to specify your own tactic for discharging this kind of goal
st : State
b : Bexp
c : Com
h✝ : Bexp.eval st b = true
⊢ 1 + sizeOf c + (1 + sizeOf b + sizeOf c) < 1 + sizeOf b + sizeOf c
```

::::full
Lean은 이런 정의를 받아들이지 않습니다. 정의하려는 함수가 종료한다는 보장이 없기 때문입니다. 실제로 이 함수는 항상 종료하지는 _않습니다_. 완전한 `Com.eval`을 위의 `loop` 프로그램에 적용하면 영원히 실행됩니다. Lean은 프로그래밍 언어일 뿐 아니라 일관된 논리이기도 하려고 하므로, 종료하지 않을 가능성이 있는 함수는 모두 거부해야 합니다.

다음은 Lean이 종료하지 않는 재귀 함수를 허용한다면 무엇이 잘못될지 보여 주는 예입니다.

```lean +error -keep
theorem loop_false (n : Nat) : False := loop_false n
```

즉 {name}`False` 같은 명제를 증명할 수 있게 되는데(`loop_false 0`이 {name}`False`의 증명이 됩니다), 이는 논리적 일관성에 재앙이 될 것입니다.

따라서 완전한 `Com.eval`은 모든 입력에 대해 종료하지는 않으므로 Lean으로 작성할 수 없습니다. 적어도 추가적인 요령과 우회 방법 없이는 말이지요.
::::

:::dev
   Perhaps that discussion should be moved to — or previewed in —
   Logic.v?  MRC'20: It's already in ProofObjects (which not everyone
   sees).
:::

:::terse
A non-terminating `theorem loop_false (n : Nat) : False := loop_false n` would make `False`
provable, so Lean rejects it.
:::

## 관계로서의 평가

더 나은 방법이 있습니다. `Com.eval`을 _함수_가 아닌 _관계_로 정의하는 것입니다. 즉 {ref "Slang"}[Slang] 장에서 `Aexp.EvalR`에 대해 한 것처럼, 결과를 {name}`State`가 아닌 {lean}`Prop`로 만듭니다.

::::full
이것은 중요한 변화입니다. 어색한 우회 방법에서 벗어나게 해 줄 뿐 아니라, 정의에 더 큰 유연성을 줍니다. 예를 들어 언어에 `any` 같은 비결정적 기능을 추가한다면 평가의 정의도 비결정적이어야 합니다. 즉 전함수가 아닐 뿐 아니라 아예 함수조차 아니게 됩니다!
::::

:::dev "Michael Hicks (mwhicks1)"
I kind of hate this notation. Is there something more standard
in Lean? CSLib precedent maybe?
:::

## 연산 의미론

`Com.EvalR` 관계에는 `st =[ c ]=> st'`이라는 표기법을 쓰겠습니다. `st =[ c ]=> st'`은 시작 상태 `st`에서 프로그램 `c`를 실행하면 끝 상태 `st'`이 된다는 뜻입니다. 이것은 "`c`는 상태 `st`를 `st'`으로 옮긴다"라고 읽을 수 있습니다.

:::slidebreak
:::

:::dev PotentialImprovement
BCP 21: I wonder if `seq` would be easier to work with if st' and
   st'' were swapped...
:::

다음은 평가의 비형식적 정의로, 읽기 쉽도록 추론 규칙으로 나타냈습니다.

```display +centered
          ───────────────── (skip)
          st =[ skip ]=> st

            a.eval st = n
     ────────────────────────────── (asgn)
     st =[ x := a ]=> (x →ₜ n ; st)

           st  =[ c₁ ]=> st'
           st' =[ c₂ ]=> st''
          ──────────────────── (seq)
          st =[ c₁;c₂ ]=> st''

           b.eval st = true
           st =[ c₁ ]=> st'
─────────────────────────────────────── (ifTrue)
st =[ if (b) { c₁ } else { c₂ } ]=> st'

           b.eval st = false
           st =[ c₂ ]=> st'
─────────────────────────────────────── (ifFalse)
st =[ if (b) { c₁ } else { c₂ } ]=> st'

           b.eval st = false
      ──────────────────────────── (whileFalse)
      st =[ while (b) { c } ]=> st

           b.eval st = true
            st =[ c ]=> st'
    st' =[ while (b) { c } ]=> st''
    ─────────────────────────────── (whileTrue)
    st  =[ while (b) { c } ]=> st''
```

다음은 형식적 정의입니다. 이것이 추론 규칙과 어떻게 대응하는지 꼭 이해하고 넘어가세요.

```lean
inductive Com.EvalR : Com → State → State → Prop where
  | skip {st : State} : EvalR (imp {skip}) st st
  | asgn {st : State} {a : Aexp} {n : Nat} {x : Ident}
      (h : a.eval st = n) :
      EvalR (imp {x := a}) st (x →ₜ n ; st)
  | seq {c₁ c₂ : Com} {st st' st'' : State}
      (h₁ : EvalR c₁ st st') (h₂ : EvalR c₂ st' st'') :
      EvalR (imp {c₁; c₂}) st st''
  | ifTrue {st st' : State} {b : Bexp} {c₁ c₂ : Com}
      (hb : b.eval st = true) (hc : EvalR c₁ st st') :
      EvalR (imp {if (b) {c₁} else {c₂}}) st st'
  | ifFalse {st st' : State} {b : Bexp} {c₁ c₂ : Com}
      (hb : b.eval st = false) (hc : EvalR c₂ st st') :
      EvalR (imp {if (b) {c₁} else {c₂}}) st st'
  | whileFalse {b : Bexp} {st : State} {c : Com}
      (hb : b.eval st = false) :
      EvalR (imp {while (b) {c}}) st st
  | whileTrue {st st' st'' : State} {b : Bexp} {c : Com}
      (hb : b.eval st = true) (hc : EvalR c st st')
      (hloop : Com.EvalR (imp {while (b) {c}}) st' st'') :
      EvalR (imp {while (b) {c}}) st st''
```

:::instructors
We define evaluation notation using a typeclass to make extending it easier in the Hoare chapter.
:::

:::instructors
Setting `In` and `Out` as `outParam`s is a hack to resolve various typeclass synthesis
problems, or at least I can't explain why it works.
:::

::::details "표기법 구현: 명령"
```lean
class HasEval (Com : Type) (In : outParam <| Type) (Out : outParam <| Type) where
  Eval : Com → In → Out → Prop

namespace HasEval
/-- Evaluation: `st =[ c ]=> st'` with `imp_com` command syntax -/
scoped syntax:lead term " =[ " imp_com:min " ]=> " term : term
scoped macro_rules
  | `($st =[ $c:imp_com ]=> $st') => ``(HasEval.Eval (imp { $c }) $st $st')

namespace Delab
open Lean PrettyPrinter Delaborator SubExpr Imp.Delab
@[delab app.HasEval.Eval]
def delabTriple : Delab := whenPPOption getPPNotation do
  guard <| (← getExpr).isAppOfArity ``HasEval.Eval 7
  let c ← withNaryArg 4 delab
  let st ← withNaryArg 5 delab
  let st' ← withNaryArg 6 delab
  ``($st =[ $(getImp c) ]=> $st')
end Delab
end HasEval

open scoped HasEval

instance : HasEval Com State State where
  Eval := Com.EvalR

@[simp]
theorem Com.evalR_eq {c : Com} {st st' : State} :
    EvalR c st st' ↔ st =[ c ]=> st' := by rfl
```
::::

:::ignore
```lean -keep
#check ∅ =[ skip ]=> ∅
```
:::

평가를 함수 대신 관계로 정의하는 데 따르는 대가는, 어떤 프로그램이 어떤 결과 상태로 평가된다는 것을 그냥 Lean의 계산 메커니즘에 맡길 수 없고 직접 _증명_을 구성해야 한다는 점입니다.

```lean
open scoped KVPair
open Com

example :
    ∅ =[
      X := 2;
      if (X ≤ 1) {
        Y := 3
      } else {
        Z := 4
      }
    ]=> {Z ↦ 4, X ↦ 2} := by
  -- `seq` 규칙에 중간 상태를 직접 제공해야 할 때가 있는데,
  -- 그럴 때는 `EvalR.seq (st' := ...)`라고 쓰면 됩니다.
  -- 또 `EvalR.asgn (by rfl)`이라고 쓰면 조회로 생기는
  -- 하위 목표를 곧바로 닫을 수 있습니다.
  apply EvalR.seq (st' := {X ↦ 2})
  · apply EvalR.asgn (by rfl)
  · apply EvalR.ifFalse
    · rfl
    · apply EvalR.asgn (by rfl)
```

:::dev "Niklas Halonen (xhalo32)"
After `apply EvalR.seq (st' := {X ↦ 2})`, the infoview shows `imp {X := 2}.EvalR ∅ {X ↦ 2}`
instead of `∅ =[ X := 2 ]=> {X ↦ 2}`.
It would be silly to use `apply EvalR.seq (st' := {X ↦ 2}) <;> try simp only [evalR_eq] at *`.
:::

전체 맵 갱신 표기법(`→ₜ`)은 입력하기 번거로우므로, `KVPair`를 이용한 `{}` 표기법을 선호합니다.

위 증명에서 `EvalR.asgn`의 전제를 {tactic}`rfl`로 증명하면 편리합니다. 이 택틱이 우변의 값을 계산하고, 그 값을 이용해 `st'`을 결정할 수 있기 때문입니다.

:::dev "Roger Burtonpatel" PotentialImprovement
If we ever introduce term-`rfl`, we should have them use it here as
`apply (EvalR.asgn rfl)`.
:::

예제를 몇 가지 더 살펴봅시다. 첫 번째 예제에서 `~`를 쓴 것에 유의하세요. `.num x`는 Imp 안에 끼워 넣고 싶은 Lean 항이기 때문입니다.

```lean
example {x : Nat} : ∅ =[ X := ~(.num x) ]=> {X ↦ x} := by
  apply EvalR.asgn
  -- 목표 `⊢ Aexp.eval ∅ x = (X ↦ x).value`는
  -- `simp`나 `rfl`로 증명할 수 있습니다
  simp
```
`apply EvalR.asgn (by rfl)`을 쓰면 이를 더 줄일 수 있습니다. 이렇게 하면 `=`에 대한 하위 증명이 `rfl`로 자동으로 닫힙니다.

```lean
example {x : Nat} : ∅ =[ X := ~(.num x) ]=> {X ↦ x} := by
  apply EvalR.asgn (by rfl)

example : ∅ =[ X := 2; Y := 3 ]=> {Y ↦ 3, X ↦ 2} := by
  apply EvalR.seq
  · -- `⊢ imp {X := 2}.EvalR ∅ ?st'`
    -- 메타변수 `?st'`에 `{X ↦ 2}`(또는 그와 동등한 것)를 할당합니다
    apply EvalR.asgn (by rfl)
  · simp only [Aexp.eval_num, evalR_eq]
    apply EvalR.asgn (by rfl)
```

이 경우에는 `rfl`이 `simp`보다 강력합니다. 메타변수 `?st'`에 값을 할당할 수 있기 때문입니다. 이를 보여 주기 위해 `simp`를 쓴 버전을 살펴봅시다.

```lean +error -keep
example : ∅ =[ X := 2; Y := 3 ]=> {Y ↦ 3, X ↦ 2} := by
  apply EvalR.seq
  · apply EvalR.asgn
    simp -- `simp`는 메타변수에 값을 할당하지 않으므로 통하지 않습니다
  · sorry
```

하지만 `st'`을 직접 지정해 두기만 하면 `simp`를 쓸 수 있습니다.

```lean
example : ∅ =[ X := 2; Y := 3 ]=> {Y ↦ 3, X ↦ 2} := by
  apply EvalR.seq (st' := {X ↦ 2})
  · apply EvalR.asgn
    simp
  · apply EvalR.asgn
    simp
```

::::::full
:::::exercise (rating := 2) (name := "ceval_example₂")
```lean
theorem ceval_example₂ :
    ∅ =[
      X := 0;
      Y := 1;
      Z := 2
    ]=> {Z ↦ 2, Y ↦ 1, X ↦ 0} := by
  solution!
    -- 참고: 중간 상태를 지정하지 않아도 됩니다
    apply EvalR.seq (st' := {X ↦ 0})
    · apply EvalR.asgn (by rfl)
    · -- 참고: st'은 지정하지 않아도 됩니다
      apply EvalR.seq (st' := {Y ↦ 1, X ↦ 0})
      · apply EvalR.asgn (by rfl)
      · apply EvalR.asgn (by rfl)
```

:::gradeTheorem 2 ceval_example₂
:::
:::::
::::::

:::terse
What sorts of things might we want to prove using these definitions?  Here are
some simple examples...
:::

:::dev
  PR: I phrased these quizzes with the following alternatives:
   (A) Not true
   (B) True and easily provable
   (C) True and takes more work to prove
   (D) True and cannot be proved without additional axioms
:::

::::quiz
다음 명제는 증명할 수 있을까요?

```display
∀ (c : Com) (st st' : State),
  st =[ skip; c ]=> st' →
  st =[ c ]=> st'
```

(A) 예    (B) 아니요    (C) 잘 모르겠음

:::quizSolution
```lean
theorem quiz1_answer (c : Com) (st st' : State)
    (h : st =[ skip; c ]=> st') : st =[ c ]=> st' := by
  inversion h with
  | seq smid h₁ h₂ =>
    inversion h₁
    exact h₂
```
:::
::::

::::quiz
다음 명제는 증명할 수 있을까요?

```display
∀ (c₁ c₂ : Com) (st st' : State),
  st =[ c₁; c₂ ]=> st' →
  st =[ c₁ ]=> st →
  st =[ c₂ ]=> st'
```

(A) 예    (B) 아니요    (C) 잘 모르겠음

:::quizSolution
예. 이 답은 `ceval_deterministic`에 의존하므로 뒤에서(`quiz2_answer`) 제시합니다.
:::
::::

::::quiz
다음 명제는 증명할 수 있을까요?

```display
∀ (b : Bexp) (c : Com) (st st' : State),
  st =[ if (b) { c } else { c } ]=> st' →
  st =[ c ]=> st'
```

(A) 예    (B) 아니요    (C) 잘 모르겠음

:::quizSolution
```lean
theorem quiz3_answer (b : Bexp) (c : Com) (st st' : State)
    (h : st =[ if (b) { c } else { c } ]=> st') :
    st =[ c ]=> st' := by
  inversion h with
  | ifTrue hb hc => exact hc
  | ifFalse hb hc => exact hc
```
:::
::::

::::quiz
다음 명제는 증명할 수 있을까요?

```display
∀ (b : Bexp),
  (∀ st, b.eval st = true) →
  ∀ (c : Com) (st : State),
  ¬ ∃ st', st =[ while (b) { c } ]=> st'
```

(A) 예    (B) 아니요    (C) 잘 모르겠음

:::quizSolution
```lean
-- 이 문제는 까다롭습니다!
theorem quiz4_answer (b : Bexp) (hbtrue : ∀ st, b.eval st = true)
    (c : Com) (st : State) :
    ¬ ∃ st', st =[ while (b) { c } ]=> st' := by
  rintro ⟨st', hev⟩
  have key : ∀ (cmd : Com) (s s' : State),
      (s =[ cmd ]=> s') → cmd = (imp { while (b) { c } }) → False := by
    intro cmd s s' hce
    induction hce with
    | @whileFalse b₀ s₀ c₀ hbf =>
        intro heq; injection heq with e₁ _; subst e₁
        rw [hbtrue s₀] at hbf; simp at hbf
    | @whileTrue s₀ s0' s0'' b₀ c₀ hbt hc0 hloop ih₁ ih₂ =>
        intro heq; exact ih₂ heq
    | @skip s₀ => intro heq; simp at heq
    | @asgn s₀ a n x h => intro heq; simp at heq
    | @seq d1 d2 s₀ s0' s0'' hh₁ hh₂ ih₁ ih₂ => intro heq; simp at heq
    | @ifTrue s₀ s0' b₀ d1 d2 hb0 hc0 ih => intro heq; simp at heq
    | @ifFalse s₀ s0' b₀ d1 d2 hb0 hc0 ih => intro heq; simp at heq
  apply key _ st st' hev (by rfl)
```
:::
::::

::::quiz
다음 명제는 증명할 수 있을까요?

```display
∀ (b : Bexp) (c : Com) (st : State),
  (¬ ∃ st', st =[ while (b) { c } ]=> st') →
  ∀ st'', b.eval st'' = true
```

(A) 예    (B) 아니요    (C) 잘 모르겠음

:::quizSolution
이 주장은 _거짓_이므로 증명할 수 없습니다. 증명은 시작하자마자 막혀 버립니다.

```lean +error
theorem quiz5_answer (b : Bexp) (c : Com) (st : State)
    (H : ¬ ∃ st', st =[ while (b) { c } ]=> st') :
    ∀ st'', b.eval st'' = true := by
  intro st''
  -- 더 이상 진행할 수 없습니다. 주장이 거짓이니까요!
```
:::
::::

## 평가의 결정성

::::full
평가를 계산적 정의에서 관계적 정의로 바꾼 것은 좋은 선택입니다. 평가가 전함수여야 한다는 인위적인 요구 조건에서 벗어나게 해 주기 때문입니다. 하지만 이로 인해 질문이 하나 생깁니다. 관계적 정의는 정말로 부분 _함수_일까요? 같은 명령을 같은 상태에서 평가해 서로 다른 두 최종 상태에 도달할 수도 있을까요? 사실 그런 일은 일어날 수 없습니다. `Com.EvalR`은 부분 함수가 _맞습니다_.
::::

:::terse
Finally, we should pause to check that our evaluation relation really is a (partial) function...
:::

:::dev PotentialImprovement
Informal proof needed! (And one can surely be found in some past
   CIS500 exam solutions!)
:::

```lean
theorem ceval_deterministic {c : Com} {st st1 st2 : State}
    (e₁ : st =[ c ]=> st1) (e₂ : st =[ c ]=> st2) : st1 = st2 := by
  induction e₁ generalizing st2 with
  | skip =>
      inversion e₂
      rfl
  | asgn =>
      inversion e₂ with
      | asgn h' => subst_vars; rfl
  | seq h₁ h₂ ih₁ ih₂ =>
      inversion e₂ with
      | seq st2' h₁' h₂' =>
          apply ih₁ at h₁'; subst h₁'
          exact ih₂ h₂'
  | ifTrue hb hc ih =>
      inversion e₂ with
      | ifTrue hb' hc' => exact ih hc'
      | ifFalse hb' hc' => simp_all
  | ifFalse hb hc ih =>
      inversion e₂ with
      | ifTrue hb' hc' => simp_all
      | ifFalse hb' hc' => exact ih hc'
  | whileFalse hb =>
      inversion e₂ with
      | whileFalse hb' => rfl
      | whileTrue hb' hc' hl' => simp_all
  | whileTrue hb hc hloop ih₁ ih₂ =>
      inversion e₂ with
      | whileFalse hb' => simp_all
      | whileTrue st2' _ hc' hl' =>
          apply ih₁ at hc'; subst hc'
          exact ih₂ hl'
```

다음은 {name}`ceval_deterministic` 덕분에 증명할 수 있는 흥미로운 성질입니다. (위의 두 번째 퀴즈 문제의 답이기도 합니다.)

```lean
theorem quiz2_answer (c₁ c₂ : Com) (st st' : State)
    (h₁ : st =[ c₁; c₂ ]=> st') (h₂ : st =[ c₁ ]=> st) :
    st =[ c₂ ]=> st' := by
  inversion h₁ with
  | seq smid hc₁ hc₂ =>
    have hmid : smid = st := ceval_deterministic hc₁ h₂
    subst hmid
    exact hc₂
```

::::::full
:::::exercise (rating := 3) (name := "pupToN") (optional := true)
{lean}`1`부터 {lean}`X`까지(양 끝 포함)의 수를 모두 더해 변수 {lean}`Y`에 담는 Imp 프로그램을 작성하세요. 여러분의 프로그램은 `pup_to_2_ceval`에 나온 대로 상태를 갱신해야 하므로, 이 정리를 거꾸로 분석해서 작성해야 할 프로그램을 알아낼 수 있습니다. 이 정리의 증명은 꽤 길어질 것입니다.

```lean
def pupToN : Com := solution!(
  imp {
    Y := 0;
    while (1 ≤ X) {
      Y := Y + X;
      X := X - 1
    }
  })
```

:::hide
   Result is the same as `(X →ₜ 0 ; Y →ₜ 3)` if one admits
   functional extensionality.
:::

```lean
theorem pup_to_2_ceval :
    {X ↦ 2} =[ pupToN ]=>
      {X ↦ 0, Y ↦ 3, X ↦ 1, Y ↦ 2, Y ↦ 0, X ↦ 2} := by
  solution!
    rw [pupToN]
    apply Com.EvalR.seq (st' := (Y →ₜ 0 ; X →ₜ 2 ; ∅))
    · apply Com.EvalR.asgn; rfl
    · apply Com.EvalR.whileTrue
        (st' := (X →ₜ 1 ; Y →ₜ 2 ; Y →ₜ 0 ; X →ₜ 2 ; ∅))
      · rfl
      · apply Com.EvalR.seq
          (st' := (Y →ₜ 2 ; Y →ₜ 0 ; X →ₜ 2 ; ∅)) <;>
          (apply Com.EvalR.asgn; rfl)
      · apply Com.EvalR.whileTrue
          (st' := (X →ₜ 0 ; Y →ₜ 3 ; X →ₜ 1 ; Y →ₜ 2 ;
            Y →ₜ 0 ; X →ₜ 2 ; ∅))
        · rfl
        · apply Com.EvalR.seq
            (st' := (Y →ₜ 3 ; X →ₜ 1 ; Y →ₜ 2 ;
              Y →ₜ 0 ; X →ₜ 2 ; ∅)) <;>
            (apply Com.EvalR.asgn; rfl)
        · apply Com.EvalR.whileFalse; rfl
```
:::::
::::::

:::dev PotentialImprovement
Comment from reader: Another good place to mention lack of
   functional extensionality.  The 6 `→ₜ`/`t_update`s in the above theorem
   are not redundant, nor would `pup_to_2_ceval` be provable if the
   algorithm were defined differently (e.g., if it used `Z` as a "buffer"
   variable instead of decrementing `X`).
:::

# Imp 프로그램에 대한 추론

::::full
Imp 프로그램에 대해 추론하는 더 체계적이고 강력한 기법은 다음 장에서 다루겠지만, 지금도 날것 그대로의 정의만 가지고 (다소 저수준의 방식이기는 해도) 몇 가지를 해 볼 수 있습니다. 이 절에서는 그런 예를 몇 가지 살펴봅니다.
::::

```lean
theorem plus2_spec {st : State} {n : Nat} {st' : State}
    (hx : st[X] = n) (heval : st =[ plus2 ]=> st') :
    st'[X] = n + 2 := by
  -- `heval`에 inversion을 적용하면 평가 관계가 한 단계 펼쳐집니다. `plus2`는
  -- 대입이므로 `st'`은 `st`에 `X`의 새 값을 덧붙인 상태여야 합니다.
  rw [plus2] at heval
  inversion heval with
  | asgn m h =>
    simp [hx] at h ⊢
    lia
```

:::dev PotentialImprovement
This used to be recommended.  Should it be reinstated?
:::

::::::full
:::::exercise (rating := 3) (name := "multXandYinZ_spec") (optional := true) (manual := true)
{name}`multXandYinZ`의 명세를 진술하고 증명하세요.

```lean
-- SOLUTION
/- 다음은 `plus2_spec` 스타일의 명세입니다. -/
theorem multXandYinZ_spec₁ {st : State} {nx ny : Nat} {st' : State}
    (hx : st[X] = nx) (hy : st[Y] = ny)
    (heval : st =[ multXandYinZ ]=> st') :
    st'[Z] = nx * ny := by
  rw [multXandYinZ] at heval
  inversion heval with
  | asgn n h =>
    simp_all

/- 하지만 다음 명세가 더 깔끔할 수도 있습니다. -/
theorem multXandYinZ_spec {st : State} :
    st =[ multXandYinZ ]=> (Z →ₜ st[X] * st[Y] ; st) := by
  rw [multXandYinZ]
  apply EvalR.asgn
  rfl

/- 정보가 더 적은 명세라면 이렇게 될 것입니다... -/
theorem multXandYinZ_spec₂ {st : State} :
    ∃ st', st =[ multXandYinZ ]=> st' := by
  exists (Z →ₜ st[X] * st[Y] ; st)
  exact multXandYinZ_spec
-- END SOLUTION
```

:::grade
```
GRADE_MANUAL 3: multXandYinZ_spec
```
:::
:::::
::::::

:::dev "Cheng (chengz3)" PotentialImprovement (year := 2026)
This exercise is required in the Rocq original. It was made
optional to lighten the CIS 5000 Fall 2026 homework that bundles Slang, Imp, and Equiv. If the homework grouping changes, consider making it required again and restoring the grade directive `:::gradeTheorem 3 loop_never_stops`.
:::

::::::full
:::::exercise (rating := 3) (name := "loop_never_stops") (optional := true)
힌트: {name}`loop`가 종료한다는 것을 보여 주는, 가정된 유도에 대한 귀납법으로 진행하세요. 대부분의 경우는 곧바로 모순이므로 한 단계 만에 해결할 수 있습니다(불가능한 명령 등식에 {tactic}`simp`/{tactic}`contradiction`을 쓰면 됩니다).

```lean
theorem loop_never_stops (st st' : State) :
    ¬ (st =[ loop ]=> st') := by
  solution!
    intro contra
    -- 귀납법이 `loop`가 무엇인지 기억하도록
    -- 명령에 대해 일반화합니다.
    have key : ∀ (c : Com) (s s' : State),
        (s =[ c ]=> s') → c = loop → False := by
      intro c s s' hce; simp only [loop] at *
      induction hce with (intro heq; try contradiction)
      | whileFalse hb =>
          injection heq with e₁ _
          subst e₁; simp at hb
    apply key loop st st' contra (by rfl)
```
:::::
::::::

:::dev PotentialImprovement
Marc Bezem 2022:
   There are trade-offs between using tactics and additional lemmas. Here is
   a case where a lemma would make things clearer. For `loop_never_stops`,
   the surprise is that it is proved by induction, and the Rocq tactic
   `remember` is hard to understand. The following formulation explains the
   induction better:

```
     Theorem loop_never_stops' : forall st st' c,
       st =[ c ]=> st' -> c = loop -> False.
```

   The equivalence of the two formulations is an easy lemma.  (Note: the Lean
   proof above already takes exactly this generalized-`key` shape.)
   BCP 23: Not sure I see a big difference between the two presentations: both
   statements are negations, and the `remember` in the proof is avoided in
   the new one by introducing an equality in the theorem statement that IMO
   is not very pretty...
:::

::::::full
:::::exercise (rating := 3) (name := "no_whiles_eqv")
다음 함수는 while 루프가 없는 프로그램에 대해서만 {name}`true`를 냅니다. `inductive`를 써서 `c`에 while 루프가 없을 때 그리고 그때에만 성립하는 성질 `Com.NoWhilesR`을 작성하고, 이것이 `Com.no_whiles`와 동치임을 증명하세요.

```lean
def Com.no_whiles (c : Com) : Bool :=
  match c with
  | imp {skip} => true
  | imp {x := a} => true
  | imp {c₁; c₂} => no_whiles c₁ && no_whiles c₂
  | imp {if (b) {ct} else {cf}} => no_whiles ct && no_whiles cf
  | imp {while (b) {c}} => false

inductive Com.NoWhilesR : Com → Prop where
  -- SOLUTION
  | skip : Com.NoWhilesR (imp { skip })
  | asgn {x : Ident} {a : Aexp} : Com.NoWhilesR (imp { x := a })
  | seq {c₁ c₂ : Com}
      (h₁ : Com.NoWhilesR c₁) (h₂ : Com.NoWhilesR c₂) :
      Com.NoWhilesR (imp { c₁; c₂ })
  | cond {b : Bexp} {c₁ c₂ : Com}
      (h₁ : Com.NoWhilesR c₁) (h₂ : Com.NoWhilesR c₂) :
      Com.NoWhilesR (imp { if (b) { c₁ } else { c₂ } })
  -- END SOLUTION

theorem no_whiles_eqv (c : Com) :
    c.no_whiles = true ↔ Com.NoWhilesR c := by
  solution!
    constructor
    · induction c with
        (intro h <;> try constructor <;>
          simp_all [Com.no_whiles, Bool.and_eq_true])
      | whileDo b c ih => simp [Com.no_whiles] at h
    · intro h
      induction h with simp_all [Com.no_whiles]
```

:::autogradedHole Com.NoWhilesR
:::

:::gradeTheorem 3 no_whiles_eqv
:::
:::::
::::::

::::::full
:::::exercise (rating := 4) (name := "no_whiles_terminating")
다음 정리는 `while` 루프가 없는 Imp 프로그램은 항상 종료한다는 것을 말합니다. 이를 증명하세요.

```lean
theorem no_whiles_terminating {c : Com} (st : State)
    (h : Com.NoWhilesR c) :
    ∃ st', st =[ c ]=> st' := by
  solution!
    induction h generalizing st with
    | skip => exists st; constructor
    | @asgn x a => exists (x →ₜ a.eval st ; st); constructor; rfl
    | seq h₁ h₂ ih₁ ih₂ =>
        obtain ⟨st', hc₁⟩ := ih₁ st
        obtain ⟨st'', hc₂⟩ := ih₂ st'
        exists st''; constructor <;> assumption
    | @cond b c₁ c₂ h₁ h₂ ih₁ ih₂ =>
        cases hb : b.eval st with
        | true =>
            obtain ⟨st', hc₁⟩ := ih₁ st
            exists st'; constructor <;> assumption
        | false =>
            obtain ⟨st', hc₂⟩ := ih₂ st
            exists st'; apply Com.EvalR.ifFalse <;> assumption
```

:::solution
And here is an alternative solution by induction on `c` (using
{name}`Com.no_whiles` instead of {name}`Com.NoWhilesR`):

```lean
theorem no_whiles_terminating' (c : Com) (st1 : State)
    (hb : c.no_whiles = true) : ∃ st2, st1 =[ c ]=> st2 := by
  induction c generalizing st1 with
  | skip => exists st1; constructor
  | asgn x a => exists (x →ₜ a.eval st1 ; st1); constructor; rfl
  | seq c₁ c₂ ih₁ ih₂ =>
      simp only [Com.no_whiles, Bool.and_eq_true] at hb
      obtain ⟨st1', hc₁⟩ := ih₁ st1 hb.1
      obtain ⟨st1'', hc₂⟩ := ih₂ st1' hb.2
      exists st1''; constructor <;> assumption
  | cond b ct cf ih₁ ih₂ =>
      simp only [Com.no_whiles, Bool.and_eq_true] at hb
      cases hbev : b.eval st1 with
      | true =>
          obtain ⟨st2, h⟩ := ih₁ st1 hb.1
          exists st2; constructor <;> assumption
      | false =>
          obtain ⟨st2, h⟩ := ih₂ st1 hb.2
          exists st2; apply Com.EvalR.ifFalse <;> assumption
  | whileDo b c ih => simp [Com.no_whiles] at hb
```
:::

:::grade
```
GRADE_MANUAL 6: no_whiles_terminating
```
:::
:::::
::::::

# 사례 연구 (선택 사항)

팩토리얼 프로그램을 떠올려 봅시다(이번에는 이 프로그램에 대해 무언가를 증명하기 편하도록 더 작은 조각으로 나누어 두었습니다).

```lean
def factBody : Com := imp {
  Y := Y * Z;
  Z := Z - 1
}

def factLoop : Com := imp {
  while (Z ≠ 0) {
    factBody
  }
}

def factCom : Com := imp {
  Z := X;
  Y := 1;
  factLoop
}
```

팩토리얼 함수는 다음과 같이 "수학적으로" 정의할 수도 있습니다.

```lean
def realFact (n : Nat) : Nat :=
  match n with
  | 0 => 1
  | n' + 1 => (n' + 1) * realFact n'
```

우리는 이 둘이 일치함을 보이고자 합니다. 즉 변수 `X`에 어떤 수 `n`이 담긴 상태에서 `factCom`을 시작하면, 변수 `Y`에 `n`의 팩토리얼이 담긴 상태에서 종료한다는 것입니다.

이를 보이는 데에는 _루프 불변식_(loop invariant)이라는 핵심 아이디어가 쓰입니다.

```lean
def FactInvariant (n : Nat) (st : State) : Prop :=
  st[Y] * realFact st[Z] = realFact n
```

먼저 팩토리얼 루프의 본문이 불변식을 보존함을 보입니다.

:::dev PotentialImprovement
Needs an informal proof!
:::

```lean
theorem factBody_preserves_invariant {st st' : State} {n : Nat}
    (hinv : FactInvariant n st) (hz : st[Z] ≠ 0)
    (heval : st =[ factBody ]=> st') :
    FactInvariant n st' := by
  rw [FactInvariant] at hinv ⊢
  rw [factBody] at heval
  inversion heval with
  | seq _ h₁ h₂ =>
    inversion h₁ with
    | asgn hy =>
      inversion h₂ with
      | asgn hz' =>
        subst hy hz'
        have hyz : Y ≠ Z := by decide
        have hzy : Z ≠ Y := by decide
        simp [hyz, hzy]
        -- 어떤 `z`에 대해 `st[Z] = z + 1`임을 보입니다
        cases hzz : st[Z] with
        | zero => contradiction
        | succ z =>
          rw [hzz, realFact] at hinv
          rw [Nat.add_sub_cancel, Nat.mul_assoc]
          exact hinv
```

이로부터 루프 전체도 불변식을 보존함을 보일 수 있습니다.

```lean
theorem factLoop_preserves_invariant {st st' : State} {n : Nat}
    (hinv : FactInvariant n st) (heval : st =[ factLoop ]=> st') :
    FactInvariant n st' := by
  generalize heq : factLoop = c at heval
  induction heval with
  | whileFalse hb =>
    -- 루프가 실행되지 않으면 자명합니다...
    exact hinv
  | @whileTrue st st' st'' b c hb hc hloop ih₁ ih₂ =>
    -- 루프가 실행된다면 `factBody`가 `FactInvariant`를 보존한다는
    -- 것을 알고 있으므로, 조각들을 맞추기만 하면 됩니다
    rw [factLoop] at heq
    injection heq with hb' hc'
    subst hb' hc'
    have hz : st[Z] ≠ 0 := by
      intro hz
      simp [hz] at hb
    apply ih₂ (factBody_preserves_invariant hinv hz hc)
    rfl
  | skip | asgn | seq | ifTrue | ifFalse => simp [factLoop] at heq
```

다음으로, 어떤 루프든 종료한다면 마지막에는 루프 조건이 반드시 거짓임을 보입니다.

```lean
theorem guard_false_after_loop {b : Bexp} {c : Com} {st st' : State}
    (heval : st =[ while (b) {c} ]=> st') :
    b.eval st' = false := by
  generalize heq : (imp { while (b) {c} }) = cmd at heval
  induction heval with
  | whileFalse hb =>
    injection heq with hb' _
    subst hb'
    exact hb
  | whileTrue _ _ _ _ ih₂ => exact ih₂ heq
  | skip | asgn | seq | ifTrue | ifFalse => simp at heq
```

마지막으로, 이 모든 것을 하나로 엮을 수 있습니다...

```lean
theorem factCom_correct {st st' : State} {n : Nat}
    (hx : st[X] = n) (heval : st =[ factCom ]=> st') :
    st'[Y] = realFact n := by
  rw [factCom] at heval
  inversion heval with
  | seq _ h₁ h₂ =>
    inversion h₁ with
    | asgn hz =>
      inversion h₂ with
      | seq _ h₃ h₄ =>
        inversion h₃ with
        | asgn hy =>
          subst hz hy
          -- 루프가 실행되기 전에 불변식이 참이고...
          have hinv : FactInvariant n (Y →ₜ 1 ; Z →ₜ st[X] ; st) := by
            have hyz : Y ≠ Z := by decide
            simp [FactInvariant, hyz, hx]
          -- ...따라서 루프 실행이 끝났을 때에도 불변식이
          -- 유지됩니다
          have hinv' := factLoop_preserves_invariant hinv h₄
          -- 마지막으로, 루프가 종료했다면 `Z`는 `0`이므로
          -- `Y`는 `X`의 팩토리얼일 수밖에 없습니다
          rw [factLoop] at h₄
          have hz := guard_false_after_loop h₄
          simp at hz
          rw [FactInvariant, hz, realFact, Nat.mul_one] at hinv'
          exact hinv'
```

상태를 이리저리 들여다보고 정의를 펼치는 이 모든 수고를, 더 강력한 보조정리나 더 균일한 추론 원리(또는 둘 다)로 덜 수 있지 않을까 하는 생각이 들 수도 있습니다... 사실 그것이 바로 {ref "Hoare"}[Hoare] 장들의 요점입니다!

:::::full
::::exercise (rating := 4) (name := "subtract_slowly_spec") (optional := true)
위에서 본 `factCom`의 명세와 아래의 불변식을 길잡이 삼아 `subtract_slowly`의 명세를 증명하세요.

```lean
def SsInvariant (n z : Nat) (st : State) : Prop :=
  st[Z] - st[X] = z - n

-- SOLUTION
theorem ss_body_preserves_invariant {st st' : State} {n z : Nat}
    (hinv : SsInvariant n z st) (hx : st[X] ≠ 0)
    (heval : st =[ subtract_slowly_body ]=> st') :
    SsInvariant n z st' := by
  rw [SsInvariant] at hinv ⊢
  rw [subtract_slowly_body] at heval
  inversion heval with
  | seq _ h₁ h₂ =>
    inversion h₁ with
    | asgn hz =>
      inversion h₂ with
      | asgn hx' =>
        subst hz hx'
        have hzx : Z ≠ X := by decide
        have hxz : X ≠ Z := by decide
        simp [hzx, hxz]
        lia -- 흥미롭게도 여기서는 이것만 있으면 됩니다!

theorem ss_preserves_invariant {st st' : State} {n z : Nat}
    (hinv : SsInvariant n z st)
    (heval : st =[ subtract_slowly ]=> st') :
    SsInvariant n z st' := by
  generalize heq : subtract_slowly = c at heval
  induction heval with
  | whileFalse hb => exact hinv
  | @whileTrue st st' st'' b c hb hc hloop ih₁ ih₂ =>
    rw [subtract_slowly] at heq
    injection heq with hb' hc'
    subst hb' hc'
    have hx : st[X] ≠ 0 := by
      intro hx
      simp [hx] at hb
    apply ih₂ (ss_body_preserves_invariant hinv hx hc)
    rfl
  | skip | asgn | seq | ifTrue | ifFalse => simp [subtract_slowly] at heq

theorem ss_correct {st st' : State} {n z : Nat}
    (hx : st[X] = n) (hz : st[Z] = z)
    (heval : st =[ subtract_slowly ]=> st') :
    st'[Z] = z - n := by
  have hinv : SsInvariant n z st := by
    simp [SsInvariant, hx, hz]
  have hinv' := ss_preserves_invariant hinv heval
  rw [subtract_slowly] at heval
  have hx' := guard_false_after_loop heval
  simp at hx'
  rw [SsInvariant] at hinv'
  simp [hx'] at hinv'
  exact hinv'
-- END SOLUTION
```
::::
:::::

# 추가 연습문제

::::exercise (rating := 3) (name := "stack_compiler") (checkVisibility := false)
예전 HP 계산기, Forth나 Postscript 같은 프로그래밍 언어, 그리고 Java Virtual Machine 같은 추상 기계는 모두 _스택_을 이용해 산술식을 평가합니다. 예를 들어 다음 식은

```display
(2*3)+(3*(4-2))
```

다음과 같이 쓰이고

```display
      2 3 * 3 4 2 - * +
```

다음과 같이 평가됩니다(오른쪽에는 평가 중인 프로그램을, 왼쪽에는 스택의 내용을 보였습니다).

```
      [ ]           |    2 3 * 3 4 2 - * +
      [2]           |    3 * 3 4 2 - * +
      [3, 2]        |    * 3 4 2 - * +
      [6]           |    3 4 2 - * +
      [3, 6]        |    4 2 - * +
      [4, 3, 6]     |    2 - * +
      [2, 4, 3, 6]  |    - * +
      [2, 3, 6]     |    * +
      [6, 6]        |    +
      [12]          |
```

이 연습문제의 목표는 `Aexp`를 스택 기계 명령어로 번역하는 작은 컴파일러를 작성하는 것입니다.

우리 스택 언어의 명령어 집합은 다음 명령어들로 이루어집니다.
    - `sPush n`: 수 `n`을 스택에 넣습니다.
    - `sLoad x`: 저장소에서 식별자 `x`의 값을 읽어 와 스택에 넣습니다.
    - `sPlus`:   스택 맨 위의 수 두 개를 꺼내서 더한 다음, 결과를 스택에 넣습니다.
    - `sMinus`:  비슷하지만, 두 번째 수에서 첫 번째 수를 뺍니다.
    - `sMult`:   비슷하지만, 곱합니다.

```lean
namespace StackCompiler

inductive Sinstr : Type where
  | sPush (n : Nat)
  | sLoad (x : String)
  | sPlus
  | sMinus
  | sMult

open Sinstr
```

스택 언어로 된 프로그램을 평가하는 함수를 작성하세요. 이 함수는 상태, 수의 리스트로 나타낸 스택(스택의 맨 위 항목이 리스트의 머리입니다), 명령어의 리스트로 나타낸 프로그램을 입력으로 받아서, 프로그램을 실행한 뒤의 스택을 반환해야 합니다. 아래 예제로 여러분의 함수를 테스트해 보세요.

스택에 원소가 두 개보다 적을 때 {name}`sPlus`, {name}`sMinus`, {name}`sMult` 명령어를 만나면 무엇을 해야 하는지는 정해져 있지 않다는 점에 유의하세요. 어떤 의미에서는 무엇을 하든 상관없습니다. 올바른 컴파일러라면 이런 잘못된 프로그램을 절대 내놓지 않을 테니까요. 하지만 뒤에 나올 연습문제를 위해서는 문제가 되는 명령어를 건너뛰고 다음 명령어로 계속 진행하는 것이 가장 좋습니다.

```lean
def sExecute (st : State) (stack : List Nat) (prog : List Sinstr) :
    List Nat :=
  solution!(match prog, stack with
    | [],               _                => stack
    | sPush n :: prog', _                => sExecute st (n :: stack) prog'
    | sLoad x :: prog', _                => sExecute st (st[x] :: stack) prog'
    | sPlus   :: prog', n :: m :: stack' => sExecute st ((m + n) :: stack') prog'
    | sMinus  :: prog', n :: m :: stack' => sExecute st ((m - n) :: stack') prog'
    | sMult   :: prog', n :: m :: stack' => sExecute st ((m * n) :: stack') prog'
    -- 잘못된 상태: 명령어를 건너뜁니다
    | _       :: prog', _                => sExecute st stack prog')

-- SOLUTION
@[simp] theorem sExecute_nil (st : State) (stack : List Nat) :
    sExecute st stack [] = stack := by rfl
@[simp] theorem sExecute_push
    (st : State) (stack : List Nat) (n : Nat) (prog' : List Sinstr) :
    sExecute st stack (sPush n :: prog') =
      sExecute st (n :: stack) prog' := by rfl
@[simp] theorem sExecute_load
    (st : State) (stack : List Nat) (x : String) (prog' : List Sinstr) :
    sExecute st stack (sLoad x :: prog') =
      sExecute st (st[x] :: stack) prog' := by rfl
@[simp] theorem sExecute_plus
    (st : State) (n m : Nat) (stack' : List Nat) (prog' : List Sinstr) :
    sExecute st (n :: m :: stack') (sPlus :: prog') =
      sExecute st ((m + n) :: stack') prog' := by rfl
@[simp] theorem sExecute_minus
    (st : State) (n m : Nat) (stack' : List Nat) (prog' : List Sinstr) :
    sExecute st (n :: m :: stack') (sMinus :: prog') =
      sExecute st ((m - n) :: stack') prog' := by rfl
@[simp] theorem sExecute_mult
    (st : State) (n m : Nat) (stack' : List Nat) (prog' : List Sinstr) :
    sExecute st (n :: m :: stack') (sMult :: prog') =
      sExecute st ((m * n) :: stack') prog' := by rfl
@[simp] theorem sExecute_plus_bad
    (st : State) (stack : List Nat) (prog' : List Sinstr)
    (hs : stack.length < 2) :
    sExecute st stack (sPlus :: prog') = sExecute st stack prog' := by
  rcases stack with _ | ⟨_, _ | ⟨_, _⟩⟩ <;> trivial
@[simp] theorem sExecute_minus_bad
    (st : State) (stack : List Nat) (prog' : List Sinstr)
    (hs : stack.length < 2) :
    sExecute st stack (sMinus :: prog') = sExecute st stack prog' := by
  rcases stack with _ | ⟨_, _ | ⟨_, _⟩⟩ <;> trivial
@[simp] theorem sExecute_mult_bad
    (st : State) (stack : List Nat) (prog' : List Sinstr)
    (hs : stack.length < 2) :
    sExecute st stack (sMult :: prog') = sExecute st stack prog' := by
  rcases stack with _ | ⟨_, _ | ⟨_, _⟩⟩ <;> trivial
-- END SOLUTION

theorem sExecute1 :
    sExecute ∅ [] [sPush 5, sPush 3, sPush 1, sMinus] = [2, 5] := by
  solution!
    rfl

theorem sExecute2 :
    sExecute {X ↦ 3} [3, 4] [sPush 4, sLoad X, sMult, sPlus] =
      [15, 4] := by
  solution!
    rfl
```

:::autogradedHole sExecute
:::

:::gradeTheorem 1 sExecute1
:::

:::dev "Cheng (chengz3)" PotentialImprovement (year := 2026)
`sExecute2` is deliberately not autograded (Rocq: `GRADE_THEOREM 0.5: s_execute2`).
Its natural proofs (`rfl`, `decide`) reduce the string literal in the `X` lookup, and
comparator's kernel replay rejects any such proof
(https://github.com/leanprover/comparator/issues/93), failing the comparison for the
whole submission. Restore `:::gradeTheorem "0.5" sExecute2` once that is fixed.
:::

다음으로, {name}`Aexp`를 스택 기계 프로그램으로 컴파일하는 함수를 작성하세요. 이 프로그램을 실행한 효과는 식의 값을 스택에 넣는 것과 같아야 합니다.

```lean
def sCompile (a : Aexp) : List Sinstr :=
  solution!(match a with
  | .num n        => [sPush n]
  | .id x         => [sLoad x]
  | .plus a₁ a₂   => sCompile a₁ ++ sCompile a₂ ++ [sPlus]
  | .minus a₁ a₂  => sCompile a₁ ++ sCompile a₂ ++ [sMinus]
  | .mult a₁ a₂   => sCompile a₁ ++ sCompile a₂ ++ [sMult])

-- SOLUTION
@[simp] theorem sCompile_num (n : Nat) :
    sCompile (.num n) = [sPush n] := by rfl
@[simp] theorem sCompile_id (x : String) :
    sCompile (.id x) = [sLoad x] := by rfl
@[simp] theorem sCompile_plus (a₁ a₂ : Aexp) :
    sCompile (.plus a₁ a₂) = sCompile a₁ ++ sCompile a₂ ++ [sPlus] := by rfl
@[simp] theorem sCompile_minus (a₁ a₂ : Aexp) :
    sCompile (.minus a₁ a₂) = sCompile a₁ ++ sCompile a₂ ++ [sMinus] := by rfl
@[simp] theorem sCompile_mult (a₁ a₂ : Aexp) :
    sCompile (.mult a₁ a₂) = sCompile a₁ ++ sCompile a₂ ++ [sMult] := by rfl
-- END SOLUTION
```

`sCompile`을 정의했으면, 다음을 증명해서 제대로 동작하는지 테스트하세요.

```lean
theorem sCompile1 :
    sCompile (aexp { X - (2 * Y) }) =
      [sLoad X, sPush 2, sLoad Y, sMult, sMinus] := by
  solution!
    rfl
```

:::autogradedHole sCompile
:::

:::gradeTheorem "1.5" sCompile1
:::
::::

::::exercise (rating := 3) (name := "execute_app") (checkVisibility := false)
실행은 다음과 같은 의미에서 분해할 수 있습니다. 스택 프로그램 `p₁ ++ p₂`를 실행하는 것은 `p₁`을 실행하고, 그 결과로 나온 스택을 가지고 그 스택에서부터 `p₂`를 실행하는 것과 같습니다. 이 사실을 증명하세요.

```lean
theorem execute_app (st : State) (p₁ p₂ : List Sinstr)
    (stack : List Nat) :
    sExecute st stack (p₁ ++ p₂) =
      sExecute st (sExecute st stack p₁) p₂ := by
  solution!
    induction p₁ generalizing p₂ stack with
    | nil => rfl
    | cons a p' ih =>
      cases a with
      | sPush | sLoad => simp_all
      | sPlus | sMinus | sMult =>
        if hs : stack.length < 2 then
          simp [hs, ih]
        else
          rcases stack with _ | ⟨_, _ | ⟨_, _⟩⟩ <;> simp_all
```

:::gradeTheorem 3 execute_app
:::
::::

::::exercise (rating := 3) (name := "compiler_correct") (checkVisibility := false)
이제 앞의 연습문제에서 구현한 컴파일러의 정확성을 증명하겠습니다. 먼저 다음 보조정리를 증명하세요. 증명이 어려워진다면 여러분이 구현한 `sExecute`나 `sCompile`을 더 단순하게 만들 수 있지 않은지 생각해 보세요.

```lean
theorem sCompile_correct_aux (st : State) (a : Aexp) (stack : List Nat) :
    sExecute st stack (sCompile a) = Aexp.eval st a :: stack := by
  solution!
    induction a generalizing st stack with
      (simp_all [List.append_assoc, execute_app] <;> rfl)
```

주 정리는 이 보조정리에서 아주 쉽게 따라 나오는 따름정리일 것입니다.

```lean
theorem sCompile_correct (st : State) (a : Aexp) :
    sExecute st [] (sCompile a) = [Aexp.eval st a] := by
  solution!
    exact sCompile_correct_aux st a []

end StackCompiler
```

:::gradeTheorem "2.5" StackCompiler.sCompile_correct_aux
:::

:::gradeTheorem "0.5" StackCompiler.sCompile_correct
:::
::::

:::::full
::::exercise (rating := 3) (name := "short_circuit") (optional := true)
대부분의 현대 프로그래밍 언어는 불리언 `and`에 "단락(short-circuit)" 평가 규칙을 씁니다. `Bexp.and b₁ b₂`를 평가하려면 먼저 `b₁`을 평가합니다. 그것이 {name}`false`로 평가되면 `b₂`를 평가하지 않고 곧바로 `and` 식 전체가 {name}`false`로 평가됩니다. 그렇지 않으면 `b₂`를 평가해서 `and` 식의 결과를 정합니다.

이런 방식으로 `Bexp.and`를 단락 평가하는 {name}`Bexp.eval`의 다른 버전을 작성하고, 그것이 {name}`Bexp.eval`과 동치임을 증명하세요. (참고: 이것이 성립하는 것은 Imp의 식 평가가 꽤 단순하기 때문일 뿐입니다. 식의 평가가 발산할 수도 있는 더 큰 언어에서는 단락 평가하는 `and`가 원래 것과 동치가 _아닙니다_. 더 많은 프로그램을 종료하게 만들기 때문입니다.)

```lean
def Bexp.evalSC (st : State) (b : Bexp) : Bool := solution!(
  match b with
  | .bool b      =>  b
  | .eq   a₁ a₂  =>  a₁.eval st == a₂.eval st
  | .neq  a₁ a₂  =>  a₁.eval st != a₂.eval st
  | .le   a₁ a₂  =>  decide (a₁.eval st ≤ a₂.eval st)
  | .gt   a₁ a₂  =>  decide (a₁.eval st > a₂.eval st)
  | .not  b₁     =>  !b₁.evalSC st
  | .and  b₁ b₂  =>  match (b₁.evalSC st) with
                    | false => false
                    | true => b₂.evalSC st)

-- SOLUTION
@[simp] theorem Bexp.evalSC_bool (st : State) (b : Bool) :
    (bool b).evalSC st = b := by rfl
@[simp] theorem Bexp.evalSC_eq (st : State) (a₁ a₂ : Aexp) :
    (eq a₁ a₂).evalSC st = (a₁.eval st == a₂.eval st) := by rfl
@[simp] theorem Bexp.evalSC_neq (st : State) (a₁ a₂ : Aexp) :
    (neq a₁ a₂).evalSC st = (a₁.eval st != a₂.eval st) := by rfl
@[simp] theorem Bexp.evalSC_le (st : State) (a₁ a₂ : Aexp) :
    (le a₁ a₂).evalSC st = decide (a₁.eval st ≤ a₂.eval st) := by rfl
@[simp] theorem Bexp.evalSC_gt (st : State) (a₁ a₂ : Aexp) :
    (gt a₁ a₂).evalSC st = decide (a₁.eval st > a₂.eval st) := by rfl
@[simp] theorem Bexp.evalSC_not (st : State) (b : Bexp) :
    (not b).evalSC st = !b.evalSC st := by rfl
@[simp] theorem Bexp.evalSC_and (st : State) (b₁ b₂ : Bexp) :
    (and b₁ b₂).evalSC st =
      match b₁.evalSC st with
      | false => false
      | true => b₂.evalSC st := by rfl
-- END SOLUTION

theorem Bexp.eval_eq_evalSC (st : State) (b : Bexp) :
    b.eval st = b.evalSC st := by
  solution!
    induction b <;> simp_all <;> lia
```
::::
:::::

:::::full
::::exercise (rating := 3) (name := "break_imp") (optional := true)
C나 Java 같은 명령형 언어에는 루프의 실행을 중단하는 `break`나 그와 비슷한 문이 있는 경우가 많습니다. 이 연습문제에서는 Imp에 `break`를 추가하는 방법을 생각해 봅니다. 먼저 명령의 언어에 경우를 하나 더 추가해야 합니다. `break`는 Lean의 예약된 키워드이므로 `brk`로 줄여 쓰겠습니다.

```lean
namespace Imp.Break

inductive Com where
  | skip
  | brk                          -- <--- NEW
  | asgn (x : Ident) (a : Aexp)
  | seq (c₁ c₂ : Com)
  | cond (b : Bexp) (c₁ c₂ : Com)
  | whileDo (b : Bexp) (c : Com)
```

:::details "표기법 구현: 명령, 매크로 규칙"
```lean
namespace Com

open Lean

scoped macro_rules
  | `(imp { $s }) => do
    let stx ← match s with
      | `(imp_com| skip) => ``(Com.skip)
      | `(imp_com| brk) => ``(Com.brk)
      | `(imp_com| $x:ident) => do Imp.Elab.elabMetavarOnlyIdent "command" (← ``(Com)) x
      | `(imp_com| $c₁ ; $c₂) =>
        ``(Com.seq (imp {$c₁}) (imp {$c₂}))
      | `(imp_com| $x:ident := $a) =>
          match Imp.Elab.classifyIdent? x with
          | some (.object, name) =>
              let nameLit : Term := ⟨Syntax.mkStrLit name⟩
              ``(Com.asgn $nameLit (aexp {$a}))
          | some (.metavar, _) => ``(Com.asgn $x (aexp {$a}))
          | none => Macro.throwErrorAt x "invalid bare identifier"
      | `(imp_com| if ($b) {$c₁} else {$c₂}) =>
        ``(Com.cond (bexp {$b}) (imp {$c₁}) (imp {$c₂}))
      | `(imp_com| while ($b) {$c}) =>
        ``(Com.whileDo (bexp {$b}) (imp {$c}))
      | `(imp_com| ~$c) => `(($c : Com))
      | _ => Macro.throwUnsupported
    return Imp.Elab.withSourceInfoOf s stx

end Com

open scoped Com

namespace Delab
open Lean PrettyPrinter Imp.Delab

@[app_unexpander Com.brk]
private def unexpandComBrk : Unexpander
  | _ => `(imp { $(mkIdent `brk):ident })

attribute [app_unexpander Com.skip] unexpandComSkip
attribute [app_unexpander Com.asgn] unexpandComAsgn
attribute [app_unexpander Com.seq] unexpandComSeq
attribute [app_unexpander Com.cond] unexpandComCond
attribute [app_unexpander Com.whileDo] unexpandComWhileDo

end Delab
```

```lean
/-- info: imp {brk} : Com -/
#guard_msgs in
#check imp {brk}
```
:::

다음으로 `brk`의 동작을 정의해야 합니다. 비형식적으로 말하면, 명령의 순차 안에서 `brk`가 실행될 때마다 그 순차의 실행을 멈추고, 자신을 감싸는 가장 안쪽 루프가 종료해야 한다는 신호를 보냅니다. (감싸는 루프가 하나도 없으면 프로그램 전체가 그냥 종료합니다.) 최종 상태는 `brk` 문이 실행된 시점의 상태와 같아야 합니다.

한 가지 중요한 점은 어떤 `brk`를 감싸는 루프가 여러 개일 때 어떻게 할 것인가입니다. 이런 경우 `brk`는 _가장 안쪽_ 루프만 종료해야 합니다. 따라서 다음을 실행한 뒤에는...

```display
    X := 0;
    Y := 1;
    while (0 ≠ Y) {
      while (true) {
        brk
      };
      X := 1;
      Y := Y - 1
    }
```

... `X`의 값이 {lean}`0`이 아니라 {lean}`1`이어야 합니다.

이 동작을 표현하는 한 가지 방법은, 명령의 평가가 `brk` 문을 실행하는지를 나타내는 매개변수를 평가 관계에 하나 더 추가하는 것입니다.

```lean
inductive Result : Type where
  | sContinue
  | sBreak

open Result
```

`st =[ c ]=> st' // s`라는 구문은 `c`를 상태 `st`에서 시작하면 상태 `st'`에서 종료하고, 그와 함께 자신을 둘러싼 가장 안쪽 루프(또는 프로그램 전체)가 즉시 빠져나가야 한다는 신호(`s = sBreak`)나 실행을 정상적으로 계속해야 한다는 신호(`s = sContinue`) 중 하나를 보낸다는 뜻으로 쓰겠습니다.

`st =[ c ]=> st' // s` 관계의 정의는 앞에서 보인 일반적인 평가 관계(`st =[ c ]=> st'`)의 정의와 아주 비슷합니다. 종료 신호만 적절히 처리해 주면 됩니다.

- 명령이 `skip`이면 상태는 바뀌지 않고, 감싸는 루프가 있다면 그 실행은 정상적으로 계속될 수 있습니다.

- 명령이 `brk`이면 상태는 바뀌지 않지만 {name}`sBreak` 신호를 보냅니다.

- 명령이 대입이면 상태에서 그 변수의 바인딩을 그에 맞게 갱신하고, 실행을 정상적으로 계속할 수 있다는 신호를 보냅니다.

- 명령이 `if (b) {c₁} else {c₂}` 형태라면 원래의 Imp 의미론과 같은 방식으로 상태를 갱신합니다. 다만 선택된 분기를 실행해서 나온 신호도 함께 전파합니다.

- 명령이 순차 `c₁ ; c₂`라면 먼저 `c₁`을 실행합니다. 그 결과가 {name}`sBreak`라면 `c₂`의 실행을 건너뛰고 {name}`sBreak` 신호를 둘러싼 문맥으로 전파합니다. 이때 결과 상태는 `c₁`만 실행해서 얻은 상태와 같습니다. 그렇지 않다면 `c₁`을 실행한 뒤에 얻은 상태에서 `c₂`를 실행하고, 거기서 나온 신호를 전파합니다.

- 마지막으로 `while (b) {c}` 꼴의 루프는 의미론이 이전과 거의 같습니다. 유일한 차이는 `b`가 {name}`true`로 평가될 때 `c`를 실행하고 그것이 보내는 신호를 확인한다는 점입니다. 그 신호가 {name}`sContinue`이면 원래의 의미론처럼 실행을 진행합니다. 그렇지 않으면 루프의 실행을 멈추고, 결과 상태는 현재 반복을 실행해서 나온 상태와 같습니다. 어느 경우든 `brk`는 가장 안쪽 루프만 종료하므로, `while`은 {name}`sContinue` 신호를 보냅니다.

위 설명을 바탕으로 `Com.EvalR` 관계의 정의를 완성하세요.

```lean
inductive Com.EvalR : Com → State → State → Result → Prop where
  | skip {st : State} : EvalR (imp {skip}) st st sContinue
  -- SOLUTION
  | brk {st : State}  : EvalR (imp {brk}) st st sBreak
  | asgn {st : State} {a : Aexp} {n : Nat} {x : Ident}
      (h : a.eval st = n) :
      EvalR (imp {x := a}) st (x →ₜ n ; st) sContinue
  | seqContinue {c₁ c₂ : Com} {st st' st'' : State} {s : Result}
      (h₁ : EvalR c₁ st st' sContinue)
      (h₂ : EvalR c₂ st' st'' s) :
      EvalR (imp {c₁; c₂}) st st'' s
  | seqBreak {c₁ c₂ : Com} {st st' : State}
      (h : EvalR c₁ st st' sBreak) :
      EvalR (imp {c₁; c₂}) st st' sBreak
  | ifTrue {st st' : State} {b : Bexp} {c₁ c₂ : Com} {s : Result}
      (hb : b.eval st = true) (hc : EvalR c₁ st st' s) :
      EvalR (imp {if (b) {c₁} else {c₂}}) st st' s
  | ifFalse {st st' : State} {b : Bexp} {c₁ c₂ : Com} {s : Result}
      (hb : b.eval st = false) (hc : EvalR c₂ st st' s) :
      EvalR (imp {if (b) {c₁} else {c₂}}) st st' s
  | whileFalse {b : Bexp} {st : State} {c : Com}
      (hb : b.eval st = false) :
      EvalR (imp {while (b) {c}}) st st sContinue
  | whileContinue {st st' st'' : State} {b : Bexp} {c : Com}
      (hb : b.eval st = true) (hc : EvalR c st st' sContinue)
      (hloop : EvalR (imp {while (b) {c}}) st' st'' sContinue) :
      EvalR (imp {while (b) {c}}) st st'' sContinue
  | whileBreak {st st' : State} {b : Bexp} {c : Com}
      (hb : b.eval st = true) (hc : EvalR c st st' sBreak) :
      EvalR (imp {while (b) {c}}) st st' sContinue
  -- END SOLUTION

scoped notation:40 st0:41 " =[ " c " ]=> " st1:41 " // " s:41 =>
    Com.EvalR c st0 st1 s
```

:::instructors
We don't make the notation with `c:imp_com` since it would need the custom `macro_rules`
and elaborators which for a one-off thing are not worth the noise.
:::

이제 여러분이 정의한 관계에 대해 다음 성질들을 증명하세요.

```lean
theorem break_ignore {c : Com} (st st' : State) {s : Result}
  (h : st =[ imp { brk ; c } ]=> st' // s) :
  st = st' := by
  solution!
    inversion h with
    | seqContinue st'' h₁ h₂ =>
      inversion h₁
    | seqBreak h =>
      inversion h
      rfl
```

```lean
theorem while_continue {b : Bexp} {c : Com} {st st' : State} {s : Result}
  (h : st =[ imp { while (b) {c} } ]=> st' // s) :
  s = sContinue := by
  solution!
    inversion h <;> rfl
```

```lean
theorem while_stops_on_break {b : Bexp} {c : Com} {st st' : State}
    (h₁ : b.eval st = true)
    (h₂ : st =[ imp { c } ]=> st' // sBreak) :
    st =[ imp { while (b) {c} } ]=> st' // sContinue := by
  solution!
    exact .whileBreak h₁ h₂
```

```lean
theorem seq_continue {c₁ c₂ : Com} {st st' st'' : State}
  (h₁ : st =[ imp { c₁ } ]=> st' // sContinue)
  (h₂ : st' =[ imp { c₂ } ]=> st'' // sContinue) :
  st =[ imp { c₁ ; c₂ } ]=> st'' // sContinue := by
  solution!
    exact .seqContinue h₁ h₂
```

```lean
theorem seq_stops_on_break {c₁ c₂ : Com} {st st' : State}
  (h : st =[ imp { c₁ } ]=> st' // sBreak) :
  st =[ imp { c₁ ; c₂ } ]=> st' // sBreak := by
  solution!
    exact .seqBreak h
```
::::
:::::

:::::full
::::exercise (rating := 3) (name := "while_break_true") (optional := true)
while 루프가 종료한 뒤에도 루프 조건이 참이라면, 안쪽 명령이 break로 루프를 빠져나왔을 수밖에 없음을 증명하세요.
```lean
theorem while_break_true {b : Bexp} {c : Com} {st st' : State}
  (h₁ : st =[ imp { while (b) {c} } ]=> st' // sContinue)
  (h₂ : b.eval st' = true) :
  ∃ st'', st'' =[ imp { c } ]=> st' // sBreak := by
  solution!
    generalize heq : (imp {while (b) {c}}) = c' at h₁
    generalize hr : sContinue = s at h₁ ⊢
    induction h₁ with (inversion heq; try lia)
    | whileContinue _ _ _ _ ih₂ =>
      apply ih₂ <;> try lia
    | @whileBreak st =>
      exists st
```
::::
:::::

:::::full
::::exercise (rating := 4) (name := "ceval_deterministic") (optional := true)
여러분이 정의한 관계가 결정적임을 증명하세요.
```lean
theorem ceval_deterministic {c : Com} {st st₁ st₂ : State}
  {s₁ s₂ : Result}
  (h₁ : st =[ imp { c } ]=> st₁ // s₁)
  (h₂ : st =[ imp { c } ]=> st₂ // s₂) :
  st₁ = st₂ ∧ s₁ = s₂ := by
  solution!
    induction h₁ generalizing st₂ s₂ with (try (inversion h₂ <;> lia))
    | seqContinue h₁' h₂' ih₁ ih₂ =>
      inversion h₂ with
      | seqContinue h₁ h₂ =>
        obtain ⟨eq₁, _⟩ := ih₁ h₁
        inversion eq₁
        apply ih₂
        assumption
      | seqBreak h =>
        specialize ih₁ h
        lia
    | seqBreak _ ih =>
      inversion h₂ with
      | seqContinue h₁ _ =>
        specialize ih h₁
        lia
      | seqBreak =>
        apply ih
        assumption
    | ifTrue _ _ ih =>
      inversion h₂ with
      | ifTrue _ hc' => exact ih hc'
      | ifFalse => lia
    | ifFalse _ _ ih =>
      inversion h₂ with
      | ifTrue => lia
      | ifFalse _ hc' => exact ih hc'
    | whileContinue hb hc hloop ihc ihloop =>
      inversion h₂ with
      | whileFalse => lia
      | whileBreak hb' hc' =>
        specialize ihc hc'
        lia
      | whileContinue hb' hc' hloop' =>
        obtain ⟨eq₁, _⟩ := ihc hc'
        inversion eq₁
        apply ihloop
        assumption
    | whileBreak hb hc ih =>
      inversion h₂ with
      | whileFalse => lia
      | whileBreak hb' hc' =>
        obtain ⟨eq₁, _⟩ := ih hc'
        inversion eq₁
        lia
      | whileContinue hb' hc' hloop' =>
        specialize ih hc'
        lia
```
::::
:::::

:::::full
```lean
end Imp.Break
```
:::::

:::dev PotentialImprovement
Should this exercise be un-hidden?  It needs a tiny bit more
material to be really interesting, though it also leads to a
very interesting exercise in Hoare2.
:::

:::ignore
```lean -show
/- 많은 프로그래밍 언어에는 예외를 발생시키고 처리하는
메커니즘이 있습니다. 이 문제(위의 `brk` 연습문제를
변형한 것)에서는 `throw`라는 예외 하나만 있는 아주 단순한
버전을 실험해 보겠습니다. 먼저 명령의 언어에 경우를 더
추가해야 합니다. `throw` 예외를 발생시키는 경우와 그 예외를
잡는 경우입니다. -/

namespace Imp.Throw

inductive Com where
  | skip
  | throw                        -- <--- NEW
  | tryCatch (c₁ c₂ : Com)       -- <--- NEW
  | asgn (x : Ident) (a : Aexp)
  | seq (c₁ c₂ : Com)
  | cond (b : Bexp) (c₁ c₂ : Com)
  | whileDo (b : Bexp) (c : Com)

/-- Exception handling: `try {c₁} catch {c₂}` -/
syntax:max "try " "{" imp_com "}" ppHardSpace "catch" ppHardSpace
  "{" imp_com "}" : imp_com

-- INSTRUCTORS: Copy of template com

namespace Com

open Lean

scoped macro_rules
  | `(imp { $s }) => do
    let stx ← match s with
      | `(imp_com| skip) => ``(Com.skip)
      | `(imp_com| throw) => ``(Com.throw)
      | `(imp_com| try {$c₁} catch {$c₂}) =>
        ``(Com.tryCatch (imp {$c₁}) (imp {$c₂}))
      | `(imp_com| $x:ident) => ``(($x : Com))
      | `(imp_com| $c₁ ; $c₂) =>
        ``(Com.seq (imp {$c₁}) (imp {$c₂}))
      | `(imp_com| $x:ident := $a) =>
        ``(Com.asgn $x (aexp {$a}))
      | `(imp_com| if ($b) {$c₁} else {$c₂}) =>
        ``(Com.cond (bexp {$b}) (imp {$c₁}) (imp {$c₂}))
      | `(imp_com| while ($b) {$c}) =>
        ``(Com.whileDo (bexp {$b}) (imp {$c}))
      | `(imp_com| ~$c) => `(($c : Com))
      | _ => Macro.throwUnsupported
    return Imp.Elab.withSourceInfoOf s stx

end Com

open scoped Com

namespace Delab
open Lean PrettyPrinter Imp.Delab

@[app_unexpander Com.throw]
private def unexpandComThrow : Unexpander
  | _ => `(imp { $(mkIdent `throw):ident })

@[app_unexpander Com.tryCatch]
private def unexpandComTryCatch : Unexpander
  | `($_ $c₁ $c₂) =>
      `(imp { try { $(getImp c₁) } catch { $(getImp c₂) } })
  | _ => throw ()

attribute [app_unexpander Com.skip] unexpandComSkip
attribute [app_unexpander Com.asgn] unexpandComAsgn
attribute [app_unexpander Com.seq] unexpandComSeq
attribute [app_unexpander Com.cond] unexpandComCond
attribute [app_unexpander Com.whileDo] unexpandComWhileDo

end Delab

/-- info: imp {try {X := 1; throw} catch {Y := 2}} : Com -/
#guard_msgs in
#check imp {try {X := 1; throw} catch {Y := 2}}

/- 다음으로 `throw`의 동작을 정의해야 합니다. 비형식적으로
말하면, `throw`가 실행될 때마다 이 명령의 실행을 즉시 멈추고
자신을 감싸는 가장 가까운 `try`의 `catch` 절을 실행하기
시작합니다.

이 효과를 얻는 간단한 방법은, 명령의 평가가 `throw` 문을
실행하는지를 나타내는 매개변수를 평가 관계에 하나 더
추가하는 것입니다. -/

inductive Status : Type where
  | sNormal
  | sThrow

open Status

/- 직관적으로 `st =[ c ]=> st' // s`는 `c`를 상태 `st`에서 시작하면
상태 `st'`에서 종료하고, 그와 함께 예외가 발생했다는
신호(`s = sThrow`)나 실행을 정상적으로 계속할 수 있다는
신호(`s = sNormal`) 중 하나를 보낸다는 뜻입니다.

- 명령이 `skip`이면 상태는 바뀌지 않고, 감싸는 루프가 있다면
  그 실행은 정상적으로 계속될 수 있습니다.

- 명령이 `throw`이면 상태는 바뀌지 않지만 `sThrow` 신호를
  보냅니다.

- 명령이 `try`이면 먼저 첫 번째 하위 명령을 실행합니다. 그것이
  정상적으로 종료하면 `try` 전체가 같은 상태에서 종료하고,
  예외와 함께 종료하면 대신 두 번째 하위 명령을
  실행합니다.

- 명령이 대입이면 상태에서 그 변수의 바인딩을 그에 맞게
  갱신하고, 실행을 정상적으로 계속할 수 있다는 신호를
  보냅니다.

- 명령이 `if (b) {c₁} else {c₂}` 형태라면 원래의 Imp 의미론과
  같은 방식으로 상태를 갱신합니다. 다만 선택된 분기를
  실행해서 나온 신호도 함께
  전파합니다.

- 명령이 순차 `c₁ ; c₂`라면 먼저 `c₁`을 실행합니다.
  그 결과가 `sThrow`라면 `c₂`의 실행을 건너뛰고 `sThrow` 신호를
  둘러싼 문맥으로 전파합니다. 이때 결과 상태는 `c₁`만 실행해서
  얻은 상태와 같습니다. 그렇지 않다면 `c₁`을 실행한 뒤에 얻은
  상태에서 `c₂`를 실행하고,
  거기서 나온 신호를 전파합니다.

- 마지막으로 `while (b) {c}` 꼴의 루프에서는, `b`가 `true`로
  평가될 때 `c`를 실행하고 그것이 보내는 신호를 확인합니다.
  그 신호가 `sNormal`이면 원래의 의미론처럼 실행을 진행합니다.
  그렇지 않으면 루프의 실행을 멈추고
  `sThrow` 신호를 보냅니다.

위 설명을 바탕으로
`Com.EvalR` 관계의 정의를 완성하세요. -/

-- INSTRUCTORS: Copy of template eval

inductive Com.EvalR : Com → State → State → Status → Prop where
  | skip {st : State} : EvalR (imp {skip}) st st sNormal
  -- SOLUTION
  | throw {st : State} : EvalR (imp {throw}) st st sThrow
  | tryNormal {c₁ c₂ : Com} {st st' : State}
      (h : EvalR c₁ st st' sNormal) :
      EvalR (imp {try {c₁} catch {c₂}}) st st' sNormal
  | tryThrow {c₁ c₂ : Com} {st st' st'' : State} {s : Status}
      (h₁ : EvalR c₁ st st' sThrow)
      (h₂ : EvalR c₂ st' st'' s) :
      EvalR (imp {try {c₁} catch {c₂}}) st st'' s
  | asgn {st : State} {a : Aexp} {n : Nat} {x : Ident}
      (h : a.eval st = n) :
      EvalR (imp {x := a}) st (x →ₜ n ; st) sNormal
  | seqNormal {c₁ c₂ : Com} {st st' st'' : State} {s : Status}
      (h₁ : EvalR c₁ st st' sNormal)
      (h₂ : EvalR c₂ st' st'' s) :
      EvalR (imp {c₁; c₂}) st st'' s
  | seqThrow {c₁ c₂ : Com} {st st' : State} (h : EvalR c₁ st st' sThrow) :
      EvalR (imp {c₁; c₂}) st st' sThrow
  | ifTrue {st st' : State} {b : Bexp} {c₁ c₂ : Com} {s : Status}
      (hb : b.eval st = true) (hc : EvalR c₁ st st' s) :
      EvalR (imp {if (b) {c₁} else {c₂}}) st st' s
  | ifFalse {st st' : State} {b : Bexp} {c₁ c₂ : Com} {s : Status}
      (hb : b.eval st = false) (hc : EvalR c₂ st st' s) :
      EvalR (imp {if (b) {c₁} else {c₂}}) st st' s
  | whileFalse {b : Bexp} {st : State} {c : Com}
      (hb : b.eval st = false) :
      EvalR (imp {while (b) {c}}) st st sNormal
  | whileNormal {st st' st'' : State} {b : Bexp} {c : Com} {s : Status}
      (hb : b.eval st = true) (hc : EvalR c st st' sNormal)
      (hloop : EvalR (imp {while (b) {c}}) st' st'' s) :
      EvalR (imp {while (b) {c}}) st st'' s
  | whileThrow {st st' : State} {b : Bexp} {c : Com}
      (hb : b.eval st = true) (hc : EvalR c st st' sThrow) :
      EvalR (imp {while (b) {c}}) st st' sThrow
  -- END SOLUTION

scoped notation:40 st0:41 " =[ " c " ]=> " st1:41 " // " s:41 =>
    Com.EvalR c st0 st1 s

-- LATER: It would be good to have some examples that verify
-- that their implementation does the right thing on a few unit
-- tests!

/- 여러분의 정의로 다음 예제를 증명할 수 있어야 합니다. -/

example :
    ∅ =[ imp { try {X := 1; throw; X := 2} catch {Y := X} } ]=>
      {Y ↦ 1, X ↦ 1} // sNormal := by
  solution!
    apply Com.EvalR.tryThrow
    · apply Com.EvalR.seqNormal (Com.EvalR.asgn (by rfl))
      exact Com.EvalR.seqThrow Com.EvalR.throw
    · apply Com.EvalR.asgn (by rfl)

/- 이제 여러분이 정의한 `Com.EvalR`에 대해
   다음 성질들을 증명하세요. -/

-- LATER: see comments in the break exercise

theorem ceval_deterministic_throw {c : Com} {st st₁ st₂ : State}
    {s₁ s₂ : Status}
    (h₁ : st =[ imp { c } ]=> st₁ // s₁)
    (h₂ : st =[ imp { c } ]=> st₂ // s₂) :
    st₁ = st₂ ∧ s₁ = s₂ := by
  solution!
    induction h₁ generalizing st₂ s₂ with (try (inversion h₂ <;> lia))
    | tryNormal _ ih =>
      inversion h₂ with
      | tryNormal h => exact ih h
      | tryThrow h _ =>
        specialize ih h
        lia
    | tryThrow _ _ ih₁ ih₂ =>
      inversion h₂ with
      | tryNormal h =>
        specialize ih₁ h
        lia
      | tryThrow h₁' h₂' =>
        obtain ⟨hst, _⟩ := ih₁ h₁'
        subst hst
        exact ih₂ h₂'
    | seqNormal _ _ ih₁ ih₂ =>
      inversion h₂ with
      | seqNormal h₁' h₂' =>
        obtain ⟨hst, _⟩ := ih₁ h₁'
        subst hst
        exact ih₂ h₂'
      | seqThrow h =>
        specialize ih₁ h
        lia
    | seqThrow _ ih =>
      inversion h₂ with
      | seqNormal h _ =>
        specialize ih h
        lia
      | seqThrow h => exact ih h
    | ifTrue _ _ ih =>
      inversion h₂ with
      | ifTrue _ hc' => exact ih hc'
      | ifFalse => lia
    | ifFalse _ _ ih =>
      inversion h₂ with
      | ifTrue => lia
      | ifFalse _ hc' => exact ih hc'
    | whileNormal hb hc hloop ihc ihloop =>
      inversion h₂ with
      | whileFalse => lia
      | whileNormal hb' hc' hloop' =>
        obtain ⟨hst, _⟩ := ihc hc'
        subst hst
        exact ihloop hloop'
      | whileThrow hb' hc' =>
        specialize ihc hc'
        lia
    | whileThrow hb hc ih =>
      inversion h₂ with
      | whileFalse => lia
      | whileNormal hb' hc' _ =>
        specialize ih hc'
        lia
      | whileThrow hb' hc' =>
        obtain ⟨hst, _⟩ := ih hc'
        subst hst
        exact ⟨by rfl, by rfl⟩

end Imp.Throw
```
:::

:::::full
::::exercise (rating := 4) (name := "add_for_loop") (optional := true)
명령의 언어에 C 스타일의 `for` 루프를 추가하고, `for` 루프의 의미론을 정의하도록 `Com.EvalR`의 정의를 갱신한 다음, 이 파일의 모든 증명이 Lean에서 통과되도록 필요한 곳에 `for` 루프에 대한 경우를 추가하세요.

`for` 루프는 다음을 매개변수로 가져야 합니다. (a) 처음에 실행되는 문, (b) 루프를 계속할지 정하기 위해 루프의 매 반복마다 실행되는 검사, (c) 루프의 각 반복이 끝날 때 실행되는 문, (d) 루프의 본문을 이루는 문. (`for` 루프를 위한 구체적인 표기법을 만드는 것까지 신경 쓸 필요는 없지만, 원한다면 그것도 자유롭게 시도해 보세요.)
::::
:::::

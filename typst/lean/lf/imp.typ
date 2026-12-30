#import "/lib/sf.typ": *
#show: chapter

= Imp: 간단한 명령형 프로그램 <lf-Imp>

이 장에서는 Lean을 다른 대상을 연구하는 도구로 쓰는 방법을 좀 더 본격적으로 살펴봅니다. 사례 연구로 삼을 대상은 Imp라는 _간단한 명령형 프로그래밍 언어_로, C나 Java 같은 흔히 쓰이는 주류 언어의 아주 작은 핵심 부분만을 담고 있습니다.

다음은 Imp로 작성한, 익숙한 수학 함수입니다.

#display(```
Z := X;
Y := 1;
while (Z ≠ 0) {
  Y := Y * Z;
  Z := Z - 1
}
```)

여기서는 Imp의 _구문_과 _의미론_을 정의하는 데 집중합니다. 이 권의 뒷부분에서는 _프로그램 동치_에 관한 이론을 전개하고, 명령형 프로그램에 대해 추론하는 데 널리 쓰이는 논리인 _호어 논리_를 소개합니다.

Imp는 세 층으로 나누어 쌓아 올립니다. 첫 번째 층인 _산술식과 불리언 식_의 핵심 언어는 별도의 장인 #link(<lf-Slang>)[_Slang_]에서 다루므로, 그 장을 먼저 읽으세요. 그 장에서는 산술식(`Aexp`)과 불리언 식(`Bexp`)의 추상 구문, 재귀 _함수_와 귀납적 _관계_라는 두 가지 방식으로 정의한 평가(둘이 동치임도 증명합니다), 그리고 작은 프로그램 변환인 `optimize0plus`와 그 정확성 증명을 다룹니다. 그 장의 식에는 _변수가 없습니다_.

이 장은 거기서 이어집니다. 먼저 식에 _변수_를 더해 확장하고, 그다음에 대입, 조건문, 순차 실행, 루프로 이루어진 _명령_의 언어를 추가합니다.

== 변수가 있는 식 <lf-Imp--1>

다시 Imp를 정의하는 일로 돌아갑시다. 다음으로 할 일은 산술식과 불리언 식에 변수를 더하는 것입니다. 단순하게 하기 위해, 모든 변수는 전역 변수이고 수만 담는다고 가정하겠습니다.

=== 상태 <lf-Imp--1-1>

변수를 조회해서 현재 값을 알아내야 하므로, _Logical Foundations_의 `Typeclasses` 장에 나온 전체 맵을 사용하겠습니다. _기계 상태_(또는 그냥 _상태_)는 프로그램 실행 중 어느 시점에서의 모든 변수의 현재 값을 나타냅니다.

단순하게 하기 위해, 어떤 프로그램이든 유한 개의 변수만 언급할 수 있는데도 상태는 _모든_ 변수에 대해 정의되어 있다고 가정합니다. 각 변수는 자연수를 저장하므로 상태를 문자열(변수 이름)에서 `Nat`으로 가는 전체 맵으로 나타내고, 저장소의 기본값으로는 `0`을 쓰겠습니다.

변수 식별자의 타입에 `Ident`라는 이름을 붙입니다. 지금은 그냥 `String`일 뿐이지만, 이름을 붙여 두면 의도가 더 분명해집니다.

```lean
open scoped MyGetElem

abbrev Ident := String
abbrev State := TotalMap Ident Nat
```

=== 구문 <lf-Imp--1-2>

앞에서 다룬 산술식에 생성자 하나만 더 넣으면 변수를 추가할 수 있습니다. (이것은 #link(<lf-Slang>)[Slang] 장의 변수 없는 버전을 대신하는 새로운 `Aexp`입니다.)

```lean
inductive Aexp where
  | num (n : Nat)
  | id (x : Ident)                -- NEW
  | plus (a₁ a₂ : Aexp)
  | minus (a₁ a₂ : Aexp)
  | mult (a₁ a₂ : Aexp)
```

`Bexp`의 정의는 이제 새로운 `Aexp`를 참조한다는 점만 빼면 바뀌지 않습니다.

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

=== 표기법 <lf-imp-notations>

Imp 프로그램을 더 쉽게 읽고 쓸 수 있도록 표기법을 몇 가지 도입합니다.

관례상, 우리의 표기법은 라틴 대문자로 시작하는 식별자를 언제나 글자 그대로 Imp의 이름으로 취급합니다. 따라서 `X`, `Y`, `Z`는 Imp 변수입니다. 한편 (`a`나 `c`처럼) 라틴 소문자로 시작하는 이름은 Lean 변수로 취급하는데, `Bexp` 리터럴인 `true`/`false`만은 예외입니다. Imp 프로그램 안에 Lean 변수를 쓸 수 있으면 나중에 Imp 프로그램에 관한 정리를 써야 할 때 쓸모가 있습니다. 변수가 아닌 Lean 항 `e`의 경우, `~e`라고 쓰면 `e`를 Imp 구문 안에 끼워 넣을 수 있습니다. 이 책에서 이 기능을 쓸 일은 드물며, 쓰게 되면 그때마다 짚어 드리겠습니다.

#details(summary: [표기법 구현: 산술식])[
아래 블록들이 어떻게 맞물리는지 간단히 설명하면 다음과 같습니다.

- `declare_syntax_cat` 지시어는 Lean의 문법에 `imp_aexp`라는 새 비단말 기호를 추가합니다. 비단말 기호는 아래에서 더 추가할 것입니다.
- 각 `syntax` 지시어는 문법의 생성 규칙 하나를 정의합니다. 그중 일곱 개는 `imp_aexp` 범주 자체를 만듭니다. 처음 두 개는 수 리터럴과 식별자를 `imp_aexp`로 만들고, 다음 세 개는 (우선순위와 결합성을 정하는 표시를 달고) 더 큰 식을 만들며, 마지막 두 개는 묶기 위한 괄호와, Lean으로 되돌아가는 탈출 기호 `~`입니다. 여덟 번째인 `aexp { … }`는 Lean 자체의 `term` 범주에 속하는 생성 규칙으로, 이것 덕분에 보통의 Lean 코드 안에 Imp 식을 쓸 수 있습니다.
- 마지막으로 `macro_rules`를 써서 `imp_aexp` 비단말 기호의 각 생성 규칙을 Lean 식으로 번역합니다.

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
]

#details(summary: [표기법 구현: 불리언 식])[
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
]

#details(summary: [표기법 구현: 불리언 식, 매크로 규칙])[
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
]

```lean
#check aexp { 3 + (X * 2) }
#check bexp { true ∧ ¬(X ≤ 4) }
#check fun x:Aexp => aexp { 3 + x }
#check fun x:Aexp => aexp { 3 + ~(Aexp.mult x x) }
```

#details(summary: [표기법 구현: 식을 다시 출력하기])[
여기서는 `Aexp`와 `Bexp`를 위한 _역정교화기_(delaborator)를 한 벌 작성합니다. 역정교화기는 `macro_rules`의 반대쯤 되는 것으로, _정교화_(elaboration)를 거친 항을 사용자에게 다시 보기 좋게 출력하는 데 쓰입니다.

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
]

식을 보기 좋게 출력한 결과가 원래 형태와 정확히 일치하지 않을 수도 있습니다. 예를 들어 `aexp { 3 + (X * 2) }`에서 `X * 2`를 둘러싼 괄호는 출력되지 않는데, 이 괄호가 불필요하다는 것을 괄호 삽입기(parenthesizer)가 알고 있기 때문입니다.

```lean
/-- info: aexp {3 + X * 2} : Aexp -/
#guard_msgs in
#check aexp { 3 + (X * 2) }

/-- info: bexp {true ∧ ¬ (X ≤ 4)} : Bexp -/
#guard_msgs in
#check bexp { true ∧ ¬(X ≤ 4) }
```

=== 평가 <lf-Imp--1-4>

이제 산술 평가기와 불리언 평가기를 확장해서, 상태 `st`를 추가 인자로 받아 변수를 처리하게 해야 합니다. 변수는 Logical Foundations 책의 `Typeclasses` 장에 나온 맵 인덱싱 표기법 `st[x]`로 상태에서 조회합니다. 이 표기법이 동작하도록 앞에서 `open scoped MyGetElem`을 썼는데, 이렇게 하면 모듈에서 표기법처럼 스코프가 한정된 항목만 열립니다.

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

== 명령 <lf-Imp--2>

이제 Imp _명령_(또는 _문_)의 구문과 동작을 정의할 준비가 되었습니다. 비형식적으로, 명령 `c`는 다음 BNF 문법으로 기술됩니다.

```bnf
c ::= "skip"
    | x ":=" a
    | c ";" c
    | "if" "(" b ")" "{" c "}" "else" "{" c "}"
    | "while" "(" b ")" "{" c "}" ;
```

다음은 명령의 추상 구문에 대한 형식적 정의입니다.

```lean
inductive Com where
  | skip
  | asgn (x : Ident) (a : Aexp)
  | seq (c₁ c₂ : Com)
  | cond (b : Bexp) (c₁ c₂ : Com)
  | whileDo (b : Bexp) (c : Com)
```

#details(summary: [표기법 구현: 명령, 매크로 규칙])[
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
]

#details(summary: [표기법 구현: 명령을 다시 출력하기])[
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
]

예를 들어 다음은 팩토리얼 함수를 다시 형식적 정의로 쓴 것입니다. 이 명령이 종료하면 변수 `Y`에는 `X`의 초기값의 팩토리얼이 들어 있습니다. (이 장의 맨 처음에 나온 구체적인 Imp 프로그램과 비교해 보세요.)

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

역정교화기를 등록해 두었으므로, 정의해 둔 프로그램을 `#print`로 살펴볼 수 있습니다. 이 명령은 저장된 정의를 같은 구문으로 보기 좋게 출력합니다(즉 역정교화합니다).

```lean
#print fact_in_lean
```

#output(severity: "information", ```
def fact_in_lean : Com :=
imp {Z := X; Y := 1; while (Z ≠ 0) {Y := Y * Z; Z := Z - 1}}
```)

=== 표기법 풀어 보기 <lf-Imp--2-1>

표기법은 큰 그림을 파악하는 데 유용하지만, 때로는 표기법을 꺼서 파싱된 구조를 평범한 항으로 보는 것이 도움이 됩니다. 다음과 같이 (`Typeclasses` 장에서 잠깐 언급한) `set_option pp.notation false`를 쓰면 됩니다.

```lean
#check imp { X := X + 1 }
```

#output(severity: "information", ```
imp {X := X + 1} : Com
```)

```lean
set_option pp.notation false in
#check imp { X := X + 1 }
```

#output(severity: "information", ```
Com.asgn "X" ((Aexp.id "X").plus (Aexp.num 1)) : Com
```)

=== 더 많은 예제 <lf-Imp--2-2>

예제를 몇 개 더 보겠습니다.

대입:

```lean
def plus2 : Com := imp { X := X + 2 }
def multXandYinZ : Com := imp { Z := X * Y }
```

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

무한 루프:

```lean
def loop : Com := imp { while (true) { skip } }
```

== 명령 평가하기 <lf-Imp--3>

다음으로 Imp 명령을 평가한다는 것이 무슨 뜻인지 정의해야 합니다. 그런데 `while` 루프가 반드시 종료하지는 않는다는 사실 때문에 평가 함수를 정의하기가 까다롭습니다.

=== 함수로서의 평가 (실패한 시도) <lf-Imp--3-1>

좀 더 전통적인 언어였다면 평가 함수를 다음과 같이 정의할 수 있을 것입니다.

#code-role("error")[```lean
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
```]

#output(severity: "error", ```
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
```)

Lean은 이런 정의를 받아들이지 않습니다. 정의하려는 함수가 종료한다는 보장이 없기 때문입니다. 실제로 이 함수는 항상 종료하지는 _않습니다_. 완전한 `Com.eval`을 위의 `loop` 프로그램에 적용하면 영원히 실행됩니다. Lean은 프로그래밍 언어일 뿐 아니라 일관된 논리이기도 하려고 하므로, 종료하지 않을 가능성이 있는 함수는 모두 거부해야 합니다.

다음은 Lean이 종료하지 않는 재귀 함수를 허용한다면 무엇이 잘못될지 보여 주는 예입니다.

#code-role("error")[```lean
theorem loop_false (n : Nat) : False := loop_false n
```]

즉 `False` 같은 명제를 증명할 수 있게 되는데(`loop_false 0`이 `False`의 증명이 됩니다), 이는 논리적 일관성에 재앙이 될 것입니다.

따라서 완전한 `Com.eval`은 모든 입력에 대해 종료하지는 않으므로 Lean으로 작성할 수 없습니다. 적어도 추가적인 요령과 우회 방법 없이는 말이지요.

=== 관계로서의 평가 <lf-Imp--3-2>

더 나은 방법이 있습니다. `Com.eval`을 _함수_가 아닌 _관계_로 정의하는 것입니다. 즉 #link(<lf-Slang>)[Slang] 장에서 `Aexp.EvalR`에 대해 한 것처럼, 결과를 `State`가 아닌 `Prop`로 만듭니다.

이것은 중요한 변화입니다. 어색한 우회 방법에서 벗어나게 해 줄 뿐 아니라, 정의에 더 큰 유연성을 줍니다. 예를 들어 언어에 `any` 같은 비결정적 기능을 추가한다면 평가의 정의도 비결정적이어야 합니다. 즉 전함수가 아닐 뿐 아니라 아예 함수조차 아니게 됩니다!

=== 연산 의미론 <lf-Imp--3-3>

`Com.EvalR` 관계에는 `st =[ c ]=> st'`이라는 표기법을 쓰겠습니다. `st =[ c ]=> st'`은 시작 상태 `st`에서 프로그램 `c`를 실행하면 끝 상태 `st'`이 된다는 뜻입니다. 이것은 "`c`는 상태 `st`를 `st'`으로 옮긴다"라고 읽을 수 있습니다.

다음은 평가의 비형식적 정의로, 읽기 쉽도록 추론 규칙으로 나타냈습니다.

#display(centered: true, ```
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
```)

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

#details(summary: [표기법 구현: 명령])[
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
]

#code-role("experiment")[```lean
#check ∅ =[ skip ]=> ∅
```]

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

전체 맵 갱신 표기법(`→ₜ`)은 입력하기 번거로우므로, `KVPair`를 이용한 `{}` 표기법을 선호합니다.

위 증명에서 `EvalR.asgn`의 전제를 `rfl`로 증명하면 편리합니다. 이 택틱이 우변의 값을 계산하고, 그 값을 이용해 `st'`을 결정할 수 있기 때문입니다.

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

#code-role("error")[```lean
example : ∅ =[ X := 2; Y := 3 ]=> {Y ↦ 3, X ↦ 2} := by
  apply EvalR.seq
  · apply EvalR.asgn
    simp -- `simp`는 메타변수에 값을 할당하지 않으므로 통하지 않습니다
  · sorry
```]

하지만 `st'`을 직접 지정해 두기만 하면 `simp`를 쓸 수 있습니다.

```lean
example : ∅ =[ X := 2; Y := 3 ]=> {Y ↦ 3, X ↦ 2} := by
  apply EvalR.seq (st' := {X ↦ 2})
  · apply EvalR.asgn
    simp
  · apply EvalR.asgn
    simp
```

#exercise(stars: 2, name: "ceval_example₂")[
```lean
theorem ceval_example₂ :
    ∅ =[
      X := 0;
      Y := 1;
      Z := 2
    ]=> {Z ↦ 2, Y ↦ 1, X ↦ 0} := by
  sorry
```
]

#quiz[
다음 명제는 증명할 수 있을까요?

#display(```
∀ (c : Com) (st st' : State),
  st =[ skip; c ]=> st' →
  st =[ c ]=> st'
```)

(A) 예    (B) 아니요    (C) 잘 모르겠음

#solution[
#code-role("unsaved")[```lean
theorem quiz1_answer (c : Com) (st st' : State)
    (h : st =[ skip; c ]=> st') : st =[ c ]=> st' := by
  inversion h with
  | seq smid h₁ h₂ =>
    inversion h₁
    exact h₂
```]
]
]

#quiz[
다음 명제는 증명할 수 있을까요?

#display(```
∀ (c₁ c₂ : Com) (st st' : State),
  st =[ c₁; c₂ ]=> st' →
  st =[ c₁ ]=> st →
  st =[ c₂ ]=> st'
```)

(A) 예    (B) 아니요    (C) 잘 모르겠음

#solution[
예. 이 답은 `ceval_deterministic`에 의존하므로 뒤에서(`quiz2_answer`) 제시합니다.
]
]

#quiz[
다음 명제는 증명할 수 있을까요?

#display(```
∀ (b : Bexp) (c : Com) (st st' : State),
  st =[ if (b) { c } else { c } ]=> st' →
  st =[ c ]=> st'
```)

(A) 예    (B) 아니요    (C) 잘 모르겠음

#solution[
#code-role("unsaved")[```lean
theorem quiz3_answer (b : Bexp) (c : Com) (st st' : State)
    (h : st =[ if (b) { c } else { c } ]=> st') :
    st =[ c ]=> st' := by
  inversion h with
  | ifTrue hb hc => exact hc
  | ifFalse hb hc => exact hc
```]
]
]

#quiz[
다음 명제는 증명할 수 있을까요?

#display(```
∀ (b : Bexp),
  (∀ st, b.eval st = true) →
  ∀ (c : Com) (st : State),
  ¬ ∃ st', st =[ while (b) { c } ]=> st'
```)

(A) 예    (B) 아니요    (C) 잘 모르겠음

#solution[
#code-role("unsaved")[```lean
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
```]
]
]

#quiz[
다음 명제는 증명할 수 있을까요?

#display(```
∀ (b : Bexp) (c : Com) (st : State),
  (¬ ∃ st', st =[ while (b) { c } ]=> st') →
  ∀ st'', b.eval st'' = true
```)

(A) 예    (B) 아니요    (C) 잘 모르겠음

#solution[
이 주장은 _거짓_이므로 증명할 수 없습니다. 증명은 시작하자마자 막혀 버립니다.

#code-role("error")[```lean
theorem quiz5_answer (b : Bexp) (c : Com) (st : State)
    (H : ¬ ∃ st', st =[ while (b) { c } ]=> st') :
    ∀ st'', b.eval st'' = true := by
  intro st''
  -- 더 이상 진행할 수 없습니다. 주장이 거짓이니까요!
```]
]
]

=== 평가의 결정성 <lf-Imp--3-4>

평가를 계산적 정의에서 관계적 정의로 바꾼 것은 좋은 선택입니다. 평가가 전함수여야 한다는 인위적인 요구 조건에서 벗어나게 해 주기 때문입니다. 하지만 이로 인해 질문이 하나 생깁니다. 관계적 정의는 정말로 부분 _함수_일까요? 같은 명령을 같은 상태에서 평가해 서로 다른 두 최종 상태에 도달할 수도 있을까요? 사실 그런 일은 일어날 수 없습니다. `Com.EvalR`은 부분 함수가 _맞습니다_.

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

다음은 `ceval_deterministic` 덕분에 증명할 수 있는 흥미로운 성질입니다. (위의 두 번째 퀴즈 문제의 답이기도 합니다.)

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

#exercise(stars: 3, name: "pupToN", optional: true)[
`1`부터 `X`까지(양 끝 포함)의 수를 모두 더해 변수 `Y`에 담는 Imp 프로그램을 작성하세요. 여러분의 프로그램은 `pup_to_2_ceval`에 나온 대로 상태를 갱신해야 하므로, 이 정리를 거꾸로 분석해서 작성해야 할 프로그램을 알아낼 수 있습니다. 이 정리의 증명은 꽤 길어질 것입니다.

```lean
def pupToN : Com := sorry
```

```lean
theorem pup_to_2_ceval :
    {X ↦ 2} =[ pupToN ]=>
      {X ↦ 0, Y ↦ 3, X ↦ 1, Y ↦ 2, Y ↦ 0, X ↦ 2} := by
  sorry
```
]

== Imp 프로그램에 대한 추론 <lf-Imp--4>

Imp 프로그램에 대해 추론하는 더 체계적이고 강력한 기법은 다음 장에서 다루겠지만, 지금도 날것 그대로의 정의만 가지고 (다소 저수준의 방식이기는 해도) 몇 가지를 해 볼 수 있습니다. 이 절에서는 그런 예를 몇 가지 살펴봅니다.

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

#exercise(stars: 3, name: "multXandYinZ_spec", optional: true, manual: true)[
`multXandYinZ`의 명세를 진술하고 증명하세요.

```lean
--  여기를 채우세요
```
]

#exercise(stars: 3, name: "loop_never_stops", optional: true)[
힌트: `loop`가 종료한다는 것을 보여 주는, 가정된 유도에 대한 귀납법으로 진행하세요. 대부분의 경우는 곧바로 모순이므로 한 단계 만에 해결할 수 있습니다(불가능한 명령 등식에 `simp`/`contradiction`을 쓰면 됩니다).

```lean
theorem loop_never_stops (st st' : State) :
    ¬ (st =[ loop ]=> st') := by
  sorry
```
]

#exercise(stars: 3, name: "no_whiles_eqv")[
다음 함수는 while 루프가 없는 프로그램에 대해서만 `true`를 냅니다. `inductive`를 써서 `c`에 while 루프가 없을 때 그리고 그때에만 성립하는 성질 `Com.NoWhilesR`을 작성하고, 이것이 `Com.no_whiles`와 동치임을 증명하세요.

```lean
def Com.no_whiles (c : Com) : Bool :=
  match c with
  | imp {skip} => true
  | imp {x := a} => true
  | imp {c₁; c₂} => no_whiles c₁ && no_whiles c₂
  | imp {if (b) {ct} else {cf}} => no_whiles ct && no_whiles cf
  | imp {while (b) {c}} => false

inductive Com.NoWhilesR : Com → Prop where
  --  여기를 채우세요

theorem no_whiles_eqv (c : Com) :
    c.no_whiles = true ↔ Com.NoWhilesR c := by
  sorry
```
]

#exercise(stars: 4, name: "no_whiles_terminating")[
다음 정리는 `while` 루프가 없는 Imp 프로그램은 항상 종료한다는 것을 말합니다. 이를 증명하세요.

```lean
theorem no_whiles_terminating {c : Com} (st : State)
    (h : Com.NoWhilesR c) :
    ∃ st', st =[ c ]=> st' := by
  sorry
```
]

== 사례 연구 (선택 사항) <lf-Imp--5>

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

마지막으로, 이 모든 것을 하나로 엮을 수 있습니다\...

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

상태를 이리저리 들여다보고 정의를 펼치는 이 모든 수고를, 더 강력한 보조정리나 더 균일한 추론 원리(또는 둘 다)로 덜 수 있지 않을까 하는 생각이 들 수도 있습니다\... 사실 그것이 바로 #xlink(<plf-Hoare>)[Hoare] 장들의 요점입니다!

#exercise(stars: 4, name: "subtract_slowly_spec", optional: true)[
위에서 본 `factCom`의 명세와 아래의 불변식을 길잡이 삼아 `subtract_slowly`의 명세를 증명하세요.

```lean
def SsInvariant (n z : Nat) (st : State) : Prop :=
  st[Z] - st[X] = z - n

--  여기를 채우세요
```
]

== 추가 연습문제 <lf-Imp--6>

#exercise(stars: 3, name: "stack_compiler")[
예전 HP 계산기, Forth나 Postscript 같은 프로그래밍 언어, 그리고 Java Virtual Machine 같은 추상 기계는 모두 _스택_을 이용해 산술식을 평가합니다. 예를 들어 다음 식은

#display(```
(2*3)+(3*(4-2))
```)

다음과 같이 쓰이고

#display(```
      2 3 * 3 4 2 - * +
```)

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

스택에 원소가 두 개보다 적을 때 `sPlus`, `sMinus`, `sMult` 명령어를 만나면 무엇을 해야 하는지는 정해져 있지 않다는 점에 유의하세요. 어떤 의미에서는 무엇을 하든 상관없습니다. 올바른 컴파일러라면 이런 잘못된 프로그램을 절대 내놓지 않을 테니까요. 하지만 뒤에 나올 연습문제를 위해서는 문제가 되는 명령어를 건너뛰고 다음 명령어로 계속 진행하는 것이 가장 좋습니다.

```lean
def sExecute (st : State) (stack : List Nat) (prog : List Sinstr) :
    List Nat :=
  sorry

--  여기를 채우세요

theorem sExecute1 :
    sExecute ∅ [] [sPush 5, sPush 3, sPush 1, sMinus] = [2, 5] := by
  sorry

theorem sExecute2 :
    sExecute {X ↦ 3} [3, 4] [sPush 4, sLoad X, sMult, sPlus] =
      [15, 4] := by
  sorry
```

다음으로, `Aexp`를 스택 기계 프로그램으로 컴파일하는 함수를 작성하세요. 이 프로그램을 실행한 효과는 식의 값을 스택에 넣는 것과 같아야 합니다.

```lean
def sCompile (a : Aexp) : List Sinstr :=
  sorry

--  여기를 채우세요
```

`sCompile`을 정의했으면, 다음을 증명해서 제대로 동작하는지 테스트하세요.

```lean
theorem sCompile1 :
    sCompile (aexp { X - (2 * Y) }) =
      [sLoad X, sPush 2, sLoad Y, sMult, sMinus] := by
  sorry
```
]

#exercise(stars: 3, name: "execute_app")[
실행은 다음과 같은 의미에서 분해할 수 있습니다. 스택 프로그램 `p₁ ++ p₂`를 실행하는 것은 `p₁`을 실행하고, 그 결과로 나온 스택을 가지고 그 스택에서부터 `p₂`를 실행하는 것과 같습니다. 이 사실을 증명하세요.

```lean
theorem execute_app (st : State) (p₁ p₂ : List Sinstr)
    (stack : List Nat) :
    sExecute st stack (p₁ ++ p₂) =
      sExecute st (sExecute st stack p₁) p₂ := by
  sorry
```
]

#exercise(stars: 3, name: "compiler_correct")[
이제 앞의 연습문제에서 구현한 컴파일러의 정확성을 증명하겠습니다. 먼저 다음 보조정리를 증명하세요. 증명이 어려워진다면 여러분이 구현한 `sExecute`나 `sCompile`을 더 단순하게 만들 수 있지 않은지 생각해 보세요.

```lean
theorem sCompile_correct_aux (st : State) (a : Aexp) (stack : List Nat) :
    sExecute st stack (sCompile a) = Aexp.eval st a :: stack := by
  sorry
```

주 정리는 이 보조정리에서 아주 쉽게 따라 나오는 따름정리일 것입니다.

```lean
theorem sCompile_correct (st : State) (a : Aexp) :
    sExecute st [] (sCompile a) = [Aexp.eval st a] := by
  sorry

end StackCompiler
```
]

#exercise(stars: 3, name: "short_circuit", optional: true)[
대부분의 현대 프로그래밍 언어는 불리언 `and`에 "단락(short-circuit)" 평가 규칙을 씁니다. `Bexp.and b₁ b₂`를 평가하려면 먼저 `b₁`을 평가합니다. 그것이 `false`로 평가되면 `b₂`를 평가하지 않고 곧바로 `and` 식 전체가 `false`로 평가됩니다. 그렇지 않으면 `b₂`를 평가해서 `and` 식의 결과를 정합니다.

이런 방식으로 `Bexp.and`를 단락 평가하는 `Bexp.eval`의 다른 버전을 작성하고, 그것이 `Bexp.eval`과 동치임을 증명하세요. (참고: 이것이 성립하는 것은 Imp의 식 평가가 꽤 단순하기 때문일 뿐입니다. 식의 평가가 발산할 수도 있는 더 큰 언어에서는 단락 평가하는 `and`가 원래 것과 동치가 _아닙니다_. 더 많은 프로그램을 종료하게 만들기 때문입니다.)

```lean
def Bexp.evalSC (st : State) (b : Bexp) : Bool := sorry

--  여기를 채우세요

theorem Bexp.eval_eq_evalSC (st : State) (b : Bexp) :
    b.eval st = b.evalSC st := by
  sorry
```
]

#exercise(stars: 3, name: "break_imp", optional: true)[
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

#details(summary: [표기법 구현: 명령, 매크로 규칙])[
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
]

다음으로 `brk`의 동작을 정의해야 합니다. 비형식적으로 말하면, 명령의 순차 안에서 `brk`가 실행될 때마다 그 순차의 실행을 멈추고, 자신을 감싸는 가장 안쪽 루프가 종료해야 한다는 신호를 보냅니다. (감싸는 루프가 하나도 없으면 프로그램 전체가 그냥 종료합니다.) 최종 상태는 `brk` 문이 실행된 시점의 상태와 같아야 합니다.

한 가지 중요한 점은 어떤 `brk`를 감싸는 루프가 여러 개일 때 어떻게 할 것인가입니다. 이런 경우 `brk`는 _가장 안쪽_ 루프만 종료해야 합니다. 따라서 다음을 실행한 뒤에는\...

#display(```
    X := 0;
    Y := 1;
    while (0 ≠ Y) {
      while (true) {
        brk
      };
      X := 1;
      Y := Y - 1
    }
```)

\... `X`의 값이 `0`이 아니라 `1`이어야 합니다.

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
- 명령이 `brk`이면 상태는 바뀌지 않지만 `sBreak` 신호를 보냅니다.
- 명령이 대입이면 상태에서 그 변수의 바인딩을 그에 맞게 갱신하고, 실행을 정상적으로 계속할 수 있다는 신호를 보냅니다.
- 명령이 `if (b) {c₁} else {c₂}` 형태라면 원래의 Imp 의미론과 같은 방식으로 상태를 갱신합니다. 다만 선택된 분기를 실행해서 나온 신호도 함께 전파합니다.
- 명령이 순차 `c₁ ; c₂`라면 먼저 `c₁`을 실행합니다. 그 결과가 `sBreak`라면 `c₂`의 실행을 건너뛰고 `sBreak` 신호를 둘러싼 문맥으로 전파합니다. 이때 결과 상태는 `c₁`만 실행해서 얻은 상태와 같습니다. 그렇지 않다면 `c₁`을 실행한 뒤에 얻은 상태에서 `c₂`를 실행하고, 거기서 나온 신호를 전파합니다.
- 마지막으로 `while (b) {c}` 꼴의 루프는 의미론이 이전과 거의 같습니다. 유일한 차이는 `b`가 `true`로 평가될 때 `c`를 실행하고 그것이 보내는 신호를 확인한다는 점입니다. 그 신호가 `sContinue`이면 원래의 의미론처럼 실행을 진행합니다. 그렇지 않으면 루프의 실행을 멈추고, 결과 상태는 현재 반복을 실행해서 나온 상태와 같습니다. 어느 경우든 `brk`는 가장 안쪽 루프만 종료하므로, `while`은 `sContinue` 신호를 보냅니다.

위 설명을 바탕으로 `Com.EvalR` 관계의 정의를 완성하세요.

```lean
inductive Com.EvalR : Com → State → State → Result → Prop where
  | skip {st : State} : EvalR (imp {skip}) st st sContinue
  --  여기를 채우세요

scoped notation:40 st0:41 " =[ " c " ]=> " st1:41 " // " s:41 =>
    Com.EvalR c st0 st1 s
```

이제 여러분이 정의한 관계에 대해 다음 성질들을 증명하세요.

```lean
theorem break_ignore {c : Com} (st st' : State) {s : Result}
  (h : st =[ imp { brk ; c } ]=> st' // s) :
  st = st' := by
  sorry
```

```lean
theorem while_continue {b : Bexp} {c : Com} {st st' : State} {s : Result}
  (h : st =[ imp { while (b) {c} } ]=> st' // s) :
  s = sContinue := by
  sorry
```

```lean
theorem while_stops_on_break {b : Bexp} {c : Com} {st st' : State}
    (h₁ : b.eval st = true)
    (h₂ : st =[ imp { c } ]=> st' // sBreak) :
    st =[ imp { while (b) {c} } ]=> st' // sContinue := by
  sorry
```

```lean
theorem seq_continue {c₁ c₂ : Com} {st st' st'' : State}
  (h₁ : st =[ imp { c₁ } ]=> st' // sContinue)
  (h₂ : st' =[ imp { c₂ } ]=> st'' // sContinue) :
  st =[ imp { c₁ ; c₂ } ]=> st'' // sContinue := by
  sorry
```

```lean
theorem seq_stops_on_break {c₁ c₂ : Com} {st st' : State}
  (h : st =[ imp { c₁ } ]=> st' // sBreak) :
  st =[ imp { c₁ ; c₂ } ]=> st' // sBreak := by
  sorry
```
]

#exercise(stars: 3, name: "while_break_true", optional: true)[
while 루프가 종료한 뒤에도 루프 조건이 참이라면, 안쪽 명령이 break로 루프를 빠져나왔을 수밖에 없음을 증명하세요.

```lean
theorem while_break_true {b : Bexp} {c : Com} {st st' : State}
  (h₁ : st =[ imp { while (b) {c} } ]=> st' // sContinue)
  (h₂ : b.eval st' = true) :
  ∃ st'', st'' =[ imp { c } ]=> st' // sBreak := by
  sorry
```
]

#exercise(stars: 4, name: "ceval_deterministic", optional: true)[
여러분이 정의한 관계가 결정적임을 증명하세요.

```lean
theorem ceval_deterministic {c : Com} {st st₁ st₂ : State}
  {s₁ s₂ : Result}
  (h₁ : st =[ imp { c } ]=> st₁ // s₁)
  (h₂ : st =[ imp { c } ]=> st₂ // s₂) :
  st₁ = st₂ ∧ s₁ = s₂ := by
  sorry
```
]

```lean
end Imp.Break
```

#exercise(stars: 4, name: "add_for_loop", optional: true)[
명령의 언어에 C 스타일의 `for` 루프를 추가하고, `for` 루프의 의미론을 정의하도록 `Com.EvalR`의 정의를 갱신한 다음, 이 파일의 모든 증명이 Lean에서 통과되도록 필요한 곳에 `for` 루프에 대한 경우를 추가하세요.

`for` 루프는 다음을 매개변수로 가져야 합니다. (a) 처음에 실행되는 문, (b) 루프를 계속할지 정하기 위해 루프의 매 반복마다 실행되는 검사, (c) 루프의 각 반복이 끝날 때 실행되는 문, (d) 루프의 본문을 이루는 문. (`for` 루프를 위한 구체적인 표기법을 만드는 것까지 신경 쓸 필요는 없지만, 원한다면 그것도 자유롭게 시도해 보세요.)
]

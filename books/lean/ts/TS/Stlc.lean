import SFLMeta
import TS.StlcCommon
import TS.Smallstep

open Verso.Genre Manual
open SFLMeta

#doc (Manual) "Stlc: 단순 타입 람다 계산법" =>
%%%
tag := "Stlc"
htmlSplit := .never
file := some "Stlc"
%%%

:::instructors
This chapter needs about one (80-minute) lecture.  It
makes up maybe half of a good weekly homework assignment.
:::

:::dev "Benjamin Pierce (bcpierce00)" PotentialImprovement
Anthony's comments later in the course:

I had a few students want to discuss material from References;
in particular the Objects section. The difficulty seemed to
result from a few things coming together:

- We don't talk about closures in the course...

- ... because we said we'd work with closed terms in our own
languages. This left some students unclear what an "open" term
is.

- We defined program identifiers at a global scope for
convenience, so some students inferred that a lambda term with
a free x is referring to some kind of global variable x. This
confuses how local bindings introduced by let connect to the
languages we've implemented.

TA field report: the connection to OO classes made a lot of
sense, but lexical scope took some work to get to and I don't
know that it really clicked.

So, it seems like we need to emphasize closures and lexical scope
here!  Also, in the references chapter, we need to be more
explicit about how the OO examples reduce.

This might also be an argument for trying the coercion approach to
variable names.
:::

:::dev PotentialImprovement
There are a bunch of slides from earlier offerings of
CIS500 that might be useful additions to the TERSE notes.
  https://www.seas.upenn.edu/~cis500/cis500-f06/lectures/1002.pdf
  https://www.seas.upenn.edu/~cis500/cis500-f06/lectures/1004.pdf
:::

::::full
단순 타입 람다 계산법(STLC)은 _함수 추상화_라는 핵심 개념을 담고 있는 아주 작은 핵심 계산법입니다. 이 개념은 현실의 프로그래밍 언어라면 거의 어디에나 어떤 형태로든(함수, 프로시저, 메서드 등) 등장합니다.

이 계산법(구문, 작은 걸음 의미론, 타이핑 규칙)과 그 주요 성질(진행과 보존)을 형식화할 때는 {ref "Smallstep"}[앞 장]과 정확히 같은 방식을 따릅니다. 새로운 기술적 어려움은 {deftech (key := "variable binding")}_변수 바인딩_과 {deftech (key := "substitution")}_치환_이라는 메커니즘에서 생깁니다. 이것들을 다루려면 품이 좀 듭니다.
::::

::::terse
Our job for this chapter: Formalize a small _functional_
language and its type system.

Language: The _simply typed lambda-calculus_ (STLC).
   - A small subset of Lean's built-in functional language...
   - ...but we'll use different concrete syntax (to avoid
     confusion, and for consistency with standard treatments)

Main new technical challenges:
  - variable binding
  - substitution
::::

:::slidebreak
:::

STLC는 유명한 {deftech (key := "lambda cube")}_람다 큐브_({deftech (key := "Barendregt Cube")}_Barendregt 큐브_라고도 합니다)의 왼쪽 아래 앞 모서리에 자리합니다. 람다 큐브는 이 단순한 핵심에 덧붙일 수 있는 세 가지 기능 묶음을 시각화한 것입니다.

:::diagramWithAlt
```diagram (cssWidth := "28em") (texWidth := "20em")
SFLMeta.Diagrams.lambdaCubeDiagram
```

```
                          Calculus of Constructions
 type operators +--------+
               /|       /|
              / |      / |
polymorphism +--------+  |
             |  |     |  |
             |  +-----|--+
             | /      | /
             |/       |/
             +--------+ dependent types
           STLC
```
:::

큐브의 아래에서 위로 올라가는 것은 {lean}`∀ α : Type, α → α` 같은 {deftech (key := "polymorphic types")}_다형적 타입_을 추가하는 것에 해당합니다. 다형성_만_ 추가하면 유명한 Girard-Reynolds 계산법인 System F가 됩니다.

앞에서 뒤로 가는 것은 {name}`List` 같은 _타입 연산자_를 추가하는 것에 해당합니다.

왼쪽에서 오른쪽으로 가는 것은 {lean}`∀ n m : Nat, n = m` 같은 _의존 타입_을 추가하는 것에 해당합니다.

세 가지 기능을 모두 합친 뒤쪽 오른쪽 위 모서리는 {deftech (key := "Calculus of Constructions")}_구성 계산법(Calculus of Constructions)_이라고 부릅니다. Coquand와 Huet가 처음 연구한 이 계산법은 Lean 논리의 토대를 이룹니다.

# 개요

::::full
STLC는 몇 가지 _기본 타입_(불리언, 수, 문자열 등)의 모음 위에 세워집니다. 기본 타입을 정확히 무엇으로 고르는지는 그다지 중요하지 않으므로(무엇을 고르든 언어의 정의와 그 이론적 성질은 똑같이 성립합니다), 간결함을 위해 지금은 `Bool` 하나만 두기로 합시다. 다음 장에서는 기본 타입을 더 추가하는 방법을 살펴보고, 그 뒤의 장들에서는 순수 STLC에 쌍, 레코드, 서브타이핑, 가변 상태 같은 다른 유용한 구성 요소를 더해 풍부하게 만들 것입니다.

불리언 상수와 조건문에서 출발하여 다음 세 가지를 추가합니다.
    - 변수
    - 함수 추상화
    - 적용

그러면 STLC 항 `t`에 대해 다음과 같은 추상 구문 생성자 모음을 얻습니다(먼저 비형식적인 BNF 표기법으로 적고, 아래에서 형식화합니다).
::::

::::terse
Begin with some set of _base types_ (here, just `Bool`)

Add: variables, function abstractions, and applications

Informal grammar for terms (where `x` and `t` stand for arbitrary variables
and terms):
::::

```bnf
t ::= x ("변수")
    | "λ" x ":" T "." t ("추상화")
    | t t ("적용")
    | "true" ("상수 true")
    | "false" ("상수 false")
    | "if" t "then" t "else" t ("조건문") ;
```

::::full
함수 추상화 `λx:T. t`에 있는 그리스 문자 λ("람다")에서 이 계산법의 이름이 나왔습니다. 변수 `x`를 함수의 _매개변수_라고 하고, 항 `t`를 함수의 _본문_이라고 합니다. 표기 `:T`는 함수를 적용할 수 있는 인자의 _타입_을 지정합니다.

STLC의 타입에는 불리언 상수 `true`와 `false`, 그리고 불리언을 내놓는 더 복잡한 계산들을 분류하는 `Bool`과, (Lean에서와 마찬가지로) 함수를 분류하는 _화살표 타입_이 있습니다.
::::

::::terse
The _types_ of the STLC include the base type `Bool` for
boolean values and arrow types for functions.
::::

```bnf
T ::= "Bool"
    | T "→" T ;
```

:::slidebreak
:::

STLC 항의 몇 가지 예:

: `λx:Bool. x`

  불리언에 대한 항등 함수.

: `(λx:Bool. x) true`

  불리언에 대한 항등 함수를 불리언 `true`에 적용한 것.

: `λx:Bool. if x then false else true`

  불리언 "not" 함수.

: `λx:Bool. true`

  모든 (불리언) 인자를 `true`로 보내는 상수 함수.

:::slidebreak
:::

: `λx:Bool. λy:Bool. x`

  불리언 두 개를 받아 첫 번째를 반환하는 두 인자 함수.

  ::::full
  (Lean에서와 마찬가지로, 람다 계산법의 두 인자 함수는 실제로는 본문 역시 한 인자 함수인 한 인자 함수입니다.)
  ::::

: `(λx:Bool. λy:Bool. x) false true`

  불리언 두 개를 받아 첫 번째를 반환하는 두 인자 함수를 불리언 `false`와 `true`에 적용한 것.

  ::::full
  (Lean에서와 마찬가지로 적용은 왼쪽으로 결합합니다. 즉, 이 식은 `((λx:Bool. λy:Bool. x) false) true`로 파싱됩니다.)
  ::::

: `λf:Bool → Bool. f (f true)`

  (불리언에서 불리언으로 가는) _함수_ `f`를 인자로 받아 `f`를 `true`에 적용하고, 그 결과에 다시 `f`를 적용하는 고차 함수.

: `(λf:Bool → Bool. f (f true)) (λx:Bool. false)`

  같은 고차 함수를 항상 `false`를 내놓는 함수에 적용한 것.

:::slidebreak
:::

::::full
마지막 두 예에서 보듯이 STLC는 {deftech (key := "higher-order")}_고차_ 함수의 언어입니다. 즉, 다른 함수를 인자로 받거나 다른 함수를 결과로 반환하는(혹은 둘 다인) 함수를 작성할 수 있습니다.

STLC에는 _이름 있는_ 함수를 정의하는 기본 구문이 없습니다. 즉, 모든 함수는 "익명"입니다. {ref "MoreStlc"}[MoreStlc] 장에서 이름 있는 함수를 쉽게 추가할 수 있음을 보게 될 것입니다. 사실 이름을 붙이고 바인딩하는 근본 메커니즘은 정확히 같습니다.
::::

이제 앞의 예들을 각각의 타입과 함께 다시 살펴봅시다.

- `λx:Bool. x`는 `Bool → Bool` 타입을 가집니다

- `(λx:Bool. x) true`는 `Bool` 타입을 가집니다

- `λx:Bool. if x then false else true`는 `Bool → Bool` 타입을 가집니다

- `λx:Bool. true`는 `Bool → Bool` 타입을 가집니다

- `λx:Bool. λy:Bool. x`는 `Bool → Bool → Bool` 타입(즉, `Bool → (Bool → Bool)`)을 가집니다

- `(λx:Bool. λy:Bool. x) false true`는 `Bool` 타입을 가집니다

마지막 두 고차 함수 예는 일부러 목록에서 뺐습니다. 이들의 타입을 알아내는 것이 이어지는 퀴즈의 주제입니다.

::::terse
Note that _all_ functions are anonymous.

We'll see how to add named function declarations as "syntactic
sugar" in the {ref "MoreStlc"}[MoreStlc] chapter.
::::

:::slidebreak
:::

::::quiz
다음 항의 타입은 무엇일까요?

```display
λf:Bool → Bool. f (f true)
```

(A) `Bool → (Bool → Bool)`

(B) `(Bool → Bool) → Bool`

(C) `Bool → Bool`

(D) `Bool`

(E) 위의 어느 것도 아님
::::

:::quizSolution
(B) `(Bool → Bool) → Bool`
:::

::::quiz
그럼 이 항의 타입은 어떨까요?

```display
(λf:Bool → Bool. f (f true)) (λx:Bool. false)
```

(A) `Bool → (Bool → Bool)`

(B) `(Bool → Bool) → Bool`

(C) `Bool → Bool`

(D) `Bool`

(E) 위의 어느 것도 아님
::::

:::quizSolution
(D) `Bool`
:::

# 구문

이제 STLC의 구문을 형식화합니다.

```lean
namespace Stlc

open scoped MyGetElem
```

## 타입

```lean
inductive Ty where
  | bool
  | arrow (τ₁ τ₂ : Ty)
```

## 항

```lean
inductive Tm where
  | var (x : String)
  | app (t₁ t₂ : Tm)
  | abs (x : String) (τ : Ty) (t : Tm)
  | tru
  | fls
  | ite (c t e : Tm)
```

:::slidebreak
:::

위의 생성자들은 STLC 구문을 정확하게 표현해 주지만, 이것들로 직접 쓴 식은 금세 읽기 어려워집니다. {ref "Types"}[Types] 장에서 했던 것처럼, 구체 구문을 갖추려면 표기법 마술이 좀 필요합니다...

STLC 구문은 `<{ ... }>` 괄호 안에 씁니다. 예를 들어 `<{ λ X : Bool . X }>`는 항 {lean}`Tm.abs "X" Ty.bool (Tm.var "X")`를 나타냅니다.

::::full
이 표기법은 _임의의_ STLC 구문 조각에 대한 정의와 증명도 지원해야 합니다. 예를 들어 어떤 정리는 임의의 STLC 항과 타입을 나타내는 Lean 변수 `t : Tm`과 `τ : Ty`를 도입할 수 있습니다. 그러면 괄호 안에 `<{ λ X : τ . t }>`라고 쓸 수 있습니다. 여기서 `X`는 표현하려는 STLC 항 안의 변수 이름이고, `τ`와 `t`는 이 식을 둘러싼 정리의 Lean 변수를 가리킵니다.

표기법은 이름 붙이는 관례로 이 두 가지 쓰임을 구별하며, STLC를 다루는 장들 내내 이 관례를 따릅니다.

- 라틴 대문자로 시작하는 이름은 글자 그대로 STLC 구문 안의 이름으로 받아들입니다. 따라서 `X`, `Y`, `Z`는 STLC 항 변수입니다. 이런 이름은 Lean 식별자 하나여야 하며 점을 포함할 수 없습니다. {ref "Sub"}[Sub] 장에서 보게 될, 이름 붙은 기본 타입이 있는 언어에서는 `A`, `Int`, `Bool` 같은 이름이 그 타입들을 가리킵니다.
- 소문자나 그리스 문자로 시작하는 이름은 이를 둘러싼 정의나 증명의 Lean 변수를 가리킵니다. 덕분에 별도의 기호 없이 문자열에는 흔히 쓰는 이름 `x`와 `y`를, 항에는 `t`와 `u`를, 타입에는 `τ`를, 문맥에는 `Γ`를 쓸 수 있습니다.
- 더 큰 Lean 식을 끼워 넣으려면 그 앞에 `~` 기호를 붙입니다. 예를 들어 `<{ ~(Tm.var "X") t }>`는 식 {lean}`Tm.var "X"`를 함수로, Lean 변수 `t`를 그 인자로 끼워 넣습니다. 대문자로 시작하는 Lean 변수를 끼워 넣을 때도 같은 탈출이 필요합니다. 탈출하지 않은 대문자 이름은 STLC 이름으로 간주되기 때문입니다.

이 대문자 관례는 구체적인 STLC 예제와 `<{ ... }>` 괄호 안에 나오는 실제 변수 이름에 적용됩니다. 반면 문법, 추론 규칙, 일반적인 설명에서는 `x`, `t`, `T` 같은 기호가 임의의 변수 이름, 항, 타입을 나타냅니다. 이런 도식적 기호에는 관례적인 소문자 표기를 그대로 씁니다.

::::

::::terse
We write STLC syntax inside `<{ ... }>` brackets. Capital Latin names are
literal STLC names. Lowercase and Greek names refer to Lean variables in the
surrounding proof. Larger Lean expressions are inserted with `~`.
::::

::::details "표기법 구현"
```lean
syntax:50 "if " stlcTm:51 " then " stlcTm:50 " else " stlcTm:50 : stlcTm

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
  subst := `Stlc.subst
  hasType := `Stlc.HasType

def boolTyHandler : TyElabHandler :=
  fun _recur k T => do
    match T with
    | `(stlcTy| Bool) =>
        return mkConst ``Ty.bool
    | _ => k T

def tyHandlers : TyElabHandler :=
  boolTyHandler.orElse (commonTyHandler language)

partial def elabTy : TyElab :=
  tyHandlers elabTy <| unsupportedTy language

def boolTmHandler : TmElabHandler :=
  fun recur k Γ free t => do
    match t with
    | `(stlcTm| true) => do
        return (mkConst ``Tm.tru, free)
    | `(stlcTm| false) => do
        return (mkConst ``Tm.fls, free)
    | `(stlcTm| Bool) => do
        throwError "`Bool` is not a valid term."
    | `(stlcTm| if $c:stlcTm then $t:stlcTm else $e:stlcTm) => do
        let (c, free) ← recur Γ free c
        let (t, free) ← recur Γ free t
        let (e, free) ← recur Γ free e
        return (mkApp3 (mkConst ``Tm.ite) c t e, free)
    | _ => k Γ free t

def tmHandlers : TmElabHandler :=
  boolTmHandler.orElse (commonTmHandler language elabTy)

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

open StlcCommon Delab
open Lean PrettyPrinter Delaborator

@[app_unexpander Ty.bool]
private def Ty.unexpandBool : Unexpander
  | _ => do
    let T ← `(stlcTy| $(mkIdent `Bool):ident)
    `(<{ $T:stlcTy }>)

@[app_unexpander Ty.arrow]
private def Ty.unexpandArrow : Unexpander := Delab.unexpandArrow

@[app_unexpander Tm.tru]
private def Tm.unexpandTru : Unexpander
  | _ => do
    let t ← `(stlcTm| $(mkIdent `true):ident)
    `(<{ $t:stlcTm }>)

@[app_unexpander Tm.fls]
private def Tm.unexpandFls : Unexpander
  | _ => do
    let t ← `(stlcTm| $(mkIdent `false):ident)
    `(<{ $t:stlcTm }>)

private def reservedNames : String → Bool
  | "true" | "false" | "Bool" => true
  | _ => false

@[app_unexpander Tm.var]
private def Tm.unexpandVar : Unexpander := Delab.unexpandVar reservedNames ``Tm.var

@[app_delab Tm.var]
private def Tm.delabVar : Delab := Delab.delabVar ``Tm.var

@[app_unexpander Tm.app]
private def Tm.unexpandApp : Unexpander := Delab.unexpandApp

@[app_unexpander Tm.abs]
private def Tm.unexpandAbs : Unexpander := Delab.unexpandAbs

@[app_unexpander Tm.ite]
private def Tm.unexpandIte : Unexpander
  | `($_ $c $t $e) =>
      `(<{ if $(getTm c) then $(getTm t) else $(getTm e) }>)
  | _ => throw ()

end Delab
```
::::

:::ignore
```lean -show
/-- info: <{ λ X : Bool . λ X : Bool . X }> : Tm -/
#guard_msgs in
#check <{ λ X : Bool . λ X : Bool . X }>

/--
info: Try this:
  [apply] ~"x"
---
error: unknown metalanguage name identifier `x`
-/
#guard_msgs in
#check <{ λ x : Bool . x }>

/-- info: <{ Bool → Bool }> : Ty -/
#guard_msgs in
#check <{ Bool → Bool }>

/-- info: <{ Bool → Bool → Bool }> : Ty -/
#guard_msgs in
#check <{ Bool → Bool → Bool }>

/-- info: <{ X }> : Tm -/
#guard_msgs in
#check (<{ X }> : Tm)

example (x : Tm) : (<{ x }> : Tm) = x := by rfl

/--
warning: Variable name `x` is not explicitly referenced.

Hint: The binding can be removed (if unused) or named `_` (if used implicitly). Alternatively, prefix the name with `_` to silence this warning:
  [apply] _x

Note: This linter can be disabled with `set_option linter.unusedVariables false`
-/
#guard_msgs in
example (x : String) : (<{ X }> : Tm) = Tm.var "X" := by rfl

example : (<{ X }> : Stlc.Tm) = Tm.var "X" := by rfl

example (x : Tm) : (<{ x }> : Tm) = x := by rfl

example (X : Tm) : (<{ ~X }> : Tm) = X := by rfl

example (x : String) (τ : Ty) :
    <{ λ x : τ . ~(Tm.var x) }> =
      Tm.abs x τ (Tm.var x) := by rfl

example (τ : Ty) :
    (<{ λ X : τ . X }>) =
      Tm.abs "X" τ (Tm.var "X") := by rfl

/-- info: <{ X Y }> : Tm -/
#guard_msgs in
#check <{ X Y }>

/-- info: <{ X Y (X Y) }> : Tm -/
#guard_msgs in
#check <{ (X Y) (X Y) }>

/-- info: <{ X (Y X) Y X Y }> : Tm -/
#guard_msgs in
#check <{ X (Y X) Y X Y }>

/-- info: <{ λ X : Bool . X }> : Tm -/
#guard_msgs in
#check <{ λ X : Bool . X }>

/-- info: <{ (λ X : Bool . X) Y }> : Tm -/
#guard_msgs in
#check <{ (λ X : Bool . X) Y }>

/-- info: <{ if X then X else X }> : Tm -/
#guard_msgs in
#check <{ if X then X else X }>

/-- info: <{ if X Y then X else X }> : Tm -/
#guard_msgs in
#check <{ if X Y then X else X }>

/-- info: <{ if X Y then X else X }> : Tm -/
#guard_msgs in
#check <{ if (X Y) then X else X }>

/-- info: <{ if X then if X then Y else X else Y Z }> : Tm -/
#guard_msgs in
#check <{ if X then if X then Y else X else Y Z }>

/-- info: <{ (if X then if X then Y else X else Y) Z }> : Tm -/
#guard_msgs in
#check <{ (if X then if X then Y else X else Y) Z }>

/-- info: <{ λ ~"z" : Bool . Z Z }> : Tm -/
#guard_msgs in
#check <{ λ ~"z" : Bool . Z Z }>

/--
info: Try this:
  [apply] ~(Stlc.Tm.var z)
---
error: metalanguage term identifier `z` has type
    String
  but this position expects
    Tm
---
info: fun x z => sorry : (x : Ty) → (z : String) → ?m.2 x z
-/
#guard_msgs in
#check fun (x : Ty) (z : String) => <{ λ z : x . z z }>

/-- info: Stlc.Tm.var "z" : Tm -/
#guard_msgs in
#check <{~(Tm.var "z")}>

/-- info: Tm.abs "Z" Ty.bool (((Tm.var "ZZ").app (Tm.var "ZZ")).app (Tm.var "Z")) -/
#guard_msgs in
set_option pp.notation false in
#reduce let p := Tm.var "ZZ"; <{ λ Z : Bool . p p Z }>

example : (<{ Bool → Bool → Bool }> : Ty) =
    Ty.arrow Ty.bool (Ty.arrow Ty.bool Ty.bool) := by rfl

example : (<{ (Bool → Bool) → Bool }> : Ty) =
    Ty.arrow (Ty.arrow Ty.bool Ty.bool) Ty.bool := by rfl

example : (<{ X Y Z }> : Tm) =
    Tm.app (Tm.app (Tm.var "X") (Tm.var "Y")) (Tm.var "Z") := by rfl

example : (<{ (if X then Y else Z) X }> : Tm) =
    Tm.app (Tm.ite (Tm.var "X") (Tm.var "Y") (Tm.var "Z")) (Tm.var "X") := by rfl

example : (<{ true }> : Tm) = Tm.tru := by rfl

example : (<{ false }> : Tm) = Tm.fls := by rfl

example : (<{ if X then Y else Z }> : Tm) =
    Tm.ite (Tm.var "X") (Tm.var "Y") (Tm.var "Z") := by rfl

example (t : Tm) : (<{ t }> : Tm) = t := by rfl

example (τ : Ty) : (<{ τ }> : Ty) = τ := by rfl

example (binder : String) : (<{ λ binder : Bool . ~(Tm.var "binder") }> : Tm) =
    Tm.abs binder Ty.bool (Tm.var "binder") := by rfl

/--
warning: Variable name `X` is not explicitly referenced.

Hint: The binding can be removed (if unused) or named `_` (if used implicitly). Alternatively, prefix the name with `_` to silence this warning:
  [apply] _X

Note: This linter can be disabled with `set_option linter.unusedVariables false`
---
warning: Variable name `term` is not explicitly referenced.

Hint: The binding can be removed (if unused) or named `_` (if used implicitly). Alternatively, prefix the name with `_` to silence this warning:
  [apply] _term

Note: This linter can be disabled with `set_option linter.unusedVariables false`
-/
#guard_msgs in
example (X : String) (term : Tm) : (<{ λ X : Bool . true }> : Tm) =
    Tm.abs "X" .bool Tm.tru := by rfl

example (t u : Tm) : (<{ ~(Tm.app t u) }> : Tm) = Tm.app t u := by rfl

/-- error: `Bool` is not a valid term. -/
#guard_msgs in
#check (<{ Bool }> : Tm)

/-- info: (Ty.bool.arrow Ty.bool).arrow Ty.bool : Ty -/
#guard_msgs in
set_option pp.notation false in
#check <{ (Bool → Bool) → Bool }>

/-- info: Stlc.Tm.var "true" : Tm -/
#guard_msgs in
#check Tm.var "true"

/-- info: Stlc.Tm.var "false" : Tm -/
#guard_msgs in
#check Tm.var "false"

/-- info: Stlc.Tm.var "Bool" : Tm -/
#guard_msgs in
#check Tm.var "Bool"

/-- info: Stlc.Tm.var "x" : Tm -/
#guard_msgs in
#check Tm.var "x"

/-- info: <{ X }> : Tm -/
#guard_msgs in
#check Tm.var "X"

/-- info: Stlc.Tm.var "if" : Tm -/
#guard_msgs in
#check Tm.var "if"

/-- info: Stlc.Tm.var "succ" : Tm -/
#guard_msgs in
#check Tm.var "succ"

/-- info: Stlc.Tm.var "x-y" : Tm -/
#guard_msgs in
#check Tm.var "x-y"

/-- info: Stlc.Tm.var "1x" : Tm -/
#guard_msgs in
#check Tm.var "1x"

/-- info: Stlc.Tm.var "_" : Tm -/
#guard_msgs in
#check Tm.var "_"

/-- info: <{ X Y Z (λ X : Bool . X Y (λ X : Bool . X)) }> : Tm -/
#guard_msgs in
#check (<{ X Y Z (λ X : Bool . X Y (λ X : Bool . X))}>)

/--
error: ambiguous STLC quotation

This syntax has multiple valid interpretations:
  context, term, type

Add a Lean type annotation to select the intended interpretation.
---
info: fun x => sorry : (x : ?m.1) → ?m.3 x
-/
#guard_msgs in
#check fun x => <{ x }>

/--
error: this STLC quotation has no valid interpretation

Tried: context, term, type

Add a Lean type annotation to select an interpretation and obtain a more specific error.
---
info: fun x => sorry : (x : String) → ?m.2 x
-/
#guard_msgs in
#check fun (x : String) => <{ x }>

/-- info: fun x => x : Tm → Tm -/
#guard_msgs in
#check fun (x : Tm) => <{ x }>
```
:::

:::slidebreak
:::

다음은 앞으로 계속 예제로 쓸 항들을 새 표기법으로 적은 것입니다.

```lean
abbrev idB := <{ λ X : Bool . X }>

abbrev idBB := <{ λ X : Bool → Bool . X }>

abbrev idBBBB := <{ λ X : (Bool → Bool) → (Bool → Bool) . X }>

abbrev k := <{ λ X : Bool . λ Y : Bool . X }>
```

:::slidebreak
:::

```lean
abbrev notB := <{ λ X : Bool . if X then false else true }>
```

추상화 `λ x : T . t`(형식적으로는 {name}`Tm.abs`를 `x`, `T`, `t`에 적용한 것)에는 항상 매개변수의 타입 `T`가 표기되어 있다는 점에 유의하세요. 이는 타입 추론으로 빠진 표기를 채워 넣는 Lean(그리고 ML, Haskell 등 다른 함수형 언어)과 대조적입니다. 여기서는 타입 추론을 전혀 고려하지 않습니다.

# 연산 의미론

::::full
STLC 항의 작은 걸음 의미론을 정의하기 위해, 늘 그렇듯 값의 집합을 정의하는 것부터 시작합니다. 다음으로 적용 식의 축약 규칙에 쓰이는 중요한 개념인 {deftech (key := "free variables")}_자유 변수_와 {tech (key := "substitution")}_치환_을 정의합니다. 마지막으로 작은 걸음 관계 자체를 제시합니다.
::::

::::terse
To define the small-step semantics of STLC terms...

- We begin by defining the set of values.

- Next, we define _free variables_ and _substitution_.  These are
  used in the reduction rule for application expressions.

- Finally, we give the small-step relation itself.
::::

## 값

STLC의 값을 정의하려면 고려할 경우가 몇 가지 있습니다.

첫째, 언어의 불리언 부분에서는 상황이 분명합니다. `true`와 `false`만이 값입니다. `if` 식은 결코 값이 아닙니다.

:::slidebreak
:::

둘째, 적용은 값이 아닙니다. 적용은 함수가 어떤 인자에 대해 호출되는 것을 나타내므로, 분명히 아직 할 일이 남아 있습니다.

:::slidebreak
:::

셋째, 추상화에 대해서는 선택지가 있습니다.

- `t`가 값일 때에만 `λx:T. t`가 값이라고 할 수 있습니다. 즉, 함수 본문이 (어떤 인자에 적용될지 모르는 채로 축약할 수 있는 만큼) 축약된 경우에만 값이라고 하는 것입니다.

- 아니면 `t`가 값이든 아니든 `λx:T. t`는 항상 값이라고 할 수도 있습니다. 다시 말해, 축약이 추상화에서 멈춘다고 할 수 있습니다.

Lean에서 우리가 식을 평가하는 평소 방식은 첫 번째 선택을 따릅니다. 예를 들어

```lean
#reduce fun _x : Bool => 3 + 4
```

의 결과는 다음과 같습니다.

```display
fun _x => 7
```

하지만 이 점에서 Lean은 꽤 특이한 편입니다. 대부분의 함수형 프로그래밍 언어는 두 번째 선택을 따릅니다. 즉, 함수 본문의 축약은 함수가 실제로 인자에 적용될 때에야 시작됩니다.

여기서도 두 번째 선택을 따릅니다.

:::details "`#reduce`와 `#eval` — 같은 듯 다른 둘"
`#reduce`와 `#eval`은 같은 것을 계산하지만, `#reduce`는 `#eval`을 쓸 수 없는 몇몇 상황에서도 쓸 수 있습니다. `#eval`은 주어진 코드를 컴파일해서 실행하므로 최종 결과를 출력할 수 있는 표현이 필요하기 때문입니다. 그런데 `#eval`이 이 표현을 얻으려고 쓰는 타입클래스인 `ToExpr`, `Repr`, `ToString`은 `Bool → Nat` 같은 함수 타입에 대해서는 정의되어 있지 않습니다. `#reduce` 명령은 Lean 커널을 써서 인자를 단순화한 다음 그 결과를 다른 모든 `Expr` 값과 똑같은 방식으로 출력하므로 특별한 타입클래스가 필요 없습니다.
:::

:::slidebreak
:::

```lean
inductive Tm.IsValue : Tm → Prop where
  | abs (x : String) (τ₂ : Ty) (t₁ : Tm) :
      IsValue <{ λ x : τ₂ . t₁ }>
  | tru : IsValue <{ true }>
  | fls : IsValue <{ false }>

-- for later use with `normalize`
attribute [StlcEval] Tm.IsValue.abs Tm.IsValue.tru Tm.IsValue.fls
```

::::full
앞에서 이름을 붙여 둔 예제 항들은 모두 추상화이므로 전부 값입니다. 이 사실을 항마다 한 번씩 기록해 두면, 축약 예제에서 쓸 때마다 정의를 다시 펼치지 않고 이름으로 이 사실을 가져다 쓸 수 있습니다.
::::

여기서 `..` 표기는 생성자의 나머지 명시적 인자(추상화의 매개변수 이름, 타입, 본문)를 밑줄로 채우라고 Lean에게 알려 줍니다. 밑줄 자리에 들어갈 것은 목표와 단일화하여 찾아냅니다.

```lean
theorem idB_value : Tm.IsValue idB := by exact .abs ..
theorem idBB_value : Tm.IsValue idBB := by exact .abs ..
theorem notB_value : Tm.IsValue notB := by exact .abs ..
```

## STLC 프로그램

마지막으로, 무엇이 _완전한_ 프로그램을 이루는지 생각해 보아야 합니다.

직관적으로 "완전한 프로그램"은 정의되지 않은 변수를 참조해서는 안 됩니다. (STLC 항의 _자유_ 변수는 {ref "StlcProp"}[StlcProp] 장에서 형식적으로 정의합니다.) 그러면 완전한 프로그램이란 {deftech (key := "closed")}_닫힌_ 프로그램, 즉 자유 변수를 하나도 포함하지 않는 프로그램입니다.

(반대로, 자유 변수를 포함할 수도 있는 항은 흔히 {deftech (key := "open term")}_열린 항_이라고 부릅니다.)

:::slidebreak
:::

추상화 안쪽에서는 축약하지 않기로 했으므로, 변수가 값인지 아닌지는 걱정할 필요가 없습니다. 프로그램은 언제나 "바깥에서 안쪽으로" 축약할 것이고, 이는 `step` 관계가 항상 닫힌 항만 다루게 된다는 뜻이기 때문입니다.

## 치환

이제 STLC의 핵심에 이르렀습니다. 바로 어떤 항 안의 변수를 다른 항으로 _치환하는_ 연산입니다. 이 연산은 아래에서 함수 적용의 연산 의미론을 정의하는 데 쓰이는데, 이때 함수 본문 안의 함수 매개변수를 인자 항으로 치환해야 합니다. 예를 들어

```display
(λX:Bool. if X then true else X) false
```

를

```display
if false then true else false
```

로 축약합니다. 함수 본문 안에 있는 매개변수 `X`를 `false`로 치환하면 됩니다.

일반적으로, 어떤 항 `t` 안에 나타나는 어떤 변수 `x`를 주어진 항 `s`로 치환할 수 있어야 합니다. 비형식적으로는 이것을 `[x:=s]t`로 적고 "`t` 안의 `x`를 `s`로 치환한다"라고 읽습니다.

:::slidebreak
:::

몇 가지 예를 들어 보겠습니다.

- `[X:=true] (if X then true else false)`의 결과는 `if true then true else false`입니다

- `[X:=true] X`의 결과는 `true`입니다

- `[X:=true] (if X then X else Y)`의 결과는 `if true then true else Y`입니다

- `[X:=true] Y`의 결과는 `Y`입니다

- `[X:=true] false`의 결과는 `false`입니다(공허한 치환)

- `[X:=true] (λY:Bool. if Y then X else false)`의 결과는 `λY:Bool. if Y then true else false`입니다

- `[X:=true] (λY:Bool. X)`의 결과는 `λY:Bool. true`입니다

- `[X:=true] (λY:Bool. Y)`의 결과는 `λY:Bool. Y`입니다

- `[X:=true] (λX:Bool. X)`의 결과는 `λX:Bool. X`입니다

마지막 예가 많은 것을 알려 줍니다. `λX:Bool. X` 안의 `X`를 `true`로 치환해도 `λX:Bool. true`가 _되지 않습니다_! 그 까닭은 `λX:Bool. X`의 본문에 있는 `X`가 추상화에 의해 _속박_되어 있기 때문입니다. 이 변수는 새로운 지역 이름으로, 우연히 어떤 전역 이름 `X`와 철자가 같을 뿐입니다.

:::slidebreak
:::

비형식적인 정의는 다음과 같습니다...

```display
[x:=s]x               = s
[x:=s]y               = y                     if x ≠ y
[x:=s](λx:T. t)       = λx:T. t
[x:=s](λy:T. t)       = λy:T. [x:=s]t         if x ≠ y
[x:=s](t₁ t₂)         = ([x:=s]t₁) ([x:=s]t₂)
[x:=s]true            = true
[x:=s]false           = false
[x:=s](if t₁ then t₂ else t₃) =
                if [x:=s]t₁ then [x:=s]t₂ else [x:=s]t₃
```

:::slidebreak
:::

... 그리고 형식적인 정의는 이렇습니다.

:::dev PotentialImprovement
explain better about alpha-conversion below.
:::

```lean
def subst (x : String) (s : Tm) (t : Tm) : Tm :=
  match t with
  | .var y =>
      if x = y then s else t
  | .abs y τ t₁ =>
      if x = y then t else <{ λ y : τ . [x := s] t₁ }>
  | .app t₁ t₂ =>
      <{ ([x := s] t₁) ([x := s] t₂) }>
  | .tru => .tru
  | .fls => .fls
  | .ite t₁ t₂ t₃ =>
      <{ if [x := s] t₁ then [x := s] t₂ else [x := s] t₃ }>
```

:::full
안타깝게도 Lean 표기법 시스템의 한계 때문에, match 문에서는 우리가 직접 만든 구문 대신 생성자 이름을 써야 한다는 점에 유의하세요.
:::

::::details "표기법 구현"
```lean
open Lean PrettyPrinter in
@[app_unexpander subst]
def unexpandSubst : Unexpander := StlcCommon.Delab.unexpandSubst
```
::::

::::full
{ref "Slang"}[Slang] 장의 평가기에서 했던 것처럼, 이 정의에 생성자마다 하나씩 _단순화 보조정리_를 짝지어 둡니다. 각 보조정리는 그 생성자에서 `subst`가 어떻게 동작하는지 말해 줍니다. 변수 경우와 추상화 경우에는 보조정리가 각각 두 개씩 필요합니다. 치환은 속박된 이름이 치환 대상인 이름과 같은지 아닌지에 따라 그 이름을 다르게 다루기 때문입니다.
::::

```lean
section
variable (x y : String) (s t t₁ t₂ t₃ : Tm) (τ : Ty)

@[simp] theorem subst_var_eq : <{ [x := s] ~(Tm.var x) }> = s := by
  simp [subst]

@[simp] theorem subst_var_ne (h : x ≠ y) :
    <{ [x := s] ~(Tm.var y) }> = .var y := by
  simp [subst, h]

@[simp] theorem subst_abs_eq :
    <{ [x := s] (λ x : τ . t) }> = <{ λ x : τ . t }> := by
  simp [subst]

@[simp] theorem subst_abs_ne (h : x ≠ y) :
    <{ [x := s] (λ y : τ . t) }> = <{ λ y : τ . [x := s] t }> := by
  simp [subst, h]

@[simp] theorem subst_app :
    <{ [x := s] (t₁ t₂) }> = <{ ([x := s] t₁) ([x := s] t₂) }> := by rfl

@[simp] theorem subst_tru : <{ [x := s] true }> = <{ true }> := by rfl

@[simp] theorem subst_fls : <{ [x := s] false }> = <{ false }> := by rfl

@[simp] theorem subst_ite :
    <{ [x := s] (if t₁ then t₂ else t₃) }> =
      <{ if [x := s] t₁ then [x := s] t₂ else [x := s] t₃ }> := by rfl
end
```

:::ignore
```lean -show
/-- info: <{ [X := X] X }> : Tm -/
#guard_msgs in
#check <{ [X := X] X }>

/-- info: <{ [X := X] [X := Y] Z }> : Tm -/
#guard_msgs in
#check <{ [X := X] [X := Y] Z }>

/-- info: <{ [X := X] (λ Y : Bool . X) }> : Tm -/
#guard_msgs in
#check <{ [X := X] (λ Y : Bool . X) }>

/-- info: <{ [X := X] (λ Y : Bool . X Y) }> : Tm -/
#guard_msgs in
#check <{ [X := X] (λ Y : Bool . X Y) }>

/-- info: <{ [X := X] (λ Y : Bool . [X := X] X Y) }> : Tm -/
#guard_msgs in
#check <{ [X := X] (λ Y : Bool . ([X := X] X) Y) }>

/-- info: <{ [X := Z] Y [X := Z] X }> : Tm -/
#guard_msgs in
#check <{ ([X := Z] Y) ([X := Z] X) }>

/-- info: <{ [X := λ Y : Bool . Z] (X Z) }> : Tm -/
#guard_msgs in
#check <{ [X := (λ Y : Bool . Z)] (X Z) }>
```
:::

제대로 정의했는지 확인하는 차원에서, 위에서 든 치환 예 가운데 두 가지를 형식적으로 옮겨 보겠습니다.

```lean
example : <{ [X := true] (if X then true else false) }> =
    <{ if true then true else false }> := by rfl

example : <{ [X := true] (λ Y : Bool . if Y then X else false) }> =
    <{ λ Y : Bool . if Y then true else false }> := by rfl
```

::::quiz
다음 치환의 결과는 무엇일까요?

```display
[X:=s](λY:T₁. X (λX:T₂. X))
```

(1) `(λY:T₁. X (λX:T₂. X))`

(2) `(λY:T₁. s (λX:T₂. s))`

(3) `(λY:T₁. s (λX:T₂. X))`

(4) 위의 어느 것도 아님
::::

:::quizSolution
(3) `(λY:T₁. s (λX:T₂. X))`
:::

_기술적인 참고 사항_: 다른 항 안의 변수 자리에 들어갈 항 `s` 자체가 자유 변수를 포함할 수 있는 경우까지 고려하면, 치환을 정의하기가 더 까다로워집니다. 이런 `s`를 _열린_ 항이라고 합니다.

:::slidebreak
:::

예를 하나 들어 보겠습니다. 위의 정의를 써서 열린 항

```display
s = λX:Bool. R
```

(여기서 `R`은 어떤 전역 자원에 대한 _자유_ 참조입니다)을 다음 항 안의 자유 변수 `Z` 자리에 치환해 봅시다.

```display
t = λR:Bool. Z
```

여기서 `R`은 속박 변수입니다. 그러면 다음을 얻게 됩니다.

```display
λR:Bool. λX:Bool. R
```

`s` 안에 있던 `R`에 대한 자유 참조가 `t` 맨 앞의 바인더에 "포획"되어 버린 것입니다.

:::slidebreak
:::

이것이 왜 나쁠까요? 속박 변수의 이름은 중요하지 않다는 원칙을 어기기 때문입니다. 예를 들어 `t` 안의 속박 변수 이름을 바꿔서 다음과 같이 두면

```display
t' = λW:Bool. Z
```

`[Z:=s]t'`의 결과는

```display
λW:Bool. λX:Bool. R
```

이 되는데, 이는 원래의 `t`에 치환한 결과와 다르게 동작합니다.

```display
[Z:=s]t = λR:Bool. λX:Bool. R
```

즉, `t` 안의 속박 변수 이름을 바꾸면 우리의 단순한 치환에서 `t`가 동작하는 방식이 달라집니다. 따라서 그런 설정에서는 치환이 더 복잡해지지만, 다행히 우리가 다루는 STLC 변형에는 그런 문제가 없습니다.

:::slidebreak
:::

다행히 여기서는 {tech (key := "closed")}_닫힌_ 항(즉, `λX:Bool. X`처럼 언급하는 모든 변수에 대한 바인더를 포함하는 항)에 대해서만 `step` 관계를 정의하면 되므로 이런 추가적인 복잡함을 피해 갈 수 있습니다. 하지만 더 풍부한 언어를 형식화할 때는 이 문제를 다루어야 합니다.

:::slidebreak
:::

::::::full
:::::exercise (rating := 3) (name := "substi_correct")
위에서 제시한 정의는 치환을 _함수_로 정의합니다. 그 대신 치환을 귀납적 _관계_ `Substi`로 정의하고 싶다고 해 봅시다. `inductive` 머리 부분과 생성자 하나를 제시하여 정의를 시작해 두었습니다. 여러분이 할 일은 나머지 생성자를 채워 넣고, 여러분이 정의한 관계가 위에서 제시한 함수와 일치함을 증명하는 것입니다.

```lean
inductive Substi (s : Tm) (x : String) : Tm → Tm → Prop where
  | var1 :
      Substi s x (.var x) s
-- SOLUTION
  | var2 (x' : String) (h : x ≠ x') :
      Substi s x (.var x') (.var x')
  | abs1 (τ₂ : Ty) (t₁ : Tm) :
      Substi s x <{ λ x : τ₂ . t₁ }> <{ λ x : τ₂ . t₁ }>
  | abs2 (x' : String) (τ₁ : Ty) (t₁ t₁' : Tm)
      (hx : x ≠ x') (h : Substi s x t₁ t₁') :
      Substi s x <{ λ x' : τ₁ . t₁ }> <{ λ x' : τ₁ . t₁' }>
  | app (t₁ t₂ t₁' t₂' : Tm)
      (h₁ : Substi s x t₁ t₁') (h₂ : Substi s x t₂ t₂') :
      Substi s x <{ t₁ t₂ }> <{ t₁' t₂' }>
  | tru :
      Substi s x <{ true }> <{ true }>
  | fls :
      Substi s x <{ false }> <{ false }>
  | ite (t₁ t₂ t₃ t₁' t₂' t₃' : Tm)
      (h₁ : Substi s x t₁ t₁')
      (h₂ : Substi s x t₂ t₂')
      (h₃ : Substi s x t₃ t₃') :
      Substi s x <{ if t₁ then t₂ else t₃ }>
        <{ if t₁' then t₂' else t₃' }>
-- END SOLUTION

theorem substi_correct (s : Tm) (x : String) (t t' : Tm) :
    <{ [x := s] t }> = t' ↔ Substi s x t t' := by
  solution!
    constructor
    · -- →
      intro h
      subst h
      induction t with
      | var y =>
          by_cases hxy : x = y
          · subst hxy; simp; exact .var1
          · simp [hxy]; exact .var2 y hxy
      | app t₁ t₂ ih₁ ih₂ => exact .app _ _ _ _ ih₁ ih₂
      | abs y T t₁ ih =>
          by_cases hxy : x = y
          · subst hxy; simp; exact .abs1 T t₁
          · simp [hxy]; exact .abs2 y T t₁ _ hxy ih
      | tru => exact .tru
      | fls => exact .fls
      | ite t₁ t₂ t₃ ih₁ ih₂ ih₃ => exact .ite _ _ _ _ _ _ ih₁ ih₂ ih₃
    · -- ←
      intro h
      induction h <;> simp_all
```

:::autogradedHole Substi
:::

:::gradeTheorem 3 substi_correct
:::
:::::

::::::

## 축약

::::full
이제 STLC의 작은 걸음 축약 관계는 앞에서 보았던 것들과 같은 패턴을 따릅니다. 직관적으로 설명하면, 함수 적용을 축약하려면 먼저 왼쪽(함수)을 추상화가 될 때까지 축약하고, 그다음 오른쪽(인자)도 값이 될 때까지 축약한 뒤, 마지막으로 추상화 본문 안의 속박 변수를 인자로 치환합니다. 비형식적으로

```display
(λx:T. t₁₂) v₂ ⟶ [x:=v₂] t₁₂
```

라고 적는 이 마지막 규칙을 전통적으로 {deftech (key := "beta-reduction")}_베타 축약_이라고 부릅니다.
::::

```display +centered
      v.IsValue
---------------------- (appAbs)
(λx:T. t) v ⟶ [x:=v]t

         t₁ ⟶ t₁'
---------------------  (app1)
      t₁ t₂ ⟶ t₁' t₂

     v.IsValue
         t₂ ⟶ t₂'
---------------------  (app2)
      v₁ t₂ ⟶ v₁ t₂'
```

::::terse
(plus the usual rules for conditionals).
::::

::::full
... 여기에 조건문에 대한 일반적인 규칙이 더해집니다.

```display +centered
          ------------------------------            (ifTrue)
          (if true then t₁ else t₂) ⟶ t₁

         -------------------------------            (ifFalse)
         (if false then t₁ else t₂) ⟶ t₂

                     t₁ ⟶ t₁'
--------------------------------------------------- (ifStep)
(if t₁ then t₂ else t₃) ⟶ (if t₁' then t₂ else t₃)
```
::::

::::terse
The `appAbs` rule is often called {deftech}_beta-reduction_.
::::

이것은 {deftech (key := "call by value")}_값에 의한 호출_(call by value) 축약입니다. 적용 `(t₁ t₂)`를 축약하려면
  - 먼저 `t₁`을 값, 즉 함수 `λx:T. t`로 축약하고
  - 그다음 인자 `t₂`를 값 `v`로 축약하고
  - 그다음 본문 `t` 안의 속박 변수 `x`를 `v`로 치환하여 적용 자체를 축약합니다.

::::full
형식적으로는 다음과 같습니다.
::::

```lean
section
set_option hygiene false in
local notation:40 t:41 " ⟶ " t':41 => Step t t'

inductive Step : Tm → Tm → Prop where
  | appAbs (x : String) (τ : Ty) (t v : Tm) (hv : v.IsValue) :
      <{ (λ x : τ . t) v }> ⟶ <{ [x := v] t }>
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
end

scoped notation:40 t:41 " ⟶ " t':41 => Step t t'
scoped notation:40 t:41 " ⟶* " t':41 => Multi Step t t'

attribute [StlcEval] Step.appAbs Step.app1 Step.app2
attribute [StlcEval] Step.ifTrue Step.ifFalse Step.ifStep
```

::::full
{ref "Smallstep"}[Smallstep] 장에서와 마찬가지로, `⟶*` 표기는 `⟶`의 다단계 폐포, 즉 이 장의 단계 관계에 {name}`Multi`를 적용한 것입니다. 그 반사성 보조정리도 함께 물려받으므로, 0단계 실행 목표 `t ⟶* t`는 `rfl`로 증명됩니다.
::::

::::quiz
다음 항은 한 단계 진행하면 무엇이 될까요?

```display
(λX:Bool → Bool. X) (λX:Bool. X) ⟶ ???
```

(A) ` λX:Bool. X `

(B) ` λX:Bool → Bool. X `

(C) ` (λX:Bool → Bool. X) (λX:Bool. X) `

(D) 위의 어느 것도 아님
::::

:::quizSolution
(A) ` λX:Bool. X `
:::

::::quiz
다음 항은 한 단계 진행하면 무엇이 될까요?

```display
(λX:Bool → Bool. X)
    ((λX:Bool → Bool. X) (λX:Bool. X)) ⟶ ???
```

(A) ` λX:Bool. X `

(B) ` λX:Bool → Bool. X `

(C) ` (λX:Bool → Bool. X) (λX:Bool. X) `

(D) ` (λX:Bool → Bool. X) ((λX:Bool → Bool. X) (λX:Bool. X)) `

(E) 위의 어느 것도 아님
::::

:::quizSolution
(C) ` (λX:Bool → Bool. X) (λX:Bool. X) `
:::

::::quiz
다음 항을 _정규화_하면 무엇이 될까요?

```display
(λX:Bool → Bool. X) notB true ⟶* ???
```

여기서 `notB`는 `λX:Bool. if X then false else true`를 줄여 쓴 것입니다.

(A) ` λX:Bool. X `

(B) ` true `

(C) ` false `

(D) ` notB `

(E) 위의 어느 것도 아님
::::

:::quizSolution
(C) ` false `
:::

::::quiz
다음 항을 정규화하면 무엇이 될까요?

```display
(λX:Bool. X) (notB true) ⟶* ???
```

(A) ` λX:Bool. X `

(B) ` true `

(C) ` false `

(D) ` notB true `

(E) 위의 어느 것도 아님
::::

:::quizSolution
(C) ` false `
:::

## 예제

예:

```display
(λX:Bool → Bool. X) (λX:Bool. X) ⟶* λX:Bool. X
```

즉,

```display
idBB idB ⟶* idB
```

```lean
example : <{ idBB idB }> ⟶* idB := by
  apply Multi.step (y := idB)
  · exact .appAbs "X" <{ Bool → Bool }> <{ X }> idB idB_value
  · rfl
```

:::slidebreak
:::

예:

```display
(λX:Bool → Bool. X) ((λX:Bool → Bool. X) (λX:Bool. X))
      ⟶* λX:Bool. X
```

즉,

```display
(idBB (idBB idB)) ⟶* idB.
```

```lean
example : <{ idBB (idBB idB) }> ⟶* idB := by
  -- 같은 축약이 두 번 일어나므로 이름을 붙여 둡니다
  have step₁ : <{ idBB idB }> ⟶ idB := by
    exact .appAbs "X" <{ Bool → Bool }> <{ X }> idB idB_value
  apply Multi.step (y := <{ idBB idB }>)
  · exact .app2 idBB <{ idBB idB }> idB idBB_value step₁
  apply Multi.step (y := idB)
  · exact step₁
  · rfl
```

:::slidebreak
:::

예:

```display
(λX:Bool → Bool. X)
   (λX:Bool. if X then false else true)
   true
      ⟶* false
```

즉,

```display
(idBB notB) true ⟶* false.
```

```lean
example : <{ idBB notB true }> ⟶* <{ false }> := by
  apply Multi.step (y := <{ notB true }>)
  · exact .app1 <{ idBB notB }> notB <{ true }>
      (.appAbs "X" <{ Bool → Bool }> <{ X }> notB notB_value)
  apply Multi.step (y := <{ if true then false else true }>)
  · exact .appAbs "X" <{ Bool }> <{ if X then false else true }>
      <{ true }> .tru
  apply Multi.step (y := <{ false }>)
  · exact .ifTrue <{ false }> <{ true }>
  · rfl
```

:::slidebreak
:::

예:

```display
(λX:Bool → Bool. X)
   ((λX:Bool. if X then false else true) true)
      ⟶* false
```

즉,

```display
idBB (notB true) ⟶* false.
```

(이 항은 사실 타입 검사를 통과하지 못한다는 점에 유의하세요. 그래도 이 항이 어떻게 축약되는지는 물어볼 수 있습니다.)

```lean
example : <{ idBB (notB true) }> ⟶* <{ false }> := by
  apply Multi.step (y := <{ idBB (if true then false else true) }>)
  · exact .app2 idBB <{ notB true }> <{ if true then false else true }> idBB_value
      (.appAbs "X" <{ Bool }> <{ if X then false else true }> <{ true }> .tru)
  apply Multi.step (y := <{ idBB false }>)
  · exact .app2 idBB <{ if true then false else true }> <{ false }> idBB_value
      (.ifTrue <{ false }> <{ true }>)
  apply Multi.step (y := <{ false }>)
  · exact .appAbs "X" <{ Bool → Bool }> <{ X }> <{ false }> .fls
  · rfl
```

{ref "Smallstep"}[Smallstep] 장에서처럼 `normalize` 택틱을 쓰면 이 증명들을 단순하게 만들 수 있습니다.

```lean
example : <{ idBB idB }> ⟶* idB := by
  normalize using StlcEval

example : <{ idBB (idBB idB) }> ⟶* idB := by
  normalize using StlcEval

example : <{ idBB notB true }> ⟶* <{ false }> := by
  normalize using StlcEval

example : <{ idBB (notB true) }> ⟶* <{ false }> := by
  normalize using StlcEval
```

::::quiz
지금까지 제시한 언어에서 값과 정규형은 일치할까요?

(A) 예

(B) 아니요
::::

:::quizSolution
(B) 아니요. 예를 들어 `true true`는 정규형이지만 값은 아닙니다.
:::

::::::full
:::::exercise (rating := 2) (name := "step_example5")
이 문제는 `normalize`를 쓰는 방법과 쓰지 않는 방법 두 가지로 모두 풀어 보세요.

```lean
theorem stepExample5 : <{ idBBBB idBB idB }> ⟶* idB := by
  solution!
    apply Multi.step (y := <{ idBB idB }>)
    · exact .app1 <{ idBBBB idBB }> idBB idB
        (.appAbs "X" <{ (Bool → Bool) → Bool → Bool }> <{ X }> idBB idBB_value)
    apply Multi.step (y := idB)
    · exact .appAbs "X" <{ Bool → Bool }> <{ X }> idB idB_value
    · rfl
```

:::gradeTheorem "1.5" stepExample5
:::

```lean
theorem stepExample5' : <{ idBBBB idBB idB }> ⟶* idB := by
  solution!
    normalize using StlcEval
```

:::gradeTheorem "0.5" stepExample5'
:::

:::::

::::::

# 타이핑

다음으로 STLC의 타이핑 관계를 살펴봅니다. 타이핑 관계의 목적은 축약이 막히지 않도록 하는 것입니다.

::::full
예를 들어 다음 두 STLC 항은 모두 막힌 항입니다.

: `if λX:Bool. X then true else false`

  여기서는 함수를 마치 불리언인 것처럼 써서 분기합니다.

: `true false`

  여기서는 불리언을 마치 함수인 것처럼 적용합니다.
::::

## 문맥

::::full
우리의 주된 관심은 닫힌 항 `t`를 그 타입 `T`와 관련짓는 이항 관계 `⊢ t ⦂ T`이지만, 정의가 제대로 돌아가게 하려면 조금 일반화해야 합니다.

`λx:T₁₁. t₁₂`가 `T₁₁ → T₁₂` 타입을 가지는지 검사하는 경우를 생각해 봅시다. 직관적으로는 `t₁₂`가 `T₁₂` 타입을 가지는지 검사해야 합니다. 그런데 바인더 `λx`를 떼어 냈으므로 `t₁₂` 안에 `x`가 자유롭게 나타날 수 있습니다(즉, `t₁₂`가 _열린_ 항일 수 있습니다). `t₁₂`가 `T₁₂` 타입을 가지는지 검사하는 동안에는, 이렇게 자유롭게 나타나는 `x`를 처리하기 위해 `x`가 `T₁₁` 타입을 가진다는 사실을 기억해 두어야 합니다. 마찬가지로 `t₁₂` 자체에 추상화가 들어 있을 수 있고, 그 본문의 타입을 검사하려면 또 다른 자유 변수들의 선언된 타입을 조회해야 할 수도 있습니다.

이 모든 것을 추적하기 위해 관계에 세 번째 요소인 {deftech (key := "typing context")}_타이핑 문맥_ `Γ`를 추가합니다. 타이핑 문맥은 항 안에 자유롭게 나타날 수 있는 변수들의 타입을 기록합니다. 즉, `Γ`는 변수에서 타입으로 가는 부분 맵입니다.

새로운 {deftech (key := "typing judgment")}_타이핑 판단_은 `Γ ⊢ t ⦂ T`로 적고, 비형식적으로 "`t` 안의 자유 변수들의 타입이 `Γ`에 지정된 대로일 때, 항 `t`는 `T` 타입을 가진다"라고 읽습니다.

또한 `Typeclasses` 장의 표기법을 따라, "부분 맵 `Γ`가 `x`를 `T`에 대응시키도록 갱신한다"를 `x ↦ T ; Γ`로 적겠습니다.

이렇게 다듬었으니 이제 타이핑 관계의 비형식적 명세와 형식적 명세를 제시할 준비가 되었습니다.
::::

::::terse
Even though whole programs are closed, typechecking an abstraction
`λx:T. t` means typechecking its body `t` with the binder `λx` stripped
off — so `t` itself may be open.

_Question_: What is the type of the term "`X Y`"?

_Answer_: It depends on the types of `X` and `Y`!

I.e., in order to assign a type to a term, we need to know
what assumptions we should make about the types of its free
variables.

This leads us to a three-place _typing judgment_, informally
written `Γ ⊢ t ⦂ T`, where `Γ` is a
"typing context" — a mapping from variables to their types.
::::

```lean
abbrev Context := PartialMap String Ty
```

::::full
문맥은 변수 이름에서 타입으로 가는 {name}`PartialMap`입니다. `Typeclasses` 장에서 본 부분 맵은 값이 옵션 값인 전체 맵이므로, 어떤 변수의 값이 {name}`none`이면 "여기서는 바인딩되어 있지 않다"는 뜻입니다.
::::

::::terse
Following the usual notation for partial maps, we write
`x ↦ T ; Γ` for "update the partial function `Γ` so
that it maps `x` to `T`."
::::

## 타이핑 관계

```display +centered
           Γ x = τ₁
          ----------           (var)
          Γ ⊢ x ⦂ τ₁

     x ↦ τ₂ ; Γ ⊢ t₁ ⦂ τ₁
   -----------------------      (abs)
   Γ ⊢ λx:τ₂. t₁ ⦂ τ₂ → τ₁

       Γ ⊢ t₁ ⦂ τ₂ → τ₁
         Γ ⊢ t₂ ⦂ τ₂
       ----------------         (app)
        Γ ⊢ t₁ t₂ ⦂ τ₁

       ---------------          (tru)
       Γ ⊢ true ⦂ Bool

       ----------------         (fls)
       Γ ⊢ false ⦂ Bool

        Γ ⊢ t₁ ⦂ Bool
         Γ ⊢ t₂ ⦂ τ₁
         Γ ⊢ t₃ ⦂ τ₁
------------------------------  (ite)
Γ ⊢ if t₁ then t₂ else t₃ ⦂ τ₁
```

삼항 관계 `Γ ⊢ t ⦂ T`는 "`Γ`에 있는 가정들 아래에서 항 `t`는 `T` 타입을 가진다"라고 읽을 수 있습니다.

::::full
형식적인 전개에서는 아래의 표기법 규약에서 도입하듯이, 이 판단을 타입과 항에 쓰던 것과 같은 `<{ .. }>` 괄호 안에 적습니다.
::::

::::terse
In the formal development, we write this judgment inside the same
`<{ .. }>` brackets.
::::

::::full
문맥은 비어 있으면 `∅`, 바인딩 하나로 확장하면 `x ↦ τ ; Γ`라고 적습니다. 그러면 판단 전체는 항을 적을 때와 같은 `<{ … }>` 괄호 안에 들어가며, {ref "Types"}[Types] 장의 턴스타일 기호와 콜론을 써서 `<{ Γ ⊢ t ⦂ τ }>`처럼 적습니다.
::::

```lean
inductive HasType : Context → Tm → Ty → Prop where
  | var (Γ : Context) (x : String) (τ₁ : Ty)
      (h : Γ[x] = some τ₁) :
      <{ Γ ⊢ ~(Tm.var x) ⦂ τ₁ }>
  | abs (Γ : Context) (x : String)
      (τ₁ τ₂ : Ty) (t₁ : Tm)
      (h : <{ x ↦ τ₂ ; Γ ⊢ t₁ ⦂ τ₁ }>) :
      <{ Γ ⊢ λ x : τ₂ . t₁ ⦂ τ₂ → τ₁ }>
  | app (Γ : Context) (τ₁ τ₂ : Ty)
      (t₁ t₂ : Tm)
      (h₁ : <{ Γ ⊢ t₁ ⦂ τ₂ → τ₁ }>)
      (h₂ : <{ Γ ⊢ t₂ ⦂ τ₂ }>) :
      <{ Γ ⊢ t₁ t₂ ⦂ τ₁ }>
  | tru (Γ : Context) :
       <{ Γ ⊢ true ⦂ Bool }>
  | fls (Γ : Context) :
       <{ Γ ⊢ false ⦂ Bool }>
  | ite (Γ : Context) (t₁ t₂ t₃ : Tm) (τ₁ : Ty)
      (h₁ : <{ Γ ⊢ t₁ ⦂ Bool }>)
      (h₂ : <{ Γ ⊢ t₂ ⦂ τ₁ }>)
      (h₃ : <{ Γ ⊢ t₃ ⦂ τ₁ }>) :
      <{ Γ ⊢ if t₁ then t₂ else t₃ ⦂ τ₁ }>

-- 나중에 apply_rules에서 쓰기 위한 것
attribute [StlcTyping] HasType.var HasType.abs HasType.app
attribute [StlcTyping] HasType.tru HasType.fls HasType.ite
```

::::details "표기법 구현"
```lean
open Lean PrettyPrinter in
@[app_unexpander HasType]
def HasType.unexpand : Unexpander := StlcCommon.Delab.unexpandHasType
```
::::

:::ignore
```lean -show
/-- info: <{ ∅ ⊢ true ⦂ Bool }> : Prop -/
#guard_msgs in
#check <{ ∅ ⊢ true ⦂ Bool }>

/-- info: <{ X ↦ Bool ; ∅ ⊢ X ⦂ Bool }> : Prop -/
#guard_msgs in
#check HasType
  (PartialMap.update (∅ : Context) "X" Ty.bool)
  (Tm.var "X")
  Ty.bool

/-- info: fun Γ t τ => <{ Z ↦ Bool ; Γ ⊢ t ⦂ τ }> : Context → Tm → Ty → Prop -/
#guard_msgs in
#check fun (Γ : Context) (t : Tm) (τ : Ty) => <{ Z ↦ Bool ; Γ ⊢ t ⦂ τ }>
```
:::

## 예제

```lean
example : <{ ∅ ⊢ λ X : Bool . X ⦂ Bool → Bool }> := by
  apply HasType.abs
  apply HasType.var; rfl
```

이 유도는 직접 적어 볼 수 있을 만큼 작습니다. 추상화 규칙의 전제를 변수 규칙으로 얻고, 변수 규칙의 전제, 즉 확장된 문맥이 `X`를 `Bool`에 대응시킨다는 사실은 계산으로 성립하므로 `rfl`을 씁니다.

:::slidebreak
:::

축약 과정과 마찬가지로, 타이핑 규칙으로 이루어진 긴 유도도 손으로 증명하려면 꽤 지루해질 수 있습니다. 방금 본 증명에서는 각 단계가 그저 `HasType`의 규칙 하나를 적용할 뿐이고, 마지막은 `rfl`로 끝납니다. Lean은 이렇게 일직선으로 이어지는 유도를 또 다른 택틱인 {tactic}`apply_rules`로 찾아낼 수 있습니다. 이 택틱은 {tactic}`normalize`처럼 가져다 쓸 생성자 집합의 이름을 `using` 인자로 받아, 그중 목표에 맞는 것을 반복해서 적용합니다. 하지만 {tactic}`normalize`와 달리 더 효율적이고, 목표를 단번에 풀지 못하더라도 할 수 있는 만큼은 진행합니다.

```lean
example : <{ ∅ ⊢ λ X : Bool . X ⦂ Bool → Bool }> := by
  apply_rules using StlcTyping
```

:::slidebreak
:::

물론 이 택틱은 이 예제보다 훨씬 큰 유도에도 쓸 수 있습니다.

```display
∅ ⊢ λX:Bool. λY:Bool → Bool. Y (Y X)
      ⦂ Bool → (Bool → Bool) → Bool.
```

```lean
example :
    <{ ∅ ⊢ λ X : Bool . λ Y : Bool → Bool . Y (Y X) ⦂
       Bool → (Bool → Bool) → Bool }> := by
  apply_rules using StlcTyping
```

여기서 짚어 둘 만한 점은 {tactic}`apply_rules`가 우리 타이핑 규칙의 중요한 성질 하나에 기대고 있다는 것입니다. 바로 타이핑 규칙이 _구문 지향적(syntax directed)_이라는 성질입니다. 구문 지향적인 판단에서는 어느 시점에든 어떤 규칙을 적용할 수 있는지가 항의 구문만으로 완전히 결정됩니다. 즉, 각 항에 적용할 수 있는 규칙은 하나뿐입니다. 이것이 중요한 까닭은 {tactic}`apply_rules`가 생성자나 보조정리 집합에서 적용할 수 있는 첫 번째 규칙을 그냥 적용할 뿐, 그 규칙이 올바르지 않더라도 백트래킹하지 않기 때문입니다. 따라서 {tactic}`apply_rules`가 타당한 유도가 있을 때 언제나 그것을 찾아내게 하려면, 어떤 항에든 적용할 수 있는 규칙이 하나뿐임을 보장하는 것이 중요합니다.

::::::full
:::::exercise (rating := 2) (name := "typing_example_2_full") (optional := true)
규칙을 한 번에 하나씩 적용하고 각 적용의 인자 타입을 명시적으로 지정하면서 같은 결과를 증명하세요.

```lean
theorem typing_example_2_full :
    <{ ∅ ⊢ λ X : Bool . λ Y : Bool → Bool . Y (Y X) ⦂
       Bool → (Bool → Bool) → Bool }> := by
  solution!
    apply HasType.abs
    apply HasType.abs
    apply HasType.app (τ₂ := <{ Bool }>)
    · apply HasType.var; rfl
    · apply HasType.app (τ₂ := <{ Bool }>)
      · apply HasType.var; rfl
      · apply HasType.var; rfl
```
:::::
::::::

::::::full
:::::exercise (rating := 2) (name := "typing_example_3")
다음 타이핑 유도가 성립함을 형식적으로 증명하세요.

```display
∃ τ,
   ∅ ⊢ λX : Bool → Bool . λY : Bool → Bool . λZ : Bool .
               Y (X Z)
         ⦂ τ
```

```lean
theorem typing_example_3 :
    ∃ τ,
      <{ ∅ ⊢ λ X : Bool → Bool . λ Y : Bool → Bool . λ Z : Bool .
              Y (X Z)
            ⦂ τ }> := by
  solution!
    exists <{ (Bool → Bool) → (Bool → Bool) → (Bool → Bool) }>
    apply_rules using StlcTyping
```

:::gradeTheorem "2" typing_example_3
:::
:::::

::::::

:::slidebreak
:::

어떤 항에는 타입을 매길 수 _없다_는 것도 보일 수 있습니다. 예를 들어 항 `λX:Bool. λY:Bool. X Y`에 타입을 부여하는 타이핑 유도가 없음을 확인할 수 있습니다. 즉,

```display
¬ ∃ τ, ∅ ⊢ λX:Bool. λY:Bool. X Y ⦂ τ
```

```lean
example :
    ¬ ∃ τ, <{ ∅ ⊢ λ X : Bool . λ Y : Bool . X Y ⦂ τ }> := by
  intro ⟨τ, hc⟩
  -- `inversion`을 한 번 쓸 때마다 유도의 규칙이 하나 벗겨지고,
  -- 남은 전제에는 이름이 붙습니다. 이전 가설은 사라지므로
  -- 문맥이 작게 유지됩니다.
  inversion hc with
  | abs h₁ =>
    inversion h₁ with
    | abs h₂ =>
      inversion h₂ with
      | app _ hf =>
        inversion hf with
        | var hx =>
          -- 문맥에서 `X`는 `Bool`에 바인딩되어 있지만,
          -- 적용 규칙은 이 변수가 화살표 타입을 가져야 한다고 요구합니다.
          injections
```

::::::full
:::::exercise (rating := 3) (name := "typing_nonexample_3") (optional := true)
타입을 매길 수 없는 또 다른 예입니다. 다음 항에 타입을 매길 수 없음을 형식적으로 증명하세요.

```display
¬ ∃ σ τ, ∅ ⊢ λX:σ. X X ⦂ τ
```

```lean
theorem typing_nonexample_3 : ¬ ∃ τ σ, <{ ∅ ⊢ λ X : τ . X X ⦂ σ }> := by
  solution!
    -- `X`가 두 번 나타나므로 그 타입 `τ`는 `τ = τ → σ`를 만족해야 하는데,
    -- 이를 만족하는 (유한한) 타입은 없습니다.
    have arrow_ne : ∀ (τ₁ τ₂ : Ty), τ₁ ≠ Ty.arrow τ₁ τ₂ := by
      intro τ₁
      induction τ₁ with
      | bool => intro τ₂ h; cases h
      | arrow A B ihA _ => intro τ₂ h; injection h with h₁ _; exact ihA B h₁
    intro ⟨τ, σ, hc⟩
    inversion hc with
    | abs h₁ =>
      inversion h₁ with
      | app ha hf =>
        inversion hf with
        | var hx =>
          inversion ha with
          | var hy =>
            exact arrow_ne _ _ ((Option.some.inj hy).symm.trans (Option.some.inj hx))
```
:::::

::::::

::::quiz
다음 명제 중 증명할 수 _없는_ 것은 무엇입니까?

(A) `Y ↦ Bool ; ∅ ⊢ λX:Bool. X ⦂ Bool → Bool`

(B) `∃ τ,  ∅ ⊢ λY:Bool → Bool. λX:Bool. Y X ⦂ τ`

(C) `∃ τ,  ∅ ⊢ λY:Bool → Bool. λX:Bool. X Y ⦂ τ`

(D) `∃ σ, X ↦ σ ; ∅ ⊢ λY:Bool → Bool. Y X ⦂ (Bool → Bool) → σ`
::::

:::quizSolution
(C) `∃ τ,  ∅ ⊢ λY:Bool → Bool. λX:Bool. X Y ⦂ τ` — 여기서 `X`는 `Bool` 타입이므로 (이 경우 `Y`에) 적용할 수 있는 함수가 아닙니다.
:::

::::quiz
다음 중 증명할 수 없는 것은 무엇입니까?

(A) `∃ τ,  ∅ ⊢ λY:Bool → Bool → Bool. λX:Bool. Y X ⦂ τ`

(B) `∃ σ τ, X ↦ σ ; ∅ ⊢ X X X ⦂ τ`

(C) `∃ σ υ τ, X ↦ σ ; Y ↦ υ ; ∅ ⊢ λZ:Bool. X (Y Z) ⦂ τ`

(D) `∃ σ τ, X ↦ σ ; ∅ ⊢ λY:Bool. X (X Y) ⦂ τ`
::::

:::quizSolution
(B) `∃ σ τ, X ↦ σ ; ∅ ⊢ X X X ⦂ τ` — `X`를 자기 자신에게 두 번 적용하려면 그 타입 `σ`가 등식 `σ = σ → σ → τ`를 만족해야 하는데, 그런 타입은 없습니다.
:::

::::hide
```
/- LATER: Turn this into a quiz!  Maybe the next one too. -/

-- EX1? (typing_statements)

/- Which of the following propositions are provable?
       - [Y:Bool ⊢ λX:Bool. X ⦂ Bool → Bool] -/
-- QUIETSOLUTION
/-             - Yes -/
-- /QUIETSOLUTION
/-        - [∃ τ,  ∅ ⊢ λY:Bool → Bool. λX:Bool. Y X ⦂ τ] -/
-- QUIETSOLUTION
/-             - Yes -/
-- /QUIETSOLUTION
/-        - [∃ τ,  ∅ ⊢ λY:Bool → Bool. λX:Bool. X Y ⦂ τ] -/
-- QUIETSOLUTION
/-             - No -/
-- /QUIETSOLUTION
/-        - [∃ σ, X:σ ⊢ λY:Bool → Bool. Y X ⦂ (Bool → Bool) → σ] -/
-- QUIETSOLUTION
/-             - Yes -/
-- /QUIETSOLUTION
/-        - [∃ σ τ,  X:σ ⊢ X X X ⦂ τ] -/
-- QUIETSOLUTION
/-             - No -/
-- /QUIETSOLUTION
-- []

-- EX1M (more_typing_statements)
/- HIDE: Should we change A/B/C to Bool?  BAY: No, these get much less
interesting if A/B/C are all changed to Bool. -/
/- Which of the following propositions are provable (where [A], [B],
    and [C] stand for arbitrary types)?  For the ones that are, give
    witnesses for the existentially bound variables.
       - [∃ τ,  ∅ ⊢ λY:B → B → B. λX:B. Y X ⦂ τ] -/
-- QUIETSOLUTION
/-          - Answer: Yes
[[
           τ = (B → B → B) → B → (B → B)
]] -/
-- /QUIETSOLUTION
/-        - [∃ τ,  ∅ ⊢ λX:A → B. λY:B → C. λZ:A. Y (X Z) ⦂ τ] -/
-- QUIETSOLUTION
/-          - Answer: Yes
[[
           τ = (A → B) → (B → C) → A → C
]] -/
-- /QUIETSOLUTION
/-        - [∃ σ υ τ,  X:σ, Y:υ ⊢ λZ:A. X (Y Z) ⦂ τ] -/
-- QUIETSOLUTION
/-          - Answer: Yes
[[
           σ == B → C
           υ == A → B
           τ == A → C
]]
or
[[
           σ = A → A
           υ = A → A
           τ = A → A
]] -/
-- /QUIETSOLUTION
/-        - [∃ σ τ,  X:σ ⊢ λY:A. X (X Y) ⦂ τ] -/
-- QUIETSOLUTION
/-          - Answer: Yes
[[
           σ == A → A
           τ == A → A
]] -/
-- /QUIETSOLUTION
/-        - [∃ σ υ τ,  X:σ ⊢ X (λZ:υ. Z X) ⦂ τ] -/
-- QUIETSOLUTION
/-          - Answer: No -/
-- /QUIETSOLUTION

-- GRADE_MANUAL 1: more_typing_statements
-- []
```
::::

```lean
end Stlc
```

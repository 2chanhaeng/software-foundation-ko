// Hoare: 호어 논리, 1부: 이 판의 몫. 본문은 /common/plf/hoare.typ에 있고, 이 파일은 이 판의 레이블(ids),
// 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/plf/hoare.typ": hoare
#show: chapter

#let ids = (
  "Hoare": <plf-Hoare>,
  "단언": <plf-Hoare--1>,
  "단언을 위한 표기법": <plf-Hoare--1-1>,
  "단언의 예": <plf-Hoare--1-2>,
  "단언 함의": <plf-Hoare--1-3>,
  "비형식적으로 본 호어 삼중쌍": <plf-Hoare--2>,
  "형식적으로 본 호어 삼중쌍": <plf-Hoare--3>,
  "증명 규칙": <plf-Hoare--4>,
  "Skip": <plf-Hoare--4-1>,
  "순차 실행": <plf-Hoare--4-2>,
  "대입": <plf-Hoare--4-3>,
  "귀결": <plf-Hoare--4-4>,
  "자동화": <plf-Hoare--4-5>,
  "순차 실행 + 대입": <plf-Hoare--4-6>,
  "조건문": <plf-Hoare--4-7>,
  "예제": <plf-Hoare--4-7-1>,
  "연습문제: 한쪽 조건문": <plf-Hoare--4-7-2>,
  "While 루프": <plf-Hoare--4-8>,
  "연습문제: REPEAT": <plf-Hoare--4-8-1>,
  "요약": <plf-Hoare--5>,
  "추가 연습문제": <plf-Hoare--6>,
  "Havoc": <plf-Hoare--6-1>,
  "Assert와 Assume": <plf-Hoare--6-2>,
  "Equiv": <plf-Equiv>,
)

#let tokens = (
  "fun st ⇒ st X = 3": (body: [`fun st => st[X] = 3`], batchim: true),
  "fun st ⇒ True": (body: [`fun st => True`], batchim: false),
  "fun st ⇒ False": (body: [`fun st => False`], batchim: false),
  "P ->> Q": (body: [`P ↠ Q`], batchim: false),
  "X := X + 1": (body: [`X := X + 1`], batchim: true),
  "X = 0": [`X = 0`],
  "X = 1": (body: [`X = 1`], batchim: true),
  "{{X = m}} X := X + 1 {{X = m + 1}}": (body: [`{{X = m}} X := X + 1 {{X = m + 1}}`], batchim: true),
  "valid_hoare_triple": [`ValidHoareTriple`],
  "Y = 1": (body: [`Y = 1`], batchim: true),
  "X + Y": (body: [`X + Y`], batchim: false),
  "X + Y = 1": (body: [`X + Y = 1`], batchim: true),
  "X := a": (body: [`X := a`], batchim: false),
  "assertion_sub": (body: [`Assertion.subst`], batchim: false),
  "subst_aexp": [`Aexp.subst`],
  "P [X ⊢> a]": (body: [`P [X ↦ a]`], batchim: false),
  "(X ≤ 5) [X ⊢> 3]": (body: [`(X ≤ 5) [X ↦ 3]`], batchim: true),
  "(X ≤ 5) [X ⊢> X + 1]": (body: [`(X ≤ 5) [X ↦ X + 1]`], batchim: true),
  "X + 1": (body: [`X + 1`], batchim: true),
  "∃": (body: [`exists`], batchim: false),
  "apply hoare_asgn": (body: [`apply hoare_asgn`], batchim: true),
  "hoare_asgn": [`hoare_asgn`],
  "(X = 3) [X ⊢> 3]": (body: [`(X = 3) [X ↦ 3]`], batchim: true),
  "assertion_auto": (body: [`assertion_auto`], batchim: false),
  "->>": [`↠`],
  "hoare_consequence_pre": (body: [`hoare_consequence_pre`], batchim: false),
  "unfold valid_hoare_triple": (body: [`rw [validHoareTriple_def]`], batchim: false),
  "y₁": (body: [`y1`], batchim: true),
  "E_Seq": (body: [`EvalR.seq`], batchim: true),
  "E_Asgn": [`EvalR.asgn`],
  "y₂": (body: [`y2`], batchim: false),
  "st' Y": (body: [`st'[Y]`], batchim: false),
  "true": (body: [`true`], batchim: false),
  "false": (body: [`false`], batchim: false),
  "if₁ b then c end": (body: [`if1 (b) { c }`], batchim: false),
  "if₁": [`if1`],
  "hoare_if₁": (body: [`hoare_if1`], batchim: true),
  "com": [`Com`],
  "assertion_auto''": (body: [`assertion_auto`], batchim: false),
  "REPEAT": (body: [`repeat`], batchim: false),
  "ceval": [`Com.EvalR`],
  "ceval (2)": (body: [`Com.EvalR`], batchim: true),
  "ex1_repeat": (body: [`ex1Repeat`], batchim: false),
  "hoare_while": (body: [`hoare_while`], batchim: true),
  "HAVOC": [`havoc`],
  "result": [`Result`],
  "{{P}} c {{Q}}": (body: [`{{ P }} c {{ Q }}`], batchim: false),
  "r": (body: [`r`], batchim: true),
)

#let parts = (
  // Hoare
  "Hoare 1": [
#xlink(<lf-Imp>)[Imp] 장과 #link(<plf-Equiv>)[Equiv] 장에서 우리는 Imp 프로그램을 정밀하게 이야기하기 위한 수학적 도구를 쌓아 올렸습니다. 프로그램의 연산 의미론을 주는 평가 관계, 그리고 두 프로그램이 같은 일을 하는지 판단하기 위한 행동 동치 개념이 그것입니다. 이제 우리는 다른 종류의 질문으로 눈을 돌립니다. 바로 프로그램 하나가 우리가 의도한 대로 동작하는가 하는 질문입니다.

이 장의 목표는 간단한 _프로그램 검증_을 위한 도구를 개발하는 것입니다. 즉, Imp의 정밀한 정의를 사용해 특정 프로그램이 그 동작에 대한 특정 명세를 만족한다는 것을 형식적으로 증명하는 것입니다. 우리는 _플로이드-호어 논리(Floyd-Hoare Logic)_, 흔히 줄여서 _호어 논리_라고 부르는 추론 체계를 개발할 것입니다. 이 체계는 Imp의 구문 구성 요소마다 범용 "증명 규칙"을 하나씩 마련해 주어서, 정확성 증명의 구조가 그 증명이 다루는 프로그램의 구조를 그대로 반영하게 합니다. 1960년대에 처음 개발된 호어 논리는 지금도 학계와 산업계에서 실제 소프트웨어 시스템을 명세하고 검증하는 데 쓰이는 수많은 도구의 기반입니다.
],
  // 단언
  "Assertion": [
_단언_이란 프로그램 메모리의 상태에 대한 논리적 주장, 형식적으로 말하면 `State`에 대한 술어입니다.

```lean
open scoped Com MyGetElem KVPair
open Com

abbrev Assertion := State → Prop
```
],
  "단언 1": [
#quiz[
다음 단언들을 한국어로 풀어 써 보세요(즉, 각 단언을 만족하는 상태가 어떤 것인지 말해 보세요).

(A) `fun st => st[X] ≤ st[Y]`

(B) `fun st => st[X] = 3 ∨ st[X] ≤ st[Y]`

(C) `fun st => st[Z] * st[Z] ≤ st[X] ∧ ¬ ((st[Z] + 1) * (st[Z] + 1) ≤ st[X])`
]
],
  "연습문제 assertions": body => exercise(stars: 1, name: "assertions", optional: true, body),
  "assertion1": [
```lean
namespace ExAssertions
def assertion1 : Assertion := fun st => st[X] ≤ st[Y]
def assertion2 : Assertion :=
  fun st => st[X] = 3 ∨ st[X] ≤ st[Y]
def assertion3 : Assertion :=
  fun st => st[Z] * st[Z] ≤ st[X] ∧
            ¬ ((st[Z] + 1) * (st[Z] + 1) ≤ st[X])
def assertion4 : Assertion :=
  fun st => st[Z] = max st[X] st[Y]
```

```lean
end ExAssertions
```
],
  "assertion2": none,
  // 단언을 위한 표기법
  "단언을 위한 표기법 1": [
단언을 이렇게 적는 방식은 두 가지 이유로 조금 번거로울 수 있습니다. (1) 우리가 적는 단언은 하나도 빠짐없이 `fun st => `로 시작하게 되고, (2) 단언 안에서 변수를 조회할 때 쓰는 상태는 오직 이 상태 `st` 하나뿐입니다(서로 다른 두 메모리 상태를 동시에 이야기해야 할 일은 거의 없을 것입니다). 예제를 비형식적으로 논의할 때는 몇 가지 단순화 규약을 따르겠습니다. 맨 앞의 `fun st =>`를 빼고, `st[X]`를 뜻할 때 그냥 `X`라고 적겠습니다. 따라서 다음과 같이 적는 대신

#display(```
fun st => st[X] = m
```)

그냥 다음과 같이 적습니다.

#display(```
{{ X = m }}.
```)
],
  "getAssn": [
이 예는 호어 논리를 다루는 장들 전체에서 사용할 규약도 하나 보여 줍니다. 비형식적인 단언에서 `X`, `Y`, `Z` 같은 대문자는 Imp 변수이고, `x`, `y`, `m`, `n` 같은 소문자는 보통의 Lean 변수입니다. 그래서 비형식적인 표현을 형식적인 표현으로 옮길 때 `X`는 `st[X]`로 바꾸지만 `m`은 그대로 둡니다.

위에서 설명한 규약은 #xlink(<lf-Imp>)[Imp] 장에서 `imp { … }` 표기법을 만들 때와 마찬가지로, 약간의 구문 마법으로 구현할 수 있습니다. 이 새 표기법은 `Aexp`, 숫자, `Prop`이 `{{ _ }}` 괄호 사이에 나타나면 이것들을 자동으로 `Assertion`으로 끌어올립니다.

이 표기법이 어떻게 동작하는지 자세히 이해할 필요는 없으므로, 아래의 접을 수 있는 블록에 넣어 두었습니다.

#details(summary: [표기법: 단언])[
```lean
namespace Assertion

open Lean Elab Term Meta Imp.Elab

scoped syntax:max "assn(" ident "; " term ")" : term
scoped syntax:lead "{{" term "}}" : term

-- `: Assertion`은 결과 타입이 `State → Prop`이 되도록 보장합니다.
macro_rules
  | `({{ $t }}) =>
      `((fun st : _root_.State => assn(st; $t) : Assertion))

macro_rules
  | `(assn($st; $t)) => do
    let result ← match t with
      | `(($P)) => ``((assn($st; $P)))
      | `($l = $r) => ``(assn($st; $l) = assn($st; $r))
      | `($l + $r) => ``(assn($st; $l) + assn($st; $r))
      | `($l - $r) => ``(assn($st; $l) - assn($st; $r))
      | `($l * $r) => ``(assn($st; $l) * assn($st; $r))
      | `($l ≤ $r) => ``(assn($st; $l) ≤ assn($st; $r))
      | `($l < $r) => ``(assn($st; $l) < assn($st; $r))
      | `($l ≥ $r) => ``(assn($st; $l) ≥ assn($st; $r))
      | `($l > $r) => ``(assn($st; $l) > assn($st; $r))
      | `($l ∧ $r) => ``(assn($st; $l) ∧ assn($st; $r))
      | `($l ∨ $r) => ``(assn($st; $l) ∨ assn($st; $r))
      | `($l → $r) => ``(assn($st; $l) → assn($st; $r))
      | `($l ↔ $r) => ``(assn($st; $l) ↔ assn($st; $r))
      | `(¬ $p) => ``(¬ assn($st; $p))
      | `($f $args*) => do
        let mut result := f
        for arg in args do
          result ← `($result assn($st; $arg))
        pure result
      | _ => Macro.throwUnsupported
    return withSourceInfoOf t result

elab_rules : term
  | `(assn($st; $t:term)) => do
    let t ← elabTerm t none
    let ty ← whnf (← inferType t)
    tryPostponeIfMVar ty
    let st ← elabTerm st none
    match_expr ty with
    | String => mkAppM ``_root_.MyGetElem.getElem #[st, t]
    | Aexp => mkAppM ``Aexp.eval #[st, t]
    | Bexp => mkAppM ``Bexp.eval #[st, t]
    | _ =>
      match ty with
      | .forallE _ domain body _ =>
        if body.isProp &&
            (← isDefEq domain (mkConst ``_root_.State)) then
          pure <| mkApp t st
        else
          pure t
      | _ => pure t

```

```lean
end Assertion
open scoped Assertion
```
]

단언 안의 함수 적용은 인자를 자동으로 현재 상태에서 해석합니다. 따라서 `{{ f e1 ... en }}`은 `fun st => f (e1 st) ... (en st)`를 뜻합니다.

가끔은 단언을 Lean 함수로 직접 적는 편이 더 간단할 때가 있습니다. `fun st => …`는 탈출 표시 없이 단언 표기법 안에 그대로 넣을 수 있고, 단언의 이름도 마찬가지입니다.

예를 들어 `{{ fun st => ∀ x, st[x] = 0 }}`은 주어진 상태에서 모든 변수가 `0`으로 매핑된다는 단언을 나타냅니다.

(함수를 인자에 _적용해서_ 얻은 단언, 이를테면 `f x y`는 `fun st => f x y st`로 적어야 합니다. 그렇지 않으면 표기법이 `x`와 `y`를 현재 상태에서 해석하기 때문입니다. 이 장 끝의 `havoc` 연습문제에서 그런 예를 보게 될 것입니다.)

#details(summary: [표기법 구현: 단언을 다시 출력하기])[
#xlink(<lf-imp-notations>)[Imp 장]에서와 마찬가지로, 위의 단언 표기법은 _입력_ 전용입니다. Lean은 `{{ X ≤ 5 }}`를 읽어 들이지만, 출력할 때는 기본적으로 여전히 그 밑에 깔린 함수를 보여 줍니다. 아래의 역정교화기(delaborator)는 평범한 단언에 대해 이 간극을 메워 줍니다. Lean이 본문을 다시 세울 수 있는 상태 람다는 `{{ … }}` 표기법으로 다시 출력되고, Lean이 다시 세울 수 없는 단언은 대신 날것의 `fun st => …` 꼴로 출력됩니다. 이 꼴은 바로 이 표기법의 탈출 구문이므로, 화면에 보이는 것은 언제나 올바른 입력입니다. 아래에서 단언이 관련된 새 표기법(함의, 호어 삼중쌍, 치환)이 나올 때마다, 그 옆에 정의한 작은 역정교화기가 이 출력 방식을 그 표기법까지 넓혀 줍니다. 앞에서와 마찬가지로 세부 사항을 이해할 필요는 없습니다.

```lean
namespace Assertion.Delab

open Lean PrettyPrinter Delaborator SubExpr Imp.Elab Imp.Delab

private def getAssn (stx : Term) : Term :=
  withSourceInfoOf (canonical := false) stx <| Unhygienic.run do
  match stx with
  | `({{ $P }}) => return P
  | _ => return stx

/-- Rebuild the surface form of an assertion body, undoing the state
threading the `assn` elaborator performs: `st[X]` prints as `X`,
`Aexp.eval st a` as `a`, `Bexp.eval st b = true` as `b`, an applied
assertion `P st` as `P`, and a subterm that does not mention the state
prints as itself. -/
partial def delabBody (stId : FVarId) : DelabM Term := do
  let e ← getExpr
  if !e.containsFVar stId then
    delab
  else
    match_expr e with
    | MyGetElem.getElem _ _ _ _ st k =>
      guard (st == .fvar stId)
      if let .lit (.strVal s) := k then
        `($(mkIdent (Name.mkSimple s)):ident)
      else
        withAppArg delab
    | Aexp.eval st _ =>
      guard (st == .fvar stId)
      withAppArg delab
    | HAdd.hAdd _ _ _ _ _ _ =>
      `($(← withAppFn <| withAppArg (delabBody stId)) +
        $(← withAppArg (delabBody stId)))
    | HSub.hSub _ _ _ _ _ _ =>
      `($(← withAppFn <| withAppArg (delabBody stId)) -
        $(← withAppArg (delabBody stId)))
    | HMul.hMul _ _ _ _ _ _ =>
      `($(← withAppFn <| withAppArg (delabBody stId)) *
        $(← withAppArg (delabBody stId)))
    | Eq _ l r =>
      -- `Bexp.eval st b = true`는 맨 불리언 `b`에 상태를 끼워
      -- 넣은 꼴입니다
      if r.isConstOf ``Bool.true && l.isAppOfArity ``Bexp.eval 2
          && l.appFn!.appArg! == .fvar stId then
        withAppFn <| withAppArg <| withAppArg delab
      else
        `($(← withAppFn <| withAppArg (delabBody stId)) =
          $(← withAppArg (delabBody stId)))
    | Ne _ _ _ =>
      `($(← withAppFn <| withAppArg (delabBody stId)) ≠
        $(← withAppArg (delabBody stId)))
    | LE.le _ _ _ _ =>
      `($(← withAppFn <| withAppArg (delabBody stId)) ≤
        $(← withAppArg (delabBody stId)))
    | LT.lt _ _ _ _ =>
      `($(← withAppFn <| withAppArg (delabBody stId)) <
        $(← withAppArg (delabBody stId)))
    | GE.ge _ _ _ _ =>
      `($(← withAppFn <| withAppArg (delabBody stId)) ≥
        $(← withAppArg (delabBody stId)))
    | GT.gt _ _ _ _ =>
      `($(← withAppFn <| withAppArg (delabBody stId)) >
        $(← withAppArg (delabBody stId)))
    | And _ _ =>
      `($(← withAppFn <| withAppArg (delabBody stId)) ∧
        $(← withAppArg (delabBody stId)))
    | Or _ _ =>
      `($(← withAppFn <| withAppArg (delabBody stId)) ∨
        $(← withAppArg (delabBody stId)))
    | Iff _ _ =>
      `($(← withAppFn <| withAppArg (delabBody stId)) ↔
        $(← withAppArg (delabBody stId)))
    | Not _ =>
      `(¬ $(← withAppArg (delabBody stId)))
    | _ =>
      if e.isArrow then
        `($(← withBindingDomain (delabBody stId)) →
          $(← withBindingBody `h (delabBody stId)))
      else if let .app f v := e then
        if v == .fvar stId && !f.containsFVar stId then
          -- 적용된 단언 `P st`(또는 적용된 탈출 람다)입니다. 상태를
          -- 그 밖의 무언가에 넘긴 것(이를테면 `Result.normal st`)은
          -- 단언이 아니므로, 이때는 람다 전체를 대신 날것
          -- 그대로 출력합니다
          let fty ← Meta.whnfR (← Meta.inferType f)
          guard <| fty.isArrow && fty.bindingBody!.isProp
          guard <|
            ← Meta.isDefEq fty.bindingDomain! (mkConst ``_root_.State)
          if f.isLambda then
            -- 적용된 탈출 람다 `(fun st' => …) st`입니다. 변수
            -- 자리에 구체적인 단언을 치환하고 나면 이런 꼴이
            -- 남습니다. 이때는 본문을 출력하되 `st'` 자리에
            -- `st`를 넣습니다
            descend (f.bindingBody!.instantiate1 v) 0 (delabBody stId)
          else
            -- 중괄호 안에서 다시 읽어도 똑같은 것은 이름이나
            -- 치환뿐입니다. 그 밖의 적용된 항(이를테면
            -- `havoc_pre x Q st`)은 인자마다 상태가 끼워 넣어져
            -- 버릴 것이므로 탈출 꼴을 그대로 유지합니다
            guard <| f.isFVar || f.isConst || f.isMVar ||
              f.isAppOf `Assertion.subst
            withAppFn delab
        else
          `($(← withAppFn (delabBody stId))
            $(← withAppArg (delabBody stId)))
      else
        failure

/-- Print an `Assertion`-valued term as it appears inside `{{ … }}`: a
state lambda is un-threaded; a term the printer cannot rebuild falls
back to the lambda itself, which is exactly this notation's escape
form.  An applied lambda at the head of the body, `fun st => (fun
st' => …) st`, is reduced first so that the escape form stays a
single lambda. -/
partial def delabAssn : DelabM Term := do
  let e ← getExpr
  if e.isLambda then
    let e := e.updateLambdaE! e.bindingDomain! e.bindingBody!.headBeta
    descend e 0 do
      (withBindingBody' `st (pure ·.fvarId!) fun stId =>
          delabBody stId)
        <|> Delaborator.delab
  else
    delab

/-- Print an assertion-position argument: a state lambda gets the
`{{ … }}` notation; any other term (a named assertion, a substitution)
already reads well bare. -/
def delabAssnArg (i : Nat) : DelabM Term := do
  if (← withNaryArg i getExpr).isLambda then
    `({{ $(← withNaryArg i delabAssn) }})
  else
    withNaryArg i Delaborator.delab

/-- Print a bare assertion lambda in `{{ … }}` notation.  Keyed on
lambdas at large, so the guards bail out cheaply unless the binder
is a `State` and the body is a proposition the printer can rebuild. -/
@[delab lam]
def delabAssertion : Delab := whenPPOption getPPNotation do
  let e ← getExpr
  guard <| e.isLambda && e.bindingDomain!.isConstOf ``_root_.State
  let P ← withBindingBody' `st (pure ·.fvarId!) fun stId => do
    guard (← Meta.inferType (← getExpr)).isProp
    delabBody stId
  `({{ $P }})

/-- An existential over states, `∃ st, …`, is printed as a binder
rather than as `Exists {{ … }}`: its body is a state lambda, but not
an assertion. -/
@[delab app.Exists]
def delabExistsState : Delab := whenPPOption getPPNotation do
  let e ← getExpr
  guard <| e.isAppOfArity ``Exists 2
  let lam := e.appArg!
  guard <| lam.isLambda && lam.bindingDomain!.isConstOf ``_root_.State
  withAppArg <| withBindingBodyUnusedName fun x => do
    let x : TSyntax `ident := ⟨x⟩
    let body ← delab
    `(∃ $x:ident, $body)

end Assertion.Delab
```
]
],
  // 단언의 예
  "assertion3": [
```lean
namespace ExamplePrettyAssertions

def assertion1 : Assertion := {{ X = 3 }}
def assertion2 : Assertion := {{ True }}
def assertion3 : Assertion := {{ False }}
def assertion4 : Assertion := {{ True ∨ False }}
def assertion5 : Assertion := {{ X ≤ Y }}
def assertion6 : Assertion := {{ X = 3 ∨ X ≤ Y }}
def assertion7 : Assertion := {{ Z = max X Y }}
def assertion8 : Assertion := {{ Z * Z ≤ X
                                 ∧ ¬ (((Z + 1) * (Z + 1)) ≤ X) }}
def assertion9 : Assertion := {{ Nat.add X Y > max Y X }}
```

```lean
#print assertion8
```

#output(severity: "information", ```
def ExamplePrettyAssertions.assertion8 : Assertion :=
{{Z * Z ≤ X ∧ ¬(Z + 1) * (Z + 1) ≤ X}}
```)

```lean
end ExamplePrettyAssertions
```
],
  // 단언 함의
  "assert_implies": ```lean
def AssertImplies (P Q : Assertion) : Prop :=
  ∀ st : State, P st → Q st
```,
  "assertImplies_def": [
```lean
namespace Assertion
scoped notation:26 P:27 " ↠ " Q:27 => AssertImplies P Q
end Assertion

theorem assertImplies_def {P Q : Assertion} :
    P ↠ Q ↔ ∀ st : State, P st → Q st := by rfl
```

(`scoped` 키워드는 이 표기법이 전역적인 것이 아니라 `Assertion` 네임스페이스가 열려 있는 곳에서만 쓸 수 있다는 것을 Lean에게 알려 줍니다. 이 장에서는 내내 이 네임스페이스가 열려 있습니다.)

VS Code에서 `↠` 기호를 입력하려면 `\rr-`라고 치면 됩니다.
],
  "AssertIff": [
```lean
def AssertIff (P Q : Assertion) : Prop :=
  (P ↠ Q) ∧ (Q ↠ P)

namespace Assertion
scoped notation:26 P:27 " ↞↠ " Q:27 => AssertIff P Q
end Assertion

theorem assertIff_def {P Q : Assertion} :
    P ↞↠ Q ↔ (P ↠ Q) ∧ (Q ↠ P) := by rfl
```

VS Code에서 `↞↠` 기호를 입력하려면 `\llrr` 또는 `\ll-\rr-`라고 치면 됩니다.

#details(summary: [표기법 구현: 함의를 다시 출력하기])[
이에 짝을 이루는 역정교화기는 단언 사이의 함의와 동치를 다시 `↠` 표기법과 `↞↠` 표기법으로 출력합니다.

```lean
namespace Assertion.Delab
open Lean PrettyPrinter Delaborator SubExpr

@[delab app.AssertImplies]
def delabAssertImplies : Delab := whenPPOption getPPNotation do
  guard <| (← getExpr).isAppOfArity ``AssertImplies 2
  `($(← delabAssnArg 0) ↠ $(← delabAssnArg 1))

@[delab app.AssertIff]
def delabAssertIff : Delab := whenPPOption getPPNotation do
  guard <| (← getExpr).isAppOfArity ``AssertIff 2
  `($(← delabAssnArg 0) ↞↠ $(← delabAssnArg 1))

end Assertion.Delab
```
]
],
  // 비형식적으로 본 호어 삼중쌍
  "비형식적으로 본 호어 삼중쌍 1": [
_호어 삼중쌍_은 어떤 명령을 실행하기 전과 후의 상태에 대한 주장입니다. 호어 삼중쌍을 적을 때 흔히 쓰는 표기법이자 이 책에서 쓰는 표기법은

#display(```
{{P}} c {{Q}}
```)
],
  "비형식적으로 본 호어 삼중쌍 2": none,
  "비형식적으로 본 호어 삼중쌍 3": [
#display(```
{{X = 0}} X := X + 1 {{X = 1}}
```)
],
  "비형식적으로 본 호어 삼중쌍 4": [
#display(```
∀ m, {{X = m}} X := X + 1 {{X = m + 1}}
```)
],
  "비형식적으로 본 호어 삼중쌍 5": [
#quiz[
다음을 한국어로 풀어 써 보세요.

#display(```
1) {{True}} c {{X = 5}}

2) ∀ m, {{X = m}} c {{X = m + 5}}

3) {{X ≤ Y}} c {{Y ≤ X}}

4) {{True}} c {{False}}

5) ∀ m,
     {{X = m}}
     c
     {{Y = realFact m}}

6) ∀ m,
     {{X = m}}
     c
     {{(Z * Z) ≤ m ∧ ¬ ((Z + 1) * (Z + 1) ≤ m)}}
```)

#solution[
1. 명령 c가 임의의 상태에서 시작해 종료하면, X의 값이 5인 상태를 만들어 냅니다.
2. X의 값이 m인 상태에서 시작해 c가 종료하면, X의 값은 m+5입니다.
3. X의 값이 Y의 값보다 작거나 같은 상태에서 시작해 c가 종료하면, Y의 값은 X의 값보다 작거나 같습니다.
4. c는 어떤 상태에서 시작하더라도 종료하지 않습니다.
5. c가 종료하면, Y에는 X의 처음 값의 팩토리얼이 값으로 들어 있습니다.
6. X의 값이 m인 상태에서 시작해 c가 종료하면, Z에는 X의 처음 값의 정수 제곱근이 들어 있습니다.
]
]

#exercise(stars: 1, name: "triples", optional: true)[
다음을 한국어로 풀어 써 보세요.

#display(```
1) {{True}} c {{X = 5}}

2) ∀ m, {{X = m}} c {{X = m + 5}}

3) {{X ≤ Y}} c {{Y ≤ X}}

4) {{True}} c {{False}}

5) ∀ m,
     {{X = m}}
     c
     {{Y = realFact m}}

6) ∀ m,
     {{X = m}}
     c
     {{(Z * Z) ≤ m ∧ ¬ ((Z + 1) * (Z + 1) ≤ m)}}
```)
]

#quiz[
다음 호어 삼중쌍은 _타당_합니까? 즉, `P`, `c`, `Q` 사이에 주장된 관계가 참입니까?

#display(```
{{True}} X := 5 {{X = 5}}
```)

(A) 예

(B) 아니요

#solution[
예.
]
]

#quiz[
이것은 어떻습니까?

#display(```
{{X = 2}} X := X + 1 {{X = 3}}
```)

(A) 예

(B) 아니요

#solution[
예.
]
]

#quiz[
이것은 어떻습니까?

#display(```
{{True}} X := 5; Y := 0 {{X = 5}}
```)

(A) 예

(B) 아니요

#solution[
예.
]
]

#quiz[
이것은 어떻습니까?

#display(```
{{X = 2 ∧ X = 3}} X := 5 {{X = 0}}
```)

(A) 예

(B) 아니요

#solution[
예. 사전 조건이 만족되는 일이 결코 없기 때문입니다.
]
]

#quiz[
이것은 어떻습니까?

#display(```
{{True}} skip {{False}}
```)

(A) 예

(B) 아니요

#solution[
아니요.
]
]

#quiz[
이것은 어떻습니까?

#display(```
{{False}} skip {{True}}
```)

(A) 예

(B) 아니요

#solution[
예.
]
]

#quiz[
이것은 어떻습니까?

#display(```
{{True}} while true do skip end {{False}}
```)

(A) 예

(B) 아니요

#solution[
예. 루프가 결코 종료하지 않기 때문입니다.
]
]

#quiz[
이번에는 어떻습니까?

#display(```
{{X = 0}}
  while X = 0 do X := X + 1 end
{{X = 1}}
```)

(A) 예

(B) 아니요

#solution[
예.
]
]

#quiz[
이번에는 어떻습니까?

#display(```
{{X = 1}}
  while X ≠ 0 do X := X + 1 end
{{X = 100}}
```)

(A) 예

(B) 아니요

#solution[
예. 루프가 결코 종료하지 않기 때문입니다.
]
]
],
  "연습문제 valid_triples": body => exercise(stars: 1, name: "valid_triples", optional: true, body),
  "비형식적으로 본 호어 삼중쌍 6": [
#display(```
1) {{True}} X := 5 {{X = 5}}

2) {{X = 2}} X := X + 1 {{X = 3}}

3) {{True}} X := 5; Y := 0 {{X = 5}}

4) {{X = 2 ∧ X = 3}} X := 5 {{X = 0}}

5) {{True}} skip {{False}}

6) {{False}} skip {{True}}

7) {{True}} while true do skip end {{False}}

8) {{X = 0}}
    while X = 0 do X := X + 1 end
  {{X = 1}}

9) {{X = 1}}
    while X ≠ 0 do X := X + 1 end
  {{X = 100}}
```)
],
  "비형식적으로 본 호어 삼중쌍 7": none,
  // 형식적으로 본 호어 삼중쌍
  "valid_hoare_triple": [
```lean
open scoped HasEval

def ValidHoareTriple
    (P : Assertion) (c : Com) (Q : Assertion) : Prop :=
  ∀ {st st' : State},
    (st =[ c ]=> st') →
    P st →
    Q st'
```

#link(<plf-Equiv>)[Equiv]의 `Equiv` 타입클래스가 `≃`를 오버로딩한 것과 같은 방식으로, 타입클래스를 사용해 `{{ P }} c {{ Q }}` 표기법을 여러 명령 타입에 걸쳐 오버로딩합니다.

```lean
class HasTriple (α : Type) where
  Triple : Assertion → α → Assertion → Prop

instance : HasTriple Com where
  Triple := ValidHoareTriple
```

#details(summary: [표기법: 호어 삼중쌍])[
```lean
namespace HasTriple

/-- Hoare triple: `{{ P }} c {{ Q }}` with `imp_com` command syntax -/
scoped syntax:lead "{{" term "}} " imp_com:min " {{" term "}}" : term
scoped macro_rules
  | `({{ $P }} $c:imp_com {{ $Q }}) =>
      ``(HasTriple.Triple ({{ $P }}) (imp { $c }) ({{ $Q }}))

end HasTriple
```
]

기술적인 이유로 `ValidHoareTriple`를 축약 불가능(irreducible)하게 만들어 둡니다. 여러분의 증명에서 호어 삼중쌍이 타당함을 증명해야 한다면 `rw`나 `simp`와 함께 `validHoareTriple_def`를 사용하세요.

```lean
open scoped HasTriple

theorem validHoareTriple_def
  {P : Assertion} {c : Com} {Q : Assertion} :
    {{ P }} c {{ Q }} ↔ ∀ {st st' : State},
      (st =[ c ]=> st') →
      P st →
      Q st' := by rfl

attribute [irreducible] ValidHoareTriple
```

#details(summary: [표기법 구현: 삼중쌍을 다시 출력하기])[
역정교화기(delaborator)는 명령의 타입을 가리지 않습니다. 명령의 생성자들에 어떤 출력기가 등록되어 있든 그 출력기로 명령을 출력하고, 그 결과를 삼중쌍 안에 끼워 넣습니다. 그래서 언어를 확장하는 장에서는 자기만의 `Com`을 위한 출력기만 등록하면 됩니다.

```lean
namespace HasTriple.Delab

open Lean PrettyPrinter Delaborator SubExpr Assertion.Delab Imp.Delab
@[delab app.HasTriple.Triple]
def delabTriple : Delab := whenPPOption getPPNotation do
  guard <| (← getExpr).isAppOfArity ``HasTriple.Triple 5
  let P ← withNaryArg 2 delabAssn
  let c ← withNaryArg 3 delab
  let Q ← withNaryArg 4 delabAssn
  match c with
  | `(imp { $c:imp_com }) => ``({{ $P }} $c:imp_com {{ $Q }})
  | c => ``({{ $P }} ~$c {{ $Q }})

end HasTriple.Delab

namespace HasEval.Delab
open Lean PrettyPrinter Delaborator SubExpr Imp.Delab

def delabEvalR : Delab := whenPPOption getPPNotation do
  guard <| (← getExpr).getAppNumArgs == 3
  let c ← withNaryArg 0 delab
  let st ← withNaryArg 1 delab
  let st' ← withNaryArg 2 delab
  match c with
  | `(imp { $c:imp_com }) => ``($st =[ $c ]=> $st')
  | c => ``($st =[ ~$c ]=> $st')

attribute [app_delab Com.EvalR] delabEvalR

end HasEval.Delab
```
]
],
  "연습문제 hoare_post_true": body => exercise(stars: 1, name: "hoare_post_true", body),
  "hoare_post_true": ```lean
theorem hoare_post_true {P Q : Assertion} {c : Com}
    (h : ∀ st : State, Q st) :
    {{ P }} c {{ Q }} := by
  sorry
```,
  "hoare_post_true 2": none,
  "연습문제 hoare_pre_false": body => exercise(stars: 1, name: "hoare_pre_false", optional: true, body),
  "hoare_pre_false": ```lean
theorem hoare_pre_false {P Q : Assertion} {c : Com}
    (h : ∀ st : State, ¬ (P st)) :
    {{ P }} c {{ Q }} := by
  sorry
```,
  "hoare_pre_false 2": none,
  // 증명 규칙
  "증명 규칙 1": [
이 장에서 호어 논리를 제시하는 방식은 _모델 이론적_이라고 할 수 있습니다. 각 구문 형태에 대한 증명 규칙을 프로그램의 평가 동작에 관한 _정리_로 제시하고, `ValidHoareTriple`에 비추어 그 정당성을 보이기 때문입니다. 호어 논리를 제시하는 또 다른 방법은 완전히 별개의 증명 체계, 즉 귀납적 명제의 일부로서 공리와 추론 규칙의 집합을 정의한 다음, 호어 삼중쌍의 증명이란 그 논리에서의 타당한 유도라고 말하는 것입니다. 그러고 나면 그 논리의 모든 증명(유도)에 대응하는 `ValidHoareTriple`의 (Lean) 증명이 존재한다는 의미에서 이 논리가 _건전하다_는 것을 증명하게 됩니다. 이 접근 방식은 _증명 이론적_이라고 할 수 있습니다. 건전성을 증명하는 가장 자연스러운 방법은 모델 이론적 접근 방식을 거치는 것이므로, 여기서는 그 방식을 제시하고 증명 이론적 제시 방식(과 그 방식이 가질 수 있는 장점에 대한 논의)은 앞으로의 작업으로 남겨 둡니다.
],
  // Skip
  "hoare_skip": [
#display(centered: true, ```
--------------------  (hoare_skip)
{{ P }} skip {{ P }}
```)

```lean
theorem hoare_skip {P : Assertion} :
    {{ P }} skip {{ P }} := by
  rw [validHoareTriple_def]
  intro st st' h hpre
  inversion h
  exact hpre
```
],
  // 순차 실행
  "hoare_seq": [
#display(centered: true, ```
  {{ P }} c₁ {{ Q }}
  {{ Q }} c₂ {{ R }}
----------------------  (hoare_seq)
{{ P }} c₁; c₂ {{ R }}
```)

```lean
theorem hoare_seq {P Q R : Assertion} {c₁ c₂ : Com}
    (h₁ : {{ Q }} c₂ {{ R }}) (h₂ : {{ P }} c₁ {{ Q }}) :
    {{ P }} c₁; c₂ {{ R }} := by
  rw [validHoareTriple_def]
  intro st st' heval hpre
  inversion heval with
  | seq _ hc₁ hc₂ =>
    rw [validHoareTriple_def] at h₁ h₂
    -- 이제 각 정보 조각을 "줄줄이 엮어서" 결론을 내립니다.
    exact h₁ hc₂ (h₂ hc₁ hpre)
```
],
  // 대입
  "대입 1": [
#display(```
{{ ??? }}  X := Y  {{ X = 1 }}
```)
],
  "대입 2": [
한 가지 가능성은 `Y = 1`입니다. `Y`가 이미 `1`이라면, 이를 `X`에 대입했을 때 `X`가 `1`이 되기 때문입니다. 이렇게 하면 타당한 호어 삼중쌍을 얻습니다.

#display(```
{{ Y = 1 }}  X := Y  {{ X = 1 }}
```)
],
  "대입 3": [
#display(```
{{ ??? }}  X := X + Y  {{ X = 1 }}
```)
],
  "대입 4": [
#display(```
{{ X + Y = 1 }}  X := X + Y  {{ X = 1 }}
```)

이 기법은 왜 통할까요? 사후 조건은 대입되는 변수 `X`에 대해 성립하기를 바라는 어떤 성질 `P`를 지정합니다. 이 경우 `P`는 "`1`과 같다"입니다. 삼중쌍을 완성해서 타당하게 만들려면, 그 성질이 `X`에 대해 성립함을 보장하는 사전 조건을 찾아야 합니다. 그런 사전 조건은 `X`에 _대입되는 것이 무엇이든_ 그것에 대해 같은 성질이 성립함을 보장해야 합니다. 따라서 이 예에서는 `X + Y`에 대해 "`1`과 같다"가 성립해야 합니다. 이 기법이 보장하는 것이 바로 이것입니다.
],
  "대입 5": [
#display(```
{{ ??? }}  X := a  {{ Q }}
```)

그러면 사전 조건은 `Q`에서 `X`가 나타나는 곳을 모두 `a`로 바꾼 것이 됩니다.

이렇게 나타나는 곳을 바꾼다는 아이디어를 위한 표기법을 도입합시다. `Q [X ↦ a]`를 "`Q`에서 `X` 자리에 `a`를 치환한 것"이라는 뜻으로 정의합니다.
],
  "대입 6": [
#display(```
{{ Q [X ↦ a] }}  X := a  {{ Q }}
```)
],
  "대입 7": [
#display(```
{{ (X ≤ 5) [X ↦ X + 1] }}        (즉, X + 1 ≤ 5)
  X := X + 1
{{ X ≤ 5 }}

{{ (X = 3) [X ↦ 3] }}            (즉, 3 = 3)
  X := 3
{{ X = 3 }}

{{ (0 ≤ X ∧ X ≤ 5) [X ↦ 3] }}    (즉, 0 ≤ 3 ∧ 3 ≤ 5)
  X := 3
{{ 0 ≤ X ∧ X ≤ 5 }}
```)
],
  "assertion_sub": [
```lean
namespace Assertion

def subst (x : Ident) (a : Aexp) (P : Assertion) : Assertion :=
  fun (st : State) => P (x →ₜ a.eval st ; st)

theorem subst_def {x : Ident} {a : Aexp} {P : Assertion} :
    Assertion.subst x a P =
      fun (st : State) => P (x →ₜ a.eval st ; st) := by
  rfl

@[simp]
theorem subst_apply {x : Ident} {a : Aexp} {P : Assertion}
    {st : State} :
    Assertion.subst x a P st ↔ P (x →ₜ a.eval st ; st) := by rfl

end Assertion
```

단언 치환은 `P [X ↦ a]`라는 표기법으로 적습니다. 이 표기법은 앞의 표기법들과 마찬가지로 `{{ }}`에 타입클래스를 더하는 방식으로 구현되어 있습니다.

#details(summary: [표기법: 단언 치환])[
```lean
namespace Assertion

/-- Assertion substitution, written inside the braces: `{{ (P) [X ↦ a]
}}`. The substituted assertion is re-read with the same notation, so
Imp variables in it mean state lookups as usual; a named assertion is
passed through directly.  The high priority keeps `P [X ↦ a]` from
being read as `P` applied to a one-element list of `KVPair`s (the `{X
↦ 1}` state notation is open chapter-wide). -/
scoped syntax:max (priority := high) term:arg " [" ident " ↦ "
  imp_aexp "]" : term

macro_rules
  | `(assn($st; $P [$x ↦ $a:imp_aexp])) =>
    match P with
    | `($_:ident) => ``(Assertion.subst $x (aexp { $a }) $P $st)
    | _ => ``(Assertion.subst $x (aexp { $a }) ({{ $P }}) $st)

end Assertion

namespace Assertion.Delab
open Lean PrettyPrinter Delaborator SubExpr Imp.Elab Imp.Delab

/-- Print an `Assertion.subst` back in `P [x ↦ a]` notation.  Emits
the bare inside-the-braces form: the generic application case of
`delabBody` picks it up inside an assertion body, and the enclosing
printer supplies the single pair of braces. -/
@[app_unexpander Assertion.subst]
def unexpandSubst : Unexpander
  | `($_ $x $a $P) => do
    let x ← match x with
      | `($x:ident) => pure x
      | `($s:str) => pure (mkObjectIdentFrom s.raw s.getString)
      | _ => throw ()
    match getAssn P with
    | `($P:ident) => `($P:ident [$x:ident ↦ $(getAexp a):imp_aexp])
    | P => `(($P) [$x:ident ↦ $(getAexp a):imp_aexp])
  | _ => throw ()

end Assertion.Delab
```
]
],
  "대입 8": [
#display(```
P [ X ↦ a ]
```)
],
  "대입 9": [
#display(```
fun st =>
  (fun st' => st'[X] ≤ 5)
  (X →ₜ Aexp.eval st 3 ; st),
```)

이고, 이것은

#display(```
fun st =>
  (fun st' => st'[X] ≤ 5)
  (X →ₜ 3 ; st)
```)

로 단순화되며, 다시

#display(```
fun st =>
  ((X →ₜ 3 ; st)[X]) ≤ 5
```)

로, 마지막으로

#display(```
fun st =>
  3 ≤ 5.
```)
],
  "대입 10": [
#display(```
fun st =>
  (fun st' => st'[X] ≤ 5)
  (X →ₜ Aexp.eval st (aexp { X + 1 }) ; st),
```)

이고, 이것은

#display(```
fun st =>
  (X →ₜ Aexp.eval st (aexp { X + 1 }) ; st)[X] ≤ 5
```)

로 단순화되며, 다시

#display(```
fun st =>
  (Aexp.eval st (aexp { X + 1 })) ≤ 5.
```)
],
  "대입 11": [
치환을 사용하는 예를 몇 가지 들어 보겠습니다.

```lean
#check {{ (X ≤ 10) [X ↦ 2 * X] }}
#check (∀ st, ({{ (X ≤ 10) [X ↦ 2 * X] }}) st)
-- 명시적으로 쓰면:
#check (fun st =>
  Assertion.subst X (aexp { 2 * X }) ({{ X ≤ 10 }}) st)
```

#output(severity: "information", ```
{{(X ≤ 10) [X ↦ 2 * X]}} : State → Prop
```)

#output(severity: "information", ```
∀ (st : State), ({{(X ≤ 10) [X ↦ 2 * X]}}) st : Prop
```)

#output(severity: "information", ```
{{(X ≤ 10) [X ↦ 2 * X]}} : State → Prop
```)
],
  "equivalent_assertion1": [
```lean
namespace ExampleAssertionSub
example :
    {{ (X ≤ 5) [X ↦ 3] }} ↞↠ {{ 3 ≤ 5 }} := by
  rw [assertIff_def]
  constructor
  · rw [assertImplies_def]
    intro st _
    simp
  · rw [assertImplies_def]
    intro st _
    simp

example :
    {{ (X ≤ 5) [X ↦ X + 1] }} ↞↠ {{ (X + 1) ≤ 5 }} := by
  rw [assertIff_def]
  constructor
  · rw [assertImplies_def]
    intro st
    simp
  · rw [assertImplies_def]
    intro st
    simp

end ExampleAssertionSub
```

`simp` 호출은 대부분 `Assertion.subst_apply`와 `TotalMap.update_eq`, 그리고 `Aexp.eval_num` 같은 몇몇 `Aexp` 특성화 보조정리에 기댑니다.
],
  "대입 12": [
#display(centered: true, ```
-------------------------- (hoare_asgn)
{{Q [X ↦ a]}} X := a {{Q}}
```)
],
  "hoare_asgn": ```lean
theorem hoare_asgn {Q : Assertion} {x : Ident} {a : Aexp} :
    {{ Q [x ↦ a] }} x := a {{ Q }} := by
  rw [validHoareTriple_def]
  intro st st' heval hQ
  inversion heval with
  | asgn n h =>
    subst h
    rw [Assertion.subst_def] at hQ
    exact hQ
```,
  "assertion_sub_example": ```lean
theorem assertion_sub_example :
    {{ (X < 5) [X ↦ X + 1] }}
      X := X + 1
    {{ X < 5 }} := by
  exact hoare_asgn
```,
  "대입 13": [
#display(```
{{X < 4}} X := X + 1 {{X < 5}}
```)
],
  "대입 14": [
아래의 여러 증명에서는 _Typeclasses_ 장에서 증명한 전체 맵 갱신에 관한 사실들, 즉 `TotalMap.update_eq`, `TotalMap.update_neq`, `TotalMap.update_shadow`, `TotalMap.update_same`, `TotalMap.update_permute`를 사용합니다. 이 정리들이 무엇을 진술하는지 잘 이해해 두세요.
],
  "hoare_asgn_examples1": [
#exercise(stars: 2, name: "hoare_asgn_examples1", optional: true)[
```lean
theorem hoare_asgn_examples1 :
    ∃ P : Assertion,
      {{ P }}
        X := 2 * X
      {{ X ≤ 10 }} := by
  sorry
```
]

#exercise(stars: 2, name: "hoare_asgn_examples2", optional: true)[
```lean
theorem hoare_asgn_examples2 :
    ∃ P : Assertion,
      {{ P }}
        X := 3
      {{ 0 ≤ X ∧ X ≤ 5 }} := by
  sorry
```
]
],
  "연습문제 hoare_asgn_wrong": body => exercise(stars: 2, name: "hoare_asgn_wrong", body),
  "대입 15": [
#display(centered: true, ```
----------------------------- (hoare_asgn_wrong)
{{ True }} X := a {{ X = a }}
```)
],
  "hoare_asgn_wrong": ```lean
theorem hoare_asgn_wrong : ∃ a : Aexp,
    ¬ {{ True }} X := a {{ X = a }} := by
  sorry
```,
  "hoare_asgn_wrong 2": none,
  "연습문제 hoare_asgn_fwd": body => exercise(stars: 3, name: "hoare_asgn_fwd", level: "advanced", optional: true, body),
  "대입 16": [
#display(centered: true, ```
------------------------------------------ (hoare_asgn_fwd)
{{ P ∧ X = m }}
  X := a
{{ fun st => P (X →ₜ m ; st) ∧ st[X] = a.eval (X →ₜ m ; st) }}
```)
],
  "hoare_asgn_fwd": ```lean
theorem hoare_asgn_fwd {m : Nat} {a : Aexp} {P : Assertion} :
    {{ P ∧ X = m }}
      X := a
    {{ fun st => P (X →ₜ m ; st)
         ∧ st[X] = a.eval (X →ₜ m ; st) }} := by
  sorry
```,
  "hoare_asgn_fwd 2": none,
  "연습문제 hoare_asgn_fwd_exists": body => exercise(stars: 2, name: "hoare_asgn_fwd_exists", level: "advanced", optional: true, body),
  "hoare_asgn_fwd_exists": [
#display(centered: true, ```
------------------------------------ (hoare_asgn_fwd_exists)
{{ P }}
  X := a
{{ fun st => ∃ m, P (X →ₜ m ; st) ∧
                st[X] = a.eval (X →ₜ m ; st) }}
```)

```lean
theorem hoare_asgn_fwd_exists {a : Aexp} {P : Assertion} :
    {{ P }}
      X := a
    {{ fun st => ∃ m, P (X →ₜ m ; st) ∧
         st[X] = a.eval (X →ₜ m ; st) }} := by
  sorry
```
],
  "hoare_asgn_fwd_exists 2": none,
  // 귀결
  "귀결 1": [
#display(```
{{(X = 3) [X ↦ 3]}} X := 3 {{X = 3}},
```)

은 대입 규칙에서 곧바로 나오지만,

#display(```
{{True}} X := 3 {{X = 3}}
```)
],
  "귀결 2": [
#display(centered: true, ```
{{P'}} c {{Q}}
    P ↞↠ P'
--------------
{{P}} c {{Q}}
```)
],
  "hoare_consequence_pre": [
#display(centered: true, ```
{{P'}} c {{Q}}
    P ↠ P'
--------------   (hoare_consequence_pre)
{{P}} c {{Q}}

{{P}} c {{Q'}}
   Q' ↠ Q
--------------   (hoare_consequence_post)
{{P}} c {{Q}}
```)

형식적인 버전은 다음과 같습니다.

```lean
theorem hoare_consequence_pre {P P' Q : Assertion} {c : Com}
    (hhoare : {{ P' }} c {{ Q }}) (himp : P ↠ P') :
    {{ P }} c {{ Q }} := by
  rw [validHoareTriple_def] at hhoare ⊢
  intro st st' heval hpre
  apply hhoare heval
  rw [assertImplies_def] at himp
  exact himp _ hpre

theorem hoare_consequence_post {P Q Q' : Assertion} {c : Com}
    (hhoare : {{ P }} c {{ Q' }}) (himp : Q' ↠ Q) :
    {{ P }} c {{ Q }} := by
  rw [validHoareTriple_def] at hhoare ⊢
  intro st st' heval hpre
  rw [assertImplies_def] at himp
  apply himp
  exact hhoare heval hpre
```
],
  "hoare_asgn_example1": [
#display(```
{{ True }} ↠
{{ (X = 1) [X ↦ 1] }}
  X := 1
{{ X = 1 }}
```)

형식적으로는 이렇습니다.

```lean
theorem hoare_asgn_example1 :
    {{True}} X := 1 {{X = 1}} := by
  apply hoare_consequence_pre (P' := {{ (X = 1) [X ↦ 1] }})
  · exact hoare_asgn
  · rw [assertImplies_def]
    intro st _
    simp
```
],
  "assertion_sub_example2": [
#display(```
{{ X < 4 }} ↠
{{ (X < 5)[X ↦ X + 1] }}
  X := X + 1
{{ X < 5 }}
```)

형식적으로는 이렇습니다.

```lean
theorem assertion_sub_example2 :
    {{X < 4}}
      X := X + 1
    {{X < 5}} := by
  apply hoare_consequence_pre (P' := {{ (X < 5) [X ↦ X + 1] }})
  · exact hoare_asgn
  · rw [assertImplies_def]
    simp
    lia
```
],
  "hoare_consequence": [
#display(centered: true, ```
{{P'}} c {{Q'}}
     P ↠ P'
    Q' ↠ Q
---------------   (hoare_consequence)
 {{P}} c {{Q}}
```)

```lean
theorem hoare_consequence {P P' Q Q' : Assertion} {c : Com}
    (htriple : {{ P' }} c {{ Q' }}) (hpre : P ↠ P') (hpost : Q' ↠ Q) :
    {{ P }} c {{ Q }} := by
  apply hoare_consequence_pre (P' := P')
  · exact hoare_consequence_post htriple hpost
  · exact hpre
```
],
  // 자동화
  "hoare_consequence_pre'": [
지금까지 호어 삼중쌍으로 해 본 증명 가운데 상당수는 _Logical Foundations_의 _Automation_ 장에서 소개한 자동화 기법을 사용해 간소화할 수 있습니다.

Lean에는 `auto`가 쓰는 힌트 데이터베이스가 없으므로 Rocq처럼 정의를 `Hint Unfold`로 등록해 둘 수는 없습니다. 다만 이 장에서는 `simp`와 특성화 보조정리를 이용해 어느 정도 대체합니다. `simp`는 우리가 넘겨주는 보조정리라면 무엇이든 사용해 재작성한다는 것을 떠올려 봅시다. 이 장에서 그 의미를 거듭 드러내야 했던 정의들, 즉 `ValidHoareTriple`, `AssertImplies`, `Assertion.subst`에는 각각 그 정의를 등식으로 다시 진술하는 특성화 보조정리(`validHoareTriple_def`, `assertImplies_def`, `Assertion.subst_def`)가 딸려 있습니다. 이 보조정리들을 `simp`에 넘겨주면 정의된 개념이 나타나는 곳마다 그 의미로 바꿔 줍니다. 아래에서는 이것을 명시적으로 해 보겠습니다(그리고 곧 이 방법을 우리만의 택틱으로 묶어 보겠습니다).

아래에 다시 적은 `hoare_consequence_pre`의 증명은 자동화를 쓰기에 안성맞춤인 곳으로 보입니다. 하는 일이라고는 특성화 보조정리로 재작성하기, `intro`, `apply`뿐이기 때문입니다. (`exact`도 사용하지만, 이것은 그저 가설을 적용하는 것일 뿐입니다.)

#code-role("recall")[```lean
theorem hoare_consequence_pre {P P' Q : Assertion} {c : Com}
    (hhoare : {{ P' }} c {{ Q }}) (himp : P ↠ P') :
    {{ P }} c {{ Q }} := by
  rw [validHoareTriple_def] at hhoare ⊢
  intro st st' heval hpre
  apply hhoare heval
  rw [assertImplies_def] at himp
  exact himp _ hpre
```]

`AssertImplies`에는 `irreducible` 표시가 붙어 있지 않고 `assertImplies_def`는 정의상 동등성에 의한 증명이므로, `rw [assertImplies_def] at himp`를 건너뛰고 `P ↠ P'`를 함의처럼 곧바로 사용할 수 있습니다.

```lean
theorem hoare_consequence_pre' {P P' Q : Assertion} {c : Com}
    (hhoare : {{ P' }} c {{ Q }}) (himp : P ↠ P') :
    {{ P }} c {{ Q }} := by
  rw [validHoareTriple_def] at hhoare ⊢
  intro st st' heval hpre
  apply hhoare heval
  exact himp _ hpre
```

이제부터는 보통 `assertImplies_def`로 명시적으로 재작성하지 않겠습니다.

`rw`와 `intro` 다음에 남은 단계는 가설을 목표에(그리고 가설끼리 서로) 적용하는 것뿐이므로, 나머지 증명은 `apply_rules`라는 택틱 하나로 압축할 수 있습니다. `apply_rules`는 지역 가설 외에도 `rfl`과 `trivial`을 자동으로 시도하며, `apply_rules [l₁, l₂, …]`라고 쓰면 주어진 보조정리들도 추가로 시도합니다.

```lean
theorem hoare_consequence_pre'' {P P' Q : Assertion} {c : Com}
    (hhoare : {{ P' }} c {{ Q }}) (himp : P ↠ P') :
    {{ P }} c {{ Q }} := by
  rw [validHoareTriple_def] at hhoare ⊢
  intro st st' heval hpre
  apply_rules
```

`hoare_consequence_post`에도 같은 요령이 통합니다.

```lean
theorem hoare_consequence_post' {P Q Q' : Assertion} {c : Com}
    (hhoare : {{ P }} c {{ Q' }}) (himp : Q' ↠ Q) :
    {{ P }} c {{ Q }} := by
  rw [validHoareTriple_def] at hhoare ⊢
  intro st st' heval hpre
  apply_rules
```

앞에서 귀결 규칙을 사용하는 예로 들었던 `hoare_asgn_example1`에서도 `P'` 자리를 메타변수로 남겨 둘 수 있습니다.

```lean
theorem hoare_asgn_example1' :
    {{True}} X := 1 {{X = 1}} := by
  apply hoare_consequence_pre
  · -- 목표는 `{{?P'}} X := 1 {{X = 1}}`입니다
    exact hoare_asgn
    -- `?P'`에 `{{ (X = 1) [X ↦ 1] }}`를 할당하여 `case P'`를 닫습니다
  · intro st _
    -- `↠`는 함의이므로 `intro`를 곧바로 사용할 수 있습니다.
    simp
```
],
  "hoare_asgn_example1''": ```lean
theorem hoare_asgn_example1'' :
    {{True}} X := 1 {{X = 1}} := by
  apply hoare_consequence_pre
  · exact hoare_asgn
  · simp [assertImplies_def]
```,
  "assertion_sub_example2'": [
이쯤 되면, 호어 규칙 자체까지 아는 좀 더 야심 찬 택틱으로 증명 _전체_를 자동화할 수도 있겠다는 것이 눈에 들어올 것입니다. 이 장에서는 호어 규칙이 언제, 어떻게 사용되는지 더 잘 이해하기 위해 그런 택틱을 만들지 않겠습니다. 다음 장인 _Hoare2_에서 호어 삼중쌍의 증명 전체를 자동화하는 방법을 더 깊이 살펴봅니다.

앞에서 귀결 규칙을 사용했던 또 다른 예인 `assertion_sub_example2`는 자동화하려면 조금 더 손이 갑니다. `simp`는 마지막 불릿의 단언 함의를 단순화하기는 하지만 끝내지는 못합니다. 남은 목표가 산술이라서 `lia`가 필요하기 때문입니다.

```lean
theorem assertion_sub_example2' :
    {{X < 4}}
      X := X + 1
    {{X < 5}} := by
  apply hoare_consequence_pre
  · exact hoare_asgn
  · simp [assertImplies_def] -- 산술 목표가 남습니다
    lia
```

그 불릿과 예제 1의 불릿을 모두 처리하는 택틱을 직접 만들어 봅시다. `macro` 선언은 미리 짜 둔 일련의 택틱에 이름을 붙여 줍니다.

```lean
macro "assertion_auto" : tactic =>
  `(tactic| focus
      (simp +decide
          [assertImplies_def, assertIff_def, validHoareTriple_def,
            Assertion.subst_def] at *
        <;> lia))
```

```lean
theorem assertion_sub_example2'' :
    {{X < 4}}
      X := X + 1
    {{X < 5}} := by
  apply hoare_consequence_pre
  · exact hoare_asgn
  · assertion_auto
```

```lean
theorem hoare_asgn_example1''' :
    {{True}} X := 1 {{X = 1}} := by
  apply hoare_consequence_pre
  · exact hoare_asgn
  · assertion_auto
```
],
  "자동화 1": none,
  "연습문제 hoare_asgn_examples_2": body => exercise(stars: 2, name: "hoare_asgn_examples_2", body),
  "assertion_sub_ex1'": ```lean
theorem assertion_sub_ex1' :
    {{ X ≤ 5 }}
      X := 2 * X
    {{ X ≤ 10 }} := by
  sorry

theorem assertion_sub_ex2' :
    {{ 0 ≤ 3 ∧ 3 ≤ 5 }}
      X := 3
    {{ 0 ≤ X ∧ X ≤ 5 }} := by
  sorry
```,
  "assertion_sub_ex₁'": none,
  // 순차 실행 + 대입
  "hoare_asgn_example3": [
다음은 순차 실행과 대입이 모두 들어 있는 프로그램의 예입니다. `hoare_seq`를 `hoare_consequence_pre` 및 `apply`의 메타변수와 함께 사용하는 방식에 주목하세요.

```lean
theorem hoare_asgn_example3 (a : Aexp) (n : Nat) :
    {{a = n}}
      X := a;
      skip
    {{X = n}} := by
  apply hoare_seq
  · -- seq의 오른쪽 부분
    exact hoare_skip
  · -- seq의 왼쪽 부분
    apply hoare_consequence_pre
    · exact hoare_asgn
    · assertion_auto
```
],
  "순차 실행 + 대입 1": [
#display(```
         {{ a = n }}
X := a
         {{ X = n }};    <--- Q에 대한 장식
skip
         {{ X = n }}
```)
],
  "순차 실행 + 대입 2": none,
  "연습문제 hoare_asgn_example4": body => exercise(stars: 2, name: "hoare_asgn_example4", body),
  "순차 실행 + 대입 3": [
#display(```
               {{ True }} ↠
               {{ 1 = 1 }}
X := 1
               {{ X = 1 }} ↠
               {{ X = 1 ∧ 2 = 2 }};
Y := 2
               {{ X = 1 ∧ Y = 2 }}
```)
],
  "hoare_asgn_example4": [
시작을 돕기 위해, `X = 1`을 중간 단언으로 명시적으로 지정해 `hoare_seq`를 적용하는 부분을 미리 넣어 두었습니다.

```lean
theorem hoare_asgn_example4 :
    {{ True }}
      X := 1;
      Y := 2
    {{ X = 1 ∧ Y = 2 }} := by
  apply hoare_seq (Q := {{ X = 1 }})
  · -- seq의 오른쪽 부분
    sorry
  · -- seq의 왼쪽 부분
    sorry
```
],
  "hoare_asgn_example4 2": none,
  "연습문제 swap_exercise": body => exercise(stars: 3, name: "swap_exercise", manual: true, body),
  "순차 실행 + 대입 4": [
#display(```
{{X ≤ Y}} c {{Y ≤ X}}
```)
],
  "순차 실행 + 대입 5": [
- Imp 명령은 `imp { … }` 괄호로 감싸야 한다는 점을 기억하세요.
],
  "순차 실행 + 대입 6": [
- `apply`는 여러분의 친구라는 점을 기억하세요.
],
  "swapProgram": ```lean
def swapProgram : Com := sorry

theorem swap_exercise :
    {{X ≤ Y}}
      swapProgram
    {{Y ≤ X}} := by
  sorry
```,
  "swap_program": none,
  "연습문제 invalid_triple": body => exercise(stars: 4, name: "invalid_triple", level: "advanced", body),
  "순차 실행 + 대입 7": [
다음 삼중쌍이

#display(```
{{ a = n }} X := 3; Y := a {{ Y = n }}
```)

`a`와 `n`을 어떻게 고르느냐에 따라서는 타당한 호어 삼중쌍이 아닐 수 있음을 보이세요.
],
  "순차 실행 + 대입 8": [
기술적 힌트: 아래의 가설 `h`는 `∀ a n, ...`로 시작합니다. 이 가설을 여러분이 만들어 낸 특정한 `a`와 `n`으로 인스턴스화하고 싶을 것입니다. `have`와 `apply`로 그렇게 할 수도 있지만, (_Logical Foundations_의 _Tactics_ 장에서 배웠듯이) Lean에는 더 쉬운 택틱인 `specialize`가 있다는 것을 기억할지도 모르겠습니다. 다음과 같이 적으면

#display(```
specialize h your_a your_n
```)

이 가설이 `your_a`와 `your_n`으로 인스턴스화됩니다.
],
  "invalid_triple": ```lean
theorem invalid_triple : ¬ ∀ (a : Aexp) (n : Nat),
    {{ a = n }}
      X := 3; Y := a
    {{ Y = n }} := by
  intro h
  simp only [validHoareTriple_def] at h
  sorry
```,
  "invalid_triple 2": none,
  // 조건문
  "조건문 1": [
분명히, 어느 분기를 실행한 뒤에도 같은 단언 `Q`가 성립한다면 조건문 전체를 실행한 뒤에도 그 단언이 성립합니다. 그래서 다음과 같이 적고 싶어질 수도 있습니다.

#display(centered: true, ```
        {{P}} c₁ {{Q}}
        {{P}} c₂ {{Q}}
--------------------------------
{{P}} if b then c₁ else c₂ {{Q}}
```)
],
  "조건문 2": [
#display(```
{{ True }}
  if X = 0
    then Y := 2
    else Y := X + 1
  end
{{ X ≤ Y }}
```)
],
  "bassertion": [
#display(centered: true, ```
        {{P ∧   b}} c₁ {{Q}}
        {{P ∧ ¬ b}} c₂ {{Q}}
------------------------------------  (hoare_if)
{{P}} if b then c₁ else c₂ end {{Q}}
```)

이 규칙을 형식적으로 해석하려면 약간의 작업이 필요합니다. 엄밀히 말하면, 우리가 적은 단언 `P ∧ b`는 단언과 불리언 식의 논리곱입니다. 즉, 타입 검사를 통과하지 못합니다. 이를 바로잡으려면 임의의 `Bexp` `b`를 단언으로 형식적으로 "끌어올리는" 방법이 필요합니다. `{{ }}` 괄호 안에서 불리언 식 `b`는 "(주어진 상태에서) 불리언 식 `b`가 `true`로 평가된다"라는 단언, 즉 `fun st => b.eval st = true`를 나타냅니다.
],
  "hoare_if": ```lean
theorem hoare_if {P Q : Assertion} {b : Bexp} {c₁ c₂ : Com}
    (htrue : {{ P ∧ b }} c₁ {{ Q }})
    (hfalse : {{ P ∧ ¬ b }} c₂ {{ Q }}) :
    {{ P }} if (b) { c₁ } else { c₂ } {{ Q }} := by
  rw [validHoareTriple_def] at htrue hfalse ⊢
  intro st st' heval hpre
  inversion heval with
  | ifTrue hb hc =>
    exact htrue hc ⟨hpre, hb⟩
  | ifFalse hb hc =>
    rw [← Bool.not_eq_true] at hb
    exact hfalse hc ⟨hpre, hb⟩
```,
  // 예제
  "if_example": [
```lean
theorem if_example :
    {{True}}
      if (X = 0) {
        Y := 2
      } else {
        Y := X + 1
      }
    {{X ≤ Y}} := by
  apply hoare_if
  · -- Then
    apply hoare_consequence_pre
    · exact hoare_asgn
    · assertion_auto
  · -- Else
    apply hoare_consequence_pre
    · exact hoare_asgn
    · assertion_auto
```

조금 더 줄일 수도 있습니다. Lean이 어떤 타입의 항을 기대하는 곳이라면 어디서든 그 자리에 `(by <tactics>)`라고 쓸 수 있다는 것을 떠올려 봅시다. 그러면 그 택틱들이 곧바로 실행되고, 택틱들이 만들어 낸 증명이 그 항으로 끼워 넣어집니다. 여기서는 `hoare_consequence_pre`를 `apply`한 뒤 그 목표를 나중에 별도의 불릿에서 해결하는 대신, 이 방법을 사용해 `hoare_consequence_pre`의 두 번째 인자인 함의 `P ↠ P'`를 호출하는 자리에서 곧바로 넘겨줍니다.

```lean
theorem if_example' :
    {{True}}
      if (X = 0) {
        Y := 2
      } else {
        Y := X + 1
      }
    {{X ≤ Y}} := by
  apply hoare_if <;>
    apply hoare_consequence_pre hoare_asgn (by assertion_auto)
```

#exercise(stars: 2, name: "if_minus_plus")[
`hoare_if`를 사용해 아래 정리를 증명하세요. `ValidHoareTriple`은 펼치지 마세요(즉, `validHoareTriple_def`를 사용하지 마세요). 앞에서 정의한 `assertion_auto` 택틱이 유용할 수 있습니다.

```lean
theorem if_minus_plus :
    {{True}}
      if (X ≤ Y) {
        Z := Y - X
      } else {
        Y := X + Z
      }
    {{Y = X + Z}} := by
  sorry
```
]
],
  // 연습문제: 한쪽 조건문
  "com": [
이어지는 연습문제들에 도전하기 전에 이 연습문제를 먼저 끝내기를 권합니다. 내용에 대한 이해를 다지는 데 도움이 될 것입니다.

첫 단계는 명령의 구문을 확장하고 늘 쓰던 표기법을 도입하는 것입니다. (전역 네임스페이스를 어지럽히지 않도록 별도의 네임스페이스 안에서 이 작업을 미리 해 두었습니다. 아래의 `scoped` 표기법은 `namespace If1` 안에서만 유효합니다.)

```lean
namespace If1

inductive Com : Type where
  | skip : Com
  | asgn : Ident → Aexp → Com
  | seq : Com → Com → Com
  | cond : Bexp → Com → Com → Com
  | whileDo : Bexp → Com → Com
  | if1 : Bexp → Com → Com
```

새 `if1` 명령을 파싱할 수 있도록 `imp { }` 표기법도 확장해야 합니다.

#details(summary: [표기법 구현: 명령, 매크로 규칙])[
```lean
/-- One-sided conditional -/
scoped syntax "if1 " "(" imp_bexp ")" ppHardSpace "{" imp_com "}" :
  imp_com

namespace Com

open Lean Imp.Elab

scoped macro_rules
  | `(imp { $s }) => do
    let stx ← match s with
      | `(imp_com| skip) => ``(Com.skip)
      | `(imp_com| $x:ident) => ``(($x : Com))
      | `(imp_com| $c₁ ; $c₂) =>
        ``(Com.seq (imp {$c₁}) (imp {$c₂}))
      | `(imp_com| $x:ident := $a) =>
        ``(Com.asgn $x (aexp {$a}))
      | `(imp_com| if ($b) {$c₁} else {$c₂}) =>
        ``(Com.cond (bexp {$b}) (imp {$c₁}) (imp {$c₂}))
      | `(imp_com| while ($b) {$c}) =>
        ``(Com.whileDo (bexp {$b}) (imp {$c}))
      | `(imp_com| if1 ($b) {$c}) =>
        ``(Com.if1 (bexp {$b}) (imp {$c}))
      | `(imp_com| ~$c) => `(($c : Com))
      | _ => Macro.throwUnsupported
    return withSourceInfoOf s stx

end Com

open scoped Com
```

역정교화기도 같은 방식으로 다시 인스턴스화합니다. Imp 출력기는 명령 생성자들이 속한 네임스페이스를 매개변수로 받으므로, 확장된 출력기는 그 출력기를 `If1.Com`에 대해 인스턴스화한 것에 `if1`을 위한 경우 하나를 더한 것입니다.

```lean
namespace Delab

open Lean PrettyPrinter Imp.Delab

@[app_unexpander Com.if1]
private def Com.unexpandIf1 : Unexpander
  | `($_ $b $c) => `(imp { if1 ($(getBexp b)) { $(getImp c) } })
  | _ => throw ()

attribute [app_unexpander Com.skip] unexpandComSkip
attribute [app_unexpander Com.asgn] unexpandComAsgn
attribute [app_unexpander Com.seq] unexpandComSeq
attribute [app_unexpander Com.cond] unexpandComCond
attribute [app_unexpander Com.whileDo] unexpandComWhileDo

end Delab
```
]

#exercise(stars: 2, name: "if1_ceval")[
아래의 관계 `Com.EvalR`에 `if1`을 위한 새 평가 규칙 두 개를 추가하세요. `if`에 대한 규칙을 길잡이로 삼으세요.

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
      EvalR (imp {if (b) {c₁} else {c₂} }) st st'
  | ifFalse {st st' : State} {b : Bexp} {c₁ c₂ : Com}
      (hb : b.eval st = false) (hc : EvalR c₂ st st') :
      EvalR (imp {if (b) {c₁} else {c₂} }) st st'
  | whileFalse {b : Bexp} {st : State} {c : Com}
      (hb : b.eval st = false) :
      EvalR (imp {while (b) {c} }) st st
  | whileTrue {st st' st'' : State} {b : Bexp} {c : Com}
      (hb : b.eval st = true) (hc : EvalR c st st')
      (hloop : Com.EvalR (imp {while (b) {c} }) st' st'') :
      EvalR (imp {while (b) {c} }) st st''
--  여기를 채우세요

instance : HasEval Com State State where
  Eval := Com.EvalR

@[simp]
theorem Com.evalR_eq {c : Com} {st st' : State} :
    EvalR c st st' ↔ st =[ c ]=> st' := by rfl

attribute [app_delab Com.EvalR] HasEval.Delab.delabEvalR
```

규칙을 올바르게 정의했다면, 다음 단위 테스트들은 새로 만든 규칙을 적용하는 것만으로(불리언 부수 조건에는 `rfl`을 더해) 증명할 수 있어야 합니다.

```lean
theorem if1true_test :
    ∅ =[ if1 (X = 0) { X := 1 } ]=> {X ↦ 1} := by
  sorry

theorem if1false_test :
    {X ↦ 2} =[ if1 (X = 0) { X := 1 } ]=> {X ↦ 2} := by
  sorry
```
]

이제 갱신된 `Com` 타입을 사용하도록 호어 삼중쌍의 정의를 다시 적어야 합니다. `{{ P }} c {{ Q }}` 표기법 자체는 범용이라서 새 `HasTriple` 인스턴스 하나만 있으면 됩니다.

```lean
def ValidHoareTriple
    (P : Assertion) (c : Com) (Q : Assertion) : Prop :=
  ∀ {st st' : State},
    (st =[ c ]=> st') →
    P st →
    Q st'

instance : HasTriple Com where
  Triple := ValidHoareTriple

theorem validHoareTriple_def {P : Assertion} {c : Com}
    {Q : Assertion} :
    {{ P }} c {{ Q }} ↔ ∀ {st st' : State},
      (st =[ c ]=> st') →
      P st →
      Q st' := by rfl

attribute [irreducible] ValidHoareTriple
```
],
  "연습문제 hoare_if1": body => exercise(stars: 2, name: "hoare_if1", manual: true, body),
  "연습문제: 한쪽 조건문 1": [
힌트: Lean이 규칙의 일부를 단언으로 파싱하게 하는 데 어려움을 겪는다면, 그 부분을 `{{ … }}` 괄호로 감싸 보세요(`↠`의 인자일 때는 소괄호로도 감싸세요). 예를 들어 `P ∧ ¬ b`를 단언으로 읽히게 하려면 `({{ P ∧ ¬ b }})`라고 적습니다.

```lean
--  여기를 채우세요
```
],
  "연습문제: 한쪽 조건문 2": [
#display(```
{{ X + Y = Z }}
if1 (Y ≠ 0) {
  X := X + Y
}
{{ X = Z }}
```)
],
  "manual_grade_for_hoare_if₁": none,
  "hoare_consequence_pre 2": ```lean
theorem hoare_consequence_pre {P P' Q : Assertion} {c : Com}
    (hhoare : {{ P' }} c {{ Q }}) (himp : P ↠ P') :
    {{ P }} c {{ Q }} := by
  rw [validHoareTriple_def] at hhoare ⊢
  intro st st' heval hpre
  exact hhoare heval (himp st hpre)

theorem hoare_asgn {Q : Assertion} {x : Ident} {a : Aexp} :
    {{Q [x ↦ a]}} x := a {{ Q }} := by
  rw [validHoareTriple_def]
  intro st st' heval hQ
  rw [Assertion.subst_apply] at hQ
  inversion heval with
  | asgn n h =>
    subst h
    exact hQ
```,
  "연습문제 hoare_if1_good": body => exercise(stars: 2, name: "hoare_if1_good", body),
  "hoare_if1_good": [
힌트: 최상위 `Com`의 명령과 이 네임스페이스의 명령을 단일화하지 못했다는 메시지가 보인다면, 아마도 이 연습문제보다 앞에 나온 정의나 정리(예를 들어 `hoare_skip`)를 `if1`이 추가된 새 버전의 Imp에 대해 다시 증명하지 않은 채 사용하고 있다는 뜻일 것입니다.

```lean
theorem hoare_if1_good :
    {{ X + Y = Z }}
      if1 (Y ≠ 0) {
        X := X + Y
      }
    {{ X = Z }} := by
  sorry
```
],
  "hoare_if1_good 2": ```lean
end If1
```,
  // While 루프
  "While 루프 1": [
즉, 단언 `P`가 `c`의 명령 불변식이라는 것은 다음이

#display(```
{{P}} c {{P}}
```)

성립한다는 뜻입니다. 명령 불변식은 `c`를 실행하는 도중에는 일시적으로 거짓이 될 수 있지만, `c`가 끝날 때까지는 다시 참으로 회복되어야 한다는 점에 유의하세요.
],
  "While 루프 2": [
#display(centered: true, ```
       {{P}} c {{P}}
---------------------------
{{P}} while b do c end {{P}}
```)
],
  "While 루프 3": [
#display(centered: true, ```
          {{P}} c {{P}}
---------------------------------
{{P}} while b do c end {{P ∧ ¬b}}
```)
],
  "While 루프 4": [
#display(centered: true, ```
        {{P ∧ b}} c {{P}}
--------------------------------- (hoare_while)
{{P}} while b do c end {{P ∧ ¬b}}
```)
],
  "hoare_while": [
```lean
theorem hoare_while {P : Assertion} {b : Bexp} {c : Com}
    (hhoare : {{P ∧ b}} c {{ P }}) :
    {{ P }} while (b) { c } {{P ∧ ¬ b}} := by
  rw [validHoareTriple_def] at hhoare ⊢
  intro st st' heval hpre
  /- `heval`에 대한 귀납법으로 진행합니다. "계속 루프를
  도는" 경우에 그 가설들이 `c`만이 아니라 루프 전체에 대해
  이야기하기 때문입니다. 먼저 명령을 임의의 명령으로 일반화하면서,
  그 명령이 원래 루프임을 기억해 두는 등식을 함께 둡니다.
  `while`이 아닌 명령의 경우는 그 등식이 모순되므로
  치워 버립니다. -/
  generalize heq : (imp { while (b) { c } }) = cmd at heval
  induction heval with
  | whileFalse hb =>
    injection heq with hbeq hceq
    subst hbeq hceq
    exact ⟨hpre, by simp [hb]⟩
  | whileTrue hb hc hloop ih₁ ih₂ =>
    injection heq with hbeq hceq
    subst hbeq hceq
    apply ih₂ (hhoare hc ⟨hpre, hb⟩) (by rfl)
  | skip | asgn | seq | ifTrue | ifFalse =>
    contradiction
```

`P`를 `while b do c end`의 _루프 불변식_이라고 부르는 것은 다음이

#display(```
{{P ∧ b}} c {{P}}
```)

타당한 호어 삼중쌍일 때입니다.
],
  "while_example": [
예를 들어 `X = 0`은 다음 프로그램의 루프 불변식입니다.

#display(```
while X = 2 do X := 1 end
```)

이 프로그램은 결코 루프에 진입하지 않기 때문입니다.

#quiz[
다음 단언은

#display(```
Y = 0
```)

아래 프로그램의 루프 불변식입니까?

#display(```
while X < 100 do X := X + 1 end
```)

(A) 예

(B) 아니요

#solution[
예.
]
]

#quiz[
다음 단언은

#display(```
X = 0
```)

아래 프로그램의 루프 불변식입니까?

#display(```
while X < 100 do X := X + 1 end
```)

(A) 예

(B) 아니요

#solution[
아니요.
]
]

#quiz[
다음 단언은

#display(```
X < Y
```)

아래 프로그램의 루프 불변식입니까?

#display(```
while true do X := X + 1; Y := Y + 1 end
```)

(A) 예

(B) 아니요

#solution[
예.
]
]

#quiz[
다음 단언은

#display(```
X = Y + Z
```)

아래 프로그램의 루프 불변식입니까?

#display(```
while Y > 10 do Y := Y - 1; Z := Z + 1 end
```)

(A) 예

(B) 아니요

#solution[
예.
]
]

다음 프로그램은

#display(```
while Y > 10 do Y := Y - 1; Z := Z + 1 end
```)

흥미로운 루프 불변식을 가집니다.

#display(```
X = Y + Z
```)

이 불변식은 루프 조건과 모순되지 않지만, 다음 명령의 명령 불변식도 아니라는 점에 유의하세요.

#display(```
Y := Y - 1; Z := Z + 1
```)

X = 5, Y = 0, Z = 5일 때 이 명령을 실행하면 Y + Z가 6이 되기 때문입니다. 루프 조건 `Y > 10`이 이런 일이 일어나지 않도록 보장합니다. 다음 장에서 이런 루프 불변식을 많이 보게 될 것입니다.

```lean
theorem while_example :
    {{X ≤ 3}}
      while (X ≤ 2) {
        X := X + 1
      }
    {{X = 3}} := by
  apply hoare_consequence_post
  · apply hoare_while
    apply hoare_consequence_pre
    · exact hoare_asgn
    · assertion_auto
  · assertion_auto
```

#quiz[
다음 단언은

#display(```
X > 0
```)

아래 프로그램의 루프 불변식입니까?

#display(```
while X = 0 do X := X - 1 end
```)

(A) 예

(B) 아니요

#solution[
우리가 이 용어를 정의한 방식대로라면 답은 "예"여야 합니다! 루프 불변식은 _루프 조건이 참이라는 사실과 함께_ `P`를 함의하는 `P`로 정의되기 때문입니다.
]
]

#quiz[
다음 단언은

#display(```
X < 100
```)

아래 프로그램의 루프 불변식입니까?

#display(```
while X < 100 do X := X + 1 end
```)

(A) 예

(B) 아니요

#solution[
아니요.
]
]

#quiz[
다음 단언은

#display(```
X > 10
```)

아래 프로그램의 루프 불변식입니까?

#display(```
while X > 10 do X := X + 1 end
```)

(A) 예

(B) 아니요

#solution[
예.
]
]
],
  "always_loop_hoare": [
```lean
theorem always_loop_hoare (Q : Assertion) :
    {{True}} while (true) { skip } {{ Q }} := by
  apply hoare_consequence_post
  · apply hoare_while
    apply hoare_post_true
    intro st
    exact True.intro
  · intro st ⟨_, hguard⟩
    simp at hguard
```

물론 `ValidHoareTriple`의 정의가 명령이 _종료할 때만_ 사후 조건이 성립해야 한다고 단언한다는 것을 떠올려 보면 이 결과는 놀랍지 않습니다. 명령이 종료하지 않는다면 사후 조건에 대해 원하는 것은 무엇이든 증명할 수 있습니다.

명령이 종료한다는 것을 증명하지 않은 채 명령이 _종료한다면_ 어떤 일이 일어나는지를 명세하는 호어 규칙들은 _부분_ 정확성의 논리를 기술한다고 말합니다. 명령이 반드시 종료해야 한다는 것까지 명세하는 _완전_ 정확성에 대한 호어 규칙을 제시하는 것도 가능합니다. 완전 정확성은 이 교재의 범위를 벗어납니다.
],
  // 연습문제: REPEAT
  "com 2": none,
  "연습문제 hoare_repeat": body => exercise(stars: 4, name: "hoare_repeat", level: "advanced", optional: true, manual: true, body),
  "Com": [
이 연습문제에서는 우리의 명령 언어에 새 명령 `repeat { c } until (b)`를 추가합니다. 여러분은 `repeat`의 평가 규칙을 작성하고, 이 명령이 들어간 프로그램을 위한 새 호어 규칙을 언어에 추가하게 됩니다.

```lean
namespace RepeatExercise

inductive Com : Type where
  | skip : Com
  | asgn : Ident → Aexp → Com
  | seq : Com → Com → Com
  | cond : Bexp → Com → Com → Com
  | whileDo : Bexp → Com → Com
  | repeatUntil : Com → Bexp → Com
```

`repeat`는 `while`처럼 동작하지만, 루프 조건을 본문을 실행할 때마다 그 _뒤에_ 검사하고 루프 조건이 _거짓_인 동안 루프를 반복한다는 점이 다릅니다. 이 때문에 본문은 언제나 적어도 한 번은 실행됩니다.

새 `repeat` 명령을 파싱할 수 있도록 `imp { }` 표기법도 확장해야 합니다.

#details(summary: [표기법 구현: 명령, 매크로 규칙])[
```lean
/-- Repeat loop -/
scoped syntax "repeat" ppHardSpace "{" ppLine imp_com
  ppDedent(ppLine "}") " until " "(" imp_bexp ")" : imp_com

open Lean in
scoped macro_rules
  | `(imp { $x:ident }) =>
    if x.getId == `skip then `(Com.skip)
    else pure x
  | `(imp { $c1; $c2 }) =>
    `(Com.seq (imp {$c1}) (imp {$c2}))
  | `(imp { $x:ident := $a }) =>
    `(Com.asgn $x (aexp {$a}))
  | `(imp { if ($b) {$c1} else {$c2} }) =>
    `(Com.cond (bexp {$b}) (imp {$c1}) (imp {$c2}))
  | `(imp { while ($b) {$c} }) =>
    `(Com.whileDo (bexp {$b}) (imp {$c}))
  | `(imp { repeat {$c} until ($b) }) =>
    `(Com.repeatUntil (imp {$c}) (bexp {$b}))
  | `(imp { ~$c }) =>
    pure c

namespace Delab

open Lean PrettyPrinter Imp.Delab

@[app_unexpander Com.repeatUntil]
private def Com.unexpandRepeatUntil : Unexpander
  | `($_ $c $b) =>
      `(imp { repeat { $(getImp c) } until ($(getBexp b)) })
  | _ => throw ()

attribute [app_unexpander Com.skip] unexpandComSkip
attribute [app_unexpander Com.asgn] unexpandComAsgn
attribute [app_unexpander Com.seq] unexpandComSeq
attribute [app_unexpander Com.cond] unexpandComCond
attribute [app_unexpander Com.whileDo] unexpandComWhileDo

end Delab
```
]
],
  "ceval": ```lean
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
      EvalR (imp {if (b) {c₁} else {c₂} }) st st'
  | ifFalse {st st' : State} {b : Bexp} {c₁ c₂ : Com}
      (hb : b.eval st = false) (hc : EvalR c₂ st st') :
      EvalR (imp {if (b) {c₁} else {c₂} }) st st'
  | whileFalse {b : Bexp} {st : State} {c : Com}
      (hb : b.eval st = false) :
      EvalR (imp {while (b) {c} }) st st
  | whileTrue {st st' st'' : State} {b : Bexp} {c : Com}
      (hb : b.eval st = true) (hc : EvalR c st st')
      (hloop : Com.EvalR (imp {while (b) {c} }) st' st'') :
      EvalR (imp {while (b) {c} }) st st''
--  여기를 채우세요

instance : HasEval Com State State where
  Eval := Com.EvalR

@[simp]
theorem Com.evalR_eq {c : Com} {st st' : State} :
    EvalR c st st' ↔ st =[ c ]=> st' := by rfl

attribute [app_delab Com.EvalR] HasEval.Delab.delabEvalR
```,
  "ValidHoareTriple": ```lean
def ValidHoareTriple
    (P : Assertion) (c : Com) (Q : Assertion) : Prop :=
  ∀ {st st' : State},
    (st =[ c ]=> st') →
    P st →
    Q st'

instance : HasTriple Com where
  Triple := ValidHoareTriple

theorem validHoareTriple_def {P : Assertion} {c : Com}
    {Q : Assertion} :
    {{ P }} c {{ Q }} ↔ ∀ {st st' : State},
      (st =[ c ]=> st') →
      P st →
      Q st' := by rfl

attribute [irreducible] ValidHoareTriple
```,
  "ex1_repeat": ```lean
def ex1Repeat : Com :=
  imp {
    repeat {
      X := 1;
      Y := Y + 1
    } until (X = 1)
  }

theorem ex1Repeat_works :
    ∅ =[ ex1Repeat ]=> {Y ↦ 1, X ↦ 1} := by
  sorry
```,
  "연습문제: REPEAT 1": ```lean
--  여기를 채우세요
```,
  "연습문제: REPEAT 2": [
#display(```
{{ X > 0 }}
repeat {
  Y := X;
  X := X - 1
} until (X = 0)
{{ X = 0 ∧ Y > 0 }}
```)

```lean
--  여기를 채우세요
```

```lean
--  여기를 채우세요
```

```lean
--  여기를 채우세요
```

```lean
--  여기를 채우세요
end RepeatExercise
```
],
  "manual_grade_for_hoare_repeat": none,
  // 요약
  "요약 1": [
지금까지 Imp 프로그램에 대해 추론하는 도구로 호어 논리를 소개했습니다.

호어 논리의 규칙은 다음과 같습니다.

#display(centered: true, ```
     --------------------------          (hoare_asgn)
     {{Q [X ↦ a]}} X := a {{Q}}

        --------------------             (hoare_skip)
        {{ P }} skip {{ P }}

         {{ P }} c₁ {{ Q }}
         {{ Q }} c₂ {{ R }}
        ----------------------            (hoare_seq)
        {{ P }} c₁; c₂ {{ R }}

        {{P ∧   b}} c₁ {{Q}}
        {{P ∧ ¬ b}} c₂ {{Q}}
------------------------------------       (hoare_if)
{{P}} if b then c₁ else c₂ end {{Q}}

         {{P ∧ b}} c {{P}}
 -----------------------------------    (hoare_while)
 {{P}} while b do c end {{P ∧ ¬ b}}

          {{P'}} c {{Q'}}
             P ↠ P'
             Q' ↠ Q
   -----------------------------  (hoare_consequence)
          {{P}} c {{Q}}
```)
],
  "요약 2": [
결정적으로, 그렇게 할 때 (`validHoareTriple_def`를 통해) 호어 삼중쌍의 정의를 펼치는 일은 다시는 없을 것입니다. 즉, 호어 논리의 규칙들을 프로그램에 대해 추론하기 위한 닫힌 세계로 받아들일 것입니다.
],
  // Havoc
  "Com.unexpandHavoc": [
이 연습문제에서는 `havoc` 명령에 대한 증명 규칙을 유도합니다. 이 명령은 #xlink(<lf-Imp>)[Imp] 장에 나온 비결정적 `any` 식과 비슷합니다.

먼저 이 작업을 별도의 네임스페이스 안에 넣고, #link(<plf-Equiv>)[Equiv] 장에서 본 Himp 명령의 구문과 큰 걸음 의미론을 다시 떠올려 봅시다.

```lean
namespace HimpHoare

inductive Com : Type where
  | skip : Com
  | asgn : Ident → Aexp → Com
  | seq : Com → Com → Com
  | cond : Bexp → Com → Com → Com
  | whileDo : Bexp → Com → Com
  | havoc : Ident → Com
```

또한 새 `havoc` 명령을 파싱하고 다시 출력할 수 있도록 `imp { }` 표기법을 확장해야 합니다.

#details(summary: [표기법 구현: 명령, 매크로 규칙])[
```lean
/-- Havoc: set a variable to a nondeterministically chosen number
(`havoc x;`).  As with `skip`, the word `havoc` is not reserved: the
production accepts any identifier and the macro below rejects
everything except `havoc`. -/
scoped syntax ident ident : imp_com

open Lean in
scoped macro_rules
  | `(imp { $x:ident }) =>
    if x.getId == `skip then `(Com.skip)
    else pure x
  | `(imp { $c1; $c2 }) =>
    `(Com.seq (imp {$c1}) (imp {$c2}))
  | `(imp { $x:ident := $a }) =>
    `(Com.asgn $x (aexp {$a}))
  | `(imp { if ($b) {$c1} else {$c2} }) =>
    `(Com.cond (bexp {$b}) (imp {$c1}) (imp {$c2}))
  | `(imp { while ($b) {$c} }) =>
    `(Com.whileDo (bexp {$b}) (imp {$c}))
  | `(imp { $h:ident $x:ident }) =>
    if h.getId == `havoc then `(Com.havoc $x)
    else Macro.throwErrorAt h s!"expected 'havoc', got '{h.getId}'"
  | `(imp { ~$c }) =>
    pure c

namespace Delab

open Lean PrettyPrinter Imp.Delab

@[app_unexpander Com.havoc]
private def Com.unexpandHavoc : Unexpander
  | `($_ $x:ident) => `(imp { $(mkIdent `havoc):ident $x:ident })
  | _ => throw ()

attribute [app_unexpander Com.skip] unexpandComSkip
attribute [app_unexpander Com.asgn] unexpandComAsgn
attribute [app_unexpander Com.seq] unexpandComSeq
attribute [app_unexpander Com.cond] unexpandComCond
attribute [app_unexpander Com.whileDo] unexpandComWhileDo

end Delab
```
]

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
      EvalR (imp {if (b) {c₁} else {c₂} }) st st'
  | ifFalse {st st' : State} {b : Bexp} {c₁ c₂ : Com}
      (hb : b.eval st = false) (hc : EvalR c₂ st st') :
      EvalR (imp {if (b) {c₁} else {c₂} }) st st'
  | whileFalse {b : Bexp} {st : State} {c : Com}
      (hb : b.eval st = false) :
      EvalR (imp {while (b) {c} }) st st
  | whileTrue {st st' st'' : State} {b : Bexp} {c : Com}
      (hb : b.eval st = true) (hc : EvalR c st st')
      (hloop : Com.EvalR (imp {while (b) {c} }) st' st'') :
      EvalR (imp {while (b) {c} }) st st''
  | havoc {st : State} {x : Ident} {n : Nat} :
      EvalR (imp {havoc x}) st (x →ₜ n ; st)

instance : HasEval Com State State where
  Eval := Com.EvalR

@[simp]
theorem Com.evalR_eq {c : Com} {st st' : State} :
    EvalR c st st' ↔ st =[ c ]=> st' := by rfl

attribute [app_delab Com.EvalR] HasEval.Delab.delabEvalR
```

호어 삼중쌍의 정의는 이전과 똑같습니다.

```lean
def ValidHoareTriple
    (P : Assertion) (c : Com) (Q : Assertion) : Prop :=
  ∀ {st st' : State},
    (st =[ c ]=> st') →
    P st →
    Q st'

instance : HasTriple Com where
  Triple := ValidHoareTriple

theorem validHoareTriple_def {P : Assertion} {c : Com}
    {Q : Assertion} :
    {{ P }} c {{ Q }} ↔ ∀ {st st' : State},
      (st =[ c ]=> st') →
      P st →
      Q st' := by rfl

attribute [irreducible] ValidHoareTriple
```
],
  "hoare_consequence_pre 3": ```lean
theorem hoare_consequence_pre {P P' Q : Assertion} {c : Com}
    (hhoare : {{ P' }} c {{ Q }}) (himp : P ↠ P') :
    {{ P }} c {{ Q }} := by
  rw [validHoareTriple_def] at hhoare ⊢
  intro st st' heval hpre
  apply_rules
```,
  "연습문제 hoare_havoc": body => exercise(stars: 3, name: "hoare_havoc", level: "advanced", body),
  "havoc_pre": ```lean
def havoc_pre (x : Ident) (Q : Assertion) (st : State) : Prop :=
  sorry

theorem hoare_havoc {Q : Assertion} {x : Ident} :
    {{ fun st => havoc_pre x Q st }} havoc x {{ Q }} := by
  sorry
```,
  "hoare_havoc": none,
  "연습문제 havoc_post": body => exercise(stars: 3, name: "havoc_post", level: "advanced", body),
  "havoc_post": [
힌트: 지금까지 만든 `assertion_auto` 택틱은 여기서 도움이 되지 않습니다. 손으로 진행해야 합니다.

```lean
theorem havoc_post {P : Assertion} {x : Ident} :
    {{ P }}
    havoc x
    {{ fun st => ∃ (n : Nat), ({{ P [x ↦ ~(.num n)] }}) st }} := by
  apply hoare_consequence_pre
  · exact hoare_havoc
  · sorry
```
],
  "havoc_post 2": ```lean
end HimpHoare
```,
  // Assert와 Assume
  "Assert와 Assume 1": none,
  "연습문제 assert_vs_assume": body => exercise(stars: 4, name: "assert_vs_assume", body),
  "Assert와 Assume 2": [
이 연습문제에서는 Imp를 두 명령 `assert`와 `assume`으로 확장합니다. 두 명령 모두 프로그램의 이 지점에 도달할 때마다 특정 단언이 성립해야 한다는 것을 나타내는 방법입니다. 하지만 둘은 다음과 같이 다릅니다.
],
  "Com.unexpandAssert": [
```lean
namespace HoareAssertAssume

inductive Com : Type where
  | skip : Com
  | asgn : Ident → Aexp → Com
  | seq : Com → Com → Com
  | cond : Bexp → Com → Com → Com
  | whileDo : Bexp → Com → Com
  | assert : Bexp → Com
  | assume : Bexp → Com
```

또한 새 `assert` 명령과 `assume` 명령을 파싱할 수 있도록 `imp { }` 표기법을 확장해야 합니다.

#details(summary: [표기법 구현: 명령, 매크로 규칙])[
```lean
/-- Assert / assume (`assert (b);`, `assume (b);`).  As with `skip`,
the words `assert` and `assume` are not reserved: the production
accepts any identifier and the macro below rejects everything else. -/
scoped syntax ident " (" imp_bexp ")" : imp_com

open Lean in
scoped macro_rules
  | `(imp { $x:ident }) =>
    if x.getId == `skip then `(Com.skip)
    else pure x
  | `(imp { $h:ident ($b) }) =>
    if h.getId == `assert then `(Com.assert (bexp {$b}))
    else if h.getId == `assume then `(Com.assume (bexp {$b}))
    else
      Macro.throwErrorAt h
        s!"expected 'assert' or 'assume', got '{h.getId}'"
  | `(imp { $c1; $c2 }) =>
    `(Com.seq (imp {$c1}) (imp {$c2}))
  | `(imp { $x:ident := $a }) =>
    `(Com.asgn $x (aexp {$a}))
  | `(imp { if ($b) {$c1} else {$c2} }) =>
    `(Com.cond (bexp {$b}) (imp {$c1}) (imp {$c2}))
  | `(imp { while ($b) {$c} }) =>
    `(Com.whileDo (bexp {$b}) (imp {$c}))
  | `(imp { ~$c }) =>
    pure c

namespace Delab

open Lean PrettyPrinter Imp.Delab

@[app_unexpander Com.assert]
private def Com.unexpandAssert : Unexpander
  | `($_ $b) => `(imp { $(mkIdent `assert):ident ($(getBexp b)) })
  | _ => throw ()

@[app_unexpander Com.assume]
private def Com.unexpandAssume : Unexpander
  | `($_ $b) => `(imp { $(mkIdent `assume):ident ($(getBexp b)) })
  | _ => throw ()

attribute [app_unexpander Com.skip] unexpandComSkip
attribute [app_unexpander Com.asgn] unexpandComAsgn
attribute [app_unexpander Com.seq] unexpandComSeq
attribute [app_unexpander Com.cond] unexpandComCond
attribute [app_unexpander Com.whileDo] unexpandComWhileDo

end Delab
```
]
],
  "result": [
```lean
inductive Result : Type where
  | normal (st : State) : Result
  | error : Result
```

이제 새 언어에 대한 평가 관계를 제시할 준비가 되었습니다.

```lean
inductive Com.EvalR : Com → State → Result → Prop where
  /- 이전 규칙들, 일부는 수정됨 -/
  | skip {st : State} :
      EvalR (imp {skip}) st (.normal st)
  | asgn {st : State} {a : Aexp} {n : Nat} {x : Ident}
      (h : a.eval st = n) :
      EvalR (imp {x := a}) st (.normal (x →ₜ n ; st))
  | seqNormal {c₁ c₂ : Com} {st st' : State} {r : Result}
      (h₁ : EvalR c₁ st (.normal st')) (h₂ : EvalR c₂ st' r) :
      EvalR (imp {c₁; c₂}) st r
  | seqError {c₁ c₂ : Com} {st : State} (h : EvalR c₁ st .error) :
      EvalR (imp {c₁; c₂}) st .error
  | ifTrue {st : State} {r : Result} {b : Bexp} {c₁ c₂ : Com}
      (hb : b.eval st = true) (hc : EvalR c₁ st r) :
      EvalR (imp {if (b) {c₁} else {c₂} }) st r
  | ifFalse {st : State} {r : Result} {b : Bexp} {c₁ c₂ : Com}
      (hb : b.eval st = false) (hc : EvalR c₂ st r) :
      EvalR (imp {if (b) {c₁} else {c₂} }) st r
  | whileFalse {b : Bexp} {st : State} {c : Com}
      (hb : b.eval st = false) :
      EvalR (imp {while (b) {c} }) st (.normal st)
  | whileTrueNormal {st st' : State} {r : Result} {b : Bexp} {c : Com}
      (hb : b.eval st = true) (hc : EvalR c st (.normal st'))
      (hloop : EvalR (imp {while (b) {c} }) st' r) :
      EvalR (imp {while (b) {c} }) st r
  | whileTrueError {st : State} {b : Bexp} {c : Com}
      (hb : b.eval st = true) (hc : EvalR c st .error) :
      EvalR (imp {while (b) {c} }) st .error
  /- Assert와 Assume에 대한 규칙 -/
  | assertTrue {st : State} {b : Bexp} (hb : b.eval st = true) :
      EvalR (imp {assert (b)}) st (.normal st)
  | assertFalse {st : State} {b : Bexp} (hb : b.eval st = false) :
      EvalR (imp {assert (b)}) st .error
  | assume {st : State} {b : Bexp} (hb : b.eval st = true) :
      EvalR (imp {assume (b)}) st (.normal st)

instance : HasEval Com State Result where
  Eval := Com.EvalR

@[simp]
theorem Com.evalR_eq {c : Com} {st : State} {res : Result} :
    EvalR c st res ↔ st =[ c ]=> res := by rfl

attribute [app_delab Com.EvalR] HasEval.Delab.delabEvalR
```
],
  "validHoareTriple_def": ```lean
def ValidHoareTriple
    (P : Assertion) (c : Com) (Q : Assertion) : Prop :=
  ∀ {st : State} {r : Result},
    (st =[ c ]=> r) → P st →
    ∃ st' : State, r = Result.normal st' ∧ Q st'

instance : HasTriple Com where
  Triple := ValidHoareTriple

theorem validHoareTriple_def {P : Assertion} {c : Com}
    {Q : Assertion} :
    {{ P }} c {{ Q }} ↔ ∀ {st : State} {r : Result},
      (st =[ c ]=> r) → P st →
      ∃ st' : State, r = Result.normal st' ∧ Q st' := by rfl

attribute [irreducible] ValidHoareTriple
```,
  "assert_assume_differ": ```lean
theorem assert_assume_differ :
    ∃ (P : Assertion) (b : Bexp) (Q : Assertion),
    ({{ P }} assume (b) {{ Q }})
    ∧ ¬ ({{ P }} assert (b) {{ Q }}) := by
  sorry
```,
  "assert_implies_assume": ```lean
theorem assert_implies_assume {P : Assertion} {b : Bexp}
    {Q : Assertion}
    (hhoare : {{ P }} assert (b) {{ Q }}) :
    {{ P }} assume (b) {{ Q }} := by
  sorry
```,
  "hoare_consequence_post": [
```lean
theorem hoare_asgn {Q : Assertion} {x : Ident} {a : Aexp} :
    {{Q [x ↦ a]}} x := a {{ Q }} := by
  rw [validHoareTriple_def]
  intro st r heval hQ
  rw [Assertion.subst_apply] at hQ
  inversion heval with
  | asgn n h =>
    exists (x →ₜ n ; st)
    subst h
    exact ⟨by rfl, hQ⟩

theorem hoare_consequence_pre {P P' Q : Assertion} {c : Com}
    (hhoare : {{ P' }} c {{ Q }}) (himp : P ↠ P') :
    {{ P }} c {{ Q }} := by
  rw [validHoareTriple_def] at hhoare ⊢
  intro st r hc hpre
  apply_rules
```

```lean
theorem hoare_consequence_post {P Q Q' : Assertion} {c : Com}
    (hhoare : {{ P }} c {{ Q' }}) (himp : Q' ↠ Q) :
    {{ P }} c {{ Q }} := by
  rw [validHoareTriple_def] at hhoare ⊢
  intro st r hc hpre
  obtain ⟨st', hr, hQ'⟩ := hhoare hc hpre
  exists st'
  exact ⟨hr, himp _ hQ'⟩

theorem hoare_seq {P Q R : Assertion} {c₁ c₂ : Com}
    (h₁ : {{ Q }} c₂ {{R}}) (h₂ : {{ P }} c₁ {{ Q }}) :
    {{ P }} c₁; c₂ {{R}} := by
  rw [validHoareTriple_def] at h₁ h₂ ⊢
  intro st r heval hpre
  inversion heval with
  | seqNormal _ hc₁ hc₂ =>
    apply h₁ hc₂
    specialize h₂ hc₁ hpre
    obtain ⟨st'', heq, hQ⟩ := h₂
    injection heq with e
    subst e
    exact hQ
  | seqError hc₁ =>
    -- 모순되는 가정 찾기
    specialize h₂ hc₁ hpre
    obtain ⟨st', hC, _⟩ := h₂
    contradiction
```

다음은 나머지 증명 규칙들입니다(기본 점검용)

```lean
theorem hoare_skip {P : Assertion} :
    {{ P }} skip {{ P }} := by
  rw [validHoareTriple_def]
  intro st r h hpre
  inversion h
  exists st

theorem hoare_if {P Q : Assertion} {b : Bexp} {c₁ c₂ : Com}
    (htrue : {{ P ∧ b}} c₁ {{ Q }})
    (hfalse : {{ P ∧ ¬ b}} c₂ {{ Q }}) :
    {{ P }} if (b) { c₁ } else { c₂ } {{ Q }} := by
  rw [validHoareTriple_def] at htrue hfalse ⊢
  intro st r heval hpre
  inversion heval with
  | ifTrue hb hc =>
    -- b가 참인 경우. `htrue`에는 `P st ∧ b.eval st = true`의 증명이 필요한데,
    -- `apply_rules`가 `And.intro`를 써서 `hpre`와 `hb`로부터 이 증명을 만들어 냅니다
    -- (논리곱 도입은 이 택틱이 기본으로 시도하는 규칙에 들어 있지 않습니다)
    apply_rules [And.intro]
  | ifFalse hb hc =>
    -- b가 거짓인 경우
    apply hfalse hc
    exact ⟨hpre, by simp [hb]⟩

theorem hoare_while {P : Assertion} {b : Bexp} {c : Com}
    (hhoare : {{P ∧ b}} c {{ P }}) :
    {{ P }} while (b) { c } {{ P ∧ ¬ b}} := by
  rw [validHoareTriple_def] at hhoare ⊢
  intro st r heval hpre
  generalize heq : (imp { while (b) { c } }) = cmd at heval
  induction heval generalizing P with
  | @whileFalse _ st _ hb =>
    injection heq with hbeq hceq
    subst hbeq hceq
    exists st
    simp_all
  | whileTrueNormal hb hc hloop ih₁ ih₂ =>
    injection heq with hbeq hceq
    subst hbeq hceq
    apply ih₂ hhoare _ (by rfl)
    obtain ⟨s₁, heq₁, hs₁⟩ := hhoare hc ⟨hpre, hb⟩
    injection heq₁ with he
    subst he
    exact hs₁
  | whileTrueError hb hc =>
    injection heq with hbeq hceq
    subst hbeq hceq
    obtain ⟨s₁, heq₁, hs₁⟩ := hhoare hc ⟨hpre, hb⟩
    simp at heq₁
  | skip | asgn | seqNormal | seqError | ifTrue | ifFalse | assertTrue
      | assertFalse | assume =>
    contradiction
```

마지막으로 `assert`와 `assume`에 대한 호어 규칙을 진술하고, 그 규칙을 사용해 간단한 프로그램이 올바름을 증명하세요. 규칙의 이름은 `hoare_assert`와 `hoare_assume`으로 붙이세요.

```lean
--  여기를 채우세요
```
],
  "assert_assume_example": [
```lean
theorem assert_assume_example :
    {{True}}
      assume (X = 1);
      X := X + 1;
      assert (X = 2)
    {{True}} := by
  sorry
```

```lean
end HoareAssertAssume
```
],
  "assert_assume_example 2": none,
)

#hoare(..side(ids, parts, tokens: tokens))

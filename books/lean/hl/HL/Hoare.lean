import SFLMeta

import LF.CustomTactics
import HL.Imp

open Verso.Genre Manual
open SFLMeta

#doc (Manual) "Hoare: 호어 논리, 1부" =>
%%%
tag := "Hoare"
htmlSplit := .never
file := some "Hoare"
%%%

:::instructors
In one 80-minute lecture, going at a moderate pace,
I (BCP) can easily cover up through the sequencing rule.  The
second lecture then covers the rest of this file and a bit of
Hoare2, with plenty of time for real-time clicker quizzes and
WORKINCLASS Lean experiments (the students seemed to like these) and
one more lecture for Hoare2.

Covering both Hoare and Hoare2 in one week (two 80-minute lectures)
is possible but challenging.  Don't get bogged down in digressions!
:::

:::dev "Benjamin Pierce (bcpierce00)" BeforeNextRelease (year := 2025)
There is an excellent and fairly polished problem
on a Hoare Logic for a little assembly language in the materials
for the 2025 CIS 5000 final exam at Penn. We should turn it into an
exercise in this chapter!
:::

:::dev "Benjamin Pierce (bcpierce00)" PotentialImprovement (year := 2021)
We should try either dropping the rule of consequence
completely or at least using it very seldom; instead, we should
just include uses of implication in each rule.  This would (a) make
the assignment rule, especially, MUCH easier to explain, and (b)
better align with the next chapter.  (One reason this chapter is
hard to explain is that the assignment rule is so rigid — this
forces us to state the first several of examples in a silly, rigid,
confusing way.) BCP 23: I think this change is quite important.
Should be given high priority.
BCP 25: The SparseAnnotations material from Hoare2 is relevant!
:::

:::dev "Benjamin Pierce (bcpierce00)" BeforeNextRelease (year := 2021)
Any chance we could move the (awkwardly placed)
weakest precondition discussion to this chapter instead?

The terse version of the chapter needs serious
work — it has gotten quite ragged after a bunch of reorganization
of the chapter over the past couple years.  BCP 23: Did some work
on it.  Bit better now.  But the notation issues make everything a
bit heavy.
:::

:::dev "Benjamin Pierce (bcpierce00)" PotentialImprovement (year := 2019)
For the second midterm in the the 19fa instance of
CIS500, we did a little experiment with setting up a
total-correctness Hoare logic for Imp.  Would be fun to turn that
into either an extended exercise or perhaps a little chapter on its
own. I can give the .v file to anyone that wants. (It is
technically pretty complete but needs words and a couple more
examples.)
:::

:::dev "Benjamin Pierce (bcpierce00)" PotentialImprovement (year := 2020)
```
I really dislike beginning with assignment.  I know
we can't do any examples without it, but IMO the examples *with* it
are incomprehensible anyway! How about: skip, sequencing,
conditionals, assignment, consequence, and finally while?  BCP 21:
Partially implemented.  I didn't go as far as the rearrangement I
proposed last year, because it would have involved some substantial
rewriting, but I did at least move skip and ; to before assignment.
```
:::

:::dev
```
HIDE: What about typesetting multi-line triples as
{{ P }}
   c
{{ Q }}
instead of
  {{ P }}
c
  {{ Q }}
when we print them?
```

:::

:::dev "Mike Hicks (mwhicks1)" (year := 2026)
The terse version of this chapter is not sufficiently terse, IMO.
Too much explanation in the text itself. When going through this
in class I found myself scrolling through a lot of the text that
is shown to get to the good parts.
:::

::::full
{ref "Imp"}[Imp] 장과 {ref "Equiv"}[Equiv] 장에서 우리는 Imp 프로그램을 정밀하게 이야기하기 위한 수학적 도구를 쌓아 올렸습니다. 프로그램의 연산 의미론을 주는 평가 관계, 그리고 두 프로그램이 같은 일을 하는지 판단하기 위한 행동 동치 개념이 그것입니다. 이제 우리는 다른 종류의 질문으로 눈을 돌립니다. 바로 프로그램 하나가 우리가 의도한 대로 동작하는가 하는 질문입니다.

이 장의 목표는 간단한 _프로그램 검증_을 위한 도구를 개발하는 것입니다. 즉, Imp의 정밀한 정의를 사용해 특정 프로그램이 그 동작에 대한 특정 명세를 만족한다는 것을 형식적으로 증명하는 것입니다. 우리는 _플로이드-호어 논리(Floyd-Hoare Logic)_, 흔히 줄여서 _호어 논리_라고 부르는 추론 체계를 개발할 것입니다. 이 체계는 Imp의 구문 구성 요소마다 범용 "증명 규칙"을 하나씩 마련해 주어서, 정확성 증명의 구조가 그 증명이 다루는 프로그램의 구조를 그대로 반영하게 합니다. 1960년대에 처음 개발된 호어 논리는 지금도 학계와 산업계에서 실제 소프트웨어 시스템을 명세하고 검증하는 데 쓰이는 수많은 도구의 기반입니다.

호어 논리는 두 가지 아름다운 아이디어를 결합합니다. 하나는 프로그램의 _명세_를 적는 자연스러운 방법이고, 다른 하나는 프로그램이 그러한 명세에 대해 올바르다는 것을 증명하는 _구조적 증명 기법_입니다. 여기서 "구조적"이라는 말은 증명의 구조가 그 증명이 다루는 프로그램의 구조를 그대로 반영한다는 뜻입니다.
::::

::::terse
Now we consider a systematic method for proving that Imp programs
do what we intend them to do. We develop:
- a natural notation for _program specifications_ and
- a _compositional_ proof technique for program correctness,
  called Hoare logic
::::

:::dev PotentialImprovement
Add some material talking about particular impressive
examples of program verification using successors of Hoare logic.
It would also be good to talk a little more about the history of
Hoare logic and give some pointers to good books (Esp. JCR's).
:::

# 단언

_단언_이란 프로그램 메모리의 상태에 대한 논리적 주장, 형식적으로 말하면 {name}`State`에 대한 술어입니다.

```lean
open scoped Com MyGetElem KVPair
open Com

abbrev Assertion := State → Prop
```

예를 들어,

- `fun st => st[X] = 3`은 `X`의 값이 `3`인 상태 `st`에서 성립하고,

- `fun st => True`는 모든 상태에서 성립하며,

- `fun st => False`는 어떤 상태에서도 성립하지 않습니다.

::::quiz
다음 단언들을 한국어로 풀어 써 보세요(즉, 각 단언을 만족하는 상태가 어떤 것인지 말해 보세요).

(A) `fun st => st[X] ≤ st[Y]`

(B) `fun st => st[X] = 3 ∨ st[X] ≤ st[Y]`

(C) `fun st => st[Z] * st[Z] ≤ st[X] ∧ ¬ ((st[Z] + 1) * (st[Z] + 1) ≤ st[X])`
::::

::::::full
:::::exercise (rating := 1) (name := "assertions") (optional := true)
다음 단언들을 한국어(또는 여러분이 좋아하는 자연어)로 풀어 써 보세요.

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

:::solution
1) The value of X is less than or equal to the value of Y.
2) The value of X is 3 or is less than or equal to the value of Y.
3) The value of Z is the integer square root of X.
4) The value of Z is the greater of the values of X and Y.
:::

```lean
end ExAssertions
```
:::::

::::::

## 단언을 위한 표기법

::::full
단언을 이렇게 적는 방식은 두 가지 이유로 조금 번거로울 수 있습니다. (1) 우리가 적는 단언은 하나도 빠짐없이 `fun st => `로 시작하게 되고, (2) 단언 안에서 변수를 조회할 때 쓰는 상태는 오직 이 상태 `st` 하나뿐입니다(서로 다른 두 메모리 상태를 동시에 이야기해야 할 일은 거의 없을 것입니다). 예제를 비형식적으로 논의할 때는 몇 가지 단순화 규약을 따르겠습니다. 맨 앞의 `fun st =>`를 빼고, `st[X]`를 뜻할 때 그냥 `X`라고 적겠습니다. 따라서 다음과 같이 적는 대신

```display
fun st => st[X] = m
```

그냥 다음과 같이 적습니다.

```display
{{ X = m }}.
```

여기서 "이중 중괄호" `{{`와 `}}`는 단언의 범위를 구분합니다. 아래에서 예를 더 보게 될 것입니다.
::::

::::terse
We'll use Lean's notation features to make assertions
look as much like informal math as possible.

For example, instead of writing

```display
fun st => st[X] = m
```

we'll usually write just

```display
{{ X = m }}
```
::::

::::full
이 예는 호어 논리를 다루는 장들 전체에서 사용할 규약도 하나 보여 줍니다. 비형식적인 단언에서 `X`, `Y`, `Z` 같은 대문자는 Imp 변수이고, `x`, `y`, `m`, `n` 같은 소문자는 보통의 Lean 변수입니다. 그래서 비형식적인 표현을 형식적인 표현으로 옮길 때 `X`는 `st[X]`로 바꾸지만 `m`은 그대로 둡니다.
::::

::::full
위에서 설명한 규약은 {ref "Imp"}[Imp] 장에서 `imp { … }` 표기법을 만들 때와 마찬가지로, 약간의 구문 마법으로 구현할 수 있습니다. 이 새 표기법은 `Aexp`, 숫자, `Prop`이 `{{ _ }}` 괄호 사이에 나타나면 이것들을 자동으로 `Assertion`으로 끌어올립니다.

이 표기법이 어떻게 동작하는지 자세히 이해할 필요는 없으므로, 아래의 접을 수 있는 블록에 넣어 두었습니다.
::::

::::terse
Here, the `{{ A }}` brackets delimit the scope of the
assertion notation.
::::

:::instructors
The `{{ }}` elaborator below inlines `st[x]`, `a.eval st`, and `b.eval st`
directly, so there are no lifting functions for `simp` to unfold.  The one
wrapper we do introduce, `Assertion.subst`, comes with the `@[simp]` lemma
`Assertion.subst_apply`.
:::

::::details "표기법: 단언"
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

:::dev "Niklas Halonen (xhalo32)"
Mention (don't explain macro hygiene though) why
```
#check {{ st[X] = st[Y] }}
```
doesn't work, but instead one should write
```
#check {{ fun st => st[X] = st[Y] }}
```

And mention that when inside the brackets, one sees in the infoview
```
st✝ : State
```
but outside the brackets, one sees `fun st => st[X] = st[X] : State → Prop`

Also: should we introduce the terminology "pure" for embedding propositions
into assertions that are constant functions?
:::

:::ignore
```lean -show
#check {{ 1 = 2 }}
#check {{ X = X }}
#check {{ X = 2 * X }} -- X는 Imp에서 정의한 상수 "X"입니다
#check_failure {{ X }} -- 예상대로 실패합니다
#check {{ True }}

#check {{ fun st => st[X] = st[Y] }}

variable (a : Aexp)
#check {{ X = a }}

variable (b : Bexp)
#check {{ b }}
#check {{ ¬ b }}
#check {{ b ∧ b }}

variable (P Q : Assertion)
#check {{ P ∧ Q }}

variable (f : Nat → Nat → Nat → Nat)
#check {{ f X Y X = 0 }}
```
:::

```lean
end Assertion
open scoped Assertion
```
::::

::::terse
Function applications inside assertions automatically interpret their
arguments in the current state:

`{{ f e1 ... en }}` stands for `(fun st => f (e1 st) ... (en st))`.
::::

::::full
단언 안의 함수 적용은 인자를 자동으로 현재 상태에서 해석합니다. 따라서 `{{ f e1 ... en }}`은 `fun st => f (e1 st) ... (en st)`를 뜻합니다.
::::

::::terse
We can place a raw Lean function directly inside assertion notation:

For example: `{{ fun st => ∀ x, st[x] = 0 }}`
::::

::::full
가끔은 단언을 Lean 함수로 직접 적는 편이 더 간단할 때가 있습니다. `fun st => …`는 탈출 표시 없이 단언 표기법 안에 그대로 넣을 수 있고, 단언의 이름도 마찬가지입니다.

예를 들어 `{{ fun st => ∀ x, st[x] = 0 }}`은 주어진 상태에서 모든 변수가 `0`으로 매핑된다는 단언을 나타냅니다.

(함수를 인자에 _적용해서_ 얻은 단언, 이를테면 `f x y`는 `fun st => f x y st`로 적어야 합니다. 그렇지 않으면 표기법이 `x`와 `y`를 현재 상태에서 해석하기 때문입니다. 이 장 끝의 `havoc` 연습문제에서 그런 예를 보게 될 것입니다.)
::::

::::details "표기법 구현: 단언을 다시 출력하기"
{ref "imp-notations"}[Imp 장]에서와 마찬가지로, 위의 단언 표기법은 _입력_ 전용입니다. Lean은 `{{ X ≤ 5 }}`를 읽어 들이지만, 출력할 때는 기본적으로 여전히 그 밑에 깔린 함수를 보여 줍니다. 아래의 역정교화기(delaborator)는 평범한 단언에 대해 이 간극을 메워 줍니다. Lean이 본문을 다시 세울 수 있는 상태 람다는 `{{ … }}` 표기법으로 다시 출력되고, Lean이 다시 세울 수 없는 단언은 대신 날것의 `fun st => …` 꼴로 출력됩니다. 이 꼴은 바로 이 표기법의 탈출 구문이므로, 화면에 보이는 것은 언제나 올바른 입력입니다. 아래에서 단언이 관련된 새 표기법(함의, 호어 삼중쌍, 치환)이 나올 때마다, 그 옆에 정의한 작은 역정교화기가 이 출력 방식을 그 표기법까지 넓혀 줍니다. 앞에서와 마찬가지로 세부 사항을 이해할 필요는 없습니다.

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
::::

:::ignore
```lean -show
/-- info: {{X = 3 ∨ X ≤ Y}} : State → Prop -/
#guard_msgs in
#check {{ X = 3 ∨ X ≤ Y }}
```
:::

## 단언의 예

::::full
이 새 표기법을 활용한 단언의 예를 몇 가지 들어 보겠습니다.
::::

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

```lean (name := printAssertion8)
#print assertion8
```

```leanOutput printAssertion8
def ExamplePrettyAssertions.assertion8 : Assertion :=
{{Z * Z ≤ X ∧ ¬(Z + 1) * (Z + 1) ≤ X}}
```

```lean
end ExamplePrettyAssertions
```

## 단언 함의

두 단언 `P`와 `Q`가 주어졌을 때, 어떤 상태 `st`에서 `P`가 성립할 때마다 `Q`도 성립하면 `P`가 `Q`를 _함의한다_고 말하고 `P ↠ Q`라고 적습니다.

```lean
def AssertImplies (P Q : Assertion) : Prop :=
  ∀ st : State, P st → Q st
```

:::instructors
`AssertImplies` (unlike `ValidHoareTriple`) is semireducible on purpose:
when we use the `apply_rules` tactic, it needs to see through the
definition.
:::

_단언 함의_의 표기법이 "보통의" Lean 함의 `→`와 닮았다는 점에 유의하세요.

```lean
namespace Assertion
scoped notation:26 P:27 " ↠ " Q:27 => AssertImplies P Q
end Assertion

theorem assertImplies_def {P Q : Assertion} :
    P ↠ Q ↔ ∀ st : State, P st → Q st := by rfl
```

::::full
(`scoped` 키워드는 이 표기법이 전역적인 것이 아니라 `Assertion` 네임스페이스가 열려 있는 곳에서만 쓸 수 있다는 것을 Lean에게 알려 줍니다. 이 장에서는 내내 이 네임스페이스가 열려 있습니다.)

VS Code에서 `↠` 기호를 입력하려면 `\rr-`라고 치면 됩니다.
::::

단언 사이의 함의에 대한 "iff" 변형도 필요합니다.

```lean
def AssertIff (P Q : Assertion) : Prop :=
  (P ↠ Q) ∧ (Q ↠ P)

namespace Assertion
scoped notation:26 P:27 " ↞↠ " Q:27 => AssertIff P Q
end Assertion

theorem assertIff_def {P Q : Assertion} :
    P ↞↠ Q ↔ (P ↠ Q) ∧ (Q ↠ P) := by rfl
```

::::full
VS Code에서 `↞↠` 기호를 입력하려면 `\llrr` 또는 `\ll-\rr-`라고 치면 됩니다.
::::

::::details "표기법 구현: 함의를 다시 출력하기"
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
::::

:::ignore
```lean -show
/-- info: {{X < 4}} ↠ {{X < 5}} : Prop -/
#guard_msgs in
#check ({{ X < 4 }} ↠ {{ X < 5 }})

/-- info: {{X < 4}} ↞↠ {{X < 5}} : Prop -/
#guard_msgs in
#check ({{ X < 4 }} ↞↠ {{ X < 5 }})
```
:::

# 비형식적으로 본 호어 삼중쌍

_호어 삼중쌍_은 어떤 명령을 실행하기 전과 후의 상태에 대한 주장입니다. 호어 삼중쌍을 적을 때 흔히 쓰는 표기법이자 이 책에서 쓰는 표기법은

```display
{{P}} c {{Q}}
```

이며, 그 뜻은 다음과 같습니다.

  - 명령 `c`가 단언 `P`를 만족하는 상태에서 실행을 시작하고,
  - `c`가 결국 어떤 최종 상태에서 종료한다면,
  - 그 최종 상태는 단언 `Q`를 만족합니다.

단언 `P`를 이 삼중쌍의 _사전 조건_이라 하고, `Q`를 _사후 조건_이라 합니다.

:::slidebreak
:::

예를 들어,

- 호어 삼중쌍

  ```display
  {{X = 0}} X := X + 1 {{X = 1}}
  ```

  은 명령 `X := X + 1`이 `X = 0`인 상태를 `X = 1`인 상태로 바꾼다는 것을 말합니다.

- 한편

  ```display
  ∀ m, {{X = m}} X := X + 1 {{X = m + 1}}
  ```

  은 호어 삼중쌍 `{{X = m}} X := X + 1 {{X = m + 1}}`이 어떤 `m`을 고르더라도 타당하다는 것을 말하는 _명제_입니다. 두 단언에 나오는 `m`은 호어 삼중쌍 바깥에서 속박된 _Lean_ 변수 `m`을 가리킨다는 점에 유의하세요.

::::quiz
다음을 한국어로 풀어 써 보세요.

```display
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
```

:::quizSolution
1) 명령 c가 임의의 상태에서 시작해 종료하면, X의 값이 5인 상태를 만들어 냅니다.
2) X의 값이 m인 상태에서 시작해 c가 종료하면, X의 값은 m+5입니다.
3) X의 값이 Y의 값보다 작거나 같은 상태에서 시작해 c가 종료하면, Y의 값은 X의 값보다 작거나 같습니다.
4) c는 어떤 상태에서 시작하더라도 종료하지 않습니다.
5) c가 종료하면, Y에는 X의 처음 값의 팩토리얼이 값으로 들어 있습니다.
6) X의 값이 m인 상태에서 시작해 c가 종료하면, Z에는 X의 처음 값의 정수 제곱근이 들어 있습니다.
:::
::::

::::::full
:::::exercise (rating := 1) (name := "triples") (optional := true)
다음을 한국어로 풀어 써 보세요.

```display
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
```

:::solution
1) If command c terminates starting in an arbitrary state it produces a
   state where the value of X is equal to 5.
2) Starting in a state where the value of X is m, if c terminates the
   value of X is equal to m+5.
3) Starting in a state where the value of X is less than or equal to the
   value of Y, if c terminates then the value of Y is less than or equal
   to the value of X.
4) c doesn't terminate on any starting state.
5) If c terminates then Y contains as a value the factorial of the
   initial value of X.
6) If c terminates starting in a state in which the value of X is equal
   to m, then Z contains the integer square root of the initial value
   of X.
:::
:::::
::::::

::::quiz
다음 호어 삼중쌍은 _타당_합니까? 즉, `P`, `c`, `Q` 사이에 주장된 관계가 참입니까?

```display
{{True}} X := 5 {{X = 5}}
```

(A) 예

(B) 아니요

:::quizSolution
예.
:::
::::

::::quiz
이것은 어떻습니까?

```display
{{X = 2}} X := X + 1 {{X = 3}}
```

(A) 예

(B) 아니요

:::quizSolution
예.
:::
::::

::::quiz
이것은 어떻습니까?

```display
{{True}} X := 5; Y := 0 {{X = 5}}
```

(A) 예

(B) 아니요

:::quizSolution
예.
:::
::::

::::quiz
이것은 어떻습니까?

```display
{{X = 2 ∧ X = 3}} X := 5 {{X = 0}}
```

(A) 예

(B) 아니요

:::quizSolution
예. 사전 조건이 만족되는 일이 결코 없기 때문입니다.
:::
::::

::::quiz
이것은 어떻습니까?

```display
{{True}} skip {{False}}
```

(A) 예

(B) 아니요

:::quizSolution
아니요.
:::
::::

::::quiz
이것은 어떻습니까?

```display
{{False}} skip {{True}}
```

(A) 예

(B) 아니요

:::quizSolution
예.
:::
::::

::::quiz
이것은 어떻습니까?

```display
{{True}} while true do skip end {{False}}
```

(A) 예

(B) 아니요

:::quizSolution
예. 루프가 결코 종료하지 않기 때문입니다.
:::
::::

::::quiz
이번에는 어떻습니까?

```display
{{X = 0}}
  while X = 0 do X := X + 1 end
{{X = 1}}
```

(A) 예

(B) 아니요

:::quizSolution
예.
:::
::::

::::quiz
이번에는 어떻습니까?

```display
{{X = 1}}
  while X ≠ 0 do X := X + 1 end
{{X = 100}}
```

(A) 예

(B) 아니요

:::quizSolution
예. 루프가 결코 종료하지 않기 때문입니다.
:::
::::

::::::full
:::::exercise (rating := 1) (name := "valid_triples") (optional := true)
다음 호어 삼중쌍 가운데 _타당한_ 것, 즉 `P`, `c`, `Q` 사이에 주장된 관계가 참인 것은 어느 것입니까?

```display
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
```

:::solution
All are valid except the 5th.
:::
:::::

::::::

# 형식적으로 본 호어 삼중쌍

타당한 호어 삼중쌍을 Lean에서 다음과 같이 형식화합니다.

```lean
open scoped HasEval

def ValidHoareTriple
    (P : Assertion) (c : Com) (Q : Assertion) : Prop :=
  ∀ {st st' : State},
    (st =[ c ]=> st') →
    P st →
    Q st'
```

:::instructors
This pattern of a generic notation with a notation typeclass plus a
category-specific variant is from {name}`HasEval` in Imp.  It's a bit more
complicated since `{{ }}`-notation is already used for assertions.
:::

{ref "Equiv"}[Equiv]의 `Equiv` 타입클래스가 `≃`를 오버로딩한 것과 같은 방식으로, 타입클래스를 사용해 `{{ P }} c {{ Q }}` 표기법을 여러 명령 타입에 걸쳐 오버로딩합니다.

```lean
class HasTriple (α : Type) where
  Triple : Assertion → α → Assertion → Prop

instance : HasTriple Com where
  Triple := ValidHoareTriple
```

::::details "표기법: 호어 삼중쌍"
```lean
namespace HasTriple

/-- Hoare triple: `{{ P }} c {{ Q }}` with `imp_com` command syntax -/
scoped syntax:lead "{{" term "}} " imp_com:min " {{" term "}}" : term
scoped macro_rules
  | `({{ $P }} $c:imp_com {{ $Q }}) =>
      ``(HasTriple.Triple ({{ $P }}) (imp { $c }) ({{ $Q }}))

end HasTriple
```
::::

:::dev "Niklas Halonen (xhalo32)"
Something strange is going on in `theorem if_example`, using
`apply hoare_consequence_pre` followed by `· exact hoare_asgn` works, but
`refine hoare_consequence_pre hoare_asgn ?_` or
`apply hoare_consequence_pre hoare_asgn` don't.  The only solution I found
was to mark `ValidHoareTriple` irreducible.

It has to do something with `apply` and `refine` looking inside the
implication in `∀ {st st'}, ...`
:::

기술적인 이유로 {name}`ValidHoareTriple`를 축약 불가능(irreducible)하게 만들어 둡니다. 여러분의 증명에서 호어 삼중쌍이 타당함을 증명해야 한다면 {tactic}`rw`나 {tactic}`simp`와 함께 `validHoareTriple_def`를 사용하세요.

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

::::details "표기법 구현: 삼중쌍을 다시 출력하기"
역정교화기(delaborator)는 명령의 타입을 가리지 않습니다. 명령의 생성자들에 어떤 출력기가 등록되어 있든 그 출력기로 명령을 출력하고, 그 결과를 삼중쌍 안에 끼워 넣습니다. 그래서 언어를 확장하는 장에서는 자기만의 `Com`을 위한 출력기만 등록하면 됩니다.

:::dev "Niklas Halonen (xhalo32)"
Can we use an unexpander for this? Something like
```
@[app_unexpander HasTriple.Triple]
def unexpandTriple : Lean.PrettyPrinter.Unexpander
  | `($_ ({{ $P }}) (imp { $c }) ({{ $Q }})) => ``({{ $P }} $c {{ $Q }})
  | _ => throw ()
```
:::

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
::::

:::ignore
```lean -show
#check ({{ True }} skip {{ False }})
#check ({{ True }} X := 0 {{ False }})
#check ∀ c : Com, ({{ True }} c {{ False }})

/-- info: {{X ≤ 5}} X := X + 1 {{X ≤ 7}} : Prop -/
#guard_msgs in
#check {{ X ≤ 5 }} X := X + 1 {{ X ≤ 7 }}

/-- info: {{X ≤ 5}} X := X; Y := Y {{X ≤ 7}} : Prop -/
#guard_msgs in
#check {{ X ≤ 5 }} X := X; Y := Y {{ X ≤ 7 }}
```
:::

:::::exercise (rating := 1) (name := "hoare_post_true") (checkVisibility := false)
`Q`가 모든 상태에서 성립하면, `Q`를 사후 조건으로 하는 삼중쌍은 모두 타당하다는 것을 증명하세요.

```lean
theorem hoare_post_true {P Q : Assertion} {c : Com}
    (h : ∀ st : State, Q st) :
    {{ P }} c {{ Q }} := by
  solution!
    rw [validHoareTriple_def]
    intro st st' hc hpre
    exact h st'
```

:::gradeTheorem 1 hoare_post_true
:::
:::::

:::::exercise (rating := 1) (name := "hoare_pre_false") (optional := true) (checkVisibility := false)
`P`가 어떤 상태에서도 성립하지 않으면, `P`를 사전 조건으로 하는 삼중쌍은 모두 타당하다는 것을 증명하세요.

```lean
theorem hoare_pre_false {P Q : Assertion} {c : Com}
    (h : ∀ st : State, ¬ (P st)) :
    {{ P }} c {{ Q }} := by
  solution!
    rw [validHoareTriple_def]
    intro st st' hc hpre
    specialize h st
    contradiction
```
:::::

# 증명 규칙

::::full
호어 논리의 목표는 특정 호어 삼중쌍이 타당함을 증명하는 _조합적인_ 방법을 제공하는 것입니다. 즉, 프로그램의 정확성 증명의 구조가 프로그램 자체의 구조를 그대로 반영하게 하고 싶습니다. 이를 위해 아래 절들에서는 Imp 명령의 서로 다른 구문 형태 각각에 대해 추론하는 규칙을 하나씩 소개합니다. 대입에 하나, 순차 실행에 하나, 조건문에 하나, 이런 식입니다. 그리고 여기에 더해 이것들을 서로 이어 붙이는 "구조" 규칙도 두어 개 소개합니다. 그러고 나면 {name}`ValidHoareTriple`의 정의를 한 번도 펼치지 않고 이 증명 규칙들만으로 프로그램이 올바름을 증명할 수 있게 됩니다.

이 장에서 호어 논리를 제시하는 방식은 _모델 이론적_이라고 할 수 있습니다. 각 구문 형태에 대한 증명 규칙을 프로그램의 평가 동작에 관한 _정리_로 제시하고, {name}`ValidHoareTriple`에 비추어 그 정당성을 보이기 때문입니다. 호어 논리를 제시하는 또 다른 방법은 완전히 별개의 증명 체계, 즉 귀납적 명제의 일부로서 공리와 추론 규칙의 집합을 정의한 다음, 호어 삼중쌍의 증명이란 그 논리에서의 타당한 유도라고 말하는 것입니다. 그러고 나면 그 논리의 모든 증명(유도)에 대응하는 {name}`ValidHoareTriple`의 (Lean) 증명이 존재한다는 의미에서 이 논리가 _건전하다_는 것을 증명하게 됩니다. 이 접근 방식은 _증명 이론적_이라고 할 수 있습니다. 건전성을 증명하는 가장 자연스러운 방법은 모델 이론적 접근 방식을 거치는 것이므로, 여기서는 그 방식을 제시하고 증명 이론적 제시 방식(과 그 방식이 가질 수 있는 장점에 대한 논의)은 앞으로의 작업으로 남겨 둡니다.
::::

::::terse
We want to be able to _prove_ Hoare triples formally.

Here's our plan:
  - introduce one "proof rule" for each Imp syntactic form
  - plus a couple of "structural rules" that help glue proofs
    together
  - prove these rules correct in terms of the definition of
    `ValidHoareTriple`
  - prove programs correct using these proof rules, without ever
    unfolding the definition of `ValidHoareTriple`
  - we state the rules as theorems, rather than as a separate inductive
    proof system
::::

## Skip

`skip`은 상태를 바꾸지 않으므로 어떤 단언 `P`든 보존합니다.

```display +centered
--------------------  (hoare_skip)
{{ P }} skip {{ P }}
```

```lean
theorem hoare_skip {P : Assertion} :
    {{ P }} skip {{ P }} := by
  rw [validHoareTriple_def]
  intro st st' h hpre
  inversion h
  exact hpre
```

## 순차 실행

명령 `c₁`이 `P`가 성립하는 어떤 상태든 `Q`가 성립하는 상태로 가져가고, `c₂`가 `Q`가 성립하는 어떤 상태든 `R`이 성립하는 상태로 가져간다면, `c₁`을 실행한 뒤 이어서 `c₂`를 실행하면 `P`가 성립하는 어떤 상태든 `R`이 성립하는 상태로 가져가게 됩니다.

```display +centered
  {{ P }} c₁ {{ Q }}
  {{ Q }} c₂ {{ R }}
----------------------  (hoare_seq)
{{ P }} c₁; c₂ {{ R }}
```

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

:::dev "Roger Burtonpatel (rogerburtonpatel)" PotentialImprovement (year := 2026)
  This is a good explanation of something that doesn't have justification.
  I would like another sentence or two that says _why_ going back-to-front
  is "natural."
:::

::::full
형식적인 규칙 `hoare_seq`에서는 전제가 거꾸로(`c₁`보다 `c₂`가 먼저) 주어진다는 점에 유의하세요. 이렇게 하면 이 규칙을 사용하게 될 많은 상황에서 정보가 흐르는 자연스러운 방향과 맞아떨어집니다. 호어 논리 증명을 구성하는 자연스러운 방법은 프로그램의 끝에서(최종 사후 조건에서) 시작해, 프로그램의 처음에 이를 때까지 사후 조건을 명령들을 거쳐 거꾸로 밀어 올리는 것이기 때문입니다.
::::

## 대입

::::full
대입 규칙은 호어 논리의 증명 규칙 가운데 가장 근본적인 규칙입니다. 이 규칙이 어떻게 동작하는지 살펴봅시다.

다음과 같이 미완성인 호어 삼중쌍을 생각해 봅시다.

```display
{{ ??? }}  X := Y  {{ X = 1 }}
```

`Y`를 `X`에 대입해서 `X`가 `1`인 상태로 끝나고 싶습니다. 사전 조건은 무엇이 될 수 있을까요?

한 가지 가능성은 `Y = 1`입니다. `Y`가 이미 `1`이라면, 이를 `X`에 대입했을 때 `X`가 `1`이 되기 때문입니다. 이렇게 하면 타당한 호어 삼중쌍을 얻습니다.

```display
{{ Y = 1 }}  X := Y  {{ X = 1 }}
```

이 사전 조건을 떠올리는 데에는 꽤 영리한 생각이 필요했을 것처럼 보일 수도 있습니다. 하지만 이것을 기계적으로 할 수 있는 방법이 있습니다. 사후 조건 `X = 1`을 가져와 그 안의 `X`를 `Y`로 바꾸면, 즉 대입문의 왼쪽을 오른쪽으로 바꾸면 사전 조건 `Y = 1`을 얻습니다.
::::

::::terse
How can we complete this triple?

```display
{{ ??? }}  X := Y  {{ X = 1 }}
```

One natural possibility is:

```display
{{ Y = 1 }}  X := Y  {{ X = 1 }}
```

The precondition is just the postcondition, but with `X` replaced
by `Y`.
::::

::::full
같은 아이디어는 더 복잡한 경우에도 통합니다. 예를 들어

```display
{{ ??? }}  X := X + Y  {{ X = 1 }}
```

에서 `X = 1`의 `X`를 `X + Y`로 바꾸면 `X + Y = 1`을 얻습니다. 이번에도 타당한 호어 삼중쌍이 나옵니다.

```display
{{ X + Y = 1 }}  X := X + Y  {{ X = 1 }}
```

이 기법은 왜 통할까요? 사후 조건은 대입되는 변수 `X`에 대해 성립하기를 바라는 어떤 성질 `P`를 지정합니다. 이 경우 `P`는 "`1`과 같다"입니다. 삼중쌍을 완성해서 타당하게 만들려면, 그 성질이 `X`에 대해 성립함을 보장하는 사전 조건을 찾아야 합니다. 그런 사전 조건은 `X`에 _대입되는 것이 무엇이든_ 그것에 대해 같은 성질이 성립함을 보장해야 합니다. 따라서 이 예에서는 `X + Y`에 대해 "`1`과 같다"가 성립해야 합니다. 이 기법이 보장하는 것이 바로 이것입니다.
::::

:::slidebreak
:::

::::terse
How about this one?

```display
{{ ??? }}  X := X + Y  {{ X = 1 }}
```

Replace `X` with `X + Y`:

```display
{{ X + Y = 1 }}  X := X + Y  {{ X = 1 }}
```

This works because "equals 1" holding of `X` is guaranteed
by the property "equals 1" holding of whatever is being
assigned to `X`.
::::

:::slidebreak
:::

일반적으로 사후 조건은 임의의 단언 `Q`일 수 있고, 대입의 오른쪽은 임의의 산술식 `a`일 수 있습니다.

```display
{{ ??? }}  X := a  {{ Q }}
```

그러면 사전 조건은 `Q`에서 `X`가 나타나는 곳을 모두 `a`로 바꾼 것이 됩니다.

:::slidebreak
:::

이렇게 나타나는 곳을 바꾼다는 아이디어를 위한 표기법을 도입합시다. `Q [X ↦ a]`를 "`Q`에서 `X` 자리에 `a`를 치환한 것"이라는 뜻으로 정의합니다.

이로부터 대입에 대한 호어 논리 규칙을 얻습니다.

```display
{{ Q [X ↦ a] }}  X := a  {{ Q }}
```

이 규칙은 이렇게 읽을 수 있습니다. 문 `X := a`가 단언 `Q`를 만족하는 상태에서 종료하기를 원한다면, `Q`에서 `X`가 나타나는 곳마다 `a`를 치환한 단언을 만족하는 상태에서 시작하는 것으로 충분합니다.

::::full
많은 사람들에게 이 규칙은 처음에는 "거꾸로" 된 것처럼 보입니다. 사후 조건에서 사전 조건 쪽으로 나아가기 때문입니다. 사실 이 방향으로 가는 것은 꽤 합리적입니다. 코드를 실행한 뒤에 무엇이 참이 될지를 규정하는 것은 사후 조건이므로, 대개 사후 조건이 더 중요하기 때문입니다.

그렇긴 하지만 "순방향" 대입 규칙을 세우는 것도 가능합니다. 이것은 뒤에서 몇몇 연습문제로 해 보겠습니다.
::::

:::slidebreak
:::

다음은 대입 규칙의 타당한 인스턴스 몇 가지입니다.

```display
{{ (X ≤ 5) [X ↦ X + 1] }}        (즉, X + 1 ≤ 5)
  X := X + 1
{{ X ≤ 5 }}

{{ (X = 3) [X ↦ 3] }}            (즉, 3 = 3)
  X := 3
{{ X = 3 }}

{{ (0 ≤ X ∧ X ≤ 5) [X ↦ 3] }}    (즉, 0 ≤ 3 ∧ 3 ≤ 5)
  X := 3
{{ 0 ≤ X ∧ X ≤ 5 }}
```

:::slidebreak
:::

이 규칙을 형식화하려면 먼저 "단언 안의 Imp 변수 자리에 식을 치환한다"는 아이디어를 형식화해야 합니다. 이것을 단언 치환, 또는 `Assertion.subst`라고 부르겠습니다.

직관적으로 말하면, 명제 `P`, 변수 `X`, 산술식 `a`가 주어졌을 때 또 다른 명제 `P'`을 유도하고 싶습니다. 이 `P'`은 `P`와 완전히 같되, `P`가 `X`를 언급하는 곳마다 `a`를 언급해야 합니다.

:::slidebreak
:::

이 연산은 {ref "Equiv"}[Equiv]에서 본, Imp 변수 자리에 Imp 식을 치환한다는 아이디어(`Aexp.subst` 등)와 관련이 있습니다. 차이점은 여기서는 `P`가 임의의 Lean 단언이므로 그 텍스트를 직접 "편집"할 수 없다는 것입니다.

:::slidebreak
:::

하지만 다음과 같이 정의한, 갱신된 상태에서 `P`를 평가하면 같은 효과를 얻을 수 있습니다.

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

:::dev BeforeNextRelease
This concrete syntax is hard to read in comments because of
all the square brackets. Something like `P with X ↦ a` would be
much better. I guess the same will apply to the lambda-calculus
chapters...  BCP 25: I still think this is a good idea, and I had
a quick go at implementing it, but did not succeed yet.
:::

:::dev "One An (meluge)" BeforeNextRelease
Introduce a notation typeclass for this (e.g. HasSubst)
:::

단언 치환은 `P [X ↦ a]`라는 표기법으로 적습니다. 이 표기법은 앞의 표기법들과 마찬가지로 `{{ }}`에 타입클래스를 더하는 방식으로 구현되어 있습니다.

::::details "표기법: 단언 치환"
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
::::

:::ignore
```lean -show
/-- info: {{(X ≤ 10) [X ↦ 2 * X]}} : State → Prop -/
#guard_msgs in
#check {{ (X ≤ 10) [X ↦ 2 * X] }}

/-- info: (X ≤ 10) [X ↦ 2 * X] : Assertion -/
#guard_msgs in
#check (Assertion.subst X (aexp { 2 * X }) ({{ X ≤ 10 }}))
```
:::

이 표기법을 사용하면 이 연산을 다음과 같이 적을 수 있습니다.

```display
P [ X ↦ a ]
```

즉, `P [X ↦ a]`는 어떤 단언(이것을 `P'`이라고 부릅시다)을 나타냅니다. 이 단언은 `P`와 똑같이 동작하되, `P`가 현재 상태에서 변수 `X`를 조회하는 곳마다 `P'`은 그 대신 식 `a`의 값을 사용합니다.

::::full
이것이 어떻게 동작하는지 더 자세히 보기 위해 예제 두어 개로 어떤 일이 일어나는지 계산해 봅시다. 먼저 `P'`이 `(X ≤ 5) [X ↦ 3]`이라고 합시다. 좀 더 형식적으로 말하면 `P'`은 Lean 식

```display
fun st =>
  (fun st' => st'[X] ≤ 5)
  (X →ₜ Aexp.eval st 3 ; st),
```

이고, 이것은

```display
fun st =>
  (fun st' => st'[X] ≤ 5)
  (X →ₜ 3 ; st)
```

로 단순화되며, 다시

```display
fun st =>
  ((X →ₜ 3 ; st)[X]) ≤ 5
```

로, 마지막으로

```display
fun st =>
  3 ≤ 5.
```

로 단순화됩니다. 즉, `P'`은 (예상대로) `3`이 `5`보다 작거나 같다는 단언입니다.

좀 더 흥미로운 예로, `P'`이 `(X ≤ 5) [X ↦ X + 1]`이라고 합시다. 형식적으로 `P'`은 Lean 식

```display
fun st =>
  (fun st' => st'[X] ≤ 5)
  (X →ₜ Aexp.eval st (aexp { X + 1 }) ; st),
```

이고, 이것은

```display
fun st =>
  (X →ₜ Aexp.eval st (aexp { X + 1 }) ; st)[X] ≤ 5
```

로 단순화되며, 다시

```display
fun st =>
  (Aexp.eval st (aexp { X + 1 })) ≤ 5.
```

로 단순화됩니다. 즉, `P'`은 `X + 1`이 최대 `5`라는 단언입니다.
::::
치환을 사용하는 예를 몇 가지 들어 보겠습니다.
```lean (name := substDemo)
#check {{ (X ≤ 10) [X ↦ 2 * X] }}
#check (∀ st, ({{ (X ≤ 10) [X ↦ 2 * X] }}) st)
-- 명시적으로 쓰면:
#check (fun st =>
  Assertion.subst X (aexp { 2 * X }) ({{ X ≤ 10 }}) st)
```

```leanOutput substDemo
{{(X ≤ 10) [X ↦ 2 * X]}} : State → Prop
```

```leanOutput substDemo
∀ (st : State), ({{(X ≤ 10) [X ↦ 2 * X]}}) st : Prop
```

```leanOutput substDemo
{{(X ≤ 10) [X ↦ 2 * X]}} : State → Prop
```

:::slidebreak
:::

몇 가지 논리적 동치의 예를 증명해 보면, 우리가 "단언 치환"의 직관적인 의미를 제대로 포착했다는 것을 형식적으로 보일 수 있습니다.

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

`simp` 호출은 대부분 {name}`Assertion.subst_apply`와 {name}`TotalMap.update_eq`, 그리고 {name}`Aexp.eval_num` 같은 몇몇 `Aexp` 특성화 보조정리에 기댑니다.

:::slidebreak
:::

이제 방금 정의한 치환 연산을 사용해서 대입에 대한 정확한 증명 규칙을 제시할 수 있습니다.

```display +centered
-------------------------- (hoare_asgn)
{{Q [X ↦ a]}} X := a {{Q}}
```

이 규칙이 실제로 타당하다는 것을 형식적으로 증명할 수 있습니다.

```lean
theorem hoare_asgn {Q : Assertion} {x : Ident} {a : Aexp} :
    {{ Q [x ↦ a] }} x := a {{ Q }} := by
  rw [validHoareTriple_def]
  intro st st' heval hQ
  inversion heval with
  | asgn n h =>
    subst h
    rw [Assertion.subst_def] at hQ
    exact hQ
```

:::ignore
```lean -show
/--
info: @hoare_asgn : ∀ {Q : Assertion} {x : Ident} {a : Aexp}, {{Q [x ↦ a]}} x := a {{Q}}
-/
#guard_msgs in
#check @hoare_asgn
```
:::

:::slidebreak
:::

이 규칙을 사용해 호어 삼중쌍을 처음으로 형식적으로 증명해 봅시다.

```lean
theorem assertion_sub_example :
    {{ (X < 5) [X ↦ X + 1] }}
      X := X + 1
    {{ X < 5 }} := by
  exact hoare_asgn
```

:::slidebreak
:::

물론 우리는 아마 다음과 같은 더 간단한 삼중쌍을 다루고 싶을 것입니다.

```display
{{X < 4}} X := X + 1 {{X < 5}}
```

그렇게 하는 방법은 다음 절에서 살펴봅니다.

아래의 여러 증명에서는 _Typeclasses_ 장에서 증명한 전체 맵 갱신에 관한 사실들, 즉 {name}`TotalMap.update_eq`, {name}`TotalMap.update_neq`, {name}`TotalMap.update_shadow`, {name}`TotalMap.update_same`, {name}`TotalMap.update_permute`를 사용합니다. 이 정리들이 무엇을 진술하는지 잘 이해해 두세요.

::::::full
`exists`를 사용해 적절한 사전 조건을 제시하여 다음 호어 삼중쌍들을 완성한 다음, `apply hoare_asgn`으로 증명하세요. 이 택틱만으로 충분하지 않다면 삼중쌍을 제대로 완성했는지 다시 확인해 보세요.

:::::exercise (rating := 2) (name := "hoare_asgn_examples1") (optional := true)
```lean
theorem hoare_asgn_examples1 :
    ∃ P : Assertion,
      {{ P }}
        X := 2 * X
      {{ X ≤ 10 }} := by
  solution!
    exists ({{ (X ≤ 10) [X ↦ 2 * X] }})
    exact hoare_asgn
```
:::::

:::::exercise (rating := 2) (name := "hoare_asgn_examples2") (optional := true)
```lean
theorem hoare_asgn_examples2 :
    ∃ P : Assertion,
      {{ P }}
        X := 3
      {{ 0 ≤ X ∧ X ≤ 5 }} := by
  solution!
    exists ({{ (0 ≤ X ∧ X ≤ 5) [X ↦ 3] }})
    exact hoare_asgn
```
:::::

:::::exercise (rating := 2) (name := "hoare_asgn_wrong")
대입 규칙을 처음 보면 거의 모든 사람이 거꾸로 되었다고 느낍니다. 여전히 아리송하다면 다른 "순방향" 규칙들을 조금 생각해 보는 것이 도움이 될 수 있습니다. 다음은 겉보기에는 자연스러워 보이는 규칙입니다.

```display +centered
----------------------------- (hoare_asgn_wrong)
{{ True }} X := a {{ X = a }}
```

이 규칙이 올바르지 않음을 보여 주는 반례를 제시하고, 그것을 사용해 아래 증명을 완성하여 그것이 정말로 반례임을 보이세요. (힌트: 이 규칙은 산술식 `a`에 대해 전칭 양화되어 있으므로, 반례에서는 규칙이 통하지 않는 `a`를 하나 제시해야 합니다.)

```lean
theorem hoare_asgn_wrong : ∃ a : Aexp,
    ¬ {{ True }} X := a {{ X = a }} := by
  solution!
    exists aexp { X + 1 }
    intro hc
    rw [validHoareTriple_def] at hc
    have h := hc (st := ∅) (st' := {X ↦ 1}) (EvalR.asgn (by rfl)) True.intro
    simp at h
```

:::solution
If `a` itself mentions `X`, then the value of `a` may be different
in the final state because of this update. For example, if `a` is
`X + 1`, then setting `X` to `a` certainly does not achieve the
postcondition `X = X + 1`!  The underlying problem is that the
state in which the postcondition will be checked is different than
the state in which `a` was evaluated when it was assigned to `X`.
:::

:::gradeTheorem 2 hoare_asgn_wrong
:::
:::::

:::dev "Michael Clarkson (clarksmr)" PotentialImprovement (year := 2020)
```
It sure would be great for the next two exercises
to use the updated notation.  However, I can't figure out how to
get the postcondition to work with it.  The problem is that the
substitution operator is defined on assertions, but I need a
version of it defined on expressions.
Lef 21: Gave it another unsuccessful go, seems like the same
issue as MRC'20.

  Theorem hoare_asgn_fwd :
         ∀ P m a,
           {{ P ∧ X = m }}
           X := a
           {{ P [X ↦ m] ∧ X = a }}.
```
:::

:::::exercise (rating := 3) (name := "hoare_asgn_fwd") (level := Advanced) (optional := true)
`X`의 원래 값을 기억해 두는 _매개변수_ `m`(Lean 숫자)을 사용하면, 직관적으로 거꾸로가 아니라 "앞으로 진행하는" 대입 규칙을 정의할 수 있습니다.

```display +centered
------------------------------------------ (hoare_asgn_fwd)
{{ P ∧ X = m }}
  X := a
{{ fun st => P (X →ₜ m ; st) ∧ st[X] = a.eval (X →ₜ m ; st) }}
```

사후 조건은 서로 다른 두 상태를 언급해야 하므로 "설탕을 걷어 낸" 형태로 적어야 한다는 점에 유의하세요. 대입이 일어나기 전의 상태 `st'`을 재구성하는 데 `X`의 원래 값을 사용합니다. (또한 이 규칙이 {name}`hoare_asgn`보다 더 복잡하다는 점에도 유의하세요!)

이 규칙이 올바르다는 것을 증명하세요.

:::dev
HIDE: BCP 21: Could we make the precondition use compact
notation, at least?

HIDE: SAZ 2024 - this version of the syntax does let
us use the compact notation for the precondition, but it
comes at the cost of having to "escape" the function in
the postcondition.
:::

```lean
theorem hoare_asgn_fwd {m : Nat} {a : Aexp} {P : Assertion} :
    {{ P ∧ X = m }}
      X := a
    {{ fun st => P (X →ₜ m ; st)
         ∧ st[X] = a.eval (X →ₜ m ; st) }} := by
  solution!
    rw [validHoareTriple_def]
    intro st st' heval ⟨hp, hx⟩
    inversion heval with
    | asgn n h =>
      subst h hx
      rw [TotalMap.update_eq, TotalMap.update_shadow,
        TotalMap.update_same]
      constructor
      · exact hp
      · rfl
```
:::::

:::::exercise (rating := 2) (name := "hoare_asgn_fwd_exists") (level := Advanced) (optional := true)
대입에 대한 순방향 규칙을 정의하는 또 다른 방법은 대입되는 변수의 이전 값에 대해 존재 양화하는 것입니다. 이 규칙이 올바르다는 것을 증명하세요.

```display +centered
------------------------------------ (hoare_asgn_fwd_exists)
{{ P }}
  X := a
{{ fun st => ∃ m, P (X →ₜ m ; st) ∧
                st[X] = a.eval (X →ₜ m ; st) }}
```

:::instructors
This rule was proposed to BCP by Nick Giannarakis and
Zoe Paraskevopoulou.
APT: This is actually Floyd's original rule.  See Mike Gordon,
"Background reading on Hoare Logic," p.21
https://www.cl.cam.ac.uk/archive/mjcg/HL/Notes/Notes.pdf
:::

```lean
theorem hoare_asgn_fwd_exists {a : Aexp} {P : Assertion} :
    {{ P }}
      X := a
    {{ fun st => ∃ m, P (X →ₜ m ; st) ∧
         st[X] = a.eval (X →ₜ m ; st) }} := by
  solution!
    rw [validHoareTriple_def]
    intro st st' heval hpre
    inversion heval with
    | asgn n h =>
      subst h
      exists st[X]
      rw [TotalMap.update_eq, TotalMap.update_shadow,
        TotalMap.update_same]
      constructor
      · exact hpre
      · rfl
```
:::::

::::::

::::hide
```
/- HIDE: BCP 19: This sequence of quizzes seems confusing /
confused. The "trivial" ones, as Robert points out, are NOT
trivial...  BCP 21: I'm going to hide all these quizzes for the
moment — they seem worse than nothing in present form. -/
-- QUIZ
/- Here is the assignment rule again:
[[
      {{ Q [X ↦ a] }} X := a {{ Q }}
]]
    Is the following triple a valid instance of this rule?
[[
      {{ X = 5 }} X := X + 1 {{ X = 6 }}
]]

    (A) Yes

    (B) No -/
/- INSTRUCTORS: a trivial one, to warm up -/
/- HIDE: Robert Rand: Why is this a trivial one? In the precondition
we want [X + 1 = 6], instead we have the equivalent [X = 5]. This
seems like a good example of the problem we want to illustrate in
the last quiz. -/
-- /QUIZ

-- QUIZ
/- Here is the assignment rule again:
[[
      {{ Q [X ↦ a] }} X := a {{ Q }}
]]
    Is the following triple a valid instance of this rule?
[[
      {{ Y < Z }} X := Y {{ X < Z }}
]]

    (A) Yes

    (B) No -/
/- INSTRUCTORS: a slightly less trivial one, to get the juices flowing -/
-- /QUIZ

-- QUIZ
/- The assignment rule again:
[[
      {{ Q [X ↦ a] }} X := a {{ Q }}
]]
    Is the following triple a valid instance of this rule?
[[
      {{ X+1 < Y }} X := X + 1 {{ X < Y }}
]]

    (A) Yes

    (B) No -/
/- INSTRUCTORS: a less trivial one, to start thinking -/
-- /QUIZ

-- QUIZ
/- The assignment rule again:
[[
      {{ Q [X ↦ a] }} X := a {{ Q }}
]]
    Is the following triple a valid instance of this rule?
[[
      {{ X < Y }} X := X + 1 {{ X+1 < Y }}
]]

    (A) Yes

    (B) No -/
/- INSTRUCTORS: a wrong one (actually an invalid triple), to see if
they are paying attention -/
-- /QUIZ

-- QUIZ
/- The assignment rule again:
[[
      {{ Q [X ↦ a] }} X := a {{ Q }}
]]
    Is the following triple a valid instance of this rule?
[[
      {{ X < Y }} X := X + 1 {{ X < Y+1 }}
]]

    (A) Yes

    (B) No -/
/- INSTRUCTORS: another wrong one — valid, but not an instance of the rule! -/
-- /QUIZ

-- QUIZ
/- The assignment rule again:
[[
      {{ Q [X ↦ a] }} X := a {{ Q }}
]]
    Is the following triple a valid instance of this rule?
[[
      {{ True }} X := 3 {{ X = 3 }}
]]

    (A) Yes

    (B) No -/
-- /QUIZ
/- INSTRUCTORS: Again, valid but not an instance of the rule.  This
leads into the discussion of the rule of consequence. -/
```
::::

## 귀결

때로는 호어 규칙에서 얻은 사전 조건과 사후 조건이 당면한 상황에서 우리가 원하는 것과 딱 맞지 않을 때가 있습니다. 논리적으로는 동치이지만 구문 형태가 달라서 증명하려는 목표와 단일화되지 않을 수도 있고, 실제로 우리가 필요로 하는 것보다 논리적으로 더 약하거나(사전 조건의 경우) 더 강할(사후 조건의 경우) 수도 있습니다.

:::slidebreak
:::

예를 들어

```display
{{(X = 3) [X ↦ 3]}} X := 3 {{X = 3}},
```

은 대입 규칙에서 곧바로 나오지만,

```display
{{True}} X := 3 {{X = 3}}
```

은 그렇지 않습니다. 이 삼중쌍은 타당하지만, `True`와 `(X = 3) [X ↦ 3]`이 구문적으로 같은 단언이 아니기 때문에 `hoare_asgn`의 인스턴스가 아닙니다.

하지만 두 단언은 논리적으로 _동치_이므로, 한 삼중쌍이 타당하다면 다른 삼중쌍도 당연히 타당해야 합니다. 이 관찰을 다음 규칙으로 포착할 수 있습니다.

```display +centered
{{P'}} c {{Q}}
    P ↞↠ P'
--------------
{{P}} c {{Q}}
```

:::slidebreak
:::

이 생각을 조금 더 밀고 나가 보면, 타당한 삼중쌍의 사전 조건을 강화하거나 사후 조건을 약화하면 언제나 또 다른 타당한 삼중쌍이 나온다는 것을 알 수 있습니다. 이 관찰은 두 가지 _귀결 규칙_으로 포착됩니다.

```display +centered
{{P'}} c {{Q}}
    P ↠ P'
--------------   (hoare_consequence_pre)
{{P}} c {{Q}}

{{P}} c {{Q'}}
   Q' ↠ Q
--------------   (hoare_consequence_post)
{{P}} c {{Q}}
```

:::slidebreak
:::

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

:::slidebreak
:::

예를 들어 첫 번째 귀결 규칙은 다음과 같이 사용할 수 있습니다.

```display
{{ True }} ↠
{{ (X = 1) [X ↦ 1] }}
  X := 1
{{ X = 1 }}
```

형식적으로는 이렇습니다.

:::instructors
BCP 20: Careful: this proof got messed up when I
tried it in class.
:::

```lean
theorem hoare_asgn_example1 :
    {{True}} X := 1 {{X = 1}} := by
  workinclass!
    apply hoare_consequence_pre (P' := {{ (X = 1) [X ↦ 1] }})
    · exact hoare_asgn
    · rw [assertImplies_def]
      intro st _
      simp
```

:::slidebreak
:::

이 규칙을 사용해 앞에서 언급한 예제도 증명할 수 있습니다.

```display
{{ X < 4 }} ↠
{{ (X < 5)[X ↦ X + 1] }}
  X := X + 1
{{ X < 5 }}
```

형식적으로는 이렇습니다.

```lean
theorem assertion_sub_example2 :
    {{X < 4}}
      X := X + 1
    {{X < 5}} := by
  workinclass!
    apply hoare_consequence_pre (P' := {{ (X < 5) [X ↦ X + 1] }})
    · exact hoare_asgn
    · rw [assertImplies_def]
      simp
      lia
```

:::slidebreak
:::

마지막으로, 사전 조건과 사후 조건을 모두 바꿀 수 있게 해 주는 통합 귀결 규칙은 다음과 같습니다.

```display +centered
{{P'}} c {{Q'}}
     P ↠ P'
    Q' ↠ Q
---------------   (hoare_consequence)
 {{P}} c {{Q}}
```

:::dev "Niklas Halonen (xhalo32)"
In the following proof, `(P' := P')` is not necessary, however it avoids
having a metavariable in the first goal.  Another option is to just write
`exact hoare_consequence_pre (hoare_consequence_post htriple hpost) hpre`.
:::

```lean
theorem hoare_consequence {P P' Q Q' : Assertion} {c : Com}
    (htriple : {{ P' }} c {{ Q' }}) (hpre : P ↠ P') (hpost : Q' ↠ Q) :
    {{ P }} c {{ Q }} := by
  apply hoare_consequence_pre (P' := P')
  · exact hoare_consequence_post htriple hpost
  · exact hpre
```

## 자동화

지금까지 호어 삼중쌍으로 해 본 증명 가운데 상당수는 _{volumeName "lf"}[]_의 _Automation_ 장에서 소개한 자동화 기법을 사용해 간소화할 수 있습니다.

{tactic}`simp`는 우리가 넘겨주는 보조정리라면 무엇이든 사용해 재작성한다는 것을 떠올려 봅시다. 이 장에서 그 의미를 거듭 드러내야 했던 정의들, 즉 {name}`ValidHoareTriple`, {name}`AssertImplies`, {name}`Assertion.subst`에는 각각 그 정의를 등식으로 다시 진술하는 특성화 보조정리({name}`validHoareTriple_def`, {name}`assertImplies_def`, {name}`Assertion.subst_def`)가 딸려 있습니다. 이 보조정리들을 {tactic}`simp`에 넘겨주면 정의된 개념이 나타나는 곳마다 그 의미로 바꿔 줍니다. 아래에서는 이것을 명시적으로 해 보겠습니다(그리고 곧 이 방법을 우리만의 택틱으로 묶어 보겠습니다).

::::full
아래에 다시 적은 {name}`hoare_consequence_pre`의 증명은 자동화를 쓰기에 안성맞춤인 곳으로 보입니다. 하는 일이라고는 특성화 보조정리로 재작성하기, {tactic}`intro`, {tactic}`apply`뿐이기 때문입니다. ({tactic}`exact`도 사용하지만, 이것은 그저 가설을 적용하는 것일 뿐입니다.)
::::

:::slidebreak
:::

::::terse
Here's a good candidate for automation:
::::

```recall
theorem hoare_consequence_pre {P P' Q : Assertion} {c : Com}
    (hhoare : {{ P' }} c {{ Q }}) (himp : P ↠ P') :
    {{ P }} c {{ Q }} := by
  rw [validHoareTriple_def] at hhoare ⊢
  intro st st' heval hpre
  apply hhoare heval
  rw [assertImplies_def] at himp
  exact himp _ hpre
```

:::slidebreak
:::

{name}`AssertImplies`에는 `irreducible` 표시가 붙어 있지 않고 {name}`assertImplies_def`는 정의상 동등성에 의한 증명이므로, `rw [assertImplies_def] at himp`를 건너뛰고 `P ↠ P'`를 함의처럼 곧바로 사용할 수 있습니다.

:::dev "Niklas Halonen (xhalo32)"
This needs a better explanation of when it's okay to use definitions
without using their characterizing lemmas.
:::

```lean
theorem hoare_consequence_pre' {P P' Q : Assertion} {c : Com}
    (hhoare : {{ P' }} c {{ Q }}) (himp : P ↠ P') :
    {{ P }} c {{ Q }} := by
  rw [validHoareTriple_def] at hhoare ⊢
  intro st st' heval hpre
  apply hhoare heval
  exact himp _ hpre
```

이제부터는 보통 {name}`assertImplies_def`로 명시적으로 재작성하지 않겠습니다.

{tactic}`rw`와 {tactic}`intro` 다음에 남은 단계는 가설을 목표에(그리고 가설끼리 서로) 적용하는 것뿐이므로, 나머지 증명은 {tactic}`apply_rules`라는 택틱 하나로 압축할 수 있습니다. {tactic}`apply_rules`는 지역 가설 외에도 `rfl`과 `trivial`을 자동으로 시도하며, `apply_rules [l₁, l₂, …]`라고 쓰면 주어진 보조정리들도 추가로 시도합니다.

```lean
theorem hoare_consequence_pre'' {P P' Q : Assertion} {c : Com}
    (hhoare : {{ P' }} c {{ Q }}) (himp : P ↠ P') :
    {{ P }} c {{ Q }} := by
  rw [validHoareTriple_def] at hhoare ⊢
  intro st st' heval hpre
  apply_rules
```

:::slidebreak
:::

{name}`hoare_consequence_post`에도 같은 요령이 통합니다.

```lean
theorem hoare_consequence_post' {P Q Q' : Assertion} {c : Com}
    (hhoare : {{ P }} c {{ Q' }}) (himp : Q' ↠ Q) :
    {{ P }} c {{ Q }} := by
  rw [validHoareTriple_def] at hhoare ⊢
  intro st st' heval hpre
  apply_rules
```

:::slidebreak
:::

앞에서 귀결 규칙을 사용하는 예로 들었던 {name}`hoare_asgn_example1`에서도 `P'` 자리를 메타변수로 남겨 둘 수 있습니다.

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

:::slidebreak
:::

이 증명의 마지막 불릿도 자동화할 만한 후보로 보입니다.

```lean
theorem hoare_asgn_example1'' :
    {{True}} X := 1 {{X = 1}} := by
  apply hoare_consequence_pre
  · exact hoare_asgn
  · simp [assertImplies_def]
```

이제 꽤 멋진 증명 스크립트가 되었습니다. 사용해야 할 호어 규칙만 지정하고, 나머지 저수준 세부 사항은 Lean이 알아서 처리하도록 맡깁니다.

::::full
이쯤 되면, 호어 규칙 자체까지 아는 좀 더 야심 찬 택틱으로 증명 _전체_를 자동화할 수도 있겠다는 것이 눈에 들어올 것입니다. 이 장에서는 호어 규칙이 언제, 어떻게 사용되는지 더 잘 이해하기 위해 그런 택틱을 만들지 않겠습니다. 다음 장인 _Hoare2_에서 호어 삼중쌍의 증명 전체를 자동화하는 방법을 더 깊이 살펴봅니다.
::::

:::slidebreak
:::

앞에서 귀결 규칙을 사용했던 또 다른 예인 {name}`assertion_sub_example2`는 자동화하려면 조금 더 손이 갑니다. {tactic}`simp`는 마지막 불릿의 단언 함의를 단순화하기는 하지만 끝내지는 못합니다. 남은 목표가 산술이라서 {tactic}`lia`가 필요하기 때문입니다.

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

:::slidebreak
:::

그 불릿과 예제 1의 불릿을 모두 처리하는 택틱을 직접 만들어 봅시다. `macro` 선언은 미리 짜 둔 일련의 택틱에 이름을 붙여 줍니다.

:::dev "Niklas Halonen (xhalo32)"
It's unfortunate that `simp` on its own wouldn't reduce `X == Y` to
`false`, since `X, Y, Z, W` are plain `def`s in Imp; `assertion_auto`
relies on `+decide` for this.  Note that `Ident` is an `abbrev`.  Making it
an `implicit_reducible` def breaks `lia` for some reason and doesn't resolve
the issue.
```
@[implicit_reducible]
def Ident := String
deriving BEq, ReflBEq, LawfulBEq, DecidableEq
```
:::

```lean
macro "assertion_auto" : tactic =>
  `(tactic| focus
      (simp +decide
          [assertImplies_def, assertIff_def, validHoareTriple_def,
            Assertion.subst_def] at *
        <;> lia))
```

:::slidebreak
:::

```lean
theorem assertion_sub_example2'' :
    {{X < 4}}
      X := X + 1
    {{X < 5}} := by
  apply hoare_consequence_pre
  · exact hoare_asgn
  · assertion_auto
```

:::slidebreak
:::

```lean
theorem hoare_asgn_example1''' :
    {{True}} X := 1 {{X = 1}} := by
  apply hoare_consequence_pre
  · exact hoare_asgn
  · assertion_auto
```

:::slidebreak
:::

이번에도 꽤 멋진 증명 스크립트가 되었습니다. 단언에 관한 증명의 저수준 세부 사항이 모두 자동으로 처리되었습니다. 물론 {tactic}`assertion_auto`가 단언에 대해 우리가 알고 싶어 할 만한 모든 것을 증명할 수 있는 것은 아닙니다. 여기에 마법은 없습니다! 하지만 꽤 쓸 만합니다.

::::::full
:::::exercise (rating := 2) (name := "hoare_asgn_examples_2")
다음 삼중쌍들을 증명하세요. 위의 예제들을 따라 증명 스크립트가 깔끔하게 자동화되도록 해 보세요.

```lean
theorem assertion_sub_ex1' :
    {{ X ≤ 5 }}
      X := 2 * X
    {{ X ≤ 10 }} := by
  solution!
    apply hoare_consequence_pre
    · exact hoare_asgn
    · assertion_auto

theorem assertion_sub_ex2' :
    {{ 0 ≤ 3 ∧ 3 ≤ 5 }}
      X := 3
    {{ 0 ≤ X ∧ X ≤ 5 }} := by
  solution!
    apply hoare_consequence_pre
    · exact hoare_asgn
    · assertion_auto
```

:::gradeTheorem 1 assertion_sub_ex1' assertion_sub_ex2'
:::
:::::

:::dev PotentialImprovement
```
Note here about equivalent preconditions
[[
      {{ X + 1 ≤ 5 }}  X := X + 1  {{ X ≤ 5 }}

      {{ 3 = 3 }}  X := 3  {{ X = 3 }}

      {{ 0 ≤ 3 ∧ 3 ≤ 5 }}  X := 3  {{ 0 ≤ X ∧ X ≤ 5 }}
]]
```
:::
::::::

## 순차 실행 + 대입

다음은 순차 실행과 대입이 모두 들어 있는 프로그램의 예입니다. {name}`hoare_seq`를 {name}`hoare_consequence_pre` 및 {tactic}`apply`의 메타변수와 함께 사용하는 방식에 주목하세요.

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

:::slidebreak
:::

비형식적으로는, 순차 실행 규칙을 사용한 증명을 중간 단언 `Q`를 `c₁`과 `c₂` 사이에 적은 "장식된 프로그램"으로 나타내면 보기 좋습니다.

```display
         {{ a = n }}
X := a
         {{ X = n }};    <--- Q에 대한 장식
skip
         {{ X = n }}
```

장식된 프로그램이라는 아이디어는 다음 장에서 훨씬 더 자세히 다시 다룹니다.

::::::full
:::::exercise (rating := 2) (name := "hoare_asgn_example4")
다음 "장식된 프로그램"을 형식적 증명으로 옮기세요.

```display
               {{ True }} ↠
               {{ 1 = 1 }}
X := 1
               {{ X = 1 }} ↠
               {{ X = 1 ∧ 2 = 2 }};
Y := 2
               {{ X = 1 ∧ Y = 2 }}
```

"`↠`" 장식이 쓰인 곳에 주목하세요. 각 장식은 {name}`hoare_consequence_pre`를 사용하는 곳을 표시합니다.

시작을 돕기 위해, `X = 1`을 중간 단언으로 명시적으로 지정해 {name}`hoare_seq`를 적용하는 부분을 미리 넣어 두었습니다.

```lean
theorem hoare_asgn_example4 :
    {{ True }}
      X := 1;
      Y := 2
    {{ X = 1 ∧ Y = 2 }} := by
  apply hoare_seq (Q := {{ X = 1 }})
  · -- seq의 오른쪽 부분
    solution!
      apply hoare_consequence_pre
      · exact hoare_asgn
      · assertion_auto
  · -- seq의 왼쪽 부분
    solution!
      apply hoare_consequence_pre
      · exact hoare_asgn
      · assertion_auto
```

:::gradeTheorem 2 hoare_asgn_example4
:::
:::::

:::::exercise (rating := 3) (name := "swap_exercise") (manual := true)
`X`와 `Y`의 값을 맞바꾸는 Imp 프로그램 `c`를 작성하고, 그 프로그램이 다음 명세를 만족함을 보이세요.

```display
{{X ≤ Y}} c {{Y ≤ X}}
```

증명에서 `rw [validHoareTriple_def]`를 사용할 필요가 없어야 합니다.

힌트:
   - Imp 명령은 `imp { … }` 괄호로 감싸야 한다는 점을 기억하세요.
   - 대입 규칙은 사후 조건에서 사전 조건 쪽으로, "뒤에서 앞으로" 적용할 때 가장 잘 통한다는 점을 기억하세요. 그러니 증명은 프로그램의 끝에서 시작해 처음 쪽으로 거슬러 올라가는 것이 좋습니다.
   - {tactic}`apply`는 여러분의 친구라는 점을 기억하세요.

:::dev PotentialImprovement
One of the OPLSS students noticed that it is quite
confusing to try to write out the decorated program version of this
proof.
:::

:::dev
```
HIDE: CH: Here goes:
[[
  {{ X ≤ Y }}
    Z := X
            {{ Z ≤ Y }};
    X := Y
            {{ Z ≤ X }};
    Y := Z
  {{ Y ≤ X }}
]]
   The _only_ catch is that one needs to do it backwards, since that's
   how the hoare_asgn rule is defined.
   Maybe move this decorated program to the decorated programs
   section, since it's a good warm-up exercise.
```
:::

```lean
def swapProgram : Com := solution!(imp { Z := X; X := Y; Y := Z })

theorem swap_exercise :
    {{X ≤ Y}}
      swapProgram
    {{Y ≤ X}} := by
  solution!
    rw [swapProgram]
    apply hoare_seq
    · apply hoare_seq
      · exact hoare_asgn
      · exact hoare_asgn
    · apply hoare_consequence_pre
      · exact hoare_asgn
      · assertion_auto
```

:::grade
```
GRADE_MANUAL 3: swap_exercise
```
:::
:::::

:::::exercise (rating := 4) (name := "invalid_triple") (level := Advanced)
:::dev "Michael Clarkson (clarksmr)" PotentialImprovement (year := 2020)
should this be 3 or 4 stars?
:::

:::dev "Benjamin Pierce (bcpierce00)" PotentialImprovement (year := 2020)
We got a LOT of questions about this problem this
year — many students clearly find it puzzling.  I added the
extended hint below to try to help.
:::

다음 삼중쌍이

```display
{{ a = n }} X := 3; Y := a {{ Y = n }}
```

`a`와 `n`을 어떻게 고르느냐에 따라서는 타당한 호어 삼중쌍이 아닐 수 있음을 보이세요.

개념적 힌트: 이 삼중쌍이 타당하지 않게 되는 특정한 `a`와 `n`을 만들어 낸 다음, 그것을 사용해 증명을 완성하세요.

기술적 힌트: 아래의 가설 `h`는 `∀ a n, ...`로 시작합니다. 이 가설을 여러분이 만들어 낸 특정한 `a`와 `n`으로 인스턴스화하고 싶을 것입니다. {tactic}`have`와 {tactic}`apply`로 그렇게 할 수도 있지만, (_{volumeName "lf"}[]_의 _Tactics_ 장에서 배웠듯이) Lean에는 더 쉬운 택틱인 {tactic}`specialize`가 있다는 것을 기억할지도 모르겠습니다. 다음과 같이 적으면

```display
specialize h your_a your_n
```

이 가설이 `your_a`와 `your_n`으로 인스턴스화됩니다.

`a`와 `n`을 골랐다면 다음과 같이 진행하세요.
 - 주어진 호어 삼중쌍이 타당하다는 (가정된) 사실을 이용해, `Y`가 어떤 값 `y1`을 갖는 상태 `st'`을 유도하세요.
 - 평가 규칙(`EvalR.seq`와 `EvalR.asgn`)을 사용해, 같은 최종 상태 `st'`에서 `Y`가 _다른_ 값 `y2`를 가진다는 것을 보이세요.
 - `y1`과 `y2`는 둘 다 `st'[Y]`와 같으므로 서로 같습니다. 하지만 우리는 둘이 서로 다르도록 골랐으므로 이것은 모순이고, 이로써 증명이 끝납니다.

```lean
theorem invalid_triple : ¬ ∀ (a : Aexp) (n : Nat),
    {{ a = n }}
      X := 3; Y := a
    {{ Y = n }} := by
  intro h
  simp only [validHoareTriple_def] at h
  solution!
    specialize h (aexp { X }) 2 (st := {X ↦ 2})
      (st' := {Y ↦ 3, X ↦ 3, X ↦ 2}) ?_
    · apply EvalR.seq
      · apply EvalR.asgn (by rfl)
      · apply EvalR.asgn (by rfl)
    assertion_auto
```

:::gradeTheorem 4 invalid_triple
:::
:::::

::::::

## 조건문

조건 명령에 대해 추론하려면 어떤 규칙이 필요할까요?

분명히, 어느 분기를 실행한 뒤에도 같은 단언 `Q`가 성립한다면 조건문 전체를 실행한 뒤에도 그 단언이 성립합니다. 그래서 다음과 같이 적고 싶어질 수도 있습니다.

```display +centered
        {{P}} c₁ {{Q}}
        {{P}} c₂ {{Q}}
--------------------------------
{{P}} if b then c₁ else c₂ {{Q}}
```

:::slidebreak
:::

하지만 이 규칙은 꽤 약합니다. 예를 들어 이 규칙으로는

```display
{{ True }}
  if X = 0
    then Y := 2
    else Y := X + 1
  end
{{ X ≤ Y }}
```

을 보일 수 없습니다. 이 규칙은 "then" 분기와 "else" 분기에서 대입이 일어나는 상태에 대해 충분한 정보를 주지 않기 때문입니다.

::::full
다행히 우리는 좀 더 정확하게 말할 수 있습니다. "then" 분기에서는 불리언 식 `b`가 {name}`true`로 평가된다는 것을 알고, "else" 분기에서는 {name}`false`로 평가된다는 것을 압니다. 이 정보를 규칙의 전제에서 사용할 수 있게 하면, `c₁`과 `c₂`의 동작(즉, 이 명령들이 사후 조건 `Q`를 성립시키는 이유)에 대해 추론할 때 활용할 정보가 더 많아집니다.
::::

:::slidebreak
:::

::::terse
Better:
::::

```display +centered
        {{P ∧   b}} c₁ {{Q}}
        {{P ∧ ¬ b}} c₂ {{Q}}
------------------------------------  (hoare_if)
{{P}} if b then c₁ else c₂ end {{Q}}
```

:::slidebreak
:::

::::full
이 규칙을 형식적으로 해석하려면 약간의 작업이 필요합니다. 엄밀히 말하면, 우리가 적은 단언 `P ∧ b`는 단언과 불리언 식의 논리곱입니다. 즉, 타입 검사를 통과하지 못합니다. 이를 바로잡으려면 임의의 {name}`Bexp` `b`를 단언으로 형식적으로 "끌어올리는" 방법이 필요합니다. `{{ }}` 괄호 안에서 불리언 식 `b`는 "(주어진 상태에서) 불리언 식 `b`가 {name}`true`로 평가된다"라는 단언, 즉 `fun st => b.eval st = true`를 나타냅니다.
::::

::::terse
To make this formal, we need a way of formally "lifting"
any {name}`Bexp` `b` to an assertion.

Inside `{{ }}`, a boolean expression `b` stands for the assertion "the
boolean expression `b` evaluates to {name}`true`."
::::

:::dev "Niklas Halonen (xhalo32)"
I have removed `bassertion` as it's an unnecessary abstraction and only
adds overhead for the reader.
:::

:::slidebreak
:::

이제 조건문에 대한 호어 증명 규칙을 형식화하고 그것이 올바름을 증명할 수 있습니다.

```lean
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
```

### 예제

::::full
다음은 이 규칙을 도입하는 동기로 썼던 프로그램이 우리가 원하던 명세를 만족한다는 형식적 증명입니다.
::::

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

::::full
조금 더 줄일 수도 있습니다. Lean이 어떤 타입의 항을 기대하는 곳이라면 어디서든 그 자리에 `(by <tactics>)`라고 쓸 수 있다는 것을 떠올려 봅시다. 그러면 그 택틱들이 곧바로 실행되고, 택틱들이 만들어 낸 증명이 그 항으로 끼워 넣어집니다. 여기서는 {name}`hoare_consequence_pre`를 `apply`한 뒤 그 목표를 나중에 별도의 불릿에서 해결하는 대신, 이 방법을 사용해 {name}`hoare_consequence_pre`의 두 번째 인자인 함의 `P ↠ P'`를 호출하는 자리에서 곧바로 넘겨줍니다.
::::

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

::::::full
:::::exercise (rating := 2) (name := "if_minus_plus")
{name}`hoare_if`를 사용해 아래 정리를 증명하세요. {name}`ValidHoareTriple`은 펼치지 마세요(즉, `validHoareTriple_def`를 사용하지 마세요). 앞에서 정의한 {tactic}`assertion_auto` 택틱이 유용할 수 있습니다.

```lean
theorem if_minus_plus :
    {{True}}
      if (X ≤ Y) {
        Z := Y - X
      } else {
        Y := X + Z
      }
    {{Y = X + Z}} := by
  solution!
    apply hoare_if <;>
      apply hoare_consequence_pre hoare_asgn (by assertion_auto)
```

:::gradeTheorem 2 if_minus_plus
:::
:::::

::::::

### 연습문제: 한쪽 조건문

:::suppressPreviousHeaderWhenTerse
:::

:::dev
HIDE: Question from 2012, Midterm 2. One-sided conditionals.
:::

::::::full
이 연습문제에서는 `if1 (b) { c }` 형태의 "한쪽 조건문(one-sided conditional)"으로 Imp를 확장하는 것을 생각해 봅니다. 여기서 `b`는 불리언 식이고 `c`는 명령입니다. `b`가 `true`로 평가되면 명령 `c`가 평가됩니다. `b`가 `false`로 평가되면 `if1 (b) { c }`는 아무것도 하지 않습니다.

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

:::instructors
We simply extend `imp_com` in the `If1` namespace with the `if1` syntax
rather than defining a new syntax category.  This means we need to redefine
the `macro_rules` with the new `Com` (a copy of the template `imp` macro
from Imp, plus one case).
:::

새 `if1` 명령을 파싱할 수 있도록 `imp { }` 표기법도 확장해야 합니다.

::::details "표기법 구현: 명령, 매크로 규칙"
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
::::

:::ignore
```lean -show
/-- info: imp {if1 (X = 0) {X := 1} } : Com -/
#guard_msgs in
#check imp { if1 (X = 0) { X := 1 } }
```
:::

:::::exercise (rating := 2) (name := "if1_ceval")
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
-- SOLUTION
  | if1True {st st' : State} {b : Bexp} {c : Com}
      (hb : b.eval st = true) (hc : EvalR c st st') :
      EvalR (imp {if1 (b) {c} }) st st'
  | if1False {st : State} {b : Bexp} {c : Com}
      (hb : b.eval st = false) :
      EvalR (imp {if1 (b) {c} }) st st
-- END SOLUTION

instance : HasEval Com State State where
  Eval := Com.EvalR

@[simp]
theorem Com.evalR_eq {c : Com} {st st' : State} :
    EvalR c st st' ↔ st =[ c ]=> st' := by rfl

attribute [app_delab Com.EvalR] HasEval.Delab.delabEvalR
```

:::autogradedHole Com.EvalR
:::

규칙을 올바르게 정의했다면, 다음 단위 테스트들은 새로 만든 규칙을 적용하는 것만으로(불리언 부수 조건에는 `rfl`을 더해) 증명할 수 있어야 합니다.

```lean
theorem if1true_test :
    ∅ =[ if1 (X = 0) { X := 1 } ]=> {X ↦ 1} := by
  solution!
    apply Com.EvalR.if1True
    · rfl
    · apply Com.EvalR.asgn
      · rfl

theorem if1false_test :
    {X ↦ 2} =[ if1 (X = 0) { X := 1 } ]=> {X ↦ 2} := by
  solution!
    apply Com.EvalR.if1False
    · rfl
```

:::gradeTheorem 1 if1true_test if1false_test
:::
:::::

이제 갱신된 {name}`Com` 타입을 사용하도록 호어 삼중쌍의 정의를 다시 적어야 합니다. `{{ P }} c {{ Q }}` 표기법 자체는 범용이라서 새 {name}`HasTriple` 인스턴스 하나만 있으면 됩니다.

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

:::ignore
```lean -show
/-- info: {{True}} if1 (X = 0) {skip} {{True}} : Prop -/
#guard_msgs in
#check ({{ True }} if1 (X = 0) { skip } {{ True }})
```
:::

:::::exercise (rating := 2) (name := "hoare_if1") (manual := true)
`if1`에 대한 호어 논리 증명 규칙을 고안하세요. 여러분의 규칙이 타당함을 보이는 `hoare_if1`이라는 이름의 정리를 진술하고 증명하세요. `hoare_if`를 참고하세요. _완전한_ 규칙, 즉 가능한 한 많은 한쪽 조건문의 정확성을 증명하는 데 쓸 수 있는 규칙을 고안해 보세요. 또한 규칙을 _조합적으로_ 유지하도록 해 보세요. 즉, 전제에 나타나는 Imp 명령은 모두 구문적으로 결론에 있는 명령의 일부여야 합니다.

힌트: Lean이 규칙의 일부를 단언으로 파싱하게 하는 데 어려움을 겪는다면, 그 부분을 `{{ … }}` 괄호로 감싸 보세요(`↠`의 인자일 때는 소괄호로도 감싸세요). 예를 들어 `P ∧ ¬ b`를 단언으로 읽히게 하려면 `({{ P ∧ ¬ b }})`라고 적습니다.

```lean
-- SOLUTION
theorem hoare_if1 {b : Bexp} {c : Com} {P Q : Assertion}
    (htrue : {{ P ∧ b }} c {{ Q }})
    (hfalse : ({{ P ∧ ¬ b }}) ↠ Q) :
    {{ P }} if1 (b) { c } {{ Q }} := by
  rw [validHoareTriple_def] at htrue ⊢
  intro st st' heval hpre
  inversion heval with
  | if1True hb hc =>
    exact htrue hc ⟨hpre, hb⟩
  | if1False hb =>
    apply hfalse
    simp [hpre, hb]
-- END SOLUTION
```

예를 들어(`hoare_if1_good`), 여러분의 규칙은 다음 호어 삼중쌍이 타당함을 보일 수 있을 만큼 강해야 합니다.

```display
{{ X + Y = Z }}
if1 (Y ≠ 0) {
  X := X + Y
}
{{ X = Z }}
```

:::grade
```
GRADE_MANUAL 2: hoare_if1
```
:::
:::::

다음 연습문제를 풀기 전에, (사전 조건에 대한) 귀결 규칙과 대입 규칙을 새 {name}`Com` 타입에 맞게 다시 진술해야 합니다.

```lean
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
```

:::::exercise (rating := 2) (name := "hoare_if1_good")
여러분의 `if1` 규칙을 사용해 다음 (타당한) 호어 삼중쌍을 증명하세요.

힌트: 이번에도 {tactic}`assertion_auto`를 쓰면 완전히 자동화된 증명에 거의 다 다가갈 수 있지만, 끝까지 가지는 못합니다. 나머지는 손으로 마무리해도 되고, 택틱을 더 손봐도 됩니다.

힌트: 최상위 {name}`Com`의 명령과 이 네임스페이스의 명령을 단일화하지 못했다는 메시지가 보인다면, 아마도 이 연습문제보다 앞에 나온 정의나 정리(예를 들어 {name}`hoare_skip`)를 `if1`이 추가된 새 버전의 Imp에 대해 다시 증명하지 않은 채 사용하고 있다는 뜻일 것입니다.

```lean
theorem hoare_if1_good :
    {{ X + Y = Z }}
      if1 (Y ≠ 0) {
        X := X + Y
      }
    {{ X = Z }} := by
  solution!
    apply hoare_if1
    · apply hoare_consequence_pre
      · exact hoare_asgn
      · assertion_auto
    · assertion_auto
```
:::gradeTheorem 2 hoare_if1_good
:::
:::::

```lean
end If1
```
::::::

## While 루프

`while` 루프에 대한 호어 규칙은 _명령 불변식_(command invariant), 또는 그냥 _불변식_이라는 아이디어에 바탕을 둡니다. 명령 불변식이란 명령을 실행하기 전에 참이라고 가정하면 실행한 뒤에도 참임이 보장되는 단언입니다.

즉, 단언 `P`가 `c`의 명령 불변식이라는 것은 다음이

```display
{{P}} c {{P}}
```

성립한다는 뜻입니다. 명령 불변식은 `c`를 실행하는 도중에는 일시적으로 거짓이 될 수 있지만, `c`가 끝날 때까지는 다시 참으로 회복되어야 한다는 점에 유의하세요.

::::full
`while` 규칙의 첫 번째 시도로 다음과 같은 규칙을 생각해 볼 수 있습니다.

```display +centered
       {{P}} c {{P}}
---------------------------
{{P}} while b do c end {{P}}
```

이 규칙은 타당합니다. 전제가 요구하는 대로 `P`가 `c`의 명령 불변식이라면, 루프 본문이 몇 번 실행되든 루프가 마침내 끝났을 때 `P`는 참일 것입니다.

하지만 이 규칙은 결정적인 정보 두 가지를 빠뜨리고 있습니다. 첫째, 루프는 `b`가 거짓이 될 때 종료합니다. 따라서 결론의 사후 조건을 강화할 수 있습니다.

```display +centered
          {{P}} c {{P}}
---------------------------------
{{P}} while b do c end {{P ∧ ¬b}}
```

둘째, 루프 본문은 `b`가 참일 때만 실행됩니다. 따라서 전제의 사전 조건도 강화할 수 있습니다.

```display +centered
        {{P ∧ b}} c {{P}}
--------------------------------- (hoare_while)
{{P}} while b do c end {{P ∧ ¬b}}
```
::::

:::slidebreak
:::

::::terse
The Hoare while rule combines the idea of a command invariant with
information about when guard `b` does or does not hold.

```display +centered
        {{P ∧ b}} c {{P}}
--------------------------------- (hoare_while)
{{P}} while b do c end {{P ∧ ¬b}}
```
::::

::::full
이것이 호어 `while` 규칙입니다. 이 규칙이 `skip`과 조건문의 측면을 어떻게 결합하는지 눈여겨보세요.

- 루프 본문이 한 번도 실행되지 않는다면, 사전 조건이 그대로 살아남아 사후 조건(의 일부)이 된다는 점에서 이 규칙은 `skip`과 비슷합니다.

- 조건문과 마찬가지로, 하위 명령에 진입할 때 루프 조건 `b`가 성립한다고 가정할 수 있습니다.
::::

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

:::slidebreak
:::

:::dev "Benjamin Pierce (bcpierce00)" BeforeNextRelease (year := 2021)
This definition / discussion could be clearer.
:::

:::dev "Benjamin Pierce (bcpierce00)" BeforeNextRelease (year := 2023)
```
Maja says: The wording of "we will never enter the
loop" could definitely be improved. As is, it suggests a situation
where the loop condition itself can never be satisfied. I suspect that
a previous draft included a discussion that explicitly placed {{ P }}
before the while, perhaps along the lines of "a loop invariant P of
[while b do c end] is also an invariant of [while b do c end]" (which
is, FWIW, a (somewhat obtuse) way of stating a weaker variant of
hoare_while, without the ¬b in the postcondition). Combined with the
fact that it is supposed to justify a somewhat surprising and
unexpected fact — [X = 0] is not what I would intuitively consider an
invariant of this loop — this sentence ends up being quite confusing.
I only understood it when I came back to find this excerpt.
```
:::

`P`를 `while b do c end`의 _루프 불변식_이라고 부르는 것은 다음이

```display
{{P ∧ b}} c {{P}}
```

타당한 호어 삼중쌍일 때입니다.

이는 루프 본문이 실행될 때마다 루프 본문이 끝나는 시점에 `P`가 참이 된다는 뜻입니다. `P`가 `b`와 모순된다면 사전 조건이 거짓이므로 이것은 자명하게 성립합니다.

예를 들어 `X = 0`은 다음 프로그램의 루프 불변식입니다.

```display
while X = 2 do X := 1 end
```

이 프로그램은 결코 루프에 진입하지 않기 때문입니다.

::::quiz
다음 단언은

```display
Y = 0
```

아래 프로그램의 루프 불변식입니까?

```display
while X < 100 do X := X + 1 end
```

(A) 예

(B) 아니요

:::quizSolution
예.
:::
::::

::::quiz
다음 단언은

```display
X = 0
```

아래 프로그램의 루프 불변식입니까?

```display
while X < 100 do X := X + 1 end
```

(A) 예

(B) 아니요

:::quizSolution
아니요.
:::
::::

::::quiz
다음 단언은

```display
X < Y
```

아래 프로그램의 루프 불변식입니까?

```display
while true do X := X + 1; Y := Y + 1 end
```

(A) 예

(B) 아니요

:::quizSolution
예.
:::
::::

::::quiz
다음 단언은

```display
X = Y + Z
```

아래 프로그램의 루프 불변식입니까?

```display
while Y > 10 do Y := Y - 1; Z := Z + 1 end
```

(A) 예

(B) 아니요

:::quizSolution
예.
:::
::::

:::dev BeforeNextRelease
This last quiz should be turned into a discussion in the
text, at least in the full version — indeed, maybe all these
should be turned into a long discussion of what it means to be a
loop invariant — I think that would be pretty helpful.
:::

::::full
다음 프로그램은

```display
while Y > 10 do Y := Y - 1; Z := Z + 1 end
```

흥미로운 루프 불변식을 가집니다.

```display
X = Y + Z
```

이 불변식은 루프 조건과 모순되지 않지만, 다음 명령의 명령 불변식도 아니라는 점에 유의하세요.

```display
Y := Y - 1; Z := Z + 1
```

X = 5, Y = 0, Z = 5일 때 이 명령을 실행하면 Y + Z가 6이 되기 때문입니다. 루프 조건 `Y > 10`이 이런 일이 일어나지 않도록 보장합니다. 다음 장에서 이런 루프 불변식을 많이 보게 될 것입니다.
::::

::::hide
```
/- For now, you have to accept on faith that the [hoare_while] rule
is "powerful enough". It can be shown that the proof rules we
develop here for Hoare logic are _complete_, in the sense that any
valid Hoare triple can be proved simply by application of these
theorems and an oracle for the underlying logic. In particular,
given any while loop and a valid Hoare triple for it, it is always
possible to find a loop invariant [P] that leads to the proof.

We are not going to prove completeness formally here, but the
exercises below should get you comfortable with identifying
loop invariants in practice. -/

/- Mukund: Possible motivation for [hoare_while]? -/

/- CH: Maybe the [while] could indeed be explained better, but ...
The examples you propose here are one order or magnitude more
complex than any of the examples considered in this whole file,
and they use language features that are beyond the scope of this
course (arrays). Also, you don't explain at all how to come up
with loop invariants, you just take extremely complicated
invariants out of the hat. Finally, this whole discussion about
loop invariants better belongs to the decorated programs section
where loop invariants are first used. -/

/- Let's look at the pseudo-code for two common procedures in
    introductory algorithms courses: insertion sort, and Euclid's GCD
    finding algorithm.

    Given: An array of n integers a[1...n].
    To calculate: Return an array A[1...n], containing the elements
      of a in sorted order.
    Do:
      Copy array a into A.
      Initialize i := 0.
      While i < n,
        Let j := i.
        While j > 0,
          Compare A[j] and A[j + 1].
          Swap if A[j] > A[j + 1].
        end
      end.

    Consider the following claim made of insertion sort. Always, just
    before the condition [i < n] is evaluated in the outer while loop,
    the following conditions hold:

    1. The elements A[1...i] are in sorted order.
    2. A[1...i] are a permutation of the elements a[1...i].
    3. The elements A[(i + 1)...n] are each equal to the elements of
       a[(i + 1)...n].
    4. i ≤ n.

    Observe that these conditions hold the first time the loop condition
    is evaluated. Also, if they hold before the loop body is evaluated,
    then they should hold afterwards. Thus, the conditions form a
    _loop invariant_.

    But why are they helpful? We now know that they hold after any finite
    number of iterations of the loop. In particular, they hold when
    (and if) the loop terminates. What happens then? Since the loop has
    terminated, we know that [i < n], and so [i = n]. Substituting n
    for i, we get that A[1...n] are a permutation of a[1...n], and in
    sorted order. And thus, (if insertion sort terminates), it is correct.

    Given: Two positive integers, a and b.
    To find: gcd(a, b)
    Do:
      Let A := a, B := b.
      If A = 0, return B.
      While B ~= 0,
        If A > B,
          A := A - B
        else
          B := B - A
        fi
      end
      Return A.

    We make the claim, just before the evaluation of the loop condition,
    the following condition always holds: "gcd(A, B) = gcd(a, b)".

    It is true at the beginning, and if they hold before executing the
    loop body, then they hold afterwards as well.

    This loop invariant allows us to prove the correctness of the algorithm:
    when the loop terminates, we know that gcd(A, B) = gcd(a, b), and that
    B = 0. But for all x, gcd(x, 0) = x, and so gcd(A, B) = gcd(A, 0) = A.
    Thus, A = gcd(a, b).

    In both cases, we did not answer the question: "Does this procedure
    always terminate?" But partial correctness is also a feature of Hoare
    logic — we assume [st =[ c ]=> st'] before checking whether [st']
    satisfies the postcondition.

    The purpose of these two (extremely) informal proofs was to
    convince you that loop invariants are a common design pattern while
    proving the correctness of programs.

    We try to abstract this pattern into a Hoare rule.

    1. The loop invariant is itself an assertion [P]. Since it must
       hold at the beginning, [P] must be the precondition of the
       Hoare triple.
    2. The loop invariant is preserved by the loop body, but at termination,
       we know something more: recall how we finished the
       gcd-correctness proof — "when the loop terminates, ..., and
       that B = 0. ..." Thus, the post-condition is [P ∧ ¬ b], where
       [b] is the loop condition.
    3. What do we demand of the loop body [c]? [{{ P }} c {{ P }}]
       might be a good first guess, since we want [P] to be
       invariant after [c]. But remember that we asserted [P] before evaluating
       the loop condition, and so we know that [b] must have
       evaluated to true. Thus, we want the loop body to satisfy
       the Hoare triple: [{{ P ∧ b }} c {{ P }}].

    Putting these together, we get the Hoare proof rule for while:

[[[
               {{P ∧ b}} c {{P}}
        ----------------------------------  (hoare_while)
        {{P}} while b do c end {{P ∧ ¬ b}}
]]] -/
```
::::

:::dev "Benjamin Pierce (bcpierce00)" BeforeNextRelease (year := 2021)
What is this example doing here?? Needs some text.
:::

::::full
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
::::

:::dev
```
HIDE: CJC: Maybe also a good place to talk about the structure of
our logic - that we've set up the hoare_* lemmas and they are all
the reasoning about Hoare triples that they should have to use (in
both formal or informal proofs)?  Probably should talk about this
somewhere or else we'll get back lots of proofs that unfold
ValidHoareTriple and reason at a low level everywhere.

BCP 21: I think we do this now?
```
:::

:::dev PotentialImprovement
Next year, these should be moved up to the section on
valid Hoare triples and proved directly there (using, in the
second case, the fact that this loop does not terminate),
rather than using the while rule.

Point out the trick using intros to do the splitting.
:::

:::ignore
```lean -show
theorem never_loop_hoare (P : Assertion) (c : Com) :
    {{ P }} while (false) { c } {{ P }} := by
  apply hoare_consequence_post
  · apply hoare_while
    -- 루프 본문이 루프 불변식을 보존함
    apply hoare_pre_false
    intro st ⟨_hP, hFalse⟩
    simp at hFalse
  · -- 루프 불변식과 루프 조건의 부정이 사후 조건을 함의함
    intro st ⟨hinv, _hguard⟩
    assumption
```
:::

::::quiz
다음 단언은

```display
X > 0
```

아래 프로그램의 루프 불변식입니까?

```display
while X = 0 do X := X - 1 end
```

(A) 예

(B) 아니요

:::quizSolution
우리가 이 용어를 정의한 방식대로라면 답은 "예"여야 합니다! 루프 불변식은 _루프 조건이 참이라는 사실과 함께_ `P`를 함의하는 `P`로 정의되기 때문입니다.
:::
::::

::::quiz
다음 단언은

```display
X < 100
```

아래 프로그램의 루프 불변식입니까?

```display
while X < 100 do X := X + 1 end
```

(A) 예

(B) 아니요

:::quizSolution
아니요.
:::
::::

::::quiz
다음 단언은

```display
X > 10
```

아래 프로그램의 루프 불변식입니까?

```display
while X > 10 do X := X + 1 end
```

(A) 예

(B) 아니요

:::quizSolution
예.
:::
::::

::::full
루프가 결코 종료하지 않는다면 어떤 사후 조건이든 성립합니다.

:::instructors
This is good to work in class, but make sure you try
it yourself beforehand!  Getting it to work smoothly depends on
doing the right things at the beginning.

MRC'20: Maybe I'm an outlier, but a WORKINCLASS that surprises me
and maybe gets me stuck is not ideal. The truly interesting thing
about this example is that it's provable — not the actual proof.
I propose that it not be worked in class, but that the proof
be provided.

BCP 20: OK, fair enough.
:::

:::dev "Michael Clarkson (clarksmr)" PotentialImprovement (year := 2020)
It would be nice to automate the second bullet.
:::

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
::::

:::ignore
```lean -show
-- 다른 방식으로 증명해 보면...
theorem always_loop_hoare' (P Q : Assertion) :
    {{ P }} while (true) { skip } {{ Q }} := by
  apply hoare_consequence_pre (P' := {{ True }})
  · apply hoare_consequence_post
    · apply hoare_while
      -- 루프 본문이 루프 불변식을 보존함
      apply hoare_post_true
      intro st
      exact True.intro
    · -- 루프 불변식과 부정된 루프 조건이 사후 조건을 함의함
      intro st ⟨_, hguard⟩
      simp at hguard
  · -- 사전 조건이 루프 불변식을 함의함
    intro st _
    exact True.intro

-- 그리고 물론 호어 논리를 쓰지 않고 저수준에서 증명하는
-- 방법도 있습니다...
theorem always_loop_hoare'' (P Q : Assertion) :
    {{ P }} while (true) { skip } {{ Q }} := by
  rw [validHoareTriple_def]
  intro st st' heval hP
  clear hP
  generalize heq : (imp { while (true) { skip } }) = cmd at heval
  induction heval with
  | whileFalse hb =>
    injection heq with hbeq _
    subst hbeq
    simp at hb
  | whileTrue _ _ _ _ ih₂ =>
    exact ih₂ heq
  | skip | asgn | seq | ifTrue | ifFalse =>
    contradiction
-- ... 하지만 이건 요점을 완전히 놓친 것입니다!
```
:::

::::full
물론 {name}`ValidHoareTriple`의 정의가 명령이 _종료할 때만_ 사후 조건이 성립해야 한다고 단언한다는 것을 떠올려 보면 이 결과는 놀랍지 않습니다. 명령이 종료하지 않는다면 사후 조건에 대해 원하는 것은 무엇이든 증명할 수 있습니다.

명령이 종료한다는 것을 증명하지 않은 채 명령이 _종료한다면_ 어떤 일이 일어나는지를 명세하는 호어 규칙들은 _부분_ 정확성의 논리를 기술한다고 말합니다. 명령이 반드시 종료해야 한다는 것까지 명세하는 _완전_ 정확성에 대한 호어 규칙을 제시하는 것도 가능합니다. 완전 정확성은 이 교재의 범위를 벗어납니다.
::::

### 연습문제: `repeat`

:::suppressPreviousHeaderWhenTerse
:::

:::dev
HIDE: I (BCP) think I see a much simpler way to do the 'for' stuff.
Instead of `for x from a to b do c` define `for x downfrom a do c`
that steps from a down to 0.  This will be much simpler to specify,
though still an interesting challenge. (CJC: This still seemed hard
to me, but I'm deleting it for now to get things looking right)

HIDE: Coming up with the precise rule for REPEAT is tricky, and so
is proving formally that the precise rule passes the litmus
test (at this point we only ask them to convince themselves
informally there).
:::

:::dev PotentialImprovement
PLW: Chapters Imp and Equiv have exercises based on extending
Imp with C-style FOR loops. Either this chapter should use C-style
for loops in place of repeat, or those chapters should use repeat
in place of C-style for loops.
:::

:::dev "Benjamin Pierce (bcpierce00)" PotentialImprovement (year := 2020)
I think this exercise is not actually very nice —
the hoare rule for repeat is really not that nice.  Let's do
replace with FOR-DOWNTO as suggested.
BCP 21: For the moment, I'm making it optional.
:::

::::::full
:::::exercise (rating := 4) (name := "hoare_repeat") (level := Advanced) (optional := true) (manual := true)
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

:::instructors
Copy of the template `imp` macro from Imp, plus one case.
:::

새 `repeat` 명령을 파싱할 수 있도록 `imp { }` 표기법도 확장해야 합니다.

::::details "표기법 구현: 명령, 매크로 규칙"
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
::::

아래 {name}`Com.EvalR`에 `repeat`를 위한 새 규칙들을 추가하세요. `while`의 규칙을 참고해도 되지만, `repeat`의 본문은 언제나 적어도 한 번은 실행되어야 하고 루프는 루프 조건이 참이 될 때 끝난다는 점을 기억하세요.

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
-- SOLUTION
  | repeatEnd {st st' : State} {b : Bexp} {c : Com}
      (hc : EvalR c st st') (hb : b.eval st' = true) :
      EvalR (imp {repeat {c} until (b) }) st st'
  | repeatLoop {st st' st'' : State} {b : Bexp} {c : Com}
      (hc : EvalR c st st') (hb : b.eval st' = false)
      (hloop : EvalR (imp {repeat {c} until (b) }) st' st'') :
      EvalR (imp {repeat {c} until (b) }) st st''
-- END SOLUTION

instance : HasEval Com State State where
  Eval := Com.EvalR

@[simp]
theorem Com.evalR_eq {c : Com} {st st' : State} :
    EvalR c st st' ↔ st =[ c ]=> st' := by rfl

attribute [app_delab Com.EvalR] HasEval.Delab.delabEvalR
```

위에서 본 정의 두어 개를 새 `Com.EvalR`을 사용하도록 여기에 복사해 두었습니다.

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

`repeat`의 평가 규칙을 제대로 작성했는지 확인하기 위해 `ex1Repeat`가 올바르게 평가된다는 것을 증명하세요.

```lean
def ex1Repeat : Com :=
  imp {
    repeat {
      X := 1;
      Y := Y + 1
    } until (X = 1)
  }

theorem ex1Repeat_works :
    ∅ =[ ex1Repeat ]=> {Y ↦ 1, X ↦ 1} := by
  solution!
    apply Com.EvalR.repeatEnd
    · apply Com.EvalR.seq
      · apply Com.EvalR.asgn (by rfl)
      · apply Com.EvalR.asgn (by rfl)
    · rfl
```

이제 `repeat` 명령에 대한 적절한 증명 규칙을 표현하는 정리 `hoare_repeat`를 진술하고 증명하세요. {name}`hoare_while`을 본보기로 삼고, 규칙을 가능한 한 정확하게 만들어 보세요.

:::dev PotentialImprovement
A student in 2013 pointed out that this rule is OK as far
as it goes, but it isn't going to lead to a nice rule for decorated
programs, when we get to that, because it uses c twice, perhaps in
different ways!
:::

```lean
-- SOLUTION

/- 다음은 아주 정확한 버전의 `hoare_repeat`입니다. -/
theorem hoare_repeat {P Q : Assertion} {b : Bexp} {c : Com}
    (h₁ : {{ P }} c {{ Q }}) (h₂ : {{ Q ∧ ¬ b }} c {{ Q }}) :
    {{ P }} repeat { c } until (b) {{ Q ∧ b }} := by
  rw [validHoareTriple_def] at h₁ h₂ ⊢
  intro st st' heval hpre
  generalize heq : (imp { repeat { c } until (b) }) = cmd at heval
  induction heval generalizing P with
  | repeatEnd hc hb _ =>
    injection heq with hceq hbeq
    subst hceq hbeq
    exact ⟨h₁ hc hpre, hb⟩
  | repeatLoop hc hb hloop ih₁ ih₂ =>
    injection heq with hceq hbeq
    subst hceq hbeq
    apply ih₂ h₂ _ (by rfl)
    constructor
    · exact h₁ hc hpre
    · simp [hb]
  | skip | asgn | seq | ifTrue | ifFalse | whileFalse | whileTrue =>
    contradiction
-- END SOLUTION
```

만점을 받으려면 여러분의 규칙으로 다음의 타당한 호어 삼중쌍을 증명할 수 있는지 (비형식적으로) 확인하세요.

```display
{{ X > 0 }}
repeat {
  Y := X;
  X := X - 1
} until (X = 0)
{{ X = 0 ∧ Y > 0 }}
```

:::grade
```
GRADE_MANUAL 6: hoare_repeat
```
:::

```lean
-- SOLUTION

/- 연습문제에서 요구한 것은 아니지만, `hoare_repeat`가 이 시금석을
통과할 수 있음을 형식적으로 보일 수 있습니다: -/

def ex2Repeat : Com :=
  imp {
    repeat {
      Y := X;
      X := X - 1
    } until (X = 0)
  }

/- 이 프로그램에 대해 무엇이든 보이려면 먼저 위에서 본 호어 규칙
몇 가지를 더 다시 증명해야 합니다(명령의 정의가 다른 별도의
네임스페이스 안에 있다는 것을 기억하세요). -/

theorem hoare_asgn {Q : Assertion} {x : Ident} {a : Aexp} :
    {{Q [x ↦ a]}} x := a {{ Q }} := by
  rw [validHoareTriple_def]
  intro st st' heval hQ
  rw [Assertion.subst_apply] at hQ
  inversion heval with
  | asgn n h =>
    subst h
    exact hQ

theorem hoare_consequence {P P' Q Q' : Assertion} {c : Com}
    (hht : {{ P' }} c {{ Q' }}) (hPP' : P ↠ P') (hQ'Q : Q' ↠ Q) :
    {{ P }} c {{ Q }} := by
  rw [validHoareTriple_def] at hht ⊢
  intro st st' hc hP
  apply_rules

theorem hoare_consequence_pre {P P' Q : Assertion} {c : Com}
    (hhoare : {{ P' }} c {{ Q }}) (himp : P ↠ P') :
    {{ P }} c {{ Q }} := by
  rw [validHoareTriple_def] at hhoare ⊢
  intro st st' hc hP
  apply_rules

theorem hoare_seq {P Q R : Assertion} {c₁ c₂ : Com}
    (h₁ : {{ Q }} c₂ {{R}}) (h₂ : {{ P }} c₁ {{ Q }}) :
    {{ P }} c₁; c₂ {{R}} := by
  rw [validHoareTriple_def] at h₁ h₂ ⊢
  intro st st' heval hpre
  inversion heval with
  | seq _ hc₁ hc₂ =>
    apply_rules

-- END SOLUTION
```

```lean
-- SOLUTION
/- 이제 `hoare_repeat`를 사용해 `ex2Repeat`가 올바름을
   보일 준비가 되었습니다. -/
theorem ex2Repeat_hoare_repeat :
    {{ X > 0 }}
      ex2Repeat
    {{ X = 0 ∧ Y > 0 }} := by
  rw [ex2Repeat]
  apply hoare_consequence
  · apply hoare_repeat (Q := {{ Y > 0 }})
    · exact hoare_seq hoare_asgn hoare_asgn
    · apply hoare_seq hoare_asgn
      apply hoare_consequence_pre hoare_asgn
      assertion_auto
  · -- 곧바로 빠져나오는 경우의 repeat 본문
    assertion_auto
  · -- 최종 사후 조건
    assertion_auto

/- 건전하지만 덜 정확한 `hoare_repeat` 규칙의 변형은 다음과
같습니다: -/
-- END SOLUTION
```

```lean
-- SOLUTION
theorem hoare_repeat' {P : Assertion} {b : Bexp} {c : Com}
    (h : {{ P }} c {{ P }}) :
    {{ P }} repeat { c } until (b) {{ P ∧ b }} := by
  rw [validHoareTriple_def] at h ⊢
  intro st st' heval hpre
  generalize heq : (imp { repeat { c } until (b) }) = cmd at heval
  induction heval with
  | repeatEnd hc hb _ =>
    injection heq with hceq hbeq
    subst hceq hbeq
    exact ⟨h hc hpre, hb⟩
  | repeatLoop hc hb hloop ih₁ ih₂ =>
    injection heq with hceq hbeq
    subst hceq hbeq
    apply ih₂ (h hc hpre)
    rfl
  | skip | asgn | seq | ifTrue | ifFalse | whileFalse | whileTrue =>
    contradiction

/- 먼저 `hoare_repeat`가 `hoare_repeat'`를 함의한다는 것을
   보여 봅시다. -/

theorem hoare_repeat_implies_hoare_repeat'
    (hoare_repeat : ∀ (P Q : Assertion) (b : Bexp) (c : Com),
      ({{ P }} c {{ Q }}) →
      ({{ Q ∧ ¬ b }} c {{ Q }}) →
      {{ P }} repeat { c } until (b) {{ Q ∧ b }}) :
    ∀ (P : Assertion) (b : Bexp) (c : Com),
      ({{ P }} c {{ P }}) →
      {{ P }} repeat { c } until (b) {{ P ∧ b }} := by
  intro P b c h
  apply hoare_repeat <;> try assumption
  apply hoare_consequence_pre
  · exact h
  · intro st ⟨hp, _⟩
    exact hp

-- END SOLUTION
```

```lean
-- SOLUTION
/- 하지만 `Y`에 대한 더 강한 초기 사전 조건을 주더라도
`hoare_repeat'`로는 `ex2Repeat`가 올바름을 증명할 수 없습니다.
다음은 첫 번째로 실패한 증명 시도입니다. -/

/-- warning: declaration uses `sorry` -/
#guard_msgs in
example :
    {{ X > 0 ∧ Y > 0}}
      ex2Repeat
    {{ X = 0 ∧ Y > 0}} := by
  apply hoare_consequence
  · apply hoare_repeat' (P := {{ Y > 0 }})
    apply hoare_seq hoare_asgn
    apply hoare_consequence_pre hoare_asgn
    intro st hy
    simp
    -- 루프 불변식만으로는 너무 약해서,
    -- 이전 루프 조건의 값이 필요함
    sorry
  · -- 초기 사전 조건
    intro st ⟨_, hy⟩
    exact hy
    -- 이것은 Y > 0이라는 사전 조건이 추가로 있어야만 통함
  · -- 최종 사후 조건
    assertion_auto

/- 다음은 더 강한 루프 불변식을 시도한 두 번째 실패 시도인데,
이번에는 너무 강합니다. -/

/-- warning: declaration uses `sorry` -/
#guard_msgs in
example :
    {{ X > 0 ∧ Y > 0}}
      ex2Repeat
    {{ X = 0 ∧ Y > 0}} := by
  apply hoare_consequence
  · apply hoare_repeat' (P := {{ X > 0 ∧ Y > 0 }})
    apply hoare_seq hoare_asgn
    apply hoare_consequence_pre hoare_asgn
    intro st ⟨hx, hy⟩
    simp
    -- 루프 불변식이 너무 강함
    sorry
  · -- 초기 사전 조건
    intro st hp
    exact hp
  · -- 최종 사후 조건
    assertion_auto

-- END SOLUTION
end RepeatExercise
```
:::::
::::::

# 요약

:::dev PotentialImprovement
Full version could use some more text.
:::

::::full
지금까지 Imp 프로그램에 대해 추론하는 도구로 호어 논리를 소개했습니다.
::::

호어 논리의 규칙은 다음과 같습니다.

```display +centered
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
```

:::slidebreak
:::

이 장의 주된 과제는 호어 논리의 규칙을 _정의_하고 그 정의가 건전함을 증명하는 것이었습니다. 이것을 해냈으니 이제 호어 논리 _안에서_ 작업하면서 특정 프로그램이 특정 호어 삼중쌍을 만족함을 증명해 나갈 수 있습니다. 다음 장에서는 호어 논리를 사용해 더 흥미로운 프로그램이 그 동작에 대한 흥미로운 명세를 만족함을 증명하는 방법을 살펴봅니다.

결정적으로, 그렇게 할 때 ({name}`validHoareTriple_def`를 통해) 호어 삼중쌍의 정의를 펼치는 일은 다시는 없을 것입니다. 즉, 호어 논리의 규칙들을 프로그램에 대해 추론하기 위한 닫힌 세계로 받아들일 것입니다.

# 추가 연습문제

:::suppressPreviousHeaderWhenTerse
:::

:::dev PotentialImprovement
Possible exercise: Show that TRUE and FALSE are loop invariants
of every while loop.  Explain why this is not useful.

Another interesting problem that we could try to work out in detail:
total-correctness Hoare Logic.  The crucial rule would be something like this:

              T not in vars(c)
      `P ∧ b ∧ a = T` c `P ∧ a < T`
      --------------------------------
       `P` while b do c end `P ∧ ¬ b`

We could define TC-triples, ask them to prove this rule, and then in
Hoare2.v, as them to carry out some proofs as decorated programs.
(Asking them to prove this rule might be a bit much, though — probably
requires some fanciness with Rocq...)
:::

## Havoc

:::suppressPreviousHeaderWhenTerse
:::

::::::full
이 연습문제에서는 `havoc` 명령에 대한 증명 규칙을 유도합니다. 이 명령은 {ref "Imp"}[Imp] 장에 나온 비결정적 `any` 식과 비슷합니다.

먼저 이 작업을 별도의 네임스페이스 안에 넣고, {ref "Equiv"}[Equiv] 장에서 본 Himp 명령의 구문과 큰 걸음 의미론을 다시 떠올려 봅시다.

:::instructors
The Himp definitions are repeated here rather than imported from Equiv,
because there the `havoc` evaluation rule is part of an exercise (and so
is elided in the student build).  They are copies of the template `imp`
macro and evaluation relation from Imp, plus one case each.
:::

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

::::details "표기법 구현: 명령, 매크로 규칙"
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
::::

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

사전 조건에 대한 귀결 규칙도 이전과 똑같습니다.

```lean
theorem hoare_consequence_pre {P P' Q : Assertion} {c : Com}
    (hhoare : {{ P' }} c {{ Q }}) (himp : P ↠ P') :
    {{ P }} c {{ Q }} := by
  rw [validHoareTriple_def] at hhoare ⊢
  intro st st' heval hpre
  apply_rules
```

:::::exercise (rating := 3) (name := "hoare_havoc") (level := Advanced)
:::dev "Benjamin Pierce (bcpierce00)" BeforeNextRelease (year := 2021)
This exercise turns out to be quite hard — a lot
of people get stuck.  We should make it advanced the next time
through.  BCP 23: Made it advanced.  Can we also explain it better?
:::

아래에서 `havoc_pre`를 정의하여 `havoc` 명령에 대한 호어 규칙을 완성하고, 그렇게 얻은 규칙이 올바르다는 것을 증명하세요.

```lean
def havoc_pre (x : Ident) (Q : Assertion) (st : State) : Prop :=
  solution!(∀ (n : Nat), ({{ Q [x ↦ ~(.num n)] }}) st)

theorem hoare_havoc {Q : Assertion} {x : Ident} :
    {{ fun st => havoc_pre x Q st }} havoc x {{ Q }} := by
  solution!
    rw [validHoareTriple_def]
    intro st st' heval hpre
    rw [havoc_pre] at hpre
    inversion heval with
    | havoc n =>
      specialize hpre n
      simp only [Assertion.subst_apply, Aexp.eval_num] at hpre
      exact hpre
```

:::autogradedHole havoc_pre
:::
:::gradeTheorem 3 hoare_havoc
:::
:::::

:::::exercise (rating := 3) (name := "havoc_post") (level := Advanced)
주어진 명령은 하나도 바꾸지 말고 다음 증명을 완성하세요. 증명을 완성할 수 없다면 아마도 여러분의 `havoc_pre` 정의가 너무 강한 것입니다. `havoc_post`를 증명할 수 있도록 정의를 완화할 방법을 찾아보세요.

힌트: 지금까지 만든 {tactic}`assertion_auto` 택틱은 여기서 도움이 되지 않습니다. 손으로 진행해야 합니다.

:::instructors
```
for example, {{ False }} havoc X {{ P }} would
be a sound but incomplete rule in which the precondition is
too strong.
```
:::

:::dev "Michael Clarkson (clarksmr)" PotentialImprovement (year := 2020)
sure would be nice to automate this better.
:::

:::instructors
The part of the proof outside the `solution!` cannot unfold `havoc_pre`,
whose definition is elided in the student build.
:::

:::dev BeforeNextRelease
This exercise is kind of weird.  Should probably be
optional.
:::

```lean
theorem havoc_post {P : Assertion} {x : Ident} :
    {{ P }}
    havoc x
    {{ fun st => ∃ (n : Nat), ({{ P [x ↦ ~(.num n)] }}) st }} := by
  apply hoare_consequence_pre
  · exact hoare_havoc
  · solution!
      intro st hpre n
      simp only [Assertion.subst_apply, Aexp.eval_num,
        TotalMap.update_shadow]
      exists st[x]
      rw [TotalMap.update_same]
      exact hpre
```
:::gradeTheorem 3 havoc_post
:::
:::::

```lean
end HimpHoare
```
::::::

## Assert와 Assume

:::suppressPreviousHeaderWhenTerse
:::

::::::full
:::::exercise (rating := 4) (name := "assert_vs_assume")
이 연습문제에서는 Imp를 두 명령 `assert`와 `assume`으로 확장합니다. 두 명령 모두 프로그램의 이 지점에 도달할 때마다 특정 단언이 성립해야 한다는 것을 나타내는 방법입니다. 하지만 둘은 다음과 같이 다릅니다.

- `assert` 문이 실패하면 프로그램은 오류 상태에 빠져 종료합니다.

- `assume` 문이 실패하면 프로그램은 아예 평가되지 않습니다. 다시 말해 프로그램이 막혀서 최종 상태를 갖지 못합니다.

새로운 명령 집합은 다음과 같습니다.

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

:::instructors
Copy of the template `imp` macro from Imp, plus one case.
:::

또한 새 `assert` 명령과 `assume` 명령을 파싱할 수 있도록 `imp { }` 표기법을 확장해야 합니다.

::::details "표기법 구현: 명령, 매크로 규칙"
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
::::

`assert`와 `assume`의 동작을 정의하려면, 단언이 실패했음을 나타내는 오류를 위한 표기법을 추가해야 합니다. 그래서 {name}`Com.EvalR` 관계를 고쳐서 시작 상태를 종료 상태나 `error` 중 하나와 관계 짓도록 합니다. `Result` 타입은 프로그램의 최종 값, 즉 상태 또는 오류를 나타냅니다.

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

호어 삼중쌍을 다시 정의합니다. 이제 `{{ P }} c {{ Q }}`는, `P`를 만족하는 상태에서 `c`를 시작하여 결과 `r`로 종료할 때마다, `r`은 오류가 아니며 `r`의 상태가 `Q`를 만족한다는 뜻입니다.

```lean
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
```

:::dev PotentialImprovement
I think the way I stated hoare triples may need cleaning
up.  It doesn't work very well for the proofs of hoare rules to
have `exists st'` in the conclusion.  BCP 10/18: Not sure what sort
of cleaning up would be useful...
:::

이 수정을 제대로 이해했는지 확인하기 위해, `assume` 문은 만족하지만 `assert` 문은 만족하지 않는 사전 조건과 사후 조건의 예를 제시하세요.

```lean
theorem assert_assume_differ :
    ∃ (P : Assertion) (b : Bexp) (Q : Assertion),
    ({{ P }} assume (b) {{ Q }})
    ∧ ¬ ({{ P }} assert (b) {{ Q }}) := by
  solution!
    exists {{ True }}, bexp { false }, ({{ False }})
    constructor
    · rw [validHoareTriple_def]
      intro st r heval _
      inversion heval with
      | assume hb => simp at hb
    · intro hC
      rw [validHoareTriple_def] at hC
      have h : ∅ =[ assert (false) ]=> Result.error :=
        Com.EvalR.assertFalse (by rfl)
      obtain ⟨st', h₁, h₂⟩ := hC h True.intro
      contradiction
```

:::gradeTheorem 1 assert_assume_differ
:::

그런 다음 `assert`에 대한 삼중쌍은 어느 것이든 `assert`를 `assume`으로 바꾸어도 여전히 성립한다는 것을 증명하세요.

```lean
theorem assert_implies_assume {P : Assertion} {b : Bexp}
    {Q : Assertion}
    (hhoare : {{ P }} assert (b) {{ Q }}) :
    {{ P }} assume (b) {{ Q }} := by
  solution!
    rw [validHoareTriple_def] at hhoare ⊢
    intro st r heval hpre
    inversion heval with
    | assume hb =>
      exists st
      have h : st =[ assert (b) ]=> Result.normal st :=
        Com.EvalR.assertTrue hb
      obtain ⟨st', h₁, h₂⟩ := hhoare h hpre
      injection h₁ with hsteq
      subst hsteq
      constructor
      · rfl
      · exact h₂
```

:::gradeTheorem 1 assert_implies_assume
:::

다음은 새 의미론에 맞게 고친 이전 호어 규칙들의 증명입니다. 이것들은 여러분이 따로 손댈 필요가 없습니다.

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

:::dev PotentialImprovement
These proofs are a bit messy. Can it be made shorter?
:::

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

:::dev
HIDE: Equivalently, we could make the postcondition Q ∧ b or the
precondition Q → b ... (for `hoare_assert`).  Likewise, for
`hoare_assume`, we could make the postcondition Q ∧ b.
:::

```lean
-- SOLUTION
theorem hoare_assert {Q : Assertion} {b : Bexp} :
    {{Q ∧ b}} assert (b) {{ Q }} := by
  rw [validHoareTriple_def]
  intro st r heval hpre
  obtain ⟨hst, hb⟩ := hpre
  exists st
  inversion heval with
  | assertTrue hb' =>
    exact ⟨by rfl, hst⟩
  | assertFalse hb' => simp [hb'] at hb

/- 역방향 추론에 쓰기 편한 형태로 진술합니다. -/
theorem hoare_assume {Q : Assertion} {b : Bexp} :
    {{ b → Q }} assume (b) {{ Q }} := by
  rw [validHoareTriple_def]
  intro st r heval hpre
  exists st
  inversion heval with
  | assume hb =>
    exact ⟨by rfl, hpre hb⟩
-- END SOLUTION
```

여러분의 규칙을 사용해 다음 삼중쌍을 증명하세요.

```lean
theorem assert_assume_example :
    {{True}}
      assume (X = 1);
      X := X + 1;
      assert (X = 2)
    {{True}} := by
  solution!
    apply hoare_consequence_pre
    · apply hoare_seq
      · apply hoare_seq
        · exact hoare_assert
        · exact hoare_asgn
      · exact hoare_assume
    · assertion_auto
```

:::gradeTheorem 4 assert_assume_example
:::

```lean
end HoareAssertAssume
```
:::::
::::::

::::hide
```
/- One An (meluge) : TODO translate this when `ThrowImp` becomes implemented in Imp. -/
/- LATER: A possible exercise on hoare logic with exceptions... -/
-- EX4A? (throw_hoare)
/- In the [exn_imp] exercise in chapter Imp of _Logical
Foundations_, we saw how to add a simple mechanism for raising and
handling exceptions to Imp.  We now consider how to extend Hoare
logic to reason about this language. -/
Module ThrowHoare.
Import ThrowImp.

Definition hoare_quad
           (P:Assertion) (c:com) (Q:Assertion) (S:Assertion) : Prop :=
  ∀ st st' s,
     st =[ c ]=> st' / s ->
     P st  ->
     (s = SNormal -> Q st') ∧ (s = SThrow -> S st').

Notation "{{ P }} c {{ Q }} {{ S }}" :=
  (hoare_quad P c Q S)
    (at level 2, P custom assn at level 99, c custom com at level 99, Q custom assn at level 99, S custom assn at level 99)
    : hoare_spec_scope.

Theorem hoare_skip : ∀ P S,
     {{P}} skip {{P}} {{S}}.
Proof.
  solution!
    intros P S st st' s He HP. split; intros Hs; inversion He; subst.
    - assumption.
    - inversion H1.
  Qed.

Theorem hoare_seq : ∀ P Q R S c1 c2,
     {{Q}} c2 {{R}} {{S}} ->
     {{P}} c1 {{Q}} {{S}} ->
     {{P}} c1;c2 {{R}} {{S}}.
Proof.
  solution!
    intros P Q R S c1 c2 Hc2 Hc1 st st' s He Hp. split.
    - intros Hs. inversion He; subst.
      + destruct (Hc1 st st'0 SNormal); auto.
        destruct (Hc2 st'0 st' SNormal); auto.
      + inversion H2.
    - intros Hs. subst. inversion He; subst.
      + destruct (Hc1 st st'0 SNormal); auto.
        destruct (Hc2 st'0 st' SThrow); auto.
      + destruct (Hc1 st st' SThrow); auto.
  Qed.

Theorem hoare_stop : ∀ Q S,
     {{S}} throw {{Q}} {{S}}.
Proof.
  solution!
    intros Q S st st' s He HS. split.
    - inversion He. subst. intros C. inversion C.
    - intros Hs. inversion He. subst. assumption.
  Qed.

Lemma hoare_try : ∀ P Q S1 S2 c1 c2,
  {{P}} c1 {{Q}} {{S1}} ->
  {{S1}} c2 {{Q}} {{S2}} ->
  {{P}} try c1 catch c2 end {{Q}} {{S2}}.
Proof.
  solution!
    intros P Q S1 S2 c1 c2 Hc1 Hc2 st st' s He HP. split.
    - inversion He; subst; clear He; intros Hs.
      + apply (Hc1 st st' SNormal) in H4.
        * destruct H4. auto.
        * auto.
      + destruct (Hc1 st st'0 SThrow); subst; try auto.
        destruct (Hc2 st'0 st' SNormal); try auto.
    - intros Hs. inversion He; subst.
      + inversion H2.
      + destruct (Hc2 st'0 st' SThrow); try assumption.
        * apply (Hc1 st st'0 SThrow) in H1; try auto.
          apply (Hc2 st'0 st' SThrow) in H5; destruct H1; try auto.
        * auto.
  Qed.

Lemma hoare_while : ∀ P S (b:bexp) c,
  {{ P ∧ b}} c {{P}} {{S}} ->
  {{P}} while b do c end {{ P ∧ b}} {{S}}.
Proof.
  solution!
    intros P S b c Hhoare st st' s He Hp. split; intros; subst.
    - remember <{while b do c end}> as wcom eqn:Heqwcom.
      remember SNormal as s.
      induction He; try (inversion Heqwcom).
      + (* E_WhileFalse *)
        subst. split.
        * assumption.
        * apply bexp_eval_false. assumption.
      + (* E_WhileTrue *)
        subst. apply IHHe2; try reflexivity. {
            destruct (Hhoare st st' SNormal); try assumption.
            - simpl. split; try assumption.
            - apply H0. reflexivity.
         }
      + (* E_WhileThrow *)
        inversion Heqs.
    - remember <{while b do c end}> as wcom eqn:Heqwcom.
      remember SThrow as s.
      induction He; try (inversion Heqwcom); subst; try (inversion Heqs).
      + (* E_WhileThrow *)
        clear IHHe Heqwcom.
        destruct (Hhoare st st' SThrow); try assumption.
        * simpl. split; try assumption.
        * auto.
  Qed.
End ThrowHoare.
-- []
```
::::

::::hide
```
/- One An (meluge) : TODO translate this exam scratch space (it needs its
own `swap`-extended command namespace, following the Himp/havoc pattern). -/
/- SAZ: Midterm 2 - 2022 scratch space. -/

/- ## Atomic Swap -/

From Stdlib Require Import ZArith.

Module Swap.

Inductive com : Type :=
  | CSkip : com
  | CAsgn : string -> aexp -> com
  | CSeq : com -> com -> com
  | CIf : bexp -> com -> com -> com
  | CWhile : bexp -> com -> com
  | CSwap : string -> string -> com.

Notation "'swap' l m" := (CSwap l m)
                          (in custom com at level 60, l constr at level 0, m constr at level 0).
/- INSTRUCTORS: Copy of template com -/
Notation "'skip'"  := CSkip
  (in custom com at level 0) : com_scope.
Notation "x := y"  := (CAsgn x y)
  (in custom com at level 0, x constr at level 0, y at level 85, no associativity,
    format "x  :=  y") : com_scope.
Notation "x ; y" := (CSeq x y)
  (in custom com at level 90,
    right associativity,
    format "'[v' x ; '/' y ']'") : com_scope.
Notation "'if' x 'then' y 'else' z 'end'" := (CIf x y z)
  (in custom com at level 89, x at level 99, y at level 99, z at level 99,
    format "'[v' 'if'  x  'then' '/  ' y '/' 'else' '/  ' z '/' 'end' ']'") : com_scope.
Notation "'while' x 'do' y 'end'" := (CWhile x y)
  (in custom com at level 89, x at level 99, y at level 99,
    format "'[v' 'while'  x  'do' '/  ' y '/' 'end' ']'") : com_scope.

Inductive ceval : com -> state -> state -> Prop :=
  | E_Skip : ∀ st,
      st =[ skip ]=> st
  | E_Asgn  : ∀ st a1 n x,
      aeval st a1 = n ->
      st =[ x := a1 ]=> (x →ₜ n ; st)
  | E_Seq : ∀ c1 c2 st st' st'',
      st  =[ c1 ]=> st'  ->
      st' =[ c2 ]=> st'' ->
      st  =[ c1 ; c2 ]=> st''
  | E_IfTrue : ∀ st st' b c1 c2,
      beval st b = true ->
      st =[ c1 ]=> st' ->
      st =[ if b then c1 else c2 end ]=> st'
  | E_IfFalse : ∀ st st' b c1 c2,
      beval st b = false ->
      st =[ c2 ]=> st' ->
      st =[ if b then c1 else c2 end ]=> st'
  | E_WhileFalse : ∀ b st c,
      beval st b = false ->
      st =[ while b do c end ]=> st
  | E_WhileTrue : ∀ st st' st'' b c,
      beval st b = true ->
      st  =[ c ]=> st' ->
      st' =[ while b do c end ]=> st'' ->
      st  =[ while b do c end ]=> st''
  | E_Swap : ∀ st x y,
      st =[ swap x y]=> (x →ₜ st y ; y →ₜ st x ; st)

where "st '=[' c ']=>' st'" := (ceval c st st').

Hint Constructors ceval : core.

/- The definition of Hoare triples is exactly as before. -/

Definition ValidHoareTriple (P:Assertion) (c:com) (Q:Assertion) : Prop :=
  ∀ st st', st =[ c ]=> st' -> P st -> Q st'.

Hint Unfold ValidHoareTriple : core.

Notation "{{ P }} c {{ Q }}" :=
  (ValidHoareTriple P c Q)
    (at level 2, P custom assn at level 99, c custom com at level 99, Q custom assn at level 99)
    : hoare_spec_scope.

/- And the precondition consequence rule is exactly as before. -/

Theorem hoare_consequence_pre : ∀ (P P' Q : Assertion) c,
  {{P'}} c {{Q}} ->
  P ↠ P' ->
  {{P}} c {{Q}}.
Proof. eauto. Qed.

Definition swap_pre (X Y : string) (Q : Assertion) (st : total_map nat) :=
  ({{ (Q [X ↦ st Y] [Y ↦ st X]) }}) st.

Theorem hoare_swap : ∀ (Q : Assertion) (X Y : string),
  {{ $(swap_pre X Y Q) }} swap X Y {{ Q }}.
Proof.
  unfold ValidHoareTriple, swap_pre.
  intros Q X Y st st' Heval Hpre.
  inversion Heval; subst. apply Hpre.
Qed.

Theorem swap_post : ∀ (P : Assertion) (X Y : string),
  {{ P }} swap X Y {{ $(fun st => ({{ P [X ↦ st Y][Y ↦ st X] }}) st) }}.
Proof.
  intros P X Y. eapply hoare_consequence_pre.
  - apply hoare_swap.
  -
    solution!
      unfold swap_pre, AssertImplies, Assertion.sub.
      intros st HP.
      cbn.
      destruct (String.eqb_spec X Y).
      + subst. repeat rewrite TotalMap.update_eq. repeat rewrite TotalMap.update_same. assumption.
      +
        rewrite (@TotalMap.update_neq _ _ X Y _ n).
        rewrite TotalMap.update_eq.
        rewrite TotalMap.update_permute; auto.
        rewrite TotalMap.update_shadow.
        rewrite TotalMap.update_permute; auto.
        rewrite TotalMap.update_shadow.
        rewrite TotalMap.update_eq.
        repeat rewrite TotalMap.update_same.
        assumption.
Qed.

Definition Z_swap (x y : Z) :=
  (let x1 := x + y in
  let y1 := y - x1 in
  let y2 := 0 - y1 in
  let x2 := x1 + y1 in
  (x2, y2))%Z.

Lemma Z_swap_swaps: ∀ (x y : Z), Z_swap x y = (y, x).
Proof.
  intros.
  unfold Z_swap.
  assert ( (x + y + (y - (x + y)))%Z = y).
  { lia. }
  assert ((0 - (y - (x + y)))%Z = x).
  { lia. }
  rewrite H. rewrite H0. reflexivity.
Qed.

End Swap.
```
::::

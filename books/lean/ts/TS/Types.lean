import VersoManual
import VersoManual.InlineLean
import Illuminate
import Lean.PrettyPrinter.Delaborator
import Lean.PrettyPrinter.Parenthesizer
import SFLMeta.Bnf
import SFLMeta.Ignore
import SFLMeta.Save
import SFLMeta.Comment
import SFLMeta.Exercise
import SFLMeta.Grade
import SFLMeta.Hide
import SFLMeta.Instructors
import SFLMeta.Quiz
import SFLMeta.SlideBreak
import SFLMeta.Solution
import SFLMeta.Terse
import LF.CustomTactics
import TS.Smallstep

open Verso.Genre Manual
open SFLMeta

#doc (Manual) "Types: 타입 시스템" =>
%%%
tag := "Types"
htmlSplit := .never
file := some "Types"
%%%

:::instructors
This chapter is short, but chewy.  Although all the individual pieces
are reasonably simple and familiar, there are quite a few of them and
the way they fit together is a bit intricate, especially coming on top
of the Smallstep material, which many students also find a bit
challenging.

Spending an entire 80-minute class on this chapter feels about right.
Going through the proofs of progress and preservation very carefully,
at the board, was critical.  Doing the quizzes together is good — a few
more quizzes would be better.

For this lecture, I (BCP) find it useful to make a physical 1-page
"cheat sheet" for students, containing:
  - syntax of terms
  - definition of values
  - canonical forms lemmas
  - definitions of typing and step relations
This makes it more fun to put proofs on the board because the class can
help.
:::

:::dev
LATER: For consistency with the STLC definitions in future chapters, it
would be better and simpler to represent numbers by a simple nat, rather
than as strings of `succ` applied to `0` (which also introduces
subtleties that are really not the main point here).  But the present
formulation is not a big problem either.

LATER: Harper's lecture from the Milner symposium would make a good
support for this lecture.

LATER: There are a bunch of slides from earlier offerings of CIS500 that
might be wonderful additions to the TERSE notes.
  https://www.seas.upenn.edu/~cis500/cis500-f06/lectures/1002.pdf
  https://www.seas.upenn.edu/~cis500/cis500-f06/lectures/1004.pdf
:::

::::full
다음으로 다룰 큰 주제는 _타입 시스템_, 즉 식을 그 결과의 "모양"에 따라 분류하는 정적 프로그램 분석입니다. 상상할 수 있는 가장 단순한 언어에 타입을 붙인 버전부터 시작해서, 타입과 타이핑 규칙의 기본 개념, 그리고 타입 시스템에 관한 핵심 정리인 _타입 보존(type preservation)_과 _진행(progress)_을 소개하겠습니다. 다음 장에서는 모든 현대 함수형 프로그래밍 언어(Lean도 예외가 아닙니다!)의 핵심에 자리한 _단순 타입 람다 계산법(STLC)_으로 넘어갑니다.
::::

:::terse
New topic: _type systems_
  - This chapter: a toy type system for a toy language
    - typing relation
    - _progress_ and _preservation_ theorems
  - Next chapter: _simply typed lambda-calculus_
:::

# 타입이 있는 산술식

::::full
타입 시스템 이야기를 시작하기 위해, 늘 그렇듯 아주 작은 장난감 언어부터 살펴봅시다. 이 언어에서는 프로그램이 실행 시간 타입 오류 때문에 잘못될 가능성이 있어야 하므로, 숫자와 불리언이라는 두 종류의 데이터를 두되, 모든 연산이 두 종류의 데이터 모두에 대해 정의되지는 않도록 합니다. 예를 들어 `5 + true`나 `if 42 then 0 else 1` 같은 프로그램 항은 정의되지 않은 연산자와 데이터 타입의 조합을 사용합니다.

언어 정의는 전혀 새로울 것이 없습니다.
::::

:::terse
  - A simple toy language where expressions may fail with dynamic type
    errors
    - numbers (and arithmetic)
    - booleans (and conditionals)
  - This means we can write _stuck_ terms like `5 + true` and
    `if 42 then 0 else 1`.
:::

## 구문

프로그램 항의 구문을 비형식적으로 적으면 다음과 같습니다.

```bnf
t ::= "true"
    | "false"
    | "if" t "then" t "else" t
    | "0"
    | "succ" t
    | "pred" t
    | "iszero" t ;
```

그리고 형식적으로는 다음과 같습니다.

```lean
namespace TM

inductive Tm where
  | tru
  | fls
  | ite (c t e : Tm)
  | zero
  | succ (t : Tm)
  | pred (t : Tm)
  | isZero (t : Tm)
```

### 표기법

::::full
항을 날것의 생성자로 적으면(`.ite .fls .zero (.succ .zero)`) 금세 읽기 어려워집니다. 그래서 위의 비형식적 문법을 그대로 본뜬 _구체 구문_을 도입해, 항을 `<{ … }>` 안에 적을 수 있게 합니다(예를 들어 `<{ if false then 0 else succ 0 }>`). 맨 식별자는 Lean 항으로 그대로 끼워 넣어지고(그래서 변수 `t`는 그냥 `t`라고 씁니다), `~e`는 임의의 Lean 식으로 탈출하며, `( … )`는 묶음을 나타냅니다.

아래 선언들이 정확히 어떻게 동작하는지까지 이해할 필요는 없습니다.
::::

::::details "표기법 구현"
이 권의 모든 대상 언어는 같은 방식으로 구문을 정의합니다. 그 패턴은 다음과 같습니다.

- `declare_syntax_cat`은 Lean의 문법에 새 비단말 기호를 추가합니다. 여기서 추가하는 것은 이 장 언어의 항을 나타내는 `tm`입니다.
- 각 `syntax` 선언은 그 비단말 기호의 생성 규칙 하나를 우선순위를 지정하는 표시와 함께 선언하고, 마지막 선언은 Lean이 항을 기대하는 자리에 `tm`이 나타날 수 있게 해 주는 `<{ … }>` 괄호를 선언합니다.
- 그런 다음 `macro_rules`가 이렇게 만들어진 구문 형태를 {name}`Tm`의 대응하는 생성자로 변환합니다.

```lean
declare_syntax_cat tm
-- 키워드 원자(`true`/`false`/`succ`/`pred`/`iszero`)는 예약 기호로
-- 선언하지 않고, 맨 식별자로 파싱한 뒤 아래 매크로에서 가려
-- 처리합니다. 이들을 예약하면 Lean에서 `true`/`false`를 평소처럼
-- 쓰는 것이 깨지고, 생성자/경우 이름인 `succ`, `pred`와도
-- 충돌합니다.
syntax:max num : tm
syntax:max ident : tm
syntax:75 ident ppHardSpace tm:76 : tm
syntax:max "(" tm ")" : tm
syntax:max "~" term:max : tm
syntax:50 "if " tm:51 " then " tm:51 " else " tm:51 : tm
syntax:max "<{ " tm " }>" : term

open Lean in
macro_rules
  | `(<{ $n:num }>) =>
      if n.getNat == 0 then `(Tm.zero)
      else Macro.throwErrorAt n
        "the only numeric literal in this language is 0"
  | `(<{ $x:ident }>) =>
      match x.getId.toString with
      | "true"  => `(Tm.tru)
      | "false" => `(Tm.fls)
      -- 맨 식별자는 끼워 넣은 Lean 항입니다(보통은 변수)
      | _ => `($x)
  | `(<{ $f:ident $e:tm }>) =>
      match f.getId.toString with
      | "succ"   => `(Tm.succ <{ $e }>)
      | "pred"   => `(Tm.pred <{ $e }>)
      | "iszero" => `(Tm.isZero <{ $e }>)
      | _ => Macro.throwErrorAt f s!"unknown operator `{f.getId}`"
  | `(<{ ($e) }>) => `(<{ $e }>)
  | `(<{ ~$e }>) => pure e
  | `(<{ if $c then $t else $e }>) =>
      `(Tm.ite <{ $c }> <{ $t }> <{ $e }>)
```

:::dev "mwhicks1" PotentialImprovement
As observed by berberman, the precedences above are strict, so an argument position
accepts only an atom or a parenthesized term.
`succ succ 0`, `succ if true then 0 else 0`, and
a chained `if … else if … else …` are all rejected; they have to be written
`succ (succ 0)`, `succ (if true then 0 else 0)`, and
`if … else (if … else …)`.

This matches the Rocq original, whose notation levels are equally strict
(`succ x` at level 90 with `x` at 80; `if` at level 90 with all three slots at
80), and the SF text writes `succ (succ 0)` throughout. It does not match the
informal BNF above, where every recursive position is an unrestricted `t`.

A later pass could loosen the grammar to follow the BNF — put the argument of
a unary operator and the three slots of `if` at level 50, the lowest level in
this category. That change should come together with a delaborator that
parenthesizes explicitly, since the parenthesizer derives parens from these
same precedences: with the loose grammar it prints `iszero pred succ 0` and
`if if true then true else false then 0 else 0`. Wrapping a compound argument
(`succ`/`pred`/`iszero`/`if`) in parens in the argument position of a unary
operator and in the condition of an `if`, but not in the branches, keeps the
current output (`iszero (pred (succ 0))`) while letting `else if` chains print
flat.
:::

_역정교화기(delaborator)_는 반대 방향을 맡아 고리를 완성합니다. 역정교화기는 `Tm` 값을 훑으며 구체 구문을 다시 만들어 내므로, 목표나 `#check`, `#eval`의 출력에 나타나는 항이 생성자 더미가 아니라 `<{ … }>` 꼴로 출력됩니다. (`pp.notation false`로 설정하면 역정교화기가 꺼지고 날것의 생성자가 드러납니다.) `Ty`는 `Bool`이나 `Nat`으로 출력됩니다.

```lean
open Lean PrettyPrinter Delaborator SubExpr Parenthesizer in
/-- Re-inserts parentheses in `tm` output according to the grammar's
precedences. -/
@[category_parenthesizer tm]
def tm.parenthesizer : CategoryParenthesizer | prec => do
  maybeParenthesize `tm true wrapParens prec <|
    parenthesizeCategoryCore `tm prec
where
  wrapParens (stx : Syntax) : Syntax := Unhygienic.run do
    let pstx ← `(tm| ($(⟨stx⟩)))
    return pstx.raw.setInfo (SourceInfo.fromRef stx)

open Lean PrettyPrinter Delaborator SubExpr in
/-- Rebuild `tm` concrete syntax from a `Tm` term. -/
partial def delabTmInner : DelabM (TSyntax `tm) := do
  let stx ←
    match_expr ← getExpr with
    | Tm.tru => `(tm| $(mkIdent `true):ident)
    | Tm.fls => `(tm| $(mkIdent `false):ident)
    | Tm.zero => `(tm| 0)
    | Tm.succ _ => do
        `(tm| $(mkIdent `succ):ident $(← withAppArg delabTmInner))
    | Tm.pred _ => do
        `(tm| $(mkIdent `pred):ident $(← withAppArg delabTmInner))
    | Tm.isZero _ => do
        `(tm| $(mkIdent `iszero):ident $(← withAppArg delabTmInner))
    | Tm.ite _ _ _ => do
        let c ← withAppFn <| withAppFn <| withAppArg delabTmInner
        let t ← withAppFn <| withAppArg delabTmInner
        let e ← withAppArg delabTmInner
        `(tm| if $c then $t else $e)
    | _ => do
        -- 맨 변수는 `~` 탈출 없이 출력하고, 그 밖의 것은
        -- 탈출을 그대로 붙여 둡니다.
        match ← delab with
        | `($i:ident) => `(tm| $i:ident)
        | e => `(tm| ~$e)
  (⟨·⟩) <$> annotateTermInfo ⟨stx.raw⟩

open Lean PrettyPrinter Delaborator SubExpr in
-- 키는 상수의 전체 이름입니다. `Tm`은 네임스페이스 `TM` 안에
-- 있는데, `delab` 속성은 인자를 현재 네임스페이스를 기준으로
-- 해석하지 않기 때문입니다.
@[delab app.TM.Tm.tru, delab app.TM.Tm.fls, delab app.TM.Tm.zero,
  delab app.TM.Tm.succ, delab app.TM.Tm.pred, delab app.TM.Tm.isZero,
  delab app.TM.Tm.ite]
partial def delabTm : Delab := whenPPOption getPPNotation do
  guard <| match_expr ← getExpr with
    | Tm.tru => true | Tm.fls => true | Tm.zero => true
    | Tm.succ _ => true | Tm.pred _ => true | Tm.isZero _ => true
    | Tm.ite _ _ _ => true | _ => false
  match ← delabTmInner with
  | `(tm| ~$e) => pure e
  | e => `(<{ $e }>)
```
::::

### 값

_값_은 `true`, `false`, 그리고 숫자 값(`0`, 그리고 숫자 값에 `succ`를 적용한 것)입니다.

```lean
inductive Tm.IsBValue : Tm → Prop where
  | tru : Tm.IsBValue <{ true }>
  | fls : Tm.IsBValue <{ false }>

inductive Tm.IsNValue : Tm → Prop where
  | zero : Tm.IsNValue <{ 0 }>
  | succ (t : Tm) (h : Tm.IsNValue t) : Tm.IsNValue <{ succ t }>

def Tm.IsValue (t : Tm) : Prop := Tm.IsBValue t ∨ Tm.IsNValue t
```

## 연산 의미론

::::full
먼저 단일 단계 관계를 비형식적으로 적으면 다음과 같습니다.
::::

```display +centered
         ----------------------------           (ifTrue)
         if true then t₁ else t₂ ⟶ t₁

        -----------------------------           (ifFalse)
        if false then t₁ else t₂ ⟶ t₂

                   t₁ ⟶ t₁'
----------------------------------------------  (ifStep)
if t₁ then t₂ else t₃ ⟶ if t₁' then t₂ else t₃

                   t₁ ⟶ t₁'
              ------------------                (succStep)
              succ t₁ ⟶ succ t₁'

                  ----------                    (predZero)
                  pred 0 ⟶ 0

                 IsNValue v
              -----------------                 (predSucc)
              pred (succ v) ⟶ v

                   t₁ ⟶ t₁'
              ------------------                (predStep)
              pred t₁ ⟶ pred t₁'

               ---------------                  (isZeroZero)
               iszero 0 ⟶ true

                 IsNValue v
           -----------------------              (isZeroSucc)
           iszero (succ v) ⟶ false

                   t₁ ⟶ t₁'
            ----------------------              (isZeroStep)
            iszero t₁ ⟶ iszero t₁'
```

::::full
형식적인 규칙은 아래와 같습니다. 이번에는 지금까지와는 다른 방식으로 정의합니다. 생성자 안에서 관계 자신의 표기법(`⟶`)을 사용하는 것입니다. 이를 위해 `Tm.Step`을 `section` 안에서 정의하고, 그 섹션 안에서 `⟶`에 대해 `set_option hygiene false`를 사용해 생성자가 이 구문으로 읽히도록 합니다. `section`이 닫힌 뒤에는 앞에서 해 왔던 것처럼 `scoped notation`을 사용합니다.
::::

:::slidebreak
:::

```lean
section
set_option hygiene false in
local notation:40 t:41 " ⟶ " t':41 => Tm.Step t t'
inductive Tm.Step : Tm → Tm → Prop where
  | ifTrue {t₁ t₂ : Tm} : <{ if true then t₁ else t₂ }> ⟶ t₁
  | ifFalse {t₁ t₂ : Tm} : <{ if false then t₁ else t₂ }> ⟶ t₂
  | ifStep {c c' t₂ t₃ : Tm} (h : c ⟶ c') :
      <{ if c then t₂ else t₃ }> ⟶ <{ if c' then t₂ else t₃ }>
  | succStep {t₁ t₁' : Tm} (h : t₁ ⟶ t₁') :
      <{ succ t₁ }> ⟶ <{ succ t₁' }>
  | predZero : <{ pred 0 }> ⟶ <{ 0 }>
  | predSucc {v : Tm} (hv : Tm.IsNValue v) : <{ pred (succ v) }> ⟶ v
  | predStep {t₁ t₁' : Tm} (h : t₁ ⟶ t₁') :
      <{ pred t₁ }> ⟶ <{ pred t₁' }>
  | isZeroZero : <{ iszero 0 }> ⟶ <{ true }>
  | isZeroSucc {v : Tm} (hv : Tm.IsNValue v) :
      <{ iszero (succ v) }> ⟶ <{ false }>
  | isZeroStep {t₁ t₁' : Tm} (h : t₁ ⟶ t₁') :
      <{ iszero t₁ }> ⟶ <{ iszero t₁' }>
end

scoped notation:40 t:41 " ⟶ " t':41 => Tm.Step t t'
```

::::full
`predSucc`과 `isZeroSucc`에 있는 `Tm.IsNValue` 전제는 결정성을 위해 필요합니다(아래의 선택 연습문제에서 증명합니다).
::::

::::full
`Tm.Step` 관계는 한 단계 진행하는 식이 전체적으로 말이 되는지는 신경 쓰지 않는다는 점에 주목하세요. 단지 _다음_ 축약 단계의 연산이 올바른 종류의 피연산자에 적용되는지만 확인합니다. 예를 들어 `succ true`라는 항은 한 단계 진행할 수 없지만, 거의 그만큼 뻔히 터무니없는 항인
```
succ (if true then true else true)
```
는 (막히기 전에 한 번) 한 단계 진행할 수 있습니다.
::::

## 정규형과 값

이 `Tm.Step` 관계에서 처음으로 눈여겨볼 흥미로운 점은 {ref "Smallstep"}[Smallstep] 장의 강한 진행 정리가 여기서는 성립하지 않는다는 것입니다. 즉 정규형이지만(한 단계 진행할 수 없지만) 값은 아닌(가능한 "축약 결과"에 대한 우리의 정의에 포함되지 않는) 항이 있습니다.

이런 항을 _막힌_ 항이라고 합니다.

```lean
def Tm.IsNormalForm (t : Tm) : Prop := _root_.IsNormalForm Tm.Step t

def Tm.IsStuck (t : Tm) : Prop := Tm.IsNormalForm t ∧ ¬ Tm.IsValue t
```

::::::full
:::::exercise (rating := 2) (name := "some_term_is_stuck")
```lean
theorem some_term_is_stuck : ∃ t, Tm.IsStuck t := by
  solution!
    exists <{ succ false }>; constructor
    · intro hc; obtain ⟨t', hstp⟩ := hc
      inversion hstp with
      | succStep h => cases h
    · intro h
      inversion h with
      | inl hb => inversion hb
      | inr hn =>
        inversion hn with
        | succ h => cases h
```

:::gradeTheorem 2 some_term_is_stuck
:::
:::::

::::::

:::slidebreak
:::

이 언어에서 값과 정규형이 같은 것은 _아니지만_, 그래도 값의 집합은 정규형 집합의 부분집합입니다.

이 사실이 중요한 이유는, 어떤 값이 여전히 한 단계 진행할 수 있도록 실수로 정의하지 않았음을 보여 주기 때문입니다.

::::instructors
Not exactly sure why, but this seems to be very tricky for
students.
::::

```lean
theorem nvalue_is_nf (t : Tm)
    (h : Tm.IsNValue t) : Tm.IsNormalForm t := by
  induction h with
  | zero => intro hc; obtain ⟨t', hstp⟩ := hc; inversion hstp
  | succ t₀ hn₀ ih =>
      intro hc; obtain ⟨t', hstp⟩ := hc
      inversion hstp with
      | succStep t₁' h => apply ih; exists t₁'
```

::::::full
:::::exercise (rating := 3) (name := "value_is_nf") (checkVisibility := false)
(힌트: 이 증명을 진행하다 보면 숫자 값이라고 알려진 항에 대해 추론하기 위해 귀납법을 써야 하는 지점에 이르게 됩니다. 이 귀납법은 항 자체에 대해 할 수도 있고, 그 항이 숫자 값이라는 증거에 대해 할 수도 있습니다. 어느 쪽으로도 증명은 되지만, 한쪽이 다른 쪽보다 꽤 짧다는 것을 알게 될 것입니다. 연습을 위해 두 방법 모두로 증명을 완성해 보세요.)

```lean
theorem value_is_nf (t : Tm)
    (h : Tm.IsValue t) : Tm.IsNormalForm t := by
  solution!
    inversion h with
    | inl hb => intro hc; obtain ⟨t', hstp⟩ := hc
                inversion hb <;> inversion hstp
    | inr hn => exact nvalue_is_nf t hn
```

힌트에서 말한 "다른 방법"은 같은 사실을, 항이 숫자 값이라는 증거가 아니라 항 자체에 대한 귀납법으로 증명합니다. 이 방법으로도 증명은 되지만, 위에서 `nvalue_is_nf`를 거친 방법보다 조금 깁니다.

```lean
theorem value_is_nf' (t : Tm)
    (h : Tm.IsValue t) : Tm.IsNormalForm t := by
  solution!
    induction t with
    | tru => intro hc; obtain ⟨t', hstp⟩ := hc; inversion hstp
    | fls => intro hc; obtain ⟨t', hstp⟩ := hc; inversion hstp
    | ite c t₀ e _ _ _ =>
        inversion h with
        | inl hb => inversion hb
        | inr hn => inversion hn
    | zero => intro hc; obtain ⟨t', hstp⟩ := hc; inversion hstp
    | succ t₀ ih =>
        -- `succ` 경우는 곧바로 모순이 드러나지 않는 유일한
        -- 경우입니다. `succ` 항이 어떻게 값이 될 수 있는지 따져
        -- 보면, 구문상 불리언 값은 아니지만, 숫자 값인 경우는
        -- 조금 더 손이 갑니다.
        intro hc; obtain ⟨t', hstp⟩ := hc
        cases hstp with
        | succStep hstp' =>
            inversion h with
            | inl hb => inversion hb
            -- 귀납 가설에 의해, `t₀`이 숫자 값이면 `t₀`은 한 단계
            -- 진행할 수 없습니다.
            | inr hn => cases hn with
              | succ _ hn₀ => exact ih (.inr hn₀) ⟨_, hstp'⟩
    | pred t₀ _ =>
        inversion h with
        | inl hb => inversion hb
        | inr hn => inversion hn
    | isZero t₀ _ =>
        inversion h with
        | inl hb => inversion hb
        | inr hn => inversion hn
```

:::gradeTheorem 3 value_is_nf
:::
:::::
::::::

::::::full
:::::exercise (rating := 3) (name := "step_deterministic") (optional := true)
`value_is_nf`(여기서는 `nvalue_is_nf`)를 사용해 `Tm.Step` 관계도 결정적임을 보이세요.

```lean
theorem step_deterministic : Deterministic Tm.Step := by
  solution!
    intro x y₁ y₂ h₁
    induction h₁ generalizing y₂ with
    | ifTrue =>
        intro h₂; inversion h₂ with
        | ifTrue => rfl
        | ifStep hc => inversion hc
    | ifFalse =>
        intro h₂; inversion h₂ with
        | ifFalse => rfl
        | ifStep hc => inversion hc
    | ifStep hc ih =>
        intro h₂; inversion h₂ with
        | ifTrue => inversion hc
        | ifFalse => inversion hc
        | ifStep c'' hc₂ => rw [ih _ hc₂]
    | succStep hs ih =>
        intro h₂; inversion h₂ with
        | succStep hs₂ => rw [ih _ hs₂]
    | predZero =>
        intro h₂; inversion h₂ with
        | predZero => rfl
        | predStep hs => inversion hs
    | predSucc hv =>
        intro h₂; inversion h₂ with
        | predSucc => rfl
        | predStep hs =>
          apply nvalue_is_nf at hv
          inversion hs with
          | succStep t₁' h =>
            exfalso; apply hv
            exists t₁'
    | predStep hs ih =>
        intro h₂; cases h₂ with
        | predZero => cases hs
        | predSucc hv =>
          apply nvalue_is_nf at hv
          inversion hs with
          | succStep t₁' h =>
            exfalso; apply hv
            exists t₁'
        | predStep hs₂ => rw [ih _ hs₂]
    | isZeroZero =>
        intro h₂; cases h₂ with
        | isZeroZero => rfl
        | isZeroStep hs => cases hs
    | isZeroSucc hv =>
        intro h₂; cases h₂ with
        | isZeroSucc => rfl
        | isZeroStep hs =>
          apply nvalue_is_nf at hv
          inversion hs with
          | succStep t₁' h =>
            exfalso; apply hv
            exists t₁'
    | isZeroStep hs ih =>
        intro h₂; cases h₂ with
        | isZeroZero => cases hs
        | isZeroSucc hv =>
          apply nvalue_is_nf at hv
          inversion hs with
          | succStep t₁' h =>
            exfalso; apply hv
            exists t₁'
        | isZeroStep hs₂ => rw [ih _ hs₂]
```
:::::

::::::

::::quiz
다음 항은 막힌 항입니까?
```
iszero (if true then (succ 0) else 0)
```
(A) 예    (B) 아니요
::::

:::quizSolution
(B) 아니요
:::

::::quiz
이 항은 어떨까요? 막힌 항입니까?
```
if (succ 0) then true else false
```
(A) 예    (B) 아니요
::::

:::quizSolution
(A) 예
:::

::::quiz
이 항은 어떨까요? 막힌 항입니까?
```
succ (succ 0)
```
(A) 예    (B) 아니요
::::

:::quizSolution
(B) 아니요
:::

::::quiz
이 항은 어떨까요? 막힌 항입니까?
```
succ (if true then true else true)
```
(A) 예    (B) 아니요

(힌트: `Tm.Step` 관계는 한 단계 진행하는 식이 전체적으로 말이 되는지는 신경 쓰지 않는다는 점에 주목하세요. 단지 _다음_ 축약 단계의 연산이 올바른 종류의 피연산자에 적용되는지만 확인합니다.)
::::

:::quizSolution
(B) 아니요
:::

::::full
_선택 사항인 여담으로, 단계 관계를 연습하기에는 좋지만 주된 전개와는 거리가 있는 내용입니다._ 여기서는 또 다른 단계 관계 `⇢`와 그 관계의 단계 _함수_를 정의합니다.
::::

:::dev "mwhicks1"
In the Rocq source these were a hidden, never-uncommented draft
(with `eval` still to be renamed to `step`).  Here they are activated as
live Lean. Not sure if we want to keep this.
:::

`predSucc`과 `isZeroSucc` 규칙에서 `Tm.IsNValue` 전제를 _없앤_ 다른 단일 단계 관계를 정의하고, 이를 `t ⇢ t'`로 쓴다고 해 봅시다. 그러면 `t`가 숫자 값이 아닐 때에도 `pred (succ t)`와 `iszero (succ t)`가 한 단계 진행할 수 있습니다. (표기법 설정은 `Tm.Step`과 완전히 똑같이 했습니다. `predSucc`/`isZeroSucc`이 더 이상 전제를 받지 않는다는 점에 유의하세요.)

```lean
section
set_option hygiene false in
local notation:40 t:41 " ⇢ " t':41 => Tm.AltStep t t'
inductive Tm.AltStep : Tm → Tm → Prop where
  | ifTrue {t₁ t₂ : Tm} : <{ if true then t₁ else t₂ }> ⇢ t₁
  | ifFalse {t₁ t₂ : Tm} : <{ if false then t₁ else t₂ }> ⇢ t₂
  | ifStep {t₁ t₁' t₂ t₃ : Tm} : t₁ ⇢ t₁' →
      <{ if t₁ then t₂ else t₃ }> ⇢ <{ if t₁' then t₂ else t₃ }>
  | succStep {t₁ t₁' : Tm} : t₁ ⇢ t₁' → <{ succ t₁ }> ⇢ <{ succ t₁' }>
  | predZero : <{ pred 0 }> ⇢ <{ 0 }>
  | predSucc {t₁ : Tm} : <{ pred (succ t₁) }> ⇢ t₁
  | predStep {t₁ t₁' : Tm} : t₁ ⇢ t₁' → <{ pred t₁ }> ⇢ <{ pred t₁' }>
  | isZeroZero : <{ iszero 0 }> ⇢ <{ true }>
  | isZeroSucc {t₁ : Tm} : <{ iszero (succ t₁) }> ⇢ <{ false }>
  | isZeroStep {t₁ t₁' : Tm} : t₁ ⇢ t₁' →
      <{ iszero t₁ }> ⇢ <{ iszero t₁' }>
end

scoped notation:40 t:41 " ⇢ " t':41 => Tm.AltStep t t'
```

이 관계에 관한 몇 가지 질문입니다(답도 함께 적어 두었습니다).

  - `⇢` 관계는 결정적입니까(`∀ t t' t'', t ⇢ t' → t ⇢ t'' → t' = t''`)?

    아니요. `pred (succ (pred 0))` 항은 (`predSucc`에 의해) `pred 0` 항으로도, (`pred 0 ⇢ 0`이므로 `predStep`에 의해) `pred (succ 0)` 항으로도 한 단계 진행합니다.

  - `Tm.Step`의 정규형은 모두 `⇢`의 정규형이기도 합니까?

    아니요. `pred (succ true)`는 `Tm.Step`에서는 막힌 항이지만 `⇢`에서는 한 단계 진행합니다(이제 `Tm.IsNValue` 전제가 없으므로 `predSucc`에 의해 `true`로 진행합니다).

  - `⇢`의 정규형은 모두 `Tm.Step`의 정규형이기도 합니까?

    예. `Tm.Step`은 `⇢`의 부분 관계이므로, `⇢`에서 막힌 것은 `Tm.Step`에서도 막힙니다.

  - `Tm.Step`으로 (여러 단계를 거쳐) 도달할 수 있는 값은 모두 `⇢`로도 (여러 단계를 거쳐) 도달할 수 있습니까?

    예. 부분 관계라는 같은 이유 때문입니다.

  - 그 역은 어떻습니까?

    아니요. `iszero (succ true)`는 `⇢`에서는 값 `false`에 도달하지만 `Tm.Step`에서는 막힙니다.

_함수형_ 버전은 항에 대해 `⇢` 한 단계를 계산하고, 항이 `⇢`의 정규형이면 `none`을 반환합니다. 이 장의 다른 곳에서는 단계를 관계로만 제시하므로, 단계 _함수_를 볼 수 있는 좋은 기회입니다.

```lean
def alt_simplify_step (t : Tm) : Option Tm :=
  match t with
  | <{ if t₁ then t₂ else t₃ }> =>
      match alt_simplify_step t₁ with
      | some t₁' => some <{ if t₁' then t₂ else t₃ }>
      | none =>
        match t₁ with
        | <{ true }>  => some t₂
        | <{ false }> => some t₃
        | _           => none
  | <{ succ t₁ }> =>
      match alt_simplify_step t₁ with
      | some t₁' => some <{ succ t₁' }>
      | none     => none
  | <{ pred t₁ }> =>
      match alt_simplify_step t₁ with
      | some t₁' => some <{ pred t₁' }>
      | none =>
        match t₁ with
        | <{ 0 }>       => some <{ 0 }>
        | <{ succ t₂ }> => some t₂
        | _             => none
  | <{ iszero t₁ }> =>
      match alt_simplify_step t₁ with
      | some t₁' => some <{ iszero t₁' }>
      | none =>
        match t₁ with
        | <{ 0 }>       => some <{ true }>
        | <{ succ t₂ }> => some <{ false }>
        | _             => none
  | _ => none

-- `pred (succ true)`는 `Tm.Step`에서는 막혀 있지만 `⇢`에서는
-- (`IsNValue` 전제를 없앴으므로) 한 단계 진행합니다.
example :
    alt_simplify_step <{ pred (succ true) }> = some <{ true }> := by
  rfl
example :
    alt_simplify_step <{ if true then 0 else succ 0 }> =
      some <{ 0 }> := by
  rfl
example : alt_simplify_step <{ 0 }> = none := by rfl
```

## 타이핑

::::full
다음으로 중요한 관찰은, 이 언어에 막힌 항이 있기는 하지만 그런 항은 언제나 터무니없는 것들, 즉 불리언과 숫자를 우리가 애초에 의미를 부여하고 _싶지도_ 않은 방식으로 뒤섞은 것들이라는 점입니다. 항을 그 최종 결과의 타입(숫자 또는 불리언)과 연관 짓는 _타이핑 관계_를 정의하면 이런 타입이 잘못된 항을 쉽게 배제할 수 있습니다.
::::

:::terse
_Types_ describe the possible shapes of values.
:::

::::full
_타이핑 관계_ `⊢ t ⦂ τ`는 항을 그 결과의 타입과 연관 짓습니다. 비형식적 표기법에서는 흔히 `⊢ t ⦂ τ`로 쓰고 "`t`는 타입 `τ`를 가진다"라고 읽습니다. `⊢` 기호는 "턴스타일(turnstile)"이라고 부릅니다. 항과 그 타입 사이의 `⦂`는 (보통의 `:` 기호와는 다른) 타입 전용 콜론 글리프이며, 편집기에서는 Lean 입력 약어 `\tc` 다음에 공백을 쳐서 입력합니다. 뒤에서는 턴스타일 왼쪽에 하나 이상의 "문맥" 인자를 추가로 적는, 더 풍부한 타이핑 관계를 보게 됩니다. 지금은 문맥이 항상 비어 있습니다.

```display +centered
       -------------         (tru)
       ⊢ true ⦂ Bool

      --------------         (fls)
      ⊢ false ⦂ Bool

        ⊢ t₁ ⦂ Bool
         ⊢ t₂ ⦂ τ
         ⊢ t₃ ⦂ τ
---------------------------  (ite)
⊢ if t₁ then t₂ else t₃ ⦂ τ

         ---------           (zero)
         ⊢ 0 ⦂ Nat

        ⊢ t₁ ⦂ Nat
      ---------------        (succ)
      ⊢ succ t₁ ⦂ Nat

        ⊢ t₁ ⦂ Nat
      ---------------        (pred)
      ⊢ pred t₁ ⦂ Nat

        ⊢ t₁ ⦂ Nat
    ------------------       (isZero)
    ⊢ iszero t₁ ⦂ Bool
```
::::

:::dev PotentialImprovement
We use the dedicated glyph `⦂` (U+2982) for the typing colon rather than an
ordinary `:`, and ship a `\tc`-space input abbreviation for it in
`.vscode/settings.json`. Flagging for a later discussion: is a special glyph
(plus a custom abbreviation contributors must learn) worth it here, or should
the judgment just use `:`?
:::

:::slidebreak
:::

형식적인 규칙은 다음과 같습니다.

::::full
타이핑 판단은 `<{ ⊢ t ⦂ T }>`로 씁니다. 판단 전체를 `<{ … }>`로 감싸고, 항은 대상 언어의 문법으로 적으며(변수는 그냥 쓰고, 안쪽에 `<{ }>`를 다시 쓰지 않습니다), 타입은 `Bool`/`Nat`으로 적습니다(타입 변수는 그대로 끼워 넣고, `~T`는 Lean의 `Ty`로 탈출합니다). `Tm.Step`과 마찬가지로 이 관계도 자신의 표기법을 사용해 정의합니다. 표기법의 자세한 정의는 아래 상자 안에 접어 두었습니다.
::::

```lean
inductive Ty where
  | bool
  | nat

syntax:max "<{ " "⊢ " tm " ⦂ " ident " }>" : term
syntax:max "<{ " "⊢ " tm " ⦂ " "~" term:max " }>" : term
```
::::details "표기법 구현: 타이핑 관계"
이 표기법은 `section` 안에서 `set_option hygiene false`를 적용해 정의하므로, 전개 결과에 나오는 맨 이름 `Tm.HasType`이 지금 정의하고 있는 관계를 가리키게 됩니다. `section`이 끝난 뒤에는 실제로 쓰기 위해 같은 규칙을 위생적으로(hygienically) 다시 선언합니다. `⟶`와 달리 이 판단은 직접 만든 `tm` 구문 범주 위에 세워지므로 `notation`이 아니라 `syntax`/`macro_rules`를 써야 합니다. 그래서 판단을 다시 표기법으로 출력하려면 여전히 `app_unexpander`가 필요합니다.

```lean
section
set_option hygiene false in
local macro_rules
  | `(<{ ⊢ $t ⦂ $T:ident }>) =>
      match T.getId.toString with
      | "Bool" => `(Tm.HasType <{ $t }> Ty.bool)
      | "Nat"  => `(Tm.HasType <{ $t }> Ty.nat)
      | _      => `(Tm.HasType <{ $t }> $T)
  | `(<{ ⊢ $t ⦂ ~$T }>) => `(Tm.HasType <{ $t }> $T)
```
::::

```lean
-- 위의 표기법으로 쓴 실제 정의입니다.
inductive Tm.HasType : Tm → Ty → Prop where
  | tru : <{ ⊢ true ⦂ Bool }>
  | fls : <{ ⊢ false ⦂ Bool }>
  | ite {t₁ t₂ t₃ : Tm} {τ : Ty}
      (h₁ : <{ ⊢ t₁ ⦂ Bool }>)
      (h₂ : <{ ⊢ t₂ ⦂ τ }>)
      (h₃ : <{ ⊢ t₃ ⦂ τ }>) :
      <{ ⊢ if t₁ then t₂ else t₃ ⦂ τ }>
  | zero : <{ ⊢ 0 ⦂ Nat }>
  | succ {t₁ : Tm} (h : <{ ⊢ t₁ ⦂ Nat }>) : <{ ⊢ succ t₁ ⦂ Nat }>
  | pred {t₁ : Tm} (h : <{ ⊢ t₁ ⦂ Nat }>) : <{ ⊢ pred t₁ ⦂ Nat }>
  | isZero {t₁ : Tm} (h : <{ ⊢ t₁ ⦂ Nat }>) : <{ ⊢ iszero t₁ ⦂ Bool }>
```

::::details "표기법 구현: 타이핑 관계"
```lean
-- 섹션이 끝난 뒤에 쓰기 위해, 위생성을 켠 채로 같은 규칙을
-- 다시 적습니다.
macro_rules
  | `(<{ ⊢ $t ⦂ $T:ident }>) =>
      match T.getId.toString with
      | "Bool" => `(Tm.HasType <{ $t }> Ty.bool)
      | "Nat"  => `(Tm.HasType <{ $t }> Ty.nat)
      | _      => `(Tm.HasType <{ $t }> $T)
  | `(<{ ⊢ $t ⦂ ~$T }>) => `(Tm.HasType <{ $t }> $T)

-- `Tm.HasType`/`Ty` 값을 `<{ ⊢ … ⦂ … }>` 표기법으로 다시 출력합니다:
-- `delabTy`
open Lean PrettyPrinter Delaborator SubExpr in
@[delab app.TM.Ty.bool, delab app.TM.Ty.nat]
def delabTy : Delab := whenPPOption getPPNotation do
  match_expr ← getExpr with
  | Ty.bool => `($(mkIdent `Bool):ident)
  | Ty.nat  => `($(mkIdent `Nat):ident)
  | _ => failure

@[app_unexpander Tm.HasType]
def Tm.HasType.unexpand : Lean.PrettyPrinter.Unexpander
  | `($_ <{ $t }> $T:ident) => `(<{ ⊢ $t ⦂ $T }>)
  | `($_ $t:ident $T:ident)  => `(<{ ⊢ $(⟨t.raw⟩) ⦂ $T }>)
  | `($_ $t $T)              => `(<{ ⊢ ~$t ⦂ ~$T }>)
  | _ => throw ()
end
```
::::

```lean
example : <{ ⊢ if false then 0 else succ 0 ⦂ Nat }> := by
  exact .ite .fls .zero (.succ .zero)
```

:::slidebreak
:::

::::full
타이핑 관계가 _보수적인_(또는 _정적인_) 근사라는 점을 깨닫는 것이 중요합니다. 타이핑 관계는 항이 축약될 때 무슨 일이 일어나는지는 고려하지 않습니다. 특히 항의 정규형의 타입을 계산하지 않습니다.
::::

:::terse
Typing is a _conservative_ (or _static_) approximation to behavior.

In particular, a term can be ill typed even though it steps to something
well typed.
:::

```lean
example : ¬ <{ ⊢ if false then 0 else true ⦂ Bool }> := by
  intro hc; inversion hc with | ite h₁ h₂ h₃ => inversion h₂

example :
    ¬ <{ ⊢ if iszero (succ 0) then succ false else true ⦂ Bool }> :=
  by intro hc; inversion hc with | ite h₁ h₂ h₃ => inversion h₂
```

::::::full
:::::exercise (rating := 1) (name := "succ_hastype_nat__hastype_nat") (optional := true)
```lean
example (t : Tm) (h : <{ ⊢ succ t ⦂ Nat }>) : <{ ⊢ t ⦂ Nat }> := by
  solution!
    inversion h with | succ hh => exact hh
```
:::::

::::::

## 정준형

다음 두 보조정리는 불리언 값과 숫자 값의 정의가 타이핑 관계와 일치한다는 근본적인 사실을 담고 있습니다. 즉 타입이 올바른 값 가운데 타입이 `Bool`인 값은 불리언 값이고, 타입이 `Nat`인 값은 숫자 값입니다.

```lean
theorem bool_canonical (t : Tm) (hT : <{ ⊢ t ⦂ Bool }>)
    (hv : Tm.IsValue t) : Tm.IsBValue t := by
  inversion hv with
  | inl hb => exact hb
  | inr hn => cases hn with
    | zero => inversion hT
    | succ t₀ h => inversion hT

theorem nat_canonical (t : Tm) (hT : <{ ⊢ t ⦂ Nat }>)
    (hv : Tm.IsValue t) : Tm.IsNValue t := by
  cases hv with
  | inl hb => inversion hb <;> inversion hT
  | inr hn => exact hn
```

## 진행

타이핑 관계에는 결정적으로 중요한 성질이 두 가지 있습니다.

첫째는 타입이 올바른 정규형은 막혀 있지 않다는 것입니다. 거꾸로 말하면, 항의 타입이 올바르다면 그 항은 값이거나 적어도 한 단계 진행할 수 있습니다. 이 성질을 _진행_이라고 합니다.

:::::exercise (rating := 3) (name := "finish_progress") (checkVisibility := false)

:::full
`progress` 성질의 형식적 증명을 완성하세요. (시작하기 전에 다음 연습문제에서 미리 제시한 비형식적 증명 부분을 꼭 이해하고 넘어가세요. 시간을 많이 아낄 수 있습니다.)
:::

```lean
theorem progress (t : Tm) (τ : Ty) (hT : <{ ⊢ t ⦂ τ }>) :
    Tm.IsValue t ∨ ∃ t', t ⟶ t' := by
  solution!
    induction hT with
    | tru => exact .inl (.inl .tru)
    | fls => exact .inl (.inl .fls)
    | zero => exact .inl (.inr .zero)
    | @ite t₁ t₂ t₃ T h₁ h₂ h₃ ih₁ ih₂ ih₃ =>
        right
        inversion ih₁ with
        | inl hv₁ =>
            cases bool_canonical t₁ h₁ hv₁ with
            | tru => exists t₂; exact .ifTrue
            | fls => exists t₃; exact .ifFalse
        | inr hs₁ => obtain ⟨t₁', h⟩ := hs₁
                     exists <{ if t₁' then t₂ else t₃ }>
                     exact .ifStep h
    | @succ t₁ h ih =>
        inversion ih with
        | inl hv =>
            exact .inl (.inr (.succ t₁ (nat_canonical t₁ h hv)))
        | inr hs =>
            obtain ⟨t', h'⟩ := hs
            exact .inr ⟨<{ succ t' }>, .succStep h'⟩
    | @pred t₁ h ih =>
        right
        inversion ih with
        | inl hv =>
            cases nat_canonical t₁ h hv with
            | zero => exists <{ 0 }>; exact .predZero
            | succ t₀ hn₀ => exact ⟨t₀, .predSucc hn₀⟩
        | inr hs =>
            obtain ⟨t', h'⟩ := hs
            exists <{ pred t' }>
            exact .predStep h'
    | @isZero t₁ h ih =>
        right
        inversion ih with
        | inl hv =>
            cases nat_canonical t₁ h hv with
            | zero => exists <{ true }>; exact .isZeroZero
            | succ t₀ hn₀ => exists <{ false }>; exact .isZeroSucc hn₀
        | inr hs =>
            obtain ⟨t', h'⟩ := hs
            exists <{ iszero t' }>
            exact .isZeroStep h'
```

:::gradeTheorem 3 progress
:::
:::::

::::quiz
여기서 정의한 _진행_ 성질과 {ref "Smallstep"}[Smallstep] 장의 _강한 진행_ 사이에는 어떤 관계가 있습니까?

(A) 차이가 없음 — 둘은 같은 것을 뜻함

(B) 진행이 강한 진행을 함의함

(C) 강한 진행이 진행을 함의함

(D) 아무 관계도 없음

(E) 잘 모르겠음
::::

:::quizSolution
(C) 강한 진행이 진행을 함의함
:::

::::::full
:::::exercise (rating := 3) (name := "finish_progress_informal") (level := Advanced) (optional := true) (manual := true)
이에 대응하는 비형식적 증명을 완성하세요.

:::dev "Benjamin Pierce (bcpierce00)"
Check the typesetting of this...
:::

_정리_: `⊢ t ⦂ T`이면, `t`는 값이거나, 아니면 어떤 `t'`에 대해 `t ⟶ t'`입니다.

_증명_: `⊢ t ⦂ T`의 유도에 대한 귀납법으로 증명합니다.

  - 유도의 마지막 규칙이 `ite`이면 `t = if t₁ then t₂ else t₃`이고, `⊢ t₁ ⦂ Bool`, `⊢ t₂ ⦂ T`, `⊢ t₃ ⦂ T`입니다. 귀납 가설에 의해 `t₁`은 값이거나, 아니면 `t₁`이 어떤 `t₁'`으로 한 단계 진행할 수 있습니다.

    - `t₁`이 값이면, 정준형 보조정리들과 `⊢ t₁ ⦂ Bool`이라는 사실로부터 `t₁`이 불리언 값(`Tm.IsBValue`), 즉 `true`이거나 `false`임을 알 수 있습니다. `t₁ = true`이면 `ifTrue`에 의해 `t`는 `t₂`로 한 단계 진행하고, `t₁ = false`이면 `ifFalse`에 의해 `t`는 `t₃`로 한 단계 진행합니다. 어느 쪽이든 `t`는 한 단계 진행할 수 있으며, 이것이 바로 보이려던 것입니다.

    - `t₁` 자체가 한 단계 진행할 수 있다면, `ifStep`에 의해 `t`도 한 단계 진행할 수 있습니다.

:::solution
```
- If the last rule in the derivation is `tru`, then `t = true`, which
  is a boolean value and hence a value.  The cases for `fls` and `zero`
  are similar.

- If the last rule in the derivation is `succ`, then `t = succ t₁`, with
  `⊢ t₁ ⦂ Nat`.  By the IH, either `t₁` is a value or else `t₁` can step
  to some `t₁'`.

  - If `t₁` is a value, then by the canonical forms lemma `t₁` is a
    numeric value (`Tm.IsNValue`), and hence `t` is also a numeric
    value (and hence a value) by `succ`.

  - If `t₁` can take a step, then by `succStep`, so can `t`.

- If the last rule in the derivation is `pred`, then `t = pred t₁`, with
  `⊢ t₁ ⦂ Nat`.  By the IH, either `t₁` is a value or else `t₁` can step
  to some `t₁'`.

  - If `t₁` is a value, then (by the same argument as in the previous
    case) it must be a numeric value (`Tm.IsNValue`).  By case
    analysis on the `Tm.IsNValue` judgment, there are two cases:

    - If `t₁ = 0`, then `t` can take a step by `predZero`.

    - Otherwise, `t₁ = succ t₁'`, with `t₁'` a numeric value
      (`Tm.IsNValue`).  Hence `t` can again take a step, this time by
      `predSucc`.

  - Finally, if `t₁` can take a step, then by `predStep`, so can `t`.

- If the last rule in the derivation is `isZero`, then `t = iszero t₁`,
  with `⊢ t₁ ⦂ Nat`.  By the IH, either `t₁` is a value or else `t₁` steps
  to some `t₁'`.

  - If `t₁` is a value, it must be a numeric value (`Tm.IsNValue`), and
    there are two cases to consider:

    - If `t₁ = 0`, then `t` can take a step by `isZeroZero`.

    - Otherwise, `t₁ = succ t₁'` where `t₁'` is a numeric value
      (`Tm.IsNValue`).  Hence `t` can take a step by `isZeroSucc`.

  - If `t₁` can take a step, then so can `t`, by `isZeroStep`.
```
:::

:::grade
```
GRADE_MANUAL 3: finish_progress_informal
```
:::
:::::

::::::

::::full
이 정리는 _모든_ 정규형이 값이었던 {ref "Smallstep"}[Smallstep] 장의 강한 진행 정리보다 더 흥미롭습니다. 여기서는 항이 막힐 수 있지만, 그것은 항의 타입이 잘못된 경우뿐입니다.
::::

::::quiz
간단히 복습해 봅시다. 이 장의 처음에 정의한 언어에서...

  - 타입이 올바른 정규형은 모두 값입니다.

(A) 참    (B) 거짓

:::quizSolution
참: 이것이 바로 진행 정리의 내용입니다.
:::
::::

::::quiz
이 언어에서...

  - 모든 값은 정규형입니다.

(A) 참    (B) 거짓

:::quizSolution
참: 값에 대한 귀납법으로 증명할 수 있습니다.
:::
::::

::::quiz
이 언어에서...

  - 단일 단계 축약 관계는 부분 함수입니다(즉, 결정적입니다).

(A) 참    (B) 거짓

:::quizSolution
참: 이것이 결정성 정리입니다.
:::
::::

::::quiz
이 언어에서...

  - 단일 단계 축약 관계는 _전함수_입니다.

(A) 참    (B) 거짓

:::quizSolution
거짓: 정규형은 아무것으로도 축약되지 않습니다.
:::
::::

## 타입 보존

타이핑의 두 번째 핵심 성질은, 타입이 올바른 항이 한 단계 진행하면 그 결과도 (같은 타입의) 타입이 올바른 항이라는 것입니다.

:::::exercise (rating := 2) (name := "finish_preservation") (checkVisibility := false)

:::full
`preservation` 성질의 형식적 증명을 완성하세요. (이번에도 먼저 다음 연습문제의 비형식적 증명 조각을 꼭 이해하고 넘어가세요.)
:::

```lean
theorem preservation (t t' : Tm) (τ : Ty) (hT : <{ ⊢ t ⦂ τ }>)
    (he : t ⟶ t') : <{ ⊢ t' ⦂ τ }> := by
  solution!
    induction hT generalizing t' with
    | tru => inversion he
    | fls => inversion he
    | zero => inversion he
    | ite h₁ h₂ h₃ ih₁ ih₂ ih₃ =>
        inversion he with
        | ifTrue => exact h₂
        | ifFalse => exact h₃
        | ifStep hc => exact .ite (ih₁ _ hc) h₂ h₃
    | succ h ih =>
        inversion he with
        | succStep hs => exact .succ (ih _ hs)
    | pred h ih =>
        inversion he with
        | predZero => exact .zero
        | predSucc hv => inversion h with | succ hh => exact hh
        | predStep hs => exact .pred (ih _ hs)
    | isZero h ih =>
        inversion he with
        | isZeroZero => exact .tru
        | isZeroSucc hv => exact .fls
        | isZeroStep hs => exact .isZero (ih _ hs)
```

:::gradeTheorem 2 preservation
:::
:::::

::::::full
:::::exercise (rating := 3) (name := "finish_preservation_informal") (level := Advanced) (optional := true) (manual := true)
다음 비형식적 증명을 완성하세요.

_정리_: `⊢ t ⦂ T`이고 `t ⟶ t'`이면 `⊢ t' ⦂ T`입니다.

_증명_: `⊢ t ⦂ T`의 유도에 대한 귀납법으로 증명합니다.

  - 유도의 마지막 규칙이 `ite`이면 `t = if t₁ then t₂ else t₃`이고, `⊢ t₁ ⦂ Bool`, `⊢ t₂ ⦂ T`, `⊢ t₃ ⦂ T`입니다.

    작은 걸음 축약 관계의 규칙들을 살펴보고 `t`가 `if ...` 꼴이라는 점을 떠올리면, `t ⟶ t'`을 증명하는 데 쓰였을 수 있는 규칙은 `ifTrue`, `ifFalse`, `ifStep`뿐임을 알 수 있습니다.

    - 마지막 규칙이 `ifTrue`였다면 `t' = t₂`입니다. 그런데 `⊢ t₂ ⦂ T`임을 알고 있으므로 증명이 끝납니다.

    - 마지막 규칙이 `ifFalse`였다면 `t' = t₃`입니다. 그런데 `⊢ t₃ ⦂ T`임을 알고 있으므로 증명이 끝납니다.

    - 마지막 규칙이 `ifStep`이었다면 `t' = if t₁' then t₂ else t₃`이고, 여기서 `t₁ ⟶ t₁'`입니다. `⊢ t₁ ⦂ Bool`임을 알고 있으므로, 귀납 가설에 의해 `⊢ t₁' ⦂ Bool`입니다. 그러면 `ite` 규칙에 의해 원하던 대로 `⊢ if t₁' then t₂ else t₃ ⦂ T`를 얻습니다.

:::solution
```
- If the last rule in the derivation were `tru`, then `t = true`.
  However, `true` does not step to anything, so this case is vacuously
  true.

- Similarly, neither `fls` nor `zero` could be the final rule in the
  derivation.

- If the last rule in the derivation is `succ`, then `t = succ t₁` with
  `⊢ t₁ ⦂ Nat` and `T = Nat`.  The only rule which could have been used to
  show that `t` steps is `succStep`, in which case `t₁` steps to some
  `t₁'`.  So, by the IH, `⊢ t₁' ⦂ Nat`, and hence `t' = succ t₁'` also has
  type `Nat` by `succ`.

- If the last rule in the derivation is `pred`, then `t = pred t₁` with
  `⊢ t₁ ⦂ Nat`.  There are only three rules which could have been the last
  rule in the derivation of `pred t₁ ⟶ t'`.

  - If the last rule was `predZero`, then `t' = 0` which has type `Nat`.

  - If the last rule was `predSucc`, then `t₁ = succ t'`; by inversion
    on the fact that `⊢ t₁ ⦂ Nat` it follows that `⊢ t' ⦂ Nat` as well.

  - If the last rule was `predStep`, then `t₁` steps to some `t₁'`; by the
    IH `⊢ t₁' ⦂ Nat`, and so `pred t₁'` has type `Nat` as well by
    `pred`.

- If the last rule in the derivation is `isZero`, then `t = iszero t₁`
  with `⊢ t₁ ⦂ Nat` and `T = Bool`.  There are only three rules which
  could have been the last rule in the derivation of `iszero t₁ ⟶ t'`.

  - If the last rule was `isZeroZero`, then `t' = true` which has type
    `Bool`.

  - If the last rule was `isZeroSucc`, then `t' = false` which has type
    `Bool`.

  - If the last rule was `isZeroStep`, then `t₁` steps to some `t₁'`.  By
    the IH, `⊢ t₁' ⦂ Nat` as well, and hence `t' = iszero t₁'` has type
    `Bool` by `isZero`.
```
:::

:::grade
```
GRADE_MANUAL 3: finish_preservation_informal
```
:::
:::::

::::::

::::::full
:::::exercise (rating := 3) (name := "preservation_alternate_proof")
이번에는 같은 성질을 타이핑 유도가 아니라 _평가_ 유도에 대한 귀납법으로 다시 증명하세요. 먼저 위 증명들의 처음 몇 줄을 주의 깊게 읽고 생각해 보면서, 각 줄이 무슨 일을 하는지 확실히 이해하세요. 이 증명의 준비 과정은 비슷하지만 완전히 같지는 않습니다.

```lean
theorem preservation' (t t' : Tm) (τ : Ty) (hT : <{ ⊢ t ⦂ τ }>)
    (he : t ⟶ t') : <{ ⊢ t' ⦂ τ }> := by
  solution!
    induction he generalizing τ with
    | ifTrue => cases hT with | ite h₁ h₂ h₃ => exact h₂
    | ifFalse => cases hT with | ite h₁ h₂ h₃ => exact h₃
    | ifStep hc ih =>
        cases hT with | ite h₁ h₂ h₃ => exact .ite (ih .bool h₁) h₂ h₃
    | succStep hs ih =>
        cases hT with | succ h => exact .succ (ih .nat h)
    | predZero => cases hT with | pred h => exact .zero
    | predSucc hv =>
        cases hT with | pred h => cases h with | succ hh => exact hh
    | predStep hs ih =>
        cases hT with | pred h => exact .pred (ih .nat h)
    | isZeroZero => cases hT with | isZero h => exact .tru
    | isZeroSucc hv => cases hT with | isZero h => exact .fls
    | isZeroStep hs ih =>
        cases hT with | isZero h => exact .isZero (ih .nat h)
```

:::gradeTheorem 3 preservation'
:::
:::::

::::::

::::full
보존 정리는 흔히 _주어 축약(subject reduction)_이라고도 부릅니다. 타이핑 관계의 "주어"가 축약될 때 무슨 일이 일어나는지 알려 주기 때문입니다. 이 용어는 타이핑 진술을 하나의 문장으로 보고, 항을 주어로, 타입을 술어로 생각하는 데서 나왔습니다.
::::

## 타입 건전성

진행과 보존을 합치면, 타입이 올바른 항은 결코 막힌 상태에 이를 수 없음을 알 수 있습니다.

```lean
def Tm.MultiStep (t₁ t₂ : Tm) : Prop := Multi Tm.Step t₁ t₂

scoped notation:40 t₁:41 " ⟶* " t₂:41 => Tm.MultiStep t₁ t₂

theorem soundness (t t' : Tm) (τ : Ty) (hT : <{ ⊢ t ⦂ τ }>)
    (hm : t ⟶* t') : ¬ Tm.IsStuck t' := by
  induction hm generalizing τ with
  | refl a =>
      intro hst; obtain ⟨hnf, hnv⟩ := hst
      cases progress a τ hT with
      | inl hv => exact hnv hv
      | inr hs => exact hnf hs
  | step a b c h₁ h₂ ih => exact ih τ (preservation a b τ hT h₁)
```

::::quiz
축약 관계에 다음 두 규칙을 새로 추가한다고 합시다.
```
| predTrue  : pred true  ⟶ pred false
| predFalse : pred false ⟶ pred true
```
이 규칙들이 있을 때 다음 성질 중 어떤 것이 여전히 참일까요? (그렇다면 1, 아니라면 2를 고르세요.)

  - `Tm.Step`의 결정성
  - 진행
  - 보존

:::quizSolution
세 성질 모두 여전히 참입니다.
:::
::::

::::quiz
이번에는 그 대신 타이핑 관계에 다음과 같은 새 규칙을 추가한다고 합시다.
```
| ifFunny : ⊢ t₂ ⦂ Nat → ⊢ if true then t₂ else t₃ ⦂ Nat
```
이 규칙이 있을 때 다음 성질 중 어떤 것이 여전히 참일까요?

  - `Tm.Step`의 결정성
  - 진행
  - 보존

:::quizSolution
세 성질 모두 여전히 참입니다.
:::
::::

# 추가 연습문제

:::suppressPreviousHeaderWhenTerse
:::

::::::full
:::::exercise (rating := 3) (name := "subject_expansion")
주어 축약 성질을 보고 나면, 그 반대 성질인 주어 _확장(expansion)_도 성립하는지 궁금해질 수 있습니다. 즉 `t ⟶ t'`이고 `⊢ t' ⦂ T`이면 언제나 `⊢ t ⦂ T`일까요? 그렇다면 증명하세요. 그렇지 않다면 반례를 드세요.

:::solution
```
Subject expansion does not hold in this language (or most interesting
languages).  For example, `if false then true else 0` is ill typed, but
it reduces to the well-typed term `0`.
```
:::

```lean
theorem subject_expansion :
    (∀ (t t' : Tm) (τ : Ty), t ⟶ t' ∧ <{ ⊢ t' ⦂ τ }> → <{ ⊢ t ⦂ τ }>)
    ∨ ¬ (∀ (t t' : Tm) (τ : Ty),
          t ⟶ t' ∧ <{ ⊢ t' ⦂ τ }> → <{ ⊢ t ⦂ τ }>) := by
  solution!
    right
    intro hse
    have hT : <{ ⊢ if false then true else 0 ⦂ Nat }> :=
      hse <{ if false then true else 0 }> <{ 0 }> .nat
        ⟨.ifFalse, .zero⟩
    inversion hT with | ite h₁ h₂ h₃ => inversion h₂

end TM
```

:::gradeTheorem 3 TM.subject_expansion
:::
:::::

::::::

::::full
다음은 _사고 연습문제_입니다. 각 변경에 대해 결정성 / 진행 / 보존 중 어떤 것이 여전히 성립하는지 말하고, 깨지는 성질이 있으면 반례를 드세요. (이 연습문제들은 수동으로 채점하며, 완성할 Lean 코드는 없습니다.)
::::

:::dev
```
HIDE: Two further variations kept for the instructors only (they overlap
with the two quizzes in the Type Soundness section above).

variation1a (EX2M?): add the two step rules
  predTrue  : pred true  ⟶ pred false
  predFalse : pred false ⟶ pred true
-- Determinism, Progress, and Preservation all remain true.

variation1b (EX2M?): add the typing rule
  ifFunny : ⊢ t₂ ⦂ Nat → ⊢ if true then t₂ else t₃ ⦂ Nat
-- Determinism, Progress, and Preservation all remain true.
```
:::

::::::full
:::::exercise (rating := 2) (name := "variation1") (manual := true)
타이핑 관계에 다음과 같은 새 규칙을 추가한다고 합시다.
```
succBool : ⊢ t ⦂ Bool → ⊢ succ t ⦂ Bool
```
이 규칙이 있을 때 다음 성질 중 어떤 것이 여전히 참일까요? 각 성질에 대해 "여전히 참" 또는 "거짓이 됨"이라고 적으세요. 거짓이 되는 성질에는 반례를 드세요.

  - `Tm.Step`의 결정성
  - 진행
  - 보존

:::solution
```
- Determinism: remains true (the `step` relation is unchanged).
- Progress: becomes false — `succ true` is now well typed (`⊢ succ true ⦂
  Bool`) but is stuck.
- Preservation: remains true.
```
:::

:::grade
```
GRADE_MANUAL 2: variation1
```
:::
:::::

:::::exercise (rating := 2) (name := "variation2") (manual := true)
이번에는 그 대신 `Tm.Step` 관계에 다음과 같은 새 규칙을 추가한다고 합시다.
```
funny1 : if true then t₂ else t₃ ⟶ t₃
```
이 규칙이 있을 때 위의 성질 중 어떤 것이 거짓이 될까요? 거짓이 되는 성질마다 반례를 드세요.

:::solution
```
- Determinism: becomes false — `if true then 0 else (succ 0)` can now step
  to either `0` (ifTrue) or `succ 0` (funny1).
- Progress and preservation: remain true.
```
:::

:::grade
```
GRADE_MANUAL 2: variation2
```
:::
:::::

:::::exercise (rating := 2) (name := "variation3") (optional := true)
이번에는 그 대신 다음 규칙을 추가한다고 합시다.
```
funny2 : t₂ ⟶ t₂' → if t₁ then t₂ else t₃ ⟶ if t₁ then t₂' else t₃
```
이 규칙이 있을 때 위의 성질 중 어떤 것이 거짓이 될까요? 거짓이 되는 성질마다 반례를 드세요.

:::solution
```
Determinism becomes false (e.g. `if false then (pred 0) else (succ 0)`
can step by either `ifFalse` or the new rule).  Progress and
preservation remain true.
```
:::
:::::

:::::exercise (rating := 2) (name := "variation4") (optional := true)
이번에는 그 대신 다음 규칙을 추가한다고 합시다.
```
funny3 : pred false ⟶ pred (pred false)
```
이 규칙이 있을 때 위의 성질 중 어떤 것이 거짓이 될까요? 거짓이 되는 성질마다 반례를 드세요.

:::solution
```
All three properties remain true.
```
:::
:::::

:::::exercise (rating := 2) (name := "variation5") (optional := true)
이번에는 그 대신 다음 규칙을 추가한다고 합시다.
```
funny4 : ⊢ 0 ⦂ Bool
```
이 규칙이 있을 때 위의 성질 중 어떤 것이 거짓이 될까요? 거짓이 되는 성질마다 반례를 드세요.

:::solution
```
Progress becomes false: `if 0 then true else true` has type `Bool`, is a
   normal form, and is not a value.
```
:::
:::::

:::::exercise (rating := 2) (name := "variation6") (optional := true)
이번에는 그 대신 다음 규칙을 추가한다고 합시다.
```
funny5 : ⊢ pred 0 ⦂ Bool
```
이 규칙이 있을 때 위의 성질 중 어떤 것이 거짓이 될까요? 거짓이 되는 성질마다 반례를 드세요.

:::solution
```
Preservation becomes false: `pred 0` has type `Bool` and steps to `0`,
   which does not have type `Bool`.
```
:::
:::::

:::::exercise (rating := 3) (name := "more_variations") (optional := true)
위와 같은 식으로 여러분만의 연습문제를 만들어 보세요. 성질을 골라서 깨뜨리는 방법, 즉 성질 중 하나만 깨뜨리고 나머지는 그대로 두도록 정의를 바꾸는 방법을 찾아보세요.
:::::

::::::

:::dev PotentialImprovement
How about turning this into variation9?
:::

::::::full
:::::exercise (rating := 1) (name := "remove_pred0") (manual := true)
축약 규칙 `predZero`는 조금 직관에 어긋납니다. `0`의 전자(predecessor)를 `0`으로 정의하기보다는 정의되지 않은 것으로 두는 편이 더 자연스럽다고 느낄 수도 있습니다. `Tm.Step`의 정의에서 이 규칙을 그냥 제거하는 것만으로 그렇게 만들 수 있을까요? 그렇게 하면 다른 곳에 어떤 문제가 생길까요?

:::solution
```
Yes, but doing this would break the progress property.  A better way would
be to raise an exception in this case, but this requires that we add
exceptions to the language we're formalizing!
```
:::

:::grade
```
GRADE_MANUAL 1: remove_pred0
```
:::
:::::

:::::exercise (rating := 4) (name := "prog_pres_bigstep") (level := Advanced) (manual := true)
평가 관계가 큰 걸음 방식으로 정의되어 있다고 합시다. 진행 성질과 보존 성질에 적절히 대응하는 성질을 진술하세요. (증명할 필요는 없습니다.)

여러분이 진술한 두 성질 중 어느 쪽에든 한계가 보이나요? 종료하지 않는 프로그램도 허용하나요? 보존과 진행을 진술할 때 작은 걸음 의미론을 선호하는 이유는 무엇일까요?

:::solution
```
The type preservation property for the big-step semantics is similar to
the one we gave for the small-step semantics: if a well-typed term
evaluates to some final value, then this value has the same type as the
original term.  The proof is similar to the one we gave.  However,
preservation for small-step semantics implies that all intermediate states
(i.e., all states reachable in multi-step) are well typed, whereas big-step
semantics only relates a term to its final evaluation result, with no
notion of "intermediate state" about which preservation can make
guarantees.

The situation with the progress property is more interesting.  A direct
analog (if a term is well typed then it evaluates to some other term)
makes a much stronger claim than the progress theorem we have given: it
says that every well-typed term can be evaluated to some final value — that
is, that evaluation always terminates on well-typed terms.  For arithmetic
expressions, this happens to be the case, but for more interesting
languages (languages involving general recursion, for example) it will
often not be true.  For such languages, we simply have no progress property
in the big-step style: in effect, there is no way to tell the difference
between reaching an error state and failing to terminate.  This is one
reason that language theorists generally prefer the small-step style.
```
:::

:::grade
```
GRADE_MANUAL 6: prog_pres_bigstep
```
:::
:::::

::::::

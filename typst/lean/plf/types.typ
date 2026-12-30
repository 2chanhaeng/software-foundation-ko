// Types: 타입 시스템: 이 판의 몫. 본문은 /common/plf/types.typ에 있고, 이 파일은 이 판의 레이블(ids),
// 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/plf/types.typ": types
#show: chapter

#let ids = (
  "Types": <plf-Types>,
  "타입이 있는 산술식": <plf-Types--1>,
  "구문": <plf-Types--1-1>,
  "연산 의미론": <plf-Types--1-2>,
  "정규형과 값": <plf-Types--1-3>,
  "타이핑": <plf-Types--1-4>,
  "진행": <plf-Types--1-6>,
  "타입 보존": <plf-Types--1-7>,
  "타입 건전성": <plf-Types--1-8>,
  "Smallstep": <plf-Smallstep>,
)

#let tokens = (
  "step": [`Tm.Step`],
  "succ true": (body: [`succ true`], batchim: false),
  "|-- t ∈ T": (body: [`⊢ t ⦂ T`], batchim: true),
  "t --> t'": (body: [`t ⟶ t'`], batchim: true),
  "T_If": (body: [`ite`], batchim: true),
  "t = if t₁ then t₂ else t₃": (body: [`t = if t₁ then t₂ else t₃`], batchim: true),
  "|-- t₁ ∈ Bool, |-- t₂ ∈ T, |-- t₃ ∈ T": [`⊢ t₁ ⦂ Bool`, `⊢ t₂ ⦂ T`, `⊢ t₃ ⦂ T`],
  "ST_If": [`ifStep`],
  "if ...": [`if ...`],
  "ST_IfTrue, ST_IfFalse, ST_If": [`ifTrue`, `ifFalse`, `ifStep`],
  "ST_IfTrue": [`ifTrue`],
  "t' = t₂": [`t' = t₂`],
  "|-- t₂ ∈ T": [`⊢ t₂ ⦂ T`],
  "ST_IfFalse": [`ifFalse`],
  "t' = t₃": [`t' = t₃`],
  "|-- t₃ ∈ T": [`⊢ t₃ ⦂ T`],
  "|-- t' ∈ T": (body: [`⊢ t' ⦂ T`], batchim: true),
)

#let parts = (
  // Types
  "Types 1": [
다음으로 다룰 큰 주제는 _타입 시스템_, 즉 식을 그 결과의 "모양"에 따라 분류하는 정적 프로그램 분석입니다. 상상할 수 있는 가장 단순한 언어에 타입을 붙인 버전부터 시작해서, 타입과 타이핑 규칙의 기본 개념, 그리고 타입 시스템에 관한 핵심 정리인 _타입 보존(type preservation)_과 _진행(progress)_을 소개하겠습니다. 다음 장에서는 모든 현대 함수형 프로그래밍 언어(Lean도 예외가 아닙니다!)의 핵심에 자리한 _단순 타입 람다 계산법(STLC)_으로 넘어갑니다.
],
  // 타입이 있는 산술식
  "타입이 있는 산술식 1": [
타입 시스템 이야기를 시작하기 위해, 늘 그렇듯 아주 작은 장난감 언어부터 살펴봅시다. 이 언어에서는 프로그램이 실행 시간 타입 오류 때문에 잘못될 가능성이 있어야 하므로, 숫자와 불리언이라는 두 종류의 데이터를 두되, 모든 연산이 두 종류의 데이터 모두에 대해 정의되지는 않도록 합니다. 예를 들어 `5 + true`나 `if 42 then 0 else 1` 같은 프로그램 항은 정의되지 않은 연산자와 데이터 타입의 조합을 사용합니다.
],
  // 구문
  "tm": [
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

==== 표기법 <plf-Types--1-1-1>

항을 날것의 생성자로 적으면(`.ite .fls .zero (.succ .zero)`) 금세 읽기 어려워집니다. 그래서 위의 비형식적 문법을 그대로 본뜬 _구체 구문_을 도입해, 항을 `<{ … }>` 안에 적을 수 있게 합니다(예를 들어 `<{ if false then 0 else succ 0 }>`). 맨 식별자는 Lean 항으로 그대로 끼워 넣어지고(그래서 변수 `t`는 그냥 `t`라고 씁니다), `~e`는 임의의 Lean 식으로 탈출하며, `( … )`는 묶음을 나타냅니다.

아래 선언들이 정확히 어떻게 동작하는지까지 이해할 필요는 없습니다.

#details(summary: [표기법 구현])[
이 권의 모든 대상 언어는 같은 방식으로 구문을 정의합니다. 그 패턴은 다음과 같습니다.

- `declare_syntax_cat`은 Lean의 문법에 새 비단말 기호를 추가합니다. 여기서 추가하는 것은 이 장 언어의 항을 나타내는 `tm`입니다.
- 각 `syntax` 선언은 그 비단말 기호의 생성 규칙 하나를 우선순위를 지정하는 표시와 함께 선언하고, 마지막 선언은 Lean이 항을 기대하는 자리에 `tm`이 나타날 수 있게 해 주는 `<{ … }>` 괄호를 선언합니다.
- 그런 다음 `macro_rules`가 이렇게 만들어진 구문 형태를 `Tm`의 대응하는 생성자로 변환합니다.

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
]

==== 값 <plf-Types--1-1-2>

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
],
  // 연산 의미론
  "step": [
먼저 단일 단계 관계를 비형식적으로 적으면 다음과 같습니다.

#display(centered: true, ```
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
```)

형식적인 규칙은 아래와 같습니다. 이번에는 지금까지와는 다른 방식으로 정의합니다. 생성자 안에서 관계 자신의 표기법(`⟶`)을 사용하는 것입니다. 이를 위해 `Tm.Step`을 `section` 안에서 정의하고, 그 섹션 안에서 `⟶`에 대해 `set_option hygiene false`를 사용해 생성자가 이 구문으로 읽히도록 합니다. `section`이 닫힌 뒤에는 앞에서 해 왔던 것처럼 `scoped notation`을 사용합니다.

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

`predSucc`과 `isZeroSucc`에 있는 `Tm.IsNValue` 전제는 결정성을 위해 필요합니다(아래의 선택 연습문제에서 증명합니다).
],
  "연산 의미론 1": ```
succ (if true then true else true)
```,
  // 정규형과 값
  "stuck": [
```lean
def Tm.IsNormalForm (t : Tm) : Prop := _root_.IsNormalForm Tm.Step t

def Tm.IsStuck (t : Tm) : Prop := Tm.IsNormalForm t ∧ ¬ Tm.IsValue t
```

#exercise(stars: 2, name: "some_term_is_stuck")[
```lean
theorem some_term_is_stuck : ∃ t, Tm.IsStuck t := by
  sorry
```
]
],
  "value_is_nf": [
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

#exercise(stars: 3, name: "value_is_nf")[
(힌트: 이 증명을 진행하다 보면 숫자 값이라고 알려진 항에 대해 추론하기 위해 귀납법을 써야 하는 지점에 이르게 됩니다. 이 귀납법은 항 자체에 대해 할 수도 있고, 그 항이 숫자 값이라는 증거에 대해 할 수도 있습니다. 어느 쪽으로도 증명은 되지만, 한쪽이 다른 쪽보다 꽤 짧다는 것을 알게 될 것입니다. 연습을 위해 두 방법 모두로 증명을 완성해 보세요.)

```lean
theorem value_is_nf (t : Tm)
    (h : Tm.IsValue t) : Tm.IsNormalForm t := by
  sorry
```

힌트에서 말한 "다른 방법"은 같은 사실을, 항이 숫자 값이라는 증거가 아니라 항 자체에 대한 귀납법으로 증명합니다. 이 방법으로도 증명은 되지만, 위에서 `nvalue_is_nf`를 거친 방법보다 조금 깁니다.

```lean
theorem value_is_nf' (t : Tm)
    (h : Tm.IsValue t) : Tm.IsNormalForm t := by
  sorry
```
]

#exercise(stars: 3, name: "step_deterministic", optional: true)[
`value_is_nf`(여기서는 `nvalue_is_nf`)를 사용해 `Tm.Step` 관계도 결정적임을 보이세요.

```lean
theorem step_deterministic : Deterministic Tm.Step := by
  sorry
```
]

#quiz[
다음 항은 막힌 항입니까?

```
iszero (if true then (succ 0) else 0)
```

(A) 예    (B) 아니요

#solution[
(B) 아니요
]
]

#quiz[
이 항은 어떨까요? 막힌 항입니까?

```
if (succ 0) then true else false
```

(A) 예    (B) 아니요

#solution[
(A) 예
]
]

#quiz[
이 항은 어떨까요? 막힌 항입니까?

```
succ (succ 0)
```

(A) 예    (B) 아니요

#solution[
(B) 아니요
]
]

#quiz[
이 항은 어떨까요? 막힌 항입니까?

```
succ (if true then true else true)
```

(A) 예    (B) 아니요

(힌트: `Tm.Step` 관계는 한 단계 진행하는 식이 전체적으로 말이 되는지는 신경 쓰지 않는다는 점에 주목하세요. 단지 _다음_ 축약 단계의 연산이 올바른 종류의 피연산자에 적용되는지만 확인합니다.)

#solution[
(B) 아니요
]
]

_선택 사항인 여담으로, 단계 관계를 연습하기에는 좋지만 주된 전개와는 거리가 있는 내용입니다._ 여기서는 또 다른 단계 관계 `⇢`와 그 관계의 단계 _함수_를 정의합니다.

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
],
  // 타이핑
  "ty": [
_타이핑 관계_ `⊢ t ⦂ τ`는 항을 그 결과의 타입과 연관 짓습니다. 비형식적 표기법에서는 흔히 `⊢ t ⦂ τ`로 쓰고 "`t`는 타입 `τ`를 가진다"라고 읽습니다. `⊢` 기호는 "턴스타일(turnstile)"이라고 부릅니다. 항과 그 타입 사이의 `⦂`는 (보통의 `:` 기호와는 다른) 타입 전용 콜론 글리프이며, 편집기에서는 Lean 입력 약어 `\:t`나 `\typecolon`으로 입력합니다. 뒤에서는 턴스타일 왼쪽에 하나 이상의 "문맥" 인자를 추가로 적는, 더 풍부한 타이핑 관계를 보게 됩니다. 지금은 문맥이 항상 비어 있습니다.

#display(centered: true, ```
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
```)

형식적인 규칙은 다음과 같습니다.

타이핑 판단은 `<{ ⊢ t ⦂ T }>`로 씁니다. 판단 전체를 `<{ … }>`로 감싸고, 항은 대상 언어의 문법으로 적으며(변수는 그냥 쓰고, 안쪽에 `<{ }>`를 다시 쓰지 않습니다), 타입은 `Bool`/`Nat`으로 적습니다(타입 변수는 그대로 끼워 넣고, `~T`는 Lean의 `Ty`로 탈출합니다). `Tm.Step`과 마찬가지로 이 관계도 자신의 표기법을 사용해 정의합니다. 표기법의 자세한 정의는 아래 상자 안에 접어 두었습니다.

```lean
inductive Ty where
  | bool
  | nat

syntax:max "<{ " "⊢ " tm " ⦂ " ident " }>" : term
syntax:max "<{ " "⊢ " tm " ⦂ " "~" term:max " }>" : term
```

#details(summary: [표기법 구현: 타이핑 관계])[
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
]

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

#details(summary: [표기법 구현: 타이핑 관계])[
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
]

```lean
example : <{ ⊢ if false then 0 else succ 0 ⦂ Nat }> := by
  exact .ite .fls .zero (.succ .zero)
```
],
  "not_has_type": [
```lean
example : ¬ <{ ⊢ if false then 0 else true ⦂ Bool }> := by
  intro hc; inversion hc with | ite h₁ h₂ h₃ => inversion h₂

example :
    ¬ <{ ⊢ if iszero (succ 0) then succ false else true ⦂ Bool }> :=
  by intro hc; inversion hc with | ite h₁ h₂ h₃ => inversion h₂
```

#exercise(stars: 1, name: "succ_hastype_nat__hastype_nat", optional: true)[
```lean
example (t : Tm) (h : <{ ⊢ succ t ⦂ Nat }>) : <{ ⊢ t ⦂ Nat }> := by
  sorry
```
]

=== 정준형 <plf-Types--1-5>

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
],
  // 진행
  "progress": none,
  "연습문제 finish_progress": body => exercise(stars: 3, name: "finish_progress", body),
  "progress 2": ```lean
theorem progress (t : Tm) (τ : Ty) (hT : <{ ⊢ t ⦂ τ }>) :
    Tm.IsValue t ∨ ∃ t', t ⟶ t' := by
  sorry
```,
  "진행 1": [
#quiz[
여기서 정의한 _진행_ 성질과 #link(<plf-Smallstep>)[Smallstep] 장의 _강한 진행_ 사이에는 어떤 관계가 있습니까?

(A) 차이가 없음 — 둘은 같은 것을 뜻함

(B) 진행이 강한 진행을 함의함

(C) 강한 진행이 진행을 함의함

(D) 아무 관계도 없음

(E) 잘 모르겠음

#solution[
(C) 강한 진행이 진행을 함의함
]
]
],
  "연습문제 finish_progress_informal": body => exercise(stars: 3, name: "finish_progress_informal", level: "advanced", optional: true, manual: true, body),
  "진행 2": [
- `t₁`이 값이면, 정준형 보조정리들과 `⊢ t₁ ⦂ Bool`이라는 사실로부터 `t₁`이 불리언 값(`Tm.IsBValue`), 즉 `true`이거나 `false`임을 알 수 있습니다. `t₁ = true`이면 `ifTrue`에 의해 `t`는 `t₂`로 한 단계 진행하고, `t₁ = false`이면 `ifFalse`에 의해 `t`는 `t₃`로 한 단계 진행합니다. 어느 쪽이든 `t`는 한 단계 진행할 수 있으며, 이것이 바로 보이려던 것입니다.
],
  "진행 3": none,
  "manual_grade_for_finish_progress_informal": none,
  "진행 4": [
#quiz[
간단히 복습해 봅시다. 이 장의 처음에 정의한 언어에서\...

- 타입이 올바른 정규형은 모두 값입니다.

(A) 참    (B) 거짓

#solution[
참: 이것이 바로 진행 정리의 내용입니다.
]
]

#quiz[
이 언어에서\...

- 모든 값은 정규형입니다.

(A) 참    (B) 거짓

#solution[
참: 값에 대한 귀납법으로 증명할 수 있습니다.
]
]

#quiz[
이 언어에서\...

- 단일 단계 축약 관계는 부분 함수입니다(즉, 결정적입니다).

(A) 참    (B) 거짓

#solution[
참: 이것이 결정성 정리입니다.
]
]

#quiz[
이 언어에서\...

- 단일 단계 축약 관계는 _전함수_입니다.

(A) 참    (B) 거짓

#solution[
거짓: 정규형은 아무것으로도 축약되지 않습니다.
]
]
],
  // 타입 보존
  "preservation": none,
  "연습문제 finish_preservation": body => exercise(stars: 2, name: "finish_preservation", body),
  "preservation 2": ```lean
theorem preservation (t t' : Tm) (τ : Ty) (hT : <{ ⊢ t ⦂ τ }>)
    (he : t ⟶ t') : <{ ⊢ t' ⦂ τ }> := by
  sorry
```,
  "타입 보존 1": none,
  "연습문제 finish_preservation_informal": body => exercise(stars: 3, name: "finish_preservation_informal", level: "advanced", optional: true, manual: true, body),
  "타입 보존 2": [
_정리_: `⊢ t ⦂ T`이고 `t ⟶ t'`이면 `⊢ t' ⦂ T`입니다.
],
  "타입 보존 3": [
- 마지막 규칙이 `ifStep`이었다면 `t' = if t₁' then t₂ else t₃`이고, 여기서 `t₁ ⟶ t₁'`입니다. `⊢ t₁ ⦂ Bool`임을 알고 있으므로, 귀납 가설에 의해 `⊢ t₁' ⦂ Bool`입니다. 그러면 `ite` 규칙에 의해 원하던 대로 `⊢ if t₁' then t₂ else t₃ ⦂ T`를 얻습니다.
],
  "타입 보존 4": none,
  "manual_grade_for_finish_preservation_informal": none,
  "연습문제 preservation_alternate_proof": body => exercise(stars: 3, name: "preservation_alternate_proof", body),
  "preservation'": ```lean
theorem preservation' (t t' : Tm) (τ : Ty) (hT : <{ ⊢ t ⦂ τ }>)
    (he : t ⟶ t') : <{ ⊢ t' ⦂ τ }> := by
  sorry
```,
  "preservation' 2": none,
  // 타입 건전성
  "multistep": [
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

#quiz[
축약 관계에 다음 두 규칙을 새로 추가한다고 합시다.

```
| predTrue  : pred true  ⟶ pred false
| predFalse : pred false ⟶ pred true
```

이 규칙들이 있을 때 다음 성질 중 어떤 것이 여전히 참일까요? (그렇다면 1, 아니라면 2를 고르세요.)

- `Tm.Step`의 결정성
- 진행
- 보존

#solution[
세 성질 모두 여전히 참입니다.
]
]

#quiz[
이번에는 그 대신 타이핑 관계에 다음과 같은 새 규칙을 추가한다고 합시다.

```
| ifFunny : ⊢ t₂ ⦂ Nat → ⊢ if true then t₂ else t₃ ⦂ Nat
```

이 규칙이 있을 때 다음 성질 중 어떤 것이 여전히 참일까요?

- `Tm.Step`의 결정성
- 진행
- 보존

#solution[
세 성질 모두 여전히 참입니다.
]
]

== 추가 연습문제 <plf-Types--2>
],
  "연습문제 subject_expansion": body => exercise(stars: 3, name: "subject_expansion", body),
  "subject_expansion": ```lean
theorem subject_expansion :
    (∀ (t t' : Tm) (τ : Ty), t ⟶ t' ∧ <{ ⊢ t' ⦂ τ }> → <{ ⊢ t ⦂ τ }>)
    ∨ ¬ (∀ (t t' : Tm) (τ : Ty),
          t ⟶ t' ∧ <{ ⊢ t' ⦂ τ }> → <{ ⊢ t ⦂ τ }>) := by
  sorry

end TM
```,
  "subject_expansion 2": [
다음은 _사고 연습문제_입니다. 각 변경에 대해 결정성 / 진행 / 보존 중 어떤 것이 여전히 성립하는지 말하고, 깨지는 성질이 있으면 반례를 드세요. (이 연습문제들은 수동으로 채점하며, 완성할 Lean 코드는 없습니다.)
],
  "연습문제 variation1": body => exercise(stars: 2, name: "variation1", manual: true, body),
  "타입 건전성 1": ```
succBool : ⊢ t ⦂ Bool → ⊢ succ t ⦂ Bool
```,
  "타입 건전성 2": [
- `Tm.Step`의 결정성
- 진행
- 보존
],
  "manual_grade_for_variation1": [
#exercise(stars: 2, name: "variation2", manual: true)[
이번에는 그 대신 `Tm.Step` 관계에 다음과 같은 새 규칙을 추가한다고 합시다.

```
funny1 : if true then t₂ else t₃ ⟶ t₃
```

이 규칙이 있을 때 위의 성질 중 어떤 것이 거짓이 될까요? 거짓이 되는 성질마다 반례를 드세요.
]

#exercise(stars: 2, name: "variation3", optional: true)[
이번에는 그 대신 다음 규칙을 추가한다고 합시다.

```
funny2 : t₂ ⟶ t₂' → if t₁ then t₂ else t₃ ⟶ if t₁ then t₂' else t₃
```

이 규칙이 있을 때 위의 성질 중 어떤 것이 거짓이 될까요? 거짓이 되는 성질마다 반례를 드세요.
]

#exercise(stars: 2, name: "variation4", optional: true)[
이번에는 그 대신 다음 규칙을 추가한다고 합시다.

```
funny3 : pred false ⟶ pred (pred false)
```

이 규칙이 있을 때 위의 성질 중 어떤 것이 거짓이 될까요? 거짓이 되는 성질마다 반례를 드세요.
]

#exercise(stars: 2, name: "variation5", optional: true)[
이번에는 그 대신 다음 규칙을 추가한다고 합시다.

```
funny4 : ⊢ 0 ⦂ Bool
```

이 규칙이 있을 때 위의 성질 중 어떤 것이 거짓이 될까요? 거짓이 되는 성질마다 반례를 드세요.
]

#exercise(stars: 2, name: "variation6", optional: true)[
이번에는 그 대신 다음 규칙을 추가한다고 합시다.

```
funny5 : ⊢ pred 0 ⦂ Bool
```

이 규칙이 있을 때 위의 성질 중 어떤 것이 거짓이 될까요? 거짓이 되는 성질마다 반례를 드세요.
]
],
  "연습문제 more_variations": body => exercise(stars: 3, name: "more_variations", optional: true, body),
  "manual_grade_for_remove_pred0": [
#exercise(stars: 1, name: "remove_pred0", manual: true)[
축약 규칙 `predZero`는 조금 직관에 어긋납니다. `0`의 전자(predecessor)를 `0`으로 정의하기보다는 정의되지 않은 것으로 두는 편이 더 자연스럽다고 느낄 수도 있습니다. `Tm.Step`의 정의에서 이 규칙을 그냥 제거하는 것만으로 그렇게 만들 수 있을까요? 그렇게 하면 다른 곳에 어떤 문제가 생길까요?
]
],
  "연습문제 prog_pres_bigstep": body => exercise(stars: 4, name: "prog_pres_bigstep", level: "advanced", manual: true, body),
  "타입 건전성 3": [
여러분이 진술한 두 성질 중 어느 쪽에든 한계가 보이나요? 종료하지 않는 프로그램도 허용하나요? 보존과 진행을 진술할 때 작은 걸음 의미론을 선호하는 이유는 무엇일까요?
],
  "manual_grade_for_prog_pres_bigstep": none,
)

#types(..side(ids, parts, tokens: tokens))

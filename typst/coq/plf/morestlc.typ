// MoreStlc: 단순 타입 람다 계산법 더 알아보기: 이 판의 몫. 본문은 /common/plf/morestlc.typ에 있고, 이 파일은 이 판의 레이블(ids),
// 이 판만의 블록(parts)을 줍니다 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/plf/morestlc.typ": morestlc
#show: chapter
#let linked = link-table(read("morestlc.links.tsv"))

#let ids = (
  "MoreStlc": <plf-MoreStlc>,
  "STLC의 간단한 확장": <plf-MoreStlc-lab266>,
  "수": <plf-MoreStlc-lab267>,
  "쌍": <plf-MoreStlc-lab269>,
  "유닛": <plf-MoreStlc-lab270>,
  "합": <plf-MoreStlc-lab271>,
  "리스트": <plf-MoreStlc-lab272>,
  "일반 재귀": <plf-MoreStlc-lab273>,
  "Stlc": <plf-Stlc>,
)

#let parts = (
  // MoreStlc
  "MoreStlc 1": linked(1)[```coq
Set Warnings "-notation-overridden,-parsing".
From PLF Require Import Maps.
From PLF Require Import Types.
From PLF Require Import Smallstep.
From PLF Require Import Stlc.
```],
  // 수
  "수 1": [
`StlcProp` 장 끝의 `STLCArith` 연습문제에서 보았듯이, 자연수를 위한 타입, 상수, 기본 연산을 추가하는 일은 쉽습니다. 기본적으로 #link(<plf-Types>)[Types] 장과 #link(<plf-Stlc>)[Stlc] 장을 합치기만 하면 됩니다. 기계 정수나 부동소수점 수처럼 더 현실적인 수 타입을 추가하는 것도 간단합니다. 물론 수에 대한 기본 연산의 명세는 더 까다로워지지만요.

=== let 바인딩 <plf-MoreStlc-lab268>

복잡한 식을 작성할 때는 일부 부분식에 이름을 붙여 반복을 피하고 가독성을 높일 수 있으면 유용합니다. 대부분의 언어는 이를 위한 방법을 하나 이상 제공합니다. 예를 들어 OCaml(그리고 Rocq)에서는 `let` `x=t₁` `in` `t₂`라고 써서 "식 `t₁`을 값으로 축약하고, `t₂`를 축약하는 동안 이름 `x`를 이 값에 바인딩하라"는 뜻을 나타낼 수 있습니다.
],
  "수 2": [
```
       t ::=                항
           | ...               (나머지 항은 이전과 같음)
           | let x=t1 in t2    let 바인딩
```

축약:

```
            t₁ --> t₁'
----------------------------------  (ST_Let1)
let x=t₁ in t₂ --> let x=t₁' in t₂
```

```
----------------------------  (ST_LetValue)
let x=v₁ in t₂ --> [x:=v₁]t₂
```

타이핑:

```
Gamma |-- t₁ ∈ T₁      x⊢>T₁; Gamma |-- t₂ ∈ T₂
-----------------------------------------------  (T_Let)
         Gamma |-- let x=t₁ in t₂ ∈ T₂
```
],
  // 쌍
  "쌍 1": [
Rocq에서 쌍의 성분을 꺼내는 기본 방법은 _패턴 매칭_입니다. 다른 방법으로는 첫째 사영 연산자와 둘째 사영 연산자인 `fst`와 `snd`를 기본 연산으로 두는 것이 있습니다. 재미 삼아 우리의 쌍은 이 방식으로 만들어 봅시다. 예를 들어 수의 쌍을 받아 그 합과 차의 쌍을 반환하는 함수는 다음과 같이 작성합니다.

```
       \x : Nat*Nat,
          let sum = x.fst + x.snd in
          let diff = x.fst - x.snd in
          (sum,diff)
```

그러면 단순 타입 람다 계산법에 쌍을 추가하려면 새로운 항 형태 두 가지를 추가해야 합니다. 하나는 `(t₁,t₂)`로 쓰는 쌍 만들기이고, 다른 하나는 사영으로, `t`의 첫째 사영은 `t.fst`, 둘째 사영은 `t.snd`로 씁니다. 여기에 더해 `T₁`과 `T₂`의 _곱_이라고 부르는 새로운 타입 생성자 `T₁×T₂`를 하나 추가합니다.

구문:

```
       t ::=                항
           | ...
           | (t1,t2)           쌍
           | t0.fst            첫째 사영
           | t0.snd            둘째 사영

       v ::=                값
           | ...
           | (v1,v2)           쌍 값

       T ::=                타입
           | ...
           | T1 * T2           곱 타입
```
],
  "쌍 2": [
```
     t₁ --> t₁'
--------------------  (ST_Pair1)
(t₁,t₂) --> (t₁',t₂)
```

```
     t₂ --> t₂'
--------------------  (ST_Pair2)
(v₁,t₂) --> (v₁,t₂')
```

```
    t₀ --> t₀'
------------------  (ST_Fst1)
t₀.fst --> t₀'.fst
```

```
------------------  (ST_FstPair)
(v₁,v₂).fst --> v₁
```

```
    t₀ --> t₀'
------------------  (ST_Snd1)
t₀.snd --> t₀'.snd
```

```
------------------  (ST_SndPair)
(v₁,v₂).snd --> v₂
```

규칙 `ST_FstPair`와 `ST_SndPair`는 완전히 축약된 쌍이 첫째 또는 둘째 사영을 만나면 그 결과가 해당 성분이 된다고 말합니다. 합동 규칙 `ST_Fst1`과 `ST_Snd1`은 사영 대상인 항이 아직 완전히 축약되지 않았을 때 사영 아래에서 축약이 진행될 수 있게 합니다. `ST_Pair1`과 `ST_Pair2`는 쌍의 각 부분을 축약합니다. 먼저 왼쪽 부분을 축약하고, 왼쪽에 값이 나타나면 그다음에 오른쪽 부분을 축약합니다. 이 규칙들에서 메타변수 `v`와 `t`를 쓰는 방식에서 생기는 순서 때문에 쌍은 왼쪽에서 오른쪽으로 평가하는 전략을 따르게 됩니다. (`v`나 `v₁` 같은 메타변수는 값만 나타낼 수 있다는 암묵적 관례에 유의하세요.) 또한 위의 값 정의에 `(v₁,v₂)`가 값이라고 규정하는 절을 추가했습니다. 쌍 값의 성분 자체가 값이어야 한다는 사실 덕분에, 함수에 인자로 전달된 쌍은 함수 본문이 실행되기 전에 완전히 축약됩니다.

쌍과 사영의 타이핑 규칙은 간단합니다.

```
Gamma |-- t₁ ∈ T₁     Gamma |-- t₂ ∈ T₂
---------------------------------------  (T_Pair)
       Gamma |-- (t₁,t₂) ∈ T₁*T₂
```

```
Gamma |-- t₀ ∈ T₁*T₂
---------------------  (T_Fst)
Gamma |-- t₀.fst ∈ T₁
```

```
Gamma |-- t₀ ∈ T₁*T₂
---------------------  (T_Snd)
Gamma |-- t₀.snd ∈ T₂
```
],
  // 유닛
  "유닛 1": [
특히 함수형 언어에서 볼 수 있는 또 다른 편리한 기본 타입으로 원소가 하나뿐인 타입 `Unit`이 있습니다. 이 타입에는 원소가 하나, 즉 항 상수 `unit`(소문자 `u`)만 있고, `unit`을 `Unit`의 원소로 만드는 타이핑 규칙이 하나 있습니다. 또한 가능한 값의 집합에 `unit`을 추가합니다. 실제로 `unit`은 타입 `Unit`인 식을 축약했을 때 나올 수 있는 _유일한_ 결과입니다.

구문:

```
       t ::=                항
           | ...               (나머지 항은 이전과 같음)
           | unit              unit

       v ::=                값
           | ...
           | unit              유닛 값

       T ::=                타입
           | ...
           | Unit              유닛 타입
```

타이핑:

```
---------------------  (T_Unit)
Gamma |-- unit ∈ Unit
```
],
  "유닛 2": [
아닙니다! 예를 들어 (\\x:Unit,x) unit 역시 타입 unit을 가지는 _항_입니다.
],
  // 합
  "합 1": [
많은 프로그램은 서로 다른 두 가지 형태를 띨 수 있는 값을 다뤄야 합니다. 예를 들어 대학 데이터베이스에서 학생을 이름_이나_ 학번 _중 하나_로 식별할 수 있습니다. 검색 함수는 일치하는 값_이나_ 오류 코드 _중 하나_를 반환할 수 있습니다.
],
  "합 2": ```
       Nat + Bool
```,
  "합 3": ```
       inl ∈ Nat  -> Nat + Bool
       inr ∈ Bool -> Nat + Bool
```,
  "합 4": ```
      div ∈ Nat -> Nat -> (Nat + Unit)
      div =
        \x:Nat, \y:Nat,
          if iszero y then
            inr unit
          else
            inl ...
```,
  "합 5": ```
    getNat ∈ Nat+Bool -> Nat
    getNat =
      \x:Nat+Bool,
        case x of
          inl n => n
        | inr b => if b then 1 else 0
```,
  "합 6": [
```
       t ::=                항
           | ...               (나머지 항은 이전과 같음)
           | inl T2 t1         태그 붙이기(왼쪽)
           | inr T1 t2         태그 붙이기(오른쪽)
           | case t0 of        경우 분석
               inl x1 => t1
             | inr x2 => t2

       v ::=                값
           | ...
           | inl T2 v1         태그 붙은 값(왼쪽)
           | inr T1 v2         태그 붙은 값(오른쪽)

       T ::=                타입
           | ...
           | T1 + T2           합 타입
```

축약:

```
       t₁ --> t₁'
------------------------  (ST_Inl)
inl T₂ t₁ --> inl T₂ t₁'
```

```
       t₂ --> t₂'
------------------------  (ST_Inr)
inr T₁ t₂ --> inr T₁ t₂'
```

```
                t₀ --> t₀'
------------------------------------------  (ST_Case)
case t₀ of inl x₁ => t₁ | inr x₂ => t₂ -->
 case t₀' of inl x₁ => t₁ | inr x₂ => t₂
```

```
-----------------------------------------------  (ST_CaseInl)
case (inl T₂ v₁) of inl x₁ => t₁ | inr x₂ => t₂
                --> [x₁:=v₁]t₁
```

```
-----------------------------------------------  (ST_CaseInr)
case (inr T₁ v₂) of inl x₁ => t₁ | inr x₂ => t₂
                --> [x₂:=v₂]t₂
```

타이핑:

```
      Gamma |-- t₁ ∈ T₁
-----------------------------  (T_Inl)
Gamma |-- inl T₂ t₁ ∈ T₁ + T₂
```

```
      Gamma |-- t₂ ∈ T₂
-----------------------------  (T_Inr)
Gamma |-- inr T₁ t₂ ∈ T₁ + T₂
```

```
                Gamma |-- t₀ ∈ T₁+T₂
              x₁⊢>T₁; Gamma |-- t₁ ∈ T₃
              x₂⊢>T₂; Gamma |-- t₂ ∈ T₃
-----------------------------------------------------  (T_Case)
Gamma |-- case t₀ of inl x₁ => t₁ | inr x₂ => t₂ ∈ T₃
```
],
  "합 7": none,
  // 리스트
  "리스트 1": [
```
      \x:List Nat,
      case x of
        nil   => 0
        | a::x' => case x' of
                     nil    => a
                     | b::x'' => a+b
```

구문:

```
       t ::=                항
           | ...
           | nil T             빈 리스트
           | t1 :: t2          cons
           | case t1 of        경우 분석
               nil      => t2
               | xh::xt => t3

       v ::=                값
           | ...
           | nil T             nil 값
           | v1 :: v2          cons 값

       T ::=                타입
           | ...
           | List T            T의 리스트
```

축약:

```
      t₁ --> t₁'
----------------------  (ST_Cons1)
t₁ :: t₂ --> t₁' :: t₂
```

```
      t₂ --> t₂'
----------------------  (ST_Cons2)
v₁ :: t₂ --> v₁ :: t₂'
```

```
               t₁ --> t₁'
-----------------------------------------  (ST_Lcase1)
(case t₁ of nil => t₂ | xh::xt => t₃) -->
 (case t₁' of nil => t₂ | xh::xt => t₃)
```

```
-----------------------------------------  (ST_LcaseNil)
(case nil T₁ of nil => t₂ | xh::xt => t₃)
                 --> t₂
```

```
-------------------------------------------  (ST_LcaseCons)
(case (vh::vt) of nil => t₂ | xh::xt => t₃)
          --> [xh:=vh][xt:=vt]t₃
```

타이핑:

```
--------------------------  (T_Nil)
Gamma |-- nil T₁ ∈ List T₁
```

```
Gamma |-- t₁ ∈ T₁      Gamma |-- t₂ ∈ List T₁
---------------------------------------------  (T_Cons)
        Gamma |-- t₁ :: t₂ ∈ List T₁
```

```
               Gamma |-- t₁ ∈ List T₁
                 Gamma |-- t₂ ∈ T₂
      (xh⊢>T₁; xt⊢>List T₁; Gamma) |-- t₃ ∈ T₂
----------------------------------------------------  (T_Lcase)
Gamma |-- (case t₁ of nil => t₂ | xh::xt => t₃) ∈ T₂
```
],
  // 일반 재귀
  "일반 재귀 1": ```
      let fact = \x:Nat,
                   if x=0 then 1 else x * (fact (pred x))) in
      fact 3.
```,
  "일반 재귀 2": [
```
      fact = \x:Nat,
                if x=0 then 1 else x * (fact (pred x)))
```

다음과 같이 씁니다.

```
      fact =
          fix
            (\f:Nat->Nat,
               \x:Nat,
                  if x=0 then 1 else x * (f (pred x)))
```
],
  "일반 재귀 3": [
```
       t ::=                항
           | ...
           | fix t1            고정점 연산자
```

축약:

```
    t₁ --> t₁'
------------------  (ST_Fix1)
fix t₁ --> fix t₁'
```

```
--------------------------------------------  (ST_FixAbs)
fix (\xf:T₁.t1) --> [xf:=fix (\xf:T₁.t1)] t₁
```

타이핑:

```
Gamma |-- t₁ ∈ T₁->T₁
---------------------  (T_Fix)
Gamma |-- fix t₁ ∈ T₁
```
],
  "일반 재귀 4": ```
    F = (\f. \x. if x=0 then 1 else x * (f (pred x)))
```,
  "일반 재귀 5": [
```
    fix F 3
```

`-->` `ST_FixAbs` + `ST_App1`

```
    (\x. if x=0 then 1 else x * (fix F (pred x))) 3
```

`-->` `ST_AppAbs`

```
    if 3=0 then 1 else 3 * (fix F (pred 3))
```

`-->` `ST_If0_Nonzero`

```
    3 * (fix F (pred 3))
```

`-->` `ST_FixAbs` `+` `ST_Mult2` `+` `ST_App1`

```
    3 * ((\x. if x=0 then 1 else x * (fix F (pred x))) (pred 3))
```

`-->` `ST_PredNat` `+` `ST_Mult2` `+` `ST_App2`

```
    3 * ((\x. if x=0 then 1 else x * (fix F (pred x))) 2)
```

`-->` `ST_AppAbs` `+` `ST_Mult2`

```
    3 * (if 2=0 then 1 else 2 * (fix F (pred 2)))
```

`-->` `ST_If0_Nonzero` `+` `ST_Mult2`

```
    3 * (2 * (fix F (pred 2)))
```

`-->` `ST_FixAbs` `+` `2` `x` `ST_Mult2` `+` `ST_App1`

```
    3 * (2 * ((\x. if x=0 then 1 else x * (fix F (pred x))) (pred 2)))
```

`-->` `ST_PredNat` `+` `2` `x` `ST_Mult2` `+` `ST_App2`

```
    3 * (2 * ((\x. if x=0 then 1 else x * (fix F (pred x))) 1))
```

`-->` `ST_AppAbs` `+` `2` `x` `ST_Mult2`

```
    3 * (2 * (if 1=0 then 1 else 1 * (fix F (pred 1))))
```

`-->` `ST_If0_Nonzero` `+` `2` `x` `ST_Mult2`

```
    3 * (2 * (1 * (fix F (pred 1))))
```

`-->` `ST_FixAbs` `+` `3` `x` `ST_Mult2` `+` `ST_App1`

```
    3 * (2 * (1 * ((\x. if x=0 then 1 else x * (fix F (pred x))) (pred 1))))
```

`-->` `ST_PredNat` `+` `3` `x` `ST_Mult2` `+` `ST_App2`

```
    3 * (2 * (1 * ((\x. if x=0 then 1 else x * (fix F (pred x))) 0)))
```

`-->` `ST_AppAbs` `+` `3` `x` `ST_Mult2`

```
    3 * (2 * (1 * (if 0=0 then 1 else 0 * (fix F (pred 0)))))
```

`-->` `ST_If0Zero` `+` `3` `x` `ST_Mult2`

```
    3 * (2 * (1 * 1))
```

`-->` `ST_MultNats` `+` `2` `x` `ST_Mult2`

```
    3 * (2 * 1)
```

`-->` `ST_MultNats` `+` `ST_Mult2`

```
    3 * 2
```

`-->` `ST_MultNats`

```
    6
```
],
  "일반 재귀 6": [
==== 연습문제: 별 1개, 표준, 선택 (halve\_fix) <plf-MoreStlc-lab274>

다음 비형식적인 재귀적 정의를 `fix`를 사용하는 정의로 옮기세요.

```
      halve =
        \x:Nat,
           if x=0 then 0
           else if (pred x)=0 then 0
           else 1 + (halve (pred (pred x)))
```

`(* 여기를 채우세요 *)`

☐

==== 연습문제: 별 1개, 표준, 선택 (fact\_steps) <plf-MoreStlc-lab275>
],
  "연습문제 fact_steps": body => body,
  "일반 재귀 7": [
`(* 여기를 채우세요 *)`

☐
],
  "일반 재귀 8": linked(2)[```coq
fix (\x:T,x)
```],
  "일반 재귀 9": ```
    equal =
      fix
        (\eq:Nat->Nat->Bool,
           \m:Nat, \n:Nat,
             if m=0 then iszero n
             else if n=0 then false
             else eq (pred m) (pred n))
```,
  "일반 재귀 10": [
```
    let evenodd =
         fix
           (\eo: ((Nat -> Nat) * (Nat -> Nat)),
              (\n:Nat, if0 n then 1 else (eo.snd (pred n)),
               \n:Nat, if0 n then 0 else (eo.fst (pred n)))) in
    let even = evenodd.fst in
    let odd  = evenodd.snd in
    (even 3, even 4)}
```

=== 레코드 <plf-MoreStlc-lab276>
],
  "일반 재귀 11": [
```
       t ::=                          항
           | ...
           | {i1=t1, ..., in=tn}         레코드
           | t0.i                        사영

       v ::=                          값
           | ...
           | {i1=v1, ..., in=vn}         레코드 값

       T ::=                          타입
           | ...
           | {i1:T1, ..., in:Tn}         레코드 타입
```

곱을 어떻게 일반화했는지는 꽤 뻔히 보일 것입니다. 하지만 여기서 실제로 쓴 내용이 이전 절과 장에서 사용한 비형식적 구문보다도 _더_ 비형식적이라는 점은 눈여겨볼 만합니다. 여러 곳에서 "`...`"를 "이것이 몇 개든"이라는 뜻으로 사용했고, 레코드의 레이블이 중복되면 안 된다는 통상적인 부가 조건은 명시하지 않고 생략했습니다.

축약:

```
             ti --> ti'
------------------------------------  (ST_Rcd)
  {i₁=v₁, ..., im=vm, in=ti , ...}
--> {i₁=v₁, ..., im=vm, in=ti', ...}
```

```
  t₀ --> t₀'
--------------  (ST_Proj1)
t₀.i --> t₀'.i
```

```
-------------------------  (ST_ProjRcd)
{..., i=vi, ...}.i --> vi
```

이 규칙들도 역시 조금 비형식적입니다. 예를 들어 첫 번째 규칙은 "`ti`가 값이 아닌 필드 중 가장 왼쪽에 있는 필드이고 `ti`가 `ti'`로 한 단계 진행하면, 레코드 전체가 한 단계 진행하여…"라고 읽어야 합니다. 마지막 규칙에서는 `i`라는 이름의 필드가 하나만 있어야 하고, 다른 모든 필드는 값을 담고 있어야 한다는 뜻입니다.

타이핑 규칙도 간단합니다.

```
  Gamma |-- t₁ ∈ T₁     ...     Gamma |-- tn ∈ Tn
---------------------------------------------------  (T_Rcd)
Gamma |-- {i₁=t₁, ..., in=tn} ∈ {i₁:T₁, ..., in:Tn}
```

```
Gamma |-- t₀ ∈ {..., i:Ti, ...}
-------------------------------  (T_Proj)
      Gamma |-- t₀.i ∈ Ti
```
],
  "일반 재귀 12": [
- 구문 형태와 추론 규칙을 위에서 제시한 형태에 최대한 가깝게 그대로 형식화할 수 있습니다. 이 방법은 개념적으로 간단하며, 실제 컴파일러를 만든다면 아마 이렇게 하고 싶을 것입니다(특히 프로그래머가 이해하기 쉬운 형태로 오류 메시지를 출력할 수 있게 해 줍니다). 하지만 규칙의 형식적 버전은 그리 보기 좋지도, 다루기 쉽지도 않을 것입니다. 위의 `...`를 모두 명시적인 양화나 조건 제시법(comprehension)으로 바꿔야 하기 때문입니다. 이런 이유로 이 장 끝의 확장 연습문제에는 레코드가 포함되지 않습니다. (그래도 여기서 레코드를 비형식적으로 논의해 두는 것은 유용합니다. #link(<plf-Sub>)[Sub] 장에 이르렀을 때 타입 시스템에 서브타이핑을 추가하는 동기를 부여하는 데 도움이 되기 때문입니다.)
- 아니면 레코드를 더 매끄럽게 표현하는 방법을 찾을 수도 있습니다. 예를 들어 레코드 전체를 한꺼번에 만드는 하나의 통짜 생성자 대신, 빈 레코드를 위한 생성자 하나와 기존 레코드에 필드 하나를 추가하는 생성자 하나로 이루어진 이항 표현을 쓰는 것입니다. 레코드가 있는 계산법의 메타이론을 연구하는 것이 주된 관심사라면 이것이 올바른 방법입니다. 깔끔하고 우아한 정의와 증명으로 이어지기 때문입니다. #link(<plf-Records>)[Records] 장에서 이를 어떻게 하는지 보여 줍니다.
],
  "일반 재귀 13": [
==== 레코드 인코딩하기 (선택 사항) <plf-MoreStlc-lab277>
],
  "일반 재귀 14": [
먼저 중첩된 쌍과 `unit` 값을 사용하면 임의 크기의 _튜플_을 인코딩할 수 있다는 점을 봅시다. 쌍 표기법 `(t₁,t₂)`를 중복해서 쓰지 않도록, 튜플은 레이블 없는 중괄호로 적겠습니다. 그러면 `{}`는 빈 튜플, `{5}`는 원소가 하나인 튜플, `{5,6}`은 2-튜플(사실상 쌍과 같음), `{5,6,7}`은 삼중쌍이 되는 식입니다.

```
      {}                 ---->  unit
      {t1, t2, ..., tn}  ---->  (t1, trest)
                                where {t2, ..., tn} ----> trest
```
],
  "일반 재귀 15": ```
      {}                 ---->  Unit
      {T1, T2, ..., Tn}  ---->  T1 * TRest
                                where {T2, ..., Tn} ----> TRest
```,
  "일반 재귀 16": ```
      t.0        ---->  t.fst
      t.(n+1)    ---->  (t.snd).n
```,
  "일반 재귀 17": ```
      레이블  위치
      a       0
      b       1
      c       2
      ...     ...
      bar     1395
      ...     ...
      foo     4460
      ...     ...
```,
  "일반 재귀 18": ```
      {a=5,b=6}       ---->   {5,6}
      {a=5,c=7}       ---->   {5,unit,7}
      {c=7,a=5}       ---->   {5,unit,7}
      {c=5,b=3}       ---->   {unit,3,5}
      {f=8,c=5,a=7}   ---->   {7,unit,5,unit,unit,8}
      {f=8,c=5}       ---->   {unit,unit,5,unit,unit,8}
```,
  "일반 재귀 19": ```
      {a:Nat,b:Nat}       ---->   {Nat,Nat}
      {c:Nat,a:Nat}       ---->   {Nat,Unit,Nat}
      {f:Nat,c:Nat}       ---->   {Unit,Unit,Nat,Unit,Unit,Nat}
```,
  "일반 재귀 20": ```
      t.l ----> t.(l의 위치)
```,
  "일반 재귀 21": [
==== 배리언트 (선택 사항) <plf-MoreStlc-lab278>

곱을 레코드로 일반화할 수 있듯이, 합은 _배리언트_라고 부르는 n항의 레이블 붙은 타입으로 일반화할 수 있습니다. `T₁+T₂` 대신 `<l₁:T₁,l₂:T₂,...ln:Tn>`와 같이 쓸 수 있는데, 여기서 `l₁`, `l₂`, \...는 인스턴스를 만들 때와 case 갈래의 레이블로 모두 쓰이는 필드 레이블입니다.

이런 n항 배리언트만 있으면 리스트나 트리 같은 임의의 귀납적 데이터 타입을 밑바닥부터 만드는 데 필요한 장치가 거의 다 갖춰집니다. 빠진 것은 타입 정의에서 _재귀_를 허용하는 방법뿐입니다. 여기서는 이를 다루지 않지만, 여러 교재에서 자세히 다루고 있습니다. 예를 들어 Types and Programming Languages #link(<plf-Bib-Pierce-2002>)[\[Pierce 2002\]]를 보세요.

== 연습문제: 확장 형식화하기 <plf-MoreStlc-lab279>

#linked(3)[```coq
Module STLCExtended.
```]
],
  "일반 재귀 22": [
시작을 돕기 위해 다음 기능의 구현은 제공했습니다.
],
  "일반 재귀 23": [
- 수
- 합
],
  "일반 재귀 24": [
- 쌍
],
  "ty": [
=== 구문 <plf-MoreStlc-lab280>

#linked(4)[```coq
Inductive ty : Type :=
  | Ty_Arrow : ty → ty → ty
  | Ty_Nat  : ty
  | Ty_Sum  : ty → ty → ty
  | Ty_List : ty → ty
  | Ty_Unit : ty
  | Ty_Prod : ty → ty → ty.

Inductive tm : Type :=
  (* 순수 STLC *)
  | tm_var : string → tm
  | tm_app : tm → tm → tm
  | tm_abs : string → ty → tm → tm
  (* 수 *)
  | tm_const: nat → tm
  | tm_succ : tm → tm
  | tm_pred : tm → tm
  | tm_mult : tm → tm → tm
  | tm_if₀  : tm → tm → tm → tm
  (* 합 *)
  | tm_inl : ty → tm → tm
  | tm_inr : ty → tm → tm
  | tm_case : tm → string → tm → string → tm → tm
          (* 즉 case t0 of inl x1 ⇒ t1 | inr x2 ⇒ t2 *)
  (* 리스트 *)
  | tm_nil : ty → tm
  | tm_cons : tm → tm → tm
  | tm_lcase : tm → tm → string → string → tm → tm
           (* 즉 case t1 of | nil ⇒ t2 | x::y ⇒ t3 *)
  (* 유닛 *)
  | tm_unit : tm

  (* 여러분은 다음 확장을 작업하게 됩니다: *)

  (* 쌍 *)
  | tm_pair : tm → tm → tm
  | tm_fst : tm → tm
  | tm_snd : tm → tm
  (* let *)
  | tm_let : string → tm → tm → tm
         (* 즉 let x = t1 in t2 *)
  (* fix *)
  | tm_fix  : tm → tm.
```]
],
  "w": [
```
       if x = 0 then ... else ...
```

이렇게 씁니다.

```
       if0 x then ... else ...
```

#linked(5)[```coq
Definition w : string := "w".
Definition x : string := "x".
Definition y : string := "y".
Definition z : string := "z".

Hint Unfold x : core.
Hint Unfold y : core.
Hint Unfold z : core.

Delimit Scope stlc_scope with stlc.
Open Scope stlc_scope.

Notation "x" := x (in custom stlc_ty at level 0, x global) : stlc_scope.

Notation "<{{ x }}>" := x (x custom stlc_ty).

Notation "( t )" := t (in custom stlc_ty at level 0, t custom stlc_ty) : stlc_scope.
Notation "S -> T" := (Ty_Arrow S T) (in custom stlc_ty at level 99, right associativity) : stlc_scope.

Notation "$( t )" := t (in custom stlc_ty at level 0, t constr) : stlc_scope.

Notation "x" := x (in custom stlc_tm at level 0, x global) : stlc_scope.
Notation "'_'" := _ (in custom stlc_tm at level 0) : stlc_scope.
Notation "'$' x" := x (in custom stlc_tm at level 0, x constr at level 0) : stlc_scope.
Notation "'$(' x ')'" := x (in custom stlc_tm at level 0, x constr, only parsing) : stlc_scope.
Notation "<{ e }>" := e (e custom stlc_tm at level 200) : stlc_scope.
Notation "( x )" := x (in custom stlc_tm at level 0, x custom stlc_tm) : stlc_scope.

Notation "x y" := (tm_app x y) (in custom stlc_tm at level 10, left associativity) : stlc_scope.
Notation "\ x : t , y" :=
  (tm_abs x t y) (in custom stlc_tm at level 200, x global,
                     t custom stlc_ty,
                     y custom stlc_tm at level 200,
                     left associativity).
Coercion tm_var : string >-> tm.
Arguments tm_var _%_string.

Notation "'Nat'" := Ty_Nat (in custom stlc_ty at level 0).
Notation "'succ' x" := (tm_succ x) (in custom stlc_tm at level 10,
                                     x custom stlc_tm at level 0) : stlc_scope.
Notation "'pred' x" := (tm_pred x) (in custom stlc_tm at level 10,
                                     x custom stlc_tm at level 0) : stlc_scope.
Notation "x * y" := (tm_mult x y) (in custom stlc_tm at level 95,
                                      right associativity) : stlc_scope.
Notation "'if₀' x 'then' y 'else' z" :=
  (tm_if₀ x y z) (in custom stlc_tm at level 0,
                    x custom stlc_tm at level 0,
                    y custom stlc_tm at level 0,
                    z custom stlc_tm at level 0) : stlc_scope.

Coercion tm_const : nat >-> tm.

Notation "S + T" :=
  (Ty_Sum S T) (in custom stlc_ty at level 3, left associativity).
Notation "'inl' T t" := (tm_inl T t) (in custom stlc_tm at level 10,
                                         T custom stlc_ty,
                                         t custom stlc_tm at level 0).
Notation "'inr' T t" := (tm_inr T t) (in custom stlc_tm at level 10,
                                         T custom stlc_ty,
                                         t custom stlc_tm at level 0).
Notation "'case' t₀ 'of' '|' 'inl' x₁ '=>' t₁ '|' 'inr' x₂ '=>' t₂" :=
  (tm_case t₀ x₁ t₁ x₂ t₂) (in custom stlc_tm at level 200,
                               t₀ custom stlc_tm at level 200,
                               x₁ global,
                               t₁ custom stlc_tm at level 200,
                               x₂ global,
                               t₂ custom stlc_tm at level 200,
                               left associativity).

Notation "X * Y" :=
  (Ty_Prod X Y) (in custom stlc_ty at level 2, X custom stlc_ty, Y custom stlc_ty at level 0) : stlc_scope.

Notation "( x ',' y )" := (tm_pair x y) (in custom stlc_tm at level 0,
                                                x custom stlc_tm,
                                                y custom stlc_tm) : stlc_scope.
Notation "t '.fst'" := (tm_fst t) (in custom stlc_tm at level 1) : stlc_scope.
Notation "t '.snd'" := (tm_snd t) (in custom stlc_tm at level 1) : stlc_scope.

Notation "'List' T" :=
  (Ty_List T) (in custom stlc_ty at level 4) : stlc_scope.
Notation "'List' T" := (Ty_List T) (at level 0) : stlc_scope.
Notation "'nil' T" := (tm_nil T) (in custom stlc_tm at level 0, T custom stlc_ty) : stlc_scope.
Notation "h '::' t" := (tm_cons h t) (in custom stlc_tm at level 2, right associativity) : stlc_scope.
Notation "'case' t₁ 'of' '|' 'nil' '=>' t₂ '|' x '::' y '=>' t₃" :=
  (tm_lcase t₁ t₂ x y t₃) (in custom stlc_tm at level 200,
                              t₁ custom stlc_tm at level 200,
                              t₂ custom stlc_tm at level 0,
                              x global,
                              y global,
                              t₃ custom stlc_tm at level 0,
                              left associativity) : stlc_scope.

Notation "'Unit'" :=
  (Ty_Unit) (in custom stlc_ty at level 0) : stlc_scope.
Notation "'unit'" := tm_unit (in custom stlc_tm at level 0) : stlc_scope.

Notation "'let' x '=' t₁ 'in' t₂" :=
  (tm_let x t₁ t₂) (in custom stlc_tm at level 200) : stlc_scope.

Notation "'fix' t" := (tm_fix t) (in custom stlc_tm at level 200) : stlc_scope.
```]

=== 치환 <plf-MoreStlc-lab281>

#linked(6)[```coq
Reserved Notation "'[' x ':=' s ']' t" (in custom stlc_tm at level 5, x global, s custom stlc_tm,
      t custom stlc_tm at next level, right associativity).
```]

==== 연습문제: 별 3개, 표준 (STLCExtended.subst) <plf-MoreStlc-lab282>

#linked(7)[```coq
Fixpoint subst (x : string) (s : tm) (t : tm) : tm :=
  match t with
  (* 순수 STLC *)
  | tm_var y ⇒
      if String.eqb x y then s else t
  | <{\y:T, t₁}> ⇒
      if String.eqb x y then t else <{\y:T, [x:=s] t₁}>
  | <{t₁ t₂}> ⇒
      <{([x:=s] t₁) ([x:=s] t₂)}>
  (* 수 *)
  | tm_const _ ⇒
      t
  | <{succ t₁}> ⇒
      <{succ ([x := s] t₁)}>
  | <{pred t₁}> ⇒
      <{pred ([x := s] t₁)}>
  | <{t₁ × t₂}> ⇒
      <{ ([x := s] t₁) × ([x := s] t₂)}>
  | <{if₀ t₁ then t₂ else t₃}> ⇒
      <{if₀ [x := s] t₁ then [x := s] t₂ else [x := s] t₃}>
  (* 합 *)
  | <{inl T₂ t₁}> ⇒
      <{inl T₂ ( [x:=s] t₁) }>
  | <{inr T₁ t₂}> ⇒
      <{inr T₁ ( [x:=s] t₂) }>
  | <{case t₀ of | inl y₁ ⇒ t₁ | inr y₂ ⇒ t₂}> ⇒
      <{case ([x:=s] t₀) of
         | inl y₁ ⇒ $(if String.eqb x y₁ then t₁ else <{ [x:=s] t₁ }> )
         | inr y₂ ⇒ $(if String.eqb x y₂ then t₂ else <{ [x:=s] t₂ }> ) }>
  (* 리스트 *)
  | <{nil T}> ⇒
      t
  | <{t₁ :: t₂}> ⇒
      <{ ([x:=s] t₁) :: [x:=s] t₂ }>
  | <{case t₁ of | nil ⇒ t₂ | y₁ :: y₂ ⇒ t₃}> ⇒
      <{case ( [x:=s] t₁ ) of
        | nil ⇒ [x:=s] t₂
        | y₁ :: y₂ ⇒
        $(if String.eqb x y₁ then
           t₃
         else if String.eqb x y₂ then t₃
              else <{ [x:=s] t₃ }>) }>
  (* 유닛 *)
  | <{unit}> ⇒ <{unit}>

  (* 다음 경우들을 완성하세요. *)

  (* 쌍 *)
  (* 여기를 채우세요 *)
  (* let *)
  (* 여기를 채우세요 *)
  (* fix *)
  (* 여기를 채우세요 *)
  | _ ⇒ t  (* ... 그리고 연습문제를 마치면 이 줄을 지우세요 *)
  end

where "'[' x ':=' s ']' t" := (subst x s t) (in custom stlc_tm) : stlc_scope.

(* 다음 테스트들이 reflexivity로 성립하는지 확인하세요: *)
Example substeg1 :
  <{ [z:=$0] (let w = z in z) }> = <{ let w = $0 in $0 }>.
Proof.
(*
  reflexivity.
*)
(* 여기를 채우세요 *) Admitted.

Example substeg2 :
  <{ [z:=$0] (let w = z in w) }> = <{ let w = $0 in w }>.
Proof.
(*
  reflexivity.
*)
(* 여기를 채우세요 *) Admitted.

Example substeg3 :
  <{ [z:=$0] (let y = succ $0 in z) }> = <{ let y = succ $0 in $0 }>.
Proof.
(*
  reflexivity.
*)
(* 여기를 채우세요 *) Admitted.
☐
```]

=== 축약 <plf-MoreStlc-lab283>

다음으로 우리 언어의 값을 정의합니다.

#linked(8)[```coq
Inductive value : tm → Prop :=
  (* 순수 STLC에서 함수 추상화는 값입니다: *)
  | v_abs : ∀ x T₂ t₁,
      value <{\x:T₂, t₁}>
  (* 수는 값입니다: *)
  | v_nat : ∀ n : nat,
      value <{n}>
  (* 태그 붙은 값은 값입니다:  *)
  | v_inl : ∀ v T₁,
      value v →
      value <{inl T₁ v}>
  | v_inr : ∀ v T₁,
      value v →
      value <{inr T₁ v}>
  (* 리스트는 머리와 꼬리가 값일 때 그리고 그때에만 값입니다: *)
  | v_lnil : ∀ T₁, value <{nil T₁}>
  | v_lcons : ∀ v₁ v₂,
      value v₁ →
      value v₂ →
      value <{v₁ :: v₂}>
  (* 유닛은 언제나 값입니다 *)
  | v_unit : value <{unit}>
  (* 쌍은 두 성분이 모두 값이면 값입니다: *)
  | v_pair : ∀ v₁ v₂,
      value v₁ →
      value v₂ →
      value <{(v₁, v₂)}>.

Hint Constructors value : core.
```]

==== 연습문제: 별 3개, 표준 (STLCExtended.step) <plf-MoreStlc-lab284>

#linked(9)[```coq
Inductive step : tm → tm → Prop :=
  (* 순수 STLC *)
  | ST_AppAbs : ∀ x T₂ t₁ v₂,
         value v₂ →
         <{(\x:T₂, t₁) v₂}> --> <{ [x:=v₂]t₁ }>
  | ST_App1 : ∀ t₁ t₁' t₂,
         t₁ --> t₁' →
         <{t₁ t₂}> --> <{t₁' t₂}>
  | ST_App2 : ∀ v₁ t₂ t₂',
         value v₁ →
         t₂ --> t₂' →
         <{v₁ t₂}> --> <{v₁  t₂'}>
  (* 수 *)
  | ST_Succ : ∀ t₁ t₁',
         t₁ --> t₁' →
         <{succ t₁}> --> <{succ t₁'}>
  | ST_SuccNat : ∀ n : nat,
         <{succ n}> --> <{ $(S n) }>
  | ST_Pred : ∀ t₁ t₁',
         t₁ --> t₁' →
         <{pred t₁}> --> <{pred t₁'}>
  | ST_PredNat : ∀ n:nat,
         <{pred n}> --> <{ $(n - 1) }>
  | ST_Mulconsts : ∀ n₁ n₂ : nat,
         <{n₁ × n₂}> --> <{ $(n₁ × n₂) }>
  | ST_Mult1 : ∀ t₁ t₁' t₂,
         t₁ --> t₁' →
         <{t₁ × t₂}> --> <{t₁' × t₂}>
  | ST_Mult2 : ∀ v₁ t₂ t₂',
         value v₁ →
         t₂ --> t₂' →
         <{v₁ × t₂}> --> <{v₁ × t₂'}>
  | ST_If₀ : ∀ t₁ t₁' t₂ t₃,
         t₁ --> t₁' →
         <{if₀ t₁ then t₂ else t₃}> --> <{if₀ t₁' then t₂ else t₃}>
  | ST_If0_Zero : ∀ t₂ t₃,
         <{if₀ $0 then t₂ else t₃}> --> t₂
  | ST_If0_Nonzero : ∀ n t₂ t₃,
         <{if₀ $(S n) then t₂ else t₃}> --> t₃
  (* 합 *)
  | ST_Inl : ∀ t₁ t₁' T₂,
        t₁ --> t₁' →
        <{inl T₂ t₁}> --> <{inl T₂ t₁'}>
  | ST_Inr : ∀ t₂ t₂' T₁,
        t₂ --> t₂' →
        <{inr T₁ t₂}> --> <{inr T₁ t₂'}>
  | ST_Case : ∀ t₀ t₀' x₁ t₁ x₂ t₂,
        t₀ --> t₀' →
        <{case t₀ of | inl x₁ ⇒ t₁ | inr x₂ ⇒ t₂}> -->
        <{case t₀' of | inl x₁ ⇒ t₁ | inr x₂ ⇒ t₂}>
  | ST_CaseInl : ∀ v₀ x₁ t₁ x₂ t₂ T₂,
        value v₀ →
        <{case inl T₂ v₀ of | inl x₁ ⇒ t₁ | inr x₂ ⇒ t₂}> --> <{ [x₁:=v₀]t₁ }>
  | ST_CaseInr : ∀ v₀ x₁ t₁ x₂ t₂ T₁,
        value v₀ →
        <{case inr T₁ v₀ of | inl x₁ ⇒ t₁ | inr x₂ ⇒ t₂}> --> <{ [x₂:=v₀]t₂ }>
  (* 리스트 *)
  | ST_Cons1 : ∀ t₁ t₁' t₂,
       t₁ --> t₁' →
       <{t₁ :: t₂}> --> <{t₁' :: t₂}>
  | ST_Cons2 : ∀ v₁ t₂ t₂',
       value v₁ →
       t₂ --> t₂' →
       <{v₁ :: t₂}> --> <{v₁ :: t₂'}>
  | ST_Lcase1 : ∀ t₁ t₁' t₂ x₁ x₂ t₃,
       t₁ --> t₁' →
       <{case t₁ of | nil ⇒ t₂ | x₁ :: x₂ ⇒ t₃}> -->
       <{case t₁' of | nil ⇒ t₂ | x₁ :: x₂ ⇒ t₃}>
  | ST_LcaseNil : ∀ T₁ t₂ x₁ x₂ t₃,
       <{case nil T₁ of | nil ⇒ t₂ | x₁ :: x₂ ⇒ t₃}> --> t₂
  | ST_LcaseCons : ∀ v₁ vl t₂ x₁ x₂ t₃,
       value v₁ →
       value vl →
       <{case v₁ :: vl of | nil ⇒ t₂ | x₁ :: x₂ ⇒ t₃}>
         -->  <{ [x₂ := vl] ([x₁ := v₁] t₃) }>

  (* 다음 확장을 위한 규칙을 추가하세요. *)

  (* 쌍 *)
  (* 여기를 채우세요 *)
  (* let *)
  (* 여기를 채우세요 *)
  (* fix *)
  (* 여기를 채우세요 *)

  where "t '-->' t'" := (step t t').
☐
```]

#linked(10)[```coq
Notation multistep := (multi step).
Notation "t₁ '-->*' t₂" := (multistep t₁ t₂) (at level 40).

Hint Constructors step : core.
```]

=== 타이핑 <plf-MoreStlc-lab285>

#linked(11)[```coq
Definition context := partial_map ty.
```]

다음으로 타이핑 규칙을 정의합니다. 이 규칙들은 위에서 본 추론 규칙을 거의 그대로 옮겨 적은 것입니다.

==== 연습문제: 별 3개, 표준 (STLCExtended.has\_type) <plf-MoreStlc-lab286>

#linked(12)[```coq
Inductive has_type : context → tm → ty → Prop :=
  (* 순수 STLC *)
  | T_Var : ∀ Gamma x T₁,
      Gamma x = Some T₁ →
      <{ Gamma |-- x \in T₁ }>
  | T_Abs : ∀ Gamma x T₁ T₂ t₁,
    <{ x ⊢> T₂ ; Gamma |-- t₁ \in T₁ }> →
    <{ Gamma |-- \x:T₂, t₁ \in T₂ → T₁ }>
  | T_App : ∀ T₁ T₂ Gamma t₁ t₂,
      <{ Gamma |-- t₁ \in T₂ → T₁ }> →
      <{ Gamma |-- t₂ \in T₂ }> →
      <{ Gamma |-- t₁ t₂ \in T₁ }>
  (* 수 *)
  | T_Nat : ∀ Gamma (n : nat),
      <{ Gamma |-- n \in Nat }>
  | T_Succ : ∀ Gamma t,
      <{ Gamma |-- t \in Nat }> →
      <{ Gamma |-- succ t \in Nat }>
  | T_Pred : ∀ Gamma t,
      <{ Gamma |-- t \in Nat }> →
      <{ Gamma |-- pred t \in Nat }>
  | T_Mult : ∀ Gamma t₁ t₂,
      <{ Gamma |-- t₁ \in Nat }> →
      <{ Gamma |-- t₂ \in Nat }> →
      <{ Gamma |-- t₁ × t₂ \in Nat }>
  | T_If₀ : ∀ Gamma t₁ t₂ t₃ T₀,
      <{ Gamma |-- t₁ \in Nat }> →
      <{ Gamma |-- t₂ \in T₀ }> →
      <{ Gamma |-- t₃ \in T₀ }> →
      <{ Gamma |-- if₀ t₁ then t₂ else t₃ \in T₀ }>
  (* 합 *)
  | T_Inl : ∀ Gamma t₁ T₁ T₂,
      <{ Gamma |-- t₁ \in T₁ }> →
      <{ Gamma |-- (inl T₂ t₁) \in T₁ + T₂ }>
  | T_Inr : ∀ Gamma t₂ T₁ T₂,
      <{ Gamma |-- t₂ \in T₂ }> →
      <{ Gamma |-- (inr T₁ t₂) \in T₁ + T₂ }>
  | T_Case : ∀ Gamma t₀ x₁ T₁ t₁ x₂ T₂ t₂ T₃,
      <{ Gamma |-- t₀ \in T₁ + T₂ }> →
      <{ x₁ ⊢> T₁ ; Gamma |-- t₁ \in T₃ }> →
      <{ x₂ ⊢> T₂ ; Gamma |-- t₂ \in T₃ }> →
      <{ Gamma |-- case t₀ of | inl x₁ ⇒ t₁ | inr x₂ ⇒ t₂ \in T₃ }>
  (* 리스트 *)
  | T_Nil : ∀ Gamma T₁,
      <{ Gamma |-- nil T₁ \in List T₁ }>
  | T_Cons : ∀ Gamma t₁ t₂ T₁,
      <{ Gamma |-- t₁ \in T₁ }> →
      <{ Gamma |-- t₂ \in List T₁ }> →
      <{ Gamma |-- t₁ :: t₂ \in List T₁ }>
  | T_Lcase : ∀ Gamma t₁ T₁ t₂ x₁ x₂ t₃ T₂,
      <{ Gamma |-- t₁ \in List T₁ }> →
      <{ Gamma |-- t₂ \in T₂ }> →
      <{ x₁ ⊢> T₁ ; x₂ ⊢> List T₁ ; Gamma |-- t₃ \in T₂ }> →
      <{ Gamma |-- case t₁ of | nil ⇒ t₂ | x₁ :: x₂ ⇒ t₃ \in T₂ }>
  (* 유닛 *)
  | T_Unit : ∀ Gamma,
      <{ Gamma |-- unit \in Unit }>

  (* 다음 확장을 위한 규칙을 추가하세요. *)

  (* 쌍 *)
  (* 여기를 채우세요 *)
  (* let *)
  (* 여기를 채우세요 *)
  (* fix *)
  (* 여기를 채우세요 *)

where "<{ Gamma '|--' t '∈' T }>" := (has_type Gamma t T).
☐
```]

#linked(13)[```coq
Hint Constructors has_type : core.
```]

=== 예제 <plf-MoreStlc-lab287>

==== 연습문제: 별 5개, 표준, 선택 (STLCExtended\_examples) <plf-MoreStlc-lab288>
],
  "연습문제 STLCExtended.examples": body => body,
  "일반 재귀 25": [
각 예제마다, 테스트를 통과할 만큼 정의를 충분히 구현했다면 증명의 주석을 풀고 `Admitted`를 `Qed`로 바꾸세요.
],
  "tm_test": none,
  "typechecks": [
#linked(14)[```coq
Module Examples.
```]

==== 준비 작업 <plf-MoreStlc-lab289>

먼저 변수 이름 몇 개를 정의합시다.

#linked(15)[```coq
Open Scope string_scope.
Notation x := "x".
Notation y := "y".
Notation a := "a".
Notation f := "f".
Notation g := "g".
Notation l := "l".
Notation k := "k".
Notation i₁ := "i₁".
Notation i₂ := "i₂".
Notation processSum := "processSum".
Notation n := "n".
Notation eq := "eq".
Notation m := "m".
Notation evenodd := "evenodd".
Notation even := "even".
Notation odd := "odd".
Notation eo := "eo".
```]

다음은 타이핑 유도 탐색을 자동화하기 위한 약간의 Rocq 꼼수입니다. 이 부분을 자세히 이해할 필요는 없습니다. 언젠가 `auto`를 직접 확장해야 할 일이 생겼을 때 무엇을 찾아봐야 할지 알 수 있도록 한번 훑어보기만 하세요.

다음 `Hint` 선언들은 `auto`가 `(Gamma` `|--` `(tm_app` `e₁` `e₁)` ∈ `T)` 형태의 목표에 이를 때마다 `eapply` `T_App`를 고려하되, 가운데 타입 T₁은 존재 변수로 남겨 두라고 말합니다. `lcase`에 대해서도 마찬가지입니다. 그러면 그 변수는 `e₁`과 `e₂`의 타입 유도를 탐색하는 도중에 채워집니다. 또한 동등성 목표를 풀 때 "더 열심히 시도하라"는 힌트도 넣었습니다. 이는 (전제 조건으로 등식을 포함하는) `T_Var`의 사용을 자동화하는 데 유용합니다.

#linked(16)[```coq
Hint Extern 2 (has_type _ (tm_app _ _) _) ⇒
  eapply T_App; auto : core.
Hint Extern 2 (has_type _ (tm_lcase _ _ _ _ _) _) ⇒
  eapply T_Lcase; auto : core.
Hint Extern 2 (_ = _) ⇒ compute; reflexivity : core.
```]

==== 수 <plf-MoreStlc-lab290>

#linked(17)[```coq
Definition tm_test :=
  <{if₀
    (pred
      (succ
        (pred
          ($2 × $0))))
    then $5
    else $6}>.

Example typechecks :
  <{ empty |-- tm_test \in Nat }>.
Proof.
  unfold tm_test.
  (* 이 타이핑 유도는 꽤 깊어서,
     auto의 최대 탐색 깊이를 기본값 5에서
     10으로 늘려야 합니다. *)
  auto 10.
(* 여기를 채우세요 *) Admitted.

Example reduces :
  tm_test -->* 5.
Proof.
(*
  unfold tm_test. normalize.
*)
(* 여기를 채우세요 *) Admitted.

End Numtest.
```]

==== 곱 <plf-MoreStlc-lab291>

#linked(18)[```coq
Module ProdTest.

Definition tm_test :=
  <{(($5,$6),$7).fst.snd}>.

Example typechecks :
  <{ empty |-- tm_test \in Nat }>.
Proof. unfold tm_test. eauto. (* 여기를 채우세요 *) Admitted.

Example reduces :
  tm_test -->* 6.
Proof.
(*
  unfold tm_test. normalize.
*)
(* 여기를 채우세요 *) Admitted.

End ProdTest.
```]

==== `let` <plf-MoreStlc-lab292>

#linked(19)[```coq
Module LetTest.

Definition tm_test :=
  <{let x = (pred $6) in
    (succ x)}>.

Example typechecks :
  <{ empty |-- tm_test \in Nat }>.
Proof. unfold tm_test. eauto.
(* 여기를 채우세요 *) Admitted.

Example reduces :
  tm_test -->* 6.
Proof.
(*
  unfold tm_test. normalize.
*)
(* 여기를 채우세요 *) Admitted.

End LetTest.

Module LetTest1.

Definition tm_test :=
  <{ let z = pred $6 in
     (succ z) }>.

Example typechecks :
  <{ empty |-- tm_test \in Nat }>.
Proof. unfold tm_test. eauto.
(* 여기를 채우세요 *) Admitted.

Example reduces :
  tm_test -->* 6.
Proof.
(*
  unfold tm_test. normalize.
*)
(* 여기를 채우세요 *) Admitted.

End LetTest1.
```]

==== 합 <plf-MoreStlc-lab293>

#linked(20)[```coq
Module Sumtest1.

Definition tm_test :=
  <{ case (inl Nat $5) of
     | inl x ⇒ x
     | inr y ⇒ y }>.

Example typechecks :
  <{ empty |-- tm_test \in Nat }>.
Proof. unfold tm_test. eauto. (* 여기를 채우세요 *) Admitted.

Example reduces :
  tm_test -->* 5.
Proof.
(*
  unfold tm_test. normalize.
*)
(* 여기를 채우세요 *) Admitted.

End Sumtest1.

Module Sumtest2.

(* let processSum =
     \x:Nat+Nat.
        case x of
          inl n => n
          inr n => tm_test0 n then 1 else 0 in
   (processSum (inl Nat 5), processSum (inr Nat 5))    *)

Definition tm_test :=
  <{ let processSum =
     (\x:Nat + Nat,
       case x of
        | inl n ⇒ n
        | inr n ⇒ (if₀ n then $1 else $0)) in
     (processSum (inl Nat $5), processSum (inr Nat $5)) }>.

Example typechecks :
  <{ empty |-- tm_test \in Nat × Nat }>.
Proof. unfold tm_test. eauto 10. (* 여기를 채우세요 *) Admitted.

Example reduces :
  tm_test -->* <{ ($5, $0) }>.
Proof.
(*
  unfold tm_test. normalize.
*)
(* 여기를 채우세요 *) Admitted.

End Sumtest2.
```]

==== 리스트 <plf-MoreStlc-lab294>

#linked(21)[```coq
Module ListTest.

(* let l = cons 5 (cons 6 (nil Nat)) in
   case l of
     nil => 0
   | x::y => x*x *)

Definition tm_test :=
  <{ let l = ($5 :: $6 :: (nil Nat)) in
     case l of
     | nil ⇒ $0
     | x :: y ⇒ (x × x) }>.

Example typechecks :
  <{ empty |-- tm_test \in Nat }>.
Proof. unfold tm_test. eauto. (* 여기를 채우세요 *) Admitted.

Example reduces :
  tm_test -->* 25.
Proof.
(*
  unfold tm_test. normalize.
*)
(* 여기를 채우세요 *) Admitted.

End ListTest.
```]

==== `fix` <plf-MoreStlc-lab295>

#linked(22)[```coq
Module FixTest1.

Definition fact :=
  <{ fix
      (\f:Nat→Nat,
        \a:Nat,
         if₀ a then $1 else (a × (f (pred a)))) }>.
```]

(주의: `fact`의 타입 검사가 통과하더라도 여전히 일부 규칙이 틀렸을 수 있습니다!)

#linked(23)[```coq
Example typechecks :
  <{ empty |-- fact \in Nat → Nat }>.
Proof. unfold fact. auto 10. (* 여기를 채우세요 *) Admitted.

Example reduces :
  <{ fact $4 }> -->* 24.
Proof.
(*
  unfold fact. normalize.
*)
(* 여기를 채우세요 *) Admitted.

End FixTest1.

Module FixTest2.

Definition map :=
  <{ \g:Nat→Nat,
       fix
         (\f:(List Nat)→(List Nat),
            \l:List Nat,
               case l of
               | nil ⇒ nil Nat
               | x::l ⇒ ((g x)::(f l))) }>.

Example typechecks :
  <{ empty |-- map \in
     (Nat → Nat) → (List Nat) → (List Nat) }>.
Proof. unfold map. auto 10. (* 여기를 채우세요 *) Admitted.

Example reduces :
  <{ map (\a:Nat, succ a) ($1 :: $2 :: (nil Nat)) }>
  -->* <{ $2 :: $3 :: (nil Nat) }>.
Proof.
(*
  unfold map. normalize.
*)
(* 여기를 채우세요 *) Admitted.

End FixTest2.

Module FixTest3.

Definition equal :=
  <{ fix
        (\eq:Nat→Nat→Nat,
           \m:Nat, \n:Nat,
             if₀ m then (if₀ n then $1 else $0)
             else (if₀ n
                   then $0
                   else (eq (pred m) (pred n)))) }>.

Example typechecks :
 <{ empty |-- equal \in Nat → Nat → Nat }>.
Proof. unfold equal. auto 10. (* 여기를 채우세요 *) Admitted.

Example reduces :
  <{ equal $4 $4 }> -->* 1.
Proof.
(*
  unfold equal. normalize.
*)
(* 여기를 채우세요 *) Admitted.
(* GRADE_THEOREM 0.25: reduces *)

Example reduces2 :
  <{ equal $4 $5 }> -->* 0.
Proof.
(*
  unfold equal. normalize.
*)
(* 여기를 채우세요 *) Admitted.
(* GRADE_THEOREM 0.25: reduces2 *)

End FixTest3.

Module FixTest4.

Definition eotest :=
  <{ let evenodd =
           fix
           (\eo: (Nat → Nat) × (Nat → Nat),
              (\n:Nat, if₀ n then $1 else (eo.snd (pred n)),
               \n:Nat, if₀ n then $0 else (eo.fst (pred n)))) in
     let even = evenodd.fst in
     let odd  = evenodd.snd in
     (even $3, even $4) }>.

Example typechecks :
  <{ empty |-- eotest \in Nat × Nat }>.
Proof. unfold eotest. eauto 30. (* 여기를 채우세요 *) Admitted.

Example reduces :
  eotest -->* <{ ($0, $1) }>.
Proof.
(*
  unfold eotest. eauto 10. normalize.
*)
(* 여기를 채우세요 *) Admitted.

End FixTest4.
End Examples.
☐
```]

=== 타이핑의 성질 <plf-MoreStlc-lab296>
],
  "일반 재귀 26": [
==== 진행 <plf-MoreStlc-lab297>

===== 연습문제: 별 3개, 표준 (STLCExtended.progress) <plf-MoreStlc-lab298>
],
  "연습문제 STLCExtended.progress": body => body,
  "일반 재귀 27": [
정리: empty |\-- t ∈ T라고 가정합시다. 그러면 1. t가 값이거나, 2. 어떤 t'에 대해 t \--> t'입니다.
],
  "canonical_forms_fun": none,
  "progress": [
#linked(24)[```coq
Theorem progress : ∀ t T,
     <{ empty |-- t \in T }> →
     value t ∨ ∃ t', t --> t'.
Proof with eauto.
  intros t T Ht.
  remember empty as Gamma.
  generalize dependent HeqGamma.
  induction Ht; intros HeqGamma; subst.
  - (* T_Var *)
    (* 주어진 타이핑 유도의 마지막 규칙은 T_Var일 수 없습니다.
       (문맥이 비어 있으므로) empty |-- x ∈ T 인 경우는
       결코 있을 수 없기 때문입니다. *)
    discriminate H.
  - (* T_Abs *)
    (* T_Abs 규칙이 마지막으로 사용되었다면
       t = \ x0 : T2, t1 이고, 이는 값입니다. *)
    left...
  - (* T_App *)
    (* 마지막으로 적용된 규칙이 T_App이었다면 t = t1 t2 이고,
       규칙의 형태로부터 다음을 알 수 있습니다.
         empty |-- t1 ∈ T1 → T2
         empty |-- t2 ∈ T1
       귀납 가설에 의해 t1과 t2는 각각 값이거나
       한 단계 진행할 수 있습니다. *)
    right.
    destruct IHHt1; subst...
    + (* t1이 값인 경우 *)
      destruct IHHt2; subst...
      × (* t2가 값인 경우 *)
        (* t1과 t2가 모두 값이면, 화살표 타입을 가질 수 있는 값은
           추상화뿐이므로 t1 = \x0 : T0, t11 임을 압니다.
           그런데 ST_AppAbs에 의해
           (\x0 : T0, t11) t2 --> [x:=t2]t11 입니다. *)
        destruct H; try solve_by_invert.
        ∃ <{ [x₀ := t₂]t₁ }>...
      × (* t2가 한 단계 진행하는 경우 *)
        (* t1이 값이고 t2 --> t2' 이면,
           ST_App2에 의해 t1 t2 --> t1 t2' 입니다. *)
        destruct H₀ as [t₂' Hstp]. ∃ <{t₁ t₂'}>...
    + (* t1이 한 단계 진행하는 경우 *)
      (* 마지막으로, t1 --> t1' 이면 ST_App1에 의해
         t1 t2 --> t1' t2 입니다. *)
      destruct H as [t₁' Hstp]. ∃ <{t₁' t₂}>...
  - (* T_Nat *)
    left...
  - (* T_Succ *)
    right.
    destruct IHHt...
    + (* t1이 값인 경우 *)
      destruct H; try solve_by_invert.
      ∃ <{ $(S n) }>...
    + (* t1이 한 단계 진행하는 경우 *)
      destruct H as [t' Hstp].
      ∃ <{succ t'}>...
  - (* T_Pred *)
    right.
    destruct IHHt...
    + (* t1이 값인 경우 *)
      destruct H; try solve_by_invert.
      ∃ <{ $(n - 1) }>...
    + (* t1이 한 단계 진행하는 경우 *)
      destruct H as [t' Hstp].
      ∃ <{pred t'}>...
  - (* T_Mult *)
    right.
    destruct IHHt1...
    + (* t1이 값인 경우 *)
      destruct IHHt2...
      × (* t2가 값인 경우 *)
        destruct H; try solve_by_invert.
        destruct H₀; try solve_by_invert.
        ∃ <{ $(n × n₀) }>...
      × (* t2가 한 단계 진행하는 경우 *)
        destruct H₀ as [t₂' Hstp].
        ∃ <{t₁ × t₂'}>...
    + (* t1이 한 단계 진행하는 경우 *)
      destruct H as [t₁' Hstp].
      ∃ <{t₁' × t₂}>...
  - (* T_Test0 *)
    right.
    destruct IHHt1...
    + (* t1이 값인 경우 *)
      destruct H; try solve_by_invert.
      destruct n as [|n'].
      × (* n₁=0 *)
        ∃ t₂...
      × (* n₁<>0 *)
        ∃ t₃...
    + (* t1이 한 단계 진행하는 경우 *)
      destruct H as [t₁' H₀].
      ∃ <{if₀ t₁' then t₂ else t₃}>...
  - (* T_Inl *)
    destruct IHHt...
    + (* t1이 한 단계 진행하는 경우 *)
      right. destruct H as [t₁' Hstp]...
      (* exists (tm_inl _ t1')... *)
  - (* T_Inr *)
    destruct IHHt...
    + (* t1이 한 단계 진행하는 경우 *)
      right. destruct H as [t₁' Hstp]...
      (* exists (tm_inr _ t1')... *)
  - (* T_Case *)
    right.
    destruct IHHt1...
    + (* t0이 값인 경우 *)
      destruct H; try solve_by_invert.
      × (* t0이 inl인 경우 *)
        ∃ <{ [x₁:=v]t₁ }>...
      × (* t0이 inr인 경우 *)
        ∃ <{ [x₂:=v]t₂ }>...
    + (* t0이 한 단계 진행하는 경우 *)
      destruct H as [t₀' Hstp].
      ∃ <{case t₀' of | inl x₁ ⇒ t₁ | inr x₂ ⇒ t₂}>...
  - (* T_Nil *)
    left...
  - (* T_Cons *)
    destruct IHHt1...
    + (* 머리가 값인 경우 *)
      destruct IHHt2...
      × (* 꼬리가 한 단계 진행하는 경우 *)
        right. destruct H₀ as [t₂' Hstp].
        ∃ <{t₁ :: t₂'}>...
    + (* 머리가 한 단계 진행하는 경우 *)
      right. destruct H as [t₁' Hstp].
      ∃ <{t₁' :: t₂}>...
  - (* T_Lcase *)
    right.
    destruct IHHt1...
    + (* t1이 값인 경우 *)
      destruct H; try solve_by_invert.
      × (* t1=tm_nil *)
        ∃ t₂...
      × (* t1=tm_cons v1 v2 *)
        ∃ <{ [x₂:=v₂]([x₁:=v₁]t₃) }>...
    + (* t1이 한 단계 진행하는 경우 *)
      destruct H as [t₁' Hstp].
      ∃ <{case t₁' of | nil ⇒ t₂ | x₁ :: x₂ ⇒ t₃}>...
  - (* T_Unit *)
    left...

  (* 증명을 완성하세요. *)

  (* 쌍 *)
  (* 여기를 채우세요 *)
  (* let *)
  (* 여기를 채우세요 *)
  (* fix *)
  (* 여기를 채우세요 *)
(* 여기를 채우세요 *) Admitted.
```]

☐

=== 약화 <plf-MoreStlc-lab299>

약화에 대한 주장과 (자동화된) 증명은 원래의 STLC에서와 똑같습니다. (eauto의 탐색 깊이만 7로 늘리면 됩니다.)

#linked(25)[```coq
Lemma weakening : ∀ Gamma Gamma' t T,
     includedin Gamma Gamma' →
     <{ Gamma  |-- t \in T }> →
     <{ Gamma' |-- t \in T }>.
Proof.
  intros Gamma Gamma' t T H Ht.
  generalize dependent Gamma'.
  induction Ht; eauto 7 using includedin_update.
Qed.

Lemma weakening_empty : ∀ Gamma t T,
     <{ empty |-- t \in T }> →
     <{ Gamma |-- t \in T }>.
Proof.
  intros Gamma t T.
  eapply weakening.
  discriminate.
Qed.
```]

==== 치환 <plf-MoreStlc-lab300>

===== 연습문제: 별 2개, 표준 (STLCExtended.substitution\_preserves\_typing) <plf-MoreStlc-lab301>

`substitution_preserves_typing`의 증명을 완성하세요.

#linked(26)[```coq
Lemma substitution_preserves_typing : ∀ Gamma x U t v T,
  <{ x ⊢> U ; Gamma |-- t \in T }> →
  <{ empty |-- v \in U }>  →
  <{ Gamma |-- [x:=v]t \in T }>.
Proof with eauto.
  intros Gamma x U t v T Ht Hv.
  generalize dependent Gamma. generalize dependent T.
  (* 증명: 항 t에 대한 귀납법으로 증명합니다. var와 abs를
     제외한 대부분의 경우는 귀납 가설에서 바로 나옵니다.
     이 두 경우는 변수들이 어떻게 상호작용하는지 추론해야
     하므로 자동으로 되지 않습니다. 이 경우들의 증명은
     STLC에서의 증명과 비슷합니다.
     설명은 StlcProp.v를 참고하세요. *)
  induction t; intros T Gamma H;
  (* 각 경우에서 H의 유도를 살펴보고 싶습니다 *)
    inversion H; clear H; subst; simpl; eauto.
  - (* var *)
    rename s into y. destruct (eqb_spec x y); subst.
    + (* x=y *)
      rewrite update_eq in H₂.
      injection H₂ as H₂; subst.
      apply weakening_empty. assumption.
    + (* x<>y *)
      apply T_Var. rewrite update_neq in H₂; auto.
  - (* abs *)
    rename s into y, t into S.
    destruct (eqb_spec x y); subst; apply T_Abs.
    + (* x=y *)
      rewrite update_shadow in H₅. assumption.
    + (* x<>y *)
      apply IHt.
      rewrite update_permute; auto.

  - (* tm_case *)
    rename s into x₁, s₀ into x₂.
    eapply T_Case...
    + (* 왼쪽 갈래 *)
      destruct (eqb_spec x x₁); subst.
      × (* x = x₁ *)
        rewrite update_shadow in H₈. assumption.
      × (* x <> x₁ *)
        apply IHt2.
        rewrite update_permute; auto.
    + (* 오른쪽 갈래 *)
      destruct (eqb_spec x x₂); subst.
      × (* x = x₂ *)
        rewrite update_shadow in H₉. assumption.
      × (* x <> x₂ *)
        apply IHt3.
        rewrite update_permute; auto.
  - (* tm_lcase *)
    rename s into y₁, s₀ into y₂.
    eapply T_Lcase...
    destruct (eqb_spec x y₁); subst.
    + (* x=y₁ *)
      destruct (eqb_spec y₂ y₁); subst.
      × (* y₂=y₁ *)
        repeat rewrite update_shadow in H₉.
        rewrite update_shadow.
        assumption.
      × rewrite update_permute in H₉; [|assumption].
        rewrite update_shadow in H₉.
        rewrite update_permute;  assumption.
    + (* x<>y₁ *)
      destruct (eqb_spec x y₂); subst.
      × (* x=y₂ *)
        rewrite update_shadow in H₉.
        assumption.
      × (* x<>y₂ *)
        apply IHt3.
        rewrite (update_permute _ _ _ _ _ _ n₀) in H₉.
        rewrite (update_permute _ _ _ _ _ _ n) in H₉.
        assumption.

  (* 증명을 완성하세요. *)

  (* 여기를 채우세요 *) Admitted.
```]

☐

==== 보존 <plf-MoreStlc-lab302>

===== 연습문제: 별 3개, 표준 (STLCExtended.preservation) <plf-MoreStlc-lab303>

`preservation`의 증명을 완성하세요.

#linked(27)[```coq
Theorem preservation : ∀ t t' T,
     <{ empty |-- t \in T }> →
     t --> t'  →
     <{ empty |-- t' \in T }>.
Proof with eauto.
  intros t t' T HT. generalize dependent t'.
  remember empty as Gamma.
  (* 증명: 주어진 타이핑 유도에 대한 귀납법으로 증명합니다. 많은
     경우가 모순입니다(T_Var, T_Abs). 여기서는 흥미로운
     경우만 보입니다. 이번에도 설명은
     StlcProp.v를 참고하세요. *)
  induction HT;
    intros t' HE; subst; inversion HE; subst...
  - (* T_App *)
    inversion HE; subst...
    + (* ST_AppAbs *)
      apply substitution_preserves_typing with T₂...
      inversion HT₁...
  (* T_Case *)
  - (* ST_CaseInl *)
    inversion HT₁; subst.
    eapply substitution_preserves_typing...
  - (* ST_CaseInr *)
    inversion HT₁; subst.
    eapply substitution_preserves_typing...
  - (* T_Lcase *)
    + (* ST_LcaseCons *)
      inversion HT₁; subst.
      apply substitution_preserves_typing with <{{List T₁}}>...
      apply substitution_preserves_typing with T₁...

  (* 증명을 완성하세요. *)

  (* fst와 snd *)
  (* 여기를 채우세요 *)
  (* let *)
  (* 여기를 채우세요 *)
  (* fix *)
  (* 여기를 채우세요 *)
(* 여기를 채우세요 *) Admitted.
```]

☐

#linked(28)[```coq
End STLCExtended.

(* 2026-08-24 09:57 *)
```]
],
)

#morestlc(..side(ids, parts))

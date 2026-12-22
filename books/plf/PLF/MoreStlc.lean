import VersoManual
import SFVerso
import PLF.MoreStlc.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "MoreStlc: 단순 타입 람다 계산법 더 알아보기" =>
%%%
tag := "MoreStlc"
file := "MoreStlc"
number := false
%%%

```coq (links := 1)
Set Warnings "-notation-overridden,-parsing".
From PLF Require Import Maps.
From PLF Require Import Types.
From PLF Require Import Smallstep.
From PLF Require Import Stlc.
```

# STLC의 간단한 확장
%%%
tag := "MoreStlc-lab266"
file := "Simple-Extensions-to-STLC"
number := false
%%%

단순 타입 람다 계산법(STLC)은 이론적 성질이 흥미로울 만큼 풍부한 구조를 갖추고 있지만, 프로그래밍 언어라고 하기에는 부족한 점이 많습니다!

이 장에서는 타이핑 수준에서 간단히 다룰 수 있는 친숙한 기능들을 여럿 도입해, 실제 언어와의 간극을 좁혀 나가기 시작합니다.

## 수
%%%
tag := "MoreStlc-lab267"
number := false
%%%

`StlcProp` 장 끝의 `STLCArith` 연습문제에서 보았듯이, 자연수를 위한 타입, 상수, 기본 연산을 추가하는 일은 쉽습니다. 기본적으로 {ref "Types"}[Types] 장과 {ref "Stlc"}[Stlc] 장을 합치기만 하면 됩니다. 기계 정수나 부동소수점 수처럼 더 현실적인 수 타입을 추가하는 것도 간단합니다. 물론 수에 대한 기본 연산의 명세는 더 까다로워지지만요.

## let 바인딩
%%%
tag := "MoreStlc-lab268"
number := false
%%%

복잡한 식을 작성할 때는 일부 부분식에 이름을 붙여 반복을 피하고 가독성을 높일 수 있으면 유용합니다. 대부분의 언어는 이를 위한 방법을 하나 이상 제공합니다. 예를 들어 OCaml(그리고 Rocq)에서는 `let` `x=t₁` `in` `t₂`라고 써서 "식 `t₁`을 값으로 축약하고, `t₂`를 축약하는 동안 이름 `x`를 이 값에 바인딩하라"는 뜻을 나타낼 수 있습니다.

우리의 `let` 바인더는 OCaml을 따라 표준적인 _값에 의한 호출(call-by-value)_ 평가 순서를 택합니다. 즉 `let` 본문의 축약을 시작하기 전에 `let`으로 바인딩되는 항을 완전히 축약해야 합니다. 타이핑 규칙 `T_Let`에 따르면 `let`의 타입은 다음과 같이 계산할 수 있습니다. 먼저 `let`으로 바인딩되는 항의 타입을 계산하고, 그 타입을 가진 바인딩으로 문맥을 확장한 다음, 이렇게 확장된 문맥에서 본문의 타입을 계산합니다(이것이 곧 `let` 식 전체의 타입이 됩니다).

책의 이 시점에 이르렀으니, 같은 정보를 전하는 긴 영어 문장을 헤쳐 나가는 것보다는 이 새 기능을 정의하는 규칙을 그냥 보는 편이 더 쉬울 것입니다. 규칙은 다음과 같습니다.

구문:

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

## 쌍
%%%
tag := "MoreStlc-lab269"
number := false
%%%

Rocq로 작성한 함수형 프로그래밍 예제에서는 값의 _쌍_을 자주 사용했습니다. 이런 쌍의 타입을 _곱 타입_이라고 합니다.

쌍의 형식화는 따로 논의할 가치가 없을 정도로 간단합니다. 그래도 공통된 패턴을 강조하기 위해 정의의 여러 부분을 간단히 살펴봅시다.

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

축약을 위해서는 쌍과 사영이 어떻게 동작하는지 규정하는 새 규칙이 몇 가지 필요합니다.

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

`T_Pair`는 `t₁`이 타입 `T₁`을 가지고 `t₂`가 타입 `T₂`를 가지면 `(t₁,t₂)`가 타입 `T₁×T₂`를 가진다고 말합니다. 반대로 `T_Fst`와 `T_Snd`는 `t₀`이 곱 타입 `T₁×T₂`를 가지면(즉 쌍으로 축약될 것이라면) 이 쌍에서 나온 사영의 타입이 각각 `T₁`과 `T₂`라고 알려 줍니다.

## 유닛
%%%
tag := "MoreStlc-lab270"
number := false
%%%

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

원소가 하나뿐인 타입을 굳이 정의하는 것이 조금 이상해 보일 수도 있습니다. 결국 이런 타입에 속하는 계산은 모두 자명하지 않을까요?

타당한 질문입니다. 실제로 STLC에서 `Unit` 타입은 그리 중요하지 않습니다(아래에서 두 가지 쓰임새를 보겠지만요). `Unit`이 정말 유용해지는 곳은 _부수 효과_가 있는 더 풍부한 언어, 예를 들어 변수나 포인터를 변경하는 대입문, 예외를 비롯한 여러 비지역 제어 구조 등이 있는 언어입니다. 이런 언어에서는 효과만을 위해 평가되는 식의 (자명한) 결과에 붙일 타입이 있으면 편리합니다.

아닙니다! 예를 들어 (\\x:Unit,x) unit 역시 타입 unit을 가지는 _항_입니다.

## 합
%%%
tag := "MoreStlc-lab271"
number := false
%%%

많은 프로그램은 서로 다른 두 가지 형태를 띨 수 있는 값을 다뤄야 합니다. 예를 들어 대학 데이터베이스에서 학생을 이름_이나_ 학번 _중 하나_로 식별할 수 있습니다. 검색 함수는 일치하는 값_이나_ 오류 코드 _중 하나_를 반환할 수 있습니다.

이들은 이항 _합 타입_(_서로소 합집합(disjoint union)_이라고도 합니다)의 구체적인 예입니다. 합 타입은 주어진 두 타입 중 하나에서 나온 값들의 집합을 나타냅니다. 예를 들면 다음과 같습니다.

```
       Nat + Bool
```

이런 타입의 원소는 성분 타입의 원소에 _태그를 붙여_ 만듭니다. 예를 들어 `n`이 `Nat`이면 `inl` `n`은 `Nat+Bool`의 원소입니다. 마찬가지로 `b`가 `Bool`이면 `inr` `b`는 `Nat+Bool`입니다. 태그 이름 `inl`과 `inr`은 이들을 다음과 같은 함수로 생각하는 데서 나왔습니다.

```
       inl ∈ Nat  -> Nat + Bool
       inr ∈ Bool -> Nat + Bool
```

이 함수들은 `Nat`이나 `Bool`의 원소를 합 타입 `Nat+Bool`의 왼쪽 성분과 오른쪽 성분으로 "주입(inject)"합니다. (하지만 우리가 형식화하는 방식에서는 이들을 실제로 함수로 다루지 않는다는 점에 유의하세요. `inl`과 `inr`은 키워드이고, `inl` `t`과 `inr` `t`는 함수 적용이 아니라 기본 구문 형태입니다.)

일반적으로 타입 `T₁` `+` `T₂`의 원소는 토큰 `inl`로 태그를 붙인 `T₁`의 원소들과 `inr`로 태그를 붙인 `T₂`의 원소들로 이루어집니다.

Rocq 프로그래밍에서 보았듯이, 합의 중요한 용도 하나는 오류를 알리는 것입니다.

```
      div ∈ Nat -> Nat -> (Nat + Unit)
      div =
        \x:Nat, \y:Nat,
          if iszero y then
            inr unit
          else
            inl ...
```

위의 타입 `Nat` `+` `Unit`은 사실 Rocq의 `option` `nat`과 동형입니다. 즉 둘 사이를 오가며 변환하는 함수를 쉽게 작성할 수 있습니다.

합 타입의 원소를 _사용_하려면 이를 분해하는 `case` 구문(Rocq의 `match`를 아주 단순화한 형태)을 도입합니다. 예를 들어 다음 프로시저는 `Nat+Bool`을 `Nat`으로 변환합니다.

```
    getNat ∈ Nat+Bool -> Nat
    getNat =
      \x:Nat+Bool,
        case x of
          inl n => n
        | inr b => if b then 1 else 0
```

좀 더 형식적으로 쓰면 다음과 같습니다.

구문:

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

함수에서 그랬던 것처럼, `inl`과 `inr`에 타입 표기를 붙여 타이핑 관계를 결정적으로(모든 항이 최대 하나의 타입을 가지도록) 만듭니다.

이 추가 정보가 없다면, 예를 들어 타이핑 규칙 `T_Inl`은 `t₁`이 타입 `T₁`의 원소임을 보이고 나면 _임의의_ 타입 `T₂`에 대해 `inl` `t₁`이 `T₁` `+` `T₂`의 원소임을 유도할 수 있다고 말해야 할 것입니다. 그러면 예를 들어 `inl` `5` `:` `Nat` `+` `Nat`과 `inl` `5` `:` `Nat` `+` `Bool`을 둘 다 (그리고 무한히 많은 다른 타입도) 유도할 수 있습니다. 이런 특이한 점(엄밀히 말하면 타입의 유일성이 깨지는 것)이 있으면, 지금까지 본 다른 모든 기능에서처럼 "규칙을 아래에서 위로 읽는" 것만으로는 타입 검사 알고리즘을 만들 수 없게 됩니다.

이 어려움을 해결하는 방법은 여러 가지입니다. 여기서 채택한 간단한 방법은 주입을 할 때 프로그래머가 합 타입의 "반대쪽"을 명시적으로 표기하도록 강제하는 것입니다. 프로그래머에게는 조금 번거롭지만(그래서 실제 언어는 다른 해법을 씁니다), 이해하고 형식화하기는 쉽습니다.

## 리스트
%%%
tag := "MoreStlc-lab272"
number := false
%%%

지금까지 본 타이핑 기능은 `Bool` 같은 _기본 타입_과, `→`나 `×`처럼 기존 타입으로 새 타입을 만드는 _타입 생성자_로 분류할 수 있습니다. 또 하나의 유용한 타입 생성자로 `List`가 있습니다. 모든 타입 `T`에 대해, 타입 `List` `T`는 원소가 `T`에서 나온 유한한 길이의 리스트를 나타냅니다.

원리적으로는 쌍, 합, 유닛, 그리고 _재귀_ 타입을 이용해 리스트를 인코딩할 수 있습니다. 하지만 재귀 타입에 의미론을 부여하는 일은 간단하지 않습니다. 그래서 여기서는 리스트라는 특수한 경우를 직접 다루겠습니다.

아래에 리스트의 구문, 의미론, 타이핑 규칙을 제시합니다. `nil`에는 명시적 타입 표기가 반드시 있어야 하고 `cons`에는 타입 표기를 붙일 수 없다는 점만 빼면, 이 리스트는 Rocq에서 만들었던 리스트와 본질적으로 같습니다. "빈 리스트의 `head`는 무엇인가?" 같은 질문을 다루지 않기 위해, 리스트를 분해할 때는 `head`와 `tail` 연산자 대신 `case`를 사용합니다.

예를 들어 다음은 수 리스트의 처음 두 원소의 합을 계산하는 함수입니다.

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

## 일반 재귀
%%%
tag := "MoreStlc-lab273"
number := false
%%%

(Rocq를 포함한) 대부분의 프로그래밍 언어가 제공하는 또 다른 기능으로 재귀 함수를 정의하는 능력이 있습니다. 예를 들어 팩토리얼 함수를 다음과 같이 정의하고 사용할 수 있으면 좋겠습니다.

```
      let fact = \x:Nat,
                   if x=0 then 1 else x * (fact (pred x))) in
      fact 3.
```

이 바인더의 오른쪽에서 바인딩되는 변수 자신인 `fact`를 언급한다는 점에 유의하세요. 이는 위에서 `let`을 정의한 방식으로는 허용되지 않는 일입니다.

(`let`의 본문은 `let` 자체와 같은 문맥에서 타입 검사를 하므로, 본문 안에서 재귀적으로 등장하는 `fact`를 `T_Var` 규칙으로 조회할 때 문맥에 그 타입이 없게 됩니다.)

이런 "재귀적 정의"를 다룰 수 있도록 `let` 규칙을 바꾸는 것도 가능하지만, 추가 작업이 좀 필요합니다. 예를 들어 `step` 관계를 정의할 때 재귀 함수 정의들을 담은 별도의 "환경"을 함께 넘겨주어야 합니다. 여기서는 더 간단한 길을 택하겠습니다.

재귀 함수를 표현하는 또 다른 방법을 소개합니다. 조금 더 장황하지만 표현력은 똑같고 형식화하기는 훨씬 더 간단합니다. 재귀적 정의를 작성하는 대신, 축약 도중 필요할 때마다 오른쪽에 있는 재귀적 정의를 "펼쳐 주는" `fix`라는 _고정점 연산자_를 정의하는 것입니다.

예를 들어 다음과 같이 쓰는 대신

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

앞의 것에서 뒤의 것을 다음과 같이 이끌어 낼 수 있습니다.

* `fact`의 정의 오른쪽에서 `fact`를 재귀적으로 참조하는 부분을 새 변수 `f`로 바꿉니다.

* 맨 앞에 `f`를 바인딩하는 추상화를 적절한 타입 표기와 함께 추가합니다. (`Nat→Nat` 타입이었던 `fact` 자리에 `f`를 쓰고 있으므로, `f`도 같은 타입을 가져야 합니다.) 새 추상화의 타입은 `(Nat→Nat)` `→` `(Nat→Nat)`입니다.

* 이 추상화에 `fix`를 적용합니다. 이 적용의 타입은 `Nat→Nat`입니다.

* 이 전체를 `fact`에 대한 평범한 `let` 바인딩의 오른쪽으로 사용합니다.

수학적 사고를 좋아하는 분들을 위해 직관을 설명하자면, `fix`에 넘겨지는 고차 함수 `f`는 `fact` 함수의 _생성기_입니다. `f`를 어떤 수 `n`까지 `fact`의 원하는 동작을 "근사"하는 함수(즉 `n` 이하의 입력에서는 올바른 결과를 반환하지만 `n`보다 큰 입력에서는 무엇을 하든 상관없는 함수)에 적용하면, `f`는 `fact`를 조금 더 잘 근사하는 함수, 즉 `n+1`까지의 입력에서 올바른 결과를 반환하는 함수를 반환합니다. 이 생성기에 `fix`를 적용하면 그 _고정점_이 반환되는데, 이것은 모든 입력 `n`에 대해 원하는 동작을 하는 함수입니다.

(여기서 "고정점"이라는 용어는 일반 수학에서와 정확히 같은 뜻으로 쓰입니다. 일반 수학에서 함수 `f`의 고정점은 `f(x)` `=` `x`를 만족하는 입력 `x`입니다. 여기서 `(Nat→Nat)->(Nat→Nat)` 타입인 함수 `F`의 고정점은 `F` `f`가 `f`와 똑같이 동작하는 `Nat→Nat` 타입의 함수 `f`입니다.)

구문:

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

`fact` `3` `=` `fix` `F` `3`을 축약해 보면서 `ST_FixAbs`가 어떻게 동작하는지 살펴봅시다. 여기서 F는 다음과 같습니다.

```
    F = (\f. \x. if x=0 then 1 else x * (f (pred x)))
```

(간결하게 쓰기 위해 타입 표기는 생략했습니다.)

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

고정점을 갖춘 단순 타입 람다 계산법은 유명하고 폭넓게 연구된 체계입니다. "부분 계산 가능 함수(partial computable functions)"를 위한 간단한 언어라는 뜻에서 흔히 _PCF_라고 부릅니다.

### 연습문제: 별 1개, 표준, 선택 (halve\_fix)
%%%
tag := "MoreStlc-lab274"
number := false
%%%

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

### 연습문제: 별 1개, 표준, 선택 (fact\_steps)
%%%
tag := "MoreStlc-lab275"
number := false
%%%

(산술 연산에 대한 통상적인 축약 규칙을 가정하고) 항 `fact` `1`이 정규형으로 축약되기까지 거치는 단계들을 차례대로 적으세요.

`(* 여기를 채우세요 *)`

☐

임의의 `T`에 대해 `T→T` 타입 함수의 고정점을 만들 수 있다는 것은 몇 가지 놀라운 결과를 낳습니다. 특히 _모든_ 타입에 그 타입을 가지는 항이 존재하게 됩니다. 이를 확인하려면 모든 타입 `T`에 대해 다음 항을 정의할 수 있다는 점을 보면 됩니다.

```coq (links := 2)
fix (\x:T,x)
```

`T_Fix`와 `T_Abs`에 의해 이 항은 타입 `T`를 가집니다. `ST_FixAbs`에 의해 이 항은 자기 자신으로 끝없이 거듭 축약됩니다. 따라서 이 항은 `T`의 _발산하는 원소_입니다.

좀 더 쓸모 있는 예로, 다음은 `fix`를 사용해 인자가 두 개인 재귀 함수를 정의하는 예입니다.

```
    equal =
      fix
        (\eq:Nat->Nat->Bool,
           \m:Nat, \n:Nat,
             if m=0 then iszero n
             else if n=0 then false
             else eq (pred m) (pred n))
```

마지막으로, 다음은 `fix`를 사용해 재귀 함수의 _쌍_을 정의하는 예입니다(규칙 `T_Fix`의 타입 `T₁`이 함수 타입일 필요가 없다는 사실을 보여 줍니다).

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

## 레코드
%%%
tag := "MoreStlc-lab276"
number := false
%%%

STLC의 기본 확장에 대한 마지막 예로, _레코드_와 그 타입을 정의하는 방법을 간단히 살펴봅시다. 직관적으로 레코드는 쌍을 두 가지 방향으로 간단히 일반화해 얻을 수 있습니다. 레코드는 (이항만이 아니라) n항이고, 그 필드에는 (위치가 아니라) _레이블_로 접근합니다.

구문:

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

위의 정의를 형식화하는 방법은 여러 가지입니다.

* 구문 형태와 추론 규칙을 위에서 제시한 형태에 최대한 가깝게 그대로 형식화할 수 있습니다. 이 방법은 개념적으로 간단하며, 실제 컴파일러를 만든다면 아마 이렇게 하고 싶을 것입니다(특히 프로그래머가 이해하기 쉬운 형태로 오류 메시지를 출력할 수 있게 해 줍니다). 하지만 규칙의 형식적 버전은 그리 보기 좋지도, 다루기 쉽지도 않을 것입니다. 위의 `...`를 모두 명시적인 양화나 조건 제시법(comprehension)으로 바꿔야 하기 때문입니다. 이런 이유로 이 장 끝의 확장 연습문제에는 레코드가 포함되지 않습니다. (그래도 여기서 레코드를 비형식적으로 논의해 두는 것은 유용합니다. {ref "Sub"}[Sub] 장에 이르렀을 때 타입 시스템에 서브타이핑을 추가하는 동기를 부여하는 데 도움이 되기 때문입니다.)

* 아니면 레코드를 더 매끄럽게 표현하는 방법을 찾을 수도 있습니다. 예를 들어 레코드 전체를 한꺼번에 만드는 하나의 통짜 생성자 대신, 빈 레코드를 위한 생성자 하나와 기존 레코드에 필드 하나를 추가하는 생성자 하나로 이루어진 이항 표현을 쓰는 것입니다. 레코드가 있는 계산법의 메타이론을 연구하는 것이 주된 관심사라면 이것이 올바른 방법입니다. 깔끔하고 우아한 정의와 증명으로 이어지기 때문입니다. {ref "Records"}[Records] 장에서 이를 어떻게 하는지 보여 줍니다.

* 마지막으로, 원한다면 레코드 표기법은 쌍과 곱 타입을 사용하는 더 복잡한 식의 비형식적인 약칭일 뿐이라고 규정해서 레코드를 형식화하는 일 자체를 피할 수도 있습니다. 다음 절에서 이 접근법을 대략적으로 살펴봅니다.

### 레코드 인코딩하기 (선택 사항)
%%%
tag := "MoreStlc-lab277"
number := false
%%%

쌍과 `unit`만으로 레코드를 인코딩하는 방법을 살펴봅시다. (이 영리한 인코딩과, 이것이 서브타이핑이 있는 체계로도 확장된다는 관찰은 Luca Cardelli의 것입니다.)

먼저 중첩된 쌍과 `unit` 값을 사용하면 임의 크기의 _튜플_을 인코딩할 수 있다는 점을 봅시다. 쌍 표기법 `(t₁,t₂)`를 중복해서 쓰지 않도록, 튜플은 레이블 없는 중괄호로 적겠습니다. 그러면 `{}`는 빈 튜플, `{5}`는 원소가 하나인 튜플, `{5,6}`은 2-튜플(사실상 쌍과 같음), `{5,6,7}`은 삼중쌍이 되는 식입니다.

```
      {}                 ---->  unit
      {t1, t2, ..., tn}  ---->  (t1, trest)
                                where {t2, ..., tn} ----> trest
```

마찬가지로 튜플 타입은 중첩된 곱 타입으로 인코딩할 수 있습니다.

```
      {}                 ---->  Unit
      {T1, T2, ..., Tn}  ---->  T1 * TRest
                                where {T2, ..., Tn} ----> TRest
```

튜플에서 필드를 사영하는 연산은 둘째 사영을 여러 번 한 뒤 첫째 사영을 하는 것으로 인코딩할 수 있습니다.

```
      t.0        ---->  t.fst
      t.(n+1)    ---->  (t.snd).n
```

다음으로, 레코드 레이블에 어떤 전순서가 있어서 각 레이블에 고유한 자연수를 대응시킬 수 있다고 가정합시다. 이 수를 레이블의 _위치_라고 합니다. 예를 들어 위치를 다음과 같이 지정할 수 있습니다.

```
      레이블  위치
      a       0
      b       1
      c       2
      ...     ...
      bar     1395
      ...     ...
      foo     4460
      ...     ...
```

이 위치를 이용해 필드를 위치 순서대로 정렬함으로써 레코드 값을 튜플(즉 중첩된 쌍)로 인코딩합니다. 예를 들면 다음과 같습니다.

```
      {a=5,b=6}       ---->   {5,6}
      {a=5,c=7}       ---->   {5,unit,7}
      {c=7,a=5}       ---->   {5,unit,7}
      {c=5,b=3}       ---->   {unit,3,5}
      {f=8,c=5,a=7}   ---->   {7,unit,5,unit,unit,8}
      {f=8,c=5}       ---->   {unit,unit,5,unit,unit,8}
```

각 필드는 그 레이블에 대응하는 위치에 나타나고, 튜플의 크기는 위치가 가장 큰 레이블로 정해지며, 쓰이지 않는 위치는 `unit`으로 채운다는 점에 유의하세요.

레코드 타입에도 정확히 같은 일을 합니다.

```
      {a:Nat,b:Nat}       ---->   {Nat,Nat}
      {c:Nat,a:Nat}       ---->   {Nat,Unit,Nat}
      {f:Nat,c:Nat}       ---->   {Unit,Unit,Nat,Unit,Unit,Nat}
```

마지막으로, 레코드 사영은 적절한 위치에 대한 튜플 사영으로 인코딩합니다.

```
      t.l ----> t.(l의 위치)
```

원래의 "직접적인" 레코드 표현에 대한 모든 타이핑 규칙이 이 인코딩에서도 성립함을 확인하는 것은 어렵지 않습니다. (축약 규칙은 "거의 성립"합니다. 완전히 성립하지는 않는데, 인코딩이 필드의 순서를 바꾸기 때문입니다.)

물론 레이블이 `foo`인 레코드를 쓰기라도 하면 이 인코딩은 그리 효율적이지 않을 것입니다! 하지만 실제로는 보기만큼 나쁘지는 않습니다. 예를 들어 컴파일러가 프로그램 전체를 한꺼번에 볼 수 있다고 가정하면, 가장 자주 쓰이는 레이블에 작은 위치를 배정하도록 레이블 번호를 _선택_할 수 있습니다. 실제로 본질적으로 이렇게 하는 산업용 컴파일러들이 있습니다!

### 배리언트 (선택 사항)
%%%
tag := "MoreStlc-lab278"
number := false
%%%

곱을 레코드로 일반화할 수 있듯이, 합은 _배리언트_라고 부르는 n항의 레이블 붙은 타입으로 일반화할 수 있습니다. `T₁+T₂` 대신 `<l₁:T₁,l₂:T₂,...ln:Tn>`와 같이 쓸 수 있는데, 여기서 `l₁`, `l₂`, ...는 인스턴스를 만들 때와 case 갈래의 레이블로 모두 쓰이는 필드 레이블입니다.

이런 n항 배리언트만 있으면 리스트나 트리 같은 임의의 귀납적 데이터 타입을 밑바닥부터 만드는 데 필요한 장치가 거의 다 갖춰집니다. 빠진 것은 타입 정의에서 _재귀_를 허용하는 방법뿐입니다. 여기서는 이를 다루지 않지만, 여러 교재에서 자세히 다루고 있습니다. 예를 들어 Types and Programming Languages {anchorRef "Bib-Pierce-2002"}[\[Pierce 2002\]]를 보세요.

# 연습문제: 확장 형식화하기
%%%
tag := "MoreStlc-lab279"
file := "Exercise-Formalizing-the-Extensions"
number := false
%%%

```coq (links := 3)
Module STLCExtended.
```

이 연습문제들에서는 이 장에서 설명한 확장 중 일부를 형식화합니다. 항과 타입의 구문에 필요한 추가 부분은 미리 제공했고, 정의가 예상대로 동작하는지 확인하는 데 쓸 수 있는 예제도 몇 가지 넣어 두었습니다. 여러분은 나머지 정의를 채우고, 그에 맞게 모든 증명을 확장하면 됩니다.

시작을 돕기 위해 다음 기능의 구현은 제공했습니다.

* 수

* 합

* 리스트

* 유닛

다음 기능의 구현은 여러분이 완성해야 합니다.

* 쌍

* let (바인딩이 관련됨)

* fix

세 가지를 한 번에 모두 처리하려 하기보다는, 확장을 하나씩(먼저 쌍, 그다음 let, 그다음 fix) 따로따로 처리하는 것이 좋은 전략입니다. 각 정의나 증명마다, 먼저 제공된 부분을 주의 깊게 읽으세요. 큰 그림의 직관은 {ref "Stlc"}[Stlc] 장의 본문을, 세부적인 작동 방식은 코드 안의 주석을 참고하면 됩니다.

## 구문
%%%
tag := "MoreStlc-lab280"
number := false
%%%

```coq (links := 4)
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
```

간결하게 하기 위해 불리언은 생략하고, 대신 0 검사와 조건문을 합친 `if₀` 형태 하나만 제공했다는 점에 유의하세요. 즉 다음과 같이 쓰는 대신

```
       if x = 0 then ... else ...
```

이렇게 씁니다.

```
       if0 x then ... else ...
```

```coq (links := 5)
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
```

## 치환
%%%
tag := "MoreStlc-lab281"
number := false
%%%

```coq (links := 6)
Reserved Notation "'[' x ':=' s ']' t" (in custom stlc_tm at level 5, x global, s custom stlc_tm,
      t custom stlc_tm at next level, right associativity).
```

### 연습문제: 별 3개, 표준 (STLCExtended.subst)
%%%
tag := "MoreStlc-lab282"
number := false
%%%

```coq (links := 7)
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
```

## 축약
%%%
tag := "MoreStlc-lab283"
number := false
%%%

다음으로 우리 언어의 값을 정의합니다.

```coq (links := 8)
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
```

### 연습문제: 별 3개, 표준 (STLCExtended.step)
%%%
tag := "MoreStlc-lab284"
number := false
%%%

```coq (links := 9)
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
```

```coq (links := 10)
Notation multistep := (multi step).
Notation "t₁ '-->*' t₂" := (multistep t₁ t₂) (at level 40).

Hint Constructors step : core.
```

## 타이핑
%%%
tag := "MoreStlc-lab285"
number := false
%%%

```coq (links := 11)
Definition context := partial_map ty.
```

다음으로 타이핑 규칙을 정의합니다. 이 규칙들은 위에서 본 추론 규칙을 거의 그대로 옮겨 적은 것입니다.

### 연습문제: 별 3개, 표준 (STLCExtended.has\_type)
%%%
tag := "MoreStlc-lab286"
number := false
%%%

```coq (links := 12)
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
```

```coq (links := 13)
Hint Constructors has_type : core.
```

## 예제
%%%
tag := "MoreStlc-lab287"
number := false
%%%

### 연습문제: 별 5개, 표준, 선택 (STLCExtended\_examples)
%%%
tag := "MoreStlc-lab288"
number := false
%%%

이 절에서는 위의 예제들(그리고 몇 가지 추가 예제)을 형식화한 버전을 제시합니다.

각 예제마다, 테스트를 통과할 만큼 정의를 충분히 구현했다면 증명의 주석을 풀고 `Admitted`를 `Qed`로 바꾸세요.

앞부분의 예제들은 특정 기능에 집중합니다. 이 예제들을 이용하면, 파일 뒷부분의 증명을 해당 기능에 관련된 경우들로 확장하는 작업으로 넘어가기 전에 그 기능의 정의가 타당한지 확인할 수 있습니다. 뒷부분의 예제들은 모든 기능을 함께 필요로 하므로, 정의를 모두 채운 뒤에 다시 돌아와야 합니다.

```coq (links := 14)
Module Examples.
```

### 준비 작업
%%%
tag := "MoreStlc-lab289"
number := false
%%%

먼저 변수 이름 몇 개를 정의합시다.

```coq (links := 15)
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
```

다음은 타이핑 유도 탐색을 자동화하기 위한 약간의 Rocq 꼼수입니다. 이 부분을 자세히 이해할 필요는 없습니다. 언젠가 `auto`를 직접 확장해야 할 일이 생겼을 때 무엇을 찾아봐야 할지 알 수 있도록 한번 훑어보기만 하세요.

다음 `Hint` 선언들은 `auto`가 `(Gamma` `|--` `(tm_app` `e₁` `e₁)` ∈ `T)` 형태의 목표에 이를 때마다 `eapply` `T_App`를 고려하되, 가운데 타입 T₁은 존재 변수로 남겨 두라고 말합니다. `lcase`에 대해서도 마찬가지입니다. 그러면 그 변수는 `e₁`과 `e₂`의 타입 유도를 탐색하는 도중에 채워집니다. 또한 동등성 목표를 풀 때 "더 열심히 시도하라"는 힌트도 넣었습니다. 이는 (전제 조건으로 등식을 포함하는) `T_Var`의 사용을 자동화하는 데 유용합니다.

```coq (links := 16)
Hint Extern 2 (has_type _ (tm_app _ _) _) ⇒
  eapply T_App; auto : core.
Hint Extern 2 (has_type _ (tm_lcase _ _ _ _ _) _) ⇒
  eapply T_Lcase; auto : core.
Hint Extern 2 (_ = _) ⇒ compute; reflexivity : core.
```

### 수
%%%
tag := "MoreStlc-lab290"
number := false
%%%

```coq (links := 17)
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
```

### 곱
%%%
tag := "MoreStlc-lab291"
number := false
%%%

```coq (links := 18)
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
```

### `let`
%%%
tag := "MoreStlc-lab292"
number := false
%%%

```coq (links := 19)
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
```

### 합
%%%
tag := "MoreStlc-lab293"
number := false
%%%

```coq (links := 20)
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
```

### 리스트
%%%
tag := "MoreStlc-lab294"
number := false
%%%

```coq (links := 21)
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
```

### `fix`
%%%
tag := "MoreStlc-lab295"
number := false
%%%

```coq (links := 22)
Module FixTest1.

Definition fact :=
  <{ fix
      (\f:Nat→Nat,
        \a:Nat,
         if₀ a then $1 else (a × (f (pred a)))) }>.
```

(주의: `fact`의 타입 검사가 통과하더라도 여전히 일부 규칙이 틀렸을 수 있습니다!)

```coq (links := 23)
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
```

## 타이핑의 성질
%%%
tag := "MoreStlc-lab296"
number := false
%%%

이 확장된 체계에 대한 진행(progress)과 보존(preservation)의 증명은 (물론 더 길기는 하지만) 순수 STLC에 대한 증명과 본질적으로 같습니다.

### 진행
%%%
tag := "MoreStlc-lab297"
number := false
%%%

#### 연습문제: 별 3개, 표준 (STLCExtended.progress)
%%%
tag := "MoreStlc-lab298"
number := false
%%%

`progress`의 증명을 완성하세요.

정리: empty |-- t ∈ T라고 가정합시다. 그러면 1. t가 값이거나, 2. 어떤 t'에 대해 t --> t'입니다.

증명: 주어진 타이핑 유도에 대한 귀납법으로 증명합니다.

```coq (links := 24)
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
```

☐

## 약화
%%%
tag := "MoreStlc-lab299"
number := false
%%%

약화에 대한 주장과 (자동화된) 증명은 원래의 STLC에서와 똑같습니다. (eauto의 탐색 깊이만 7로 늘리면 됩니다.)

```coq (links := 25)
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
```

### 치환
%%%
tag := "MoreStlc-lab300"
number := false
%%%

#### 연습문제: 별 2개, 표준 (STLCExtended.substitution\_preserves\_typing)
%%%
tag := "MoreStlc-lab301"
number := false
%%%

`substitution_preserves_typing`의 증명을 완성하세요.

```coq (links := 26)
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
```

☐

### 보존
%%%
tag := "MoreStlc-lab302"
number := false
%%%

#### 연습문제: 별 3개, 표준 (STLCExtended.preservation)
%%%
tag := "MoreStlc-lab303"
number := false
%%%

`preservation`의 증명을 완성하세요.

```coq (links := 27)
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
```

☐

```coq (links := 28)
End STLCExtended.

(* 2026-08-24 09:57 *)
```

import VersoManual
import SFVerso
import PLF.Stlc.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Stlc: 단순 타입 람다 계산법" =>
%%%
tag := "Stlc"
file := "Stlc"
number := false
%%%

단순 타입 람다 계산법(STLC)은 _함수 추상화_라는 핵심 개념을 담고 있는 아주 작은 핵심 계산법입니다. 이 개념은 현실의 프로그래밍 언어라면 거의 어디에나 어떤 형태로든(함수, 프로시저, 메서드 등) 등장합니다.

이 계산법(구문, 작은 걸음 의미론, 타이핑 규칙)과 그 주요 성질(진행과 보존)을 형식화할 때는 앞 장과 정확히 같은 방식을 따릅니다. 새로운 기술적 어려움은 _변수 바인딩_과 _치환_이라는 메커니즘에서 생깁니다. 이것들을 다루려면 품이 좀 듭니다.

STLC는 유명한 _람다 큐브_(_Barendregt 큐브_라고도 합니다)의 왼쪽 아래 앞 모서리에 자리합니다. 람다 큐브는 이 단순한 핵심에 덧붙일 수 있는 세 가지 기능 묶음을 시각화한 것입니다.

```coq (links := 1)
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

큐브에서 아래에서 위로 올라가는 것은 `∀` `X,` `X` `→` `X` 같은 _다형적 타입_을 추가하는 것에 해당합니다. 다형성_만_ 추가하면 유명한 Girard-Reynolds 계산법인 System F가 됩니다.

앞에서 뒤로 가는 것은 `list` 같은 _타입 연산자_를 추가하는 것에 해당합니다.

왼쪽에서 오른쪽으로 가는 것은 `∀` `n,` `array-of-size` `n` 같은 _의존 타입_을 추가하는 것에 해당합니다.

세 가지 기능을 모두 합친 뒤쪽 오른쪽 위 모서리는 _구성 계산법(Calculus of Constructions)_이라고 부릅니다. Coquand와 Huet가 처음 연구한 이 계산법은 Rocq 논리의 토대를 이룹니다.

```coq (links := 2)
Set Warnings "-notation-overridden,-parsing,-deprecated-hint-without-locality".
From Stdlib Require Import Strings.String.
From PLF Require Import Maps.
From PLF Require Import Smallstep.
Set Default Goal Selector "!".
```

# 개요
%%%
tag := "Stlc-lab215"
file := "Overview"
number := false
%%%

STLC는 몇 가지 _기본 타입_(불리언, 수, 문자열 등)의 모음 위에 세워집니다. 기본 타입을 정확히 무엇으로 고르는지는 그다지 중요하지 않으므로(무엇을 고르든 언어의 정의와 그 이론적 성질은 똑같이 성립합니다), 간결함을 위해 지금은 `Bool` 하나만 두기로 합시다. 다음 장에서는 기본 타입을 더 추가하는 방법을 살펴보고, 그 뒤의 장들에서는 순수 STLC에 쌍, 레코드, 서브타이핑, 가변 상태 같은 다른 유용한 구성 요소를 더해 풍부하게 만들 것입니다.

불리언 상수와 조건문에서 출발하여 다음 세 가지를 추가합니다.

* 변수

* 함수 추상화

* 적용

그러면 다음과 같은 추상 구문 생성자 모음을 얻습니다(먼저 비형식적인 BNF 표기법으로 적고, 아래에서 형식화합니다).

```coq (links := 3)
t ::= x                         (variable)
    | \x:T,t                    (abstraction)
    | t₁ t₂                     (application)
    | true                      (constant true)
    | false                     (constant false)
    | if t₁ then t₂ else t₃     (conditional)
```

함수 추상화 `\x:T,t`에 있는 `\` 기호는 보통 그리스 문자 "람다"로 씁니다(계산법의 이름이 여기서 나왔습니다). 변수 `x`를 함수의 _매개변수_라고 하고, 항 `t`를 함수의 _본문_이라고 합니다. 타입 표기 `:T`는 함수를 적용할 수 있는 인자의 타입을 지정합니다.

다른 곳에서 람다 계산법 표기법을 본 적이 있다면, 왜 여기서는 추상화를 흔히 쓰는 "`\x:T.t`" 대신 `\x:T,t`로 쓰는지 궁금할 수도 있습니다. 그 까닭은 Rocq와 상호작용하는 일부 사용자 인터페이스가 마침표를 기준으로 파일을 "문장"으로 나누어 각각 따로 Rocq 최상위 루프에 넘기기 때문입니다.

몇 가지 예:

* `\x:Bool,` `x`

  불리언에 대한 항등 함수.

* `(\x:Bool,` `x)` `true`

  불리언에 대한 항등 함수를 불리언 `true`에 적용한 것.

* `\x:Bool,` `if` `x` `then` `false` `else` `true`

  불리언 "not" 함수.

* `\x:Bool,` `true`

  모든 (불리언) 인자를 `true`로 보내는 상수 함수.

- `\x:Bool,` `\y:Bool,` `x`

  불리언 두 개를 받아 첫 번째를 반환하는 두 인자 함수.

(Rocq에서와 마찬가지로, 람다 계산법의 두 인자 함수는 실제로는 본문 역시 한 인자 함수인 한 인자 함수입니다.)

* `(\x:Bool,` `\y:Bool,` `x)` `false` `true`

  불리언 두 개를 받아 첫 번째를 반환하는 두 인자 함수를 불리언 `false`와 `true`에 적용한 것.

(Rocq에서와 마찬가지로 적용은 왼쪽으로 결합합니다. 즉, 이 식은 `((\x:Bool,` `\y:Bool,` `x)` `false)` `true`로 파싱됩니다.)

* `\f:Bool→Bool,` `f` `(f` `true)`

  (불리언에서 불리언으로 가는) _함수_ `f`를 인자로 받아 `f`를 `true`에 적용하고, 그 결과에 다시 `f`를 적용하는 고차 함수.

* `(\f:Bool→Bool,` `f` `(f` `true))` `(\x:Bool,` `false)`

  같은 고차 함수를 항상 `false`를 내놓는 함수에 적용한 것.

마지막 몇 가지 예에서 보듯이 STLC는 _고차_ 함수의 언어입니다. 즉, 다른 함수를 인자로 받거나 다른 함수를 결과로 반환하는(혹은 둘 다인) 함수를 작성할 수 있습니다.

STLC에는 _이름 있는_ 함수를 정의하는 기본 구문이 없습니다. 즉, 모든 함수는 "익명"입니다. {ref "MoreStlc"}[MoreStlc] 장에서 이름 있는 함수를 쉽게 추가할 수 있음을 보게 될 것입니다. 사실 이름을 붙이고 바인딩하는 근본 메커니즘은 정확히 같습니다.

STLC의 _타입_에는 불리언 상수 `true`와 `false`, 그리고 불리언을 내놓는 더 복잡한 계산들을 분류하는 `Bool`과, 함수를 분류하는 _화살표 타입_이 있습니다.

```coq (links := 4)
T ::= Bool
    | T → T
```

예를 들어:

* `\x:Bool,` `false`는 `Bool→Bool` 타입을 가집니다

* `\x:Bool,` `x`는 `Bool→Bool` 타입을 가집니다

* `(\x:Bool,` `x)` `true`는 `Bool` 타입을 가집니다

* `\x:Bool,` `\y:Bool,` `x`는 `Bool→Bool→Bool` 타입(즉, `Bool` `→` `(Bool→Bool)`)을 가집니다

* `(\x:Bool,` `\y:Bool,` `x)` `false`는 `Bool→Bool` 타입을 가집니다

* `(\x:Bool,` `\y:Bool,` `x)` `false` `true`는 `Bool` 타입을 가집니다

# 구문
%%%
tag := "Stlc-lab216"
file := "Syntax"
number := false
%%%

이제 STLC의 구문을 형식화합니다.

```coq (links := 5)
Module STLC.
```

## 타입
%%%
tag := "Stlc-lab217"
number := false
%%%

```coq (links := 6)
Inductive ty : Type :=
  | Ty_Bool  : ty
  | Ty_Arrow : ty → ty → ty.
```

## 항
%%%
tag := "Stlc-lab218"
number := false
%%%

```coq (links := 7)
Inductive tm : Type :=
  | tm_var   : string → tm
  | tm_app   : tm → tm → tm
  | tm_abs   : string → ty → tm → tm
  | tm_true  : tm
  | tm_false : tm
  | tm_if    : tm → tm → tm → tm.
```

`Imp` 장에서 했던 것처럼, 구체 구문을 갖추려면 표기법 마술이 좀 필요합니다...

```coq (links := 8)
Declare Scope stlc_scope.
Delimit Scope stlc_scope with stlc.
Open Scope stlc_scope.

Declare Custom Entry stlc_ty.
Declare Custom Entry stlc_tm.

Notation "x" := x (in custom stlc_ty at level 0, x global) : stlc_scope.

Notation "<{{ x }}>" := x (x custom stlc_ty).

Notation "( t )" := t (in custom stlc_ty at level 0, t custom stlc_ty) : stlc_scope.
Notation "S -> T" := (Ty_Arrow S T) (in custom stlc_ty at level 99, right associativity) : stlc_scope.

Notation "$( t )" := t (in custom stlc_ty at level 0, t constr) : stlc_scope.

Notation "'Bool'" := Ty_Bool (in custom stlc_ty at level 0) : stlc_scope.
Notation "'if' x 'then' y 'else' z" :=
  (tm_if x y z) (in custom stlc_tm at level 200,
                    x custom stlc_tm,
                    y custom stlc_tm,
                    z custom stlc_tm at level 200,
                    left associativity).
Notation "'true'"  := true (at level 1).
Notation "'true'"  := tm_true (in custom stlc_tm at level 0).
Notation "'false'"  := false (at level 1).
Notation "'false'"  := tm_false (in custom stlc_tm at level 0).
```

타입은 `<{{` `...` `}}>` 괄호 안에 씁니다.

```coq (links := 9)
Check <{{ Bool }}>.
Check <{{ Bool → Bool }}>.
Check <{{ (Bool → Bool) → Bool }}>.

Notation "$( x )" := x (in custom stlc_tm at level 0, x constr, only parsing) : stlc_scope.
Notation "x" := x (in custom stlc_tm at level 0, x constr at level 0) : stlc_scope.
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
```

이 표기법 정의들 덕분에 (Imp 명령을 썼던 것과 비슷하게) STLC 항은 `<{` `..` `}>` 괄호 안에, STLC 타입은 `<{{` `..` `}}>` 괄호 안에 쓸 수 있습니다.

전과 마찬가지로 `$(..)`를 써서 임의의 Rocq 표기법으로 "탈출"할 수 있습니다.

그리고 항은 `<{` `..` `}>` 괄호 안에 씁니다.

예를 들면...

```coq (links := 10)
Notation idB :=
  <{ \x:Bool, x }>.

Notation idBB :=
  <{ \x:Bool→Bool, x }>.

Notation idBBBB :=
  <{ \x: (Bool→Bool)→(Bool→Bool), x}>.

Notation k := <{ \x:Bool, \y:Bool, x }>.

Notation notB := <{ \x:Bool, if x then false else true }>.
```

추상화 `\x:T,t`(형식적으로는 `tm_abs` `x` `T` `t`)에는 항상 매개변수의 타입 `T`가 표기되어 있다는 점에 유의하세요. 이는 타입 추론으로 빠진 표기를 채워 넣는 Rocq(그리고 ML, Haskell 등 다른 함수형 언어)와 대조적입니다. 여기서는 타입 추론을 전혀 고려하지 않습니다.

(`auto`가 일하기 쉽도록 이것들을 `Definition`이 아니라 `Notation`으로 작성합니다.)

# 연산 의미론
%%%
tag := "Stlc-lab219"
file := "Operational-Semantics"
number := false
%%%

STLC 항의 작은 걸음 의미론을 정의하기 위해, 늘 그렇듯 값의 집합을 정의하는 것부터 시작합니다. 다음으로 적용 식의 축약 규칙에 쓰이는 중요한 개념인 _자유 변수_와 _치환_을 정의합니다. 마지막으로 작은 걸음 관계 자체를 제시합니다.

## 값
%%%
tag := "Stlc-lab220"
number := false
%%%

STLC의 값을 정의하려면 고려할 경우가 몇 가지 있습니다.

첫째, 언어의 불리언 부분에서는 상황이 분명합니다. `true`와 `false`만이 값입니다. `if` 식은 결코 값이 아닙니다.

둘째, 적용은 값이 아닙니다. 적용은 함수가 어떤 인자에 대해 호출되는 것을 나타내므로, 분명히 아직 할 일이 남아 있습니다.

셋째, 추상화에 대해서는 선택지가 있습니다.

* `t`가 값일 때에만 `\x:T,` `t`가 값이라고 할 수 있습니다. 즉, 함수 본문이 (어떤 인자에 적용될지 모르는 상태에서 가능한 만큼) 축약된 경우에만 값이라고 하는 것입니다.

* 아니면 `t`가 값이든 아니든 `\x:T,` `t`는 항상 값이라고 할 수도 있습니다. 다시 말해, 축약이 추상화에서 멈춘다고 할 수 있습니다.

Gallina에서 우리가 식을 평가하는 평소 방식은 첫 번째 선택을 따릅니다. 예를 들어

```coq (links := 11)
Compute (fun x:bool ⇒ 3 + 4)
```

의 결과는 다음과 같습니다.

```coq (links := 12)
fun x:bool ⇒ 7
```

하지만 이 점에서 Gallina는 꽤 특이한 편입니다. 대부분의 함수형 프로그래밍 언어는 두 번째 선택을 따릅니다. 즉, 함수 본문의 축약은 함수가 실제로 인자에 적용될 때에야 시작됩니다.

여기서도 두 번째 선택을 따릅니다.

```coq (links := 13)
Inductive value : tm → Prop :=
  | v_abs : ∀ x T₂ t₁,
      value <{\x:T₂, t₁}>
  | v_true :
      value <{true}>
  | v_false :
      value <{false}>.

Hint Constructors value : core.
```

마지막으로, 무엇이 _완전한_ 프로그램을 이루는지 생각해 보아야 합니다.

직관적으로 "완전한 프로그램"은 정의되지 않은 변수를 참조해서는 안 됩니다. STLC 항의 _자유_ 변수를 정의하는 방법은 곧 살펴볼 것입니다. 그러면 완전한 프로그램이란 _닫힌_ 프로그램, 즉 자유 변수를 하나도 포함하지 않는 프로그램입니다.

(반대로, 자유 변수를 포함할 수도 있는 항은 흔히 _열린 항_이라고 부릅니다.)

추상화 안쪽에서는 축약하지 않기로 했으므로, 변수가 값인지 아닌지는 걱정할 필요가 없습니다. 프로그램은 언제나 "바깥에서 안쪽으로" 축약할 것이고, 이는 `step` 관계가 항상 닫힌 항만 다루게 된다는 뜻이기 때문입니다.

## 치환
%%%
tag := "Stlc-lab221"
number := false
%%%

이제 STLC의 핵심에 이르렀습니다. 바로 어떤 항 안의 변수를 다른 항으로 치환하는 연산입니다. 이 연산은 아래에서 함수 적용의 연산 의미론을 정의하는 데 쓰이는데, 이때 함수 본문 안의 함수 매개변수를 인자 항으로 치환해야 합니다. 예를 들어 함수 본문 안의 매개변수 `x`를 `false`로 치환하여

```coq (links := 14)
(\x:Bool, if x then true else x) false
```

를

```coq (links := 15)
if false then true else false
```

로 축약합니다.

일반적으로, 어떤 항 `t` 안에 나타나는 어떤 변수 `x`를 주어진 항 `s`로 치환할 수 있어야 합니다. 비형식적으로는 이것을 `[x:=s]t` 로 적고 "`t` 안의 `x`를 `s`로 치환한다"라고 읽습니다.

몇 가지 예를 들어 보겠습니다.

* `[x:=true]` `(if` `x` `then` `true` `else` `false)`의 결과는 `if` `true` `then` `true` `else` `false`입니다

* `[x:=true]` `x`의 결과는 `true`입니다

* `[x:=true]` `(if` `x` `then` `x` `else` `y)`의 결과는 `if` `true` `then` `true` `else` `y`입니다

* `[x:=true]` `y`의 결과는 `y`입니다

* `[x:=true]` `false`의 결과는 `false`입니다(공허한 치환)

* `[x:=true]` `(\y:Bool,` `if` `y` `then` `x` `else` `false)`의 결과는 `\y:Bool,` `if` `y` `then` `true` `else` `false`입니다

* `[x:=true]` `(\y:Bool,` `x)`의 결과는 `\y:Bool,` `true`입니다

* `[x:=true]` `(\y:Bool,` `y)`의 결과는 `\y:Bool,` `y`입니다

* `[x:=true]` `(\x:Bool,` `x)`의 결과는 `\x:Bool,` `x`입니다

마지막 예가 핵심입니다. `\x:Bool,` `x` 안의 `x`를 `true`로 치환해도 `\x:Bool,` `true`가 _되지 않습니다_! 그 까닭은 `\x:Bool,` `x`의 본문에 있는 `x`가 추상화에 의해 _속박_되어 있기 때문입니다. 이 `x`는 새로운 지역 이름으로, 우연히 어떤 전역 이름 `x`와 철자가 같을 뿐입니다.

비형식적인 정의는 다음과 같습니다...

```coq (links := 16)
[x:=s]x               = s
[x:=s]y               = y                     if x ≠ y
[x:=s](\x:T, t)       = \x:T, t
[x:=s](\y:T, t)       = \y:T, [x:=s]t         if x ≠ y
[x:=s](t₁ t₂)         = ([x:=s]t₁) ([x:=s]t₂)
[x:=s]true            = true
[x:=s]false           = false
[x:=s](if t₁ then t₂ else t₃) =
                if [x:=s]t₁ then [x:=s]t₂ else [x:=s]t₃
```

... 그리고 형식적인 정의는 이렇습니다.

```coq (links := 17)
Reserved Notation "'[' x ':=' s ']' t" (in custom stlc_tm at level 5, x global, s custom stlc_tm,
      t custom stlc_tm at next level, right associativity).

Fixpoint subst (x : string) (s : tm) (t : tm) : tm :=
  match t with
  | tm_var y ⇒
      if String.eqb x y then s else t
  | <{\y:T, t₁}> ⇒
      if String.eqb x y then t else <{\y:T, [x:=s] t₁}>
  | <{t₁ t₂}> ⇒
      <{[x:=s] t₁ [x:=s] t₂}>
  | <{true}> ⇒
      <{true}>
  | <{false}> ⇒
      <{false}>
  | <{if t₁ then t₂ else t₃}> ⇒
      <{if [x:=s] t₁ then [x:=s] t₂ else [x:=s] t₃}>
  end

where "'[' x ':=' s ']' t" := (subst x s t) (in custom stlc_tm).
```

_기술적인 참고 사항_: 다른 항 안의 변수 자리에 들어갈 항 `s` 자체가 자유 변수를 포함할 수 있는 경우까지 고려하면, 치환을 정의하기가 더 까다로워집니다.

_열린_ 항을 치환하면 일이 어떻게 까다로워지는지 예를 들어 보겠습니다. 위의 단순한 치환 정의를 써서, 열린 항

```coq (links := 18)
s = \x:Bool, r
```

(여기서 `r`은 어떤 전역 자원에 대한 _자유_ 참조입니다)을 항

```coq (links := 19)
t = \r:Bool, z
```

(여기서 `r`은 속박 변수입니다) 안의 자유 변수 `z` 자리에 치환하면

```coq (links := 20)
\r:Bool, \x:Bool, r
```

을 얻게 됩니다. 여기서 `s` 안에 있던 `r`에 대한 자유 참조가 `t` 맨 앞의 바인더에 "포획"되어 버렸습니다.

이것이 왜 나쁠까요? 속박 변수의 이름은 중요하지 않다는 원칙을 어기기 때문입니다. 예를 들어 `t` 안의 속박 변수 이름을 바꿔서

```coq (links := 21)
t' = \w:Bool, z
```

라고 하면, `[z:=s]t'`의 결과는

```coq (links := 22)
\w:Bool, \x:Bool, r
```

이 되는데, 이는 원래의 t에 치환한 결과와 다르게 동작합니다.

```coq (links := 23)
[z:=s]t = \r:Bool, \x:Bool, r
```

즉, `t` 안의 속박 변수 이름을 바꾸면 우리의 단순한 치환에서 `t`가 동작하는 방식이 달라집니다. 따라서 그런 설정에서는 치환이 더 복잡해지지만, 다행히 우리가 다루는 STLC 변형에는 그런 문제가 없습니다.

이 문제에 대한 더 자세한 논의는 예를 들어 {anchorRef "Bib-Aydemir-2008"}[\[Aydemir 2008\]]을 참고하세요.

다행히 여기서는 _닫힌_ 항(즉, `\x:Bool,` `x`처럼 언급하는 모든 변수에 대한 바인더를 포함하는 항)에 대해서만 `step` 관계를 정의하는 데 관심이 있으므로 이런 추가적인 복잡함을 피해 갈 수 있습니다. 하지만 더 풍부한 언어를 형식화할 때는 이 문제를 다루어야 합니다.

### 연습문제: 별 3개, 표준 (substi\_correct)
%%%
tag := "Stlc-lab222"
number := false
%%%

위에서 제시한 정의는 Rocq의 `Fixpoint` 기능을 써서 치환을 _함수_로 정의합니다. 그 대신 치환을 귀납적 _관계_ `substi`로 정의하고 싶다고 해 봅시다. `Inductive` 머리 부분과 생성자 하나를 제시하여 정의를 시작해 두었습니다. 여러분이 할 일은 나머지 생성자를 채워 넣고, 여러분이 정의한 관계가 위에서 제시한 함수와 일치함을 증명하는 것입니다.

```coq (links := 24)
Inductive substi (s : tm) (x : string) : tm → tm → Prop :=
  | s_var1 :
      substi s x (tm_var x) s
  (* 여기를 채우세요 *)
.

Hint Constructors substi : core.

Theorem substi_correct : ∀ s x t t',
  <{ [x:=s]t }> = t' ↔ substi s x t t'.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 축약
%%%
tag := "Stlc-lab223"
number := false
%%%

이제 STLC의 작은 걸음 축약 관계는 앞에서 보았던 것들과 같은 패턴을 따릅니다. 직관적으로 설명하면, 함수 적용을 축약하려면 먼저 왼쪽(함수)을 추상화가 될 때까지 축약하고, 그다음 오른쪽(인자)도 값이 될 때까지 축약한 뒤, 마지막으로 추상화 본문 안의 속박 변수를 인자로 치환합니다. 비형식적으로

```coq (links := 25)
(\x:T,t₁₂) v₂ --> [x:=v₂] t₁₂
```

라고 적는 이 마지막 규칙을 전통적으로 _베타 축약_이라고 부릅니다.

```
       value v
----------------------  (ST_AppAbs)
(\x:T,t) v --> [x:=v]t
```

```
   t₁ --> t₁'
----------------  (ST_App1)
t₁ t₂ --> t₁' t₂
```

```
    value v₁
   t₂ --> t₂'
----------------  (ST_App2)
v₁ t₂ --> v₁ t₂'
```

... 여기에 조건문에 대한 일반적인 규칙이 더해집니다.

```
--------------------------------  (ST_IfTrue)
(if true then t₁ else t₂) --> t₁
```

```
---------------------------------  (ST_IfFalse)
(if false then t₁ else t₂) --> t₂
```

```
                     t₁ --> t₁'
----------------------------------------------------  (ST_If)
(if t₁ then t₂ else t₃) --> (if t₁' then t₂ else t₃)
```

이것은 _값에 의한 호출(call by value)_ 축약입니다. 적용 `(t₁` `t₂)`를 축약하려면

* 먼저 `t₁`을 값, 즉 함수 `\x:T,t`로 축약하고

* 그다음 인자 `t₂`를 값 `v`로 축약하고

* 그다음 본문 `t` 안의 속박 변수 `x`를 `v`로 치환하여 적용 자체를 축약합니다.

형식적으로는 다음과 같습니다.

```coq (links := 26)
Reserved Notation "t '-->' t'" (at level 40).

Inductive step : tm → tm → Prop :=
  | ST_AppAbs : ∀ x T t v,
         value v →
         <{(\x:T, t) v}> --> <{ [x:=v]t }>
  | ST_App1 : ∀ t₁ t₁' t₂,
         t₁ --> t₁' →
         <{t₁ t₂}> --> <{t₁' t₂}>
  | ST_App2 : ∀ v₁ t₂ t₂',
         value v₁ →
         t₂ --> t₂' →
         <{v₁ t₂}> --> <{v₁  t₂'}>
  | ST_IfTrue : ∀ t₁ t₂,
      <{if true then t₁ else t₂}> --> t₁
  | ST_IfFalse : ∀ t₁ t₂,
      <{if false then t₁ else t₂}> --> t₂
  | ST_If : ∀ t₁ t₁' t₂ t₃,
      t₁ --> t₁' →
      <{if t₁ then t₂ else t₃}> --> <{if t₁' then t₂ else t₃}>

where "t '-->' t'" := (step t t').

Hint Constructors step : core.

Notation multistep := (multi step).
Notation "t₁ '-->*' t₂" := (multistep t₁ t₂) (at level 40).
```

## 예제
%%%
tag := "Stlc-lab224"
number := false
%%%

예:

```coq (links := 27)
(\x:Bool→Bool, x) (\x:Bool, x) -->* \x:Bool, x
```

즉,

```coq (links := 28)
idBB idB -->* idB
```

```coq (links := 29)
Lemma step_example1 :
  <{idBB idB}> -->* idB.
Proof.
  eapply multi_step.
  - apply ST_AppAbs.
    apply v_abs.
  - simpl.
    apply multi_refl. Qed.
```

예:

```coq (links := 30)
(\x:Bool→Bool, x) ((\x:Bool→Bool, x) (\x:Bool, x))
      -->* \x:Bool, x
```

즉,

```coq (links := 31)
(idBB (idBB idB)) -->* idB.
```

```coq (links := 32)
Lemma step_example2 :
  <{idBB (idBB idB)}> -->* idB.
Proof.
  eapply multi_step.
  - apply ST_App2.
    + auto.
    + apply ST_AppAbs. auto.
  - eapply multi_step.
    + apply ST_AppAbs. simpl. auto.
    + simpl. apply multi_refl. Qed.
```

예:

```coq (links := 33)
(\x:Bool→Bool, x)
   (\x:Bool, if x then false else true)
   true
      -->* false
```

즉,

```coq (links := 34)
(idBB notB) true -->* false.
```

```coq (links := 35)
Lemma step_example3 :
  <{idBB notB true}> -->* <{false}>.
Proof.
  eapply multi_step.
  - apply ST_App1. apply ST_AppAbs. auto.
  - simpl. eapply multi_step.
    + apply ST_AppAbs. auto.
    + simpl. eapply multi_step.
      × apply ST_IfTrue.
      × apply multi_refl. Qed.
```

예:

```coq (links := 36)
(\x:Bool → Bool, x)
   ((\x:Bool, if x then false else true) true)
      -->* false
```

즉,

```coq (links := 37)
idBB (notB true) -->* false.
```

(이 항은 사실 타입 검사를 통과하지 못한다는 점에 유의하세요. 그래도 이 항이 어떻게 축약되는지는 물어볼 수 있습니다.)

```coq (links := 38)
Lemma step_example4 :
  <{idBB (notB true)}> -->* <{false}>.
Proof.
  eapply multi_step.
  - apply ST_App2; auto.
  - eapply multi_step.
    + apply ST_App2; auto.
      apply ST_IfTrue.
    + eapply multi_step.
      × apply ST_AppAbs. auto.
      × simpl. apply multi_refl. Qed.
```

{ref "Smallstep"}[Smallstep] 장에서 정의한 `normalize` 택틱을 쓰면 이 증명들을 단순하게 만들 수 있습니다.

```coq (links := 39)
Lemma step_example1' :
  <{idBB idB}> -->* idB.
Proof. normalize. Qed.

Lemma step_example2' :
  <{idBB (idBB idB)}> -->* idB.
Proof. normalize. Qed.

Lemma step_example3' :
  <{idBB notB true}> -->* <{false}>.
Proof. normalize. Qed.

Lemma step_example4' :
  <{idBB (notB true)}> -->* <{false}>.
Proof. normalize. Qed.
```

### 연습문제: 별 2개, 표준 (step\_example5)
%%%
tag := "Stlc-lab225"
number := false
%%%

이 문제는 `normalize`를 쓰는 방법과 쓰지 않는 방법 두 가지로 모두 풀어 보세요.

```coq (links := 40)
Lemma step_example5 :
       <{idBBBB idBB idB}>
  -->* idB.
Proof.
  (* 여기를 채우세요 *) Admitted.

Lemma step_example5_with_normalize :
       <{idBBBB idBB idB}>
  -->* idB.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

# 타이핑
%%%
tag := "Stlc-lab226"
file := "Typing"
number := false
%%%

다음으로 STLC의 타이핑 관계를 살펴봅니다. 타이핑 관계의 목적은 축약이 막히지 않도록 하는 것입니다.

예를 들어 다음 두 STLC 항은 모두 막힌 항입니다. `if` `\x:Bool,x` `then` `true` `else` `false`(함수를 불리언처럼 써서 분기함)와 `true` `false`(불리언을 함수처럼 적용함)입니다.

## 문맥
%%%
tag := "Stlc-lab227"
number := false
%%%

우리의 주된 관심은 닫힌 항 `t`를 그 타입 `T`와 관련짓는 이항 관계 `|--` `t` ∈ `T`이지만, 정의가 제대로 돌아가게 하려면 조금 일반화해야 합니다.

`\x:T₁₁,t₁₂`가 `T₁₁→T₁₂` 타입을 가지는지 검사하는 경우를 생각해 봅시다. 직관적으로는 `t₁₂`가 `T₁₂` 타입을 가지는지 검사해야 합니다. 그런데 바인더 `\x`를 떼어 냈으므로 `t₁₂` 안에 `x`가 자유롭게 나타날 수 있습니다(즉, `t₁₂`가 _열린_ 항일 수 있습니다). `t₁₂`가 `T₁₂` 타입을 가지는지 검사하는 동안에는, 이렇게 자유롭게 나타나는 `x`를 처리하기 위해 `x`가 `T₁₁` 타입을 가진다는 사실을 기억해 두어야 합니다. 마찬가지로 `t₁₂` 자체에 추상화가 들어 있을 수 있고, 그 본문의 타입을 검사하려면 또 다른 자유 변수들의 선언된 타입을 조회해야 할 수도 있습니다.

이 모든 것을 추적하기 위해 관계에 세 번째 요소인 _타이핑 문맥_ `Gamma`를 추가합니다. 타이핑 문맥은 항 안에 자유롭게 나타날 수 있는 변수들의 타입을 기록합니다. 즉, Gamma는 변수에서 타입으로 가는 부분 맵입니다.

새로운 _타이핑 판단_은 `Gamma` `|--` `t` ∈ `T`로 적고, 비형식적으로 "`t` 안의 자유 변수들의 타입이 `Gamma`에 지정된 대로일 때, 항 `t`는 `T` 타입을 가진다"라고 읽습니다.

또한 [Maps](../lf/Maps/) 장의 표기법을 따라, "부분 맵 `Gamma`가 `x`를 `T`에 대응시키도록 갱신한다"를 `x` `⊢>` `T` `;` `Gamma`로 적겠습니다.

이렇게 다듬었으니 이제 타이핑 관계의 비형식적 명세와 형식적 명세를 제시할 준비가 되었습니다.

```coq (links := 41)
Definition context := partial_map ty.
```

## 타이핑 관계
%%%
tag := "Stlc-lab228"
number := false
%%%

```
  Gamma x = T₁
----------------  (T_Var)
Gamma |-- x ∈ T₁
```

```
x ⊢> T₂ ; Gamma |-- t₁ ∈ T₁
---------------------------  (T_Abs)
Gamma |-- \x:T₂,t₁ ∈ T₂->T₁
```

```
Gamma |-- t₁ ∈ T₂->T₁
  Gamma |-- t₂ ∈ T₂
---------------------  (T_App)
Gamma |-- t₁ t₂ ∈ T₁
```

```
---------------------  (T_True)
Gamma |-- true ∈ Bool
```

```
----------------------  (T_False)
Gamma |-- false ∈ Bool
```

```
Gamma |-- t₁ ∈ Bool    Gamma |-- t₂ ∈ T    Gamma |-- t₃ ∈ T
-----------------------------------------------------------  (T_If)
            Gamma |-- if t₁ then t₂ else t₃ ∈ T
```

삼항 관계 `Gamma` `|--` `t` ∈ `T`는 "Gamma에 있는 가정들 아래에서 항 `t`는 `T` 타입을 가진다"라고 읽을 수 있습니다.

형식적인 전개에서는 다음 표기법 규약으로 도입하는 대로, 이 판단을 `<{` `..` `}>` 괄호 안에 적습니다.

```coq (links := 42)
Notation "x '⊢>' v ';' m " := (update m x v)
  (in custom stlc_tm at level 0, x constr at level 0, v  custom stlc_ty, right associativity) : stlc_scope.

Notation "x '⊢>' v " := (update empty x v)
  (in custom stlc_tm at level 0, x constr at level 0, v custom stlc_ty) : stlc_scope.

Notation "'empty'" := empty (in custom stlc_tm) : stlc_scope.

Reserved Notation "<{ Gamma '|--' t '∈' T }>"
            (at level 0, Gamma custom stlc_tm at level 200, t custom stlc_tm, T custom stlc_ty).

Inductive has_type : context → tm → ty → Prop :=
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
  | T_True : ∀ Gamma,
      <{ Gamma |-- true \in Bool }>
  | T_False : ∀ Gamma,
      <{ Gamma |-- false \in Bool }>
  | T_If : ∀ t₁ t₂ t₃ T₁ Gamma,
       <{ Gamma |-- t₁ \in Bool }> →
       <{ Gamma |-- t₂ \in T₁ }> →
       <{ Gamma |-- t₃ \in T₁ }> →
       <{ Gamma |-- if t₁ then t₂ else t₃ \in T₁ }>

where "<{ Gamma '|--' t '∈' T }>" := (has_type Gamma t T) : stlc_scope.

Hint Constructors has_type : core.
```

## 예제
%%%
tag := "Stlc-lab229"
number := false
%%%

```coq (links := 43)
Example typing_example_1 :
  <{ empty |-- \x:Bool, x \in Bool → Bool }>.
Proof. eauto. Qed.
```

`has_type` 생성자들을 힌트 데이터베이스에 추가해 두었으므로 `eauto`가 이 문제를 곧바로 풀 수 있다는 점에 유의하세요.

덧붙이자면, 이 경우에는 항에 적용 노드가 없으므로 `auto`로도 됩니다.

```coq (links := 44)
Example typing_example_1' :
  <{ empty |-- \x:Bool, x \in Bool → Bool }>.
Proof. auto. Qed.
```

더 많은 예제:

```coq (links := 45)
empty |-- \x:Bool, \y:Bool→Bool, y (y x)
      \in Bool → (Bool→Bool) → Bool.
```

```coq (links := 46)
Example typing_example_2 :
  <{ empty |--
    \x:Bool,
       \y:Bool→Bool,
          (y (y x)) \in
    Bool → (Bool → Bool) → Bool }>.
Proof. eauto 20. Qed.
```

### 연습문제: 별 2개, 표준, 선택 (typing\_example\_2\_full)
%%%
tag := "Stlc-lab230"
number := false
%%%

`auto`, `eauto`, `eapply`(또는 `...`)를 쓰지 않고 같은 결과를 증명하세요.

```coq (links := 47)
Example typing_example_2_full :
 <{ empty |--
    \x:Bool,
       \y:Bool→Bool,
          (y (y x)) \in
    Bool → (Bool → Bool) → Bool }>.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준 (typing\_example\_3)
%%%
tag := "Stlc-lab231"
number := false
%%%

다음 타이핑 유도가 성립함을 형식적으로 증명하세요.

```coq (links := 48)
∃ T,
   empty |-- \x:Bool→Bool, \y:Bool→Bool, \z:Bool,
               y (x z)
         \in T.
```

```coq (links := 49)
Example typing_example_3 :
  ∃ T,
   <{ empty |--
      \x:Bool→Bool,
         \y:Bool→Bool,
            \z:Bool,
               (y (x z)) \in
      T }>.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

어떤 항은 타입을 가질 수 _없다_는 것도 보일 수 있습니다. 예를 들어 항 `\x:Bool,` `\y:Bool,` `x` `y`에 타입을 부여하는 타이핑 유도가 없음을 확인할 수 있습니다. 즉,

```coq (links := 50)
¬ ∃ T,
    empty |-- \x:Bool, \y:Bool, x y \in T.
```

```coq (links := 51)
Example typing_nonexample_1 :
  ¬ ∃ T,
    <{  empty |--
        \x:Bool,
            \y:Bool,
               (x y) \in
        T }>.
Proof.
  intros Hc. destruct Hc as [T Hc].
  (* clear 택틱은 여기서 다시 쓰지 않을 문맥 조각들을
     치워 정리하는 데 유용합니다. *)
  inversion Hc; subst; clear Hc.
  inversion H₄; subst; clear H₄.
  inversion H₅; subst; clear H₅ H₄.
  inversion H₂; subst; clear H₂.
  discriminate H₁.
Qed.
```

### 연습문제: 별 3개, 표준, 선택 (typing\_nonexample\_3)
%%%
tag := "Stlc-lab232"
number := false
%%%

타입을 가질 수 없는 또 다른 예:

```coq (links := 52)
¬ (∃ S T,
      empty |-- \x:S, x x \in T).
```

```coq (links := 53)
Example typing_nonexample_3 :
  ¬ (∃ S T,
      <{ empty |--
          \x:S, x x \in T }>).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 54)
End STLC.

(* 2026-08-24 09:57 *)
```

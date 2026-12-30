// Stlc: 단순 타입 람다 계산법: 이 판의 몫. 본문은 /common/plf/stlc.typ에 있고, 이 파일은 이 판의 레이블(ids),
// 이 판만의 블록(parts)을 줍니다 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/plf/stlc.typ": stlc
#show: chapter
#let linked = link-table(read("stlc.links.tsv"))

#let ids = (
  "Stlc": <plf-Stlc>,
  "개요": <plf-Stlc-lab215>,
  "구문": <plf-Stlc-lab216>,
  "타입": <plf-Stlc-lab217>,
  "항": <plf-Stlc-lab218>,
  "연산 의미론": <plf-Stlc-lab219>,
  "값": <plf-Stlc-lab220>,
  "치환": <plf-Stlc-lab221>,
  "축약": <plf-Stlc-lab223>,
  "예제": <plf-Stlc-lab224>,
  "타이핑": <plf-Stlc-lab226>,
  "문맥": <plf-Stlc-lab227>,
  "타이핑 관계": <plf-Stlc-lab228>,
  "예제 2": <plf-Stlc-lab229>,
  "MoreStlc": <plf-MoreStlc>,
)

#let parts = (
  // Stlc
  "Stlc 1": [
이 계산법(구문, 작은 걸음 의미론, 타이핑 규칙)과 그 주요 성질(진행과 보존)을 형식화할 때는 앞 장과 정확히 같은 방식을 따릅니다. 새로운 기술적 어려움은 _변수 바인딩_과 _치환_이라는 메커니즘에서 생깁니다. 이것들을 다루려면 품이 좀 듭니다.

STLC는 유명한 _람다 큐브_(_Barendregt 큐브_라고도 합니다)의 왼쪽 아래 앞 모서리에 자리합니다. 람다 큐브는 이 단순한 핵심에 덧붙일 수 있는 세 가지 기능 묶음을 시각화한 것입니다.

#linked(1)[```coq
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
```]

큐브에서 아래에서 위로 올라가는 것은 `∀` `X,` `X` `→` `X` 같은 _다형적 타입_을 추가하는 것에 해당합니다. 다형성_만_ 추가하면 유명한 Girard-Reynolds 계산법인 System F가 됩니다.
],
  "Stlc 2": [
세 가지 기능을 모두 합친 뒤쪽 오른쪽 위 모서리는 _구성 계산법(Calculus of Constructions)_이라고 부릅니다. Coquand와 Huet가 처음 연구한 이 계산법은 Rocq 논리의 토대를 이룹니다.

#linked(2)[```coq
Set Warnings "-notation-overridden,-parsing,-deprecated-hint-without-locality".
From Stdlib Require Import Strings.String.
From PLF Require Import Maps.
From PLF Require Import Smallstep.
Set Default Goal Selector "!".
```]
],
  // 개요
  "개요 1": [
그러면 다음과 같은 추상 구문 생성자 모음을 얻습니다(먼저 비형식적인 BNF 표기법으로 적고, 아래에서 형식화합니다).

#linked(3)[```coq
t ::= x                         (variable)
    | \x:T,t                    (abstraction)
    | t₁ t₂                     (application)
    | true                      (constant true)
    | false                     (constant false)
    | if t₁ then t₂ else t₃     (conditional)
```]

함수 추상화 `\x:T,t`에 있는 `\` 기호는 보통 그리스 문자 "람다"로 씁니다(계산법의 이름이 여기서 나왔습니다). 변수 `x`를 함수의 _매개변수_라고 하고, 항 `t`를 함수의 _본문_이라고 합니다. 타입 표기 `:T`는 함수를 적용할 수 있는 인자의 타입을 지정합니다.

다른 곳에서 람다 계산법 표기법을 본 적이 있다면, 왜 여기서는 추상화를 흔히 쓰는 "`\x:T.t`" 대신 `\x:T,t`로 쓰는지 궁금할 수도 있습니다. 그 까닭은 Rocq와 상호작용하는 일부 사용자 인터페이스가 마침표를 기준으로 파일을 "문장"으로 나누어 각각 따로 Rocq 최상위 루프에 넘기기 때문입니다.

몇 가지 예:

- `\x:Bool,` `x`

  불리언에 대한 항등 함수.

- `(\x:Bool,` `x)` `true`

  불리언에 대한 항등 함수를 불리언 `true`에 적용한 것.

- `\x:Bool,` `if` `x` `then` `false` `else` `true`

  불리언 "not" 함수.

- `\x:Bool,` `true`

  모든 (불리언) 인자를 `true`로 보내는 상수 함수.

- `\x:Bool,` `\y:Bool,` `x`

  불리언 두 개를 받아 첫 번째를 반환하는 두 인자 함수.

(Rocq에서와 마찬가지로, 람다 계산법의 두 인자 함수는 실제로는 본문 역시 한 인자 함수인 한 인자 함수입니다.)

- `(\x:Bool,` `\y:Bool,` `x)` `false` `true`

  불리언 두 개를 받아 첫 번째를 반환하는 두 인자 함수를 불리언 `false`와 `true`에 적용한 것.

(Rocq에서와 마찬가지로 적용은 왼쪽으로 결합합니다. 즉, 이 식은 `((\x:Bool,` `\y:Bool,` `x)` `false)` `true`로 파싱됩니다.)

- `\f:Bool→Bool,` `f` `(f` `true)`

  (불리언에서 불리언으로 가는) _함수_ `f`를 인자로 받아 `f`를 `true`에 적용하고, 그 결과에 다시 `f`를 적용하는 고차 함수.

- `(\f:Bool→Bool,` `f` `(f` `true))` `(\x:Bool,` `false)`

  같은 고차 함수를 항상 `false`를 내놓는 함수에 적용한 것.

마지막 몇 가지 예에서 보듯이 STLC는 _고차_ 함수의 언어입니다. 즉, 다른 함수를 인자로 받거나 다른 함수를 결과로 반환하는(혹은 둘 다인) 함수를 작성할 수 있습니다.
],
  "개요 2": [
STLC의 _타입_에는 불리언 상수 `true`와 `false`, 그리고 불리언을 내놓는 더 복잡한 계산들을 분류하는 `Bool`과, 함수를 분류하는 _화살표 타입_이 있습니다.

#linked(4)[```coq
T ::= Bool
    | T → T
```]

예를 들어:
],
  "개요 3": [
- `\x:Bool,` `\y:Bool,` `x`는 `Bool→Bool→Bool` 타입(즉, `Bool` `→` `(Bool→Bool)`)을 가집니다
- `(\x:Bool,` `\y:Bool,` `x)` `false`는 `Bool→Bool` 타입을 가집니다
],
  "개요 4": none,
  // 구문
  "구문 1": linked(5)[```coq
Module STLC.
```],
  // 타입
  "ty": linked(6)[```coq
Inductive ty : Type :=
  | Ty_Bool  : ty
  | Ty_Arrow : ty → ty → ty.
```],
  // 항
  "tm": [
#linked(7)[```coq
Inductive tm : Type :=
  | tm_var   : string → tm
  | tm_app   : tm → tm → tm
  | tm_abs   : string → ty → tm → tm
  | tm_true  : tm
  | tm_false : tm
  | tm_if    : tm → tm → tm → tm.
```]

`Imp` 장에서 했던 것처럼, 구체 구문을 갖추려면 표기법 마술이 좀 필요합니다\...

#linked(8)[```coq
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
```]

타입은 `<{{` `...` `}}>` 괄호 안에 씁니다.

#linked(9)[```coq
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
```]

이 표기법 정의들 덕분에 (Imp 명령을 썼던 것과 비슷하게) STLC 항은 `<{` `..` `}>` 괄호 안에, STLC 타입은 `<{{` `..` `}}>` 괄호 안에 쓸 수 있습니다.

전과 마찬가지로 `$(..)`를 써서 임의의 Rocq 표기법으로 "탈출"할 수 있습니다.

그리고 항은 `<{` `..` `}>` 괄호 안에 씁니다.

예를 들면\...

#linked(10)[```coq
Notation idB :=
  <{ \x:Bool, x }>.

Notation idBB :=
  <{ \x:Bool→Bool, x }>.

Notation idBBBB :=
  <{ \x: (Bool→Bool)→(Bool→Bool), x}>.

Notation k := <{ \x:Bool, \y:Bool, x }>.

Notation notB := <{ \x:Bool, if x then false else true }>.
```]

추상화 `\x:T,t`(형식적으로는 `tm_abs` `x` `T` `t`)에는 항상 매개변수의 타입 `T`가 표기되어 있다는 점에 유의하세요. 이는 타입 추론으로 빠진 표기를 채워 넣는 Rocq(그리고 ML, Haskell 등 다른 함수형 언어)와 대조적입니다. 여기서는 타입 추론을 전혀 고려하지 않습니다.

(`auto`가 일하기 쉽도록 이것들을 `Definition`이 아니라 `Notation`으로 작성합니다.)
],
  // 연산 의미론
  "연산 의미론 1": [
STLC 항의 작은 걸음 의미론을 정의하기 위해, 늘 그렇듯 값의 집합을 정의하는 것부터 시작합니다. 다음으로 적용 식의 축약 규칙에 쓰이는 중요한 개념인 _자유 변수_와 _치환_을 정의합니다. 마지막으로 작은 걸음 관계 자체를 제시합니다.
],
  // 값
  "값 1": [
- `t`가 값일 때에만 `\x:T,` `t`가 값이라고 할 수 있습니다. 즉, 함수 본문이 (어떤 인자에 적용될지 모르는 상태에서 가능한 만큼) 축약된 경우에만 값이라고 하는 것입니다.
],
  "value": [
Gallina에서 우리가 식을 평가하는 평소 방식은 첫 번째 선택을 따릅니다. 예를 들어

#linked(11)[```coq
Compute (fun x:bool ⇒ 3 + 4)
```]

의 결과는 다음과 같습니다.

#linked(12)[```coq
fun x:bool ⇒ 7
```]

하지만 이 점에서 Gallina는 꽤 특이한 편입니다. 대부분의 함수형 프로그래밍 언어는 두 번째 선택을 따릅니다. 즉, 함수 본문의 축약은 함수가 실제로 인자에 적용될 때에야 시작됩니다.

여기서도 두 번째 선택을 따릅니다.

#linked(13)[```coq
Inductive value : tm → Prop :=
  | v_abs : ∀ x T₂ t₁,
      value <{\x:T₂, t₁}>
  | v_true :
      value <{true}>
  | v_false :
      value <{false}>.

Hint Constructors value : core.
```]
],
  "값 2": [
직관적으로 "완전한 프로그램"은 정의되지 않은 변수를 참조해서는 안 됩니다. STLC 항의 _자유_ 변수를 정의하는 방법은 곧 살펴볼 것입니다. 그러면 완전한 프로그램이란 _닫힌_ 프로그램, 즉 자유 변수를 하나도 포함하지 않는 프로그램입니다.

(반대로, 자유 변수를 포함할 수도 있는 항은 흔히 _열린 항_이라고 부릅니다.)
],
  // 치환
  "치환 1": [
이제 STLC의 핵심에 이르렀습니다. 바로 어떤 항 안의 변수를 다른 항으로 치환하는 연산입니다. 이 연산은 아래에서 함수 적용의 연산 의미론을 정의하는 데 쓰이는데, 이때 함수 본문 안의 함수 매개변수를 인자 항으로 치환해야 합니다. 예를 들어 함수 본문 안의 매개변수 `x`를 `false`로 치환하여

#linked(14)[```coq
(\x:Bool, if x then true else x) false
```]

를

#linked(15)[```coq
if false then true else false
```]

로 축약합니다.

일반적으로, 어떤 항 `t` 안에 나타나는 어떤 변수 `x`를 주어진 항 `s`로 치환할 수 있어야 합니다. 비형식적으로는 이것을 `[x:=s]t` 로 적고 "`t` 안의 `x`를 `s`로 치환한다"라고 읽습니다.
],
  "subst": [
마지막 예가 핵심입니다. `\x:Bool,` `x` 안의 `x`를 `true`로 치환해도 `\x:Bool,` `true`가 _되지 않습니다_! 그 까닭은 `\x:Bool,` `x`의 본문에 있는 `x`가 추상화에 의해 _속박_되어 있기 때문입니다. 이 `x`는 새로운 지역 이름으로, 우연히 어떤 전역 이름 `x`와 철자가 같을 뿐입니다.

비형식적인 정의는 다음과 같습니다\...

#linked(16)[```coq
[x:=s]x               = s
[x:=s]y               = y                     if x ≠ y
[x:=s](\x:T, t)       = \x:T, t
[x:=s](\y:T, t)       = \y:T, [x:=s]t         if x ≠ y
[x:=s](t₁ t₂)         = ([x:=s]t₁) ([x:=s]t₂)
[x:=s]true            = true
[x:=s]false           = false
[x:=s](if t₁ then t₂ else t₃) =
                if [x:=s]t₁ then [x:=s]t₂ else [x:=s]t₃
```]

\... 그리고 형식적인 정의는 이렇습니다.

#linked(17)[```coq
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
```]

_기술적인 참고 사항_: 다른 항 안의 변수 자리에 들어갈 항 `s` 자체가 자유 변수를 포함할 수 있는 경우까지 고려하면, 치환을 정의하기가 더 까다로워집니다.

_열린_ 항을 치환하면 일이 어떻게 까다로워지는지 예를 들어 보겠습니다. 위의 단순한 치환 정의를 써서, 열린 항

#linked(18)[```coq
s = \x:Bool, r
```]

(여기서 `r`은 어떤 전역 자원에 대한 _자유_ 참조입니다)을 항

#linked(19)[```coq
t = \r:Bool, z
```]

(여기서 `r`은 속박 변수입니다) 안의 자유 변수 `z` 자리에 치환하면

#linked(20)[```coq
\r:Bool, \x:Bool, r
```]

을 얻게 됩니다. 여기서 `s` 안에 있던 `r`에 대한 자유 참조가 `t` 맨 앞의 바인더에 "포획"되어 버렸습니다.

이것이 왜 나쁠까요? 속박 변수의 이름은 중요하지 않다는 원칙을 어기기 때문입니다. 예를 들어 `t` 안의 속박 변수 이름을 바꿔서

#linked(21)[```coq
t' = \w:Bool, z
```]

라고 하면, `[z:=s]t'`의 결과는

#linked(22)[```coq
\w:Bool, \x:Bool, r
```]

이 되는데, 이는 원래의 t에 치환한 결과와 다르게 동작합니다.

#linked(23)[```coq
[z:=s]t = \r:Bool, \x:Bool, r
```]
],
  "substi": [
이 문제에 대한 더 자세한 논의는 예를 들어 #link(<plf-Bib-Aydemir-2008>)[\[Aydemir 2008\]]을 참고하세요.

다행히 여기서는 _닫힌_ 항(즉, `\x:Bool,` `x`처럼 언급하는 모든 변수에 대한 바인더를 포함하는 항)에 대해서만 `step` 관계를 정의하는 데 관심이 있으므로 이런 추가적인 복잡함을 피해 갈 수 있습니다. 하지만 더 풍부한 언어를 형식화할 때는 이 문제를 다루어야 합니다.

==== 연습문제: 별 3개, 표준 (substi\_correct) <plf-Stlc-lab222>

위에서 제시한 정의는 Rocq의 `Fixpoint` 기능을 써서 치환을 _함수_로 정의합니다. 그 대신 치환을 귀납적 _관계_ `substi`로 정의하고 싶다고 해 봅시다. `Inductive` 머리 부분과 생성자 하나를 제시하여 정의를 시작해 두었습니다. 여러분이 할 일은 나머지 생성자를 채워 넣고, 여러분이 정의한 관계가 위에서 제시한 함수와 일치함을 증명하는 것입니다.

#linked(24)[```coq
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
```]
],
  // 축약
  "축약 1": [
#linked(25)[```coq
(\x:T,t₁₂) v₂ --> [x:=v₂] t₁₂
```]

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
],
  "축약 2": [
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
],
  "step": linked(26)[```coq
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
```],
  // 예제
  "step_example1": [
#linked(27)[```coq
(\x:Bool→Bool, x) (\x:Bool, x) -->* \x:Bool, x
```]

즉,

#linked(28)[```coq
idBB idB -->* idB
```]

#linked(29)[```coq
Lemma step_example1 :
  <{idBB idB}> -->* idB.
Proof.
  eapply multi_step.
  - apply ST_AppAbs.
    apply v_abs.
  - simpl.
    apply multi_refl. Qed.
```]

예:

#linked(30)[```coq
(\x:Bool→Bool, x) ((\x:Bool→Bool, x) (\x:Bool, x))
      -->* \x:Bool, x
```]

즉,

#linked(31)[```coq
(idBB (idBB idB)) -->* idB.
```]

#linked(32)[```coq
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
```]

예:

#linked(33)[```coq
(\x:Bool→Bool, x)
   (\x:Bool, if x then false else true)
   true
      -->* false
```]

즉,

#linked(34)[```coq
(idBB notB) true -->* false.
```]

#linked(35)[```coq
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
```]

예:

#linked(36)[```coq
(\x:Bool → Bool, x)
   ((\x:Bool, if x then false else true) true)
      -->* false
```]

즉,

#linked(37)[```coq
idBB (notB true) -->* false.
```]
],
  "step_example4": [
#linked(38)[```coq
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
```]

#link(<plf-Smallstep>)[Smallstep] 장에서 정의한 `normalize` 택틱을 쓰면 이 증명들을 단순하게 만들 수 있습니다.

#linked(39)[```coq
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
```]

==== 연습문제: 별 2개, 표준 (step\_example5) <plf-Stlc-lab225>
],
  "연습문제 step_example5": body => body,
  "stepExample5": none,
  "step_example5": linked(40)[```coq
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
```],
  // 타이핑
  "타이핑 1": [
예를 들어 다음 두 STLC 항은 모두 막힌 항입니다. `if` `\x:Bool,x` `then` `true` `else` `false`(함수를 불리언처럼 써서 분기함)와 `true` `false`(불리언을 함수처럼 적용함)입니다.
],
  // 문맥
  "문맥 1": [
이 모든 것을 추적하기 위해 관계에 세 번째 요소인 _타이핑 문맥_ `Gamma`를 추가합니다. 타이핑 문맥은 항 안에 자유롭게 나타날 수 있는 변수들의 타입을 기록합니다. 즉, Gamma는 변수에서 타입으로 가는 부분 맵입니다.

새로운 _타이핑 판단_은 `Gamma` `|--` `t` ∈ `T`로 적고, 비형식적으로 "`t` 안의 자유 변수들의 타입이 `Gamma`에 지정된 대로일 때, 항 `t`는 `T` 타입을 가진다"라고 읽습니다.

또한 #xlink(<lf-Maps>)[Maps] 장의 표기법을 따라, "부분 맵 `Gamma`가 `x`를 `T`에 대응시키도록 갱신한다"를 `x` `⊢>` `T` `;` `Gamma`로 적겠습니다.
],
  "context": linked(41)[```coq
Definition context := partial_map ty.
```],
  // 타이핑 관계
  "has_type": [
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

#linked(42)[```coq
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
```]
],
  // 예제 2
  "typing_example_1": [
#linked(43)[```coq
Example typing_example_1 :
  <{ empty |-- \x:Bool, x \in Bool → Bool }>.
Proof. eauto. Qed.
```]

`has_type` 생성자들을 힌트 데이터베이스에 추가해 두었으므로 `eauto`가 이 문제를 곧바로 풀 수 있다는 점에 유의하세요.

덧붙이자면, 이 경우에는 항에 적용 노드가 없으므로 `auto`로도 됩니다.

#linked(44)[```coq
Example typing_example_1' :
  <{ empty |-- \x:Bool, x \in Bool → Bool }>.
Proof. auto. Qed.
```]

더 많은 예제:

#linked(45)[```coq
empty |-- \x:Bool, \y:Bool→Bool, y (y x)
      \in Bool → (Bool→Bool) → Bool.
```]

#linked(46)[```coq
Example typing_example_2 :
  <{ empty |--
    \x:Bool,
       \y:Bool→Bool,
          (y (y x)) \in
    Bool → (Bool → Bool) → Bool }>.
Proof. eauto 20. Qed.
```]

==== 연습문제: 별 2개, 표준, 선택 (typing\_example\_2\_full) <plf-Stlc-lab230>

`auto`, `eauto`, `eapply`(또는 `...`)를 쓰지 않고 같은 결과를 증명하세요.

#linked(47)[```coq
Example typing_example_2_full :
 <{ empty |--
    \x:Bool,
       \y:Bool→Bool,
          (y (y x)) \in
    Bool → (Bool → Bool) → Bool }>.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 2개, 표준 (typing\_example\_3) <plf-Stlc-lab231>

다음 타이핑 유도가 성립함을 형식적으로 증명하세요.

#linked(48)[```coq
∃ T,
   empty |-- \x:Bool→Bool, \y:Bool→Bool, \z:Bool,
               y (x z)
         \in T.
```]

#linked(49)[```coq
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
```]

어떤 항은 타입을 가질 수 _없다_는 것도 보일 수 있습니다. 예를 들어 항 `\x:Bool,` `\y:Bool,` `x` `y`에 타입을 부여하는 타이핑 유도가 없음을 확인할 수 있습니다. 즉,

#linked(50)[```coq
¬ ∃ T,
    empty |-- \x:Bool, \y:Bool, x y \in T.
```]

#linked(51)[```coq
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
```]

==== 연습문제: 별 3개, 표준, 선택 (typing\_nonexample\_3) <plf-Stlc-lab232>

타입을 가질 수 없는 또 다른 예:

#linked(52)[```coq
¬ (∃ S T,
      empty |-- \x:S, x x \in T).
```]

#linked(53)[```coq
Example typing_nonexample_3 :
  ¬ (∃ S T,
      <{ empty |--
          \x:S, x x \in T }>).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

#linked(54)[```coq
End STLC.

(* 2026-08-24 09:57 *)
```]
],
)

#stlc(..side(ids, parts))

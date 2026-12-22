import VersoManual
import SFVerso
import PLF.References.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "References: 가변 참조의 타이핑" =>
%%%
tag := "References"
file := "References"
number := false
%%%

지금까지 우리는 다양한 _순수_ 언어 기능을 살펴보았습니다. 함수 추상화, 숫자와 불리언 같은 기본 타입, 레코드와 배리언트 같은 구조화된 타입 등이 그것입니다. 이런 기능은 대부분의 프로그래밍 언어에서 뼈대를 이룹니다. Haskell 같은 순수 함수형 언어와 ML 같은 "대체로 함수형인" 언어는 물론이고, C 같은 명령형 언어와 Java, C`#`, Scala 같은 객체 지향 언어도 마찬가지입니다.

실용적인 언어는 대부분 지금까지 사용해 온 단순한 의미론적 틀로는 기술할 수 없는 여러 _비순수_ 기능도 갖추고 있습니다. 특히 이런 언어에서 계산은 결과를 내놓는 것 외에도 가변 변수(참조 셀, 배열, 가변 레코드 필드 등)에 대입하거나, 파일·화면·네트워크 연결로 입출력을 하거나, 예외·점프·계속(continuation)을 통해 비지역적으로 제어를 옮기거나, 프로세스 간 동기화와 통신에 관여하는 등의 일을 할 수 있습니다. 프로그래밍 언어 문헌에서는 계산의 이런 "부수 효과"를 통틀어 _계산 효과(computational effect)_라고 부릅니다.

이 장에서는 계산 효과의 한 종류인 가변 참조를 지금까지 공부한 계산법에 어떻게 추가할 수 있는지 살펴봅니다. 핵심이 되는 확장은 _저장소_(또는 _힙_)와 저장소 위치에 이름을 붙이는 _포인터_를 명시적으로 다루는 것입니다. 이 확장은 정의하기가 꽤 간단하며, 가장 흥미로운 부분은 타입 보존 정리의 진술을 다듬어야 한다는 점입니다.

```coq (links := 1)
Set Warnings "-notation-overridden,-parsing,-deprecated-hint-without-locality".
Set Warnings "-deprecated-syntactic-definition".
From Stdlib Require Import Strings.String.
From Stdlib Require Import Init.Nat.
From Stdlib Require Import Arith.
From Stdlib Require Import PeanoNat.
From Stdlib Require Import Lia.
From PLF Require Import Maps.
From PLF Require Import Smallstep.
From Stdlib Require Import List. Import Datatypes.
Check length.

Import Nat.
```

# 정의
%%%
tag := "References-lab416"
file := "Definitions"
number := false
%%%

거의 모든 프로그래밍 언어는 앞서 할당된 저장 공간의 내용을 바꾸는 대입 연산을 어떤 형태로든 제공합니다. (Rocq의 내부 언어인 Gallina는 보기 드문 예외입니다!)

어떤 언어에서는, 특히 ML과 그 친척 언어들에서는, 이름을 바인딩하는 메커니즘과 대입하는 메커니즘이 분리되어 있습니다. _값_이 숫자 `5`인 변수 `x`를 가질 수도 있고, 현재 내용이 `5`인 가변 셀에 대한 _참조_(또는 _포인터_)를 값으로 갖는 변수 `y`를 가질 수도 있습니다. 이 둘은 서로 다른 것이며, 그 차이는 프로그래머에게도 보입니다. `x`는 다른 숫자에 더할 수 있지만 거기에 대입할 수는 없습니다. `y`를 사용하면 그것이 가리키는 셀에 새 값을 대입할 수 있지만(`y:=84`라고 쓰면 됩니다), `y`를 `+` 같은 연산의 인자로 직접 쓸 수는 없습니다. 대신 `!y`라고 써서 명시적으로 _역참조_하여 현재 내용을 얻어야 합니다.

그 밖의 대부분의 언어에서는, 특히 Java를 포함한 C 계열의 모든 언어에서는, _모든_ 변수 이름이 가변 셀을 가리키며, 변수를 역참조하여 현재 내용을 얻는 연산은 암묵적으로 일어납니다.

형식적으로 연구하려면 이 메커니즘들을 분리해 두는 편이 유용합니다. 이 장의 전개는 ML의 모델을 충실히 따릅니다. 여기서 배운 교훈을 C 같은 언어에 적용하는 것은 간단한 일입니다. 몇 가지 구분을 없애고, 역참조 같은 일부 연산을 명시적이 아닌 암묵적인 것으로 바꾸기만 하면 됩니다.

# 구문
%%%
tag := "References-lab417"
file := "Syntax"
number := false
%%%

이 장에서는 자연수를 갖춘 단순 타입 람다 계산법에 가변 참조를 추가하는 방법을 공부합니다.

```coq (links := 2)
Module STLCRef.
```

참조에 대한 기본 연산은 _할당_, _역참조_, _대입_입니다.

* 참조를 할당하려면 `ref` 연산자를 쓰고, 새 셀의 초기값을 제공합니다.

  예를 들어 `ref` `5`는 값 `5`를 담은 새 셀을 만들고, 그 셀에 대한 참조로 축약됩니다.

* 이 셀의 현재 값을 읽으려면 역참조 연산자(`!`)를 씁니다.

  예를 들어 `!(ref` `5)`는 `5`로 축약됩니다.

* 셀에 저장된 값을 바꾸려면 대입 연산자를 씁니다.

  `r`이 참조라면 `r` `:=` `7`은 `r`이 참조하는 셀에 값 `7`을 저장합니다.

## 타입
%%%
tag := "References-lab418"
number := false
%%%

자연수 위의 단순 타입 람다 계산법에서 시작합니다. 기본 자연수 타입과 화살표 타입 외에, 참조를 다루기 위해 타입 두 개를 더 추가합니다. 먼저 대입 연산의 결과 타입으로 쓸 _유닛 타입_이 필요합니다. 그다음 _참조 타입_을 추가합니다.

`T`가 타입이면 `Ref` `T`는 타입 `T`의 값을 담는 셀에 대한 참조의 타입입니다.

```coq (links := 3)
T ::= Nat
    | Unit
    | T → T
    | Ref T
```

```coq (links := 4)
Inductive ty : Type :=
  | Ty_Nat   : ty
  | Ty_Unit  : ty
  | Ty_Arrow : ty → ty → ty
  | Ty_Ref   : ty → ty.
```

## 항
%%%
tag := "References-lab419"
number := false
%%%

일반적인 변수, 추상화, 적용, 자연수 관련 항, 그리고 `unit` 외에, 가변 참조를 다루려면 네 가지 종류의 항이 더 필요합니다.

```
      t ::= ...              항
          | ref t              할당
          | !t                 역참조
          | t := t             대입
          | l                  위치
```

```coq (links := 5)
Inductive tm  : Type :=
  (* 숫자를 갖춘 STLC: *)
  | tm_var    : string → tm
  | tm_app    : tm → tm → tm
  | tm_abs    : string → ty → tm → tm
  | tm_const  : nat → tm
  | tm_succ    : tm → tm
  | tm_pred    : tm → tm
  | tm_mult    : tm → tm → tm
  | tm_if₀  : tm → tm → tm → tm
  (* 새로운 항: *)
  | tm_unit   : tm
  | tm_ref    : tm → tm
  | tm_deref  : tm → tm
  | tm_assign : tm → tm → tm
  | tm_loc    : nat → tm.

Declare Custom Entry stlc_ty.
Declare Custom Entry stlc_tm.
Declare Scope stlc_scope.
Notation "x" := x (in custom stlc_ty at level 0, x global) : stlc_scope.

Notation "<{{ x }}>" := x (x custom stlc_ty).

Notation "( t )" := t (in custom stlc_ty at level 0, t custom stlc_ty) : stlc_scope.
Notation "S -> T" :=
  (Ty_Arrow S T) (in custom stlc_ty at level 99, right associativity) : stlc_scope.

Notation "$( t )" := t (in custom stlc_ty at level 0, t constr) : stlc_scope.

Notation "$( x )" := x (in custom stlc_tm at level 0, x constr, only parsing) : stlc_scope.
Notation "x" := x (in custom stlc_tm at level 0, x constr at level 0) : stlc_scope.
Notation "<{ e }>" := e (e custom stlc_tm at level 200) : stlc_scope.
Notation "( x )" := x (in custom stlc_tm at level 0, x custom stlc_tm) : stlc_scope.

Notation "x y" :=
  (tm_app x y) (in custom stlc_tm at level 10, left associativity)
  : stlc_scope.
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

Notation "'Unit'" :=
  (Ty_Unit) (in custom stlc_ty at level 0) : stlc_scope.
Notation "'unit'" := tm_unit (in custom stlc_tm at level 0) : stlc_scope.

Notation "'Ref' t" :=
  (Ty_Ref t) (in custom stlc_ty at level 4).
Notation "'loc' x" := (tm_loc x) (in custom stlc_tm at level 2) : stlc_scope.
Notation "'ref' x" := (tm_ref x) (in custom stlc_tm at level 2) : stlc_scope.
Notation "'!' x " := (tm_deref x) (in custom stlc_tm at level 2) : stlc_scope.
Notation " e₁ ':=' e₂ " := (tm_assign e₁ e₂) (in custom stlc_tm at level 21) : stlc_scope.

Open Scope stlc_scope.
```

직관적으로 설명하면 다음과 같습니다.

* `ref` `t`(형식적으로는 `ref` `t`)는 값 `t`를 담은 새 참조 셀을 할당하고, 새로 할당된 셀의 위치로 축약됩니다.

* `!t`(형식적으로는 `deref` `t`)는 `t`가 참조하는 셀의 내용으로 축약됩니다.

* `t₁` `:=` `t₂`(형식적으로는 `assign` `t₁` `t₂`)는 `t₁`이 참조하는 셀에 `t₂`를 대입합니다.

* `l`(형식적으로는 `loc` `l`)은 위치 `l`에 있는 셀에 대한 참조입니다. 위치에 대해서는 나중에 논의합니다.

비형식적인 예제에서는 {ref "MoreStlc"}[MoreStlc] 장에서 만든 STLC 확장들도 자유롭게 사용하겠습니다. 하지만 증명을 작게 유지하기 위해 여기서 그것들을 다시 형식화하지는 않겠습니다. (그렇게 하기는 쉬울 것입니다. 그 기능들과 참조 사이에는 그다지 흥미로운 상호작용이 없기 때문입니다.)

## 타이핑 (미리 보기)
%%%
tag := "References-lab420"
number := false
%%%

비형식적으로 보면, 할당·역참조·대입에 대한 타이핑 규칙은 대략 다음과 같습니다.

```
    Gamma |-- t₁ ∈ T₁
-------------------------  (T_Ref)
Gamma |-- ref t₁ ∈ Ref T₁
```

```
Gamma |-- t₁ ∈ Ref T₁
---------------------  (T_Deref)
 Gamma |-- !t₁ ∈ T₁
```

```
  Gamma |-- t₁ ∈ Ref T₂
    Gamma |-- t₂ ∈ T₂
-------------------------  (T_Assign)
Gamma |-- t₁ := t₂ : Unit
```

위치에 대한 규칙에는 장치가 조금 더 필요하며, 이 때문에 다른 규칙들도 몇 가지 바꾸게 됩니다. 이 문제는 나중에 다시 다루겠습니다.

## 값과 치환
%%%
tag := "References-lab421"
number := false
%%%

추상화, 숫자, 유닛 값 외에 새로운 종류의 값이 하나 있습니다. 바로 위치입니다.

위치는 구체적인 포인터 값입니다. 메모리 주소 같은 것이라고 생각하면 됩니다. 프로그래머가 위치를 직접 써서는 안 되며, 위치는 참조를 사용하는 프로그램의 중간 상태를 추적하는 데 쓰입니다. 특히 `ref` 식의 결과가 위치입니다.

```coq (links := 6)
Inductive value : tm → Prop :=
  | v_abs : ∀ x T₂ t₁,
      value <{\x:T₂, t₁}>
  | v_nat : ∀ n : nat ,
      value <{ n }>
  | v_unit :
      value <{ unit }>
  | v_loc : ∀ l,
      value <{ loc l }>.

Hint Constructors value : core.
```

새 항 구문을 다루도록 치환을 확장하는 일은 간단합니다. 포인터에 치환을 해도 포인터는 바뀌지 않습니다.

```coq (links := 7)
Reserved Notation "'[' x ':=' s ']' t"
     (in custom stlc_tm at level 5, x global, s custom stlc_tm,
      t custom stlc_tm at next level, right associativity).

Fixpoint subst (x : string) (s : tm) (t : tm) : tm :=
  match t with
  (* 순수 STLC *)
  | tm_var y ⇒
      if String.eqb x y then s else t
  | <{\y:T, t₁}> ⇒
      if String.eqb x y then t else <{\y:T, [x:=s] t₁}>
  | <{t₁ t₂}> ⇒
      <{([x:=s] t₁) ([x:=s] t₂)}>
  (* 숫자 *)
  | tm_const _ ⇒
      t
  | <{succ t₁}> ⇒
      <{succ [x := s] t₁}>
  | <{pred t₁}> ⇒
      <{pred [x := s] t₁}>
  | <{t₁ × t₂}> ⇒
      <{ ([x := s] t₁) × ([x := s] t₂)}>
  | <{if₀ t₁ then t₂ else t₃}> ⇒
      <{if₀ [x := s] t₁ then [x := s] t₂ else [x := s] t₃}>
  (* 유닛 *)
  | <{ unit }> ⇒
    t
  (* 참조 *)
  | <{ ref t₁ }> ⇒
      <{ ref ([x:=s] t₁) }>
  | <{ !t₁ }> ⇒
      <{ !([x:=s] t₁) }>
  | <{ t₁ := t₂ }> ⇒
    <{ ([x:=s] t₁) := ([x:=s] t₂) }>
  | <{ loc _ }> ⇒
      t
  end

where "'[' x ':=' s ']' t" := (subst x s t) (in custom stlc_tm) : stlc_scope.
```

# 실용적인 측면
%%%
tag := "References-lab422"
file := "Pragmatics"
number := false
%%%

## 부수 효과와 순차 실행
%%%
tag := "References-lab423"
number := false
%%%

대입 식의 결과를 자명한 값 `unit`으로 정했기 때문에 _순차 실행_을 위한 편리한 약식 표기를 쓸 수 있습니다. 예를 들어

```
       r:=succ(!r); !r
```

라고 쓰면 다음 식의 약식 표기가 됩니다.

```
       (\x:Unit, !r) (r:=succ(!r)).
```

이렇게 하면 두 식을 차례로 축약하고 두 번째 식의 값을 반환하는 효과가 납니다. 첫 번째 식의 타입을 `Unit`으로 제한하면, 첫 번째 값이 정말로 자명하다고 보장될 때만 그 값을 버릴 수 있으므로 타입 검사기가 어리석은 실수를 일부 잡아낼 수 있습니다.

두 번째 식도 대입이라면 순차 전체의 타입이 `Unit`이 되므로, 이를 다른 `;`의 왼쪽에 놓아도 타당하다는 점에 유의하세요. 이렇게 하면 더 긴 대입의 순차를 만들 수 있습니다.

```
       r:=succ(!r); r:=succ(!r); r:=succ(!r); r:=succ(!r); !r
```

형식적으로는 순차 실행을 추상화와 적용으로 펼쳐지는 _유도 형식(derived form)_으로 도입하며, 이를 `tseq` 함수로 정의합니다.

```coq (links := 8)
Definition x : string := "x".
Definition y : string := "y".
Definition z : string := "z".
Hint Unfold x : core.
Hint Unfold y : core.
Hint Unfold z : core.

Definition tseq t₁ t₂ :=
  <{ (\ x : Unit, t₂)  t₁ }>.

Notation "t₁ ; t₂" := (tseq t₁ t₂) (in custom stlc_tm at level 3) : stlc_scope.
```

## 참조와 별칭
%%%
tag := "References-lab424"
number := false
%%%

어떤 변수 `r`에 바인딩된 _참조_와, 이 참조가 가리키는 저장소 안의 _셀_의 차이를 염두에 두는 것이 중요합니다.

`r`의 사본을 만들면, 예를 들어 그 값을 다른 변수 `s`에 바인딩하면, 복사되는 것은 참조뿐이고 셀의 내용 자체는 복사되지 않습니다.

예를 들어 다음 식을 축약하고 나면

```
      let r = ref 5 in
      let s = r in
      s := 82;
      (!r)+1
```

`r`이 참조하는 셀에는 값 `82`가 들어 있고, 식 전체의 결과는 `83`이 됩니다. 이때 참조 `r`과 `s`를 같은 셀에 대한 _별칭(alias)_이라고 합니다.

별칭이 생길 수 있다는 사실 때문에 참조를 쓰는 프로그램은 추론하기가 꽤 까다로워질 수 있습니다. 예를 들어 다음 식은

```
      r := 5; r := !s
```

`r`에 `5`를 대입한 다음 곧바로 그것을 `s`의 현재 값으로 덮어씁니다. 이는 다음과 같은 대입 한 번과 정확히 같은 효과를 냅니다.

```
      r := !s
```

단, 이 일을 `r`과 `s`가 같은 셀의 별칭인 문맥에서 하게 되는 경우는 _예외_입니다!

```
      let r = ref 0 in
      let s = r in
      r := 5; r := !s
```

## 공유 상태
%%%
tag := "References-lab425"
number := false
%%%

물론 별칭은 참조를 유용하게 만드는 큰 이유이기도 합니다. 특히 별칭을 이용하면 프로그램의 서로 다른 부분 사이에 "암묵적인 통신 채널", 즉 공유 상태를 마련할 수 있습니다. 예를 들어 참조 셀 하나와 그 내용을 조작하는 함수 두 개를 다음과 같이 정의한다고 해 봅시다.

```
      let c = ref 0 in
      let incc = \_:Unit, (c := succ (!c); !c) in
      let decc = \_:Unit, (c := pred (!c); !c) in
      ...
```

`incc`와 `decc`의 정의에 있는 추상화들은 인자 타입이 `Unit`이므로, 그 인자가 함수 본문에 아무런 유용한 정보도 제공하지 않는다는 점에 유의하세요(속박 변수의 이름으로 와일드카드 `_`를 쓴 것도 이 점을 상기시키기 위해서입니다). 이 추상화들의 목적은 오히려 함수 본문의 실행을 "늦추는" 데 있습니다. 함수 추상화는 값이므로, 두 `let`은 실제로 `c`를 증가시키거나 감소시키는 것이 아니라 이 함수들을 이름 `incc`와 `decc`에 바인딩하기만 하고 실행을 마칩니다. 나중에 이 함수 중 하나를 호출할 때마다 그 본문이 한 번 실행되어 `c`에 적절한 변경을 가합니다. 이런 함수를 흔히 _썽크(thunk)_라고 부릅니다.

이 선언들이 있는 문맥에서 `incc`를 호출하면 `c`가 바뀌고, 그 변화는 `decc`를 호출하여 관측할 수 있습니다. 예를 들어 `...`를 `(incc` `unit;` `incc` `unit;` `decc` `unit)`으로 바꾸면 프로그램 전체의 결과는 `1`이 됩니다.

## 객체
%%%
tag := "References-lab426"
number := false
%%%

한 걸음 더 나아가, `c`, `incc`, `decc`를 만들고 `incc`와 `decc`를 레코드 하나로 묶어 그 레코드를 반환하는 _함수_를 작성할 수도 있습니다.

```
      newcounter =
          \_:Unit,
             let c = ref 0 in
             let incc = \_:Unit, (c := succ (!c); !c) in
             let decc = \_:Unit, (c := pred (!c); !c) in
             {i=incc, d=decc}
```

이제 `newcounter`를 호출할 때마다, 같은 저장 셀 `c`에 대한 접근을 공유하는 함수들의 새 레코드를 얻습니다. `newcounter`를 호출한 쪽에서는 이 저장 셀에 직접 접근할 수 없지만, 두 함수를 호출하여 간접적으로 영향을 줄 수는 있습니다. 다시 말해 우리는 단순한 형태의 _객체_를 만든 것입니다.

```
      let c1 = newcounter unit in
      let c2 = newcounter unit in
      // 이제 서로 다른 저장 셀 두 개를 할당했습니다!
      let r1 = c1.i unit in
      let r2 = c2.i unit in
      r2  // 2가 아니라 1이 나옵니다!
```

### 연습문제: 별 1개, 표준, 선택 (store\_draw)
%%%
tag := "References-lab427"
number := false
%%%

처음 두 `let`이 끝나고 세 번째 `let`이 막 시작하려는 실행 시점에서 저장소의 내용을 (종이에) 그려 보세요.

```coq
(* 여기를 채우세요 *)
☐
```

## 복합 타입에 대한 참조
%%%
tag := "References-lab428"
number := false
%%%

참조 셀에 숫자만 담을 필요는 없습니다. 위에서 정의한 기본 연산을 쓰면 함수를 포함해 어떤 타입의 값에 대한 참조든 만들 수 있습니다. 예를 들어 함수에 대한 참조를 사용하여 숫자 배열을 (비효율적으로) 다음과 같이 구현할 수 있습니다.

타입 `Ref` `(Nat→Nat)`을 `NatArray`라고 적겠습니다.

{ref "MoreStlc"}[MoreStlc] 장의 `equal` 함수를 떠올려 봅시다.

```
      equal =
        fix
          (\eq:Nat->Nat->Bool,
             \m:Nat, \n:Nat,
               if m=0 then iszero n
               else if n=0 then false
               else eq (pred m) (pred n))
```

새 배열을 만들려면 참조 셀을 하나 할당하고, 어떤 인덱스가 주어지든 항상 `0`을 반환하는 함수로 그 셀을 채웁니다.

```
      newarray = \_:Unit, ref (\n:Nat,0)
```

배열의 원소를 조회하려면 원하는 인덱스에 그 함수를 적용합니다.

```
      lookup = \a:NatArray, \n:Nat, (!a) n
```

이 인코딩에서 흥미로운 부분은 `update` 함수입니다. 이 함수는 배열과 인덱스, 그리고 그 인덱스에 저장할 새 값을 받습니다. 그리고 새 함수를 만들어 (참조에 저장함으로써) 일을 합니다. 이 새 함수는 바로 그 인덱스의 값을 요청받으면 `update`에 주어진 새 값을 반환하고, 다른 모든 인덱스에 대해서는 앞서 참조에 저장되어 있던 함수에 조회를 넘깁니다.

```
      update = \a:NatArray, \m:Nat, \v:Nat,
                   let oldf = !a in
                   a := (\n:Nat, if equal m n then v else oldf n);
```

다른 참조를 담은 값에 대한 참조도 아주 유용할 수 있습니다. 이를 이용하면 가변 리스트나 트리 같은 자료 구조를 정의할 수 있습니다.

### 연습문제: 별 2개, 표준, 특히 유용 (compact\_update)
%%%
tag := "References-lab429"
number := false
%%%

`update`를 다음과 같이 더 간결하게 정의한다면

```
      update = \a:NatArray, \m:Nat, \v:Nat,
                  a := (\n:Nat, if equal m n then v else (!a) n)
```

똑같이 동작할까요?

```coq (links := 9)
(* 여기를 채우세요 *)

(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_compact_update : option (nat×string) := None.
☐
```

## 널 참조
%%%
tag := "References-lab430"
number := false
%%%

우리의 참조와 C 스타일의 가변 변수 사이에는 마지막으로 중요한 차이가 하나 더 있습니다. C 같은 언어에서는 힙을 가리키는 포인터를 담은 변수가 때때로 `NULL` 값을 가질 수 있습니다. 이런 "널 포인터"를 역참조하는 것은 오류이며, 그 결과 깔끔한 예외가 발생하거나(Java와 C`#`) 임의적이고 어쩌면 안전하지 않은 동작이 일어납니다(C와 C++ 같은 친척 언어). 널 포인터는 C 같은 언어에서 상당한 골칫거리입니다. 어떤 포인터든 널일 수 있다는 사실은 곧 프로그램 안의 어떤 역참조 연산이든 실패할 가능성이 있다는 뜻이기 때문입니다.

ML 같은 언어에서도 손에 쥔 포인터가 유효할 수도 있고 아닐 수도 있는 상황이 이따금 생깁니다. 다행히 이런 상황을 표현하기 위해 참조의 기본 메커니즘을 확장할 필요는 없습니다. {ref "MoreStlc"}[MoreStlc] 장에서 도입한 합 타입이 이미 필요한 것을 제공하기 때문입니다.

먼저 합을 사용하여 _Logical Foundations_의 [Lists](../lf/Lists/) 장에서 도입한 `option` 타입과 비슷한 것을 만들 수 있습니다. `Option` `T`를 `Unit` `+` `T`의 약식 표기로 정의합니다.

그러면 "`T`에 대한 널이 될 수 있는 참조"는 그저 타입 `Option` `(Ref` `T)`의 원소입니다.

## 가비지 컬렉션
%%%
tag := "References-lab431"
number := false
%%%

참조의 형식화로 넘어가기 전에 짚고 넘어가야 할 마지막 문제는 저장 공간의 _해제_입니다. 우리는 더 이상 필요 없는 참조 셀을 해제하는 기본 연산을 제공하지 않았습니다. 그 대신 (OCaml, Haskell, Java 등을 비롯한) 많은 현대 언어처럼, 프로그램이 더 이상 도달할 수 없는 셀을 자동으로 찾아내 재사용하는 _가비지 컬렉션_을 런타임 시스템이 수행한다고 가정합니다.

이는 언어 설계에서의 취향 문제만은 _아닙니다_. 명시적인 해제 연산이 있으면 타입 안전성을 달성하기가 극도로 어렵습니다.

그 이유 하나는 익히 알려진 _허상 참조(dangling reference)_ 문제입니다. 숫자를 담은 셀을 할당하고, 그 셀에 대한 참조를 어떤 자료 구조에 저장해 두고, 한동안 사용한 뒤, 셀을 해제하고 불리언을 담은 새 셀을 할당하는데, 이때 같은 저장 공간이 재사용될 수 있습니다. 그러면 같은 저장 셀에 이름이 둘 생길 수 있습니다. 하나는 타입이 `Ref` `Nat`이고 다른 하나는 타입이 `Ref` `Bool`입니다.

### 연습문제: 별 2개, 표준 (type\_safety\_violation)
%%%
tag := "References-lab432"
number := false
%%%

이로 인해 어떻게 타입 안전성이 깨질 수 있는지 보이세요.

```coq (links := 10)
(* 여기를 채우세요 *)

(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_type_safety_violation : option (nat×string) := None.
☐
```

# 연산 의미론
%%%
tag := "References-lab433"
file := "Operational-Semantics"
number := false
%%%

## 위치
%%%
tag := "References-lab434"
number := false
%%%

참조를 다룰 때 가장 미묘한 측면은 참조의 연산적 동작을 어떻게 형식화할지 고민할 때 드러납니다. 그 이유를 이해하는 한 가지 방법은 "타입 `Ref` `T`의 _값_은 무엇이어야 하는가?"라고 물어보는 것입니다. 여기서 고려해야 할 결정적인 관찰은 `ref` 연산자를 축약하면 무언가를 _해야_ 한다는 것, 즉 저장 공간을 할당해야 한다는 것이고, 그 연산의 결과는 이 저장 공간에 대한 참조여야 한다는 것입니다.

그렇다면 참조란 무엇일까요?

대부분의 프로그래밍 언어 구현에서 런타임 저장소는 본질적으로 커다란 바이트 배열일 뿐입니다. 런타임 시스템은 이 배열의 어느 부분이 현재 사용 중인지 추적합니다. 새 참조 셀을 할당해야 할 때는 저장소의 빈 영역에서 충분히 큰 구간(정수 셀이면 4바이트, `Float`를 저장하는 셀이면 8바이트 등)을 할당하고, 그 구간이 사용 중이라고 어딘가에 기록한 뒤, 새로 할당된 영역의 시작 인덱스(보통 32비트나 64비트 정수)를 반환합니다. 이 인덱스가 바로 참조입니다.

지금 우리 목적에는 이렇게까지 구체적일 필요가 없습니다. 값마다 런타임 표현의 크기가 다르다는 점을 추상화하여, 저장소를 바이트 배열이 아니라 _값_의 배열로 생각할 수 있습니다. 그러면 참조는 그저 저장소에 대한 인덱스입니다. (원한다면 이 인덱스가 숫자라는 사실까지 추상화할 수도 있지만, Rocq에서 형식화하기에는 숫자를 쓰는 편이 편리합니다.) 이런 추상적인 성격을 강조하기 위해 _참조_나 _포인터_ 대신 _위치_라는 낱말을 씁니다.

이렇게 위치를 추상적으로 다루면 C 같은 저수준 언어에 있는 _포인터 산술_을 모델링할 수 없게 됩니다. 이 제약은 의도한 것입니다. 포인터 산술은 가비지 컬렉터 같은 저수준 서비스를 구현할 때 특히 아주 유용할 때가 있지만, 대부분의 타입 시스템으로는 추적할 수 없습니다. 저장소의 위치 `n`에 `float`가 들어 있다는 사실을 안다고 해서 위치 `n+4`의 타입에 대해 유용한 정보를 얻을 수는 없습니다. C에서 포인터 산술은 타입 안전성 위반의 악명 높은 원천입니다.

## 저장소
%%%
tag := "References-lab435"
number := false
%%%

Imp의 작은 걸음 연산 의미론에서는 단계 관계가 실행 중인 프로그램 외에 보조 상태도 함께 가지고 다녀야 했음을 떠올려 봅시다. 마찬가지로 STLC에 참조 셀을 추가하고 나면, 단계 관계는 참조 셀의 내용을 추적하기 위해 저장소를 함께 가지고 다녀야 합니다.

Imp에서 상태에 썼던 것과 같은 함수 표현을 재사용할 수도 있지만, 이 장의 증명을 수행하기에는 저장소를 그냥 값의 _리스트_로 표현하는 편이 사실 더 편리합니다. (전에는 이 표현을 쓰지 않은 이유는, Imp에서는 프로그램이 언제든 어떤 위치든 수정할 수 있었기 때문에 상태가 _어떤_ 변수든 값에 대응시킬 준비가 되어 있어야 했기 때문입니다. 하지만 참조를 갖춘 STLC에서 참조 셀을 만드는 유일한 방법은 `ref` `t₁`뿐이며, 이것은 `t₁`의 값을 새 참조 셀에 넣고 새로 만든 참조 셀의 위치로 축약됩니다. 이런 식을 축약할 때는 저장소를 나타내는 리스트의 끝에 새 참조 셀을 덧붙이기만 하면 됩니다.)

```coq (links := 11)
Definition store := list tm.
```

저장소 `st`의 위치 `n`에 있는 참조 셀의 값을 가져올 때는 `store_lookup` `n` `st`를 씁니다. 너무 큰 인덱스를 조회하려는 경우에 대비해 `nth`에 기본값을 주어야 한다는 점에 유의하세요. (사실 실제로 그런 일은 절대 일어나지 않지만, 그런 일이 없다는 것을 _증명_하려면 약간의 수고가 필요합니다.)

```coq (links := 12)
Definition store_lookup (n:nat) (st:store) :=
  nth n st <{ unit }>.
```

저장소를 갱신할 때는 특정 인덱스에 있는 셀의 내용을 바꾸는 `replace` 함수를 씁니다.

```coq (links := 13)
Fixpoint replace {A:Type} (n:nat) (x:A) (l:list A) : list A :=
  match l with
  | nil    ⇒ nil
  | h :: t ⇒
    match n with
    | O    ⇒ x :: t
    | S n' ⇒ h :: replace n' x t
    end
  end.
```

예상할 수 있듯이 `replace`에 관한 기술적인 보조정리도 몇 가지 필요합니다. 증명은 간단합니다.

```coq (links := 14)
Lemma replace_nil : ∀ A n (x:A),
  replace n x nil = nil.
Proof.
  destruct n; auto.
Qed.

Lemma length_replace : ∀ A n x (l:list A),
  length (replace n x l) = length l.
Proof with auto.
  intros A n x l. generalize dependent n.
  induction l; intros n.
    destruct n...
    destruct n...
      simpl. rewrite IHl...
Qed.

Lemma lookup_replace_eq : ∀ l t st,
  l < length st →
  store_lookup l (replace l t st) = t.
Proof with auto.
  intros l t st.
  unfold store_lookup.
  generalize dependent l.
  induction st as [|t' st']; intros l Hlen.
  - (* st =  *)
   inversion Hlen.
  - (* st = t' :: st' *)
    destruct l; simpl...
    apply IHst'. simpl in Hlen. lia.
Qed.

Lemma lookup_replace_neq : ∀ l₁ l₂ t st,
  l₁ ≠ l₂ →
  store_lookup l₁ (replace l₂ t st) = store_lookup l₁ st.
Proof with auto.
  unfold store_lookup.
  induction l₁ as [|l₁']; intros l₂ t st Hneq.
  - (* l₁ = 0 *)
    destruct st.
    + (* st =  *) rewrite replace_nil...
    + (* st = _ :: _ *) destruct l₂... contradict Hneq...
  - (* l₁ = S l₁' *)
    destruct st as [|t₂ st₂].
    + (* st =  *) destruct l₂...
    + (* st = t2 :: st2 *)
      destruct l₂...
      simpl; apply IHl1'...
Qed.
```

## 축약
%%%
tag := "References-lab436"
number := false
%%%

이제 새 구성 요소에 대한 규칙을 제시할 수 있습니다.

```
------------------------------  (ST_RefValue)
ref v / st --> loc |st| / st,v
```

```
    t₁ / st --> t₁' / st'
-----------------------------  (ST_Ref)
ref t₁ / st --> ref t₁' / st'
```

```
             l < |st|
----------------------------------  (ST_DerefLoc)
!(loc l) / st --> lookup l st / st
```

```
 t₁ / st --> t₁' / st'
-----------------------  (ST_Deref)
!t₁ / st --> !t₁' / st'
```

```
                l < |st|
-----------------------------------------  (ST_Assign)
loc l := v / st --> unit / replace l v st
```

```
      t₁ / st --> t₁' / st'
---------------------------------  (ST_Assign1)
t₁ := t₂ / st --> t₁' := t₂ / st'
```

```
      t₂ / st --> t₂' / st'
---------------------------------  (ST_Assign2)
v₁ := t₂ / st --> v₁ := t₂' / st'
```

다음으로, 연산 의미론을 확장하여 저장소를 고려하도록 해야 합니다. 식을 축약한 결과는 일반적으로 그 식이 축약되는 저장소의 내용에 따라 달라지므로, 평가 규칙은 항뿐 아니라 저장소도 인자로 받아야 합니다. 게다가 항을 축약하면 저장소에 부수 효과가 생길 수 있고, 이 부수 효과가 나중에 다른 항의 축약에 영향을 줄 수 있으므로, 축약 규칙은 새 저장소를 반환해야 합니다. 따라서 단일 단계 축약 관계의 모양을 `t` `-->` `t'`에서 `t` `/` `st` `-->` `t'` `/` `st'`로 바꾸어야 합니다. 여기서 저장소의 시작 상태와 끝 상태가 각각 `st`, `st'`입니다.

이렇게 바꾸려면 먼저 기존의 축약 규칙 모두에 저장소를 덧붙여야 합니다.

```
              value v₂
-------------------------------------  (ST_AppAbs)
(\x:T₂,t₁) v₂ / st --> [x:=v₂]t₁ / st
```

```
   t₁ / st --> t₁' / st'
---------------------------  (ST_App1)
t₁ t₂ / st --> t₁' t₂ / st'
```

```
value v₁     t₂ / st --> t₂' / st'
----------------------------------  (ST_App2)
   v₁ t₂ / st --> v₁ t₂' / st'
```

여기서 첫 번째 규칙은 저장소를 바꾸지 않고 그대로 반환한다는 점에 유의하세요. 함수 적용 자체에는 부수 효과가 없기 때문입니다. 나머지 두 규칙은 부수 효과를 전제에서 결론으로 전달하기만 합니다.

이제 `ref` 식을 축약한 결과는 새로운 위치가 됩니다. 항의 구문과 값의 집합에 위치를 포함한 것은 이 때문입니다. 반드시 짚어 두어야 할 점은, 항의 구문을 이렇게 확장했다고 해서 _프로그래머_가 명시적이고 구체적인 위치가 들어간 항을 직접 쓰기를 의도하는 것은 아니라는 것입니다. 그런 항은 축약 도중의 중간 결과로만 나타납니다. 이상해 보일 수도 있지만, 이는 모든 축약 단계의 결과를 수정된 _항_으로 나타내기로 한 우리의 설계 결정에서 자연스럽게 따라 나옵니다. 만약 바인딩된 식별자의 값을 담는 명시적인 스택이 있는 것처럼 좀 더 "기계 같은" 모델을 택했다면, 허용되는 값의 집합에 위치를 추가한다는 발상이 더 자연스러워 보였을 것입니다.

이렇게 확장한 구문을 바탕으로, 위치와 저장소를 조작하는 새 구성 요소에 대한 축약 규칙을 기술할 수 있습니다. 먼저 역참조 식 `!t₁`을 축약하려면, 먼저 `t₁`을 값이 될 때까지 축약해야 합니다.

```
 t₁ / st --> t₁' / st'
-----------------------  (ST_Deref)
!t₁ / st --> !t₁' / st'
```

`t₁`의 축약이 끝나면 `!l` 꼴의 식이 남아야 하며, 여기서 `l`은 어떤 위치입니다. (함수나 `unit` 같은 다른 종류의 값을 역참조하려는 항은 잘못된 것이며, 현재 할당된 저장소의 크기 `|st|`보다 큰 위치를 역참조하려는 항도 마찬가지입니다. 이런 경우 축약 규칙은 그냥 막혀 버립니다. 아래에서 확립할 타입 안전성 성질들은 타입이 올바른 항이 절대 이런 식으로 잘못 동작하지 않음을 보장해 줍니다.)

```
             l < |st|
----------------------------------  (ST_DerefLoc)
!(loc l) / st --> lookup l st / st
```

다음으로 대입 식 `t₁:=t₂`를 축약하려면, 먼저 `t₁`을 값(위치)이 될 때까지 축약한 다음 `t₂`를 (어떤 종류든) 값이 될 때까지 축약해야 합니다.

```
      t₁ / st --> t₁' / st'
---------------------------------  (ST_Assign1)
t₁ := t₂ / st --> t₁' := t₂ / st'
```

```
      t₂ / st --> t₂' / st'
---------------------------------  (ST_Assign2)
v₁ := t₂ / st --> v₁ := t₂' / st'
```

`t₁`과 `t₂`를 다 처리하고 나면 `l:=v` 꼴의 식이 남는데, 이 식은 저장소를 갱신하여 위치 `l`이 `v`를 담도록 함으로써 실행합니다.

```
             l < |st|
-----------------------------------  (ST_Assign)
loc l := v / st --> unit / [l:=v]st
```

표기 `[l:=v]st`는 "`l`을 `v`에 대응시키고, 그 밖의 모든 위치는 `st.`와 같은 것에 대응시키는 저장소"를 뜻합니다. 이 축약 단계의 결과로 나오는 항은 그저 `unit`일 뿐이라는 점에 유의하세요. 흥미로운 결과는 갱신된 저장소입니다.

마지막으로 `ref` `t₁` 꼴의 식을 축약하려면, 먼저 `t₁`을 값이 될 때까지 축약합니다.

```
    t₁ / st --> t₁' / st'
-----------------------------  (ST_Ref)
ref t₁ / st --> ref t₁' / st'
```

그다음 `ref` 자체를 축약하기 위해, 현재 저장소의 끝에서 새로운 위치, 즉 위치 `|st|`를 고르고, `st`를 새 값 `v`로 확장한 새 저장소를 내놓습니다.

```
------------------------------  (ST_RefValue)
ref v / st --> loc |st| / st,v
```

이 단계의 결과로 나오는 값은 새로 할당된 위치 자체입니다. (형식적으로 `st,v`는 `st` `++` `v::nil`을 뜻합니다. 즉 저장소에 새 참조 셀을 추가하려면 끝에 이어 붙입니다.)

이 축약 규칙들은 어떤 종류의 가비지 컬렉션도 수행하지 않는다는 점에 유의하세요. 축약이 진행되는 동안 저장소가 한없이 계속 커지도록 그냥 놔둡니다. 이것이 축약 결과의 정확성에는 영향을 주지 않지만(어쨌든 "쓰레기"의 정의가 바로 더 이상 도달할 수 없어서 축약에서 아무 역할도 할 수 없는 저장소 부분이니까요), 평가기를 순진하게 구현하면 메모리가 바닥날 수 있다는 뜻이기는 합니다. 더 정교한 평가기라면 내용이 쓰레기가 된 위치를 재사용하여 계속 진행할 수 있는 상황에서도 말입니다.

이 규칙들을 형식적으로 다시 적으면 다음과 같습니다.

```coq (links := 15)
Inductive step : tm × store → tm × store → Prop :=
  | ST_AppAbs : ∀ x T₂ t₁ v₂ st,
         value v₂ →
         <{ (\x : T₂, t₁) v₂ }> / st --> <{ [x := v₂] t₁ }> / st
  | ST_App1 : ∀ t₁ t₁' t₂ st st',
         t₁ / st --> t₁' / st' →
         <{ t₁ t₂ }> / st --> <{ t₁' t₂ }> / st'
  | ST_App2 : ∀ v₁ t₂ t₂' st st',
         value v₁ →
         t₂ / st --> t₂' / st' →
         <{ v₁ t₂ }> / st --> <{ v₁ t₂' }> / st'
  (* 숫자 *)
  | ST_SuccNat : ∀ (n : nat) st,
         <{ succ n }> / st --> tm_const (S n) / st
  | ST_Succ : ∀ t₁ t₁' st st',
         t₁ / st --> t₁' / st' →
         <{ succ t₁ }> / st --> <{ succ t₁' }> / st'
  | ST_PredNat : ∀ (n : nat) st,
         <{ pred n }> / st --> tm_const (n - 1) / st
  | ST_Pred : ∀ t₁ t₁' st st',
         t₁ / st --> t₁' / st' →
         <{ pred t₁ }> / st --> <{ pred t₁' }> / st'
  | ST_MultNats : ∀ (n₁ n₂ : nat) st,
      <{ n₁ × n₂ }> / st -->  tm_const (n₁ × n₂) / st
  | ST_Mult1 : ∀ t₁ t₂ t₁' st st',
         t₁ / st --> t₁' / st' →
         <{ t₁ × t₂ }> / st --> <{ t₁' × t₂ }> / st'
  | ST_Mult2 : ∀ v₁ t₂ t₂' st st',
         value v₁ →
         t₂ / st --> t₂' / st' →
         <{ v₁ × t₂ }> / st --> <{ v₁ × t₂' }> / st'
  | ST_If₀ : ∀ t₁ t₁' t₂ t₃ st st',
         t₁ / st --> t₁' / st' →
         <{ if₀ t₁ then t₂ else t₃ }> / st --> <{ if₀ t₁' then t₂ else t₃ }> / st'
  | ST_If0_Zero : ∀ t₂ t₃ st,
         <{ if₀ 0 then t₂ else t₃ }> / st --> t₂ / st
  | ST_If0_Nonzero : ∀ n t₂ t₃ st,
         <{ if₀ $(S n) then t₂ else t₃ }> / st --> t₃ / st
  (* 참조 *)
  | ST_RefValue : ∀ v st,
         value v →
         <{ ref v }> / st --> <{ loc $(length st) }> / (st ++ v::nil)
  | ST_Ref : ∀ t₁ t₁' st st',
         t₁ / st --> t₁' / st' →
         <{ ref t₁ }> /  st --> <{ ref t₁' }> /  st'
  | ST_DerefLoc : ∀ st l,
         l < length st →
         <{ !(loc l) }> / st --> <{ $(store_lookup l st) }> / st
  | ST_Deref : ∀ t₁ t₁' st st',
         t₁ / st --> t₁' / st' →
         <{ ! t₁ }> / st --> <{ ! t₁' }> / st'
  | ST_Assign : ∀ v l st,
         value v →
         l < length st →
         <{ (loc l) := v }> / st --> <{ unit }> / replace l v st
  | ST_Assign1 : ∀ t₁ t₁' t₂ st st',
         t₁ / st --> t₁' / st' →
         <{ t₁ := t₂ }> / st --> <{ t₁' := t₂ }> / st'
  | ST_Assign2 : ∀ v₁ t₂ t₂' st st',
         value v₁ →
         t₂ / st --> t₂' / st' →
         <{ v₁ := t₂ }> / st --> <{ v₁ := t₂' }> / st'

where "t '/' st '-->' t' '/' st'" := (step (t,st) (t',st')).
```

여기서 조금 보기 흉한 점 하나에 유의하세요. `ST_RefValue` 규칙에서는 상태를 확장할 때 더 자연스러운 `st` `++` `[v]` 대신 `st` `++` `v::nil`이라고 씁니다. 그 이유는 우리가 치환에 정의한 표기법이 대괄호를 써서 표준 라이브러리의 리스트 표기법과 충돌하기 때문입니다.

```coq (links := 16)
Hint Constructors step : core.

Definition multistep := (multi step).
Notation "t '/' st '-->*' t' '/' st'" :=
               (multistep (t,st) (t',st'))
               (at level 40, st at level 39, t' at level 39).
```

# 타이핑
%%%
tag := "References-lab437"
file := "Typing"
number := false
%%%

자유 변수에 타입을 부여하는 문맥은 STLC의 경우와 정확히 같습니다. 식별자에서 타입으로 가는 부분 맵입니다.

```coq (links := 17)
Definition context := partial_map ty.
```

## 저장소 타이핑
%%%
tag := "References-lab438"
number := false
%%%

참조를 수용하도록 구문과 축약 규칙을 확장했으니, 마지막으로 할 일은 새 구성 요소에 대한 타이핑 규칙을 적는 것입니다(그리고 물론 이 규칙들이 건전한지 확인하는 것입니다!).

당연히 핵심 질문은 "위치의 타입은 무엇인가?"입니다.

우선, 프로그래머가 실제로 작성하는 항을 타입 검사할 때는 이 질문이 생기지 않는다는 점에 주목하세요. 구체적인 위치 상수는 축약의 중간 결과인 항에만 나타나며, 프로그래머가 작성하는 언어에는 들어 있지 않습니다. 따라서 위치의 타입을 정해야 하는 것은 진행 보조정리나 보존 보조정리를 적용하려 할 때처럼 축약 과정의 한가운데에 있을 때뿐입니다. 그러므로 보통은 타이핑을 프로그램의 _정적_ 성질로 생각하지만, 위치의 타이핑은 프로그램의 _동적_ 진행에도 의존하는 것이 타당합니다.

첫 시도로, 구체적인 위치가 들어 있는 항을 축약할 때 결과의 타입은 처음 시작하는 저장소의 내용에 따라 달라진다는 점에 주목합시다. 예를 들어 항 `!(loc` `1)`을 저장소 `[unit,` `unit]`에서 축약하면 결과는 `unit`이고, 같은 항을 저장소 `[unit,` `\x:Unit,x]`에서 축약하면 결과는 `\x:Unit,x`입니다. 앞의 저장소에 대해서는 위치 `1`의 타입이 `Unit`이고, 뒤의 저장소에 대해서는 타입이 `Unit→Unit`입니다. 이 관찰에서 곧바로 위치에 대한 타이핑 규칙의 첫 시도가 나옵니다.

```
Gamma |-- lookup l st : T₁
--------------------------
 Gamma |-- loc l : Ref T₁
```

즉 위치 `l`의 타입을 알아내려면 저장소에서 `l`의 현재 내용을 조회하고 그 내용의 타입 `T₁`을 계산합니다. 그러면 위치의 타입은 `Ref` `T₁`입니다.

이렇게 시작했으니, 일관된 상태에 이르려면 조금 더 나아가야 합니다. 사실상 항의 타입이 저장소에 의존하도록 만들었으므로, 타이핑 관계를 (문맥, 항, 타입 사이의) 삼항 관계에서 (문맥, _저장소_, 항, 타입 사이의) 사항 관계로 바꾼 셈입니다. 직관적으로 저장소는 항의 타입을 계산하는 문맥의 일부이므로, 이 사항 관계를 쓸 때 저장소를 턴스타일(turnstile)의 왼쪽에 적겠습니다. `Gamma;` `st` `|--` `t` `:` `T`처럼 말입니다. 이제 참조를 타이핑하는 규칙은 다음과 같은 모양이 되고

```
Gamma; st |-- lookup l st : T₁
------------------------------
 Gamma; st |-- loc l : Ref T₁
```

시스템의 나머지 타이핑 규칙도 모두 비슷하게 저장소를 덧붙여 확장합니다. (다른 규칙들은 저장소로 흥미로운 일을 할 필요가 없습니다. 그저 전제에서 결론으로 넘겨주기만 하면 됩니다.)

하지만 이 규칙으로는 충분하지 않습니다. 우선 타입 검사가 상당히 비효율적입니다. 위치 `l`의 타입을 계산하려면 `l`의 현재 내용 `v`의 타입을 계산해야 하기 때문입니다. `l`이 항 `t`에 여러 번 나타나면, `t`에 대한 타이핑 유도를 구성하는 동안 `v`의 타입을 여러 번 다시 계산하게 됩니다. 더 나쁜 것은, `v` 자체가 위치를 담고 있다면 _그 위치들_의 타입도 나타날 때마다 다시 계산해야 한다는 점입니다. 더 나쁜 것은, 저장소에 _순환_이 있으면 제안한 위치 타이핑 규칙으로는 아무것도 유도하지 못할 수도 있다는 점입니다. 예를 들어 다음 저장소에 대해서는 위치 `0`에 대한 유한한 타이핑 유도가 존재하지 않습니다.

```
   [\x:Nat, (!(loc 1)) x, \x:Nat, (!(loc 0)) x]
```

### 연습문제: 별 3개, 표준 (cyclic\_store)
%%%
tag := "References-lab439"
number := false
%%%

축약하면 바로 이 순환 저장소를 만들어 내는 항을 찾을 수 있나요?

```coq (links := 18)
Theorem cyclic_store:
  ∃ t,
    t / nil -->*
    <{ unit }> / (<{ \x:Nat, (!(loc 1)) x }> :: <{ \x:Nat, (!(loc 0)) x }> :: nil).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

이런 문제가 생기는 것은 우리가 제안한 위치 타이핑 규칙 때문에 항에서 위치를 언급할 때마다 그 위치의 타입을 다시 계산해야 하기 때문입니다. 하지만 직관적으로 보면 그럴 필요는 없어야 합니다. 어쨌든 위치가 처음 만들어질 때 우리는 거기에 저장하는 초기값의 타입을 알고 있습니다. 주어진 위치에 담긴 값의 타입은 _절대 바뀌지 않는다_는 불변식을 강제하기로 한다고 해 봅시다. 즉 나중에 이 위치에 다른 값을 저장할 수는 있지만, 그 다른 값들은 항상 초기값과 같은 타입을 가집니다. 다시 말해 저장소의 모든 위치에 대해 우리는 항상 하나의 확정된 타입을 염두에 두고 있으며, 그 타입은 위치가 할당될 때 정해집니다. 그러면 이렇게 의도한 타입들을 모아 _저장소 타이핑(store typing)_, 즉 위치를 타입에 대응시키는 유한 함수로 만들 수 있습니다.

지금까지 본 다른 타입 시스템과 마찬가지로, 허용되는 갱신에 이런 보수적인 타이핑 제약을 두면 막히지 않고 아무 문제 없이 축약될 수 있는 프로그램 중 일부를 타입이 잘못된 것으로 배제하게 됩니다.

저장소에서 그랬듯이 저장소 타입도 그냥 타입의 리스트로 표현합니다. 인덱스 `i`에 있는 타입은 셀 `i`에 저장되리라 기대하는 값의 타입을 기록합니다.

```coq (links := 19)
Definition store_ty := list ty.
```

`store_Tlookup` 함수는 특정 인덱스에 있는 타입을 가져옵니다.

```coq (links := 20)
Definition store_Tlookup (n:nat) (ST:store_ty) :=
  nth n ST <{{ Unit }}>.
```

어떤 항 `t`가 축약될 저장소 `st`를 기술하는 저장소 타이핑 `ST`가 주어졌다고 합시다. 그러면 `st`를 직접 들여다보지 않고도 `ST`를 사용하여 `t`의 결과 타입을 계산할 수 있습니다. 예를 들어 `ST`가 `[Unit,` `Unit→Unit]`이면 `!(loc` `1)`의 타입이 `Unit→Unit`이라는 것을 곧바로 추론할 수 있습니다. 더 일반적으로, 위치에 대한 타이핑 규칙을 저장소 타이핑을 써서 다음과 같이 다시 정식화할 수 있습니다.

```
                   l < |ST|
----------------------------------------------
Gamma; ST |-- loc l : Ref (store_Tlookup l ST)
```

즉 `l`이 유효한 위치이기만 하면 `ST`에서 조회하는 것만으로 `l`의 타입을 계산할 수 있습니다. 타이핑은 다시 사항 관계가 되지만, 구체적인 저장소가 아니라 저장소 _타이핑_을 매개변수로 받습니다. 나머지 타이핑 규칙도 마찬가지로 저장소 타이핑을 덧붙여 확장합니다.

## 타이핑 관계
%%%
tag := "References-lab440"
number := false
%%%

이제 참조를 갖춘 STLC의 타이핑 관계를 형식화할 수 있습니다. (숫자와 `Unit`을 갖춘) 기본 STLC에 추가하는 규칙을 다시 적으면 다음과 같습니다.

```
                   l < |ST|
----------------------------------------------  (T_Loc)
Gamma; ST |-- loc l : Ref (store_Tlookup l ST)
```

```
    Gamma; ST |-- t₁ : T₁
-----------------------------  (T_Ref)
Gamma; ST |-- ref t₁ : Ref T₁
```

```
Gamma; ST |-- t₁ : Ref T₁
-------------------------  (T_Deref)
 Gamma; ST |-- !t₁ : T₁
```

```
  Gamma; ST |-- t₁ : Ref T₂
    Gamma; ST |-- t₂ : T₂
-----------------------------  (T_Assign)
Gamma; ST |-- t₁ := t₂ : Unit
```

```coq (links := 21)
Inductive has_type (ST : store_ty) : context → tm → ty → Prop :=
  | T_Var : ∀ Gamma x T₁,
      Gamma x = Some T₁ →
      <{ Gamma / ST |-- x \in T₁ }>
  | T_Abs : ∀ Gamma x T₁ T₂ t₁,
      <{ x ⊢> T₂; Gamma  / ST |-- t₁ \in T₁ }> →
      <{ Gamma / ST |-- \x:T₂, t₁ \in T₂ → T₁ }>
  | T_App : ∀ T₁ T₂ Gamma t₁ t₂,
      <{ Gamma / ST |-- t₁ \in T₂ → T₁ }> →
      <{ Gamma / ST |-- t₂ \in T₂ }> →
      <{ Gamma / ST |-- t₁ t₂ \in T₁ }>
  | T_Nat : ∀ Gamma (n : nat),
      <{ Gamma / ST |-- n \in Nat }>
  | T_Succ : ∀ Gamma t₁,
      <{ Gamma / ST |-- t₁ \in Nat }> →
      <{ Gamma / ST |-- succ t₁ \in Nat }>
  | T_Pred : ∀ Gamma t₁,
      <{ Gamma / ST |-- t₁ \in Nat }> →
      <{ Gamma / ST |-- pred t₁ \in Nat }>
  | T_Mult : ∀ Gamma t₁ t₂,
      <{ Gamma / ST |-- t₁ \in Nat }> →
      <{ Gamma / ST |-- t₂ \in Nat }> →
      <{ Gamma / ST |-- t₁ × t₂ \in Nat }>
  | T_If₀ : ∀ Gamma t₁ t₂ t₃ T₀,
      <{ Gamma / ST |-- t₁ \in Nat }> →
      <{ Gamma / ST |-- t₂ \in T₀ }> →
      <{ Gamma / ST |-- t₃ \in T₀ }> →
      <{ Gamma / ST |-- if₀ t₁ then t₂ else t₃ \in T₀ }>
  | T_Unit : ∀ Gamma,
      <{ Gamma / ST |-- unit \in Unit }>
  | T_Loc : ∀ Gamma l,
      l < length ST →
      <{ Gamma / ST |-- (loc l) \in Ref $(store_Tlookup l ST) }>
  | T_Ref : ∀ Gamma t₁ T₁,
      <{ Gamma / ST |-- t₁ \in T₁ }> →
      <{ Gamma / ST |-- (ref t₁) \in Ref T₁ }>
  | T_Deref : ∀ Gamma t₁ T₁,
      <{ Gamma / ST |-- t₁ \in Ref T₁ }> →
      <{ Gamma / ST |-- (! t₁) \in T₁ }>
  | T_Assign : ∀ Gamma t₁ t₂ T₂,
      <{ Gamma / ST |-- t₁ \in Ref T₂ }> →
      <{ Gamma / ST |-- t₂ \in T₂ }> →
      <{ Gamma / ST |-- (t₁ := t₂) \in Unit }>

where "<{ Gamma '/' ST '|--' t '∈' T }>" := (has_type ST Gamma t T).

Hint Constructors has_type : core.
```

물론 이 타이핑 규칙들이 축약 결과를 정확하게 예측하는 것은 축약 중에 쓰이는 구체적인 저장소가 타입 검사를 위해 가정한 저장소 타이핑에 실제로 들어맞을 때뿐입니다. 이 단서는 기본 STLC에서 자유 변수가 처한 상황과 정확히 평행합니다. 치환 보조정리는 `Gamma` `|--` `t` `:` `T`이면 `t`의 자유 변수를 `Gamma`에 나열된 타입의 값으로 바꾸어 타입 `T`의 닫힌 항을 얻을 수 있다고 약속하며, 타입 보존 정리에 따르면 이 닫힌 항은 어떤 결과든 내놓는다면 타입 `T`의 최종 결과로 축약됩니다. 저장소와 저장소 타이핑에 대해 이와 비슷한 직관을 어떻게 형식화하는지는 아래에서 살펴보겠습니다.

하지만 프로그래머가 실제로 작성하는 항을 타입 검사할 때는 어떤 저장소 타이핑을 써야 할지 추측하기 위해 까다로운 일을 할 필요가 없습니다. 구체적인 위치는 축약의 중간 결과인 항에만 나타나며, 프로그래머가 작성하는 언어에는 들어 있지 않습니다. 따라서 프로그래머의 항은 그냥 _빈_ 저장소 타이핑에 대해 타입 검사하면 됩니다. 축약이 진행되면서 새 위치가 만들어질 때, 새로 할당된 셀에 들어가는 초기값의 타입을 보면 저장소 타이핑을 어떻게 확장해야 할지 언제나 알 수 있습니다. 이 직관은 아래 타입 보존 정리의 진술에서 형식화됩니다.

# 성질
%%%
tag := "References-lab441"
file := "Properties"
number := false
%%%

마지막 과제는 표준적인 타입 안전성 성질들이 참조를 갖춘 STLC에서도 여전히 성립하는지 확인하는 것입니다. 진행 정리("타입이 올바른 항은 막히지 않는다")는 STLC에서와 거의 같게 진술하고 증명할 수 있습니다. 새 구성 요소를 처리하기 위해 증명에 간단한 경우 몇 가지만 추가하면 됩니다. 보존 정리는 조금 더 흥미로우므로 이것부터 살펴봅시다.

## 타입이 올바른 저장소
%%%
tag := "References-lab442"
number := false
%%%

축약 관계(시작 저장소와 끝 저장소)와 타이핑 관계(저장소 타이핑)를 모두 확장했으므로, 보존의 진술도 이 매개변수들을 포함하도록 바꾸어야 합니다. 하지만 저장소와 저장소 타이핑이 서로 어떻게 관련되는지 아무 말 없이 그냥 추가할 수는 없음이 분명합니다. 즉 다음은 틀렸습니다.

```coq (links := 22)
Theorem preservation_wrong : ∀ ST T t st t' st',
  <{ empty / ST |-- t \in T }> →
  t / st --> t' / st' →
  <{ empty / ST |-- t' \in T }>.
Abort.
```

저장소에 있는 값들의 타입에 관한 어떤 가정 집합에 대해 타입 검사를 한 다음, 이 가정을 위반하는 저장소에서 축약하면 그 결과는 재앙이 될 것입니다. 저장소 `st`의 각 위치 `l`에 있는 항이 `ST`의 위치 `l`에 있는 타입을 가지면, 저장소 `st`가 저장소 타이핑 `ST`에 대해 _타입이 올바르다_고 합니다. 위치에 저장되는 것은 닫힌 항뿐이므로(왜일까요?) 빈 문맥에서 타입을 매기는 것으로 충분합니다. 다음 `store_well_typed` 정의가 이를 형식화합니다.

```coq (links := 23)
Definition store_well_typed (ST:store_ty) (st:store) :=
  length ST = length st ∧
  (∀ l, l < length st →
     <{ empty / ST |-- $(store_lookup l st)
                           \in $(store_Tlookup l ST) }>).
```

비형식적으로는 `store_well_typed` `ST` `st`를 `ST` `|--` `st`라고 쓰겠습니다.

직관적으로, 저장소의 모든 값이 저장소 타이핑이 예측하는 타입을 가지면 저장소 `st`는 저장소 타이핑 `ST`와 일관됩니다. 유일하게 미묘한 점은 저장소의 값들에 타입을 매길 때 타이핑 관계에 바로 그 저장소 타이핑을 넘겨준다는 사실입니다. 덕분에 위에서 본 것 같은 순환 저장소에도 타입을 매길 수 있습니다.

### 연습문제: 별 3개, 표준 (store\_not\_unique)
%%%
tag := "References-lab443"
number := false
%%%

`ST₁` `|--` `st`와 `ST₂` `|--` `st`가 둘 다 성립하는 저장소 `st`와 서로 다른 두 저장소 타이핑 `ST₁`, `ST₂`를 찾을 수 있나요?

```coq (links := 24)
(* 여기를 채우세요 *)

Theorem store_not_unique:
  ∃ st, ∃ ST₁, ∃ ST₂,
    store_well_typed ST₁ st ∧
    store_well_typed ST₂ st ∧
    ST₁ ≠ ST₂.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

이제 원하는 보존 성질에 좀 더 가까운 것을 진술할 수 있습니다.

```coq (links := 25)
Theorem preservation_lesswrong : ∀ ST T t st t' st',
  <{ empty / ST |-- t \in T }> →
  t / st --> t' / st' →
  store_well_typed ST st →
  <{ empty / ST |-- t' \in T }>.
Abort.
```

이 진술은 할당 규칙 `ST_RefValue`를 제외한 모든 축약 규칙에 대해 문제가 없습니다. 문제는 이 규칙이 처음 저장소보다 정의역이 더 큰 저장소를 내놓는다는 것이며, 이 때문에 위 진술의 결론이 거짓이 됩니다. `st'` 안에 새로운 위치 `l`에 대한 바인딩이 들어 있다면 `l`은 `ST`의 정의역에 있을 수 없고, 따라서 (분명히 `l`을 언급하는) `t'`에는 `ST` 아래에서 타입을 매길 수 없습니다.

예를 들어 항 `ref` `5`는 빈 문맥과 빈 저장소 타이핑에서 타입을 매길 수 있지만, 이 항은 `loc` `0`으로 한 단계 진행하고, `loc` `0`은 빈 저장소 타이핑으로는 타입을 매길 수 없습니다.

## 저장소 타이핑의 확장
%%%
tag := "References-lab444"
number := false
%%%

축약 도중에 저장소의 크기가 커질 수 있으므로, 분명히 저장소 _타이핑_도 축약 도중에 커질 수 있도록 허용해야 합니다. 이것이 다음 정의의 동기입니다. `ST'`의 내용이 그저 `ST`의 끝에 새 타입 몇 개를 덧붙인 것일 때, 저장소 타입 `ST'`에 대해 `ST`를 _확장한다_고 말합니다.

```coq (links := 26)
Inductive extends : store_ty → store_ty → Prop :=
  | extends_nil  : ∀ ST',
      extends ST' nil
  | extends_cons : ∀ x ST' ST,
      extends ST' ST →
      extends (x::ST') (x::ST).
```

예를 들어 타입이 `Nat`인 위치 하나만 있는 저장소 타이핑 `[Nat]` 은 빈 저장소 타이핑을 확장합니다.

```coq (links := 27)
Hint Constructors extends : core.
```

확장된 문맥에 관한 기술적인 보조정리가 몇 가지 필요합니다.

첫째, 확장된 저장소 타이핑에서 타입을 조회하면 원래 저장소 타이핑에서와 같은 결과가 나옵니다.

```coq (links := 28)
Lemma extends_lookup : ∀ l ST ST',
  l < length ST →
  extends ST' ST →
  store_Tlookup l ST' = store_Tlookup l ST.
Proof with auto.
  intros l ST.
  generalize dependent l.
  induction ST as [|a ST₂]; intros l ST' Hlen HST'.
  - (* nil *) inversion Hlen.
  - (* cons *) unfold store_Tlookup in ×.
    destruct ST'.
    + (* ST' = nil *) inversion HST'.
    + (* ST' = a' :: ST'2 *)
      inversion HST'; subst.
      destruct l as [|l'].
      × (* l = 0 *) auto.
      × (* l = S l' *) simpl. apply IHST2...
        simpl in Hlen; lia.
Qed.
```

다음으로, `ST`를 확장하는 저장소 타이핑 `ST'`에 대해, `ST'`의 길이는 `ST`의 길이 이상입니다.

```coq (links := 29)
Lemma length_extends : ∀ l ST ST',
  l < length ST →
  extends ST' ST →
  l < length ST'.
Proof with eauto.
  intros. generalize dependent l. induction H₀; intros l Hlen.
    - inversion Hlen.
    - simpl in ×.
      destruct l; try lia.
        apply →Nat.succ_lt_mono. apply IHextends. lia.
Qed.
```

마지막으로, `ST` `++` `T`는 `ST`를 확장하며, `extends`는 반사적입니다.

```coq (links := 30)
Lemma extends_app : ∀ ST T,
  extends (ST ++ T) ST.
Proof.
  induction ST; intros T.
  auto.
  simpl. auto.
Qed.

Lemma extends_refl : ∀ ST,
  extends ST ST.
Proof.
  induction ST; auto.
Qed.
```

## 드디어, 보존
%%%
tag := "References-lab445"
number := false
%%%

이제 타입 보존 성질의 최종적이고 올바른 진술을 제시할 수 있습니다.

```coq (links := 31)
Definition preservation_theorem := ∀ ST t t' T st st',
  <{ empty / ST |-- t \in T }> →
  store_well_typed ST st →
  t / st --> t' / st' →
  ∃ ST',
     extends ST' ST ∧
     <{ empty / ST' |-- t' \in T }> ∧
     store_well_typed ST' st'.
```

보존 정리가 주장하는 것은 `ST`를 확장하는(즉 모든 기존 위치의 값에 대해 `ST`와 일치하는) _어떤_ 저장소 타이핑 `ST'`의 존재와, 새 항 `t'`의 타입이 그 `ST'`에 대해 올바르다는 사실뿐이며, `ST'`의 정체가 정확히 무엇인지는 알려 주지 않는다는 점에 유의하세요. 물론 직관적으로는 `ST'`의 자리에 `ST`가 오거나, 아니면 정확히 `ST` `++` `T₁::nil`이 온다는 것이 분명합니다. 여기서 `T₁`은 확장된 저장소 `st` `++` `v₁::nil`에 있는 값 `v₁`의 타입입니다. 하지만 이를 명시적으로 진술하면 정리의 진술이 복잡해질 뿐 더 유용해지지는 않습니다. 위의 더 약한 버전도 (결론이 가설을 함의하므로) 이미 "크랭크를 돌리듯" 반복 적용하여 모든 축약 단계의 _순차_가 타입의 올바름을 보존한다고 결론 내리기에 알맞은 형태이기 때문입니다. 이것을 진행 성질과 결합하면 "타입이 올바른 프로그램은 결코 잘못되지 않는다"는 익숙한 보장을 얻습니다.

이를 증명하려면 늘 그렇듯 보조정리가 몇 가지 필요합니다.

## 치환 보조정리
%%%
tag := "References-lab446"
number := false
%%%

먼저 표준 치환 보조정리를 간단히 확장한 것이 필요하며, STLC의 치환 보조정리를 증명할 때 썼던 문맥 불변성에 관한 장치도 함께 필요합니다.

```coq (links := 32)
Lemma weakening : ∀ Gamma Gamma' ST t T,
     includedin Gamma Gamma' →
     <{ Gamma / ST |-- t \in T }> →
     <{ Gamma' / ST |-- t \in T }>.
Proof.
  intros Gamma Gamma' ST t T H Ht.
  generalize dependent Gamma'.
  induction Ht; eauto using includedin_update.
Qed.

Lemma weakening_empty : ∀ Gamma ST t T,
     <{ empty / ST |-- t \in T }> →
     <{ Gamma / ST |-- t \in T }>.
Proof.
  intros Gamma ST t T.
  eapply weakening.
  discriminate.
Qed.

Lemma substitution_preserves_typing : ∀ Gamma ST x U t v T,
  <{ x ⊢> U; Gamma / ST |-- t \in T }> →
  <{ empty / ST |-- v \in U }>  →
  <{ Gamma / ST |-- [x:=v]t \in T }>.
Proof.
  intros Gamma ST x U t v T Ht Hv.
  generalize dependent Gamma. generalize dependent T.
  induction t; intros T Gamma H;
  (* 각 경우에서 H의 유도를 얻어 내려 합니다 *)
    inversion H; clear H; subst; simpl; eauto.
  - (* var *)
    rename s into y. destruct (String.eqb_spec x y); subst.
    + (* x=y *)
      rewrite update_eq in H₂.
      injection H₂ as H₂; subst.
      apply weakening_empty. assumption.
    + (* x<>y *)
      apply T_Var. rewrite update_neq in H₂; auto.
  - (* abs *)
    rename s into y.
    destruct (String.eqb_spec x y); subst; apply T_Abs.
    + (* x=y *)
      rewrite update_shadow in H₅. assumption.
    + (* x<>y *)
      apply IHt.
      rewrite update_permute; auto.
Qed.
```

## 대입은 저장소 타이핑을 보존한다
%%%
tag := "References-lab447"
number := false
%%%

다음으로, 저장소에 있는 셀의 내용을 적절한 타입의 새 값으로 바꾸어도 저장소의 전체 타입이 바뀌지 않음을 보여야 합니다. (`ST_Assign` 규칙에 이것이 필요합니다.)

```coq (links := 33)
Lemma assign_pres_store_typing : ∀ ST st l t,
  l < length st →
  store_well_typed ST st →
  <{ empty / ST |-- t \in $(store_Tlookup l ST) }> →
  store_well_typed ST (replace l t st).
Proof with auto.
  intros ST st l t Hlen HST Ht.
  inversion HST; subst.
  split. rewrite length_replace...
  intros l' Hl'.
  destruct (l' =? l) eqn: Heqll'.
  - (* l' = l *)
    apply eqb_eq in Heqll'; subst.
    rewrite lookup_replace_eq...
  - (* l' <> l *)
    apply eqb_neq in Heqll'.
    rewrite lookup_replace_neq...
    rewrite length_replace in Hl'.
    apply H₀...
Qed.
```

## 저장소에 대한 약화
%%%
tag := "References-lab448"
number := false
%%%

마지막으로, 저장소 타이핑에 관한 보조정리가 필요합니다. 저장소 타이핑을 새 위치로 확장해도, 확장된 저장소 타이핑에서 여전히 원래와 같은 항에 같은 타입을 부여할 수 있다는 내용입니다.

```coq (links := 34)
Lemma store_weakening : ∀ Gamma ST ST' t T,
  extends ST' ST →
  <{ Gamma / ST |-- t \in T }> →
  <{ Gamma / ST' |-- t \in T }>.
Proof with eauto.
  intros. induction H₀; eauto.
  - (* T_Loc *)
    rewrite <- (extends_lookup _ _ ST')...
    apply T_Loc.
    eapply length_extends...
Qed.
```

`store_weakening` 보조정리를 사용하면, 어떤 저장소가 저장소 타이핑에 대해 타입이 올바를 때, 그 저장소를 새 항 `t`로 확장한 것도 저장소 타이핑을 `t`의 타입으로 확장한 것에 대해 여전히 타입이 올바르다는 것을 증명할 수 있습니다.

```coq (links := 35)
Lemma store_well_typed_app : ∀ ST st t₁ T₁,
  store_well_typed ST st →
  <{ empty / ST |-- t₁ \in T₁ }> →
  store_well_typed (ST ++ T₁::nil) (st ++ t₁::nil).
Proof with auto.
  intros.
  unfold store_well_typed in ×.
  destruct H as [Hlen Hmatch].
  rewrite app_length, add_comm. simpl.
  rewrite app_length, add_comm. simpl.
  split...
  - (* 타입이 일치함. *)
    intros l Hl.
    unfold store_lookup, store_Tlookup.
    apply le_lt_eq_dec in Hl; destruct Hl as [Hlt | Heq].
    + (* l < length st *)
      apply <-Nat.succ_lt_mono in Hlt.
      rewrite !app_nth1...
      × apply store_weakening with ST. apply extends_app.
        apply Hmatch...
      × rewrite Hlen...
    + (* l = length st *)
      injection Heq as Heq; subst.
      rewrite app_nth2; try lia.
      rewrite <- Hlen.
      rewrite sub_diag. simpl.
      apply store_weakening with ST...
      { apply extends_app. }
      rewrite app_nth2; [|lia].
      rewrite sub_diag. simpl. assumption.
Qed.
```

## 보존!
%%%
tag := "References-lab449"
number := false
%%%

모든 준비를 제대로 갖추었으니, 보존의 증명은 사실 꽤 간단합니다.

기술적인 보조정리 하나로 시작합니다.

```coq (links := 36)
Lemma nth_eq_last : ∀ A (l:list A) x d,
  nth (length l) (l ++ x::nil) d = x.
Proof.
  induction l; intros; [ auto | simpl; rewrite IHl; auto ].
Qed.
```

그리고 드디어 보존 정리입니다.

```coq (links := 37)
Theorem preservation : ∀ ST t t' T st st',
  <{ empty / ST |-- t \in T }> →
  store_well_typed ST st →
  t / st --> t' / st' →
  ∃ ST',
     extends ST' ST ∧
     <{ empty / ST' |-- t' \in T }> ∧
     store_well_typed ST' st'.
Proof with eauto using store_weakening, extends_refl.
  remember empty as Gamma.
  intros ST t t' T st st' Ht.
  generalize dependent t'.
  induction Ht; intros t' HST Hstep;
    subst; try solve_by_invert; inversion Hstep; subst;
    try (eauto using store_weakening, extends_refl).
  (* T_App *)
  - (* ST_AppAbs *) ∃ ST.
    inversion Ht₁; subst.
    split; try split... eapply substitution_preserves_typing...
  - (* ST_App1 *)
    eapply IHHt1 in H₀...
    destruct H₀ as [ST' [Hext [Hty Hsty]]].
    ∃ ST'...
  - (* ST_App2 *)
    eapply IHHt2 in H₅...
    destruct H₅ as [ST' [Hext [Hty Hsty]]].
    ∃ ST'...
  - (* T_Succ *)
    + (* ST_Succ *)
      eapply IHHt in H₀...
      destruct H₀ as [ST' [Hext [Hty Hsty]]].
      ∃ ST'...
  - (* T_Pred *)
    + (* ST_Pred *)
      eapply IHHt in H₀...
      destruct H₀ as [ST' [Hext [Hty Hsty]]].
      ∃ ST'...
  (* T_Mult *)
  - (* ST_Mult1 *)
    eapply IHHt1 in H₀...
    destruct H₀ as [ST' [Hext [Hty Hsty]]].
    ∃ ST'...
  - (* ST_Mult2 *)
    eapply IHHt2 in H₅...
    destruct H₅ as [ST' [Hext [Hty Hsty]]].
    ∃ ST'...
  - (* T_If₀ *)
    + (* ST_If0_1 *)
      eapply IHHt1 in H₀...
      destruct H₀ as [ST' [Hext [Hty Hsty]]].
      ∃ ST'. split...
  (* T_Ref *)
  - (* ST_RefValue *)
    ∃ (ST ++ T₁::nil).
    inversion HST; subst.
    split.
    { apply extends_app. }
    split.
    { replace <{{ Ref T₁ }}>
        with <{{ Ref $(store_Tlookup (length st) (ST ++ T₁::nil)) }}>.
      { apply T_Loc.
        rewrite <- H. rewrite app_length, add_comm. simpl. lia. }
      unfold store_Tlookup. rewrite <- H. rewrite nth_eq_last.
      reflexivity. }
    apply store_well_typed_app; assumption.
  - (* ST_Ref *)
    eapply IHHt in H₀...
    destruct H₀ as [ST' [Hext [Hty Hsty]]].
    ∃ ST'...
  (* T_Deref *)
  - (* ST_DerefLoc *)
    ∃ ST. split; try split...
    destruct HST as [_ Hsty].
    replace T₁ with (store_Tlookup l ST).
    apply Hsty...
    inversion Ht; subst...
  - (* ST_Deref *)
    eapply IHHt in H₀...
    destruct H₀ as [ST' [Hext [Hty Hsty]]].
    ∃ ST'...
  (* T_Assign *)
  - (* ST_Assign *)
    ∃ ST. split; try split...
    eapply assign_pres_store_typing...
    inversion Ht₁; subst...
  - (* ST_Assign1 *)
    eapply IHHt1 in H₀...
    destruct H₀ as [ST' [Hext [Hty Hsty]]].
    ∃ ST'...
  - (* ST_Assign2 *)
    eapply IHHt2 in H₅...
    destruct H₅ as [ST' [Hext [Hty Hsty]]].
    ∃ ST'...
Qed.
```

### 연습문제: 별 3개, 표준, 선택 (preservation\_informal)
%%%
tag := "References-lab450"
number := false
%%%

`T_App`, `T_Deref`, `T_Assign`, `T_Ref` 경우에 집중하여 보존 정리의 비형식적 증명을 꼼꼼하게 작성하세요.

`(* 여기를 채우세요 *)`

```coq (links := 38)
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_preservation_informal : option (nat×string) := None.
☐
```

## 진행
%%%
tag := "References-lab451"
number := false
%%%

앞서 말했듯이 이 시스템의 진행은 증명하기가 꽤 쉽습니다. 증명은 STLC의 진행 증명과 아주 비슷하며, 새로운 구문 구성 요소를 위한 경우가 몇 가지 추가될 뿐입니다.

```coq (links := 39)
Theorem progress : ∀ ST t T st,
  <{ empty / ST |-- t \in T }> →
  store_well_typed ST st →
  (value t ∨ ∃ t' st', t / st --> t' / st').
Proof with eauto.
  intros ST t T st Ht HST. remember empty as Gamma.
  induction Ht; subst; try solve_by_invert...
  - (* T_App *)
    right. destruct IHHt1 as [Ht1p | Ht1p]...
    + (* t1이 값인 경우 *)
      inversion Ht1p; subst; try solve_by_invert.
      destruct IHHt2 as [Ht2p | Ht2p]...
      × (* t2가 한 단계 진행하는 경우 *)
        destruct Ht2p as [t₂' [st' Hstep]].
        ∃ <{ (\ x₀ : T₀, t₀) t₂' }>, st'...
    + (* t1이 한 단계 진행하는 경우 *)
      destruct Ht1p as [t₁' [st' Hstep]].
      ∃ <{ t₁' t₂ }>, st'...
  - (* T_Succ *)
    right. destruct IHHt as [Ht1p | Ht1p]...
    + (* t1이 값인 경우 *)
      inversion Ht1p; subst; try solve [ inversion Ht ].
      × (* t1이 상수인 경우 *)
        ∃ <{ $(S n) }>, st...
    + (* t1이 한 단계 진행하는 경우 *)
      destruct Ht1p as [t₁' [st' Hstep]].
      ∃ <{ succ t₁' }>, st'...
  - (* T_Pred *)
    right. destruct IHHt as [Ht1p | Ht1p]...
    + (* t1이 값인 경우 *)
      inversion Ht1p; subst; try solve [inversion Ht ].
      × (* t1이 상수인 경우 *)
        ∃ <{ $(n - 1) }>, st...
    + (* t1이 한 단계 진행하는 경우 *)
      destruct Ht1p as [t₁' [st' Hstep]].
      ∃ <{ pred t₁' }>, st'...
  - (* T_Mult *)
    right. destruct IHHt1 as [Ht1p | Ht1p]...
    + (* t1이 값인 경우 *)
      inversion Ht1p; subst; try solve [inversion Ht₁].
      destruct IHHt2 as [Ht2p | Ht2p]...
      × (* t2가 값인 경우 *)
        inversion Ht2p; subst; try solve [inversion Ht₂].
        ∃ <{ $(n × n₀) }>, st...
      × (* t2가 한 단계 진행하는 경우 *)
        destruct Ht2p as [t₂' [st' Hstep]].
        ∃ <{ n × t₂' }>, st'...
    + (* t1이 한 단계 진행하는 경우 *)
      destruct Ht1p as [t₁' [st' Hstep]].
      ∃ <{ t₁' × t₂ }>, st'...
  - (* T_If₀ *)
    right. destruct IHHt1 as [Ht1p | Ht1p]...
    + (* t1이 값인 경우 *)
      inversion Ht1p; subst; try solve [inversion Ht₁].
      destruct n.
      × (* n = 0 *) ∃ t₂, st...
      × (* n = S n' *) ∃ t₃, st...
    + (* t1이 한 단계 진행하는 경우 *)
      destruct Ht1p as [t₁' [st' Hstep]].
      ∃ <{ if₀ t₁' then t₂ else t₃ }>, st'...
  - (* T_Ref *)
    right. destruct IHHt as [Ht1p | Ht1p]...
    + (* t1이 한 단계 진행하는 경우 *)
      destruct Ht1p as [t₁' [st' Hstep]].
      ∃ <{ref t₁'}>, st'...
  - (* T_Deref *)
    right. destruct IHHt as [Ht1p | Ht1p]...
    + (* t1이 값인 경우 *)
      inversion Ht1p; subst; try solve_by_invert.
      eexists. eexists. apply ST_DerefLoc...
      inversion Ht; subst. inversion HST; subst.
      rewrite <- H...
    + (* t1이 한 단계 진행하는 경우 *)
      destruct Ht1p as [t₁' [st' Hstep]].
      ∃ <{ ! t₁' }>, st'...
  - (* T_Assign *)
    right. destruct IHHt1 as [Ht1p|Ht1p]...
    + (* t1이 값인 경우 *)
      destruct IHHt2 as [Ht2p|Ht2p]...
      × (* t2가 값인 경우 *)
        inversion Ht1p; subst; try solve_by_invert.
        eexists. eexists. apply ST_Assign...
        inversion HST; subst. inversion Ht₁; subst.
        rewrite H in H₄...
      × (* t2가 한 단계 진행하는 경우 *)
        destruct Ht2p as [t₂' [st' Hstep]].
        ∃ <{ t₁ := t₂' }>, st'...
    + (* t1이 한 단계 진행하는 경우 *)
      destruct Ht1p as [t₁' [st' Hstep]].
      ∃ <{ t₁' := t₂ }>, st'...
Qed.
```

# 참조와 비종료
%%%
tag := "References-lab452"
file := "References-and-Nontermination"
number := false
%%%

STLC에 관한 중요한 사실 하나는 ({ref "Norm"}[Norm] 장에서 증명하듯이) STLC가 _정규화_ 성질을 가진다는 것입니다. 즉 타입이 올바른 모든 항은 유한한 단계 안에 값으로 축약될 수 있습니다.

STLC + 참조는 어떨까요? 놀랍게도 참조를 추가하면 정규화 성질을 잃게 됩니다. STLC + 참조에는 정규형에 도달하지 않고 영원히 계속 축약될 수 있는 타입이 올바른 항이 존재합니다!

그런 항을 어떻게 만들 수 있을까요? 핵심 아이디어는 자기 자신을 호출하는 함수를 만드는 것입니다. 먼저 참조 셀에 저장된 다른 함수를 호출하는 함수를 만듭니다. 그런 다음 그 셀에 자기 자신에 대한 참조를 몰래 넣는 것이 요령입니다!

```
   (\r:Ref (Unit -> Unit),
        r := (\x:Unit,(!r) unit); (!r) unit)
   (ref (\x:Unit,unit))
```

먼저 `ref` `(\x:Unit,unit)`은 타입 `Unit` `→` `Unit`의 셀에 대한 참조를 만듭니다. 그런 다음 이 참조를 어떤 함수에 인자로 넘기는데, 이 함수는 그 참조를 이름 `r`에 바인딩하고 거기에 함수 `\x:Unit,(!r)` `unit`을 대입합니다. 이 함수는 자기 인자를 무시하고 `r`에 저장된 함수를 인자 `unit`에 대해 호출하는 함수인데, 물론 그 함수는 바로 자기 자신입니다! 발산하는 루프를 시작하려면 `(!r)` `unit`을 평가하여 셀에 저장된 함수를 실행합니다.

Rocq로 쓴 발산하는 항은 다음과 같습니다.

```coq (links := 40)
Module ExampleVariables.

Open Scope string_scope.

Definition x := "x".
Definition y := "y".
Definition r := "r".
Definition s := "s".

End ExampleVariables.

Module RefsAndNontermination.
Import ExampleVariables.

Definition loop_fun :=
  <{ \x : Unit, (!r) unit }>.

Definition loop :=
  <{ (\r : Ref (Unit → Unit),
        (( r := loop_fun );
        ( (! r) unit ) ))
     (ref (\x : Unit, unit)) }> .
```

이 항은 타입이 올바릅니다.

```coq (links := 41)
Import ListNotations.

Lemma loop_typeable : ∃ T, <{ empty / [] |-- loop \in T }>.
Proof with eauto.
  eexists. unfold loop. unfold loop_fun.
  eapply T_App...
  eapply T_Abs...
  eapply T_App...
    eapply T_Abs. eapply T_App. eapply T_Deref. eapply T_Var.
    rewrite update_neq; [|intros; discriminate].
    rewrite update_eq. reflexivity. auto.
  eapply T_Assign.
    eapply T_Var. rewrite update_eq. reflexivity.
  eapply T_Abs.
    eapply T_App...
      eapply T_Deref. eapply T_Var. reflexivity.
Qed.
```

이 항이 발산함을 형식적으로 보이기 위해, 먼저 단일 단계 축약 관계의 `step_closure`를 정의하고 `-->+`로 적습니다. 이것은 단일 단계 축약의 반사적 단계 폐포(지금까지 `-->*`로 적어 온 것)와 똑같되, 반사적이지 않다는 점만 다릅니다. `t` `-->+` `t'`의 뜻은 `t`가 _한 번 이상_의 축약 단계를 거쳐 `t'`에 도달할 수 있다는 것입니다.

```coq (links := 42)
Inductive step_closure {X:Type} (R: relation X) : X → X → Prop :=
  | sc_one  : ∀ (x y : X),
                R x y → step_closure R x y
  | sc_step : ∀ (x y z : X),
                R x y →
                step_closure R y z →
                step_closure R x z.

Definition multistep1 := (step_closure step).
Notation "t₁ '/' st '-->+' t₂ '/' st'" :=
        (multistep1 (t₁,st) (t₂,st'))
        (at level 40, st at level 39, t₂ at level 39).
```

이제 식 `loop`가 식 `!(loc` `0)` `unit`과 크기가 1인 저장소 `[r:=(loc` `0)]loop_fun`으로 축약됨을 보일 수 있습니다.

편의를 위해 `normalize` 택틱을 조금 변형한 `reduce`라는 택틱을 도입합니다. 이 택틱은 목표를 더 이상 축약할 수 없을 때까지 기다리는 대신, 각 단계마다 `multi_refl`로 목표를 풀어 보려 합니다. 물론 요점은 `loop`가 정규화되지 않는다는 것이므로, 예전 `normalize` 택틱은 그 항을 영원히 축약하며 무한 루프에 빠져 버릴 것입니다!

```coq (links := 43)
Ltac print_goal := match goal with ⊢ ?x ⇒ idtac x end.
Ltac reduce :=
    repeat (print_goal; eapply multi_step ;
            [ (eauto 10; fail) | compute];
            try solve [apply multi_refl]).
```

다음으로 `reduce`를 사용하여, 빈 저장소에서 시작하면 `loop`가 `!(loc` `0)` `unit`으로 진행함을 보입니다.

```coq (links := 44)
Lemma loop_steps_to_loop_fun :
  loop / nil -->*
  <{ (! (loc 0)) unit }> / cons <{ [r := loc 0] loop_fun }> nil.
Proof.
  unfold loop.
  reduce.
Qed.
```

마지막으로, 뒤의 식이 두 단계 만에 자기 자신으로 축약됨을 보입니다!

```coq (links := 45)
Lemma loop_fun_step_self :
  <{ (! (loc 0)) unit }> / cons <{ [r := loc 0] loop_fun }> nil -->+
  <{ (! (loc 0)) unit }> / cons <{ [r := loc 0] loop_fun }> nil.
Proof with eauto.
  unfold loop_fun; simpl.
  eapply sc_step. apply ST_App1...
  eapply sc_one. compute. apply ST_AppAbs...
Qed.
```

## 연습문제: 별 4개, 표준 (factorial\_ref)
%%%
tag := "References-lab453"
number := false
%%%

위의 아이디어를 사용하여 참조를 갖춘 STLC로 팩토리얼 함수를 구현하세요. (그것이 정말 팩토리얼처럼 동작한다는 것을 형식적으로 증명할 필요는 없습니다. 아래 예제의 주석을 풀어서, 인자 `4`에 적용했을 때 올바른 결과가 나오는지만 확인하세요.)

```coq (links := 46)
Definition factorial : tm
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Lemma factorial_type : <{ empty / nil |-- factorial \in (Nat → Nat) }>.
Proof with eauto.
  (* 여기를 채우세요 *) Admitted.
```

정의가 올바르다면 아래 예제의 주석을 풀기만 하면 됩니다. 증명은 `reduce` 택틱을 써서 완전히 자동으로 이루어질 것입니다.

```coq
(*
Lemma factorial_4 : exists st,
  <{ factorial 4 }> / nil -->* tm_const 24 / st.
Proof.
  eexists. unfold factorial. reduce.
Qed.
*)
☐
```

# 추가 연습문제
%%%
tag := "References-lab454"
file := "Additional-Exercises"
number := false
%%%

## 연습문제: 별 5개, 표준, 선택 (garbage\_collector)
%%%
tag := "References-lab455"
number := false
%%%

도전 문제: 우리의 형식화를 수정하여 가비지 컬렉션에 대한 설명을 포함시키고, 그것에 대해 증명할 만하다고 생각되는 좋은 성질들을 무엇이든 증명하세요. ☐

```coq (links := 47)
End RefsAndNontermination.
End STLCRef.

(* 2026-08-24 09:57 *)
```

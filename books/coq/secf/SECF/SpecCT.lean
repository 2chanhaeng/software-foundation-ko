import VersoManual
import SFVerso
import SECF.SpecCT.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "SpecCT: 암호학적 상수 시간과 추측 상수 시간" =>
%%%
tag := "SpecCT"
file := "SpecCT"
number := false
%%%

```coq (links := 1)
Set Warnings "-notation-overridden,-parsing,-deprecated-hint-without-locality".
From Stdlib Require Import Strings.String.
From SECF Require Import Maps.
From Stdlib Require Import Bool.Bool.
From Stdlib Require Import Arith.Arith.
From Stdlib Require Import Arith.EqNat.
From Stdlib Require Import Arith.PeanoNat. Import Nat.
From Stdlib Require Import Lia.
From Stdlib Require Import List. Import ListNotations.
Set Default Goal Selector "!".
Ltac invert H := inversion H; subst; clear H.
```

이 장은 먼저 암호학적 상수 시간(cryptographic constant-time, CCT) 규율을 소개하고, 이를 간단한 타입 시스템으로 정적으로 강제합니다. 하지만 이런 정적 규율만으로는 Spectre {anchorRef "Bib-Kocher-et_al_2019"}[\[Kocher et al 2019\]] 같은 추측 실행 공격으로부터 암호 프로그램을 보호하기에 충분하지 않습니다. 이처럼 더 강력한 공격자 모델에 맞서 CCT 프로그램을 안전하게 만들기 위해, 우리는 _추측 로드 강화_(Speculative Load Hardening, SLH)라는 프로그램 변환을 추가로 사용합니다. 그리고 SLH로 보호한 CCT 프로그램이 추측 상수 시간 보안을 달성한다는 것을 형식적으로 증명합니다.

# 암호학적 상수 시간
%%%
tag := "SpecCT-lab92"
file := "Cryptographic-constant-time"
number := false
%%%

암호학적 상수 시간(CCT)은 타이밍 부채널 공격에 대한 소프트웨어 대응책으로, 예를 들어 암호 키의 누출을 막기 위해 암호 구현에 널리 쓰이고 있습니다 {anchorRef "Bib-Barthe-et_al_2019"}[\[Barthe et al 2019\]].

CCT 규율에서는 프로그램의 입력 각각을 공개 또는 비밀로 구분해야 하며, 직관적으로 말하면 명령어 캐시와 데이터 캐시가 있는 프로세서에서도 프로그램의 실행 시간이 비밀 입력에 의존해서는 안 됩니다.

하지만 우리는 실행 시간이나 캐시를 명시적으로 모델링하고 싶지는 않습니다. 왜냐하면

* 제대로 하기가 매우 어렵고,

* 구체적인 컴파일러(Clang/LLVM 20.1.6)와 하드웨어 마이크로아키텍처(Intel Core i7-8650U)의 극도로 저수준인 세부 사항을 너무 많이 끌어들이게 되기 때문입니다.

그 대신 CCT는 _더 추상적인 누출 모델_을 사용하는데, 이 모델은 단순히 다음을 가정합니다.

* _프로그램이 택하는 모든 분기가 누출된다_.

  * 프로그램이 어떤 경로를 택하느냐에 따라 실행 시간이 크게 달라질 수 있기 때문입니다.

  * 이는 {ref "StaticIFC"}[StaticIFC]의 제어 흐름(Control Flow, CF) 보안 모델과 정확히 같습니다.

* _접근한 모든 메모리 주소가 누출된다_.

  * 타이밍 공격은 데이터 캐시의 적중과 실패 사이의 지연 시간 차이도 악용할 수 있기 때문입니다.

* _가변 시간 연산의 소요 시간에 영향을 주는 피연산자가 누출된다_.

  * 연습문제로 두 피연산자를 모두 누출하는 나눗셈 연산을 추가해 볼 것입니다.

이 누출 모델에 대해 보안을 보장하기 위해 CCT 프로그래밍 규율은 다음을 요구합니다.

* _프로그램의 제어 흐름이 비밀에 의존하지 않는다_.

  * 직관적으로 이는 서로 다른 프로그램 경로의 실행 시간이 비밀에 직접 의존하는 것을 막아 줍니다.

    ```coq
    if Wsecret then ... slow computation ... else skip
    ```

* _접근하는 메모리 주소가 비밀에 의존하지 않는다_.

  * 직관적으로 이는 비밀 주소가 데이터 캐시로 누출되는 것을 막아 줍니다.

    ```coq
    Vsecret <- AP[Wsecret]
    ```

* _가변 시간 연산이 누출하는 피연산자가 비밀에 의존하지 않는다_.

  * 이는 예를 들어 나눗셈을 통해 비밀에 관한 정보가 누출되는 것을 막아 줍니다.

    ```coq
    Usecret := div Vsecret Wsecret
    ```

비밀에 의존하는 메모리 접근을 모델링하기 위해, 배열을 추가하여 Imp 언어를 좀 더 현실적으로 만들겠습니다.

이런 확장이 필요한 이유는, 그렇지 않으면 원래 Imp의 변수 접근은 고정된 위치에 대한 메모리 연산에 대응되어 비밀에 의존할 수가 없고, 따라서 Imp에서는 CF 관점에서 타입이 올바른 모든 프로그램에 대해 CCT가 자명하게 성립하기 때문입니다. 반면 배열 인덱스는 실행 시간에 계산되므로 비밀에 의존할 수 있는 메모리 주소에 접근하게 되고, 그래서 배열이 있는 Imp에서는 CCT가 자명하지 않게 됩니다.

앞에서 이미 CF 보안은 만족하지만(분기를 전혀 하지 않으므로) CCT 보안은 만족하지 않는(비밀 정보에 따라 메모리에 접근하므로) 간단한 프로그램을 보았습니다.

```coq
Vsecret <- AP[Wsecret]
```

## 상수 시간 조건식 추가와 식 리팩터링
%%%
tag := "SpecCT-lab93"
number := false
%%%

하지만 먼저 상수 시간에 실행되는 조건식 `b` `?` `e₁` `:` `e₂`를 추가합니다(예를 들어 특별한 상수 시간 조건부 이동 명령어로 컴파일되는 방식으로). 연습문제에서 보겠지만, 이 상수 시간 조건식은 CCT 관점에서 안전하지 않은 일부 프로그램을 고치는 데 쓸 수 있습니다. 또한 이 장 뒷부분에서 SLH 대응책에도 사용합니다.

기술적으로 보면, 이런 조건식을 Imp 산술식에 추가하면 산술식이 불리언 식에 의존하게 됩니다. 그런데 불리언 식은 이미 산술식에 의존하고 있습니다.

산술식과 불리언 식의 정의를 상호 귀납적으로 만드는 일을 피하기 위해, 불리언 식을 아예 없애고 산술식으로 인코딩합니다. nat으로 bool을 인코딩하는 방식은 C와 비슷하여, 0은 거짓을, 0이 아닌 값은 참을 뜻합니다.

또한 Imp에 있던 중복을 피하기 위해, 이항 연산자의 의미론을 아래의 `binop` 열거형을 이용하도록 리팩터링합니다.

```coq (links := 2)
Inductive binop : Type :=
  | BinPlus | BinMinus | BinMult | BinEq | BinLe | BinAnd | BinImpl.
```

`binop`의 의미론은 nat 위에서 직접 정의합니다. 참을 다른 방식으로 표현하는 것(0이 아닌 임의의 수)도 허용하도록 주의를 기울입니다.

```coq (links := 3)
Definition not_zero (n : nat) : bool := negb (n =? 0).
Definition bool_to_nat (b : bool) : nat := if b then 1 else 0.

Definition eval_binop (o:binop) (n₁ n₂ : nat) : nat :=
  match o with
  | BinPlus ⇒ n₁ + n₂
  | BinMinus ⇒ n₁ - n₂
  | BinMult ⇒ n₁ × n₂
  | BinEq ⇒ bool_to_nat (n₁ =? n₂)
  | BinLe ⇒ bool_to_nat (n₁ <=? n₂)
  | BinAnd ⇒ bool_to_nat (not_zero n₁ && not_zero n₂)
  | BinImpl ⇒ bool_to_nat (negb (not_zero n₁) || not_zero n₂)
  end.

Inductive exp : Type :=
  | ANum (n : nat)
  | AId (x : string)
  | ABin (o : binop) (e₁ e₂ : exp) (* <--- 리팩터링됨 *)
  | ACTIf (b : exp) (e₁ e₂ : exp). (* <--- 새로 추가 *)
```

상수 시간 조건식에 관한 가장 중요한 사실은 이것이 식이라는 점이며, 따라서 어떤 관측도 일으키지 않습니다.

이전의 모든 산술 연산과 불리언 연산을 다음과 같이 인코딩합니다.

```coq (links := 4)
Definition APlus := ABin BinPlus.
Definition AMinus := ABin BinMinus.
Definition AMult := ABin BinMult.
Definition BTrue := ANum 1.
Definition BFalse := ANum 0.
Definition BAnd := ABin BinAnd.
Definition BImpl := ABin BinImpl.
Definition BNot b := BImpl b BFalse.
Definition BOr e₁ e₂ := BImpl (BNot e₁) e₂.
Definition BEq := ABin BinEq.
Definition BNeq e₁ e₂ := BNot (BEq e₁ e₂).
Definition BLe := ABin BinLe.
Definition BGt e₁ e₂ := BNot (BLe e₁ e₂).
Definition BLt e₁ e₂ := BGt e₂ e₁.

Hint Unfold eval_binop : core.
Hint Unfold APlus AMinus AMult : core.
Hint Unfold BTrue BFalse : core.
Hint Unfold BAnd BImpl BNot BOr BEq BNeq BLe BGt BLt : core.
```

식에 사용하는 표기법은 새로 추가된 `be` `?` `e₁` `:` `e₂` 표기법을 빼면 Imp와 같습니다.

```coq (links := 5)
Definition U : string := "U".
Definition V : string := "V".
Definition W : string := "W".
Definition X : string := "X".
Definition Y : string := "Y".
Definition Z : string := "Z".
Definition AP : string := "AP".
Definition AS : string := "AS".

Coercion AId : string >-> exp.
Coercion ANum : nat >-> exp.

Declare Custom Entry com.
Declare Scope com_scope.

Notation "<{ e }>" := e (at level 0, e custom com at level 99) : com_scope.
Notation "( x )" := x (in custom com, x at level 99) : com_scope.
Notation "x" := x (in custom com at level 0, x constr at level 0) : com_scope.
Notation "f x .. y" := (.. (f x) .. y)
                  (in custom com at level 0, only parsing,
                  f constr at level 0, x constr at level 9,
                  y constr at level 9) : com_scope.
Notation "x + y"   := (APlus x y) (in custom com at level 50, left associativity).
Notation "x - y"   := (AMinus x y) (in custom com at level 50, left associativity).
Notation "x * y"   := (AMult x y) (in custom com at level 40, left associativity).
Notation "'true'"  := true (at level 1).
Notation "'true'"  := BTrue (in custom com at level 0).
Notation "'false'" := false (at level 1).
Notation "'false'" := BFalse (in custom com at level 0).
Notation "x <= y"  := (BLe x y) (in custom com at level 70, no associativity).
Notation "x > y"   := (BGt x y) (in custom com at level 70, no associativity).
Notation "x < y"   := (BLt x y) (in custom com at level 70, no associativity).
Notation "x = y"   := (BEq x y) (in custom com at level 70, no associativity).
Notation "x <> y"  := (BNeq x y) (in custom com at level 70, no associativity).
Notation "x && y"  := (BAnd x y) (in custom com at level 80, left associativity).
Notation "'~' b"   := (BNot b) (in custom com at level 75, right associativity).

Open Scope com_scope.

Notation "be '?' e₁ ':' e₂"  := (ACTIf be e₁ e₂) (* <-- 새로 추가 *)
                 (in custom com at level 85, no associativity).
```

## 배열 추가
%%%
tag := "SpecCT-lab94"
number := false
%%%

이제 다시 명령에 배열 로드와 저장을 추가하는 이야기로 돌아갑시다.

```coq (links := 6)
Inductive com : Type :=
  | Skip
  | Asgn (x : string) (e : exp)
  | Seq (c₁ c₂ : com)
  | If (be : exp) (c₁ c₂ : com)
  | While (be : exp) (c : com)
  | ALoad (x : string) (a : string) (i : exp) (* <--- 새로 추가 *)
  | AStore (a : string) (i : exp) (e : exp)  (* <--- 새로 추가 *).

Notation "<{{ e }}>" := e (at level 0, e custom com at level 99) : com_scope.
Notation "( x )" := x (in custom com, x at level 99) : com_scope.
Notation "x" := x (in custom com at level 0, x constr at level 0) : com_scope.
Notation "f x .. y" := (.. (f x) .. y)
                  (in custom com at level 0, only parsing,
                  f constr at level 0, x constr at level 9,
                  y constr at level 9) : com_scope.

Open Scope com_scope.

Notation "'skip'"  :=
  Skip (in custom com at level 0) : com_scope.
Notation "x := y"  :=
  (Asgn x y)
    (in custom com at level 0, x constr at level 0,
      y custom com at level 85, no associativity) : com_scope.
Notation "x ; y" :=
  (Seq x y)
    (in custom com at level 90, right associativity) : com_scope.
Notation "'if' x 'then' y 'else' z 'end'" :=
  (If x y z)
    (in custom com at level 89, x custom com at level 99,
     y at level 99, z at level 99) : com_scope.
Notation "'while' x 'do' y 'end'" :=
  (While x y)
    (in custom com at level 89, x custom com at level 99, y at level 99) : com_scope.

Notation "x '<-' a '[' i ']'" := (ALoad x a i) (* <--- 새로 추가 *)
     (in custom com at level 0, x constr at level 0,
      a constr at level 0, i custom com at level 85,
      no associativity) : com_scope.
Notation "a '[' i ']'  '<-' e"  := (AStore a i e) (* <--- 새로 추가 *)
     (in custom com at level 0, a constr at level 0,
      i custom com at level 85, e custom com at level 85,
         no associativity) : com_scope.

Definition state := total_map nat.
Definition mem := total_map (list nat). (* <--- 새로 추가 *)

Fixpoint eval (s : state) (e: exp) : nat :=
  match e with
  | ANum n ⇒ n
  | AId x ⇒ s x
  | ABin b e₁ e₂ ⇒ eval_binop b (eval s e₁) (eval s e₂)
  | <{b ? e₁ : e₂}> ⇒ if not_zero (eval s b) then eval s e₁
                           (* ^- 새로 추가 -> *)    else eval s e₂
  end.
```

증명에서 유용하게 쓰일 뻔한 보조정리 두 개입니다.

```coq (links := 7)
Lemma not_zero_eval_S : ∀ b n s,
  eval s b = S n →
  not_zero (eval s b) = true.
Proof. intros b n s H. rewrite H. reflexivity. Qed.

Lemma not_zero_eval_O : ∀ b s,
  eval s b = O →
  not_zero (eval s b) = false.
Proof. intros b s H. rewrite H. reflexivity. Qed.
```

배열 로드에는 Rocq 라이브러리의 `nth` 함수를 사용합니다. 이 함수의 마지막 인자는 범위를 벗어난 접근에 대한 기본값입니다(우리의 의미론은 그런 접근을 막기 위해 검사를 수행하며, 기본값으로 `0`을 넘깁니다).

```coq (links := 8)
Check nth : ∀ {A : Type}, nat → list A → A → A.
```

아래 배열 저장의 의미론에서 사용할 배열 갱신 연산도 정의합니다.

```coq (links := 9)
Fixpoint upd (i:nat) (ns:list nat) (n:nat) : list nat :=
  match i, ns with
  | 0, _ :: ns' ⇒ n :: ns'
  | S i', n' :: ns' ⇒ n' :: upd i' ns' n
  | _, [] ⇒ ns
  end.
```

주어진 인덱스에서 배열을 읽고 갱신하기 위한 익숙한 모양의 표기법을 도입합니다.

```coq (links := 10)
Notation "ns '.[' i ']'" := (nth i ns 0)
  (at level 2, left associativity, format "ns .[ i ]").
Notation "ns '.[' i '<-' n ']'" := (upd i ns n)
  (at level 2, left associativity, format "ns .[ i  <-  n ]").
```

## 관측을 기록하도록 의미론 계측하기
%%%
tag := "SpecCT-lab95"
number := false
%%%

CF 보안 모델에서 관측 가능한 불리언 분기에 더해, CCT 보안에서는 배열 로드와 저장의 배열과 인덱스도 관측 가능합니다.

```coq (links := 11)
Inductive observation : Type :=
  | OBranch (b : bool)
  | OALoad (a : string) (i : nat)
  | OAStore (a : string) (i : nat).

Definition obs := list observation.
```

직관적으로 말하면, 변수는 기계의 레지스터처럼 동작하고(접근이 관측되지 않음), 배열은 메모리처럼 동작합니다(접근한 배열과 인덱스가 관측됨).

이러한 관측(`os`)을 만들어 내는 계측된 연산 의미론을 정의합니다.

```coq
<(s, m)> =[ c ]=> <(s', m', os)>
```

이 의미론에는 변수에 `nat` 값을 대응시키는 _상태_(`s`)뿐 아니라, 배열에 값의 리스트를 대응시키는 _메모리_(`m`)도 있습니다.

```
---------------------------------  (CTE_Skip)
<(s, m)> =[ skip ]=> <(s, m, [])>
```

```
                eval s e = n
--------------------------------------------  (CTE_Asgn)
<(s, m)> =[ x := e ]=> <(x !-> n; s, m, [])>
```

```
       <(s, m)> =[ c₁ ]=> <(s', m', os₁)>
     <(s', m')> =[ c₂ ]=> <(s'', m'', os₂)>
------------------------------------------------  (CTE_Seq)
<(s, m)> =[ c₁ ; c₂ ]=> <(s'', m'', os₁ ++ os₂)>
```

```
let c := if not_zero (eval s be) then c₁ else c₂ in
          <(s,m)> =[ c ]=> <(s',m',os₁)>
---------------------------------------------------  (CTE_If)
     <(s, m)> =[ if be then c₁ else c₂ end]=>
<(s', m', [OBranch (not_zero (eval s be))] ++ os₁)>
```

```
<(s,m)> =[ if be then (c; while be do c end)
       else skip end ]=> <(s',m',os)>
---------------------------------------------  (CTE_While)
<(s,m)> =[ while be do c end ]=> <(s',m',os)>
```

```
eval s ie = i       i < length (m a)
-------------------------------------  (CTE_ALoad)
     <(s, m)> =[ x <- a[ie] ]=>
<(x!->(m a).[i]; s, m, [OALoad a i])>
```

```
eval s e = n     eval s ie = i    i < length (m a)
--------------------------------------------------  (CTE_AStore)
            <(s, m)> =[ a[ie] <- e ]=>
   <(s, a!->(m a).[i <- n]; m, [OAStore a i])>
```

이 의미론은 이 파일의 증명을 단순하게 만들기 위해 두 가지 요령을 사용합니다.

* 전제에서 Rocq의 `let`과 `if-then-else`를 사용하여 `if` 규칙을 (Imp처럼 두 개가 아니라) 하나만 둡니다.

* `while` `be` `do` `c` `end`를 한 단계 펼친 형태로 평가함으로써 `while` 규칙을 (Imp처럼 두 개가 아니라) 하나만 둡니다.

  ```coq
  if be then (c; while be do c end) else skip end
  ```

형식적으로는 다음과 같습니다.

```coq (links := 12)
Reserved Notation
         "'<(' s , m ')>' '=[' c ']=>' '<(' s' , m' , os ')>'"
         (at level 40, c custom com at level 99,
          s constr, m constr, s' constr, m' constr at next level).

Inductive cteval : com → state → mem → state → mem → obs → Prop :=
  | CTE_Skip : ∀ s m,
      <(s , m)> =[ skip ]=> <(s, m, [])>
  | CTE_Asgn  : ∀ s m e n x,
      eval s e = n →
      <(s, m)> =[ x := e ]=> <(x !-> n; s, m, [])>
  | CTE_Seq : ∀ c₁ c₂ s m s' m' s'' m'' os₁ os₂,
      <(s, m)> =[ c₁ ]=> <(s', m', os₁)>  →
      <(s', m')> =[ c₂ ]=> <(s'', m'', os₂)> →
      <(s, m)>  =[ c₁ ; c₂ ]=> <(s'', m'', os₁++os₂)>
  | CTE_If : ∀ s m s' m' be c₁ c₂ os₁, (* <- 요령: if 규칙을 하나만 둠 *)
      let c := if not_zero (eval s be) then c₁ else c₂ in
      <(s, m)> =[ c ]=> <(s', m', os₁)> →
      <(s, m)> =[ if be then c₁ else c₂ end]=>
      <(s', m', [OBranch (not_zero (eval s be))] ++ os₁)>
  | CTE_While : ∀ b s m s' m' os c,
      <(s,m)> =[ if b then (c; while b do c end) else skip end ]=>
        <(s', m', os)> → (* <^- 요령: 루프를 펼쳐서 while 규칙을 하나만 둠 *)
      <(s,m)> =[ while b do c end ]=> <(s', m', os)>
  | CTE_ALoad : ∀ s m x a ie i,
      eval s ie = i →
      i < length (m a) →
      <(s, m)> =[ x <- a[ie] ]=> <(x !-> (m a).[i]; s, m, [OALoad a i])>
  | CTE_AStore : ∀ s m a ie i e n,
      eval s e = n →
      eval s ie = i →
      i < length (m a) →
      <(s, m)> =[ a[ie] <- e ]=> <(s, a !-> (m a).[i <- n]; m, [OAStore a i])>

  where "<( s , m )> =[ c ]=> <( s' , m' , os )>" := (cteval c s m s' m' os).

Hint Constructors cteval : core.
```

## 상수 시간 보안의 정의
%%%
tag := "SpecCT-lab96"
number := false
%%%

CCT 보안을 정의하기 위해 먼저 {ref "Noninterference"}[Noninterference]와 {ref "StaticIFC"}[StaticIFC]의 몇 가지 정의를 다시 가져오되, `pub_equiv`를 일반화하여 상태와 메모리 모두에 적용할 수 있게 합니다.

레이블은 그 자체로 하나의 귀납 타입이라는 점에 유의하세요. 두 레이블을 비교할 때는 `l₁` `=?` `l₂`를 사용하고, 그런 비교에 대해 추론할 때는 아래의 보조정리 `label_eqb_eq`와 `label_eqb_neq`를 사용하세요.

```coq (links := 13)
Inductive label : Type :=
  | public
  | secret.

Definition label_map := total_map label.

Definition label_eqb (l₁ l₂ : label) : bool :=
  match l₁, l₂ with
  | public, public | secret, secret ⇒ true
  | _, _ ⇒ false
  end.

Declare Scope label_scope.
Infix "=?" := label_eqb : label_scope.
Delimit Scope label_scope with label.
Open Scope label_scope.

Lemma label_eqb_refl : ∀ {l : label}, (l =? l) = true.
Proof. intros [|]; reflexivity. Qed.

Lemma label_eqb_eq : ∀ {l₁ l₂ : label},
  (l₁ =? l₂) = true ↔ l₁ = l₂.
Proof.
  intros [|] [|]; split; intros H; try reflexivity; discriminate H.
Qed.

Lemma label_eqb_spec : ∀ l₁ l₂ : label,
  reflect (l₁ = l₂) (l₁ =? l₂).
Proof.
  intros [|] [|]; constructor; (reflexivity || discriminate).
Qed.

Lemma label_eqb_neq : ∀ {l₁ l₂ : label},
  (l₁ =? l₂) = false ↔ l₁ ≠ l₂.
Proof.
  intros l₁ l₂. destruct (label_eqb_spec l₁ l₂) as [Heq | Hneq].
  - split.
    + intros H. discriminate H.
    + intros H. exfalso. apply H. apply Heq.
  - split.
    + intros _. apply Hneq.
    + intros _. reflexivity.
Qed.
Definition pub_equiv (L : total_map label) {X:Type} (s₁ s₂ : total_map X) :=
  ∀ x:string, L x = public → s₁ x = s₂ x.

Lemma pub_equiv_refl :
  ∀ {X:Type} (L : total_map label) (s : total_map X),
  pub_equiv L s s.
Proof. intros X L s x Hx. reflexivity. Qed.

Lemma pub_equiv_sym :
  ∀ {X:Type} (L : total_map label) (s₁ s₂ : total_map X),
  pub_equiv L s₁ s₂ →
  pub_equiv L s₂ s₁.
Proof.
  unfold pub_equiv. intros X L s₁ s₂ H x Px.
  rewrite H; auto.
Qed.

Lemma pub_equiv_trans :
  ∀ {X:Type} (L : total_map label) (s₁ s₂ s₃ : total_map X),
  pub_equiv L s₁ s₂ →
  pub_equiv L s₂ s₃ →
  pub_equiv L s₁ s₃.
Proof.
  unfold pub_equiv. intros X L s₁ s₂ s₃ H₁₂ H₂₃ x Px.
  rewrite H₁₂; try rewrite H₂₃; auto.
Qed.

Lemma pub_equiv_update_secret :
  ∀ {X: Type} (L : total_map label) (s₁ s₂ : total_map X)
         (x: string) (e₁ e₂: X),
  pub_equiv L s₁ s₂ →
  L x = secret →
  pub_equiv L (x !-> e₁; s₁) (x !-> e₂; s₂).
Proof.
  unfold pub_equiv. intros X L s₁ s₂ x e H Pe Px y Py.
  destruct (String.eqb_spec x y) as [Hxy | Hxy]; subst.
  - rewrite Px in Py. discriminate.
  - repeat rewrite t_update_neq; auto.
Qed.

Lemma pub_equiv_update_public :
  ∀ {X: Type} (L : total_map label) (s₁ s₂ : total_map X)
         (x: string) {e₁ e₂: X},
  pub_equiv L s₁ s₂ →
  e₁ = e₂ →
  pub_equiv L (x !-> e₁; s₁) (x !-> e₂; s₂).
Proof.
  unfold pub_equiv. intros X L s₁ s₂ x e₁ e₂ H Eq y Py.
  destruct (String.eqb_spec x y) as [Hxy | Hxy]; subst.
  - repeat rewrite t_update_eq; auto.
  - repeat rewrite t_update_neq; auto.
Qed.
```

공격자가 실행 중에 관측하는 것이 비밀에 의존하지 않으면 그 프로그램은 CCT 관점에서 안전합니다. 이를 CF 보안과 비슷하게 형식화합니다. 두 초기 상태가 `L`이 공개로 레이블을 붙인 변수에서 일치하고, 두 초기 메모리가 `LA`가 공개로 레이블을 붙인 배열에서 일치한다면, 두 실행은 정확히 같은 관측을 만들어 내야 합니다.

```coq (links := 14)
Definition cct_secure L LA c :=
  ∀ s₁ s₂ m₁ m₂ s₁' s₂' m₁' m₂' os₁ os₂,
    pub_equiv L s₁ s₂ →
    pub_equiv LA m₁ m₂ →
    <(s₁, m₁)> =[ c ]=> <(s₁', m₁', os₁)> →
    <(s₂, m₂)> =[ c ]=> <(s₂', m₂', os₂)> →
    os₁ = os₂.
```

## CF 보안은 만족하지만 CCT 보안은 만족하지 않는 프로그램의 예
%%%
tag := "SpecCT-lab97"
number := false
%%%

`W`와 `V`가 비밀 변수라고 가정하면, 다음 프로그램은 분기를 전혀 하지 않으므로 자명하게 CF 관점에서 안전합니다. 하지만 CCT 관점에서는 안전하지 않습니다.

```coq (links := 15)
Definition cct_insecure_load :=
   <{{ V <- AP[W] }}> .
```

아래에서 이를 증명합니다. 먼저 이 장에서 이런 예제에 사용할, 변수와 배열에 대한 레이블 맵을 정의합니다.

```coq (links := 16)
Definition LXYZpub : label_map :=
  (X!-> public; Y!-> public; Z!-> public; __ !-> secret).

Definition LAPpub : label_map :=
  (AP!-> public; __ !-> secret).
```

다음은 앞 장들에 있던 것과 비슷한 보조 보조정리 몇 개입니다.

```coq (links := 17)
Lemma LXYZpub_public : ∀ x,
  LXYZpub x = public → x = X ∨ x = Y ∨ x = Z.
Proof.
  unfold LXYZpub. intros x Hxyz.
  destruct (String.eqb_spec x X); auto.
  rewrite t_update_neq in Hxyz; auto.
  destruct (String.eqb_spec x Y); auto.
  rewrite t_update_neq in Hxyz; auto.
  destruct (String.eqb_spec x Z); auto.
  rewrite t_update_neq in Hxyz; auto.
  rewrite t_apply_empty in Hxyz. discriminate.
Qed.

Lemma LAPpub_public : ∀ a, LAPpub a = public → a = AP.
Proof.
  unfold LAPpub. intros a Ha.
  destruct (String.eqb_spec a AP); auto.
  rewrite t_update_neq in Ha; auto. discriminate Ha.
Qed.

Lemma LXYZpubXYZ : ∀ x,
  x = X ∨ x = Y ∨ x = Z → LXYZpub x = public.
Proof.
  intros x Hx.
  destruct Hx as [HX | HYZ]; subst.
  - reflexivity.
  - destruct HYZ as [HY | HZ]; subst; reflexivity.
Qed.
```

마지막으로, 서로 다른 `W` 값이 서로 다른 `OALoad` 관측을 만들어 내므로 `cct_insecure_load`가 CCT 관점에서 안전하지 않다는 것을 의미론적으로 증명할 수 있습니다.

```coq (links := 18)
Example cct_insecure_load_is_not_cct_secure :
  ¬ (cct_secure LXYZpub LAPpub cct_insecure_load).
Proof.
  unfold cct_secure, cct_insecure_load; intros CTSEC.
  remember (W !-> 1; __ !-> 0) as s₁.
  remember (W !-> 2; __ !-> 0) as s₂.
  remember (AP !-> [1;2;3]; __ !-> []) as m.
  specialize (CTSEC s₁ s₂ m m).

  assert (Contra: [OALoad AP 1] = [OALoad AP 2]).
  { eapply CTSEC; subst.
    (* 공개 변수가 동치임 *)
    - apply pub_equiv_update_secret; auto.
      apply pub_equiv_refl.
    (* 공개 배열이 동치임 *)
    - apply pub_equiv_refl.
    - eapply CTE_ALoad; simpl; auto.
    - eapply CTE_ALoad; simpl; auto. }

  discriminate.
Qed.
```

### 연습문제: 별 2개, 표준 (cct\_insecure\_store\_is\_not\_cct\_secure)
%%%
tag := "SpecCT-lab98"
number := false
%%%

쓰기가 비밀 배열에 이루어지는데도 다음 프로그램 역시 CCT 관점에서 안전하지 않음을 보이세요.

```coq (links := 19)
Definition cct_insecure_store :=
   <{{ AS[W] <- 42 }}> .

Example cct_insecure_store_is_not_cct_secure :
  ¬ (cct_secure LXYZpub LAPpub cct_insecure_store).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 암호학적 상수 시간 프로그래밍을 위한 타입 시스템
%%%
tag := "SpecCT-lab99"
number := false
%%%

우리의 CCT 타입 시스템에서 상수 시간 조건식의 결과에 붙는 레이블은 관련된 세 식의 레이블을 단순히 결합(join)한 것입니다.

```
L ⊢ be ∈ l   L ⊢ e₁ ∈ l₁    L ⊢ e₂ ∈ l₂
---------------------------------------  (T_CTIf)
  L ⊢ be?e₁:e₂ ∈ join l (join l₁ l₂)
```

다른 식에 대한 규칙은 표준적이며, 앞서 리팩터링한 덕분에 개수도 훨씬 적습니다.

```
--------------  (T_Num)
L ⊢ n ∈ public
```

```
-------------  (T_Id)
L ⊢ X ∈ (L X)
```

```
 L ⊢ e₁ ∈ l₁      L ⊢ e₂ ∈ l₂
-------------------------------  (T_Bin)
L ⊢ (e₁ `op` e₂) ∈ (join l₁ l₂)
```

아래 형식화에서 사용할 몇 가지 정의를 다시 {ref "StaticIFC"}[StaticIFC]에서 가져옵니다.

```coq (links := 20)
Definition join (l₁ l₂ : label) : label :=
  match l₁ with
  | public ⇒ l₂
  | secret ⇒ secret
  end.

Lemma join_public : ∀ {l₁ l₂},
  join l₁ l₂ = public → l₁ = public ∧ l₂ = public.
Proof. intros [|] [|] H; try discriminate H; auto. Qed.

Lemma join_public_l : ∀ {l},
  join public l = l.
Proof. reflexivity. Qed.

Definition can_flow (l₁ l₂ : label) : bool :=
  match l₁, l₂ with
  | secret, public ⇒ false
  | _, _ ⇒ true
  end.

Lemma can_flow_secret_l : ∀ {l},
  can_flow secret l = true → l = secret.
Proof.
  intros l H. destruct l.
  - discriminate H.
  - reflexivity.
Qed.

Lemma can_flow_true_iff : ∀ {l₁ l₂},
  can_flow l₁ l₂ = true ↔ l₁ = public ∨ l₂ = secret.
Proof.
  intros l₁ l₂. split.
  - intros H. destruct l₁.
    + left. reflexivity.
    + right. destruct l₂.
      × discriminate H.
      × reflexivity.
  - intros [H | H]; subst.
    + reflexivity.
    + destruct l₁; reflexivity.
Qed.
```

형식적으로 레이블 할당 판단은 다음과 같습니다.

```coq (links := 21)
Reserved Notation "L '⊢' a ∈ l" (at level 40).

Inductive exp_has_label (L:label_map) : exp → label → Prop :=
  | T_Num : ∀ n,
       L ⊢ (ANum n) \in public
  | T_Id : ∀ X,
       L ⊢ (AId X) \in (L X)
  | T_Bin : ∀ op e₁ l₁ e₂ l₂,
       L ⊢ e₁ \in l₁ →
       L ⊢ e₂ \in l₂ →
       L ⊢ (ABin op e₁ e₂) \in (join l₁ l₂)
  | T_CTIf : ∀ be l e₁ l₁ e₂ l₂,
       L ⊢ be \in l →
       L ⊢ e₁ \in l₁ →
       L ⊢ e₂ \in l₂ →
       L ⊢ <{ be ? e₁ : e₂ }> \in (join l (join l₁ l₂))

where "L '⊢' e '∈' l" := (exp_has_label L e l).

Hint Constructors exp_has_label : core.
```

리팩터링 덕분에 식에 대한 비간섭성 정리는 하나만 있으면 됩니다.

```coq (links := 22)
Theorem noninterferent_exp : ∀ {L s₁ s₂ e},
  pub_equiv L s₁ s₂ →
  L ⊢ e \in public →
  eval s₁ e = eval s₂ e.
Proof.
  intros L s₁ s₂ e Heq Ht. remember public as l.
  generalize dependent Heql.
  induction Ht; simpl; intros.
  - reflexivity.
  - eapply Heq; auto.
  - eapply join_public in Heql.
    destruct Heql as [HP₁ HP₂]. subst.
    rewrite IHHt1, IHHt2; reflexivity.
  - eapply join_public in Heql.
    destruct Heql as [HP HP']. subst.
    eapply join_public in HP'.
    destruct HP' as [HP₁ HP₂]. subst.
    rewrite IHHt1, IHHt2, IHHt3; reflexivity.
Qed.
```

명령에 대한 규칙은 새로 추가된 `CCT_ALoad`와 `CCT_AStore`를 제외하면 모두 ({ref "StaticIFC"}[StaticIFC]의) `cf_well_typed`와 같습니다.

```
-----------------  (CCT_Skip)
L ;; LA ⊢ct- skip
```

```
L ⊢ e ∈ l    can_flow l (L X) = true
------------------------------------  (CCT_Asgn)
        L ;; LA ⊢ct- X := e
```

```
L ;; LA ⊢ct- c₁    L ;; LA ⊢ct- c₂
----------------------------------  (CCT_Seq)
        L ;; LA ⊢ct- c₁;c₂
```

```
L ⊢ be ∈ public    L ;; LA ⊢ct- c₁    L ;; LA ⊢ct- c₂
-----------------------------------------------------  (CCT_If)
       L ;; LA ⊢ct- if be then c₁ else c₂ end
```

```
L ⊢ be ∈ public    L ;; LA ⊢ct- c
---------------------------------  (CCT_While)
 L ;; LA ⊢ct- while be do c end
```

```
L ⊢ i ∈ public   can_flow (LA a) (L x) = true
---------------------------------------------  (CCT_ALoad)
           L ;; LA ⊢ct- x <- a[i]
```

```
L ⊢ i ∈ public   L ⊢ e ∈ l   can_flow l (LA a) = true
-----------------------------------------------------  (CCT_AStore)
               L ;; LA ⊢ct- a[i] <- e
```

형식적으로는 다음과 같습니다.

```coq (links := 23)
Reserved Notation "L ';;' LA '⊢ct-' c" (at level 40).

Inductive cct_well_typed (L LA:label_map) : com → Prop :=
  | CCT_Skip :
      L ;; LA ⊢ct- <{{ skip }}>
  | CCT_Asgn : ∀ X e l,
      L ⊢ e \in l →
      can_flow l (L X) = true →
      L ;; LA ⊢ct- <{{ X := e }}>
  | CCT_Seq : ∀ c₁ c₂,
      L ;; LA ⊢ct- c₁ →
      L ;; LA ⊢ct- c₂ →
      L ;; LA ⊢ct- <{{ c₁ ; c₂ }}>
  | CCT_If : ∀ b c₁ c₂,
      L ⊢ b \in public →
      L ;; LA ⊢ct- c₁ →
      L ;; LA ⊢ct- c₂ →
      L ;; LA ⊢ct- <{{ if b then c₁ else c₂ end }}>
  | CCT_While : ∀ b c₁,
      L ⊢ b \in public →
      L ;; LA ⊢ct- c₁ →
      L ;; LA ⊢ct- <{{ while b do c₁ end }}>
  | CCT_ALoad : ∀ x a i,
      L ⊢ i \in public →
      can_flow (LA a) (L x) = true →
      L ;; LA ⊢ct- <{{ x <- a[i] }}>
  | CCT_AStore : ∀ a i e l,
      L ⊢ i \in public →
      L ⊢ e \in l →
      can_flow l (LA a) = true →
      L ;; LA ⊢ct- <{{ a[i] <- e }}>

where "L ;; LA '⊢ct-' c" := (cct_well_typed L LA c).

Hint Constructors cct_well_typed : core.
```

## CCT 타입 검사기
%%%
tag := "SpecCT-lab100"
number := false
%%%

{ref "StaticIFC"}[StaticIFC]의 방법을 따라, 위의 CCT 타입 시스템에 대한 타입 검사기도 정의합니다. 식에 레이블을 붙이는 것은 간단합니다.

```coq (links := 24)
Fixpoint label_of_exp (L:label_map) (e:exp) : label :=
  match e with
  | ANum n ⇒ public
  | AId X ⇒ L X
  | ABin _ e₁ e₂ ⇒  join (label_of_exp L e₁) (label_of_exp L e₂)
  | <{ be ? e₁ : e₂ }> ⇒ join (label_of_exp L be)
                               (join (label_of_exp L e₁)
                                     (label_of_exp L e₂))
  end.

Lemma label_of_exp_sound : ∀ L e,
  L ⊢ e \in label_of_exp L e.
Proof.
  intros L e. induction e; constructor; eauto. Qed.

Lemma label_of_exp_unique : ∀ L e l,
  L ⊢ e \in l →
  l = label_of_exp L e.
Proof.
  intros L e l H.
  induction H; simpl in *; subst; auto.
Qed.
```

명령에서 새로 추가된 경우는 두 배열 연산뿐인데, 이 경우에는 인덱스 식이 공개인지, 그리고 값이 배열의 레이블 `LA` `a`에 대해 올바르게 흐르는지를 검사합니다.

```coq (links := 25)
Fixpoint cct_typechecker (L LA:label_map) (c:com) : bool :=
  match c with
  | <{{ skip }}> ⇒ true
  | <{{ X := e }}> ⇒ can_flow (label_of_exp L e) (L X)
  | <{{ c₁ ; c₂ }}> ⇒ cct_typechecker L LA c₁ && cct_typechecker L LA c₂
  | <{{ if b then c₁ else c₂ end }}> ⇒
      (label_of_exp L b =? public) &&
      cct_typechecker L LA c₁ && cct_typechecker L LA c₂
  | <{{ while b do c₁ end }}> ⇒
      (label_of_exp L b =? public) && cct_typechecker L LA c₁
  | <{{ X <- a[i] }}> ⇒ (label_of_exp L i =? public) &&
                           can_flow (LA a) (L X)
  | <{{ a[i] <- e }}> ⇒ (label_of_exp L i =? public) &&
                         can_flow (label_of_exp L e) (LA a)
  end.

Theorem cct_typechecker_sound : ∀ L LA c,
  cct_typechecker L LA c = true →
  L ;; LA ⊢ct- c.
Proof.
  intros L LA c. induction c; simpl in *; econstructor;
    try rewrite andb_true_iff in *; try tauto;
    eauto using label_of_exp_sound.
  - destruct H as [H₁ H₂].
    rewrite andb_true_iff in H₁; try tauto.
    destruct H₁ as [H₁₁ H₁₂]. apply label_eqb_eq in H₁₁.
    rewrite <- H₁₁. apply label_of_exp_sound.
  - destruct H as [H₁ H₂]. rewrite andb_true_iff in H₁; tauto.
  - destruct H as [H₁ H₂]. apply label_eqb_eq in H₁.
    rewrite <- H₁. apply label_of_exp_sound.
  - destruct H as [H₁ H₂]. apply label_eqb_eq in H₁.
    rewrite <- H₁. eapply label_of_exp_sound.
  - destruct H as [H₁ H₂]. apply label_eqb_eq in H₁.
    rewrite <- H₁. eapply label_of_exp_sound.
  - destruct H as [H₁ H₂]. auto.
Qed.

Theorem cct_typechecker_complete : ∀ L LA c,
  cct_typechecker L LA c = false →
  ¬ (L ;; LA ⊢ct- c).
Proof.
  intros L LA c H Hc. induction Hc; simpl in *;
    try rewrite andb_false_iff in *;
    try tauto; try congruence.
  - apply label_of_exp_unique in H₀.
    subst. congruence.
  - destruct H; eauto. rewrite andb_false_iff in H.
    destruct H; eauto. rewrite label_eqb_neq in H.
    apply label_of_exp_unique in H₀. congruence.
  - destruct H; eauto. rewrite label_eqb_neq in H.
    apply label_of_exp_unique in H₀. congruence.
  - destruct H; eauto; try congruence.
    rewrite label_eqb_neq in H.
    apply label_of_exp_unique in H₀. congruence.
  - destruct H; eauto.
    + rewrite label_eqb_neq in H.
      apply label_of_exp_unique in H₀. congruence.
    + apply label_of_exp_unique in H₁.
      subst. congruence.
Qed.
```

마지막으로, 타입 검사기를 사용하여 위의 `cct_insecure_load`와 `cct_insecure_store` 예제가 타입이 잘못되었음을 보입니다.

```coq (links := 26)
Print LXYZpub. (*
= (X!-> public; Y!-> public; Z!-> public; __ !-> secret)
*)
Print cct_insecure_load. (*
= <{{ V <- AP[W] }}>
*)
Print cct_insecure_store. (*
= <{{ AS[W] <- 42 }}>
*)

Theorem cct_insecure_load_ill_typed :
  ~(LXYZpub ;; LAPpub ⊢ct- cct_insecure_load).
Proof. apply cct_typechecker_complete. reflexivity. Qed.

Theorem cct_insecure_store_ill_typed :
  ~(LXYZpub ;; LAPpub ⊢ct- cct_insecure_store).
Proof. apply cct_typechecker_complete. reflexivity. Qed.
```

## 비간섭성 보조정리
%%%
tag := "SpecCT-lab101"
number := false
%%%

우리 타입 시스템의 보안을 증명하기 위해, 먼저 이 타입 시스템이 비간섭성을 보장한다는 것을 보입니다. 비밀에 따른 분기가 완전히 금지되어 있으므로 그리 어렵지 않습니다.

```coq (links := 27)
Lemma cct_well_typed_noninterferent :
  ∀ L LA c s₁ s₂ m₁ m₂ s₁' s₂' m₁' m₂' os₁ os₂,
  L ;; LA ⊢ct- c →
  pub_equiv L s₁ s₂ →
  pub_equiv LA m₁ m₂ →
  <(s₁, m₁)> =[ c ]=> <(s₁', m₁', os₁)> →
  <(s₂, m₂)> =[ c ]=> <(s₂', m₂', os₂)> →
  pub_equiv L s₁' s₂' ∧ pub_equiv LA m₁' m₂'.
Proof.
  intros L LA c s₁ s₂ m₁ m₂ s₁' s₂' m₁' m₂' os₁ os₂
    Hwt Heq Haeq Heval1 Heval2.
  generalize dependent s₂'. generalize dependent s₂.
  generalize dependent m₂'. generalize dependent m₂.
  generalize dependent os₂.
  induction Heval1;
    intros os₂' m₂ Haeq m₂' s₂ Heq s₂' Heval2;
    inversion Heval2; inversion Hwt; subst.
  (* 대부분의 경우는 cf_well_typed와 비슷함 *)
  - split; auto.
  - split; auto. destruct l.
    + rewrite (noninterferent_exp Heq H₁₀).
      eapply pub_equiv_update_public; auto.
    + apply can_flow_secret_l in H₁₁.
      eapply pub_equiv_update_secret; auto.
  - edestruct IHHeval1_2; eauto.
    + eapply IHHeval1_1; eauto.
    + eapply IHHeval1_1; eauto.
  - eapply IHHeval1; eauto.
    + subst c. destruct (eval s be); simpl; auto.
    + subst c c₄.
      rewrite (noninterferent_exp Heq H₁₁); eauto.
  - eapply IHHeval1; eauto.
  - (* 새 경우: ALoad *)
    split; eauto.
    erewrite noninterferent_exp; eauto.
    destruct (LA a) eqn:LAa.
    + eapply pub_equiv_update_public; auto.
      eapply Haeq in LAa. rewrite LAa. reflexivity.
    + apply can_flow_secret_l in H₁₅.
      eapply pub_equiv_update_secret; auto.
  - (* 새 경우: AStore *)
    split; eauto.
    destruct (LA a) eqn:LAa; simpl in ×.
    + eapply Haeq in LAa. rewrite LAa.
      destruct l; [|discriminate].
      eapply pub_equiv_update_public; auto.
      repeat erewrite (noninterferent_exp Heq); auto.
    + eapply pub_equiv_update_secret; auto.
Qed.
```

위 증명은 `cf_well_typed_noninterferent`를 거의 그대로 따르며, 배열 연산에 대한 경우가 추가되어 있습니다. 배열 저장의 경우에는 메모리가 계속 공개 동치임을 보입니다.

## 정리: 타이핑에 의한 암호학적 상수 시간 보안
%%%
tag := "SpecCT-lab102"
number := false
%%%

```coq (links := 28)
Print cct_secure. (*
= fun L LA c ⇒
    ∀ s1 s2 m1 m2 s1' s2' m1' m2' os1 os2,
      pub_equiv L s1 s2 →
      pub_equiv LA m1 m2 →
      <(s1, m1)> =[ c ]=> <(s1', m1', os1)> →
      <(s2, m2)> =[ c ]=> <(s2', m2', os2)> →
      os1 = os2.
*)

Theorem cct_well_typed_secure : ∀ L LA c,
  L ;; LA ⊢ct- c →
  cct_secure L LA c.
Proof.
  unfold cct_secure.
  intros L LA c Hwt s₁ s₂ m₁ m₂ s₁' s₂' m₁' m₂' os₁ os₂
    Heq Haeq Heval1 Heval2.
  generalize dependent s₂'. generalize dependent s₂.
  generalize dependent m₂'. generalize dependent m₂.
  generalize dependent os₂.
  induction Heval1; intros os₂' a₂ Haeq a₂' s₂ Heq s₂' Heval2;
    inversion Heval2; inversion Hwt; subst.
  - reflexivity.
  - reflexivity.
  - erewrite IHHeval1_2; [erewrite IHHeval1_1 | | | |];
      try reflexivity; try eassumption.
    + eapply cct_well_typed_noninterferent with (c:=c₁); eauto.
    + eapply cct_well_typed_noninterferent with (c:=c₁); eauto.
  - rewrite (noninterferent_exp Heq H₁₁).
    f_equal; auto. eapply IHHeval1; eauto.
    + subst c. destruct (eval s be); simpl; auto.
    + subst c c₄.
      rewrite (noninterferent_exp Heq H₁₁); eauto.
  - eapply IHHeval1; eauto.
  - (* 새 경우: ALoad *)
    f_equal. f_equal. eapply noninterferent_exp; eassumption.
  - (* 새 경우: AStore *)
    f_equal. f_equal. eapply noninterferent_exp; eassumption.
Qed.
```

대부분의 증명 경우는 {ref "StaticIFC"}[StaticIFC]에 있는 `cf_well_typed`의 보안 증명과 비슷합니다. 특히 두 증명 모두 순차 경우를 증명할 때 `noninterference`를 사용합니다.

여기서 새로 생긴 경우는 배열 연산에 대한 것뿐이며, CCT 타입 시스템이 배열 인덱스가 공개일 것을 요구하므로 이 경우들은 `noninterferent_exp`로부터 바로 따라 나옵니다.

그러니까 CCT 보안을 위해 우리가 한 모든 것, 즉 계측된 의미론, 타입 시스템, 그리고 그 보안 증명은 그 자체로도 단순했던 CF 보안 작업을 단순하고 자연스럽게 확장한 것일 뿐입니다.

그런데도 이 단순한 타입 시스템은 실제로 널리 쓰이는 CCT 프로그래밍 규율을 형식화해 줍니다.

이 장의 타입 시스템은 고신뢰 암호학을 위한 언어인 Jasmin {anchorRef "Bib-Jasmin"}[\[Jasmin\]]이 구현한 상수 시간 검사기 {anchorRef "Bib-Shivakumar-et_al_2022"}[\[Shivakumar et al 2022\]]를 단순화한 버전으로 볼 수도 있습니다. 그곳에서도 분기 조건과 배열 인덱스는 공개여야 하고, 연산자에는 인자들의 레이블을 결합한 레이블이 붙습니다. 가장 큰 차이는 Jasmin의 타입 시스템이 _흐름 민감_(flow-sensitive)하다는 점입니다. 즉 변수에 고정된 레이블이 있는 것이 아니라, 대입이 일어날 때마다 대입되는 변수의 레이블이 대입되는 식의 레이블로 바뀝니다. Jasmin의 타입 시스템은 이 밖에도 기밀 해제, 레이블 추론, 함수를 지원합니다. 또한 이 타입 시스템에는 SLH로 수동 강화한 코드에 대해 추측 상수 시간을 강제하는 변형 {anchorRef "Bib-Shivakumar-et_al_2023b"}[\[Shivakumar et al 2023b\]]도 있는데, 이 성질은 이 장 뒷부분에서 SLH로 자동 강화한 코드에 대해 살펴볼 것입니다.

## 연습문제: CCT 위반 고치기
%%%
tag := "SpecCT-lab103"
number := false
%%%

타입 검사기는 CCT 위반을 _탐지_하지만, 많은 경우 안전하지 않은 프로그램을 _고칠_ 수도 있습니다. 상수 시간 조건식 `be` `?` `e₁` `:` `e₂`를 사용하면 비밀에 의존하는 제어 흐름과 메모리 접근을 비밀에 의존하는 _데이터 흐름_으로 바꿀 수 있는데, 데이터 흐름은 관측을 전혀 만들어 내지 않습니다.

먼저 비밀 변수 `W`에 따라 분기하는 다음 프로그램을 생각해 봅시다.

```coq (links := 29)
Definition cct_insecure_branch : com :=
  <{{ if W = 0 then V := 42 else skip end }}>.
```

이 프로그램은 CCT 관점에서 안전하지 않습니다. 분기를 하는 순간 `OBranch` 관측을 통해 비밀 조건 `W` `=` `0`이 공격자에게 바로 누출되기 때문입니다. 그에 따라 타입 검사기도 이 프로그램을 거부합니다.

```coq (links := 30)
Theorem cct_insecure_branch_ill_typed :
  ~(LXYZpub ;; LAPpub ⊢ct- cct_insecure_branch).
Proof. apply cct_typechecker_complete. reflexivity. Qed.
```

### 연습문제: 별 3개, 표준 (fixing\_cct\_insecure\_branch)
%%%
tag := "SpecCT-lab104"
number := false
%%%

이 프로그램을 고치세요. 즉 비밀에 따라 분기하는 대신 `V`에 상수 시간 조건식을 대입하는, 기능적으로 동치인 프로그램을 정의하세요.

```coq (links := 31)
Definition cct_fixed_branch : com
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
```

여러분의 프로그램이 타입 검사기를 통과함을 보이세요.

```coq (links := 32)
Lemma cct_fixed_branch_well_typed :
  cct_typechecker LXYZpub LAPpub cct_fixed_branch = true.
Proof.
  (* 여기를 채우세요 *) Admitted.
```

그러면 타입 검사기의 건전성과 우리의 보안 정리로부터 보안은 공짜로 따라 나옵니다.

```coq (links := 33)
Corollary cct_fixed_branch_secure :
  cct_secure LXYZpub LAPpub cct_fixed_branch.
Proof.
  apply cct_well_typed_secure. apply cct_typechecker_sound.
  apply cct_fixed_branch_well_typed.
Qed.
```

또한 여러분의 프로그램이 안전하지 않은 원래 프로그램과 기능적으로 동치임을, 즉 같은 최종 상태와 메모리에 도달함을 증명하세요(두 프로그램 사이에서 다를 수 있는 것은 관측뿐입니다).

```coq (links := 34)
Lemma cct_fixed_branch_equiv : ∀ s m s' m' os,
  <(s, m)> =[ cct_insecure_branch ]=> <(s', m', os)> →
  ∃ os', <(s, m)> =[ cct_fixed_branch ]=> <(s', m', os')>.
Proof.
  (* 여기를 채우세요 *) Admitted.
```

이 두 성질을 _함께_ 갖추어야만 여러분의 프로그램이 올바르게 고친 것임이 보장되므로, 이 연습문제의 점수를 받으려면 둘 다 필요하다는 점에 유의하세요.

```coq (links := 35)
Lemma cct_fixed_branch_spec :
  cct_typechecker LXYZpub LAPpub cct_fixed_branch = true ∧
  (∀ s m s' m' os,
    <(s, m)> =[ cct_insecure_branch ]=> <(s', m', os)> →
    ∃ os', <(s, m)> =[ cct_fixed_branch ]=> <(s', m', os')>).
Proof.
  split.
  - apply cct_fixed_branch_well_typed.
  - apply cct_fixed_branch_equiv.
Qed.
☐
```

### 연습문제: 별 4개, 고급 (fixing\_cct\_insecure\_load)
%%%
tag := "SpecCT-lab105"
number := false
%%%

`cct_insecure_load`를 떠올려 봅시다. 이 프로그램은 공개 배열 `AP`에서 _비밀_ 인덱스 `W`로 로드하므로 `OALoad` 관측을 통해 인덱스를 누출합니다.

```coq
Print cct_insecure_load. (*
= <{{ V <- AP[W] }}>
*)
```

이 프로그램도 고칠 수 있는데, 공개 인덱스를 사용해 배열의 _모든_ 위치에서 로드한 다음 상수 시간 조건식으로 올바른 값을 골라내면 됩니다.

`cct_insecure_load`를 고친 버전을 정의하세요. 단순하게 하기 위해 배열 `AP`의 크기가 2라고, 즉 비밀 인덱스 `W`가 0 또는 1이라고 가정합니다. 우리의 식은 배열을 읽을 수 없으므로, 배열 로드의 결과를 담아 둘 임시 변수로 공개 변수 `X`와 `Y`를 사용하세요.

```coq (links := 36)
Definition cct_fixed_load : com
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
```

여러분의 프로그램이 타입 검사기를 통과함을 보이세요.

```coq (links := 37)
Lemma cct_fixed_load_well_typed :
  cct_typechecker LXYZpub LAPpub cct_fixed_load = true.
Proof.
  (* 여기를 채우세요 *) Admitted.
```

마지막으로, 배열 `AP`가 실제로 원소를 정확히 두 개 가진다면 여러분의 프로그램이 `cct_insecure_load`와 같은 `V` 값을 계산함을 증명하세요. 여러분의 프로그램은 임시 변수 `X`와 `Y`를 바꾸어도 되고 다른 관측을 만들어 내도 되지만, 배열 메모리는 바꾸지 않고 그대로 두어야 합니다.

힌트:

* 먼저 `cct_insecure_load`의 평가를 역전(inversion)하세요. 그러면 무엇보다도 비밀 인덱스 `s` `W`가 배열의 범위 안에 있다는 것을 알 수 있습니다.

* 구체적인 변수에 대한 상태 조회와 갱신을 계산하려면 `unfold` `t_update`에 이어 `simpl`를 사용하면 됩니다.

* 마지막으로 비밀 인덱스 `s` `W`의 가능한 값에 대해 경우 분석을 하세요. 이 값은 범위 안에 있으므로 `0` 아니면 `1`뿐입니다.

```coq (links := 38)
Lemma cct_fixed_load_correct : ∀ s m a₀ a₁ s' os,
  m AP = [a₀; a₁] →
  <(s, m)> =[ cct_insecure_load ]=> <(s', m, os)> →
  ∃ s'' os',
    <(s, m)> =[ cct_fixed_load ]=> <(s'', m, os')> ∧
    s'' V = s' V.
Proof.
  (* 여기를 채우세요 *) Admitted.
```

이번에도 위의 두 성질을 함께 갖추어야만 여러분의 프로그램이 올바르게 고친 것임이 보장되어 점수를 받을 수 있습니다.

```coq (links := 39)
Lemma cct_fixed_load_spec :
  cct_typechecker LXYZpub LAPpub cct_fixed_load = true ∧
  (∀ s m a₀ a₁ s' os,
    m AP = [a₀; a₁] →
    <(s, m)> =[ cct_insecure_load ]=> <(s', m, os)> →
    ∃ s'' os',
      <(s, m)> =[ cct_fixed_load ]=> <(s'', m, os')> ∧
      s'' V = s' V).
Proof.
  split.
  - apply cct_fixed_load_well_typed.
  - apply cct_fixed_load_correct.
Qed.
☐
```

위 연습문제는 암호 구현에서 상수 시간 배열 조회의 기본 아이디어를 설명했습니다. 하지만 AES의 S-box처럼 큰 배열에서는 모든 항목을 훑는 것이 너무 느리기 때문에, 실제 구현에서는 (SIMD 명령어를 사용해) 훑는 작업을 벡터화하거나, 비밀을 인덱스로 하는 배열 접근을 아예 피합니다(예를 들어 비트슬라이스 방식이나 하드웨어 AES).

### 연습문제: 별 4개, 고급, 선택 (fixing\_cct\_insecure\_store)
%%%
tag := "SpecCT-lab106"
number := false
%%%

`cct_insecure_store`를 떠올려 봅시다. 이 프로그램은 비밀 배열 `AS`의 _비밀_ 인덱스 `W`에 저장하므로 `OAStore` 관측을 통해 인덱스를 누출합니다.

```coq
Print cct_insecure_store. (*
= <{{ AS[W] <- 42 }}>
*)
```

이 프로그램도 고칠 수 있지만, `cct_insecure_load`보다 조금 더 복잡합니다. 저장은 _다른_ 배열 셀을 바꾸지 않고 그대로 두어야 하고 우리의 식은 배열을 읽을 수 없으므로, 먼저 모든 셀을 임시 변수로 _로드_한 다음, 공개 인덱스를 사용해 _모든_ 셀에 다시 저장하되 (상수 시간 조건식으로 골라낸) 대상 셀에만 새 값을 씁니다. 비밀 배열 `AS`에서 로드하므로 임시 변수는 _비밀_ 변수여야 한다는 점에 유의하세요.

이렇게 고친 프로그램을 정의하세요. 이번에도 `AS`의 크기가 2라고 가정합니다. 임시 변수로는 비밀 변수 `U`와 `V`를 사용하면 됩니다.

```coq (links := 40)
Definition cct_fixed_store : com
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
```

여러분의 프로그램이 타입 검사기를 통과함을 보이세요.

```coq (links := 41)
Lemma cct_fixed_store_well_typed :
  cct_typechecker LXYZpub LAPpub cct_fixed_store = true.
Proof.
  (* 여기를 채우세요 *) Admitted.
```

마지막으로, `AS`가 원소를 정확히 두 개 가진다면 여러분의 프로그램이 `cct_insecure_store`와 같은 방식으로 배열 `AS`를 갱신함을 증명하세요. 이번에는 저장이 상태는 바꾸지 않고 메모리를 바꾸므로, (`cct_fixed_load`와 쌍대적으로) 배열 `AS`가 결국 같아지기만 하면 여러분의 프로그램은 임시 변수를 바꾸어도 되고 다른 관측을 만들어 내도 됩니다.

이 증명은 위의 `cct_fixed_load_correct` 증명과 매우 비슷하므로, 필요하면 그곳의 힌트를 참고하세요.

```coq (links := 42)
Lemma cct_fixed_store_correct : ∀ s m a₀ a₁ s' m' os,
  m AS = [a₀; a₁] →
  <(s, m)> =[ cct_insecure_store ]=> <(s', m', os)> →
  ∃ s'' m'' os',
    <(s, m)> =[ cct_fixed_store ]=> <(s'', m'', os')> ∧
    m'' AS = m' AS.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

비밀 인덱스에 저장하는 일은 암호 코드에서 그리 자주 나오지 않습니다. 그런 경우가 생기면 위 연습문제의 방법으로 고쳐서 인덱스 누출을 막을 수 있지만, 로드를 고치는 것보다도 비용이 더 큽니다.

## 연습문제: 나눗셈(상수 시간이 아닌 연산) 추가하기
%%%
tag := "SpecCT-lab107"
number := false
%%%

CCT 규율은 상수 시간이 아닌 연산에 비밀을 넘기는 것도 막습니다. 예를 들어 나눗셈은 흔히 두 피연산자의 값에 따라 걸리는 시간이 달라집니다. 종이 위에서 하는 긴 나눗셈과 마찬가지로 하드웨어는 몫을 한 자리씩 만들어 내므로, 몫의 자릿수가 많은 나눗셈일수록 보통 더 오래 걸립니다. 이 연습문제에서는 나눗셈을 위한 새 명령 `x` `:=` `e₁` `div` `e₂`를 추가하고, 그에 대응하는 평가 규칙과 타이핑 규칙을 추가한 다음, 보안 증명을 새 나눗셈 경우로 확장합니다.

```coq (links := 43)
Module Div.

Inductive com : Type :=
| Skip
| Asgn (x : string) (e : exp)
| Seq (c₁ c₂ : com)
| If (be : exp) (c₁ c₂ : com)
| While (be : exp) (c : com)
| ALoad (x : string) (a : string) (i : exp)
| AStore (a : string) (i : exp) (e : exp)
| Div (x: string) (e₁ e₂: exp). (* <--- 새로 추가 *)

Open Scope com_scope.
```

기존 명령에 대한 표기법은 이전과 같습니다.

```coq (links := 44)
Notation "'skip'"  :=
  Skip (in custom com at level 0) : com_scope.
Notation "x := y"  :=
  (Asgn x y)
    (in custom com at level 0, x constr at level 0,
      y custom com at level 85, no associativity) : com_scope.
Notation "x ; y" :=
  (Seq x y)
    (in custom com at level 90, right associativity) : com_scope.
Notation "'if' x 'then' y 'else' z 'end'" :=
  (If x y z)
    (in custom com at level 89, x custom com at level 99,
     y at level 99, z at level 99) : com_scope.
Notation "'while' x 'do' y 'end'" :=
  (While x y)
    (in custom com at level 89, x custom com at level 99, y at level 99) : com_scope.
Notation "x '<-' a '[' i ']'" := (ALoad x a i)
     (in custom com at level 0, x constr at level 0,
      a constr at level 0, i custom com at level 85,
      no associativity) : com_scope.
Notation "a '[' i ']'  '<-' e"  := (AStore a i e)
     (in custom com at level 0, a constr at level 0,
      i custom com at level 85, e custom com at level 85,
         no associativity) : com_scope.
```

나눗셈 표기법:

```coq (links := 45)
Notation "x := y 'div' z" := (* <--- 새로 추가 *)
  (Div x y z)
    (in custom com at level 0, x constr at level 0,
        y custom com at level 85, z custom com at level 85,
        no associativity) : com_scope.

Inductive observation : Type :=
| OBranch (b : bool)
| OALoad (a : string) (i : nat)
| OAStore (a : string) (i : nat)
| ODiv (n₁ n₂: nat). (* <--- 새로 추가 *)

Definition obs := list observation.
```

큰 걸음 연산 의미론에 `ODiv` 관측을 만들어 내는 새 규칙을 추가합니다.

```
             eval s e₁ = n₁     eval s e₂ = n₂
------------------------------------------------------------  (CTE_Div)
<(s,m)> =[x := e₁ div e₂]=> <(x!->(n₁/n2);s,m,[ODiv n₁ n₂])>
```

형식적으로는 다음과 같으며, 마지막 규칙만 새로 추가된 것입니다.

```coq (links := 46)
Reserved Notation
         "'<(' s , m ')>' '=[' c ']=>' '<(' s' , m' , os ')>'"
         (at level 40, c custom com at level 99,
          s constr, m constr, s' constr, m' constr at next level).

Inductive cteval : com → state → mem → state → mem → obs → Prop :=
  | CTE_Skip : ∀ s m,
      <(s , m)> =[ skip ]=> <(s, m, [])>
  | CTE_Asgn  : ∀ s m e n x,
      eval s e = n →
      <(s, m)> =[ x := e ]=> <(x !-> n; s, m, [])>
  | CTE_Seq : ∀ c₁ c₂ s m s' m' s'' m'' os₁ os₂,
      <(s, m)> =[ c₁ ]=> <(s', m', os₁)>  →
      <(s', m')> =[ c₂ ]=> <(s'', m'', os₂)> →
      <(s, m)>  =[ c₁ ; c₂ ]=> <(s'', m'', os₁++os₂)>
  | CTE_If : ∀ s m s' m' be c₁ c₂ os₁,
      let c := if not_zero (eval s be) then c₁ else c₂ in
      <(s, m)> =[ c ]=> <(s', m', os₁)> →
      <(s, m)> =[ if be then c₁ else c₂ end]=>
      <(s', m', [OBranch (not_zero (eval s be))] ++ os₁)>
  | CTE_While : ∀ b s m s' m' os c,
      <(s,m)> =[ if b then (c; while b do c end) else skip end ]=>
        <(s', m', os)> →
      <(s,m)> =[ while b do c end ]=> <(s', m', os)>
  | CTE_ALoad : ∀ s m x a ie i,
      eval s ie = i →
      i < length (m a) →
      <(s, m)> =[ x <- a[ie] ]=> <(x !-> (m a).[i]; s, m, [OALoad a i])>
  | CTE_AStore : ∀ s m a ie i e n,
      eval s e = n →
      eval s ie = i →
      i < length (m a) →
      <(s, m)> =[ a[ie] <- e ]=> <(s, a !-> (m a).[i <- n]; m, [OAStore a i])>
  | CTE_Div : ∀ s m e₁ n₁ e₂ n₂ x, (* <--- 새로 추가 *)
      eval s e₁ = n₁ →
      eval s e₂ = n₂ →
      <(s, m)> =[ x := e₁ div e₂  ]=> <(x !-> (n₁ / n₂)%nat; s, m, [ODiv n₁ n₂] )>

  where "<( s , m )> =[ c ]=> <( s' , m' , os )>" := (cteval c s m s' m' os).

Hint Constructors cteval : core.
```

### 연습문제: 별 1개, 표준 (cct\_well\_typed\_div)
%%%
tag := "SpecCT-lab108"
number := false
%%%

아래 `cct_well_typed`에 나눗셈에 대한 새 타이핑 규칙을 추가하세요. 여러분의 규칙은 비밀 나눗셈 피연산자가 관측을 통해 누출되는 것을 막아야 합니다.

```coq (links := 47)
Reserved Notation "L ';;' LA '⊢ct-' c" (at level 40).

Inductive cct_well_typed (L LA:label_map) : com → Prop :=
  | CCT_Skip :
      L ;; LA ⊢ct- <{{ skip }}>
  | CCT_Asgn : ∀ X e l,
      L ⊢ e \in l →
      can_flow l (L X) = true →
      L ;; LA ⊢ct- <{{ X := e }}>
  | CCT_Seq : ∀ c₁ c₂,
      L ;; LA ⊢ct- c₁ →
      L ;; LA ⊢ct- c₂ →
      L ;; LA ⊢ct- <{{ c₁ ; c₂ }}>
  | CCT_If : ∀ b c₁ c₂,
      L ⊢ b \in public →
      L ;; LA ⊢ct- c₁ →
      L ;; LA ⊢ct- c₂ →
      L ;; LA ⊢ct- <{{ if b then c₁ else c₂ end }}>
  | CCT_While : ∀ b c₁,
      L ⊢ b \in public →
      L ;; LA ⊢ct- c₁ →
      L ;; LA ⊢ct- <{{ while b do c₁ end }}>
  | CCT_ALoad : ∀ x a i,
      L ⊢ i \in public →
      can_flow (LA a) (L x) = true →
      L ;; LA ⊢ct- <{{ x <- a[i] }}>
  | CCT_AStore : ∀ a i e l,
      L ⊢ i \in public →
      L ⊢ e \in l →
      can_flow l (LA a) = true →
      L ;; LA ⊢ct- <{{ a[i] <- e }}>
(* 여기를 채우세요 *)
   (* <--- 여기에 새 타이핑 규칙을 추가하세요 *)
  where "L ;; LA '⊢ct-' c" := (cct_well_typed L LA c).
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_cct_well_typed_div : option (nat×string) := None.
☐
```

```coq (links := 48)
Hint Constructors cct_well_typed : core.
```

### 연습문제: 별 2개, 표준 (cct\_well\_typed\_div\_noninterferent)
%%%
tag := "SpecCT-lab109"
number := false
%%%

타이핑이 비간섭성을 함의한다는 증명을 `div` 경우로 확장하세요.

```coq (links := 49)
Theorem cct_well_typed_div_noninterferent :
  ∀ L LA c s₁ s₂ m₁ m₂ s₁' s₂' m₁' m₂' os₁ os₂,
  L ;; LA ⊢ct- c →
  pub_equiv L s₁ s₂ →
  pub_equiv LA m₁ m₂ →
  <(s₁, m₁)> =[ c ]=> <(s₁', m₁', os₁)> →
  <(s₂, m₂)> =[ c ]=> <(s₂', m₂', os₂)> →
  pub_equiv L s₁' s₂' ∧ pub_equiv LA m₁' m₂'.
Proof.
  intros L LA c s₁ s₂ m₁ m₂ s₁' s₂' m₁' m₂' os₁ os₂
    Hwt Heq Haeq Heval1 Heval2.
  generalize dependent s₂'. generalize dependent s₂.
  generalize dependent m₂'. generalize dependent m₂.
  generalize dependent os₂.
  induction Heval1;
    intros os₂' m₂ Haeq m₂' s₂ Heq s₂' Heval2;
    inversion Heval2; inversion Hwt; subst.
  - split; auto.
  - split; auto. destruct l.
    + rewrite (noninterferent_exp Heq H₁₀).
      eapply pub_equiv_update_public; auto.
    + apply can_flow_secret_l in H₁₁.
      eapply pub_equiv_update_secret; auto.
  - edestruct IHHeval1_2; eauto.
    + eapply IHHeval1_1; eauto.
    + eapply IHHeval1_1; eauto.
  - eapply IHHeval1; eauto.
    + subst c. destruct (eval s be); simpl; auto.
    + subst c c₄.
      rewrite (noninterferent_exp Heq H₁₁); eauto.
  - eapply IHHeval1; eauto.
  - split; eauto.
    erewrite noninterferent_exp; eauto.
    destruct (LA a) eqn:LAa.
    + eapply pub_equiv_update_public; auto.
      eapply Haeq in LAa. rewrite LAa. reflexivity.
    + apply can_flow_secret_l in H₁₅.
      eapply pub_equiv_update_secret; auto.
  - split; eauto.
    destruct (LA a) eqn:LAa; simpl in ×.
    + eapply Haeq in LAa. rewrite LAa.
      destruct l; [|discriminate].
      eapply pub_equiv_update_public; auto.
      repeat erewrite (noninterferent_exp Heq); auto.
    + eapply pub_equiv_update_secret; auto.
(* 여기를 채우세요 *) Admitted.
☐
```

새로운 명령 정의에 맞게 `cct_secure`를 다시 정의해야 합니다.

```coq (links := 50)
Definition cct_secure L LA c :=
  ∀ s₁ s₂ m₁ m₂ s₁' s₂' m₁' m₂' os₁ os₂,
    pub_equiv L s₁ s₂ →
    pub_equiv LA m₁ m₂ →
    <(s₁, m₁)> =[ c ]=> <(s₁', m₁', os₁)> →
    <(s₂, m₂)> =[ c ]=> <(s₂', m₂', os₂)> →
    os₁ = os₂.
```

### 연습문제: 별 2개, 표준 (cct\_well\_typed\_div\_secure)
%%%
tag := "SpecCT-lab110"
number := false
%%%

타입 시스템의 CCT 보안을 다시 증명하세요. 힌트: 이 증명이 쉽게 풀리지 않는다면, 돌아가서 여러분의 div 규칙을 고쳐야 할 수도 있습니다.

```coq (links := 51)
Theorem cct_well_typed_div_secure : ∀ L LA c,
  L ;; LA ⊢ct- c →
  cct_secure L LA c.
Proof.
  unfold cct_secure.
  intros L LA c Hwt s₁ s₂ m₁ m₂ s₁' s₂' m₁' m₂' os₁ os₂
    Heq Haeq Heval1 Heval2.
  generalize dependent s₂'. generalize dependent s₂.
  generalize dependent m₂'. generalize dependent m₂.
  generalize dependent os₂.
  induction Heval1; intros os₂' a₂ Haeq a₂' s₂ Heq s₂' Heval2;
    inversion Heval2; inversion Hwt; subst.
  - reflexivity.
  - reflexivity.
  - erewrite IHHeval1_2; [erewrite IHHeval1_1 | | | |];
      try reflexivity; try eassumption.
    + eapply cct_well_typed_div_noninterferent with (c:=c₁); eauto.
    + eapply cct_well_typed_div_noninterferent with (c:=c₁); eauto.
  - rewrite (noninterferent_exp Heq H₁₁).
    f_equal; auto. eapply IHHeval1; eauto.
    + subst c. destruct (eval s be); simpl; auto.
    + subst c c₄.
      rewrite (noninterferent_exp Heq H₁₁); eauto.
  - eapply IHHeval1; eauto.
  - f_equal. f_equal. eapply noninterferent_exp; eassumption.
  - f_equal. f_equal. eapply noninterferent_exp; eassumption.
  (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 52)
End Div.
```

# 추측 상수 시간
%%%
tag := "SpecCT-lab111"
file := "Speculative-constant-time"
number := false
%%%

이 장의 두 번째 부분은 Spectre Declassified 논문 {anchorRef "Bib-Shivakumar-et_al_2023a"}[\[Shivakumar et al 2023a\]]를 (예를 들어 기밀 해제를 빼는 등) 단순화한 형태로 따릅니다. 이 논문과 마찬가지로, 우리는 Spectre v1 {anchorRef "Bib-Kocher-et_al_2019"}[\[Kocher et al 2019\]]이라고 불리는 부류의 추측 실행 공격만 살펴봅니다.

## CCT 프로그램도 추측 실행에서는 안전하지 않을 수 있다
%%%
tag := "SpecCT-lab112"
number := false
%%%

아래 코드에 언급된 모든 변수와 배열(`X`, `Y`, `AP`)은 _공개_이므로 이 코드는 CCT 규율을 지키지만, 추측 실행에서는 안전하지 않습니다.

```coq (links := 53)
Definition spec_insecure_prog :=
  <{{ if Y < 3 then (* <- 이 검사는 Y >= 3일 때 추측 실패할 수 있음! *)
        X <- AP[Y]; (* <- 추측에 의한 범위 밖 접근이
                          공개 변수 X에 _비밀_을 로드함 *)
        if X ≤ 5   (* <- 추측 실행 중에 X를 누출함 *)
        then X := 5
        else skip end
      else skip end }}> .
```

공개 배열 `AP`의 크기는 `3`이고 범위 안에 있는지 검사하지만, 현대 프로세서는 `Y` `<` `3` 검사가 참일 것이라고 예측하고 `Y` `≥` `3`인 경우에도 then 분기를 실행하기 시작할 수 있습니다. 비밀 배열 `AS`도 있다고 가정하는데, 이 배열은 코드에 언급조차 되지 않지만 추측 실행에서는 그 내용이 여전히 누출될 수 있습니다.

```coq (links := 54)
Example spec_insecure_prog_is_ct_well_typed :
  LXYZpub ;; LAPpub ⊢ct- spec_insecure_prog.
Proof. apply cct_typechecker_sound. reflexivity. Qed.
```

다음은 이 예제를 좀 더 현실적으로 만든 버전입니다.

```coq (links := 55)
Definition spec_insecure_prog_2 :=
  <{{ X := 0;
      Y := 0;
      while Y < 3 do
        Z <- AP[Y];
        X := X + Z;
        Y := Y + 1
      end;
      if X ≤ 5 then X := 5 else skip end }}> .

Example spec_insecure_prog_2_is_ct_well_typed :
  LXYZpub ;; LAPpub ⊢ct- spec_insecure_prog_2.
Proof. apply cct_typechecker_sound. reflexivity. Qed.
```

이 프로그램에 언급된 모든 변수와 배열도 공개이므로 이 프로그램 역시 CCT 규율을 지키지만, 마찬가지로 추측 실행에서는 안전하지 않습니다.

이 장의 끝에서 이 현실적인 프로그램으로 돌아와 실제로 안전하지 않다는 것을 증명하겠습니다.

## 추측 의미론
%%%
tag := "SpecCT-lab113"
number := false
%%%

이런 Spectre v1 공격에 대한 보안을 추론하기 위해 추측 의미론을 도입합니다. 이 의미론은 위와 같은 CCT 관측(`OBranch`, `OALoad`, `OAStore`)을 사용하여 누출을 모델링합니다.

더 흥미로운 점은, 추측 실행을 모델링하기 위해 공격자가 제공하는 _지시_(direction)를 의미론에 추가한다는 것입니다. 이 지시가 추측 동작을 제어합니다.

```coq (links := 56)
Inductive direction :=
| DStep  (* 공격자가 올바른 분기를 선택함 *)
| DForce (* 공격자가 잘못된 분기를 택하도록 강제함 *)
| DLoad (a : string) (i : nat)   (* 추측에 의한 범위 밖(OOB) 배열 접근용 *)
| DStore (a : string) (i : nat). (* 공격자가 배열과 인덱스를 선택함 *)

Definition dirs := list direction.
```

이렇게 하면 컴파일러, 분기 예측기, 메모리 배치, 추측 윈도, 롤백 등 저수준의 세부 사항을 추상화한, 매우 고수준의 추측 모델을 얻게 됩니다. 이때 공격자의 능력을 과대 근사하는 방향으로 모델을 만듭니다.

이것은 Jasmin 언어가 사용하는 것과 같은 종류의 추측 모델입니다.

관측을 출력으로 내는 CCT 의미론과 비교하면, 이제는 지시를 평가 판단의 입력으로 추가하고, 추측 실패 비트 `b`도 추적합니다.

```
-----------------------------------  (Spec_Skip)
<(s,m,b,[])> =[skip]=> <(s,m,b,[])>
```

```
              eval s e = n
-----------------------------------------  (Spec_Asgn)
<(s,m,b,[])> =[x:=e]=> <(x!->n;s,m,b,[])>
```

```
        <(s,m,b,ds₁)> =[c₁]=> <(s',m',b',os₁)>
     <(s',m',b',ds₂)> =[c₂]=> <(s'',m'',b'',os₂)>
------------------------------------------------------  (Spec_Seq)
<(s,m,b,ds₁++ds₂)> =[c₁;c₂]=> <(s'',m'',b'',os₁++os₂)>
```

```
  <(s,m,b,ds)> =[ if be then (c; while be do c end)
          else skip end ]=> <(s',m',b',os)>
-----------------------------------------------------  (Spec_While)
<(s,m,b,ds)> =[ while be do c end ]=> <(s',m',b',os)>
```

공격자가 `DStep` 지시를 내리면 이전처럼 if의 올바른 분기를 실행합니다.

```
 let c := if not_zero (eval s be) then c₁ else c₂ in
       <(s,m,b,ds)> =[ c ]=> <(s',m',b',os₁)>
-----------------------------------------------------  (Spec_If)
<(s,m,b, DStep::ds)> =[ if be then c₁ else c₂ end ]=>
 <(s',m',b', [OBranch (not_zero (eval s be))]++os₁)>
```

공격자가 `DForce`를 내리면 if의 잘못된 분기를 실행합니다.

```
 let c := if not_zero (eval s be) then c₂ else c₁ in
     <(s,m,true,ds)> =[ c ]=> <(s',m',true,os₁)>
------------------------------------------------------  (Spec_If_F)
<(s,m,b, DForce::ds)> =[ if be then c₁ else c₂ end ]=>
<(s',m',true, [OBranch (not_zero (eval s be))]++os₁)>
```

이렇게 추측이 실패한 경우에는 `b`를 `true`로 설정하기도 합니다.

공격자가 `DStep`을 내리면 이전처럼 올바른 배열(`a`)의 올바른 인덱스(`i`)에서 로드합니다.

```
    eval s ie = i      i < length(m a)
------------------------------------------  (Spec_ALoad)
  <(s, m, b, [DStep])> =[ x <- a[ie] ]=>
<(x !-> (m a).[i]; s, m, b, [OALoad a i])>
```

이미 추측이 실패한 상태이고(`b=true`) 로드가 범위를 벗어나면, 공격자는 `DLoad` `a'` `i'`를 내릴 수도 있으며, 그러면 배열 `a'`의 위치 `i'`에서 로드합니다.

```
eval s ie = i   i >= length(m a)   i' < length(m a')
----------------------------------------------------  (Spec_ALoad_U)
  <(s, m, true, [DLoad a' i'])> =[ x <- a[ie] ]=>
  <(x !-> (m a').[i']; s, m, true, [OALoad a i])>
```

저장에 대한 규칙은 로드에 대한 규칙과 매우 비슷합니다.

```
eval s e = n    eval s ie = i    i < length(m a)
------------------------------------------------  (Spec_AStore)
     <(s, m, b, [DStep])> =[ a[ie] <- e ]=>
<(s, a !-> (m a).[i <- n]; m, b, [OAStore a i])>
```

```
            eval s e = n     eval s ie = i
         i >= length(m a)   i' < length(m a')
------------------------------------------------------  (Spec_AStore_U)
   <(s, m, true, [DStore a' i'])> =[ a[ie] <- e ]=>
<(s, a' !-> (m a').[i' <- n]; m, true, [OAStore a i])>
```

이 배열 접근 규칙은 더 낮은 수준에서 배열이 메모리에 실제로 어떻게 배치되는지를 추상화하면서도 공격자의 능력은 과대 근사합니다.

범위 밖 저장을 이용하면 공격자가 공개 배열에 비밀을 넣을 수 있으므로, 나중에는 범위 안의 공개 로드조차 비밀을 로드할 수 있게 됩니다.

```coq (links := 57)
Definition spec_insecure_store_then_load :=
  <{{ if Y < 2 then (* <- 이 검사는 Y >= 2일 때 추측 실패할 수 있음! *)
        AS[Y] <- W; (* <- 추측에 의한 범위 밖 저장이 비밀 W를
                          공개 배열 AP의 인덱스 0에 쓸 수 있음 *)
        X <- AP[0]; (* <- 그러면 이 범위 안의 공개 로드가
                          그 비밀을 X로 로드함 *)
        if X ≤ 5 then X := 5 else skip end (* <- 추측 실행 중에 X를 누출함 *)
      else skip end }}>.
```

형식적으로 추측 의미론의 정의는 다음과 같습니다.

```coq (links := 58)
Reserved Notation
  "'<(' s , m , b , ds ')>' '=[' c ']=>' '<(' s' , m' , bb , os ')>'"
  (at level 40, c custom com at level 99,
   s constr, m constr, s' constr, m' constr at next level).

Inductive spec_eval : com → state → mem → bool → dirs →
                             state → mem → bool → obs → Prop :=
  | Spec_Skip : ∀ s m b,
      <(s, m, b, [])> =[ skip ]=> <(s, m, b, [])>
  | Spec_Asgn  : ∀ s m b e n x,
      eval s e = n →
      <(s, m, b, [])> =[ x := e ]=> <(x !-> n; s, m, b, [])>
  | Spec_Seq : ∀ c₁ c₂ s m b s' m' b' s'' m'' b'' os₁ os₂ ds₁ ds₂,
      <(s, m, b, ds₁)> =[ c₁ ]=> <(s', m', b', os₁)>  →
      <(s', m', b', ds₂)> =[ c₂ ]=> <(s'', m'', b'', os₂)> →
      <(s, m, b, ds₁++ds₂)>  =[ c₁ ; c₂ ]=> <(s'', m'', b'', os₁++os₂)>
  | Spec_If : ∀ s m b s' m' b' be c₁ c₂ os₁ ds,
      let c := (if (not_zero (eval s be)) then c₁ else c₂) in
      <(s, m, b, ds)> =[ c ]=> <(s', m', b', os₁)> →
      <(s, m, b, DStep :: ds)> =[ if be then c₁ else c₂ end ]=>
      <(s', m', b', [OBranch (not_zero (eval s be))] ++ os₁)>
  | Spec_If_F : ∀ s m b s' m' be c₁ c₂ os₁ ds,
      let c := (if (not_zero (eval s be)) then c₂ else c₁) in
      (* ^- 분기가 뒤바뀜 *)
      <(s, m, true, ds)> =[ c ]=> <(s', m', true, os₁)> →
      <(s, m, b, DForce :: ds)> =[ if be then c₁ else c₂ end ]=>
      <(s', m', true, [OBranch (not_zero (eval s be))] ++ os₁)>
  | Spec_While : ∀ be s m b ds s' m' b' os c,
      <(s, m, b, ds)> =[ if be then (c; while be do c end) else skip end ]=>
      <(s', m', b', os)> →
      <(s, m, b, ds)> =[ while be do c end ]=> <(s', m', b', os)>
  | Spec_ALoad : ∀ s m b x a ie i,
      eval s ie = i →
      i < length (m a) →
      <(s, m, b, [DStep])> =[ x <- a[ie] ]=>
      <(x !-> (m a).[i]; s, m, b, [OALoad a i])>
  | Spec_ALoad_U : ∀ s m x a ie i a' i',
      eval s ie = i →
      i ≥ length (m a) →
      i' < length (m a') →
      <(s, m, true, [DLoad a' i'])> =[ x <- a[ie] ]=>
      <(x !-> (m a').[i']; s, m, true, [OALoad a i])>
  | Spec_AStore : ∀ s m b a ie i e n,
      eval s e = n →
      eval s ie = i →
      i < length (m a) →
      <(s, m, b, [DStep])> =[ a[ie] <- e ]=>
      <(s, a !-> (m a).[i <- n]; m, b, [OAStore a i])>
  | Spec_AStore_U : ∀ s m a ie i e n a' i',
      eval s e = n →
      eval s ie = i →
      i ≥ length (m a) →
      i' < length (m a') →
      <(s, m, true, [DStore a' i'])> =[ a[ie] <- e ]=>
      <(s, a' !-> (m a').[i' <- n]; m, true, [OAStore a i])>

  where "<( s , m , b , ds )> =[ c ]=> <( s' , m' , bb , os )>" :=
    (spec_eval c s m b ds s' m' bb os).

Hint Constructors spec_eval : core.
```

## 추측 의미론의 구조적 성질
%%%
tag := "SpecCT-lab114"
number := false
%%%

몸풀기로 추측 의미론의 몇 가지 구조적 성질을 형식화합니다.

### 연습문제: 별 1개, 표준 (speculation\_bit\_monotonic)
%%%
tag := "SpecCT-lab115"
number := false
%%%

앞서 말했듯이 우리의 추측 의미론은 매우 고수준이어서, 추측 실패를 탐지하고 롤백하는 일을 다룰 필요가 없습니다. 그래서 우리 의미론에서는 추측 실패 비트가 한번 true로 설정되면 계속 그대로 유지됩니다.

```coq (links := 59)
Lemma speculation_bit_monotonic :
  ∀ c s a b ds s' a' b' os,
  <(s, a, b, ds)> =[ c ]=> <(s', a', b', os)> →
  b = true →
  b' = true.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

반대로 추측 실패는 저절로 시작될 수 없습니다. 실행이 추측 실패 비트가 꺼진 상태로 시작했는데 켜진 상태로 끝났다면, 공격자가 `DForce` 지시를 넘겼어야 합니다.

```coq (links := 60)
Lemma speculation_needs_force :
  ∀ c s a b ds s' a' b' os,
  <(s, a, b, ds)> =[ c ]=> <(s', a', b', os)> →
  b = false →
  b' = true →
  In DForce ds.
Proof.
  intros c s a b ds s' a' b' os Heval Hb Hb'.
  induction Heval; subst; simpl; eauto; try discriminate.
  apply in_or_app. destruct b'; eauto.
Qed.
```

추측이 없다면, 즉 모든 지시가 `DStep`이고 추측 실패 플래그가 `false`로 시작한다면 `spec_eval`로부터 순차 실행을 되살릴 수 있습니다.

```coq (links := 61)
Definition seq_spec_eval (c :com) (s :state) (m :mem)
    (s' :state) (m' :mem) (os :obs) : Prop :=
  ∃ ds, (∀ d, In d ds → d = DStep) ∧
    <(s, m, false, ds)> =[ c ]=> <(s', m', false, os)>.
```

순차 실행에 대한 이 새로운 정의가 이전 정의, 즉 `cteval`과 동치임을 증명합니다.

```coq (links := 62)
Lemma cteval_equiv_seq_spec_eval : ∀ c s m s' m' os,
  seq_spec_eval c s m s' m' os ↔ <(s, m)> =[ c ]=> <(s', m', os)>.
Proof.
  intros c s m s' m' os. unfold seq_spec_eval. split; intros H.
  - (* -> *)
    destruct H as [ds [Hstep Heval]].
    induction Heval; try (now econstructor; eauto).
    + (* Spec_Seq *)
      eapply CTE_Seq.
      × eapply IHHeval1. intros d HdIn.
        assert (L: In d ds₁ ∨ In d ds₂) by (left; assumption).
        eapply in_or_app in L. eapply Hstep in L. assumption.
      × eapply IHHeval2. intros d HdIn.
        assert (L: In d ds₁ ∨ In d ds₂) by (right; assumption).
        eapply in_or_app in L. eapply Hstep in L. assumption.
    + (* Spec_If *)
      eapply CTE_If. destruct (eval s be) eqn:Eqbe.
      × eapply IHHeval. intros d HdIn.
        apply (in_cons DStep d) in HdIn.
        apply Hstep in HdIn. assumption.
      × eapply IHHeval. intros d HdIn.
        apply (in_cons DStep d) in HdIn.
        apply Hstep in HdIn. assumption.
    + (* Spec_IF_F; 모순 *)
      exfalso.
      assert (L: ~(DForce = DStep)) by discriminate.
      apply L. apply (Hstep DForce). apply in_eq.
    + (* Spec_ALoad_U; 모순 *)
      exfalso.
      assert (L: ~(DLoad a' i' = DStep)) by discriminate.
      apply L. apply (Hstep (DLoad a' i')). apply in_eq.
    + (* Spec_AStore_U; 모순 *)
      exfalso.
      assert (L: ~(DStore a' i' = DStep)) by discriminate.
      apply L. apply (Hstep (DStore a' i')). apply in_eq.
  - (* <- *)
    induction H.
    + (* CTE_Skip *)
      ∃ []; split; [| eapply Spec_Skip].
      simpl. intros d Contra; destruct Contra.
    + (* CTE_Asgn *)
      ∃ []; split; [| eapply Spec_Asgn; assumption].
      simpl. intros d Contra; destruct Contra.
    + (* CTE_Seq *)
      destruct IHcteval1 as [ds₁ [Hds1 Heval1]].
      destruct IHcteval2 as [ds₂ [Hds2 Heval2]].
      ∃ (ds₁ ++ ds₂). split; [| eapply Spec_Seq; eassumption].
      intros d HdIn. apply in_app_or in HdIn.
      destruct HdIn as [Hin1 | Hin2].
      × apply Hds1 in Hin1. assumption.
      × apply Hds2 in Hin2. assumption.
    + (* CTE_If *)
      destruct IHcteval as [ds [Hds Heval]].
      ∃ (DStep :: ds). split.
      × intros d HdIn. apply in_inv in HdIn.
        destruct HdIn as [Heq | HIn];
          [symmetry; assumption | apply Hds; assumption].
      × subst c. eapply Spec_If. eauto.
    + (* CTE_While *)
      destruct IHcteval as [ds [Hds Heval]].
      ∃ ds. split; [assumption |].
      eapply Spec_While; assumption.
    + (* CTE_ALoad *)
      ∃ [DStep]. split.
      × simpl. intros d HdIn.
        destruct HdIn as [Heq | Contra]; [| destruct Contra].
        symmetry. assumption.
      × eapply Spec_ALoad; assumption.
    + (* CTE_AStore *)
      ∃ [DStep]. split.
      × simpl. intros d HdIn.
        destruct HdIn as [Heq | Contra]; [| destruct Contra].
        symmetry. assumption.
      × eapply Spec_AStore; assumption.
Qed.
```

### 연습문제: 별 1개, 표준 (ct\_well\_typed\_seq\_spec\_eval\_ct\_secure)
%%%
tag := "SpecCT-lab116"
number := false
%%%

이 동치를 이용하여 앞의 보안 정리를 추측 의미론으로 옮기세요. 즉 CCT 관점에서 타입이 올바른 프로그램은 공개 동치인 상태와 메모리에서 시작하는 임의의 두 순차 실행에서 같은 관측을 만들어 냅니다. 이 진술은 새 추측 의미론의 순차 실행을 사용한다는 점만 빼면 정확히 `cct_secure`라는 점에 유의하세요. 힌트: 이 따름정리는 앞에서 이미 증명한 결과들로부터 바로 따라 나옵니다.

```coq (links := 63)
Corollary ct_well_typed_seq_spec_eval_ct_secure :
  ∀ L LA c s₁ s₂ m₁ m₂ s₁' s₂' m₁' m₂' os₁ os₂,
  L ;; LA ⊢ct- c →
  pub_equiv L s₁ s₂ →
  pub_equiv LA m₁ m₂ →
  seq_spec_eval c s₁ m₁ s₁' m₁' os₁ →
  seq_spec_eval c s₂ m₂ s₂' m₂' os₂ →
  os₁ = os₂.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 추측 상수 시간 보안의 정의
%%%
tag := "SpecCT-lab117"
number := false
%%%

추측 상수 시간 보안의 정의는 CCT 보안과 매우 비슷하지만, 추측 의미론에 적용되며 두 실행이 같은 지시 `ds`를 받는다는 점이 다릅니다.

```coq (links := 64)
Definition spec_ct_secure L LA c :=
  ∀ s₁ s₂ m₁ m₂ s₁' s₂' m₁' m₂' b₁' b₂' os₁ os₂ ds,
    pub_equiv L s₁ s₂ →
    pub_equiv LA m₁ m₂ →
    <(s₁, m₁, false, ds)> =[ c ]=> <(s₁', m₁', b₁', os₁)> →
    <(s₂, m₂, false, ds)> =[ c ]=> <(s₂', m₂', b₂', os₂)> →
    os₁ = os₂.
```

이 정의를 사용하면 첫 번째 예제가 추측 실행에서 안전하지 않다는 것을 보일 수 있습니다.

```coq
Print spec_insecure_prog. (*
= <{{ if Y < 3 then
        X <- AP[Y];
        if X ≤ 5 then X := 5 else skip end
      else skip end }}>
*)
```

이를 위해 공격자가 범위 밖 인덱스 `Y` `=` `3`을 고르고 지시 `[DForce;` `DLoad` `AS` `0;` `DStep]`을 넘기는 반례를 만듭니다. 그러면 두 실행이 비밀 배열 `AS`의 인덱스 `0`에서 서로 다른 `X` 값을 로드하게 됩니다. `AS[0]`에서 로드한 서로 다른 값들을 잘 고르면(예를 들어 첫 번째 실행에서는 `4` `≤` `5`, 두 번째 실행에서는 `7` `>` `5`) 서로 다른 두 관측이 생깁니다.

* `[OBranch` `false;` `OALoad` `AP` `3;` `OBranch` `true]`와

* `[OBranch` `false;` `OALoad` `AP` `3;` `OBranch` `false]`.

```coq (links := 65)
Example spec_insecure_prog_is_spec_insecure :
  ~(spec_ct_secure LXYZpub LAPpub spec_insecure_prog).
Proof.
  unfold spec_insecure_prog. intros Hcs.
  remember (Y!-> 3; __ !-> 0) as s.
  remember (AP!-> [0;1;2]; AS!-> [4;1]; __ !-> []) as m₁.
  remember (AP!-> [0;1;2]; AS!-> [7;1]; __ !-> []) as m₂.
  remember (DForce :: [DLoad AS 0] ++ [DStep]) as ds.
  assert (Heval1:
            <(s, m₁, false, ds )> =[ spec_insecure_prog ]=>
            <( X!-> 5; X!-> 4; s, m₁, true,
               [OBranch false] ++ [OALoad AP 3] ++ [OBranch true] ++ [])>).
  { unfold spec_insecure_prog; subst.
    eapply Spec_If_F. eapply Spec_Seq.
    - eapply Spec_ALoad_U; simpl; eauto.
    - eapply Spec_If; simpl; auto. }
  assert (Heval2:
            <(s, m₂, false, ds )> =[ spec_insecure_prog ]=>
            <( X!-> 7; s, m₂, true,
               [OBranch false] ++ [OALoad AP 3] ++ [OBranch false] ++ [])>).
  { unfold spec_insecure_prog; subst.
    eapply Spec_If_F. eapply Spec_Seq.
    - eapply Spec_ALoad_U; simpl; eauto.
    - eapply Spec_If; simpl; auto. }
  subst. eapply Hcs in Heval1.
  + eapply Heval1 in Heval2. discriminate.
  + eapply pub_equiv_refl.
  + apply pub_equiv_update_public; auto.
    apply pub_equiv_update_secret; auto.
    apply pub_equiv_refl.
Qed.
```

비슷한 반례를 사용하면 `spec_insecure_store_then_load`가 추측 실행에서 안전하지 않다는 것을 보일 수 있습니다.

```coq
Print spec_insecure_store_then_load. (*
= <{{ if Y < 2 then
        AS[Y] <- W;
        X <- AP[0];
        if X ≤ 5 then X := 5 else skip end
      else skip end }}>
*)
```

이번에는 공격자가 범위 밖 인덱스 `Y` `=` `2`를 고르고(`AS`의 크기가 2임을 떠올려 봅시다) 지시 `[DForce;` `DStore` `AP` `0;` `DStep;` `DStep]`을 넘깁니다. `DStore` `AP` `0` 지시는 범위 밖 저장의 방향을 바꾸어 `W`의 비밀 값을 `AP[0]`에 넣고, 이어지는 범위 안 로드가 그곳에서 그 값을 읽으므로, 마지막 분기 관측이 다시 비밀을 누출합니다.

```coq (links := 66)
Example spec_insecure_store_then_load_is_spec_insecure :
  ~(spec_ct_secure LXYZpub LAPpub spec_insecure_store_then_load).
Proof.
  unfold spec_insecure_store_then_load. intros Hcs.
  remember (W!-> 4; Y!-> 2; __ !-> 0) as s₁.
  remember (W!-> 7; Y!-> 2; __ !-> 0) as s₂.
  remember (AP!-> [0;1;2]; AS!-> [4;1]; __ !-> []) as m.
  remember (DForce :: [DStore AP 0] ++ [DStep] ++ [DStep]) as ds.
  assert (Heval1:
            <(s₁, m, false, ds )> =[ spec_insecure_store_then_load ]=>
            <( X!-> 5; X!-> 4; s₁, AP!-> [4;1;2]; m, true,
               [OBranch false] ++ [OAStore AS 2] ++ [OALoad AP 0]
                 ++ [OBranch true] ++ [])>).
  { unfold spec_insecure_store_then_load; subst.
    eapply Spec_If_F. eapply Spec_Seq.
    - eapply Spec_AStore_U; simpl; eauto.
    - eapply Spec_Seq.
      + eapply Spec_ALoad; simpl; eauto.
      + eapply Spec_If; simpl; auto. }
  assert (Heval2:
            <(s₂, m, false, ds )> =[ spec_insecure_store_then_load ]=>
            <( X!-> 7; s₂, AP!-> [7;1;2]; m, true,
               [OBranch false] ++ [OAStore AS 2] ++ [OALoad AP 0]
                 ++ [OBranch false] ++ [])>).
  { unfold spec_insecure_store_then_load; subst.
    eapply Spec_If_F. eapply Spec_Seq.
    - eapply Spec_AStore_U; simpl; eauto.
    - eapply Spec_Seq.
      + eapply Spec_ALoad; simpl; eauto.
      + eapply Spec_If; simpl; auto. }
  subst. eapply Hcs in Heval1.
  + eapply Heval1 in Heval2. discriminate.
  + apply pub_equiv_update_secret; auto. apply pub_equiv_refl.
  + apply pub_equiv_refl.
Qed.
```

## 선택적 SLH 변환
%%%
tag := "SpecCT-lab118"
number := false
%%%

그렇다면 CCT 프로그램을 추측 실행 공격에 대해 어떻게 안전하게 만들 수 있을까요? 알고 보면 단 두 가지만 하면 이런 프로그램을 Spectre v1로부터 보호할 수 있습니다.

* 상수 시간 조건식을 사용하여 추측 실패 플래그를 추적합니다.

* 이 플래그를 사용하여 추측 실패 중에 이루어진 공개 로드의 값을 마스킹합니다.

이를 _선택적 추측 로드 강화_(Selective Speculative Load Hardening, SLH) 변환으로 구현하며, 이 변환이 CCT 관점에서 타입이 올바른 모든 프로그램에 대해 추측 상수 시간 보안을 강제한다는 것을 보일 것입니다.

이 SLH 변환은 _공개_ 로드만 마스킹하므로 "선택적"입니다. 선택적이지 않은 SLH 변환은 LLVM에서 고안되었습니다 {anchorRef "Bib-Carruth-2018"}[\[Carruth 2018\]]. 하지만 그쪽에서 구현한 것은 어쨌든 훨씬 더 복잡하고 그다지 원칙적이지도 않습니다.

추측 실패 여부는 새로운 변수를 사용하여 추적합니다.

```coq (links := 67)
Definition msf : string := "msf". (* 추측 실패 플래그 변수 *)
```

아래의 `sel_slh` 변환은 실행이 추측 실패 중일 때 그리고 그때에만 변수 `msf`가 `1`이 되도록 유지합니다. 각 분기에서는 상수 시간 조건식이, 택한 분기가 분기 조건과 맞지 않으면 `msf`를 `1`로 설정하고, 그렇지 않으면 `msf`를 그대로 둡니다. 그런 다음 이 플래그를 사용해 _공개_ 변수로의 로드를 마스킹합니다. 즉 그런 로드가 끝날 때마다 또 다른 상수 시간 조건식이, `msf`에 추측 실패가 기록되어 있으면 로드한 값을 `0`으로 덮어씁니다. 그래서 추측 실행 중에 로드된 비밀은 결코 공개 변수에 도달할 수 없습니다.

```coq (links := 68)
Fixpoint sel_slh (L:label_map) (c:com) :=
  match c with
  | <{{if be then c₁ else c₂ end}}> ⇒
      <{{if be then msf := (be ? msf : 1); (* <- 플래그 추적 *)
                    sel_slh L c₁
               else msf := (be ? 1 : msf); (* <- 플래그 추적 *)
                    sel_slh L c₂ end}}>
  | <{{while be do c end}}> ⇒
      <{{while be do
           msf := (be ? msf : 1); (* <- 플래그 추적 *)
           sel_slh L c end;
         msf := (be ? 1 : msf)}}> (* <- 플래그 추적 *)
  | <{{x <- a[i]}}> ⇒
      if L x =? public
      then <{{x <- a[i]; (* ↓ 공개 로드 값 마스킹 *)
              x := (msf ≠ 0) ? 0 : x}}>
      else <{{x <- a[i]}}>
  | <{{c₁; c₂}}> ⇒ <{{sel_slh L c₁; sel_slh L c₂}}>
  | _ ⇒ c
  end.
```

`sel_slh`를 사용하여 추측 실행에서 안전하지 않은 예제 프로그램들을 강화할 수 있습니다. 첫 번째 예제부터 시작해 봅시다.

```coq (links := 69)
Print spec_insecure_prog. (*
= <{{ if Y < 3 then
        X <- AP[Y];
        if X ≤ 5 then X := 5 else skip end
      else skip end }}>
*)

Definition sel_slh_spec_insecure_prog :=
<{{ if Y < 3 then
      msf := ((Y < 3) ? msf : 1);
      (X <- AP[Y]; X := (msf ≠ 0) ? 0 : X);
      if X ≤ 5 then
        msf := ((X ≤ 5) ? msf : 1);
        X := 5
      else msf := ((X ≤ 5) ? 1 : msf); skip end
    else msf := ((Y < 3) ? 1 : msf); skip end }}>.

Lemma sel_slh_spec_insecure_prog_check:
  sel_slh LXYZpub spec_insecure_prog = sel_slh_spec_insecure_prog.
Proof. reflexivity. Qed.
```

첫 번째 조건 `if` `Y` `<` `3`에서 추측 실패가 일어나면, 변환된 코드가 이 추측 실패를 탐지하고 `msf`(추측 실패 플래그)를 `1`로 설정합니다. 그러면 범위 밖 접근 `X` `<-` `AP[Y]`를 통해 비밀 값이 X에 로드되더라도, 뒤따르는 마스킹 코드 `X` `:=` `(msf` `≠` `0)` `?` `0` `:` `X` 때문에 곧바로 0으로 덮어써집니다. 그 결과 `if` `X` `≤` `5` 같은 이후의 모든 연산은 실제 비밀 대신 마스킹된 값 `0`만 사용하게 됩니다.

### 연습문제: 별 2개, 표준 (sel\_slh\_store\_then\_load)
%%%
tag := "SpecCT-lab119"
number := false
%%%

`spec_insecure_store_then_load` 예제에 대해 `sel_slh` 변환이 만들어 내는 프로그램을 명시적으로 적어 보세요. 이 연습문제는 수동으로 채점한다는 점에 유의하세요. 점수를 받으려면 변환된 프로그램을 위의 예제와 같은 방식으로 _명시적으로_ 적어야 합니다.

```coq (links := 70)
Definition sel_slh_spec_insecure_store_then_load : com
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
```

변환을 사용하여 여러분의 정의를 확인하세요. 위의 정의가 올바르다면 reflexivity로 증명할 수 있습니다.

```coq (links := 71)
Lemma sel_slh_spec_insecure_store_then_load_check :
  sel_slh LXYZpub spec_insecure_store_then_load
  = sel_slh_spec_insecure_store_then_load.
Proof.
  (* 여기를 채우세요 *) Admitted.
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_sel_slh_store_then_load : option (nat×string) := None.
☐
```

## `sel_slh`의 보안을 증명하는 핵심 아이디어: 이상적 의미론 사용하기
%%%
tag := "SpecCT-lab120"
number := false
%%%

`sel_slh`가 안전하다는 것을 증명하기 위해 Spectre Declassified는 선택적 추측 로드 강화를 좀 더 추상적으로 포착하는 이상적 의미론(ideal semantics)을 사용합니다. 증명 작업은 두 부분으로 나뉩니다.

* 이상적 의미론에 대한 추측 상수 시간 증명

* `sel_slh` 변환에 대한 컴파일러 정확성 증명. 이 변환은 이상적 의미론으로 실행되는 원천 프로그램을 받아 추측 의미론으로 실행되는 대상 프로그램으로 바꿉니다.

조금 더 자세히 말하면, 우리가 직관적으로 증명하려는 것은 다음과 같습니다.

```
forall L LA c, L;;LA ⊢ct- c -> spec_ct_secure L LA (sel_slh L c),
```

여기서 결론은 다음과 같습니다.

```
forall s1 s2 m1 m2 s1' s2' m1' m2' b1' b2' os1 os2 ds,
  pub_equiv L s1 s2 ->
  pub_equiv LA m1 m2 ->
  <(s1,m1,false,ds)> =[ sel_slh L c ]=> <(s1',m1',b1',os1)> ->
  <(s2,m2,false,ds)> =[ sel_slh L c ]=> <(s2',m2',b2',os2)> ->
  os1 = os2
```

컴파일러 정확성을 이용하면 전제에서 `sel_slh` `L` `c`를 없애고, 대신 이상적 의미론으로 표현된 실행을 얻을 수 있습니다.

```
  <(s,m,b,ds)> =[ sel_slh L c ]=> <(s',m',b',os)> ->
    L ⊢i <(s,m,b,ds)> =[ c ]=> <(msf!->s msf;s',m',b',os)>
```

한 가지 눈여겨볼 점은, 이상적 의미론이 `msf` 변수로 추측 실패를 추적하지 않고, 대신 추측 의미론의 추측 실패 비트를 마스킹에 직접 사용한다는 것입니다. 덕분에 이상적 의미론을 단순하게 유지할 수 있고, `msf`가 추측 실패를 올바르게 추적한다는 사실은 컴파일러 정확성 증명에서 보입니다.

## 이상적 의미론의 정의
%%%
tag := "SpecCT-lab121"
number := false
%%%

이상적 의미론의 규칙은 배열 로드 규칙을 제외하면 모두 추측 의미론의 규칙과 같습니다. 배열 로드 규칙은 추측 의미론 위에 `sel_slh`가 수행하는 추가 마스킹을 덧붙입니다.

```
           eval s ie = i      i < length(m a)
---------------------------------------------------------  (Ideal_ALoad)
let v := if b && (L x =? public) then 0 else (m a).[i] in
       L ⊢i <(s, m, b, [DStep])> =[ x <- a[ie] ]=>
           <(x !-> v; s, m, b, [OALoad a i])>
```

`DLoad` 지시에 대한 규칙도 매우 비슷하지만, 이 규칙이 적용되려면 `b=true`여야 한다는 것을 알고 있으므로 그에 맞게 특수화되어 있습니다.

```
eval s ie = i   i >= length(m a)   i' < length(m a')
----------------------------------------------------  (Ideal_ALoad_U)
let v := if L x =? public then 0 else (m a').[i'] in
L ⊢i <(s, m, true, [DLoad a' i'])> =[ x <- a[ie] ]=>
       <(x !-> v; s, m, true, [OALoad a i])>
```

이를 형식화하면 다음과 같습니다.

```coq (links := 72)
Reserved Notation
  "L '⊢i' '<(' s , m , b , ds ')>' '=[' c ']=>' '<(' s' , m' , bb , os ')>'"
  (at level 40, c custom com at level 99,
   s constr, m constr, s' constr, m' constr at next level).

Inductive ideal_eval (L:label_map) :
    com → state → mem → bool → dirs →
           state → mem → bool → obs → Prop :=
  | Ideal_Skip : ∀ s m b,
      L ⊢i <(s, m, b, [])> =[ skip ]=> <(s, m, b, [])>
  | Ideal_Asgn  : ∀ s m b e n x,
      eval s e = n →
      L ⊢i <(s, m, b, [])> =[ x := e ]=> <(x !-> n; s, m, b, [])>
  | Ideal_Seq : ∀ c₁ c₂ s m b s' m' b' s'' m'' b'' os₁ os₂ ds₁ ds₂,
      L ⊢i <(s, m, b, ds₁)> =[ c₁ ]=> <(s', m', b', os₁)>  →
      L ⊢i <(s', m', b', ds₂)> =[ c₂ ]=> <(s'', m'', b'', os₂)> →
      L ⊢i <(s, m, b, ds₁++ds₂)>  =[ c₁ ; c₂ ]=> <(s'', m'', b'', os₁++os₂)>
  | Ideal_If : ∀ s m b s' m' b' be c₁ c₂ os₁ ds,
      let c := (if (not_zero (eval s be)) then c₁ else c₂) in
      L ⊢i <(s, m, b, ds)> =[ c ]=> <(s', m', b', os₁)> →
      L ⊢i <(s, m, b, DStep :: ds)> =[ if be then c₁ else c₂ end ]=>
        <(s', m', b', [OBranch (not_zero (eval s be))] ++ os₁ )>
  | Ideal_If_F : ∀ s m b s' m' be c₁ c₂ os₁ ds,
      let c := (if (not_zero (eval s be)) then c₂ else c₁) in
      (* ^- 분기가 뒤바뀜 *)
      L ⊢i <(s, m, true, ds)> =[ c ]=> <(s', m', true, os₁)> →
      L ⊢i <(s, m, b, DForce :: ds)> =[ if be then c₁ else c₂ end ]=>
        <(s', m', true, [OBranch (not_zero (eval s be))] ++ os₁)>
  | Ideal_While : ∀ be s m b ds s' m' b' os c,
      L ⊢i <(s, m, b, ds)> =[ if be then (c; while be do c end) else skip end ]=>
        <(s', m', b', os)> →
      L ⊢i <(s, m, b, ds)> =[ while be do c end ]=> <(s', m', b', os)>
  | Ideal_ALoad : ∀ s m b x a ie i,
      eval s ie = i →
      i < length (m a) →
      let v := if b && (L x =? public) then 0 else (m a).[i] in
      L ⊢i <(s, m, b, [DStep])> =[ x <- a[ie] ]=>
        <(x !-> v; s, m, b, [OALoad a i])>
  | Ideal_ALoad_U : ∀ s m x a ie i a' i',
      eval s ie = i →
      i ≥ length (m a) →
      i' < length (m a') →
      let v := if L x =? public then 0 else (m a').[i'] in
      L ⊢i <(s, m, true, [DLoad a' i'])> =[ x <- a[ie] ]=>
        <(x !-> v; s, m, true, [OALoad a i])>
  | Ideal_AStore : ∀ s m b a ie i e n,
      eval s e = n →
      eval s ie = i →
      i < length (m a) →
      L ⊢i <(s, m, b, [DStep])> =[ a[ie] <- e ]=>
        <(s, a !-> (m a).[i <- n]; m, b, [OAStore a i])>
  | Ideal_AStore_U : ∀ s m a ie i e n a' i',
      eval s e = n →
      eval s ie = i →
      i ≥ length (m a) →
      i' < length (m a') →
      L ⊢i <(s, m, true, [DStore a' i'])> =[ a[ie] <- e ]=>
        <(s, a' !-> (m a').[i' <- n]; m, true, [OAStore a i])>

  where "L ⊢i <( s , m , b , ds )> =[ c ]=> <( s' , m' , bb , os )>" :=
    (ideal_eval L c s m b ds s' m' bb os).

Hint Constructors ideal_eval : core.
```

## 이상적 의미론은 추측 상수 시간을 강제한다
%%%
tag := "SpecCT-lab122"
number := false
%%%

이상적 의미론이 CCT 관점에서 타입이 올바른 프로그램에 대해 추측 상수 시간을 강제한다는 것을 증명합니다.

```coq
L ;; LA ⊢ct- c →
pub_equiv L s₁ s₂ →
pub_equiv LA m₁ m₂ →
L ⊢i <(s₁, m₁, false, ds)> =[ c ]=> <(s₁', m₁', b₁', os₁)> →
L ⊢i <(s₂, m₂, false, ds)> =[ c ]=> <(s₂', m₂', b₂', os₂)> →
os₁ = os₂.
```

이 증명 자체는 단순하고 표준적입니다. 앞에서 CCT 보안이나 CF 보안에 대해 했던 증명들처럼 _비간섭성_ 증명에 의존하는데, 우리에게 흥미로운 일은 모두 이 비간섭성 증명에서 벌어집니다.

* 우선, 우리의 추측 실행 공격이 깨뜨리는 것이 바로 비간섭성이고, 추측 실패 중의 공개 로드를 마스킹해서 바로잡는 것도 비간섭성입니다.

* 게다가 이상적 의미론에 대한 비간섭성 증명에는 귀납 가설을 흥미로운 방식으로 두 번 일반화해야 합니다.

일반화 1: `b=true`로 끝나는 실행도 다루어야 하는데, 이 경우에는 배열 상태가 공개 동치임을 보장할 수 없습니다. 우리의 선택적 SLH는 (보안에 필요하지 않으므로 효율을 위해) 추측 실패 중의 저장을 마스킹하지 않기 때문입니다. 그래서 진술의 전제 `pub_equiv` `LA` `m₁` `m₂`도 일반화해야 합니다.

일반화 2: 두 실행이 보조를 맞춰(lock-step) 진행됨을 보이기 위해, 증명은 CCT 타입 시스템(비밀에 따른 분기 없음)뿐 아니라 두 실행이 같은 지시를 받는다는 사실도 사용합니다. 하지만 귀납법에서는 이 사실을 그냥 가정할 수 없습니다. 순차 경우에 각 실행은 지시 리스트를 각각 `ds₁++ds₁'`과 `ds₂++ds₂'`로 나누는데, 이 두 분할이 처음부터 같다는 보장이 없기 때문입니다. 그래서 귀납 가설에서는 한 지시 리스트가 다른 리스트의 접두사라는 더 약한 사실만 가정하고, 결론에서 두 리스트가 실제로 같다는 것을 되찾습니다.

따라서 일반화된 비간섭성 진술은 다음과 같습니다.

```coq
L ;; LA ⊢ct- c →
pub_equiv L s₁ s₂ →
(b = false → pub_equiv LA m₁ m₂) →         <-- Generalization 1
(prefix ds₁ ds₂ ∨ prefix ds₂ ds₁) →        <-- Generalization 2
L ⊢i <(s₁, m₁, b, ds₁)> =[ c ]=> <(s₁', m₁', b₁', os₁)> →
L ⊢i <(s₂, m₂, b, ds₂)> =[ c ]=> <(s₂', m₂', b₂', os₂)> →
pub_equiv L s₁' s₂' ∧ b₁' = b₂' ∧
  (b₁' = false → pub_equiv LA m₁' m₂') ∧   <-- Generalization 1
  ds₁ = ds₂                                  <-- Generalization 2
```

이에 관한 자세한 내용은 아래의 `ct_well_typed_ideal_noninterferent_general` 증명을 참고하세요.

비간섭성을 일반화하려면 리스트 접두사에 대해 추론해야 하므로, 먼저 그에 관한 일반적인 보조정리 몇 개를 증명합니다.

```coq (links := 73)
Definition prefix {X:Type} (xs ys : list X) : Prop :=
  ∃ zs, xs ++ zs = ys.

Lemma prefix_refl : ∀ {X:Type} {ds : list X},
  prefix ds ds.
Proof. intros X ds. ∃ []. apply app_nil_r. Qed.

Lemma prefix_nil : ∀ {X:Type} (ds : list X),
  prefix [] ds.
Proof. intros X ds. unfold prefix. eexists. simpl. reflexivity. Qed.

Lemma prefix_heads_and_tails : ∀ {X:Type} (h₁ h₂ : X) (t₁ t₂ : list X),
  prefix (h₁::t₁) (h₂::t₂) → h₁ = h₂ ∧ prefix t₁ t₂.
Proof.
  intros X h₁ h₂ t₁ t₂. unfold prefix. intros Hpre.
  destruct Hpre as [zs Hpre]; simpl in Hpre.
  inversion Hpre; subst. eauto.
Qed.

Lemma prefix_heads : ∀ {X:Type} (h₁ h₂ : X) (t₁ t₂ : list X),
  prefix (h₁::t₁) (h₂::t₂) → h₁ = h₂.
Proof.
  intros X h₁ h₂ t₁ t₂ H. apply prefix_heads_and_tails in H; tauto.
Qed.

Lemma prefix_or_heads : ∀ {X:Type} (x y : X) (xs ys : list X),
  prefix (x :: xs) (y :: ys) ∨ prefix (y :: ys) (x :: xs) →
  x = y.
Proof.
  intros X x y xs ys H.
  destruct H as [H | H]; apply prefix_heads in H; congruence.
Qed.

Lemma prefix_cons : ∀ {X:Type} (d :X) (ds₁ ds₂: list X),
 prefix ds₁ ds₂ ↔
 prefix (d::ds₁) (d::ds₂).
Proof.
  intros X d ds₁ ds₂. split; [unfold prefix| ]; intros H.
  - destruct H; subst.
    eexists; simpl; eauto.
  - apply prefix_heads_and_tails in H. destruct H as [_ H]. assumption.
Qed.

Lemma prefix_app : ∀ {X:Type} {ds₁ ds₂ ds₀ ds₃ : list X},
  prefix (ds₁ ++ ds₂) (ds₀ ++ ds₃) →
  prefix ds₁ ds₀ ∨ prefix ds₀ ds₁.
Proof.
  intros X ds₁. induction ds₁ as [| d₁ ds₁' IH]; intros ds₂ ds₀ ds₃ H.
  - left. apply prefix_nil.
  - destruct ds₀ as [| d₀ ds₀'] eqn:D₀.
    + right. apply prefix_nil.
    + simpl in H; apply prefix_heads_and_tails in H.
      destruct H as [Heq Hpre]; subst.
      apply IH in Hpre; destruct Hpre; [left | right];
      apply prefix_cons; assumption.
Qed.

Lemma prefix_append_front : ∀ {X:Type} {ds₁ ds₂ ds₃ : list X},
  prefix (ds₁ ++ ds₂) (ds₁ ++ ds₃) →
  prefix ds₂ ds₃.
Proof.
  intros X ds₁. induction ds₁ as [| d₁ ds₁' IH]; intros ds₂ ds₃ H.
  - auto.
  - simpl in H; apply prefix_cons in H. apply IH in H. assumption.
Qed.

Lemma app_eq_prefix : ∀ {X:Type} {ds₁ ds₂ ds₁' ds₂' : list X},
  ds₁ ++ ds₂ = ds₁' ++ ds₂' →
  prefix ds₁ ds₁' ∨ prefix ds₁' ds₁.
Proof.
  intros X ds₁. induction ds₁ as [| h₁ t₁ IH]; intros ds₂ ds₁' ds₂' H.
  - left. apply prefix_nil.
  - destruct ds₁' as [| h₁' t₁'] eqn:D₁'.
    + right. apply prefix_nil.
    + simpl in H; inversion H; subst.
      apply IH in H₂. destruct H₂ as [HL | HR];
      [left | right]; apply prefix_cons; auto.
Qed.
```

아래 증명에서 사용할 `split`의 변형도 정의합니다.

```coq
Ltac split4 := split; [|split; [| split]].
```

마지막으로, 이것들을 이용하여 비간섭성의 일반적인 진술을 증명합니다. 앞의 비간섭성 증명들과 마찬가지로 첫 번째 평가 유도에 대한 귀납법과 두 번째 평가 유도의 역전을 사용합니다. 여기서 눈여겨볼 점이 두 가지 더 있습니다. 첫째, 두 실행은 같은 지시를 받고 분기 조건은 공개이므로, 추측 실패 중에도 두 실행은 보조를 맞춰 진행됩니다. 공격자는 두 실행을 _같은_ 잘못된 분기로 강제할 수 있을 뿐입니다. 둘째, 추측 실패 중에 로드 경우를 증명할 수 있게 해 주는 것이 바로 공개 로드의 마스킹입니다. 두 실행이 추측 실행 중에 서로 다른 비밀을 로드할 수는 있지만, 둘 다 로드한 값을 `0`으로 마스킹하므로 결과 상태는 계속 공개 동치입니다.

```coq (links := 74)
Lemma ct_well_typed_ideal_noninterferent_general : ∀ L LA c,
  ∀ s₁ s₂ m₁ m₂ b s₁' s₂' m₁' m₂' b₁' b₂' os₁ os₂ ds₁ ds₂,
    L ;; LA ⊢ct- c →
    pub_equiv L s₁ s₂ →
    (b = false → pub_equiv LA m₁ m₂) →
    (prefix ds₁ ds₂ ∨ prefix ds₂ ds₁) →
    L ⊢i <(s₁, m₁, b, ds₁)> =[ c ]=> <(s₁', m₁', b₁', os₁)> →
    L ⊢i <(s₂, m₂, b, ds₂)> =[ c ]=> <(s₂', m₂', b₂', os₂)> →
    pub_equiv L s₁' s₂' ∧ b₁' = b₂' ∧
      (b₁' = false → pub_equiv LA m₁' m₂') ∧
      ds₁ = ds₂.
Proof.
  intros L LA c s₁ s₂ m₁ m₂ b s₁' s₂' m₁' m₂' b₁' b₂' os₁ os₂ ds₁ ds₂
    Hwt Heq Haeq Hds Heval1 Heval2.
  generalize dependent s₂'. generalize dependent s₂.
  generalize dependent m₂'. generalize dependent m₂.
  generalize dependent os₂. generalize dependent b₂'.
  generalize dependent ds₂.
  induction Heval1; intros ds2X Hds b₂' os₂' a₂ Haeq a₂' s₂ Heq s₂' Heval2;
    inversion Heval2; inversion Hwt; subst.
  - (* Skip *) auto.
  - (* Asgn *) split4; auto.
    destruct (L x) eqn:EqLx.
    + eapply pub_equiv_update_public; eauto.
      eapply noninterferent_exp; eauto.
      destruct l; [auto | simpl in H₁₄; discriminate].
    + eapply pub_equiv_update_secret; eauto.
  - (* Seq *)
    destruct Hds as [Hpre | Hpre]; apply prefix_app in Hpre as Hds1.
    + (* prefix (ds1 ++ ds2) (ds0 ++ ds3) *)
      eapply IHHeval1_1 in Hds1; eauto.
      destruct Hds1 as [ Hstates [Hbits [Hmates Hdirections]]]. subst.
      eapply prefix_append_front in Hpre as Hds2.
      eapply IHHeval1_2 in H₁₄; eauto. firstorder. subst. reflexivity.
    + (* prefix (ds0 ++ ds3) (ds1 ++ ds2) *)
      eapply IHHeval1_1 with (ds₂:=ds₀) in H₁₃; eauto; [| tauto].
      destruct H₁₃ as [ Hstates [Hbits [Hmates Hdirections]]]. subst.
      eapply prefix_append_front in Hpre as Hds2.
      eapply IHHeval1_2 in H₁₄; eauto. firstorder; subst; reflexivity.
  - (* If *)
    remember (if not_zero (eval s be) then c₁ else c₂) as c₅.
    assert(G : L ;; LA ⊢ct- c₅).
    { subst c₅. destruct (eval s be); assumption. }
    assert(Gds : prefix ds ds₀ ∨ prefix ds₀ ds).
    { destruct Hds as [Hds | Hds]; apply prefix_cons in Hds; tauto. }
    subst c₄ c₅. erewrite noninterferent_exp in H₁₀.
    + specialize (IHHeval1 G _ Gds _ _ _ Haeq _ _ Heq _ H₁₀).
      firstorder; congruence.
    + apply pub_equiv_sym. eassumption.
    + eassumption.
  - (* IF; 모순 *)
    apply prefix_or_heads in Hds; inversion Hds.
  - (* IF; 모순 *)
     apply prefix_or_heads in Hds; inversion Hds.
  - (* If_F; If와 비슷함 *)
    remember (if not_zero (eval s be) then c₂ else c₁) as c₅.
    assert(G : L ;; LA ⊢ct- c₅).
    { subst c₅. destruct (eval s be); assumption. }
    assert(Gds : prefix ds ds₀ ∨ prefix ds₀ ds).
    { destruct Hds as [Hds | Hds]; apply prefix_cons in Hds; tauto. }
    subst c₄ c₅. erewrite noninterferent_exp in H₁₀.
    + assert(GG: true = false → pub_equiv LA m a₂). (* <- 유일한 차이점 *)
      { intro Hc. discriminate. }
      specialize (IHHeval1 G _ Gds _ _ _ GG _ _ Heq _ H₁₀).
      firstorder; congruence.
    + apply pub_equiv_sym. eassumption.
    + eassumption.
  - (* While *) eapply IHHeval1; try eassumption. repeat constructor; eassumption.
  - (* ALoad *) split4; eauto.
    destruct (L x) eqn:EqLx; simpl.
    + eapply pub_equiv_update_public; eauto.
      destruct b₂' eqn:Eqb2'; simpl; [reflexivity |].
      apply can_flow_true_iff in H₁₈.
      destruct H₁₈ as [Hapub | Contra]; [| congruence].
      subst v v₁ v₂. eapply Haeq in Hapub; [| reflexivity]. rewrite Hapub.
      eapply noninterferent_exp in Heq; eauto. rewrite Heq.
      reflexivity.
    + eapply pub_equiv_update_secret; eauto.
  - (* ALoad_U *)
    split4; eauto.
    + destruct (L x) eqn:EqLx.
      × simpl. eapply pub_equiv_update_public; eauto.
      × eapply pub_equiv_update_secret; eauto.
    + apply prefix_or_heads in Hds. inversion Hds.
  - (* ALoad *)
    split4; eauto.
    + destruct (L x) eqn:EqLx.
      × eapply pub_equiv_update_public; eauto.
      × eapply pub_equiv_update_secret; eauto.
    + apply prefix_or_heads in Hds. inversion Hds.
  - (* ALoad_U *)
    split4; eauto.
    + destruct (L x) eqn:EqLx.
      × eapply pub_equiv_update_public; eauto.
      × eapply pub_equiv_update_secret; eauto.
    + apply prefix_or_heads in Hds. inversion Hds. reflexivity.
  - (* AStore *)
    split4; eauto. intro Hb₂'.
    destruct (LA a) eqn:EqLAa.
    + eapply pub_equiv_update_public; eauto.
      destruct l eqn:Eql.
      × eapply noninterferent_exp in H₁₉, H₂₀; eauto. rewrite H₁₉, H₂₀.
        apply Haeq in Hb₂'. apply Hb₂' in EqLAa. rewrite EqLAa. reflexivity.
      × simpl in H₂₁. discriminate.
    + eapply pub_equiv_update_secret; eauto.
  - (* AStore_U; 모순 *) apply prefix_or_heads in Hds. inversion Hds.
  - (* AStore; 모순 *) apply prefix_or_heads in Hds. inversion Hds.
  - (* AStore_U; 모순 *)
    split4; eauto.
    + intro contra. discriminate contra.
    + apply prefix_or_heads in Hds. inversion Hds. reflexivity.
Qed.
```

따름정리로서, 두 실행이 같은 지시를 받는 좀 더 표준적인 비간섭성 진술을 증명합니다. 그러면 일반적인 진술의 접두사 가정은 자명하게 성립하고, 지시가 같다는 결론은 아무 정보도 주지 않으므로 빼 버립니다. 일반화 1은 여기서도 여전히 드러난다는 점에 유의하세요. 최종 메모리가 공개 동치임은 추측 실패가 일어나지 않았을 때에만 보장되며, 앞에서 설명했듯이 저장까지 마스킹하지 않는 한 이를 피할 방법은 없는데, 여기서는 저장을 마스킹하지 않습니다.

```coq (links := 75)
Corollary ct_well_typed_ideal_noninterferent :
  ∀ L LA c s₁ s₂ m₁ m₂ b s₁' s₂' m₁' m₂' b₁' b₂' os₁ os₂ ds,
    L ;; LA ⊢ct- c →
    pub_equiv L s₁ s₂ →
    (b = false → pub_equiv LA m₁ m₂) →
    L ⊢i <(s₁, m₁, b, ds)> =[ c ]=> <(s₁', m₁', b₁', os₁)> →
    L ⊢i <(s₂, m₂, b, ds)> =[ c ]=> <(s₂', m₂', b₂', os₂)> →
    pub_equiv L s₁' s₂' ∧ b₁' = b₂' ∧ (b₁' = false → pub_equiv LA m₁' m₂').
Proof.
  intros L LA c s₁ s₂ m₁ m₂ b s₁' s₂' m₁' m₂' b₁' b₂' os₁ os₂ ds
    Hwt Heq Haeq Heval1 Heval2.
  eapply ct_well_typed_ideal_noninterferent_general in Heval2; eauto; try tauto.
  left. apply prefix_refl.
Qed.
```

일반적인 진술의 또 다른 따름정리입니다. 공개 동치인 구성에서 시작하는, 타입이 올바른 같은 명령의 두 실행은 같은 지시를 소비합니다. 즉 두 실행의 지시 리스트가 어떤 공통 리스트의 접두사라면, 두 리스트는 같아야 합니다. 이 따름정리는 아래의 순차 경우에서 사용되는데, 이 경우 두 실행에서 지시 리스트가 처음부터 서로 다르게 나뉠 수도 있기 때문입니다.

```coq (links := 76)
Corollary ct_well_typed_ideal_same_dirs :
  ∀ L LA s₁ s₂ m₁ m₂ b ds₁ ds₂ c s₁' s₂' m₁' m₂'
    b₁ b₂ os₁ os₂ ds₁' ds₂',
  ds₂ ++ ds₂' = ds₁ ++ ds₁' →
  L ;; LA ⊢ct- c →
  pub_equiv L s₁ s₂ →
  (b = false → pub_equiv LA m₁ m₂) →
  L ⊢i <(s₁, m₁, b, ds₁)> =[ c ]=> <(s₁', m₁', b₁, os₁)>  →
  L ⊢i <(s₂, m₂, b, ds₂)> =[ c ]=> <(s₂', m₂', b₂, os₂)> →
  ds₁ = ds₂ ∧ ds₁' = ds₂'.
Proof.
  intros L LA s₁ s₂ m₁ m₂ b ds₁ ds₂ c s₁' s₂' m₁' m₂' b₁ b₂ os₁ os₂ ds₁' ds₂'
    Hds Hwt Heq Haeq Heval1 Heval2.
  pose proof Hds as H.
  symmetry in H.
  apply app_eq_prefix in H.
  eapply ct_well_typed_ideal_noninterferent_general in H;
    [ | | | | apply Heval1 | apply Heval2]; try eassumption.
  - destruct H as [ _ [ _ [ _ H]]]. subst. split; [reflexivity|].
    apply app_inv_head in Hds. congruence.
Qed.
```

이런 재료들이 갖춰지면, 이상적 의미론이 추측 상수 시간을 강제한다는 증명은 표준적입니다. 앞에서 CF 보안과 CCT 보안을 증명할 때처럼 흥미로운 것은 순차 경우이며, 이 경우는 위의 비간섭성 따름정리들을 사용해 처리합니다.

```coq (links := 77)
Theorem ideal_spec_ct_secure :
  ∀ L LA c s₁ s₂ m₁ m₂ b s₁' s₂' m₁' m₂' b₁' b₂' os₁ os₂ ds,
    L ;; LA ⊢ct- c →
    pub_equiv L s₁ s₂ →
    (b = false → pub_equiv LA m₁ m₂) →
    L ⊢i <(s₁, m₁, b, ds)> =[ c ]=> <(s₁', m₁', b₁', os₁)> →
    L ⊢i <(s₂, m₂, b, ds)> =[ c ]=> <(s₂', m₂', b₂', os₂)> →
    os₁ = os₂.
Proof.
  intros L LA c s₁ s₂ m₁ m₂ b s₁' s₂' m₁' m₂' b₁' b₂' os₁ os₂ ds
    Hwt Heq Haeq Heval1 Heval2.
  generalize dependent s₂'. generalize dependent s₂.
  generalize dependent m₂'. generalize dependent m₂.
  generalize dependent os₂. generalize dependent b₂'.
  induction Heval1; intros b₂' os₂' m₂ Haeq m₂' s₂ Heq s₂' Heval2;
    inversion Heval2; inversion Hwt; subst.
  - (* Skip *) reflexivity.
  - (* Skip *) reflexivity.
  - (* Seq *)
    eapply ct_well_typed_ideal_same_dirs in H₁;
      [| | | | apply Heval1_1 | apply H₅ ]; eauto.
    destruct H₁ as [H₁ H₁']. subst.
    assert(NI₁ : pub_equiv L s' s'0 ∧ b' = b'0 ∧
                 (b' = false → pub_equiv LA m' m'0)).
    { eapply ct_well_typed_ideal_noninterferent;
        [ | | | eassumption | eassumption]; eauto. }
    destruct NI₁ as [NI1eq [NIb NIaeq]]. subst.
    erewrite IHHeval1_2; [erewrite IHHeval1_1 | | | |];
      try reflexivity; try eassumption.
  - (* If *)
    f_equal.
    + f_equal. eapply noninterferent_exp in Heq; [| eassumption].
      rewrite Heq. reflexivity.
    + eapply IHHeval1; try eassumption; try (destruct (eval s be); eassumption).
      subst c c₄. erewrite (noninterferent_exp Heq H₁₄); eassumption.
  - (* If_F *)
    f_equal.
    + f_equal. eapply noninterferent_exp in Heq; [| eassumption].
      rewrite Heq. reflexivity.
    + eapply IHHeval1; try eassumption; try (destruct (eval s be); eassumption).
      × intro contra. discriminate contra.
      × subst c c₄. erewrite noninterferent_exp; eassumption.
  - (* While *) eapply IHHeval1; eauto.
  - (* ALoad *) f_equal. f_equal. eapply noninterferent_exp; eassumption.
  - (* ALoad_U *) f_equal. f_equal. eapply noninterferent_exp; eassumption.
  - (* AStore *) f_equal. f_equal. eapply noninterferent_exp; eassumption.
  - (* AStore *) f_equal. f_equal. eapply noninterferent_exp; eassumption.
Qed.
```

## 이상적 의미론에서 추측 의미론으로 가는 컴파일러로서 sel\_slh의 정확성
%%%
tag := "SpecCT-lab123"
number := false
%%%

이제 `sel_slh`가 만들어 낸 프로그램을 추측 의미론으로 실행했을 때의 동작을 이상적 의미론이 올바르게 포착한다는 것을 증명합니다. 이를 `sel_slh`에 대한 역방향 컴파일러 정확성 증명으로 표현하는데, 직관적으로는 다음과 같습니다.

```
    <(s,m,b,ds)> =[[ sel_slh L c ]]=> <(s',m',b',os)> ->
    L ⊢i <(s,m,b,ds)> =[[ c ]]=> <(msf!->s msf;s',m',b',os)>
```

`msf` `!->` `s` `msf;` `s'` 부분은 추가 변수 `msf`를 처리하기 위한 것입니다. 강화된 프로그램은 추측 실패를 기록해 두는 데 이 변수를 사용하지만, 이상적 의미론은 추측 실패를 비트 `b`로 직접 추적하므로 이를 위한 변수가 필요 없습니다. 따라서 두 최종 상태는 `msf`를 빼고는 일치하며, `msf`의 최종 값은 초기 값으로 되돌려 놓습니다. `c`를 이상적 의미론으로 실행하는 동안 `msf`는 내내 그 값을 유지하기 때문입니다.

아래에 나오는 `sel_slh`에 관한 모든 결과는 원래 프로그램 `c`가 `sel_slh` 변환에 필요한 변수 `msf`를 이미 사용하고 있지 않다고 가정합니다. 이를 두 개의 재귀적 명제로 정의합니다.

```coq (links := 78)
Fixpoint e_unused (x:string) (e:exp) : Prop :=
  match e with
  | ANum n      ⇒ True
  | AId y       ⇒ y ≠ x
  | ABin _ e₁ e₂ ⇒ e_unused x e₁ ∧ e_unused x e₂
  | <{b ? e₁ : e₂}> ⇒ e_unused x b ∧ e_unused x e₁ ∧ e_unused x e₂
  end.

Fixpoint unused (x:string) (c:com) : Prop :=
  match c with
  | <{{skip}}> ⇒ True
  | <{{y := e}}> ⇒ y ≠ x ∧ e_unused x e
  | <{{c₁; c₂}}> ⇒ unused x c₁ ∧ unused x c₂
  | <{{if be then c₁ else c₂ end}}> ⇒
      e_unused x be ∧ unused x c₁ ∧ unused x c₂
  | <{{while be do c end}}> ⇒ e_unused x be ∧ unused x c
  | <{{y <- a[i]}}> ⇒ y ≠ x ∧ e_unused x i
  | <{{a[i] <- e}}> ⇒ e_unused x i ∧ e_unused x e
  end.
```

몸풀기로 `sel_slh`가 변수 msf를 제대로 갱신한다는 것을 증명합니다.

이를 `com`이나 `spec_eval`에 대한 귀납법으로 증명하면, 얻는 귀납 가설이 `Spec_While` 경우를 증명하기에 충분히 강하지 않습니다. `Spec_While`의 전제는 루프를 펼친 `if`를 평가하는데, 그 본문에 바로 그 `while` 명령이 들어 있어서 명령도 평가 유도도 작아지지 않기 때문입니다. 작아지는 것은 지시 리스트인데, 펼친 `if`를 실행하면 지시를 적어도 하나 소비하기 때문입니다. 그래서 이 보조정리는 실제로 감소하는 값인, 명령 `c`와 지시 리스트 `ds`를 합친 `size`에 대한 귀납법으로 증명합니다. 같은 문제가 아래의 역방향 컴파일러 정확성 증명에서도 다시 나오며, 거기서도 같은 해법을 사용합니다.

이 귀납법을 준비하려면 몇 가지 재료가 필요합니다. 첫 번째는 `size` 척도 자체입니다.

```coq (links := 79)
Fixpoint com_size (c:com) : nat :=
  match c with
  | <{{ c₁; c₂ }}> ⇒ 1 + (com_size c₁) + (com_size c₂)
  | <{{ if be then ct else cf end }}> ⇒ 1 + max (com_size ct) (com_size cf)
  | <{{ while be do cw end }}> ⇒ 1 + (com_size cw)
  | <{{ skip }}> ⇒ 1
  | _  ⇒ 1
  end.

Definition size (c:com) (ds:dirs) : nat := com_size c + length ds.
```

`size`에 대한 유용한 귀납 원리를 증명합니다.

```coq (links := 80)
Check measure_induction : ∀ (X : Type) (f : X → nat) (A : X → Type),
  (∀ x : X, (∀ y : X, f y < f x → A y) → A x) →
  ∀ x : X, A x.

Lemma size_ind : ∀ P : com → dirs → Prop,
  (∀ c ds,
    (∀ c' ds', size c' ds' < size c ds → P c' ds') →
    P c ds) →
  (∀ c ds, P c ds).
Proof.
  intros.
  remember (fun c_ds ⇒ P (fst c_ds) (snd c_ds)) as P'.
  replace (P c ds) with (P' (c, ds)) by now rewrite HeqP'.
  eapply measure_induction with (f:=fun c_ds ⇒ size (fst c_ds) (snd c_ds)).
  intros. rewrite HeqP'.
  apply H. intros.
  remember (c', ds') as c_ds'.
  replace (P c' ds') with (P' c_ds') by now rewrite Heqc_ds', HeqP'.
  apply H₀. now rewrite Heqc_ds'.
Qed.
```

다음 재료는 귀납 가설을 사용할 때마다 `size_ind`가 만들어 내는, 크기가 감소한다는 부수 조건을 해결하기 위한 것입니다. 다음 보조정리는 그런 조건을 명령 크기와 지시 리스트 길이에 대한 각각의 더 단순한 조건으로 바꿉니다.

```coq (links := 81)
Lemma size_decreasing: ∀ c₁ ds₁ c₂ ds₂,
  (com_size c₁ < com_size c₂ ∧ length ds₁ ≤ length ds₂ ) ∨
  (com_size c₁ ≤ com_size c₂ ∧ length ds₁ < length ds₂) →
  size c₁ ds₁ < size c₂ ds₂.
Proof.
  intros c₁ ds₁ c₂ ds₂ [[Hcom Hdir] | [Hcom Hdir]];
  unfold size; lia.
Qed.
```

그런 다음 `size_decreasing` 보조정리를 바탕으로, `size` `c'` `ds'` `<` `size` `c` `ds` 꼴의 하위 목표를 자동으로 해결하는 택틱을 만듭니다. 이 택틱은 보조정리의 두 경우를 모두 시도해 보고, 그 결과로 생긴 산술 조건을 `lia`로 해결합니다.

```coq (links := 82)
Ltac size_auto :=
  try ( apply size_decreasing; left; split; simpl;
        [| repeat rewrite length_app]; lia );
  try ( apply size_decreasing; right; split; simpl;
        [| repeat rewrite length_app]; lia);
  try ( apply size_decreasing; left; split; simpl;
        [auto | repeat rewrite length_app; lia] ).
```

`size_ind`를 제대로 적용하려면 `sel_slh_flag`를 `com` `→` `dirs` `→` `Prop` 타입의 명제로 진술해야 하는데, 다음과 같이 합니다.

```coq (links := 83)
Definition sel_slh_flag_prop (c :com) (ds :dirs) :Prop :=
  ∀ L s m (b:bool) s' m' (b':bool) os,
  unused msf c →
  s msf = (if b then 1 else 0) →
  <(s, m, b, ds)> =[ sel_slh L c ]=> <(s', m', b', os)> →
  s' msf = (if b' then 1 else 0).
```

재료가 모두 갖춰졌으니, 이제 `size` 귀납법을 사용하여 `msf`에 관한 몸풀기 보조정리를 진술하고 증명할 수 있습니다.

```coq (links := 84)
Lemma sel_slh_flag : ∀ c ds,
  sel_slh_flag_prop c ds.
Proof.
  eapply size_ind. unfold sel_slh_flag_prop.
  intros c ds IH L s m b s' m' b' os Hunused Hstb Heval.
  destruct c; simpl in *; try (now inversion Heval; subst; eauto).
  - (* Asgn *)
    inversion Heval; subst. rewrite t_update_neq; tauto.
  - (* Seq *)
    invert Heval.
    apply IH in H₁; try tauto.
    + apply IH in H₁₀; try tauto. size_auto.
    + size_auto.
  - (* IF *)
    invert Heval.
    + (* Spec_If *)
      destruct (eval s be) eqn:Eqnbe.
      × invert H₁₀.
        invert H₁.
        apply IH in H₁₁; try tauto.
        { size_auto. }
        { rewrite t_update_eq. simpl. rewrite Eqnbe. assumption. }
      × (* true 경우와 비슷함 *)
        invert H₁₀.
        invert H₁.
        apply IH in H₁₁.
        { auto. }
        { size_auto. }
        { tauto. }
        { rewrite t_update_eq. simpl. rewrite Eqnbe. assumption. }
    + (* Spec_If_F; Spec_If 경우와 비슷함 *)
      destruct (eval s be) eqn:Eqnbe.
      × invert H₁₀.
        invert H₁.
        apply IH in H₁₁; try tauto.
        { size_auto. }
        { rewrite t_update_eq. simpl. rewrite Eqnbe. simpl. reflexivity. }
      × invert H₁₀.
        invert H₁.
        apply IH in H₁₁; try tauto.
        { size_auto. }
        { rewrite t_update_eq. simpl. rewrite Eqnbe. simpl. reflexivity. }
  - (* While *)
      invert Heval.
      invert H₁.
      invert H₁₁.
      + (* 추측 없음 *)
        destruct (eval s be) eqn:Eqnbe.
        × invert H₁₂.
          inversion H₁₀; subst; simpl.
          rewrite t_update_eq, Eqnbe; simpl. assumption.
        × invert H₁₂.
          assert(Hwhile: <(s'1, m'1, b'1, (ds₀ ++ ds₂)%list)>
              =[ sel_slh L <{{while be do c end}}> ]=>
              <(s', m', b', (os₃++os₂)%list)> ).
          { simpl. eapply Spec_Seq; eassumption. }
          apply IH in Hwhile; eauto.
          { size_auto. }
          { clear Hwhile; clear H₁₁.
            invert H₁.
            invert H₂. simpl in H₁₂.
            apply IH in H₁₂; try tauto.
            - size_auto.
            - rewrite t_update_eq, Eqnbe; simpl. assumption. }
      + (* 추측; 추측 없는 경우와 비슷함 *)
        destruct (eval s be) eqn:Eqnbe.
        × invert H₁₂.
          assert(Hwhile: <(s'1, m'1, b'0, (ds₀ ++ ds₂)%list)>
              =[sel_slh L <{{while be do c end}}>]=>
              <(s', m', b', (os₃++os₂)%list )>).
          { simpl. eapply Spec_Seq; eassumption. }
          apply IH in Hwhile; eauto.
          { size_auto. }
          { clear Hwhile; clear H₁₁.
            invert H₁.
            invert H₂. simpl in H₁₂.
            apply IH in H₁₂; try tauto.
            - size_auto.
            - rewrite t_update_eq, Eqnbe; simpl. reflexivity. }
        × invert H₁₂.
          inversion H₁₀; subst; simpl.
          rewrite t_update_eq, Eqnbe; simpl. reflexivity.
  - (* ALoad *)
    destruct (L x) eqn:Eqnbe.
    + invert Heval.
      invert H₁₀.
      rewrite t_update_neq; [| tauto].
      inversion H₁; subst;
      try (rewrite t_update_neq; [assumption| tauto]).
    + inversion Heval; subst;
      try (rewrite t_update_neq; [assumption| tauto]).
Qed.
```

역방향 컴파일러 정확성을 증명하기 전에 보조정리가 몇 개 더 필요합니다. 이 보조정리들은 모두, 프로그램이 사용하지 않는 변수의 값에 평가와 이상적 실행이 의존하지 않는다는 것을 나타냅니다. 이것들을 변수 `msf`에 적용하여, 강화된 프로그램은 수행하지만 원천 프로그램은 수행하지 않는 `msf` 갱신을 처리합니다.

```coq (links := 85)
Lemma eval_unused_update : ∀ X s n,
  (∀ ae, e_unused X ae →
    eval (X !-> n; s) ae = eval s ae).
Proof.
  intros X s n. induction ae; intros; simpl in *; try reflexivity.
  - rewrite t_update_neq; eauto.
  - destruct H.
    rewrite IHae1; [| tauto]. rewrite IHae2; [| tauto].
    reflexivity.
  - destruct H. destruct H₀.
    rewrite IHae1, IHae2, IHae3; auto.
Qed.

Lemma ideal_unused_overwrite: ∀ L s m b ds c s' m' b' os X n,
  unused X c →
  L ⊢i <(s, m, b, ds)> =[ c ]=> <(s', m', b', os)> →
  L ⊢i <(X !-> n; s, m, b, ds)> =[ c ]=> <(X !-> n; s', m', b', os)>.
Proof.
  intros L s m b ds c s' m' b' os X n Hu H.
  induction H; simpl in Hu.
  - (* Skip *) econstructor.
  - (* Asgn *)
    rewrite t_update_permute; [| tauto].
    econstructor. rewrite eval_unused_update; tauto.
  - (* Seq *)
    econstructor.
    + apply IHideal_eval1; tauto.
    + apply IHideal_eval2; tauto.
  - (* If *)
    rewrite <- eval_unused_update with (X:=X) (n:=n); [| tauto].
    econstructor.
    rewrite eval_unused_update; [ | tauto].
    destruct (eval s be) eqn:D; apply IHideal_eval; tauto.
  - (* If_F *)
    rewrite <- eval_unused_update with (X:=X) (n:=n); [| tauto].
    econstructor.
    rewrite eval_unused_update; [ | tauto].
    destruct (eval s be) eqn:D; apply IHideal_eval; tauto.
  - (* While *)
    econstructor. apply IHideal_eval. simpl; tauto.
  - (* ALoad *)
    rewrite t_update_permute; [| tauto]. econstructor; [ | assumption].
    rewrite eval_unused_update; tauto.
  - (* ALoad_U *)
    rewrite t_update_permute; [| tauto]. econstructor; try assumption.
    rewrite eval_unused_update; tauto.
  - (* AStore *)
    econstructor; try assumption.
    + rewrite eval_unused_update; tauto.
    + rewrite eval_unused_update; tauto.
  - (* AStore_U *)
    econstructor; try assumption.
    + rewrite eval_unused_update; tauto.
    + rewrite eval_unused_update; tauto.
Qed.

Lemma ideal_unused_update : ∀ L s m b ds c s' m' b' os X n,
  unused X c →
  L ⊢i <(X !-> n; s, m, b, ds)> =[ c ]=> <(X !-> n; s', m', b', os)> →
  L ⊢i <(s, m, b, ds)> =[ c ]=> <(X !-> s X; s', m', b', os)>.
Proof.
  intros L s m b ds c s' m' b' os X n Hu Heval.
  eapply ideal_unused_overwrite with (X:=X) (n:=(s X)) in Heval; [| assumption].
  repeat rewrite t_update_shadow in Heval.
  rewrite t_update_same in Heval. assumption.
Qed.

Lemma ideal_unused_update_rev : ∀ L s m b ds c s' m' b' os X n,
  unused X c →
  L ⊢i <(s, m, b, ds)> =[ c ]=> <(X!-> s X; s', m', b', os)> →
  L ⊢i <(X !-> n; s, m, b, ds)> =[ c ]=> <(X !-> n; s', m', b', os)>.
Proof.
  intros L s m b ds c s' m' b' os X n Hu H.
  eapply ideal_unused_overwrite in H; [| eassumption].
  rewrite t_update_shadow in H. eassumption.
Qed.
```

역방향 컴파일러 정확성 증명도 앞에서와 같은 이유로 `size_ind`를 사용합니다. 각 경우에 이 증명은 주어진 원천 구문에 대해 `sel_slh`가 내놓는 코드를 계산하고, 그 코드의 실행을 역전하여 각 조각의 실행으로 나눈 다음, 그것들로부터 원천 프로그램의 이상적 실행을 다시 조립합니다. 전제 `s` `msf` `=` `(if` `b` `then` `1` `else` `0)`은 `msf`가 추측 실패 비트를 올바르게 반영한다는 핵심 불변식입니다. 이 불변식 덕분에 강화된 프로그램이 수행하는 마스킹(`(msf` `≠` `0)` `?` `0` `:` `x`)이 이상적 의미론에 내장된 마스킹과 일치합니다. 순차 실행 때문에 강화된 프로그램의 앞부분이 이미 실행된 경우에는, 몸풀기 보조정리 `sel_slh_flag`가 중간 상태에서 이 불변식을 다시 세워 주므로 프로그램의 나머지 부분에 귀납 가설을 적용할 수 있습니다.

```coq (links := 86)
Definition sel_slh_compiler_correctness_prop (c:com) (ds:dirs) : Prop :=
  ∀ L s m (b: bool) s' m' b' os,
  unused msf c →
  s msf = (if b then 1 else 0) →
  <(s, m, b, ds)> =[ sel_slh L c ]=> <(s', m', b', os)> →
  L ⊢i <(s, m, b, ds)> =[ c ]=> <(msf !-> s msf; s', m', b', os)>.

Lemma sel_slh_compiler_correctness : ∀ c ds,
  sel_slh_compiler_correctness_prop c ds.
Proof.
  apply size_ind. unfold sel_slh_compiler_correctness_prop.
  intros c ds IH L s m b s' m' b' os Hunused Hstb Heval.
  destruct c; simpl in *; invert Heval;
  try (destruct (L x); discriminate).
  - (* Skip *)
    rewrite t_update_same. apply Ideal_Skip.
  - (* Asgn *)
    rewrite t_update_permute; [| tauto].
    rewrite t_update_same.
    constructor. reflexivity.
  - (* Seq *)
    eapply Ideal_Seq.
    + apply IH in H₁; try tauto.
      × eassumption.
      × size_auto.
    + apply sel_slh_flag in H₁ as Hstb'0; try tauto.
      apply IH in H₁₀; try tauto.
      × eapply ideal_unused_update_rev; try tauto.
      × size_auto.
  (* IF *)
  - (* 추측 없음 *)
    destruct (eval s be) eqn:Eqnbe; invert H₁₀; invert H₁; simpl in ×.
    + apply IH in H₁₁; try tauto.
      × rewrite <- Eqnbe. apply Ideal_If. rewrite Eqnbe in ×.
        rewrite t_update_same in H₁₁. apply H₁₁.
      × size_auto.
      × rewrite t_update_eq. rewrite Eqnbe. assumption.
    + (* false 경우와 비슷함 *)
      apply IH in H₁₁; try tauto.
      × rewrite <- Eqnbe. apply Ideal_If. rewrite Eqnbe in ×.
        rewrite t_update_same in H₁₁. apply H₁₁.
      × size_auto.
      × rewrite t_update_eq. rewrite Eqnbe. assumption.
  - (* 추측 *)
    destruct (eval s be) eqn:Eqnbe; inversion H₁₀; inversion H₁;
    subst; simpl in *; clear H₁₀; clear H₁; rewrite Eqnbe in H₁₁.
    + rewrite <- Eqnbe. apply Ideal_If_F. rewrite Eqnbe. apply IH in H₁₁; try tauto.
      × rewrite t_update_eq in H₁₁.
        apply ideal_unused_update in H₁₁; try tauto.
      × size_auto.
    + (* false 경우와 비슷함 *)
      rewrite <- Eqnbe. apply Ideal_If_F. rewrite Eqnbe. apply IH in H₁₁; try tauto.
      × rewrite t_update_eq in H₁₁.
        apply ideal_unused_update in H₁₁; try tauto.
      × size_auto.
  - (* While *)
    eapply Ideal_While.
    invert H₁.
    invert H₁₁; simpl in ×.
    + (* 추측 없음 *)
      assert(Lnil: os₂ = [] ∧ ds₂ = []).
      { inversion H₁₀; subst; eauto. }
      destruct Lnil; subst; simpl.
      apply Ideal_If.
      destruct (eval s be) eqn:Eqnbe.
      × invert H₁₂.
        invert H₁₀; simpl in ×.
        rewrite Eqnbe. repeat rewrite t_update_same.
        apply Ideal_Skip.
      × invert H₁₂.
        invert H₁.
        invert H₂; simpl in ×.
        assert(Hwhile: <(s'1, m'1, b'1, ds₂)>
          =[ sel_slh L <{{while be do c end}}> ]=> <(s', m', b', os₂)> ).
        { simpl. replace ds₂ with (ds₂ ++ [])%list
            by (rewrite app_nil_r; reflexivity).
          replace os₂ with (os₂ ++ [])%list by (rewrite app_nil_r; reflexivity).
          eapply Spec_Seq; eassumption. }
        repeat rewrite app_nil_r. eapply Ideal_Seq.
        { rewrite Eqnbe in H₁₃. rewrite t_update_same in H₁₃.
          apply IH in H₁₃; try tauto.
          - eassumption.
          - size_auto. }
        { apply IH in Hwhile; auto.
          - eapply ideal_unused_update_rev; eauto.
          - size_auto.
          - apply sel_slh_flag in H₁₃; try tauto.
            rewrite t_update_eq. rewrite Eqnbe. assumption. }
    + (* 추측; 추측 없는 경우와 비슷함 *)
      assert(Lnil: os₂ = [] ∧ ds₂ = [] ∧ b' = true).
      { inversion H₁₀; subst; eauto. }
      destruct Lnil as [? [? ?]]; subst; simpl.
      apply Ideal_If_F.
      destruct (eval s be) eqn:Eqnbe.
      × invert H₁₂.
        invert H₁.
        invert H₂; simpl in ×.
        assert(Hwhile: <(s'1, m'1, b', ds₂)>
          =[ sel_slh L <{{while be do c end}}> ]=> <(s', m', true, os₂)> ).
        { simpl. replace ds₂ with (ds₂ ++ [])%list
            by (rewrite app_nil_r; reflexivity).
          replace os₂ with (os₂ ++ [])%list by (rewrite app_nil_r; reflexivity).
          eapply Spec_Seq; eassumption. }
        repeat rewrite app_nil_r. eapply Ideal_Seq.
        { rewrite Eqnbe in H₁₃.
          apply IH in H₁₃; try tauto.
          - rewrite t_update_eq in H₁₃.
            apply ideal_unused_update in H₁₃; [| tauto].
            eassumption.
          - size_auto. }
        { apply IH in Hwhile; auto.
          - rewrite Eqnbe in H₁₃.
            apply IH in H₁₃; try tauto.
            + apply ideal_unused_update_rev; eauto.
            + size_auto.
          - size_auto.
          - apply sel_slh_flag in H₁₃; try tauto.
            rewrite Eqnbe. rewrite t_update_eq. reflexivity. }
      × invert H₁₂.
        invert H₁₀; simpl in ×.
        rewrite Eqnbe. rewrite t_update_shadow. rewrite t_update_same.
        apply Ideal_Skip.
  (* ALoad *)
  - (* Spec_ALoad; 공개 *)
    destruct (L x) eqn:Heq; try discriminate H.
    injection H; intros; subst; clear H.
    inversion H₁; clear H₁; subst. rewrite <- app_nil_r in ×.
    inversion H₀; clear H₀; subst; simpl in ×.
    × (* Ideal_ALoad *)
      rewrite t_update_neq; [| tauto]. rewrite Hstb.
      rewrite t_update_shadow. rewrite t_update_permute; [| tauto].
      rewrite t_update_eq. simpl.
      rewrite <- Hstb at 1. rewrite t_update_same.
      replace (not_zero (bool_to_nat (negb (not_zero
        (bool_to_nat ((if b' then 1 else 0) =? 0)%nat)) || not_zero 0)))
        with (b' && (L x =? public))
          by (rewrite Heq; destruct b'; simpl; reflexivity).
        eapply Ideal_ALoad; eauto.
    × (* Ideal_ALoad_U *)
      rewrite t_update_neq; [| tauto]. rewrite Hstb.
      rewrite t_update_shadow. rewrite t_update_permute; [| tauto].
      simpl. rewrite <- Hstb at 1. rewrite t_update_same.
      replace (x !-> 0; s)
        with (x !-> if L x =? public then 0 else (m' a').[i']; s)
        by (rewrite Heq; reflexivity).
      eapply Ideal_ALoad_U; eauto.
  - (* Spec_ALoad; 비밀*)
    destruct (L x) eqn:Heq; try discriminate H. inversion H; clear H; subst.
    rewrite t_update_permute; [| tauto]. rewrite t_update_same.
    replace (x !-> (m' a).[eval s i]; s)
      with (x !-> if b' && (L x =? public) then 0 else (m' a).[eval s i]; s)
        by (rewrite Heq; destruct b'; reflexivity).
    eapply Ideal_ALoad; eauto.
  - (* Spec_ALoad_U *)
    destruct (L x) eqn:Heq; try discriminate H. inversion H; clear H; subst.
    rewrite t_update_permute; [| tauto]. rewrite t_update_same.
    replace (x !-> (m' a').[i']; s)
      with (x !-> if L x =? public then 0 else (m' a').[i']; s)
        by (rewrite Heq; reflexivity).
    eapply Ideal_ALoad_U; eauto.
  (* AStore *)
  - (* Spec_AStore *)
    rewrite t_update_same. apply Ideal_AStore; tauto.
  - (* Spec_AStore_U *)
    rewrite t_update_same. apply Ideal_AStore_U; tauto.
Qed.
```

## 선택적 SLH의 추측 상수 시간 보안
%%%
tag := "SpecCT-lab124"
number := false
%%%

마지막으로, 컴파일러 정확성과 이상적 의미론에 대한 `spec_ct_secure`를 이용하여 `sel_slh`에 대한 `spec_ct_secure`를 증명합니다.

```coq (links := 87)
Theorem sel_slh_spec_ct_secure :
  ∀ L LA c s₁ s₂ m₁ m₂ s₁' s₂' m₁' m₂' b₁' b₂' os₁ os₂ ds,
  L ;; LA ⊢ct- c →
  unused msf c →
  s₁ msf = 0 →
  s₂ msf = 0 →
  pub_equiv L s₁ s₂ →
  pub_equiv LA m₁ m₂ →
  <(s₁, m₁, false, ds)> =[ sel_slh L c ]=> <(s₁', m₁', b₁', os₁)> →
  <(s₂, m₂, false, ds)> =[ sel_slh L c ]=> <(s₂', m₂', b₂', os₂)> →
  os₁ = os₂.
Proof.
  intros L LA c s₁ s₂ m₁ m₂ s₁' s₂' m₁' m₂' b₁' b₂' os₁ os₂ ds
    Hwt Hunused Hs1b Hs2b Hequiv Haequiv Heval1 Heval2.
  eapply sel_slh_compiler_correctness in Heval1; try assumption.
  eapply sel_slh_compiler_correctness in Heval2; try assumption.
  eapply ideal_spec_ct_secure; eauto.
Qed.
```

## 이 선택적 SLH 형식화는 이미 연구 수준입니다
%%%
tag := "SpecCT-lab125"
number := false
%%%

위에서 우리가 한 일은 이 과정에서 배운 아이디어를 사용하여 한 연구 논문, Spectre Declassified {anchorRef "Bib-Shivakumar-et_al_2023a"}[\[Shivakumar et al 2023a\]]의 핵심을 기계화한 것입니다.

이 기계화는 더 강력한 SLH 변형을 사용해 (CCT가 아닌) _임의의_ 프로그램의 보안을 향상시키는 더 최근의 논문 두 편의 기반이 되었습니다.

* 더 강력한 SLH 변형 {anchorRef "Bib-Zhang-et_al_2023"}[\[Zhang et al 2023\]]을 형식화하고 상대적 보안을 증명했습니다. 즉 강화된 프로그램은 추측 실행 중에도 원천 프로그램이 순차적으로 실행될 때 누출하는 것보다 더 많이 누출해서는 안 됩니다. 하지만 모든 곳을 강화하면 느려질 수 있으므로, 여전히 선택적으로 하는 것이 도움이 됩니다 {anchorRef "Bib-Baumann-et_al_2025"}[\[Baumann et al 2025\]].

* 또한 추측에 의한 제어 흐름 탈취 공격(Spectre BTB와 RSB)을 막는 보호 기법의 기반으로도 SLH를 사용했습니다 {anchorRef "Bib-Baumann-et_al_2026"}[\[Baumann et al 2026\]].

# 추측 의미론을 위한 모나드 인터프리터 (선택 사항; 설명 없음)
%%%
tag := "SpecCT-lab126"
file := "Monadic-interpreter-for-speculative-semantics-optional-text"
number := false
%%%

```coq (links := 88)
Module SpecCTInterpreter.
```

예제를 증명하기 위해 평가 유도를 손으로 구성하는 것은 시간이 매우 많이 들기 때문에, 예제 증명을 단순하게 만드는 데 쓸 수 있는 건전한 모나드 인터프리터를 도입합니다.

아래의 Rocq 개발은 완전하지만 그에 대한 설명 글은 빠져 있습니다. 모나드 인터프리터에 익숙하지 않은 독자는 이 절을 건너뛰어도 괜찮습니다.

```coq (links := 89)
Definition prog_st : Type :=  state × mem × bool × dirs × obs.

Inductive output_st (A : Type): Type :=
| OST_Error : output_st A
| OST_OutOfFuel : output_st A
| OST_Finished : A → prog_st → output_st A.

Definition evaluator (A : Type): Type := prog_st → (output_st A).
Definition interpreter : Type := evaluator unit.

Definition ret {A : Type} (value : A) : evaluator A :=
  fun (pst: prog_st) ⇒ OST_Finished A value pst.

Definition bind {A : Type} {B : Type}
    (e : evaluator A) (f : A → evaluator B): evaluator B :=
  fun (pst: prog_st) ⇒
    match e pst with
    | OST_Finished _ value (s', m', b', ds', os₁)  ⇒
        match (f value) (s', m', b', ds', os₁) with
        | OST_Finished _ value (s'', m'', b'', ds'', os₂) ⇒
            OST_Finished B value (s'', m'', b'', ds'', os₂)
        | ret ⇒ ret
        end
    | OST_Error _ ⇒ OST_Error B
    | OST_OutOfFuel _ ⇒ OST_OutOfFuel B
    end.

Notation "e >>= f" := (bind e f) (at level 58, left associativity).
Notation "e >> f" := (bind e (fun _ ⇒ f)) (at level 58, left associativity).
```

## 개별 명령어를 위한 보조 함수
%%%
tag := "SpecCT-lab127"
number := false
%%%

```coq (links := 90)
Definition finish : interpreter := ret tt.

Definition get_var (name : string): evaluator nat :=
  fun (pst : prog_st) ⇒
    let
      '(s, _, _, _, _) := pst
    in
      ret (s name) pst.

Definition set_var (name : string) (value : nat) : interpreter :=
  fun (pst: prog_st) ⇒
    let
      '(s, m, b, ds, os) := pst
    in
      let
        new_st := (name !-> value; s)
      in
        finish (new_st, m, b, ds, os).

Definition get_arr (name : string): evaluator (list nat) :=
  fun (pst: prog_st) ⇒
    let
      '(_, m, _, _, _) := pst
    in
      ret (m name) pst.

Definition set_arr (name : string) (value : list nat) : interpreter :=
  fun (pst : prog_st) ⇒
    let '(s, m, b, ds, os) := pst in
    let new_m := (name !-> value ; m) in
    finish (s, new_m, b, ds, os).

Definition start_speculating : interpreter :=
  fun (pst : prog_st) ⇒
    let '(s, m, _, ds, os) := pst in
    finish (s, m, true, ds, os).

Definition is_speculating : evaluator bool :=
  fun (pst : prog_st) ⇒
    let '(_, _, b, _, _) := pst in
    ret b pst.

Definition eval_exp (a : exp) : evaluator nat :=
  fun (pst: prog_st) ⇒
    let '(s, _, _, _, _) := pst in
    let v := eval s a in
    ret v pst.

Definition raise_error : interpreter :=
  fun _ ⇒ OST_Error unit.

Definition observe (o : observation) : interpreter :=
  fun (pst : prog_st) ⇒
    let '(s, m, b, ds, os) := pst in
    OST_Finished unit tt (s, m, b, ds, (os ++ [o])%list).

Definition fetch_direction : evaluator (option direction) :=
  fun (pst : prog_st) ⇒
    let '(s, m, b, ds, os) := pst in
    match ds with
    | d::ds' ⇒
        ret (Some d) (s, m, b, ds', os)
    | [] ⇒ ret None (s, m, b, [], os)
    end.
```

## 실제 추측 인터프리터
%%%
tag := "SpecCT-lab128"
number := false
%%%

```coq (links := 91)
Fixpoint spec_eval_engine_aux (fuel : nat) (c : com) : interpreter :=
  match fuel with
  | O ⇒ fun _ ⇒ OST_OutOfFuel unit
  | S fuel ⇒
    match c with
    | <{ skip }> ⇒ finish
    | <{ x := e }> ⇒ eval_exp e >>= fun v ⇒ set_var x v
    | <{ c₁ ; c₂ }> ⇒
        spec_eval_engine_aux fuel c₁ >>
        spec_eval_engine_aux fuel c₂
    | <{ if be then ct else cf end }> ⇒
        eval_exp be >>= fun bool_value ⇒
          observe (OBranch (not_zero bool_value)) >> fetch_direction >>=
        fun dop ⇒
          match dop with
          | Some DStep ⇒
              if not_zero bool_value then spec_eval_engine_aux fuel ct
              else spec_eval_engine_aux fuel cf
          | Some DForce ⇒
              start_speculating >>
              if not_zero bool_value then spec_eval_engine_aux fuel cf
              else spec_eval_engine_aux fuel ct
          | _ ⇒ raise_error
          end
    | <{ while be do c end }> ⇒
        spec_eval_engine_aux fuel <{if be then (c; while be do c end) else skip end}>
    | <{ x <- a[ie] }> ⇒
        eval_exp ie >>= fun i ⇒ observe (OALoad a i) >> get_arr a >>=
        fun arr_a ⇒ is_speculating >>= fun b ⇒ fetch_direction >>=
        fun dop ⇒
          match dop with
          | Some DStep ⇒
              if (i <? List.length arr_a)%nat then set_var x (arr_a.[i])
              else raise_error
          | Some (DLoad a' i') ⇒
              get_arr a' >>= fun arr_a' ⇒
                if negb (i <? List.length arr_a)%nat
                   && (i' <? List.length arr_a')%nat && b then
                  set_var x (arr_a'.[i'])
                else raise_error
          | _ ⇒ raise_error
          end
    | <{ a[ie] <- e }> ⇒
        eval_exp ie >>= fun i ⇒ observe (OAStore a i) >> get_arr a >>=
        fun arr_a ⇒ eval_exp e >>= fun n ⇒ is_speculating >>=
        fun b ⇒ fetch_direction >>=
        fun dop ⇒
          match dop with
          | Some DStep ⇒
              if (i <? List.length arr_a)%nat then set_arr a (arr_a.[i <- n])
              else raise_error
          | Some (DStore a' i') ⇒
              get_arr a' >>= fun arr_a' ⇒
                if negb (i <? List.length arr_a)%nat
                   && (i' <? List.length arr_a')%nat && b then
                  set_arr a' (arr_a'.[i' <- n])
                else raise_error
          | _ ⇒ raise_error
          end
    end
end.

Definition compute_fuel (c :com) (ds :dirs) : nat :=
  2 +
    match ds with
    | [] ⇒ com_size c
    | _ ⇒ length ds × com_size c
    end.

Definition spec_eval_engine (c : com) (s : state) (m : mem) (b : bool) (ds : dirs)
      : option (state × mem × bool × obs) :=
    match spec_eval_engine_aux (compute_fuel c ds) c (s, m, b, ds, []) with
    | OST_Finished _ _ (s', m', b', ds', os) ⇒
        if ((length ds') =? 0)%nat then Some (s', m', b', os)
        else None
    | _ ⇒ None
    end.
```

## 인터프리터의 건전성
%%%
tag := "SpecCT-lab129"
number := false
%%%

```coq (links := 92)
Lemma ltb_reflect : ∀ n m :nat,
  reflect (n < m) (n <? m)%nat.
Proof.
  intros n m. apply iff_reflect. rewrite ltb_lt. reflexivity.
Qed.

Lemma eqb_reflect: ∀ n m :nat,
  reflect (n = m ) (n =? m)%nat.
Proof.
  intros n m. apply iff_reflect. rewrite eqb_eq. reflexivity.
Qed.

Lemma spec_eval_engine_aux_sound : ∀ n c s m b ds os s' m' b' ds' os' u,
  spec_eval_engine_aux n c (s, m, b, ds, os)
    = OST_Finished unit u (s', m', b', ds', os') →
  (∃ dsn osn,
  (dsn++ds')%list = ds ∧ (os++osn)%list = os' ∧
      <(s, m, b, dsn)> =[ c ]=> <(s', m', b', osn)> ).
Proof.
  induction n as [| n' IH]; intros c s m b ds os s' m' b' ds' os' u Haux;
  simpl in Haux; [discriminate |].
  destruct c as [| X e | c₁ c₂ | be ct cf | be cw | X a ie | a ie e ] eqn:Eqnc;
  unfold ">>=" in Haux; simpl in Haux.
  - (* Skip *)
    inversion Haux; subst.
    ∃ []; ∃ []; split;[| split].
    + reflexivity.
    + rewrite app_nil_r. reflexivity.
    + apply Spec_Skip.
  - (* Asgn *)
    simpl in Haux. inversion Haux; subst.
    ∃ []; ∃ []; split;[| split].
    + reflexivity.
    + rewrite app_nil_r. reflexivity.
    + apply Spec_Asgn. reflexivity.
  - destruct (spec_eval_engine_aux _ c₁ _) eqn:Hc₁;
    try discriminate; simpl in Haux.
    destruct p as [[[[stm mm] bm] dsm] osm]; simpl in Haux.
    destruct (spec_eval_engine_aux _ c₂ _) eqn:Hc₂;
    try discriminate; simpl in Haux.
    destruct p as [[[[s'' m''] bt] dst] ost]; simpl in Haux.
    apply IH in Hc₁. destruct Hc₁ as [ds₁ [ os₁ [Hds1 [Hos1 Heval1]]]].
    apply IH in Hc₂. destruct Hc₂ as [ds₂ [ os₂ [Hds2 [Hos2 Heval2]]]].
    inversion Haux; subst. ∃ (ds₁++ds₂)%list; ∃ (os₁++os₂)%list;
    split; [| split].
    + rewrite <- app_assoc. reflexivity.
    + rewrite <- app_assoc. reflexivity.
    + eapply Spec_Seq; eauto.
  - (* IF *)
    destruct ds as [| d ds_tl] eqn:Eqnds; simpl in Haux; try discriminate.
    destruct d eqn:Eqnd; try discriminate; simpl in Haux.
    + (* DStep *)
      destruct (eval s be) eqn:Eqnbe.
      × unfold obs, dirs, not_zero in Haux. simpl in Haux.
        destruct (spec_eval_engine_aux n' cf
                    (s, m, b, ds_tl, (os ++ [OBranch false])%list))
          eqn:Hcf;
        try discriminate; simpl in Haux.
        destruct p as [[[[s'' m''] bt] dst] ost]; simpl in Haux.
        inversion Haux; subst. apply IH in Hcf.
        destruct Hcf as [dst [ ost [Hds [Hos Heval]]]].
        ∃ (DStep :: dst); ∃ ([OBranch false]++ost)%list; split;[| split].
        { simpl. rewrite Hds. reflexivity. }
        { rewrite app_assoc. rewrite Hos. reflexivity. }
        { erewrite <- not_zero_eval_O; [| eassumption].
          apply Spec_If. rewrite Eqnbe. apply Heval. }
      × unfold obs, dirs, not_zero in Haux. simpl in Haux.
        destruct (spec_eval_engine_aux n' ct
                    (s, m, b, ds_tl, (os ++ [OBranch true])%list))
          eqn:Hct;
        try discriminate; simpl in Haux.
        destruct p as [[[[s'' m''] bt] dst] ost]; simpl in Haux.
        inversion Haux; subst. apply IH in Hct.
        destruct Hct as [dst [ ost [Hds [Hos Heval]]]].
        ∃ (DStep :: dst); ∃ ([OBranch true]++ost)%list; split;[| split].
        { simpl. rewrite Hds. reflexivity. }
        { rewrite app_assoc. rewrite Hos. reflexivity. }
        { erewrite <- not_zero_eval_S; [| eassumption].
          apply Spec_If. rewrite Eqnbe. apply Heval. }
    + (* DForce *)
      destruct (eval s be) eqn:Eqnbe.
      × unfold obs, dirs, not_zero in Haux. simpl in Haux.
        destruct (spec_eval_engine_aux n' ct
                    (s, m, true, ds_tl, (os ++ [OBranch false])%list))
          eqn:Hcf;
        try discriminate; simpl in Haux.
        destruct p as [[[[s'' m''] bt] dst] ost]; simpl in Haux.
        inversion Haux; subst. apply IH in Hcf.
        destruct Hcf as [dst [ ost [Hds [Hos Heval]]]].
        assert (b' = true)
          by (eapply speculation_bit_monotonic; [apply Heval|reflexivity]).
        subst b'.
        ∃ (DForce :: dst); ∃ ([OBranch false]++ost)%list; split;[| split].
        { simpl. rewrite Hds. reflexivity. }
        { rewrite app_assoc. rewrite Hos. reflexivity. }
        { erewrite <- not_zero_eval_O; [| eassumption].
          apply Spec_If_F. rewrite Eqnbe. apply Heval. }
      × unfold obs, dirs, not_zero in Haux. simpl in Haux.
        destruct (spec_eval_engine_aux n' cf
                    (s, m, true, ds_tl, (os ++ [OBranch true])%list))
          eqn:Hct; try discriminate; simpl in Haux.
        destruct p as [[[[s'' m''] bt] dst] ost]; simpl in Haux.
        inversion Haux; subst. apply IH in Hct.
        destruct Hct as [dst [ ost [Hds [Hos Heval]]]].
        assert (b' = true)
          by (eapply speculation_bit_monotonic; [apply Heval|reflexivity]).
        subst b'.
        ∃ (DForce :: dst); ∃ ([OBranch true]++ost)%list; split;[| split].
        { simpl. rewrite Hds. reflexivity. }
        { rewrite app_assoc. rewrite Hos. reflexivity. }
        { replace ([OBranch true]++ost)%list
            with ([OBranch (not_zero (eval s be))]++ost)%list
            by (erewrite not_zero_eval_S; [reflexivity|eassumption]).
          apply Spec_If_F. rewrite Eqnbe. apply Heval. }
  - (* While *)
    apply IH in Haux. destruct Haux as [dst [ ost [Hds [Hos Heval]]]].
    ∃ dst; ∃ ost; split; [| split]; eauto.
  - (* ALoad *)
    destruct ds as [| d ds_tl] eqn:Eqnds; simpl in Haux; try discriminate.
    destruct d eqn:Eqnd; try discriminate; simpl in Haux.
    + (* DStep *)
      destruct (eval s ie <? Datatypes.length (m a))%nat eqn:Eqnindex;
        try discriminate.
      destruct (observe (OALoad a (eval s ie)) (s, m, b, ds_tl, os))
        eqn:Eqbobs; try discriminate;
      simpl in Haux. inversion Haux; subst.
      eexists [DStep]; eexists [OALoad a (eval s ie)];
        split;[| split]; try reflexivity.
      eapply Spec_ALoad; eauto.
      destruct (ltb_reflect (eval s ie) (length (m' a))) as [Hlt | Hgeq].
      × apply Hlt.
      × discriminate.
    + (* DForce *)
      destruct (negb (eval s ie <? Datatypes.length (m a))%nat) eqn:Eqnindex1;
      destruct ((i <? Datatypes.length (m a₀))%nat) eqn:Eqnindex2;
      destruct b eqn:Eqnb; try discriminate; simpl in Haux. inversion Haux; subst.
      eexists [DLoad a₀ i ]; eexists [OALoad a (eval s ie)];
        split;[| split]; try reflexivity.
      eapply Spec_ALoad_U; eauto.
      × destruct (ltb_reflect (eval s ie) (length (m' a))) as [Hlt | Hgeq].
        { discriminate. }
        { apply not_lt in Hgeq. apply Hgeq. }
      × destruct (ltb_reflect i (length (m' a₀))) as [Hlt | Hgeq].
        { apply Hlt. }
        { discriminate. }
  - (* AStore *)
  destruct ds as [| d ds_tl] eqn:Eqnds; simpl in Haux; try discriminate.
  destruct d eqn:Eqnd; try discriminate; simpl in Haux.
  + (* DStep *)
    destruct ((eval s ie <? Datatypes.length (m a))%nat) eqn:Eqnindex;
      try discriminate.
    destruct (observe (OAStore a (eval s ie)) (s, m, b, ds_tl, os))
      eqn:Eqbobs; try discriminate;
    simpl in Haux. inversion Haux; subst.
    eexists [DStep]; eexists [OAStore a (eval s' ie)];
      split;[| split]; try reflexivity.
    eapply Spec_AStore; eauto.
    destruct (ltb_reflect (eval s' ie) (length (m a))) as [Hlt | Hgeq].
    × apply Hlt.
    × discriminate.
  + (* DForce *)
    destruct  (negb (eval s ie <? Datatypes.length (m a))%nat) eqn:Eqnindex1;
    destruct (i <? Datatypes.length (m a₀))%nat eqn:Eqnindex2;
    destruct b eqn:Eqnb; try discriminate; simpl in Haux. inversion Haux; subst.
    eexists [DStore a₀ i]; eexists [OAStore a (eval s' ie)];
      split;[| split]; try reflexivity.
    eapply Spec_AStore_U; eauto.
    × destruct (ltb_reflect (eval s' ie) (length (m a))) as [Hlt | Hgeq].
      { discriminate. }
      {  apply not_lt in Hgeq. apply Hgeq. }
    × destruct (ltb_reflect i (length (m a₀))) as [Hlt | Hgeq].
      { apply Hlt. }
      { discriminate. }
Qed.

Theorem spec_eval_engine_sound: ∀ c s m b ds s' m' b' os',
  spec_eval_engine c s m b ds = Some (s', m', b', os') →
  <(s, m, b, ds)> =[ c ]=> <(s', m', b', os')> .
Proof.
  intros c s m b ds s' m' b' os' Hengine.
  unfold spec_eval_engine in Hengine.
  destruct (spec_eval_engine_aux _ c _) eqn:Eqnaux;
  try discriminate. destruct p as [[[[s'' m''] bt] dst] ost].
  destruct ((Datatypes.length dst =? 0)%nat) eqn:Eqnds; try discriminate.
  apply spec_eval_engine_aux_sound in Eqnaux.
  destruct Eqnaux as [dsn [osn [Hdsn [Hosn Heval]]]].
  inversion Hengine; subst. rewrite app_nil_l.
  destruct (eqb_reflect (length dst) 0) as [Heq | Hneq].
  + apply length_zero_iff_nil in Heq. rewrite Heq. rewrite app_nil_r. apply Heval.
  + discriminate.
Qed.
```

## 다시 예제가 추측 상수 시간이 아님을 보이기
%%%
tag := "SpecCT-lab130"
number := false
%%%

`spec_insecure_prog_2`를 공격하기 위해, 공격자는 `DForce`를 사용하여 네 번째 루프 반복에 들어가고, 이 반복의 범위 밖 로드 `Z` `<-` `AP[3]`을 `DLoad` `AS` `3` 지시로 유도하여 비밀 `AS.[3]`을 읽게 만듭니다. 이 값이 `X`로 흘러 들어가므로, 아래 두 실행의 관측 트레이스는 `X` `≤` `5`에 대한 마지막 분기에서 달라집니다.

```coq (links := 93)
Print spec_insecure_prog_2. (*
= <{{ X := 0;
      Y := 0;
      while Y < 3 do
        Z <- AP[Y];
        X := X + Z;
        Y := Y + 1
      end;
      if X ≤ 5 then X := 5 else skip end }}>
*)

Example spec_insecure_prog_2_is_spec_insecure :
  ~(spec_ct_secure LXYZpub LAPpub spec_insecure_prog_2).
Proof.
  unfold spec_insecure_prog_2.
  remember (__ !-> 0) as s.
  remember (AP!-> [0;1;2]; AS !-> [0;0;0;0]; __ !-> []) as m₁.
  remember (AP!-> [0;1;2]; AS !-> [4;5;6;7]; __ !-> []) as m₂.
  remember ([DStep; DStep; DStep; DStep; DStep; DStep; DForce;
             DLoad AS 3; DStep; DStep]) as ds.
  (* 두 트레이스는 마지막 분기 관측에서만 다름: *)
  remember ([OBranch true; OALoad AP 0; OBranch true; OALoad AP 1;
             OBranch true; OALoad AP 2; OBranch false; OALoad AP 3;
             OBranch false; OBranch true]) as os₁.
  remember ([OBranch true; OALoad AP 0; OBranch true; OALoad AP 1;
             OBranch true; OALoad AP 2; OBranch false; OALoad AP 3;
             OBranch false; OBranch false]) as os₂.
  intros Hsecure.
  (* 이번에는 인터프리터를 사용하여 두 실행을 계산함 *)
  assert (Heval1 : ∃ s₁' m₁' bt₁,
    <(s, m₁, false, ds)> =[ spec_insecure_prog_2 ]=> <(s₁', m₁', bt₁, os₁)>).
  { eexists; eexists; eexists. apply spec_eval_engine_sound.
    unfold spec_insecure_prog_2, spec_eval_engine; subst; simpl; reflexivity. }
  assert (Heval2 : ∃ s₂' m₂' bt₂,
    <(s, m₂, false, ds)> =[ spec_insecure_prog_2 ]=> <(s₂', m₂', bt₂, os₂)>).
  { eexists; eexists; eexists. apply spec_eval_engine_sound.
    unfold spec_insecure_prog_2, spec_eval_engine; subst; simpl; reflexivity. }
  destruct Heval1 as [s₁' [m₁' [bt₁ Heval1]]].
  destruct Heval2 as [s₂' [m₂' [bt₂ Heval2]]].
  eapply Hsecure in Heval1.
  - eapply Heval1 in Heval2. subst. discriminate Heval2.
  - apply pub_equiv_refl.
  - subst. apply pub_equiv_update_public; auto.
    apply pub_equiv_update_secret; auto.
    apply pub_equiv_refl.
Qed.
```

이 증명에서 사용한 두 관측 트레이스는 어떻게 알아냈을까요? 추측할 필요는 없었습니다. `Compute` 명령을 사용해 인터프리터에게 그냥 물어보았을 뿐입니다(여기서는 결과 중에서 관측만 남겼습니다).

```coq (links := 94)
Compute (match spec_eval_engine spec_insecure_prog_2
    (__ !-> 0) (AP!-> [0;1;2]; AS !-> [4;5;6;7]; __ !-> []) false
    [DStep; DStep; DStep; DStep; DStep; DStep; DForce;
     DLoad AS 3; DStep; DStep]
  with Some (_, _, _, os) ⇒ os | None ⇒ [] end).
```

결과는 다음과 같습니다.

```
    [OBranch true; OALoad AP 0; OBranch true; OALoad AP 1;
    OBranch true; OALoad AP 2; OBranch false; OALoad AP 3;
    OBranch false; OBranch false]
```

사실 증명이 통과하는 데 두 관측 트레이스를 일일이 적어 줄 필요는 없습니다. 그저 독자가 보기에 증명을 더 명시적으로 만들어 줄 뿐입니다. 대신 최종 상태처럼 두 트레이스도 존재 양화된 채로 두고, 증명 안에서 인터프리터가 계산하게 한 다음, 계산된 결과로부터 둘이 다르다고 결론 내릴 수도 있었습니다. 그런 증명은 더 짧겠지만, 공격자가 무엇을 관측하는지, 그리고 두 실행 사이에서 그것이 어디서 달라지는지를 더 이상 독자에게 보여 주지 못할 것입니다.

```coq (links := 95)
End SpecCTInterpreter.

(* 2026-08-24 10:13 *)
```

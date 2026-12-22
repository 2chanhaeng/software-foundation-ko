import VersoManual
import SFVerso
import PLF.LibTactics.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "LibTactics: 쓸모 있는 범용 택틱 모음" =>
%%%
tag := "LibTactics"
file := "LibTactics"
number := false
%%%

```coq
(* 이 장은 Arthur Charguéraud 가 관리합니다 *)
```

이 파일에는 Rocq 표준 배포판에 들어 있는 기본 택틱을 확장하는 택틱 모음이 들어 있습니다. 표준 택틱이 지닌 여러 한계를 극복하고, 그럼으로써 사용자가 더 짧고 더 견고한 스크립트를 쓰도록 돕는 것이 목적입니다.

시간이 지나면서 Rocq 택틱이 개선되어 언젠가는 이 파일이 쓸모없어지기를 바랍니다. 그때까지는 Rocq 를 본격적으로 쓰는 사용자라면 이 파일이 아주 유용하다고 느낄 것입니다.

이 파일에는 그 택틱들의 구현과 자세한 문서가 담겨 있습니다. SF 독자가 이 파일을 읽을 필요는 없습니다. 그 대신 LibTactic 라이브러리에서 가장 유용한 택틱들을 친절하게 소개하는 UseTactics.v 장을 읽어 보기를 권합니다.

주요 기능은 다음과 같습니다.

* 가설에 이름을 붙이는 더 편리한 문법. 도입(introduction)과 inversion 택틱이 모든 변수의 이름이 아니라 `Prop` 타입 가설의 이름만 입력으로 받습니다.

* N항 논리곱, 논리합, 존재 양화를 제대로 다룰 수 있게 해 주는 택틱. 내부 구현이 이항 명제에 기반한다는 사실을 감춰 줍니다.

* 자동화를 편리하게 지원합니다. 택틱 뒤에 "~" 나 "\*" 기호를 붙이면 생성된 하위 목표에 자동화를 호출합니다. 기호 "~" 는 `auto`를, "\*" 는 `intuition` `eauto`를 뜻합니다. 이 대응은 사용자가 바꿀 수 있습니다.

* 보조정리를 변수나 가설, 또는 둘을 섞어서 인스턴스화하는 순방향 연쇄(forward-chaining) 택틱을 제공합니다.

* 더 강력한 `apply` 구현을 제공합니다(`refine`에 기반하므로 변환과 관련해 더 잘 동작합니다).

* 표준 inversion 메커니즘이 만들어 내는 변수에 관한 등식을 치환해 주는 개선된 inversion 택틱. 게다가 다음도 지원합니다.

의존 타입을 가진 등식의 제거(증명 무관성의 약한 형태인 공리 `K`가 필요합니다).

* 증명을 쓸 때 시간을 아껴 주는 택틱. 가설이나 하위 목표를 단언하는 택틱과, 가설을 지우고 이름을 바꾸고 정렬하는 개선된 택틱이 있습니다.

외부 기여:

* `forward` 택틱의 아이디어를 제공한 Xavier Leroy 에게 감사드립니다

* `rapply`의 구현 기법을 제공한 Georges Gonthier 에게 감사드립니다

```coq (links := 1)
Set Implicit Arguments.

From Stdlib Require Import List.

Declare Scope ltac_scope.
```

# Stdlib 바로잡기
%%%
tag := "LibTactics-lab569"
file := "Fixing-Stdlib"
number := false
%%%

```coq
(* LibBool 의 힌트 trans_eq_bool 을 꼭 제거해야 합니다.
   그러지 않으면 eauto 가 극적으로 느려집니다:
  Lemma test : forall b, b = false.
  time eauto 7. (* 실패하는 데 4초가 넘게 걸립니다! *) *)

#[global]
Remove Hints Bool.trans_eq_bool : core.
```

# Ltac 프로그래밍 도구
%%%
tag := "LibTactics-lab570"
file := "Tools-for-Programming-with-Ltac"
number := false
%%%

## 항등 연속
%%%
tag := "LibTactics-lab571"
number := false
%%%

```coq
Ltac idcont tt :=
  idtac.
```

## 택틱을 위한 타입 없는 인자
%%%
tag := "LibTactics-lab572"
number := false
%%%

Rocq 의 어떤 값이든 `Boxer` 타입으로 포장할 수 있습니다. 택틱을 구현할 때 Rocq 계산을 활용하는 데 유용합니다.

```coq (links := 2)
Inductive Boxer : Type :=
  | boxer : ∀ (A:Type), A → Boxer.
```

## 택틱을 위한 선택적 인자
%%%
tag := "LibTactics-lab573"
number := false
%%%

`ltac_no_arg`는 택틱 정의에서 선택적 인자를 흉내 내는 데 쓸 수 있는 상수입니다. 택틱을 호출할 때 `mytactic` `ltac_no_arg`처럼 쓰고, 인자가 주어졌는지 검사할 때는 `match` `arg` `with` `ltac_no_arg` `⇒` `..`나 `match` `type` `of` `arg` `with` `ltac_No_arg` `⇒` `..`를 씁니다.

```coq (links := 3)
Inductive ltac_No_arg : Set :=
  | ltac_no_arg : ltac_No_arg.
```

## 택틱을 위한 와일드카드 인자
%%%
tag := "LibTactics-lab574"
number := false
%%%

`ltac_wild`는 택틱 정의에서 와일드카드 인자를 흉내 내는 데 쓸 수 있는 상수입니다. 표기법은 `__`입니다.

```coq (links := 4)
Inductive ltac_Wild : Set :=
  | ltac_wild : ltac_Wild.

Notation "'__'" := ltac_wild : ltac_scope.
```

`ltac_wilds`는 와일드카드 `N`개의 나열을 흉내 내는 데 주로 쓰는 또 다른 상수로, `N`은 문맥에 따라 적절히 정해집니다. 표기법은 `___`입니다.

```coq (links := 5)
Inductive ltac_Wilds : Set :=
  | ltac_wilds : ltac_Wilds.

Notation "'___'" := ltac_wilds : ltac_scope.

Open Scope ltac_scope.
```

## 위치 표지
%%%
tag := "LibTactics-lab575"
number := false
%%%

`ltac_Mark`와 `ltac_mark`는 택틱이 문맥이나 목표의 특정 위치를 표시하는 보초(sentinel)로 쓰는 더미 정의입니다.

```coq (links := 6)
Inductive ltac_Mark : Type :=
  | ltac_mark : ltac_Mark.
```

`gen_until_mark`는 문맥의 가설에 대해 맨 아래부터 `generalize`를 반복하다가 `Mark` 타입의 가설에 닿으면 바로 멈춥니다. 문맥에 `Mark`가 없으면 실패합니다.

```coq (links := 7)
Ltac gen_until_mark :=
  match goal with H: ?T ⊢ _ ⇒
  match T with
  | ltac_Mark ⇒ clear H
  | _ ⇒ generalize H; clear H; gen_until_mark
  end end.
```

`gen_until_mark_with_processing` `F`는 `gen_until_mark`와 비슷하지만, 각 가설을 일반화하기 직전에 그 가설에 대해 `F`를 호출한다는 점이 다릅니다. 가설을 가공할 때 유용합니다.

```coq (links := 8)
Ltac gen_until_mark_with_processing cont :=
  match goal with H: ?T ⊢ _ ⇒
  match T with
  | ltac_Mark ⇒ clear H
  | _ ⇒ cont H; generalize H; clear H;
         gen_until_mark_with_processing cont
  end end.
```

`intro_until_mark`는 `Mark` 타입의 가설에 닿을 때까지 `intro`를 반복합니다. 가설 `Mark`는 버립니다. 목표에 `Mark`가 가설로 나타나지 않으면 실패합니다.

```coq (links := 9)
Ltac intro_until_mark :=
  match goal with
  | ⊢ (ltac_Mark → _) ⇒ intros _
  | _ ⇒ intro; intro_until_mark
  end.
```

## 택틱을 위한 인자 리스트
%%%
tag := "LibTactics-lab576"
number := false
%%%

ltac 에서 Rocq 값의 리스트를 다룰 때는 `list` `Boxer` 타입의 데이터를 씁니다. 값 `v₁`부터 `vN`까지를 담은 리스트를 만드는 표기법은 `>>` `v₁` `v₂` `...` `vN`입니다.

```coq (links := 10)
(* 참고: 재귀적 표기법을 써 볼 수도 있습니다 *)

Notation "'>>'" :=
  (@nil Boxer)
  (at level 0)
  : ltac_scope.
Notation "'>>' v₁" :=
  ((boxer v₁)::nil)
  (at level 0, v₁ at level 0)
  : ltac_scope.
Notation "'>>' v₁ v₂" :=
  ((boxer v₁)::(boxer v₂)::nil)
  (at level 0, v₁ at level 0, v₂ at level 0)
  : ltac_scope.
Notation "'>>' v₁ v₂ v₃" :=
  ((boxer v₁)::(boxer v₂)::(boxer v₃)::nil)
  (at level 0, v₁ at level 0, v₂ at level 0, v₃ at level 0)
  : ltac_scope.
Notation "'>>' v₁ v₂ v₃ v₄" :=
  ((boxer v₁)::(boxer v₂)::(boxer v₃)::(boxer v₄)::nil)
  (at level 0, v₁ at level 0, v₂ at level 0, v₃ at level 0,
   v₄ at level 0)
  : ltac_scope.
Notation "'>>' v₁ v₂ v₃ v₄ v₅" :=
  ((boxer v₁)::(boxer v₂)::(boxer v₃)::(boxer v₄)::(boxer v₅)::nil)
  (at level 0, v₁ at level 0, v₂ at level 0, v₃ at level 0,
   v₄ at level 0, v₅ at level 0)
  : ltac_scope.
Notation "'>>' v₁ v₂ v₃ v₄ v₅ v₆" :=
  ((boxer v₁)::(boxer v₂)::(boxer v₃)::(boxer v₄)::(boxer v₅)
   ::(boxer v₆)::nil)
  (at level 0, v₁ at level 0, v₂ at level 0, v₃ at level 0,
   v₄ at level 0, v₅ at level 0, v₆ at level 0)
  : ltac_scope.
Notation "'>>' v₁ v₂ v₃ v₄ v₅ v₆ v₇" :=
  ((boxer v₁)::(boxer v₂)::(boxer v₃)::(boxer v₄)::(boxer v₅)
   ::(boxer v₆)::(boxer v₇)::nil)
  (at level 0, v₁ at level 0, v₂ at level 0, v₃ at level 0,
   v₄ at level 0, v₅ at level 0, v₆ at level 0, v₇ at level 0)
  : ltac_scope.
Notation "'>>' v₁ v₂ v₃ v₄ v₅ v₆ v₇ v₈" :=
  ((boxer v₁)::(boxer v₂)::(boxer v₃)::(boxer v₄)::(boxer v₅)
   ::(boxer v₆)::(boxer v₇)::(boxer v₈)::nil)
  (at level 0, v₁ at level 0, v₂ at level 0, v₃ at level 0,
   v₄ at level 0, v₅ at level 0, v₆ at level 0, v₇ at level 0,
   v₈ at level 0)
  : ltac_scope.
Notation "'>>' v₁ v₂ v₃ v₄ v₅ v₆ v₇ v₈ v₉" :=
  ((boxer v₁)::(boxer v₂)::(boxer v₃)::(boxer v₄)::(boxer v₅)
   ::(boxer v₆)::(boxer v₇)::(boxer v₈)::(boxer v₉)::nil)
  (at level 0, v₁ at level 0, v₂ at level 0, v₃ at level 0,
   v₄ at level 0, v₅ at level 0, v₆ at level 0, v₇ at level 0,
   v₈ at level 0, v₉ at level 0)
  : ltac_scope.
Notation "'>>' v₁ v₂ v₃ v₄ v₅ v₆ v₇ v₈ v₉ v₁₀" :=
  ((boxer v₁)::(boxer v₂)::(boxer v₃)::(boxer v₄)::(boxer v₅)
   ::(boxer v₆)::(boxer v₇)::(boxer v₈)::(boxer v₉)::(boxer v₁₀)::nil)
  (at level 0, v₁ at level 0, v₂ at level 0, v₃ at level 0,
   v₄ at level 0, v₅ at level 0, v₆ at level 0, v₇ at level 0,
   v₈ at level 0, v₉ at level 0, v₁₀ at level 0)
  : ltac_scope.
Notation "'>>' v₁ v₂ v₃ v₄ v₅ v₆ v₇ v₈ v₉ v₁₀ v₁₁" :=
  ((boxer v₁)::(boxer v₂)::(boxer v₃)::(boxer v₄)::(boxer v₅)
   ::(boxer v₆)::(boxer v₇)::(boxer v₈)::(boxer v₉)::(boxer v₁₀)
   ::(boxer v₁₁)::nil)
  (at level 0, v₁ at level 0, v₂ at level 0, v₃ at level 0,
   v₄ at level 0, v₅ at level 0, v₆ at level 0, v₇ at level 0,
   v₈ at level 0, v₉ at level 0, v₁₀ at level 0, v₁₁ at level 0)
  : ltac_scope.
Notation "'>>' v₁ v₂ v₃ v₄ v₅ v₆ v₇ v₈ v₉ v₁₀ v₁₁ v₁₂" :=
  ((boxer v₁)::(boxer v₂)::(boxer v₃)::(boxer v₄)::(boxer v₅)
   ::(boxer v₆)::(boxer v₇)::(boxer v₈)::(boxer v₉)::(boxer v₁₀)
   ::(boxer v₁₁)::(boxer v₁₂)::nil)
  (at level 0, v₁ at level 0, v₂ at level 0, v₃ at level 0,
   v₄ at level 0, v₅ at level 0, v₆ at level 0, v₇ at level 0,
   v₈ at level 0, v₉ at level 0, v₁₀ at level 0, v₁₁ at level 0,
   v₁₂ at level 0)
  : ltac_scope.
Notation "'>>' v₁ v₂ v₃ v₄ v₅ v₆ v₇ v₈ v₉ v₁₀ v₁₁ v₁₂ v₁₃" :=
  ((boxer v₁)::(boxer v₂)::(boxer v₃)::(boxer v₄)::(boxer v₅)
   ::(boxer v₆)::(boxer v₇)::(boxer v₈)::(boxer v₉)::(boxer v₁₀)
   ::(boxer v₁₁)::(boxer v₁₂)::(boxer v₁₃)::nil)
  (at level 0, v₁ at level 0, v₂ at level 0, v₃ at level 0,
   v₄ at level 0, v₅ at level 0, v₆ at level 0, v₇ at level 0,
   v₈ at level 0, v₉ at level 0, v₁₀ at level 0, v₁₁ at level 0,
   v₁₂ at level 0, v₁₃ at level 0)
  : ltac_scope.
```

`list_boxer_of` 택틱은 항 `E`를 입력받아 다음 규칙에 따라 "list boxer" 타입의 항을 돌려줍니다.

* `E`가 이미 "list Boxer" 타입이면 `E`를 그대로 돌려줍니다.

* 그렇지 않으면 리스트 `(boxer` `E)::nil`을 돌려줍니다.

```coq (links := 11)
Ltac list_boxer_of E :=
  match type of E with
  | List.list Boxer ⇒ constr:(E)
  | _ ⇒ constr:((boxer E)::nil)
  end.
```

## 보조정리 데이터베이스
%%%
tag := "LibTactics-lab577"
number := false
%%%

힌트 기능을 이용해 항을 항으로 대응시키는 데이터베이스를 구현합니다. 새 데이터베이스를 선언하려면 `Definition` `mydatabase` `:=` `True.`와 같이 정의를 하나 만듭니다.

그런 다음 `mykey`를 `myvalue`에 대응시키려면 `Hint` `Extern` `1` `(Register` `mydatabase` `mykey)` `⇒` `Provide` `myvalue.`라는 힌트를 씁니다.

마지막으로 어떤 키에 연관된 값을 조회하려면 `ltac_database_get` `mydatabase` `mykey` 택틱을 실행합니다. 그러면 목표의 머리에 항 `myvalue`가 놓입니다. 그다음 `intro`로 이름을 붙여 활용할 수 있습니다.

```coq (links := 12)
Inductive Ltac_database_token : Prop := ltac_database_token.

Definition ltac_database (D:Boxer) (T:Boxer) (A:Boxer) := Ltac_database_token.

Notation "'Register' D T" := (ltac_database (boxer D) (boxer T) _)
  (at level 69, D at level 0, T at level 0).

Lemma ltac_database_provide : ∀ (A:Boxer) (D:Boxer) (T:Boxer),
  ltac_database D T A.
Proof using. split. Qed.

Ltac Provide T := apply (@ltac_database_provide (boxer T)).

Ltac ltac_database_get D T :=
  let A := fresh "TEMP" in evar (A:Boxer);
  let H := fresh "TEMP" in
  assert (H : ltac_database (boxer D) (boxer T) A);
  [ subst A; auto
  | subst A; match type of H with ltac_database _ _ (boxer ?L) ⇒
               generalize L end; clear H ].

(* ltac_database_token 의 대안 구현 가능성에 관한 메모:
   Inductive Ltac_database : Type :=
     | ltac_database : forall A, A -> Ltac_database.
   Implicit Arguments ltac_database A.
*)
```

## 가설 즉석 제거
%%%
tag := "LibTactics-lab578"
number := false
%%%

`lets`, `applys`, `forwards`, `specializes` 같은 택틱에 넘기는 인자 리스트 `>>` `H₁` `H₂` `..` `HN` 안에서, 삭제할 가설의 이름 앞에 항등 함수인 `rm`을 붙일 수 있습니다.

```coq (links := 13)
Definition rm (A:Type) (X:A) := X.
```

`rm_term` `E`는 `E`와 같은 타입을 가진 가설 하나를 제거합니다.

```coq
Ltac rm_term E :=
  let T := type of E in
  match goal with H: T ⊢ _ ⇒ try clear H end.
```

`rm_inside` `E`는 E 안에서 찾은 `rm` `Ei` 꼴의 모든 부분항에 대해 `rm_term` `Ei`를 호출합니다

```coq (links := 14)
Ltac rm_inside E :=
  let go E := rm_inside E in
  match E with
  | rm ?X ⇒ rm_term X
  | ?X₁ ?X₂ ⇒
     go X₁; go X₂
  | ?X₁ ?X₂ ?X₃ ⇒
     go X₁; go X₂; go X₃
  | ?X₁ ?X₂ ?X₃ ?X₄ ⇒
     go X₁; go X₂; go X₃; go X₄
  | ?X₁ ?X₂ ?X₃ ?X₄ ?X₅ ⇒
     go X₁; go X₂; go X₃; go X₄; go X₅
  | ?X₁ ?X₂ ?X₃ ?X₄ ?X₅ ?X₆ ⇒
     go X₁; go X₂; go X₃; go X₄; go X₅; go X₆
  | ?X₁ ?X₂ ?X₃ ?X₄ ?X₅ ?X₆ ?X₇ ⇒
     go X₁; go X₂; go X₃; go X₄; go X₅; go X₆; go X₇
  | ?X₁ ?X₂ ?X₃ ?X₄ ?X₅ ?X₆ ?X₇ ?X₈ ⇒
     go X₁; go X₂; go X₃; go X₄; go X₅; go X₆; go X₇; go X₈
  | ?X₁ ?X₂ ?X₃ ?X₄ ?X₅ ?X₆ ?X₇ ?X₈ ?X₉ ⇒
     go X₁; go X₂; go X₃; go X₄; go X₅; go X₆; go X₇; go X₈; go X₉
  | ?X₁ ?X₂ ?X₃ ?X₄ ?X₅ ?X₆ ?X₇ ?X₈ ?X₉ ?X₁₀ ⇒
     go X₁; go X₂; go X₃; go X₄; go X₅; go X₆; go X₇; go X₈; go X₉; go X₁₀
  | _ ⇒ idtac
  end.
```

성능을 높이려면 이 정의의 본문을 `idtac`으로 바꿔서 `rm_inside`를 비활성화할 수 있습니다.

```coq
Ltac fast_rm_inside E :=
  rm_inside E.
```

## 인자로 쓰이는 수
%%%
tag := "LibTactics-lab579"
number := false
%%%

택틱이 자연수를 인자로 받을 때, 그 인자는 자연수로 파싱될 수도 있고 정수로 파싱될 수도 있습니다. 택틱이 인자를 자연수로 바꿀 수 있도록 변환 택틱을 제공합니다.

참고: `number_to_nat` 택틱은 `LibInt`에서 `Z` 타입까지 고려하도록 확장됩니다.

```coq (links := 15)
From Stdlib Require Import BinNums BinInt.

Definition ltac_int_to_nat (x:BinInt.Z) : nat :=
  match x with
  | BinInt.Z0 ⇒ 0%nat
  | BinInt.Zpos p ⇒ BinPos.nat_of_P p
  | BinInt.Zneg p ⇒ 0%nat
  end.

Ltac number_to_nat N :=
  match type of N with
  | nat ⇒ constr:(N)
  | BinInt.Z ⇒ let N' := constr:(ltac_int_to_nat N) in eval compute in N'
  end.
```

`ltac_pattern` `E` `at` `K`는 `pattern` `E` `at` `K`와 같지만, `K`가 Ltac 정수가 아니라 Rocq 의 수(nat 또는 Z)라는 점이 다릅니다. `ltac_pattern` `E` `as` `K` `in` `H` 문법도 쓸 수 있습니다.

```coq
Tactic Notation "ltac_pattern" constr(E) "at" constr(K) :=
  match number_to_nat K with
  | 1 ⇒ pattern E at 1
  | 2 ⇒ pattern E at 2
  | 3 ⇒ pattern E at 3
  | 4 ⇒ pattern E at 4
  | 5 ⇒ pattern E at 5
  | 6 ⇒ pattern E at 6
  | 7 ⇒ pattern E at 7
  | 8 ⇒ pattern E at 8
  | _ ⇒ fail "ltac_pattern: arity not supported"
  end.

Tactic Notation "ltac_pattern" constr(E) "at" constr(K) "in" hyp(H) :=
  match number_to_nat K with
  | 1 ⇒ pattern E at 1 in H
  | 2 ⇒ pattern E at 2 in H
  | 3 ⇒ pattern E at 3 in H
  | 4 ⇒ pattern E at 4 in H
  | 5 ⇒ pattern E at 5 in H
  | 6 ⇒ pattern E at 6 in H
  | 7 ⇒ pattern E at 7 in H
  | 8 ⇒ pattern E at 8 in H
  | _ ⇒ fail "ltac_pattern: arity not supported"
  end.
```

`ltac_set` `(x` `:=` `E)` `at` `K`는 `set` `(x` `:=` `E)` `at` `K`와 같지만, `K`가 Ltac 정수가 아니라 Rocq 의 수(nat 또는 Z)라는 점이 다릅니다.

```coq
Tactic Notation "ltac_set" "(" ident(X) ":=" constr(E) ")" "at" constr(K) :=
  match number_to_nat K with
  | 1%nat ⇒ set (X := E) at 1
  | 2%nat ⇒ set (X := E) at 2
  | 3%nat ⇒ set (X := E) at 3
  | 4%nat ⇒ set (X := E) at 4
  | 5%nat ⇒ set (X := E) at 5
  | 6%nat ⇒ set (X := E) at 6
  | 7%nat ⇒ set (X := E) at 7
  | 8%nat ⇒ set (X := E) at 8
  | 9%nat ⇒ set (X := E) at 9
  | 10%nat ⇒ set (X := E) at 10
  | 11%nat ⇒ set (X := E) at 11
  | 12%nat ⇒ set (X := E) at 12
  | 13%nat ⇒ set (X := E) at 13
  | _ ⇒ fail "ltac_set: arity not supported"
  end.
```

## 택틱 테스트
%%%
tag := "LibTactics-lab580"
number := false
%%%

`show` `tac`은 결과를 내는 택틱 `tac`을 실행한 뒤 그 결과를 보여 줍니다.

```coq
Tactic Notation "show" tactic(tac) :=
  let R := tac in pose R.
```

`dup` `N`은 현재 목표의 사본을 `N`개 만듭니다. 택틱의 동작을 보여 주는 예제를 만들 때 유용합니다. `dup`은 `dup` `2`의 줄임입니다.

```coq (links := 16)
Lemma dup_lemma : ∀ P, P → P → P.
Proof using. auto. Qed.

Ltac dup_tactic N :=
  match number_to_nat N with
  | 0 ⇒ idtac
  | S 0 ⇒ idtac
  | S ?N' ⇒ apply dup_lemma; [ | dup_tactic N' ]
  end.

Tactic Notation "dup" constr(N) :=
  dup_tactic N.
Tactic Notation "dup" :=
  dup 2.
```

## 존재 변수와 존재 변수가 아닌 것 검사
%%%
tag := "LibTactics-lab581"
number := false
%%%

`is_not_evar` `E`는 `E`가 존재 변수가 아닐 때만 성공하고, 그렇지 않으면 실패합니다. 즉 `is_evar`의 부정을 구현합니다

```coq
Ltac is_not_evar E :=
  first [ is_evar E; fail 1
        | idtac ].
```

`is_evar_as_bool` `E`는 `E`가 존재 변수이면 `true`로, 그렇지 않으면 `false`로 평가됩니다.

```coq (links := 17)
Ltac is_evar_as_bool E :=
  constr:(ltac:(first
    [ is_evar E; exact true
    | exact false ])).
```

`has_no_evar` `E`는 `E`에 존재 변수가 하나도 없으면 성공합니다.

```coq
Ltac has_no_evar E :=
  first [ has_evar E; fail 1 | idtac ].
```

## 목표에 존재 변수가 없는지 확인하기
%%%
tag := "LibTactics-lab582"
number := false
%%%

```coq
Ltac check_noevar M :=
  first [ has_evar M; fail 2 | idtac ].

Ltac check_noevar_hyp H :=
  let T := type of H in check_noevar T.

Ltac check_noevar_goal :=
  match goal with ⊢ ?G ⇒ check_noevar G end.
```

## 존재 변수 도입을 돕는 함수
%%%
tag := "LibTactics-lab583"
number := false
%%%

`with_evar` `T` `(fun` `M` `⇒` `tac)`는 택틱 `tac` 안에서 `M`이라는 이름으로 쓸 수 있는 새 존재 변수를 만듭니다.

```coq
Ltac with_evar_base T cont :=
  let x := fresh "TEMP" in evar (x:T); cont x; subst x.

Tactic Notation "with_evar" constr(T) tactic(cont) :=
  with_evar_base T cont.
```

## 가설에 꼬리표 달기
%%%
tag := "LibTactics-lab584"
number := false
%%%

`get_last_hyp` `tt`는 문맥 맨 아래에 있는 마지막 가설을 돌려주는 함수입니다. 가설에 연관된 기본 이름을 얻을 때 유용합니다. 예를 들어 `intro;` `let` `H` `:=` `get_last_hyp` `tt` `in` `let` `H'` `:=` `fresh` `"P"` `H` `in` `...`처럼 씁니다.

```coq
Ltac get_last_hyp tt :=
  match goal with H: _ ⊢ _ ⇒ constr:(H) end.
```

## 가설에 꼬리표 달기 (계속)
%%%
tag := "LibTactics-lab585"
number := false
%%%

`ltac_tag_subst`는 치환해야 할 등식인 가설에 꼬리표를 달 때 쓰는 가설 전용 표지입니다.

```coq (links := 18)
Definition ltac_tag_subst (A:Type) (x:A) := x.
```

`ltac_to_generalize`는 일반화해야 할 가설에 쓰는 전용 표지입니다.

```coq (links := 19)
Definition ltac_to_generalize (A:Type) (x:A) := x.

Ltac gen_to_generalize :=
  repeat match goal with
    H: ltac_to_generalize _ ⊢ _ ⇒ generalize H; clear H end.

Ltac mark_to_generalize H :=
  let T := type of H in
  change T with (ltac_to_generalize T) in H.
```

## 항 분해하기
%%%
tag := "LibTactics-lab586"
number := false
%%%

`get_head` `E`는 항 `E`의 머리 상수를 돌려주는 택틱입니다. 즉 `P` `x₁` `...` `xN` 꼴의 항에 적용하면 `P`를 돌려줍니다. `E`가 적용 꼴이 아니면 `E`를 돌려줍니다. 주의: 목표가 곱(product)이고 이 함수의 결과를 사용하는 경우, 이 택틱이 무한 루프에 빠지는 일이 있는 것 같습니다.

```coq
Ltac get_head E :=
  match E with
  | ?E' ?x ⇒ get_head E'
  | _ ⇒ constr:(E)
  end.
```

`get_fun_arg` `E`는 적용 항 `E`를 분해하는 택틱입니다. 즉 `X₁` `...` `XN` 꼴의 항에 적용하면 `X₁` `..` `X(N-1)`과 `XN`으로 이루어진 쌍을 돌려줍니다.

```coq (links := 20)
Ltac get_fun_arg E :=
  match E with
  | ?X₁ ?X₂ ?X₃ ?X₄ ?X₅ ?X₆ ?X₇ ?X ⇒ constr:((X₁ X₂ X₃ X₄ X₅ X₆ X₇,X))
  | ?X₁ ?X₂ ?X₃ ?X₄ ?X₅ ?X₆ ?X ⇒ constr:((X₁ X₂ X₃ X₄ X₅ X₆,X))
  | ?X₁ ?X₂ ?X₃ ?X₄ ?X₅ ?X ⇒ constr:((X₁ X₂ X₃ X₄ X₅,X))
  | ?X₁ ?X₂ ?X₃ ?X₄ ?X ⇒ constr:((X₁ X₂ X₃ X₄,X))
  | ?X₁ ?X₂ ?X₃ ?X ⇒ constr:((X₁ X₂ X₃,X))
  | ?X₁ ?X₂ ?X ⇒ constr:((X₁ X₂,X))
  | ?X₁ ?X ⇒ constr:((X₁,X))
  end.
```

## 특정 출현에서의 동작과 특정 출현을 제외한 동작
%%%
tag := "LibTactics-lab587"
number := false
%%%

`ltac_action_at` `K` `of` `E` `do` `Tac`는 목표에서 `E`의 `K`번째 출현을 떼어 내어, 이름 붙인 어떤 패턴 `P`에 대해 `P` `E` 꼴로 만든 다음, 택틱 `Tac`을 호출하고, 마지막으로 `P`를 펼칩니다. `ltac_action_at` `K` `of` `E` `in` `H` `do` `Tac` 문법도 쓸 수 있습니다.

```coq
Tactic Notation "ltac_action_at" constr(K) "of" constr(E) "do" tactic(Tac) :=
  let p := fresh "TEMP" in ltac_pattern E at K;
  match goal with ⊢ ?P _ ⇒ set (p:=P) end;
  Tac; unfold p; clear p.

Tactic Notation "ltac_action_at" constr(K) "of" constr(E) "in" hyp(H) "do" tactic(Tac) :=
  let p := fresh "TEMP" in ltac_pattern E at K in H;
  match type of H with ?P _ ⇒ set (p:=P) in H end;
  Tac; unfold p in H; clear p.
```

`protects` `E` `do` `Tac`는 식 `E`에 임시로 이름을 붙여서 택틱 `Tac`을 실행해도 `E`가 바뀌지 않게 합니다. 예를 들어 `simpl`가 작용하는 범위를 제한할 때 유용합니다.

```coq (links := 21)
Tactic Notation "protects" constr(E) "do" tactic(Tac) :=
  (* let x := fresh "TEMP" in sets_eq x: E; T; subst x. *)
  let x := fresh "TEMP" in let H := fresh "TEMP" in
  set (X := E) in *; assert (H : X = E) by reflexivity;
  clearbody X; Tac; subst x.

Tactic Notation "protects" constr(E) "do" tactic(Tac) "/" :=
  protects E do Tac.
```

## `eq`의 별칭
%%%
tag := "LibTactics-lab588"
number := false
%%%

`eq'`는 귀납적 정의 안의 등식에 쓰기 위한 `eq`의 별칭으로, 그런 등식이 `inversion`이 만들어 내는 등식과 섞이지 않게 해 줍니다.

```coq (links := 22)
Definition eq' := @eq.

#[global]
Hint Unfold eq' : core.

Notation "x '='' y" := (@eq' _ x y)
  (at level 70, y at next level).
```

# 최상위 명령 대신 택틱으로 쓰는 Check, 끌 수도 있음
%%%
tag := "LibTactics-lab589"
file := "Check-as-a-tactic-instead-of-a-top-level-command-with"
number := false
%%%

`check` `E`는 `Check` `E`와 비슷하지만 택틱으로 동작합니다. `Ltac` `check_enabled` `::=` `constr:(false)`로 끌 수 있습니다.

```coq (links := 23)
Ltac check_enabled := constr:(true).

Tactic Notation "check" uconstr(E) :=
  lazymatch check_enabled with
  | false ⇒ idtac
  | true ⇒
          first [ generalize E; match goal with ⊢ ?T → _ ⇒ idtac E; idtac ":" T end; intros _
                | idtac E; fail 1 "does not typecheck" ]
 end.
```

# `intuition`처럼 목표를 단순화하는 공통 택틱
%%%
tag := "LibTactics-lab590"
file := "Common-Tactics-for-Simplifying-Goals-Like-intuition"
number := false
%%%

```coq (links := 24)
Ltac jauto_set_hyps :=
  repeat match goal with H: ?T ⊢ _ ⇒
    match T with
    | _ ∧ _ ⇒ destruct H
    | iff _ _ ⇒ destruct H
    | ∃ a, _ ⇒ destruct H
    | _ ⇒ generalize H; clear H
    end
  end.

Ltac jauto_set_goal :=
  repeat match goal with
  | ⊢ ∃ a, _ ⇒ esplit
  | ⊢ _ ∧ _ ⇒ split
  | ⊢ iff _ _ ⇒ split
  end.

Ltac jauto_set :=
  intros; jauto_set_hyps;
  intros; jauto_set_goal;
  unfold not in ×.
```

# 역방향 연쇄와 순방향 연쇄
%%%
tag := "LibTactics-lab591"
file := "Backward-and-Forward-Chaining"
number := false
%%%

## 적용
%%%
tag := "LibTactics-lab592"
number := false
%%%

```coq
Ltac old_refine f :=
  refine f. (* ; shelve_unifiable. *)
```

`rapply`는 `eapply`와 비슷한 택틱이지만 `refine` 택틱에 기반하므로 엄격히 더 강력합니다(적어도 이론상으로는요 :). 간단히 말해, 인자가 맞아떨어지는 데 필요하면 즉석에서 변환을 수행할 수 있고, 필요하면 존재 변수를 인스턴스화할 수도 있습니다.

```coq
Tactic Notation "rapply" constr(t) :=
  first  (* --참고: @ 는 쓸모가 없습니다 *)
  [ eexact (@t)
  | old_refine (@t)
  | old_refine (@t _)
  | old_refine (@t _ _)
  | old_refine (@t _ _ _)
  | old_refine (@t _ _ _ _)
  | old_refine (@t _ _ _ _ _)
  | old_refine (@t _ _ _ _ _ _)
  | old_refine (@t _ _ _ _ _ _ _)
  | old_refine (@t _ _ _ _ _ _ _ _)
  | old_refine (@t _ _ _ _ _ _ _ _ _)
  | old_refine (@t _ _ _ _ _ _ _ _ _ _)
  | old_refine (@t _ _ _ _ _ _ _ _ _ _ _)
  | old_refine (@t _ _ _ _ _ _ _ _ _ _ _ _)
  | old_refine (@t _ _ _ _ _ _ _ _ _ _ _ _ _)
  | old_refine (@t _ _ _ _ _ _ _ _ _ _ _ _ _ _)
  | old_refine (@t _ _ _ _ _ _ _ _ _ _ _ _ _ _ _)
  ].
```

타입클래스를 쓰지 않는 refine 기반 apply. Coq < 8.11 을 위한 임시 방편입니다.

```coq
Ltac nrapply H :=
  first
  [ notypeclasses refine (H)
  | notypeclasses refine (H _)
  | notypeclasses refine (H _ _)
  | notypeclasses refine (H _ _ _)
  | notypeclasses refine (H _ _ _ _)
  | notypeclasses refine (H _ _ _ _ _)
  | notypeclasses refine (H _ _ _ _ _ _)
  | notypeclasses refine (H _ _ _ _ _ _ _)
  | notypeclasses refine (H _ _ _ _ _ _ _ _)
  | notypeclasses refine (H _ _ _ _ _ _ _ _ _)
  | notypeclasses refine (H _ _ _ _ _ _ _ _ _ _)
  | notypeclasses refine (H _ _ _ _ _ _ _ _ _ _ _)
  | notypeclasses refine (H _ _ _ _ _ _ _ _ _ _ _ _)
  | notypeclasses refine (H _ _ _ _ _ _ _ _ _ _ _ _ _)
  | notypeclasses refine (H _ _ _ _ _ _ _ _ _ _ _ _ _ _) ].
```

`applys_N` `T` 택틱(`N`은 자연수)은 `applys` `T`를 더 효율적으로 쓰는 방법을 제공합니다. 함수 `T`의 인자 개수를 명시적으로 지정하므로 가능한 모든 인자 개수를 일일이 시도하지 않습니다.

```coq
Tactic Notation "rapply_0" constr(t) :=
  old_refine (@t).
Tactic Notation "rapply_1" constr(t) :=
  old_refine (@t _).
Tactic Notation "rapply_2" constr(t) :=
  old_refine (@t _ _).
Tactic Notation "rapply_3" constr(t) :=
  old_refine (@t _ _ _).
Tactic Notation "rapply_4" constr(t) :=
  old_refine (@t _ _ _ _).
Tactic Notation "rapply_5" constr(t) :=
  old_refine (@t _ _ _ _ _).
Tactic Notation "rapply_6" constr(t) :=
  old_refine (@t _ _ _ _ _ _).
Tactic Notation "rapply_7" constr(t) :=
  old_refine (@t _ _ _ _ _ _ _).
Tactic Notation "rapply_8" constr(t) :=
  old_refine (@t _ _ _ _ _ _ _ _).
Tactic Notation "rapply_9" constr(t) :=
  old_refine (@t _ _ _ _ _ _ _ _ _).
Tactic Notation "rapply_10" constr(t) :=
  old_refine (@t _ _ _ _ _ _ _ _ _ _).
```

`lets_base` `H` `E`는 문맥에 가설 `H` `:` `T`를 추가합니다. 여기서 `T`는 항 `E`의 타입입니다. `H`가 도입 패턴이면 그 패턴에 따라 `H`를 분해합니다.

```coq
Ltac lets_base I E := generalize E; intros I.
```

`applys_to` `H` `E`는 가설 `H`의 타입을, 항 `E`를 `H`에 적용한 결과로 바꿉니다. 직관적으로는 `lets` `H:` `(E` `H)`와 같습니다.

```coq
Tactic Notation "applys_to" hyp(H) constr(E) :=
  let H' := fresh "TEMP" in rename H into H';
  (first [ lets_base H (E H')
         | lets_base H (E _ H')
         | lets_base H (E _ _ H')
         | lets_base H (E _ _ _ H')
         | lets_base H (E _ _ _ _ H')
         | lets_base H (E _ _ _ _ _ H')
         | lets_base H (E _ _ _ _ _ _ H')
         | lets_base H (E _ _ _ _ _ _ _ H')
         | lets_base H (E _ _ _ _ _ _ _ _ H')
         | lets_base H (E _ _ _ _ _ _ _ _ _ H') ]
  ); clear H'.
```

`applys_to` `H₁,...,HN` `E`는 `E`를 여러 가설에 적용합니다

```coq
Tactic Notation "applys_to" hyp(H₁) "," hyp(H₂) constr(E) :=
  applys_to H₁ E; applys_to H₂ E.
Tactic Notation "applys_to" hyp(H₁) "," hyp(H₂) "," hyp(H₃) constr(E) :=
  applys_to H₁ E; applys_to H₂ E; applys_to H₃ E.
Tactic Notation "applys_to" hyp(H₁) "," hyp(H₂) "," hyp(H₃) "," hyp(H₄) constr(E) :=
  applys_to H₁ E; applys_to H₂ E; applys_to H₃ E; applys_to H₄ E.
```

`constructors`는 `constructor`나 `econstructor`를 호출합니다.

```coq (links := 25)
Tactic Notation "constructors" :=
  first [ constructor | econstructor ]; unfold eq'.
```

## 단언
%%%
tag := "LibTactics-lab593"
number := false
%%%

`asserts` `H:` `T`는 `assert` `(H` `:` `T)`의 또 다른 문법으로, 도입 패턴과도 함께 쓸 수 있습니다.

```coq
Tactic Notation "asserts" simple_intropattern(I) ":" constr(T) :=
  let H := fresh "TEMP" in assert (H : T);
  [ | generalize H; clear H; intros I ].
```

`asserts` `H₁` `..` `HN:` `T`는 `asserts` `\[H₁` `\[H₂` `\[..` `HN\]\]\]\`: T\]의 줄임입니다.

```coq
Tactic Notation "asserts" simple_intropattern(I₁)
 simple_intropattern(I₂) ":" constr(T) :=
  asserts [I₁ I₂]: T.
Tactic Notation "asserts" simple_intropattern(I₁)
 simple_intropattern(I₂) simple_intropattern(I₃) ":" constr(T) :=
  asserts [I₁ [I₂ I₃]]: T.
Tactic Notation "asserts" simple_intropattern(I₁)
 simple_intropattern(I₂) simple_intropattern(I₃)
 simple_intropattern(I₄) ":" constr(T) :=
  asserts [I₁ [I₂ [I₃ I₄]]]: T.
Tactic Notation "asserts" simple_intropattern(I₁)
 simple_intropattern(I₂) simple_intropattern(I₃)
 simple_intropattern(I₄) simple_intropattern(I₅) ":" constr(T) :=
  asserts [I₁ [I₂ [I₃ [I₄ I₅]]]]: T.
Tactic Notation "asserts" simple_intropattern(I₁)
 simple_intropattern(I₂) simple_intropattern(I₃)
 simple_intropattern(I₄) simple_intropattern(I₅)
 simple_intropattern(I₆) ":" constr(T) :=
  asserts [I₁ [I₂ [I₃ [I₄ [I₅ I₆]]]]]: T.
```

`asserts:` `T`는 `H`를 자동으로 고르는 `asserts` `H:` `T`입니다.

```coq
Tactic Notation "asserts" ":" constr(T) :=
  let H := fresh "TEMP" in asserts H : T.
```

`cuts` `H:` `T`는 `asserts` `H:` `T`와 같지만 생성되는 두 하위 목표의 순서가 바뀝니다. 즉 하위 목표 `T`가 두 번째로 옵니다. `cut`과 달리 가설을 도입한다는 점에 유의하세요.

```coq
Tactic Notation "cuts" simple_intropattern(I) ":" constr(T) :=
  cut (T); [ intros I | idtac ].
```

`cuts:` `T`는 `H`를 자동으로 고르는 `cuts` `H:` `T`입니다.

```coq
Tactic Notation "cuts" ":" constr(T) :=
  let H := fresh "TEMP" in cuts H: T.
```

`cuts` `H₁` `..` `HN:` `T`는 `cuts` `\[H₁` `\[H₂` `\[..` `HN\]\]\]\`: T\]의 줄임입니다.

```coq
Tactic Notation "cuts" simple_intropattern(I₁)
 simple_intropattern(I₂) ":" constr(T) :=
  cuts [I₁ I₂]: T.
Tactic Notation "cuts" simple_intropattern(I₁)
 simple_intropattern(I₂) simple_intropattern(I₃) ":" constr(T) :=
  cuts [I₁ [I₂ I₃]]: T.
Tactic Notation "cuts" simple_intropattern(I₁)
 simple_intropattern(I₂) simple_intropattern(I₃)
 simple_intropattern(I₄) ":" constr(T) :=
  cuts [I₁ [I₂ [I₃ I₄]]]: T.
Tactic Notation "cuts" simple_intropattern(I₁)
 simple_intropattern(I₂) simple_intropattern(I₃)
 simple_intropattern(I₄) simple_intropattern(I₅) ":" constr(T) :=
  cuts [I₁ [I₂ [I₃ [I₄ I₅]]]]: T.
Tactic Notation "cuts" simple_intropattern(I₁)
 simple_intropattern(I₂) simple_intropattern(I₃)
 simple_intropattern(I₄) simple_intropattern(I₅)
 simple_intropattern(I₆) ":" constr(T) :=
  cuts [I₁ [I₂ [I₃ [I₄ [I₅ I₆]]]]]: T.
```

## 인스턴스화와 순방향 연쇄
%%%
tag := "LibTactics-lab594"
number := false
%%%

인스턴스화 택틱은 (타입이 곱인) 보조정리 `E`를 몇몇 인자에 대해 인스턴스화할 때 씁니다. `E`의 타입은 함의와 전칭 양화로 이루어져 있습니다. 예를 들어 `∀` `x,` `P` `x` `→` `∀` `y` `z,` `Q` `x` `y` `z` `→` `R` `z` 같은 꼴입니다.

첫 번째 방법은 인자를 순서대로 주는 것입니다. 먼저 `x`, 그다음 `P` `x`의 증명, 그다음 `y` 등등. "Args" 라고 부르는 이 방식에서는 모든 인자를 주어야 합니다. 와일드카드(`__`로 씀)를 주면 그 인자 자리에 존재 변수가 도입됩니다.

보조정리를 인스턴스화할 인자 몇 개만 주고, 밑줄을 어디에 끼워 넣어야 할지는 택틱이 알아서 찾게 하면 아주 편리합니다. 밑줄 인자 `__`는 다음과 같이 해석됩니다. 밑줄은 그다음에 주어진 실제 인자(실제란 밑줄이 아니라는 뜻입니다)와 같은 타입을 가진 인자를 건너뛰겠다는 뜻입니다. 밑줄 뒤에 실제 인자가 없으면 밑줄은 가능한 첫 번째 인자에 쓰입니다.

일반적인 문법은 `tactic` `(>>` `E₁` `..` `EN)`입니다. 여기서 `tactic`은 (인자가 붙을 수도 있는) 택틱 이름이고 `Ei`는 인자입니다. 게다가 일부 택틱은 `N`이 5 이하일 때 `tactic` `(>>` `E₁` `..` `EN)`의 줄임으로 `tactic` `E₁` `..` `EN` 문법도 받아들입니다.

끝으로, 주어진 인자 `EN`이 밑줄 세 개 `___`이면 와일드카드를 알맞은 개수만큼 나열한 리스트를 준 것과 같습니다. 즉 보조정리의 남은 인자가 모두 인스턴스화됩니다. 이 경우 결론에 있는 정의는 펼치지 않습니다.

```coq (links := 26)
(* 내부 구현 *)

Ltac app_assert t P cont :=
  let H := fresh "TEMP" in
  assert (H : P); [ | cont(t H); clear H ].

Ltac app_evar t A cont :=
  let x := fresh "TEMP" in
  evar (x:A);
  let t' := constr:(t x) in
  let t'' := (eval unfold x in t') in
  subst x; cont t''.

Ltac app_arg t P v cont :=
  let H := fresh "TEMP" in
  assert (H : P); [ apply v | cont(t H); try clear H ].

Ltac build_app_alls t final :=
  let rec go t :=
    match type of t with
    | ?P → ?Q ⇒ app_assert t P go
    | ∀ _:?A, _ ⇒ app_evar t A go
    | _ ⇒ final t
    end in
  go t.

Ltac boxerlist_next_type vs :=
  match vs with
  | nil ⇒ constr:(ltac_wild)
  | (boxer ltac_wild)::?vs' ⇒ boxerlist_next_type vs'
  | (boxer ltac_wilds)::_ ⇒ constr:(ltac_wild)
  | (@boxer ?T _)::_ ⇒ constr:(T)
  end.

(* 참고: 의존 가설을 명제로 인스턴스화하는 것은 거부합니다.
    Type 타입의 인자를 Type 타입이 아닌 것으로
    인스턴스화하는 것도 거부합니다.
*)

Ltac build_app_hnts t vs final :=
  let rec go t vs :=
    match vs with
    | nil ⇒ first [ final t | fail 1 ]
    | (boxer ltac_wilds)::_ ⇒ first [ build_app_alls t final | fail 1 ]
    | (boxer ?v)::?vs' ⇒
      let cont t' := go t' vs in
      let cont' t' := go t' vs' in
      let T := type of t in
      let T := eval hnf in T in
      match v with
      | ltac_wild ⇒
         first [ let U := boxerlist_next_type vs' in
           match U with
           | ltac_wild ⇒
             match T with
             | ?P → ?Q ⇒ first [ app_assert t P cont' | fail 3 ]
             | ∀ _:?A, _ ⇒ first [ app_evar t A cont' | fail 3 ]
             end
           | _ ⇒
             match T with  (* T 가 단일화 가능한지 검사해야 함 *)
             | U → ?Q ⇒ first [ app_assert t U cont' | fail 3 ]
             | ∀ _:U, _ ⇒ first [ app_evar t U cont' | fail 3 ]
             | ?P → ?Q ⇒ first [ app_assert t P cont | fail 3 ]
             | ∀ _:?A, _ ⇒ first [ app_evar t A cont | fail 3 ]
             end
           end
         | fail 2 ]
      | _ ⇒
          match T with
          | ?P → ?Q ⇒ first [ app_arg t P v cont'
                              | app_assert t P cont
                              | fail 3 ]
           | ∀ _:Type, _ ⇒
              match type of v with
              | Type ⇒ first [ cont' (t v)
                              | app_evar t Type cont
                              | fail 3 ]
              | _ ⇒ first [ app_evar t Type cont
                           | fail 3 ]
              end
          | ∀ _:?A, _ ⇒
             let V := type of v in
             match type of V with
             | Prop ⇒  first [ app_evar t A cont
                              | fail 3 ]
             | _ ⇒ first [ cont' (t v)
                          | app_evar t A cont
                          | fail 3 ]
             end
          end
      end
    end in
  go t vs.
```

새 버전: 타입클래스 지원

```coq (links := 27)
Ltac app_typeclass t cont :=
  let t' := constr:(t _) in
  cont t'.

Ltac build_app_alls t final ::=
  let rec go t :=
    match type of t with
    | ?P → ?Q ⇒ app_assert t P go
    | ∀ _:?A, _ ⇒
        first [ app_evar t A go
              | app_typeclass t go
              | fail 3 ]
    | _ ⇒ final t
    end in
  go t.

Ltac build_app_hnts t vs final ::=
  let rec go t vs :=
    match vs with
    | nil ⇒ first [ final t | fail 1 ]
    | (boxer ltac_wilds)::_ ⇒ first [ build_app_alls t final | fail 1 ]
    | (boxer ?v)::?vs' ⇒
      let cont t' := go t' vs in
      let cont' t' := go t' vs' in
      let T := type of t in
      let T := eval hnf in T in
      match v with
      | ltac_wild ⇒
         first [ let U := boxerlist_next_type vs' in
           match U with
           | ltac_wild ⇒
             match T with
             | ?P → ?Q ⇒ first [ app_assert t P cont' | fail 3 ]
             | ∀ _:?A, _ ⇒ first [ app_typeclass t cont'
                                       | app_evar t A cont'
                                       | fail 3 ]
             end
           | _ ⇒
             match T with  (* T 가 단일화 가능한지 검사해야 함 *)
             | U → ?Q ⇒ first [ app_assert t U cont' | fail 3 ]
             | ∀ _:U, _ ⇒ first
                 [ app_typeclass t cont'
                 | app_evar t U cont'
                 | fail 3 ]
             | ?P → ?Q ⇒ first [ app_assert t P cont | fail 3 ]
             | ∀ _:?A, _ ⇒ first
                 [ app_typeclass t cont
                 | app_evar t A cont
                 | fail 3 ]
             end
           end
         | fail 2 ]
      | _ ⇒
          match T with
          | ?P → ?Q ⇒ first [ app_arg t P v cont'
                              | app_assert t P cont
                              | fail 3 ]
           | ∀ _:Type, _ ⇒
              match type of v with
              | Type ⇒ first [ cont' (t v)
                              | app_evar t Type cont
                              | fail 3 ]
              | _ ⇒ first [ app_evar t Type cont
                           | fail 3 ]
              end
          | ∀ _:?A, _ ⇒
             let V := type of v in
             match type of V with
             | Prop ⇒ first [ app_typeclass t cont
                              | app_evar t A cont
                              | fail 3 ]
             | _ ⇒ first [ cont' (t v)
                          | app_typeclass t cont
                          | app_evar t A cont
                          | fail 3 ]
             end
          end
      end
    end in
  go t vs.
  (* --참고: first ... 에 지역 함수를 씀 *)

Ltac build_app args final :=
  first [
    match args with (@boxer ?T ?t)::?vs ⇒
      let t := constr:(t:T) in
      build_app_hnts t vs final;
      fast_rm_inside args
    end
  | fail 1 "Instantiation fails for:" args].

Ltac unfold_head_until_product T :=
  eval hnf in T.

Ltac args_unfold_head_if_not_product args :=
  match args with (@boxer ?T ?t)::?vs ⇒
    let T' := unfold_head_until_product T in
    constr:((@boxer T' t)::vs)
  end.

Ltac args_unfold_head_if_not_product_but_params args :=
  match args with
  | (boxer ?t)::(boxer ?v)::?vs ⇒
     args_unfold_head_if_not_product args
  | _ ⇒ constr:(args)
  end.
```

`lets` `H:` `(>>` `E₀` `E₁` `..` `EN)`은 보조정리 `E₀`을 인자 `Ei`(와일드카드 `__`일 수도 있음)에 대해 인스턴스화하고, 그 결과 항에 `H`라는 이름을 붙입니다. `H`는 도입 패턴일 수도, 도입 패턴의 나열 `I₁` `I₂` `IN`일 수도, 비어 있을 수도 있습니다. `lets` `H:` `E₀` `E₁` `..` `EN` 문법도 쓸 수 있습니다. 마지막 인자 `EN`이 `___`(밑줄 세 개)이면 `H`의 모든 인자가 인스턴스화됩니다.

```coq (links := 28)
Ltac lets_build I Ei :=
  let args := list_boxer_of Ei in
  let args := args_unfold_head_if_not_product_but_params args in
(*    let Ei''' := args_unfold_head_if_not_product Ei'' in*)
  build_app args ltac:(fun R ⇒ lets_base I R).

Tactic Notation "lets" simple_intropattern(I) ":" constr(E) :=
  lets_build I E.
Tactic Notation "lets" ":" constr(E) :=
  let H := fresh in lets H: E.
Tactic Notation "lets" ":" constr(E₀)
 constr(A₁) :=
  lets: (>> E₀ A₁).
Tactic Notation "lets" ":" constr(E₀)
 constr(A₁) constr(A₂) :=
  lets: (>> E₀ A₁ A₂).
Tactic Notation "lets" ":" constr(E₀)
 constr(A₁) constr(A₂) constr(A₃) :=
  lets: (>> E₀ A₁ A₂ A₃).
Tactic Notation "lets" ":" constr(E₀)
 constr(A₁) constr(A₂) constr(A₃) constr(A₄) :=
  lets: (>> E₀ A₁ A₂ A₃ A₄).
Tactic Notation "lets" ":" constr(E₀)
 constr(A₁) constr(A₂) constr(A₃) constr(A₄) constr(A₅) :=
  lets: (>> E₀ A₁ A₂ A₃ A₄ A₅).

(* 더 이상 권장하지 않는 문법 lets I1 I2 *)
Tactic Notation "lets" simple_intropattern(I₁) simple_intropattern(I₂)
 ":" constr(E) :=
  lets [I₁ I₂]: E.
Tactic Notation "lets" simple_intropattern(I₁) simple_intropattern(I₂)
 simple_intropattern(I₃) ":" constr(E) :=
  lets [I₁ [I₂ I₃]]: E.
Tactic Notation "lets" simple_intropattern(I₁) simple_intropattern(I₂)
 simple_intropattern(I₃) simple_intropattern(I₄) ":" constr(E) :=
  lets [I₁ [I₂ [I₃ I₄]]]: E.
Tactic Notation "lets" simple_intropattern(I₁) simple_intropattern(I₂)
 simple_intropattern(I₃) simple_intropattern(I₄) simple_intropattern(I₅)
 ":" constr(E) :=
  lets [I₁ [I₂ [I₃ [I₄ I₅]]]]: E.

Tactic Notation "lets" simple_intropattern(I) ":" constr(E₀)
 constr(A₁) :=
  lets I: (>> E₀ A₁).
Tactic Notation "lets" simple_intropattern(I) ":" constr(E₀)
 constr(A₁) constr(A₂) :=
  lets I: (>> E₀ A₁ A₂).
Tactic Notation "lets" simple_intropattern(I) ":" constr(E₀)
 constr(A₁) constr(A₂) constr(A₃) :=
  lets I: (>> E₀ A₁ A₂ A₃).
Tactic Notation "lets" simple_intropattern(I) ":" constr(E₀)
 constr(A₁) constr(A₂) constr(A₃) constr(A₄) :=
  lets I: (>> E₀ A₁ A₂ A₃ A₄).
Tactic Notation "lets" simple_intropattern(I) ":" constr(E₀)
 constr(A₁) constr(A₂) constr(A₃) constr(A₄) constr(A₅) :=
  lets I: (>> E₀ A₁ A₂ A₃ A₄ A₅).

Tactic Notation "lets" simple_intropattern(I₁) simple_intropattern(I₂) ":" constr(E₀)
 constr(A₁) :=
  lets [I₁ I₂]: E₀ A₁.
Tactic Notation "lets" simple_intropattern(I₁) simple_intropattern(I₂) ":" constr(E₀)
 constr(A₁) constr(A₂) :=
  lets [I₁ I₂]: E₀ A₁ A₂.
Tactic Notation "lets" simple_intropattern(I₁) simple_intropattern(I₂) ":" constr(E₀)
 constr(A₁) constr(A₂) constr(A₃) :=
  lets [I₁ I₂]: E₀ A₁ A₂ A₃.
Tactic Notation "lets" simple_intropattern(I₁) simple_intropattern(I₂) ":" constr(E₀)
 constr(A₁) constr(A₂) constr(A₃) constr(A₄) :=
  lets [I₁ I₂]: E₀ A₁ A₂ A₃ A₄.
Tactic Notation "lets" simple_intropattern(I₁) simple_intropattern(I₂) ":" constr(E₀)
 constr(A₁) constr(A₂) constr(A₃) constr(A₄) constr(A₅) :=
  lets [I₁ I₂]: E₀ A₁ A₂ A₃ A₄ A₅.
```

`forwards` `H:` `(>>` `E₀` `E₁` `..` `EN)`은 `forwards` `H:` `(>>` `E₀` `E₁` `..` `EN` `___)`의 줄임입니다. 인자 `Ei`는 (`E₀`을 제외하면) 와일드카드 `__`일 수 있습니다. `H`는 도입 패턴일 수도, 도입 패턴의 나열일 수도, 비어 있을 수도 있습니다. `forwards` `H:` `E₀` `E₁` `..` `EN` 문법도 쓸 수 있습니다.

```coq (links := 29)
Ltac forwards_build_app_arg Ei :=
  let args := list_boxer_of Ei in
  let args := (eval simpl in (args ++ ((boxer ___)::nil))) in
  let args := args_unfold_head_if_not_product args in
  args.

Ltac forwards_then Ei cont :=
  let args := forwards_build_app_arg Ei in
  let args := args_unfold_head_if_not_product_but_params args in
  build_app args cont.

Tactic Notation "forwards" simple_intropattern(I) ":" constr(Ei) :=
  let args := forwards_build_app_arg Ei in
  lets I: args.

Tactic Notation "forwards" ":" constr(E) :=
  let H := fresh in forwards H: E.
Tactic Notation "forwards" ":" constr(E₀)
 constr(A₁) :=
  forwards: (>> E₀ A₁).
Tactic Notation "forwards" ":" constr(E₀)
 constr(A₁) constr(A₂) :=
  forwards: (>> E₀ A₁ A₂).
Tactic Notation "forwards" ":" constr(E₀)
 constr(A₁) constr(A₂) constr(A₃) :=
  forwards: (>> E₀ A₁ A₂ A₃).
Tactic Notation "forwards" ":" constr(E₀)
 constr(A₁) constr(A₂) constr(A₃) constr(A₄) :=
  forwards: (>> E₀ A₁ A₂ A₃ A₄).
Tactic Notation "forwards" ":" constr(E₀)
 constr(A₁) constr(A₂) constr(A₃) constr(A₄) constr(A₅) :=
  forwards: (>> E₀ A₁ A₂ A₃ A₄ A₅).

(* --더 이상 권장하지 않는 문법 *)
Tactic Notation "forwards" simple_intropattern(I₁) simple_intropattern(I₂)
 ":" constr(E) :=
  forwards [I₁ I₂]: E.
Tactic Notation "forwards" simple_intropattern(I₁) simple_intropattern(I₂)
 simple_intropattern(I₃) ":" constr(E) :=
  forwards [I₁ [I₂ I₃]]: E.
Tactic Notation "forwards" simple_intropattern(I₁) simple_intropattern(I₂)
 simple_intropattern(I₃) simple_intropattern(I₄) ":" constr(E) :=
  forwards [I₁ [I₂ [I₃ I₄]]]: E.
Tactic Notation "forwards" simple_intropattern(I₁) simple_intropattern(I₂)
 simple_intropattern(I₃) simple_intropattern(I₄) simple_intropattern(I₅)
 ":" constr(E) :=
  forwards [I₁ [I₂ [I₃ [I₄ I₅]]]]: E.

Tactic Notation "forwards" simple_intropattern(I) ":" constr(E₀)
 constr(A₁) :=
  forwards I: (>> E₀ A₁).
Tactic Notation "forwards" simple_intropattern(I) ":" constr(E₀)
 constr(A₁) constr(A₂) :=
  forwards I: (>> E₀ A₁ A₂).
Tactic Notation "forwards" simple_intropattern(I) ":" constr(E₀)
 constr(A₁) constr(A₂) constr(A₃) :=
  forwards I: (>> E₀ A₁ A₂ A₃).
Tactic Notation "forwards" simple_intropattern(I) ":" constr(E₀)
 constr(A₁) constr(A₂) constr(A₃) constr(A₄) :=
  forwards I: (>> E₀ A₁ A₂ A₃ A₄).
Tactic Notation "forwards" simple_intropattern(I) ":" constr(E₀)
 constr(A₁) constr(A₂) constr(A₃) constr(A₄) constr(A₅) :=
  forwards I: (>> E₀ A₁ A₂ A₃ A₄ A₅).
```

`forwards_nounfold` `I:` `E`는 `forwards` `I:` `E`와 비슷하지만, `E`에 눈에 보이는 양화나 가설이 없을 때 `E`의 머리 상수를 펼치지 않습니다. 주로 택틱 안에서 쓰기 위한 것입니다.

```coq (links := 30)
Tactic Notation "forwards_nounfold" simple_intropattern(I) ":" constr(Ei) :=
  let args := list_boxer_of Ei in
  let args := (eval simpl in (args ++ ((boxer ___)::nil))) in
  build_app args ltac:(fun R ⇒ lets_base I R).
```

`forwards_nounfold_then` `E` `ltac:(fun` `K` `⇒` `..)`는 `forwards:` `E`와 비슷하지만, 결과 항을 `K`라는 이름으로 연속(continuation)에 넘겨 줍니다.

```coq (links := 31)
Ltac forwards_nounfold_then Ei cont :=
  let args := list_boxer_of Ei in
  let args := (eval simpl in (args ++ ((boxer ___)::nil))) in
  build_app args cont.
```

`applys` `(>>` `E₀` `E₁` `..` `EN)`은 보조정리 `E₀`을 인자 `Ei`(와일드카드 `__`일 수도 있음)에 대해 인스턴스화한 다음, 앞에서 정의한 `applys` 택틱을 써서 그 결과 항을 현재 목표에 적용합니다. `applys` `E₀` `E₁` `E₂` `..` `EN`도 쓸 수 있습니다.

```coq (links := 32)
Ltac applys_build Ei :=
  let args := list_boxer_of Ei in
  let args := args_unfold_head_if_not_product_but_params args in
  build_app args ltac:(fun R ⇒
   first [ apply R | eapply R | rapply R ]).

Ltac applys_base E :=
  match type of E with
  | list Boxer ⇒ applys_build E
  | _ ⇒ first [ rapply E | applys_build E ]
  end; fast_rm_inside E.

Tactic Notation "applys" constr(E) :=
  applys_base E.
Tactic Notation "applys" constr(E₀) constr(A₁) :=
  applys (>> E₀ A₁).
Tactic Notation "applys" constr(E₀) constr(A₁) constr(A₂) :=
  applys (>> E₀ A₁ A₂).
Tactic Notation "applys" constr(E₀) constr(A₁) constr(A₂) constr(A₃) :=
  applys (>> E₀ A₁ A₂ A₃).
Tactic Notation "applys" constr(E₀) constr(A₁) constr(A₂) constr(A₃) constr(A₄) :=
  applys (>> E₀ A₁ A₂ A₃ A₄).
Tactic Notation "applys" constr(E₀) constr(A₁) constr(A₂) constr(A₃) constr(A₄) constr(A₅) :=
  applys (>> E₀ A₁ A₂ A₃ A₄ A₅).
```

`fapplys` `(>>` `E₀` `E₁` `..` `EN)`은 보조정리 `E₀`을 인자 `Ei`와, 모든 존재 변수를 명시적으로 인스턴스화해야 한다는 뜻의 인자 `___`에 대해 인스턴스화한 다음, 그 결과 항을 현재 목표에 적용합니다. `fapplys` `E₀` `E₁` `E₂` `..` `EN`도 쓸 수 있습니다.

```coq (links := 33)
Ltac fapplys_build Ei :=
  let args := list_boxer_of Ei in
  let args := (eval simpl in (args ++ ((boxer ___)::nil))) in
  let args := args_unfold_head_if_not_product_but_params args in
  build_app args ltac:(fun R ⇒ apply R).

Tactic Notation "fapplys" constr(E₀) :=
  match type of E₀ with
  | list Boxer ⇒ fapplys_build E₀
  | _ ⇒ fapplys_build (>> E₀)
  end.
Tactic Notation "fapplys" constr(E₀) constr(A₁) :=
  fapplys (>> E₀ A₁).
Tactic Notation "fapplys" constr(E₀) constr(A₁) constr(A₂) :=
  fapplys (>> E₀ A₁ A₂).
Tactic Notation "fapplys" constr(E₀) constr(A₁) constr(A₂) constr(A₃) :=
  fapplys (>> E₀ A₁ A₂ A₃).
Tactic Notation "fapplys" constr(E₀) constr(A₁) constr(A₂) constr(A₃) constr(A₄) :=
  fapplys (>> E₀ A₁ A₂ A₃ A₄).
Tactic Notation "fapplys" constr(E₀) constr(A₁) constr(A₂) constr(A₃) constr(A₄) constr(A₅) :=
  fapplys (>> E₀ A₁ A₂ A₃ A₄ A₅).
```

`specializes` `H` `(>>` `E₁` `E₂` `..` `EN)`은 가설 `H`를 인자 `Ei`(와일드카드 `__`일 수도 있음)에 대해 인스턴스화합니다. 마지막 인자 `EN`이 `___`(밑줄 세 개)이면 `H`의 모든 인자가 인스턴스화됩니다.

```coq (links := 34)
Ltac specializes_build H Ei :=
  let H' := fresh "TEMP" in rename H into H';
  let args := list_boxer_of Ei in
  let args := constr:((boxer H')::args) in
  let args := args_unfold_head_if_not_product args in
  build_app args ltac:(fun R ⇒ lets H: R);
  clear H'.

Ltac specializes_base H Ei :=
  specializes_build H Ei; fast_rm_inside Ei.

Tactic Notation "specializes" hyp(H) :=
  specializes_base H (___).
Tactic Notation "specializes" hyp(H) constr(A) :=
  specializes_base H A.
Tactic Notation "specializes" hyp(H) constr(A₁) constr(A₂) :=
  specializes H (>> A₁ A₂).
Tactic Notation "specializes" hyp(H) constr(A₁) constr(A₂) constr(A₃) :=
  specializes H (>> A₁ A₂ A₃).
Tactic Notation "specializes" hyp(H) constr(A₁) constr(A₂) constr(A₃) constr(A₄) :=
  specializes H (>> A₁ A₂ A₃ A₄).
Tactic Notation "specializes" hyp(H) constr(A₁) constr(A₂) constr(A₃) constr(A₄) constr(A₅) :=
  specializes H (>> A₁ A₂ A₃ A₄ A₅).
```

`specializes_vars` `H`는 `specializes` `H` `__` `..` `__`와 같습니다. 이때 밑줄 두 개짜리의 개수는 `H`의 타입에서 보이는 의존 인자의 개수와 같습니다. 현재는 아무것도 펼치지 않는다는 점에 유의하세요(이 동작은 앞으로 바뀔 수 있습니다). 현재 구현은 `H`가 이미 있는 가설인 경우로 한정됩니다 — 참고: 이는 일반화할 수 있습니다.

```coq (links := 35)
Ltac specializes_var_base H :=
  match type of H with
  | ?P → ?Q ⇒ fail 1
  | ∀ _:_, _ ⇒ specializes H __
  end.

Ltac specializes_vars_base H :=
  repeat (specializes_var_base H).

Tactic Notation "specializes_var" hyp(H) :=
  specializes_var_base H.

Tactic Notation "specializes_vars" hyp(H) :=
  specializes_vars_base H.
```

## 적용을 위한 실험적 택틱
%%%
tag := "LibTactics-lab595"
number := false
%%%

`fapply`는 `forwards`에 기반한 `apply`입니다.

```coq
Tactic Notation "fapply" constr(E) :=
  let H := fresh "TEMP" in forwards H: E;
  first [ apply H | eapply H | rapply H | hnf; apply H
        | hnf; eapply H | applys H ].
   (* 참고: applys 는 rapply 와 중복인가? *)
```

`sapply`는 "super apply" 의 줄임입니다. `apply`, `eapply`, `applys`, `fapply`를 시도하며, 목표를 먼저 머리 정규화한 뒤 시도해 보기도 합니다.

```coq
Tactic Notation "sapply" constr(H) :=
  first [ apply H | eapply H | rapply H | applys H
        | hnf; apply H | hnf; eapply H | hnf; applys H
        | fapply H ].
```

## 가정 추가하기
%%%
tag := "LibTactics-lab596"
number := false
%%%

`lets_simpl` `H:` `E`는 `lets` `H:` `E`와 같지만 가설 H 에 대해 `simpl`를 호출한다는 점이 다릅니다. `lets_simpl:` `E`도 제공합니다.

```coq
Tactic Notation "lets_simpl" ident(H) ":" constr(E) :=
  lets H: E; try simpl in H.

Tactic Notation "lets_simpl" ":" constr(T) :=
  let H := fresh "TEMP" in lets_simpl H: T.
```

`lets_hnf` `H:` `E`는 `lets` `H:` `E`와 같지만 `hnf`를 호출해 정의를 머리 정규형(head normal form)으로 만든다는 점이 다릅니다. `lets_hnf:` `E`도 제공합니다.

```coq
Tactic Notation "lets_hnf" ident(H) ":" constr(E) :=
  lets H: E; hnf in H.

Tactic Notation "lets_hnf" ":" constr(T) :=
  let H := fresh "TEMP" in lets_hnf H: T.
```

`puts` `X:` `E`는 `pose` `(X` `:=` `E)`와 같은 뜻입니다. 다른 문법으로 `puts:` `E`도 있습니다.

```coq
Tactic Notation "puts" ident(X) ":" constr(E) :=
  pose (X := E).
Tactic Notation "puts" ":" constr(E) :=
  let X := fresh "X" in pose (X := E).
```

## 항진식 적용하기
%%%
tag := "LibTactics-lab597"
number := false
%%%

`E`가 사실일 때 `logic` `E`는 `assert` `H:E;` `[tauto` `|` `eapply` `H;` `clear` `H]`와 같습니다. 예를 들어 논리곱 `A` `∧` `B`를 증명할 때 `logic` `(foral` `A` `B,` `A` `→` `(A` `→` `B)` `→` `A` `∧` `B)` 명령을 써서 먼저 `A`를 보이고 그다음 `A` `→` `B`를 보이는 식으로 쓸 수 있어 유용합니다

```coq
Ltac logic_base E cont :=
  assert (H:E); [ cont tt | eapply H; clear H ].

Tactic Notation "logic" constr(E) :=
  logic_base E ltac:(fun _ ⇒ tauto).
```

## 등식을 법으로 한 적용
%%%
tag := "LibTactics-lab598"
number := false
%%%

`equates` 택틱은 `P` `x` `y` `z` 꼴의 목표를 `P` `x` `?a` `z` 꼴의 목표와 하위 목표 `?a` `=` `y`로 바꿉니다. 존재 변수 `?a`를 도입하면 원래 목표에는 적용되지 않던 보조정리, 예를 들어 `∀` `n` `m,` `P` `n` `n` `m` 꼴의 보조정리를 적용할 수 있게 됩니다. `x`와 `y`가 같더라도 변환 가능하지는 않을 수 있기 때문입니다.

사용법은 `equates` `i₁` `...` `ik`이며, 인덱스는 존재 변수로 바꿀 인자의 위치를 오른쪽부터 센 것입니다. 인자로 `0`을 주면 목표 전체가 존재 변수로 바뀝니다.

```coq (links := 36)
Section equatesLemma.
Variables (A₀ A₁ : Type).
Variables (A₂ : ∀ (x₁ : A₁), Type).
Variables (A₃ : ∀ (x₁ : A₁) (x₂ : A₂ x₁), Type).
Variables (A₄ : ∀ (x₁ : A₁) (x₂ : A₂ x₁) (x₃ : A₃ x₂), Type).
Variables (A₅ : ∀ (x₁ : A₁) (x₂ : A₂ x₁) (x₃ : A₃ x₂) (x₄ : A₄ x₃), Type).
Variables (A₆ : ∀ (x₁ : A₁) (x₂ : A₂ x₁) (x₃ : A₃ x₂) (x₄ : A₄ x₃) (x₅ : A₅ x₄), Type).

Lemma equates_0 : ∀ (P Q:Prop),
  P → P = Q → Q.
Proof using. intros. subst. auto. Qed.

Lemma equates_1 :
  ∀ (P:A₀→Prop) x₁ y₁,
  P y₁ → x₁ = y₁ → P x₁.
Proof using. intros. subst. auto. Qed.

Lemma equates_2 :
  ∀ y₁ (P:A₀→∀(x₁:A₁),Prop) x₁ x₂,
  P y₁ x₂ → x₁ = y₁ → P x₁ x₂.
Proof using. intros. subst. auto. Qed.

Lemma equates_3 :
  ∀ y₁ (P:A₀→∀(x₁:A₁)(x₂:A₂ x₁),Prop) x₁ x₂ x₃,
  P y₁ x₂ x₃ → x₁ = y₁ → P x₁ x₂ x₃.
Proof using. intros. subst. auto. Qed.

Lemma equates_4 :
  ∀ y₁ (P:A₀→∀(x₁:A₁)(x₂:A₂ x₁)(x₃:A₃ x₂),Prop) x₁ x₂ x₃ x₄,
  P y₁ x₂ x₃ x₄ → x₁ = y₁ → P x₁ x₂ x₃ x₄.
Proof using. intros. subst. auto. Qed.

Lemma equates_5 :
  ∀ y₁ (P:A₀→∀(x₁:A₁)(x₂:A₂ x₁)(x₃:A₃ x₂)(x₄:A₄ x₃),Prop) x₁ x₂ x₃ x₄ x₅,
  P y₁ x₂ x₃ x₄ x₅ → x₁ = y₁ → P x₁ x₂ x₃ x₄ x₅.
Proof using. intros. subst. auto. Qed.

Lemma equates_6 :
  ∀ y₁ (P:A₀→∀(x₁:A₁)(x₂:A₂ x₁)(x₃:A₃ x₂)(x₄:A₄ x₃)(x₅:A₅ x₄),Prop)
  x₁ x₂ x₃ x₄ x₅ x₆,
  P y₁ x₂ x₃ x₄ x₅ x₆ → x₁ = y₁ → P x₁ x₂ x₃ x₄ x₅ x₆.
Proof using. intros. subst. auto. Qed.

End equatesLemma.

Ltac equates_lemma n :=
  match number_to_nat n with
  | 0 ⇒ constr:(equates_0)
  | 1 ⇒ constr:(equates_1)
  | 2 ⇒ constr:(equates_2)
  | 3 ⇒ constr:(equates_3)
  | 4 ⇒ constr:(equates_4)
  | 5 ⇒ constr:(equates_5)
  | 6 ⇒ constr:(equates_6)
  | _ ⇒ fail 100 "equates tactic only support up to arity 6"
  end.

Ltac equates_one n :=
  let L := equates_lemma n in
  eapply L.

Ltac equates_several E cont :=
  let all_pos := match type of E with
    | List.list Boxer ⇒ constr:(E)
    | _ ⇒ constr:((boxer E)::nil)
    end in
  let rec go pos :=
     match pos with
     | nil ⇒ cont tt
     | (boxer ?n)::?pos' ⇒ equates_one n; [ go pos' | ]
     end in
  go all_pos.

Tactic Notation "equates" constr(E) :=
  equates_several E ltac:(fun _ ⇒ idtac).
Tactic Notation "equates" constr(n₁) constr(n₂) :=
  equates (>> n₁ n₂).
Tactic Notation "equates" constr(n₁) constr(n₂) constr(n₃) :=
  equates (>> n₁ n₂ n₃).
Tactic Notation "equates" constr(n₁) constr(n₂) constr(n₃) constr(n₄) :=
  equates (>> n₁ n₂ n₃ n₄).
```

`applys_eq` `H` `i₁` `..` `iK`는 `equates` `i₁` `..` `iK`를 실행한 뒤 첫 번째 하위 목표에 `applys` `H`를 실행하는 것과 같습니다.

더 이상 권장하지 않음: 대신 `applys_eq` `H`를 쓰세요.

```coq (links := 37)
Tactic Notation "applys_eq" constr(H) constr(E) :=
  equates_several E ltac:(fun _ ⇒ sapply H).
Tactic Notation "applys_eq" constr(H) constr(n₁) constr(n₂) :=
  applys_eq H (>> n₁ n₂).
Tactic Notation "applys_eq" constr(H) constr(n₁) constr(n₂) constr(n₃) :=
  applys_eq H (>> n₁ n₂ n₃).
Tactic Notation "applys_eq" constr(H) constr(n₁) constr(n₂) constr(n₃) constr(n₄) :=
  applys_eq H (>> n₁ n₂ n₃ n₄).
```

`applys_eq` `H`는 `P` `y₁` `..` `yN`을 결론으로 하는 가설 `H`로부터 `P` `x₁` `..` `xN` 꼴의 목표를 증명하는 것을 돕습니다. 이때 인자 `xi`와 `yi`는 변환 가능할 수도 있고 아닐 수도 있습니다. 단일화되지 않는 모든 인자에 대해 등식이 만들어집니다.

이 택틱은 모든 인자에 대해 `equates`를 호출한 다음 `applys` `K`를 호출하고, 곁가지 등식에 대해 `reflexivity`를 시도합니다.

```coq (links := 38)
Lemma applys_eq_init : ∀ (P Q:Prop),
  P = Q →
  Q →
  P.
Proof using. intros. subst. auto. Qed.

Lemma applys_eq_step_dep : ∀ B (P Q: (∀ A, A→B)) (T:Type),
  P = Q →
  P T = Q T.
Proof using. intros. subst. auto. Qed.

Lemma applys_eq_step : ∀ A B (P Q:A→B) x y,
  P = Q →
  x = y →
  P x = Q y.
Proof using. intros. subst. auto. Qed.

Ltac applys_eq_loop tt :=
  match goal with
  | ⊢ ?P ?x ⇒
      first [ eapply applys_eq_step; [ applys_eq_loop tt | ]
            | eapply applys_eq_step_dep; applys_eq_loop tt ]
  | _ ⇒ reflexivity
  end.

Ltac applys_eq_core H :=
  eapply applys_eq_init;
  [ applys_eq_loop tt | applys H ];
  try reflexivity.

Tactic Notation "applys_eq" constr(H) :=
  applys_eq_core H.
```

## 모순된 목표
%%%
tag := "LibTactics-lab599"
number := false
%%%

`false_goal`은 어떤 목표든 `False` 목표로 바꿉니다. (아래에 나오는) `false` 택틱과 달리 그 밖에는 아무것도 하지 않습니다

```coq
Tactic Notation "false_goal" :=
  exfalso.
```

`false_post`는 `False` 꼴의 목표를 증명하는 데 쓰는 내부 택틱입니다. 기본 구현에서는 문맥에 `False`나 `C` `x₁` `..` `xN` `=` `D` `y₁` `..` `yM` 꼴의 가설이 있거나, `congruence` 택틱이 어떤 `x`에 대해 `x` `≠` `x`의 증명을 찾으면 목표를 증명합니다.

```coq
Ltac false_post :=
  solve [ assumption | discriminate | congruence ].
```

`false`는 어떤 목표든 `False` 목표로 바꾸고 `false_post`를 호출합니다

```coq
Tactic Notation "false" :=
  false_goal; try false_post.
```

`tryfalse`는 모순을 이용해 목표를 풀어 보고, 풀지 못하면 목표를 그대로 둡니다. `try` `solve` `\[` `false` `\]`와 같습니다.

```coq
Tactic Notation "tryfalse" :=
  try solve [ false ].
```

`false` `E`는 보조정리 `E`를 이용해 목표가 거짓임을 증명하려고 시도합니다. `false` `E₁` `..` `EN`은 `false` `(>>` `E₁` `..` `EN)`과 같은데, 이는 `applys` `(>>` `E₁` `..` `EN)`을 적용해 보고, 그것이 안 되면 `forwards` `H:` `(>>` `E₁` `..` `EN)`에 이어 `false`를 시도합니다

```coq (links := 39)
Ltac false_then E cont :=
  false_goal; first
  [ applys E
  | forwards_then E ltac:(fun M ⇒
      pose M; jauto_set_hyps; intros; false) ];
  cont tt.
  (* 참고: cont 가 필요한가? *)

Tactic Notation "false" constr(E) :=
  false_then E ltac:(fun _ ⇒ idtac).
Tactic Notation "false" constr(E) constr(E₁) :=
  false (>> E E₁).
Tactic Notation "false" constr(E) constr(E₁) constr(E₂) :=
  false (>> E E₁ E₂).
Tactic Notation "false" constr(E) constr(E₁) constr(E₂) constr(E₃) :=
  false (>> E E₁ E₂ E₃).
Tactic Notation "false" constr(E) constr(E₁) constr(E₂) constr(E₃) constr(E₄) :=
  false (>> E E₁ E₂ E₃ E₄).
```

`false_invert` `H`는 `inversion` `H`와 `false`를 호출한 뒤 모순이 드러나는 목표를 증명합니다

```coq
Ltac false_invert_for H :=
  let M := fresh "TEMP" in pose (M := H); inversion H; false.

Tactic Notation "false_invert" constr(H) :=
  try solve [ false_invert_for H | false ].
```

`false_invert`는 문맥에 (또는 목표의 머리에 보이는 전칭 양화된 가설로) `inversion` `H`를 호출해 모순임을 증명할 수 있는 가설 `H`가 적어도 하나 있으면 어떤 목표든 증명합니다.

```coq
Ltac false_invert_iter :=
  match goal with H:_ ⊢ _ ⇒
    solve [ inversion H; false
          | clear H; false_invert_iter
          | fail 2 ] end.

Tactic Notation "false_invert" :=
  intros; solve [ false_invert_iter | false ].
```

`tryfalse_invert` `H`와 `tryfalse_invert`는 위의 택틱과 비슷하지만 목표를 풀지 못하면 그대로 둡니다.

```coq
Tactic Notation "tryfalse_invert" constr(H) :=
  try (false_invert H).

Tactic Notation "tryfalse_invert" :=
  try false_invert.
```

`false_neq_self_hyp`는 문맥에 `E` `≠` `E` 꼴의 가설이 있으면 어떤 목표든 증명합니다. `false`를 제한하고 최적화한 버전입니다. 다른 택틱 안에서만 쓰도록 만든 것입니다.

```coq (links := 40)
Ltac false_neq_self_hyp :=
  match goal with H: ?x ≠ ?x ⊢ _ ⇒
    false_goal; apply H; reflexivity end.
```

# 도입과 일반화
%%%
tag := "LibTactics-lab600"
file := "Introduction-and-Generalization"
number := false
%%%

## 도입
%%%
tag := "LibTactics-lab601"
number := false
%%%

`introv`는 의존적이지 않은 가설에만 이름을 붙일 때 씁니다.

* `∀` `x,` `H` 꼴의 목표에서 `introv`를 호출하면 목표의 머리에서 `∀`로 양화된 변수를 모두 도입하지만, `P` `→` `Q`에서처럼 화살표 생성자 앞에 오는 가설은 도입하지 않습니다.

* `∀` `x,` `H` 꼴도 `P` `→` `Q` 꼴도 아닌 목표에서 `introv`를 호출하면, 이 택틱은 목표가 `∀` `x,` `H`나 `P` `→` `Q` 꼴이 될 때까지 정의를 펼칩니다. 정의를 펼쳐도 이런 꼴의 목표가 나오지 않으면 `introv` 택틱은 아무것도 하지 않습니다.

```coq (links := 41)
(* introv_rec 는 눈에 보이는 모든 변수를 도입합니다.
   어떤 정의도 펼치려 하지 않습니다. *)

Ltac introv_rec :=
  match goal with
  | ⊢ ?P → ?Q ⇒ idtac
  | ⊢ ∀ _, _ ⇒ intro; introv_rec
  | ⊢ _ ⇒ idtac
  end.

(* introv_noarg 는 목표를 강제로 ∀ 나 → 꼴로 만든 다음,
   introv_rec 를 호출해 변수를 도입합니다
   (하나도 없을 수 있는데, 그때 introv 는 hnf 와 같습니다).
   목표가 곱이 아니면 아무것도 하지 않습니다. *)

Ltac introv_noarg :=
  match goal with
  | ⊢ ?P → ?Q ⇒ idtac
  | ⊢ ∀ _, _ ⇒ introv_rec
  | ⊢ ?G ⇒ hnf;
     match goal with
     | ⊢ ?P → ?Q ⇒ idtac
     | ⊢ ∀ _, _ ⇒ introv_rec
     end
  | ⊢ _ ⇒ idtac
  end.

  (* 더 단순하지만 아마도 덜 효율적인 구현 *)
  Ltac introv_noarg_not_optimized :=
    intro; match goal with H:_⊢_ ⇒ revert H end; introv_rec.

(* introv_arg H 는 이 가설 앞에 오는 ∀ 로 양화된 변수들을
   도입한 뒤, 의존적이지 않은 가설 하나를
   H 라는 이름으로 도입합니다.
   도입할 가설이 없으면
   이 택틱은 실패합니다. *)
(* 참고: introv 안의 __ 는 "intros" 를 뜻합니다 *)

Ltac introv_arg H :=
  hnf; match goal with
  | ⊢ ?P → ?Q ⇒ intros H
  | ⊢ ∀ _, _ ⇒ intro; introv_arg H
  end.

(* introv I1 .. IN 은 introv Ik 를 반복합니다 *)

Tactic Notation "introv" :=
  introv_noarg.
Tactic Notation "introv" simple_intropattern(I₁) :=
  introv_arg I₁.
Tactic Notation "introv" simple_intropattern(I₁) simple_intropattern(I₂) :=
  introv I₁; introv I₂.
Tactic Notation "introv" simple_intropattern(I₁) simple_intropattern(I₂)
 simple_intropattern(I₃) :=
  introv I₁; introv I₂ I₃.
Tactic Notation "introv" simple_intropattern(I₁) simple_intropattern(I₂)
 simple_intropattern(I₃) simple_intropattern(I₄) :=
  introv I₁; introv I₂ I₃ I₄.
Tactic Notation "introv" simple_intropattern(I₁) simple_intropattern(I₂)
 simple_intropattern(I₃) simple_intropattern(I₄) simple_intropattern(I₅) :=
  introv I₁; introv I₂ I₃ I₄ I₅.
Tactic Notation "introv" simple_intropattern(I₁) simple_intropattern(I₂)
 simple_intropattern(I₃) simple_intropattern(I₄) simple_intropattern(I₅)
 simple_intropattern(I₆) :=
  introv I₁; introv I₂ I₃ I₄ I₅ I₆.
Tactic Notation "introv" simple_intropattern(I₁) simple_intropattern(I₂)
 simple_intropattern(I₃) simple_intropattern(I₄) simple_intropattern(I₅)
 simple_intropattern(I₆) simple_intropattern(I₇) :=
  introv I₁; introv I₂ I₃ I₄ I₅ I₆ I₇.
Tactic Notation "introv" simple_intropattern(I₁) simple_intropattern(I₂)
 simple_intropattern(I₃) simple_intropattern(I₄) simple_intropattern(I₅)
 simple_intropattern(I₆) simple_intropattern(I₇) simple_intropattern(I₈) :=
  introv I₁; introv I₂ I₃ I₄ I₅ I₆ I₇ I₈.
Tactic Notation "introv" simple_intropattern(I₁) simple_intropattern(I₂)
 simple_intropattern(I₃) simple_intropattern(I₄) simple_intropattern(I₅)
 simple_intropattern(I₆) simple_intropattern(I₇) simple_intropattern(I₈)
 simple_intropattern(I₉) :=
  introv I₁; introv I₂ I₃ I₄ I₅ I₆ I₇ I₈ I₉.
Tactic Notation "introv" simple_intropattern(I₁) simple_intropattern(I₂)
 simple_intropattern(I₃) simple_intropattern(I₄) simple_intropattern(I₅)
 simple_intropattern(I₆) simple_intropattern(I₇) simple_intropattern(I₈)
 simple_intropattern(I₉) simple_intropattern(I₁₀) :=
  introv I₁; introv I₂ I₃ I₄ I₅ I₆ I₇ I₈ I₉ I₁₀.
```

`intros_all`은 가능한 한 계속 `intro`를 반복합니다. `intros`와 달리 도중에 만나는 정의는 모두 펼칩니다. 부정의 정의도 펼친다는 점에 유의하세요. 그래서 `∀` `x,` `P` `x` `→` `¬Q` 꼴의 목표에 `intros_all`을 적용하면 `x`와 `P` `x`와 `Q`를 도입하고, 목표에는 `False`가 남습니다.

```coq
Tactic Notation "intros_all" :=
  repeat intro.
```

`intros_hnf`는 가설 하나를 도입하고 그것을 머리 정규형으로 만듭니다

```coq
Tactic Notation "intro_hnf" :=
  intro; match goal with H: _ ⊢ _ ⇒ hnf in H end.
```

## `⇒`와 `=>>`를 이용한 도입
%%%
tag := "LibTactics-lab602"
number := false
%%%

```coq (links := 42)
(* ⇒ I1 .. IN 은 intros I1 .. IN 과 같습니다 *)

Ltac ltac_intros_post := idtac.

Tactic Notation "=>" :=
  intros.
Tactic Notation "=>" simple_intropattern(I₁) :=
  intros I₁.
Tactic Notation "=>" simple_intropattern(I₁) simple_intropattern(I₂) :=
  intros I₁ I₂.
Tactic Notation "=>" simple_intropattern(I₁) simple_intropattern(I₂)
 simple_intropattern(I₃) :=
  intros I₁ I₂ I₃.
Tactic Notation "=>" simple_intropattern(I₁) simple_intropattern(I₂)
 simple_intropattern(I₃) simple_intropattern(I₄) :=
  intros I₁ I₂ I₃ I₄.
Tactic Notation "=>" simple_intropattern(I₁) simple_intropattern(I₂)
 simple_intropattern(I₃) simple_intropattern(I₄) simple_intropattern(I₅) :=
  intros I₁ I₂ I₃ I₄ I₅.
Tactic Notation "=>" simple_intropattern(I₁) simple_intropattern(I₂)
 simple_intropattern(I₃) simple_intropattern(I₄) simple_intropattern(I₅)
 simple_intropattern(I₆) :=
  intros I₁ I₂ I₃ I₄ I₅ I₆.
Tactic Notation "=>" simple_intropattern(I₁) simple_intropattern(I₂)
 simple_intropattern(I₃) simple_intropattern(I₄) simple_intropattern(I₅)
 simple_intropattern(I₆) simple_intropattern(I₇) :=
  intros I₁ I₂ I₃ I₄ I₅ I₆ I₇.
Tactic Notation "=>" simple_intropattern(I₁) simple_intropattern(I₂)
 simple_intropattern(I₃) simple_intropattern(I₄) simple_intropattern(I₅)
 simple_intropattern(I₆) simple_intropattern(I₇) simple_intropattern(I₈) :=
  intros I₁ I₂ I₃ I₄ I₅ I₆ I₇ I₈.
Tactic Notation "=>" simple_intropattern(I₁) simple_intropattern(I₂)
 simple_intropattern(I₃) simple_intropattern(I₄) simple_intropattern(I₅)
 simple_intropattern(I₆) simple_intropattern(I₇) simple_intropattern(I₈)
 simple_intropattern(I₉) :=
  intros I₁ I₂ I₃ I₄ I₅ I₆ I₇ I₈ I₉.
Tactic Notation "=>" simple_intropattern(I₁) simple_intropattern(I₂)
 simple_intropattern(I₃) simple_intropattern(I₄) simple_intropattern(I₅)
 simple_intropattern(I₆) simple_intropattern(I₇) simple_intropattern(I₈)
 simple_intropattern(I₉) simple_intropattern(I₁₀) :=
  intros I₁ I₂ I₃ I₄ I₅ I₆ I₇ I₈ I₉ I₁₀.

(* =>> 는 먼저 의존적이지 않은 변수를 모두 도입한 다음,
   intros 처럼 동작합니다. 머리에 보이는 양화사가 없으면
   hnf 를 써서 목표의 머리를 펼칩니다.

   참고: Inhab 의 인스턴스는 의존적이지 않은 것으로 취급되어
   자동으로 도입됩니다. *)

(* 참고: 이 택틱은 나중에 Inhab 을 지원하도록 재정의됩니다 *)
Ltac intro_nondeps_aux_special_intro G :=
  fail.

Ltac intro_nondeps_aux is_already_hnf :=
  match goal with
  | ⊢ (?P → ?Q) ⇒ idtac
  | ⊢ ?G → _ ⇒ intro_nondeps_aux_special_intro G;
                  intro; intro_nondeps_aux true
  | ⊢ (∀ _,_) ⇒ intros ?; intro_nondeps_aux true
  | ⊢ _ ⇒
     match is_already_hnf with
     | true ⇒ idtac
     | false ⇒ hnf; intro_nondeps_aux true
     end
  end.

Ltac intro_nondeps tt := intro_nondeps_aux false.

Tactic Notation "=>>" :=
  intro_nondeps tt.
Tactic Notation "=>>" simple_intropattern(I₁) :=
  =>>; intros I₁.
Tactic Notation "=>>" simple_intropattern(I₁) simple_intropattern(I₂) :=
  =>>; intros I₁ I₂.
Tactic Notation "=>>" simple_intropattern(I₁) simple_intropattern(I₂)
 simple_intropattern(I₃) :=
  =>>; intros I₁ I₂ I₃.
Tactic Notation "=>>" simple_intropattern(I₁) simple_intropattern(I₂)
 simple_intropattern(I₃) simple_intropattern(I₄) :=
  =>>; intros I₁ I₂ I₃ I₄.
Tactic Notation "=>>" simple_intropattern(I₁) simple_intropattern(I₂)
 simple_intropattern(I₃) simple_intropattern(I₄) simple_intropattern(I₅) :=
  =>>; intros I₁ I₂ I₃ I₄ I₅.
Tactic Notation "=>>" simple_intropattern(I₁) simple_intropattern(I₂)
 simple_intropattern(I₃) simple_intropattern(I₄) simple_intropattern(I₅)
 simple_intropattern(I₆) :=
  =>>; intros I₁ I₂ I₃ I₄ I₅ I₆.
Tactic Notation "=>>" simple_intropattern(I₁) simple_intropattern(I₂)
 simple_intropattern(I₃) simple_intropattern(I₄) simple_intropattern(I₅)
 simple_intropattern(I₆) simple_intropattern(I₇) :=
  =>>; intros I₁ I₂ I₃ I₄ I₅ I₆ I₇.
Tactic Notation "=>>" simple_intropattern(I₁) simple_intropattern(I₂)
 simple_intropattern(I₃) simple_intropattern(I₄) simple_intropattern(I₅)
 simple_intropattern(I₆) simple_intropattern(I₇) simple_intropattern(I₈) :=
  =>>; intros I₁ I₂ I₃ I₄ I₅ I₆ I₇ I₈.
Tactic Notation "=>>" simple_intropattern(I₁) simple_intropattern(I₂)
 simple_intropattern(I₃) simple_intropattern(I₄) simple_intropattern(I₅)
 simple_intropattern(I₆) simple_intropattern(I₇) simple_intropattern(I₈)
 simple_intropattern(I₉) :=
  =>>; intros I₁ I₂ I₃ I₄ I₅ I₆ I₇ I₈ I₉.
Tactic Notation "=>>" simple_intropattern(I₁) simple_intropattern(I₂)
 simple_intropattern(I₃) simple_intropattern(I₄) simple_intropattern(I₅)
 simple_intropattern(I₆) simple_intropattern(I₇) simple_intropattern(I₈)
 simple_intropattern(I₉) simple_intropattern(I₁₀) :=
  =>>; intros I₁ I₂ I₃ I₄ I₅ I₆ I₇ I₈ I₉ I₁₀.
```

## 일반화
%%%
tag := "LibTactics-lab603"
number := false
%%%

`gen` `X₁` `..` `XN`은 변수 `XN`...`X₁`에 대해 차례로 `generalize` `dependent`를 호출하는 것의 줄임입니다. `generalize` 택틱의 관례에 따라 변수가 역순으로 일반화된다는 점에 유의하세요. 즉 결과 목표에서 `X₁`이 첫 번째로 양화된 변수가 됩니다.

```coq
Tactic Notation "gen" ident(X₁) :=
  generalize dependent X₁.
Tactic Notation "gen" ident(X₁) ident(X₂) :=
  gen X₂; gen X₁.
Tactic Notation "gen" ident(X₁) ident(X₂) ident(X₃) :=
  gen X₃; gen X₂; gen X₁.
Tactic Notation "gen" ident(X₁) ident(X₂) ident(X₃) ident(X₄)  :=
  gen X₄; gen X₃; gen X₂; gen X₁.
Tactic Notation "gen" ident(X₁) ident(X₂) ident(X₃) ident(X₄) ident(X₅) :=
  gen X₅; gen X₄; gen X₃; gen X₂; gen X₁.
Tactic Notation "gen" ident(X₁) ident(X₂) ident(X₃) ident(X₄) ident(X₅)
 ident(X₆) :=
  gen X₆; gen X₅; gen X₄; gen X₃; gen X₂; gen X₁.
Tactic Notation "gen" ident(X₁) ident(X₂) ident(X₃) ident(X₄) ident(X₅)
 ident(X₆) ident(X₇) :=
  gen X₇; gen X₆; gen X₅; gen X₄; gen X₃; gen X₂; gen X₁.
Tactic Notation "gen" ident(X₁) ident(X₂) ident(X₃) ident(X₄) ident(X₅)
 ident(X₆) ident(X₇) ident(X₈) :=
  gen X₈; gen X₇; gen X₆; gen X₅; gen X₄; gen X₃; gen X₂; gen X₁.
Tactic Notation "gen" ident(X₁) ident(X₂) ident(X₃) ident(X₄) ident(X₅)
 ident(X₆) ident(X₇) ident(X₈) ident(X₉) :=
  gen X₉; gen X₈; gen X₇; gen X₆; gen X₅; gen X₄; gen X₃; gen X₂; gen X₁.
Tactic Notation "gen" ident(X₁) ident(X₂) ident(X₃) ident(X₄) ident(X₅)
 ident(X₆) ident(X₇) ident(X₈) ident(X₉) ident(X₁₀) :=
  gen X₁₀; gen X₉; gen X₈; gen X₇; gen X₆; gen X₅; gen X₄; gen X₃; gen X₂; gen X₁.
```

`generalizes` `X`는 `generalize` `X;` `clear` `X`를 호출하는 것의 줄임입니다. 의존성을 지원하지 않으므로 `gen` `X` 택틱보다 약합니다. 주로 택틱을 작성할 때 쓰려는 것입니다.

```coq
Tactic Notation "generalizes" hyp(X) :=
  generalize X; clear X.
Tactic Notation "generalizes" hyp(X₁) hyp(X₂) :=
  generalizes X₁; generalizes X₂.
Tactic Notation "generalizes" hyp(X₁) hyp(X₂) hyp(X₃) :=
  generalizes X₁ X₂; generalizes X₃.
Tactic Notation "generalizes" hyp(X₁) hyp(X₂) hyp(X₃) hyp(X₄) :=
  generalizes X₁ X₂ X₃; generalizes X₄.
```

## 이름 붙이기
%%%
tag := "LibTactics-lab604"
number := false
%%%

`sets` `X:` `E`는 `set` `(X` `:=` `E)` `in` `×`와 같습니다. 즉 `E`의 모든 출현을, 정의가 `E`인 새 메타 변수 `X`로 바꿉니다.

```coq
Tactic Notation "sets" ident(X) ":" constr(E) :=
  set (X := E) in ×.
```

`def_to_eq` `E` `X` `H`는 `X` `:=` `E`가 지역 정의일 때 쓸 수 있습니다. 가정 `H:` `X` `=` `E`를 추가한 다음 `X`의 정의를 지웁니다. `def_to_eq_sym`도 비슷하지만 등식 `H:` `E` `=` `X`를 만든다는 점이 다릅니다.

```coq (links := 43)
Ltac def_to_eq X HX E :=
  assert (HX : X = E) by reflexivity; clearbody X.
Ltac def_to_eq_sym X HX E :=
  assert (HX : E = X) by reflexivity; clearbody X.
```

`set_eq` `X` `H:` `E`는 새 이름 `X`에 대해 등식 `H:` `X` `=` `E`를 만들고, 현재 목표에서 `E`를 `X`로 바꿉니다. `set_eq` `X:` `E`와 `set_eq:` `E` 문법도 쓸 수 있습니다. 마찬가지로 `set_eq` `<-` `X` `H:` `E`는 등식 `H:` `E` `=` `X`를 만듭니다.

`sets_eq` `X` `HX:` `E`도 같은 일을 하지만 목표의 모든 곳에서 `E`를 `X`로 바꿉니다. `sets_eq` `X` `HX:` `E` `in` `H`는 `H` 안에서 바꿉니다. `set_eq` `X` `HX:` `E` `in` `⊢`는 치환을 전혀 하지 않습니다.

```coq
Tactic Notation "set_eq" ident(X) ident(HX) ":" constr(E) :=
  set (X := E); def_to_eq X HX E.
Tactic Notation "set_eq" ident(X) ":" constr(E) :=
  let HX := fresh "EQ" X in set_eq X HX: E.
Tactic Notation "set_eq" ":" constr(E) :=
  let X := fresh "X" in set_eq X: E.

Tactic Notation "set_eq" "<-" ident(X) ident(HX) ":" constr(E) :=
  set (X := E); def_to_eq_sym X HX E.
Tactic Notation "set_eq" "<-" ident(X) ":" constr(E) :=
  let HX := fresh "EQ" X in set_eq <- X HX: E.
Tactic Notation "set_eq" "<-" ":" constr(E) :=
  let X := fresh "X" in set_eq <- X: E.

Tactic Notation "sets_eq" ident(X) ident(HX) ":" constr(E) :=
  set (X := E) in *; def_to_eq X HX E.
Tactic Notation "sets_eq" ident(X) ":" constr(E) :=
  let HX := fresh "EQ" X in sets_eq X HX: E.
Tactic Notation "sets_eq" ":" constr(E) :=
  let X := fresh "X" in sets_eq X: E.

Tactic Notation "sets_eq" "<-" ident(X) ident(HX) ":" constr(E) :=
  set (X := E) in *; def_to_eq_sym X HX E.
Tactic Notation "sets_eq" "<-" ident(X) ":" constr(E) :=
  let HX := fresh "EQ" X in sets_eq <- X HX: E.
Tactic Notation "sets_eq" "<-" ":" constr(E) :=
  let X := fresh "X" in sets_eq <- X: E.

Tactic Notation "set_eq" ident(X) ident(HX) ":" constr(E) "in" hyp(H) :=
  set (X := E) in H; def_to_eq X HX E.
Tactic Notation "set_eq" ident(X) ":" constr(E) "in" hyp(H) :=
  let HX := fresh "EQ" X in set_eq X HX: E in H.
Tactic Notation "set_eq" ":" constr(E) "in" hyp(H) :=
  let X := fresh "X" in set_eq X: E in H.

Tactic Notation "set_eq" "<-" ident(X) ident(HX) ":" constr(E) "in" hyp(H) :=
  set (X := E) in H; def_to_eq_sym X HX E.
Tactic Notation "set_eq" "<-" ident(X) ":" constr(E) "in" hyp(H) :=
  let HX := fresh "EQ" X in set_eq <- X HX: E in H.
Tactic Notation "set_eq" "<-" ":" constr(E) "in" hyp(H) :=
  let X := fresh "X" in set_eq <- X: E in H.

Tactic Notation "set_eq" ident(X) ident(HX) ":" constr(E) "in" "⊢" :=
  set (X := E) in ⊢; def_to_eq X HX E.
Tactic Notation "set_eq" ident(X) ":" constr(E) "in" "⊢" :=
  let HX := fresh "EQ" X in set_eq X HX: E in ⊢.
Tactic Notation "set_eq" ":" constr(E) "in" "⊢" :=
  let X := fresh "X" in set_eq X: E in ⊢.

Tactic Notation "set_eq" "<-" ident(X) ident(HX) ":" constr(E) "in" "⊢" :=
  set (X := E) in ⊢; def_to_eq_sym X HX E.
Tactic Notation "set_eq" "<-" ident(X) ":" constr(E) "in" "⊢" :=
  let HX := fresh "EQ" X in set_eq <- X HX: E in ⊢.
Tactic Notation "set_eq" "<-" ":" constr(E) "in" "⊢" :=
  let X := fresh "X" in set_eq <- X: E in ⊢.
```

`gen_eq` `X:` `E`는 등식을 도입해서, 흔히 정보를 잃어버리는 `induction` 택틱의 한계를 피해 가기 위한 택틱입니다. `gen_eq` `E` `as` `X`는 항 `E`의 모든 출현을 새 변수 `X`로 바꾸고, 등식 `X` `=` `E`를 현재 결론에 추가 가설로 붙입니다. 다시 말해 결론 `C`가 `(X` `=` `E)` `→` `C`로 바뀝니다. `gen_eq:` `E`와 `gen_eq:` `E` `as` `X`도 받아들입니다.

```coq
Tactic Notation "gen_eq" ident(X) ":" constr(E) :=
  let EQ := fresh "EQ" X in sets_eq X EQ: E; revert EQ.
Tactic Notation "gen_eq" ":" constr(E) :=
  let X := fresh "X" in gen_eq X: E.
Tactic Notation "gen_eq" ":" constr(E) "as" ident(X) :=
  gen_eq X: E.
Tactic Notation "gen_eq" ident(X₁) ":" constr(E₁) ","
  ident(X₂) ":" constr(E₂) :=
  gen_eq X₂: E₂; gen_eq X₁: E₁.
Tactic Notation "gen_eq" ident(X₁) ":" constr(E₁) ","
  ident(X₂) ":" constr(E₂) "," ident(X₃) ":" constr(E₃) :=
  gen_eq X₃: E₃; gen_eq X₂: E₂; gen_eq X₁: E₁.
```

`sets_let` `X`는 목표에서 첫 번째 let 식을 찾아 그 본문에 `X`라는 이름을 붙입니다. `sets_eq_let` `X`도 비슷하지만 명시적인 등식을 만든다는 점이 다릅니다. `sets_let` `X` `in` `H`와 `sets_eq_let` `X` `in` `H` 택틱으로는 특정 가설을 지정할 수 있습니다(기본적으로는 `let`을 포함한 첫 번째 가설을 대상으로 합니다).

알려진 한계: ltac 에서는 항 안에 있는 여러 let-in 구문에 이름을 붙이는 기능을 지원할 수 없는 것 같습니다.

```coq
Ltac sets_let_base tac :=
  match goal with
  | ⊢ context[let _ := ?E in _] ⇒ tac E; cbv zeta
  | H: context[let _ := ?E in _] ⊢ _ ⇒ tac E; cbv zeta in H
  end.

Ltac sets_let_in_base H tac :=
  match type of H with context[let _ := ?E in _] ⇒
    tac E; cbv zeta in H end.

Tactic Notation "sets_let" ident(X) :=
  sets_let_base ltac:(fun E ⇒ sets X: E).
Tactic Notation "sets_let" ident(X) "in" hyp(H) :=
  sets_let_in_base H ltac:(fun E ⇒ sets X: E).
Tactic Notation "sets_eq_let" ident(X) :=
  sets_let_base ltac:(fun E ⇒ sets_eq X: E).
Tactic Notation "sets_eq_let" ident(X) "in" hyp(H) :=
  sets_let_in_base H ltac:(fun E ⇒ sets_eq X: E).
```

# 재작성
%%%
tag := "LibTactics-lab605"
file := "Rewriting"
number := false
%%%

`rewrites` `E`는 `rewrite`와 비슷하지만, 가설을 즉석에서 지우는 `rm` 지시자를 지원하고, `rewrites`를 호출하기 전에 먼저 `forwards`를 호출하라는 뜻으로 `rewrites` `(>>` `E₁` `E₂` `E₃)` 꼴의 인자 리스트도 지원한다는 점이 다릅니다.

```coq (links := 44)
Ltac rewrites_base E cont :=
  match type of E with
  | List.list Boxer ⇒ forwards_then E cont
  | _ ⇒ cont E; fast_rm_inside E
  end.

Tactic Notation "rewrites" constr(E) :=
  rewrites_base E ltac:(fun M ⇒ rewrite M ).
Tactic Notation "rewrites" constr(E) "in" hyp(H) :=
  rewrites_base E ltac:(fun M ⇒ rewrite M in H).
Tactic Notation "rewrites" constr(E) "in" "*" :=
  rewrites_base E ltac:(fun M ⇒ rewrite M in *).
Tactic Notation "rewrites" "<-" constr(E) :=
  rewrites_base E ltac:(fun M ⇒ rewrite <- M ).
Tactic Notation "rewrites" "<-" constr(E) "in" hyp(H) :=
  rewrites_base E ltac:(fun M ⇒ rewrite <- M in H).
Tactic Notation "rewrites" "<-" constr(E) "in" "*" :=
  rewrites_base E ltac:(fun M ⇒ rewrite <- M in *).
```

`erewrites` `E`는 `erewrite`와 비슷하지만, 가설을 즉석에서 지우는 `rm` 지시자를 지원하고, `rewrites`를 호출하기 전에 먼저 `forwards`를 호출하라는 뜻으로 `rewrites` `(>>` `E₁` `E₂` `E₃)` 꼴의 인자 리스트도 지원한다는 점이 다릅니다.

```coq
Tactic Notation "erewrites" constr(E) :=
  rewrites_base E ltac:(fun M ⇒ erewrite M ).
Tactic Notation "erewrites" constr(E) "in" hyp(H) :=
  rewrites_base E ltac:(fun M ⇒ erewrite M in H).
Tactic Notation "erewrites" constr(E) "in" "*" :=
  rewrites_base E ltac:(fun M ⇒ erewrite M in *).
Tactic Notation "erewrites" "<-" constr(E) :=
  rewrites_base E ltac:(fun M ⇒ erewrite <- M ).
Tactic Notation "erewrites" "<-" constr(E) "in" hyp(H) :=
  rewrites_base E ltac:(fun M ⇒ erewrite <- M in H).
Tactic Notation "erewrites" "<-" constr(E) "in" "*" :=
  rewrites_base E ltac:(fun M ⇒ erewrite <- M in *).

(* --참고: 아래 택틱들도 rewrites 를 쓰도록 확장해야 할까? *)
```

`rewrite_all` `E`는 `rewrite` `E`를 가능한 한 계속 반복하는 버전입니다. 주의: 이 택틱은 쉽게 무한 루프에 빠질 수 있습니다. 오른쪽에서 왼쪽으로 재작성하거나 가설 안에서 재작성하는 문법은 `rewrite`의 문법과 비슷합니다.

```coq
Tactic Notation "rewrite_all" constr(E) :=
  repeat rewrite E.
Tactic Notation "rewrite_all" "<-" constr(E) :=
  repeat rewrite <- E.
Tactic Notation "rewrite_all" constr(E) "in" ident(H) :=
  repeat rewrite E in H.
Tactic Notation "rewrite_all" "<-" constr(E) "in" ident(H) :=
  repeat rewrite <- E in H.
Tactic Notation "rewrite_all" constr(E) "in" "*" :=
  repeat rewrite E in ×.
Tactic Notation "rewrite_all" "<-" constr(E) "in" "*" :=
  repeat rewrite <- E in ×.
```

`asserts_rewrite` `E`는 등식 `E`가 성립한다고 단언하고(그에 해당하는 하위 목표가 생깁니다) 그 등식으로 현재 목표를 곧바로 재작성합니다. 등식에 이름을 붙였다가 나중에 지우는 수고를 덜어 줍니다. 오른쪽에서 왼쪽으로 재작성하거나 가설 안에서 재작성하는 문법은 `rewrite`의 문법과 비슷합니다. 참고: `replaces` 택틱도 비슷한 역할을 합니다.

```coq
Ltac asserts_rewrite_tactic E action :=
  let EQ := fresh "TEMP" in (assert (EQ : E);
  [ idtac | action EQ; clear EQ ]).

Tactic Notation "asserts_rewrite" constr(E) :=
  asserts_rewrite_tactic E ltac:(fun EQ ⇒ rewrite EQ).
Tactic Notation "asserts_rewrite" "<-" constr(E) :=
  asserts_rewrite_tactic E ltac:(fun EQ ⇒ rewrite <- EQ).
Tactic Notation "asserts_rewrite" constr(E) "in" hyp(H) :=
  asserts_rewrite_tactic E ltac:(fun EQ ⇒ rewrite EQ in H).
Tactic Notation "asserts_rewrite" "<-" constr(E) "in" hyp(H) :=
  asserts_rewrite_tactic E ltac:(fun EQ ⇒ rewrite <- EQ in H).
Tactic Notation "asserts_rewrite" constr(E) "in" "*" :=
  asserts_rewrite_tactic E ltac:(fun EQ ⇒ rewrite EQ in *).
Tactic Notation "asserts_rewrite" "<-" constr(E) "in" "*" :=
  asserts_rewrite_tactic E ltac:(fun EQ ⇒ rewrite <- EQ in *).
```

`cuts_rewrite` `E`는 `asserts_rewrite` `E`와 같지만 하위 목표의 순서가 뒤바뀝니다.

```coq
Ltac cuts_rewrite_tactic E action :=
  let EQ := fresh "TEMP" in (cuts EQ: E;
  [ action EQ; clear EQ | idtac ]).

Tactic Notation "cuts_rewrite" constr(E) :=
  cuts_rewrite_tactic E ltac:(fun EQ ⇒ rewrite EQ).
Tactic Notation "cuts_rewrite" "<-" constr(E) :=
  cuts_rewrite_tactic E ltac:(fun EQ ⇒ rewrite <- EQ).
Tactic Notation "cuts_rewrite" constr(E) "in" hyp(H) :=
  cuts_rewrite_tactic E ltac:(fun EQ ⇒ rewrite EQ in H).
Tactic Notation "cuts_rewrite" "<-" constr(E) "in" hyp(H) :=
  cuts_rewrite_tactic E ltac:(fun EQ ⇒ rewrite <- EQ in H).
```

`rewrite_except` `H` `EQ`는 가설 `H`를 제외한 모든 곳에서 등식 `EQ`로 재작성합니다. 주로 다른 택틱에서 유용합니다.

```coq
Ltac rewrite_except H EQ :=
  let K := fresh "TEMP" in let T := type of H in
  set (K := T) in H;
  rewrite EQ in *; unfold K in H; clear K.
```

`rewrites` `E` `at` `K`는 `E`가 `T₁` `=` `T₂` 꼴일 때 쓸 수 있으며, 현재 목표에서 `T₁`의 `K`번째 출현에서 등식 `E`로 재작성합니다. `rewrites` `<-` `E` `at` `K`와 `rewrites` `E` `at` `K` `in` `H` 문법도 쓸 수 있습니다.

```coq (links := 45)
Tactic Notation "rewrites" constr(E) "at" constr(K) :=
  match type of E with ?T₁ = ?T₂ ⇒
    ltac_action_at K of T₁ do (rewrites E) end.
Tactic Notation "rewrites" "<-" constr(E) "at" constr(K) :=
  match type of E with ?T₁ = ?T₂ ⇒
    ltac_action_at K of T₂ do (rewrites <- E) end.
Tactic Notation "rewrites" constr(E) "at" constr(K) "in" hyp(H) :=
  match type of E with ?T₁ = ?T₂ ⇒
    ltac_action_at K of T₁ in H do (rewrites E in H) end.
Tactic Notation "rewrites" "<-" constr(E) "at" constr(K) "in" hyp(H) :=
  match type of E with ?T₁ = ?T₂ ⇒
    ltac_action_at K of T₂ in H do (rewrites <- E in H) end.
```

## Replace
%%%
tag := "LibTactics-lab606"
number := false
%%%

`replaces` `E` `with` `F`는 `replace` `E` `with` `F`와 같지만 등식 `E` `=` `F`가 첫 번째 하위 목표로 생긴다는 점이 다릅니다. `replaces` `E` `with` `F` `in` `H` 문법도 쓸 수 있습니다. `replace`와 달리 `replaces`는 `assumption`으로 등식을 풀려고 시도하지 않는다는 점에 유의하세요. 참고: `replaces` `E` `with` `F`는 `asserts_rewrite` `(E` `=` `F)`와 비슷합니다.

```coq (links := 46)
Tactic Notation "replaces" constr(E) "with" constr(F) :=
  let T := fresh "TEMP" in assert (T: E = F); [ | replace E with F; clear T ].

Tactic Notation "replaces" constr(E) "with" constr(F) "in" hyp(H) :=
  let T := fresh "TEMP" in assert (T: E = F); [ | replace E with F in H; clear T ].
```

`replaces` `E` `at` `K` `with` `F`는 현재 목표에서 `E`의 `K`번째 출현을 `F`로 바꿉니다. `replaces` `E` `at` `K` `with` `F` `in` `H` 문법도 쓸 수 있습니다.

```coq (links := 47)
Tactic Notation "replaces" constr(E) "at" constr(K) "with" constr(F) :=
  let T := fresh "TEMP" in assert (T: E = F); [ | rewrites T at K; clear T ].

Tactic Notation "replaces" constr(E) "at" constr(K) "with" constr(F) "in" hyp(H) :=
  let T := fresh "TEMP" in assert (T: E = F); [ | rewrites T at K in H; clear T ].
```

## Change
%%%
tag := "LibTactics-lab607"
number := false
%%%

`changes`는 `change`와 비슷하지만, 할 일을 해내지 못했을 때 조용히 넘어가지 않는다는 점이 다릅니다. (`changes`는 `rewrite`로 구현되어 있으므로 원래의 `change` 택틱보다 베타 축약을 더 많이 수행할 수 있다는 점에 유의하세요.

```coq (links := 48)
(* --참고: "changes (E1 = E2)" 도 지원해야 할까? *)

Tactic Notation "changes" constr(E₁) "with" constr(E₂) "in" hyp(H) :=
  asserts_rewrite (E₁ = E₂) in H; [ reflexivity | ].

Tactic Notation "changes" constr(E₁) "with" constr(E₂) :=
  asserts_rewrite (E₁ = E₂); [ reflexivity | ].

Tactic Notation "changes" constr(E₁) "with" constr(E₂) "in" "*" :=
  asserts_rewrite (E₁ = E₂) in *; [ reflexivity | ].
```

## 이름 바꾸기
%%%
tag := "LibTactics-lab608"
number := false
%%%

`renames` `X₁` `to` `Y₁,` `...,` `XN` `to` `YN`은 이름 바꾸기 연산 `rename` `Xi` `into` `Yi`를 연달아 실행하는 것의 줄임입니다.

```coq
Tactic Notation "renames" ident(X₁) "to" ident(Y₁) :=
  rename X₁ into Y₁.
Tactic Notation "renames" ident(X₁) "to" ident(Y₁) ","
 ident(X₂) "to" ident(Y₂) :=
  renames X₁ to Y₁; renames X₂ to Y₂.
Tactic Notation "renames" ident(X₁) "to" ident(Y₁) ","
 ident(X₂) "to" ident(Y₂) "," ident(X₃) "to" ident(Y₃) :=
  renames X₁ to Y₁; renames X₂ to Y₂, X₃ to Y₃.
Tactic Notation "renames" ident(X₁) "to" ident(Y₁) ","
 ident(X₂) "to" ident(Y₂) "," ident(X₃) "to" ident(Y₃) ","
 ident(X₄) "to" ident(Y₄) :=
  renames X₁ to Y₁; renames X₂ to Y₂, X₃ to Y₃, X₄ to Y₄.
Tactic Notation "renames" ident(X₁) "to" ident(Y₁) ","
 ident(X₂) "to" ident(Y₂) "," ident(X₃) "to" ident(Y₃) ","
 ident(X₄) "to" ident(Y₄) "," ident(X₅) "to" ident(Y₅) :=
  renames X₁ to Y₁; renames X₂ to Y₂, X₃ to Y₃, X₄ to Y₄, X₅ to Y₅.
Tactic Notation "renames" ident(X₁) "to" ident(Y₁) ","
 ident(X₂) "to" ident(Y₂) "," ident(X₃) "to" ident(Y₃) ","
 ident(X₄) "to" ident(Y₄) "," ident(X₅) "to" ident(Y₅) ","
 ident(X₆) "to" ident(Y₆) :=
  renames X₁ to Y₁; renames X₂ to Y₂, X₃ to Y₃, X₄ to Y₄, X₅ to Y₅, X₆ to Y₆.
```

## 펼치기
%%%
tag := "LibTactics-lab609"
number := false
%%%

`unfolds`는 목표의 머리 정의를 펼칩니다. 즉 목표가 `P` `x₁` `...` `xN` 꼴이면 `unfold` `P`를 호출합니다. 목표가 등식이면 왼쪽의 머리 상수를 펼쳐 보고, 그것이 안 되면 오른쪽에서 시도합니다. 목표가 곱이면 먼저 `intros`를 호출합니다. 주의: 이 택틱은 LibReflect 에서 재정의됩니다.

```coq (links := 49)
Ltac apply_to_head_of E cont :=
  let go E :=
    let P := get_head E in cont P in
  match E with
  | ∀ _,_ ⇒ intros; apply_to_head_of E cont
  | ?A = ?B ⇒ first [ go A | go B ]
  | ?A ⇒ go A
  end.

Ltac unfolds_base :=
  match goal with ⊢ ?G ⇒
   apply_to_head_of G ltac:(fun P ⇒ unfold P) end.

Tactic Notation "unfolds" :=
  unfolds_base.
```

`unfolds` `in` `H`는 가설 `H`의 머리 정의를 펼칩니다. 즉 `H`의 타입이 `P` `x₁` `...` `xN`이면 `unfold` `P` `in` `H`를 호출합니다.

```coq
Ltac unfolds_in_base H :=
  match type of H with ?G ⇒
   apply_to_head_of G ltac:(fun P ⇒ unfold P in H) end.

Tactic Notation "unfolds" "in" hyp(H) :=
  unfolds_in_base H.
```

`unfolds` `in` `H₁,H₂,..,HN`을 쓰면 여러 가설의 머리 상수를 한꺼번에 펼칠 수 있습니다.

```coq
Tactic Notation "unfolds" "in" hyp(H₁) hyp(H₂) :=
  unfolds in H₁; unfolds in H₂.
Tactic Notation "unfolds" "in" hyp(H₁) hyp(H₂) hyp(H₃) :=
  unfolds in H₁; unfolds in H₂ H₃.
Tactic Notation "unfolds" "in" hyp(H₁) hyp(H₂) hyp(H₃) hyp(H₄) :=
  unfolds in H₁; unfolds in H₂ H₃ H₄.
Tactic Notation "unfolds" "in" hyp(H₁) hyp(H₂) hyp(H₃) hyp(H₄) hyp(H₅) :=
  unfolds in H₁; unfolds in H₂ H₃ H₄ H₅.
```

`unfolds` `P₁,..,PN`은 `unfold` `P₁,..,PN` `in` `×`의 줄임입니다.

```coq
Tactic Notation "unfolds" constr(F₁) :=
  unfold F₁ in ×.
Tactic Notation "unfolds" constr(F₁) "," constr(F₂) :=
  unfold F₁,F₂ in ×.
Tactic Notation "unfolds" constr(F₁) "," constr(F₂)
 "," constr(F₃) :=
  unfold F₁,F₂,F₃ in ×.
Tactic Notation "unfolds" constr(F₁) "," constr(F₂)
 "," constr(F₃) "," constr(F₄) :=
  unfold F₁,F₂,F₃,F₄ in ×.
Tactic Notation "unfolds" constr(F₁) "," constr(F₂)
 "," constr(F₃) "," constr(F₄) "," constr(F₅) :=
  unfold F₁,F₂,F₃,F₄,F₅ in ×.
Tactic Notation "unfolds" constr(F₁) "," constr(F₂)
 "," constr(F₃) "," constr(F₄) "," constr(F₅) "," constr(F₆) :=
  unfold F₁,F₂,F₃,F₄,F₅,F₆ in ×.
Tactic Notation "unfolds" constr(F₁) "," constr(F₂)
 "," constr(F₃) "," constr(F₄) "," constr(F₅)
 "," constr(F₆) "," constr(F₇) :=
  unfold F₁,F₂,F₃,F₄,F₅,F₆,F₇ in ×.
Tactic Notation "unfolds" constr(F₁) "," constr(F₂)
 "," constr(F₃) "," constr(F₄) "," constr(F₅)
 "," constr(F₆) "," constr(F₇) "," constr(F₈) :=
  unfold F₁,F₂,F₃,F₄,F₅,F₆,F₇,F₈ in ×.
```

`folds` `P₁,..,PN`은 `fold` `P₁` `in` `*;` `..;` `fold` `PN` `in` `×`의 줄임입니다.

```coq
Tactic Notation "folds" constr(H) :=
  fold H in ×.
Tactic Notation "folds" constr(H₁) "," constr(H₂) :=
  folds H₁; folds H₂.
Tactic Notation "folds" constr(H₁) "," constr(H₂) "," constr(H₃) :=
  folds H₁; folds H₂; folds H₃.
Tactic Notation "folds" constr(H₁) "," constr(H₂) "," constr(H₃)
 "," constr(H₄) :=
  folds H₁; folds H₂; folds H₃; folds H₄.
Tactic Notation "folds" constr(H₁) "," constr(H₂) "," constr(H₃)
 "," constr(H₄) "," constr(H₅) :=
  folds H₁; folds H₂; folds H₃; folds H₄; folds H₅.
```

## 단순화
%%%
tag := "LibTactics-lab610"
number := false
%%%

`simpls`는 `simpl` `in` `×`의 줄임입니다.

```coq
Tactic Notation "simpls" :=
  simpl in ×.
```

`simpls` `P₁,..,PN`은 `simpl` `P₁` `in` `*;` `..;` `simpl` `PN` `in` `×`의 줄임입니다.

```coq
Tactic Notation "simpls" constr(F₁) :=
  simpl F₁ in ×.
Tactic Notation "simpls" constr(F₁) "," constr(F₂) :=
  simpls F₁; simpls F₂.
Tactic Notation "simpls" constr(F₁) "," constr(F₂)
 "," constr(F₃) :=
  simpls F₁; simpls F₂; simpls F₃.
Tactic Notation "simpls" constr(F₁) "," constr(F₂)
 "," constr(F₃) "," constr(F₄) :=
  simpls F₁; simpls F₂; simpls F₃; simpls F₄.
```

`unsimpl` `E`는 `X`의 모든 출현을 `E`로 바꿉니다. 여기서 `X`는 `E`에 `simpl` 택틱을 적용했을 때 나올 결과입니다. `simpl`가 너무 많이 단순화해 버린 것을 되돌릴 때 유용합니다.

```coq
Tactic Notation "unsimpl" constr(E) :=
  let F := (eval simpl in E) in change F with E.
```

`unsimpl` `E` `in` `H`는 `unsimpl` `E`와 비슷하지만 특정 가설 `H` 안에서 작용합니다.

```coq
Tactic Notation "unsimpl" constr(E) "in" hyp(H) :=
  let F := (eval simpl in E) in change F with E in H.
```

`unsimpl` `E` `in` `×`는 가능한 모든 곳에 `unsimpl` `E`를 적용합니다. `unsimpls` `E`도 같은 뜻입니다.

```coq
Tactic Notation "unsimpl" constr(E) "in" "*" :=
  let F := (eval simpl in E) in change F with E in ×.
Tactic Notation "unsimpls" constr(E) :=
  unsimpl E in ×.
```

`nosimpl` `t`는 Rocq 항 `t`를 몇몇 형태의 단순화로부터 보호합니다. 이 기법에 대한 자세한 내용은 Gonthier 의 작업을 참고하세요.

```coq (links := 50)
Notation "'nosimpl' t" := (match tt with tt ⇒ t end)
  (at level 10).
```

## 축약
%%%
tag := "LibTactics-lab611"
number := false
%%%

```coq
Tactic Notation "hnfs" := hnf in ×.
```

## 치환
%%%
tag := "LibTactics-lab612"
number := false
%%%

`substs`는 `subst`와 같은 일을 하지만, 문맥에 순환하는 등식이 있어도 실패하지 않는다는 점이 다릅니다.

```coq (links := 51)
Tactic Notation "substs" :=
  repeat (match goal with H: ?x = ?y ⊢ _ ⇒
            first [ subst x | subst y ] end).
```

`substs` `below`의 구현입니다. 이 택틱으로 증명 문맥에서 주어진 위치 너머에 있는 모든 가설에 대해 `subst`를 호출할 수 있습니다.

```coq (links := 52)
Ltac substs_below limit :=
  match goal with H: ?T ⊢ _ ⇒
  match T with
  | limit ⇒ idtac
  | ?x = ?y ⇒
    first [ subst x; substs_below limit
          | subst y; substs_below limit
          | generalizes H; substs_below limit; intro ]
  end end.
```

`substs` `below` `body` `E`는 문맥에서 본문이 `E`인 첫 번째 가설 아래에 나타나는 모든 등식에 `subst`를 적용합니다. 문맥에 그런 가설이 없으면 `subst`와 같습니다. 예를 들어 `H`가 가설이면 `substs` `below` `H`는 가설 `H` 아래에 있는 등식들을 치환합니다.

```coq
Tactic Notation "substs" "below" "body" constr(M) :=
  substs_below M.
```

`substs` `below` `H`는 문맥에서 이름이 `H`인 가설 아래에 나타나는 모든 등식에 `subst`를 적용합니다. 현재 구현은 본문이 같은 서로 다른 가설을 혼동하므로 엄밀히 말하면 올바르지 않다는 점에 유의하세요.

```coq
Tactic Notation "substs" "below" hyp(H) :=
  match type of H with ?M ⇒ substs below body M end.
```

`subst_hyp` `H`는 문맥의 첫 번째 가설에 담긴 등식을 치환합니다.

```coq
Ltac intro_subst_hyp := fail. (* 정의는 뒤에 나옵니다 *)
```

`subst_hyp` `H`는 `H`에 담긴 등식을 치환합니다.

```coq (links := 53)
Ltac subst_hyp_base H :=
  match type of H with
  | (_,_,_,_,_) = (_,_,_,_,_) ⇒ injection H; clear H; do 4 intro_subst_hyp
  | (_,_,_,_) = (_,_,_,_) ⇒ injection H; clear H; do 4 intro_subst_hyp
  | (_,_,_) = (_,_,_) ⇒ injection H; clear H; do 3 intro_subst_hyp
  | (_,_) = (_,_) ⇒ injection H; clear H; do 2 intro_subst_hyp
  | ?x = ?x ⇒ clear H
  | ?x = ?y ⇒ first [ subst x | subst y ]
  end.

Tactic Notation "subst_hyp" hyp(H) := subst_hyp_base H.

Ltac intro_subst_hyp ::=
  let H := fresh "TEMP" in intros H; subst_hyp H.
```

`intro_subst`는 `intro` `H;` `subst_hyp` `H`의 줄임입니다. 즉 현재 목표의 머리에 있는 등식을 도입하고 치환합니다.

```coq
Tactic Notation "intro_subst" :=
  let H := fresh "TEMP" in intros H; subst_hyp H.
```

`subst_local`은 문맥의 모든 지역 정의를 치환합니다

```coq
Ltac subst_local :=
  repeat match goal with H:=_ ⊢ _ ⇒ subst H end.
```

`subst_eq` `E`는 등식 `x` `=` `t`를 받아 목표의 모든 곳에서 `x`를 `t`로 바꿉니다

```coq
Ltac subst_eq_base E :=
  let H := fresh "TEMP" in lets H: E; subst_hyp H.

Tactic Notation "subst_eq" constr(E) :=
  subst_eq_base E.
```

## 증명 무관성을 다루는 택틱
%%%
tag := "LibTactics-lab613"
number := false
%%%

```coq (links := 54)
From Stdlib Require Import ProofIrrelevance.
```

`pi_rewrite` `E`는 `Prop` 타입의 `E`를 새 단일화 변수로 바꿉니다. 그래서 `rewrite` `(proof_irrelevance` `E` `E')`를 명시적으로 쓰지 않고도 증명 무관성을 활용할 수 있는 실용적인 방법이 됩니다. `E'`가 큰 식일 때 특히 유용합니다.

```coq (links := 55)
Ltac pi_rewrite_base E rewrite_tac :=
  let E' := fresh "TEMP" in let T := type of E in evar (E':T);
  rewrite_tac (@proof_irrelevance _ E E'); subst E'.

Tactic Notation "pi_rewrite" constr(E) :=
  pi_rewrite_base E ltac:(fun X ⇒ rewrite X).
Tactic Notation "pi_rewrite" constr(E) "in" hyp(H) :=
  pi_rewrite_base E ltac:(fun X ⇒ rewrite X in H).
```

## 등식 증명하기
%%%
tag := "LibTactics-lab614"
number := false
%%%

`fequal` 택틱은 Rocq 의 `f_equal` 택틱을 강화한 것입니다. `f_equal`은 튜플 사이의 등식도, `exist` `_` `_`나 `existT` `_` `_` 꼴의 의존 쌍 사이의 등식도 단순화하지 않습니다. 의존 쌍을 지원하려면 `LibEqual` 파일을 임포트해야 합니다.

`reflexivity`로 풀 수 있는 하위 목표는 자동으로 해결됩니다. 더 많은 하위 목표를 해결해 주는 변형인 `fequals`도 참고하세요.

참고: 다른 인자 개수에 대해 Rocq 의 `f_equal` 택틱에 의존한다면, `fequal`을 구현하는 데 실제로 쓸모 있는 것은 `args_eq_2`뿐입니다. 이 보조정리들은 `f_equal`과 독립적으로 `fequal`을 구현할 때 활용할 보조정리의 패턴을 보여 주려고 제공하는 것입니다.

```coq (links := 56)
Section FuncEq.
Variables (A₁ A₂ A₃ A₄ A₅ A₆ A₇ B : Type).

Lemma args_eq_1 : ∀ (f:A₁→B) x₁ y₁,
  x₁ = y₁ →
  f x₁ = f y₁.
Proof using. intros. subst. auto. Qed.

Lemma args_eq_2 : ∀ (f:A₁→A₂→B) x₁ y₁ x₂ y₂,
  x₁ = y₁ → x₂ = y₂ →
  f x₁ x₂ = f y₁ y₂.
Proof using. intros. subst. auto. Qed.

Lemma args_eq_3 : ∀ (f:A₁→A₂→A₃→B) x₁ y₁ x₂ y₂ x₃ y₃,
  x₁ = y₁ → x₂ = y₂ → x₃ = y₃ →
  f x₁ x₂ x₃ = f y₁ y₂ y₃.
Proof using. intros. subst. auto. Qed.

Lemma args_eq_4 : ∀ (f:A₁→A₂→A₃→A₄→B) x₁ y₁ x₂ y₂ x₃ y₃ x₄ y₄,
  x₁ = y₁ → x₂ = y₂ → x₃ = y₃ → x₄ = y₄ →
  f x₁ x₂ x₃ x₄ = f y₁ y₂ y₃ y₄.
Proof using. intros. subst. auto. Qed.

Lemma args_eq_5 : ∀ (f:A₁→A₂→A₃→A₄→A₅→B) x₁ y₁ x₂ y₂ x₃ y₃ x₄ y₄ x₅ y₅,
  x₁ = y₁ → x₂ = y₂ → x₃ = y₃ → x₄ = y₄ → x₅ = y₅ →
  f x₁ x₂ x₃ x₄ x₅ = f y₁ y₂ y₃ y₄ y₅.
Proof using. intros. subst. auto. Qed.

Lemma args_eq_6 : ∀ (f:A₁→A₂→A₃→A₄→A₅→A₆→B) x₁ y₁ x₂ y₂ x₃ y₃ x₄ y₄ x₅ y₅ x₆ y₆,
  x₁ = y₁ → x₂ = y₂ → x₃ = y₃ → x₄ = y₄ → x₅ = y₅ → x₆ = y₆ →
  f x₁ x₂ x₃ x₄ x₅ x₆ = f y₁ y₂ y₃ y₄ y₅ y₆.
Proof using. intros. subst. auto. Qed.

Lemma args_eq_7 : ∀ (f:A₁→A₂→A₃→A₄→A₅→A₆→A₇→B) x₁ y₁ x₂ y₂ x₃ y₃ x₄ y₄ x₅ y₅ x₆ y₆ x₇ y₇,
  x₁ = y₁ → x₂ = y₂ → x₃ = y₃ → x₄ = y₄ → x₅ = y₅ → x₆ = y₆ → x₇ = y₇ →
  f x₁ x₂ x₃ x₄ x₅ x₆ x₇ = f y₁ y₂ y₃ y₄ y₅ y₆ y₇.
Proof using. intros. subst. auto. Qed.

End FuncEq.

Ltac fequal_post :=
  try solve [ reflexivity ].
```

`LibEqual`에 구현된 `fequal_support_for_exist`는 증명 무관성을 활용해 `exist` `_` `_` `=` `exist` `_` `_` 와 `existT` `_` `_` `=` `existT` `_` `_` 꼴의 목표를 단순화하기 위한 것입니다.

```coq
Ltac fequal_support_for_exist tt :=
  fail.
```

n항 튜플에 대해 `fequal`은 `f_equal`과 달리 오른쪽 성분에 해당하는 (n-1)항 튜플에 대해 재귀 호출을 강제합니다.

```coq (links := 57)
Ltac fequal_base :=
  match goal with
  | ⊢ (_,_,_) = (_,_,_) ⇒  apply args_eq_2; [ fequal_base | ]
  | ⊢ _ ⇒ first
            [ fequal_support_for_exist tt
            | apply args_eq_1
            | apply args_eq_2
            | apply args_eq_3
            | apply args_eq_4
            | apply args_eq_5
            | apply args_eq_6
            | apply args_eq_7
            | f_equal (* Rocq 의 f_equal 로 대체 *) ]
  end.

Tactic Notation "fequal" :=
  fequal_base; fequal_post.
```

`fequals`는 `fequal`과 같지만, `reflexivity`와 `congruence`(그리고 증명 무관성 원리)를 써서 자명한 하위 목표를 모두 풀려고 시도한다는 점이 다릅니다. `fequals`는 `f` `x₁` `..` `xN` `=` `f` `y₁` `..` `yN` 꼴의 목표에 적용되며, `xi` `=` `yi` 꼴의 하위 목표 몇 개를 만들어 냅니다).

```coq (links := 58)
Ltac fequals_post :=
  try solve [ reflexivity | congruence | apply proof_irrelevance ].

Tactic Notation "fequals" :=
  fequal; fequals_post.
```

`fequals_rec`는 `fequals`를 재귀적으로 호출합니다. `repeat` `(progress` `fequals)`와 같습니다.

```coq
Tactic Notation "fequals_rec" :=
  repeat (progress fequals).
```

# Inversion
%%%
tag := "LibTactics-lab615"
file := "Inversion"
number := false
%%%

## 기본 inversion
%%%
tag := "LibTactics-lab616"
number := false
%%%

`invert` `keep` `H`는 `inversion` `H`와 같지만 얻은 사실을 모두 목표에 넣는다는 점이 다릅니다. 키워드 `keep`은 가설 `H`를 지우지 말라는 뜻입니다.

```coq (links := 59)
Tactic Notation "invert" "keep" hyp(H) :=
  pose ltac_mark; inversion H; gen_until_mark.
```

`invert` `keep` `H` `as` `X₁` `..` `XN`은 `inversion` `H` `as` `...`와 같지만, `introv`가 가설에만 이름을 붙이는 데 쓰이는 것과 비슷하게, 변수가 아닌 가설에만 명시적으로 이름을 붙이면 된다는 점이 다릅니다.

```coq
Tactic Notation "invert" "keep" hyp(H) "as" simple_intropattern(I₁) :=
  invert keep H; introv I₁.
Tactic Notation "invert" "keep" hyp(H) "as" simple_intropattern(I₁)
 simple_intropattern(I₂) :=
  invert keep H; introv I₁ I₂.
Tactic Notation "invert" "keep" hyp(H) "as" simple_intropattern(I₁)
 simple_intropattern(I₂) simple_intropattern(I₃) :=
  invert keep H; introv I₁ I₂ I₃.
```

`invert` `H`는 `inversion` `H`와 같지만 얻은 사실을 모두 목표에 넣고 가설 `H`를 지운다는 점이 다릅니다. 다시 말해 `invert` `keep` `H;` `clear` `H`와 같습니다.

```coq
Tactic Notation "invert" hyp(H) :=
  invert keep H; clear H.
```

`invert` `H` `as` `X₁` `..` `XN`은 `invert` `keep` `H` `as` `X₁` `..` `XN`과 같지만 가설 `H`도 지웁니다.

```coq
Tactic Notation "invert_tactic" hyp(H) tactic(tac) :=
  let H' := fresh "TEMP" in rename H into H'; tac H'; clear H'.
Tactic Notation "invert" hyp(H) "as" simple_intropattern(I₁) :=
  invert_tactic H (fun H ⇒ invert keep H as I₁).
Tactic Notation "invert" hyp(H) "as" simple_intropattern(I₁)
 simple_intropattern(I₂) :=
  invert_tactic H (fun H ⇒ invert keep H as I₁ I₂).
Tactic Notation "invert" hyp(H) "as" simple_intropattern(I₁)
 simple_intropattern(I₂) simple_intropattern(I₃) :=
  invert_tactic H (fun H ⇒ invert keep H as I₁ I₂ I₃).
```

## 치환을 겸한 inversion
%%%
tag := "LibTactics-lab617"
number := false
%%%

우리의 inversion 택틱은 증명 무관성을 이용해 `inversion`이 만들어 내는 의존 등식을 없앨 수 있습니다.

```coq (links := 60)
(* --Eqdep 는 임포트하지 않습니다. 성가신 힌트를 자동으로 임포트하기 때문입니다
    From TLC Require Import Eqdep. *)

Axiom inj_pair2 :  (* 사실 LibAxiom.v 의 공리들로부터 유도 가능합니다 *)
  ∀ (U : Type) (P : U → Type) (p : U) (x y : P p),
  existT P p x = existT P p y → x = y.
(* Proof using. apply Eqdep.EqdepTheory.inj_pair2. Qed. *)

Ltac inverts_tactic H i₁ i₂ i₃ i₄ i₅ i₆ :=
  let rec go i₁ i₂ i₃ i₄ i₅ i₆ :=
    match goal with
    | ⊢ (ltac_Mark → _) ⇒ intros _
    | ⊢ (?x = ?y → _) ⇒ let H := fresh "TEMP" in intro H;
                           first [ subst x | subst y ];
                           go i₁ i₂ i₃ i₄ i₅ i₆
    | ⊢ (existT ?P ?p ?x = existT ?P ?p ?y → _) ⇒
         let H := fresh "TEMP" in intro H;
         generalize (@inj_pair2 _ P p x y H);
         clear H; go i₁ i₂ i₃ i₄ i₅ i₆
    | ⊢ (?P → ?Q) ⇒ i₁; go i₂ i₃ i₄ i₅ i₆ ltac:(intro)
    | ⊢ (∀ _, _) ⇒ intro; go i₁ i₂ i₃ i₄ i₅ i₆
    end in
  generalize ltac_mark; invert keep H; go i₁ i₂ i₃ i₄ i₅ i₆;
  unfold eq' in ×.
```

`inverts` `keep` `H`는 `invert` `keep` `H`와 같지만 inversion 으로 생긴 모든 등식에 `subst`를 적용한다는 점이 다릅니다.

```coq
Tactic Notation "inverts" "keep" hyp(H) :=
  inverts_tactic H ltac:(intro) ltac:(intro) ltac:(intro)
                   ltac:(intro) ltac:(intro) ltac:(intro).
```

`inverts` `keep` `H` `as` `X₁` `..` `XN`은 `invert` `keep` `H` `as` `X₁` `..` `XN`과 같지만 inversion 으로 생긴 모든 등식에 `subst`를 적용한다는 점이 다릅니다

```coq
Tactic Notation "inverts" "keep" hyp(H) "as" simple_intropattern(I₁) :=
  inverts_tactic H ltac:(intros I₁)
   ltac:(intro) ltac:(intro) ltac:(intro) ltac:(intro) ltac:(intro).
Tactic Notation "inverts" "keep" hyp(H) "as" simple_intropattern(I₁)
 simple_intropattern(I₂) :=
  inverts_tactic H ltac:(intros I₁) ltac:(intros I₂)
   ltac:(intro) ltac:(intro) ltac:(intro) ltac:(intro).
Tactic Notation "inverts" "keep" hyp(H) "as" simple_intropattern(I₁)
 simple_intropattern(I₂) simple_intropattern(I₃) :=
  inverts_tactic H ltac:(intros I₁) ltac:(intros I₂) ltac:(intros I₃)
   ltac:(intro) ltac:(intro) ltac:(intro).
Tactic Notation "inverts" "keep" hyp(H) "as" simple_intropattern(I₁)
 simple_intropattern(I₂) simple_intropattern(I₃) simple_intropattern(I₄) :=
  inverts_tactic H ltac:(intros I₁) ltac:(intros I₂) ltac:(intros I₃)
   ltac:(intros I₄) ltac:(intro) ltac:(intro).
Tactic Notation "inverts" "keep" hyp(H) "as" simple_intropattern(I₁)
 simple_intropattern(I₂) simple_intropattern(I₃) simple_intropattern(I₄)
 simple_intropattern(I₅) :=
  inverts_tactic H ltac:(intros I₁) ltac:(intros I₂) ltac:(intros I₃)
   ltac:(intros I₄) ltac:(intros I₅) ltac:(intro).
Tactic Notation "inverts" "keep" hyp(H) "as" simple_intropattern(I₁)
 simple_intropattern(I₂) simple_intropattern(I₃) simple_intropattern(I₄)
 simple_intropattern(I₅) simple_intropattern(I₆) :=
  inverts_tactic H ltac:(intros I₁) ltac:(intros I₂) ltac:(intros I₃)
   ltac:(intros I₄) ltac:(intros I₅) ltac:(intros I₆).
```

`inverts` `H`는 `inverts` `keep` `H`와 같지만 가설 `H`를 지운다는 점이 다릅니다.

```coq
Tactic Notation "inverts" hyp(H) :=
  inverts keep H; try clear H.
```

`inverts` `H` `as` `X₁` `..` `XN`은 `inverts` `keep` `H` `as` `X₁` `..` `XN`과 같지만 가설 `H`도 지웁니다.

```coq
Tactic Notation "inverts_tactic" hyp(H) tactic(tac) :=
  let H' := fresh "TEMP" in rename H into H'; tac H'; clear H'.
Tactic Notation "inverts" hyp(H) "as" simple_intropattern(I₁) :=
  invert_tactic H (fun H ⇒ inverts keep H as I₁).
Tactic Notation "inverts" hyp(H) "as" simple_intropattern(I₁)
 simple_intropattern(I₂) :=
  invert_tactic H (fun H ⇒ inverts keep H as I₁ I₂).
Tactic Notation "inverts" hyp(H) "as" simple_intropattern(I₁)
 simple_intropattern(I₂) simple_intropattern(I₃) :=
  invert_tactic H (fun H ⇒ inverts keep H as I₁ I₂ I₃).
Tactic Notation "inverts" hyp(H) "as" simple_intropattern(I₁)
 simple_intropattern(I₂) simple_intropattern(I₃) simple_intropattern(I₄) :=
  invert_tactic H (fun H ⇒ inverts keep H as I₁ I₂ I₃ I₄).
Tactic Notation "inverts" hyp(H) "as" simple_intropattern(I₁)
 simple_intropattern(I₂) simple_intropattern(I₃) simple_intropattern(I₄)
 simple_intropattern(I₅) :=
  invert_tactic H (fun H ⇒ inverts keep H as I₁ I₂ I₃ I₄ I₅).
Tactic Notation "inverts" hyp(H) "as" simple_intropattern(I₁)
 simple_intropattern(I₂) simple_intropattern(I₃) simple_intropattern(I₄)
 simple_intropattern(I₅) simple_intropattern(I₆) :=
  invert_tactic H (fun H ⇒ inverts keep H as I₁ I₂ I₃ I₄ I₅ I₆).
```

`inverts` `H` `as`는 가설 `H`에 대해 inversion 을 수행하고, 생성된 등식을 치환한 다음, 새로 만들어진 나머지 가설들을 목표에 넣어 두어 사용자가 직접 이름을 붙이게 합니다. `inverts` `keep` `H` `as`도 같지만 `H`를 지우지 않는다는 점이 다릅니다. 참고: 위의 `inverts`를 이것을 써서 다시 구현할 수도 있겠습니다

```coq (links := 61)
Ltac inverts_as_tactic H :=
  let rec go tt :=
    match goal with
    | ⊢ (ltac_Mark → _) ⇒ intros _
    | ⊢ (?x = ?y → _) ⇒ let H := fresh "TEMP" in intro H;
                           first [ subst x | subst y ];
                           go tt
    | ⊢ (existT ?P ?p ?x = existT ?P ?p ?y → _) ⇒
         let H := fresh "TEMP" in intro H;
         generalize (@inj_pair2 _ P p x y H);
         clear H; go tt
    | ⊢ (∀ _, _) ⇒
       intro; let H := get_last_hyp tt in mark_to_generalize H; go tt
    end in
  pose ltac_mark; inversion H;
  generalize ltac_mark; gen_until_mark;
  go tt; gen_to_generalize; unfolds ltac_to_generalize;
  unfold eq' in ×.

Tactic Notation "inverts" "keep" hyp(H) "as" :=
  inverts_as_tactic H.

Tactic Notation "inverts" hyp(H) "as" :=
  inverts_as_tactic H; clear H.

Tactic Notation "inverts" hyp(H) "as" simple_intropattern(I₁)
 simple_intropattern(I₂) simple_intropattern(I₃) simple_intropattern(I₄)
 simple_intropattern(I₅) simple_intropattern(I₆) simple_intropattern(I₇) :=
  inverts H as; introv I₁ I₂ I₃ I₄ I₅ I₆ I₇.
Tactic Notation "inverts" hyp(H) "as" simple_intropattern(I₁)
 simple_intropattern(I₂) simple_intropattern(I₃) simple_intropattern(I₄)
 simple_intropattern(I₅) simple_intropattern(I₆) simple_intropattern(I₇)
 simple_intropattern(I₈) :=
  inverts H as; introv I₁ I₂ I₃ I₄ I₅ I₆ I₇ I₈.
```

`lets_inverts` `E` `as` `I₁` `..` `IN`은 직관적으로 `inverts` `E`와 같습니다. 다른 점은 가설의 이름뿐 아니라 어떤 식에든 적용된다는 것입니다.

```coq
Ltac lets_inverts_base E cont :=
  let H := fresh "TEMP" in lets H: E; try cont H.

Tactic Notation "lets_inverts" constr(E) :=
  lets_inverts_base E ltac:(fun H ⇒ inverts H).
Tactic Notation "lets_inverts" constr(E) "as" simple_intropattern(I₁) :=
  lets_inverts_base E ltac:(fun H ⇒ inverts H as I₁).
Tactic Notation "lets_inverts" constr(E) "as" simple_intropattern(I₁)
 simple_intropattern(I₂) :=
  lets_inverts_base E ltac:(fun H ⇒ inverts H as I₁ I₂).
Tactic Notation "lets_inverts" constr(E) "as" simple_intropattern(I₁)
 simple_intropattern(I₂) simple_intropattern(I₃) :=
  lets_inverts_base E ltac:(fun H ⇒ inverts H as I₁ I₂ I₃).
Tactic Notation "lets_inverts" constr(E) "as" simple_intropattern(I₁)
 simple_intropattern(I₂) simple_intropattern(I₃) simple_intropattern(I₄) :=
  lets_inverts_base E ltac:(fun H ⇒ inverts H as I₁ I₂ I₃ I₄).
```

## 치환을 겸한 injection
%%%
tag := "LibTactics-lab618"
number := false
%%%

`injects`의 내부 구현

```coq (links := 62)
Ltac injects_tactic H :=
  let rec go _ :=
    match goal with
    | ⊢ (ltac_Mark → _) ⇒ intros _
    | ⊢ (?x = ?y → _) ⇒ let H := fresh "TEMP" in intro H;
                           first [ subst x | subst y | idtac ];
                           go tt
    end in
  generalize ltac_mark; injection H; go tt.
```

`injects` `keep` `H`는 `C` `a₁` `..` `aN` `=` `C` `b₁` `..` `bN` 꼴의 가설 `H`를 받아, 생성된 모든 등식 `ai` `=` `bi`를 치환합니다.

```coq
Tactic Notation "injects" "keep" hyp(H) :=
  injects_tactic H.
```

`injects` `H`는 `injects` `keep` `H`와 비슷하지만 가설 `H`를 지웁니다.

```coq
Tactic Notation "injects" hyp(H) :=
  injects_tactic H; clear H.
```

`inject` `H` `as` `X₁` `..` `XN`은 `injection`에 이어 `intros` `X₁` `..` `XN`을 실행하는 것과 같습니다

```coq
Tactic Notation "inject" hyp(H) :=
  injection H.
Tactic Notation "inject" hyp(H) "as" ident(X₁) :=
  injection H; intros X₁.
Tactic Notation "inject" hyp(H) "as" ident(X₁) ident(X₂) :=
  injection H; intros X₁ X₂.
Tactic Notation "inject" hyp(H) "as" ident(X₁) ident(X₂) ident(X₃) :=
  injection H; intros X₁ X₂ X₃.
Tactic Notation "inject" hyp(H) "as" ident(X₁) ident(X₂) ident(X₃)
 ident(X₄) :=
  injection H; intros X₁ X₂ X₃ X₄.
Tactic Notation "inject" hyp(H) "as" ident(X₁) ident(X₂) ident(X₃)
 ident(X₄) ident(X₅) :=
  injection H; intros X₁ X₂ X₃ X₄ X₅.
```

## 치환을 겸한 inversion 과 injection — 대략적인 구현
%%%
tag := "LibTactics-lab619"
number := false
%%%

이 절에서 제공하는 `inversions`와 `injections` 택틱은 `inverts`, `injects`와 비슷하지만, 새로 생성된 등식만이 아니라 문맥의 모든 등식에 대해 치환을 수행한다는 점이 다릅니다. 그 대신 구현이 더 단순합니다.

더 이상 권장하지 않음: 이 택틱들은 더 이상 쓰지 말아야 합니다.

`inversions` `keep` `H`는 `inversions` `H`와 같지만 가설 `H`를 지우지 않습니다.

```coq
Tactic Notation "inversions" "keep" hyp(H) :=
  inversion H; subst.
```

`inversions` `H`는 `inversion` `H`에 이어 `subst`와 `clear` `H`를 실행하는 것의 줄임입니다. 증명 문맥에 이미 등식이 들어 있으면 제대로 동작하지 않는, `inverts` `keep` `H`의 대략적인 구현입니다. 더 나은 구현이 너무 느린 것으로 드러날 경우에 대비해 제공합니다.

```coq
Tactic Notation "inversions" hyp(H) :=
  inversion H; subst; try clear H.
```

`injections` `keep` `H`는 `injection` `H`에 이어 `intros`와 `subst`를 실행하는 것과 같습니다. 증명 문맥에 이미 등식이 들어 있거나 목표가 forall 이나 함의로 시작하면 제대로 동작하지 않는, `injects` `keep` `H`의 대략적인 구현입니다.

```coq
Tactic Notation "injections" "keep" hyp(H) :=
  injection H; intros; subst.
```

`injections` `H`는 `injection` `H`에 이어 `clear` `H`와 `intros`와 `subst`를 실행하는 것과 같습니다. 증명 문맥에 이미 등식이 들어 있거나 목표가 forall 이나 함의로 시작하면 제대로 동작하지 않는, `injects` `keep` `H`의 대략적인 구현입니다.

```coq
Tactic Notation "injections" "keep" hyp(H) :=
  injection H; clear H; intros; subst.
```

## 경우 분석
%%%
tag := "LibTactics-lab620"
number := false
%%%

`cases`는 `case_eq` `E`와 비슷하지만, 등식을 목표가 아니라 문맥에 만들고, 등식의 방향도 반대로 만든다는 점이 다릅니다. `cases` `E` `as` `H` 문법으로 그 가설의 이름 `H`를 지정할 수 있습니다.

```coq
Tactic Notation "cases" constr(E) "as" ident(H) :=
  let X := fresh "TEMP" in
  set (X := E) in *; def_to_eq_sym X H E;
  destruct X.

Tactic Notation "cases" constr(E) :=
  let H := fresh "Eq" in cases E as H.
```

`case_if_post` `H`는 가설 `H`와 목표를 정리하는 택틱으로 나중에 정의됩니다. 기본적으로는 뻔한 모순을 찾습니다. 현재 이 택틱은 LibReflect 에서 불리언 명제를 정리하도록 확장되어 있습니다.

```coq
Ltac case_if_post H :=
  tryfalse.
```

`case_if`는 목표에서 `if` `?B` `then` `?E₁` `else` `?E₂` 꼴의 패턴을 찾아 `destruct` `B`를 호출해 `B`에 대한 경우 분석을 수행합니다. 모순을 담은 하위 목표는 버립니다. `case_if`는 먼저 목표에서 찾고, 없으면 `if` 문을 포함한 첫 번째 가설에서 찾습니다. 어느 가설을 대상으로 할지 지정하려면 `case_if` `in` `H`를 쓸 수 있습니다. `case_if` `as` `Eq`와 `case_if` `in` `H` `as` `Eq` 문법으로 경우 분석에서 나온 가설에 이름을 붙일 수 있습니다.

```coq (links := 63)
Ltac case_if_on_tactic_core E Eq :=
  match type of E with
  | {_}+{_} ⇒ destruct E as [Eq | Eq]
  | _ ⇒ let X := fresh "TEMP" in
         sets_eq <- X Eq: E;
         destruct X
  end.

Ltac case_if_on_tactic E Eq :=
  case_if_on_tactic_core E Eq; case_if_post Eq.

Tactic Notation "case_if_on" constr(E) "as" simple_intropattern(Eq) :=
  case_if_on_tactic E Eq.

Tactic Notation "case_if" "as" simple_intropattern(Eq) :=
  match goal with
  | ⊢ context [if ?B then _ else _] ⇒ case_if_on B as Eq
  | K: context [if ?B then _ else _] ⊢ _ ⇒ case_if_on B as Eq
  end.

Tactic Notation "case_if" "in" hyp(H) "as" simple_intropattern(Eq) :=
  match type of H with context [if ?B then _ else _] ⇒
    case_if_on B as Eq end.

Tactic Notation "case_if" :=
  let Eq := fresh "C" in case_if as Eq.

Tactic Notation "case_if" "in" hyp(H) :=
  let Eq := fresh "C" in case_if in H as Eq.
```

`cases_if`는 `case_if`와 비슷하지만 두 가지 큰 차이가 있습니다. `x` `=` `y` 꼴의 등식을 만들면 그것을 목표에서 치환합니다

```coq (links := 64)
Ltac cases_if_on_tactic_core E Eq :=
  match type of E with
  | {_}+{_} ⇒ destruct E as [Eq|Eq]; try subst_hyp Eq
  | _ ⇒ let X := fresh "TEMP" in
         sets_eq <- X Eq: E;
         destruct X
  end.

Ltac cases_if_on_tactic E Eq :=
  cases_if_on_tactic_core E Eq; tryfalse; case_if_post Eq.

Tactic Notation "cases_if_on" constr(E) "as" simple_intropattern(Eq) :=
  cases_if_on_tactic E Eq.

Tactic Notation "cases_if" "as" simple_intropattern(Eq) :=
  match goal with
  | ⊢ context [if ?B then _ else _] ⇒ cases_if_on B as Eq
  | K: context [if ?B then _ else _] ⊢ _ ⇒ cases_if_on B as Eq
  end.

Tactic Notation "cases_if" "in" hyp(H) "as" simple_intropattern(Eq) :=
  match type of H with context [if ?B then _ else _] ⇒
    cases_if_on B as Eq end.

Tactic Notation "cases_if" :=
  let Eq := fresh "C" in cases_if as Eq.

Tactic Notation "cases_if" "in" hyp(H) :=
  let Eq := fresh "C" in cases_if in H as Eq.
```

`case_ifs`는 `repeat` `case_if`와 비슷합니다

```coq
Ltac case_ifs_core :=
  repeat case_if.

Tactic Notation "case_ifs" :=
  case_ifs_core.
```

`destruct_if`는 목표에서 `if` `?B` `then` `?E₁` `else` `?E₂` 꼴의 패턴을 찾아 `destruct` `B`를 호출해 `B`에 대한 경우 분석을 수행합니다. 먼저 목표에서 찾고, 없으면 `if` 문을 포함한 첫 번째 가설에서 찾습니다.

```coq
Ltac destruct_if_post := tryfalse.

Tactic Notation "destruct_if"
 "as" simple_intropattern(Eq₁) simple_intropattern(Eq₂) :=
  match goal with
  | ⊢ context [if ?B then _ else _] ⇒ destruct B as [Eq₁|Eq₂]
  | K: context [if ?B then _ else _] ⊢ _ ⇒ destruct B as [Eq₁|Eq₂]
  end;
  destruct_if_post.

Tactic Notation "destruct_if" "in" hyp(H)
 "as" simple_intropattern(Eq₁) simple_intropattern(Eq₂) :=
  match type of H with context [if ?B then _ else _] ⇒
    destruct B as [Eq₁|Eq₂] end;
  destruct_if_post.

Tactic Notation "destruct_if" "as" simple_intropattern(Eq) :=
  destruct_if as Eq Eq.
Tactic Notation "destruct_if" "in" hyp(H) "as" simple_intropattern(Eq) :=
  destruct_if in H as Eq Eq.

Tactic Notation "destruct_if" :=
  let Eq := fresh "C" in destruct_if as Eq Eq.
Tactic Notation "destruct_if" "in" hyp(H) :=
  let Eq := fresh "C" in destruct_if in H as Eq Eq.
```

`cases'`는 `remember`와의 호환성을 위해 제공합니다.

`cases'` `E`는 `case_eq` `E`와 비슷하지만 등식을 목표가 아니라 문맥에 만든다는 점이 다릅니다. `cases'` `E` `as` `H` 문법으로 그 가설의 이름 `H`를 지정할 수 있습니다.

```coq
Tactic Notation "cases'" constr(E) "as" ident(H) :=
  let X := fresh "TEMP" in
  set (X := E) in *; def_to_eq X H E;
  destruct X.

Tactic Notation "cases'" constr(E) :=
  let x := fresh "Eq" in cases' E as H.
```

`cases_if'`는 `cases_if`와 비슷하지만 방향을 뒤집은 등식을 만든다는 점이 다릅니다.

```coq (links := 65)
Ltac cases_if_on' E Eq :=
  match type of E with
  | {_}+{_} ⇒ destruct E as [Eq|Eq]; try subst_hyp Eq
  | _ ⇒ let X := fresh "TEMP" in
         sets_eq X Eq: E;
         destruct X
  end; case_if_post Eq.

Tactic Notation "cases_if'" "as" simple_intropattern(Eq) :=
  match goal with
  | ⊢ context [if ?B then _ else _] ⇒ cases_if_on' B Eq
  | K: context [if ?B then _ else _] ⊢ _ ⇒ cases_if_on' B Eq
  end.

Tactic Notation "cases_if'" :=
  let Eq := fresh "C" in cases_if' as Eq.
```

# 귀납법
%%%
tag := "LibTactics-lab621"
file := "Induction"
number := false
%%%

`inductions` `E`는 `dependent` `induction` `E`의 줄임입니다. `inductions` `E` `gen` `X₁` `..` `XN`은 `dependent` `induction` `E` `generalizing` `X₁` `..` `XN`의 줄임입니다.

```coq (links := 66)
From Stdlib.Program Require Import Equality.

Ltac inductions_post :=
  unfold eq' in ×.

Tactic Notation "inductions" ident(E) :=
  dependent induction E; inductions_post.
Tactic Notation "inductions" ident(E) "gen" ident(X₁) :=
  dependent induction E generalizing X₁; inductions_post.
Tactic Notation "inductions" ident(E) "gen" ident(X₁) ident(X₂) :=
  dependent induction E generalizing X₁ X₂; inductions_post.
Tactic Notation "inductions" ident(E) "gen" ident(X₁) ident(X₂)
 ident(X₃) :=
  dependent induction E generalizing X₁ X₂ X₃; inductions_post.
Tactic Notation "inductions" ident(E) "gen" ident(X₁) ident(X₂)
 ident(X₃) ident(X₄) :=
  dependent induction E generalizing X₁ X₂ X₃ X₄; inductions_post.
Tactic Notation "inductions" ident(E) "gen" ident(X₁) ident(X₂)
 ident(X₃) ident(X₄) ident(X₅) :=
  dependent induction E generalizing X₁ X₂ X₃ X₄ X₅; inductions_post.
Tactic Notation "inductions" ident(E) "gen" ident(X₁) ident(X₂)
 ident(X₃) ident(X₄) ident(X₅) ident(X₆) :=
  dependent induction E generalizing X₁ X₂ X₃ X₄ X₅ X₆; inductions_post.
Tactic Notation "inductions" ident(E) "gen" ident(X₁) ident(X₂)
 ident(X₃) ident(X₄) ident(X₅) ident(X₆) ident(X₇) :=
  dependent induction E generalizing X₁ X₂ X₃ X₄ X₅ X₆ X₇; inductions_post.
Tactic Notation "inductions" ident(E) "gen" ident(X₁) ident(X₂)
 ident(X₃) ident(X₄) ident(X₅) ident(X₆) ident(X₇) ident(X₈) :=
  dependent induction E generalizing X₁ X₂ X₃ X₄ X₅ X₆ X₇ X₈; inductions_post.
```

`induction_wf` `IH:` `E` `X`는 주어진 정초 관계(well-founded relation)에 대해 정초 귀납 원리를 적용할 때 씁니다. `PX`가 `X`에 관한 명제일 때 목표 `PX`에 적용됩니다. 먼저 `pattern` `X`를 써서 목표를 `(fun` `a` `⇒` `P` `a)` `X` 꼴로 만든 다음, `E`로 인스턴스화한 정초 귀납 원리를 적용합니다.

여기서 `E`는 다음 중 하나일 수 있습니다.

* `A→A→Prop` 타입의 `R`에 대한 `wf` `R`의 증명

* `A→A→Prop` 타입의 이항 관계

* `A` `→` `nat` 타입의 척도 // LibWf 를 쓸 때만 가능합니다.

```coq (links := 67)
(* 더 이상 권장하지 않음
Tactic Notation "induction_wf" ident(IH) ":" constr(E) ident(X) :=
  pattern X; apply (well_founded_ind E); clear X; intros X IH.
*)

Ltac induction_wf_process_wf_hyp tt := (* LibWf 에서 보강됨 *)
  idtac.

Ltac induction_wf_process_measure E := (* LibWf 에서 보강됨 *)
  fail.

Ltac induction_wf_core_then E X cont :=
  let clearX tt :=
    first [ clear X | fail 3 "the variable on which the induction is done appears in the hypotheses" ] in
  pattern X;
  first [ eapply (@well_founded_ind _ E)
        | eapply (@well_founded_ind _ (E _))
        | eapply (@well_founded_ind _ (E _ _))
        | eapply (@well_founded_ind _ (E _ _ _))
        | induction_wf_process_measure E
        | applys well_founded_ind E ];
  clearX tt;
  first [ induction_wf_process_wf_hyp tt
        | intros X; cont tt ].

Ltac induction_wf_core IH E X :=
  induction_wf_core_then E X ltac:(fun _ ⇒ intros IH).

Tactic Notation "induction_wf" ident(IH) ":" constr(E) ident(X) :=
  induction_wf_core IH E X.
```

유도의 높이에 대한 귀납법: 보조 택틱 `induct_height`는 최대 높이를 세는 카운터를 포함한 보조 판단과의 동치를 증명하는 것을 돕습니다(예제는 LibTacticsDemos 를 참고하세요)

```coq (links := 68)
From Stdlib Require Import Compare_dec.
From Stdlib Require Import Lia.

Lemma induct_height_max2 : ∀ n₁ n₂ : nat,
  ∃ n, n₁ < n ∧ n₂ < n.
Proof using.
  intros. destruct (lt_dec n₁ n₂).
  ∃ (S n₂). lia.
  ∃ (S n₁). lia.
Qed.

Ltac induct_height_step x :=
  match goal with
  | H: ∃ _, _ ⊢ _ ⇒
     let n := fresh "n" in let y := fresh "x" in
     destruct H as [n ?];
     forwards (y&?&?): induct_height_max2 n x;
     induct_height_step y
  | _ ⇒ ∃ (S x); eauto
 end.

Ltac induct_height := induct_height_step O.
```

# 공귀납법
%%%
tag := "LibTactics-lab622"
file := "Coinduction"
number := false
%%%

`cofixs` `IH` 택틱은 `cofix` `IH`와 비슷하지만, 공귀납 가설이 그냥 `IH:` `P`가 아니라 `IH:` `COIND` `P` 꼴로 꼬리표가 달린다는 점이 다릅니다. 그래서 다른 택틱이 `clear_coind`를 써서 공귀납 가설을 지우기 쉬워집니다

```coq (links := 69)
Definition COIND (P:Prop) := P.

Tactic Notation "cofixs" ident(IH) :=
  cofix IH;
  match type of IH with ?P ⇒ change P with (COIND P) in IH end.
```

`clear_coind` 택틱은 꼬리표가 달려 있다고 가정하고 모든 공귀납 가설을 지웁니다

```coq (links := 70)
Ltac clear_coind :=
  repeat match goal with H: COIND _ ⊢ _ ⇒ clear H end.
```

`abstracts` `tac` 택틱은 `abstract` `tac`과 비슷하지만, 생산성 검사(productivity check)를 통과하도록 공귀납 가설을 지운다는 점이 다릅니다. 예를 들어 `abstracts` `lia`를 쓰면 `lia`와 같은 동작을 얻으면서 보조 보조정리를 하나 생성할 수 있습니다.

```coq
Tactic Notation "abstracts" tactic(tac) :=
  clear_coind; tac.
```

# 결정 가능한 동등성
%%%
tag := "LibTactics-lab623"
file := "Decidable-Equality"
number := false
%%%

`decides_equality`는 `decide` `equality`와 같지만 현재 목표의 머리에 있는 정의를 펼칠 수 있다는 점이 다릅니다.

```coq
Ltac decides_equality_tactic :=
  first [ decide equality | progress(unfolds); decides_equality_tactic ].

Tactic Notation "decides_equality" :=
  decides_equality_tactic.
```

# 동치
%%%
tag := "LibTactics-lab624"
file := "Equivalence"
number := false
%%%

`iff` `H`는 동치 `P` `↔` `Q`를 증명할 때 쓰며, 각 경우에 얻는 가설에 `H`라는 이름을 붙입니다. 이름을 0개나 2개 지정하는 `iff`와 `iff` `H₁` `H₂` 문법도 쓸 수 있습니다. `iff` `<-` `H` 택틱은 두 하위 목표의 순서를 바꿉니다. 즉 (Q -> P)를 첫 번째 하위 목표로 만듭니다.

```coq (links := 71)
Lemma iff_intro_swap : ∀ (P Q : Prop),
  (Q → P) → (P → Q) → (P ↔ Q).
Proof using. intuition. Qed.

Tactic Notation "iff" simple_intropattern(H₁) simple_intropattern(H₂) :=
  split; [ intros H₁ | intros H₂ ].
Tactic Notation "iff" simple_intropattern(H) :=
  iff H H.
Tactic Notation "iff" :=
  let H := fresh "H" in iff H.

Tactic Notation "iff" "<-" simple_intropattern(H₁) simple_intropattern(H₂) :=
  apply iff_intro_swap; [ intros H₁ | intros H₂ ].
Tactic Notation "iff" "<-" simple_intropattern(H) :=
  iff <- H H.
Tactic Notation "iff" "<-" :=
  let H := fresh "H" in iff <- H.
```

# N항 논리곱과 논리합
%%%
tag := "LibTactics-lab625"
file := "N-ary-Conjunctions-and-Disjunctions"
number := false
%%%

목표의 N항 논리곱 나누기

`splits`의 내부 구현.

```coq (links := 72)
Ltac splits_tactic N :=
  match N with
  | O ⇒ fail
  | S O ⇒ idtac
  | S ?N' ⇒ split; [| splits_tactic N']
  end.

Ltac unfold_goal_until_conjunction :=
  match goal with
  | ⊢ _ ∧ _ ⇒ idtac
  | _ ⇒ progress(unfolds); unfold_goal_until_conjunction
  end.

Ltac get_term_conjunction_arity T :=
  match T with
  | _ ∧ _ ∧ _ ∧ _ ∧ _ ∧ _ ∧ _ ∧ _ ⇒ constr:(8)
  | _ ∧ _ ∧ _ ∧ _ ∧ _ ∧ _ ∧ _ ⇒ constr:(7)
  | _ ∧ _ ∧ _ ∧ _ ∧ _ ∧ _ ⇒ constr:(6)
  | _ ∧ _ ∧ _ ∧ _ ∧ _ ⇒ constr:(5)
  | _ ∧ _ ∧ _ ∧ _ ⇒ constr:(4)
  | _ ∧ _ ∧ _ ⇒ constr:(3)
  | _ ∧ _ ⇒ constr:(2)
  | _ → ?T' ⇒ get_term_conjunction_arity T'
  | _ ⇒ let P := get_head T in
         let T' := eval unfold P in T in
         match T' with
         | T ⇒ fail 1
         | _ ⇒ get_term_conjunction_arity T'
         end
         (* --할 일: 주의, 무한 루프에 빠질 수 있음... *)
  end.

Ltac get_goal_conjunction_arity :=
  match goal with ⊢ ?T ⇒ get_term_conjunction_arity T end.
```

`splits`는 `(T₁` `∧` `..` `∧` `TN)` 꼴의 목표에 적용되며, 이를 `N`개의 하위 목표 `T₁` .. `TN`으로 분해합니다. 목표가 논리곱이 아니면 머리 정의를 펼칩니다.

```coq
Tactic Notation "splits" :=
  unfold_goal_until_conjunction;
  let N := get_goal_conjunction_arity in
  splits_tactic N.
```

`splits` `N`은 `splits`와 비슷하지만, `N`항 논리곱을 얻는 데 필요한 만큼 정의를 펼친다는 점이 다릅니다.

```coq
Tactic Notation "splits" constr(N) :=
  let N := number_to_nat N in
  splits_tactic N.
```

N항 논리곱 분해

`destructs`의 내부 구현.

```coq
Ltac destructs_conjunction_tactic N T :=
  match N with
  | 2 ⇒ destruct T as [? ?]
  | 3 ⇒ destruct T as [? [? ?]]
  | 4 ⇒ destruct T as [? [? [? ?]]]
  | 5 ⇒ destruct T as [? [? [? [? ?]]]]
  | 6 ⇒ destruct T as [? [? [? [? [? ?]]]]]
  | 7 ⇒ destruct T as [? [? [? [? [? [? ?]]]]]]
  end.
```

`destructs` `T`를 쓰면 N항 논리곱인 항 `T`를 분해할 수 있습니다. `destruct` `T` `as` `(H₁` `..` `HN)`과 같지만, 서로 다른 이름 N개를 손수 지정할 필요가 없다는 점이 다릅니다.

```coq
Tactic Notation "destructs" constr(T) :=
  let TT := type of T in
  let N := get_term_conjunction_arity TT in
  destructs_conjunction_tactic N T.
```

`destructs` `N` `T`는 `destruct` `T` `as` `(H₁` `..` `HN)`과 같지만, 서로 다른 이름 N개를 손수 지정할 필요가 없다는 점이 다릅니다. N항 논리곱에만 한정되지 않는다는 점에 유의하세요.

```coq
Tactic Notation "destructs" constr(N) constr(T) :=
  let N := number_to_nat N in
  destructs_conjunction_tactic N T.
```

N항 논리합인 목표 증명하기

`branch`의 내부 구현.

```coq (links := 73)
Ltac branch_tactic K N :=
  match constr:((K,N)) with
  | (_,0) ⇒ fail 1
  | (0,_) ⇒ fail 1
  | (1,1) ⇒ idtac
  | (1,_) ⇒ left
  | (S ?K', S ?N') ⇒ right; branch_tactic K' N'
  end.

Ltac unfold_goal_until_disjunction :=
  match goal with
  | ⊢ _ ∨ _ ⇒ idtac
  | _ ⇒ progress(unfolds); unfold_goal_until_disjunction
  end.

Ltac get_term_disjunction_arity T :=
  match T with
  | _ ∨ _ ∨ _ ∨ _ ∨ _ ∨ _ ∨ _ ∨ _ ⇒ constr:(8)
  | _ ∨ _ ∨ _ ∨ _ ∨ _ ∨ _ ∨ _ ⇒ constr:(7)
  | _ ∨ _ ∨ _ ∨ _ ∨ _ ∨ _ ⇒ constr:(6)
  | _ ∨ _ ∨ _ ∨ _ ∨ _ ⇒ constr:(5)
  | _ ∨ _ ∨ _ ∨ _ ⇒ constr:(4)
  | _ ∨ _ ∨ _ ⇒ constr:(3)
  | _ ∨ _ ⇒ constr:(2)
  | _ → ?T' ⇒ get_term_disjunction_arity T'
  | _ ⇒ let P := get_head T in
         let T' := eval unfold P in T in
         match T' with
         | T ⇒ fail 1
         | _ ⇒ get_term_disjunction_arity T'
         end
  end.

Ltac get_goal_disjunction_arity :=
  match goal with ⊢ ?T ⇒ get_term_disjunction_arity T end.
```

`branch` `N`은 `P₁` `∨` `...` `∨` `PK` `∨` `...` `∨` `PN` 꼴의 목표에 적용되며, 목표 `PK`를 남깁니다. 머리 정의(있다면)만 펼칠 수 있으므로, 더 복잡하게 펼쳐야 한다면 `branch` `K` `of` `N` 택틱을 써야 합니다.

```coq
Tactic Notation "branch" constr(K) :=
  let K := number_to_nat K in
  unfold_goal_until_disjunction;
  let N := get_goal_disjunction_arity in
  branch_tactic K N.
```

`branch` `K` `of` `N`은 `branch` `K`와 비슷하지만 논리합의 항 개수 `N`을 직접 지정한다는 점이 다르며, 그래서 이 버전의 택틱은 정의를 펼칠 수 있습니다. 다시 말해 `P₁` `∨` `...` `∨` `PK` `∨` `...` `∨` `PN` 꼴의 목표에 적용되며, 목표 `PK`를 남깁니다.

```coq
Tactic Notation "branch" constr(K) "of" constr(N) :=
  let N := number_to_nat N in
  let K := number_to_nat K in
  branch_tactic K N.
```

N항 논리합 분해

`branches`의 내부 구현.

```coq
Ltac destructs_disjunction_tactic N T :=
  match N with
  | 2 ⇒ destruct T as [? | ?]
  | 3 ⇒ destruct T as [? | [? | ?]]
  | 4 ⇒ destruct T as [? | [? | [? | ?]]]
  | 5 ⇒ destruct T as [? | [? | [? | [? | ?]]]]
  end.
```

`branches` `T`를 쓰면 N항 논리합인 항 `T`를 분해할 수 있습니다. `destruct` `T` `as` `[` `H₁` `|` `..` `|` `HN` `]` 과 같으며, 가능한 `N`가지 경우에 해당하는 `N`개의 하위 목표를 만듭니다.

```coq
Tactic Notation "branches" constr(T) :=
  let TT := type of T in
  let N := get_term_disjunction_arity TT in
  destructs_disjunction_tactic N T.
```

`branches` `N` `T`는 `branches` `T`와 같지만 항 개수를 `N`으로 강제한다는 점이 다릅니다. 이 버전은 정의를 즉석에서 펼칠 때 유용합니다.

```coq
Tactic Notation "branches" constr(N) constr(T) :=
  let N := number_to_nat N in
  destructs_disjunction_tactic N T.
```

`branches`는 논리합인 가설 `h`를 자동으로 찾아 분해합니다.

```coq (links := 74)
Tactic Notation "branches" :=
  match goal with h: _ ∨ _ ⊢ _ ⇒ branches h end.
```

N항 존재 양화

`∃` `T₁` `...` `TN`은 `∃` `T₁;` `...;` `∃` `TN`의 줄임입니다. `exist` `X₁` `..` `XN,` `P` 꼴의 목표를 증명하기 위한 것입니다. 주어진 인자가 `__`(밑줄 두 개)이면 존재 변수가 도입됩니다. `∃` `T₁` `..` `TN` `___`은 `__`를 가능한 한 많이 붙인 `∃` `T₁` `..` `TN` `__` `__` `__`와 같습니다.

```coq (links := 75)
Tactic Notation "exists_original" constr(T₁) :=
  ∃ T₁.
Tactic Notation "exists" constr(T₁) :=
  match T₁ with
  | ltac_wild ⇒ esplit
  | ltac_wilds ⇒ repeat esplit
  | _ ⇒ ∃ T₁
  end.
Tactic Notation "exists" constr(T₁) constr(T₂) :=
  ∃ T₁; ∃ T₂.
Tactic Notation "exists" constr(T₁) constr(T₂) constr(T₃) :=
  ∃ T₁; ∃ T₂; ∃ T₃.
Tactic Notation "exists" constr(T₁) constr(T₂) constr(T₃) constr(T₄) :=
  ∃ T₁; ∃ T₂; ∃ T₃; ∃ T₄.
Tactic Notation "exists" constr(T₁) constr(T₂) constr(T₃) constr(T₄)
 constr(T₅) :=
  ∃ T₁; ∃ T₂; ∃ T₃; ∃ T₄; ∃ T₅.
Tactic Notation "exists" constr(T₁) constr(T₂) constr(T₃) constr(T₄)
 constr(T₅) constr(T₆) :=
  ∃ T₁; ∃ T₂; ∃ T₃; ∃ T₄; ∃ T₅; ∃ T₆.
```

Rocq 문법과의 호환성을 위해 `∃` `T₁,` `..,` `TN`도 제공합니다.

```coq
Tactic Notation "exists" constr(T₁) "," constr(T₂) :=
  ∃ T₁ T₂.
Tactic Notation "exists" constr(T₁) "," constr(T₂) "," constr(T₃) :=
  ∃ T₁ T₂ T₃.
Tactic Notation "exists" constr(T₁) "," constr(T₂) "," constr(T₃) "," constr(T₄) :=
  ∃ T₁ T₂ T₃ T₄.
Tactic Notation "exists" constr(T₁) "," constr(T₂) "," constr(T₃) "," constr(T₄) ","
 constr(T₅) :=
  ∃ T₁ T₂ T₃ T₄ T₅.
Tactic Notation "exists" constr(T₁) "," constr(T₂) "," constr(T₃) "," constr(T₄) ","
 constr(T₅) "," constr(T₆) :=
  ∃ T₁ T₂ T₃ T₄ T₅ T₆.
```

인자 없는 `∃` 택틱은 목표의 머리에 보이는 존재 양화사의 개수만큼 `esplit`를 반복합니다. 보이는 존재 양화사가 하나도 없으면 `hnf` 택틱을 한 번 호출합니다. 그래도 보이는 존재 양화사가 없으면 이 택틱은 실패합니다.

존재 양화사가 하나도 없는 경우까지 포함해 임의 개수의 존재 양화사를 지원하는 택틱을 원한다면 `try` `∃`를 쓰세요.

```coq (links := 76)
Ltac exists_noarg_positive tt :=
  match goal with
  | ⊢ ∃ _, _ ⇒ esplit; try exists_noarg_positive tt
  end.

Ltac exists_noarg tt :=
  match goal with
  | ⊢ ∃ _, _ ⇒ exists_noarg_positive tt
  | _ ⇒ hnf; exists_noarg_positive tt
  end.

Tactic Notation "exists" :=
  exists_noarg tt.

Definition def_with_exists (n:nat) : Prop :=
  ∃ x, x = n.
```

`exists_nounfold` 택틱은 `∃`와 비슷하지만 목표에 보이는 존재 양화사가 없으면 아무것도 하지 않는다는 점이 다릅니다. 다른 택틱을 견고하게 프로그래밍할 때 유용할 수 있습니다.

```coq
Tactic Notation "exists_nounfold" :=
  try exists_noarg_positive tt.
```

가설 안의 존재 양화와 논리곱

`unpack`이나 `unpack` `H`는 모든 가설 또는 한 가설 안의 논리곱과 존재 양화를 분해합니다.

```coq (links := 77)
Ltac unpack_core :=
  repeat match goal with
  | H: _ ∧ _ ⊢ _ ⇒ destruct H
  | H: ∃ (varname: _), _ ⊢ _ ⇒
      (* 양화된 변수의 이름을 보존하기 위한 임시방편 *)
      let name := fresh varname in
      destruct H as [name ?]
  end.

Ltac unpack_hypothesis H :=
  try match type of H with
  | _ ∧ _ ⇒
      let h₁ := fresh "TEMP" in
      let h₂ := fresh "TEMP" in
      destruct H as [ h₁ h₂ ];
      unpack_hypothesis h₁;
      unpack_hypothesis h₂
  | ∃ (varname: _), _ ⇒
      (* 양화된 변수의 이름을 보존하기 위한 임시방편 *)
      let name := fresh varname in
      let body := fresh "TEMP" in
      destruct H as [name body];
      unpack_hypothesis body
  end.

Tactic Notation "unpack" :=
  unpack_core.
Tactic Notation "unpack" constr(H) :=
  unpack_hypothesis H.
```

# 타입클래스 인스턴스를 증명하는 택틱
%%%
tag := "LibTactics-lab626"
file := "Tactics-to-Prove-Typeclass-Instances"
number := false
%%%

`typeclass`는 타입클래스 인스턴스를 찾는 데 특화된 자동화 택틱입니다.

```coq
Tactic Notation "typeclass" :=
  let go _ := eauto with typeclass_instances in
  solve [ go tt | constructor; go tt ].
```

`solve_typeclass`는 `typeclass`의 더 단순한 버전으로, 인스턴스를 찾아내는 힌트 택틱 안에서 쓰기 위한 것입니다

```coq
Tactic Notation "solve_typeclass" :=
  solve [ eauto with typeclass_instances ].
```

# 자동화를 호출하는 택틱
%%%
tag := "LibTactics-lab627"
file := "Tactics-to-Invoke-Automation"
number := false
%%%

## 파싱 호환성을 위한 정의
%%%
tag := "LibTactics-lab628"
number := false
%%%

```coq
Tactic Notation "f_equal" :=
  f_equal.
Tactic Notation "constructor" :=
  constructor.
Tactic Notation "simple" :=
  simpl.

Tactic Notation "split" :=
  split.

Tactic Notation "right" :=
  right.
Tactic Notation "left" :=
  left.
```

## 보조정리에 국한된 힌트를 추가하는 `hint`
%%%
tag := "LibTactics-lab629"
number := false
%%%

`hint` `E`는 자동화가 `E`를 사용할 수 있도록 그것을 가설로 추가합니다. `hint` `E₁,..,EN` 문법도 쓸 수 있습니다

```coq
Tactic Notation "hint" constr(E) :=
  let H := fresh "Hint" in lets H: E.
Tactic Notation "hint" constr(E₁) "," constr(E₂) :=
  hint E₁; hint E₂.
Tactic Notation "hint" constr(E₁) "," constr(E₂) "," constr(E₃) :=
  hint E₁; hint E₂; hint(E₃).
Tactic Notation "hint" constr(E₁) "," constr(E₂) "," constr(E₃) "," constr(E₄) :=
  hint E₁; hint E₂; hint(E₃); hint(E₄ ).
```

## 새로운 자동화 택틱 `jauto`
%%%
tag := "LibTactics-lab630"
number := false
%%%

`jauto`는 문맥의 존재 양화를 열 수 있으므로 `intuition` `eauto`보다 낫습니다. 동시에 `jauto`는 문맥의 논리합을 분해하지 않으므로 `intuition` `eauto`보다 빠를 수 있습니다. `jauto`의 전략을 요약하면 다음과 같습니다.

* 문맥의 모든 존재 양화와 논리곱을 엽니다

* 목표의 존재 양화와 논리곱에 대해 esplit 과 split 을 호출합니다

* eauto 를 호출합니다.

```coq
Tactic Notation "jauto" :=
  try solve [ jauto_set; eauto ].

Tactic Notation "jauto_fast" :=
  try solve [ auto | eauto | jauto ].
```

`iauto`는 `intuition` `eauto`의 줄임입니다

```coq
Tactic Notation "iauto" := try solve [intuition eauto].
```

## 자동화 택틱의 정의
%%%
tag := "LibTactics-lab631"
number := false
%%%

다음 두 택틱은 "가벼운 자동화" 와 "강한 자동화" 의 기본 동작을 정의합니다. 이 택틱들은 언제든 `Ltac` `..` `::=` `..` 문법으로 재정의할 수 있습니다.

`auto_tilde`는 택틱 뒤에 기호 `¬`가 쓰일 때마다 호출되는 택틱입니다.

```coq
Ltac auto_tilde_default := auto.
Ltac auto_tilde := auto_tilde_default.
```

`auto_star`는 택틱 뒤에 기호 `×`가 쓰일 때마다 호출되는 택틱입니다.

```coq
Ltac auto_star_default := try solve [ auto | eauto | intuition eauto ].
  (* --할 일: jauto 여야 함 *)
Ltac auto_star := try solve [ jauto ]. (* SF 를 위한 특별 버전 *)
```

`autos¬`는 `auto_tilde` 택틱의 표기법입니다. 뒤에 보조정리(또는 증명 항)를 붙일 수 있으며, auto 는 목표를 풀 때 그것들을 사용할 수 있습니다. `autos`는 `autos¬`의 별칭입니다

```coq
Tactic Notation "autos" :=
  auto_tilde.
Tactic Notation "autos" "~" :=
  auto_tilde.
Tactic Notation "autos" "~" constr(E₁) :=
  lets: E₁; auto_tilde.
Tactic Notation "autos" "~" constr(E₁) constr(E₂) :=
  lets: E₁; autos¬E₂.
Tactic Notation "autos" "~" constr(E₁) constr(E₂) constr(E₃) :=
  lets: E₁; autos¬E₂ E₃.
Tactic Notation "autos" "~" constr(E₁) constr(E₂) constr(E₃) constr(E₄) :=
  lets: E₁; autos¬E₂ E₃ E₄.
Tactic Notation "autos" "~" constr(E₁) constr(E₂) constr(E₃) constr(E₄)
 constr(E₅):=
  lets: E₁; autos¬E₂ E₃ E₄ E₅.

(* 쉼표를 쓰는 새 문법 *)
Tactic Notation "autos" :=
  auto_tilde.
Tactic Notation "autos" "~" :=
  auto_tilde.
Tactic Notation "autos" "~" constr(E₁) :=
  lets: E₁; auto_tilde.
Tactic Notation "autos" "~" constr(E₁) "," constr(E₂) :=
  lets: E₁; autos¬E₂.
Tactic Notation "autos" "~" constr(E₁) "," constr(E₂) "," constr(E₃) :=
  lets: E₁; autos¬E₂ E₃.
Tactic Notation "autos" "~" constr(E₁) "," constr(E₂) "," constr(E₃) "," constr(E₄) :=
  lets: E₁; autos¬E₂ E₃ E₄.
Tactic Notation "autos" "~" constr(E₁) "," constr(E₂) "," constr(E₃) "," constr(E₄) ","
 constr(E₅):=
  lets: E₁; autos¬E₂ E₃ E₄ E₅.
```

`autos×`는 `auto_star` 택틱의 표기법입니다. 뒤에 보조정리(또는 증명 항)를 붙일 수 있으며, auto 는 목표를 풀 때 그것들을 사용할 수 있습니다.

```coq
Tactic Notation "autos" "*" :=
  auto_star.
Tactic Notation "autos" "*" constr(E₁) :=
  lets: E₁; auto_star.
Tactic Notation "autos" "*" constr(E₁) constr(E₂) :=
  lets: E₁; autos× E₂.
Tactic Notation "autos" "*" constr(E₁) constr(E₂) constr(E₃) :=
  lets: E₁; autos× E₂ E₃.
Tactic Notation "autos" "*" constr(E₁) constr(E₂) constr(E₃) constr(E₄) :=
  lets: E₁; autos× E₂ E₃ E₄.
Tactic Notation "autos" "*" constr(E₁) constr(E₂) constr(E₃) constr(E₄)
 constr(E₅):=
  lets: E₁; autos× E₂ E₃ E₄ E₅.

(* 쉼표를 쓰는 새 문법 *)

Tactic Notation "autos" "*" :=
  auto_star.
Tactic Notation "autos" "*" constr(E₁) :=
  lets: E₁; auto_star.
Tactic Notation "autos" "*" constr(E₁) "," constr(E₂) :=
  lets: E₁; autos× E₂.
Tactic Notation "autos" "*" constr(E₁) "," constr(E₂) "," constr(E₃) :=
  lets: E₁; autos× E₂ E₃.
Tactic Notation "autos" "*" constr(E₁) "," constr(E₂) "," constr(E₃) "," constr(E₄) :=
  lets: E₁; autos× E₂ E₃ E₄.
Tactic Notation "autos" "*" constr(E₁) "," constr(E₂) "," constr(E₃) "," constr(E₄) ","
 constr(E₅):=
  lets: E₁; autos× E₂ E₃ E₄ E₅.
```

`auto_false`는 몇몇 모순을 알아챌 수 있는 `auto`입니다. `↔` 꼴의 목표를 위한 임시 지원이 있어서 split 을 먼저 호출합니다. `auto_false¬`와 `auto_false×`도 쓸 수 있습니다.

```coq (links := 78)
Ltac auto_false_base cont :=
  try solve [
    intros_all; try match goal with ⊢ _ ↔ _ ⇒ split end;
    solve [ cont tt | intros_all; false; cont tt ] ].

Tactic Notation "auto_false" :=
   auto_false_base ltac:(fun tt ⇒ auto).
Tactic Notation "auto_false" "~" :=
   auto_false_base ltac:(fun tt ⇒ auto_tilde).
Tactic Notation "auto_false" "*" :=
   auto_false_base ltac:(fun tt ⇒ auto_star).

Tactic Notation "dauto" :=
  dintuition eauto.
```

## 가벼운 자동화를 위한 파싱
%%%
tag := "LibTactics-lab632"
number := false
%%%

어떤 택틱이든 뒤에 기호 `¬`를 붙이면 그 택틱의 모든 하위 목표에 대해 `auto_tilde`가 호출됩니다. 예외가 세 가지 있습니다.

* `cuts`와 `asserts`는 첫 번째 하위 목표에만 `auto`를 호출합니다.

* `apply¬`는 `apply`가 아니라 `sapply`에 기반합니다.

* `tryfalse¬`는 `tryfalse` `by` `auto_tilde`로 정의됩니다.

`simpl`와 `unfold` 같은 일부 기본 택틱은 택틱 표기법으로 정의되어 있지 않아서 확장할 수 없습니다. 이런 택틱에는 `simpl¬` 같은 표기법을 쓸 수 없습니다.

```coq (links := 79)
Tactic Notation "equates" "~" constr(E) :=
   equates E; auto_tilde.
Tactic Notation "equates" "~" constr(n₁) constr(n₂) :=
  equates n₁ n₂; auto_tilde.
Tactic Notation "equates" "~" constr(n₁) constr(n₂) constr(n₃) :=
  equates n₁ n₂ n₃; auto_tilde.
Tactic Notation "equates" "~" constr(n₁) constr(n₂) constr(n₃) constr(n₄) :=
  equates n₁ n₂ n₃ n₄; auto_tilde.

Tactic Notation "applys_eq" "~" constr(H) :=
  applys_eq H; auto_tilde.
Tactic Notation "applys_eq" "~" constr(H) constr(E) :=
  applys_eq H E; auto_tilde.
Tactic Notation "applys_eq" "~" constr(H) constr(n₁) constr(n₂) :=
  applys_eq H n₁ n₂; auto_tilde.
Tactic Notation "applys_eq" "~" constr(H) constr(n₁) constr(n₂) constr(n₃) :=
  applys_eq H n₁ n₂ n₃; auto_tilde.
Tactic Notation "applys_eq" "~" constr(H) constr(n₁) constr(n₂) constr(n₃) constr(n₄) :=
  applys_eq H n₁ n₂ n₃ n₄; auto_tilde.

Tactic Notation "apply" "~" constr(H) :=
  sapply H; auto_tilde.

Tactic Notation "destruct" "~" constr(H) :=
  destruct H; auto_tilde.
Tactic Notation "destruct" "~" constr(H) "as" simple_intropattern(I) :=
  destruct H as I; auto_tilde.
Tactic Notation "f_equal" "~" :=
  f_equal; auto_tilde.
Tactic Notation "induction" "~" constr(H) :=
  induction H; auto_tilde.
Tactic Notation "inversion" "~" constr(H) :=
  inversion H; auto_tilde.
Tactic Notation "split" "~" :=
  split; auto_tilde.
Tactic Notation "subst" "~" :=
  subst; auto_tilde.
Tactic Notation "right" "~" :=
  right; auto_tilde.
Tactic Notation "left" "~" :=
  left; auto_tilde.
Tactic Notation "constructor" "~" :=
  constructor; auto_tilde.
Tactic Notation "constructors" "~" :=
  constructors; auto_tilde.

Tactic Notation "false" "~" :=
  false; auto_tilde.
Tactic Notation "false" "~" constr(E) :=
  false_then E ltac:(fun _ ⇒ auto_tilde).
Tactic Notation "false" "~" constr(E₀) constr(E₁) :=
  false¬(>> E₀ E₁).
Tactic Notation "false" "~" constr(E₀) constr(E₁) constr(E₂) :=
  false¬(>> E₀ E₁ E₂).
Tactic Notation "false" "~" constr(E₀) constr(E₁) constr(E₂) constr(E₃) :=
  false¬(>> E₀ E₁ E₂ E₃).
Tactic Notation "false" "~" constr(E₀) constr(E₁) constr(E₂) constr(E₃) constr(E₄) :=
  false¬(>> E₀ E₁ E₂ E₃ E₄).
Tactic Notation "tryfalse" "~" :=
  try solve [ false¬].

Tactic Notation "asserts" "~" simple_intropattern(H) ":" constr(E) :=
  asserts H: E; [ auto_tilde | idtac ].
Tactic Notation "asserts" "~" ":" constr(E) :=
  let H := fresh "H" in asserts¬H: E.
Tactic Notation "cuts" "~" simple_intropattern(H) ":" constr(E) :=
  cuts H: E; [ auto_tilde | idtac ].
Tactic Notation "cuts" "~" ":" constr(E) :=
  cuts: E; [ auto_tilde | idtac ].

Tactic Notation "lets" "~" simple_intropattern(I) ":" constr(E) :=
  lets I: E; auto_tilde.
Tactic Notation "lets" "~" simple_intropattern(I) ":" constr(E₀)
 constr(A₁) :=
  lets I: E₀ A₁; auto_tilde.
Tactic Notation "lets" "~" simple_intropattern(I) ":" constr(E₀)
 constr(A₁) constr(A₂) :=
  lets I: E₀ A₁ A₂; auto_tilde.
Tactic Notation "lets" "~" simple_intropattern(I) ":" constr(E₀)
 constr(A₁) constr(A₂) constr(A₃) :=
  lets I: E₀ A₁ A₂ A₃; auto_tilde.
Tactic Notation "lets" "~" simple_intropattern(I) ":" constr(E₀)
 constr(A₁) constr(A₂) constr(A₃) constr(A₄) :=
  lets I: E₀ A₁ A₂ A₃ A₄; auto_tilde.
Tactic Notation "lets" "~" simple_intropattern(I) ":" constr(E₀)
 constr(A₁) constr(A₂) constr(A₃) constr(A₄) constr(A₅) :=
  lets I: E₀ A₁ A₂ A₃ A₄ A₅; auto_tilde.

Tactic Notation "lets" "~" ":" constr(E) :=
  lets: E; auto_tilde.
Tactic Notation "lets" "~" ":" constr(E₀)
 constr(A₁) :=
  lets: E₀ A₁; auto_tilde.
Tactic Notation "lets" "~" ":" constr(E₀)
 constr(A₁) constr(A₂) :=
  lets: E₀ A₁ A₂; auto_tilde.
Tactic Notation "lets" "~" ":" constr(E₀)
 constr(A₁) constr(A₂) constr(A₃) :=
  lets: E₀ A₁ A₂ A₃; auto_tilde.
Tactic Notation "lets" "~" ":" constr(E₀)
 constr(A₁) constr(A₂) constr(A₃) constr(A₄) :=
  lets: E₀ A₁ A₂ A₃ A₄; auto_tilde.
Tactic Notation "lets" "~" ":" constr(E₀)
 constr(A₁) constr(A₂) constr(A₃) constr(A₄) constr(A₅) :=
  lets: E₀ A₁ A₂ A₃ A₄ A₅; auto_tilde.

Tactic Notation "forwards" "~" simple_intropattern(I) ":" constr(E) :=
  forwards I: E; auto_tilde.
Tactic Notation "forwards" "~" simple_intropattern(I) ":" constr(E₀)
 constr(A₁) :=
  forwards I: E₀ A₁; auto_tilde.
Tactic Notation "forwards" "~" simple_intropattern(I) ":" constr(E₀)
 constr(A₁) constr(A₂) :=
  forwards I: E₀ A₁ A₂; auto_tilde.
Tactic Notation "forwards" "~" simple_intropattern(I) ":" constr(E₀)
 constr(A₁) constr(A₂) constr(A₃) :=
  forwards I: E₀ A₁ A₂ A₃; auto_tilde.
Tactic Notation "forwards" "~" simple_intropattern(I) ":" constr(E₀)
 constr(A₁) constr(A₂) constr(A₃) constr(A₄) :=
  forwards I: E₀ A₁ A₂ A₃ A₄; auto_tilde.
Tactic Notation "forwards" "~" simple_intropattern(I) ":" constr(E₀)
 constr(A₁) constr(A₂) constr(A₃) constr(A₄) constr(A₅) :=
  forwards I: E₀ A₁ A₂ A₃ A₄ A₅; auto_tilde.

Tactic Notation "forwards" "~" ":" constr(E) :=
  forwards: E; auto_tilde.
Tactic Notation "forwards" "~" ":" constr(E₀)
 constr(A₁) :=
  forwards: E₀ A₁; auto_tilde.
Tactic Notation "forwards" "~" ":" constr(E₀)
 constr(A₁) constr(A₂) :=
  forwards: E₀ A₁ A₂; auto_tilde.
Tactic Notation "forwards" "~" ":" constr(E₀)
 constr(A₁) constr(A₂) constr(A₃) :=
  forwards: E₀ A₁ A₂ A₃; auto_tilde.
Tactic Notation "forwards" "~" ":" constr(E₀)
 constr(A₁) constr(A₂) constr(A₃) constr(A₄) :=
  forwards: E₀ A₁ A₂ A₃ A₄; auto_tilde.
Tactic Notation "forwards" "~" ":" constr(E₀)
 constr(A₁) constr(A₂) constr(A₃) constr(A₄) constr(A₅) :=
  forwards: E₀ A₁ A₂ A₃ A₄ A₅; auto_tilde.

Tactic Notation "applys" "~" constr(H) :=
  sapply H; auto_tilde. (*할 일?*)
Tactic Notation "applys" "~" constr(E₀) constr(A₁) :=
  applys E₀ A₁; auto_tilde.
Tactic Notation "applys" "~" constr(E₀) constr(A₁) :=
  applys E₀ A₁; auto_tilde.
Tactic Notation "applys" "~" constr(E₀) constr(A₁) constr(A₂) :=
  applys E₀ A₁ A₂; auto_tilde.
Tactic Notation "applys" "~" constr(E₀) constr(A₁) constr(A₂) constr(A₃) :=
  applys E₀ A₁ A₂ A₃; auto_tilde.
Tactic Notation "applys" "~" constr(E₀) constr(A₁) constr(A₂) constr(A₃) constr(A₄) :=
  applys E₀ A₁ A₂ A₃ A₄; auto_tilde.
Tactic Notation "applys" "~" constr(E₀) constr(A₁) constr(A₂) constr(A₃) constr(A₄) constr(A₅) :=
  applys E₀ A₁ A₂ A₃ A₄ A₅; auto_tilde.

Tactic Notation "specializes" "~" hyp(H) :=
  specializes H; auto_tilde.
Tactic Notation "specializes" "~" hyp(H) constr(A₁) :=
  specializes H A₁; auto_tilde.
Tactic Notation "specializes" hyp(H) constr(A₁) constr(A₂) :=
  specializes H A₁ A₂; auto_tilde.
Tactic Notation "specializes" hyp(H) constr(A₁) constr(A₂) constr(A₃) :=
  specializes H A₁ A₂ A₃; auto_tilde.
Tactic Notation "specializes" hyp(H) constr(A₁) constr(A₂) constr(A₃) constr(A₄) :=
  specializes H A₁ A₂ A₃ A₄; auto_tilde.
Tactic Notation "specializes" hyp(H) constr(A₁) constr(A₂) constr(A₃) constr(A₄) constr(A₅) :=
  specializes H A₁ A₂ A₃ A₄ A₅; auto_tilde.

Tactic Notation "fapply" "~" constr(E) :=
  fapply E; auto_tilde.
Tactic Notation "sapply" "~" constr(E) :=
  sapply E; auto_tilde.

Tactic Notation "logic" "~" constr(E) :=
  logic_base E ltac:(fun _ ⇒ auto_tilde).

Tactic Notation "intros_all" "~" :=
  intros_all; auto_tilde.

Tactic Notation "unfolds" "~" :=
  unfolds; auto_tilde.
Tactic Notation "unfolds" "~" constr(F₁) :=
  unfolds F₁; auto_tilde.
Tactic Notation "unfolds" "~" constr(F₁) "," constr(F₂) :=
  unfolds F₁, F₂; auto_tilde.
Tactic Notation "unfolds" "~" constr(F₁) "," constr(F₂) "," constr(F₃) :=
  unfolds F₁, F₂, F₃; auto_tilde.
Tactic Notation "unfolds" "~" constr(F₁) "," constr(F₂) "," constr(F₃) ","
 constr(F₄) :=
  unfolds F₁, F₂, F₃, F₄; auto_tilde.

Tactic Notation "simple" "~" :=
  simpl; auto_tilde.
Tactic Notation "simple" "~" "in" hyp(H) :=
  simpl in H; auto_tilde.
Tactic Notation "simpls" "~" :=
  simpls; auto_tilde.
Tactic Notation "hnfs" "~" :=
  hnfs; auto_tilde.
Tactic Notation "hnfs" "~" "in" hyp(H) :=
  hnf in H; auto_tilde.
Tactic Notation "substs" "~" :=
  substs; auto_tilde.
Tactic Notation "intro_hyp" "~" hyp(H) :=
  subst_hyp H; auto_tilde.
Tactic Notation "intro_subst" "~" :=
  intro_subst; auto_tilde.
Tactic Notation "subst_eq" "~" constr(E) :=
  subst_eq E; auto_tilde.

Tactic Notation "rewrite" "~" constr(E) :=
  rewrite E; auto_tilde.
Tactic Notation "rewrite" "~" "<-" constr(E) :=
  rewrite <- E; auto_tilde.
Tactic Notation "rewrite" "~" constr(E) "in" hyp(H) :=
  rewrite E in H; auto_tilde.
Tactic Notation "rewrite" "~" "<-" constr(E) "in" hyp(H) :=
  rewrite <- E in H; auto_tilde.

Tactic Notation "rewrites" "~" constr(E) :=
  rewrites E; auto_tilde.
Tactic Notation "rewrites" "~" constr(E) "in" hyp(H) :=
  rewrites E in H; auto_tilde.
Tactic Notation "rewrites" "~" constr(E) "in" "*" :=
  rewrites E in *; auto_tilde.
Tactic Notation "rewrites" "~" "<-" constr(E) :=
  rewrites <- E; auto_tilde.
Tactic Notation "rewrites" "~" "<-" constr(E) "in" hyp(H) :=
  rewrites <- E in H; auto_tilde.
Tactic Notation "rewrites" "~" "<-" constr(E) "in" "*" :=
  rewrites <- E in *; auto_tilde.

Tactic Notation "rewrite_all" "~" constr(E) :=
  rewrite_all E; auto_tilde.
Tactic Notation "rewrite_all" "~" "<-" constr(E) :=
  rewrite_all <- E; auto_tilde.
Tactic Notation "rewrite_all" "~" constr(E) "in" ident(H) :=
  rewrite_all E in H; auto_tilde.
Tactic Notation "rewrite_all" "~" "<-" constr(E) "in" ident(H) :=
  rewrite_all <- E in H; auto_tilde.
Tactic Notation "rewrite_all" "~" constr(E) "in" "*" :=
  rewrite_all E in *; auto_tilde.
Tactic Notation "rewrite_all" "~" "<-" constr(E) "in" "*" :=
  rewrite_all <- E in *; auto_tilde.

Tactic Notation "asserts_rewrite" "~" constr(E) :=
  asserts_rewrite E; auto_tilde.
Tactic Notation "asserts_rewrite" "~" "<-" constr(E) :=
  asserts_rewrite <- E; auto_tilde.
Tactic Notation "asserts_rewrite" "~" constr(E) "in" hyp(H) :=
  asserts_rewrite E in H; auto_tilde.
Tactic Notation "asserts_rewrite" "~" "<-" constr(E) "in" hyp(H) :=
  asserts_rewrite <- E in H; auto_tilde.
Tactic Notation "asserts_rewrite" "~" constr(E) "in" "*" :=
  asserts_rewrite E in *; auto_tilde.
Tactic Notation "asserts_rewrite" "~" "<-" constr(E) "in" "*" :=
  asserts_rewrite <- E in *; auto_tilde.

Tactic Notation "cuts_rewrite" "~" constr(E) :=
  cuts_rewrite E; auto_tilde.
Tactic Notation "cuts_rewrite" "~" "<-" constr(E) :=
  cuts_rewrite <- E; auto_tilde.
Tactic Notation "cuts_rewrite" "~" constr(E) "in" hyp(H) :=
  cuts_rewrite E in H; auto_tilde.
Tactic Notation "cuts_rewrite" "~" "<-" constr(E) "in" hyp(H) :=
  cuts_rewrite <- E in H; auto_tilde.

Tactic Notation "erewrite" "~" constr(E) :=
  erewrite E; auto_tilde.
Tactic Notation "erewrites" "~" constr(E) :=
  erewrites E; auto_tilde.

Tactic Notation "fequal" "~" :=
  fequal; auto_tilde.
Tactic Notation "fequals" "~" :=
  fequals; auto_tilde.
Tactic Notation "pi_rewrite" "~" constr(E) :=
  pi_rewrite E; auto_tilde.
Tactic Notation "pi_rewrite" "~" constr(E) "in" hyp(H) :=
  pi_rewrite E in H; auto_tilde.

Tactic Notation "invert" "~" hyp(H) :=
  invert H; auto_tilde.
Tactic Notation "inverts" "~" hyp(H) :=
  inverts H; auto_tilde.
Tactic Notation "inverts" "~" hyp(E) "as" :=
  inverts E as; auto_tilde.
Tactic Notation "injects" "~" hyp(H) :=
  injects H; auto_tilde.
Tactic Notation "inversions" "~" hyp(H) :=
  inversions H; auto_tilde.

Tactic Notation "cases" "~" constr(E) "as" ident(H) :=
  cases E as H; auto_tilde.
Tactic Notation "cases" "~" constr(E) :=
  cases E; auto_tilde.
Tactic Notation "case_if" "~" :=
  case_if; auto_tilde.
Tactic Notation "case_ifs" "~" :=
  case_ifs; auto_tilde.
Tactic Notation "case_if" "~" "in" hyp(H) :=
  case_if in H; auto_tilde.
Tactic Notation "cases_if" "~" :=
  cases_if; auto_tilde.
Tactic Notation "cases_if" "~" "in" hyp(H) :=
  cases_if in H; auto_tilde.
Tactic Notation "destruct_if" "~" :=
  destruct_if; auto_tilde.
Tactic Notation "destruct_if" "~" "in" hyp(H) :=
  destruct_if in H; auto_tilde.

Tactic Notation "cases'" "~" constr(E) "as" ident(H) :=
  cases' E as H; auto_tilde.
Tactic Notation "cases'" "~" constr(E) :=
  cases' E; auto_tilde.
Tactic Notation "cases_if'" "~" "as" ident(H) :=
  cases_if' as H; auto_tilde.
Tactic Notation "cases_if'" "~" :=
  cases_if'; auto_tilde.

Tactic Notation "decides_equality" "~" :=
  decides_equality; auto_tilde.

Tactic Notation "iff" "~" :=
  iff; auto_tilde.
Tactic Notation "iff" "~" simple_intropattern(I) :=
  iff I; auto_tilde.
Tactic Notation "splits" "~" :=
  splits; auto_tilde.
Tactic Notation "splits" "~" constr(N) :=
  splits N; auto_tilde.

Tactic Notation "destructs" "~" constr(T) :=
  destructs T; auto_tilde.
Tactic Notation "destructs" "~" constr(N) constr(T) :=
  destructs N T; auto_tilde.

Tactic Notation "branch" "~" constr(N) :=
  branch N; auto_tilde.
Tactic Notation "branch" "~" constr(K) "of" constr(N) :=
  branch K of N; auto_tilde.

Tactic Notation "branches" "~" :=
  branches; auto_tilde.
Tactic Notation "branches" "~" constr(T) :=
  branches T; auto_tilde.
Tactic Notation "branches" "~" constr(N) constr(T) :=
  branches N T; auto_tilde.

Tactic Notation "exists" "~" :=
  ∃; auto_tilde.
Tactic Notation "exists" "~" constr(T₁) :=
  ∃ T₁; auto_tilde.
Tactic Notation "exists" "~" constr(T₁) constr(T₂) :=
  ∃ T₁ T₂; auto_tilde.
Tactic Notation "exists" "~" constr(T₁) constr(T₂) constr(T₃) :=
  ∃ T₁ T₂ T₃; auto_tilde.
Tactic Notation "exists" "~" constr(T₁) constr(T₂) constr(T₃) constr(T₄) :=
  ∃ T₁ T₂ T₃ T₄; auto_tilde.
Tactic Notation "exists" "~" constr(T₁) constr(T₂) constr(T₃) constr(T₄)
 constr(T₅) :=
  ∃ T₁ T₂ T₃ T₄ T₅; auto_tilde.
Tactic Notation "exists" "~" constr(T₁) constr(T₂) constr(T₃) constr(T₄)
 constr(T₅) constr(T₆) :=
  ∃ T₁ T₂ T₃ T₄ T₅ T₆; auto_tilde.

Tactic Notation "exists" "~" constr(T₁) "," constr(T₂) :=
  ∃ T₁ T₂; auto_tilde.
Tactic Notation "exists" "~" constr(T₁) "," constr(T₂) "," constr(T₃) :=
  ∃ T₁ T₂ T₃; auto_tilde.
Tactic Notation "exists" "~" constr(T₁) "," constr(T₂) "," constr(T₃) ","
 constr(T₄) :=
  ∃ T₁ T₂ T₃ T₄; auto_tilde.
Tactic Notation "exists" "~" constr(T₁) "," constr(T₂) "," constr(T₃) ","
 constr(T₄) "," constr(T₅) :=
  ∃ T₁ T₂ T₃ T₄ T₅; auto_tilde.
Tactic Notation "exists" "~" constr(T₁) "," constr(T₂) "," constr(T₃) ","
 constr(T₄) "," constr(T₅) "," constr(T₆) :=
  ∃ T₁ T₂ T₃ T₄ T₅ T₆; auto_tilde.
```

## 강한 자동화를 위한 파싱
%%%
tag := "LibTactics-lab633"
number := false
%%%

어떤 택틱이든 뒤에 기호 `×`를 붙이면 그 택틱의 모든 하위 목표에 대해 `auto×`가 호출됩니다. 이 규칙의 예외는 가벼운 자동화의 경우와 같습니다.

예외: `Rocq.Classes.Equivalence` 라이브러리를 임포트한다면 `subst×` 대신 `subs×`를 쓰세요.

```coq (links := 80)
Tactic Notation "equates" "*" constr(E) :=
   equates E; auto_star.
Tactic Notation "equates" "*" constr(n₁) constr(n₂) :=
  equates n₁ n₂; auto_star.
Tactic Notation "equates" "*" constr(n₁) constr(n₂) constr(n₃) :=
  equates n₁ n₂ n₃; auto_star.
Tactic Notation "equates" "*" constr(n₁) constr(n₂) constr(n₃) constr(n₄) :=
  equates n₁ n₂ n₃ n₄; auto_star.

Tactic Notation "applys_eq" "*" constr(H) :=
  applys_eq H; auto_star.
Tactic Notation "applys_eq" "*" constr(H) constr(E) :=
  applys_eq H E; auto_star.
Tactic Notation "applys_eq" "*" constr(H) constr(n₁) constr(n₂) :=
  applys_eq H n₁ n₂; auto_star.
Tactic Notation "applys_eq" "*" constr(H) constr(n₁) constr(n₂) constr(n₃) :=
  applys_eq H n₁ n₂ n₃; auto_star.
Tactic Notation "applys_eq" "*" constr(H) constr(n₁) constr(n₂) constr(n₃) constr(n₄) :=
  applys_eq H n₁ n₂ n₃ n₄; auto_star.

Tactic Notation "apply" "*" constr(H) :=
  sapply H; auto_star.

Tactic Notation "destruct" "*" constr(H) :=
  destruct H; auto_star.
Tactic Notation "destruct" "*" constr(H) "as" simple_intropattern(I) :=
  destruct H as I; auto_star.
Tactic Notation "f_equal" "*" :=
  f_equal; auto_star.
Tactic Notation "induction" "*" constr(H) :=
  induction H; auto_star.
Tactic Notation "inversion" "*" constr(H) :=
  inversion H; auto_star.
Tactic Notation "split" "*" :=
  split; auto_star.
Tactic Notation "subs" "*" :=
  subst; auto_star.
Tactic Notation "subst" "*" :=
  subst; auto_star.
Tactic Notation "right" "*" :=
  right; auto_star.
Tactic Notation "left" "*" :=
  left; auto_star.
Tactic Notation "constructor" "*" :=
  constructor; auto_star.
Tactic Notation "constructors" "*" :=
  constructors; auto_star.

Tactic Notation "false" "*" :=
  false; auto_star.
Tactic Notation "false" "*" constr(E) :=
  false_then E ltac:(fun _ ⇒ auto_star).
Tactic Notation "false" "*" constr(E₀) constr(E₁) :=
  false× (>> E₀ E₁).
Tactic Notation "false" "*" constr(E₀) constr(E₁) constr(E₂) :=
  false× (>> E₀ E₁ E₂).
Tactic Notation "false" "*" constr(E₀) constr(E₁) constr(E₂) constr(E₃) :=
  false× (>> E₀ E₁ E₂ E₃).
Tactic Notation "false" "*" constr(E₀) constr(E₁) constr(E₂) constr(E₃) constr(E₄) :=
  false× (>> E₀ E₁ E₂ E₃ E₄).
Tactic Notation "tryfalse" "*" :=
  try solve [ false× ].

Tactic Notation "asserts" "*" simple_intropattern(H) ":" constr(E) :=
  asserts H: E; [ auto_star | idtac ].
Tactic Notation "asserts" "*" ":" constr(E) :=
  let H := fresh "H" in asserts× H: E.
Tactic Notation "cuts" "*" simple_intropattern(H) ":" constr(E) :=
  cuts H: E; [ auto_star | idtac ].
Tactic Notation "cuts" "*" ":" constr(E) :=
  cuts: E; [ auto_star | idtac ].

Tactic Notation "lets" "*" simple_intropattern(I) ":" constr(E) :=
  lets I: E; auto_star.
Tactic Notation "lets" "*" simple_intropattern(I) ":" constr(E₀)
 constr(A₁) :=
  lets I: E₀ A₁; auto_star.
Tactic Notation "lets" "*" simple_intropattern(I) ":" constr(E₀)
 constr(A₁) constr(A₂) :=
  lets I: E₀ A₁ A₂; auto_star.
Tactic Notation "lets" "*" simple_intropattern(I) ":" constr(E₀)
 constr(A₁) constr(A₂) constr(A₃) :=
  lets I: E₀ A₁ A₂ A₃; auto_star.
Tactic Notation "lets" "*" simple_intropattern(I) ":" constr(E₀)
 constr(A₁) constr(A₂) constr(A₃) constr(A₄) :=
  lets I: E₀ A₁ A₂ A₃ A₄; auto_star.
Tactic Notation "lets" "*" simple_intropattern(I) ":" constr(E₀)
 constr(A₁) constr(A₂) constr(A₃) constr(A₄) constr(A₅) :=
  lets I: E₀ A₁ A₂ A₃ A₄ A₅; auto_star.

Tactic Notation "lets" "*" ":" constr(E) :=
  lets: E; auto_star.
Tactic Notation "lets" "*" ":" constr(E₀)
 constr(A₁) :=
  lets: E₀ A₁; auto_star.
Tactic Notation "lets" "*" ":" constr(E₀)
 constr(A₁) constr(A₂) :=
  lets: E₀ A₁ A₂; auto_star.
Tactic Notation "lets" "*" ":" constr(E₀)
 constr(A₁) constr(A₂) constr(A₃) :=
  lets: E₀ A₁ A₂ A₃; auto_star.
Tactic Notation "lets" "*" ":" constr(E₀)
 constr(A₁) constr(A₂) constr(A₃) constr(A₄) :=
  lets: E₀ A₁ A₂ A₃ A₄; auto_star.
Tactic Notation "lets" "*" ":" constr(E₀)
 constr(A₁) constr(A₂) constr(A₃) constr(A₄) constr(A₅) :=
  lets: E₀ A₁ A₂ A₃ A₄ A₅; auto_star.

Tactic Notation "forwards" "*" simple_intropattern(I) ":" constr(E) :=
  forwards I: E; auto_star.
Tactic Notation "forwards" "*" simple_intropattern(I) ":" constr(E₀)
 constr(A₁) :=
  forwards I: E₀ A₁; auto_star.
Tactic Notation "forwards" "*" simple_intropattern(I) ":" constr(E₀)
 constr(A₁) constr(A₂) :=
  forwards I: E₀ A₁ A₂; auto_star.
Tactic Notation "forwards" "*" simple_intropattern(I) ":" constr(E₀)
 constr(A₁) constr(A₂) constr(A₃) :=
  forwards I: E₀ A₁ A₂ A₃; auto_star.
Tactic Notation "forwards" "*" simple_intropattern(I) ":" constr(E₀)
 constr(A₁) constr(A₂) constr(A₃) constr(A₄) :=
  forwards I: E₀ A₁ A₂ A₃ A₄; auto_star.
Tactic Notation "forwards" "*" simple_intropattern(I) ":" constr(E₀)
 constr(A₁) constr(A₂) constr(A₃) constr(A₄) constr(A₅) :=
  forwards I: E₀ A₁ A₂ A₃ A₄ A₅; auto_star.

Tactic Notation "forwards" "*" ":" constr(E) :=
  forwards: E; auto_star.
Tactic Notation "forwards" "*" ":" constr(E₀)
 constr(A₁) :=
  forwards: E₀ A₁; auto_star.
Tactic Notation "forwards" "*" ":" constr(E₀)
 constr(A₁) constr(A₂) :=
  forwards: E₀ A₁ A₂; auto_star.
Tactic Notation "forwards" "*" ":" constr(E₀)
 constr(A₁) constr(A₂) constr(A₃) :=
  forwards: E₀ A₁ A₂ A₃; auto_star.
Tactic Notation "forwards" "*" ":" constr(E₀)
 constr(A₁) constr(A₂) constr(A₃) constr(A₄) :=
  forwards: E₀ A₁ A₂ A₃ A₄; auto_star.
Tactic Notation "forwards" "*" ":" constr(E₀)
 constr(A₁) constr(A₂) constr(A₃) constr(A₄) constr(A₅) :=
  forwards: E₀ A₁ A₂ A₃ A₄ A₅; auto_star.

Tactic Notation "applys" "*" constr(H) :=
  sapply H; auto_star. (*할 일?*)
Tactic Notation "applys" "*" constr(E₀) constr(A₁) :=
  applys E₀ A₁; auto_star.
Tactic Notation "applys" "*" constr(E₀) constr(A₁) :=
  applys E₀ A₁; auto_star.
Tactic Notation "applys" "*" constr(E₀) constr(A₁) constr(A₂) :=
  applys E₀ A₁ A₂; auto_star.
Tactic Notation "applys" "*" constr(E₀) constr(A₁) constr(A₂) constr(A₃) :=
  applys E₀ A₁ A₂ A₃; auto_star.
Tactic Notation "applys" "*" constr(E₀) constr(A₁) constr(A₂) constr(A₃) constr(A₄) :=
  applys E₀ A₁ A₂ A₃ A₄; auto_star.
Tactic Notation "applys" "*" constr(E₀) constr(A₁) constr(A₂) constr(A₃) constr(A₄) constr(A₅) :=
  applys E₀ A₁ A₂ A₃ A₄ A₅; auto_star.

Tactic Notation "specializes" "*" hyp(H) :=
  specializes H; auto_star.
Tactic Notation "specializes" "~" hyp(H) constr(A₁) :=
  specializes H A₁; auto_star.
Tactic Notation "specializes" hyp(H) constr(A₁) constr(A₂) :=
  specializes H A₁ A₂; auto_star.
Tactic Notation "specializes" hyp(H) constr(A₁) constr(A₂) constr(A₃) :=
  specializes H A₁ A₂ A₃; auto_star.
Tactic Notation "specializes" hyp(H) constr(A₁) constr(A₂) constr(A₃) constr(A₄) :=
  specializes H A₁ A₂ A₃ A₄; auto_star.
Tactic Notation "specializes" hyp(H) constr(A₁) constr(A₂) constr(A₃) constr(A₄) constr(A₅) :=
  specializes H A₁ A₂ A₃ A₄ A₅; auto_star.

Tactic Notation "fapply" "*" constr(E) :=
  fapply E; auto_star.
Tactic Notation "sapply" "*" constr(E) :=
  sapply E; auto_star.

Tactic Notation "logic" constr(E) :=
  logic_base E ltac:(fun _ ⇒ auto_star).

Tactic Notation "intros_all" "*" :=
  intros_all; auto_star.

Tactic Notation "unfolds" "*" :=
  unfolds; auto_star.
Tactic Notation "unfolds" "*" constr(F₁) :=
  unfolds F₁; auto_star.
Tactic Notation "unfolds" "*" constr(F₁) "," constr(F₂) :=
  unfolds F₁, F₂; auto_star.
Tactic Notation "unfolds" "*" constr(F₁) "," constr(F₂) "," constr(F₃) :=
  unfolds F₁, F₂, F₃; auto_star.
Tactic Notation "unfolds" "*" constr(F₁) "," constr(F₂) "," constr(F₃) ","
 constr(F₄) :=
  unfolds F₁, F₂, F₃, F₄; auto_star.

Tactic Notation "simple" "*" :=
  simpl; auto_star.
Tactic Notation "simple" "*" "in" hyp(H) :=
  simpl in H; auto_star.
Tactic Notation "simpls" "*" :=
  simpls; auto_star.
Tactic Notation "hnfs" "*" :=
  hnfs; auto_star.
Tactic Notation "hnfs" "*" "in" hyp(H) :=
  hnf in H; auto_star.
Tactic Notation "substs" "*" :=
  substs; auto_star.
Tactic Notation "intro_hyp" "*" hyp(H) :=
  subst_hyp H; auto_star.
Tactic Notation "intro_subst" "*" :=
  intro_subst; auto_star.
Tactic Notation "subst_eq" "*" constr(E) :=
  subst_eq E; auto_star.

Tactic Notation "rewrite" "*" constr(E) :=
  rewrite E; auto_star.
Tactic Notation "rewrite" "*" "<-" constr(E) :=
  rewrite <- E; auto_star.
Tactic Notation "rewrite" "*" constr(E) "in" hyp(H) :=
  rewrite E in H; auto_star.
Tactic Notation "rewrite" "*" "<-" constr(E) "in" hyp(H) :=
  rewrite <- E in H; auto_star.

Tactic Notation "rewrites" "*" constr(E) :=
  rewrites E; auto_star.
Tactic Notation "rewrites" "*" constr(E) "in" hyp(H):=
  rewrites E in H; auto_star.
Tactic Notation "rewrites" "*" constr(E) "in" "*":=
  rewrites E in *; auto_star.
Tactic Notation "rewrites" "*" "<-" constr(E) :=
  rewrites <- E; auto_star.
Tactic Notation "rewrites" "*" "<-" constr(E) "in" hyp(H):=
  rewrites <- E in H; auto_star.
Tactic Notation "rewrites" "*" "<-" constr(E) "in" "*":=
  rewrites <- E in *; auto_star.

Tactic Notation "rewrite_all" "*" constr(E) :=
  rewrite_all E; auto_star.
Tactic Notation "rewrite_all" "*" "<-" constr(E) :=
  rewrite_all <- E; auto_star.
Tactic Notation "rewrite_all" "*" constr(E) "in" ident(H) :=
  rewrite_all E in H; auto_star.
Tactic Notation "rewrite_all" "*" "<-" constr(E) "in" ident(H) :=
  rewrite_all <- E in H; auto_star.
Tactic Notation "rewrite_all" "*" constr(E) "in" "*" :=
  rewrite_all E in *; auto_star.
Tactic Notation "rewrite_all" "*" "<-" constr(E) "in" "*" :=
  rewrite_all <- E in *; auto_star.

Tactic Notation "asserts_rewrite" "*" constr(E) :=
  asserts_rewrite E; auto_star.
Tactic Notation "asserts_rewrite" "*" "<-" constr(E) :=
  asserts_rewrite <- E; auto_star.
Tactic Notation "asserts_rewrite" "*" constr(E) "in" hyp(H) :=
  asserts_rewrite E; auto_star.
Tactic Notation "asserts_rewrite" "*" "<-" constr(E) "in" hyp(H) :=
  asserts_rewrite <- E; auto_star.
Tactic Notation "asserts_rewrite" "*" constr(E) "in" "*" :=
  asserts_rewrite E in *; auto_tilde.
Tactic Notation "asserts_rewrite" "*" "<-" constr(E) "in" "*" :=
  asserts_rewrite <- E in *; auto_tilde.

Tactic Notation "cuts_rewrite" "*" constr(E) :=
  cuts_rewrite E; auto_star.
Tactic Notation "cuts_rewrite" "*" "<-" constr(E) :=
  cuts_rewrite <- E; auto_star.
Tactic Notation "cuts_rewrite" "*" constr(E) "in" hyp(H) :=
  cuts_rewrite E in H; auto_star.
Tactic Notation "cuts_rewrite" "*" "<-" constr(E) "in" hyp(H) :=
  cuts_rewrite <- E in H; auto_star.

Tactic Notation "erewrite" "*" constr(E) :=
  erewrite E; auto_star.
Tactic Notation "erewrites" "*" constr(E) :=
  erewrites E; auto_star.

Tactic Notation "fequal" "*" :=
  fequal; auto_star.
Tactic Notation "fequals" "*" :=
  fequals; auto_star.
Tactic Notation "pi_rewrite" "*" constr(E) :=
  pi_rewrite E; auto_star.
Tactic Notation "pi_rewrite" "*" constr(E) "in" hyp(H) :=
  pi_rewrite E in H; auto_star.

Tactic Notation "invert" "*" hyp(H) :=
  invert H; auto_star.
Tactic Notation "inverts" "*" hyp(H) :=
  inverts H; auto_star.
Tactic Notation "inverts" "*" hyp(E) "as" :=
  inverts E as; auto_star.
Tactic Notation "injects" "*" hyp(H) :=
  injects H; auto_star.
Tactic Notation "inversions" "*" hyp(H) :=
  inversions H; auto_star.

Tactic Notation "cases" "*" constr(E) "as" ident(H) :=
  cases E as H; auto_star.
Tactic Notation "cases" "*" constr(E) :=
  cases E; auto_star.
Tactic Notation "case_if" "*" :=
  case_if; auto_star.
Tactic Notation "case_ifs" "*" :=
  case_ifs; auto_star.
Tactic Notation "case_if" "*" "in" hyp(H) :=
  case_if in H; auto_star.
Tactic Notation "cases_if" "*" :=
  cases_if; auto_star.
Tactic Notation "cases_if" "*" "in" hyp(H) :=
  cases_if in H; auto_star.
 Tactic Notation "destruct_if" "*" :=
  destruct_if; auto_star.
Tactic Notation "destruct_if" "*" "in" hyp(H) :=
  destruct_if in H; auto_star.

Tactic Notation "cases'" "*" constr(E) "as" ident(H) :=
  cases' E as H; auto_star.
Tactic Notation "cases'" "*" constr(E) :=
  cases' E; auto_star.
Tactic Notation "cases_if'" "*" "as" ident(H) :=
  cases_if' as H; auto_star.
Tactic Notation "cases_if'" "*" :=
  cases_if'; auto_star.

Tactic Notation "decides_equality" "*" :=
  decides_equality; auto_star.

Tactic Notation "iff" "*" :=
  iff; auto_star.
Tactic Notation "iff" "*" simple_intropattern(I) :=
  iff I; auto_star.
Tactic Notation "splits" "*" :=
  splits; auto_star.
Tactic Notation "splits" "*" constr(N) :=
  splits N; auto_star.

Tactic Notation "destructs" "*" constr(T) :=
  destructs T; auto_star.
Tactic Notation "destructs" "*" constr(N) constr(T) :=
  destructs N T; auto_star.

Tactic Notation "branch" "*" constr(N) :=
  branch N; auto_star.
Tactic Notation "branch" "*" constr(K) "of" constr(N) :=
  branch K of N; auto_star.

Tactic Notation "branches" "*" constr(T) :=
  branches T; auto_star.
Tactic Notation "branches" "*" constr(N) constr(T) :=
  branches N T; auto_star.

Tactic Notation "exists" "*" :=
  ∃; auto_star.
Tactic Notation "exists" "*" constr(T₁) :=
  ∃ T₁; auto_star.
Tactic Notation "exists" "*" constr(T₁) constr(T₂) :=
  ∃ T₁ T₂; auto_star.
Tactic Notation "exists" "*" constr(T₁) constr(T₂) constr(T₃) :=
  ∃ T₁ T₂ T₃; auto_star.
Tactic Notation "exists" "*" constr(T₁) constr(T₂) constr(T₃) constr(T₄) :=
  ∃ T₁ T₂ T₃ T₄; auto_star.
Tactic Notation "exists" "*" constr(T₁) constr(T₂) constr(T₃) constr(T₄)
 constr(T₅) :=
  ∃ T₁ T₂ T₃ T₄ T₅; auto_star.
Tactic Notation "exists" "*" constr(T₁) constr(T₂) constr(T₃) constr(T₄)
 constr(T₅) constr(T₆) :=
  ∃ T₁ T₂ T₃ T₄ T₅ T₆; auto_star.

Tactic Notation "exists" "*" constr(T₁) "," constr(T₂) :=
  ∃ T₁ T₂; auto_star.
Tactic Notation "exists" "*" constr(T₁) "," constr(T₂) "," constr(T₃) :=
  ∃ T₁ T₂ T₃; auto_star.
Tactic Notation "exists" "*" constr(T₁) "," constr(T₂) "," constr(T₃) ","
  constr(T₄) :=
  ∃ T₁ T₂ T₃ T₄; auto_star.
Tactic Notation "exists" "*" constr(T₁) "," constr(T₂) "," constr(T₃) ","
 constr(T₄) "," constr(T₅) :=
  ∃ T₁ T₂ T₃ T₄ T₅; auto_star.
Tactic Notation "exists" "*" constr(T₁) "," constr(T₂) "," constr(T₃) ","
 constr(T₄) "," constr(T₅) ","  constr(T₆) :=
  ∃ T₁ T₂ T₃ T₄ T₅ T₆; auto_star.
```

# 증명 문맥을 정리하는 택틱
%%%
tag := "LibTactics-lab634"
file := "Tactics-to-Sort-Out-the-Proof-Context"
number := false
%%%

## 가설 숨기기
%%%
tag := "LibTactics-lab635"
number := false
%%%

```coq (links := 81)
(* 구현 *)

Definition ltac_something (P:Type) (e:P) := e.

Notation "'Something'" :=
  (@ltac_something _ _).

Lemma ltac_something_eq : ∀ (e:Type),
  e = (@ltac_something _ e).
Proof using. auto. Qed.

Lemma ltac_something_hide : ∀ (e:Type),
  e → (@ltac_something _ e).
Proof using. auto. Qed.

Lemma ltac_something_show : ∀ (e:Type),
  (@ltac_something _ e) → e.
Proof using. auto. Qed.
```

`hide_def` `x`와 `show_def` `x`로 정의 `x`의 본문을 숨기거나 보이게 할 수 있습니다.

```coq (links := 82)
Tactic Notation "hide_def" hyp(x) :=
  let x' := constr:(x) in
  let T := eval unfold x in x' in
  change T with (@ltac_something _ T) in x.

Tactic Notation "show_def" hyp(x) :=
  let x' := constr:(x) in
  let U := eval unfold x in x' in
  match U with @ltac_something _ ?T ⇒
    change U with T in x end.
```

`show_def`는 목표에서 `Something`을 펼칩니다

```coq (links := 83)
Tactic Notation "show_def" :=
  unfold ltac_something.
Tactic Notation "show_def" "in" hyp(H) :=
  unfold ltac_something in H.
Tactic Notation "show_def" "in" "*" :=
  unfold ltac_something in ×.
```

`hide_defs`와 `show_defs`는 모든 정의에 적용됩니다

```coq (links := 84)
Tactic Notation "hide_defs" :=
  repeat match goal with H := ?T ⊢ _ ⇒
    match T with
    | @ltac_something _ _ ⇒ fail 1
    | _ ⇒ change T with (@ltac_something _ T) in H
    end
  end.

Tactic Notation "show_defs" :=
  repeat match goal with H := (@ltac_something _ ?T) ⊢ _ ⇒
    change (@ltac_something _ T) with T in H end.
```

`hide_hyp` `H`는 `H`의 타입을 표기법 `Something`으로 바꾸고, `show_hyp` `H`는 그 가설의 타입을 다시 드러냅니다. 숨겨진 `H`의 타입은 `H`의 실제 타입과 여전히 변환 가능하다는 점에 유의하세요.

```coq (links := 85)
Tactic Notation "show_hyp" hyp(H) :=
  apply ltac_something_show in H.

Tactic Notation "hide_hyp" hyp(H) :=
  apply ltac_something_hide in H.
```

`hide_hyps`와 `show_hyps`로 `Prop` 타입의 모든 가설을 숨기거나 보이게 할 수 있습니다.

```coq (links := 86)
Tactic Notation "show_hyps" :=
  repeat match goal with
    H: @ltac_something _ _ ⊢ _ ⇒ show_hyp H end.

Tactic Notation "hide_hyps" :=
  repeat match goal with H: ?T ⊢ _ ⇒
    match type of T with
    | Prop ⇒
      match T with
      | @ltac_something _ _ ⇒ fail 2
      | _ ⇒ hide_hyp H
      end
    | _ ⇒ fail 1
    end
  end.
```

`hide` `H`와 `show` `H`는 `hide_hyp`와 `hide_def` 중에서, 그리고 `show_hyp`와 `show_def` 중에서 자동으로 골라 씁니다. 마찬가지로 `hide_all`과 `show_all`은 모든 것에 적용됩니다.

```coq (links := 87)
Tactic Notation "hide" hyp(H) :=
  first [hide_def H | hide_hyp H].

Tactic Notation "show" hyp(H) :=
  first [show_def H | show_hyp H].

Tactic Notation "hide_all" :=
  hide_hyps; hide_defs.

Tactic Notation "show_all" :=
  unfold ltac_something in ×.
```

`hide_term` `E`로 목표에서 항을 숨길 수 있습니다. 다시 드러내려면 `show_term`이나 `show_term` `E`를 씁니다. 가설을 지정하려면 `hide_term` `E` `in` `H`를 쓸 수 있습니다.

```coq (links := 88)
Tactic Notation "hide_term" constr(E) :=
  change E with (@ltac_something _ E).
Tactic Notation "show_term" constr(E) :=
  change (@ltac_something _ E) with E.
Tactic Notation "show_term" :=
  unfold ltac_something.

Tactic Notation "hide_term" constr(E) "in" hyp(H) :=
  change E with (@ltac_something _ E) in H.
Tactic Notation "show_term" constr(E) "in" hyp(H) :=
  change (@ltac_something _ E) with E in H.
Tactic Notation "show_term" "in" hyp(H) :=
  unfold ltac_something in H.
```

`show_unfold` `R`은 `R`의 정의를 펼치고 R 의 숨겨진 정의를 드러냅니다. --할 일: 테스트하고, 그냥 unfold 를 써서 구현할 것

```coq
    (* --할 일: "unfolds" 를 바꿀 것 *)

Tactic Notation "show_unfold" constr(R₁) :=
  unfold R₁; show_def.
Tactic Notation "show_unfold" constr(R₁) "," constr(R₂) :=
  unfold R₁, R₂; show_def.
```

## 가설 정렬하기
%%%
tag := "LibTactics-lab636"
number := false
%%%

`sort`는 모든 명제(Prop 타입의 가설)를 문맥의 맨 아래로 옮겨 문맥의 가설을 정리합니다.

```coq
Ltac sort_tactic :=
  try match goal with H: ?T ⊢ _ ⇒
  match type of T with Prop ⇒
    generalizes H; (try sort_tactic); intro
  end end.

Tactic Notation "sort" :=
  sort_tactic.
```

## 가설 지우기
%%%
tag := "LibTactics-lab637"
number := false
%%%

`clears` `X₁` `...` `XN`은 `clear`의 변형으로, 변수 `X₁`..`XN`과 함께 그 변수들에 의존하는 모든 가설도 지웁니다. `clear`와 달리 절대 실패하지 않습니다.

```coq
Tactic Notation "clears" ident(X₁) :=
  let rec doit _ :=
  match goal with
  | H:context[X₁] ⊢ _ ⇒ clear H; try (doit tt)
  | _ ⇒ clear X₁
  end in doit tt.
Tactic Notation "clears" ident(X₁) ident(X₂) :=
  clears X₁; clears X₂.
Tactic Notation "clears" ident(X₁) ident(X₂) ident(X₃) :=
  clears X₁; clears X₂; clears X₃.
Tactic Notation "clears" ident(X₁) ident(X₂) ident(X₃) ident(X₄) :=
  clears X₁; clears X₂; clears X₃; clears X₄.
Tactic Notation "clears" ident(X₁) ident(X₂) ident(X₃) ident(X₄)
 ident(X₅) :=
  clears X₁; clears X₂; clears X₃; clears X₄; clears X₅.
Tactic Notation "clears" ident(X₁) ident(X₂) ident(X₃) ident(X₄)
 ident(X₅) ident(X₆) :=
  clears X₁; clears X₂; clears X₃; clears X₄; clears X₅; clears X₆.
```

(인자 없는) `clears`는 문맥에서 쓰이지 않는 변수를 모두 지웁니다. 다시 말해 명제가 아니면서(즉 Prop 타입이 아니면서) 다른 가설에도 목표에도 나타나지 않는 변수를 모두 제거합니다.

```coq
  (* --할 일: clears_var 로 이름을 바꿀까? *)

Ltac clears_tactic :=
  match goal with H: ?T ⊢ _ ⇒
  match type of T with
  | Prop ⇒ generalizes H; (try clears_tactic); intro
  | ?TT ⇒ clear H; (try clears_tactic)
  | ?TT ⇒ generalizes H; (try clears_tactic); intro
  end end.

Tactic Notation "clears" :=
  clears_tactic.
```

`clears_all`은 문맥에서 지울 수 있는 가설을 모두 지웁니다. 목표에 언급된 가설만 남깁니다.

```coq (links := 89)
Ltac clears_or_generalizes_all_core :=
  repeat match goal with H: _ ⊢ _ ⇒
           first [ clear H | generalizes H] end.

Tactic Notation "clears_all" :=
  generalize ltac_mark;
  clears_or_generalizes_all_core;
  intro_until_mark.
```

`clears_but` `H₁` `H₂` `..` `HN`은 언급된 가설과 지울 수 없는 가설을 제외한 모든 가설을 지웁니다.

```coq (links := 90)
Ltac clears_but_core cont :=
  generalize ltac_mark;
  cont tt;
  clears_or_generalizes_all_core;
  intro_until_mark.

Tactic Notation "clears_but" :=
  clears_but_core ltac:(fun _ ⇒ idtac).
Tactic Notation "clears_but" ident(H₁) :=
  clears_but_core ltac:(fun _ ⇒ gen H₁).
Tactic Notation "clears_but" ident(H₁) ident(H₂) :=
  clears_but_core ltac:(fun _ ⇒ gen H₁ H₂).
Tactic Notation "clears_but" ident(H₁) ident(H₂) ident(H₃) :=
  clears_but_core ltac:(fun _ ⇒ gen H₁ H₂ H₃).
Tactic Notation "clears_but" ident(H₁) ident(H₂) ident(H₃) ident(H₄) :=
  clears_but_core ltac:(fun _ ⇒ gen H₁ H₂ H₃ H₄).
Tactic Notation "clears_but" ident(H₁) ident(H₂) ident(H₃) ident(H₄) ident(H₅) :=
  clears_but_core ltac:(fun _ ⇒ gen H₁ H₂ H₃ H₄ H₅).

Lemma demo_clears_all_and_clears_but :
  ∀ x y:nat, y < 2 → x = x → x ≥ 2 → x < 3 → True.
Proof using.
  introv M₁ M₂ M₃. dup 6.
  (* clears_all 은 모든 가설을 지웁니다. *)
  clears_all. auto.
  (* clears_but H 는 H 를 제외한 모든 것을 지웁니다 *)
  clears_but M₃. auto.
  clears_but y. auto.
  clears_but x. auto.
  clears_but M₂ M₃. auto.
  clears_but x y. auto.
Qed.
```

`clears_last`는 문맥의 마지막 가설을 지웁니다. `clears_last` `N`은 문맥의 마지막 `N`개 가설을 지웁니다.

```coq (links := 91)
Tactic Notation "clears_last" :=
  match goal with H: ?T ⊢ _ ⇒ clear H end.

Ltac clears_last_base N :=
  match number_to_nat N with
  | 0 ⇒ idtac
  | S ?p ⇒ clears_last; clears_last_base p
  end.

Tactic Notation "clears_last" constr(N) :=
  clears_last_base N.
```

# 개발용 택틱
%%%
tag := "LibTactics-lab638"
file := "Tactics-for-Development-Purposes"
number := false
%%%

## 하위 목표 건너뛰기
%%%
tag := "LibTactics-lab639"
number := false
%%%

SF 에는 `skip` 택틱의 대안 구현이 필요하지 않습니다.

`skip` 택틱은 언제든 현재 목표를 인정(admit)하는 데 쓸 수 있습니다. `admit`과 달리 증명을 `Qed` 대신 `Admitted`로 끝낼 필요가 없습니다. 그래서 `Qed`를 `Admitted`로, 또 그 반대로 매번 고쳐 써야 하는 수고를 덜어 줍니다.

`skip`의 구현은 공리 `False`에 기반합니다. 안전한 개발 환경을 얻으려면 그 공리의 진술에서 `False`를 `True`로 바꾸기만 하면 됩니다.

`Qed`가 받아들여지려면 다른 택틱이 도입한 존재 변수를 여전히 모두 인스턴스화해야 한다는 점에 유의하세요.

안전한 개발 환경을 얻으려면 `skip_axiom` `:` `True`로 바꾸세요

```coq (links := 92)
Axiom skip_axiom : False.

Ltac skip_with_axiom :=
  exfalso; apply skip_axiom.

Tactic Notation "skip" :=
  skip_with_axiom.
```

아래에 정의하는 택틱에서 `skip` 대신 전통적인 `admit`을 쓰려면, 다음 정의의 주석을 풀어 `skip`을 `admit`에 묶으세요.

```coq
(*
Tactic Notation "skip" :=
  admit.
*)
```

`demo`는 `admit`과 비슷하지만, admit 이 의도된 것임을 문서로 남긴다는 점이 다릅니다

```coq
Tactic Notation "demo" :=
  skip.
```

`admits` `H:` `T`는 `T` 타입이고 이름이 `H`인 가정을 현재 문맥에 추가하며, 그것이 참이라고 무조건 가정합니다. `admit:` `T`도 쓸 수 있는 문법입니다. H 는 도입 패턴일 수도 있다는 점에 유의하세요.

```coq
Tactic Notation "admits" simple_intropattern(I) ":" constr(T) :=
  asserts I: T; [ skip | ].
Tactic Notation "admits" ":" constr(T) :=
  let H := fresh "TEMP" in admits H: T.
Tactic Notation "admits" "~" ":" constr(T) :=
  admits: T; auto_tilde.
Tactic Notation "admits" "*" ":" constr(T) :=
  admits: T; auto_star.
```

`admit_cuts` `T`는 현재 목표를 그냥 `T`로 바꿉니다.

```coq
Tactic Notation "admit_cuts" constr(T) :=
  cuts: T; [ skip | ].
```

`admit_goal` `H`는 어떤 목표에든 적용됩니다. 현재 목표가 참이라고 그냥 가정합니다. 이 가정의 이름은 "H" 입니다. 귀납법이나 공귀납법에 의한 증명을 준비할 때 유용합니다. `admit_goal` 문법도 받아들입니다.

```coq
Tactic Notation "admit_goal" ident(H) :=
  match goal with ⊢ ?G ⇒ admits H: G end.

Tactic Notation "admit_goal" :=
  let IH := fresh "IH" in admit_goal IH.
```

`admit_rewrite` `T`는 `T`가 등식일 때 적용할 수 있습니다. 이 등식이 참이라고 무조건 가정하고, 그것으로 목표를 재작성합니다.

```coq
Tactic Notation "admit_rewrite" constr(T) :=
  let M := fresh "TEMP" in admits M: T; rewrite M; clear M.
```

`admit_rewrite` `T` `in` `H`는 `admit_rewrite`와 비슷하지만 가설 `H` 안에서 재작성한다는 점이 다릅니다.

```coq
Tactic Notation "admit_rewrite" constr(T) "in" hyp(H) :=
  let M := fresh "TEMP" in admits M: T; rewrite M in H; clear M.
```

`admit_rewrites_all` `T`는 `admit_rewrite`와 비슷하지만 모든 곳(목표와 모든 가설)에서 재작성한다는 점이 다릅니다.

```coq
Tactic Notation "admit_rewrite_all" constr(T) :=
  let M := fresh "TEMP" in admits M: T; rewrite_all M; clear M.
```

`forwards_nounfold_admit_sides_then` `E` `ltac:(fun` `K` `⇒` `..)`는 `forwards:` `E`와 비슷하지만, 결과 항을 `K`라는 이름으로 연속에 넘겨 주고, `E`를 인스턴스화하면서 생기는 곁가지 조건은 `skip` 택틱으로 모두 인정해 버립니다.

```coq (links := 93)
Inductive ltac_goal_to_discard := ltac_goal_to_discard_intro.

Ltac forwards_nounfold_admit_sides_then S cont :=
  let MARK := fresh "TEMP" in
  generalize ltac_goal_to_discard_intro;
  intro MARK;
  forwards_nounfold_then S ltac:(fun K ⇒
    clear MARK;
    cont K);
  match goal with
  | MARK: ltac_goal_to_discard ⊢ _ ⇒ skip
  | _ ⇒ idtac
  end.
```

# 표준 라이브러리와의 호환성
%%%
tag := "LibTactics-lab640"
file := "Compatibility-with-standard-library"
number := false
%%%

`Program` 모듈에는 현재 모듈과 충돌하는 정의가 들어 있습니다. `Program`을 직접 또는 간접적으로(예를 들어 `Setoid`나 `ZArith`를 통해) 임포트한다면, 최상위 명령 `Import` `LibTacticsCompatibility`로 호환성 정의를 임포트해야 합니다.

```coq (links := 94)
Module LibTacticsCompatibility.
  Tactic Notation "apply" "*" constr(H) :=
    sapply H; auto_star.
  Tactic Notation "subst" "*" :=
    subst; auto_star.
End LibTacticsCompatibility.

Open Scope nat_scope.


(* 2026-08-24 09:57 *)
```

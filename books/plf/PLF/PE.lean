import VersoManual
import SFVerso
import PLF.PE.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "PE: 부분 평가" =>
%%%
tag := "PE"
file := "PE"
number := false
%%%

```coq
(* 이 장은 Chung-chieh Shan 이 쓰고 관리합니다 *)
```

{ref "Equiv"}[Equiv] 장에서는 프로그램 변환의 한 예로 상수 접기를 소개하고, 상수 접기가 프로그램의 의미를 보존한다는 것을 증명했습니다. 상수 접기는 `ANum` 식처럼 드러나 있는 상수를 대상으로 동작합니다. 예를 들어 명령 `Y` `:=` `3` `+` `1`을 명령 `Y` `:=` `4`로 단순화합니다. 하지만 이미 알고 있는 상수를 데이터 흐름을 따라 전파하지는 않습니다. 예를 들어 순차

```coq
X := 3; Y := X + 1
```

을

```coq
X := 3; Y := 4
```

로 단순화하지 못하는데, `Y`에 이를 즈음에는 `X`가 `3`이라는 사실을 잊어버리기 때문입니다.

자연스럽게 상수 접기를 개선해서, 알고 있는 상수를 전파하고 그 상수를 이용해 프로그램을 단순화하도록 만들고 싶어집니다. 이렇게 하는 것이 _부분 평가(partial evaluation)_의 초보적인 형태입니다. 앞으로 보겠지만 부분 평가라는 이름이 붙은 까닭은, 이것이 프로그램을 실행하는 것과 비슷하되 프로그램 입력의 일부만 알려져 있으므로 프로그램의 일부만 평가할 수 있기 때문입니다. 예를 들어 `Y`의 초깃값을 모르는 상태에서는 프로그램

```coq
X := 3; Y := (X + 1) - Y
```

를

```coq
X := 3; Y := 4 - Y
```

로 단순화하는 데 그칠 수밖에 없습니다.

```coq (links := 1)
From PLF Require Import Maps.
From Stdlib Require Import Bool.
From Stdlib Require Import Arith.
From Stdlib Require Import EqNat.
From Stdlib Require Import PeanoNat. Import Nat.
From Stdlib Require Import Lia.
From Stdlib Require Import FunctionalExtensionality.
From Stdlib Require Import List.
Import ListNotations.

Set Warnings "-parsing".
From PLF Require Import Smallstep.
From PLF Require Import Imp.
```

# 상수 접기의 일반화
%%%
tag := "PE-lab540"
file := "Generalizing-Constant-Folding"
number := false
%%%

부분 평가의 출발점은 상태에 대한 부분적인 지식을 표현하는 것입니다. 예를 들어 위의 두 대입 사이에서 부분 평가기는 `X`가 `3`이라는 것만 알고, 다른 변수에 대해서는 아무것도 모를 수 있습니다.

## 부분 상태
%%%
tag := "PE-lab541"
number := false
%%%

개념적으로는 이러한 부분 상태를 `string` `→` `option` `nat` 타입으로 생각할 수 있습니다(구체적인 완전한 상태의 타입 `string` `→` `nat`과 대비됩니다). 그런데 부분 상태에서 개별 변수의 값을 조회하고 갱신하는 것 외에도, 조건에 따른 제어 흐름을 처리하려면 두 부분 상태를 비교해서 서로 다른지, 다르다면 어디가 다른지 알아내고 싶을 수도 있습니다. 임의의 두 함수를 이런 식으로 비교하는 것은 불가능하므로, 부분 상태를 좀 더 구체적인 형식, 즉 `string` `×` `nat` 쌍의 리스트로 표현합니다.

```coq (links := 2)
Definition pe_state := list (string × nat).
```

발상은 이렇습니다. (`string` 타입의) 변수는 그 변수의 현재 `nat` 값을 알고 있을 때 그리고 그때에만 리스트에 나타납니다. 따라서 `pe_lookup` 함수가 이 구체적인 표현을 해석합니다. (같은 변수가 리스트에 여러 번 나타나면 첫 번째 것이 우선하지만, 우리가 정의할 부분 평가기는 그런 `pe_state`를 결코 만들지 않을 것입니다.)

```coq (links := 3)
Fixpoint pe_lookup (pe_st : pe_state) (V:string) : option nat :=
  match pe_st with
  | [] ⇒ None
  | (V',n')::pe_st ⇒ if String.eqb V V' then Some n'
                      else pe_lookup pe_st V
  end.
```

예를 들어 `empty_pe_state`는 모든 변수에 대해 아무것도 모르는 상태, 즉 모든 식별자를 `None`으로 대응시키는 함수를 나타냅니다.

```coq (links := 4)
Definition empty_pe_state : pe_state := [].
```

더 일반적으로, `pe_state`를 나타내는 `list`에 어떤 식별자가 들어 있지 않다면 그 `pe_state`는 그 식별자를 반드시 `None`으로 대응시킵니다. 이 사실을 증명하기 전에, 먼저 `string`의 동등성을 다루는 추론에 유용한 택틱을 하나 정의합니다. 택틱

```coq
compare V V'
```

는 `String.eqb` `V` `V'`에 대한 경우 분석으로 추론한다는 뜻입니다. `V` `=` `V'`인 경우에는 이 택틱이 모든 곳에서 `V'`를 `V`로 치환합니다.

```coq (links := 5)
Tactic Notation "compare" ident(i) ident(j) :=
  let H := fresh "Heq" i j in
  destruct (String.eqb_spec i j) as [H|H];
  [ subst j | ].

Theorem pe_domain: ∀ pe_st V n,
  pe_lookup pe_st V = Some n →
  In V (map (@fst _ _) pe_st).
Proof. intros pe_st V n H. induction pe_st as [| [V' n'] pe_st].
  - (*  *) inversion H.
  - (* :: *) simpl in H. simpl. compare V V'; auto. Qed.
```

앞으로 표준 라이브러리의 `In` 성질을 많이 사용할 것입니다. 이것은 `Logic.v`에도 정의되어 있습니다.

```coq
Print In.
(* ===> Fixpoint In {A:Type} (a: A) (l:list A) : Prop :=
           match l with
           |  => False
           | b :: m => b = a \/ In a m
            end
        : forall A : Type, A -> list A -> Prop *)
```

이미 만나 본 `In`에 관한 여러 보조정리 외에, (표준 라이브러리에서 가져온) 다음 보조정리도 유용할 것입니다.

```coq (links := 6)
Check filter_In.
(* ===> filter_In : forall (A : Type) (f : A -> bool) (x : A) (l : list A),
            In x (filter f l) <-> In x l /\ f x = true  *)
```

타입 `A`에 원소들의 동등성을 검사하는 연산자 `eqb`가 있다면, `In` `a` `l`이 성립하는지 검사하는 불리언 `inb` `eqb` `a` `l`을 계산할 수 있습니다.

```coq (links := 7)
Fixpoint inb {A : Type} (eqb : A → A → bool) (a : A) (l : list A) :=
  match l with
  | [] ⇒ false
  | a'::l' ⇒ eqb a a' || inb eqb a l'
  end.
```

`reflect` 성질을 이용하면 `inb`와 `In`을 쉽게 관련지을 수 있습니다.

```coq (links := 8)
Lemma inbP : ∀ A : Type, ∀ eqb : A→A→bool,
  (∀ a₁ a₂, reflect (a₁ = a₂) (eqb a₁ a₂)) →
  ∀ a l, reflect (In a l) (inb eqb a l).
Proof.
  intros A eqb beqP a l.
  induction l as [|a' l' IH].
  - constructor. intros [].
  - simpl. destruct (beqP a a').
    + subst. constructor. left. reflexivity.
    + simpl. destruct IH; constructor.
      × right. trivial.
      × intros [H₁ | H₂]; congruence.
Qed.
```

## 산술식
%%%
tag := "PE-lab542"
number := false
%%%

`aexp`의 부분 평가는 간단합니다. 기본적으로 상수 접기 `fold_constants_aexp`와 같은데, 다만 부분 상태가 변수의 현재 값을 알려 줄 때가 있어서 그때는 변수를 상수 식으로 바꿀 수 있다는 점만 다릅니다.

```coq (links := 9)
Fixpoint pe_aexp (pe_st : pe_state) (a : aexp) : aexp :=
  match a with
  | ANum n ⇒ ANum n
  | AId i ⇒ match pe_lookup pe_st i with (* <----- 새로 추가 *)
             | Some n ⇒ ANum n
             | None ⇒ AId i
             end
  | <{ a₁ + a₂ }> ⇒
      match (pe_aexp pe_st a₁, pe_aexp pe_st a₂) with
      | (ANum n₁, ANum n₂) ⇒ ANum (n₁ + n₂)
      | (a₁', a₂') ⇒ <{ a₁' + a₂' }>
      end
  | <{ a₁ - a₂ }> ⇒
      match (pe_aexp pe_st a₁, pe_aexp pe_st a₂) with
      | (ANum n₁, ANum n₂) ⇒ ANum (n₁ - n₂)
      | (a₁', a₂') ⇒ <{ a₁' - a₂' }>
      end
  | <{ a₁ × a₂ }> ⇒
      match (pe_aexp pe_st a₁, pe_aexp pe_st a₂) with
      | (ANum n₁, ANum n₂) ⇒ ANum (n₁ × n₂)
      | (a₁', a₂') ⇒ <{ a₁' × a₂' }>
      end
  end.
```

이 부분 평가기는 상수를 접지만 덧셈의 결합 법칙은 적용하지 않습니다.

```coq (links := 10)
Example test_pe_aexp1:
  pe_aexp [(X,3)] <{X + 1 + Y}>
  = <{4 + Y}>.
Proof. reflexivity. Qed.

Example text_pe_aexp2:
  pe_aexp [(Y,3)] <{X + 1 + Y}>
  = <{X + 1 + 3}>.
Proof. reflexivity. Qed.
```

그러면 `pe_aexp`는 어떤 의미에서 올바를까요? `pe_aexp`의 정확성을 다음과 같이 정의하는 것이 합리적입니다. 완전한 상태 `st:state`가 부분 상태 `pe_st:pe_state`와 _일관될_ 때마다(다시 말해 `pe_st`가 값을 지정하는 모든 변수에 `st`도 같은 값을 지정할 때마다), `st`에서 `a`를 평가한 결과와 `pe_aexp` `pe_st` `a`를 평가한 결과가 같다는 것입니다. 이 진술은 실제로 참입니다.

```coq (links := 11)
Definition pe_consistent (st:state) (pe_st:pe_state) :=
  ∀ V n, Some n = pe_lookup pe_st V → st V = n.

Theorem pe_aexp_correct_weak: ∀ st pe_st, pe_consistent st pe_st →
  ∀ a, aeval st a = aeval st (pe_aexp pe_st a).
Proof. unfold pe_consistent. intros st pe_st H a.
  induction a; simpl;
    try reflexivity;
    try (destruct (pe_aexp pe_st a₁);
         destruct (pe_aexp pe_st a₂);
         rewrite IHa1; rewrite IHa2; reflexivity).
  (* fold_constants_aexp_sound 와 비교하면,
     흥미로운 경우는 AId 하나뿐입니다 *)
  - (* AId *)
    remember (pe_lookup pe_st x) as l. destruct l.
    + (* Some *) rewrite H with (n:=n) by apply Heql. reflexivity.
    + (* None *) reflexivity.
Qed.
```

그런데 곧 부분 평가기가 대입을 제거하도록 만들고 싶어질 것입니다. 예를 들어 `X`에 대한 대입을 끝까지 미룸으로써

```coq
X := 3; Y := X - Y; X := 4
```

를 그냥

```coq
Y := 3 - Y; X := 4
```

로 단순화하려고 합니다. 이렇게 단순화하려면

```coq
pe_aexp [(X,3)] (X - Y)
```

를 부분 평가한 결과가 원래 식 `X` `-` `Y`가 _아니라_ `3` `-` `Y`와 같아야 합니다. 출력 식 `3` `-` `Y`와 `X` `-` `Y`가 둘 다 방금 증명한 정확성 기준을 만족하기는 하지만, 그렇다고

```coq
X := 3; Y := X - Y; X := 4
```

를

```coq
Y := X - Y; X := 4
```

로 변환하는 것은 비효율적일 뿐 아니라 틀린 변환입니다. 사실 `pe_aexp` `pe_st` `a` `=` `a`로 정의해 버리기만 해도 정리 `pe_aexp_correct_weak`는 이미 자명하게 성립할 것입니다.

대신 우리는 `pe_aexp`가 더 강한 의미에서 올바르다는 것을 증명하고자 합니다. 부분 평가로 만들어진 식을 평가하는 것(`aeval` `st` `(pe_aexp` `pe_st` `a)`)이 완전한 상태 `st` 중에서 부분 상태 `pe_st`에 이미 지정된 부분에 의존해서는 안 된다는 것입니다. 더 정확히 말하기 위해 `st`를 `pe_st`의 내용으로 갱신하는 함수 `pe_override`를 정의합시다. 다시 말해 `pe_override`는 `pe_st`에 나열된 대입들을 `st` 위에서 수행합니다.

```coq (links := 12)
Fixpoint pe_update (st:state) (pe_st:pe_state) : state :=
  match pe_st with
  | [] ⇒ st
  | (V,n)::pe_st ⇒ t_update (pe_update st pe_st) V n
  end.

Example test_pe_update:
  pe_update (Y !-> 1) [(X,3);(Z,2)]
  = (X !-> 3 ; Z !-> 2 ; Y !-> 1).
Proof. reflexivity. Qed.
```

`pe_update`는 `pe_state`를 나타내는 구체적인 `list`를 대상으로 동작하지만, 그 동작은 전적으로 `pe_state`에 대한 `pe_lookup`의 해석에 따라 정해집니다.

```coq (links := 13)
(* eqb_neq 에서 바로 얻을 수 있는 편리한 결과 *)
Theorem false_eqb_string : ∀ x y : string,
   x ≠ y → String.eqb x y = false.
Proof.
  intros x y. rewrite String.eqb_neq.
  intros H. apply H. Qed.

Theorem pe_update_correct: ∀ st pe_st V₀,
  pe_update st pe_st V₀ =
  match pe_lookup pe_st V₀ with
  | Some n ⇒ n
  | None ⇒ st V₀
  end.
Proof. intros. induction pe_st as [| [V n] pe_st]. reflexivity.
  simpl in ×. unfold t_update.
  compare V₀ V; auto. rewrite String.eqb_refl; auto. rewrite false_eqb_string; auto. Qed.
```

`pe_consistent`와 `pe_update`는 두 가지 방식으로 관련지을 수 있습니다. 첫째, 상태를 부분 상태로 덮어쓰면 항상 그 부분 상태와 일관된 상태가 됩니다. 둘째, 상태가 이미 부분 상태와 일관되어 있다면 그 상태를 부분 상태로 덮어써도 같은 상태가 됩니다.

```coq (links := 14)
Theorem pe_update_consistent: ∀ st pe_st,
  pe_consistent (pe_update st pe_st) pe_st.
Proof. intros st pe_st V n H. rewrite pe_update_correct.
  destruct (pe_lookup pe_st V); inversion H. reflexivity. Qed.

Theorem pe_consistent_update: ∀ st pe_st,
  pe_consistent st pe_st → ∀ V, st V = pe_update st pe_st V.
Proof. intros st pe_st H V. rewrite pe_update_correct.
  remember (pe_lookup pe_st V) as l. destruct l; auto. Qed.
```

이제 `pe_aexp`가 더 강한 의미에서 올바르다는 것을 진술하고 증명할 수 있습니다. 이 성질은 부분 평가기의 나머지 부분을 정의하는 데 도움이 될 것입니다.

직관적으로 말하면, 부분 평가를 이용해 프로그램을 실행하는 것은 두 단계로 이루어진 과정입니다. 첫 번째인 _정적_ 단계에서는 주어진 프로그램을 어떤 부분 상태에 대해 부분 평가하여 _잔여(residual)_ 프로그램을 얻습니다. 두 번째인 _동적_ 단계에서는 잔여 프로그램을 상태의 나머지 부분에 대해 평가합니다. 이 동적 상태는 정적 (부분) 상태에서 알려지지 않은 변수들의 값을 제공합니다. 따라서 잔여 프로그램은 부분 상태에 나열된 대입들을 원래 프로그램 _앞에 덧붙인_ 것과 동치여야 합니다.

```coq (links := 15)
Theorem pe_aexp_correct: ∀ (pe_st:pe_state) (a:aexp) (st:state),
  aeval (pe_update st pe_st) a = aeval st (pe_aexp pe_st a).
Proof.
  intros pe_st a st.
  induction a; simpl;
    try reflexivity;
    try (destruct (pe_aexp pe_st a₁);
         destruct (pe_aexp pe_st a₂);
         rewrite IHa1; rewrite IHa2; reflexivity).
  (* fold_constants_aexp_sound 와 비교하면, 흥미로운
     경우는 AId 하나뿐입니다. *)
  rewrite pe_update_correct. destruct (pe_lookup pe_st x); reflexivity.
Qed.
```

## 불리언 식
%%%
tag := "PE-lab543"
number := false
%%%

불리언 식의 부분 평가도 비슷합니다. (사실 우리 언어에는 불리언 변수가 없으므로, 불리언 식의 상수 접기와 완전히 같은 방식입니다.)

```coq (links := 16)
Fixpoint pe_bexp (pe_st : pe_state) (b : bexp) : bexp :=
  match b with
  | <{ true }>        ⇒ <{ true }>
  | <{ false }>      ⇒ <{ false }>
  | <{ a₁ = a₂ }> ⇒
      match (pe_aexp pe_st a₁, pe_aexp pe_st a₂) with
      | (ANum n₁, ANum n₂) ⇒ if n₁ =? n₂ then <{ true }> else <{ false }>
      | (a₁', a₂') ⇒ <{ a₁' = a₂' }>
      end
  | <{ a₁ ≠ a₂ }> ⇒
      match (pe_aexp pe_st a₁, pe_aexp pe_st a₂) with
      | (ANum n₁, ANum n₂) ⇒ if negb (n₁ =? n₂) then <{ true }> else <{ false }>
      | (a₁', a₂') ⇒ <{ a₁' ≠ a₂' }>
      end
  | <{ a₁ ≤ a₂ }> ⇒
      match (pe_aexp pe_st a₁, pe_aexp pe_st a₂) with
      | (ANum n₁, ANum n₂) ⇒ if n₁ <=? n₂ then <{ true }> else <{ false }>
      | (a₁', a₂') ⇒ <{ a₁' ≤ a₂' }>
      end
  | <{ a₁ > a₂ }> ⇒
      match (pe_aexp pe_st a₁, pe_aexp pe_st a₂) with
      | (ANum n₁, ANum n₂) ⇒ if n₁ <=? n₂ then <{ false }> else <{ true }>
      | (a₁', a₂') ⇒ <{ a₁' > a₂' }>
      end
  | <{ ¬ b₁ }> ⇒
      match (pe_bexp pe_st b₁) with
      | <{ true }> ⇒ <{ false }>
      | <{ false }> ⇒ <{ true }>
      | b₁' ⇒ <{ ¬ b₁' }>
      end
  | <{ b₁ && b₂ }> ⇒
      match (pe_bexp pe_st b₁, pe_bexp pe_st b₂) with
      | (<{ true }>, <{ true }>) ⇒ <{ true }>
      | (<{ true }>, <{ false }>) ⇒ <{ false }>
      | (<{ false }>, <{ true }>) ⇒ <{ false }>
      | (<{ false }>, <{ false }>) ⇒ <{ false }>
      | (b₁', b₂') ⇒ <{ b₁' && b₂' }>
      end
  end.

Example test_pe_bexp1:
  pe_bexp [(X,3)] <{¬(X ≤ 3)}>
  = <{ false }>.
Proof. reflexivity. Qed.

Example test_pe_bexp2: ∀ b:bexp,
  b = <{ ¬(X ≤ (X + 1)) }> →
  pe_bexp [] b = b.
Proof. intros b H. rewrite → H. reflexivity. Qed.
```

`pe_bexp`의 정확성은 위에서 본 `pe_aexp`의 정확성과 비슷합니다.

```coq (links := 17)
Theorem pe_bexp_correct: ∀ (pe_st:pe_state) (b:bexp) (st:state),
  beval (pe_update st pe_st) b = beval st (pe_bexp pe_st b).
Proof.
  intros pe_st b st.
  induction b; simpl;
    try reflexivity;
    try (remember (pe_aexp pe_st a₁) as a₁';
         remember (pe_aexp pe_st a₂) as a₂';
         assert (H₁: aeval (pe_update st pe_st) a₁ = aeval st a₁');
         assert (H₂: aeval (pe_update st pe_st) a₂ = aeval st a₂');
           try (subst; apply pe_aexp_correct);
         destruct a₁'; destruct a₂'; rewrite H₁; rewrite H₂;
         simpl; try destruct (n =? n₀);
         try destruct (n <=? n₀); reflexivity);
    try (destruct (pe_bexp pe_st b); rewrite IHb; reflexivity);
    try (destruct (pe_bexp pe_st b₁);
         destruct (pe_bexp pe_st b₂);
         rewrite IHb1; rewrite IHb2; reflexivity).
Qed.
```

# 루프가 없는 명령의 부분 평가
%%%
tag := "PE-lab544"
file := "Partial-Evaluation-of-Commands-Without-Loops"
number := false
%%%

명령의 부분 평가는 어떨까요? 부분 평가와 완전한 평가 사이의 유사성은 여기서도 이어집니다. 명령의 완전한 평가가 초기 상태를 최종 상태로 바꾸듯이, 명령의 부분 평가는 초기 부분 상태를 최종 부분 상태로 바꿉니다. 차이점은 상태가 부분적이기 때문에 명령의 일부를 정적 단계에서 실행하지 못할 수도 있다는 것입니다. 따라서 앞에서 `pe_aexp`가 잔여 `aexp`를 반환하고 `pe_bexp`가 잔여 `bexp`를 반환한 것처럼, 명령을 부분 평가하면 잔여 명령이 나옵니다.

우리의 부분 평가기가 완전한 평가기와 닮은 점이 또 하나 있는데, 모든 명령에 대해 종료하지는 않는다는 것입니다. 모든 명령에 대해 종료하는 부분 평가기를 만드는 것은 어렵지 않습니다. 어려운 것은 모든 명령에 대해 종료하면서도 루프 펼치기 같은 원하는 최적화를 자동으로 수행하는 부분 평가기를 만드는 일입니다. 정적 정보와 동적 정보의 구분이 더 잘 드러나도록 원본 프로그램을 달리 작성하면, 부분 평가기를 잘 구슬려서 더 자주 종료하고 더 많은 최적화를 수행하게 만들 수 있는 경우가 많습니다. 이렇게 구슬리는 기술을 _바인딩 시간 개선(binding-time improvement)_이라고 합니다. 변수의 바인딩 시간은 그 변수의 값이 언제 알려지는지, 즉 "정적"인지 "동적"인지를 말해 줍니다.

어쨌든 지금은 우리의 부분 평가기가 원본 명령과 초기 부분 상태로부터 잔여 명령과 최종 부분 상태로 가는 전함수가 아니라는 사실을 그냥 받아들이기로 합니다. 이러한 비종료를 모델링하기 위해, 명령의 완전한 평가에서와 마찬가지로 귀납적으로 정의된 관계를 사용합니다.

```coq
c₁ / st ==> c₁' / st'
```

라고 쓰면 초기 부분 상태 `st`에서 원본 명령 `c₁`을 부분 평가하여 잔여 명령 `c₁'`, 최종 부분 상태 `st'`를 얻는다는 뜻입니다. 예를 들어

```coq
[] / (X := 3 ; Y := Z × (X + X)) ==> (Y := Z × 6) / [(X,3)]
```

같은 것이 성립하기를 원합니다. `X`에 대한 대입은 잔여 명령이 아니라 최종 부분 상태에 나타납니다.

(`st` `=[` `c₁` `]=>` `c₁'` `/` `st'`처럼 쓰면 [Imp](../lf/Imp/)에서 쓰는 표기법에 더 가까울 것입니다. 아마 이렇게 바꿔야 할지도 모르겠습니다!)

## 대입
%%%
tag := "PE-lab545"
number := false
%%%

먼저 대입을 어떻게 부분 평가할지 생각해 봅시다. 위 원본 프로그램의 두 대입은 서로 다르게 다루어야 합니다. 첫 번째 대입 `X` `:=` `3`은 _정적_입니다. 오른쪽이 상수이므로(더 일반적으로는 상수로 단순화되므로), 부분 상태에서 `X`를 `3`으로 갱신하고 잔여 코드는 만들지 않아야 합니다. (실제로는 잔여 `skip`을 만듭니다.) 두 번째 대입 `Y` `:=` `Z` `×` `(X` `+` `X)`는 _동적_입니다. 오른쪽이 상수로 단순화되지 않으므로, 이 대입은 잔여 코드에 남겨 두고 부분 상태에 `Y`가 있다면 제거해야 합니다. 이 두 경우를 구현하기 위해 함수 `pe_add`와 `pe_remove`를 정의합니다. 앞의 `pe_update`처럼 이 함수들도 `pe_state`를 나타내는 구체적인 `list`를 대상으로 동작하지만, 정리 `pe_add_correct`와 `pe_remove_correct`는 이 함수들의 동작을 `pe_state`에 대한 `pe_lookup`의 해석으로 명세합니다.

```coq (links := 18)
Fixpoint pe_remove (pe_st:pe_state) (V:string) : pe_state :=
  match pe_st with
  | [] ⇒ []
  | (V',n')::pe_st ⇒ if String.eqb V V' then pe_remove pe_st V
                      else (V',n') :: pe_remove pe_st V
  end.

Theorem pe_remove_correct: ∀ pe_st V V₀,
  pe_lookup (pe_remove pe_st V) V₀
  = if String.eqb V V₀ then None else pe_lookup pe_st V₀.
Proof. intros pe_st V V₀. induction pe_st as [| [V' n'] pe_st].
  - (*  *) destruct (String.eqb V V₀); reflexivity.
  - (* :: *) simpl. compare V V'.
    + (* 같음 *) rewrite IHpe_st.
      destruct (String.eqb_spec V V₀). reflexivity.
      rewrite false_eqb_string; auto.
    + (* 같지 않음 *) simpl. compare V₀ V'.
      × (* 같음 *) rewrite false_eqb_string; auto.
      × (* 같지 않음 *) rewrite IHpe_st. reflexivity.
Qed.

Definition pe_add (pe_st:pe_state) (V:string) (n:nat) : pe_state :=
  (V,n) :: pe_remove pe_st V.

Theorem pe_add_correct: ∀ pe_st V n V₀,
  pe_lookup (pe_add pe_st V n) V₀
  = if String.eqb V V₀ then Some n else pe_lookup pe_st V₀.
Proof. intros pe_st V n V₀. unfold pe_add. simpl.
  compare V V₀.
  - (* 같음 *) rewrite String.eqb_refl; auto.
  - (* 같지 않음 *) rewrite pe_remove_correct.
    repeat rewrite false_eqb_string; auto.
Qed.
```

아래 두 정리는 각각 우리의 부분 평가기가 동적 대입과 정적 대입을 올바르게 다룬다는 것을 보이는 데 사용합니다.

```coq (links := 19)
Theorem pe_update_update_remove: ∀ st pe_st V n,
  t_update (pe_update st pe_st) V n =
  pe_update (t_update st V n) (pe_remove pe_st V).
Proof. intros st pe_st V n. apply functional_extensionality.
  intros V₀. unfold t_update. rewrite !pe_update_correct.
  rewrite pe_remove_correct. destruct (String.eqb V V₀); reflexivity.
  Qed.

Theorem pe_update_update_add: ∀ st pe_st V n,
  t_update (pe_update st pe_st) V n =
  pe_update st (pe_add pe_st V n).
Proof. intros st pe_st V n. apply functional_extensionality. intros V₀.
  unfold t_update. rewrite !pe_update_correct. rewrite pe_add_correct.
  destruct (String.eqb V V₀); reflexivity. Qed.
```

## 조건문
%%%
tag := "PE-lab546"
number := false
%%%

대입보다 부분 평가하기 까다로운 것은 조건문 `if` `b₁` `then` `c₁` `else` `c₂` `end`입니다. `b₁`이 `BTrue`나 `BFalse`로 단순화된다면 쉽습니다. 어느 분기를 택할지 알고 있으니 그 분기를 택하면 됩니다. `b₁`이 상수로 단순화되지 않는다면 두 분기를 모두 택해야 하는데, 최종 부분 상태가 두 분기에서 서로 다를 수 있습니다!

다음 프로그램이 이 어려움을 보여 줍니다.

```coq
X := 3;
if Y ≤ 4 then
    Y := 4;
    if X ≤ Y then Y := 999 else skip end
else skip end
```

초기 부분 상태가 비어 있다고 합시다. `Y`와 `4`의 대소 관계를 정적으로는 알 수 없으므로 (바깥쪽) 조건문의 두 분기를 모두 부분 평가해야 합니다. `then` 분기에서는 `Y`가 `4`로 설정된다는 것을 알고, 그 지식을 이용해 코드를 어느 정도 단순화할 수도 있습니다. `else` 분기에서는 마지막에 가서도 `Y`의 정확한 값을 여전히 모릅니다. 최종 부분 상태와 잔여 프로그램은 무엇이 되어야 할까요?

이런 동적 조건문을 처리하는 한 가지 방법은 두 분기의 최종 부분 상태의 교집합을 취하는 것입니다. 이 예에서는 `(Y,4),(X,3)`과 `(X,3)`의 교집합을 취하므로 전체 최종 부분 상태는 `(X,3)`이 됩니다. `Y`가 `4`라는 사실을 잊어버린 것을 보상하기 위해 `then` 분기 끝에 대입 `Y` `:=` `4`를 덧붙여야 합니다. 그래서 잔여 프로그램은 대략

```coq
skip;
if Y ≤ 4 then
    skip;
    skip;
    Y := 4
else skip end
```

와 같은 모양이 됩니다. 이 경우를 Rocq로 프로그래밍하려면 보조 함수가 몇 개 필요합니다. 두 `pe_state`의 교집합을 계산하고, 그 차이를 대입의 순차로 바꾸어야 합니다.

먼저 두 `pe_state`가 주어진 변수에서 서로 어긋나는지 계산하는 방법을 보입니다. 정리 `pe_disagree_domain`에서는 두 `pe_state`가 둘 중 적어도 하나에 나타나는 변수에서만 어긋날 수 있다는 것을 증명합니다.

```coq (links := 20)
Definition pe_disagree_at (pe_st₁ pe_st₂ : pe_state) (V:string) : bool :=
  match pe_lookup pe_st₁ V, pe_lookup pe_st₂ V with
  | Some x, Some y ⇒ negb (x =? y)
  | None, None ⇒ false
  | _, _ ⇒ true
  end.

Theorem pe_disagree_domain: ∀ (pe_st₁ pe_st₂ : pe_state) (V:string),
  true = pe_disagree_at pe_st₁ pe_st₂ V →
  In V (map (@fst _ _) pe_st₁ ++ map (@fst _ _) pe_st₂).
Proof. unfold pe_disagree_at. intros pe_st₁ pe_st₂ V H.
  apply in_app_iff.
  remember (pe_lookup pe_st₁ V) as lookup1.
  destruct lookup1 as [n₁|]. left. apply pe_domain with n₁. auto.
  remember (pe_lookup pe_st₂ V) as lookup2.
  destruct lookup2 as [n₂|]. right. apply pe_domain with n₂. auto.
  inversion H. Qed.
```

주어진 두 `pe_state`가 어긋나는 변수들을 나열하는 함수 `pe_compare`를 정의합니다. 정리 `pe_compare_correct`에 따르면 이 리스트는 정확합니다. 즉 어떤 변수가 리스트에 나타나는 것은 주어진 두 `pe_state`가 그 변수에서 어긋날 때 그리고 그때에만입니다. 또한 `pe_unique` 함수를 사용해 리스트에서 중복을 없앱니다.

```coq (links := 21)
Fixpoint pe_unique (l : list string) : list string :=
  match l with
  | [] ⇒ []
  | x::l ⇒
      x :: filter (fun y ⇒ if String.eqb x y then false else true) (pe_unique l)
  end.

Theorem pe_unique_correct: ∀ l x,
  In x l ↔ In x (pe_unique l).
Proof. intros l x. induction l as [| h t]. reflexivity.
  simpl in ×. split.
  - (* -> *)
    intros. inversion H; clear H.
      left. assumption.
      destruct (String.eqb_spec h x).
         left. assumption.
         right. apply filter_In. split.
           apply IHt. assumption.
           rewrite false_eqb_string; auto.
  - (* <- *)
    intros. inversion H; clear H.
       left. assumption.
       apply filter_In in H₀. inversion H₀. right. apply IHt. assumption.
Qed.

Definition pe_compare (pe_st₁ pe_st₂ : pe_state) : list string :=
  pe_unique (filter (pe_disagree_at pe_st₁ pe_st₂)
    (map (@fst _ _) pe_st₁ ++ map (@fst _ _) pe_st₂)).

Theorem pe_compare_correct: ∀ pe_st₁ pe_st₂ V,
  pe_lookup pe_st₁ V = pe_lookup pe_st₂ V ↔
  ¬ In V (pe_compare pe_st₁ pe_st₂).
Proof. intros pe_st₁ pe_st₂ V.
  unfold pe_compare. rewrite <- pe_unique_correct. rewrite filter_In.
  split; intros Heq.
  - (* -> *)
    intro. destruct H. unfold pe_disagree_at in H₀. rewrite Heq in H₀.
    destruct (pe_lookup pe_st₂ V).
    rewrite → eqb_refl in H₀. inversion H₀.
    inversion H₀.
  - (* <- *)
    assert (Hagree: pe_disagree_at pe_st₁ pe_st₂ V = false).
    { (* 단언의 증명 *)
      remember (pe_disagree_at pe_st₁ pe_st₂ V) as disagree.
      destruct disagree; [| reflexivity].
      apply  pe_disagree_domain in Heqdisagree.
      exfalso. apply Heq. split. assumption. reflexivity. }
    unfold pe_disagree_at in Hagree.
    destruct (pe_lookup pe_st₁ V) as [n₁|];
    destruct (pe_lookup pe_st₂ V) as [n₂|];
      try reflexivity; try solve_by_invert.
    rewrite negb_false_iff in Hagree.
    apply eqb_eq in Hagree. subst. reflexivity. Qed.
```

두 부분 상태의 교집합은 두 상태가 어긋나는 변수를 모두 둘 중 한쪽에서 제거한 결과입니다. 이렇게 변수 리스트 전체를 한 번에 제거하는 함수 `pe_removes`를 앞의 `pe_remove`를 이용해 정의합니다.

정리 `pe_compare_removes`는 두 부분 상태 중 어느 쪽에서 변수를 제거하든 이 교집합 연산 결과에 대한 `pe_lookup`의 해석이 같다는 것을 보장합니다. `pe_update`는 부분 상태에 대한 `pe_lookup`의 해석에만 의존하므로, `pe_update` 역시 두 부분 상태 중 어느 쪽에서 변수를 제거하든 상관하지 않습니다. 이 정리 `pe_compare_update`는 잠시 뒤 정확성 증명에서 사용합니다.

```coq (links := 22)
Fixpoint pe_removes (pe_st:pe_state) (ids : list string) : pe_state :=
  match ids with
  | [] ⇒ pe_st
  | V::ids ⇒ pe_remove (pe_removes pe_st ids) V
  end.

Theorem pe_removes_correct: ∀ pe_st ids V,
  pe_lookup (pe_removes pe_st ids) V =
  if inb String.eqb V ids then None else pe_lookup pe_st V.
Proof. intros pe_st ids V. induction ids as [| V' ids]. reflexivity.
  simpl. rewrite pe_remove_correct. rewrite IHids.
  compare V' V.
  - rewrite String.eqb_refl. reflexivity.
  - rewrite false_eqb_string; try congruence. reflexivity.
Qed.

Theorem pe_compare_removes: ∀ pe_st₁ pe_st₂ V,
  pe_lookup (pe_removes pe_st₁ (pe_compare pe_st₁ pe_st₂)) V =
  pe_lookup (pe_removes pe_st₂ (pe_compare pe_st₁ pe_st₂)) V.
Proof.
  intros pe_st₁ pe_st₂ V. rewrite !pe_removes_correct.
  destruct (inbP _ _ String.eqb_spec V (pe_compare pe_st₁ pe_st₂)).
  - reflexivity.
  - apply pe_compare_correct. auto. Qed.

Theorem pe_compare_update: ∀ pe_st₁ pe_st₂ st,
  pe_update st (pe_removes pe_st₁ (pe_compare pe_st₁ pe_st₂)) =
  pe_update st (pe_removes pe_st₂ (pe_compare pe_st₁ pe_st₂)).
Proof. intros. apply functional_extensionality. intros V.
  rewrite !pe_update_correct. rewrite pe_compare_removes. reflexivity.
Qed.
```

마지막으로, 두 부분 상태의 차이를 대입 명령의 순차로 바꾸는 `assign` 함수를 정의합니다. 더 정확히 말하면 `assign` `pe_st` `ids`는 `ids`에 나열된 각 변수에 대해 대입 명령을 하나씩 생성합니다.

```coq (links := 23)
Fixpoint assign (pe_st : pe_state) (ids : list string) : com :=
  match ids with
  | [] ⇒ <{ skip }>
  | V::ids ⇒ match pe_lookup pe_st V with
              | Some n ⇒ <{ assign pe_st ids; V := n }>
              | None ⇒ assign pe_st ids
              end
  end.
```

`assign`이 생성한 명령은 대입의 순차일 뿐이므로 항상 종료합니다. 아래의 (전)함수 `assigned`는 이 명령이 (동적 상태에) 미치는 효과를 계산합니다. 그러면 정리 `assign_removes`가, 생성된 대입들이 부분 상태에서 변수를 제거한 것을 완벽하게 보상한다는 것을 확인해 줍니다.

```coq (links := 24)
Definition assigned (pe_st:pe_state) (ids : list string) (st:state) : state :=
  fun V ⇒ if inb String.eqb V ids then
                match pe_lookup pe_st V with
                | Some n ⇒ n
                | None ⇒ st V
                end
           else st V.

Theorem assign_removes: ∀ pe_st ids st,
  pe_update st pe_st =
  pe_update (assigned pe_st ids st) (pe_removes pe_st ids).
Proof. intros pe_st ids st. apply functional_extensionality. intros V.
  rewrite !pe_update_correct. rewrite pe_removes_correct. unfold assigned.
  destruct (inbP _ _ String.eqb_spec V ids); destruct (pe_lookup pe_st V); reflexivity.
Qed.

Lemma ceval_extensionality: ∀ c st st₁ st₂,
  st =[ c ]=> st₁ → (∀ V, st₁ V = st₂ V) → st =[ c ]=> st₂.
Proof. intros c st st₁ st₂ H Heq.
  apply functional_extensionality in Heq. rewrite <- Heq. apply H. Qed.

Theorem eval_assign: ∀ pe_st ids st,
  st =[ assign pe_st ids ]=> assigned pe_st ids st.
Proof. intros pe_st ids st. induction ids as [| V ids]; simpl.
  - (*  *) eapply ceval_extensionality. apply E_Skip. reflexivity.
  - (* V::ids *)
    remember (pe_lookup pe_st V) as lookup. destruct lookup.
    + (* Some *) eapply E_Seq. apply IHids. unfold assigned. simpl.
      eapply ceval_extensionality. apply E_Asgn. simpl. reflexivity.
      intros V₀. unfold t_update. compare V V₀.
      × (* 같음 *) rewrite <- Heqlookup. rewrite String.eqb_refl. reflexivity.
      × (* 같지 않음 *) rewrite false_eqb_string; simpl; congruence.
    + (* None *) eapply ceval_extensionality. apply IHids.
      unfold assigned. intros V₀. simpl. compare V V₀.
      × (* 같음 *) rewrite <- Heqlookup.
        rewrite String.eqb_refl.
        destruct (inbP _ _ String.eqb_spec V ids); reflexivity.
      × (* 같지 않음 *) rewrite false_eqb_string; simpl; congruence.
Qed.
```

## 부분 평가 관계
%%%
tag := "PE-lab547"
number := false
%%%

드디어 루프가 없는 명령에 대한 부분 평가기를 귀납적 관계로 정의할 수 있습니다! `PE_AsgnDynamic`과 `PE_If`에 있는 같지 않음 조건은 부분 평가기를 결정적으로 유지하기 위한 것일 뿐이며, 정확성에 필요한 것은 아닙니다.

```coq (links := 25)
Inductive pe_com : com → pe_state → com → pe_state → Prop :=
  | PE_Skip : ∀ pe_st,
      <{skip}> / pe_st ==> <{skip}> / pe_st
  | PE_AsgnStatic : ∀ pe_st a₁ (n₁ : nat) l,
      pe_aexp pe_st a₁ = <{ n₁ }> →
      <{l := a₁}> / pe_st ==> <{skip}> / pe_add pe_st l n₁
  | PE_AsgnDynamic : ∀ pe_st a₁ a₁' l,
      pe_aexp pe_st a₁ = a₁' →
      (∀ n : nat , a₁' ≠ <{ n }>) →
      <{l := a₁}> / pe_st ==> <{l := a₁'}> / pe_remove pe_st l
  | PE_Seq : ∀ pe_st pe_st' pe_st'' c₁ c₂ c₁' c₂',
      c₁ / pe_st  ==> c₁' / pe_st' →
      c₂ / pe_st' ==> c₂' / pe_st'' →
      <{c₁ ; c₂}> / pe_st ==> <{c₁' ; c₂'}> / pe_st''
  | PE_IfTrue : ∀ pe_st pe_st' b₁ c₁ c₂ c₁',
      pe_bexp pe_st b₁ = <{ true }> →
      c₁ / pe_st ==> c₁' / pe_st' →
      <{if b₁ then c₁ else c₂ end}> / pe_st ==> c₁' / pe_st'
  | PE_IfFalse : ∀ pe_st pe_st' b₁ c₁ c₂ c₂',
      pe_bexp pe_st b₁ = <{ false }> →
      c₂ / pe_st ==> c₂' / pe_st' →
      <{if b₁ then c₁ else c₂ end}> / pe_st ==> c₂' / pe_st'
  | PE_If : ∀ pe_st pe_st₁ pe_st₂ b₁ c₁ c₂ c₁' c₂',
      pe_bexp pe_st b₁ ≠ <{ true }> →
      pe_bexp pe_st b₁ ≠ <{ false }> →
      c₁ / pe_st ==> c₁' / pe_st₁ →
      c₂ / pe_st ==> c₂' / pe_st₂ →
      <{if b₁ then c₁ else c₂ end}> / pe_st
        ==> <{if pe_bexp pe_st b₁
             then c₁' ; assign pe_st₁ (pe_compare pe_st₁ pe_st₂)
             else c₂' ; assign pe_st₂ (pe_compare pe_st₁ pe_st₂) end}>
            / pe_removes pe_st₁ (pe_compare pe_st₁ pe_st₂)

  where "c₁ '/' st '==>' c₁' '/' st'" := (pe_com c₁ st c₁' st').

Local Hint Constructors pe_com : core.
Local Hint Constructors ceval : core.
```

## 예제
%%%
tag := "PE-lab548"
number := false
%%%

아래는 부분 평가기를 사용하는 몇 가지 예입니다. `pe_com` 관계를 자동 부분 평가에 실제로 쓸 수 있게 하려면 Rocq에서 자동화 택틱을 더 정의해야 할 것입니다. 그렇게 하는 것이 어렵지는 않지만 여기서는 필요하지 않습니다.

```coq (links := 26)
Example pe_example1:
  <{X := 3 ; Y := Z × (X + X)}>
  / [] ==> <{skip; Y := Z × 6}> / [(X,3)].
Proof. eapply PE_Seq. eapply PE_AsgnStatic. reflexivity.
  eapply PE_AsgnDynamic. reflexivity. intros n H. inversion H. Qed.

Example pe_example2:
  <{X := 3 ; if X ≤ 4 then X := 4 else skip end}>
  / [] ==> <{skip; skip}> / [(X,4)].
Proof. eapply PE_Seq. eapply PE_AsgnStatic. reflexivity.
  eapply PE_IfTrue. reflexivity.
  eapply PE_AsgnStatic. reflexivity. Qed.

Example pe_example3:
  <{X := 3;
   if Y ≤ 4 then
     Y := 4;
     if X = Y then Y := 999 else skip end
   else skip end}> / []
  ==> <{skip;
       if Y ≤ 4 then
         (skip; skip); (skip; Y := 4)
       else skip; skip end}>
      / [(X,3)].
Proof. erewrite f_equal2 with (f := fun c st ⇒ _ / _ ==> c / st).
  eapply PE_Seq. eapply PE_AsgnStatic. reflexivity.
  eapply PE_If; intuition eauto; try solve_by_invert.
  econstructor. eapply PE_AsgnStatic. reflexivity.
  eapply PE_IfFalse. reflexivity. econstructor.
  reflexivity. reflexivity. Qed.
```

## 부분 평가의 정확성
%%%
tag := "PE-lab549"
number := false
%%%

마지막으로 이 부분 평가기가 올바르다는 것을 증명해 봅시다!

```coq (links := 27)
Inductive pe_ceval
  (c':com) (pe_st':pe_state) (st:state) (st'':state) : Prop :=
  | pe_ceval_intro : ∀ st',
    st =[ c' ]=> st' →
    pe_update st' pe_st' = st'' →
    c' / pe_st' / st ==> st''
  where "c' '/' pe_st' '/' st '==>' st''" := (pe_ceval c' pe_st' st st'').

Local Hint Constructors pe_ceval : core.

Theorem pe_com_complete:
  ∀ c pe_st pe_st' c', c / pe_st ==> c' / pe_st' →
  ∀ st st'',
  (pe_update st pe_st =[ c ]=> st'') →
  (c' / pe_st' / st ==> st'').
Proof. intros c pe_st pe_st' c' Hpe.
  induction Hpe; intros st st'' Heval;
  try (inversion Heval; subst;
       try (rewrite → pe_bexp_correct, → H in *; solve_by_invert);
       []);
  eauto.
  - (* PE_AsgnStatic *) econstructor. econstructor.
    rewrite → pe_aexp_correct. rewrite <- pe_update_update_add.
    rewrite → H. reflexivity.
  - (* PE_AsgnDynamic *) econstructor. econstructor. reflexivity.
    rewrite → pe_aexp_correct. rewrite <- pe_update_update_remove.
    reflexivity.
  - (* PE_Seq *)
    edestruct IHHpe1. eassumption. subst.
    edestruct IHHpe2. eassumption.
    eauto.
  - (* PE_If *) inversion Heval; subst.
    + (* E'IfTrue *) edestruct IHHpe1. eassumption.
      econstructor. apply E_IfTrue. rewrite <- pe_bexp_correct. assumption.
      eapply E_Seq. eassumption. apply eval_assign.
      rewrite <- assign_removes. eassumption.
    + (* E_IfFalse *) edestruct IHHpe2. eassumption.
      econstructor. apply E_IfFalse. rewrite <- pe_bexp_correct. assumption.
      eapply E_Seq. eassumption. apply eval_assign.
      rewrite → pe_compare_update.
      rewrite <- assign_removes. eassumption.
Qed.

Theorem pe_com_sound:
  ∀ c pe_st pe_st' c', c / pe_st ==> c' / pe_st' →
  ∀ st st'',
  (c' / pe_st' / st ==> st'') →
  (pe_update st pe_st =[ c ]=> st'').
Proof. intros c pe_st pe_st' c' Hpe.
  induction Hpe;
    intros st st'' [st' Heval Heq];
    try (inversion Heval; []; subst); auto.
  - (* PE_AsgnStatic *) rewrite <- pe_update_update_add. apply E_Asgn.
    rewrite → pe_aexp_correct. rewrite → H. reflexivity.
  - (* PE_AsgnDynamic *) rewrite <- pe_update_update_remove. apply E_Asgn.
    rewrite <- pe_aexp_correct. reflexivity.
  - (* PE_Seq *) eapply E_Seq; eauto.
  - (* PE_IfTrue *) apply E_IfTrue.
    rewrite → pe_bexp_correct. rewrite → H. reflexivity. eauto.
  - (* PE_IfFalse *) apply E_IfFalse.
    rewrite → pe_bexp_correct. rewrite → H. reflexivity. eauto.
  - (* PE_If *)
    inversion Heval; subst; inversion H₇;
      (eapply ceval_deterministic in H₈; [| apply eval_assign]); subst.
    + (* E_IfTrue *)
      apply E_IfTrue. rewrite → pe_bexp_correct. assumption.
      rewrite <- assign_removes. eauto.
    + (* E_IfFalse *)
      rewrite → pe_compare_update.
      apply E_IfFalse. rewrite → pe_bexp_correct. assumption.
      rewrite <- assign_removes. eauto.
Qed.
```

주 정리입니다. 이렇게 정식화해 준 David Menendez 에게 감사드립니다!

```coq (links := 28)
Corollary pe_com_correct:
  ∀ c pe_st pe_st' c', c / pe_st ==> c' / pe_st' →
  ∀ st st'',
  (pe_update st pe_st =[ c ]=> st'') ↔
  (c' / pe_st' / st ==> st'').
Proof. intros c pe_st pe_st' c' H st st''. split.
  - (* -> *) apply pe_com_complete. apply H.
  - (* <- *) apply pe_com_sound. apply H.
Qed.
```

# 루프의 부분 평가
%%%
tag := "PE-lab550"
file := "Partial-Evaluation-of-Loops"
number := false
%%%

위의 부분 평가 관계 `pe_com`을 루프로 확장하는 것은 언뜻 보기에 간단해 보일 수 있습니다. 실제로 많은 루프는 다루기 쉽습니다. 예를 들어 다음과 같이 거듭 제곱하는 루프를 생각해 봅시다.

```coq
while 1 ≤ X do
    Y := Y × Y;
    X := X - 1
end
```

`X`와 `Y`를 둘 다 정적으로 알지 못한다면 루프 전체가 동적이고 잔여 명령도 원래와 같아야 합니다. `Y`는 모르지만 `X`를 안다면 루프를 끝까지 펼칠 수 있고, 예를 들어 `X`가 처음에 `3`이라면(그리고 마지막에 `0`이라면) 잔여 명령은

```coq
Y := Y × Y;
Y := Y × Y;
Y := Y × Y
```

가 되어야 합니다. 일반적으로 루프 본문의 최종 부분 상태가 초기 상태와 같거나 루프 조건이 정적이라면 루프를 부분 평가하기 쉽습니다.

하지만 우리가 원하는 잔여 프로그램을 Imp로 표현하기 어려운 루프도 있습니다. 예를 들어 `Y`가 짝수인지 홀수인지 검사하는 다음 프로그램을 봅시다.

```coq
X := 0;
while 1 ≤ Y do
    Y := Y - 1 ;
    X := 1 - X
end
```

루프가 도는 동안 `X`의 값은 `0`과 `1`을 번갈아 오갑니다. 이상적으로는 이 루프를 끝까지가 아니라 _두 겹으로_ 펼쳐서 대략

```coq
while 1 ≤ Y do
    Y := Y - 1;
    if 1 ≤ Y then
        Y := Y - 1
    else
        X := 1; EXIT
    end
end;
X := 0
```

과 같은 모양으로 만들고 싶습니다. 안타깝게도 Imp에는 `EXIT` 명령이 없습니다. 우리 언어에서 쓸 수 있는 제어 구조의 범위를 넓히지 않는 한, 할 수 있는 최선은 루프 조건 검사를 반복하거나 플래그 변수를 추가하는 것입니다. 둘 다 그리 매력적인 선택지는 아닙니다.

그래도 곁가지로, 아래에 Imp 명령에 부분 평가를 수행하려는 시도를 하나 소개합니다. `pe_com` 관계에 명령 인자를 하나 더 추가하는데, 이 인자 `c''`의 역할은 다시 말아 넣을 루프를 추적하는 것입니다.

```coq (links := 29)
Module Loop.


Inductive pe_com : com → pe_state → com → pe_state → com → Prop :=
  | PE_Skip : ∀ pe_st,
      <{ skip }> / pe_st ==> <{ skip }> / pe_st / <{skip}>
  | PE_AsgnStatic : ∀ pe_st a₁ (n₁ : nat) l,
      pe_aexp pe_st a₁ = <{ n₁ }> →
      <{ l := a₁ }> / pe_st ==> <{ skip }> / pe_add pe_st l n₁ / <{skip}>
  | PE_AsgnDynamic : ∀ pe_st a₁ a₁' l,
      pe_aexp pe_st a₁ = a₁' →
      (∀ n : nat, a₁' ≠ <{ n }> ) →
      <{l := a₁}> / pe_st ==> <{l := a₁'}> / pe_remove pe_st l / <{skip}>
  | PE_Seq : ∀ pe_st pe_st' pe_st'' c₁ c₂ c₁' c₂' c'',
      c₁ / pe_st  ==> c₁' / pe_st' / <{skip}> →
      c₂ / pe_st' ==> c₂' / pe_st'' / c'' →
      <{c₁ ; c₂}> / pe_st ==> <{c₁' ; c₂'}> / pe_st'' / c''
  | PE_IfTrue : ∀ pe_st pe_st' b₁ c₁ c₂ c₁' c'',
      pe_bexp pe_st b₁ = <{ true }> →
      c₁ / pe_st ==> c₁' / pe_st' / c'' →
      <{if b₁ then c₁ else c₂ end}> / pe_st ==> c₁' / pe_st' / c''
  | PE_IfFalse : ∀ pe_st pe_st' b₁ c₁ c₂ c₂' c'',
      pe_bexp pe_st b₁ = <{ false }> →
      c₂ / pe_st ==> c₂' / pe_st' / c'' →
      <{if b₁ then c₁ else c₂ end}> / pe_st ==> c₂' / pe_st' / c''
  | PE_If : ∀ pe_st pe_st₁ pe_st₂ b₁ c₁ c₂ c₁' c₂' c'',
      pe_bexp pe_st b₁ ≠ <{ true }> →
      pe_bexp pe_st b₁ ≠ <{ false }> →
      c₁ / pe_st ==> c₁' / pe_st₁ / c'' →
      c₂ / pe_st ==> c₂' / pe_st₂ / c'' →
      <{if b₁ then c₁ else c₂ end}> / pe_st
        ==> <{if pe_bexp pe_st b₁
             then c₁' ; assign pe_st₁ (pe_compare pe_st₁ pe_st₂)
             else c₂' ; assign pe_st₂ (pe_compare pe_st₁ pe_st₂) end}>
            / pe_removes pe_st₁ (pe_compare pe_st₁ pe_st₂)
            / c''
  | PE_WhileFalse : ∀ pe_st b₁ c₁,
      pe_bexp pe_st b₁ = <{ false }> →
      <{while b₁ do c₁ end}> / pe_st ==> <{skip}> / pe_st / <{skip}>
  | PE_WhileTrue : ∀ pe_st pe_st' pe_st'' b₁ c₁ c₁' c₂' c₂'',
      pe_bexp pe_st b₁ = <{ true }> →
      c₁ / pe_st ==> c₁' / pe_st' / <{skip}> →
      <{while b₁ do c₁ end}> / pe_st' ==> c₂' / pe_st'' / c₂'' →
      pe_compare pe_st pe_st'' ≠ [] →
      <{while b₁ do c₁ end}> / pe_st ==> <{c₁';c₂'}> / pe_st'' / c₂''
  | PE_While : ∀ pe_st pe_st' pe_st'' b₁ c₁ c₁' c₂' c₂'',
      pe_bexp pe_st b₁ ≠ <{ false }> →
      pe_bexp pe_st b₁ ≠ <{ true }> →
      c₁ / pe_st ==> c₁' / pe_st' / <{skip}> →
      <{while b₁ do c₁ end}> / pe_st' ==> c₂' / pe_st'' / c₂'' →
      pe_compare pe_st pe_st'' ≠ [] →
      (c₂'' = <{skip}> ∨ c₂'' = <{while b₁ do c₁ end}>) →
      <{while b₁ do c₁ end}> / pe_st
        ==> <{if pe_bexp pe_st b₁
             then c₁'; c₂'; assign pe_st'' (pe_compare pe_st pe_st'')
             else assign pe_st (pe_compare pe_st pe_st'') end}>
            / pe_removes pe_st (pe_compare pe_st pe_st'')
            / c₂''
  | PE_WhileFixedEnd : ∀ pe_st b₁ c₁,
      pe_bexp pe_st b₁ ≠ <{ false }> →
      <{while b₁ do c₁ end}> / pe_st ==> <{skip}> / pe_st / <{while b₁ do c₁ end}>
  | PE_WhileFixedLoop : ∀ pe_st pe_st' pe_st'' b₁ c₁ c₁' c₂',
      pe_bexp pe_st b₁ = <{ true }> →
      c₁ / pe_st ==> c₁' / pe_st' / <{skip}> →
      <{while b₁ do c₁ end}> / pe_st'
        ==> c₂' / pe_st'' / <{while b₁ do c₁ end}>→
      pe_compare pe_st pe_st'' = [] →
      <{while b₁ do c₁ end}> / pe_st
        ==> <{while true do skip end}> / pe_st / <{skip}>
      (* 무한 루프가 있으므로, 사실은 프로그램의
         나머지 부분을 버리기 시작해야 합니다:
         (while b1 do c1 end) / pe_st
         ==> skip / pe_st / (while true do skip end) *)
  | PE_WhileFixed : ∀ pe_st pe_st' pe_st'' b₁ c₁ c₁' c₂',
      pe_bexp pe_st b₁ ≠ <{ false }> →
      pe_bexp pe_st b₁ ≠ <{ true }> →
      c₁ / pe_st ==> c₁' / pe_st' / <{skip}> →
      <{while b₁ do c₁ end}> / pe_st'
        ==> c₂' / pe_st'' / <{while b₁ do c₁ end}> →
      pe_compare pe_st pe_st'' = [] →
      <{while b₁ do c₁ end}> / pe_st
        ==> <{while pe_bexp pe_st b₁ do c₁'; c₂' end}> / pe_st / <{skip}>

  where "c₁ '/' st '==>' c₁' '/' st' '/' c''" := (pe_com c₁ st c₁' st' c'').

Local Hint Constructors pe_com : core.
```

## 예제
%%%
tag := "PE-lab551"
number := false
%%%

```coq (links := 30)
Ltac step i :=
  (eapply i; intuition eauto; try solve_by_invert);
  repeat (try eapply PE_Seq;
          try (eapply PE_AsgnStatic; simpl; reflexivity);
          try (eapply PE_AsgnDynamic;
               [ simpl; reflexivity
               | intuition eauto; solve_by_invert])).

Definition square_loop: com :=
  <{while 1 ≤ X do
    Y := Y × Y;
    X := X - 1
  end}>.

Example pe_loop_example1:
  square_loop / []
  ==> <{while 1 ≤ X do
         (Y := Y × Y;
          X := X - 1); skip
       end}> / [] / <{skip}>.
Proof. erewrite f_equal2 with (f := fun c st ⇒ _ / _ ==> c / st / <{skip}>).
  step PE_WhileFixed. step PE_WhileFixedEnd. reflexivity.
  reflexivity. reflexivity. Qed.

Example pe_loop_example2:
  <{X := 3; square_loop}> / []
  ==> <{skip;
       (Y := Y × Y; skip);
       (Y := Y × Y; skip);
       (Y := Y × Y; skip);
       skip}> / [(X,0)] / <{skip}>.
Proof. erewrite f_equal2 with (f := fun c st ⇒ _ / _ ==> c / st / <{skip}>).
  eapply PE_Seq. eapply PE_AsgnStatic. reflexivity.
  step PE_WhileTrue.
  step PE_WhileTrue.
  step PE_WhileTrue.
  step PE_WhileFalse.
  inversion H. inversion H. inversion H.
  reflexivity. reflexivity. Qed.

Example pe_loop_example3:
  <{Z := 3; subtract_slowly}> / []
  ==> <{skip;
       if X ≠ 0 then
         (skip; X := X - 1);
         if X ≠ 0 then
           (skip; X := X - 1);
           if X ≠ 0 then
             (skip; X := X - 1);
             while X ≠ 0 do
               (skip; X := X - 1); skip
             end;
             skip; Z := 0
           else skip; Z := 1 end; skip
         else skip; Z := 2 end; skip
       else skip; Z := 3 end}> / [] / <{skip}>.
Proof. erewrite f_equal2 with (f := fun c st ⇒ _ / _ ==> c / st / <{skip}>).
  eapply PE_Seq. eapply PE_AsgnStatic. reflexivity.
  step PE_While.
  step PE_While.
  step PE_While.
  step PE_WhileFixed.
  step PE_WhileFixedEnd.
  reflexivity. inversion H. inversion H. inversion H.
  reflexivity. reflexivity. Qed.

Example pe_loop_example4:
  <{X := 0;
   while X ≤ 2 do
     X := 1 - X
   end}> / [] ==> <{skip; while true do skip end}> / [(X,0)] / <{skip}>.
Proof. erewrite f_equal2 with (f := fun c st ⇒ _ / _ ==> c / st / <{skip}>).
  eapply PE_Seq. eapply PE_AsgnStatic. reflexivity.
  step PE_WhileFixedLoop.
  step PE_WhileTrue.
  step PE_WhileFixedEnd.
  inversion H. reflexivity. reflexivity. reflexivity. Qed.
```

## 정확성
%%%
tag := "PE-lab552"
number := false
%%%

이 부분 평가기는 루프를 n 겹(n은 1보다 큰 (유한한) 정수)으로 펼칠 수 있으므로, 이것이 올바르다는 것을 보이려면 동적 평가에 대한 구조적 귀납법이 아니라 동적 평가가 루프 본문에 들어가는 횟수에 대한 귀납법을 수행해야 합니다.

```coq (links := 31)
Inductive ceval_count : com → state → state → nat → Prop :=
  | E'Skip : ∀ st,
      <{skip}> / st ==> st # 0
  | E'Asgn  : ∀ st a₁ n l,
      aeval st a₁ = n →
      <{l := a₁}> / st ==> (t_update st l n) # 0
  | E'Seq : ∀ c₁ c₂ st st' st'' n₁ n₂,
      c₁ / st  ==> st'  # n₁ →
      c₂ / st' ==> st'' # n₂ →
      <{c₁ ; c₂}> / st ==> st'' # (n₁ + n₂)
  | E'IfTrue : ∀ st st' b₁ c₁ c₂ n,
      beval st b₁ = true →
      c₁ / st ==> st' # n →
      <{if b₁ then c₁ else c₂ end}> / st ==> st' # n
  | E'IfFalse : ∀ st st' b₁ c₁ c₂ n,
      beval st b₁ = false →
      c₂ / st ==> st' # n →
      <{if b₁ then c₁ else c₂ end}> / st ==> st' # n
  | E'WhileFalse : ∀ b₁ st c₁,
      beval st b₁ = false →
      <{while b₁ do c₁ end}> / st ==> st # 0
  | E'WhileTrue : ∀ st st' st'' b₁ c₁ n₁ n₂,
      beval st b₁ = true →
      c₁ / st ==> st' # n₁ →
      <{while b₁ do c₁ end}> / st' ==> st'' # n₂ →
      <{while b₁ do c₁ end}> / st ==> st'' # S (n₁ + n₂)

  where "c₁ '/' st '==>' st' # n" := (ceval_count c₁ st st' n).

Local Hint Constructors ceval_count : core.

Theorem ceval_count_complete: ∀ c st st',
  st =[ c ]=> st' → ∃ n, c / st ==> st' # n.
Proof. intros c st st' Heval.
  induction Heval;
    try inversion IHHeval1;
    try inversion IHHeval2;
    try inversion IHHeval;
    eauto. Qed.

Theorem ceval_count_sound: ∀ c st st' n,
  c / st ==> st' # n → st =[ c ]=> st'.
Proof. intros c st st' n Heval. induction Heval; eauto. Qed.

Theorem pe_compare_nil_lookup: ∀ pe_st₁ pe_st₂,
  pe_compare pe_st₁ pe_st₂ = [] →
  ∀ V, pe_lookup pe_st₁ V = pe_lookup pe_st₂ V.
Proof. intros pe_st₁ pe_st₂ H V.
  apply (pe_compare_correct pe_st₁ pe_st₂ V).
  rewrite H. intro. inversion H₀. Qed.

Theorem pe_compare_nil_update: ∀ pe_st₁ pe_st₂,
  pe_compare pe_st₁ pe_st₂ = [] →
  ∀ st, pe_update st pe_st₁ = pe_update st pe_st₂.
Proof. intros pe_st₁ pe_st₂ H st.
  apply functional_extensionality. intros V.
  rewrite !pe_update_correct.
  apply pe_compare_nil_lookup with (V:=V) in H.
  rewrite H. reflexivity. Qed.


Inductive pe_ceval_count (c':com) (pe_st':pe_state) (c'':com)
                         (st:state) (st'':state) (n:nat) : Prop :=
  | pe_ceval_count_intro : ∀ st' n',
    st =[ c' ]=> st' →
    c'' / pe_update st' pe_st' ==> st'' # n' →
    n' ≤ n →
    c' / pe_st' / c'' / st ==> st'' # n
  where "c' '/' pe_st' '/' c'' '/' st '==>' st'' '#' n" :=
        (pe_ceval_count c' pe_st' c'' st st'' n).

Local Hint Constructors pe_ceval_count : core.

Lemma pe_ceval_count_le: ∀ c' pe_st' c'' st st'' n n',
  n' ≤ n →
  c' / pe_st' / c'' / st ==> st'' # n' →
  c' / pe_st' / c'' / st ==> st'' # n.
Proof. intros c' pe_st' c'' st st'' n n' Hle H. inversion H.
  econstructor; try eassumption. lia. Qed.

Theorem pe_com_complete:
  ∀ c pe_st pe_st' c' c'', c / pe_st ==> c' / pe_st' / c'' →
  ∀ st st'' n,
  (c / pe_update st pe_st ==> st'' # n) →
  (c' / pe_st' / c'' / st ==> st'' # n).
Proof. intros c pe_st pe_st' c' c'' Hpe.
  induction Hpe; intros st st'' n Heval;
  try (inversion Heval; subst;
       try (rewrite → pe_bexp_correct, → H in *; solve_by_invert);
       []);
  eauto.
  - (* PE_AsgnStatic *) econstructor. econstructor.
    rewrite → pe_aexp_correct. rewrite <- pe_update_update_add.
    rewrite → H. apply E'Skip. auto.
  - (* PE_AsgnDynamic *) econstructor. econstructor. reflexivity.
    rewrite → pe_aexp_correct. rewrite <- pe_update_update_remove.
    apply E'Skip. auto.
  - (* PE_Seq *)
    edestruct IHHpe1 as [? ? ? Hskip ?]. eassumption.
    inversion Hskip. subst.
    edestruct IHHpe2. eassumption.
    econstructor; eauto. lia.
  - (* PE_If *) inversion Heval; subst.
    + (* E'IfTrue *) edestruct IHHpe1. eassumption.
      econstructor. apply E_IfTrue. rewrite <- pe_bexp_correct. assumption.
      eapply E_Seq. eassumption. apply eval_assign.
      rewrite <- assign_removes. eassumption. eassumption.
    + (* E_IfFalse *) edestruct IHHpe2. eassumption.
      econstructor. apply E_IfFalse. rewrite <- pe_bexp_correct. assumption.
      eapply E_Seq. eassumption. apply eval_assign.
      rewrite → pe_compare_update.
      rewrite <- assign_removes. eassumption. eassumption.
  - (* PE_WhileTrue *)
    edestruct IHHpe1 as [? ? ? Hskip ?]. eassumption.
    inversion Hskip. subst.
    edestruct IHHpe2. eassumption.
    econstructor; eauto. lia.
  - (* PE_While *) inversion Heval; subst.
    + (* E_WhileFalse *) econstructor. apply E_IfFalse.
      rewrite <- pe_bexp_correct. assumption.
      apply eval_assign.
      rewrite <- assign_removes. inversion H₂; subst; auto.
      auto.
    + (* E_WhileTrue *)
      edestruct IHHpe1 as [? ? ? Hskip ?]. eassumption.
      inversion Hskip. subst.
      edestruct IHHpe2. eassumption.
      econstructor. apply E_IfTrue.
      rewrite <- pe_bexp_correct. assumption.
      repeat eapply E_Seq; eauto. apply eval_assign.
      rewrite → pe_compare_update, <- assign_removes. eassumption.
      lia.
  - (* PE_WhileFixedLoop *) exfalso.
    generalize dependent (S (n₁ + n₂)). intros n.
    clear - H H₀ IHHpe1 IHHpe2. generalize dependent st.
    induction n using lt_wf_ind; intros st Heval. inversion Heval; subst.
    + (* E'WhileFalse *) rewrite pe_bexp_correct, H in H₇. inversion H₇.
    + (* E'WhileTrue *)
      edestruct IHHpe1 as [? ? ? Hskip ?]. eassumption.
      inversion Hskip. subst.
      edestruct IHHpe2. eassumption.
      rewrite <- (pe_compare_nil_update _ _ H₀) in H₇.
      apply H₁ in H₇; [| lia]. inversion H₇.
  - (* PE_WhileFixed *) generalize dependent st.
    induction n using lt_wf_ind; intros st Heval. inversion Heval; subst.
    + (* E'WhileFalse *) rewrite pe_bexp_correct in H₈. eauto.
    + (* E'WhileTrue *) rewrite pe_bexp_correct in H₅.
      edestruct IHHpe1 as [? ? ? Hskip ?]. eassumption.
      inversion Hskip. subst.
      edestruct IHHpe2. eassumption.
      rewrite <- (pe_compare_nil_update _ _ H₁) in H₈.
      apply H₂ in H₈; [| lia]. inversion H₈.
      econstructor; [ eapply E_WhileTrue; eauto | eassumption | lia].
Qed.

Theorem pe_com_sound:
  ∀ c pe_st pe_st' c' c'', c / pe_st ==> c' / pe_st' / c'' →
  ∀ st st'' n,
  (c' / pe_st' / c'' / st ==> st'' # n) →
  (pe_update st pe_st =[ c ]=> st'').
Proof. intros c pe_st pe_st' c' c'' Hpe.
  induction Hpe;
    intros st st'' n [st' n' Heval Heval' Hle];
    try (inversion Heval; []; subst);
    try (inversion Heval'; []; subst); eauto.
  - (* PE_AsgnStatic *) rewrite <- pe_update_update_add. apply E_Asgn.
    rewrite → pe_aexp_correct. rewrite → H. reflexivity.
  - (* PE_AsgnDynamic *) rewrite <- pe_update_update_remove. apply E_Asgn.
    rewrite <- pe_aexp_correct. reflexivity.
  - (* PE_Seq *) eapply E_Seq; eauto.
  - (* PE_IfTrue *) apply E_IfTrue.
    rewrite → pe_bexp_correct. rewrite → H. reflexivity.
    eapply IHHpe. eauto.
  - (* PE_IfFalse *) apply E_IfFalse.
    rewrite → pe_bexp_correct. rewrite → H. reflexivity.
    eapply IHHpe. eauto.
  - (* PE_If *) inversion Heval; subst; inversion H₇; subst; clear H₇.
    + (* E_IfTrue *)
      eapply ceval_deterministic in H₈; [| apply eval_assign]. subst.
      rewrite <- assign_removes in Heval'.
      apply E_IfTrue. rewrite → pe_bexp_correct. assumption.
      eapply IHHpe1. eauto.
    + (* E_IfFalse *)
      eapply ceval_deterministic in H₈; [| apply eval_assign]. subst.
      rewrite → pe_compare_update in Heval'.
      rewrite <- assign_removes in Heval'.
      apply E_IfFalse. rewrite → pe_bexp_correct. assumption.
      eapply IHHpe2. eauto.
  - (* PE_WhileFalse *) apply E_WhileFalse.
    rewrite → pe_bexp_correct. rewrite → H. reflexivity.
  - (* PE_WhileTrue *) eapply E_WhileTrue.
    rewrite → pe_bexp_correct. rewrite → H. reflexivity.
    eapply IHHpe1. eauto. eapply IHHpe2. eauto.
  - (* PE_While *) inversion Heval; subst.
    + (* E_IfTrue *)
      inversion H₉. subst. clear H₉.
      inversion H₁₀. subst. clear H₁₀.
      eapply ceval_deterministic in H₁₁; [| apply eval_assign]. subst.
      rewrite → pe_compare_update in Heval'.
      rewrite <- assign_removes in Heval'.
      eapply E_WhileTrue. rewrite → pe_bexp_correct. assumption.
      eapply IHHpe1. eauto.
      eapply IHHpe2. eauto.
    + (* E_IfFalse *) apply ceval_count_sound in Heval'.
      eapply ceval_deterministic in H₉; [| apply eval_assign]. subst.
      rewrite <- assign_removes in Heval'.
      inversion H₂; subst.
      × (* c2'' = skip *) inversion Heval'. subst. apply E_WhileFalse.
        rewrite → pe_bexp_correct. assumption.
      × (* c2'' = while b1 do c1 end *) assumption.
  - (* PE_WhileFixedEnd *) eapply ceval_count_sound. apply Heval'.
  - (* PE_WhileFixedLoop *)
    apply loop_never_stops in Heval. inversion Heval.
  - (* PE_WhileFixed *)
    clear - H₁ IHHpe1 IHHpe2 Heval.
    remember <{while pe_bexp pe_st b₁ do c₁'; c₂' end}> as c'.
    induction Heval;
      inversion Heqc'; subst; clear Heqc'.
    + (* E_WhileFalse *) apply E_WhileFalse.
      rewrite pe_bexp_correct. assumption.
    + (* E_WhileTrue *)
      assert (IHHeval2' := IHHeval2 (refl_equal _)).
      apply ceval_count_complete in IHHeval2'. inversion IHHeval2'.
      clear IHHeval1 IHHeval2 IHHeval2'.
      inversion Heval1. subst.
      eapply E_WhileTrue. rewrite pe_bexp_correct. assumption. eauto.
      eapply IHHpe2. econstructor. eassumption.
      rewrite <- (pe_compare_nil_update _ _ H₁). eassumption. apply le_n.
Qed.

Corollary pe_com_correct:
  ∀ c pe_st pe_st' c', c / pe_st ==> c' / pe_st' / <{skip}> →
  ∀ st st'',
  (pe_update st pe_st =[ c ]=> st'') ↔
  (∃ st', st =[ c' ]=> st' ∧ pe_update st' pe_st' = st'').
Proof. intros c pe_st pe_st' c' H st st''. split.
  - (* -> *) intros Heval.
    apply ceval_count_complete in Heval. inversion Heval as [n Heval'].
    apply pe_com_complete with (st:=st) (st'':=st'') (n:=n) in H.
    inversion H as [? ? ? Hskip ?]. inversion Hskip. subst. eauto.
    assumption.
  - (* <- *) intros [st' [Heval Heq] ]. subst st''.
    eapply pe_com_sound in H. apply H.
    econstructor. apply Heval. apply E'Skip. apply le_n.
Qed.

End Loop.
```

# 순서도 프로그램의 부분 평가
%%%
tag := "PE-lab553"
file := "Partial-Evaluation-of-Flowchart-Programs"
number := false
%%%

`while` 루프를 직접 부분 평가하는 대신, 명령형 프로그램을 부분 평가하는 표준적인 방법은 프로그램을 _순서도(flowchart)_로 변환하는 것입니다. 다시 말해 우리 언어에 레이블과 점프를 추가하면 부분 평가가 훨씬 쉬워진다는 것이 밝혀졌습니다. 순서도를 부분 평가한 결과는 잔여 순서도입니다. 운이 좋으면 잔여 순서도의 점프를 다시 `while` 루프로 변환할 수 있지만 일반적으로는 불가능하며, 여기서는 그 방향을 더 파고들지 않습니다.

## 기본 블록
%%%
tag := "PE-lab554"
number := false
%%%

순서도는 _기본 블록(basic block)_으로 이루어지며, 기본 블록은 귀납 타입 `block`으로 표현합니다. 기본 블록은 대입(생성자 `Assign`)의 순차이며, 조건부 점프(생성자 `If`)나 무조건 점프(생성자 `Goto`)로 끝납니다. 점프할 목적지는 _레이블_로 지정하는데, 레이블은 어떤 타입이든 될 수 있습니다. 그래서 `block` 타입을 레이블의 타입으로 매개변수화합니다.

```coq (links := 32)
Inductive block (Label:Type) : Type :=
  | Goto : Label → block Label
  | If : bexp → Label → Label → block Label
  | Assign : string → aexp → block Label → block Label.

Arguments Goto {Label} _.
Arguments If   {Label} _ _ _.
Arguments Assign {Label} _ _ _.
```

앞에서 Imp로 표현했던 "짝수 또는 홀수" 프로그램을 이 절 전체에 걸친 예제로 사용합니다. 이 프로그램을 순서도로 변환하려면 레이블이 4개 필요하므로 다음 타입을 정의합니다.

```coq (links := 33)
Inductive parity_label : Type :=
  | entry : parity_label
  | loop  : parity_label
  | body  : parity_label
  | done  : parity_label.
```

다음 `block`은 예제 프로그램의 `body` 레이블에 있는 기본 블록입니다.

```coq (links := 34)
Definition parity_body : block parity_label :=
  Assign Y <{Y - 1}>
   (Assign X <{1 - X}>
     (Goto loop)).
```

기본 블록을 평가한다는 것은 초기 상태가 주어졌을 때 최종 상태와 다음에 점프할 레이블을 계산하는 것입니다. 기본 블록은 루프나 그 밖의 제어 구조를 _포함하지_ 않으므로 기본 블록의 평가는 전함수입니다. 비종료를 걱정할 필요가 없습니다.

```coq (links := 35)
Fixpoint keval {L:Type} (st:state) (k : block L) : state × L :=
  match k with
  | Goto l ⇒ (st, l)
  | If b l₁ l₂ ⇒ (st, if beval st b then l₁ else l₂)
  | Assign i a k ⇒ keval (t_update st i (aeval st a)) k
  end.

Example keval_example:
  keval empty_st parity_body
  = ((X !-> 1 ; Y !-> 0), loop).
Proof. reflexivity. Qed.
```

## 순서도 프로그램
%%%
tag := "PE-lab555"
number := false
%%%

순서도 프로그램은 레이블을 기본 블록으로 대응시키는 조회 함수일 뿐입니다. 사실 어떤 레이블은 _정지 상태_여서 어떤 기본 블록에도 대응되지 않습니다. 따라서 더 정확히 말하면, 레이블의 타입이 `L`인 순서도 `program`은 `L`에서 `option` `(block` `L)`로 가는 함수입니다.

```coq (links := 36)
Definition program (L:Type) : Type := L → option (block L).

Definition parity : program parity_label := fun l ⇒
  match l with
  | entry ⇒ Some (Assign X 0 (Goto loop))
  | loop ⇒ Some (If <{1 ≤ Y}> body done)
  | body ⇒ Some parity_body
  | done ⇒ None (* 정지 *)
  end.
```

기본 블록과 달리 프로그램은 종료하지 않을 수 있으므로, 프로그램의 평가는 재귀 함수가 아니라 귀납적 관계 `peval`로 모델링합니다.

```coq (links := 37)
Inductive peval {L:Type} (p : program L)
  : state → L → state → L → Prop :=
  | E_None: ∀ st l,
    p l = None →
    peval p st l st l
  | E_Some: ∀ st l k st' l' st'' l'',
    p l = Some k →
    keval st k = (st', l') →
    peval p st' l' st'' l'' →
    peval p st l st'' l''.

Example parity_eval: peval parity empty_st entry  empty_st done.
Proof. erewrite f_equal with (f := fun st ⇒ peval _ _ _ st _).
  eapply E_Some. reflexivity. reflexivity.
  eapply E_Some. reflexivity. reflexivity.
  apply E_None. reflexivity.
  apply functional_extensionality. intros i. rewrite t_update_same; auto.
Qed.
```

## 기본 블록과 순서도 프로그램의 부분 평가
%%%
tag := "PE-lab556"
number := false
%%%

부분 평가는 레이블 타입을 체계적인 방식으로 바꿉니다. 레이블 타입이 원래 `L`이었다면 `pe_state` `×` `L`이 됩니다. 그래서 원래 프로그램의 같은 레이블이 서로 다른 부분 상태와 짝지어지면서 여러 레이블로 펼쳐지거나 부풀려질 수 있습니다. 예를 들어 `parity` 프로그램의 레이블 `loop`는 `([(X,0)],` `loop)`와 `([(X,1)],` `loop)`라는 두 레이블이 됩니다. 이러한 레이블 타입의 변화는 곧 정의할 `pe_block`과 `pe_program`의 타입에 반영됩니다.

```coq (links := 38)
Fixpoint pe_block {L:Type} (pe_st:pe_state) (k : block L)
  : block (pe_state × L) :=
  match k with
  | Goto l ⇒ Goto (pe_st, l)
  | If b l₁ l₂ ⇒
    match pe_bexp pe_st b with
    | BTrue  ⇒ Goto (pe_st, l₁)
    | BFalse ⇒ Goto (pe_st, l₂)
    | b'     ⇒ If b' (pe_st, l₁) (pe_st, l₂)
    end
  | Assign i a k ⇒
    match pe_aexp pe_st a with
    | ANum n ⇒ pe_block (pe_add pe_st i n) k
    | a' ⇒ Assign i a' (pe_block (pe_remove pe_st i) k)
    end
  end.

Example pe_block_example:
  pe_block [(X,0)] parity_body
  = Assign Y <{Y - 1}> (Goto ([(X,1)], loop)).
Proof. reflexivity. Qed.

Theorem pe_block_correct: ∀ (L:Type) st pe_st k st' pe_st' (l':L),
  keval st (pe_block pe_st k) = (st', (pe_st', l')) →
  keval (pe_update st pe_st) k = (pe_update st' pe_st', l').
Proof. intros. generalize dependent pe_st. generalize dependent st.
  induction k as [l | b l₁ l₂ | i a k];
    intros st pe_st H.
  - (* Goto *) inversion H; reflexivity.
  - (* If *)
    replace (keval st (pe_block pe_st (If b l₁ l₂)))
       with (keval st (If (pe_bexp pe_st b) (pe_st, l₁) (pe_st, l₂)))
       in H by (simpl; destruct (pe_bexp pe_st b); reflexivity).
    simpl in ×. rewrite pe_bexp_correct.
    destruct (beval st (pe_bexp pe_st b)); inversion H; reflexivity.
  - (* Assign *)
    simpl in ×. rewrite pe_aexp_correct.
    destruct (pe_aexp pe_st a); simpl;
      try solve [rewrite pe_update_update_add; apply IHk; apply H];
      solve [rewrite pe_update_update_remove; apply IHk; apply H].
Qed.

Definition pe_program {L:Type} (p : program L)
  : program (pe_state × L) :=
  fun pe_l ⇒ match pe_l with | (pe_st, l) ⇒
                option_map (pe_block pe_st) (p l)
              end.

Inductive pe_peval {L:Type} (p : program L)
  (st:state) (pe_st:pe_state) (l:L) (st'o:state) (l':L) : Prop :=
  | pe_peval_intro : ∀ st' pe_st',
    peval (pe_program p) st (pe_st, l) st' (pe_st', l') →
    pe_update st' pe_st' = st'o →
    pe_peval p st pe_st l st'o l'.

Theorem pe_program_correct:
  ∀ (L:Type) (p : program L) st pe_st l st'o l',
  peval p (pe_update st pe_st) l st'o l' ↔
  pe_peval p st pe_st l st'o l'.
Proof. intros.
  split.
  - (* -> *) intros Heval.
    remember (pe_update st pe_st) as sto.
    generalize dependent pe_st. generalize dependent st.
    induction Heval as
      [ sto l Hlookup | sto l k st'o l' st''o l'' Hlookup Hkeval Heval ];
      intros st pe_st Heqsto; subst sto.
    + (* E_None *) eapply pe_peval_intro. apply E_None.
      simpl. rewrite Hlookup. reflexivity. reflexivity.
    + (* E_Some *)
      remember (keval st (pe_block pe_st k)) as x.
      destruct x as [st' [pe_st' l'_] ].
      symmetry in Heqx. erewrite pe_block_correct in Hkeval by apply Heqx.
      inversion Hkeval. subst st'o l'_. clear Hkeval.
      edestruct IHHeval. reflexivity. subst st''o. clear IHHeval.
      eapply pe_peval_intro; [| reflexivity]. eapply E_Some; eauto.
      simpl. rewrite Hlookup. reflexivity.
  - (* <- *) intros [st' pe_st' Heval Heqst'o].
    remember (pe_st, l) as pe_st_l.
    remember (pe_st', l') as pe_st'_l'.
    generalize dependent pe_st. generalize dependent l.
    induction Heval as
      [ st [pe_st_ l_] Hlookup
      | st [pe_st_ l_] pe_k st' [pe_st'_ l'_] st'' [pe_st'' l'']
        Hlookup Hkeval Heval ];
      intros l pe_st Heqpe_st_l;
      inversion Heqpe_st_l; inversion Heqpe_st'_l'; repeat subst.
    + (* E_None *) apply E_None. simpl in Hlookup.
      destruct (p l'); [ solve [ inversion Hlookup ] | reflexivity ].
    + (* E_Some *)
      simpl in Hlookup. remember (p l) as k.
      destruct k as [k|]; inversion Hlookup; subst.
      eapply E_Some; eauto. apply pe_block_correct. apply Hkeval.
Qed.

(* 2026-08-24 09:57 *)
```

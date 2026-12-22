import VersoManual
import SFVerso
import SECF.StaticIFC.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "StaticIFC: 정보 흐름 제어 타입 시스템" =>
%%%
tag := "StaticIFC"
file := "StaticIFC"
number := false
%%%

```coq (links := 1)
Set Warnings "-notation-overridden,-parsing".
Set Warnings "-deprecated-hint-without-locality".
From Stdlib Require Import Strings.String.
From SECF Require Import Maps.
From Stdlib Require Import Bool.Bool.
From Stdlib Require Import Arith.Arith.
From Stdlib Require Import Arith.EqNat.
From Stdlib Require Import Arith.PeanoNat. Import Nat.
From Stdlib Require Import Lia.
From SECF Require Import Imp.
From SECF Require Import Noninterference.
From Stdlib Require Import List. Import ListNotations.
Set Default Goal Selector "!".
Open Scope label_scope.
```

# 비간섭성 복습과 그 이상
%%%
tag := "StaticIFC-lab47"
file := "Noninterference-recap-and-more"
number := false
%%%

{ref "Noninterference"}[Noninterference] 장에서 설명했듯이, 데이터 기밀성은 대개 _비간섭성_(noninterference)이라는 성질로 형식적으로 표현됩니다.

Imp 프로그램에 대한 비간섭성을 형식화하기 위해, 우리는 각 변수에 레이블을 하나씩 부여하는 전체 맵 `L` `:` `label_map`을 사용해 변수들을 `public`과 `secret`으로 나누었습니다.

```coq
Print label. (* = Inductive label := public | secret *)
Print label_map. (* = total_map label = string -> label *)
```

단순하게 하기 위해, 각 변수의 레이블은 한 번 정해지면 그대로이며 실행 도중에 바뀔 수 없다고 가정합니다.

비간섭성 공격자는 공개 변수의 최종 값은 관측할 수 있지만 비밀 변수의 최종 값은 관측할 수 없다고 가정합니다. 그다지 현실적으로 들리지 않을 수도 있지만, 다음과 같은 이유가 있습니다.

* 지금의 Imp에는 출력이라는 개념이 따로 없으므로, 더 현실적인 출력(예를 들어 출력 명령이나 부채널)을 추가하기 전인 처음 단계에서는 단순함을 위해 이 모델을 사용합니다.

* Imp 같은 명령형 언어에서는 더 현실적인 형태의 출력을 추가한 뒤에도, 비밀이 상태에 어떤 영향을 미치는지 추론할 수 있는 능력이 여전히 기술적으로 필요합니다.

우리는 이것을 모든 공개 변수의 값이 일치하는 _공개 동치인 상태_라는 개념으로 형식화했습니다.

```coq
Print pub_equiv.
(* fun L s1 s2 => forall x : string, L x = public -> s1 x = s2 x *)
```

임의의 레이블 맵 `L`에 대해 `pub_equiv` `L`은 상태에 대한 동치 관계이므로 반사적이고, 대칭적이며, 추이적입니다.

이 세 보조정리(`pub_equiv_refl`, `pub_equiv_sym`, `pub_equiv_trans`)는 {ref "Noninterference"}[Noninterference] 장에서 증명했습니다.

공개 동치인 두 초기 상태 `s₁`과 `s₂`에서 출발해 종료하는 임의의 두 프로그램 실행에 대해, 얻어진 최종 상태 `s₁'`과 `s₂'` 역시 공개 동치이면 프로그램 `c`는 (종료 비민감) _비간섭적_입니다.

```coq
Print noninterferent_com. (*
fun L c ⇒ ∀ s1 s2 s1' s2',
  pub_equiv L s1 s2 →
  s1 =[ c ]=> s1' →
  s2 =[ c ]=> s2' →
  pub_equiv L s1' s2'.
*)
```

직관적으로 말하면, 초기 상태에서 비밀 변수의 값을 바꾸더라도(`pub_equiv` `L` `s₁` `s₂`가 허용하는 대로) 공개 변수의 최종 값은 바뀌지 않아야 합니다(`pub_equiv` `L` `s₁'` `s₂'`가 요구하는 대로).

예를 들어 ({ref "Noninterference"}[Noninterference]에서 가져온) 다음 명령을 생각해 봅시다.

```coq
Print secure_com. (* = <{ X := X+1; Y := (X-1)+Y*2 }> *)
```

변수 `X`는 공개이고 변수 `Y`는 비밀이라고 가정하고, `secure_com`에 대한 비간섭성을 다음과 같이 진술했습니다.

```coq (links := 2)
Print LXP. (* = (X !-> public; __ !-> secret) *)

Check noninterferent_secure_com_a_bit_harder :
  noninterferent_com LXP secure_com.
```

우리는 이미 ({ref "Noninterference"}[Noninterference]에서) 의미론을 직접 사용해 `secure_com`이 실제로 비간섭적임을 증명했습니다. 하지만 그 증명은 수작업이었습니다. 이 장에서는 타입이 올바른 모든 프로그램에 대해 비간섭성을 강제하는 여러 _정보 흐름 제어_(information-flow control, IFC) 타입 시스템을 사용해, 이 증명을 구문적으로, 그리고 자동으로 해낼 수 있음을 보이겠습니다 {anchorRef "Bib-Sabelfeld-and_Myers_2003"}[\[Sabelfeld and Myers 2003\]].

IFC 타입 시스템이 어떤 종류의 정보 누출을 막아야 하는지 이해하기 위해, 비간섭적이지 _않은_ 프로그램들을 살펴봅시다. 예를 들어 비밀 변수의 내용을 읽어서 그것으로 공개 변수의 값을 바꾸는 프로그램은 비간섭적일 가능성이 낮습니다. 이것을 _명시적 흐름_(explicit flow)이라고 부르며, 우리의 타입 시스템은 모두 명시적 흐름을 _전부_ 막습니다.

다음은 명시적 흐름이 있는 프로그램인데, 이 경우에는 그 때문에 비간섭성이 깨집니다(이것도 {ref "Noninterference"}[Noninterference]에서 증명했습니다).

```coq (links := 3)
Print insecure_com1.
(* = <{ X := Y+1; (* <- 나쁜 명시적 흐름! *)
        Y := (X-1)+Y*2 }> *)

Lemma interferent_com_insecure_com1 :
  ¬noninterferent_com LXP insecure_com1.
Proof.
  unfold noninterferent_com, insecure_com1. intros Hni.
  assert (H₁ : (Y !-> 0) =[ X := Y+1; Y := (X-1)+Y×2 ]=>
               (Y !-> 0; X !-> 1; Y !-> 0)).
  { eapply E_Seq; apply E_Asgn; reflexivity. }
  assert (H₂ : (Y !-> 1) =[ X := Y+1; Y := (X-1)+Y×2 ]=>
               (Y !-> 3; X !-> 2; Y !-> 1)).
  { eapply E_Seq; apply E_Asgn; reflexivity. }
  assert (Heq : pub_equiv LXP (Y !-> 0) (Y !-> 1)).
  { intros x Hx. apply LXP_public in Hx. subst. reflexivity. }
  specialize (Hni _ _ _ _ Heq H₁ H₂ X LXPX).
  (* X의 최종 값을 계산하면 모순 1 = 2가 나옵니다 *)
  unfold t_update in Hni. simpl in Hni. discriminate Hni.
Qed.
```

하지만 명시적 흐름만이 비밀을 누출하는 유일한 방법은 아닙니다. 비밀에 따라 분기한 다음 공개 변수에 대입하는 식으로, 프로그램의 제어 흐름을 이용해서도 비밀을 누출할 수 있습니다. 이런 누출을 _암묵적 흐름_(implicit flow)이라고 부릅니다.

```coq
Print insecure_com2.
(* = <{ if Y = 0
        then Y := 42
        else X := X+1 (* <- 나쁜 암묵적 흐름! *)
        end }> *)
```

여기서 `X`에 대입하는 식 `X+1`은 공개 정보이지만, 이 대입은 비밀 조건 `Y` `=` `0`에 따라 분기한 뒤에 일어나므로 `Y`의 값에 대한 정보를 간접적으로 누출하게 됩니다. 이 경우 `X`가 증가했다면 `Y`의 값이 `0`이 아니라는 것을 추론할 수 있습니다. 이 프로그램은 안전하지 않으므로 우리의 타입 시스템에서 거부됩니다. 우리의 타입 시스템은 암묵적 흐름도 _전부_ 막음으로써 비간섭성을 강제합니다.

```coq (links := 4)
Lemma interferent_insecure_com2_a_bit_harder :
  ¬noninterferent_com LXP insecure_com2.
Proof.
  unfold noninterferent_com, insecure_com2. intros Hni.
  assert (H₁ : (Y !-> 0) =[ if Y = 0 then Y := 42 else X := X+1 end ]=>
               (Y !-> 42; Y !-> 0)).
  { apply E_IfTrue; [reflexivity | apply E_Asgn; reflexivity]. }
  assert (H₂ : (Y !-> 1) =[ if Y = 0 then Y := 42 else X := X+1 end ]=>
               (X !-> 1; Y !-> 1)).
  { apply E_IfFalse; [reflexivity | apply E_Asgn; reflexivity]. }
  assert (Heq : pub_equiv LXP (Y !-> 0) (Y !-> 1)).
  { intros x Hx. apply LXP_public in Hx. subst. reflexivity. }
  specialize (Hni _ _ _ _ Heq H₁ H₂ X LXPX).
  (* X의 최종 값을 계산하면 모순 0 = 1이 나옵니다 *)
  unfold t_update in Hni. simpl in Hni. discriminate Hni.
Qed.
```

우리의 비간섭성 정리들은 명시적 흐름과 암묵적 흐름을 모두 막는 것이 비간섭성을 강제하는 데 _충분_하다는 것을 보여 줄 것입니다.

하지만 모든 명시적·암묵적 흐름이 비간섭성을 깨는 것은 아닙니다. 다음 프로그램은 명시적 흐름과 암묵적 흐름을 둘 다 담고 있는데도 비간섭적입니다.

```coq (links := 5)
Definition secure_com2 :=
  <{ if Y = 0
     then X := Y (* <- 무해한 명시적 흐름 *)
     else X := 0 (* <- 무해한 암묵적 흐름 *)
     end }>.
```

명시적 흐름과 암묵적 흐름이 있지만, 이 프로그램은 언제나 `X`에 `0`을 대입하므로 아무 비밀도 누출되지 않습니다. 먼저 이 프로그램이 언제나 `X`를 `0`으로 설정된 채로 남긴다는 것을 의미론적으로 증명합니다.

```coq (links := 6)
Lemma secure_com2_leaves_X_eq_0 : ∀ s s',
  s =[ secure_com2 ]=> s' → s' X = 0.
Proof.
  unfold secure_com2. intros s s' H.
  invert H.
  - (* then 분기: X := Y이지만, 조건이 Y = 0이라고 말해 줍니다 *)
    invert H₆. simpl. rewrite t_update_eq.
    simpl in H₅. rewrite Nat.eqb_eq in H₅. apply H₅.
  - (* else 분기: X := 0 *)
    invert H₆. simpl. rewrite t_update_eq. reflexivity.
Qed.
```

이로부터 `secure_com2`가 비간섭적이라는 사실이 따라 나옵니다.

```coq (links := 7)
Lemma noninterference_secure_com2 :
  noninterferent_com LXP secure_com2.
Proof.
  unfold noninterferent_com, pub_equiv.
  intros s₁ s₂ s₁' s₂' H H₁ H₂ x Hx.
  (* LXP_public은 Noninterference 장에서 증명했습니다 *)
  apply LXP_public in Hx. subst.
  apply secure_com2_leaves_X_eq_0 in H₁. rewrite H₁.
  apply secure_com2_leaves_X_eq_0 in H₂. rewrite H₂.
  reflexivity.
Qed.
```

그래도 우리의 타입 시스템은 명시적 흐름이나 암묵적 흐름을 하나라도 담고 있는 프로그램은 거부하며, 이 프로그램도 예외가 아닙니다. 인생이란 그런 거죠(C'est la vie)! 프로그램의 자명하지 않은 의미론적 성질을 정적으로 보장하는 것은 결정 불가능하며(라이스 정리), 비간섭성은 분명히 자명하지 않은 성질이므로 정적으로 과대 근사(overapproximate)할 수밖에 없습니다.

## 연습문제: 별 2개, 표준 (noninterferent\_secure\_com1')
%%%
tag := "StaticIFC-lab48"
number := false
%%%

위에서 보았듯이 모든 명시적 흐름이 비간섭성을 깨는 것은 아닙니다. 또 다른 예로, `insecure_com1`을 변형한 다음 프로그램은 명시적 흐름이 있는데도 비간섭적입니다. 그 이유는 변수 `X`가 이후의 대입에서 공개 정보로 덮어쓰이고, 우리의 비간섭성 공격자는 공개 변수의 _최종_ 값만 관측하기 때문입니다.

```coq (links := 8)
Definition secure_com1' : com :=
  <{ X := Y+1; (* <- 무해한 명시적 흐름 *)
     Y := X+Y×2;
     X := 42 (* <- X는 나중에 덮어쓰입니다 *) }>.
```

모든 실행에서 `X`의 최종 값이 상수 `42`임을 증명하세요.

```coq (links := 9)
Lemma secure_com1'_leaves_X_eq_42 : ∀ s s',
  s =[ secure_com1' ]=> s' → s' X = 42.
Proof.
  (* 여기를 채우세요 *) Admitted.
```

이것을 이용해 `secure_com1'`이 비간섭적임을 증명하세요.

```coq (links := 10)
Lemma noninterferent_secure_com1' :
  noninterferent_com LXP secure_com1'.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

# 식에 레이블을 붙이는 타입 시스템
%%%
tag := "StaticIFC-lab49"
file := "Type-system-for-labeling-expressions"
number := false
%%%

비간섭성을 정적으로 강제하기 위해, 명시적 흐름과 암묵적 흐름을 모두 막는 IFC 타입 시스템을 만들어 보겠습니다.

이런 타입 시스템의 간단한 구성 요소인, 산술식을 위한 IFC 타입 시스템부터 시작해 봅시다. 타이핑 판단 `L` `⊢a-` `a` ∈ `l`은 산술식 `a`의 레이블 `l`을 그 식이 읽는 변수들의 레이블로 규정합니다.

특히 `L` `⊢a-` `a` ∈ `public`은 식 `a`가 공개 변수만 읽으므로 공개 값을 계산한다는 뜻입니다. `L` `⊢a-` `a` ∈ `secret`은 식 `a`가 어떤 비밀 변수를 읽으므로 비밀에 의존할 수도 있는 값을 계산한다는 뜻입니다.

몇 가지 예를 들어 보겠습니다.

* 상수 `n`의 레이블은 `public`이므로 `L` `⊢a-` `n` ∈ `public`입니다.

* 변수 `X`는 L에서 그 레이블을 조회하기만 하면 되므로 `L` `⊢a-` `X` ∈ `(L` `X)`입니다.

* 그런데 레이블이 `l₁`인 변수 `X₁`과 레이블이 `l₂`인 변수 `X₂`가 있을 때, `X₁` `+` `X₂`의 레이블은 무엇이어야 할까요?

## 레이블 결합하기
%%%
tag := "StaticIFC-lab50"
number := false
%%%

두 부분식의 레이블을 결합하는 방법이 필요합니다. 이것을 두 레이블의 _조인_(join), 또는 최소 상계(least upper bound)라고 부릅니다.

```coq (links := 11)
Definition join (l₁ l₂ : label) : label :=
  match l₁ with
  | public ⇒ l₂
  | secret ⇒ secret
  end.
```

레이블이 `l₁`인 식 `e₁`과 레이블이 `l₂`인 식 `e₂`를 더하면, 덧셈 결과의 레이블은 `join` `l₁` `l₂`가 됩니다. 이 레이블은 `l₁`이 공개이고 _그리고_ `l₂`도 공개일 때 그리고 그때에만 공개입니다.

```coq (links := 12)
Lemma join_public_iff : ∀ {l₁ l₂},
  join l₁ l₂ = public ↔ l₁ = public ∧ l₂ = public.
Proof.
  intros [|] [|]; split; intros H; try discriminate H;
    try destruct H; auto.
Qed.
```

`join` 연산은 교환 법칙, 결합 법칙, 멱등 법칙을 만족하므로, 레이블들은 `join`과 함께 _조인 반격자_(join-semilattice)를 이룹니다.

```coq (links := 13)
Lemma join_commutative : ∀ {l₁ l₂},
  join l₁ l₂ = join l₂ l₁.
Proof. intros l₁ l₂. destruct l₁; destruct l₂; reflexivity. Qed.

Lemma join_assoc : ∀ {l₁ l₂ l₃},
  join l₁ (join l₂ l₃) = join (join l₁ l₂) l₃.
Proof. intros l₁ l₂ l₃. destruct l₁; reflexivity. Qed.

Lemma join_idem : ∀ {l},
  join l l = l.
Proof. intros [|]; reflexivity. Qed.

Lemma join_public : ∀ {l₁ l₂},
  join l₁ l₂ = public → l₁ = public ∧ l₂ = public.
Proof. intros l₁ l₂ H. apply join_public_iff. apply H. Qed.

Lemma join_public_l : ∀ {l},
  join public l = l.
Proof. reflexivity. Qed.

Lemma join_public_r : ∀ {l},
  join l public = l.
Proof. intros l. rewrite join_commutative. reflexivity. Qed.

Lemma join_secret_l : ∀ {l},
  join secret l = secret.
Proof. reflexivity. Qed.

Lemma join_secret_r : ∀ {l},
  join l secret = secret.
Proof. intros l. rewrite join_commutative. reflexivity. Qed.
```

## 산술식의 타이핑
%%%
tag := "StaticIFC-lab51"
number := false
%%%

이제 산술식에 대한 IFC 타이핑 관계 `L` `⊢a-` `a` ∈ `l`의 규칙들을 정의합니다. 이 관계는 "레이블 맵 `L`이 주어졌을 때 식 `a`는 레이블 `l`을 가진다"라고 읽습니다.

```
----------------  (T_Num)
L ⊢a- n ∈ public
```

```
-------------  (T_Id)
L ⊢a- X ∈ L X
```

```
L ⊢a- a₁ ∈ l₁    L ⊢a- a₂ ∈ l₂
------------------------------  (T_Plus)
   L ⊢a- a₁+a₂ ∈ join l₁ l₂
```

```
L ⊢a- a₁ ∈ l₁    L ⊢a- a₂ ∈ l₂
------------------------------  (T_Minus)
   L ⊢a- a₁-a₂ ∈ join l₁ l₂
```

```
L ⊢a- a₁ ∈ l₁    L ⊢a- a₂ ∈ l₂
------------------------------  (T_Mult)
   L ⊢a- a₁*a₂ ∈ join l₁ l₂
```

```coq (links := 14)
Reserved Notation "L '⊢a-' a ∈ l" (at level 40).

Inductive aexp_has_label (L:label_map) : aexp → label → Prop :=
  | T_Num : ∀ n,
       L ⊢a- (ANum n) \in public
  | T_Id : ∀ X,
       L ⊢a- (AId X) \in (L X)
  | T_Plus : ∀ a₁ l₁ a₂ l₂,
       L ⊢a- a₁ \in l₁ →
       L ⊢a- a₂ \in l₂ →
       L ⊢a- <{ a₁ + a₂ }> \in (join l₁ l₂)
  | T_Minus : ∀ a₁ l₁ a₂ l₂,
       L ⊢a- a₁ \in l₁ →
       L ⊢a- a₂ \in l₂ →
       L ⊢a- <{ a₁ - a₂ }> \in (join l₁ l₂)
  | T_Mult : ∀ a₁ l₁ a₂ l₂,
       L ⊢a- a₁ \in l₁ →
       L ⊢a- a₂ \in l₂ →
       L ⊢a- <{ a₁ × a₂ }> \in (join l₁ l₂)

where "L '⊢a-' a '∈' l" := (aexp_has_label L a l).
```

## 산술식의 레이블 계산하기
%%%
tag := "StaticIFC-lab52"
number := false
%%%

식이 어떤 레이블을 가지는 경우를 귀납적 관계로 _명세_하는 것을 넘어, 식의 레이블을 쉽게 _계산_할 수도 있습니다.

```coq (links := 15)
Fixpoint label_of_aexp (L:label_map) (a:aexp) : label :=
  match a with
  | ANum n ⇒ public
  | AId X ⇒ L X
  | <{ a₁ + a₂ }>
  | <{ a₁ - a₂ }>
  | <{ a₁ × a₂ }> ⇒ join (label_of_aexp L a₁) (label_of_aexp L a₂)
  end.

Lemma label_of_aexp_sound : ∀ L a,
    L ⊢a- a \in label_of_aexp L a.
Proof. intros L a. induction a; constructor; eauto. Qed.

Lemma label_of_aexp_unique : ∀ L a l,
  L ⊢a- a \in l →
  l = label_of_aexp L a.
Proof.
  intros L a l H. induction H; simpl in *; subst; auto.
Qed.
```

## 산술식에 대한 타이핑에 의한 비간섭성
%%%
tag := "StaticIFC-lab53"
number := false
%%%

```coq (links := 16)
Theorem noninterferent_aexp : ∀ {L s₁ s₂ a},
  pub_equiv L s₁ s₂ →
  L ⊢a- a \in public →
  aeval s₁ a = aeval s₂ a.
Proof.
  intros L s₁ s₂ a Heq Ht. remember public as l.
  induction Ht; simpl.
  - reflexivity.
  - apply Heq. apply Heql.
  - destruct (join_public Heql) as [H₁ H₂].
    rewrite (IHHt1 H₁). rewrite (IHHt2 H₂). reflexivity.
  - destruct (join_public Heql) as [H₁ H₂].
    rewrite (IHHt1 H₁). rewrite (IHHt2 H₂). reflexivity.
  - destruct (join_public Heql) as [H₁ H₂].
    rewrite (IHHt1 H₁). rewrite (IHHt2 H₂). reflexivity.
Qed.
```

## 불리언 식의 타이핑
%%%
tag := "StaticIFC-lab54"
number := false
%%%

```
-------------------  (T_True)
L ⊢b- true ∈ public
```

```
--------------------  (T_False)
L ⊢b- false ∈ public
```

```
L ⊢a- a₁ ∈ l₁    L ⊢a- a₂ ∈ l₂
------------------------------  (T_Eq)
   L ⊢b- a₁=a₂ ∈ join l₁ l₂
```

```
    ...
L ⊢b- b ∈ l
------------  (T_Not)
L ⊢b- ~b ∈ l
```

```
L ⊢b- b₁ ∈ l₁    L ⊢b- b₂ ∈ l₂
------------------------------  (T_And)
  L ⊢b- b₁&&b₂ ∈ join l₁ l₂
```

```coq (links := 17)
Reserved Notation "L '⊢b-' b ∈ l" (at level 40).

Inductive bexp_has_label (L:label_map) : bexp → label → Prop :=
  | T_True :
       L ⊢b- <{ true }> \in public
  | T_False :
       L ⊢b- <{ false }> \in public
  | T_Eq : ∀ a₁ l₁ a₂ l₂,
       L ⊢a- a₁ \in l₁ →
       L ⊢a- a₂ \in l₂ →
       L ⊢b- <{ a₁ = a₂ }> \in (join l₁ l₂)
  | T_Neq : ∀ a₁ l₁ a₂ l₂,
       L ⊢a- a₁ \in l₁ →
       L ⊢a- a₂ \in l₂ →
       L ⊢b- <{ a₁ ≠ a₂ }> \in (join l₁ l₂)
  | T_Le : ∀ a₁ l₁ a₂ l₂,
       L ⊢a- a₁ \in l₁ →
       L ⊢a- a₂ \in l₂ →
       L ⊢b- <{ a₁ ≤ a₂ }> \in (join l₁ l₂)
  | T_Gt : ∀ a₁ l₁ a₂ l₂,
       L ⊢a- a₁ \in l₁ →
       L ⊢a- a₂ \in l₂ →
       L ⊢b- <{ a₁ > a₂ }> \in (join l₁ l₂)
  | T_Not : ∀ b l,
       L ⊢b- b \in l →
       L ⊢b- <{ ¬b }> \in l
  | T_And : ∀ b₁ l₁ b₂ l₂,
       L ⊢b- b₁ \in l₁ →
       L ⊢b- b₂ \in l₂ →
       L ⊢b- <{ b₁ && b₂ }> \in (join l₁ l₂)

where "L '⊢b-' b '∈' l" := (bexp_has_label L b l).
```

## 불리언 식의 레이블 계산하기
%%%
tag := "StaticIFC-lab55"
number := false
%%%

```coq (links := 18)
Fixpoint label_of_bexp (L:label_map) (a:bexp) : label :=
  match a with
  | <{ true }> | <{ false }> ⇒ public
  | <{ a₁ = a₂ }>
  | <{ a₁ ≠ a₂ }>
  | <{ a₁ ≤ a₂ }>
  | <{ a₁ > a₂ }> ⇒ join (label_of_aexp L a₁) (label_of_aexp L a₂)
  | <{ ¬b }> ⇒ label_of_bexp L b
  | <{ b₁ && b₂ }> ⇒ join (label_of_bexp L b₁) (label_of_bexp L b₂)
  end.

Lemma label_of_bexp_sound : ∀ L b,
    L ⊢b- b \in label_of_bexp L b.
Proof.
  intros L b. induction b; constructor;
    eauto using label_of_aexp_sound. Qed.

Lemma label_of_bexp_unique : ∀ L b l,
  L ⊢b- b \in l →
  l = label_of_bexp L b.
Proof.
  intros L a l H.
  induction H as [ | | a₁ l₁ a₂ l₂ H₁ H₂
                     | a₁ l₁ a₂ l₂ H₁ H₂
                     | a₁ l₁ a₂ l₂ H₁ H₂
                     | a₁ l₁ a₂ l₂ H₁ H₂
                     | b l H₁
                     | b₁ l₁ b₂ l₂ H₁ H₂];
  try apply label_of_aexp_unique in H₁;
  try apply label_of_aexp_unique in H₂; subst; reflexivity.
Qed.
```

## 불리언 식에 대한 타이핑에 의한 비간섭성
%%%
tag := "StaticIFC-lab56"
number := false
%%%

```coq (links := 19)
Theorem noninterferent_bexp : ∀ {L s₁ s₂ b},
  pub_equiv L s₁ s₂ →
  L ⊢b- b \in public →
  beval s₁ b = beval s₂ b.
Proof.
  intros L s₁ s₂ b Heq Ht. remember public as l.
  induction Ht; simpl; try reflexivity;
    try (destruct (join_public Heql) as [H₁ H₂];
         rewrite H₁ in *; rewrite H₂ in *).
  - rewrite (noninterferent_aexp Heq H).
    rewrite (noninterferent_aexp Heq H₀).
    reflexivity.
  - rewrite (noninterferent_aexp Heq H).
    rewrite (noninterferent_aexp Heq H₀).
    reflexivity.
  - rewrite (noninterferent_aexp Heq H).
    rewrite (noninterferent_aexp Heq H₀).
    reflexivity.
  - rewrite (noninterferent_aexp Heq H).
    rewrite (noninterferent_aexp Heq H₀).
    reflexivity.
  - rewrite (IHHt Heql). reflexivity.
  - rewrite (IHHt1 Logic.eq_refl).
    rewrite (IHHt2 Logic.eq_refl). reflexivity.
Qed.
```

# 비밀에 따른 분기를 막는 제한적인 타입 시스템
%%%
tag := "StaticIFC-lab57"
file := "Restrictive-type-system-preventing-branching-on-secrets"
number := false
%%%

명령에 대해서는 비밀에 따른 분기를 전혀 허용하지 않는 간단한 타입 시스템부터 시작합니다. 이 제약은 아주 강력해서 그것만으로 모든 암묵적 흐름을 막아 줍니다.

대입에서 명시적 흐름을 막으려면, 레이블이 `l₁`인 식에서 레이블이 `l₂`인 변수로 정보가 흘러도 되는 때가 언제인지 정의해야 합니다.

```coq (links := 20)
Definition can_flow (la lx : label) : bool :=
  match la, lx with
  | secret, public ⇒ false
  | _, _ ⇒ true
  end.
```

`can_flow` `la` `lx`는 `la` `=` `secret`이고 `lx` `=` `public`일 때만 `false`이며, 이로써 비밀 식의 값이 공개 변수에 대입되는 것을 금지합니다. 공개 정보는 어디로든 흐를 수 있고, 비밀 정보는 비밀 변수로 흐를 수 있습니다.

형식적으로, `can_flow` `l₁` `l₂`는 출발 레이블 `l₁`이 공개이거나 도착 레이블 `l₂`가 비밀일 때 정확히 성립합니다. 아래에서는 이 특성화를 이용해, 대입이 우리의 타입 시스템에서 왜 받아들여졌는지에 따라 경우를 나눕니다.

```coq (links := 21)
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

Lemma can_flow_secret_l : ∀ {l},
  can_flow secret l = true → l = secret.
Proof.
  intros l H. destruct l.
  - discriminate H.
  - reflexivity.
Qed.

Lemma can_flow_refl : ∀ {l},
  can_flow l l = true.
Proof. intros [|]; reflexivity. Qed.

Lemma can_flow_trans : ∀ {l₁ l₂ l₃},
  can_flow l₁ l₂ = true →
  can_flow l₂ l₃ = true →
  can_flow l₁ l₃ = true.
Proof. intros l₁ l₂ l₃ H₁₂ H₂₃.
  destruct l₁; destruct l₂; simpl in *; auto. discriminate H₁₂. Qed.

Lemma can_flow_join_1 : ∀ {l₁ l₂ l},
  can_flow (join l₁ l₂) l = true →
  can_flow l₁ l = true.
Proof. intros l₁ l₂ l. destruct l₁; [reflexivity | auto ]. Qed.

Lemma can_flow_join_2 : ∀ {l₁ l₂ l},
  can_flow (join l₁ l₂) l = true →
  can_flow l₂ l = true.
Proof. intros l₁ l₂ l. destruct l₁; auto. destruct l₂; auto. Qed.

Lemma can_flow_join_l : ∀ {l₁ l₂ l},
  can_flow l₁ l = true →
  can_flow l₂ l = true →
  can_flow (join l₁ l₂) l = true.
Proof. intros l₁ l₂ l H₁ H₂. destruct l₁; simpl in *; auto. Qed.

Lemma can_flow_join_r₁ : ∀ {l l₁ l₂},
  can_flow l l₁ = true →
  can_flow l (join l₁ l₂) = true.
Proof. intros l l₁ l₂ H. destruct l; destruct l₁; simpl in *; auto.
       discriminate H. Qed.

Lemma can_flow_join_r₂ : ∀ {l l₁ l₂},
  can_flow l l₂ = true →
  can_flow l (join l₁ l₂) = true.
Proof. intros l l₁ l₂ H. destruct l; destruct l₁; simpl in *; auto. Qed.
```

명령에 대해서는 앞의 관계들을 이용해 `cf_well_typed` 관계를 다음 규칙들로 귀납적으로 정의합니다.

```
-----------  (CFWT_Skip)
L ⊢cf- skip
```

```
L ⊢a- a ∈ la   can_flow la (L X) = true
---------------------------------------  (CFWT_Asgn)
             L ⊢cf- X := a
```

```
L ⊢cf- c₁    L ⊢cf- c₂
----------------------  (CFWT_Seq)
     L ⊢cf- c₁;c₂
```

```
L ⊢b- b ∈ public    L ⊢cf- c₁    L ⊢cf- c₂
------------------------------------------  (CFWT_If)
     L ⊢cf- if b then c₁ else c₂ end
```

```
L ⊢b- b ∈ public    L ⊢cf- c
----------------------------  (CFWT_While)
  L ⊢cf- while b do c end
```

직관적으로, 명시적 흐름은 대입 규칙의 `can_flow` 요구 조건으로 막고, 암묵적 흐름은 `if`와 `while`의 불리언 조건이 공개 식이어야 한다는 요구 조건으로 막습니다.

```coq (links := 22)
Reserved Notation "L '⊢cf-' c" (at level 40).

Inductive cf_well_typed (L:label_map) : com → Prop :=
  | CFWT_Com :
      L ⊢cf- <{ skip }>
  | CFWT_Asgn : ∀ X a la,
      L ⊢a- a \in la →
      can_flow la (L X) = true →
      L ⊢cf- <{ X := a }>
  | CFWT_Seq : ∀ c₁ c₂,
      L ⊢cf- c₁ →
      L ⊢cf- c₂ →
      L ⊢cf- <{ c₁ ; c₂ }>
  | CFWT_If : ∀ b c₁ c₂,
      L ⊢b- b \in public →
      L ⊢cf- c₁ →
      L ⊢cf- c₂ →
      L ⊢cf- <{ if b then c₁ else c₂ end }>
  | CFWT_While : ∀ b c₁,
      L ⊢b- b \in public →
      L ⊢cf- c₁ →
      L ⊢cf- <{ while b do c₁ end }>

where "L '⊢cf-' c" := (cf_well_typed L c).
```

## `cf_well_typed`의 타입 검사기
%%%
tag := "StaticIFC-lab58"
number := false
%%%

```coq (links := 23)
Fixpoint cf_type_checker (L:label_map) (c:com) : bool :=
  match c with
  | <{ skip }> ⇒ true
  | <{ X := a }> ⇒ can_flow (label_of_aexp L a) (L X)
  | <{ c₁ ; c₂ }> ⇒ cf_type_checker L c₁ && cf_type_checker L c₂
  | <{ if b then c₁ else c₂ end }> ⇒
      (label_of_bexp L b =? public) &&
      cf_type_checker L c₁ && cf_type_checker L c₂
  | <{ while b do c₁ end }> ⇒
      (label_of_bexp L b =? public) && cf_type_checker L c₁
  end.
```

이 타입 검사기는 `cf_well_typed` 관계에 대해 건전하고 완전합니다(하지만 앞에서 설명했듯이 비간섭성에 대해서는 완전할 수 없습니다).

```coq (links := 24)
Lemma cf_type_checker_sound : ∀ L c,
  cf_type_checker L c = true →
  L ⊢cf- c.
Proof.
  intros L c. induction c; simpl in *; econstructor;
    try rewrite andb_true_iff in *; try tauto;
    eauto using label_of_aexp_sound, label_of_bexp_sound.
  - destruct H as [H₁ H₂]. rewrite andb_true_iff in H₁; try tauto.
    destruct H₁ as [H₁₁ H₁₂]. apply label_eqb_eq in H₁₁.
    rewrite <- H₁₁. apply label_of_bexp_sound.
  - destruct H as [H₁ H₂]. rewrite andb_true_iff in H₁; tauto.
  - destruct H as [H₁ H₂]. apply label_eqb_eq in H₁.
    rewrite <- H₁. apply label_of_bexp_sound.
Qed.
```

위 증명에서는 `econstructor` 택틱을 사용하는데, 이 택틱은 `constructor`와 `eapply`를 섞어 놓은 것으로 볼 수 있습니다. `constructor`처럼 목표에 성공적으로 적용되는 첫 번째 생성자를 적용합니다. `eapply`처럼, 적용한 생성자의 전칭 양화된 변수를 모두 곧바로 인스턴스화할 필요는 없고, 대신 존재 변수로 남겨 두었다가 나중에(예를 들어 `eassumption`이나 `eauto`로) 인스턴스화할 수 있습니다. 이 장에서는 이 택틱을 `eexists`와 함께 많이 사용합니다. `eexists`는 존재 변수를 도입해서 존재 양화사의 증인을 제시하는 일을 뒤로 미룹니다.

```coq (links := 25)
Lemma cf_type_checker_complete : ∀ L c,
  cf_type_checker L c = false →
  ~(L ⊢cf- c).
Proof.
  intros L c H Hc. induction Hc; simpl in *;
    try rewrite andb_false_iff in *;
    try tauto; try congruence.
  - apply label_of_aexp_unique in H₀.
    rewrite H₀ in ×. congruence.
  - destruct H; eauto. rewrite andb_false_iff in H.
    destruct H; eauto. rewrite label_eqb_neq in H.
    apply label_of_bexp_unique in H₀. congruence.
  - destruct H; eauto. rewrite label_eqb_neq in H.
    apply label_of_bexp_unique in H₀. congruence.
Qed.
```

우리의 타입 검사기는 `cf_well_typed` 관계에 대해 건전하고 완전하지만, 이 관계 자체는 비간섭성을 건전하게 과대 근사할 뿐(아래에서 증명합니다) 완전하지는 않다는 점에 주목할 만합니다. 따라서 타입 검사기도 비간섭성에 대해서는 완전하지 않지만, 여전히 비간섭성을 증명하는 효율적인 방법을 제공합니다. 우선 타입 검사기를 이용해, 구체적인 프로그램에 대해 `cf_well_typed` 관계가 성립하는지 아닌지를 계산으로 증명해 봅시다.

## `cf_well_typed`인 안전한 프로그램:
%%%
tag := "StaticIFC-lab59"
number := false
%%%

```coq (links := 26)
Example cf_wt_secure_com :
  LXP ⊢cf- <{ X := X+1;  (* 검사: can_flow public public (OK!)  *)
               Y := X+Y×2 (* 검사: can_flow secret secret (OK!)  *)
             }>.
Proof. apply cf_type_checker_sound. reflexivity. Qed.
```

## `cf_well_typed`가 막는 명시적 흐름:
%%%
tag := "StaticIFC-lab60"
number := false
%%%

```coq (links := 27)
Example not_cf_wt_insecure_com1 :
  ~(LXP ⊢cf- <{ X := Y+1;  (* 검사: can_flow secret public (실패!) *)
                 Y := X+Y×2 (* 검사: can_flow secret secret (OK!)  *)
               }>).
Proof. apply cf_type_checker_complete. reflexivity. Qed.
```

## `cf_well_typed`가 막는 암묵적 흐름:
%%%
tag := "StaticIFC-lab61"
number := false
%%%

```coq (links := 28)
Example not_cf_wt_insecure_com2 :
  ~(LXP ⊢cf- <{ if Y=0  (* 검사: L ⊢b- Y=0 ∈ public (실패!) *)
                 then Y := 42
                 else X := X+1 (* <- 나쁜 암묵적 흐름! *)
                 end }>).
Proof. apply cf_type_checker_complete. reflexivity. Qed.
```

## `cf_well_typed`가 강제하는 비간섭성
%%%
tag := "StaticIFC-lab62"
number := false
%%%

먼저 공개 동치성과 상태 갱신을 연결하는 보조정리 몇 개로 시작합니다. 두 상태의 공개 동치성은 두 상태의 한 변수에 _같은_ 값을 대입해도 보존되고, 한쪽에서 _비밀_ 변수를 갱신해도(또는 양쪽에서 _아무_ 두 값으로 갱신해도) 보존됩니다.

```coq (links := 29)
Lemma pub_equiv_update_same : ∀ L s₁ s₂ x v,
  pub_equiv L s₁ s₂ →
  pub_equiv L (x !-> v; s₁) (x !-> v; s₂).
Proof.
  intros L s₁ s₂ x v Heq y Hy. unfold t_update.
  (* 두 쪽은 else 분기에서만 다릅니다 *)
  rewrite (Heq y Hy). reflexivity.
Qed.

Lemma pub_equiv_update_secret_l : ∀ L s₁ s₂ x v,
  pub_equiv L s₁ s₂ →
  L x = secret →
  pub_equiv L (x !-> v; s₁) s₂.
Proof.
  intros L s₁ s₂ x v Heq Hx y Hy.
  (* 비밀인 x는 공개인 y일 수 없습니다 *)
  assert (Hxy : x ≠ y).
  { intro Hc. subst. rewrite Hy in Hx. discriminate Hx. }
  rewrite (t_update_neq _ _ _ _ _ Hxy). apply Heq. apply Hy.
Qed.

Lemma pub_equiv_update_secret_r : ∀ L s₁ s₂ x v,
  pub_equiv L s₁ s₂ →
  L x = secret →
  pub_equiv L s₁ (x !-> v; s₂).
Proof.
  intros L s₁ s₂ x v Heq Hx. apply pub_equiv_sym.
  apply pub_equiv_update_secret_l.
  - apply pub_equiv_sym. apply Heq.
  - apply Hx.
Qed.

Lemma pub_equiv_update_secret : ∀ L s₁ s₂ x v₁ v₂,
  pub_equiv L s₁ s₂ →
  L x = secret →
  pub_equiv L (x !-> v₁; s₁) (x !-> v₂; s₂).
Proof.
  intros L s₁ s₂ x v₁ v₂ Heq Hx.
  apply pub_equiv_update_secret_l.
  - apply pub_equiv_update_secret_r.
    + apply Heq.
    + apply Hx.
  - apply Hx.
Qed.
```

`cf_well_typed`인 명령은 모두 `noninterferent`임을 보입니다.

```coq (links := 30)
Theorem cf_well_typed_noninterferent : ∀ L c,
  L ⊢cf- c →
  noninterferent_com L c.
Proof.
  intros L c Hwt s₁ s₂ s₁' s₂' Heq Heval1 Heval2.
  generalize dependent s₂'. generalize dependent s₂.
  induction Heval1; intros s₂ Heq s₂' Heval2;
    inversion Heval2; inversion Hwt; subst.
  - (* Skip *) assumption.
  - (* Asgn *)
    apply can_flow_true_iff in H₈.
    destruct H₈ as [Hla | Hx].
    + (* la = public: 양쪽 모두 x에 같은 값을 대입합니다 *)
      rewrite Hla in H₇. rewrite (noninterferent_aexp Heq H₇).
      apply pub_equiv_update_same. assumption.
    + (* L x = secret: 대입되는 값은 상관없습니다 *)
      apply pub_equiv_update_secret; assumption.
  - (* Seq *)
    eapply IHHeval1_2; try eassumption.
    eapply IHHeval1_1; eassumption.
  - (* IfTrue + IfTrue *) eapply IHHeval1; eassumption.
  - (* IfTrue + IfFalse - 모순 (타이핑이 막아 줌) *)
    rewrite (noninterferent_bexp Heq H₁₀) in H.
    rewrite H in H₅. discriminate H₅.
  - (* IfFalse + IfTrue - 모순 (타이핑이 막아 줌) *)
    rewrite (noninterferent_bexp Heq H₁₀) in H.
    rewrite H in H₅. discriminate H₅.
  - (* IfFalse + IfFalse *) eapply IHHeval1; eassumption.
  - (* WhileFalse + WhileFalse *) assumption.
  - (* WhileFalse + WhileTrue - 모순 (타이핑이 막아 줌) *)
    rewrite (noninterferent_bexp Heq H₉) in H.
    rewrite H in H₂. discriminate H₂.
  - (* WhileTrue + WhileFalse - 모순 (타이핑이 막아 줌) *)
    rewrite (noninterferent_bexp Heq H₇) in H.
    rewrite H in H₄. discriminate H₄.
  - (* WhileTrue + WhileTrue *)
    eapply IHHeval1_2; try eassumption. eapply IHHeval1_1; eassumption.
Qed.
```

`noninterferent_com`의 정의가 다음과 같았음을 떠올려 봅시다.

```
forall s1 s2 s1' s2',
  pub_equiv L s1 s2 ->
  s1 =[ c ]=> s1' ->
  s2 =[ c ]=> s2' ->
  pub_equiv L s1' s2'.
```

핵심 직관은 두 실행이 "보조를 맞춰" 진행된다는 것입니다. 모든 분기 조건이 공개이도록 강제되므로, 두 실행에서 분기 조건이 같은 불리언 값으로 평가되기 때문입니다.

증명은 `s₁` `=[` `c` `]=>` `s₁'`에 대한 귀납법과 `s₂` `=[` `c` `]=>` `s₂'` 및 `L` `⊢cf-` `c`에 대한 inversion으로 진행합니다. 가장 흥미로운 두 경우의 비형식적 개요는 다음과 같습니다.

* 조건문 경우에는 `c`가 `if` `b` `then` `c₁` `else` `c₂`이고, `L` `⊢cf-` `c₁`, `L` `⊢cf-` `c₂`, 그리고 `L` `⊢b-` `b` ∈ `public`이 성립합니다. 마지막 사실로부터 불리언 식의 비간섭성을 적용해 `beval` `s₁` `b` `=` `beval` `s₂` `b`임을 보일 수 있습니다. 둘 다 `true`이면 `c₁`에 대한 귀납 가설을, 둘 다 거짓이면 `c₂`에 대한 귀납 가설을 사용해 결론을 내립니다.

* 대입 경우에는 `c`가 `X` `:=` `a`이고, `L` `⊢a-` `a` ∈ `la`와 `can_flow` `la` `(L` `X)` `=` `true`가 성립합니다. 마지막 것은 보조정리 `can_flow_true_iff`에 의해 `la` `=` `public` `∨` `L` `X` `=` `secret`으로 풀어 쓸 수 있습니다.

  `la` `=` `public`이면 산술식의 비간섭성에 의해 `aeval` `s₁` `a` `=` `aeval` `s₂` `a`이므로 X에 같은 값을 대입하게 됩니다. 초기 상태들이 공개 동치였으므로 최종 상태들도 공개 동치가 됩니다. 형식적으로는 이 경우에 위의 보조정리 `pub_equiv_update_same`을 사용합니다.

  `L` `X` `=` `secret`이면 `X`에 대입하는 값은 최종 상태들이 `pub_equiv`인지를 판정하는 데 아무 상관이 없습니다. 형식적으로는 이 경우에 위의 보조정리 `pub_equiv_update_secret`을 사용합니다.

## 비간섭성만을 위해서는 너무 강한 `cf_well_typed`
%%%
tag := "StaticIFC-lab63"
number := false
%%%

방금 `cf_well_typed`가 비간섭성을 함의한다는 것을 증명했지만, 비간섭성만을 강제하기에는 이 타입 시스템이 너무 제한적입니다. 예를 들어 다음 프로그램은 단지 비밀에 따라 분기한다는 이유만으로 이 타입 시스템에서 거부됩니다.

### 연습문제: 별 1개, 표준 (not\_cf\_wt\_noninterferent\_com)
%%%
tag := "StaticIFC-lab64"
number := false
%%%

타입 검사기를 이용해 다음 프로그램이 `cf_well_typed`가 아님을 증명하세요(힌트: 아주 쉽게 증명할 수 있습니다. 막히면 위의 예제들을 참고하세요).

```coq (links := 31)
Example not_cf_wt_noninterferent_com :
  ~(LXP ⊢cf- <{ if Y=0 (* 검사: L ⊢b- Y=0 ∈ public (실패!) *)
                 then Z := 0
                 else skip
                 end }>).
Proof. (* 여기를 채우세요 *) Admitted.
☐
```

하지만 이 프로그램에는 명시적 흐름도 암묵적 흐름도 없으므로(대입되는 변수 `Z`가 비밀이기 때문입니다) 직관적으로 안전합니다.

조금만 더 수고하면 이를 형식적으로 증명할 수 있습니다.

```coq (links := 32)
Example not_cf_wt_noninterferent_com_is_noninterferent:
  noninterferent_com LXP <{ if Y=0
                             then Z := 0
                             else skip
                             end }>.
Proof.
  unfold noninterferent_com.
  intros s₁ s₂ s₁' s₂' H red1 red2.
  invert red1; invert red2; invert H₆; invert H₈.
  - (* 두 실행 모두 비밀인 Z에 대입합니다 *)
    apply pub_equiv_update_secret; [apply H | reflexivity].
  - (* 첫 번째 실행만 Z에 대입합니다 *)
    apply pub_equiv_update_secret_l; [apply H | reflexivity].
  - (* 두 번째 실행만 Z에 대입합니다 *)
    apply pub_equiv_update_secret_r; [apply H | reflexivity].
  - (* 어느 실행도 대입하지 않으므로 상태가 바뀌지 않습니다 *)
    apply H.
Qed.
```

나중에 `cf_well_typed`가 비간섭성뿐 아니라 제어 흐름 보안(Control Flow security)이라는 보안 개념도 강제한다는 것을 보일 것입니다. 제어 흐름 보안은 일부 부채널 공격을 막아 주며, 암호학적 상수 시간의 기반이 되기도 합니다.

# 비밀에 따른 분기를 허용하는 IFC 타입 시스템
%%%
tag := "StaticIFC-lab65"
file := "IFC-type-system-allowing-branching-on-secrets"
number := false
%%%

이제 비밀에 따른 분기를 허용하는, 비간섭성을 위한 더 관대한 타입 시스템을 살펴봅시다 {anchorRef "Bib-Volpano-et_al_1996"}[\[Volpano et al 1996\]].

이제 암묵적 흐름을 막으려면 비밀에 따라 분기했는지를 추적해야 합니다. 이를 위해 _프로그램 카운터_(`pc`) 레이블을 사용합니다. 이 레이블은 실행의 현재 지점에 이르기까지 거쳐 온 분기들의 레이블을 (조인으로 합쳐서) 기록합니다.

```
-----------------  (NIWT_Skip)
L ;; pc ⊢ni- skip
```

```
L ⊢a- a ∈ la   can_flow (join pc la) (L X) = true
-------------------------------------------------  (NIWT_Asgn)
               L ;; pc ⊢ni- X := a
```

```
L ;; pc ⊢ni- c₁    L ;; pc ⊢ni- c₂
----------------------------------  (NIWT_Seq)
        L ;; pc ⊢ni- c₁;c₂
```

```
L ⊢b- b ∈ l    L ;; join pc l ⊢ni- c₁
       L ;; join pc l ⊢ni- c₂
-------------------------------------  (NIWT_If)
L ;; pc ⊢ni- if b then c₁ else c₂ end
```

```
L ⊢b- b ∈ l    L ;; join pc l ⊢ni- c
------------------------------------  (NIWT_While)
   L ;; pc ⊢ni- while b do c end
```

이제 `if`와 `while`에서 임의의 불리언 식에 따라 분기하는 것을 허용하되, 분기 식의 레이블을 `pc`에 조인합니다. 그리고 대입 규칙에서는 여전히 암묵적 흐름을 막기 위해 `pc` 레이블도 대입되는 변수의 레이블로 흐를 수 있어야 한다고 요구합니다.

순차 규칙도 겉보기보다 흥미롭습니다. `c₁`과 `c₂` 모두 순차 전체와 _같은_ `pc` 레이블 아래에서 타입 검사됩니다. 특히 `c₁` _안에서_ 비밀에 따라 분기하면 `c₁`의 분기들에 대해서만 pc 레이블이 올라갑니다. 이 분기들이 끝나면 제어 흐름은 하나의 프로그램 지점으로 다시 합쳐지고, 어느 분기를 택했든 `c₂`가 실행됩니다. 따라서 `c₁`의 분기에 영향을 받지 않는 원래의 `pc` 레이블에서 `c₂`를 타입 검사해도 괜찮습니다. 예를 들어 `[if` `Y` `=` `0` `then` `Z` `:=` `0` `else` `skip` `end;` `X` `:=` `42]`는 타입이 올바릅니다. 공개 변수 `X`에 대한 대입은 제어 흐름이 합쳐진 뒤에야 일어나므로, 비밀 `Y`에 관한 정보를 전혀 누출하지 않습니다. 이렇게 pc 레이블을 되돌릴 수 있는 것은 Imp에 구조적 제어 흐름만 있기 때문입니다. 구조화되지 않은 점프(예를 들어 `goto`)가 있는 언어에서는 pc 레이블을 추적하기가 훨씬 어려울 것입니다.

```coq (links := 33)
Reserved Notation "L ';;' pc '⊢ni-' c" (at level 40).

Inductive ni_well_typed (L:label_map) : label → com → Prop :=
  | NIWT_Com : ∀ pc,
      L ;; pc ⊢ni- <{ skip }>
  | NIWT_Asgn : ∀ pc X a la,
      L ⊢a- a \in la →
      can_flow (join pc la) (L X) = true →
      L ;; pc ⊢ni- <{ X := a }>
  | NIWT_Seq : ∀ pc c₁ c₂,
      L ;; pc ⊢ni- c₁ →
      L ;; pc ⊢ni- c₂ →
      L ;; pc ⊢ni- <{ c₁ ; c₂ }>
  | NIWT_If : ∀ pc b l c₁ c₂,
      L ⊢b- b \in l →
      L ;; (join pc l) ⊢ni- c₁ →
      L ;; (join pc l) ⊢ni- c₂ →
      L ;; pc ⊢ni- <{ if b then c₁ else c₂ end }>
  | NIWT_While : ∀ pc b l c₁,
      L ⊢b- b \in l →
      L ;; (join pc l) ⊢ni- c₁ →
      L ;; pc ⊢ni- <{ while b do c₁ end }>

where "L ';;' pc '⊢ni-' c" := (ni_well_typed L pc c).
```

## `ni_well_typed` 관계의 타입 검사기
%%%
tag := "StaticIFC-lab66"
number := false
%%%

```coq (links := 34)
Fixpoint ni_type_checker (L:label_map) (pc:label) (c:com) : bool :=
  match c with
  | <{ skip }> ⇒ true
  | <{ X := a }> ⇒ can_flow (join pc (label_of_aexp L a)) (L X)
  | <{ c₁ ; c₂ }> ⇒ ni_type_checker L pc c₁ && ni_type_checker L pc c₂
  | <{ if b then c₁ else c₂ end }> ⇒
      ni_type_checker L (join pc (label_of_bexp L b)) c₁ &&
      ni_type_checker L (join pc (label_of_bexp L b)) c₂
  | <{ while b do c₁ end }> ⇒
      ni_type_checker L (join pc (label_of_bexp L b)) c₁
  end.

Lemma ni_type_checker_sound : ∀ L pc c,
  ni_type_checker L pc c = true →
  L ;; pc ⊢ni- c.
Proof.
  intros L pc c. generalize dependent pc.
  induction c; intros pc H; simpl in *; econstructor;
    try rewrite andb_true_iff in *;
    try destruct H; try tauto;
    eauto using label_of_aexp_sound, label_of_bexp_sound.
Qed.

Lemma ni_type_checker_complete : ∀ L pc c,
  ni_type_checker L pc c = false →
  ~(L ;; pc ⊢ni- c).
Proof.
  intros L pc c H Hc. induction Hc; simpl in *;
    try rewrite andb_false_iff in *; try tauto; try congruence.
  - apply label_of_aexp_unique in H₀.
    rewrite H₀ in ×. congruence.
  - destruct H; apply label_of_bexp_unique in H₀; subst; eauto.
  - destruct H; apply label_of_bexp_unique in H₀; subst; eauto.
Qed.
```

이 더 관대한 타입 시스템으로는 `cf_well_typed`에서 거부되었던 비간섭적인 프로그램을 더 많이 받아들일 수 있습니다. 앞에서 본 프로그램을 확장한 것도 그중 하나입니다.

```coq (links := 35)
Definition secure_com3 : com :=
  <{ if Y=0 (* pc 레이블을 public에서 secret으로 올립니다 *)
     then Z := 0 (* 검사: can_flow secret secret (OK!) *)
     else skip
     end;
     X := 42 (* pc가 public으로 되돌아갑니다;
                검사: can_flow public public (OK!) *) }>.

Example secure_com3_ni_well_typed :
  LXP ;; public ⊢ni- secure_com3.
Proof. apply ni_type_checker_sound. reflexivity. Qed.
```

그리고 여전히 암묵적 흐름은 막습니다.

```coq (links := 36)
Example not_ni_wt_insecure_com2 :
  ~(LXP ;; public ⊢ni-
    <{ if Y=0  (* pc 레이블을 public에서 secret으로 올립니다 *)
       then Y := 42
       else X := X+1 (* 검사: can_flow secret public (실패!)  *)
       end }>).
Proof. apply ni_type_checker_complete. reflexivity. Qed.
```

## 서로 다른 코드를 실행하는 동기화되지 않은 실행 다루기
%%%
tag := "StaticIFC-lab67"
number := false
%%%

위 타입 시스템이 비밀에 따른 분기를 허용하는데도 여전히 비간섭성을 강제한다는 것을 증명하는 데는 아래의 `different_code` 따름정리가 결정적이며, 그 증명은 다음의 기본 보조정리로부터 쉽게 따라 나옵니다.

```coq (links := 37)
Lemma secret_run : ∀ L c s s',
  L;; secret ⊢ni- c →
  s =[ c ]=> s' →
  pub_equiv L s s'.
Proof.
  intros L c s s' Hwt Heval. induction Heval; inversion Hwt;
    subst; eauto using pub_equiv_trans, pub_equiv_refl.
  - (* 대입 경우: 암묵적 흐름을 막는 데 결정적입니다 *)
    apply pub_equiv_update_secret_r.
    + apply pub_equiv_refl.
    + (* 타입 시스템은 비밀에 따라 분기한 뒤에
         공개 변수에 대입하는 것을 막습니다 *)
      rewrite join_secret_l in H₄. apply can_flow_secret_l. apply H₄.
Qed.

Corollary different_code : ∀ L c₁ c₂ s₁ s₂ s₁' s₂',
  L;; secret ⊢ni- c₁ →
  L;; secret ⊢ni- c₂ →
  pub_equiv L s₁ s₂ →
  s₁ =[ c₁ ]=> s₁' →
  s₂ =[ c₂ ]=> s₂' →
  pub_equiv L s₁' s₂'.
Proof.
  intros L c₁ c₂ s₁ s₂ s₁' s₂' Hwt1 Hwt2 Hequiv Heval1 Heval2.
  eapply secret_run in Hwt1; [| eassumption].
  eapply secret_run in Hwt2; [| eassumption].
  apply pub_equiv_sym in Hwt1.
  eapply pub_equiv_trans; try eassumption.
  eapply pub_equiv_trans; eassumption.
Qed.
```

## `ni_well_typed`인 명령이 비간섭적임을 보이기
%%%
tag := "StaticIFC-lab68"
number := false
%%%

```coq (links := 38)
Theorem ni_well_typed_noninterferent : ∀ L pc c,
  L;; pc ⊢ni- c →
  noninterferent_com L c.
Proof.
  intros L pc c Hwt s₁ s₂ s₁' s₂' Heq Heval1 Heval2.
  generalize dependent s₂'. generalize dependent s₂.
  generalize dependent pc.
  induction Heval1; intros pc Hwt s₂ Heq s₂' Heval2;
    inversion Heval2; inversion Hwt; subst.
  - assumption.
  - (* Asgn *)
    apply can_flow_true_iff in H₉. destruct H₉ as [Hla | Hx].
    + (* la = public: 양쪽 모두 x에 같은 값을 대입합니다 *)
      apply join_public in Hla. destruct Hla as [_ Hla]. subst.
      rewrite (noninterferent_aexp Heq H₈).
      apply pub_equiv_update_same. assumption.
    + (* L x = secret: 대입되는 값은 상관없습니다 *)
      apply pub_equiv_update_secret; assumption.
  - eapply IHHeval1_2; try eassumption. eapply IHHeval1_1; eassumption.
  - (* if true-true *)
    eapply IHHeval1; eassumption.
  - (* if true-false *) destruct l.
    + rewrite (noninterferent_bexp Heq H₁₁) in H.
      rewrite H in H₅. discriminate H₅.
    + repeat rewrite join_secret_r in ×.
      eapply different_code with (c₁:=c₁) (c₂:=c₂); eassumption.
  - (* if false-true *) destruct l.
    + rewrite (noninterferent_bexp Heq H₁₁) in H.
      rewrite H in H₅. discriminate H₅.
    + repeat rewrite join_secret_r in ×.
      eapply different_code with (c₁:=c₂) (c₂:=c₁); eassumption.
  - (* if false-false *)
    eapply IHHeval1; eassumption.
  - (* while false-false *) assumption.
  - (* while false-true *) destruct l.
    + rewrite (noninterferent_bexp Heq H₁₀) in H.
      rewrite H in H₂. discriminate H₂.
    + repeat rewrite join_secret_r in ×.
      eapply different_code
        with (c₁:=<{skip}>) (c₂:=<{c;while b do c end}>);
        repeat (try eassumption; try econstructor).
  - (* while true-false *) destruct l.
    + rewrite (noninterferent_bexp Heq H₈) in H.
      rewrite H in H₄. discriminate H₄.
    + repeat rewrite join_secret_r in ×.
      eapply different_code
        with (c₁:=<{c;while b do c end}>) (c₂:=<{skip}>);
        repeat (try eassumption; try econstructor).
  - (* while true-true *)
    eapply IHHeval1_2; try eassumption. eapply IHHeval1_1; eassumption.
Qed.
```

비밀 정보에 따라 서로 다른 분기를 택하는 경우들은 모두 `different_code` 보조정리로 처리되므로, 비간섭성 증명은 여전히 비교적 간단합니다.

비간섭성 증명을 간단하게 유지하는 또 하나의 핵심 요소는 Imp에 대해 큰 걸음 의미론을 사용한다는 점입니다.

# 종료 민감 비간섭성을 위한 타입 시스템
%%%
tag := "StaticIFC-lab69"
file := "Type-system-for-termination-sensitive-noninterference"
number := false
%%%

위에서 사용한 비간섭성 개념은 "종료 비민감"이었습니다. 비밀에 의존하는 루프 조건을 거부하면, 공격자가 프로그램이 종료하는지 여부까지 관측할 수 있는 종료 민감 비간섭성(termination-sensitive noninterference, TSNI)을 실제로 강제할 수 있습니다.

따라서 `cf_well_typed`가 TSNI를 강제한다는 것을 증명할 수는 있지만, 이 타이핑 관계는 너무 제한적입니다. TSNI를 위해서라면 if-then-else 조건이 비밀에 의존하는 것은 허용해도 되기 때문입니다. 그래서 _루프_ 조건이 비밀에 의존하는 것만 막는 또 다른 타입 시스템을 정의합니다 {anchorRef "Bib-Volpano-and_Smith_1997"}[\[Volpano and Smith 1997\]].

`ni_well_typed`의 while 규칙만 고치면 됩니다. 다음은 종료 비민감 비간섭성(TINI)을 위한 예전 규칙입니다.

```
L ⊢b- b ∈ l    L ;; join pc l ⊢ni- c
------------------------------------  (NIWT_While)
   L ;; pc ⊢ni- while b do c end
```

다음은 종료 민감 비간섭성(TSNI)을 위한 새 규칙입니다.

```
L ⊢b- b ∈ public    L ;; public ⊢ts- c
--------------------------------------  (TSWT_While)
  L ;; public ⊢ts- while b do c end
```

이 규칙은 `b`의 레이블이 `public`이어야 한다고 요구하는 데 그치지 않고, 일단 if-then-else로 비밀에 따라 분기하고 나면(즉 `pc=secret`이면) while 루프를 전혀 허용하지 않습니다.

```coq (links := 39)
Reserved Notation "L ';;' pc '⊢ts-' c" (at level 40).

Inductive ts_well_typed (L:label_map) : label → com → Prop :=
  | TSWT_Com : ∀ pc,
      L;; pc ⊢ts- <{ skip }>
  | TSWT_Asgn : ∀ pc X a la,
      L ⊢a- a \in la →
      can_flow (join pc la) (L X) = true →
      L;; pc ⊢ts- <{ X := a }>
  | TSWT_Seq : ∀ pc c₁ c₂,
      L;; pc ⊢ts- c₁ →
      L;; pc ⊢ts- c₂ →
      L;; pc ⊢ts- <{ c₁ ; c₂ }>
  | TSWT_If : ∀ pc b l c₁ c₂,
      L ⊢b- b \in l →
      L;; (join pc l) ⊢ts- c₁ →
      L;; (join pc l) ⊢ts- c₂ →
      L;; pc ⊢ts- <{ if b then c₁ else c₂ end }>
  | TSWT_While : ∀ b c₁,
      L ⊢b- b \in public → (* <-- 새로 추가 *)
      L;; public ⊢ts- c₁ → (* <-- pc=public일 때만 *)
      L;; public ⊢ts- <{ while b do c₁ end }>

where "L ';;' pc '⊢ts-' c" := (ts_well_typed L pc c).
```

## TSNI 타입 검사기
%%%
tag := "StaticIFC-lab70"
number := false
%%%

다음 연습문제들에서는 위의 TSNI 타입 시스템을 위한 타입 검사기를 작성하고, 그 타입 검사기가 건전하고 완전하다는 것을 증명합니다.

### 연습문제: 별 2개, 표준 (ts\_type\_checker)
%%%
tag := "StaticIFC-lab71"
number := false
%%%

```coq (links := 40)
Fixpoint ts_type_checker (L:label_map) (pc:label) (c:com) : bool :=
  match c with
  | <{ skip }> ⇒ true
  | <{ X := a }> ⇒ can_flow (join pc (label_of_aexp L a)) (L X)
  | <{ c₁ ; c₂ }> ⇒ ts_type_checker L pc c₁ && ts_type_checker L pc c₂
  | <{ if b then c₁ else c₂ end }> ⇒
      ts_type_checker L (join pc (label_of_bexp L b)) c₁ &&
      ts_type_checker L (join pc (label_of_bexp L b)) c₂
  (* 여기를 채우세요 *)
   | _ ⇒ false (* <--- while에 대한 타입 검사 코드를 여기에 추가하세요 *)
    end.
☐
```

### 연습문제: 별 2개, 표준 (ts\_type\_checker\_sound)
%%%
tag := "StaticIFC-lab72"
number := false
%%%

```coq (links := 41)
Lemma ts_type_checker_sound : ∀ L pc c,
  ts_type_checker L pc c = true →
  L ;; pc ⊢ts- c.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준 (ts\_type\_checker\_complete)
%%%
tag := "StaticIFC-lab73"
number := false
%%%

```coq (links := 42)
Lemma ts_type_checker_complete : ∀ L pc c,
  ts_type_checker L pc c = false →
  ~(L ;; pc ⊢ts- c).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

이 종료 민감 타입 시스템에서는 종료 동작 자체가 비밀 정보를 누출하는 프로그램을 거부합니다.

```coq
Print termination_leak.
(* =  <{ if Y = 0                    (* Y는 비밀 변수입니다 *)
         then while true do skip end (* Y = 0이면 영원히 실행합니다 *)
         else skip                   (* Y <> 0이면 즉시 종료합니다 *)
         end }>. *)
```

앞의 종료 비민감 타입 시스템은 이 프로그램을 받아들입니다.

```coq (links := 43)
Example ni_termination_leak :
  LXP ;; public ⊢ni- termination_leak.
Proof. apply ni_type_checker_sound. reflexivity. Qed.
```

하지만 새 종료 민감 타입 시스템은 이 프로그램을 거부하며, 여러분이 직접 작성한 타입 검사기로 이를 증명할 수 있습니다.

### 연습문제: 별 1개, 표준 (not\_ts\_non\_termination\_com)
%%%
tag := "StaticIFC-lab74"
number := false
%%%

```coq (links := 44)
Example not_ts_non_termination_com :
  ~(LXP ;; public ⊢ts- termination_leak).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

{ref "Noninterference"}[Noninterference]에서 TSNI를 다음과 같이 정의했습니다.

```coq
Print tsni_com_R.
(* fun R L c => *)
(*   forall s1 s2 s1', *)
(*   R c s₁ s₁' -> *)
(*   pub_equiv L s1 s2 -> *)
(*   (exists s2', R c s2 s2' /\ pub_equiv L s1' s2'). *)
```

이 정의의 관계 `R`을 `ceval`로 인스턴스화하기만 하면 됩니다.

```coq (links := 45)
Definition tsni_com := tsni_com_R ceval.
```

## `tsni`와 동치인 특성화
%%%
tag := "StaticIFC-lab75"
number := false
%%%

종료 민감 타입 시스템의 보안성을 증명하기 위해, `tsni`와 동치인 특성화를 이용합니다.

```coq (links := 46)
Definition pub_equiv_equiterminating L c := ∀ s₁ s₁',
  s₁ =[ c ]=> s₁' →
  ∀ s₂, pub_equiv L s₁ s₂ →
  ∃ s₂', s₂ =[ c ]=> s₂'.

Definition tsni_alt L c :=
  noninterferent_com L c ∧ pub_equiv_equiterminating L c.

Lemma tsni_com_tsni_alt_same: ∀ L c,
  tsni_com L c ↔ tsni_alt L c.
Proof.
  unfold tsni_com, tsni_com_R, tsni_alt. split.
  (* tsni_com -> tsni_alt *)
  - intros H. split.
    + (* noninterferent *)
      unfold noninterferent_com.
      intros s₁ s₂ s₁' s₂' PEQ E₁ E₂.
      eapply H in E₁; eauto. destruct E₁ as [s₂'' [E₂' PEQ']].
      (* tsni 정의는 Imp가 결정적이어야 함을 요구합니다. *)
      eapply ceval_deterministic in E₂; eauto. subst. eauto.
    + (* pub_equiv_equiterminating *)
      unfold pub_equiv_equiterminating. intros s₁ s₁' E₁ s₂ PEQ1.
      eapply H in E₁; eauto. destruct E₁ as [s₂' [E₂ PEQ2]].
      eexists. eassumption.
  (* tsni_alt -> tsni_com *)
  - intros [NI EQT] s₁ s₂ s₁' E₁ PEQ.
    specialize (EQT s₁ s₁' E₁ s₂ PEQ). destruct EQT as [s₂' E].
    specialize (NI s₁ s₂ s₁' s₂' PEQ E₁ E).
    ∃ s₂'. split; auto.
Qed.
```

## 먼저 `ts_well_typed`가 `noninterference`를 강제함을 증명하기
%%%
tag := "StaticIFC-lab76"
number := false
%%%

`ts_well_typed`가 `ni_well_typed`를 함의하므로, 앞의 정리에 의해 (종료 비민감) `noninterference`도 함의한다는 것을 보입니다.

```coq (links := 47)
Theorem ts_well_typed_ni_well_typed : ∀ L c pc,
  L;; pc ⊢ts- c →
  L;; pc ⊢ni- c.
Proof.
  intros L c pc H. induction H; econstructor; eassumption.
Qed.

Theorem ts_well_typed_noninterferent : ∀ L c,
  L;; public ⊢ts- c →
  noninterferent_com L c.
Proof.
  intros L c H. apply ts_well_typed_ni_well_typed in H.
  apply ni_well_typed_noninterferent in H. apply H.
Qed.
```

## 이를 이용해 `ts_well_typed`가 동등 종료를 강제함을 보이기
%%%
tag := "StaticIFC-lab77"
number := false
%%%

다음으로 `L;;` `secret` `⊢ts-` `c`이면 모든 초기 상태에서 `c`가 종료한다는 것을 보입니다.

```coq (links := 48)
Lemma ts_secret_run_terminating : ∀ L c s,
  L;; secret ⊢ts- c →
  ∃ s', s =[ c ]=> s'.
Proof.
  intros L c s Hwt. remember secret as l.
  generalize dependent s. induction Hwt; intro s.
  - eexists. econstructor.
  - eexists. econstructor. reflexivity.
  - destruct (IHHwt1 Heql s) as  [s' IH₁].
    destruct (IHHwt2 Heql s') as [s'' IH₂].
    eexists. econstructor; eassumption.
  - rewrite Heql in ×. rewrite join_secret_l in ×.
    destruct (IHHwt1 Logic.eq_refl s) as [s₁ IH₁].
    destruct (IHHwt2 Logic.eq_refl s) as [s₂ IH₂].
    destruct (beval s b) eqn:Heq; eexists; econstructor; eassumption.
  - discriminate Heql.
Qed.
```

이를 이용해 `ts_well_typed`가 동등 종료(equitermination)를 함의한다는 것을 보입니다. 이 증명은 `ts_well_typed_noninterferent`를 사용하는데, 그렇지 않으면 `E_Seq`와 `E_WhileTrue` 경우에서 귀납법이 통하지 않기 때문입니다.

```coq (links := 49)
Print pub_equiv_equiterminating. (*
= fun L c ⇒ ∀ s1 s1',
    s1 =[ c ]=> s1' →
    ∀ s2, pub_equiv L s1 s2 →
    ∃ s2', s2 =[ c ]=> s2'.
*)

Theorem ts_wt_pub_equiv_equiterminating : ∀ L c,
  L;; public ⊢ts- c →
  pub_equiv_equiterminating L c.
Proof.
  intros L C Hwt s₁ s₁' Heval.
  induction Heval; intros s₂ Heq; inversion Hwt; subst.
  - eexists. constructor.
  - eexists. econstructor. reflexivity.
  - destruct (IHHeval1 H₂ _ Heq) as [s₂' IH₁].
    assert (Heq' : pub_equiv L st' s₂').
    { eapply ts_well_typed_noninterferent;
        [ | eassumption | eassumption | eassumption]. assumption. }
    destruct (IHHeval2 H₃ _ Heq') as [s₂'' IH₂].
    eexists. econstructor; eassumption.
  - rewrite join_public_l in ×. destruct l.
    + destruct (IHHeval H₅ _ Heq) as [s₂' IH₁].
      eexists. apply E_IfTrue; [ | eassumption ].
      × eapply noninterferent_bexp in Heq; [ | eassumption ]. congruence.
    + eapply ts_secret_run_terminating in H₅. destruct H₅ as [s₁' H₅].
      eapply ts_secret_run_terminating in H₆. destruct H₆ as [s₂' H₆].
      destruct (beval s₂ b) eqn:Heq2; eexists; econstructor; eassumption.
  - rewrite join_public_l in ×. destruct l.
    + destruct (IHHeval H₆ _ Heq) as [s₂' IH₁].
      eexists. apply E_IfFalse; [ | eassumption ].
      × eapply noninterferent_bexp in Heq; [ | eassumption ]. congruence.
    + eapply ts_secret_run_terminating in H₅. destruct H₅ as [s₁' H₅].
      eapply ts_secret_run_terminating in H₆. destruct H₆ as [s₂' H₆].
      destruct (beval s₂ b) eqn:Heq2; eexists; econstructor; eassumption.
  - eapply noninterferent_bexp in Heq; [ | eassumption ].
    eexists. apply E_WhileFalse. congruence.
  - destruct (IHHeval1 H₃ _ Heq) as [s₂' IH₁].
    assert (Heq' : pub_equiv L st' s₂').
    { eapply ts_well_typed_noninterferent;
        [ | eassumption | eassumption | eassumption]. assumption. }
    destruct (IHHeval2 Hwt _ Heq') as [s₂'' IH₂].
    eapply noninterferent_bexp in Heq; [ | eassumption ].
    eexists. eapply E_WhileTrue; try congruence; eassumption.
Qed.
```

## 모두 합쳐서 `ts_well_typed`가 `tsni`를 강제함을 증명하기
%%%
tag := "StaticIFC-lab78"
number := false
%%%

마지막으로, (종료 비민감) 비간섭성과 동등 종료를 합치면 곧바로 `tsni`가 함의됩니다.

```coq (links := 50)
Corollary ts_well_typed_tsni : ∀ L c,
  L;; public ⊢ts- c →
  tsni_com L c.
Proof.
  intros L c Hwt. apply tsni_com_tsni_alt_same. split.
  - apply ts_well_typed_noninterferent. assumption.
  - eapply ts_wt_pub_equiv_equiterminating. assumption.
Qed.
```

### 연습문제: 별 2개, 표준 (cf\_well\_typed\_tsni)
%%%
tag := "StaticIFC-lab79"
number := false
%%%

이 장의 처음에 나온 제한적인 `cf_well_typed` 관계는 `ts_well_typed`보다 강합니다. 루프 조건이 비밀에 의존하는 것뿐 아니라 비밀에 따른 분기를 아예 전부 막기 때문입니다. `cf_well_typed`인 명령은 모두 `public` pc 레이블 아래에서 `ts_well_typed`이기도 하다는 것을 증명하세요. (힌트: 이 증명은 한 줄로 끝낼 수 있습니다.)

```coq (links := 51)
Theorem cf_well_typed_ts_well_typed : ∀ L c,
  L ⊢cf- c →
  L;; public ⊢ts- c.
Proof.
  (* 여기를 채우세요 *) Admitted.
```

이를 이용해 `cf_well_typed`도 `tsni`를 강제한다는 결론을 내리세요.

```coq (links := 52)
Corollary cf_well_typed_tsni : ∀ L c,
  L ⊢cf- c →
  tsni_com L c.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

# 프로그램 분할 (선택 사항)
%%%
tag := "StaticIFC-lab80"
file := "Program-partitioning-optional"
number := false
%%%

{ref "Noninterference"}[Noninterference]에서 우리는 비간섭적인 함수는 모두 공개 입력만으로 공개 출력을 계산하는 공개 부분과 비밀 부분으로 나눌 수 있음을 증명했습니다(`noninterferent_splittable` 참고). 안전한 다중 실행(secure multi-execution, SME)은 프로그램을 바꾸지 않은 채 두 번, 그중 한 번은 가짜 비밀 입력으로 실행함으로써 이 사실을 동적으로 활용했습니다. _프로그램 분할_(program partitioning)은 이와 비슷한 분리를 구문적으로 해냅니다. 즉 비밀을 아예 언급조차 하지 않는, 공개 부분을 위한 프로그램을 만들어 냅니다. 이 아이디어는 분산 프로그램에 대해 연구되어 왔는데, 그 경우 공개 부분은 신뢰할 수 없는 호스트에서 실행될 수 있습니다 {anchorRef "Bib-Zdancewic-et_al_2002"}[\[Zdancewic et al 2002\]] {anchorRef "Bib-Fournet-et_al_2009"}[\[Fournet et al 2009\]]. 여기서는 이 아이디어를 훨씬 단순하게 변형한 것을 Imp에 대해 형식화하고, `ni_well_typed`인 프로그램에 대해서는 단순한 구문적 슬라이스만으로도 충분하다는 것을 보입니다. 사실 그 이상입니다. 분할은 `ni_well_typed`인 모든 프로그램에 대해 _완전히 투명한_ 강제 메커니즘을 제공하는 반면, SME에서 완전한 투명성을 얻으려면 프로그램이 더 강한 TSNI 성질을 만족해야 했습니다(`tsni_transparent_sme_com`).

공개 슬라이스는 프로그램에서 레이블이 `public`으로 흐를 수 있는 부분만 남기고, 비밀 조건을 가진 조건문과 루프 전체를 포함해 나머지는 모두 `skip`으로 바꿉니다.

```coq (links := 53)
Fixpoint pub_slice (L:label_map) (c:com) : com :=
  match c with
  | <{ skip }> ⇒ <{ skip }>
  | <{ x := a }> ⇒
      if can_flow (L x) public then <{ x := a }> else <{ skip }>
  | <{ c₁ ; c₂ }> ⇒ <{ pub_slice L c₁ ; pub_slice L c₂ }>
  | <{ if b then c₁ else c₂ end }> ⇒
      if can_flow (label_of_bexp L b) public
      then <{ if b then pub_slice L c₁ else pub_slice L c₂ end }>
      else <{ skip }>
  | <{ while b do c₁ end }> ⇒
      if can_flow (label_of_bexp L b) public
      then <{ while b do pub_slice L c₁ end }>
      else <{ skip }>
  end.
```

`pub_slice`에서는 레이블이 같은지 직접 비교하는 대신 `can_flow` `(L` `x)` `public`을 검사합니다. 이것이 더 풍부한 레이블 격자로 일반화되는 형태이기 때문입니다. 위에서 인용한 분산 프로그램 분할 연구에서처럼, 수준 `l`에서의 슬라이스는 프로그램에서 레이블이 `l`로 흐를 수 있는 부분을 남기게 됩니다. 레이블이 두 개뿐일 때는, 다음 보조정리가 기록하듯이 `public`으로 흐를 수 있다는 것은 곧 `public`이라는 뜻입니다.

```coq (links := 54)
Lemma can_flow_public : ∀ {l},
  can_flow l public = true → l = public.
Proof. destruct l; [reflexivity | discriminate]. Qed.
```

`X`만 공개인 레이블 맵 `LXP`를 사용해, 앞에서 본 몇몇 예제 프로그램에 대해 `pub_slice`가 무엇을 만들어 내는지 살펴봅시다. 예전의 `termination_leak` 예제는 `ni_well_typed`이며, 이는 타입 검사기로 보일 수 있습니다.

```coq (links := 55)
Print termination_leak.
(* = <{ if Y = 0
        then while true do skip end
        else skip end }> *)

Example termination_leak_ni_well_typed :
  LXP ;; public ⊢ni- termination_leak.
Proof. apply ni_type_checker_sound. reflexivity. Qed.
```

이 프로그램의 공개 슬라이스는 프로그램을 통째로 버립니다. 조건이 비밀이므로, 그 안에 든 루프를 포함해 조건문 전체가 `skip`으로 바뀝니다.

```coq (links := 56)
Definition pub_slice_termination_leak : com :=
  <{ skip }>.

Lemma pub_slice_termination_leak_check :
  pub_slice LXP termination_leak = pub_slice_termination_leak.
Proof. reflexivity. Qed.
```

공개적인 일도 하는 프로그램이라면 비밀 조건 아래에 있는 부분만 버려집니다. 비밀에 따라 분기하는데도 `ni_well_typed`인 `secure_com3`를 떠올려 봅시다(`secure_com3_ni_well_typed` 참고). 이 프로그램의 조건문 전체는 `skip`으로 바뀌지만, 공개 대입은 살아남습니다.

```coq (links := 57)
Print secure_com3.
(* = <{ if Y=0 then Z := 0 else skip end; X := 42 }> *)

Definition pub_slice_secure_com3 : com :=
  <{ skip; X := 42 }>.

Lemma pub_slice_secure_com3_check :
  pub_slice LXP secure_com3 = pub_slice_secure_com3.
Proof. reflexivity. Qed.
```

## 연습문제: 별 1개, 표준, 선택 (pub\_slice\_secure\_com)
%%%
tag := "StaticIFC-lab81"
number := false
%%%

{ref "Noninterference"}[Noninterference]의 `secure_com` 예제에 대해 `pub_slice`가 만들어 내는 프로그램을 명시적으로 적고, 변환을 이용해 답을 확인하세요.

```coq
Print secure_com.
(* = <{ X := X+1; Y := (X-1)+Y*2 }> *)
```

이 예제도 `ni_well_typed`입니다.

```coq (links := 58)
Example secure_com_ni_well_typed :
  LXP ;; public ⊢ni- secure_com.
Proof. apply ni_type_checker_sound. reflexivity. Qed.

Definition pub_slice_secure_com : com
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Lemma pub_slice_secure_com_check :
  pub_slice LXP secure_com = pub_slice_secure_com.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

`ni_well_typed`인 프로그램에 대해서는 비밀 조건을 가진 조건문과 루프를 통째로 버리는 것이 정당합니다. 이런 프로그램의 pc 규율은 비밀 조건 아래에서는 비밀 변수에만 대입하도록 보장하는데, 이것이 바로 우리가 `secret_run`으로 증명한 가둠(confinement) 성질입니다. 이로부터 다음과 같은 정확성 결과를 얻습니다. 여기서 슬라이스는 공개 변수에 대해 원래의 초기 상태 `s`와 일치하는 임의의 상태 `t`에서 실행되는데, 이는 슬라이스에 공개 입력만 있으면 된다는 것을 분명히 보여 줍니다. `pub_slice`를 프로그램을 그 공개 슬라이스로 옮기는 컴파일러로 본다면, 이것은 공개 동치를 허용하는 _순방향 컴파일러 정확성_(forward compiler correctness) 결과입니다. 즉 원래 프로그램의 모든 실행에 대해 그에 대응하는 컴파일된 프로그램의 실행이 존재합니다.

```coq (links := 59)
Theorem pub_slice_fwd_correct : ∀ L c s s' t,
  L ;; public ⊢ni- c →
  s =[ c ]=> s' →
  pub_equiv L s t →
  ∃ t', t =[ pub_slice L c ]=> t' ∧ pub_equiv L s' t'.
Proof.
  intros L c s s' t Hwt0 Heval.
  generalize dependent t. generalize dependent Hwt0.
  induction Heval
    as [ s | s a n x Hae
       | c₁ c₂ s s₁ s₂ Hev1 IH₁ Hev2 IH₂
       | s s' b c₁ c₂ Hbv Hev IH
       | s s' b c₁ c₂ Hbv Hev IH
       | b s c₁ Hbv
       | s s₁ s₂ b c₁ Hbv Hev1 IH₁ Hev2 IH₂ ];
    intros Hwt t Ht;
    inversion Hwt
      as [ pc | pc X a' la Ha Hflow
         | pc c₁' c₂' Hc₁ Hc₂
         | pc b' l c₁' c₂' Hb Hc₁ Hc₂
         | pc b' l c₁' Hb Hc₁ ]; subst; simpl.
  - (* E_Skip *) ∃ t. split; [constructor | assumption].
  - (* E_Asgn *)
    destruct (L x) eqn:HLx; simpl.
    + (* L x = public *)
      simpl in Hflow. apply can_flow_public in Hflow. subst la.
      ∃ (x !-> aeval t a; t). split.
      × apply E_Asgn. reflexivity.
      × rewrite (noninterferent_aexp Ht Ha).
        apply pub_equiv_update_same. assumption.
    + (* L x = secret *)
      ∃ t. split; [constructor |].
      apply pub_equiv_update_secret_l; assumption.
  - (* E_Seq *)
    edestruct IH₁ as [t₁ [He₁ Hq₁]]; eauto.
    edestruct IH₂ as [t₂ [He₂ Hq₂]]; eauto.
    ∃ t₂. split; [eapply E_Seq; eauto | assumption].
  - (* E_IfTrue *)
    apply label_of_bexp_unique in Hb as Hlab.
    rewrite <- Hlab. destruct l; simpl.
    + (* 공개 조건 *)
      edestruct IH as [t' [He Hq]]; eauto.
      ∃ t'. split; [| assumption].
      apply E_IfTrue; [| assumption].
      rewrite <- (noninterferent_bexp Ht Hb). assumption.
    + (* 비밀 조건 *)
      ∃ t. split; [constructor |].
      assert (Hconf : pub_equiv L s s')
        by (eapply secret_run; [exact Hc₁ | assumption]).
      eapply pub_equiv_trans;
        [apply pub_equiv_sym; eassumption | assumption].
  - (* E_IfFalse *)
    apply label_of_bexp_unique in Hb as Hlab.
    rewrite <- Hlab. destruct l; simpl.
    + edestruct IH as [t' [He Hq]]; eauto.
      ∃ t'. split; [| assumption].
      apply E_IfFalse; [| assumption].
      rewrite <- (noninterferent_bexp Ht Hb). assumption.
    + ∃ t. split; [constructor |].
      assert (Hconf : pub_equiv L s s')
        by (eapply secret_run; [exact Hc₂ | assumption]).
      eapply pub_equiv_trans;
        [apply pub_equiv_sym; eassumption | assumption].
  - (* E_WhileFalse *)
    apply label_of_bexp_unique in Hb as Hlab.
    rewrite <- Hlab. destruct l; simpl.
    + ∃ t. split; [| assumption].
      apply E_WhileFalse.
      rewrite <- (noninterferent_bexp Ht Hb). assumption.
    + ∃ t. split; [constructor | assumption].
  - (* E_WhileTrue *)
    apply label_of_bexp_unique in Hb as Hlab.
    rewrite <- Hlab. destruct l; simpl.
    + (* 공개 조건 *)
      edestruct IH₁ as [t₁ [He₁ Hq₁]]; eauto.
      edestruct IH₂ as [t₂ [He₂ Hq₂]]; eauto.
      simpl in He₂. rewrite <- Hlab in He₂. simpl in He₂.
      ∃ t₂. split; [| assumption].
      eapply E_WhileTrue; [| eassumption | eassumption].
      rewrite <- (noninterferent_bexp Ht Hb). assumption.
    + (* 비밀 조건 *)
      ∃ t. split; [constructor |].
      assert (Hwtsec : L ;; secret ⊢ni- <{ while b do c₁ end }>).
      { eapply NIWT_While; [eassumption |]. exact Hc₁. }
      assert (Hfull : s =[ while b do c₁ end ]=> s₂)
        by (eapply E_WhileTrue; eauto).
      assert (Hconf : pub_equiv L s s₂)
        by (eapply secret_run; eassumption).
      eapply pub_equiv_trans;
        [apply pub_equiv_sym; eassumption | assumption].
Qed.
```

공개 동치인 임의의 상태 `t`에서 슬라이스를 실행할 수 있다는 일반성이 바로 `pub_slice_fwd_correct`가 담고 있는 보안상의 내용입니다. `t`는 비밀 변수에 대해 `s`와 마음대로 다를 수 있으므로, 비밀이 아예 빠져 있는 상태에서 실행하더라도 슬라이스는 올바른 공개 출력을 계산합니다. 이 덕분에 분할이 의미를 가집니다. 공개 부분은 비밀을 전혀 받지 않는 호스트에서 실행될 수 있습니다. 구체적으로는 {ref "Noninterference"}[Noninterference]의 `split_state`를 사용해 모든 비밀 변수를 0으로 만들 수 있으며, 이 연산이 공개 동치를 보존한다는 것은 그 장의 `pub_equiv_split_state`에서 이미 증명했습니다.

## 연습문제: 별 1개, 표준, 선택 (pub\_slice\_fwd\_correct\_split)
%%%
tag := "StaticIFC-lab82"
number := false
%%%

`pub_slice_fwd_correct`를 인스턴스화해서, 비밀을 0으로 만든 상태에서 실행해도 슬라이스가 원래 프로그램과 같은 공개 출력을 계산한다는 것을 보이세요.

```coq (links := 60)
Corollary pub_slice_fwd_correct_split : ∀ L c s s',
  L ;; public ⊢ni- c →
  s =[ c ]=> s' →
  ∃ t',
    split_state s L public =[ pub_slice L c ]=> t' ∧
    pub_equiv L s' t'.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

`pub_slice_fwd_correct`의 `ni_well_typed` 가설은 없앨 수 없으며, 의미론적 비간섭성으로 약화할 수조차 없습니다. 이 장의 처음에 나온 `secure_com2`를 떠올려 봅시다. 이 프로그램은 비간섭적이지만(`noninterference_secure_com2` 참고), 비밀 조건 아래에서 공개 변수 `X`에 대입하므로 `ni_well_typed`가 아닙니다.

```coq
Print secure_com2.
(* = <{ if Y = 0 then X := Y else X := 0 end }> *)
```

이 프로그램의 공개 슬라이스는 비밀 조건을 가진 조건문 전체를 버립니다.

```coq (links := 61)
Lemma pub_slice_secure_com2 :
  pub_slice LXP secure_com2 = <{ skip }>.
Proof. reflexivity. Qed.
```

하지만 이 슬라이스는 올바르지 않습니다. `secure_com2`는 언제나 `X` `=` `0`으로 끝나지만(이것은 `secure_com2_leaves_X_eq_0`으로 증명했습니다), `skip` 슬라이스는 `X`를 바꾸지 않습니다. 따라서 `X` `=` `1`인 상태에서 시작하면 두 최종 상태는 공개 동치가 아닙니다.

```coq (links := 62)
Lemma pub_slice_secure_com2_incorrect :
  ¬ (∀ s s' t',
       s =[ secure_com2 ]=> s' →
       s =[ pub_slice LXP secure_com2 ]=> t' →
       pub_equiv LXP s' t').
Proof.
  intros H.
  assert (Hc : (X !-> 1) =[ secure_com2 ]=> (X !-> 0; X !-> 1)).
  { apply E_IfTrue; [reflexivity |]. apply E_Asgn. reflexivity. }
  assert (Hs : (X !-> 1) =[ pub_slice LXP secure_com2 ]=> (X !-> 1)).
  { rewrite pub_slice_secure_com2. constructor. }
  specialize (H _ _ _ Hc Hs X Logic.eq_refl).
  discriminate H.
Qed.
```

흥미롭게도 문제의 원인은 보안이 아닙니다. `secure_com2`는 비간섭적이고, 루프가 없으므로 상태에 대한 함수로 볼 수도 있으며, 그렇게 보면 {ref "Noninterference"}[Noninterference]에서 말하는 의미로 의미론적으로 분리 가능합니다. 원인은 오히려 단순한 _구문적_ 슬라이스에 있습니다. 구문적 슬라이스는 두 분기가 우연히 같은 공개 결과를 계산한다는 것을 알아차리지 못합니다. 이를 알아차릴 수 있는 분할이라면 그냥 `X` `:=` `0`을 공개 부분으로 삼을 것이고, 이것은 비밀을 전혀 언급하지 않고도 올바른 공개 출력을 계산합니다. 하지만 이런 의미론적 우연을 찾아내는 일은 구문적 변환의 능력을 넘어서므로, `pub_slice`의 정확성은 이런 프로그램을 보수적으로 거부하는 타입 시스템에 기댈 수밖에 없습니다.

두 부분으로부터 원래 동작을 다시 조립할 수도 있습니다. 슬라이스의 최종 상태에서 공개 변수를, 원래 실행의 최종 상태에서 비밀 변수를 가져와 합치면 원래의 최종 상태가 정확히 복원됩니다. 이 덕분에 프로그램 분할은 안전할 뿐 아니라 쓸모도 있습니다. 이것은 `noninterferent_splittable`의 등식 `f` `pi` `si` `=` `(pf` `pi,` `sf` `pi` `si)`를 프로그램 수준으로 옮긴 것입니다. 최종 상태는 공개 입력만으로 슬라이스가 계산하는 공개 절반과(슬라이스는 공개 변수에 대해 `s`와 일치하는 임의의 상태 `t`에서 실행될 수 있습니다. 예를 들어 비밀 변수에 아무 관련 없는 임의의 값이 들어 있는 신뢰할 수 없는 호스트에서 실행될 수도 있습니다), 여기서는 원래 실행에서 가져오는 비밀 절반으로 분해됩니다. 아래 증명에서는 주어진 슬라이스 실행을 `pub_slice_fwd_correct`가 만들어 내는 실행과 연결하기 위해 Imp의 평가가 결정적이라는 사실도 사용합니다.

```coq (links := 63)
Corollary pub_slice_merge : ∀ L c s s' t t',
  L ;; public ⊢ni- c →
  s =[ c ]=> s' →
  pub_equiv L s t →
  t =[ pub_slice L c ]=> t' →
  merge_states t' s' L = s'.
Proof.
  intros L c s s' t t' Hwt Hev Hpe Hevp.
  destruct (pub_slice_fwd_correct L c s s' t Hwt Hev Hpe)
    as [t'' [Hevp' Hq]].
  assert (t' = t''). { eapply ceval_deterministic; eauto. }
  subst t'.
  apply merge_state_pub_equiv. apply pub_equiv_sym. assumption.
Qed.
```

`t`를 비밀을 0으로 만든 상태로 인스턴스화하면 {ref "Noninterference"}[Noninterference]의 `sme_com`과 정확히 같은 방법이 나옵니다. 코드의 한 사본은 비밀을 0으로 만든 상태에서 실행해 그 공개 결과를 취하고, 다른 사본은 전체 상태에서 실행해 그 비밀 결과를 취한 뒤, 둘을 합칩니다. 유일한 차이는 여기서는 첫 번째 사본이 프로그램 전체가 아니라 공개 슬라이스만 실행한다는 점입니다. 아래 따름정리는 SME의 투명성 결과 `somewhat_transparent_sme_com`의 증명에서 핵심 단계에 해당합니다. 합치기를 통해 원래의 최종 상태가 정확히 복원됩니다.

```coq (links := 64)
Corollary pub_slice_split_merge : ∀ L c s ss ps,
  L ;; public ⊢ni- c →
  s =[ c ]=> ss →
  split_state s L public =[ pub_slice L c ]=> ps →
  merge_states ps ss L = ss.
Proof.
  intros L c s ss ps Hwt Hev Hevp.
  assert (Hpe : pub_equiv L s (split_state s L public)).
  { apply pub_equiv_sym. apply pub_equiv_split_state. }
  apply (pub_slice_merge L c s ss (split_state s L public) ps
           Hwt Hev Hpe Hevp).
Qed.
```

한 걸음 더 나아가, {ref "Noninterference"}[Noninterference]의 `sme_com`과 같은 방식으로 분할 실행을 초기 상태와 최종 상태 사이의 관계로 묶어 낼 수 있습니다.

```coq (links := 65)
Print sme_com. (*
= fun L c s s' ⇒ ∃ ps ss, split_state s L public =[ c ]=> ps ∧
    s =[ c ]=> ss ∧
    merge_states ps ss L = s'.
*)

Definition partition_com (L:label_map) (c:com) (s s':state) : Prop :=
  ∃ ps ss, split_state s L public =[ pub_slice L c ]=> ps ∧
    s =[ c ]=> ss ∧
    merge_states ps ss L = s'.

From Stdlib Require Import FunctionalExtensionality.
```

## 연습문제: 별 2개, 표준, 선택 (noninterferent\_com\_partition)
%%%
tag := "StaticIFC-lab83"
number := false
%%%

_강제 메커니즘_이라면 타입이 올바른 프로그램뿐 아니라 모든 프로그램에 대해 보안이 성립해야 합니다. 실제로 그렇습니다. `partition_com` `L`은 안전하지 않은 프로그램을 포함해 _임의의_ 프로그램 `c`에 대해 비간섭적인 평가 관계입니다. 직관적으로, 공개 출력은 비밀을 0으로 만든 상태에서 슬라이스가 계산하므로, 공개 동치인 두 초기 상태는 완전히 같은 공개 출력으로 이어집니다. {ref "Noninterference"}[Noninterference]의 `noninterferent_com_sme` 증명을 응용해 이를 증명하세요.

```coq (links := 66)
Theorem noninterferent_com_partition : ∀ L c,
  noninterferent_com_R (partition_com L) L c.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

`ni_well_typed`인 프로그램에 대해 분할 실행은 _완전히 투명한_ 강제 메커니즘입니다. 즉 원래 프로그램과 정확히 같은 동작을 보입니다. 직관적으로, 분할 실행은 원래 프로그램의 실행 하나와 슬라이스의 실행 하나를 더한 것에 지나지 않으며, 앞에서 얻은 결과들이 이미 둘을 연결해 줍니다. 왼쪽에서 오른쪽 방향으로는, 원래 프로그램이 종료할 때마다 `pub_slice_fwd_correct_split`이 슬라이스의 실행을 제공합니다. 오른쪽에서 왼쪽 방향으로는, `pub_slice_split_merge`가 합친 결과가 정확히 원래 실행의 최종 상태로 돌아온다는 것을 보여 줍니다. SME의 경우 비간섭적인 프로그램에 대해서는 오른쪽에서 왼쪽 방향만 성립하고(`somewhat_transparent_sme_com`), 왼쪽에서 오른쪽 방향에는 TSNI가 필요합니다(`tsni_transparent_sme_com`). SME의 공개 사본은 프로그램 전체를 실행하는데, 원래 실행이 종료하더라도 비밀을 0으로 만든 상태에서는 발산할 수 있기 때문입니다(`termination_leak`는 `Y` `≠` `0`일 때마다 그렇습니다). 슬라이스도 발산할 수는 있지만, 공개 제어 아래의 루프에서만 발산하며, 그런 루프는 0으로 만든 상태에서도 원래 실행에서와 똑같이 실행됩니다.

```coq (links := 67)
Theorem transparent_partition_com : ∀ L c,
  L ;; public ⊢ni- c →
  ∀ s s', s =[ c ]=> s' ↔ partition_com L c s s'.
Proof.
  intros L c Hwt s s'. unfold partition_com. split.
  - intros Hev.
    destruct (pub_slice_fwd_correct_split L c s s' Hwt Hev)
      as [ps [Hp Hpe]].
    ∃ ps. ∃ s'. split.
    + assumption.
    + split.
      × assumption.
      × apply merge_state_pub_equiv. apply pub_equiv_sym.
        assumption.
  - intros [ps [ss [Hp [Hs Hm]]]]. subst s'.
    rewrite (pub_slice_split_merge L c s ss ps Hwt Hs Hp).
    assumption.
Qed.
```

분할 실행은 원래 프로그램과 정확히 같은 동작을 보이므로 원래 프로그램의 보안성도 물려받습니다. 예를 들어 `ts_well_typed`인 프로그램에 대해서는 보통의 실행이 TSNI를 만족하므로(`ts_well_typed_tsni`), 분할 실행도 공짜로 TSNI를 만족합니다. (그 밖의 모든 프로그램에 대해서는 `partition_com`이 여전히 TSNI를 강제하지 않습니다. 분할 실행은 원래 프로그램이 종료할 때만 존재하며, 안전하지 않은 프로그램에서는 종료 여부가 비밀에 의존할 수 있기 때문입니다.)

```coq (links := 68)
Corollary tsni_com_partition : ∀ L c,
  L ;; public ⊢ts- c →
  tsni_com_R (partition_com L) L c.
Proof.
  intros L c Hwt.
  assert (Hni : L ;; public ⊢ni- c).
  { apply ts_well_typed_ni_well_typed. assumption. }
  unfold tsni_com_R. intros s₁ s₂ s₁' Hp₁ Heq.
  apply transparent_partition_com in Hp₁; try assumption.
  destruct (ts_well_typed_tsni L c Hwt s₁ s₂ s₁' Hp₁ Heq)
    as [s₂' [Hev2 Heq']].
  ∃ s₂'. split.
  - apply transparent_partition_com; assumption.
  - assumption.
Qed.
```

지금까지 슬라이스는 원래 프로그램과 함께 있을 때만 믿을 수 있습니다. `partition_com` 실행에는 언제나 원래 프로그램의 실행이 딸려 있고, 우리의 모든 결과는 그 실행을 가설로 가정했습니다. `tsni_com_partition`조차도 그런데, 그 `ts_well_typed` 가정은 원래 프로그램 자체를 TSNI로 만드는 역할만 합니다. 그렇다면 슬라이스가 홀로 설 수도 있을까요? 즉 슬라이스의 실행 _하나만_ 보고 원래 프로그램이 무엇을 할지 결론 내릴 수 있을까요? 다시 말해 슬라이스를 분할 실행의 올바른 _구성 요소_에서 공개 측면에서 원래 프로그램을 올바르게 _대체_하는 것으로 바꿀 수 있을까요? 그러려면 `pub_slice_fwd_correct`의 역이 필요합니다. 즉 슬라이스의 실행으로부터 그에 대응하는 원래 프로그램의 실행을 재구성해야 합니다.

순방향과 마찬가지로 이 재구성도 타이핑 가정 아래에서만 가능합니다. 하지만 지금까지 모든 정확성 결과와 투명성 결과에 충분했던 `ni_well_typed`는 여기서는 충분히 강하지 않습니다. 걸림돌은 바로 위에서 투명성에 대해서는 장점이었던 성질입니다. 거기서는 원래 프로그램이 종료할 때마다 슬라이스도 종료한다는 사실에 기댔지만, 이 함의는 한 방향으로만 성립합니다. 슬라이스는 루프를 담은 비밀 조건 아래의 코드를 버리므로, 원래 프로그램이 종료하지 않을 때도 종료할 수 있습니다. 예를 들어 위에서 `termination_leak`의 슬라이스는 그저 `skip`이어서 언제나 종료하지만, `termination_leak` 자체는 `Y` `=` `0`일 때 영원히 루프를 돈다는 것을 보았습니다. 따라서 이 장의 대부분의 결과와 마찬가지로 순방향 컴파일러 정확성은 종료 비민감합니다.

`ts_well_typed`인 프로그램에 대해서는 사정이 더 낫습니다. 비밀 조건 아래의 루프는 허용되지 않고, 비밀 조건 아래의 코드는 언제나 종료합니다(이것은 `ts_secret_run_terminating`으로 증명했습니다). 이 덕분에 슬라이스의 종료하는 실행이라면 어떤 것으로부터든 원래 프로그램의 실행도 재구성할 수 있게 됩니다. 이를 증명하기 위해 먼저 `ts_well_typed`에 대한 간단한 역전 보조정리 세 개로 시작합니다.

```coq (links := 69)
Lemma ts_asgn_inv : ∀ L pc x a,
  L ;; pc ⊢ts- <{ x := a }> →
  can_flow (join pc (label_of_aexp L a)) (L x) = true.
Proof.
  intros L pc x a H.
  inversion H as [ pc₀ | pc₀ X₀ a₀ la Ha Hf | pc₀ ca cb Hca Hcb
    | pc₀ b₀ l ca cb Hb Hca Hcb | b₀ ca Hb Hca ]; subst.
  erewrite <- label_of_aexp_unique; eassumption.
Qed.

Lemma ts_if_inv : ∀ L pc b c₁ c₂,
  L ;; pc ⊢ts- <{ if b then c₁ else c₂ end }> →
  L ;; join pc (label_of_bexp L b) ⊢ts- c₁ ∧
  L ;; join pc (label_of_bexp L b) ⊢ts- c₂.
Proof.
  intros L pc b c₁ c₂ H.
  inversion H as [ pc₀ | pc₀ X₀ a₀ la Ha Hf | pc₀ ca cb Hca Hcb
    | pc₀ b₀ l ca cb Hb Hca Hcb | b₀ ca Hb Hca ]; subst.
  apply label_of_bexp_unique in Hb. subst. auto.
Qed.

Lemma ts_while_inv : ∀ L pc b c₁,
  L ;; pc ⊢ts- <{ while b do c₁ end }> →
  label_of_bexp L b = public ∧ L ;; public ⊢ts- c₁.
Proof.
  intros L pc b c₁ H.
  inversion H as [ pc₀ | pc₀ X₀ a₀ la Ha Hf | pc₀ ca cb Hca Hcb
    | pc₀ b₀ l ca cb Hb Hca Hcb | b₀ ca Hb Hca ]; subst.
  apply label_of_bexp_unique in Hb.
  split; [symmetry; assumption | assumption].
Qed.
```

다음 정리는 `ts_well_typed`인 프로그램에 대해 약속했던 역을 제공합니다. `s`와 공개 동치인 상태 `t`에서 시작한 슬라이스의 종료하는 실행이 있으면, 슬라이스의 최종 상태와 공개 동치인 상태로 끝나는, `s`에서 시작하는 원래 프로그램의 실행을 재구성할 수 있습니다. 컴파일러 용어로 말하면 이것은 _역방향 컴파일러 정확성_(backward compiler correctness) 결과입니다. 즉 컴파일된 프로그램의 모든 실행에 대해 그에 대응하는 원래 프로그램의 실행이 존재합니다. {ref "SpecCT"}[SpecCT]에서는 보안과 관련된 프로그램 변환에 대해 또 다른 역방향 컴파일러 정확성 결과를 증명할 것입니다. 증명은 슬라이스의 평가 유도에 대한 귀납법으로 진행하며, 대응하는 원래 프로그램의 실행을 한 단계씩 다시 구성해 나갑니다.

```coq (links := 70)
Theorem pub_slice_bwd_correct : ∀ L c s t t',
  L ;; public ⊢ts- c →
  t =[ pub_slice L c ]=> t' →
  pub_equiv L s t →
  ∃ s', s =[ c ]=> s' ∧ pub_equiv L s' t'.
Proof.
  intros L c s t t' Hwt0 Heval.
  remember (pub_slice L c) as cw eqn:Hc₀.
  generalize dependent s.
  generalize dependent Hwt0. generalize dependent c.
  induction Heval
    as [ t | t a n x Hae
       | cw₁ cw₂ t t₁ t₂ Hev1 IH₁ Hev2 IH₂
       | t t' b cw₁ cw₂ Hbv Hev IH
       | t t' b cw₁ cw₂ Hbv Hev IH
       | b t cw₁ Hbv
       | t t₁ t₂ b cw₁ Hbv Hev1 IH₁ Hev2 IH₂ ];
    intros c Hc Hwt s Hs;
    destruct c as [| X A | C₁ C₂ | B C₁ C₂ | B C₁];
    simpl in Hc; try discriminate;
    try (destruct (can_flow (L X) public); discriminate);
    try (destruct (can_flow (label_of_bexp L B) public); discriminate).
  - (* E_Skip / skip *)
    ∃ s. split; [constructor | assumption].
  - (* E_Skip / 버려진 대입 *)
    destruct (can_flow (L X) public) eqn:HX; [discriminate |].
    ∃ (X !-> aeval s A; s). split.
    + apply E_Asgn. reflexivity.
    + apply pub_equiv_update_secret_l; [assumption |].
      destruct (L X); [discriminate | reflexivity].
  - (* E_Skip / 버려진 if (비밀 조건) *)
    destruct (can_flow (label_of_bexp L B) public) eqn:Hg;
      [discriminate |].
    apply ts_if_inv in Hwt. destruct Hwt as [HcA HcB].
    destruct (label_of_bexp L B) eqn:Hlab; [discriminate |].
    simpl in HcA, HcB.
    destruct (beval s B) eqn:Hbv.
    + destruct (ts_secret_run_terminating L C₁ s HcA)
        as [s' Hrun].
      ∃ s'. split; [apply E_IfTrue; assumption |].
      assert (Hconf : pub_equiv L s s').
      { eapply secret_run; [| eassumption].
        apply ts_well_typed_ni_well_typed. exact HcA. }
      eapply pub_equiv_trans;
        [apply pub_equiv_sym; eassumption | assumption].
    + destruct (ts_secret_run_terminating L C₂ s HcB)
        as [s' Hrun].
      ∃ s'. split; [apply E_IfFalse; assumption |].
      assert (Hconf : pub_equiv L s s').
      { eapply secret_run; [| eassumption].
        apply ts_well_typed_ni_well_typed. exact HcB. }
      eapply pub_equiv_trans;
        [apply pub_equiv_sym; eassumption | assumption].
  - (* E_Skip / 버려진 while: ts_well_typed에서는 불가능 *)
    destruct (can_flow (label_of_bexp L B) public) eqn:Hg;
      [discriminate |].
    apply ts_while_inv in Hwt. destruct Hwt as [Hlab _].
    rewrite Hlab in Hg. discriminate.
  - (* E_Asgn / 유지된 대입 *)
    destruct (can_flow (L X) public) eqn:HX; [| discriminate].
    inversion Hc; subst; clear Hc.
    apply ts_asgn_inv in Hwt. simpl in Hwt.
    apply can_flow_public in HX. rewrite HX in Hwt.
    apply can_flow_public in Hwt.
    assert (Ha : L ⊢a- A \in public).
    { rewrite <- Hwt. apply label_of_aexp_sound. }
    ∃ (X !-> aeval s A; s). split.
    + apply E_Asgn. reflexivity.
    + rewrite (noninterferent_aexp Hs Ha).
      apply pub_equiv_update_same. assumption.
  - (* E_Seq *)
    inversion Hc; subst; clear Hc.
    inversion Hwt; subst.
    edestruct IH₁ as [s₁ [R₁ Q₁]]; eauto.
    edestruct IH₂ as [s₂ [R₂ Q₂]]; eauto.
    ∃ s₂. split; [eapply E_Seq; eauto | assumption].
  - (* E_IfTrue / 유지된 if *)
    destruct (can_flow (label_of_bexp L B) public) eqn:Hg;
      [| discriminate].
    inversion Hc; subst; clear Hc.
    apply ts_if_inv in Hwt. destruct Hwt as [HcA HcB].
    apply can_flow_public in Hg. rewrite Hg in HcA, HcB.
    simpl in HcA, HcB.
    assert (Hb : L ⊢b- B \in public).
    { rewrite <- Hg. apply label_of_bexp_sound. }
    edestruct IH as [s' [R Q]]; eauto.
    ∃ s'. split; [| assumption].
    apply E_IfTrue; [| assumption].
    rewrite (noninterferent_bexp Hs Hb). assumption.
  - (* E_IfFalse / 유지된 if *)
    destruct (can_flow (label_of_bexp L B) public) eqn:Hg;
      [| discriminate].
    inversion Hc; subst; clear Hc.
    apply ts_if_inv in Hwt. destruct Hwt as [HcA HcB].
    apply can_flow_public in Hg. rewrite Hg in HcA, HcB.
    simpl in HcA, HcB.
    assert (Hb : L ⊢b- B \in public).
    { rewrite <- Hg. apply label_of_bexp_sound. }
    edestruct IH as [s' [R Q]]; eauto.
    ∃ s'. split; [| assumption].
    apply E_IfFalse; [| assumption].
    rewrite (noninterferent_bexp Hs Hb). assumption.
  - (* E_WhileFalse / 유지된 while *)
    destruct (can_flow (label_of_bexp L B) public) eqn:Hg;
      [| discriminate].
    inversion Hc; subst; clear Hc.
    apply ts_while_inv in Hwt. destruct Hwt as [Hlab HcB].
    assert (Hb : L ⊢b- B \in public).
    { rewrite <- Hlab. apply label_of_bexp_sound. }
    ∃ s. split; [| assumption].
    apply E_WhileFalse.
    rewrite (noninterferent_bexp Hs Hb). assumption.
  - (* E_WhileTrue / 유지된 while *)
    destruct (can_flow (label_of_bexp L B) public) eqn:Hg;
      [| discriminate].
    inversion Hc; subst; clear Hc.
    pose proof Hwt as Hwt0.
    apply ts_while_inv in Hwt0. destruct Hwt0 as [Hlab HcB].
    assert (Hb : L ⊢b- B \in public).
    { rewrite <- Hlab. apply label_of_bexp_sound. }
    edestruct IH₁ as [s₁ [R₁ Q₁]]; eauto.
    edestruct (IH₂ <{ while B do C₁ end }>)
      as [s₂ [R₂ Q₂]]; eauto.
    + simpl. rewrite Hg. reflexivity.
    + ∃ s₂. split; [| assumption].
      eapply E_WhileTrue; [| eassumption | eassumption].
      rewrite (noninterferent_bexp Hs Hb). assumption.
Qed.
```

`pub_slice_fwd_correct`와 그 역인 `pub_slice_bwd_correct`를 합치면, {ref "Noninterference"}[Noninterference]의 TSNI 정의들과 같은 방식으로 `ts_well_typed`인 프로그램과 그 공개 슬라이스를 연결하는 TSNI 형태의 보장을 얻습니다. 한쪽의 종료하는 실행마다, 공개 동치인 상태로 끝나는 다른 쪽의 실행이 대응합니다.

```coq (links := 71)
Corollary pub_slice_tsni : ∀ L c s t,
  L ;; public ⊢ts- c →
  pub_equiv L s t →
  (∀ s', s =[ c ]=> s' →
     ∃ t', t =[ pub_slice L c ]=> t' ∧ pub_equiv L s' t') ∧
  (∀ t', t =[ pub_slice L c ]=> t' →
     ∃ s', s =[ c ]=> s' ∧ pub_equiv L s' t').
Proof.
  intros L c s t Hwt Hpe. split.
  - intros s' Hev.
    apply (pub_slice_fwd_correct L c s s' t
      (ts_well_typed_ni_well_typed _ _ _ Hwt) Hev Hpe).
  - intros t' Hevp.
    apply (pub_slice_bwd_correct L c s t t' Hwt Hevp Hpe).
Qed.
```

## 연습문제: 별 2개, 표준, 선택 (pub\_slice\_equiterminating)
%%%
tag := "StaticIFC-lab84"
number := false
%%%

특히 최종 상태를 잊어버리면, `ts_well_typed`인 프로그램과 그 공개 슬라이스는 정확히 같은 공개 입력에서 종료합니다. 위의 `pub_slice_tsni` 따름정리를 사영해서 이를 유도하세요.

```coq (links := 72)
Corollary pub_slice_equiterminating : ∀ L c s t,
  L ;; public ⊢ts- c →
  pub_equiv L s t →
  ((∃ s', s =[ c ]=> s') ↔
   (∃ t', t =[ pub_slice L c ]=> t')).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

정리하자면, 이 절의 결과들은 다음과 같은 이야기로 요약됩니다.

* 안전하지 않은 프로그램을 포함해 _모든_ 프로그램에 대해 분할 실행은 비간섭적입니다(`noninterferent_com_partition`). 이 덕분에 분할은 강제 메커니즘이 됩니다.

* `ni_well_typed`인 프로그램에 대해 슬라이스는 올바른 _구성 요소_입니다. `partition_com`에서처럼 슬라이스를 원래 프로그램과 나란히 실행해도 동작이 전혀 바뀌지 않으며(`transparent_partition_com`), 따라서 분할 실행은 원래 프로그램의 보안 보장도 모두 물려받습니다. `ts_well_typed`인 프로그램에 대한 TSNI가 그 예입니다(`tsni_com_partition`).

* `ts_well_typed`인 프로그램에 대해 슬라이스는 더 나아가 공개 측면에서 원래 프로그램을 올바르게 _대체_합니다. 같은 종료 동작으로 같은 공개 출력을 계산하므로(`pub_slice_tsni`), 공개 출력을 얻기 위해 슬라이스만 따로 실행할 수도 있습니다.

# 제어 흐름 보안
%%%
tag := "StaticIFC-lab85"
file := "Control-Flow-security"
number := false
%%%

특히 암호 코드에서는 예를 들어 프로그램의 실행 시간을 통해 비밀이 누출되는 부채널 공격도 걱정거리입니다. 서로 다른 명령어 열을 실행하면 실행 시간도 서로 다르기 쉽습니다. 게다가 대부분의 프로세서에는 명령어 캐시가 있어서, 캐시에 있는 명령어는 캐시에 없는 명령어보다 빨리 실행됩니다. 이런 타이밍 공격을 막기 위해 암호 코드는 보통 비밀에 따른 분기를 전혀 하지 않도록 작성합니다.

이를 높은 수준에서 형식화하기 위해, 프로그램의 분기가 공격자에게 보인다고 간주하는 _제어 흐름(Control Flow, CF) 보안_(PC 보안이라고도 부릅니다 {anchorRef "Bib-Molnar-et_al_2005"}[\[Molnar et al 2005\]])이라는 보안 개념을 도입합니다. 더 정확히 말하면, `Imp`의 연산 의미론을 계측(instrument)하여 프로그램의 제어 흐름 결정도 기록하도록 합니다.

```coq (links := 73)
Definition branches := list bool.
```

## 분기를 기록하는 계측된 의미론
%%%
tag := "StaticIFC-lab86"
number := false
%%%

```
---------------------  (CFE_Skip)
st =[ skip ]=> st, []
```

```
          aeval st a = n
-----------------------------------  (CFE_Asgn)
st =[ x := a ]=> (x !-> n ; st), []
```

```
st =[ c₁ ]=> st', bs₁   st' =[ c₂ ]=> st'', bs₂
-----------------------------------------------  (CFE_Seq)
       st =[ c₁;c₂ ]=> st'', (bs₁++bs₂)
```

```
   beval st b = true     st =[ c₁ ]=> st', bs₁
-------------------------------------------------  (CFE_IfTrue)
st =[ if b then c₁ else c₂ end ]=> st', true::bs₁
```

```
   beval st b = false    st =[ c₂ ]=> st', bs₂
--------------------------------------------------  (CFE_IfFalse)
st =[ if b then c₁ else c₂ end ]=> st', false::bs₂
```

```
st =[ if b then (c; while b do c end) else skip end ]=> st', bs
---------------------------------------------------------------  (CFE_While)
              st =[ while b do c end ]=> st', bs
```

```coq (links := 74)
Reserved Notation
         "st '=[' c ']=>' st' , bs"
         (at level 40, c custom com at level 99,
          st constr, st' constr at next level).

Inductive cf_ceval : com → state → state → branches → Prop :=
  | CFE_Skip : ∀ st,
      st =[ skip ]=> st, []
  | CFE_Asgn  : ∀ st a n x,
      aeval st a = n →
      st =[ x := a ]=> (x !-> n ; st), []
  | CFE_Seq : ∀ c₁ c₂ st st' st'' bs₁ bs₂,
      st  =[ c₁ ]=> st', bs₁  →
      st' =[ c₂ ]=> st'', bs₂ →
      st  =[ c₁ ; c₂ ]=> st'', (bs₁++bs₂)
  | CFE_IfTrue : ∀ st st' b c₁ c₂ bs₁,
      beval st b = true →
      st =[ c₁ ]=> st', bs₁ →
      st =[ if b then c₁ else c₂ end]=> st', (true::bs₁)
  | CFE_IfFalse : ∀ st st' b c₁ c₂ bs₁,
      beval st b = false →
      st =[ c₂ ]=> st', bs₁ →
      st =[ if b then c₁ else c₂ end]=> st', (false::bs₁)
  | CFE_While : ∀ b st st' os c,
      (* 멋진 트릭: while을 if+while로 평가합니다 *)
      st =[ if b then c; while b do c end else skip end ]=> st', os →
      st =[ while b do c end ]=> st', os

  where "st =[ c ]=> st' , bs" := (cf_ceval c st st' bs).

Lemma cf_ceval_ceval : ∀ c st st' bs,
  st =[ c ]=> st', bs →
  st =[ c ]=> st'.
Proof.
  intros c st st' bs H. induction H; try (econstructor; eassumption).
  - (* while 트릭을 정당화해야 합니다 *)
    inversion IHcf_ceval.
    + inversion H₆. subst. eapply E_WhileTrue; eauto.
    + subst. invert H₆. eapply E_WhileFalse; eauto.
Qed.
```

## 제어 흐름 보안의 정의
%%%
tag := "StaticIFC-lab87"
number := false
%%%

계측된 의미론을 이용해 제어 흐름(CF) 보안을 정의합니다.

```coq (links := 75)
Definition cf_secure L c := ∀ s₁ s₂ s₁' s₂' bs₁ bs₂,
  pub_equiv L s₁ s₂ →
  s₁ =[ c ]=> s₁', bs₁ →
  s₂ =[ c ]=> s₂', bs₂ →
  bs₁ = bs₂.
```

CF 보안은 비간섭성과 대체로 직교하는 개념으로, 최종 상태들을 연결하는 대신 프로그램의 분기가 비밀과 무관할 것을 요구합니다.

## 제어 흐름 보안의 증명
%%%
tag := "StaticIFC-lab88"
number := false
%%%

우리의 제한적인 `cf_well_typed` 관계는 (이 장의 처음에 이미 증명했듯이) 비간섭성과, 아래에서 보이듯이 CF 보안을 모두 강제합니다.

```coq (links := 76)
Theorem cf_well_typed_cf_secure : ∀ L c,
  L ⊢cf- c →
  cf_secure L c.
Proof.
  intros L c Hwt s₁ s₂ s₁' s₂' bs₁ bs₂ Heq Heval1 Heval2.
  generalize dependent s₂'. generalize dependent s₂.
  generalize dependent bs₂.
  induction Heval1; intros bs₂' s₂ Heq s₂' Heval2;
    inversion Heval2; inversion Hwt; subst.
  - reflexivity.
  - reflexivity.
  - destruct (IHHeval1_1 H₈ bs₀ s₂ Heq st'0 H₁).
    (* 이 증명은 순차 경우에서 비간섭성에 실제로 기댑니다 *)
    assert (Heq': pub_equiv L st' st'0).
    { eapply cf_ceval_ceval in Heval1_1.
      eapply cf_ceval_ceval in H₁.
      eapply cf_well_typed_noninterferent with (c:=c₁); eauto. }
    erewrite IHHeval1_2; eauto.
  - f_equal. eapply IHHeval1; try eassumption.
  - rewrite (noninterferent_bexp Heq H₁₁) in H.
    rewrite H in H₆. discriminate H₆.
  - rewrite (noninterferent_bexp Heq H₁₁) in H.
    rewrite H in H₆. discriminate H₆.
  - f_equal. eapply IHHeval1; eassumption.
  - eapply IHHeval1; try eassumption. repeat constructor; eassumption.
Qed.
```

앞의 동등 종료 증명과 마찬가지로, 이 증명도 타이핑이 비간섭성을 함의한다는 사실에 기댑니다. 그렇지 않으면 순차 경우에서 귀납법이 통하지 않기 때문입니다(그리고 간접적으로 while 경우에서도 통하지 않습니다. 우리의 계측된 의미론에서 while은 루프를 한 번 펼친 것과 루프의 나머지를 순차로 이은 것으로 평가되기 때문입니다).

마지막으로, 제어 흐름 보안은 {ref "SpecCT"}[SpecCT] 장에서 암호학적 상수 시간을 정의할 때 그 토대가 된다는 점에 주목할 만합니다.

이 도표는 이 장의 타입 시스템들과 그 사이의 강도 관계, 그리고 각 타입 시스템이 강제하는 의미론적 보안 개념을 요약합니다. 이보다 더 강한(그래서 맨 위에 있는) 것은 암호학적 상수 시간으로, 다음 {ref "SpecCT"}[SpecCT] 장에서 살펴볼 것입니다.

```
       타이핑               |          의미론적 보안
                            |        상태          관측
   -------------------------+--------------------------------------
                            |
    cct_well_typed  --------|-------------------->  cct_secure
        :                   |                           :
        v                   |                           v
    cf_well_typed  ---------|-------------------->  cf_secure
        |                   |
        v                   |
    ts_well_typed  ---------|------>   tsni
        |                   |           |
        v                   |           v
    ni_well_typed  ---------|------>  noninterferent
```

### 연습문제: 별 4개, 표준 (cf\_well\_typed\_ts\_cf\_secure)
%%%
tag := "StaticIFC-lab89"
number := false
%%%

제어 흐름 보안의 더 강한 종료 민감 버전도 정의할 수 있습니다.

```coq (links := 77)
Definition ts_cf_secure L c := ∀ s₁ s₂ s₁' bs₁,
  pub_equiv L s₁ s₂ →
  s₁ =[ c ]=> s₁', bs₁ →
  ∃ s₂', s₂ =[ c ]=> s₂', bs₁.
```

이 연습문제에서는 `cf_well_typed`가 `ts_cf_secure`도 함의한다는 것을 증명해야 합니다. 위의 규칙 `CFE_While`에서 while의 평가를 순차와 `if-then-else`로 환원한 방식을 활용하면 while 경우는 사실 꽤 쉬울 것입니다.

```coq (links := 78)
Theorem cf_well_typed_ts_cf_secure : ∀ L c,
  L ⊢cf- c →
  ts_cf_secure L c.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

# 연습문제: 공개 출력 추가하기
%%%
tag := "StaticIFC-lab90"
file := "Exercise-Adding-public-outputs"
number := false
%%%

```coq (links := 79)
Module OUTPUT.
```

## 연습문제: 별 5개, 표준 (public\_outputs)
%%%
tag := "StaticIFC-lab91"
number := false
%%%

지금까지 다룬 간단한 명령형 언어 Imp에는 출력 연산이 없습니다. 하지만 실제로는 프로그램이 공개적으로 관측 가능한 출력을 내야 하는 경우가 많습니다. 이 연습문제에서는 언어에 출력 명령을 추가하고, 그런 프로그램에 대해 강제할 보안 성질을 하나 더 도입합니다.

```coq (links := 80)
Definition outputs := list nat.

Inductive com : Type :=
  | Skip
  | Asgn (x : string) (a : aexp)
  | Seq (c₁ c₂ : com)
  | If (b : bexp) (c₁ c₂ : com)
  | While (b : bexp) (c : com)
  | Output (a: aexp). (* <-- 새로 추가 *)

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
    (in custom com at level 89, x custom com at level 99,
     y at level 99) : com_scope.

Notation "'output' x" :=
  (Output x)
    (in custom com at level 89, x at level 99) : com_scope.

Check <{ skip }>.
Check <{ output 42 }>.

Reserved Notation
         "st '=[' c ']=>' st' , os"
         (at level 40, c custom com at level 99,
          st constr, st' constr at next level).
```

명령의 평가가 출력을 명시적으로 추적하도록 수정합니다. 예전의 평가 관계 `st` `=[` `c` `]=>` `st'` 대신 이제 아래의 `st` `=[` `c` `]=>` `st',` `os` 관계를 사용하는데, 여기서 `os`는 평가 도중에 만들어진 출력들의 열을 나타냅니다.

```coq (links := 81)
Inductive oceval : com → state → state → outputs → Prop :=
  | OE_Skip : ∀ st,
      st =[ skip ]=> st, []
  | OE_Asgn  : ∀ st a n x,
      aeval st a = n →
      st =[ x := a ]=> (x !-> n ; st), []
  | OE_Seq : ∀ c₁ c₂ st st' st'' os₁ os₂,
      st  =[ c₁ ]=> st', os₁  →
      st' =[ c₂ ]=> st'', os₂ →
      st  =[ c₁ ; c₂ ]=> st'', (os₁++os₂)
  | OE_If : ∀ st st' b c₁ c₂ os,
      (* 트릭: 두 if 분기 모두를 위한 규칙 하나 *)
      let c := if (beval st b) then c₁ else c₂ in
      st =[ c ]=> st', os →
      st =[ if b then c₁ else c₂ end]=> st', os
  | OE_While : ∀ b st st' os c,
      (* 트릭: while을 if+while로 평가합니다 *)
      st =[ if b then c; while b do c end else skip end ]=> st', os →
      st =[ while b do c end ]=> st', os
  | OE_Output : ∀ st a n, (* <-- 새로 추가 *)
      aeval st a = n →
      st =[ output a ]=> st, [n]
  where "st =[ c ]=> st' , os" := (oceval c st st' os).
```

최종 상태만 비교하는 원래의 비간섭성 정의는 공개적으로 관측 가능한 출력의 보안을 보장하지 못합니다.

아래의 `output_insecure_com1`과 `output_insecure_com2`는 출력을 통해 비밀을 누출하는 것이 분명한데도 여전히 비간섭성을 만족합니다.

```coq (links := 82)
Definition noninterferent L c := ∀ s₁ s₂ s₁' os₁ s₂' os₂,
  pub_equiv L s₁ s₂ →
  s₁ =[ c ]=> s₁', os₁ →
  s₂ =[ c ]=> s₂', os₂ →
  pub_equiv L s₁' s₂'.

Definition output_insecure_com1 : com :=
  <{ output Y }>.

Lemma noninterferent_output_insecure_com1 :
  noninterferent LXP output_insecure_com1.
Proof.
  unfold noninterferent. intros.
  invert H₀. invert H₁. auto.
Qed.

Definition output_insecure_com2 : com :=
  <{ if Y=0 then (output 1) else skip end }>.

Lemma noninterferent_output_insecure_com2 :
  noninterferent LXP output_insecure_com2.
Proof.
  unfold noninterferent. intros.
  invert H₀. invert H₁. simpl in ×.
  destruct (s₁ Y), (s₂ Y);
  simpl in *; subst c c₀; invert H₈; invert H₇; auto.
Qed.
```

제어 흐름 보안에서 착안한 출력 보안 성질을 정의합니다. 비간섭성처럼 최종 상태들을 연결하는 대신, 프로그램의 출력이 비밀과 무관할 것을 요구합니다.

```coq (links := 83)
Definition output_secure L c := ∀ s₁ s₂ s₁' os₁ s₂' os₂,
  pub_equiv L s₁ s₂ →
  s₁ =[ c ]=> s₁', os₁ →
  s₂ =[ c ]=> s₂', os₂ →
  os₁ = os₂.
```

이 성질은 출력이 비밀에 의존하는 프로그램을 허용하지 않습니다.

```coq (links := 84)
Lemma output_insecure_output_insecure_com1 :
  ¬ output_secure LXP output_insecure_com1.
Proof.
  unfold output_secure, output_insecure_com1.
  intro Hc.

  set (s₁ := Y !-> 0).
  set (s₂ := Y !-> 1).

  specialize (Hc s₁ s₂).

  assert (PEQUIV: pub_equiv LXP s₁ s₂).
  { clear Hc. intros x H. apply LXP_public in H. subst. reflexivity. }

  specialize (Hc s₁ [0] s₂ [1] PEQUIV). subst s₁ s₂.

  assert (Hcontra: [0] = [1]).
  { eapply Hc; econstructor; simpl; auto. }

  discriminate Hcontra.
Qed.

Lemma output_insecure_output_insecure_com2 :
  ¬ output_secure LXP output_insecure_com2.
Proof.
  unfold output_secure, output_insecure_com2.
  intro Hc.

  set (s₁ := Y !-> 0).
  set (s₂ := Y !-> 1).

  specialize (Hc s₁ s₂).

  assert (PEQUIV: pub_equiv LXP s₁ s₂).
  { clear Hc. intros x H. apply LXP_public in H. subst. reflexivity. }

  specialize (Hc s₁ [1] s₂ [] PEQUIV). subst s₁ s₂.

  assert (Hcontra: [1] = []).
  { eapply Hc.
    - repeat econstructor; simpl; auto.
    - eapply OE_If; simpl; auto. econstructor. }

  discriminate Hcontra.
Qed.
```

다음 과제들에서는 비간섭성과 출력 보안을 모두 강제하는 타입 시스템을 정의합니다. 그다음 타입 검사기를 작성하고, 그것이 타입 시스템에 대해 건전하고 완전하다는 것을 증명합니다. 마지막으로 여러분의 타입 시스템이 비간섭성과 출력 보안을 모두 함의한다는 것을 증명합니다.

`Admitted`로 표시된 보조정리와 정리는 모두 다 증명하지 못하더라도 각각 부분 점수를 받을 수 있습니다.

```coq (links := 85)
Reserved Notation "L ';;' pc '⊢ni-' c" (at level 40).

Inductive oni_well_typed (L:label_map) : label → com → Prop :=
  | ONIWT_Com : ∀ pc,
      L ;; pc ⊢ni- <{ skip }>
  | ONIWT_Asgn : ∀ pc X a la,
      L ⊢a- a \in la →
      can_flow (join pc la) (L X) = true →
      L ;; pc ⊢ni- <{ X := a }>
  | ONIWT_Seq : ∀ pc c₁ c₂,
      L ;; pc ⊢ni- c₁ →
      L ;; pc ⊢ni- c₂ →
      L ;; pc ⊢ni- <{ c₁ ; c₂ }>
  | ONIWT_If : ∀ pc b l c₁ c₂,
      L ⊢b- b \in l →
      L ;; (join pc l) ⊢ni- c₁ →
      L ;; (join pc l) ⊢ni- c₂ →
      L ;; pc ⊢ni- <{ if b then c₁ else c₂ end }>
  | ONIWT_While : ∀ pc b l c₁,
      L ⊢b- b \in l →
      L ;; (join pc l) ⊢ni- c₁ →
      L ;; pc ⊢ni- <{ while b do c₁ end }>
  (* 여기를 채우세요 *)
      (* <--- output에 대한 새 타이핑 규칙을 여기에 추가하세요 *)
  
where "L ';;' pc '⊢ni-' c" := (oni_well_typed L pc c).

Fixpoint oni_type_checker (L:label_map) (pc:label) (c:com) : bool :=
  match c with
  | <{ skip }> ⇒ true
  | <{ X := a }> ⇒ can_flow (join pc (label_of_aexp L a)) (L X)
  | <{ c₁ ; c₂ }> ⇒ oni_type_checker L pc c₁ && oni_type_checker L pc c₂
  | <{ if b then c₁ else c₂ end }> ⇒
      oni_type_checker L (join pc (label_of_bexp L b)) c₁ &&
      oni_type_checker L (join pc (label_of_bexp L b)) c₂
  | <{ while b do c₁ end }> ⇒
      oni_type_checker L (join pc (label_of_bexp L b)) c₁
  (* 여기를 채우세요 *)
   | _ ⇒ false (* <--- output에 대한 새 타입 검사 코드를 여기에 추가하세요 *)
    end.

Lemma oni_type_checker_sound : ∀ L pc c,
  oni_type_checker L pc c = true →
  L ;; pc ⊢ni- c.
Proof.
  intros L pc c. generalize dependent pc.
  induction c; intros pc H; simpl in *; try econstructor;
    try repeat rewrite andb_true_iff in *;
    try destruct H; try tauto;
    eauto using label_of_aexp_sound, label_of_bexp_sound.
  (* 여기를 채우세요 *) Admitted.

Lemma oni_type_checker_complete : ∀ L pc c,
  oni_type_checker L pc c = false →
  ~(L ;; pc ⊢ni- c).
Proof.
  intros L pc c H Hc. induction Hc; simpl in *;
    try rewrite andb_false_iff in *; try tauto; try congruence.
  - apply label_of_aexp_unique in H₀.
    rewrite H₀ in ×. congruence.
  - destruct H; apply label_of_bexp_unique in H₀; subst; eauto.
  - apply label_of_bexp_unique in H₀. subst. auto.
  (* 여기를 채우세요 *) Admitted.

Example not_ni_wt_output1 :
  ~(LXP ;; public ⊢ni- output_insecure_com1).
Proof.
  (* 여기를 채우세요 *) Admitted.

Example not_ni_wt_output2 :
  ~(LXP ;; public ⊢ni- output_insecure_com2).
Proof.
  (* 여기를 채우세요 *) Admitted.
```

비간섭성 증명은 `ni_well_typed`의 경우와 같은 구조를 따릅니다.

```coq (links := 86)
Lemma secret_run : ∀ L c s s' os,
  L;; secret ⊢ni- c →
  s =[ c ]=> s', os →
  pub_equiv L s s'.
Proof.
  intros L c s s' os Hwt Heval. induction Heval; inversion Hwt;
    subst; eauto using pub_equiv_trans, pub_equiv_refl.
  - (* 대입 경우: 암묵적 흐름을 막는 데 결정적입니다 *)
    apply pub_equiv_update_secret_r.
    + apply pub_equiv_refl.
    + (* 타입 시스템은 공개 변수에 대입하는 것을 막습니다 *)
      rewrite join_secret_l in H₄. apply can_flow_secret_l. apply H₄.
  - simpl in ×. destruct (beval st b); eapply IHHeval; eauto.
  - rewrite join_secret_l in H₃.
    eapply IHHeval. econstructor; eauto; simpl; econstructor; eauto.
Qed.

Corollary different_code : ∀ L c₁ c₂ s₁ s₂ s₁' s₂' os₁ os₂,
  L;; secret ⊢ni- c₁ →
  L;; secret ⊢ni- c₂ →
  pub_equiv L s₁ s₂ →
  s₁ =[ c₁ ]=> s₁', os₁ →
  s₂ =[ c₂ ]=> s₂', os₂ →
  pub_equiv L s₁' s₂'.
Proof.
  intros L c₁ c₂ s₁ s₂ s₁' s₂' os₁ os₂ Hwt1 Hwt2 Hequiv Heval1 Heval2.
  eapply secret_run in Hwt1; [| eassumption].
  eapply secret_run in Hwt2; [| eassumption].
  apply pub_equiv_sym in Hwt1.
  eapply pub_equiv_trans; try eassumption.
  eapply pub_equiv_trans; eassumption.
Qed.

Theorem oni_well_typed_noninterferent : ∀ L pc c,
  L;; pc ⊢ni- c →
  noninterferent L c.
Proof.
  intros L pc c Hwt s₁ s₂ s₁' os₁ s₂' os₂ Heq Heval1 Heval2.
  generalize dependent s₂'. generalize dependent os₂.
  generalize dependent s₂.
  generalize dependent pc.
  induction Heval1; intros pc Hwt s₂ Heq os₂' s₂' Heval2;
    invert Heval2; auto.
  - (* Asgn *) invert Hwt.
    apply can_flow_true_iff in H₃. destruct H₃ as [Hla | Hx].
    + (* la = public: 양쪽 모두 x에 같은 값을 대입합니다 *)
      apply join_public in Hla. destruct Hla as [_ Hla]. subst.
      rewrite (noninterferent_aexp Heq H₂).
      apply pub_equiv_update_same. assumption.
    + (* L x = secret: 대입되는 값은 상관없습니다 *)
      apply pub_equiv_update_secret; assumption.
  - (* Seq *) invert Hwt. eapply IHHeval1_2; try eassumption.
    eapply IHHeval1_1; eassumption.
  (* 나머지 경우가 그리 어렵지 않도록 규칙 OE_If와 OE_While을
     정의했습니다 (우리 증명에서 이 경우들은 15줄입니다) *)
  (* 여기를 채우세요 *) Admitted.
```

`output_secure`를 증명할 때는 `different_code`와 비슷하지만 출력에 관한 따름정리를 사용할 수 있습니다.

```coq (links := 87)
Lemma secret_run_no_output : ∀ L c s s' os,
  L;; secret ⊢ni- c →
  s =[ c ]=> s', os →
  os = [].
Proof.
  (* 여기를 채우세요 *) Admitted.

Corollary different_code_no_output : ∀ L c₁ c₂ s₁ s₂ s₁' s₂' os₁ os₂,
  L;; secret ⊢ni- c₁ →
  L;; secret ⊢ni- c₂ →
  pub_equiv L s₁ s₂ →
  s₁ =[ c₁ ]=> s₁', os₁ →
  s₂ =[ c₂ ]=> s₂', os₂ →
  os₁ = os₂.
Proof.
  intros L c₁ c₂ s₁ s₂ s₁' s₂' os₁ os₂ Hwt1 Hwt2 Hequiv Heval1 Heval2.
  eapply secret_run_no_output in Hwt1; [| eassumption].
  eapply secret_run_no_output in Hwt2; [| eassumption].
  subst. auto.
Qed.

Theorem oni_well_typed_output_secure : ∀ L pc c,
  L;; pc ⊢ni- c →
  output_secure L c.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 88)
End OUTPUT.

(* 2026-08-24 10:13 *)
```

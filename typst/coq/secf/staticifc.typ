// StaticIFC: 정보 흐름 제어 타입 시스템: 이 판의 몫. 본문은 /common/secf/staticifc.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/secf/staticifc.typ": staticifc
#show: chapter
#let linked = link-table(read("staticifc.links.tsv"))

#let ids = (
  "StaticIFC": <secf-StaticIFC>,
  "비간섭성 복습과 그 이상": <secf-StaticIFC-lab47>,
  "식에 레이블을 붙이는 타입 시스템": <secf-StaticIFC-lab49>,
  "레이블 결합하기": <secf-StaticIFC-lab50>,
  "산술식의 타이핑": <secf-StaticIFC-lab51>,
  "산술식의 레이블 계산하기": <secf-StaticIFC-lab52>,
  "산술식에 대한 타이핑에 의한 비간섭성": <secf-StaticIFC-lab53>,
  "불리언 식의 타이핑": <secf-StaticIFC-lab54>,
  "불리언 식의 레이블 계산하기": <secf-StaticIFC-lab55>,
  "불리언 식에 대한 타이핑에 의한 비간섭성": <secf-StaticIFC-lab56>,
  "비밀에 따른 분기를 막는 제한적인 타입 시스템": <secf-StaticIFC-lab57>,
  "cf_well_typed의 타입 검사기": <secf-StaticIFC-lab58>,
  "cf_well_typed인 안전한 프로그램:": <secf-StaticIFC-lab59>,
  "cf_well_typed가 막는 명시적 흐름:": <secf-StaticIFC-lab60>,
  "cf_well_typed가 막는 암묵적 흐름:": <secf-StaticIFC-lab61>,
  "cf_well_typed가 강제하는 비간섭성": <secf-StaticIFC-lab62>,
  "비간섭성만을 위해서는 너무 강한 cf_well_typed": <secf-StaticIFC-lab63>,
  "비밀에 따른 분기를 허용하는 IFC 타입 시스템": <secf-StaticIFC-lab65>,
  "ni_well_typed 관계의 타입 검사기": <secf-StaticIFC-lab66>,
  "서로 다른 코드를 실행하는 동기화되지 않은 실행 다루기": <secf-StaticIFC-lab67>,
  "ni_well_typed인 명령이 비간섭적임을 보이기": <secf-StaticIFC-lab68>,
  "종료 민감 비간섭성을 위한 타입 시스템": <secf-StaticIFC-lab69>,
  "TSNI 타입 검사기": <secf-StaticIFC-lab70>,
  "tsni와 동치인 특성화": <secf-StaticIFC-lab75>,
  "먼저 ts_well_typed가 noninterference를 강제함을 증명하기": <secf-StaticIFC-lab76>,
  "이를 이용해 ts_well_typed가 동등 종료를 강제함을 보이기": <secf-StaticIFC-lab77>,
  "모두 합쳐서 ts_well_typed가 tsni를 강제함을 증명하기": <secf-StaticIFC-lab78>,
  "프로그램 분할 (선택 사항)": <secf-StaticIFC-lab80>,
  "제어 흐름 보안": <secf-StaticIFC-lab85>,
  "분기를 기록하는 계측된 의미론": <secf-StaticIFC-lab86>,
  "제어 흐름 보안의 정의": <secf-StaticIFC-lab87>,
  "제어 흐름 보안의 증명": <secf-StaticIFC-lab88>,
  "연습문제: 공개 출력 추가하기": <secf-StaticIFC-lab90>,
  "Noninterference": <secf-Noninterference>,
  "secf-Bib-Sabelfeld-and_Myers_2003": <secf-Bib-Sabelfeld-and_Myers_2003>,
  "secf-Bib-Volpano-et_al_1996": <secf-Bib-Volpano-et_al_1996>,
  "secf-Bib-Volpano-and_Smith_1997": <secf-Bib-Volpano-and_Smith_1997>,
  "secf-Bib-Zdancewic-et_al_2002": <secf-Bib-Zdancewic-et_al_2002>,
  "secf-Bib-Fournet-et_al_2009": <secf-Bib-Fournet-et_al_2009>,
  "secf-Bib-Molnar-et_al_2005": <secf-Bib-Molnar-et_al_2005>,
)

#let parts = (
  // StaticIFC
  "StaticIFC 1": linked(1)[```coq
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
```],
  // 비간섭성 복습과 그 이상
  "비간섭성 복습과 그 이상 1": ```coq
Print label. (* = Inductive label := public | secret *)
Print label_map. (* = total_map label = string -> label *)
```,
  "비간섭성 복습과 그 이상 2": ```coq
Print pub_equiv.
(* fun L s1 s2 => forall x : string, L x = public -> s1 x = s2 x *)
```,
  "비간섭성 복습과 그 이상 3": ```coq
Print noninterferent_com. (*
fun L c ⇒ ∀ s1 s2 s1' s2',
  pub_equiv L s1 s2 →
  s1 =[ c ]=> s1' →
  s2 =[ c ]=> s2' →
  pub_equiv L s1' s2'.
*)
```,
  "비간섭성 복습과 그 이상 4": ```coq
Print secure_com. (* = <{ X := X+1; Y := (X-1)+Y*2 }> *)
```,
  "비간섭성 복습과 그 이상 5": linked(2)[```coq
Print LXP. (* = (X !-> public; __ !-> secret) *)

Check noninterferent_secure_com_a_bit_harder :
  noninterferent_com LXP secure_com.
```],
  "interferent_com_insecure_com1": linked(3)[```coq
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
```],
  "비간섭성 복습과 그 이상 6": ```coq
Print insecure_com2.
(* = <{ if Y = 0
        then Y := 42
        else X := X+1 (* <- 나쁜 암묵적 흐름! *)
        end }> *)
```,
  "interferent_insecure_com2_a_bit_harder": linked(4)[```coq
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
```],
  "secure_com2": linked(5)[```coq
Definition secure_com2 :=
  <{ if Y = 0
     then X := Y (* <- 무해한 명시적 흐름 *)
     else X := 0 (* <- 무해한 암묵적 흐름 *)
     end }>.
```],
  "secure_com2_leaves_X_eq_0": linked(6)[```coq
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
```],
  "noninterference_secure_com2": linked(7)[```coq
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
```],
  "연습문제 noninterferent_secure_com1'": body => [
=== 연습문제: 별 2개, 표준 (noninterferent\_secure\_com1') <secf-StaticIFC-lab48>

#body
],
  "secure_com1'": linked(8)[```coq
Definition secure_com1' : com :=
  <{ X := Y+1; (* <- 무해한 명시적 흐름 *)
     Y := X+Y×2;
     X := 42 (* <- X는 나중에 덮어쓰입니다 *) }>.
```],
  "secure_com1'_leaves_X_eq_42": linked(9)[```coq
Lemma secure_com1'_leaves_X_eq_42 : ∀ s s',
  s =[ secure_com1' ]=> s' → s' X = 42.
Proof.
  (* 여기를 채우세요 *) Admitted.
```],
  "noninterferent_secure_com1'": linked(10)[```coq
Lemma noninterferent_secure_com1' :
  noninterferent_com LXP secure_com1'.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  // 식에 레이블을 붙이는 타입 시스템
  // 레이블 결합하기
  "join": linked(11)[```coq
Definition join (l₁ l₂ : label) : label :=
  match l₁ with
  | public ⇒ l₂
  | secret ⇒ secret
  end.
```],
  "join_public_iff": linked(12)[```coq
Lemma join_public_iff : ∀ {l₁ l₂},
  join l₁ l₂ = public ↔ l₁ = public ∧ l₂ = public.
Proof.
  intros [|] [|]; split; intros H; try discriminate H;
    try destruct H; auto.
Qed.
```],
  "join_commutative": linked(13)[```coq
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
```],
  // 산술식의 타이핑
  "산술식의 타이핑 1": ```
----------------  (T_Num)
L ⊢a- n ∈ public
```,
  "산술식의 타이핑 2": ```
-------------  (T_Id)
L ⊢a- X ∈ L X
```,
  "산술식의 타이핑 3": ```
L ⊢a- a₁ ∈ l₁    L ⊢a- a₂ ∈ l₂
------------------------------  (T_Plus)
   L ⊢a- a₁+a₂ ∈ join l₁ l₂
```,
  "산술식의 타이핑 4": ```
L ⊢a- a₁ ∈ l₁    L ⊢a- a₂ ∈ l₂
------------------------------  (T_Minus)
   L ⊢a- a₁-a₂ ∈ join l₁ l₂
```,
  "산술식의 타이핑 5": ```
L ⊢a- a₁ ∈ l₁    L ⊢a- a₂ ∈ l₂
------------------------------  (T_Mult)
   L ⊢a- a₁*a₂ ∈ join l₁ l₂
```,
  "aexp_has_label": linked(14)[```coq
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
```],
  // 산술식의 레이블 계산하기
  "label_of_aexp": linked(15)[```coq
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
```],
  // 산술식에 대한 타이핑에 의한 비간섭성
  "noninterferent_aexp": linked(16)[```coq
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
```],
  // 불리언 식의 타이핑
  "불리언 식의 타이핑 1": ```
-------------------  (T_True)
L ⊢b- true ∈ public
```,
  "불리언 식의 타이핑 2": ```
--------------------  (T_False)
L ⊢b- false ∈ public
```,
  "불리언 식의 타이핑 3": ```
L ⊢a- a₁ ∈ l₁    L ⊢a- a₂ ∈ l₂
------------------------------  (T_Eq)
   L ⊢b- a₁=a₂ ∈ join l₁ l₂
```,
  "불리언 식의 타이핑 4": ```
    ...
L ⊢b- b ∈ l
------------  (T_Not)
L ⊢b- ~b ∈ l
```,
  "불리언 식의 타이핑 5": ```
L ⊢b- b₁ ∈ l₁    L ⊢b- b₂ ∈ l₂
------------------------------  (T_And)
  L ⊢b- b₁&&b₂ ∈ join l₁ l₂
```,
  "bexp_has_label": linked(17)[```coq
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
```],
  // 불리언 식의 레이블 계산하기
  "label_of_bexp": linked(18)[```coq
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
```],
  // 불리언 식에 대한 타이핑에 의한 비간섭성
  "noninterferent_bexp": linked(19)[```coq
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
```],
  // 비밀에 따른 분기를 막는 제한적인 타입 시스템
  "can_flow": linked(20)[```coq
Definition can_flow (la lx : label) : bool :=
  match la, lx with
  | secret, public ⇒ false
  | _, _ ⇒ true
  end.
```],
  "can_flow_true_iff": linked(21)[```coq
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
```],
  "비밀에 따른 분기를 막는 제한적인 타입 시스템 1": ```
-----------  (CFWT_Skip)
L ⊢cf- skip
```,
  "비밀에 따른 분기를 막는 제한적인 타입 시스템 2": ```
L ⊢a- a ∈ la   can_flow la (L X) = true
---------------------------------------  (CFWT_Asgn)
             L ⊢cf- X := a
```,
  "비밀에 따른 분기를 막는 제한적인 타입 시스템 3": ```
L ⊢cf- c₁    L ⊢cf- c₂
----------------------  (CFWT_Seq)
     L ⊢cf- c₁;c₂
```,
  "비밀에 따른 분기를 막는 제한적인 타입 시스템 4": ```
L ⊢b- b ∈ public    L ⊢cf- c₁    L ⊢cf- c₂
------------------------------------------  (CFWT_If)
     L ⊢cf- if b then c₁ else c₂ end
```,
  "비밀에 따른 분기를 막는 제한적인 타입 시스템 5": ```
L ⊢b- b ∈ public    L ⊢cf- c
----------------------------  (CFWT_While)
  L ⊢cf- while b do c end
```,
  "cf_well_typed": linked(22)[```coq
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
```],
  // cf_well_typed의 타입 검사기
  "cf_type_checker": linked(23)[```coq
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
```],
  "cf_type_checker_sound": linked(24)[```coq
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
```],
  "cf_well_typed의 타입 검사기 1": [
위 증명에서는 `econstructor` 택틱을 사용하는데, 이 택틱은 `constructor`와 `eapply`를 섞어 놓은 것으로 볼 수 있습니다. `constructor`처럼 목표에 성공적으로 적용되는 첫 번째 생성자를 적용합니다. `eapply`처럼, 적용한 생성자의 전칭 양화된 변수를 모두 곧바로 인스턴스화할 필요는 없고, 대신 존재 변수로 남겨 두었다가 나중에(예를 들어 `eassumption`이나 `eauto`로) 인스턴스화할 수 있습니다. 이 장에서는 이 택틱을 `eexists`와 함께 많이 사용합니다. `eexists`는 존재 변수를 도입해서 존재 양화사의 증인을 제시하는 일을 뒤로 미룹니다.
],
  "cf_type_checker_complete": linked(25)[```coq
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
```],
  // cf_well_typed인 안전한 프로그램:
  "cf_wt_secure_com": linked(26)[```coq
Example cf_wt_secure_com :
  LXP ⊢cf- <{ X := X+1;  (* 검사: can_flow public public (OK!)  *)
               Y := X+Y×2 (* 검사: can_flow secret secret (OK!)  *)
             }>.
Proof. apply cf_type_checker_sound. reflexivity. Qed.
```],
  // cf_well_typed가 막는 명시적 흐름:
  "not_cf_wt_insecure_com1": linked(27)[```coq
Example not_cf_wt_insecure_com1 :
  ~(LXP ⊢cf- <{ X := Y+1;  (* 검사: can_flow secret public (실패!) *)
                 Y := X+Y×2 (* 검사: can_flow secret secret (OK!)  *)
               }>).
Proof. apply cf_type_checker_complete. reflexivity. Qed.
```],
  // cf_well_typed가 막는 암묵적 흐름:
  "not_cf_wt_insecure_com2": linked(28)[```coq
Example not_cf_wt_insecure_com2 :
  ~(LXP ⊢cf- <{ if Y=0  (* 검사: L ⊢b- Y=0 ∈ public (실패!) *)
                 then Y := 42
                 else X := X+1 (* <- 나쁜 암묵적 흐름! *)
                 end }>).
Proof. apply cf_type_checker_complete. reflexivity. Qed.
```],
  // cf_well_typed가 강제하는 비간섭성
  "pub_equiv_update_same": linked(29)[```coq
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
```],
  "cf_well_typed_noninterferent": linked(30)[```coq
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
```],
  "cf_well_typed가 강제하는 비간섭성 1": ```
forall s1 s2 s1' s2',
  pub_equiv L s1 s2 ->
  s1 =[ c ]=> s1' ->
  s2 =[ c ]=> s2' ->
  pub_equiv L s1' s2'.
```,
  // 비간섭성만을 위해서는 너무 강한 cf_well_typed
  "연습문제 not_cf_wt_noninterferent_com": body => [
==== 연습문제: 별 1개, 표준 (not\_cf\_wt\_noninterferent\_com) <secf-StaticIFC-lab64>

#body
],
  "not_cf_wt_noninterferent_com": linked(31)[```coq
Example not_cf_wt_noninterferent_com :
  ~(LXP ⊢cf- <{ if Y=0 (* 검사: L ⊢b- Y=0 ∈ public (실패!) *)
                 then Z := 0
                 else skip
                 end }>).
Proof. (* 여기를 채우세요 *) Admitted.
☐
```],
  "not_cf_wt_noninterferent_com_is_noninterferent": linked(32)[```coq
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
```],
  // 비밀에 따른 분기를 허용하는 IFC 타입 시스템
  "비밀에 따른 분기를 허용하는 IFC 타입 시스템 1": ```
-----------------  (NIWT_Skip)
L ;; pc ⊢ni- skip
```,
  "비밀에 따른 분기를 허용하는 IFC 타입 시스템 2": ```
L ⊢a- a ∈ la   can_flow (join pc la) (L X) = true
-------------------------------------------------  (NIWT_Asgn)
               L ;; pc ⊢ni- X := a
```,
  "비밀에 따른 분기를 허용하는 IFC 타입 시스템 3": ```
L ;; pc ⊢ni- c₁    L ;; pc ⊢ni- c₂
----------------------------------  (NIWT_Seq)
        L ;; pc ⊢ni- c₁;c₂
```,
  "비밀에 따른 분기를 허용하는 IFC 타입 시스템 4": ```
L ⊢b- b ∈ l    L ;; join pc l ⊢ni- c₁
       L ;; join pc l ⊢ni- c₂
-------------------------------------  (NIWT_If)
L ;; pc ⊢ni- if b then c₁ else c₂ end
```,
  "비밀에 따른 분기를 허용하는 IFC 타입 시스템 5": ```
L ⊢b- b ∈ l    L ;; join pc l ⊢ni- c
------------------------------------  (NIWT_While)
   L ;; pc ⊢ni- while b do c end
```,
  "비밀에 따른 분기를 허용하는 IFC 타입 시스템 6": [
순차 규칙도 겉보기보다 흥미롭습니다. `c₁`과 `c₂` 모두 순차 전체와 _같은_ `pc` 레이블 아래에서 타입 검사됩니다. 특히 `c₁` _안에서_ 비밀에 따라 분기하면 `c₁`의 분기들에 대해서만 pc 레이블이 올라갑니다. 이 분기들이 끝나면 제어 흐름은 하나의 프로그램 지점으로 다시 합쳐지고, 어느 분기를 택했든 `c₂`가 실행됩니다. 따라서 `c₁`의 분기에 영향을 받지 않는 원래의 `pc` 레이블에서 `c₂`를 타입 검사해도 괜찮습니다. 예를 들어 `[if` `Y` `=` `0` `then` `Z` `:=` `0` `else` `skip` `end;` `X` `:=` `42]`는 타입이 올바릅니다. 공개 변수 `X`에 대한 대입은 제어 흐름이 합쳐진 뒤에야 일어나므로, 비밀 `Y`에 관한 정보를 전혀 누출하지 않습니다. 이렇게 pc 레이블을 되돌릴 수 있는 것은 Imp에 구조적 제어 흐름만 있기 때문입니다. 구조화되지 않은 점프(예를 들어 `goto`)가 있는 언어에서는 pc 레이블을 추적하기가 훨씬 어려울 것입니다.
],
  "ni_well_typed": linked(33)[```coq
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
```],
  // ni_well_typed 관계의 타입 검사기
  "ni_type_checker": linked(34)[```coq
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
```],
  "secure_com3": linked(35)[```coq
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
```],
  "not_ni_wt_insecure_com2": linked(36)[```coq
Example not_ni_wt_insecure_com2 :
  ~(LXP ;; public ⊢ni-
    <{ if Y=0  (* pc 레이블을 public에서 secret으로 올립니다 *)
       then Y := 42
       else X := X+1 (* 검사: can_flow secret public (실패!)  *)
       end }>).
Proof. apply ni_type_checker_complete. reflexivity. Qed.
```],
  // 서로 다른 코드를 실행하는 동기화되지 않은 실행 다루기
  "secret_run": linked(37)[```coq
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
```],
  // ni_well_typed인 명령이 비간섭적임을 보이기
  "ni_well_typed_noninterferent": linked(38)[```coq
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
```],
  // 종료 민감 비간섭성을 위한 타입 시스템
  "종료 민감 비간섭성을 위한 타입 시스템 1": ```
L ⊢b- b ∈ l    L ;; join pc l ⊢ni- c
------------------------------------  (NIWT_While)
   L ;; pc ⊢ni- while b do c end
```,
  "종료 민감 비간섭성을 위한 타입 시스템 2": ```
L ⊢b- b ∈ public    L ;; public ⊢ts- c
--------------------------------------  (TSWT_While)
  L ;; public ⊢ts- while b do c end
```,
  "ts_well_typed": linked(39)[```coq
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
```],
  // TSNI 타입 검사기
  "연습문제 ts_type_checker": body => [
==== 연습문제: 별 2개, 표준 (ts\_type\_checker) <secf-StaticIFC-lab71>

#body
],
  "ts_type_checker": linked(40)[```coq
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
```],
  "연습문제 ts_type_checker_sound": body => [
==== 연습문제: 별 2개, 표준 (ts\_type\_checker\_sound) <secf-StaticIFC-lab72>

#body
],
  "ts_type_checker_sound": linked(41)[```coq
Lemma ts_type_checker_sound : ∀ L pc c,
  ts_type_checker L pc c = true →
  L ;; pc ⊢ts- c.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 ts_type_checker_complete": body => [
==== 연습문제: 별 2개, 표준 (ts\_type\_checker\_complete) <secf-StaticIFC-lab73>

#body
],
  "ts_type_checker_complete": linked(42)[```coq
Lemma ts_type_checker_complete : ∀ L pc c,
  ts_type_checker L pc c = false →
  ~(L ;; pc ⊢ts- c).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "TSNI 타입 검사기 1": ```coq
Print termination_leak.
(* =  <{ if Y = 0                    (* Y는 비밀 변수입니다 *)
         then while true do skip end (* Y = 0이면 영원히 실행합니다 *)
         else skip                   (* Y <> 0이면 즉시 종료합니다 *)
         end }>. *)
```,
  "ni_termination_leak": linked(43)[```coq
Example ni_termination_leak :
  LXP ;; public ⊢ni- termination_leak.
Proof. apply ni_type_checker_sound. reflexivity. Qed.
```],
  "연습문제 not_ts_non_termination_com": body => [
==== 연습문제: 별 1개, 표준 (not\_ts\_non\_termination\_com) <secf-StaticIFC-lab74>

#body
],
  "not_ts_non_termination_com": linked(44)[```coq
Example not_ts_non_termination_com :
  ~(LXP ;; public ⊢ts- termination_leak).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "TSNI 타입 검사기 2": ```coq
Print tsni_com_R.
(* fun R L c => *)
(*   forall s1 s2 s1', *)
(*   R c s₁ s₁' -> *)
(*   pub_equiv L s1 s2 -> *)
(*   (exists s2', R c s2 s2' /\ pub_equiv L s1' s2'). *)
```,
  "tsni_com": linked(45)[```coq
Definition tsni_com := tsni_com_R ceval.
```],
  // tsni와 동치인 특성화
  "pub_equiv_equiterminating": linked(46)[```coq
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
```],
  // 먼저 ts_well_typed가 noninterference를 강제함을 증명하기
  "ts_well_typed_ni_well_typed": linked(47)[```coq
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
```],
  // 이를 이용해 ts_well_typed가 동등 종료를 강제함을 보이기
  "ts_secret_run_terminating": linked(48)[```coq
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
```],
  "ts_wt_pub_equiv_equiterminating": linked(49)[```coq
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
```],
  // 모두 합쳐서 ts_well_typed가 tsni를 강제함을 증명하기
  "ts_well_typed_tsni": linked(50)[```coq
Corollary ts_well_typed_tsni : ∀ L c,
  L;; public ⊢ts- c →
  tsni_com L c.
Proof.
  intros L c Hwt. apply tsni_com_tsni_alt_same. split.
  - apply ts_well_typed_noninterferent. assumption.
  - eapply ts_wt_pub_equiv_equiterminating. assumption.
Qed.
```],
  "연습문제 cf_well_typed_tsni": body => [
==== 연습문제: 별 2개, 표준 (cf\_well\_typed\_tsni) <secf-StaticIFC-lab79>

#body
],
  "cf_well_typed_ts_well_typed": linked(51)[```coq
Theorem cf_well_typed_ts_well_typed : ∀ L c,
  L ⊢cf- c →
  L;; public ⊢ts- c.
Proof.
  (* 여기를 채우세요 *) Admitted.
```],
  "cf_well_typed_tsni": linked(52)[```coq
Corollary cf_well_typed_tsni : ∀ L c,
  L ⊢cf- c →
  tsni_com L c.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  // 프로그램 분할 (선택 사항)
  "pub_slice": linked(53)[```coq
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
```],
  "can_flow_public": linked(54)[```coq
Lemma can_flow_public : ∀ {l},
  can_flow l public = true → l = public.
Proof. destruct l; [reflexivity | discriminate]. Qed.
```],
  "termination_leak_ni_well_typed": linked(55)[```coq
Print termination_leak.
(* = <{ if Y = 0
        then while true do skip end
        else skip end }> *)

Example termination_leak_ni_well_typed :
  LXP ;; public ⊢ni- termination_leak.
Proof. apply ni_type_checker_sound. reflexivity. Qed.
```],
  "pub_slice_termination_leak": linked(56)[```coq
Definition pub_slice_termination_leak : com :=
  <{ skip }>.

Lemma pub_slice_termination_leak_check :
  pub_slice LXP termination_leak = pub_slice_termination_leak.
Proof. reflexivity. Qed.
```],
  "pub_slice_secure_com3": linked(57)[```coq
Print secure_com3.
(* = <{ if Y=0 then Z := 0 else skip end; X := 42 }> *)

Definition pub_slice_secure_com3 : com :=
  <{ skip; X := 42 }>.

Lemma pub_slice_secure_com3_check :
  pub_slice LXP secure_com3 = pub_slice_secure_com3.
Proof. reflexivity. Qed.
```],
  "연습문제 pub_slice_secure_com": body => [
=== 연습문제: 별 1개, 표준, 선택 (pub\_slice\_secure\_com) <secf-StaticIFC-lab81>

#body
],
  "프로그램 분할 (선택 사항) 1": ```coq
Print secure_com.
(* = <{ X := X+1; Y := (X-1)+Y*2 }> *)
```,
  "secure_com_ni_well_typed": linked(58)[```coq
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
```],
  "pub_slice_fwd_correct": linked(59)[```coq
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
```],
  "연습문제 pub_slice_fwd_correct_split": body => [
=== 연습문제: 별 1개, 표준, 선택 (pub\_slice\_fwd\_correct\_split) <secf-StaticIFC-lab82>

#body
],
  "pub_slice_fwd_correct_split": linked(60)[```coq
Corollary pub_slice_fwd_correct_split : ∀ L c s s',
  L ;; public ⊢ni- c →
  s =[ c ]=> s' →
  ∃ t',
    split_state s L public =[ pub_slice L c ]=> t' ∧
    pub_equiv L s' t'.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "프로그램 분할 (선택 사항) 2": ```coq
Print secure_com2.
(* = <{ if Y = 0 then X := Y else X := 0 end }> *)
```,
  "pub_slice_secure_com2": linked(61)[```coq
Lemma pub_slice_secure_com2 :
  pub_slice LXP secure_com2 = <{ skip }>.
Proof. reflexivity. Qed.
```],
  "pub_slice_secure_com2_incorrect": linked(62)[```coq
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
```],
  "pub_slice_merge": linked(63)[```coq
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
```],
  "pub_slice_split_merge": linked(64)[```coq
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
```],
  "partition_com": linked(65)[```coq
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
```],
  "연습문제 noninterferent_com_partition": body => [
=== 연습문제: 별 2개, 표준, 선택 (noninterferent\_com\_partition) <secf-StaticIFC-lab83>

#body
],
  "noninterferent_com_partition": linked(66)[```coq
Theorem noninterferent_com_partition : ∀ L c,
  noninterferent_com_R (partition_com L) L c.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "transparent_partition_com": linked(67)[```coq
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
```],
  "tsni_com_partition": linked(68)[```coq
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
```],
  "ts_asgn_inv": linked(69)[```coq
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
```],
  "pub_slice_bwd_correct": linked(70)[```coq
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
```],
  "pub_slice_tsni": linked(71)[```coq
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
```],
  "연습문제 pub_slice_equiterminating": body => [
=== 연습문제: 별 2개, 표준, 선택 (pub\_slice\_equiterminating) <secf-StaticIFC-lab84>

#body
],
  "pub_slice_equiterminating": linked(72)[```coq
Corollary pub_slice_equiterminating : ∀ L c s t,
  L ;; public ⊢ts- c →
  pub_equiv L s t →
  ((∃ s', s =[ c ]=> s') ↔
   (∃ t', t =[ pub_slice L c ]=> t')).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  // 제어 흐름 보안
  "branches": linked(73)[```coq
Definition branches := list bool.
```],
  // 분기를 기록하는 계측된 의미론
  "분기를 기록하는 계측된 의미론 1": ```
---------------------  (CFE_Skip)
st =[ skip ]=> st, []
```,
  "분기를 기록하는 계측된 의미론 2": ```
          aeval st a = n
-----------------------------------  (CFE_Asgn)
st =[ x := a ]=> (x !-> n ; st), []
```,
  "분기를 기록하는 계측된 의미론 3": ```
st =[ c₁ ]=> st', bs₁   st' =[ c₂ ]=> st'', bs₂
-----------------------------------------------  (CFE_Seq)
       st =[ c₁;c₂ ]=> st'', (bs₁++bs₂)
```,
  "분기를 기록하는 계측된 의미론 4": ```
   beval st b = true     st =[ c₁ ]=> st', bs₁
-------------------------------------------------  (CFE_IfTrue)
st =[ if b then c₁ else c₂ end ]=> st', true::bs₁
```,
  "분기를 기록하는 계측된 의미론 5": ```
   beval st b = false    st =[ c₂ ]=> st', bs₂
--------------------------------------------------  (CFE_IfFalse)
st =[ if b then c₁ else c₂ end ]=> st', false::bs₂
```,
  "분기를 기록하는 계측된 의미론 6": ```
st =[ if b then (c; while b do c end) else skip end ]=> st', bs
---------------------------------------------------------------  (CFE_While)
              st =[ while b do c end ]=> st', bs
```,
  "cf_ceval": linked(74)[```coq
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
```],
  // 제어 흐름 보안의 정의
  "cf_secure": linked(75)[```coq
Definition cf_secure L c := ∀ s₁ s₂ s₁' s₂' bs₁ bs₂,
  pub_equiv L s₁ s₂ →
  s₁ =[ c ]=> s₁', bs₁ →
  s₂ =[ c ]=> s₂', bs₂ →
  bs₁ = bs₂.
```],
  // 제어 흐름 보안의 증명
  "cf_well_typed_cf_secure": linked(76)[```coq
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
```],
  "제어 흐름 보안의 증명 1": ```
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
```,
  "연습문제 cf_well_typed_ts_cf_secure": body => [
==== 연습문제: 별 4개, 표준 (cf\_well\_typed\_ts\_cf\_secure) <secf-StaticIFC-lab89>

#body
],
  "ts_cf_secure": linked(77)[```coq
Definition ts_cf_secure L c := ∀ s₁ s₂ s₁' bs₁,
  pub_equiv L s₁ s₂ →
  s₁ =[ c ]=> s₁', bs₁ →
  ∃ s₂', s₂ =[ c ]=> s₂', bs₁.
```],
  "cf_well_typed_ts_cf_secure": linked(78)[```coq
Theorem cf_well_typed_ts_cf_secure : ∀ L c,
  L ⊢cf- c →
  ts_cf_secure L c.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  // 연습문제: 공개 출력 추가하기
  "연습문제: 공개 출력 추가하기 1": linked(79)[```coq
Module OUTPUT.
```],
  "연습문제 public_outputs": body => [
=== 연습문제: 별 5개, 표준 (public\_outputs) <secf-StaticIFC-lab91>

#body
],
  "outputs": linked(80)[```coq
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
```],
  "oceval": linked(81)[```coq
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
```],
  "noninterferent": linked(82)[```coq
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
```],
  "output_secure": linked(83)[```coq
Definition output_secure L c := ∀ s₁ s₂ s₁' os₁ s₂' os₂,
  pub_equiv L s₁ s₂ →
  s₁ =[ c ]=> s₁', os₁ →
  s₂ =[ c ]=> s₂', os₂ →
  os₁ = os₂.
```],
  "output_insecure_output_insecure_com1": linked(84)[```coq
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
```],
  "oni_well_typed": linked(85)[```coq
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
```],
  "different_code": linked(86)[```coq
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
```],
  "secret_run_no_output": linked(87)[```coq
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
```],
  "연습문제: 공개 출력 추가하기 2": linked(88)[```coq
End OUTPUT.

(* 2026-08-24 10:13 *)
```],
  // Lean 판에 처음에 없던 장으로 가는 링크 (Lean 판은 그 장이 들어오기 전까지 글자만 씁니다)
  "링크 secf-SpecCT": body => link(<secf-SpecCT>, body),
)

#staticifc(..side(ids, parts))

// PE: 부분 평가: 이 판의 몫. 본문은 /common/plf/pe.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/plf/pe.typ": pe
#show: chapter
#let linked = link-table(read("pe.links.tsv"))

#let ids = (
  "PE": <plf-PE>,
  "상수 접기의 일반화": <plf-PE-lab540>,
  "부분 상태": <plf-PE-lab541>,
  "산술식": <plf-PE-lab542>,
  "불리언 식": <plf-PE-lab543>,
  "루프가 없는 명령의 부분 평가": <plf-PE-lab544>,
  "대입": <plf-PE-lab545>,
  "조건문": <plf-PE-lab546>,
  "부분 평가 관계": <plf-PE-lab547>,
  "예제": <plf-PE-lab548>,
  "부분 평가의 정확성": <plf-PE-lab549>,
  "루프의 부분 평가": <plf-PE-lab550>,
  "예제 (2)": <plf-PE-lab551>,
  "정확성": <plf-PE-lab552>,
  "순서도 프로그램의 부분 평가": <plf-PE-lab553>,
  "기본 블록": <plf-PE-lab554>,
  "순서도 프로그램": <plf-PE-lab555>,
  "기본 블록과 순서도 프로그램의 부분 평가": <plf-PE-lab556>,
  "Equiv": <plf-Equiv>,
)

#let parts = (
  // PE
  "PE 1": ```coq
(* 이 장은 Chung-chieh Shan 이 쓰고 관리합니다 *)
```,
  "PE 2": ```coq
X := 3; Y := X + 1
```,
  "PE 3": ```coq
X := 3; Y := 4
```,
  "PE 4": ```coq
X := 3; Y := (X + 1) - Y
```,
  "PE 5": ```coq
X := 3; Y := 4 - Y
```,
  "PE 6": linked(1)[```coq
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
```],
  // 상수 접기의 일반화
  // 부분 상태
  "pe_state": linked(2)[```coq
Definition pe_state := list (string × nat).
```],
  "pe_lookup": linked(3)[```coq
Fixpoint pe_lookup (pe_st : pe_state) (V:string) : option nat :=
  match pe_st with
  | [] ⇒ None
  | (V',n')::pe_st ⇒ if String.eqb V V' then Some n'
                      else pe_lookup pe_st V
  end.
```],
  "empty_pe_state": linked(4)[```coq
Definition empty_pe_state : pe_state := [].
```],
  "부분 상태 1": ```coq
compare V V'
```,
  "부분 상태 2": [
는 `String.eqb` `V` `V'`에 대한 경우 분석으로 추론한다는 뜻입니다. `V` `=` `V'`인 경우에는 이 택틱이 모든 곳에서 `V'`를 `V`로 치환합니다.
],
  "pe_domain": linked(5)[```coq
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
```],
  "부분 상태 3": [
앞으로 표준 라이브러리의 `In` 성질을 많이 사용할 것입니다. 이것은 `Logic.v`에도 정의되어 있습니다.
],
  "부분 상태 4": ```coq
Print In.
(* ===> Fixpoint In {A:Type} (a: A) (l:list A) : Prop :=
           match l with
           |  => False
           | b :: m => b = a \/ In a m
            end
        : forall A : Type, A -> list A -> Prop *)
```,
  "부분 상태 5": [
이미 만나 본 `In`에 관한 여러 보조정리 외에, (표준 라이브러리에서 가져온) 다음 보조정리도 유용할 것입니다.
],
  "부분 상태 6": linked(6)[```coq
Check filter_In.
(* ===> filter_In : forall (A : Type) (f : A -> bool) (x : A) (l : list A),
            In x (filter f l) <-> In x l /\ f x = true  *)
```],
  "inb": linked(7)[```coq
Fixpoint inb {A : Type} (eqb : A → A → bool) (a : A) (l : list A) :=
  match l with
  | [] ⇒ false
  | a'::l' ⇒ eqb a a' || inb eqb a l'
  end.
```],
  "부분 상태 7": [
`reflect` 성질을 이용하면 `inb`와 `In`을 쉽게 관련지을 수 있습니다.
],
  "inbP": linked(8)[```coq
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
```],
  // 산술식
  "pe_aexp": linked(9)[```coq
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
```],
  "test_pe_aexp1": linked(10)[```coq
Example test_pe_aexp1:
  pe_aexp [(X,3)] <{X + 1 + Y}>
  = <{4 + Y}>.
Proof. reflexivity. Qed.

Example text_pe_aexp2:
  pe_aexp [(Y,3)] <{X + 1 + Y}>
  = <{X + 1 + 3}>.
Proof. reflexivity. Qed.
```],
  "pe_consistent": linked(11)[```coq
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
```],
  "산술식 1": ```coq
X := 3; Y := X - Y; X := 4
```,
  "산술식 2": ```coq
Y := 3 - Y; X := 4
```,
  "산술식 3": ```coq
pe_aexp [(X,3)] (X - Y)
```,
  "산술식 4": ```coq
X := 3; Y := X - Y; X := 4
```,
  "산술식 5": ```coq
Y := X - Y; X := 4
```,
  "pe_update": linked(12)[```coq
Fixpoint pe_update (st:state) (pe_st:pe_state) : state :=
  match pe_st with
  | [] ⇒ st
  | (V,n)::pe_st ⇒ t_update (pe_update st pe_st) V n
  end.

Example test_pe_update:
  pe_update (Y !-> 1) [(X,3);(Z,2)]
  = (X !-> 3 ; Z !-> 2 ; Y !-> 1).
Proof. reflexivity. Qed.
```],
  "false_eqb_string": linked(13)[```coq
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
```],
  "pe_update_consistent": linked(14)[```coq
Theorem pe_update_consistent: ∀ st pe_st,
  pe_consistent (pe_update st pe_st) pe_st.
Proof. intros st pe_st V n H. rewrite pe_update_correct.
  destruct (pe_lookup pe_st V); inversion H. reflexivity. Qed.

Theorem pe_consistent_update: ∀ st pe_st,
  pe_consistent st pe_st → ∀ V, st V = pe_update st pe_st V.
Proof. intros st pe_st H V. rewrite pe_update_correct.
  remember (pe_lookup pe_st V) as l. destruct l; auto. Qed.
```],
  "pe_aexp_correct": linked(15)[```coq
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
```],
  // 불리언 식
  "pe_bexp": linked(16)[```coq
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
```],
  "pe_bexp_correct": linked(17)[```coq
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
```],
  // 루프가 없는 명령의 부분 평가
  "루프가 없는 명령의 부분 평가 1": ```coq
c₁ / st ==> c₁' / st'
```,
  "루프가 없는 명령의 부분 평가 2": ```coq
[] / (X := 3 ; Y := Z × (X + X)) ==> (Y := Z × 6) / [(X,3)]
```,
  "루프가 없는 명령의 부분 평가 3": [
(`st` `=[` `c₁` `]=>` `c₁'` `/` `st'`처럼 쓰면 #xlink(<lf-Imp>)[Imp]에서 쓰는 표기법에 더 가까울 것입니다. 아마 이렇게 바꿔야 할지도 모르겠습니다!)
],
  // 대입
  "pe_remove": linked(18)[```coq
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
```],
  "pe_update_update_remove": linked(19)[```coq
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
```],
  // 조건문
  "조건문 1": ```coq
X := 3;
if Y ≤ 4 then
    Y := 4;
    if X ≤ Y then Y := 999 else skip end
else skip end
```,
  "조건문 2": ```coq
skip;
if Y ≤ 4 then
    skip;
    skip;
    Y := 4
else skip end
```,
  "pe_disagree_at": linked(20)[```coq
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
```],
  "pe_unique": linked(21)[```coq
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
```],
  "pe_removes": linked(22)[```coq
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
```],
  "assign": linked(23)[```coq
Fixpoint assign (pe_st : pe_state) (ids : list string) : com :=
  match ids with
  | [] ⇒ <{ skip }>
  | V::ids ⇒ match pe_lookup pe_st V with
              | Some n ⇒ <{ assign pe_st ids; V := n }>
              | None ⇒ assign pe_st ids
              end
  end.
```],
  "assigned": linked(24)[```coq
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
```],
  // 부분 평가 관계
  "pe_com": linked(25)[```coq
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
```],
  // 예제
  "예제 1": [
아래는 부분 평가기를 사용하는 몇 가지 예입니다. `pe_com` 관계를 자동 부분 평가에 실제로 쓸 수 있게 하려면 Rocq에서 자동화 택틱을 더 정의해야 할 것입니다. 그렇게 하는 것이 어렵지는 않지만 여기서는 필요하지 않습니다.
],
  "pe_example1": linked(26)[```coq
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
```],
  // 부분 평가의 정확성
  "pe_ceval": linked(27)[```coq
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
```],
  "pe_com_correct": linked(28)[```coq
Corollary pe_com_correct:
  ∀ c pe_st pe_st' c', c / pe_st ==> c' / pe_st' →
  ∀ st st'',
  (pe_update st pe_st =[ c ]=> st'') ↔
  (c' / pe_st' / st ==> st'').
Proof. intros c pe_st pe_st' c' H st st''. split.
  - (* -> *) apply pe_com_complete. apply H.
  - (* <- *) apply pe_com_sound. apply H.
Qed.
```],
  // 루프의 부분 평가
  "루프의 부분 평가 1": ```coq
while 1 ≤ X do
    Y := Y × Y;
    X := X - 1
end
```,
  "루프의 부분 평가 2": ```coq
Y := Y × Y;
Y := Y × Y;
Y := Y × Y
```,
  "루프의 부분 평가 3": ```coq
X := 0;
while 1 ≤ Y do
    Y := Y - 1 ;
    X := 1 - X
end
```,
  "루프의 부분 평가 4": ```coq
while 1 ≤ Y do
    Y := Y - 1;
    if 1 ≤ Y then
        Y := Y - 1
    else
        X := 1; EXIT
    end
end;
X := 0
```,
  "루프의 부분 평가 5": linked(29)[```coq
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
```],
  // 예제 (2)
  "step": linked(30)[```coq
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
```],
  // 정확성
  "ceval_count": linked(31)[```coq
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
```],
  // 순서도 프로그램의 부분 평가
  // 기본 블록
  "block": linked(32)[```coq
Inductive block (Label:Type) : Type :=
  | Goto : Label → block Label
  | If : bexp → Label → Label → block Label
  | Assign : string → aexp → block Label → block Label.

Arguments Goto {Label} _.
Arguments If   {Label} _ _ _.
Arguments Assign {Label} _ _ _.
```],
  "parity_label": linked(33)[```coq
Inductive parity_label : Type :=
  | entry : parity_label
  | loop  : parity_label
  | body  : parity_label
  | done  : parity_label.
```],
  "parity_body": linked(34)[```coq
Definition parity_body : block parity_label :=
  Assign Y <{Y - 1}>
   (Assign X <{1 - X}>
     (Goto loop)).
```],
  "keval": linked(35)[```coq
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
```],
  // 순서도 프로그램
  "program": linked(36)[```coq
Definition program (L:Type) : Type := L → option (block L).

Definition parity : program parity_label := fun l ⇒
  match l with
  | entry ⇒ Some (Assign X 0 (Goto loop))
  | loop ⇒ Some (If <{1 ≤ Y}> body done)
  | body ⇒ Some parity_body
  | done ⇒ None (* 정지 *)
  end.
```],
  "peval": linked(37)[```coq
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
```],
  // 기본 블록과 순서도 프로그램의 부분 평가
  "pe_block": linked(38)[```coq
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
```],
)

#pe(..side(ids, parts))

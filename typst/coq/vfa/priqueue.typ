// Priqueue: 우선순위 큐: 이 판의 몫. 본문은 /common/vfa/priqueue.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/vfa/priqueue.typ": priqueue
#show: chapter
#let linked = link-table(read("priqueue.links.tsv"))

#let ids = (
  "Priqueue": <vfa-Priqueue>,
  "모듈 시그니처": <vfa-Priqueue-lab245>,
  "구현": <vfa-Priqueue-lab246>,
  "몇 가지 준비": <vfa-Priqueue-lab247>,
  "프로그램": <vfa-Priqueue-lab249>,
  "우선순위 큐에 대한 술어": <vfa-Priqueue-lab250>,
  "표현 불변식": <vfa-Priqueue-lab251>,
  "추상화 관계에 대한 기본 점검": <vfa-Priqueue-lab252>,
  "큐 연산의 특성": <vfa-Priqueue-lab253>,
)

#let parts = (
  // Priqueue
  "Priqueue 1": [
- `empty:` `priqueue`
- `insert:` `key` `→` `priqueue` `→` `priqueue`
- `delete_max:` `priqueue` `→` `option` `(key` `×` `priqueue)`
],
  "Priqueue 2": [
- `merge:` `priqueue` `→` `priqueue` `→` `priqueue`
],
  "Priqueue 3": [
== 모듈 시그니처 <vfa-Priqueue-lab245>
],
  "Priqueue 4": [
다음은 키가 자연수인 우선순위 큐의 올바른 구현이 갖춰야 할 "시그니처"입니다. 키 타입으로 `nat`을 쓰는 것은 좀 우스운 일인데, 비교 함수 Nat.ltb 가 수의 값에 비례하는 선형 시간이 걸리기 때문입니다! 하지만 비교가 효율적인 키 타입 위에서 이런 종류의 알고리즘을 정의하는 방법은 이미 #link(<vfa-Extract>)[Extract] 장에서 보았으므로, 이번 장(그리고 #link(<vfa-Binom>)[Binom] 장)에서는 비교 한 번에 드는 시간은 그냥 신경 쓰지 않겠습니다.
],
  "priqueue": linked(1)[```coq
From VFA Require Import Perm.

Module Type PRIQUEUE.
  Parameter priqueue: Type.
  Definition key := nat.

  Parameter empty: priqueue.
  Parameter insert: key → priqueue → priqueue.
  Parameter delete_max: priqueue → option (key × priqueue).
  Parameter merge: priqueue → priqueue → priqueue.

  Parameter priq: priqueue → Prop.
  Parameter Abs: priqueue → list key → Prop.
  Axiom can_relate:  ∀ p, priq p → ∃ al, Abs p al.
  Axiom abs_perm: ∀ p al bl, 
   priq p → Abs p al → Abs p bl → Permutation al bl.
  Axiom  empty_priq: priq empty.
  Axiom empty_relate:  Abs empty nil.
  Axiom insert_priq: ∀ k p, priq p → priq (insert k p).
  Axiom insert_relate:
        ∀ p al k, priq p → Abs p al → Abs (insert k p) (k::al).
  Axiom delete_max_None_relate:
        ∀ p, priq p → (Abs p nil ↔ delete_max p = None).
  Axiom delete_max_Some_priq:
      ∀ p q k, priq p → delete_max p = Some(k,q) → priq q.
  Axiom delete_max_Some_relate:
  ∀ (p q: priqueue) k (pl ql: list key), priq p →
   Abs p pl →
   delete_max p = Some (k,q) →
   Abs q ql →
   Permutation pl (k::ql) ∧ Forall (ge k) ql.
  Axiom merge_priq: ∀ p q, priq p → priq q → priq (merge p q).
  Axiom merge_relate:
    ∀ p q pl ql al, 
       priq p → priq q →
       Abs p pl → Abs q ql → Abs (merge p q) al →
       Permutation al (pl++ql).
End PRIQUEUE.
```],
  // 구현
  "구현 1": linked(2)[```coq
Module List_Priqueue <: PRIQUEUE.
```],
  "구현 2": [
이제 우리가 할 일은 저 모든 `Parameters`에 대한 `Definitions`를 제공하고 저 모든 `Axioms`에 대한 `Theorems`를 증명해서, `Module` 안의 값들이 `Module` `Type`의 타입들과 맞아떨어지게 하는 것입니다. 모든 것을 제공하기 전에 `End` `List_Priqueue`를 시도하면 오류가 납니다. 다음 줄의 주석을 풀고 직접 해 보세요!
],
  "구현 3": ```coq
(* End List_Priqueue. *)
```,
  // 몇 가지 준비
  "몇 가지 준비 1": [
Selection.v 에 있는 `select` 함수를 복사하되, 최소 원소 대신 최대 원소를 고르도록 바꾼 것입니다.
],
  "select": linked(3)[```coq
Fixpoint select (i: nat) (l: list nat) : nat × list nat :=
match l with
|  nil ⇒ (i, nil)
|  h::t ⇒ if i >=? h 
               then let (j, l') := select i t in (j, h::l')
               else let (j,l') := select h t in (j, i::l')
end.
```],
  "연습문제 select_perm_and_friends": body => [
==== 연습문제: 별 3개, 표준 (select\_perm\_and\_friends) <vfa-Priqueue-lab248>

#body
],
  "select_perm": linked(4)[```coq
Lemma select_perm: ∀ i l, 
  let (j,r) := select i l in
   Permutation (i::l) (j::r).
Proof. (* Selection.v 에 있는 증명을 복사한 뒤 한 글자만 바꾸세요. *)
intros i l; revert i.
induction l; intros; simpl in ×.
(* 여기를 채우세요 *) Admitted.

Lemma select_biggest_aux:
  ∀ i al j bl,
    Forall (fun x ⇒ j ≥ x) bl →
    select i al = (j,bl) →
    j ≥ i.
Proof. (* Selection.v 에 있는 select_smallest_aux 의 증명을 복사해서 고치세요. *)
(* 여기를 채우세요 *) Admitted.

Theorem select_biggest:
  ∀ i al j bl, select i al = (j,bl) →
     Forall (fun x ⇒ j ≥ x) bl.
Proof. (* Selection.v 에 있는 select_smallest 의 증명을 복사해서 고치세요. *)
intros i al; revert i; induction al; intros; simpl in ×.
(* 여기를 채우세요 *) admit.
bdestruct (i >=? a).
×
destruct (select i al) eqn:?H.
(* 여기를 채우세요 *) Admitted.
☐
```],
  // 프로그램
  "key": linked(5)[```coq
Definition key := nat.

Definition priqueue := list key.

Definition empty : priqueue := nil.
Definition insert  (k: key)(p: priqueue) := k::p.
Definition delete_max (p: priqueue) :=
  match p with
  | i::p' ⇒ Some (select i p')
  | nil ⇒ None
  end.
Definition merge (p q: priqueue) : priqueue := p++q.
```],
  // 우선순위 큐에 대한 술어
  // 표현 불변식
  "priq": linked(6)[```coq
Definition priq (p: priqueue) := True.
```],
  "Abs'": linked(7)[```coq
Inductive Abs':  priqueue → list key → Prop := 
Abs_intro: ∀ p, Abs' p p.

Definition Abs := Abs'.
```],
  // 추상화 관계에 대한 기본 점검
  "can_relate": linked(8)[```coq
Lemma can_relate : ∀ p, priq p → ∃ al, Abs p al.
Proof.
  intros. ∃ p; constructor.
Qed.
```],
  "abs_perm": linked(9)[```coq
Lemma abs_perm: ∀ p al bl, 
   priq p → Abs p al → Abs p bl → Permutation al bl.
Proof.
intros.
inv H₀. inv H₁. apply Permutation_refl.
Qed.
```],
  // 큐 연산의 특성
  "empty_priq": linked(10)[```coq
Lemma empty_priq: priq empty.
Proof. constructor. Qed.

Lemma empty_relate:  Abs empty nil.
Proof. constructor. Qed.

Lemma insert_priq: ∀ k p, priq p → priq (insert k p).
Proof. intros; constructor. Qed.

Lemma insert_relate:
    ∀ p al k, priq p → Abs p al → Abs (insert k p) (k::al).
Proof. intros. unfold insert. inv H₀. constructor. Qed.

Lemma delete_max_Some_priq:
      ∀ p q k, priq p → delete_max p = Some(k,q) → priq q.
Proof. constructor. Qed.
```],
  "연습문제 simple_priq_proofs": body => [
==== 연습문제: 별 2개, 표준 (simple\_priq\_proofs) <vfa-Priqueue-lab254>

#body
],
  "delete_max_None_relate": linked(11)[```coq
Lemma delete_max_None_relate:
  ∀ p, priq p → 
      (Abs p nil ↔ delete_max p = None).
Proof.
(* 여기를 채우세요 *) Admitted.

Lemma delete_max_Some_relate:
  ∀ (p q: priqueue) k (pl ql: list key), priq p →
   Abs p pl →
   delete_max p = Some (k,q) →
   Abs q ql →
   Permutation pl (k::ql) ∧ Forall (ge k) ql.
Proof.
(* 여기를 채우세요 *) Admitted.

Lemma merge_priq:
  ∀ p q, priq p → priq q → priq (merge p q).
Proof. intros. constructor. Qed.

Lemma merge_relate:
    ∀ p q pl ql al, 
       priq p → priq q →
       Abs p pl → Abs q ql → Abs (merge p q) al →
       Permutation al (pl++ql).
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```],
  "큐 연산의 특성 1": linked(12)[```coq
End List_Priqueue.

(* 2026-08-24 09:43 *)
```],
)

#priqueue(..side(ids, parts))

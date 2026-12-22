import VersoManual
import SFVerso
import VFA.Priqueue.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Priqueue: 우선순위 큐" =>
%%%
tag := "Priqueue"
file := "Priqueue"
number := false
%%%

_우선순위 큐_는 다음 연산들을 갖춘 추상 데이터 타입입니다.

* `empty:` `priqueue`

* `insert:` `key` `→` `priqueue` `→` `priqueue`

* `delete_max:` `priqueue` `→` `option` `(key` `×` `priqueue)`

핵심은 우선순위가 가장 높은 원소를 찾을(그리고 제거할) 수 있다는 것입니다. 우선순위 큐는 다음과 같은 곳에 쓰입니다.

* 이산 사건 시뮬레이션: 우선순위가 가장 높은 사건은 예정 시각이 가장 이른 사건입니다. 사건 하나를 시뮬레이션하면 앞으로 일어날 새로운 사건들이 예정됩니다.

* 정렬: _힙 정렬_은 모든 원소를 우선순위 큐에 넣은 다음, 하나씩 꺼냅니다.

* 계산 기하학: _볼록 껍질_ 같은 알고리즘은 우선순위 큐를 사용합니다.

* 그래프 알고리즘: 최단 경로를 찾는 Dijkstra 알고리즘은 우선순위 큐를 사용합니다.

우리는 연산이 하나 더 있는 _병합 가능한_ 우선순위 큐를 살펴볼 것입니다.

* `merge:` `priqueue` `→` `priqueue` `→` `priqueue`

우선순위 큐의 고전적인 자료 구조는 "힙"입니다. 힙은 균형 잡힌 이진 트리로, 어느 노드의 키든 그 아래 노드들의 모든 키보다 _큽니다_. 힙에서 `empty`는 상수 시간이고, `insert`와 `delete_max`는 logN 시간입니다. 하지만 `merge`는 NlogN 시간이 걸리는데, 한 큐에서 원소를 모두 꺼내 다른 큐에 삽입해야 하기 때문입니다.

우선순위 큐를 만드는 또 다른 방법은 (레드-블랙 트리 같은) _균형 잡힌 이진 탐색 트리_를 쓰는 것입니다. 이 경우에도 `empty`는 상수 시간, `insert`와 `delete_max`는 logN 시간이고, `merge`는 한 큐에서 원소를 모두 꺼내 다른 큐에 삽입해야 하므로 NlogN 시간이 걸립니다.

_Binom_ 장에서는 `empty`가 상수 시간이고 `insert`, `delete_max`, `merge`가 logN 시간인 알고리즘을 살펴볼 것입니다.

_이번_ 장에서는 정렬되지 않은 리스트를 사용하는 훨씬 단순한(그리고 더 느린) 구현을 살펴봅니다. 이 구현에서는 다음과 같습니다.

* `empty`는 상수 시간이 걸립니다

* `insert`는 상수 시간이 걸립니다

* `delete_max`는 선형 시간이 걸립니다

* `merge`는 선형 시간이 걸립니다

# 모듈 시그니처
%%%
tag := "Priqueue-lab245"
file := "Module-Signature"
number := false
%%%

다음은 키가 자연수인 우선순위 큐의 올바른 구현이 갖춰야 할 "시그니처"입니다. 키 타입으로 `nat`을 쓰는 것은 좀 우스운 일인데, 비교 함수 Nat.ltb 가 수의 값에 비례하는 선형 시간이 걸리기 때문입니다! 하지만 비교가 효율적인 키 타입 위에서 이런 종류의 알고리즘을 정의하는 방법은 이미 {ref "Extract"}[Extract] 장에서 보았으므로, 이번 장(그리고 {ref "Binom"}[Binom] 장)에서는 비교 한 번에 드는 시간은 그냥 신경 쓰지 않겠습니다.

```coq (links := 1)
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
```

이것이 올바른 명세인지 시간을 들여 생각해 보세요! 언제나 그렇듯, 명세가 잘못되어 있다면 "정확성" 증명은 별 쓸모가 없습니다.

# 구현
%%%
tag := "Priqueue-lab246"
file := "Implementation"
number := false
%%%

```coq (links := 2)
Module List_Priqueue <: PRIQUEUE.
```

이제 우리가 할 일은 저 모든 `Parameters`에 대한 `Definitions`를 제공하고 저 모든 `Axioms`에 대한 `Theorems`를 증명해서, `Module` 안의 값들이 `Module` `Type`의 타입들과 맞아떨어지게 하는 것입니다. 모든 것을 제공하기 전에 `End` `List_Priqueue`를 시도하면 오류가 납니다. 다음 줄의 주석을 풀고 직접 해 보세요!

```coq
(* End List_Priqueue. *)
```

## 몇 가지 준비
%%%
tag := "Priqueue-lab247"
number := false
%%%

Selection.v 에 있는 `select` 함수를 복사하되, 최소 원소 대신 최대 원소를 고르도록 바꾼 것입니다.

```coq (links := 3)
Fixpoint select (i: nat) (l: list nat) : nat × list nat :=
match l with
|  nil ⇒ (i, nil)
|  h::t ⇒ if i >=? h 
               then let (j, l') := select i t in (j, h::l')
               else let (j,l') := select h t in (j, i::l')
end.
```

### 연습문제: 별 3개, 표준 (select\_perm\_and\_friends)
%%%
tag := "Priqueue-lab248"
number := false
%%%

```coq (links := 4)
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
```

## 프로그램
%%%
tag := "Priqueue-lab249"
number := false
%%%

```coq (links := 5)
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
```

# 우선순위 큐에 대한 술어
%%%
tag := "Priqueue-lab250"
file := "Predicates-on-Priority-Queues"
number := false
%%%

## 표현 불변식
%%%
tag := "Priqueue-lab251"
number := false
%%%

우선순위 큐를 정렬되지 않은 리스트로 구현한 이 구현에서 표현 불변식은 자명합니다.

```coq (links := 6)
Definition priq (p: priqueue) := True.
```

추상화 관계도 자명합니다.

```coq (links := 7)
Inductive Abs':  priqueue → list key → Prop := 
Abs_intro: ∀ p, Abs' p p.

Definition Abs := Abs'.
```

## 추상화 관계에 대한 기본 점검
%%%
tag := "Priqueue-lab252"
number := false
%%%

```coq (links := 8)
Lemma can_relate : ∀ p, priq p → ∃ al, Abs p al.
Proof.
  intros. ∃ p; constructor.
Qed.
```

`Abs` 관계가 "우선순위 큐 `p`가 원소 `al`을 담고 있다"고 말할 때, 원소들을 어떤 순서로 보고해도 상관없습니다. 심지어 `p`를 서로 다른 두 리스트 `al`, `bl`과 관계 지을 수도 있는데, 한쪽이 다른 쪽의 순열이기만 하면 됩니다.

```coq (links := 9)
Lemma abs_perm: ∀ p al bl, 
   priq p → Abs p al → Abs p bl → Permutation al bl.
Proof.
intros.
inv H₀. inv H₁. apply Permutation_refl.
Qed.
```

## 큐 연산의 특성
%%%
tag := "Priqueue-lab253"
number := false
%%%

```coq (links := 10)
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
```

### 연습문제: 별 2개, 표준 (simple\_priq\_proofs)
%%%
tag := "Priqueue-lab254"
number := false
%%%

```coq (links := 11)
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
```

```coq (links := 12)
End List_Priqueue.

(* 2026-08-24 09:43 *)
```

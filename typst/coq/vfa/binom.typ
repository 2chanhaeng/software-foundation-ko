// Binom: 이항 큐: 이 판의 몫. 본문은 /common/vfa/binom.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/vfa/binom.typ": binom
#show: chapter
#let linked = link-table(read("binom.links.tsv"))

#let ids = (
  "Binom": <vfa-Binom>,
  "필수 읽을거리": <vfa-Binom-lab255>,
  "프로그램": <vfa-Binom-lab256>,
  "특성 술어": <vfa-Binom-lab257>,
  "알고리즘의 정확성 증명": <vfa-Binom-lab258>,
  "여러 함수가 표현 불변식을 보존함": <vfa-Binom-lab259>,
  "추상화 관계": <vfa-Binom-lab266>,
  "추상화 관계에 대한 온전성 검사": <vfa-Binom-lab268>,
  "여러 함수가 추상화 관계를 보존함": <vfa-Binom-lab274>,
  "선택 연습문제": <vfa-Binom-lab277>,
  "측정": <vfa-Binom-lab284>,
)

#let parts = (
  // Binom
  "Binom 1": [
연산 `empty`는 상수 시간이고, `insert`, `delete_max`, `merge`는 logN 시간입니다. (음, `nat`에 대한 비교가 선형 시간이 걸린다는 점만 빼면 말이지요. 이 문제를 어떻게 해결할 수 있는지는 #link(<vfa-Extract>)[Extract] 장을 읽어 보세요.)
],
  // 필수 읽을거리
  // 프로그램
  "key": linked(1)[```coq
From Stdlib Require Import Strings.String. (* 수동 채점용 *)
From VFA Require Import Perm.
From VFA Require Import Priqueue.

Module BinomQueue <: PRIQUEUE.

Definition key := nat.

Inductive tree : Type :=
|  Node: key → tree → tree → tree
|  Leaf : tree.
```],
  "priqueue": linked(2)[```coq
Definition priqueue := list tree.

Definition empty : priqueue := nil.

Definition smash (t u:  tree) : tree :=
  match t , u with
  |  Node x t₁ Leaf, Node y u₁ Leaf ⇒
                   if  x >? y then Node x (Node y u₁ t₁) Leaf
                                else Node y (Node x t₁ u₁) Leaf
  | _ , _ ⇒ Leaf  (* 임의의 가짜 트리 *)
  end.

Fixpoint carry (q: list tree) (t: tree) : list tree :=
  match q, t with
  | nil, Leaf        ⇒ nil
  | nil, _            ⇒ t :: nil
  | Leaf :: q', _  ⇒ t :: q'
  | u :: q', Leaf  ⇒ u :: q'
  | u :: q', _       ⇒ Leaf :: carry q' (smash t u)
 end.

Definition insert (x: key) (q: priqueue) : priqueue :=
     carry q (Node x Leaf Leaf).

Eval compute in fold_left (fun x q ⇒insert q x) [3;1;4;1;5;9;2;3;5] empty.
```],
  "프로그램 1": ```
    = [Node 5 Leaf Leaf;
       Leaf;
       Leaf;
       Node 9
          (Node 4 (Node 3 (Node 1 Leaf Leaf) (Node 1 Leaf Leaf))
             (Node 3 (Node 2 Leaf Leaf) (Node 5 Leaf Leaf)))
          Leaf]
     : priqueue
```,
  "join": linked(3)[```coq
Fixpoint join (p q: priqueue) (c: tree) : priqueue :=
  match p, q, c with
    [], _ , _            ⇒ carry q c
  | _, [], _             ⇒ carry p c
  | Leaf::p', Leaf::q', _              ⇒ c :: join p' q' Leaf
  | Leaf::p', q₁::q', Leaf            ⇒ q₁ :: join p' q' Leaf
  | Leaf::p', q₁::q', Node _ _ _  ⇒ Leaf :: join p' q' (smash c q₁)
  | p₁::p', Leaf::q', Leaf            ⇒ p₁ :: join p' q' Leaf
  | p₁::p', Leaf::q',Node _ _ _   ⇒ Leaf :: join p' q' (smash c p₁)
  | p₁::p', q₁::q', _                   ⇒ c :: join p' q' (smash p₁ q₁)
 end.

Fixpoint unzip (t: tree) (cont: priqueue → priqueue) : priqueue :=
  match t with
  |  Node x t₁ t₂   ⇒ unzip t₂ (fun q ⇒ Node x t₁ Leaf  :: cont q)
  | Leaf ⇒ cont nil
  end.

Definition heap_delete_max (t: tree) : priqueue :=
  match t with
    Node x t₁ Leaf  ⇒ unzip t₁ (fun u ⇒ u)
  | _ ⇒ nil   (* 형태가 잘못되었거나 비어 있는 트리에 대한 가짜 값 *)
  end.

Fixpoint find_max' (current: key) (q: priqueue) : key :=
  match q with
  |  []         ⇒ current
  | Leaf::q' ⇒ find_max' current q'
  | Node x _ _ :: q' ⇒ find_max' (if x >? current then x else current) q'
  end.

Fixpoint find_max (q: priqueue) : option key :=
  match q with
  | [] ⇒ None
  | Leaf::q' ⇒ find_max q'
  | Node x _ _ :: q' ⇒ Some (find_max' x q')
 end.

Fixpoint delete_max_aux (m: key) (p: priqueue) : priqueue × priqueue :=
  match p with
  | Leaf :: p'   ⇒ let (j,k) := delete_max_aux m p'  in (Leaf::j, k)
  | Node x t₁ Leaf :: p' ⇒
       if m >? x
       then (let (j,k) := delete_max_aux m p'
             in (Node x t₁ Leaf::j,k))
       else (Leaf::p', heap_delete_max (Node x t₁ Leaf))
  | _ ⇒ (nil, nil) (* 가짜 값 *)
  end.

Definition delete_max (q: priqueue) : option (key × priqueue) :=
  match find_max q with
  | None ⇒ None
  | Some  m ⇒ let (p',q') := delete_max_aux m q
                            in Some (m, join p' q' Leaf)
  end.

Definition merge (p q: priqueue) := join p q Leaf.
```],
  // 특성 술어
  "pow2heap'": linked(4)[```coq
Fixpoint pow2heap' (n: nat) (m: key) (t: tree) :=
 match n, m, t with
    0, m, Leaf       ⇒ True
  | 0, m, Node _ _ _  ⇒ False
  | S _, m,Leaf    ⇒ False
  | S n', m, Node k l r  ⇒
       m ≥ k ∧ pow2heap' n' k l ∧ pow2heap' n' m r
 end.
```],
  "pow2heap": linked(5)[```coq
Definition pow2heap (n: nat) (t: tree) :=
  match t with
    Node m t₁ Leaf ⇒ pow2heap' n m t₁
  | _ ⇒ False
  end.
```],
  "priq'": linked(6)[```coq
Fixpoint priq'  (i: nat) (l: list tree) : Prop :=
   match l with
  | t :: l' ⇒ (t=Leaf ∨ pow2heap i t) ∧ priq' (S i) l'
  | nil ⇒ True
 end.
```],
  "priq": linked(7)[```coq
Definition priq (q: priqueue) : Prop := priq' 0 q.
```],
  // 알고리즘의 정확성 증명
  // 여러 함수가 표현 불변식을 보존함
  "연습문제 empty_priq": body => [
==== 연습문제: 별 1개, 표준 (empty\_priq) <vfa-Binom-lab260>

#body
],
  "empty_priq": linked(8)[```coq
Theorem empty_priq: priq empty.
(* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 smash_valid": body => [
==== 연습문제: 별 2개, 표준 (smash\_valid) <vfa-Binom-lab261>

#body
],
  "smash_valid": linked(9)[```coq
Theorem smash_valid:
       ∀ n t u, pow2heap n t → pow2heap n u → pow2heap (S n) (smash t u).
(* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 carry_valid": body => [
==== 연습문제: 별 3개, 표준 (carry\_valid) <vfa-Binom-lab262>

#body
],
  "carry_valid": linked(10)[```coq
Theorem carry_valid:
           ∀ n q,  priq' n q →
           ∀ t, (t=Leaf ∨ pow2heap n t) → priq' n (carry q t).
(* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 insert_valid": body => [
==== 연습문제: 별 2개, 표준, 선택 (insert\_valid) <vfa-Binom-lab263>

#body
],
  "insert_priq": linked(11)[```coq
Theorem insert_priq: ∀ x q, priq q → priq (insert x q).
(* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 join_valid": body => [
==== 연습문제: 별 3개, 표준, 선택 (join\_valid) <vfa-Binom-lab264>

#body
],
  "join_valid": linked(12)[```coq
(* 이 증명은 꽤 길지만, 각 단계는 비교적 간단합니다.
    귀납법은 맨 처음에 딱 한 번만 하면 됩니다. *)
Theorem join_valid: ∀ p q c n, priq' n p → priq' n q → (c=Leaf ∨ pow2heap n c) → priq' n (join p q c).
(* 여기를 채우세요 *) Admitted.
☐
```],
  "merge_priq": linked(13)[```coq
Theorem merge_priq:  ∀ p q, priq p → priq q → priq (merge p q).
Proof.
 intros. unfold merge. apply join_valid; auto.
Qed.
```],
  "연습문제 delete_max_Some_priq": body => [
==== 연습문제: 별 5개, 표준, 선택 (delete\_max\_Some\_priq) <vfa-Binom-lab265>

#body
],
  "delete_max_Some_priq": linked(14)[```coq
Theorem delete_max_Some_priq:
      ∀ p q k, priq p → delete_max p = Some(k,q) → priq q.
(* 여기를 채우세요 *) Admitted.
☐
```],
  // 추상화 관계
  "tree_elems": linked(15)[```coq
Inductive tree_elems: tree → list key → Prop :=
| tree_elems_leaf: tree_elems Leaf nil
| tree_elems_node:  ∀ bl br v tl tr b,
           tree_elems tl bl →
           tree_elems tr br →
           Permutation b (v::bl++br) →
           tree_elems (Node v tl tr) b.
```],
  "연습문제 priqueue_elems": body => [
==== 연습문제: 별 3개, 표준 (priqueue\_elems) <vfa-Binom-lab267>

#body
],
  "priqueue_elems": linked(16)[```coq
Inductive priqueue_elems: list tree → list key → Prop :=
             (* 여기를 채우세요 *)
.
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_priqueue_elems : option (nat×string) := None.
☐
```],
  "Abs": linked(17)[```coq
Definition Abs (p: priqueue) (al: list key) := priqueue_elems p al.
```],
  // 추상화 관계에 대한 온전성 검사
  "연습문제 tree_elems_ext": body => [
==== 연습문제: 별 2개, 표준 (tree\_elems\_ext) <vfa-Binom-lab269>

#body
],
  "추상화 관계에 대한 온전성 검사 1": [
tree\_elems 관계의 외연성 정리
],
  "tree_elems_ext": linked(18)[```coq
Theorem tree_elems_ext: ∀ t e₁ e₂,
  Permutation e₁ e₂ → tree_elems t e₁ → tree_elems t e₂.
(* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 tree_perm": body => [
==== 연습문제: 별 2개, 표준 (tree\_perm) <vfa-Binom-lab270>

#body
],
  "tree_perm": linked(19)[```coq
Theorem tree_perm: ∀ t e₁ e₂,
  tree_elems t e₁ → tree_elems t e₂ → Permutation e₁ e₂.
(* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 priqueue_elems_ext": body => [
==== 연습문제: 별 2개, 표준 (priqueue\_elems\_ext) <vfa-Binom-lab271>

#body
],
  "priqueue_elems_ext": linked(20)[```coq
Theorem priqueue_elems_ext: ∀ q e₁ e₂,
  Permutation e₁ e₂ → priqueue_elems q e₁ → priqueue_elems q e₂.
(* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 abs_perm": body => [
==== 연습문제: 별 2개, 표준 (abs\_perm) <vfa-Binom-lab272>

#body
],
  "abs_perm": linked(21)[```coq
Theorem abs_perm: ∀ p al bl,
   priq p → Abs p al → Abs p bl → Permutation al bl.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 can_relate": body => [
==== 연습문제: 별 2개, 표준 (can\_relate) <vfa-Binom-lab273>

#body
],
  "tree_can_relate": linked(22)[```coq
Lemma tree_can_relate: ∀ t, ∃ al, tree_elems t al.
Proof.
(* 여기를 채우세요 *) Admitted.

Theorem can_relate:  ∀ p, priq p → ∃ al, Abs p al.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```],
  // 여러 함수가 추상화 관계를 보존함
  "연습문제 empty_relate": body => [
==== 연습문제: 별 1개, 표준 (empty\_relate) <vfa-Binom-lab275>

#body
],
  "empty_relate": linked(23)[```coq
Theorem empty_relate:  Abs empty nil.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 smash_elems": body => [
==== 연습문제: 별 3개, 표준 (smash\_elems) <vfa-Binom-lab276>

#body
],
  "smash_elems": linked(24)[```coq
Theorem smash_elems: ∀ n t u bt bu,
                     pow2heap n t → pow2heap n u →
                     tree_elems t bt → tree_elems u bu →
                     tree_elems (smash t u) (bt ++ bu).
(* 여기를 채우세요 *) Admitted.
☐
```],
  // 선택 연습문제
  "연습문제 carry_elems": body => [
==== 연습문제: 별 4개, 표준, 선택 (carry\_elems) <vfa-Binom-lab278>

#body
],
  "carry_elems": linked(25)[```coq
Theorem carry_elems:
      ∀ n q,  priq' n q →
      ∀ t, (t=Leaf ∨ pow2heap n t) →
      ∀ eq et, priqueue_elems q eq →
                          tree_elems t et →
                          priqueue_elems (carry q t) (eq++et).
(* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 insert_elems": body => [
==== 연습문제: 별 2개, 표준, 선택 (insert\_elems) <vfa-Binom-lab279>

#body
],
  "insert_relate": linked(26)[```coq
Theorem insert_relate:
        ∀ p al k, priq p → Abs p al → Abs (insert k p) (k::al).
(* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 join_elems": body => [
==== 연습문제: 별 4개, 표준, 선택 (join\_elems) <vfa-Binom-lab280>

#body
],
  "join_elems": linked(27)[```coq
Theorem join_elems:
                ∀ p q c n,
                      priq' n p →
                      priq' n q →
                      (c=Leaf ∨ pow2heap n c) →
                  ∀ pe qe ce,
                             priqueue_elems p pe →
                             priqueue_elems q qe →
                             tree_elems c ce →
                              priqueue_elems (join p q c) (ce++pe++qe).
(* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 merge_relate": body => [
==== 연습문제: 별 2개, 표준, 선택 (merge\_relate) <vfa-Binom-lab281>

#body
],
  "merge_relate": linked(28)[```coq
Theorem merge_relate:
    ∀ p q pl ql al,
       priq p → priq q →
       Abs p pl → Abs q ql → Abs (merge p q) al →
       Permutation al (pl++ql).
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 delete_max_None_relate": body => [
==== 연습문제: 별 5개, 표준, 선택 (delete\_max\_None\_relate) <vfa-Binom-lab282>

#body
],
  "delete_max_None_relate": linked(29)[```coq
Theorem delete_max_None_relate:
        ∀ p, priq p → (Abs p nil ↔ delete_max p = None).
(* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 delete_max_Some_relate": body => [
==== 연습문제: 별 5개, 표준, 선택 (delete\_max\_Some\_relate) <vfa-Binom-lab283>

#body
],
  "delete_max_Some_relate": linked(30)[```coq
Theorem delete_max_Some_relate:
  ∀ (p q: priqueue) k (pl ql: list key), priq p →
   Abs p pl →
   delete_max p = Some (k,q) →
   Abs q ql →
   Permutation pl (k::ql) ∧ Forall (ge k) ql.
(* 여기를 채우세요 *) Admitted.
☐
```],
  "선택 연습문제 1": [
다음 줄로 끝입니다! 우리는 이항 큐가 병합 가능한 우선순위 큐의 올바른 구현임을 보였습니다. 즉, `Module` `Type` `PRIQUEUE`를 만족하는 `Module` `BinomQueue`를 제시했습니다.
],
  "선택 연습문제 2": linked(31)[```coq
End BinomQueue.
```],
  // 측정
  "연습문제 binom_measurement": body => [
=== 연습문제: 별 5개, 표준, 선택 (binom\_measurement) <vfa-Binom-lab285>

#body
],
  "측정 1": [
#link(<vfa-Extract>)[Extract]에서 보인 방식으로, 프로그램을 (증명까지 그럴 필요는 없지만) OCaml 정수를 키로 쓰도록 고치세요. 무작위 입력으로 이를 실행해 보는 ML 프로그램을 작성하세요. 그 실행 시간을, 마찬가지로 OCaml 정수를 쓰도록 고친 #link(<vfa-Priqueue>)[Priqueue]의 구현과 비교해 보세요. ☐
],
  "측정 2": ```coq
(* 2026-08-24 09:43 *)
```,
)

#binom(..side(ids, parts))

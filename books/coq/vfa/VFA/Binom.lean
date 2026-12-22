import VersoManual
import SFVerso
import VFA.Binom.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Binom: 이항 큐" =>
%%%
tag := "Binom"
file := "Binom"
number := false
%%%

이항 큐를 이용한, 빠르고 병합 가능한 우선순위 큐의 구현과 정확성 증명.

연산 `empty`는 상수 시간이고, `insert`, `delete_max`, `merge`는 logN 시간입니다. (음, `nat`에 대한 비교가 선형 시간이 걸린다는 점만 빼면 말이지요. 이 문제를 어떻게 해결할 수 있는지는 {ref "Extract"}[Extract] 장을 읽어 보세요.)

# 필수 읽을거리
%%%
tag := "Binom-lab255"
file := "Required-Reading"
number := false
%%%

Binomial Queues [https://www.cs.princeton.edu/~appel/Binom.pdf](https://www.cs.princeton.edu/~appel/Binom.pdf), Andrew W. Appel 지음, 2016.

Binomial Queues [https://www.cs.princeton.edu/~appel/BQ.pdf](https://www.cs.princeton.edu/~appel/BQ.pdf), Robert Sedgewick 지음, _Algorithms 3rd Edition in Java, Parts 1-4: Fundamentals, Data Structures, Sorting, and Searching_의 9.7절. Addison-Wesley, 2002.

# 프로그램
%%%
tag := "Binom-lab256"
file := "The-Program"
number := false
%%%

```coq (links := 1)
From Stdlib Require Import Strings.String. (* 수동 채점용 *)
From VFA Require Import Perm.
From VFA Require Import Priqueue.

Module BinomQueue <: PRIQUEUE.

Definition key := nat.

Inductive tree : Type :=
|  Node: key → tree → tree → tree
|  Leaf : tree.
```

(이항 큐 자료 구조를 사용하는) 우선순위 큐는 트리의 리스트입니다. 이 리스트의 `i`번째 원소는 `Leaf`이거나, 노드가 정확히 `2^i`개인 2의 거듭제곱 힙(power-of-2 heap)입니다.

Sedgewick의 읽을거리를 읽었다면 이 프로그램이 이해될 것입니다. 그렇지 않다면 꽤 수수께끼처럼 보일 겁니다.

```coq (links := 2)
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
```

```
    = [Node 5 Leaf Leaf;
       Leaf;
       Leaf;
       Node 9
          (Node 4 (Node 3 (Node 1 Leaf Leaf) (Node 1 Leaf Leaf))
             (Node 3 (Node 2 Leaf Leaf) (Node 5 Leaf Leaf)))
          Leaf]
     : priqueue
```

```coq (links := 3)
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
```

# 특성 술어
%%%
tag := "Binom-lab257"
file := "Characterization-Predicates"
number := false
%%%

`t`는 깊이가 `n`인 완전 이진 트리이고, 모든 키가 `m` 이하(<=)입니다

```coq (links := 4)
Fixpoint pow2heap' (n: nat) (m: key) (t: tree) :=
 match n, m, t with
    0, m, Leaf       ⇒ True
  | 0, m, Node _ _ _  ⇒ False
  | S _, m,Leaf    ⇒ False
  | S n', m, Node k l r  ⇒
       m ≥ k ∧ pow2heap' n' k l ∧ pow2heap' n' m r
 end.
```

`t`는 깊이가 `n`인 2의 거듭제곱 힙입니다

```coq (links := 5)
Definition pow2heap (n: nat) (t: tree) :=
  match t with
    Node m t₁ Leaf ⇒ pow2heap' n m t₁
  | _ ⇒ False
  end.
```

`l`은 이항 힙의 `i`번째 꼬리입니다

```coq (links := 6)
Fixpoint priq'  (i: nat) (l: list tree) : Prop :=
   match l with
  | t :: l' ⇒ (t=Leaf ∨ pow2heap i t) ∧ priq' (S i) l'
  | nil ⇒ True
 end.
```

`q`는 이항 힙입니다

```coq (links := 7)
Definition priq (q: priqueue) : Prop := priq' 0 q.
```

# 알고리즘의 정확성 증명
%%%
tag := "Binom-lab258"
file := "Proof-of-Algorithm-Correctness"
number := false
%%%

## 여러 함수가 표현 불변식을 보존함
%%%
tag := "Binom-lab259"
number := false
%%%

...즉 `priq` 성질, 또는 그와 밀접하게 관련된 성질인 `pow2heap`을 말합니다.

### 연습문제: 별 1개, 표준 (empty\_priq)
%%%
tag := "Binom-lab260"
number := false
%%%

```coq (links := 8)
Theorem empty_priq: priq empty.
(* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준 (smash\_valid)
%%%
tag := "Binom-lab261"
number := false
%%%

```coq (links := 9)
Theorem smash_valid:
       ∀ n t u, pow2heap n t → pow2heap n u → pow2heap (S n) (smash t u).
(* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 3개, 표준 (carry\_valid)
%%%
tag := "Binom-lab262"
number := false
%%%

```coq (links := 10)
Theorem carry_valid:
           ∀ n q,  priq' n q →
           ∀ t, (t=Leaf ∨ pow2heap n t) → priq' n (carry q t).
(* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준, 선택 (insert\_valid)
%%%
tag := "Binom-lab263"
number := false
%%%

```coq (links := 11)
Theorem insert_priq: ∀ x q, priq q → priq (insert x q).
(* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 3개, 표준, 선택 (join\_valid)
%%%
tag := "Binom-lab264"
number := false
%%%

```coq (links := 12)
(* 이 증명은 꽤 길지만, 각 단계는 비교적 간단합니다.
    귀납법은 맨 처음에 딱 한 번만 하면 됩니다. *)
Theorem join_valid: ∀ p q c n, priq' n p → priq' n q → (c=Leaf ∨ pow2heap n c) → priq' n (join p q c).
(* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 13)
Theorem merge_priq:  ∀ p q, priq p → priq q → priq (merge p q).
Proof.
 intros. unfold merge. apply join_valid; auto.
Qed.
```

### 연습문제: 별 5개, 표준, 선택 (delete\_max\_Some\_priq)
%%%
tag := "Binom-lab265"
number := false
%%%

```coq (links := 14)
Theorem delete_max_Some_priq:
      ∀ p q k, priq p → delete_max p = Some(k,q) → priq q.
(* 여기를 채우세요 *) Admitted.
☐
```

## 추상화 관계
%%%
tag := "Binom-lab266"
number := false
%%%

`tree_elems` `t` `l`은 t에 있는 키들이 l의 원소들과 (중복까지 포함해) 같다는 뜻입니다

```coq (links := 15)
Inductive tree_elems: tree → list key → Prop :=
| tree_elems_leaf: tree_elems Leaf nil
| tree_elems_node:  ∀ bl br v tl tr b,
           tree_elems tl bl →
           tree_elems tr br →
           Permutation b (v::bl++br) →
           tree_elems (Node v tl tr) b.
```

### 연습문제: 별 3개, 표준 (priqueue\_elems)
%%%
tag := "Binom-lab267"
number := false
%%%

`tree_elems`와 비슷하게, 우선순위 큐 "l"을 그 모든 원소의 리스트와 관계 짓는 귀납적 정의를 만드세요.

`tree_elems`의 정의에서 볼 수 있듯이, `tree`는 자기 키들의 순열 하나만이 아니라 그 _어떤_ 순열과도 관계를 맺습니다. 여러분의 `priqueue_elems` 관계도 (기본적으로) `tree_elems`에서와 같은 기법을 써서 비슷하게 동작하도록 만들어야 합니다.

```coq (links := 16)
Inductive priqueue_elems: list tree → list key → Prop :=
             (* 여기를 채우세요 *)
.
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_priqueue_elems : option (nat×string) := None.
☐
```

```coq (links := 17)
Definition Abs (p: priqueue) (al: list key) := priqueue_elems p al.
```

## 추상화 관계에 대한 온전성 검사
%%%
tag := "Binom-lab268"
number := false
%%%

### 연습문제: 별 2개, 표준 (tree\_elems\_ext)
%%%
tag := "Binom-lab269"
number := false
%%%

tree\_elems 관계의 외연성 정리

```coq (links := 18)
Theorem tree_elems_ext: ∀ t e₁ e₂,
  Permutation e₁ e₂ → tree_elems t e₁ → tree_elems t e₂.
(* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준 (tree\_perm)
%%%
tag := "Binom-lab270"
number := false
%%%

```coq (links := 19)
Theorem tree_perm: ∀ t e₁ e₂,
  tree_elems t e₁ → tree_elems t e₂ → Permutation e₁ e₂.
(* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준 (priqueue\_elems\_ext)
%%%
tag := "Binom-lab271"
number := false
%%%

`priqueue_elems_ext`를 증명할 때는 `tree_elems_ext`의 증명을 거의 그대로 복사해 붙여 넣고 몇 군데만 고치면 될 것입니다.

```coq (links := 20)
Theorem priqueue_elems_ext: ∀ q e₁ e₂,
  Permutation e₁ e₂ → priqueue_elems q e₁ → priqueue_elems q e₂.
(* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준 (abs\_perm)
%%%
tag := "Binom-lab272"
number := false
%%%

```coq (links := 21)
Theorem abs_perm: ∀ p al bl,
   priq p → Abs p al → Abs p bl → Permutation al bl.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준 (can\_relate)
%%%
tag := "Binom-lab273"
number := false
%%%

```coq (links := 22)
Lemma tree_can_relate: ∀ t, ∃ al, tree_elems t al.
Proof.
(* 여기를 채우세요 *) Admitted.

Theorem can_relate:  ∀ p, priq p → ∃ al, Abs p al.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```

## 여러 함수가 추상화 관계를 보존함
%%%
tag := "Binom-lab274"
number := false
%%%

### 연습문제: 별 1개, 표준 (empty\_relate)
%%%
tag := "Binom-lab275"
number := false
%%%

```coq (links := 23)
Theorem empty_relate:  Abs empty nil.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 3개, 표준 (smash\_elems)
%%%
tag := "Binom-lab276"
number := false
%%%

주의: 이 증명은 꽤 깁니다.

```coq (links := 24)
Theorem smash_elems: ∀ n t u bt bu,
                     pow2heap n t → pow2heap n u →
                     tree_elems t bt → tree_elems u bu →
                     tree_elems (smash t u) (bt ++ bu).
(* 여기를 채우세요 *) Admitted.
☐
```

## 선택 연습문제
%%%
tag := "Binom-lab277"
number := false
%%%

이 중 몇몇 증명은 꽤 길지만, 특별히 까다롭지는 않습니다.

### 연습문제: 별 4개, 표준, 선택 (carry\_elems)
%%%
tag := "Binom-lab278"
number := false
%%%

```coq (links := 25)
Theorem carry_elems:
      ∀ n q,  priq' n q →
      ∀ t, (t=Leaf ∨ pow2heap n t) →
      ∀ eq et, priqueue_elems q eq →
                          tree_elems t et →
                          priqueue_elems (carry q t) (eq++et).
(* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준, 선택 (insert\_elems)
%%%
tag := "Binom-lab279"
number := false
%%%

```coq (links := 26)
Theorem insert_relate:
        ∀ p al k, priq p → Abs p al → Abs (insert k p) (k::al).
(* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 4개, 표준, 선택 (join\_elems)
%%%
tag := "Binom-lab280"
number := false
%%%

```coq (links := 27)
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
```

### 연습문제: 별 2개, 표준, 선택 (merge\_relate)
%%%
tag := "Binom-lab281"
number := false
%%%

```coq (links := 28)
Theorem merge_relate:
    ∀ p q pl ql al,
       priq p → priq q →
       Abs p pl → Abs q ql → Abs (merge p q) al →
       Permutation al (pl++ql).
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 5개, 표준, 선택 (delete\_max\_None\_relate)
%%%
tag := "Binom-lab282"
number := false
%%%

```coq (links := 29)
Theorem delete_max_None_relate:
        ∀ p, priq p → (Abs p nil ↔ delete_max p = None).
(* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 5개, 표준, 선택 (delete\_max\_Some\_relate)
%%%
tag := "Binom-lab283"
number := false
%%%

```coq (links := 30)
Theorem delete_max_Some_relate:
  ∀ (p q: priqueue) k (pl ql: list key), priq p →
   Abs p pl →
   delete_max p = Some (k,q) →
   Abs q ql →
   Permutation pl (k::ql) ∧ Forall (ge k) ql.
(* 여기를 채우세요 *) Admitted.
☐
```

다음 줄로 끝입니다! 우리는 이항 큐가 병합 가능한 우선순위 큐의 올바른 구현임을 보였습니다. 즉, `Module` `Type` `PRIQUEUE`를 만족하는 `Module` `BinomQueue`를 제시했습니다.

```coq (links := 31)
End BinomQueue.
```

# 측정
%%%
tag := "Binom-lab284"
file := "Measurement"
number := false
%%%

## 연습문제: 별 5개, 표준, 선택 (binom\_measurement)
%%%
tag := "Binom-lab285"
number := false
%%%

{ref "Extract"}[Extract]에서 보인 방식으로, 프로그램을 (증명까지 그럴 필요는 없지만) OCaml 정수를 키로 쓰도록 고치세요. 무작위 입력으로 이를 실행해 보는 ML 프로그램을 작성하세요. 그 실행 시간을, 마찬가지로 OCaml 정수를 쓰도록 고친 {ref "Priqueue"}[Priqueue]의 구현과 비교해 보세요. ☐

```coq
(* 2026-08-24 09:43 *)
```

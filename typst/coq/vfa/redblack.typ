// Redblack: 레드-블랙 트리: 이 판의 몫. 본문은 /common/vfa/redblack.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/vfa/redblack.typ": redblack
#show: chapter
#let linked = link-table(read("redblack.links.tsv"))

#let ids = (
  "Redblack": <vfa-Redblack>,
  "구현": <vfa-Redblack-lab200>,
  "경우 분석 자동화": <vfa-Redblack-lab201>,
  "BST 불변식": <vfa-Redblack-lab202>,
  "검증": <vfa-Redblack-lab207>,
  "효율": <vfa-Redblack-lab212>,
  "추출한 코드의 성능": <vfa-Redblack-lab218>,
  "SearchTree": <vfa-SearchTree>,
  "Extract": <vfa-Extract>,
)

#let parts = (
  // Redblack
  "Redblack 1": [
이 장은 Coq 표준 라이브러리 모듈 `MSetRBT`를 바탕으로 합니다. 이 모듈은 `https://coq.inria.fr/distrib/current/stdlib/Coq.MSets.MSetRBT.html`에서 볼 수 있습니다. 그 모듈의 설계 결정은 다음 논문에 설명되어 있습니다.
],
  // 구현
  "구현 1": [
키 타입으로는 #link(<vfa-Extract>)[Extract]에서 공리화한 `int` 타입을 사용합니다.
],
  "key": linked(1)[```coq
Definition key := int.

Inductive color := Red | Black.

Inductive tree (V : Type) : Type :=
| E : tree V
| T : color → tree V → key → V → tree V → tree V.

Arguments E {V}.
Arguments T {V}.

Definition empty_tree (V : Type) : tree V :=
  E.
```],
  "lookup": linked(2)[```coq
Fixpoint lookup {V : Type} (d : V) (x: key) (t : tree V) : V :=
  match t with
  | E ⇒ d
  | T _ tl k v tr ⇒ if ltb x k then lookup d x tl
                    else if ltb k x then lookup d x tr
                         else v
  end.
```],
  "balance": linked(3)[```coq
Definition balance
           {V : Type} (c : color) (t₁ : tree V) (k : key) (vk : V)
           (t₂ : tree V) : tree V :=
  match c with
  | Red ⇒ T Red t₁ k vk t₂
  | _ ⇒ match t₁ with
        | T Red (T Red a x vx b) y vy c ⇒
            T Red (T Black a x vx b) y vy (T Black c k vk t₂)
        | T Red a x vx (T Red b y vy c) ⇒
            T Red (T Black a x vx b) y vy (T Black c k vk t₂)
        | _ ⇒ match t₂ with
              | T Red (T Red b y vy c) z vz d ⇒
                  T Red (T Black t₁ k vk b) y vy (T Black c z vz d)
              | T Red b y vy (T Red c z vz d)  ⇒
                  T Red (T Black t₁ k vk b) y vy (T Black c z vz d)
              | _ ⇒ T Black t₁ k vk t₂
              end
        end
  end.

Fixpoint ins {V : Type} (x : key) (vx : V) (t : tree V) : tree V :=
  match t with
  | E ⇒ T Red E x vx E
  | T c a y vy b ⇒ if ltb x y then balance c (ins x vx a) y vy b
                   else if ltb y x then balance c a y vy (ins x vx b)
                        else T c a x vx b
  end.

Definition make_black {V : Type} (t : tree V) : tree V :=
  match t with
  | E ⇒ E
  | T _ a x vx b ⇒ T Black a x vx b
  end.

Definition insert {V : Type} (x : key) (vx : V) (t : tree V) :=
  make_black (ins x vx t).
```],
  "elements_aux": linked(4)[```coq
Fixpoint elements_aux {V : Type} (t : tree V) (acc: list (key × V))
  : list (key × V) :=
  match t with
  | E ⇒ acc
  | T _ l k v r ⇒ elements_aux l ((k, v) :: elements_aux r acc)
  end.

Definition elements {V : Type} (t : tree V) : list (key × V) :=
  elements_aux t [].
```],
  // 경우 분석 자동화
  "ins_not_E": linked(5)[```coq
Lemma ins_not_E : ∀ (V : Type) (x : key) (vx : V) (t : tree V),
    ins x vx t ≠ E.
Proof.
  intros. destruct t; simpl.
  discriminate.

  (* 가장 바깥의 경우인 ltb x k에 대해 destruct 해 봅시다.
     x < k인지 x ≥ k인지 알 필요가 없으므로
     bdestruct 대신 destruct를 써도 됩니다. *)

  destruct (ltb x k).
  unfold balance.

  (* 엄청나게 큰 목표입니다! 이 목표의 증명은 색에 대한
     매칭으로 시작합니다. *)

  destruct c.
  discriminate.

  (* 또 매칭입니다. 이번에는 트리에 대한 것입니다. *)

  destruct (ins x vx t₁).

  (* 트리에 대한 매칭이 또 나옵니다. *)

  destruct t₂.
  discriminate.

  (* 또 다른 매칭입니다. 이 패턴은 자동화할 만합니다. 다음
     택틱은 현재 목표가 색이나 트리에 대한 매칭일 때마다
     destruct를 적용합니다. *)


  match goal with
  | ⊢ match ?c with Red ⇒ _ | Black ⇒ _  end ≠ _ ⇒ destruct c
  | ⊢ match ?t with E ⇒ _ | T _ _ _ _ _ ⇒ _ end  ≠ _⇒ destruct t
  end.

  (* 그 택틱을 반복해서 적용해 봅시다. *)

  repeat
    match goal with
    | ⊢ match ?c with Red ⇒ _ | Black ⇒ _  end ≠ _ ⇒ destruct c
    | ⊢ match ?t with E ⇒ _ | T _ _ _ _ _ ⇒ _ end  ≠ _⇒ destruct t
    end.

  (* 이제 기저 경우까지 내려왔습니다. *)

  discriminate.

  (* 그리고 또 하나의 기저 경우입니다. 이것들에 대해서도 매칭할 수 있습니다. *)

  match goal with
  | ⊢ T _ _ _ _ _ ≠ E ⇒ discriminate
  end.

  (* 이 자동화를 반영하도록 증명을 다시 시작해 봅시다. *)

Abort.

Lemma ins_not_E : ∀ (V : Type) (x : key) (vx : V) (t : tree V),
    ins x vx t ≠ E.
Proof.
  intros. destruct t; simpl.
  - discriminate.
  - unfold balance.
    repeat
      match goal with
      | ⊢ (if ?x then _ else _) ≠ _ ⇒ destruct x
      | ⊢ match ?c with Red ⇒ _ | Black ⇒ _  end ≠ _⇒ destruct c
      | ⊢ match ?t with E ⇒ _ | T _ _ _ _ _ ⇒ _ end  ≠ _⇒ destruct t
      | ⊢ T _ _ _ _ _ ≠ E ⇒ discriminate
      end.
Qed.
```],
  // BST 불변식
  "ForallT": linked(6)[```coq
Fixpoint ForallT {V : Type} (P: int → V → Prop) (t : tree V) : Prop :=
  match t with
  | E ⇒ True
  | T c l k v r ⇒ P k v ∧ ForallT P l ∧ ForallT P r
  end.

Inductive BST {V : Type} : tree V → Prop :=
| ST_E : BST E
| ST_T : ∀ (c : color) (l : tree V) (k : key) (v : V) (r : tree V),
    ForallT (fun k' _ ⇒ (Abs k') < (Abs k)) l →
    ForallT (fun k' _ ⇒ (Abs k') > (Abs k)) r →
    BST l →
    BST r →
    BST (T c l k v r).

Lemma empty_tree_BST : ∀ (V : Type), BST (@empty_tree V).
Proof.
  unfold empty_tree. constructor.
Qed.
```],
  "insert_BST": linked(7)[```coq
Theorem insert_BST : ∀ (V : Type) (t : tree V) (v : V) (k : key),
    BST t →
    BST (insert k v t).
Abort.
```],
  "balance_BST": linked(8)[```coq
Lemma balance_BST: ∀ (V : Type) (c : color) (l : tree V) (k : key)
                     (v : V) (r : tree V),
    ForallT (fun k' _ ⇒ (Abs k') < (Abs k)) l →
    ForallT (fun k' _ ⇒ (Abs k') > (Abs k)) r →
    BST l →
    BST r →
    BST (balance c l k v r).
Proof.
  intros V c l k v r PL PR BL BR. unfold balance.

  repeat
    match goal with
    | ⊢ BST (match ?c with Red ⇒ _ | Black ⇒ _ end)  ⇒ destruct c
    | ⊢ BST (match ?t with E ⇒ _ | T _ _ _ _ _ ⇒ _ end)  ⇒ destruct t
    end.

  (* 58개 경우가 남았습니다. *)

  - constructor. assumption. assumption. assumption. assumption.
  - constructor; auto.
  - constructor; auto.
  - (* 이제 트리가 커지고, 증명도 더 복잡해집니다. *)
    constructor; auto.

    + simpl in ×. repeat split.
      (* 인트로 패턴 ?는 이름을 Coq이 고르도록 하라는 뜻입니다. *)
      destruct PR as [? _]. lia.

    + simpl in ×. repeat split.
      × inv BR. simpl in ×. destruct H₅ as [? _]. lia.
      × inv BR. simpl in ×. destruct H₅ as [_ [? _]]. auto.
      × inv BR. simpl in ×. destruct H₅ as [_ [_ ?]]. auto.

    + constructor; auto.

    + inv BR. inv H₇. constructor; auto.

  - constructor; auto.

  - (* 53개 경우가 남았습니다. 이대로라면 한참 걸리겠군요... *)

Abort.
```],
  "BST 불변식 1": ```coq
ForallT _ (T _ _ _ _ _)
```,
  "BST 불변식 2": ```coq
BST (T _ _ _ _ _)
```,
  "BST 불변식 3": ```coq
ForallT _ (T _ _ _ _ _)
```,
  "BST 불변식 4": [
꼴의 가설이 있으면 단순화한 뒤 destruct 할 수 있습니다. 사실 단순화는 선택 사항입니다. 단순화하지 않아도 Coq은 destruct를 해 줍니다. 나머지는 모두 `constructor`, `auto`, `lia`로 끝낼 수 있을 것 같습니다. 이것으로 얼마나 멀리 갈 수 있는지 봅시다\...
],
  "BST 불변식 5": linked(9)[```coq
Lemma balance_BST: ∀ (V : Type) (c : color) (l : tree V) (k : key)
                     (v : V) (r : tree V),
    ForallT (fun k' _ ⇒ (Abs k') < (Abs k)) l →
    ForallT (fun k' _ ⇒ (Abs k') > (Abs k)) r →
    BST l →
    BST r →
    BST (balance c l k v r).
Proof.
  intros. unfold balance.

  repeat
    match goal with
    |  H: ForallT _ (T _ _ _ _ _) ⊢ _ ⇒ destruct H as [? [? ?] ]
    |  H: BST (T _ _ _ _ _) ⊢ _ ⇒ inv H
    |  ⊢ BST (T _ _ _ _ _) ⇒ constructor
    |  ⊢ BST (match ?c with Red ⇒ _ | Black ⇒ _ end)  ⇒ destruct c
    |  ⊢ BST (match ?t with E ⇒ _ | T _ _ _ _ _ ⇒ _ end)  ⇒ destruct t
    |  ⊢ ForallT _ (T _ _ _ _ _) ⇒ repeat split
    end;
    auto; try lia.
```],
  "BST 불변식 6": [
41개 경우가 남았습니다. 더 많이 처리하지 못한 것은 조금 실망스럽습니다. 왜 막혔는지 살펴봅시다.
],
  "BST 불변식 7": ```coq
ForallT (fun (k' : int) (_ : V) ⇒ Abs k' > Abs k₀) r₂
Abs k₁ < Abs k₀
```,
  "BST 불변식 8": ```coq
Abort.
```,
  "ForallT_imp": linked(10)[```coq
Lemma ForallT_imp : ∀ (V : Type) (P Q : int → V → Prop) t,
    ForallT P t →
    (∀ k v, P k v → Q k v) →
    ForallT Q t.
Proof.
  induction t; intros.
  - auto.
  - destruct H as [? [? ?]]. repeat split; auto.
Qed.

Lemma ForallT_greater : ∀ (V : Type) (t : tree V) (k k₀ : key),
    ForallT (fun k' _ ⇒ Abs k' > Abs k) t  →
    Abs k > Abs k₀ →
    ForallT (fun k' _ ⇒ Abs k' > Abs k₀) t.
Proof.
  intros. eapply ForallT_imp; eauto.
  intros. simpl in H₁. lia.
Qed.

Lemma ForallT_less : ∀ (V : Type) (t : tree V) (k k₀ : key),
    ForallT (fun k' _ ⇒ Abs k' < Abs k) t  →
    Abs k < Abs k₀ →
    ForallT (fun k' _ ⇒ Abs k' < Abs k₀) t.
Proof.
  intros; eapply ForallT_imp; eauto.
  intros. simpl in H₁. lia.
Qed.
```],
  "BST 불변식 9": linked(11)[```coq
Lemma balance_BST: ∀ (V : Type) (c : color) (l : tree V) (k : key)
                     (v : V) (r : tree V),
    ForallT (fun k' _ ⇒ (Abs k') < (Abs k)) l →
    ForallT (fun k' _ ⇒ (Abs k') > (Abs k)) r →
    BST l →
    BST r →
    BST (balance c l k v r).
Proof.
  intros. unfold balance.

  repeat
    match goal with
    |  H: ForallT _ (T _ _ _ _ _) ⊢ _ ⇒ destruct H as [? [? ?] ]
    |  H: BST (T _ _ _ _ _) ⊢ _ ⇒ inv H
    |  ⊢ BST (T _ _ _ _ _) ⇒ constructor
    |  ⊢ BST (match ?c with Red ⇒ _ | Black ⇒ _ end)  ⇒ destruct c
    |  ⊢ BST (match ?t with E ⇒ _ | T _ _ _ _ _ ⇒ _ end)  ⇒ destruct t
    |  ⊢ ForallT _ (T _ _ _ _ _) ⇒ repeat split
    end;
    auto; try lia.

  (* all: t는 모든 하위 목표에 t를 적용합니다. *)
  all: try eapply ForallT_greater; try eapply ForallT_less; eauto; try lia.
Qed.
```],
  "연습문제 balanceP": body => [
=== 연습문제: 별 2개, 표준 (balanceP) <vfa-Redblack-lab203>

#body
],
  "BST 불변식 10": [
`balance`가 `ForallT` `P`를 보존함을 증명하세요. `match` `goal`이나 `all:`, 또는 둘 다를 이용한 증명 자동화를 사용하세요.
],
  "balanceP": linked(12)[```coq
Lemma balanceP : ∀ (V : Type) (P : key → V → Prop) (c : color) (l r : tree V)
                   (k : key) (v : V),
    ForallT P l →
    ForallT P r →
    P k v →
    ForallT P (balance c l k v r).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 insP": body => [
=== 연습문제: 별 2개, 표준 (insP) <vfa-Redblack-lab204>

#body
],
  "insP": linked(13)[```coq
Lemma insP : ∀ (V : Type) (P : key → V → Prop) (t : tree V) (k : key) (v : V),
    ForallT P t →
    P k v →
    ForallT P (ins k v t).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 ins_BST": body => [
=== 연습문제: 별 3개, 표준 (ins\_BST) <vfa-Redblack-lab205>

#body
],
  "ins_BST": linked(14)[```coq
Lemma ins_BST : ∀ (V : Type) (t : tree V) (k : key) (v : V),
    BST t →
    BST (ins k v t).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 insert_BST": body => [
=== 연습문제: 별 2개, 표준 (insert\_BST) <vfa-Redblack-lab206>

#body
],
  "BST 불변식 11": linked(15)[```coq
Theorem insert_BST : ∀ (V : Type) (t : tree V) (v : V) (k : key),
    BST t →
    BST (insert k v t).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  // 검증
  "검증 1": ```coq
lookup d k empty_tree = d
lookup d k (insert k v t) = v
lookup d k' (insert k v t) = lookup d k' t       if k ≠ k'
```,
  "lookup_empty": linked(16)[```coq
Lemma lookup_empty : ∀ (V : Type) (d : V) (k : key),
    lookup d k (@empty_tree V) = d.
Proof. auto. Qed.
```],
  "연습문제 balance_lookup": body => [
=== 연습문제: 별 4개, 표준 (balance\_lookup) <vfa-Redblack-lab208>

#body
],
  "balance_lookup": linked(17)[```coq
Lemma balance_lookup: ∀ (V : Type) (d : V) (c : color) (k k' : key) (v : V)
                        (l r : tree V),
    BST l →
    BST r →
    ForallT (fun k' _ ⇒ Abs k' < Abs k) l →
    ForallT (fun k' _ ⇒ Abs k' > Abs k) r →
    lookup d k' (balance c l k v r) =
      if Abs k' <? Abs k
      then lookup d k' l
      else if Abs k' >? Abs k
           then lookup d k' r
           else v.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 lookup_ins_eq": body => [
=== 연습문제: 별 3개, 표준 (lookup\_ins\_eq) <vfa-Redblack-lab209>

#body
],
  "lookup_ins_eq": linked(18)[```coq
Lemma lookup_ins_eq: ∀ (V : Type) (d : V) (t : tree V) (k : key) (v : V),
    BST t →
    lookup d k (ins k v t) = v.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 lookup_ins_neq": body => [
=== 연습문제: 별 3개, 표준 (lookup\_ins\_neq) <vfa-Redblack-lab210>

#body
],
  "lookup_ins_neq": linked(19)[```coq
Theorem lookup_ins_neq: ∀ (V : Type) (d : V) (t : tree V) (k k' : key)
                          (v : V),
    BST t →
    k ≠ k' →
    lookup d k' (ins k v t) = lookup d k' t.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 lookup_insert": body => [
=== 연습문제: 별 2개, 표준 (lookup\_insert) <vfa-Redblack-lab211>

#body
],
  "lookup_insert_eq": linked(20)[```coq
Theorem lookup_insert_eq : ∀ (V : Type) (d : V) (t : tree V) (k : key)
                             (v : V),
    BST t →
    lookup d k (insert k v t) = v.
Proof.
  (* 여기를 채우세요 *) Admitted.

Theorem lookup_insert_neq: ∀ (V : Type) (d : V) (t : tree V) (k k' : key)
                             (v : V),
    BST t →
    k ≠ k' →
    lookup d k' (insert k v t) = lookup d k' t.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "검증 2": linked(21)[```coq
Check empty_tree_BST :
  ∀ (V : Type),
    BST (@empty_tree V).

Check insert_BST :
  ∀ (V : Type) (t : tree V) (v : V) (k : key),
    BST t → BST (insert k v t).

Check lookup_empty :
  ∀ (V : Type) (d : V) (k : key),
    lookup d k (@empty_tree V) = d.

Check lookup_insert_eq :
  ∀ (V : Type) (d : V) (t : tree V) (k : key) (v : V),
    BST t → lookup d k (insert k v t) = v.

Check lookup_insert_neq :
  ∀ (V : Type) (d : V) (t : tree V) (k k' : key) (v : V),
    BST t →
    k ≠ k' →
    lookup d k' (insert k v t) = lookup d k' t.
```],
  // 효율
  "효율 1": [
Coq에는 실행에 대한 형식적인 시간 비용 모델이 없으므로, 그 로그 실행 시간을 Coq에서 검증할 수는 없습니다. 하지만 트리가 대략 균형 잡혀 있음은 증명할 수 있습니다.
],
  "RB": linked(22)[```coq
Inductive RB {V : Type} : tree V → color → nat → Prop :=
| RB_leaf: ∀ (c : color), RB E c 0
| RB_r: ∀ (l r : tree V) (k : key) (v : V) (n : nat),
    RB l Red n →
    RB r Red n →
    RB (T Red l k v r) Black n
| RB_b: ∀ (c : color) (l r : tree V) (k : key) (v : V) (n : nat),
    RB l Black n →
    RB r Black n →
    RB (T Black l k v r) c (S n).
```],
  "연습문제 RB_blacken_parent": body => [
=== 연습문제: 별 1개, 표준 (RB\_blacken\_parent) <vfa-Redblack-lab213>

#body
],
  "RB_blacken_parent": linked(23)[```coq
Lemma RB_blacken_parent : ∀ (V : Type) (t : tree V) (n : nat),
    RB t Red n → RB t Black n.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "NearlyRB": linked(24)[```coq
Inductive NearlyRB {V : Type} : tree V → nat → Prop :=
| NearlyRB_r : ∀ (l r : tree V) (k : key) (v : V) (n : nat),
    RB l Black n →
    RB r Black n →
    NearlyRB (T Red l k v r) n
| NearlyRB_b : ∀ (l r : tree V) (k : key) (v : V) (n : nat),
    RB l Black n →
    RB r Black n →
    NearlyRB (T Black l k v r) (S n).
```],
  "연습문제 ins_RB": body => [
=== 연습문제: 별 4개, 표준 (ins\_RB) <vfa-Redblack-lab214>

#body
],
  "효율 2": [
증명은 `prove_RB` 택틱만 빼고 이미 완성되어 있습니다. 주어진 `admit`을 여러분이 직접 작성한 증명 자동화로 바꾸세요. `ins_not_E`와 `balance_lookup`에서와 비슷한 기법을 사용하세요. 즉, `bdestruct`, `destruct`, `inv`, `constructor` 같은 택틱과 앞에서 증명한 보조정리, 그리고 `auto`를 쓸 기회를 찾아내는 `repeat` `match` `goal`을 작성하세요.
],
  "prove_RB": linked(25)[```coq
Ltac prove_RB := admit.

Lemma ins_RB : ∀ (V : Type) (k : key) (v : V) (t : tree V) (n : nat),
    (RB t Black n → NearlyRB (ins k v t) n) ∧
      (RB t Red n → RB (ins k v t) Black n).
Proof.
  induction t; split; intros; inv H; repeat constructor; simpl.
  - (* 귀납 가설을 인스턴스화합니다. *)
    specialize (IHt1 n). specialize (IHt2 n).
    (* 가설들로부터 이끌어 낼 수 있는 명제적 사실을 이끌어 냅니다. *)
    intuition.
    (* 불필요한 가설 몇 개를 없앱니다. *)
    clear H H₁.
    (* 자동화로 마무리합니다. *)
    prove_RB.

  - specialize (IHt1 n₀). specialize (IHt2 n₀). intuition.
    clear H₀ H₂.
    prove_RB.

  - specialize (IHt1 n₀). specialize (IHt2 n₀). intuition.
    clear H₀ H₂.
    prove_RB.

    (* 여기서 더 채울 것은 없습니다. 다만 prove_RB를 다
       완성하고 나면 Admitted.를 Qed.로 바꾸는 것을
       잊지 마세요. *)
    (* 여기를 채우세요 *) Admitted.
☐
```],
  "ins_red": linked(26)[```coq
Corollary ins_red : ∀ (V : Type) (t : tree V) (k : key) (v : V) (n : nat),
    RB t Red n → RB (ins k v t) Black n.
Proof.
  intros. apply ins_RB. assumption.
Qed.
```],
  "연습문제 RB_blacken_root": body => [
=== 연습문제: 별 1개, 표준 (RB\_blacken\_root) <vfa-Redblack-lab215>

#body
],
  "RB_blacken_root": linked(27)[```coq
Lemma RB_blacken_root : ∀ (V : Type) (t : tree V) (n : nat),
    RB t Black n →
    ∃ (n' : nat), RB (make_black t) Red n'.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 insert_RB": body => [
=== 연습문제: 별 1개, 표준 (insert\_RB) <vfa-Redblack-lab216>

#body
],
  "insert_RB": linked(28)[```coq
Lemma insert_RB : ∀ (V : Type) (t : tree V) (k : key) (v : V) (n : nat),
    RB t Red n →
    ∃ (n' : nat), RB (insert k v t) Red n'.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 redblack_bound": body => [
=== 연습문제: 별 4개, 고급 (redblack\_bound) <vfa-Redblack-lab217>

#body
],
  "height": linked(29)[```coq
Fixpoint height {V : Type} (t : tree V) : nat
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Fixpoint mindepth {V : Type} (t : tree V) : nat
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Lemma redblack_balanced : ∀ (V : Type) (t : tree V) (c : color) (n : nat),
    RB t c n →
    (height t ≤ 2 × mindepth t + 1)%nat.
Proof.
  (* 여기를 채우세요 *) Admitted.

(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_redblack_bound : option (nat×string) := None.
☐
```],
  "효율 3": [
== 추출한 코드의 성능 <vfa-Redblack-lab218>
],
  "효율 4": [
레드-블랙 트리 구현을 추출할 수 있습니다.
],
  "효율 5": ```coq
Extraction "redblack.ml" empty_tree insert lookup elements.
```,
  "효율 6": [
다음 명령으로 OCaml 톱레벨에서 실행해 보세요.
],
  "효율 7": ```
    #use "redblack.ml";;
    #use "test_searchtree.ml";;
```,
  "효율 8": [
2.9 GHz Intel Core i9를 탑재한 최신 컴퓨터에서는 다음이 출력됩니다.
],
  "효율 9": ```
    Insert and lookup 1000000 random integers in 0.860663 seconds.
    Insert and lookup 20000 random integers in 0.007908 seconds.
    Insert and lookup 20000 consecutive integers in 0.004668 seconds.
```,
  "효율 10": [
이 실행은 바이트코드 인터프리터를 사용한 것입니다. 네이티브 컴파일러를 쓰면 성능이 더 좋아집니다.
],
  "효율 11": ```
      $ ocamlopt -c redblack.mli redblack.ml
      $ ocamlopt redblack.cmx -open Redblack test_searchtree.ml -o test_redblack
      $ ./test_redblack
```,
  "효율 12": ```
    Insert and lookup 1000000 random integers in 0.475669 seconds.
    Insert and lookup 20000 random integers in 0.00312 seconds.
    Insert and lookup 20000 consecutive integers in 0.001183 seconds.
```,
  "효율 13": [
- 무작위 삽입에서는 레드-블랙 트리가 일반 BST와 거의 같습니다.
- 연속된 값을 삽입할 때는 레드-블랙 트리가 일반 BST보다 _훨씬_ 빠릅니다.
- 레드-블랙 트리는 연속 삽입에서도 무작위 삽입에서와 거의 같은 속도를 냅니다.
],
  "효율 14": ```coq
(* 2026-08-24 09:43 *)
```,
)

#redblack(..side(ids, parts))

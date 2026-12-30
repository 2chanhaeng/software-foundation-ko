// SearchTree: 이진 탐색 트리: 이 판의 몫. 본문은 /common/vfa/searchtree.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/vfa/searchtree.typ": searchtree
#show: chapter
#let linked = link-table(read("searchtree.links.tsv"))

#let ids = (
  "SearchTree": <vfa-SearchTree>,
  "BST 구현": <vfa-SearchTree-lab115>,
  "BST 불변식": <vfa-SearchTree-lab116>,
  "BST 연산의 정확성": <vfa-SearchTree-lab119>,
  "BST와 고차 함수 비교 (선택 사항)": <vfa-SearchTree-lab122>,
  "BST를 리스트로 변환하기": <vfa-SearchTree-lab127>,
  "1부: 같은 바인딩": <vfa-SearchTree-lab128>,
  "2부: 정렬됨 (고급)": <vfa-SearchTree-lab135>,
  "3부: 중복 없음 (고급, 선택)": <vfa-SearchTree-lab138>,
  "더 빠른 elements 구현": <vfa-SearchTree-lab141>,
  "elements의 대수적 명세": <vfa-SearchTree-lab143>,
  "모델 기반 명세": <vfa-SearchTree-lab146>,
  "또 다른 추상화 관계 (선택, 고급)": <vfa-SearchTree-lab153>,
  "탐색 트리의 효율": <vfa-SearchTree-lab162>,
  "Lists": <lf-Lists>,
  "Maps": <lf-Maps>,
  "Maps (2)": <vfa-Maps>,
  "IndProp": <lf-IndProp>,
)

#let parts = (
  // SearchTree
  // BST 구현
  "key": linked(1)[```coq
Definition key := nat.
```],
  "tree": linked(2)[```coq
Inductive tree (V : Type) : Type :=
| E
| T (l : tree V) (k : key) (v : V) (r : tree V).

Arguments E {V}.
Arguments T {V}.
```],
  "ex_tree": linked(3)[```coq
Definition ex_tree : tree string :=
  (T (T E 2 "two" E) 4 "four" (T E 5 "five" E))%string.
```],
  "empty_tree": linked(4)[```coq
Definition empty_tree {V : Type} : tree V :=
  E.
```],
  "bound": linked(5)[```coq
Fixpoint bound {V : Type} (k : key) (t : tree V) :=
  match t with
  | E ⇒ false
  | T l x v r ⇒ if k <? x then bound k l
                else if k >? x then bound k r
                     else true
  end.
```],
  "lookup": linked(6)[```coq
Fixpoint lookup {V : Type} (d : V) (k : key) (t : tree V) : V :=
  match t with
  | E ⇒ d
  | T l x v r ⇒ if k <? x then lookup d k l
                else if k >? x then lookup d k r
                     else v
  end.
```],
  "insert": linked(7)[```coq
Fixpoint insert {V : Type} (k : key) (v : V) (t : tree V) : tree V :=
  match t with
  | E ⇒ T E k v E
  | T l x v' r ⇒ if k <? x then T (insert k v l) x v' r
                 else if k >? x then T l x v' (insert k v r)
                      else T l k v r
  end.
```],
  "BST 구현 1": linked(8)[```coq
Module Tests.
```],
  "bst_ex₁": linked(9)[```coq
  Open Scope string_scope.

  Example bst_ex₁ :
    insert 5 "five" (insert 2 "two" (insert 4 "four" empty_tree)) = ex_tree.
  Proof. reflexivity. Qed.

  Example bst_ex₂ : lookup "" 5 ex_tree = "five".
  Proof. reflexivity. Qed.

  Example bst_ex₃ : lookup "" 3 ex_tree = "".
  Proof. reflexivity. Qed.

  Example bst_ex₄ : bound 3 ex_tree = false.
  Proof. reflexivity. Qed.

End Tests.
```],
  // BST 불변식
  "t": linked(10)[```coq
Module NotBst.
  Open Scope string_scope.

  Definition t : tree string :=
    T (T E 5 "five" E) 4 "four" (T E 2 "two" E).
```],
  "not_bst_lookup_wrong": linked(11)[```coq
  Example not_bst_lookup_wrong :
    lookup "" 2 t ≠ "two".
  Proof.
    simpl. unfold not. intros contra. discriminate.
  Qed.
End NotBst.
```],
  "ForallT": linked(12)[```coq
Fixpoint ForallT {V : Type} (P: key → V → Prop) (t: tree V) : Prop :=
  match t with
  | E ⇒ True
  | T l k v r ⇒ P k v ∧ ForallT P l ∧ ForallT P r
  end.
```],
  "BST": linked(13)[```coq
Inductive BST {V : Type} : tree V → Prop :=
| BST_E : BST E
| BST_T : ∀ l x v r,
    ForallT (fun y _ ⇒ y < x) l →
    ForallT (fun y _ ⇒ y > x) r →
    BST l →
    BST r →
    BST (T l x v r).

Hint Constructors BST : core.
```],
  "is_BST_ex": linked(14)[```coq
Example is_BST_ex :
  BST ex_tree.
Proof.
  unfold ex_tree.
  repeat (constructor; try lia).
Qed.

Example not_BST_ex :
  ¬ BST NotBst.t.
Proof.
  unfold NotBst.t. intros contra.
  inv contra. inv H₃. lia.
Qed.
```],
  "연습문제 empty_tree_BST": body => [
=== 연습문제: 별 1개, 표준 (empty\_tree\_BST) <vfa-SearchTree-lab117>

#body
],
  "empty_tree_BST": linked(15)[```coq
Theorem empty_tree_BST : ∀ (V : Type),
    BST (@empty_tree V).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 insert_BST": body => [
=== 연습문제: 별 3개, 표준 (insert\_BST) <vfa-SearchTree-lab118>

#body
],
  "ForallT_insert": linked(16)[```coq
Lemma ForallT_insert : ∀ (V : Type) (P : key → V → Prop) (t : tree V),
    ForallT P t → ∀ (k : key) (v : V),
      P k v → ForallT P (insert k v t).
Proof.
  (* 여기를 채우세요 *) Admitted.
```],
  "insert_BST": linked(17)[```coq
Theorem insert_BST : ∀ (V : Type) (k : key) (v : V) (t : tree V),
    BST t → BST (insert k v t).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "BST 불변식 1": [
BST를 만드는 연산은 `empty_tree`와 `insert`뿐이므로, `T`로 직접 만든 것이 아니라면 어떤 `tree`든 BST임이 보장됩니다. 따라서 `T`를 외부에 드러내기보다는 트리 연산 내부에서만 쓰도록 제한하는 것이 합리적입니다. Coq는 OCaml을 비롯한 다른 함수형 언어처럼 모듈 시스템으로 이렇게 할 수 있습니다. 자세한 내용은 #link(<vfa-ADT>)[ADT]를 참고하세요.
],
  // BST 연산의 정확성
  "BST 연산의 정확성 1": ```coq
(a + b) + c = a + (b + c)
a + b = b + a
a + 0 = a
(a × b) × c = a × (b × c)
a × b = b × a
a × 1 = a
a × 0 = 0
a × (b + c) = a × b + a × c
```,
  "BST 연산의 정확성 2": ```coq
lookup d k empty_tree = d
```,
  "BST 연산의 정확성 3": ```coq
lookup d k (insert k v t) = v
```,
  "BST 연산의 정확성 4": ```coq
lookup d k' (insert k v t) = lookup d k' t      if k ≠ k'
```,
  "lookup_empty": linked(18)[```coq
Theorem lookup_empty : ∀ (V : Type) (d : V) (k : key),
    lookup d k empty_tree = d.
Proof.
  auto.
Qed.

Theorem lookup_insert_eq : ∀ (V : Type) (t : tree V) (d : V) (k : key) (v : V),
    lookup d k (insert k v t)  = v.
Proof.
  induction t; intros; simpl.
  - bdestruct (k <? k); bdestruct (k >? k); try lia; auto.
  - bdestruct (k₀ <? k); bdestruct (k₀ >? k); simpl; try lia; auto.
    + bdestruct (k₀ <? k); bdestruct (k₀ >? k); try lia; auto.
    + bdestruct (k₀ <? k); bdestruct (k₀ >? k); try lia; auto.
    + bdestruct (k₀ <? k₀); bdestruct (k₀ >? k₀); try lia; auto.
Qed.
```],
  "BST 연산의 정확성 5": [
이 증명의 기본 방법은 눈에 보이는 것을 모두 반복해서 `bdestruct`한 다음 `lia`와 `auto`를 아낌없이 쓰는 것입니다. 이를 자동화해 봅시다.
],
  "bdestruct_guard": linked(19)[```coq
Ltac bdestruct_guard :=
  match goal with
  | ⊢ context [ if ?X =? ?Y then _ else _ ] ⇒ bdestruct (X =? Y)
  | ⊢ context [ if ?X <=? ?Y then _ else _ ] ⇒ bdestruct (X <=? Y)
  | ⊢ context [ if ?X <? ?Y then _ else _ ] ⇒ bdestruct (X <? Y)
  | ⊢ context [ if ?X >=? ?Y then _ else _ ] ⇒ bdestruct (X >=? Y)
  | ⊢ context [ if ?X >? ?Y then _ else _ ] ⇒ bdestruct (X >? Y)
  end.

Ltac bdall :=
  repeat (simpl; bdestruct_guard; try lia; auto).

Theorem lookup_insert_eq' :
  ∀ (V : Type) (t : tree V) (d : V) (k : key) (v : V),
    lookup d k (insert k v t) = v.
Proof.
  induction t; intros; bdall.
Qed.
```],
  "lookup_insert_neq": linked(20)[```coq
Theorem lookup_insert_neq :
  ∀ (V : Type) (t : tree V) (d : V) (k k' : key) (v : V),
   k ≠ k' → lookup d k' (insert k v t) = lookup d k' t.
Proof.
  induction t; intros; bdall.
Qed.
```],
  "연습문제 bound_correct": body => [
=== 연습문제: 별 3개, 표준, 선택 (bound\_correct) <vfa-SearchTree-lab120>

#body
],
  "manual_grade_for_bound_correct": linked(21)[```coq
(* 여기를 채우세요 *)

(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_bound_correct : option (nat×string) := None.
☐
```],
  "연습문제 bound_default": body => [
=== 연습문제: 별 1개, 표준, 선택 (bound\_default) <vfa-SearchTree-lab121>

#body
],
  "bound_default": linked(22)[```coq
Theorem bound_default :
  ∀ (V : Type) (k : key) (d : V) (t : tree V),
    bound k t = false →
    lookup d k t = d.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  // BST와 고차 함수 비교 (선택 사항)
  "BST와 고차 함수 비교 (선택 사항) 1": linked(23)[```coq
Check lookup_empty : ∀ (V : Type) (d : V) (k : key),
    lookup d k empty_tree = d.

Check t_apply_empty : ∀ (V : Type) (k : key) (d : V),
    t_empty d k = d.
```],
  "BST와 고차 함수 비교 (선택 사항) 2": linked(24)[```coq
Check lookup_insert_eq : ∀ (V : Type) (t : tree V) (d : V) (k : key) (v : V),
    lookup d k (insert k v t) = v.

Check t_update_eq : ∀ (V : Type) (m : total_map V) (k : key) (v : V),
    (t_update m k v) k = v.
```],
  "BST와 고차 함수 비교 (선택 사항) 3": linked(25)[```coq
Check lookup_insert_neq :
  ∀ (V : Type) (t : tree V) (d : V) (k k' : key) (v : V),
    k ≠ k' → lookup d k' (insert k v t) = lookup d k' t.

Check t_update_neq : ∀ (V : Type) (v : V) (k k' : key) (m : total_map V),
    k ≠ k' → (t_update m k v) k' = m k'.
```],
  "BST와 고차 함수 비교 (선택 사항) 4": linked(26)[```coq
Check t_update_shadow : ∀ (V : Type) (m : total_map V) (v₁ v₂ : V) (k : key),
    t_update (t_update m k v₁) k v₂ = t_update m k v₂.

Check t_update_same : ∀ (V : Type) (k : key) (m : total_map V),
    t_update m k (m k) = m.

Check t_update_permute :
  ∀ (V : Type) (v₁ v₂ : V) (k₁ k₂ : key) (m : total_map V),
    k₂ ≠ k₁ →
    t_update (t_update m k₂ v₂) k₁ v₁ = t_update (t_update m k₁ v₁) k₂ v₂.
```],
  "연습문제 lookup_insert_shadow": body => [
=== 연습문제: 별 2개, 표준, 선택 (lookup\_insert\_shadow) <vfa-SearchTree-lab123>

#body
],
  "lookup_insert_shadow": linked(27)[```coq
Lemma lookup_insert_shadow :
  ∀ (V : Type) (t : tree V) (v v' d: V) (k k' : key),
    lookup d k' (insert k v (insert k v' t)) = lookup d k' (insert k v t).
Proof.
  intros. bdestruct (k =? k').
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 lookup_insert_same": body => [
=== 연습문제: 별 2개, 표준, 선택 (lookup\_insert\_same) <vfa-SearchTree-lab124>

#body
],
  "lookup_insert_same": linked(28)[```coq
Lemma lookup_insert_same :
  ∀ (V : Type) (k k' : key) (d : V) (t : tree V),
    lookup d k' (insert k (lookup d k t) t) = lookup d k' t.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 lookup_insert_permute": body => [
=== 연습문제: 별 2개, 표준, 선택 (lookup\_insert\_permute) <vfa-SearchTree-lab125>

#body
],
  "lookup_insert_permute": linked(29)[```coq
Lemma lookup_insert_permute :
  ∀ (V : Type) (v₁ v₂ d : V) (k₁ k₂ k': key) (t : tree V),
    k₁ ≠ k₂ →
    lookup d k' (insert k₁ v₁ (insert k₂ v₂ t))
    = lookup d k' (insert k₂ v₂ (insert k₁ v₁ t)).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "insert_shadow_equality": linked(30)[```coq
Lemma insert_shadow_equality : ∀ (V : Type) (t : tree V) (k : key) (v v' : V),
    insert k v (insert k v' t) = insert k v t.
Proof.
  induction t; intros; bdall.
  - rewrite IHt1; auto.
  - rewrite IHt2; auto.
Qed.
```],
  "연습문제 direct_equalities_break": body => [
=== 연습문제: 별 2개, 표준, 선택 (direct\_equalities\_break) <vfa-SearchTree-lab126>

#body
],
  "insert_same_equality_breaks": linked(31)[```coq
Lemma insert_same_equality_breaks :
  ∃ (V : Type) (d : V) (t : tree V) (k : key),
      insert k (lookup d k t) t ≠ t.
Proof.
  (* 여기를 채우세요 *) Admitted.

Lemma insert_permute_equality_breaks :
  ∃ (V : Type) (v₁ v₂ : V) (k₁ k₂ : key) (t : tree V),
    k₁ ≠ k₂ ∧ insert k₁ v₁ (insert k₂ v₂ t) ≠ insert k₂ v₂ (insert k₁ v₁ t).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  // BST를 리스트로 변환하기
  "elements": linked(32)[```coq
Fixpoint elements {V : Type} (t : tree V) : list (key × V) :=
  match t with
  | E ⇒ []
  | T l k v r ⇒ elements l ++ [(k, v)] ++ elements r
  end.

Example elements_ex :
    elements ex_tree = [(2, "two"); (4, "four"); (5, "five")]%string.
Proof. reflexivity. Qed.
```],
  // 1부: 같은 바인딩
  "elements_complete_broken_spec": linked(33)[```coq
Definition elements_complete_broken_spec :=
  ∀ (V : Type) (k : key) (v d : V) (t : tree V),
    BST t →
    lookup d k t = v →
    In (k, v) (elements t).
```],
  "elements_complete_broken": linked(34)[```coq
Theorem elements_complete_broken : elements_complete_broken_spec.
Proof.
  unfold elements_complete_broken_spec. intros. induction t.
  - (* t = E *) simpl.
```],
  "1부: 같은 바인딩 1": ```coq
Abort.
```,
  "elements_complete_spec": linked(35)[```coq
Definition elements_complete_spec :=
  ∀ (V : Type) (k : key) (v d : V) (t : tree V),
    bound k t = true →
    lookup d k t = v →
    In (k, v) (elements t).
```],
  "연습문제 elements_complete": body => [
==== 연습문제: 별 3개, 표준 (elements\_complete) <vfa-SearchTree-lab129>

#body
],
  "elements_complete": linked(36)[```coq
Theorem elements_complete : elements_complete_spec.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "elements_correct_spec": linked(37)[```coq
Definition elements_correct_spec :=
  ∀ (V : Type) (k : key) (v d : V) (t : tree V),
    BST t →
    In (k, v) (elements t) →
    bound k t = true ∧ lookup d k t = v.
```],
  "1부: 같은 바인딩 2": [
`BST`는 `ForallT`를 사용해 왼쪽/오른쪽 서브트리의 모든 노드가 루트보다 작은/큰 키를 가진다는 것을 표현합니다. 모든 노드가 어떤 성질을 만족한다는 것을 표현하는 `ForallT`를, 리스트의 모든 원소가 어떤 성질을 만족한다는 것을 표현하는 `Forall`과 연결해야 합니다.
],
  "1부: 같은 바인딩 3": [
표준 라이브러리에는 `Forall`에 관한 유용한 보조정리가 있습니다.
],
  "1부: 같은 바인딩 4": linked(38)[```coq
Check Forall_app.
```],
  "연습문제 elements_preserves_forall": body => [
==== 연습문제: 별 2개, 표준 (elements\_preserves\_forall) <vfa-SearchTree-lab130>

#body
],
  "1부: 같은 바인딩 5": [
`ForallT`에 있는 `P`의 타입과 `Forall`이 받는 성질의 타입이 조금 어긋나기 때문에, `P`를 `Forall`에 넘길 때는 _언커링_(uncurry)해야 합니다. (언커링에 대한 자세한 내용은 #xlink(<lf-Poly>)[Poly]를 참고하세요.) 아래에 쓰인 작은따옴표는 함수 인자에서 패턴 매칭을 하기 위한 Coq 구문입니다.
],
  "uncurry": linked(39)[```coq
Definition uncurry {X Y Z : Type} (f : X → Y → Z) '(a, b) :=
  f a b.

Hint Transparent uncurry : core.

Lemma elements_preserves_forall : ∀ (V : Type) (P : key → V → Prop) (t : tree V),
    ForallT P t →
    Forall (uncurry P) (elements t).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 elements_preserves_relation": body => [
==== 연습문제: 별 2개, 표준 (elements\_preserves\_relation) <vfa-SearchTree-lab131>

#body
],
  "1부: 같은 바인딩 6": [
힌트: 귀납법은 필요하지 않습니다. 곧바로 `elements_preserves_forall`과 라이브러리 정리 `Forall_forall`를 활용할 방법을 찾아보세요.
],
  "elements_preserves_relation": linked(40)[```coq
Lemma elements_preserves_relation :
  ∀ (V : Type) (k k' : key) (v : V) (t : tree V) (R : key → key → Prop),
    ForallT (fun y _ ⇒ R y k') t
    → In (k, v) (elements t)
    → R k k'.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 elements_correct": body => [
==== 연습문제: 별 4개, 표준 (elements\_correct) <vfa-SearchTree-lab132>

#body
],
  "elements_correct": linked(41)[```coq
Theorem elements_correct : elements_correct_spec.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "1부: 같은 바인딩 7": ```coq
(* 실제로 그런지 증명해 봅시다. *)
```,
  "연습문제 elements_complete_inverse": body => [
==== 연습문제: 별 2개, 고급 (elements\_complete\_inverse) <vfa-SearchTree-lab133>

#body
],
  "elements_complete_inverse": linked(42)[```coq
Theorem elements_complete_inverse :
  ∀ (V : Type) (k : key) (v : V) (t : tree V),
    BST t →
    bound k t = false →
    ¬ In (k, v) (elements t).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 elements_correct_inverse": body => [
==== 연습문제: 별 4개, 고급 (elements\_correct\_inverse) <vfa-SearchTree-lab134>

#body
],
  "bound_value": linked(43)[```coq
Lemma bound_value : ∀ (V : Type) (k : key) (t : tree V),
    bound k t = true → ∃ v, ∀ d, lookup d k t = v.
Proof.
  (* 여기를 채우세요 *) Admitted.
```],
  "elements_correct_inverse": linked(44)[```coq
Theorem elements_correct_inverse :
  ∀ (V : Type) (k : key) (t : tree V),
    (∀ v, ¬ In (k, v) (elements t)) →
    bound k t = false.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  // 2부: 정렬됨 (고급)
  "연습문제 sorted_app": body => [
==== 연습문제: 별 3개, 고급 (sorted\_app) <vfa-SearchTree-lab136>

#body
],
  "sorted_app": linked(45)[```coq
Lemma sorted_app: ∀ l₁ l₂ x,
  Sort.sorted l₁ → Sort.sorted l₂ →
  Forall (fun n ⇒ n < x) l₁ → Forall (fun n ⇒ n > x) l₂ →
  Sort.sorted (l₁ ++ x :: l₂).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 sorted_elements": body => [
==== 연습문제: 별 4개, 고급 (sorted\_elements) <vfa-SearchTree-lab137>

#body
],
  "list_keys": linked(46)[```coq
Definition list_keys {V : Type} (lst : list (key × V)) :=
  map fst lst.
```],
  "sorted_elements": linked(47)[```coq
Theorem sorted_elements : ∀ (V : Type) (t : tree V),
    BST t → Sort.sorted (list_keys (elements t)).
Proof. (* 여기를 채우세요 *) Admitted.
☐
```],
  // 3부: 중복 없음 (고급, 선택)
  "3부: 중복 없음 (고급, 선택) 1": [
`elements` `t`에 중복된 키 바인딩이 없음을 보이려고 합니다. 트리 `t` 자체에 중복이 있을 수 없으므로, `elements`가 만들어 내는 리스트에도 중복이 없어야 합니다. 표준 라이브러리에는 이미 유용한 귀납적 명제 `NoDup`이 있습니다.
],
  "3부: 중복 없음 (고급, 선택) 2": ```coq
Print NoDup.
```,
  "3부: 중복 없음 (고급, 선택) 3": [
하지만 라이브러리에는 `NoDup`과 `++`에 관한 정리가 하나 빠져 있습니다. 그 정리를 진술하려면 먼저 두 리스트가 서로소라는 것이 무슨 뜻인지 형식화해야 합니다.
],
  "disjoint": linked(48)[```coq
Definition disjoint {X:Type} (l₁ l₂: list X) := ∀ (x : X),
    In x l₁ → ¬ In x l₂.
```],
  "연습문제 NoDup_append": body => [
==== 연습문제: 별 3개, 고급, 선택 (NoDup\_append) <vfa-SearchTree-lab139>

#body
],
  "NoDup_append": linked(49)[```coq
Lemma NoDup_append : ∀ (X:Type) (l₁ l₂: list X),
  NoDup l₁ → NoDup l₂ → disjoint l₁ l₂ →
  NoDup (l₁ ++ l₂).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 elements_nodup_keys": body => [
==== 연습문제: 별 4개, 고급, 선택 (elements\_nodup\_keys) <vfa-SearchTree-lab140>

#body
],
  "elements_nodup_keys": linked(50)[```coq
Theorem elements_nodup_keys : ∀ (V : Type) (t : tree V),
    BST t →
    NoDup (list_keys (elements t)).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  // 더 빠른 elements 구현
  "fast_elements_tr": linked(51)[```coq
Fixpoint fast_elements_tr {V : Type} (t : tree V)
         (acc : list (key × V)) : list (key × V) :=
  match t with
  | E ⇒ acc
  | T l k v r ⇒ fast_elements_tr l ((k, v) :: fast_elements_tr r acc)
  end.

Definition fast_elements {V : Type} (t : tree V) : list (key × V) :=
  fast_elements_tr t [].
```],
  "연습문제 fast_elements_eq_elements": body => [
=== 연습문제: 별 3개, 표준 (fast\_elements\_eq\_elements) <vfa-SearchTree-lab142>

#body
],
  "fast_elements_tr_helper": linked(52)[```coq
Lemma fast_elements_tr_helper :
  ∀ (V : Type) (t : tree V) (lst : list (key × V)),
    fast_elements_tr t lst = elements t ++ lst.
Proof.
  (* 여기를 채우세요 *) Admitted.

Lemma fast_elements_eq_elements : ∀ (V : Type) (t : tree V),
    fast_elements t = elements t.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "fast_elements_correct": linked(53)[```coq
Corollary fast_elements_correct :
  ∀ (V : Type) (k : key) (v d : V) (t : tree V),
    BST t →
    In (k, v) (fast_elements t) →
    bound k t = true ∧ lookup d k t = v.
Proof.
  intros. rewrite fast_elements_eq_elements in ×.
  apply elements_correct; assumption.
Qed.
```],
  // elements의 대수적 명세
  "elements의 대수적 명세 1": ```coq
elements empty_tree = ...
elements (insert k v t) = ... (elements t) ...
```,
  "elements_empty": linked(54)[```coq
Lemma elements_empty : ∀ (V : Type),
    @elements V empty_tree = [].
Proof.
  intros. simpl. reflexivity.
Qed.
```],
  "kvs_insert": linked(55)[```coq
Fixpoint kvs_insert {V : Type} (k : key) (v : V) (kvs : list (key × V)) :=
  match kvs with
  | [] ⇒ [(k, v)]
  | (k', v') :: kvs' ⇒
    if k <? k' then (k, v) :: kvs
    else if k >? k' then (k', v') :: kvs_insert k v kvs'
         else (k, v) :: kvs'
  end.
```],
  "연습문제 kvs_insert_split": body => [
=== 연습문제: 별 3개, 표준, 선택 (kvs\_insert\_split) <vfa-SearchTree-lab144>

#body
],
  "kvs_insert_split": linked(56)[```coq
Lemma kvs_insert_split :
  ∀ (V : Type) (v v₀ : V) (e₁ e₂ : list (key × V)) (k k₀ : key),
    Forall (fun '(k',_) ⇒ k' < k₀) e₁ →
    Forall (fun '(k',_) ⇒ k' > k₀) e₂ →
    kvs_insert k v (e₁ ++ (k₀,v₀):: e₂) =
    if k <? k₀ then
      (kvs_insert k v e₁) ++ (k₀,v₀)::e₂
    else if k >? k₀ then
           e₁ ++ (k₀,v₀)::(kvs_insert k v e₂)
         else
           e₁ ++ (k,v)::e₂.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 kvs_insert_elements": body => [
=== 연습문제: 별 3개, 표준, 선택 (kvs\_insert\_elements) <vfa-SearchTree-lab145>

#body
],
  "kvs_insert_elements": linked(57)[```coq
Lemma kvs_insert_elements : ∀ (V : Type) (t : tree V),
    BST t →
    ∀ (k : key) (v : V),
      elements (insert k v t) = kvs_insert k v (elements t).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  // 모델 기반 명세
  "map_of_list": linked(58)[```coq
Fixpoint map_of_list {V : Type} (el : list (key × V)) : partial_map V :=
  match el with
  | [] ⇒ empty
  | (k, v) :: el' ⇒ update (map_of_list el') k v
  end.

Definition Abs {V : Type} (t : tree V) : partial_map V :=
  map_of_list (elements t).
```],
  "find": linked(59)[```coq
Definition find {V : Type} (d : V) (k : key) (m : partial_map V) : V :=
  match m k with
  | Some v ⇒ v
  | None ⇒ d
  end.
```],
  "map_bound": linked(60)[```coq
Definition map_bound {V : Type} (k : key) (m : partial_map V) : bool :=
  match m k with
  | Some _ ⇒ true
  | None ⇒ false
  end.
```],
  "모델 기반 명세 1": ```coq
concrete        abstract
--------        --------
empty_tree      empty
bound           map_bound
lookup          find
insert          update
```,
  "연습문제 in_fst": body => [
=== 연습문제: 별 2개, 표준, 선택 (in\_fst) <vfa-SearchTree-lab147>

#body
],
  "in_fst": linked(61)[```coq
Lemma in_fst : ∀ (X Y : Type) (lst : list (X × Y)) (x : X) (y : Y),
    In (x, y) lst → In x (map fst lst).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 in_map_of_list": body => [
=== 연습문제: 별 2개, 표준, 선택 (in\_map\_of\_list) <vfa-SearchTree-lab148>

#body
],
  "in_map_of_list": linked(62)[```coq
Lemma in_map_of_list : ∀ (V : Type) (el : list (key × V)) (k : key) (v : V),
    NoDup (map fst el) →
    In (k,v) el → (map_of_list el) k = Some v.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 not_in_map_of_list": body => [
=== 연습문제: 별 2개, 표준, 선택 (not\_in\_map\_of\_list) <vfa-SearchTree-lab149>

#body
],
  "not_in_map_of_list": linked(63)[```coq
Lemma not_in_map_of_list : ∀ (V : Type) (el : list (key × V)) (k : key),
    ¬ In k (map fst el) → (map_of_list el) k = None.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "empty_relate": linked(64)[```coq
Lemma empty_relate : ∀ (V : Type),
    @Abs V empty_tree = empty.
Proof.
  reflexivity.
Qed.
```],
  "연습문제 bound_relate": body => [
=== 연습문제: 별 3개, 표준, 선택 (bound\_relate) <vfa-SearchTree-lab150>

#body
],
  "bound_relate": linked(65)[```coq
Theorem bound_relate : ∀ (V : Type) (t : tree V) (k : key),
    BST t →
    map_bound k (Abs t) = bound k t.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 lookup_relate": body => [
=== 연습문제: 별 3개, 표준, 선택 (lookup\_relate) <vfa-SearchTree-lab151>

#body
],
  "lookup_relate": linked(66)[```coq
Lemma lookup_relate : ∀ (V : Type) (t : tree V) (d : V) (k : key),
    BST t → find d k (Abs t) = lookup d k t.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 insert_relate": body => [
=== 연습문제: 별 3개, 표준, 선택 (insert\_relate) <vfa-SearchTree-lab152>

#body
],
  "insert_relate": linked(67)[```coq
Lemma insert_relate : ∀ (V : Type) (t : tree V) (k : key) (v : V),
  BST t → Abs (insert k v t) = update (Abs t) k v.
Proof.
  unfold Abs.
  intros.
  rewrite kvs_insert_elements; auto.
  remember (elements t) as l.
  clear -l. (* l에 관한 것이 아닌 것은 모두 지웁니다 *)
  (* 힌트: l에 대한 귀납법으로 진행하세요. *)
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "모델 기반 명세 2": ```coq
update' k v m = update m k v
```,
  "elements_relate": linked(68)[```coq
Lemma elements_relate : ∀ (V : Type) (t : tree V),
  BST t →
  map_of_list (elements t) = Abs t.
Proof.
  unfold Abs. intros. reflexivity.
Qed.
```],
  // 또 다른 추상화 관계 (선택, 고급)
  "union": linked(69)[```coq
Definition union {X} (m₁ m₂: partial_map X) : partial_map X :=
  fun k ⇒
    match (m₁ k, m₂ k) with
    | (None, None) ⇒ None
    | (None, Some v) ⇒ Some v
    | (Some v, None) ⇒ Some v
    | (Some _, Some _) ⇒ None
    end.
```],
  "연습문제 union_collapse": body => [
=== 연습문제: 별 2개, 표준, 선택 (union\_collapse) <vfa-SearchTree-lab154>

#body
],
  "union_left": linked(70)[```coq
Lemma union_left : ∀ {X} (m₁ m₂: partial_map X) k,
    m₂ k = None → union m₁ m₂ k = m₁ k.
Proof.
(* 여기를 채우세요 *) Admitted.

Lemma union_right : ∀ {X} (m₁ m₂: partial_map X) k,
    m₁ k = None →
    union m₁ m₂ k = m₂ k.
Proof.
(* 여기를 채우세요 *) Admitted.

Lemma union_both : ∀ {X} (m₁ m₂ : partial_map X) k v₁ v₂,
    m₁ k = Some v₁ →
    m₂ k = Some v₂ →
    union m₁ m₂ k = None.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 union_update": body => [
=== 연습문제: 별 3개, 표준, 선택 (union\_update) <vfa-SearchTree-lab155>

#body
],
  "union_update_right": linked(71)[```coq
Lemma union_update_right : ∀ {X} (m₁ m₂: partial_map X) k v,
    m₁ k = None →
    update (union m₁ m₂) k v = union m₁ (update m₂ k v).
Proof.
(* 여기를 채우세요 *) Admitted.

Lemma union_update_left : ∀ {X} (m₁ m₂: partial_map X) k v,
    m₂ k = None →
    update (union m₁ m₂) k v = union (update m₁ k v) m₂.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```],
  "map_of_tree": linked(72)[```coq
Fixpoint map_of_tree {V : Type} (t: tree V) : partial_map V :=
  match t with
  | E ⇒ empty
  | T l k v r ⇒ update (union (map_of_tree l) (map_of_tree r)) k v
  end.
```],
  "연습문제 map_of_tree_prop": body => [
=== 연습문제: 별 3개, 고급, 선택 (map\_of\_tree\_prop) <vfa-SearchTree-lab156>

#body
],
  "map_of_tree_prop": linked(73)[```coq
Lemma map_of_tree_prop : ∀ (V : Type) (P : key → V → Prop) (t : tree V),
    ForallT P t →
    ∀ k v, (map_of_tree t) k = Some v →
           P k v.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "Abs'": linked(74)[```coq
Definition Abs' {V : Type} (t: tree V) : partial_map V :=
  map_of_tree t.

Lemma empty_relate' : ∀ (V : Type),
    @Abs' V empty_tree = empty.
Proof.
  reflexivity.
Qed.
```],
  "연습문제 bound_relate'": body => [
=== 연습문제: 별 3개, 고급, 선택 (bound\_relate') <vfa-SearchTree-lab157>

#body
],
  "bound_relate'": linked(75)[```coq
Theorem bound_relate' : ∀ (V : Type) (t : tree V) (k : key),
    BST t →
    map_bound k (Abs' t) = bound k t.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 lookup_relate'": body => [
=== 연습문제: 별 3개, 고급, 선택 (lookup\_relate') <vfa-SearchTree-lab158>

#body
],
  "lookup_relate'": linked(76)[```coq
Lemma lookup_relate' : ∀ (V : Type) (d : V) (t : tree V) (k : key),
    BST t → find d k (Abs' t) = lookup d k t.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 insert_relate'": body => [
=== 연습문제: 별 4개, 고급, 선택 (insert\_relate') <vfa-SearchTree-lab159>

#body
],
  "insert_relate'": linked(77)[```coq
Lemma insert_relate' : ∀ (V : Type) (k : key) (v : V) (t : tree V),
   BST t → Abs' (insert k v t) = update (Abs' t) k v.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 map_of_list_app": body => [
=== 연습문제: 별 3개, 고급, 선택 (map\_of\_list\_app) <vfa-SearchTree-lab160>

#body
],
  "map_of_list_app": linked(78)[```coq
Lemma map_of_list_app : ∀ (V : Type) (el₁ el₂: list (key × V)),
   disjoint (map fst el₁) (map fst el₂) →
   map_of_list (el₁ ++ el₂) = union (map_of_list el₁) (map_of_list el₂).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 elements_relate'": body => [
=== 연습문제: 별 4개, 고급, 선택 (elements\_relate') <vfa-SearchTree-lab161>

#body
],
  "elements_relate'": linked(79)[```coq
Lemma elements_relate' : ∀ (V : Type) (t : tree V),
  BST t →
  map_of_list (elements t) = Abs' t.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  // 탐색 트리의 효율
  "탐색 트리의 효율 1": [
2\. 우리의 키는 자연수인데, Coq의 `nat` 타입은 비교 한 번에 선형 시간이 걸립니다. 즉 (j \<? k)를 계산하는 데 `k-j`의 값에 비례하는 시간이 걸립니다.
],
  "탐색 트리의 효율 2": [
- 해결책: 더 효율적인 비교 연산자를 가진 데이터 타입으로 키를 표현합니다. 이 장에서 `nat`을 쓴 것은 다루기 쉽기 때문입니다.
],
  "탐색 트리의 효율 3": [
3\. Coq에는 실행 시간이라는 개념이 없습니다. 즉 Coq 함수가 "평가하는 데 N 단계가 걸린다"는 것이 무슨 뜻인지 말할 수 없습니다. 따라서 이진 탐색 트리가 효율적이라는 것을 증명할 수 없습니다.
],
  "탐색 트리의 효율 4": [
- 해결책 1: 효율적이라는 것은 (Coq에서) 증명하지 말고, 정확하다는 것만 증명합니다. 효율에 관한 사실은 연필과 종이를 들고 예전 방식대로 증명합니다.
- 해결책 2: 트리의 효율과 직접 관련된, 트리의 높이에 관한 몇 가지 사실을 Coq에서 증명합니다. #link(<vfa-Redblack>)[Redblack]에서 이를 살펴볼 것입니다.
- 해결책 3: Coq로 표현한 프로그램의 실행 시간에 대해 추론하는 최첨단 프레임워크를 적용합니다.
],
  "탐색 트리의 효율 5": [
4\. Coq로 작성한 함수는 "진짜" 프로그래밍 언어로 작성한 구현의 모델입니다. 진짜 구현이 Coq 모델과 다르다면 어떻게 할까요?
],
  "탐색 트리의 효율 6": [
- 해결책: Coq의 `extraction` 기능을 사용해 Coq 함수로부터 (OCaml이나 Haskell로 된) 진짜 구현을 자동으로 이끌어 냅니다. 또는 Coq의 `Compute` 기능이나 `Eval` `native_compute` 기능을 사용해 Coq 안에서 프로그램을 효율적으로 컴파일하고 실행합니다. `extraction`은 #link(<vfa-Extract>)[Extract]에서 살펴볼 것입니다.
],
  "탐색 트리의 효율 7": ```coq
(* 2026-08-24 09:43 *)
```,
  // Lean 판에 처음에 없던 장으로 가는 링크 (Lean 판은 그 장이 들어오기 전까지 글자만 씁니다)
  "링크 vfa-Redblack": body => link(<vfa-Redblack>, body),
)

#searchtree(..side(ids, parts))

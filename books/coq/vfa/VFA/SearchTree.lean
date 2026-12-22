import VersoManual
import SFVerso
import VFA.SearchTree.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "SearchTree: 이진 탐색 트리" =>
%%%
tag := "SearchTree"
file := "SearchTree"
number := false
%%%

우리는 지금까지 맵을 두 번 구현했습니다. [Lists](../lf/Lists/)에서는 리스트로, [Maps](../lf/Maps/)에서는 고차 함수로 구현했지요. 이 구현들은 단순하지만 비효율적입니다. 주어진 키에 바인딩된 값을 조회하는 데 최악의 경우에도, 평균적인 경우에도 바인딩 개수에 비례하는 선형 시간이 걸립니다.

키의 타입에 전순서를 줄 수 있다면, 즉 잘 동작하는 `<` 비교를 지원한다면, 맵을 _이진 탐색 트리_(BST)로 구현할 수 있습니다. BST의 삽입 연산과 조회 연산은 트리의 높이에 비례하는 시간이 걸립니다. 따라서 트리가 균형 잡혀 있다면 이 연산들은 로그 시간에 끝납니다.

BST가 기억나지 않거나 본 지 오래되었다면 Wikipedia를 찾아보거나 표준적인 교재를 아무거나 읽어 보세요. 예를 들면 다음과 같습니다.

* _Algorithms, Fourth Edition_, Sedgewick and Wayne, Addison Wesley 2011의 3.2절, 또는

* _Introduction to Algorithms, 3rd Edition_, Cormen, Leiserson, and Rivest, MIT Press 2009의 12장.

# BST 구현
%%%
tag := "SearchTree-lab115"
file := "BST-Implementation"
number := false
%%%

BST 구현에서는 키 타입으로 `nat`을 씁니다. `nat`에는 편리한 전순서 `<=?`가 있고, 이에 관한 정리와 자동화도 많이 마련되어 있기 때문입니다.

```coq (links := 1)
Definition key := nat.
```

`E`는 빈 맵을 나타냅니다. `T` `l` `k` `v` `r`은 `k`를 `v`에 바인딩하고, 그와 함께 `l`과 `r`의 모든 바인딩을 담은 맵을 나타냅니다. 맵에서 어떤 키도 두 번 이상 바인딩될 수 없습니다.

```coq (links := 2)
Inductive tree (V : Type) : Type :=
| E
| T (l : tree V) (k : key) (v : V) (r : tree V).

Arguments E {V}.
Arguments T {V}.
```

트리의 예:

```
      4 -> "four"
      /        \
     /          \
  2 -> "two"   5 -> "five"
```

```coq (links := 3)
Definition ex_tree : tree string :=
  (T (T E 2 "two" E) 4 "four" (T E 5 "five" E))%string.
```

`empty_tree`는 바인딩을 하나도 담고 있지 않습니다.

```coq (links := 4)
Definition empty_tree {V : Type} : tree V :=
  E.
```

`bound` `k` `t`는 `k`가 `t`에 바인딩되어 있는지 여부입니다.

```coq (links := 5)
Fixpoint bound {V : Type} (k : key) (t : tree V) :=
  match t with
  | E ⇒ false
  | T l x v r ⇒ if k <? x then bound k l
                else if k >? x then bound k r
                     else true
  end.
```

`lookup` `d` `k` `t`는 `t`에서 `k`에 바인딩된 값이고, `k`가 `t`에 바인딩되어 있지 않으면 기본값 `d`입니다.

```coq (links := 6)
Fixpoint lookup {V : Type} (d : V) (k : key) (t : tree V) : V :=
  match t with
  | E ⇒ d
  | T l x v r ⇒ if k <? x then lookup d k l
                else if k >? x then lookup d k r
                     else v
  end.
```

`insert` `k` `v` `t`는 `t`의 모든 바인딩에 더해 `k`를 `v`에 바인딩하는 바인딩까지 담은 맵입니다.

```coq (links := 7)
Fixpoint insert {V : Type} (k : key) (v : V) (t : tree V) : tree V :=
  match t with
  | E ⇒ T E k v E
  | T l x v' r ⇒ if k <? x then T (insert k v l) x v' r
                 else if k >? x then T l x v' (insert k v r)
                      else T l k v r
  end.
```

`insert`는 _함수형_ 구현, 다른 말로 _영속적_(persistent) 구현이라는 점에 유의하세요. `t`는 바뀌지 않습니다.

```coq (links := 8)
Module Tests.
```

BST가 우리가 기대한 대로 동작하는지 확인하는 단위 테스트를 몇 개 보겠습니다.

```coq (links := 9)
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
```

이런 단위 테스트로 BST 연산의 동작을 표본 검사할 수는 있지만, 당연히 그 정확성에 관한 일반적인 정리를 증명해야 합니다. 그 작업은 이 장의 뒷부분에서 하겠습니다.

# BST 불변식
%%%
tag := "SearchTree-lab116"
file := "BST-Invariant"
number := false
%%%

`lookup`과 `insert`의 구현은 `tree` 타입의 값이 _BST 불변식_을 따른다고 가정합니다. BST 불변식이란, 키가 `k`인 비어 있지 않은 노드라면 어느 것이든 왼쪽 서브트리의 모든 값은 `k`보다 작고 오른쪽 서브트리의 모든 값은 `k`보다 크다는 것입니다. 하지만 이 불변식은 `tree`의 정의에 포함되어 있지 않습니다. 예를 들어 다음 트리는 BST가 아닙니다.

```coq (links := 10)
Module NotBst.
  Open Scope string_scope.

  Definition t : tree string :=
    T (T E 5 "five" E) 4 "four" (T E 2 "two" E).
```

위에서 작성한 `insert` 함수는 이런 트리를 절대 만들어 내지 않지만, `T`를 직접 적용하면 여전히 이런 트리를 만들 수 있습니다. 이 트리에서 `2`를 조회하면 틀린 답을 얻습니다. `lookup`은 `2`가 왼쪽 서브트리에 있다고 가정하기 때문입니다.

```coq (links := 11)
  Example not_bst_lookup_wrong :
    lookup "" 2 t ≠ "two".
  Proof.
    simpl. unfold not. intros contra. discriminate.
  Qed.
End NotBst.
```

그러니 BST 불변식을 형식화해 봅시다. 한 가지 방법은 이렇습니다. 먼저, 어떤 술어가 트리의 모든 노드에서 성립한다는 생각을 표현하기 위해 보조 함수 `ForallT`를 정의합니다.

```coq (links := 12)
Fixpoint ForallT {V : Type} (P: key → V → Prop) (t: tree V) : Prop :=
  match t with
  | E ⇒ True
  | T l k v r ⇒ P k v ∧ ForallT P l ∧ ForallT P r
  end.
```

다음으로 BST 불변식을 정의합니다.

* 빈 트리는 BST입니다.

* 비어 있지 않은 트리는, 왼쪽의 모든 노드가 더 작은 키를 가지고 오른쪽의 모든 노드가 더 큰 키를 가지며, 왼쪽과 오른쪽 서브트리가 각각 BST이면 BST입니다.

```coq (links := 13)
Inductive BST {V : Type} : tree V → Prop :=
| BST_E : BST E
| BST_T : ∀ l x v r,
    ForallT (fun y _ ⇒ y < x) l →
    ForallT (fun y _ ⇒ y > x) r →
    BST l →
    BST r →
    BST (T l x v r).

Hint Constructors BST : core.
```

`BST`가 예제 트리 두 개를 올바르게 분류하는지 확인해 봅시다.

```coq (links := 14)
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
```

## 연습문제: 별 1개, 표준 (empty\_tree\_BST)
%%%
tag := "SearchTree-lab117"
number := false
%%%

빈 트리가 BST임을 증명하세요.

```coq (links := 15)
Theorem empty_tree_BST : ∀ (V : Type),
    BST (@empty_tree V).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 3개, 표준 (insert\_BST)
%%%
tag := "SearchTree-lab118"
number := false
%%%

`insert`에 BST를 주면 BST를 만들어 낸다는 것을 증명하세요.

먼저 `insert`가 노드에 대한 어떤 술어든 보존한다는 다음 보조정리부터 증명하세요. `t`에 대한 귀납법으로 진행하세요.

```coq (links := 16)
Lemma ForallT_insert : ∀ (V : Type) (P : key → V → Prop) (t : tree V),
    ForallT P t → ∀ (k : key) (v : V),
      P k v → ForallT P (insert k v t).
Proof.
  (* 여기를 채우세요 *) Admitted.
```

이제 주 정리를 증명하세요. `t`가 BST라는 증거에 대한 귀납법으로 진행하세요.

```coq (links := 17)
Theorem insert_BST : ∀ (V : Type) (k : key) (v : V) (t : tree V),
    BST t → BST (insert k v t).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

BST를 만드는 연산은 `empty_tree`와 `insert`뿐이므로, `T`로 직접 만든 것이 아니라면 어떤 `tree`든 BST임이 보장됩니다. 따라서 `T`를 외부에 드러내기보다는 트리 연산 내부에서만 쓰도록 제한하는 것이 합리적입니다. Coq는 OCaml을 비롯한 다른 함수형 언어처럼 모듈 시스템으로 이렇게 할 수 있습니다. 자세한 내용은 {ref "ADT"}[ADT]를 참고하세요.

# BST 연산의 정확성
%%%
tag := "SearchTree-lab119"
file := "Correctness-of-BST-Operations"
number := false
%%%

`lookup`과 `bound`의 정확성을 증명하려면 이들에 대한 명세가 필요합니다. 이 장에서는 명세를 쓰는 서로 다른 두 가지 기법을 공부합니다.

첫 번째 기법은 _대수적 명세_(algebraic specification)라고 부릅니다. 이 기법에서는 연산들의 결과 사이의 관계를 나타내는 등식을 적습니다. 예를 들어 `+`와 `×` 연산을 명세하려면 다음과 같은 등식을 적을 수 있습니다.

```coq
(a + b) + c = a + (b + c)
a + b = b + a
a + 0 = a
(a × b) × c = a × (b × c)
a × b = b × a
a × 1 = a
a × 0 = 0
a × (b + c) = a × b + a × c
```

BST의 경우, `lookup`이 다른 연산에 적용될 때 어떻게 상호작용해야 하는지 살펴봅시다. `empty_tree`에 대해 무엇이 참이어야 하는지는 쉽게 알 수 있습니다. 빈 트리에서는 어떤 값을 조회하든 실패하고 기본값을 반환해야 합니다.

```coq
lookup d k empty_tree = d
```

비어 있지 않은 트리는 어떨까요? 비어 있지 않은 트리를 만드는 유일한 방법은 기존 트리 `t`에 `insert` `k` `v` `t`를 적용하는 것입니다. 그러므로 임의의 `insert` 연산의 결과에 대해 `lookup`이 어떻게 동작하는지만 기술하면 충분합니다. 두 가지 경우가 있습니다. 방금 삽입한 키와 같은 키를 조회하면, 그 키와 함께 삽입한 값을 얻어야 합니다.

```coq
lookup d k (insert k v t) = v
```

방금 삽입한 키와 다른 키를 조회하면, 그 삽입은 답에 영향을 주지 않아야 합니다. 즉 답은 삽입이 일어나기 전의 원래 트리에서 조회했을 때와 같아야 합니다.

```coq
lookup d k' (insert k v t) = lookup d k' t      if k ≠ k'
```

이 세 가지 기본 등식이 맵의 올바른 동작을 명세합니다. 이 등식들이 성립함을 증명해 봅시다.

```coq (links := 18)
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
```

이 증명의 기본 방법은 눈에 보이는 것을 모두 반복해서 `bdestruct`한 다음 `lia`와 `auto`를 아낌없이 쓰는 것입니다. 이를 자동화해 봅시다.

```coq (links := 19)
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
```

이 택틱은 세 번째 등식을 증명할 때 곧바로 효과를 발휘합니다.

```coq (links := 20)
Theorem lookup_insert_neq :
  ∀ (V : Type) (t : tree V) (d : V) (k k' : key) (v : V),
   k ≠ k' → lookup d k' (insert k v t) = lookup d k' t.
Proof.
  induction t; intros; bdall.
Qed.
```

놀랍게도 이 결과들의 증명은 `t`가 BST 불변식을 만족하는지 여부에 의존하지 않습니다. `lookup`과 `insert`가 트리에서 같은 경로를 따라가기 때문에, 노드가 "잘못된" 자리에 있더라도 일관되게 "잘못되어" 있기 때문입니다.

## 연습문제: 별 3개, 표준, 선택 (bound\_correct)
%%%
tag := "SearchTree-lab120"
number := false
%%%

`bound`의 정확성을 명세하고 증명하세요. 방금 `lookup`에 대해 증명한 정리들을 참고해 세 개의 정리를 진술하고 증명하세요. 정리를 올바르게 진술했다면 `bdall` 덕분에 증명은 모두 꽤 쉬울 것입니다.

```coq (links := 21)
(* 여기를 채우세요 *)

(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_bound_correct : option (nat×string) := None.
☐
```

## 연습문제: 별 1개, 표준, 선택 (bound\_default)
%%%
tag := "SearchTree-lab121"
number := false
%%%

`bound`가 `false`를 반환하면 `lookup`이 기본값을 반환한다는 것을 증명하세요. 트리에 대한 귀납법으로 진행하세요.

```coq (links := 22)
Theorem bound_default :
  ∀ (V : Type) (k : key) (d : V) (t : tree V),
    bound k t = false →
    lookup d k t = d.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

# BST와 고차 함수 비교 (선택 사항)
%%%
tag := "SearchTree-lab122"
file := "BSTs-vs-Higher-order-Functions-Optional"
number := false
%%%

방금 `lookup`에 대해 증명한 세 정리는 낯익게 느껴질 것입니다. [Maps](../lf/Maps/)에서 고차 함수로 정의한 맵에 대해 이와 동등한 정리들을 증명했으니까요.

* `lookup_empty`와 `t_apply_empty`는 둘 다 빈 맵이 모든 키를 기본값에 바인딩한다는 것을 말합니다.

```coq (links := 23)
Check lookup_empty : ∀ (V : Type) (d : V) (k : key),
    lookup d k empty_tree = d.

Check t_apply_empty : ∀ (V : Type) (k : key) (d : V),
    t_empty d k = d.
```

* `lookup_insert_eq`와 `t_update_eq`는 둘 다 맵을 갱신한 다음 갱신한 키를 찾으면 갱신한 값이 나온다는 것을 말합니다.

```coq (links := 24)
Check lookup_insert_eq : ∀ (V : Type) (t : tree V) (d : V) (k : key) (v : V),
    lookup d k (insert k v t) = v.

Check t_update_eq : ∀ (V : Type) (m : total_map V) (k : key) (v : V),
    (t_update m k v) k = v.
```

* `lookup_insert_neq`와 `t_update_neq`는 둘 다 맵을 갱신한 다음 다른 키를 찾으면 원래 맵과 같은 값이 나온다는 것을 말합니다.

```coq (links := 25)
Check lookup_insert_neq :
  ∀ (V : Type) (t : tree V) (d : V) (k k' : key) (v : V),
    k ≠ k' → lookup d k' (insert k v t) = lookup d k' t.

Check t_update_neq : ∀ (V : Type) (v : V) (k k' : key) (m : total_map V),
    k ≠ k' → (t_update m k v) k' = m k'.
```

{ref "Maps"}[Maps]에서는 갱신과 조회를 여러 가지로 조합했을 때 함수형 맵이 어떻게 동작하는지에 관한 정리를 세 개 더 증명했습니다.

```coq (links := 26)
Check t_update_shadow : ∀ (V : Type) (m : total_map V) (v₁ v₂ : V) (k : key),
    t_update (t_update m k v₁) k v₂ = t_update m k v₂.

Check t_update_same : ∀ (V : Type) (k : key) (m : total_map V),
    t_update m k (m k) = m.

Check t_update_permute :
  ∀ (V : Type) (v₁ v₂ : V) (k₁ k₂ : key) (m : total_map V),
    k₂ ≠ k₁ →
    t_update (t_update m k₂ v₂) k₁ v₁ = t_update (t_update m k₁ v₁) k₂ v₂.
```

탐색 트리에 대해서도 이 세 정리에 대응하는 정리를 증명해 봅시다.

힌트: `empty_tree`, `insert`, `lookup`의 정의를 펼칠 필요는 없습니다. 대신 `lookup_insert_eq`와 `lookup_insert_neq`를 사용하세요.

## 연습문제: 별 2개, 표준, 선택 (lookup\_insert\_shadow)
%%%
tag := "SearchTree-lab123"
number := false
%%%

```coq (links := 27)
Lemma lookup_insert_shadow :
  ∀ (V : Type) (t : tree V) (v v' d: V) (k k' : key),
    lookup d k' (insert k v (insert k v' t)) = lookup d k' (insert k v t).
Proof.
  intros. bdestruct (k =? k').
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 표준, 선택 (lookup\_insert\_same)
%%%
tag := "SearchTree-lab124"
number := false
%%%

```coq (links := 28)
Lemma lookup_insert_same :
  ∀ (V : Type) (k k' : key) (d : V) (t : tree V),
    lookup d k' (insert k (lookup d k t) t) = lookup d k' t.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 표준, 선택 (lookup\_insert\_permute)
%%%
tag := "SearchTree-lab125"
number := false
%%%

```coq (links := 29)
Lemma lookup_insert_permute :
  ∀ (V : Type) (v₁ v₂ d : V) (k₁ k₂ k': key) (t : tree V),
    k₁ ≠ k₂ →
    lookup d k' (insert k₁ v₁ (insert k₂ v₂ t))
    = lookup d k' (insert k₂ v₂ (insert k₁ v₁ t)).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

밑바탕이 되는 트리 구현을 참조하지 않고도 이 보조정리들을 증명할 수 있었다는 것은, 세 가지 기본 등식을 만족하는 맵 구현이라면 어떤 것에서든 이 보조정리들이 성립한다는 것을 보여 줍니다.

방금 증명한 보조정리들은 모두 두 맵에서 임의의 키 `k'`를 조회한 결과가 서로 같다는 형태로 진술되었습니다. 하지만 함수 기반 맵에 대한 보조정리들은 맵 자체가 서로 같다는 직접적인 등식으로 진술되었습니다.

트리에 대한 보조정리도 직접적인 등식으로 진술할 수 있을까요? `insert_shadow`에 대해서는 그렇습니다.

```coq (links := 30)
Lemma insert_shadow_equality : ∀ (V : Type) (t : tree V) (k : key) (v v' : V),
    insert k v (insert k v' t) = insert k v t.
Proof.
  induction t; intros; bdall.
  - rewrite IHt1; auto.
  - rewrite IHt2; auto.
Qed.
```

하지만 BST에 대한 나머지 두 직접적인 등식은 반드시 성립하지는 않습니다.

## 연습문제: 별 2개, 표준, 선택 (direct\_equalities\_break)
%%%
tag := "SearchTree-lab126"
number := false
%%%

나머지 등식들이 성립하지 않음을 증명하세요. 힌트: 먼저 종이 위에서 반례를 찾은 다음, `∃` 택틱으로 그 반례에 대해 정리를 인스턴스화하세요. 반례가 단순할수록 나머지 증명도 단순해집니다.

```coq (links := 31)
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
```

# BST를 리스트로 변환하기
%%%
tag := "SearchTree-lab127"
file := "Converting-a-BST-to-a-List"
number := false
%%%

BST에 새 연산을 하나 추가해 봅시다. 트리의 키-값 바인딩을 쌍으로 담은 _연관 리스트_로 BST를 변환하는 연산입니다. 그 리스트가 키 순으로 정렬되어 있다면, 같은 맵을 나타내는 두 트리는 어느 것이든 같은 리스트로 변환될 것입니다. 다음은 트리를 중위 순회하여 그렇게 변환하는 함수입니다.

```coq (links := 32)
Fixpoint elements {V : Type} (t : tree V) : list (key × V) :=
  match t with
  | E ⇒ []
  | T l k v r ⇒ elements l ++ [(k, v)] ++ elements r
  end.

Example elements_ex :
    elements ex_tree = [(2, "two"); (4, "four"); (5, "five")]%string.
Proof. reflexivity. Qed.
```

`elements`가 갖추었으면 하는 성질 세 가지는 다음과 같습니다.

1\. 리스트는 트리와 같은 바인딩을 가집니다.

2\. 리스트는 키 순으로 정렬되어 있습니다.

3\. 리스트에는 중복된 키가 없습니다.

이 성질들을 형식적으로 명세하고 검증해 봅시다.

## 1부: 같은 바인딩
%%%
tag := "SearchTree-lab128"
number := false
%%%

어떤 바인딩이 `elements` `t`에 있을 때 그리고 그때에만 그 바인딩이 `t`에 있다는 것을 보이려고 합니다. 이 쌍방향 함의의 두 방향을 따로따로 증명하겠습니다.

* `elements`는 _완전_합니다. 즉 어떤 바인딩이 `t`에 있으면 그 바인딩은 `elements` `t`에도 있습니다.

* `elements`는 _정확_합니다. 즉 어떤 바인딩이 `elements` `t`에 있으면 그 바인딩은 `t`에도 있습니다.

완전성의 명세를 제대로 세우는 것은 조금 까다롭습니다. 다음처럼 지나치게 단순한 것으로 시작하고 싶은 유혹이 듭니다.

```coq (links := 33)
Definition elements_complete_broken_spec :=
  ∀ (V : Type) (k : key) (v d : V) (t : tree V),
    BST t →
    lookup d k t = v →
    In (k, v) (elements t).
```

이 명세의 문제는 기본 원소 `d`를 다루는 방식에 있습니다. 이 명세는 `t`에 바인딩되지 않은 모든 키 `k`에 대해 `elements` `t`가 바인딩 `(k,` `d)`를 담고 있어야 한다고 잘못 요구합니다. 그러면 `elements` `t`는 모든 자연수에 대한 바인딩을 담아야 하므로 길이가 무한해야 합니다. 증명을 시작해 보면 이 문제를 바로 확인할 수 있습니다.

```coq (links := 34)
Theorem elements_complete_broken : elements_complete_broken_spec.
Proof.
  unfold elements_complete_broken_spec. intros. induction t.
  - (* t = E *) simpl.
```

`elements` `E`는 `[]`이므로 손쓸 거리가 아무것도 없습니다.

```coq
Abort.
```

해결책은 먼저 `k`가 `t`에 바인딩되어 있는지 확인하는 것입니다. 원소 리스트에 있어야 하는 것은 바인딩된 키뿐입니다.

```coq (links := 35)
Definition elements_complete_spec :=
  ∀ (V : Type) (k : key) (v d : V) (t : tree V),
    bound k t = true →
    lookup d k t = v →
    In (k, v) (elements t).
```

### 연습문제: 별 3개, 표준 (elements\_complete)
%%%
tag := "SearchTree-lab129"
number := false
%%%

`elements`가 완전하다는 것을 증명하세요. `t`에 대한 귀납법으로 진행하세요.

```coq (links := 36)
Theorem elements_complete : elements_complete_spec.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

정확성에 대한 명세도 마찬가지로 키가 바인딩되어 있어야 한다는 조건을 언급합니다.

```coq (links := 37)
Definition elements_correct_spec :=
  ∀ (V : Type) (k : key) (v d : V) (t : tree V),
    BST t →
    In (k, v) (elements t) →
    bound k t = true ∧ lookup d k t = v.
```

정확성을 증명하는 것은 완전성을 증명하는 것보다 손이 더 많이 갑니다.

`BST`는 `ForallT`를 사용해 왼쪽/오른쪽 서브트리의 모든 노드가 루트보다 작은/큰 키를 가진다는 것을 표현합니다. 모든 노드가 어떤 성질을 만족한다는 것을 표현하는 `ForallT`를, 리스트의 모든 원소가 어떤 성질을 만족한다는 것을 표현하는 `Forall`과 연결해야 합니다.

표준 라이브러리에는 `Forall`에 관한 유용한 보조정리가 있습니다.

```coq (links := 38)
Check Forall_app.
```

### 연습문제: 별 2개, 표준 (elements\_preserves\_forall)
%%%
tag := "SearchTree-lab130"
number := false
%%%

트리 `t`의 모든 노드에서 성질 `P`가 성립하면, `elements` `t`의 모든 쌍에서도 그 성질이 성립한다는 것을 증명하세요. `t`에 대한 귀납법으로 진행하세요.

`ForallT`에 있는 `P`의 타입과 `Forall`이 받는 성질의 타입이 조금 어긋나기 때문에, `P`를 `Forall`에 넘길 때는 _언커링_(uncurry)해야 합니다. (언커링에 대한 자세한 내용은 [Poly](../lf/Poly/)를 참고하세요.) 아래에 쓰인 작은따옴표는 함수 인자에서 패턴 매칭을 하기 위한 Coq 구문입니다.

```coq (links := 39)
Definition uncurry {X Y Z : Type} (f : X → Y → Z) '(a, b) :=
  f a b.

Hint Transparent uncurry : core.

Lemma elements_preserves_forall : ∀ (V : Type) (P : key → V → Prop) (t : tree V),
    ForallT P t →
    Forall (uncurry P) (elements t).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준 (elements\_preserves\_relation)
%%%
tag := "SearchTree-lab131"
number := false
%%%

`t`의 모든 키가 특정한 키 `k'`와 관계 `R`에 있다면, `elements` `t`에 있는 어떤 키 `k`도 `R`에 의해 `k'`와 관계됨을 증명하세요. 예를 들어 `R`이 `<`일 수 있는데, 이 경우 보조정리는 `t`의 모든 키가 `k'`보다 작으면 `elements` `t`의 모든 키도 `k'`보다 작다는 뜻이 됩니다.

힌트: 귀납법은 필요하지 않습니다. 곧바로 `elements_preserves_forall`과 라이브러리 정리 `Forall_forall`를 활용할 방법을 찾아보세요.

```coq (links := 40)
Lemma elements_preserves_relation :
  ∀ (V : Type) (k k' : key) (v : V) (t : tree V) (R : key → key → Prop),
    ForallT (fun y _ ⇒ R y k') t
    → In (k, v) (elements t)
    → R k k'.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 4개, 표준 (elements\_correct)
%%%
tag := "SearchTree-lab132"
number := false
%%%

`elements`가 정확하다는 것을 증명하세요. `t`가 BST라는 증거에 대한 귀납법으로 진행하세요.

```coq (links := 41)
Theorem elements_correct : elements_correct_spec.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

완전성과 정확성의 역도 성립해야 합니다.

* 완전성의 역: 어떤 바인딩이 `t`에 없으면 그 바인딩은 `elements` `t`에도 없습니다.

* 정확성의 역: 어떤 바인딩이 `elements` `t`에 없으면 그 바인딩은 `t`에도 없습니다.

```coq
(* 실제로 그런지 증명해 봅시다. *)
```

### 연습문제: 별 2개, 고급 (elements\_complete\_inverse)
%%%
tag := "SearchTree-lab133"
number := false
%%%

이 역은 귀납법이 필요하지 않습니다. `elements_correct`를 활용해 결과를 빠르게 증명할 방법을 찾아보세요.

```coq (links := 42)
Theorem elements_complete_inverse :
  ∀ (V : Type) (k : key) (v : V) (t : tree V),
    BST t →
    bound k t = false →
    ¬ In (k, v) (elements t).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 4개, 고급 (elements\_correct\_inverse)
%%%
tag := "SearchTree-lab134"
number := false
%%%

역을 증명하세요. 먼저 다음 보조정리를 `t`에 대한 귀납법으로 증명하세요.

```coq (links := 43)
Lemma bound_value : ∀ (V : Type) (k : key) (t : tree V),
    bound k t = true → ∃ v, ∀ d, lookup d k t = v.
Proof.
  (* 여기를 채우세요 *) Admitted.
```

주 결과를 증명하세요. 귀납법은 필요하지 않습니다.

```coq (links := 44)
Theorem elements_correct_inverse :
  ∀ (V : Type) (k : key) (t : tree V),
    (∀ v, ¬ In (k, v) (elements t)) →
    bound k t = false.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 2부: 정렬됨 (고급)
%%%
tag := "SearchTree-lab135"
number := false
%%%

`elements`가 키 순으로 정렬되어 있음을 보이려고 합니다. 여기서는 Lydia Symmons 등이 제공한 증명 기법을 따릅니다.

### 연습문제: 별 3개, 고급 (sorted\_app)
%%%
tag := "SearchTree-lab136"
number := false
%%%

두 리스트 사이에 중간 값을 끼워 넣어도 정렬 상태가 유지된다는 것을 증명하세요. `l₁`이 정렬되어 있다는 증거에 대한 귀납법으로 진행하세요.

```coq (links := 45)
Lemma sorted_app: ∀ l₁ l₂ x,
  Sort.sorted l₁ → Sort.sorted l₂ →
  Forall (fun n ⇒ n < x) l₁ → Forall (fun n ⇒ n > x) l₂ →
  Sort.sorted (l₁ ++ x :: l₂).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 4개, 고급 (sorted\_elements)
%%%
tag := "SearchTree-lab137"
number := false
%%%

연관 리스트의 키는 각 쌍의 첫 번째 원소입니다.

```coq (links := 46)
Definition list_keys {V : Type} (lst : list (key × V)) :=
  map fst lst.
```

`elements` `t`가 키 순으로 정렬되어 있다는 것을 증명하세요. `t`가 BST라는 증거에 대한 귀납법으로 진행하세요.

```coq (links := 47)
Theorem sorted_elements : ∀ (V : Type) (t : tree V),
    BST t → Sort.sorted (list_keys (elements t)).
Proof. (* 여기를 채우세요 *) Admitted.
☐
```

## 3부: 중복 없음 (고급, 선택)
%%%
tag := "SearchTree-lab138"
number := false
%%%

`elements` `t`에 중복된 키 바인딩이 없음을 보이려고 합니다. 트리 `t` 자체에 중복이 있을 수 없으므로, `elements`가 만들어 내는 리스트에도 중복이 없어야 합니다. 표준 라이브러리에는 이미 유용한 귀납적 명제 `NoDup`이 있습니다.

```coq
Print NoDup.
```

하지만 라이브러리에는 `NoDup`과 `++`에 관한 정리가 하나 빠져 있습니다. 그 정리를 진술하려면 먼저 두 리스트가 서로소라는 것이 무슨 뜻인지 형식화해야 합니다.

```coq (links := 48)
Definition disjoint {X:Type} (l₁ l₂: list X) := ∀ (x : X),
    In x l₁ → ¬ In x l₂.
```

### 연습문제: 별 3개, 고급, 선택 (NoDup\_append)
%%%
tag := "SearchTree-lab139"
number := false
%%%

두 리스트가 서로소이면 둘을 이어 붙여도 `NoDup`이 보존된다는 것을 증명하세요. 힌트: [IndProp](../lf/IndProp/)의 고급 연습문제에서 이미 이 정리를 증명했을 수도 있습니다.

```coq (links := 49)
Lemma NoDup_append : ∀ (X:Type) (l₁ l₂: list X),
  NoDup l₁ → NoDup l₂ → disjoint l₁ l₂ →
  NoDup (l₁ ++ l₂).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 4개, 고급, 선택 (elements\_nodup\_keys)
%%%
tag := "SearchTree-lab140"
number := false
%%%

`elements`가 반환하는 리스트에 중복된 키가 없음을 증명하세요. `t`가 BST라는 증거에 대한 귀납법으로 진행하세요. 필요하면 `map`에 관한 라이브러리 정리를 활용하세요.

```coq (links := 50)
Theorem elements_nodup_keys : ∀ (V : Type) (t : tree V),
    BST t →
    NoDup (list_keys (elements t)).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

이로써 `elements`의 정확성 증명을 마칩니다.

# 더 빠른 `elements` 구현
%%%
tag := "SearchTree-lab141"
file := "A-Faster-elements-Implementation"
number := false
%%%

`elements` 구현은 `++` 연산자를 쓰는 방식 때문에 비효율적입니다. 균형 잡힌 트리에서는 트리의 각 층마다 선형 횟수만큼 이어 붙이기를 하므로 실행 시간이 선형 로그 시간(linearithmic)입니다. 균형 잡히지 않은 트리에서는 이차 시간이 걸립니다. 다음은 트리의 균형 여부와 상관없이 선형 시간에 실행되는 꼬리 재귀 구현입니다.

```coq (links := 51)
Fixpoint fast_elements_tr {V : Type} (t : tree V)
         (acc : list (key × V)) : list (key × V) :=
  match t with
  | E ⇒ acc
  | T l k v r ⇒ fast_elements_tr l ((k, v) :: fast_elements_tr r acc)
  end.

Definition fast_elements {V : Type} (t : tree V) : list (key × V) :=
  fast_elements_tr t [].
```

## 연습문제: 별 3개, 표준 (fast\_elements\_eq\_elements)
%%%
tag := "SearchTree-lab142"
number := false
%%%

`fast_elements`와 `elements`가 같은 함수를 계산한다는 것을 증명하세요.

```coq (links := 52)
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
```

두 구현이 같은 함수를 계산하므로, `elements`의 정확성에 관해 증명한 결과는 모두 `fast_elements`에서도 성립합니다. 예를 들면 다음과 같습니다.

```coq (links := 53)
Corollary fast_elements_correct :
  ∀ (V : Type) (k : key) (v d : V) (t : tree V),
    BST t →
    In (k, v) (fast_elements t) →
    bound k t = true ∧ lookup d k t = v.
Proof.
  intros. rewrite fast_elements_eq_elements in ×.
  apply elements_correct; assumption.
Qed.
```

이 따름정리는 일반적인 기법 하나를 보여 줍니다. 단순하고 느린 구현의 정확성을 증명한 다음, 그 느린 버전이 빠른 구현과 함수로서 동치임을 증명하는 것입니다. 그러면 빠른 구현의 정확성 증명은 "공짜로" 얻어집니다.

# `elements`의 대수적 명세
%%%
tag := "SearchTree-lab143"
file := "An-Algebraic-Specification-of-elements"
number := false
%%%

앞에서 한 `elements`의 검증은 대수적 명세 방식을 따르지 않았습니다. 대수적 명세 방식이라면 다음과 같은 형태의 등식을 찾으라고 할 것입니다.

```coq
elements empty_tree = ...
elements (insert k v t) = ... (elements t) ...
```

이 중 첫 번째는 쉽습니다. 다음은 자명하게 증명할 수 있습니다.

```coq (links := 54)
Lemma elements_empty : ∀ (V : Type),
    @elements V empty_tree = [].
Proof.
  intros. simpl. reflexivity.
Qed.
```

하지만 두 번째 등식에서는 `t`의 원소 리스트에 `(k,` `v)`를 삽입한 결과를 표현해야 하는데, 이때 순서는 물론이고 `t`에 이미 쌍 `(k,` `v')`가 들어 있어서 그것을 대체해야 할 가능성까지 고려해야 합니다. 다음의 꽤 못생긴 함수가 그 일을 해 줍니다.

```coq (links := 55)
Fixpoint kvs_insert {V : Type} (k : key) (v : V) (kvs : list (key × V)) :=
  match kvs with
  | [] ⇒ [(k, v)]
  | (k', v') :: kvs' ⇒
    if k <? k' then (k, v) :: kvs
    else if k >? k' then (k', v') :: kvs_insert k v kvs'
         else (k, v) :: kvs'
  end.
```

`kvs_insert`의 정의가 너무 복잡하므로 만족스럽지는 않습니다. 게다가 이 등식은 주어진 트리 `t`에 대해 `elements` `t`가 전체적으로 어떤 성질을 갖는지에 대해서는 직접 아무것도 알려 주지 않습니다. 그래도 꽤 지저분한 검증을 진행할 수는 있습니다.

## 연습문제: 별 3개, 표준, 선택 (kvs\_insert\_split)
%%%
tag := "SearchTree-lab144"
number := false
%%%

```coq (links := 56)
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
```

## 연습문제: 별 3개, 표준, 선택 (kvs\_insert\_elements)
%%%
tag := "SearchTree-lab145"
number := false
%%%

```coq (links := 57)
Lemma kvs_insert_elements : ∀ (V : Type) (t : tree V),
    BST t →
    ∀ (k : key) (v : V),
      elements (insert k v t) = kvs_insert k v (elements t).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

# 모델 기반 명세
%%%
tag := "SearchTree-lab146"
file := "Model-based-Specifications"
number := false
%%%

처음에 이 장에서 BST 연산의 정확성을 명세하는 두 가지 기법을 공부한다고 말했습니다. 첫 번째는 대수적 명세였습니다.

탐색 트리의 정확성을 증명하는 또 다른 방법은 탐색 트리를 [Maps](../lf/Maps/)에서 개발한, 이미 있는 함수형 부분 맵 구현과 연결하는 것입니다. 탐색 트리 알고리즘의 정확성을 증명하려면 다음을 증명하면 됩니다.

* 모든 탐색 트리는, 우리가 적어 둔 함수나 관계에 의해 어떤 함수형 부분 맵에 대응합니다.

* 트리에 대한 `lookup` 연산은 대응하는 맵에 대한 `find` 연산과 같은 결과를 냅니다.

* 트리와 그에 대응하는 맵이 주어졌을 때, 같은 키와 값으로 트리에 `insert`를 하고 맵을 `update`하면 그 결과로 나온 트리와 맵도 서로 대응합니다.

이런 방식을 _모델 기반 명세_(model-based specification)라고 부르기도 합니다. 데이터 타입의 구현이 우리가 이미 이해하고 있는 더 추상적인 _모델_ 타입에 대응한다는 것을 보이는 것입니다. 그러면 그 구현을 사용하는 프로그램에 대해 추론할 때는 추상 타입의 동작에 대해 추론하는 것으로 충분한데, 그쪽이 훨씬 쉬울 수 있습니다. 예를 들어 함수형 맵에 대한 `update_eq`처럼 추상 타입에 대해 증명해 둔 법칙을 구체적인 트리 타입에 대해 다시 증명하지 않고도 활용할 수 있습니다.

하지만 여기서는 조심해야 할 점도 있습니다. {ref "Maps"}[Maps]에서 정의한 함수형 맵 타입은 실제로는 트리 기반 맵과 똑같이 동작하지 않기 때문입니다. 우선, 함수형 맵은 무한히 많은 키에 대해 정의될 수 있고, 키 집합을 열거하는 메커니즘도 없습니다. 유한한 트리와의 대응을 유지하려면, 생성자 함수(`empty`와 `update`)를 유한 번 적용하여 만든 함수형 맵만 고려하도록 해야 합니다. 또한 함수 외연성 덕분에 함수형 맵은 트리보다 더 강한 동등성 법칙을 따르므로(위의 `direct_equalities` 연습문제에서 살펴보았듯이), 추상적인 맵에 대해 증명할 수 있는 사실이라면 무엇이든 구체적인 맵에서도 반드시 성립한다고 착각해서는 안 됩니다.

이 장 앞부분에서 설명한 대수적 명세 방식과 비교하면, 모델 기반 방식은 증명하는 수고를 어느 정도 덜어 줄 수 있습니다. 특히 추상 모델 타입에 대한 이론이 이미 잘 갖추어져 있다면 더욱 그렇습니다. 반면에 트리와 맵 사이의 _추상화_ 관계를 명시적으로 제시하고, 모든 연산이 그 관계를 유지한다는 것을 보여야 합니다. 결국 정확성을 보이는 데 드는 작업량은 비슷하지만, 추상화 관계를 어떻게 정의하느냐에 따라 그 작업이 나타나는 곳이 달라집니다.

이제 함수형 부분 맵을 이용해 트리에 대한 모델 기반 명세를 제시하겠습니다. 이 명세는 함수형 맵을 원소 하나씩 쌓아 만드는 단순한 추상화 관계에 기반합니다.

```coq (links := 58)
Fixpoint map_of_list {V : Type} (el : list (key × V)) : partial_map V :=
  match el with
  | [] ⇒ empty
  | (k, v) :: el' ⇒ update (map_of_list el') k v
  end.

Definition Abs {V : Type} (t : tree V) : partial_map V :=
  map_of_list (elements t).
```

일반적으로 모델 기반 명세는 추상화 관계를 사용해 각 구체적인 값이 여러 추상 값과 관계될 수 있도록 할 수 있습니다. 하지만 이 경우에는 각 구체적인 값에 유일한 추상 값을 할당하는 단순한 추상화 _함수_로 충분합니다.

트리와 함수형 맵의 차이점 하나는, 함수형 맵을 적용하면 `None`일 수도 있는 `option` `V`를 반환하는 반면 `lookup`은 키가 바인딩되어 있지 않아 조회에 실패하면 기본값을 반환한다는 것입니다. 함수형 부분 맵에 대해 후자처럼 동작하는 함수는 쉽게 만들 수 있습니다.

```coq (links := 59)
Definition find {V : Type} (d : V) (k : key) (m : partial_map V) : V :=
  match m k with
  | Some v ⇒ v
  | None ⇒ d
  end.
```

맵에 대한 `bound` 연산도 필요합니다.

```coq (links := 60)
Definition map_bound {V : Type} (k : key) (m : partial_map V) : bool :=
  match m k with
  | Some _ ⇒ true
  | None ⇒ false
  end.
```

이제 각 연산이 추상화 함수를 보존한다는(또는 확립한다는) 것을 증명합니다.

```coq
concrete        abstract
--------        --------
empty_tree      empty
bound           map_bound
lookup          find
insert          update
```

다음 보조정리들이 유용할 텐데, 꼭 증명해야 하는 것은 아닙니다. 모두 리스트에 대한 귀납법으로 증명할 수 있습니다.

## 연습문제: 별 2개, 표준, 선택 (in\_fst)
%%%
tag := "SearchTree-lab147"
number := false
%%%

```coq (links := 61)
Lemma in_fst : ∀ (X Y : Type) (lst : list (X × Y)) (x : X) (y : Y),
    In (x, y) lst → In x (map fst lst).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 표준, 선택 (in\_map\_of\_list)
%%%
tag := "SearchTree-lab148"
number := false
%%%

```coq (links := 62)
Lemma in_map_of_list : ∀ (V : Type) (el : list (key × V)) (k : key) (v : V),
    NoDup (map fst el) →
    In (k,v) el → (map_of_list el) k = Some v.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 표준, 선택 (not\_in\_map\_of\_list)
%%%
tag := "SearchTree-lab149"
number := false
%%%

```coq (links := 63)
Lemma not_in_map_of_list : ∀ (V : Type) (el : list (key × V)) (k : key),
    ¬ In k (map fst el) → (map_of_list el) k = None.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 64)
Lemma empty_relate : ∀ (V : Type),
    @Abs V empty_tree = empty.
Proof.
  reflexivity.
Qed.
```

## 연습문제: 별 3개, 표준, 선택 (bound\_relate)
%%%
tag := "SearchTree-lab150"
number := false
%%%

```coq (links := 65)
Theorem bound_relate : ∀ (V : Type) (t : tree V) (k : key),
    BST t →
    map_bound k (Abs t) = bound k t.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 3개, 표준, 선택 (lookup\_relate)
%%%
tag := "SearchTree-lab151"
number := false
%%%

```coq (links := 66)
Lemma lookup_relate : ∀ (V : Type) (t : tree V) (d : V) (k : key),
    BST t → find d k (Abs t) = lookup d k t.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 3개, 표준, 선택 (insert\_relate)
%%%
tag := "SearchTree-lab152"
number := false
%%%

```coq (links := 67)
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
```

앞의 세 보조정리는 본질적으로 다음 다이어그램들이 가환한다는 것을 말합니다.

```
             bound k
      t -------------------+
      |                    |
  Abs |                    |
      V                    V
      m -----------------> b
           map_bound k


            lookup d k
      t -----------------> v
      |                    |
  Abs |                    | Some
      V                    V
      m -----------------> Some v
             find d k


            insert k v
      t -----------------> t'
      |                    |
  Abs |                    | Abs
      V                    V
      m -----------------> m'
            update' k v
```

여기서 다음과 같이 정의합니다.

```coq
update' k v m = update m k v
```

함수형 부분 맵에는 원소를 추출하거나 원소를 차례로 순회할 방법이 없으므로, `elements`에 대응하는 추상 연산을 제시할 수는 없습니다. 대신 다음과 같은 자명한 작은 보조정리를 증명할 수 있습니다.

```coq (links := 68)
Lemma elements_relate : ∀ (V : Type) (t : tree V),
  BST t →
  map_of_list (elements t) = Abs t.
Proof.
  unfold Abs. intros. reflexivity.
Qed.
```

# 또 다른 추상화 관계 (선택, 고급)
%%%
tag := "SearchTree-lab153"
file := "An-Alternative-Abstraction-Relation-Optional-Advanced"
number := false
%%%

주어진 구체적 데이터 타입과 추상 데이터 타입 사이에 알맞은 추상화 관계를 명세하는 방법은 대개 여러 가지입니다. 다음 연습문제들에서는 `elements`를 중간 단계로 쓰지 않고 탐색 트리를 함수형 부분 맵과 연결하는 또 다른 방법을 살펴봅니다.

두 부분 맵을 합치는 새 기본 연산을 추가해 함수형 부분 맵의 정의를 확장합니다. 이 연산을 `union`이라고 부르겠습니다. 이 연산은 키 집합이 서로소인 맵들을 합치는 데만 쓰려는 것입니다. 연산을 대칭적으로 유지하기 위해, 두 맵에 공통으로 있는 키에 대해서는 결과가 정의되지 않도록 합니다.

```coq (links := 69)
Definition union {X} (m₁ m₂: partial_map X) : partial_map X :=
  fun k ⇒
    match (m₁ k, m₂ k) with
    | (None, None) ⇒ None
    | (None, Some v) ⇒ Some v
    | (Some v, None) ⇒ Some v
    | (Some _, Some _) ⇒ None
    end.
```

합집합에 대한 조회와 갱신의 간단한 성질 몇 가지를 증명할 수 있는데, 이 성질들은 나중에 유용하게 쓰일 것입니다.

## 연습문제: 별 2개, 표준, 선택 (union\_collapse)
%%%
tag := "SearchTree-lab154"
number := false
%%%

```coq (links := 70)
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
```

## 연습문제: 별 3개, 표준, 선택 (union\_update)
%%%
tag := "SearchTree-lab155"
number := false
%%%

```coq (links := 71)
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
```

이제 트리의 구조에 기반해 트리를 맵으로 직접 변환하는 함수를 작성하고, 기본적인 성질 보존 결과를 증명할 수 있습니다.

```coq (links := 72)
Fixpoint map_of_tree {V : Type} (t: tree V) : partial_map V :=
  match t with
  | E ⇒ empty
  | T l k v r ⇒ update (union (map_of_tree l) (map_of_tree r)) k v
  end.
```

## 연습문제: 별 3개, 고급, 선택 (map\_of\_tree\_prop)
%%%
tag := "SearchTree-lab156"
number := false
%%%

```coq (links := 73)
Lemma map_of_tree_prop : ∀ (V : Type) (P : key → V → Prop) (t : tree V),
    ForallT P t →
    ∀ k v, (map_of_tree t) k = Some v →
           P k v.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

마지막으로 새 추상화 함수를 정의하고, 앞에서와 같은 보조정리들을 증명합니다.

```coq (links := 74)
Definition Abs' {V : Type} (t: tree V) : partial_map V :=
  map_of_tree t.

Lemma empty_relate' : ∀ (V : Type),
    @Abs' V empty_tree = empty.
Proof.
  reflexivity.
Qed.
```

## 연습문제: 별 3개, 고급, 선택 (bound\_relate')
%%%
tag := "SearchTree-lab157"
number := false
%%%

```coq (links := 75)
Theorem bound_relate' : ∀ (V : Type) (t : tree V) (k : key),
    BST t →
    map_bound k (Abs' t) = bound k t.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 3개, 고급, 선택 (lookup\_relate')
%%%
tag := "SearchTree-lab158"
number := false
%%%

```coq (links := 76)
Lemma lookup_relate' : ∀ (V : Type) (d : V) (t : tree V) (k : key),
    BST t → find d k (Abs' t) = lookup d k t.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 4개, 고급, 선택 (insert\_relate')
%%%
tag := "SearchTree-lab159"
number := false
%%%

```coq (links := 77)
Lemma insert_relate' : ∀ (V : Type) (k : key) (v : V) (t : tree V),
   BST t → Abs' (insert k v t) = update (Abs' t) k v.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

이전의 `Abs` 함수에 대해서는 자명했던 `elements_relate` 보조정리가 이번에는 상당히 어렵습니다. 보조 보조정리부터 시작하기를 권합니다.

## 연습문제: 별 3개, 고급, 선택 (map\_of\_list\_app)
%%%
tag := "SearchTree-lab160"
number := false
%%%

```coq (links := 78)
Lemma map_of_list_app : ∀ (V : Type) (el₁ el₂: list (key × V)),
   disjoint (map fst el₁) (map fst el₂) →
   map_of_list (el₁ ++ el₂) = union (map_of_list el₁) (map_of_list el₂).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 4개, 고급, 선택 (elements\_relate')
%%%
tag := "SearchTree-lab161"
number := false
%%%

```coq (links := 79)
Lemma elements_relate' : ∀ (V : Type) (t : tree V),
  BST t →
  map_of_list (elements t) = Abs' t.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

# 탐색 트리의 효율
%%%
tag := "SearchTree-lab162"
file := "Efficiency-of-Search-Trees"
number := false
%%%

지금까지 전개한 이론은 모두 정확성에 관한 것이었습니다. 하지만 우리가 이진 탐색 트리를 쓰는 이유는 효율적이기 때문입니다. 즉 (적당히 균형 잡힌) BST에 원소가 `N`개 있다면, 삽입이나 조회 한 번에 약 `log` `N`의 시간이 걸립니다.

무엇이 잘못될 수 있을까요?

1\. 탐색 트리가 균형 잡혀 있지 않을 수 있습니다. 그런 경우 삽입이나 조회 한 번에 선형 시간까지 걸립니다.

* 해결책: 트리가 균형 잡힌 상태를 유지하도록 보장하는 알고리즘을 사용합니다. {ref "Redblack"}[Redblack]에서 그렇게 할 것입니다.

2\. 우리의 키는 자연수인데, Coq의 `nat` 타입은 비교 한 번에 선형 시간이 걸립니다. 즉 (j <? k)를 계산하는 데 `k-j`의 값에 비례하는 시간이 걸립니다.

* 해결책: 더 효율적인 비교 연산자를 가진 데이터 타입으로 키를 표현합니다. 이 장에서 `nat`을 쓴 것은 다루기 쉽기 때문입니다.

3\. Coq에는 실행 시간이라는 개념이 없습니다. 즉 Coq 함수가 "평가하는 데 N 단계가 걸린다"는 것이 무슨 뜻인지 말할 수 없습니다. 따라서 이진 탐색 트리가 효율적이라는 것을 증명할 수 없습니다.

* 해결책 1: 효율적이라는 것은 (Coq에서) 증명하지 말고, 정확하다는 것만 증명합니다. 효율에 관한 사실은 연필과 종이를 들고 예전 방식대로 증명합니다.

* 해결책 2: 트리의 효율과 직접 관련된, 트리의 높이에 관한 몇 가지 사실을 Coq에서 증명합니다. {ref "Redblack"}[Redblack]에서 이를 살펴볼 것입니다.

* 해결책 3: Coq로 표현한 프로그램의 실행 시간에 대해 추론하는 최첨단 프레임워크를 적용합니다.

4\. Coq로 작성한 함수는 "진짜" 프로그래밍 언어로 작성한 구현의 모델입니다. 진짜 구현이 Coq 모델과 다르다면 어떻게 할까요?

* 해결책: Coq의 `extraction` 기능을 사용해 Coq 함수로부터 (OCaml이나 Haskell로 된) 진짜 구현을 자동으로 이끌어 냅니다. 또는 Coq의 `Compute` 기능이나 `Eval` `native_compute` 기능을 사용해 Coq 안에서 프로그램을 효율적으로 컴파일하고 실행합니다. `extraction`은 {ref "Extract"}[Extract]에서 살펴볼 것입니다.

```coq
(* 2026-08-24 09:43 *)
```

import VersoManual
import SFVerso
import VFA.Redblack.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Redblack: 레드-블랙 트리" =>
%%%
tag := "Redblack"
file := "Redblack"
number := false
%%%

레드-블랙 트리는 _균형 잡힌_ 이진 탐색 트리(BST)의 일종입니다. 트리를 균형 잡힌 상태로 유지하면 연산의 최악 실행 시간이 선형이 아니라 로그 시간임이 보장됩니다.

이 장에서는 레드-블랙 트리를 위한 Okasaki의 알고리즘을 사용합니다. 그 알고리즘이 기억나지 않거나 본 지 오래되었다면 다음 중 하나를 읽어 보세요.

* Red-Black Trees in a Functional Setting, by Chris Okasaki. _Journal of Functional Programming_, 9(4):471-477, July 1999. [https://doi.org/10.1017/S0956796899003494](https://doi.org/10.1017/S0956796899003494)에서 볼 수 있습니다. [https://web.archive.org/web/20070926220746/http://www.eecs.usma.edu/webs/people/okasaki/jfp99.ps](https://web.archive.org/web/20070926220746/http://www.eecs.usma.edu/webs/people/okasaki/jfp99.ps)에 보관본이 있습니다.

* _Purely Functional Data Structures_, by Chris Okasaki. Section 3.3. Cambridge University Press, 1998.

위키백과나 다른 표준 교재를 참고해도 되지만, 그런 자료는 대개 이와 다른 명령형 구현을 사용할 것입니다.

이 장은 Coq 표준 라이브러리 모듈 `MSetRBT`를 바탕으로 합니다. 이 모듈은 `https://coq.inria.fr/distrib/current/stdlib/Coq.MSets.MSetRBT.html`에서 볼 수 있습니다. 그 모듈의 설계 결정은 다음 논문에 설명되어 있습니다.

* Efficient Verified Red-Black Trees, by Andrew W. Appel, September 2011. [http://www.cs.princeton.edu/~appel/papers/redblack.pdf](http://www.cs.princeton.edu/~appel/papers/redblack.pdf)에서 볼 수 있습니다.

# 구현
%%%
tag := "Redblack-lab200"
file := "Implementation"
number := false
%%%

키 타입으로는 {ref "Extract"}[Extract]에서 공리화한 `int` 타입을 사용합니다.

```coq (links := 1)
Definition key := int.

Inductive color := Red | Black.

Inductive tree (V : Type) : Type :=
| E : tree V
| T : color → tree V → key → V → tree V → tree V.

Arguments E {V}.
Arguments T {V}.

Definition empty_tree (V : Type) : tree V :=
  E.
```

레드-블랙 트리의 `lookup` 구현은 BST의 `lookup`과 똑같습니다. 다만 `T` 생성자에 `color` 성분이 하나 더 붙어 있고, 이 성분은 무시됩니다.

```coq (links := 2)
Fixpoint lookup {V : Type} (d : V) (x: key) (t : tree V) : V :=
  match t with
  | E ⇒ d
  | T _ tl k v tr ⇒ if ltb x k then lookup d x tl
                    else if ltb k x then lookup d x tr
                         else v
  end.
```

`insert` 알고리즘은 여기서 설명하지 않겠습니다. 이해하고 싶다면 Okasaki의 글을 읽어 보세요. 사실 아래의 검증을 따라가는 데에는 이 알고리즘을 거의 이해하지 않아도 됩니다. 이 알고리즘은 `balance`와 `ins`를 보조 함수로 사용합니다.

* `ins`는 삽입할 위치를 찾기 위해 트리를 따라 재귀적으로 내려가며, BST의 `insert` 알고리즘과 거의 같습니다.

* `balance`는 다시 위로 올라오는 길에 트리의 균형을 다시 잡아 줍니다.

```coq (links := 3)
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
```

`elements` 구현은 색을 무시한다는 점만 빼면 BST의 것과 같습니다.

```coq (links := 4)
Fixpoint elements_aux {V : Type} (t : tree V) (acc: list (key × V))
  : list (key × V) :=
  match t with
  | E ⇒ acc
  | T _ l k v r ⇒ elements_aux l ((k, v) :: elements_aux r acc)
  end.

Definition elements {V : Type} (t : tree V) : list (key × V) :=
  elements_aux t [].
```

Sedgewick은 _왼쪽으로 기운 레드-블랙 트리_(left-leaning red-black tree)를 제안했는데, 이 트리는 `balance` 함수가 더 단순한 대신 표현 불변식이 더 복잡합니다. 그가 이렇게 한 것은 정확성 증명을 쉽게 하기 위해서입니다. `balance` 함수의 경우가 더 적으므로, `balance`의 정확성 증명에서 경우 분석할 경우도 더 적어집니다. 하지만 곧 보겠지만 우리의 `balance` 증명에서는 경우 분석을 자동화할 것이므로, 경우가 몇 개이든 상관없습니다!

# 경우 분석 자동화
%%%
tag := "Redblack-lab201"
file := "Case-Analysis-Automation"
number := false
%%%

레드-블랙 트리 구현의 정확성을 검증하기 전에, 준비 운동으로 어떤 `insert`의 결과든 비어 있지 않은 트리임을 증명해 봅시다.

```coq (links := 5)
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
```

이렇게 경우 분석을 자동화해 두면 이후의 전개에서 꽤 유용할 것입니다.

# BST 불변식
%%%
tag := "Redblack-lab202"
file := "The-BST-Invariant"
number := false
%%%

레드-블랙 트리의 BST 불변식은 {ref "SearchTree"}[SearchTree]에서 정의한 일반 BST의 불변식과 거의 같습니다. 각 노드의 색을 무시하고, 키를 `nat`에서 `int`로 바꾸는 식으로 고쳐 씁니다.

트리 `t`의 모든 `(k,` `v)` 노드에 대해 `P` `k` `v`가 성립하면 `ForallT` `P` `t`가 성립합니다.

```coq (links := 6)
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
```

`insert`가 BST 불변식을 보존함을, 즉 다음을 보여 봅시다.

```coq (links := 7)
Theorem insert_BST : ∀ (V : Type) (t : tree V) (v : V) (k : key),
    BST t →
    BST (insert k v t).
Abort.
```

꽤 많은 작업이 필요하겠지만, 자동화가 도움이 될 것입니다.

먼저, 비어 있지 않은 트리가 BST가 될 만한 것이라면 그 트리의 균형 잡힌 버전도 BST임을 보입니다.

```coq (links := 8)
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
```

위에서 알아낸 것 중 몇 가지를 활용해 자동화해 봅시다.

```coq
ForallT _ (T _ _ _ _ _)
```

꼴의 하위 목표가 있으면 언제든 그것을 쪼갤 수 있습니다.

```coq
BST (T _ _ _ _ _)
```

꼴의 가설이 있으면 언제든 그것을 역전(invert)할 수 있습니다. 그리고

```coq
ForallT _ (T _ _ _ _ _)
```

꼴의 가설이 있으면 단순화한 뒤 destruct 할 수 있습니다. 사실 단순화는 선택 사항입니다. 단순화하지 않아도 Coq은 destruct를 해 줍니다. 나머지는 모두 `constructor`, `auto`, `lia`로 끝낼 수 있을 것 같습니다. 이것으로 얼마나 멀리 갈 수 있는지 봅시다...

```coq (links := 9)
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
```

41개 경우가 남았습니다. 더 많이 처리하지 못한 것은 조금 실망스럽습니다. 왜 막혔는지 살펴봅시다.

남은 하위 목표는 모두 어떤 부분 트리의 모든 노드에 대한 부등식을 증명하는 것으로 보입니다. 예를 들어 첫 번째 하위 목표는 다음 가설들로부터 따라 나옵니다.

```coq
ForallT (fun (k' : int) (_ : V) ⇒ Abs k' > Abs k₀) r₂
Abs k₁ < Abs k₀
```

다른 목표들도 비슷해 보입니다.

```coq
Abort.
```

진척을 보려면 보조정리를 몇 개 마련해 두면 됩니다.

```coq (links := 10)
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
```

이제 다시 증명을 자동화하는 일로 돌아갈 수 있습니다.

```coq (links := 11)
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
```

## 연습문제: 별 2개, 표준 (balanceP)
%%%
tag := "Redblack-lab203"
number := false
%%%

`balance`가 `ForallT` `P`를 보존함을 증명하세요. `match` `goal`이나 `all:`, 또는 둘 다를 이용한 증명 자동화를 사용하세요.

```coq (links := 12)
Lemma balanceP : ∀ (V : Type) (P : key → V → Prop) (c : color) (l r : tree V)
                   (k : key) (v : V),
    ForallT P l →
    ForallT P r →
    P k v →
    ForallT P (balance c l k v r).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 표준 (insP)
%%%
tag := "Redblack-lab204"
number := false
%%%

`ins`가 `ForallT` `P`를 보존함을 증명하세요. 힌트: `t`에 대한 귀납법으로 진행하세요. 앞의 보조정리를 사용하세요. 자동화된 경우 분석은 필요 없습니다.

```coq (links := 13)
Lemma insP : ∀ (V : Type) (P : key → V → Prop) (t : tree V) (k : key) (v : V),
    ForallT P t →
    P k v →
    ForallT P (ins k v t).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 3개, 표준 (ins\_BST)
%%%
tag := "Redblack-lab205"
number := false
%%%

`ins`가 `BST`를 유지함을 증명하세요. `t`에 대한 귀납법으로 진행하세요. 자동화된 경우 분석은 전혀 필요 없습니다.

```coq (links := 14)
Lemma ins_BST : ∀ (V : Type) (t : tree V) (k : key) (v : V),
    BST t →
    BST (ins k v t).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 표준 (insert\_BST)
%%%
tag := "Redblack-lab206"
number := false
%%%

주 정리를 증명하세요. `insert`는 `BST`를 보존합니다. 귀납법은 필요 없습니다.

```coq (links := 15)
Theorem insert_BST : ∀ (V : Type) (t : tree V) (v : V) (k : key),
    BST t →
    BST (insert k v t).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

# 검증
%%%
tag := "Redblack-lab207"
file := "Verification"
number := false
%%%

이제 맵의 등식 명세가 레드-블랙 트리에서 성립함을 검증합니다.

```coq
lookup d k empty_tree = d
lookup d k (insert k v t) = v
lookup d k' (insert k v t) = lookup d k' t       if k ≠ k'
```

첫 번째 등식은 검증하기 쉽습니다.

```coq (links := 16)
Lemma lookup_empty : ∀ (V : Type) (d : V) (k : key),
    lookup d k (@empty_tree V) = d.
Proof. auto. Qed.
```

나머지 두 등식은 `balance` 때문에 더 까다롭습니다.

## 연습문제: 별 4개, 표준 (balance\_lookup)
%%%
tag := "Redblack-lab208"
number := false
%%%

`balance`가 비어 있지 않은 트리에서 `lookup`의 결과를 보존함을 증명하세요. `balance_BST`에서와 같은 증명 기법을 사용하세요.

```coq (links := 17)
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
```

## 연습문제: 별 3개, 표준 (lookup\_ins\_eq)
%%%
tag := "Redblack-lab209"
number := false
%%%

두 번째 등식을 검증하세요. 다만 `insert`가 아니라 `ins`에 대해 검증합니다. `t`가 `BST`라는 증거에 대한 귀납법으로 진행하세요. {ref "SearchTree"}[SearchTree]에서 본 일반 BST와 달리, 이 증명에서는 사전 조건 `BST` `t`가 꼭 필요하다는 점에 유의하세요.

힌트: 경우 분석 자동화는 필요 없습니다. 위에서 이미 증명한 `balance`와 `ins`에 관한 보조정리들을 활용하세요.

```coq (links := 18)
Lemma lookup_ins_eq: ∀ (V : Type) (d : V) (t : tree V) (k : key) (v : V),
    BST t →
    lookup d k (ins k v t) = v.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 3개, 표준 (lookup\_ins\_neq)
%%%
tag := "Redblack-lab210"
number := false
%%%

세 번째 등식을 검증하세요. 이번에도 `insert` 대신 `ins`에 대해 검증합니다. 두 번째 등식에 대한 힌트가 여기에도 똑같이 적용됩니다.

```coq (links := 19)
Theorem lookup_ins_neq: ∀ (V : Type) (d : V) (t : tree V) (k k' : key)
                          (v : V),
    BST t →
    k ≠ k' →
    lookup d k' (ins k v t) = lookup d k' t.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

두 번째와 세 번째 등식의 검증을 마무리하세요. 두 증명은 거의 똑같습니다. 귀납법은 필요 없습니다.

## 연습문제: 별 2개, 표준 (lookup\_insert)
%%%
tag := "Redblack-lab211"
number := false
%%%

```coq (links := 20)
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
```

이것으로 레드-블랙 트리에 대한 맵 등식의 검증을 마칩니다. 우리는 다음과 같은 주요 정리들을 증명했습니다.

```coq (links := 21)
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
```

이제 {ref "SearchTree"}[SearchTree]에서 전개한 `elements`에 관한 사실들을 모두 다시 증명하는 단계로 나아갈 수도 있습니다. 하지만 `elements`는 색에 신경 쓰지 않고 트리의 균형을 다시 잡지도 않으므로, 이 증명들은 그 장에서 간단히 복사해 붙여 넣고 조금만 고치면 될 것입니다. 재미없는 연습이 될 테니 여기서는 다루지 않겠습니다.

# 효율
%%%
tag := "Redblack-lab212"
file := "Efficiency"
number := false
%%%

레드-블랙 트리는 균형 잡힌 상태를 유지하므로 일반 탐색 트리보다 효율적입니다. `insert` 연산은 다음 _레드-블랙 불변식_이 성립하도록 보장합니다.

* 국소 불변식: 어떤 빨간 노드도 빨간 자식을 갖지 않습니다.

  * 전역 불변식: 루트에서 리프까지 가는 모든 경로에는 같은 수의 검은 노드가 있습니다.

이 두 불변식이 함께 있으면 어떤 리프도 다른 리프보다 두 배 넘게 깊지 않음이 보장됩니다. 이 성질을 여기서는 _대략 균형 잡힌_(approximately balanced) 성질이라고 부르겠습니다. 따라서 노드의 최대 깊이는 `2` `log` `N`이고, `insert`와 `lookup`의 실행 시간은 `O(log` `N)`입니다. 여기서 `N`은 트리의 노드 수입니다.

Coq에는 실행에 대한 형식적인 시간 비용 모델이 없으므로, 그 로그 실행 시간을 Coq에서 검증할 수는 없습니다. 하지만 트리가 대략 균형 잡혀 있음은 증명할 수 있습니다.

이 불변식들은 트리가 대략 균형 잡힌 상태로 유지되도록 보장합니다.

아래의 관계 `RB`는 레드-블랙 불변식을 형식화합니다. 명제 `RB` `t` `c` `n`은 `c`가 `t`의 부모의 색이고 `n`이 `t`가 가져야 할 검은 높이라고 할 때, `t`가 레드-블랙 불변식을 만족하면 성립합니다.

`t`에 부모가 없다면(즉, 그것이 트리 전체라면) `insert`가 그것을 검게 칠할 것이므로, (존재하지도 않는) 부모가 무슨 색이라고 치든 실제로는 상관이 없습니다. 빨간색이든 검은색이든 국소 불변식을 어길 수 없기 때문입니다.

`t`가 리프라면 마찬가지로 부모의 색은 상관이 없고, 검은 높이는 0이어야 합니다.

```coq (links := 22)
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
```

## 연습문제: 별 1개, 표준 (RB\_blacken\_parent)
%%%
tag := "Redblack-lab213"
number := false
%%%

부모를 검게 칠해도 레드-블랙 불변식이 보존됨을 증명하세요.

```coq (links := 23)
Lemma RB_blacken_parent : ∀ (V : Type) (t : tree V) (n : nat),
    RB t Red n → RB t Black n.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

관계 `NearlyRB`는 "이 트리는 레드-블랙 트리이다. 다만 비어 있지 않으며, 루트에서만은 빨간 노드 두 개가 연달아 나와도 된다"라는 뜻을 나타냅니다.

```coq (links := 24)
Inductive NearlyRB {V : Type} : tree V → nat → Prop :=
| NearlyRB_r : ∀ (l r : tree V) (k : key) (v : V) (n : nat),
    RB l Black n →
    RB r Black n →
    NearlyRB (T Red l k v r) n
| NearlyRB_b : ∀ (l r : tree V) (k : key) (v : V) (n : nat),
    RB l Black n →
    RB r Black n →
    NearlyRB (T Black l k v r) (S n).
```

## 연습문제: 별 4개, 표준 (ins\_RB)
%%%
tag := "Redblack-lab214"
number := false
%%%

`ins`가 부모의 색에 따라 레드-블랙 트리이거나 거의 레드-블랙 트리인 트리를 만들어 냄을 증명하세요.

증명은 `prove_RB` 택틱만 빼고 이미 완성되어 있습니다. 주어진 `admit`을 여러분이 직접 작성한 증명 자동화로 바꾸세요. `ins_not_E`와 `balance_lookup`에서와 비슷한 기법을 사용하세요. 즉, `bdestruct`, `destruct`, `inv`, `constructor` 같은 택틱과 앞에서 증명한 보조정리, 그리고 `auto`를 쓸 기회를 찾아내는 `repeat` `match` `goal`을 작성하세요.

```coq (links := 25)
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
```

따라서 `ins`는 부모의 색이 바뀌더라도 레드-블랙 트리를 입력으로 받으면 레드-블랙 트리를 만들어 냅니다.

```coq (links := 26)
Corollary ins_red : ∀ (V : Type) (t : tree V) (k : key) (v : V) (n : nat),
    RB t Red n → RB (ins k v t) Black n.
Proof.
  intros. apply ins_RB. assumption.
Qed.
```

## 연습문제: 별 1개, 표준 (RB\_blacken\_root)
%%%
tag := "Redblack-lab215"
number := false
%%%

(가상의 부모가 검은색인) 부분 트리의 루트를 검게 칠해도 레드-블랙 불변식이 보존됨을 증명하세요. 다만 부분 트리의 검은 높이는 달라질 수 있습니다(그리고 부모의 색은 빨간색이 되어야 할 것입니다).

```coq (links := 27)
Lemma RB_blacken_root : ∀ (V : Type) (t : tree V) (n : nat),
    RB t Black n →
    ∃ (n' : nat), RB (make_black t) Red n'.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 1개, 표준 (insert\_RB)
%%%
tag := "Redblack-lab216"
number := false
%%%

`insert`가 레드-블랙 트리를 입력으로 받으면 레드-블랙 트리를 만들어 냄을 증명하세요. 이미 증명한 보조정리만으로 증명할 수 있습니다.

```coq (links := 28)
Lemma insert_RB : ∀ (V : Type) (t : tree V) (k : key) (v : V) (n : nat),
    RB t Red n →
    ∃ (n' : nat), RB (insert k v t) Red n'.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 4개, 고급 (redblack\_bound)
%%%
tag := "Redblack-lab217"
number := false
%%%

레드-블랙 트리가 대략 균형 잡혀 있음을 확인하기 위해, 레드-블랙 트리의 높이(즉, 최대 깊이)와 최소 깊이를 계산하는 함수를 정의하고, 높이가 최소 깊이의 두 배에 1을 더한 값 이하임을 증명하세요. 힌트는 다음과 같습니다.

* 표준 라이브러리에는 `nat`에 대한 `min` 함수와 `max` 함수가 있습니다.

* `RB`는 루트가 `Black`일 것을 요구하지 않는다는 점에 유의하세요.

* 보조 보조정리 두 개를 증명하세요. 하나는 경로에 있는 검은 노드 수의 상한에 관한 것이고, 다른 하나는 하한에 관한 것입니다. 이 보조정리들을 조합해 주 정리를 증명하세요.

* 모든 증명은 꽤 짧게 쓸 수 있습니다. 어려운 점은 도움이 되는 보조정리를 고안해 내는 것입니다.

```coq (links := 29)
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
```

# 추출한 코드의 성능
%%%
tag := "Redblack-lab218"
file := "Performance-of-Extracted-Code"
number := false
%%%

레드-블랙 트리 구현을 추출할 수 있습니다.

```coq
Extraction "redblack.ml" empty_tree insert lookup elements.
```

다음 명령으로 OCaml 톱레벨에서 실행해 보세요.

```
    #use "redblack.ml";;
    #use "test_searchtree.ml";;
```

2.9 GHz Intel Core i9를 탑재한 최신 컴퓨터에서는 다음이 출력됩니다.

```
    Insert and lookup 1000000 random integers in 0.860663 seconds.
    Insert and lookup 20000 random integers in 0.007908 seconds.
    Insert and lookup 20000 consecutive integers in 0.004668 seconds.
```

이 실행은 바이트코드 인터프리터를 사용한 것입니다. 네이티브 컴파일러를 쓰면 성능이 더 좋아집니다.

```
      $ ocamlopt -c redblack.mli redblack.ml
      $ ocamlopt redblack.cmx -open Redblack test_searchtree.ml -o test_redblack
      $ ./test_redblack
```

같은 컴퓨터에서 다음이 출력됩니다.

```
    Insert and lookup 1000000 random integers in 0.475669 seconds.
    Insert and lookup 20000 random integers in 0.00312 seconds.
    Insert and lookup 20000 consecutive integers in 0.001183 seconds.
```

위의 (그리고 {ref "Extract"}[Extract]의) 벤치마크 측정 결과는 다음을 보여 줍니다.

* 무작위 삽입에서는 레드-블랙 트리가 일반 BST와 거의 같습니다.

* 연속된 값을 삽입할 때는 레드-블랙 트리가 일반 BST보다 _훨씬_ 빠릅니다.

* 레드-블랙 트리는 연속 삽입에서도 무작위 삽입에서와 거의 같은 속도를 냅니다.

```coq
(* 2026-08-24 09:43 *)
```

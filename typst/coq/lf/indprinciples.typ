// IndPrinciples: 귀납 원리: 이 판의 몫. 본문은 /common/lf/indprinciples.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/lf/indprinciples.typ": indprinciples
#show: chapter
#let linked = link-table(read("indprinciples.links.tsv"))

#let ids = (
  "IndPrinciples": <lf-IndPrinciples>,
  "기초": <lf-IndPrinciples-lab352>,
  "다형성": <lf-IndPrinciples-lab357>,
  "귀납 가설": <lf-IndPrinciples-lab362>,
  "induction 택틱 더 알아보기": <lf-IndPrinciples-lab363>,
  "명제에 대한 귀납 원리": <lf-IndPrinciples-lab365>,
  "명제에 대한 귀납 원리의 또 다른 형태 (선택 사항)": <lf-IndPrinciples-lab366>,
  "귀납법에 의한 형식적 증명과 비형식적 증명": <lf-IndPrinciples-lab367>,
  "귀납적으로 정의된 집합에 대한 귀납법": <lf-IndPrinciples-lab368>,
  "귀납적으로 정의된 명제에 대한 귀납법": <lf-IndPrinciples-lab369>,
  "귀납법을 위한 명시적 증명 객체": <lf-IndPrinciples-lab370>,
  "Induction": <lf-Induction>,
  "IndProp": <lf-IndProp>,
)

#let parts = (
  // IndPrinciples
  "IndPrinciples 1": [
새로운 `Inductive` 데이터 타입을 선언할 때마다 Rocq는 그 타입에 대한 _귀납 원리_를 자동으로 만들어 냅니다. 이 귀납 원리는 다른 정리와 다를 바 없는 정리입니다. `t`가 귀납적으로 정의되어 있다면 그에 대응하는 귀납 원리의 이름은 `t_ind`입니다.
],
  // 기초
  "기초 1": linked(1)[```coq
Check nat_ind :
  ∀ P : nat → Prop,
    P 0 →
    (∀ n : nat, P n → P (S n)) →
    ∀ n : nat, P n.
```],
  "기초 2": [
말로 풀어 보면 이렇습니다. `P`가 자연수의 성질이라고 합시다(즉, 모든 `n`에 대해 `P` `n`이 `Prop`입니다). 모든 `n`에 대해 `P` `n`이 성립함을 보이려면 다음을 보이는 것으로 충분합니다.

- `0`에 대해 `P`가 성립한다.
- 임의의 `n`에 대해, `n`에 대해 `P`가 성립하면 `S` `n`에 대해서도 `P`가 성립한다.
],
  "mul_0_r'": linked(2)[```coq
Theorem mul_0_r' : ∀ n:nat,
  n × 0 = 0.
Proof.
  apply nat_ind.
  - (* n = O *) reflexivity.
  - (* n = S n' *) simpl. intros n' IHn'. rewrite → IHn'.
    reflexivity. Qed.
```],
  "기초 3": [
첫째, 증명의 귀납 단계(`S` 경우)에서 `induction`이 자동으로 해 주던 약간의 뒷정리(`intros`)를 손으로 직접 해야 합니다.
],
  "기초 4": [
둘째, `nat_ind`를 적용하기 전에 `n`을 문맥으로 도입하지 않습니다. `nat_ind`의 결론은 양화된 식이고, `apply`는 이 결론이 양화사까지 포함해 목표의 모양과 정확히 일치해야 하기 때문입니다. 반면 `induction` 택틱은 문맥에 있는 변수로도, 목표 안의 양화된 변수로도 동작합니다.
],
  "기초 5": [
셋째, `apply`를 쓸 때는 귀납 원리의 이름을 손으로 적어 줘야 했지만, `induction`은 그것을 스스로 알아냅니다.
],
  "연습문제 plus_one_r'": body => [
=== 연습문제: 별 2개, 표준 (plus\_one\_r') <lf-IndPrinciples-lab353>

#body
],
  "plus_one_r'": linked(3)[```coq
Theorem plus_one_r' : ∀ n:nat,
  n + 1 = S n.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "기초 6": [
이렇게 만들어진 원리들은 비슷한 패턴을 따릅니다. 생성자 `c₁` \... `cn`을 가진 타입 `t`를 정의하면, Rocq는 다음과 같은 모양의 정리를 만들어 냅니다.
],
  "기초 7": ```coq
t_ind : ∀ P : t → Prop,
          ... case for c₁ ... →
          ... case for c₂ ... → ...
          ... case for cn ... →
          ∀ n : t, P n
```,
  "time": linked(4)[```coq
Inductive time : Type :=
  | day
  | night.

Check time_ind :
  ∀ P : time → Prop,
    P day →
    P night →
    ∀ t : time, P t.
```],
  "연습문제 rgb": body => [
=== 연습문제: 별 1개, 표준, 선택 (rgb) <lf-IndPrinciples-lab354>

#body
],
  "rgb": linked(5)[```coq
Inductive rgb : Type :=
  | red
  | green
  | blue.
Check rgb_ind.
☐
```],
  "natlist": linked(6)[```coq
Inductive natlist : Type :=
  | nnil
  | ncons (n : nat) (l : natlist).

Check natlist_ind :
  ∀ P : natlist → Prop,
    P nnil  →
    (∀ (n : nat) (l : natlist),
        P l → P (ncons n l)) →
    ∀ l : natlist, P l.
```],
  "기초 8": ```coq
"P holds of c"
```,
  "기초 9": ```coq
"For all x₁:a₁ ... xn:an,
    if [P] holds of each of the arguments of type [t],
    then [P] holds of [c x₁ ... xn]"
```,
  "기초 10": [
하지만 이것은 살짝 지나치게 단순화한 설명입니다. 실제로는 타입이 `t`인 인자 `x`에 대해 `P`가 성립한다는 가정이 `x`의 양화 바로 뒤에 나옵니다.
],
  "natlist'": linked(7)[```coq
Inductive natlist' : Type :=
  | nnil'
  | nsnoc (l : natlist') (n : nat).
```],
  "기초 11": [
이제 `nsnoc`에 대한 귀납 원리의 경우는 앞에서 본 `ncons`의 경우와 조금 다릅니다.
],
  "기초 12": linked(8)[```coq
Check natlist'_ind :
  ∀ P : natlist' → Prop,
    P nnil' →
    (∀ l : natlist', P l → ∀ n : nat, P (nsnoc l n)) →
    ∀ n : natlist', P n.
```],
  "연습문제 booltree_ind": body => [
=== 연습문제: 별 2개, 표준 (booltree\_ind) <lf-IndPrinciples-lab355>

#body
],
  "booltree": linked(9)[```coq
Inductive booltree : Type :=
  | bt_empty
  | bt_leaf (b : bool)
  | bt_branch (b : bool) (t₁ t₂ : booltree).
```],
  "booltree_property_type": linked(10)[```coq
Definition booltree_property_type : Type := booltree → Prop.

Definition base_case (P : booltree_property_type) : Prop
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Definition leaf_case (P : booltree_property_type) : Prop
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Definition branch_case (P : booltree_property_type) : Prop
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Definition booltree_ind_type :=
  ∀ (P : booltree_property_type),
    base_case P →
    leaf_case P →
    branch_case P →
    ∀ (b : booltree), P b.
```],
  "기초 13": [
이제 다음 정리를 증명해서 답이 맞는지 확인하세요. 답이 맞다면 택틱 하나, 곧 `exact` `booltree_ind`만으로 증명을 끝낼 수 있습니다. 자동으로 만들어진 귀납 원리 `booltree_ind`가 방금 여러분이 정의한 것과 같은 타입을 가지기 때문에 이렇게 할 수 있습니다.
],
  "booltree_ind_type_correct": linked(11)[```coq
Theorem booltree_ind_type_correct : booltree_ind_type.
Proof. (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 toy_ind": body => [
=== 연습문제: 별 2개, 표준 (toy\_ind) <lf-IndPrinciples-lab356>

#body
],
  "기초 14": ```coq
∀ P : Toy → Prop,
  (∀ b : bool, P (con1 b)) →
  (∀ (n : nat) (t : Toy), P t → P (con2 n t)) →
  ∀ t : Toy, P t
```,
  "Toy": linked(12)[```coq
Inductive Toy : Type :=
  (* 여기를 채우세요 *)
.
```],
  "기초 15": [
다음 정리를 증명해서 여러분의 정의가 올바름을 보이세요. `f`와 `g`를 여러분이 만든 두 생성자로 인스턴스화한 다음, 곧바로 `exact` `Toy_ind`로 증명을 끝낼 수 있어야 합니다. 앞의 연습문제와 마찬가지로, 자동으로 만들어진 귀납 원리 `Toy_ind`가 같은 타입을 가지기 때문에 이렇게 할 수 있습니다.
],
  "Toy_correct": linked(13)[```coq
Theorem Toy_correct : ∃ f g,
  ∀ P : Toy → Prop,
    (∀ b : bool, P (f b)) →
    (∀ (n : nat) (t : Toy), P t → P (g n t)) →
    ∀ t : Toy, P t.
Proof. (* 여기를 채우세요 *) Admitted.
☐
```],
  // 다형성
  "list": ```coq
Inductive list (X:Type) : Type :=
  | nil : list X
  | cons : X → list X → list X.
```,
  "다형성 1": ```coq
list_ind :
  ∀ (X : Type) (P : list X → Prop),
     P [] →
     (∀ (x : X) (l : list X), P l → P (x :: l)) →
     ∀ l : list X, P l
```,
  "연습문제 tree": body => [
=== 연습문제: 별 1개, 표준, 선택 (tree) <lf-IndPrinciples-lab358>

#body
],
  "tree": linked(14)[```coq
Inductive tree (X:Type) : Type :=
  | leaf (x : X)
  | node (t₁ t₂ : tree X).
Check tree_ind.
☐
```],
  "연습문제 mytype": body => [
=== 연습문제: 별 1개, 표준, 선택 (mytype) <lf-IndPrinciples-lab359>

#body

☐
],
  "다형성 2": ```coq
mytype_ind :
  ∀ (X : Type) (P : mytype X → Prop),
      (∀ x : X, P (constr1 X x)) →
      (∀ n : nat, P (constr2 X n)) →
      (∀ m : mytype X, P m →
         ∀ n : nat, P (constr3 X m n)) →
      ∀ m : mytype X, P m
```,
  "연습문제 foo": body => [
=== 연습문제: 별 1개, 표준, 선택 (foo) <lf-IndPrinciples-lab360>

#body

☐
],
  "다형성 3": ```coq
foo_ind :
  ∀ (X Y : Type) (P : foo X Y → Prop),
       (∀ x : X, P (bar X Y x)) →
       (∀ y : Y, P (baz X Y y)) →
       (∀ f₁ : nat → foo X Y,
         (∀ n : nat, P (f₁ n)) → P (quux X Y f₁)) →
       ∀ f₂ : foo X Y, P f₂
```,
  "연습문제 foo'": body => [
=== 연습문제: 별 1개, 표준, 선택 (foo') <lf-IndPrinciples-lab361>

#body

☐
],
  "foo'": linked(15)[```coq
Inductive foo' (X:Type) : Type :=
  | C₁ (l : list X) (f : foo' X)
  | C₂.
```],
  "다형성 4": ```coq
foo'_ind :
   ∀ (X : Type) (P : foo' X → Prop),
         (∀ (l : list X) (f : foo' X),
               _______________________ →
               _______________________   ) →
        ___________________________________________ →
        ∀ f : foo' X, ________________________
```,
  // 귀납 가설
  "귀납 가설 1": ```coq
∀ P : nat → Prop,
     P 0  →
     (∀ n : nat, P n → P (S n))  →
     ∀ n : nat, P n
```,
  "P_m0r": linked(16)[```coq
Definition P_m0r (n:nat) : Prop :=
  n × 0 = 0.
```],
  "P_m0r'": linked(17)[```coq
Definition P_m0r' : nat → Prop :=
  fun n ⇒ n × 0 = 0.
```],
  "mul_0_r''": linked(18)[```coq
Theorem mul_0_r'' : ∀ n:nat,
  P_m0r n.
Proof.
  apply nat_ind.
  - (* n = O *) reflexivity.
  - (* n = S n' *)
    (* 이 시점의 증명 상태를 눈여겨보세요! *)
    intros n IHn.
    unfold P_m0r in IHn. unfold P_m0r. simpl. apply IHn. Qed.
```],
  "귀납 가설 2": [
이렇게 이름을 따로 붙이는 단계는 평소 증명에서 하는 일은 아니지만, 한두 가지 예에서 명시적으로 해 보면 귀납 가설이 정확히 무엇인지 볼 수 있어서 유용합니다. `∀` `n,` `P_m0r` `n`을 `n`에 대한 귀납법으로(`induction`을 쓰든 `apply` `nat_ind`를 쓰든) 증명하면, 첫 번째 하위 목표에서는 `P_m0r` `0`("0에 대해 `P`가 성립한다")을 증명해야 하고, 두 번째 하위 목표에서는 `∀` `n',` `P_m0r` `n'` `→` `P_m0r` `(S` `n')`(즉, "`n'`에 대해 `P`가 성립하면 `S` `n'`에 대해서도 성립한다", 더 멋지게 말하면 "`P`는 `S`에 의해 보존된다")를 증명해야 합니다. _귀납 가설_은 바로 이 뒤쪽 함의의 전제, 즉 `n'`에 대해 `P`가 성립한다는 가정이며, `S` `n'`에 대해 `P`가 성립함을 증명할 때 이 가정을 쓸 수 있습니다.
],
  // induction 택틱 더 알아보기
  "add_assoc'": linked(19)[```coq
Theorem add_assoc' : ∀ n m p : nat,
  n + (m + p) = (n + m) + p.
Proof.
  (* ...먼저 세 변수를 모두 문맥으로 도입합니다.
     이는 "임의의 n, m,
     p를 생각해 보자..."라고 말하는 것과 같습니다. *)
  intros n m p.
  (* ...이제 induction 택틱을 써서 _모든_ n에 대해
     P n(즉, n + (m + p) = (n + m) + p)을 증명하고,
     따라서 지금 문맥에 있는 특정한 n에 대해서도
     증명합니다. *)
  induction n as [| n'].
  - (* n = O *) reflexivity.
  - (* n = S n' *)
    simpl. rewrite → IHn'. reflexivity. Qed.
```],
  "induction 택틱 더 알아보기 1": [
목표 안에서 양화된 변수에 `induction`을 적용해도 됩니다.
],
  "add_comm'": linked(20)[```coq
Theorem add_comm' : ∀ n m : nat,
  n + m = m + n.
Proof.
  induction n as [| n'].
  - (* n = O *) intros m. rewrite → add_0_r. reflexivity.
  - (* n = S n' *) intros m. simpl. rewrite → IHn'.
    rewrite <- plus_n_Sm. reflexivity. Qed.
```],
  "induction 택틱 더 알아보기 2": [
목표에서 다른 양화사들 _뒤에_ 양화된 변수에 대해 `induction`을 하면, `induction` 택틱은 그 양화사들이 속박하는 변수들을 자동으로 문맥에 도입합니다.
],
  "add_comm''": linked(21)[```coq
Theorem add_comm'' : ∀ n m : nat,
  n + m = m + n.
Proof.
  (* 이번에는 n 대신 m에 대해 귀납법을 써 봅시다... *)
  induction m as [| m']. (* n은 이미 문맥에 도입되어 있습니다 *)
  - (* m = O *) simpl. rewrite → add_0_r. reflexivity.
  - (* m = S m' *) simpl. rewrite <- IHm'.
    rewrite <- plus_n_Sm. reflexivity. Qed.
```],
  "연습문제 plus_explicit_prop": body => [
=== 연습문제: 별 1개, 표준, 선택 (plus\_explicit\_prop) <lf-IndPrinciples-lab364>

#body
],
  "induction 택틱 더 알아보기 3": ```coq
(* 여기를 채우세요 *)
☐
```,
  // 명제에 대한 귀납 원리
  "ev": linked(22)[```coq
Print ev.

(* ===>

  Inductive ev : nat -> Prop :=
  | ev_0 : ev 0
  | ev_SS : forall n : nat, ev n -> ev (S (S n)))

*)

Check ev_ind :
  ∀ P : nat → Prop,
    P 0 →
    (∀ n : nat, ev n → P n → P (S (S n))) →
    ∀ n : nat, ev n → P n.
```],
  "명제에 대한 귀납 원리 1": [
`ev_ind`를 말로 풀어 보면 이렇습니다. `P`가 자연수의 성질이라고 합시다. `n`이 짝수일 때마다 `P` `n`이 성립함을 보이려면 다음을 보이는 것으로 충분합니다.

- `0`에 대해 `P`가 성립한다.
- 임의의 `n`에 대해, `n`이 짝수이고 `n`에 대해 `P`가 성립하면 `S` `(S` `n)`에 대해서도 `P`가 성립한다.
],
  "ev'": linked(23)[```coq
Inductive ev' : nat → Prop :=
  | ev'_0 : ev' 0
  | ev'_2 : ev' 2
  | ev'_sum n m (Hn : ev' n) (Hm : ev' m) : ev' (n + m).

Theorem ev_ev' : ∀ n, ev n → ev' n.
Proof.
  apply ev_ind.
  - (* ev_0 *)
    apply ev'_0.
  - (* ev_SS *)
    intros m Hm IH.
    apply (ev'_sum 2 m).
    + apply ev'_2.
    + apply IH.
Qed.
```],
  "명제에 대한 귀납 원리 2": [
`Inductive` 정의를 정확히 어떤 형태로 쓰느냐에 따라 Rocq가 만들어 내는 귀납 원리가 달라질 수 있습니다.
],
  "le₁": linked(24)[```coq
Inductive le₁ : nat → nat → Prop :=
  | le1_n : ∀ n, le₁ n n
  | le1_S : ∀ n m, (le₁ n m) → (le₁ n (S m)).

Notation "m <=1 n" := (le₁ m n) (at level 70).
```],
  "le₂": linked(25)[```coq
Inductive le₂ (n:nat) : nat → Prop :=
  | le2_n : le₂ n n
  | le2_S m (H : le₂ n m) : le₂ n (S m).

Notation "m <=2 n" := (le₂ m n) (at level 70).
```],
  "명제에 대한 귀납 원리 3": linked(26)[```coq
Check le1_ind :
  ∀ P : nat → nat → Prop,
    (∀ n : nat, P n n) →
    (∀ n m : nat, n <=1 m → P n m → P n (S m)) →
    ∀ n n₀ : nat, n <=1 n₀ → P n n₀.

Check le2_ind :
  ∀ (n : nat) (P : nat → Prop),
    P n →
    (∀ m : nat, n <=2 m → P m → P (S m)) →
    ∀ n₀ : nat, n <=2 n₀ → P n₀.
```],
  // 명제에 대한 귀납 원리의 또 다른 형태 (선택 사항)
  "명제에 대한 귀납 원리의 또 다른 형태 (선택 사항) 1": [
Rocq가 `ev`에 대해 만들어 낸 귀납 원리는 자연수 `n`에 대해 매개변수화되어 있었습니다. 여기에 더해 `n`이 짝수라는 증거에 대해서도 매개변수화될 수 있었는데, 그랬다면 다음과 같은 귀납 원리가 나왔을 것입니다.
],
  "명제에 대한 귀납 원리의 또 다른 형태 (선택 사항) 2": ```coq
∀ P : (∀ n : nat, ev'' n → Prop),
  P O ev_0 →
  (∀ (m : nat) (E : ev'' m),
    P m E → P (S (S m)) (ev_SS m E)) →
  ∀ (n : nat) (E : ev'' n), P n E
```,
  "명제에 대한 귀납 원리의 또 다른 형태 (선택 사항) 3": [
이는 우리가 보통 필요로 하거나 원하는 것보다 지나치게 유연합니다. 이 원리는 짝수라는 _증거_의 성질이 들어간 논리적 단언을 증명하는 방법을 제공하지만, 우리가 정말로 관심을 두는 것은 짝수인 _수_의 성질을 증명하는 일입니다. 우리가 관심 있는 것은 증거에 대한 단언이 아니라 수에 대한 단언입니다. 그러므로 `n`에 대해서만 매개변수화된 명제 `P`를 증명하는 귀납 원리, 그리고 그 결론이 모든 짝수 `n`에 대해 `P`를 확립하는 귀납 원리가 있으면 더 편리할 것입니다.
],
  "명제에 대한 귀납 원리의 또 다른 형태 (선택 사항) 4": ```coq
∀ P : nat → Prop,
  ... →
∀ n : nat,
  even n → P n
```,
  "명제에 대한 귀납 원리의 또 다른 형태 (선택 사항) 5": [
그래서 Rocq는 실제로 앞에서 본 귀납 원리 `ev_ind`를 만들어 냅니다.
],
  // 귀납법에 의한 형식적 증명과 비형식적 증명
  // 귀납적으로 정의된 집합에 대한 귀납법
  "귀납적으로 정의된 집합에 대한 귀납법 1": [_정리_: 모든 집합 `X`, 리스트 `l` `:` `list` `X`, 수 `n`에 대해, `length` `l` `=` `n`이면 `index` `(S` `n)` `l` `=` `None`입니다.],
  "귀납적으로 정의된 집합에 대한 귀납법 2": [_증명_: `l`에 대한 귀납법으로 증명합니다.],
  "귀납적으로 정의된 집합에 대한 귀납법 3": [`l` `=` `[]`라고 합시다. 모든 수 `n`에 대해, `length` `[]` `=` `n`이면 `index` `(S` `n)` `[]` `=` `None`임을 보여야 합니다.],
  "귀납적으로 정의된 집합에 대한 귀납법 4": [이는 `index`의 정의로부터 곧바로 나옵니다.],
  "귀납적으로 정의된 집합에 대한 귀납법 5": [어떤 `x`와 `l'`에 대해 `l` `=` `x` `::` `l'`이라고 합시다. 여기서 임의의 수 `n'`에 대해 `length` `l'` `=` `n'`이면 `index` `(S` `n')` `l'` `=` `None`입니다. 모든 `n`에 대해, `length` `(x::l')` `=` `n`이면 `index` `(S` `n)` `(x::l')` `=` `None`임을 보여야 합니다.],
  "귀납적으로 정의된 집합에 대한 귀납법 6": [`n`을 `length` `l` `=` `n`인 수라고 합시다.],
  "귀납적으로 정의된 집합에 대한 귀납법 7": ```coq
length l = length (x::l') = S (length l'),
```,
  "귀납적으로 정의된 집합에 대한 귀납법 8": ```coq
index (S (length l')) l' = None.
```,
  // 귀납적으로 정의된 명제에 대한 귀납법
  // 귀납법을 위한 명시적 증명 객체
  "귀납법을 위한 명시적 증명 객체 1": [
`nat`의 Inductive 선언으로부터 Rocq가 자동으로 만들어 주는 자연수에 대한 귀납 원리를 다시 떠올려 봅시다.
],
  "귀납법을 위한 명시적 증명 객체 2": linked(27)[```coq
Check nat_ind :
  ∀ P : nat → Prop,
    P 0 →
    (∀ n : nat, P n → P (S n)) →
    ∀ n : nat, P n.
```],
  "귀납법을 위한 명시적 증명 객체 3": [
이 귀납 보조정리에 마법 같은 것은 전혀 없습니다. 그저 증명이 필요한 또 하나의 Rocq 보조정리일 뿐입니다. Rocq는 그 증명도 자동으로 만들어 냅니다\...
],
  "귀납법을 위한 명시적 증명 객체 4": ```coq
Print nat_ind.
```,
  "귀납법을 위한 명시적 증명 객체 5": [
이를 다음과 같이 더 깔끔하게 다시 쓸 수 있습니다.
],
  "build_proof": linked(28)[```coq
Fixpoint build_proof
         (P : nat → Prop)
         (evPO : P 0)
         (evPS : ∀ n : nat, P n → P (S n))
         (n : nat) : P n :=
  match n with
  | 0 ⇒ evPO
  | S k ⇒ evPS k (build_proof P evPO evPS k)
  end.

Definition nat_ind_tidy := build_proof.
```],
  "귀납법을 위한 명시적 증명 객체 6": [
`build_proof`는 다음과 같이 읽을 수 있습니다. 0에 대해 `P`가 성립한다는 증거 `evPO`와 `∀` `n:nat,` `P` `n` `→` `P` `(S` `n)`이라는 증거 `evPS`가 있다고 합시다. 그러면 `n`에 대해 패턴 매칭을 하는 재귀 함수 `build_proof`를 써서 임의의 nat `n`에 대해 `P`가 성립함을 증명할 수 있습니다.

- `n`이 0이면 `build_proof`는 `P` `n`이 성립함을 보이기 위해 `evPO`를 반환합니다.
- `n`이 `S` `k`이면 `build_proof`는 `k`에 대해 자기 자신을 재귀적으로 적용해 `P` `k`가 성립한다는 증거를 얻습니다. 그런 다음 그 증거에 `evPS`를 적용해 `P` `(S` `n)`이 성립함을 보입니다.
],
  "귀납법을 위한 명시적 증명 객체 7": [
Rocq가 만들어 내는 실제 `nat_ind`는 `Fixpoint` 대신 `fix`로 정의한 재귀 함수 `F`를 사용합니다.
],
  "귀납법을 위한 명시적 증명 객체 8": [
평소의 `induction` 택틱의 변형인 `induction` `...` `using` `...`을 쓰면 자동으로 만들어진 귀납 원리 대신 우리가 직접 작성한 귀납 원리를 사용할 수 있습니다.
],
  "mul_0_r'''": linked(29)[```coq
Theorem mul_0_r''' : ∀ n:nat,
  n × 0 = 0.
Proof.
  induction n as [ | n' IHn'] using nat_ind_tidy.
  - reflexivity.
  - simpl. rewrite → IHn'. reflexivity.
Qed.
```],
  "귀납법을 위한 명시적 증명 객체 9": [
`nat_ind`를 증명하는 이 방식을 응용하면 _비표준적인_ 귀납 원리를 증명하는 데도 도움을 받을 수 있습니다. 동기를 부여하는 예로, #link(<lf-IndProp>)[IndProp]에서 정의한 술어 `ev`와 #link(<lf-Basics>)[Basics]에서 정의한 함수 `even`을 직접 연결하는 다음 보조정리를 증명하고 싶다고 해 봅시다.
],
  "even_ev": linked(30)[```coq
Lemma even_ev : ∀ n: nat, even n = true → ev n.
Proof.
  induction n; intros.
  - apply ev_0.
  - destruct n.
    + simpl in H. inversion H.
    + simpl in H.
      apply ev_SS.
Abort.
```],
  "귀납법을 위한 명시적 증명 객체 10": [
`n`에 대한 표준적인 귀납법으로 이를 증명하려고 하면 `S` `(S` `n)` 경우에서 실패합니다. 귀납 가설이 `S` `n`에 대해서만 무언가를 알려 주는데, 그것은 쓸모가 없기 때문입니다. 이 문제를 우회하는 방법은 여러 가지가 있습니다. 예를 들어 `n`에 대한 평범한 귀납법으로도 이를 증명할 _수는 있습니다_(직접 해 보세요!).
],
  "귀납법을 위한 명시적 증명 객체 11": [
`Lemma` `even_ev'` `:` `∀` `n` `:` `nat,` `(even` `n` `=` `true` `→` `ev` `n)` `∧` `(even` `(S` `n)` `=` `true` `→` `ev` `(S` `n))`.
],
  "nat_ind2": linked(31)[```coq
Definition nat_ind2 :
  ∀ (P : nat → Prop),
  P 0 →
  P 1 →
  (∀ n : nat, P n → P (S(S n))) →
  ∀ n : nat , P n :=
    fun P ⇒ fun P₀ ⇒ fun P₁ ⇒ fun PSS ⇒
      fix f (n:nat) := match n with
                         0 ⇒ P₀
                       | 1 ⇒ P₁
                       | S (S n') ⇒ PSS n' (f n')
                       end.
```],
  "귀납법을 위한 명시적 증명 객체 12": linked(32)[```coq
Lemma even_ev : ∀ n, even n = true → ev n.
Proof.
  intros.
  induction n as [ | |n'] using nat_ind2.
  - apply ev_0.
  - simpl in H.
    inversion H.
  - simpl in H.
    apply ev_SS.
    apply IHn'.
    apply H.
Qed.
```],
  "연습문제 t_tree": body => [
=== 연습문제: 별 4개, 표준 (t\_tree) <lf-IndPrinciples-lab371>

#body
],
  "t_tree": linked(33)[```coq
Notation "( x , y , .. , z )" := (pair .. (pair x y) .. z) : core_scope.

Inductive t_tree (X : Type) : Type :=
| t_leaf
| t_branch : (t_tree X × X × t_tree X) → t_tree X.

Arguments t_leaf {X}.
Arguments t_branch {X}.
```],
  "귀납법을 위한 명시적 증명 객체 13": [
안타깝게도 자동으로 만들어진 귀납 원리는 우리에게 필요한 만큼 강하지 않습니다. 하위 트리에 대한 귀납 가설을 도입해 주지 않습니다.
],
  "귀납법을 위한 명시적 증명 객체 14": linked(34)[```coq
Check t_tree_ind.
```],
  "reflect": linked(35)[```coq
Fixpoint reflect {X : Type} (t : t_tree X) : t_tree X :=
  match t with
  | t_leaf ⇒ t_leaf
  | t_branch (l, v, r) ⇒ t_branch (reflect r, v, reflect l)
  end.

Theorem reflect_involution : ∀ (X : Type) (t : t_tree X),
    reflect (reflect t) = t.
Proof.
  intros X t. induction t.
  - reflexivity.
  - destruct p as [[l v] r]. simpl. Abort.
```],
  "귀납법을 위한 명시적 증명 객체 15": [
`l`이나 `r`에 대한 귀납 가설이 없으므로 증명이 막힙니다. 따라서 우리만의 귀납 원리를 정의하고, 그것을 써서 증명을 완성해야 합니다.
],
  "better_t_tree_ind_type": linked(36)[```coq
Definition better_t_tree_ind_type : Prop
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
```],
  "better_t_tree_ind": linked(37)[```coq
Definition better_t_tree_ind : better_t_tree_ind_type
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
```],
  "귀납법을 위한 명시적 증명 객체 16": [
마지막으로 정리를 증명하세요. `induction...using`이 "Cannot recognize an induction scheme"이라는 오류를 내더라도 걱정하지 마세요. `induction` 택틱은 넘겨받는 정리의 모양에 까다롭지만, 그 모양의 무엇이 잘못되었는지 디버깅할 만한 정보는 별로 주지 않습니다. 이 파일의 처음에서 보았듯이 대신 `apply`를 쓸 수 있습니다.
],
  "reflect_involution": linked(38)[```coq
Theorem reflect_involution : ∀ (X : Type) (t : t_tree X),
    reflect (reflect t) = t.
Proof. (* 여기를 채우세요 *) Admitted.
☐
```],
  "귀납법을 위한 명시적 증명 객체 17": ```coq
(* 2026-08-24 10:03 *)
```,
)

#indprinciples(..side(ids, parts))

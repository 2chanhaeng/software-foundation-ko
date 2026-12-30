// IndProp: 귀납적으로 정의된 명제: 이 판의 몫. 본문은 /common/lf/indprop.typ에 있고, 이 파일은 이 판의 레이블(ids),
// 이 판만의 블록(parts)을 줍니다 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/lf/indprop.typ": indprop
#show: chapter
#let linked = link-table(read("indprop.links.tsv"))

#let ids = (
  "IndProp": <lf-IndProp>,
  "귀납적으로 정의된 명제": <lf-IndProp-lab237>,
  "예: 콜라츠 추측": <lf-IndProp-lab238>,
  "예: 수를 비교하는 이항 관계": <lf-IndProp-lab239>,
  "예: 추이 폐포": <lf-IndProp-lab240>,
  "예: 반사 추이 폐포": <lf-IndProp-lab241>,
  "예: 순열": <lf-IndProp-lab243>,
  "예: 짝수 (또다시)": <lf-IndProp-lab245>,
  "순열의 증거 구성하기": <lf-IndProp-lab247>,
  "증명에서 증거 사용하기": <lf-IndProp-lab249>,
  "증거 분해와 역전": <lf-IndProp-lab250>,
  "증거에 대한 귀납법": <lf-IndProp-lab254>,
  "여러 개의 귀납 가설": <lf-IndProp-lab258>,
  "귀납적 관계 연습하기": <lf-IndProp-lab263>,
  "추가 연습문제": <lf-IndProp-lab294>,
  "Logic": <lf-Logic>,
  "Basics": <lf-Basics>,
  "Induction": <lf-Induction>,
)

#let parts = (
  // IndProp
  "IndProp 1": linked(1)[```coq
Set Warnings "-notation-overridden".
From LF Require Export Logic.
```],
  // 예: 콜라츠 추측
  "div2": [
진술 자체는 꽤 간단합니다. 먼저 수에 대한 함수 `csf`를 다음과 같이 정의합니다(`csf`는 "Collatz step function", 즉 콜라츠 단계 함수의 줄임말입니다).

#linked(2)[```coq
Fixpoint div2 (n : nat) : nat :=
  match n with
    0 ⇒ 0
  | 1 ⇒ 0
  | S (S n) ⇒ S (div2 n)
  end.

Definition csf (n : nat) : nat :=
  if even n then div2 n
  else (3 × n) + 1.
```]
],
  "reaches1In": [
이 질문을 Rocq로 형식화하려면, 이런 수열이 `1`에 도달하기까지 걸리는 전체 단계 수를 계산하는 재귀 _함수_를 정의해 보려 할 수도 있습니다.

#linked(3)[```coq
Fail Fixpoint reaches1_in (n : nat) : nat :=
  if n =? 1 then 0
  else 1 + reaches1_in (csf n).
```]

이 정의는 일반적인 프로그래밍 언어로는 얼마든지 쓸 수 있습니다. 하지만 Rocq의 종료 검사기는 이 정의를 거부합니다. 재귀 호출의 인자인 `csf` `n`이 `n`보다 "명백히 작지" 않기 때문입니다.
],
  "CollatzHoldsFor": [
또 다른 방법으로, "콜라츠 수열에서 결국 `1`에 도달한다"는 개념을 수에 대한 _재귀적으로 정의된 성질_ `Collatz_holds_for` `:` `nat` `→` `Prop`으로 표현해 볼 수도 있습니다.

#linked(4)[```coq
Fail Fixpoint Collatz_holds_for (n : nat) : Prop :=
  match n with
  | 0 ⇒ False
  | 1 ⇒ True
  | _ ⇒ if even n then Collatz_holds_for (div2 n)
                   else Collatz_holds_for ((3 × n) + 1)
  end.
```]

이 재귀 함수 역시 종료 검사기가 거부합니다. 원칙적으로는 `div2` `n`이 `n`보다 작다는 것을 Rocq에게 납득시킬 수 있겠지만, `(3` `×` `n)` `+` `1`이 `n`보다 작다고 납득시킬 수는 절대 없기 때문입니다!
],
  "예: 콜라츠 추측 1": [
```
-------------------  (Chf_one)
Collatz_holds_for 1
```

```
even n = true      Collatz_holds_for (div2 n)
---------------------------------------------  (Chf_even)
             Collatz_holds_for n
```

```
even n = false    Collatz_holds_for ((3 * n) + 1)
-------------------------------------------------  (Chf_odd)
               Collatz_holds_for n
```

따라서 어떤 수 `n`이 콜라츠 수열에서 결국 1에 도달함을 증명하는 방법은 세 가지입니다.

- `n`이 1이다.
- `n`이 짝수이고 `div2` `n`이 결국 1에 도달한다.
- `n`이 홀수이고 `(3` `×` `n)` `+` `1`이 결국 1에 도달한다.

이 규칙들로 (유한한) 유도를 구성하면 어떤 수가 1에 도달함을 증명할 수 있습니다. 예를 들어 다음은 12가 1에 도달함을 증명하는 유도입니다(짝수·홀수에 관한 전제는 생략했습니다).

```coq
-------------------- (Chf_one)
Collatz_holds_for 1
-------------------- (Chf_even)
Collatz_holds_for 2
-------------------- (Chf_even)
Collatz_holds_for 4
-------------------- (Chf_even)
Collatz_holds_for 8
-------------------- (Chf_even)
Collatz_holds_for 16
-------------------- (Chf_odd)
Collatz_holds_for 5
-------------------- (Chf_even)
Collatz_holds_for 10
-------------------- (Chf_odd)
Collatz_holds_for 3
-------------------- (Chf_even)
Collatz_holds_for 6
-------------------- (Chf_even)
Collatz_holds_for 12
```
],
  "Collatz_holds_for": linked(5)[```coq
Inductive Collatz_holds_for : nat → Prop :=
  | Chf_one : Collatz_holds_for 1
  | Chf_even (n : nat) : even n = true →
                         Collatz_holds_for (div2 n) →
                         Collatz_holds_for n
  | Chf_odd (n : nat) :  even n = false →
                         Collatz_holds_for ((3 × n) + 1) →
                         Collatz_holds_for n.
```],
  "Collatz_holds_for_12": [
이제 특정한 수에 대해서는 콜라츠 수열이 `1`에 도달함을 증명할 수 있습니다(이것이 어떻게 동작하는지는 이 장 뒷부분에서 더 자세히 살펴봅니다).

#linked(6)[```coq
Example Collatz_holds_for_12 : Collatz_holds_for 12.
Proof.
  apply Chf_even. reflexivity. simpl.
  apply Chf_even. reflexivity. simpl.
  apply Chf_odd. reflexivity. simpl.
  apply Chf_even. reflexivity. simpl.
  apply Chf_odd. reflexivity. simpl.
  apply Chf_even. reflexivity. simpl.
  apply Chf_even. reflexivity. simpl.
  apply Chf_even. reflexivity. simpl.
  apply Chf_even. reflexivity. simpl.
  apply Chf_one.
Qed.
```]
],
  "collatz": [
#linked(7)[```coq
Conjecture collatz : ∀ n, n ≠ 0 → Collatz_holds_for n.
```]

이 추측을 증명하는 데 성공한다면 정수론 학자로서 밝은 미래가 기다리고 있을 겁니다! 하지만 너무 오래 매달리지는 마세요. 1937년부터 풀리지 않은 문제니까요.
],
  // 예: 수를 비교하는 이항 관계
  "예: 수를 비교하는 이항 관계 1": [
```
------  (le_n)
le n n
```

```
  le n m
----------  (le_S)
le n (S m)
```
],
  "le": [
이는 Rocq의 다음 귀납적 정의에 대응합니다.

#linked(8)[```coq
Inductive le : nat → nat → Prop :=
  | le_n (n : nat)   : le n n
  | le_S (n m : nat) : le n m → le n (S m).

Notation "n <= m" := (le n m) (at level 70).
```]
],
  "le_3_5": linked(9)[```coq
Example le_3_5 : 3 ≤ 5.
Proof.
  apply le_S. apply le_S. apply le_n. Qed.
```],
  // 예: 추이 폐포
  "clos_trans": [
```
     R x y
----------------  (t_step)
clos_trans R x y
```

```
clos_trans R x y    clos_trans R y z
------------------------------------  (t_trans)
          clos_trans R x z
```

Rocq로는 다음과 같습니다.

#linked(10)[```coq
Inductive clos_trans {X: Type} (R: X→X→Prop) : X→X→Prop :=
  | t_step (x y : X) :
      R x y →
      clos_trans R x y
  | t_trans (x y z : X) :
      clos_trans R x y →
      clos_trans R y z →
      clos_trans R x z.
```]
],
  "Person": linked(11)[```coq
Inductive Person : Type := Sage | Cleo | Ridley | Moss.

Inductive parent_of : Person → Person → Prop :=
  po_SC : parent_of Sage Cleo
| po_SR : parent_of Sage Ridley
| po_CM : parent_of Cleo Moss.
```],
  "ancestor_of": [
#linked(12)[```coq
Definition ancestor_of : Person → Person → Prop :=
  clos_trans parent_of.
```]

다음은 Sage가 Moss의 조상임을 보이는 유도입니다.

```coq
 -------------------(po_SC)     -------------------(po_CM)
 parent_of Sage Cleo            parent_of Cleo Moss
---------------------(t_step)  ---------------------(t_step)
ancestor_of Sage Cleo          ancestor_of Cleo Moss
----------------------------------------------------(t_trans)
                ancestor_of Sage Moss
```

#linked(13)[```coq
Example ancestor_of_ex : ancestor_of Sage Moss.
Proof.
  unfold ancestor_of. apply t_trans with Cleo.
  - apply t_step. apply po_SC.
  - apply t_step. apply po_CM. Qed.
```]

관계 R이 결정 가능하더라도 그 추이 폐포를 계산하는 일은 결정 불가능할 수 있습니다(예를 들어 아래에 나오는 `cms` 관계). 그러므로 일반적으로 추이 폐포를 불리언 함수로 정의하리라고 기대할 수는 없습니다. 다행히 Rocq에서는 추이 폐포를 귀납적 관계로 정의할 수 있습니다.

이항 관계의 추이 폐포는 일반적으로 1차 논리로 표현할 수 없습니다. 하지만 Rocq의 논리는 그보다 훨씬 강력해서 이런 귀납적 관계를 쉽게 정의할 수 있습니다.
],
  // 예: 반사 추이 폐포
  "clos_refl_trans": [
```
        R x y
---------------------  (rt_step)
clos_refl_trans R x y
```

```
---------------------  (rt_refl)
clos_refl_trans R x x
```

```
clos_refl_trans R x y    clos_refl_trans R y z
----------------------------------------------  (rt_trans)
            clos_refl_trans R x z
```

#linked(14)[```coq
Inductive clos_refl_trans {X: Type} (R: X→X→Prop) : X→X→Prop :=
  | rt_step (x y : X) :
      R x y →
      clos_refl_trans R x y
  | rt_refl (x : X) :
      clos_refl_trans R x x
  | rt_trans (x y z : X) :
      clos_refl_trans R x y →
      clos_refl_trans R y z →
      clos_refl_trans R x z.
```]
],
  "cs": [
#linked(15)[```coq
Definition cs (n m : nat) : Prop := csf n = m.
```]

이 콜라츠 단계 관계를 반사 추이 폐포 연산과 함께 사용하면, 수 `n`이 0번 이상의 콜라츠 단계를 거쳐 다른 수 `m`에 도달함을 표현하는 _콜라츠 다단계_(`cms`) 관계를 정의할 수 있습니다.

#linked(16)[```coq
Definition cms n m := clos_refl_trans cs n m.
Conjecture collatz' : ∀ n, n ≠ 0 → cms n 1.
```]
],
  "예: 반사 추이 폐포 1": [
```coq
csf 16 = 8         csf 8 = 4         csf 4 = 2         csf 2 = 1
--------(rt_step)  -------(rt_step)  -------(rt_step)  -------(rt_step)
cms 16 8           cms 8 4           cms 4 2           cms 2 1
-------------------------(rt_trans)  ------------------------(rt_trans)
        cms 16 4                              cms 4 1
        ---------------------------------------------(rt_trans)
                           cms 16 1
```

==== 연습문제: 별 1개, 표준, 선택 (clos\_refl\_trans\_sym) <lf-IndProp-lab242>

반사적이고 대칭적이며 추이적인 폐포를 정의하려면 위의 `clos_refl_trans` 정의를 어떻게 고쳐야 할까요?

```coq
(* 여기를 채우세요 *)
☐
```
],
  // 예: 순열
  "예: 순열 1": [
```
---------------------  (perm3_swap12)
Perm3 [a;b;c] [b;a;c]
```

```
---------------------  (perm3_swap23)
Perm3 [a;b;c] [a;c;b]
```

```
Perm3 l₁ l₂       Perm3 l₂ l₃
-----------------------------  (perm3_trans)
         Perm3 l₁ l₃
```
],
  "예: 순열 2": ```coq
--------(perm_swap12)  ---------------------(perm_swap23)
Perm3 [1;2;3] [2;1;3]  Perm3 [2;1;3] [2;3;1]
------------------------------(perm_trans)  ------------(perm_swap12)
    Perm3 [1;2;3] [2;3;1]                   Perm [2;3;1] [3;2;1]
    -----------------------------------------------------(perm_trans)
                      Perm3 [1;2;3] [3;2;1]
```,
  "Perm3": [
Rocq에서 `Perm3`은 다음과 같이 귀납적으로 정의됩니다.

#linked(17)[```coq
Inductive Perm3 {X : Type} : list X → list X → Prop :=
  | perm3_swap12 (a b c : X) :
      Perm3 [a;b;c] [b;a;c]
  | perm3_swap23 (a b c : X) :
      Perm3 [a;b;c] [a;c;b]
  | perm3_trans (l₁ l₂ l₃ : list X) :
      Perm3 l₁ l₂ → Perm3 l₂ l₃ → Perm3 l₁ l₃.
```]

==== 연습문제: 별 1개, 표준, 선택 (perm) <lf-IndProp-lab244>

이 정의에 따르면 `[1;2;3]`은 자기 자신의 순열일까요?

```coq
(* 여기를 채우세요 *)
☐
```
],
  // 예: 짝수 (또다시)
  "예: 짝수 (또다시) 1": [
```
----  (ev_0)
ev 0
```

```
    ev n
------------  (ev_SS)
ev (S (S n))
```
],
  "예: 짝수 (또다시) 2": ```coq
        ---- (ev_0)
        ev 0
    ------------ (ev_SS)
    ev (S (S 0))
-------------------- (ev_SS)
ev (S (S (S (S 0))))
```,
  "ev": linked(18)[```coq
Inductive ev : nat → Prop :=
  | ev_0                       : ev 0
  | ev_SS (n : nat) (H : ev n) : ev (S (S n)).
```],
  "list": [
```coq
Inductive list (X:Type) : Type :=
  | nil
  | cons (x : X) (l : list X).
```

또는 (동치이지만 더 명시적으로)

```coq
Inductive list (X:Type) : Type :=
  | nil                       : list X
  | cons (x : X) (l : list X) : list X.
```
],
  "WrongEven": linked(19)[```coq
Fail Inductive wrong_ev (n : nat) : Prop :=
  | wrong_ev_0 : wrong_ev 0
  | wrong_ev_SS (H: wrong_ev n) : wrong_ev (S (S n)).
(* ===> Error: Last occurrence of "wrong_ev" must have "n" as 1st
        argument in "wrong_ev 0". *)
```],
  "ev_4": [
#linked(20)[```coq
Check ev_0 : ev 0.
Check ev_SS : ∀ (n : nat), ev n → ev (S (S n)).
```]

실제로 Rocq는 다음과 같은 동치인 `ev` 정의도 받아들입니다.

#linked(21)[```coq
Module EvPlayground.

Inductive ev : nat → Prop :=
  | ev_0  : ev 0
  | ev_SS : ∀ (n : nat), ev n → ev (S (S n)).

End EvPlayground.
```]

이 증거 생성자들은 "짝수임에 대한 기본 증거"로 생각할 수 있으며, 나중에 이미 증명된 정리처럼 사용할 수 있습니다. 특히 Rocq의 `apply` 택틱에 생성자 이름을 주어 특정한 수에 대한 `ev`의 증거를 얻을 수 있고\...

#linked(22)[```coq
Theorem ev_4 : ev 4.
Proof. apply ev_SS. apply ev_SS. apply ev_0. Qed.
```]

\... 함수 적용 구문으로 여러 생성자를 조합할 수도 있습니다.

#linked(23)[```coq
Theorem ev_4' : ev 4.
Proof. apply (ev_SS 2 (ev_SS 0 ev_0)). Qed.
```]
],
  "ev_plus4": [
#linked(24)[```coq
Theorem ev_plus4 : ∀ n, ev n → ev (4 + n).
Proof.
  intros n. simpl. intros Hn. apply ev_SS. apply ev_SS. apply Hn.
Qed.
```]

==== 연습문제: 별 1개, 표준 (ev\_double) <lf-IndProp-lab246>

#linked(25)[```coq
Theorem ev_double : ∀ n,
  ev (double n).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]
],
  // 순열의 증거 구성하기
  "Perm3_rev": [
#linked(26)[```coq
Lemma Perm3_rev : Perm3 [1;2;3] [3;2;1].
Proof.
  apply perm3_trans with (l₂:=[2;3;1]).
  - apply perm3_trans with (l₂:=[2;1;3]).
    + apply perm3_swap12.
    + apply perm3_swap23.
  - apply perm3_swap12.
Qed.
```]

이번에도 함수 적용 구문으로 여러 생성자를 조합하는 동치인 방법을 쓸 수 있습니다. (Rocq 타입 검사기는 문맥에서 분명하면 타입뿐 아니라 자연수와 리스트도 추론할 수 있다는 점에 유의하세요.)

#linked(27)[```coq
Lemma Perm3_rev' : Perm3 [1;2;3] [3;2;1].
Proof.
  apply (perm3_trans _ [2;3;1] _
          (perm3_trans _ [2;1;3] _
            (perm3_swap12 _ _ _)
            (perm3_swap23 _ _ _))
          (perm3_swap12 _ _ _)).
Qed.
```]

그러니 위에서 그린 비형식적 유도 트리는 형식적으로 일어나는 일과 그리 동떨어져 있지 않습니다. 형식적으로는 증거 생성자를 사용해 _증거 트리_를 만드는 것인데, 이는 nat, list, 이진 트리 등 데이터 타입의 생성자로 만들던 유한한 트리와 비슷합니다.

==== 연습문제: 별 1개, 표준 (Perm3) <lf-IndProp-lab248>

#linked(28)[```coq
Lemma Perm3_ex₁ : Perm3 [1;2;3] [2;3;1].
Proof.
  (* 여기를 채우세요 *) Admitted.

Lemma Perm3_refl : ∀ (X : Type) (a b c : X),
  Perm3 [a;b;c] [a;b;c].
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]
],
  // 증명에서 증거 사용하기
  "증명에서 증거 사용하기 1": [
수가 짝수라는 증거를 _구성_하는 것 말고도, 그런 증거를 _분해_하여 그것이 어떻게 만들어졌을 수 있는지에 대해 추론할 수도 있습니다.
],
  "증명에서 증거 사용하기 2": [
- `E` `=` `ev_0`이고 `n` `=` `O`이다. 또는
- `E` `=` `ev_SS` `n'` `E'`이고 `n` `=` `S` `(S` `n')`이다. 여기서 `E'`은 `ev` `n'`에 대한 증거이다.
],
  // 증거 분해와 역전
  "ev_inversion": [
#linked(29)[```coq
Lemma ev_inversion : ∀ (n : nat),
    ev n →
    (n = 0) ∨ (∃ n', n = S (S n') ∧ ev n').
Proof.
  intros n E. destruct E as [ | n' E'] eqn:EE.
  - (* E = ev_0 : ev 0 *)
    left. reflexivity.
  - (* E = ev_SS n' E' : ev (S (S n')) *)
    right. ∃ n'. split. reflexivity. apply E'.
Qed.
```]

이런 사실을 흔히 "역전 보조정리"라고 부릅니다. 주어진 정보를 "역전"하여 그것이 유도되었을 수 있는 서로 다른 모든 방식에 대해 추론할 수 있게 해 주기 때문입니다. 여기서는 `ev` `n`을 증명하는 방법이 두 가지이고, 역전 보조정리가 이를 명시적으로 드러내 줍니다.

==== 연습문제: 별 1개, 표준 (le\_inversion) <lf-IndProp-lab251>

`le`에 대해서도 비슷한 역전 보조정리를 증명해 봅시다.

#linked(30)[```coq
Lemma le_inversion : ∀ (n m : nat),
  le n m →
  (n = m) ∨ (∃ m', m = S m' ∧ le n m').
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]
],
  "evSS_ev": [
#linked(31)[```coq
Theorem evSS_ev : ∀ n, ev (S (S n)) → ev n.
Proof.
  intros n E. apply ev_inversion in E. destruct E as [H₀|H₁].
  - discriminate H₀.
  - destruct H₁ as [n' [Hnn' E']]. injection Hnn' as Hnn'.
    rewrite Hnn'. apply E'.
Qed.
```]

역전 보조정리가 `ev`를 증명하는 두 방식에 대응하는 두 하위 목표를 만들어 낸다는 점을 눈여겨보세요. 첫 번째 하위 목표는 모순이므로 `discriminate`로 해치웁니다. 두 번째 하위 목표에서는 `injection`과 `rewrite`를 사용합니다.

Rocq에는 이 공통 패턴을 뽑아낸 `inversion`이라는 편리한 택틱이 있어서, `Inductive` 정의를 만들 때마다 역전 보조정리를 일일이 진술하고 증명하는 수고를 덜어 줍니다.

여기서 `inversion` 택틱은 (1) `n` `=` `0`인 첫 번째 경우는 해당하지 않으며 (2) `ev_SS` 경우에 나타나는 `n'`은 `n`과 같아야 한다는 것을 알아낼 수 있습니다. 또한 `destruct`와 비슷한 "`as`" 주석을 붙일 수 있어서, 이름을 Rocq가 고르게 하는 대신 직접 지정할 수 있습니다.

#linked(32)[```coq
Theorem evSS_ev' : ∀ n,
  ev (S (S n)) → ev n.
Proof.
  intros n E. inversion E as [| n' E' Hnn'].
  (* 이제 E = ev_SS n' E' 경우에 있습니다. *)
  apply E'.
Qed.
```]
],
  "one_not_even": [
#linked(33)[```coq
Theorem one_not_even : ¬ ev 1.
Proof.
  intros H. apply ev_inversion in H. destruct H as [ | [m [Hm _]]].
  - discriminate H.
  - discriminate Hm.
Qed.

Theorem one_not_even' : ¬ ev 1.
Proof. intros H. inversion H. Qed.
```]

==== 연습문제: 별 1개, 표준 (inversion\_practice) <lf-IndProp-lab252>
],
  "연습문제 inversion_practice": body => body,
  "Even.of_add_four": none,
  "SSSSev__even": [
#linked(34)[```coq
Theorem SSSSev__even : ∀ n,
  ev (S (S (S (S n)))) → ev n.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 1개, 표준 (ev5\_nonsense) <lf-IndProp-lab253>

다음 결과를 `inversion`을 사용해 증명하세요.

#linked(35)[```coq
Theorem ev5_nonsense :
  ev 5 → 2 + 2 = 9.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

`inversion` 택틱은 꽤 많은 일을 합니다. 예를 들어 등식 가정에 적용하면 `discriminate`와 `injection`의 일을 모두 해냅니다. 게다가 `injection`을 쓸 때 보통 필요한 `intros`와 `rewrite`까지 수행합니다. 또한 동등성뿐 아니라 임의의 귀납적으로 정의된 명제에 대한 증거를 분석하는 데에도 쓸 수 있습니다. 예로서, 이것을 사용해 #link(<lf-Tactics>)[Tactics] 장의 몇몇 정리를 다시 증명해 보겠습니다. (여기서는 조금 게으르게 `inversion`에서 `as` 절을 생략해, 도입되는 변수와 가설의 이름을 Rocq가 고르도록 했습니다.)

#linked(36)[```coq
Theorem inversion_ex₁ : ∀ (n m o : nat),
  [n; m] = [o; o] → [n] = [m].
Proof.
  intros n m o H. inversion H. reflexivity. Qed.

Theorem inversion_ex₂ : ∀ (n : nat),
  S n = O → 2 + 2 = 5.
Proof.
  intros n contra. inversion contra. Qed.
```]

`inversion`이 일반적으로 동작하는 방식은 다음과 같습니다.

- 이름 `H`가 현재 문맥의 가정 `P`를 가리키고, `P`는 `Inductive` 선언으로 정의되었다고 합시다.
- 그러면 `inversion` `H`는 `P`의 생성자 각각에 대해 하위 목표를 하나씩 만드는데, 각 하위 목표에서 `H`는 그 생성자를 사용해 `P`를 증명할 수 있었을 구체적인 조건들로 바뀝니다.
- 이 하위 목표들 가운데 일부는 그 자체로 모순일 것입니다. `inversion`은 이런 하위 목표를 버립니다.
- 남은 하위 목표들은 원래 목표를 입증하기 위해 증명해야 하는 경우를 나타냅니다. 이들에 대해 `inversion`은 `P`에 주어진 인자들에 대해 성립해야 하는 모든 등식을 증명 문맥에 추가합니다(예를 들어 `evSS_ev`의 증명에서는 `n'` `=` `n`).

위의 `ev_double` 연습문제를 이용하면, 새로운 짝수 개념이 앞의 두 개념으로부터 함의된다는 것을 쉽게 보일 수 있습니다(#link(<lf-Logic>)[Logic] 장의 `even_bool_prop`에 의해 앞의 두 개념은 서로 동치임을 이미 알고 있기 때문입니다). 세 개념이 모두 일치함을 보이려면 다음 보조정리만 있으면 됩니다.

#linked(37)[```coq
Lemma ev_Even_firsttry : ∀ n,
  ev n → Even n.
Proof.
  (* 수업 시간에 풀이함 *) unfold Even. intros n E.
```]

먼저 존재 양화를 `div2` `n`으로 인스턴스화합니다.

#linked(38)[```coq
  ∃ (div2 n).
```]

이제 `E` `:` `ev` `n`을 알고 있는 상태에서 `n` `=` `double` `(div2` `n)`을 증명하는 일이 남았습니다.

`n`에 대한 경우 분석이나 귀납법으로 진행해 볼 수도 있습니다. 하지만 `E`에 `ev`가 언급되어 있으므로 이 전략은 가망이 없어 보입니다. (앞에서 지적했듯이) 귀납 가설이 `n-1`(이것은 짝수가 _아닙니다_!)에 대해 말하게 되기 때문입니다. 그러니 증거 `E`에 먼저 `inversion`을 시도해 보는 편이 나아 보입니다. 실제로 첫 번째 경우는 자명하게 풀립니다.

```coq
  inversion E as [EQ' | n' E' EQ'].
  - (* E = ev_0 *) reflexivity.

  - (* E = ev_SS n' E' *)
    simpl. f_equal. f_equal.
```

안타깝게도 두 번째 경우는 더 어렵습니다. `n'` `=` `double` `(div2` `n')`을 보여야 하는데, 이것은 앞서 증명하려던 `double`과 `div2`에 관한 사실을 `n` 대신 `n'`에 대해 다시 진술한 것일 뿐입니다.

증거 `E'` `:` `ev` `n'`은 있지만, 이 증거에 대응하는 귀납 가설이 없습니다.

그러니 막혀 버렸습니다!

```coq
Abort.
```
],
  // 증거에 대한 귀납법
  "증거에 대한 귀납법 1": none,
  "증거에 대한 귀납법 2": [
증거에 대한 `induction`의 동작은 데이터에 대한 동작과 같습니다. 그 증거를 만드는 데 쓰였을 수 있는 생성자마다 하위 목표를 하나씩 만들고, 해당 성질이 재귀적으로 나타나는 곳마다 귀납 가설을 하나씩 제공합니다.
],
  "ev_Even": [
#linked(39)[```coq
Lemma ev_Even : ∀ n,
  ev n → Even n.
Proof.
  unfold Even. intros n E. ∃ (div2 n).
  induction E as [|n' E' IH].
  - (* E = ev_0 *)
    reflexivity.
  - (* E = ev_SS n' E', 이때 IH : n' = double (div2 n') *)
    simpl. f_equal. f_equal. apply IH.
Qed.
```]

여기서 Rocq가 `E'`에 대응하는 `IH`를 만들어 냈음을 볼 수 있습니다. `E'`은 `ev`의 정의 안에서 `ev`가 재귀적으로 나타나는 유일한 곳입니다. `E'`이 `n'`을 언급하므로, 귀납 가설은 `n`이나 다른 수가 아니라 `n'`에 대해 말합니다.
],
  "ev_Even_iff": linked(40)[```coq
Theorem ev_Even_iff : ∀ n,
  ev n ↔ Even n.
Proof.
  intros n. split.
  - (* -> *) apply ev_Even.
  - (* <- *) unfold Even. intros [k Hk]. rewrite Hk. apply ev_double.
Qed.
```],
  "ev_sum": [
==== 연습문제: 별 2개, 표준 (ev\_sum) <lf-IndProp-lab255>

#linked(41)[```coq
Theorem ev_sum : ∀ n m, ev n → ev m → ev (n + m).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 3개, 고급, 특히 유용 (ev\_ev\_\_ev) <lf-IndProp-lab256>

#linked(42)[```coq
Theorem ev_ev__ev : ∀ n m,
  ev (n+m) → ev n → ev m.
  (* 힌트: 여기서 귀납법을 시도해 볼 만한 증거가 두 개 있습니다.
      하나가 통하지 않으면 다른 하나를 시도해 보세요. *)
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 3개, 표준, 선택 (ev\_plus\_plus) <lf-IndProp-lab257>

이 연습문제는 귀납법이나 경우 분석 없이도 풀 수 있습니다. 하지만 영리한 단언 하나와 지루한 재작성이 좀 필요합니다. 힌트: `(n+m)` `+` `(n+p)`는 짝수일까요?

#linked(43)[```coq
Theorem ev_plus_plus : ∀ n m p,
  ev (n+m) → ev (n+p) → ev (m+p).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]
],
  // 여러 개의 귀납 가설
  "isDiagonal": [
#linked(44)[```coq
Inductive clos_refl_trans {X: Type} (R: X→X→Prop) : X→X→Prop :=
  | rt_step (x y : X) :
      R x y →
      clos_refl_trans R x y
  | rt_refl (x : X) :
      clos_refl_trans R x x
  | rt_trans (x y z : X) :
      clos_refl_trans R x y →
      clos_refl_trans R y z →
      clos_refl_trans R x z.
```]

타입 `X` 위의 관계가 항등 관계를 세분한 것이면, 즉 `R` `x` `y`가 `x` `=` `y`를 함의하면, 그 관계를 _대각_(diagonal) 관계라고 합시다.

#linked(45)[```coq
Definition isDiagonal {X : Type} (R: X → X → Prop) :=
  ∀ x y, R x y → x = y.
```]
],
  "closure_of_diagonal_is_diagonal": [
#linked(46)[```coq
Lemma closure_of_diagonal_is_diagonal: ∀ X (R: X → X → Prop),
  isDiagonal R →
  isDiagonal (clos_refl_trans R).
Proof.
  intros X R IsDiag x y H.
  induction H as [ x y H | x | x y z H IH H' IH' ].
  (* 처음 두 경우는 예상대로 진행됩니다... *)
  - specialize (IsDiag x y H). rewrite → IsDiag. reflexivity.
  - reflexivity.
  - (* ... 그런데 여기서 흥미로운 일이 벌어집니다. 귀납 가설이
       IH와 IH' 두 개입니다! 생각해 보면 그리 이상한 일도
       아닙니다. 지금은 srt_trans 경우인데, 이 경우에는 재귀적인
       구성 요소가 두 개, 즉 x와 y를 관계 짓는 H와 y와 z를 관계
       짓는 H'이 있습니다. 그러니 H에 대한 귀납 가설과 H'에 대한
       귀납 가설이 하나씩 필요할 법하고(실제로도 필요합니다), 여기서는
       각각 IH와 IH'이라고 부릅니다. 일반적으로 Rocq는 귀납법을 적용하는
       타입의 재귀적인 생성자마다 귀납 가설을 하나씩 만들어 냅니다. *)
   rewrite → IH, <- IH'. reflexivity.
Qed.
```]

==== 연습문제: 별 4개, 고급, 선택 (ev'\_ev) <lf-IndProp-lab259>
],
  "연습문제 Even'": body => body,
  "ev'": linked(47)[```coq
Inductive ev' : nat → Prop :=
  | ev'_0 : ev' 0
  | ev'_2 : ev' 2
  | ev'_sum n m (Hn : ev' n) (Hm : ev' m) : ev' (n + m).
```],
  "Even'.iff_Even": none,
  "ev'_ev": linked(48)[```coq
Theorem ev'_ev : ∀ n, ev' n ↔ ev n.
Proof.
 (* 여기를 채우세요 *) Admitted.
☐
```],
  "Perm3_symm": [
#linked(49)[```coq
Module Perm3Reminder.

Inductive Perm3 {X : Type} : list X → list X → Prop :=
  | perm3_swap12 (a b c : X) :
      Perm3 [a;b;c] [b;a;c]
  | perm3_swap23 (a b c : X) :
      Perm3 [a;b;c] [a;c;b]
  | perm3_trans (l₁ l₂ l₃ : list X) :
      Perm3 l₁ l₂ → Perm3 l₂ l₃ → Perm3 l₁ l₃.

End Perm3Reminder.

Lemma Perm3_symm : ∀ (X : Type) (l₁ l₂ : list X),
  Perm3 l₁ l₂ → Perm3 l₂ l₁.
Proof.
  intros X l₁ l₂ E.
  induction E as [a b c | a b c | l₁ l₂ l₃ E₁₂ IH₁₂ E₂₃ IH₂₃].
  - apply perm3_swap12.
  - apply perm3_swap23.
  - apply (perm3_trans _ l₂ _).
    × apply IH₂₃.
    × apply IH₁₂.
Qed.
```]

==== 연습문제: 별 2개, 표준 (Perm3\_In) <lf-IndProp-lab260>

#linked(50)[```coq
Lemma Perm3_In : ∀ (X : Type) (x : X) (l₁ l₂ : list X),
    Perm3 l₁ l₂ → In x l₁ → In x l₂.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 1개, 표준, 선택 (Perm3\_NotIn) <lf-IndProp-lab261>

#linked(51)[```coq
Lemma Perm3_NotIn : ∀ (X : Type) (x : X) (l₁ l₂ : list X),
    Perm3 l₁ l₂ → ¬In x l₁ → ¬In x l₂.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 2개, 표준, 선택 (NotPerm3) <lf-IndProp-lab262>

무언가가 순열이 아님을 증명하는 것은 꽤 까다롭습니다. `Perm3_In` 같은 위의 몇몇 보조정리가 이때 유용할 수 있습니다.

#linked(52)[```coq
Example Perm3_example2 : ¬ Perm3 [1;2;3] [1;2;4].
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]
],
  // 귀납적 관계 연습하기
  "test_le₁": [
(`ev`처럼) 수로 매개변수화된 명제는 _성질_로 생각할 수 있습니다. 즉 `nat`의 부분집합, 다시 말해 그 명제가 증명 가능한 수들의 집합을 정의합니다. 마찬가지로 인자가 둘인 명제는 _관계_로 생각할 수 있습니다. 즉 그 명제가 증명 가능한 쌍들의 집합을 정의합니다.

#linked(53)[```coq
Module Playground.
```]

성질과 마찬가지로 관계도 귀납적으로 정의할 수 있습니다. 유용한 예로, 위에서 잠깐 본 수에 대한 "작거나 같다" 관계가 있습니다.

#linked(54)[```coq
Inductive le : nat → nat → Prop :=
  | le_n (n : nat)                : le n n
  | le_S (n m : nat) (H : le n m) : le n (S m).

Notation "n <= m" := (le n m).
```]

(이번에는 정의를 조금 다르게 적었습니다. 생성자의 인자에 명시적으로 이름을 붙이고 콜론 왼쪽으로 옮겼습니다.)

생성자 `le_n`과 `le_S`를 사용해 `≤`에 관한 사실을 증명하는 것은 위의 `ev` 같은 성질에 관한 증명과 같은 패턴을 따릅니다. 생성자를 `apply`하여 `≤` 목표를 증명할 수 있고(예를 들어 `3<=3`이나 `3<=6`을 보이기 위해), `inversion` 같은 택틱으로 문맥에 있는 `≤` 가설에서 정보를 뽑아낼 수 있습니다(예를 들어 `(2` `≤` `1)` `→` `2+2=5`를 증명하기 위해).

다음은 이 정의가 제대로 되었는지 확인하는 몇 가지 점검입니다. (처음 몇 강의에서 작성한 함수를 테스트하던 것과 같은 종류의 간단한 "단위 테스트"이지만, 이번에는 증명을 명시적으로 구성해야 한다는 점에 주목하세요. 이 증명들은 단순히 계산을 단순화하는 문제가 아니므로 `simpl`과 `reflexivity`로는 해결되지 않습니다.)

#linked(55)[```coq
Theorem test_le₁ :
  3 ≤ 3.
Proof.
  (* 수업 시간에 풀이함 *)
  apply le_n. Qed.

Theorem test_le₂ :
  3 ≤ 6.
Proof.
  (* 수업 시간에 풀이함 *)
  apply le_S. apply le_S. apply le_S. apply le_n. Qed.

Theorem test_le₃ :
  (2 ≤ 1) → 2 + 2 = 5.
Proof.
  (* 수업 시간에 풀이함 *)
  intros H. inversion H. inversion H₂. Qed.
```]
],
  "lt": [
#linked(56)[```coq
Definition lt (n m : nat) := le (S n) m.

Notation "n < m" := (lt n m).
```]

`≥` 연산은 `≤`를 사용해 정의합니다.

#linked(57)[```coq
Definition ge (m n : nat) : Prop := le n m.
Notation "m >= n" := (ge m n).

End Playground.
```]

`le`의 정의로부터, `le` `e₁` `e₂` 꼴의 증거를 제공하는 가설 `H`에 대해 `destruct`, `inversion`, `induction`이 어떻게 동작하는지 대략 그려 볼 수 있습니다. `destruct` `H`를 하면 두 경우가 생깁니다. 첫 번째 경우에는 `e₁` `=` `e₂`이며, 목표와 문맥에 있는 `e₂`를 `e₁`로 바꿉니다. 두 번째 경우에는 `le` `e₁` `n'`이 성립하는 어떤 `n'`에 대해 `e₂` `=` `S` `n'`이며, `e₂`를 `S` `n'`으로 바꿉니다. `inversion` `H`를 하면 불가능한 경우를 제거하고, 생성된 등식을 이후에 쓸 수 있도록 문맥에 추가합니다. `induction` `H`를 하면 두 번째 경우에 `e₂`를 `n'`으로 바꾸었을 때 목표가 성립한다는 귀납 가설을 추가합니다.

다음은 이 과정의 뒷부분에서 필요하게 될 `≤`와 `<` 관계에 관한 여러 사실입니다. 이 증명들은 좋은 연습문제가 됩니다.

=== 연습문제: 별 3개, 표준, 특히 유용 (le\_facts) <lf-IndProp-lab264>

#linked(58)[```coq
Lemma le_trans : ∀ m n o, m ≤ n → n ≤ o → m ≤ o.
Proof.
  (* 여기를 채우세요 *) Admitted.

Theorem O_le_n : ∀ n,
  0 ≤ n.
Proof.
  (* 여기를 채우세요 *) Admitted.

Theorem n_le_m__Sn_le_Sm : ∀ n m,
  n ≤ m → S n ≤ S m.
Proof.
  (* 여기를 채우세요 *) Admitted.

Theorem Sn_le_Sm__n_le_m : ∀ n m,
  S n ≤ S m → n ≤ m.
Proof.
  (* 여기를 채우세요 *) Admitted.

Theorem le_plus_l : ∀ a b,
  a ≤ a + b.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

=== 연습문제: 별 2개, 표준, 특히 유용 (plus\_le\_facts1) <lf-IndProp-lab265>

#linked(59)[```coq
Theorem plus_le : ∀ n₁ n₂ m,
  n₁ + n₂ ≤ m →
  n₁ ≤ m ∧ n₂ ≤ m.
Proof.
 (* 여기를 채우세요 *) Admitted.

Theorem plus_le_cases : ∀ n m p q,
  n + m ≤ p + q → n ≤ p ∨ m ≤ q.
```]

힌트: `n`에 대한 귀납법으로 증명하는 것이 가장 쉬울 것입니다.

```coq
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```

=== 연습문제: 별 2개, 표준, 특히 유용 (plus\_le\_facts2) <lf-IndProp-lab266>

#linked(60)[```coq
Theorem plus_le_compat_l : ∀ n m p,
  n ≤ m →
  p + n ≤ p + m.
Proof.
  (* 여기를 채우세요 *) Admitted.

Theorem plus_le_compat_r : ∀ n m p,
  n ≤ m →
  n + p ≤ m + p.
Proof.
  (* 여기를 채우세요 *) Admitted.

Theorem le_plus_trans : ∀ n m p,
  n ≤ m →
  n ≤ m + p.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

=== 연습문제: 별 3개, 표준, 선택 (lt\_facts) <lf-IndProp-lab267>

#linked(61)[```coq
Theorem lt_ge_cases : ∀ n m,
  n < m ∨ n ≥ m.
Proof.
  (* 여기를 채우세요 *) Admitted.

Theorem n_lt_m__n_le_m : ∀ n m,
  n < m →
  n ≤ m.
Proof.
  (* 여기를 채우세요 *) Admitted.

Theorem plus_lt : ∀ n₁ n₂ m,
  n₁ + n₂ < m →
  n₁ < m ∧ n₂ < m.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```]

=== 연습문제: 별 4개, 표준, 선택 (leb\_le) <lf-IndProp-lab268>

#linked(62)[```coq
Theorem leb_sound : ∀ n m,
  n <=? m = true → n ≤ m.
Proof.
  (* 여기를 채우세요 *) Admitted.

Theorem leb_complete : ∀ n m,
  n ≤ m →
  n <=? m = true.
Proof.
  (* 여기를 채우세요 *) Admitted.
```]

힌트: 다음 두 개는 `induction`을 쓰지 않고도 쉽게 증명할 수 있습니다.

#linked(63)[```coq
Theorem leb_iff : ∀ n m,
  n <=? m = true ↔ n ≤ m.
Proof.
  (* 여기를 채우세요 *) Admitted.

Theorem leb_true_trans : ∀ n m o,
  n <=? m = true → m <=? o = true → n <=? o = true.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

#linked(64)[```coq
Module R.
```]

=== 연습문제: 별 3개, 표준, 특히 유용 (R\_provability) <lf-IndProp-lab269>
],
  "연습문제 R_provability": body => body,
  "R": [
#linked(65)[```coq
Inductive R : nat → nat → nat → Prop :=
  | c₁                                     : R 0     0     0
  | c₂ m n o (H : R m     n     o        ) : R (S m) n     (S o)
  | c₃ m n o (H : R m     n     o        ) : R m     (S n) (S o)
  | c₄ m n o (H : R (S m) (S n) (S (S o))) : R m     n     o
  | c₅ m n o (H : R m     n     o        ) : R n     m     o.
```]

- 다음 명제 중 증명 가능한 것은 무엇일까요?

  - `R` `1` `1` `2`
  - `R` `2` `2` `6`

- `R`의 정의에서 생성자 `c₅`를 빼면 증명 가능한 명제들의 집합이 달라질까요? 답을 간단히(한 문장으로) 설명하세요.

- `R`의 정의에서 생성자 `c₄`를 빼면 증명 가능한 명제들의 집합이 달라질까요? 답을 간단히(한 문장으로) 설명하세요.

#linked(66)[```coq
(* 여기를 채우세요 *)

(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_R_provability : option (nat×string) := None.
☐
```]

=== 연습문제: 별 3개, 표준, 선택 (R\_fact) <lf-IndProp-lab270>

위의 관계 `R`은 사실 익숙한 함수 하나를 인코딩한 것입니다. 어떤 함수인지 알아낸 다음, 이 동치를 Rocq로 진술하고 증명하세요.

#linked(67)[```coq
Definition fR : nat → nat → nat
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Theorem R_equiv_fR : ∀ m n o, R m n o ↔ fR m n = o.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```]

#linked(68)[```coq
End R.
```]

=== 연습문제: 별 4개, 고급 (subsequence) <lf-IndProp-lab271>

첫 번째 리스트의 모든 원소가 두 번째 리스트에 같은 순서로 나타나면(사이사이에 다른 원소가 더 끼어 있어도 됩니다) 첫 번째 리스트를 두 번째 리스트의 _부분 수열_(subsequence)이라고 합니다. 예를 들어

```coq
[1;2;3]
```

은 다음 리스트들 각각의 부분 수열이지만

```coq
[1;2;3]
[1;1;1;2;2;3]
[1;2;7;3]
[5;6;1;9;9;2;7;3;8]
```

다음 리스트들 중 어느 것의 부분 수열도 _아닙니다_.

```coq
[1;2]
[1;3]
[5;6;2;1;7;3;8].
```

- 부분 수열이라는 것이 무슨 뜻인지 담아내는 `list` `nat` 위의 귀납적 명제 `subseq`를 정의하세요. 올바른 방법은 여러 가지입니다. 정의가 위의 긍정적인 예와 부정적인 예 모두에 대해 올바르게 동작하는지 확인해야 하지만, 이를 형식적으로 증명할 필요는 없습니다.
- 부분 수열 관계가 반사적임을, 즉 모든 리스트가 자기 자신의 부분 수열임을 나타내는 `subseq_refl`을 증명하세요.
- 임의의 리스트 `l₁`, `l₂`, `l₃`에 대해 `l₁`이 `l₂`의 부분 수열이면 `l₁`은 `l₂` `++` `l₃`의 부분 수열이기도 하다는 `subseq_app`을 증명하세요.
- (더 어려움) 부분 수열 관계가 추이적임을, 즉 `l₁`이 `l₂`의 부분 수열이고 `l₂`가 `l₃`의 부분 수열이면 `l₁`은 `l₃`의 부분 수열임을 나타내는 `subseq_trans`를 증명하세요.

#linked(69)[```coq
Inductive subseq : list nat → list nat → Prop :=
(* 여기를 채우세요 *)
.

Theorem subseq_refl : ∀ (l : list nat), subseq l l.
Proof.
  (* 여기를 채우세요 *) Admitted.

Theorem subseq_app : ∀ (l₁ l₂ l₃ : list nat),
  subseq l₁ l₂ →
  subseq l₁ (l₂ ++ l₃).
Proof.
  (* 여기를 채우세요 *) Admitted.

Theorem subseq_trans : ∀ (l₁ l₂ l₃ : list nat),
  subseq l₁ l₂ →
  subseq l₂ l₃ →
  subseq l₁ l₃.
Proof.
  (* 힌트: 무엇에 대해 귀납법을 하는지, 그리고 그 밖에 무엇을
     일반화해야 하는지 주의하세요... *)
  (* 여기를 채우세요 *) Admitted.
☐
```]

=== 연습문제: 별 2개, 표준, 선택 (R\_provability2) <lf-IndProp-lab272>

Rocq에 다음과 같은 정의를 준다고 합시다.

```coq
Inductive R : nat → list nat → Prop :=
  | c₁                    : R 0     []
  | c₂ n l (H: R n     l) : R (S n) (n :: l)
  | c₃ n l (H: R (S n) l) : R n     l.
```

다음 명제 중 증명 가능한 것은 무엇일까요?

- `R` `2` `[1;0]`
- `R` `1` `[1;2;1;0]`
- `R` `6` `[3;2;1;0]`
],
  "total_relation": [
```coq
(* 여기를 채우세요 *)
☐
```

=== 연습문제: 별 2개, 표준, 선택 (total\_relation) <lf-IndProp-lab273>

모든 자연수 쌍 사이에서 성립하는 귀납적 이항 관계 `total_relation`을 정의하세요.

#linked(70)[```coq
Inductive total_relation : nat → nat → Prop :=
  (* 여기를 채우세요 *)
.

Theorem total_relation_is_total : ∀ n m, total_relation n m.
  Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

=== 연습문제: 별 2개, 표준, 선택 (empty\_relation) <lf-IndProp-lab274>

(수에 대해) 절대 성립하지 않는 귀납적 이항 관계 `empty_relation`을 정의하세요.

#linked(71)[```coq
Inductive empty_relation : nat → nat → Prop :=
  (* 여기를 채우세요 *)
.

Theorem empty_relation_is_empty : ∀ n m, ¬ empty_relation n m.
  Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

== 사례 연구: 정규 표현식 <lf-IndProp-lab275>

위의 예들은 대부분 단순했고, `ev` 성질의 경우에는 조금 인위적이기까지 했습니다. 귀납적으로 정의된 명제의 힘을 더 잘 느낄 수 있도록, 이제 이것을 사용해 전산학의 고전적인 개념인 _정규 표현식_을 모델링하는 방법을 보이겠습니다.

=== 정의 <lf-IndProp-lab276>

정규 표현식은 문자열의 집합을 기술하는 자연스러운 언어입니다. 그 구문은 다음과 같이 정의됩니다.

#linked(72)[```coq
Inductive reg_exp (T : Type) : Type :=
  | EmptySet
  | EmptyStr
  | Char (t : T)
  | App (r₁ r₂ : reg_exp T)
  | Union (r₁ r₂ : reg_exp T)
  | Star (r : reg_exp T).

Arguments EmptySet {T}.
Arguments EmptyStr {T}.
Arguments Char {T} _.
Arguments App {T} _ _.
Arguments Union {T} _ _.
Arguments Star {T} _.
```]

이 정의가 _다형적_이라는 점에 유의하세요. `reg_exp` `T`의 정규 표현식은 `T`에서 뽑은 문자로 이루어진 문자열을 기술하며, 이 연습에서는 그런 문자열을 `T`의 원소로 이루어진 _리스트_로 표현합니다.

(기술적인 여담: 타입 `T`가 유한할 것을 요구하지 않는다는 점에서 표준적인 관행과 조금 다릅니다. 그 결과 정규 표현식 이론이 다소 달라지지만, 지금의 목적에서는 그 차이가 중요하지 않습니다.)

정규 표현식이 어떤 문자열과 _매치_되는 때를 정의하여 정규 표현식과 문자열을 연결합니다.

비형식적으로는 다음과 같습니다.

- 정규 표현식 `EmptySet`은 어떤 문자열과도 매치되지 않는다.

- `EmptyStr`은 빈 문자열 `[]`와 매치된다.

- `Char` `x`는 문자 하나짜리 문자열 `[x]`와 매치된다.

- `re₁`이 `s₁`과 매치되고 `re₂`가 `s₂`와 매치되면, `App` `re₁` `re₂`는 `s₁` `++` `s₂`와 매치된다.

- `re₁`과 `re₂` 중 적어도 하나가 `s`와 매치되면, `Union` `re₁` `re₂`는 `s`와 매치된다.

- 마지막으로, 어떤 문자열 `s`를 문자열들의 나열을 이어 붙인 `s` `=` `s_1` `++` `...` `++` `s_k`로 쓸 수 있고 식 `re`가 각 문자열 `s_i`와 매치되면, `Star` `re`는 `s`와 매치된다.

  특히 문자열들의 나열은 비어 있을 수도 있으므로, `re`가 무엇이든 `Star` `re`는 항상 빈 문자열 `[]`와 매치됩니다.

이 직관은 규칙들의 집합으로 쉽게 옮길 수 있습니다. 여기서 `re`가 `s`와 매치된다는 것을 `s` `=~` `re`로 적습니다.

```
--------------  (MEmpty)
[] =~ EmptyStr
```

```
---------------  (MChar)
[x] =~ (Char x)
```

```
  s₁ =~ re₁     s₂ =~ re₂
---------------------------  (MApp)
(s₁ ++ s₂) =~ (App re₁ re₂)
```

```
      s₁ =~ re₁
---------------------  (MUnionL)
s₁ =~ (Union re₁ re₂)
```

```
      s₂ =~ re₂
---------------------  (MUnionR)
s₂ =~ (Union re₁ re₂)
```

```
---------------  (MStar0)
[] =~ (Star re)
```

```
       s₁ =~ re
    s₂ =~ (Star re)
-----------------------  (MStarApp)
(s₁ ++ s₂) =~ (Star re)
```

이는 다음 `Inductive` 정의에 그대로 대응합니다. `exp_match` `s` `re` 대신 `s` `=~` `re`라는 표기법을 사용합니다. (`Inductive`를 정의하기 전에 표기법을 "예약"해 두면 정의 안에서 그 표기법을 쓸 수 있습니다.)

#linked(73)[```coq
Reserved Notation "s =~ re" (at level 80).

Inductive exp_match {T} : list T → reg_exp T → Prop :=
  | MEmpty : [] =~ EmptyStr
  | MChar x : [x] =~ (Char x)
  | MApp s₁ re₁ s₂ re₂
             (H₁ : s₁ =~ re₁)
             (H₂ : s₂ =~ re₂)
           : (s₁ ++ s₂) =~ (App re₁ re₂)
  | MUnionL s₁ re₁ re₂
                (H₁ : s₁ =~ re₁)
              : s₁ =~ (Union re₁ re₂)
  | MUnionR s₂ re₁ re₂
                (H₂ : s₂ =~ re₂)
              : s₂ =~ (Union re₁ re₂)
  | MStar0 re : [] =~ (Star re)
  | MStarApp s₁ s₂ re
                 (H₁ : s₁ =~ re)
                 (H₂ : s₂ =~ (Star re))
               : (s₁ ++ s₂) =~ (Star re)

  where "s =~ re" := (exp_match s re).
```]

이 규칙들이 이 절 처음에 제시한 직관과 _완전히_ 같지는 않다는 점에 주목하세요. 첫째, 어떤 문자열도 `EmptySet`과 매치되지 않는다고 명시적으로 진술하는 규칙을 넣을 필요가 없습니다. 실제로 귀납적 정의의 구문은 그런 "부정 규칙"을 아예 _허용하지_ 않습니다. 그저 `EmptySet`이 어떤 문자열과 매치되게 만드는 규칙을 하나도 넣지 않았을 뿐입니다.

둘째, `Union`과 `Star`에 대해 제시한 직관은 각각 두 개의 생성자, 즉 `MUnionL` / `MUnionR`와 `MStar0` / `MStarApp`에 대응합니다. 이렇게 한 결과는 원래 직관과 논리적으로 동치이지만 Rocq에서 쓰기에는 더 편리합니다. `exp_match`의 재귀적 출현이 생성자의 직접적인 인자로 주어지므로 증거에 대한 귀납법을 수행하기가 더 쉽기 때문입니다. (아래의 `exp_match_ex₁`과 `exp_match_ex₂` 연습문제에서는 귀납적 선언에 주어진 생성자들이, 직관을 더 문자 그대로 옮겼을 때 나오는 생성자들과 실제로 동치임을 증명합니다.)

몇 가지 예로 이 규칙들을 살펴봅시다.

=== 예제 <lf-IndProp-lab277>

#linked(74)[```coq
Example reg_exp_ex₁ : [1] =~ Char 1.
Proof.
  apply MChar.
Qed.

Example reg_exp_ex₂ : [1; 2] =~ App (Char 1) (Char 2).
Proof.
  apply (MApp [1]).
  - apply MChar.
  - apply MChar.
Qed.
```]

(마지막 예제에서 `MApp`을 문자열 `[1]`에 직접 적용했다는 점에 주목하세요. 목표에 `[1]` `++` `[2]`가 아니라 `[1;` `2]`가 나와 있으므로, Rocq가 문자열을 어떻게 나눌지 스스로 알아낼 수 없기 때문입니다.)

`inversion`을 사용하면 어떤 문자열이 정규 표현식과 매치되지 _않음_을 보일 수도 있습니다.

#linked(75)[```coq
Example reg_exp_ex₃ : ¬ ([1; 2] =~ Char 1).
Proof.
  intros H. inversion H.
Qed.
```]

정규 표현식을 적는 데 쓸 보조 함수를 정의할 수 있습니다. `reg_exp_of_list` 함수는 인자로 받은 문자열과 정확히 매치되는 정규 표현식을 구성합니다.

#linked(76)[```coq
Fixpoint reg_exp_of_list {T} (l : list T) :=
  match l with
  | [] ⇒ EmptyStr
  | x :: l' ⇒ App (Char x) (reg_exp_of_list l')
  end.

Example reg_exp_ex₄ : [1; 2; 3] =~ reg_exp_of_list [1; 2; 3].
Proof.
  simpl. apply (MApp [1]).
  { apply MChar. }
  apply (MApp [2]).
  { apply MChar. }
  apply (MApp [3]).
  { apply MChar. }
  apply MEmpty.
Qed.
```]

`exp_match`에 관한 일반적인 사실도 증명할 수 있습니다. 예를 들어 다음 보조정리는 `re`와 매치되는 모든 문자열 `s`가 `Star` `re`와도 매치됨을 보여 줍니다.

#linked(77)[```coq
Lemma MStar1 :
  ∀ T s (re : reg_exp T) ,
    s =~ re →
    s =~ Star re.
Proof.
  intros T s re H.
  rewrite <- (app_nil_r _ s).
  apply MStarApp.
  - apply H.
  - apply MStar0.
Qed.
```]

(`app_nil_r`을 사용해 정리의 목표를 `MStarApp`이 기대하는 모양과 정확히 같게 바꾼 점에 유의하세요.)

==== 연습문제: 별 3개, 표준 (exp\_match\_ex₁) <lf-IndProp-lab278>

다음 보조정리들은 이 장의 처음에 제시한 매칭에 대한 직관을 형식적인 귀납적 정의로부터 얻을 수 있음을 보여 줍니다.

#linked(78)[```coq
Lemma EmptySet_is_empty : ∀ T (s : list T),
  ¬ (s =~ EmptySet).
Proof.
  (* 여기를 채우세요 *) Admitted.

Lemma MUnion' : ∀ T (s : list T) (re₁ re₂ : reg_exp T),
  s =~ re₁ ∨ s =~ re₂ →
  s =~ Union re₁ re₂.
Proof.
  (* 여기를 채우세요 *) Admitted.
```]

다음 보조정리는 #link(<lf-Poly>)[Poly] 장의 `fold` 함수를 사용해 진술되어 있습니다. `ss` `:` `list` `(list` `T)`가 문자열들의 나열 `s₁,` `...,` `sn`을 나타낸다면, `fold` `app` `ss` `[]`는 그것들을 모두 이어 붙인 결과입니다.

#linked(79)[```coq
Lemma MStar' : ∀ T (ss : list (list T)) (re : reg_exp T),
  (∀ s, In s ss → s =~ re) →
  fold app ss [] =~ Star re.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 2개, 표준, 선택 (EmptyStr\_not\_needed) <lf-IndProp-lab279>

사실 `EmptyStr` 생성자는 필요하지 않습니다. 빈 문자열과 매치되는 정규 표현식은 `Star`와 `EmptySet`으로도 정의할 수 있기 때문입니다.

#linked(80)[```coq
Definition EmptyStr' {T:Type} := @Star T (EmptySet).
```]

이 `EmptyStr'` 정의가 `EmptyStr` 생성자와 정확히 같은 문자열들과 매치됨을 진술하고 증명하세요.

```coq
(* 여기를 채우세요 *)
☐
```

`exp_match`의 정의는 재귀적 구조를 가지므로, 정규 표현식이 관련된 증명에서는 증거에 대한 귀납법이 자주 필요하리라고 예상할 수 있습니다.

예를 들어 우리의 단순한 설정에서 참인 다음의 직관적인 사실을 증명하고 싶다고 합시다. 문자열 `s`가 정규 표현식 `re`와 매치되면, `s`의 모든 원소는 `re`의 어딘가에 문자 리터럴로 나타나야 합니다.

이를 정리로 진술하기 위해, 먼저 정규 표현식에 나타나는 모든 문자를 나열하는 함수 `re_chars`를 정의합니다.

#linked(81)[```coq
Fixpoint re_chars {T} (re : reg_exp T) : list T :=
  match re with
  | EmptySet ⇒ []
  | EmptyStr ⇒ []
  | Char x ⇒ [x]
  | App re₁ re₂ ⇒ re_chars re₁ ++ re_chars re₂
  | Union re₁ re₂ ⇒ re_chars re₁ ++ re_chars re₂
  | Star re ⇒ re_chars re
  end.
```]

이제 주 정리입니다.

#linked(82)[```coq
Theorem in_re_match : ∀ T (s : list T) (re : reg_exp T) (x : T),
  s =~ re →
  In x s →
  In x (re_chars re).
Proof.
  intros T s re x Hmatch Hin.
  induction Hmatch
    as [| x'
        | s₁ re₁ s₂ re₂ Hmatch1 IH₁ Hmatch2 IH₂
        | s₁ re₁ re₂ Hmatch IH | s₂ re₁ re₂ Hmatch IH
        | re | s₁ s₂ re Hmatch1 IH₁ Hmatch2 IH₂].
  (* 수업 시간에 풀이함 *)
  - (* MEmpty *)
    simpl in Hin. destruct Hin.
  - (* MChar *)
    simpl. simpl in Hin.
    apply Hin.
  - (* MApp *)
    simpl.
```]

`MApp` 경우에서 흥미로운 일이 일어납니다. 귀납 가설을 _두 개_ 얻게 됩니다. 하나는 `x`가 (`re₁`과 매치되는) `s₁`에 나타날 때 적용되고, 다른 하나는 `x`가 (`re₂`와 매치되는) `s₂`에 나타날 때 적용됩니다.

#linked(83)[```coq
    rewrite In_app_iff in ×.
    destruct Hin as [Hin | Hin].
    + (* In x s1 *)
      left. apply (IH₁ Hin).
    + (* In x s2 *)
      right. apply (IH₂ Hin).
  - (* MUnionL *)
    simpl. rewrite In_app_iff.
    left. apply (IH Hin).
  - (* MUnionR *)
    simpl. rewrite In_app_iff.
    right. apply (IH Hin).
  - (* MStar0 *)
    destruct Hin.
  - (* MStarApp *)
    simpl.
```]

여기서도 귀납 가설이 두 개 생기는데, 이는 정규 표현식 `re`에 대한 귀납법이 아니라 `exp_match`의 증거에 대한 귀납법이 필요한 이유를 보여 줍니다. 정규 표현식에 대한 귀납법은 `re`와 매치되는 문자열에 대한 귀납 가설만 제공하므로, `s₂`가 `re`가 아니라 `Star` `re`와만 매치되는 `In` `x` `s₂` 경우에 대해서는 추론할 수 없을 것입니다.

#linked(84)[```coq
    rewrite In_app_iff in Hin.
    destruct Hin as [Hin | Hin].
    + (* In x s1 *)
      apply (IH₁ Hin).
    + (* In x s2 *)
      apply (IH₂ Hin).
Qed.
```]

==== 연습문제: 별 4개, 표준 (re\_not\_empty) <lf-IndProp-lab280>

정규 표현식이 어떤 문자열과 매치되는지 판정하는 재귀 함수 `re_not_empty`를 작성하세요. 그리고 그 함수가 올바름을 증명하세요.

#linked(85)[```coq
Fixpoint re_not_empty {T : Type} (re : reg_exp T) : bool
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Lemma re_not_empty_correct : ∀ T (re : reg_exp T),
  (∃ s, s =~ re) ↔ re_not_empty re = true.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

=== `remember` 택틱 <lf-IndProp-lab281>

`induction` 택틱의 혼란스러울 수 있는 특징 하나는, 충분히 일반적이지 않은 항에 대해서도 귀납법을 시도하도록 내버려 둔다는 것입니다. 그 결과 (`eqn:` 절 없이 쓴 `destruct`가 그럴 수 있듯이) 정보를 잃어버리고 증명을 끝낼 수 없게 됩니다. 예를 들어 보겠습니다.

#linked(86)[```coq
Lemma star_app: ∀ T (s₁ s₂ : list T) (re : reg_exp T),
  s₁ =~ Star re →
  s₂ =~ Star re →
  s₁ ++ s₂ =~ Star re.
Proof.
  intros T s₁ s₂ re H₁.
```]

그런데 `H₁`에 `inversion`만 해서는 재귀적인 경우들에서 그리 멀리 나아가지 못합니다. (직접 해 보세요!) 그러니 (증거에 대한) 귀납법이 필요합니다. 다음은 순진한 첫 번째 시도입니다.

```coq
  induction H₁
    as [|x'|s₁ re₁ s₂' re₂ Hmatch1 IH₁ Hmatch2 IH₂
        |s₁ re₁ re₂ Hmatch IH|re₁ s₂' re₂ Hmatch IH
        |re''|s₁ s₂' re'' Hmatch1 IH₁ Hmatch2 IH₂].
```

그런데 이제 (`exp_match`의 정의에서 예상할 수 있듯이) 일곱 가지 경우가 생기기는 하지만, `H₁`에 있던 아주 중요한 정보 하나를 잃어버렸습니다. 바로 `s₁`이 `Star` `re` 꼴의 무언가와 매치되었다는 사실입니다. 그래서 일곱 생성자 가운데 두 개(`MStar0`와 `MStarApp`)를 뺀 나머지는 모두 모순인데도, 이 정의의 일곱 생성자 _모두_에 대해 증명을 제시해야 합니다. `MEmpty` 같은 몇몇 생성자에 대해서는 여전히 증명을 해낼 수 있지만\...

```coq
  - (* MEmpty *)
    simpl. intros H. apply H.
```

\... 대부분의 경우는 막혀 버립니다. 예를 들어 `MChar`의 경우에는

```coq
s₂     =~ Char x' →
x'::s₂ =~ Char x'
```

를 보여야 하는데, 이는 분명히 불가능합니다.

```coq
  - (* MChar. *) intros H. simpl. (* 막혔습니다... *)
Abort.
```

여기서 문제는 Prop 가설에 대한 `induction`이 "완전히 일반적인" 가설, 즉 `Star` `re` 같은 더 구체적인 식이 아니라 변수만 인자로 갖는 가설에서만 제대로 동작한다는 것입니다.

(이 점에서 증거에 대한 `induction`은 `inversion`보다는 `eqn:` 없이 쓴 `destruct`에 더 가깝게 동작합니다.)

이 문제를 해결하는 한 가지 방법은, 어색하긴 하지만, 보조정리에 명시적인 등식 가설을 추가하여 문제가 되는 식을 "손으로 일반화"하는 것입니다.

#linked(87)[```coq
Lemma star_app: ∀ T (s₁ s₂ : list T) (re re' : reg_exp T),
  re' = Star re →
  s₁ =~ re' →
  s₂ =~ Star re →
  s₁ ++ s₂ =~ Star re.
```]

이제 첫 번째 가설의 인자가 충분히 일반적이므로 증거에 대한 귀납법을 바로 수행할 수 있습니다. 즉 문맥에 있는 등식 `re'` `=` `Star` `re`을 역전하여 대부분의 경우를 해치울 수 있습니다. 이 방법이 통하기는 하지만 보조정리의 진술이 좀 지저분해집니다. 다행히 더 좋은 방법이 있습니다\...

```coq
Abort.
```

`remember` `e` `as` `x` `eqn:Eq` 택틱은 Rocq가 (1) 식 `e`가 나타나는 모든 곳을 변수 `x`로 바꾸고 (2) 등식 `Eq` `:` `x` `=` `e`를 문맥에 추가하도록 합니다. 이것을 사용해 위의 결과를 보이는 방법은 다음과 같습니다.

#linked(88)[```coq
Lemma star_app: ∀ T (s₁ s₂ : list T) (re : reg_exp T),
  s₁ =~ Star re →
  s₂ =~ Star re →
  s₁ ++ s₂ =~ Star re.
Proof.
  intros T s₁ s₂ re H₁.
  remember (Star re) as re' eqn:Eq.
```]

이제 `Eq` `:` `re'` `=` `Star` `re`가 생겼습니다.

```coq
  induction H₁
    as [|x'|s₁ re₁ s₂' re₂ Hmatch1 IH₁ Hmatch2 IH₂
        |s₁ re₁ re₂ Hmatch IH|re₁ s₂' re₂ Hmatch IH
        |re''|s₁ s₂' re'' Hmatch1 IH₁ Hmatch2 IH₂].
```

대부분의 경우에 `Eq`가 모순이므로 곧바로 결론을 낼 수 있습니다.

```coq
  - (* MEmpty *)  discriminate.
  - (* MChar *)   discriminate.
  - (* MApp *)    discriminate.
  - (* MUnionL *) discriminate.
  - (* MUnionR *) discriminate.
```

흥미로운 경우는 `Star`에 대응하는 경우들입니다.

#linked(89)[```coq
  - (* MStar0 *)
    intros H. apply H.

  - (* MStarApp *)
    intros H₁. rewrite <- app_assoc.
    apply MStarApp.
    + apply Hmatch1.
    + apply IH₂.
      × apply Eq.
      × apply H₁.
```]

`MStarApp` 경우의 귀납 가설 `IH₂`에는 `remember`가 만든 등식 때문에 생긴 추가 전제 `Star` `re''` `=` `Star` `re`가 들어 있다는 점에 유의하세요.

```coq
Qed.
```

==== 연습문제: 별 4개, 표준, 선택 (exp\_match\_ex₂) <lf-IndProp-lab282>

아래의 `MStar''` 보조정리는 (그 역인 위의 `MStar'` 연습문제와 함께) `Star`에 대한 우리의 `exp_match` 정의가 앞에서 제시한 비형식적인 정의와 동치임을 보여 줍니다.

#linked(90)[```coq
Lemma MStar'' : ∀ T (s : list T) (re : reg_exp T),
  s =~ Star re →
  ∃ ss : list (list T),
    s = fold app ss []
    ∧ ∀ s', In s' ss → s' =~ re.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

=== "약한" 펌핑 보조정리 <lf-IndProp-lab283>

정규 표현식 이론에서 처음 만나는 정말 흥미로운 정리 가운데 하나는 이른바 _펌핑 보조정리_(pumping lemma)입니다. 비형식적으로 말하면, 정규 표현식 `re`와 매치되는 충분히 긴 문자열 `s`는 `s`의 가운데 어느 부분을 임의의 횟수만큼 반복하여 "펌핑"할 수 있고, 그렇게 만든 새 문자열도 `re`와 매치된다는 정리입니다. 간단하게 하기 위해 이 연습에서는 오토마타 이론 강의에서 보통 진술하는 것보다 조금 약한 정리를 다룹니다. 그래서 이름이 `weak_pumping`입니다. 더 강한 정리는 아래에 있습니다.

시작하려면 "충분히 길다"는 것을 정의해야 합니다. 우리는 구성적 논리 안에서 작업하고 있으므로, 각 정규 표현식 `re`마다 "펌핑 가능성"을 보장하는 문자열 `s`의 최소 길이를 실제로 _계산_할 수 있어야 합니다.

#linked(91)[```coq
Module Pumping.

Fixpoint pumping_constant {T} (re : reg_exp T) : nat :=
  match re with
  | EmptySet ⇒ 1
  | EmptyStr ⇒ 1
  | Char _ ⇒ 2
  | App re₁ re₂ ⇒
      pumping_constant re₁ + pumping_constant re₂
  | Union re₁ re₂ ⇒
      pumping_constant re₁ + pumping_constant re₂
  | Star r ⇒ pumping_constant r
  end.
```]

아래의 펌핑 보조정리를 증명할 때 펌핑 상수에 관한 다음 보조정리들이 유용할 수 있습니다.

#linked(92)[```coq
Lemma pumping_constant_ge_1 :
  ∀ T (re : reg_exp T),
    pumping_constant re ≥ 1.
Proof.
  intros T re. induction re.
  - (* EmptySet *)
    apply le_n.
  - (* EmptyStr *)
    apply le_n.
  - (* Char *)
    apply le_S. apply le_n.
  - (* App *)
    simpl.
    apply le_trans with (n:=pumping_constant re₁).
    apply IHre1. apply le_plus_l.
  - (* Union *)
    simpl.
    apply le_trans with (n:=pumping_constant re₁).
    apply IHre1. apply le_plus_l.
  - (* Star *)
    simpl. apply IHre.
Qed.

Lemma pumping_constant_0_false :
  ∀ T (re : reg_exp T),
    pumping_constant re = 0 → False.
Proof.
  intros T re H.
  assert (Hp₁ : pumping_constant re ≥ 1).
  { apply pumping_constant_ge_1. }
  rewrite H in Hp₁. inversion Hp₁.
Qed.
```]

다음으로, 문자열을 몇 번 반복하는(자기 자신에 이어 붙이는) 보조 함수를 정의해 두면 유용합니다.

#linked(93)[```coq
Fixpoint napp {T} (n : nat) (l : list T) : list T :=
  match n with
  | 0 ⇒ []
  | S n' ⇒ l ++ napp n' l
  end.
```]

이 보조 보조정리도 펌핑 보조정리를 증명할 때 유용할 수 있습니다.

#linked(94)[```coq
Lemma napp_plus: ∀ T (n m : nat) (l : list T),
  napp (n + m) l = napp n l ++ napp m l.
Proof.
  intros T n m l.
  induction n as [|n IHn].
  - reflexivity.
  - simpl. rewrite IHn, app_assoc. reflexivity.
Qed.

Lemma napp_star :
  ∀ T m s₁ s₂ (re : reg_exp T),
    s₁ =~ re → s₂ =~ Star re →
    napp m s₁ ++ s₂ =~ Star re.
Proof.
  intros T m s₁ s₂ re Hs₁ Hs₂.
  induction m.
  - simpl. apply Hs₂.
  - simpl. rewrite <- app_assoc.
    apply MStarApp.
    + apply Hs₁.
    + apply IHm.
Qed.
```]

(약한) 펌핑 보조정리 자체는 다음과 같이 말합니다. `s` `=~` `re`이고 `s`의 길이가 `re`의 펌핑 상수 이상이면, `s`를 세 부분 문자열 `s₁` `++` `s₂` `++` `s₃`로 나누되, `s₂`를 몇 번 반복하든 그 결과를 `s₁`, `s₃`과 합치면 여전히 `re`와 매치되도록 나눌 수 있습니다. `s₂`가 빈 문자열이 아니라는 것도 보장되므로, 이로써 `re`와 매치되는 문자열을 원하는 만큼 길게 만들어 내는 (구성적인!) 방법을 얻습니다.

이 증명은 꽤 길기 때문에, 다루기 쉽도록 여러 개의 하위 증명으로 나누고 그것들을 조립해 주 보조정리를 증명하도록 했습니다.

여러분이 할 일은 주 보조정리가 의존하는 보조 보조정리들의 증명을 완성하는 것입니다. 이 장 앞부분의 선택 연습문제에 있던 `le`에 관한 보조정리 몇 개, 특히 `lt_ge_cases`와 `plus_le`가 여기서 유용할 수 있습니다.

==== 연습문제: 별 2개, 표준 (weak\_pumping\_char) <lf-IndProp-lab284>

#linked(95)[```coq
Lemma weak_pumping_char : ∀ (T : Type) (x : T),
  pumping_constant (Char x) ≤ length [x] →
  ∃ s₁ s₂ s₃ : list T,
    [x] = s₁ ++ s₂ ++ s₃ ∧
    s₂ ≠ [ ] ∧
    (∀ m : nat, s₁ ++ napp m s₂ ++ s₃ =~ Char x).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 3개, 표준 (weak\_pumping\_app) <lf-IndProp-lab285>

#linked(96)[```coq
Lemma weak_pumping_app : ∀ (T : Type)
                         (s₁ s₂ : list T) (re₁ re₂ : reg_exp T),
  s₁ =~ re₁ →
  s₂ =~ re₂ →
  (pumping_constant re₁ ≤ length s₁ →
  ∃ s₂ s₃ s₄ : list T,
    s₁ = s₂ ++ s₃ ++ s₄ ∧
    s₃ ≠ [ ] ∧
    (∀ m : nat, s₂ ++ napp m s₃ ++ s₄ =~ re₁)) →
  (pumping_constant re₂ ≤ length s₂ →
    ∃ s₁ s₃ s₄ : list T,
      s₂ = s₁ ++ s₃ ++ s₄ ∧
      s₃ ≠ [ ] ∧
      (∀ m : nat, s₁ ++ napp m s₃ ++ s₄ =~ re₂)) →
  pumping_constant (App re₁ re₂) ≤ length (s₁ ++ s₂) →
  ∃ s₀ s₃ s₄ : list T,
    s₁ ++ s₂ = s₀ ++ s₃ ++ s₄ ∧
    s₃ ≠ [ ] ∧
    (∀ m : nat, s₀ ++ napp m s₃ ++ s₄ =~ App re₁ re₂).
Proof.
  simpl. intros T s₁ s₂ re₁ re₂ Hmatch1 Hmatch2 IH₁ IH₂ Hlen.
  assert (H : pumping_constant re₁ ≤ length s₁ ∨
              pumping_constant re₂ ≤ length s₂).
  {
    (* 여기를 채우세요 *) admit.
  }
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 3개, 표준 (weak\_pumping\_union\_l) <lf-IndProp-lab286>

#linked(97)[```coq
Lemma weak_pumping_union_l : ∀ T (s₁ : list T) (re₁ re₂ : reg_exp T),
  s₁ =~ re₁ →
  (pumping_constant re₁ ≤ length s₁ →
    ∃ s₂ s₃ s₄ : list T,
      s₁ = s₂ ++ s₃ ++ s₄ ∧
      s₃ ≠ [ ] ∧
      (∀ m : nat, s₂ ++ napp m s₃ ++ s₄ =~ re₁)) →
  pumping_constant (Union re₁ re₂) ≤ length s₁ →
  ∃ s₀ s₂ s₃ : list T,
    s₁ = s₀ ++ s₂ ++ s₃ ∧
    s₂ ≠ [ ] ∧
    (∀ m : nat, s₀ ++ napp m s₂ ++ s₃ =~ Union re₁ re₂).
Proof.
  simpl. intros T s₁ re₁ re₂ Hmatch IH Hlen.
  assert (H : pumping_constant re₁ ≤ length s₁).
  {
    (* 여기를 채우세요 *) admit.
  }
  (* 여기를 채우세요 *) Admitted.
☐
```]

#linked(98)[```coq
Lemma weak_pumping_union_r : ∀ T (s₂ : list T) (re₁ re₂ : reg_exp T),
  s₂ =~ re₂ →
  (pumping_constant re₂ ≤ length s₂ →
    ∃ s₁ s₃ s₄ : list T,
      s₂ = s₁ ++ s₃ ++ s₄ ∧
      s₃ ≠ [ ] ∧
      (∀ m : nat, s₁ ++ napp m s₃ ++ s₄ =~ re₂)) →
  pumping_constant (Union re₁ re₂) ≤ length s₂ →
  ∃ s₁ s₀ s₃ : list T,
    s₂ = s₁ ++ s₀ ++ s₃ ∧
    s₀ ≠ [ ] ∧
    (∀ m : nat, s₁ ++ napp m s₀ ++ s₃ =~ Union re₁ re₂).
Proof.
  (* 앞의 것과 대칭적입니다... *)
  (* 여기를 채우세요 *) Admitted.
```]

==== 연습문제: 별 2개, 표준, 선택 (weak\_pumping\_star\_zero) <lf-IndProp-lab287>

#linked(99)[```coq
Lemma weak_pumping_star_zero : ∀ T (re : reg_exp T),
  pumping_constant (Star re) ≤ @length T [] →
  ∃ s₁ s₂ s₃ : list T,
    [ ] = s₁ ++ s₂ ++ s₃ ∧
    s₂ ≠ [ ] ∧
    (∀ m : nat, s₁ ++ napp m s₂ ++ s₃ =~ Star re).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 4개, 표준, 선택 (weak\_pumping\_star\_app) <lf-IndProp-lab288>

(여기서는 `plus_le_cases` 보조정리도 필요할 수 있습니다.)

#linked(100)[```coq
Lemma weak_pumping_star_app : ∀ T (s₁ s₂ : list T) (re : reg_exp T),
  s₁ =~ re →
  s₂ =~ Star re →
  (pumping_constant re ≤ length s₁ →
    ∃ s₂ s₃ s₄ : list T,
      s₁ = s₂ ++ s₃ ++ s₄
      ∧ s₃ ≠ [ ] ∧
      (∀ m : nat, s₂ ++ napp m s₃ ++ s₄ =~ re)) →
  (pumping_constant (Star re) ≤ length s₂ →
    ∃ s₁ s₃ s₄ : list T,
      s₂ = s₁ ++ s₃ ++ s₄ ∧
      s₃ ≠ [ ] ∧
      (∀ m : nat, s₁ ++ napp m s₃ ++ s₄ =~ Star re)) →
  pumping_constant (Star re) ≤ length (s₁ ++ s₂) →
  ∃ s₀ s₃ s₄ : list T,
    s₁ ++ s₂ = s₀ ++ s₃ ++ s₄ ∧
    s₃ ≠ [ ] ∧
    (∀ m : nat, s₀ ++ napp m s₃ ++ s₄ =~ Star re).
Proof.
  simpl. intros T s₁ s₂ re Hmatch1 Hmatch2 IH₁ IH₂ Hlen.
  rewrite app_length in ×.
  assert (Hs1re₁ : length s₁ = 0
                ∨ (length s₁ ≠ 0 ∧ length s₁ < pumping_constant re)
                ∨ pumping_constant re ≤ length s₁).
  {
    destruct s₁ as [| h s₁'].
    - (* 여기를 채우세요 *) admit.
    - (* 여기를 채우세요 *) admit.
  }
  (* 여기를 채우세요 *) Admitted.
☐
```]

#linked(101)[```coq
Lemma weak_pumping : ∀ T (re : reg_exp T) s,
  s =~ re →
  pumping_constant re ≤ length s →
  ∃ s₁ s₂ s₃,
    s = s₁ ++ s₂ ++ s₃ ∧
    s₂ ≠ [] ∧
    ∀ m, s₁ ++ napp m s₂ ++ s₃ =~ re.
Proof.
  intros T re s Hmatch.
  induction Hmatch
    as [ | x | s₁ re₁ s₂ re₂ Hmatch1 IH₁ Hmatch2 IH₂
       | s₁ re₁ re₂ Hmatch IH | s₂ re₁ re₂ Hmatch IH
       | re | s₁ s₂ re Hmatch1 IH₁ Hmatch2 IH₂ ].
  - (* MEmpty *)
    simpl. intros contra. inversion contra.
  - apply weak_pumping_char.
  - apply weak_pumping_app; assumption.
  - apply weak_pumping_union_l; assumption.
  - apply weak_pumping_union_r; assumption.
  - apply weak_pumping_star_zero.
  - apply weak_pumping_star_app; assumption.
Qed.
```]

=== (강한) 펌핑 보조정리 <lf-IndProp-lab289>

==== 연습문제: 별 5개, 고급, 선택 (pumping) <lf-IndProp-lab290>

이제 흔히 보는 형태의 펌핑 보조정리입니다. `s₂` `≠` `[]`을 요구하는 것에 더해, `length` `s₁` `+` `length` `s₂` `≤` `pumping_constant` `re`라는 주장까지 포함하도록 결과를 강화합니다.

#linked(102)[```coq
Lemma pumping : ∀ T (re : reg_exp T) s,
  s =~ re →
  pumping_constant re ≤ length s →
  ∃ s₁ s₂ s₃,
    s = s₁ ++ s₂ ++ s₃ ∧
    s₂ ≠ [] ∧
    length s₁ + length s₂ ≤ pumping_constant re ∧
    ∀ m, s₁ ++ napp m s₂ ++ s₃ =~ re.
```]

아래에 weak\_pumping의 증명을 복사해 오면 좋을 것입니다.

#linked(103)[```coq
Proof.
  intros T re s Hmatch.
  induction Hmatch
    as [ | x | s₁ re₁ s₂ re₂ Hmatch1 IH₁ Hmatch2 IH₂
       | s₁ re₁ re₂ Hmatch IH | s₂ re₁ re₂ Hmatch IH
       | re | s₁ s₂ re Hmatch1 IH₁ Hmatch2 IH₂ ].
  - (* MEmpty *)
    simpl. intros contra. inversion contra.
  (* 여기를 채우세요 *) Admitted.

End Pumping.
☐
```]

== 사례 연구: 리플렉션 개선하기 <lf-IndProp-lab291>

#link(<lf-Logic>)[Logic] 장에서 보았듯이, 불리언 계산을 `Prop`의 진술과 연관 지어야 할 때가 있습니다. 하지만 거기서 했던 방식으로 이 변환을 하면 증명 스크립트가 지루해질 수 있습니다. 다음 정리의 증명을 살펴봅시다.

#linked(104)[```coq
Theorem filter_not_empty_In : ∀ n l,
  filter (fun x ⇒ n =? x) l ≠ [] → In n l.
Proof.
  intros n l. induction l as [|m l' IHl'].
  - (* l = nil *)
    simpl. intros H. apply H. reflexivity.
  - (* l = m :: l' *)
    simpl. destruct (n =? m) eqn:H.
    + (* n =? m = true *)
      intros _. rewrite eqb_eq in H.
      rewrite H. left. reflexivity.
    + (* n =? m = false *)
      intros H'. right. apply IHl'. apply H'.
Qed.
```]

`destruct` 뒤의 첫 번째 갈래에서는 `n` `=?` `m`을 분해할 때 생긴 등식에 `eqb_eq` 보조정리를 명시적으로 적용해 가정 `n` `=?` `m` `=` `true`를 가정 `n` `=` `m`으로 바꿉니다. 그런 다음에야 이 가정으로 `rewrite`하여 이 경우를 마무리할 수 있었습니다.

`n` `=?` `m`에 대해 더 나은 경우 분석 원리를 내놓는 귀납적 명제를 정의하면 이런 추론을 간결하게 만들 수 있습니다. 이 원리는 대개 쓰기 전에 손을 좀 봐야 하는 가정 `(n` `=?` `m)` `=` `true`를 만드는 대신, 우리가 정말로 필요로 하는 가정 `n` `=` `m`을 곧바로 줍니다.

#link(<lf-Logic>)[Logic]에서 도입한 용어를 따라, 이것을 "수의 동등성에 대한 리플렉션 원리"라고 부르고, 불리언 `n` `=?` `m`이 명제 `n` `=` `m`에 _반영된다_(reflected in)고 말합니다.

#linked(105)[```coq
Inductive reflect (P : Prop) : bool → Prop :=
  | ReflectT (H :   P) : reflect P true
  | ReflectF (H : ¬ P) : reflect P false.
```]

`reflect` 성질은 명제 `P`와 불리언 `b`라는 두 인자를 받습니다. 이 성질은 성질 `P`가 불리언 `b`를 _반영한다_(직관적으로 말하면 그것과 동치이다)고 진술합니다. 즉 `P`는 `b` `=` `true`일 때 그리고 그때에만 성립합니다.

이를 확인하려면, 정의에 따라 `reflect` `P` `true`의 증거를 만드는 유일한 방법은 `P`를 보인 다음 `ReflectT` 생성자를 사용하는 것뿐임에 주목하세요. 이 진술을 역전하면, `reflect` `P` `true`의 증명으로부터 `P`의 증거를 뽑아낼 수 있다는 뜻이 됩니다.

마찬가지로 `reflect` `P` `false`를 보이는 유일한 방법은 `¬` `P`의 증거에 `ReflectF` 생성자를 붙이는 것입니다.

이 관찰을 활용하기 위해, 먼저 진술 `P` `↔` `b` `=` `true`와 `reflect` `P` `b`가 실제로 동치임을 증명합니다. 먼저 왼쪽에서 오른쪽으로의 함의입니다.

#linked(106)[```coq
Theorem iff_reflect : ∀ P b, (P ↔ b = true) → reflect P b.
Proof.
  (* 수업 시간에 풀이함 *)
  intros P b H. destruct b eqn:Eb.
  - apply ReflectT. rewrite H. reflexivity.
  - apply ReflectF. rewrite H. intros H'. discriminate.
Qed.
```]

이제 오른쪽에서 왼쪽으로의 함의를 여러분이 증명해 보세요.

=== 연습문제: 별 2개, 표준, 특히 유용 (reflect\_iff) <lf-IndProp-lab292>

#linked(107)[```coq
Theorem reflect_iff : ∀ P b, reflect P b → (P ↔ b = true).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

따라서 `reflect`를 보통의 "필요충분조건" 연결사의 변형으로 생각할 수 있습니다. `reflect`의 장점은 `reflect` `P` `b` 꼴의 가설이나 보조정리를 분해하면 `b`에 대한 경우 분석을 하면서 _동시에_ 두 갈래에 적절한 가설(첫 번째 하위 목표에는 `P`, 두 번째에는 `¬` `P`)을 만들어 낼 수 있다는 것입니다.

`reflect`를 사용해 `filter_not_empty_In`의 증명을 더 매끄럽게 만들어 봅시다.

먼저 `eqb_eq` 보조정리를 `reflect`를 써서 다시 진술합니다.

#linked(108)[```coq
Lemma eqb_spec : ∀ n m, reflect (n = m) (n =? m).
Proof.
  intros n m. apply iff_reflect. rewrite eqb_eq. reflexivity.
Qed.
```]

이제 `filter_not_empty_In`의 증명은 다음과 같습니다. 앞서 이 정리를 증명할 때 쓴 `destruct`와 `rewrite` 호출이 여기서는 `destruct` 호출 하나로 합쳐졌다는 점에 주목하세요.

(이를 분명히 확인하려면 `filter_not_empty_In`의 두 증명을 Rocq로 실행해 보고, `destruct`의 첫 번째 경우가 시작될 때 증명 상태가 어떻게 다른지 관찰해 보세요.)

#linked(109)[```coq
Theorem filter_not_empty_In' : ∀ n l,
  filter (fun x ⇒ n =? x) l ≠ [] →
  In n l.
Proof.
  intros n l. induction l as [|m l' IHl'].
  - (* l =  *)
    simpl. intros H. apply H. reflexivity.
  - (* l = m :: l' *)
    simpl. destruct (eqb_spec n m) as [EQnm | NEQnm].
    + (* n = m *)
      intros _. rewrite EQnm. left. reflexivity.
    + (* n <> m *)
      intros H'. right. apply IHl'. apply H'.
Qed.
```]

=== 연습문제: 별 3개, 표준, 특히 유용 (eqb\_spec\_practice) <lf-IndProp-lab293>

위에서처럼 `eqb_spec`을 사용해 다음을 증명하세요.

#linked(110)[```coq
Fixpoint count n l :=
  match l with
  | [] ⇒ 0
  | m :: l' ⇒ (if n =? m then 1 else 0) + count n l'
  end.

Theorem eqb_spec_practice : ∀ n l,
  count n l = 0 → ~(In n l).
Proof.
  intros n l Hcount. induction l as [| m l' IHl'].
  (* 여기를 채우세요 *) Admitted.
☐
```]

이 작은 예에서는 리플렉션 덕분에 얻는 편리함이 크지 않지만, 더 큰 개발에서는 `reflect`를 일관되게 사용하면 증명 스크립트가 눈에 띄게 짧고 명료해지는 경우가 많습니다. 뒤의 장들과 _Programming Language Foundations_에서 훨씬 많은 예를 보게 될 것입니다.

`reflect`를 이렇게 사용하는 방식은 _SSReflect_를 통해 널리 알려졌습니다. SSReflect는 4색 정리와 Feit-Thompson 정리를 비롯한 중요한 수학적 결과를 형식화하는 데 쓰인 Rocq 라이브러리입니다. SSReflect라는 이름은 _small-scale reflection_(소규모 리플렉션)의 줄임말로, 작은 증명 단계를 불리언 계산으로 바꾸어 간결하게 만들기 위해 리플렉션을 곳곳에 사용하는 것을 말합니다.
],
  // 추가 연습문제
  "nostutter": [
=== 연습문제: 별 3개, 표준, 특히 유용 (nostutter\_defn) <lf-IndProp-lab295>

성질의 귀납적 정의를 정식화하는 것은 이 과정에서 필요한 중요한 기술입니다. 이 연습문제는 아무 도움 없이 풀어 보세요.

리스트에 같은 원소가 연달아 반복되면 그 리스트가 "말을 더듬는다"(stutter)고 합시다. (이는 중복 원소가 없다는 것과는 다릅니다. 수열 `[1;4;1]`에는 원소 `1`이 두 번 나오지만 더듬지는 않습니다.) 성질 "`nostutter` `mylist`"는 `mylist`가 더듬지 않는다는 뜻입니다. `nostutter`의 귀납적 정의를 정식화하세요.

#linked(111)[```coq
Inductive nostutter {X:Type} : list X → Prop :=
 (* 여기를 채우세요 *)
.
```]
],
  "연습문제 nostutter_defn": body => body,
  "NoStutter": none,
  "추가 연습문제 1": none,
  "test_nostutter_1": [
#linked(112)[```coq
Example test_nostutter_1: nostutter [3;1;4;1;5;6].
(* 여기를 채우세요 *) Admitted.
(*
  Proof. repeat constructor; apply eqb_neq; auto.
  Qed.
*)

Example test_nostutter_2:  nostutter (@nil nat).
(* 여기를 채우세요 *) Admitted.
(*
  Proof. repeat constructor; apply eqb_neq; auto.
  Qed.
*)

Example test_nostutter_3:  nostutter [5].
(* 여기를 채우세요 *) Admitted.
(*
  Proof. repeat constructor; auto. Qed.
*)

Example test_nostutter_4:      not (nostutter [3;1;1;4]).
(* 여기를 채우세요 *) Admitted.
(*
  Proof. intro.
  repeat match goal with
    h: nostutter _ ⊢ _ => inversion h; clear h; subst
  end.
  contradiction; auto. Qed.
*)

(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_nostutter : option (nat×string) := None.
☐
```]

=== 연습문제: 별 4개, 고급 (filter\_challenge) <lf-IndProp-lab296>

`Poly` 장에서 정의한 `filter`가 추상적인 명세에 들어맞음을 증명해 봅시다. 비형식적으로 말로 풀어 쓴 명세는 다음과 같습니다.

리스트 `l`이 `l₁`과 `l₂`의 원소를 모두 똑같이 포함하되 `l₁`과 `l₂`에서와 같은 순서로, 다만 서로 끼워 넣어진 채로 포함하면, `l`을 `l₁`과 `l₂`의 "순서 보존 병합"이라고 합니다. 예를 들어

```coq
[1;4;6;2;3]
```

은

```coq
[1;6;2]
```

와

```coq
[4;3].
```

의 순서 보존 병합입니다. 이제 집합 `X`, 함수 `test:` `X→bool`, 그리고 타입이 `list` `X`인 리스트 `l`이 있다고 합시다. 또한 `l`이 두 리스트 `l₁`과 `l₂`의 순서 보존 병합이며, `l₁`의 모든 항목은 `test`를 만족하고 `l₂`의 어떤 항목도 test를 만족하지 않는다고 합시다. 그러면 `filter` `test` `l` `=` `l₁`입니다.

먼저 한 리스트가 다른 두 리스트의 병합이라는 것이 무슨 뜻인지 정의하세요. `Fixpoint`가 아니라 귀납적 관계로 정의해야 합니다.

#linked(113)[```coq
Inductive merge {X:Type} : list X → list X → list X → Prop :=
(* 여기를 채우세요 *)
.

Theorem merge_filter : ∀ (X : Set) (test: X→bool) (l l₁ l₂ : list X),
  merge l₁ l₂ l →
  All (fun n ⇒ test n = true) l₁ →
  All (fun n ⇒ test n = false) l₂ →
  filter test l = l₁.
Proof.
  (* 여기를 채우세요 *) Admitted.

(* 여기를 채우세요 *)
☐
```]

=== 연습문제: 별 5개, 고급, 선택 (filter\_challenge\_2) <lf-IndProp-lab297>

`filter`의 동작을 규정하는 또 다른 방법은 다음과 같습니다. `l`의 부분 수열 가운데 모든 원소에 대해 `test`가 `true`로 평가되는 성질을 가진 것들 중에서 `filter` `test` `l`이 가장 깁니다. 이 주장을 형식화하고 증명하세요.

```coq
(* 여기를 채우세요 *)
☐
```

=== 연습문제: 별 4개, 표준, 선택 (palindromes) <lf-IndProp-lab298>
],
  "연습문제 palindromes": body => body,
  "추가 연습문제 2": [
- 회문이라는 것이 무슨 뜻인지 담아내는 `list` `X` 위의 귀납적 명제 `pal`을 정의하세요. (힌트: 경우가 세 개 필요합니다.

- 다음을 증명하세요(`pal_app_rev`).

  ```coq
  ∀ l, pal (l ++ rev l).
  ```

- 다음을 증명하세요(`pal_rev`).

  ```coq
  ∀ l, pal l → l = rev l.
  ```
],
  "Pal": none,
  "pal": [
```coq
∀ l, l = rev l → pal l
```

#linked(114)[```coq
Inductive pal {X:Type} : list X → Prop :=
(* 여기를 채우세요 *)
.

Theorem pal_app_rev : ∀ (X:Type) (l : list X),
  pal (l ++ (rev l)).
Proof.
  (* 여기를 채우세요 *) Admitted.

Theorem pal_rev : ∀ (X:Type) (l: list X) , pal l → l = rev l.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

=== 연습문제: 별 5개, 표준, 선택 (palindrome\_converse) <lf-IndProp-lab299>

이번에도 증거가 없기 때문에 반대 방향은 훨씬 어렵습니다. 앞 연습문제에서 정의한 `pal`을 사용해 다음을 증명하세요.

```coq
∀ l, l = rev l → pal l.
```

#linked(115)[```coq
Theorem palindrome_converse: ∀ {X: Type} (l: list X),
    l = rev l → pal l.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

=== 연습문제: 별 4개, 고급, 선택 (NoDup) <lf-IndProp-lab300>

값 `x`가 리스트 `l`에 적어도 한 번 나타난다고 단언하는, `Logic` 장의 `In` 성질 정의를 떠올려 봅시다.

#linked(116)[```coq
   Fixpoint In (A : Type) (x : A) (l : list A) : Prop :=
     match l with
     | [] ⇒ False
     | x' :: l' ⇒ x' = x ∨ In A x l'
     end.
```]

첫 번째 할 일은 `In`을 사용해 명제 `disjoint` `X` `l₁` `l₂`를 정의하는 것입니다. 이 명제는 `l₁`과 `l₂`가 공통 원소가 없는 (원소 타입이 X인) 리스트일 때 정확히 그때 증명 가능해야 합니다.

```coq
(* 여기를 채우세요 *)
```

다음으로 `In`을 사용해 귀납적 명제 `NoDup` `X` `l`을 정의하세요. 이 명제는 `l`이 모든 원소가 서로 다른 (원소 타입이 `X`인) 리스트일 때 정확히 그때 증명 가능해야 합니다. 예를 들어 `NoDup` `nat` `[1;2;3;4]`와 `NoDup` `bool` `[]`은 증명 가능해야 하고, `NoDup` `nat` `[1;2;1]`과 `NoDup` `bool` `[true;true]`는 증명 가능하지 않아야 합니다.

```coq
(* 여기를 채우세요 *)
```
],
  "연습문제 NoDup": body => body,
  "Disjoint": none,
  "manual_grade_for_NoDup_disjoint_etc": [
#linked(117)[```coq
(* 여기를 채우세요 *)

(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_NoDup_disjoint_etc : option (nat×string) := None.
☐
```]

=== 연습문제: 별 5개, 고급, 선택 (pigeonhole\_principle) <lf-IndProp-lab301>

_비둘기집 원리_(pigeonhole principle)는 세기에 관한 기본적인 사실을 말합니다. `n`개보다 많은 물건을 `n`개의 비둘기집에 나누어 넣으면, 어떤 비둘기집에는 적어도 두 개의 물건이 들어 있어야 한다는 것입니다. 흔히 그렇듯이, 수에 관한 이 겉보기에 자명한 사실을 증명하려면 자명하지 않은 장치가 필요한데, 이제 우리에게는 그만한 장치가 있습니다\...
],
  "연습문제 pigeonhole_principle": body => body,
  "in_split": [
먼저 쉽고 유용한 보조정리를 증명하세요.

#linked(118)[```coq
Lemma in_split : ∀ (X:Type) (x:X) (l:list X),
  In x l →
  ∃ l₁ l₂, l = l₁ ++ x :: l₂.
Proof.
  (* 여기를 채우세요 *) Admitted.
```]

이제 `repeats` `X` `l`이 `l`에 (타입 `X`의) 원소가 적어도 하나 반복해 들어 있음을 단언하도록 성질 `repeats`를 정의하세요.

#linked(119)[```coq
Inductive repeats {X:Type} : list X → Prop :=
  (* 여기를 채우세요 *)
.

(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_check_repeats : option (nat×string) := None.
```]
],
  "pigeonhole_principle": none,
  "string": [
`excluded_middle` 가설을 사용해 `In`이 결정 가능함을, 즉 `∀` `x` `l,` `(In` `x` `l)` `∨` `¬` `(In` `x` `l)`임을 보이면 이 증명이 훨씬 쉬워집니다. 하지만 `In`이 결정 가능하다고 가정하지 _않고도_ 증명을 해낼 수 있습니다. 그렇게 해낸다면 `excluded_middle` 가설은 필요 없을 것입니다.

#linked(120)[```coq
Theorem pigeonhole_principle: excluded_middle →
  ∀ (X:Type) (l₁  l₂:list X),
  (∀ x, In x l₁ → In x l₂) →
  length l₂ < length l₁ →
  repeats l₁.
Proof.
  intros EM X l₁. induction l₁ as [|x l₁' IHl1'].
  (* 여기를 채우세요 *) Admitted.
☐
```]

=== 확장 연습문제: 검증된 정규 표현식 매처 <lf-IndProp-lab302>

지금까지 정규 표현식과 다형적 리스트에 대한 매치 관계를 정의했습니다. 이런 정의를 사용하면 주어진 정규 표현식이 주어진 문자열과 매치됨을 손으로 증명할 수는 있지만, 매치 여부를 자동으로 판정하도록 실행할 수 있는 프로그램을 얻지는 못합니다.

매치 관계의 증거를 구성하는 귀납적 규칙들의 정의를, 주어진 정규 표현식에 대해 재귀하면서 그 관계를 반영하는 재귀 함수의 경우들로 옮길 수 있으리라고 기대하는 것도 무리는 아닙니다. 하지만 주어진 정규 표현식이 Rocq가 인식하는 재귀 변수가 되도록 그런 함수를 정의하는 것은 간단해 보이지 않습니다. 그 결과 Rocq는 그 함수가 항상 종료한다는 것을 받아들이지 않을 것입니다.

고도로 최적화된 정규 표현식 매처는 주어진 정규 표현식을 상태 기계로 변환하고 그 상태 기계가 주어진 문자열을 받아들이는지 판정하는 방식으로 매칭을 합니다. 하지만 정규 표현식 매칭은 상태 기계 같은 추가 데이터 타입을 정의하고 관리하지 않고 순전히 문자열과 정규 표현식만 다루는 알고리즘으로도 구현할 수 있습니다. 우리는 그런 알고리즘을 구현하고, 그 값이 매치 관계를 반영함을 검증할 것입니다.

ASCII 문자의 리스트로 표현된 문자열과 매칭하는 정규 표현식 매처를 구현하겠습니다.

#linked(121)[```coq
From Stdlib Require Import Strings.Ascii.

Definition string := list ascii.
```]

Rocq 표준 라이브러리에는 ASCII 문자로 이루어진 문자열에 대한 별도의 귀납적 정의가 있습니다. 하지만 기존의 매치 관계 정의를 적용하기 위해, 여기서는 문자열을 ASCII 문자의 리스트로 본 위의 정의를 사용하겠습니다.

정규 표현식 매처를 특별히 ASCII 문자의 리스트가 아니라 다형적 리스트에 대해 정의할 수도 있습니다. 우리가 구현할 매칭 알고리즘은 주어진 리스트의 원소들이 같은지 검사할 수 있어야 하므로 동등성 검사 함수를 받아야 합니다. 그런 설정에 맞게 정의, 정리, 증명을 일반화하는 일은 조금 지루하지만 할 만합니다.

정규 표현식 매처의 정확성 증명에서는 정규 표현식 매칭 함수의 성질과, 매칭 함수에 의존하지 않는 `match` 관계의 성질을 조합합니다. 후자에 속하는 성질들은 지금 바로 증명하겠습니다. 대부분은 증명이 간단해서 미리 주어져 있지만, 핵심 보조정리 몇 개는 여러분이 증명하도록 남겨 두었습니다.

증명 가능한 `Prop`은 모두 `True`와 동치입니다.

#linked(122)[```coq
Lemma provable_equiv_true : ∀ (P : Prop), P → (P ↔ True).
Proof.
  intros.
  split.
  - intros. constructor.
  - intros _. apply H.
Qed.
```]

부정이 증명 가능한 `Prop`은 모두 `False`와 동치입니다.

#linked(123)[```coq
Lemma not_equiv_false : ∀ (P : Prop), ¬P → (P ↔ False).
Proof.
  intros.
  split.
  - apply H.
  - intros. destruct H₀.
Qed.
```]

`EmptySet`은 어떤 문자열과도 매치되지 않습니다.

#linked(124)[```coq
Lemma null_matches_none : ∀ (s : string), (s =~ EmptySet) ↔ False.
Proof.
  intros.
  apply not_equiv_false.
  unfold not. intros. inversion H.
Qed.
```]

`EmptyStr`은 빈 문자열과만 매치됩니다.

#linked(125)[```coq
Lemma empty_matches_eps : ∀ (s : string), s =~ EmptyStr ↔ s = [ ].
Proof.
  split.
  - intros. inversion H. reflexivity.
  - intros. rewrite H. apply MEmpty.
Qed.
```]

`EmptyStr`은 비어 있지 않은 어떤 문자열과도 매치되지 않습니다.

#linked(126)[```coq
Lemma empty_nomatch_ne : ∀ (a : ascii) s, (a :: s =~ EmptyStr) ↔ False.
Proof.
  intros.
  apply not_equiv_false.
  unfold not. intros. inversion H.
Qed.
```]

`Char` `a`는 `a`가 아닌 문자로 시작하는 어떤 문자열과도 매치되지 않습니다.

#linked(127)[```coq
Lemma char_nomatch_char :
  ∀ (a b : ascii) s, b ≠ a → (b :: s =~ Char a ↔ False).
Proof.
  intros.
  apply not_equiv_false.
  unfold not.
  intros.
  apply H.
  inversion H₀.
  reflexivity.
Qed.
```]

`Char` `a`가 비어 있지 않은 문자열과 매치되면, 그 문자열의 꼬리는 비어 있습니다.

#linked(128)[```coq
Lemma char_eps_suffix : ∀ (a : ascii) s, a :: s =~ Char a ↔ s = [ ].
Proof.
  split.
  - intros. inversion H. reflexivity.
  - intros. rewrite H. apply MChar.
Qed.
```]

`App` `re₀` `re₁`이 문자열 `s`와 매치되는 것은 `s` `=` `s₀` `++` `s₁`이고 `s₀`이 `re₀`과 매치되며 `s₁`이 `re₁`과 매치될 때 그리고 그때에만입니다.

#linked(129)[```coq
Lemma app_exists : ∀ (s : string) re₀ re₁,
  s =~ App re₀ re₁ ↔
  ∃ s₀ s₁, s = s₀ ++ s₁ ∧ s₀ =~ re₀ ∧ s₁ =~ re₁.
Proof.
  intros.
  split.
  - intros. inversion H. ∃ s₁, s₂. split.
    × reflexivity.
    × split. apply H₃. apply H₄.
  - intros [ s₀ [ s₁ [ Happ [ Hmat0 Hmat1 ] ] ] ].
    rewrite Happ. apply (MApp s₀ _ s₁ _ Hmat0 Hmat1).
Qed.
```]

==== 연습문제: 별 3개, 표준, 선택 (app\_ne) <lf-IndProp-lab303>

`App` `re₀` `re₁`이 `a::s`와 매치되는 것은 `re₀`이 빈 문자열과 매치되고 `a::s`가 `re₁`과 매치되거나, 또는 `s=s₀++s₁`이고 `a::s₀`이 `re₀`과 매치되며 `s₁`이 `re₁`과 매치될 때 그리고 그때에만입니다.

이것은 순전히 매치 관계만의 성질이지만, 우리 정규 표현식 매처를 설계하는 바탕이 되는 결정적인 관찰입니다. 그러니 (1) 시간을 들여 이해하고, (2) 증명하고, (3) 나중에 어떻게 쓰게 될지 눈여겨보세요.

#linked(130)[```coq
Lemma app_ne : ∀ (a : ascii) s re₀ re₁,
  a :: s =~ (App re₀ re₁) ↔
  ([ ] =~ re₀ ∧ a :: s =~ re₁) ∨
  ∃ s₀ s₁, s = s₀ ++ s₁ ∧ a :: s₀ =~ re₀ ∧ s₁ =~ re₁.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

`s`가 `Union` `re₀` `re₁`과 매치되는 것은 `s`가 `re₀`과 매치되거나 `s`가 `re₁`과 매치될 때 그리고 그때에만입니다.

#linked(131)[```coq
Lemma union_disj : ∀ (s : string) re₀ re₁,
  s =~ Union re₀ re₁ ↔ s =~ re₀ ∨ s =~ re₁.
Proof.
  intros. split.
  - intros. inversion H.
    + left. apply H₂.
    + right. apply H₁.
  - intros [ H | H ].
    + apply MUnionL. apply H.
    + apply MUnionR. apply H.
Qed.
```]

==== 연습문제: 별 3개, 표준, 선택 (star\_ne) <lf-IndProp-lab304>

`a::s`가 `Star` `re`와 매치되는 것은 `s` `=` `s₀` `++` `s₁`이고 `a::s₀`이 `re`와 매치되며 `s₁`이 `Star` `re`와 매치될 때 그리고 그때에만입니다. `app_ne`와 마찬가지로 이 관찰도 결정적이니, 이해하고 증명하고 기억해 두세요.

힌트: 귀납법을 써야 합니다. 귀납법으로 증명할 `Prop`의 그럴듯한 후보가 꽤 많습니다. 그중 통하는 것은 `iff`를 두 함의로 나눈 뒤 하나를 `a` `::` `s` `=~` `Star` `re`의 증거에 대한 귀납법으로 증명하는 방법뿐입니다. 다른 함의는 귀납법 없이 증명할 수 있습니다.

올바른 성질을 귀납법으로 증명하려면 `remember` 택틱을 사용해 `a` `::` `s` `=~` `Star` `re`를 일반적인 변수에 대한 `Prop`으로 바꿔 표현해야 합니다.

#linked(132)[```coq
Lemma star_ne : ∀ (a : ascii) s re,
  a :: s =~ Star re ↔
  ∃ s₀ s₁, s = s₀ ++ s₁ ∧ a :: s₀ =~ re ∧ s₁ =~ Star re.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

우리 정규 표현식 매처의 정의에는 고정점 함수가 두 개 들어갑니다. 첫 번째 함수는 정규 표현식 `re`가 주어지면 `re`가 빈 문자열과 매치되는지를 반영하는 값으로 평가됩니다. 이 함수는 다음 성질을 만족할 것입니다.

#linked(133)[```coq
Definition refl_matches_eps m :=
  ∀ re : reg_exp ascii, reflect ([ ] =~ re) (m re).
```]

==== 연습문제: 별 2개, 표준, 선택 (match\_eps) <lf-IndProp-lab305>

주어진 정규 표현식이 빈 문자열과 매치되는지 검사하도록 `match_eps`의 정의를 완성하세요.

#linked(134)[```coq
Fixpoint match_eps (re: reg_exp ascii) : bool
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
☐
```]

==== 연습문제: 별 3개, 표준, 선택 (match\_eps\_refl) <lf-IndProp-lab306>

이제 `match_eps`가 주어진 정규 표현식이 빈 문자열과 매치되는지를 실제로 검사함을 증명하세요. (힌트: 리플렉션 보조정리 `ReflectT`와 `ReflectF`를 사용하면 좋을 것입니다.)

#linked(135)[```coq
Lemma match_eps_refl : refl_matches_eps match_eps.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

`match_eps`를 사용하는 다른 함수들도 정의할 것입니다. 하지만 이 함수들에 관한 모든 증명에서 쓰게 될 `match_eps`의 성질은 `match_eps_refl` 하나뿐입니다.

우리 정규 표현식 매처가 수행할 핵심 연산은 정규 표현식의 미분(derivative)을 반복적으로 구성해 나열하는 것입니다. 각 문자 `a`와 정규 표현식 `re`에 대해, `re`의 `a`에 대한 미분은 `re`와 매치되면서 `a`로 시작하는 문자열들의 접미사 전부와 매치되는 정규 표현식입니다. 즉 `re'`과 `re`가 다음 관계를 만족하면 `re'`은 `re`의 `a`에 대한 미분입니다.

#linked(136)[```coq
Definition is_der re (a : ascii) re' :=
  ∀ s, a :: s =~ re ↔ s =~ re'.
```]

함수 `d`가 문자 `a`와 정규 표현식 `re`가 주어지면 `re`의 `a`에 대한 미분으로 평가될 때, `d`가 문자열을 미분한다고 합니다. 즉 `d`는 다음 성질을 만족합니다.

#linked(137)[```coq
Definition derives d := ∀ a re, is_der re a (d a re).
```]

==== 연습문제: 별 3개, 표준, 선택 (derive) <lf-IndProp-lab307>

문자열을 미분하도록 `derive`를 정의하세요. 자연스러운 구현 하나는 몇몇 경우에 `match_eps`를 사용해 핵심 정규 표현식들이 빈 문자열과 매치되는지 판정합니다.

#linked(138)[```coq
Fixpoint derive (a : ascii) (re : reg_exp ascii) : reg_exp ascii
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
☐
```]

`derive` 함수는 다음 테스트들을 통과해야 합니다. 각 테스트는 우리 정규 표현식 매처가 평가할 식과 매처가 최종적으로 반환해야 할 값 사이의 등식을 세웁니다. 각 테스트에는 그것이 반영하는 매치 사실이 주석으로 붙어 있습니다.

#linked(139)[```coq
Example c := ascii_of_nat 99.
Example d := ascii_of_nat 100.
```]

"c" =\~ EmptySet:

#linked(140)[```coq
Example test_der0 : match_eps (derive c (EmptySet)) = false.
Proof.
  (* 여기를 채우세요 *) Admitted.
```]

"c" =\~ Char c:

#linked(141)[```coq
Example test_der1 : match_eps (derive c (Char c)) = true.
Proof.
  (* 여기를 채우세요 *) Admitted.
```]

"c" =\~ Char d:

#linked(142)[```coq
Example test_der2 : match_eps (derive c (Char d)) = false.
Proof.
  (* 여기를 채우세요 *) Admitted.
```]

"c" =\~ App (Char c) EmptyStr:

#linked(143)[```coq
Example test_der3 : match_eps (derive c (App (Char c) EmptyStr)) = true.
Proof.
  (* 여기를 채우세요 *) Admitted.
```]

"c" =\~ App EmptyStr (Char c):

#linked(144)[```coq
Example test_der4 : match_eps (derive c (App EmptyStr (Char c))) = true.
Proof.
  (* 여기를 채우세요 *) Admitted.
```]

"c" =\~ Star c:

#linked(145)[```coq
Example test_der5 : match_eps (derive c (Star (Char c))) = true.
Proof.
  (* 여기를 채우세요 *) Admitted.
```]

"cd" =\~ App (Char c) (Char d):

#linked(146)[```coq
Example test_der6 :
  match_eps (derive d (derive c (App (Char c) (Char d)))) = true.
Proof.
  (* 여기를 채우세요 *) Admitted.
```]

"cd" =\~ App (Char d) (Char c):

#linked(147)[```coq
Example test_der7 :
  match_eps (derive d (derive c (App (Char d) (Char c)))) = false.
Proof.
  (* 여기를 채우세요 *) Admitted.
```]

==== 연습문제: 별 4개, 표준, 선택 (derive\_corr) <lf-IndProp-lab308>

`derive`가 실제로 항상 문자열을 미분함을 증명하세요.

힌트: 한 가지 증명은 `re`에 대한 귀납법을 사용합니다. 다만 적절한 항들을 일반화하여 귀납법으로 증명할 성질을 신중하게 골라야 합니다.

힌트: 여러분의 `derive` 정의가 특정 정규 표현식 `re`에 `match_eps`를 적용한다면, 자연스러운 증명은 `re`에 `match_eps_refl`을 적용하고 그 결과를 분해하여, `re`가 빈 문자열과 매치된다는 가정과 매치되지 않는다는 가정을 가진 경우들을 만들어 냅니다.

힌트: 위에서 증명한 보조정리들을 사용하면 일을 꽤 줄일 수 있습니다. 특히 귀납법의 많은 경우를 증명할 때, 위에 주어진 논리적 동치 보조정리들을 사용해 복잡한 정규 표현식에 대한 `Prop`(예를 들어 `s` `=~` `Union` `re₀` `re₁`)을 단순한 정규 표현식들에 대한 `Prop`들의 불리언 조합(예를 들어 `s` `=~` `re₀` `∨` `s` `=~` `re₁`)으로 재작성할 수 있습니다. 그러면 이 `Prop`들에 대해 `intro`와 `destruct`로 자연스럽게 추론할 수 있습니다.

#linked(148)[```coq
Lemma derive_corr : derives derive.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

정규 표현식 매처는 `derive`를 사용해 정의할 것입니다. 하지만 매처의 성질에 관한 모든 증명에서 쓰게 될 `derive`의 성질은 `derive_corr` 하나뿐입니다.

함수 `m`이 문자열 `s`와 정규 표현식 `re`가 주어지면 `re`가 `s`와 매치되는지를 반영하는 값으로 평가될 때, `m`이 _정규 표현식을 매칭한다_고 합니다. 즉 `m`은 다음 성질을 가집니다.

#linked(149)[```coq
Definition matches_regex m : Prop :=
  ∀ (s : string) re, reflect (s =~ re) (m s re).
```]

==== 연습문제: 별 2개, 표준, 선택 (regex\_match) <lf-IndProp-lab309>

정규 표현식을 매칭하도록 `regex_match`의 정의를 완성하세요.

#linked(150)[```coq
Fixpoint regex_match (s : string) (re : reg_exp ascii) : bool
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
☐
```]

==== 연습문제: 별 3개, 표준, 선택 (regex\_match\_correct) <lf-IndProp-lab310>

마지막으로 `regex_match`가 실제로 정규 표현식을 매칭함을 증명하세요.

힌트: 여러분의 `regex_match` 정의가 정규 표현식 `re`에 `match_eps`를 적용한다면, 자연스러운 증명은 `re`에 `match_eps_refl`을 적용하고 그 결과를 분해하여, `re`가 빈 문자열과 매치된다고 가정할 수 있는 경우와 매치되지 않는다고 가정할 수 있는 경우를 만들어 냅니다.

힌트: 여러분의 `regex_match` 정의가 문자 `x`와 정규 표현식 `re`에 `derive`를 적용한다면, 자연스러운 증명은 `x`와 `re`에 `derive_corr`를 적용하여 `s` `=~` `derive` `x` `re`가 주어졌을 때 `x` `::` `s` `=~` `re`임을 증명하고, 그 반대 방향도 증명합니다.

#linked(151)[```coq
Theorem regex_match_correct : matches_regex regex_match.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

```coq
(* 2026-08-24 10:03 *)
```
],
)

#indprop(..side(ids, parts))

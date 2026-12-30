// Trie: 수 표현과 효율적인 조회 테이블: 이 판의 몫. 본문은 /common/vfa/trie.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/vfa/trie.typ": trie
#show: chapter
#let linked = link-table(read("trie.links.tsv"))

#let ids = (
  "Trie": <vfa-Trie>,
  "함수형 프로그래밍의 logN 불이익": <vfa-Trie-lab219>,
  "너어어어무 느린 간단한 프로그램": <vfa-Trie-lab220>,
  "효율적인 양수": <vfa-Trie-lab221>,
  "Coq의 정수 타입 Z": <vfa-Trie-lab225>,
  "N×N×N에서 N×N×logN으로": <vfa-Trie-lab226>,
  "N×N×logN에서 N×logN×logN으로": <vfa-Trie-lab227>,
  "트라이: 양의 이진수 위의 효율적인 조회 테이블": <vfa-Trie-lab228>,
  "N×logN×logN에서 N×logN으로": <vfa-Trie-lab229>,
  "트라이 테이블의 정확성 증명": <vfa-Trie-lab231>,
  "lookup과 insert 사이의 관계에 관한 보조정리": <vfa-Trie-lab232>,
  "positive와 nat 사이의 전단사": <vfa-Trie-lab236>,
  "트라이가 \"테이블\" ADT임을 증명하기": <vfa-Trie-lab238>,
  "온전성 검사": <vfa-Trie-lab243>,
  "결론": <vfa-Trie-lab244>,
)

#let parts = (
  // Trie
  // 함수형 프로그래밍의 logN 불이익
  "함수형 프로그래밍의 logN 불이익 1": [
이 문제를 피하는 한 가지 방법은 ML처럼 완전히 함수형은 아닌 언어의 명령형 기능(배열)을 쓰는 것입니다. 하지만 그건 진정한 함수형 프로그램이 아닙니다! 특히 _Verified Functional Algorithms_에서는 순수 함수형 프로그램이 지닌 _다루기 쉬운 증명 이론_에 기대어 프로그램이 올바름을 증명합니다. ML의 함수형이 아닌 기능을 쓰면 이런 방식의 증명은 통하지 않습니다. 대신 호어 논리 같은 것을 써야 할 텐데(_Software Foundations_ 2권의 `Hoare.v` 참고), 그 방식은 순수 함수형 방식의 편리함에 _한참_ 못 미칩니다.
],
  "함수형 프로그래밍의 logN 불이익 2": [
또 다른 선택지는 명령형 프로그래밍을 염두에 두고 설계된 순수 함수형 프로그래밍 언어, 즉 IO 모나드를 갖춘 Haskell을 쓰는 것입니다. IO 모나드는 효율적인 임의 접근 배열에 대한 순수 함수형 인터페이스를 제공합니다. 합리적인 접근법일 수 있지만 여기서는 다루지 않습니다.
],
  "함수형 프로그래밍의 logN 불이익 3": [
#link(<vfa-Extract>)[Extract] 장에서는 한 가지 접근법을 보였습니다. 바로 OCaml 정수를 쓰는 것입니다. 장점은 크기 비교를 상수 시간에 할 수 있다는 것입니다. 단점은 다음과 같습니다. (1) Coq에서 이 정수를 올바르게 공리화했는지 확인해야 하며, 그렇지 않으면 증명이 건전하지 않게 됩니다. (2) 덧셈, 곱셈, 뺄셈을 쉽게 공리화할 수 없습니다. OCaml 정수는 31비트(또는 63비트) 오버플로가 일어날 때 "수학적인" 정수처럼 동작하지 않기 때문입니다. (3) 프로그램을 Coq 안에서는 실행할 수 없고 OCaml에서_만_ 실행할 수 있습니다.
],
  "함수형 프로그래밍의 logN 불이익 4": [
그러니 Coq에서 꽤 표준적으로 쓰이는 다른 접근법을 살펴봅시다. 바로 Coq 안에서 구성한 임의 정밀도 이진수를 쓰는 것으로, 덧셈, 뺄셈, 비교에 logN 시간이 걸립니다.
],
  // 너어어어무 느린 간단한 프로그램
  "loop": linked(1)[```coq
From Stdlib Require Import Strings.String. (* 수동 채점용 *)
From Stdlib Require Import ZArith.
From Stdlib Require Import PArith.
From VFA Require Import Perm.
From VFA Require Import Maps.
Import FunctionalExtensionality.

Module VerySlow.

Fixpoint loop (input: list nat) (c: nat) (table: total_map bool) : nat :=
  match input with
  | nil ⇒ c
  | a::al ⇒ if table a
                  then loop al (c+1) table
                  else loop al c (t_update table a true)
 end.

Definition collisions (input: list nat) : nat :=
       loop input 0 (t_empty false).

Example collisions_pi: collisions [3;1;4;1;5;9;2;6] = 1.
Proof. reflexivity. Qed.
```],
  "너어어어무 느린 간단한 프로그램 1": [
이 프로그램은 삼차 시간, 즉 O(N^3) 시간이 걸립니다. 중복이 거의 없거나 아예 없다고 가정해 봅시다. `loop`는 `N`번 반복하고, 반복할 때마다 `table` 조회를 한 번 하며, 대부분의 반복에서는 `t_update`도 합니다. 그리고 이 연산들은 각각 `N`번의 비교를 합니다. `table`의 평균 길이(원소 개수)는 N/2에 불과하고 (중복이 거의 없다면) 조회는 리스트 전체를 훑어야 하므로, 실제로는 반복마다 비교 횟수가 `N`번이 아니라 `N/2`번이겠지만, 점근적 분석에서는 상수 인자를 무시합니다.
],
  "너어어어무 느린 간단한 프로그램 2": [
여기까지만 보면 이차 시간, 즉 O(N^2) 알고리즘처럼 보입니다. 하지만 Coq 자연수가 같은지 비교하는 데에도 O(N) 시간이 걸립니다.
],
  "너어어어무 느린 간단한 프로그램 3": ```coq
Print eqb.
 (* fix eqb (n m : nat) {struct n} : bool :=
  match n with
  | 0 => match m with 0 => true | S _ => false end
  | S n1 => match m with 0 => false | S m1 => eqb n1 m1 end
  end *)
```,
  "너어어어무 느린 간단한 프로그램 4": [
`nat`은 일진 표현이어서 `S` 생성자의 개수가 표현하는 수에 비례한다는 것을 기억하세요!
],
  "너어어어무 느린 간단한 프로그램 5": linked(2)[```coq
End VerySlow.
```],
  // 효율적인 양수
  "효율적인 양수 1": [
우리는 더 잘할 수 있고, 더 잘_해야만_ 합니다. 사실 Coq의 정수 타입인 `Z`는 (일진이 아닌) 이진 표현이므로, `plus`나 `leq` 같은 연산에 걸리는 시간이 비트 수에 선형, 즉 수의 값에 로그로 비례합니다. 여기서는 `Z`가 어떻게 만들어지는지 살펴보겠습니다.
],
  "효율적인 양수 2": linked(3)[```coq
Module Integers.
```],
  "positive": linked(4)[```coq
Inductive positive : Set :=
  | xI : positive → positive
  | xO : positive → positive
  | xH : positive.
```],
  "ten": linked(5)[```coq
Definition ten := xO (xI (xO xH)).
```],
  "positive2nat": linked(6)[```coq
Fixpoint positive2nat (p: positive) : nat :=
  match p with
  | xI q ⇒ 1 + 2 × positive2nat q
  | xO q ⇒ 0 + 2 × positive2nat q
  | xH ⇒ 1
 end.

Eval compute in positive2nat ten. (* = 10 : nat *)
```],
  "print_in_binary": linked(7)[```coq
Fixpoint print_in_binary (p: positive) : list nat :=
  match p with
  | xI q ⇒ print_in_binary q ++ [1]
  | xO q ⇒print_in_binary q ++ [0]
  | xH ⇒ [1]
 end.

Eval compute in print_in_binary ten. (*  = 1; 0; 1; 0 *)
```],
  "효율적인 양수 3": linked(8)[```coq
Notation "p ~ 1" := (xI p).
Notation "p ~ 0" := (xO p).

Print ten. (* = xH~0~1~0 : positive *)
```],
  "succ": linked(9)[```coq
Fixpoint succ x :=
  match x with
    | p~1 ⇒ (succ p)~0
    | p~0 ⇒ p~1
    | xH ⇒ xH~0
  end.
```],
  "addc": linked(10)[```coq
Fixpoint addc (carry: bool) (x y: positive) {struct x} : positive :=
  match carry, x, y with
    | false, p~1, q~1 ⇒ (addc true p q)~0
    | false, p~1, q~0 ⇒ (addc false p q)~1
    | false, p~1, xH ⇒ (succ p)~0
    | false, p~0, q~1 ⇒ (addc false p q)~1
    | false, p~0, q~0 ⇒ (addc false p q)~0
    | false, p~0, xH ⇒ p~1
    | false, xH, q~1 ⇒ (succ q)~0
    | false, xH, q~0 ⇒ q~1
    | false, xH, xH ⇒ xH~0
    | true, p~1, q~1 ⇒ (addc true p q)~1
    | true, p~1, q~0 ⇒ (addc true p q)~0
    | true, p~1, xH ⇒ (succ p)~1
    | true, p~0, q~1 ⇒ (addc true p q)~0
    | true, p~0, q~0 ⇒ (addc false p q)~1
    | true, p~0, xH ⇒ (succ p)~0
    | true, xH, q~1 ⇒ (succ q)~1
    | true, xH, q~0 ⇒ (succ q)~0
    | true, xH, xH ⇒ xH~1
  end.

Definition add (x y: positive) : positive := addc false x y.
```],
  "효율적인 양수 4": [
하지만 개념적으로는 이것이 약간의 지름길이라는 점에 유의하세요. `lia`가 수행하는 산술 추론은 `Z`와 `positive` 같은 표준 라이브러리의 수 표현과 `add` 같은 관련 연산이 올바르다는 데 기대고 있습니다. 그래서 Rocq 표준 라이브러리에서는 아래와 같은 보조정리를 먼저 증명하고, 그다음에야 그 위에 `lia`를 쌓아 올립니다.
],
  "효율적인 양수 5": [
그럼에도 여기서 `lia`를 허용하는 것은 판에 박힌 산술 조작보다는 알고리즘과 그 정확성에 집중할 수 있게 하기 위해서입니다.
],
  "연습문제 succ_correct": body => [
=== 연습문제: 별 2개, 표준 (succ\_correct) <vfa-Trie-lab222>

#body
],
  "succ_correct": linked(11)[```coq
Lemma succ_correct: ∀ p,
   positive2nat (succ p) = S (positive2nat p).
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 addc_correct": body => [
=== 연습문제: 별 3개, 표준 (addc\_correct) <vfa-Trie-lab223>

#body
],
  "addc_correct": linked(12)[```coq
Lemma addc_correct: ∀ (c: bool) (p q: positive),
   positive2nat (addc c p q) =
        (if c then 1 else 0) + positive2nat p + positive2nat q.
Proof.
(* 여기를 채우세요 *) Admitted.

Theorem add_correct: ∀ (p q: positive),
   positive2nat (add p q) = positive2nat p + positive2nat q.
Proof.
intros.
unfold add.
apply addc_correct.
Qed.
☐
```],
  "효율적인 양수 6": [
Coq에는 실행 비용 모델이 없으므로 이것을 Coq에서 증명할 수는 없습니다. 하지만 비형식적으로는 증명할 수 있습니다. `addc`는 `p`에 대해 구조적으로 재귀적이라는 점에 주목하세요. 즉, 재귀 호출 횟수는 많아야 `p` 구조의 높이이고, 이는 `p`의 밑이 2인 로그(가장 가까운 정수로 올림한 값)와 같습니다. 마지막 호출은 `succ` `q`를 호출할 수도 있는데, 이 함수는 `q`에 대해 구조적으로 재귀적입니다. 하지만 이 `q` 인자는 원래의 `q`에서 `p`의 높이만큼 생성자를 벗겨 내고 남은 것입니다.
],
  "효율적인 양수 7": [
양수에 대한 비교 알고리즘을 구현할 때는 "작다 / 작지 않다"만이 아니라 "작다 / 같다 / 크다"까지 계산하면 재귀(Fixpoint)를 구현하기가 더 쉽습니다. 이 선택지들을 표현하기 위해 귀납적 데이터 타입을 씁니다.
],
  "comparison": linked(13)[```coq
Inductive comparison : Set :=
    Eq : comparison | Lt : comparison | Gt : comparison.
```],
  "연습문제 compare_correct": body => [
=== 연습문제: 별 5개, 표준 (compare\_correct) <vfa-Trie-lab224>

#body
],
  "compare": linked(14)[```coq
Fixpoint compare x y {struct x}:=
  match x, y with
    | p~1, q~1 ⇒ compare p q
    | p~1, q~0 ⇒ match compare p q with Lt ⇒ Lt | _ ⇒ Gt end
    | p~1, xH ⇒ Gt

  (* 이 경우를 지우세요! 실제로 동작하는 경우들로 바꾸세요. *)
    | _, _ ⇒ Lt
  end.

Lemma positive2nat_pos:
 ∀ p, positive2nat p > 0.
Proof.
intros.
induction p; simpl; lia.
Qed.

Theorem compare_correct:
 ∀ x y,
  match compare x y with
  | Lt ⇒ positive2nat x < positive2nat y
  | Eq ⇒ positive2nat x = positive2nat y
  | Gt ⇒ positive2nat x > positive2nat y
 end.
Proof.
induction x; destruct y; simpl.
(* 여기를 채우세요 *) Admitted.
☐
```],
  "효율적인 양수 8": [
=== Coq의 정수 타입 `Z` <vfa-Trie-lab225>
],
  "효율적인 양수 9": [
Coq의 정수 타입은 양수로부터 구성됩니다.
],
  "Z": linked(15)[```coq
Inductive Z : Set :=
  | Z₀ : Z
  | Zpos : positive → Z
  | Zneg : positive → Z.
```],
  "효율적인 양수 10": linked(16)[```coq
End Integers. (* positive로 한 실험은 숨겨 둡니다 *)
```],
  "효율적인 양수 11": [
이 타입들, 즉 `positive`와 `Z`는 Coq 표준 라이브러리의 일부입니다. 파일 맨 위에서 `PArith`와 `ZArith`를 임포트했으므로 여기서 이 타입들을 쓸 수 있습니다.
],
  "효율적인 양수 12": linked(17)[```coq
Print positive. (* Coq 표준 라이브러리에서:
  Inductive positive : Set :=
  |  xI : positive -> positive
  | xO : positive -> positive
  | xH : positive *)

Check Pos.compare. (*   : positive -> positive -> comparison *)
Check Pos.add. (* : positive -> positive -> positive *)

Check Z.add. (* : Z -> Z -> Z *)
```],
  // N×N×N에서 N×N×logN으로
  "N×N×N에서 N×N×logN으로 1": [
이 프로그램은 `(N^2)*(log` `N)` 시간에 실행됩니다. `loop`는 `N`번 반복하고, 테이블 조회는 `O(N)`번 비교를 하며, 비교 한 번에 `O(log` `N)` 시간이 걸립니다.
],
  "total_mapz": linked(18)[```coq
Module RatherSlow.

Definition total_mapz (A: Type) := Z → A.

Definition empty {A:Type} (default: A) : total_mapz A := fun _ ⇒ default.
Definition update {A:Type} (m : total_mapz A)
                    (x : Z) (v : A) :=
  fun x' ⇒ if Z.eqb x x' then v else m x'.

Fixpoint loop (input: list Z) (c: Z) (table: total_mapz bool) : Z :=
  match input with
  | nil ⇒ c
  | a::al ⇒ if table a
                  then loop al (c+1) table
                  else loop al c (update table a true)
 end.

Definition collisions (input: list Z) := loop input 0 (empty false).

Example collisions_pi: collisions [3;1;4;1;5;9;2;6]%Z = 1%Z.
Proof. reflexivity. Qed.

End RatherSlow.
```],
  // N×N×logN에서 N×logN×logN으로
  "N×N×logN에서 N×logN×logN으로 1": [
`Z` 타입의 키를 쓰는 균형 잡힌 이진 탐색 트리(레드-블랙 트리)를 쓸 수 있습니다. 그러면 `loop`는 `N`번 반복하고, 테이블 조회는 `O(logN)`번 비교를 하며, 비교 한 번에 `O(log` `N)` 시간이 걸립니다. 전체적으로 점근적 실행 시간은 `N*(logN)^2`입니다.
],
  // 트라이: 양의 이진수 위의 효율적인 조회 테이블
  "트라이: 양의 이진수 위의 효율적인 조회 테이블 1": linked(19)[```coq
Print positive.
(* Inductive positive : Set :=
    xI : positive -> positive
 | xO : positive -> positive
 | xH : positive *)

Goal   10%positive = xO (xI (xO xH)).
Proof. reflexivity. Qed.
```],
  "trie": linked(20)[```coq
Inductive trie (A : Type) :=
    | Leaf : trie A
    | Node : trie A → A → trie A → trie A.
Arguments Leaf {A}.
Arguments Node {A} _ _ _.

Definition trie_table (A: Type) : Type := (A × trie A)%type.

Definition empty {A: Type} (default: A) : trie_table A :=
      (default, Leaf).

Fixpoint look {A: Type} (default: A) (i: positive) (m: trie A): A :=
    match m with
    | Leaf ⇒ default
    | Node l x r ⇒
        match i with
        | xH ⇒ x
        | xO i' ⇒ look default i' l
        | xI i' ⇒ look default i' r
        end
    end.

Definition lookup {A: Type} (i: positive) (t: trie_table A) : A :=
   look (fst t) i (snd t).

Fixpoint ins {A: Type} default (i: positive) (a: A) (m: trie A): trie A :=
    match m with
    | Leaf ⇒
        match i with
        | xH ⇒ Node Leaf a Leaf
        | xO i' ⇒ Node (ins default i' a Leaf) default Leaf
        | xI i' ⇒ Node Leaf default (ins default i' a Leaf)
        end
    | Node l o r ⇒
        match i with
        | xH ⇒ Node l a r
        | xO i' ⇒ Node (ins default i' a l) o r
        | xI i' ⇒ Node l o (ins default i' a r)
        end
    end.

Definition insert {A: Type} (i: positive) (a: A) (t: trie_table A)
                 : trie_table A :=
  (fst t, ins (fst t) i a (snd t)).

Definition three_ten : trie_table bool :=
 insert 3 true (insert 10 true (empty false)).

Eval compute in three_ten.
(* = (false,
        Node (Node Leaf false (Node (Node Leaf true Leaf) false Leaf))
                 false
                 (Node Leaf true Leaf))
     : trie_table bool  *)

Eval compute in
   map (fun i ⇒ lookup i three_ten) [3;1;4;1;5]%positive.
(*      = true; false; false; false; false  : list bool *)
```],
  // N×logN×logN에서 N×logN으로
  "collisions": linked(21)[```coq
Module FastEnough.

Fixpoint loop (input: list positive) (c: nat) (table: trie_table bool) : nat :=
  match input with
  | nil ⇒ c
  | a::al ⇒ if lookup a table
                  then loop al (1+c) table
                  else loop al c (insert a true table)
 end.

Definition collisions (input: list positive) := loop input 0 (empty false).

Example collisions_pi: collisions [3;1;4;1;5;9;2;6]%positive = 1.
Proof. reflexivity. Qed.

End FastEnough.
```],
  "N×logN×logN에서 N×logN으로 1": [
이 프로그램은 `O(N` `log` `N)` 시간이 걸립니다. 루프는 `N`번 반복하고, `lookup`은 `log` `N` 시간, `insert`는 `log` `N` 시간이 걸립니다. 자연수(일진 표현)로 계산하는 `1+c`가 걱정될 수도 있지만, 이것은 한 단계 만에 `S` `c`로 평가되며, `c`가 아무리 길어도 상수 시간이 걸립니다. "실제 상황"이라면 `c` 변수에 `nat` 대신 `Z`를 쓰는 편이 좋을 수 있는데, 그 경우 `1+c`는 최악의 경우 `log` `N` 시간, 평균적으로는 상수 시간이 걸립니다.
],
  "연습문제 successor_of_Z_constant_time": body => [
==== 연습문제: 별 2개, 표준 (successor\_of\_Z\_constant\_time) <vfa-Trie-lab230>

#body
],
  "manual_grade_for_successor_of_Z_constant_time": linked(22)[```coq
(* 여기에 설명하세요
*)
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_successor_of_Z_constant_time : option (nat×string) := None.
☐
```],
  // 트라이 테이블의 정확성 증명
  // lookup과 insert 사이의 관계에 관한 보조정리
  "연습문제 look_leaf": body => [
==== 연습문제: 별 1개, 표준 (look\_leaf) <vfa-Trie-lab233>

#body
],
  "look_leaf": linked(23)[```coq
Lemma look_leaf:
 ∀ A (a:A) j, look a j Leaf = a.
(* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 look_ins_same": body => [
==== 연습문제: 별 2개, 표준 (look\_ins\_same) <vfa-Trie-lab234>

#body
],
  "look_ins_same": linked(24)[```coq
Lemma look_ins_same: ∀ {A} a k (v:A) t, look a k (ins a k v t) = v.
(* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 look_ins_other": body => [
==== 연습문제: 별 3개, 표준 (look\_ins\_other) <vfa-Trie-lab235>

#body
],
  "look_ins_other": linked(25)[```coq
Lemma look_ins_other: ∀ {A} a j k (v:A) t,
   j ≠ k → look a j (ins a k v t) = look a j t.
(* 여기를 채우세요 *) Admitted.
☐
```],
  // positive와 nat 사이의 전단사
  "nat2pos": linked(26)[```coq
Definition nat2pos (n: nat) : positive := Pos.of_succ_nat n.
Definition pos2nat (n: positive) : nat := pred (Pos.to_nat n).

Lemma pos2nat2pos: ∀ p, nat2pos (pos2nat p) = p.
Proof. (* 이 증명은 읽지 않아도 됩니다! *)
intro. unfold nat2pos, pos2nat.
rewrite <- (Pos2Nat.id p) at 2.
destruct (Pos.to_nat p) eqn:?.
pose proof (Pos2Nat.is_pos p). lia.
rewrite <- Pos.of_nat_succ.
reflexivity.
Qed.

Lemma nat2pos2nat: ∀ i, pos2nat (nat2pos i) = i.
Proof. (* 이 증명은 읽지 않아도 됩니다! *)
intro. unfold nat2pos, pos2nat.
rewrite SuccNat2Pos.id_succ.
reflexivity.
Qed.
```],
  "연습문제 pos2nat_bijective": body => [
==== 연습문제: 별 2개, 표준 (pos2nat\_bijective) <vfa-Trie-lab237>

#body
],
  "pos2nat_injective": linked(27)[```coq
Lemma pos2nat_injective: ∀ p q, pos2nat p = pos2nat q → p=q.
(* 여기를 채우세요 *) Admitted.

Lemma nat2pos_injective: ∀ i j, nat2pos i = nat2pos j → i=j.
(* 여기를 채우세요 *) Admitted.
☐
```],
  // 트라이가 "테이블" ADT임을 증명하기
  "is_trie": linked(28)[```coq
Definition is_trie {A: Type} (t: trie_table A) : Prop
(* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
```],
  "abstract": linked(29)[```coq
Definition abstract {A: Type} (t: trie_table A) (n: nat) : A :=
  lookup (nat2pos n) t.

Definition Abs {A: Type} (t: trie_table A) (m: total_map A) :=
  abstract t = m.
```],
  "연습문제 is_trie": body => [
==== 연습문제: 별 2개, 표준 (is\_trie) <vfa-Trie-lab239>

#body
],
  "empty_is_trie": linked(30)[```coq
Theorem empty_is_trie: ∀ {A} (default: A), is_trie (empty default).
(* 여기를 채우세요 *) Admitted.

Theorem insert_is_trie: ∀ {A} i x (t: trie_table A),
   is_trie t → is_trie (insert i x t).
(* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 empty_relate": body => [
==== 연습문제: 별 2개, 표준 (empty\_relate) <vfa-Trie-lab240>

#body
],
  "empty_relate": linked(31)[```coq
Theorem empty_relate: ∀ {A} (default: A),
    Abs (empty default) (t_empty default).
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 lookup_relate": body => [
==== 연습문제: 별 2개, 표준 (lookup\_relate) <vfa-Trie-lab241>

#body
],
  "lookup_relate": linked(32)[```coq
Theorem lookup_relate: ∀ {A} i (t: trie_table A) m,
    is_trie t → Abs t m → lookup i t = m (pos2nat i).
(* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 insert_relate": body => [
==== 연습문제: 별 3개, 표준 (insert\_relate) <vfa-Trie-lab242>

#body
],
  "트라이가 \"테이블\" ADT임을 증명하기 1": [
우리가 고른 추상화 관계에서는 이것이 간단하지 _않을_ 것입니다. 하지만 힘든 일은 `look_ins_same`과 `look_ins_other` 보조정리로 이미 해 두었습니다. 여기서는 귀납법이 필요 없습니다. 대신 여러 가지를 펼치고, 외연성을 쓰고, `pos2nat` `k` `=?` `pos2nat` `j`인지에 대한 경우 분석에 이르면 됩니다. 이 경우 분석을 처리하려면 `bdestruct`를 쓰세요. `pos2nat_injective`도 필요할 수 있습니다.
],
  "insert_relate": linked(33)[```coq
Theorem insert_relate: ∀ {A} k (v: A) t cts,
    is_trie t →
    Abs t cts →
    Abs (insert k v t) (t_update cts (pos2nat k) v).
(* 여기를 채우세요 *) Admitted.
☐
```],
  // 온전성 검사
  "Abs_three_ten": linked(34)[```coq
Example Abs_three_ten:
    Abs
       (insert 3 true (insert 10 true (empty false)))
       (t_update (t_update (t_empty false) (pos2nat 10) true) (pos2nat 3) true).
Proof.
try (apply insert_relate; [hnf; auto | ]).
try (apply insert_relate; [hnf; auto | ]).
try (apply empty_relate).
(* is_trie를 정의해서 제대로 동작하게 되면 이것을 Qed로 바꾸세요. *)
(* 여기를 채우세요 *) Admitted.
```],
  // 결론
  "결론 1": [
따라서 양수 위의 이런 _트라이_는 Coq 프로그래밍에서 매우 중요합니다. 트라이는 Xavier Leroy와 Sandrine Blazy가 CompCert 컴파일러(2006)에서 도입했으며, 지금은 Coq 표준 라이브러리에서 `FMaps` 인터페이스를 구현하는 `PositiveMap` 모듈로 제공됩니다. `PositiveMap`의 핵심 구현은 이 장에서 보인 것과 똑같지만, `FMaps`는 `insert`와 `lookup` 함수에 다른 이름을 쓰고, 맵에 대한 다른 연산도 몇 가지 더 제공합니다.
],
  "결론 2": ```coq
(* 2026-08-24 10:11 *)
```,
)

#trie(..side(ids, parts))

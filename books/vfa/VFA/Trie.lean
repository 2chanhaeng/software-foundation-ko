import VersoManual
import SFVerso
import VFA.Trie.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Trie: 수 표현과 효율적인 조회 테이블" =>
%%%
tag := "Trie"
file := "Trie"
number := false
%%%

# 함수형 프로그래밍의 logN 불이익
%%%
tag := "Trie-lab219"
file := "LogN-Penalties-in-Functional-Programming"
number := false
%%%

순수 함수형 알고리즘은 명령형 알고리즘에 비해 logN 차수만큼 점근적으로 느려지는 경우가 있습니다. 명령형 프로그램은 _인덱스 기반 배열 갱신_을 상수 시간에 할 수 있지만 함수형 프로그램은 그럴 수 없기 때문입니다.

예를 하나 들어 봅시다. 각각 0..2N 범위에 있는 정수 N개로 이루어진 수열에서 중복된 값을 찾아내는 알고리즘을 만들어 보세요. 명령형 프로그램으로는 아주 간단한 선형 시간 알고리즘이 있습니다.

```
  collisions=0;
  for (i=0; i<2N; i++)
     a[i]=0;
  for (j=0; j<N; j++) {
     i = input[j];
     if (a[i] != 0)
       collisions++;
     a[i]=1;
  }
  return collisions;
```

함수형 프로그램에서는 `a[i]=1` 부분을 유한 맵의 갱신으로 바꿔야 합니다. `Maps.v`의 비효율적인 맵을 쓰면 조회와 갱신 한 번에 (최악의 경우) 선형 시간이 걸리므로 알고리즘 전체는 이차 시간이 됩니다. 균형 잡힌 이진 탐색 트리(`Redblack.v`)를 쓰면 조회와 갱신 한 번에 (최악의 경우) logN 시간이 걸리고, 알고리즘 전체는 NlogN 시간이 걸립니다. O(NlogN)과 O(N)을 비교해 보면, 유한 맵을 함수형으로 구현하면 점근적으로 logN만큼 불이익을 받는다는 것을 알 수 있습니다. 이 불이익은 이 "중복 찾기" 알고리즘뿐 아니라 배열의 임의 접근에 의존하는 모든 알고리즘에서 생깁니다.

이 문제를 피하는 한 가지 방법은 ML처럼 완전히 함수형은 아닌 언어의 명령형 기능(배열)을 쓰는 것입니다. 하지만 그건 진정한 함수형 프로그램이 아닙니다! 특히 _Verified Functional Algorithms_에서는 순수 함수형 프로그램이 지닌 _다루기 쉬운 증명 이론_에 기대어 프로그램이 올바름을 증명합니다. ML의 함수형이 아닌 기능을 쓰면 이런 방식의 증명은 통하지 않습니다. 대신 호어 논리 같은 것을 써야 할 텐데(_Software Foundations_ 2권의 `Hoare.v` 참고), 그 방식은 순수 함수형 방식의 편리함에 _한참_ 못 미칩니다.

또 다른 선택지는 명령형 프로그래밍을 염두에 두고 설계된 순수 함수형 프로그래밍 언어, 즉 IO 모나드를 갖춘 Haskell을 쓰는 것입니다. IO 모나드는 효율적인 임의 접근 배열에 대한 순수 함수형 인터페이스를 제공합니다. 합리적인 접근법일 수 있지만 여기서는 다루지 않습니다.

여기서는 logN 불이익을 받아들이고 "상수 인자"를 작게 만드는 데 집중합니다. 즉, 적어도 효율적인 함수형 유한 맵은 갖추어 봅시다.

{ref "Extract"}[Extract] 장에서는 한 가지 접근법을 보였습니다. 바로 OCaml 정수를 쓰는 것입니다. 장점은 크기 비교를 상수 시간에 할 수 있다는 것입니다. 단점은 다음과 같습니다. (1) Coq에서 이 정수를 올바르게 공리화했는지 확인해야 하며, 그렇지 않으면 증명이 건전하지 않게 됩니다. (2) 덧셈, 곱셈, 뺄셈을 쉽게 공리화할 수 없습니다. OCaml 정수는 31비트(또는 63비트) 오버플로가 일어날 때 "수학적인" 정수처럼 동작하지 않기 때문입니다. (3) 프로그램을 Coq 안에서는 실행할 수 없고 OCaml에서_만_ 실행할 수 있습니다.

그러니 Coq에서 꽤 표준적으로 쓰이는 다른 접근법을 살펴봅시다. 바로 Coq 안에서 구성한 임의 정밀도 이진수를 쓰는 것으로, 덧셈, 뺄셈, 비교에 logN 시간이 걸립니다.

# 너어어어무 느린 간단한 프로그램
%%%
tag := "Trie-lab220"
file := "A-Simple-Program-That-s-Waaaaay-Too-Slow"
number := false
%%%

```coq (links := 1)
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
```

이 프로그램은 삼차 시간, 즉 O(N^3) 시간이 걸립니다. 중복이 거의 없거나 아예 없다고 가정해 봅시다. `loop`는 `N`번 반복하고, 반복할 때마다 `table` 조회를 한 번 하며, 대부분의 반복에서는 `t_update`도 합니다. 그리고 이 연산들은 각각 `N`번의 비교를 합니다. `table`의 평균 길이(원소 개수)는 N/2에 불과하고 (중복이 거의 없다면) 조회는 리스트 전체를 훑어야 하므로, 실제로는 반복마다 비교 횟수가 `N`번이 아니라 `N/2`번이겠지만, 점근적 분석에서는 상수 인자를 무시합니다.

여기까지만 보면 이차 시간, 즉 O(N^2) 알고리즘처럼 보입니다. 하지만 Coq 자연수가 같은지 비교하는 데에도 O(N) 시간이 걸립니다.

```coq
Print eqb.
 (* fix eqb (n m : nat) {struct n} : bool :=
  match n with
  | 0 => match m with 0 => true | S _ => false end
  | S n1 => match m with 0 => false | S m1 => eqb n1 m1 end
  end *)
```

`nat`은 일진 표현이어서 `S` 생성자의 개수가 표현하는 수에 비례한다는 것을 기억하세요!

```coq (links := 2)
End VerySlow.
```

# 효율적인 양수
%%%
tag := "Trie-lab221"
file := "Efficient-Positive-Numbers"
number := false
%%%

우리는 더 잘할 수 있고, 더 잘_해야만_ 합니다. 사실 Coq의 정수 타입인 `Z`는 (일진이 아닌) 이진 표현이므로, `plus`나 `leq` 같은 연산에 걸리는 시간이 비트 수에 선형, 즉 수의 값에 로그로 비례합니다. 여기서는 `Z`가 어떻게 만들어지는지 살펴보겠습니다.

```coq (links := 3)
Module Integers.
```

양수부터 시작합니다.

```coq (links := 4)
Inductive positive : Set :=
  | xI : positive → positive
  | xO : positive → positive
  | xH : positive.
```

양수는 다음 중 하나입니다.

* 1, 즉 `xH`

* 0+2n, 즉 `xO` `n`

* 1+2n, 즉 `xI` `n`.

예를 들어 10은 0+2(1+2(0+2(1)))입니다.

```coq (links := 5)
Definition ten := xO (xI (xO xH)).
```

`positive` 수를 `nat`으로 해석하려면,

```coq (links := 6)
Fixpoint positive2nat (p: positive) : nat :=
  match p with
  | xI q ⇒ 1 + 2 × positive2nat q
  | xO q ⇒ 0 + 2 × positive2nat q
  | xH ⇒ 1
 end.

Eval compute in positive2nat ten. (* = 10 : nat *)
```

양수의 이진 표현은 `xO`(0을 뜻함)와 `xI/xH`(1)로 이루어진 수열을 _거꾸로_ 읽은 것입니다. 따라서 10은 이진수로 1010입니다.

```coq (links := 7)
Fixpoint print_in_binary (p: positive) : list nat :=
  match p with
  | xI q ⇒ print_in_binary q ++ [1]
  | xO q ⇒print_in_binary q ++ [0]
  | xH ⇒ [1]
 end.

Eval compute in print_in_binary ten. (*  = 1; 0; 1; 0 *)
```

"이진 표현"을 보는 또 다른 방법은 다음과 같이 `xI`와 `xO`에 대한 후위 표기법을 만드는 것입니다.

```coq (links := 8)
Notation "p ~ 1" := (xI p).
Notation "p ~ 0" := (xO p).

Print ten. (* = xH~0~1~0 : positive *)
```

그런데 애초에 왜 양수를 쓰는 걸까요? 2300년 전에 바빌로니아인이 0을 발명한 이래로, 1부터 시작하는 수 체계를 쓰는 것은 좀 구식입니다.

답은 같은 수를 여러 가지로 표현할 수 있는 수 체계는 매우 불편하다는 것입니다. 우선 00110=110 같은 것을 신경 쓰고 싶지 않습니다. 또 이것을 "마이너스 부호"를 붙여 정수로 확장할 때 -0 = +0을 신경 쓸 필요가 없습니다.

이진수의 다음 수를 구하려면, 즉 1을 더하려면, 0인 비트를 만날 때까지 낮은 자리에서 높은 자리 쪽으로 처리해 나갑니다.

```coq (links := 9)
Fixpoint succ x :=
  match x with
    | p~1 ⇒ (succ p)~0
    | p~0 ⇒ p~1
    | xH ⇒ xH~0
  end.
```

이진수를 더하려면 받아올림을 기록해 두면서 낮은 자리에서 높은 자리 쪽으로 처리해 나갑니다.

```coq (links := 10)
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
```

이 장의 나머지 부분에서는 산술에 관한 결과를 "손으로" 증명하는 대신 `lia`를 써도 됩니다.

하지만 개념적으로는 이것이 약간의 지름길이라는 점에 유의하세요. `lia`가 수행하는 산술 추론은 `Z`와 `positive` 같은 표준 라이브러리의 수 표현과 `add` 같은 관련 연산이 올바르다는 데 기대고 있습니다. 그래서 Rocq 표준 라이브러리에서는 아래와 같은 보조정리를 먼저 증명하고, 그다음에야 그 위에 `lia`를 쌓아 올립니다.

그럼에도 여기서 `lia`를 허용하는 것은 판에 박힌 산술 조작보다는 알고리즘과 그 정확성에 집중할 수 있게 하기 위해서입니다.

## 연습문제: 별 2개, 표준 (succ\_correct)
%%%
tag := "Trie-lab222"
number := false
%%%

```coq (links := 11)
Lemma succ_correct: ∀ p,
   positive2nat (succ p) = S (positive2nat p).
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 3개, 표준 (addc\_correct)
%%%
tag := "Trie-lab223"
number := false
%%%

```coq (links := 12)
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
```

주장: 양수에 대한 `add` 함수는 최악의 경우 결과의 밑이 2인 로그에 비례하는 시간이 걸립니다.

Coq에는 실행 비용 모델이 없으므로 이것을 Coq에서 증명할 수는 없습니다. 하지만 비형식적으로는 증명할 수 있습니다. `addc`는 `p`에 대해 구조적으로 재귀적이라는 점에 주목하세요. 즉, 재귀 호출 횟수는 많아야 `p` 구조의 높이이고, 이는 `p`의 밑이 2인 로그(가장 가까운 정수로 올림한 값)와 같습니다. 마지막 호출은 `succ` `q`를 호출할 수도 있는데, 이 함수는 `q`에 대해 구조적으로 재귀적입니다. 하지만 이 `q` 인자는 원래의 `q`에서 `p`의 높이만큼 생성자를 벗겨 내고 남은 것입니다.

양수에 대한 비교 알고리즘을 구현할 때는 "작다 / 작지 않다"만이 아니라 "작다 / 같다 / 크다"까지 계산하면 재귀(Fixpoint)를 구현하기가 더 쉽습니다. 이 선택지들을 표현하기 위해 귀납적 데이터 타입을 씁니다.

```coq (links := 13)
Inductive comparison : Set :=
    Eq : comparison | Lt : comparison | Gt : comparison.
```

## 연습문제: 별 5개, 표준 (compare\_correct)
%%%
tag := "Trie-lab224"
number := false
%%%

```coq (links := 14)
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
```

주장: `compare` `x` `y`는 `x`의 밑이 2인 로그에 비례하는 시간이 걸립니다. 증명: `x`의 높이에 대해 구조적으로 귀납적이기 때문입니다.

## Coq의 정수 타입 `Z`
%%%
tag := "Trie-lab225"
number := false
%%%

Coq의 정수 타입은 양수로부터 구성됩니다.

```coq (links := 15)
Inductive Z : Set :=
  | Z₀ : Z
  | Zpos : positive → Z
  | Zneg : positive → Z.
```

`Z`에 대한 연산인 `add`, `subtract`, `compare` 등에 대해 효율적인 (logN 시간) 알고리즘을 만들 수 있습니다. 이 알고리즘들은 `positive`에 대한 효율적인 알고리즘을 호출합니다.

이 장에서는 이제 양수 위의 효율적인 맵으로 넘어갈 것이므로, 여기서 그 알고리즘들을 보이지는 않겠습니다.

```coq (links := 16)
End Integers. (* positive로 한 실험은 숨겨 둡니다 *)
```

이 타입들, 즉 `positive`와 `Z`는 Coq 표준 라이브러리의 일부입니다. 파일 맨 위에서 `PArith`와 `ZArith`를 임포트했으므로 여기서 이 타입들을 쓸 수 있습니다.

```coq (links := 17)
Print positive. (* Coq 표준 라이브러리에서:
  Inductive positive : Set :=
  |  xI : positive -> positive
  | xO : positive -> positive
  | xH : positive *)

Check Pos.compare. (*   : positive -> positive -> comparison *)
Check Pos.add. (* : positive -> positive -> positive *)

Check Z.add. (* : Z -> Z -> Z *)
```

## `N×N×N`에서 `N×N×logN`으로
%%%
tag := "Trie-lab226"
number := false
%%%

이 프로그램은 `(N^2)*(log` `N)` 시간에 실행됩니다. `loop`는 `N`번 반복하고, 테이블 조회는 `O(N)`번 비교를 하며, 비교 한 번에 `O(log` `N)` 시간이 걸립니다.

```coq (links := 18)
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
```

## `N×N×logN`에서 `N×logN×logN`으로
%%%
tag := "Trie-lab227"
number := false
%%%

`Z` 타입의 키를 쓰는 균형 잡힌 이진 탐색 트리(레드-블랙 트리)를 쓸 수 있습니다. 그러면 `loop`는 `N`번 반복하고, 테이블 조회는 `O(logN)`번 비교를 하며, 비교 한 번에 `O(log` `N)` 시간이 걸립니다. 전체적으로 점근적 실행 시간은 `N*(logN)^2`입니다.

# 트라이: 양의 이진수 위의 효율적인 조회 테이블
%%%
tag := "Trie-lab228"
file := "Tries-Efficient-Lookup-Tables-on-Positive-Binary-Numbers"
number := false
%%%

이진 탐색 트리는 _임의의_ 전순서 타입에서 다른 임의의 타입으로 가는 조회 테이블을 구현할 수 있으므로 아주 좋습니다. 하지만 키의 타입이 (작거나 중간 크기의) 정수라는 것을 특정해서 알고 있다면 더 특화된 표현을 쓸 수 있습니다.

비유하자면, 명령형 프로그래밍 언어(C, Java, ML)에서 테이블의 인덱스가 특정 범위의 정수라면 배열을 쓸 수 있습니다. 키가 정수가 아니라면 해시 테이블이나 이진 탐색 트리 같은 것을 써야 합니다.

_트라이_(trie)는 간선에 알파벳의 글자가 레이블로 붙어 있는 트리로, 단어를 조회할 때는 그 단어의 글자들을 차례로 레이블로 갖는 간선을 따라갑니다. 사실 트라이는 결정적 유한 오토마톤(DFA) 중에서 더 일반적인 그래프가 아니라 마침 트리 모양인 특수한 경우입니다.

_이진 트라이_는 알파벳이 그저 \{0,1\}인 트라이입니다. "단어"는 비트의 나열, 즉 이진수입니다. "단어" 10001을 조회하려면 0은 "왼쪽으로 가라"는 신호로, 1은 "오른쪽으로 가라"는 신호로 씁니다.

우리가 쓸 이진수는 `positive` 타입입니다.

```coq (links := 19)
Print positive.
(* Inductive positive : Set :=
    xI : positive -> positive
 | xO : positive -> positive
 | xH : positive *)

Goal   10%positive = xO (xI (xO xH)).
Proof. reflexivity. Qed.
```

10 같은 `positive` 수가 주어지면 `xO`/`xI` 생성자들을 왼쪽에서 오른쪽으로(즉 낮은 자리 비트에서 높은 자리 비트로) 따라가면서, `xO`는 왼쪽으로 가라는 신호로, `xI`는 오른쪽으로 가라는 신호로, `xH`는 멈추라는 신호로 씁니다.

```coq (links := 20)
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
```

## `N×logN×logN`에서 `N×logN`으로
%%%
tag := "Trie-lab229"
number := false
%%%

```coq (links := 21)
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
```

이 프로그램은 `O(N` `log` `N)` 시간이 걸립니다. 루프는 `N`번 반복하고, `lookup`은 `log` `N` 시간, `insert`는 `log` `N` 시간이 걸립니다. 자연수(일진 표현)로 계산하는 `1+c`가 걱정될 수도 있지만, 이것은 한 단계 만에 `S` `c`로 평가되며, `c`가 아무리 길어도 상수 시간이 걸립니다. "실제 상황"이라면 `c` 변수에 `nat` 대신 `Z`를 쓰는 편이 좋을 수 있는데, 그 경우 `1+c`는 최악의 경우 `log` `N` 시간, 평균적으로는 상수 시간이 걸립니다.

### 연습문제: 별 2개, 표준 (successor\_of\_Z\_constant\_time)
%%%
tag := "Trie-lab230"
number := false
%%%

받아올림이 있는 이진 정수의 다음 수 계산에 걸리는 평균 시간이 왜 상수인지 설명하세요. 입력 정수가 무작위(1부터 N까지의 균등 분포)라고 가정해도 되고, 1부터 시작해 다음 수 계산을 반복하여 1부터 N까지의 각 수를 정확히 한 번씩 거친다고 가정해도 됩니다. 어느 쪽이든 좋을 대로 하세요.

```coq (links := 22)
(* 여기에 설명하세요
*)
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_successor_of_Z_constant_time : option (nat×string) := None.
☐
```

# 트라이 테이블의 정확성 증명
%%%
tag := "Trie-lab231"
file := "Proving-the-Correctness-of-Trie-Tables"
number := false
%%%

트라이 테이블은 `Maps` 추상 데이터 타입의 또 다른 구현일 뿐입니다. 증명해야 할 것은 여느 ADT와 마찬가지입니다. 표현 불변식을 정의하고, 추상화 관계를 정의하고, 연산들이 불변식과 추상화 관계를 지킨다는 것을 증명합니다.

실제로 그렇게 할 것입니다. 하지만 이번에는 다른 접근법을 택합니다. 자료 구조에서 보이는 것에 기반한 "자연스러운" 추상화 관계를 정의하는 대신, "얻는 것이 곧 얻는 것"이라고 말하는 추상화 관계를 정의할 것입니다. 이렇게 해도 되지만, 그 대신 `lookup`과 `insert` 연산자 사이의 관계에 관한 몇 가지 사실을 직접 증명하는 쪽으로 작업을 옮긴 셈이 됩니다.

## `lookup`과 `insert` 사이의 관계에 관한 보조정리
%%%
tag := "Trie-lab232"
number := false
%%%

### 연습문제: 별 1개, 표준 (look\_leaf)
%%%
tag := "Trie-lab233"
number := false
%%%

```coq (links := 23)
Lemma look_leaf:
 ∀ A (a:A) j, look a j Leaf = a.
(* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준 (look\_ins\_same)
%%%
tag := "Trie-lab234"
number := false
%%%

꽤 간단한 귀납법입니다.

```coq (links := 24)
Lemma look_ins_same: ∀ {A} a k (v:A) t, look a k (ins a k v t) = v.
(* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 3개, 표준 (look\_ins\_other)
%%%
tag := "Trie-lab235"
number := false
%%%

이것도 귀납법이 필요합니다.

```coq (links := 25)
Lemma look_ins_other: ∀ {A} a j k (v:A) t,
   j ≠ k → look a j (ins a k v t) = look a j t.
(* 여기를 채우세요 *) Admitted.
☐
```

## `positive`와 `nat` 사이의 전단사
%%%
tag := "Trie-lab236"
number := false
%%%

양수에 대한 `lookup`을 자연수에 대한 `total_map`과 연관 짓기 위해서는 `positive`와 `nat` 사이에 전단사(bijection)가 있으면 도움이 됩니다. `1%positive`를 `0%nat`에, `2%positive`를 `1%nat`에 대응시키는 식으로 연관 짓겠습니다.

```coq (links := 26)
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
```

이제 이 두 보조정리를 써서 이것이 정말 전단사임을 증명하세요!

### 연습문제: 별 2개, 표준 (pos2nat\_bijective)
%%%
tag := "Trie-lab237"
number := false
%%%

```coq (links := 27)
Lemma pos2nat_injective: ∀ p q, pos2nat p = pos2nat q → p=q.
(* 여기를 채우세요 *) Admitted.

Lemma nat2pos_injective: ∀ i j, nat2pos i = nat2pos j → i=j.
(* 여기를 채우세요 *) Admitted.
☐
```

## 트라이가 "테이블" ADT임을 증명하기
%%%
tag := "Trie-lab238"
number := false
%%%

표현 불변식. 어떤 조건에서 트라이가 올바른 형태를 갖출까요? 우선은 생각할 수 있는 가장 간단한 것을 채워 넣고, 나중에 필요하면 고치세요.

```coq (links := 28)
Definition is_trie {A: Type} (t: trie_table A) : Prop
(* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
```

추상화 관계. 이것이 바로 "얻는 것이 곧 얻는 것"이라는 말의 뜻입니다. 즉, `trie_table`의 추상화는 `lookup` 함수를 실행해서 얻는, 자연수에서 `A` 값으로 가는 전함수입니다. 이 추상화 관계에 따르면 `lookup_relate`를 증명하는 것은 자명할 것입니다. 하지만 `insert_relate`는 자명하지 _않을_ 것입니다.

```coq (links := 29)
Definition abstract {A: Type} (t: trie_table A) (n: nat) : A :=
  lookup (nat2pos n) t.

Definition Abs {A: Type} (t: trie_table A) (m: total_map A) :=
  abstract t = m.
```

### 연습문제: 별 2개, 표준 (is\_trie)
%%%
tag := "Trie-lab239"
number := false
%%%

표현 불변식을 _정말 간단하게_ 골랐다면 이것들은 쉬울 것입니다. 나중에 `_relate` 증명들이 통하도록 표현 불변식을 바꿔야 한다면, 이 증명들도 고쳐야 합니다.

```coq (links := 30)
Theorem empty_is_trie: ∀ {A} (default: A), is_trie (empty default).
(* 여기를 채우세요 *) Admitted.

Theorem insert_is_trie: ∀ {A} i x (t: trie_table A),
   is_trie t → is_trie (insert i x t).
(* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준 (empty\_relate)
%%%
tag := "Trie-lab240"
number := false
%%%

정의들을 잔뜩 펼치고, `extensionality`를 쓰고, 앞의 "`lookup`과 `insert` 사이의 관계에 관한 보조정리" 절에서 증명한 보조정리 중 하나를 쓰기만 하면 됩니다.

```coq (links := 31)
Theorem empty_relate: ∀ {A} (default: A),
    Abs (empty default) (t_empty default).
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준 (lookup\_relate)
%%%
tag := "Trie-lab241"
number := false
%%%

우리가 고른 추상화 관계에서는 이것이 정말 간단할 것입니다.

```coq (links := 32)
Theorem lookup_relate: ∀ {A} i (t: trie_table A) m,
    is_trie t → Abs t m → lookup i t = m (pos2nat i).
(* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 3개, 표준 (insert\_relate)
%%%
tag := "Trie-lab242"
number := false
%%%

우리가 고른 추상화 관계에서는 이것이 간단하지 _않을_ 것입니다. 하지만 힘든 일은 `look_ins_same`과 `look_ins_other` 보조정리로 이미 해 두었습니다. 여기서는 귀납법이 필요 없습니다. 대신 여러 가지를 펼치고, 외연성을 쓰고, `pos2nat` `k` `=?` `pos2nat` `j`인지에 대한 경우 분석에 이르면 됩니다. 이 경우 분석을 처리하려면 `bdestruct`를 쓰세요. `pos2nat_injective`도 필요할 수 있습니다.

```coq (links := 33)
Theorem insert_relate: ∀ {A} k (v: A) t cts,
    is_trie t →
    Abs t cts →
    Abs (insert k v t) (t_update cts (pos2nat k) v).
(* 여기를 채우세요 *) Admitted.
☐
```

## 온전성 검사
%%%
tag := "Trie-lab243"
number := false
%%%

```coq (links := 34)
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
```

# 결론
%%%
tag := "Trie-lab244"
file := "Conclusion"
number := false
%%%

(양의) 정수 키를 쓰는 효율적인 함수형 맵은 함수형 프로그래밍에서 가장 중요한 자료 구조 중 하나입니다. 컴파일러와 정적 분석기의 심볼 테이블에 쓰이고, 방향 그래프(노드 ID에서 간선 리스트로 가는 매핑)를 표현하는 데 쓰이며, (일반적으로) 명령형 알고리즘이 배열을 쓰거나 가변 포인터를 _필요로 하는_ 곳이라면 어디든 쓰입니다.

따라서 양수 위의 이런 _트라이_는 Coq 프로그래밍에서 매우 중요합니다. 트라이는 Xavier Leroy와 Sandrine Blazy가 CompCert 컴파일러(2006)에서 도입했으며, 지금은 Coq 표준 라이브러리에서 `FMaps` 인터페이스를 구현하는 `PositiveMap` 모듈로 제공됩니다. `PositiveMap`의 핵심 구현은 이 장에서 보인 것과 똑같지만, `FMaps`는 `insert`와 `lookup` 함수에 다른 이름을 쓰고, 맵에 대한 다른 연산도 몇 가지 더 제공합니다.

```coq
(* 2026-08-24 10:11 *)
```

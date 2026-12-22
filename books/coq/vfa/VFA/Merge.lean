import VersoManual
import SFVerso
import VFA.Merge.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Merge: 병합 정렬과 그 명세 및 정확성 증명" =>
%%%
tag := "Merge"
file := "Merge"
number := false
%%%

```coq (links := 1)
From VFA Require Import Perm.
From VFA Require Import Sort.
From Stdlib Require Import Recdef. (* Function 기능에 필요함 *)
```

병합 정렬은 잘 알려진 정렬 알고리즘으로, 보통은 배열에 대한 명령형 알고리즘으로 소개되며, 최악의 경우 실행 시간이 O(n log n)이고 O(n)의 보조 공간이 필요합니다.

기본 아이디어는 간단합니다. 정렬할 데이터를 두 절반으로 나누고, 각각을 재귀적으로 정렬한 다음, 각 절반에서 나온 (정렬된) 결과를 하나로 병합합니다.

```coq
mergesort xs =
  split xs into ys,zs;
  ys' = mergesort ys;
  zs' = mergesort zs;
  return (merge ys' zs')
```

(늘 그렇듯이 병합 정렬이 낯설다면 Wikipedia나 여러분이 좋아하는 알고리즘 교재를 찾아보세요.)

리스트에 대한 병합 정렬도 본질적으로 같은 방식으로 동작합니다. 원래 리스트를 두 절반으로 쪼개고, 각 부분 리스트를 재귀적으로 정렬한 다음, 두 부분 리스트를 다시 하나로 병합합니다. 명령형 알고리즘과 비교했을 때 유일한 차이는 리스트를 쪼개는 데 O(1)이 아니라 O(n) 시간이 걸린다는 점입니다. 하지만 병합 단계에서 이미 어차피 O(n)이 걸리므로 점근적 비용에는 영향을 주지 않습니다.

# split과 그 성질
%%%
tag := "Merge-lab96"
file := "Split-and-its-properties"
number := false
%%%

병합 정렬의 Gallina 코드를 적어 봅시다. 첫 단계는 쪼개는 함수를 작성하는 것입니다. 결과의 크기가 (대략) 같기만 하면 정확히 어떤 방법으로 쪼개는지는 중요하지 않으므로, 이를 구현하는 방법은 여러 가지입니다. 예를 들어 리스트의 길이를 알고 있다면 그것을 이용해 중간 지점에서 쪼갤 수 있습니다. 하지만 여기서는 매력적인 대안을 소개합니다. 원소를 왼쪽 부분 리스트와 오른쪽 부분 리스트에 번갈아 배정하기만 하는 방법입니다.

```coq (links := 2)
Fixpoint split {X:Type} (l:list X) : (list X × list X) :=
  match l with
  | [] ⇒ ([],[])
  | [x] ⇒ ([x],[])
  | x₁::x₂::l' ⇒
    let (l₁,l₂) := split l' in
    (x₁::l₁,x₂::l₂)
  end.
```

참고: 리스트에 담긴 값의 타입은 쪼개는 과정과 아무 관련이 없으므로, 일반성을 위해 이 함수를 다형적으로 만들었습니다.

이 함수는 정의하기는 쉽지만 다루기는 조금 까다로울 수 있습니다. 누가 봐도 참인 다음 보조정리를 증명해 봅시다.

```coq (links := 3)
Lemma split_len_first_try: ∀ {X} (l:list X) (l₁ l₂: list X),
    split l = (l₁,l₂) →
    length l₁ ≤ length l ∧
    length l₂ ≤ length l.
Proof.
  induction l; intros.
  - inv H. simpl. lia.
  - destruct l as [| x l'].
    + inv H.
      split; simpl; auto.
    + inv H. destruct (split l') as [l₁' l₂'] eqn:E. inv H₁.
      (* 막혔습니다! IH는 split (x::l')에 관해 말하지만 우리가
         아는 것은 split (a::x::l')뿐입니다. *)
Abort.
```

여기서 문제는 리스트에 대한 표준 귀납 원리가, 증명하려는 성질이 어떤 리스트의 꼬리에 대해 성립하면 그 비어 있지 않은 리스트에 대해서도 성립함을 보이라고 요구한다는 점입니다. 우리가 원하는 것은 "두 걸음" 귀납 원리로, 그 대신 증명하려는 성질이 길이가 2 이상인 리스트의 꼬리의 꼬리에 대해 성립하면 그 리스트에 대해서도 성립함을 보이라고 요구하는 원리입니다. 형식적으로 쓰면 다음과 같습니다.

```coq (links := 4)
Definition list_ind2_principle:=
    ∀ (A : Type) (P : list A → Prop),
      P [] →
      (∀ (a:A), P [a]) →
      (∀ (a b : A) (l : list A), P l → P (a :: b :: l)) →
      ∀ l : list A, P l.
```

이 "비표준" 귀납 원리가 올바르다고 가정하면, 사용할 귀납 원리를 지정할 수 있는 형태의 `induction` 택틱을 써서 `split_len`을 쉽게 증명할 수 있습니다.

```coq (links := 5)
Lemma split_len': list_ind2_principle →
    ∀ {X} (l:list X) (l₁ l₂: list X),
    split l = (l₁,l₂) →
    length l₁ ≤ length l ∧
    length l₂ ≤ length l.
Proof.
  unfold list_ind2_principle; intro IP.
  induction l using IP; intros.
  - inv H. lia.
  - inv H. simpl; lia.
  - inv H. destruct (split l) as [l₁' l₂']. inv H₁.
    simpl.
    destruct (IHl l₁' l₂') as [P₁ P₂]; auto; lia.
Qed.
```

아직 `list_ind2_principle`을 증명해야 합니다. 방법은 여러 가지가 있지만, 한 가지 직접적인 방법은 다음과 같이 명시적인 증명 항을 작성하는 것입니다.

```coq (links := 6)
Definition list_ind2 :
  ∀ (A : Type) (P : list A → Prop),
      P [] →
      (∀ (a:A), P [a]) →
      (∀ (a b : A) (l : list A), P l → P (a :: b :: l)) →
      ∀ l : list A, P l :=
  fun (A : Type)
      (P : list A → Prop)
      (H : P [])
      (H₀ : ∀ a : A, P [a])
      (H₁ : ∀ (a b : A) (l : list A), P l → P (a :: b :: l))  ⇒
    fix IH (l : list A) :  P l :=
    match l with
    | [] ⇒ H
    | [x] ⇒ H₀ x
    | x::y::l' ⇒ H₁ x y l' (IH l')
    end.
```

여기서 `fix` 키워드는 타입이 `∀` `l:list` `A,` `P` `l`인 지역 재귀 함수 `IH`를 정의하며, 이 함수가 `list_ind2` 전체의 값으로 반환됩니다. 늘 그렇듯이 이 함수는 Coq가 보기에 명백히 종료해야 하고(재귀 호출이 원래 인자 `l`의 부분 리스트 `l'`에 대해 이루어지므로 실제로 그렇습니다), `match`는 가능한 모든 리스트를 빠짐없이 다뤄야 합니다(분명히 그렇습니다).

이 귀납 원리를 손에 넣었으니 마침내 아무 조건 없이 `split_len`을 증명할 수 있습니다.

```coq (links := 7)
Lemma split_len: ∀ {X} (l:list X) (l₁ l₂: list X),
    split l = (l₁,l₂) →
    length l₁ ≤ length l ∧
    length l₂ ≤ length l.
Proof.
 apply (@split_len' list_ind2).
Qed.
```

## 연습문제: 별 3개, 표준 (split\_perm)
%%%
tag := "Merge-lab97"
number := false
%%%

다음은 나중에 유용하게 쓰일 `split`에 관한 또 다른 사실입니다.

```coq (links := 8)
Lemma split_perm : ∀ {X:Type} (l l₁ l₂: list X),
    split l = (l₁,l₂) → Permutation l (l₁ ++ l₂).
Proof.
  induction l as [| x | x₁ x₂ l₁' IHl'] using list_ind2; intros.
(* 여기를 채우세요 *) Admitted.
☐
```

# merge 정의하기
%%%
tag := "Merge-lab98"
file := "Defining-Merge"
number := false
%%%

다음으로 정렬된 (자연수) 리스트 두 개를 받아 정렬된 결과를 반환하는 `merge` 함수가 필요합니다. 작성하기 쉬워 보입니다.

```coq
Fixpoint merge l₁ l₂ :=
  match l₁, l₂ with
  | [], _ ⇒ l₂
  | _, [] ⇒ l₁
  | a₁::l₁', a₂::l₂' ⇒
      if a₁ <=? a₂ then a₁ :: merge l₁' l₂ else a₂ :: merge l₁ l₂'
  end.
```

하지만 Coq는 다음 메시지와 함께 이 정의를 거부합니다.

```coq
Error: Cannot guess decreasing argument of fix.
```

Coq는 모든 `Fixpoint` 정의가 지정된 어떤 인자에 대해 구조적으로 재귀적이기를 요구합니다. 즉, 재귀 호출할 때마다 호출되는 쪽에 전달되는 값이 호출하는 쪽 인자 값의 부분 항이어야 합니다. 이 검사 덕분에 모든 `Fixpoint`가 실제로 종료함이 보장됩니다.

이 함수가 실제로 종료한다는 것은 꽤 명백합니다. 호출할 때마다 `l₁`이나 `l₂` 중 하나에 원래 값의 꼬리가 전달되기 때문입니다. 하지만 안타깝게도 `Fixpoint`의 재귀 호출은 언제나 _고정된 하나의_ 인자에 대해 감소해야 하는데, `l₁`도 `l₂`도 그 조건을 만족하지 않습니다. (그래서 Coq가 어느 인자를 써야 할지 추측하지 못한 것입니다.) Coq가 조금 더 똑똑했으면 하고 바랄 만도 하지만, 그렇지 않습니다.

"자연스러운" `Fixpoint`가 통하지 않을 때 함수가 실제로 종료한다는 것을 Coq에게 납득시키는 문제를 우회하는 방법은 여러 가지가 있습니다. 이 경우에는 약간의 창의성을 발휘하면(또는 Coq 라이브러리를 슬쩍 들여다보면) 다음 정의에 이를 수 있습니다.

```coq (links := 9)
Fixpoint merge l₁ l₂  {struct l₁} :=
  let fix merge_aux l₂ :=
  match l₁, l₂ with
  | [], _ ⇒ l₂
  | _, [] ⇒ l₁
  | a₁::l₁', a₂::l₂' ⇒
      if a₁ <=? a₂ then a₁ :: merge l₁' l₂ else a₂ :: merge_aux l₂'
  end
  in merge_aux l₂.
```

Coq가 바깥쪽 정의를 받아들이는 것은 이 정의가 `l₁`에 대해 구조적으로 감소하기 때문이고(이는 `{struct` `l₁}` 표기로 지정했지만, 적지 않았더라도 Coq가 추측해 냈을 것입니다), 안쪽 정의를 받아들이는 것은 이 정의가 자신의 (유일한) 인자에 대해 구조적으로 재귀적이기 때문입니다. (`let` `fix` `...` `in` `...` `end`는 지역 재귀 함수를 정의하는 메커니즘일 뿐이라는 점에 유의하세요.)

이 정의는 꽤 잘 동작하는 것으로 드러납니다. 유일하게 성가신 점은, 다음 예에서 볼 수 있듯이 단순화하면 `merge_aux`의 정의가 드러난다는 것입니다.

먼저 Coq가 여러 인자에 대한 `match`를 중첩된 매치들의 연쇄로 풀어 쓴다(문법적 설탕을 걷어 낸다)는 점을 되새겨 봅시다.

```coq
Print merge.
```

==> (알아보기 쉽도록 이름을 조금 바꾼 뒤)

```coq
fix merge (l₁ l₂ : list nat) {struct l₁} : list nat :=
  let
    fix merge_aux (l₂ : list nat) : list nat :=
      match l₁ with
      | [] ⇒ l₂
      | a₁ :: l₁' ⇒
          match l₂ with
          | [] ⇒ l₁
          | a₂ :: l₂' ⇒
              if a₁ <=? a₂ then a₁ :: merge l₁' l₂ else a₂ :: merge_aux l₂'
          end
      end in
  merge_aux l₂.
```

`merge`에 관한 다음의 간단한 보조정리들을 증명해 봅시다.

```coq (links := 10)
Lemma merge2 : ∀ (x₁ x₂:nat) r₁ r₂,
    x₁ ≤ x₂ →
    merge (x₁::r₁) (x₂::r₂) =
    x₁::merge r₁ (x₂::r₂).
Proof.
  intros.
  simpl. (* 보기 싫게 크게 부풀어 오르지만, 그래도 어느 정도는
      이해할 수 있습니다. (fix merge_aux ...) 항을
      보세요. 이 항은 지역 함수 merge_aux에서
      자유 변수 l1의 값이 x1::r1로 치환되고,
      l1에 대한 match가 두 번째 갈래(비어 있지 않은
      경우)로 단순화되고, 패턴 변수 a1과 l1'에
      x1과 r1이 치환된 결과를 나타냅니다.
      fix 전체가 r2에 적용되어 있지만, Coq는 r2의
      구조가 드러나기 전까지는 더 이상 단순화를
      시도하지 않습니다. *)
  bdestruct (x₁ <=? x₂).
  - auto.
  - (* H와 H0이 서로 모순이므로 이 경우는 lia로 해결됩니다.
       하지만 (그 점은 잠시 제쳐 두고) l2에 어떤 구조를 부여하면
       단순화를 더 진행시킬 수 있다는 점에 주목하세요. *)
    simpl. (* 아무 일도 하지 않음 *)
    destruct r₂; simpl. (* 어느 정도 진전이 있음 *)
    + lia.
    + lia.
Qed.

Lemma merge_nil_l : ∀ l, merge [] l = l.
Proof.
  intros. simpl.
  (* 다시 한 번, 값 l1 = nil에 특수화된 merge_aux가
  보입니다. 이제 match 식의 첫 번째 갈래(빈 경우)만
  보이는데, 이 갈래는 단순히 l2를 반환합니다.
  즉, 여기서 fix는 그저 항등 함수입니다.
  그리고 이번에도 fix가 l에 적용되어 있습니다. 짜증스럽게도
  Coq는 l을 먼저 분해하지 않으면 여전히 _그_ 적용을
  수행하려 하지 않습니다(답은 언제나 l인데도요). *)
  destruct l.
  - auto.
  - auto.
Qed.
```

교훈:

(1) 지역 재귀 함수가 들어 있는 증명 상태는 읽기 어려울 수 있지만, 끈기 있게 버티세요!

(2) Coq가 "뻔한" 적용을 단순화하지 않으면 인자를 분해해 보세요.

`merge`의 다른 성질들을 진술하고 증명하는 일은 나중으로 미룹니다.

# mergesort 정의하기
%%%
tag := "Merge-lab99"
file := "Defining-Mergesort"
number := false
%%%

마지막으로 병합 정렬의 주 함수 자체를 정의해야 합니다. 이번에도 다음과 같이 간단한 코드를 작성할 수 있기를 기대해 볼 수 있습니다.

```coq
Fixpoint mergesort (l: list nat) :  list nat :=
   let (l₁,l₂) := split l in
   merge (mergesort l₁) (mergesort l₂).
```

이 함수에는 인자가 하나뿐이므로 Coq는 그 인자가 구조적으로 감소하도록 의도되었다고 추측하지만, 그래도 이번에는 다음과 같은 불평과 함께 정의를 거부합니다.

```coq
Recursive call to mergesort has principal argument equal to
"l₁" instead of a subterm of "l".
```

이번에도 문제는 `l₁`과 `l₂`가 `l`보다 "작다"는 것을 Coq가 알 방법이 없다는 것입니다. 그리고 이번에는 Coq가 멍청하다고 불평하기도 어렵습니다. `split`이 전달받은 리스트보다 작은 리스트를 반환한다는 사실은 결코 자명하지 않기 때문입니다.

사실 이것은 참이 아닙니다! 빈 리스트나 원소가 하나인 리스트에서 `split`이 어떻게 동작하는지 생각해 보세요... 이는 Coq가 함수의 전체성(totality)을 요구하는 덕분에 오히려 코드의 정의를 바로잡을 수 있게 되는 경우입니다. 우리가 정말로 작성하고 싶은 것은 다음에 더 가까운 코드입니다.

```coq
Fixpoint mergesort (l: list nat) :  list nat :=
    match l with
    | [] ⇒ []
    | [x] ⇒ [x]
    | _ ⇒ let (l₁,l₂) := split l in merge (mergesort l₁) (mergesort l₂).
```

이제 이 함수는 정말로 종료합니다! 하지만 Coq는 여전히 이 함수를 `Fixpoint`로 작성하도록 허락하지 않습니다. 그 대신 함수가 더 작은 인자에 대해서만 자기 자신을 호출한다는 것을 명시적으로 보일 수 있는, 함수 정의 메커니즘을 사용해야 합니다(그런 메커니즘은 여러 가지가 있습니다). 여기서는 `Function` 명령을 사용하겠습니다.

```coq (links := 11)
Function mergesort (l: list nat) {measure length l} :  list nat :=
  match l with
  | [] ⇒ []
  | [x] ⇒ [x]
  | _ ⇒ let (l₁,l₂) := split l in
         merge (mergesort l₁) (mergesort l₂)
  end.
```

`Function`은 `Fixpoint`와 비슷하지만, 함수 인자에 대한 명시적인 _척도_(measure)를 지정할 수 있게 해 줍니다. `{measure` `length` `l}` 표기는 인자 `l`에 적용한 함수 `length`가 감소하는 척도 역할을 한다는 뜻입니다. 이 정의를 처리한 뒤 Coq는 증명 모드로 들어가 각 재귀 호출이 정말로 더 짧은 리스트에 대해 이루어진다는 증명을 요구합니다. 다행히 그 사실은 이미 증명해 두었습니다.

```coq (links := 12)
Proof.
  - (* l1에 대한 재귀 호출 *)
    intros.
    simpl in ×. destruct (split l₁) as [l₁' l₂'] eqn:E. inv teq1. simpl.
    destruct (split_len _ _ _ E).
    lia.
  - (* l2에 대한 재귀 호출 *)
    intros.
    simpl in ×. destruct (split l₁) as [l₁' l₂'] eqn:E. inv teq1. simpl.
    destruct (split_len _ _ _ E).
    lia.
Defined.
```

`Proof`는 `Qed`가 아니라 `Defined` 키워드로 끝나야 한다는 점에 주목하세요. 그렇게 하지 않으면 `mergesort`로 실제로 계산할 수 없습니다.

`mergesort`를 `Fixpoint`가 아니라 `Function`으로 정의하면, 이 함수를 다룰 때 필요한 몇 가지 유용한 보조 정의가 자동으로 생성됩니다. 첫째로, 함수를 한 단계 펼쳐 주는 보조정리 `mergesort_equation`을 얻습니다.

```coq (links := 13)
Check mergesort_equation.
```

==>

```coq
mergesort_equation
 : ∀ l : list nat,
   mergesort l =
   match l with
   | [] ⇒ []
   | [x] ⇒ [x]
   | x :: _ :: _ ⇒
       let (l₂, l₃) := split l in merge (mergesort l₂) (mergesort l₃)
   end
```

`mergesort` 호출을 단순화할 때는 `unfold`나 `simpl`을 시도하지 말고 언제나 `apply` `mergesort_equation`을 사용해야 합니다. 그렇게 하면 보기 흉하거나 알쏭달쏭한 결과가 나오기 때문입니다.

둘째로, 귀납 원리 `mergesort_ind`를 얻습니다. 이 원리를 이용해 귀납법을 쓰는 것이 인자 `l`에 대해 리스트 귀납법을 쓰려고 애쓰는 것보다 훨씬 쉬울 수 있습니다.

```coq (links := 14)
Check mergesort_ind.
```

==>

```coq
mergesort_ind
 : ∀ P : list nat → list nat → Prop,
   (∀ l : list nat, l = [] → P [] []) →
   (∀ (l : list nat) (x : nat), l = [x] → P [x] [x]) →
   (∀ l _x : list nat,
    l = _x →
    match _x with
    | _ :: _ :: _ ⇒ True
    | _ ⇒ False
    end →
    ∀ l₁ l₂ : list nat,
    split l = (l₁, l₂) →
    P l₁ (mergesort l₁) →
    P l₂ (mergesort l₂) → P _x (merge (mergesort l₁) (mergesort l₂))) →
    ∀ l : list nat, P l (mergesort l)
```

# 정확성: 정렬됨
%%%
tag := "Merge-lab100"
file := "Correctness-Sortedness"
number := false
%%%

삽입 정렬 때와 마찬가지로, 우리의 목표는 병합 정렬이 원래 리스트의 순열인 정렬된 리스트를 만들어 낸다는 것, 즉 다음을 증명하는 것입니다.

```coq
is_a_sorting_algorithm mergesort
```

먼저 `mergesort`가 정렬된 리스트를 만들어 낸다는 것부터 보이겠습니다. 핵심 보조정리는 정렬된 두 리스트를 `merge`하면 정렬된 리스트가 나온다는 것입니다. 아마도 하위 보조정리를 먼저 떼어 내는 것이 가장 쉬울 것입니다.

## 연습문제: 별 2개, 표준 (sorted\_merge1)
%%%
tag := "Merge-lab101"
number := false
%%%

```coq (links := 15)
Lemma sorted_merge1 : ∀ x x₁ l₁ x₂ l₂,
    x ≤ x₁ → x ≤ x₂ →
    sorted (merge (x₁::l₁) (x₂::l₂)) →
    sorted (x :: merge (x₁::l₁) (x₂::l₂)).
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 4개, 표준 (sorted\_merge)
%%%
tag := "Merge-lab102"
number := false
%%%

```coq (links := 16)
Lemma sorted_merge : ∀ l₁, sorted l₁ →
                     ∀ l₂, sorted l₂ →
                     sorted (merge l₁ l₂).
Proof.
  (* 힌트: 이것은 sorted l1이 아니라 l1에 대해 귀납법을 쓰는 편이 _훨씬_
     쉬운 보기 드문 경우입니다. l2에 대한 중첩된 귀납법도
     써야 할 것입니다. *)
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 표준 (mergesort\_sorts)
%%%
tag := "Merge-lab103"
number := false
%%%

```coq (links := 17)
Lemma mergesort_sorts: ∀ l, sorted (mergesort l).
Proof.
  apply mergesort_ind; intros. (* 특별한 귀납 원리를 사용한다는 점에 유의하세요. *)
(* 여기를 채우세요 *) Admitted.
☐
```

# 정확성: 순열
%%%
tag := "Merge-lab104"
file := "Correctness-Permutation"
number := false
%%%

마지막으로 `mergesort`가 입력의 순열을 반환한다는 것을 보여야 합니다.

늘 그렇듯이 핵심 보조정리는 `merge`에 관한 것입니다.

덧붙여, 더 쉬울 것 같다면 {ref "Multiset"}[Multiset]이나 {ref "BagPerm"}[BagPerm]에서 제시한, 순열을 다중집합으로 특징짓는 다른 방식을 가져와 `Permutation` 대신 사용해도 좋습니다. (더 쉬울지는 저도 잘 모르겠습니다!)

## 연습문제: 별 3개, 고급 (merge\_perm)
%%%
tag := "Merge-lab105"
number := false
%%%

```coq (links := 18)
Lemma merge_perm: ∀ (l₁ l₂: list nat),
    Permutation (l₁ ++ l₂) (merge l₁ l₂).
Proof.
  (* 힌트: l2에 대한 중첩된 귀납법이 필요합니다. *)
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 3개, 고급 (mergesort\_perm)
%%%
tag := "Merge-lab106"
number := false
%%%

```coq (links := 19)
Lemma mergesort_perm: ∀ l, Permutation l (mergesort l).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

모두 합치면 다음과 같습니다.

```coq (links := 20)
Theorem mergesort_correct:
  is_a_sorting_algorithm mergesort.
Proof.
  split.
  apply mergesort_perm.
  apply mergesort_sorts.
Qed.
```

```coq
(* 2026-08-24 09:43 *)
```

import VersoManual
import SFVerso
import VFA.Perm.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Perm: 비교와 순열을 다루는 기본 기법" =>
%%%
tag := "Perm"
file := "Perm"
number := false
%%%

다음과 같은 알고리즘과 자료 구조를 생각해 봅시다.

* 수열 정렬하기

* 수에서 (임의 타입의) 데이터로 가는 유한 맵

* 순서가 있는 임의의 타입에서 (임의 타입의) 데이터로 가는 유한 맵

* 우선순위 큐: 집합에서 가장 큰 수를 찾거나 삭제하기

이런 프로그램의 정확성을 증명하려면 비교에 대해, 그리고 두 모음의 내용물이 같은지에 대해 추론할 수 있어야 합니다. 이 장에서는 다음 두 가지를 추론하는 기법을 소개합니다.

* 자연수에 대한 미만(less-than) 비교, 그리고

* 순열(리스트의 재배열).

이후 장들에서는 이 증명 기법들을 알고리즘과 자료 구조에 대한 추론에 적용하게 됩니다.

# Coq 표준 라이브러리
%%%
tag := "Perm-lab11"
file := "The-Coq-Standard-Library"
number := false
%%%

이번 권에서는 필요한 정의와 정리를 1권의 장들이 아니라 Rocq의 표준 라이브러리에서 직접 가져옵니다. 하지만 차이는 거의 느끼지 못할 것입니다. 우리가 만든 정의와 정리에 표준 라이브러리의 대응물과 같은 이름을 붙이도록 신경 써 왔기 때문입니다.

# 자연수의 미만 순서
%%%
tag := "Perm-lab12"
file := "The-Less-Than-Order-on-the-Natural-Numbers"
number := false
%%%

탐색 알고리즘과 정렬 알고리즘에 대한 증명에서는 자연수의 미만 순서에 대해 추론해야 할 때가 많습니다. Coq 표준 라이브러리에는 자연수에 대한 명제 버전의 미만 연산자와 불리언 버전의 미만 연산자가 모두 들어 있음을 떠올려 봅시다. `x`가 `y`보다 작다는 명제는 `x` `<` `y`로 씁니다.

```coq (links := 1)
Locate "_ < _". (* "x < y" := lt x y *)
Check lt : nat → nat → Prop.
```

그리고 `x`가 `y`보다 작은지에 따라 `true`나 `false`를 반환하는 계산은 `x` `<?` `y`로 씁니다.

```coq (links := 2)
Locate "_ <? _". (* x <? y  := Nat.ltb x y *)
Check Nat.ltb : nat → nat → bool.
```

[Logic](../lf/Logic/)과 [IndProp](../lf/IndProp/)에서 다룬 것처럼, `<` 연산은 `<?` 연산의 리플렉션입니다. `Nat` 모듈에는 둘의 관계를 보여 주는 정리가 있습니다.

```coq (links := 3)
Check Nat.ltb_lt : ∀ n m : nat, (n <? m) = true ↔ n < m.
```

`Nat` 모듈에는 `lt`의 동의어가 들어 있습니다.

```coq
Print Nat.lt. (* Nat.lt = lt *)
```

어떤 이유에서인지 `Nat`은 `>=?` 연산과 `>?` 연산을 정의하지 않습니다. 그래서 여기서 직접 정의합니다.

```coq (links := 4)
Definition geb (n m : nat) := m <=? n.
Hint Unfold geb : core.
Infix ">=?" := geb (at level 70) : nat_scope.

Definition gtb (n m : nat) := m <? n.
Hint Unfold gtb : core.
Infix ">?" := gtb (at level 70) : nat_scope.
```

## Lia 택틱
%%%
tag := "Perm-lab13"
number := false
%%%

부등식에 대해 손으로 추론하는 일은 조금 고통스러울 수 있습니다. 다행히 Coq은 이럴 때 꽤 도움이 되는 `lia`라는 택틱을 제공합니다.

```coq (links := 5)
Theorem lia_example1:
 ∀ i j k,
    i < j →
    ¬ (k - 3 ≤ j) →
   k > i.
Proof.
  intros.
```

이것을 증명하는 어려운 방법은 손으로 하는 것입니다.

```coq (links := 6)
  (* 부정과 ≤에 관한 보조정리의 이름을 떠올려 보세요 *)
  Search (¬ _ ≤ _ → _).
  apply not_le in H₀.
  (* >는 <를 써서 정의되어 있습니다. 모든 부등식을 <로 바꿔 봅시다. *)
  unfold gt in H₀.
  unfold gt.
  (* >에 관한 추이성 보조정리의 이름을 떠올려 보세요 *)
  Search (_ < _ → _ < _ → _ < _).
  apply Nat.lt_trans with j.
  apply H.
  apply Nat.lt_trans with (k-3).
  apply H₀.
  (* k가 k-3보다 클까요? 정수라면 물론 그렇습니다. 하지만 우리가 다루는 것은
     뺄셈 결과가 0 아래로 내려가면 0에서 잘라 버리는 자연수입니다. *)
Abort.

Theorem truncated_subtraction: ¬ (∀ k:nat, k > k - 3).
Proof.
  intros contra.
  (* specialize는 가설을 인자에 적용합니다 *)
  specialize (contra 0).
  simpl in contra.
  inversion contra.
Qed.
```

뺄셈이 0에서 잘리는데도 `lia_example1`은 정말 성립할까요? 성립합니다. 다시 한번 어려운 방법으로 증명을 찾아봅시다.

```coq (links := 7)
Theorem lia_example1:
 ∀ i j k,
    i < j →
    ¬ (k - 3 ≤ j) →
   k > i.
Proof. (* 다시 해 봅시다! *)
  intros.
  apply not_le in H₀.
  unfold gt in H₀.
  unfold gt.
  (* 이름을 떠올려 보세요 ... *)
  Search (_ < _ → _ ≤ _ → _ < _).
  apply Nat.lt_le_trans with j.
  apply H.
  apply Nat.le_trans with (k-3).
  Search (_ < _ → _ ≤ _).
  apply Nat.lt_le_incl.
  auto.
  apply Nat.le_sub_l.
Qed.
```

지루한 작업이었습니다. 훨씬 쉬운 방법이 있습니다.

```coq (links := 8)
Theorem lia_example2:
 ∀ i j k,
    i < j →
    ¬ (k - 3 ≤ j) →
   k > i.
Proof.
  intros.
  lia.
Qed.
```

Lia는 정수 선형 산술의 결정 절차입니다. `lia` 택틱은 파일 첫머리에서 `Lia`를 임포트했기 때문에 쓸 수 있습니다. 이 택틱이 다룰 수 있는 것은 Coq 타입 `Z`와 `nat`, 연산자 `<` `=` `>` `≤` `≥` `+` `-` `¬`, 그리고 작은 정수 리터럴(0, 1, 2, 3 등)과의 곱셈과 `∨`, `∧`, `↔`의 일부 용법입니다.

Lia는 그 밖의 연산자는 "이해하지" 못합니다. `f` `x` `y` 같은 식은 변수로 취급합니다. 즉, `u` `>` `v` `→` `u` `+` `3` `≥` `v`를 증명하는 것과 같은 방식으로 `f` `x` `y` `>` `a` `×` `b` `→` `f` `x` `y` `+` `3` `≥` `a` `×` `b`를 증명할 수 있습니다.

```coq (links := 9)
Theorem lia_example_3 : ∀ (f : nat → nat → nat) a b x y,
    f x y > a × b → f x y + 3 ≥ a × b.
Proof.
  intros. lia.
Qed.
```

# 교환
%%%
tag := "Perm-lab14"
file := "Swapping"
number := false
%%%

자연수 리스트를 정렬하려 한다고 해 봅시다. 정렬 알고리즘의 작은 부품으로서, 리스트의 처음 두 원소의 순서가 맞지 않으면 둘을 맞바꿔야 할 수도 있습니다.

```coq (links := 10)
Definition maybe_swap (al: list nat) : list nat :=
  match al with
  | a :: b :: ar ⇒ if a >? b then b :: a :: ar else a :: b :: ar
  | _ ⇒ al
  end.

Example maybe_swap_123:
  maybe_swap [1; 2; 3] = [1; 2; 3].
Proof. reflexivity. Qed.

Example maybe_swap_321:
  maybe_swap [3; 2; 1] = [2; 3; 1].
Proof. reflexivity. Qed.
```

`maybe_swap`을 두 번 적용한 결과는 한 번 적용한 결과와 같아야 합니다. 즉, `maybe_swap`은 _멱등적_(idempotent)입니다.

```coq (links := 11)
Theorem maybe_swap_idempotent: ∀ al,
    maybe_swap (maybe_swap al) = maybe_swap al.
Proof.
  intros [ | a [ | b al]]; simpl; try reflexivity.
  destruct (a >? b) eqn:H₁; simpl.
  - destruct (b >? a) eqn:H₂; simpl.
    + 
```

이제 어떻게 할까요? 가설들 사이에 모순이 있습니다. `a`가 `b`보다 작으면서 동시에 `b`가 `a`보다 작을 수는 없습니다. 안타깝게도 `lia`는 이를 곧바로 보여 주지 못합니다. `lia`는 `bool`이 아니라 `Prop`에서의 비교에 대해 추론하기 때문입니다.

```coq
      Fail lia.
Abort.
```

물론 `bool`에서의 부등식에 대해 직접 추론해 증명을 마칠 수도 있습니다. 하지만 이런 상황은 정렬을 공부하는 동안 거듭해서 일어날 것입니다.

불리언 검사에 `lia`를 쓸 수 있게 해 주는 장치를 마련해 봅시다.

## 리플렉션
%%%
tag := "Perm-lab15"
number := false
%%%

표준 라이브러리에 정의되어 있는(그리고 [IndProp](../lf/IndProp/)에서 소개한) `reflect` 타입은 명제와 불리언을 연결합니다. 즉, 타입이 `reflect` `P` `b`인 값은 `b`가 `true`이면 `P`의 증명을, `b`가 `false`이면 `¬` `P`의 증명을 담고 있습니다.

```coq
Print reflect.

(*
Inductive reflect (P : Prop) : bool -> Set :=
  | ReflectT :   P -> reflect P true
  | ReflectF : ~ P -> reflect P false
 *)
```

표준 라이브러리에는 `b` `=` `true`가 증명 가능할 때마다 `P`가 증명 가능하다면 `P`가 `b`를 반영(reflect)한다는 정리가 증명되어 있습니다.

```coq (links := 12)
Check iff_reflect : ∀ (P : Prop) (b : bool),
    P ↔ b = true → reflect P b.
```

이 정리를 이용하면 명제 버전의 등호·부등호 연산자가 불리언 연산자의 리플렉션임을 금방 증명할 수 있습니다.

```coq (links := 13)
Lemma eqb_reflect : ∀ x y, reflect (x = y) (x =? y).
Proof.
  intros x y. apply iff_reflect. symmetry.
  apply Nat.eqb_eq.
Qed.

Lemma ltb_reflect : ∀ x y, reflect (x < y) (x <? y).
Proof.
  intros x y. apply iff_reflect. symmetry.
  apply Nat.ltb_lt.
Qed.

Lemma leb_reflect : ∀ x y, reflect (x ≤ y) (x <=? y).
Proof.
  intros x y. apply iff_reflect. symmetry.
  apply Nat.leb_le.
Qed.

Lemma gtb_reflect : ∀ x y, reflect (x > y) (x >? y).
Proof.
  intros x y. apply iff_reflect. symmetry.
  apply Nat.ltb_lt.
Qed.

Lemma geb_reflect : ∀ x y, reflect (x ≥ y) (x >=? y).
Proof.
  intros x y. apply iff_reflect. symmetry.
  apply Nat.leb_le.
Qed.
```

이 보조정리들을 쓰는 예를 하나 봅시다. `(if` `a` `<?` `5` `then` `a` `else` `2)`라는 간단한 프로그램이 있고, 이 프로그램을 평가한 결과가 6보다 작은 수임을 증명하고 싶다고 합시다. 이때 `ltb_reflect`를 "손으로" 쓸 수 있습니다.

```coq (links := 14)
Example reflect_example1: ∀ a,
    (if a <? 5 then a else 2) < 6.
Proof.
  intros a.
  (* 다음 두 줄은 꼭 필요하지는 않지만, destruct가 무슨 일을
     하는지 분명히 보는 데 도움이 됩니다. *)
  assert (R: reflect (a < 5) (a <? 5)) by apply ltb_reflect.
  remember (a <? 5) as guard.
  destruct R as [H|H] eqn:HR.
  × (* ReflectT *) lia.
  × (* ReflectF *) lia.
Qed.
```

`ReflectT` 생성자의 경우, 조건 `a` `<?` `5`는 `true`와 같아야 합니다. 목표의 `if` 식은 이 사실을 이용해 이미 단순화되어 있습니다. 또한 `ReflectT`가 쓰였다면 `a` `<` `5`가 성립한다는 증거 `H`가 있어야 합니다. 여기서부터는 `a` `<` `5`가 `a` `<` `6`을 함축함을 보이기만 하면 됩니다. 부등식에 관한 몇몇 정리를 자동으로 증명할 수 있는 `lia` 택틱이 이를 해냅니다.

`ReflectF` 생성자의 경우, 조건 `a` `<?` `5`는 `false`와 같아야 합니다. 따라서 `if` 식은 `2` `<` `6`으로 단순화되고, 이는 `lia`로 바로 증명할 수 있습니다.

위 증명을 덜 교육적인 방식으로 쓴다면 `assert`와 `remember`를 생략하고 곧바로 `destruct`로 넘어갈 수 있습니다.

```coq (links := 15)
Example reflect_example1': ∀ a,
    (if a <? 5 then a else 2) < 6.
Proof.
  intros a. destruct (ltb_reflect a 5); lia.
Qed.
```

하지만 이 증명도 아직 조금 아쉽습니다. `destruct`에 넘기는 식 `ltb_reflect` `a` `5`만 봐서는 원래 식 `a` `<?` `5`가 무엇인지 한눈에 드러나지 않습니다.

`destruct` `(a` `<?` `5)` 같은 식으로만 말해도 리플렉션을 "공짜로" 얻을 수 있다면 좋을 것입니다. 바로 다음에 만들 것이 그것입니다.

## 불리언 분해 택틱
%%%
tag := "Perm-lab16"
number := false
%%%

이제 여러분이 _사용하고_ 싶어 할 택틱을 하나 만들어 보겠습니다. 다만 그것을 직접 _만드는_ 방법을 자세히 이해할 필요는 없습니다.

이 `reflect` 보조정리 몇 개를 힌트 데이터베이스에 넣어 봅시다. 불리언 분해 택틱에서 쓸 것이므로 이름은 `bdestruct`로 붙입니다.

```coq
Hint Resolve ltb_reflect leb_reflect gtb_reflect geb_reflect eqb_reflect : bdestruct.
```

택틱은 다음과 같은데, 본문은 이해하지 않아도 됩니다. 불리언 식 `b`에 대해 `bdestruct`를 호출하면 앞에서 우리가 했던 것과 같은 종류의 추론, 즉 리플렉션과 분해를 수행합니다. 또한 가설에 있는 부등식의 부정을 단순화하려고 시도합니다.

```coq (links := 16)
Ltac bdestruct X :=
  let H := fresh in let e := fresh "e" in
   evar (e: Prop);
   assert (H: reflect e X); subst e;
    [ auto with bdestruct
    | destruct H as [H|H];
       [ | try first [apply not_lt in H | apply not_le in H]]].
```

이 택틱을 쓰면 지금까지 다뤄 온 예제를 빠르고 읽기 쉽게 처리할 수 있습니다.

```coq (links := 17)
Example reflect_example2: ∀ a,
    (if a <? 5 then a else 2) < 6.
Proof.
  intros.
  bdestruct (a <? 5);  (* 다음 대신: destruct (ltb_reflect a 5). *)
  lia.
Qed.
```

## `maybe_swap` 증명 마무리하기
%%%
tag := "Perm-lab17"
number := false
%%%

이제 `bdestruct`가 있으니 `maybe_swap`의 멱등성 증명을 마칠 수 있습니다.

```coq (links := 18)
Theorem maybe_swap_idempotent: ∀ al,
    maybe_swap (maybe_swap al) = maybe_swap al.
Proof.
  intros [ | a [ | b al]]; simpl; try reflexivity.
  bdestruct (a >? b); simpl.
```

가설이 `a` `>?` `b` `=` `true`가 아니라 `a` `>` `b`라는 점에 주목하세요.

```coq (links := 19)
  - bdestruct (b >? a); simpl.
    + 
```

서로 모순되는 명제 부등식은 `lia`가 처리해 줍니다.

```coq (links := 20)
      lia.
    + reflexivity.
  - bdestruct (a >? b); simpl.
    + lia.
    + reflexivity.
Qed.
```

불리언 비교를 사용하는 프로그램에 대한 정리를 증명할 때는 `destruct`를 쓴 뒤 불리언 연산자에 관한 여러 정리를 적용하기보다, `bdestruct`를 쓴 뒤 `lia`를 쓰세요.

# 순열
%%%
tag := "Perm-lab18"
file := "Permutations"
number := false
%%%

`maybe_swap`에 관한 또 다른 유용한 사실은 이 함수가 리스트에 원소를 더하거나 빼지 않고 순서만 바꾼다는 것입니다. 즉, 출력 리스트는 입력 리스트의 순열입니다. `al`의 원소들을 재배열해 리스트 `bl`을 얻을 수 있으면 리스트 `al`은 리스트 `bl`의 _순열_입니다. 재배열할 때 중복된 원소를 더하거나 빼는 것은 허용되지 않는다는 점에 유의하세요.

Coq의 `Permutation` 라이브러리에는 순열의 귀납적 정의가 있습니다.

```coq
Print Permutation.

(*
 Inductive Permutation {A : Type} : list A -> list A -> Prop :=
  | perm_nil : Permutation
  | perm_skip : forall (x : A) (l l' : list A),
                Permutation l l' ->
                Permutation (x :: l) (x :: l')
  | perm_swap : forall (x y : A) (l : list A),
                Permutation (y :: x :: l) (x :: y :: l)
  | perm_trans : forall l l' l'' : list A,
                 Permutation l l' ->
                 Permutation l' l'' ->
                 Permutation l l''.
 *)
```

"이게 정말 올바른 정의일까?" 하는 의문이 들 수도 있습니다. 실제로 올바른 정의를 얻는 것은 중요합니다. `Permutation`은 탐색 알고리즘과 정렬 알고리즘의 명세에 쓰일 것이기 때문입니다. 명세가 잘못되었다면 우리가 한 "정확성" 증명은 모두 쓸모가 없어집니다.

이것이 정말로 순열의 올바른 명세인지는 분명하지 않습니다. (올바른 명세이긴 하지만, 그 사실이 분명하지는 않습니다.) 명세가 올바르다는 확신을 얻기 위해, 이 정의를 이용해 순열이 마땅히 가져야 할 성질들을 증명해 봅시다.

## 연습문제: 별 2개, 표준 (Permutation\_properties)
%%%
tag := "Perm-lab19"
number := false
%%%

`Permutation` 관계가 가져야 할 바람직한 성질들을 생각해 보고, 자연어로, 혹은 Coq과 자연어를 섞어서 비형식적으로 적어 보세요. 시작에 도움이 되도록 네 가지를 들어 보겠습니다.

* 1\. `Permutation` `al` `bl`이면 `length` `al` `=` `length` `bl`입니다.

* 2\. `Permutation` `al` `bl`이면 `Permutation` `bl` `al`입니다.

* 3\. `[1;1]`은 `[1;2]`의 순열이 결코 아닙니다.

* 4\. `[1;2;3;4]`는 `[3;4;2;1]`의 순열이 맞습니다.

여러분의 과제: 성질을 세 가지 더 추가해 여기에 적으세요.

이제 Coq 라이브러리에 있는 순열에 관한 정리를 모두 살펴봅시다.

```coq (links := 21)
Search Permutation. (* 이 질의의 결과를 훑어보세요! *)
```

위에 적은 성질 가운데 Coq 라이브러리 개발자들이 이미 정리로 증명해 둔 것은 무엇인가요? 여기에 답하세요.

```coq (links := 22)
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_Permutation_properties : option (nat×string) := None.
☐
```

라이브러리에 있는 순열 정리들을 이용해 다음 정리를 증명해 봅시다.

```coq (links := 23)
Example butterfly: ∀ b u t e r f l y : nat,
  Permutation ([b;u;t;t;e;r]++[f;l;y]) ([f;l;u;t;t;e;r]++[b;y]).
Proof.
  intros.
```

양쪽에서 `[u;t;t;e;r]`을 하나로 묶어 봅시다. `change` `t` `with` `u` 택틱은 `t`를 `u`로 바꿉니다. 항 `t`와 `u`는 _변환 가능_해야 하는데, 여기서는 둘이 같은 항으로 평가된다는 뜻입니다.

```coq (links := 24)
  change [b;u;t;t;e;r] with ([b]++[u;t;t;e;r]).
  change [f;l;u;t;t;e;r] with ([f;l]++[u;t;t;e;r]).
```

사실 `[u;t;t;e;r]`에 들어 있는 원소들이 무엇인지는 알 필요가 없습니다. 그 원소들은 잊어버리고 `utter`라는 변수로만 기억해 둡시다.

```coq (links := 25)
  remember [u;t;t;e;r] as utter. clear Hequtter.
```

마찬가지로 `[f;l]`을 묶어 변수로 기억해 둡시다.

```coq (links := 26)
  change [f;l;y] with ([f;l]++[y]).
  remember [f;l] as fl. clear Heqfl.
```

다음으로 양쪽에서 `fl`을 소거해 봅시다. 그러려면 각 리스트의 맨 앞으로 `fl`을 가져와야 합니다. 오른쪽 리스트에서는 `++`의 결합 법칙으로부터 쉽게 따라 나옵니다.

```coq (links := 27)
  replace ((fl ++ utter) ++ [b;y]) with (fl ++ utter ++ [b;y])
    by apply app_assoc.
```

하지만 왼쪽 리스트에서는 결합 법칙만으로는 안 됩니다. 대신 순열에 대해 추론하면서 라이브러리 정리 몇 개를 써야 합니다.

```coq (links := 28)
  apply perm_trans with (fl ++ [y] ++ ([b] ++ utter)).
  - replace (fl ++ [y] ++ [b] ++ utter) with ((fl ++ [y]) ++ [b] ++ utter).
    + apply Permutation_app_comm.
    + rewrite <- app_assoc. reflexivity.

  - 
```

이제 라이브러리 정리 하나가 `fl`을 소거하는 데 도움을 줍니다.

```coq (links := 29)
    apply Permutation_app_head.
```

다음으로 `utter`를 소거해 봅시다.

```coq (links := 30)
    apply perm_trans with (utter ++ [y] ++ [b]).
    + replace ([y] ++ [b] ++ utter) with (([y] ++ [b]) ++ utter).
      × apply Permutation_app_comm.
      × rewrite app_assoc. reflexivity.
    + apply Permutation_app_head.
```

마침내 `y`와 `b`만 남았습니다.

```coq (links := 31)
      apply perm_swap.
Qed.
```

이 예제는 cons(`::`)와 이어 붙이기(`++`)가 들어간 순열을 증명하는 일반적인 방법을 보여 줍니다.

* 양쪽에 모두 나타나는 부분을 찾습니다.

* `Permutation_app_comm`, `perm_swap` 같은 보조정리를 써서 양쪽에서 그 부분을 맨 앞으로 가져옵니다. 이때 `perm_trans`를 아낌없이 씁니다.

* `Permutation_app_head`를 써서 앞에 이어 붙은 부분을 소거합니다. 원소 하나를 소거할 때는 `perm_skip`을 쓸 수도 있습니다.

## 연습문제: 별 3개, 표준 (permut\_example)
%%%
tag := "Perm-lab20"
number := false
%%%

라이브러리의 순열 규칙들을 이용해 다음 정리를 증명하세요. 아래의 `Check` 명령들은 쓸모 있는 보조정리에 대한 힌트입니다. 이것들이 모두 필요하지는 않으며, 어떤 방법으로 접근하느냐에 따라 더 유용한 보조정리가 달라질 것입니다. 원한다면 `Search`로 다른 보조정리를 찾아보세요.

```coq (links := 32)
Check perm_skip.
Check perm_trans.
Check Permutation_refl.
Check Permutation_app_comm.
Check app_assoc.
Check app_nil_r.
Check app_comm_cons.

Example permut_example: ∀ (a b: list nat),
  Permutation (5 :: 6 :: a ++ b) ((5 :: b) ++ (6 :: a ++ [])).
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 표준 (not\_a\_permutation)
%%%
tag := "Perm-lab21"
number := false
%%%

`[1;1]`이 `[1;2]`의 순열이 아님을 증명하세요. 힌트는 `Check` 명령으로 주어져 있습니다.

```coq (links := 33)
Check Permutation_cons_inv.
Check Permutation_length_1_inv.

Example not_a_permutation:
  ¬ Permutation [1;1] [1;2].
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```

## `maybe_swap`의 정확성
%%%
tag := "Perm-lab22"
number := false
%%%

이제 `maybe_swap`이 순열임을, 즉 원소의 순서를 바꿀 뿐 원소를 더하거나 빼지는 않음을 증명할 수 있습니다.

```coq (links := 34)
Theorem maybe_swap_perm: ∀ al,
  Permutation al (maybe_swap al).
Proof.
  (* 수업 시간에 풀이함 *)
  unfold maybe_swap.
  destruct al as [ | a [ | b al]].
  - apply perm_nil.
  - apply Permutation_refl.
  - bdestruct (a >? b).
    + apply perm_swap.
    + apply Permutation_refl.
Qed.
```

또한 `maybe_swap`이 첫 번째 원소가 두 번째 원소보다 작거나 같아지도록 원소들을 재배열한다는 것도 증명할 수 있습니다.

```coq (links := 35)
Definition first_le_second (al: list nat) : Prop :=
  match al with
  | a :: b :: _ ⇒ a ≤ b
  | _ ⇒ True
  end.

Theorem maybe_swap_correct: ∀ al,
    Permutation al (maybe_swap al)
    ∧ first_le_second (maybe_swap al).
Proof.
  intros. split.
  - apply maybe_swap_perm.
  - (* 수업 시간에 풀이함 *)
    unfold maybe_swap.
    destruct al as [ | a [ | b al]]; simpl; auto.
    bdestruct (a >? b); simpl; lia.
Qed.
```

# inversion 택틱
%%%
tag := "Perm-lab23"
file := "An-Inversion-Tactic"
number := false
%%%

Coq의 `inversion` `H` 택틱은 가설 `H`에서 정보를 아주 잘 뽑아내기 때문에, 그 뒤에는 `H`가 완전히 쓸모없어져서 목표에서 `clear`해 버려도 될 때가 있습니다. 또 `inversion`은 보통 몇 가지 등식을 만들어 내니, `subst`까지 해 버리면 어떨까요? `inv` 택틱이 바로 그 일을 합니다.

```coq
Ltac inv H := inversion H; clear H; subst.
```

## 연습문제: 별 3개, 표준 (Forall\_perm)
%%%
tag := "Perm-lab24"
number := false
%%%

`Forall`은 [Logic](../lf/Logic/)에서 정의한 `All` 명제의 Coq 라이브러리 버전인데, 고정점이 아니라 귀납적 명제로 정의되어 있습니다. 이 보조정리를 귀납법으로 증명하세요. 무엇에 대해 귀납법을 쓸지는 직접 정해야 합니다. `al`, `bl`, `Permutation` `al` `bl`, `Forall` `f` `al` 등이 후보입니다.

```coq (links := 36)
Theorem Forall_perm: ∀ {A} (f: A → Prop) al bl,
  Permutation al bl →
  Forall f al → Forall f bl.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

# 요약: 비교와 순열
%%%
tag := "Perm-lab25"
file := "Summary-Comparisons-and-Permutations"
number := false
%%%

정렬 알고리즘과 탐색 알고리즘의 정확성을 증명할 때는 이 장에서 만든 도구들을 써서 비교와 순열에 대해 추론할 것입니다. `maybe_swap` 프로그램은 정렬 프로그램의 아주 작은 예입니다. `maybe_swap_correct`에서 쓴 증명 방식은 이어지는 몇 장에서 (더 큰 규모로) 적용될 것입니다.

```coq
(* 2026-08-24 10:11 *)
```

import VersoManual
import SFVerso
import LF.Logic.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Logic: Rocq에서의 논리" =>
%%%
tag := "Logic"
file := "Logic"
number := false
%%%

지금까지 우리는 수학적 진술(즉, _명제_)과 그 진술이 참이라는 증거를 제시하는 방법(_증명_)의 예를 많이 보았습니다. 특히 등식 명제(`e₁` `=` `e₂`), 함의(`P` `→` `Q`), 양화된 명제(`∀` `x,` `P`)를 폭넓게 다루어 왔습니다. 이 장에서는 Rocq로 그 밖의 익숙한 형태의 논리적 추론을 어떻게 수행할 수 있는지 살펴봅니다.

자세히 들어가기 전에, Rocq에서 수학적 진술이 어떤 지위를 갖는지 잠깐 이야기해 둘 필요가 있습니다. Rocq는 _타입이 있는_ 언어입니다. 즉, 의미 있는 식이라면 모두 그에 딸린 타입을 가집니다. 논리적 주장도 예외가 아닙니다. Rocq에서 증명하려는 모든 진술에는 타입이 있으며, 그 타입은 바로 _명제_의 타입인 `Prop`입니다. `Check` 명령으로 이를 확인할 수 있습니다.

```coq (links := 1)
Check (∀ n m : nat, n + m = m + n) : Prop.
```

Rocq에서는 문법적으로 올바른 명제라면 참이든 아니든 _모두_ `Prop` 타입을 가진다는 점에 유의하세요.

명제_이기만_ 한 것과 _증명할 수 있는_ 것은 전혀 다른 문제입니다!

```coq (links := 2)
Check 2 = 2 : Prop.

Check 3 = 2 : Prop.

Check ∀ n : nat, n = 2 : Prop.
```

사실 명제는 타입을 가질 뿐 아니라, Rocq 세계의 다른 모든 것과 똑같은 방식으로 다룰 수 있는 _일급_ 개체이기도 합니다.

지금까지 명제가 나타나는 주된 장소는 한 군데뿐이었습니다. 바로 `Theorem`(그리고 `Lemma`와 `Example`) 선언입니다.

```coq (links := 3)
Theorem plus_2_2_is_4 :
  2 + 2 = 4.
Proof. reflexivity. Qed.
```

하지만 명제는 다른 방식으로도 쓸 수 있습니다. 예를 들어 다른 종류의 식에 이름을 붙이듯이, `Definition`을 사용해 명제에 이름을 붙일 수 있습니다.

```coq (links := 4)
Definition plus_claim : Prop := 2 + 2 = 4.
Check plus_claim : Prop.
```

이렇게 붙인 이름은 나중에 명제가 필요한 곳이라면 어디에서든 쓸 수 있습니다. 예를 들어 `Theorem` 선언의 주장으로 쓸 수 있습니다.

```coq (links := 5)
Theorem plus_claim_is_true :
  plus_claim.
Proof. reflexivity. Qed.
```

_매개변수화된_ 명제를 작성할 수도 있습니다. 즉, 어떤 타입의 인자를 받아 명제를 반환하는 함수입니다.

예를 들어 다음 함수는 수를 하나 받아, 그 수가 3과 같다고 단언하는 명제를 반환합니다.

```coq (links := 6)
Definition is_three (n : nat) : Prop :=
  n = 3.
Check is_three : nat → Prop.
```

Rocq에서는 명제를 반환하는 함수가 그 인자의 _성질_을 정의한다고 말합니다.

예를 들어 다음은 익숙한 개념인 _단사 함수_를 정의하는 (다형적) 성질입니다.

```coq (links := 7)
Definition injective {A B} (f : A → B) : Prop :=
  ∀ x y : A, f x = f y → x = y.

Lemma succ_inj : injective S.
Proof.
  intros x y H. injection H as H₁. apply H₁.
Qed.
```

익숙한 동등성 연산자 `=`는 `Prop`을 반환하는 (이항) 함수입니다.

식 `n` `=` `m`은 `eq` `n` `m`에 대한 문법적 설탕입니다(Rocq 표준 라이브러리에서 `Notation` 메커니즘으로 정의되어 있습니다).

`eq`는 어떤 타입의 원소에든 쓸 수 있으므로 다형적이기도 합니다.

```coq (links := 8)
Check @eq : ∀ A : Type, A → A → Prop.
```

(`eq` 대신 `@eq`라고 쓴 것에 유의하세요. `eq`의 타입 인자 `A`는 암묵적 인자로 선언되어 있으므로, `eq`의 전체 타입을 보려면 이 암묵적 인자의 추론을 꺼야 합니다.)

# 논리 연결사
%%%
tag := "Logic-lab187"
file := "Logical-Connectives"
number := false
%%%

## 논리곱
%%%
tag := "Logic-lab188"
number := false
%%%

명제 `A`와 `B`의 _논리곱_, 또는 _논리적 AND_는 `A` `∧` `B`로 쓰며, `A`와 `B`가 모두 참이라는 주장을 나타냅니다.

```coq (links := 9)
Example and_example : 3 + 4 = 7 ∧ 2 × 2 = 4.
```

논리곱을 증명하려면 `split` 택틱으로 시작합니다. 이 택틱은 진술의 각 부분마다 하나씩, 두 개의 하위 목표를 만들어 냅니다.

```coq
Proof.
  split.
  - (* 3 + 4 = 7 *) reflexivity.
  - (* 2 * 2 = 4 *) reflexivity.
Qed.
```

임의의 명제 `A`와 `B`에 대해 `A`와 `B`가 각각 참이라고 가정하면, `A` `∧` `B` 또한 참이라고 결론 내릴 수 있습니다. Rocq 라이브러리는 이 일을 하는 함수 `conj`를 제공합니다.

```coq (links := 10)
Check @conj : ∀ A B : Prop, A → B → A ∧ B.
```

가설이 있는 정리를 어떤 목표에 적용하면 그 정리의 가설 수만큼 하위 목표가 생기므로, `conj`를 적용하면 `split`과 같은 효과를 얻을 수 있습니다.

```coq (links := 11)
Example and_example' : 3 + 4 = 7 ∧ 2 × 2 = 4.
Proof.
  apply conj.
  - (* 3 + 4 = 7 *) reflexivity.
  - (* 2 + 2 = 4 *) reflexivity.
Qed.
```

### 연습문제: 별 2개, 표준 (plus\_is\_O)
%%%
tag := "Logic-lab189"
number := false
%%%

```coq (links := 12)
Example plus_is_O :
  ∀ n m : nat, n + m = 0 → n = 0 ∧ m = 0.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

논리곱 진술을 증명하는 방법은 이 정도면 충분합니다. 반대 방향으로 가려면, 즉 논리곱 가설을 다른 무언가를 증명하는 데 _사용_하려면 익숙한 `destruct` 택틱을 쓰면 됩니다.

현재 증명 문맥에 `A` `∧` `B` 형태의 가설 `H`가 있을 때 `destruct` `H` `as` `[HA` `HB]`라고 쓰면, 문맥에서 `H`가 제거되고 두 개의 새 가설로 대체됩니다. 하나는 `A`가 참이라는 `HA`이고, 다른 하나는 `B`가 참이라는 `HB`입니다.

```coq (links := 13)
Lemma and_example2 :
  ∀ n m : nat, n = 0 ∧ m = 0 → n + m = 0.
Proof.
  (* 수업 시간에 풀이함 *)
  intros n m H.
  destruct H as [Hn Hm].
  rewrite Hn. rewrite Hm.
  reflexivity.
Qed.
```

늘 그렇듯이 `H`를 도입한 뒤에 분해하는 대신, 도입하는 바로 그 자리에서 분해할 수도 있습니다.

```coq (links := 14)
Lemma and_example2' :
  ∀ n m : nat, n = 0 ∧ m = 0 → n + m = 0.
Proof.
  intros n m [Hn Hm].
  rewrite Hn. rewrite Hm.
  reflexivity.
Qed.
```

정리를 두 개의 별도 전제로 진술할 수도 있었을 텐데, 왜 굳이 두 가설 `n` `=` `0`과 `m` `=` `0`을 하나의 논리곱으로 묶었는지 궁금할 수도 있습니다.

```coq (links := 15)
Lemma and_example2'' :
  ∀ n m : nat, n = 0 → m = 0 → n + m = 0.
Proof.
  intros n m Hn Hm.
  rewrite Hn. rewrite Hm.
  reflexivity.
Qed.
```

이 정리에 한해서는 두 방식 모두 괜찮습니다. 하지만 논리곱 가설을 다루는 방법을 이해하는 것은 중요합니다. 특히 규모가 큰 개발에서는 증명의 중간 단계에서 논리곱이 자주 생겨나기 때문입니다. 간단한 예를 들어 보겠습니다.

```coq (links := 16)
Lemma and_example3 :
  ∀ n m : nat, n + m = 0 → n × m = 0.
Proof.
  intros n m H.
  apply plus_is_O in H.
  destruct H as [Hn Hm].
  rewrite Hn. reflexivity.
Qed.
```

또 흔한 상황으로, `A` `∧` `B`는 알고 있지만 어떤 문맥에서는 `A`만, 또는 `B`만 필요한 경우가 있습니다. 이럴 때는 `destruct`를 하되(`intros`의 일부로 암묵적으로 할 수도 있습니다), 밑줄 패턴 `_`를 써서 필요 없는 쪽 논리곱 항은 그냥 버리라고 표시하면 됩니다.

```coq (links := 17)
Lemma proj1 : ∀ P Q : Prop,
  P ∧ Q → P.
Proof.
  intros P Q HPQ.
  destruct HPQ as [HP _].
  apply HP. Qed.
```

### 연습문제: 별 1개, 표준, 선택 (proj2)
%%%
tag := "Logic-lab190"
number := false
%%%

```coq (links := 18)
Lemma proj2 : ∀ P Q : Prop,
  P ∧ Q → Q.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

마지막으로, 논리곱의 순서를 바꾸거나 여러 겹 논리곱의 묶음을 바꿔야 할 때가 있습니다. 다음 교환 법칙과 결합 법칙 정리의 증명에서 그 모습을 볼 수 있습니다.

```coq (links := 19)
Theorem and_commut : ∀ P Q : Prop,
  P ∧ Q → Q ∧ P.
Proof.
  intros P Q [HP HQ].
  split.
    - (* 왼쪽 *) apply HQ.
    - (* 오른쪽 *) apply HP. Qed.
```

### 연습문제: 별 1개, 표준 (and\_assoc)
%%%
tag := "Logic-lab191"
number := false
%%%

다음 결합 법칙의 증명에서 _중첩된_ `intros` 패턴이 가설 `H` `:` `P` `∧` `(Q` `∧` `R)`을 `HP` `:` `P`, `HQ` `:` `Q`, `HR` `:` `R`로 분해하는 방식을 눈여겨보세요. 증명을 완성하세요.

```coq (links := 20)
Theorem and_assoc : ∀ P Q R : Prop,
  P ∧ (Q ∧ R) → (P ∧ Q) ∧ R.
Proof.
  intros P Q R [HP [HQ HR]].
  (* 여기를 채우세요 *) Admitted.
☐
```

중위 표기법 `∧`는 사실 `and` `A` `B`에 대한 문법적 설탕일 뿐입니다. 즉, `and`는 두 명제를 인자로 받아 명제를 내놓는 Rocq 연산자입니다.

```coq (links := 21)
Check and : Prop → Prop → Prop.
```

## 논리합
%%%
tag := "Logic-lab192"
number := false
%%%

또 하나의 중요한 연결사는 두 명제의 _논리합_, 또는 _논리적 OR_입니다. `A` `∨` `B`는 `A`와 `B` 중 어느 하나라도 참이면 참입니다. 이 중위 표기법은 `or` `A` `B`를 나타내며, 여기서 `or` `:` `Prop` `→` `Prop` `→` `Prop`입니다.

증명에서 논리합 가설을 사용하려면 경우 분석을 합니다. `nat` 같은 다른 데이터 타입과 마찬가지로, 경우 분석은 `destruct`로 명시적으로 할 수도 있고 `intros` 패턴으로 암묵적으로 할 수도 있습니다.

```coq (links := 22)
Lemma factor_is_O:
  ∀ n m : nat, n = 0 ∨ m = 0 → n × m = 0.
Proof.
  (* 이 intro 패턴은
     n = 0 ∨ m = 0에 대해 암묵적으로 경우 분석을 합니다... *)
  intros n m [Hn | Hm].
  - (* 여기서는 n = 0 *)
    rewrite Hn. reflexivity.
  - (* 여기서는 m = 0 *)
    rewrite Hm. rewrite <- mult_n_O.
    reflexivity.
Qed.
```

이 예에서 볼 수 있듯이, 논리합 `A` `∨` `B`에 대해 경우 분석을 하면 두 가지 증명 의무를 따로따로 해결해야 합니다. 각각은 서로 다른 가정 아래에서 결론이 성립함을 보이는 것으로, 첫 번째 하위 목표에서는 `A`를, 두 번째 하위 목표에서는 `B`를 가정합니다.

경우 분석 패턴 `[Hn` `|` `Hm]`을 쓰면 각 하위 목표에 생기는 가설에 이름을 붙일 수 있습니다.

반대로 논리합이 성립함을 보이려면 어느 한쪽이 성립함을 보이는 것으로 충분합니다. 이는 `left`와 `right` 택틱으로 할 수 있습니다. 이름에서 알 수 있듯이 앞의 것은 논리합의 왼쪽을, 뒤의 것은 오른쪽을 증명하도록 요구합니다. 다음은 아주 간단한 사용 예입니다...

```coq (links := 23)
Lemma or_intro_l : ∀ A B : Prop, A → A ∨ B.
Proof.
  intros A B HA.
  left.
  apply HA.
Qed.
```

... 그리고 다음은 `left`와 `right`가 모두 필요한, 조금 더 흥미로운 예입니다.

```coq (links := 24)
Lemma zero_or_succ :
  ∀ n : nat, n = 0 ∨ n = S (pred n).
Proof.
  (* 수업 시간에 풀이함 *)
  intros [|n'].
  - left. reflexivity.
  - right. reflexivity.
Qed.
```

### 연습문제: 별 2개, 표준 (mult\_is\_O)
%%%
tag := "Logic-lab193"
number := false
%%%

```coq (links := 25)
Lemma mult_is_O :
  ∀ n m, n × m = 0 → n = 0 ∨ m = 0.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 1개, 표준 (or\_commut)
%%%
tag := "Logic-lab194"
number := false
%%%

```coq (links := 26)
Theorem or_commut : ∀ P Q : Prop,
  P ∨ Q  → Q ∨ P.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 거짓과 부정
%%%
tag := "Logic-lab195"
number := false
%%%

지금까지는 주로 덧셈은 교환 법칙을 만족한다, 리스트 이어 붙이기는 결합 법칙을 만족한다 같은 "긍정적인" 진술을 증명하는 데 관심을 두었습니다. 하지만 때로는 어떤 명제가 참이 _아님_을 보이는 부정적인 결과에도 관심이 있습니다. 이런 진술은 논리 부정 연산자 `¬`로 표현합니다.

부정이 어떻게 동작하는지 이해하기 위해, {ref "Tactics"}[Tactics] 장에서 본 _폭발 원리_를 떠올려 봅시다. 폭발 원리는 모순을 가정하면 다른 어떤 명제든 유도할 수 있다는 원리입니다.

이 직관을 따르면 `¬` `P`("`P`가 아니다")를 `∀` `Q,` `P` `→` `Q`로 정의할 수 있을 것입니다.

Rocq는 실제로는 이와 동치이지만 조금 다른 방식을 택해, `¬` `P`를 `P` `→` `False`로 정의합니다. 여기서 `False`는 표준 라이브러리에 정의된, 증명할 수 없는 특정한 명제입니다.

```coq (links := 27)
Definition not (P:Prop) := P → False.

Check not : Prop → Prop.

Notation "~ x" := (not x) : type_scope.
```

`False`는 모순인 명제이므로 폭발 원리가 여기에도 적용됩니다. 문맥에 `False`를 가져올 수만 있다면, 거기에 `destruct`를 써서 어떤 목표든 완료할 수 있습니다.

```coq (links := 28)
Theorem ex_falso_quodlibet : ∀ (P:Prop),
  False → P.
Proof.
  intros P contra.
  destruct contra. Qed.
```

라틴어 _ex falso quodlibet_는 글자 그대로 "거짓으로부터는 무엇이든 원하는 것이 따라 나온다"는 뜻이며, 폭발 원리를 가리키는 또 다른 흔한 이름입니다.

### 연습문제: 별 2개, 표준, 선택 (not\_implies\_our\_not)
%%%
tag := "Logic-lab196"
number := false
%%%

Rocq의 부정 정의가 위에서 말한 직관적인 정의를 함의함을 보이세요.

힌트: Rocq의 `not` 정의에 익숙해지는 동안에는 증명의 앞부분에서 `unfold` `not`을 해 두면 도움이 될 수 있습니다.

```coq (links := 29)
Theorem not_implies_our_not : ∀ (P:Prop),
  ¬ P → (∀ (Q:Prop), P → Q).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

같지 않음은 부정 진술 가운데 매우 흔한 형태여서, 이를 위한 특별한 표기법이 있습니다.

```coq (links := 30)
Notation "x <> y" := (~(x = y)) : type_scope.
```

예를 들면 다음과 같습니다.

```coq (links := 31)
Theorem zero_not_one : 0 ≠ 1.
Proof.
```

명제 `0` `≠` `1`은 `~(0` `=` `1)`, 즉 `not` `(0` `=` `1)`과 정확히 같으며, 이를 펼치면 `(0` `=` `1)` `→` `False`가 됩니다. (여기서는 이 점을 보여 주려고 `unfold` `not`을 명시적으로 사용했지만, 보통은 생략해도 됩니다.)

```coq (links := 32)
  unfold not.
```

같지 않음을 증명하려면 반대되는 등식을 가정하고...

```coq
  intros contra.
```

... 그로부터 모순을 이끌어 내면 됩니다. 여기서는 등식 `O` `=` `S` `O`가 생성자 `O`와 `S`가 서로 구별된다는 사실과 모순되므로, `discriminate`가 처리해 줍니다.

```coq
  discriminate contra.
Qed.
```

Rocq에서 부정을 다루는 데 익숙해지려면 약간의 연습이 필요합니다. 부정이 들어간 주장이 왜 성립하는지 _여러분_은 완벽하게 이해하더라도, 처음에는 Rocq가 그것을 이해하게 만드는 방법을 알아내기가 조금 까다로울 수 있습니다!

몸풀기 삼아 익숙한 사실 몇 가지의 증명을 살펴봅시다.

```coq (links := 33)
Theorem not_False :
  ¬ False.
Proof.
  unfold not. intros H. destruct H. Qed.

Theorem contradiction_implies_anything : ∀ P Q : Prop,
  (P ∧ ¬P) → Q.
Proof.
  (* 수업 시간에 풀이함 *)
  intros P Q [HP HNP]. unfold not in HNP.
  apply HNP in HP. destruct HP. Qed.

Theorem double_neg : ∀ P : Prop,
  P → ~~P.
Proof.
  (* 수업 시간에 풀이함 *)
  intros P H. unfold not. intros G. apply G. apply H. Qed.
```

### 연습문제: 별 2개, 고급, 선택 (double\_neg\_informal)
%%%
tag := "Logic-lab197"
number := false
%%%

`double_neg`의 _비형식적_ 증명을 작성하세요.

_정리_: 임의의 명제 `P`에 대해 `P`는 `~~P`를 함의합니다.

```coq (links := 34)
(* 여기를 채우세요 *)

(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_double_neg_informal : option (nat×string) := None.
☐
```

### 연습문제: 별 1개, 표준, 특히 유용 (contrapositive)
%%%
tag := "Logic-lab198"
number := false
%%%

```coq (links := 35)
Theorem contrapositive : ∀ (P Q : Prop),
  (P → Q) → (¬Q → ¬P).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 1개, 표준 (not\_both\_true\_and\_false)
%%%
tag := "Logic-lab199"
number := false
%%%

```coq (links := 36)
Theorem not_both_true_and_false : ∀ P : Prop,
  ¬ (P ∧ ¬P).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 1개, 고급 (not\_PNP\_informal)
%%%
tag := "Logic-lab200"
number := false
%%%

명제 `∀` `P` `:` `Prop,` `~(P` `∧` `¬P)`의 비형식적 증명을 (영어로) 작성하세요.

```coq (links := 37)
(* 여기를 채우세요 *)

(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_not_PNP_informal : option (nat×string) := None.
☐
```

### 연습문제: 별 2개, 표준 (de\_morgan\_not\_or)
%%%
tag := "Logic-lab201"
number := false
%%%

Augustus De Morgan의 이름을 딴 _드모르간 법칙_은 부정이 논리곱 및 논리합과 어떻게 상호 작용하는지를 설명합니다. 다음 법칙은 "논리합의 부정은 부정들의 논리곱이다"라고 말합니다. 이와 쌍대인 법칙 `de_morgan_not_and_not`도 있는데, 이 장의 끝에서 다시 다루겠습니다.

```coq (links := 38)
Theorem de_morgan_not_or : ∀ (P Q : Prop),
    ¬ (P ∨ Q) → ¬P ∧ ¬Q.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 1개, 표준, 선택 (not\_S\_inverse\_pred)
%%%
tag := "Logic-lab202"
number := false
%%%

자연수를 다루고 있으므로, `S`와 `pred`가 서로의 역함수라는 주장이 거짓임을 증명할 수 있습니다.

```coq (links := 39)
Lemma not_S_pred_n : ~(∀ n : nat, S (pred n) = n).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

같지 않음에는 부정이 포함되어 있으므로, 이를 능숙하게 다루는 데에도 약간의 연습이 필요합니다. 유용한 요령을 하나 소개합니다.

말이 안 되는 목표(예를 들어 목표 상태가 `false` `=` `true`인 경우)를 증명하려 하고 있다면, `ex_falso_quodlibet`을 적용해 목표를 `False`로 바꾸세요.

이렇게 하면 문맥에 있을 수 있는 `¬P` 형태의 가정, 특히 `x≠y` 형태의 가정을 사용하기가 쉬워집니다.

```coq (links := 40)
Theorem not_true_is_false : ∀ b : bool,
  b ≠ true → b = false.
Proof.
  intros b H. destruct b eqn:HE.
  - (* b = true *)
    unfold not in H.
    apply ex_falso_quodlibet.
    apply H. reflexivity.
  - (* b = false *)
    reflexivity.
Qed.
```

`ex_falso_quodlibet`을 사용하는 추론은 아주 흔하기 때문에, Rocq는 이를 적용하는 내장 택틱 `exfalso`를 제공합니다.

```coq (links := 41)
Theorem not_true_is_false' : ∀ b : bool,
  b ≠ true → b = false.
Proof.
  intros [] H. (* 여기서 암묵적으로 b를 destruct한다는 점에 유의하세요! *)
  - (* b = true *)
    unfold not in H.
    exfalso. (* <=== *)
    apply H. reflexivity.
  - (* b = false *) reflexivity.
Qed.
```

### 연습문제: 별 2개, 표준, 선택 (S\_pred\_not\_zero)
%%%
tag := "Logic-lab203"
number := false
%%%

음이 아닌 자연수에 대해서는 후속자 함수가 선행자 함수의 역함수라는 것도 증명할 수 있습니다.

```coq (links := 42)
Lemma S_pred_not_zero : ∀ n, n≠0 → S (pred n) = n.
Proof.
   (* 여기를 채우세요 *) Admitted.
☐
```

## 참
%%%
tag := "Logic-lab204"
number := false
%%%

Rocq 표준 라이브러리는 `False` 말고도 자명하게 참인 명제 `True`를 정의합니다. 이를 증명하려면 역시 표준 라이브러리에 정의된 상수 `I` `:` `True`를 사용합니다.

```coq (links := 43)
Lemma True_is_true : True.
Proof. apply I. Qed.
```

널리 쓰이는 `False`와 달리 `True`는 비교적 드물게 쓰입니다. 목표로 나타나면 증명하기가 자명하고(그래서 재미가 없고), 가설로 나타나면 아무런 유용한 정보도 주지 않기 때문입니다.

하지만 조건문을 사용해 복잡한 `Prop`을 정의할 때나 고차 `Prop`의 매개변수로 쓸 때는 `True`가 꽤 유용할 수 있습니다. 이에 대해서는 나중에 다시 다루겠습니다.

지금은 `discriminate`를 직접 쓰지 않고, `True`와 `False`를 사용해 `discriminate` 택틱과 비슷한 효과를 내는 방법을 살펴봅시다.

패턴 매칭을 쓰면 생성자마다 다른 일을 하게 할 수 있습니다. 만약 서로 다른 두 생성자를 적용한 결과가 같다고 가정한다면, `match`를 사용해 (`False`처럼) 증명할 수 없는 진술을 (`True`처럼) 증명할 수 있는 진술로 바꿀 수 있습니다.

```coq (links := 44)
Definition disc_fn (n: nat) : Prop :=
  match n with
  | O ⇒ True
  | S _ ⇒ False
  end.

Theorem disc_example : ∀ n, ¬ (O = S n).
Proof.
  intros n contra.
  assert (H : disc_fn O). { simpl. apply I. }
  rewrite contra in H. simpl in H. apply H.
Qed.
```

이를 다른 생성자로 일반화하려면 `disc_fn`의 적절한 변형을 마련하기만 하면 됩니다. 다른 결론으로 일반화하려면 `exfalso`를 써서 결론을 `False`로 바꾸면 됩니다.

내장 택틱 `discriminate`가 이 모든 일을 대신 처리해 줍니다.

### 연습문제: 별 2개, 고급, 선택 (nil\_is\_not\_cons)
%%%
tag := "Logic-lab205"
number := false
%%%

위와 같은 기법을 사용해 `nil` `≠` `x` `::` `xs`임을 보이세요. `discriminate` 택틱은 사용하지 마세요.

```coq (links := 45)
Theorem nil_is_not_cons : ∀ X (x : X) (xs : list X), ¬ (nil = x :: xs).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 논리적 동치
%%%
tag := "Logic-lab206"
number := false
%%%

```coq
Print "<->".
```

두 명제의 참·거짓이 같다고 단언하는 편리한 "필요충분조건" 연결사는 그저 두 함의의 논리곱입니다.

```coq
Print "<->".
```

```coq (links := 46)
(* ===>
     Notation "A <-> B" := (iff A B)

     iff = fun A B : Prop => (A -> B) /\ (B -> A)
         : Prop -> Prop -> Prop

     Arguments iff (A B)*)

Theorem iff_sym : ∀ P Q : Prop,
  (P ↔ Q) → (Q ↔ P).
Proof.
  (* 수업 시간에 풀이함 *)
  intros P Q [HAB HBA].
  split.
  - (* -> *) apply HBA.
  - (* <- *) apply HAB. Qed.

Lemma not_true_iff_false : ∀ b,
  b ≠ true ↔ b = false.
Proof.
  intros b. split.
  - (* -> *) apply not_true_is_false.
  - (* <- *)
    intros H. rewrite H. intros H'. discriminate H'.
Qed.
```

`↔`가 사실은 내부적으로 `and`라는 점을 굳이 의식하지 않고도, `apply`를 어느 방향으로든 `↔`와 함께 사용할 수 있습니다.

```coq (links := 47)
Lemma apply_iff_example1:
  ∀ P Q R : Prop, (P ↔ Q) → (Q → R) → (P → R).
Proof.
  intros P Q R Hiff H HP. apply H. apply Hiff (* P -> Q *). apply HP.
Qed.

Lemma apply_iff_example2:
  ∀ P Q R : Prop, (P ↔ Q) → (P → R) → (Q → R).
Proof.
  intros P Q R Hiff H HQ. apply H. apply Hiff (* Q -> P *). apply HQ.
Qed.
```

### 연습문제: 별 1개, 표준, 선택 (iff\_properties)
%%%
tag := "Logic-lab207"
number := false
%%%

위에서 본 `↔`의 대칭성 증명(`iff_sym`)을 참고하여, `↔`가 반사적이고 추이적이기도 함을 증명하세요.

```coq (links := 48)
Theorem iff_refl : ∀ P : Prop,
  P ↔ P.
Proof.
  (* 여기를 채우세요 *) Admitted.

Theorem iff_trans : ∀ P Q R : Prop,
  (P ↔ Q) → (Q ↔ R) → (P ↔ R).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 3개, 표준 (or\_distributes\_over\_and)
%%%
tag := "Logic-lab208"
number := false
%%%

```coq (links := 49)
Theorem or_distributes_over_and : ∀ P Q R : Prop,
  P ∨ (Q ∧ R) ↔ (P ∨ Q) ∧ (P ∨ R).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 세토이드와 논리적 동치
%%%
tag := "Logic-lab209"
number := false
%%%

Rocq의 택틱 중 일부는 `iff` 진술을 특별하게 취급하여, 저수준의 증명 상태 조작을 일부 덜어 줍니다. 특히 `rewrite`와 `reflexivity`는 등식뿐 아니라 `iff` 진술에도 쓸 수 있습니다. 이 동작을 사용하려면 이를 지원하는 Rocq 라이브러리를 가져와야 합니다.

```coq (links := 50)
From Stdlib Require Import Setoids.Setoid.
```

"세토이드(setoid)"란 동치 관계, 즉 반사적이고 대칭적이며 추이적인 관계를 갖춘 집합입니다. 집합의 두 원소가 그 관계에 따라 동치이면 `rewrite`를 사용해 하나를 다른 하나로 바꿀 수 있습니다.

Rocq의 동등성 관계 `=`에서 이미 이를 본 적이 있습니다. `x` `=` `y`일 때 `rewrite`를 사용해 `x`를 `y`로 바꾸거나 그 반대로 바꿀 수 있었습니다.

마찬가지로 논리적 동치 관계 `↔`도 반사적이고 대칭적이며 추이적이므로, 이를 사용해 명제의 한 부분을 다른 것으로 바꿀 수 있습니다. `P` `↔` `Q`이면 `rewrite`를 사용해 `P`를 `Q`로 바꾸거나 그 반대로 바꿀 수 있습니다.

다음은 이 택틱들이 `iff`와 함께 어떻게 동작하는지 보여 주는 간단한 예입니다.

먼저 기본적인 iff 동치 몇 가지를 증명해 봅시다. (이 증명들에서는 아직 세토이드를 사용하지 않습니다.)

```coq (links := 51)
Lemma mul_eq_0 : ∀ n m, n × m = 0 ↔ n = 0 ∨ m = 0.
Proof.
  split.
  - apply mult_is_O.
  - apply factor_is_O.
Qed.

Theorem or_assoc :
  ∀ P Q R : Prop, P ∨ (Q ∨ R) ↔ (P ∨ Q) ∨ R.
Proof.
  intros P Q R. split.
  - intros [H | [H | H]].
    + left. left. apply H.
    + left. right. apply H.
    + right. apply H.
  - intros [[H | H] | H].
    + left. apply H.
    + right. left. apply H.
    + right. right. apply H.
Qed.
```

이제 이 사실들을 `rewrite` 및 `reflexivity`와 함께 사용하면, 최상위 iff를 나누지 _않고도_ 위의 `mult_eq_0` 사실의 삼항 버전을 증명할 수 있습니다.

```coq (links := 52)
Lemma mul_eq_0_ternary :
  ∀ n m p, n × m × p = 0 ↔ n = 0 ∨ m = 0 ∨ p = 0.
Proof.
  intros n m p.
  rewrite mul_eq_0. rewrite mul_eq_0. rewrite or_assoc.
  reflexivity.
Qed.
```

## 존재 양화
%%%
tag := "Logic-lab210"
number := false
%%%

또 하나의 기본적인 논리 연결사는 _존재 양화_입니다. 타입 `T`의 어떤 `x`가 있어서 어떤 성질 `P`가 `x`에 대해 성립한다고 말하려면 `∃` `x` `:` `T,` `P`라고 씁니다. `∀`와 마찬가지로, Rocq가 문맥으로부터 `x`의 타입을 추론할 수 있으면 타입 표기 `:` `T`는 생략할 수 있습니다.

`∃` `x,` `P` 형태의 진술을 증명하려면, `x`를 어떤 구체적인 값으로 골랐을 때 `P`가 성립함을 보여야 합니다. 이 값을 존재 진술의 _증인_이라고 합니다. 증명은 두 단계로 이루어집니다. 먼저 택틱 `∃` `t`를 호출해 어떤 증인 `t`를 염두에 두고 있는지 Rocq에 명시적으로 알려 줍니다. 그런 다음 `x`가 나타나는 곳을 모두 `t`로 바꾼 뒤 `P`가 성립함을 증명합니다.

```coq (links := 53)
Definition Even x := ∃ n : nat, x = double n.
Check Even : nat → Prop.

Lemma four_is_Even : Even 4.
Proof.
  unfold Even. ∃ 2. reflexivity.
Qed.
```

반대로 문맥에 존재 가설 `∃` `x,` `P`가 있으면, 이를 분해해 증인 `x`와 `P`가 `x`에 대해 성립한다는 가설을 얻을 수 있습니다.

```coq (links := 54)
Theorem exists_example_2 : ∀ n,
  (∃ m, n = 4 + m) →
  (∃ o, n = 2 + o).
Proof.
  (* 수업 시간에 풀이함 *)
  intros n [m Hm]. (* 여기서 암묵적으로 destruct한다는 점에 유의하세요 *)
  ∃ (2 + m).
  apply Hm. Qed.
```

### 연습문제: 별 1개, 표준, 특히 유용 (dist\_not\_exists)
%%%
tag := "Logic-lab211"
number := false
%%%

"모든 `x`에 대해 `P`가 성립한다"는 것이 "`P`가 성립하지 않는 `x`는 존재하지 않는다"를 함의함을 증명하세요. (힌트: `destruct` `H` `as` `[x` `E]`는 존재 가정에도 쓸 수 있습니다!)

```coq (links := 55)
Theorem dist_not_exists : ∀ (X:Type) (P : X → Prop),
  (∀ x, P x) → ¬ (∃ x, ¬ P x).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준 (dist\_exists\_or)
%%%
tag := "Logic-lab212"
number := false
%%%

존재 양화가 논리합에 대해 분배됨을 증명하세요.

```coq (links := 56)
Theorem dist_exists_or : ∀ (X:Type) (P Q : X → Prop),
  (∃ x, P x ∨ Q x) ↔ (∃ x, P x) ∨ (∃ x, Q x).
Proof.
   (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 3개, 표준, 선택 (leb\_plus\_exists)
%%%
tag := "Logic-lab213"
number := false
%%%

```coq (links := 57)
Theorem leb_plus_exists : ∀ n m, n <=? m = true → ∃ x, m = n+x.
Proof.
(* 여기를 채우세요 *) Admitted.

Theorem plus_exists_leb : ∀ n m, (∃ x, m = n+x) → n <=? m = true.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

# 되짚어 보기 — Rocq의 논리 연결사
%%%
tag := "Logic-lab214"
file := "Recap-Logical-connectives-in-Rocq"
number := false
%%%

Rocq의 논리 연결사를 요약하면 다음과 같습니다.

## 기본 연결사:
%%%
tag := "Logic-lab215"
number := false
%%%

* `and` `:` `Prop` `→` `Prop` `→` `Prop` (논리곱):

  * `split` 택틱으로 도입

  * `destruct` `H` `as` `[H₁` `H₂]`로 제거

* `or` `:` `Prop` `→` `Prop` `→` `Prop` (논리합):

  * `left`와 `right` 택틱으로 도입

  * `destruct` `H` `as` `[H₁` `|` `H₂]`로 제거

* `False` `:` `Prop`

  * `destruct` `H` `as` `[]`로 제거

* `True` `:` `Prop`

  * `apply` `I`로 도입하지만, 그다지 유용하지는 않음

* `ex` `:` `∀` `A:Type,` `(A` `→` `Prop)` `→` `Prop` (존재 양화)

  * `∃` `w`로 도입

  * `destruct` `H` `as` `[x` `H]`로 제거

## 유도된 연결사:
%%%
tag := "Logic-lab216"
number := false
%%%

* `not` `:` `Prop` `→` `Prop` (부정):

  * `not` `P`는 `P` `→` `False`로 정의됨

* `iff` `:` `Prop` `→` `Prop` `→` `Prop` (논리적 동치):

  * `iff` `P` `Q`는 `(P` `→` `Q)` `∧` `(Q` `→` `P)`로 정의됨

## 처음부터 사용해 온 기초 연결사:
%%%
tag := "Logic-lab217"
number := false
%%%

* 동등성 (`e₁` `=` `e₂`)

* 함의 (`P` `→` `Q`)

* 전칭 양화 (`∀` `x,` `P`)

# 명제로 프로그래밍하기
%%%
tag := "Logic-lab218"
file := "Programming-with-Propositions"
number := false
%%%

지금까지 본 논리 연결사들은 더 단순한 명제로부터 복잡한 명제를 정의할 수 있는 풍부한 어휘를 제공합니다. 예로, 원소 `x`가 리스트 `l`에 나타난다는 주장을 어떻게 표현할 수 있는지 살펴봅시다. 이 성질은 단순한 재귀적 구조를 가진다는 점에 주목하세요.

* `l`이 빈 리스트이면 `x`는 거기에 나타날 수 없으므로, "`x`가 `l`에 나타난다"는 성질은 그냥 거짓입니다.

- 그렇지 않으면 `l`은 `x'` `::` `l'` 형태입니다. 이 경우 `x`가 `x'`와 같거나 `l'`에 나타나면 `x`는 `l`에 나타납니다.

이를 그대로 옮기면, 원소 하나와 리스트 하나를 받아서... 명제를 반환하는 간단한 재귀 함수가 됩니다!

```coq (links := 58)
Fixpoint In {A : Type} (x : A) (l : list A) : Prop :=
  match l with
  | [] ⇒ False
  | x' :: l' ⇒ x' = x ∨ In x l'
  end.
```

`In`을 구체적인 리스트에 적용하면, 중첩된 논리합들의 구체적인 나열로 펼쳐집니다.

```coq (links := 59)
Example In_example_1 : In 4 [1; 2; 3; 4; 5].
Proof.
  (* 수업 시간에 풀이함 *)
  simpl. right. right. right. left. reflexivity.
Qed.

Example In_example_2 :
  ∀ n, In n [2; 4] → Even n.
Proof.
  (* 수업 시간에 풀이함 *)
  intros n H. unfold Even. simpl in H.
  destruct H as [H | [H | []]].
  - rewrite <- H. ∃ 1. reflexivity.
  - rewrite <- H. ∃ 2. reflexivity.
Qed.
```

(빈 패턴을 사용해 마지막 경우를 _지나가는 김에_ 해치운 것에 주목하세요.)

`In`이 들어간 더 일반적인 진술에 대해서도 추론할 수 있습니다.

```coq (links := 60)
Theorem In_map :
  ∀ (A B : Type) (f : A → B) (l : list A) (x : A),
         In x l →
         In (f x) (map f l).
Proof.
  intros A B f l x H.
  induction l as [|x' l' IHl'].
  - (* l = nil, 모순 *)
    simpl. simpl in H. destruct H as [].
  - (* l = x' :: l' *)
    simpl. simpl in H. destruct H as [H | H].
    + rewrite H. left. reflexivity.
    + right. apply IHl'. apply H.
Qed.
```

(여기서 `In`은 처음에는 변수에 적용되어 있다가, 그 변수에 대해 경우 분석을 할 때에야 비로소 펼쳐진다는 점에 유의하세요.)

이처럼 명제를 재귀적으로 정의하는 방식은 어떤 경우에는 매우 편리하지만, 그렇지 않은 경우도 있습니다. 특히 이 방식에는 재귀 함수 정의에 대한 Rocq의 일반적인 제약, 예를 들어 "명백히 종료해야 한다"는 요구 사항이 그대로 적용됩니다.

다음 장에서는 명제를 _귀납적으로_ 정의하는 방법을 살펴봅니다. 이는 나름의 장점과 한계를 지닌 또 다른 기법입니다.

## 연습문제: 별 2개, 표준 (In\_map\_iff)
%%%
tag := "Logic-lab219"
number := false
%%%

```coq (links := 61)
Theorem In_map_iff :
  ∀ (A B : Type) (f : A → B) (l : list A) (y : B),
         In y (map f l) ↔
         ∃ x, f x = y ∧ In x l.
Proof.
  intros A B f l y. split.
  - induction l as [|x l' IHl'].
    (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 표준 (In\_app\_iff)
%%%
tag := "Logic-lab220"
number := false
%%%

```coq (links := 62)
Theorem In_app_iff : ∀ A l l' (a:A),
  In a (l++l') ↔ In a l ∨ In a l'.
Proof.
  intros A l. induction l as [|a' l' IH].
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 3개, 표준, 특히 유용 (All)
%%%
tag := "Logic-lab221"
number := false
%%%

앞에서 명제를 반환하는 함수는 그 인자의 _성질_로 볼 수 있다고 했습니다. 예를 들어 `P`의 타입이 `nat` `→` `Prop`이면, `P` `n`은 성질 `P`가 `n`에 대해 성립한다는 뜻입니다.

`In`에서 착안하여, 어떤 성질 `P`가 리스트 `l`의 모든 원소에 대해 성립한다는 것을 나타내는 재귀 함수 `All`을 작성하세요. 정의가 올바른지 확인하기 위해 아래의 `All_In` 보조정리를 증명하세요. (물론 여러분의 정의가 `All_In`의 좌변을 그대로 다시 쓴 것이어서는 _안_ 됩니다.)

```coq (links := 63)
Fixpoint All {T : Type} (P : T → Prop) (l : list T) : Prop
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Theorem All_In :
  ∀ T (P : T → Prop) (l : list T),
    (∀ x, In x l → P x) ↔
    All P l.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 표준, 선택 (combine\_odd\_even)
%%%
tag := "Logic-lab222"
number := false
%%%

아래 `combine_odd_even`의 정의를 완성하세요. 이 함수는 수에 대한 두 성질 `Podd`와 `Peven`을 인자로 받아, `n`이 `odd`일 때는 `P` `n`이 `Podd` `n`과 동치이고 그렇지 않을 때는 `Peven` `n`과 동치가 되는 성질 `P`를 반환해야 합니다.

```coq (links := 64)
Definition combine_odd_even (Podd Peven : nat → Prop) : nat → Prop
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
```

정의를 시험하기 위해 다음 사실들을 증명하세요.

```coq (links := 65)
Theorem combine_odd_even_intro :
  ∀ (Podd Peven : nat → Prop) (n : nat),
    (odd n = true → Podd n) →
    (odd n = false → Peven n) →
    combine_odd_even Podd Peven n.
Proof.
  (* 여기를 채우세요 *) Admitted.

Theorem combine_odd_even_elim_odd :
  ∀ (Podd Peven : nat → Prop) (n : nat),
    combine_odd_even Podd Peven n →
    odd n = true →
    Podd n.
Proof.
  (* 여기를 채우세요 *) Admitted.

Theorem combine_odd_even_elim_even :
  ∀ (Podd Peven : nat → Prop) (n : nat),
    combine_odd_even Podd Peven n →
    odd n = false →
    Peven n.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

# 정리를 인자에 적용하기
%%%
tag := "Logic-lab223"
file := "Applying-Theorems-to-Arguments"
number := false
%%%

Rocq가 다른 몇몇 인기 있는 증명 보조기(예를 들어 ACL2와 Isabelle)와 구별되는 특징 하나는 _증명_을 일급 객체로 취급한다는 점입니다.

이에 대해서는 할 이야기가 아주 많지만, Rocq를 사용하는 데 그 모든 것을 이해할 필요는 없습니다. 이 절에서는 맛보기만 보여 주고, 더 깊은 탐구는 선택 장인 `ProofObjects`와 `IndPrinciples`로 미룹니다.

앞에서 `Check`를 사용해 어떤 식이 주어진 타입을 가지는지 Rocq에 검사해 달라고 요청할 수 있음을 보았습니다.

```coq (links := 66)
Check plus : nat → nat → nat.
Check @rev : ∀ X, list X → list X.
```

특정 식별자가 어떤 정리를 가리키는지 확인할 때에도 쓸 수 있습니다.

```coq (links := 67)
Check add_comm        : ∀ n m : nat, n + m = m + n.
Check plus_id_example : ∀ n m : nat, n = m → n + n = m + m.
```

Rocq는 `add_comm`과 `plus_id_example` 정리의 _진술_을, 임의의 항(예를 들어 plus)의 _타입_을 검사하는 것과 똑같은 방식으로 검사합니다. 콜론과 타입을 생략하면 Rocq가 이 타입들을 출력해 줍니다.

왜 그럴까요?

그 이유는 식별자 `add_comm`이 실제로는 _증명 객체_, 즉 진술 `∀` `n` `m` `:` `nat,` `n` `+` `m` `=` `m` `+` `n`이 참임을 확립하는 논리적 유도를 가리키기 때문입니다. 이 객체의 타입은 바로 그것이 증명하는 명제입니다. 보통의 함수에서는 그 타입이 함수로 무엇을 할 수 있는지 알려 줍니다.

* `nat` `→` `nat` `→` `nat` 타입의 항이 있으면, 두 개의 `nat`을 인자로 주고 `nat`을 돌려받을 수 있습니다.

마찬가지로 정리의 진술은 그 정리를 무엇에 쓸 수 있는지 알려 줍니다.

* `∀` `n` `m,` `n` `=` `m` `→` `n` `+` `n` `=` `m` `+` `m` 타입의 항이 있을 때 두 수 `n`과 `m`, 그리고 `n` `=` `m` 타입의 세 번째 "인자"를 주면 `n` `+` `n` `=` `m` `+` `m` 타입의 증명 객체를 돌려받습니다.

실제 사용에서는 이 비유가 훨씬 더 멀리 나아갑니다. 정리를 마치 함수처럼 적용하면, 즉 타입이 맞는 값과 가설에 적용하면, 중간 단언에 기대지 않고도 그 결과를 특수화할 수 있습니다. 예를 들어 다음 결과를 증명하고 싶다고 해 봅시다.

```coq (links := 68)
Lemma add_comm3 :
  ∀ x y z, x + (y + z) = (z + y) + x.
```

언뜻 보기에는 `add_comm`으로 두 번 재작성해서 양변을 맞추면 증명할 수 있을 것 같습니다. 문제는 두 번째 `rewrite`가 첫 번째의 효과를 되돌려 버린다는 것입니다.

```coq (links := 69)
Proof.
  intros x y z.
  rewrite add_comm.
  rewrite add_comm.
  (* 처음 자리로 되돌아왔습니다... *)
Abort.
```

비슷한 문제를 {ref "Induction"}[Induction] 장에서도 만난 적이 있습니다. 그때 본 해결 방법 하나는 `assert`를 사용해 `add_comm`의 특수화된 버전을 유도하여, 정확히 원하는 곳만 재작성하는 것이었습니다.

```coq (links := 70)
Lemma add_comm3_take2 :
  ∀ x y z, x + (y + z) = (z + y) + x.
Proof.
  intros x y z.
  rewrite add_comm.
  assert (H : y + z = z + y).
    { rewrite add_comm. reflexivity. }
  rewrite H.
  reflexivity.
Qed.
```

더 우아한 대안은, 다형 함수를 타입 인자에 적용하는 것과 거의 같은 방식으로 `add_comm`을 인스턴스화하고 싶은 인자에 직접 적용하는 것입니다.

```coq (links := 71)
Lemma add_comm3_take3 :
  ∀ x y z, x + (y + z) = (z + y) + x.
Proof.
  intros x y z.
  rewrite add_comm.
  rewrite (add_comm y z).
  reflexivity.
Qed.
```

정말 원한다면 두 번의 재작성 모두에 이렇게 할 수도 있습니다.

```coq (links := 72)
Lemma add_comm3_take4 :
  ∀ x y z, x + (y + z) = (z + y) + x.
Proof.
  intros x y z.
  rewrite (add_comm x (y + z)).
  rewrite (add_comm y z).
  reflexivity.
Qed.
```

리스트에 관한 정리를 함수처럼 사용하는 예를 하나 더 보겠습니다. 리스트에 관한 다음과 같은 간단한 사실을 증명했다고 해 봅시다...

```coq (links := 73)
Theorem in_not_nil :
  ∀ A (x : A) (l : list A), In x l → l ≠ [].
Proof.
  intros A x l H. unfold not. intro Hl.
  rewrite Hl in H.
  simpl in H.
  apply H.
Qed.
```

(즉, 리스트 `l`이 어떤 원소 `x`를 포함하면 `l`은 비어 있지 않아야 합니다.)

양화된 변수 하나(`x`)가 결론(`l` `≠` `[]`)에 나타나지 않는다는 점에 유의하세요.

직관적으로는 이 정리를 사용해 `x`가 `42`인 특수한 경우를 증명할 수 있어야 할 것 같습니다. 하지만 목표에 대고 그냥 `apply` `in_not_nil` 택틱을 호출하면 `x`의 값을 추론할 수 없어서 실패합니다.

```coq (links := 74)
Lemma in_not_nil_42 :
  ∀ l : list nat, In 42 l → l ≠ [].
Proof.
  intros l H.
  Fail apply in_not_nil.
Abort.
```

이를 해결하는 방법은 몇 가지가 있습니다.

`apply` `...` `in` `...`을 사용해 대신 순방향 증명을 할 수 있습니다.

```coq (links := 75)
Lemma in_not_nil_42_take2 :
  ∀ l : list nat, In 42 l → l ≠ [].
Proof.
  intros l H.
  apply in_not_nil in H.
  apply H.
Qed.
```

또는 역방향 증명을 고수하면서 `apply` `...` `with` `...`를 사용할 수 있습니다.

```coq (links := 76)
Lemma in_not_nil_42_take3 :
  ∀ l : list nat, In 42 l → l ≠ [].
Proof.
  intros l H.
  apply in_not_nil with (x := 42).
  apply H.
Qed.
```

또는 (이것이 새로운 방법인데) 보조정리를 `x`에 해당하는 값 `42`에 명시적으로 적용할 수 있습니다.

```coq (links := 77)
Lemma in_not_nil_42_take4 :
  ∀ l : list nat, In 42 l → l ≠ [].
Proof.
  intros l H.
  apply (in_not_nil nat 42).
  apply H.
Qed.
```

보조정리를 가설에 명시적으로 적용하여 다른 매개변수들의 값이 추론되도록 할 수도 있습니다.

```coq (links := 78)
Lemma in_not_nil_42_take5 :
  ∀ l : list nat, In 42 l → l ≠ [].
Proof.
  intros l H.
  apply (in_not_nil _ _ _ H).
Qed.
```

정리의 이름을 인자로 받을 수 있는 택틱이라면 거의 모두 이런 식으로 "정리를 함수처럼 사용"할 수 있습니다.

또한 정리 적용은 함수 적용과 같은 추론 메커니즘을 사용한다는 점에 유의하세요. 따라서 예를 들어 추론될 인자 자리에 와일드카드를 넘기거나, 정리의 일부 가설을 기본적으로 암묵적이라고 선언할 수도 있습니다. 아래 증명에서 이런 기능들을 볼 수 있습니다. (이 증명이 어떻게 동작하는지 세부 사항은 중요하지 않습니다. 여기서의 목표는 정리를 인자에 적용하는 모습을 보여 주는 것뿐입니다.)

```coq (links := 79)
Example lemma_application_ex :
  ∀ {n : nat} {ns : list nat},
    In n (map (fun m ⇒ m × 0) ns) →
    n = 0.
Proof.
  intros n ns H.
  destruct (proj1 _ _ (In_map_iff _ _ _ _ _) H)
           as [m [Hm _]].
  rewrite mul_0_r in Hm. rewrite <- Hm. reflexivity.
Qed.
```

이후 장들에서 훨씬 더 많은 예를 보게 될 것입니다.

# 결정 가능한 성질 다루기
%%%
tag := "Logic-lab224"
file := "Working-with-Decidable-Properties"
number := false
%%%

지금까지 Rocq에서 논리적 주장을 표현하는 서로 다른 두 가지 방법을 보았습니다. 하나는 (`bool` 타입의) _불리언_으로 표현하는 것이고, 다른 하나는 (`Prop` 타입의) _명제_로 표현하는 것입니다.

`bool`과 `Prop`의 핵심적인 차이는 다음과 같습니다.

```
                                           bool     Prop
                                           ====     ====
           결정 가능한가?                  예        아니요
           match에 쓸 수 있는가?           예        아니요
           rewrite 택틱에 쓸 수 있는가?    아니요    예
```

두 세계의 결정적인 차이는 _결정 가능성_입니다. `bool` 타입의 (닫힌) Rocq 식은 모두 유한한 단계 안에 `true`나 `false`로 단순화될 수 있습니다. 즉, 그 식이 `true`인지 아닌지를 결정하는, 반드시 종료하는 기계적 절차가 존재합니다.

이는 예를 들어 `nat` `→` `bool` 타입에 속하는 것은 `nat`을 받으면 언제나 유한한 시간 안에 `true`나 `false`를 내놓는 함수뿐이라는 뜻입니다. 그리고 이는 다시 (표준적인 계산 가능성 논증에 따라) 주어진 수가 종료하는 튜링 기계의 코드인지 검사하는 함수는 `nat` `→` `bool`에 _없다_는 뜻이 됩니다.

이와 달리 `Prop` 타입에는 결정 가능한 수학적 명제와 결정 불가능한 수학적 명제가 모두 포함됩니다. 특히 `nat` `→` `Prop` 타입에는 "n번째 튜링 기계는 정지한다" 같은 성질을 나타내는 함수도 분명히 들어 있습니다.

표의 두 번째 행은 이 본질적인 차이에서 곧바로 따라 나옵니다. 불리언에 대한 패턴 매칭(또는 조건문)을 평가하려면, 검사 대상이 `true`로 평가되는지 `false`로 평가되는지 알아야 합니다. 이는 `bool`에서만 가능하고 `Prop`에서는 불가능합니다.

세 번째 행은 실용적으로 중요한 차이를 보여 줍니다. `eqb_nat`처럼 불리언을 반환하는 동등성 함수는 `rewrite` 택틱으로 재작성하는 근거로 직접 쓸 수 없습니다. 그러려면 명제적 동등성이 필요합니다.

`Prop`에는 결정 가능한 성질과 결정 불가능한 성질이 _모두_ 포함되므로, 마침 결정 가능한 성질을 형식화하고 싶을 때는 두 가지 선택지가 있습니다. 불리언 계산으로 표현할 수도 있고, _또는_ `Prop`으로 가는 함수로 표현할 수도 있습니다.

```coq (links := 80)
Example even_42_bool : even 42 = true.
Proof. reflexivity. Qed.
```

... 또는 `n` `=` `double` `k`를 만족하는 어떤 `k`가 존재한다고 말할 수도 있습니다.

```coq (links := 81)
Example even_42_prop : Even 42.
Proof. unfold Even. ∃ 21. reflexivity. Qed.
```

물론 짝수임을 나타내는 이 두 특성화가 같은 자연수 집합을 기술하지 않는다면 몹시 이상한 일일 것입니다!

다행히도 같은 집합을 기술합니다!

이를 증명하려면 먼저 도우미 역할을 할 보조정리 두 개가 필요합니다.

```coq (links := 82)
Lemma even_double : ∀ k, even (double k) = true.
Proof.
  intros k. induction k as [|k' IHk'].
  - reflexivity.
  - simpl. apply IHk'.
Qed.
```

## 연습문제: 별 3개, 표준 (even\_double\_conv)
%%%
tag := "Logic-lab225"
number := false
%%%

```coq (links := 83)
Lemma even_double_conv : ∀ n, ∃ k,
  n = if even n then double k else S (double k).
Proof.
  (* 힌트: Induction.v의 even_S 보조정리를 사용하세요. *)
  (* 여기를 채우세요 *) Admitted.
☐
```

이제 주 정리입니다.

```coq (links := 84)
Theorem even_bool_prop : ∀ n,
  even n = true ↔ Even n.
Proof.
  intros n. split.
  - intros H. destruct (even_double_conv n) as [k Hk].
    rewrite Hk. rewrite H. ∃ k. reflexivity.
  - intros [k Hk]. rewrite Hk. apply even_double.
Qed.
```

이 정리에 비추어 보면, 불리언 계산 `even` `n`이 명제 `∃` `k,` `n` `=` `double` `k`의 참에 _반영_된다고 말할 수 있습니다.

마찬가지로 두 수 `n`과 `m`이 같다고 진술하려면 다음 둘 중 하나로 말할 수 있습니다.

* (1) `n` `=?` `m`이 `true`를 반환한다, 또는

* (2) `n` `=` `m`이다.

이번에도 이 두 개념은 동치입니다.

```coq (links := 85)
Theorem eqb_eq : ∀ n₁ n₂ : nat,
  n₁ =? n₂ = true ↔ n₁ = n₂.
Proof.
  intros n₁ n₂. split.
  - apply eqb_true.
  - intros H. rewrite H. rewrite eqb_refl. reflexivity.
Qed.
```

그렇다면 어떤 주장을 명제로도, 불리언 계산으로도 형식화할 수 있는 상황에서는 어떻게 해야 할까요? 어느 쪽을 골라야 할까요?

일반적으로는 _둘 다_ 유용할 수 있습니다.

예를 들어 계산을 정의할 때는 불리언이 더 유용합니다. `Prop`이 참인지 아닌지를 _판별_하는 효과적인 방법은 없으므로, 조건식에 `Prop`을 쓸 수 없습니다. 다음 정의는 거부됩니다.

```coq (links := 86)
Fail
Definition is_even_prime n :=
  if n = 2 then true
  else false.
```

Rocq는 `bool`(또는 생성자가 두 개인 다른 귀납 타입)의 원소를 기대했는데 `n` `=` `2`의 타입이 `Prop`이라고 불평합니다. 이는 Rocq 핵심 언어의 _계산적_ 본성과 관련이 있습니다. Rocq의 핵심 언어는 그것으로 표현할 수 있는 모든 함수가 계산 가능하고 전함수가 되도록 설계되어 있습니다. (그 이유 중 하나는 Rocq로 개발한 것에서 실행 가능한 프로그램을 추출할 수 있게 하기 위해서입니다.) 그 결과로 Rocq의 `Prop`에는 임의의 명제가 참인지 거짓인지 알려 주는 보편적인 경우 분석 연산이 _없습니다_. 그런 연산이 있다면 계산 불가능한 함수를 작성할 수 있게 되기 때문입니다.

대신 이 정의는 불리언 동등성 판별을 사용해 작성해야 합니다.

```coq (links := 87)
Definition is_even_prime n :=
  if n =? 2 then true
  else false.
```

계산 불가능한 성질은 일반적으로 불리언 계산으로 표현하는 것이 불가능하다는 사실 외에도, Rocq의 재귀 함수 정의에는 상당한 제약이 있기 때문에 _계산 가능한_ 성질이라도 상당수는 `bool`보다 `Prop`으로 표현하기가 더 쉽습니다. 예를 들어 다음 장에서는 정규 표현식이 주어진 문자열과 매치된다는 성질을 `Prop`으로 정의하는 방법을 보여 줍니다. 같은 일을 `bool`로 하려면 정규 표현식 매칭 알고리즘을 작성해야 하는데, 이는 이 성질의 단순한 (알고리즘적이지 않은) 정의보다 더 복잡하고, 이해하기 어렵고, 추론하기도 어렵습니다.

반대로 사실을 불리언으로 진술할 때 얻는 중요한 부수적 이점은, Rocq 항을 계산함으로써 증명 자동화를 어느 정도 할 수 있다는 것입니다. 이 기법을 _리플렉션에 의한 증명_이라고 합니다.

다음 진술을 생각해 봅시다.

```coq (links := 88)
Example even_1000 : Even 1000.
```

이를 증명하는 가장 직접적인 방법은 `k`의 값을 명시적으로 주는 것입니다.

```coq (links := 89)
Proof. unfold Even. ∃ 500. reflexivity. Qed.
```

이에 대응하는 불리언 진술의 증명은 더 간단합니다. 증인 `500`을 직접 생각해 낼 필요가 없기 때문입니다. Rocq의 계산 메커니즘이 대신 해 줍니다!

```coq (links := 90)
Example even_1000' : even 1000 = true.
Proof. reflexivity. Qed.
```

여기서 유용한 관찰은, 두 개념이 동치이므로 불리언 형식을 사용하면 값 500을 명시적으로 언급하지 않고도 다른 쪽을 증명할 수 있다는 것입니다.

```coq (links := 91)
Example even_1000'' : Even 1000.
Proof. apply even_bool_prop. reflexivity. Qed.
```

이 경우에는 증명 스크립트의 줄 수 면에서 크게 이득을 본 것이 없지만, 더 큰 증명은 리플렉션을 사용해 상당히 단순하게 만들 수 있는 경우가 많습니다. 극단적인 예로, 그보다 더 유명한 _4색 정리_에 대한 유명한 Rocq 증명은 리플렉션을 사용해 수백 가지 서로 다른 경우의 분석을 불리언 계산으로 환원합니다.

불리언의 또 다른 장점은 불리언에 관한 주장의 _부정_을 진술하고 (참일 경우) 증명하기가 간단하다는 것입니다. 기대하는 불리언 결과를 뒤집기만 하면 됩니다.

```coq (links := 92)
Example not_even_1001 : even 1001 = false.
Proof.
  reflexivity.
Qed.
```

이와 달리 명제의 부정은 직접 다루기 어려울 수 있습니다.

예를 들어 `1001`이 짝수가 아님을 명제로 진술한다고 해 봅시다.

```coq (links := 93)
Example not_even_1001' : ~(Even 1001).
```

이를 직접 증명하는 것, 즉 `1001` `=` `double` `n`을 만족하는 어떤 `n`이 있다고 가정한 다음 어떻게든 추론하여 모순에 이르는 것은 꽤 복잡할 것입니다.

하지만 이를 불리언 함수 `even`에 관한 주장으로 바꾸면 Rocq에게 일을 맡길 수 있습니다.

```coq (links := 94)
Proof.
  (* 수업 시간에 풀이함 *)
  rewrite <- even_bool_prop.
  unfold not.
  simpl.
  intro H.
  discriminate H.
Qed.
```

반대로 불리언보다 명제를 다루는 편이 더 쉬운 상황도 있습니다.

특히 `n`과 `m`이 등장하는 증명 도중에 `(n` `=?` `m)` `=` `true`임을 안다는 사실은 보통 직접적으로는 별 도움이 되지 않습니다. 하지만 이 진술을 동치인 형태 `n` `=` `m`으로 바꾸면, 그것으로 쉽게 `rewrite`할 수 있습니다.

```coq (links := 95)
Lemma plus_eqb_example : ∀ n m p : nat,
  n =? m = true → n + p =? m + p = true.
Proof.
  (* 수업 시간에 풀이함 *)
  intros n m p H.
  rewrite eqb_eq in H.
  rewrite H.
  rewrite eqb_eq.
  reflexivity.
Qed.
```

당분간은 리플렉션에 대해 더 이상 논의하지 않겠지만, 리플렉션은 불리언과 일반 명제가 각기 다른 강점을 가진다는 것을 보여 주는 좋은 예입니다.

불리언 세계와 명제 세계를 자유롭게 오갈 수 있으면 이후 장들에서 편리한 경우가 많을 것입니다.

## 연습문제: 별 2개, 표준 (logical\_connectives)
%%%
tag := "Logic-lab226"
number := false
%%%

다음 정리들은 이 장에서 공부한 명제 연결사들을 그에 대응하는 불리언 연산과 연결합니다.

```coq (links := 96)
Theorem andb_true_iff : ∀ b₁ b₂:bool,
  b₁ && b₂ = true ↔ b₁ = true ∧ b₂ = true.
Proof.
  (* 여기를 채우세요 *) Admitted.

Theorem orb_true_iff : ∀ b₁ b₂,
  b₁ || b₂ = true ↔ b₁ = true ∨ b₂ = true.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 1개, 표준 (eqb\_neq)
%%%
tag := "Logic-lab227"
number := false
%%%

다음 정리는 `eqb_eq`를 "부정" 형태로 바꾸어 표현한 것으로, 특정한 상황에서 더 편리합니다. (이후 장들에서 예를 보게 됩니다.) 힌트: `not_true_iff_false`.

```coq (links := 97)
Theorem eqb_neq : ∀ x y : nat,
  x =? y = false ↔ x ≠ y.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 3개, 표준 (eqb\_list)
%%%
tag := "Logic-lab228"
number := false
%%%

어떤 타입 `A`의 원소들이 같은지 판별하는 불리언 연산자 `eqb`가 주어지면, `A`의 원소로 이루어진 리스트들이 같은지 판별하는 함수 `eqb_list`를 정의할 수 있습니다. 아래 `eqb_list` 함수의 정의를 완성하세요. 정의가 올바른지 확인하기 위해 보조정리 `eqb_list_true_iff`를 증명하세요.

```coq (links := 98)
Fixpoint eqb_list {A : Type} (eqb : A → A → bool)
                  (l₁ l₂ : list A) : bool
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Theorem eqb_list_true_iff :
  ∀ A (eqb : A → A → bool),
    (∀ a₁ a₂, eqb a₁ a₂ = true ↔ a₁ = a₂) →
    ∀ l₁ l₂, eqb_list eqb l₁ l₂ = true ↔ l₁ = l₂.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 표준, 특히 유용 (All\_forallb)
%%%
tag := "Logic-lab229"
number := false
%%%

{ref "Tactics"}[Tactics] 장의 연습문제 `forall_exists_challenge`에 나온 `forallb`를 위에서 정의한 `All` 성질과 연결하는 아래 정리를 증명하세요.

이 파일을 단독으로 채점할 수 있도록, 여러분이 {ref "Tactics"}[Tactics]에서 작성한 `forallb`의 정의를 여기에 복사하세요.

```coq (links := 99)
Fixpoint forallb {X : Type} (test : X → bool) (l : list X) : bool
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Theorem forallb_true_iff : ∀ X test (l : list X),
  forallb test l = true ↔ All (fun x ⇒ test x = true) l.
Proof.
  (* 여기를 채우세요 *) Admitted.
```

(채점하지 않는 생각해 볼 문제) 함수 `forallb`의 중요한 성질 가운데 이 명세로 포착되지 않는 것이 있을까요?

```coq
(* 여기를 채우세요 *)
☐
```

# Rocq의 논리
%%%
tag := "Logic-lab230"
file := "The-Logic-of-Rocq"
number := false
%%%

Rocq의 논리적 핵심인 _귀납적 구성 계산법(Calculus of Inductive Constructions)_은 수학자들이 정의와 증명을 정확하고 엄밀하게 적어 내려가는 데 사용하는 다른 형식 체계들과 몇 가지 중요한 면에서 다릅니다. 특히 종이와 연필로 하는 수학의 기반으로 가장 널리 쓰이는 체르멜로-프렝켈 집합론(ZFC)과 다릅니다.

이 두 세계 사이의 가장 중요한 차이 몇 가지를 간단히 논의하며 이 장을 마치겠습니다.

## 함수 외연성
%%%
tag := "Logic-lab231"
number := false
%%%

Rocq의 논리는 상당히 최소주의적입니다. 그래서 핵심 논리에 공리를 추가해 보강하지 않으면, 표준적인 수학적 추론을 Rocq로 옮기는 일이 번거롭거나 심지어 불가능한 경우를 가끔 만나게 됩니다.

예를 들어 지금까지 본 동등성 단언은 대부분 귀납 타입(`nat`, `bool` 등)의 원소에 관한 것이었습니다. 하지만 Rocq의 동등성 연산자는 다형적이므로 _어떤_ 타입에서든 쓸 수 있습니다. 특히 두 _함수_가 서로 같다고 주장하는 명제를 작성할 수 있습니다. 어떤 경우에는 Rocq가 두 _함수_가 서로 같다고 진술하는 동등성 명제를 성공적으로 증명할 수 있습니다.

```coq (links := 100)
Example function_equality_ex₁ :
  (fun x ⇒ 3 + x) = (fun x ⇒ (pred 4) + x).
Proof. reflexivity. Qed.
```

이 두 함수는 단순화만으로 같아지지만, 일반적으로 함수는 더 흥미로운 이유로 같을 수 있습니다.

일반적인 수학 관행에서는 두 함수 `f`와 `g`가 모든 입력에 대해 같은 출력을 내면 같다고 봅니다.

```coq
(∀ x, f x = g x) → f = g
```

이를 _함수 외연성_ 원리라고 합니다.

(비형식적으로 말해, "외연적" 성질이란 대상의 관측 가능한 행동에 관련된 성질입니다. 따라서 함수 외연성이란 단순히 함수의 정체가 그 함수로부터 관측할 수 있는 것, 즉 함수를 적용해서 얻는 결과에 의해 완전히 결정된다는 뜻입니다.)

하지만 함수 외연성은 Rocq의 내장 논리에 포함되어 있지 않습니다. 그래서 직관적으로는 명백한 명제 중에도 증명할 수 없는 것이 있습니다.

```coq (links := 101)
Example function_equality_ex₂ :
  (fun x ⇒ plus x 1) = (fun x ⇒ plus 1 x).
Proof.
  Fail reflexivity. Fail rewrite add_comm.
  (* 막혔습니다 *)
Abort.
```

하지만 원한다면 `Axiom` 명령을 사용해 Rocq에 함수 외연성을 추가할 수 있습니다.

```coq (links := 102)
Axiom functional_extensionality : ∀ {X Y: Type}
                                    {f g : X → Y},
  (∀ (x:X), f x = g x) → f = g.
```

무언가를 `Axiom`으로 정의하는 것은 정리를 진술하고 `Admitted`로 증명을 건너뛰는 것과 같은 효과를 내지만, 이것이 나중에 돌아와서 채워 넣을 무언가가 아니라는 점을 읽는 사람에게 알려 줍니다!

이제 증명에서 함수 외연성을 사용할 수 있습니다.

```coq (links := 103)
Example function_equality_ex₂ :
  (fun x ⇒ plus x 1) = (fun x ⇒ plus 1 x).
Proof.
  apply functional_extensionality. intros x.
  apply add_comm.
Qed.
```

물론 Rocq의 논리에 새 공리를 추가할 때는 상당히 조심해야 합니다. 그렇게 하면 논리가 _일관되지 않게_ 될 수 있기 때문입니다. 즉, `False`, `2+2=5` 등을 포함해 모든 명제를 증명할 수 있게 될지도 모릅니다!

일반적으로 어떤 공리를 추가해도 안전한지 알아내는 간단한 방법은 없습니다. 특정한 공리 조합의 일관성을 확립하려면 고도로 훈련된 수학자들의 고된 작업이 필요한 경우가 많습니다.

다행히도 함수 외연성을 추가하는 것은 일관성을 해치지 _않는다_는 사실이 알려져 있습니다.

특정 증명이 추가 공리에 의존하는지 확인하려면 `Print` `Assumptions` 명령을 사용하세요.

```coq
Print Assumptions function_equality_ex₂.
```

```coq
(* ===>
     Axioms:
     functional_extensionality :
         forall (X Y : Type) (f g : X -> Y),
                (forall x : X, f x = g x) -> f = g *)
```

(직접 해 보면, 로컬 디렉터리에 있는 `Tactics.v` 사본에 `add_comm`의 증명이 채워져 있는지에 따라 `add_comm`이 가정으로 함께 나열될 수도 있습니다.)

### 연습문제: 별 4개, 표준 (tr\_rev\_correct)
%%%
tag := "Logic-lab232"
number := false
%%%

지금 우리가 가진 리스트 뒤집기 함수 `rev`의 정의에는 매 단계마다 `app`을 호출한다는 문제가 있습니다. `app`의 실행 시간은 점근적으로 리스트 크기에 선형이므로, `rev`는 점근적으로 이차 시간이 걸립니다.

다음과 같이 인자를 두 개 받는 정의로 이를 개선할 수 있습니다.

```coq (links := 104)
Fixpoint rev_append {X} (l₁ l₂ : list X) : list X :=
  match l₁ with
  | [] ⇒ l₂
  | x :: l₁' ⇒ rev_append l₁' (x :: l₂)
  end.

Definition tr_rev {X} (l : list X) : list X :=
  rev_append l [].
```

이 버전의 `rev`는 _꼬리 재귀적_이라고 합니다. 함수의 재귀 호출이 수행해야 할 마지막 연산이기 때문입니다(즉, 재귀 호출 뒤에 `++`를 실행할 필요가 없습니다). 이런 경우 쓸 만한 컴파일러라면 매우 효율적인 코드를 생성합니다.

두 정의가 실제로 동치임을 증명하세요.

```coq (links := 105)
Theorem tr_rev_correct : ∀ X, @tr_rev X = @rev X.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```

## 고전 논리 대 구성적 논리
%%%
tag := "Logic-lab233"
number := false
%%%

앞에서 Rocq 함수를 정의할 때 명제 `P`가 성립하는지 아닌지를 판별할 수 없다는 것을 보았습니다. 놀랍게도 비슷한 제약이 _증명_에도 적용됩니다! 다시 말해, 다음과 같은 직관적인 추론 원리는 Rocq에서 유도할 수 없습니다.

```coq (links := 106)
Definition excluded_middle := ∀ P : Prop,
  P ∨ ¬ P.
```

실제 동작 측면에서 왜 그런지 이해하기 위해, `P` `∨` `Q` 형태의 진술을 증명할 때 `left`와 `right` 택틱을 사용한다는 것을 떠올려 봅시다. 이 택틱들을 쓰려면 사실상 논리합의 어느 쪽이 성립하는지 알아야 합니다. 그런데 `excluded_middle`에서 전칭 양화된 `P`는 우리가 아무것도 모르는 _임의의_ 명제입니다. `left`와 `right` 중 어느 것을 적용할지 고를 만큼 충분한 정보가 없습니다.

하지만 `P`가 어떤 불리언 항 `b`에 반영된다는 것을 마침 알고 있는 특수한 경우에는, `P`가 성립하는지 아닌지 아는 것이 자명합니다. `b`의 값을 확인하기만 하면 됩니다.

```coq (links := 107)
Theorem restricted_excluded_middle : ∀ P b,
  (P ↔ b = true) → P ∨ ¬ P.
Proof.
  intros P [] H.
  - left. rewrite H. reflexivity.
  - right. rewrite H. intros contra. discriminate contra.
Qed.
```

특히 자연수 `n`과 `m` 사이의 등식 `n` `=` `m`에 대해서는 배중률이 타당합니다.

```coq (links := 108)
Theorem restricted_excluded_middle_eq : ∀ (n m : nat),
  n = m ∨ n ≠ m.
Proof.
  intros n m.
  apply (restricted_excluded_middle (n = m) (n =? m)).
  symmetry.
  apply eqb_eq.
Qed.
```

안타깝게도 이 요령은 결정 가능한 명제에만 통합니다.

일반적인 배중률은 ZFC 같은 익숙한 논리에서는 표준적인 기능인데 Rocq에서는 기본으로 제공되지 않는다는 것이 이상해 보일 수도 있습니다. 하지만 배중률을 가정하지 _않는_ 데에는 분명한 이점이 있습니다. Rocq의 진술은 표준 수학에서 그에 상응하는 진술보다 더 강한 주장을 합니다. 특히 `∃` `x,` `P` `x`에 대한 Rocq 증명에는 `P` `x`를 증명할 수 있는 `x`의 특정한 값이 항상 들어 있습니다. 다시 말해, 모든 존재 증명은 _구성적_입니다.

Rocq의 논리처럼 배중률을 가정하지 않는 논리를 _구성적 논리_라고 합니다.

ZFC처럼 임의의 명제에 대해 배중률이 성립하는 논리 체계는 _고전적_이라고 합니다.

다음 예는 배중률을 가정하면 왜 구성적이지 않은 증명이 나올 수 있는지 보여 줍니다.

_주장_: `a` `^` `b`(`a`의 `b` 거듭제곱)가 유리수가 되는 무리수 `a`와 `b`가 존재한다.

_증명_: `sqrt` `2`가 무리수임을 보이는 것은 어렵지 않습니다. 따라서 `sqrt` `2` `^` `sqrt` `2`가 유리수라면 `a` `=` `b` `=` `sqrt` `2`로 잡으면 되므로 증명이 끝납니다. 그렇지 않다면 `sqrt` `2` `^` `sqrt` `2`는 무리수입니다. 이 경우에는 `a` `=` `sqrt` `2` `^` `sqrt` `2`, `b` `=` `sqrt` `2`로 잡으면 됩니다. `a` `^` `b` `=` `sqrt` `2` `^` `(sqrt` `2` `×` `sqrt` `2)` `=` `sqrt` `2` `^` `2` `=` `2`이기 때문입니다. ☐

여기서 무슨 일이 일어났는지 보이나요? 배중률을 사용해 `sqrt` `2` `^` `sqrt` `2`가 유리수인 경우와 그렇지 않은 경우를 나누어 생각했는데, 실제로 어느 쪽이 성립하는지는 모르는 채였습니다! 그 때문에 증명을 마치고 나서도 그런 `a`와 `b`가 존재한다는 것은 알지만, 그 실제 값이 무엇인지는 확신할 수 없습니다.

구성적 논리는 유용하지만 한계도 있습니다. 고전 논리에서는 쉽게 증명할 수 있지만 구성적 증명은 훨씬 더 복잡한 진술이 많고, 구성적 증명이 아예 없다고 알려진 진술도 있습니다! 다행히 함수 외연성과 마찬가지로 배중률도 Rocq의 논리와 양립한다고 알려져 있어서, 공리로 안전하게 추가할 수 있습니다. 하지만 여기서는 그럴 필요가 없습니다. Software Foundations에서 다루는 결과들은 무시할 만한 추가 비용만으로 전부 구성적 논리 안에서 전개할 수 있습니다.

구성적 추론에서 어떤 증명 기법을 피해야 하는지 이해하려면 약간의 연습이 필요하지만, 특히 귀류법은 구성적이지 않은 증명으로 이어지기로 악명이 높습니다. 전형적인 예를 들어 보겠습니다. 어떤 성질 `P`를 가지는, 즉 `P` `x`를 만족하는 `x`가 존재함을 보이고 싶다고 합시다. 먼저 결론이 거짓이라고, 즉 `¬` `∃` `x,` `P` `x`라고 가정합니다. 이 전제로부터 `∀` `x,` `¬` `P` `x`를 유도하는 것은 어렵지 않습니다. 이것이 모순으로 이어진다는 것을 보이는 데 성공하면, `P` `x`가 성립하는 `x`의 값을 한 번도 제시하지 않고도 존재 증명에 도달하게 됩니다!

구성적 관점에서 볼 때 여기서의 기술적 결함은 `¬` `¬` `(∃` `x,` `P` `x)`의 증명을 사용해 `∃` `x,` `P` `x`를 증명했다고 주장했다는 점입니다. 아래 연습문제 중 하나에서 보이듯이, 임의의 진술에서 이중 부정을 제거하도록 허용하는 것은 배중률을 가정하는 것과 동치입니다. 따라서 이런 식의 추론은 추가 공리를 가정하지 않고는 Rocq로 표현할 수 없습니다.

### 연습문제: 별 3개, 표준 (excluded\_middle\_irrefutable)
%%%
tag := "Logic-lab234"
number := false
%%%

일반적인 배중률 공리를 추가한 Rocq가 일관됨을 증명하려면 Rocq 안에서는 수행할 수 없는 복잡한 추론이 필요합니다. 하지만 다음 정리는 _특정한_ Prop `P`에 대해서라면 결정 가능성 공리(즉, 배중률의 한 인스턴스)를 가정하는 것이 언제나 안전하다는 것을 함의합니다. 왜일까요? 그런 공리의 부정은 모순으로 이어지기 때문입니다. 만약 `¬` `(P` `∨` `¬P)`를 증명할 수 있다면, 앞에서 증명한 `de_morgan_not_or`에 의해 `P` `∧` `¬P`도 증명할 수 있게 되는데, 이는 모순입니다. 따라서 임의의 특정한 `P`에 대해 `P` `∨` `¬P`를 공리로 추가하는 것은 안전합니다.

간단히 말해, 임의의 명제 P에 대해 `Rocq` `is` `consistent` `==>` `Rocq` `+` `(P` `∨` `¬P)` `is` `consistent`입니다.

```coq (links := 109)
Theorem excluded_middle_irrefutable: ∀ (P : Prop),
  ¬ ¬ (P ∨ ¬ P).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 3개, 고급 (not\_exists\_dist)
%%%
tag := "Logic-lab235"
number := false
%%%

다음 두 단언이 동치라는 것은 고전 논리의 정리입니다.

```coq
¬(∃ x, ¬P x)
∀ x, P x
```

위의 `dist_not_exists` 정리는 이 동치의 한쪽 방향을 증명합니다. 흥미롭게도 다른 쪽 방향은 구성적 논리에서 증명할 수 없습니다. 여러분이 할 일은 그 방향이 배중률로부터 함의됨을 보이는 것입니다.

```coq (links := 110)
Theorem not_exists_dist :
  excluded_middle →
  ∀ (X:Type) (P : X → Prop),
    ¬ (∃ x, ¬ P x) → (∀ x, P x).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 5개, 표준, 선택 (classical\_axioms)
%%%
tag := "Logic-lab236"
number := false
%%%

도전을 좋아하는 분들을 위해, Bertot과 Casteran의 책 Coq'Art(123쪽)에서 가져온 연습문제를 소개합니다. 다음 다섯 가지 진술은 각각 `excluded_middle`와 더불어 고전 논리를 특징짓는 것으로 볼 수 있습니다. 이들 중 어느 것도 Rocq에서 증명할 수는 없지만, 고전 논리에서 작업하고 싶다면 이 중 _하나_를 공리로 추가해도 일관성이 유지됩니다.

이를 확인하기 위해 여섯 개의 명제(이 다섯 개와 `excluded_middle`)가 모두 동치임을 증명하세요.

힌트: 모든 진술 쌍을 하나하나 고려하기보다는, 이들을 모두 잇는 하나의 순환하는 함의 사슬을 증명하세요.

```coq (links := 111)
Definition peirce := ∀ P Q: Prop,
  ((P → Q) → P) → P.

Definition double_negation_elimination := ∀ P:Prop,
  ~~P → P.

Definition de_morgan_not_and_not := ∀ P Q:Prop,
  ~(~P ∧ ¬Q) → P ∨ Q.

Definition implies_to_or := ∀ P Q:Prop,
  (P → Q) → (¬P ∨ Q).

Definition consequentia_mirabilis := ∀ P:Prop,
  (¬P → P) → P.

(* 여기를 채우세요 *)
☐
```

```coq
(* 2026-08-24 10:03 *)
```

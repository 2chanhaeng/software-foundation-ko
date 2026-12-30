// Logic: Rocq에서의 논리: 이 판의 몫. 본문은 /common/lf/logic.typ에 있고, 이 파일은 이 판의 레이블(ids),
// 이 판만의 블록(parts)을 줍니다 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/lf/logic.typ": logic
#show: chapter
#let linked = link-table(read("logic.links.tsv"))

#let ids = (
  "Logic": <lf-Logic>,
  "논리 연결사": <lf-Logic-lab187>,
  "논리곱": <lf-Logic-lab188>,
  "논리합": <lf-Logic-lab192>,
  "거짓과 부정": <lf-Logic-lab195>,
  "참": <lf-Logic-lab204>,
  "논리적 동치": <lf-Logic-lab206>,
  "존재 양화": <lf-Logic-lab210>,
  "되짚어 보기 — LANG의 논리 연결사": <lf-Logic-lab214>,
  "명제로 프로그래밍하기": <lf-Logic-lab218>,
  "정리를 인자에 적용하기": <lf-Logic-lab223>,
  "결정 가능한 성질 다루기": <lf-Logic-lab224>,
  "LANG의 논리": <lf-Logic-lab230>,
  "고전 논리 대 구성적 논리": <lf-Logic-lab233>,
  "Tactics": <lf-Tactics>,
)

#let parts = (
  // Logic
  "Logic 1": [
지금까지 우리는 수학적 진술(즉, _명제_)과 그 진술이 참이라는 증거를 제시하는 방법(_증명_)의 예를 많이 보았습니다. 특히 등식 명제(`e₁` `=` `e₂`), 함의(`P` `→` `Q`), 양화된 명제(`∀` `x,` `P`)를 폭넓게 다루어 왔습니다. 이 장에서는 Rocq로 그 밖의 익숙한 형태의 논리적 추론을 어떻게 수행할 수 있는지 살펴봅니다.
],
  "Logic 2": linked(1)[```coq
Check (∀ n m : nat, n + m = m + n) : Prop.
```],
  "Logic 3": [
명제_이기만_ 한 것과 _증명할 수 있는_ 것은 전혀 다른 문제입니다!

#linked(2)[```coq
Check 2 = 2 : Prop.

Check 3 = 2 : Prop.

Check ∀ n : nat, n = 2 : Prop.
```]
],
  "plus_2_2_is_4": [
지금까지 명제가 나타나는 주된 장소는 한 군데뿐이었습니다. 바로 `Theorem`(그리고 `Lemma`와 `Example`) 선언입니다.

#linked(3)[```coq
Theorem plus_2_2_is_4 :
  2 + 2 = 4.
Proof. reflexivity. Qed.
```]
],
  "plus_claim": linked(4)[```coq
Definition plus_claim : Prop := 2 + 2 = 4.
Check plus_claim : Prop.
```],
  "plus_claim_is_true": linked(5)[```coq
Theorem plus_claim_is_true :
  plus_claim.
Proof. reflexivity. Qed.
```],
  "is_three": linked(6)[```coq
Definition is_three (n : nat) : Prop :=
  n = 3.
Check is_three : nat → Prop.
```],
  "injective": [
#linked(7)[```coq
Definition injective {A B} (f : A → B) : Prop :=
  ∀ x y : A, f x = f y → x = y.

Lemma succ_inj : injective S.
Proof.
  intros x y H. injection H as H₁. apply H₁.
Qed.
```]

익숙한 동등성 연산자 `=`는 `Prop`을 반환하는 (이항) 함수입니다.

식 `n` `=` `m`은 `eq` `n` `m`에 대한 문법적 설탕입니다(Rocq 표준 라이브러리에서 `Notation` 메커니즘으로 정의되어 있습니다).

`eq`는 어떤 타입의 원소에든 쓸 수 있으므로 다형적이기도 합니다.

#linked(8)[```coq
Check @eq : ∀ A : Type, A → A → Prop.
```]

(`eq` 대신 `@eq`라고 쓴 것에 유의하세요. `eq`의 타입 인자 `A`는 암묵적 인자로 선언되어 있으므로, `eq`의 전체 타입을 보려면 이 암묵적 인자의 추론을 꺼야 합니다.)
],
  // 논리곱
  "and_example": [
#linked(9)[```coq
Example and_example : 3 + 4 = 7 ∧ 2 × 2 = 4.
```]

논리곱을 증명하려면 `split` 택틱으로 시작합니다. 이 택틱은 진술의 각 부분마다 하나씩, 두 개의 하위 목표를 만들어 냅니다.

```coq
Proof.
  split.
  - (* 3 + 4 = 7 *) reflexivity.
  - (* 2 * 2 = 4 *) reflexivity.
Qed.
```

임의의 명제 `A`와 `B`에 대해 `A`와 `B`가 각각 참이라고 가정하면, `A` `∧` `B` 또한 참이라고 결론 내릴 수 있습니다. Rocq 라이브러리는 이 일을 하는 함수 `conj`를 제공합니다.

#linked(10)[```coq
Check @conj : ∀ A B : Prop, A → B → A ∧ B.
```]

가설이 있는 정리를 어떤 목표에 적용하면 그 정리의 가설 수만큼 하위 목표가 생기므로, `conj`를 적용하면 `split`과 같은 효과를 얻을 수 있습니다.

#linked(11)[```coq
Example and_example' : 3 + 4 = 7 ∧ 2 × 2 = 4.
Proof.
  apply conj.
  - (* 3 + 4 = 7 *) reflexivity.
  - (* 2 + 2 = 4 *) reflexivity.
Qed.
```]

==== 연습문제: 별 2개, 표준 (plus\_is\_O) <lf-Logic-lab189>

#linked(12)[```coq
Example plus_is_O :
  ∀ n m : nat, n + m = 0 → n = 0 ∧ m = 0.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

논리곱 진술을 증명하는 방법은 이 정도면 충분합니다. 반대 방향으로 가려면, 즉 논리곱 가설을 다른 무언가를 증명하는 데 _사용_하려면 익숙한 `destruct` 택틱을 쓰면 됩니다.

현재 증명 문맥에 `A` `∧` `B` 형태의 가설 `H`가 있을 때 `destruct` `H` `as` `[HA` `HB]`라고 쓰면, 문맥에서 `H`가 제거되고 두 개의 새 가설로 대체됩니다. 하나는 `A`가 참이라는 `HA`이고, 다른 하나는 `B`가 참이라는 `HB`입니다.

#linked(13)[```coq
Lemma and_example2 :
  ∀ n m : nat, n = 0 ∧ m = 0 → n + m = 0.
Proof.
  (* 수업 시간에 풀이함 *)
  intros n m H.
  destruct H as [Hn Hm].
  rewrite Hn. rewrite Hm.
  reflexivity.
Qed.
```]

늘 그렇듯이 `H`를 도입한 뒤에 분해하는 대신, 도입하는 바로 그 자리에서 분해할 수도 있습니다.

#linked(14)[```coq
Lemma and_example2' :
  ∀ n m : nat, n = 0 ∧ m = 0 → n + m = 0.
Proof.
  intros n m [Hn Hm].
  rewrite Hn. rewrite Hm.
  reflexivity.
Qed.
```]
],
  "and_example2''": linked(15)[```coq
Lemma and_example2'' :
  ∀ n m : nat, n = 0 → m = 0 → n + m = 0.
Proof.
  intros n m Hn Hm.
  rewrite Hn. rewrite Hm.
  reflexivity.
Qed.
```],
  "and_example3": [
#linked(16)[```coq
Lemma and_example3 :
  ∀ n m : nat, n + m = 0 → n × m = 0.
Proof.
  intros n m H.
  apply plus_is_O in H.
  destruct H as [Hn Hm].
  rewrite Hn. reflexivity.
Qed.
```]

또 흔한 상황으로, `A` `∧` `B`는 알고 있지만 어떤 문맥에서는 `A`만, 또는 `B`만 필요한 경우가 있습니다. 이럴 때는 `destruct`를 하되(`intros`의 일부로 암묵적으로 할 수도 있습니다), 밑줄 패턴 `_`를 써서 필요 없는 쪽 논리곱 항은 그냥 버리라고 표시하면 됩니다.

#linked(17)[```coq
Lemma proj1 : ∀ P Q : Prop,
  P ∧ Q → P.
Proof.
  intros P Q HPQ.
  destruct HPQ as [HP _].
  apply HP. Qed.
```]

==== 연습문제: 별 1개, 표준, 선택 (proj2) <lf-Logic-lab190>

#linked(18)[```coq
Lemma proj2 : ∀ P Q : Prop,
  P ∧ Q → Q.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]
],
  "and_commut": [
#linked(19)[```coq
Theorem and_commut : ∀ P Q : Prop,
  P ∧ Q → Q ∧ P.
Proof.
  intros P Q [HP HQ].
  split.
    - (* 왼쪽 *) apply HQ.
    - (* 오른쪽 *) apply HP. Qed.
```]

==== 연습문제: 별 1개, 표준 (and\_assoc) <lf-Logic-lab191>

다음 결합 법칙의 증명에서 _중첩된_ `intros` 패턴이 가설 `H` `:` `P` `∧` `(Q` `∧` `R)`을 `HP` `:` `P`, `HQ` `:` `Q`, `HR` `:` `R`로 분해하는 방식을 눈여겨보세요. 증명을 완성하세요.

#linked(20)[```coq
Theorem and_assoc : ∀ P Q R : Prop,
  P ∧ (Q ∧ R) → (P ∧ Q) ∧ R.
Proof.
  intros P Q R [HP [HQ HR]].
  (* 여기를 채우세요 *) Admitted.
☐
```]

중위 표기법 `∧`는 사실 `and` `A` `B`에 대한 문법적 설탕일 뿐입니다. 즉, `and`는 두 명제를 인자로 받아 명제를 내놓는 Rocq 연산자입니다.

#linked(21)[```coq
Check and : Prop → Prop → Prop.
```]
],
  // 논리합
  "factor_is_O": [
증명에서 논리합 가설을 사용하려면 경우 분석을 합니다. `nat` 같은 다른 데이터 타입과 마찬가지로, 경우 분석은 `destruct`로 명시적으로 할 수도 있고 `intros` 패턴으로 암묵적으로 할 수도 있습니다.

#linked(22)[```coq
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
```]
],
  "or_intro_l": [
경우 분석 패턴 `[Hn` `|` `Hm]`을 쓰면 각 하위 목표에 생기는 가설에 이름을 붙일 수 있습니다.

반대로 논리합이 성립함을 보이려면 어느 한쪽이 성립함을 보이는 것으로 충분합니다. 이는 `left`와 `right` 택틱으로 할 수 있습니다. 이름에서 알 수 있듯이 앞의 것은 논리합의 왼쪽을, 뒤의 것은 오른쪽을 증명하도록 요구합니다. 다음은 아주 간단한 사용 예입니다\...

#linked(23)[```coq
Lemma or_intro_l : ∀ A B : Prop, A → A ∨ B.
Proof.
  intros A B HA.
  left.
  apply HA.
Qed.
```]
],
  "zero_or_succ": [
#linked(24)[```coq
Lemma zero_or_succ :
  ∀ n : nat, n = 0 ∨ n = S (pred n).
Proof.
  (* 수업 시간에 풀이함 *)
  intros [|n'].
  - left. reflexivity.
  - right. reflexivity.
Qed.
```]

==== 연습문제: 별 2개, 표준 (mult\_is\_O) <lf-Logic-lab193>

#linked(25)[```coq
Lemma mult_is_O :
  ∀ n m, n × m = 0 → n = 0 ∨ m = 0.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 1개, 표준 (or\_commut) <lf-Logic-lab194>

#linked(26)[```coq
Theorem or_commut : ∀ P Q : Prop,
  P ∨ Q  → Q ∨ P.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]
],
  // 거짓과 부정
  "거짓과 부정 1": [
지금까지는 주로 덧셈은 교환 법칙을 만족한다, 리스트 이어 붙이기는 결합 법칙을 만족한다 같은 "긍정적인" 진술을 증명하는 데 관심을 두었습니다. 하지만 때로는 어떤 명제가 참이 _아님_을 보이는 부정적인 결과에도 관심이 있습니다. 이런 진술은 논리 부정 연산자 `¬`로 표현합니다.
],
  "not": [
이 직관을 따르면 `¬` `P`("`P`가 아니다")를 `∀` `Q,` `P` `→` `Q`로 정의할 수 있을 것입니다.

Rocq는 실제로는 이와 동치이지만 조금 다른 방식을 택해, `¬` `P`를 `P` `→` `False`로 정의합니다. 여기서 `False`는 표준 라이브러리에 정의된, 증명할 수 없는 특정한 명제입니다.

#linked(27)[```coq
Definition not (P:Prop) := P → False.

Check not : Prop → Prop.

Notation "~ x" := (not x) : type_scope.
```]

`False`는 모순인 명제이므로 폭발 원리가 여기에도 적용됩니다. 문맥에 `False`를 가져올 수만 있다면, 거기에 `destruct`를 써서 어떤 목표든 완료할 수 있습니다.

#linked(28)[```coq
Theorem ex_falso_quodlibet : ∀ (P:Prop),
  False → P.
Proof.
  intros P contra.
  destruct contra. Qed.
```]
],
  "not_implies_our_not": [
==== 연습문제: 별 2개, 표준, 선택 (not\_implies\_our\_not) <lf-Logic-lab196>

Rocq의 부정 정의가 위에서 말한 직관적인 정의를 함의함을 보이세요.

힌트: Rocq의 `not` 정의에 익숙해지는 동안에는 증명의 앞부분에서 `unfold` `not`을 해 두면 도움이 될 수 있습니다.

#linked(29)[```coq
Theorem not_implies_our_not : ∀ (P:Prop),
  ¬ P → (∀ (Q:Prop), P → Q).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

같지 않음은 부정 진술 가운데 매우 흔한 형태여서, 이를 위한 특별한 표기법이 있습니다.

#linked(30)[```coq
Notation "x <> y" := (~(x = y)) : type_scope.
```]

예를 들면 다음과 같습니다.

#linked(31)[```coq
Theorem zero_not_one : 0 ≠ 1.
Proof.
```]

명제 `0` `≠` `1`은 `~(0` `=` `1)`, 즉 `not` `(0` `=` `1)`과 정확히 같으며, 이를 펼치면 `(0` `=` `1)` `→` `False`가 됩니다. (여기서는 이 점을 보여 주려고 `unfold` `not`을 명시적으로 사용했지만, 보통은 생략해도 됩니다.)

#linked(32)[```coq
  unfold not.
```]

같지 않음을 증명하려면 반대되는 등식을 가정하고\...

```coq
  intros contra.
```

\... 그로부터 모순을 이끌어 내면 됩니다. 여기서는 등식 `O` `=` `S` `O`가 생성자 `O`와 `S`가 서로 구별된다는 사실과 모순되므로, `discriminate`가 처리해 줍니다.

```coq
  discriminate contra.
Qed.
```
],
  "not_False": [
#linked(33)[```coq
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
```]

==== 연습문제: 별 2개, 고급, 선택 (double\_neg\_informal) <lf-Logic-lab197>

`double_neg`의 _비형식적_ 증명을 작성하세요.

_정리_: 임의의 명제 `P`에 대해 `P`는 `~~P`를 함의합니다.

#linked(34)[```coq
(* 여기를 채우세요 *)

(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_double_neg_informal : option (nat×string) := None.
☐
```]

==== 연습문제: 별 1개, 표준, 특히 유용 (contrapositive) <lf-Logic-lab198>

#linked(35)[```coq
Theorem contrapositive : ∀ (P Q : Prop),
  (P → Q) → (¬Q → ¬P).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 1개, 표준 (not\_both\_true\_and\_false) <lf-Logic-lab199>

#linked(36)[```coq
Theorem not_both_true_and_false : ∀ P : Prop,
  ¬ (P ∧ ¬P).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 1개, 고급 (not\_PNP\_informal) <lf-Logic-lab200>

명제 `∀` `P` `:` `Prop,` `~(P` `∧` `¬P)`의 비형식적 증명을 (영어로) 작성하세요.

#linked(37)[```coq
(* 여기를 채우세요 *)

(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_not_PNP_informal : option (nat×string) := None.
☐
```]

==== 연습문제: 별 2개, 표준 (de\_morgan\_not\_or) <lf-Logic-lab201>
],
  "연습문제 de_morgan_not_or": body => body,
  "de_morgan_not_or": none,
  "not_S_pred_n": [
#linked(38)[```coq
Theorem de_morgan_not_or : ∀ (P Q : Prop),
    ¬ (P ∨ Q) → ¬P ∧ ¬Q.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 1개, 표준, 선택 (not\_S\_inverse\_pred) <lf-Logic-lab202>

자연수를 다루고 있으므로, `S`와 `pred`가 서로의 역함수라는 주장이 거짓임을 증명할 수 있습니다.

#linked(39)[```coq
Lemma not_S_pred_n : ~(∀ n : nat, S (pred n) = n).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]
],
  "not_true_is_false": [
#linked(40)[```coq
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
```]

`ex_falso_quodlibet`을 사용하는 추론은 아주 흔하기 때문에, Rocq는 이를 적용하는 내장 택틱 `exfalso`를 제공합니다.

#linked(41)[```coq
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
```]

==== 연습문제: 별 2개, 표준, 선택 (S\_pred\_not\_zero) <lf-Logic-lab203>

음이 아닌 자연수에 대해서는 후속자 함수가 선행자 함수의 역함수라는 것도 증명할 수 있습니다.

#linked(42)[```coq
Lemma S_pred_not_zero : ∀ n, n≠0 → S (pred n) = n.
Proof.
   (* 여기를 채우세요 *) Admitted.
☐
```]
],
  // 참
  "True_is_true": [
Rocq 표준 라이브러리는 `False` 말고도 자명하게 참인 명제 `True`를 정의합니다. 이를 증명하려면 역시 표준 라이브러리에 정의된 상수 `I` `:` `True`를 사용합니다.

#linked(43)[```coq
Lemma True_is_true : True.
Proof. apply I. Qed.
```]
],
  "disc_fn": [
#linked(44)[```coq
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
```]

이를 다른 생성자로 일반화하려면 `disc_fn`의 적절한 변형을 마련하기만 하면 됩니다. 다른 결론으로 일반화하려면 `exfalso`를 써서 결론을 `False`로 바꾸면 됩니다.

내장 택틱 `discriminate`가 이 모든 일을 대신 처리해 줍니다.

==== 연습문제: 별 2개, 고급, 선택 (nil\_is\_not\_cons) <lf-Logic-lab205>
],
  "연습문제 nil_is_not_cons": body => body,
  "nil_is_not_cons": none,
  "nil_is_not_cons 2": linked(45)[```coq
Theorem nil_is_not_cons : ∀ X (x : X) (xs : list X), ¬ (nil = x :: xs).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  // 논리적 동치
  "iff_sym": [
```coq
Print "<->".
```

두 명제의 참·거짓이 같다고 단언하는 편리한 "필요충분조건" 연결사는 그저 두 함의의 논리곱입니다.

```coq
Print "<->".
```

#linked(46)[```coq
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
```]

`↔`가 사실은 내부적으로 `and`라는 점을 굳이 의식하지 않고도, `apply`를 어느 방향으로든 `↔`와 함께 사용할 수 있습니다.

#linked(47)[```coq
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
```]

==== 연습문제: 별 1개, 표준, 선택 (iff\_properties) <lf-Logic-lab207>

위에서 본 `↔`의 대칭성 증명(`iff_sym`)을 참고하여, `↔`가 반사적이고 추이적이기도 함을 증명하세요.

#linked(48)[```coq
Theorem iff_refl : ∀ P : Prop,
  P ↔ P.
Proof.
  (* 여기를 채우세요 *) Admitted.

Theorem iff_trans : ∀ P Q R : Prop,
  (P ↔ Q) → (Q ↔ R) → (P ↔ R).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 3개, 표준 (or\_distributes\_over\_and) <lf-Logic-lab208>

#linked(49)[```coq
Theorem or_distributes_over_and : ∀ P Q R : Prop,
  P ∨ (Q ∧ R) ↔ (P ∨ Q) ∧ (P ∨ R).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

=== 세토이드와 논리적 동치 <lf-Logic-lab209>

Rocq의 택틱 중 일부는 `iff` 진술을 특별하게 취급하여, 저수준의 증명 상태 조작을 일부 덜어 줍니다. 특히 `rewrite`와 `reflexivity`는 등식뿐 아니라 `iff` 진술에도 쓸 수 있습니다. 이 동작을 사용하려면 이를 지원하는 Rocq 라이브러리를 가져와야 합니다.

#linked(50)[```coq
From Stdlib Require Import Setoids.Setoid.
```]

"세토이드(setoid)"란 동치 관계, 즉 반사적이고 대칭적이며 추이적인 관계를 갖춘 집합입니다. 집합의 두 원소가 그 관계에 따라 동치이면 `rewrite`를 사용해 하나를 다른 하나로 바꿀 수 있습니다.

Rocq의 동등성 관계 `=`에서 이미 이를 본 적이 있습니다. `x` `=` `y`일 때 `rewrite`를 사용해 `x`를 `y`로 바꾸거나 그 반대로 바꿀 수 있었습니다.

마찬가지로 논리적 동치 관계 `↔`도 반사적이고 대칭적이며 추이적이므로, 이를 사용해 명제의 한 부분을 다른 것으로 바꿀 수 있습니다. `P` `↔` `Q`이면 `rewrite`를 사용해 `P`를 `Q`로 바꾸거나 그 반대로 바꿀 수 있습니다.

다음은 이 택틱들이 `iff`와 함께 어떻게 동작하는지 보여 주는 간단한 예입니다.

먼저 기본적인 iff 동치 몇 가지를 증명해 봅시다. (이 증명들에서는 아직 세토이드를 사용하지 않습니다.)

#linked(51)[```coq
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
```]

이제 이 사실들을 `rewrite` 및 `reflexivity`와 함께 사용하면, 최상위 iff를 나누지 _않고도_ 위의 `mult_eq_0` 사실의 삼항 버전을 증명할 수 있습니다.

#linked(52)[```coq
Lemma mul_eq_0_ternary :
  ∀ n m p, n × m × p = 0 ↔ n = 0 ∨ m = 0 ∨ p = 0.
Proof.
  intros n m p.
  rewrite mul_eq_0. rewrite mul_eq_0. rewrite or_assoc.
  reflexivity.
Qed.
```]
],
  // 존재 양화
  "Even": [
또 하나의 기본적인 논리 연결사는 _존재 양화_입니다. 타입 `T`의 어떤 `x`가 있어서 어떤 성질 `P`가 `x`에 대해 성립한다고 말하려면 `∃` `x` `:` `T,` `P`라고 씁니다. `∀`와 마찬가지로, Rocq가 문맥으로부터 `x`의 타입을 추론할 수 있으면 타입 표기 `:` `T`는 생략할 수 있습니다.

`∃` `x,` `P` 형태의 진술을 증명하려면, `x`를 어떤 구체적인 값으로 골랐을 때 `P`가 성립함을 보여야 합니다. 이 값을 존재 진술의 _증인_이라고 합니다. 증명은 두 단계로 이루어집니다. 먼저 택틱 `∃` `t`를 호출해 어떤 증인 `t`를 염두에 두고 있는지 Rocq에 명시적으로 알려 줍니다. 그런 다음 `x`가 나타나는 곳을 모두 `t`로 바꾼 뒤 `P`가 성립함을 증명합니다.

#linked(53)[```coq
Definition Even x := ∃ n : nat, x = double n.
Check Even : nat → Prop.

Lemma four_is_Even : Even 4.
Proof.
  unfold Even. ∃ 2. reflexivity.
Qed.
```]

반대로 문맥에 존재 가설 `∃` `x,` `P`가 있으면, 이를 분해해 증인 `x`와 `P`가 `x`에 대해 성립한다는 가설을 얻을 수 있습니다.

#linked(54)[```coq
Theorem exists_example_2 : ∀ n,
  (∃ m, n = 4 + m) →
  (∃ o, n = 2 + o).
Proof.
  (* 수업 시간에 풀이함 *)
  intros n [m Hm]. (* 여기서 암묵적으로 destruct한다는 점에 유의하세요 *)
  ∃ (2 + m).
  apply Hm. Qed.
```]

==== 연습문제: 별 1개, 표준, 특히 유용 (dist\_not\_exists) <lf-Logic-lab211>

"모든 `x`에 대해 `P`가 성립한다"는 것이 "`P`가 성립하지 않는 `x`는 존재하지 않는다"를 함의함을 증명하세요. (힌트: `destruct` `H` `as` `[x` `E]`는 존재 가정에도 쓸 수 있습니다!)

#linked(55)[```coq
Theorem dist_not_exists : ∀ (X:Type) (P : X → Prop),
  (∀ x, P x) → ¬ (∃ x, ¬ P x).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 2개, 표준 (dist\_exists\_or) <lf-Logic-lab212>

존재 양화가 논리합에 대해 분배됨을 증명하세요.

#linked(56)[```coq
Theorem dist_exists_or : ∀ (X:Type) (P Q : X → Prop),
  (∃ x, P x ∨ Q x) ↔ (∃ x, P x) ∨ (∃ x, Q x).
Proof.
   (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 3개, 표준, 선택 (leb\_plus\_exists) <lf-Logic-lab213>

#linked(57)[```coq
Theorem leb_plus_exists : ∀ n m, n <=? m = true → ∃ x, m = n+x.
Proof.
(* 여기를 채우세요 *) Admitted.

Theorem plus_exists_leb : ∀ n m, (∃ x, m = n+x) → n <=? m = true.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]
],
  // 되짚어 보기 — LANG의 논리 연결사
  "되짚어 보기 — LANG의 논리 연결사 1": [
Rocq의 논리 연결사를 요약하면 다음과 같습니다.

=== 기본 연결사: <lf-Logic-lab215>
],
  "되짚어 보기 — LANG의 논리 연결사 2": [
- `split` 택틱으로 도입
- `destruct` `H` `as` `[H₁` `H₂]`로 제거
],
  "되짚어 보기 — LANG의 논리 연결사 3": [
- `left`와 `right` 택틱으로 도입
- `destruct` `H` `as` `[H₁` `|` `H₂]`로 제거
],
  "되짚어 보기 — LANG의 논리 연결사 4": [
- `False` `:` `Prop`

  - `destruct` `H` `as` `[]`로 제거

- `True` `:` `Prop`

  - `apply` `I`로 도입하지만, 그다지 유용하지는 않음

- `ex` `:` `∀` `A:Type,` `(A` `→` `Prop)` `→` `Prop` (존재 양화)

  - `∃` `w`로 도입
  - `destruct` `H` `as` `[x` `H]`로 제거
],
  "되짚어 보기 — LANG의 논리 연결사 5": [
=== 유도된 연결사: <lf-Logic-lab216>

- `not` `:` `Prop` `→` `Prop` (부정):

  - `not` `P`는 `P` `→` `False`로 정의됨

- `iff` `:` `Prop` `→` `Prop` `→` `Prop` (논리적 동치):

  - `iff` `P` `Q`는 `(P` `→` `Q)` `∧` `(Q` `→` `P)`로 정의됨

=== 처음부터 사용해 온 기초 연결사: <lf-Logic-lab217>
],
  "되짚어 보기 — LANG의 논리 연결사 6": none,
  // 명제로 프로그래밍하기
  "명제로 프로그래밍하기 1": [
지금까지 본 논리 연결사들은 더 단순한 명제로부터 복잡한 명제를 정의할 수 있는 풍부한 어휘를 제공합니다. 예로, 원소 `x`가 리스트 `l`에 나타난다는 주장을 어떻게 표현할 수 있는지 살펴봅시다. 이 성질은 단순한 재귀적 구조를 가진다는 점에 주목하세요.
],
  "명제로 프로그래밍하기 2": none,
  "명제로 프로그래밍하기 3": [
- 그렇지 않으면 `l`은 `x'` `::` `l'` 형태입니다. 이 경우 `x`가 `x'`와 같거나 `l'`에 나타나면 `x`는 `l`에 나타납니다.
],
  "In": linked(58)[```coq
Fixpoint In {A : Type} (x : A) (l : list A) : Prop :=
  match l with
  | [] ⇒ False
  | x' :: l' ⇒ x' = x ∨ In x l'
  end.
```],
  "In_example_1": [
#linked(59)[```coq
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
```]

(빈 패턴을 사용해 마지막 경우를 _지나가는 김에_ 해치운 것에 주목하세요.)
],
  "In_map": [
#linked(60)[```coq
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
```]

(여기서 `In`은 처음에는 변수에 적용되어 있다가, 그 변수에 대해 경우 분석을 할 때에야 비로소 펼쳐진다는 점에 유의하세요.)

이처럼 명제를 재귀적으로 정의하는 방식은 어떤 경우에는 매우 편리하지만, 그렇지 않은 경우도 있습니다. 특히 이 방식에는 재귀 함수 정의에 대한 Rocq의 일반적인 제약, 예를 들어 "명백히 종료해야 한다"는 요구 사항이 그대로 적용됩니다.
],
  "In_map_iff": [
=== 연습문제: 별 2개, 표준 (In\_map\_iff) <lf-Logic-lab219>

#linked(61)[```coq
Theorem In_map_iff :
  ∀ (A B : Type) (f : A → B) (l : list A) (y : B),
         In y (map f l) ↔
         ∃ x, f x = y ∧ In x l.
Proof.
  intros A B f l y. split.
  - induction l as [|x l' IHl'].
    (* 여기를 채우세요 *) Admitted.
☐
```]

=== 연습문제: 별 2개, 표준 (In\_app\_iff) <lf-Logic-lab220>

#linked(62)[```coq
Theorem In_app_iff : ∀ A l l' (a:A),
  In a (l++l') ↔ In a l ∨ In a l'.
Proof.
  intros A l. induction l as [|a' l' IH].
  (* 여기를 채우세요 *) Admitted.
☐
```]

=== 연습문제: 별 3개, 표준, 특히 유용 (All) <lf-Logic-lab221>
],
  "연습문제 All": body => body,
  "List.All": none,
  "All": [
#linked(63)[```coq
Fixpoint All {T : Type} (P : T → Prop) (l : list T) : Prop
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Theorem All_In :
  ∀ T (P : T → Prop) (l : list T),
    (∀ x, In x l → P x) ↔
    All P l.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

=== 연습문제: 별 2개, 표준, 선택 (combine\_odd\_even) <lf-Logic-lab222>

아래 `combine_odd_even`의 정의를 완성하세요. 이 함수는 수에 대한 두 성질 `Podd`와 `Peven`을 인자로 받아, `n`이 `odd`일 때는 `P` `n`이 `Podd` `n`과 동치이고 그렇지 않을 때는 `Peven` `n`과 동치가 되는 성질 `P`를 반환해야 합니다.

#linked(64)[```coq
Definition combine_odd_even (Podd Peven : nat → Prop) : nat → Prop
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
```]

정의를 시험하기 위해 다음 사실들을 증명하세요.

#linked(65)[```coq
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
```]
],
  // 정리를 인자에 적용하기
  "정리를 인자에 적용하기 1": [
Rocq가 다른 몇몇 인기 있는 증명 보조기(예를 들어 ACL2와 Isabelle)와 구별되는 특징 하나는 _증명_을 일급 객체로 취급한다는 점입니다.

이에 대해서는 할 이야기가 아주 많지만, Rocq를 사용하는 데 그 모든 것을 이해할 필요는 없습니다. 이 절에서는 맛보기만 보여 주고, 더 깊은 탐구는 선택 장인 `ProofObjects`와 `IndPrinciples`로 미룹니다.
],
  "정리를 인자에 적용하기 2": linked(66)[```coq
Check plus : nat → nat → nat.
Check @rev : ∀ X, list X → list X.
```],
  "정리를 인자에 적용하기 3": [
#linked(67)[```coq
Check add_comm        : ∀ n m : nat, n + m = m + n.
Check plus_id_example : ∀ n m : nat, n = m → n + n = m + m.
```]

Rocq는 `add_comm`과 `plus_id_example` 정리의 _진술_을, 임의의 항(예를 들어 plus)의 _타입_을 검사하는 것과 똑같은 방식으로 검사합니다. 콜론과 타입을 생략하면 Rocq가 이 타입들을 출력해 줍니다.

왜 그럴까요?

그 이유는 식별자 `add_comm`이 실제로는 _증명 객체_, 즉 진술 `∀` `n` `m` `:` `nat,` `n` `+` `m` `=` `m` `+` `n`이 참임을 확립하는 논리적 유도를 가리키기 때문입니다. 이 객체의 타입은 바로 그것이 증명하는 명제입니다. 보통의 함수에서는 그 타입이 함수로 무엇을 할 수 있는지 알려 줍니다.

- `nat` `→` `nat` `→` `nat` 타입의 항이 있으면, 두 개의 `nat`을 인자로 주고 `nat`을 돌려받을 수 있습니다.

마찬가지로 정리의 진술은 그 정리를 무엇에 쓸 수 있는지 알려 줍니다.
],
  "정리를 인자에 적용하기 4": none,
  "add_comm3": [
#linked(68)[```coq
Lemma add_comm3 :
  ∀ x y z, x + (y + z) = (z + y) + x.
```]

언뜻 보기에는 `add_comm`으로 두 번 재작성해서 양변을 맞추면 증명할 수 있을 것 같습니다. 문제는 두 번째 `rewrite`가 첫 번째의 효과를 되돌려 버린다는 것입니다.

#linked(69)[```coq
Proof.
  intros x y z.
  rewrite add_comm.
  rewrite add_comm.
  (* 처음 자리로 되돌아왔습니다... *)
Abort.
```]

비슷한 문제를 #link(<lf-Induction>)[Induction] 장에서도 만난 적이 있습니다. 그때 본 해결 방법 하나는 `assert`를 사용해 `add_comm`의 특수화된 버전을 유도하여, 정확히 원하는 곳만 재작성하는 것이었습니다.

#linked(70)[```coq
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
```]

더 우아한 대안은, 다형 함수를 타입 인자에 적용하는 것과 거의 같은 방식으로 `add_comm`을 인스턴스화하고 싶은 인자에 직접 적용하는 것입니다.

#linked(71)[```coq
Lemma add_comm3_take3 :
  ∀ x y z, x + (y + z) = (z + y) + x.
Proof.
  intros x y z.
  rewrite add_comm.
  rewrite (add_comm y z).
  reflexivity.
Qed.
```]
],
  "add_comm3_take4": [
#linked(72)[```coq
Lemma add_comm3_take4 :
  ∀ x y z, x + (y + z) = (z + y) + x.
Proof.
  intros x y z.
  rewrite (add_comm x (y + z)).
  rewrite (add_comm y z).
  reflexivity.
Qed.
```]

리스트에 관한 정리를 함수처럼 사용하는 예를 하나 더 보겠습니다. 리스트에 관한 다음과 같은 간단한 사실을 증명했다고 해 봅시다\...

#linked(73)[```coq
Theorem in_not_nil :
  ∀ A (x : A) (l : list A), In x l → l ≠ [].
Proof.
  intros A x l H. unfold not. intro Hl.
  rewrite Hl in H.
  simpl in H.
  apply H.
Qed.
```]

(즉, 리스트 `l`이 어떤 원소 `x`를 포함하면 `l`은 비어 있지 않아야 합니다.)

양화된 변수 하나(`x`)가 결론(`l` `≠` `[]`)에 나타나지 않는다는 점에 유의하세요.

직관적으로는 이 정리를 사용해 `x`가 `42`인 특수한 경우를 증명할 수 있어야 할 것 같습니다. 하지만 목표에 대고 그냥 `apply` `in_not_nil` 택틱을 호출하면 `x`의 값을 추론할 수 없어서 실패합니다.

#linked(74)[```coq
Lemma in_not_nil_42 :
  ∀ l : list nat, In 42 l → l ≠ [].
Proof.
  intros l H.
  Fail apply in_not_nil.
Abort.
```]

이를 해결하는 방법은 몇 가지가 있습니다.

`apply` `...` `in` `...`을 사용해 대신 순방향 증명을 할 수 있습니다.

#linked(75)[```coq
Lemma in_not_nil_42_take2 :
  ∀ l : list nat, In 42 l → l ≠ [].
Proof.
  intros l H.
  apply in_not_nil in H.
  apply H.
Qed.
```]

또는 역방향 증명을 고수하면서 `apply` `...` `with` `...`를 사용할 수 있습니다.

#linked(76)[```coq
Lemma in_not_nil_42_take3 :
  ∀ l : list nat, In 42 l → l ≠ [].
Proof.
  intros l H.
  apply in_not_nil with (x := 42).
  apply H.
Qed.
```]

또는 (이것이 새로운 방법인데) 보조정리를 `x`에 해당하는 값 `42`에 명시적으로 적용할 수 있습니다.

#linked(77)[```coq
Lemma in_not_nil_42_take4 :
  ∀ l : list nat, In 42 l → l ≠ [].
Proof.
  intros l H.
  apply (in_not_nil nat 42).
  apply H.
Qed.
```]

보조정리를 가설에 명시적으로 적용하여 다른 매개변수들의 값이 추론되도록 할 수도 있습니다.

#linked(78)[```coq
Lemma in_not_nil_42_take5 :
  ∀ l : list nat, In 42 l → l ≠ [].
Proof.
  intros l H.
  apply (in_not_nil _ _ _ H).
Qed.
```]

정리의 이름을 인자로 받을 수 있는 택틱이라면 거의 모두 이런 식으로 "정리를 함수처럼 사용"할 수 있습니다.

또한 정리 적용은 함수 적용과 같은 추론 메커니즘을 사용한다는 점에 유의하세요. 따라서 예를 들어 추론될 인자 자리에 와일드카드를 넘기거나, 정리의 일부 가설을 기본적으로 암묵적이라고 선언할 수도 있습니다. 아래 증명에서 이런 기능들을 볼 수 있습니다. (이 증명이 어떻게 동작하는지 세부 사항은 중요하지 않습니다. 여기서의 목표는 정리를 인자에 적용하는 모습을 보여 주는 것뿐입니다.)

#linked(79)[```coq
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
```]

이후 장들에서 훨씬 더 많은 예를 보게 될 것입니다.
],
  // 결정 가능한 성질 다루기
  "결정 가능한 성질 다루기 1": [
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
],
  "even_42_bool": [
세 번째 행은 실용적으로 중요한 차이를 보여 줍니다. `eqb_nat`처럼 불리언을 반환하는 동등성 함수는 `rewrite` 택틱으로 재작성하는 근거로 직접 쓸 수 없습니다. 그러려면 명제적 동등성이 필요합니다.

`Prop`에는 결정 가능한 성질과 결정 불가능한 성질이 _모두_ 포함되므로, 마침 결정 가능한 성질을 형식화하고 싶을 때는 두 가지 선택지가 있습니다. 불리언 계산으로 표현할 수도 있고, _또는_ `Prop`으로 가는 함수로 표현할 수도 있습니다.

#linked(80)[```coq
Example even_42_bool : even 42 = true.
Proof. reflexivity. Qed.
```]

\... 또는 `n` `=` `double` `k`를 만족하는 어떤 `k`가 존재한다고 말할 수도 있습니다.

#linked(81)[```coq
Example even_42_prop : Even 42.
Proof. unfold Even. ∃ 21. reflexivity. Qed.
```]

물론 짝수임을 나타내는 이 두 특성화가 같은 자연수 집합을 기술하지 않는다면 몹시 이상한 일일 것입니다!

다행히도 같은 집합을 기술합니다!
],
  "even_double": [
#linked(82)[```coq
Lemma even_double : ∀ k, even (double k) = true.
Proof.
  intros k. induction k as [|k' IHk'].
  - reflexivity.
  - simpl. apply IHk'.
Qed.
```]

=== 연습문제: 별 3개, 표준 (even\_double\_conv) <lf-Logic-lab225>

#linked(83)[```coq
Lemma even_double_conv : ∀ n, ∃ k,
  n = if even n then double k else S (double k).
Proof.
  (* 힌트: Induction.v의 even_S 보조정리를 사용하세요. *)
  (* 여기를 채우세요 *) Admitted.
☐
```]

이제 주 정리입니다.

#linked(84)[```coq
Theorem even_bool_prop : ∀ n,
  even n = true ↔ Even n.
Proof.
  intros n. split.
  - intros H. destruct (even_double_conv n) as [k Hk].
    rewrite Hk. rewrite H. ∃ k. reflexivity.
  - intros [k Hk]. rewrite Hk. apply even_double.
Qed.
```]
],
  "eqb_eq": [
- (1) `n` `=?` `m`이 `true`를 반환한다, 또는
- (2) `n` `=` `m`이다.

이번에도 이 두 개념은 동치입니다.

#linked(85)[```coq
Theorem eqb_eq : ∀ n₁ n₂ : nat,
  n₁ =? n₂ = true ↔ n₁ = n₂.
Proof.
  intros n₁ n₂. split.
  - apply eqb_true.
  - intros H. rewrite H. rewrite eqb_refl. reflexivity.
Qed.
```]
],
  "is_even_prime": [
일반적으로는 _둘 다_ 유용할 수 있습니다.

예를 들어 계산을 정의할 때는 불리언이 더 유용합니다. `Prop`이 참인지 아닌지를 _판별_하는 효과적인 방법은 없으므로, 조건식에 `Prop`을 쓸 수 없습니다. 다음 정의는 거부됩니다.

#linked(86)[```coq
Fail
Definition is_even_prime n :=
  if n = 2 then true
  else false.
```]

Rocq는 `bool`(또는 생성자가 두 개인 다른 귀납 타입)의 원소를 기대했는데 `n` `=` `2`의 타입이 `Prop`이라고 불평합니다. 이는 Rocq 핵심 언어의 _계산적_ 본성과 관련이 있습니다. Rocq의 핵심 언어는 그것으로 표현할 수 있는 모든 함수가 계산 가능하고 전함수가 되도록 설계되어 있습니다. (그 이유 중 하나는 Rocq로 개발한 것에서 실행 가능한 프로그램을 추출할 수 있게 하기 위해서입니다.) 그 결과로 Rocq의 `Prop`에는 임의의 명제가 참인지 거짓인지 알려 주는 보편적인 경우 분석 연산이 _없습니다_. 그런 연산이 있다면 계산 불가능한 함수를 작성할 수 있게 되기 때문입니다.

대신 이 정의는 불리언 동등성 판별을 사용해 작성해야 합니다.

#linked(87)[```coq
Definition is_even_prime n :=
  if n =? 2 then true
  else false.
```]

계산 불가능한 성질은 일반적으로 불리언 계산으로 표현하는 것이 불가능하다는 사실 외에도, Rocq의 재귀 함수 정의에는 상당한 제약이 있기 때문에 _계산 가능한_ 성질이라도 상당수는 `bool`보다 `Prop`으로 표현하기가 더 쉽습니다. 예를 들어 다음 장에서는 정규 표현식이 주어진 문자열과 매치된다는 성질을 `Prop`으로 정의하는 방법을 보여 줍니다. 같은 일을 `bool`로 하려면 정규 표현식 매칭 알고리즘을 작성해야 하는데, 이는 이 성질의 단순한 (알고리즘적이지 않은) 정의보다 더 복잡하고, 이해하기 어렵고, 추론하기도 어렵습니다.

반대로 사실을 불리언으로 진술할 때 얻는 중요한 부수적 이점은, Rocq 항을 계산함으로써 증명 자동화를 어느 정도 할 수 있다는 것입니다. 이 기법을 _리플렉션에 의한 증명_이라고 합니다.

다음 진술을 생각해 봅시다.

#linked(88)[```coq
Example even_1000 : Even 1000.
```]
],
  "even_1000'": [
#linked(89)[```coq
Proof. unfold Even. ∃ 500. reflexivity. Qed.
```]

이에 대응하는 불리언 진술의 증명은 더 간단합니다. 증인 `500`을 직접 생각해 낼 필요가 없기 때문입니다. Rocq의 계산 메커니즘이 대신 해 줍니다!

#linked(90)[```coq
Example even_1000' : even 1000 = true.
Proof. reflexivity. Qed.
```]

여기서 유용한 관찰은, 두 개념이 동치이므로 불리언 형식을 사용하면 값 500을 명시적으로 언급하지 않고도 다른 쪽을 증명할 수 있다는 것입니다.

#linked(91)[```coq
Example even_1000'' : Even 1000.
Proof. apply even_bool_prop. reflexivity. Qed.
```]

이 경우에는 증명 스크립트의 줄 수 면에서 크게 이득을 본 것이 없지만, 더 큰 증명은 리플렉션을 사용해 상당히 단순하게 만들 수 있는 경우가 많습니다. 극단적인 예로, 그보다 더 유명한 _4색 정리_에 대한 유명한 Rocq 증명은 리플렉션을 사용해 수백 가지 서로 다른 경우의 분석을 불리언 계산으로 환원합니다.
],
  "not_even_1001": [
#linked(92)[```coq
Example not_even_1001 : even 1001 = false.
Proof.
  reflexivity.
Qed.
```]

이와 달리 명제의 부정은 직접 다루기 어려울 수 있습니다.

예를 들어 `1001`이 짝수가 아님을 명제로 진술한다고 해 봅시다.

#linked(93)[```coq
Example not_even_1001' : ~(Even 1001).
```]
],
  "plus_eqb_example": [
#linked(94)[```coq
Proof.
  (* 수업 시간에 풀이함 *)
  rewrite <- even_bool_prop.
  unfold not.
  simpl.
  intro H.
  discriminate H.
Qed.
```]

반대로 불리언보다 명제를 다루는 편이 더 쉬운 상황도 있습니다.

특히 `n`과 `m`이 등장하는 증명 도중에 `(n` `=?` `m)` `=` `true`임을 안다는 사실은 보통 직접적으로는 별 도움이 되지 않습니다. 하지만 이 진술을 동치인 형태 `n` `=` `m`으로 바꾸면, 그것으로 쉽게 `rewrite`할 수 있습니다.

#linked(95)[```coq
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
```]

당분간은 리플렉션에 대해 더 이상 논의하지 않겠지만, 리플렉션은 불리언과 일반 명제가 각기 다른 강점을 가진다는 것을 보여 주는 좋은 예입니다.

불리언 세계와 명제 세계를 자유롭게 오갈 수 있으면 이후 장들에서 편리한 경우가 많을 것입니다.

=== 연습문제: 별 2개, 표준 (logical\_connectives) <lf-Logic-lab226>
],
  "연습문제 logical_connectives": body => body,
  "andb_true_iff": none,
  "orb_true_iff": [
#linked(96)[```coq
Theorem andb_true_iff : ∀ b₁ b₂:bool,
  b₁ && b₂ = true ↔ b₁ = true ∧ b₂ = true.
Proof.
  (* 여기를 채우세요 *) Admitted.

Theorem orb_true_iff : ∀ b₁ b₂,
  b₁ || b₂ = true ↔ b₁ = true ∨ b₂ = true.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

=== 연습문제: 별 1개, 표준 (eqb\_neq) <lf-Logic-lab227>

다음 정리는 `eqb_eq`를 "부정" 형태로 바꾸어 표현한 것으로, 특정한 상황에서 더 편리합니다. (이후 장들에서 예를 보게 됩니다.) 힌트: `not_true_iff_false`.

#linked(97)[```coq
Theorem eqb_neq : ∀ x y : nat,
  x =? y = false ↔ x ≠ y.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

=== 연습문제: 별 3개, 표준 (eqb\_list) <lf-Logic-lab228>
],
  "연습문제 beqList": body => body,
  "beqList": none,
  "eqb_list": [
#linked(98)[```coq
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
```]

=== 연습문제: 별 2개, 표준, 특히 유용 (All\_forallb) <lf-Logic-lab229>

#link(<lf-Tactics>)[Tactics] 장의 연습문제 `forall_exists_challenge`에 나온 `forallb`를 위에서 정의한 `All` 성질과 연결하는 아래 정리를 증명하세요.

이 파일을 단독으로 채점할 수 있도록, 여러분이 #link(<lf-Tactics>)[Tactics]에서 작성한 `forallb`의 정의를 여기에 복사하세요.

#linked(99)[```coq
Fixpoint forallb {X : Type} (test : X → bool) (l : list X) : bool
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Theorem forallb_true_iff : ∀ X test (l : list X),
  forallb test l = true ↔ All (fun x ⇒ test x = true) l.
Proof.
  (* 여기를 채우세요 *) Admitted.
```]
],
  "연습문제 List.allb": body => body,
  "List.allb": none,
  "결정 가능한 성질 다루기 2": ```coq
(* 여기를 채우세요 *)
☐
```,
  // LANG의 논리
  "LANG의 논리 1": [
Rocq의 논리적 핵심인 _귀납적 구성 계산법(Calculus of Inductive Constructions)_은 수학자들이 정의와 증명을 정확하고 엄밀하게 적어 내려가는 데 사용하는 다른 형식 체계들과 몇 가지 중요한 면에서 다릅니다. 특히 종이와 연필로 하는 수학의 기반으로 가장 널리 쓰이는 체르멜로-프렝켈 집합론(ZFC)과 다릅니다.
],
  "LANG의 논리 2": [
=== 함수 외연성 <lf-Logic-lab231>
],
  "function_equality_ex₁": [
예를 들어 지금까지 본 동등성 단언은 대부분 귀납 타입(`nat`, `bool` 등)의 원소에 관한 것이었습니다. 하지만 Rocq의 동등성 연산자는 다형적이므로 _어떤_ 타입에서든 쓸 수 있습니다. 특히 두 _함수_가 서로 같다고 주장하는 명제를 작성할 수 있습니다. 어떤 경우에는 Rocq가 두 _함수_가 서로 같다고 진술하는 동등성 명제를 성공적으로 증명할 수 있습니다.

#linked(100)[```coq
Example function_equality_ex₁ :
  (fun x ⇒ 3 + x) = (fun x ⇒ (pred 4) + x).
Proof. reflexivity. Qed.
```]

이 두 함수는 단순화만으로 같아지지만, 일반적으로 함수는 더 흥미로운 이유로 같을 수 있습니다.

일반적인 수학 관행에서는 두 함수 `f`와 `g`가 모든 입력에 대해 같은 출력을 내면 같다고 봅니다.

```coq
(∀ x, f x = g x) → f = g
```

이를 _함수 외연성_ 원리라고 합니다.

(비형식적으로 말해, "외연적" 성질이란 대상의 관측 가능한 행동에 관련된 성질입니다. 따라서 함수 외연성이란 단순히 함수의 정체가 그 함수로부터 관측할 수 있는 것, 즉 함수를 적용해서 얻는 결과에 의해 완전히 결정된다는 뜻입니다.)

하지만 함수 외연성은 Rocq의 내장 논리에 포함되어 있지 않습니다. 그래서 직관적으로는 명백한 명제 중에도 증명할 수 없는 것이 있습니다.

#linked(101)[```coq
Example function_equality_ex₂ :
  (fun x ⇒ plus x 1) = (fun x ⇒ plus 1 x).
Proof.
  Fail reflexivity. Fail rewrite add_comm.
  (* 막혔습니다 *)
Abort.
```]

하지만 원한다면 `Axiom` 명령을 사용해 Rocq에 함수 외연성을 추가할 수 있습니다.

#linked(102)[```coq
Axiom functional_extensionality : ∀ {X Y: Type}
                                    {f g : X → Y},
  (∀ (x:X), f x = g x) → f = g.
```]

무언가를 `Axiom`으로 정의하는 것은 정리를 진술하고 `Admitted`로 증명을 건너뛰는 것과 같은 효과를 내지만, 이것이 나중에 돌아와서 채워 넣을 무언가가 아니라는 점을 읽는 사람에게 알려 줍니다!

이제 증명에서 함수 외연성을 사용할 수 있습니다.

#linked(103)[```coq
Example function_equality_ex₂ :
  (fun x ⇒ plus x 1) = (fun x ⇒ plus 1 x).
Proof.
  apply functional_extensionality. intros x.
  apply add_comm.
Qed.
```]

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

==== 연습문제: 별 4개, 표준 (tr\_rev\_correct) <lf-Logic-lab232>

지금 우리가 가진 리스트 뒤집기 함수 `rev`의 정의에는 매 단계마다 `app`을 호출한다는 문제가 있습니다. `app`의 실행 시간은 점근적으로 리스트 크기에 선형이므로, `rev`는 점근적으로 이차 시간이 걸립니다.
],
  "연습문제 trRev_correct": body => body,
  "LANG의 논리 3": none,
  "rev_append": linked(104)[```coq
Fixpoint rev_append {X} (l₁ l₂ : list X) : list X :=
  match l₁ with
  | [] ⇒ l₂
  | x :: l₁' ⇒ rev_append l₁' (x :: l₂)
  end.

Definition tr_rev {X} (l : list X) : list X :=
  rev_append l [].
```],
  "trRev_correct": none,
  "tr_rev_correct": linked(105)[```coq
Theorem tr_rev_correct : ∀ X, @tr_rev X = @rev X.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```],
  // 고전 논리 대 구성적 논리
  "excluded_middle": [
앞에서 Rocq 함수를 정의할 때 명제 `P`가 성립하는지 아닌지를 판별할 수 없다는 것을 보았습니다. 놀랍게도 비슷한 제약이 _증명_에도 적용됩니다! 다시 말해, 다음과 같은 직관적인 추론 원리는 Rocq에서 유도할 수 없습니다.

#linked(106)[```coq
Definition excluded_middle := ∀ P : Prop,
  P ∨ ¬ P.
```]

실제 동작 측면에서 왜 그런지 이해하기 위해, `P` `∨` `Q` 형태의 진술을 증명할 때 `left`와 `right` 택틱을 사용한다는 것을 떠올려 봅시다. 이 택틱들을 쓰려면 사실상 논리합의 어느 쪽이 성립하는지 알아야 합니다. 그런데 `excluded_middle`에서 전칭 양화된 `P`는 우리가 아무것도 모르는 _임의의_ 명제입니다. `left`와 `right` 중 어느 것을 적용할지 고를 만큼 충분한 정보가 없습니다.

하지만 `P`가 어떤 불리언 항 `b`에 반영된다는 것을 마침 알고 있는 특수한 경우에는, `P`가 성립하는지 아닌지 아는 것이 자명합니다. `b`의 값을 확인하기만 하면 됩니다.

#linked(107)[```coq
Theorem restricted_excluded_middle : ∀ P b,
  (P ↔ b = true) → P ∨ ¬ P.
Proof.
  intros P [] H.
  - left. rewrite H. reflexivity.
  - right. rewrite H. intros contra. discriminate contra.
Qed.
```]
],
  "restricted_excluded_middle_eq": linked(108)[```coq
Theorem restricted_excluded_middle_eq : ∀ (n m : nat),
  n = m ∨ n ≠ m.
Proof.
  intros n m.
  apply (restricted_excluded_middle (n = m) (n =? m)).
  symmetry.
  apply eqb_eq.
Qed.
```],
  "em": [
일반적인 배중률은 ZFC 같은 익숙한 논리에서는 표준적인 기능인데 Rocq에서는 기본으로 제공되지 않는다는 것이 이상해 보일 수도 있습니다. 하지만 배중률을 가정하지 _않는_ 데에는 분명한 이점이 있습니다. Rocq의 진술은 표준 수학에서 그에 상응하는 진술보다 더 강한 주장을 합니다. 특히 `∃` `x,` `P` `x`에 대한 Rocq 증명에는 `P` `x`를 증명할 수 있는 `x`의 특정한 값이 항상 들어 있습니다. 다시 말해, 모든 존재 증명은 _구성적_입니다.

Rocq의 논리처럼 배중률을 가정하지 않는 논리를 _구성적 논리_라고 합니다.

ZFC처럼 임의의 명제에 대해 배중률이 성립하는 논리 체계는 _고전적_이라고 합니다.
],
  "고전 논리 대 구성적 논리 1": [
_주장_: `a` `^` `b`(`a`의 `b` 거듭제곱)가 유리수가 되는 무리수 `a`와 `b`가 존재한다.

_증명_: `sqrt` `2`가 무리수임을 보이는 것은 어렵지 않습니다. 따라서 `sqrt` `2` `^` `sqrt` `2`가 유리수라면 `a` `=` `b` `=` `sqrt` `2`로 잡으면 되므로 증명이 끝납니다. 그렇지 않다면 `sqrt` `2` `^` `sqrt` `2`는 무리수입니다. 이 경우에는 `a` `=` `sqrt` `2` `^` `sqrt` `2`, `b` `=` `sqrt` `2`로 잡으면 됩니다. `a` `^` `b` `=` `sqrt` `2` `^` `(sqrt` `2` `×` `sqrt` `2)` `=` `sqrt` `2` `^` `2` `=` `2`이기 때문입니다. ☐
],
  "고전 논리 대 구성적 논리 2": [
구성적 논리는 유용하지만 한계도 있습니다. 고전 논리에서는 쉽게 증명할 수 있지만 구성적 증명은 훨씬 더 복잡한 진술이 많고, 구성적 증명이 아예 없다고 알려진 진술도 있습니다! 다행히 함수 외연성과 마찬가지로 배중률도 Rocq의 논리와 양립한다고 알려져 있어서, 공리로 안전하게 추가할 수 있습니다. 하지만 여기서는 그럴 필요가 없습니다. Software Foundations에서 다루는 결과들은 무시할 만한 추가 비용만으로 전부 구성적 논리 안에서 전개할 수 있습니다.
],
  "excluded_middle_irrefutable": [
구성적 관점에서 볼 때 여기서의 기술적 결함은 `¬` `¬` `(∃` `x,` `P` `x)`의 증명을 사용해 `∃` `x,` `P` `x`를 증명했다고 주장했다는 점입니다. 아래 연습문제 중 하나에서 보이듯이, 임의의 진술에서 이중 부정을 제거하도록 허용하는 것은 배중률을 가정하는 것과 동치입니다. 따라서 이런 식의 추론은 추가 공리를 가정하지 않고는 Rocq로 표현할 수 없습니다.

==== 연습문제: 별 3개, 표준 (excluded\_middle\_irrefutable) <lf-Logic-lab234>

일반적인 배중률 공리를 추가한 Rocq가 일관됨을 증명하려면 Rocq 안에서는 수행할 수 없는 복잡한 추론이 필요합니다. 하지만 다음 정리는 _특정한_ Prop `P`에 대해서라면 결정 가능성 공리(즉, 배중률의 한 인스턴스)를 가정하는 것이 언제나 안전하다는 것을 함의합니다. 왜일까요? 그런 공리의 부정은 모순으로 이어지기 때문입니다. 만약 `¬` `(P` `∨` `¬P)`를 증명할 수 있다면, 앞에서 증명한 `de_morgan_not_or`에 의해 `P` `∧` `¬P`도 증명할 수 있게 되는데, 이는 모순입니다. 따라서 임의의 특정한 `P`에 대해 `P` `∨` `¬P`를 공리로 추가하는 것은 안전합니다.

간단히 말해, 임의의 명제 P에 대해 `Rocq` `is` `consistent` `==>` `Rocq` `+` `(P` `∨` `¬P)` `is` `consistent`입니다.

#linked(109)[```coq
Theorem excluded_middle_irrefutable: ∀ (P : Prop),
  ¬ ¬ (P ∨ ¬ P).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 3개, 고급 (not\_exists\_dist) <lf-Logic-lab235>

다음 두 단언이 동치라는 것은 고전 논리의 정리입니다.

```coq
¬(∃ x, ¬P x)
∀ x, P x
```

위의 `dist_not_exists` 정리는 이 동치의 한쪽 방향을 증명합니다. 흥미롭게도 다른 쪽 방향은 구성적 논리에서 증명할 수 없습니다. 여러분이 할 일은 그 방향이 배중률로부터 함의됨을 보이는 것입니다.

#linked(110)[```coq
Theorem not_exists_dist :
  excluded_middle →
  ∀ (X:Type) (P : X → Prop),
    ¬ (∃ x, ¬ P x) → (∀ x, P x).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 5개, 표준, 선택 (classical\_axioms) <lf-Logic-lab236>

도전을 좋아하는 분들을 위해, Bertot과 Casteran의 책 Coq'Art(123쪽)에서 가져온 연습문제를 소개합니다. 다음 다섯 가지 진술은 각각 `excluded_middle`와 더불어 고전 논리를 특징짓는 것으로 볼 수 있습니다. 이들 중 어느 것도 Rocq에서 증명할 수는 없지만, 고전 논리에서 작업하고 싶다면 이 중 _하나_를 공리로 추가해도 일관성이 유지됩니다.
],
  "연습문제 classical_axioms": body => body,
  "고전 논리 대 구성적 논리 3": none,
  "Peirce": none,
  "peirce": [
힌트: 모든 진술 쌍을 하나하나 고려하기보다는, 이들을 모두 잇는 하나의 순환하는 함의 사슬을 증명하세요.

#linked(111)[```coq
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
```]

```coq
(* 2026-08-24 10:03 *)
```
],
)

#logic(..side(ids, parts))

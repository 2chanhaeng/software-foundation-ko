// Perm: 비교와 순열을 다루는 기본 기법: 이 판의 몫. 본문은 /common/vfa/perm.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/vfa/perm.typ": perm
#show: chapter
#let linked = link-table(read("perm.links.tsv"))

#let ids = (
  "Perm": <vfa-Perm>,
  "자연수의 미만 순서": <vfa-Perm-lab12>,
  "Lia 택틱": <vfa-Perm-lab13>,
  "교환": <vfa-Perm-lab14>,
  "리플렉션": <vfa-Perm-lab15>,
  "불리언 분해 택틱": <vfa-Perm-lab16>,
  "maybe_swap 증명 마무리하기": <vfa-Perm-lab17>,
  "순열": <vfa-Perm-lab18>,
  "maybe_swap의 정확성": <vfa-Perm-lab22>,
  "inversion 택틱": <vfa-Perm-lab23>,
  "요약: 비교와 순열": <vfa-Perm-lab25>,
)

#let parts = (
  // Perm
  "Perm 1": [
== Coq 표준 라이브러리 <vfa-Perm-lab11>
],
  "Perm 2": [
이번 권에서는 필요한 정의와 정리를 1권의 장들이 아니라 Rocq의 표준 라이브러리에서 직접 가져옵니다. 하지만 차이는 거의 느끼지 못할 것입니다. 우리가 만든 정의와 정리에 표준 라이브러리의 대응물과 같은 이름을 붙이도록 신경 써 왔기 때문입니다.
],
  // 자연수의 미만 순서
  "자연수의 미만 순서 1": [
탐색 알고리즘과 정렬 알고리즘에 대한 증명에서는 자연수의 미만 순서에 대해 추론해야 할 때가 많습니다. Coq 표준 라이브러리에는 자연수에 대한 명제 버전의 미만 연산자와 불리언 버전의 미만 연산자가 모두 들어 있음을 떠올려 봅시다. `x`가 `y`보다 작다는 명제는 `x` `<` `y`로 씁니다.
],
  "자연수의 미만 순서 2": linked(1)[```coq
Locate "_ < _". (* "x < y" := lt x y *)
Check lt : nat → nat → Prop.
```],
  "자연수의 미만 순서 3": [
그리고 `x`가 `y`보다 작은지에 따라 `true`나 `false`를 반환하는 계산은 `x` `<?` `y`로 씁니다.
],
  "자연수의 미만 순서 4": linked(2)[```coq
Locate "_ <? _". (* x <? y  := Nat.ltb x y *)
Check Nat.ltb : nat → nat → bool.
```],
  "자연수의 미만 순서 5": [
#xlink(<lf-Logic>)[Logic]과 #xlink(<lf-IndProp>)[IndProp]에서 다룬 것처럼, `<` 연산은 `<?` 연산의 리플렉션입니다. `Nat` 모듈에는 둘의 관계를 보여 주는 정리가 있습니다.
],
  "자연수의 미만 순서 6": linked(3)[```coq
Check Nat.ltb_lt : ∀ n m : nat, (n <? m) = true ↔ n < m.
```],
  "자연수의 미만 순서 7": [
`Nat` 모듈에는 `lt`의 동의어가 들어 있습니다.
],
  "자연수의 미만 순서 8": ```coq
Print Nat.lt. (* Nat.lt = lt *)
```,
  "자연수의 미만 순서 9": [
어떤 이유에서인지 `Nat`은 `>=?` 연산과 `>?` 연산을 정의하지 않습니다. 그래서 여기서 직접 정의합니다.
],
  "geb": linked(4)[```coq
Definition geb (n m : nat) := m <=? n.
Hint Unfold geb : core.
Infix ">=?" := geb (at level 70) : nat_scope.

Definition gtb (n m : nat) := m <? n.
Hint Unfold gtb : core.
Infix ">?" := gtb (at level 70) : nat_scope.
```],
  // Lia 택틱
  "Lia 택틱 1": [
부등식에 대해 손으로 추론하는 일은 조금 고통스러울 수 있습니다. 다행히 Coq은 이럴 때 꽤 도움이 되는 `lia`라는 택틱을 제공합니다.
],
  "lia_example1": linked(5)[```coq
Theorem lia_example1:
 ∀ i j k,
    i < j →
    ¬ (k - 3 ≤ j) →
   k > i.
Proof.
  intros.
```],
  "truncated_subtraction": linked(6)[```coq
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
```],
  "Lia 택틱 2": linked(7)[```coq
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
```],
  "lia_example2": linked(8)[```coq
Theorem lia_example2:
 ∀ i j k,
    i < j →
    ¬ (k - 3 ≤ j) →
   k > i.
Proof.
  intros.
  lia.
Qed.
```],
  "Lia 택틱 3": [
Lia는 정수 선형 산술의 결정 절차입니다. `lia` 택틱은 파일 첫머리에서 `Lia`를 임포트했기 때문에 쓸 수 있습니다. 이 택틱이 다룰 수 있는 것은 Coq 타입 `Z`와 `nat`, 연산자 `<` `=` `>` `≤` `≥` `+` `-` `¬`, 그리고 작은 정수 리터럴(0, 1, 2, 3 등)과의 곱셈과 `∨`, `∧`, `↔`의 일부 용법입니다.
],
  "lia_example_3": linked(9)[```coq
Theorem lia_example_3 : ∀ (f : nat → nat → nat) a b x y,
    f x y > a × b → f x y + 3 ≥ a × b.
Proof.
  intros. lia.
Qed.
```],
  // 교환
  "maybe_swap": linked(10)[```coq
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
```],
  "maybe_swap_idempotent": linked(11)[```coq
Theorem maybe_swap_idempotent: ∀ al,
    maybe_swap (maybe_swap al) = maybe_swap al.
Proof.
  intros [ | a [ | b al]]; simpl; try reflexivity.
  destruct (a >? b) eqn:H₁; simpl.
  - destruct (b >? a) eqn:H₂; simpl.
    + 
```],
  "교환 1": [
이제 어떻게 할까요? 가설들 사이에 모순이 있습니다. `a`가 `b`보다 작으면서 동시에 `b`가 `a`보다 작을 수는 없습니다. 안타깝게도 `lia`는 이를 곧바로 보여 주지 못합니다. `lia`는 `bool`이 아니라 `Prop`에서의 비교에 대해 추론하기 때문입니다.
],
  "교환 2": ```coq
      Fail lia.
Abort.
```,
  "교환 3": [
물론 `bool`에서의 부등식에 대해 직접 추론해 증명을 마칠 수도 있습니다. 하지만 이런 상황은 정렬을 공부하는 동안 거듭해서 일어날 것입니다.
],
  "교환 4": [
불리언 검사에 `lia`를 쓸 수 있게 해 주는 장치를 마련해 봅시다.
],
  // 리플렉션
  "리플렉션 1": [
표준 라이브러리에 정의되어 있는(그리고 #xlink(<lf-IndProp>)[IndProp]에서 소개한) `reflect` 타입은 명제와 불리언을 연결합니다. 즉, 타입이 `reflect` `P` `b`인 값은 `b`가 `true`이면 `P`의 증명을, `b`가 `false`이면 `¬` `P`의 증명을 담고 있습니다.
],
  "reflect": ```coq
Print reflect.

(*
Inductive reflect (P : Prop) : bool -> Set :=
  | ReflectT :   P -> reflect P true
  | ReflectF : ~ P -> reflect P false
 *)
```,
  "리플렉션 2": [
표준 라이브러리에는 `b` `=` `true`가 증명 가능할 때마다 `P`가 증명 가능하다면 `P`가 `b`를 반영(reflect)한다는 정리가 증명되어 있습니다.
],
  "리플렉션 3": linked(12)[```coq
Check iff_reflect : ∀ (P : Prop) (b : bool),
    P ↔ b = true → reflect P b.
```],
  "eqb_reflect": linked(13)[```coq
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
```],
  "리플렉션 4": [
이 보조정리들을 쓰는 예를 하나 봅시다. `(if` `a` `<?` `5` `then` `a` `else` `2)`라는 간단한 프로그램이 있고, 이 프로그램을 평가한 결과가 6보다 작은 수임을 증명하고 싶다고 합시다. 이때 `ltb_reflect`를 "손으로" 쓸 수 있습니다.
],
  "reflect_example1": linked(14)[```coq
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
```],
  "리플렉션 5": [
`ReflectT` 생성자의 경우, 조건 `a` `<?` `5`는 `true`와 같아야 합니다. 목표의 `if` 식은 이 사실을 이용해 이미 단순화되어 있습니다. 또한 `ReflectT`가 쓰였다면 `a` `<` `5`가 성립한다는 증거 `H`가 있어야 합니다. 여기서부터는 `a` `<` `5`가 `a` `<` `6`을 함축함을 보이기만 하면 됩니다. 부등식에 관한 몇몇 정리를 자동으로 증명할 수 있는 `lia` 택틱이 이를 해냅니다.
],
  "리플렉션 6": [
`ReflectF` 생성자의 경우, 조건 `a` `<?` `5`는 `false`와 같아야 합니다. 따라서 `if` 식은 `2` `<` `6`으로 단순화되고, 이는 `lia`로 바로 증명할 수 있습니다.
],
  "리플렉션 7": [
위 증명을 덜 교육적인 방식으로 쓴다면 `assert`와 `remember`를 생략하고 곧바로 `destruct`로 넘어갈 수 있습니다.
],
  "reflect_example1'": linked(15)[```coq
Example reflect_example1': ∀ a,
    (if a <? 5 then a else 2) < 6.
Proof.
  intros a. destruct (ltb_reflect a 5); lia.
Qed.
```],
  "리플렉션 8": [
하지만 이 증명도 아직 조금 아쉽습니다. `destruct`에 넘기는 식 `ltb_reflect` `a` `5`만 봐서는 원래 식 `a` `<?` `5`가 무엇인지 한눈에 드러나지 않습니다.
],
  "리플렉션 9": [
`destruct` `(a` `<?` `5)` 같은 식으로만 말해도 리플렉션을 "공짜로" 얻을 수 있다면 좋을 것입니다. 바로 다음에 만들 것이 그것입니다.
],
  // 불리언 분해 택틱
  "불리언 분해 택틱 1": [
이 `reflect` 보조정리 몇 개를 힌트 데이터베이스에 넣어 봅시다. 불리언 분해 택틱에서 쓸 것이므로 이름은 `bdestruct`로 붙입니다.
],
  "불리언 분해 택틱 2": ```coq
Hint Resolve ltb_reflect leb_reflect gtb_reflect geb_reflect eqb_reflect : bdestruct.
```,
  "불리언 분해 택틱 3": [
택틱은 다음과 같은데, 본문은 이해하지 않아도 됩니다. 불리언 식 `b`에 대해 `bdestruct`를 호출하면 앞에서 우리가 했던 것과 같은 종류의 추론, 즉 리플렉션과 분해를 수행합니다. 또한 가설에 있는 부등식의 부정을 단순화하려고 시도합니다.
],
  "bdestruct": linked(16)[```coq
Ltac bdestruct X :=
  let H := fresh in let e := fresh "e" in
   evar (e: Prop);
   assert (H: reflect e X); subst e;
    [ auto with bdestruct
    | destruct H as [H|H];
       [ | try first [apply not_lt in H | apply not_le in H]]].
```],
  "reflect_example2": linked(17)[```coq
Example reflect_example2: ∀ a,
    (if a <? 5 then a else 2) < 6.
Proof.
  intros.
  bdestruct (a <? 5);  (* 다음 대신: destruct (ltb_reflect a 5). *)
  lia.
Qed.
```],
  // maybe_swap 증명 마무리하기
  "maybe_swap 증명 마무리하기 1": linked(18)[```coq
Theorem maybe_swap_idempotent: ∀ al,
    maybe_swap (maybe_swap al) = maybe_swap al.
Proof.
  intros [ | a [ | b al]]; simpl; try reflexivity.
  bdestruct (a >? b); simpl.
```],
  "maybe_swap 증명 마무리하기 2": [
가설이 `a` `>?` `b` `=` `true`가 아니라 `a` `>` `b`라는 점에 주목하세요.
],
  "maybe_swap 증명 마무리하기 3": linked(19)[```coq
  - bdestruct (b >? a); simpl.
    + 
```],
  "maybe_swap 증명 마무리하기 4": linked(20)[```coq
      lia.
    + reflexivity.
  - bdestruct (a >? b); simpl.
    + lia.
    + reflexivity.
Qed.
```],
  "maybe_swap 증명 마무리하기 5": [
불리언 비교를 사용하는 프로그램에 대한 정리를 증명할 때는 `destruct`를 쓴 뒤 불리언 연산자에 관한 여러 정리를 적용하기보다, `bdestruct`를 쓴 뒤 `lia`를 쓰세요.
],
  // 순열
  "순열 1": [
Coq의 `Permutation` 라이브러리에는 순열의 귀납적 정의가 있습니다.
],
  "Permutation": ```coq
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
```,
  "연습문제 Permutation_properties": body => [
=== 연습문제: 별 2개, 표준 (Permutation\_properties) <vfa-Perm-lab19>

#body
],
  "순열 2": [
`Permutation` 관계가 가져야 할 바람직한 성질들을 생각해 보고, 자연어로, 혹은 Coq과 자연어를 섞어서 비형식적으로 적어 보세요. 시작에 도움이 되도록 네 가지를 들어 보겠습니다.
],
  "순열 3": [
이제 Coq 라이브러리에 있는 순열에 관한 정리를 모두 살펴봅시다.
],
  "순열 4": linked(21)[```coq
Search Permutation. (* 이 질의의 결과를 훑어보세요! *)
```],
  "순열 5": [
위에 적은 성질 가운데 Coq 라이브러리 개발자들이 이미 정리로 증명해 둔 것은 무엇인가요? 여기에 답하세요.
],
  "manual_grade_for_Permutation_properties": linked(22)[```coq
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_Permutation_properties : option (nat×string) := None.
☐
```],
  "butterfly": linked(23)[```coq
Example butterfly: ∀ b u t e r f l y : nat,
  Permutation ([b;u;t;t;e;r]++[f;l;y]) ([f;l;u;t;t;e;r]++[b;y]).
Proof.
  intros.
```],
  "순열 6": [
양쪽에서 `[u;t;t;e;r]`을 하나로 묶어 봅시다. `change` `t` `with` `u` 택틱은 `t`를 `u`로 바꿉니다. 항 `t`와 `u`는 _변환 가능_해야 하는데, 여기서는 둘이 같은 항으로 평가된다는 뜻입니다.
],
  "순열 7": linked(24)[```coq
  change [b;u;t;t;e;r] with ([b]++[u;t;t;e;r]).
  change [f;l;u;t;t;e;r] with ([f;l]++[u;t;t;e;r]).
```],
  "순열 8": linked(25)[```coq
  remember [u;t;t;e;r] as utter. clear Hequtter.
```],
  "순열 9": linked(26)[```coq
  change [f;l;y] with ([f;l]++[y]).
  remember [f;l] as fl. clear Heqfl.
```],
  "순열 10": linked(27)[```coq
  replace ((fl ++ utter) ++ [b;y]) with (fl ++ utter ++ [b;y])
    by apply app_assoc.
```],
  "순열 11": linked(28)[```coq
  apply perm_trans with (fl ++ [y] ++ ([b] ++ utter)).
  - replace (fl ++ [y] ++ [b] ++ utter) with ((fl ++ [y]) ++ [b] ++ utter).
    + apply Permutation_app_comm.
    + rewrite <- app_assoc. reflexivity.

  - 
```],
  "순열 12": linked(29)[```coq
    apply Permutation_app_head.
```],
  "순열 13": linked(30)[```coq
    apply perm_trans with (utter ++ [y] ++ [b]).
    + replace ([y] ++ [b] ++ utter) with (([y] ++ [b]) ++ utter).
      × apply Permutation_app_comm.
      × rewrite app_assoc. reflexivity.
    + apply Permutation_app_head.
```],
  "순열 14": linked(31)[```coq
      apply perm_swap.
Qed.
```],
  "연습문제 permut_example": body => [
=== 연습문제: 별 3개, 표준 (permut\_example) <vfa-Perm-lab20>

#body
],
  "순열 15": [
라이브러리의 순열 규칙들을 이용해 다음 정리를 증명하세요. 아래의 `Check` 명령들은 쓸모 있는 보조정리에 대한 힌트입니다. 이것들이 모두 필요하지는 않으며, 어떤 방법으로 접근하느냐에 따라 더 유용한 보조정리가 달라질 것입니다. 원한다면 `Search`로 다른 보조정리를 찾아보세요.
],
  "permut_example": linked(32)[```coq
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
```],
  "연습문제 not_a_permutation": body => [
=== 연습문제: 별 2개, 표준 (not\_a\_permutation) <vfa-Perm-lab21>

#body
],
  "not_a_permutation": linked(33)[```coq
Check Permutation_cons_inv.
Check Permutation_length_1_inv.

Example not_a_permutation:
  ¬ Permutation [1;1] [1;2].
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```],
  // maybe_swap의 정확성
  "maybe_swap_perm": linked(34)[```coq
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
```],
  "first_le_second": linked(35)[```coq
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
```],
  // inversion 택틱
  "inversion 택틱 1": [
Coq의 `inversion` `H` 택틱은 가설 `H`에서 정보를 아주 잘 뽑아내기 때문에, 그 뒤에는 `H`가 완전히 쓸모없어져서 목표에서 `clear`해 버려도 될 때가 있습니다. 또 `inversion`은 보통 몇 가지 등식을 만들어 내니, `subst`까지 해 버리면 어떨까요? `inv` 택틱이 바로 그 일을 합니다.
],
  "inv": ```coq
Ltac inv H := inversion H; clear H; subst.
```,
  "연습문제 Forall_perm": body => [
=== 연습문제: 별 3개, 표준 (Forall\_perm) <vfa-Perm-lab24>

#body
],
  "inversion 택틱 2": [
`Forall`은 #xlink(<lf-Logic>)[Logic]에서 정의한 `All` 명제의 Coq 라이브러리 버전인데, 고정점이 아니라 귀납적 명제로 정의되어 있습니다. 이 보조정리를 귀납법으로 증명하세요. 무엇에 대해 귀납법을 쓸지는 직접 정해야 합니다. `al`, `bl`, `Permutation` `al` `bl`, `Forall` `f` `al` 등이 후보입니다.
],
  "Forall_perm": linked(36)[```coq
Theorem Forall_perm: ∀ {A} (f: A → Prop) al bl,
  Permutation al bl →
  Forall f al → Forall f bl.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  // 요약: 비교와 순열
  "요약: 비교와 순열 1": ```coq
(* 2026-08-24 10:11 *)
```,
)

#perm(..side(ids, parts))

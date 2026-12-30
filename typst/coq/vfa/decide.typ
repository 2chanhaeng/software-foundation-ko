// Decide: 결정 절차를 이용한 프로그래밍: 이 판의 몫. 본문은 /common/vfa/decide.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/vfa/decide.typ": decide
#show: chapter
#let linked = link-table(read("decide.links.tsv"))

#let ids = (
  "Decide": <vfa-Decide>,
  "reflect로 결정 절차 특성화하기": <vfa-Decide-lab286>,
  "sumbool로 결정 절차 특성화하기": <vfa-Decide-lab287>,
  "Coq 표준 라이브러리의 sumbool": <vfa-Decide-lab288>,
  "결정 가능성과 계산 가능성": <vfa-Decide-lab290>,
  "Qed의 불투명성": <vfa-Decide-lab291>,
  "reflect와 sumbool의 장단점": <vfa-Decide-lab293>,
)

#let parts = (
  // Decide
  "Decide 1": linked(1)[```coq
Set Warnings "-notation-overridden,-parsing,-deprecated-hint-without-locality".
From VFA Require Import Perm.
```],
  // reflect로 결정 절차 특성화하기
  "reflect로 결정 절차 특성화하기 1": [
- `a<b`(`lt` `a` `b`의 표기법) 같은 명제(`Prop`)
- `a<?b`(`ltb` `a` `b`의 표기법) 같은 불리언(`bool`)
],
  "reflect로 결정 절차 특성화하기 2": linked(2)[```coq
Check Nat.lt. (* : nat -> nat -> Prop *)
Check Nat.ltb. (* : nat -> nat -> bool *)
```],
  "reflect로 결정 절차 특성화하기 3": [
#link(<vfa-Perm>)[Perm] 장에서는 (x \<? y)에 대해 경우 분석을 하면서 (x\<y) 꼴의 가설을 (선 위에) 넣어 주는 `bdestruct`라는 택틱을 정의했습니다. 이 택틱은 `reflect` 타입과 `ltb_reflect` 정리를 이용해 만들어져 있습니다.
],
  "reflect로 결정 절차 특성화하기 4": linked(3)[```coq
Print reflect.
(* Inductive reflect (P : Prop) : bool -> Set :=
    | ReflectT : P -> reflect P true
    | ReflectF : ~ P -> reflect P false  *)

Check ltb_reflect. (* : forall x y, reflect (x<y) (x <? y) *)
```],
  "reflect로 결정 절차 특성화하기 5": [
이 타입의 이름 `reflect`는 논리학의 기법인 _계산적 리플렉션_(computational reflection)에서 따온 것입니다. 논리식이나 명제, 또는 술어를 하나 골라, 이 식을 논리 안의 "객체 값"으로 나타내는 구문적 임베딩을 설계합니다. 즉, 식을 다시 논리 안으로 _되비추는_(reflect) 것입니다. 그다음에는 이 구문적 객체 값을 조작하는, 논리 안에서 표현할 수 있는 계산을 설계할 수 있습니다. 마지막으로, 이 계산이 하는 변환이 논리에서의 유도(또는 동치)와 동치임을 증명합니다.
],
  "reflect로 결정 절차 특성화하기 6": [
Coq에서는 리플렉션을 하기가 쉽습니다. 귀납적 구성 계산법(Calculus of Inductive Constructions, CiC)에는 구문 트리를 쉽게 인코딩할 수 있는 귀납적 데이터 타입이 있기 때문입니다. 예를 들어 `and`, `or` 같은 명제 연산자 몇 가지를 골라 이를 인코딩하는 `Inductive` 타입을 만들고, 불리언 충족 가능성을 위한 계산적 추론 시스템을 구축할 수도 있습니다.
],
  "reflect로 결정 절차 특성화하기 7": [
이제 `reflect`가 `lt`와 `ltb` 사이의 정합성을 어떻게 표현하는지 살펴봅시다. 타입이 `reflect` `(3<7)` `(3<?7)`인 값 `v`가 있다고 합시다. `v`는 무엇일까요? 다음 둘 중 하나입니다.
],
  "reflect로 결정 절차 특성화하기 8": [
- ReflectT `P` (3\<?7)이거나(여기서 `P`는 `3<7`의 증명이고 `3<?7`은 `true`입니다),
- ReflectF `Q` (3\<?7)입니다(여기서 `Q`는 `~(3<7)`의 증명이고 `3<?7`은 `false`입니다).
],
  "reflect로 결정 절차 특성화하기 9": [
`3,7`의 경우에는 `ReflectT`를 쓰는 것이 현명합니다. (3\<?7)은 `ReflectF`가 요구하는 `false`와 맞아떨어질 수 없기 때문입니다.
],
  "reflect로 결정 절차 특성화하기 10": linked(4)[```coq
Goal (3<?7 = true). Proof. reflexivity. Qed.
```],
  "reflect로 결정 절차 특성화하기 11": [
따라서 `v`는 어떤 `Q`에 대해서도 `ReflectF` `Q` `(3<?7)`일 수 없습니다. 그렇게 되면 타입 검사를 통과하지 못하기 때문입니다. 그렇다면 다음 질문은 이것입니다. `reflect` `(3<7)` `(3<?7)` 타입의 값이 반드시 존재할까요? 답은 '그렇다'이며, 그것이 바로 `ltb_reflect` 정리입니다. 위에서 본 `Check` `ltb_reflect`의 결과는 임의의 `x,y`에 대해 타입이 정확히 `reflect` `(x<y)(x<?y)`인 값 (ltb\_reflect x y)가 실제로 존재한다는 뜻입니다. 그러니 그 값을 직접 들여다봅시다! 즉, "경우 1"과 "경우 2"에서 `H`, `P`, `Q`가 각각 무엇과 같은지 살펴봅시다.
],
  "three_less_seven_1": linked(5)[```coq
Theorem three_less_seven_1: 3<7.
Proof.
assert (H := ltb_reflect 3 7).
remember (3<?7) as b.
destruct H as [P|Q] eqn:?.
× (* 경우 1: H = ReflectT (3<7) P *)
apply P.
× (* 경우 2: H = ReflectF (3<7) Q *)
compute in Heqb.
inversion Heqb.
Qed.
```],
  "reflect로 결정 절차 특성화하기 12": [
다음은 `destruct` 대신 `inversion`을 사용하는 또 다른 증명입니다. `3<?7`이 `false`와 맞지 않으므로 `ReflectF` 경우는 `inversion`에 의해 자동으로 제거됩니다.
],
  "three_less_seven_2": linked(6)[```coq
Theorem three_less_seven_2: 3<7.
Proof.
assert (H := ltb_reflect 3 7).
inversion H as [P|Q].
apply P.
Qed.
```],
  "reflect로 결정 절차 특성화하기 13": [
귀납적 데이터 타입 `reflect`는 _결정 절차_(X에서 `bool`로 가는 함수)와 술어(X에서 `Prop`으로 가는 함수)를 연관 짓는 방법입니다. 함수형 프로그램을 검증할 때 `reflect`가 편리한 점은 `destruct` `(ltb_reflect` `a` `b)`를 할 수 있다는 것인데, 이것이 (프로그램 안의) `a<?b`를 (증명 안의) `a<b`와 연관 지어 줍니다. `bdestruct` 택틱이 바로 이렇게 동작합니다. `Perm.v`로 돌아가서 이 택틱이 택틱 정의 언어 `Ltac`으로 어떻게 구현되어 있는지 살펴봐도 좋습니다.
],
  // sumbool로 결정 절차 특성화하기
  "sumbool로 결정 절차 특성화하기 1": linked(7)[```coq
Module ScratchPad.
```],
  "sumbool로 결정 절차 특성화하기 2": [
결정 절차를 특성화하는 또 다른 방법으로, Coq에서 널리 쓰이는 것은 귀납 타입 `sumbool`을 이용하는 것입니다.
],
  "sumbool로 결정 절차 특성화하기 3": [
`Q`가 명제, 즉 `Q:` `Prop`이라고 합시다. `Q` 또는 `¬Q`의 증명을 계산하는 알고리즘이 있으면 `Q`가 _결정 가능하다_고 말합니다. 더 일반적으로, `P`가 술어(어떤 타입 `T`에서 `Prop`으로 가는 함수)일 때 `∀` `x:T,` `decidable(P)`가 성립하면 `P`가 결정 가능하다고 말합니다.
],
  "sumbool로 결정 절차 특성화하기 4": [
Coq에서는 이 개념을 귀납적 데이터 타입으로 표현합니다.
],
  "sumbool": linked(8)[```coq
Inductive sumbool (A B : Prop) : Set :=
 | left : A → sumbool A B
 | right : B → sumbool A B.
```],
  "t₁": linked(9)[```coq
Definition t₁ := sumbool (3<7) (3>2).
Lemma less37: 3<7. Proof. lia. Qed.
Lemma greater23: 3>2. Proof. lia. Qed.

Definition v1a: t₁ := left (3<7) (3>2) less37.
Definition v1b: t₁ := right (3<7) (3>2) greater23.
```],
  "t₂": linked(10)[```coq
Definition t₂ := sumbool (3<7) (2>3).
Definition v2a: t₂ := left (3<7) (2>3) less37.
```],
  "sumbool로 결정 절차 특성화하기 5": [
`sumbool`은 Coq 표준 라이브러리에 있으며, 거기에는 이를 위한 `Notation`도 있습니다. 식 `{A}+{B}` 는 `sumbool` `A` `B`를 뜻합니다.
],
  "sumbool로 결정 절차 특성화하기 6": linked(11)[```coq
Notation "{ A } + { B }" := (sumbool A B) : type_scope.
```],
  "sumbool로 결정 절차 특성화하기 7": [
`sumbool`은 명제와 그 부정에 대해 아주 흔히 쓰입니다. 예를 들면 다음과 같습니다.
],
  "t₄": linked(12)[```coq
Definition t₄ := ∀ a b, {a<b}+{~(a<b)}.
```],
  "sumbool로 결정 절차 특성화하기 8": [
식 `∀` `a` `b,` `{a<b}+{~(a<b)}`는 임의의 자연수 `a`와 `b`에 대해 `a<b`이거나 `a≥b`라는 뜻입니다. 하지만 이것은 그 _이상_입니다! `sumbool`은 두 생성자 `left`와 `right`를 가진 귀납 타입이므로, `{3<7}+{~(3<7)}`이 주어지면 그것에 대해 패턴 매칭을 해서 어느 쪽이 참인지 _구성적으로_ 알아낼 수 있습니다.
],
  "v₃": linked(13)[```coq
Definition v₃: {3<7}+{~(3<7)} := left _ _ less37.

Definition is_3_less_7:  bool :=
 match v₃ with
 | left _ _ _ ⇒ true
 | right _ _ _ ⇒ false
 end.

Eval compute in is_3_less_7. (* = true : bool *)

Print t₄. (* = forall a b : nat, {a < b} + {~ a < b} *)
```],
  "sumbool로 결정 절차 특성화하기 9": [
타입이 `t₄`인 값 `lt_dec`이 존재한다고 해 봅시다. 그것은 자연수에 대한 미만 함수의 _결정 절차_가 될 것입니다. 임의의 자연수 `a`와 `b`에 대해 `lt_dec` `a` `b`를 계산할 수 있고, 그 결과는 (`a<b`가 증명 가능하면) `left` `...` 꼴이거나 (`~(a<b)`가 증명 가능하면) `right` `...` 꼴일 것입니다.
],
  "sumbool로 결정 절차 특성화하기 10": [
그럼 `lt_dec`을 실제로 구현해 봅시다. `a`가 `b`보다 작은지를 불리언으로 계산하는 함수 `ltb:` `nat` `→` `nat` `→` `bool`을 바탕으로 만들 수 있습니다. 이 불리언 함수가 명제 `a<b`와 관련되어 있다는 정리는 이미 있습니다. 그 정리가 바로 `ltb_reflect`입니다.
],
  "sumbool로 결정 절차 특성화하기 11": linked(14)[```coq
Check ltb_reflect. (* : forall x y, reflect (x<y) (x<?y) *)
```],
  "sumbool로 결정 절차 특성화하기 12": [
`ltb_reflect`를 사용해 `lt_dec`을 정의하는 것은 그리 어렵지 않습니다.
],
  "lt_dec": linked(15)[```coq
Definition lt_dec (a: nat) (b: nat) : {a<b}+{~(a<b)} :=
match ltb_reflect a b with
| ReflectT _ P ⇒ left (a < b) (¬ a < b) P
| ReflectF _ Q ⇒ right (a < b) (¬ a < b) Q
end.
```],
  "sumbool로 결정 절차 특성화하기 13": [
`lt_dec`을 정의하는 또 다른 동치인 방법은 택틱으로 정의하는 것입니다.
],
  "lt_dec'": linked(16)[```coq
Definition lt_dec' (a: nat) (b: nat) : {a<b}+{~(a<b)}.
  destruct (ltb_reflect a b) as [P|Q]. left. apply P. right. apply Q.
Defined.

Print lt_dec.
Print lt_dec'.

Theorem lt_dec_equivalent: ∀ a b, lt_dec a b = lt_dec' a b.
Proof.
intros.
unfold lt_dec, lt_dec'.
reflexivity.
Qed.
```],
  "sumbool로 결정 절차 특성화하기 14": [
주의: 이렇게 정의한 `lt_dec`은 Coq 표준 라이브러리에 있는 정의만큼 좋지 않습니다. 완전히 계산 가능하지 않기 때문입니다. 아래의 논의를 참고하세요.
],
  "sumbool로 결정 절차 특성화하기 15": linked(17)[```coq
End ScratchPad.
```],
  "sumbool로 결정 절차 특성화하기 16": [
=== Coq 표준 라이브러리의 `sumbool` <vfa-Decide-lab288>
],
  "sumbool로 결정 절차 특성화하기 17": linked(18)[```coq
Module ScratchPad2.
Locate sumbool. (* Coq.Init.Specif.sumbool *)
Print sumbool.
```],
  "sumbool로 결정 절차 특성화하기 18": [
`Print` `sumbool`의 출력을 보면 `left`와 `right`의 처음 두 인자가 암묵적 인자임을 알 수 있습니다. 따라서 이들은 다음과 같이 사용합니다(`left`에는 명시적 인자 `P` 하나만 있다는 점에 유의하세요.
],
  "le_dec": linked(19)[```coq
Definition lt_dec (a: nat) (b: nat) : {a<b}+{~(a<b)} :=
match ltb_reflect a b with
| ReflectT _ P ⇒ left P
| ReflectF _ Q ⇒ right Q
end.

Definition le_dec (a: nat) (b: nat) : {a≤b}+{~(a≤b)} :=
match leb_reflect a b with
| ReflectT _ P ⇒ left P
| ReflectF _ Q ⇒ right Q
end.
```],
  "sumbool로 결정 절차 특성화하기 19": [
이제 `ltb`는 전혀 언급하지 않고, 삽입 정렬 구현에서 `le_dec`을 직접 사용해 봅시다.
],
  "insert": linked(20)[```coq
Fixpoint insert (x:nat) (l: list nat) := 
  match l with
  | nil ⇒ x::nil
  | h::t ⇒ if le_dec x h then x::h::t else h :: insert x t
 end.

Fixpoint sort (l: list nat) : list nat :=
  match l with
  | nil ⇒ nil
  | h::t ⇒ insert h (sort t)
end.

Inductive sorted: list nat → Prop := 
| sorted_nil:
    sorted nil
| sorted_1: ∀ x,
    sorted (x::nil)
| sorted_cons: ∀ x y l,
   x ≤ y → sorted (y::l) → sorted (x::y::l).
```],
  "연습문제 insert_sorted_le_dec": body => [
==== 연습문제: 별 2개, 표준 (insert\_sorted\_le\_dec) <vfa-Decide-lab289>

#body
],
  "insert_sorted": linked(21)[```coq
Lemma insert_sorted:
  ∀ a l, sorted l → sorted (insert a l).
Proof.
  intros a l H.
  induction H.
  - constructor.
  - unfold insert.
    destruct (le_dec a x) as [ Hle | Hgt].
```],
  "sumbool로 결정 절차 특성화하기 20": [
이제 증명 상태를 보세요. 첫 번째 하위 목표에서는 선 위에 `Hle:` `a` `≤` `x`가 있습니다. 두 번째 하위 목표에는 `Hgt:` `¬` `(a` `<` `x)`가 있습니다. 이것들은 `destruct` `(le_dec` `a` `x)`가 자동으로 넣어 준 것입니다. 이제 나머지 증명은 `Sort.v`에서 했던 것처럼 진행하면 됩니다. 다만 `bdestruct` `(_` `<=?` `_)` 대신 `destruct` `(le_dec` `_` `_)`를 사용합니다.
],
  "sumbool로 결정 절차 특성화하기 21": ```coq
(* 여기를 채우세요 *) Admitted.
☐
```,
  // 결정 가능성과 계산 가능성
  "결정 가능성과 계산 가능성 1": [
고전 논리에는 공리 `∀` `P,` `P` `∨` `¬P`가 있습니다. 이 공리는 Coq의 핵심, 즉 아무것도 덧붙이지 않은 귀납적 구성 계산법에서는 증명할 수 없습니다. 하지만 그 부정 역시 증명할 수 없습니다. 이 공리를 Coq에 추가해도 시스템은 여전히 일관됩니다(즉, `False`를 증명할 방법이 없습니다).
],
  "결정 가능성과 계산 가능성 2": [
하지만 `P` `∨` `¬P`는 `{P}+{~P}` , 즉 `sumbool` `P` `(~P)`보다 약한 진술입니다. `{P}+{~P}` 로부터는 `left` `(x:P)`와 `right(y:` `¬P)` 중 어느 쪽인지를 실제로 _계산_하거나 `compute`할 수 있습니다. 반면 `P` `∨` `¬P`로부터는 `P`가 참인지 `compute`할 수 없습니다. 물론 증명 안에서는 그것을 `destruct`할 수 있지만, 계산 안에서는 그럴 수 없습니다.
],
  "결정 가능성과 계산 가능성 3": [
대부분의 경우에는 Coq에 공리 `P` `∨` `¬P`를 추가할 필요가 없습니다. 구체적인 술어에 대해서는 `P` `∨` `¬P`를 정리로 증명하는 구체적인 방법이 있기 때문입니다. 예를 들어 자연수에 대한 미만 관계는 결정 가능하며, (공리가 아닌 정리로서) `ltb_reflect`나 `lt_dec`이 존재한다는 사실이 이를 보여 줍니다.
],
  "결정 가능성과 계산 가능성 4": [
게다가 이 "책"에서 우리가 관심을 두는 것은 _알고리즘_입니다. 공리 `P` `∨` `¬P`는 P가 참인지 계산하는 알고리즘을 주지 않습니다. 위의 `insert` 정의에서 보았듯이, `lt_dec`은 `3<7`이거나 `~(3<7)`이라는 정리로 쓸 수 있을 뿐만 아니라 `3<7`인지를 계산하는 함수로도 쓸 수 있습니다. Coq에서는 공리로 계산할 수 없습니다! 직접 해 봅시다.
],
  "lt_dec_axiom_1": linked(22)[```coq
Axiom lt_dec_axiom_1:  ∀ i j: nat, i<j ∨ ~(i<j).
```],
  "max": ```coq
(* 주석을 풀고 시도해 보세요:
Definition max (i j: nat) : nat :=
   if lt_dec_axiom_1 i j then j else i.
*)
```,
  "결정 가능성과 계산 가능성 5": [
이것은 동작하지 않습니다. `if` 문에는 생성자가 정확히 두 개인 `Inductive` 데이터 타입이 필요한데, `lt_dec_axiom_1` `i` `j`의 타입은 `i<j` `∨` `~(i<j)`이고 이것은 Inductive가 아니기 때문입니다. 그럼 다른 공리를 시도해 봅시다.
],
  "lt_dec_axiom_2": linked(23)[```coq
Axiom lt_dec_axiom_2:  ∀ i j: nat, {i<j} + {~(i<j)}.

Definition max_with_axiom (i j: nat) : nat :=
   if lt_dec_axiom_2 i j then j else i.
```],
  "결정 가능성과 계산 가능성 6": [
이것은 타입 검사를 통과합니다. `lt_dec_axiom_2` `i` `j`는 타입 `sumbool` `(i<j)` `(~(i<j))`( `{i<j}` `+` `{~(i<j)}` 로도 씁니다)에 속하고, 이 타입에는 생성자가 정말로 두 개 있기 때문입니다.
],
  "결정 가능성과 계산 가능성 7": linked(24)[```coq
Eval compute in max_with_axiom 3 7.
  (*  = if lt_dec_axiom_2 3 7 then 7 else 3
     : nat *)
```],
  "결정 가능성과 계산 가능성 8": [
이 `compute`는 별로 계산을 해 주지 않았습니다! `unfold`를 써서 평가해 봅시다.
],
  "prove_with_max_axiom": linked(25)[```coq
Lemma prove_with_max_axiom:   max_with_axiom 3 7 = 7.
Proof.
unfold max_with_axiom.
try reflexivity. (* 아무것도 하지 않습니다. reflexivity는 실패합니다 *)
(* 이 줄의 주석을 풀고 시도해 보세요:
   unfold lt_dec_axiom_2.
*)
destruct (lt_dec_axiom_2 3 7).
reflexivity.
contradiction n. lia.
Qed.
```],
  "결정 가능성과 계산 가능성 9": [
Coq에 공리(Axiom)를 추가하는 것은 위험합니다. 일관되지 않은 공리를 추가하면 `False`를 증명할 수 있게 됩니다. 그러면 많은 것을 손쉽게 증명할 수 있어 편리하긴 하지만, 건전하지 않으므로 그 증명들은 쓸모가 없습니다.
],
  "결정 가능성과 계산 가능성 10": linked(26)[```coq
End ScratchPad2.
```],
  "결정 가능성과 계산 가능성 11": [
== `Qed`의 불투명성 <vfa-Decide-lab291>
],
  "compute_with_lt_dec": linked(27)[```coq
Lemma compute_with_lt_dec:  (if ScratchPad2.lt_dec 3 7 then 7 else 3) = 7.
Proof.
compute.
(* 이 줄의 주석을 풀고 시도해 보세요:
   unfold ltb_reflect.
*)
Abort.
```],
  "결정 가능성과 계산 가능성 12": [
안타깝게도 `ltb_reflect`는 공리 없이 증명되었지만 _불투명한 정리_(`Defined` 대신 `Qed`로 증명됨)이며, 불투명한 정리로는 계산을 할 수 없습니다. 그뿐 아니라 이 정리는 `iff_sym`, `Nat.ltb_lt` 같은 다른 불투명한 정리를 써서 증명되어 있습니다. `ltb_reflect`로 만든 `lt_dec` 구현으로 계산을 하고 싶다면, `Qed`는 어디에서도 쓰지 않고 `Defined`만 써서 `ltb_reflect`를 다시 만들어야 할 것입니다.
],
  "결정 가능성과 계산 가능성 13": [
그 대신 Coq 표준 라이브러리에 있는 `lt_dec`을 사용해 봅시다. 이것은 불투명한(`Qed`) 정리를 전혀 쓰지 않도록 _실제로_ 신중하게 만들어져 있습니다.
],
  "compute_with_StdLib_lt_dec": linked(28)[```coq
Lemma compute_with_StdLib_lt_dec:  (if lt_dec 3 7 then 7 else 3) = 7.
Proof.
compute.
reflexivity.
Qed.
```],
  "결정 가능성과 계산 가능성 14": [
Coq 표준 라이브러리에는 결정 가능성 정리가 많이 있습니다. 다음 `Search` 명령을 실행하면 이들을 살펴볼 수 있습니다. 여기 보이는 결과는 (위의 `Import` 명령으로) 현재 임포트된 라이브러리 일부에 대한 것일 뿐이며, 그 밖에도 훨씬 더 많이 있습니다.
],
  "결정 가능성과 계산 가능성 15": linked(29)[```coq
Search ({_}+{¬_}).
(*
reflect_dec: forall (P : Prop) (b : bool), reflect P b -> {P} + {~ P}
lt_dec: forall n m : nat, {n < m} + {~ n < m}
list_eq_dec:
  forall A : Type,
  (forall x y : A, {x = y} + {x <> y}) ->
  forall l l' : list A, {l = l'} + {l <> l'}
le_dec: forall n m : nat, {n <= m} + {~ n <= m}
in_dec:
  forall A : Type,
  (forall x y : A, {x = y} + {x <> y}) ->
  forall (a : A) (l : list A), {In a l} + {~ In a l}
gt_dec: forall n m : nat, {n > m} + {~ n > m}
ge_dec: forall n m : nat, {n >= m} + {~ n >= m}
eq_nat_decide: forall n m : nat, {eq_nat n m} + {~ eq_nat n m}
eq_nat_dec: forall n m : nat, {n = m} + {n <> m}
bool_dec: forall b1 b2 : bool, {b1 = b2} + {b1 <> b2}
Zodd_dec: forall n : Z, {Zodd n} + {~ Zodd n}
Zeven_dec: forall n : Z, {Zeven n} + {~ Zeven n}
Z_zerop: forall x : Z, {x = 0Z}
Z_lt_dec: forall x y : Z, {(x < y)Z}
Z_le_dec: forall x y : Z, {(x <= y)Z}
Z_gt_dec: forall x y : Z, {(x > y)Z}
Z_ge_dec: forall x y : Z, {(x >= y)Z}
*)
```],
  "결정 가능성과 계산 가능성 16": [
`list_eq_dec`의 타입은 살펴볼 만합니다. 원소 타입 `A`에 대한 결정 가능한 동등성이 있으면, `list_eq_dec`이 타입 `list` `A`에 대한 결정 가능한 동등성을 계산해 준다는 뜻입니다. 직접 해 보세요.
],
  "list_nat_eq_dec": linked(30)[```coq
Definition list_nat_eq_dec: 
    (∀ al bl : list nat, {al=bl}+{al≠bl}) :=
  list_eq_dec eq_nat_dec.

Eval compute in if list_nat_eq_dec [1;3;4] [1;4;3] then true else false.
 (* = false : bool *)

Eval compute in if list_nat_eq_dec [1;3;4] [1;3;4] then true else false.
 (* = true : bool *)
```],
  "연습문제 list_nat_in": body => [
=== 연습문제: 별 2개, 표준 (list\_nat\_in) <vfa-Decide-lab292>

#body
],
  "list_nat_in": linked(31)[```coq
Definition list_nat_in: ∀ (i: nat) (al: list nat), {In i al}+{¬ In i al}
 (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Example in_4_pi:  (if list_nat_in 4  [3;1;4;1;5;9;2;6] then true else false) = true.
Proof.
simpl.
(* reflexivity. *)
(* 여기를 채우세요 *) Admitted.
☐
```],
  "결정 가능성과 계산 가능성 17": [
일반적으로 `list_eq_dec`과 `in_dec`을 넘어서, Coq의 증명으로서의 프로그램(programs-as-proof) 언어를 사용하면 프로그래밍 가능한 결정 가능성 계산법 전체를 구성할 수 있습니다. 하지만 그게 좋은 생각일까요? 계속 읽어 보세요!
],
  "결정 가능성과 계산 가능성 18": [
== `reflect`와 `sumbool`의 장단점 <vfa-Decide-lab293>
],
  "결정 가능성과 계산 가능성 19": [
지금까지 Coq에서 결정 절차를 프로그래밍하는 두 가지 방법을 보였습니다. 하나는 `reflect`를 쓰는 방법이고, 다른 하나는 `{_}+{~_}`, 즉 `sumbool`을 쓰는 방법입니다.
],
  "결정 가능성과 계산 가능성 20": [
- `sumbool`을 쓰면 _두_ 가지를 정의합니다. 하나는 `lt:` `nat` `→` `nat` `→` `Prop` 같은 `Prop` 위의 연산자이고, 다른 하나는 `lt_dec:` `∀` `i` `j,` `{lt` `i` `j}+{~` `lt` `i` `j}` 같은 `sumbool`로 된 결정 가능성 "정리"입니다. "정리"에 따옴표를 친 것은 이것이 _단지_ 정리인 것만이 아니라 (불투명하지 않은) 계산 가능한 함수이기도 하기 때문입니다.
- `reflect`를 쓰면 _세_ 가지를 정의합니다. `Prop` 위의 연산자, (`ltb:` `nat` `→` `nat` `→` `bool` 같은) `bool` 위의 연산자, 그리고 이 둘을 연관 짓는 (`ltb_reflect` 같은) 정리입니다.
],
  "결정 가능성과 계산 가능성 21": [
세 가지를 정의하는 것은 두 가지를 정의하는 것보다 일이 많아 보입니다. 하지만 오히려 더 쉽고 효율적일 수 있습니다. `bool`로 프로그래밍하면 함수의 구현 방식을 더 잘 제어할 수 있고, 의존 타입을 까다롭게 써야 하는 경우가 줄어들며, 불투명한 정리 때문에 곤란을 겪는 일도 줄어듭니다.
],
  "결정 가능성과 계산 가능성 22": [
하지만 Coq 프로그래머들 사이에서는 `sumbool`이 더 널리 쓰이는 것 같고, Coq 표준 라이브러리에서도 더 잘 지원되는 것 같습니다. 그러니 여러분도 마주칠 일이 있을 테고, 그것이 무엇을 하는지 이해해 둘 가치가 있습니다. 두 방법 모두 증명을 곁들여 프로그래밍하는 합리적인 방법입니다.
],
  "결정 가능성과 계산 가능성 23": ```coq
(* 2026-08-24 09:43 *)
```,
)

#decide(..side(ids, parts))

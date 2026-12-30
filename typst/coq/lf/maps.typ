// Maps: 전체 맵과 부분 맵: 이 판의 몫. 본문은 /common/lf/maps.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/lf/maps.typ": maps
#show: chapter
#let linked = link-table(read("maps.links.tsv"))

#let ids = (
  "Maps": <lf-Maps>,
  "표준 라이브러리": <lf-Maps-lab311>,
  "식별자": <lf-Maps-lab312>,
  "전체 맵": <lf-Maps-lab313>,
  "부분 맵": <lf-Maps-lab320>,
  "Lists": <lf-Lists>,
)

#let parts = (
  // Maps
  "Maps 1": [
맵은 또한 앞 장들에서 본 개념들을 활용해 보기에 좋은 사례이기도 합니다. 고차 함수(higher-order function)로 자료 구조를 만드는 방법(`Basics`와 `Poly`에서 다룸)과 리플렉션(reflection)을 이용해 증명을 간결하게 만드는 방법(`IndProp`에서 다룸)이 그렇습니다.
],
  // 표준 라이브러리
  "표준 라이브러리 1": [
지금까지 본 장들과 달리, 이 장은 바로 앞 장을(그리고 추이적으로 그 이전의 모든 장을) `Require` `Import` 하지 않습니다. 대신 이 장부터는 필요한 정의와 정리를 Rocq의 표준 라이브러리(standard library)에서 직접 가져옵니다. 그래도 큰 차이는 느끼지 못할 것입니다. 우리가 만든 정의와 정리 가운데 표준 라이브러리와 겹치는 것은 모두 표준 라이브러리에 있는 대응물과 이름을 똑같이 붙이도록 신경 써 왔기 때문입니다.
],
  "표준 라이브러리 2": linked(1)[```coq
From Stdlib Require Import Arith.
From Stdlib Require Import Bool.
From Stdlib Require Export Strings.String.
From Stdlib Require Import FunctionalExtensionality.
From Stdlib Require Import List.
Import ListNotations.
```],
  "표준 라이브러리 3": [
표준 라이브러리의 문서는 #link("https://rocq-prover.org/doc/V9.0.0/stdlib/index.html")에서 볼 수 있습니다.
],
  "표준 라이브러리 4": [
`Search` 명령은 특정 타입의 대상이 등장하는 정리를 찾을 때 유용합니다. 사용법이 기억나지 않으면 #link(<lf-Lists>)[Lists]를 다시 참고하세요.
],
  "표준 라이브러리 5": [
어떤 표기법(notation)이 어떻게, 또 어디에 정의되어 있는지 알고 싶을 때는 `Locate` 명령이 유용합니다. 예를 들어, 표준 라이브러리에서 자연수 덧셈 연산은 어디에 정의되어 있을까요?
],
  "표준 라이브러리 6": ```coq
Locate "+".
```,
  "표준 라이브러리 7": [
(`+` 표기법은 여러 곳에 쓰이지만, 자연수에 대한 것은 하나뿐입니다.)
],
  "표준 라이브러리 8": ```coq
Print Init.Nat.add.
```,
  "표준 라이브러리 9": [
`Locate`의 다른 쓰임새는 #link(<lf-Imp>)[Imp] 장에서 더 보게 됩니다.
],
  // 식별자
  "식별자 1": [
맵을 정의하려면 먼저 맵을 색인하는 데 쓸 키(key)의 타입이 필요합니다. `Lists.v`에서는 비슷한 목적으로 새로운 타입 `id`를 도입했지만, 여기서부터 _Software Foundations_의 끝까지는 Rocq 표준 라이브러리의 `string` 타입을 사용합니다.
],
  "식별자 2": [
문자열을 비교할 때는 표준 라이브러리의 `String` 모듈에 있는 함수 `eqb_refl`을 사용합니다.
],
  "식별자 3": linked(2)[```coq
Check String.eqb_refl :
  ∀ x : string, (x =? x)%string = true.
```],
  "식별자 4": linked(3)[```coq
Check String.eqb_eq :
  ∀ n m : string, (n =? m)%string = true ↔ n = m.
Check String.eqb_neq :
  ∀ n m : string, (n =? m)%string = false ↔ n ≠ m.
Check String.eqb_spec :
  ∀ x y : string, reflect (x = y) (String.eqb x y).
```],
  // 전체 맵
  "total_map": linked(4)[```coq
Definition total_map (A : Type) := string → A.
```],
  "t_empty": linked(5)[```coq
Definition t_empty {A : Type} (v : A) : total_map A :=
  (fun _ ⇒ v).
```],
  "t_update": linked(6)[```coq
Definition t_update {A : Type} (m : total_map A)
                    (x : string) (v : A) :=
  fun x' ⇒ if String.eqb x x' then v else m x'.
```],
  "examplemap": linked(7)[```coq
Definition examplemap :=
  t_update (t_update (t_empty false) "foo" true)
           "bar" true.
```],
  "example_empty": linked(8)[```coq
Notation "'__' '!->' v" := (t_empty v)
  (at level 100, right associativity).

Example example_empty := ( false).
```],
  "전체 맵 1": linked(9)[```coq
Notation "x '!->' v ';' m" := (t_update m x v)
                                (at level 100, v constr at level 100, right associativity).
```],
  "examplemap'": linked(10)[```coq
Definition examplemap' :=
  ( "bar" !-> true;
    "foo" !-> true;
    __    !-> false
  ).
```],
  "전체 맵 2": [
(일부 증명에는 #link(<lf-Logic>)[Logic] 장에서 다룬 함수 외연성(functional extensionality) 공리가 필요합니다.)
],
  "연습문제 t_apply_empty": body => [
=== 연습문제: 별 1개, 표준, 선택 (t\_apply\_empty) <lf-Maps-lab314>

#body
],
  "t_apply_empty": linked(11)[```coq
Lemma t_apply_empty : ∀ (A : Type) (x : string) (v : A),
  (__ !-> v) x = v.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 t_update_eq": body => [
=== 연습문제: 별 2개, 표준, 선택 (t\_update\_eq) <lf-Maps-lab315>

#body
],
  "t_update_eq": linked(12)[```coq
Lemma t_update_eq : ∀ (A : Type) (m : total_map A) x v,
  (x !-> v ; m) x = v.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 t_update_neq": body => [
=== 연습문제: 별 2개, 표준, 선택 (t\_update\_neq) <lf-Maps-lab316>

#body
],
  "t_update_neq": linked(13)[```coq
Theorem t_update_neq : ∀ (A : Type) (m : total_map A) x₁ x₂ v,
  x₁ ≠ x₂ →
  (x₁ !-> v ; m) x₂ = m x₂.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 t_update_shadow": body => [
=== 연습문제: 별 2개, 표준, 선택 (t\_update\_shadow) <lf-Maps-lab317>

#body
],
  "t_update_shadow": linked(14)[```coq
Lemma t_update_shadow : ∀ (A : Type) (m : total_map A) x v₁ v₂,
  (x !-> v₂ ; x !-> v₁ ; m) = (x !-> v₂ ; m).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 t_update_same": body => [
=== 연습문제: 별 2개, 표준 (t\_update\_same) <lf-Maps-lab318>

#body
],
  "전체 맵 3": [
`string` 타입의 값 `x₁`과 `x₂`가 주어졌을 때, `destruct` `(eqb_spec` `x₁` `x₂)` 택틱을 사용하면 `String.eqb` `x₁` `x₂`의 결과에 대한 경우 분석(case analysis)을 수행하는 동시에 `x₁`과 `x₂`의 (`=`라는 의미에서의) 동등성에 관한 가설(hypothesis)들을 만들어 낼 수 있습니다. #link(<lf-IndProp>)[IndProp] 장의 예제를 본보기로 삼아, `String.eqb_spec`을 사용해 다음 정리를 증명하세요. 이 정리는 맵을 갱신하면서 키 `x`에 그 키가 `m`에서 이미 가지고 있던 값과 같은 값을 할당하면, 결과가 `m`과 같다는 것을 말합니다.
],
  "t_update_same": linked(15)[```coq
Theorem t_update_same : ∀ (A : Type) (m : total_map A) x,
  (x !-> m x ; m) = m.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 t_update_permute": body => [
=== 연습문제: 별 3개, 표준, 특히 유용 (t\_update\_permute) <lf-Maps-lab319>

#body
],
  "t_update_permute": linked(16)[```coq
Theorem t_update_permute : ∀ (A : Type) (m : total_map A)
                                  v₁ v₂ x₁ x₂,
  x₂ ≠ x₁ →
  (x₁ !-> v₁ ; x₂ !-> v₂ ; m)
  =
  (x₂ !-> v₂ ; x₁ !-> v₁ ; m).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  // 부분 맵
  "partial_map": linked(17)[```coq
Definition partial_map (A : Type) := total_map (option A).

Definition empty {A : Type} : partial_map A :=
  t_empty None.

Definition update {A : Type} (m : partial_map A)
           (x : string) (v : A) :=
  (x !-> Some v ; m).
```],
  "부분 맵 1": linked(18)[```coq
Notation "x '⊢>' v ';' m" := (update m x v)
  (at level 0, x constr, v at level 200, right associativity).
```],
  "examplepmap": linked(19)[```coq
Notation "x '⊢>' v" := (update empty x v)
  (at level 0, x constr, v at level 200).

Definition examplepmap :=
  ("Church" ⊢> true ; "Turing" ⊢> false).
```],
  "apply_empty": linked(20)[```coq
Lemma apply_empty : ∀ (A : Type) (x : string),
  @empty A x = None.
Proof.
  intros. unfold empty. rewrite t_apply_empty.
  reflexivity.
Qed.

Lemma update_eq : ∀ (A : Type) (m : partial_map A) x v,
  (x ⊢> v ; m) x = Some v.
Proof.
  intros. unfold update. rewrite t_update_eq.
  reflexivity.
Qed.
```],
  "부분 맵 2": [
`update_eq` 보조정리는 증명에서 매우 자주 쓰입니다. 이 보조정리를 Rocq의 전역 "힌트 데이터베이스(hint database)"에 추가해 두면 `auto` 같은 증명 자동화(proof automation) 택틱이 이를 찾아 쓸 수 있습니다.
],
  "update_neq": linked(21)[```coq
#[global] Hint Resolve update_eq : core.

Theorem update_neq : ∀ (A : Type) (m : partial_map A) x₁ x₂ v,
  x₂ ≠ x₁ →
  (x₂ ⊢> v ; m) x₁ = m x₁.
Proof.
  intros A m x₁ x₂ v H.
  unfold update. rewrite t_update_neq.
  - reflexivity.
  - apply H.
Qed.

Lemma update_shadow : ∀ (A : Type) (m : partial_map A) x v₁ v₂,
  (x ⊢> v₂ ; x ⊢> v₁ ; m) = (x ⊢> v₂ ; m).
Proof.
  intros A m x v₁ v₂. unfold update. rewrite t_update_shadow.
  reflexivity.
Qed.

Theorem update_same : ∀ (A : Type) (m : partial_map A) x v,
  m x = Some v →
  (x ⊢> v ; m) = m.
Proof.
  intros A m x v H. unfold update. rewrite <- H.
  apply t_update_same.
Qed.

Theorem update_permute : ∀ (A : Type) (m : partial_map A)
                                x₁ x₂ v₁ v₂,
  x₂ ≠ x₁ →
  (x₁ ⊢> v₁ ; x₂ ⊢> v₂ ; m) = (x₂ ⊢> v₂ ; x₁ ⊢> v₁ ; m).
Proof.
  intros A m x₁ x₂ v₁ v₂. unfold update.
  apply t_update_permute.
Qed.
```],
  "includedin": linked(22)[```coq
Definition includedin {A : Type} (m m' : partial_map A) :=
  ∀ x v, m x = Some v → m' x = Some v.
```],
  "includedin_update": linked(23)[```coq
Lemma includedin_update : ∀ (A : Type) (m m' : partial_map A)
                                 (x : string) (vx : A),
  includedin m m' →
  includedin (x ⊢> vx ; m) (x ⊢> vx ; m').
Proof.
  unfold includedin.
  intros A m m' x vx H.
  intros y vy.
  destruct (eqb_spec x y) as [Hxy | Hxy].
  - rewrite Hxy.
    rewrite update_eq. rewrite update_eq. intro H₁. apply H₁.
  - rewrite update_neq.
    + rewrite update_neq.
      × apply H.
      × apply Hxy.
    + apply Hxy.
Qed.
```],
  "부분 맵 3": [
이 성질은 변수 바인딩이 있는 언어에 대해 추론할 때 꽤 유용합니다. 예를 들어 _Programming Language Foundations_에서 보게 될 단순 타입 람다 계산법(Simply Typed Lambda Calculus)이 그런 언어인데, 거기서는 주어진 스코프(scope)에서 어떤 프로그램 변수가 정의되어 있는지 추적하는 데 맵을 사용합니다.
],
  "부분 맵 4": ```coq
(* 2026-08-24 09:55 *)
```,
)

#maps(..side(ids, parts))

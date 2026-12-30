// Hprop: 힙 술어: 이 판의 몫. 본문은 /common/slf/hprop.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/slf/hprop.typ": hprop
#show: chapter
#let linked = link-table(read("hprop.links.tsv"))

#let ids = (
  "Hprop": <slf-Hprop>,
  "첫 번째 훑어보기": <slf-Hprop-lab96>,
  "메모리 상태의 기술": <slf-Hprop-lab97>,
  "힙 술어": <slf-Hprop-lab98>,
  "힙 술어의 외연성": <slf-Hprop-lab99>,
  "연산자의 기본 성질": <slf-Hprop-lab100>,
  "사후 조건: 타입, 구문, 외연성": <slf-Hprop-lab101>,
  "기본 연산자의 도입 보조정리와 역전 보조정리": <slf-Hprop-lab102>,
  "기본 성질의 증명": <slf-Hprop-lab103>,
  "존재 양화사의 추출": <slf-Hprop-lab104>,
  "분리 논리곱의 항등원": <slf-Hprop-lab105>,
  "분리 논리곱의 교환 법칙": <slf-Hprop-lab107>,
  "분리 논리곱의 결합 법칙": <slf-Hprop-lab108>,
  "분리 논리곱에서 순수 사실 추출하기": <slf-Hprop-lab111>,
  "더 자세히": <slf-Hprop-lab113>,
  "힙 술어의 다른 정의": <slf-Hprop-lab114>,
  "선택 학습 자료": <slf-Hprop-lab115>,
  "존재 양화사의 정의 더 알아보기": <slf-Hprop-lab116>,
  "외연성 공리의 공식화": <slf-Hprop-lab117>,
  "역사적 배경": <slf-Hprop-lab119>,
)

#let parts = (
  // Hprop
  "Hprop 1": linked(1)[```coq
Set Implicit Arguments.
From SLF Require Export LibSepReference.
Import ProgramSyntax.
```],
  // 첫 번째 훑어보기
  // 메모리 상태의 기술
  "메모리 상태의 기술 1": [
`heap`은 위치에서 값으로 가는 유한 맵입니다. 파일 `LibSepFmap.v`는 유한 맵의 독립적인 형식화를 제공합니다. `fmap` `A` `B` 타입의 객체는 `A` 타입의 키를 `B` 타입의 값에 바인딩하는 유한 맵을 표현합니다. 타입 `heap`은 `loc` 타입인 위치에서 `val` 타입인 프로그램 값으로 가는 맵으로 정의합니다. 내부적으로 `fmap` `A` `B`는 LF 권의 `Maps.v`에서처럼 `A` `→` `option` `B` 타입의 함수로 구현됩니다.
],
  "heap": linked(2)[```coq
Definition heap : Type := fmap loc val.
```],
  "메모리 상태의 기술 2": [
파일 `LibSepReference`는 `LibSepFmap`의 약칭으로 모듈 이름 `Fmap`을 도입합니다. 유한 맵과 관련된 핵심 연산은 다음과 같습니다.
],
  "메모리 상태의 기술 3": linked(3)[```coq
Notation "h₁ \u h₂" := (Fmap.union h₁ h₂) (at level 37, right associativity).
```],
  // 힙 술어
  "hprop": linked(4)[```coq
Definition hprop := heap → Prop.
```],
  "힙 술어 1": [
`H`는 힙 술어를 나타내는 변수로 씁니다.
],
  "힙 술어 2": linked(5)[```coq
Implicit Type H : hprop.
```],
  "hempty": linked(6)[```coq
Definition hempty : hprop :=
  fun (h:heap) ⇒ (h = Fmap.empty).

Notation "\[]" := (hempty) (at level 0).
```],
  "hpure": linked(7)[```coq
Definition hpure (P:Prop) : hprop :=
  fun (h:heap) ⇒ (h = Fmap.empty) ∧ P.

Notation "\[ P ]" := (hpure P) (at level 0, format "\[ P ]").
```],
  "hsingle": linked(8)[```coq
Definition hsingle (p:loc) (v:val) : hprop :=
  fun (h:heap) ⇒ (h = Fmap.single p v).

Notation "p '~~>' v" := (hsingle p v) (at level 32).
```],
  "hstar": linked(9)[```coq
Definition hstar (H₁ H₂ : hprop) : hprop :=
  fun (h:heap) ⇒ ∃ h₁ h₂, H₁ h₁
                             ∧ H₂ h₂
                             ∧ Fmap.disjoint h₁ h₂
                             ∧ h = h₁ \u h₂.

Notation "H₁ '\*' H₂" := (hstar H₁ H₂) (at level 41, right associativity).
```],
  "hexists": linked(10)[```coq
Definition hexists (A:Type) (J:A→hprop) : hprop :=
  fun (h:heap) ⇒ ∃ x, J x h.

Notation "'\exists' x₁ .. xn , H" :=
  (hexists (fun x₁ ⇒ .. (hexists (fun xn ⇒ H)) ..))
  (at level 39, x₁ binder, H at level 50, right associativity,
   format "'[' '\exists' '/ '  x₁  ..  xn , '/ '  H ']'").
```],
  "힙 술어 3": [
위의 모든 정의는 적절한 도입 보조정리와 제거 보조정리를 확립한 뒤 결국 `Opaque`로 만들어지며, 그러면 이를테면 `unfold` `hstar`를 더는 실행할 수 없게 됩니다. 불투명성은 증명이 정의의 세부 사항에 의존하지 않도록 보장하는 데 필수적입니다.
],
  // 힙 술어의 외연성
  "hstar_assoc_statement": linked(11)[```coq
Parameter hstar_assoc_statement : ∀ H₁ H₂ H₃,
  ((H₁ \* H₂) \* H₃) = (H₁ \* (H₂ \* H₃)).
```],
  "힙 술어의 외연성 1": [
외연성의 특수한 형태인 이 추론 원리는 Rocq에서 기본으로 제공되지 않습니다. 하지만 "술어 외연성(predicate extensionality)"이라는 표준 공리로 Rocq의 논리를 확장하면 이 원리를 안전하게 가정할 수 있습니다.
],
  "predicate_extensionality": linked(12)[```coq
Axiom predicate_extensionality : ∀ (A:Type) (P Q:A→Prop),
  (∀ x, P x ↔ Q x) →
  P = Q.
```],
  "hprop_eq": linked(13)[```coq
Lemma hprop_eq : ∀ (H₁ H₂:hprop),
  (∀ (h:heap), H₁ h ↔ H₂ h) →
  H₁ = H₂.
Proof using. apply predicate_extensionality. Qed.
```],
  // 연산자의 기본 성질
  "연산자의 기본 성질 1": [
외연성을 활용하면 분리 논리 연산자의 다음 성질들을 확립할 수 있습니다(이 성질들은 이 장의 뒷부분에서 증명합니다).
],
  "hstar_assoc": linked(14)[```coq
Parameter hstar_assoc : ∀ H₁ H₂ H₃,
  (H₁ \* H₂) \* H₃ = H₁ \* (H₂ \* H₃).
```],
  "hstar_comm": linked(15)[```coq
Parameter hstar_comm : ∀ H₁ H₂,
   H₁ \* H₂ = H₂ \* H₁.
```],
  "hstar_hempty_l": linked(16)[```coq
Parameter hstar_hempty_l : ∀ H,
  \[] \* H = H.
```],
  "hstar_hexists": linked(17)[```coq
Parameter hstar_hexists : ∀ A (J:A→hprop) H,
  (\∃ x, J x) \* H = \∃ x, (J x \* H).
```],
  "hstar_hpure_l": linked(18)[```coq
Parameter hstar_hpure_l : ∀ P H h,
  (\[P] \* H) h = (P ∧ H h).
```],
  // 사후 조건: 타입, 구문, 외연성
  "사후 조건: 타입, 구문, 외연성 1": [
예를 들어 OCaml에서 `!p`로 적는, 위치 `p`에서의 읽기는 `triple` `<{` `!p` `}>` `(p` `~~>` `v)` `(fun` `r` `⇒` `(p` `~~>` `v)` `\*` `\[r` `=` `v])`로 명세됩니다.
],
  "사후 조건: 타입, 구문, 외연성 2": linked(19)[```coq
Implicit Type Q : val → hprop.
```],
  "사후 조건: 타입, 구문, 외연성 3": linked(20)[```coq
Notation "Q \*+ H" := (fun x ⇒ hstar (Q x) H) (at level 40).
```],
  "사후 조건: 타입, 구문, 외연성 4": [
여기서도 필요한 외연성 성질은 Rocq에 내장되어 있지 않습니다. "함수 외연성"이라는 또 다른 공리가 필요합니다.
],
  "functional_extensionality": linked(21)[```coq
Axiom functional_extensionality : ∀ A B (f g:A→B),
  (∀ x, f x = g x) →
  f = g.
```],
  "사후 조건: 타입, 구문, 외연성 5": [
사후 조건에 대해 원하던 동등성 성질은 이 공리에서 곧바로 따라 나옵니다.
],
  "qprop_eq": linked(22)[```coq
Lemma qprop_eq : ∀ (Q₁ Q₂:val→hprop),
  (∀ (v:val), Q₁ v = Q₂ v) →
  Q₁ = Q₂.
Proof using. apply functional_extensionality. Qed.
```],
  // 기본 연산자의 도입 보조정리와 역전 보조정리
  "기본 연산자의 도입 보조정리와 역전 보조정리 1": linked(23)[```coq
Implicit Types P : Prop.
Implicit Types v : val.
```],
  "hempty_intro": linked(24)[```coq
Lemma hempty_intro :
  \[] Fmap.empty.
Proof using.
```],
  "기본 연산자의 도입 보조정리와 역전 보조정리 2": [
"head normal form(머리 정규형)"을 뜻하는 택틱 `hnf`는 머리에 있는 상수들을 펼칩니다.
],
  "hpure_intro": linked(25)[```coq
  hnf. auto.
Qed.

Lemma hpure_intro : ∀ P,
  P →
  \[P] Fmap.empty.
Proof using. introv M. hnf. auto. Qed.

Lemma hsingle_intro : ∀ p v,
  (p ~~> v) (Fmap.single p v).
Proof using. intros. hnf. auto. Qed.

Lemma hstar_intro : ∀ H₁ H₂ h₁ h₂,
  H₁ h₁ →
  H₂ h₂ →
  Fmap.disjoint h₁ h₂ →
  (H₁ \* H₂) (h₁ \u h₂).
Proof using. intros. ∃* h₁ h₂. Qed.

Lemma hexists_intro : ∀ A (x:A) (J:A→hprop) h,
  J x h →
  (\∃ x, J x) h.
Proof using. introv M. hnf. eauto. Qed.
```],
  "hempty_inv": linked(26)[```coq
Lemma hempty_inv : ∀ h,
  \[] h →
  h = Fmap.empty.
Proof using. introv M. hnf in M. auto. Qed.

Lemma hpure_inv : ∀ P h,
  \[P] h →
  P ∧ h = Fmap.empty.
Proof using. introv M. hnf in M. autos*. Qed.

Lemma hsingle_inv: ∀ p v h,
  (p ~~> v) h →
  h = Fmap.single p v.
Proof using. introv M. hnf in M. auto. Qed.

Lemma hstar_inv : ∀ H₁ H₂ h,
  (H₁ \* H₂) h →
  ∃ h₁ h₂, H₁ h₁ ∧ H₂ h₂ ∧ Fmap.disjoint h₁ h₂ ∧ h = h₁ \u h₂.
Proof using. introv M. hnf in M. eauto. Qed.

Lemma hexists_inv : ∀ A (J:A→hprop) h,
  (\∃ x, J x) h →
  ∃ x, J x h.
Proof using. introv M. hnf in M. eauto. Qed.
```],
  // 기본 성질의 증명
  "기본 성질의 증명 1": [
분리 논리 연산자의 기본 성질들은 이 장의 앞부분에서 진술했습니다. 이 절에서는 그 증명을 제시합니다. 이름 충돌을 피하기 위해 새 진술들을 모듈로 감쌉니다.
],
  "기본 성질의 증명 2": linked(27)[```coq
Module HpropProofs.
```],
  // 존재 양화사의 추출
  "존재 양화사의 추출 1": [
다소 헷갈리게도 Rocq는 괄호를 하나도 표시하지 않는다는 점에 유의하세요. 증명을 더 쉽게 따라가려면 `Set` `Printing` `Parentheses`를 사용하는 것도 좋습니다.
],
  "존재 양화사의 추출 2": linked(28)[```coq
Lemma hstar_hexists : ∀ A (J:A→hprop) H,
  (\∃ x, J x) \* H = \∃ x, (J x \* H).
Proof using.
```],
  "존재 양화사의 추출 3": linked(29)[```coq
  intros. apply hprop_eq. split.
```],
  "존재 양화사의 추출 4": ```coq
  { intros (h₁&h₂&M₁&M₂&D&U). destruct M₁ as (x&M₁). ∃* x h₁ h₂. }
  { intros (x&M). destruct M as (h₁&h₂&M₁&M₂&D&U). ∃ h₁ h₂.
    splits¬. ∃* x. }
Qed.
```,
  // 분리 논리곱의 항등원
  "연습문제 hstar_hempty_l": body => [
===== 연습문제: 별 3개, 표준, 특히 유용 (hstar\_hempty\_l) <slf-Hprop-lab106>

#body
],
  "분리 논리곱의 항등원 1": [
```coq
Check Fmap.union_empty_l : ∀ h,
  Fmap.empty \u h = h.
```

#linked(30)[```coq
Lemma hstar_hempty_l : ∀ H,
  \[] \* H = H.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```]
],
  // 분리 논리곱의 교환 법칙
  "hprop_op_comm": linked(31)[```coq
Lemma hprop_op_comm : ∀ (op:hprop→hprop→hprop),
  (∀ H₁ H₂ h, op H₁ H₂ h → op H₂ H₁ h) →
  (∀ H₁ H₂, op H₁ H₂ = op H₂ H₁).
Proof using. introv M. intros. apply hprop_eq. split; apply M. Qed.
```],
  "분리 논리곱의 교환 법칙 1": ```coq
Check Fmap.union_comm_of_disjoint : ∀ h₁ h₂,
  Fmap.disjoint h₁ h₂ →
  h₁ \u h₂ = h₂ \u h₁.
```,
  "분리 논리곱의 교환 법칙 2": linked(32)[```coq
Lemma hstar_comm : ∀ H₁ H₂,
   H₁ \* H₂ = H₂ \* H₁.
Proof using.
  (* 대칭성을 활용합니다. *)
  apply hprop_op_comm.
  (* 스타의 정의를 펼칩니다. *)
  introv (h₁&h₂&M₁&M₂&D&U).
  ∃ h₂ h₁. subst. splits¬.
  (* 서로소 합집합의 교환 법칙을 활용합니다 *)
  { rewrite Fmap.union_comm_of_disjoint; auto. }
Qed.
```],
  // 분리 논리곱의 결합 법칙
  "분리 논리곱의 결합 법칙 1": ```coq
Check Fmap.union_assoc : ∀ h₁ h₂ h₃,
  (h₁ \u h₂) \u h₃ = h₁ \u (h₂ \u h₃).

Check Fmap.disjoint_union_eq_l : ∀ h₁ h₂ h₃,
    Fmap.disjoint (h₂ \u h₃) h₁
  = (Fmap.disjoint h₁ h₂ ∧ Fmap.disjoint h₁ h₃).

Check Fmap.disjoint_union_eq_r : ∀ h₁ h₂ h₃,
   Fmap.disjoint h₁ (h₂ \u h₃)
 = (Fmap.disjoint h₁ h₂ ∧ Fmap.disjoint h₁ h₃).
```,
  "연습문제 hstar_assoc": body => [
===== 연습문제: 별 1개, 표준, 선택 (hstar\_assoc) <slf-Hprop-lab109>

#body
],
  "분리 논리곱의 결합 법칙 2": linked(33)[```coq
Lemma hstar_assoc : ∀ H₁ H₂ H₃,
  (H₁ \* H₂) \* H₃ = H₁ \* (H₂ \* H₃).
Proof using.
  intros. apply hprop_eq. split.
  { intros (h'&h₃&M₁&M₂&D&U). destruct M₁ as (h₁&h₂&M₃&M₄&D'&U').
    subst h'. rewrite Fmap.disjoint_union_eq_l in D.
    ∃ h₁ (h₂ \u h₃). splits.
    { apply M₃. }
    { ∃* h₂ h₃. }
    { rewrite* @Fmap.disjoint_union_eq_r. }
    { rewrite* @Fmap.union_assoc in U. } }
(* 여기를 채우세요 *) Admitted.
☐
```],
  "hstar_hempty_r": linked(34)[```coq
Lemma hstar_hempty_r : ∀ H,
  H \* \[] = H.
Proof using.
  intros. rewrite hstar_comm. rewrite hstar_hempty_l. auto.
Qed.
```],
  "연습문제 hstar_comm_assoc": body => [
===== 연습문제: 별 1개, 표준, 특히 유용 (hstar\_comm\_assoc) <slf-Hprop-lab110>

#body
],
  "hstar_comm_assoc": linked(35)[```coq
Lemma hstar_comm_assoc : ∀ H₁ H₂ H₃,
  H₁ \* H₂ \* H₃ = H₂ \* H₁ \* H₃.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  // 분리 논리곱에서 순수 사실 추출하기
  "연습문제 hstar_hpure_l": body => [
===== 연습문제: 별 4개, 표준, 특히 유용 (hstar\_hpure\_l) <slf-Hprop-lab112>

#body
],
  "분리 논리곱에서 순수 사실 추출하기 1": ```coq
Check Fmap.union_empty_l : ∀ h,
  Fmap.empty \u h = h.
Check Fmap.disjoint_empty_l : ∀ h,
  Fmap.disjoint Fmap.empty h.
```,
  "분리 논리곱에서 순수 사실 추출하기 2": [
`auto`가 `Fmap.disjoint_empty_l`을 자동으로 적용할 수 있다는 점에 유의하세요.
],
  "분리 논리곱에서 순수 사실 추출하기 3": linked(36)[```coq
Lemma hstar_hpure_l : ∀ P H h,
  (\[P] \* H) h = (P ∧ H h).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "분리 논리곱에서 순수 사실 추출하기 4": linked(37)[```coq
End HpropProofs.
```],
  // 더 자세히
  // 힙 술어의 다른 정의
  "hempty_eq_hpure_true": linked(38)[```coq
Lemma hempty_eq_hpure_true :
  \[] = \[True].
Proof using.
  unfold hempty, hpure. apply hprop_eq. intros h. iff Hh.
  { auto. }
  { destruct Hh. auto. }
Qed.
```],
  "hempty'": linked(39)[```coq
Definition hempty' : hprop :=
  \[True].
```],
  "hpure_eq_hexists_proof": linked(40)[```coq
Lemma hpure_eq_hexists_proof : ∀ P,
  \[P] = (\∃ (p:P), \[]).
Proof using.
  unfold hempty, hpure, hexists. intros P.
  apply hprop_eq. intros h. iff Hh.
  { destruct Hh as (E&p). ∃ p. auto. }
  { destruct Hh as (p&E). auto. }
Qed.
```],
  "hpure'": linked(41)[```coq
Definition hpure' (P:Prop) : hprop :=
  \∃ (p:P), \[].
```],
  "힙 술어의 다른 정의 1": ```coq
Definition hpure (P:Prop) : hprop :=
  \∃ (p:P), \[].
```,
  // 선택 학습 자료
  // 존재 양화사의 정의 더 알아보기
  "존재 양화사의 정의 더 알아보기 1": ```coq
Parameter (p:loc).
Check (\∃ (n:int), p ~~> (val_int n)) : hprop.
```,
  "존재 양화사의 정의 더 알아보기 2": ```coq
Check ex : ∀ A : Type, (A → Prop) → Prop.
```,
  "존재 양화사의 정의 더 알아보기 3": ```coq
Check hexists : ∀ A : Type, (A → hprop) → hprop.
```,
  "존재 양화사의 정의 더 알아보기 4": ```coq
Notation "'exists' x₁ .. xn , p" := (ex (fun x₁ ⇒ .. (ex (fun xn ⇒ p)) ..))
  (at level 200, x₁ binder, right associativity,
   format "'[' 'exists' '/ ' x₁ .. xn , '/ ' p ']'").

Notation "'\exists' x₁ .. xn , H" :=
  (hexists (fun x₁ ⇒ .. (hexists (fun xn ⇒ H)) ..))
  (at level 39, x₁ binder, right associativity, H at level 50,
  format "'[' '\exists' '/ '  x₁  ..  xn , '/ '  H ']'").
```,
  // 외연성 공리의 공식화
  "외연성 공리의 공식화 1": linked(42)[```coq
Module Extensionality.
```],
  "외연성 공리의 공식화 2": [
함축의 외연성을 확립하기 위해 우리는 술어 외연성 공리를 사용했습니다. 사실 이 공리는 "함수 외연성" 공리와 "명제 외연성"이라는 또 다른 공리를 결합해 유도할 수 있습니다. "명제 외연성" 공리는 논리적으로 동치인 두 명제, 즉 서로가 서로를 함의하는 두 명제는 같다고 볼 수 있다고 단언합니다.
],
  "propositional_extensionality": linked(43)[```coq
Axiom propositional_extensionality : ∀ (P Q:Prop),
  (P ↔ Q) →
  P = Q.
```],
  "외연성 공리의 공식화 3": [
앞에서 보았듯이 "함수 외연성" 공리는 두 함수가 모든 인자에 대해 같은 결과를 내면 두 함수가 같다고 단언합니다.
],
  "외연성 공리의 공식화 4": linked(44)[```coq
Axiom functional_extensionality : ∀ A B (f g:A→B),
  (∀ x, f x = g x) →
  f = g.
```],
  "연습문제 predicate_extensionality_derived": body => [
==== 연습문제: 별 1개, 표준, 특히 유용 (predicate\_extensionality\_derived) <slf-Hprop-lab118>

#body
],
  "predicate_extensionality_derived": linked(45)[```coq
Lemma predicate_extensionality_derived : ∀ A (P Q:A→Prop),
  (∀ x, P x ↔ Q x) →
  P = Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "외연성 공리의 공식화 5": linked(46)[```coq
End Extensionality.
```],
  // 역사적 배경
  "역사적 배경 1": ```coq
(* 2026-08-24 10:09 *)
```,
  // Lean 판에 처음에 없던 장으로 가는 링크 (Lean 판은 그 장이 들어오기 전까지 글자만 씁니다)
  "링크 slf-Rules": body => link(<slf-Rules>, body),
  "링크 slf-Wand": body => link(<slf-Wand>, body),
  "링크 slf-Bib-Yu_2c_-Hamid_2c__and_Shao_2003": body => link(<slf-Bib-Yu_2c_-Hamid_2c__and_Shao_2003>, body),
  "링크 slf-Bib-Weber-2004": body => link(<slf-Bib-Weber-2004>, body),
)

#hprop(..side(ids, parts))

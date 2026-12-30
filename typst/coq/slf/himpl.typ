// Himpl: 힙 함축: 이 판의 몫. 본문은 /common/slf/himpl.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/slf/himpl.typ": himpl
#show: chapter
#let linked = link-table(read("himpl.links.tsv"))

#let ids = (
  "Himpl": <slf-Himpl>,
  "첫 번째 훑어보기": <slf-Himpl-lab120>,
  "함축의 정의": <slf-Himpl-lab121>,
  "사후 조건에 대한 함축": <slf-Himpl-lab123>,
  "함축에 대한 프레임 규칙": <slf-Himpl-lab125>,
  "함축을 증명하는 규칙": <slf-Himpl-lab126>,
  "연습문제: 별 2개, 표준, 특히 유용 (himpl_hstar_hpure_r).": <slf-Himpl-lab127>,
  "연습문제: 별 2개, 표준, 특히 유용 (himpl_hstar_hpure_l).": <slf-Himpl-lab128>,
  "연습문제: 별 2개, 표준, 선택 (himpl_hexists_r).": <slf-Himpl-lab129>,
  "연습문제: 별 2개, 표준, 특히 유용 (himpl_hexists_l).": <slf-Himpl-lab130>,
  "힙 술어에서 정보 추출하기": <slf-Himpl-lab131>,
  "힙에 이름을 붙이는 규칙": <slf-Himpl-lab132>,
  "xsimpl 택틱": <slf-Himpl-lab134>,
  "좌변의 순수 사실과 양화사를 추출하는 xsimpl": <slf-Himpl-lab135>,
  "좌변과 우변의 힙 술어를 소거하는 xsimpl": <slf-Himpl-lab136>,
  "우변의 순수 사실과 양화사를 인스턴스화하는 xsimpl": <slf-Himpl-lab137>,
  "사후 조건 사이의 함축에 대한 xsimpl": <slf-Himpl-lab138>,
  "예: xpull와 xsimpl를 이용한 함축 증명": <slf-Himpl-lab139>,
  "xchange 택틱": <slf-Himpl-lab140>,
  "참인 함축과 거짓인 함축 가려내기": <slf-Himpl-lab141>,
  "더 자세히": <slf-Himpl-lab142>,
  "함축을 손으로 증명하기": <slf-Himpl-lab143>,
  "xchange 택틱의 내부": <slf-Himpl-lab147>,
  "선택 학습 자료": <slf-Himpl-lab149>,
  "함축 규칙의 증명": <slf-Himpl-lab150>,
  "역사적 배경": <slf-Himpl-lab154>,
)

#let parts = (
  // Himpl
  "Himpl 1": linked(1)[```coq
Set Implicit Arguments.
From SLF Require LibSepReference.
From SLF Require Export Hprop.
```],
  // 첫 번째 훑어보기
  "triple_conseq_frame": ```coq
Lemma triple_conseq_frame : ∀ H₂ H₁ Q₁ t H Q,
  triple t H₁ Q₁ →
  H ==> (H₁ \* H₂) →
  (Q₁ \*+ H₂) ===> Q →
  triple t H Q.
```,
  "첫 번째 훑어보기 1": [
이 장에서는 스크립트를 개선하기 위해 TLC 택틱 하나를 더 활용합니다. `applys`는 `eapply`의 강화판입니다. 이 택틱은 보조정리나 가설 하나와 (선택적으로) 개수가 정해지지 않은 인자들을 받는데, 이 인자들은 처음으로 맞아떨어지는 자리부터 차례로 보조정리에 전달됩니다. 다시 말해 `applys` `L` `x` `y`는 밑줄 기호의 개수를 적절히 맞춘 `eapply` `(L` `_` `_` `..` `_` `x` `_` `_` `..` `_` `_` `y` `_` `_` `..)`와 같습니다.
],
  // 함축의 정의
  "himpl": linked(2)[```coq
Definition himpl (H₁ H₂:hprop) : Prop :=
  ∀ (h:heap), H₁ h → H₂ h.

Notation "H₁ ==> H₂" := (himpl H₁ H₂) (at level 55).
```],
  "himpl_refl": linked(3)[```coq
Lemma himpl_refl : ∀ H,
  H ==> H.
Proof using. intros h. hnf. auto. Qed.

Lemma himpl_trans : ∀ H₂ H₁ H₃,
  (H₁ ==> H₂) →
  (H₂ ==> H₃) →
  (H₁ ==> H₃).
Proof using. introv M₁ M₂. intros h H1h. eauto. Qed.
```],
  "연습문제 himpl_antisym": body => [
==== 연습문제: 별 1개, 표준, 선택 (himpl\_antisym) <slf-Himpl-lab122>

#body
],
  "himpl_antisym": linked(4)[```coq
Lemma himpl_antisym : ∀ H₁ H₂,
  (H₁ ==> H₂) →
  (H₂ ==> H₁) →
  H₁ = H₂.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  // 사후 조건에 대한 함축
  "qimpl": linked(5)[```coq
Definition qimpl (Q₁ Q₂:val→hprop) : Prop :=
  ∀ (v:val), Q₁ v ==> Q₂ v.

Notation "Q₁ ===> Q₂" := (qimpl Q₁ Q₂) (at level 55).
```],
  "qimpl_refl": linked(6)[```coq
Lemma qimpl_refl : ∀ Q,
  Q ===> Q.
Proof using. intros Q v. apply himpl_refl. Qed.

Lemma qimpl_trans : ∀ Q₂ Q₁ Q₃,
  (Q₁ ===> Q₂) →
  (Q₂ ===> Q₃) →
  (Q₁ ===> Q₃).
Proof using. introv M₁ M₂. intros v. eapply himpl_trans; eauto. Qed.
```],
  "연습문제 qimpl_antisym": body => [
==== 연습문제: 별 1개, 표준, 선택 (qimpl\_antisym) <slf-Himpl-lab124>

#body
],
  "qimpl_antisym": linked(7)[```coq
Lemma qimpl_antisym : ∀ Q₁ Q₂,
  (Q₁ ===> Q₂) →
  (Q₂ ===> Q₁) →
  (Q₁ = Q₂).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  // 함축에 대한 프레임 규칙
  "himpl_frame_l": linked(8)[```coq
Parameter himpl_frame_l : ∀ H₂ H₁ H₁',
  H₁ ==> H₁' →
  (H₁ \* H₂) ==> (H₁' \* H₂).
```],
  // 함축을 증명하는 규칙
  // 연습문제: 별 2개, 표준, 특히 유용 (himpl_hstar_hpure_r).
  "himpl_hstar_hpure_r": linked(9)[```coq
Lemma himpl_hstar_hpure_r : ∀ (P:Prop) H H',
  P →
  (H ==> H') →
  H ==> (\[P] \* H').
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  // 연습문제: 별 2개, 표준, 특히 유용 (himpl_hstar_hpure_l).
  "himpl_hstar_hpure_l": linked(10)[```coq
Lemma himpl_hstar_hpure_l : ∀ (P:Prop) (H H':hprop),
  (P → H ==> H') →
  (\[P] \* H) ==> H'.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  // 연습문제: 별 2개, 표준, 선택 (himpl_hexists_r).
  "himpl_hexists_r": linked(11)[```coq
Lemma himpl_hexists_r : ∀ A (x:A) H J,
  (H ==> J x) →
  H ==> (\∃ x, J x).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  // 연습문제: 별 2개, 표준, 특히 유용 (himpl_hexists_l).
  "himpl_hexists_l": linked(12)[```coq
Lemma himpl_hexists_l : ∀ (A:Type) (H:hprop) (J:A→hprop),
  (∀ x, J x ==> H) →
  (\∃ x, J x) ==> H.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  // 힙 술어에서 정보 추출하기
  "hstar_hsingle_same_loc": linked(13)[```coq
Lemma hstar_hsingle_same_loc : ∀ (p:loc) (v₁ v₂:val),
  (p ~~> v₁) \* (p ~~> v₂) ==> \[False].
```],
  "힙 술어에서 정보 추출하기 1": ```coq
Check disjoint_single_single_same_inv : ∀ (p:loc) (v₁ v₂:val),
  Fmap.disjoint (Fmap.single p v₁) (Fmap.single p v₂) →
  False.
```,
  "힙 술어에서 정보 추출하기 2": linked(14)[```coq
Proof using.
  intros. unfold hsingle. intros h (h₁&h₂&E₁&E₂&D&E). false.
  subst. eapply Fmap.disjoint_single_single_same_inv. eapply D.
Qed.
```],
  // 힙에 이름을 붙이는 규칙
  "힙에 이름을 붙이는 규칙 1": [
`=` `h`는 `fun` `h'` `⇒` `h'` `=` `h`의 줄임 표기로, `h`와 정확히 같은 힙만 받아들이는 힙 술어를 뜻합니다.
],
  "연습문제 hexists_named_eq": body => [
===== 연습문제: 별 3개, 표준, 선택 (hexists\_named\_eq) <slf-Himpl-lab133>

#body
],
  "hexists_named_eq": linked(15)[```coq
Lemma hexists_named_eq : ∀ H,
  H = (\∃ h, \[H h] \* (= h)).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  // xsimpl 택틱
  "xsimpl 택틱 1": [
`xsimpl` 택틱을 쓸 수 있도록, `XsimplTactic`이라는 모듈로 구분된 스코프 안에서 `LibSepReference`를 임포트합니다. 이렇게 하면 분리 논리 연산자와 함축은 `LibSepReference`의 정의를 가리키게 됩니다. 이 정의들은 `Hprop`과 이 장의 앞부분에서 제시한 정의와 본질적으로 같습니다.
],
  "xsimpl 택틱 2": linked(16)[```coq
Module XsimplTactic.
Import LibSepReference.
```],
  // 좌변의 순수 사실과 양화사를 추출하는 xsimpl
  "xsimpl_demo_lhs_hpure": linked(17)[```coq
Lemma xsimpl_demo_lhs_hpure : ∀ H₁ H₂ H₃ H₄ (n:int),
  H₁ \* H₂ \* \[n > 0] \* H₃ ==> H₄.
Proof using.
  intros. xsimpl. intros Hn.
Abort.
```],
  "좌변의 순수 사실과 양화사를 추출하는 xsimpl 1": linked(18)[```coq
Lemma xsimpl_demo_lhs_hpure : ∀ H₁ H₂ H₃ H₄,
  H₁ \* H₂ \* \[False] \* H₃ ==> H₄.
Proof using.
  intros. xsimpl.
Qed.
```],
  "xsimpl_demo_lhs_hexists": linked(19)[```coq
Lemma xsimpl_demo_lhs_hexists : ∀ H₁ H₂ H₃ H₄ (p:loc),
  H₁ \* \∃ (n:int), (p ~~> n \* H₂) \* H₃ ==> H₄.
Proof using.
  intros. xsimpl. intros n.
Abort.
```],
  "xsimpl_demo_lhs_several": linked(20)[```coq
Lemma xsimpl_demo_lhs_several : ∀ H₁ H₂ H₃ H₄ (p q:loc),
  H₁ \* \∃ (n:int), (p ~~> n \* \[n > 0] \* H₂) \* \[p ≠ q] \* H₃ ==> H₄.
Proof using.
  intros. xsimpl. intros n Hn Hp.
Abort.
```],
  // 좌변과 우변의 힙 술어를 소거하는 xsimpl
  "xsimpl_demo_cancel_one": linked(21)[```coq
Lemma xsimpl_demo_cancel_one : ∀ H₁ H₂ H₃ H₄ H₅ H₆ H₇,
  H₁ \* H₂ \* H₃ \* H₄ ==> H₅ \* H₆ \* H₂ \* H₇.
Proof using.
  intros. xsimpl.
Abort.
```],
  "xsimpl_demo_cancel_many": linked(22)[```coq
Lemma xsimpl_demo_cancel_many : ∀ H₁ H₂ H₃ H₄ H₅,
  H₁ \* H₂ \* H₃ \* H₄ ==> H₄ \* H₃ \* H₅ \* H₂.
Proof using.
  intros. xsimpl.
Abort.
```],
  "xsimpl_demo_cancel_all": linked(23)[```coq
Lemma xsimpl_demo_cancel_all : ∀ H₁ H₂ H₃ H₄,
  H₁ \* H₂ \* H₃ \* H₄ ==> H₄ \* H₃ \* H₁ \* H₂.
Proof using.
  intros. xsimpl.
Qed.
```],
  // 우변의 순수 사실과 양화사를 인스턴스화하는 xsimpl
  "xsimpl_demo_rhs_hpure": linked(24)[```coq
Lemma xsimpl_demo_rhs_hpure : ∀ H₁ H₂ H₃ (n:int),
  H₁ ==> H₂ \* \[n > 0] \* H₃.
Proof using.
  intros. xsimpl.
Abort.
```],
  "우변의 순수 사실과 양화사를 인스턴스화하는 xsimpl 1": [
우변에서 존재 양화사를 만나면 `xsimpl` 택틱은 물음표로 표시되는 단일화 변수, 즉 Rocq 용어로 "evar"를 도입합니다. 여기서 `xsimpl`는 `\∃` `n,` `..` `p` `~~>` `n` `..`을 `..` `p` `~~>` `?Goal` `..`로 바꾸는데, 이때 `?Goal`이 evar입니다.
],
  "xsimpl_demo_rhs_hexists": linked(25)[```coq
Lemma xsimpl_demo_rhs_hexists : ∀ H₁ H₂ H₃ H₄ (p:loc),
  H₁ ==> H₂ \* \∃ (n:int), (p ~~> n \* H₃) \* H₄.
Proof using.
  intros. xsimpl.
```],
  "우변의 순수 사실과 양화사를 인스턴스화하는 xsimpl 2": [
`Show` `Existentials` 명령의 출력을 보면 `int` 타입이고 이름이 `?Goal`인 `Existential` `1`이 나옵니다. 이 "evar"는 존재 양화된 변수 `n`에 할당되는 값에 해당합니다.
],
  "우변의 순수 사실과 양화사를 인스턴스화하는 xsimpl 3": ```coq
Abort.
```,
  "우변의 순수 사실과 양화사를 인스턴스화하는 xsimpl 4": [
"evar"는 이후 소거 단계의 결과로 인스턴스화되는 경우가 많습니다. 예를 들어 아래 예에서 `xsimpl`는 존재 양화된 변수 `n`을 `?Goal`로 인스턴스화한 다음, 좌변의 `p` `~~>` `?Goal`을 우변의 `p` `~~>` `3`과 맞대어 소거하며, 그 과정에서 `?Goal`을 `3`과 단일화합니다. 그 결과 "evar" `?Goal`은 한 번도 눈에 보이지 않습니다.
],
  "xsimpl_demo_rhs_hexists_unify": linked(26)[```coq
Lemma xsimpl_demo_rhs_hexists_unify : ∀ H₁ H₂ H₃ H₄ (p:loc),
  H₁ \* (p ~~> 3) ==> H₂ \* \∃ (n:int), (p ~~> n \* H₃) \* H₄.
Proof using.
  intros. xsimpl.
Abort.
```],
  "우변의 순수 사실과 양화사를 인스턴스화하는 xsimpl 5": [
"evar"의 인스턴스화는 함축 안에 같은 변수가 한 번 더 나타날 때에만 관찰할 수 있습니다. 앞의 예를 다듬은 다음 예에서, 좌변에 나타나는 단언 `n` `>` `0`이 증명 의무 `3` `>` `0`으로 바뀌는 것을 눈여겨보세요. 이는 `p` `~~>` `n`을 `p` `~~>` `3`과 맞대어 소거할 때 `n`이 `3`과 단일화되기 때문입니다.
],
  "xsimpl_demo_rhs_hexists_unify_view": linked(27)[```coq
Lemma xsimpl_demo_rhs_hexists_unify_view : ∀ H₁ H₂ H₄ (p:loc),
  H₁ \* (p ~~> 3) ==> H₂ \* \∃ (n:int), (p ~~> n \* \[n > 0]) \* H₄.
Proof using.
  intros. xsimpl.
Abort.
```],
  "우변의 순수 사실과 양화사를 인스턴스화하는 xsimpl 6": [
실제로는 대부분의 경우 `xsimpl`가 좌변의 존재 양화사를 인스턴스화한 다음, 함축에서 남은 부분을 처리합니다. 전형적인 예 두 가지를 보겠습니다.
],
  "xsimpl_demo_rhs_exists_solved_1": linked(28)[```coq
Lemma xsimpl_demo_rhs_exists_solved_1 : ∀ (p:loc),
  p ~~> 3 ==>
  \∃ (n:int), p ~~> n.
Proof using. xsimpl. Qed.

Lemma xsimpl_demo_rhs_exists_solved_2 : ∀ (p q:loc),
  p ~~> 3 \* q ~~> 3 ==>
  \∃ (n:int), p ~~> n \* q ~~> n.
Proof using. xsimpl. Qed.
```],
  "xsimpl_demo_rhs_hints": linked(29)[```coq
Lemma xsimpl_demo_rhs_hints : ∀ H₁ (p q:loc),
  H₁ ==> \∃ (n m:int), (p ~~> n \* q ~~> m).
Proof using.
  intros. xsimpl 8 9.
Abort.
```],
  "우변의 순수 사실과 양화사를 인스턴스화하는 xsimpl 7": [
두 존재 양화사가 같은 타입의 변수를 양화할 때, `xsimpl`의 첫 번째 인자로 특수한 값 `__`를 넘기면 두 번째 양화사에만 값을 제공할 수 있습니다. 다음 예는 `\∃` `n` `m,` `...` 형태의 좌변에서 택틱 `xsimpl` `__` `9`가 `m`을 `9`로 인스턴스화하고 `n`은 해결되지 않은 evar로 남겨 두는 모습을 보여 줍니다.
],
  "xsimpl_demo_rhs_hints_evar": linked(30)[```coq
Lemma xsimpl_demo_rhs_hints_evar : ∀ H₁ (p q:loc),
  H₁ ==> \∃ (n m:int), (p ~~> n \* q ~~> m).
Proof using.
  intros. xsimpl __ 9.
Abort.
```],
  // 사후 조건 사이의 함축에 대한 xsimpl
  "qimpl_example_1": linked(31)[```coq
Lemma qimpl_example_1 : ∀ (Q₁ Q₂:val→hprop) (H₂ H₃:hprop),
  Q₁ \*+ H₂ ===> Q₂ \*+ H₂ \*+ H₃.
Proof using. intros. xsimpl. intros r. Abort.
```],
  // 예: xpull와 xsimpl를 이용한 함축 증명
  "xpull_example_1": linked(32)[```coq
Lemma xpull_example_1 : ∀ (p:loc),
  \∃ (n:int), p ~~> n ==>
  \∃ (m:int), p ~~> (m + 1).
Proof using.
  intros. xpull.
Abort.

Lemma xpull_example_2 : ∀ (H:hprop),
  \[False] ==> H.
Proof using. xpull. Qed.
```],
  "xpull_example_3": linked(33)[```coq
Lemma xpull_example_3 : ∀ (p:loc),
  (\∃ (n:int), p ~~> n) ==>
  (\∃ (m:int), p ~~> (m + 1)).
Proof using.
  intros.
  (* xsimpl. *)
```],
  "예: xpull와 xsimpl를 이용한 함축 증명 1": [
여기서 `xsimpl`를 호출하면 목표 `∀` `x,` `x` `=` `?Goal` `+` `1`이 남습니다. `?Goal`을 `x` `-` `1`로 인스턴스화할 수 있으므로 이 진술은 엄밀히 말하면 증명 가능합니다. 하지만 속박 변수 `x`에 의존하는 Rocq 메타 변수 `?Goal`이 들어 있는 이런 증명 의무를 처리하는 일은 꽤 번거롭고 실용적이지 않습니다. 이런 종류의 함축을 푸는 올바른 길은 먼저 `\∃` `n`을 문맥으로 추출한 다음, `xsimpl` `(n-1)`을 사용해 `m`을 `n-1`로 인스턴스화해야 한다는 힌트를 `xsimpl`에 제공하는 것입니다.
],
  "예: xpull와 xsimpl를 이용한 함축 증명 2": linked(34)[```coq
  xpull. intros n. xsimpl (n-1). math.
Qed.
```],
  // xchange 택틱
  "xchange_demo_base": linked(35)[```coq
Lemma xchange_demo_base : ∀ H₁ H₂ H₂' H₃ H₄,
  H₂ ==> H₂' →
  H₁ \* H₂ \* H₃ ==> H₄.
Proof using.
  introv M. xchange M.
  (* 새로 만들어진 항목은 앞쪽에 나타난다는 점에 유의하세요 *)
Abort.
```],
  "xchange_demo_eq": linked(36)[```coq
Lemma xchange_demo_eq : ∀ H₁ H₂ H₃ H₄ H₅,
  H₁ \* H₃ = H₅ →
  H₁ \* H₂ \* H₃ ==> H₄.
Proof using.
  introv M. xchange M.
  xchange <- M.
Abort.
```],
  "xchange_demo_inst": linked(37)[```coq
Lemma xchange_demo_inst : ∀ H₁ (J J':int→hprop) H₃ H₄,
  (∀ n, J n = J' (n+1)) →
  H₁ \* J 3 \* H₃ ==> H₄.
Proof using.
  introv M. xchange M.
Abort.
```],
  // 참인 함축과 거짓인 함축 가려내기
  "case_study_1": linked(38)[```coq
Module EntailmentQuiz.

Implicit Types p q : loc.
Implicit Types n m : int.

Parameter case_study_1 : ∀ p q,
      p ~~> 3 \* q ~~> 4
  ==> q ~~> 4 \* p ~~> 3.

Parameter case_study_2 : ∀ p q,
      p ~~> 3
  ==> q ~~> 4 \* p ~~> 3.

Parameter case_study_3 : ∀ p q,
      q ~~> 4 \* p ~~> 3
  ==> p ~~> 3.

Parameter case_study_4 : ∀ p q,
      \[False] \* p ~~> 3
  ==> p ~~> 4 \* q ~~> 4.

Parameter case_study_5 : ∀ p q,
      p ~~> 3 \* q ~~> 4
  ==> \[False].

Parameter case_study_6 : ∀ p,
      p ~~> 3 \* p ~~> 4
  ==> \[False].

Parameter case_study_7 : ∀ p,
      p ~~> 3 \* p ~~> 3
  ==> \[False].

Parameter case_study_8 : ∀ p,
      p ~~> 3
  ==> \∃ n, p ~~> n.

Parameter case_study_9 : ∀ p,
      ∃ n, p ~~> n
  ==> p ~~> 3.

Parameter case_study_10 : ∀ p,
      \∃ n, p ~~> n \* \[n > 0]
  ==> \∃ n, \[n > 1] \* p ~~> (n-1).

Parameter case_study_11 : ∀ p q,
      p ~~> 3 \* q ~~> 3
  ==> \∃ n, p ~~> n \* q ~~> n.

Parameter case_study_12 : ∀ p n,
      p ~~> n \* \[n > 0] \* \[n < 0]
  ==> p ~~> n \* p ~~> n.

End EntailmentQuiz.

Module EntailmentQuizAnswers.
```],
  "case_study_4": linked(39)[```coq
Implicit Types p q : loc.
Implicit Types n m : int.

Lemma case_study_1 : ∀ p q,
      p ~~> 3 \* q ~~> 4
  ==> q ~~> 4 \* p ~~> 3.
Proof using. xsimpl. Qed.

Lemma case_study_4 : ∀ p q,
      \[False] \* p ~~> 3
  ==> p ~~> 4 \* q ~~> 4.
Proof using. xsimpl. Qed.

Lemma case_study_6 : ∀ p,
      p ~~> 3 \* p ~~> 4
  ==> \[False].
Proof using. intros. xchange (hstar_hsingle_same_loc p). Qed.

Lemma case_study_7 : ∀ p,
      p ~~> 3 \* p ~~> 3
  ==> \[False].
Proof using. intros. xchange (hstar_hsingle_same_loc p). Qed.

Lemma case_study_8 : ∀ p,
      p ~~> 3
  ==> \∃ n, p ~~> n.
Proof using. xsimpl. Qed.

Lemma case_study_10 : ∀ p,
      \∃ n, p ~~> n \* \[n > 0]
  ==> \∃ n, \[n > 1] \* p ~~> (n-1).
Proof using.
  intros. xpull. intros n Hn. xsimpl (n+1).
  math. math.
Qed.

Lemma case_study_11 : ∀ p q,
      p ~~> 3 \* q ~~> 3
  ==> \∃ n, p ~~> n \* q ~~> n.
Proof using. xsimpl. Qed.

Lemma case_study_12 : ∀ p n,
  p ~~> n \* \[n > 0] \* \[n < 0] ==> p ~~> n \* p ~~> n.
Proof using. intros. xsimpl. intros Hn₁ Hn₂. false. math. Qed.

End EntailmentQuizAnswers.
```],
  // 더 자세히
  // 함축을 손으로 증명하기
  "함축을 손으로 증명하기 1": linked(40)[```coq
Module EntailmentProofs.
Implicit Types p : loc.
Implicit Types n : int.
```],
  "연습문제 himpl_example_1": body => [
==== 연습문제: 별 3개, 표준, 선택 (himpl\_example\_1) <slf-Himpl-lab144>

#body
],
  "himpl_example_1": linked(41)[```coq
Lemma himpl_example_1 : ∀ p₁ p₂ p₃ p₄,
      p₁ ~~> 6 \* p₂ ~~> 7 \* p₃ ~~> 8 \* p₄ ~~> 9
  ==> p₄ ~~> 9 \* p₃ ~~> 8 \* p₂ ~~> 7 \* p₁ ~~> 6.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 himpl_example_2": body => [
==== 연습문제: 별 2개, 표준, 선택 (himpl\_example\_2) <slf-Himpl-lab145>

#body
],
  "himpl_example_2": linked(42)[```coq
Lemma himpl_example_2 : ∀ p₁ p₂ p₃ n,
      p₁ ~~> 6 \* \[n > 0] \* p₂ ~~> 7 \* \[n < 0]
  ==> p₃ ~~> 8.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 himpl_example_3": body => [
==== 연습문제: 별 2개, 표준, 선택 (himpl\_example\_3) <slf-Himpl-lab146>

#body
],
  "함축을 손으로 증명하기 2": [
아래 예제 함축을 증명하세요. 힌트: 순수 사실과 양화사를 다루려면 `himpl_hexists_r`, `himpl_hexists_l`, `himpl_hstar_hpure_l`, `himpl_hstar_hpure_r` 가운데 필요한 것을 사용하세요. 여기서는 TLC 택틱 `math_rewrite` `(n+1-1` `=` `n)`이 도움이 될 수 있습니다.
],
  "himpl_example_3": linked(43)[```coq
Lemma himpl_example_3 : ∀ p,
      \∃ n, p ~~> n \* \[n > 0]
  ==> \∃ n, \[n > 1] \* p ~~> (n-1).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "함축을 손으로 증명하기 3": linked(44)[```coq
End EntailmentProofs.
```],
  // xchange 택틱의 내부
  "연습문제 xchange_lemma": body => [
==== 연습문제: 별 2개, 표준, 특히 유용 (xchange\_lemma) <slf-Himpl-lab148>

#body
],
  "xchange_lemma": linked(45)[```coq
Lemma xchange_lemma : ∀ H₁ H₁' H H' H₂,
  H₁ ==> H₁' →
  H ==> H₁ \* H₂ →
  H₁' \* H₂ ==> H' →
  H ==> H'.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "xchange 택틱의 내부 1": linked(46)[```coq
End XsimplTactic.
```],
  // 선택 학습 자료
  // 함축 규칙의 증명
  "함축 규칙의 증명 1": linked(47)[```coq
Module EntailmentRulesProofs.
```],
  "연습문제 himpl_frame_l": body => [
==== 연습문제: 별 1개, 표준, 특히 유용 (himpl\_frame\_l) <slf-Himpl-lab151>

#body
],
  "함축 규칙의 증명 2": linked(48)[```coq
Lemma himpl_frame_l : ∀ H₂ H₁ H₁',
  H₁ ==> H₁' →
  (H₁ \* H₂) ==> (H₁' \* H₂).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 himpl_frame_r": body => [
==== 연습문제: 별 1개, 표준, 특히 유용 (himpl\_frame\_r) <slf-Himpl-lab152>

#body
],
  "himpl_frame_r": linked(49)[```coq
Lemma himpl_frame_r : ∀ H₁ H₂ H₂',
  H₂ ==> H₂' →
  (H₁ \* H₂) ==> (H₁ \* H₂').
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 himpl_frame_lr": body => [
==== 연습문제: 별 1개, 표준, 특히 유용 (himpl\_frame\_lr) <slf-Himpl-lab153>

#body
],
  "himpl_frame_lr": linked(50)[```coq
Lemma himpl_frame_lr : ∀ H₁ H₁' H₂ H₂',
  H₁ ==> H₁' →
  H₂ ==> H₂' →
  (H₁ \* H₂) ==> (H₁' \* H₂').
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "함축 규칙의 증명 3": linked(51)[```coq
End EntailmentRulesProofs.
```],
  // 역사적 배경
  "역사적 배경 1": ```coq
(* 2026-08-24 10:09 *)
```,
  // Lean 판에 처음에 없던 장으로 가는 링크 (Lean 판은 그 장이 들어오기 전까지 글자만 씁니다)
  "링크 slf-Affine": body => link(<slf-Affine>, body),
)

#himpl(..side(ids, parts))

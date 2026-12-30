// StlcProp: STLC의 성질: 이 판의 몫. 본문은 /common/plf/stlcprop.typ에 있고, 이 파일은 이 판의 레이블(ids),
// 이 판만의 블록(parts)을 줍니다 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/plf/stlcprop.typ": stlcprop
#show: chapter
#let linked = link-table(read("stlcprop.links.tsv"))

#let ids = (
  "StlcProp": <plf-StlcProp>,
  "정준형": <plf-StlcProp-lab233>,
  "진행": <plf-StlcProp-lab234>,
  "보존": <plf-StlcProp-lab236>,
  "약화 보조정리": <plf-StlcProp-lab237>,
  "치환 보조정리": <plf-StlcProp-lab238>,
  "주 정리": <plf-StlcProp-lab240>,
  "타입 건전성": <plf-StlcProp-lab242>,
  "타입의 유일성": <plf-StlcProp-lab244>,
  "문맥 불변성 (선택 사항)": <plf-StlcProp-lab246>,
  "추가 연습문제": <plf-StlcProp-lab251>,
  "연습문제: 산술이 있는 STLC": <plf-StlcProp-lab260>,
  "Types": <plf-Types>,
)

#let parts = (
  // StlcProp
  "StlcProp 1": linked(1)[```coq
Set Warnings "-notation-overridden,-parsing,-deprecated-hint-without-locality".
From PLF Require Import Maps.
From PLF Require Import Types.
From PLF Require Import Stlc.
From PLF Require Import Smallstep.
Set Default Goal Selector "!".
Module STLCProp.
Import STLC.
```],
  "StlcProp 2": none,
  // 정준형
  "canonical_forms_bool": linked(2)[```coq
Lemma canonical_forms_bool : ∀ t,
  <{ empty |-- t \in Bool }> →
  value t →
  (t = <{true}>) ∨ (t = <{false}>).
Proof.
  intros t HT HVal.
  destruct HVal; auto.
  inversion HT.
Qed.

Lemma canonical_forms_fun : ∀ t T₁ T₂,
  <{ empty |-- t \in T₁ → T₂ }> →
  value t →
  ∃ x u, t = <{\x:T₁, u}>.
Proof.
  intros t T₁ T₂ HT HVal.
  destruct HVal as [x ? t₁| |] ; inversion HT; subst.
  ∃ x, t₁. reflexivity.
Qed.
```],
  // 진행
  "progress": linked(3)[```coq
Theorem progress : ∀ t T,
  <{ empty |-- t \in T }> →
  value t ∨ ∃ t', t --> t'.
```],
  "진행 1": [
- `t₁`이 값이면 `t₂`를 살펴봅니다. 두 번째 하위 유도에 대한 귀납 가설에 따라 `t₂` 역시 값이거나 한 단계 진행해야 합니다.

  - `t₂`가 값이라고 합시다. `t₁`은 화살표 타입을 가진 값이므로 람다 추상화여야 합니다. 따라서 `t₁` `t₂`는 `ST_AppAbs`에 의해 한 단계 진행할 수 있습니다.
  - 그렇지 않으면 `t₂`가 한 단계 진행할 수 있으므로, `ST_App2`에 의해 `t₁` `t₂`도 한 단계 진행할 수 있습니다.
],
  "progress 2": [
#linked(4)[```coq
Proof with eauto.
  intros t T Ht.
  remember empty as Gamma.
  induction Ht; subst Gamma; auto.
  (* t가 값인 세 경우는 모두 auto가 해결합니다 *)
  - (* T_Var *)
    (* 모순: 빈 문맥에서 변수는 타입을
       가질 수 없습니다 *)
    discriminate H.

  - (* T_App *)
    (* t = t1 t2.  t1이 값인지 한 단계 진행하는지에
       따라 경우를 나누어 진행합니다... *)
    right. destruct IHHt1...
    + (* t1이 값인 경우 *)
      destruct IHHt2...
      × (* t2도 값인 경우 *)
        eapply canonical_forms_fun in Ht₁; [|assumption].
        destruct Ht₁ as [x [t₀ H₁]]. subst.
        ∃ (<{ [x:=t₂]t₀ }>)...
      × (* t2가 한 단계 진행하는 경우 *)
        destruct H₀ as [t₂' Hstp]. ∃ (<{t₁ t₂'}>)...

    + (* t1이 한 단계 진행하는 경우 *)
      destruct H as [t₁' Hstp]. ∃ (<{t₁' t₂}>)...

  - (* T_If *)
    right. destruct IHHt1...

    + (* t1이 값인 경우 *)
      destruct (canonical_forms_bool t₁); subst; eauto.

    + (* t1도 한 단계 진행하는 경우 *)
      destruct H as [t₁' Hstp]. ∃ <{if t₁' then t₂ else t₃}>...
Qed.
```]

=== 연습문제: 별 3개, 고급 (progress\_from\_term\_ind) <plf-StlcProp-lab235>
],
  "연습문제 progress_from_term_ind": body => body,
  "progress'": none,
  "progress' 2": linked(5)[```coq
Theorem progress' : ∀ t T,
     <{ empty |-- t \in T }> →
     value t ∨ ∃ t', t --> t'.
Proof.
  intros t.
  induction t; intros T Ht; auto.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  // 보존
  "보존 1": [
- _치환 보조정리_: 항 `t` 안의 변수 `x`를 (닫혀 있고 타입이 올바른) 항 `s`로 치환해도 `t`의 타입이 보존된다는 보조정리입니다. 증명은 `t`의 형태에 대한 귀납법으로 진행하며, 치환 정의의 모든 경우를 하나하나 살펴보아야 합니다. 이번에는 변수 경우에서, 항 `s`가 빈 문맥에서 타입 S를 가진다는 사실로부터 `s`가 모든 문맥에서 타입 S를 가진다는 사실을 이끌어 내야 함을 알게 됩니다. 이를 위해 다음을 증명합니다\...
],
  // 약화 보조정리
  "weakening": [
먼저 문맥 `Gamma`를 "확장"해도 타이핑이 보존됨을 보입니다. (Maps.v에 있는 "includedin"의 정의를 떠올려 봅시다.)

#linked(6)[```coq
Lemma weakening : ∀ Gamma Gamma' t T,
     includedin Gamma Gamma' →
     <{ Gamma  |-- t \in T }>  →
     <{ Gamma' |-- t \in T }>.
Proof.
  intros Gamma Gamma' t T H Ht.
  generalize dependent Gamma'.
  induction Ht; eauto using includedin_update.
Qed.
```]
],
  "weakening_empty": linked(7)[```coq
Lemma weakening_empty : ∀ Gamma t T,
     <{ empty |-- t \in T }> →
     <{ Gamma |-- t \in T }>.
Proof.
  intros Gamma t T.
  eapply weakening.
  discriminate.
Qed.
```],
  // 치환 보조정리
  "substitution_preserves_typing": [
#linked(8)[```coq
Lemma substitution_preserves_typing : ∀ Gamma x U t v T,
  <{ x ⊢> U ; Gamma |-- t \in T }> →
  <{ empty |-- v \in U }>  →
  <{ Gamma |-- [x:=v]t \in T }>.
```]

치환 보조정리는 일종의 "교환 성질"로 볼 수 있습니다. 직관적으로 말하면, 치환과 타이핑을 어느 순서로 해도 된다는 뜻입니다. 항 `t`와 `v`에 (적절한 문맥 아래에서) 따로따로 타입을 부여한 뒤 치환으로 둘을 합칠 수도 있고, 먼저 치환한 다음 `[x:=v]` `t` 에 타입을 부여할 수도 있습니다. 어느 쪽이든 결과는 같습니다.
],
  "치환 보조정리 1": [
- `t`가 적용 `t₁` `t₂`이면, 치환의 정의와 귀납 가설로부터 결과가 곧바로 따라 나옵니다.
],
  "substitution_preserves_typing 2": linked(9)[```coq
Proof.
  intros Gamma x U t v T Ht Hv.
  generalize dependent Gamma. generalize dependent T.
  induction t; intros T Gamma H;
  (* 각 경우에서 H의 유도를 들여다보고 싶습니다 *)
    inversion H; clear H; subst; simpl; eauto.
  - (* var *)
    rename s into y. destruct (eqb_spec x y); subst.
    + (* x=y *)
      rewrite update_eq in H₂.
      injection H₂ as H₂; subst.
      apply weakening_empty. assumption.
    + (* x<>y *)
      apply T_Var. rewrite update_neq in H₂; auto.
  - (* abs *)
    rename s into y, t into S.
    destruct (eqb_spec x y); subst; apply T_Abs.
    + (* x=y *)
      rewrite update_shadow in H₅. assumption.
    + (* x<>y *)
      apply IHt.
      rewrite update_permute; auto.
Qed.
```],
  "substitution_preserves_typing_from_typing_ind": [
==== 연습문제: 별 3개, 고급 (substitution\_preserves\_typing\_from\_typing\_ind) <plf-StlcProp-lab239>

substitution\_preserves\_typing을 항에 대한 귀납법 대신 타이핑 유도에 대한 귀납법으로도 증명할 수 있음을 보이세요.

#linked(10)[```coq
Lemma substitution_preserves_typing_from_typing_ind : ∀ Gamma x U t v T,
  <{ x ⊢> U ; Gamma |-- t \in T }> →
  <{ empty |-- v \in U }>   →
  <{ Gamma |-- [x:=v]t \in T }>.
Proof.
  intros Gamma x U t v T Ht Hv.
  remember (x ⊢> U; Gamma) as Gamma'.
  generalize dependent Gamma.
  induction Ht; intros Gamma' G; simpl; eauto.
 (* 여기를 채우세요 *) Admitted.
☐
```]
],
  // 주 정리
  "preservation": linked(11)[```coq
Theorem preservation : ∀ t t' T,
  <{ empty |-- t \in T }> →
  t --> t'  →
  <{ empty |-- t' \in T }>.
```],
  "주 정리 1": [
- `t₁` `t₂`가 `ST_App1`에 의해 한 단계 진행하고 `t₁`이 `t₁'`으로 한 단계 진행한다면, 첫 번째 귀납 가설에 따라 `t₁'`은 `t₁`과 같은 타입을 가지며(`|--` `t₁'` ∈ `T₂→T`), 따라서 `T_App` `t₁'` `t₂`에 의해 타입 `T`를 가집니다.
],
  "preservation 2": [
#linked(12)[```coq
Proof with eauto.
  intros t t' T HT. generalize dependent t'.
  remember empty as Gamma.
  induction HT;
       intros t' HE; subst;
       try solve [inversion HE; subst; auto].
  - (* T_App *)
    inversion HE; subst...
    (* 대부분의 경우는 귀납법으로 곧바로 해결되며,
       eauto가 처리해 줍니다 *)
    + (* ST_AppAbs *)
      apply substitution_preserves_typing with T₂...
      inversion HT₁...
Qed.
```]

==== 연습문제: 별 2개, 표준, 특히 유용 (subject\_expansion\_stlc) <plf-StlcProp-lab241>
],
  "연습문제 subject_expansion_stlc": body => body,
  "not_subject_expansion": none,
  "manual_grade_for_subject_expansion_stlc": linked(13)[```coq
(* 여기를 채우세요 *)

Theorem not_subject_expansion:
  ∃ t t' T, t --> t' ∧ <{ empty |-- t' \in T }> ∧ ¬ <{ empty |-- t \in T }>.
Proof.
  (* 참고: STLC 항 표기법을 쓰려면 "exists <{ ... }>"라고 쓰고,
     STCL 타입 표기법을 쓰려면 exists <{{ ... }}>라고 쓰세요.
   *)
  (* 여기를 채우세요 *) Admitted.

(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_subject_expansion_stlc : option (nat×string) := None.
☐
```],
  // 타입 건전성
  "타입 건전성 1": [
=== 연습문제: 별 2개, 표준, 선택 (type\_soundness) <plf-StlcProp-lab243>
],
  "연습문제 type_soundness": body => body,
  "Tm.IsStuck": none,
  "stuck": [
#linked(14)[```coq
Definition stuck (t:tm) : Prop :=
  (normal_form step) t ∧ ¬ value t.

Corollary type_soundness : ∀ t t' T,
  <{ empty |-- t \in T }> →
  t -->* t' →
  ~(stuck t').
Proof.
  intros t t' T Hhas_type Hmulti. unfold stuck.
  intros [Hnf Hnot_val]. unfold normal_form in Hnf.
  induction Hmulti.
  (* 여기를 채우세요 *) Admitted.
```]

☐
],
  // 타입의 유일성
  "타입의 유일성 1": [
=== 연습문제: 별 3개, 표준 (unique\_types) <plf-StlcProp-lab245>
],
  "연습문제 unique_types": body => body,
  "unique_types": none,
  "unique_types 2": linked(15)[```coq
Theorem unique_types : ∀ Gamma e T T',
  <{ Gamma |-- e \in T }> →
  <{ Gamma |-- e \in T' }> →
  T = T'.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  // 문맥 불변성 (선택 사항)
  "문맥 불변성 (선택 사항) 1": [
좀 더 기술적으로 말하면, 항 `t` 안에 `x`로 이름 붙은 추상화 아래에 있지 않은 `x`의 출현이 하나라도 있으면, 변수 `x`가 항 _t_에 _자유롭게 나타난다_고 합니다. 예를 들면 다음과 같습니다.
],
  "appears_free_in": [
형식적으로는 다음과 같습니다.

#linked(16)[```coq
Inductive appears_free_in (x : string) : tm → Prop :=
  | afi_var : appears_free_in x <{x}>
  | afi_app1 : ∀ t₁ t₂,
      appears_free_in x t₁ →
      appears_free_in x <{t₁ t₂}>
  | afi_app2 : ∀ t₁ t₂,
      appears_free_in x t₂ →
      appears_free_in x <{t₁ t₂}>
  | afi_abs : ∀ y T₁ t₁,
      y ≠ x  →
      appears_free_in x t₁ →
      appears_free_in x <{\y:T₁, t₁}>
  | afi_if₁ : ∀ t₁ t₂ t₃,
      appears_free_in x t₁ →
      appears_free_in x <{if t₁ then t₂ else t₃}>
  | afi_if₂ : ∀ t₁ t₂ t₃,
      appears_free_in x t₂ →
      appears_free_in x <{if t₁ then t₂ else t₃}>
  | afi_if₃ : ∀ t₁ t₂ t₃,
      appears_free_in x t₃ →
      appears_free_in x <{if t₁ then t₂ else t₃}>.

Hint Constructors appears_free_in : core.
```]
],
  "closed": linked(17)[```coq
Definition closed (t:tm) :=
  ∀ x, ¬ appears_free_in x t.
```],
  "문맥 불변성 (선택 사항) 2": [
=== 연습문제: 별 1개, 표준, 선택 (afi) <plf-StlcProp-lab247>
],
  "연습문제 afi": body => body,
  "manual_grade_for_afi": linked(18)[```coq
(* 여기를 채우세요 *)

(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_afi : option (nat×string) := None.
☐
```],
  "free_in_context": linked(19)[```coq
Lemma free_in_context : ∀ x t T Gamma,
   appears_free_in x t →
   <{ Gamma |-- t \in T }> →
   ∃ T', Gamma x = Some T'.
```],
  "free_in_context 2": [
=== 연습문제: 별 2개, 표준 (free\_in\_context) <plf-StlcProp-lab248>

다음 증명을 완성하세요.

#linked(20)[```coq
Proof.
  intros x t T Gamma H H₀. generalize dependent Gamma.
  generalize dependent T.
  induction H as [| | |y T₁ t₁ H H₀ IHappears_free_in| | |];
         intros; try solve [inversion H₀; eauto].
  (* 여기를 채우세요 *) Admitted.
☐
```]
],
  "typable_empty__closed": [
=== 연습문제: 별 2개, 표준, 선택 (typable\_empty\_\_closed) <plf-StlcProp-lab249>

#linked(21)[```coq
Corollary typable_empty__closed : ∀ t T,
    <{ empty |-- t \in T }> →
    closed t.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

마지막으로 _context\_invariance_를 세웁니다. 이 보조정리는 어떤 타이핑 관계 `Gamma` `|--` `t` ∈ `T`의 증명이 있는데 `Gamma`를 다른 문맥 `Gamma'`으로 바꿔야 하는 경우에 유용합니다. 언제 이렇게 해도 안전할까요? 직관적으로, 적어도 `Gamma'`이 `t`에 자유롭게 나타나는 모든 변수에 `Gamma`와 같은 타입을 부여해야 합니다. 사실 필요한 조건은 이것뿐입니다.

#linked(22)[```coq
Lemma context_invariance : ∀ Gamma Gamma' t T,
     <{ Gamma |-- t \in T }> →
     (∀ x, appears_free_in x t → Gamma x = Gamma' x) →
     <{ Gamma' |-- t \in T }>.
```]
],
  "문맥 불변성 (선택 사항) 3": [
- 마지막 규칙이 `T_App`였다면 `t` `=` `t₁` `t₂`이고, `Gamma` `|--` `t₁` ∈ `T₂` `→` `T`이며 `Gamma` `|--` `t₂` ∈ `T₂`입니다. 한 귀납 가설은 모든 문맥 `Gamma'`에 대해, `Gamma'`이 `t₁`의 자유 변수에 대해 `Gamma`와 일치하면 `Gamma'` 아래에서 `t₁`이 타입 `T₂` `→` `T`를 가진다고 말합니다. `t₂`에 대해서도 비슷한 귀납 가설이 있습니다. `Gamma'`이 `t₁` `t₂`의 모든 자유 변수에 대해 `Gamma`와 일치한다는 가정 아래에서, `t₁` `t₂`도 `Gamma'` 아래에서 타입 `T`를 가짐을 보여야 합니다. `T_App`에 의해 `t₁`과 `t₂`가 각각 `Gamma'` 아래에서 `Gamma` 아래에서와 같은 타입을 가짐을 보이면 충분합니다. 그런데 `t₁`의 자유 변수는 모두 `t₁` `t₂`에서도 자유 변수이고 `t₂`도 마찬가지입니다. 따라서 원하는 결과는 귀납 가설들로부터 따라 나옵니다.
],
  "context_invariance": [
=== 연습문제: 별 3개, 표준, 선택 (context\_invariance) <plf-StlcProp-lab250>

다음 증명을 완성하세요.

#linked(23)[```coq
Proof.
  intros.
  generalize dependent Gamma'.
  induction H as [| ? x₀ ????? | | | |]; intros; auto.
  (* 여기를 채우세요 *) Admitted.
☐
```]
],
  // 추가 연습문제
  "추가 연습문제 1": [
=== 연습문제: 별 1개, 표준, 선택 (progress\_preservation\_statement) <plf-StlcProp-lab252>
],
  "연습문제 progress_preservation_statement": body => body,
  "progress_statement": none,
  "manual_grade_for_progress_preservation_statement": [
#linked(24)[```coq
(* 여기를 채우세요 *)

(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_progress_preservation_statement : option (nat×string) := None.
☐
```]

=== 연습문제: 별 2개, 표준 (stlc\_variation1) <plf-StlcProp-lab253>
],
  "연습문제 stlc_variation1": body => body,
  "추가 연습문제 2": [
```
---------  (ST_Zap)
t --> zap
```

타이핑 규칙은 다음과 같습니다.

```
-----------------  (T_Zap)
Gamma |-- zap ∈ T
```
],
  "추가 연습문제 3": [
`(* 여기를 채우세요 *)`

- 진행

`(* 여기를 채우세요 *)`
],
  "manual_grade_for_stlc_variation1": [
`(* 여기를 채우세요 *)`

#linked(25)[```coq
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_stlc_variation1 : option (nat×string) := None.
☐
```]

=== 연습문제: 별 2개, 표준 (stlc\_variation2) <plf-StlcProp-lab254>

이번에는 다음과 같은 축약 규칙을 가진 새 항 `foo`를 추가한다고 합시다.

```
-----------------  (ST_Foo1)
(\x:A, x) --> foo
```

```
------------  (ST_Foo2)
foo --> true
```

이 규칙이 있을 때 STLC의 다음 성질 중 어떤 것이 여전히 성립할까요? 각 성질에 대해 "여전히 참" 또는 "거짓이 됨"이라고 적으세요. 성질이 거짓이 된다면 반례를 제시하세요.

- `step`의 결정성

`(* 여기를 채우세요 *)`

- 진행

`(* 여기를 채우세요 *)`

- 보존

`(* 여기를 채우세요 *)`

#linked(26)[```coq
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_stlc_variation2 : option (nat×string) := None.
☐
```]

=== 연습문제: 별 2개, 표준 (stlc\_variation3) <plf-StlcProp-lab255>

이번에는 `step` 관계에서 `ST_App1` 규칙을 제거한다고 합시다. 이 규칙이 있을 때 STLC의 다음 성질 중 어떤 것이 여전히 성립할까요? 각 성질에 대해 "여전히 참" 또는 "거짓이 됨"이라고 적으세요. 성질이 거짓이 된다면 반례를 제시하세요.

- `step`의 결정성

`(* 여기를 채우세요 *)`

- 진행

`(* 여기를 채우세요 *)`

- 보존

`(* 여기를 채우세요 *)`

#linked(27)[```coq
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_stlc_variation3 : option (nat×string) := None.
☐
```]

=== 연습문제: 별 2개, 표준, 선택 (stlc\_variation4) <plf-StlcProp-lab256>

이번에는 축약 관계에 다음과 같은 새 규칙을 추가한다고 합시다.

```
----------------------------------  (ST_FunnyIfTrue)
(if true then t₁ else t₂) --> true
```

이 규칙이 있을 때 STLC의 다음 성질 중 어떤 것이 여전히 성립할까요? 각 성질에 대해 "여전히 참" 또는 "거짓이 됨"이라고 적으세요. 성질이 거짓이 된다면 반례를 제시하세요.

- `step`의 결정성

`(* 여기를 채우세요 *)`

- 진행

`(* 여기를 채우세요 *)`

- 보존

`(* 여기를 채우세요 *)`

☐

=== 연습문제: 별 2개, 표준, 선택 (stlc\_variation5) <plf-StlcProp-lab257>

이번에는 타이핑 관계에 다음과 같은 새 규칙을 추가한다고 합시다.

```
Gamma |-- t₁ ∈ Bool->Bool->Bool
      Gamma |-- t₂ ∈ Bool
-------------------------------  (T_FunnyApp)
    Gamma |-- t₁ t₂ ∈ Bool
```

이 규칙이 있을 때 STLC의 다음 성질 중 어떤 것이 여전히 성립할까요? 각 성질에 대해 "여전히 참" 또는 "거짓이 됨"이라고 적으세요. 성질이 거짓이 된다면 반례를 제시하세요.

- `step`의 결정성

`(* 여기를 채우세요 *)`

- 진행

`(* 여기를 채우세요 *)`

- 보존

`(* 여기를 채우세요 *)`

☐

=== 연습문제: 별 2개, 표준, 선택 (stlc\_variation6) <plf-StlcProp-lab258>

이번에는 타이핑 관계에 다음과 같은 새 규칙을 추가한다고 합시다.

```
 Gamma |-- t₁ ∈ Bool
 Gamma |-- t₂ ∈ Bool
----------------------  (T_FunnyApp')
Gamma |-- t₁ t₂ ∈ Bool
```

이 규칙이 있을 때 STLC의 다음 성질 중 어떤 것이 여전히 성립할까요? 각 성질에 대해 "여전히 참" 또는 "거짓이 됨"이라고 적으세요. 성질이 거짓이 된다면 반례를 제시하세요.

- `step`의 결정성

`(* 여기를 채우세요 *)`

- 진행

`(* 여기를 채우세요 *)`

- 보존

`(* 여기를 채우세요 *)`

☐

=== 연습문제: 별 2개, 표준, 선택 (stlc\_variation7) <plf-StlcProp-lab259>

STLC의 타이핑 관계에 다음과 같은 새 규칙을 추가한다고 합시다.

```
--------------------  (T_FunnyAbs)
|-- \x:Bool,t ∈ Bool
```
],
  "연습문제 stlc_variation2": body => body,
  "추가 연습문제 4": none,
  "추가 연습문제 5": [
`(* 여기를 채우세요 *)`

- 진행

`(* 여기를 채우세요 *)`
],
  "추가 연습문제 6": [
`(* 여기를 채우세요 *)`

☐

#linked(28)[```coq
End STLCProp.
```]
],
  // 연습문제: 산술이 있는 STLC
  "연습문제: 산술이 있는 STLC 1": linked(29)[```coq
Module STLCArith.
Import STLC.
```],
  "ty": [
#linked(30)[```coq
Inductive ty : Type :=
  | Ty_Arrow : ty → ty → ty
  | Ty_Nat  : ty.
```]

항에는 자연수 상수와 함께 후속자(successor), 선행자(predecessor), 곱셈, 0 검사를 추가합니다.

#linked(31)[```coq
Inductive tm : Type :=
  | tm_var : string → tm
  | tm_app : tm → tm → tm
  | tm_abs : string → ty → tm → tm
  | tm_const  : nat → tm
  | tm_succ : tm → tm
  | tm_pred : tm → tm
  | tm_mult : tm → tm → tm
  | tm_if₀ : tm → tm → tm → tm.

Notation "<{{ x }}>" := x (x custom stlc_ty).

Notation "( t )" := t (in custom stlc_ty at level 0, t custom stlc_ty) : stlc_scope.
Notation "S -> T" := (Ty_Arrow S T) (in custom stlc_ty at level 99, right associativity) : stlc_scope.

Notation "$( t )" := t (in custom stlc_ty at level 0, t constr) : stlc_scope.

Notation "$( x )" := x (in custom stlc_tm at level 0, x constr, only parsing) : stlc_scope.
Notation "x" := x (in custom stlc_tm at level 0, x constr at level 0) : stlc_scope.
Notation "<{ e }>" := e (e custom stlc_tm at level 200) : stlc_scope.
Notation "( x )" := x (in custom stlc_tm at level 0, x custom stlc_tm) : stlc_scope.

Notation "x y" := (tm_app x y) (in custom stlc_tm at level 10, left associativity) : stlc_scope.
Notation "\ x : t , y" :=
  (tm_abs x t y) (in custom stlc_tm at level 200, x global,
                     t custom stlc_ty,
                     y custom stlc_tm at level 200,
                     left associativity).
Coercion tm_var : string >-> tm.
Arguments tm_var _%_string.

Notation "'Nat'" := Ty_Nat (in custom stlc_ty at level 0).
Notation "'succ' x" := (tm_succ x) (in custom stlc_tm at level 10,
                                     x custom stlc_tm at level 0) : stlc_scope.
Notation "'pred' x" := (tm_pred x) (in custom stlc_tm at level 10,
                                     x custom stlc_tm at level 0) : stlc_scope.
Notation "x * y" := (tm_mult x y) (in custom stlc_tm at level 95,
                                      right associativity) : stlc_scope.
Notation "'if₀' x 'then' y 'else' z" :=
  (tm_if₀ x y z) (in custom stlc_tm at level 0,
                    x custom stlc_tm at level 0,
                    y custom stlc_tm at level 0,
                    z custom stlc_tm at level 0) : stlc_scope.

Coercion tm_const : nat >-> tm.
```]
],
  "연습문제: 산술이 있는 STLC 2": [
STLC와 같은 규칙과 항부터 시작해서 STLCArith의 핵심 정의를 채우세요. 그런 다음 우리가 제시하는 핵심 보조정리와 정리를 증명하세요. 앞에서와 마찬가지로 보조 보조정리를 정의하고 증명해야 할 것입니다.

"Reserved Notation", "Notation", "Hint Constructors"도 채워 넣어야 합니다.

힌트: "STLC.tm" found instead of term "tm"이라는 오류가 나오면, Rocq가 STLCArith의 새 표기법 대신 예를 들어 subst의 옛 표기법을 가져오고 있는 것입니다. 따라서 그 표기법을 사용하기 전에 옛 표기법을 새 표기법으로 덮어써야 합니다.
],
  "subst": [
==== 연습문제: 별 5개, 표준 (STLCArith.subst) <plf-StlcProp-lab261>

#linked(32)[```coq
Fixpoint subst (x : string) (s : tm) (t : tm) : tm
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
```]

(이 정의를 채워 넣을 때에는 정의 끝의 마침표를 지우고 다음을 덧붙여야 합니다.

```
    where "'[' x ':=' s ']' t" := (subst x s t) (in custom stlc_tm).
```

정의를 채워 넣을 때 이렇게 하면 됩니다.)

#linked(33)[```coq
Inductive value : tm → Prop :=
  (* 여기를 채우세요 *)
.

Hint Constructors value : core.


Inductive step : tm → tm → Prop :=
  (* 여기를 채우세요 *)
where "t '-->' t'" := (step t t').

Notation multistep := (multi step).
Notation "t₁ '-->*' t₂" := (multistep t₁ t₂) (at level 40).

Hint Constructors step : core.

(* 예제 *)

Example Nat_step_example : ∃ t,
<{(\x: Nat, \y: Nat, x × y ) $(3) $(2) }> -->* t.
Proof. (* 여기를 채우세요 *) Admitted.


(* 타이핑 *)

Definition context := partial_map ty.

Inductive has_type : context → tm → ty → Prop :=
  (* 여기를 채우세요 *)
where "<{ Gamma '|--' t '∈' T }>" := (has_type Gamma t T).

Hint Constructors has_type : core.

(* 예제 *)

Example Nat_typing_example :
   <{ empty |-- ( \x: Nat, \y: Nat, x × y ) $(3) $(2) \in Nat }>.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

=== 기술적인 정리들 <plf-StlcProp-lab262>
],
  "weakening 2": [
==== 연습문제: 별 4개, 표준 (STLCArith.weakening) <plf-StlcProp-lab263>

#linked(34)[```coq
Lemma weakening : ∀ Gamma Gamma' t T,
     includedin Gamma Gamma' →
     <{ Gamma  |-- t \in T }> →
     <{ Gamma' |-- t \in T }>.
Proof. (* 여기를 채우세요 *) Admitted.

(* 여기를 채우세요 *)
☐
```]

```coq
(* 보존 *)
(* 힌트: 앞에서 사용한 것과 같은 보조 보조정리들을 정의하고 증명해야 합니다 *)
```

==== 연습문제: 별 4개, 표준 (STLCArith.preservation) <plf-StlcProp-lab264>

#linked(35)[```coq
Theorem preservation : ∀ t t' T,
  <{ empty |-- t \in T }> →
  t --> t'  →
  <{ empty |-- t' \in T }>.
Proof with eauto. (* 여기를 채우세요 *) Admitted.
☐
```]

```coq
(* 진행 *)
```

==== 연습문제: 별 4개, 표준 (STLCArith.progress) <plf-StlcProp-lab265>

#linked(36)[```coq
Theorem progress : ∀ t T,
  <{ empty |-- t \in T }> →
  value t ∨ ∃ t', t --> t'.
Proof with eauto. (* 여기를 채우세요 *) Admitted.
☐
```]

#linked(37)[```coq
End STLCArith.

(* 2026-08-24 09:57 *)
```]
],
)

#stlcprop(..side(ids, parts))

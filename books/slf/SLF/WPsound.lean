import VersoManual
import SFVerso
import SLF.WPsound.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "WPsound: 최약 사전 조건 생성기의 건전성" =>
%%%
tag := "WPsound"
file := "WPsound"
number := false
%%%

```coq (links := 1)
Set Implicit Arguments.
From SLF Require Import WPsem WPgen.
Import WPgenRec.

Implicit Types f : var.
Implicit Types b : bool.
Implicit Types v : val.
Implicit Types h : heap.
Implicit Types P : Prop.
Implicit Types H : hprop.
Implicit Types Q : val→hprop.
```

# 더 자세한 내용
%%%
tag := "WPsound-lab376"
file := "More-Details"
number := false
%%%

이 장에서는 `wpgen`의 건전성 증명을 전개합니다. 핵심 정리는 임의의 항과 사후 조건에 대해 (빈 치환 문맥에서의) `wpgen`이 `wp`를 함축하는 식을 내놓는다는 것입니다. 형식적으로 쓰면 `wpgen` `nil` `t` `Q` `==>` `wp` `t` `Q`입니다. 이번 "더 자세한 내용" 절에는 이 정리의 증명이 들어 있습니다. "선택 사항" 절에서는 치환의 순서 바꾸기와 관련된 기술적인 보조정리 두 개의 증명을 자세히 다룹니다. 이 장은 건너뛰어도 괜찮습니다.

## 술어 `formula_sound`의 정의
%%%
tag := "WPsound-lab377"
number := false
%%%

우리가 `wpgen`에 대해 세우려는 건전성 정리는 다음과 같습니다.

```coq
Parameter wpgen_sound : ∀ E t Q,
  wpgen E t Q ==> wp (isubst E t) Q.
```

증명을 자세히 살펴보기 전에, 증명 의무와 귀납 가설을 읽기 쉽도록 건전성 정리의 진술을 다시 표현해 봅시다. 이를 위해 술어 `formula_sound` `t` `F`를 도입하고 "F는 t에 대해 건전한 식이다"라고 읽습니다. 이 술어는 `F`가 `wp` `t`를 함축하는 최약 사전 조건 스타일의 식이라는 뜻입니다. 형식적으로는 다음과 같습니다.

```coq (links := 2)
Definition formula_sound (t:trm) (F:formula) : Prop :=
  ∀ Q, F Q ==> wp t Q.
```

`formula_sound`를 사용하면 `wpgen`의 건전성 정리를 다음과 같이 다시 쓸 수 있습니다.

```coq
Parameter wpgen_sound : ∀ E t,
  formula_sound (isubst E t) (wpgen E t).
```

건전성 정리 `wpgen_sound`는 `t`에 대한 귀납법으로 증명합니다. 이 귀납적 증명의 각 경우는 항 구성 요소 하나에 대응합니다. 각 항 구성 요소마다 보조정리 두 개를 활용해야 합니다. 첫 번째 보조정리는 모든 항 구성 요소에 공통이며 `mkstruct_sound`라고 부르는데, `wpgen`의 정의에 `mkstruct`가 들어 있어도 건전하다는 것을 논증하는 데 쓰입니다. 두 번째 보조정리는 항 구성 요소마다 따로 있습니다. 예를 들어 보조정리 `wpgen_sound_seq`의 꼴은 `formula_sound` `(trm_seq` `t₁` `t₂)` `(wpgen_seq` `F₁` `F₂)`입니다. 다음으로 `wpgen_sound_seq`의 진술 방법과 증명 방법을 자세히 설명한 뒤, `wpgen_sound`의 귀납법에 의한 증명을 마무리하는 데 유용한 나머지 보조 보조정리들을 소개합니다.

## 순차의 경우의 건전성
%%%
tag := "WPsound-lab378"
number := false
%%%

건전성 정리 `wpgen_sound`를 `t`가 `trm_seq` `t₁` `t₂` 꼴인 특정한 경우로 특수화해 봅시다. 해당 진술은 다음과 같습니다.

```coq (links := 3)
Parameter wpgen_sound_seq_1 : ∀ E t₁ t₂,
  formula_sound (isubst E (trm_seq t₁ t₂))
                (wpgen E (trm_seq t₁ t₂)).
```

잠시 `mkstruct`는 무시해 봅시다. 즉, `wpgen`이 `mkstruct` 없이 정의되어 있다고 칩시다. 이 가정 아래에서 `wpgen` `E` `(trm_seq` `t₁` `t₂)`는 `wpgen_seq` `(wpgen` `E` `t₁)` `(wpgen` `E` `t₂)`로 평가됩니다. 또한 식 `isubst` `E` `(trm_seq` `t₁` `t₂)`는 `trm_seq` `(isubst` `E` `t₁)` `(isubst` `E` `t₂)`로 평가됩니다. 따라서 세워야 할 건전성 진술은 다음과 같이 다시 쓸 수 있습니다.

```coq (links := 4)
Parameter wpgen_sound_seq_2 : ∀ E t₁ t₂,
  formula_sound (trm_seq (isubst E t₁) (isubst E t₂))
                (wpgen_seq (wpgen E t₁) (wpgen E t₂)).
```

귀납 가설에 의해 `wpgen` `E` `t₁`이 `isubst` `E` `t₁`에 대해 건전한 식이고, 마찬가지로 `wpgen` `E` `t₂`가 `isubst` `E` `t₂`에 대해 건전한 식이라고 가정할 수 있습니다. 따라서 귀납법의 일부로 실제로 증명해야 하는 것은 다음과 같습니다.

```coq (links := 5)
Parameter wpgen_sound_seq_3 : ∀ E t₁ t₂,
  formula_sound (isubst E t₁) (wpgen E t₁) →
  formula_sound (isubst E t₂) (wpgen E t₂) →
  formula_sound (trm_seq (isubst E t₁) (isubst E t₂))
                (wpgen_seq (wpgen E t₁) (wpgen E t₂)).
```

위 진술에서 `isubst` `E` `t₁`을 `t₁'`으로, `wpgen` `t₁`을 `F₁`으로 추상화하고, 마찬가지로 `isubst` `E` `t₂`를 `t₂'`으로, `wpgen` `t₂`를 `F₂`로 추상화해 봅시다. 그러면 진술은 다음과 같이 바뀝니다.

```coq (links := 6)
Lemma wpgen_seq_sound : ∀ t₁' t₂' F₁ F₂,
  formula_sound t₁' F₁ →
  formula_sound t₂' F₂ →
  formula_sound (trm_seq t₁' t₂') (wpgen_seq F₁ F₂).
```

이 진술은 `wpgen_seq` 정의의 정확성의 핵심을 담고 있습니다. 이제 이것을 증명해 봅시다.

```coq (links := 7)
Proof using.
  introv S₁ S₂.
  (* 건전성 진술을 드러냅니다 *)
  unfolds formula_sound.
  (* 사후 조건 Q를 하나 생각합니다 *)
  intros Q.
  (* wpgen_seq F1 F2를 드러냅니다. 이는 F1 (fun v ⇒ F2 Q)로 정의되어 있습니다. *)
  unfolds wpgen_seq.
  (* 함축의 추이성에 의해 *)
  applys himpl_trans.
  (* 순차에 대한 wp 스타일 추론 규칙을 적용합니다:
     wp t1 (fun v ⇒ wp t2 Q) ==> wp (trm_seq t1 t2) Q. *)
  2:{ applys wp_seq. }
  (* 귀납 가설을 활용해 마무리합니다 *)
  { applys himpl_trans.
    { applys S₁. }
    { applys wp_conseq. intros v. applys S₂. } }
Qed.
```

## 나머지 항 구성 요소에 대한 건전성
%%%
tag := "WPsound-lab379"
number := false
%%%

마찬가지로, 나머지 모든 언어 구성 요소에 대해서도 `formula_sound`에 관한 보조정리를 진술하고 증명합니다. 증명의 세부 사항은 건너뛰어도 됩니다. 여기서 가장 흥미로운 것은 진술들이 따르는 패턴입니다.

```coq (links := 8)
Lemma wpgen_val_sound : ∀ v,
  formula_sound (trm_val v) (wpgen_val v).
Proof using. intros. intros Q. unfolds wpgen_val. applys wp_val. Qed.

Lemma wpgen_let_sound : ∀ F₁ F2of x t₁ t₂,
  formula_sound t₁ F₁ →
  (∀ v, formula_sound (subst x v t₂) (F2of v)) →
  formula_sound (trm_let x t₁ t₂) (wpgen_let F₁ F2of).
Proof using.
  introv S₁ S₂. intros Q. unfolds wpgen_let. applys himpl_trans_r wp_let.
  applys himpl_trans S₁. applys wp_conseq. intros v. applys S₂.
Qed.

Lemma wpgen_if_sound : ∀ F₁ F₂ t₀ t₁ t₂,
  formula_sound t₁ F₁ →
  formula_sound t₂ F₂ →
  formula_sound (trm_if t₀ t₁ t₂) (wpgen_if t₀ F₁ F₂).
Proof using.
  introv S₁ S₂. intros Q. unfold wpgen_if. xpull. intros b →.
  applys himpl_trans_r wp_if. case_if. { applys S₁. } { applys S₂. }
Qed.

Lemma wpgen_app_sound : ∀ t,
  formula_sound t (wpgen_app t).
Proof using.
  intros t Q. unfold wpgen_app. xpull. intros H M. rewrite wp_equiv. apply M.
Qed.

Lemma wpgen_fail_sound : ∀ t,
  formula_sound t wpgen_fail.
Proof using. intros. intros Q. unfold wpgen_fail. xpull. Qed.

Lemma wpgen_fun_sound : ∀ x t₁ Fof,
  (∀ vx, formula_sound (subst x vx t₁) (Fof vx)) →
  formula_sound (trm_fun x t₁) (wpgen_fun Fof).
Proof using.
  introv M. intros Q. unfolds wpgen_fun. applys himpl_hforall_l (val_fun x t₁).
  xchange hwand_hpure_l.
  { intros. applys himpl_trans_r. { applys* wp_app_fun. } { applys* M. } }
  { applys wp_fun. }
Qed.

Lemma wpgen_fix_sound : ∀ f x t₁ Fof,
  (∀ vf vx, formula_sound (subst x vx (subst f vf t₁)) (Fof vf vx)) →
  formula_sound (trm_fix f x t₁) (wpgen_fix Fof).
Proof using.
  introv M. intros Q. unfolds wpgen_fix.
  applys himpl_hforall_l (val_fix f x t₁). xchange hwand_hpure_l.
  { intros. applys himpl_trans_r. { applys* wp_app_fix. } { applys* M. } }
  { applys wp_fix. }
Qed.
```

다음은 지역 함수 정의 안으로는 재귀하지 않는 버전의 `wpgen`의 건전성을 세우는 추가 보조정리들입니다.

```coq (links := 9)
Lemma wpgen_fun_val_sound : ∀ x t,
  formula_sound (trm_fun x t) (wpgen_val (val_fun x t)).
Proof using. intros. intros Q. unfolds wpgen_val. applys wp_fun. Qed.

Lemma wpgen_fix_val_sound : ∀ f x t,
  formula_sound (trm_fix f x t) (wpgen_val (val_fix f x t)).
Proof using. intros. intros Q. unfolds wpgen_val. applys wp_fix. Qed.
```

## 술어 변환기 `mkstruct`의 건전성
%%%
tag := "WPsound-lab380"
number := false
%%%

앞에서는 `wpgen`이 만들어 내는 식의 맨 앞에 `mkstruct`가 있다는 사실을 무시했습니다. 이제 식에 `mkstruct`를 끼워 넣어도 그 건전성이 보존됨을 보이겠습니다. 다시 말해, 식 `F`가 `t`에 대한 타당한 최약 사전 조건이면 `mkstruct` `F`도 그렇습니다.

```coq
Lemma mkstruct_sound : ∀ t F,
  formula_sound t F →
  formula_sound t (mkstruct F).
```

이 결과를 증명하려면 먼저 `mkstruct`가 `wp` `t` 꼴의 어떤 식의 의미에도 영향을 주지 않는 술어 변환기라는 것을 보여야 합니다. 직관적으로 말하면, `mkstruct`는 분리 논리의 구조 규칙을 적용할 수 있게 해 주는 장치입니다. 그런데 식 `wp` `t`는 모든 구조 규칙을 _본래부터_ 만족합니다. 그러므로 `wp` `t`를 `mkstruct` 호출로 감싸도 그 표현력이 늘어나지도 (줄어들지도) 않습니다.

```coq (links := 10)
Lemma mkstruct_wp : ∀ t,
  mkstruct (wp t) = (wp t).
Proof using.
  intros. applys fun_ext_1. intros Q. applys himpl_antisym.
  { unfold mkstruct. xpull. intros H Q' M. applys wp_conseq_frame M. xsimpl. }
  { applys mkstruct_erase. }
Qed.
```

이제 원하던 결과 `mkstruct_sound`를 증명할 준비가 되었습니다.

```coq (links := 11)
Lemma mkstruct_sound : ∀ t F,
  formula_sound t F →
  formula_sound t (mkstruct F).
Proof using.
  introv M. unfolds formula_sound. intros Q.
  rewrite <- mkstruct_wp. applys mkstruct_monotone. applys M.
Qed.
```

같은 결과에 대한 또 다른, 더 저수준의 증명은 `mkstruct`의 정의를 펼쳐 드러내고 `wp`에 대한 귀결-프레임 규칙을 활용합니다.

```coq (links := 12)
Lemma mkstruct_sound' : ∀ t F,
  formula_sound t F →
  formula_sound t (mkstruct F).
Proof using.
  introv M. unfolds formula_sound.
  (* 사후 조건 Q를 하나 생각합니다 *)
  intros Q.
  (* mkstruct의 정의를 드러냅니다 *)
  unfolds mkstruct.
  (* mkstruct의 정의에서 양화된 Q'를 꺼냅니다 *)
  xsimpl. intros Q'.
  (* ∀ Q, F Q ==> wp t Q에 대한 가정을 활용합니다 *)
  xchange (M Q').
  (* wp에 대한 구조 규칙을 써서 마무리합니다. *)
  applys wp_ramified.
Qed.
```

`mkstruct`의 또 다른 흥미로운 성질은 멱등성입니다. 즉, `mkstruct` `(mkstruct` `F)` `=` `mkstruct` `F`가 성립합니다. 멱등성은 술어 `mkstruct`를 두 번 이상 적용해도 한 번만 적용했을 때보다 표현력이 늘어나지 않는다는 뜻입니다.

직관적으로, 멱등성은 특히 다음 사실을 반영합니다. 귀결 규칙을 두 번 중첩해 적용한 것은 (함축의 추이성 덕분에) 언제나 그 규칙을 한 번 적용한 것으로 합칠 수 있고, 마찬가지로 프레임 규칙을 두 번 중첩해 적용한 것도 언제나 그 규칙을 한 번 적용한 것으로 합칠 수 있습니다(`H₁`을 프레임으로 둔 다음 `H₂`를 프레임으로 두는 것은 `H₁` `\*` `H₂`를 프레임으로 두는 것과 동치입니다).

### 연습문제: 별 3개, 표준, 특히 유용 (mkstruct\_idempotent)
%%%
tag := "WPsound-lab381"
number := false
%%%

`mkstruct`의 멱등성 증명을 완성하세요. 힌트: `xpull`과 `xsimpl`을 활용하세요.

```coq (links := 13)
Lemma mkstruct_idempotent : ∀ F,
  mkstruct (mkstruct F) = mkstruct F.
Proof using.
  intros. apply fun_ext_1. intros Q. applys himpl_antisym.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 반복 치환의 성질을 담은 보조정리
%%%
tag := "WPsound-lab382"
number := false
%%%

`wpgen`의 건전성 증명에서는 반복 치환 함수 `isubst`의 기본 성질 두 가지를 활용해야 합니다. 첫 번째 성질은 빈 문맥에 대한 치환이 항등 함수라는 것입니다. 이 결과는 건전성 정리의 최종 진술을 깔끔하게 다듬는 데 쓸모가 있습니다.

```coq (links := 14)
Parameter isubst_nil : ∀ t,
  isubst nil t = t.
```

두 번째 성질은 문맥 `(x,v)::E`에 대한 치환이 문맥 `rem` `x` `E`에 대한 치환을 한 다음 `subst` `x` `v` 치환을 하는 것과 같다는 것입니다. 이 두 번째 성질은 let 바인딩의 경우를 다루는 데 필요합니다.

```coq (links := 15)
Parameter isubst_rem : ∀ x v E t,
  isubst ((x,v)::E) t = subst x v (isubst (rem x E) t).
```

이 두 보조정리의 증명은 꽤 기술적이고 이 강의에서는 크게 흥미롭지 않습니다. 증명은 이 장 끝 부분의 "선택 사항"에서 찾아볼 수 있습니다.

## `wpgen` 건전성 증명의 주 귀납법
%%%
tag := "WPsound-lab383"
number := false
%%%

드디어 `wpgen` `E` `t`의 건전성을 세울 준비가 되었습니다. 앞서 예고한 대로, 증명은 `t`에 대한 구조적 귀납법으로 진행합니다. 각 항 구성 요소마다 증명은 두 단계로 이루어집니다.

* 먼저 보조정리 `mkstruct_sound`를 호출해 `wpgen`이 만들어 낸 맨 앞의 `mkstruct`가 건전함을 정당화하고,

* 다음으로 해당 항 구성 요소에 특화된 건전성 보조정리를 호출합니다. 예를 들어 순차라면 `wpgen_seq_sound`를 호출합니다.

```coq (links := 16)
Lemma wpgen_sound_induct : ∀ E t,
  formula_sound (isubst E t) (wpgen E t).
Proof using.
  intros. gen E. induction t; intros; simpl;
   applys mkstruct_sound. (* 모든 경우에 공통 *)
  { applys wpgen_val_sound. }
  { rename v into x. unfold wpgen_var. case_eq (lookup x E).
    { intros v EQ. applys wpgen_val_sound. }
    { intros N. applys wpgen_fail_sound. } }
  { applys wpgen_fun_sound.
     { intros vx. rewrite <- isubst_rem. applys IHt. } }
  { introv IH. applys wpgen_fix_sound IH.
    { intros vf vx. rewrite <- isubst_rem_2. applys IHt. } }
  { applys wpgen_app_sound. }
  { applys wpgen_seq_sound. { applys IHt1. } { applys IHt2. } }
  { rename v into x. applys wpgen_let_sound.
    { applys IHt1. }
    { intros v. rewrite <- isubst_rem. applys IHt2. } }
  { applys wpgen_if_sound. { applys IHt2. } { applys IHt3. } }
Qed.
```

## 닫힌 항에 대한 `wpgen` 건전성의 진술
%%%
tag := "WPsound-lab384"
number := false
%%%

닫힌 항 `t`에 대해서는 문맥 `E`를 `nil`로 인스턴스화하고, `isubst` `nil` `t`는 `t`로 단순화됩니다. 이로부터 `wpgen`에 대한 주 건전성 진술을 이끌어 냅니다.

```coq (links := 17)
Lemma wpgen_sound : ∀ t Q,
  wpgen nil t Q ==> wp t Q.
Proof using.
  introv M. lets N: (wpgen_sound nil t). rewrite isubst_nil in N. applys* N.
Qed.
```

보조정리 `triple_of_wpgen`은 삼중쌍에 나타나는 주어진 프로그램 `t`에 대해 `wpgen`의 첫 평가를 일으킵니다.

```coq (links := 18)
Lemma triple_of_wpgen : ∀ t H Q,
  H ==> wpgen nil t Q →
  triple t H Q.
Proof using.
  introv M. rewrite <- wp_equiv. xchange M. applys wpgen_sound.
Qed.
```

보조정리 `triple_app_fun_from_wpgen`은 택틱 `xwp` 구현의 핵심입니다. 이 보조정리는 triple\_of\_wpgen\]을 함수 적용에 대한 삼중쌍을 세우는 데 맞게 특수화한 버전입니다. 본질적으로 이 보조정리는 규칙 `triple_app_fun`을 다시 표현한 것이지만, 함수 본문에 대해 `wpgen`의 평가를 일으킨다는 점이 다릅니다.

```coq (links := 19)
Lemma triple_app_fun_from_wpgen : ∀ v₁ v₂ x t₁ H Q,
  v₁ = val_fun x t₁ →
  H ==> wpgen ((x,v₂)::nil) t₁ Q →
  triple (trm_app v₁ v₂) H Q.
Proof using.
  introv M₁ M₂. applys triple_app_fun M₁.
  asserts_rewrite (subst x v₂ t₁ = isubst ((x,v₂)::nil) t₁).
  { rewrite isubst_rem. rewrite* isubst_nil. }
  rewrite <- wp_equiv. xchange M₂. applys wpgen_sound_induct.
Qed.
```

보조정리 `triple_app_fix_from_wpgen`도 비슷하지만 재귀 함수를 다룹니다.

```coq (links := 20)
Lemma triple_app_fix_from_wpgen : ∀ v₁ v₂ f x t₁ H Q,
  v₁ = val_fix f x t₁ →
  H ==> wpgen ((f,v₁)::(x,v₂)::nil) t₁ Q →
  triple (trm_app v₁ v₂) H Q.
Proof using.
  introv M₁ M₂. applys triple_app_fix M₁.
  asserts_rewrite (subst x v₂ (subst f v₁ t₁)
                 = isubst ((f,v₁)::(x,v₂)::nil) t₁).
  { rewrite isubst_rem_2. rewrite* isubst_nil. }
  rewrite <- wp_equiv. xchange M₂. applys wpgen_sound_induct.
Qed.
```

# 선택 사항
%%%
tag := "WPsound-lab385"
file := "Optional-Material"
number := false
%%%

## 반복 치환의 성질에 대한 증명
%%%
tag := "WPsound-lab386"
number := false
%%%

```coq (links := 21)
Module IsubstProp.

Open Scope liblist_scope.

Implicit Types E : ctx.
```

`isubst` `E` `t`는 연관 리스트 `E`에 있는 모든 바인딩을 항 `t`에 다중 치환한 것을 나타낸다는 것을 떠올려 봅시다. `wpgen`의 건전성 증명과 그 따름정리 `triple_app_fun_from_wpgen`의 증명은 반복 치환의 두 가지 핵심 성질에 기대는데, 이 성질들은 `isubst_nil`과 `isubst_rem`이라는 보조정리에 담겨 있으며 아래에서 진술하고 증명합니다.

```coq
isubst nil t = t

subst x v (isubst (rem x E) t) = isubst ((x,v)::E) t
```

첫 번째 보조정리는 귀납법으로 간단히 증명됩니다. TLC 택틱 `fequals`는 Rocq의 택틱 `f_equal`을 강화한 변형입니다.

```coq (links := 22)
Lemma isubst_nil : ∀ t,
  isubst nil t = t.
Proof using.
  intros t. induction t; simpl; fequals.
Qed.
```

두 번째 보조정리는 증명하기가 훨씬 까다롭습니다. 두 문맥 `E₁`과 `E₂`가 "동치인 문맥"이라는 개념을 도입하고, 동치인 두 문맥에 대한 치환이 같은 결과를 낸다는 것을 논증합니다. 그런 다음 "정의역이 서로소인 문맥"이라는 개념을 도입하고, `E₁`과 `E₂`가 서로소이면 `isubst` `(E₁` `++` `E₂)` `t` `=` `isubst` `E₁` `(isubst` `E₂` `t)`임을 논증합니다.

시작하기 전에, 변수 동등성에 대한 경우 분석을 도와주는 택틱 `case_var`를 설명하고, 바인딩 하나를 제거한 문맥에서 조회한 결과를 기술하는 보조 보조정리를 증명합니다. 이 택틱은 `LibSepVar.v` 파일에 다음과 같이 정의되어 있습니다.

```coq
Tactic Notation "case_var" :=
  repeat rewrite var_eq_spec in *; repeat case_if.
```

택틱 `case_var*`는 `case_var` 다음에 자동화(본질적으로 `eauto`)를 실행하는 것의 약칭입니다.

핵심 보조 보조정리 하나는 `subst`와 `isubst`를 연결합니다.

```coq (links := 23)
Lemma subst_eq_isubst_one : ∀ x v t,
  subst x v t = isubst ((x,v)::nil) t.
Proof using.
  intros. induction t; simpl.
  { fequals. }
  { case_var*. }
  { fequals. case_var*. { rewrite* isubst_nil. } }
  { fequals. case_var; try case_var; simpl; try case_var;
              try rewrite isubst_nil; auto. }
  { fequals*. }
  { fequals*. }
  { fequals*. case_var*. { rewrite* isubst_nil. } }
  { fequals*. }
Qed.
```

제거한 문맥에서의 조회에 관한 보조정리입니다.

```coq (links := 24)
Lemma lookup_rem : ∀ x y E,
  lookup x (rem y E) = if var_eq x y then None else lookup x E.
Proof using.
  intros. induction E as [|(z,v) E'].
  { simpl. case_var*. }
  { simpl. case_var*; simpl; case_var*. }
Qed.
```

이어 붙인 문맥에서의 제거에 관한 보조정리입니다.

```coq (links := 25)
Lemma rem_app : ∀ x E₁ E₂,
  rem x (E₁ ++ E₂) = rem x E₁ ++ rem x E₂.
Proof using.
  intros. induction E₁ as [|(y,w) E₁']; rew_list; simpl. { auto. }
  { case_var*. { rew_list. fequals. } }
Qed.
```

동치인 문맥의 정의입니다.

```coq (links := 26)
Definition ctx_equiv E₁ E₂ :=
  ∀ x, lookup x E₁ = lookup x E₂.
```

제거가 동치를 보존한다는 사실입니다.

```coq (links := 27)
Lemma ctx_equiv_rem : ∀ x E₁ E₂,
  ctx_equiv E₁ E₂ →
  ctx_equiv (rem x E₁) (rem x E₂).
Proof using.
  introv M. unfolds ctx_equiv. intros y.
  do 2 rewrite lookup_rem. case_var*.
Qed.
```

동치인 문맥에 대한 치환이 같은 결과를 낸다는 사실입니다.

```coq (links := 28)
Lemma isubst_ctx_equiv : ∀ t E₁ E₂,
  ctx_equiv E₁ E₂ →
  isubst E₁ t = isubst E₂ t.
Proof using.
  hint ctx_equiv_rem.
  intros t. induction t; introv EQ; simpl; fequals*.
  { rewrite EQ. auto. }
Qed.
```

서로소인 문맥의 정의입니다.

```coq (links := 29)
Definition ctx_disjoint E₁ E₂ :=
  ∀ x v₁ v₂, lookup x E₁ = Some v₁ → lookup x E₂ = Some v₂ → False.
```

제거는 서로소임을 보존합니다.

```coq (links := 30)
Lemma ctx_disjoint_rem : ∀ x E₁ E₂,
  ctx_disjoint E₁ E₂ →
  ctx_disjoint (rem x E₁) (rem x E₂).
Proof using.
  introv D. intros y v₁ v₂ K₁ K₂. rewrite lookup_rem in *.
  case_var. applys* D K₁ K₂.
Qed.
```

서로소인 두 문맥 `E₁`과 `E₂`를 이어 붙인 것에서의 조회는, `E₁`에서의 조회가 성공하면 그 결과와 같고, 그렇지 않으면 `E₂`에서의 조회와 같습니다.

```coq (links := 31)
Lemma lookup_app : ∀ x E₁ E₂,
  lookup x (E₁ ++ E₂) = match lookup x E₁ with
                        | None ⇒ lookup x E₂
                        | Some v ⇒ Some v
                        end.
Proof using.
  introv. induction E₁ as [|(y,w) E₁']; rew_list; simpl; intros.
  { auto. }
  { case_var*. }
Qed.
```

핵심 귀납법은 `isubst`가 문맥 이어 붙이기에 대해 분배된다는 것을 보여 줍니다.

```coq (links := 32)
Lemma isubst_app : ∀ t E₁ E₂,
  isubst (E₁ ++ E₂) t = isubst E₂ (isubst E₁ t).
Proof using.
  hint ctx_disjoint_rem.
  intros t. induction t; simpl; intros.
  { fequals. }
  { rename v into x. rewrite* lookup_app.
    case_eq (lookup x E₁); introv K₁; case_eq (lookup x E₂); introv K₂; auto.
    { simpl. rewrite* K₂. }
    { simpl. rewrite* K₂. } }
  { fequals. rewrite* rem_app. }
  { fequals. do 2 rewrite* rem_app. }
  { fequals*. }
  { fequals*. }
  { fequals*. { rewrite* rem_app. } }
  { fequals*. }
Qed.
```

다음 보조정리는 문맥들의 정의역이 서로소이면 치환에서 이어 붙이는 순서가 상관없다는 것입니다.

```coq (links := 33)
Lemma isubst_app_swap : ∀ t E₁ E₂,
  ctx_disjoint E₁ E₂ →
  isubst (E₁ ++ E₂) t = isubst (E₂ ++ E₁) t.
Proof using.
  introv D. applys isubst_ctx_equiv. applys* ctx_disjoint_equiv_app.
Qed.
```

마침내 원하던 `isubst`의 성질을 이끌어 냅니다.

```coq (links := 34)
Lemma isubst_rem : ∀ x v E t,
  isubst ((x, v)::E) t = subst x v (isubst (rem x E) t).
Proof using.
  intros. rewrite subst_eq_isubst_one. rewrite <- isubst_app.
  rewrite isubst_app_swap.
  { applys isubst_ctx_equiv. intros y. rew_list. simpl. case_var*.
    { rewrite lookup_rem. case_var*. } }
  { intros y v₁ v₂ K₁ K₂. simpls. case_var.
    { subst. rewrite lookup_rem in K₁. case_var*. } }
Qed.
```

`wpgen`의 건전성 증명에서 재귀 함수를 다루는 데 유용한 변형 보조정리도 증명합니다.

```coq (links := 35)
Lemma isubst_rem_2 : ∀ f x vf vx E t,
    isubst ((f,vf)::(x,vx)::E) t
  = subst x vx (subst f vf (isubst (rem x (rem f E)) t)).
Proof using.
  intros. do 2 rewrite subst_eq_isubst_one. do 2 rewrite <- isubst_app.
  rewrite isubst_app_swap.
  { applys isubst_ctx_equiv. intros y. rew_list. simpl.
    do 2 rewrite lookup_rem. case_var*. }
  { intros y v₁ v₂ K₁ K₂. rew_listx in *. simpls.
    do 2 rewrite lookup_rem in K₁. case_var. }
Qed.

End IsubstProp.

(* 2026-08-24 10:09 *)
```

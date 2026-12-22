import VersoManual
import SFVerso
import PLF.StlcProp.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "StlcProp: STLC의 성질" =>
%%%
tag := "StlcProp"
file := "StlcProp"
number := false
%%%

```coq (links := 1)
Set Warnings "-notation-overridden,-parsing,-deprecated-hint-without-locality".
From PLF Require Import Maps.
From PLF Require Import Types.
From PLF Require Import Stlc.
From PLF Require Import Smallstep.
Set Default Goal Selector "!".
Module STLCProp.
Import STLC.
```

이 장에서는 단순 타입 람다 계산법(STLC)의 기본 이론, 특히 타입 안전성 정리를 전개합니다.

# 정준형
%%%
tag := "StlcProp-lab233"
file := "Canonical-Forms"
number := false
%%%

{ref "Types"}[Types] 장의 아주 간단한 언어에서 보았듯이, 축약과 타입의 기본 성질을 세우는 첫 단계는 각 타입에 속하는 가능한 _정준형(canonical forms)_, 즉 타입이 올바른 값을 밝히는 것입니다. `Bool`의 경우 이번에도 불리언 값 `true`와 `false`이고, 화살표 타입의 경우에는 람다 추상화입니다.

형식적으로 말하면, 이 보조정리들은 타입이 올바를 뿐 아니라 _닫힌_ 항, 즉 빈 문맥에서 타입이 올바른 항에 대해서만 필요합니다.

```coq (links := 2)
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
```

# 진행
%%%
tag := "StlcProp-lab234"
file := "Progress"
number := false
%%%

_진행(progress)_ 정리는 닫혀 있고 타입이 올바른 항이 막혀 있지 않다는 것, 즉 타입이 올바른 항은 값이거나 한 단계 축약될 수 있다는 것을 말해 줍니다. 증명은 {ref "Types"}[Types] 장에서 본 진행 증명을 비교적 간단하게 확장한 것입니다. 먼저 증명을 말로 제시한 다음 형식적인 버전을 제시합니다.

```coq (links := 3)
Theorem progress : ∀ t T,
  <{ empty |-- t \in T }> →
  value t ∨ ∃ t', t --> t'.
```

_증명_: `|--` `t` ∈ `T`의 유도에 대한 귀납법으로 증명합니다.

* 빈 문맥에서 변수는 결코 타입이 올바를 수 없으므로, 유도의 마지막 규칙은 `T_Var`일 수 없습니다.

* `T_True`, `T_False`, `T_Abs` 경우는 자명합니다. 이 경우들 각각에서 규칙을 살펴보면 `t`가 값임을 알 수 있기 때문입니다.

* 유도의 마지막 규칙이 `T_App`이면, 어떤 `t₁`과 `t₂`에 대해 `t`는 `t₁` `t₂` 꼴이고, 어떤 타입 `T₂`에 대해 `|--` `t₁` ∈ `T₂` `→` `T`이며 `|--` `t₂` ∈ `T₂`입니다. 첫 번째 하위 유도에 대한 귀납 가설에 따르면 `t₁`은 값이거나 한 단계 축약될 수 있습니다.

  * `t₁`이 값이면 `t₂`를 살펴봅니다. 두 번째 하위 유도에 대한 귀납 가설에 따라 `t₂` 역시 값이거나 한 단계 진행해야 합니다.

    * `t₂`가 값이라고 합시다. `t₁`은 화살표 타입을 가진 값이므로 람다 추상화여야 합니다. 따라서 `t₁` `t₂`는 `ST_AppAbs`에 의해 한 단계 진행할 수 있습니다.

    * 그렇지 않으면 `t₂`가 한 단계 진행할 수 있으므로, `ST_App2`에 의해 `t₁` `t₂`도 한 단계 진행할 수 있습니다.

  * `t₁`이 한 단계 진행할 수 있으면, `ST_App1`에 의해 `t₁` `t₂`도 한 단계 진행할 수 있습니다.

* 유도의 마지막 규칙이 `T_If`이면 `t` `=` `if` `t₁` `then` `t₂` `else` `t₃`이고, 여기서 `t₁`은 `Bool` 타입을 가집니다. 첫 번째 귀납 가설에 따르면 `t₁`은 값이거나 한 단계 진행합니다.

  * `t₁`이 값이면, `Bool` 타입을 가지므로 `true`이거나 `false`여야 합니다. `true`이면 `t`는 `t₂`로 한 단계 진행하고, 그렇지 않으면 `t₃`으로 한 단계 진행합니다.

  * 그렇지 않으면 `t₁`이 한 단계 진행하므로, (`ST_If`에 의해) `t`도 한 단계 진행합니다.

```coq (links := 4)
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
```

## 연습문제: 별 3개, 고급 (progress\_from\_term\_ind)
%%%
tag := "StlcProp-lab235"
number := false
%%%

진행 정리는 타이핑 유도에 대한 귀납법 대신 항에 대한 귀납법으로도 증명할 수 있음을 보이세요.

```coq (links := 5)
Theorem progress' : ∀ t T,
     <{ empty |-- t \in T }> →
     value t ∨ ∃ t', t --> t'.
Proof.
  intros t.
  induction t; intros T Ht; auto.
  (* 여기를 채우세요 *) Admitted.
☐
```

# 보존
%%%
tag := "StlcProp-lab236"
file := "Preservation"
number := false
%%%

타입 건전성 성질의 나머지 절반은 축약 과정에서 타입이 보존된다는 것입니다. 이 부분을 위해서는 변수와 치환에 관해 추론하기 위한 기술적인 장치를 마련해야 합니다. 위에서 아래로(실제로 관심 있는 고수준 성질에서부터, 더 흥미로운 증명의 여러 경우에 필요한 가장 저수준의 기술적 보조정리까지) 따라 내려가면 이야기는 다음과 같습니다.

* _보존(preservation) 정리_는 {ref "Types"}[Types] 장에서 했던 것과 거의 같게, 타이핑 유도에 대한 귀납법과 단계 관계에 대한 경우 분석으로 증명합니다. 크게 다른 경우는 `ST_AppAbs` 규칙의 경우 하나뿐인데, 이 규칙의 정의에는 치환 연산이 쓰입니다. 이 단계가 타이핑을 보존한다는 것을 알려면 치환 자체가 타이핑을 보존한다는 것을 알아야 합니다. 그래서 다음을 증명합니다...

* _치환 보조정리_: 항 `t` 안의 변수 `x`를 (닫혀 있고 타입이 올바른) 항 `s`로 치환해도 `t`의 타입이 보존된다는 보조정리입니다. 증명은 `t`의 형태에 대한 귀납법으로 진행하며, 치환 정의의 모든 경우를 하나하나 살펴보아야 합니다. 이번에는 변수 경우에서, 항 `s`가 빈 문맥에서 타입 S를 가진다는 사실로부터 `s`가 모든 문맥에서 타입 S를 가진다는 사실을 이끌어 내야 함을 알게 됩니다. 이를 위해 다음을 증명합니다...

* _약화(weakening)_ 보조정리: 문맥 `Gamma`를 "확장"해도 타이핑이 보존됨을 보이는 보조정리입니다.

하지만 Rocq를 만족시키려면 이 이야기를 반대 순서로, 약화부터 시작해서 형식화해야 합니다...

## 약화 보조정리
%%%
tag := "StlcProp-lab237"
number := false
%%%

먼저 문맥 `Gamma`를 "확장"해도 타이핑이 보존됨을 보입니다. (Maps.v에 있는 "includedin"의 정의를 떠올려 봅시다.)

```coq (links := 6)
Lemma weakening : ∀ Gamma Gamma' t T,
     includedin Gamma Gamma' →
     <{ Gamma  |-- t \in T }>  →
     <{ Gamma' |-- t \in T }>.
Proof.
  intros Gamma Gamma' t T H Ht.
  generalize dependent Gamma'.
  induction Ht; eauto using includedin_update.
Qed.
```

아래에서 실제로 필요한 것은 다음의 간단한 따름정리입니다.

```coq (links := 7)
Lemma weakening_empty : ∀ Gamma t T,
     <{ empty |-- t \in T }> →
     <{ Gamma |-- t \in T }>.
Proof.
  intros Gamma t T.
  eapply weakening.
  discriminate.
Qed.
```

## 치환 보조정리
%%%
tag := "StlcProp-lab238"
number := false
%%%

이제 축약이 타입을 보존한다는 증명의 개념적 핵심, 즉 _치환_이 타입을 보존한다는 관찰에 이르렀습니다.

형식적으로, 이른바 _치환 보조정리_는 다음과 같이 말합니다. 자유 변수 `x`를 가진 항 `t`가 있고, `x`가 어떤 타입 `U`를 가진다는 가정 아래에서 `t`에 타입 `T`를 부여했다고 합시다. 또 다른 항 `v`가 있고, `v`가 타입 `U`를 가짐을 보였다고 합시다. 그러면 `v`는 `t`의 타입을 정할 때 `x`에 대해 세운 가정을 만족하므로, `t` 안에 나타나는 `x`를 모두 `v`로 치환해도 여전히 타입 `T`를 가지는 새 항을 얻을 수 있습니다.

```coq (links := 8)
Lemma substitution_preserves_typing : ∀ Gamma x U t v T,
  <{ x ⊢> U ; Gamma |-- t \in T }> →
  <{ empty |-- v \in U }>  →
  <{ Gamma |-- [x:=v]t \in T }>.
```

치환 보조정리는 일종의 "교환 성질"로 볼 수 있습니다. 직관적으로 말하면, 치환과 타이핑을 어느 순서로 해도 된다는 뜻입니다. 항 `t`와 `v`에 (적절한 문맥 아래에서) 따로따로 타입을 부여한 뒤 치환으로 둘을 합칠 수도 있고, 먼저 치환한 다음 `[x:=v]` `t` 에 타입을 부여할 수도 있습니다. 어느 쪽이든 결과는 같습니다.

_증명_: `t`에 대한 귀납법으로, 모든 `T`와 `Gamma`에 대해 `x⊢>U;` `Gamma` `|--` `t` ∈ `T`이고 `|--` `v` ∈ `U`이면 `Gamma` `|--` `[x:=v]t` ∈ `T`임을 보입니다.

* `t`가 변수이면, `t`가 `x`인지 아니면 다른 변수인지에 따라 살펴볼 경우가 둘 있습니다.

  * `t` `=` `x`이면, `x⊢>U;` `Gamma` `|--` `x` ∈ `T`라는 사실로부터 `U` `=` `T`라고 결론 내립니다. 빈 문맥 아래에서 `v`가 타입 `U` `=` `T`를 가진다는 가정이 주어졌을 때, `[x:=v]x` `=` `v`가 `Gamma` 아래에서 타입 `T`를 가짐을 보여야 합니다. 이는 약화 보조정리로부터 따라 나옵니다.

  * `t`가 `x`와 같지 않은 어떤 변수 `y`이면, `y`가 `x⊢>U;` `Gamma` 아래에서와 `Gamma` 아래에서 같은 타입을 가진다는 점만 짚으면 됩니다.

* `t`가 추상화 `\y:S,` `t₀`이면 `T` `=` `S→T₁`이고, 귀납 가설은 모든 `Gamma'`과 `T₀`에 대해 `x⊢>U;` `Gamma'` `|--` `t₀` ∈ `T₀`이면 `Gamma'` `|--` `[x:=v]t₀` ∈ `T₀`임을 알려 줍니다. 게다가 타이핑 규칙을 살펴보면 `y⊢>S;` `x⊢>U;` `Gamma` `|--` `t₀` ∈ `T₁`이어야 함을 알 수 있습니다.

  결론에 있는 치환은 `x`와 `y`가 같은 변수인지에 따라 다르게 동작합니다.

  먼저 `x` `=` `y`라고 합시다. 그러면 치환의 정의에 따라 `[x:=v]t` `=` `t`이므로, `Gamma` `|--` `t` ∈ `T`만 보이면 됩니다. `T_Abs`를 사용하면 `y⊢>S;` `Gamma` `|--` `t₀` ∈ `T₁`임을 보여야 합니다. 그런데 우리는 `y⊢>S;` `x⊢>U;` `Gamma` `|--` `t₀` ∈ `T₁`임을 알고 있고, `x` `=` `y`이므로 주장이 따라 나옵니다.

  다음으로 `x` `≠` `y`라고 합시다. 이번에도 `T_Abs`를 사용하면 `y⊢>S;` `Gamma` `|--` `[x:=v]t₀` ∈ `T₁`임을 보여야 합니다. `x` `≠` `y`이므로 `y⊢>S;` `x⊢>U;` `Gamma` `=` `x⊢>U;` `y⊢>S;` `Gamma`입니다. 따라서 `x⊢>U;` `y⊢>S;` `Gamma` `|--` `t₀` ∈ `T₁`입니다. 그러면 (`Gamma'` `=` `y⊢>S;` `Gamma`로 두고) 귀납 가설을 적용할 수 있고, 이로써 요구한 대로 `y⊢>S;` `Gamma` `|--` `[x:=v]t₀` ∈ `T₁`을 얻습니다.

* `t`가 적용 `t₁` `t₂`이면, 치환의 정의와 귀납 가설로부터 결과가 곧바로 따라 나옵니다.

* 나머지 경우는 적용 경우와 비슷합니다.

```coq (links := 9)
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
```

위 보조정리의 진술에서 기술적으로 미묘한 점 하나는 `v`가 _빈_ 문맥에서 타입 `U`를 가진다고, 다시 말해 `v`가 닫혀 있다고 가정한다는 것입니다. (우리는 포획 회피가 아닌 단순한 치환 정의를 쓰고 있으므로, 닫혀 있지 않은 항을 다른 항에 치환해 넣는 것은 말이 되지 않습니다. 다행히 우리에게 필요한 것은 닫힌 항뿐입니다!)

### 연습문제: 별 3개, 고급 (substitution\_preserves\_typing\_from\_typing\_ind)
%%%
tag := "StlcProp-lab239"
number := false
%%%

substitution\_preserves\_typing을 항에 대한 귀납법 대신 타이핑 유도에 대한 귀납법으로도 증명할 수 있음을 보이세요.

```coq (links := 10)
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
```

## 주 정리
%%%
tag := "StlcProp-lab240"
number := false
%%%

이제 보존 정리를 증명하는 데 필요한 재료가 모두 갖추어졌습니다. 보존 정리란, 닫혀 있고 타입이 올바른 항 `t`가 타입 `T`를 가지고 `t'`으로 한 단계 진행하면, `t'`도 타입 `T`를 가지는 닫힌 항이라는 것입니다. 다시 말해, 작은 걸음 축약 관계는 타입을 보존합니다.

```coq (links := 11)
Theorem preservation : ∀ t t' T,
  <{ empty |-- t \in T }> →
  t --> t'  →
  <{ empty |-- t' \in T }>.
```

_증명_: `|--` `t` ∈ `T`의 유도에 대한 귀납법으로 증명합니다.

* `T_Var`, `T_Abs`, `T_True`, `T_False`는 유도의 마지막 규칙에서 곧바로 제외할 수 있습니다. 이 경우들 각각에서 `t`는 한 단계 진행할 수 없기 때문입니다.

* 유도의 마지막 규칙이 `T_App`이면 `t` `=` `t₁` `t₂`이고, `|--` `t₁` ∈ `T₂→T`와 `|--` `t₂` ∈ `T₂`를 보이는 하위 유도들과 함께 두 귀납 가설이 있습니다. (1) `t₁` `-->` `t₁'`이면 `|--` `t₁'` ∈ `T₂→T`이고, (2) `t₂` `-->` `t₂'`이면 `|--` `t₂'` ∈ `T₂`입니다. 이제 살펴볼 하위 경우가 셋 있는데, `t₁` `t₂`가 `t'`으로 한 단계 진행함을 보이는 데 쓰일 수 있는 규칙마다 하나씩입니다.

  * `t₁` `t₂`가 `ST_App1`에 의해 한 단계 진행하고 `t₁`이 `t₁'`으로 한 단계 진행한다면, 첫 번째 귀납 가설에 따라 `t₁'`은 `t₁`과 같은 타입을 가지며(`|--` `t₁'` ∈ `T₂→T`), 따라서 `T_App` `t₁'` `t₂`에 의해 타입 `T`를 가집니다.

  * `ST_App2` 경우도 두 번째 귀납 가설을 사용하여 비슷하게 처리합니다.

  * `t₁` `t₂`가 `ST_AppAbs`에 의해 한 단계 진행하면 `t₁` `=` `\x:T₀,t₀`이고 `t₁` `t₂`는 한 단계 진행하여 `[x₀:=t₂]t₀`에 이릅니다. 이제 원하는 결과는 치환 보조정리로부터 따라 나옵니다.

* 유도의 마지막 규칙이 `T_If`이면 `t` `=` `if` `t₁` `then` `t₂` `else` `t₃`이고, `|--` `t₁` ∈ `Bool`, `|--` `t₂` ∈ `T₁`, `|--` `t₃` ∈ `T₁`이며, 세 귀납 가설이 있습니다. (1) `t₁` `-->` `t₁'`이면 `|--` `t₁'` ∈ `Bool`이고, (2) `t₂` `-->` `t₂'`이면 `|--` `t₂'` ∈ `T₁`이며, (3) `t₃` `-->` `t₃'`이면 `|--` `t₃'` ∈ `T₁`입니다.

  이번에도 `t`가 어떻게 한 단계 진행하는지에 따라 살펴볼 하위 경우가 셋 있습니다.

  * `t`가 `ST_IfTrue`나 `ST_IfFalse`에 의해 `t₂`나 `t₃`으로 한 단계 진행하면, `t₂`와 `t₃`은 `t`와 같은 타입을 가지므로 결과가 곧바로 나옵니다.

  * 그렇지 않으면 `t`는 `ST_If`에 의해 한 단계 진행하며, 원하는 결론은 첫 번째 귀납 가설로부터 바로 따라 나옵니다.

```coq (links := 12)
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
```

### 연습문제: 별 2개, 표준, 특히 유용 (subject\_expansion\_stlc)
%%%
tag := "StlcProp-lab241"
number := false
%%%

{ref "Types"}[Types] 장의 한 연습문제에서는 산술식과 불리언 식으로 된 간단한 언어에 대해 _주어 확장(subject expansion)_ 성질을 물었습니다. 이 성질은 그 언어에서 성립하지 않았는데, STLC에서도 성립하지 않습니다. 즉, `t` `-->` `t'`이고 `empty` `|--` `t'` ∈ `T`라고 해서 항상 `empty` `|--` `t` ∈ `T`인 것은 아닙니다. _조건문을 쓰지 않는_ 반례를 제시하여 이를 보이세요.

```coq (links := 13)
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
```

# 타입 건전성
%%%
tag := "StlcProp-lab242"
file := "Type-Soundness"
number := false
%%%

## 연습문제: 별 2개, 표준, 선택 (type\_soundness)
%%%
tag := "StlcProp-lab243"
number := false
%%%

진행과 보존을 합쳐서, 타입이 올바른 항은 _결코_ 막힌 상태에 이를 수 없음을 보이세요.

```coq (links := 14)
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
```

☐

# 타입의 유일성
%%%
tag := "StlcProp-lab244"
file := "Uniqueness-of-Types"
number := false
%%%

## 연습문제: 별 3개, 표준 (unique\_types)
%%%
tag := "StlcProp-lab245"
number := false
%%%

STLC의 또 다른 좋은 성질은 타입이 유일하다는 것입니다. 즉, 주어진 항은 (주어진 문맥에서) 타입을 많아야 하나 가집니다.

```coq (links := 15)
Theorem unique_types : ∀ Gamma e T T',
  <{ Gamma |-- e \in T }> →
  <{ Gamma |-- e \in T' }> →
  T = T'.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

# 문맥 불변성 (선택 사항)
%%%
tag := "StlcProp-lab246"
file := "Context-Invariance-Optional"
number := false
%%%

타입이 있는 언어와 관련된 또 하나의 표준적인 기술적 보조정리는 _문맥 불변성(context invariance)_입니다. 이 보조정리는 문맥 `Gamma`에 "본질적이지 않은 변경", 특히 항의 자유 변수에 아무런 영향을 주지 않는 변경을 가해도 타이핑이 보존된다고 말합니다. 이 절에서는 우리 시스템에 대해 이 성질을 세우면서, 그 과정에서 다른 표준 용어도 몇 가지 소개합니다.

먼저 항의 _자유 변수_를 정의해야 합니다. 자유 변수란 항 안에서, 같은 이름의 변수를 바인딩하는 바깥 함수 추상화의 스코프 안에 있지 _않은_ 위치에서 쓰이는 변수입니다.

좀 더 기술적으로 말하면, 항 `t` 안에 `x`로 이름 붙은 추상화 아래에 있지 않은 `x`의 출현이 하나라도 있으면, 변수 `x`가 항 _t_에 _자유롭게 나타난다_고 합니다. 예를 들면 다음과 같습니다.

* `\x:T→U,` `x` `y`에서 `y`는 자유롭게 나타나지만 `x`는 그렇지 않습니다.

* `(\x:T→U,` `x` `y)` `x`에서는 `x`와 `y`가 모두 자유롭게 나타납니다.

* `\x:T→U,` `\y:T,` `x` `y`에서는 어떤 변수도 자유롭게 나타나지 않습니다.

형식적으로는 다음과 같습니다.

```coq (links := 16)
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
```

항의 _자유 변수_란 그 항에 자유롭게 나타나는 변수일 뿐입니다. 이로써 _닫힌_ 항을 정의하는 또 다른 방법을 얻는데, 타입이 잘못된 항에도 적용되므로 아마 더 나은 방법이라고 할 수 있습니다. 실제로 이것이 "닫힌"이라는 용어의 표준적인 정의입니다.

```coq (links := 17)
Definition closed (t:tm) :=
  ∀ x, ¬ appears_free_in x t.
```

반대로, _열린_ 항은 자유 변수를 포함할 수도 있는 항입니다. (즉, 모든 항은 열린 항이며, 닫힌 항은 열린 항의 부분집합입니다. "열린"은 정확히 "자유 변수를 포함할 수도 있는"이라는 뜻입니다.)

## 연습문제: 별 1개, 표준, 선택 (afi)
%%%
tag := "StlcProp-lab247"
number := false
%%%

(공식적으로는 선택 사항이지만 강력히 권장합니다!) 아래 빈칸에 `appears_free_in` 관계의 규칙들을 비형식적인 추론 규칙 표기법으로 써 보세요. (표기 관례는 마음대로 정해도 됩니다. 이 연습문제의 요점은 그저 각 규칙의 의미를 조금 생각해 보는 것입니다.) 이것은 꽤 저수준의 기술적인 정의이지만, 이를 이해하는 것은 치환과 그 성질을 이해하는 데 결정적이며, 치환과 그 성질이야말로 람다 계산법의 핵심입니다.

```coq (links := 18)
(* 여기를 채우세요 *)

(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_afi : option (nat×string) := None.
☐
```

다음으로, 변수 `x`가 항 `t`에 자유롭게 나타나고 `t`가 문맥 `Gamma`에서 타입이 올바르다는 것을 안다면, `Gamma`는 반드시 `x`에 타입을 부여해야 함을 보입니다.

```coq (links := 19)
Lemma free_in_context : ∀ x t T Gamma,
   appears_free_in x t →
   <{ Gamma |-- t \in T }> →
   ∃ T', Gamma x = Some T'.
```

_증명_: `x`가 `t`에 자유롭게 나타난다는 증명에 대한 귀납법으로, 모든 문맥 `Gamma`에 대해 `t`가 `Gamma` 아래에서 타입이 올바르면 `Gamma`가 `x`에 어떤 타입을 부여함을 보입니다.

* 마지막으로 사용된 규칙이 `afi_var`이면 `t` `=` `x`이고, `t`가 `Gamma` 아래에서 타입이 올바르다는 가정으로부터 `Gamma`가 `x`에 타입을 부여한다는 것을 곧바로 얻습니다.

* 마지막으로 사용된 규칙이 `afi_app1`이면 `t` `=` `t₁` `t₂`이고 `x`는 `t₁`에 자유롭게 나타납니다. `t`가 `Gamma` 아래에서 타입이 올바르므로, 타이핑 규칙을 보면 `t₁`도 그래야 함을 알 수 있고, 그러면 귀납 가설에 따라 `Gamma`가 `x`에 타입을 부여합니다.

* 나머지 경우도 거의 다 비슷합니다. `x`는 `t`의 어떤 부분항에 자유롭게 나타나고, `t`가 `Gamma` 아래에서 타입이 올바르므로 `x`가 나타나는 `t`의 부분항도 `Gamma` 아래에서 타입이 올바름을 알 수 있으며, 귀납 가설이 바로 우리가 원하는 결론을 줍니다.

* 유일하게 남은 경우는 `afi_abs`입니다. 이 경우 `t` `=` `\y:T₁,t₁`이고 `x`는 `t₁`에 자유롭게 나타나며, `x`가 `y`와 다르다는 것도 알고 있습니다. 앞의 경우들과 다른 점은, `t`는 `Gamma` 아래에서 타입이 올바르지만 그 본문 `t₁`은 `y⊢>T₁;` `Gamma` 아래에서 타입이 올바르다는 것입니다. 따라서 귀납 가설로부터 확장된 문맥 `y⊢>T₁;` `Gamma`가 `x`에 어떤 타입을 부여한다고 결론 내릴 수 있습니다. `Gamma`가 `x`에 타입을 부여한다고 결론 내리려면, `x`와 `y`가 서로 다른 변수임에 주목하여 보조정리 `update_neq`를 이용합니다.

## 연습문제: 별 2개, 표준 (free\_in\_context)
%%%
tag := "StlcProp-lab248"
number := false
%%%

다음 증명을 완성하세요.

```coq (links := 20)
Proof.
  intros x t T Gamma H H₀. generalize dependent Gamma.
  generalize dependent T.
  induction H as [| | |y T₁ t₁ H H₀ IHappears_free_in| | |];
         intros; try solve [inversion H₀; eauto].
  (* 여기를 채우세요 *) Admitted.
☐
```

`free_in_context` 보조정리로부터, 빈 문맥에서 타입이 올바른 항 `t`는 모두 닫혀 있다는 것(자유 변수가 없다는 것)이 곧바로 따라 나옵니다.

## 연습문제: 별 2개, 표준, 선택 (typable\_empty\_\_closed)
%%%
tag := "StlcProp-lab249"
number := false
%%%

```coq (links := 21)
Corollary typable_empty__closed : ∀ t T,
    <{ empty |-- t \in T }> →
    closed t.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

마지막으로 _context\_invariance_를 세웁니다. 이 보조정리는 어떤 타이핑 관계 `Gamma` `|--` `t` ∈ `T`의 증명이 있는데 `Gamma`를 다른 문맥 `Gamma'`으로 바꿔야 하는 경우에 유용합니다. 언제 이렇게 해도 안전할까요? 직관적으로, 적어도 `Gamma'`이 `t`에 자유롭게 나타나는 모든 변수에 `Gamma`와 같은 타입을 부여해야 합니다. 사실 필요한 조건은 이것뿐입니다.

```coq (links := 22)
Lemma context_invariance : ∀ Gamma Gamma' t T,
     <{ Gamma |-- t \in T }> →
     (∀ x, appears_free_in x t → Gamma x = Gamma' x) →
     <{ Gamma' |-- t \in T }>.
```

_증명_: `Gamma` `|--` `t` ∈ `T`의 유도에 대한 귀납법으로 증명합니다.

* 유도의 마지막 규칙이 `T_Var`였다면 `t` `=` `x`이고 `Gamma` `x` `=` `T`입니다. 가정에 따라 `Gamma'` `x` `=` `T`이기도 하므로, `T_Var`에 의해 `Gamma'` `|--` `t` ∈ `T`입니다.

* 마지막 규칙이 `T_Abs`였다면 `t` `=` `\y:T₂,` `t₁`이고, `T` `=` `T₂` `→` `T₁`이며 `y⊢>T₂;` `Gamma` `|--` `t₁` ∈ `T₁`입니다. 귀납 가설은 임의의 문맥 `Gamma''`에 대해, `y⊢>T₂;` `Gamma`와 `Gamma''`이 `t₁`의 모든 자유 변수에 같은 타입을 부여하면 `Gamma''` 아래에서 `t₁`이 타입 `T₁`을 가진다고 말합니다. `Gamma'`을 `t`의 자유 변수에 대해 `Gamma`와 일치하는 문맥이라고 합시다. 우리는 `Gamma'` `|--` `\y:T₂,` `t₁` ∈ `T₂` `→` `T₁`임을 보여야 합니다.

  `T_Abs`에 의해 `y⊢>T₂;` `Gamma'` `|--` `t₁` ∈ `T₁`임을 보이면 충분합니다. 귀납 가설에 의해(`Gamma''` `=` `y⊢>T₂;Gamma'`로 두면), `y⊢>T₂;Gamma`와 `y⊢>T₂;Gamma'`이 `t₁`에 자유롭게 나타나는 모든 변수에 대해 일치함을 보이면 충분합니다.

  `t₁`에 자유롭게 나타나는 변수는 `y`이거나 다른 어떤 변수여야 합니다. `y⊢>T₂;` `Gamma`와 `y⊢>T₂;` `Gamma'`은 `y`에 대해서는 분명히 일치합니다. 그 밖의 경우, `t₁`에 자유롭게 나타나는 `y` 이외의 변수는 모두 `t` `=` `\y:T₂,` `t₁`에도 자유롭게 나타나며, 가정에 따라 `Gamma`와 `Gamma'`은 그런 변수 모두에 대해 일치한다는 점에 유의하세요. 따라서 `y⊢>T₂;` `Gamma`와 `y⊢>T₂;` `Gamma'`도 일치합니다.

* 마지막 규칙이 `T_App`였다면 `t` `=` `t₁` `t₂`이고, `Gamma` `|--` `t₁` ∈ `T₂` `→` `T`이며 `Gamma` `|--` `t₂` ∈ `T₂`입니다. 한 귀납 가설은 모든 문맥 `Gamma'`에 대해, `Gamma'`이 `t₁`의 자유 변수에 대해 `Gamma`와 일치하면 `Gamma'` 아래에서 `t₁`이 타입 `T₂` `→` `T`를 가진다고 말합니다. `t₂`에 대해서도 비슷한 귀납 가설이 있습니다. `Gamma'`이 `t₁` `t₂`의 모든 자유 변수에 대해 `Gamma`와 일치한다는 가정 아래에서, `t₁` `t₂`도 `Gamma'` 아래에서 타입 `T`를 가짐을 보여야 합니다. `T_App`에 의해 `t₁`과 `t₂`가 각각 `Gamma'` 아래에서 `Gamma` 아래에서와 같은 타입을 가짐을 보이면 충분합니다. 그런데 `t₁`의 자유 변수는 모두 `t₁` `t₂`에서도 자유 변수이고 `t₂`도 마찬가지입니다. 따라서 원하는 결과는 귀납 가설들로부터 따라 나옵니다.

## 연습문제: 별 3개, 표준, 선택 (context\_invariance)
%%%
tag := "StlcProp-lab250"
number := false
%%%

다음 증명을 완성하세요.

```coq (links := 23)
Proof.
  intros.
  generalize dependent Gamma'.
  induction H as [| ? x₀ ????? | | | |]; intros; auto.
  (* 여기를 채우세요 *) Admitted.
☐
```

사실 문맥 불변성 보조정리는 앞서 진술한 핵심적인 치환 보조정리를 증명할 때 약화 보조정리 대신 사용할 수 있습니다.

# 추가 연습문제
%%%
tag := "StlcProp-lab251"
file := "Additional-Exercises"
number := false
%%%

## 연습문제: 별 1개, 표준, 선택 (progress\_preservation\_statement)
%%%
tag := "StlcProp-lab252"
number := false
%%%

(공식적으로는 선택 사항이지만 강력히 권장합니다!) 위의 진술을 엿보지 말고, 단순 타입 람다 계산법의 진행 정리와 보존 정리를 (Rocq 정리로) 적어 보세요. 증명은 `Admitted`로 두어도 됩니다.

```coq (links := 24)
(* 여기를 채우세요 *)

(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_progress_preservation_statement : option (nat×string) := None.
☐
```

## 연습문제: 별 2개, 표준 (stlc\_variation1)
%%%
tag := "StlcProp-lab253"
number := false
%%%

다음과 같은 축약 규칙을 가진 새 항 `zap`을 추가한다고 합시다.

```
---------  (ST_Zap)
t --> zap
```

타이핑 규칙은 다음과 같습니다.

```
-----------------  (T_Zap)
Gamma |-- zap ∈ T
```

이 규칙들이 있을 때 STLC의 다음 성질 중 어떤 것이 여전히 성립할까요? 각 성질에 대해 "여전히 참" 또는 "거짓이 됨"이라고 적으세요. 성질이 거짓이 된다면 반례를 제시하세요.

* `step`의 결정성

`(* 여기를 채우세요 *)`

* 진행

`(* 여기를 채우세요 *)`

* 보존

`(* 여기를 채우세요 *)`

```coq (links := 25)
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_stlc_variation1 : option (nat×string) := None.
☐
```

## 연습문제: 별 2개, 표준 (stlc\_variation2)
%%%
tag := "StlcProp-lab254"
number := false
%%%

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

* `step`의 결정성

`(* 여기를 채우세요 *)`

* 진행

`(* 여기를 채우세요 *)`

* 보존

`(* 여기를 채우세요 *)`

```coq (links := 26)
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_stlc_variation2 : option (nat×string) := None.
☐
```

## 연습문제: 별 2개, 표준 (stlc\_variation3)
%%%
tag := "StlcProp-lab255"
number := false
%%%

이번에는 `step` 관계에서 `ST_App1` 규칙을 제거한다고 합시다. 이 규칙이 있을 때 STLC의 다음 성질 중 어떤 것이 여전히 성립할까요? 각 성질에 대해 "여전히 참" 또는 "거짓이 됨"이라고 적으세요. 성질이 거짓이 된다면 반례를 제시하세요.

* `step`의 결정성

`(* 여기를 채우세요 *)`

* 진행

`(* 여기를 채우세요 *)`

* 보존

`(* 여기를 채우세요 *)`

```coq (links := 27)
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_stlc_variation3 : option (nat×string) := None.
☐
```

## 연습문제: 별 2개, 표준, 선택 (stlc\_variation4)
%%%
tag := "StlcProp-lab256"
number := false
%%%

이번에는 축약 관계에 다음과 같은 새 규칙을 추가한다고 합시다.

```
----------------------------------  (ST_FunnyIfTrue)
(if true then t₁ else t₂) --> true
```

이 규칙이 있을 때 STLC의 다음 성질 중 어떤 것이 여전히 성립할까요? 각 성질에 대해 "여전히 참" 또는 "거짓이 됨"이라고 적으세요. 성질이 거짓이 된다면 반례를 제시하세요.

* `step`의 결정성

`(* 여기를 채우세요 *)`

* 진행

`(* 여기를 채우세요 *)`

* 보존

`(* 여기를 채우세요 *)`

☐

## 연습문제: 별 2개, 표준, 선택 (stlc\_variation5)
%%%
tag := "StlcProp-lab257"
number := false
%%%

이번에는 타이핑 관계에 다음과 같은 새 규칙을 추가한다고 합시다.

```
Gamma |-- t₁ ∈ Bool->Bool->Bool
      Gamma |-- t₂ ∈ Bool
-------------------------------  (T_FunnyApp)
    Gamma |-- t₁ t₂ ∈ Bool
```

이 규칙이 있을 때 STLC의 다음 성질 중 어떤 것이 여전히 성립할까요? 각 성질에 대해 "여전히 참" 또는 "거짓이 됨"이라고 적으세요. 성질이 거짓이 된다면 반례를 제시하세요.

* `step`의 결정성

`(* 여기를 채우세요 *)`

* 진행

`(* 여기를 채우세요 *)`

* 보존

`(* 여기를 채우세요 *)`

☐

## 연습문제: 별 2개, 표준, 선택 (stlc\_variation6)
%%%
tag := "StlcProp-lab258"
number := false
%%%

이번에는 타이핑 관계에 다음과 같은 새 규칙을 추가한다고 합시다.

```
 Gamma |-- t₁ ∈ Bool
 Gamma |-- t₂ ∈ Bool
----------------------  (T_FunnyApp')
Gamma |-- t₁ t₂ ∈ Bool
```

이 규칙이 있을 때 STLC의 다음 성질 중 어떤 것이 여전히 성립할까요? 각 성질에 대해 "여전히 참" 또는 "거짓이 됨"이라고 적으세요. 성질이 거짓이 된다면 반례를 제시하세요.

* `step`의 결정성

`(* 여기를 채우세요 *)`

* 진행

`(* 여기를 채우세요 *)`

* 보존

`(* 여기를 채우세요 *)`

☐

## 연습문제: 별 2개, 표준, 선택 (stlc\_variation7)
%%%
tag := "StlcProp-lab259"
number := false
%%%

STLC의 타이핑 관계에 다음과 같은 새 규칙을 추가한다고 합시다.

```
--------------------  (T_FunnyAbs)
|-- \x:Bool,t ∈ Bool
```

이 규칙이 있을 때 STLC의 다음 성질 중 어떤 것이 여전히 성립할까요? 각 성질에 대해 "여전히 참" 또는 "거짓이 됨"이라고 적으세요. 성질이 거짓이 된다면 반례를 제시하세요.

* `step`의 결정성

`(* 여기를 채우세요 *)`

* 진행

`(* 여기를 채우세요 *)`

* 보존

`(* 여기를 채우세요 *)`

☐

```coq (links := 28)
End STLCProp.
```

## 연습문제: 산술이 있는 STLC
%%%
tag := "StlcProp-lab260"
number := false
%%%

STLC가 실제 프로그래밍 언어의 핵심으로서 어떻게 기능할 수 있는지 보기 위해, 수를 나타내는 구체적인 기본 타입과 몇 가지 상수 및 기본 연산자로 STLC를 확장해 봅시다.

```coq (links := 29)
Module STLCArith.
Import STLC.
```

타입에는 자연수 기본 타입을 추가합니다(그리고 간결함을 위해 불리언은 제거합니다).

```coq (links := 30)
Inductive ty : Type :=
  | Ty_Arrow : ty → ty → ty
  | Ty_Nat  : ty.
```

항에는 자연수 상수와 함께 후속자(successor), 선행자(predecessor), 곱셈, 0 검사를 추가합니다.

```coq (links := 31)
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
```

이 확장 연습문제에서 여러분이 할 일은 산술로 확장한 STLC의 정의와 성질을 마저 형식화하는 것입니다. 구체적으로는 다음과 같습니다.

STLC와 같은 규칙과 항부터 시작해서 STLCArith의 핵심 정의를 채우세요. 그런 다음 우리가 제시하는 핵심 보조정리와 정리를 증명하세요. 앞에서와 마찬가지로 보조 보조정리를 정의하고 증명해야 할 것입니다.

"Reserved Notation", "Notation", "Hint Constructors"도 채워 넣어야 합니다.

힌트: "STLC.tm" found instead of term "tm"이라는 오류가 나오면, Rocq가 STLCArith의 새 표기법 대신 예를 들어 subst의 옛 표기법을 가져오고 있는 것입니다. 따라서 그 표기법을 사용하기 전에 옛 표기법을 새 표기법으로 덮어써야 합니다.

제출하기 전에 Rocq가 파일 전체를 받아들이는지 꼭 확인하세요.

### 연습문제: 별 5개, 표준 (STLCArith.subst)
%%%
tag := "StlcProp-lab261"
number := false
%%%

```coq (links := 32)
Fixpoint subst (x : string) (s : tm) (t : tm) : tm
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
```

(이 정의를 채워 넣을 때에는 정의 끝의 마침표를 지우고 다음을 덧붙여야 합니다.

```
    where "'[' x ':=' s ']' t" := (subst x s t) (in custom stlc_tm).
```

정의를 채워 넣을 때 이렇게 하면 됩니다.)

```coq (links := 33)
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
```

## 기술적인 정리들
%%%
tag := "StlcProp-lab262"
number := false
%%%

다음 보조정리들은 앞에서와 _똑같이_ 증명됩니다.

### 연습문제: 별 4개, 표준 (STLCArith.weakening)
%%%
tag := "StlcProp-lab263"
number := false
%%%

```coq (links := 34)
Lemma weakening : ∀ Gamma Gamma' t T,
     includedin Gamma Gamma' →
     <{ Gamma  |-- t \in T }> →
     <{ Gamma' |-- t \in T }>.
Proof. (* 여기를 채우세요 *) Admitted.

(* 여기를 채우세요 *)
☐
```

```coq
(* 보존 *)
(* 힌트: 앞에서 사용한 것과 같은 보조 보조정리들을 정의하고 증명해야 합니다 *)
```

### 연습문제: 별 4개, 표준 (STLCArith.preservation)
%%%
tag := "StlcProp-lab264"
number := false
%%%

```coq (links := 35)
Theorem preservation : ∀ t t' T,
  <{ empty |-- t \in T }> →
  t --> t'  →
  <{ empty |-- t' \in T }>.
Proof with eauto. (* 여기를 채우세요 *) Admitted.
☐
```

```coq
(* 진행 *)
```

### 연습문제: 별 4개, 표준 (STLCArith.progress)
%%%
tag := "StlcProp-lab265"
number := false
%%%

```coq (links := 36)
Theorem progress : ∀ t T,
  <{ empty |-- t \in T }> →
  value t ∨ ∃ t', t --> t'.
Proof with eauto. (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 37)
End STLCArith.

(* 2026-08-24 09:57 *)
```

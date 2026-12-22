import VersoManual
import SFVerso
import PLF.UseAuto.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "UseAuto: Rocq 증명에서 자동화의 이론과 실제" =>
%%%
tag := "UseAuto"
file := "UseAuto"
number := false
%%%

```coq
(* 이 장은 Arthur Chargueraud 가 쓰고 관리합니다 *)
```

기계로 검사하는 증명에서는 세부 사항 하나하나를 모두 정당화해야 합니다. 그러다 보면 증명 스크립트가 엄청나게 길어질 수 있습니다. 다행히 Rocq에는 증명 탐색 메커니즘과 여러 결정 절차가 갖춰져 있어서, 시스템이 간단한 증명 조각을 자동으로 합성할 수 있습니다. 자동화는 적절히 설정해 두면 매우 강력합니다. 이 장의 목적은 Rocq에서 자동화가 어떻게 동작하는지 그 기초를 설명하는 것입니다.

이 장은 두 부분으로 구성됩니다. 첫 번째 부분은 "증명 탐색"이라는 일반적인 메커니즘을 다룹니다. 간단히 말해 증명 탐색이란 보조정리와 가정을 가능한 모든 방법으로 무작정 적용해 보는 것입니다. 두 번째 부분은 "결정 절차"를 설명합니다. 결정 절차는 Rocq 논리의 특정 부분에 속하는 증명 의무를 아주 잘 해결하는 택틱입니다.

이 장에서 쓰는 예제 상당수는 자동화의 특정 측면을 보여 주려고 지어낸 작은 보조정리입니다. 이 예제들은 Software Foundations 과정의 나머지 부분과 완전히 독립적입니다. 이 장에는 실제 증명에서 자동화를 어떻게 활용하는지 설명하기 위한 더 큰 예제도 몇 가지 있습니다. 이 예제들은 과정의 다른 장(주로 STLC)에서 가져온 것이며, 여기서 제시하는 증명은 `UseTactics` 장에서 소개한 라이브러리 `LibTactics.v`의 택틱을 사용합니다.

```coq (links := 1)
From Stdlib Require Import Arith.

Set Warnings "-parsing".
From PLF Require Import Maps.
From PLF Require Import Smallstep.
From PLF Require Import LibTactics.
From PLF Require Stlc.
From PLF Require Imp.

From Stdlib Require Import List.
```

# 증명 탐색의 기본 기능
%%%
tag := "UseAuto-lab661"
file := "Basic-Features-of-Proof-Search"
number := false
%%%

증명 탐색의 아이디어는 보조정리와 가정을 적용하는 일련의 택틱을 `auto` 같은 택틱 하나의 호출로 대신하는 것입니다. 이런 형태의 증명 자동화는 수고를 크게 덜어 줍니다. 대개 증명 스크립트가 훨씬 짧아지고, 변경에도 더 튼튼해집니다. 정의를 조금 바꾸더라도 자동화를 활용한 증명은 아마 전혀 고칠 필요가 없을 것입니다. 물론 자동화를 지나치게 많이 쓰는 것은 좋지 않습니다. 증명 스크립트에 증명의 주요 논거가 더 이상 남아 있지 않으면, 정의를 바꾼 뒤 증명이 깨졌을 때 고치기가 어려워집니다. 전반적으로 보면 자동화를 적절히 쓰는 것은 대개 큰 이득입니다. 증명 스크립트를 작성할 때와 이후에 그 증명 스크립트를 유지 보수할 때 모두 시간을 많이 아껴 주기 때문입니다.

## 증명 탐색의 강력함
%%%
tag := "UseAuto-lab662"
number := false
%%%

우리는 네 가지 증명 탐색 택틱 `auto`, `eauto`, `iauto`, `jauto`를 공부할 것입니다. `auto`와 `eauto` 택틱은 Rocq에 내장되어 있습니다. `iauto` 택틱은 내장 택틱 `try` `solve` `[intuition` `eauto]`의 약칭입니다. `jauto` 택틱은 `LibTactics` 라이브러리에 정의되어 있으며, `eauto`를 호출하기 전에 목표에 약간의 전처리를 할 뿐입니다. 이 장의 목표는 증명 탐색의 일반 원리를 설명하고, 주어진 목표를 푸는 데 위의 네 택틱 중 무엇이 가장 적합한지 가늠하는 경험 법칙을 알려 주는 것입니다.

증명 탐색은 효율과 표현력 사이의 타협, 즉 택틱이 얼마나 복잡한 목표를 풀 수 있는가와 택틱이 종료하기까지 시간이 얼마나 걸리는가 사이의 절충입니다. `auto` 택틱은 기본 택틱 `reflexivity`, `assumption`, `apply`만 사용해 증명을 만듭니다. `eauto` 택틱은 `eapply`도 활용할 수 있습니다. `jauto` 택틱은 문맥에 있는 논리곱과 존재 양화를 풀어 헤칠 수 있다는 점에서 `eauto`를 확장합니다. `iauto` 택틱은 논리곱, 논리합, 부정을 꽤 영리하게 다룰 수 있지만, 문맥의 존재 양화를 풀어 헤치지는 못합니다. 또한 목표에 논리합이 여러 개 들어 있으면 `iauto`는 대개 매우 느려집니다.

증명 탐색 택틱은 재작성 단계(`rewrite`, `subst` 택틱)도, 임의의 자료 구조나 성질에 대한 경우 분석(`destruct`와 `inversion` 택틱)도, 귀납법에 의한 증명(`induction` 택틱)도 절대 수행하지 않는다는 점에 유의하세요. 따라서 증명 탐색은 사실상 증명의 여러 갈래에서 마지막 단계들을 자동화하려는 용도입니다. 증명의 전체 구조를 찾아내지는 못합니다.

## 기초
%%%
tag := "UseAuto-lab663"
number := false
%%%

`auto` 택틱은 `intros`, `apply`, `assumption`, `reflexivity`를 차례로 써서 증명할 수 있는 목표를 풀 수 있습니다. 두 가지 예를 봅시다. 첫 번째 예는 `auto`가 언제든 `reflexivity`를 호출할 수 있음을 보여 줍니다. 사실 `reflexivity` 호출은 `auto`가 언제나 가장 먼저 시도하는 일입니다.

```coq (links := 2)
Lemma solving_by_reflexivity :
  2 + 3 = 5.
Proof. auto. Qed.
```

두 번째 예는 `apply`를 두 번 연달아 호출해야 하는 증명을 보여 줍니다. 목표는 모든 `n`에 대해 `Q` `n`이 `P` `n`을 함의하고 모든 `n`에 대해 `Q` `n`이 성립하면, `P` `2`가 성립함을 증명하는 것입니다.

```coq (links := 3)
Lemma solving_by_apply : ∀ (P Q : nat→Prop),
  (∀ n, Q n → P n) →
  (∀ n, Q n) →
  P 2.
Proof. auto. (* info_auto *) Qed.
```

`auto`가 어떤 증명을 찾아냈는지 보고 싶다면, 한 가지 방법은 다음 명령으로 생성된 증명 항을 살펴보는 것입니다.

`Print` `solving_by_apply.`

증명 항은 다음과 같습니다.

`fun` `(P` `Q` `:` `nat` `→` `Prop)` `(H` `:` `∀` `n` `:` `nat,` `Q` `n` `→` `P` `n)` `(H₀` `:` `∀` `n` `:` `nat,` `Q` `n)` `⇒` `H` `2` `(H₀` `2)`

이는 본질적으로 `auto`가 가설 `H`(첫 번째 가설)를 적용한 다음 가설 `H₀`(두 번째 가설)을 적용했다는 뜻입니다.

더 실용적인 방법은 `info_auto` 택틱을 호출하는 것입니다. 이 택틱은 `auto`가 증명을 완성하는 데 사용한 증명 스크립트를 보여 줍니다.

`auto` 택틱은 `apply`는 호출할 수 있지만 `eapply`는 호출할 수 없습니다. 그래서 `auto`는 증명 목표로부터 인스턴스화를 직접 추론할 수 없는 보조정리를 활용하지 못합니다. 그런 보조정리를 활용하려면 `eapply`를 호출할 수 있는 `eauto` 택틱을 써야 합니다.

다음 예에서 첫 번째 가설은 어떤 `m`에 대해 `Q` `m`이 참이면 `P` `n`이 참이라고 단언하고, 목표는 `Q` `1`이 `P` `2`를 함의함을 증명하는 것입니다. 이 함의는 `m`을 값 `1`로 인스턴스화하면 가설에서 바로 따라 나옵니다. 다음 증명 스크립트는 `eauto`는 이 목표를 성공적으로 풀지만 `auto`는 그러지 못함을 보여 줍니다.

```coq (links := 4)
Lemma solving_by_eapply : ∀ (P Q : nat→Prop),
  (∀ n m, Q m → P n) →
  Q 1 →
  P 2.
Proof. auto. eauto. Qed.
```

## 논리곱
%%%
tag := "UseAuto-lab664"
number := false
%%%

지금까지 `eauto`가 `eapply`를 다룰 수 있다는 점에서 `auto`보다 강력하다는 것을 보았습니다. 같은 식으로, 이제 `jauto`와 `iauto`가 논리곱을 더 잘 지원한다는 점에서 `auto`와 `eauto`보다 강력하다는 것을 살펴보겠습니다.

`auto`와 `eauto` 택틱은 `F`와 `F'`가 두 명제일 때, 현재 문맥에서 `F`와 `F'`를 둘 다 증명할 수 있기만 하면 `F` `∧` `F'` 꼴의 목표를 증명할 수 있습니다. 예를 들면 다음과 같습니다.

```coq (links := 5)
Lemma solving_conj_goal : ∀ (P : nat→Prop) (F : Prop),
  (∀ n, P n) →
  F →
  F ∧ P 2.
Proof. auto. Qed.
```

그러나 가정이 논리곱일 때는 `auto`와 `eauto`가 그 논리곱을 활용하지 못합니다. `eauto`가 매우 복잡한 목표도 증명할 수 있으면서 `F` `∧` `F'`가 `F`를 함의한다는 것은 증명하지 못한다는 사실이 처음에는 꽤 놀라울 수 있습니다. `iauto`와 `jauto` 택틱은 문맥에 있는 논리곱을 분해할 수 있습니다. 예를 들면 다음과 같습니다.

```coq (links := 6)
Lemma solving_conj_hyp : ∀ (F F' : Prop),
  F ∧ F' →
  F.
Proof. auto. eauto. jauto. (* 또는 iauto *) Qed.
```

`jauto` 택틱은 먼저 `jauto_set`이라는 전처리 택틱을 호출한 다음 `eauto`를 호출하는 방식으로 구현되어 있습니다. 그래서 `jauto`가 어떻게 동작하는지 이해하려면 `jauto_set` 택틱을 직접 호출해 보면 됩니다.

```coq (links := 7)
Lemma solving_conj_hyp' : ∀ (F F' : Prop),
  F ∧ F' →
  F.
Proof. intros. jauto_set. eauto. Qed.
```

다음은 `iauto`와 `jauto`로 풀 수 있는 좀 더 복잡한 목표입니다.

```coq (links := 8)
Lemma solving_conj_more : ∀ (P Q R : nat→Prop) (F : Prop),
  (F ∧ (∀ n m, (Q m ∧ R n) → P n)) →
  (F → R 2) →
  Q 1 →
  P 2 ∧ F.
Proof. jauto. (* 또는 iauto *) Qed.
```

`iauto`와 `jauto`의 전략은 최상위 논리곱을 전역적으로 분석한 다음 `eauto`를 호출하는 것입니다. 그래서 이 택틱들은 어떤 전칭 양화된 가설의 결론으로 나타나는 논리곱을 잘 다루지 못합니다. 다음 예는 Rocq 증명 탐색 메커니즘의 일반적인 약점을 보여 줍니다.

```coq (links := 9)
Lemma solving_conj_hyp_forall : ∀ (P Q : nat→Prop),
  (∀ n, P n ∧ Q n) →
  P 2.
Proof.
  auto. eauto. iauto. jauto.
  (* 아무것도 통하지 않으므로 일부는 손으로 직접 해야 합니다 *)
  intros. destruct (H 2). auto.
Qed.
```

이 상황은 조금 실망스럽습니다. 자동화는 다음 목표를 증명할 수 있는데, 이 목표는 앞의 것과 아주 비슷하기 때문입니다. 유일한 차이는 전칭 양화가 논리곱 위로 분배되어 있다는 점뿐입니다.

```coq (links := 10)
Lemma solved_by_jauto : ∀ (P Q : nat→Prop) (F : Prop),
  (∀ n, P n) ∧ (∀ n, Q n) →
  P 2.
Proof. jauto. (* 또는 iauto *) Qed.
```

## 논리합
%%%
tag := "UseAuto-lab665"
number := false
%%%

`auto`와 `eauto` 택틱은 목표에 나타나는 논리합을 처리할 수 있습니다.

```coq (links := 11)
Lemma solving_disj_goal : ∀ (F F' : Prop),
  F →
  F ∨ F'.
Proof. auto. Qed.
```

그러나 문맥에 나타나는 논리합에 대한 추론을 자동화할 수 있는 것은 `iauto`뿐입니다. 예를 들어 `iauto`는 `F` `∨` `F'`가 `F'` `∨` `F`를 함의함을 증명할 수 있습니다.

```coq (links := 12)
Lemma solving_disj_hyp : ∀ (F F' : Prop),
  F ∨ F' →
  F' ∨ F.
Proof. auto. eauto. jauto. iauto. Qed.
```

더 일반적으로, `iauto`는 논리곱, 논리합, 부정이 복잡하게 조합된 것도 다룰 수 있습니다. 예를 들면 다음과 같습니다.

```coq (links := 13)
Lemma solving_tauto : ∀ (F₁ F₂ F₃ : Prop),
  ((¬F₁ ∧ F₃) ∨ (F₂ ∧ ¬F₃)) →
  (F₂ → F₁) →
  (F₂ → F₃) →
  ¬F₂.
Proof. iauto. Qed.
```

하지만 `iauto`가 논리합에 대한 경우 분석을 자동으로 수행할 수 있다는 능력에는 단점이 따릅니다. `iauto`가 매우 느릴 수 있다는 것입니다. 문맥에 논리합이 들어 있는 가설이 여러 개 있으면, `iauto`는 대개 지수적으로 많은 하위 목표를 만들어 내고 그 각각에 대해 `eauto`를 호출합니다. `iauto`와 비교했을 때 `jauto`의 큰 장점 하나는 이런 종류의 경우 분석에 시간을 전혀 쓰지 않는다는 것입니다.

## 존재 양화
%%%
tag := "UseAuto-lab666"
number := false
%%%

`eauto`, `iauto`, `jauto` 택틱은 결론이 존재 양화인 목표를 증명할 수 있습니다. 예를 들어 목표가 `∃` `x,` `f` `x`이면 `eauto` 택틱은 `x` 자리에 존재 변수, 이를테면 `?25`를 도입합니다. 남은 목표는 `f` `?25`이고, `eauto`는 `?25`를 적절한 아무 값으로나 인스턴스화할 수 있다는 전제 아래 이 목표를 풀려고 시도합니다. 예를 들어 가정 `f` `2`를 쓸 수 있다면, 아래에서 보듯이 변수 `?25`가 `2`로 인스턴스화되고 목표가 풀립니다.

```coq (links := 14)
Lemma solving_exists_goal : ∀ (f : nat→Prop),
  f 2 →
  ∃ x, f x.
Proof.
  auto. (* auto는 존재 양화를 다루지 못하지만, *)
  eauto. (* eauto, iauto, jauto는 목표를 푼다는 점을 관찰하세요 *)
Qed.
```

다른 증명 탐색 택틱에 비해 `jauto`가 가진 큰 강점은 존재 양화된 가설, 즉 `∃` `x,` `P` 꼴의 가설을 활용할 수 있다는 것입니다.

```coq (links := 15)
Lemma solving_exists_hyp : ∀ (f g : nat→Prop),
  (∀ x, f x → g x) →
  (∃ a, f a) →
  (∃ a, g a).
Proof.
  auto. eauto. iauto. (* 이 택틱들은 모두 실패하지만, *)
  jauto. (* jauto는 성공합니다. *)
  (* 자세한 내용은 intros. jauto_set. eauto 를 실행해 보세요 *)
Qed.
```

## 부정
%%%
tag := "UseAuto-lab667"
number := false
%%%

`auto`와 `eauto` 택틱은 부정을 다루는 데 몇 가지 한계가 있습니다. 이는 주로 `¬` `P`로 쓰는 부정이 `P` `→` `False`로 정의되어 있지만 이 정의를 자동으로 펼치지는 않는다는 사실과 관련이 있습니다. 다음 예를 생각해 봅시다.

```coq (links := 16)
Lemma negation_study_1 : ∀ (P : nat→Prop),
  P 0 →
  (∀ x, ¬ P x) →
  False.
Proof.
  intros P H₀ HX.
  eauto. (* HX를 적용할 수 있다는 것을 알아채지 못합니다 *)
  unfold not in ×. eauto.
Qed.
```

이런 이유로 `iauto`와 `jauto` 택틱은 전처리 과정의 일부로 `unfold` `not` `in` `×`를 체계적으로 호출합니다. 그래서 앞의 목표를 바로 풀 수 있습니다.

```coq (links := 17)
Lemma negation_study_2 : ∀ (P : nat→Prop),
  P 0 →
  (∀ x, ¬ P x) →
  False.
Proof. jauto. (* 또는 iauto *) Qed.
```

정의를 펼치는 것과 관련한 증명 탐색의 동작은 뒤에서 다시 다루겠습니다.

## 동등성
%%%
tag := "UseAuto-lab668"
number := false
%%%

Rocq의 증명 탐색 기능은 동등성을 활용하는 데 서툽니다. 반사성과 대칭성을 활용하는 것 같은 아주 기본적인 연산은 할 수 있지만, 그게 거의 전부입니다. 다음은 먼저 `symmetry`를 호출한 다음 가설을 적용하는 방식으로 `auto`가 풀 수 있는 간단한 예입니다.

```coq (links := 18)
Lemma equality_by_auto : ∀ (f g : nat→Prop),
  (∀ x, f x = g x) →
  g 2 = f 2.
Proof. auto. Qed.
```

동등성에 대한 더 고급 추론을 자동화하려면 오히려 `congruence` 택틱을 써 보는 것이 좋습니다. 이 택틱은 이 장 끝의 "결정 절차" 절에서 소개합니다.

# 증명 탐색의 동작 방식
%%%
tag := "UseAuto-lab669"
file := "How-Proof-Search-Works"
number := false
%%%

## 탐색 깊이
%%%
tag := "UseAuto-lab670"
number := false
%%%

`auto` 택틱은 다음과 같이 동작합니다. 먼저 `reflexivity`와 `assumption`을 호출해 봅니다. 이 중 하나로 목표가 풀리면 일이 끝납니다. 그렇지 않으면 `auto`는 오류 없이 목표에 적용할 수 있는 가정 가운데 가장 최근에 도입된 것을 적용해 봅니다. 이 적용으로 하위 목표들이 생깁니다. 여기서 두 가지 경우가 있습니다. 생긴 하위 목표들을 `auto`의 재귀 호출로 풀 수 있으면 일이 끝납니다. 그렇지 않고 이 적용으로 `auto`가 풀 수 없는 하위 목표가 하나라도 생기면, `auto`는 처음으로 돌아가 두 번째로 최근에 도입된 가정을 적용해 봅니다. 이런 식으로 증명을 찾거나 더 시도해 볼 가정이 남지 않을 때까지 계속합니다.

`auto` 택틱을 실행할 때 일어나는 백트래킹(backtracking) 과정을 확실히 이해해 두는 것은 매우 중요합니다. 그렇지 않으면 그 동작이 꽤 당혹스러울 수 있습니다. 예를 들어 `auto`는 다음과 같은 자명한 명제도 풀지 못합니다.

```coq (links := 19)
Lemma search_depth_0 :
  True ∧ True ∧ True ∧ True ∧ True ∧ True.
Proof.
  auto.
Abort.
```

`auto`가 이 목표를 풀지 못하는 이유는 논리곱이 너무 많기 때문입니다. 다섯 개뿐이었다면 `auto`가 증명에 성공했겠지만, 여섯 개는 너무 많습니다. `auto` 택틱은 증명 탐색이 결국 종료하도록 보장하려고 증명에 적용할 수 있는 보조정리와 가설의 수를 제한합니다. 기본적으로 최대 단계 수는 다섯입니다. 다른 한계를 지정할 수도 있는데, 예를 들어 `auto` `6`이라고 쓰면 최대 여섯 단계로 이루어진 증명을 탐색합니다. 예를 들어 `auto` `6`은 앞의 보조정리를 풀 것입니다. (마찬가지로 `eauto` `6`이나 `intuition` `eauto` `6`을 호출할 수도 있습니다.) `auto` `n`의 인자 `n`을 "탐색 깊이"라고 합니다. `auto` 택틱은 그저 `auto` `5`의 약칭으로 정의되어 있습니다.

`auto` `n`의 동작은 다음과 같이 요약할 수 있습니다. 먼저 `reflexivity`와 `assumption`으로 목표를 풀어 봅니다. 이것이 실패하면 가설(또는 힌트 데이터베이스에 등록된 보조정리)을 적용해 보고, 이 적용으로 하위 목표가 여러 개 생깁니다. 그런 다음 그 하위 목표 각각에 대해 `auto` `(n-1)` 택틱을 호출합니다. 모든 하위 목표가 풀리면 일이 끝나고, 그렇지 않으면 `auto` `n`은 다른 가설을 적용해 봅니다.

이 과정에서 `auto` `n`은 `auto` `(n-1)`을 호출하고, 이것이 다시 `auto` `(n-2)`를 호출할 수 있으며, 이런 식으로 계속됩니다. `auto` `0` 택틱은 `reflexivity`와 `assumption`만 시도하고 보조정리는 전혀 적용해 보지 않습니다. 종합하면, 허용된 최대 단계 수를 넘어서면 `auto` 택틱은 탐색을 멈추고 백트래킹하여 다른 경로를 조사해 본다는 뜻입니다.

다음 보조정리에는 정확히 세 단계로 이루어진 증명이 단 하나 있습니다. 따라서 `auto` `n`은 `n`이 3보다 클 때 그리고 그때에만 이 목표를 증명합니다.

```coq (links := 20)
Lemma search_depth_1 : ∀ (P : nat→Prop),
  P 0 →
  (P 0 → P 1) →
  (P 1 → P 2) →
  (P 2).
Proof.
  auto 0. (* 증명을 찾지 못함 *)
  auto 1. (* 증명을 찾지 못함 *)
  auto 2. (* 증명을 찾지 못함 *)
  auto 3. (* 증명을 찾음 *)
          (* 더 일반적으로, n ≥ 3이면 auto n은 목표를 풂 *)
Qed.
```

모든 `k`에 대해 `P` `(k-1)`로부터 `P` `k`를 유도할 수 있다고 단언하는 가정을 도입하고 가정 `P` `0`은 그대로 두어 이 예를 일반화할 수 있습니다. `auto` `5`와 같은 `auto` 택틱은 5보다 작은 모든 `k` 값에 대해 `P` `k`를 유도할 수 있습니다. 예를 들어 `P` `4`는 증명할 수 있습니다.

```coq (links := 21)
Lemma search_depth_3 : ∀ (P : nat→Prop),
  (* 가설 H1: *) (P 0) →
  (* 가설 H2: *) (∀ k, P (k - 1) → P k) →
  (* 목표:      *) (P 4).
Proof. auto. Qed.
```

하지만 `P` `5`를 증명하려면 적어도 `auto` `6`은 호출해야 합니다.

```coq (links := 22)
Lemma search_depth_4 : ∀ (P : nat→Prop),
  (* 가설 H1: *) (P 0) →
  (* 가설 H2: *) (∀ k, P (k - 1) → P k) →
  (* 목표:      *) (P 5).
Proof. auto. auto 6. Qed.
```

`auto`는 제한된 깊이까지만 증명을 찾기 때문에, `auto`가 목표 `F`도 증명할 수 있고 목표 `F'`도 증명할 수 있지만 `F` `∧` `F'`는 증명하지 못하는 경우가 있습니다. 다음 예에서 `auto`는 `P` `4`는 증명할 수 있지만 `P` `4` `∧` `P` `4`는 증명하지 못합니다. 논리곱을 쪼개는 데 증명 단계가 하나 소모되기 때문입니다. 이 논리곱을 증명하려면 탐색 깊이를 늘려서 적어도 `auto` `6`을 써야 합니다.

```coq (links := 23)
Lemma search_depth_5 : ∀ (P : nat→Prop),
  (* 가설 H1: *) (P 0) →
  (* 가설 H2: *) (∀ k, P (k - 1) → P k) →
  (* 목표:      *) (P 4 ∧ P 4).
Proof. auto. auto 6. Qed.
```

## 백트래킹
%%%
tag := "UseAuto-lab671"
number := false
%%%

앞 절에서는 각 단계마다 `auto`가 적용할 수 있는 가정이 단 하나뿐인 증명을 살펴보았습니다. 일반적으로는 `auto`가 단계마다 여러 선택지를 가질 수 있습니다. `auto`의 전략은 (깊이 우선 탐색 방식으로) 모든 가능성을 시도해 보는 것입니다.

자동화가 어떻게 동작하는지 보여 주기 위해, 앞의 예에 `P` `k`를 `P` `(k` `+` `1)`로부터도 유도할 수 있다고 단언하는 가정을 하나 더 추가해 보겠습니다. 이 가설을 추가하면 `auto`가 매 단계에서 고려할 수 있는 새로운 가능성이 생깁니다.

`auto`가 목표를 풀 때 어떤 택틱을 사용하는지 보려면 `info_auto`와 `info_eauto`라는 특별한 명령을 쓸 수 있습니다. 또한 증명 탐색 중에 고려한 모든 단계를 추적하는 데 쓸 수 있는, 출력이 더 자세한 `debug` `auto`와 `debug` `eauto`라는 명령도 있습니다.

```coq (links := 24)
Lemma working_of_auto_1 : ∀ (P : nat→Prop),
  (* 가설 H1: *) (P 0) →
  (* 가설 H2: *) (∀ k, P (k - 1) → P k) →
  (* 가설 H3: *) (∀ k, P (k + 1) → P k) →
  (* 목표:      *) (P 2).
(* 디버그 추적을 보려면 다음 줄의 "debug" 주석을 해제하세요: *)
Proof. intros P H₁ H₂ H₃. (* debug *) auto. Qed.
```

`debug` `eauto`가 내는 출력 메시지는 다음과 같습니다.

```
  1 depth=5
  1.1 depth=4 simple apply H2
  1.1.1 depth=3 simple apply H2
  1.1.1.1 depth=3 exact H1
```

깊이(depth)는 `eauto` `n`을 호출할 때의 `n` 값을 나타냅니다. 메시지에 보이는 택틱들을 보면 `eauto`가 가장 먼저 시도한 것은 `H₂`를 적용하는 것이었습니다. `H₂`를 적용하면 목표 `P` `2`가 목표 `P` `1`로 바뀝니다. 그다음 다시 `H₂`가 적용되어 목표 `P` `1`이 `P` `0`으로 바뀌었습니다. 그 시점에서 목표는 정확히 가설 `H₁`이었습니다.

여기서 `eauto`는 꽤 운이 좋았던 것 같습니다. 가설 `H₃`은 한 번도 써 보지 않았으니까요. 그 이유는 `auto`가 언제나 `H₂`를 먼저 써 보았기 때문입니다. 그러면 가설 `H₂`와 `H₃`의 순서를 바꾸고 어떻게 되는지 봅시다.

```coq (links := 25)
Lemma working_of_auto_2 : ∀ (P : nat→Prop),
  (* 가설 H1: *) (P 0) →
  (* 가설 H3: *) (∀ k, P (k + 1) → P k) →
  (* 가설 H2: *) (∀ k, P (k - 1) → P k) →
  (* 목표:      *) (P 2).
Proof. intros P H₁ H₃ H₂. (* debug *) auto. Qed.
```

이번에는 출력 메시지를 보면 증명 탐색이 아주 많은 가능성을 조사한다는 것을 알 수 있습니다. 증명 항을 출력해 보면

`Print` `working_of_auto_2.`

증명 항이 `H₃`을 참조한다는 것을 볼 수 있습니다. 따라서 이 증명은 가장 간단한 증명이 아닙니다. `H₂`와 `H₁`만 있으면 되기 때문입니다.

알고 보니 이 증명은 필요하지도 않은데 증명 의무 `P` `3`을 거쳐 갑니다. 다음 트리 그림은 `eauto`가 거쳐 간 모든 목표를 나타냅니다.

```
    |5||4||3||2||1||0| -- 아래에서 들여쓰기는 깊이를 나타냅니다

    [P 2]
    -> [P 3]
       -> [P 4]
          -> [P 5]
             -> [P 6]
                -> [P 7]
                -> [P 5]
             -> [P 4]
                -> [P 5]
                -> [P 3]
          --> [P 3]
             -> [P 4]
                -> [P 5]
                -> [P 3]
             -> [P 2]
                -> [P 3]
                -> [P 1]
       -> [P 2]
          -> [P 3]
             -> [P 4]
                -> [P 5]
                -> [P 3]
             -> [P 2]
                -> [P 3]
                -> [P 1]
          -> [P 1]
             -> [P 2]
                -> [P 3]
                -> [P 1]
             -> [P 0]
                -> !! Done !!
```

처음 몇 줄은 다음과 같이 읽습니다. `P` `2`를 증명하기 위해 `eauto` `5`는 먼저 `H₃`을 적용해 하위 목표 `P` `3`을 만들었습니다. 이를 풀기 위해 `eauto` `4`는 다시 `H₃`을 적용해 목표 `P` `4`를 만들었습니다. 마찬가지로 탐색은 `P` `5`, `P` `6`, `P` `7`을 거쳐 갑니다. `P` `7`에 이르면 `eauto` `0` 택틱이 호출되지만, 이 택틱은 보조정리를 적용해 보는 것이 허용되지 않으므로 실패합니다. 그래서 목표 `P` `6`으로 돌아와 이번에는 가설 `H₂`를 적용해 보고, 하위 목표 `P` `5`를 만듭니다. 여기서도 `eauto` `0`은 이 목표를 풀지 못합니다.

이 과정은 계속 이어지다가, 마침내 `P` `3`으로 백트래킹하여 `H₃`을 세 번 연달아 적용해 보면서 `P` `2`, `P` `1`, `P` `0`을 거쳐 갑니다. 이 탐색 트리를 보면 `eauto`가 왜 `H₃`의 적용으로 시작하는 증명 항을 내놓았는지 알 수 있습니다.

## 힌트 추가하기
%%%
tag := "UseAuto-lab672"
number := false
%%%

기본적으로 `auto`(와 `eauto`)는 증명 문맥에 나타나는 가설만 적용해 봅니다. 앞에서 증명한 보조정리를 활용하라고 `auto`에게 알려 주는 방법은 세 가지입니다. `auto` `using` `lemma`로 그 보조정리를 즉석 힌트로 추가하거나, `auto`를 호출하기 직전에 그 보조정리를 가정으로 추가하거나, 그 보조정리를 힌트로 추가해서 모든 `auto` 호출이 사용할 수 있게 하는 것입니다.

첫 번째와 두 번째 방법은 바로 이 지점에서만 쓰이는 보조정리를 `auto`가 활용하게 할 때 유용합니다. 참고: 보조정리를 가설로 추가하려면 `generalize` `mylemma;` `intro`라고 입력하거나, `LibTactics.v`를 사용한다면 간단히 `lets:` `mylemma`라고 입력하면 됩니다.

세 번째 방법은 여러 보조정리에 걸쳐 활용해야 하는 보조정리에 유용합니다. 보조정리를 힌트로 추가하는 구문은 `Hint` `Resolve` `mylemma`입니다. 예를 들면 다음과 같습니다.

```coq (links := 26)
Lemma nat_le_refl : ∀ (x:nat), x ≤ x.
Proof. apply le_n. Qed.

Local Hint Resolve nat_le_refl : core.
```

표준 라이브러리는 힌트 데이터베이스에 보조정리를 몇 개 추가해 둡니다. 예를 들어 동등성의 대칭성을 나타내는 `eq_sym` 보조정리는 `Rocq.Init.Logic` 모듈에서 `Hint` `Immediate` `eq_sym` `not_eq_sym:` `core.`라는 줄을 통해 등록됩니다. 여기서 `Hint` `Resolve` 대신 `Hint` `Immediate`를 쓴 것은 대칭성을 활용한 뒤의 탐색 깊이를 제한하기 위해서입니다. 실제로 `auto`는 다음과 같은 결과를 증명할 수 있습니다.

```coq (links := 27)
Lemma solving_by_symmetry : ∀ n,
  n = 5 →
  5 = n.
Proof. info_auto. Qed.
```

귀납 데이터 타입의 모든 생성자를 힌트로 추가하는 편리한 약칭으로 `Hint` `Constructors` `mydatatype` 명령이 있습니다.

주의: 추이성에 관한 결과 같은 일부 보조정리는 힌트로 추가하면 안 됩니다. 증명 탐색의 성능에 아주 나쁜 영향을 주기 때문입니다. 이 문제에 대한 설명과 추이성 보조정리를 위한 일반적인 우회 방법은 뒤에서 소개합니다.

## 택틱에 자동화 통합하기
%%%
tag := "UseAuto-lab673"
number := false
%%%

"LibTactics" 라이브러리는 택틱을 호출한 다음 자동화를 실행하는 편리한 기능을 제공합니다. 간단히 말해 택틱 이름에 별 기호(`×`)를 붙이기만 하면 됩니다. 예를 들어 `apply×` `H`는 `apply` `H;` `auto_star`와 동치인데, 여기서 `auto_star`는 필요에 따라 정의할 수 있는 택틱입니다.

별 기호의 의미를 결정하는 `auto_star`의 정의는 필요할 때마다 바꿀 수 있습니다. 다음과 같이 쓰기만 하면 됩니다.

```coq (links := 28)
Ltac auto_star ::= a_new_definition.
```

`:=` 대신 `::=`를 쓴 것을 눈여겨보세요. 이는 택틱을 새 정의에 다시 바인딩한다는 뜻입니다. 기본 정의는 다음과 같습니다.

```coq (links := 29)
Ltac auto_star ::= try solve [ jauto ].
```

거의 모든 표준 Rocq 택틱과 "LibTactics"의 모든 택틱은 별 기호를 붙여 호출할 수 있습니다. 예를 들어 `subst×`, `destruct×` `H`, `inverts×` `H`, `lets×` `I:` `H` `x`, `specializes×` `H` `x` 등을 호출할 수 있습니다. 눈에 띄는 예외가 두 가지 있습니다. `auto×` 택틱은 `auto_star` 택틱의 다른 이름일 뿐입니다. 그리고 `apply×` `H` 택틱은 `eapply` `H`(필요하면 더 강력한 `applys` `H`)를 호출한 다음 `auto_star`를 호출합니다. `eapply×` `H` 택틱은 없으니 대신 `apply×` `H`를 쓰세요.

큰 규모의 개발에서는 두 단계의 자동화를 쓰는 것이 편리할 수 있습니다. 보통은 `auto`처럼 빠른 택틱과 `jauto`처럼 느리지만 더 강력한 택틱을 함께 씁니다. 두 형태의 자동화가 매끄럽게 공존할 수 있도록 `LibTactics.v`는 `apply¬` `H`, `destruct¬` `H`, `subst¬`, `auto¬` 같은 택틱의 "물결표" 버전도 정의합니다. 물결표 기호의 의미는 `auto_tilde` 택틱이 정하며, 기본 구현은 `auto`입니다.

```coq (links := 30)
Ltac auto_tilde ::= auto.
```

이어지는 예제에서는 `auto_star`만 있으면 됩니다.

auto\_star의 대안으로, 아마 더 효율적일 수 있는 버전은 다음과 같습니다.

```coq (links := 31)
Ltac auto_star ::= try solve [ eassumption | auto | jauto ].
```

위와 같이 정의하면 `auto_star`는 먼저 가정을 이용해 목표를 풀어 보고, 실패하면 `auto`를 써 보고, 그래도 실패하면 `jauto`를 호출합니다. `jauto`가 `eassumption`이나 `auto`보다 엄밀히 더 강력하지만, 이 택틱들을 먼저 호출하는 것이 합리적입니다. 이 택틱들은 성공하면 시간을 많이 아껴 주고, 목표 증명에 실패하더라도 아주 빨리 실패하기 때문입니다.

# 자동화를 이용한 증명 예제
%%%
tag := "UseAuto-lab674"
file := "Example-Proofs-using-Automation"
number := false
%%%

"Software Foundations" 과정의 주요 정리들에 증명 탐색을 실제로 어떻게 적용하는지 살펴봅시다. 특히 결정성, 보존(preservation), 진행(progress) 같은 결과를 증명해 보겠습니다.

## 결정성
%%%
tag := "UseAuto-lab675"
number := false
%%%

```coq (links := 32)
Module DeterministicImp.
  Import Imp.
```

아래에 보인 IMP 언어에 대한 결정성 보조정리의 원래 증명을 떠올려 봅시다.

```coq (links := 33)
Theorem ceval_deterministic: ∀ c st st₁ st₂,
  st =[ c ]=> st₁ →
  st =[ c ]=> st₂ →
  st₁ = st₂.
Proof.
  intros c st st₁ st₂ E₁ E₂.
  generalize dependent st₂.
  induction E₁; intros st₂ E₂; inversion E₂; subst.
  - (* E_Skip *) reflexivity.
  - (* E_Asgn *) reflexivity.
  - (* E_Seq *)
    assert (st' = st'0) as EQ₁.
    { (* 단언의 증명 *) apply IHE1_1; assumption. }
    subst st'0.
    apply IHE1_2. assumption.
  (* E_IfTrue *)
  - (* b1이 true로 축약됨 *)
    apply IHE1. assumption.
  - (* b1이 false로 축약됨 (모순) *)
    rewrite H in H₅. inversion H₅.
  (* E_IfFalse *)
  - (* b1이 true로 축약됨 (모순) *)
    rewrite H in H₅. inversion H₅.
  - (* b1이 false로 축약됨 *)
      apply IHE1. assumption.
  (* E_WhileFalse *)
  - (* b1이 true로 축약됨 *)
    reflexivity.
  - (* b1이 false로 축약됨 (모순) *)
    rewrite H in H₂. inversion H₂.
  (* E_WhileTrue *)
  - (* b1이 true로 축약됨 (모순) *)
    rewrite H in H₄. inversion H₄.
  - (* b1이 false로 축약됨 *)
    assert (st' = st'0) as EQ₁.
    { (* 단언의 증명 *) apply IHE1_1; assumption. }
    subst st'0.
    apply IHE1_2. assumption.
Qed.
```

연습문제: 가능한 곳마다 `auto`를 써서 이 증명을 다시 작성해 보세요. (해답에서는 `auto`를 9번 사용합니다.)

```coq (links := 34)
Theorem ceval_deterministic': ∀ c st st₁ st₂,
  st =[ c ]=> st₁ →
  st =[ c ]=> st₂ →
  st₁ = st₂.
Proof.
  (* 여기를 채우세요 *) admit.
Admitted.
```

사실 자동화를 쓴다는 것은 단지 다른 택틱 한두 개 대신 `auto`를 호출하는 문제가 아닙니다. 자동화를 쓴다는 것은 증명을 작성하고 유지 보수하는 데 드는 수고를 최소화하도록 택틱 나열의 구성을 다시 생각하는 일입니다. `LibTactics.v`의 택틱을 쓰면 이 과정이 쉬워집니다. 그러니 자동화를 쓰는 방식을 최적화해 보기 전에, 먼저 결정성 증명을 다음과 같이 다시 작성해 봅시다.

* `intros` `x` `H` 대신 `introv` `H`를 씁니다.

* `generalize` `dependent` `x` 대신 `gen` `x`를 씁니다.

* `inversion` `H;` `subst` 대신 `inverts` `H`를 씁니다.

* `tryfalse`를 써서 모순을 처리하고, 문맥에 `beval` `st` `b₁` `=` `true`와 `beval` `st` `b₁` `=` `false`가 함께 나타나는 경우를 없앱니다.

```coq (links := 35)
Theorem ceval_deterministic'': ∀ c st st₁ st₂,
  st =[ c ]=> st₁ →
  st =[ c ]=> st₂ →
  st₁ = st₂.
Proof.
  introv E₁ E₂. gen st₂.
  induction E₁; intros; inverts E₂; tryfalse.
  - auto.
  - auto.
  - assert (st' = st'0). auto. subst. auto.
  - auto.
  - auto.
  - auto.
  - assert (st' = st'0). auto. subst. auto.
Qed.
```

깔끔한 증명 스크립트를 얻으려면 `assert` `(st'` `=` `st'0)` 호출을 없애야 합니다. 이런 택틱 호출은 이름이 자동으로 생성된 변수를 참조하므로 좋지 않습니다. 이런 종류의 택틱은 매우 깨지기 쉬운 경향이 있습니다. `assert` `(st'` `=` `st'0)` 택틱은 귀납 가설로부터 유도하려는 결론을 단언하는 데 쓰입니다. 그래서 이 결론을 명시적으로 적는 대신, Rocq에게 귀납 가설을 인스턴스화하라고 요청하고 어떻게 인스턴스화할지는 자동화가 알아내게 하겠습니다. `LibTactics.v`에서 설명하는 `forwards` 택틱이 바로 사실을 인스턴스화하는 일을 돕습니다. 그러면 이 예제에서 어떻게 작동하는지 봅시다.

```coq (links := 36)
Theorem ceval_deterministic''': ∀ c st st₁ st₂,
  st =[ c ]=> st₁ →
  st =[ c ]=> st₂ →
  st₁ = st₂.
Proof.
  (* assert 택틱 직전까지 증명을 다시 진행해 봅시다. *)
  introv E₁ E₂. gen st₂.
  induction E₁; intros; inverts E₂; tryfalse.
  - auto.
  - auto.
  (* 여러 증명을 비교하기 위해 목표를 복제합니다. *)
  - dup 4.

  (* 예전 증명: *)
  + assert (st' = st'0). apply IHE1_1. apply H₁.
    (* H: st' = st'0 을 만들어 냄. *) skip.

  (* 자동화를 쓰지 않은 새 증명: *)
  + forwards: IHE1_1. apply H₁.
    (* H: st' = st'0 을 만들어 냄. *) skip.

  (* 자동화를 쓴 새 증명: *)
  + forwards: IHE1_1. eauto.
    (* H: st' = st'0 을 만들어 냄. *) skip.

  (* 통합된 자동화를 쓴 새 증명: *)
  + forwards*: IHE1_1.
    (* H: st' = st'0 을 만들어 냄. *) skip.

Abort.
```

증명 스크립트를 다듬으려면 이제 별 기호를 써서 `auto` 호출을 한데 묶어 주기만 하면 됩니다. 그러면 결정성 증명을 택틱 10개 이하로 이루어진 단 4줄로 다시 쓸 수 있습니다.

```coq (links := 37)
Theorem ceval_deterministic'''': ∀ c st st₁ st₂,
  st =[ c ]=> st₁  →
  st =[ c ]=> st₂ →
  st₁ = st₂.
Proof.
  introv E₁ E₂. gen st₂.
  induction E₁; intros; inverts× E₂; tryfalse.
  - forwards*: IHE1_1. subst×.
  - forwards*: IHE1_1. subst×.
Qed.

End DeterministicImp.
```

## STLC의 보존
%%%
tag := "UseAuto-lab676"
number := false
%%%

`preservation` 보조정리의 증명을 어떻게 자동화할 수 있는지 살펴보기 위해, 먼저 이 보조정리를 진술하는 데 필요한 정의들을 가져옵시다.

```coq (links := 38)
Set Warnings "-notation-overridden,-parsing,-deprecated-hint-without-locality".
From PLF Require StlcProp.
Module PreservationProgressStlc.
Import Stlc.
Import StlcProp.
Import STLC.
Import STLCProp.
```

아래에 보인 STLC의 보존 증명을 생각해 봅시다. 이 증명은 이미 점 세 개 메커니즘을 통해 `eauto`를 사용하고 있습니다.

```coq (links := 39)
Theorem preservation : ∀ t t' T,
  <{ empty |-- t \in T }> →
  t --> t'  →
  <{ empty |-- t' \in T }>.
Proof with eauto.
  intros t t' T HT. generalize dependent t'.
  remember empty as Gamma.
  induction HT;
       intros t' HE; subst;
       try solve [inversion HE; subst; auto].
  - (* T_App *)
    inversion HE; subst...
    (* 대부분의 경우는 귀납법으로 바로 해결되며,
       eauto가 이를 처리합니다 *)
    + (* ST_AppAbs *)
      apply substitution_preserves_typing with T₂...
      inversion HT₁...
Qed.
```

연습문제: 점 세 개 표기법 대신 `LibTactics`의 택틱과 별 기호를 이용한 자동화 호출을 써서 이 증명을 다시 작성해 보세요. 더 구체적으로는, `inverts×`와 `applys×` 택틱을 활용해 `inverts`나 `applys`를 호출한 다음 `auto×`를 호출하도록 하세요.

```coq (links := 40)
Theorem preservation' : ∀ t t' T,
  <{ empty |-- t \in T }>  →
  t --> t'  →
  <{ empty |-- t' \in T }>.
Proof.
  (* 여기를 채우세요 *) admit.
Admitted.
```

## STLC의 진행
%%%
tag := "UseAuto-lab677"
number := false
%%%

진행 정리의 증명을 생각해 봅시다.

```coq (links := 41)
Theorem progress : ∀ t T,
  <{ empty |-- t \in T }> →
  value t ∨ ∃ t', t --> t'.
Proof with eauto.
  intros t T Ht.
  remember empty as Gamma.
  induction Ht; subst Gamma; auto.
  (* auto는 t가 값인 세 가지 경우를 모두 풉니다 *)
  - (* T_Var *)
    (* 모순: 빈 문맥에서는 변수에 타입을
       줄 수 없습니다 *)
    discriminate H.

  - (* T_App *)
    (* t = t1 t2.  t1이 값인지 아니면 한 단계 진행하는지에
       따라 경우를 나누어 진행합니다... *)
    right. destruct IHHt1...
    + (* t1이 값임 *)
      destruct IHHt2...
      × (* t2도 값임 *)
        eapply canonical_forms_fun in Ht₁; [|assumption].
        destruct Ht₁ as [x [t₀ H₁]]. subst.
        ∃ (<{ [x:=t₂]t₀ }>)...
      × (* t2가 한 단계 진행함 *)
        destruct H₀ as [t₂' Hstp]. ∃ (<{t₁ t₂'}>)...

    + (* t1이 한 단계 진행함 *)
      destruct H as [t₁' Hstp]. ∃ (<{t₁' t₂}>)...

  - (* T_If *)
    right. destruct IHHt1...

    + (* t1이 값임 *)
      destruct (canonical_forms_bool t₁); subst; eauto.

    + (* t1도 한 단계 진행함 *)
      destruct H as [t₁' Hstp]. ∃ <{if t₁' then t₂ else t₃}>...
Qed.
```

연습문제: 위의 증명을 최적화해 보세요. 힌트: `destruct×`와 `inverts×`를 활용하세요. 해답은 짧은 10줄에 들어갑니다.

```coq (links := 42)
Theorem progress' : ∀ t T,
  <{ empty |-- t \in T }> →
  value t ∨ ∃ t', t --> t'.
Proof.
  (* 여기를 채우세요 *) admit.
Admitted.

End PreservationProgressStlc.
```

## BigStep과 SmallStep
%%%
tag := "UseAuto-lab678"
number := false
%%%

```coq (links := 43)
From PLF Require Import Smallstep.
From Stdlib Require Import Program.
Module Semantics.
```

작은 걸음 축약 판단과 큰 걸음 축약 판단을 연관 짓는 증명을 생각해 봅시다.

```coq (links := 44)
Theorem multistep__eval : ∀ t v,
  normal_form_of step t v → ∃ n, v = C n ∧ t ==> n.
Proof.
  intros t v Hnorm.
  unfold normal_form_of in Hnorm.
  inversion Hnorm as [Hs Hnf]; clear Hnorm.
  rewrite nf_same_as_value in Hnf. inversion Hnf. clear Hnf.
  ∃ n. split. reflexivity.
  induction Hs; subst.
  - (* multi_refl *)
    apply E_C.
  - (* multi_step *)
    eapply step__eval. eassumption. apply IHHs. reflexivity.
Qed.
```

우리의 목표는 위의 증명을 최적화하는 것입니다. 일반적으로 귀납법은 별도의 보조정리로 분리하는 편이 더 쉽습니다. 그래서 먼저 귀납법을 적용하는 대상인 판단으로 이루어진 중간 결과를 증명하겠습니다.

연습문제: `introv`, `induction`, `subst`, 그리고 `apply×` 택틱을 써서 다음 결과를 증명해 보세요. 해답은 짧은 3줄에 들어갑니다.

```coq (links := 45)
Theorem multistep_eval_ind : ∀ t v,
  t -->* v → ∀ n, C n = v → t ==> n.
Proof.
  (* 여기를 채우세요 *) admit.
Admitted.
```

연습문제: 위의 보조정리를 이용해 `multistep__eval` 결과의 증명을 단순화해 보세요. `introv`, `inverts`, `split×`, `apply×` 택틱을 사용해야 합니다. 해답은 2줄에 들어갑니다.

```coq (links := 46)
Theorem multistep__eval' : ∀ t v,
  normal_form_of step t v → ∃ n, v = C n ∧ t ==> n.
Proof.
  (* 여기를 채우세요 *) admit.
Admitted.
```

두 증명을 하나로 합치려고 하면 `induction` 택틱의 한계 때문에 아마 실패할 것입니다. 실제로 이 택틱은 `t` `-->*` `(C` `n)`처럼 인자가 변수로만 이루어지지 않은 성질에 적용하면 정보를 잃습니다. 따라서 `dependent` `induction`이라는 더 강력한 택틱을 써야 합니다. (이 택틱은 위에서 한 것처럼 `Program` 라이브러리를 가져온 뒤에만 쓸 수 있습니다.)

연습문제: `multistep_eval_ind` 보조정리를 사용하지 않고 `multistep__eval` 보조정리를 증명해 보세요. 즉 `induction` 대신 `dependent` `induction` 택틱을 써서, `multistep_eval_ind`에 들어 있는 귀납법에 의한 증명을 그 자리에 풀어 넣으세요. 해답은 6줄에 들어갑니다.

```coq (links := 47)
Theorem multistep__eval'' : ∀ t v,
  normal_form_of step t v → ∃ n, v = C n ∧ t ==> n.
Proof.
  (* 여기를 채우세요 *) admit.
Admitted.

End Semantics.
```

## STLCRef의 보존
%%%
tag := "UseAuto-lab679"
number := false
%%%

```coq (links := 48)
From Stdlib Require Import Lia.
From PLF Require Import References.
From Stdlib Require Import Program.
Module PreservationProgressReferences.
Import STLCRef.
Hint Resolve store_weakening extends_refl : core.
```

`STLCRef`의 보존 증명은 `References` 장에 있습니다. 최적화된 증명 스크립트는 그 절반도 되지 않는 길이입니다. 다음 내용에서는 최적화된 증명 스크립트를 어떻게 만드는지 설명합니다. 그렇게 만든 보존 정리의 최적화된 증명 스크립트는 그 뒤에 나옵니다.

```coq (links := 49)
Theorem preservation : ∀ ST t t' T st st',
  <{ empty / ST |-- t \in T }> →
  store_well_typed ST st →
  t / st --> t' / st' →
  ∃ ST',
     extends ST' ST ∧
     <{ empty / ST' |-- t' \in T }> ∧
     store_well_typed ST' st'.
Proof.
  (* 예전: Proof with eauto using store_weakening, extends_refl.
     새 방식: Proof. 라고 쓰고, 두 보조정리는 이 보조정리의 증명 전에
     힌트로 등록합니다. 힌트의 스코프를 제한하려면 섹션 안에서
     등록할 수도 있습니다. *)

  remember empty as Gamma.
  introv Ht. gen t'.
  induction Ht; introv HST Hstep;

  (* 예전: subst; try solve_by_invert; inversion Hstep; subst;
           try (eauto using store_weakening, extends_refl)
     새 방식: subst Gamma; inverts Hstep; eauto.
     무엇을 치환하는지 더 정확하게 지정하고 싶고,
     너무 느린 try solve_by_invert는
     호출하고 싶지 않기 때문입니다. *)
   subst Gamma; inverts Hstep; eauto.

  (* T_App *)
  - (* ST_AppAbs *)
  (* 예전:
      exists ST.
      inversion Ht1; subst.
      split; try split... eapply substitution_preserves_typing... *)
  (* 새 방식: inversion 대신 inverts를, 논리곱을 쪼개는 데는
     splits를, eapply... 대신 applys×를 씁니다 *)
  ∃ ST. inverts Ht₁. splits×. applys× substitution_preserves_typing.

  - (* ST_App1 *)
  (* 예전:
      eapply IHHt1 in H0...
      destruct H0 as ST' [Hext [Hty Hsty]].
      exists ST'... *)
  (* 새 방식: eapply IHHt1 in H0... 택틱은 IHHt1을 H0에 적용합니다.
     그런데 IHHt1을 적용할 수 있는 대상은 H0뿐이므로
     eauto가 스스로 이를 알아낼 수 있습니다. forwards 택틱은
     IHHt1의 모든 인자를 인스턴스화하는 데 쓰이며,
     필요하면 존재 변수와 하위 목표를 만들어 냅니다. *)
  forwards: IHHt1. eauto. eauto. eauto.
  (* 이 시점에서 forwards가 방금 만들어 낸 가설 H를
     분해해야 합니다. 이 일은 jauto의 전처리 단계 중
     첫 번째 부분이 해 줍니다. *)
  jauto_set_hyps; intros.
  (* 이제 목표를 분해하는 일만 남았는데, 이는 jauto의 전처리
     단계 중 두 번째 부분이 해 줍니다. *)
  jauto_set_goal; intros.
  (* 그러면 생성된 하위 목표는 모두 eauto로 풀 수 있습니다. *)
  eauto. eauto. eauto.

  - (* ST_App2 *)
  (* 예전:
      eapply IHHt2 in H5...
      destruct H5 as ST' [Hext [Hty Hsty]].
      exists ST'... *)
  (* 새 방식: 이번에는 IHHt2에 대해 forwards를 호출해야 하는데,
     forwards×라고 써서 바로 jauto를 호출하면
     택틱 하나로 목표를 증명할 수 있습니다! *)
  forwards*: IHHt2.

  (* 같은 요령이 다른 많은 하위 목표에도 통합니다. *)
  - forwards*: IHHt.
  - forwards*: IHHt.
  - forwards*: IHHt1.
  - forwards*: IHHt2.
  - forwards*: IHHt1.

  - (* T_Ref *)
  + (* ST_RefValue *)
    (* 예전:
        exists (ST ++ T1::nil).
        inversion HST; subst.
        split.
        { apply extends_app. }
        split.
        { replace <{ Ref T1 }>
            with <{ Ref {store_Tlookup (length st) (ST ++ T1::nil)} }>.
          { apply T_Loc.
            rewrite <- H. rewrite length_app, add_comm. simpl. lia. }
          unfold store_Tlookup. rewrite <- H. rewrite nth_eq_last.
          reflexivity. }
        apply store_well_typed_app; assumption. *)
    (* 새 방식: 이 증명 경우에서는 가설을 지우지 않고
       inversion을 수행해야 합니다. inverts keep 택틱이
       바로 이 용도입니다. *)
    ∃ (ST ++ T₁::nil). inverts keep HST. splits.
    (* 첫 번째 하위 목표의 증명은 바꿀 필요가 없습니다 *)
      apply extends_app.
    (* 두 번째 하위 목표에서는 T_loc를 적용하기 전에 replace를
       손으로 하지 않도록 applys_eq 택틱을 씁니다. *)
      applys_eq T_Loc.
    (* 다음 증명 경우는 다듬기 어렵습니다. 진술이 자동화에
       적합하지 않은 app_nth2 보조정리에 의존하기 때문입니다.
       이 증명 경우는 뒤에서 다시 다루겠습니다. *)
        unfold store_Tlookup. rewrite <- H. rewrite× app_nth2.
    (* 마지막으로 apply ..; assumption 을 apply× .. 로 바꿉니다 *)
        rewrite Nat.sub_diag. simpl. reflexivity.
    (* 부등식을 정당화하는 데 rewrite <- H 를 호출할 필요는 없습니다.
       lia 택틱이 H를 스스로 활용할 수 있기 때문입니다.
       따라서 length_app 재작성과 lia 택틱 호출만 남고,
       app의 정의를 펼치기 위한 simpl 호출이
       덧붙습니다. *)
        rewrite length_app. simpl. lia.
      apply× store_well_typed_app.
  - forwards*: IHHt.

  - (* T_Deref *)
  + (* ST_DerefLoc *)
  (* 예전:
      exists ST. split; try split...
      destruct HST as _ Hsty.
      replace T1 with (store_Tlookup l ST).
      apply Hsty...
      inversion Ht; subst... *)
  (* 새 방식: 먼저 ∃ ST 와 splits×를 호출합니다. *)
  ∃ ST. splits×.
  (* 새 방식: destruct HST as [_ Hsty] 를 다음으로 바꿉니다 *)
  lets [_ Hsty]: HST.
  (* 새 방식: 그다음 Hsty를 적용하기 전에 replace를 손으로
     할 필요가 없도록 applys_eq 택틱을 씁니다. *)
  applys_eq× Hsty.
  (* 새 방식: 그러면 inversion;subst 대신 inverts를 호출할 수 있습니다 *)
  inverts× Ht.

  - forwards*: IHHt.

  - (* T_Assign *)
  + (* ST_Assign *)
  (* 예전:
      exists ST. split; try split...
      eapply assign_pres_store_typing...
      inversion Ht1; subst... *)
  (* 새 방식: 더 나은 택틱을 쓰기만 하면 됩니다 *)
  ∃ ST. splits×. applys× assign_pres_store_typing. inverts× Ht₁.

  - forwards*: IHHt1.
  - forwards*: IHHt2.
Qed.
```

다듬기 어려웠던 증명 경우로 돌아가 봅시다. 어려움은 `nth_eq_last`의 진술에서 비롯되는데, 이 진술은 `nth` `(length` `l)` `(l` `++` `x::nil)` `d` `=` `x` 꼴입니다. 이 보조정리는 활용하기 어렵습니다. 첫 번째 인자인 `length` `l`에 등장하는 리스트 `l`이 `l` `++` `x::nil`에 나타나는 `l`과 정확히 같아야 하기 때문입니다. 실제로는 첫 번째 인자가 `length` `l`과 같다는 것은 증명할 수 있지만 `length` `l`과 구문적으로 같지는 않은 자연수 `n`인 경우가 많습니다. `nth_eq_last`를 쉽게 적용할 수 있게 하는 간단한 해결책이 있습니다. 중간 변수 `n`을 명시적으로 도입해서, 목표가 `n` `=` `length` `l`이라고 단언하는 전제와 함께 `nth` `n` `(l` `++` `x::nil)` `d` `=` `x`가 되게 하는 것입니다.

```coq (links := 50)
Lemma nth_eq_last' : ∀ (A : Type) (l : list A) (x d : A) (n : nat),
  n = length l → nth n (l ++ x::nil) d = x.
Proof. intros. subst. apply nth_eq_last. Qed.
```

그러면 보존 정리에서 `ref`에 대한 증명 경우를 훨씬 쉽게 증명할 수 있습니다. 이제 `rewrite` `nth_eq_last'`가 성공하기 때문입니다.

```coq (links := 51)
Lemma preservation_ref : ∀ (st:store) (ST : store_ty) T₁,
  length ST = length st →
  <{{ Ref T₁ }}> = <{{ Ref $(store_Tlookup (length st) (ST ++ T₁::nil)) }}>.
Proof.
  intros. dup.

  (* 첫 번째 증명: unfold를 명시적으로 사용 *)
  unfold store_Tlookup. rewrite× nth_eq_last'.

  (* 두 번째 증명: fequal을 호출 *)
  fequal. symmetry. apply× nth_eq_last'.
Qed.
```

최적화된 보존 증명을 정리하면 다음과 같습니다.

```coq (links := 52)
Theorem preservation' : ∀ ST t t' T st st',
  <{ empty / ST |-- t \in T }> →
  store_well_typed ST st →
  t / st --> t' / st' →
  ∃ ST',
     extends ST' ST ∧
     <{ empty / ST' |-- t' \in T }> ∧
     store_well_typed ST' st'.
Proof.
  remember empty as Gamma.
  introv Ht. gen t'.
  induction Ht; introv HST Hstep; subst Gamma; inverts Hstep; eauto.
  - ∃ ST. inverts Ht₁. splits×. applys× substitution_preserves_typing.
  - forwards*: IHHt1.
  - forwards*: IHHt2.
  - forwards*: IHHt.
  - forwards*: IHHt.
  - forwards*: IHHt1.
  - forwards*: IHHt2.
  - forwards*: IHHt1.
  - ∃ (ST ++ T₁::nil). inverts keep HST. splits.
    apply extends_app.
    applys_eq T_Loc.
      unfold store_Tlookup. rewrite× nth_eq_last'.
      rewrite length_app. simpl. lia.
    apply× store_well_typed_app.
  - forwards*: IHHt.
  - ∃ ST. splits×. lets [_ Hsty]: HST.
    applys_eq× Hsty. inverts× Ht.
  - forwards*: IHHt.
  - ∃ ST. splits×. applys× assign_pres_store_typing. inverts× Ht₁.
  - forwards*: IHHt1.
  - forwards*: IHHt2.
Qed.
```

## STLCRef의 진행
%%%
tag := "UseAuto-lab680"
number := false
%%%

`STLCRef`의 진행 증명은 `References` 장에 있습니다. 여기서도 최적화된 증명 스크립트는 길이가 약 절반입니다.

```coq (links := 53)
Theorem progress : ∀ ST t T st,
  <{ empty / ST |-- t \in T }> →
  store_well_typed ST st →
  (value t ∨ ∃ t' st', t / st --> t' / st').
Proof.
  introv Ht HST. remember empty as Gamma.
  induction Ht; subst Gamma; tryfalse; try solve [left*].
  - right. destruct× IHHt1 as [K|].
    inverts K; inverts Ht₁.
     destruct× IHHt2.
  - right. destruct× IHHt as [K|].
    inverts K; try solve [inverts Ht]. eauto.
  - right. destruct× IHHt as [K|].
    inverts K; try solve [inverts Ht]. eauto.
  - right. destruct× IHHt1 as [K|].
    inverts K; try solve [inverts Ht₁].
     destruct× IHHt2 as [M|].
      inverts M; try solve [inverts Ht₂]. eauto.
  - right. destruct× IHHt1 as [K|].
    inverts K; try solve [inverts Ht₁]. destruct× n.
  - right. destruct× IHHt.
  - right. destruct× IHHt as [K|].
    inverts K; inverts Ht as M.
      inverts HST as N. rewrite× N in M.
  - right. destruct× IHHt1 as [K|].
    destruct× IHHt2.
     inverts K; inverts Ht₁ as M.
     inverts HST as N. rewrite× N in M.
Qed.

End PreservationProgressReferences.
```

## 서브타이핑
%%%
tag := "UseAuto-lab681"
number := false
%%%

```coq (links := 54)
From PLF Require Sub.
Module SubtypingInversion.
Import Sub.STLCSub.
```

서브타이핑이 있는 타입 시스템에서 추상화의 타이핑 판단에 대한 역전 보조정리를 생각해 봅시다.

```coq (links := 55)
Lemma abs_arrow : ∀ x S₁ s₂ T₁ T₂,
  <{ empty |-- \x:S₁,s₂ \in T₁→T₂ }> →
     T₁ <: S₁
  ∧ <{ x ⊢> S₁ |-- s₂ \in T₂ }>.
Proof with eauto.
  intros x S₁ s₂ T₁ T₂ Hty.
  apply typing_inversion_abs in Hty.
  destruct Hty as [S₂ [Hsub Hty1]].
  apply sub_inversion_arrow in Hsub.
  destruct Hsub as [U₁ [U₂ [Heq [Hsub1 Hsub2]]]].
  injection Heq as Heq; subst...
Qed.
```

연습문제: `introv`, `lets`, `inverts×`를 써서 이 증명 스크립트를 최적화해 보세요. 특히 `apply` `K` `in` `H.` `destruct` `H` `as` `I` 패턴을 `lets` `I:` `K` `H`로 바꾸면 유용할 것입니다. 해답은 3줄에 들어갑니다.

```coq (links := 56)
Lemma abs_arrow' : ∀ x S₁ s₂ T₁ T₂,
  <{ empty |-- \x:S₁,s₂ \in T₁→T₂ }> →
     T₁ <: S₁
  ∧ <{ x ⊢> S₁ |-- s₂ \in T₂ }>.
Proof.
  (* 여기를 채우세요 *) admit.
Admitted.

End SubtypingInversion.
```

# 증명 탐색의 고급 주제
%%%
tag := "UseAuto-lab682"
file := "Advanced-Topics-in-Proof-Search"
number := false
%%%

## 보조정리를 올바르게 진술하기
%%%
tag := "UseAuto-lab683"
number := false
%%%

깊이 우선 전략 때문에 `eauto`는 짧은 증명이 존재하더라도 탐색 깊이가 늘어남에 따라 지수적으로 느려질 수 있습니다. 일반적으로 증명 탐색이 적당히 빠르게 돌게 하려면 5나 6보다 큰 탐색 깊이는 쓰지 않는 것이 좋습니다. 또한 적용 가능한 보조정리의 수를 최소화하도록 노력하고, 대개는 그 증명이 존재 변수를 쓸모 있게 인스턴스화해 주는 가설을 앞에 두는 것이 좋습니다.

사실 `eauto`가 어떤 목표를 풀 수 있는지는 가설을 진술하는 순서에 따라 실제로 달라집니다. 다음 예에서 이 점을 볼 수 있습니다. 여기서 `P`는 자연수에 대한 성질로, 0이 아닌 어떤 `m`에 대해서라도 `P` `m`이 성립하기만 하면 모든 `n`에 대해 `P` `n`이 성립하는 성질입니다. 목표는 `P` `2`가 `P` `1`을 함의함을 증명하는 것입니다. `P`에 대한 가설을 `∀` `n` `m,` `P` `m` `→` `m` `≠` `0` `→` `P` `n` 꼴로 진술하면 `eauto`가 통합니다. 하지만 `∀` `n` `m,` `m` `≠` `0` `→` `P` `m` `→` `P` `n` 꼴로 진술하면 `eauto` 택틱은 실패합니다.

```coq (links := 57)
Lemma order_matters_1 : ∀ (P : nat→Prop),
  (∀ n m, P m → m ≠ 0 → P n) →
  P 5 →
  P 1.
Proof.
  eauto. (* 성공 *)
  (* 증명: intros P H K. eapply H. apply K. auto. *)
Qed.

Lemma order_matters_2 : ∀ (P : nat→Prop),
  (∀ n m, m ≠ 0 → P m → P n) →
  P 5 →
  P 1.
Proof.
  eauto. (* 실패 *)

  (* 이유를 알아보기 위해 앞의 증명을 다시 진행해 봅시다 *)
  intros P H K.
  eapply H.
  (* eapply를 적용하고 나면 두 하위 목표 ?X ≠ 0 과
     P ?X 가 남습니다. 여기서 ?X는 존재 변수입니다. *)
  (* 첫 번째 하위 목표는 eauto가 쉽게 풉니다. ?X를
     ?X ≠ 0 을 만족하는 가장 간단한 값인 1로
     인스턴스화하기만 하면 됩니다. *)
  eauto.
  (* 그런데 그러면 두 번째 목표는 P 1 이 되는데, 이는 우리가
     출발했던 곳입니다. 그래서 eauto는 여기서 막힙니다. *)
Abort.
```

가설 `∀` `n` `m,` `P` `m` `→` `m` `≠` `0` `→` `P` `n`은 eauto 친화적이지만 `∀` `n` `m,` `m` `≠` `0` `→` `P` `m` `→` `P` `n`은 전혀 그렇지 않다는 점을 이해하는 것이 매우 중요합니다. `P` `m`이 성립하는 `m` 값을 추측한 다음 `m` `≠` `0`이 성립하는지 확인하는 방식은 잘 통합니다. `P` `m`이 성립하는 `m` 값은 몇 개 되지 않기 때문입니다. 그러니 `eauto`가 올바른 값을 찾아낼 가능성이 높습니다. 반면 `m` `≠` `0`인 `m` 값을 추측한 다음 `P` `m`이 성립하는지 확인하는 방식은 잘 통하지 않습니다. `m` `≠` `0`은 만족하지만 `P` `m`은 만족하지 않는 `m` 값이 많기 때문입니다.

## 증명 탐색 중 정의 펼치기
%%%
tag := "UseAuto-lab684"
number := false
%%%

형식적 개발에서는 중간 정의를 쓰는 것이 일반적으로 권장됩니다. 대개 진술이 더 간결하고 읽기 쉬워지기 때문입니다. 하지만 정의 때문에 증명을 자동화하기가 조금 더 어려워질 수 있습니다. 문제는 증명 탐색 메커니즘이 언제 정의를 펼쳐야 하는지 알기가 쉽지 않다는 것입니다. 증명 탐색을 호출하기 전에 모든 정의를 펼쳐 버리는 단순한 전략은 큰 증명으로 확장되지 않으므로 쓰지 않는다는 점에 유의하세요. 이 절에서는 증명 탐색을 호출하기 전에 정의를 손으로 펼치지 않아도 되게 하는 몇 가지 기법을 소개합니다.

정의를 다루는 방법을 보여 주기 위해, `P`를 자연수에 대한 추상적인 성질이라 하고, `myFact`를 3 이하인 모든 `x`에 대해 `P` `x`가 성립한다는 명제를 나타내는 정의라고 합시다.

```coq (links := 58)
Axiom P : nat → Prop.

Definition myFact := ∀ x, x ≤ 3 → P x.
```

모든 `x`에 대해 `P` `x`가 성립한다는 가정 아래 `myFact`를 증명하는 것은 자명해야 합니다. 그런데도 `myFact`의 정의를 명시적으로 펼치지 않으면 `auto`는 이를 증명하지 못합니다.

```coq (links := 59)
Lemma demo_hint_unfold_goal_1 :
  (∀ x, P x) →
  myFact.
Proof.
  auto. (* 증명 탐색은 어떻게 해야 할지 모릅니다, *)
  unfold myFact. auto. (* 정의를 펼쳐 주지 않는 한. *)
Qed.
```

증명 의무로 나타나는 정의를 펼치는 일을 자동화하려면 `Hint` `Unfold` `myFact` 명령을 써서, 목표에 `myFact`가 나타나면 언제나 `myFact`를 펼쳐 보라고 Rocq에게 알려 줄 수 있습니다.

```coq (links := 60)
Hint Unfold myFact : core.
```

이번에는 자동화가 `myFact`의 정의 안쪽까지 꿰뚫어 볼 수 있습니다.

```coq (links := 61)
Lemma demo_hint_unfold_goal_2 :
  (∀ x, P x) →
  myFact.
Proof. auto. Qed.
```

하지만 `Hint` `Unfold` 메커니즘은 목표에 나타나는 정의를 펼칠 때만 작동합니다. 일반적으로 증명 탐색은 문맥에 있는 정의를 펼치지 않습니다. 예를 들어 `True` `→` `myFact`라는 가정 아래 `P` `3`이 성립함을 증명하려 한다고 합시다.

```coq (links := 62)
Lemma demo_hint_unfold_context_1 :
  (True → myFact) →
  P 3.
Proof.
  intros.
  auto. (* 실패 *)
  unfold myFact in ×. auto. (* 성공 *)
Qed.
```

사실 앞의 규칙에는 예외가 하나 있습니다. 가설에 나타나는 상수는 그 가설을 현재 목표에 바로 적용할 수 있으면 자동으로 펼쳐집니다. 예를 들어 아래에서 보듯이 `auto`는 `myFact` `→` `P` `3`을 증명할 수 있습니다.

```coq (links := 63)
Lemma demo_hint_unfold_context_2 :
  myFact →
  P 3.
Proof. auto. Qed.
```

## 모순인 목표를 증명하기 위한 자동화
%%%
tag := "UseAuto-lab685"
number := false
%%%

이 절에서는 부정으로 끝나는 보조정리는 대개 힌트로 쓸모가 없고, 결론이 `False`인 보조정리는 유용한 힌트가 될 수 있지만 그런 것이 너무 많으면 증명 탐색이 비효율적이 된다는 것을 살펴보겠습니다. 또한 이 효율 문제를 피해 가는 실용적인 우회 방법도 알아보겠습니다.

3 이하인 수는 3보다 크지 않다고 단언하는 다음 보조정리를 생각해 봅시다.

```coq (links := 64)
Parameter le_not_gt : ∀ x,
  (x ≤ 3) →
  ¬ (x > 3).
```

이를 동치인 형태로, 3보다 큰 수는 3 이하가 아니라고 진술할 수도 있습니다.

```coq (links := 65)
Parameter gt_not_le : ∀ x,
  (x > 3) →
  ¬ (x ≤ 3).
```

사실 두 진술은 모두 `x` `≤` `3`과 `x` `>` `3`이 모순이라는 것, 즉 둘이 함께 `False`를 함의한다고 진술하는 세 번째 진술과 동치입니다.

```coq (links := 66)
Parameter le_gt_false : ∀ x,
  (x ≤ 3) →
  (x > 3) →
  False.
```

다음 탐구의 목적은 세 진술 가운데 어느 것이 증명 자동화에 가장 편리한지 알아내는 것입니다. 이어지는 내용은 추가하는 힌트의 스코프를 제한하기 위해 `Section` 안에 들어 있습니다. 다시 말해 섹션이 끝나고 나면 섹션 안에서 추가한 힌트는 더 이상 활성화되어 있지 않습니다.

```coq (links := 67)
Section DemoAbsurd1.
```

첫 번째 보조정리 `le_not_gt`를 힌트로 추가해 보고, 명제 `∃` `x,` `x` `≤` `3` `∧` `x` `>` `3`이 모순임을 증명할 수 있는지 봅시다.

```coq (links := 68)
Hint Resolve le_not_gt : core.

Lemma demo_auto_absurd_1 :
  (∃ x, x ≤ 3 ∧ x > 3) →
  False.
Proof.
  intros. jauto_set. (* 가정을 분해합니다 *)
  (* debug *) eauto. (* le_not_gt를 적용할 수 있다는 것을 알아채지 못합니다 *)
  eapply le_not_gt. eauto. eauto.
Qed.
```

`gt_not_le` 보조정리는 `le_not_gt`와 대칭적이므로 나을 것이 없습니다. 세 번째 보조정리 `le_gt_false`는 더 유용한 힌트입니다. 결론이 `False`이므로 현재 목표가 `False`일 때 증명 탐색이 이를 적용해 보기 때문입니다.

```coq (links := 69)
Hint Resolve le_gt_false : core.

Lemma demo_auto_absurd_2 :
  (∃ x, x ≤ 3 ∧ x > 3) →
  False.
Proof.
  dup.

  (* 자세한 버전: *)
  intros. jauto_set. (* debug *) eauto.

  (* 짧은 버전: *)
  jauto.
Qed.
```

요컨대 `H₁` `→` `H₂` `→` `False` 꼴의 보조정리는 `H₁` `→` `¬` `H₂`보다 훨씬 효과적인 힌트입니다. 부정 기호 `¬`의 정의를 감안하면 두 진술이 동치인데도 말입니다.

그렇긴 하지만 결론이 `False`인 보조정리를 힌트로 추가할 때는 조심해야 합니다. 목표 `False`에 이를 때마다 증명 탐색 메커니즘이 알맞은 힌트를 적용하기 전에 결론이 `False`인 힌트를 모두 적용해 볼 수도 있기 때문입니다.

```coq (links := 70)
End DemoAbsurd1.
```

결론이 `False`인 보조정리를 힌트로 추가하는 것은 국소적으로는 매우 효과적인 해결책일 수 있습니다. 하지만 이 방식은 전역 힌트로는 확장되지 않습니다. 실제로 쓰는 대부분의 경우에는 모순을 유도하는 데 활용할 보조정리의 이름을 직접 주는 것이 합리적입니다. `LibTactics`가 제공하는 `false` `H` 택틱이 바로 이 용도입니다. `false` `H`는 목표를 `False`로 바꾸고 `eapply` `H`를 호출합니다. 그 동작은 다음과 같습니다. 세 진술 `le_not_gt`, `gt_not_le`, `le_gt_false` 중 어느 것이든 쓸 수 있다는 점을 눈여겨보세요.

```coq (links := 71)
Lemma demo_false : ∀ x,
  (x ≤ 3) →
  (x > 3) →
  4 = 5.
Proof.
  intros. dup 4.

  (* 실패한 증명: *)
  - false. eapply le_gt_false.
    + auto. (* 여기서 auto는 ?x ≤ 3 을 H를 써서 증명하지 않고
             보조정리 le_refl : ∀ x, x ≤ x 를 써서 증명합니다. *)
    (* 두 번째 하위 목표는 3 > 3 이 되는데, 이는 증명할 수 없습니다. *)
    + skip.

  (* 올바른 증명: *)
  - false. eapply le_gt_false.
    + eauto. (* 여기서 eauto는 기대한 대로 H를 써서 ?x ≤ 3 을 증명합니다 *)
    + eauto. (* 그래서 두 번째 하위 목표는 x > 3 이 됩니다 *)

  (* false를 사용한 같은 증명: *)
  - false le_gt_false. eauto. eauto.

  (* le_not_gt 와 gt_not_le 보조정리도 마찬가지로 통합니다 *)
  - false le_not_gt. eauto. eauto.

Abort.
```

위의 예에서 `false` `le_gt_false;` `eauto`는 목표를 증명하지만 `false` `le_gt_false;` `auto`는 증명하지 못합니다. `auto`가 존재 변수를 올바르게 인스턴스화하지 못하기 때문입니다. `false×` `le_gt_false`도 통하지 않는다는 점에 유의하세요. 별 기호는 `auto`를 먼저 호출해 보기 때문입니다. 따라서 증명을 마무리하는 방법은 두 가지입니다. `false` `le_gt_false;` `eauto`를 호출하거나 `false×` `(le_gt_false` `3)`을 호출하는 것입니다.

## 추이성 보조정리를 위한 자동화
%%%
tag := "UseAuto-lab686"
number := false
%%%

어떤 보조정리는 증명 탐색을 아주 심하게 느리게 만들기 때문에 절대 힌트로 추가하면 안 됩니다. 대표적인 예가 추이성에 관한 결과입니다. 이 절에서는 그 문제를 설명하고 일반적인 우회 방법을 소개합니다.

`typ` 타입의 두 대상 `S`와 `T`를 연관 짓는, `subtype` `S` `T`로 쓰는 서브타이핑 관계를 생각해 봅시다. 이 관계가 반사적이고 추이적임이 이미 증명되어 있다고 가정합시다. 해당 보조정리의 이름은 `subtype_refl`과 `subtype_trans`입니다.

```coq (links := 72)
Parameter typ : Type.

Parameter subtype : typ → typ → Prop.

Parameter subtype_refl : ∀ T,
  subtype T T.

Parameter subtype_trans : ∀ S T U,
  subtype S T → subtype T U → subtype S U.
```

반사성을 힌트로 추가하는 것은 대개 좋은 생각이므로, 서브타이핑의 반사성을 힌트로 추가해 봅시다.

```coq
Hint Resolve subtype_refl : core.
```

추이성을 힌트로 추가하는 것은 대개 나쁜 생각입니다. 이유를 알아보기 위해 추이성을 힌트로 추가하고 어떻게 되는지 봅시다. 힌트는 한번 추가하면 제거할 수 없으므로, "섹션"을 열어서 추이성 힌트의 스코프를 그 섹션으로 제한하겠습니다.

```coq (links := 73)
Section HintsTransitivity.

Hint Resolve subtype_trans : core.
```

이제 목표 `∀` `S` `T,` `subtype` `S` `T`를 생각해 봅시다. 이 목표는 분명히 풀릴 가망이 없습니다. 이 목표에 `eauto`를 호출해 봅시다.

```coq (links := 74)
Lemma transitivity_bad_hint_1 : ∀ S T,
  subtype S T.
Proof.
  intros. (* debug *) eauto. (* 106개의 적용을 조사합니다... *)
Abort.
```

섹션을 닫고 나면 `subtype_trans` 힌트는 더 이상 활성화되어 있지 않다는 점에 유의하세요.

```coq (links := 75)
End HintsTransitivity.
```

앞의 예에서 증명 탐색은 추이성과 반사성을 가능한 모든 방법으로 적용해 보느라 시간을 많이 썼습니다. 그 과정을 요약하면 다음과 같습니다. 첫 번째 목표는 `subtype` `S` `T`입니다. 반사성은 적용되지 않으므로 `eauto`는 추이성을 적용하고, 그 결과 두 하위 목표 `subtype` `S` `?X`와 `subtype` `?X` `T`가 생깁니다. 첫 번째 하위 목표 `subtype` `S` `?X`는 반사성을 적용하기만 하면 되므로 쉽게 풀립니다. 이때 `?X`가 `S`와 단일화됩니다. 그래서 두 번째 하위 목표 `subtype` `?X` `T`는 `subtype` `S` `T`가 되는데, 이는 정확히 우리가 출발했던 목표입니다...

추이성 보조정리의 문제는 서브타이핑 관계로 끝나는 모든 목표에 적용할 수 있다는 것입니다. 그래서 `eauto`는 대부분 목표를 푸는 데 도움이 되지 않는데도 계속 이를 적용해 봅니다. 따라서 추이성 보조정리는 절대 증명 탐색의 힌트로 추가하면 안 됩니다.

효율을 포기하지 않고도 자동화가 추이성 보조정리를 활용하게 하는 일반적인 우회 방법이 있습니다. 이 우회 방법은 "외부 힌트(external hint)"라는 강력한 메커니즘에 기반합니다. 이 메커니즘을 쓰면 증명 탐색 중에 특정 보조정리를 시도해 봐야 하는 조건을 직접 기술할 수 있습니다.

서브타이핑의 추이성의 경우, 증명 문맥에 이미 `subtype` `S` `T` 꼴이나 `subtype` `T` `U` 꼴의 가정이 있을 때에만 `subtype` `S` `U` 꼴의 목표에 추이성 보조정리를 적용해 보라고 Rocq에게 알려 주겠습니다. 다시 말해 이 적용이 도움이 될 수도 있다는 증거가 있을 때에만 추이성 보조정리를 적용합니다. 이 "외부 힌트"를 설정하려면 다음과 같이 써야 합니다.

```coq (links := 76)
Hint Extern 1 (subtype ?S ?U) ⇒
  match goal with
  | H: subtype S ?T ⊢ _ ⇒ apply (@subtype_trans S T U)
  | H: subtype ?T U ⊢ _ ⇒ apply (@subtype_trans S T U)
  end : core.
```

이 힌트 선언은 다음과 같이 이해할 수 있습니다.

* "Hint Extern"은 힌트를 도입합니다.

* 숫자 "1"은 증명 탐색의 우선순위에 해당합니다. 실제로는 어떤 우선순위를 쓰는지가 그다지 중요하지 않습니다.

* 패턴 `subtype` `?S` `?U`는 이 패턴을 적용해야 하는 목표의 종류를 기술합니다. 물음표는 변수 `?S`와 `?U`가 힌트 기술의 나머지 부분에서 어떤 값에 바인딩되어야 함을 나타냅니다.

* `match` `goal` `with` `...` `end` 구문은 목표나 증명 문맥, 또는 둘 다에서 패턴을 인식하려고 시도합니다.

* 첫 번째 패턴은 `H:` `subtype` `S` `?T` `⊢` `_`입니다. 이는 문맥에 `subtype` `S` `?T` 타입의 가설 `H`가 있어야 함을 나타냅니다. 여기서 `S`는 목표에 있는 것과 같아야 하고, `?T`는 어떤 값이어도 됩니다.

* `H:` `subtype` `S` `?T` `⊢` `_` 끝의 기호 `⊢` `_`는 증명 의무가 어떤 모습이어야 하는지에 대해 더 이상 조건을 두지 않는다는 뜻입니다.

* 그 뒤에 오는 분기 `⇒` `apply` `(@subtype_trans` `S` `T` `U)`는 목표가 `subtype` `S` `U` 꼴이고 `subtype` `S` `T` 꼴의 가설이 있으면, 인자 `S`, `T`, `U`로 인스턴스화한 추이성 보조정리를 적용해 봐야 함을 나타냅니다. (참고: `subtype_trans` 앞의 기호 `@`는 사실 "Implicit Arguments" 기능이 활성화되어 있을 때만 필요합니다.)

* `H:` `subtype` `?T` `U` 꼴의 가설에 해당하는 다른 분기도 대칭적입니다.

참고: 같은 외부 힌트를 다른 어떤 추이적 관계에도 재사용할 수 있습니다. `subtype`을 그 관계의 이름으로 바꾸기만 하면 됩니다.

이 힌트가 어떻게 동작하는지 보여 주는 예를 봅시다.

```coq (links := 77)
Lemma transitivity_workaround_1 : ∀ T₁ T₂ T₃ T₄,
  subtype T₁ T₂ →
  subtype T₂ T₃ →
  subtype T₃ T₄ →
  subtype T₁ T₄.
Proof.
  intros. (* debug *) eauto. (* 추적 결과를 보면 외부 힌트가 사용되는 것을 알 수 있습니다 *)
Qed.
```

새 외부 힌트가 복잡도 폭발 문제를 겪지 않는다는 것도 확인할 수 있습니다.

```coq (links := 78)
Lemma transitivity_workaround_2 : ∀ S T,
  subtype S T.
Proof.
  intros. (* debug *) eauto. (* 0개의 적용을 조사합니다 *)
Abort.
```

# 결정 절차
%%%
tag := "UseAuto-lab687"
file := "Decision-Procedures"
number := false
%%%

결정 절차는 진술이 특정한 꼴을 갖춘 증명 의무를 풀 수 있습니다. 이 절에서는 유용한 결정 절차 세 가지를 설명합니다. `lia` 택틱은 산술과 부등식이 들어 있는 목표를 처리하지만, 일반적인 곱셈은 처리하지 못합니다. `ring` 택틱은 곱셈을 포함한 산술이 들어 있는 목표를 처리하지만, 부등식은 지원하지 않습니다. `congruence` 택틱은 증명 문맥에 있는 등식을 활용해 등식과 같지 않음을 증명할 수 있습니다.

## Lia
%%%
tag := "UseAuto-lab688"
number := false
%%%

`lia` 택틱은 자연수(`nat` 타입)뿐 아니라 정수(`ZArith` 모듈을 포함하면 쓸 수 있는 `Z` 타입)도 지원합니다. 덧셈, 뺄셈, 등식, 부등식을 지원합니다. `lia`를 쓰기 전에 다음과 같이 `Lia` 모듈을 가져와야 합니다.

```coq (links := 79)
From Stdlib Require Import Lia.
```

예를 하나 봅시다. `x`와 `y`를 두 자연수라고 합시다(따라서 음수일 수 없습니다). `y`가 4 이하이고, `x+x+1`이 `y` 이하이며, `x`가 0이 아니라고 가정합시다. 그러면 `x`는 1과 같을 수밖에 없습니다.

```coq (links := 80)
Lemma lia_demo_1 : ∀ (x y : nat),
  (y ≤ 4) →
  (x + x + 1 ≤ y) →
  (x ≠ 0) →
  (x = 1).
Proof. intros. lia. Qed.
```

또 다른 예: `z`가 `x`와 `y`의 평균이고 `x`와 `y`의 차가 최대 `4`라면, `x`와 `z`의 차는 최대 2입니다.

```coq (links := 81)
Lemma lia_demo_2 : ∀ (x y z : nat),
  (x + y = z + z) →
  (x - y ≤ 4) →
  (x - z ≤ 2).
Proof. intros. lia. Qed.
```

문맥에 있는 수학적 사실들이 서로 모순이면 `lia`를 써서 `False`를 증명할 수 있습니다. 다음 예에서는 값 `x`와 `y`에 대한 제약 조건을 동시에 모두 만족시킬 수 없습니다.

```coq (links := 82)
Lemma lia_demo_3 : ∀ (x y : nat),
  (x + 5 ≤ y) →
  (y - x < 3) →
  False.
Proof. intros. lia. Qed.
```

참고: `lia`는 결론이 `False`로 축약될 때에만 모순에 의한 증명으로 목표를 증명할 수 있습니다. 결론이 임의의 명제 `P`이면, `False`가 (`ex_falso_quodlibet`에 의해) 어떤 명제 `P`든 함의하는데도 `lia` 택틱은 언제나 실패합니다.

```coq (links := 83)
Lemma lia_demo_4 : ∀ (x y : nat) (P : Prop),
  (x + 5 ≤ y) →
  (y - x < 3) →
  P.
Proof.
  intros.
  (* lia 택틱은 산술 가설로부터 유도할 수 있는 모순이
     있다면 산술이 아닌 목표도
     풀 수 있습니다 *)
  lia.
Qed.
```

## Ring
%%%
tag := "UseAuto-lab689"
number := false
%%%

`lia`와 비교하면 `ring` 택틱은 곱셈을 지원하는 대신 부등식에 대해 추론하는 능력은 포기합니다. 게다가 정수(`Z` 타입)만 지원하고 자연수(`nat` 타입)는 지원하지 않습니다. 다음은 `ring`을 사용하는 방법을 보여 주는 예입니다.

```coq (links := 84)
From Stdlib Require Import ZArith.
Module RingDemo.
  Open Scope Z_scope.
  (* 이제 산술 기호는 Z에서 해석됩니다 *)

Lemma ring_demo : ∀ (x y z : Z),
    x × (y + z) - z × 3 × x
  = x × y - 2 × x × z.
Proof. intros. ring. Qed.

End RingDemo.
```

## Congruence
%%%
tag := "UseAuto-lab690"
number := false
%%%

`congruence` 택틱은 증명 문맥의 등식을 활용해서 목표를 성립시키는 데 필요한 재작성 연산을 자동으로 수행할 수 있습니다. 이 택틱은 `subst` 택틱보다 조금 더 강력합니다. `subst`는 `x`가 변수이고 `e`가 식인 `x` `=` `e` 꼴의 등식만 다룰 수 있습니다.

```coq (links := 85)
Lemma congruence_demo_1 :
   ∀ (f : nat→nat→nat) (g h : nat→nat) (x y z : nat),
   f (g x) (g y) = z →
   2 = g x →
   g y = h z →
   f 2 (h z) = z.
Proof. intros. congruence. Qed.
```

또한 `congruence`는 `∀` `a,` `g` `a` `=` `h` `a` 같은 전칭 양화된 등식도 활용할 수 있습니다.

```coq (links := 86)
Lemma congruence_demo_2 :
   ∀ (f : nat→nat→nat) (g h : nat→nat) (x y z : nat),
   (∀ a, g a = h a) →
   f (g x) (g y) = z →
   g x = 2 →
   f 2 (h y) = z.
Proof. congruence. Qed.
```

다음은 `congruence`가 매우 유용한 예입니다.

```coq (links := 87)
Lemma congruence_demo_4 : ∀ (f g : nat→nat),
  (∀ a, f a = g a) →
  f (g (g 2)) = g (f (f 2)).
Proof. congruence. Qed.
```

`congruence` 택틱은 목표가 증명 문맥에 있는 같지 않음과 모순되는 등식을 함의하면 모순을 증명할 수 있습니다.

```coq (links := 88)
Lemma congruence_demo_3 :
   ∀ (f g h : nat→nat) (x : nat),
   (∀ a, f a = h a) →
   g x = f x →
   g x ≠ h x →
   False.
Proof. congruence. Qed.
```

`congruence`의 강점 하나는 매우 빠른 택틱이라는 것입니다. 그러니 도움이 될 것 같은 곳이면 어디서든 주저 없이 호출해 보세요.

# 요약
%%%
tag := "UseAuto-lab691"
file := "Summary"
number := false
%%%

사용할 수 있는 주요 자동화 택틱을 요약해 봅시다.

* `auto`는 `reflexivity`, `assumption`, `apply`를 자동으로 적용합니다.

* `eauto`는 여기에 더해 `eapply`도 시도하며, 특히 결론에 있는 존재 양화를 인스턴스화할 수 있습니다.

* `info_auto`, `info_eauto`, `debug` `auto`, `debug` `eauto`를 쓰면 증명 탐색 과정을 자세히 볼 수 있습니다.

* `iauto`는 `eauto`에 부정, 논리곱, 논리합 지원을 더한 것입니다. 하지만 논리합 지원 때문에 지수적으로 느려질 수 있습니다.

* `jauto`는 `eauto`에 부정, 논리곱, 그리고 가설 맨 앞에 있는 존재 양화 지원을 더한 것입니다.

* `congruence`는 등식과 같지 않음에 대한 추론을 돕습니다.

* `lia`는 등식과 부등식이 들어 있는 산술 목표를 증명하지만 곱셈은 지원하지 않습니다.

* `ring`은 곱셈이 들어 있는 산술 목표를 증명하지만 부등식은 지원하지 않습니다.

자동화를 적절히 설정하려면 다음 경험 법칙을 기억해 두세요.

* 자동화는 결국 균형의 문제입니다. 자동화가 부족하면 증명이 변경에 그다지 튼튼하지 않게 되고, 자동화가 지나치면 증명이 깨졌을 때 고치기가 매우 어려워집니다.

* 보조정리가 목표 지향적이지 않다면(즉 변수 일부가 결론에 나타나지 않는다면), 앞쪽 전제를 증명하는 과정에서 결론에 나타나지 않는 변수가 올바르게 인스턴스화될 가능성이 최대가 되도록 전제의 순서를 정해야 합니다.

* 결론이 `False`인 보조정리는 지역 힌트로만, 즉 현재 섹션 안에서만 쓰이는 힌트로만 추가해야 합니다.

* 추이성 보조정리는 절대 힌트로 고려하면 안 됩니다. 추이성 추론의 자동화가 정말로 필요하다면 `Extern` `Hint`를 설정해야 합니다.

* 정의에는 대개 `Hint` `Unfold`를 함께 붙여 주어야 합니다.

자동화라는 흑마술의 달인이 되려면 분명 어느 정도 투자가 필요하지만, 그 투자는 아주 빨리 결실을 맺을 것입니다.

```coq
(* 2026-08-24 09:57 *)
```

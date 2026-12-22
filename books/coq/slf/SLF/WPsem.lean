import VersoManual
import SFVerso
import SLF.WPsem.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "WPsem: 최약 사전 조건의 의미론" =>
%%%
tag := "WPsem"
file := "WPsem"
number := false
%%%

```coq (links := 1)
Set Implicit Arguments.
From SLF Require Export Rules.

Implicit Types f : var.
Implicit Types b : bool.
Implicit Types v w : val.
Implicit Types p : loc.
Implicit Types h : heap.
Implicit Types P : Prop.
Implicit Types H : hprop.
Implicit Types Q : val→hprop.
```

# 첫 번째 훑어보기
%%%
tag := "WPsem-lab272"
file := "First-Pass"
number := false
%%%

이 장에서는 분리 논리 삼중쌍에 대한 "최약 사전 조건(weakest precondition)"이라는 개념을 소개합니다. 이것을 `wp` `t` `Q`로 적습니다.

의도는 `wp` `t` `Q`가 (`hprop` 타입의) 힙 술어이면서, `triple` `t` `H` `Q`일 때 그리고 그때에만 `H` `==>` `wp` `t` `Q`가 성립하도록 하는 것입니다.

최약 사전 조건을 도입하면 두 가지 이점이 있습니다.

* `wp`를 쓰면 필요한 구조 규칙의 수가 크게 줄어들고, 그 덕분에 실제로 증명을 수행하는 데 필요한 택틱의 수도 줄어듭니다.

* 술어 `wp`는 (다음 장에서) "특성식 생성기(characteristic formula generator)"를 구성하는 지침 역할을 합니다. 특성식 생성기는 CFML 도구의 핵심에 있는 가장 중요한 구성 요소입니다.

큰 그림은 다음과 같습니다.

* (1) wp와 삼중쌍은 같은 것을 서로 동치인 방식으로 표현한 것입니다.

* (2) wp는 실용적인 이점이 있어서, 필요한 추론 규칙과 택틱의 수를 상당히 줄여 줍니다.

* (3) 함수 명세는 여전히 삼중쌍으로 적을 때 더 직관적으로 읽힙니다.

이 장에서 다루는 내용은 다음과 같습니다.

* `wp`로 포착되는 최약 사전 조건의 개념,

* 구조 규칙을 `wp` 스타일로 다시 쓰는 것,

* 추론 규칙을 `wp` 스타일로 다시 쓰는 것.

이 장 전체에 걸쳐, 앞 장들에서 증명한 삼중쌍에 대한 추론 규칙으로부터 `wp` 스타일 규칙을 유도하는 대신, `eval`로 정의된 의미론에 대해 `wp` 스타일의 추론 규칙을 직접 세우는 것을 목표로 합니다. 그렇게 하는 이유는 `wp`에 기반한 프로그램 검증 프레임워크를 가장 직접적으로 구성할 때 필요한 증명들을 보여 주기 위해서입니다.

"선택 사항" 절에서는 `wp`의 여러 가지 동치인 정의, `wp` 스타일 추론 규칙을 유도하는 다른 증명들, 그리고 함수 명세를 삼중쌍 대신 마법 지팡이(magic wand)로 다시 쓰는 "텍사스 삼중쌍(Texan triple)"을 소개합니다.

## 최약 사전 조건의 정의
%%%
tag := "WPsem-lab273"
number := false
%%%

항 `t`와 사후 조건 `Q`를 생각해 봅시다.

식 `wp` `t` `Q`를 사후 조건 `Q`에 대한 항 `t`의 "최약 사전 조건"이라고 부릅니다.

이것은 임의의 힙 술어 `H`에 대해, `triple` `t` `H` `Q`가 성립할 때 그리고 그때에만 함축 `H` `==>` `wp` `t` `Q`가 성립하는 힙 술어입니다.

지금 시점에서는 `wp`라는 개념이 조금 알쏭달쏭해 보일 수 있습니다. 이 장의 나머지를 읽다 보면 더 명확해지기를 바랍니다.

첫 번째로 중요한 관찰은 `wp`가 사실 술어 `eval`을 다시 표현한 것에 지나지 않는다는 점입니다. 그 이유를 알아보기 위해 `triple` `t` `H` `Q`의 정의를 떠올려 봅시다.

```coq
Definition triple (t:trm) (H:hprop) (Q:val→hprop) : Prop :=
  ∀ s, H s → eval s t Q.
```

정의에 따르면 술어 `wp`는 `H` `==>` `wp` `t` `Q`가 `triple` `t` `H` `Q`와 동치가 되도록 하는 것이어야 합니다. 그런데 `H` `==>` `wp` `t` `Q`를 펼치면 `∀` `s,` `H` `s` `→` `wp` `t` `Q` `s`가 됩니다. `∀` `s,` `H` `s` `→` `eval` `s` `t` `Q`와 `∀` `s,` `H` `s` `→` `wp` `t` `Q` `s`를 비교해 보면, `wp` `t` `Q` `s`가 `eval` `s` `t` `Q`와 일치해야 함을 알 수 있습니다. 다시 말해 `wp` `t` `Q`는 `fun` `s` `⇒` `eval` `s` `t` `Q`에 대응해야 합니다.

```coq (links := 2)
Definition wp (t : trm) (Q : val→hprop) : hprop :=
  fun s ⇒ eval s t Q.
```

참고: 앞에서 정의한 `eval`이 인자를 다른 순서로 받도록 고치기만 해서, `wp`를 그냥 `eval` \*그 자체\*로 정의하면 되지 않느냐고 궁금해하는 독자도 있을 것입니다. 물론 그렇게 할 수도 있습니다. 하지만 `wp`와 `eval`을 같은 것으로 취급해서 얻는 이점은 크지 않고, 그 길을 따르지 않을 서로 독립적인 이유가 두 가지 있습니다.

첫째, 옴니 큰 걸음 술어 `eval` `s` `t` `Q`는 큰 걸음 술어 `eval` `s` `t` `s'` `v`를 곧바로 일반화한 것으로 고안되었습니다. 하나의 최종 구성 `(s',v)`를 최종 구성들의 집합 `Q`로 일반화한 것입니다. 의미론의 관점에서는 구성 `(s,t)`를 입력으로, 집합 `Q`를 출력으로 보므로, 입력 상태 `s`를 마지막 인자로 받는 `eval` `t` `Q` `s`로 적는 것은 꽤 어색할 것입니다.

둘째, 여기서 살펴보는 것은 힙 술어가 물리적 상태에 대한 술어인 단순한 분리 논리입니다. 힙 술어의 타입은 `heap→Prop`이고, 여기서 `heap`은 상태 `s`의 타입과 정확히 일치합니다. 더 발전된 분리 논리들에는 "고스트 상태(ghost state)"라는 것이 있습니다(예를 들어 락에 연관된 불변식을 표현하는 데 쓰입니다). 그런 논리에서는 힙 술어가 물리적 상태와 고스트 상태 모두에 대한 술어입니다. 다시 말해, 일반적으로 타입 `heap`은 상태 `s` 하나보다 더 많은 것으로 이루어질 수 있습니다. 이 논의의 요점은, 더 발전된 분리 논리에서는 `wp`가 단순히 `eval`에 그치지 않는다는 것입니다. 따라서 둘을 같은 것으로 취급하려 할 이유가 없습니다.

의도한 대로, 함축 `H` `==>` `wp` `t` `Q`는 `triple` `t` `H` `Q`가 성립할 때 그리고 그때에만 성립합니다.

```coq (links := 3)
Lemma wp_equiv : ∀ t H Q,
  (H ==> wp t Q) ↔ (triple t H Q).
Proof using.
  iff M. { introv Hs. applys M Hs. } { introv Hs. applys M Hs. }
Qed.
```

`wp`를 정의하는 방법은 이 밖에도 여러 가지가 있습니다. 이 장의 끝부분에서 보이겠지만, 그 정의들은 모두 동치입니다. 위의 정의는 추론 규칙들의 증명을 가장 단순하게 만들어 주는 정의입니다. 실제로 추론 규칙은 의미론에 대해 올바르다는 것이 증명되어야 하고, 그 의미론은 술어 `eval`로 포착됩니다.

이제 `wp`를 왜 "최약 사전 조건"이라고 부르는지 설명해 봅시다. 첫째, `wp` `t` `Q`는 언제나 사후 조건 `Q`에 대해 `t`의 _타당한_ 사전 조건입니다.

```coq (links := 4)
Lemma wp_pre : ∀ t Q,
  triple t (wp t Q) Q.
Proof using. intros. rewrite <- wp_equiv. applys himpl_refl. Qed.
```

둘째, `wp` `t` `Q`는 `t`와 `Q`에 대한 모든 타당한 사전 조건 가운데 "가장 약한" 것입니다. 즉, 다른 어떤 타당한 사전 조건 `H`(즉 `triple` `t` `H` `Q`가 성립하는 것)에 대해서도 `H`가 `wp` `t` `Q`를 함축한다는 뜻입니다.

```coq (links := 5)
Lemma wp_weakest : ∀ t H Q,
  triple t H Q →
  H ==> wp t Q.
Proof using. introv M. rewrite wp_equiv. applys M. Qed.
```

## 최약 사전 조건 스타일의 구조 규칙
%%%
tag := "WPsem-lab274"
number := false
%%%

다음으로 프레임 규칙과 귀결 규칙을 _최약 사전 조건 스타일_로 다시 쓴 형태를 소개합니다.

항 `t`와 사후 조건 `Q`가 주어졌을 때, `t`가 종료하고, 함께 사후 조건 `Q`를 만족하는 출력 값과 출력 상태를 만들어 내면 "`t`가 `Q`를 만들어 낸다"고 말합니다.

### 프레임 규칙
%%%
tag := "WPsem-lab275"
number := false
%%%

`wp`에 대한 프레임 규칙은 `(wp` `t` `Q)` `\*` `H`가 `wp` `t` `(Q` `\*+` `H)`를 함축한다고 말합니다. 이 진술은 다음과 같이 읽을 수 있습니다. `H`를 만족하는 상태 조각과, `t`를 실행하면 `Q`를 만들어 내는 상태 조각을 모두 소유하고 있다면, `t`를 실행하면 `Q` `\*+` `H`를, 즉 `Q`와 `H`를 모두 만들어 내는 상태 조각을 소유하고 있는 것입니다.

```coq (links := 6)
Lemma wp_frame : ∀ t H Q,
  (wp t Q) \* H ==> wp t (Q \*+ H).
```

이 보조정리는 `eval`의 프레임 성질을 이용해 증명합니다. (`wp_equiv`와 `triple_frame`을 이용해 유도할 수도 있지만, 여기서 중요한 것은 `triple`을 언급하지 않고 `wp`의 성질들을 유도하는 것입니다.)

```coq (links := 7)
Proof using.
  intros. unfold wp. intros h HF.
  lets (h₁&h₂&M₁&M₂&MD&MU): hstar_inv HF.
  subst. applys eval_conseq.
  { applys eval_frame M₁ MD. }
  { xsimpl. intros h' →. applys M₂. }
Qed.
```

`wp_frame`이 표현하는 함축을 보고, 반대 방향의 함축도 성립하는지, 즉 `wp` `t` `(Q` `\*+` `H)`가 `(wp` `t` `Q)` `\*` `H`를 함축하는지 궁금해하는 독자가 있을 것입니다. 이 반대 방향의 함축은 일반적으로 성립하지 않습니다. `let` `p` `=` `ref` `1` `in` `0`으로 정의된 다음의 반례 항 `t`를 생각해 봅시다. 이 항은 `0`을 반환하고, `\∃` `p,` `(p` `~~>` `1)`로 기술할 수 있는 매달린(dangling) 참조 셀을 만들어 냅니다. `Q`를 `fun` `r` `⇒` `\[r` `=` `0]`로, `H`를 `\∃` `p,` `(p` `~~>` `1)`로 둡시다. 항 `t`를 빈 힙에서 실행하면 사후 조건 `Q` `\*+` `H`를 만족하며 종료합니다. 따라서 술어 `wp` `t` `(Q` `\*+` `H)`는 빈 힙에 대해 성립합니다. 그러나 `(wp` `t` `Q)` `\*` `H`는 빈 힙에 대해 성립하지 않습니다. 메모리 셀 하나를 기술하는 `H`를 빈 힙에서 떼어 낼 수는 없기 때문입니다. 결론적으로, 일반적으로 `wp` `t` `(Q` `\*+` `H)`는 `(wp` `t` `Q)` `\*` `H`를 함축하지 않습니다.

`wp_frame`과 규칙 `triple_frame` 사이의 연관성은 그다지 분명하지 않을 수 있습니다. 삼중쌍에 대한 프레임 규칙의 진술을 떠올려 봅시다.

```coq
triple t H₁ Q →
triple t (H₁ \* H) (Q \*+ H)
```

특징적인 동치 `wp_equiv`에 따라 패턴 `triple` `t` `H` `Q`를 패턴 `H` `==>` `wp` `t` `Q`로 바꿔 봅시다. 그러면 아래와 같은 진술을 얻습니다.

```coq (links := 8)
Lemma wp_frame_trans : ∀ t H₁ Q H,
  H₁ ==> wp t Q →
  (H₁ \* H) ==> wp t (Q \*+ H).
```

함축의 추이성을 이용해 `H₁`을 없애면, 아래 증명 스크립트에서 보듯이 정확히 `wp_frame`을 얻습니다.

```coq (links := 9)
Proof using. introv M. xchange M. applys* wp_frame. Qed.
```

### 귀결 규칙
%%%
tag := "WPsem-lab276"
number := false
%%%

`wp`에 대한 귀결 규칙은 공변성에 관한 성질입니다. 즉 `wp` `t` `Q`가 `Q`에 대해 공변이라는 것입니다. 다시 말해 `Q₁`이 `Q₂`를 함축하면, `wp` `t` `Q₁`은 `wp` `t` `Q₂`를 함축합니다.

```coq (links := 10)
Lemma wp_conseq : ∀ t Q₁ Q₂,
  Q₁ ===> Q₂ →
  wp t Q₁ ==> wp t Q₂.
Proof using. unfold wp. introv M. intros s Hs. applys* eval_conseq. Qed.
```

여기서도 삼중쌍에 대한 해당 추론 규칙과의 연관성은 그다지 분명하지 않습니다. 귀결 규칙의 진술을 떠올려 봅시다.

```coq
triple t H₁ Q₁ →
H₂ ==> H₁ →
Q₁ ===> Q₂ →
triple t H₂ Q₂
```

`triple` `t` `H` `Q`를 `H` `==>` `wp` `t` `Q`로 바꾸면 다음 진술을 얻습니다.

```coq (links := 11)
Lemma wp_conseq_trans : ∀ t H₁ H₂ Q₁ Q₂,
  H₁ ==> wp t Q₁ →
  H₂ ==> H₁ →
  Q₁ ===> Q₂ →
  H₂ ==> wp t Q₂.
```

함축의 추이성을 이용해 `H₁`과 `H₂`를 없애면, 아래 증명 스크립트에서 보듯이 정확히 `wp_conseq`를 얻습니다.

```coq (links := 12)
Proof using.
  introv M WH WQ. xchange WH. xchange M. applys wp_conseq WQ.
Qed.
```

### 추출 규칙
%%%
tag := "WPsem-lab277"
number := false
%%%

추출 규칙 `triple_hpure`와 `triple_hexists`는 `wp` 표현 방식에서 따로 대응하는 규칙이 없습니다. 실제로 최약 사전 조건 스타일의 표현에서는 삼중쌍에 대한 추출 규칙이 함축에 대한 추출 규칙과 정확히 일치합니다.

그 이유를 알아보기 위해 규칙 `triple_hpure`를 생각해 봅시다.

```coq (links := 13)
Parameter triple_hpure : ∀ t (P:Prop) H Q,
  (P → triple t H Q) →
  triple t (\[P] \* H) Q.
```

`triple` `t` `H` `Q`를 `H` `==>` `wp` `t` `Q`로 바꾸면 다음을 얻습니다.

```coq (links := 14)
Lemma triple_hpure_with_wp : ∀ t H Q (P:Prop),
  (P → (H ==> wp t Q)) →
  (\[P] \* H) ==> wp t Q.
```

이 함의는 함축의 왼쪽에 있는 순수 사실에 대한 추출 보조정리 `himpl_hstar_hpure_l`의 특수한 경우일 뿐입니다.

```coq
(P → (H ==> H')) →
(\[P] \* H) ==> H'.
```

```coq (links := 15)
Proof using. introv M. applys himpl_hstar_hpure_l M. Qed.
```

존재 양화에 대한 추출 규칙에도 비슷한 추론이 적용됩니다.

### 분기 프레임 규칙
%%%
tag := "WPsem-lab278"
number := false
%%%

분기 프레임 규칙(ramified frame rule)을 떠올려 봅시다.

```coq (links := 16)
Parameter triple_ramified_frame : ∀ H₁ Q₁ t H Q,
  triple t H₁ Q₁ →
  H ==> H₁ \* (Q₁ \−−∗ Q) →
  triple t H Q.
```

최약 사전 조건 스타일의 분기 프레임 규칙은 `wp_ramified`라는 이름을 가지며, 간결하게 진술할 수 있고 분리 논리의 다른 모든 구조 규칙을 포괄합니다. 그 매우 우아한 진술은 다음과 같습니다.

```coq (links := 17)
Lemma wp_ramified : ∀ t Q₁ Q₂,
  (wp t Q₁) \* (Q₁ \−−∗ Q₂) ==> (wp t Q₂).
Proof using. intros. applys wp_conseq_frame. applys qwand_cancel. Qed.
```

`wp_ramified`를 다음과 같이 다시 쓴 형태는 `H` `==>` `wp` `t` `Q` 꼴의 어떤 목표에든 적용할 수 있으므로 실제로 활용하기에 더 편리할 수 있습니다.

```coq (links := 18)
Lemma wp_ramified_trans : ∀ t H Q₁ Q₂,
  H ==> (wp t Q₁) \* (Q₁ \−−∗ Q₂) →
  H ==> (wp t Q₂).
Proof using. introv M. xchange M. applys wp_ramified. Qed.
```

#### 연습문제: 별 3개, 표준, 특히 유용 (wp\_conseq\_of\_wp\_ramified)
%%%
tag := "WPsem-lab279"
number := false
%%%

`wp_conseq`를 `wp_ramified`로부터 유도할 수 있음을 증명하세요. 구체적으로, `wp_ramified` 또는 `wp_ramified_trans`와 함축 관계의 성질들만 사용해서 `wp_conseq`를 증명하세요.

```coq (links := 19)
Lemma wp_conseq_of_wp_ramified : ∀ t Q₁ Q₂,
  Q₁ ===> Q₂ →
  wp t Q₁ ==> wp t Q₂.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

#### 연습문제: 별 2개, 표준, 특히 유용 (wp\_frame\_of\_wp\_ramified)
%%%
tag := "WPsem-lab280"
number := false
%%%

`wp_frame`을 `wp_ramified`로부터 유도할 수 있음을 증명하세요. 구체적으로, `wp_ramified`와 함축의 성질들만 사용해서 `wp_frame`을 증명하세요.

```coq (links := 20)
Lemma wp_frame_of_wp_ramified : ∀ t H Q,
  (wp t Q) \* H ==> wp t (Q \*+ H).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

## 최약 사전 조건 스타일의 항에 대한 추론 규칙
%%%
tag := "WPsem-lab281"
number := false
%%%

### 값
%%%
tag := "WPsem-lab282"
number := false
%%%

값 `v`에 대한 삼중쌍을 세우는 규칙 `triple_val`을 떠올려 봅시다.

```coq (links := 21)
Parameter triple_val : ∀ v H Q,
  H ==> Q v →
  triple (trm_val v) H Q.
```

이 규칙을 `wp` 스타일로 다시 쓰면 다음을 얻습니다.

```coq
H ==> Q v →
H ==> wp (trm_val v) Q.
```

함축의 추이성을 이용하면 `H`를 없앨 수 있습니다. 그러면 다음 규칙을 얻습니다. `Q` `v`를 만족하는 상태를 소유하고 있다면, 값 `v`를 평가하면 `Q`를 만들어 내는 상태를 소유하고 있는 것입니다.

```coq (links := 22)
Lemma wp_val : ∀ v Q,
  Q v ==> wp (trm_val v) Q.
Proof using. unfold wp. intros. intros h K. applys* eval_val. Qed.
```

### 순차
%%%
tag := "WPsem-lab283"
number := false
%%%

순차 `trm_seq` `t₁` `t₂`에 대한 추론 규칙을 떠올려 봅시다.

```coq (links := 23)
Parameter triple_seq : ∀ t₁ t₂ H Q H₁,
  triple t₁ H (fun _ ⇒ H₁) →
  triple t₂ H₁ Q →
  triple (trm_seq t₁ t₂) H Q.
```

`triple` `t` `H` `Q`를 `H` `==>` `wp` `t` `Q`로 바꾸면 다음과 같습니다.

```coq
H ==> (wp t₁) (fun _ ⇒ H₁) →
H₁ ==> (wp t₂) Q →
H ==> wp (trm_seq t₁ t₂) Q.
```

이 함축은 임의의 `H`와 `H₁`에 대해 성립합니다. 이것을 `H₁` `:=` `(wp` `t₂)` `Q`와 `H` `:=` `(wp` `t₁)` `(fun` `v` `⇒` `(wp` `t₂)` `Q)`로 특수화해 봅시다.

그러면 다음 규칙에 이릅니다. `t₁`을 평가하면 어떤 상태가 만들어지고 그 상태에서 `t₂`를 평가하면 사후 조건 `Q`가 만들어지는, 그런 상태를 소유하고 있다면, 순차 `t₁;t₂`를 평가하면 `Q`를 만들어 내는 상태를 소유하고 있는 것입니다.

```coq (links := 24)
Lemma wp_seq : ∀ t₁ t₂ Q,
  wp t₁ (fun v ⇒ wp t₂ Q) ==> wp (trm_seq t₁ t₂) Q.
Proof using. unfold wp. intros. intros h K. applys* eval_seq. Qed.
```

### let 바인딩
%%%
tag := "WPsem-lab284"
number := false
%%%

항 `trm_let` `x` `t₁` `t₂`에 대한 추론 규칙을 떠올려 봅시다.

```coq (links := 25)
Parameter triple_let : ∀ x t₁ t₂ Q₁ H Q,
  triple t₁ H Q₁ →
  (∀ v₁, triple (subst x v₁ t₂) (Q₁ v₁) Q) →
  triple (trm_let x t₁ t₂) H Q.
```

`trm_let` `x` `t₁` `t₂`의 규칙은 `trm_seq`의 규칙과 매우 비슷합니다. 유일한 차이는 `t₂`에서 `x`를 `v`로 치환한다는 것이고, 여기서 `v`는 `t₁`의 결과를 나타냅니다.

```coq (links := 26)
Lemma wp_let : ∀ x t₁ t₂ Q,
  wp t₁ (fun v₁ ⇒ wp (subst x v₁ t₂) Q) ==> wp (trm_let x t₁ t₂) Q.
Proof using. unfold wp. intros. intros h K. applys* eval_let. Qed.
```

### 함수
%%%
tag := "WPsem-lab285"
number := false
%%%

값 `val_fun` `x` `t₁`으로 평가되는 항 `trm_fun` `x` `t₁`에 대한 추론 규칙을 떠올려 봅시다.

```coq (links := 27)
Parameter triple_fun : ∀ x t₁ H Q,
  H ==> Q (val_fun x t₁) →
  triple (trm_fun x t₁) H Q.
```

함수에 대한 규칙은 값에 대한 규칙과 정확히 같은 패턴을 따릅니다.

```coq (links := 28)
Lemma wp_fun : ∀ x t Q,
  Q (val_fun x t) ==> wp (trm_fun x t) Q.
Proof using. unfold wp. intros. intros h K. applys* eval_fun. Qed.
```

재귀 함수의 평가에 대해서도 비슷한 규칙이 성립합니다.

```coq (links := 29)
Lemma wp_fix : ∀ f x t Q,
  Q (val_fix f x t) ==> wp (trm_fix f x t) Q.
Proof using. unfold wp. intros. intros h K. applys* eval_fix. Qed.
```

### 조건문
%%%
tag := "WPsem-lab286"
number := false
%%%

항 `triple_if` `b` `t₁` `t₂`에 대한 추론 규칙을 떠올려 봅시다.

```coq (links := 30)
Parameter triple_if : ∀ b t₁ t₂ H Q,
  triple (if b then t₁ else t₂) H Q →
  triple (trm_if (val_bool b) t₁ t₂) H Q.
```

`wp` 함축을 이용해 `triple`을 바꿔 쓰면 다음을 얻습니다.

```coq
H ==> wp (if b then t₁ else t₂) Q →
H ==> wp (trm_if (val_bool b) t₁ t₂) Q
```

`∀` `H,` `(H` `==>` `H₁)` `→` `(H` `==>` `H₂)` 꼴의 명제를 증명하기 위한 필요충분조건은 `H₁` `==>` `H₂`입니다. 실제로 `H`를 `H₁`으로 인스턴스화하면 `(H₁` `==>` `H₁)` `→` `(H₁` `==>` `H₂)`를 얻으므로 `H₁` `==>` `H₂`를 이끌어 낼 수 있습니다. 거꾸로, `H₁` `==>` `H₂`와 `H` `==>` `H₁`이 있으면 추이성 `himpl_trans`에 의해 `H` `==>` `H₂`를 이끌어 낼 수 있습니다.

따라서 앞의 함축은 다음과 같이 단순화됩니다.

```coq
wp (if b then t₁ else t₂) Q ==> wp (trm_if (val_bool b) t₁ t₂) Q.
```

이것이 조건문에 대한 wp 스타일 추론 규칙입니다.

```coq (links := 31)
Lemma wp_if : ∀ b t₁ t₂ Q,
  wp (if b then t₁ else t₂) Q ==> wp (trm_if (val_bool b) t₁ t₂) Q.
Proof using. unfold wp. intros. intros h K. applys* eval_if. Qed.
```

동치인 방식으로, 조건문이 `wp` `t₁` `Q`와 `wp` `t₂` `Q` 호출을 감싸는 형태로 규칙을 진술할 수도 있습니다.

#### 연습문제: 별 1개, 표준, 선택 (wp\_if')
%%%
tag := "WPsem-lab287"
number := false
%%%

규칙 `wp_if`의 다른 형태의 진술을 `wp_if`로부터, 또는 `eval_if`로부터 직접 증명하세요.

```coq (links := 32)
Lemma wp_if' : ∀ b t₁ t₂ Q,
  (if b then (wp t₁ Q) else (wp t₂ Q)) ==> wp (trm_if b t₁ t₂) Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

### 함수 적용에 대한 규칙
%%%
tag := "WPsem-lab288"
number := false
%%%

적용 `(val_fun` `x` `t₁)` `v₂`에 대한 추론 규칙을 떠올려 봅시다.

```coq (links := 33)
Parameter triple_app_fun : ∀ x v₁ v₂ t₁ H Q,
  v₁ = val_fun x t₁ →
  triple (subst x v₂ t₁) H Q →
  triple (trm_app v₁ v₂) H Q.
```

이에 대응하는 `wp` 규칙은 다음과 같습니다.

```coq (links := 34)
Lemma wp_app_fun : ∀ x v₁ v₂ t₁ Q,
  v₁ = val_fun x t₁ →
  wp (subst x v₂ t₁) Q ==> wp (trm_app v₁ v₂) Q.
Proof using. unfold wp. intros. intros h K. applys* eval_app_fun. Qed.
```

재귀 함수의 적용에 대해서도 비슷한 규칙이 성립합니다.

```coq (links := 35)
Lemma wp_app_fix : ∀ f x v₁ v₂ t₁ Q,
  v₁ = val_fix f x t₁ →
  wp (subst x v₂ (subst f v₁ t₁)) Q ==> wp (trm_app v₁ v₂) Q.
Proof using. unfold wp. intros. intros h K. applys* eval_app_fix. Qed.
```

# 더 자세히
%%%
tag := "WPsem-lab289"
file := "More-Details"
number := false
%%%

## 결합된 구조 규칙
%%%
tag := "WPsem-lab290"
number := false
%%%

`triple`에 대한, 귀결 규칙과 프레임 규칙을 결합한 규칙을 떠올려 봅시다.

```coq (links := 36)
Parameter triple_conseq_frame : ∀ H₂ H₁ Q₁ t H Q,
  triple t H₁ Q₁ →
  H ==> H₁ \* H₂ →
  Q₁ \*+ H₂ ===> Q →
  triple t H Q.
```

`triple` `t` `H` `Q`를 `H` `==>` `wp` `t` `Q`로 바꿔서 이 규칙을 `wp`로 다시 표현해 봅시다.

### 연습문제: 별 2개, 표준, 특히 유용 (wp\_conseq\_frame\_trans)
%%%
tag := "WPsem-lab291"
number := false
%%%

`wp` 스타일의 결합된 구조 규칙을 증명하세요. 힌트: `wp_conseq_trans`와 `wp_frame`을 이용하세요.

```coq (links := 37)
Lemma wp_conseq_frame_trans : ∀ t H H₁ H₂ Q₁ Q,
  H₁ ==> wp t Q₁ →
  H ==> H₁ \* H₂ →
  Q₁ \*+ H₂ ===> Q →
  H ==> wp t Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

`wp`에 대한 결합된 구조 규칙은 사실 더 간결하게 진술할 수 있습니다. 이 규칙은 다음과 같이 읽습니다. `t`를 실행하면 `Q₁`을(즉 `Q₁`을 만족하는 결과와 상태를) 만들어 내는 상태를 소유하고 있고 `H`도 소유하고 있으며, 더 나아가 `Q₁`과 `H`의 결합을 `Q₂`와 맞바꿀 수 있다면, `t`를 실행하면 `Q₂`를 만들어 내는 상태 조각을 소유하고 있는 것입니다.

### 연습문제: 별 2개, 표준, 특히 유용 (wp\_conseq\_frame)
%%%
tag := "WPsem-lab292"
number := false
%%%

`wp` 스타일의 결합된 구조 규칙의 간결한 버전을 증명하세요. (여러 가지 증명이 가능합니다.)

```coq (links := 38)
Lemma wp_conseq_frame : ∀ t H Q₁ Q₂,
  Q₁ \*+ H ===> Q₂ →
  (wp t Q₁) \* H ==> (wp t Q₂).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

마법 지팡이를 이용해 규칙 `wp_conseq_frame`을 다시 표현해 봅시다. 전제 `Q₁` `\*+` `H` `===>` `Q₂`는 `H` `==>` `(Q₁` `\−−∗` `Q₂)`로 다시 쓸 수 있습니다. `wp_conseq_frame`의 결론에서 `H`를 `Q₁` `\−−∗` `Q₂`로 바꾸면 `wp`에 대한 분기 규칙을 얻습니다.

```coq
Lemma wp_ramified : ∀ t Q₁ Q₂,
  (wp t Q₁) \* (Q₁ \−−∗ Q₂) ==> (wp t Q₂).
```

이 설명은 분기 프레임 규칙의 진술을 어떻게 떠올릴 수 있었는지를 보여 줍니다.

# 선택 사항
%%%
tag := "WPsem-lab293"
file := "Optional-Material"
number := false
%%%

## 삼중쌍으로부터 유도한 최약 사전 조건, 첫 번째 방법
%%%
tag := "WPsem-lab294"
number := false
%%%

```coq (links := 39)
Module WpFromTriple.
```

보조정리 `wp_equiv`는 `wp`의 특징적인 성질, 즉 `(H` `==>` `wp` `t` `Q)` `↔` `(triple` `t` `H` `Q)`를 포착합니다. 술어 `wp`는 `triple`처럼 `eval`을 이용해 정의할 수 있습니다. 흥미롭게도 `wp`는 `triple`을 이용해 정의할 수도 있습니다. 아이디어는 `wp` `t` `Q`를 술어 `\∃` `H,` `H` `\*` `\[triple` `t` `H` `Q]`로 정의하는 것입니다. 이 술어는 글자 그대로 읽으면, 항 `t`와 사후 조건 `Q`에 대한 삼중쌍의 타당한 사전 조건인 "어떤" 힙 술어 `H`든 만족하는 술어입니다.

```coq (links := 40)
Definition wp_1 (t:trm) (Q:val→hprop) : hprop :=
  \∃ (H:hprop), H \* \[triple t H Q].
```

### 연습문제: 별 3개, 표준, 특히 유용 (wp\_equiv\_1)
%%%
tag := "WPsem-lab295"
number := false
%%%

다른 정의 `wp_1`이 최약 사전 조건의 특징적인 동치를 만족함을 증명하세요. 힌트: 귀결 규칙과 추출 규칙들을 이용하세요.

```coq (links := 41)
Lemma wp_equiv_1 : ∀ t H Q,
  (H ==> wp_1 t Q) ↔ (triple t H Q).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 42)
End WpFromTriple.
```

## 삼중쌍으로부터 유도한 최약 사전 조건, 두 번째 방법
%%%
tag := "WPsem-lab296"
number := false
%%%

```coq (links := 43)
Module WpFromTriple2.
```

위에서 제시한 `wp`의 구체적인 정의는 분리 논리 조합자들로 표현되어 있습니다. 이런 "고수준" 정의와 달리, 힙에 대한 함수로 직접 표현한 "저수준" 정의도 있습니다. 이 다른 정의에서 힙 술어 `wp` `t` `Q`는, 정확히 힙 `h`에서 시작한 `t`의 실행이 사후 조건 `Q`를 만들어 낼 때 그리고 그때에만 힙 `h`에 대해 성립하는 술어로 정의됩니다. 이 진술은 형식적으로 `triple` `t` `(fun` `h'` `⇒` `h'` `=` `h)` `Q`로 포착됩니다. 따라서 `wp`의 저수준 정의는 아래와 같습니다.

```coq (links := 44)
Definition wp_2 (t:trm) (Q:val→hprop) : hprop :=
  fun (h:heap) ⇒ triple t (fun h' ⇒ (h' = h)) Q.
```

### 연습문제: 별 4개, 표준, 선택 (wp\_equiv\_2)
%%%
tag := "WPsem-lab297"
number := false
%%%

저수준 정의 `wp_2` 역시 특징적인 동치 `H` `==>` `wp` `Q` `↔` `triple` `t` `H` `Q`를 만족함을 증명하세요. 힌트: {ref "Triples"}[Triples] 장에서 연습문제로 세운 보조정리 `triple_named_heap`을 이용하세요.

```coq (links := 45)
Lemma wp_equiv_2 : ∀ t H Q,
  (H ==> wp_2 t Q) ↔ (triple t H Q).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 46)
End WpFromTriple2.
```

## `wp`의 동치인 특성화
%%%
tag := "WPsem-lab298"
number := false
%%%

먼저, 동치 `(triple` `t` `H` `Q)` `↔` `(H` `==>` `wp` `t` `Q)`가 술어 `wp`를 유일하게 정의한다는 것을 보입니다. 다시 말해 `wp`에 대해 가능한 모든 정의는 서로 동치입니다. 따라서 `wp`의 어떤 구체적인 정의를 택하든 전혀 상관이 없습니다. 모두 동치이기 때문입니다. 구체적으로, 두 술어 `wp₁`과 `wp₂`가 모두 특징적인 동치를 만족한다고 가정합시다. 둘이 같음을 증명합니다.

```coq (links := 47)
Lemma wp_unique : ∀ wp₁ wp₂,
  (∀ t H Q, (triple t H Q) ↔ (H ==> wp₁ t Q)) →
  (∀ t H Q, (triple t H Q) ↔ (H ==> wp₂ t Q)) →
  wp₁ = wp₂.
Proof using.
  introv M₁ M₂. applys fun_ext_2. intros t Q. applys himpl_antisym.
  { rewrite <- M₂. rewrite M₁. auto. }
  { rewrite <- M₁. rewrite M₂. auto. }
Qed.
```

둘째로, "최약 사전 조건이라는" 성질 역시 `wp`의 정의를 유일하게 특징짓는다는 것을 보입니다. 이 성질은 두 가지 사실의 논리곱입니다. `wp` `t` `Q`는 `t`와 `Q`에 관한 삼중쌍의 타당한 사전 조건이어야 하고, `wp` `t` `Q`는 `t`와 `Q`에 관한 삼중쌍의 모든 타당한 사전 조건에 의해 함축되어야 합니다. 이 두 사실은 `wp_pre`와 `wp_weakest`에 대응합니다.

### 연습문제: 별 2개, 표준, 특히 유용 (wp\_equiv\_iff\_wp\_pre\_and\_wp\_weakest)
%%%
tag := "WPsem-lab299"
number := false
%%%

성질 `wp_pre`와 `wk_weakest`의 논리곱이 성질 `wp_equiv`와 동치임을 증명하세요.

```coq (links := 48)
Lemma wp_equiv_iff_wp_pre_and_wp_weakest : ∀ wp',
  (   (∀ t Q, triple t (wp' t Q) Q) (* wp_pre *)
   ∧ (∀ t H Q, triple t H Q → H ==> wp' t Q)) (* wp_weakest *)
  ↔
  (∀ t H Q, H ==> wp' t Q ↔ triple t H Q). (* wp_equiv *)
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

## 텍사스 삼중쌍
%%%
tag := "WPsem-lab300"
number := false
%%%

이 절에서는 최약 사전 조건을 이용해 명세 삼중쌍을 다른 스타일로 표현할 수 있음을 보입니다. 이 스타일은 Iris 프레임워크와 관련된 일부 연구에서 "텍사스 삼중쌍"이라는 이름으로 등장했습니다. 주된 동기는 택틱 `xapp`의 구현을 조금 단순하게 만드는 것입니다. 주된 단점은, 논란의 여지는 있지만 명세를 읽기가 조금 덜 쉬워진다는 것입니다. 이런 이유로 Iris 프레임워크 사용자들은 보통 논문에서 표준적인 삼중쌍 표기법을 고수합니다. 가독성 문제가 있기는 하지만, 특정 상황에서는 이 기법이 유용하게 쓰일 수 있으므로 `wp`를 이용해 명세를 직접 진술할 수 있다는 가능성을 알아 두는 것도 흥미로울 것입니다.

```coq (links := 49)
Module TexanTriples.
```

### 1\. 예제
%%%
tag := "WPsem-lab301"
number := false
%%%

할당에 대한 명세 삼중쌍을 생각해 봅시다.

```coq (links := 50)
Parameter triple_ref : ∀ v,
  triple (val_ref v)
    \[]
    (funloc p ⇒ p ~~> v).
```

이 명세는 아래와 같이 함축의 형태로 동치인 방식으로 다시 표현할 수 있습니다. 사전 조건이 비어 있지 않았다면 다시 표현한 형태에서 어디에 들어갔을지를 나타내기 위해, 일부러 맨 앞에 빈 힙 술어를 남겨 두었다는 점에 유의하세요.

```coq (links := 51)
Parameter wp_ref : ∀ Q v,
  \[] \* (\∀ p, p ~~> v \−∗ Q (val_loc p)) ==> wp (val_ref v) Q.
```

이어서 삼중쌍 형태에서 `wp` 형태로 넘어가는 일련의 변환을 설명하고, 그 역도 세웁니다. 그다음에는 삼중쌍을 "텍사스 삼중쌍", 즉 wp에 기반한 명세로 옮기는 일반적인 패턴을 형식화합니다.

`triple` `t` `H` `Q`를 `H` `==>` `wp` `t` `Q`로 바꾸면 명세 `triple_ref`를 다음과 같이 다시 표현할 수 있습니다.

```coq (links := 52)
Lemma wp_ref_0 : ∀ v,
  \[] ==> wp (val_ref v) (funloc p ⇒ p ~~> v).
Proof using. intros. rewrite wp_equiv. applys triple_ref. Qed.
```

추상적인 사후 조건 `Q`에 대해 우변을 `wp` `(val_ref` `v)` `Q` 꼴로 만들고 싶습니다. 이를 위해 사후 조건 `(funloc` `p` `⇒` `p` `~~>` `v)`와 `Q`를 잇는 마법 지팡이를 넣어 위의 진술을 다시 표현합니다.

```coq (links := 53)
Lemma wp_ref_1 : ∀ Q v,
  ((funloc p ⇒ p ~~> v) \−−∗ Q) ==> wp (val_ref v) Q.
Proof using. intros. xchange (wp_ref_0 v). applys wp_ramified. Qed.
```

사후 조건에 대한 마법 지팡이의 정의를 펼치면 이 진술을 조금 더 읽기 쉽게 만들 수 있습니다. 그렇게 하는 것은 `r`이라는 이름의 결과에 대해 명시적으로 양화하는 것과 같습니다.

```coq (links := 54)
Lemma wp_ref_2 : ∀ Q v,
  (\∀ r,     (\∃ p, \[r = val_loc p] \* p ~~> v) \−∗ Q r)
              ==> wp (val_ref v) Q.
Proof using. intros. applys himpl_trans wp_ref_1. xsimpl. Qed.
```

흥미롭게도 `val_loc` `p`와 같은 변수 `r`은 이제 치환으로 없앨 수 있어서 가독성이 더욱 높아집니다. 이렇게 해서 "텍사스 삼중쌍 스타일"의 `val_ref` 명세를 얻습니다.

```coq (links := 55)
Lemma wp_ref_3 : ∀ Q v,
  (\∀ p, (p ~~> v) \−∗ Q (val_loc p)) ==> wp (val_ref v) Q.
Proof using.
  intros. applys himpl_trans_r wp_ref_2. xsimpl. intros ? p →.
  xchange (hforall_specialize p).
Qed.
```

### 2\. 일반적인 패턴
%%%
tag := "WPsem-lab302"
number := false
%%%

대부분의 명세 삼중쌍은 `triple` `t` `H` `(fun` `r` `⇒` `∃` `x₁` `..` `xN,` `\[r` `=` `v]` `\*` `H')` 꼴로 나타낼 수 있습니다. 이런 명세에서는 다음이 성립합니다.

* 값 `v`는 변수 `xi`들에 의존할 수 있습니다.

* 힙 술어 `H'`는 `r`과 `xi`들에 의존할 수 있습니다.

* 존재 양화된 변수 `xi`의 개수는 달라질 수 있고, 0개일 수도 있습니다.

* `r`에 대해 필요한 순수 사실이 없다면 등식 `\[r` `=` `v]`는 빼도 됩니다.

`triple` `t` `H` `(fun` `r` `⇒` `∃` `x₁` `xN,` `\[r` `=` `v]` `\*` `H'` 꼴의 명세 삼중쌍은 텍사스 삼중쌍 `(\∀` `x₁` `xN,` `H` `\−∗` `Q` `v)` `==>` `wp` `t` `Q`로 다시 표현할 수 있습니다.

다음으로, 명세에 `x`라는 이름의 보조 변수가 하나만 있는 특정한 경우에 대해 두 표현 사이의 동치를 형식화합니다. 아래 진술은 `v`가 `x`에 의존할 수 있고, `H`가 `r`과 `x`에 의존할 수 있다는 것을 명시적으로 드러냅니다.

```coq (links := 56)
Lemma texan_triple_equiv : ∀ t H A (Hof:val→A→hprop) (vof:A→val),
      (triple t H (fun r ⇒ \∃ x, \[r = vof x] \* Hof r x))
  ↔ (∀ Q, H \* (\∀ x, Hof (vof x) x \−∗ Q (vof x)) ==> wp t Q).
Proof using.
  intros. rewrite <- wp_equiv. iff M.
  { intros Q. xchange M. applys wp_ramified_trans.
    xsimpl. intros r x →.
    xchange (hforall_specialize x). }
  { applys himpl_trans_r M. xsimpl¬. }
Qed.
```

### 3\. 추가 예제
%%%
tag := "WPsem-lab303"
number := false
%%%

```coq (links := 57)
Section WpSpecRef.
```

다음은 `ref`, `get`, `set`의 wp 스타일 명세입니다.

```coq (links := 58)
Lemma wp_get : ∀ v p Q,
  (p ~~> v) \* (p ~~> v \−∗ Q v) ==> wp (val_get p) Q.
Proof using.
  intros. rewrite wp_equiv. applys triple_conseq_frame.
  { applys triple_get. } { applys himpl_refl. } { xsimpl. intros ? →. auto. }
Qed.

Lemma wp_set : ∀ v w p Q,
  (p ~~> v) \* (\∀ r, p ~~> w \−∗ Q r) ==> wp (val_set p w) Q.
Proof using.
  intros. rewrite wp_equiv. applys triple_conseq_frame.
  { applys triple_set. } { applys himpl_refl. }
  { intros r. xchange (hforall_specialize r). xsimpl. }
Qed.

Lemma wp_free : ∀ v p Q,
  (p ~~> v) \* (\∀ r, Q r) ==> wp (val_free p) Q.
Proof using.
  intros. rewrite wp_equiv. applys triple_conseq_frame.
  { applys triple_free. } { applys himpl_refl. }
  { intros r. xchange (hforall_specialize r). }
Qed.
```

또는 `set`과 `free`의 명세에서 출력 값이 유닛 값임을 밝힐 수도 있습니다.

```coq (links := 59)
Parameter triple_set' : ∀ w p v,
  triple (val_set p w)
    (p ~~> v)
    (fun r ⇒ \[r = val_unit] \* p ~~> w).

Lemma wp_set' : ∀ v w p Q,
  (p ~~> v) \* (p ~~> w \−∗ Q val_unit) ==> wp (val_set p w) Q.
Proof using.
  intros. rewrite wp_equiv. applys triple_conseq_frame.
  { applys triple_set'. }
  { applys himpl_refl. }
  { xsimpl. intros ? →. auto. }
Qed.

Parameter triple_free' : ∀ p v,
  triple (val_free p)
    (p ~~> v)
    (fun r ⇒ \[r = val_unit]).

Lemma wp_free' : ∀ v w p Q,
  (p ~~> v) \* (Q val_unit) ==> wp (val_free p) Q.
Proof using.
  intros. rewrite wp_equiv. applys triple_conseq_frame.
  { applys triple_free'. }
  { applys himpl_refl. }
  { xsimpl. intros ? →. auto. }
Qed.

End WpSpecRef.
```

### 4\. 연습문제
%%%
tag := "WPsem-lab304"
number := false
%%%

다른 예제에서 텍사스 삼중쌍을 직접 사용해 봅시다. (`Hprop.v`에 나온) 함수 `incr`, 그리고 그 명세를 떠올려 봅시다.

```coq (links := 60)
Parameter incr : val.

Parameter triple_incr : ∀ (p:loc) (n:int),
  triple (incr p)
    (p ~~> n)
    (fun v ⇒ \[v = val_unit] \* (p ~~> (n+1))).
```

#### 연습문제: 별 3개, 표준, 특히 유용 (wp\_incr)
%%%
tag := "WPsem-lab305"
number := false
%%%

`incr`에 대한 텍사스 삼중쌍을 `wp_incr`라는 이름의 보조정리로 진술한 다음, 이 보조정리를 `triple_incr`로부터 증명하세요.

```coq
(* 여기를 채우세요 *)
☐
```

```coq (links := 61)
End TexanTriples.
```

## 역사적 배경
%%%
tag := "WPsem-lab306"
number := false
%%%

최약 사전 조건이라는 아이디어는 {anchorRef "Bib-Dijstra-1975"}[\[Dijstra 1975\]]가 기념비적인 논문 "Guarded Commands, Nondeterminacy and Formal Derivation of Programs"에서 처음 소개했습니다. 최약 사전 조건은 Floyd-Hoare 논리를 다른 방식으로 표현한 것입니다. ESC/Java, Why3, Boogie, Spec 등 수많은 실용적인 검증 도구가 최약 사전 조건을 활용합니다. 증명 보조기 안의 분리 논리라는 맥락에서는, 2015년부터 개발되어 온 Iris 프레임워크([https://iris-project.org/](https://iris-project.org/)),가 추론 규칙을 진술하는 데 최약 사전 조건을 폭넓게 활용합니다. Iris와 VST의 개발자들은 이 규칙을 지지해 왔습니다. 분기 프레임 규칙은 2018년에 CFML 2.0에 통합되었습니다.

```coq
(* 2026-08-24 10:09 *)
```

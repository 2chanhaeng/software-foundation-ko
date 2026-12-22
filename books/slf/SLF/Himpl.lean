import VersoManual
import SFVerso
import SLF.Himpl.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Himpl: 힙 함축" =>
%%%
tag := "Himpl"
file := "Himpl"
number := false
%%%

```coq (links := 1)
Set Implicit Arguments.
From SLF Require LibSepReference.
From SLF Require Export Hprop.
```

# 첫 번째 훑어보기
%%%
tag := "Himpl-lab120"
file := "First-Pass"
number := false
%%%

앞 장에서 우리는 `hprop` 타입과 이 타입 위의 핵심 연산자인 `\[]`, `\[P]`, `p` `~~>` `v`, `H₁` `\*` `H₂`, `Q₁` `\*+` `H₂`, `\∃` `x,` `H`를 소개했습니다.

분리 논리의 추론 규칙을 진술하려면 힙 술어 위의 "함축 관계(entailment relation)"를 도입해야 합니다. `H₁` `==>` `H₂`로 적는 이 관계는 `H₁`을 만족하는 모든 힙이 `H₂`도 만족한다는 것을 단언합니다. 함축 관계를 사후 조건으로도 확장해야 합니다. 모든 결과 값 `v`에 대해 함축 `Q₁` `v` `==>` `Q₂` `v`가 성립한다는 것을 `Q₁` `===>` `Q₂`로 적습니다.

두 함축 관계 `==>`와 `===>`는 모두 "귀결-프레임 규칙"의 진술에 등장하며, 이 규칙은 모든 함수 호출을 추론할 때 택틱 `xapp`이 활용합니다. 이 규칙은 항 `t`가 명세 `triple` `t` `H₁` `Q₁`을 만족한다는 것을 알 때 `triple` `t` `H` `Q` 형태의 삼중쌍을 유도하는 방법을 설명합니다. 요구 사항은 두 가지입니다. 첫째, 사전 조건 `H`가 명세가 기대하는 사전 조건을 나타내는 `H₁`과 나머지 부분 `H₂`로 분해되어야 합니다. 둘째, 목표로 하는 사후 조건 `Q`가 명세가 단언하는 사후 조건을 나타내는 `Q₁`과, 앞에서와 마찬가지로 나머지 부분을 나타내는 `H₂`의 논리곱으로부터 귀결되어야 합니다. 이 나머지 부분은 항 `t`를 평가하는 동안 영향을 받지 않았어야 합니다.

프레임 규칙의 형식적 진술은 다음과 같습니다.

```coq
Lemma triple_conseq_frame : ∀ H₂ H₁ Q₁ t H Q,
  triple t H₁ Q₁ →
  H ==> (H₁ \* H₂) →
  (Q₁ \*+ H₂) ===> Q →
  triple t H Q.
```

이 장에서는 다음을 다룹니다.

* 힙 술어와 사후 조건에 대한 함축 관계의 형식적 정의,

* 함축과 스타 연산자 사이의 상호 작용을 담은 보조정리들,

* 실제로 함축을 다룰 때 매우 유용한 택틱 `xsimpl`와 `xchange`의 기능.

택틱 `xsimpl`와 `xchange`는 처음 두 장에서 이미 사용했습니다. 이 택틱들의 구현(`LibSepSimpl.v`에 있습니다)은 이 강의의 범위를 벗어나지만, 이 장에서는 예제를 통해 그 기능을 더 깊이 살펴봅니다.

이 장에서는 스크립트를 개선하기 위해 TLC 택틱 하나를 더 활용합니다. `applys`는 `eapply`의 강화판입니다. 이 택틱은 보조정리나 가설 하나와 (선택적으로) 개수가 정해지지 않은 인자들을 받는데, 이 인자들은 처음으로 맞아떨어지는 자리부터 차례로 보조정리에 전달됩니다. 다시 말해 `applys` `L` `x` `y`는 밑줄 기호의 개수를 적절히 맞춘 `eapply` `(L` `_` `_` `..` `_` `x` `_` `_` `..` `_` `_` `y` `_` `_` `..)`와 같습니다.

## 함축의 정의
%%%
tag := "Himpl-lab121"
number := false
%%%

_함축 관계_ `H₁` `==>` `H₂`는 힙 술어 `H₁`을 만족하는 모든 힙 `h`가 `H₂`도 만족한다는 것을 단언합니다.

```coq (links := 2)
Definition himpl (H₁ H₂:hprop) : Prop :=
  ∀ (h:heap), H₁ h → H₂ h.

Notation "H₁ ==> H₂" := (himpl H₁ H₂) (at level 55).
```

함축은 반사적이고, 추이적이며, 반대칭적입니다. 따라서 함축은 힙 술어 위의 순서 관계를 이룹니다.

```coq (links := 3)
Lemma himpl_refl : ∀ H,
  H ==> H.
Proof using. intros h. hnf. auto. Qed.

Lemma himpl_trans : ∀ H₂ H₁ H₃,
  (H₁ ==> H₂) →
  (H₂ ==> H₃) →
  (H₁ ==> H₃).
Proof using. introv M₁ M₂. intros h H1h. eauto. Qed.
```

### 연습문제: 별 1개, 표준, 선택 (himpl\_antisym)
%%%
tag := "Himpl-lab122"
number := false
%%%

아래에 제시한 함축의 반대칭성 결과를 증명하세요. 힌트: `predicate_extensionality`를 사용하세요.

```coq (links := 4)
Lemma himpl_antisym : ∀ H₁ H₂,
  (H₁ ==> H₂) →
  (H₂ ==> H₁) →
  H₁ = H₂.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

## 사후 조건에 대한 함축
%%%
tag := "Himpl-lab123"
number := false
%%%

`Q₁` `===>` `Q₂`로 적는 사후 조건 위의 함축 관계는 모든 값 `v`에 대해 힙 술어 `Q₁` `v`가 `Q₂` `v`를 함축한다는 것을 단언합니다.

```coq (links := 5)
Definition qimpl (Q₁ Q₂:val→hprop) : Prop :=
  ∀ (v:val), Q₁ v ==> Q₂ v.

Notation "Q₁ ===> Q₂" := (qimpl Q₁ Q₂) (at level 55).
```

다시 말해 `Q₁` `===>` `Q₂`는 모든 값 `v`와 모든 힙 `h`에 대해 명제 `Q₁` `v` `h`가 `Q₂` `v` `h`를 함의할 때 그리고 그때에만 성립합니다.

사후 조건에 대한 함축도 순서 관계를 이룹니다.

```coq (links := 6)
Lemma qimpl_refl : ∀ Q,
  Q ===> Q.
Proof using. intros Q v. apply himpl_refl. Qed.

Lemma qimpl_trans : ∀ Q₂ Q₁ Q₃,
  (Q₁ ===> Q₂) →
  (Q₂ ===> Q₃) →
  (Q₁ ===> Q₃).
Proof using. introv M₁ M₂. intros v. eapply himpl_trans; eauto. Qed.
```

### 연습문제: 별 1개, 표준, 선택 (qimpl\_antisym)
%%%
tag := "Himpl-lab124"
number := false
%%%

사후 조건에 대한 함축의 반대칭성을 증명하세요. 힌트: `functional_extensionality`를 활용하세요.

```coq (links := 7)
Lemma qimpl_antisym : ∀ Q₁ Q₂,
  (Q₁ ===> Q₂) →
  (Q₂ ===> Q₁) →
  (Q₁ = Q₂).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

## 함축에 대한 프레임 규칙
%%%
tag := "Himpl-lab125"
number := false
%%%

기본적인 성질 하나는 스타 연산자가 함축에 대해 _단조적_이라는 것입니다. 즉 `H₁` `==>` `H₁'`이면 `(H₁` `\*` `H₂)` `==>` `(H₁'` `\*` `H₂)`입니다. 다시 말해 임의의 힙 술어 `H₂`를 함축의 양쪽에 "프레임으로 덧붙일" 수 있습니다.

반대 방향에서 보면, 함축 관계 `(H₁` `\*` `H₂)` `==>` `(H₁'` `\*` `H₂)`를 증명해야 할 때 양쪽의 `H₂`를 "소거"할 수 있습니다. 이렇게 보면 단조성은 함축 관계에 대한 일종의 프레임 규칙입니다.

스타는 교환 법칙을 만족하므로 단조성은 왼쪽 버전만 진술하면 충분합니다.

```coq (links := 8)
Parameter himpl_frame_l : ∀ H₂ H₁ H₁',
  H₁ ==> H₁' →
  (H₁ \* H₂) ==> (H₁' \* H₂).
```

## 함축을 증명하는 규칙
%%%
tag := "Himpl-lab126"
number := false
%%%

함축에서 순수 사실과 존재 양화사를 도입하고 제거하는 규칙은 매우 중요합니다. 이제 이 규칙들을 소개합니다.

첫 번째 규칙은 보조정리 `himpl_hstar_hpure_r`에 담겨 있습니다. `H` `==>` `(\[P]` `\*` `H')` 형태의 함축을 생각해 봅시다. 이 함축을 입증하려면 `P`가 참이라는 것과 `H`가 `H'`을 함축한다는 것을 증명해야 합니다.

### 연습문제: 별 2개, 표준, 특히 유용 (himpl\_hstar\_hpure\_r).
%%%
tag := "Himpl-lab127"
number := false
%%%

규칙 `himpl_hstar_hpure_r`을 증명하세요.

힌트: `Hprop`에 나온 보조정리 `hstar_hpure_l`을 떠올려 봅시다. 이 보조정리는 등식 `(\[P]` `\*` `H)` `h` `=` `(P` `∧` `H` `h)`를 단언합니다.

```coq (links := 9)
Lemma himpl_hstar_hpure_r : ∀ (P:Prop) H H',
  P →
  (H ==> H') →
  H ==> (\[P] \* H').
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

거꾸로 `(\[P]` `\*` `H)` `==>` `H'` 형태의 함축을 생각해 봅시다. 이 함축을 입증하려면 `P`가 참이라는 가정 아래에서 `H`가 `H'`을 함축한다는 것을 증명해야 합니다. "함축 왼쪽의 순수 사실에 대한 추출 규칙"은 순수 사실 `\[P]`를 Rocq 문맥으로 추출할 수 있다는 성질을 담고 있습니다. 이 규칙은 다음과 같이 진술됩니다.

### 연습문제: 별 2개, 표준, 특히 유용 (himpl\_hstar\_hpure\_l).
%%%
tag := "Himpl-lab128"
number := false
%%%

규칙 `himpl_hstar_hpure_l`을 증명하세요.

```coq (links := 10)
Lemma himpl_hstar_hpure_l : ∀ (P:Prop) (H H':hprop),
  (P → H ==> H') →
  (\[P] \* H) ==> H'.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

`H` `==>` `(\∃` `x,` `J` `x)` 형태의 함축을 생각해 봅시다. 여기서 `x`는 어떤 타입 `A`를 가지고 `J`는 `A→hprop` 타입을 가집니다. 이 함축을 입증하려면 `H`가 `J` `x`를 함축하게 하는 `x`의 값을 제시해야 합니다.

### 연습문제: 별 2개, 표준, 선택 (himpl\_hexists\_r).
%%%
tag := "Himpl-lab129"
number := false
%%%

규칙 `himpl_hexists_r`을 증명하세요.

```coq (links := 11)
Lemma himpl_hexists_r : ∀ A (x:A) H J,
  (H ==> J x) →
  H ==> (\∃ x, J x).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

거꾸로 함축 `(\∃` `x,` `(J` `x))` `==>` `H`를 생각해 봅시다. 이 함축을 입증하려면 `x`의 값이 무엇이든 술어 `J` `x`가 `H`를 함축한다는 것을 증명해야 합니다. 실제로 앞의 명제는 어떤 `x`에 대해 힙 `h`가 `J` `x`를 만족하면 `h`가 `H'`을 만족한다고 단언하고, 뒤의 명제는 어떤 `x`에 대해 술어 `h`가 `J` `x`를 만족하면 `h`가 `H'`을 만족한다고 단언합니다.

"함축 왼쪽의 존재 양화사에 대한 추출 규칙"은 존재 양화사를 Rocq 문맥으로 추출할 수 있다는 성질을 담고 있습니다. 이 규칙은 다음과 같이 진술됩니다. (함축 왼쪽의 존재 양화사가 화살표 바깥에서 전칭 양화사가 되는 것을 눈여겨보세요.)

### 연습문제: 별 2개, 표준, 특히 유용 (himpl\_hexists\_l).
%%%
tag := "Himpl-lab130"
number := false
%%%

규칙 `himpl_hexists_l`을 증명하세요.

```coq (links := 12)
Lemma himpl_hexists_l : ∀ (A:Type) (H:hprop) (J:A→hprop),
  (∀ x, J x ==> H) →
  (\∃ x, J x) ==> H.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

## 힙 술어에서 정보 추출하기
%%%
tag := "Himpl-lab131"
number := false
%%%

다음으로, 특정 힙 술어에서 정보를 추출하게 해 주는 보조정리를 함축을 이용해 진술하는 예를 보이겠습니다. 구체적으로, 둘 다 "위치 `p`에 있는" "서로소인" 두 셀을 기술하는 `(p` `~~>` `v₁)` `\*` `(p` `~~>` `v₂)` 형태의 힙 술어로부터 모순을 끌어낼 수 있음을 보입니다. 실제로 그런 상태는 존재할 수 없습니다.

```coq (links := 13)
Lemma hstar_hsingle_same_loc : ∀ (p:loc) (v₁ v₂:val),
  (p ~~> v₁) \* (p ~~> v₂) ==> \[False].
```

이 결과의 증명은 유한 맵에 관한 결과 하나를 활용합니다. 핵심은, 위치 `p`를 어떤 값에 바인딩하는 단일 원소 맵 하나의 정의역은 단일 원소 집합 `\{p}`이므로, 그런 단일 원소 맵은 같은 위치 `p`를 바인딩하는 다른 단일 원소 맵과 서로소일 수 없다는 것입니다.

```coq
Check disjoint_single_single_same_inv : ∀ (p:loc) (v₁ v₂:val),
  Fmap.disjoint (Fmap.single p v₁) (Fmap.single p v₂) →
  False.
```

이 보조정리를 이용하면, `hstar`의 정의를 펼쳐 서로소 가정에 담긴 모순을 드러냄으로써 `hstar_hsingle_same_loc`을 증명할 수 있습니다.

```coq (links := 14)
Proof using.
  intros. unfold hsingle. intros h (h₁&h₂&E₁&E₂&D&E). false.
  subst. eapply Fmap.disjoint_single_single_same_inv. eapply D.
Qed.
```

더 일반적으로, 분리 논리에서 `H` `\*` `H` 형태의 힙 술어는 대개 수상한 것입니다. 이 강의에서 다루는 단순한 형태의 분리 논리에서 `H` `\*` `H`가 의미를 가지는 전형적인 상황은 다음 세 가지뿐입니다.

* (1) `H`가 빈 힙 술어 `\[]`인 경우,

* (2) `H`가 `\[P]` 형태의 순수 힙 술어인 경우,

* (3) `H`가 `\∃` `(H₀:hprop),` `H₀` 형태인 경우. 이 형태는 {ref "Affine"}[Affine] 장에서 `\GC`로 적게 됩니다.

### 힙에 이름을 붙이는 규칙
%%%
tag := "Himpl-lab132"
number := false
%%%

`=` `h`는 `fun` `h'` `⇒` `h'` `=` `h`의 줄임 표기로, `h`와 정확히 같은 힙만 받아들이는 힙 술어를 뜻합니다.

#### 연습문제: 별 3개, 표준, 선택 (hexists\_named\_eq)
%%%
tag := "Himpl-lab133"
number := false
%%%

힙 술어 `H`가 `\∃` `h,` `\[H` `h]` `\*` `(=` `h))`와 동치임을 증명하세요.

힌트: 한쪽 방향에서는 `hexists_intro`와 `hstar_hpure_l`을 사용하세요. 다른 쪽 방향에서는 추출 규칙 `himpl_hexists_l`과 `himpl_hstar_hpure_l`을 사용하세요.

```coq (links := 15)
Lemma hexists_named_eq : ∀ H,
  H = (\∃ h, \[H h] \* (= h)).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

## `xsimpl` 택틱
%%%
tag := "Himpl-lab134"
number := false
%%%

함축을 손으로 단순화하는 일은 몹시 지루합니다. 다행히 전용 Rocq 택틱으로 이를 자동화할 수 있습니다. `xsimpl`라는 이 택틱은 함축에 적용되며, 다음 3단계 과정을 수행합니다.

* 좌변(LHS)에서 순수 사실과 존재 양화사를 추출합니다.

* Rocq 단일화 변수나 사용자가 제공한 힌트를 이용해 우변(RHS)의 존재 양화사를 인스턴스화합니다(자세한 내용은 뒤에서 설명합니다).

* 좌변과 우변에 모두 나타나는 술어를 소거합니다. 이 과정에서 일부 Rocq 단일화 변수가 인스턴스화될 수 있습니다.

이어지는 하위 절들에서 이 단계들을 자세히 설명하고 예로 보여 줍니다.

`xsimpl` 택틱을 쓸 수 있도록, `XsimplTactic`이라는 모듈로 구분된 스코프 안에서 `LibSepReference`를 임포트합니다. 이렇게 하면 분리 논리 연산자와 함축은 `LibSepReference`의 정의를 가리키게 됩니다. 이 정의들은 `Hprop`과 이 장의 앞부분에서 제시한 정의와 본질적으로 같습니다.

```coq (links := 16)
Module XsimplTactic.
Import LibSepReference.
```

### 좌변의 순수 사실과 양화사를 추출하는 `xsimpl`
%%%
tag := "Himpl-lab135"
number := false
%%%

`xsimpl`의 첫 번째 기능은 좌변의 순수 사실과 존재 양화사를 Rocq 문맥으로 추출하는 것입니다.

아래 예에서는 순수 사실 `n` `>` `0`이 좌변에 나타납니다. `xsimpl`를 호출하면 이 순수 사실은 가설로 바뀌며, 이 가설에 이름을 붙여 Rocq 문맥에 도입할 수 있습니다.

```coq (links := 17)
Lemma xsimpl_demo_lhs_hpure : ∀ H₁ H₂ H₃ H₄ (n:int),
  H₁ \* H₂ \* \[n > 0] \* H₃ ==> H₄.
Proof using.
  intros. xsimpl. intros Hn.
Abort.
```

좌변에 순수 사실 `False` 같은 모순이 들어 있으면, `xsimpl`가 목표를 곧바로 해결합니다.

```coq (links := 18)
Lemma xsimpl_demo_lhs_hpure : ∀ H₁ H₂ H₃ H₄,
  H₁ \* H₂ \* \[False] \* H₃ ==> H₄.
Proof using.
  intros. xsimpl.
Qed.
```

`xsimpl` 택틱은 좌변의 존재 양화사도 추출합니다. 존재 양화사는 함축 관계 바깥에서 전칭 양화된 변수로 바뀝니다.

```coq (links := 19)
Lemma xsimpl_demo_lhs_hexists : ∀ H₁ H₂ H₃ H₄ (p:loc),
  H₁ \* \∃ (n:int), (p ~~> n \* H₂) \* H₃ ==> H₄.
Proof using.
  intros. xsimpl. intros n.
Abort.
```

`xsimpl`를 한 번만 호출해도 좌변의 순수 사실과 양화사를 _모두_ 추출합니다.

```coq (links := 20)
Lemma xsimpl_demo_lhs_several : ∀ H₁ H₂ H₃ H₄ (p q:loc),
  H₁ \* \∃ (n:int), (p ~~> n \* \[n > 0] \* H₂) \* \[p ≠ q] \* H₃ ==> H₄.
Proof using.
  intros. xsimpl. intros n Hn Hp.
Abort.
```

### 좌변과 우변의 힙 술어를 소거하는 `xsimpl`
%%%
tag := "Himpl-lab136"
number := false
%%%

`xsimpl`의 두 번째 기능은 함축의 양쪽에 나타나는 비슷한 힙 술어를 소거하는 것입니다.

아래 예에서는 `H₂`가 양쪽에 나타나므로 `xsimpl`가 이를 소거합니다.

```coq (links := 21)
Lemma xsimpl_demo_cancel_one : ∀ H₁ H₂ H₃ H₄ H₅ H₆ H₇,
  H₁ \* H₂ \* H₃ \* H₄ ==> H₅ \* H₆ \* H₂ \* H₇.
Proof using.
  intros. xsimpl.
Abort.
```

사실 `xsimpl`는 양쪽에 나타난다고 알아볼 수 있는 힙 술어를 _모두_ 소거합니다. 아래 예에서는 `H₂`, `H₃`, `H₄`가 소거됩니다.

```coq (links := 22)
Lemma xsimpl_demo_cancel_many : ∀ H₁ H₂ H₃ H₄ H₅,
  H₁ \* H₂ \* H₃ \* H₄ ==> H₄ \* H₃ \* H₅ \* H₂.
Proof using.
  intros. xsimpl.
Abort.
```

힙 술어의 조각이 모두 소거되면 남는 증명 의무는 `\[]` `==>` `\[]`입니다. 이 경우 `xsimpl`는 함축의 반사성을 이용해 목표를 자동으로 해결합니다.

```coq (links := 23)
Lemma xsimpl_demo_cancel_all : ∀ H₁ H₂ H₃ H₄,
  H₁ \* H₂ \* H₃ \* H₄ ==> H₄ \* H₃ \* H₁ \* H₂.
Proof using.
  intros. xsimpl.
Qed.
```

### 우변의 순수 사실과 양화사를 인스턴스화하는 `xsimpl`
%%%
tag := "Himpl-lab137"
number := false
%%%

`xsimpl`의 세 번째 기능은 우변의 순수 사실을 별도의 하위 목표로 추출하고, 우변의 존재 양화사를 인스턴스화하는 것입니다.

먼저 순수 사실을 어떻게 다루는지 살펴봅시다. 아래 예에서는 사실 `n` `>` `0`이 별도의 하위 목표로 생겨납니다.

```coq (links := 24)
Lemma xsimpl_demo_rhs_hpure : ∀ H₁ H₂ H₃ (n:int),
  H₁ ==> H₂ \* \[n > 0] \* H₃.
Proof using.
  intros. xsimpl.
Abort.
```

우변에서 존재 양화사를 만나면 `xsimpl` 택틱은 물음표로 표시되는 단일화 변수, 즉 Rocq 용어로 "evar"를 도입합니다. 여기서 `xsimpl`는 `\∃` `n,` `..` `p` `~~>` `n` `..`을 `..` `p` `~~>` `?Goal` `..`로 바꾸는데, 이때 `?Goal`이 evar입니다.

```coq (links := 25)
Lemma xsimpl_demo_rhs_hexists : ∀ H₁ H₂ H₃ H₄ (p:loc),
  H₁ ==> H₂ \* \∃ (n:int), (p ~~> n \* H₃) \* H₄.
Proof using.
  intros. xsimpl.
```

`Show` `Existentials` 명령의 출력을 보면 `int` 타입이고 이름이 `?Goal`인 `Existential` `1`이 나옵니다. 이 "evar"는 존재 양화된 변수 `n`에 할당되는 값에 해당합니다.

```coq
Abort.
```

"evar"는 이후 소거 단계의 결과로 인스턴스화되는 경우가 많습니다. 예를 들어 아래 예에서 `xsimpl`는 존재 양화된 변수 `n`을 `?Goal`로 인스턴스화한 다음, 좌변의 `p` `~~>` `?Goal`을 우변의 `p` `~~>` `3`과 맞대어 소거하며, 그 과정에서 `?Goal`을 `3`과 단일화합니다. 그 결과 "evar" `?Goal`은 한 번도 눈에 보이지 않습니다.

```coq (links := 26)
Lemma xsimpl_demo_rhs_hexists_unify : ∀ H₁ H₂ H₃ H₄ (p:loc),
  H₁ \* (p ~~> 3) ==> H₂ \* \∃ (n:int), (p ~~> n \* H₃) \* H₄.
Proof using.
  intros. xsimpl.
Abort.
```

"evar"의 인스턴스화는 함축 안에 같은 변수가 한 번 더 나타날 때에만 관찰할 수 있습니다. 앞의 예를 다듬은 다음 예에서, 좌변에 나타나는 단언 `n` `>` `0`이 증명 의무 `3` `>` `0`으로 바뀌는 것을 눈여겨보세요. 이는 `p` `~~>` `n`을 `p` `~~>` `3`과 맞대어 소거할 때 `n`이 `3`과 단일화되기 때문입니다.

```coq (links := 27)
Lemma xsimpl_demo_rhs_hexists_unify_view : ∀ H₁ H₂ H₄ (p:loc),
  H₁ \* (p ~~> 3) ==> H₂ \* \∃ (n:int), (p ~~> n \* \[n > 0]) \* H₄.
Proof using.
  intros. xsimpl.
Abort.
```

실제로는 대부분의 경우 `xsimpl`가 좌변의 존재 양화사를 인스턴스화한 다음, 함축에서 남은 부분을 처리합니다. 전형적인 예 두 가지를 보겠습니다.

```coq (links := 28)
Lemma xsimpl_demo_rhs_exists_solved_1 : ∀ (p:loc),
  p ~~> 3 ==>
  \∃ (n:int), p ~~> n.
Proof using. xsimpl. Qed.

Lemma xsimpl_demo_rhs_exists_solved_2 : ∀ (p q:loc),
  p ~~> 3 \* q ~~> 3 ==>
  \∃ (n:int), p ~~> n \* q ~~> n.
Proof using. xsimpl. Qed.
```

때로는 우변에 나타나는 존재 양화사를 인스턴스화할 값을 명시적으로 제공하고 싶을 수 있습니다. `xsimpl` 택틱은 인자를 받을 수 있으며, 이 인자들은 (처음으로 맞아떨어지는 것부터 차례로) 존재 양화사를 인스턴스화하는 데 쓰입니다. 구문은 `xsimpl` `v₁` `..` `vn`입니다.

```coq (links := 29)
Lemma xsimpl_demo_rhs_hints : ∀ H₁ (p q:loc),
  H₁ ==> \∃ (n m:int), (p ~~> n \* q ~~> m).
Proof using.
  intros. xsimpl 8 9.
Abort.
```

두 존재 양화사가 같은 타입의 변수를 양화할 때, `xsimpl`의 첫 번째 인자로 특수한 값 `__`를 넘기면 두 번째 양화사에만 값을 제공할 수 있습니다. 다음 예는 `\∃` `n` `m,` `...` 형태의 좌변에서 택틱 `xsimpl` `__` `9`가 `m`을 `9`로 인스턴스화하고 `n`은 해결되지 않은 evar로 남겨 두는 모습을 보여 줍니다.

```coq (links := 30)
Lemma xsimpl_demo_rhs_hints_evar : ∀ H₁ (p q:loc),
  H₁ ==> \∃ (n m:int), (p ~~> n \* q ~~> m).
Proof using.
  intros. xsimpl __ 9.
Abort.
```

### 사후 조건 사이의 함축에 대한 `xsimpl`
%%%
tag := "Himpl-lab138"
number := false
%%%

`xsimpl` 택틱은 `Q₁` `===>` `Q₂` 형태의 목표에도 적용됩니다.

이런 목표에 대해서는 `===>`의 정의를 펼쳐 `==>` 형태의 함축을 드러낸 다음 `xsimpl` 택틱을 호출합니다.

```coq (links := 31)
Lemma qimpl_example_1 : ∀ (Q₁ Q₂:val→hprop) (H₂ H₃:hprop),
  Q₁ \*+ H₂ ===> Q₂ \*+ H₂ \*+ H₃.
Proof using. intros. xsimpl. intros r. Abort.
```

### 예: `xpull`와 `xsimpl`를 이용한 함축 증명
%%%
tag := "Himpl-lab139"
number := false
%%%

`xpull` 택틱은 `xsimpl`의 제한된 버전입니다. 이 택틱은 함축의 좌변에만 작용하고 우변은 건드리지 않습니다. 다시 말해 `xpull`는 `xsimpl`가 할 일의 앞쪽 절반만 수행합니다.

```coq (links := 32)
Lemma xpull_example_1 : ∀ (p:loc),
  \∃ (n:int), p ~~> n ==>
  \∃ (m:int), p ~~> (m + 1).
Proof using.
  intros. xpull.
Abort.

Lemma xpull_example_2 : ∀ (H:hprop),
  \[False] ==> H.
Proof using. xpull. Qed.
```

다음 예는 `xsimpl`를 그냥 호출하면 다루기 곤란한 목표가 생기기 때문에 `xpull`가 필요한 흥미로운 상황을 보여 줍니다. 이 예에는 함축 우변의 존재 양화사를 자명하지 않게 인스턴스화하는 일이 포함됩니다. 그런데 함축 좌변에 나타나는 존재 양화사를 추출하기 전에는 `xsimpl`에 명시적인 힌트를 제공할 수 없습니다. 예는 다음과 같습니다.

```coq (links := 33)
Lemma xpull_example_3 : ∀ (p:loc),
  (\∃ (n:int), p ~~> n) ==>
  (\∃ (m:int), p ~~> (m + 1)).
Proof using.
  intros.
  (* xsimpl. *)
```

여기서 `xsimpl`를 호출하면 목표 `∀` `x,` `x` `=` `?Goal` `+` `1`이 남습니다. `?Goal`을 `x` `-` `1`로 인스턴스화할 수 있으므로 이 진술은 엄밀히 말하면 증명 가능합니다. 하지만 속박 변수 `x`에 의존하는 Rocq 메타 변수 `?Goal`이 들어 있는 이런 증명 의무를 처리하는 일은 꽤 번거롭고 실용적이지 않습니다. 이런 종류의 함축을 푸는 올바른 길은 먼저 `\∃` `n`을 문맥으로 추출한 다음, `xsimpl` `(n-1)`을 사용해 `m`을 `n-1`로 인스턴스화해야 한다는 힌트를 `xsimpl`에 제공하는 것입니다.

```coq (links := 34)
  xpull. intros n. xsimpl (n-1). math.
Qed.
```

## `xchange` 택틱
%%%
tag := "Himpl-lab140"
number := false
%%%

`xchange` 택틱과 함축의 관계는 `rewrite`와 동등성의 관계와 같습니다.

`H₁` `\*` `H₂` `\*` `H₃` `==>` `H₄` 형태의 함축 목표가 있다고 합시다. 그리고 함축 가정 `M`, 예컨대 `H₂` `==>` `H₂'`이 있다고 합시다. 그러면 `xchange` `M`은 목표를 `H₁` `\*` `H₂'` `\*` `H₃` `==>` `H₄`로 바꾸어, 사실상 `H₂`를 `H₂'`으로 대체합니다.

```coq (links := 35)
Lemma xchange_demo_base : ∀ H₁ H₂ H₂' H₃ H₄,
  H₂ ==> H₂' →
  H₁ \* H₂ \* H₃ ==> H₄.
Proof using.
  introv M. xchange M.
  (* 새로 만들어진 항목은 앞쪽에 나타난다는 점에 유의하세요 *)
Abort.
```

`xchange` 택틱은 등식도 인자로 받을 수 있습니다. `xchange` `M`은 등식 `M`을 왼쪽에서 오른쪽 방향으로 활용하고, `xchange` `<-` `M`은 오른쪽에서 왼쪽 방향으로 활용합니다.

```coq (links := 36)
Lemma xchange_demo_eq : ∀ H₁ H₂ H₃ H₄ H₅,
  H₁ \* H₃ = H₅ →
  H₁ \* H₂ \* H₃ ==> H₄.
Proof using.
  introv M. xchange M.
  xchange <- M.
Abort.
```

`xchange` `M` 택틱은 결론이 등식이나 함축이기만 하면 전칭 양화사가 붙은 보조정리나 가설 `M`도 받아들입니다. 이 경우 `xchange` `M`은 대체를 시도하기 전에 `M`을 인스턴스화합니다.

```coq (links := 37)
Lemma xchange_demo_inst : ∀ H₁ (J J':int→hprop) H₃ H₄,
  (∀ n, J n = J' (n+1)) →
  H₁ \* J 3 \* H₃ ==> H₄.
Proof using.
  introv M. xchange M.
Abort.
```

## 참인 함축과 거짓인 함축 가려내기
%%%
tag := "Himpl-lab141"
number := false
%%%

퀴즈: 아래의 각 함축이 참인지 거짓인지 (Rocq 증명 없이) 답하세요. 해답은 뒤에 나옵니다.

```coq (links := 38)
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
```

퀴즈의 답은 다음과 같습니다.

1\. 참. 교환 법칙에 의해 성립합니다.

2\. 거짓. 셀 하나는 셀 두 개를 함축하지 않습니다.

3\. 거짓. 셀 두 개는 셀 하나를 함축하지 않습니다.

4\. 참. \\`False`는 무엇이든 함축합니다.

5\. 거짓. 만족 가능한 힙 술어는 \\`False`를 함축하지 않습니다.

6\. 참. 셀은 자기 자신과 스타로 결합될 수 없습니다.

7\. 참. 셀은 자기 자신과 스타로 결합될 수 없습니다.

8\. 참. `n`을 `3`으로 인스턴스화하면 됩니다.

9\. 거짓. `n`은 `3`이 아닌 다른 값일 수 있습니다.

10\. 참. 우변의 `n`을 좌변의 `n`에 대한 `n+1`로 인스턴스화하면 됩니다.

11\. 참. `n`을 `3`으로 인스턴스화하면 됩니다.

12\. 참. `\[False]` `==>` `\[False]`와 동치이기 때문입니다.

참인 결과들의 증명은 아래에 `xsimpl` 택틱을 사용해 제시되어 있습니다.

```coq (links := 39)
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
```

# 더 자세히
%%%
tag := "Himpl-lab142"
file := "More-Details"
number := false
%%%

## 함축을 손으로 증명하기
%%%
tag := "Himpl-lab143"
number := false
%%%

```coq (links := 40)
Module EntailmentProofs.
Implicit Types p : loc.
Implicit Types n : int.
```

함축을 손으로 증명하는 일은 대체로 지루합니다. 그래서 분리 논리에 기반한 프레임워크 대부분은 함축을 단순화하는 자동화된 택틱을 갖추고 있습니다. 이 강의에서 그 택틱은 `xsimpl`입니다. 단순화 택틱이 무엇을 해 주는지 제대로 이해하고 그 내부 동작을 더 잘 알려면, 함축 증명 몇 개를 손으로 완성해 보는 것이 매우 유용합니다.

### 연습문제: 별 3개, 표준, 선택 (himpl\_example\_1)
%%%
tag := "Himpl-lab144"
number := false
%%%

아래 예제 함축을 증명하세요. 힌트: `hstar_comm`, `hstar_assoc`, 또는 이 둘을 합친 `hstar_comm_assoc` 가운데 무엇이든 활용하고, 서로 맞는 조각을 소거하려면 `himpl_frame_l`이나 `himpl_frame_r`을 활용하세요.

```coq (links := 41)
Lemma himpl_example_1 : ∀ p₁ p₂ p₃ p₄,
      p₁ ~~> 6 \* p₂ ~~> 7 \* p₃ ~~> 8 \* p₄ ~~> 9
  ==> p₄ ~~> 9 \* p₃ ~~> 8 \* p₂ ~~> 7 \* p₁ ~~> 6.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준, 선택 (himpl\_example\_2)
%%%
tag := "Himpl-lab145"
number := false
%%%

아래 예제 함축을 증명하세요. 힌트: 순수 사실이 함축 좌변의 맨 앞에 나타나면 `himpl_hstar_hpure_l`을 사용해 추출하세요. 산술 부등식에는 `math` 택틱을 사용하세요.

```coq (links := 42)
Lemma himpl_example_2 : ∀ p₁ p₂ p₃ n,
      p₁ ~~> 6 \* \[n > 0] \* p₂ ~~> 7 \* \[n < 0]
  ==> p₃ ~~> 8.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준, 선택 (himpl\_example\_3)
%%%
tag := "Himpl-lab146"
number := false
%%%

아래 예제 함축을 증명하세요. 힌트: 순수 사실과 양화사를 다루려면 `himpl_hexists_r`, `himpl_hexists_l`, `himpl_hstar_hpure_l`, `himpl_hstar_hpure_r` 가운데 필요한 것을 사용하세요. 여기서는 TLC 택틱 `math_rewrite` `(n+1-1` `=` `n)`이 도움이 될 수 있습니다.

```coq (links := 43)
Lemma himpl_example_3 : ∀ p,
      \∃ n, p ~~> n \* \[n > 0]
  ==> \∃ n, \[n > 1] \* p ~~> (n-1).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 44)
End EntailmentProofs.
```

## `xchange` 택틱의 내부
%%%
tag := "Himpl-lab147"
number := false
%%%

`xchange` 택틱은 어떻게 동작할까요? `H` `==>` `H'` 형태의 목표가 있고, `H₁` `==>` `H₁'` 타입의 가설을 인자로 하여 `xchange`를 호출했다고 합시다. 이 택틱은 `H`를 `H₁`과 `H`의 나머지 부분(이를 `H₂`라고 합시다)의 스타로 분해하려고 시도합니다. 분해에 성공하면 목표 `H` `==>` `H'`을 `H₁` `\*` `H₂` `==>` `H'`으로 다시 쓸 수 있습니다. 가설 `H₁` `==>` `H₁'`을 활용하려면 택틱은 목표를 함축 `H₁'` `\*` `H₂` `==>` `H'`으로 대체해야 합니다. 아래 보조정리는 이 추론 과정을 흉내 냅니다.

### 연습문제: 별 2개, 표준, 특히 유용 (xchange\_lemma)
%%%
tag := "Himpl-lab148"
number := false
%%%

`xchange`를 사용하지 않고 다음 보조정리를 증명하세요.

```coq (links := 45)
Lemma xchange_lemma : ∀ H₁ H₁' H H' H₂,
  H₁ ==> H₁' →
  H ==> H₁ \* H₂ →
  H₁' \* H₂ ==> H' →
  H ==> H'.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 46)
End XsimplTactic.
```

# 선택 학습 자료
%%%
tag := "Himpl-lab149"
file := "Optional-Material"
number := false
%%%

## 함축 규칙의 증명
%%%
tag := "Himpl-lab150"
number := false
%%%

다음으로 분리 논리 연산자의 기본 성질 몇 가지를 입증하는 증명을 자세히 보여 줍니다. 이 결과들은 모두 `xsimpl`의 도움 없이 증명해야 합니다. `xsimpl`의 구현 자체가 이 성질들에 의존하기 때문입니다.

가장 증명하기 쉬운 프레임 성질부터 시작합니다.

```coq (links := 47)
Module EntailmentRulesProofs.
```

### 연습문제: 별 1개, 표준, 특히 유용 (himpl\_frame\_l)
%%%
tag := "Himpl-lab151"
number := false
%%%

함축에 대한 프레임 성질을 증명하세요. 힌트: `hstar`의 정의를 펼치세요.

```coq (links := 48)
Lemma himpl_frame_l : ∀ H₂ H₁ H₁',
  H₁ ==> H₁' →
  (H₁ \* H₂) ==> (H₁' \* H₂).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

보조정리 `himpl_frame_l`에는 유용한 따름정리가 두 개 있으며, 이어서 소개합니다.

### 연습문제: 별 1개, 표준, 특히 유용 (himpl\_frame\_r)
%%%
tag := "Himpl-lab152"
number := false
%%%

`himpl_frame_l`의 대칭 버전인 `himpl_frame_r`을 증명하세요.

```coq (links := 49)
Lemma himpl_frame_r : ∀ H₁ H₂ H₂',
  H₂ ==> H₂' →
  (H₁ \* H₂) ==> (H₁ \* H₂').
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 1개, 표준, 특히 유용 (himpl\_frame\_lr)
%%%
tag := "Himpl-lab153"
number := false
%%%

함축에 대한 스타 연산자의 단조성은 다음과 같이 대칭적인 형태로도 진술할 수 있습니다. 이 결과를 증명하세요. 힌트: 함축의 추이성(`himpl_trans`)과 앞의 두 연습문제에서 얻은 비대칭적인 단조성 결과를 활용하세요.

```coq (links := 50)
Lemma himpl_frame_lr : ∀ H₁ H₁' H₂ H₂',
  H₁ ==> H₁' →
  H₂ ==> H₂' →
  (H₁ \* H₂) ==> (H₁' \* H₂').
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 51)
End EntailmentRulesProofs.
```

## 역사적 배경
%%%
tag := "Himpl-lab154"
number := false
%%%

```coq
(* 2026-08-24 10:09 *)
```

import VersoManual
import SFVerso
import SLF.Hprop.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Hprop: 힙 술어" =>
%%%
tag := "Hprop"
file := "Hprop"
number := false
%%%

```coq (links := 1)
Set Implicit Arguments.
From SLF Require Export LibSepReference.
Import ProgramSyntax.
```

# 첫 번째 훑어보기
%%%
tag := "Hprop-lab96"
file := "First-Pass"
number := false
%%%

앞의 두 장에서는 분리 논리를 사용해 프로그램을 명세하고 검증하는 방법을 보여 주었습니다. 이어지는 장들의 목적은 명세의 진술에 쓰이는 토큰(예를 들어 스타 연산자)에 형식적으로 의미를 부여하는 방법을 설명하고, 분리 삼중쌍(Separation Triple)이라는 개념을 형식적으로 정의하고, 분리 논리의 추론 규칙을 증명하는 것입니다. 이 규칙들은 앞의 두 장에서 사용한 "x-택틱"들이 활용하는 것들입니다.

이 장에서는 분리 논리의 핵심 힙 술어 연산자들의 형식적 정의를 제시합니다.

* `\[]`는 빈 힙 술어를 나타냅니다.

* `\[P]`는 순수 사실을 나타냅니다.

* `p` `~~>` `v`는 단일 힙(singleton heap)을 특징짓는 술어를 나타냅니다.

* `H₁` `\*` `H₂`는 분리 논리곱을 나타냅니다.

* `Q₁` `\*+` `H₂`는 사후 조건과 힙 술어 사이의 분리 논리곱을 나타냅니다.

* `\∃` `x,` `H`는 존재 양화사를 나타냅니다.

먼저 메모리 상태 또는 메모리 상태의 일부를 표현하는 데 쓰이는 타입 `heap`을 정의합니다.

분리 논리에서 명세는 "힙 술어", 즉 힙에 대한 술어로 표현되며, 그 타입은 `heap→Prop`입니다. 이 타입의 약칭으로 `hprop`을 정의합니다.

이 과정 전체에서 다음과 같은 관례를 따릅니다.

* `H`는 타입이 `hprop`인 힙 술어를 나타내며, 상태의 일부를 기술합니다.

* `Q`는 타입이 `val→hprop`인 사후 조건을 나타내며, 결과값과 상태의 일부를 함께 기술합니다.

## 메모리 상태의 기술
%%%
tag := "Hprop-lab97"
number := false
%%%

명령형 프로그램에 대해 추론하기 위해, 분리 논리는 메모리 상태를 기술하는 힙 술어에 의존합니다. 이름이 말해 주듯이 "힙 술어"는 힙, 즉 메모리 상태에 대한 술어입니다. `p` `~~>` `n`이나 `H₁` `\*` `H₂` 같은 힙 술어는 `heap` `→` `Prop` 타입을 가지는데, 여기서 타입 `heap`은 메모리 일부의 내용을 기술하는 데 쓰이는 유한 맵에 해당합니다. 이어서 `heap`과 힙 술어 타입의 형식적 정의를 제시합니다.

앞의 장들에서는 프로그램 값들을 아우르는 타입 `val`과 메모리 위치를 나타내는 타입 `loc`이 있다고 가정했습니다. 구체적인 정의는 나중에 {ref "Rules"}[Rules] 장에서 제공합니다. 지금 관심을 두는 것은 프로그램이 실행되는 동안 메모리의 내용을 기술하는 데 쓰이는 타입 `heap`의 정의입니다.

`heap`은 위치에서 값으로 가는 유한 맵입니다. 파일 `LibSepFmap.v`는 유한 맵의 독립적인 형식화를 제공합니다. `fmap` `A` `B` 타입의 객체는 `A` 타입의 키를 `B` 타입의 값에 바인딩하는 유한 맵을 표현합니다. 타입 `heap`은 `loc` 타입인 위치에서 `val` 타입인 프로그램 값으로 가는 맵으로 정의합니다. 내부적으로 `fmap` `A` `B`는 LF 권의 `Maps.v`에서처럼 `A` `→` `option` `B` 타입의 함수로 구현됩니다.

```coq (links := 2)
Definition heap : Type := fmap loc val.
```

파일 `LibSepReference`는 `LibSepFmap`의 약칭으로 모듈 이름 `Fmap`을 도입합니다. 유한 맵과 관련된 핵심 연산은 다음과 같습니다.

* `Fmap.empty`는 빈 상태를 나타냅니다.

* `Fmap.single` `p` `v`는 단일 상태, 즉 위치 `p`에 내용 `v`를 담은 셀 하나만으로 이루어진 상태를 나타냅니다.

* `Fmap.union` `h₁` `h₂`는 두 상태 `h₁`과 `h₂`의 합집합을 나타냅니다.

* `Fmap.disjoint` `h₁` `h₂`는 `h₁`과 `h₂`의 정의역이 서로소임을 단언합니다.

참고로 합집합 연산은 인자들의 정의역이 서로소일 때에만 교환 법칙이 성립합니다. 이 과정 전체에서 우리는 교환 법칙이 성립하는 서로소 합집합만을 다룹니다.

이제부터는 증명에 나오는 진술을 읽기 쉽게 하기 위해 힙 합집합에 대한 표기법 `h₁` `\u` `h₂`을 도입합니다.

```coq (links := 3)
Notation "h₁ \u h₂" := (Fmap.union h₁ h₂) (at level 37, right associativity).
```

## 힙 술어
%%%
tag := "Hprop-lab98"
number := false
%%%

분리 논리에서 상태는 `hprop` 타입의 "힙 술어"를 사용해 기술합니다.

```coq (links := 4)
Definition hprop := heap → Prop.
```

`H`는 힙 술어를 나타내는 변수로 씁니다.

```coq (links := 5)
Implicit Type H : hprop.
```

분리 논리의 본질적인 측면 하나는, 실제로 정의하고 사용하는 모든 힙 술어가 몇 가지 기본 조합자로 만들어진다는 점입니다. 다시 말해, 조합자 자체의 정의를 제외하면 사용자 정의 힙 술어를 상태에 대한 함수로 직접 정의하는 일은 결코 없습니다.

다음으로 가장 중요한 조합자들을 설명합니다. 이 조합자들은 앞의 두 장 전체에 걸쳐 두루 쓰였습니다.

보통 `\[]`로 적는 `hempty` 술어는 빈 힙을 특징짓습니다.

```coq (links := 6)
Definition hempty : hprop :=
  fun (h:heap) ⇒ (h = Fmap.empty).

Notation "\[]" := (hempty) (at level 0).
```

`\[P]`로 적는 순수 사실 술어는 빈 상태를 특징짓는 동시에 명제 `P`가 참임을 단언합니다.

```coq (links := 7)
Definition hpure (P:Prop) : hprop :=
  fun (h:heap) ⇒ (h = Fmap.empty) ∧ P.

Notation "\[ P ]" := (hpure P) (at level 0, format "\[ P ]").
```

`p` `~~>` `v`로 적는 단일 힙 술어는 위치 `p`에 값 `v`를 저장한, 할당된 셀 하나만 있는 상태를 특징짓습니다.

```coq (links := 8)
Definition hsingle (p:loc) (v:val) : hprop :=
  fun (h:heap) ⇒ (h = Fmap.single p v).

Notation "p '~~>' v" := (hsingle p v) (at level 32).
```

`H₁` `\*` `H₂`로 적는 "분리 논리곱"은 서로소인 두 부분으로 분해할 수 있는 상태, 즉 한 부분은 `H₁`을 만족하고 다른 부분은 `H₂`를 만족하는 상태를 특징짓습니다.

```coq (links := 9)
Definition hstar (H₁ H₂ : hprop) : hprop :=
  fun (h:heap) ⇒ ∃ h₁ h₂, H₁ h₁
                             ∧ H₂ h₂
                             ∧ Fmap.disjoint h₁ h₂
                             ∧ h = h₁ \u h₂.

Notation "H₁ '\*' H₂" := (hstar H₁ H₂) (at level 41, right associativity).
```

`\∃` `x,` `H`로 적는 힙 술어용 존재 양화사는 어떤 `x`에 대해 `H`를 만족하는 힙을 특징짓습니다. 변수 `x`는 임의의 어떤 `A`에 대해 타입 `A`를 가집니다.

표기법 `\∃` `x,` `H`는 `hexists` `(fun` `x` `⇒` `H)`를 뜻합니다. 일반화된 표기법 `\∃` `x₁` `...` `xn,` `H`도 쓸 수 있습니다.

`hexists`의 정의는 조금 기술적이며, 지금 단계에서 완전히 익혀 둘 필요는 없습니다. 이 장의 끝부분에서 추가 설명을 제공합니다.

```coq (links := 10)
Definition hexists (A:Type) (J:A→hprop) : hprop :=
  fun (h:heap) ⇒ ∃ x, J x h.

Notation "'\exists' x₁ .. xn , H" :=
  (hexists (fun x₁ ⇒ .. (hexists (fun xn ⇒ H)) ..))
  (at level 39, x₁ binder, H at level 50, right associativity,
   format "'[' '\exists' '/ '  x₁  ..  xn , '/ '  H ']'").
```

`hprop`에서 전칭 양화도 가능하지만, 이는 분리 논리의 더 고급 기능에서만 쓸모가 있습니다. 그 소개는 {ref "Wand"}[Wand] 장으로 미룹니다.

위의 모든 정의는 적절한 도입 보조정리와 제거 보조정리를 확립한 뒤 결국 `Opaque`로 만들어지며, 그러면 이를테면 `unfold` `hstar`를 더는 실행할 수 없게 됩니다. 불투명성은 증명이 정의의 세부 사항에 의존하지 않도록 보장하는 데 필수적입니다.

## 힙 술어의 외연성
%%%
tag := "Hprop-lab99"
number := false
%%%

분리 논리로 작업할 때는 힙 술어 사이의 등식을 진술할 수 있으면 대단히 편리합니다. 예를 들어 스타 연산자의 결합 법칙을 다음과 같이 등식의 형태로 확립하고 싶습니다.

```coq (links := 11)
Parameter hstar_assoc_statement : ∀ H₁ H₂ H₃,
  ((H₁ \* H₂) \* H₃) = (H₁ \* (H₂ \* H₃)).
```

`H₁`과 `H₂`가 타입 `hprop`, 즉 `heap→Prop`을 가질 때 `H₁` `=` `H₂` 꼴의 목표는 어떻게 증명할 수 있을까요? 직관적으로 `H`와 `H'`은 정확히 같은 힙들의 집합을 특징지을 때 그리고 그때에만, 즉 `∀` `(h:heap),` `H₁` `h` `↔` `H₂` `h`일 때 그리고 그때에만 같습니다.

외연성의 특수한 형태인 이 추론 원리는 Rocq에서 기본으로 제공되지 않습니다. 하지만 "술어 외연성(predicate extensionality)"이라는 표준 공리로 Rocq의 논리를 확장하면 이 원리를 안전하게 가정할 수 있습니다.

```coq (links := 12)
Axiom predicate_extensionality : ∀ (A:Type) (P Q:A→Prop),
  (∀ x, P x ↔ Q x) →
  P = Q.
```

위의 `P`와 `Q`를 타입 `hprop`으로 특수화하면 원하던 외연성 원리를 정확히 얻습니다.

```coq (links := 13)
Lemma hprop_eq : ∀ (H₁ H₂:hprop),
  (∀ (h:heap), H₁ h ↔ H₂ h) →
  H₁ = H₂.
Proof using. apply predicate_extensionality. Qed.
```

외연성 공리에 대한 더 자세한 정보는 이 장의 끝부분에서 찾을 수 있습니다.

## 연산자의 기본 성질
%%%
tag := "Hprop-lab100"
number := false
%%%

외연성을 활용하면 분리 논리 연산자의 다음 성질들을 확립할 수 있습니다(이 성질들은 이 장의 뒷부분에서 증명합니다).

(1) 스타 연산자는 결합 법칙을 만족합니다.

```coq (links := 14)
Parameter hstar_assoc : ∀ H₁ H₂ H₃,
  (H₁ \* H₂) \* H₃ = H₁ \* (H₂ \* H₃).
```

(2) 스타 연산자는 교환 법칙을 만족합니다.

```coq (links := 15)
Parameter hstar_comm : ∀ H₁ H₂,
   H₁ \* H₂ = H₂ \* H₁.
```

(3) 빈 힙 술어는 스타에 대한 항등원입니다.

스타는 교환 법칙을 만족하므로, `hempty`가 `hstar`의 왼쪽 항등원이라고 진술하는 것과 오른쪽 항등원이라고 진술하는 것은 동치입니다. 여기서는 임의로 왼쪽 항등원 성질을 진술하기로 합니다.

```coq (links := 16)
Parameter hstar_hempty_l : ∀ H,
  \[] \* H = H.
```

(4) 존재 양화사는 스타 바깥으로 "끄집어낼" 수 있습니다. 즉 `(\∃` `x,` `J` `x)` `\*` `H`는 `\∃` `x,` `(J` `x` `\*` `H)`와 동치입니다.

```coq (links := 17)
Parameter hstar_hexists : ∀ A (J:A→hprop) H,
  (\∃ x, J x) \* H = \∃ x, (J x \* H).
```

(5) 순수 사실은 스타 바깥으로 끄집어낼 수 있습니다.

```coq (links := 18)
Parameter hstar_hpure_l : ∀ P H h,
  (\[P] \* H) h = (P ∧ H h).
```

## 사후 조건: 타입, 구문, 외연성
%%%
tag := "Hprop-lab101"
number := false
%%%

명세는 `triple` `t` `H` `Q` 꼴을 띱니다. 여기서 `t`는 항이고, `H`는 타입이 `hprop`인 사전 조건이며, `Q`는 사후 조건입니다.

예를 들어 OCaml에서 `!p`로 적는, 위치 `p`에서의 읽기는 `triple` `<{` `!p` `}>` `(p` `~~>` `v)` `(fun` `r` `⇒` `(p` `~~>` `v)` `\*` `\[r` `=` `v])`로 명세됩니다.

일반적으로 사후 조건은 타입 `val` `→` `hprop`을 가지며, 이는 `val` `→` `heap` `→` `Prop`과 같습니다. 그래서 사후 조건은 출력 값과 출력 상태 양쪽의 성질을 담아냅니다.

```coq (links := 19)
Implicit Type Q : val → hprop.
```

흔히 쓰는 연산 하나는 사후 조건에 다른 상태 조각에 대한 기술을 덧붙이는 것입니다. 이 연산은 `Q` `\*+` `H`로 적는데, 이는 `fun` `x` `⇒` `(Q` `x` `\*` `H)`를 위한 편리한 표기법일 뿐입니다. 이 연산자는 특히 다음 장에서 프레임 규칙을 진술할 때 사용합니다.

```coq (links := 20)
Notation "Q \*+ H" := (fun x ⇒ hstar (Q x) H) (at level 40).
```

직관적으로, 두 사후 조건 `Q₁`과 `Q₂`가 같음을 증명하려면 임의의 값 `v`에 대해 힙 술어 `Q₁` `v`와 `Q₂` `v`가 같음을 보이면 충분합니다.

여기서도 필요한 외연성 성질은 Rocq에 내장되어 있지 않습니다. "함수 외연성"이라는 또 다른 공리가 필요합니다.

```coq (links := 21)
Axiom functional_extensionality : ∀ A B (f g:A→B),
  (∀ x, f x = g x) →
  f = g.
```

사후 조건에 대해 원하던 동등성 성질은 이 공리에서 곧바로 따라 나옵니다.

```coq (links := 22)
Lemma qprop_eq : ∀ (Q₁ Q₂:val→hprop),
  (∀ (v:val), Q₁ v = Q₂ v) →
  Q₁ = Q₂.
Proof using. apply functional_extensionality. Qed.
```

## 기본 연산자의 도입 보조정리와 역전 보조정리
%%%
tag := "Hprop-lab102"
number := false
%%%

이 절에서는 힙 술어 정의의 성질을 담아낸 보조정리들을 모아 제시합니다. 여기에는 `H` `h` 꼴의 목표를 증명하기 위한 "도입 보조정리"와, `H` `h` 꼴의 가설에서 정보를 추출하기 위한 "역전 보조정리"가 포함됩니다. 이 보조정리들은 다음 장들에서 추론 규칙을 확립할 때 두루 활용됩니다.

```coq (links := 23)
Implicit Types P : Prop.
Implicit Types v : val.
```

도입 보조정리들은 힙 술어 `H`의 여러 형태에 대해 `H` `h` 꼴의 목표를 증명하는 방법을 보여 줍니다.

```coq (links := 24)
Lemma hempty_intro :
  \[] Fmap.empty.
Proof using.
```

"head normal form(머리 정규형)"을 뜻하는 택틱 `hnf`는 머리에 있는 상수들을 펼칩니다.

```coq (links := 25)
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
```

역전 보조정리들은 힙 술어 `H`의 여러 형태에 대해 `H` `h` 꼴의 가설에서 정보를 추출하는 방법을 보여 줍니다.

```coq (links := 26)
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
```

## 기본 성질의 증명
%%%
tag := "Hprop-lab103"
number := false
%%%

분리 논리 연산자의 기본 성질들은 이 장의 앞부분에서 진술했습니다. 이 절에서는 그 증명을 제시합니다. 이름 충돌을 피하기 위해 새 진술들을 모듈로 감쌉니다.

```coq (links := 27)
Module HpropProofs.
```

### 존재 양화사의 추출
%%%
tag := "Hprop-lab104"
number := false
%%%

`(\∃` `x,` `J` `x)` `\*` `H`가 `\∃` `x,` `(J` `x` `\*` `H)`와 동치임을 증명해 봅시다.

다소 헷갈리게도 Rocq는 괄호를 하나도 표시하지 않는다는 점에 유의하세요. 증명을 더 쉽게 따라가려면 `Set` `Printing` `Parentheses`를 사용하는 것도 좋습니다.

```coq (links := 28)
Lemma hstar_hexists : ∀ A (J:A→hprop) H,
  (\∃ x, J x) \* H = \∃ x, (J x \* H).
Proof using.
```

먼저 `hprop_eq`나 `himpl_antisym`을 사용해 외연성을 활용합니다.

```coq (links := 29)
  intros. apply hprop_eq. split.
```

그런 다음 `==>`, `hexists`, `hstar`의 정의를 드러냅니다.

```coq
  { intros (h₁&h₂&M₁&M₂&D&U). destruct M₁ as (x&M₁). ∃* x h₁ h₂. }
  { intros (x&M). destruct M as (h₁&h₂&M₁&M₂&D&U). ∃ h₁ h₂.
    splits¬. ∃* x. }
Qed.
```

### 분리 논리곱의 항등원
%%%
tag := "Hprop-lab105"
number := false
%%%

#### 연습문제: 별 3개, 표준, 특히 유용 (hstar\_hempty\_l)
%%%
tag := "Hprop-lab106"
number := false
%%%

빈 힙 술어가 스타에 대한 항등원임을 증명하세요. 빈 맵과의 합집합이 항등 연산이라는 사실을 활용해야 하는데, 이 사실은 보조정리 `Fmap.union_empty_l`에 담겨 있습니다.

```coq
Check Fmap.union_empty_l : ∀ h,
  Fmap.empty \u h = h.
```

```coq (links := 30)
Lemma hstar_hempty_l : ∀ H,
  \[] \* H = H.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

### 분리 논리곱의 교환 법칙
%%%
tag := "Hprop-lab107"
number := false
%%%

다음으로 스타 연산자의 교환 법칙, 즉 `H₁` `\*` `H₂`가 `H₂` `\*` `H₁`과 동치임을 증명하려고 합니다. 대칭성 덕분에 한 방향의 함축, 예를 들어 `H₁` `\*` `H₂` `==>` `H₂` `\*` `H₁`만 증명하면 충분합니다. 힙 술어에 대한 임의의 이항 연산자에 관한 대칭성 논증은 아래에 보인 보조정리 `hprop_op_comm`에 담겨 있습니다.

```coq (links := 31)
Lemma hprop_op_comm : ∀ (op:hprop→hprop→hprop),
  (∀ H₁ H₂ h, op H₁ H₂ h → op H₂ H₁ h) →
  (∀ H₁ H₂, op H₁ H₂ = op H₂ H₁).
Proof using. introv M. intros. apply hprop_eq. split; apply M. Qed.
```

스타의 교환 법칙을 증명하려면, 정의역이 서로소인 두 유한 맵의 합집합은 교환 법칙을 만족한다는 사실을 활용해야 합니다. 이 사실은 유한 맵 라이브러리에서 오는 보조정리에 담겨 있습니다.

```coq
Check Fmap.union_comm_of_disjoint : ∀ h₁ h₂,
  Fmap.disjoint h₁ h₂ →
  h₁ \u h₂ = h₂ \u h₁.
```

그러면 교환 법칙 결과는 다음과 같이 증명됩니다.

```coq (links := 32)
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
```

### 분리 논리곱의 결합 법칙
%%%
tag := "Hprop-lab108"
number := false
%%%

스타의 결합 법칙은 유도하기가 조금 더 번거롭습니다. 유한 맵에서 합집합의 결합 법칙을 활용해야 하고, 또 어떤 맵과 두 맵의 합집합 결과 사이의 서로소성에 관한 보조정리들도 활용해야 합니다.

```coq
Check Fmap.union_assoc : ∀ h₁ h₂ h₃,
  (h₁ \u h₂) \u h₃ = h₁ \u (h₂ \u h₃).

Check Fmap.disjoint_union_eq_l : ∀ h₁ h₂ h₃,
    Fmap.disjoint (h₂ \u h₃) h₁
  = (Fmap.disjoint h₁ h₂ ∧ Fmap.disjoint h₁ h₃).

Check Fmap.disjoint_union_eq_r : ∀ h₁ h₂ h₃,
   Fmap.disjoint h₁ (h₂ \u h₃)
 = (Fmap.disjoint h₁ h₂ ∧ Fmap.disjoint h₁ h₃).
```

#### 연습문제: 별 1개, 표준, 선택 (hstar\_assoc)
%%%
tag := "Hprop-lab109"
number := false
%%%

스타 연산자의 결합 법칙 증명에서 오른쪽에서 왼쪽 방향 부분을 완성하세요.

```coq (links := 33)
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
```

`hempty`가 오른쪽 항등원임을 보이는 보조정리는 `hempty`가 왼쪽 항등원이라는 사실과 교환 법칙으로부터 유도할 수 있습니다.

```coq (links := 34)
Lemma hstar_hempty_r : ∀ H,
  H \* \[] = H.
Proof using.
  intros. rewrite hstar_comm. rewrite hstar_hempty_l. auto.
Qed.
```

#### 연습문제: 별 1개, 표준, 특히 유용 (hstar\_comm\_assoc)
%%%
tag := "Hprop-lab110"
number := false
%%%

교환 법칙과 결합 법칙 결과를 하나로 합친 결과가 있는데, 증명에서 이를 활용하면 편리할 때가 있습니다.

```coq (links := 35)
Lemma hstar_comm_assoc : ∀ H₁ H₂ H₃,
  H₁ \* H₂ \* H₃ = H₂ \* H₁ \* H₃.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

### 분리 논리곱에서 순수 사실 추출하기
%%%
tag := "Hprop-lab111"
number := false
%%%

아래에 진술한 보조정리 `hstar_hpure_l`은 단언에서 순수 사실을 추출하는 방법을 설명합니다. 이 보조정리는 명제 `(\[P]` `\*` `H)` `h`가 `P` `∧` `H` `h`와 동치임을 단언합니다. 이 보조정리 역시 이후 장들의 증명에서 두루 쓰입니다.

#### 연습문제: 별 4개, 표준, 특히 유용 (hstar\_hpure\_l)
%%%
tag := "Hprop-lab112"
number := false
%%%

힙 `h`가 `\[P]` `\*` `H`를 만족하는 것은 `P`가 참이고 `h`가 `H`를 만족할 때 그리고 그때에만 성립함을 증명하세요. 이 증명에는 `LibSepFmap.v`에 있는 유한 맵에 관한 보조정리 두 개가 필요합니다.

```coq
Check Fmap.union_empty_l : ∀ h,
  Fmap.empty \u h = h.
Check Fmap.disjoint_empty_l : ∀ h,
  Fmap.disjoint Fmap.empty h.
```

`auto`가 `Fmap.disjoint_empty_l`을 자동으로 적용할 수 있다는 점에 유의하세요.

힌트: `propositional_extensionality`를 적용하는 것으로 증명을 시작하세요.

```coq (links := 36)
Lemma hstar_hpure_l : ∀ P H h,
  (\[P] \* H) h = (P ∧ H h).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 37)
End HpropProofs.
```

# 더 자세히
%%%
tag := "Hprop-lab113"
file := "More-Details"
number := false
%%%

## 힙 술어의 다른 정의
%%%
tag := "Hprop-lab114"
number := false
%%%

여기서 잠시 멈추고, 기본 힙 술어들에 대한 몇 가지 다른 정의, 그러나 동치인 정의를 살펴봅시다. 이런 동치 관계는 `H₁` `=` `H₂` 꼴의 등식으로 적습니다. 보조정리 `hprop_eq`를 쓰면 술어 외연성을 이용해 이런 등식을 유도할 수 있음을 떠올려 봅시다.

빈 힙 술어 `\[]`는 순수 사실 술어 `\[True]`와 동치입니다.

```coq (links := 38)
Lemma hempty_eq_hpure_true :
  \[] = \[True].
Proof using.
  unfold hempty, hpure. apply hprop_eq. intros h. iff Hh.
  { auto. }
  { destruct Hh. auto. }
Qed.
```

따라서 `hempty`는 `hpure`를 써서 `hpure` `True`, 즉 `\[True]`로 정의할 수도 있습니다.

```coq (links := 39)
Definition hempty' : hprop :=
  \[True].
```

순수 사실 술어 `[\P]`는 빈 힙에서 `P`의 증명에 대해 존재 양화한 것, 즉 힙 술어 `\∃` `(p:P),` `\[]`와 동치입니다.

```coq (links := 40)
Lemma hpure_eq_hexists_proof : ∀ P,
  \[P] = (\∃ (p:P), \[]).
Proof using.
  unfold hempty, hpure, hexists. intros P.
  apply hprop_eq. intros h. iff Hh.
  { destruct Hh as (E&p). ∃ p. auto. }
  { destruct Hh as (p&E). auto. }
Qed.
```

따라서 `hpure`는 `hexists`와 `hempty`를 써서 `hexists` `(fun` `(p:P)` `⇒` `hempty)`, 다른 말로 `\∃` `(p:P),` `\[]`로 정의할 수도 있습니다. 실제로 이 과정의 나머지 부분에서는 `hpure`를 이렇게 정의합니다.

```coq (links := 41)
Definition hpure' (P:Prop) : hprop :=
  \∃ (p:P), \[].
```

조합자의 개수를 최소화하는 것은 우아함을 위해서도, 증명에 드는 노력을 줄이기 위해서도 유용합니다. `hexists` 없이는 해 나갈 수 없으므로, `hpure`와 `hempty` 중 어느 쪽을 기본으로 삼고 다른 쪽을 유도된 것으로 볼지를 선택해야 합니다. 술어 `hempty`가 더 단순하고 더 근본적인 것으로 보입니다. 그래서 이후 장들에서는 위에 보인 `hpure'`의 정의처럼 `hpure`를 `hexists`와 `hempty`를 써서 정의합니다. 다시 말해 다음 정의를 가정합니다.

```coq
Definition hpure (P:Prop) : hprop :=
  \∃ (p:P), \[].
```

# 선택 학습 자료
%%%
tag := "Hprop-lab115"
file := "Optional-Material"
number := false
%%%

## 존재 양화사의 정의 더 알아보기
%%%
tag := "Hprop-lab116"
number := false
%%%

힙 술어 `\∃` `(n:int),` `p` `~~>` `(val_int` `n)`는 "어떤"(명시되지 않은) 정수 `n`에 대해, 주소 `p`에 정수 값 `n`을 저장한 메모리 셀 하나만 담고 있는 상태를 특징짓습니다.

```coq
Parameter (p:loc).
Check (\∃ (n:int), p ~~> (val_int n)) : hprop.
```

`hprop`에 작용하는 `\∃`의 타입은 `Prop`에 작용하는 `∃`의 타입과 매우 비슷합니다. 핵심적인 차이는 `\∃`에 대한 증인은 현재 힙에 의존할 수 있지만 `∃`에 대한 증인은 그럴 수 없다는 점입니다.

표기법 `∃` `x,` `P`는 `ex` `(fun` `x` `⇒` `P)`를 뜻하며, 여기서 `ex`는 다음 타입을 가집니다.

```coq
Check ex : ∀ A : Type, (A → Prop) → Prop.
```

마찬가지로 `\∃` `x,` `H`는 `hexists` `(fun` `x` `⇒` `H)`를 뜻하며, 여기서 `hexists`는 다음 타입을 가집니다.

```coq
Check hexists : ∀ A : Type, (A → hprop) → hprop.
```

`\∃`의 표기법은 `∃`의 표기법을 그대로 가져와 고친 것입니다. `∃`의 표기법은 임의 개수의 변수에 대한 양화를 지원하며, `Corelib.Init.Logic`에 다음과 같이 정의되어 있습니다.

```coq
Notation "'exists' x₁ .. xn , p" := (ex (fun x₁ ⇒ .. (ex (fun xn ⇒ p)) ..))
  (at level 200, x₁ binder, right associativity,
   format "'[' 'exists' '/ ' x₁ .. xn , '/ ' p ']'").

Notation "'\exists' x₁ .. xn , H" :=
  (hexists (fun x₁ ⇒ .. (hexists (fun xn ⇒ H)) ..))
  (at level 39, x₁ binder, right associativity, H at level 50,
  format "'[' '\exists' '/ '  x₁  ..  xn , '/ '  H ']'").
```

## 외연성 공리의 공식화
%%%
tag := "Hprop-lab117"
number := false
%%%

```coq (links := 42)
Module Extensionality.
```

함축의 외연성을 확립하기 위해 우리는 술어 외연성 공리를 사용했습니다. 사실 이 공리는 "함수 외연성" 공리와 "명제 외연성"이라는 또 다른 공리를 결합해 유도할 수 있습니다. "명제 외연성" 공리는 논리적으로 동치인 두 명제, 즉 서로가 서로를 함의하는 두 명제는 같다고 볼 수 있다고 단언합니다.

```coq (links := 43)
Axiom propositional_extensionality : ∀ (P Q:Prop),
  (P ↔ Q) →
  P = Q.
```

앞에서 보았듯이 "함수 외연성" 공리는 두 함수가 모든 인자에 대해 같은 결과를 내면 두 함수가 같다고 단언합니다.

```coq (links := 44)
Axiom functional_extensionality : ∀ A B (f g:A→B),
  (∀ x, f x = g x) →
  f = g.
```

### 연습문제: 별 1개, 표준, 특히 유용 (predicate\_extensionality\_derived)
%%%
tag := "Hprop-lab118"
number := false
%%%

`propositional_extensionality`와 `functional_extensionality`를 사용해 `predicate_extensionality`를 유도하세요.

```coq (links := 45)
Lemma predicate_extensionality_derived : ∀ A (P Q:A→Prop),
  (∀ x, P x ↔ Q x) →
  P = Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 46)
End Extensionality.
```

## 역사적 배경
%%%
tag := "Hprop-lab119"
number := false
%%%

이 장에서는 분리 논리 연산자들, 특히 "분리 논리곱" 연산자를 Rocq 술어로 정의했습니다. 이런 형식화 방식을 "얕은 임베딩(shallow embedding)"이라고 부릅니다. 이 방식은 분리 논리를 처음으로 기계화한 형식화들, 즉 {anchorRef "Bib-Yu_2c_-Hamid_2c__and_Shao_2003"}[\[Yu, Hamid, and Shao 2003\]]의 Rocq 형식화와 {anchorRef "Bib-Weber-2004"}[\[Weber 2004\]]의 Isabelle/HOL 형식화에 쓰였습니다. 이 두 형식화는 분리 논리가 발명된 직후, 호어 논리를 기계화하는 데 익숙하던 연구자들이 분리 논리곱으로 작업하는 것의 잠재적 이점을 알아보고 수행한 것입니다.

```coq
(* 2026-08-24 10:09 *)
```

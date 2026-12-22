import VersoManual
import SFVerso
import SLF.Wand.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Wand: 마법 지팡이와 그 밖의 연산자" =>
%%%
tag := "Wand"
file := "Wand"
number := false
%%%

```coq (links := 1)
Set Implicit Arguments.
From SLF Require Import LibSepReference.
From SLF Require Repr.
Close Scope trm_scope.

Implicit Types h : heap.
Implicit Types P : Prop.
Implicit Types H : hprop.
Implicit Types Q : val→hprop.
```

# 첫 번째 훑어보기
%%%
tag := "Wand-lab240"
file := "First-Pass"
number := false
%%%

이 장에서는 분리 논리의 연산자 몇 가지를 추가로 소개합니다.

* `hor` `H₁` `H₂`로 쓰는 논리합,

* `hand` `H₁` `H₂`로 쓰는 비분리 논리곱(non-separating conjunction),

* 이름은 `hforall`이고 `\∀` `x,` `H`로 쓰는 "forall",

* 이름은 `hwand`이고 `H₁` `\−∗` `H₂`로 쓰는 "마법 지팡이(magic wand)",

* 이름은 `qwand`이고 `Q₁` `\−−∗` `Q₂`로 쓰는 "사후 조건용 마법 지팡이".

마법 지팡이 연산자는 여러 용도로 쓰입니다.

* 프레임 성질과 귀결 성질을 활용하는 더 실용적인 규칙인 "분기 프레임 규칙(ramified frame rule)"을 정식화하는 데 핵심적인 역할을 합니다.

* {ref "WPgen"}[WPgen] 장에서 최약 사전 조건 생성기를 정의할 때 쓰입니다.

* 특정 자료 구조의 명세를 진술할 때 유용할 수 있습니다.

이 장은 다음과 같이 구성되어 있습니다.

* `hand`, `hor`, `hforall`의 정의와 성질,

* 마법 지팡이 연산자의 정의와 성질,

* 마법 지팡이를 사후 조건으로 일반화하기,

* 마법 지팡이를 다룰 수 있도록 `xsimpl` 택틱 확장하기,

* 분기 프레임 규칙의 진술과 이점.

"선택 사항" 부분에서는 마법 지팡이의 서로 동치인 여러 정의를 소개합니다.

## `hforall` 연산자의 정의
%%%
tag := "Wand-lab241"
number := false
%%%

```coq (links := 2)
Module Hforall.
```

힙 술어 `\∀` `x,` `H`는 `x`의 가능한 모든 값에 대해 `H`를 만족하는 힙 `h`에 대해 성립합니다. 처음에는 이런 전칭 양화가 도대체 어디에 쓰일지 의아할 수 있지만, 이 장에서 여러 예를 보게 될 것입니다. 특히 비분리 논리곱(`hand`)과 사후 조건에 대한 마법 지팡이(`qwand`)를 이것으로 인코딩합니다.

술어 `\∀` `x,` `H`는 `hforall` `(fun` `x` `⇒` `H)`를 나타내며, 여기서 `hforall`의 정의는 `hexists`와 같은 패턴을 따릅니다.

```coq (links := 3)
Definition hforall (A : Type) (J : A → hprop) : hprop :=
  fun h ⇒ ∀ x, J x h.

Notation "'\forall' x₁ .. xn , H" :=
  (hforall (fun x₁ ⇒ .. (hforall (fun xn ⇒ H)) ..))
  (at level 39, x₁ binder, H at level 50, right associativity,
   format "'[' '\forall' '/ '  x₁  ..  xn , '/ '  H ']'").
```

이 장의 나머지 내용을 따라가려면 `hforall`의 도입 규칙과 제거 규칙만 염두에 두면 충분합니다.

```coq (links := 4)
Lemma hforall_intro : ∀ A (J:A→hprop) h,
  (∀ x, J x h) →
  (hforall J) h.
Proof using. introv M. applys* M. Qed.

Lemma hforall_inv : ∀ A (J:A→hprop) h,
  (hforall J) h →
  ∀ x, J x h.
Proof using. introv M. applys* M. Qed.
```

함축에서 `\∀`에 대한 도입 규칙은 아래와 같습니다. 어떤 힙이 `\∀` `x,` `J` `x`를 만족함을 증명하려면, 모든 `x`에 대해 이 힙이 `J` `x`를 만족함을 보여야 합니다.

```coq (links := 5)
Lemma himpl_hforall_r : ∀ A (J:A→hprop) H,
  (∀ x, H ==> J x) →
  H ==> (\∀ x, J x).
Proof using. introv M. intros h K x. apply¬M. Qed.
```

함축에서 `\∀`에 대한 제거 규칙은 아래와 같습니다. 어떤 힙이 `\∀` `x,` `J` `x`를 만족한다고 가정하면, 원하는 어떤 값 `v`에 대해서든 같은 힙이 `J` `v`를 만족한다고 유도할 수 있습니다.

```coq (links := 6)
Lemma hforall_specialize : ∀ A (v:A) (J:A→hprop),
  (\∀ x, J x) ==> (J v).
Proof using. intros. intros h K. apply* K. Qed.
```

보조정리 `hforall_specialize`는 다음과 같이 동치인 형태로 정식화할 수도 있는데, 어떤 경우에는 이 형태가 적용하기 더 쉽습니다.

```coq (links := 7)
Lemma himpl_hforall_l : ∀ A (v:A) (J:A→hprop) H,
  J v ==> H →
  (\∀ x, J x) ==> H.
Proof using. introv M. applys himpl_trans_r M. applys hforall_specialize. Qed.
```

삼중쌍의 사전 조건에 나타나는 전칭 양화사는 함축의 좌변에 나타나는 전칭 양화사처럼 특수화할 수 있습니다.

```coq (links := 8)
Lemma triple_hforall : ∀ A (v:A) t (J:A→hprop) Q,
  triple t (J v) Q →
  triple t (\∀ x, J x) Q.
Proof.
  introv M. applys triple_conseq M.
  { applys hforall_specialize. }
  { applys qimpl_refl. }
Qed.

End Hforall.
```

## `hor` 연산자의 정의
%%%
tag := "Wand-lab242"
number := false
%%%

```coq (links := 9)
Module Hor.
```

힙 술어 `hor` `H₁` `H₂`는 `H₁`을 만족하거나 `H₂`를 만족하는(혹은 둘 다 만족하는) 힙을 기술합니다. 다시 말해, 힙 술어 `hor` `H₁` `H₂`는 논리합 연산자 `P₁` `∨` `P₂`를 `Prop`에서 `hprop`으로 끌어올린 것입니다.

논리합 연산자는 Rocq의 조건 구문이나 패턴 매칭으로 인코딩할 수 있기 때문에 실제로 아주 요긴해 보이지는 않습니다. 그럼에도 편리하게 쓰이는 상황이 있습니다.

힙 논리합 술어는 힙에 대한 함수로 직접 정의할 수도 있으며, 이를 `hor'`로 적습니다.

```coq (links := 10)
Definition hor' (H₁ H₂ : hprop) : hprop :=
  fun h ⇒ H₁ h ∨ H₂ h.
```

다른 정의 방법은 `\∃` 양화사를 활용합니다. 아래에 보인 이 정의는 다음과 같이 읽습니다. "어떤 불리언 값 `b`가 존재하여, `b`가 참이면 `H₁`이 성립하고, `b`가 거짓이면 `H₂`가 성립한다."

이 정의의 이점은 힙을 명시적으로 다루지 않고도 그 성질을 증명할 수 있다는 것입니다.

```coq (links := 11)
Definition hor (H₁ H₂ : hprop) : hprop :=
  \∃ (b:bool), if b then H₁ else H₂.
```

### 연습문제: 별 3개, 표준, 선택 (hor\_eq\_hor')
%%%
tag := "Wand-lab243"
number := false
%%%

정의 `hor`와 `hor'`가 동치임을 증명하세요.

```coq (links := 12)
Lemma hor_eq_hor' :
  hor = hor'.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

`hor`의 두 도입 규칙은, `H₁`이 성립하면 `hor` `H₁` `H₂`가 성립하고, 대칭적으로 `H₂`가 성립하면 `hor` `H₁` `H₂`가 성립한다고 말합니다.

```coq (links := 13)
Lemma himpl_hor_r_l : ∀ H₁ H₂,
  H₁ ==> hor H₁ H₂.
Proof using. intros. unfolds hor. ∃* true. Qed.

Lemma himpl_hor_r_r : ∀ H₁ H₂,
  H₂ ==> hor H₁ H₂.
Proof using. intros. unfolds hor. ∃* false. Qed.
```

실제로는 이 규칙들을 추이성 단계와 결합하면 활용하기가 더 쉽습니다.

```coq (links := 14)
Lemma himpl_hor_r_l_trans : ∀ H₁ H₂ H₃,
  H₃ ==> H₁ →
  H₃ ==> hor H₁ H₂.
Proof using. introv W. applys himpl_trans W. applys himpl_hor_r_l. Qed.

Lemma himpl_hor_r_r_trans : ∀ H₁ H₂ H₃,
  H₃ ==> H₂ →
  H₃ ==> hor H₁ H₂.
Proof using. introv W. applys himpl_trans W. applys himpl_hor_r_r. Qed.
```

제거 규칙은, `hor` `H₁` `H₂`가 성립하면 성립하는 것이 `H₁`인지 `H₂`인지에 대해 경우 분석을 할 수 있다고 말합니다. 구체적으로, `hor` `H₁` `H₂`가 힙 술어 `H₃`를 함축함을 보이려면 `H₁`이 `H₃`를 함축한다는 것과 `H₂`가 `H₃`를 함축한다는 것을 모두 보여야 합니다.

```coq (links := 15)
Lemma himpl_hor_l : ∀ H₁ H₂ H₃,
  H₁ ==> H₃ →
  H₂ ==> H₃ →
  hor H₁ H₂ ==> H₃.
Proof using.
  introv M₁ M₂. unfolds hor. applys himpl_hexists_l. intros b. case_if*.
Qed.
```

연산자 `hor`는 교환 법칙을 만족합니다. 이 성질을 증명할 때는 불리언 조건을 부정하여 조건문의 두 분기를 맞바꾸는 다음 보조정리 `if_neg`를 활용하면 유용합니다.

```coq (links := 16)
Lemma if_neg : ∀ (b:bool) A (X Y:A),
  (if b then X else Y) = (if neg b then Y else X).
Proof using. intros. case_if*. Qed.
```

### 연습문제: 별 2개, 표준, 특히 유용 (hor\_comm)
%%%
tag := "Wand-lab244"
number := false
%%%

`hor`가 대칭적인 연산자임을 증명하세요. 힌트: ({ref "Himpl"}[Himpl] 장의) `hprop_op_comm`과 `if_neg`를 활용하세요.

```coq (links := 17)
Lemma hor_comm : ∀ H₁ H₂,
  hor H₁ H₂ = hor H₂ H₁.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 18)
Module HorExample.
Import Repr.
Implicit Types q : loc.
```

### 연습문제: 별 4개, 표준, 특히 유용 (hor\_comm)
%%%
tag := "Wand-lab245"
number := false
%%%

{ref "Repr"}[Repr] 장에서 소개한 표현 술어 `MList`를 아래와 같이 술어 `hor`를 사용해 동치로 특성화할 수 있음을 증명하세요. 힌트: 이 동치를 증명할 때 귀납법에 의한 증명을 시도하지 말고, `MList`를 펼치려고 하지도 마세요. 대신 등식 `MList_nil`과 `MList_cons`를 이용해 작업하세요. 증명은 `himpl_antisym`을 적용하고 `L`에 대해 `destruct`를 호출하는 것으로 시작하면 좋을 것입니다.

```coq (links := 19)
Lemma MList_using_hor : ∀ L p,
  MList L p =
     hor (\[L = nil ∧ p = null])
         (\∃ x q L', \[L = x::L']
                       \* (p ~~~>`{ head := x; tail := q})
                       \* (MList L' q)).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 20)
End HorExample.
End Hor.
```

## `hand` 연산자의 정의
%%%
tag := "Wand-lab246"
number := false
%%%

```coq (links := 21)
Module Hand.
Import Hforall Hor.
```

힙 술어 `hand` `H₁` `H₂`는 `H₁`을 만족하면서 동시에 `H₂`도 만족하는 하나의 힙을 기술합니다. 다시 말해, 힙 술어 `hand` `H₁` `H₂`는 논리합 연산자 `P₁` `∧` `P₂`를 `Prop`에서 `hprop`으로 끌어올린 것입니다. 힙 술어 `hand`는 힙에 대한 함수로 직접 정의할 수도 있습니다.

```coq (links := 22)
Definition hand' (H₁ H₂ : hprop) : hprop :=
  fun h ⇒ H₁ h ∧ H₂ h.
```

다른 정의 방법은 `\∀` 양화사를 활용합니다. 이 정의는 다음과 같이 읽습니다. "모든 불리언 값 `b`에 대해, `b`가 참이면 `H₁`이 성립해야 하고, `b`가 거짓이면 `H₂`가 성립해야 한다."

```coq (links := 23)
Definition hand (H₁ H₂ : hprop) : hprop :=
  \∀ (b:bool), if b then H₁ else H₂.
```

### 연습문제: 별 2개, 표준, 특히 유용 (hand\_eq\_hand')
%%%
tag := "Wand-lab247"
number := false
%%%

정의 `hand`와 `hand'`가 동치임을 증명하세요. 함수 외연성을 이용해 시작하세요.

```coq (links := 24)
Lemma hand_eq_hand' :
  hand = hand'.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

`hand`의 도입 규칙과 제거 규칙은 다음과 같습니다.

* "`H₁` 그리고 `H₂`"가 성립하면, 특히 `H₁`이 성립합니다.

* 대칭적으로, "`H₁` 그리고 `H₂`"가 성립하면, 특히 `H₂`가 성립합니다.

* 거꾸로, 힙 술어 `H₃`가 "`H₁` 그리고 `H₂`"를 함축함을 증명하려면, `H₃`가 `H₁`을 함축하고 `H₃`가 `H₂`를 만족함을 증명해야 합니다.

```coq (links := 25)
Lemma himpl_hand_l_r : ∀ H₁ H₂,
  hand H₁ H₂ ==> H₁.
Proof using. intros. unfolds hand. applys* himpl_hforall_l true. Qed.

Lemma himpl_hand_l_l : ∀ H₁ H₂,
  hand H₁ H₂ ==> H₂.
Proof using. intros. unfolds hand. applys* himpl_hforall_l false. Qed.

Lemma himpl_hand_r : ∀ H₁ H₂ H₃,
  H₃ ==> H₁ →
  H₃ ==> H₂ →
  H₃ ==> hand H₁ H₂.
Proof using. introv M₁ M₂ Hh. intros b. case_if*. Qed.
```

### 연습문제: 별 1개, 표준, 특히 유용 (hand\_comm)
%%%
tag := "Wand-lab248"
number := false
%%%

`hand`가 대칭적임을 증명하세요. 힌트: `hprop_op_comm`과 `rewrite` `if_neg`를 사용하거나, `hand`에서 나오는 불리언 값에 대해 경우 분석을 하세요.

```coq (links := 26)
Lemma hand_comm : ∀ H₁ H₂,
  hand H₁ H₂ = hand H₂ H₁.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 27)
End Hand.
```

## 마법 지팡이 연산자의 정의: `hwand`
%%%
tag := "Wand-lab249"
number := false
%%%

```coq (links := 28)
Module Hwand.
```

### `hwand`의 정의
%%%
tag := "Wand-lab250"
number := false
%%%

"H₁ wand H₂"라고 읽는 마법 지팡이 연산 `H₁` `\−∗` `H₂`는, 여기에 `H₁`을 덧붙이면 `H₂`를 얻게 되는 힙 술어를 정의합니다. 형식적으로는 다음 함축이 성립합니다.

```coq
H₁ \* (H₁ \−∗ H₂) ==> H₂.
```

직관적으로, 스타 `H₁` `\*` `H₂`를 일종의 덧셈 `H₁` `+` `H₂`로 생각한다면, `H₁` `\−∗` `H₂`는 뺄셈 `-H₁` `+` `H₂`로 생각할 수 있습니다. 위의 함축은 `(-H₁` `+` `H₂)` `+` `H₁`이 `H₂`로 단순화된다는 생각을 직관적으로 담고 있습니다.

하지만 연산 `H₁` `\−∗` `H₂`는 `H₁`이 `H₂`에서 뺄 "수 있는" 힙 조각을 기술할 때에만 의미가 있다는 점에 유의하세요. 그렇지 않으면 술어 `H₁` `\−∗` `H₂`는 결코 존재할 수 없는 힙을 특성화하게 됩니다. 비형식적으로 말하면, 뺄셈 `-H₁` `+` `H₂`가 의미를 가지려면 `H₁`은 어떤 식으로든 `H₂`의 부분집합이어야 합니다.

논리 연산자에 빗대어 볼 수도 있습니다. `P₁`과 `P₂`가 (`Prop` 타입의) 명제라면, `P₁` `\*` `P₂`는 `P₁` `∧` `P₂`를 뜻하고 `P₁` `\−∗` `P₂`는 `P₁` `→` `P₂`를 뜻할 것입니다. 그러면 함축 `P₁` `\*` `(P₁` `\−∗` `P₂)` `==>` `P₂`는 항진식 `(P₁` `∧` `(P₁` `→` `P₂))` `→` `P₂`에 대응합니다.

엄밀히 말하면, `H₁` `\−∗` `H₂`는 힙 `h`에 대해, `h`와 서로소이고 `H₁`을 만족하는 모든 힙 `h'`에 대해 `h`와 `h'`의 합집합이 `H₂`를 만족할 때 성립합니다. 따라서 표기법 `H₁` `\−∗` `H₂`를 구현하는 연산자 `hwand`는 다음과 같이 정의할 수 있습니다.

```coq (links := 29)
Definition hwand' (H₁ H₂:hprop) : hprop :=
  fun h ⇒ ∀ h', Fmap.disjoint h h' → H₁ h' → H₂ (h \u h').
```

위의 정의도 전혀 문제가 없지만, 앞에서 소개한 분리 논리 연산자들로 표현한, 동치인 다른 정의를 `hwand`에 쓰는 편이 더 실용적입니다. 그렇게 하면 `xsimpl` 택틱을 활용해 마법 지팡이의 모든 성질을 증명할 수 있으므로, 구체적인 힙을 다룰 필요 없이 모든 추론을 `hprop` 수준에서 수행할 수 있습니다.

다른 정의는 `H₁` `\−∗` `H₂`가 `H₀`이라는 어떤 힙 술어에 해당하며, 이 `H₀`을 `H₁`과 스타로 결합하면 `H₂`가 나온다고 말합니다. 다시 말해, `H₀`은 `(H₁` `\*` `H₀)` `==>` `H₂`를 만족하는 힙 술어입니다. 아래 정의에서 `H₀`이 어떻게 존재 양화되어 있는지 살펴보세요.

```coq (links := 30)
Definition hwand (H₁ H₂:hprop) : hprop :=
  \∃ H₀, H₀ \* \[ H₁ \* H₀ ==> H₂ ].

Notation "H₁ \−∗ H₂" := (hwand H₁ H₂) (at level 43, right associativity).
```

### `hwand`의 특성 동치
%%%
tag := "Wand-lab251"
number := false
%%%

마법 지팡이는 처음에는 이해하기가 쉽지 않습니다. 도입 규칙과 제거 규칙을 읽어 보면 그 의미를 더 잘 이해하는 데 도움이 될 것입니다.

연산자 `H₁` `\−∗` `H₂`는 다음 동치를 만족합니다. 비형식적으로 말하면, `H₀` `=` `-H₁+H₂`와 `H₁+H₀` `=` `H₂`가 동치인 주장이라고 생각하면 됩니다.

```coq (links := 31)
Lemma hwand_equiv : ∀ H₀ H₁ H₂,
  (H₀ ==> H₁ \−∗ H₂) ↔ (H₁ \* H₀ ==> H₂).
Proof using.
  unfold hwand. iff M.
  { xchange M. intros H N. xchange N. }
  { xsimpl H₀. xchange M. }
Qed.
```

실제로, 아래에서 보겠지만 마법 지팡이 연산자는 동치 `(H₀` `==>` `H₁` `\−∗` `H₂)` `↔` `(H₁` `\*` `H₀` `==>` `H₂)`에 의해 _유일하게 정의됩니다_. 다시 말해, 위의 동치를 만족하는 연산자는 무엇이든 `hwand`와 같다는 것을 증명할 수 있습니다.

동치의 오른쪽에서 왼쪽 방향은 도입 규칙입니다. 이는 상태 `H₀`으로부터 마법 지팡이 `H₁` `\−∗` `H₂`를 만들어 내려면 무엇을 증명해야 하는지 알려 줍니다.

`H₀`이 `H₁` `\−∗` `H₂`를 함축함을 증명하려면, `H₀`과 `H₁`의 논리곱이 `H₂`를 낸다는 것을 보여야 합니다.

```coq (links := 32)
Lemma himpl_hwand_r : ∀ H₀ H₁ H₂,
  (H₁ \* H₀) ==> H₂ →
  H₀ ==> (H₁ \−∗ H₂).
Proof using. introv M. applys hwand_equiv. applys M. Qed.
```

동치의 왼쪽에서 오른쪽 방향은 제거 규칙입니다. 이는 함축 `H₀` `==>` `(H₁` `\−∗` `H₂)`로부터 무엇을 이끌어 낼 수 있는지 알려 줍니다. 즉, `H₀`을 `H₁`과 스타로 결합하면 `H₂`를 되찾을 수 있습니다.

```coq (links := 33)
Lemma himpl_hwand_r_inv : ∀ H₀ H₁ H₂,
  H₀ ==> (H₁ \−∗ H₂) →
  (H₁ \* H₀) ==> H₂.
Proof using. introv M. applys hwand_equiv. applys M. Qed.
```

이 제거 규칙은 동치인 다음과 같은 편리한 형태로 다시 정식화할 수 있습니다. `H₁` `\−∗` `H₂`를 `H₁`과 스타로 결합하면 `H₂`를 얻습니다.

```coq (links := 34)
Lemma hwand_cancel : ∀ H₁ H₂,
  H₁ \* (H₁ \−∗ H₂) ==> H₂.
Proof using. intros. applys himpl_hwand_r_inv. applys himpl_refl. Qed.

Arguments hwand_cancel : clear implicits.
```

### `hwand`의 추가 성질
%%%
tag := "Wand-lab252"
number := false
%%%

다음으로 마법 지팡이 연산자의 가장 중요한 성질들을 살펴봅니다. 여기서는 `xsimpl` 택틱을 마법 지팡이를 지원하지 않는 제한된 형태로만 쓸 수 있습니다. (완전한 `xsimpl` 택틱이라면 이 보조정리 중 상당수를 손쉽게 풀겠지만, `xsimpl`의 구현 자체가 이 보조정리 몇 개에 의존하므로 여기서 그것을 쓰는 것은 반칙입니다.)

연산자 `H₁` `\−∗` `H₂`는 함의 연산자 `→`처럼 `H₁`에 대해 반변이고 `H₂`에 대해 공변입니다.

```coq (links := 35)
Lemma hwand_himpl : ∀ H₁ H₁' H₂ H₂',
  H₁' ==> H₁ →
  H₂ ==> H₂' →
  (H₁ \−∗ H₂) ==> (H₁' \−∗ H₂').
Proof using.
  introv M₁ M₂. applys himpl_hwand_r. xchange M₁.
  xchange (hwand_cancel H₁ H₂). applys M₂.
Qed.
```

술어 `H₁` `\−∗` `H₂`와 `H₂` `\−∗` `H₃`를 함께 두면 `H₁` `\−∗` `H₃`로 단순화됩니다. 이는 산술 항등식 `(-H₁` `+` `H₂)` `+` `(-H₂` `+` `H₃)` `=` `(-H₁` `+` `H₃)`를 (그리고 일반적인 함의의 추이성을) 떠올리게 합니다.

```coq (links := 36)
Lemma hwand_trans_elim : ∀ H₁ H₂ H₃,
  (H₁ \−∗ H₂) \* (H₂ \−∗ H₃) ==> (H₁ \−∗ H₃).
Proof using.
  intros. applys himpl_hwand_r. xchange (hwand_cancel H₁ H₂).
Qed.
```

술어 `H` `\−∗` `H`는 빈 힙에 대해 성립합니다. 직관적으로, `0`을 `-H` `+` `H`로 다시 쓸 수 있습니다.

```coq (links := 37)
Lemma himpl_hempty_hwand_same : ∀ H,
  \[] ==> (H \−∗ H).
Proof using. intros. apply himpl_hwand_r. xsimpl. Qed.
```

이제 `hwand`가 `hempty` 및 `hpure`와 어떻게 상호작용하는지 살펴봅시다.

힙 술어 `\[]` `\−∗` `H`는 `H`와 동치입니다. 직관적으로, `-0+H`를 `+H`로 다시 쓸 수 있습니다.

```coq (links := 38)
Lemma hwand_hempty_l : ∀ H,
  (\[] \−∗ H) = H.
Proof using.
  intros. unfold hwand. xsimpl.
  { intros H₀ M. xchange M. }
  { xsimpl. }
Qed.
```

위의 보조정리는 마법 지팡이의 좌변에서 `\[]`을 제거할 수 있음을 보여 줍니다.

더 일반적으로, 순수 술어 `\[P]`는 `P`가 참인 한 마법 지팡이의 좌변에서 제거할 수 있습니다. 형식적으로는 다음과 같습니다.

#### 연습문제: 별 2개, 표준, 특히 유용 (hwand\_hpure\_l)
%%%
tag := "Wand-lab253"
number := false
%%%

```coq (links := 39)
Lemma hwand_hpure_l : ∀ P H,
  P →
  (\[P] \−∗ H) = H.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

거꾸로, 어떤 힙이 `\[P]` `\−∗` `H₂`를 만족함을 증명하려면, `P`가 참이라는 가정 아래에서 이 힙이 `H₂`를 만족함을 증명하면 충분합니다. 형식적으로는 다음과 같습니다.

```coq (links := 40)
Lemma himpl_hwand_hpure_r : ∀ H₁ H₂ P,
  (P → H₁ ==> H₂) →
  H₁ ==> (\[P] \−∗ H₂).
Proof using. introv M. applys himpl_hwand_r. xsimpl. applys M. Qed.
```

#### 연습문제: 별 2개, 표준, 선택 (himpl\_hwand\_hpure\_lr)
%%%
tag := "Wand-lab254"
number := false
%%%

`\[P₁` `→` `P₂]`가 `\[P₁]` `\−∗` `\[P₂]`를 함축함을 증명하세요. 힌트: `xpull`을 사용한 다음, 함축의 우변에 있는 `\∃`를 어떻게 인스턴스화할지 지시하는 명시적 인자를 넘겨 `xsimpl`을 사용하세요.

```coq (links := 41)
Lemma himpl_hwand_hpure_lr : ∀ (P₁ P₂:Prop),
  \[P₁ → P₂] ==> (\[P₁] \−∗ \[P₂]).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

또 하나의 흥미로운 성질은, `(A` `*` `B)` `→` `C` 타입의 함수가 `A` `→` `B` `→` `C` 타입의 함수와 동치인 것처럼, 마법 지팡이 좌변의 인자들을 "커링"하거나 "언커링"해도 동치라는 것입니다.

힙 술어 `(H₁` `\*` `H₂)` `\−∗` `H₃`, `H₁` `\−∗` `(H₂` `\−∗` `H₃)`, `H₂` `\−∗` `(H₁` `\−∗` `H₃)`는 모두 동치입니다. 직관적으로, 이들은 모두 조각 `H₁`과 `H₂`가 빠진 `H₃`를 기술합니다.

언커링된 형태 `(H₁` `\*` `H₂)` `\−∗` `H₃`와 커링된 형태 `H₁` `\−∗` `(H₂` `\−∗` `H₃)` 사이의 동치는 아래 보조정리로 형식화됩니다. 세 번째 형태 `H₂` `\−∗` `(H₁` `\−∗` `H₃)`는 교환 법칙 `H₁` `\*` `H₂` `=` `H₂` `\*` `H₁`로부터 따라 나옵니다.

```coq (links := 42)
Lemma hwand_curry_eq : ∀ H₁ H₂ H₃,
  (H₁ \* H₂) \−∗ H₃ = H₁ \−∗ (H₂ \−∗ H₃).
Proof using.
  intros. applys himpl_antisym.
  { apply himpl_hwand_r. apply himpl_hwand_r.
    xchange (hwand_cancel (H₁ \* H₂) H₃). }
  { apply himpl_hwand_r. xchange (hwand_cancel H₁ (H₂ \−∗ H₃)).
    xchange (hwand_cancel H₂ H₃). }
Qed.
```

또 다른 흥미로운 성질은, 마법 지팡이의 우변이 그 마법 지팡이와 스타로 결합된 자원을 흡수할 수 있다는 것입니다.

구체적으로, `(H₁` `\−∗` `H₂)` `\*` `H₃`로부터 술어 `H₃`를 마법 지팡이 안의 `H₂`에 흡수시켜 `H₁` `\−∗` `(H₂` `\*` `H₃)`를 얻을 수 있습니다. 이를 이렇게 읽을 수 있습니다. "여러분이 `H₃`를 소유하고 있고, `H₁`이 주어지면 `H₂`를 소유하게 된다면, `H₁`이 주어졌을 때 `H₂`와 `H₃`를 모두 소유하게 된다."

```coq (links := 43)
Lemma hstar_hwand : ∀ H₁ H₂ H₃,
  (H₁ \−∗ H₂) \* H₃ ==> H₁ \−∗ (H₂ \* H₃).
Proof using.
  intros. applys himpl_hwand_r. xsimpl. xchange (hwand_cancel H₁ H₂).
Qed.
```

역방향 함축은 거짓입니다. `H₁` `\−∗` `(H₂` `\*` `H₃)`는 `(H₁` `\−∗` `H₂)` `\*` `H₃`를 함축하지 않습니다.

그 이유를 보려면 `H₁`을 `\[False]`로 인스턴스화해 보세요. 술어 `\[False]` `\−∗` `(H₂` `\*` `H₃)`는 `True`와 동치이므로 힙에 아무런 제약도 가하지 않습니다. 하지만 `(\[False]` `\−∗` `H₂)` `\*` `H₃`를 증명하려면 `H₃`를 만족하는 힙 조각을 제시해야 합니다.

#### 연습문제: 별 1개, 표준, 특히 유용 (himpl\_hwand\_hstar\_same\_r)
%%%
tag := "Wand-lab255"
number := false
%%%

`H₁`이 `H₂` `\−∗` `(H₂` `\*` `H₁)`를 함축함을 증명하세요.

```coq (links := 44)
Lemma himpl_hwand_hstar_same_r : ∀ H₁ H₂,
  H₁ ==> (H₂ \−∗ (H₂ \* H₁)).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

#### 연습문제: 별 2개, 표준, 특히 유용 (hwand\_cancel\_part)
%%%
tag := "Wand-lab256"
number := false
%%%

`H₁` `\*` `((H₁` `\*` `H₂)` `\−∗` `H₃)`가 `H₂` `\−∗` `H₃`로 단순화됨을 증명하세요.

```coq (links := 45)
Lemma hwand_cancel_part : ∀ H₁ H₂ H₃,
  H₁ \* ((H₁ \* H₂) \−∗ H₃) ==> (H₂ \−∗ H₃).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

#### 연습문제: 별 3개, 표준, 선택 (hwand\_frame)
%%%
tag := "Wand-lab257"
number := false
%%%

`H₁` `\−∗` `H₂`가 `(H₁` `\*` `H₃)` `\−∗` `(H₂` `\*` `H₃)`를 함축함을 증명하세요. 힌트: `xsimpl`을 사용하세요.

```coq (links := 46)
Lemma hwand_frame : ∀ H₁ H₂ H₃,
  H₁ \−∗ H₂ ==> (H₁ \* H₃) \−∗ (H₂ \* H₃).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

#### 연습문제: 별 3개, 표준, 선택 (hwand\_inv)
%%%
tag := "Wand-lab258"
number := false
%%%

`hwand`에 대한 다음 역전 보조정리를 증명하세요. 이 보조정리는 본질적으로 `hwand`가 다른 정의인 `hwand'`를 함축한다는 사실을 담고 있습니다.

```coq (links := 47)
Lemma hwand_inv : ∀ h₁ h₂ H₁ H₂,
  (H₁ \−∗ H₂) h₂ →
  H₁ h₁ →
  Fmap.disjoint h₁ h₂ →
  H₂ (h₁ \u h₂).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 48)
End Hwand.
```

## 사후 조건용 마법 지팡이 연산자의 정의: `qwand`
%%%
tag := "Wand-lab259"
number := false
%%%

```coq (links := 49)
Module Qwand.
Import Hwand.
```

이제 마법 지팡이를 사후 조건에 대해 작동하도록 일반화하여, `hprop` 타입을 가지는 `Q₁` `\−−∗` `Q₂` 꼴의 힙 술어를 도입합니다.

두 사후 조건 사이의 마법 지팡이는 사후 조건이 아니라 힙 술어를 만들어 낸다는 점에 유의하세요.

연산자 `qwand`를 정의하는 방법은 두 가지입니다. 첫 번째는 `hwand`와 같은 패턴을 따르는 것, 즉 어떤 힙 술어 `H₀`을 양화하되, `H₀`을 `Q₁`과 스타로 결합하면 `Q₂`가 나오도록 하는 것입니다.

```coq (links := 50)
Definition qwand' (Q₁ Q₂:val→hprop) : hprop :=
  \∃ H₀, H₀ \* \[ Q₁ \*+ H₀ ===> Q₂ ].
```

두 번째 방법은 `hforall` 양화사를 이용해 `hwand` 위에 `qwand`를 직접 정의하는 것입니다.

```coq (links := 51)
Definition qwand (Q₁ Q₂:val→hprop) : hprop :=
  \∀ v, (Q₁ v) \−∗ (Q₂ v).

Notation "Q₁ \−−∗ Q₂" := (qwand Q₁ Q₂) (at level 43).
```

이 장 뒷부분에서 증명하겠지만, `qwand`와 `qwand'`는 둘 다 같은 연산자를 정의합니다. 실제로 사후 조건 사이의 마법 지팡이를 활용하는 가장 유용한 방법은 전칭 양화사를 인스턴스화하는 것이므로, 우리는 `qwand`를 정의로 삼는 쪽을 택합니다. 이 특수화 연산은 다음과 같이 형식화됩니다. 이 결과는 `\∀`에 대한 특수화 결과로부터 바로 따라 나옵니다.

```coq (links := 52)
Lemma qwand_specialize : ∀ (v:val) (Q₁ Q₂:val→hprop),
  (Q₁ \−−∗ Q₂) ==> (Q₁ v \−∗ Q₂ v).
Proof using.
  intros. unfold qwand. applys himpl_hforall_l v. xsimpl.
Qed.
```

술어 `qwand`는 `hwand`의 성질에 직접 대응하는 수많은 성질을 만족합니다. 첫째, `qwand`는 특성 동치 규칙을 만족합니다.

```coq (links := 53)
Lemma qwand_equiv : ∀ H Q₁ Q₂,
      H ==> (Q₁ \−−∗ Q₂)
  ↔ (Q₁ \*+ H) ===> Q₂.
Proof using.
  intros. iff M.
  { intros x. xchange M. xchange (qwand_specialize x).
    xchange (hwand_cancel (Q₁ x)). }
  { applys himpl_hforall_r. intros x. applys himpl_hwand_r.
    xchange (M x). }
Qed.
```

둘째, `qwand`는 소거 규칙을 만족합니다.

```coq (links := 54)
Lemma qwand_cancel : ∀ Q₁ Q₂,
  Q₁ \*+ (Q₁ \−−∗ Q₂) ===> Q₂.
Proof using. intros. rewrite <- qwand_equiv. applys qimpl_refl. Qed.
```

셋째, 연산 `Q₁` `\−−∗` `Q₂`는 `Q₁`에 대해 반변이고 `Q₂`에 대해 공변입니다.

```coq (links := 55)
Lemma qwand_himpl : ∀ Q₁ Q₁' Q₂ Q₂',
  Q₁' ===> Q₁ →
  Q₂ ===> Q₂' →
  (Q₁ \−−∗ Q₂) ==> (Q₁' \−−∗ Q₂').
Proof using.
  introv M₁ M₂. rewrite qwand_equiv. intros x.
  xchange (qwand_specialize x). xchange M₁.
  xchange (hwand_cancel (Q₁ x)). xchange M₂.
Qed.
```

넷째, 연산 `Q₁` `\−−∗` `Q₂`는 자신과 스타로 결합된 자원을 우변으로 흡수할 수 있습니다.

```coq (links := 56)
Lemma hstar_qwand : ∀ Q₁ Q₂ H,
  (Q₁ \−−∗ Q₂) \* H ==> Q₁ \−−∗ (Q₂ \*+ H).
Proof using.
  intros. rewrite qwand_equiv. xchange (@qwand_cancel Q₁).
Qed.
```

### 연습문제: 별 1개, 표준, 특히 유용 (himpl\_qwand\_hstar\_same\_r)
%%%
tag := "Wand-lab260"
number := false
%%%

`H`가 `Q` `\−−∗` `(Q` `\*+` `H)`를 함축함을 증명하세요.

```coq (links := 57)
Lemma himpl_qwand_hstar_same_r : ∀ H Q,
  H ==> Q \−−∗ (Q \*+ H).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준, 선택 (qwand\_cancel\_part)
%%%
tag := "Wand-lab261"
number := false
%%%

`H` `\*` `((Q₁` `\*+` `H)` `\−−∗` `Q₂)`가 `Q₁` `\−−∗` `Q₂`로 단순화됨을 증명하세요. 힌트: `xchange`를 사용하세요.

```coq (links := 58)
Lemma qwand_cancel_part : ∀ H Q₁ Q₂,
  H \* ((Q₁ \*+ H) \−−∗ Q₂) ==> (Q₁ \−−∗ Q₂).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 59)
End Qwand.
```

## `xsimpl`을 이용한 마법 지팡이 단순화
%%%
tag := "Wand-lab262"
number := false
%%%

`xsimpl` 택틱을 확장해 마법 지팡이를 인식하고 여러 가지 뻔한 단순화를 자동으로 수행하게 할 수 있습니다. 이 확장은 `LibSepSimpl` 파일에 구현되어 있으며, 이 파일은 여기서 보여 주는 버전의 `xsimpl`을 내보냅니다.

```coq (links := 60)
Module XsimplDemo.
```

`xsimpl`은 서로 상쇄되는 마법 지팡이를 찾아낼 수 있습니다. 예를 들어, 여러 항이 이어진 분리 논리곱에 `H₂` `\−∗` `H₃`와 `H₂`가 모두 들어 있으면, 이 두 힙 술어는 `H₃`로 단순화될 수 있습니다.

```coq (links := 61)
Lemma xsimpl_demo_hwand_cancel : ∀ H₁ H₂ H₃ H₄ H₅,
  H₁ \* (H₂ \−∗ H₃) \* H₄ \* H₂ ==> H₅.
Proof using. intros. xsimpl. Abort.
```

`xsimpl`은 언커링된 마법 지팡이를 단순화할 수 있습니다. 예를 들어, 여러 항이 이어진 분리 논리곱에 `(H₁` `\*` `H₂` `\*` `H₃)` `\−∗` `H₄`와 `H₂`가 들어 있으면, 두 술어는 `(H₁` `\*` `H₃)` `\−∗` `H₄`로 단순화될 수 있습니다.

```coq (links := 62)
Lemma xsimpl_demo_hwand_cancel_partial : ∀ H₁ H₂ H₃ H₄ H₅ H₆,
  ((H₁ \* H₂ \* H₃) \−∗ H₄) \* H₅ \* H₂ ==> H₆.
Proof using. intros. xsimpl. Abort.
```

`xsimpl`은 앞선 단순화를 거친 뒤 우변이 마법 지팡이 하나로만 축약되면 도입 규칙 `himpl_hwand_r`을 자동으로 적용합니다. 아래 예에서는 먼저 양변에서 `H₁`이 상쇄되고, 그다음 `H₃`가 우변에서 좌변으로 옮겨집니다.

```coq (links := 63)
Lemma xsimpl_demo_himpl_hwand_r : ∀ H₁ H₂ H₃ H₄ H₅,
  H₁ \* H₂ ==> H₁ \* (H₃ \−∗ (H₄ \* H₅)).
Proof using. intros. xsimpl. Abort.
```

`xsimpl`은 서로 다른 마법 지팡이가 관련된 여러 단순화를 반복해서 수행할 수 있습니다.

```coq (links := 64)
Lemma xsimpl_demo_hwand_iter : ∀ H₁ H₂ H₃ H₄ H₅,
  H₄ \* H₃ ==> H₅ →
  H₂ \* (H₁ \−∗ H₃) \* H₄ \* (H₂ \−∗ H₁) ==> H₅.
Proof using. intros. xsimpl. auto. Qed.
```

`xsimpl`은 양변에서 단순화를 반복해서 수행할 수 있습니다.

```coq (links := 65)
Lemma xsimpl_demo_hwand_iter_2 : ∀ H₁ H₂ H₃ H₄ H₅,
  H₁ \* H₂ \* ((H₁ \* H₃) \−∗ (H₄ \−∗ H₅)) \* H₄ ==> ((H₂ \−∗ H₃) \−∗ H₅).
Proof using. intros. xsimpl. Qed.
```

`xsimpl`은 사후 조건용 마법 지팡이도 다룰 수 있습니다. 특히 `Q₁` `\−−∗` `Q₂`와 `Q₁` `v`의 논리곱을 `Q₂` `v`로 단순화할 수 있습니다.

```coq (links := 66)
Lemma xsimpl_demo_qwand_cancel : ∀ v (Q₁ Q₂:val→hprop) H₁ H₂,
  (Q₁ \−−∗ Q₂) \* H₁ \* (Q₁ v) ==> H₂.
Proof using. intros. xsimpl. Abort.
```

`xsimpl`은 우변이 마법 지팡이인 함축을 증명할 수 있습니다.

```coq (links := 67)
Lemma xsimpl_hwand_frame : ∀ H₁ H₂ H₃,
  (H₁ \−∗ H₂) ==> ((H₁ \* H₃) \−∗ (H₂ \* H₃)).
Proof using.
  intros.
  (* xsimpl은 첫 단계로 목표를 다음과 같이 바꿉니다.
     (H1 \−∗ H2) \* (H1 \* H3) ==> (H2 \* H3). *)
  xsimpl.
Qed.

End XsimplDemo.
```

## 모든 분리 논리 연산자 요약
%%%
tag := "Wand-lab263"
number := false
%%%

```coq (links := 68)
Module SummaryHprop.
```

핵심 연산자들은 힙에 대한 함수로 정의됩니다.

```coq (links := 69)
  Definition hempty : hprop :=
    fun h ⇒ (h = Fmap.empty).

  Definition hsingle (p:loc) (v:val) : hprop :=
    fun h ⇒ (h = Fmap.single p v).

  Definition hstar (H₁ H₂ : hprop) : hprop :=
    fun h ⇒ ∃ h₁ h₂, H₁ h₁
                                ∧ H₂ h₂
                                ∧ Fmap.disjoint h₁ h₂
                                ∧ h = Fmap.union h₁ h₂.

  Definition hexists A (J:A→hprop) : hprop :=
    fun h ⇒ ∃ x, J x h.

  Definition hforall (A : Type) (J : A → hprop) : hprop :=
    fun h ⇒ ∀ x, J x h.
```

나머지 연산자들은 핵심 연산자들을 이용해 정의할 수 있습니다.

```coq (links := 70)
Module ReaminingOperatorsDerived.

  Definition hpure (P:Prop) : hprop :=
    \∃ (p:P), \[].

  Definition hand (H₁ H₂ : hprop) : hprop :=
    \∀ (b:bool), if b then H₁ else H₂.

  Definition hor (H₁ H₂ : hprop) : hprop :=
    \∃ (b:bool), if b then H₁ else H₂.

  Definition hwand (H₁ H₂ : hprop) : hprop :=
    \∃ H₀, H₀ \* \[ (H₁ \* H₀) ==> H₂ ].

  Definition qwand (Q₁ Q₂ : val→hprop) : hprop :=
    \∀ v, (Q₁ v) \−∗ (Q₂ v).

End ReaminingOperatorsDerived.
```

물론 이렇게 유도된 연산자들도 힙에 대한 술어로 직접 정의할 수 있습니다. 그 정의는 아래와 같습니다. 하지만 이런 저수준 정의의 성질을 증명하는 데는 위에 보인 유도된 정의의 성질을 증명할 때보다 더 많은 노력이 듭니다. 실제로, 연산자를 유도된 연산으로 정의하면 강력한 함축 단순화 택틱 `xsimpl`의 도움을 받아 그 성질을 증명할 수 있습니다.

```coq (links := 71)
Module ReaminingOperatorsDirect.

  Definition hpure (P:Prop) : hprop :=
    fun h ⇒ (h = Fmap.empty) ∧ P.

  Definition hor (H₁ H₂ : hprop) : hprop :=
    fun h ⇒ H₁ h ∨ H₂ h.

  Definition hand (H₁ H₂ : hprop) : hprop :=
    fun h ⇒ H₁ h ∧ H₂ h.
  Definition hwand (H₁ H₂:hprop) : hprop :=
    fun h ⇒ ∀ h', Fmap.disjoint h h' → H₁ h' → H₂ (h \u h').

  Definition qwand (Q₁ Q₂:val→hprop) : hprop :=
    fun h ⇒ ∀ v h', Fmap.disjoint h h' → Q₁ v h' → Q₂ v (h \u h').

End ReaminingOperatorsDirect.

End SummaryHprop.
```

## 분기 프레임 규칙
%%%
tag := "Wand-lab264"
number := false
%%%

```coq (links := 72)
Module RamifiedFrame.
Import Hwand Qwand.
```

귀결-프레임 규칙을 떠올려 봅시다. 이 규칙은 곳곳에서 쓰이는데, 예를 들어 `xapp` 택틱이 함수 적용에 대해 추론할 때 사용합니다.

```coq (links := 73)
Parameter triple_conseq_frame : ∀ H₂ H₁ Q₁ t H Q,
  triple t H₁ Q₁ →
  H ==> H₁ \* H₂ →
  Q₁ \*+ H₂ ===> Q →
  triple t H Q.
```

이 규칙에는 실용적인 문제가 있는데, 뒤에서 구체적인 예를 통해 자세히 설명하겠습니다. 하지만 큰 틀에서 보면, 이 문제는 규칙을 적용할 때 `H₂`를 인스턴스화해야 한다는 사실에서 비롯됩니다. `H₂`를 손으로 제공하는 것은 실용적이지 않으므로 이를 추론해 내야 합니다. `H₂`의 값은 `H`에서 `H₁`을 뺀 것으로 계산할 수 있습니다. 그렇게 얻은 값은 마지막 전제에서 `Q₁` `\*+` `H₂`를 구성하는 데 활용할 수 있습니다. 이렇게 `H₂`를 통해 한 하위 목표에서 다른 하위 목표로 정보를 전달하는 것은 `H₂`에 대해 "evar"(Rocq의 단일화 변수)를 도입하면 가능합니다. 하지만 이 방법은 `H`에 존재 양화사가 들어 있는 경우에는 잘 작동하지 않습니다. 그런 존재 양화사는 보통 `xsimpl` 택틱이 함축 `H` `==>` `H₁` `\*` `H₂`에서 먼저 추출해 내기 때문입니다. 그런데 이렇게 존재 양화된 변수들은 `H₂`의 스코프 안에 있지 않으므로, `H₂`에 연관된 evar의 인스턴스화는 대개 실패합니다.

"분기 프레임 규칙"은 마법 지팡이 연산자를 활용해 이 문제를 피해 갑니다. 두 전제 `H` `==>` `H₁` `\*` `H₂`와 `Q₁` `\*+` `H₂` `===>` `Q`를 더 이상 `H₂`를 언급하지 않는 하나의 전제로 합치는 것입니다. 이렇게 대체된 전제는 `H` `==>` `H₁` `\*` `(Q₁` `\−−∗` `Q)`입니다. 이것이 어디서 나왔는지 이해하려면, 먼저 두 번째 전제 `Q₁` `\*+` `H₂` `===>` `Q`가 `H₂` `==>` `(Q₁` `\−−∗` `Q)`와 동치임을 살펴보세요. 첫 번째 전제 `H` `==>` `H₁` `\*` `H₂` 안의 `H₂`를 `Q₁` `\−−∗` `Q`로 바꾸면 새 전제 `H` `==>` `H₁` `\*` `(Q₁` `\−−∗` `Q)`를 얻습니다. 이렇게 두 함축을 합치면 아래에 보인 "분기 프레임 규칙"의 진술에 이르게 됩니다.

```coq (links := 74)
Lemma triple_ramified_frame : ∀ H₁ Q₁ t H Q,
  triple t H₁ Q₁ →
  H ==> H₁ \* (Q₁ \−−∗ Q) →
  triple t H Q.
Proof using.
  introv M W. applys triple_conseq_frame (Q₁ \−−∗ Q) M.
  { applys W. } { applys qwand_cancel. }
Qed.
```

거꾸로, 분기 프레임 규칙이 귀결-프레임 규칙을 함축한다는 것도 증명할 수 있습니다. 따라서 분기 프레임 규칙은 귀결-프레임 규칙과 표현력이 같습니다.

```coq (links := 75)
Lemma triple_conseq_frame_of_ramified_frame : ∀ H₂ H₁ Q₁ t H Q,
  triple t H₁ Q₁ →
  H ==> H₁ \* H₂ →
  Q₁ \*+ H₂ ===> Q →
  triple t H Q.
Proof using.
  introv M WH WQ. applys triple_ramified_frame M.
  xchange WH. xsimpl. rewrite qwand_equiv. applys WQ.
Qed.
```

# 더 자세한 내용
%%%
tag := "Wand-lab265"
file := "More-Details"
number := false
%%%

## 분기 프레임 규칙의 이점
%%%
tag := "Wand-lab266"
number := false
%%%

앞에서 우리는 귀결-프레임 규칙이 실제로 증명을 수행하는 데 그다지 적합하지 않다는 주장을 간략히 제시했습니다. 규칙 속의 힙 술어 `H₂`를 인스턴스화하기 위해 evar를 다루는 데 문제가 있기 때문이었습니다. 이 점으로 돌아가 구체적인 예를 통해 문제를 깊이 있게 설명하고, 분기 프레임 규칙이 그 예를 어떻게 매끄럽게 처리하는지 보여 드리겠습니다.

귀결-프레임 규칙을 다시 한번 떠올려 봅시다.

```coq (links := 76)
Parameter triple_conseq_frame' : ∀ H₂ H₁ Q₁ t H Q,
  triple t H₁ Q₁ →
  H ==> H₁ \* H₂ →
  Q₁ \*+ H₂ ===> Q →
  triple t H Q.
```

이 규칙의 실용적인 주의점 하나는 `H`와 `H₁`의 차이에 해당하는 `H₂`를 결정해야 한다는 것입니다. 실제로 `H₂`를 명시적으로 제공하는 일은 극도로 지루합니다. 대안은 `H₂`를 evar로 남겨 두고, `xsimpl` 택틱을 `H` `==>` `H₁` `\*` `H₂`에 적용하면 `H₂`가 올바르게 인스턴스화되리라는 사실에 기대는 것입니다. 이 방법은 단순한 경우에는 통하지만, 특히 `H`에 존재 양화사가 들어 있는 경우에는 실패합니다.

구체적인 예로, 참조를 할당하는 기본 연산 `ref`의 명세를 떠올려 봅시다.

```coq (links := 77)
Parameter triple_ref : ∀ (v:val),
  triple (val_ref v)
    \[]
    (funloc p ⇒ p ~~> v).
```

`triple_ref`의 사전 조건과 사후 조건을 모두 힙 술어 `\∃` `l'` `v',` `l'` `~~>` `v'`로 확장한 다음 삼중쌍을 유도하고 싶다고 가정해 봅시다.

이 술어는 전혀 명시되지 않은 다른 어떤 참조 셀이 존재함을 기술합니다. 조금 인위적이지만 문제를 잘 보여 줍니다.

```coq (links := 78)
Lemma triple_ref_extended : ∀ (v:val),
  triple (val_ref v)
    (\∃ l' v', l' ~~> v')
    (funloc p ⇒ p ~~> v \* \∃ l' v', l' ~~> v').
```

이 명세를 원래의 `triple_ref`로부터 유도할 수 있음을 증명해 봅시다.

```coq (links := 79)
Proof using.
  intros. applys triple_conseq_frame.
  (* 두 번째와 세 번째 하위 목표에 나타나는 evar ?H2를 살펴보세요 *)
  { applys triple_ref. }
  { (* 여기서 이론적으로는 ?H2가 좌변으로 인스턴스화되어야 합니다.
       하지만 xsimpl의 전략은 먼저 좌변에서 양화사를
       추출하는 것입니다. 그 뒤에는 ?H2의 인스턴스화가 실패하는데,
       좌변에 evar ?H2가 도입되던 시점의 스코프에서는 정의되지 않은
       변수가 들어 있기 때문입니다. *)
    xsimpl.
Abort.
```

이제 분기 프레임 규칙을 적용해 같은 증명을 수행하고, 문제가 나타나지 않는 것을 살펴봅시다.

```coq (links := 80)
Lemma triple_ref_extended' : ∀ (v:val),
  triple (val_ref v)
    (\∃ l' v', l' ~~> v')
    (funloc p ⇒ p ~~> v \* \∃ l' v', l' ~~> v').
Proof using.
  intros. applys triple_ramified_frame.
  { applys triple_ref. }
  { xsimpl.
    (* 여기서도 xsimpl의 전략은 좌변에서 존재 양화된 변수들을
       끄집어냅니다. 하지만 여기서는 잘 작동하는데, 나머지 추론이
       같은 하위 목표 안에서, 즉 확장된 Rocq 문맥의 스코프 안에서
       이루어지기 때문입니다. *)
    intros l' v'.
     (* 증명 의무는 (l' ~~> v) ==> (Q1 \−−∗ Q2) 꼴이며,
        이는 보조정리 qwand_equiv에 따라 Q1 \*+ (l' ~~> v) ===> Q2와
        동치입니다. *)
    rewrite qwand_equiv. (* apply qwand_equiv와 같음 *)
    intros x. xsimpl. auto. }
Qed.

End RamifiedFrame.
```

## 그럴듯하지만 거짓인 마법 지팡이의 성질들
%%%
tag := "Wand-lab267"
number := false
%%%

```coq (links := 81)
Module HwandFalse.
Import Hwand.
```

함축 `\[]` `==>` `(H` `\−∗` `H)`는 모든 `H`에 대해 성립합니다. 하지만 대칭인 함축 `(H` `\−∗` `H)` `==>` `\[]`는 거짓입니다. 반례로, `H`를 `\[False]`로 인스턴스화해 보세요. 모든 힙이 `\[False]` `\−∗` `\[False]`를 만족합니다. 하지만 `\[]`을 만족하는 것은 빈 힙뿐입니다.

```coq (links := 82)
Lemma himpl_hwand_same_hempty_counterexample :
  ¬ (∀ H, (H \−∗ H) ==> \[]).
Proof using.
  rew_logic. (* "not forall"을 "exists not"으로 재작성 *)
  ∃ \[False]. intros M.
  lets (h,Hh): (@Fmap.exists_not_empty val _).
  forwards K: M h.
  { applys* himpl_hwand_r (fun h ⇒ h ≠ Fmap.empty). xsimpl*. }
  lets: hempty_inv K. false* Hh.
Qed.
```

그럴듯하지만 거짓인 마법 지팡이의 성질을 하나 더 들자면, 소거 보조정리의 역, 즉 `H₂` `==>` `H₁` `\*` `(H₁` `\−∗` `H₂)`를 생각해 보세요. 이는 일반적으로 성립하지 않습니다. 반례로 `H₂` `=` `\[]`와 `H₁` `=` `\[False]`를 생각해 봅시다. 빈 힙은 함축의 좌변을 만족하지만 `\[False]` `\*` `(\[False]` `\−∗` `\[])`는 만족하지 않습니다. 무에서 `False`를 증명해 낼 방법은 없기 때문입니다.

```coq (links := 83)
Lemma not_himpl_hwand_r_inv_reciprocal : ∃ H₁ H₂,
  ¬ (H₂ ==> H₁ \* (H₁ \−∗ H₂)).
Proof using.
  ∃ \[False] \[]. intros N. forwards K: N (Fmap.empty:heap).
  applys hempty_intro. rewrite hstar_hpure_l in K. destruct K. auto.
Qed.
```

더 일반적으로, 마법 지팡이를 "난데없이" 도입하는 함축은 무엇이든 의심해 봐야 합니다.

함축 `hwand_trans_elim`, 즉 `(H₁` `\−∗` `H₂)` `\*` `(H₂` `\−∗` `H₃)` `==>` `(H₁` `\−∗` `H₃)`가 올바른 이유는, 직관적으로 `≤`를 "부분집합이다"라는 막연한 개념으로 볼 때 좌변이 `H₁` `≤` `H₂`이고 `H₂` `≤` `H₃`라는 것을 담고 있기 때문입니다. 반대로, 역방향 함축 `(H₁` `\−∗` `H₃)` `==>` `(H₁` `\−∗` `H₂)` `\*` `(H₂` `\−∗` `H₃)`는 거짓입니다. 직관적으로, `H₁` `≤` `H₃`로부터는 `H₁` `≤` `H₂`도 `H₂` `≤` `H₃`도 정당화할 방법이 없습니다.

```coq (links := 84)
End HwandFalse.
```

# 선택 사항
%%%
tag := "Wand-lab268"
file := "Optional-Material"
number := false
%%%

## 마법 지팡이의 여러 정의 사이의 동치
%%%
tag := "Wand-lab269"
number := false
%%%

```coq (links := 85)
Module HwandEquiv.
Implicit Type op : hprop→hprop→hprop.
```

다음에서는 지금까지 제시한 `hwand` `H₁` `H₂`의 세 가지 특성화가 동치임을 증명합니다.

1\. 힙을 직접 이용해 표현한 정의 `hwand`: `fun` `h` `⇒` `∀` `h',` `Fmap.disjoint` `h` `h'` `→` `H₁` `h'` `→` `H₂` `(h'` `\u` `h)`

2\. 기존 연산자들을 이용해 표현한 정의 `hwand`: `\∃` `H₀,` `H₀` `\*` `\[` `(H₁` `\*` `H₀)` `==>` `H₂]`

3\. 동치 `hwand_equiv`를 통한 특성화: `∀` `H₀` `H₁` `H₂,` `(H₀` `==>` `H₁` `\−∗` `H₂)` `↔` `(H₁` `\*` `H₀` `==>` `H₂)`.

4\. 도입 규칙 `himpl_hwand_r`과 제거 규칙 `hwand_cancel`의 쌍을 통한 특성화.

이 네 가지 사이의 동치를 증명하기 위해, 먼저 (1)과 (2)의 동치를 증명하고, 그다음 (2)와 (3)의 동치를, 마지막으로 (3)과 (4)의 동치를 증명합니다.

```coq (links := 86)
Definition hwand_characterization_1 (op:hprop→hprop→hprop) :=
  op = (fun H₁ H₂ ⇒
         (fun h ⇒ ∀ h', Fmap.disjoint h h' → H₁ h' → H₂ (h' \u h))).

Definition hwand_characterization_2 (op:hprop→hprop→hprop) :=
  op = (fun H₁ H₂ ⇒ \∃ H₀, H₀ \* \[ H₁ \* H₀ ==> H₂ ]).

Definition hwand_characterization_3 (op:hprop→hprop→hprop) :=
  ∀ H₀ H₁ H₂, (H₀ ==> op H₁ H₂) ↔ (H₁ \* H₀ ==> H₂).

Definition hwand_characterization_4 (op:hprop→hprop→hprop) :=
     (∀ H₀ H₁ H₂, (H₁ \* H₀ ==> H₂) → (H₀ ==> op H₁ H₂))
  ∧ (∀ H₁ H₂, (H₁ \* (op H₁ H₂) ==> H₂)).
```

동치 증명은 참고용으로 여기에 실어 둡니다. 독자가 이 증명들을 자세히 따라갈 필요는 없습니다.

```coq (links := 87)
Lemma hwand_characterization_1_eq_2 :
  hwand_characterization_1 = hwand_characterization_2.
Proof using.
  applys pred_ext_1. intros op.
  unfold hwand_characterization_1, hwand_characterization_2.
  asserts K: (∀ A B, A = B → (op = A ↔ op = B)).
  { intros. iff; subst*. } apply K; clear K.
  apply pred_ext_3. intros H₁ H₂ h. iff M.
  { ∃ (=h). rewrite hstar_hpure_r. split.
    { auto. }
    { intros h₃ K₃. rewrite hstar_comm in K₃.
      destruct K₃ as (h₁&h₂&K₁&K₂&D&U). subst h₁ h₃.
      rewrites (>> union_comm_of_disjoint D). applys M D K₂. } }
  { (* 이 방향은 hwand_inv의 증명을 그대로 재현합니다. *)
    intros h₁ D K₁. destruct M as (H₀&M).
    destruct M as (h₀&h₂&K₀&K₂&D'&U).
    lets (N&E): hpure_inv (rm K₂). subst h h₂.
    rewrite Fmap.union_empty_r in *.
    applys N. applys hstar_intro K₁ K₀. applys disjoint_sym D. }
Qed.

Lemma hwand_characterization_2_eq_3 :
  hwand_characterization_2 = hwand_characterization_3.
Proof using.
  applys pred_ext_1. intros op.
  unfold hwand_characterization_2, hwand_characterization_3. iff K.
  { subst. intros. (* apply hwand_equiv. *) iff M.
    { xchange M. intros H₃ N. xchange N. }
    { xsimpl H₀. xchange M. } }
  { apply fun_ext_2. intros H₁ H₂. apply himpl_antisym.
    { lets (M&_): (K (op H₁ H₂) H₁ H₂). xsimpl (op H₁ H₂).
      applys M. applys himpl_refl. }
    { xsimpl. intros H₀ M. rewrite K. applys M. } }
Qed.

Lemma hwand_characterization_3_eq_4 :
  hwand_characterization_3 = hwand_characterization_4.
Proof using.
  applys pred_ext_1. intros op.
  unfold hwand_characterization_3, hwand_characterization_4. iff K.
  { split.
    { introv M. apply <- K. apply M. }
    { intros. apply K. auto. } }
  { destruct K as (K₁&K₂). intros. split.
    { introv M. xchange M. xchange (K₂ H₁ H₂). }
    { introv M. applys K₁. applys M. } }
Qed.

End HwandEquiv.
```

## 사후 조건용 마법 지팡이에 대한 동치 결과
%%%
tag := "Wand-lab270"
number := false
%%%

```coq (links := 88)
Module QwandEquiv.
Implicit Type op : (val→hprop)->(val→hprop)->hprop.
```

다음에서는 `qwand` `H₁` `H₂`의 동치인 다섯 가지 특성화 사이의 동치를 증명합니다.

1\. 힙을 직접 이용해 표현한 정의: `fun` `h` `⇒` `∀` `v` `h',` `Fmap.disjoint` `h` `h'` `→` `Q₁` `v` `h'` `→` `Q₂` `v` `(h` `\u` `h')`

2\. 기존 연산자들을 이용해 표현한 정의 `qwand`: `\∃` `H₀,` `H₀` `\*` `\[` `(Q₁` `\*+` `H₀)` `===>` `Q₂]`

3\. 전칭 양화사를 이용해 표현한 정의: `\∀` `v,` `(Q₁` `v)` `\−∗` `(Q₂` `v)`

4\. 동치 `hwand_equiv`를 통한 특성화: `∀` `H₀` `H₁` `H₂,` `(H₀` `==>` `H₁` `\−∗` `H₂)` `↔` `(H₁` `\*` `H₀` `==>` `H₂)`.

5\. 도입 규칙 `himpl_qwand_r`과 제거 규칙 `qwand_cancel`의 쌍을 통한 특성화.

증명은 `qwand`에만 해당하는 정의 (3)을 제외하면 `hwand`에 대한 동치 증명과 본질적으로 같습니다.

```coq (links := 89)
Definition qwand_characterization_1 op :=
  op = (fun Q₁ Q₂ ⇒ (fun h ⇒ ∀ v h', Fmap.disjoint h h' →
                                            Q₁ v h' → Q₂ v (h \u h'))).

Definition qwand_characterization_2 op :=
  op = (fun Q₁ Q₂ ⇒ \∃ H₀, H₀ \* \[ Q₁ \*+ H₀ ===> Q₂ ]).

Definition qwand_characterization_3 op :=
  op = (fun Q₁ Q₂ ⇒ \∀ v, (Q₁ v) \−∗ (Q₂ v)).

Definition qwand_characterization_4 op :=
  ∀ H₀ Q₁ Q₂, (H₀ ==> op Q₁ Q₂) ↔ (Q₁ \*+ H₀ ===> Q₂).

Definition qwand_characterization_5 op :=
     (∀ H₀ Q₁ Q₂, (Q₁ \*+ H₀ ===> Q₂) → (H₀ ==> op Q₁ Q₂))
  ∧ (∀ Q₁ Q₂, (Q₁ \*+ (op Q₁ Q₂) ===> Q₂)).
```

여기서도 참고용으로 증명을 보여 주지만, 독자가 세부 사항을 따라갈 필요는 없습니다.

```coq (links := 90)
Lemma hwand_characterization_1_eq_2 :
  qwand_characterization_1 = qwand_characterization_2.
Proof using.
  applys pred_ext_1. intros op.
  unfold qwand_characterization_1, qwand_characterization_2.
  asserts K: (∀ A B, A = B → (op = A ↔ op = B)).
  { intros. iff; subst*. } apply K; clear K.
  apply pred_ext_3. intros Q₁ Q₂ h. iff M.
  { ∃ (=h). rewrite hstar_hpure_r. split.
    { auto. }
    { intros v h₃ K₃. rewrite hstar_comm in K₃.
      destruct K₃ as (h₁&h₂&K₁&K₂&D&U). subst h₁ h₃. applys M D K₂. } }
  { intros v h₁ D K₁. destruct M as (H₀&M).
    destruct M as (h₀&h₂&K₀&K₂&D'&U).
    lets (N&E): hpure_inv (rm K₂). subst h h₂.
    rewrite Fmap.union_empty_r in *.
    applys N. rewrite hstar_comm. applys hstar_intro K₀ K₁ D. }
Qed.

Lemma qwand_characterization_2_eq_3 :
  qwand_characterization_2 = qwand_characterization_3.
Proof using.
  applys pred_ext_1. intros op.
  unfold qwand_characterization_2, qwand_characterization_3.
  asserts K: (∀ A B, A = B → (op = A ↔ op = B)).
  { intros. iff; subst*. } apply K; clear K.
  apply fun_ext_2. intros Q₁ Q₂. apply himpl_antisym.
  { xpull. intros H₀ M. applys himpl_hforall_r. intros v.
    rewrite hwand_equiv. xchange M. }
  { xsimpl (qwand Q₁ Q₂). applys qwand_cancel. }
Qed.

Lemma qwand_characterization_2_eq_4 :
  qwand_characterization_2 = qwand_characterization_4.
Proof using.
  applys pred_ext_1. intros op.
  unfold qwand_characterization_2, qwand_characterization_4. iff K.
  { subst. intros. iff M.
    { xchange M. intros v H₃ N. xchange N. }
    { xsimpl H₀. xchange M. } }
  { apply fun_ext_2. intros H₁ H₂. apply himpl_antisym.
    { lets (M&_): (K (op H₁ H₂) H₁ H₂). xsimpl (op H₁ H₂).
      applys M. applys himpl_refl. }
    { xsimpl. intros H₀ M. rewrite K. applys M. } }
Qed.

Lemma qwand_characterization_4_eq_5 :
  qwand_characterization_4 = qwand_characterization_5.
Proof using.
  applys pred_ext_1. intros op.
  unfold qwand_characterization_4, qwand_characterization_5. iff K.
  { split.
    { introv M. apply <- K. apply M. }
    { intros. apply K. auto. } }
  { destruct K as (K₁&K₂). intros. split.
    { introv M. xchange M. xchange (K₂ Q₁ Q₂). }
    { introv M. applys K₁. applys M. } }
Qed.

End QwandEquiv.
```

## 역사적 배경
%%%
tag := "Wand-lab271"
number := false
%%%

마법 지팡이는 분리 논리의 아주 초창기에 도입된 연산자입니다. 논리적 관점에서는 이 연산자가 있는 것이 전적으로 타당합니다. 하지만 실용적인 관점에서는 마법 지팡이가 어떻게 명세와 증명을 단순하게 만들 수 있는지가 늘 분명하지는 않았습니다. CFML-1.0의 경험은 마법 지팡이 연산자를 전혀 쓰지 않고도 검증 프레임워크를 개발하고 수천 줄에 이르는 고급 자료 구조와 알고리즘을 검증할 수 있음을 보여 줍니다. 그렇지만 마법 지팡이는 (1) 분기 프레임 규칙과 (2) 최약 사전 조건 스타일의 추론 규칙에서 활용될 때 그 진가를 드러냅니다.

분기 프레임 규칙의 아이디어는 {anchorRef "Bib-Krishnaswami_2c_-Birkedal_2c__and_Aldrich_2010"}[\[Krishnaswami, Birkedal, and Aldrich 2010\]]에서 도입되었습니다. 이 장에서 정식화한 것과 같은 일반적인 진술은 {anchorRef "Bib-Hobor-and_Villard_2013"}[\[Hobor and Villard 2013\]]이 제안했습니다. 이 규칙은 이후 특히 Iris 프레임워크를 통해 널리 알려졌습니다.

```coq
(* 2026-08-24 10:09 *)
```

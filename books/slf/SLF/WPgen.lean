import VersoManual
import SFVerso
import SLF.WPgen.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "WPgen: 최약 사전 조건 생성기" =>
%%%
tag := "WPgen"
file := "WPgen"
number := false
%%%

```coq (links := 1)
Set Implicit Arguments.
From SLF Require Import WPsem.

Implicit Types f : var.
Implicit Types b : bool.
Implicit Types v : val.
Implicit Types h : heap.
Implicit Types P : Prop.
Implicit Types H : hprop.
Implicit Types Q : val→hprop.
```

# 첫 번째 훑어보기
%%%
tag := "WPgen-lab307"
file := "First-Pass"
number := false
%%%

앞 장에서는 항 `t`의 주어진 사후 조건 `Q`에 대한 최약 사전 조건을 기술하기 위해 `wp`라는 술어를 도입했습니다.

최약 사전 조건 `wp`는 `H` `==>` `wp` `t` `Q`가 `triple` `t` `H` `Q`와 필요충분조건이라는 동치로 특징지어졌습니다. 그리고 다음과 같은 "wp 스타일" 추론 규칙들을 증명했습니다.

```coq
wp t₁ (fun r ⇒ wp t₂ Q) ==> wp (trm_seq t₁ t₂) Q
```

이 장에서는 항의 최약 사전 조건을 _계산하는_ 함수 `wpgen`을 도입합니다.

`wpgen` `t` `Q`의 값은 항 `t`의 구조에 대해 재귀적으로 정의되며, `wp` `t` `Q`와 논리적으로 동치인 식을 계산합니다. `wp`와 `wpgen`의 근본적인 차이는, `wp` `t` `Q`가 추론 규칙을 적용해서 추론해야 하는 술어인 반면 `wpgen` `t` `Q`는 그 정의를 _펼치기만_ 하면 추론할 수 있는 술어라는 점입니다. (이 문장은 장을 더 읽어 나가면 아마 더 잘 이해될 것입니다.)

`wp`와 `wpgen`의 또 다른 핵심적인 차이는 `wpgen`이 만들어 내는 식이 더 이상 프로그램 구문을 참조하지 않는다는 점입니다. 특히 `wp` `t` `Q` 꼴의 진술에서 항 `t`에 등장하는 모든 프로그램 변수는 `wpgen` `t` `Q`를 계산할 때 Rocq 변수로 바뀝니다. 프로그램 변수를 없애면 얻는 이점은, `wpgen`이 만들어 내는 식을 다룰 때 `subst` `x` `v` `t₂` 꼴의 치환을 단순화할 필요가 없다는 것입니다. 대신 Rocq의 베타 축약 메커니즘이 Rocq 변수에 대한 치환을 자동으로 수행해 줍니다.

독자 중에는 "최약 사전 조건 생성기"라는 용어를 접해 본 분도 있을 것입니다. 그런 생성기는 모든 함수 명세와 루프 불변식이 주석으로 달린 프로그램을 입력으로 받아, 코드가 실제로 그 논리적 주석을 만족한다는 결론을 내리기 위해 검사해야 하는 증명 의무들의 집합을 만들어 냅니다. 반면 `wpgen`이 계산하는 최약 사전 조건은 어떠한 명세나 불변식과도 무관하게 코드 조각에 적용됩니다. 더 정확히 말하면, `wpgen` `t` `Q`를 계산할 때 사후 조건 `Q`는 추상적인 변수로 취급됩니다.

큰 그림에서 보면, `wpgen`은 분리 논리에서 대화형 증명을 수행하는 사용자 경험을 매끄럽게 만드는 핵심 요소입니다. 이 과정의 처음 두 장에서 소개한 x-택틱들은 `wpgen`을 바탕으로 만들어졌습니다. 이 장에서 보일 내용은 다음과 같습니다.

* `wpgen` `t` `Q`를 Rocq의 재귀 함수로 정의하는 방법,

* 이 정의에 프레임 규칙 지원을 통합하는 방법,

* `wpgen`을 사용해 실제 증명을 수행하는 방법.

"첫 번째 훑어보기" 절의 나머지 부분에서는 `wpgen`을 구성하는 단계들을 큰 그림에서 둘러봅니다. 형식적 정의와 x-택틱의 구성은 그다음의 "더 자세히" 절에서 다룹니다. 지역 함수의 처리는 "선택 사항" 절에서 소개합니다.

이 장은 아마 이 과정에서 가장 기술적인 장일 것입니다. 장 전체를 따라가기 어렵다면 "첫 번째 훑어보기" 절을 마친 뒤 어느 시점에서든 다음 장으로 넘어가도 괜찮습니다.

## `wpgen`의 기본 구조
%%%
tag := "WPgen-lab308"
number := false
%%%

첫 근사로서, `wpgen` `t` `Q`는 인자 `t`에 대해 패턴 매칭을 하여 각 경우에 알맞은 힙 술어를 만들어 내는 재귀 함수로 정의됩니다. 이 정의는 `wp`의 추론 규칙들을 어느 정도 흉내 냅니다. 먼저 정의의 틀을 보이고 나서 설명하겠습니다.

```coq
Fixpoint wpgen (t:trm) (Q:val→hprop) : hprop :=
  match t with
  | trm_val v ⇒ Q v
  | trm_var x ⇒ \[False]
  | trm_app v₁ v₂ ⇒ \∃ H, H \* \[triple t H Q]
  | trm_let x t₁ t₂ ⇒ wpgen t₁ (fun v ⇒ wpgen (subst x v t₂) Q)
  ...
  end.
```

앞 장에서 규칙 `wp_val`이 `Q` `v`가 `wp` `(trm_val` `v)` `Q`를 함축한다고 단언했음을 떠올려 봅시다. 그런데 `wpgen` `(trm_val` `v)` `Q`는 바로 `Q` `v`로 정의됩니다.

마찬가지로, 규칙 `wp_let`이 `wp` `t₁` `(fun` `v` `⇒` `wp` `(subst` `x` `v` `t₂)` `Q)`가 `wp` `(trm_let` `x` `t₁` `t₂)` `Q`를 함축한다고 단언했음을 떠올려 봅시다. 그런데 `wpgen`의 정의에서 `wpgen` `(trm_let` `x` `t₁` `t₂)` `Q`는 `wpgen` `t₁` `(fun` `v` `⇒` `wpgen` `(subst` `x` `v` `t₂)` `Q)`로 정의됩니다. 즉 `wp_let`에 나오는 식에서 `wp`를 `wpgen`으로 바꾸기만 한 식입니다.

흥미로운 경우는 `wgen` `(trm_var` `x)` `Q`입니다. 변수는 막힌 항에 해당하므로 변수에 대해 추론하는 `wp` 규칙은 없습니다. `wgen` `(trm_var` `x)` `Q`를 유도할 수 없다는 사실을 반영하기 위해 이를 `\[False]`로 정의합니다.

마지막 핵심 경우는 함수 호출입니다. 함수 적용 `trm_app` `v₁` `v₂`로 이루어진 항 `t`를 생각해 봅시다. `wpgen` `(trm_app` `t₁` `t₂)` `Q`는 어떻게 정의해야 할까요? 이것은 함수 호출 `trm_app` `t₁` `t₂`가 `H`를 사전 조건으로, `Q`를 사후 조건으로 받아들이는 힙 술어(이를 `H`라고 부릅시다)로 정의되어야 합니다. 다시 말해 `wpgen` `(trm_app` `t₁` `t₂)` `Q`의 정의는 `triple` `t` `H` `Q`가 성립하는 힙 술어 `H`로 이루어져야 합니다. 이 `H`가 무엇이어야 하는지는 모르므로 그냥 존재 양화합니다. 이로써 `wpgen` `(trm_app` `t₁` `t₂)` `Q`의 정의가 왜 `\∃` `H,` `H` `\*` `\[triple` `t` `H` `Q]`여야 하는지 짐작할 수 있습니다.

`wpgen`의 실제 정의를 얻으려면 위의 정의를 네 단계에 걸쳐 다듬어야 합니다.

## 1단계: 항에 대한 재귀 함수로서의 `wpgen`
%%%
tag := "WPgen-lab309"
number := false
%%%

첫 번째 단계에서는 정의가 구조적으로 재귀하도록 수정합니다. 실제로 위의 정의에서 재귀 호출 `wpgen` `(subst` `x` `v` `t₂)`는 `trm_let` `x` `t₁` `t₂`의 진부분항에 대해 이루어지지 않으므로, Rocq는 이 정의를 지금 모습 그대로는 거부합니다.

이 문제를 해결하기 위해 정의를 `wpgen` `E` `t` `Q` 꼴로 바꿉니다. 여기서 `E`는 변수에 값을 바인딩하는 연관 리스트를 나타냅니다. 의도는 `wpgen` `E` `t` `Q`가 `t`에 `E`의 모든 바인딩을 치환해서 얻은 항의 최약 사전 조건을 계산하게 하는 것입니다. 이 항은 연산 `isubst` `E` `t`로 기술되며, 이 연산은 이 장의 뒷부분에서 형식적으로 정의합니다.

수정된 정의는 다음과 같습니다. `trm_let` `x` `t₁` `t₂`를 순회할 때 문맥 `E`가 `(x,v)::E`로 확장되는 방식을 눈여겨보세요. 또한 변수 `x`에 도달했을 때 `x`에 바인딩된 값을 되찾기 위해 문맥 `E`에서 `x`를 조회하는 방식도 눈여겨보세요.

```coq
Fixpoint wpgen (E:ctx) (t:trm) (Q:val→hprop) : hprop :=
  match t with
  | trm_val v ⇒ Q v
  | trm_var x ⇒
       match lookup x E with
       | Some v ⇒ Q v
       | None ⇒ \[False]
       end
  | trm_app v₁ v₂ ⇒ \∃ H, H \* \[triple (isubst E t) H Q]
  | trm_let x t₁ t₂ ⇒ wpgen E t₁ (fun v ⇒ wpgen ((x,v)::E) t₂ Q)
  ...
  end.
```

## 2단계: 항에 대해 먼저 매칭하도록 다시 쓴 `wpgen`
%%%
tag := "WPgen-lab310"
number := false
%%%

두 번째 단계에서는 사후 조건을 인자로 받는 `fun` `(Q:val→hprop)`를 옮겨 패턴 매칭의 각 경우 안에 넣도록 정의를 약간 손봅니다. `wpgen` `E` `t`를 `Q`에 대해 아무것도 모른 채로 계산할 수 있다는 점을 명시적으로 드러내려는 것입니다. 아래 정의에서 `formula`는 타입 `(val→hprop)->hprop`의 약칭이며, 이는 `wpgen` `E` `t`의 타입입니다.

```coq
Fixpoint wpgen (E:ctx) (t:trm) : formula :=
  match t with
  | trm_val v ⇒  fun (Q:val→hprop) ⇒ Q v
  | trm_var x ⇒  fun (Q:val→hprop) ⇒
       match lookup x E with
       | Some v ⇒ Q v
       | None ⇒ \[False]
       end
  | trm_app t₁ t₂ ⇒ fun (Q:val→hprop) ⇒
                        \∃ H, H \* \[triple (isubst E t) H Q]
  | trm_let x t₁ t₂ ⇒ fun (Q:val→hprop) ⇒
                          wpgen E t₁ (fun v ⇒ wpgen ((x,v)::E) t₂ Q)
  ...
  end.
```

## 3단계: 보조 정의로 다시 쓴 `wpgen`
%%%
tag := "WPgen-lab311"
number := false
%%%

세 번째 단계에서는 `wpgen`의 출력을 읽기 쉽게 만들기 위해 보조 정의들을 도입합니다. 예를 들어 `wpgen_val` `v`를 `fun` `(Q:val→hprop)` `⇒` `Q` `v`의 약칭으로 둡니다. 마찬가지로 `wpgen_let` `F₁` `F₂`를 `fun` `(Q:val→hprop)` `⇒` `F₁` `(fun` `v` `⇒` `F₂` `Q)`의 약칭으로 둡니다. 여기서 `v`는 `F₂`에 나타날 수 있습니다. 이 보조 정의들을 사용하면 `wpgen`의 정의를 다음과 같이 다시 쓸 수 있습니다.

```coq
Fixpoint wpgen (E:ctx) (t:trm) : formula :=
  match t with
  | trm_val v ⇒ wpgen_val v
  | trm_var x ⇒ wpgen_var E x
  | trm_app t₁ t₂ ⇒ wpgen_app (isubst E t)
  | trm_let x t₁ t₂ ⇒ wpgen_let (wpgen E t₁) (fun v ⇒ wpgen ((x,v)::E) t₂)
  ...
  end.
```

`wpgen`을 위해 도입한 각 보조 정의에는 `wpgen`의 출력을 보기 좋게 표시해 주는 전용 표기법이 딸려 있습니다. 예를 들어 표기법 `Let'` `v` `:=` `F₁` `in` `F₂`는 `wpgen_let` `F₁` `(fun` `v` `⇒` `F₂)`를 나타냅니다. 이 표기법 덕분에, `trm` 타입의 Rocq 식인 소스 항 `Let` `x` `:=` `t₁` `in` `t₂`에 대해 `wpgen`을 계산한 결과는 `Let'` `x` `:=` `F₁` `in` `F₂`로 표시되는 `formula` 타입의 Rocq 식이 됩니다.

이러한 보조 정의와 표기법 덕분에, `wpgen`이 출력으로 내놓는 식은 입력으로 주어진 소스 항과 거의 똑같이 읽힙니다. 처음 두 장({ref "Basic"}[Basic]과 {ref "Repr"}[Repr])에서 보았듯이, 그 이점은 증명 의무를 그것이 생겨난 소스 코드와 쉽게 연결 지을 수 있다는 것입니다.

## 4단계: 구조 규칙 지원을 덧붙인 `wpgen`
%%%
tag := "WPgen-lab312"
number := false
%%%

네 번째 단계에서는 `wpgen`의 정의를 다듬어, 논리의 구조 규칙들, 즉 프레임 규칙과 귀결 규칙을 적용하는 것을 정의 자체가 지원하도록 만듭니다. 이를 위해 `mkstruct`라는 술어를 공들여 만들고, 이를 모든 재귀 호출을 포함한 모든 `wpgen` 호출의 출력 맨 앞에 끼워 넣습니다. 다시 말해 이후의 `wpgen` 정의는 다음과 같은 구조를 가집니다.

```coq
Fixpoint wpgen (E:ctx) (t:trm) : formula :=
  mkstruct (match t with
            | trm_val v ⇒ ...
            | ...
            end).
```

지금 단계에서 자세히 들어가지는 않겠지만, 술어 `mkstruct`는 앞 장에서 소개한 wp 스타일의 귀결-프레임 규칙 `wp_conseq_frame`의 본질을 담아낸 `formula→formula` 타입의 함수입니다. 이 규칙은 `Q₁` `\*+` `H` `===>` `Q₂`이면 `(wp` `t` `Q₁)` `\*` `H` `==>` `(wp` `t` `Q₂)`임을 단언합니다.

이것으로 `wpgen`의 정의를 향한 짧은 여정을 마칩니다. 실제로 증명을 수행하려면, 사용자가 `wpgen`이 만들어 내는 식을 다루는 것을 돕기 위해 보조정리들을 진술하고 "x-택틱"들을 정의하는 일이 남아 있습니다. 결국 최종 사용자는 처음 두 장에서처럼 "x-택틱"만 다루면 되고, `wpgen`이 어떻게 정의되었는지 이해할 필요는 전혀 없습니다.

"더 자세히" 절에서는 위 요약에서 제시한 네 단계를 하나씩 다시 짚되, 관련된 모든 Rocq 정의를 자세히 설명합니다.

# 더 자세히
%%%
tag := "WPgen-lab313"
file := "More-Details"
number := false
%%%

## 항 구성자별 `wpgen`의 정의
%%%
tag := "WPgen-lab314"
number := false
%%%

함수 `wpgen`은 `wp`와 같은 의미를 가지는 힙 술어를 계산합니다. 본질적으로 `wpgen`은 `wp`와 마찬가지로 항 `t`와 사후 조건 `Q`를 받아 힙 술어를 만들어 내는 재귀 함수의 꼴을 띱니다. 이 함수는 재귀적으로 정의되며, 그 결과는 항 `t`의 구조에 따라 정해집니다. 본질적으로 `wpgen`의 정의는 다음과 같은 모양입니다.

```coq
Fixpoint wpgen (t:trm) (Q:val→hprop) : hprop :=
  match t with
  | trm_val v ⇒ ..
  | trm_seq t₁ t₂ ⇒ ..
  | trm_let x t₁ t₂ ⇒ ..
  | trm_var x ⇒ ..
  | trm_app t₁ t₂ ⇒ ..
  | trm_fun x t₁ ⇒ ..
  | trm_fix f x t₁ ⇒ ..
  | trm_if v₀ t₁ t₂ ⇒ ..
  end.
```

첫 번째 목표는 각 항 생성자에 대해 점으로 비워 둔 부분을 어떻게 채울지 알아내는 것입니다. 이때 길잡이가 되는 것은 `wpgen`의 건전성 정리이며, 그 꼴은 다음과 같습니다.

```coq
wpgen t Q ==> wp t Q
```

이 함축은 특히 `H` `==>` `wpgen` `t` `Q` 꼴의 진술을 증명할 수 있다면 그로부터 `H` `==>` `wp` `t` `Q`를 유도할 수 있음을 단언합니다. 후자는 `triple` `t` `H` `Q`와도 동치입니다. 따라서 `wpgen`은 삼중쌍을 증명하기 위한 실용적인 도구로 볼 수 있습니다.

반대 방향의 함의, 즉 `wp` `t` `Q` `==>` `wpgen` `t` `Q`는 완전성 정리에 해당합니다. 완전성은 이 과정의 범위를 벗어납니다. 이 장의 끝에 있는 역사적 배경 절에 이 문제에 대한 몇 가지 언급이 있습니다.

### 값에 대한 `wpgen`의 정의
%%%
tag := "WPgen-lab315"
number := false
%%%

먼저 값 `v`의 경우를 생각해 봅시다. 최약 사전 조건 스타일로 쓴 값에 대한 추론 규칙을 떠올려 봅시다.

```coq (links := 2)
Parameter wp_val : ∀ v Q,
  Q v ==> wp (trm_val v) Q.
```

`wpgen`의 건전성 정리가 성립하려면 함축 `wpgen` `(trm_val` `v)` `Q` `==>` `wp` `(trm_val` `v)` `Q`가 성립해야 합니다.

규칙 `wp_val`에 따르면, 이 함축을 만족시키려면 `wpgen` `(trm_val` `v)` `Q`를 `Q` `v`로 정의하는 것으로 충분합니다.

구체적으로, 첫 번째 점들을 다음과 같이 채웁니다.

```coq
Fixpoint wpgen (t:trm) (Q:val→hprop) : hprop :=
  match t with
  | trm_val v ⇒ Q v
  ...
```

### 함수에 대한 `wpgen`의 정의
%%%
tag := "WPgen-lab316"
number := false
%%%

함수 정의 `trm_fun` `x` `t`의 경우를 생각해 봅시다. 함수에 대한 `wp` 추론 규칙은 값에 대한 규칙과 매우 비슷했음을 떠올려 봅시다.

```coq (links := 3)
Parameter wp_fun : ∀ x t₁ Q,
  Q (val_fun x t₁) ==> wp (trm_fun x t₁) Q.
```

이 규칙을 따라 `wpgen` `(trm_fun` `x` `t₁)` `Q`를 `Q` `(val_fun` `x` `t₁)`으로 정의합니다. 재귀 함수도 마찬가지로 `wpgen` `(trm_fix` `f` `x` `t₁)` `Q`를 `Q` `(val_fix` `f` `x` `t₁)`으로 정의합니다.

```coq
Fixpoint wpgen (t:trm) (Q:val→hprop) : hprop :=
  match t with
  ...
  | trm_fun x t₁   ⇒ Q (val_fun x t₁)
  | trm_fix f x t₁ ⇒ Q (val_fix f x t₁)
  ...
```

여기서 흥미로운 질문이 생깁니다. 왜 `wpgen` `(trm_fun` `x` `t₁)` `Q`는 `t₁`에 대해 `wpgen`을 재귀 호출하지 않을까요? 긴 답은 이 장의 마지막 절(모듈 `WPgenRec`)에서 자세히 다룹니다. 짧게 답하면 다음과 같습니다.

* 지역 함수의 본문으로 재귀해 들어가는 것이 기술적으로 꼭 필요하지는 않습니다. 재귀하지 않아도 사용자가 지역 함수에 대해 추론하는 능력을 잃지 않는다는 뜻에서 그렇습니다.

* 그래도 지역 함수의 본문으로 재귀해 들어가는 것은 흥미로울 수 있습니다. 사용자가 지역 함수마다 일일이 택틱 `xwp`를 직접 호출해야 하는 수고를 덜어 줄 수 있기 때문입니다.

### 순차에 대한 `wpgen`의 정의
%%%
tag := "WPgen-lab317"
number := false
%%%

순차 `trm_seq` `t₁` `t₂`에 대한 `wp` 추론 규칙을 떠올려 봅시다.

```coq (links := 4)
Parameter wp_seq : ∀ t₁ t₂ Q,
  wp t₁ (fun v ⇒ wp t₂ Q) ==> wp (trm_seq t₁ t₂) Q.
```

의도는 `wpgen`이 `wp`와 같은 의미론을 가지게 하는 것입니다. 따라서 `wpgen` `(trm_seq` `t₁` `t₂)` `Q`의 정의는 `wp` `t₁` `(fun` `v` `⇒` `wp` `t₂` `Q)`와 비슷한 모양일 것으로 기대합니다.

그래서 `wpgen` `(trm_seq` `t₁` `t₂)` `Q`를 `wpgen` `t₁` `(fun` `v` `⇒` `wpgen` `t₂` `Q)`로 정의합니다. `wpgen`의 정의는 다음과 같이 확장됩니다.

```coq
Fixpoint wpgen (t:trm) (Q:val→hprop) : hprop :=
  match t with
  ...
  | trm_seq t₁ t₂ ⇒ wpgen t₁ (fun v ⇒ wpgen t₂ Q)
  ...
```

### let 바인딩에 대한 `wpgen`의 정의
%%%
tag := "WPgen-lab318"
number := false
%%%

let 바인딩의 경우는 순차의 경우와 비슷하지만 치환이 관여한다는 점이 다릅니다. `wp` 규칙을 떠올려 봅시다.

```coq (links := 5)
Parameter wp_let : ∀ x t₁ t₂ Q,
  wp t₁ (fun v ⇒ wp (subst x v t₂) Q) ==> wp (trm_let x t₁ t₂) Q.
```

점들을 다음과 같이 채웁니다.

```coq
Fixpoint wpgen (t:trm) (Q:val→hprop) : hprop :=
  match t with
  ...
  | trm_let x t₁ t₂ ⇒ wpgen t₁ (fun v ⇒ wpgen (subst x v t₂) Q)
  ...
```

위 정의에서 두 번째 재귀 호출은 `t`의 진부분항이 아닌 `subst` `x` `v` `t₂`에 대해 이루어진다는 점에 유의하세요. 앞에서 설명했듯이, 이런 재귀 패턴 때문에 치환의 계산을 재귀의 리프까지 미루기 위한 치환 문맥(`E`로 적습니다)을 도입하게 됩니다.

### 변수에 대한 `wpgen`의 정의
%%%
tag := "WPgen-lab319"
number := false
%%%

프로그램 변수에 대한 삼중쌍을 증명하는, 즉 `triple` `(trm_var` `x)` `H` `Q`를 증명하는 추론 규칙은 본 적이 없습니다. 실제로 `trm_var` `x`는 막힌 항입니다. 이를 실행해도 출력이 나오지 않습니다. 물론 소스 항에는 프로그램 변수가 들어 있을 수 있지만, 실행이 이 변수들에 도달하기 전에 모두 치환되어 사라져야 합니다.

함수 `wpgen`의 경우, let 바인딩으로 바인딩된 변수는 그 let 바인딩 구문을 순회하는 동안 치환됩니다. 따라서 `wpgen`이 자유 변수에 도달했다면, 그 변수는 원래부터 어디에도 바인딩되지 않은 자유 변수였다는 뜻이고, 따라서 처음 주어진 소스 항이 올바르지 않았다는 뜻입니다.

하지만 `triple` `(trm_var` `x)` `H` `Q`에 대한 추론 규칙도, `H` `==>` `wp` `(trm_var` `x)` `Q`에 대한 추론 규칙도 없다고 해서, `wpgen` `(trm_var` `x)` `Q`에 의미 있는 정의를 주지 않아도 되는 것은 아닙니다. 이 정의는 이런 경우가 일어나서는 안 된다는 사실을 담아내야 합니다. 힙 술어 `\[False]`가 이 의도를 적절히 담아냅니다.

```coq
Fixpoint wpgen (t:trm) (Q:val→hprop) : hprop :=
  match t with
  ...
  | trm_var x ⇒ \[False]
  ...
```

참고: \\`False`를 사용하는 것은, 기술적으로는 `False`를 사전 조건으로 하여 자유 변수에 대한 분리 논리 규칙을 진술할 수도 있었다는 사실을 반영합니다. 이 규칙을 제시하는 방법은 세 가지가 있습니다.

```coq (links := 6)
Lemma wp_var : ∀ x Q,
  \[False] ==> wp (trm_var x) Q.
Proof using. intros. intros h Hh. destruct (hpure_inv Hh). false. Qed.

Lemma triple_var : ∀ x H Q,
  False →
  triple (trm_var x) H Q.
Proof using. intros. false. Qed.

Lemma triple_var' : ∀ x Q,
  triple (trm_var x) \[False] Q.
Proof using. intros. rewrite <- wp_equiv. applys wp_var. Qed.
```

이 규칙들은 모두 올바르지만, 전혀 쓸모가 없습니다.

### 함수 적용에 대한 `wpgen`의 정의
%%%
tag := "WPgen-lab320"
number := false
%%%

A-정규형인 적용, 즉 `trm_app` `v₁` `v₂` 꼴의 적용을 생각해 봅시다. 앞에서 `trm_app` `(val_fun` `x` `t₁)` `v₂`처럼 이미 알려진 함수의 적용에 대해 추론하는 `wp` 스타일 규칙들을 보았습니다. 하지만 보통 함수 `v₁`은 `triple`로 명세된 함수입니다. (`v₁`이 원시 함수이거나 함수 인자로 들어온 것이라면, `v₁`이 `val_fun` `x` `t₁` 모양이라는 보장조차 없을 수 있습니다.)

따라서 적용 `trm_app` `v₁` `v₂`에 대해서는 `triple` `(trm_app` `v₁` `v₂)` `H` `Q` 꼴의 삼중쌍을 제시하는 방식으로 추론하고자 합니다. 이 장의 앞부분에서 내비쳤듯이, `wpgen` `(trm_app` `t₁` `t₂)` `Q`의 정의는 `triple` `(trm_app` `v₁` `v₂)` `H` `Q`가 성립하는 어떤 힙 술어 `H`에 대응해야 합니다.

이 직관을 형식화한 식은 다음과 같습니다.

```coq
Fixpoint wpgen (t:trm) (Q:val→hprop) : hprop :=
  match t with
  ...
  | trm_app t₁ t₂ ⇒ ∃ H, H \* \[triple t H Q]
  ...
```

또 다른 방법은 `wpgen` `(trm_app` `t₁` `t₂)` `Q`를 `wp` `(trm_app` `t₁` `t₂)` `Q`로 정의하는 것입니다. 다시 말해 함수 적용에 대한 `wpgen`을 정의할 때 `wp`의 의미론적 정의로 되돌아갈 수도 있습니다.

```coq
Fixpoint wpgen (t:trm) (Q:val→hprop) : hprop :=
  match t with
  ...
  | trm_app t₁ t₂ ⇒ wp t Q
  ...
```

하지만 관례상 명세는 술어 `triple`로 표현하기 때문에, 이 정의를 쓰면 매번 `wp`를 `triple`로 변환해야 합니다.

참고: 이 과정 전체에서 항은 A-정규형으로 쓰여 있다고 가정합니다. 그럼에도 A-정규형이 아닌 항에 대해서도 `wpgen`을 정의해야 합니다. 한 가지 방법은 그런 항을 모두 `\[False]`로 보내는 것입니다. 하지만 `t₁`과 `t₂`가 둘 다 값은 아닌 `trm_app` `t₁` `t₂` 꼴의 적용이라 하더라도, `wpgen` `(trm_app` `t₁` `t₂))`를 `wp` `(trm_app` `t₁` `t₂)`로 정의하는 것은 여전히 올바릅니다. 따라서 `wpgen`의 정의에서 `trm_app`의 인자가 실제로 값인지 굳이 검사할 필요는 없습니다.

### 조건문에 대한 `wpgen`의 정의
%%%
tag := "WPgen-lab321"
number := false
%%%

마지막으로 if 문을 생각해 봅시다. Rocq 조건문을 사용해 진술한 `wp` 스타일 추론 규칙을 떠올려 봅시다.

```coq (links := 7)
Parameter wp_if : ∀ (b:bool) t₁ t₂ Q,
  (if b then (wp t₁ Q) else (wp t₂ Q)) ==> wp (trm_if (val_bool b) t₁ t₂) Q.
```

보통 소스 프로그램에는 `trm_if` `(trm_var` `x)` `t₁` `t₂` 같은 조건문이 있을 수 있고, 이것은 `x`에 대한 치환을 거치면 `val` 타입의 어떤 추상적인 값 `v`에 대해 `trm_if` `(trm_val` `v)` `t₁` `t₂`가 됩니다. 하지만 여기서는 타입이 잘못되었을 수도 있는 프로그램을 다루고 있으므로, 일반적으로 이 값이 불리언 값이라는 것을 알지 못합니다. 따라서 `v₀`이 모양을 알 수 없는 값일 수 있는 `trm_if` `(trm_val` `v₀)` `t₁` `t₂` 꼴의 모든 if 문에 대해 `wpgen`을 정의해야 합니다.

하지만 위에서 진술한 추론 규칙 `wp_if`의 우변은 `wp` `(trm_if` `(val_bool` `b)` `t₁` `t₂)` `Q` 꼴입니다. 이 규칙은 `trm_if`의 첫 번째 인자가 구문적으로 불리언 값 `b`일 때만 적용됩니다. 이 불일치를 해소하기 위해, 항 `trm_if` `t₀` `t₁` `t₂`에 대한 `wpgen`의 정의는 `t₀` `=` `trm_val` `(val_bool` `b)`를 만족하는 불리언 값 `b`를 존재 양화합니다. 이렇게 하면 `t₀`이 불리언 값이 아닐 때 `wpgen` `(trm_if` `t₀` `t₁` `t₂)` `Q`는 `\[False]`와 동치가 됩니다. 반대로 `t₀`이 `val_bool` `b` 꼴이라면, `b`에 대해 경우 분석을 하여 `b`의 값에 따라 `wpgen` `t₁` `Q`와 `wpgen` `t₂` `Q` 중 하나로 갈라 갈 수 있습니다.

형식적 정의는 다음과 같습니다.

```coq
Fixpoint wpgen (t:trm) (Q:val→hprop) : hprop :=
  match t with
  ...
  | trm_if t₀ t₁ t₂ ⇒
      \∃ (b:bool), \[t₀ = trm_val (val_bool b)]
        \* (if b then (wpgen t₁) Q else (wpgen t₂) Q)
  ...
```

### 지금까지의 정의 요약
%%%
tag := "WPgen-lab322"
number := false
%%%

요약하면, 지금까지 다음과 같이 정의했습니다.

```coq
Fixpoint wpgen (t:trm) (Q:val→hprop) : hprop :=
  match t with
  | trm_val v ⇒ Q v
  | trm_fun x t₁ ⇒ Q (val_fun x t)
  | trm_fix f x t₁ ⇒ Q (val_fix f x t)
  | trm_seq t₁ t₂ ⇒ wpgen t₁ (fun v ⇒ wpgen t₂ Q)
  | trm_let x t₁ t₂ ⇒ wpgen t₁ (fun v ⇒ wpgen (subst x v t₂) Q)
  | trm_var x ⇒ \[False]
  | trm_app t₁ t₂ ⇒ ∃ H, H \* \[triple t H Q]
  | trm_if t₀ t₁ t₂ ⇒
      \∃ (b:bool), \[t₀ = trm_val (val_bool b)]
        \* (if b then (wpgen t₁) Q else (wpgen t₂) Q)
  end.
```

앞에서 지적했듯이, 이 정의는 재귀 호출 `wpgen` `(subst` `x` `v` `t₂)` `Q` 때문에 구조적으로 재귀하지 않으므로 Rocq가 받아들이지 않습니다. 다음 단계에서는 이 문제를 해결합니다.

## `wpgen`으로 계산하기
%%%
tag := "WPgen-lab323"
number := false
%%%

`wpgen`을 구조적으로 재귀하게 만들기 위한 아이디어는 치환을 재귀의 리프까지 미루는 것입니다. 이를 위해 수행해야 할 치환들을 기록하는 치환 문맥(`E`로 적습니다)을 도입합니다. 구체적으로, 함수를 `wpgen` `E` `t` 꼴로 바꿉니다. 여기서 `E`는 변수에서 값으로 가는 바인딩들의 리스트를 나타냅니다. 의도는 `wpgen` `E` `t`가 항 `isubst` `E` `t`의 최약 사전 조건을 계산하게 하는 것이며, `isubst` `E` `t`는 항 `t` 안에 E의 모든 바인딩을 치환한 결과를 나타냅니다.

### 문맥
%%%
tag := "WPgen-lab324"
number := false
%%%

문맥 `E`는 변수와 값을 연관 짓는 연관 리스트로 표현합니다. 모든 값은 닫혀 있다는 것, 즉 자유 변수가 없다는 것을 떠올려 봅시다.

```coq (links := 8)
Definition ctx : Type := list (var * val).
```

`isubst` `E` `t`로 적는 "반복 치환" 연산은 문맥 `E`의 _모든_ 바인딩을 항 `t`에 치환하는 것을 기술합니다.

구현은 표준적입니다. 이 함수는 항을 재귀적으로 순회하다가 변수에 도달하면 문맥 `E`에서 조회를 수행합니다. 이 연산은 변수 가림(shadowing)을 존중하도록 주의해야 합니다. 이를 위해 변수 `x`의 바인더를 지날 때는 `E`에 이미 있을 수 있는 `x`의 모든 출현을 제거합니다.

`isubst`의 형식적 정의에는 연관 리스트에 대한 두 보조 함수, 즉 조회와 제거가 쓰입니다. 연관 리스트에 대한 연산 `lookup` `x` `E`의 정의는 표준적입니다. 이 연산은 값의 옵션을 반환합니다.

```coq (links := 9)
Fixpoint lookup (x:var) (E:ctx) : option val :=
  match E with
  | nil ⇒ None
  | (y,v)::E₁ ⇒ if var_eq x y
                   then Some v
                   else lookup x E₁
  end.
```

`rem` `x` `E`로 적는 제거 연산의 정의도 표준적입니다. 이 연산은 걸러 낸 문맥을 반환합니다.

```coq (links := 10)
Fixpoint rem (x:var) (E:ctx) : ctx :=
  match E with
  | nil ⇒ nil
  | (y,v)::E₁ ⇒
      let E₁' := rem x E₁ in
      if var_eq x y then E₁' else (y,v)::E₁'
  end.
```

그러면 연산 `isubst` `E` `t`의 정의를 항 `t`에 대한 재귀 함수로 표현할 수 있습니다. 변수 `x`에 도달하면 `lookup` `x` `E`를 호출하고, 이름 `x`에 대한 바인딩을 지날 때는 `rem` `x` `E`를 호출합니다.

```coq (links := 11)
Fixpoint isubst (E:ctx) (t:trm) : trm :=
  match t with
  | trm_val v ⇒
       v
  | trm_var x ⇒
       match lookup x E with
       | None ⇒ t
       | Some v ⇒ v
       end
  | trm_fun x t₁ ⇒
       trm_fun x (isubst (rem x E) t₁)
  | trm_fix f x t₁ ⇒
       trm_fix f x (isubst (rem x (rem f E)) t₁)
  | trm_app t₁ t₂ ⇒
       trm_app (isubst E t₁) (isubst E t₂)
  | trm_seq t₁ t₂ ⇒
       trm_seq (isubst E t₁) (isubst E t₂)
  | trm_let x t₁ t₂ ⇒
       trm_let x (isubst E t₁) (isubst (rem x E) t₂)
  | trm_if t₀ t₁ t₂ ⇒
       trm_if (isubst E t₀) (isubst E t₁) (isubst E t₂)
  end.
```

참고: 단항 치환 `subst`를 `E`의 바인딩 리스트에 대해 반복 적용하는 방식으로 치환을 정의할 수도 있습니다. 하지만 이 대안은 덜 효율적인 함수를 낳고, 증명도 더 복잡해집니다.

이제 다시 쓴 `wpgen` `E` `t`의 정의를 경우별로 제시합니다. 이 정의들 전체에 걸쳐, `wpgen` `E` `t`는 `isubst` `E` `t`의 최약 사전 조건으로 해석된다는 점을 기억하세요.

### let 바인딩의 경우
%%%
tag := "WPgen-lab325"
number := false
%%%

함수 `wpgen`은 let 바인딩을 지날 때 치환을 즉시 수행하는 대신 현재 문맥을 확장하기만 합니다. 구체적으로, `wpgen` `E` `(trm_let` `x` `t₁` `t₂)`를 호출하면 `wpgen` `((x,v)::E)` `t₂`가 재귀 호출됩니다. 해당 정의는 다음과 같습니다.

```coq
Fixpoint wpgen (E:ctx) (t:trm) : formula :=
  mkstruct (match t with
    ...
    | trm_let x t₁ t₂ ⇒ fun Q ⇒
         (wpgen E t₁) (fun v ⇒ wpgen ((x,v)::E) t₂)
    ...
    ) end.
```

### 변수의 경우
%%%
tag := "WPgen-lab326"
number := false
%%%

`wpgen`은 변수에 도달하면 문맥 `E` 안에서 변수 `x`에 대한 바인딩을 찾습니다. 구체적으로, `wpgen` `E` `(trm_var` `x)`를 평가하면 `lookup` `x` `E`가 호출됩니다. 문맥 `E`가 변수 `x`를 어떤 값 `v`에 바인딩하고 있다면, 연산 `lookup` `x` `E`는 `Some` `v`를 반환합니다. 이 경우 `wpgen`은 값 `v`의 최약 사전 조건, 즉 `Q` `v`를 반환합니다. 그렇지 않고 `E`가 `x`를 바인딩하고 있지 않다면, 조회 연산은 `None`을 반환합니다. 이 경우 `wpgen`은 막힌 프로그램의 최약 사전 조건인 `\[False]`를 반환합니다.

```coq
Fixpoint wpgen (E:ctx) (t:trm) : formula :=
  mkstruct (match t with
    ...
    | trm_var x ⇒ fun Q ⇒
         match lookup x E with
         | Some v ⇒ Q v
         | None ⇒ \[False]
         end
    ...
    ) end.
```

### 적용의 경우
%%%
tag := "WPgen-lab327"
number := false
%%%

치환 문맥이 없던 `wpgen`의 정의를 떠올려 봅시다.

```coq
Fixpoint wpgen (t:trm) (Q:val→hprop) : hprop :=
   match t with
   ..
   | trm_app t₁ t₂ ⇒ fun Q ⇒ ∃ H, H \* \[triple t H Q]
```

문맥을 사용하는 정의에서는 `triple` `t` `H` `Q`에 나오는 항 `t`를 `isubst` `E` `t`로 바꿔야 합니다.

```coq
Fixpoint wpgen (t:trm) : formula :=
  mkstruct (match t with
    ...
    | trm_app v₁ v₂ ⇒ fun Q ⇒ ∃ H, H \* \[triple (isubst E t) H Q]
    ..
```

### 함수 정의의 경우
%%%
tag := "WPgen-lab328"
number := false
%%%

`t`가 함수 정의, 예를 들어 `trm_fun` `x` `t₁`라고 합시다. 여기서도 식 `wpgen` `E` `t`는 `isubst` `E` `t`의 최약 사전 조건으로 해석됩니다.

`t`가 `trm_fun` `x` `t₁`인 경우에 `isubst`의 정의를 펼치면 `trm_fun` `x` `(isubst` `(rem` `x` `E)` `t₁)`을 얻습니다.

이에 대응하는 값은 `trm_val` `x` `(isubst` `(rem` `x` `E)` `t₁)`입니다. 이 값의 최약 사전 조건은 `fun` `Q` `⇒` `Q` `(val_fun` `x` `(isubst` `(rem` `x` `E)` `t₁))`입니다.

따라서 `wpgen` `E` `t`는 함수(와 재귀 함수)를 다음과 같이 처리합니다.

```coq
Fixpoint wpgen (E:ctx) (t:trm) : formula :=
  mkstruct (match t with
    ...
    | trm_fun x t₁ ⇒ fun Q ⇒ Q (val_fun x (isubst (rem x E) t₁))
    | trm_fix f x t₁ ⇒ fun Q ⇒ Q (val_fix f x (isubst (rem x (rem f E)) t₁))
    ...
    ) end.
```

### `wpgen`: 드디어 실행 가능한 함수
%%%
tag := "WPgen-lab329"
number := false
%%%

```coq (links := 12)
Module WpgenExec1.
```

드디어 Rocq에서 타입 검사를 통과하고, 분리 논리에서 최약 사전 조건을 실제로 계산하는 데 쓸 수 있는 `wpgen`의 정의에 도달했습니다.

```coq (links := 13)
Fixpoint wpgen (E:ctx) (t:trm) (Q:val→hprop) : hprop :=
  match t with
  | trm_val v ⇒ Q v
  | trm_fun x t₁ ⇒ Q (val_fun x (isubst (rem x E) t₁))
  | trm_fix f x t₁ ⇒ Q (val_fix f x (isubst (rem x (rem f E)) t₁))
  | trm_seq t₁ t₂ ⇒ wpgen E t₁ (fun v ⇒ wpgen E t₂ Q)
  | trm_let x t₁ t₂ ⇒ wpgen E t₁ (fun v ⇒ wpgen ((x,v)::E) t₂ Q)
  | trm_var x ⇒
       match lookup x E with
       | Some v ⇒ Q v
       | None ⇒ \[False]
       end
  | trm_app v₁ v₂ ⇒ \∃ H, H \* \[triple (isubst E t) H Q]
  | trm_if t₀ t₁ t₂ ⇒
      \∃ (b:bool), \[t₀ = trm_val (val_bool b)]
        \* (if b then (wpgen E t₁) Q else (wpgen E t₂) Q)
  end.
```

다음 장에서는 `wpgen`의 건전성을 증명합니다. 지금은 건전성 정리를 진술만 하고, 이를 구체적인 프로그램 검증에 어떻게 활용할 수 있는지 설명하겠습니다.

```coq (links := 14)
Parameter wpgen_sound : ∀ E t Q,
   wpgen E t Q ==> wp (isubst E t) Q.
```

위의 함축은 특히 `H` `==>` `wpgen` `t` `Q`를 증명함으로써 `triple` `t` `H` `Q`를 유도할 수 있음을 단언합니다. 이 건전성 정리를 함수에 대한 삼중쌍을 증명할 수 있게 해 주는 규칙 `triple_app_fun`과 결합한 따름정리가 유용합니다.

{ref "Rules"}[Rules] 장의 `triple_app_fun`을 떠올려 봅시다.

```coq (links := 15)
Parameter triple_app_fun : ∀ x v₁ v₂ t₁ H Q,
  v₁ = val_fun x t₁ →
  triple (subst x v₂ t₁) H Q →
  triple (trm_app v₁ v₂) H Q.
```

위 규칙을 `wpgen`에 대한 규칙으로 다시 쓰려면 세 단계를 거칩니다.

첫째, 전제 `triple` `(subst` `x` `v₂` `t₁)` `H` `Q`를 `wp`를 사용해 다시 씁니다. 그러면 `H` `==>` `wp` `(subst` `x` `v₂` `t₁)` `Q`가 됩니다.

둘째, 항 `subst` `x` `v₂` `t₁`이 `isubst` `((x,v₂)::nil)` `t₁`과 같다는 것을 관찰합니다. (이 등식은 다음 장에서 증명하는 보조정리 `subst_eq_isubst_one`이 담고 있습니다.) 따라서 힙 술어 `wp` `(subst` `x` `v₂` `t₁)` `Q`는 `wp` `(isubst` `((x,v₂)::nil)` `t₁)`과 동치입니다.

셋째, `wpgen_sound`에 따르면 `wpgen` `((x,v₂)::nil)` `t₁`은 `wp` `(isubst` `((x,v₂)::nil)` `t₁)`을 함축합니다. 따라서 전제로 전자 대신 후자를 사용할 수 있습니다. 이렇게 해서 택틱 `xwp` 구현의 핵심인 다음 보조정리를 얻습니다.

```coq (links := 16)
Parameter triple_app_fun_from_wpgen : ∀ v₁ v₂ x t₁ H Q,
  v₁ = val_fun x t₁ →
  H ==> wpgen ((x,v₂)::nil) t₁ Q →
  triple (trm_app v₁ v₂) H Q.
```

### 구체적인 프로그램에 대해 `wpgen` 실행하기
%%%
tag := "WPgen-lab330"
number := false
%%%

```coq (links := 17)
Import ExamplePrograms.
```

`triple_app_fun_from_wpgen`을 활용해 실제 프로그램에 대해 `wpgen`이 계산되는 모습을 보여 봅시다. (Rules 장에서 정의한) 함수 `incr`와 아래의 명세를 떠올려 봅시다.

```coq (links := 18)
Lemma triple_incr : ∀ (p:loc) (n:int),
  triple (trm_app incr p)
    (p ~~> n)
    (fun _ ⇒ p ~~> (n+1)).
Proof using.
  intros. applys triple_app_fun_from_wpgen. { reflexivity. }
  simpl. (* 여기서 목표를 읽어 보세요... *)
Abort.
```

위 증명 조각의 끝에서 목표는 `H` `==>` `F` `Q` 꼴이 됩니다. 여기서 `H`는 사전 조건, `Q`는 사후 조건을 나타내고, `F`는 함수 `incr`의 본문을 기술하는 식입니다. 이 식 안에서 관련된 원시 연산들에 대한 삼중쌍을 찾아볼 수 있습니다. 그럼에도 이 목표를 원래 프로그램과 연결 지어 보기는 다소 어렵다는 점을 눈여겨보세요. 이어지는 내용에서는 `wpgen`의 출력이 사람이 읽을 수 있고 원래 소스 코드와 닮도록 `wpgen`을 손질하여 이 상황을 개선하는 방법을 설명합니다.

### `wpgen`의 귀결 성질과 프레임 성질
%%%
tag := "WPgen-lab331"
number := false
%%%

#### 연습문제: 별 3개, 표준, 특히 유용 (wpgen\_conseq)
%%%
tag := "WPgen-lab332"
number := false
%%%

`wpgen` `E` `t`가 `wp` `t`와 같은 귀결 규칙을 만족함을 증명하세요. 진술은 {ref "WPsem"}[WPsem]의 `wp_conseq`을 그대로 옮겨 온 것입니다. 힌트: 증명을 `intros` `t.` `induction` `t.`로 시작하세요.

```coq (links := 19)
Lemma wpgen_conseq : ∀ t E Q₁ Q₂,
  Q₁ ===> Q₂ →
  wpgen E t Q₁ ==> wpgen E t Q₂.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

#### 연습문제: 별 4개, 표준, 특히 유용 (wpgen\_frame)
%%%
tag := "WPgen-lab333"
number := false
%%%

`wpgen` `E` `t`가 `wp` `t`와 같은 프레임 규칙을 만족함을 증명하세요. 진술은 {ref "WPsem"}[WPsem]의 `wp_frame`을 그대로 옮겨 온 것입니다. 순차의 경우는 쉽지 않습니다.

```coq (links := 20)
Lemma wpgen_frame : ∀ t E H Q,
  (wpgen E t Q) \* H ==> wpgen E t (Q \*+ H).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 21)
End WpgenExec1.
```

## `wpgen` 출력의 가독성 높이기
%%%
tag := "WPgen-lab334"
number := false
%%%

`wpgen`이 만들어 내는 식의 가독성을 높이기 위해 다음 세 단계를 밟습니다.

* 첫째, `fun` `(Q:val→hprop)` `⇒`가 `match` `t` `with`를 감싸는 대신 그 분기들 안에 나타나도록 `wpgen`의 표현을 바꿉니다.

* 둘째, `match` `t` `with`의 분기마다 보조 정의를 하나씩 도입합니다.

* 셋째, 이 보조 정의마다 Notation을 하나씩 도입합니다.

### 가독성 1단계: 함수를 분기 안으로 옮기기
%%%
tag := "WPgen-lab335"
number := false
%%%

`fun` `Q`를 `match` `t`의 분기들 안으로 분배합니다. 구체적으로, 다음 꼴을

```coq
Fixpoint wpgen (E:ctx) (t:trm) (Q:val→hprop) : hprop :=
  match t with
  | trm_val v     ⇒  Q v
  | trm_fun x t₁  ⇒  Q (val_fun x (isubst (rem x E) t₁))
  ...
  end.
```

다음과 같은 동치인 꼴로 바꿉니다.

```coq
Fixpoint wpgen (E:ctx) (t:trm) : (val→hprop)->hprop :=
  match t with
  | trm_val v     ⇒  fun (Q:val→hprop) ⇒ Q v
  | trm_fun x t₁  ⇒  fun (Q:val→hprop) ⇒ Q (val_fun x (isubst (rem x E) t₁))
  ...
  end.
```

`wpgen` `E` `t`의 결과 타입은 `(val→hprop)->hprop`입니다. 이제부터 `formula`를 이 타입의 약칭으로 둡니다. 이 약칭은 가독성을 높여 주며, 특히 `formula→formula` 타입을 가지는 조합자 `mkstruct`를 정의할 때 그렇습니다.

```coq (links := 22)
Definition formula : Type := (val→hprop)->hprop.
```

### 순차의 경우에 대한 가독성 2단계와 3단계
%%%
tag := "WPgen-lab336"
number := false
%%%

다음으로 `match` `t` 구문의 각 분기의 결과를 나타내는 보조 정의들을 도입합니다. 구체적으로, 다음 꼴을

```coq
Fixpoint wpgen (E:ctx) (t:trm) : formula :=
  match t with
  ...
  | trm_seq t₁ t₂ ⇒  fun Q ⇒ (wpgen E t₁) (fun v ⇒ wpgen E t₂ Q)
  ...
  end.
```

다음과 같은 동치인 꼴로 바꿉니다.

```coq
Fixpoint wpgen (E:ctx) (t:trm) : formula :=
  match t with
  ...
  | trm_seq t₁ t₂ ⇒  wpgen_seq (wpgen E t₁) (wpgen E t₂)
  ...
 end.
```

여기서 `wpgen_seq`은 아래와 같이 정의됩니다.

```coq (links := 23)
Definition wpgen_seq (F₁ F₂:formula) : formula := fun Q ⇒
  F₁ (fun v ⇒ F₂ Q).
```

여기서 `F₁`과 `F₂`는 각각 재귀 호출 `wpgen` `E` `t₁`과 `wpgen` `E` `t₂`의 결과를 나타냅니다.

위의 정의들에 따라 `wgpen` `E` `(trm_seq` `t₁` `t₂)`는 `wp_seq` `(wpgen` `E` `t₁)` `(wpgen` `E` `t₂)`로 평가됩니다.

마지막으로 각 경우에 대한 표기법을 도입합니다. 순차의 경우, `wpgen_seq` `F₁` `F₂` 꼴의 식이 모두 `Seq` `F₁` `;` `F₂` 로 표시되도록 다음에 정의하는 표기법을 설정합니다.

```coq (links := 24)
Notation "'Seq' F₁ ; F₂" :=
  ((wpgen_seq F₁ F₂))
  (at level 68, right associativity,
   format "'[v' 'Seq'  '[' F₁ ']'  ';'  '/'  '[' F₂ ']' ']'").
```

이 표기법 덕분에 순차 `t₁` `;` `t₂`의 `wpgen`은 `Seq` `F₁` `;` `F₂`로 표시됩니다. 여기서 `F₁`과 `F₂`는 각각 `t₁`과 `t₂`의 `wpgen`을 나타냅니다. 표기법 정의의 "format" 절은 오직 식의 보기 좋은 출력(pretty-printing)을 개선하기 위해 있는 것입니다. `'/'`는 줄바꿈을 권장한다는 뜻입니다. 대괄호는 블록의 경계를 정한다는 뜻입니다. 여는 대괄호 옆의 "v" 문자는 블록들을 세로로 정렬하도록 권장합니다. format 절의 공백 두 칸은 아무 간격도 두지 않는 것이 아니라 공백 한 칸을 출력해야 함을 나타냅니다.

### 가독성 2단계: 다른 구문에 대한 보조 정의
%%%
tag := "WPgen-lab337"
number := false
%%%

위에서 순차에 대해 보인 접근 방식을 다른 모든 항 구문으로 일반화합니다...

```coq (links := 25)
Definition wpgen_val (v:val) : formula := fun Q ⇒
  Q v.

Definition wpgen_let (F₁:formula) (F2of:val→formula) : formula := fun Q ⇒
  F₁ (fun v ⇒ F2of v Q).

Definition wpgen_if (t:trm) (F₁ F₂:formula) : formula := fun Q ⇒
  \∃ (b:bool), \[t = trm_val (val_bool b)] \* (if b then F₁ Q else F₂ Q).

Definition wpgen_fail : formula := fun Q ⇒
  \[False].

Definition wpgen_var (E:ctx) (x:var) : formula :=
  match lookup x E with
  | None ⇒ wpgen_fail
  | Some v ⇒ wpgen_val v
  end.

Definition wpgen_app (t:trm) : formula := fun Q ⇒
  \∃ H, H \* \[triple t H Q].
```

`wpgen`의 새 정의는 다음과 같습니다.

```coq (links := 26)
Module WpgenExec2.

Fixpoint wpgen (E:ctx) (t:trm) : formula :=
  match t with
  | trm_val v ⇒ wpgen_val v
  | trm_var x ⇒ wpgen_var E x
  | trm_fun x t₁ ⇒ wpgen_val (val_fun x (isubst (rem x E) t₁))
  | trm_fix f x t₁ ⇒ wpgen_val (val_fix f x (isubst (rem x (rem f E)) t₁))
  | trm_app t₁ t₂ ⇒ wpgen_app (isubst E t)
  | trm_seq t₁ t₂ ⇒ wpgen_seq (wpgen E t₁) (wpgen E t₂)
  | trm_let x t₁ t₂ ⇒ wpgen_let (wpgen E t₁) (fun v ⇒ wpgen ((x,v)::E) t₂)
  | trm_if t₀ t₁ t₂ ⇒ wpgen_if (isubst E t₀) (wpgen E t₁) (wpgen E t₂)
  end.

End WpgenExec2.
```

### 가독성 3단계: 보조 정의를 위한 표기법
%%%
tag := "WPgen-lab338"
number := false
%%%

순차에 대해 도입한 표기법을 다른 모든 항 구문으로 일반화합니다. 해당 표기법은 아래에 정의되어 있습니다. 고전적 조건문에 대한 TLC 표기법과 충돌하지 않도록 `If` 대신 `If_`로 씁니다.

```coq (links := 27)
Declare Scope wpgen_scope.

Notation "'Val' v" :=
  ((wpgen_val v))
  (at level 69) : wpgen_scope.

Notation "'Let' x ':=' F₁ 'in' F₂" :=
  ((wpgen_let F₁ (fun x ⇒ F₂)))
  (at level 69, x name, right associativity,
  format "'[v' '[' 'Let'  x  ':='  F₁  'in' ']'  '/'  '[' F₂ ']' ']'")
  : wpgen_scope.

Notation "'If_' b 'Then' F₁ 'Else' F₂" :=
  ((wpgen_if b F₁ F₂))
  (at level 69) : wpgen_scope.

Notation "'Fail'" :=
  ((wpgen_fail))
  (at level 69) : wpgen_scope.
```

이에 더해, `t`가 적용을 나타낼 때 `wpgen` `t`의 결과를 위한 편리한 표기법을 도입합니다. (여기서는 인자가 하나 또는 두 개인 함수만 다룹니다. 파일 `LibSepReference.v`는 임의의 인자 개수에 대한 일반적인 정의를 제공합니다.)

```coq (links := 28)
Notation "'App' f v₁ " :=
  ((wpgen_app (trm_app f v₁)))
  (at level 68, f, v₁ at level 0) : wpgen_scope.

Notation "'App' f v₁ v₂ " :=
  ((wpgen_app (trm_app (trm_app f v₁) v₂)))
  (at level 68, f, v₁, v₂ at level 0) : wpgen_scope.
```

### 표기법을 사용한 `wpgen` 시연
%%%
tag := "WPgen-lab339"
number := false
%%%

```coq (links := 29)
Module WPgenWithNotation.
Import ExamplePrograms WpgenExec2.
Open Scope wpgen_scope.
```

여기서도 그 결과를 실제로 어떻게 활용할 수 있는지 살펴보기 위해, 건전성 결과를 일시적으로 공리로 둡니다.

```coq (links := 30)
Parameter triple_app_fun_from_wpgen : ∀ v₁ v₂ x t₁ H Q,
  v₁ = val_fun x t₁ →
  H ==> wpgen ((x,v₂)::nil) t₁ Q →
  triple (trm_app v₁ v₂) H Q.
```

`incr`의 예를 다시 생각해 봅시다.

```coq (links := 31)
Lemma triple_incr : ∀ (p:loc) (n:int),
  triple (trm_app incr p)
    (p ~~> n)
    (fun _ ⇒ p ~~> (n+1)).
Proof using.
  intros. applys triple_app_fun_from_wpgen. { reflexivity. }
  simpl. (* 여기서 목표를 읽어 보세요... 목표는 H ==> F Q 꼴이며,
            F는 incr의 본문 코드와 어렴풋이 닮았습니다. *)
Abort.
```

공백, 알파 변환, 괄호 제거, 그리고 `Let`과 `If` 뒤의 따옴표 제거를 무시하면, 식 `F`는 다음과 같이 읽힙니다.

```coq
Let n := App val_get p in
Let m := App (val_add n) 1 in
App (val_set p) m
```

`wpgen`을 위한 중간 정의들을 도입하고 각 항 구문에 연관된 표기법을 도입함으로써, 임의의 입력 항 `t`에 대해 `wpgen`의 출력이 `t`의 소스 코드와 매우 닮은 모습으로 표시되는, 사람이 읽을 수 있는 식이 되도록 만들었습니다.

```coq (links := 32)
End WPgenWithNotation.
```

## 구조 규칙을 처리하도록 `wpgen` 확장하기
%%%
tag := "WPgen-lab340"
number := false
%%%

지금까지 제시한 `wpgen`의 정의는 항에 대한 추론 규칙들의 논리를 담고 있습니다. 앞에서 증명한 보조정리 `wpgen_conseq`과 `wpgen_frame`은 `wpgen`이 그에 더해 논리의 구조 규칙들도 지원함을 보여 줍니다. 하지만 구체적인 프로그램 `t`를 검증하는 도중에는 식 `wpgen` `nil` `t`가 이미 단순화되어 있기 때문에, 보조정리 `wpgen_conseq`과 `wpgen_frame`을 활용하기가 어렵습니다.

구체적인 프로그램을 검증하는 동안 이 규칙들을 편리하게 적용할 수 있도록, 단순화한 뒤에도 귀결 규칙과 프레임 규칙을 모두 자명하게 만족하도록 `wpgen`의 정의를 손봅니다.

### `wpgen`의 정의에 `mkstruct` 도입하기
%%%
tag := "WPgen-lab341"
number := false
%%%

이 손질은 구조 규칙을 적용할 가능성을 담아내기 위해 `wpgen`의 재귀의 매 단계마다 `mkstruct`라는 특별한 술어를 끼워 넣는 것입니다.

```coq
Fixpoint wpgen (E:ctx) (t:trm) : (val→hprop)->hprop :=
  mkstruct (
    match t with
    | trm_val v ⇒ wpgen_val v
    ...
    end).
```

이 정의에 따르면 `wpgen` `E` `t`의 출력은 무엇이든 반드시 `mkstruct` `F` 꼴입니다. 여기서 `F`는 `t`의 최약 사전 조건을 기술하는 어떤 식입니다.

다음 단계는 `mkstruct`가 어떤 성질을 만족해야 하는지 살펴보는 것입니다.

### `mkstruct`의 성질
%%%
tag := "WPgen-lab342"
number := false
%%%

```coq (links := 33)
Module MkstructProp.
```

`mkstruct`는 `wpgen`의 본문에서 원형(prototype)과 `match` 사이에 나타나므로 `formula→formula` 타입을 가져야 합니다.

```coq (links := 34)
Parameter mkstruct : formula→formula.
```

다음으로 `mkstruct`는 최약 사전 조건 스타일의 프레임 규칙과 귀결 규칙(`wp_frame`과 `wp_conseq`)의 진술을 흉내 내는 추론 규칙들을 만족해야 합니다.

```coq (links := 35)
Parameter mkstruct_frame : ∀ (F:formula) H Q,
  (mkstruct F Q) \* H ==> mkstruct F (Q \*+ H).

Parameter mkstruct_conseq : ∀ (F:formula) Q₁ Q₂,
  Q₁ ===> Q₂ →
  mkstruct F Q₁ ==> mkstruct F Q₂.
```

또한 `wpgen`이 만들어 낸 식을 다루는 사용자는, 프레임 규칙이나 귀결 규칙을 적용할 필요가 없을 때 출력 맨 앞의 술어 `mkstruct`를 버릴 수 있어야 합니다. 이 지우기 성질은 다음 함축으로 표현됩니다.

```coq (links := 36)
Parameter mkstruct_erase : ∀ (F:formula) Q,
  F Q ==> mkstruct F Q.
```

게다가 `wpgen`의 건전성 증명을 완성하려면 술어 `mkstruct`가 공변이어야 합니다. 즉 `F₁`이 `F₂`를 함축하면 `mkstruct` `F₁`도 `mkstruct` `F₂`를 함축해야 합니다.

```coq (links := 37)
Parameter mkstruct_monotone : ∀ F₁ F₂ Q,
  (∀ Q, F₁ Q ==> F₂ Q) →
  mkstruct F₁ Q ==> mkstruct F₂ Q.

End MkstructProp.
```

### `mkstruct`의 실현
%%%
tag := "WPgen-lab343"
number := false
%%%

반가운 소식은 `mkstruct`에 요구되는 네 가지 성질을 모두 만족하는 술어가 존재한다는 것입니다. 이 정의는 처음에는 마법처럼 보일 수 있으며, 사실 이 정의나 뒤따르는 증명들을 깊이 이해할 필요는 없습니다. 유일하게 중요한 관찰은 요구되는 성질들을 만족하는 술어 `mkstruct`가 존재한다는 점입니다.

```coq (links := 38)
Definition mkstruct (F:formula) : formula :=
  fun Q ⇒ \∃ Q₁, F Q₁ \* (Q₁ \−−∗ Q).
```

마법 지팡이(magic wand)가 다소 당혹스러워 보일 수 있지만, 위 진술은 분리 논리의 모든 구조적 추론 규칙의 표현력을 한꺼번에 담아내는 `wp_ramified`의 진술을 떠올리게 합니다. 마법 지팡이의 정의를 펼쳐 보면 `mkstruct` `F`가 어떤 식인지 더 분명히 알 수 있습니다. `mkstruct` `F`는 현재 상태에서 실행했을 때 사후 조건 `Q`를 만들어 내는 프로그램을 기술하는 식인데, 이는 식 `F`가 현재 상태의 일부분에서 사후 조건 `Q₁`을 만들어 내는 프로그램을 기술하고, 사후 조건 `Q₁`에 현재 상태의 나머지 부분(즉 `H`가 기술하는 조각)을 덧붙인 것이 사후 조건 `Q`에 대응할 때 그리고 그때에만 그렇습니다.

```coq (links := 39)
Definition mkstruct' (F:formula) : formula :=
  fun (Q:val→hprop) ⇒ \∃ Q₁ H, F Q₁ \* H \* \[Q₁ \*+ H ===> Q].
```

`mkstruct`의 네 가지 성질은 쉽게 검증할 수 있습니다.

```coq (links := 40)
Lemma mkstruct_frame : ∀ F H Q,
  (mkstruct F Q) \* H ==> mkstruct F (Q \*+ H).
Proof using. intros. unfold mkstruct. xpull. intros Q'. xsimpl*. Qed.

Lemma mkstruct_conseq : ∀ F Q₁ Q₂,
  Q₁ ===> Q₂ →
  mkstruct F Q₁ ==> mkstruct F Q₂.
Proof using. introv WQ. unfold mkstruct. xpull. intros Q'. xsimpl*. Qed.

Lemma mkstruct_erase : ∀ F Q,
  F Q ==> mkstruct F Q.
Proof using. intros. unfold mkstruct. xsimpl. Qed.

Lemma mkstruct_monotone : ∀ F₁ F₂ Q,
  (∀ Q, F₁ Q ==> F₂ Q) →
  mkstruct F₁ Q ==> mkstruct F₂ Q.
Proof using. introv WF. unfolds mkstruct. xpull. intros Q'. xchanges WF. Qed.
```

### `mkstruct`를 사용한 `wpgen`의 정의
%%%
tag := "WPgen-lab344"
number := false
%%%

`wpgen`의 최종 정의는 `match` `t` `with` 구문 앞에 술어 `mkstruct`를 끼워 넣어 이전 정의를 다듬은 것입니다.

```coq (links := 41)
Fixpoint wpgen (E:ctx) (t:trm) : formula :=
  mkstruct (match t with
  | trm_val v ⇒ wpgen_val v
  | trm_var x ⇒ wpgen_var E x
  | trm_fun x t₁ ⇒ wpgen_val (val_fun x (isubst (rem x E) t₁))
  | trm_fix f x t₁ ⇒ wpgen_val (val_fix f x (isubst (rem x (rem f E)) t₁))
  | trm_app t₁ t₂ ⇒ wpgen_app (isubst E t)
  | trm_seq t₁ t₂ ⇒ wpgen_seq (wpgen E t₁) (wpgen E t₂)
  | trm_let x t₁ t₂ ⇒ wpgen_let (wpgen E t₁) (fun v ⇒ wpgen ((x,v)::E) t₂)
  | trm_if t₀ t₁ t₂ ⇒ wpgen_if (isubst E t₀) (wpgen E t₁) (wpgen E t₂)
  end).
```

`wpgen`의 출력을 읽을 때 군더더기를 줄이기 위해, `mkstruct` `F`를 나타내는 가벼운 약칭을 도입하여 단순히 `` `F ``로 표시되게 합니다.

```coq (links := 42)
Notation "` F" := (mkstruct F) (at level 10, format "` F") : wpgen_scope.
```

이번에도 그 결과를 실제로 어떻게 활용할 수 있는지 살펴보기 위해, 건전성 결과를 일시적으로 공리로 둡니다.

```coq (links := 43)
Parameter triple_app_fun_from_wpgen : ∀ v₁ v₂ x t₁ H Q,
  v₁ = val_fun x t₁ →
  H ==> wpgen ((x,v₂)::nil) t₁ Q →
  triple (trm_app v₁ v₂) H Q.
```

## x-택틱의 구현
%%%
tag := "WPgen-lab345"
number := false
%%%

### x-택틱 구현을 위한 x-보조정리
%%%
tag := "WPgen-lab346"
number := false
%%%

검증 프레임워크를 구성하는 마지막 주요 단계는 `wpgen`이 만들어 내는 식을 처리하는 것을 돕는 보조정리와 택틱들입니다. 각 항 구문과 `mkstruct`에 대해, 그 구문을 제거하는 것을 돕는 전용 보조정리("x...-보조정리"라고 부릅니다)를 도입합니다.

`xstruct_lemma`는 `mkstruct_erase`를 다시 쓴 것입니다.

```coq (links := 44)
Lemma xstruct_lemma : ∀ F H Q,
  H ==> F Q →
  H ==> mkstruct F Q.
Proof using. introv M. xchange M. applys mkstruct_erase. Qed.
```

`xval_lemma`는 `wpgen_val`의 정의를 다시 쓴 것입니다. 정의를 펼치기만 합니다.

```coq (links := 45)
Lemma xval_lemma : ∀ v H Q,
  H ==> Q v →
  H ==> wpgen_val v Q.
Proof using. introv M. applys M. Qed.
```

`xlet_lemma`는 `wpgen_let`의 정의를 다시 쓴 것입니다. 정의를 펼치기만 합니다.

```coq (links := 46)
Lemma xlet_lemma : ∀ H F₁ F2of Q,
  H ==> F₁ (fun v ⇒ F2of v Q) →
  H ==> wpgen_let F₁ F2of Q.
Proof using. introv M. xchange M. Qed.
```

마찬가지로 `xseq_lemma`는 `wpgen_seq`을 다시 쓴 것입니다.

```coq (links := 47)
Lemma xseq_lemma : ∀ H F₁ F₂ Q,
  H ==> F₁ (fun v ⇒ F₂ Q) →
  H ==> wpgen_seq F₁ F₂ Q.
Proof using. introv M. xchange M. Qed.
```

`xapp_lemma`는 적용에 대해 `wpgen`이 만들어 낸 목표에 적용됩니다. 이런 경우 증명 의무는 `H` `==>` `(wpgen_app` `t)` `Q` 꼴입니다. `xapp_lemma`는 함수에 대한 명세 삼중쌍을 활용해 그 함수의 호출에 대해 추론할 수 있도록 프레임-귀결 규칙을 다시 쓴 것입니다.

```coq (links := 48)
Lemma xapp_lemma : ∀ t Q₁ H₁ H₂ H Q,
  triple t H₁ Q₁ →
  H ==> H₁ \* H₂ →
  Q₁ \*+ H₂ ===> Q →
  H ==> wpgen_app t Q.
Proof using.
  introv M WH WQ. unfold wpgen_app. xsimpl. applys* triple_conseq_frame M.
Qed.
```

`xwp_lemma`는 `triple_app_fun_from_wpgen`의 다른 이름입니다. 함수 적용에 대한 삼중쌍을 증명하는 데 쓰입니다.

```coq (links := 49)
Lemma xwp_lemma : ∀ v₁ v₂ x t₁ H Q,
  v₁ = val_fun x t₁ →
  H ==> wpgen ((x,v₂)::nil) t₁ Q →
  triple (trm_app v₁ v₂) H Q.
Proof using. introv M₁ M₂. applys* triple_app_fun_from_wpgen. Qed.
```

### x-보조정리를 사용한 증명 예제
%%%
tag := "WPgen-lab347"
number := false
%%%

"x-보조정리"가 검증 증명 스크립트를 명료하게 만드는 데 어떻게 도움이 되는지 보여 봅시다.

```coq (links := 50)
Module ProofsWithXlemmas.
Import ExamplePrograms.
Open Scope wpgen_scope.

Lemma triple_incr : ∀ (p:loc) (n:int),
  triple (trm_app incr p)
    (p ~~> n)
    (fun _ ⇒ p ~~> (n+1)).
Proof using.
  intros.
  applys xwp_lemma. { reflexivity. }
  (* 여기서 wpgen 함수가 계산됩니다. *)
  simpl.
  (* 각 노드가 mkstruct로 시작하는 모습을 눈여겨보세요.
     프로그램 변수가 모두 제거된 모습도 눈여겨보세요. *)
  applys xstruct_lemma.
  applys xlet_lemma.
  applys xstruct_lemma.
  applys xapp_lemma. { apply triple_get. } { xsimpl. }
  xpull; intros ? →.
  applys xstruct_lemma.
  applys xlet_lemma.
  applys xstruct_lemma.
  applys xapp_lemma. { apply triple_add. } { xsimpl. }
  xpull; intros ? →.
  applys xstruct_lemma.
  applys xapp_lemma. { apply triple_set. } { xsimpl. }
  xsimpl.
Qed.
```

#### 연습문제: 별 2개, 표준, 특히 유용 (triple\_succ\_using\_incr\_with\_xlemmas)
%%%
tag := "WPgen-lab348"
number := false
%%%

x-보조정리를 사용해, {ref "Rules"}[Rules] 장에서 삼중쌍을 사용해 수행했던 `triple_succ_using_incr`의 증명을 단순화하세요.

```coq (links := 51)
Lemma triple_succ_using_incr_with_xlemmas : ∀ (n:int),
  triple (trm_app succ_using_incr n)
    \[]
    (fun v ⇒ \[v = n+1]).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 52)
End ProofsWithXlemmas.
```

### x-택틱의 정의
%%%
tag := "WPgen-lab349"
number := false
%%%

다음으로, 각 x-보조정리마다 그 보조정리를 적용하고 관련된 뒤처리를 수행하는 전용 택틱을 도입합니다. `xstruct`는 `H` `==>` `mkstruct` `F` `Q` 꼴의 목표에 나타나는 맨 앞의 `mkstruct`를 제거합니다.

```coq (links := 53)
Tactic Notation "xstruct" :=
  applys xstruct_lemma.
```

택틱 `xval`, `xseq`, `xlet`은 맨 앞에 `mkstruct`가 걸려 있으면 `xstruct`를 호출한 뒤 대응하는 x-보조정리를 호출합니다.

```coq (links := 54)
Tactic Notation "xstruct_if_needed" :=
  try match goal with ⊢ ?H ==> mkstruct ?F ?Q ⇒ xstruct end.

Tactic Notation "xval" :=
  xstruct_if_needed; applys xval_lemma.

Tactic Notation "xlet" :=
  xstruct_if_needed; applys xlet_lemma.

Tactic Notation "xseq" :=
  xstruct_if_needed; applys xseq_lemma.
```

`xapp_nosubst`는 해당되는 경우 `xseq`이나 `xlet`을 호출한 뒤 `xapp_lemma`를 적용합니다. 뒤에서 `xapp`을 자동으로 치환을 수행할 수 있는 `xapp_nosubst`의 개선판으로 정의할 것입니다.

```coq (links := 55)
Tactic Notation "xseq_xlet_if_needed" :=
  try match goal with ⊢ ?H ==> mkstruct ?F ?Q ⇒
  match F with
  | wpgen_seq ?F₁ ?F₂ ⇒ xseq
  | wpgen_let ?F₁ ?F2of ⇒ xlet
  end end.

Tactic Notation "xapp_nosubst" constr(E) :=
  xseq_xlet_if_needed; xstruct_if_needed;
  applys xapp_lemma E; [ xsimpl | xpull ].
```

`xwp`는 `xwp_lemma`를 적용한 뒤 Rocq에게 `wpgen` 함수를 평가하도록 요청합니다. (기술적인 이유로, 아래 정의에서는 `wpgen_var`를 펼치도록 명시적으로 요청해야 합니다.)

```coq (links := 56)
Tactic Notation "xwp" :=
  intros; applys xwp_lemma;
  [ first [ reflexivity | eassumption ]
  | simpl; unfold wpgen_var; simpl ].
```

이제 x-보조정리 대신 x-택틱을 사용해 앞의 증명 스크립트들을 다시 살펴봅시다. 얼마나 간결해졌는지 음미해 보기 바랍니다.

```coq (links := 57)
Module ProofsWithXtactics.
Import ExamplePrograms.
Open Scope wpgen_scope.

Lemma triple_incr : ∀ (p:loc) (n:int),
  triple (trm_app incr p)
    (p ~~> n)
    (fun _ ⇒ p ~~> (n+1)).
Proof using.
  xwp.
  xapp_nosubst triple_get. intros ? →.
  xapp_nosubst triple_add. intros ? →.
  xapp_nosubst triple_set.
  xsimpl.
Qed.
```

#### 연습문제: 별 2개, 표준, 특히 유용 (triple\_succ\_using\_incr\_with\_xtactics)
%%%
tag := "WPgen-lab350"
number := false
%%%

x-택틱을 사용해 `succ_using_incr`를 증명하세요.

```coq (links := 58)
Lemma triple_succ_using_incr_with_xtactics : ∀ (n:int),
  triple (trm_app succ_using_incr n)
    \[]
    (fun v ⇒ \[v = n+1]).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 59)
End ProofsWithXtactics.
```

### `xapp`의 후처리 개선
%%%
tag := "WPgen-lab351"
number := false
%%%

위의 증명들에는 `intros` `?` `→` 패턴이나, 어떤 변수 `x`에 대한 `intros` `?` `x` `→` 패턴이 자주 나타납니다. 이 패턴은 보통 코드에서 호출하는 함수의 명세가 `fun` `v` `⇒` `\[v` `=` `..]` 꼴이나 `fun` `v` `⇒` `\[v` `=` `..]` `\*` `..` 꼴의 사후 조건을 가질 때마다 나타납니다. 이 패턴을 자동으로 처리하는 `xapp`이라는 택틱을 고안해 봅시다.

구현에 쓰인 패턴은 `xapp_nosubst` 호출이 만들어 내는 목표의 모양에 대해 매칭합니다. 이 패턴은 도입(intro)과 치환을 시도합니다. 이 Ltac 정의의 세부 사항까지 따라갈 필요는 없습니다.

```coq (links := 60)
Tactic Notation "xapp_try_subst" := (* 내부용으로만 사용 *)
  try match goal with
  | ⊢ ∀ (r:val), (r = _) → _ ⇒ intros ? →
  | ⊢ ∀ (r:val), ∀ x, (r = _) → _ ⇒
      let y := fresh x in intros ? y ->; revert y
  end.

Tactic Notation "xapp" constr(E) :=
  xapp_nosubst E; xapp_try_subst.
```

### `xapp` 택틱을 위한 명세 보조정리 데이터베이스
%%%
tag := "WPgen-lab352"
number := false
%%%

`xapp_nosubst`나 `xapp`에 인자를 명시적으로 넘기는 것은 번거롭습니다. 이런 수고를 덜기 위해 명세 보조정리의 데이터베이스를 구성합니다. 이 데이터베이스를 사용하면 `xapp`이 관련 명세를 자동으로 찾아낼 수 있습니다. 실제 CFML 도구는 함수 이름을 명세 보조정리에 바인딩하는 제대로 된 조회 테이블을 사용합니다. 하지만 이 과정에서는 `eauto`의 표준 힌트에 기반한 더 단순한 메커니즘에 의존합니다. 이 설정에서는 아래에서 보듯이 `Hint` `Resolve` `...` `:` `triple` 명령으로 명세 보조정리를 등록할 수 있습니다.

```coq
#[global] Hint Resolve triple_get triple_set triple_ref
                       triple_free triple_add : triple.
```

인자가 없는 변형인 `xapp_subst`와 `xapp`은 관련 명세를 찾아오기 위해 `eauto` `with` `triple`을 호출하는 방식으로 구현됩니다.

`triple` 데이터베이스를 활용하는 `xapp` 택틱의 한 가지 단점은, `eauto`가 풀 수 없는 전제가 들어 있는 명세는 자동으로 적용하지 못한다는 것입니다. 그런 명세를 활용하려면 `xapp` `E`를 사용해 명세를 명시적으로 넘겨야 합니다. 이 택틱은 `LibSepReference.v`에 정의되어 있습니다. 구현이 다소 기술적이므로 여기서는 설명하지 않습니다.

```coq (links := 61)
Tactic Notation "xapp_nosubst" :=
  xseq_xlet_if_needed; xstruct_if_needed;
  applys xapp_lemma; [ solve [ eauto with triple ] | xsimpl | xpull ].

Tactic Notation "xapp" :=
  xapp_nosubst; xapp_try_subst.
```

### x-택틱을 사용한 검증 시연
%%%
tag := "WPgen-lab353"
number := false
%%%

```coq (links := 62)
Module ProofsWithAdvancedXtactics.
Import ExamplePrograms.
Open Scope wpgen_scope.
```

앞 절들에서 정의한 택틱들은 이 과정의 처음 두 장에서 했던 것처럼 증명을 완성하는 데 사용할 수 있습니다. 예를 들어 다음은 증가 함수의 증명입니다.

```coq (links := 63)
Lemma triple_incr : ∀ (p:loc) (n:int),
  triple (trm_app incr p)
    (p ~~> n)
    (fun _ ⇒ p ~~> (n+1)).
Proof using.
  xwp. xapp. xapp. xapp. xsimpl.
Qed.

#[global] Hint Resolve triple_incr : triple.
```

요약하면, `wpgen`, x-보조정리, x-택틱을 활용해 분리 논리에 기반한 실용적인 검증 프레임워크의 핵심을 구현하는 방법을 보였습니다.

```coq (links := 64)
End ProofsWithAdvancedXtactics.
```

## 지역 함수에 대한 추론
%%%
tag := "WPgen-lab354"
number := false
%%%

```coq (links := 65)
Module ExampleLocalFunWpgen.
Import DemoPrograms WpgenExec2.
Open Scope wpgen_scope.
```

다음 프로그램을 생각해 봅시다. 이 프로그램은 참조 셀 `p`를 증가시키는 지역 함수 `f`를 정의한 뒤 `f()`를 두 번 호출합니다. 이 예제의 목적은 지역 함수에 대해 추론하는 방법을 보여 주는 것입니다.

```ocaml
fun p →
  let f = (fun () → incr p) in
  f();
  f()
```

```coq (links := 66)
Definition incrtwice : val :=
  <{ fun 'p ⇒
       let 'f = (fun_ 'u ⇒ incr 'p) in
       'f ();
       'f () }>.
```

이 코드에 대해 추론하는 방법은 두 가지가 있습니다.

첫 번째 방법에서는 `f`의 코드가 `fun` `()` `→` `incr` `p`라는 것을 담은 가설을 저장해 두고, `f` 호출을 만날 때마다 호출 지점에 `f`의 코드를 "인라인"합니다. 이 방법은 `f`가 한 번만 나타날 때 매우 효과적입니다. 하지만 `f`가 여러 번 나타난다면 사용자는 같은 코드 패턴에 대해 여러 번 추론해야 합니다.

두 번째 방법은 모듈화된 증명을 낳습니다. `f`의 정의에 대해 추론할 때 `f`의 명세를 단언하고 증명한 뒤, `f`의 코드가 무엇인지 드러내는 정보는 즉시 버립니다. 그런 다음 `f` 호출을 만날 때마다, 최상위 함수 호출에 대해 추론할 때 어디서나 해 왔던 것과 똑같이 `xapp`을 사용해 지역 함수 `f`의 명세를 활용합니다.

두 방법을 차례로 보여 주면서, 그 과정에서 지역 함수와 관련된 몇 가지 추가 x-택틱을 소개하겠습니다.

### 1\. 인라인을 통한 지역 함수 추론
%%%
tag := "WPgen-lab355"
number := false
%%%

먼저 택틱 `xlet`과 `xval`을 사용해 함수 정의에 대해 순진하게 추론해 봅시다.

```coq (links := 67)
Lemma triple_incrtwice_using_xval : ∀ (p:loc) (n:int),
  triple (incrtwice p)
    (p ~~> n)
    (fun _ ⇒ p ~~> (n+2)).
Proof using.
  xwp.
```

이 시점에서 함수 `incrtwice`의 본문에 대한 식이 있으며, 이 식은 값 `fun` `{"u"}` `⇒` `{incr` `p}`를 (`v`라는 이름으로) 바인딩합니다.

```coq
  xlet.
```

`xlet`을 입력하면 이 값 `fun` `{"u"}` `⇒` `{incr` `p}`에 초점을 맞추게 됩니다. 그러면 택틱 `xval`이 이 값을 식의 나머지 부분 전체에 치환합니다.

```coq
  xval.
```

`incrtwice`의 본문에는 지역 함수 `f`에 대한 호출이 두 번 들어 있으므로, 결과로 나오는 식에는 함수 `fun` `{"u"}` `⇒` `{incr` `p}`의 사본이 두 개 들어 있습니다. 일반적으로 이런 종류의 중복은 식의 크기를 크게 늘리기 때문에 문제가 됩니다.

```coq
Abort.
```

그래서 Rocq 문맥에 등식을 도입하는 방식으로 let 바인딩을 처리하는, `xlet` 택틱의 변형인 `xletval`을 도입합니다. 예를 들어 지역 함수 `f`에 대해서는 `val` 타입의 새 가설 `f`가 도입되고, 값 `f`를 특징짓기 위해 `f`가 `fun` `{"u"}` `⇒` `{incr` `p}`와 같다고 단언하는 타입의 가설이 주어집니다. 먼저 택틱 `xval`을 정의하고, 그 사용법을 보여 봅시다.

택틱 `xletval`은 `let` `x` `=` `v₁` `in` `t₂` 꼴의 항에서 나온 식에 적용됩니다. 이 택틱은 목표에 변수 `x`와 `x` `=` `v₁` 타입의 가설에 대한 전칭 양화를 도입하여 바인딩 `let` `x` `=` `v₁`을 처리합니다.

```coq (links := 68)
Lemma xletval_lemma : ∀ H v₁ F2of Q,
  (∀ x, x = v₁ → H ==> F2of x Q) →
  H ==> wpgen_let (mkstruct (wpgen_val v₁)) F2of Q.
Proof using.
  introv M. applys xlet_lemma. apply xstruct_lemma.
  apply xval_lemma. applys* M.
Qed.

Tactic Notation "xletval" :=
  xstruct_if_needed; applys xletval_lemma.

Lemma triple_incrtwice_using_xletval : ∀ (p:loc) (n:int),
  triple (incrtwice p)
    (p ~~> n)
    (fun _ ⇒ p ~~> (n+2)).
Proof using.
  xwp. xletval. intros f Hf.
```

예고한 대로, `xletval`을 사용해 지역 함수 정의에 대해 추론하면 이름 `f`와 `f` `=` `<{` `fun` `{"u"}` `⇒` `{incr` `p}` `}>` 타입의 가설 `Hf`가 도입됩니다. 이제 함수 `f`의 호출에 대해 추론하는 일이 남았습니다. 먼저 이를 한 단계씩 수행하는 방법을 보이겠습니다. 이어서 간결함을 높이기 위해 `xappfun`이라는 택틱을 정의할 것입니다. `incrtwice`의 나머지 코드에 대해 추론하기 위해, 먼저 `xseq`을 사용해 첫 번째 `f()` 호출에 초점을 맞춥니다.

```coq
  xseq.
```

이 단계에서는 맨 앞의 `mkstruct`를 제거하고, `wgpgen_app`의 정의를 펼친 뒤, `xsimpl`을 사용해 결과 진술을 단순화할 수 있습니다.

```coq (links := 69)
  xstruct. unfold wpgen_app. xsimpl.
```

`f`의 코드가 `fun` `{"u"}` `⇒` `{incr` `p}`라는 가설 아래에서 `f()`가 특정한 동작을 보인다는 것을 증명하는 일이 남았습니다. 최상위 함수에 대해 추론할 때와 똑같이 택틱 `xwp`를 호출하여 진척을 이룰 수 있습니다.

```coq
   xwp.
```

이제 함수 `f`의 본문 코드, 즉 명령 `incr` `p`에 대해 추론하는 일이 남았습니다. 이를 위해 `xapp`을 사용할 수 있습니다.

```coq
  xapp.
```

두 번째 `f` 호출도 비슷하게 처리한 뒤 증명을 완성할 수 있습니다. 지역 함수 호출에 대해 추론하는 증명 패턴을 한데 묶는 택틱을 도입한 뒤, 다음 보조정리에서 그렇게 하는 방법을 보이겠습니다.

```coq
Abort.
```

택틱 `xappfun`은 `f` `v` 꼴의 함수 호출에서 나온 식에 적용되며, 여기서 `f`는 앞서 `xletval`로 처리한 지역 함수입니다. 본질적으로 이 택틱은 `f`의 본문에 연관된 식을 인라인하되, 본문을 인자 `v`에 대해 특수화합니다.

```coq (links := 70)
Lemma xappfun_lemma : ∀ t H Q,
  triple t H Q →
  H ==> wpgen_app t Q.
Proof using. introv M. unfold wpgen_app. xsimpl*. Qed.

Tactic Notation "xappfun" :=
  xseq_xlet_if_needed; xstruct_if_needed; applys xappfun_lemma; xwp.
```

이 새 택틱 `xappfun`을 사용해 앞의 증명을 다시 살펴봅시다.

```coq (links := 71)
Lemma triple_incrtwice_using_xletva_and_xapp_fun : ∀ (p:loc) (n:int),
  triple (incrtwice p)
    (p ~~> n)
    (fun _ ⇒ p ~~> (n+2)).
Proof using.
  xwp.
  xletval. intros f Hf. (* f의 정의에 대해 추론합니다. *)
  xappfun. (* f에 대한 첫 번째 호출에 대해 추론합니다. *)
  xapp. (* f에 대한 첫 번째 호출이 일으킨 incr 호출에 대해 추론합니다. *)
  xappfun. (* f에 대한 두 번째 호출에 대해 추론합니다. *)
  xapp. (* f에 대한 두 번째 호출이 일으킨 incr 호출에 대해 추론합니다. *)
  xsimpl. math. (* 증명을 마칩니다. *)
Qed.
```

이것으로 첫 번째 방법의 설명을 마칩니다. 위의 예제 증명에서 보듯이, 함수 `f`의 본문에 대해 두 번 추론하면 어느 정도 중복이 생깁니다. 두 번째 방법은 `f`의 명세를 진술하고 증명함으로써 중복을 피하는 방법을 보여 줍니다.

### 2\. 모듈화된 지역 함수 추론
%%%
tag := "WPgen-lab356"
number := false
%%%

두 번째 방법에서는 `f`의 코드가 `fun` `{"u"}` `⇒` `{incr` `p}`라는 가설을 얻자마자, 삼중쌍으로 표현한 `f`의 명세를 증명한 뒤 `f`의 코드에 대한 가설을 버립니다.

```coq (links := 72)
Lemma triple_incrtwice_with_assert : ∀ (p:loc) (n:int),
  triple (incrtwice p)
    (p ~~> n)
    (fun _ ⇒ p ~~> (n+2)).
Proof using.
```

증명은 앞의 것과 같은 방식으로 시작합니다.

```coq
  xwp. xletval. intros f Hf.
```

`f`가 도입되자마자 이 함수의 명세를 단언합니다.

```coq (links := 73)
  assert (Sf : ∀ (m:int),
    triple <{ f () }> (p ~~> m) (fun _ ⇒ p ~~> (m+1))). {
```

이 명세를 증명하기 위해 `f`의 코드를 인라인합니다. `f`의 코드를 인라인하는 곳은 여기 단 한 곳뿐입니다.

```coq
    intros. subst f.
```

그런 다음 평소처럼 `f`의 검증을 마칩니다.

```coq
    xwp. xapp. xsimpl. }
```

삼중쌍을 통해 `f`의 동작을 특징짓는 가설 `Sf`를 도입했습니다. 이제 `f`의 코드에 대한 가설은 버려도 됩니다.

```coq
    clear Hf.
```

이제 나머지 증명은 `f`가 최상위 함수인 것처럼 진행되며, 각 `f` 호출에 대해 추론할 때 `xapp`을 사용합니다.

```coq
  xapp.
  xapp.
  xsimpl.
  math.
Qed.
```

택틱 `xfun`은 `let` `f` `=` `(fun` `x` `→` `t₁)` `in` `t₂` 꼴의 항에서 나온 식에 적용됩니다. 이 택틱은 `f`에 대해 원하는 명세를 `assert`로 호출하는 것을 흉내 냅니다. 택틱 `xfun`은 함수에 대해 원하는 명세를 인자로 받습니다. 예를 들어 `incrtwice`의 증명에서는 다음 꼴의 호출을 사용할 것입니다.

```coq
xfun (fun f ⇒ ∀ (m:int),
  triple <{ f () }> (p ~~> m) (fun _ ⇒ p ~~> (m+1)))
```

```coq (links := 74)
Lemma xfun_lemma : ∀ (Sof:val→Prop) H v₁ F2of Q,
  Sof v₁ →
  (∀ x, Sof x → H ==> F2of x Q) →
  H ==> wpgen_let (mkstruct (wpgen_val v₁)) F2of Q.
Proof using. introv Sf M. applys xletval_lemma. intros ? →. applys* M. Qed.

Tactic Notation "xfun" constr(Sof) :=
  let f := fresh in let Hf := fresh in
  xstruct_if_needed; applys (@xfun_lemma Sof).
```

드디어 `incrtwice`에 대한 우아한 증명 스크립트를 보일 준비가 되었습니다.

```coq (links := 75)
Lemma triple_incrtwice_with_xfun : ∀ (p:loc) (n:int),
  triple (incrtwice p)
    (p ~~> n)
    (fun _ ⇒ p ~~> (n+2)).
Proof using.
  xwp.
```

핵심 단계는 지역 함수 `f`에 대해 원하는 명세를 넘겨 `xfun`을 호출하는 것입니다.

```coq (links := 76)
  xfun (fun (f:val) ⇒ ∀ (m:int),
    triple <{ f () }> (p ~~> m) (fun _ ⇒ p ~~> (m+1))).
```

지역 함수 `f`의 검증은 여느 최상위 함수의 검증과 비슷합니다.

```coq
  { xwp. xapp. xsimpl. }
```

이제 함수와 그 명세에 이름을 붙이는 일만 남았습니다.

```coq
  intros f Sf.
```

나머지 증명은 앞에서와 같습니다.

```coq
  xapp.
  xapp.
  xsimpl.
  math.
Qed.
```

요약하면, 최상위 함수에 대해 추론할 때와 정확히 같은 메커니즘을 사용해 지역 함수에 대해 추론하는 택틱 `xfun`을 소개했습니다. 유일한 차이는 명세를 사용자가 보조정리로 제공하는 것이 아니라 `xfun`의 인자로 제공한다는 점입니다. 택틱 `xfun`을 사용하면 모듈화된 증명을 얻을 수 있으며, 사용자는 지역 함수의 본문을 단 한 번만 다루면 됩니다.

### 3\. 지역 함수에 대한 연습문제
%%%
tag := "WPgen-lab357"
number := false
%%%

이 절에서는 간단한 지역 함수, 즉 '후속자(successor)' 함수가 들어 있는 프로그램을 검증하는 연습문제를 제시합니다.

```ocaml
fun n →
  let f = (fun m → m + 1) in
  let a = f 2 in
  f a
```

```coq (links := 77)
Definition succtwice : val :=
  <{ fun 'n ⇒
       let 'f = (fun_ 'm ⇒ 'm + 1) in
       let 'a = 'f 'n in
       'f 'a }>.
```

#### 연습문제: 별 2개, 표준, 선택 (triple\_succtwice\_using\_xletval)
%%%
tag := "WPgen-lab358"
number := false
%%%

`xfun`을 사용하지 말고 `xletval`과 `xappfun`을 사용해 함수 `succtwice`를 검증하세요.

```coq (links := 78)
Lemma triple_succtwice_using_xletval : ∀ (n:int),
  triple (succtwice n)
    \[]
    (fun r ⇒ \[r = n + 2]).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

#### 연습문제: 별 2개, 표준, 선택 (triple\_succtwice\_using\_xfun)
%%%
tag := "WPgen-lab359"
number := false
%%%

`xfun`을 사용해 함수 `succtwice`를 검증하세요.

```coq (links := 79)
Lemma triple_succtwice_using_xfun : ∀ (n:int),
  triple (succtwice n)
    \[]
    (fun r ⇒ \[r = n + 2]).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

`forloop`라는 이름의 더 도전적인 연습문제가 이 장의 끝부분에 있습니다. 이 문제는 '선택 사항' 절의 글을 모두 읽지 않더라도 택틱 `xfun`을 사용해 풀 수 있습니다.

```coq (links := 80)
End ExampleLocalFunWpgen.
```

## 증명 구조와 증명 자동화
%%%
tag := "WPgen-lab360"
number := false
%%%

적용할 택틱이 전적으로 검증할 코드에 따라 정해지는 `xwp.` `xapp.` `xapp.` `xapp.` `xsimpl.` 꼴의 증명을 보면, 왜 x-택틱의 자동화를 한 걸음 더 밀고 나가지 않는지 궁금할 수도 있습니다. 구체적으로, 관련 x-택틱을 가능한 한 끝까지 반복 적용하는 택틱을 도입하면 되지 않을까요?

그런 택틱(`xgo`라고 부릅시다)은 실제로 정의할 수 있고, 짧은 프로그램을 간결하게 증명하는 데 편리할 수 있습니다. 하지만 자명하지 않은 프로그램을 검증할 때는 오히려 역효과를 내는 경우가 많습니다. 그 이유를 설명하겠습니다.

자명하지 않은 증명에서는 x-택틱 호출들이 연달아 나타나지 않습니다. 부수 조건을 해결하기 위한 일반적인 Rocq 택틱들과 번갈아 나타납니다. 보통 명세에 사전 조건이 들어 있는 함수에 대해 추론할 때, `xapp`은 사전 조건마다 하위 목표를 하나씩 만들어 냅니다. 이제 그런 함수 호출 3개로 이루어진 순차가 있다고 합시다. 증명 스크립트는 다음과 같을 것입니다.

```coq
xapp. { prove_side_1_1. } { prove_side_1_2. }
xapp. { prove_side_2_1. } { prove_side_2_2. } { prove_side_2_3. }
xapp. { prove_side_3_1. } { prove_side_3_2. } { prove_side_3_3. }
```

`xapp`을 3번 호출하는 대신 `xgo`를 사용하면, `xapp` 호출 3번을 `xgo` 호출 한 번으로 바꾸게 되므로 언뜻 보기에는 개선처럼 보일 수 있습니다. 하지만 이제 증명 스크립트는 다음과 같습니다.

```coq
xgo. { prove_side_1_1. } { prove_side_1_2. }
{ prove_side_2_1. } { prove_side_2_2. } { prove_side_2_3. }
{ prove_side_3_1. } { prove_side_3_2. } { prove_side_3_3. }
```

`xgo`를 쓰면 모든 부수 조건이 한꺼번에 만들어집니다. 이것이 왜 문제일까요? 나중에 코드나 호출되는 함수의 명세가 수정된다고 해 봅시다. `xgo`를 사용한 증명 스크립트를 다시 실행하면, 몇몇 증명 의무는 추가되고 다른 것들은 사라질 것입니다. 사용자는 증명 의무를 그것이 생겨난 함수 호출과 연결 지을 뚜렷한 방법이 없습니다. 요약하면, 자명하지 않은 증명에서 증명 스크립트를 아주 조금 더 간결하게 만들려고 `xgo`를 쓰면 증명 스크립트를 유지 보수하기가 훨씬 어려워집니다.

유지 보수성을 해치지 않으면서 증명 스크립트를 더 간결하게 만드는 한 가지 방법은 `xstep`이라는 택틱을 사용하는 것입니다. `xstep` `n`을 호출하면 관련 x-택틱을 `n`번 연달아 호출하며, 이 x-택틱들 중 마지막 것만 하위 목표를 만들어 낼 수 있습니다. `xstep` `n`을 사용하면 특정 x-택틱들의 연속된 호출을 한데 묶을 수 있으면서도, 증명 스크립트의 구조를 이루는 데 참여하는 x-택틱들은 모두 남겨 두어야 합니다.

유용한 일반화로 택틱 `xstep*` `n`이 있습니다. 이 택틱은 `xstep` `n`과 비슷하지만, 마지막 것 이전의 x-택틱들도 하위 목표를 만들어 낼 수 있습니다. 단, 그 하위 목표들이 모두 자동화로 해결되어야 합니다. 이제 택틱 `xgo*`는 가능한 최대의 `n` 값에 대한 `xstep*` `n`으로 정의할 수 있으며, 코드 전체가 처리되었는지, 즉 `xsimpl`을 적용할 지점에 도달했는지 확인하는 검사가 덧붙습니다. `xstep`과 `xgo`의 사용 예는 이 과정의 범위를 벗어납니다.

# 선택 사항
%%%
tag := "WPgen-lab361"
file := "Optional-Material"
number := false
%%%

## 추가 택틱 `xconseq`과 `xframe`
%%%
tag := "WPgen-lab362"
number := false
%%%

택틱 `xconseq`은 약화 규칙을 적용합니다. 사용자 입장에서 보면, 이 택틱은 현재 사후 조건을 더 강한 사후 조건으로 바꿉니다. 선택적으로 `xconseq` `Q` 구문을 사용해 이 택틱에 인자를 명시적으로 넘길 수도 있습니다.

이 택틱은 아래에 진술된 보조정리 `xconseq_lemma`를 적용하는 방식으로 구현됩니다.

```coq (links := 81)
Lemma xconseq_lemma : ∀ Q₁ Q₂ H F,
  H ==> mkstruct F Q₁ →
  Q₁ ===> Q₂ →
  H ==> mkstruct F Q₂.
```

### 연습문제: 별 1개, 표준, 선택 (xconseq\_lemma)
%%%
tag := "WPgen-lab363"
number := false
%%%

`xconseq_lemma`를 증명하세요.

```coq
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 82)
Tactic Notation "xconseq" :=
  applys xconseq_lemma.

Tactic Notation "xconseq" constr(Q) :=
  applys xconseq_lemma Q.
```

택틱 `xframe`을 사용하면 `wpgen`이 만들어 낸 식에 프레임 규칙을 적용할 수 있습니다. 구문 `xframe` `H`는 유지할 힙 술어를 지정하는 데 쓰이고, 구문 `xframe_out` `H`는 프레임으로 떼어 낼 힙 술어를 지정하는 데 쓰입니다(나머지는 모두 유지됩니다).

```coq (links := 83)
Lemma xframe_lemma : ∀ H₁ H₂ H Q Q₁ F,
  H ==> H₁ \* H₂ →
  H₁ ==> mkstruct F Q₁ →
  Q₁ \*+ H₂ ===> Q →
  H ==> mkstruct F Q.
```

### 연습문제: 별 2개, 표준, 선택 (xframe\_lemma)
%%%
tag := "WPgen-lab364"
number := false
%%%

`xframe_lemma`를 증명하세요. `mkstruct`의 성질들을 활용하고, `mkstruct`의 정의를 펼치려 하지 마세요.

```coq
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 84)
Tactic Notation "xframe" constr(H) :=
  eapply (@xframe_lemma H); [ xsimpl | | ].

Tactic Notation "xframe_out" constr(H) :=
  eapply (@xframe_lemma _ H); [ xsimpl | | ].
```

예제를 통해 `xframe`의 사용법을 보여 봅시다.

```coq (links := 85)
Module ProofsWithStructuralXtactics.
Import ExamplePrograms.
Open Scope wpgen_scope.

Lemma triple_incr_frame : ∀ (p q:loc) (n m:int),
  triple (trm_app incr p)
    (p ~~> n \* q ~~> m)
    (fun _ ⇒ (p ~~> (n+1)) \* (q ~~> m)).
Proof using.
  xwp.
```

`xapp`을 호출하는 대신, `q` `~~>` `m`을 옆으로 치워 두고 `p` `~~>` `n`에 집중합니다.

```coq (links := 86)
  xframe (p ~~> n). (* xframe_out (q ~~> m)과 동치입니다. *)
```

그러면 `p` `~~>` `n`만 언급하는 더 작은 상태에서 작업할 수 있습니다.

```coq
  xapp. xapp. xapp.
```

마지막으로, 현재 상태에 프레임으로 떼어 두었던 술어 `q` `~~>` `m`을 덧붙인 것이 주장한 사후 조건과 맞아떨어지는지 확인합니다.

```coq (links := 87)
  xsimpl.
Qed.

End ProofsWithStructuralXtactics.
```

## 지역 함수 안에서 재귀적으로 `wpgen` 평가하기
%%%
tag := "WPgen-lab365"
number := false
%%%

```coq (links := 88)
Module WPgenRec.
Implicit Types vx vf : val.
```

### 1\. `wpgen`이 지역 함수 안으로 재귀해야 하는 동기
%%%
tag := "WPgen-lab366"
number := false
%%%

이 장에서 지금까지는 `wpgen`의 정의에서 `trm_fun`과 `trm_fix` 구문을 `trm_val` 구문과 같은 패턴을 따라 값을 직접 만들어 내는 항으로 다루었습니다.

```coq
Fixpoint wpgen (t:trm) (Q:val→hprop) : hprop :=
  match t with
  | trm_val v      ⇒ Q v
  | trm_fun x t₁   ⇒ Q (val_fun x t₁)
  | trm_fix f x t₁ ⇒ Q (val_fix f x t₁)
  ...
  end.
```

이 절에서는 `wpgen`이 함수 정의의 본문 안으로 재귀해 들어가도록 정의를 확장하는 방법을 설명합니다. 그렇게 한다고 표현력이 늘어나지는 않습니다. 사용자는 이미 `val_fun`이나 `val_fix` 꼴의 함수 값에 대해 `wpgen`의 계산을 직접 요청할 수 있었기 때문입니다. 하지만 `wpgen`이 함수 본문 안으로 자동으로 재귀해 들어가게 하면 `xfun` 택틱의 구현이 단순해지고 효율도 좋아집니다.

`wpgen`의 새 정의는 아직 도입하지 않은 `wpgen_fun`과 `wpgen_fix`의 적절한 정의를 전제로 아래와 같은 모양을 띱니다. 아래 코드 조각에서 `vx`는 함수가 적용될 수 있는 값을 나타내고, `vf`는 함수 자신에 연관된 값을 나타냅니다. 이 값은 `trm_fix` `f` `x` `t₁`로 정의된 함수가 본문 `t₁` 안에서 자기 자신을 재귀적으로 호출하는 곳에 관여합니다.

```coq
Fixpoint wpgen (E:ctx) (t:trm) : formula :=
  mkstruct match t with
  | trm_val v      ⇒ wpgen_val v
  | trm_fun x t₁   ⇒ wpgen_fun (fun vx ⇒ wpgen ((x,vx)::E) t₁)
  | trm_fix f x t₁ ⇒ wpgen_fix (fun vf vx ⇒ wpgen ((f,vf)::(x,vx)::E) t₁)
  ...
  end.
```

### 2\. 지역 함수 안으로 재귀하는 `wpgen`의 새 정의
%%%
tag := "WPgen-lab367"
number := false
%%%

단순하게 하기 위해, 당분간 치환 문맥 `E`는 비어 있다고 가정하고 술어 `mkstruct`의 존재는 무시합시다. 첫 번째 과제는 `wpgen` `t₁`을 사용해 표현한 `wpgen` `(trm_fun` `x` `t₁)` `Q`의 정의를 제시하는 것입니다.

`vf`를 항 `trm_fun` `x` `t₁`이 평가되어 나오는 함수 `val_fun` `x` `t₁`이라고 합시다. 힙 술어 `wpgen` `(trm_fun` `x` `t₁)` `Q`는 사후 조건 `Q`가 결과 값 `vf`에 대해 성립한다는 것, 즉 `Q` `vf`가 성립해야 한다는 것을 단언해야 합니다.

앞에서처럼 `vf`가 `val_fun` `x` `t₁`과 같다고 명시하는 대신, `vf`가 그 본문이 `wpgen` `t₁`을 최약 사전 조건으로 가지는 함수를 나타낸다고 명시하고자 합니다. 이를 위해 힙 술어 `wpgen` `(trm_fun` `x` `t₁)` `Q`를 `\∀` `vf,` `\[P` `vf]` `\−∗` `Q` `vf` 꼴로 정의합니다. 여기서 `P`는 함수의 동작을 최약 사전 조건을 통해 기술하도록 공들여 만든 술어입니다. 이 술어 `P`는 뒤에서 정의합니다.

`vf`에 대한 전칭 양화는 `vf`가 실제로는 `val_fun` `x` `t₁`을 나타낸다는 사실을 사용자에게 감추기 위한 것입니다. `\∀` `vf,` `...`를 `let` `vf` `:=` `val_fun` `x` `t₁` `in` `...`로 바꾸어도 올바르지만, 우리는 일부러 `t₁`의 구문을 추상화하려는 것이므로 `vf`를 전칭 양화합니다.

힙 술어 `\∀` `vf,` `\[P` `vf]` `\−∗` `Q` `vf`에서 마법 지팡이의 좌변은 `\[P` `vf]` 꼴입니다. 이것은 함수 본문 `t₁`의 최약 사전 조건에 대한 지식을 사용자에게 제공하여, 사용자가 지역 함수 `vf`에 대해 목표로 하는 명세를 유도할 수 있게 하려는 것입니다.

구체적으로, 명제 `P` `vf`는 사용자가 `trm_app` `vf` `vx` 꼴의 적용에 대한 성질을 증명할 수 있게 해 주어야 합니다. 여기서 `vf`는 함수를, `vx`는 함수가 적용되는 인자를 나타냅니다.

`P`의 진술을 구체적으로 정하려면, 최상위 함수에 대해 추론할 때 사용했던, {ref "WPgen"}[WPgen] 장의 보조정리 `triple_app_fun_from_wpgen`의 진술을 떠올려 보는 것이 도움이 됩니다.

```coq (links := 89)
Parameter triple_app_fun_from_wpgen : ∀ vf vx x t₁ H' Q',
  vf = val_fun x t₁ →
  H' ==> wpgen ((x,vx)::nil) t₁ Q' →
  triple (trm_app vf vx) H' Q'.
```

위 보조정리를 사용하면 전제 `H'` `==>` `wgen` `((x,vx)::nil)` `t₁` `Q'`로부터, 사전 조건 `H'`와 사후 조건 `Q'`를 가지는 적용 `trm_app` `vf` `vx`에 대한 삼중쌍을 증명할 수 있습니다.

따라서 `\∀` `vf,` `\[P` `vf]` `\−∗` `Q` `vf` 꼴을 띤다고 했던 술어 `wpgen` `(trm_fun` `x` `t₁)` `Q`의 정의에서, `P` `vf`를 다음과 같이 정의하는 것이 자연스럽습니다.

```coq
∀ vx H' Q', (H' ==> wpgen ((x,vx)::nil) t₁ Q') →
                 triple (trm_app vf vx) H' Q'
```

종합하면 `wpgen` `E` `t`의 정의는 다음과 같습니다. 비어 있지 않은 문맥의 경우를 고려하기 위해 `nil`이 나오는 자리를 `E`로 바꾸었다는 점에 유의하세요.

```coq
Fixpoint wpgen (E:ctx) (t:trm) : formula :=
  mkstruct match t with
  ...
  | trm_fun x t₁ ⇒ fun Q ⇒
     let P vf :=
       (∀ vx H' Q',
          H' ==> wpgen ((x,vx)::E) t₁ Q' →
          triple (trm_app vf vx) H' Q') in
     \∀ vf, \[P vf] \−∗ Q vf
 ...
 end.
```

실제 `wpgen`의 정의는 아래에서 보듯이 `wpgen_fun`이라는 중간 정의를 활용합니다.

```coq
Fixpoint wpgen (E:ctx) (t:trm) : formula :=
  mkstruct match t with
  ...
  | trm_fun x t₁ ⇒ wpgen_fun (fun vx ⇒ wpgen ((x,vx)::E) t₁)
  ...
  end.
```

여기서 `wpgen_fun`은 다음과 같이 정의할 수 있습니다.

```coq (links := 90)
Definition wpgen_fun' (Fof:val→formula) : formula := fun Q ⇒
  \∀ vf, \[∀ vx H' Q',
                  H' ==> Fof vx Q' →
                  triple (trm_app vf vx) H' Q']
              \−∗ Q vf.
```

위 정의에서 대괄호로 감싼 `vf`에 대한 가정은 `triple` 대신 `wp`를 사용해 `H'`를 없앰으로써 조금 단순화할 수 있습니다. 이 관찰을 바탕으로 `wpgen_fun`을 더 간결하게 정의할 수 있습니다.

```coq (links := 91)
Definition wpgen_fun (Fof:val→formula) : formula := fun Q ⇒
  \∀ vf, \[∀ vx Q', Fof vx Q' ==> wp (trm_app vf vx) Q'] \−∗ Q vf.
```

#### 연습문제: 별 2개, 표준, 선택 (wpgen\_fun\_eq)
%%%
tag := "WPgen-lab368"
number := false
%%%

`wpgen_fun'`이 `wpgen_fun`과 동치임을 증명하세요.

```coq (links := 92)
Lemma wpgen_fun_eq :
  wpgen_fun = wpgen_fun'.
Proof using.
  unfold wpgen_fun, wpgen_fun'. applys fun_ext_2.
  intros Fof Q. applys himpl_antisym.
 { applys himpl_hforall_r. intros vf. xchange (hforall_specialize vf).
   xsimpl. intros M. rewrite hwand_hpure_l. xsimpl.
   introv. rewrite wp_equiv. applys M. xsimpl. }
 (* 여기를 채우세요 *) Admitted.
☐
```

`wpgen`에 연관된 다른 보조 함수들과 마찬가지로, `wpgen_fun`에 대해서도 전용 표기법을 도입합니다. 여기서는 `Fun` `x` `:=` `F`가 `wpgen_fun` `(fun` `x` `⇒` `F)`를 나타내도록 합니다.

```coq (links := 93)
Notation "'Fun' x ':=' F₁" :=
  ((wpgen_fun (fun x ⇒ F₁)))
  (at level 69, x name, right associativity,
  format "'[v' '[' 'Fun'  x  ':='  F₁  ']' ']'").
```

### 3\. 재귀 함수의 처리
%%%
tag := "WPgen-lab369"
number := false
%%%

재귀 함수 `trm_fix` `f` `x` `t₁`에 대해 `wpgen`이 만들어 내는 식은 재귀하지 않는 함수의 경우와 거의 같습니다. 주된 차이는 문맥에 이름 `f`에서 값 `vf`로 가는 바인딩을 추가해야 한다는 점입니다. `trm_fun`과 마찬가지로 힙 술어 `wpgen` `(trm_fix` `f` `x` `t₁)` `Q`는 `\∀` `vf,` `\[P` `vf]` `\−∗` `Q` `vf` 꼴입니다. 술어 `P`는 `trm_fun`의 경우와 비슷하며, 유일한 차이는 문맥 `E`를 바인딩 하나가 아니라 두 개로 확장해야 한다는 점입니다. 하나는 인자에 대한 것이고, 다른 하나는 함수에 대한 것입니다. 구체적으로 `P`는 다음과 같이 정의됩니다.

```coq
∀ vx H' Q',
  H' ==> wpgen ((f,vf)::(x,vx)::E) t₁ Q' →
  triple (trm_app vf vx) H' Q'
```

`wpgen_fun`과 마찬가지로 `H'`를 없애 정의를 더 간결하게 만들 수 있습니다. 구체적으로 다음과 같이 정의합니다.

```coq (links := 94)
Definition wpgen_fix (Fof:val→val→formula) : formula := fun Q ⇒
  \∀ vf, \[∀ vx Q', Fof vf vx Q' ==> wp (trm_app vf vx) Q'] \−∗ Q vf.
```

그런 다음 아래에서 보듯이 이 정의를 `wpgen`에 통합합니다.

```coq
Fixpoint wpgen (E:ctx) (t:trm) : formula :=
  mkstruct match t with
  | ..
  | trm_fix f x t₁ ⇒ wpgen_fix (fun vf v ⇒ wpgen ((f,vf)::(x,v)::E) t₁)
  | ..
  end
```

여기서도 `wpgen_fix`를 위한 표기법을 도입합니다. `Fix` `f` `x` `:=` `F`가 `wpgen_fix` `(fun` `f` `x` `⇒` `F)`를 나타내도록 합니다.

```coq (links := 95)
Notation "'Fix' f x ':=' F₁" :=
  ((wpgen_fix (fun f x ⇒ F₁)))
  (at level 69, f name, x name, right associativity,
  format "'[v' '[' 'Fix'  f  x  ':='  F₁  ']' ']'").
```

### 4\. 지역 함수 처리를 포함한 `wpgen`의 최종 정의
%%%
tag := "WPgen-lab370"
number := false
%%%

지역 함수 정의의 재귀적 처리를 포함한 `wpgen`의 최종 정의는 아래와 같습니다. 여기서는 인자가 하나인 지역 함수만 지원하는 것을 목표로 한다는 점에 유의하세요. n항 지역 함수를 제대로 처리하려면 각 지역 함수에 관련된 인자 리스트를 누적하는 중첩 재귀 함수가 필요합니다. 이는 이 과정의 범위를 벗어납니다.

```coq (links := 96)
Fixpoint wpgen (E:ctx) (t:trm) : formula :=
  mkstruct match t with
  | trm_val v ⇒ wpgen_val v
  | trm_var x ⇒ wpgen_var E x
  | trm_fun x t₁ ⇒ wpgen_fun (fun v ⇒ wpgen ((x,v)::E) t₁)
  | trm_fix f x t₁ ⇒ wpgen_fix (fun vf v ⇒ wpgen ((f,vf)::(x,v)::E) t₁)
  | trm_app t₁ t₂ ⇒ wpgen_app (isubst E t)
  | trm_seq t₁ t₂ ⇒ wpgen_seq (wpgen E t₁) (wpgen E t₂)
  | trm_let x t₁ t₂ ⇒ wpgen_let (wpgen E t₁) (fun v ⇒ wpgen ((x,v)::E) t₂)
  | trm_if t₀ t₁ t₂ ⇒ wpgen_if (isubst E t₀) (wpgen E t₁) (wpgen E t₂)
  end.
```

### 5\. 함수에 대한 추론을 위한 택틱
%%%
tag := "WPgen-lab371"
number := false
%%%

이 절에서는 새 `wpgen` 정의 덕분에 사용자가 지역 함수의 본문에 대해 추론하기 위해 `xwp`를 직접 호출할 필요가 없어졌다는 사실을 반영하여 택틱 `fun`을 다듬습니다. 여기서 제시하는 택틱 `xfun`은 지역 함수의 명세를 넘겨서 호출할 수도 있고 넘기지 않고 호출할 수도 있습니다. 명세를 넘기지 않으면 지역 함수에 연관된 식이 명세로 쓰입니다. 이 식은 함수의 "가장 일반적인 명세"에 해당합니다. 이 식을 활용하면 지역 함수의 코드를 인라인하는 것과 비슷한 효과를 얻습니다.

먼저 택틱 `xfun` `S`를 설명합니다. 여기서 `S`는 지역 함수의 명세를 기술합니다. 전형적인 호출은 `xfun` `(fun` `(f:val)` `⇒` `∀` `...,` `triple` `(f` `..)` `..` `..)` 꼴입니다. 택틱 `xfun` `S`는 하위 목표 두 개를 만들어 냅니다. 첫 번째 하위 목표는 사용자에게 함수에 대한 명세 `S`를 증명하도록 요구합니다. 두 번째 하위 목표는 지역 함수가 명세 `S`를 만족한다고 가정할 수 있는 문맥에서 프로그램의 나머지 부분이 올바름을 증명하도록 요구합니다. `xfun` `S`의 정의는 다음과 같습니다. 세부 사항까지 이해할 필요는 없습니다. 사용 예는 뒤에 나옵니다.

```coq (links := 97)
Lemma xfun_spec_lemma : ∀ (S:val→Prop) H Q Fof,
  (∀ vf,
    (∀ vx H' Q', (H' ==> Fof vx Q') → triple (trm_app vf vx) H' Q') →
    S vf) →
  (∀ vf, S vf → (H ==> Q vf)) →
  H ==> wpgen_fun Fof Q.
Proof using.
  introv M₁ M₂. unfold wpgen_fun. xsimpl. intros vf N.
  applys M₂. applys M₁. introv K. rewrite <- wp_equiv.
  applys himpl_trans_r K. applys N.
Qed.

Tactic Notation "xfun" constr(S) :=
  xseq_xlet_if_needed; xstruct_if_needed; applys xfun_spec_lemma S.
```

다음으로 인자가 없는 택틱 `xfun`을 설명합니다. 이 택틱은 `H` `==>` `wpgen_fun` `Fof` `Q` 꼴의 목표에 적용됩니다. 택틱 `xfun`은 단순히 지역 함수에 대한 가설을 하나 제공합니다. 사용자는 이후 이 가설을 활용해, 마치 함수의 코드가 호출 지점에 인라인된 것처럼 그 함수의 호출에 대해 추론할 수 있습니다. 실제로 인자 없는 `xfun`은 정확히 한 번 호출되는 지역 함수에 가장 적합합니다. 예를 들어 `List.iter`나 `List.map` 같은 고차 반복자는 보통 정확히 한 번 나타나는 일회용 함수와 함께 호출됩니다.

```coq (links := 98)
Lemma xfun_nospec_lemma : ∀ H Q Fof,
  (∀ vf,
     (∀ vx H' Q', (H' ==> Fof vx Q') → triple (trm_app vf vx) H' Q') →
     (H ==> Q vf)) →
  H ==> wpgen_fun Fof Q.
Proof using.
  introv M. unfold wpgen_fun. xsimpl. intros vf N. applys M.
  introv K. rewrite <- wp_equiv. applys himpl_trans_r K. applys N.
Qed.

Tactic Notation "xfun" :=
  xseq_xlet_if_needed; xstruct_if_needed; applys xfun_nospec_lemma.
```

재귀 함수를 처리하도록 `xfun`을 일반화한 택틱도 정확히 같은 패턴을 따라 정의할 수 있습니다. 자세한 내용은 파일 `LibSepReference.v`에서 찾아볼 수 있습니다.

이것으로 재귀하지 않는 함수의 지역 정의를 재귀적으로 처리하는 `wpgen` 버전의 소개를 마칩니다. 이어서 실제 예제를 보입니다.

### 6\. 새 `wpgen`으로 다시 살펴보는 예제
%%%
tag := "WPgen-lab372"
number := false
%%%

```coq (links := 99)
Module ExampleLocalFunWpgenRec.
Import DemoPrograms ExampleLocalFunWpgen.
```

여기서는 `LibSepReference`의 정의들을 가져옵니다. 이 파일은 위의 4소절에서 정의한 것과 정확히 같이 함수 본문 안으로 재귀하는 `wpgen`의 정의를 제공하며, 다른 모든 x-택틱도 앞에서와 같되 이 재귀 버전의 \[wpgen\]에 맞게 정의합니다.

```coq (links := 100)
Import LibSepReference.
Open Scope wp_scope.
```

예제 프로그램 `myincr`를 다시 생각해 봅시다. 그 코드는 다음과 같습니다.

```ocaml
fun p →
  let f = (fun () → incr p) in
  f();
  f()
```

먼저 명세를 명시적으로 넘겨 `xfun`을 호출하는 예를 보입니다. 여기서 함수 `f`는 참조 `p`를 증가시키는 것으로 명세됩니다. 함수 `f`의 본문은 단 한 번만 검증된다는 점을 눈여겨보세요. 코드에 나타나는 함수 `f`의 두 호출에 대한 추론은 증명 스크립트에서 `xfun`에 인자로 넘긴 명세에 기대어 이루어집니다.

```coq (links := 101)
Lemma triple_incrtwice : ∀ (p:loc) (n:int),
  triple (trm_app incrtwice p)
    (p ~~> n)
    (fun _ ⇒ p ~~> (n+2)).
Proof using.
  xwp.
  xfun (fun (f:val) ⇒ ∀ (m:int),
    triple (f())
      (p ~~> m)
      (fun _ ⇒ p ~~> (m+1))); intros f Hf.
  { intros.
    applys Hf. (* Hf는 f의 본문에 대한 가설의 이름입니다 *)
    clear Hf.
    xapp. (* triple_incr를 활용합니다 *) xsimpl. }
  xapp. (* Hf를 활용합니다. *)
  xapp. (* Hf를 활용합니다. *)
  xsimpl. math.
Qed.
```

다음으로 인자 없이 `xfun`을 호출하는 예를 보입니다. 지역 함수에 대한 가설로 주어지는 "일반적 명세"는 함수의 동작을 그 본문의 최약 사전 조건으로 기술하는 명제입니다. 함수의 호출에 대해 추론할 때 이 일반적 명세를 사용할 수 있습니다. 그 효과는 함수의 코드를 호출 지점에 인라인하는 것과 같습니다. 아래 예제에는 함수 `f`에 대한 호출이 두 번 들어 있습니다. 스크립트는 인자 없이 `xfun`을 호출합니다. 그러면 `f`의 두 호출은 각각 `incr` 호출을 실행합니다. 따라서 증명 스크립트에는 각각 명세 `triple_incr`를 활용하는 `xapp` 호출이 두 번 들어갑니다.

```coq (links := 102)
Lemma triple_incrtwice' : ∀ (p:loc) (n:int),
  triple (trm_app incrtwice p)
    (p ~~> n)
    (fun _ ⇒ p ~~> (n+2)).
Proof using.
  xwp.
  xfun; intros f Hf.
  xapp. (* Hf를 활용합니다 *)
  xapp. (* triple_incr를 활용합니다 *)
  xapp. (* Hf를 활용합니다 *)
  xapp. (* triple_incr를 활용합니다 *)
  xsimpl. math.
Qed.
```

### 7\. 지역 재귀 함수에 대한 연습문제
%%%
tag := "WPgen-lab373"
number := false
%%%

지역 함수를 사용해 for 루프를 인코딩하는 프로그램을 생각해 봅시다. 이 프로그램은 {ref "Repr"}[Repr] 장에서 소개한 `repeat` 프로그램을 일반화한 것입니다. 루프 함수는 루프의 경계 `a`와 `b`, 그리고 루프 본문을 기술하는 함수 `f`를 인자로 받습니다. `g`라는 이름의 지역적으로 정의된 재귀 함수가 `a` 이상 `b` 미만 범위의 모든 정수 값 `i`에 대해 `f` `i`를 실행하는 데 쓰입니다.

```ocaml
fun a b f →
  let g = (fix g i → if i < b then (f i; g (i+1)) end) in
  g a
```

```coq (links := 103)
Definition forloop : val :=
  <{ fun 'a 'b 'f ⇒
       let 'g = (fix_ 'g 'i ⇒
          let 'c = 'i < 'b in
          if 'c then
            'f 'i ;
            let 'j = 'i + 1 in
            'g 'j
          end) in
       'g 'a }>.
```

함수 `repeat`와 마찬가지로, `forloop`의 명세는 `int→hprop` 타입의 불변식 `I`를 사용해 표현됩니다. `f`에 대한 가설은 `f` `i` 호출이 `I` `i`를 만족하는 상태를 `I` `(i+1)`을 만족하는 상태로 바꾼다고 단언합니다. 단순하게 하기 위해 `a` `≤` `b`인 경우에 대해서만 함수를 명세합니다.

#### 연습문제: 별 4개, 표준, 특히 유용 (triple\_forloop)
%%%
tag := "WPgen-lab374"
number := false
%%%

함수 `forloop`를 검증하세요. 힌트: `xfun`에 `g`의 명세를 넘기세요. 귀납법을 준비하려면 `intros` `i.` `induction_wf` `IH:` `(upto` `b)` `i.` `intros` `Hi.`를 차례로 사용하세요. 그 밖에 택틱 `math_rewrite`가 증명의 한 지점에서 유용합니다.

```coq (links := 104)
Lemma triple_forloop : ∀ (I:int→hprop) (a b:int) (f:val),
  a ≤ b →
  (∀ i, a ≤ i ≤ b →
    triple (f i)
      (I i)
      (fun u ⇒ I (i+1))) →
  triple (forloop a b f)
    (I a)
    (fun r ⇒ I b).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 105)
End ExampleLocalFunWpgenRec.
End WPgenRec.
```

## 역사적 배경
%%%
tag := "WPgen-lab375"
number := false
%%%

호어 논리를 위한 검증 도구 중 다수는 최약 사전 조건 생성기에 기반합니다. 보통 이런 도구는 명세와 불변식이 주석으로 달린 소스 코드를 입력으로 받아, 프로그램의 정확성을 함축하는 논리식을 만들어 냅니다. 이 논리식은 보통 1차 논리로 표현되며, SMT 솔버 같은 자동화 도구로 해결됩니다.

반면 이 장에서 소개한 최약 사전 조건 생성기는 주석이 달리지 않은 코드에 적용됩니다. 따라서 명세나 불변식에 전혀 의존하지 않는 논리식을 만들어 냅니다. 체계적인 방식으로 구성할 수 있는 이런 식을 문헌에서는 "특성식(characteristic formula)"이라고 부릅니다. 특성식이라는 개념은 프로세스 계산법에 대한 {anchorRef "Bib-Hennessy-and_Milner_1985"}[\[Hennessy and Milner 1985\]]의 연구에서 도입되었습니다. 이 개념은 {anchorRef "Bib-Honda_2c_-Berger_2c__and_Yoshida_2006"}[\[Honda, Berger, and Yoshida 2006\]]에 의해 처음으로 프로그램 논리에 적용되었고, {anchorRef "Bib-Chargu_e9_raud-2010"}[\[Charguéraud 2010\]]의 박사 학위 연구에서 분리 논리에 적용되어 CFML로 이어졌습니다.

일반적으로 특성식은 프로그램의 의미론을 건전하게 기술할 뿐 아니라 완전하게 기술합니다. Charguéraud의 박사 학위 논문에서 완전성은 종이 위에서 증명되었으며, Rocq로 기계화한 증명은 단순한 IMP 언어에 대해서만 제공됩니다. 설령 `wp` `t` `Q` `==>` `wpgen` `t` `Q` 꼴의 결과를 Rocq로 증명한다 하더라도, 그런 완전성 결과는 비교적 만족스럽지 못할 것입니다. 실제로 이 함축은 프로그램이 어떤 동작을 보인다면 프로그램 논리를 사용해 그 프로그램이 그 동작을 보인다는 것을 증명할 수 있다고 단언합니다. 하지만 이 진술은 지역적 추론, 즉 프레임 규칙을 최대한 활용하는 추론을 담은 _보기 좋은_ 분리 논리 증명이 존재한다는 것까지 담아내지는 못합니다.

```coq
(* 2026-08-24 10:09 *)
```

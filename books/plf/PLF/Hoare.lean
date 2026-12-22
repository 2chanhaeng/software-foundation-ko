import VersoManual
import SFVerso
import PLF.Hoare.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Hoare: 호어 논리, 1부" =>
%%%
tag := "Hoare"
file := "Hoare"
number := false
%%%

```coq (links := 1)
Set Warnings "-notation-overridden".
From PLF Require Import Maps.
From Stdlib Require Import Bool.
From Stdlib Require Import Arith.
From Stdlib Require Import EqNat.
From Stdlib Require Import PeanoNat. Import Nat.
From Stdlib Require Import Lia.
From PLF Require Export Imp.
```

_Logical Foundations_(_Software Foundations_ 1권)의 마지막 장에서 우리는 강의 앞부분에서 개발한 수학적 도구를 작은 프로그래밍 언어인 Imp의 이론을 연구하는 데 적용하기 시작했습니다.

* 우리는 Imp의 _추상 구문 트리_ 타입을 정의하고, 이와 함께 프로그램의 _연산 의미론_을 명세하는 _평가 관계_(상태에 대한 부분 함수)를 정의했습니다.

  우리가 정의한 언어는 작지만, 가변 상태라는 근본적인 개념과 몇 가지 흔한 제어 구조를 비롯해 C, C++, Java 같은 본격적인 언어의 핵심 특징 일부를 담고 있습니다.

* 우리는 여러 가지 _메타이론적 성질_을 증명했습니다. 여기서 "메타"라는 말은 이 성질들이 그 언어로 작성된 특정 프로그램이 아니라 언어 전체에 대한 성질이라는 뜻입니다. 증명한 성질에는 다음과 같은 것들이 있었습니다.

  * 평가의 결정성

  * 정의를 적는 몇 가지 서로 다른 방식 사이의 동치(예를 들어 산술식 평가의 함수적 정의와 관계적 정의)

  * 특정 부류의 프로그램이 반드시 종료한다는 보장

  * 여러 유용한 프로그램 변환의 (의미를 보존한다는 뜻에서의) 정확성

  * 프로그램의 행동 동치({ref "Equiv"}[Equiv] 장에서)

여기서 멈추더라도 우리는 이미 쓸모 있는 것을 손에 넣은 셈입니다. 바로 프로그래밍 언어와 언어 기능을 정의하고 논의하기 위한, 수학적으로 정밀하고 유연하며 다루기 쉬운 도구 모음을 몇 가지 핵심 성질에 적용해 본 것입니다. 이 성질들은 모두 언어 설계자, 컴파일러 작성자, 사용자가 알고 싶어 할 만한 것들입니다. 실제로 이 가운데 상당수는 우리가 다루는 프로그래밍 언어를 이해하는 데 너무나 근본적이어서 우리가 이것들을 "정리"라고 의식조차 하지 못할 수도 있습니다. 하지만 직관적으로 자명해 보이는 성질이 때로는 꽤 미묘할 수 있습니다(때로는 미묘하게 틀리기도 합니다!).

언어 전체의 메타이론적 성질이라는 주제는 이 권의 뒷부분에서 _타입_과 _타입 건전성_을 논의할 때 다시 다룹니다. 하지만 이 장에서는 다른 종류의 문제로 눈을 돌립니다. 이 장의 목표는 _프로그램 검증_의 간단한 예제 몇 가지를 풀어 볼 수 있는 도구를 개발하는 것입니다. 즉, Imp의 정밀한 정의를 사용해 특정 프로그램이 그 동작에 대한 특정 명세를 만족한다는 것을 형식적으로 증명하는 것입니다.

우리는 _플로이드-호어 논리(Floyd-Hoare Logic)_, 흔히 줄여서 그냥 _호어 논리_라고 부르는 추론 체계를 개발할 것입니다. 이 체계에서는 Imp의 각 구문 구성 요소마다 범용 "증명 규칙"이 하나씩 주어지고, 이 규칙을 사용해 그 구성 요소가 들어간 프로그램의 정확성을 조합적으로 추론할 수 있습니다.

호어 논리는 1960년대에 시작되었으며 오늘날까지도 활발한 연구 대상입니다. 호어 논리는 학계와 산업계에서 실제 소프트웨어 시스템을 명세하고 검증하는 데 쓰이는 수많은 도구의 핵심에 자리 잡고 있습니다.

호어 논리는 두 가지 아름다운 아이디어를 결합합니다. 하나는 프로그램의 _명세_를 적는 자연스러운 방법이고, 다른 하나는 프로그램이 그러한 명세에 대해 올바르다는 것을 증명하는 _구조적 증명 기법_입니다. 여기서 "구조적"이라는 말은 증명의 구조가 그 증명이 다루는 프로그램의 구조를 그대로 반영한다는 뜻입니다.

# 단언
%%%
tag := "Hoare-lab52"
file := "Assertions"
number := false
%%%

_단언_이란 프로그램 메모리의 상태에 대한 논리적 주장, 형식적으로 말하면 `state`의 성질입니다.

```coq (links := 2)
Definition Assertion := state → Prop.
```

예를 들어,

* `fun` `st` `⇒` `st` `X` `=` `3`은 `X`의 값이 `3`인 상태 `st`에서 성립하고,

* `fun` `st` `⇒` `True`는 모든 상태에서 성립하며,

* `fun` `st` `⇒` `False`는 어떤 상태에서도 성립하지 않습니다.

## 연습문제: 별 1개, 표준, 선택 (assertions)
%%%
tag := "Hoare-lab53"
number := false
%%%

다음 단언들을 한국어(또는 여러분이 좋아하는 자연어)로 풀어 써 보세요.

```coq (links := 3)
Module ExAssertions.
Definition assertion1 : Assertion := fun st ⇒ st X ≤ st Y.
Definition assertion2 : Assertion :=
  fun st ⇒ st X = 3 ∨ st X ≤ st Y.
Definition assertion3 : Assertion :=
  fun st ⇒ st Z × st Z ≤ st X ∧
            ¬ (((S (st Z)) × (S (st Z))) ≤ st X).
Definition assertion4 : Assertion :=
  fun st ⇒ st Z = max (st X) (st Y).
(* 여기를 채우세요 *)
End ExAssertions.
☐
```

## 단언을 위한 표기법
%%%
tag := "Hoare-lab54"
number := false
%%%

단언을 이렇게 적는 방식은 두 가지 이유로 조금 번거로울 수 있습니다. (1) 우리가 적는 단언은 하나도 빠짐없이 `fun` `st` `⇒` 로 시작하게 되고, (2) 단언 안에서 변수를 조회할 때 쓰는 상태는 오직 이 상태 `st` 하나뿐입니다(서로 다른 두 메모리 상태를 동시에 이야기해야 할 일은 거의 없을 것입니다). 예제를 비형식적으로 논의할 때는 몇 가지 단순화 규약을 따르겠습니다. 맨 앞의 `fun` `st` `⇒`를 빼고, `st` `X`를 뜻할 때 그냥 `X`라고 적겠습니다. 따라서

```coq (links := 4)
fun st ⇒ st X = m
```

대신 그냥

```coq (links := 5)
{{ X = m }}.
```

이라고 적습니다.

여기서 "이중 중괄호" `{{`와 `}}`는 단언의 범위를 구분합니다. 아래에서 예를 더 보게 될 것입니다.

이 예는 호어 논리를 다루는 장들 전체에서 사용할 규약도 하나 보여 줍니다. 비형식적인 단언에서 `X`, `Y`, `Z` 같은 대문자는 Imp 변수이고, `x`, `y`, `m`, `n` 같은 소문자는 (`nat` 타입의) 보통 Rocq 변수입니다. 그래서 비형식적인 표현을 형식적인 표현으로 옮길 때 `X`는 `st` `X`로 바꾸지만 `m`은 그대로 둡니다. 위에서 설명한 규약은 [Imp](../lf/Imp/)에서 `<{` `com` `}>` 표기법을 만들 때와 마찬가지로, 강제 변환과 표기 스코프를 이용한 약간의 구문 마법으로 Rocq에서 구현할 수 있습니다. 이 새 표기법은 `aexp`, 숫자, `Prop`이 `{{` `_` `}}` 스코프 안에 나타나거나 Rocq가 어떤 식의 타입이 `Assertion`임을 알고 있을 때, 이것들을 자동으로 `Assertion`으로 끌어올립니다.

이런 표기법 꼼수가 어떻게 동작하는지 자세히 이해할 필요는 없으므로 HTML 판에서는 숨겨 두었습니다. (사실 우리도 그중 일부는 겨우 이해하고 있습니다!) 지저분한 세부 사항이 궁금하다면 Rocq 소스를 살펴보세요.

이 접근 방식에는 작은 한계가 하나 있습니다. 단언 안에 나타나는 함수 적용의 인자를 Imp 산술식으로 해석해야 할 때, 그 함수 적용이 상태를 적절히 사용하도록 자동으로 강제 변환할 방법이 없다는 것입니다. 그 대신 `(fun` `st` `⇒` `f` `(e₁` `st)` `..` `(en` `st)`를 뜻하는 표기법 `#f` `e₁` `..` `en`을 도입해서, 단언의 일부로 이런 함수 호출이 필요할 때 직접 표시할 수 있게 합니다.

특히 복잡한 단언을 표현하려면 가끔 Rocq에서 정의한 날것의 함수를 "탈출"시켜야 할 때가 있습니다. 이는 `{{` `$(raw_rocq)` `}}`처럼 `$` 접두사를 붙여서 할 수 있습니다.

예를 들어 `{{` `$(fun` `st` `⇒` `∀` `X,` `st` `X` `=` `0)` `}}`은 주어진 상태에서 `X`의 모든 변수가 `0`으로 매핑된다는 단언을 나타냅니다.

## 단언의 예
%%%
tag := "Hoare-lab55"
number := false
%%%

이 새 표기법을 활용한 단언의 예를 몇 가지 들어 보겠습니다.

```coq (links := 6)
Module  ExamplePrettyAssertions.
Definition assertion1 : Assertion := {{ X = 3 }}.
Definition assertion2 : Assertion := {{ True }}.
Definition assertion3 : Assertion := {{ False }}.
Definition assertion4 : Assertion := {{ True ∨ False }}.
Definition assertion5 : Assertion := {{ X ≤ Y }}.
Definition assertion6 : Assertion := {{ X = 3 ∨ X ≤ Y }}.
Definition assertion7 : Assertion := {{ Z = (#max X Y) }}.
Definition assertion8 : Assertion := {{ Z × Z ≤ X
                                        ∧  ¬ (((#S Z) × (#S Z)) ≤ X) }}.
Definition assertion9 : Assertion := {{ #add X Y > #max Y X }}.
End ExamplePrettyAssertions.
```

## 단언 함의
%%%
tag := "Hoare-lab56"
number := false
%%%

두 단언 `P`와 `Q`가 주어졌을 때, 어떤 상태 `st`에서 `P`가 성립할 때마다 `Q`도 성립하면 `P`가 `Q`를 _함의한다_고 말하고 `P` `->>` `Q`라고 적습니다.

```coq (links := 7)
Definition assert_implies (P Q : Assertion) : Prop :=
  ∀ st, P st → Q st.
```

_단언 함의_의 표기법이 "보통의" Rocq 함의 `→`와 닮았다는 점에 유의하세요.

```coq (links := 8)
Notation "P ->> Q" := (assert_implies P Q)
                        (at level 80) : hoare_spec_scope.
```

단언 사이의 함의에 대한 "iff" 변형도 필요합니다.

```coq (links := 9)
Notation "P <<->> Q" := (P ->> Q ∧ Q ->> P)
                          (at level 80) : hoare_spec_scope.
```

(여기서 `hoare_spec_scope` 표기는 이 표기법이 전역적인 것이 아니라 특정 문맥에서 쓰기 위한 것임을 Rocq에게 알려 줍니다.)

# 비형식적으로 본 호어 삼중쌍
%%%
tag := "Hoare-lab57"
file := "Hoare-Triples-Informally"
number := false
%%%

_호어 삼중쌍_은 어떤 명령을 실행하기 전과 후의 상태에 대한 주장입니다. 표준 표기법은

```coq (links := 10)
{P} c {Q}
```

이며, 그 뜻은 다음과 같습니다.

* 명령 `c`가 단언 `P`를 만족하는 상태에서 실행을 시작하고,

* `c`가 결국 어떤 최종 상태에서 종료한다면,

* 그 최종 상태는 단언 `Q`를 만족합니다.

단언 `P`를 이 삼중쌍의 _사전 조건_이라 하고, `Q`를 _사후 조건_이라 합니다.

Rocq에서는 홑중괄호가 이미 다른 용도로 쓰이고 있으므로, 호어 삼중쌍을 이중 중괄호로 적겠습니다.

```coq (links := 11)
{{P}} c {{Q}}
```

예를 들어,

* 호어 삼중쌍

  ```coq (links := 12)
  {{X = 0}} X := X + 1 {{X = 1}}
  ```

  은 명령 `X` `:=` `X` `+` `1`이 `X` `=` `0`인 상태를 `X` `=` `1`인 상태로 바꾼다는 것을 말합니다.

* 한편

  ```coq (links := 13)
  ∀ m, {{X = m}} X := X + 1 {{X = m + 1}}
  ```

  은 호어 삼중쌍 `{{X` `=` `m}}` `X` `:=` `X` `+` `1` `{{X` `=` `m` `+` `1}}`이 어떤 `m`을 고르더라도 타당하다는 것을 말하는 _명제_입니다. 두 단언에 나오는 `m`은 호어 삼중쌍 바깥에서 속박된 _Rocq_ 변수 `m`을 가리킨다는 점에 유의하세요.

## 연습문제: 별 1개, 표준, 선택 (triples)
%%%
tag := "Hoare-lab58"
number := false
%%%

다음을 한국어로 풀어 써 보세요.

```coq (links := 14)
1) {{True}} c {{X = 5}}

2) ∀ m, {{X = m}} c {{X = m + 5)}}

3) {{X ≤ Y}} c {{Y ≤ X}}

4) {{True}} c {{False}}

5) ∀ m,
     {{X = m}}
     c
     {{Y = real_fact m}}

6) ∀ m,
     {{X = m}}
     c
     {{(Z × Z) ≤ m ∧ ¬ (((S Z) × (S Z)) ≤ m)}}
```

```coq
(* 여기를 채우세요 *)
☐
```

## 연습문제: 별 1개, 표준, 선택 (valid\_triples)
%%%
tag := "Hoare-lab59"
number := false
%%%

다음 호어 삼중쌍 가운데 _타당한_ 것, 즉 `P`, `c`, `Q` 사이에 주장된 관계가 참인 것은 어느 것입니까?

```coq (links := 15)
1) {{True}} X := 5 {{X = 5}}

2) {{X = 2}} X := X + 1 {{X = 3}}

3) {{True}} X := 5; Y := 0 {{X = 5}}

4) {{X = 2 ∧ X = 3}} X := 5 {{X = 0}}

5) {{True}} skip {{False}}

6) {{False}} skip {{True}}

7) {{True}} while true do skip end {{False}}

8) {{X = 0}}
     while X = 0 do X := X + 1 end
   {{X = 1}}

9) {{X = 1}}
     while X ≠ 0 do X := X + 1 end
   {{X = 100}}
```

```coq
(* 여기를 채우세요 *)
☐
```

# 형식적으로 본 호어 삼중쌍
%%%
tag := "Hoare-lab60"
file := "Hoare-Triples-Formally"
number := false
%%%

타당한 호어 삼중쌍을 Rocq에서 다음과 같이 형식화합니다.

```coq (links := 16)
Definition valid_hoare_triple
           (P : Assertion) (c : com) (Q : Assertion) : Prop :=
  ∀ st st',
     st =[ c ]=> st' →
     P st  →
     Q st'.
```

호어 삼중쌍의 표기법

```coq (links := 17)
Notation "{{ P }} c {{ Q }}" :=
  (valid_hoare_triple P c Q)
    (at level 2, P custom assn at level 99, c custom com at level 99,
     Q custom assn at level 99)
    : hoare_spec_scope.
```

## 연습문제: 별 1개, 표준 (hoare\_post\_true)
%%%
tag := "Hoare-lab61"
number := false
%%%

`Q`가 모든 상태에서 성립하면, `Q`를 사후 조건으로 하는 삼중쌍은 모두 타당하다는 것을 증명하세요.

```coq (links := 18)
Theorem hoare_post_true : ∀ (P Q : Assertion) c,
  (∀ st, Q st) →
  {{P}} c {{Q}}.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 1개, 표준, 선택 (hoare\_pre\_false)
%%%
tag := "Hoare-lab62"
number := false
%%%

`P`가 어떤 상태에서도 성립하지 않으면, `P`를 사전 조건으로 하는 삼중쌍은 모두 타당하다는 것을 증명하세요.

```coq (links := 19)
Theorem hoare_pre_false : ∀ (P Q : Assertion) c,
  (∀ st, ¬ (P st)) →
  {{P}} c {{Q}}.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

# 증명 규칙
%%%
tag := "Hoare-lab63"
file := "Proof-Rules"
number := false
%%%

호어 논리의 목표는 특정 호어 삼중쌍이 타당함을 증명하는 _조합적인_ 방법을 제공하는 것입니다. 즉, 프로그램의 정확성 증명의 구조가 프로그램 자체의 구조를 그대로 반영하게 하고 싶습니다. 이를 위해 아래 절들에서는 Imp 명령의 서로 다른 구문 형태 각각에 대해 추론하는 규칙을 하나씩 소개합니다. 대입에 하나, 순차 실행에 하나, 조건문에 하나, 이런 식입니다. 그리고 여기에 더해 이것들을 서로 이어 붙이는 "구조" 규칙도 두어 개 소개합니다. 그러고 나면 `valid_hoare_triple`의 정의를 한 번도 펼치지 않고 이 증명 규칙들만으로 프로그램이 올바름을 증명할 수 있게 됩니다.

## Skip
%%%
tag := "Hoare-lab64"
number := false
%%%

`skip`은 상태를 바꾸지 않으므로 어떤 단언 `P`든 보존합니다.

```
--------------------  (hoare_skip)
{{ P }} skip {{ P }}
```

```coq (links := 20)
Theorem hoare_skip : ∀ P,
     {{P}} skip {{P}}.
Proof.
  intros P st st' H HP. inversion H; subst. assumption.
Qed.
```

## 순차 실행
%%%
tag := "Hoare-lab65"
number := false
%%%

명령 `c₁`이 `P`가 성립하는 어떤 상태든 `Q`가 성립하는 상태로 가져가고, `c₂`가 `Q`가 성립하는 어떤 상태든 `R`이 성립하는 상태로 가져간다면, `c₁`을 실행한 뒤 이어서 `c₂`를 실행하면 `P`가 성립하는 어떤 상태든 `R`이 성립하는 상태로 가져가게 됩니다.

```
 {{ P }} c₁ {{ Q }}
 {{ Q }} c₂ {{ R }}
---------------------  (hoare_seq)
{{ P }} c₁;c₂ {{ R }}
```

```coq (links := 21)
Theorem hoare_seq : ∀ P Q R c₁ c₂,
     {{Q}} c₂ {{R}} →
     {{P}} c₁ {{Q}} →
     {{P}} c₁; c₂ {{R}}.
Proof.
  intros P Q R c₁ c₂ H₁ H₂ st st' H₁₂ Pre.
  inversion H₁₂; subst.
  eauto.
Qed.
```

형식적인 규칙 `hoare_seq`에서는 전제가 거꾸로(`c₁`보다 `c₂`가 먼저) 주어진다는 점에 유의하세요. 이렇게 하면 이 규칙을 사용하게 될 많은 상황에서 정보가 흐르는 자연스러운 방향과 맞아떨어집니다. 호어 논리 증명을 구성하는 자연스러운 방법은 프로그램의 끝에서(최종 사후 조건에서) 시작해, 프로그램의 처음에 이를 때까지 사후 조건을 명령들을 거쳐 거꾸로 밀어 올리는 것이기 때문입니다.

## 대입
%%%
tag := "Hoare-lab66"
number := false
%%%

대입 규칙은 호어 논리의 증명 규칙 가운데 가장 근본적인 규칙입니다. 이 규칙이 어떻게 동작하는지 살펴봅시다.

다음과 같이 미완성인 호어 삼중쌍을 생각해 봅시다.

```coq (links := 22)
{{ ??? }}  X := Y  {{ X = 1 }}
```

`Y`를 `X`에 대입해서 `X`가 `1`인 상태로 끝나고 싶습니다. 사전 조건은 무엇이 될 수 있을까요?

한 가지 가능성은 `Y` `=` `1`입니다. `Y`가 이미 `1`이라면 이것을 `X`에 대입하면 `X`가 `1`이 되기 때문입니다. 이렇게 하면 타당한 호어 삼중쌍을 얻습니다.

```coq (links := 23)
{{ Y = 1 }}  X := Y  {{ X = 1 }}
```

이 사전 조건을 떠올리는 데에는 꽤 영리한 생각이 필요했을 것처럼 보일 수도 있습니다. 하지만 이것을 기계적으로 할 수 있는 방법이 있습니다. 사후 조건 `X` `=` `1`을 가져와 그 안의 `X`를 `Y`로 바꾸면, 즉 대입문의 왼쪽을 오른쪽으로 바꾸면 사전 조건 `Y` `=` `1`을 얻습니다.

같은 아이디어는 더 복잡한 경우에도 통합니다. 예를 들어

```coq (links := 24)
{{ ??? }}  X := X + Y  {{ X = 1 }}
```

에서 `X` `=` `1`의 `X`를 `X` `+` `Y`로 바꾸면 `X` `+` `Y` `=` `1`을 얻습니다. 이번에도 타당한 호어 삼중쌍이 나옵니다.

```coq (links := 25)
{{ X + Y = 1 }}  X := X + Y  {{ X = 1 }}
```

이 기법은 왜 통할까요? 사후 조건은 대입되는 변수 `X`에 대해 성립하기를 바라는 어떤 성질 `P`를 지정합니다. 이 경우 `P`는 "`1`과 같다"입니다. 삼중쌍을 완성해서 타당하게 만들려면, 그 성질이 `X`에 대해 성립함을 보장하는 사전 조건을 찾아야 합니다. 그런 사전 조건은 _`X`에 대입되는 것이 무엇이든_ 그것에 대해 같은 성질이 성립함을 보장해야 합니다. 따라서 이 예에서는 `X` `+` `Y`에 대해 "`1`과 같다"가 성립해야 합니다. 이 기법이 보장하는 것이 바로 이것입니다.

일반적으로 사후 조건은 임의의 단언 `Q`일 수 있고, 대입의 오른쪽은 임의의 산술식 `a`일 수 있습니다.

```coq (links := 26)
{{ ??? }}  X := a  {{ Q }}
```

그러면 사전 조건은 `Q`에서 `X`가 나타나는 곳을 모두 `a`로 바꾼 것이 됩니다. 이렇게 나타나는 곳을 바꾼다는 아이디어를 위한 표기법을 도입합시다. `Q` `[X` `⊢>` `a]`를 "`Q`에서 `X` 자리에 `a`를 치환한 것"이라는 뜻으로 정의합니다.

이로부터 대입에 대한 호어 논리 규칙을 얻습니다.

```coq (links := 27)
{{ Q [X ⊢> a] }}  X := a  {{ Q }}
```

이 규칙은 이렇게 읽을 수 있습니다. 문 `X` `:=` `a`가 단언 `Q`를 만족하는 상태에서 종료하기를 원한다면, `Q`에서 `X`가 나타나는 곳마다 `a`를 치환한 단언을 만족하는 상태에서 시작하는 것으로 충분합니다.

많은 사람들에게 이 규칙은 처음에는 "거꾸로" 된 것처럼 보입니다. 사후 조건에서 사전 조건 쪽으로 나아가기 때문입니다. 사실 이 방향으로 가는 것은 꽤 합리적입니다. 코드를 실행한 뒤에 무엇이 참이 될지를 규정하는 것은 사후 조건이므로, 대개 사후 조건이 더 중요하기 때문입니다.

그렇긴 하지만 "순방향" 대입 규칙을 세우는 것도 가능합니다. 이것은 뒤에서 몇몇 연습문제로 해 보겠습니다.

다음은 대입 규칙의 타당한 인스턴스 몇 가지입니다.

```coq (links := 28)
{{ (X ≤ 5) [X ⊢> X + 1] }}         (that is, X + 1 ≤ 5)
  X := X + 1
{{ X ≤ 5 }}

{{ (X = 3) [X ⊢> 3] }}              (that is, 3 = 3)
  X := 3
{{ X = 3 }}

{{ (0 ≤ X ∧ X ≤ 5) [X ⊢> 3] }}. (that is, 0 ≤ 3 ∧ 3 ≤ 5)
  X := 3
{{ 0 ≤ X ∧ X ≤ 5 }}
```

이 규칙을 형식화하려면 먼저 "단언 안의 Imp 변수 자리에 식을 치환한다"는 아이디어를 형식화해야 합니다. 이것을 단언 치환, 또는 `assertion_sub`이라고 부르겠습니다.

직관적으로 말하면, 명제 `P`, 변수 `X`, 산술식 `a`가 주어졌을 때 또 다른 명제 `P'`을 유도하고 싶습니다. 이 `P'`은 `P`와 완전히 같되, `P`가 `X`를 언급하는 곳마다 `a`를 언급해야 합니다.

이 연산은 {ref "Equiv"}[Equiv]에서 본, Imp 변수 자리에 Imp 식을 치환한다는 아이디어(`subst_aexp` 등)와 관련이 있습니다. 차이점은 여기서는 `P`가 임의의 Rocq 단언이므로 그 텍스트를 직접 "편집"할 수 없다는 것입니다.

하지만 다음과 같이 정의한, 갱신된 상태에서 `P`를 평가하면 같은 효과를 얻을 수 있습니다.

```coq (links := 29)
Definition assertion_sub X (a:aexp) (P:Assertion) : Assertion :=
  fun (st : state) ⇒ P (X !-> (aeval st a); st).

Notation "P [ X ⊢> a ]" := (assertion_sub X a P)
                              (in custom assn at level 10, left associativity,
                               P custom assn, X global, a custom com)
                          : assertion_scope.
```

이 표기법을 사용하면 이 연산을 다음과 같이 적을 수 있습니다.

```coq (links := 30)
P[ X ⊢> a ]
```

즉, `P` `[X` `⊢>` `a]`는 어떤 단언(이것을 `P'`이라고 부릅시다)을 나타냅니다. 이 단언은 `P`와 똑같이 동작하되, `P`가 현재 상태에서 변수 `X`를 조회하는 곳마다 `P'`은 그 대신 식 `a`의 값을 사용합니다.

이것이 어떻게 동작하는지 더 자세히 보기 위해 예제 두어 개로 어떤 일이 일어나는지 계산해 봅시다. 먼저 `P'`이 `(X` `≤` `5)` `[X` `⊢>` `3]`이라고 합시다. 좀 더 형식적으로 말하면 `P'`은 Rocq 식

```coq (links := 31)
fun st ⇒
  (fun st' ⇒ st' X ≤ 5)
  (X !-> aeval st 3 ; st),
```

이고, 이것은

```coq (links := 32)
fun st ⇒
  (fun st' ⇒ st' X ≤ 5)
  (X !-> 3 ; st)
```

로 단순화되며, 다시

```coq (links := 33)
fun st ⇒
  ((X !-> 3 ; st) X) ≤ 5
```

로, 마지막으로

```coq (links := 34)
fun st ⇒
  3 ≤ 5.
```

로 단순화됩니다. 즉, `P'`은 (예상대로) `3`이 `5`보다 작거나 같다는 단언입니다.

좀 더 흥미로운 예로, `P'`이 `(X` `≤` `5)` `[X` `⊢>` `X` `+` `1]`이라고 합시다. 형식적으로 `P'`은 Rocq 식

```coq (links := 35)
fun st ⇒
  (fun st' ⇒ st' X ≤ 5)
  (X !-> aeval st (X + 1); st),
```

이고, 이것은

```coq (links := 36)
fun st ⇒
  (X !-> aeval st (X + 1) ; st) X ≤ 5
```

로 단순화되며, 다시

```coq (links := 37)
fun st ⇒
  (aeval st (X + 1)) ≤ 5.
```

로 단순화됩니다. 즉, `P'`은 `X` `+` `1`이 최대 `5`라는 단언입니다.

몇 가지 논리적 동치의 예를 증명해 보면, 우리가 "단언 치환"의 직관적인 의미를 제대로 포착했다는 것을 형식적으로 보일 수 있습니다.

```coq (links := 38)
Example equivalent_assertion1 :
  {{ (X ≤ 5) [X ⊢> 3] }} <<->> {{ 3 ≤ 5 }}.
Proof.
  split; unfold assert_implies, assertion_sub; intros st H;
  simpl in *; apply H.
Qed.

Example equivalent_assertion2 :
  {{ (X ≤ 5) [X ⊢> X + 1] }} <<->> {{ (X + 1) ≤ 5 }}.
Proof.
  split; unfold assert_implies, assertion_sub; intros st H;
  simpl in *; apply H.
Qed.
```

이제 방금 정의한 치환 연산을 사용해서 대입에 대한 정확한 증명 규칙을 제시할 수 있습니다.

```
---------------------------  (hoare_asgn)
{{Q [X ⊢> a]}} X := a {{Q}}
```

이 규칙이 실제로 타당하다는 것을 형식적으로 증명할 수 있습니다.

```coq (links := 39)
Theorem hoare_asgn : ∀ Q X (a:aexp),
  {{Q [X ⊢> a]}} X := a {{Q}}.
Proof.
  intros Q X a st st' HE HQ.
  inversion HE. subst.
  unfold assertion_sub in HQ. simpl in HQ. assumption. Qed.
```

이 규칙을 사용해 호어 삼중쌍을 처음으로 형식적으로 증명해 봅시다.

```coq (links := 40)
Example assertion_sub_example :
  {{(X < 5) [X ⊢> X + 1]}}
    X := X + 1
  {{X < 5}}.
Proof.
  apply hoare_asgn. Qed.
```

물론 우리는 아마 다음과 같은 더 간단한 삼중쌍을 다루고 싶을 것입니다.

```coq (links := 41)
{{X < 4}} X := X + 1 {{X < 5}}
```

그렇게 하는 방법은 다음 절에서 살펴봅니다.

`∃`를 사용해 적절한 사전 조건을 제시하여 다음 호어 삼중쌍들을 완성한 다음, `apply` `hoare_asgn`으로 증명하세요. 이 택틱만으로 충분하지 않다면 삼중쌍을 제대로 완성했는지 다시 확인해 보세요.

### 연습문제: 별 2개, 표준, 선택 (hoare\_asgn\_examples1)
%%%
tag := "Hoare-lab67"
number := false
%%%

```coq (links := 42)
Example hoare_asgn_examples1 :
  ∃ P,
    {{ P }}
      X := 2 × X
    {{ X ≤ 10 }}.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준, 선택 (hoare\_asgn\_examples2)
%%%
tag := "Hoare-lab68"
number := false
%%%

```coq (links := 43)
Example hoare_asgn_examples2 :
  ∃ P,
    {{ P }}
      X := 3
    {{ 0 ≤  X ∧ X ≤ 5 }}.
Proof. (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준, 특히 유용 (hoare\_asgn\_wrong)
%%%
tag := "Hoare-lab69"
number := false
%%%

대입 규칙을 처음 보면 거의 모든 사람이 거꾸로 되었다고 느낍니다. 여전히 아리송하다면 다른 "순방향" 규칙들을 조금 생각해 보는 것이 도움이 될 수 있습니다. 다음은 겉보기에는 자연스러워 보이는 규칙입니다.

```
-----------------------------  (hoare_asgn_wrong)
{{ True }} X := a {{ X = a }}
```

이 규칙이 올바르지 않음을 보여 주는 반례를 제시하고, 그것을 사용해 아래 증명을 완성하여 그것이 정말로 반례임을 보이세요. (힌트: 이 규칙은 산술식 `a`에 대해 전칭 양화되어 있으므로, 반례에서는 규칙이 통하지 않는 `a`를 하나 제시해야 합니다.)

```coq (links := 44)
Theorem hoare_asgn_wrong : ∃ a:aexp,
  ¬ {{ True }} X := a {{ X = a }}.
Proof.
  (* 여기를 채우세요 *) Admitted.
(* 여기를 채우세요 *)
☐
```

### 연습문제: 별 3개, 고급, 선택 (hoare\_asgn\_fwd)
%%%
tag := "Hoare-lab70"
number := false
%%%

`X`의 원래 값을 기억해 두는 _매개변수_ `m`(Rocq 숫자)을 사용하면, 직관적으로 거꾸로가 아니라 "앞으로 진행하는" 대입 규칙을 정의할 수 있습니다.

```
----------------------------------------------------------------  (hoare_asgn_fwd)
                 {{fun st => P st /\ st X = m}}
                             X := a
{{fun st => P (X !-> m ; st) /\ st X = aeval (X !-> m ; st) a }}
```

사후 조건은 서로 다른 두 상태를 언급해야 하므로 "설탕을 걷어 낸" 형태로 적어야 한다는 점에 유의하세요. 대입이 일어나기 전의 상태 `st'`을 재구성하는 데 `X`의 원래 값을 사용합니다. (또한 이 규칙이 `hoare_asgn`보다 더 복잡하다는 점에도 유의하세요!)

이 규칙이 올바르다는 것을 증명하세요.

```coq (links := 45)
Theorem hoare_asgn_fwd :
  ∀ (m:nat) (a:aexp) (P : Assertion),
  {{P ∧ X = m}}
    X := a
  {{ $(fun st ⇒ (P (X !-> m ; st)
             ∧ st X = aeval (X !-> m ; st) a)) }}.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 고급, 선택 (hoare\_asgn\_fwd\_exists)
%%%
tag := "Hoare-lab71"
number := false
%%%

대입에 대한 순방향 규칙을 정의하는 또 다른 방법은 대입되는 변수의 이전 값에 대해 존재 양화하는 것입니다. 이 규칙이 올바르다는 것을 증명하세요.

```
-----------------------------------------  (hoare_asgn_fwd_exists)
           {{fun st => P st}}
                 X := a
{{fun st => exists m, P (X !-> m ; st) /\
    st X = aeval (X !-> m ; st) a }}
```

```coq (links := 46)
Theorem hoare_asgn_fwd_exists :
  ∀ a (P : Assertion),
  {{ P }}
    X := a
  {{ $(fun st ⇒ ∃ m, P (X !-> m ; st) ∧
                st X = aeval (X !-> m ; st) a) }}.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 귀결
%%%
tag := "Hoare-lab72"
number := false
%%%

때로는 호어 규칙에서 얻은 사전 조건과 사후 조건이 당면한 상황에서 우리가 원하는 것과 딱 맞지 않을 때가 있습니다. 논리적으로는 동치이지만 구문 형태가 달라서 증명하려는 목표와 단일화되지 않을 수도 있고, 실제로 우리가 필요로 하는 것보다 논리적으로 더 약하거나(사전 조건의 경우) 더 강할(사후 조건의 경우) 수도 있습니다.

예를 들어

```coq (links := 47)
{{(X = 3) [X ⊢> 3]}} X := 3 {{X = 3}},
```

은 대입 규칙에서 곧바로 나오지만,

```coq (links := 48)
{{True}} X := 3 {{X = 3}}
```

은 그렇지 않습니다. 이 삼중쌍은 타당하지만, `True`와 `(X` `=` `3)` `[X` `⊢>` `3]`이 구문적으로 같은 단언이 아니기 때문에 `hoare_asgn`의 인스턴스가 아닙니다.

하지만 두 단언은 논리적으로 _동치_이므로, 한 삼중쌍이 타당하다면 다른 삼중쌍도 당연히 타당해야 합니다. 이 관찰을 다음 규칙으로 포착할 수 있습니다.

```
{{P'}} c {{Q}}
  P <<->> P'
--------------
{{P}} c {{Q}}
```

이 생각을 조금 더 밀고 나가 보면, 타당한 삼중쌍의 사전 조건을 강화하거나 사후 조건을 약화하면 언제나 또 다른 타당한 삼중쌍이 나온다는 것을 알 수 있습니다. 이 관찰은 두 가지 _귀결 규칙_으로 포착됩니다.

```
{{P'}} c {{Q}}
   P ->> P'
--------------  (hoare_consequence_pre)
{{P}} c {{Q}}
```

```
{{P}} c {{Q'}}
   Q' ->> Q
--------------  (hoare_consequence_post)
{{P}} c {{Q}}
```

형식적인 버전은 다음과 같습니다.

```coq (links := 49)
Theorem hoare_consequence_pre : ∀ (P P' Q : Assertion) c,
  {{P'}} c {{Q}} →
  P ->> P' →
  {{P}} c {{Q}}.
Proof.
  unfold valid_hoare_triple, "->>".
  intros P P' Q c Hhoare Himp st st' Heval Hpre.
  apply Hhoare with (st := st).
  - assumption.
  - apply Himp. assumption.
Qed.

Theorem hoare_consequence_post : ∀ (P Q Q' : Assertion) c,
  {{P}} c {{Q'}} →
  Q' ->> Q →
  {{P}} c {{Q}}.
Proof.
  unfold valid_hoare_triple, "->>".
  intros P Q Q' c Hhoare Himp st st' Heval Hpre.
  apply Himp.
  apply Hhoare with (st := st).
  - assumption.
  - assumption.
Qed.
```

예를 들어 첫 번째 귀결 규칙은 다음과 같이 사용할 수 있습니다.

```coq (links := 50)
{{ True }} ->>
{{ (X = 1) [X ⊢> 1] }}
  X := 1
{{ X = 1 }}
```

형식적으로는 이렇습니다.

```coq (links := 51)
Example hoare_asgn_example1 :
  {{True}} X := 1 {{X = 1}}.
Proof.
  (* 수업 시간에 풀이함 *)
  eapply hoare_consequence_pre.
  - apply hoare_asgn.
  - unfold "->>", assertion_sub, t_update; simpl.
    intros st _. reflexivity.
Qed.
```

이 규칙을 사용해 앞에서 언급한 예제도 증명할 수 있습니다.

```coq (links := 52)
{{ X < 4 }} ->>
{{ (X < 5)[X ⊢> X + 1] }}
  X := X + 1
{{ X < 5 }}
```

형식적으로는 이렇습니다.

```coq (links := 53)
Example assertion_sub_example2 :
  {{X < 4}}
    X := X + 1
  {{X < 5}}.
Proof.
  (* 수업 시간에 풀이함 *)
  eapply hoare_consequence_pre.
  - apply hoare_asgn.
  - unfold "->>", assertion_sub, t_update.
    intros st H. simpl in ×. lia.
Qed.
```

마지막으로, 사전 조건과 사후 조건을 모두 바꿀 수 있게 해 주는 통합 귀결 규칙은 다음과 같습니다.

```
{{P'}} c {{Q'}}
   P ->> P'
   Q' ->> Q
---------------  (hoare_consequence)
 {{P}} c {{Q}}
```

```coq (links := 54)
Theorem hoare_consequence : ∀ (P P' Q Q' : Assertion) c,
  {{P'}} c {{Q'}} →
  P ->> P' →
  Q' ->> Q →
  {{P}} c {{Q}}.
Proof.
  intros P P' Q Q' c Htriple Hpre Hpost.
  apply hoare_consequence_pre with (P' := P').
  - apply hoare_consequence_post with (Q' := Q'); assumption.
  - assumption.
Qed.
```

## 자동화
%%%
tag := "Hoare-lab73"
number := false
%%%

지금까지 호어 삼중쌍으로 해 본 증명 가운데 상당수는 _Logical Foundations_의 [Auto](../lf/Auto/) 장에서 소개한 자동화 기법을 사용해 간소화할 수 있습니다.

`auto` 택틱이 증명 탐색의 일부로 정의를 `unfold`하도록 지시할 수 있다는 것을 떠올려 봅시다. 우리가 사용하고 있는 정의와 강제 변환에 대해 그런 힌트를 줍시다.

```coq (links := 55)
Hint Unfold assert_implies assertion_sub t_update : core.
Hint Unfold valid_hoare_triple : core.
Hint Unfold assert_of_Prop Aexp_of_nat Aexp_of_aexp : core.
```

또한 `auto`가 `intros`와 `apply`를 사용하는 증명을 탐색한다는 것도 떠올려 봅시다. 기본적으로 `auto`가 적용하는 정리에는 지역 가설들과 "core" 힌트 데이터베이스에 있는 정리들이 모두 포함됩니다.

아래에 다시 적은 `hoare_consequence_pre`의 증명은 이런 자동화를 쓰기에 안성맞춤인 곳으로 보입니다. 하는 일이라고는 `unfold`, `intros`, `apply`뿐이기 때문입니다. (`assumption`도 사용하지만, 이것은 그저 가설을 적용하는 것일 뿐입니다.)

```coq (links := 56)
Theorem hoare_consequence_pre' : ∀ (P P' Q : Assertion) c,
  {{P'}} c {{Q}} →
  P ->> P' →
  {{P}} c {{Q}}.
Proof.
  unfold valid_hoare_triple, "->>".
  intros P P' Q c Hhoare Himp st st' Heval Hpre.
  apply Hhoare with (st := st).
  - assumption.
  - apply Himp. assumption.
Qed.
```

하지만 `auto`를 쓰는 것만으로는 증명이 끝나지 않습니다.

```coq (links := 57)
Theorem hoare_consequence_pre'' : ∀ (P P' Q : Assertion) c,
  {{P'}} c {{Q}} →
  P ->> P' →
  {{P}} c {{Q}}.
Proof.
  auto. (* 진전 없음 *)
Abort.
```

문제는 증명의 `apply` `Hhoare` `with...` 부분입니다. Rocq는 우리의 도움 없이는 `st`를 어떻게 인스턴스화해야 할지 알아내지 못합니다. 하지만 많은 택틱에는, 보통 버전의 택틱이라면 막혀 버릴 상황에서도 _존재 변수_를 사용해 진전을 이루는 버전이 있다는 것을 떠올려 봅시다.

여기서 `eapply` 택틱은 `st`의 자리를 채울 존재 변수 `?st`를 도입하고, `eassumption`은 가정 `Heval`에서 `st`를 발견하면 `?st`를 `st`로 인스턴스화합니다. `eapply`를 사용한다는 것은 본질적으로 Rocq에게 "조금만 기다려. 빠진 부분은 증명 뒷부분에서 채워질 거야"라고 말하는 것입니다.

```coq (links := 58)
Theorem hoare_consequence_pre''' : ∀ (P P' Q : Assertion) c,
  {{P'}} c {{Q}} →
  P ->> P' →
  {{P}} c {{Q}}.
Proof.
  unfold valid_hoare_triple, "->>".
  intros P P' Q c Hhoare Himp st st' Heval Hpre.
  eapply Hhoare.
  - eassumption.
  - apply Himp. assumption.
Qed.
```

`eauto` 택틱은 증명 탐색의 일부로 `eapply`를 사용합니다. 그래서 사실 증명 전체를 단 한 줄로 해낼 수 있습니다.

```coq (links := 59)
Theorem hoare_consequence_pre'''' : ∀ (P P' Q : Assertion) c,
  {{P'}} c {{Q}} →
  P ->> P' →
  {{P}} c {{Q}}.
Proof.
  eauto.
Qed.
```

물론 `hoare_consequence_pre`의 원래 증명을 살펴보고 거기서 어떤 택틱을 사용했는지 확인해 보지 않고서는 여기서 `eauto`로 충분하다는 것을 예측하기 어렵습니다. 하지만 이제 그곳에서 `eauto`가 통했다는 것을 알았으니, `hoare_consequence_post`에서도 통할 가능성이 높습니다.

```coq (links := 60)
Theorem hoare_consequence_post' : ∀ (P Q Q' : Assertion) c,
  {{P}} c {{Q'}} →
  Q' ->> Q →
  {{P}} c {{Q}}.
Proof.
  eauto.
Qed.
```

앞에서 귀결 규칙을 사용하는 예로 들었던 증명(`hoare_asgn_example1`)도 `eapply`를 사용해 간소화할 수 있습니다.

```coq (links := 61)
Example hoare_asgn_example1' :
  {{True}} X := 1 {{X = 1}}.
Proof.
  eapply hoare_consequence_pre. (* 단언을 명시할 필요가 없음 *)
  - apply hoare_asgn.
  - unfold "->>", assertion_sub, t_update.
    intros st _. simpl. reflexivity.
Qed.
```

이 증명의 마지막 불릿도 자동화할 만한 후보로 보입니다.

```coq (links := 62)
Example hoare_asgn_example1'' :
  {{True}} X := 1 {{X = 1}}.
Proof.
  eapply hoare_consequence_pre.
  - apply hoare_asgn.
  - auto.
Qed.
```

이제 꽤 멋진 증명 스크립트가 되었습니다. 사용해야 할 호어 규칙만 지정하고, 나머지 저수준 세부 사항은 Rocq가 알아서 처리하도록 맡깁니다.

이쯤 되면 `hoare_consequence_pre`와 `hoare_asgn`을 힌트 데이터베이스에 추가하면 증명 _전체_를 자동화할 수 있다는 것이 눈에 들어올 것입니다. 이 장에서는 호어 규칙이 언제, 어떻게 사용되는지 더 잘 이해하기 위해 그렇게 하지 않겠습니다. 다음 장인 {ref "Hoare2"}[Hoare2]에서 호어 삼중쌍의 증명 전체를 자동화하는 방법을 더 깊이 살펴봅니다.

앞에서 귀결 규칙을 사용했던 또 다른 예인 `hoare_asgn_example2`는 자동화하려면 조금 더 손이 갑니다. 첫 줄은 `eapply`로 간소화할 수 있지만, 마지막 불릿은 `lia`가 필요하기 때문에 그냥 `auto`를 쓸 수는 없습니다.

```coq (links := 63)
Example assertion_sub_example2' :
  {{X < 4}}
    X := X + 1
  {{X < 5}}.
Proof.
  eapply hoare_consequence_pre.
  - apply hoare_asgn.
  - auto. (* 진전 없음 *)
    unfold "->>", assertion_sub, t_update.
    intros st H. simpl in ×. lia.
Qed.
```

그 불릿과 예제 1의 불릿을 모두 처리하는 택틱을 직접 만들어 봅시다.

```coq (links := 64)
Ltac assertion_auto :=
  try auto;  (* 위의 예제 1처럼 *)
  try (unfold "->>", assertion_sub, t_update;
       intros; simpl in *; lia). (* 예제 2처럼 *)

Example assertion_sub_example2'' :
  {{X < 4}}
    X := X + 1
  {{X < 5}}.
Proof.
  eapply hoare_consequence_pre.
  - apply hoare_asgn.
  - assertion_auto.
Qed.

Example hoare_asgn_example1''':
  {{True}} X := 1 {{X = 1}}.
Proof.
  eapply hoare_consequence_pre.
  - apply hoare_asgn.
  - assertion_auto.
Qed.
```

이번에도 꽤 멋진 증명 스크립트가 되었습니다. 단언에 관한 증명의 저수준 세부 사항이 모두 자동으로 처리되었습니다. 물론 `assertion_auto`가 단언에 대해 우리가 알고 싶어 할 만한 모든 것을 증명할 수 있는 것은 아닙니다. 여기에 마법은 없습니다! 하지만 꽤 쓸 만합니다.

### 연습문제: 별 2개, 표준 (hoare\_asgn\_examples\_2)
%%%
tag := "Hoare-lab74"
number := false
%%%

다음 삼중쌍들을 증명하세요. 위의 예제들을 따라 증명 스크립트가 깔끔하게 자동화되도록 해 보세요.

```coq (links := 65)
Example assertion_sub_ex₁' :
  {{ X ≤ 5 }}
    X := 2 × X
  {{ X ≤ 10 }}.
Proof.
  (* 여기를 채우세요 *) Admitted.

Example assertion_sub_ex₂' :
  {{ 0 ≤ 3 ∧ 3 ≤ 5 }}
    X := 3
  {{ 0 ≤ X ∧ X ≤ 5 }}.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 순차 실행 + 대입
%%%
tag := "Hoare-lab75"
number := false
%%%

다음은 순차 실행과 대입이 모두 들어 있는 프로그램의 예입니다. `hoare_seq`를 `hoare_consequence_pre` 및 `eapply` 택틱과 함께 사용하는 방식에 주목하세요.

```coq (links := 66)
Example hoare_asgn_example3 : ∀ (a:aexp) (n:nat),
  {{a = n}}
    X := a;
    skip
  {{X = n}}.
Proof.
  intros a n. eapply hoare_seq.
  - (* seq의 오른쪽 부분 *)
    apply hoare_skip.
  - (* seq의 왼쪽 부분 *)
    eapply hoare_consequence_pre.
    + apply hoare_asgn.
    + assertion_auto.
Qed.
```

비형식적으로는, 순차 실행 규칙을 사용한 증명을 중간 단언 `Q`를 `c₁`과 `c₂` 사이에 적은 "장식된 프로그램"으로 나타내면 보기 좋습니다.

```coq (links := 67)
         {{ a = n }}
X := a
         {{ X = n }};    <--- decoration for Q
skip
         {{ X = n }}
```

장식된 프로그램이라는 아이디어는 다음 장에서 훨씬 더 자세히 다시 다룹니다.

### 연습문제: 별 2개, 표준, 특히 유용 (hoare\_asgn\_example4)
%%%
tag := "Hoare-lab76"
number := false
%%%

다음 "장식된 프로그램"을 형식적 증명으로 옮기세요.

```coq (links := 68)
               {{ True }} ->>
               {{ 1 = 1 }}
X := 1
               {{ X = 1 }} ->>
               {{ X = 1 ∧ 2 = 2 }};
Y := 2
               {{ X = 1 ∧ Y = 2 }}
```

"`->>`" 장식이 쓰인 곳에 주목하세요. 각 장식은 `hoare_consequence_pre`를 사용하는 곳을 표시합니다.

시작을 돕기 위해 `X` `=` `1`을 중간 단언으로 명시적으로 지정하는 `hoare_seq` 사용을 미리 넣어 두었습니다.

```coq (links := 69)
Example hoare_asgn_example4 :
  {{ True }}
    X := 1;
    Y := 2
  {{ X = 1 ∧ Y = 2 }}.
Proof.
  eapply hoare_seq with (Q := {{ X = 1 }}).
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 3개, 표준 (swap\_exercise)
%%%
tag := "Hoare-lab77"
number := false
%%%

`X`와 `Y`의 값을 맞바꾸는 Imp 프로그램 `c`를 작성하고, 그 프로그램이 다음 명세를 만족함을 보이세요.

```coq (links := 70)
{{X ≤ Y}} c {{Y ≤ X}}
```

증명에서 `unfold` `valid_hoare_triple`를 사용할 필요가 없어야 합니다.

힌트:

* Imp 명령은 <\{...\}> 괄호로 감싸야 한다는 점을 기억하세요.

* 대입 규칙은 사후 조건에서 사전 조건 쪽으로, "뒤에서 앞으로" 적용할 때 가장 잘 통한다는 점을 기억하세요. 그러니 증명은 프로그램의 끝에서 시작해 처음 쪽으로 거슬러 올라가는 것이 좋습니다.

* `eapply`는 여러분의 친구라는 점을 기억하세요.)

```coq (links := 71)
Definition swap_program : com
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Theorem swap_exercise :
  {{X ≤ Y}}
    swap_program
  {{Y ≤ X}}.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 4개, 고급 (invalid\_triple)
%%%
tag := "Hoare-lab78"
number := false
%%%

`a`와 `n`을 어떻게 고르느냐에 따라

```coq (links := 72)
{{ a = n }} X := 3; Y := a {{ Y = n }}
```

이 타당한 호어 삼중쌍이 아닐 수 있음을 보이세요.

개념적 힌트: 이 삼중쌍이 타당하지 않게 되는 특정한 `a`와 `n`을 만들어 낸 다음, 그것을 사용해 증명을 완성하세요.

기술적 힌트: 아래의 가설 `H`는 `∀` `a` `n,` `...`로 시작합니다. 이 가설을 여러분이 만들어 낸 특정한 `a`와 `n`으로 인스턴스화하고 싶을 것입니다. `assert`와 `apply`로 그렇게 할 수도 있지만, (Logical Foundations의 [Tactics.v](../lf/Tactics/)에서 배웠듯이) Rocq에는 더 쉬운 택틱인 `specialize`가 있다는 것을 기억할지도 모르겠습니다.

```coq (links := 73)
specialize H with (a := your_a) (n := your_n)
```

이라고 적으면 이 가설이 `your_a`와 `your_n`으로 인스턴스화됩니다.

`a`와 `n`을 골랐다면 다음과 같이 진행하세요.

* 주어진 호어 삼중쌍이 타당하다는 (가정된) 사실을 이용해, `Y`가 어떤 값 `y₁`을 갖는 상태 `st'`을 유도하세요.

* 평가 규칙(`E_Seq`와 `E_Asgn`)을 사용해, 같은 최종 상태 `st'`에서 `Y`가 _다른_ 값 `y₂`를 가진다는 것을 보이세요.

* `y₁`과 `y₂`는 둘 다 `st'` `Y`와 같으므로 서로 같습니다. 하지만 우리는 둘이 서로 다르도록 골랐으므로 이것은 모순이고, 이로써 증명이 끝납니다.

```coq (links := 74)
Theorem invalid_triple : ¬ ∀ (a : aexp) (n : nat),
    {{ a = n }}
      X := 3; Y := a
    {{ Y = n }}.
Proof.
  unfold valid_hoare_triple.
  intros H.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 조건문
%%%
tag := "Hoare-lab79"
number := false
%%%

조건 명령에 대해 추론하려면 어떤 규칙이 필요할까요?

분명히, 어느 분기를 실행한 뒤에도 같은 단언 `Q`가 성립한다면 조건문 전체를 실행한 뒤에도 `Q`가 성립합니다. 그래서 다음과 같이 적고 싶어질 수도 있습니다.

```
         {{P}} c₁ {{Q}}
         {{P}} c₂ {{Q}}
--------------------------------
{{P}} if b then c₁ else c₂ {{Q}}
```

하지만 이 규칙은 꽤 약합니다. 예를 들어 이 규칙으로는

```coq (links := 75)
{{ True }}
  if X = 0
    then Y := 2
    else Y := X + 1
  end
{{ X ≤ Y }}
```

을 보일 수 없습니다. 이 규칙은 "then" 분기와 "else" 분기에서 대입이 일어나는 상태에 대해 충분한 정보를 주지 않기 때문입니다.

다행히 우리는 좀 더 정확하게 말할 수 있습니다. "then" 분기에서는 불리언 식 `b`가 `true`로 평가된다는 것을 알고, "else" 분기에서는 `false`로 평가된다는 것을 압니다. 이 정보를 규칙의 전제에서 사용할 수 있게 하면, `c₁`과 `c₂`의 동작(즉, 이 명령들이 사후 조건 `Q`를 성립시키는 이유)에 대해 추론할 때 활용할 정보가 더 많아집니다.

```
       {{P /\   b}} c₁ {{Q}}
       {{P /\ ~ b}} c₂ {{Q}}
------------------------------------  (hoare_if)
{{P}} if b then c₁ else c₂ end {{Q}}
```

이 규칙을 형식적으로 해석하려면 약간의 작업이 필요합니다. 엄밀히 말하면, 우리가 적은 단언 `P` `∧` `b`는 단언과 불리언 식의 논리곱입니다. 즉, 타입 검사를 통과하지 못합니다. 이를 바로잡으려면 임의의 bexp `b`를 단언으로 형식적으로 "끌어올리는" 방법이 필요합니다. "(주어진 상태에서) 불리언 식 `b`가 `true`로 평가된다"라는 단언을 `bassertion` `b`라고 적겠습니다.

```coq (links := 76)
Definition bassertion b : Assertion :=
  fun st ⇒ (beval st b = true).

Coercion bassertion : bexp >-> Assertion.

Arguments bassertion /.
```

`bassertion`에 관한 유용한 사실 하나:

```coq (links := 77)
Lemma bexp_eval_false : ∀ b st,
  beval st b = false → ¬ ((bassertion b) st).
Proof. congruence. Qed.

Hint Resolve bexp_eval_false : core.
```

`congruence` 택틱은 [Auto](../lf/Auto/)에서 `find_rwd` 택틱을 만들 때 지나가듯 언급했습니다. `find_rwd`와 마찬가지로 `congruence`는 `beval` `st` `b` `=` `false`와 `beval` `st` `b` `=` `true`가 둘 다 가정되어 있다는 것을 자동으로 찾아내고, 그 모순을 알아차린 뒤 `discriminate`를 써서 증명을 완료할 수 있습니다.

이제 조건문에 대한 호어 증명 규칙을 형식화하고 그것이 올바름을 증명할 수 있습니다.

```coq (links := 78)
Theorem hoare_if : ∀ P Q (b:bexp) c₁ c₂,
  {{ P ∧ b }} c₁ {{Q}} →
  {{ P ∧ ¬ b}} c₂ {{Q}} →
  {{P}} if b then c₁ else c₂ end {{Q}}.
```

즉, 표기법을 풀어 쓰면 다음과 같습니다.

```coq (links := 79)
Theorem hoare_if : ∀ P Q b c₁ c₂,
  {{fun st ⇒ P st ∧ bassertion b st}} c₁ {{Q}} →
  {{fun st ⇒ P st ∧ ¬ (bassertion b st)}} c₂ {{Q}} →
  {{P}} if b then c₁ else c₂ end {{Q}}.
```

```coq (links := 80)
Proof.
  intros P Q b c₁ c₂ HTrue HFalse st st' HE HP.
  inversion HE; subst; eauto.
Qed.
```

### 예제
%%%
tag := "Hoare-lab80"
number := false
%%%

다음은 이 규칙을 도입하는 동기로 썼던 프로그램이 우리가 원하던 명세를 만족한다는 형식적 증명입니다.

```coq (links := 81)
Example if_example :
  {{True}}
    if (X = 0)
      then Y := 2
      else Y := X + 1
    end
  {{X ≤ Y}}.
Proof.
  apply hoare_if.
  - (* Then *)
    eapply hoare_consequence_pre.
    + apply hoare_asgn.
    + assertion_auto. (* 진전 없음 *)
      unfold "->>", assertion_sub, t_update, bassertion.
      simpl. intros st [_ H]. apply eqb_eq in H.
      rewrite H. lia.
  - (* Else *)
    eapply hoare_consequence_pre.
    + apply hoare_asgn.
    + assertion_auto.
Qed.
```

앞에서 했던 것처럼, 호어 규칙과 관계없는 저수준 증명 스크립트를 모두 없앨 수 있으면 좋을 것입니다. 아쉽게도 우리가 작성한 `assertion_auto` 택틱으로는 역부족이었습니다. `if_example`의 증명을 보면 그 이유를 알 수 있습니다. 앞선 증명들에서는 필요하지 않았던 정의(`bassertion`)를 펼치고 정리(`eqb_eq`)를 사용해야 했습니다. 그러니 이것들을 택틱에 추가하고, 그러면서 택틱을 조금 정리해 봅시다.

```coq (links := 82)
Ltac assertion_auto' :=
  unfold "->>", assertion_sub, t_update, bassertion;
  intros; simpl in *;
  try rewrite → eqb_eq in *; (* 등식을 위해 *)
  auto; try lia.
```

이제 증명이 꽤 간결해졌습니다.

```coq (links := 83)
Example if_example'' :
  {{True}}
    if X = 0
      then Y := 2
      else Y := X + 1
    end
  {{X ≤ Y}}.
Proof.
  apply hoare_if.
  - eapply hoare_consequence_pre.
    + apply hoare_asgn.
    + assertion_auto'.
  - eapply hoare_consequence_pre.
    + apply hoare_asgn.
    + assertion_auto'.
Qed.
```

조금 더 줄일 수도 있습니다.

```coq (links := 84)
Example if_example''' :
  {{True}}
    if X = 0
      then Y := 2
      else Y := X + 1
    end
  {{X ≤ Y}}.
Proof.
  apply hoare_if; eapply hoare_consequence_pre;
    try apply hoare_asgn; try assertion_auto'.
Qed.
```

이후의 증명을 위해 `assertion_auto'`가 부등식도 처리하도록 확장해 두면 도움이 될 것입니다.

```coq (links := 85)
Ltac assertion_auto'' :=
  unfold "->>", assertion_sub, t_update, bassertion;
  intros; simpl in *;
  try rewrite → eqb_eq in *;
  try rewrite → leb_le in *;  (* 부등식을 위해 *)
  auto; try lia.
```

#### 연습문제: 별 2개, 표준 (if\_minus\_plus)
%%%
tag := "Hoare-lab81"
number := false
%%%

`hoare_if`를 사용해 아래 정리를 증명하세요. `unfold` `valid_hoare_triple`는 사용하지 마세요. 방금 정의한 `assertion_auto''` 택틱이 유용할 수 있습니다.

```coq (links := 86)
Theorem if_minus_plus :
  {{True}}
    if (X ≤ Y)
      then Z := Y - X
      else Y := X + Z
    end
  {{Y = X + Z}}.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 한쪽 조건문
%%%
tag := "Hoare-lab82"
number := false
%%%

이 연습문제에서는 `if₁` `b` `then` `c` `end` 형태의 "한쪽 조건문(one-sided conditional)"으로 Imp를 확장하는 것을 생각해 봅니다. 여기서 `b`는 불리언 식이고 `c`는 명령입니다. `b`가 `true`로 평가되면 명령 `c`가 평가됩니다. `b`가 `false`로 평가되면 `if₁` `b` `then` `c` `end`는 아무것도 하지 않습니다.

이 연습문제는 내용에 대한 이해를 다지는 데 도움이 될 것이므로, 뒤에 나오는 연습문제를 풀기 전에 먼저 이 연습문제를 끝내기를 권합니다.

첫 단계는 명령의 구문을 확장하고 늘 쓰던 표기법을 도입하는 것입니다. (전역 이름 공간을 어지럽히지 않도록 별도의 모듈 안에서 이 작업을 미리 해 두었습니다.)

```coq (links := 87)
Module If₁.

Inductive com : Type :=
  | CSkip : com
  | CAsgn : string → aexp → com
  | CSeq : com → com → com
  | CIf : bexp → com → com → com
  | CWhile : bexp → com → com
  | CIf1 : bexp → com → com.

Notation "'if₁' x 'then' y 'end'" :=
         (CIf1 x y)
             (in custom com at level 0, x custom com at level 99).
Notation "'skip'"  := CSkip
  (in custom com at level 0) : com_scope.
Notation "x := y"  := (CAsgn x y)
  (in custom com at level 0, x constr at level 0, y at level 85, no associativity,
    format "x  :=  y") : com_scope.
Notation "x ; y" := (CSeq x y)
  (in custom com at level 90,
    right associativity,
    format "'[v' x ; '/' y ']'") : com_scope.
Notation "'if' x 'then' y 'else' z 'end'" := (CIf x y z)
  (in custom com at level 89, x at level 99, y at level 99, z at level 99,
    format "'[v' 'if'  x  'then' '/  ' y '/' 'else' '/  ' z '/' 'end' ']'") : com_scope.
Notation "'while' x 'do' y 'end'" := (CWhile x y)
  (in custom com at level 89, x at level 99, y at level 99,
    format "'[v' 'while'  x  'do' '/  ' y '/' 'end' ']'") : com_scope.
```

#### 연습문제: 별 2개, 표준, 특히 유용 (if1\_ceval)
%%%
tag := "Hoare-lab83"
number := false
%%%

아래 관계 `ceval`에 `if₁`을 위한 새 평가 규칙 두 개를 추가하세요. `if`의 규칙들을 참고하세요.

```coq (links := 88)
Inductive ceval : com → state → state → Prop :=
  | E_Skip : ∀ st,
      st =[ skip ]=> st
  | E_Asgn  : ∀ st a₁ n x,
      aeval st a₁ = n →
      st =[ x := a₁ ]=> (x !-> n ; st)
  | E_Seq : ∀ c₁ c₂ st st' st'',
      st  =[ c₁ ]=> st'  →
      st' =[ c₂ ]=> st'' →
      st  =[ c₁ ; c₂ ]=> st''
  | E_IfTrue : ∀ st st' b c₁ c₂,
      beval st b = true →
      st =[ c₁ ]=> st' →
      st =[ if b then c₁ else c₂ end ]=> st'
  | E_IfFalse : ∀ st st' b c₁ c₂,
      beval st b = false →
      st =[ c₂ ]=> st' →
      st =[ if b then c₁ else c₂ end ]=> st'
  | E_WhileFalse : ∀ b st c,
      beval st b = false →
      st =[ while b do c end ]=> st
  | E_WhileTrue : ∀ st st' st'' b c,
      beval st b = true →
      st  =[ c ]=> st' →
      st' =[ while b do c end ]=> st'' →
      st  =[ while b do c end ]=> st''
(* 여기를 채우세요 *)

where "st '=[' c ']=>' st'" := (ceval c st st').

Hint Constructors ceval : core.
```

`if₁`의 규칙을 올바르게 정의했다면 다음 단위 테스트들은 그냥 `eauto`로 증명할 수 있어야 합니다.

```coq (links := 89)
Example if1true_test :
  empty_st =[ if₁ X = 0 then X := 1 end ]=> (X !-> 1).
Proof. (* 여기를 채우세요 *) Admitted.

Example if1false_test :
  (X !-> 2) =[ if₁ X = 0 then X := 1 end ]=> (X !-> 2).
Proof. (* 여기를 채우세요 *) Admitted.
☐
```

이제 호어 삼중쌍이 갱신된 `com` 타입을 사용하도록 호어 삼중쌍의 정의와 표기법을 다시 적어야 합니다.

```coq (links := 90)
Definition valid_hoare_triple
           (P : Assertion) (c : com) (Q : Assertion) : Prop :=
  ∀ st st',
       st =[ c ]=> st' →
       P st  →
       Q st'.

Hint Unfold valid_hoare_triple : core.

Notation "{{ P }} c {{ Q }}" :=
  (valid_hoare_triple P c Q)
    (at level 2, P custom assn at level 99, c custom com at level 99, Q custom assn at level 99)
    : hoare_spec_scope.
```

#### 연습문제: 별 2개, 표준 (hoare\_if₁)
%%%
tag := "Hoare-lab84"
number := false
%%%

`if₁`에 대한 호어 논리 증명 규칙을 고안하세요. 여러분의 규칙이 타당함을 보이는 `hoare_if₁`이라는 이름의 정리를 진술하고 증명하세요. `hoare_if`를 참고하세요. _완전한_ 규칙, 즉 가능한 한 많은 한쪽 조건문의 정확성을 증명하는 데 쓸 수 있는 규칙을 고안해 보세요. 또한 규칙을 _조합적으로_ 유지하도록 해 보세요. 즉, 전제에 나타나는 Imp 명령은 모두 구문적으로 결론에 있는 명령의 일부여야 합니다.

힌트: Rocq가 규칙의 일부를 단언으로 파싱하게 하는 데 어려움을 겪는다면, 그 부분이 단언 스코프에 있어야 한다고 직접 표시해 보세요. 예를 들어 `e`를 단언으로 파싱하게 하려면 `(e)%assertion`이라고 적습니다.

```coq
(* 여기를 채우세요 *)
```

예를 들어(`hoare_if1_good`), 여러분의 규칙은 다음 호어 삼중쌍이 타당함을 보일 수 있을 만큼 강해야 합니다.

```coq (links := 91)
{{ X + Y = Z }}
  if₁ Y ≠ 0 then
    X := X + Y
  end
{{ X = Z }}
```

```coq (links := 92)
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_hoare_if₁ : option (nat×string) := None.
☐
```

다음 연습문제를 풀기 전에, (사전 조건에 대한) 귀결 규칙과 대입 규칙을 새 `com` 타입에 맞게 다시 진술해야 합니다.

```coq (links := 93)
Theorem hoare_consequence_pre : ∀ (P P' Q : Assertion) c,
  {{P'}} c {{Q}} →
  P ->> P' →
  {{P}} c {{Q}}.
Proof.
  eauto.
Qed.

Theorem hoare_asgn : ∀ Q X a,
  {{Q [X ⊢> a]}} (X := a) {{Q}}.
Proof.
  intros Q X a st st' Heval HQ.
  inversion Heval; subst.
  auto.
Qed.
```

#### 연습문제: 별 2개, 표준 (hoare\_if1\_good)
%%%
tag := "Hoare-lab85"
number := false
%%%

여러분의 `if₁` 규칙을 사용해 다음 (타당한) 호어 삼중쌍을 증명하세요.

힌트: 이번에도 `assertion_auto''`를 쓰면 완전히 자동화된 증명에 거의 다 다가갈 수 있지만, 끝까지 가지는 못합니다. 나머지는 손으로 마무리해도 되고, 택틱을 더 손봐도 됩니다.

힌트: `Unable` `to` `unify` `"Imp.ceval` `Imp.CSkip` `st` `st'"` `with...` 같은 메시지가 보인다면, 아마도 이 연습문제보다 앞에 나온 정의나 정리(`e.g.,` `hoare_skip`)를 if₁이 추가된 새 버전의 Imp에 대해 다시 증명하지 않은 채 사용하고 있다는 뜻일 것입니다.

```coq (links := 94)
Lemma hoare_if1_good :
  {{ X + Y = Z }}
    if₁ Y ≠ 0 then
      X := X + Y
    end
  {{ X = Z }}.
Proof. (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 95)
End If₁.
```

## While 루프
%%%
tag := "Hoare-lab86"
number := false
%%%

`while` 루프에 대한 호어 규칙은 _명령 불변식_(command invariant), 또는 그냥 _불변식_이라는 아이디어에 바탕을 둡니다. 명령 불변식이란 명령을 실행하기 전에 참이라고 가정하면 실행한 뒤에도 참임이 보장되는 단언입니다.

즉,

```coq (links := 96)
{{P}} c {{P}}
```

가 성립하면 단언 `P`는 `c`의 명령 불변식입니다. 명령 불변식은 `c`를 실행하는 도중에는 일시적으로 거짓이 될 수 있지만, `c`가 끝날 때까지는 다시 참으로 회복되어야 한다는 점에 유의하세요.

`while` 규칙의 첫 번째 시도로 다음과 같은 규칙을 생각해 볼 수 있습니다.

```coq (links := 97)
       {{P}} c {{P}}
---------------------------
{{P} while b do c end {{P}}
```

이 규칙은 타당합니다. 전제가 요구하는 대로 `P`가 `c`의 명령 불변식이라면, 루프 본문이 몇 번 실행되든 루프가 마침내 끝났을 때 `P`는 참일 것입니다.

하지만 이 규칙은 결정적인 정보 두 가지를 빠뜨리고 있습니다. 첫째, 루프는 `b`가 거짓이 될 때 종료합니다. 따라서 결론의 사후 조건을 강화할 수 있습니다.

```coq (links := 98)
        {{P}} c {{P}}
---------------------------------
{{P} while b do c end {{P ∧ ¬b}}
```

둘째, 루프 본문은 `b`가 참일 때만 실행됩니다. 따라서 전제의 사전 조건도 강화할 수 있습니다.

```coq (links := 99)
      {{P ∧ b}} c {{P}}
--------------------------------- (hoare_while)
{{P} while b do c end {{P ∧ ¬b}}
```

이것이 호어 `while` 규칙입니다. 이 규칙이 `skip`과 조건문의 측면을 어떻게 결합하는지 눈여겨보세요.

* 루프 본문이 한 번도 실행되지 않는다면, 사전 조건이 그대로 살아남아 사후 조건(의 일부)이 된다는 점에서 이 규칙은 `skip`과 비슷합니다.

* 조건문과 마찬가지로, 하위 명령에 진입할 때 루프 조건 `b`가 성립한다고 가정할 수 있습니다.

```coq (links := 100)
Theorem hoare_while : ∀ P (b:bexp) c,
  {{P ∧ b}} c {{P}} →
  {{P}} while b do c end {{P ∧ ¬ b}}.
Proof.
  intros P b c Hhoare st st' Heval HP.
  (* Heval에 대한 귀납법으로 진행합니다. "계속 루프를
     도는" 경우에 그 가설들이 c만이 아니라 루프 전체에 대해
     이야기하기 때문입니다. remember는 원래 명령을 가설에
     남겨 두기 위해 사용합니다. 그렇지 않으면 귀납법을 하는
     동안 사라져 버립니다. inversion을 사용해 while이 관련된
     경우를 제외한 모든 경우를 치워 버립니다. *)
  remember <{while b do c end}> as original_command eqn:Horig.
  induction Heval;
    try (inversion Horig; subst; clear Horig);
    eauto.
Qed.
```

다음이 타당한 호어 삼중쌍이면 `P`를 `while` `b` `do` `c` `end`의 _루프 불변식_이라고 부릅니다.

```coq (links := 101)
{{P ∧ b}} c {{P}}
```

이는 루프 본문이 실행될 때마다 루프 본문이 끝나는 시점에 `P`가 참이 된다는 뜻입니다. `P`가 `b`와 모순된다면 사전 조건이 거짓이므로 이것은 자명하게 성립합니다.

예를 들어 `X` `=` `0`은

```coq (links := 102)
while X = 2 do X := 1 end
```

의 루프 불변식입니다. 이 프로그램은 결코 루프에 진입하지 않기 때문입니다.

프로그램

```coq (links := 103)
while Y > 10 do Y := Y - 1; Z := Z + 1 end
```

는 흥미로운 루프 불변식

```coq (links := 104)
X = Y + Z
```

를 가집니다. 이 불변식은 루프 조건과 모순되지 않지만,

```coq (links := 105)
Y := Y - 1; Z := Z + 1
```

의 명령 불변식도 아니라는 점에 유의하세요. X = 5, Y = 0, Z = 5일 때 이 명령을 실행하면 Y + Z가 6이 되기 때문입니다. 루프 조건 `Y` `>` `10`이 이런 일이 일어나지 않도록 보장합니다. 다음 장에서 이런 루프 불변식을 많이 보게 될 것입니다.

```coq (links := 106)
Example while_example :
  {{X ≤ 3}}
    while (X ≤ 2) do
      X := X + 1
    end
  {{X = 3}}.
 Proof.
  eapply hoare_consequence_post.
  - apply hoare_while.
    eapply hoare_consequence_pre.
    + apply hoare_asgn.
    + assertion_auto''.
  - assertion_auto''.
Qed.
```

루프가 결코 종료하지 않는다면 어떤 사후 조건이든 성립합니다.

```coq (links := 107)
Theorem always_loop_hoare : ∀ Q,
  {{True}} while true do skip end {{Q}}.
Proof.
  intros Q.
  eapply hoare_consequence_post.
  - apply hoare_while. apply hoare_post_true. auto.
  - simpl. intros st [Hinv Hguard]. congruence.
Qed.
```

물론 `valid_hoare_triple`의 정의가 명령이 종료할 때_만_ 사후 조건이 성립해야 한다고 단언한다는 것을 떠올려 보면 이 결과는 놀랍지 않습니다. 명령이 종료하지 않는다면 사후 조건에 대해 원하는 것은 무엇이든 증명할 수 있습니다.

명령이 종료한다는 것을 증명하지 않고 명령이 종료_한다면_ 어떤 일이 일어나는지를 명세하는 호어 규칙들은 _부분_ 정확성의 논리를 기술한다고 말합니다. 명령이 반드시 종료해야 한다는 것까지 명세하는 _완전_ 정확성에 대한 호어 규칙을 제시하는 것도 가능합니다. 완전 정확성은 이 교재의 범위를 벗어납니다.

### 연습문제: `REPEAT`
%%%
tag := "Hoare-lab87"
number := false
%%%

#### 연습문제: 별 4개, 고급, 선택 (hoare\_repeat)
%%%
tag := "Hoare-lab88"
number := false
%%%

이 연습문제에서는 우리의 명령 언어에 새 명령 `REPEAT` c `until` b `end`를 추가합니다. 여러분은 `REPEAT`의 평가 규칙을 작성하고, 이 명령이 들어간 프로그램을 위한 새 호어 규칙을 언어에 추가하게 됩니다. (평가 규칙은 [Auto](../lf/Auto/) 장의 예제에 나와 있다는 것을 기억할지도 모르겠습니다. 그것을 엿보지 말고 여기서 스스로 알아내 보세요.)

```coq (links := 108)
Module RepeatExercise.

Inductive com : Type :=
  | CSkip : com
  | CAsgn : string → aexp → com
  | CSeq : com → com → com
  | CIf : bexp → com → com → com
  | CWhile : bexp → com → com
  | CRepeat : com → bexp → com.
```

`REPEAT`는 `while`처럼 동작하지만, 루프 조건을 본문을 실행할 때마다 그 _뒤에_ 검사하며, 루프 조건이 _거짓_인 동안 루프를 반복한다는 점이 다릅니다. 이 때문에 본문은 언제나 적어도 한 번은 실행됩니다.

```coq (links := 109)
Notation "'repeat' e₁ 'until' b₂ 'end'" :=
          (CRepeat e₁ b₂)
              (in custom com at level 0,
               e₁ custom com at level 99, b₂ custom com at level 99).
Notation "'skip'"  := CSkip
  (in custom com at level 0) : com_scope.
Notation "x := y"  := (CAsgn x y)
  (in custom com at level 0, x constr at level 0, y at level 85, no associativity,
    format "x  :=  y") : com_scope.
Notation "x ; y" := (CSeq x y)
  (in custom com at level 90,
    right associativity,
    format "'[v' x ; '/' y ']'") : com_scope.
Notation "'if' x 'then' y 'else' z 'end'" := (CIf x y z)
  (in custom com at level 89, x at level 99, y at level 99, z at level 99,
    format "'[v' 'if'  x  'then' '/  ' y '/' 'else' '/  ' z '/' 'end' ']'") : com_scope.
Notation "'while' x 'do' y 'end'" := (CWhile x y)
  (in custom com at level 89, x at level 99, y at level 99,
    format "'[v' 'while'  x  'do' '/  ' y '/' 'end' ']'") : com_scope.
```

아래 `ceval`에 `REPEAT`를 위한 새 규칙들을 추가하세요. `while`의 규칙을 참고해도 되지만, `REPEAT`의 본문은 언제나 적어도 한 번은 실행되어야 하고 루프는 루프 조건이 참이 될 때 끝난다는 점을 기억하세요.

```coq (links := 110)
Inductive ceval : state → com → state → Prop :=
  | E_Skip : ∀ st,
      st =[ skip ]=> st
  | E_Asgn  : ∀ st a₁ n x,
      aeval st a₁ = n →
      st =[ x := a₁ ]=> (x !-> n ; st)
  | E_Seq : ∀ c₁ c₂ st st' st'',
      st  =[ c₁ ]=> st'  →
      st' =[ c₂ ]=> st'' →
      st  =[ c₁ ; c₂ ]=> st''
  | E_IfTrue : ∀ st st' b c₁ c₂,
      beval st b = true →
      st =[ c₁ ]=> st' →
      st =[ if b then c₁ else c₂ end ]=> st'
  | E_IfFalse : ∀ st st' b c₁ c₂,
      beval st b = false →
      st =[ c₂ ]=> st' →
      st =[ if b then c₁ else c₂ end ]=> st'
  | E_WhileFalse : ∀ b st c,
      beval st b = false →
      st =[ while b do c end ]=> st
  | E_WhileTrue : ∀ st st' st'' b c,
      beval st b = true →
      st  =[ c ]=> st' →
      st' =[ while b do c end ]=> st'' →
      st  =[ while b do c end ]=> st''
(* 여기를 채우세요 *)

where "st '=[' c ']=>' st'" := (ceval st c st').
```

위에서 본 정의 두어 개를 새 `ceval`을 사용하도록 여기에 복사해 두었습니다.

```coq (links := 111)
Definition valid_hoare_triple (P : Assertion) (c : com) (Q : Assertion)
                        : Prop :=
  ∀ st st', st =[ c ]=> st' → P st → Q st'.

Notation "{{ P }} c {{ Q }}" :=
  (valid_hoare_triple P c Q)
    (at level 2, P custom assn at level 99, c custom com at level 99, Q custom assn at level 99)
    : hoare_spec_scope.
```

`repeat`의 평가 규칙을 제대로 작성했는지 확인하기 위해 `ex1_repeat`가 올바르게 평가된다는 것을 증명하세요.

```coq (links := 112)
Definition ex1_repeat :=
  <{ repeat
       X := 1;
       Y := Y + 1
     until (X = 1) end }>.

Theorem ex1_repeat_works :
  empty_st =[ ex1_repeat ]=> (Y !-> 1 ; X !-> 1).
Proof.
  (* 여기를 채우세요 *) Admitted.
```

이제 `repeat` 명령에 대한 적절한 증명 규칙을 표현하는 정리 `hoare_repeat`를 진술하고 증명하세요. `hoare_while`을 본보기로 삼고, 규칙을 가능한 한 정확하게 만들어 보세요.

```coq
(* 여기를 채우세요 *)
```

만점을 받으려면 여러분의 규칙으로 다음의 타당한 호어 삼중쌍을 증명할 수 있는지 (비형식적으로) 확인하세요.

```coq (links := 113)
{{ X > 0 }}
  repeat
    Y := X;
    X := X - 1
  until X = 0 end
{{ X = 0 ∧ Y > 0 }}
```

```coq (links := 114)
End RepeatExercise.

(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_hoare_repeat : option (nat×string) := None.
☐
```

# 요약
%%%
tag := "Hoare-lab89"
file := "Summary"
number := false
%%%

지금까지 Imp 프로그램에 대해 추론하는 도구로 호어 논리를 소개했습니다. 호어 논리의 규칙은 다음과 같습니다.

```
-------------------------  (hoare_asgn)
{{Q [X ⊢> a]}} X:=a {{Q}}
```

```
--------------------  (hoare_skip)
{{ P }} skip {{ P }}
```

```
 {{ P }} c₁ {{ Q }}
 {{ Q }} c₂ {{ R }}
---------------------  (hoare_seq)
{{ P }} c₁;c₂ {{ R }}
```

```
       {{P /\   b}} c₁ {{Q}}
       {{P /\ ~ b}} c₂ {{Q}}
------------------------------------  (hoare_if)
{{P}} if b then c₁ else c₂ end {{Q}}
```

```
        {{P /\ b}} c {{P}}
-----------------------------------  (hoare_while)
{{P}} while b do c end {{P /\ ~ b}}
```

```
{{P'}} c {{Q'}}
   P ->> P'
   Q' ->> Q
---------------  (hoare_consequence)
 {{P}} c {{Q}}
```

이 장의 주된 과제는 호어 논리의 규칙을 _정의_하고 그 정의가 건전함을 증명하는 것이었습니다. 이것을 해냈으니 이제 호어 논리 _안에서_ 작업하면서 특정 프로그램이 특정 호어 삼중쌍을 만족함을 증명해 나갈 수 있습니다. 다음 장에서는 호어 논리를 사용해 더 흥미로운 프로그램이 그 동작에 대한 흥미로운 명세를 만족함을 증명하는 방법을 살펴봅니다.

결정적으로, 그때는 호어 삼중쌍의 정의를 다시는 `unfold`하지 않을 것입니다. 즉, 호어 논리의 규칙들을 프로그램에 대해 추론하기 위한 닫힌 세계로 받아들일 것입니다.

# 추가 연습문제
%%%
tag := "Hoare-lab90"
file := "Additional-Exercises"
number := false
%%%

## Havoc
%%%
tag := "Hoare-lab91"
number := false
%%%

이 연습문제에서는 `HAVOC` 명령에 대한 증명 규칙을 유도합니다. 이 명령은 [Imp](../lf/Imp/) 장에 나온 비결정적 `any` 식과 비슷합니다.

먼저 이 작업을 별도의 모듈 안에 넣고, Himp 명령의 구문과 큰 걸음 의미론을 다시 살펴봅시다.

```coq (links := 115)
Module Himp.

Inductive com : Type :=
  | CSkip : com
  | CAsgn : string → aexp → com
  | CSeq : com → com → com
  | CIf : bexp → com → com → com
  | CWhile : bexp → com → com
  | CHavoc : string → com.

Notation "'havoc' l" := (CHavoc l)
                          (in custom com at level 60, l constr at level 0).
Notation "'skip'"  := CSkip
  (in custom com at level 0) : com_scope.
Notation "x := y"  := (CAsgn x y)
  (in custom com at level 0, x constr at level 0, y at level 85, no associativity,
    format "x  :=  y") : com_scope.
Notation "x ; y" := (CSeq x y)
  (in custom com at level 90,
    right associativity,
    format "'[v' x ; '/' y ']'") : com_scope.
Notation "'if' x 'then' y 'else' z 'end'" := (CIf x y z)
  (in custom com at level 89, x at level 99, y at level 99, z at level 99,
    format "'[v' 'if'  x  'then' '/  ' y '/' 'else' '/  ' z '/' 'end' ']'") : com_scope.
Notation "'while' x 'do' y 'end'" := (CWhile x y)
  (in custom com at level 89, x at level 99, y at level 99,
    format "'[v' 'while'  x  'do' '/  ' y '/' 'end' ']'") : com_scope.

Inductive ceval : com → state → state → Prop :=
  | E_Skip : ∀ st,
      st =[ skip ]=> st
  | E_Asgn  : ∀ st a₁ n x,
      aeval st a₁ = n →
      st =[ x := a₁ ]=> (x !-> n ; st)
  | E_Seq : ∀ c₁ c₂ st st' st'',
      st  =[ c₁ ]=> st'  →
      st' =[ c₂ ]=> st'' →
      st  =[ c₁ ; c₂ ]=> st''
  | E_IfTrue : ∀ st st' b c₁ c₂,
      beval st b = true →
      st =[ c₁ ]=> st' →
      st =[ if b then c₁ else c₂ end ]=> st'
  | E_IfFalse : ∀ st st' b c₁ c₂,
      beval st b = false →
      st =[ c₂ ]=> st' →
      st =[ if b then c₁ else c₂ end ]=> st'
  | E_WhileFalse : ∀ b st c,
      beval st b = false →
      st =[ while b do c end ]=> st
  | E_WhileTrue : ∀ st st' st'' b c,
      beval st b = true →
      st  =[ c ]=> st' →
      st' =[ while b do c end ]=> st'' →
      st  =[ while b do c end ]=> st''
  | E_Havoc : ∀ st x n,
      st =[ havoc x ]=> (x !-> n ; st)

where "st '=[' c ']=>' st'" := (ceval c st st').

Hint Constructors ceval : core.
```

호어 삼중쌍의 정의는 이전과 똑같습니다.

```coq (links := 116)
Definition valid_hoare_triple (P:Assertion) (c:com) (Q:Assertion) : Prop :=
  ∀ st st', st =[ c ]=> st' → P st → Q st'.

Hint Unfold valid_hoare_triple : core.

Notation "{{ P }} c {{ Q }}" :=
  (valid_hoare_triple P c Q)
    (at level 2, P custom assn at level 99, c custom com at level 99, Q custom assn at level 99)
    : hoare_spec_scope.
```

사전 조건에 대한 귀결 규칙도 이전과 똑같습니다.

```coq (links := 117)
Theorem hoare_consequence_pre : ∀ (P P' Q : Assertion) c,
  {{P'}} c {{Q}} →
  P ->> P' →
  {{P}} c {{Q}}.
Proof. eauto. Qed.
```

### 연습문제: 별 3개, 고급 (hoare\_havoc)
%%%
tag := "Hoare-lab92"
number := false
%%%

아래에서 `havoc_pre`를 정의하여 `HAVOC` 명령에 대한 호어 규칙을 완성하고, 그렇게 얻은 규칙이 올바르다는 것을 증명하세요.

```coq (links := 118)
Definition havoc_pre (X : string) (Q : Assertion) (st : total_map nat) : Prop
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Theorem hoare_havoc : ∀ (Q : Assertion) (X : string),
  {{ $(havoc_pre X Q) }} havoc X {{ Q }}.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 3개, 고급 (havoc\_post)
%%%
tag := "Hoare-lab93"
number := false
%%%

주어진 명령은 하나도 바꾸지 말고 다음 증명을 완성하세요. 증명을 완성할 수 없다면 아마도 여러분의 `havoc_pre` 정의가 너무 강한 것입니다. `havoc_post`를 증명할 수 있도록 정의를 완화할 방법을 찾아보세요.

힌트: 지금까지 만든 `assertion_auto` 택틱들은 여기서 도움이 되지 않습니다. 손으로 진행해야 합니다.

```coq (links := 119)
Theorem havoc_post : ∀ (P : Assertion) (X : string),
  {{ P }} havoc X {{ $(fun st ⇒ ∃ (n:nat), ({{P [X ⊢> n] }}) st) }}.
Proof.
  intros P X. eapply hoare_consequence_pre.
  - apply hoare_havoc.
  - (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 120)
End Himp.
```

## Assert와 Assume
%%%
tag := "Hoare-lab94"
number := false
%%%

### 연습문제: 별 4개, 표준 (assert\_vs\_assume)
%%%
tag := "Hoare-lab95"
number := false
%%%

이 연습문제에서는 IMP를 두 명령 `assert`와 `assume`으로 확장합니다. 두 명령 모두 프로그램의 이 지점에 도달할 때마다 특정 단언이 성립해야 한다는 것을 나타내는 방법입니다. 하지만 둘은 다음과 같이 다릅니다.

* `assert` 문이 실패하면 프로그램은 오류 상태에 빠져 종료합니다.

* `assume` 문이 실패하면 프로그램은 아예 평가되지 않습니다. 다시 말해 프로그램이 막혀서 최종 상태를 갖지 못합니다.

새로운 명령 집합은 다음과 같습니다.

```coq (links := 121)
Module HoareAssertAssume.

Inductive com : Type :=
  | CSkip : com
  | CAsgn : string → aexp → com
  | CSeq : com → com → com
  | CIf : bexp → com → com → com
  | CWhile : bexp → com → com
  | CAssert : bexp → com
  | CAssume : bexp → com.

Notation "'assert' l" := (CAssert l)
                           (in custom com at level 8, l custom com at level 0).
Notation "'assume' l" := (CAssume l)
                          (in custom com at level 8, l custom com at level 0).
Notation "'skip'"  := CSkip
  (in custom com at level 0) : com_scope.
Notation "x := y"  := (CAsgn x y)
  (in custom com at level 0, x constr at level 0, y at level 85, no associativity,
    format "x  :=  y") : com_scope.
Notation "x ; y" := (CSeq x y)
  (in custom com at level 90,
    right associativity,
    format "'[v' x ; '/' y ']'") : com_scope.
Notation "'if' x 'then' y 'else' z 'end'" := (CIf x y z)
  (in custom com at level 89, x at level 99, y at level 99, z at level 99,
    format "'[v' 'if'  x  'then' '/  ' y '/' 'else' '/  ' z '/' 'end' ']'") : com_scope.
Notation "'while' x 'do' y 'end'" := (CWhile x y)
  (in custom com at level 89, x at level 99, y at level 99,
    format "'[v' 'while'  x  'do' '/  ' y '/' 'end' ']'") : com_scope.
```

`assert`와 `assume`의 동작을 정의하려면, 단언이 실패했음을 나타내는 오류를 위한 표기법을 추가해야 합니다. 그래서 `ceval` 관계를 고쳐서 시작 상태를 종료 상태나 `error` 중 하나와 관계 짓도록 합니다. `result` 타입은 프로그램의 최종 값, 즉 상태 또는 오류를 나타냅니다.

```coq (links := 122)
Inductive result : Type :=
  | RNormal : state → result
  | RError : result.
```

이제 새 언어에 대한 ceval 관계를 제시할 준비가 되었습니다.

```coq (links := 123)
Inductive ceval : com → state → result → Prop :=
  (* 이전 규칙들, 일부는 수정됨 *)
  | E_Skip : ∀ st,
      st =[ skip ]=> RNormal st
  | E_Asgn  : ∀ st a₁ n x,
      aeval st a₁ = n →
      st =[ x := a₁ ]=> RNormal (x !-> n ; st)
  | E_SeqNormal : ∀ c₁ c₂ st st' r,
      st  =[ c₁ ]=> RNormal st' →
      st' =[ c₂ ]=> r →
      st  =[ c₁ ; c₂ ]=> r
  | E_SeqError : ∀ c₁ c₂ st,
      st =[ c₁ ]=> RError →
      st =[ c₁ ; c₂ ]=> RError
  | E_IfTrue : ∀ st r b c₁ c₂,
      beval st b = true →
      st =[ c₁ ]=> r →
      st =[ if b then c₁ else c₂ end ]=> r
  | E_IfFalse : ∀ st r b c₁ c₂,
      beval st b = false →
      st =[ c₂ ]=> r →
      st =[ if b then c₁ else c₂ end ]=> r
  | E_WhileFalse : ∀ b st c,
      beval st b = false →
      st =[ while b do c end ]=> RNormal st
  | E_WhileTrueNormal : ∀ st st' r b c,
      beval st b = true →
      st  =[ c ]=> RNormal st' →
      st' =[ while b do c end ]=> r →
      st  =[ while b do c end ]=> r
  | E_WhileTrueError : ∀ st b c,
      beval st b = true →
      st =[ c ]=> RError →
      st =[ while b do c end ]=> RError
  (* Assert와 Assume에 대한 규칙 *)
  | E_AssertTrue : ∀ st b,
      beval st b = true →
      st =[ assert b ]=> RNormal st
  | E_AssertFalse : ∀ st b,
      beval st b = false →
      st =[ assert b ]=> RError
  | E_Assume : ∀ st b,
      beval st b = true →
      st =[ assume b ]=> RNormal st

where "st '=[' c ']=>' r" := (ceval c st r).
```

호어 삼중쌍을 다시 정의합니다. 이제 `{{P}}` `c` `{{Q}}`는, `P`를 만족하는 상태에서 `c`를 시작하여 결과 `r`로 종료할 때마다, `r`는 오류가 아니며 `r`의 상태가 `Q`를 만족한다는 뜻입니다.

```coq (links := 124)
Definition valid_hoare_triple
           (P : Assertion) (c : com) (Q : Assertion) : Prop :=
  ∀ st r,
     st =[ c ]=> r  → P st  →
     (∃ st', r = RNormal st' ∧ Q st').

Notation "{{ P }} c {{ Q }}" :=
  (valid_hoare_triple P c Q)
    (at level 2, P custom assn at level 99, c custom com at level 99, Q custom assn at level 99)
    : hoare_spec_scope.
```

이 수정을 제대로 이해했는지 확인하기 위해, `assume` 문은 만족하지만 `assert` 문은 만족하지 않는 사전 조건과 사후 조건의 예를 제시하세요.

```coq (links := 125)
Theorem assert_assume_differ : ∃ (P:Assertion) b (Q:Assertion),
       ({{P}} assume b {{Q}})
  ∧ ¬ ({{P}} assert b {{Q}}).
(* 여기를 채우세요 *) Admitted.
```

그런 다음 `assert`에 대한 삼중쌍은 어느 것이든 `assert`를 `assume`으로 바꾸어도 여전히 성립한다는 것을 증명하세요.

```coq (links := 126)
Theorem assert_implies_assume : ∀ P b Q,
     ({{P}} assert b {{Q}})
  → ({{P}} assume b {{Q}}).
Proof.
(* 여기를 채우세요 *) Admitted.
```

다음은 새 의미론에 맞게 고친 이전 호어 규칙들의 증명입니다. 이것들은 여러분이 따로 손댈 필요가 없습니다.

```coq (links := 127)
Theorem hoare_asgn : ∀ Q X a,
  {{Q [X ⊢> a]}} X := a {{Q}}.
Proof.
  unfold valid_hoare_triple.
  intros Q X a st st' HE HQ.
  inversion HE. subst.
  ∃ (X !-> aeval st a ; st). split; try reflexivity.
  assumption. Qed.

Theorem hoare_consequence_pre : ∀ (P P' Q : Assertion) c,
  {{P'}} c {{Q}} →
  P ->> P' →
  {{P}} c {{Q}}.
Proof.
  intros P P' Q c Hhoare Himp.
  intros st st' Hc HP. apply (Hhoare st st').
  - assumption.
  - apply Himp. assumption. Qed.

Theorem hoare_consequence_post : ∀ (P Q Q' : Assertion) c,
  {{P}} c {{Q'}} →
  Q' ->> Q →
  {{P}} c {{Q}}.
Proof.
  intros P Q Q' c Hhoare Himp.
  intros st r Hc HP.
  unfold valid_hoare_triple in Hhoare.
  assert (∃ st', r = RNormal st' ∧ Q' st').
  { apply (Hhoare st); assumption. }
  destruct H as [st' [Hr HQ'] ].
  ∃ st'. split; try assumption.
  apply Himp. assumption.
Qed.

Theorem hoare_seq : ∀ P Q R c₁ c₂,
  {{Q}} c₂ {{R}} →
  {{P}} c₁ {{Q}} →
  {{P}} c₁;c₂ {{R}}.
Proof.
  intros P Q R c₁ c₂ H₁ H₂ st r H₁₂ Pre.
  inversion H₁₂; subst.
  - eapply H₁.
    + apply H₆.
    + apply H₂ in H₃. apply H₃ in Pre.
        destruct Pre as [st'0 [Heq HQ] ].
        inversion Heq; subst. assumption.
  - (* 모순되는 가정 찾기 *)
     apply H₂ in H₅. apply H₅ in Pre.
     destruct Pre as [st' [C _] ].
     inversion C.
Qed.
```

다음은 나머지 증명 규칙들입니다(건전성 점검).

```coq (links := 128)
Theorem hoare_skip : ∀ P,
     {{P}} skip {{P}}.
Proof.
  intros P st st' H HP. inversion H. subst.
  eexists. split.
  - reflexivity.
  - assumption.
Qed.

Theorem hoare_if : ∀ P Q (b:bexp) c₁ c₂,
  {{ P ∧ b}} c₁ {{Q}} →
  {{ P ∧ ¬ b}} c₂ {{Q}} →
  {{P}} if b then c₁ else c₂ end {{Q}}.
Proof.
  intros P Q b c₁ c₂ HTrue HFalse st st' HE HP.
  inversion HE; subst.
  - (* b가 참인 경우 *)
    apply (HTrue st st').
    + assumption.
    + split; assumption.
  - (* b가 거짓인 경우 *)
    apply (HFalse st st').
    + assumption.
    + split.
      × assumption.
      × apply bexp_eval_false. assumption.
Qed.

Theorem hoare_while : ∀ P (b:bexp) c,
  {{P ∧ b}} c {{P}} →
  {{P}} while b do c end {{ P ∧ ¬b}}.
Proof.
  intros P b c Hhoare st st' He HP.
  remember <{while b do c end}> as wcom eqn:Heqwcom.
  induction He;
    try (inversion Heqwcom); subst; clear Heqwcom.
  - (* E_WhileFalse *)
    eexists. split.
    + reflexivity.
    + split; try assumption.
      apply bexp_eval_false. assumption.
  - (* E_WhileTrueNormal *)
    clear IHHe1.
    apply IHHe2.
    + reflexivity.
    + clear IHHe2 He₂ r.
      unfold valid_hoare_triple in Hhoare.
      apply Hhoare in He₁.
      × destruct He₁ as [st₁ [Heq Hst1] ].
        inversion Heq; subst.
        assumption.
      × split; assumption.
  - (* E_WhileTrueError *)
     exfalso. clear IHHe.
     unfold valid_hoare_triple in Hhoare.
     apply Hhoare in He.
     + destruct He as [st' [C _] ]. inversion C.
     + split; assumption.
Qed.
```

마지막으로, `assert`와 `assume`에 대한 호어 규칙을 진술하고, 그것을 사용해 간단한 프로그램이 올바름을 증명하세요. 규칙의 이름은 `hoare_assert`와 `hoare_assume`으로 하세요.

```coq
(* 여기를 채우세요 *)
```

여러분의 규칙을 사용해 다음 삼중쌍을 증명하세요.

```coq (links := 129)
Example assert_assume_example:
  {{True}}
    assume (X = 1);
    X := X + 1;
    assert (X = 2)
  {{True}}.
Proof.
(* 여기를 채우세요 *) Admitted.

End HoareAssertAssume.
☐
```

```coq
(* 2026-08-24 09:57 *)
```

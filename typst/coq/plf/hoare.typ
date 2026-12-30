// Hoare: 호어 논리, 1부: 이 판의 몫. 본문은 /common/plf/hoare.typ에 있고, 이 파일은 이 판의 레이블(ids),
// 이 판만의 블록(parts)을 줍니다 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/plf/hoare.typ": hoare
#show: chapter
#let linked = link-table(read("hoare.links.tsv"))

#let ids = (
  "Hoare": <plf-Hoare>,
  "단언": <plf-Hoare-lab52>,
  "단언을 위한 표기법": <plf-Hoare-lab54>,
  "단언의 예": <plf-Hoare-lab55>,
  "단언 함의": <plf-Hoare-lab56>,
  "비형식적으로 본 호어 삼중쌍": <plf-Hoare-lab57>,
  "형식적으로 본 호어 삼중쌍": <plf-Hoare-lab60>,
  "증명 규칙": <plf-Hoare-lab63>,
  "Skip": <plf-Hoare-lab64>,
  "순차 실행": <plf-Hoare-lab65>,
  "대입": <plf-Hoare-lab66>,
  "귀결": <plf-Hoare-lab72>,
  "자동화": <plf-Hoare-lab73>,
  "순차 실행 + 대입": <plf-Hoare-lab75>,
  "조건문": <plf-Hoare-lab79>,
  "예제": <plf-Hoare-lab80>,
  "연습문제: 한쪽 조건문": <plf-Hoare-lab82>,
  "While 루프": <plf-Hoare-lab86>,
  "연습문제: REPEAT": <plf-Hoare-lab87>,
  "요약": <plf-Hoare-lab89>,
  "추가 연습문제": <plf-Hoare-lab90>,
  "Havoc": <plf-Hoare-lab91>,
  "Assert와 Assume": <plf-Hoare-lab94>,
  "Equiv": <plf-Equiv>,
)

#let parts = (
  // Hoare
  "Hoare 1": [
#linked(1)[```coq
Set Warnings "-notation-overridden".
From PLF Require Import Maps.
From Stdlib Require Import Bool.
From Stdlib Require Import Arith.
From Stdlib Require Import EqNat.
From Stdlib Require Import PeanoNat. Import Nat.
From Stdlib Require Import Lia.
From PLF Require Export Imp.
```]

_Logical Foundations_(_Software Foundations_ 1권)의 마지막 장에서 우리는 강의 앞부분에서 개발한 수학적 도구를 작은 프로그래밍 언어인 Imp의 이론을 연구하는 데 적용하기 시작했습니다.

- 우리는 Imp의 _추상 구문 트리_ 타입을 정의하고, 이와 함께 프로그램의 _연산 의미론_을 명세하는 _평가 관계_(상태에 대한 부분 함수)를 정의했습니다.

  우리가 정의한 언어는 작지만, 가변 상태라는 근본적인 개념과 몇 가지 흔한 제어 구조를 비롯해 C, C++, Java 같은 본격적인 언어의 핵심 특징 일부를 담고 있습니다.

- 우리는 여러 가지 _메타이론적 성질_을 증명했습니다. 여기서 "메타"라는 말은 이 성질들이 그 언어로 작성된 특정 프로그램이 아니라 언어 전체에 대한 성질이라는 뜻입니다. 증명한 성질에는 다음과 같은 것들이 있었습니다.

  - 평가의 결정성
  - 정의를 적는 몇 가지 서로 다른 방식 사이의 동치(예를 들어 산술식 평가의 함수적 정의와 관계적 정의)
  - 특정 부류의 프로그램이 반드시 종료한다는 보장
  - 여러 유용한 프로그램 변환의 (의미를 보존한다는 뜻에서의) 정확성
  - 프로그램의 행동 동치(#link(<plf-Equiv>)[Equiv] 장에서)

여기서 멈추더라도 우리는 이미 쓸모 있는 것을 손에 넣은 셈입니다. 바로 프로그래밍 언어와 언어 기능을 정의하고 논의하기 위한, 수학적으로 정밀하고 유연하며 다루기 쉬운 도구 모음을 몇 가지 핵심 성질에 적용해 본 것입니다. 이 성질들은 모두 언어 설계자, 컴파일러 작성자, 사용자가 알고 싶어 할 만한 것들입니다. 실제로 이 가운데 상당수는 우리가 다루는 프로그래밍 언어를 이해하는 데 너무나 근본적이어서 우리가 이것들을 "정리"라고 의식조차 하지 못할 수도 있습니다. 하지만 직관적으로 자명해 보이는 성질이 때로는 꽤 미묘할 수 있습니다(때로는 미묘하게 틀리기도 합니다!).

언어 전체의 메타이론적 성질이라는 주제는 이 권의 뒷부분에서 _타입_과 _타입 건전성_을 논의할 때 다시 다룹니다. 하지만 이 장에서는 다른 종류의 문제로 눈을 돌립니다. 이 장의 목표는 _프로그램 검증_의 간단한 예제 몇 가지를 풀어 볼 수 있는 도구를 개발하는 것입니다. 즉, Imp의 정밀한 정의를 사용해 특정 프로그램이 그 동작에 대한 특정 명세를 만족한다는 것을 형식적으로 증명하는 것입니다.

우리는 _플로이드-호어 논리(Floyd-Hoare Logic)_, 흔히 줄여서 그냥 _호어 논리_라고 부르는 추론 체계를 개발할 것입니다. 이 체계에서는 Imp의 각 구문 구성 요소마다 범용 "증명 규칙"이 하나씩 주어지고, 이 규칙을 사용해 그 구성 요소가 들어간 프로그램의 정확성을 조합적으로 추론할 수 있습니다.

호어 논리는 1960년대에 시작되었으며 오늘날까지도 활발한 연구 대상입니다. 호어 논리는 학계와 산업계에서 실제 소프트웨어 시스템을 명세하고 검증하는 데 쓰이는 수많은 도구의 핵심에 자리 잡고 있습니다.
],
  // 단언
  "Assertion": [
_단언_이란 프로그램 메모리의 상태에 대한 논리적 주장, 형식적으로 말하면 `state`의 성질입니다.

#linked(2)[```coq
Definition Assertion := state → Prop.
```]
],
  "단언 1": [
=== 연습문제: 별 1개, 표준, 선택 (assertions) <plf-Hoare-lab53>
],
  "연습문제 assertions": body => body,
  "assertion1": none,
  "assertion2": linked(3)[```coq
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
```],
  // 단언을 위한 표기법
  "단언을 위한 표기법 1": [
단언을 이렇게 적는 방식은 두 가지 이유로 조금 번거로울 수 있습니다. (1) 우리가 적는 단언은 하나도 빠짐없이 `fun` `st` `⇒` 로 시작하게 되고, (2) 단언 안에서 변수를 조회할 때 쓰는 상태는 오직 이 상태 `st` 하나뿐입니다(서로 다른 두 메모리 상태를 동시에 이야기해야 할 일은 거의 없을 것입니다). 예제를 비형식적으로 논의할 때는 몇 가지 단순화 규약을 따르겠습니다. 맨 앞의 `fun` `st` `⇒`를 빼고, `st` `X`를 뜻할 때 그냥 `X`라고 적겠습니다. 따라서

#linked(4)[```coq
fun st ⇒ st X = m
```]

대신 그냥

#linked(5)[```coq
{{ X = m }}.
```]

이라고 적습니다.
],
  "getAssn": [
이 예는 호어 논리를 다루는 장들 전체에서 사용할 규약도 하나 보여 줍니다. 비형식적인 단언에서 `X`, `Y`, `Z` 같은 대문자는 Imp 변수이고, `x`, `y`, `m`, `n` 같은 소문자는 (`nat` 타입의) 보통 Rocq 변수입니다. 그래서 비형식적인 표현을 형식적인 표현으로 옮길 때 `X`는 `st` `X`로 바꾸지만 `m`은 그대로 둡니다. 위에서 설명한 규약은 #xlink(<lf-Imp>)[Imp]에서 `<{` `com` `}>` 표기법을 만들 때와 마찬가지로, 강제 변환과 표기 스코프를 이용한 약간의 구문 마법으로 Rocq에서 구현할 수 있습니다. 이 새 표기법은 `aexp`, 숫자, `Prop`이 `{{` `_` `}}` 스코프 안에 나타나거나 Rocq가 어떤 식의 타입이 `Assertion`임을 알고 있을 때, 이것들을 자동으로 `Assertion`으로 끌어올립니다.

이런 표기법 꼼수가 어떻게 동작하는지 자세히 이해할 필요는 없으므로 HTML 판에서는 숨겨 두었습니다. (사실 우리도 그중 일부는 겨우 이해하고 있습니다!) 지저분한 세부 사항이 궁금하다면 Rocq 소스를 살펴보세요.

이 접근 방식에는 작은 한계가 하나 있습니다. 단언 안에 나타나는 함수 적용의 인자를 Imp 산술식으로 해석해야 할 때, 그 함수 적용이 상태를 적절히 사용하도록 자동으로 강제 변환할 방법이 없다는 것입니다. 그 대신 `(fun` `st` `⇒` `f` `(e₁` `st)` `..` `(en` `st)`를 뜻하는 표기법 `#f` `e₁` `..` `en`을 도입해서, 단언의 일부로 이런 함수 호출이 필요할 때 직접 표시할 수 있게 합니다.

특히 복잡한 단언을 표현하려면 가끔 Rocq에서 정의한 날것의 함수를 "탈출"시켜야 할 때가 있습니다. 이는 `{{` `$(raw_rocq)` `}}`처럼 `$` 접두사를 붙여서 할 수 있습니다.

예를 들어 `{{` `$(fun` `st` `⇒` `∀` `X,` `st` `X` `=` `0)` `}}`은 주어진 상태에서 `X`의 모든 변수가 `0`으로 매핑된다는 단언을 나타냅니다.
],
  // 단언의 예
  "assertion3": linked(6)[```coq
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
```],
  // 단언 함의
  "assert_implies": linked(7)[```coq
Definition assert_implies (P Q : Assertion) : Prop :=
  ∀ st, P st → Q st.
```],
  "assertImplies_def": linked(8)[```coq
Notation "P ->> Q" := (assert_implies P Q)
                        (at level 80) : hoare_spec_scope.
```],
  "AssertIff": [
#linked(9)[```coq
Notation "P <<->> Q" := (P ->> Q ∧ Q ->> P)
                          (at level 80) : hoare_spec_scope.
```]

(여기서 `hoare_spec_scope` 표기는 이 표기법이 전역적인 것이 아니라 특정 문맥에서 쓰기 위한 것임을 Rocq에게 알려 줍니다.)
],
  // 비형식적으로 본 호어 삼중쌍
  "비형식적으로 본 호어 삼중쌍 1": [
_호어 삼중쌍_은 어떤 명령을 실행하기 전과 후의 상태에 대한 주장입니다. 표준 표기법은

#linked(10)[```coq
{P} c {Q}
```]
],
  "비형식적으로 본 호어 삼중쌍 2": [
Rocq에서는 홑중괄호가 이미 다른 용도로 쓰이고 있으므로, 호어 삼중쌍을 이중 중괄호로 적겠습니다.

#linked(11)[```coq
{{P}} c {{Q}}
```]
],
  "비형식적으로 본 호어 삼중쌍 3": linked(12)[```coq
{{X = 0}} X := X + 1 {{X = 1}}
```],
  "비형식적으로 본 호어 삼중쌍 4": linked(13)[```coq
∀ m, {{X = m}} X := X + 1 {{X = m + 1}}
```],
  "비형식적으로 본 호어 삼중쌍 5": [
=== 연습문제: 별 1개, 표준, 선택 (triples) <plf-Hoare-lab58>

다음을 한국어로 풀어 써 보세요.

#linked(14)[```coq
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
```]

```coq
(* 여기를 채우세요 *)
☐
```

=== 연습문제: 별 1개, 표준, 선택 (valid\_triples) <plf-Hoare-lab59>
],
  "연습문제 valid_triples": body => body,
  "비형식적으로 본 호어 삼중쌍 6": none,
  "비형식적으로 본 호어 삼중쌍 7": [
#linked(15)[```coq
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
```]

```coq
(* 여기를 채우세요 *)
☐
```
],
  // 형식적으로 본 호어 삼중쌍
  "valid_hoare_triple": [
#linked(16)[```coq
Definition valid_hoare_triple
           (P : Assertion) (c : com) (Q : Assertion) : Prop :=
  ∀ st st',
     st =[ c ]=> st' →
     P st  →
     Q st'.
```]

호어 삼중쌍의 표기법

#linked(17)[```coq
Notation "{{ P }} c {{ Q }}" :=
  (valid_hoare_triple P c Q)
    (at level 2, P custom assn at level 99, c custom com at level 99,
     Q custom assn at level 99)
    : hoare_spec_scope.
```]

=== 연습문제: 별 1개, 표준 (hoare\_post\_true) <plf-Hoare-lab61>
],
  "연습문제 hoare_post_true": body => body,
  "hoare_post_true": none,
  "hoare_post_true 2": [
#linked(18)[```coq
Theorem hoare_post_true : ∀ (P Q : Assertion) c,
  (∀ st, Q st) →
  {{P}} c {{Q}}.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

=== 연습문제: 별 1개, 표준, 선택 (hoare\_pre\_false) <plf-Hoare-lab62>
],
  "연습문제 hoare_pre_false": body => body,
  "hoare_pre_false": none,
  "hoare_pre_false 2": linked(19)[```coq
Theorem hoare_pre_false : ∀ (P Q : Assertion) c,
  (∀ st, ¬ (P st)) →
  {{P}} c {{Q}}.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  // 증명 규칙
  "증명 규칙 1": none,
  // Skip
  "hoare_skip": [
```
--------------------  (hoare_skip)
{{ P }} skip {{ P }}
```

#linked(20)[```coq
Theorem hoare_skip : ∀ P,
     {{P}} skip {{P}}.
Proof.
  intros P st st' H HP. inversion H; subst. assumption.
Qed.
```]
],
  // 순차 실행
  "hoare_seq": [
```
 {{ P }} c₁ {{ Q }}
 {{ Q }} c₂ {{ R }}
---------------------  (hoare_seq)
{{ P }} c₁;c₂ {{ R }}
```

#linked(21)[```coq
Theorem hoare_seq : ∀ P Q R c₁ c₂,
     {{Q}} c₂ {{R}} →
     {{P}} c₁ {{Q}} →
     {{P}} c₁; c₂ {{R}}.
Proof.
  intros P Q R c₁ c₂ H₁ H₂ st st' H₁₂ Pre.
  inversion H₁₂; subst.
  eauto.
Qed.
```]
],
  // 대입
  "대입 1": linked(22)[```coq
{{ ??? }}  X := Y  {{ X = 1 }}
```],
  "대입 2": [
한 가지 가능성은 `Y` `=` `1`입니다. `Y`가 이미 `1`이라면 이것을 `X`에 대입하면 `X`가 `1`이 되기 때문입니다. 이렇게 하면 타당한 호어 삼중쌍을 얻습니다.

#linked(23)[```coq
{{ Y = 1 }}  X := Y  {{ X = 1 }}
```]
],
  "대입 3": linked(24)[```coq
{{ ??? }}  X := X + Y  {{ X = 1 }}
```],
  "대입 4": [
#linked(25)[```coq
{{ X + Y = 1 }}  X := X + Y  {{ X = 1 }}
```]

이 기법은 왜 통할까요? 사후 조건은 대입되는 변수 `X`에 대해 성립하기를 바라는 어떤 성질 `P`를 지정합니다. 이 경우 `P`는 "`1`과 같다"입니다. 삼중쌍을 완성해서 타당하게 만들려면, 그 성질이 `X`에 대해 성립함을 보장하는 사전 조건을 찾아야 합니다. 그런 사전 조건은 _`X`에 대입되는 것이 무엇이든_ 그것에 대해 같은 성질이 성립함을 보장해야 합니다. 따라서 이 예에서는 `X` `+` `Y`에 대해 "`1`과 같다"가 성립해야 합니다. 이 기법이 보장하는 것이 바로 이것입니다.
],
  "대입 5": [
#linked(26)[```coq
{{ ??? }}  X := a  {{ Q }}
```]

그러면 사전 조건은 `Q`에서 `X`가 나타나는 곳을 모두 `a`로 바꾼 것이 됩니다. 이렇게 나타나는 곳을 바꾼다는 아이디어를 위한 표기법을 도입합시다. `Q` `[X` `⊢>` `a]`를 "`Q`에서 `X` 자리에 `a`를 치환한 것"이라는 뜻으로 정의합니다.
],
  "대입 6": linked(27)[```coq
{{ Q [X ⊢> a] }}  X := a  {{ Q }}
```],
  "대입 7": linked(28)[```coq
{{ (X ≤ 5) [X ⊢> X + 1] }}         (that is, X + 1 ≤ 5)
  X := X + 1
{{ X ≤ 5 }}

{{ (X = 3) [X ⊢> 3] }}              (that is, 3 = 3)
  X := 3
{{ X = 3 }}

{{ (0 ≤ X ∧ X ≤ 5) [X ⊢> 3] }}. (that is, 0 ≤ 3 ∧ 3 ≤ 5)
  X := 3
{{ 0 ≤ X ∧ X ≤ 5 }}
```],
  "assertion_sub": linked(29)[```coq
Definition assertion_sub X (a:aexp) (P:Assertion) : Assertion :=
  fun (st : state) ⇒ P (X !-> (aeval st a); st).

Notation "P [ X ⊢> a ]" := (assertion_sub X a P)
                              (in custom assn at level 10, left associativity,
                               P custom assn, X global, a custom com)
                          : assertion_scope.
```],
  "대입 8": linked(30)[```coq
P[ X ⊢> a ]
```],
  "대입 9": [
#linked(31)[```coq
fun st ⇒
  (fun st' ⇒ st' X ≤ 5)
  (X !-> aeval st 3 ; st),
```]

이고, 이것은

#linked(32)[```coq
fun st ⇒
  (fun st' ⇒ st' X ≤ 5)
  (X !-> 3 ; st)
```]

로 단순화되며, 다시

#linked(33)[```coq
fun st ⇒
  ((X !-> 3 ; st) X) ≤ 5
```]

로, 마지막으로

#linked(34)[```coq
fun st ⇒
  3 ≤ 5.
```]
],
  "대입 10": [
#linked(35)[```coq
fun st ⇒
  (fun st' ⇒ st' X ≤ 5)
  (X !-> aeval st (X + 1); st),
```]

이고, 이것은

#linked(36)[```coq
fun st ⇒
  (X !-> aeval st (X + 1) ; st) X ≤ 5
```]

로 단순화되며, 다시

#linked(37)[```coq
fun st ⇒
  (aeval st (X + 1)) ≤ 5.
```]
],
  "대입 11": none,
  "equivalent_assertion1": linked(38)[```coq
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
```],
  "대입 12": ```
---------------------------  (hoare_asgn)
{{Q [X ⊢> a]}} X := a {{Q}}
```,
  "hoare_asgn": linked(39)[```coq
Theorem hoare_asgn : ∀ Q X (a:aexp),
  {{Q [X ⊢> a]}} X := a {{Q}}.
Proof.
  intros Q X a st st' HE HQ.
  inversion HE. subst.
  unfold assertion_sub in HQ. simpl in HQ. assumption. Qed.
```],
  "assertion_sub_example": linked(40)[```coq
Example assertion_sub_example :
  {{(X < 5) [X ⊢> X + 1]}}
    X := X + 1
  {{X < 5}}.
Proof.
  apply hoare_asgn. Qed.
```],
  "대입 13": linked(41)[```coq
{{X < 4}} X := X + 1 {{X < 5}}
```],
  "대입 14": none,
  "hoare_asgn_examples1": [
==== 연습문제: 별 2개, 표준, 선택 (hoare\_asgn\_examples1) <plf-Hoare-lab67>

#linked(42)[```coq
Example hoare_asgn_examples1 :
  ∃ P,
    {{ P }}
      X := 2 × X
    {{ X ≤ 10 }}.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 2개, 표준, 선택 (hoare\_asgn\_examples2) <plf-Hoare-lab68>

#linked(43)[```coq
Example hoare_asgn_examples2 :
  ∃ P,
    {{ P }}
      X := 3
    {{ 0 ≤  X ∧ X ≤ 5 }}.
Proof. (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 2개, 표준, 특히 유용 (hoare\_asgn\_wrong) <plf-Hoare-lab69>
],
  "연습문제 hoare_asgn_wrong": body => body,
  "대입 15": ```
-----------------------------  (hoare_asgn_wrong)
{{ True }} X := a {{ X = a }}
```,
  "hoare_asgn_wrong": none,
  "hoare_asgn_wrong 2": [
#linked(44)[```coq
Theorem hoare_asgn_wrong : ∃ a:aexp,
  ¬ {{ True }} X := a {{ X = a }}.
Proof.
  (* 여기를 채우세요 *) Admitted.
(* 여기를 채우세요 *)
☐
```]

==== 연습문제: 별 3개, 고급, 선택 (hoare\_asgn\_fwd) <plf-Hoare-lab70>
],
  "연습문제 hoare_asgn_fwd": body => body,
  "대입 16": ```
----------------------------------------------------------------  (hoare_asgn_fwd)
                 {{fun st => P st /\ st X = m}}
                             X := a
{{fun st => P (X !-> m ; st) /\ st X = aeval (X !-> m ; st) a }}
```,
  "hoare_asgn_fwd": none,
  "hoare_asgn_fwd 2": [
#linked(45)[```coq
Theorem hoare_asgn_fwd :
  ∀ (m:nat) (a:aexp) (P : Assertion),
  {{P ∧ X = m}}
    X := a
  {{ $(fun st ⇒ (P (X !-> m ; st)
             ∧ st X = aeval (X !-> m ; st) a)) }}.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 2개, 고급, 선택 (hoare\_asgn\_fwd\_exists) <plf-Hoare-lab71>
],
  "연습문제 hoare_asgn_fwd_exists": body => body,
  "hoare_asgn_fwd_exists": none,
  "hoare_asgn_fwd_exists 2": [
```
-----------------------------------------  (hoare_asgn_fwd_exists)
           {{fun st => P st}}
                 X := a
{{fun st => exists m, P (X !-> m ; st) /\
    st X = aeval (X !-> m ; st) a }}
```

#linked(46)[```coq
Theorem hoare_asgn_fwd_exists :
  ∀ a (P : Assertion),
  {{ P }}
    X := a
  {{ $(fun st ⇒ ∃ m, P (X !-> m ; st) ∧
                st X = aeval (X !-> m ; st) a) }}.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]
],
  // 귀결
  "귀결 1": [
#linked(47)[```coq
{{(X = 3) [X ⊢> 3]}} X := 3 {{X = 3}},
```]

은 대입 규칙에서 곧바로 나오지만,

#linked(48)[```coq
{{True}} X := 3 {{X = 3}}
```]
],
  "귀결 2": ```
{{P'}} c {{Q}}
  P <<->> P'
--------------
{{P}} c {{Q}}
```,
  "hoare_consequence_pre": [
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

#linked(49)[```coq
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
```]
],
  "hoare_asgn_example1": [
#linked(50)[```coq
{{ True }} ->>
{{ (X = 1) [X ⊢> 1] }}
  X := 1
{{ X = 1 }}
```]

형식적으로는 이렇습니다.

#linked(51)[```coq
Example hoare_asgn_example1 :
  {{True}} X := 1 {{X = 1}}.
Proof.
  (* 수업 시간에 풀이함 *)
  eapply hoare_consequence_pre.
  - apply hoare_asgn.
  - unfold "->>", assertion_sub, t_update; simpl.
    intros st _. reflexivity.
Qed.
```]
],
  "assertion_sub_example2": [
#linked(52)[```coq
{{ X < 4 }} ->>
{{ (X < 5)[X ⊢> X + 1] }}
  X := X + 1
{{ X < 5 }}
```]

형식적으로는 이렇습니다.

#linked(53)[```coq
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
```]
],
  "hoare_consequence": [
```
{{P'}} c {{Q'}}
   P ->> P'
   Q' ->> Q
---------------  (hoare_consequence)
 {{P}} c {{Q}}
```

#linked(54)[```coq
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
```]
],
  // 자동화
  "hoare_consequence_pre'": [
지금까지 호어 삼중쌍으로 해 본 증명 가운데 상당수는 _Logical Foundations_의 #xlink(<lf-Auto>)[Auto] 장에서 소개한 자동화 기법을 사용해 간소화할 수 있습니다.

`auto` 택틱이 증명 탐색의 일부로 정의를 `unfold`하도록 지시할 수 있다는 것을 떠올려 봅시다. 우리가 사용하고 있는 정의와 강제 변환에 대해 그런 힌트를 줍시다.

#linked(55)[```coq
Hint Unfold assert_implies assertion_sub t_update : core.
Hint Unfold valid_hoare_triple : core.
Hint Unfold assert_of_Prop Aexp_of_nat Aexp_of_aexp : core.
```]

또한 `auto`가 `intros`와 `apply`를 사용하는 증명을 탐색한다는 것도 떠올려 봅시다. 기본적으로 `auto`가 적용하는 정리에는 지역 가설들과 "core" 힌트 데이터베이스에 있는 정리들이 모두 포함됩니다.

아래에 다시 적은 `hoare_consequence_pre`의 증명은 이런 자동화를 쓰기에 안성맞춤인 곳으로 보입니다. 하는 일이라고는 `unfold`, `intros`, `apply`뿐이기 때문입니다. (`assumption`도 사용하지만, 이것은 그저 가설을 적용하는 것일 뿐입니다.)

#linked(56)[```coq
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
```]

하지만 `auto`를 쓰는 것만으로는 증명이 끝나지 않습니다.

#linked(57)[```coq
Theorem hoare_consequence_pre'' : ∀ (P P' Q : Assertion) c,
  {{P'}} c {{Q}} →
  P ->> P' →
  {{P}} c {{Q}}.
Proof.
  auto. (* 진전 없음 *)
Abort.
```]

문제는 증명의 `apply` `Hhoare` `with...` 부분입니다. Rocq는 우리의 도움 없이는 `st`를 어떻게 인스턴스화해야 할지 알아내지 못합니다. 하지만 많은 택틱에는, 보통 버전의 택틱이라면 막혀 버릴 상황에서도 _존재 변수_를 사용해 진전을 이루는 버전이 있다는 것을 떠올려 봅시다.

여기서 `eapply` 택틱은 `st`의 자리를 채울 존재 변수 `?st`를 도입하고, `eassumption`은 가정 `Heval`에서 `st`를 발견하면 `?st`를 `st`로 인스턴스화합니다. `eapply`를 사용한다는 것은 본질적으로 Rocq에게 "조금만 기다려. 빠진 부분은 증명 뒷부분에서 채워질 거야"라고 말하는 것입니다.

#linked(58)[```coq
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
```]

`eauto` 택틱은 증명 탐색의 일부로 `eapply`를 사용합니다. 그래서 사실 증명 전체를 단 한 줄로 해낼 수 있습니다.

#linked(59)[```coq
Theorem hoare_consequence_pre'''' : ∀ (P P' Q : Assertion) c,
  {{P'}} c {{Q}} →
  P ->> P' →
  {{P}} c {{Q}}.
Proof.
  eauto.
Qed.
```]

물론 `hoare_consequence_pre`의 원래 증명을 살펴보고 거기서 어떤 택틱을 사용했는지 확인해 보지 않고서는 여기서 `eauto`로 충분하다는 것을 예측하기 어렵습니다. 하지만 이제 그곳에서 `eauto`가 통했다는 것을 알았으니, `hoare_consequence_post`에서도 통할 가능성이 높습니다.

#linked(60)[```coq
Theorem hoare_consequence_post' : ∀ (P Q Q' : Assertion) c,
  {{P}} c {{Q'}} →
  Q' ->> Q →
  {{P}} c {{Q}}.
Proof.
  eauto.
Qed.
```]

앞에서 귀결 규칙을 사용하는 예로 들었던 증명(`hoare_asgn_example1`)도 `eapply`를 사용해 간소화할 수 있습니다.

#linked(61)[```coq
Example hoare_asgn_example1' :
  {{True}} X := 1 {{X = 1}}.
Proof.
  eapply hoare_consequence_pre. (* 단언을 명시할 필요가 없음 *)
  - apply hoare_asgn.
  - unfold "->>", assertion_sub, t_update.
    intros st _. simpl. reflexivity.
Qed.
```]
],
  "hoare_asgn_example1''": linked(62)[```coq
Example hoare_asgn_example1'' :
  {{True}} X := 1 {{X = 1}}.
Proof.
  eapply hoare_consequence_pre.
  - apply hoare_asgn.
  - auto.
Qed.
```],
  "assertion_sub_example2'": [
이쯤 되면 `hoare_consequence_pre`와 `hoare_asgn`을 힌트 데이터베이스에 추가하면 증명 _전체_를 자동화할 수 있다는 것이 눈에 들어올 것입니다. 이 장에서는 호어 규칙이 언제, 어떻게 사용되는지 더 잘 이해하기 위해 그렇게 하지 않겠습니다. 다음 장인 #link(<plf-Hoare2>)[Hoare2]에서 호어 삼중쌍의 증명 전체를 자동화하는 방법을 더 깊이 살펴봅니다.

앞에서 귀결 규칙을 사용했던 또 다른 예인 `hoare_asgn_example2`는 자동화하려면 조금 더 손이 갑니다. 첫 줄은 `eapply`로 간소화할 수 있지만, 마지막 불릿은 `lia`가 필요하기 때문에 그냥 `auto`를 쓸 수는 없습니다.

#linked(63)[```coq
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
```]

그 불릿과 예제 1의 불릿을 모두 처리하는 택틱을 직접 만들어 봅시다.

#linked(64)[```coq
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
```]
],
  "자동화 1": [
==== 연습문제: 별 2개, 표준 (hoare\_asgn\_examples\_2) <plf-Hoare-lab74>
],
  "연습문제 hoare_asgn_examples_2": body => body,
  "assertion_sub_ex1'": none,
  "assertion_sub_ex₁'": linked(65)[```coq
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
```],
  // 순차 실행 + 대입
  "hoare_asgn_example3": [
다음은 순차 실행과 대입이 모두 들어 있는 프로그램의 예입니다. `hoare_seq`를 `hoare_consequence_pre` 및 `eapply` 택틱과 함께 사용하는 방식에 주목하세요.

#linked(66)[```coq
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
```]
],
  "순차 실행 + 대입 1": linked(67)[```coq
         {{ a = n }}
X := a
         {{ X = n }};    <--- decoration for Q
skip
         {{ X = n }}
```],
  "순차 실행 + 대입 2": [
==== 연습문제: 별 2개, 표준, 특히 유용 (hoare\_asgn\_example4) <plf-Hoare-lab76>
],
  "연습문제 hoare_asgn_example4": body => body,
  "순차 실행 + 대입 3": linked(68)[```coq
               {{ True }} ->>
               {{ 1 = 1 }}
X := 1
               {{ X = 1 }} ->>
               {{ X = 1 ∧ 2 = 2 }};
Y := 2
               {{ X = 1 ∧ Y = 2 }}
```],
  "hoare_asgn_example4": none,
  "hoare_asgn_example4 2": [
시작을 돕기 위해 `X` `=` `1`을 중간 단언으로 명시적으로 지정하는 `hoare_seq` 사용을 미리 넣어 두었습니다.

#linked(69)[```coq
Example hoare_asgn_example4 :
  {{ True }}
    X := 1;
    Y := 2
  {{ X = 1 ∧ Y = 2 }}.
Proof.
  eapply hoare_seq with (Q := {{ X = 1 }}).
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 3개, 표준 (swap\_exercise) <plf-Hoare-lab77>
],
  "연습문제 swap_exercise": body => body,
  "순차 실행 + 대입 4": linked(70)[```coq
{{X ≤ Y}} c {{Y ≤ X}}
```],
  "순차 실행 + 대입 5": [
- Imp 명령은 \<{\...}> 괄호로 감싸야 한다는 점을 기억하세요.
],
  "순차 실행 + 대입 6": [
- `eapply`는 여러분의 친구라는 점을 기억하세요.)
],
  "swapProgram": none,
  "swap_program": [
#linked(71)[```coq
Definition swap_program : com
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Theorem swap_exercise :
  {{X ≤ Y}}
    swap_program
  {{Y ≤ X}}.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 4개, 고급 (invalid\_triple) <plf-Hoare-lab78>

`a`와 `n`을 어떻게 고르느냐에 따라

#linked(72)[```coq
{{ a = n }} X := 3; Y := a {{ Y = n }}
```]

이 타당한 호어 삼중쌍이 아닐 수 있음을 보이세요.
],
  "연습문제 invalid_triple": body => body,
  "순차 실행 + 대입 7": none,
  "순차 실행 + 대입 8": [
기술적 힌트: 아래의 가설 `H`는 `∀` `a` `n,` `...`로 시작합니다. 이 가설을 여러분이 만들어 낸 특정한 `a`와 `n`으로 인스턴스화하고 싶을 것입니다. `assert`와 `apply`로 그렇게 할 수도 있지만, (Logical Foundations의 #xlink(<lf-Tactics>)[Tactics.v]에서 배웠듯이) Rocq에는 더 쉬운 택틱인 `specialize`가 있다는 것을 기억할지도 모르겠습니다.

#linked(73)[```coq
specialize H with (a := your_a) (n := your_n)
```]

이라고 적으면 이 가설이 `your_a`와 `your_n`으로 인스턴스화됩니다.
],
  "invalid_triple": none,
  "invalid_triple 2": linked(74)[```coq
Theorem invalid_triple : ¬ ∀ (a : aexp) (n : nat),
    {{ a = n }}
      X := 3; Y := a
    {{ Y = n }}.
Proof.
  unfold valid_hoare_triple.
  intros H.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  // 조건문
  "조건문 1": [
분명히, 어느 분기를 실행한 뒤에도 같은 단언 `Q`가 성립한다면 조건문 전체를 실행한 뒤에도 `Q`가 성립합니다. 그래서 다음과 같이 적고 싶어질 수도 있습니다.

```
         {{P}} c₁ {{Q}}
         {{P}} c₂ {{Q}}
--------------------------------
{{P}} if b then c₁ else c₂ {{Q}}
```
],
  "조건문 2": linked(75)[```coq
{{ True }}
  if X = 0
    then Y := 2
    else Y := X + 1
  end
{{ X ≤ Y }}
```],
  "bassertion": [
```
       {{P /\   b}} c₁ {{Q}}
       {{P /\ ~ b}} c₂ {{Q}}
------------------------------------  (hoare_if)
{{P}} if b then c₁ else c₂ end {{Q}}
```

이 규칙을 형식적으로 해석하려면 약간의 작업이 필요합니다. 엄밀히 말하면, 우리가 적은 단언 `P` `∧` `b`는 단언과 불리언 식의 논리곱입니다. 즉, 타입 검사를 통과하지 못합니다. 이를 바로잡으려면 임의의 bexp `b`를 단언으로 형식적으로 "끌어올리는" 방법이 필요합니다. "(주어진 상태에서) 불리언 식 `b`가 `true`로 평가된다"라는 단언을 `bassertion` `b`라고 적겠습니다.

#linked(76)[```coq
Definition bassertion b : Assertion :=
  fun st ⇒ (beval st b = true).

Coercion bassertion : bexp >-> Assertion.

Arguments bassertion /.
```]

`bassertion`에 관한 유용한 사실 하나:

#linked(77)[```coq
Lemma bexp_eval_false : ∀ b st,
  beval st b = false → ¬ ((bassertion b) st).
Proof. congruence. Qed.

Hint Resolve bexp_eval_false : core.
```]

`congruence` 택틱은 #xlink(<lf-Auto>)[Auto]에서 `find_rwd` 택틱을 만들 때 지나가듯 언급했습니다. `find_rwd`와 마찬가지로 `congruence`는 `beval` `st` `b` `=` `false`와 `beval` `st` `b` `=` `true`가 둘 다 가정되어 있다는 것을 자동으로 찾아내고, 그 모순을 알아차린 뒤 `discriminate`를 써서 증명을 완료할 수 있습니다.
],
  "hoare_if": [
#linked(78)[```coq
Theorem hoare_if : ∀ P Q (b:bexp) c₁ c₂,
  {{ P ∧ b }} c₁ {{Q}} →
  {{ P ∧ ¬ b}} c₂ {{Q}} →
  {{P}} if b then c₁ else c₂ end {{Q}}.
```]

즉, 표기법을 풀어 쓰면 다음과 같습니다.

#linked(79)[```coq
Theorem hoare_if : ∀ P Q b c₁ c₂,
  {{fun st ⇒ P st ∧ bassertion b st}} c₁ {{Q}} →
  {{fun st ⇒ P st ∧ ¬ (bassertion b st)}} c₂ {{Q}} →
  {{P}} if b then c₁ else c₂ end {{Q}}.
```]

#linked(80)[```coq
Proof.
  intros P Q b c₁ c₂ HTrue HFalse st st' HE HP.
  inversion HE; subst; eauto.
Qed.
```]
],
  // 예제
  "if_example": [
#linked(81)[```coq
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
```]

앞에서 했던 것처럼, 호어 규칙과 관계없는 저수준 증명 스크립트를 모두 없앨 수 있으면 좋을 것입니다. 아쉽게도 우리가 작성한 `assertion_auto` 택틱으로는 역부족이었습니다. `if_example`의 증명을 보면 그 이유를 알 수 있습니다. 앞선 증명들에서는 필요하지 않았던 정의(`bassertion`)를 펼치고 정리(`eqb_eq`)를 사용해야 했습니다. 그러니 이것들을 택틱에 추가하고, 그러면서 택틱을 조금 정리해 봅시다.

#linked(82)[```coq
Ltac assertion_auto' :=
  unfold "->>", assertion_sub, t_update, bassertion;
  intros; simpl in *;
  try rewrite → eqb_eq in *; (* 등식을 위해 *)
  auto; try lia.
```]

이제 증명이 꽤 간결해졌습니다.

#linked(83)[```coq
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
```]

조금 더 줄일 수도 있습니다.

#linked(84)[```coq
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
```]

이후의 증명을 위해 `assertion_auto'`가 부등식도 처리하도록 확장해 두면 도움이 될 것입니다.

#linked(85)[```coq
Ltac assertion_auto'' :=
  unfold "->>", assertion_sub, t_update, bassertion;
  intros; simpl in *;
  try rewrite → eqb_eq in *;
  try rewrite → leb_le in *;  (* 부등식을 위해 *)
  auto; try lia.
```]

===== 연습문제: 별 2개, 표준 (if\_minus\_plus) <plf-Hoare-lab81>

`hoare_if`를 사용해 아래 정리를 증명하세요. `unfold` `valid_hoare_triple`는 사용하지 마세요. 방금 정의한 `assertion_auto''` 택틱이 유용할 수 있습니다.

#linked(86)[```coq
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
```]
],
  // 연습문제: 한쪽 조건문
  "com": [
이 연습문제는 내용에 대한 이해를 다지는 데 도움이 될 것이므로, 뒤에 나오는 연습문제를 풀기 전에 먼저 이 연습문제를 끝내기를 권합니다.

첫 단계는 명령의 구문을 확장하고 늘 쓰던 표기법을 도입하는 것입니다. (전역 이름 공간을 어지럽히지 않도록 별도의 모듈 안에서 이 작업을 미리 해 두었습니다.)

#linked(87)[```coq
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
```]

===== 연습문제: 별 2개, 표준, 특히 유용 (if1\_ceval) <plf-Hoare-lab83>

아래 관계 `ceval`에 `if₁`을 위한 새 평가 규칙 두 개를 추가하세요. `if`의 규칙들을 참고하세요.

#linked(88)[```coq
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
```]

`if₁`의 규칙을 올바르게 정의했다면 다음 단위 테스트들은 그냥 `eauto`로 증명할 수 있어야 합니다.

#linked(89)[```coq
Example if1true_test :
  empty_st =[ if₁ X = 0 then X := 1 end ]=> (X !-> 1).
Proof. (* 여기를 채우세요 *) Admitted.

Example if1false_test :
  (X !-> 2) =[ if₁ X = 0 then X := 1 end ]=> (X !-> 2).
Proof. (* 여기를 채우세요 *) Admitted.
☐
```]

이제 호어 삼중쌍이 갱신된 `com` 타입을 사용하도록 호어 삼중쌍의 정의와 표기법을 다시 적어야 합니다.

#linked(90)[```coq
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
```]

===== 연습문제: 별 2개, 표준 (hoare\_if₁) <plf-Hoare-lab84>
],
  "연습문제 hoare_if1": body => body,
  "연습문제: 한쪽 조건문 1": [
힌트: Rocq가 규칙의 일부를 단언으로 파싱하게 하는 데 어려움을 겪는다면, 그 부분이 단언 스코프에 있어야 한다고 직접 표시해 보세요. 예를 들어 `e`를 단언으로 파싱하게 하려면 `(e)%assertion`이라고 적습니다.

```coq
(* 여기를 채우세요 *)
```
],
  "연습문제: 한쪽 조건문 2": none,
  "manual_grade_for_hoare_if₁": [
#linked(91)[```coq
{{ X + Y = Z }}
  if₁ Y ≠ 0 then
    X := X + Y
  end
{{ X = Z }}
```]

#linked(92)[```coq
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_hoare_if₁ : option (nat×string) := None.
☐
```]
],
  "hoare_consequence_pre 2": [
#linked(93)[```coq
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
```]

===== 연습문제: 별 2개, 표준 (hoare\_if1\_good) <plf-Hoare-lab85>
],
  "연습문제 hoare_if1_good": body => body,
  "hoare_if1_good": none,
  "hoare_if1_good 2": [
힌트: `Unable` `to` `unify` `"Imp.ceval` `Imp.CSkip` `st` `st'"` `with...` 같은 메시지가 보인다면, 아마도 이 연습문제보다 앞에 나온 정의나 정리(`e.g.,` `hoare_skip`)를 if₁이 추가된 새 버전의 Imp에 대해 다시 증명하지 않은 채 사용하고 있다는 뜻일 것입니다.

#linked(94)[```coq
Lemma hoare_if1_good :
  {{ X + Y = Z }}
    if₁ Y ≠ 0 then
      X := X + Y
    end
  {{ X = Z }}.
Proof. (* 여기를 채우세요 *) Admitted.
☐
```]

#linked(95)[```coq
End If₁.
```]
],
  // While 루프
  "While 루프 1": [
즉,

#linked(96)[```coq
{{P}} c {{P}}
```]

가 성립하면 단언 `P`는 `c`의 명령 불변식입니다. 명령 불변식은 `c`를 실행하는 도중에는 일시적으로 거짓이 될 수 있지만, `c`가 끝날 때까지는 다시 참으로 회복되어야 한다는 점에 유의하세요.
],
  "While 루프 2": linked(97)[```coq
       {{P}} c {{P}}
---------------------------
{{P} while b do c end {{P}}
```],
  "While 루프 3": linked(98)[```coq
        {{P}} c {{P}}
---------------------------------
{{P} while b do c end {{P ∧ ¬b}}
```],
  "While 루프 4": linked(99)[```coq
      {{P ∧ b}} c {{P}}
--------------------------------- (hoare_while)
{{P} while b do c end {{P ∧ ¬b}}
```],
  "hoare_while": [
#linked(100)[```coq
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
```]

다음이 타당한 호어 삼중쌍이면 `P`를 `while` `b` `do` `c` `end`의 _루프 불변식_이라고 부릅니다.

#linked(101)[```coq
{{P ∧ b}} c {{P}}
```]
],
  "while_example": [
예를 들어 `X` `=` `0`은

#linked(102)[```coq
while X = 2 do X := 1 end
```]

의 루프 불변식입니다. 이 프로그램은 결코 루프에 진입하지 않기 때문입니다.

프로그램

#linked(103)[```coq
while Y > 10 do Y := Y - 1; Z := Z + 1 end
```]

는 흥미로운 루프 불변식

#linked(104)[```coq
X = Y + Z
```]

를 가집니다. 이 불변식은 루프 조건과 모순되지 않지만,

#linked(105)[```coq
Y := Y - 1; Z := Z + 1
```]

의 명령 불변식도 아니라는 점에 유의하세요. X = 5, Y = 0, Z = 5일 때 이 명령을 실행하면 Y + Z가 6이 되기 때문입니다. 루프 조건 `Y` `>` `10`이 이런 일이 일어나지 않도록 보장합니다. 다음 장에서 이런 루프 불변식을 많이 보게 될 것입니다.

#linked(106)[```coq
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
```]
],
  "always_loop_hoare": [
#linked(107)[```coq
Theorem always_loop_hoare : ∀ Q,
  {{True}} while true do skip end {{Q}}.
Proof.
  intros Q.
  eapply hoare_consequence_post.
  - apply hoare_while. apply hoare_post_true. auto.
  - simpl. intros st [Hinv Hguard]. congruence.
Qed.
```]

물론 `valid_hoare_triple`의 정의가 명령이 종료할 때_만_ 사후 조건이 성립해야 한다고 단언한다는 것을 떠올려 보면 이 결과는 놀랍지 않습니다. 명령이 종료하지 않는다면 사후 조건에 대해 원하는 것은 무엇이든 증명할 수 있습니다.

명령이 종료한다는 것을 증명하지 않고 명령이 종료_한다면_ 어떤 일이 일어나는지를 명세하는 호어 규칙들은 _부분_ 정확성의 논리를 기술한다고 말합니다. 명령이 반드시 종료해야 한다는 것까지 명세하는 _완전_ 정확성에 대한 호어 규칙을 제시하는 것도 가능합니다. 완전 정확성은 이 교재의 범위를 벗어납니다.
],
  // 연습문제: REPEAT
  "com 2": [
===== 연습문제: 별 4개, 고급, 선택 (hoare\_repeat) <plf-Hoare-lab88>

이 연습문제에서는 우리의 명령 언어에 새 명령 `REPEAT` c `until` b `end`를 추가합니다. 여러분은 `REPEAT`의 평가 규칙을 작성하고, 이 명령이 들어간 프로그램을 위한 새 호어 규칙을 언어에 추가하게 됩니다. (평가 규칙은 #xlink(<lf-Auto>)[Auto] 장의 예제에 나와 있다는 것을 기억할지도 모르겠습니다. 그것을 엿보지 말고 여기서 스스로 알아내 보세요.)

#linked(108)[```coq
Module RepeatExercise.

Inductive com : Type :=
  | CSkip : com
  | CAsgn : string → aexp → com
  | CSeq : com → com → com
  | CIf : bexp → com → com → com
  | CWhile : bexp → com → com
  | CRepeat : com → bexp → com.
```]

`REPEAT`는 `while`처럼 동작하지만, 루프 조건을 본문을 실행할 때마다 그 _뒤에_ 검사하며, 루프 조건이 _거짓_인 동안 루프를 반복한다는 점이 다릅니다. 이 때문에 본문은 언제나 적어도 한 번은 실행됩니다.

#linked(109)[```coq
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
```]
],
  "연습문제 hoare_repeat": body => body,
  "Com": none,
  "ceval": linked(110)[```coq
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
```],
  "ValidHoareTriple": linked(111)[```coq
Definition valid_hoare_triple (P : Assertion) (c : com) (Q : Assertion)
                        : Prop :=
  ∀ st st', st =[ c ]=> st' → P st → Q st'.

Notation "{{ P }} c {{ Q }}" :=
  (valid_hoare_triple P c Q)
    (at level 2, P custom assn at level 99, c custom com at level 99, Q custom assn at level 99)
    : hoare_spec_scope.
```],
  "ex1_repeat": linked(112)[```coq
Definition ex1_repeat :=
  <{ repeat
       X := 1;
       Y := Y + 1
     until (X = 1) end }>.

Theorem ex1_repeat_works :
  empty_st =[ ex1_repeat ]=> (Y !-> 1 ; X !-> 1).
Proof.
  (* 여기를 채우세요 *) Admitted.
```],
  "연습문제: REPEAT 1": ```coq
(* 여기를 채우세요 *)
```,
  "연습문제: REPEAT 2": none,
  "manual_grade_for_hoare_repeat": [
#linked(113)[```coq
{{ X > 0 }}
  repeat
    Y := X;
    X := X - 1
  until X = 0 end
{{ X = 0 ∧ Y > 0 }}
```]

#linked(114)[```coq
End RepeatExercise.

(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_hoare_repeat : option (nat×string) := None.
☐
```]
],
  // 요약
  "요약 1": [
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
],
  "요약 2": [
결정적으로, 그때는 호어 삼중쌍의 정의를 다시는 `unfold`하지 않을 것입니다. 즉, 호어 논리의 규칙들을 프로그램에 대해 추론하기 위한 닫힌 세계로 받아들일 것입니다.
],
  // Havoc
  "Com.unexpandHavoc": [
이 연습문제에서는 `HAVOC` 명령에 대한 증명 규칙을 유도합니다. 이 명령은 #xlink(<lf-Imp>)[Imp] 장에 나온 비결정적 `any` 식과 비슷합니다.

먼저 이 작업을 별도의 모듈 안에 넣고, Himp 명령의 구문과 큰 걸음 의미론을 다시 살펴봅시다.

#linked(115)[```coq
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
```]

호어 삼중쌍의 정의는 이전과 똑같습니다.

#linked(116)[```coq
Definition valid_hoare_triple (P:Assertion) (c:com) (Q:Assertion) : Prop :=
  ∀ st st', st =[ c ]=> st' → P st → Q st'.

Hint Unfold valid_hoare_triple : core.

Notation "{{ P }} c {{ Q }}" :=
  (valid_hoare_triple P c Q)
    (at level 2, P custom assn at level 99, c custom com at level 99, Q custom assn at level 99)
    : hoare_spec_scope.
```]
],
  "hoare_consequence_pre 3": [
#linked(117)[```coq
Theorem hoare_consequence_pre : ∀ (P P' Q : Assertion) c,
  {{P'}} c {{Q}} →
  P ->> P' →
  {{P}} c {{Q}}.
Proof. eauto. Qed.
```]

==== 연습문제: 별 3개, 고급 (hoare\_havoc) <plf-Hoare-lab92>
],
  "연습문제 hoare_havoc": body => body,
  "havoc_pre": none,
  "hoare_havoc": [
#linked(118)[```coq
Definition havoc_pre (X : string) (Q : Assertion) (st : total_map nat) : Prop
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Theorem hoare_havoc : ∀ (Q : Assertion) (X : string),
  {{ $(havoc_pre X Q) }} havoc X {{ Q }}.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 3개, 고급 (havoc\_post) <plf-Hoare-lab93>
],
  "연습문제 havoc_post": body => body,
  "havoc_post": none,
  "havoc_post 2": [
힌트: 지금까지 만든 `assertion_auto` 택틱들은 여기서 도움이 되지 않습니다. 손으로 진행해야 합니다.

#linked(119)[```coq
Theorem havoc_post : ∀ (P : Assertion) (X : string),
  {{ P }} havoc X {{ $(fun st ⇒ ∃ (n:nat), ({{P [X ⊢> n] }}) st) }}.
Proof.
  intros P X. eapply hoare_consequence_pre.
  - apply hoare_havoc.
  - (* 여기를 채우세요 *) Admitted.
☐
```]

#linked(120)[```coq
End Himp.
```]
],
  // Assert와 Assume
  "Assert와 Assume 1": [
==== 연습문제: 별 4개, 표준 (assert\_vs\_assume) <plf-Hoare-lab95>

이 연습문제에서는 IMP를 두 명령 `assert`와 `assume`으로 확장합니다. 두 명령 모두 프로그램의 이 지점에 도달할 때마다 특정 단언이 성립해야 한다는 것을 나타내는 방법입니다. 하지만 둘은 다음과 같이 다릅니다.
],
  "연습문제 assert_vs_assume": body => body,
  "Assert와 Assume 2": none,
  "Com.unexpandAssert": linked(121)[```coq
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
```],
  "result": [
#linked(122)[```coq
Inductive result : Type :=
  | RNormal : state → result
  | RError : result.
```]

이제 새 언어에 대한 ceval 관계를 제시할 준비가 되었습니다.

#linked(123)[```coq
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
```]
],
  "validHoareTriple_def": linked(124)[```coq
Definition valid_hoare_triple
           (P : Assertion) (c : com) (Q : Assertion) : Prop :=
  ∀ st r,
     st =[ c ]=> r  → P st  →
     (∃ st', r = RNormal st' ∧ Q st').

Notation "{{ P }} c {{ Q }}" :=
  (valid_hoare_triple P c Q)
    (at level 2, P custom assn at level 99, c custom com at level 99, Q custom assn at level 99)
    : hoare_spec_scope.
```],
  "assert_assume_differ": linked(125)[```coq
Theorem assert_assume_differ : ∃ (P:Assertion) b (Q:Assertion),
       ({{P}} assume b {{Q}})
  ∧ ¬ ({{P}} assert b {{Q}}).
(* 여기를 채우세요 *) Admitted.
```],
  "assert_implies_assume": linked(126)[```coq
Theorem assert_implies_assume : ∀ P b Q,
     ({{P}} assert b {{Q}})
  → ({{P}} assume b {{Q}}).
Proof.
(* 여기를 채우세요 *) Admitted.
```],
  "hoare_consequence_post": [
#linked(127)[```coq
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
```]

다음은 나머지 증명 규칙들입니다(건전성 점검).

#linked(128)[```coq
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
```]

마지막으로, `assert`와 `assume`에 대한 호어 규칙을 진술하고, 그것을 사용해 간단한 프로그램이 올바름을 증명하세요. 규칙의 이름은 `hoare_assert`와 `hoare_assume`으로 하세요.

```coq
(* 여기를 채우세요 *)
```
],
  "assert_assume_example": none,
  "assert_assume_example 2": [
#linked(129)[```coq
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
```]

```coq
(* 2026-08-24 09:57 *)
```
],
)

#hoare(..side(ids, parts))

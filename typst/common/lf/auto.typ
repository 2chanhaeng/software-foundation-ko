// Auto: 더 많은 자동화: 여러 판이 함께 쓰는 본문. 판마다 이 함수를 부르는 장 파일이 있습니다:
// coq/lf/auto.typ, lean/<권>/auto.typ.
// 판이 제 것을 넣는 자리: #id("…")는 그 판의 레이블, #t[…]는 그 판이 달리 쓰는 인라인 코드,
// #part("…")는 그 판만의 블록 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *

#let auto-chapter(id, t, part) = [
= Auto: 더 많은 자동화
#id("Auto")

#part("Auto 1")

#part("Auto 2")

#part("Auto 3")

#part("Auto 4")

#part("ceval_deterministic")

#part("Auto 5")

지금까지 우리의 증명 스크립트는 대부분 관련된 가설이나 보조정리를 이름으로 지정해 한 번에 하나씩 목표에 적용하면서 역방향으로 진행했습니다.

#part("auto_example_1")

#t[`auto`] 택틱은 목표를 최종적으로 증명해 줄 적용의 순서를 _탐색_함으로써 이런 고된 작업에서 우리를 해방시켜 주려 합니다.

#part("auto_example_1'")

#part("Auto 6")

#part("Auto 7")

#t[`auto`]의 위력을 보여 주는 더 큰 예제입니다.

#part("auto_example_2")

직관적으로는 #t[`auto`] 택틱이 다음과 같은 역방향 탐색 단계를 재귀적으로 수행한다고 이해할 수 있습니다.

#part("Auto 8")

#part("Auto 9")

#part("Auto 10")

#part("auto_algorithm")

#part("Auto 11")

#part("auto_example_3")

#part("Auto 12")

#part("auto_example_4")

#part("Auto 13")

#part("auto_example_4'")

#part("Auto 14")

#part("auto_example_5")

#part("Auto 15")

#part("Auto 16")

#part("Auto 17")

#part("le_antisym")

#part("Auto 18")

#part("Auto 19")

#part("Auto 20")

#part("Auto 21")

#part("Auto 22")

#part("Auto 23")

#part("Auto 24")

#part("Auto 25")

#part("Auto 26")

#part("auto_example_6'")

#part("Auto 27")

#t[`auto`][를] 써서 증명 스크립트를 단순화하면서 `ceval_deterministic`을 한 차례 다듬어 봅시다.

#part("ceval_deterministic'")

#part("Auto 28")

#part("ceval_deterministic'_alt")

=== 연습문제
#id("연습문제")

#part("연습문제 1")

#part("연습문제 pumping_constant_ge_1_redux")[
#part("연습문제 2")

#part("pumping_constant_ge_1")
]

==== 정규 표현식 최적화 연습문제
#id("정규 표현식 최적화 연습문제")

#part("연습문제 re_opt_match_auto")[
#part("정규 표현식 최적화 연습문제 1")

#part("re_opt")

우리는 정규 표현식과 그 "최적화된" 형태가 동치임을 보이고 싶습니다. 다음은 그 정확성을 (한 방향으로) 보이는, 믿을 수 없을 만큼 지루한 수동 증명입니다.

#part("re_opt_match")

#t[`auto`][를] 써서 이 증명을 줄여 보세요. 위의 증명은 200줄 정도입니다. 이를 비슷한 밀도로 50줄 이하로 줄이세요. `apply`를 쓰는 곳을 모두 없애서, 정규 표현식에 관한 특정 생성자와 보조정리의 이름을 일일이 댈 필요가 없게 만드세요.

힌트: 상향식으로 접근하면 됩니다. 먼저 아래에 증명 전체를 복사해 붙여 넣습니다. 그런 다음 가장 안쪽의 글머리 기호부터 자동화하면서 바깥쪽으로 나아갑니다. 증명 전체가 여전히 컴파일되는지 자주 다시 확인하세요. 컴파일되지 않으면, 컴파일되는 증명으로 돌아갈 때까지 가장 최근에 한 변경을 되돌리세요.

#part("re_opt_match''")
]

==== 선택 사항인 펌핑 연습문제
#id("선택 사항인 펌핑 연습문제")

#part("연습문제 pumping_redux_strong")[
#part("선택 사항인 펌핑 연습문제 1")

#part("pumping")
]

#part("선택 사항인 펌핑 연습문제 2")

== 가설 찾기
#id("가설 찾기")

증명이 더 단순해지긴 했지만 여전히 짜증스러울 만큼 반복이 많습니다. 먼저 모순인 경우들부터 처리해 봅시다. 이 경우들은 모두

#part("가설 찾기 1")

와

#part("가설 찾기 2")

를 둘 다 가설로 가진 상황에서 나타납니다. 모순은 뻔하지만 그것을 보이는 일은 조금 번거롭습니다. 두 가설 #t[`H₁`][과] #t[`H₂`][를] 찾아낸 다음 #t[`rewrite`][를] 하고 이어서 #t[`discriminate`][를] 해야 합니다. 이 과정을 자동화하고 싶습니다.

(사실 #langname()에는 이 경우의 일을 해 주는 #t[`congruence`][라는] 내장 택틱이 있습니다. 순방향 탐색 택틱을 손으로 만드는 방법을 보여 주기 위해, 지금은 이 택틱을 무시하겠습니다.)

#part("가설 찾기 3")

#part("rwd")

#part("가설 찾기 4")

#part("find_rwd")

#part("가설 찾기 5")

귀납법의 각 경우마다 호출하는 택틱들에 이 택틱을 추가하면 모순인 경우가 모두 처리됩니다.

#part("ceval_deterministic'''")

남은 경우들을 살펴봅시다. 이들은 모두 필요한 조건을 가설에 넣어 준 뒤 그 가설로 재작성하는 일을 포함합니다. 재작성에 쓸 관련 가설을 찾는 작업을 자동화할 수 있습니다.

#part("find_eqn")

#part("가설 찾기 6")

#part("ceval_deterministic''''")

이 접근법의 큰 소득은 새 증명 스크립트가 언어의 변화에 더 잘 견딘다는 점입니다. 이를 시험해 보기 위해, 언어에 #t[`REPEAT`] 명령을 추가해 봅시다.

#part("com")

#t[`REPEAT`][는] `while`과 비슷하게 동작하지만, 루프 조건을 본문을 한 번 실행할 때마다 그 _뒤에_ 검사하고, 조건이 _거짓_인 동안 루프를 반복한다는 점이 다릅니다. 이 때문에 본문은 언제나 적어도 한 번은 실행됩니다.

#part("ceval")

결정성 증명을 처음 시도해 보면 완전히 성공하지는 못합니다. #t[`E_RepeatEnd`][와] #t[`E_RepeatLoop`] 경우를 앞서 만든 자동화가 처리하지 못합니다.

#part("가설 찾기 7")

다행히 이를 고치려면 `find_eqn`과 `find_rwd`를 호출하는 순서만 맞바꾸면 됩니다.

#part("가설 찾기 8")

#part("가설 찾기 9")

#part("가설 찾기 10")

#part("가설 찾기 11")

#part("ceval_example1")

증명의 첫 단계에서 우리는 #langname("가") #t[`E_Seq`] 생성자의 "숨은" 인자를 인스턴스화할 수 있도록 꽤 긴 식을 명시적으로 제공해야 했습니다. 그래야 했던 이유는 #t[`E_Seq`]의 정의\...

#part("가설 찾기 12")

#part("가설 찾기 13")

#part("가설 찾기 14")

#part("ceval'_example1")

#part("가설 찾기 15")

#part("가설 찾기 16")

#part("가설 찾기 17")

#part("가설 찾기 18")

#part("eexists_example")

#part("가설 찾기 19")

#part("econstructor_example")

#part("가설 찾기 20")

#part("eauto_example")

#part("가설 찾기 21")

#part("가설 찾기 22")

#part("가설 찾기 23")

#part("가설 찾기 24")

#part("silly1")

#part("가설 찾기 25")

#part("가설 찾기 26")

#part("가설 찾기 27")

#part("silly2")

#part("가설 찾기 28")

#part("가설 찾기 29")

이 경우에는 쉽게 고칠 수 있습니다. #t[`eapply` `HQ`][를] 하기 _전에_ #t[`destruct` `HP`][를] 하면 됩니다.

#part("silly2_fixed")

#part("가설 찾기 30")

#part("가설 찾기 31")

#part("silly2_eassumption")

#part("가설 찾기 32")

#part("silly2_eauto")

#part("가설 찾기 33")

#part("가설 찾기 34")

`lia` 택틱은 덧셈과 곱셈에 관한 사실을 이용해 등식을 증명합니다. 이런 식을 다루는 더 기본적인 방법은, 식에 나타나는 모든 함수를 블랙박스로, 즉 함수의 동작에 대해 아무것도 알려져 있지 않은 것으로 간주하는 것입니다. 그래도 동등성 자체의 성질에 기대면 몇몇 식은 증명할 수 있습니다. 예를 들어 `f`나 `g`에 대해 아무것도 모르더라도 `y` `=` `f` `x` `→` `g` `y` `=` `g` `(f` `x)`는 증명할 수 있습니다.

#part("eq_example1")

동등성의 본질적인 성질은 다음과 같습니다.

- 반사적입니다
- 대칭적입니다
- 추이적입니다
- _합동_(congruence)입니다. 즉, 함수 적용과 술어 적용을 거쳐도 보존됩니다.

#part("가설 찾기 35")

#part("가설 찾기 36")

#part("eq_example1'")

#t[`congruence`] 택틱은 생성자도 다룰 수 있어서, 생성자의 단사성과 생성자가 서로 구별된다는 사실까지 활용합니다.

#part("eq_example2")

이로써 결정성 증명을 단순화하는 또 다른 방법이 생깁니다. 직접 만든 택틱을 쓰지 않고도 증명이 꽤 짧아집니다.

#part("ceval_deterministic_congruence")

#part("연습문제 automatic_solvers")[
아래 연습문제들은 (비교적) 긴 수동 증명 스크립트로 증명할 수도 있지만, 각각 우리가 배운 자동 해결기(#t[`congruence`][나] `lia`)를 한 번 호출하는 것만으로 풀 수 있습니다.

#part("cons_equal")
]

#part("가설 찾기 37")
]

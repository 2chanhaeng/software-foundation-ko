// AltAuto: 자동화를 간결하게 다루기: 여러 판이 함께 쓰는 본문. 판마다 이 함수를 부르는 장 파일이 있습니다:
// coq/lf/altauto.typ, lean/<권>/altauto.typ.
// 판이 제 것을 넣는 자리: #id("…")는 그 판의 레이블, #t[…]는 그 판이 달리 쓰는 인라인 코드,
// #part("…")는 그 판만의 블록 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *

#let altauto(id, t, part) = [
= AltAuto: 자동화를 간결하게 다루기
#id("AltAuto")

#part("AltAuto 1")

이 장에서는 다음을 배웁니다.

#part("AltAuto 2")

이런 기능을 쓰면 놀라울 만큼 짧은 증명을 쓸 수 있습니다. 제대로 쓰면 증명을 더 유지보수하기 쉽게 만들고, 바탕이 되는 정의가 바뀌어도 잘 깨지지 않게 만들 수도 있습니다.

#part("AltAuto 3")

#part("AltAuto 4")

#part("AltAuto 5")

#part("re_opt_e")

정규 표현식과 그것을 "최적화"한 형태가 동치임을 보이고 싶습니다. 이 동치의 한 방향은 다음과 같습니다(다른 방향도 비슷합니다).

#part("re_opt_e_match")

#part("AltAuto 6")

#part("AltAuto 7")

#part("AltAuto 8")

#part("AltAuto 9")

`T`가 택틱이라면 `try` `T`는 `T`와 똑같이 동작하는 택틱입니다. 다만 `T`가 실패하면 `try` `T`는 실패하는 대신 아무 일도 하지 않고 _성공_합니다.

#part("silly1")

#part("AltAuto 10")

#part("AltAuto 11")

#part("AltAuto 12")

예를 들어 다음과 같은 자명한 보조정리를 생각해 봅시다.

#part("simple_semi")

#part("AltAuto 13")

#part("simple_semi'")

#part("AltAuto 14")

#part("simple_semi''")

#part("연습문제 try_sequence")[
#part("AltAuto 15")

#part("andb_eq_orb")
]

`try`와 #t[`;`][를] 함께 쓰면 정규 표현식 최적화에 관한 증명을 개선할 수 있습니다.

#part("re_opt_e_match'")

#part("AltAuto 16")

#part("AltAuto 17")

#part("AltAuto 18")

#part("AltAuto 19")

#part("AltAuto 20")

예를 들어 다음 증명을 보면 기저 경우와 귀납 경우를 해결하는 데 각각 어떤 택틱이 쓰이는지 분명하게 드러납니다.

#part("app_length")

#part("AltAuto 21")

#part("app_length'")

#part("연습문제 notry_sequence")[
다음 정리를 한 방 증명으로 증명하세요. 단, 이번에는 `try`를 쓰지 마세요.

#part("add_assoc'")
]

#part("AltAuto 22")

#part("re_opt_e_match''")

#part("AltAuto 23")

#part("AltAuto 24")

#part("AltAuto 25")

#part("AltAuto 26")

#part("AltAuto 27")

#part("AltAuto 28")

#part("AltAuto 29")

#part("AltAuto 30")

#part("AltAuto 31")

#part("AltAuto 32")

#part("star_app'")

#part("AltAuto 33")

#part("star_app''")

#part("AltAuto 34")

#part("AltAuto 35")

#part("In₁₀")

`repeat` `T` 택틱은 절대 실패하지 않습니다. 택틱 `T`를 원래 목표에 적용할 수 없으면 `repeat`는 원래 목표를 바꾸지 않은 채 그대로 성공합니다(즉, 0번 반복합니다).

#part("In₁₀'")

#part("AltAuto 36")

#part("연습문제 ev100")[
100이 짝수임을 증명하세요. 증명 스크립트는 꽤 짧아야 합니다.

#part("ev100")
]

=== 최적화 연습문제
#id("최적화 연습문제")

#part("연습문제 re_opt")[
정규 표현식 최적화기의 더 강력한 버전을 생각해 봅시다.

#part("re_opt")
]

== 이름을 언급할 필요가 없게 해 주는 택틱
#id("이름을 언급할 필요가 없게 해 주는 택틱")

지금까지 우리는 가설의 이름을 알아야만 했습니다. 예를 들어 다음 간단한 정리를 증명하려면 #t[`HP`][라는] 이름을 하드코딩해야 합니다.

#part("hyp_name")

#part("이름을 언급할 필요가 없게 해 주는 택틱 1")

=== `assumption` 택틱
#id("assumption 택틱")

`assumption` 택틱을 쓰면 위의 증명을 간결하게 다듬을 수 있습니다. 이 택틱은 가설들을 훑어보다가 그중에서 목표와 같은 것을 찾으면 그것을 사용해 증명을 끝냅니다.

#part("no_hyp_name")

반대로 가설 이름이 증명 스크립트를 스스로 설명하는 데 도움이 된다고 주장하는 사람도 있을 것입니다. 때로는 그럴지도 모릅니다. 하지만 위의 두 증명의 경우, 첫 번째 증명은 불필요한 세부 사항을 언급하는 반면 두 번째 증명은 그냥 "결론이 가정들로부터 따라 나온다"라고 바꿔 말할 수 있습니다.

어쨌든 (잘 쓴) 비형식적 수학 증명과 달리, #langname() 증명 스크립트는 대개 읽는 사람에게 그다지 많은 것을 알려 주지 않습니다. 가설에 풍부하고 스스로를 설명하는 이름을 붙이려는 걱정은 번지수를 잘못 짚은 것일 수도 있습니다.

=== `contradiction` 택틱
#id("contradiction 택틱")

`contradiction` 택틱은 어떤 가설이 `False`를 담고 있거나 두 가설로부터 `False`가 유도되는 몇몇 특수한 상황을 처리합니다.

#part("false_assumed")

#part("contradiction 택틱 1")

#part("contradiction 택틱 2")

#part("many_eq")

#part("contradiction 택틱 3")

#part("contradiction 택틱 4")

=== `constructor` 택틱
#id("constructor 택틱")

`constructor` 택틱은 현재 목표를 해결하는 데 적용할 수 있는 생성자 `c`를 (현재 환경에 있는 해당 #t[`Inductive`] 정의에서) 찾으려고 시도합니다.

#part("constructor_example")

주의: 적용할 수 있는 생성자가 여러 개라면 `constructor`는 #t[`Inductive`] 정의에서 정의된 순서대로 첫 번째 것을 고릅니다. 그것이 여러분이 원하는 생성자가 아닐 수도 있습니다.

== 자동 해결기
#id("자동 해결기")

#langname()에는 특정한 종류의 목표를 완전히 자동으로 해결할 수 있는 특수 목적 택틱이 여럿 있습니다. 이런 택틱은 특정한 수학적·논리적 영역의 검증을 위해 개발된 정교한 알고리즘에 바탕을 둡니다.

어떤 자동 해결기는 _결정 절차_입니다. 결정 절차란 항상 종료하며 항상 올바른 답을 내놓는 알고리즘입니다. 여기서는 항상 올바른 증명을 찾아내거나, 목표가 타당하지 않음을 올바르게 판정한다는 뜻입니다. 다른 자동 해결기는 _불완전_합니다. 즉 타당한 목표인데도 증명을 찾지 못할 수 있습니다.

=== 선형 정수 산술: `lia` 택틱
#id("선형 정수 산술: lia 택틱")

`lia` 택틱은 명제 논리와 산술의 부분집합인 정수 선형 산술에 대한 결정 절차를 구현합니다. 입력으로는 다음과 같이 구성된 목표를 받습니다.

#part("선형 정수 산술: lia 택틱 1")

_선형_ 목표는 #t[`c₁` `×` `x₁` `+` `...` `+` `cn` `×` `xn`] 꼴의 식에 대한 등식이나 부등식으로 이루어집니다. 여기서 `ci`는 상수이고 `xi`는 변수입니다.

- 선형 목표에 대해 `lia`는 목표를 해결하거나 실패합니다. 실패한다면 그 목표가 실제로 타당하지 않다는 뜻입니다.
- 비선형 목표에 대해서도 `lia`는 목표를 해결하거나 실패합니다. 하지만 이 경우 실패했다고 해서 목표가 반드시 타당하지 않은 것은 아닙니다. 비선형성 때문에 `lia`의 증명 능력 밖에 있는 것일 수도 있습니다.

또한 `lia`는 필요하면 #t[`intros`][를] 알아서 수행합니다.

#part("lia_succeed1")

#part("선형 정수 산술: lia 택틱 2")

#part("mult_comm")

#part("선형 정수 산술: lia 택틱 3")

`lia` 택틱은 덧셈과 곱셈에 관한 사실을 이용해 등식을 증명합니다. 이런 식을 다루는 더 기초적인 방법은 식에 나타나는 모든 함수를 블랙박스로 여기는 것입니다. 즉 함수의 동작에 대해서는 아무것도 모른다고 보는 것입니다. 그래도 동등성 자체의 성질에 기대어 몇몇 식은 증명할 수 있습니다. 예를 들어 `f`나 `g`에 대해 아무것도 모르더라도 `y` `=` `f` `x` `→` `g` `y` `=` `g` `(f` `x)`는 증명할 수 있습니다.

#part("eq_example1")

동등성의 본질적인 성질은 다음과 같습니다.

- 반사적이다
- 대칭적이다
- 추이적이다
- _합동_이다: 함수 적용과 술어 적용을 보존한다.

#part("선형 정수 산술: lia 택틱 4")

#part("선형 정수 산술: lia 택틱 5")

#part("eq_example1'")

#t[`congruence`] 택틱은 생성자도 다룰 수 있으며, 생성자의 단사성과 생성자끼리 서로 구별된다는 사실까지 활용합니다.

#part("eq_example2")

#part("선형 정수 산술: lia 택틱 6")

#part("선형 정수 산술: lia 택틱 7")

#part("intuition_succeed1")

#part("선형 정수 산술: lia 택틱 8")

#part("intuition_simplify2'")

=== 자동 해결기 연습문제
#id("자동 해결기 연습문제")

#part("연습문제 automatic_solvers")[
아래 연습문제는 앞 장들에서 가져온 것으로, 거기서는 (비교적) 긴 증명 스크립트로 증명했던 것들입니다. 이제는 각각 자동 해결기를 한 번 호출하는 것만으로 증명할 수 있어야 합니다.

#part("plus_id_exercise_from_basics")
]

== 탐색 택틱
#id("탐색 택틱")

#part("탐색 택틱 1")

#langname("가") 제공하는 또 다른 종류의 자동화가 바로 그 일을 합니다. #t[`auto`] 택틱과 그 변형들은 가설과 보조정리를 조립해 만들 수 있는 증명을 탐색합니다.

=== #t[`auto`] 택틱
#id("auto 택틱")

이 장 전까지 우리의 증명 스크립트는 대부분 관련된 가설이나 보조정리를 이름으로 지정해 한 번에 하나씩 적용했습니다.

#part("auto_example_1")

#t[`auto`] 택틱은 목표를 증명해 줄 적용의 순서를 _탐색_함으로써 이런 고된 일에서 우리를 해방해 줍니다.

#part("auto_example_1'")

#t[`auto`] 택틱은 다음을 어떤 식으로든 조합해 해결할 수 있는 목표를 해결합니다.

#part("auto 택틱 1")

#part("auto 택틱 2")

다음은 #t[`auto`]의 능력을 보여 주는 더 흥미로운 예입니다.

#part("auto_example_2")

증명 탐색은 원리적으로는 얼마든지 오래 걸릴 수 있으므로, 기본 설정에서 #t[`auto`][가] 탐색하는 깊이에는 한계가 있습니다.

#part("auto_example_3")

#part("auto 택틱 3")

#part("auto_example_4")

#part("auto 택틱 4")

#part("auto_example_5")

#part("auto 택틱 5")

#part("le_antisym")

#part("auto 택틱 6")

#part("auto 택틱 7")

#part("auto 택틱 8")

#part("auto 택틱 9")

#part("auto 택틱 10")

#part("auto_example_6'")

#part("auto 택틱 11")

#part("auto 택틱 12")

#part("auto 택틱 13")

때로는

#part("auto 택틱 14")

#part("auto 택틱 15")

#part("is_fortytwo")

#part("auto 택틱 16")

#part("auto_example_8")

#part("연습문제 re_opt_match_auto")[
#part("auto 택틱 17")

힌트: 이번에도 상향식으로 접근하세요. 증명이 항상 컴파일되는 상태를 유지하세요. `re_opt_match'`에서 시작하기보다는 원래의 아주 긴 증명으로 돌아가서 그것을 줄이는 편이 더 쉬울 수도 있습니다. 하지만 어느 쪽이든 괜찮습니다.

#part("re_opt_match''")
]

#part("연습문제 pumping_redux")[
#part("auto 택틱 18")

#part("weak_pumping")
]

#part("연습문제 pumping_redux_strong")[
#part("auto 택틱 19")

#part("pumping")
]

#part("auto 택틱 20")

#part("auto 택틱 21")

#part("trans_example1")

#part("auto 택틱 22")

#part("auto 택틱 23")

#part("auto 택틱 24")

#part("auto 택틱 25")

#part("trans_example1'")

#part("auto 택틱 26")

#part("auto 택틱 27")

#part("auto 택틱 28")

#part("trans_example2")

#part("auto 택틱 29")

#part("auto 택틱 30")

#part("auto 택틱 31")

#part("auto 택틱 32")

#part("auto 택틱 33")

#part("auto 택틱 34")

#part("auto 택틱 35")

#part("auto 택틱 36")

#part("simpl_and_try")

#part("auto 택틱 37")

#part("sat_ex₁")

#part("auto 택틱 38")

#part("auto 택틱 39")

#part("plus_1_neq_0")

공통 구조를 뽑아낼 수 있습니다.

#part("auto 택틱 40")

#part("destructpf")

#part("연습문제 andb3_exchange")[
#link(id("Basics"))[Basics]에 나온 다음 정리를 #t[`intros`][와] `destructpf`만 사용해 다시 증명하세요. 한 방 증명이어야 합니다.

#part("andb3_exchange")
]

#part("연습문제 andb_true_elim2")[
#part("auto 택틱 41")

#part("andb_true_elim2")

#part("auto 택틱 42")

#part("destructpf'")

여러분의 한 방 증명에는 #t[`intros`][와] `destructpf'`만 필요해야 합니다.

#part("andb_true_elim2'")

#t[`intros`][와] 새로 만든 `destructpf'`만으로 앞서 나온 이 정리를 여전히 증명할 수 있는지 다시 확인하세요. 즉 개선한 택틱이 이 정리를 여전히 한 방에 증명할 수 있을 만큼 일반적인지 확인하세요.

#part("andb3_exchange'")
]

#part("auto 택틱 43")

다음은 귀납법을 쓰는 여러 간단한 증명에서 본 또 다른 흔한 증명 패턴입니다.

#part("app_nil_r")

#part("auto 택틱 44")

#part("auto 택틱 45")

#part("match_ex₁")

#part("auto 택틱 46")

#part("auto 택틱 47")

#part("auto 택틱 48")

갈래가 여러 개 있을 수도 있으며, 이들은 순서대로 시도됩니다.

#part("match_ex₂")

#part("auto 택틱 49")

#part("match_ex₂'")

두 번째 갈래만 시도되었습니다. 첫 번째 갈래는 목표에 매치되지 않았습니다.

#part("auto 택틱 50")

#part("auto 택틱 51")

#part("auto 택틱 52")

#part("match_ex₂''")

#part("auto 택틱 53")

#part("match_ex₂'''")

#part("auto 택틱 54")

#part("match_ex₃")

#part("auto 택틱 55")

#part("match_ex₃'")

#part("auto 택틱 56")

#part("auto 택틱 57")

#part("match_ex₄")

#part("auto 택틱 58")

#part("auto 택틱 59")

#part("match_ex₅")

#part("auto 택틱 60")

#part("auto 택틱 61")

#part("auto 택틱 62")

#part("auto 택틱 63")

#part("auto 택틱 64")

#part("auto 택틱 65")

#part("auto 택틱 66")

#part("auto 택틱 67")

#part("auto 택틱 68")

#part("app_nil_r'")

#part("auto 택틱 69")

#part("simple_induction")

아주 잘 됩니다! 다음은 같은 패턴을 따르는 다른 두 증명입니다.

#part("add_assoc''")

#part("auto 택틱 70")

#part("auto 택틱 71")

#part("auto 택틱 72")

#part("imp_intuition")

#part("auto 택틱 73")

#part("auto 택틱 74")

이 택틱만으로도 벌써 많은 정리를 증명할 수 있습니다.

#part("imp1")

새 논리 연결사로 "not or" 연결사인 #t[`nor`][를] 추가한다고 해 봅시다.

#part("nor")

#part("연습문제 nor_intuition")[
#part("auto 택틱 75")

먼저 `imp_intuition`의 코드를 복사하세요. 그런 다음 이를 확장해 논리곱, 부정, 쌍방향 함의, 그리고 #t[`nor`][를] 처리하도록 해야 합니다.

#part("auto 택틱 76")

아래의 세 정리 각각은 물론, 이 논리 연결사들이 포함된 다른 많은 정리도 #t[`Proof.` `nor_intuition.` `Qed.`]만으로 증명할 수 있어야 합니다.

#part("nor_comm'")
]

== 복습
#id("복습")

이 장에서는 새로운 기능과 택틱을 많이 배웠습니다.

#part("복습 1")

#part("복습 2")
]

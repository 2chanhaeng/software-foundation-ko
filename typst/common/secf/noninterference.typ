// Noninterference: 기밀성의 정의와 안전한 다중 실행: 여러 판이 함께 쓰는 본문. 판마다 이 함수를 부르는 장 파일이 있습니다:
// coq/secf/noninterference.typ, lean/<권>/noninterference.typ.
// 판이 제 것을 넣는 자리: #id("…")는 그 판의 레이블, #t[…]는 그 판이 달리 쓰는 인라인 코드,
// #part("…")는 그 판만의 블록 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *

#let noninterference(id, t, part) = [
= Noninterference: 기밀성의 정의와 안전한 다중 실행
#id("Noninterference")

프로그래머는 비밀 데이터가 누출되지 않도록 자신이 개발하는 소프트웨어 안에서 정보가 어떻게 흐르는지 매우 주의해야 합니다. 예를 들어 수업 관리 시스템에서 학생이 다른 학생의 성적이나 비밀번호에 관한 정보를 얻을 수 있어서는 안 됩니다.

정보 흐름 제어는 이런 비밀 정보의 누출을 막으려는 것입니다. 그렇다면 프로그램이 비밀 입력에 관한 정보를 공개 출력으로 전혀 누출하지 않는다는 것을 어떻게 형식화할 수 있을까요?

먼저 기밀성을 어떻게 정의할지라는 이 질문을, 인자 두 개를 받는 #langname() 함수라는 아주 단순한 설정에서 살펴봅니다. 두 인자 중 하나는 공개 입력, 다른 하나는 비밀 입력이라고 부릅니다. 함수는 쌍을 반환하는데, 첫 번째 원소는 공개 출력이고 두 번째 원소는 비밀 출력입니다.

자연수를 다루는 다음 함수가 있다고 해 봅시다.

#part("secure_f")

이 함수는 직관적으로 안전해 보입니다. 공개라고 가정한 첫 번째 출력 `pi+1`은 공개 입력 `pi`에만 의존하고 비밀 입력 `si`에는 의존하지 않기 때문입니다. 두 번째 출력 `pi+si*2`는 공개 입력과 비밀 입력 모두에 의존하지만, 이 두 번째 출력은 비밀이라고 가정하므로 괜찮습니다.

그래도 이 함수가 안전하다는 것을 수학적으로 어떻게 정의할 수 있을까요?

== 기밀성을 정의하려는 순진한 시도
#id("기밀성을 정의하려는 순진한 시도")

허수아비 삼아서만 쓸 순진한 보안 정의로, 함수 `f`의 모든 입력에 대해 공개 출력이 비밀 입력과 다르기만 하면 된다고 요구하는 정의를 생각해 볼 수 있습니다.

#part("broken_sec_def")

그런데 이 잘못된 정의는 위의 #t[`secure_f`][를] 안전하지 않다고 거부합니다. 반례는 다음과 같습니다.

#part("example_secure_f")

이 (가짜) 반례에서는 공개 출력 `8`이 우연히 비밀 입력의 값 `8`과 같습니다. 하지만 공개 출력을 계산하는 데 비밀 입력은 전혀 쓰이지 않았습니다. 공개 출력은 그저 `7+1`로 계산되었고, 여기서 `7`은 _공개_ 입력입니다. 이 값이 비밀 입력과 같은 값이라는 사실은 우연일 뿐 정보 누출이 아닙니다.

더 나쁜 것은, 이 잘못된 보안 정의가 _안전하지 않은_ 함수를 허용한다는 점입니다. 예를 들어 공개 출력이 `si+1`인 다음 함수가 그렇습니다.

#part("insecure_f")

이 함수의 공개 출력은 비밀 입력과 _결코 같지 않지만_, 공격자는 `1`을 빼기만 하면 한쪽에서 다른 쪽을 쉽게 계산할 수 있습니다. 즉 비밀이 통째로 누출되는데도 잘못된 정의는 이 함수를 안전하다고 받아들입니다.

#part("broken_sec_def_accepts_insecure_f")

프로그램을 한 번 실행할 때 입력과 출력이 어떤 관계인지만 보고 안전한 정보 흐름을 정의하려던 이 순진한 시도는 완전히 실패했습니다. 사실 형식적 보안 연구 분야에서는 안전한 정보 흐름을 프로그램 실행 하나만 보고서는 정의할 _수 없다_는 것이 잘 알려져 있습니다.

== 순수 함수의 비간섭성
#id("순수 함수의 비간섭성")

안전한 정보 흐름을 올바르게 정의하는 가장 간단한 방법은 _비간섭성(noninterference)_ #link(id("secf-Bib-Sabelfeld-and_Myers_2003"))[\[Sabelfeld and Myers 2003\]]이라는 성질입니다. 가장 표준적인 형태의 비간섭성은 프로그램 실행 _두 번_을 살펴봅니다. 즉 서로 다른 두 비밀 입력에 대해 공개 출력이 바뀌지 않아야 합니다.

#part("noninterferent")

이 정의는 비밀 입력의 변화가 공개 출력을 바꾸지 못하게 하므로, 비밀 입력이 어떤 식으로든 공개 출력에 간섭하는 것을 막습니다. 동시에 비밀 입력이 비밀 출력에 영향을 주는 것, 그리고 공개 입력이 공개 출력과 비밀 출력 모두에 영향을 주는 것은 허용합니다.

#part("순수 함수의 비간섭성 1")

위 정의는 임의의 입력·출력 타입에 대해 비간섭성을 진술하므로, 앞의 예제 함수들을 살펴볼 때는 이 타입들을 #t[`nat`][으로] 인스턴스화할 수 있습니다.

#part("noninterferent_secure_f")

위의 #t[`secure_f`] 함수가 비간섭적이라는 것은 꽤 분명합니다. 공개 출력을 계산하는 식 `pi+1`이 구문상 비밀 입력을 전혀 언급하지 않기 때문입니다. 하지만 비간섭성은 (구문적 성질이 아니라) 의미적 성질이므로, 공개 출력을 계산하는 식이 구문상 비밀 입력을 언급하더라도 함수가 여전히 비간섭적일 수 있습니다. 첫 번째 예는 다음과 같습니다.

#part("less_obvious_f₁")

이 새 함수는 비간섭적입니다. 공개 출력이 상수 `0`이므로, 구문상 `si`를 언급하더라도 `si`에 의존할 수 없습니다.

#part("noninterferent_less_obvious_f₁")

구문만 봐서는 분명하지 않지만 비간섭적인 함수의 예를 하나 더 들어 보겠습니다.

#part("less_obvious_f₂")

이 함수가 비간섭적임을 증명하기 위해, 먼저 이 함수의 공개 출력이 사실은 항상 공개 입력과 같다는 것을 보입니다.

#part("po_equal_pi_f₂")

비밀에 따라 분기하는 것은 위험합니다. `then` 분기와 `else` 분기가 모두 공개 상수이더라도 이런 식으로 비밀이 쉽게 누출될 수 있기 때문입니다. 예를 들어 다음 함수는 `si`가 0인지 아닌지를 누출하므로 안전하지 않습니다.

#part("less_obvious_f₃")

=== 비간섭성 연습문제
#id("비간섭성 연습문제")

"비간섭성을 증명하거나 반증하기" 연습문제를 몇 개 풀어 봅시다. 이 연습문제들은 구성적으로 증명해야 합니다. 즉 배중률 같은 고전 논리 공리를 쓰면 안 됩니다.

#part("연습문제 prove_or_disprove_obvious_f₁")[
#part("obvious_f₁")
]

#part("연습문제 prove_or_disprove_obvious_f₂")[
#part("obvious_f₂")
]

#part("연습문제 prove_or_disprove_less_obvious_f₄")[
#part("less_obvious_f₄")

#t[`less_obvious_f₄`] 함수는 비간섭적일까요, 아닐까요?

#part("prove_or_disprove_less_obvious_f₄")
]

#part("연습문제 prove_or_disprove_less_obvious_f₅")[
#part("less_obvious_f₅")

#t[`less_obvious_f₅`] 함수는 비간섭적일까요, 아닐까요?

#part("prove_or_disprove_less_obvious_f₅")
]

#part("연습문제 prove_or_disprove_less_obvious_f₆")[
#part("less_obvious_f₆")

#t[`less_obvious_f₆`] 함수는 비간섭적일까요, 아닐까요?

#part("prove_or_disprove_less_obvious_f₆")
]

#part("연습문제 prove_or_disprove_less_obvious_f₇")[
#part("less_obvious_f₇")
]

#part("연습문제 noninterferent_diff_si_same")[
마지막으로, 두 비밀 입력이 서로 달라야 한다고 요구하는 다음의 대안적인 비간섭성 정의를 생각해 봅시다. 이 정의는 비밀 입력을 _바꿔도_ 공개 출력이 바뀌지 않아야 한다는 원래의 직관을 더 직접적으로 담아냅니다.

#part("noninterferent_diff_si")

이 비간섭성 정의가 원래 정의와 동치임을, 적어도 #t[`nat`] 타입에서는 증명하세요(#t[`nat`][은] 결정 가능한 동등성을 지원합니다. 그렇지 않다면 이를 증명하는 데 배중률이 필요할 것입니다).

#part("noninterferent_diff_si_same")
]

== 너무 강한 기밀성 정의
#id("너무 강한 기밀성 정의")

위의 비간섭성 정의에서는 두 실행에 같은 공개 입력을 넘기는데, 이 덕분에 공개 출력이 공개 입력에 의존할 수 있습니다. 이를 확인하기 위해 다음과 같이 지나치게 강한 보안 정의를 살펴봅시다.

#part("too_strong_sec_def")

이 정의는 요컨대 `f`의 공개 출력이 공개 입력에도, 비밀 입력에도 의존할 수 없으므로 상수여야 한다고 말하는데, 우리의 #t[`secure_f`][는] 그렇지 않습니다.

#part("secure_f_rejected_again")

== 비간섭성은 분할 가능성과 같다
#id("비간섭성은 분할 가능성과 같다")

그렇지만 비간섭성은 여전히 매우 강한 성질입니다. 특히 `f`가 비간섭적이라는 것은 `f`를 서로 다른 두 함수, 즉 비밀 입력을 받지 않는 공개 함수와 비밀 입력을 받는 비밀 함수로 분할할 수 있다는 것과 동치입니다.

#part("splittable")

동치의 한쪽 방향은 쉽습니다.

#part("splittable_noninterferent")

다른 쪽 방향이 더 흥미롭습니다.

#part("noninterferent_splittable")

이 분할 가능성 결과는 정적 _프로그램 분할(program partitioning)_ #link(id("secf-Bib-Zdancewic-et_al_2002"))[\[Zdancewic et al 2002\]]의 핵심 아이디어이기도 합니다. 프로그램 분할에서는 프로그램의 공개 부분이 비밀을 아예 언급하지도 않도록 프로그램을 나눕니다. 이는 변경하지 않은 프로그램을 가짜 비밀 입력으로 실행하는, 아래에서 볼 안전한 다중 실행과 대조됩니다. Imp에 대한 단순한 형태의 프로그램 분할은 #part("링크 secf-StaticIFC")[StaticIFC]의 "프로그램 분할" 절에서 형식화합니다.

== 안전한 다중 실행(SME)
#id("안전한 다중 실행(SME)")

앞의 증명은 _어떤_ 함수든 비간섭적으로 만들 수 있는 강제 메커니즘인 안전한 다중 실행(secure multi-execution, SME) #link(id("secf-Bib-Devriese-and_Piessens_2010"))[\[Devriese and Piessens 2010\]]의 핵심 아이디어도 담고 있습니다. 이를 위해 SME는 함수를 두 번 실행합니다. 한 번은 가짜 비밀을 입력으로 넘겨 공개 출력을 얻고, 다른 한 번은 진짜 비밀 입력을 써서 비밀 출력을 얻습니다.

#part("sme")

`sme`로 보호한 함수는 비간섭성을 만족함이 보장됩니다.

#part("noninterferent_sme")

게다가 `sme`에 넘긴 함수가 이미 비간섭적이라면 그 동작은 바뀌지 않습니다. 그래서 `sme`를 비간섭성에 대한 _투명한_ 강제 메커니즘이라고 부릅니다.

#part("transparent_sme")

`sme`가 _간섭적인_ 함수에 무엇을 하는지 살펴보는 것도 흥미롭습니다. 예를 들어 공개 출력이 비밀 입력에 `1`을 더한 값이었던 #t[`insecure_f`][를] 봅시다.

#part("example1_sme_insecure_f")

이제 #t[`sme` `insecure_f` `0`]의 공개 출력은 가짜 비밀 `0`에 `1`을 더한 값이므로 항상 상수 `1`입니다.

#part("constant_sme_insecure_f")

이는 안전한 동작이지만 원래 #t[`insecure_f`] 함수의 동작과는 다릅니다. 즉 보안을 위해 정확성을 어느 정도 포기하는 것입니다. 공짜 점심은 없습니다!

물론 `sme`의 공개 출력이 항상 상수가 되는 것은 아닙니다. 여전히 공개 입력을 쓰는 함수도 있기 때문입니다.

#part("another_insecure_f")

#part("연습문제 sme_another_insecure_f₂")[
#part("another_insecure_f₂")
]

#part("연습문제 sme_another_insecure_f₃")[
#part("another_insecure_f₃")
]

#part("연습문제 sme_correct_so")[
`sme`의 공개 출력은 틀릴 수 있지만, `sme`의 비밀 출력은 당연히 항상 올바릅니다.

#part("sme_correct_so")
]

안전하지 않은 함수의 공개 출력에 대해 정확성을 포기한다는 점 외에도, SME의 또 다른 단점은 공개와 비밀이라는 두 보안 수준 때문에 함수를 두 번 실행해야 한다는 것입니다. 일반적으로는 보안 수준의 개수만큼 프로그램을 실행해야 하는데, 이 수는 클 수 있습니다(예를 들어 보안 수준을 사용자의 집합으로 잡으면 지수적으로 많아집니다). 이는 비효율적입니다!

다른 정보 흐름 제어 메커니즘은 이런 단점을 극복하지만 저마다 장단점이 있습니다. 예를 들면 다음과 같습니다.

- _정보 흐름 타입 시스템_(#part("링크 secf-StaticIFC")[StaticIFC])은 실행 시간 오버헤드를 전혀 만들지 않지만, 정적 과대 근사를 쓰기 때문에 안전한 프로그램 일부를 거부합니다.
- _관계형 호어 논리_는 정적이면서도 정밀하지만, 프로그램마다 간단하지 않은 증명을 직접 작성해야 합니다.
- _동적 정보 흐름 제어_(동적 오염 추적(dynamic taint tracking)의 안전한 변형)는 일반적으로 SME보다 효율적이지만, 동적 과대 근사를 쓰기 때문에 누출을 막으려고 일부 프로그램의 동작을 불필요하게 바꿉니다. 예를 들어 안전한 프로그램 중 일부까지 강제로 종료시키기도 합니다(이는 투명하지 않습니다).

역시 공짜 점심은 없습니다!

== 상태 변환기의 비간섭성
#id("상태 변환기의 비간섭성")

위의 비간섭성 형식화는 상태를 상태로 변환하는(#t[`state→state`] 타입의) #langname() 함수에도 맞게 고칠 수 있습니다. 이때 _레이블 맵(label map)_을 이용해 각 변수에 공개 또는 비밀 레이블을 붙입니다.

#part("label")

#part("상태 변환기의 비간섭성 1")

#part("label_eqb")

변환기가 바꾸는 상태와 달리, 변수의 레이블은 고정되어 있습니다.

비간섭성의 공격자는 레이블 맵(`L`)이 공개로 간주하는(#t[`L` `x` `=` `public`]) 변수의 최종 값만 관측할 수 있고, 비밀 변수(#t[`L` `x` `=` `secret`])의 최종 값은 관측할 수 없습니다. 이를 모든 공개 변수의 값이 일치하는 _공개 동치인 상태(publicly equivalent states)_라는 개념으로 형식화합니다.

#part("pub_equiv")

#t[`pub_equiv` `L`][은] 상태에 대한 동치 관계입니다. 즉 반사적이고, 대칭적이며, 추이적입니다.

#part("pub_equiv_refl")

이 덕분에 이 비간섭성 정의는 대칭적인 형태가 됩니다. 초기 상태(즉 입력)와 최종 상태(즉 출력) 모두에 #t[`pub_equiv`][를] 쓸 수 있기 때문입니다.

#part("noninterferent_state")

형식적으로, 상태 변환기 `f`가 공개 동치인 임의의 두 초기 상태 `s₁`과 `s₂`를 언제나 공개 동치인 최종 상태 `f` `s₁`과 `f` `s₂`로 보낸다면 `f`는 _비간섭적_입니다.

직관적으로 이는 최종 상태의 공개 변수 값이 초기 상태의 공개 변수 값에만 의존할 수 있고, 비밀 변수의 초기 값에는 의존하지 않음을 보장합니다. 특히 초기 상태에서 비밀 변수의 값을 바꾸더라도(#t[`pub_equiv` `L` `s₁` `s₂`][가] 허용하는 대로), 공개 변수의 최종 값은 전혀 바뀌지 않아야 합니다(#t[`pub_equiv` `L` `s₁'` `s₂'`][가] 요구하는 대로).

첫 번째 예로, 항등 상태 변환기는 비간섭적입니다.

#part("tid")

또 다른 간단한 예로, 공개 변수 `X`에 상수 `c`를 대입하는 변환기도 비간섭적입니다.

#part("tconstX")

#part("상태 변환기의 비간섭성 2")

이 예와 이후의 예에서는 고정된 변수 레이블 지정 `LXP`를 사용합니다. 여기서 `X`는 유일한 공개 변수이고 다른 변수는 모두 비밀입니다.

#part("LXP")

`LXP` 변수 매핑에 대해 `tconstX`가 비간섭적임을 증명하기 위해, 먼저 `LXP`에 특화된 보조정리를 증명합니다.

#part("LXP_public")

#part("상태 변환기의 비간섭성 3")

이제 `tconstX`의 비간섭성 증명으로 돌아갑시다.

#part("noninterferent_tconstX")

#part("연습문제 noninterferent_tincX")[
#t[`pub_equiv`] 가설을 이용해, `X`를 1 증가시키는 변환기가 비간섭적임을 증명하세요.

#part("tincX")
]

#part("연습문제 noninterferent_tincY")[
`Y`를 1 증가시키는 변환기도 비간섭적임을 증명하세요. 공개 변수 `X`의 값에는 영향을 주지 않기 때문입니다.

#part("tincY")
]

`Y`에 있는 비밀을 공개 변수 `X`에 복사하는 변환기는 안전하지 않습니다.

#part("tYtoX")

아래 증명에서 쓸 자명한 보조정리를 하나 증명합니다.

#part("LXPX")

위 증명의 #t[`set`] 택틱은 복잡한 식에 이름을 붙일 수 있게 해 주어 증명을 더 읽기 쉽고 다루기 쉽게 만듭니다. 특정한 값을 가지고 작업해야 하는 구체적인 반례를 구성할 때 특히 유용합니다.

#part("연습문제 interferent_tXtimesYtoX")[
`X`와 `Y`를 곱해 그 결과를 `X`에 저장하는 것도 안전하지 않음을 증명하세요. `Y`가 비밀이기 때문입니다.

#part("tXtimesYtoX")
]

=== 현재 비간섭성 정의와 이전 정의의 관계
#id("현재 비간섭성 정의와 이전 정의의 관계")

우리의 #t[`noninterferent_state`] 정의는 #t[`state→state`] 함수에 대한 것입니다.

#part("현재 비간섭성 정의와 이전 정의의 관계 1")

반면 원래의 #t[`noninterferent`] 정의는 쌍에 대한 함수를 위한 것이었습니다.

#part("현재 비간섭성 정의와 이전 정의의 관계 2")

#t[`noninterferent_state`][와] 원래의 #t[`noninterferent`] 정의가 동치임을 증명할 수 있습니다. 이를 위해서는 상태를 나누고 합쳐야 합니다. 보조 보조정리도 몇 개 필요합니다.

#t[`split_state`][와] #t[`merge_state`][를] 정의하는 방식은 고차 함수로 프로그래밍하는 좋은 예이며, Logical Foundations의 #xlink(id("Maps"))[Maps] 장에 이런 예가 더 있습니다.

#t[`split_state`] 함수는 상태 `s`를 받아, #t[`L` `x`][가] 인자로 받은 레이블 `l`과 다른 변수 `x`의 값을 0으로 만듭니다. 따라서 #t[`split_state` `s` `L` `public`][은] 공개 변수는 유지하고 비밀 변수는 0으로 만듭니다. 반대로 #t[`split_state` `s` `L` `secret`][은] 비밀 변수는 유지하고 공개 변수는 0으로 만듭니다.

#part("split_state")

#t[`merge_state`] 함수는 두 상태 `ps`와 `ss`를 받아 `ps`의 공개 변수와 `ss`의 비밀 변수를 담은 새 상태를 만듭니다.

#part("merge_states")

#t[`merge_states`][와] #t[`split_state`][를] 이용하면 합쳐진 상태에 대해 동작하는 상태 변환기를 나뉜 상태에 대해 동작하는 함수로 바꿀 수 있습니다(이 함수로 원래의 #t[`noninterferent`] 정의를 인스턴스화할 것입니다).

#part("split_state_fun")

하지만 #t[`noninterferent_state`][와] 원래의 #t[`noninterferent`] 정의가 동치임을 증명하는 데 필요한 기술적인 전개는 그리 흥미롭지 않으므로, 처음 읽을 때는 `noninterferent_state_ni` 진술로 바로 건너뛰어도 됩니다.

#part("pub_equiv_split")

이제 드디어 #t[`noninterferent_state`][와] #t[`noninterferent`]의 동치 정리를 진술할 수 있습니다.

#part("noninterferent_state_ni")

== 상태 변환기를 위한 안전한 다중 실행
#id("상태 변환기를 위한 안전한 다중 실행")

위의 #t[`split_state`] 함수와 #t[`merge_states`] 함수를 이용하면 상태 변환기에 대한 SME도 정의할 수 있습니다. 아래에서는 공개 변수의 최종 값을 얻으려고 `f`를 처음 호출하기 전에 #t[`split_state`][를] 호출해 모든 비밀 변수를 0으로 만듭니다.

#part("sme_state")

이에 대한 예는 아래에서 보겠지만, 우선 `sme`에 대해 증명했던 두 정리를 #t[`sme_state`]에 대해서도 증명합니다. 먼저 비간섭성입니다.

#part("noninterferent_sme_state")

다음으로 투명성을 증명하려면 먼저 보조정리가 몇 개 더 필요합니다.

#part("pub_equiv_split_state")

구체적인 #t[`sme_state`] 예제로 넘어가기 전에, 곳곳에서 #t[`merge_states`][와] #t[`split_state`][를] 손으로 펼치지 않고도 더 높은 수준에서 추론할 수 있게 해 주는 보조정리를 몇 개 더 증명합니다.

처음 두 보조정리는 #t[`split_state` `_` `_` `public`]의 성질을 규정합니다. 즉 공개 변수는 그대로 두고 비밀 변수는 0으로 만듭니다.

#part("split_state_public_id")

다음 두 보조정리는 #t[`merge_states`][와] 공개 변수 갱신 사이의 상호 작용을 자세히 밝힙니다. 합치기는 공개 변수를 첫 번째 인자에서, 비밀 변수를 두 번째 인자에서 가져온다는 것을 떠올려 봅시다. 따라서 첫 번째 인자에서 _공개_ 변수 `x`를 갱신한 것은 합친 뒤에도 남아 있지만\...

#part("merge_states_update_pub_fst")

\... 두 번째 인자에서 공개 변수 `x`를 갱신하는 것은 아무 효과가 없습니다. 합치기가 두 번째 인자에서는 공개 변수를 결코 읽지 않기 때문입니다.

#part("merge_states_update_pub_snd")

반대로 첫 번째 인자에서 _비밀_ 변수 `x`를 갱신하는 것은 아무 효과가 없지만(합치기는 첫 번째 인자에서 비밀 변수가 아니라 공개 변수를 읽습니다)\...

#part("merge_states_update_sec_fst")

\... 두 번째 인자에서 비밀 변수 `x`를 갱신한 것은 합친 뒤에도 남아 있습니다.

#part("merge_states_update_sec_snd")

앞의 보조정리들을 조합하면, 실제로 흔히 생기는 상황인 두 실행이 _모두_ 같은 변수 `x`를 (서로 다를 수 있는 값으로) 갱신할 때 어떤 일이 일어나는지 알 수 있습니다. 공개 변수 `x`라면 합치기는 첫 번째 인자의 값을 유지하고\...

#part("merge_states_update_pub")

\... 비밀 변수 `x`라면 두 번째 인자의 값을 유지합니다.

#part("merge_states_update_sec")

마지막 보조정리는 _공개_ 변수 `x` 하나만 갱신하는(나머지는 전혀 건드리지 않는) 변환기에 #t[`sme_state`][가] 무엇을 하는지 담아냅니다. 즉 `x`에 쓰이는 값은 전체 상태 `s`가 아니라 상태의 공개 사영 #t[`split_state` `s` `L` `public`][으로]부터 계산됩니다. 이것이 바로 SME가 공개 출력이 비밀 입력에 의존하는 관계를 끊어 내는 메커니즘입니다. 위의 보조정리들을 이용하면 #t[`merge_states`][를] 펼치지 않고 오로지 재작성만으로 이를 증명할 수 있습니다.

#part("sme_state_update_pub")

다음은 #t[`sme_state`][가] 안전하지 않은 변환기의 동작을 바꿔서 안전하게 만드는 예입니다.

#part("sme_state_tYtoX")

#part("연습문제 sme_state_tXplusYtoX")[
다음 변환기에 #t[`sme_state`][를] 적용하면 항등 변환기가 됨을 보이세요. (힌트: 위 증명에서처럼 모든 것을 펼치는 대신 높은 수준의 보조정리를 쓰면 도움이 됩니다.)

#part("tXplusYtoX")
]

=== 선택 사항: `sme`와 #t[`sme_state`]의 관계
#id("선택 사항: sme와 sme_state의 관계")

`sme`와 #t[`sme_state`]의 관계를 형식적으로 밝힐 수 있지만, 이는 꽤 기술적이므로 궁금한 독자는 이 소절 끝에 있는 두 정리로 바로 건너뛰어도 됩니다.

#part("split_merge_public")

먼저 #t[`split_state_fun`][을] 이용해 `sme`와 #t[`sme_state`] 사이의 관계를 보입니다.

#part("split_sme_state_sme")

다음으로 #t[`merge_state_fun`][을] 이용해서도 `sme`와 #t[`sme_state`] 사이의 관계를 보입니다.

#part("merge_state_fun")

== 루프가 없는 Imp 프로그램의 비간섭성
#id("루프가 없는 Imp 프로그램의 비간섭성")

#part("루프가 없는 Imp 프로그램의 비간섭성 1")

#part("flip")

루프가 없는 명령 `c`는, 그 명령을 `cinterp`로 해석해 얻은 상태 변환기가 공개 동치인 상태를 공개 동치인 상태로 보낼 때 비간섭적입니다.

이 정의를 이용해 다음 명령이 비간섭적임을 증명할 수 있습니다.

#part("secure_com")

#part("연습문제 noninterferent_secure_ex₁")[
#part("secure_ex₁")
]

#part("연습문제 noninterferent_secure_ex₂")[
#part("secure_ex₂")
]

이제 안전하지 않은 명령을 몇 개 살펴봅시다.

#part("insecure_com1")

_명시적 흐름(explicit flow)_이란 위의 `X` `:=` `Y+1` 대입처럼 명령이 비밀 변수에 의존하는 식을 공개 변수에 직접 대입하는 경우를 말합니다. 명시적 흐름은 자동으로 찾아내기가 비교적 쉬우며, 이것을 발견하는 데는 단순한 오염 추적만으로도 충분합니다.

#t[`insecure_com1`][이] 안전하지 않음을 증명합니다.

#part("interferent_insecure_com1")

#part("연습문제 interferent_insecure_com_explicit")[
#part("insecure_com_explicit")
]

비간섭성은 명시적 흐름뿐만 아니라, 프로그램의 제어 흐름을 통해 비밀 정보를 누출하는 _암묵적 흐름(implicit flow)_에 의해서도 깨질 수 있습니다. 간단한 예는 다음과 같습니다.

#part("insecure_com2")

여기서 `X`에 대입하는 식 `X+1`은 공개 정보이지만, 비밀 조건 `Y` `=` `0`에 따라 분기한 뒤에 이 대입을 하므로 `Y`의 값에 관한 정보가 간접적으로 누출됩니다. 공격자는 `X`가 증가했다면 `Y`의 초기 값이 `0`이 아니었다고 추론할 수 있습니다.

#part("interferent_insecure_com2")

#part("연습문제 interferent_insecure_com_implicit")[
#part("insecure_com_implicit")
]

명시적 흐름과 암묵적 흐름은 #part("링크 secf-StaticIFC")[StaticIFC] 장에서 다시 다룹니다.

== 선택 사항: 루프가 없는 Imp 프로그램을 위한 SME
#id("선택 사항: 루프가 없는 Imp 프로그램을 위한 SME")

이런 안전하지 않은 프로그램에 #t[`sme_state`][를] 적용하면 비간섭적인 상태 변환기를 얻을 수 있습니다. 이 변환기는 프로그램을 두 번 실행하는데, 한 번은 비밀을 0으로 만든 상태에서, 다른 한 번은 원래의 입력 상태에서 실행한 뒤 두 최종 상태를 합칩니다.

#part("sme_no_while")

프로그램에 #t[`sme_no_while`][을] 적용한 결과는 프로그램이 아니라 상태 변환기입니다.

#t[`sme_state`]에 대한 비간섭성 정리와 투명성 정리를 이용해, #t[`sme_no_while`][로] 얻은 상태 변환기의 비간섭성과 투명성을 증명합니다.

#part("noninterferent_sme_no_while")

아마 더 흥미로운 것은 #t[`sme_no_while`][이] 안전하지 않은 몇몇 명령의 동작을 어떻게 바꾸는지 살펴보는 일일 것입니다.

#part("secure_com1")

위 예는 #t[`sme_no_while`][을] 적용한 효과를 정적으로 예측하기 어려우며, 그 효과가 원래 명령의 단순한 구문 변환이 아님을 보여 줍니다.

이를 보여 주는 또 다른 예입니다.

#part("insecure_com2'")

간단히 하려고 위에서는 수정한 #t[`insecure_com2'`][을] 살펴보았습니다. 그렇다면 _원래의_ #t[`insecure_com2`]에 대해 #t[`sme_no_while`][은] 어떤 효과를 낼까요?

#part("선택 사항: 루프가 없는 Imp 프로그램을 위한 SME 1")

이는 더 까다롭지만, #t[`sme_no_while`]의 효과를 하나의 프로그램으로 나타내는 일반적이고 체계적인 방법이 있습니다. _자기 합성(self-composition)_ #link(id("secf-Bib-Barthe-et_al_2004"))[\[Barthe et al 2004\]]의 아이디어를 빌려, 원래 프로그램의 두 실행을 담아내는 프로그램 하나를 구성합니다. 여기서 두 실행이란 #t[`sme_no_while`][이] 수행하는 실행, 즉 먼저 수정하지 않은 초기 상태에서의 비밀 실행과 그다음 비밀 변수를 0으로 만든 공개 실행입니다. 마지막으로 이 두 실행의 결과를 합칩니다.

#part("pX")

우리의 단순한 Imp 언어에는 #t[`pX`][와] #t[`pY`] 변수를 원래 상태로 되돌릴 방법이 없으므로, 아래 동치 보조정리는 이 변수들의 값이 달라진다는 사실을 고려해야 합니다. 이를 위해 우리의 오랜 친구 #t[`pub_equiv`][를] 다시 사용합니다.

#part("psecret")

위의 #t[`secure_com2`] 프로그램을 꽤 많이 최적화하면 마침내 #t[`sme_no_while`][이] #t[`insecure_com2`]에 무엇을 하는지 알아낼 수 있습니다.

#part("secure_com2_simple")

앞에서 말했듯이 #t[`secure_com2`][를] 구성할 때 자기 합성 #link(id("secf-Bib-Barthe-et_al_2004"))[\[Barthe et al 2004\]]의 아이디어를 사용했습니다. 자기 합성과 그보다 일반적인 개념인 _곱 프로그램(product program)_ #link(id("secf-Bib-Barthe-et_al_2011"))[\[Barthe et al 2011\]]은 그 자체로도 대체로 유용한 기법이지만(예를 들어 관계형 호어 논리로 증명하는 관계적 성질을 표준 호어 논리로 증명하는 일반 성질로 환원할 때), 여기서는 더 이상 다루지 않습니다.

== 루프가 있는 Imp 프로그램의 비간섭성
#id("루프가 있는 Imp 프로그램의 비간섭성")

루프가 있을 때는 Imp의 평가 관계(#t[`ceval`])를 이용해 비간섭성을 정의해야 합니다.

#part("noninterferent_com")

이 새 정의에 대해 #t[`secure_com`]의 비간섭성을 다시 증명합니다.

#part("noninterferent_secure_com_a_bit_harder")

루프로 넘어가기 전에, 루프가 없는 다른 간단한 프로그램 두 개에 새 #t[`noninterferent_com`] 정의를 적용해 보는 연습문제 두 개를 풀어 봅시다.

#part("연습문제 noninterferent_incX")[
#part("noninterferent_incX")
]

#part("연습문제 interferent_YtoX_com")[
#part("interferent_YtoX_com")
]

새 정의의 장점은 while 루프에 적절한 의미론을 사용하므로, while 루프가 있는 프로그램에 대해서도 의미 있는 무언가를 말해 준다는 것입니다.

#part("루프가 있는 Imp 프로그램의 비간섭성 1")

#part("루프가 있는 Imp 프로그램의 비간섭성 2")

이를 증명하기 위해 이 예에서 `X`의 최종 값이 상수 `0`이라는 사실을 이용합니다. 일반적으로 말하면, `while` 루프는 루프 조건이 거짓이 된 뒤에만 멈출 수 있습니다.

#part("while_ends_guard_false")

`subtract_slowly`의 루프 조건은 `X` `≠` `0`이므로, 루프가 멈추면 `X`는 `0`이어야 합니다.

#part("subtract_slowly_leaves_X_eq_0")

이제 다른 레이블 맵 `LZP`로 바꿔 봅시다. 이 레이블 맵에서는 `subtract_slowly`가 안전하지 않습니다. 이는 암묵적 흐름을 통한 누출의 좋은 예입니다. 루프 반복 횟수는 비밀 `X`에 의존하고, 반복할 때마다 공개 `Z`가 감소하므로, `Z`의 최종 값이 `X`의 초기 값을 누출합니다.

#part("LZP")

#part("연습문제 noninterferent_fact_in_coq_LXP")[
#part("루프가 있는 Imp 프로그램의 비간섭성 3")

#part("루프가 있는 Imp 프로그램의 비간섭성 4")

그 이유 중 하나는 변수 `X`에 값이 한 번도 대입되지 않는다는 것입니다. 이를 일반적인 형태로 한 번에 정리해 둡니다. 즉 명령은 자신이 대입하지 않는 모든 변수를 바꾸지 않고 그대로 둡니다.

#part("assigned_in")

따라서 #t[`fact_in_coq`][은] `X`를 바꾸지 않습니다. `Z`와 `Y`에만 대입하고 `X`에는 결코 대입하지 않기 때문입니다.

#part("fact_in_coq_preserves_X")
]

#part("연습문제 noninterferent_fact_in_coq_LZP")[
같은 #t[`fact_in_coq`][은] `Z`가 공개이고 `X`, `Y`가 비밀인 레이블 지정 `LZP`에서_도_ 비간섭적입니다. 하지만 그 이유는 `LXP`에서와 전혀 다릅니다. 여기서는 `Z`에 값이 대입_됩니다_(심지어 `Z` `:=` `X`는 비밀 `X`를 `Z`에 복사하기까지 합니다!). 그렇지만 그다음 루프 #t[`while` `Z` `≠` `0` `do` `...;` `Z` `:=` `Z` `-` `1` `end`][가] `Z`를 다시 `0`까지 끌어내리므로, 비밀이 무엇이었든 최종 `Z`는 `0`입니다. (이는 `subtract_slowly`가 `X`를 `0`으로 만들어 두는 것과 비슷합니다.)

#part("fact_in_coq_leaves_Z_eq_0")
]

== 루프가 있는 Imp 프로그램을 위한 SME
#id("루프가 있는 Imp 프로그램을 위한 SME")

while 루프가 있을 때는 SME의 정의도 #t[`ceval`][과] 비슷한 타입의 관계여야 합니다.

#part("sme_com")

#part("연습문제 sme_com_YtoX")[
몸풀기로, #t[`sme_com`][이] 정보를 누출하는 프로그램의 동작을 어떻게 바꾸는지 보여 주는 구체적인 계산을 살펴봅시다. SME 아래에서 `X` `:=` `Y`를 실행하면 `X`가 `0`이 됩니다. 공개 실행에서는 비밀 `Y`가 0으로 만들어지기 때문입니다.

(힌트: 더 우아하게 풀고 싶다면 `merge_states_update_pub`, `merge_state_pub_equiv`, `pub_equiv_split_state`를 이용해 마지막 #t[`merge_states`] 목표를 펼치지 않고 해결할 수 있습니다.)

#part("sme_com_YtoX")
]

#t[`sme_com`][이] 안전하다는 것을 진술하려면 비간섭성 정의를 일반화해서 #t[`ceval`]뿐만 아니라 #t[`sme_com` `L`][을] 포함한 임의의 평가 관계에 적용할 수 있게 해야 합니다.

#part("noninterferent_com_R")

#t[`sme_com`][이] 비간섭적이라는 증명은 앞에서와 같지만, 이제는 #t[`ceval`]의 결정성에 기댑니다. 결정성은 상태 변환 함수에서는 자명했지만 평가 관계에서는 자명하지 않습니다.

#part("noninterferent_com_sme")

알고 보면 비간섭적인 프로그램에 대해서는 약한 형태의 투명성만 증명할 수 있는데, 이는 비종료와 관련이 있습니다(나중에 더 다룹니다).

더 구체적으로 말하면, #t[`sme_com`] 실행이 #t[`ceval`] 실행을 함의한다는 것만 증명할 수 있습니다.

#part("somewhat_transparent_sme_com")

하지만 역방향 함의는 증명할 수 없습니다. 상태 `s`에서 시작할 때 종료하는 명령이 상태 #t[`split_state` `s` `L` `public`]에서 시작할 때도 반드시 종료하는 것은 아닌데, #t[`sme_com`][을] 증명하려면 그래야 하기 때문입니다.

#part("링크 secf-StaticIFC")[StaticIFC]의 _프로그램 분할_ 메커니즘은 바로 이 한계를 극복합니다. 프로그램 분할은 비밀을 0으로 만든 상태에서 프로그램 전체를 실행하는 대신, 비밀로 보호되는 코드를 뺀 _공개 슬라이스(public slice)_만 실행하므로, 원래 프로그램이 종료할 때는 언제나 종료합니다. 이렇게 하면 분할 실행은 모든 프로그램에 대해 비간섭성을 강제하면서도, 타입이 올바른 프로그램에 대해서는 _완전히 투명_해집니다.

그래도 while 루프가 없는 설정에서 했던 일 대부분은, SME를 포함해(완전히 투명하지는 않을 뿐) 여전히 할 수 있는 것처럼 보입니다. 그렇다면 루프와 비종료에 무슨 특별한 점이 있을까요?

네, 있습니다! 비간섭성 정의를 다시 살펴봅시다.

#part("루프가 있는 Imp 프로그램을 위한 SME 1")

이 정의는 _종료하는_ 임의의 두 실행에 대해, 초기 상태들의 공개 변수가 일치하면 최종 상태들의 공개 변수도 일치한다고 말합니다. 이를 전통적으로 _종료 비민감(termination-insensitive)_ 비간섭성(TINI)이라고 부르는데, 비종료를 공격자가 관측할 수 있는 것으로 보지 않기 때문입니다.

특히 다음 프로그램은 TINI에 대해 _안전_합니다.

#part("termination_leak")

#part("루프가 있는 Imp 프로그램을 위한 SME 2")

#part("tini_secure_termination_leak")

== 종료 민감 비간섭성
#id("종료 민감 비간섭성")

이런 비종료를 통한 누출을 허용하지 않는 더 강한 보안 정의를 내릴 수 있습니다. 이를 전통적으로 _종료 민감 비간섭성(termination-sensitive noninterference)_(TSNI)이라고 부르며, 다음과 같이 정의합니다.

#part("tsni_com_R")

먼저 TSNI를 만족하는 간단한 프로그램을 봅시다. #t[`noninterferent_com`][과] 달리, 이제는 두 번째 실행을 _직접 제시_하고 그 실행이 종료함을 보여야 한다는 점에 유의하세요(`∃` `s₂'` 부분).

#part("연습문제 tsni_incX")[
#part("tsni_incX")
]

#t[`termination_leak`][가] TSNI를 만족하지 않음을 증명할 수 있습니다.

#part("tsni_insecure_termination_leak")

#part("종료 민감 비간섭성 1")

#part("tsni_noninterferent")

함의의 역방향은 일반적으로 성립하지 않으며, #t[`termination_leak`][라는] 프로그램이 반례라는 것은 위에서 이미 증명했습니다.

#part("noninterferent_not_tsni")

함의의 역방향은 항상 종료하는 프로그램(#t[`termination_leak`][를] 제외한 위의 간단한 예 대부분이 그렇습니다)에 대해서만 성립합니다.

#part("terminating_noninterferent_tsni")

예를 들어 `subtract_slowly`는 모든 초기 상태에서 종료하므로(`X`가 `0`까지 줄어듭니다), `terminating_noninterferent_tsni`로부터 TSNI가 따라 나옵니다.

#part("subtract_slowly_terminates")

이제 TSNI를 더 흥미롭게 활용해 봅시다. 알고 보면 #t[`sme_com`][은] TSNI를 만족하는 프로그램에 대해 완전히 투명합니다.

#part("tsni_transparent_sme_com")

아쉽게도 #t[`sme_com`][은] TSNI를 _강제_하지 못하며, 현재 설정에서는 이를 고치기도 어렵습니다. 현재 설정에서 프로그램은 마지막에 결과 하나, 즉 최종 상태만 반환하는데, #t[`sme_com`]에서는 이 최종 상태가 공개 실행과 비밀 실행의 결과를 합친 것이기 때문입니다. 그 대신 SME는 흔히 대화형 입출력이 있는 설정에서 정의되는데, 이런 설정에서는 실행 도중에 공개 출력과 비밀 출력을 서로 독립적으로 수행할 수 있습니다 #link(id("secf-Bib-Devriese-and_Piessens_2010"))[\[Devriese and Piessens 2010\]]\. 그 설정에서는 SME의 한 버전이 간접 TSNI(Indirect TSNI)라는 형태의 비간섭성을 투명하게 강제한다는 것이 증명되었습니다 #link(id("secf-Bib-Ngo-et_al_2018"))[\[Ngo et al 2018\]]\.

=== 선택 사항: SME가 TSNI를 강제하지 못함을 보이는 반례
#id("선택 사항: SME가 TSNI를 강제하지 못함을 보이는 반례")

TSNI를 만족하지 않으면서, 같은 공개 동치 초기 상태 `s₁`과 `s₂`를 이용해 #t[`sme_com`][으로] 실행해도 여전히 TSNI를 만족하지 않음을 보일 수 있는 반례 명령을 만들어 봅시다.

구체적으로, 아래의 `s₁`은 명령이 종료하고, 비밀 변수 Y를 0으로 만들어도 `s₁`에 아무 영향이 없도록 고릅니다. `s₂`는 명령이 무한히 반복하도록 고르는데, 그러면 #t[`sme_com`][으로] 실행할 때도 `s₂`에서 여전히 무한히 반복하게 됩니다.

#part("counter")
]

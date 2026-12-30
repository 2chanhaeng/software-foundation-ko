// Rel: 관계의 성질: 여러 판이 함께 쓰는 본문. 판마다 이 함수를 부르는 장 파일이 있습니다:
// coq/lf/rel.typ, lean/<권>/rel.typ.
// 판이 제 것을 넣는 자리: #id("…")는 그 판의 레이블, #t[…]는 그 판이 달리 쓰는 인라인 코드,
// #part("…")는 그 판만의 블록 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *

#let rel(id, t, part) = [
= Rel: 관계의 성질
#id("Rel")

#part("Rel 1")

#part("Rel 2")

== 관계
#id("관계")

집합 #t[`X`] 위의 이항 _관계_란 #t[`X`]의 원소 두 개를 매개변수로 받는 명제들의 모임, 즉 #t[`X`]의 원소 쌍에 관한 명제입니다.

#part("relation")

#part("관계 1")

#t[`nat`] 위의 관계의 예로 "작거나 같다" 관계인 #t[`le`][가] 있습니다. 보통 `n₁` `≤` `n₂`로 씁니다.

#part("관계 2")

#part("관계 3")

== 기본 성질
#id("기본 성질")

학부 이산수학 과목을 들어 본 사람이라면 누구나 알듯이, 관계 일반에 대해서는 할 이야기가 많습니다. 관계를 (반사적, 추이적 등으로) 분류하는 방법, 특정 종류의 관계에 대해 일반적으로 증명할 수 있는 정리, 한 관계에서 다른 관계를 만들어 내는 구성법 등이 있습니다. 예를 들면\...

=== 부분 함수
#id("부분 함수")

집합 #t[`X`] 위의 관계 `R`이 _부분 함수_(partial function)라는 것은 모든 `x`에 대해 `R` `x` `y`를 만족하는 `y`가 많아야 하나라는 뜻입니다. 즉 `R` `x` `y₁`과 `R` `x` `y₂`가 함께 성립하면 `y₁` `=` `y₂`입니다.

#part("partial_function")

예를 들어 #t[`next_nat`] 관계는 부분 함수입니다.

#part("next_nat")

하지만 수에 대한 `≤` 관계는 부분 함수가 아닙니다. (모순을 이끌어 내기 위해 `≤`가 부분 함수라고 가정해 봅시다. 그러면 `0` `≤` `0`이고 `0` `≤` `1`이므로 `0` `=` `1`이 됩니다. 이는 말이 안 되므로 우리의 가정은 모순입니다.)

#part("le_not_a_partial_function")

#part("연습문제 total_relation_not_partial_function")[
#link(id("IndProp"))[IndProp]\(의 연습문제)에서 정의한 #t[`total_relation`][이] 부분 함수가 아님을 보이세요.

이 파일만 따로 채점할 수 있도록 여러분의 #link(id("IndProp"))[IndProp]에 있는 #t[`total_relation`]의 정의를 여기에 복사해 넣으세요.

#part("total_relation")
]

#part("연습문제 empty_relation_partial_function")[
#link(id("IndProp"))[IndProp]\(의 연습문제)에서 정의한 #t[`empty_relation`][이] 부분 함수임을 보이세요.

이 파일만 따로 채점할 수 있도록 여러분의 #link(id("IndProp"))[IndProp]에 있는 #t[`empty_relation`]의 정의를 여기에 복사해 넣으세요.

#part("empty_relation")
]

=== 반사적 관계
#id("반사적 관계")

집합 #t[`X`] 위의 _반사적_ 관계란 #t[`X`]의 모든 원소가 자기 자신과 관계를 맺는 관계입니다.

#part("reflexive")

=== 추이적 관계
#id("추이적 관계")

`R` `a` `b`와 `R` `b` `c`가 성립할 때마다 `R` `a` `c`도 성립하면 관계 `R`은 _추이적_이라고 합니다.

#part("transitive")

#part("연습문제 le_trans_hard_way")[
`le_trans`를 쓰지 않고 귀납법으로 `lt_trans`를 좀 더 수고스럽게 증명할 수도 있습니다. 그렇게 해 보세요.

#part("lt_trans'")
]

#part("연습문제 lt_trans''")[
같은 것을 이번에는 `o`에 대한 귀납법으로 다시 증명하세요.

#part("lt_trans''")
]

한편 #t[`le`]의 추이성을 이용하면 나중에 (예를 들어 아래의 반대칭성 증명에서) 쓸모 있을 몇 가지 사실을 증명할 수 있습니다\...

#part("le_Sn_le")

#part("연습문제 le_S_n")[
#part("le_S_n")
]

#part("연습문제 le_Sn_n_inf")[
다음 정리의 비형식적 증명을 제시하세요.

#part("추이적 관계 1")

이 정리의 형식적 증명은 아래에 선택 연습문제로 나와 있지만, 형식적 증명을 먼저 하지 말고 비형식적 증명부터 써 보세요.

증명:

#part("추이적 관계 2")
]

#part("연습문제 le_Sn_n")[
#part("le_Sn_n")
]

#part("추이적 관계 3")

=== 대칭적 관계와 반대칭적 관계
#id("대칭적 관계와 반대칭적 관계")

`R` `a` `b`가 `R` `b` `a`를 함의하면 관계 `R`은 _대칭적_이라고 합니다.

#part("symmetric")

#part("연습문제 le_not_symmetric")[
#part("le_not_symmetric")
]

`R` `a` `b`와 `R` `b` `a`가 함께 `a` `=` `b`를 함의하면, 다시 말해 `R` 안의 "순환"이 자명한 것뿐이면 관계 `R`은 _반대칭적_이라고 합니다.

#part("antisymmetric")

#part("연습문제 le_antisymmetric")[
#part("le_antisymmetric")
]

#part("연습문제 le_step")[
#part("le_step")
]

=== 동치 관계
#id("동치 관계")

반사적이고 대칭적이며 추이적인 관계를 _동치 관계_라고 합니다.

#part("equivalence")

=== 부분 순서와 원순서
#id("부분 순서와 원순서")

#part("부분 순서와 원순서 1")

#part("order")

원순서(preorder)는 부분 순서와 거의 같지만 반대칭적일 필요는 없습니다.

#part("preorder")

== 반사 추이 폐포
#id("반사 추이 폐포")

#part("반사 추이 폐포 1")

#part("clos_refl_trans")

예를 들어 #t[`next_nat`] 관계의 반사 추이 폐포는 #t[`le`] 관계와 일치합니다.

#part("next_nat_closure_is_le")

위의 반사 추이 폐포 정의는 자연스럽습니다. `R`의 반사 추이 폐포가 `R`을 포함하면서 반사성 규칙과 추이성 규칙에 대해 닫혀 있는 가장 작은 관계라는 것을 명시적으로 말해 주기 때문입니다. 하지만 이 정의는 증명을 할 때 그다지 편리하지 않습니다. #t[`rt_trans`] 규칙의 "비결정성" 때문에 귀납법이 까다로워지는 경우가 있기 때문입니다. 다음은 더 쓸모 있는 정의입니다.

#part("clos_refl_trans_1n")

반사 추이 폐포의 새 정의는 #t[`rt_step`] 규칙과 #t[`rt_trans`] 규칙을 하나의 단계 규칙으로 "묶어" 놓았습니다. 이 단계의 왼쪽 전제는 `R`을 한 번 쓰는 것이어서, 훨씬 단순한 귀납 원리가 나옵니다.

더 나아가기 전에, 두 정의가 정말로 같은 관계를 정의하는지 확인해야 합니다\...

먼저 #t[`clos_refl_trans_1n`][이] "빠진" 두 #t[`clos_refl_trans`] 생성자의 동작을 흉내 낸다는 것을 보이는 보조정리 두 개를 증명합니다.

#part("rsc_R")

#part("연습문제 rsc_trans")[
#part("rsc_trans")
]

그런 다음 이 사실들을 이용해 반사 추이 폐포의 두 정의가 정말로 같은 관계를 정의한다는 것을 증명합니다.

#part("연습문제 rtc_rsc_coincide")[
#part("rtc_rsc_coincide")
]

#part("반사 추이 폐포 2")
]

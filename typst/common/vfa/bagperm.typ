// BagPerm: 백을 이용한 삽입 정렬: 여러 판이 함께 쓰는 본문. 판마다 이 함수를 부르는 장 파일이 있습니다:
// coq/vfa/bagperm.typ, lean/<권>/bagperm.typ.
// 판이 제 것을 넣는 자리: #id("…")는 그 판의 레이블, #t[…]는 그 판이 달리 쓰는 인라인 코드,
// #part("…")는 그 판만의 블록 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *

#let bagperm(id, t, part) = [
= BagPerm: 백을 이용한 삽입 정렬
#id("BagPerm")

#part("BagPerm 1")

#part("BagPerm 2")

#part("BagPerm 3")

#part("bag")

가능한 모든 원소에 대해 두 백이 그 원소를 같은 개수만큼 가지고 있으면, 두 백이 _동치_라고 하겠습니다.

#part("bag_eqv")

#part("연습문제 bag_eqv_properties")[
#part("bag_eqv_refl")

다음의 작은 보조정리는 몇 군데에서 요긴하게 쓰입니다.

#part("bag_eqv_cons")
]

== 정확성
#id("정확성")

정렬 알고리즘은 원소들을 재배열해서 전순서로 정렬된 리스트를 만들어야 합니다. 하지만 이것을 다르게 표현해 봅시다. 알고리즘은 _값들의 다중집합이 원래와 같은_ 리스트를 만들어야 하고, 이 리스트는 전순서로 정렬되어 있어야 합니다.

#part("is_a_sorting_algorithm'")

#part("연습문제 insert_bag")[
#part("정확성 1")

#part("insert_bag")
]

#part("연습문제 sort_bag")[
이제 sort가 백의 내용을 보존한다는 것을 증명하세요.

#part("sort_bag")
]

이제 모든 것을 하나로 묶습니다.

#part("insertion_sort_correct")

#part("연습문제 permutations_vs_multiset")[
`insert_perm,` `sort_perm`에 대한 여러분의 증명과 `insert_bag,` `sort_bag`에 대한 증명을 비교해 보세요. 어느 쪽 증명이 더 간단한가요?

- 순열 쪽이 더 쉽다,
- 다중집합 쪽이 더 쉽다
- 거의 비슷하다.

"난이도"와 상관없이, 어느 쪽이 더 마음에 드나요 / 어느 쪽이 생각하기 더 쉬운가요?

- 순열 또는
- 다중집합

각 목록에서 상자 하나에 X 표시를 하세요.

#part("manual_grade_for_permutations_vs_multiset")
]

== 순열과 다중집합
#id("순열과 다중집합")

삽입 정렬의 두 명세는 동치입니다. 그 이유 중 하나는 순열과 다중집합이 서로 밀접하게 관련되어 있다는 것입니다. 우리가 증명할 것은 다음과 같습니다.

#t[`Permutation` `al` `bl` `↔` `bag_eqv` `al` `bl.`]

#part("연습문제 perm_bag")[
정방향은 #t[`Permutation`]의 증거에 대한 귀납법으로 어렵지 않게 증명할 수 있습니다.

#part("perm_bag")
]

반대 방향인 #t[`bag_eqv` `al` `bl` `→` `Permutation` `al` `bl`][은] 의외로 어렵습니다. 여기서 쓰는 증명 방법은 Zhong Sheng Hu가 고안한 것입니다. 처음 세 보조정리는 네 번째 보조정리를 증명하는 데 쓰입니다.

#part("연습문제 bag_nil_inv")[
#part("bag_nil_inv")
]

#part("연습문제 bag_cons_inv")[
#part("bag_cons_inv")
]

#part("연습문제 count_insert_other")[
#part("count_insert_other")
]

#part("연습문제 bag_perm")[
#part("bag_perm")
]

== 주요 정리: 다중집합과 순열의 동치
#id("주요 정리: 다중집합과 순열의 동치")

#part("bag_eqv_iff_perm")

따라서 정렬 알고리즘을 증명할 때 순열 방식을 쓰든 다중집합 방식을 쓰든 상관없습니다.

#part("sort_specifications_equivalent")
]

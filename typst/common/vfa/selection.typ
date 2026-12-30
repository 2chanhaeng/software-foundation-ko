// Selection: 선택 정렬: 여러 판이 함께 쓰는 본문. 판마다 이 함수를 부르는 장 파일이 있습니다:
// coq/vfa/selection.typ, lean/<권>/selection.typ.
// 판이 제 것을 넣는 자리: #id("…")는 그 판의 레이블, #t[…]는 그 판이 달리 쓰는 인라인 코드,
// #part("…")는 그 판만의 블록 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *

#let selection(id, t, part) = [
= Selection: 선택 정렬
#id("Selection")

선택 정렬이 기억나지 않거나 오랫동안 보지 못했다면 위키백과나 아무 표준 교재나 찾아 보세요. 몇 가지 추천 자료가 #link(id("Sort"))[Sort]에 있습니다.

#part("Selection 1")

효율에 관해 몇 가지 짚어 둘 점이 있습니다.

- 선택 정렬은 삽입 정렬처럼 이차 시간에 실행됩니다. 하지만 선택 정렬은 보통 삽입 정렬보다 비교를 훨씬 많이 하므로, 작은 입력을 정렬할 때는 대개 삽입 정렬이 더 낫습니다. 원소를 맞바꾸는 비용이 비교하는 비용보다 엄청나게 크다면 선택 정렬이 삽입 정렬을 이길 수도 있지만, 함수형 리스트에는 해당하지 않는 이야기입니다.
- 정말로 절대 쓰지 말아야 할 것은 버블 정렬입니다. "버블 정렬은 잘못된 선택일 겁니다." 이건 누구나 알아야 합니다! 이에 대한 결정적인 발언은 이 영상에서 확인하세요: #link("https://www.youtube.com/watch?v=k4RRi_ntQc8&t=34")

== 선택 정렬 프로그램
#id("선택 정렬 프로그램")

#part("선택 정렬 프로그램 1")

#part("select")

선택 정렬은 가장 작은 원소를 거듭 뽑아내어 그 결과들로 리스트를 만들어야 합니다. 그런데 다음과 같이 정의하려고 하면 실패합니다.

#part("선택 정렬 프로그램 2")

#part("선택 정렬 프로그램 3")

이 문제를 고치는 방법은 여러 가지입니다. 그중 한 가지 프로그래밍 패턴은 _연료(fuel)_를 주는 것입니다. 연료란 재귀의 양을 제한하는 것 말고는 알고리즘에서 아무 쓸모가 없는 추가 인자입니다. 아래에서는 인자 `n`이 연료입니다. 이 값이 `0`에 이르면 재귀가 종료합니다.

#part("selsort")

연료가 바닥나면 잘못된 결과가 나옵니다.

#part("out_of_fuel")

하지만 연료가 남는 것은 문제가 되지 않습니다.

#part("extra_fuel")

꼭 필요한 연료의 양은 입력 리스트의 길이입니다. 그래서 #t[`selection_sort`][를] 다음과 같이 정의합니다.

#part("selection_sort")

== 정확성 증명
#id("정확성 증명")

먼저 #link(id("Sort"))[Sort]에 나온 올바른 정렬 알고리즘의 명세를 다시 적습니다. 정렬 알고리즘은 원소들을 재배열하여 전순서로 정렬된 리스트로 만들어야 합니다.

#part("sorted")

다음 연습문제들에서는 선택 정렬이 올바른 정렬 알고리즘임을 증명합니다. 증명한 보조정리들을 기록해 두면 나중에 그것들을 쓸 곳을 찾아내는 데 도움이 될 것입니다.

_Software Foundations_를 어떤 경로로 공부해 왔느냐에 따라 쌍을 다뤄 본 지 꽤 되었을 수도 있습니다. 쌍을 구성 요소로 분해할 때 #t[`destruct`][를] 어떻게 쓰는지 간단히 상기해 봅시다. 뒤따르는 증명 중 상당수에서 비슷한 기법이 필요할 것입니다.

#part("pairs_example")

#part("연습문제 select_perm")[
#part("정확성 증명 1")

#part("select_perm")
]

#part("연습문제 select_rest_length")[
`select`가 올바른 길이의 리스트를 반환함을 증명하세요. `select_perm`을 활용하면 귀납법 없이도 증명할 수 있습니다.

#part("select_rest_length")
]

#part("연습문제 selsort_perm")[
연료를 충분히 주면 `selsort`가 순열을 만들어 냄을 증명하세요. `n`에 대한 귀납법으로 진행하세요.

#part("selsort_perm")
]

#part("연습문제 selection_sort_perm")[
#t[`selection_sort`][가] 순열을 만들어 냄을 증명하세요.

#part("selection_sort_perm")
]

#part("연습문제 select_fst_leq")[
`select` `x` `_`의 첫 번째 성분이 `x`보다 크지 않음을 증명하세요. `al`에 대한 귀납법으로 진행하세요.

#part("select_fst_leq")
]

수와 리스트를 비교한다는 개념을 나타내기 위해 새로운 표기법을 도입합니다.

#part("le_all")

#part("연습문제 le_all__le_one")[
#part("정확성 증명 2")

#part("le_all__le_one")
]

#part("연습문제 select_smallest")[
`select` `_` `_`의 첫 번째 성분이 두 번째 성분의 어떤 원소보다도 크지 않음을 증명하세요. `al`에 대한 귀납법으로 진행하세요.

#part("select_smallest")
]

#part("연습문제 select_in")[
`select`가 반환하는 원소는 반드시 입력의 원소 중 하나임을 증명하세요. `al`에 대한 귀납법으로 진행하세요.

#part("select_in")
]

#part("연습문제 cons_of_small_maintains_sort")[
선택 정렬로 정렬된 리스트의 맨 앞에 원소를 하나 덧붙여도, 그 원소가 충분히 작고 연료가 충분히 주어지기만 하면 정렬된 상태가 유지됨을 증명하세요. 귀납법은 필요하지 않습니다.

#part("cons_of_small_maintains_sort")
]

#part("연습문제 selsort_sorted")[
연료를 충분히 주면 `selsort`가 정렬된 리스트를 만들어 냄을 증명하세요. `n`에 대한 귀납법으로 진행하세요. 이 증명에서는 앞에서 증명한 보조정리 몇 개를 활용하게 됩니다.

#part("selsort_sorted")
]

#part("연습문제 selection_sort_sorted")[
#t[`selection_sort`][가] 정렬된 리스트를 만들어 냄을 증명하세요.

#part("selection_sort_sorted")
]

#part("연습문제 selection_sort_is_correct")[
정확성 증명을 마무리하세요!

#part("selection_sort_is_correct")
]

== 구조적 재귀가 아닌 재귀 함수
#id("구조적 재귀가 아닌 재귀 함수")

#part("구조적 재귀가 아닌 재귀 함수 1")

#part("구조적 재귀가 아닌 재귀 함수 2")

#part("구조적 재귀가 아닌 재귀 함수 3")

#part("구조적 재귀가 아닌 재귀 함수 4")

#part("selsort'")

#part("구조적 재귀가 아닌 재귀 함수 5")

#part("구조적 재귀가 아닌 재귀 함수 6")

#part("구조적 재귀가 아닌 재귀 함수 7")

#part("selsort'_example")

#part("구조적 재귀가 아닌 재귀 함수 8")

#part("구조적 재귀가 아닌 재귀 함수 9")

#part("구조적 재귀가 아닌 재귀 함수 10")

#part("구조적 재귀가 아닌 재귀 함수 11")

#part("연습문제 selsort'_perm")[
#part("구조적 재귀가 아닌 재귀 함수 12")

#part("selsort'_perm")
]

#part("연습문제 cons_of_small_maintains_sort'")[
#part("구조적 재귀가 아닌 재귀 함수 13")

#part("cons_of_small_maintains_sort'")
]

#part("연습문제 selsort'_sorted")[
#part("구조적 재귀가 아닌 재귀 함수 14")

#part("selsort'_sorted")
]

#part("연습문제 selsort'_is_correct")[
정확성 증명을 마무리하세요!

#part("selsort'_is_correct")
]

== 다중집합을 이용한 선택 정렬 (선택 사항)
#id("다중집합을 이용한 선택 정렬 (선택 사항)")

이 절은 #link(id("Multiset"))[Multiset]에 의존합니다.

#part("다중집합을 이용한 선택 정렬 (선택 사항) 1")

순열 대신 다중집합을 써서 #t[`selection_sort`]의 정확성을 증명해 봅시다. 이 연습문제들과 그 증명은 William Ma가 기여했습니다.

#part("연습문제 select_contents")[
#part("select_contents")
]

#part("연습문제 selection_sort_contents")[
#part("selection_sort_contents")
]

#part("연습문제 sorted_iff_sorted")[
#part("sorted_iff_sorted")
]

#part("연습문제 selection_sort_correct'")[
#part("selection_sort_correct'")
]

#part("다중집합을 이용한 선택 정렬 (선택 사항) 2")
]

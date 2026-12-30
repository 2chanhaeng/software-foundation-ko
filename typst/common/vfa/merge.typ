// Merge: 병합 정렬과 그 명세 및 정확성 증명: 여러 판이 함께 쓰는 본문. 판마다 이 함수를 부르는 장 파일이 있습니다:
// coq/vfa/merge.typ, lean/<권>/merge.typ.
// 판이 제 것을 넣는 자리: #id("…")는 그 판의 레이블, #t[…]는 그 판이 달리 쓰는 인라인 코드,
// #part("…")는 그 판만의 블록 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *

#let merge(id, t, part) = [
= Merge: 병합 정렬과 그 명세 및 정확성 증명
#id("Merge")

#part("Merge 1")

병합 정렬은 잘 알려진 정렬 알고리즘으로, 보통은 배열에 대한 명령형 알고리즘으로 소개되며, 최악의 경우 실행 시간이 O(n log n)이고 O(n)의 보조 공간이 필요합니다.

기본 아이디어는 간단합니다. 정렬할 데이터를 두 절반으로 나누고, 각각을 재귀적으로 정렬한 다음, 각 절반에서 나온 (정렬된) 결과를 하나로 병합합니다.

#part("Merge 2")

(늘 그렇듯이 병합 정렬이 낯설다면 Wikipedia나 여러분이 좋아하는 알고리즘 교재를 찾아보세요.)

리스트에 대한 병합 정렬도 본질적으로 같은 방식으로 동작합니다. 원래 리스트를 두 절반으로 쪼개고, 각 부분 리스트를 재귀적으로 정렬한 다음, 두 부분 리스트를 다시 하나로 병합합니다. 명령형 알고리즘과 비교했을 때 유일한 차이는 리스트를 쪼개는 데 O(1)이 아니라 O(n) 시간이 걸린다는 점입니다. 하지만 병합 단계에서 이미 어차피 O(n)이 걸리므로 점근적 비용에는 영향을 주지 않습니다.

== split과 그 성질
#id("split과 그 성질")

#part("split과 그 성질 1")

#part("split")

참고: 리스트에 담긴 값의 타입은 쪼개는 과정과 아무 관련이 없으므로, 일반성을 위해 이 함수를 다형적으로 만들었습니다.

이 함수는 정의하기는 쉽지만 다루기는 조금 까다로울 수 있습니다. 누가 봐도 참인 다음 보조정리를 증명해 봅시다.

#part("split_len_first_try")

여기서 문제는 리스트에 대한 표준 귀납 원리가, 증명하려는 성질이 어떤 리스트의 꼬리에 대해 성립하면 그 비어 있지 않은 리스트에 대해서도 성립함을 보이라고 요구한다는 점입니다. 우리가 원하는 것은 "두 걸음" 귀납 원리로, 그 대신 증명하려는 성질이 길이가 2 이상인 리스트의 꼬리의 꼬리에 대해 성립하면 그 리스트에 대해서도 성립함을 보이라고 요구하는 원리입니다. 형식적으로 쓰면 다음과 같습니다.

#part("list_ind2_principle")

#part("split과 그 성질 2")

#part("split_len'")

아직 #t[`list_ind2_principle`][을] 증명해야 합니다. 방법은 여러 가지가 있지만, 한 가지 직접적인 방법은 다음과 같이 명시적인 증명 항을 작성하는 것입니다.

#part("list_ind2")

#part("split과 그 성질 3")

이 귀납 원리를 손에 넣었으니 마침내 아무 조건 없이 `split_len`을 증명할 수 있습니다.

#part("split_len")

#part("연습문제 split_perm")[
다음은 나중에 유용하게 쓰일 `split`에 관한 또 다른 사실입니다.

#part("split_perm")
]

== merge 정의하기
#id("merge 정의하기")

다음으로 정렬된 (자연수) 리스트 두 개를 받아 정렬된 결과를 반환하는 `merge` 함수가 필요합니다. 작성하기 쉬워 보입니다.

#part("merge")

#part("merge 정의하기 1")

#part("merge 정의하기 2")

#part("merge 정의하기 3")

#part("merge 정의하기 4")

#part("merge 정의하기 5")

#part("merge 정의하기 6")

#part("merge 정의하기 7")

#part("merge 정의하기 8")

#part("merge 정의하기 9")

#part("merge 정의하기 10")

#part("merge 정의하기 11")

#part("merge 정의하기 12")

#part("merge 정의하기 13")

#part("merge2")

교훈:

#part("merge 정의하기 14")

#part("merge 정의하기 15")

`merge`의 다른 성질들을 진술하고 증명하는 일은 나중으로 미룹니다.

== mergesort 정의하기
#id("mergesort 정의하기")

마지막으로 병합 정렬의 주 함수 자체를 정의해야 합니다. 이번에도 다음과 같이 간단한 코드를 작성할 수 있기를 기대해 볼 수 있습니다.

#part("mergesort")

#part("mergesort 정의하기 1")

#part("mergesort 정의하기 2")

#part("mergesort 정의하기 3")

#part("mergesort 정의하기 4")

#part("mergesort 정의하기 5")

#part("mergesort 정의하기 6")

#part("mergesort 정의하기 7")

#part("mergesort 정의하기 8")

#part("mergesort 정의하기 9")

#part("mergesort 정의하기 10")

#part("mergesort 정의하기 11")

#part("mergesort 정의하기 12")

\==>

#part("mergesort 정의하기 13")

#part("mergesort 정의하기 14")

#part("mergesort 정의하기 15")

#part("mergesort 정의하기 16")

\==>

#part("mergesort 정의하기 17")

== 정확성: 정렬됨
#id("정확성: 정렬됨")

삽입 정렬 때와 마찬가지로, 우리의 목표는 병합 정렬이 원래 리스트의 순열인 정렬된 리스트를 만들어 낸다는 것, 즉 다음을 증명하는 것입니다.

#part("정확성: 정렬됨 1")

먼저 `mergesort`가 정렬된 리스트를 만들어 낸다는 것부터 보이겠습니다. 핵심 보조정리는 정렬된 두 리스트를 `merge`하면 정렬된 리스트가 나온다는 것입니다. 아마도 하위 보조정리를 먼저 떼어 내는 것이 가장 쉬울 것입니다.

#part("연습문제 sorted_merge1")[
#part("sorted_merge1")
]

#part("연습문제 sorted_merge")[
#part("sorted_merge")
]

#part("연습문제 mergesort_sorts")[
#part("mergesort_sorts")
]

== 정확성: 순열
#id("정확성: 순열")

마지막으로 `mergesort`가 입력의 순열을 반환한다는 것을 보여야 합니다.

늘 그렇듯이 핵심 보조정리는 `merge`에 관한 것입니다.

덧붙여, 더 쉬울 것 같다면 #link(id("Multiset"))[Multiset]이나 #link(id("BagPerm"))[BagPerm]에서 제시한, 순열을 다중집합으로 특징짓는 다른 방식을 가져와 #t[`Permutation`] 대신 사용해도 좋습니다. (더 쉬울지는 저도 잘 모르겠습니다!)

#part("연습문제 merge_perm")[
#part("merge_perm")
]

#part("연습문제 mergesort_perm")[
#part("mergesort_perm")
]

모두 합치면 다음과 같습니다.

#part("mergesort_correct")
]

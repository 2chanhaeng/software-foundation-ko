// Multiset: 다중집합으로 검증하는 삽입 정렬: 여러 판이 함께 쓰는 본문. 판마다 이 함수를 부르는 장 파일이 있습니다:
// coq/vfa/multiset.typ, lean/<권>/multiset.typ.
// 판이 제 것을 넣는 자리: #id("…")는 그 판의 레이블, #t[…]는 그 판이 달리 쓰는 인라인 코드,
// #part("…")는 그 판만의 블록 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *

#let multiset(id, t, part) = [
= Multiset: 다중집합으로 검증하는 삽입 정렬
#id("Multiset")

#link(id("Sort"))[Sort] 장에서 세운 #t[`sorted`]의 명세는 부분적으로 순열에 기반을 두었습니다. 순열 덕분에 정렬이 리스트의 원소를 재배열할 뿐 원소를 더하거나 빼지는 않는다는 생각을 표현할 수 있었습니다.

같은 생각을 표현하는 또 다른 방법은 다중집합(multiset), 다른 이름으로 백(bag)을 쓰는 것입니다. _집합_은 원소의 순서가 상관없고 중복된 원소가 허용되지 않는 리스트와 비슷합니다. 즉, 어떤 원소는 집합 _안에_ 있거나 없거나 둘 중 하나이며, 집합 안에 여러 번 있을 수는 없습니다. _다중집합_은 이 제약을 완화해서, 한 원소가 다중집합 안에 여러 번 있을 수 있습니다. 원소가 다중집합 안에 나타나는 횟수를 그 원소의 _중복도(multiplicity)_라고 합니다.

예를 들면 다음과 같습니다.

- `{1,` `2}`는 집합이며, 집합 `{2,` `1}`과 같습니다.
- #t[`[1;` `1;` `2]`][는] 리스트이며, 리스트 #t[`[2;` `1;` `1]`][과] 다릅니다.
- `{1,` `1,` `2}`는 다중집합이며, 다중집합 `{2,` `1,` `1}`과 같습니다.

이 장에서는 다중집합을 사용해 정렬됨을 명세하는 방법을 살펴봅니다.

== 다중집합
#id("다중집합")

다중집합은 함수로 표현하겠습니다. `m`이 다중집합이면 `m` `n`은 `m`에서 `n`의 중복도입니다. 우리가 정렬하는 것은 자연수 리스트이므로 다중집합의 타입은 #t[`nat`] `→` #t[`nat`][이] 됩니다. 입력은 값이고 출력은 그 값의 중복도입니다. #t[`nat`]의 이 두 가지 쓰임을 헷갈리지 않도록 동의어 #t[`value`][를] 도입하겠습니다.

#part("value")

`empty` 다중집합은 모든 값에 대해 중복도가 `0`입니다.

#part("empty")

다중집합 `singleton` `v`는 `v`만을, 정확히 한 번 포함합니다.

#part("singleton")

두 다중집합의 합집합은 두 다중집합의 _점별(pointwise)_ 합입니다.

#part("union")

#part("연습문제 union_assoc")[
다중집합 합집합이 결합적임을 증명하세요.

#part("다중집합 1")

#part("union_assoc")
]

#part("연습문제 union_comm")[
다중집합 합집합이 교환적임을 증명하세요.

#part("union_comm")
]

#part("연습문제 union_swap")[
중첩된 합집합 안의 다중집합들을 서로 맞바꿀 수 있음을 증명하세요. 앞의 두 보조정리를 사용하면 #t[`extensionality`][가] 필요 없습니다.

#part("union_swap")
]

참고로 이것은 다중집합의 효율적인 구현이 아닙니다. 높은 성능이 요구되는 프로그램에는 쓰고 싶지 않을 것입니다. 하지만 우리는 다중집합을 프로그램이 아니라 명세에 사용하고 있습니다. 큰 다중집합을 만들 생각은 없고, 삽입 정렬 같은 알고리즘을 검증하는 데 쓸 뿐입니다. 따라서 이런 비효율은 문제가 되지 않습니다.

== 정렬의 명세
#id("정렬의 명세")

정렬 알고리즘은 원소들을 재배열해서 전순서로 정렬된 리스트를 만들어야 합니다. 다중집합을 사용하면 이를 다음과 같이 바꿔 말할 수 있습니다. 알고리즘은 _값들의 다중집합이 같은_ 리스트를 만들어야 하고, 이 리스트는 전순서로 정렬되어 있어야 합니다. 이 생각을 형식화해 봅시다.

리스트의 _내용물(contents)_은 순서라는 개념 없이 본 그 리스트의 원소들입니다. `contents` 함수는 리스트의 내용물을 다중집합으로 추출합니다.

#part("contents")

#link(id("Sort"))[Sort] 장의 삽입 정렬 프로그램 `sort`는 리스트의 내용물을 보존합니다. 다음은 그 예입니다.

#part("sort_pi_same_contents")

정렬 알고리즘은 내용물을 보존하면서 리스트를 전순서로 정렬해야 합니다.

#part("is_a_sorting_algorithm'")

이 정의는 #link(id("Sort"))[Sort] 장의 #t[`is_a_sorting_algorithm`][과] 비슷하지만, 이제는 #t[`Permutation`] 대신 `contents`를 사용한다는 점이 다릅니다.

== 삽입 정렬의 검증
#id("삽입 정렬의 검증")

이어지는 연습문제들을 따라가면 다중집합을 사용해 삽입 정렬을 검증하게 됩니다.

#part("연습문제 insert_contents")[
삽입 정렬의 `insert` 함수가 만드는 내용물이, 삽입할 원소를 그냥 리스트 맨 앞에 붙였을 때의 내용물과 같음을 증명하세요.

#part("삽입 정렬의 검증 1")

#part("insert_contents")
]

#part("연습문제 sort_contents")[
삽입 정렬이 내용물을 보존함을 증명하세요. 귀납법으로 진행하고, `insert_contents`를 활용하세요.

#part("sort_contents")
]

#part("연습문제 insertion_sort_correct")[
정확성 증명을 마무리하세요!

#part("insertion_sort_correct")
]

#part("연습문제 permutations_vs_multiset")[
`insert_perm,` `sort_perm`에 대한 여러분의 증명과 `insert_contents,` `sort_contents`에 대한 증명을 비교해 보세요. 어느 쪽 증명이 더 간단한가요?

- 순열 쪽이 더 쉽다
- 다중집합 쪽이 더 쉽다
- 비슷하다

"난이도"와 상관없이, 어느 쪽이 더 마음에 들거나 생각하기 쉬운가요?

- 순열
- 다중집합

각 목록에서 상자 하나에 X 표시를 하세요.

#part("manual_grade_for_permutations_vs_multiset")
]

== 순열 명세와 다중집합 명세의 동치
#id("순열 명세와 다중집합 명세의 동치")

지금까지 정렬의 명세를 두 가지 세웠습니다. 하나는 순열에 기반한 것(#t[`is_a_sorting_algorithm`])이고, 다른 하나는 다중집합에 기반한 것(#t[`is_a_sorting_algorithm'`])입니다. 사실 이 두 명세는 동치이며, 이것이 이 장의 마지막 정리가 됩니다.

이 동치가 성립하는 이유 중 하나는 순열과 다중집합이 밀접하게 관련되어 있기 때문입니다. 먼저 다음을 증명하겠습니다.

#part("순열 명세와 다중집합 명세의 동치 1")

정방향은 비교적 쉽지만, 역방향은 놀라울 만큼 어렵습니다.

=== 정방향
#id("정방향")

#part("연습문제 perm_contents")[
정방향이 더 쉬운 쪽입니다. #t[`Permutation` `al` `bl`]의 증거에 대한 귀납법으로 진행하세요.

#part("perm_contents")
]

=== 역방향 (고급)
#id("역방향 (고급)")

역방향은 놀라울 만큼 어렵습니다. 이 증명 방식은 Zhong Sheng Hu가 고안했습니다. 처음 세 보조정리는 네 번째 보조정리를 증명하는 데 쓰입니다. `union`, `singleton`, `empty`의 정의에 접근하려면 명시적으로 펼쳐야 한다는 점을 잊지 마세요.

#part("연습문제 contents_nil_inv")[
#part("contents_nil_inv")
]

#part("연습문제 contents_cons_inv")[
#part("contents_cons_inv")
]

#part("연습문제 contents_insert_other")[
#part("contents_insert_other")
]

#part("연습문제 contents_perm")[
#part("contents_perm")
]

=== 주 정리
#id("주 정리")

두 방향을 모두 증명했으니, 이제 다중집합과 순열 사이의 대응 관계를 확립할 수 있습니다.

#part("연습문제 same_contents_iff_perm")[
`contents_perm`(아직 증명하지 못했더라도 괜찮습니다)과 `perm_contents`를 사용해 다음 정리를 빠르게 증명하세요.

#part("same_contents_iff_perm")
]

따라서 두 명세는 동치입니다.

#part("연습문제 sort_specifications_equivalent")[
#part("sort_specifications_equivalent")
]

즉, 정렬 알고리즘을 검증할 때 순열과 다중집합 중 더 편리한 쪽을 골라 사용할 수 있습니다.

#part("주 정리 1")
]

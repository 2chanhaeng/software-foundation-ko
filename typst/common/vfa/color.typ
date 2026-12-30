// Color: 그래프 색칠: 여러 판이 함께 쓰는 본문. 판마다 이 함수를 부르는 장 파일이 있습니다:
// coq/vfa/color.typ, lean/<권>/color.typ.
// 판이 제 것을 넣는 자리: #id("…")는 그 판의 레이블, #t[…]는 그 판이 달리 쓰는 인라인 코드,
// #part("…")는 그 판만의 블록 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *

#let color-chapter(id, t, part) = [
= Color: 그래프 색칠
#id("Color")

필독 자료: #link("https://www.cs.princeton.edu/~appel/Color.pdf")[Kempe's graph-coloring algorithm], Andrew W. Appel, 2016.

추천 자료: #link("https://www.cs.princeton.edu/~appel/papers/regalloc.pdf")[Formal Verification of Coalescing Graph-Coloring Register Allocation], Sandrine Blazy, Benoit Robillard, Andrew W. Appel. ESOP 2010: 19th European Symposium on Programming, pp. 145\-164, March 2010.

무방향 그래프를 _색칠한다_는 것은 간선으로 직접 연결된 두 노드가 언제나 서로 다른 색을 갖도록 각 노드에 색을 하나씩 배정하는 것을 말합니다. 그래프의 _채색수_(chromatic number)는 그 그래프를 색칠하는 데 필요한 색의 최소 개수입니다. 그래프 색칠은 NP-완전 문제이므로 다항 시간 알고리즘이 없습니다. 그래도 컴파일러의 레지스터 할당 같은 응용 때문에 어떻게든 해내야 합니다. 그래서 흔히 완전하지 않은 알고리즘, 즉 특정한 부류의 그래프에서만 동작하거나 모든 노드가 아닌 _대부분의_ 노드만 색칠하는 알고리즘을 씁니다. 중요한 응용에서는 이런 알고리즘으로도 충분한 경우가 많습니다.

이 장에서는 그래프를 K개의 색으로 색칠하는 Kempe의 알고리즘을 공부합니다. 이 알고리즘은 Alfred Kempe가 1879년에 4색 정리(모든 평면 그래프는 4가지 색으로 색칠할 수 있다는 정리)를 증명하려는 시도에 쓰려고 고안한 것입니다. 그의 4색 증명에는 버그가 있었지만, 그 알고리즘은 지금도 쓸모가 있습니다. 1976년에 4색 정리를 성공적으로 증명할 때 이 알고리즘을 (크게) 변형한 것이 쓰였고, 1979년에는 Gregory Chaitin이 Kempe의 알고리즘을 레지스터 할당에 응용할 수 있도록 손질했습니다. 여기서 우리가 증명할 것이 바로 이 Kempe-Chaitin 알고리즘입니다.

우리는 무방향 그래프를 K개의 색으로 색칠하되, 경우에 따라 일부 노드는 색칠하지 않은 채로 남겨 두는 프로그램을 구현합니다. 레지스터 할당 문제에서 그래프의 노드는 프로그램의 변수에, 색은 레지스터에 대응하고, 그래프의 간선은 간섭 제약, 즉 간선으로 연결된 두 노드에는 같은 색을 배정할 수 없다는 제약입니다. 색칠되지 않은 노드는 "스필(spill)"된다고 합니다. 즉 레지스터 할당기는 그런 노드를 레지스터 대신 메모리 위치에 둡니다. 색칠되지 않은 노드는 적을수록 좋겠지만, 이 바람은 형식적으로 명세하지 않습니다.

이 연습에서는 단순하고 소박한 알고리즘을 보여 줍니다. (위에서 인용한) Blazy 등이 설명한 프로그램은 여러 면에서 더 정교한데, 예를 들어 더 좋은 결과를 얻으려고 "레지스터 병합(register coalescing)"을 사용하고, 더 빨리 실행되도록 작업 리스트(worklist)를 사용합니다.

그래도 우리 알고리즘은 적어도 무방향 그래프, 인접 집합 등을 표현할 때 효율적인 자료 구조를 사용합니다.

== 준비: 그래프 표현하기
#id("준비: 그래프 표현하기")

#part("준비: 그래프 표현하기 1")

#part("준비: 그래프 표현하기 2")

#part("준비: 그래프 표현하기 3")

#part("준비: 그래프 표현하기 4")

#part("준비: 그래프 표현하기 5")

#part("준비: 그래프 표현하기 6")

#part("준비: 그래프 표현하기 7")

#part("준비: 그래프 표현하기 8")

#part("준비: 그래프 표현하기 9")

== 집합과 맵에 관한 보조정리
#id("집합과 맵에 관한 보조정리")

#part("집합과 맵에 관한 보조정리 1")

#part("집합과 맵에 관한 보조정리 2")

#part("집합과 맵에 관한 보조정리 3")

#part("lt_strict")

#part("집합과 맵에 관한 보조정리 4")

따라서 정의역을 계산하려면 `xi`를 집합에 추가하는 함수를 `f`로 쓰기만 하면 됩니다. 이것을 모든 노드에 대해 적용하면 `m`의 모든 키가 집합 #t[`S.empty`]에 추가됩니다.

#part("Mdomain")

예: _노드_(#t[`positive`][로] 표현)에서 _노드의 집합_(#t[`S.t`][로] 표현)으로 가는 맵을 만들어 봅시다. 이 맵에서 노드 `3,9,2`는 각각 빈 집합으로 대응되고, 그 밖의 노드는 아무것에도 대응되지 않습니다.

#part("example_map")

#part("집합과 맵에 관한 보조정리 5")

#part("집합과 맵에 관한 보조정리 6")

두 리스트 `al,bl`이 같은 원소들을 담고 있다고 합시다. 순서까지 같을 필요는 없습니다. 즉 #t[`∀` `x:A,` `In` `x` `al` `↔` `In` `x` `bl`]입니다. 사실 이 정의를 보면 `al`과 `bl`에서 어떤 원소가 반복되는 횟수가 서로 달라도 된다는 것을 알 수 있습니다. 이럴 때 두 리스트가 "동치"라고 합니다.

이것을 일반화할 수 있습니다. 값 `x`가 리스트 `al`에 있다는 뜻인 #t[`In` `x` `al`] 대신, 그 #t[`A`] 위의 다른 동치 관계를 쓴다고 해 봅시다. 즉 `InA` `eqA` `x` `al`은 동치 관계 `eqA`를 기준으로 `al`의 어떤 원소가 `x`와 _동치_라는 뜻입니다. 예를 들면 다음과 같습니다.

#part("same_mod_10")

술어 #t[`equivlistA`] `eqA` `al` `bl`은 동치 관계 `eqA`를 기준으로 리스트 `al`과 `bl`의 원소 집합이 서로 동치라는 뜻입니다. 예를 들면 다음과 같습니다.

#part("equivlistA_example")

#part("집합과 맵에 관한 보조정리 7")

두 리스트 `al,bl`이 "동치"라고 합시다. 즉 두 리스트가 (원소 위의 동치 관계 `eqA`를 기준으로, 순서가 다를 수도 있고 반복 횟수가 다를 수도 있지만) 같은 원소 집합을 담고 있다고 합시다. 다시 말해 #t[`equivlistA`] `eqA` `al` `bl`이라고 가정합니다.

그리고 리스트 `al`이 (같은 동치 관계 `eqA`를 보존하는) 어떤 엄격한 전순서로 정렬되어 있다고 합시다. 리스트 `bl`도 정렬되어 있다고 합시다. 그러면 두 리스트는 (`eqA`를 기준으로) _같아야_ 합니다.

생각하기 쉽도록 `eqA`가 그냥 보통의 동등성이라고 합시다. 그러면 `al`과 `bl`이 (순서는 바뀌었을지 몰라도) 같은 원소 집합을 담고 있고 각 리스트가 (_작거나 같음_이 아니라 _작음_을 기준으로) 정렬되어 있다면, 두 리스트는 같아야 합니다. 당연하죠.

#part("집합과 맵에 관한 보조정리 8")

#part("집합과 맵에 관한 보조정리 9")

즉 `eqA`가 타입 #t[`A`] 위의 동치 관계, 다시 말해 `eqA`가 반사적이고 대칭적이며 추이적이라고 합시다. 그리고 `ltA`가 엄격한 순서, 즉 비반사적이고 추이적이라고 합시다. 또 `ltA`가 그 동치 관계를 보존한다고, 즉 `eqA` `x` `x'`이고 `eqA` `y` `y'`이면 `ltA` `x` `y` `↔` `ltA` `x'` `y'`이라고 합시다. 그러면 `l`이 (비교 `ltA`를 기준으로) 정렬되어 있고 l'도 정렬되어 있으며 `l,l'`이 동치인 원소 집합을 담고 있을 때, `l,l'`은 그 동치 관계를 기준으로 같은 리스트여야 합니다.

#part("집합과 맵에 관한 보조정리 10")

#part("집합과 맵에 관한 보조정리 11")

그러므로 #t[`eqlistA` `E.eq` `al` `bl`][은] `al=bl`과 같은 뜻입니다.

#part("eqlistA_Eeq_eq")

이제 정리입니다. `al`과 `bl`이 정렬되어 있고 "같은" 원소들을 담고 있다면, 둘은 같습니다.

#part("SortE_equivlistE_eqlistE")

리스트 `l`이 정렬되어 있을 때 `List.filter`를 적용해 `f`가 `false`인 원소들을 제거해도 결과는 여전히 정렬되어 있습니다. 당연하죠.

#part("filter_sortE")

#part("집합과 맵에 관한 보조정리 12")

#part("집합과 맵에 관한 보조정리 13")

#part("집합과 맵에 관한 보조정리 14")

#part("집합과 맵에 관한 보조정리 15")

#t[`S.remove`][와] #t[`S.elements`] 사이의 다음 관계는 곧 유용하게 쓰입니다.

#part("Sremove_elements")

즉 `i`가 집합 `s`에 있으면, #t[`S.remove` `i` `s`]의 원소들은 #t[`S.elements` `s`]에서 `i`를 걸러 내서 얻은 리스트입니다. 직접 증명해 보세요!

#part("연습문제 Sremove_elements")[
#part("Proper_eq_eq")
]

=== (키,값) 쌍의 리스트
#id("(키,값) 쌍의 리스트")

#part("(키,값) 쌍의 리스트 1")

#part("(키,값) 쌍의 리스트 2")

쌍의 리스트에 관한 작은 보조정리부터 시작해 봅시다. #t[`l:` `list` `(positive×A)`][라고] 합시다. 그러면 `j`가 #t[`map` `fst` `l`]에 있을 필요충분조건은 (j,e)가 l에 있는 어떤 e가 존재하는 것입니다.

#part("연습문제 InA_map_fst_key")[
#part("InA_map_fst_key")
]

#part("연습문제 Sorted_lt_key")[
#part("(키,값) 쌍의 리스트 3")

#part("Sorted_lt_key")
]

=== 기수
#id("기수")

집합의 _기수_(cardinality)는 서로 다른 원소의 개수입니다. 유한 맵의 기수는 본질적으로 그 정의역 집합의 기수입니다.

#part("연습문제 cardinal_map")[
#part("cardinal_map")

힌트: 저는 이 정리를 증명할 때 다음 보조정리들을 사용했습니다. 여러분은 다른 방법을 찾을 수도 있습니다.

#part("기수 1")
]

#part("연습문제 Sremove_cardinal_less")[
#part("Sremove_cardinal_less")
]

임의의 동치 관계와 임의의 전순서 관계에 대해 (둘이 서로 호환되기만 하면) 성립하는 보조정리 #t[`SortA_equivlistA_eqlistA`][가] 있습니다. 다음은 이것을 특정한 동치 관계(#t[`M.eq_key_elt`])와 순서(#t[`M.lt_key`])로 특수화한 것입니다.

#part("specialize_SortA_equivlistA_eqlistA")

#part("연습문제 Mremove_elements")[
#part("Mremove_elements")
]

#part("연습문제 Mremove_cardinal_less")[
#part("Mremove_cardinal_less")

#t[`Sremove_cardinal_less`][를] 증명하는 데 성공했다면, 그 증명을 보면서 이 보조정리를 어떻게 증명할지 아이디어를 얻어 보세요.

#part("기수 2")
]

#part("연습문제 two_little_lemmas")[
#part("fold_right_rev_left")
]

#part("연습문제 Sin_domain")[
#part("Sin_domain")

#part("기수 3")

#part("기수 4")
]

== 이제 그래프 색칠 프로그램을 시작합니다
#id("이제 그래프 색칠 프로그램을 시작합니다")

#part("node")

어떤 노드의 인접 집합의 기수가 `K`보다 작으면 그 노드는 "차수가 낮다"고 합니다.

#part("low_deg")

=== 종료를 뒷받침하는 몇 가지 증명
#id("종료를 뒷받침하는 몇 가지 증명")

#part("종료를 뒷받침하는 몇 가지 증명 1")

#part("연습문제 subset_nodes_sub")[
#part("subset_nodes_sub")
]

#part("연습문제 select_terminates")[
#part("select_terminates")
]

=== 알고리즘의 나머지 부분
#id("알고리즘의 나머지 부분")

#part("select")

== 알고리즘의 정확성 증명
#id("알고리즘의 정확성 증명")

`color` 함수가 만들어 내는 색칠이 실제로 간섭 제약을 지킨다는 것을 보이려고 합니다. 이 성질을 #t[`coloring_ok`][라고] 부릅니다.

#part("coloring_ok")

#part("연습문제 adj_ext")[
#part("adj_ext")
]

#part("연습문제 in_colors_of_1")[
#part("in_colors_of_1")
]

#part("연습문제 color_correct")[
#part("color_correct")
]

이것으로 알고리즘이 올바르다는 증명을 마칩니다.

== 실제 테스트 사례로 알고리즘 실행해 보기
#id("실제 테스트 사례로 알고리즘 실행해 보기")

#part("palette")

#part("실제 테스트 사례로 알고리즘 실행해 보기 1")

#part("실제 테스트 사례로 알고리즘 실행해 보기 2")
]

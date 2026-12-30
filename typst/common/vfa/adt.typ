// ADT: 추상 데이터 타입: 여러 판이 함께 쓰는 본문. 판마다 이 함수를 부르는 장 파일이 있습니다:
// coq/vfa/adt.typ, lean/<권>/adt.typ.
// 판이 제 것을 넣는 자리: #id("…")는 그 판의 레이블, #t[…]는 그 판이 달리 쓰는 인라인 코드,
// #part("…")는 그 판만의 블록 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *

#let adt(id, t, part) = [
= ADT: 추상 데이터 타입
#id("ADT")

_추상 데이터 타입_(abstract data type, ADT)은 값들의 집합과 그 위의 몇 가지 연산을 묶은 것이라고 정의할 수 있습니다. 형식 검증의 관점에서 보면 그 연산들의 명세도 ADT의 일부여야 합니다.

#link(id("SearchTree"))[SearchTree]에서 BST를 구현할 때, 자료 구조의 연산으로는 결코 만들어질 수 없는 트리를 배제하려면 표현 불변식을 유지하는 것이 중요하다는 것을 보았습니다. 그 불변식은 여러 연산의 사전 조건이 되었지만, 자료 구조의 _클라이언트_는 불변식의 세부 사항을 전혀 알 필요가 없었습니다.

#part("ADT 1")

#part("ADT 2")

- _Introduction to Objective Caml_, 12장과 13장. Jason Hickey, 2008. #link("https://ocaml.org/learn/books.html")에서 구할 수 있습니다.
- The OCaml System Manual, 2장. Xavier Leroy et al., 2020. #link("http://caml.inria.fr/pub/docs/manual-ocaml/")에서 구할 수 있습니다.

== 테이블 ADT
#id("테이블 ADT")

_연관 테이블_(association table)은 키를 값에 묶어 주는 ADT입니다. 이 개념을 가리키는 이름은 _맵_을 비롯해 여러 가지가 있습니다. 하지만 맵이라는 이름은 앞에서 고차 함수를 사용하는 특정 자료 구조를 가리키는 데 이미 썼습니다. 그래서 이 장에서는 혼동을 피하려고 _테이블_이라는 이름을 씁니다.

#part("테이블 ADT 1")

#part("테이블 ADT 2")

#t[`table`][은] 키에서 값으로의 바인딩이며, _전체_(total) 바인딩입니다. 즉, 모든 키를 묶습니다.

#part("table")

#part("테이블 ADT 3")

#part("key")

값은 임의의 타입 `V`입니다.

#part("V")

키가 묶이는 기본값입니다.

#part("default")

`empty`는 모든 키를 기본값에 묶는 테이블입니다.

#part("empty")

`get` `k` `t`는 `t`에서 `k`가 묶여 있는 값 `v`입니다.

#part("get")

`set` `k` `v` `t`는 `k`를 `v`에 묶고, 그 밖에는 `t`와 같은 바인딩을 가지는 테이블입니다.

#part("set")

#part("테이블 ADT 4")

#part("get_empty_default")

== 함수로 `Table` 구현하기
#id("함수로 Table 구현하기")

#part("함수로 Table 구현하기 1")

#part("함수로 Table 구현하기 2")

#part("함수로 Table 구현하기 3")

#part("함수로 Table 구현하기 4")

#part("함수로 Table 구현하기 5")

#t[`table`][은] 키에서 값으로 가는 함수입니다.

#part("함수로 Table 구현하기 6")

#part("함수로 Table 구현하기 7")

#part("get_set_same")

#part("함수로 Table 구현하기 8")

#part("ex₁")

#part("연습문제 NatFunTableExamples")[
#part("함수로 Table 구현하기 9")

#part("함수로 Table 구현하기 10")
]

== 리스트로 `Table` 구현하기
#id("리스트로 Table 구현하기")

#part("연습문제 lists_table")[
연관 리스트를 사용해 `Table`을 구현하세요.

#part("get_set_other")

여러분의 테이블을 인스턴스화하고 다음 사실들을 증명하세요.

#part("ex₂")
]

== BST로 `Table` 구현하기
#id("BST로 Table 구현하기")

함수나 연관 리스트로 구현한 테이블은 당연히 비효율적입니다. 더 효율적인 구현을 원한다면 BST를 쓸 수 있습니다.

#part("BST로 Table 구현하기 1")

#link(id("SearchTree"))[SearchTree]에서 #t[`tree`]에 대해 증명한 세 가지 기본 등식이 있으면 `Table`을 위해 증명해야 할 정리들을 간단히 해치울 수 있습니다.

#part("BST로 Table 구현하기 2")

== `elements` 연산을 갖춘 테이블
#id("elements 연산을 갖춘 테이블")

이제 `bound` 연산과 `elements` 연산을 지원하는 테이블을 위한 더 풍부한 인터페이스 `ETable`을 생각해 봅시다.

=== `ETable`의 첫 번째 시도
#id("ETable의 첫 번째 시도")

#part("ETable의 첫 번째 시도 1")

#part("ETable의 첫 번째 시도 2")

#part("bound")

#link(id("SearchTree"))[SearchTree]에서 BST의 `elements` 연산이 정확하고 완전하다는 것을 증명했습니다. 그러니 BST로 `ETable`을 구현할 수 있어야 할 것입니다. 한번 해 봅시다.

#part("ETable의 첫 번째 시도 3")

#part("ETable의 첫 번째 시도 4")

#part("ETable의 첫 번째 시도 5")

#part("ETable의 첫 번째 시도 6")

#part("elements")

막혔습니다! `t`가 BST 불변식을 만족하는지 알 수 없습니다.

#part("ETable의 첫 번째 시도 7")

=== 개정한 `ETable`
#id("개정한 ETable")

#part("개정한 ETable 1")

#part("rep_ok")

`empty`와 `set`은 올바른 표현을 만들어 냅니다.

#part("empty_ok")

`bound`의 명세는 다음과 같습니다.

#part("bound_empty")

`elements`의 명세는 다음과 같습니다.

#part("elements_complete")

이제 이 테이블을 사용할 수 있습니다.

#part("개정한 ETable 2")

#part("개정한 ETable 3")

#part("개정한 ETable 4")

#part("exposed_trees_ex")

#part("개정한 ETable 5")

#part("개정한 ETable 6")

#part("set_ok")

#part("개정한 ETable 7")

#part("개정한 ETable 8")

#part("개정한 ETable 9")

#part("개정한 ETable 10")

#part("개정한 ETable 11")

#part("개정한 ETable 12")

#part("개정한 ETable 13")

#part("bound_set_same")

기쁘게도 우리가 무엇을 이루었는지 보세요. 구현 코드에 기대지 않고 오로지 명세만으로 ADT의 동작에 대해 추론할 수 있게 되었습니다. 실제 코드에서 인터페이스에 다는 명세 주석이 이루려는 것이 바로 이것입니다.

#part("연습문제 elements_spec")[
#link(id("SearchTree"))[SearchTree]에 있는 `elements` 명세의 나머지 부분, 즉 정확성과 완전성의 역, 정렬성, 중복 없음까지 노출하는, 캡슐화가 잘 된 트리 기반 테이블의 인터페이스와 구현을 개발하세요. 해답을 보내 주시면 책에 싣겠습니다!
]

== 모델 기반 명세
#id("모델 기반 명세")

지금까지의 인터페이스는 테이블의 등식 명세에 기반했습니다. 이번에는 모델 기반 명세를 생각해 봅시다. #link(id("SearchTree"))[SearchTree]에서 다룬 이 방식의 명세에서는 다음 일을 한다는 것을 떠올려 봅시다.

- ADT 구현의 _구체적인 값_을 이미 잘 이해하고 있는 타입의 _추상적인 값_과 연관 짓는 추상화 함수(또는 추상화 관계)를 도입합니다.
- 구체적인 연산과 추상적인 연산이 합리적인 방식으로 서로 관련되어 있음을 보입니다.

#part("모델 기반 명세 1")

#part("map_update")

이제 추상화 함수 #t[`Abs`][와] 그것으로 표현한 명세들을 포함하는 테이블 인터페이스를 정의할 수 있습니다.

#part("Abs")

#part("연습문제 list_etable_abs")[
연관 리스트를 표현 타입으로 사용해 `ETableAbs`를 구현하세요.

#part("empty_relate")
]

#part("연습문제 TreeTableModel")[
#part("모델 기반 명세 2")

#part("manual_grade_for_TreeTableModel")
]

#part("연습문제 TreeTableModel'")[
이전 연습문제를 이번에는 #link(id("SearchTree"))[SearchTree]의 다른 함수 #t[`Abs'`][를] 사용해 반복하세요. 힌트: 이전 연습문제의 해답을 조금만 고치면 됩니다.
]

== ADT 검증 요약
#id("ADT 검증 요약")

등식 명세를 쓰는 경우:

- _표현 타입_(representation type)의 값 가운데 어떤 것이 올바른지를 규정하는 _표현 불변식_을 정의합니다. 표현 타입 위의 각 연산이 표현 불변식을 _보존_한다는 것을 증명합니다.
- 표현 불변식을 사용해 등식 명세를 검증합니다.

모델 기반 명세를 쓰는 경우:

- 표현 불변식을 정의하고 그것이 보존된다는 것을 검증합니다.
- 표현 타입을 추론하기 더 쉬운 다른 타입과 관련 짓는 _추상화 함수_를 정의합니다.
- 추상 타입의 연산과 구체 타입의 연산이 추상화 함수와 교환 가능하다는 것을 증명합니다.

== 또 다른 ADT: 큐
#id("또 다른 ADT: 큐")

다음은 FIFO 큐의 인터페이스와 대수적 명세입니다. 전체성을 보장하기 위해`peek`은 기본값을 받고, `deq`는 빈 큐에 적용하면 빈 큐를 반환합니다.

#part("queue")

#part("연습문제 list_queue")[
이 인터페이스를 구현하고 여러분의 구현을 검증하세요. 표현 타입으로는 #t[`list` `V`][를] 사용하세요. 적어도 한 연산은 선형 시간이 걸릴 수밖에 없는데, 그 연산은 `enq`로 하기를 권합니다. 증명은 모두 꽤 쉬울 것입니다.

#part("is_empty")
]

다음은 큐의 인터페이스와 모델 기반 명세입니다. 여기서는 #t[`rep_ok`][를] 뺐는데, 우리가 염두에 둔 구현에는 표현 불변식이 필요하지 않기 때문입니다.

#part("enq")

#part("연습문제 two_list_queue")[
아래는 리스트 두 개를 사용한 `QueueAbs`의 구현입니다. 이 구현은 분할 상환(amortized) 상수 시간 성능을 달성하여, 리스트 하나를 쓰는 구현보다 개선됩니다. 이 구현을 검증하세요.

#part("deq")
]

== 표현 불변식과 부분집합 타입
#id("표현 불변식과 부분집합 타입")

지금까지의 명세에서는 강제해야 할 표현 불변식이 있을 때마다 그것을 연산의 사전 조건과 사후 조건으로 추가해야 했습니다. 예를 들어 테이블 연산 `get`의 정확성은 입력 #t[`table`][이] #t[`rep_ok`][를] 만족하는지에 달려 있었습니다. 그래서 #t[`∀` `(t` `:` `table),` `rep_ok` `t` `→` `...`] 같은 명제를 써야 했습니다. 여기서는 값이 아주 많은 타입 #t[`table`][이] 있고, 그 값들에 대해 #t[`rep_ok`][가] 성립할 것을 요구함으로써 그 가운데 일부 값을 걸러 냈습니다.

#part("표현 불변식과 부분집합 타입 1")

#part("표현 불변식과 부분집합 타입 2")

#part("표현 불변식과 부분집합 타입 3")

=== 예제: 짝수 자연수
#id("예제: 짝수 자연수")

#part("예제: 짝수 자연수 1")

#part("even_nat")

#part("예제: 짝수 자연수 2")

#part("예제: 짝수 자연수 3")

#part("예제: 짝수 자연수 4")

#part("Even2")

#part("예제: 짝수 자연수 5")

#part("two")

#part("예제: 짝수 자연수 6")

#part("two'")

이 기법은 부분집합 타입을 다룰 때 유용한 경우가 많습니다. 증명 객체를 직접 작성하는 대신 더 쉽게 만들어 낼 수 있게 도와주기 때문입니다.

#part("예제: 짝수 자연수 7")

#part("plus_two")

=== 부분집합 타입 정의하기
#id("부분집합 타입 정의하기")

#part("부분집합 타입 정의하기 1")

#part("부분집합 타입 정의하기 2")

부분집합 타입은 #t[`sig`][를] 위한 구문적 표기법일 뿐입니다.

#part("sig")

#part("부분집합 타입 정의하기 3")

부분집합 타입과 존재 양화는 꽤 비슷합니다. 존재 양화가 어떻게 정의되었는지 떠올려 봅시다.

#part("ex")

유일한 차이는 #t[`sig`][는] `Type`을 만들고 #t[`ex`][는] `Prop`를 만든다는 것입니다. 즉, 앞의 것은 계산적인 내용을 담고, 뒤의 것은 논리적인 내용을 담습니다. 그래서 #t[`sig`]에서는 패턴 매칭으로 증인을 되찾을 수 있지만, #t[`ex`]에서는 그렇게 할 수 없습니다.

#part("proj1_sig")

=== 예제: 벡터
#id("예제: 벡터")

_벡터_는 길이가 알려진 리스트입니다. 타입 #t[`vector` `X`][는] 특정한 표현 불변식을 지키는 값 `(xs,` `n)`을 담습니다. 그 불변식은 `n`이 `xs`의 길이여야 한다는 것입니다.

#part("vector")

타입 자체가 표현 불변식을 강제합니다. 불변식이 성립한다는 것을 먼저 증명하지 않고서는 #t[`vector` `X`] 타입의 값을 만들 수 없기 때문입니다.

#part("연습문제 a_vector")[
원하는 벡터를 아무거나 하나 만들어 보세요.

#part("a_vector")
]

#part("연습문제 vector_cons_correct")[
#part("예제: 벡터 1")

#part("vector_cons")

여러분이 만든 cons 연산의 정확성을 증명하세요.

#part("list_of_vector")
]

#part("연습문제 vector_app_correct")[
벡터에 대한 이어 붙이기 연산을 정의하세요.

#part("vector_app")

여러분이 만든 이어 붙이기 연산의 정확성을 증명하세요.

#part("vector_app_correct")
]

=== 부분집합 타입으로 BST 불변식 강제하기
#id("부분집합 타입으로 BST 불변식 강제하기")

부분집합 타입을 사용해 `elements` 연산을 갖춘 트리 기반 테이블을 다시 구현해 봅시다. 앞에서는 인터페이스와 명세에 #t[`rep_ok`][를] 추가해야 했습니다. 부분집합 타입을 쓰면 그럴 필요가 없어집니다.

#part("부분집합 타입으로 BST 불변식 강제하기 1")

참고로, #t[`rep_ok`][는] 어디에도 없습니다.

#part("bound_set_other")

이제 #t[`table`][은] `BST`를 강제해야 합니다.

#part("부분집합 타입으로 BST 불변식 강제하기 2")

이제는 연산이 올바른 표현을 반환한다는 정리를 따로 증명하는 대신, 그 증명이 연산 안에 "구워져" 있습니다.

#part("부분집합 타입으로 BST 불변식 강제하기 3")

이제 트리를 얻기 위해 사영을 끼워 넣습니다.

#part("부분집합 타입으로 BST 불변식 강제하기 4")

이제 나머지 증명들은 조금만 고치면 됩니다. 테이블을 분해해서 트리와 표현 불변식을 얻고, 필요한 곳에서 표현 불변식을 사용하면 됩니다.

#part("elements_correct")

#part("연습문제 ListsETable")[
중복된 키를 담을 수 없는 연관 리스트를 사용해 `ETableSubset`을 구현하세요. 이 표현 불변식은 부분집합 타입으로 강제하세요. 리스트를 정렬된 순서로 유지할 필요는 없다는 점에 유의하세요. 따라서 `elements`의 구현은 꽤 쉬울 것입니다. 그냥 연관 리스트를 반환하면 됩니다. 하지만 `set`의 구현은 선형 시간 연산이 될 수밖에 없습니다.

#part("manual_grade_for_ListsETable")
]

#part("부분집합 타입으로 BST 불변식 강제하기 5")
]

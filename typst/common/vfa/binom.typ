// Binom: 이항 큐: 여러 판이 함께 쓰는 본문. 판마다 이 함수를 부르는 장 파일이 있습니다:
// coq/vfa/binom.typ, lean/<권>/binom.typ.
// 판이 제 것을 넣는 자리: #id("…")는 그 판의 레이블, #t[…]는 그 판이 달리 쓰는 인라인 코드,
// #part("…")는 그 판만의 블록 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *

#let binom(id, t, part) = [
= Binom: 이항 큐
#id("Binom")

이항 큐를 이용한, 빠르고 병합 가능한 우선순위 큐의 구현과 정확성 증명.

#part("Binom 1")

== 필수 읽을거리
#id("필수 읽을거리")

Binomial Queues #link("https://www.cs.princeton.edu/~appel/Binom.pdf"), Andrew W. Appel 지음, 2016.

Binomial Queues #link("https://www.cs.princeton.edu/~appel/BQ.pdf"), Robert Sedgewick 지음, _Algorithms 3rd Edition in Java, Parts 1\-4: Fundamentals, Data Structures, Sorting, and Searching_의 9.7절. Addison-Wesley, 2002.

== 프로그램
#id("프로그램")

#part("key")

(이항 큐 자료 구조를 사용하는) 우선순위 큐는 트리의 리스트입니다. 이 리스트의 `i`번째 원소는 #t[`Leaf`][이거나], 노드가 정확히 `2^i`개인 2의 거듭제곱 힙(power-of\-2 heap)입니다.

Sedgewick의 읽을거리를 읽었다면 이 프로그램이 이해될 것입니다. 그렇지 않다면 꽤 수수께끼처럼 보일 겁니다.

#part("priqueue")

#part("프로그램 1")

#part("join")

== 특성 술어
#id("특성 술어")

`t`는 깊이가 `n`인 완전 이진 트리이고, 모든 키가 `m` 이하(\<=)입니다

#part("pow2heap'")

`t`는 깊이가 `n`인 2의 거듭제곱 힙입니다

#part("pow2heap")

`l`은 이항 힙의 `i`번째 꼬리입니다

#part("priq'")

`q`는 이항 힙입니다

#part("priq")

== 알고리즘의 정확성 증명
#id("알고리즘의 정확성 증명")

=== 여러 함수가 표현 불변식을 보존함
#id("여러 함수가 표현 불변식을 보존함")

\...즉 #t[`priq`] 성질, 또는 그와 밀접하게 관련된 성질인 #t[`pow2heap`][을] 말합니다.

#part("연습문제 empty_priq")[
#part("empty_priq")
]

#part("연습문제 smash_valid")[
#part("smash_valid")
]

#part("연습문제 carry_valid")[
#part("carry_valid")
]

#part("연습문제 insert_valid")[
#part("insert_priq")
]

#part("연습문제 join_valid")[
#part("join_valid")
]

#part("merge_priq")

#part("연습문제 delete_max_Some_priq")[
#part("delete_max_Some_priq")
]

=== 추상화 관계
#id("추상화 관계")

#t[`tree_elems`] `t` `l`은 t에 있는 키들이 l의 원소들과 (중복까지 포함해) 같다는 뜻입니다

#part("tree_elems")

#part("연습문제 priqueue_elems")[
#t[`tree_elems`][와] 비슷하게, 우선순위 큐 "l"을 그 모든 원소의 리스트와 관계 짓는 귀납적 정의를 만드세요.

#t[`tree_elems`]의 정의에서 볼 수 있듯이, #t[`tree`][는] 자기 키들의 순열 하나만이 아니라 그 _어떤_ 순열과도 관계를 맺습니다. 여러분의 #t[`priqueue_elems`] 관계도 (기본적으로) #t[`tree_elems`]에서와 같은 기법을 써서 비슷하게 동작하도록 만들어야 합니다.

#part("priqueue_elems")
]

#part("Abs")

=== 추상화 관계에 대한 온전성 검사
#id("추상화 관계에 대한 온전성 검사")

#part("연습문제 tree_elems_ext")[
#part("추상화 관계에 대한 온전성 검사 1")

#part("tree_elems_ext")
]

#part("연습문제 tree_perm")[
#part("tree_perm")
]

#part("연습문제 priqueue_elems_ext")[
#t[`priqueue_elems_ext`][를] 증명할 때는 #t[`tree_elems_ext`]의 증명을 거의 그대로 복사해 붙여 넣고 몇 군데만 고치면 될 것입니다.

#part("priqueue_elems_ext")
]

#part("연습문제 abs_perm")[
#part("abs_perm")
]

#part("연습문제 can_relate")[
#part("tree_can_relate")
]

=== 여러 함수가 추상화 관계를 보존함
#id("여러 함수가 추상화 관계를 보존함")

#part("연습문제 empty_relate")[
#part("empty_relate")
]

#part("연습문제 smash_elems")[
주의: 이 증명은 꽤 깁니다.

#part("smash_elems")
]

=== 선택 연습문제
#id("선택 연습문제")

이 중 몇몇 증명은 꽤 길지만, 특별히 까다롭지는 않습니다.

#part("연습문제 carry_elems")[
#part("carry_elems")
]

#part("연습문제 insert_elems")[
#part("insert_relate")
]

#part("연습문제 join_elems")[
#part("join_elems")
]

#part("연습문제 merge_relate")[
#part("merge_relate")
]

#part("연습문제 delete_max_None_relate")[
#part("delete_max_None_relate")
]

#part("연습문제 delete_max_Some_relate")[
#part("delete_max_Some_relate")
]

#part("선택 연습문제 1")

#part("선택 연습문제 2")

== 측정
#id("측정")

#part("연습문제 binom_measurement")[
#part("측정 1")
]

#part("측정 2")
]

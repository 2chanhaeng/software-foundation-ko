// LibSepFmap: 부록 - 유한 맵: 여러 판이 함께 쓰는 본문. 판마다 이 함수를 부르는 장 파일이 있습니다:
// coq/slf/libsepfmap.typ, lean/<권>/libsepfmap.typ.
// 판이 제 것을 넣는 자리: #id("…")는 그 판의 레이블, #t[…]는 그 판이 달리 쓰는 인라인 코드,
// #part("…")는 그 판만의 블록 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *

#let libsepfmap(id, t, part) = [
= LibSepFmap: 부록 - 유한 맵
#id("LibSepFmap")

#part("LibSepFmap 1")

== 유한 맵의 표현
#id("유한 맵의 표현")

이 파일은 유한 맵(finite map)의 표현을 제공합니다. 유한 맵은 프로그램의 메모리 상태를 표현하는 데 쓸 수 있습니다.

- 여기에는 원소가 하나뿐인 맵 만들기, 맵의 합집합, 읽기와 갱신 연산 같은 기본 연산이 구현되어 있습니다.
- 또한 두 맵이 서로소임을 나타내는 술어(#t[`disjoint`] 술어)와 두 맵이 정의역의 교집합에서 서로 일치함을 나타내는 술어(#t[`agree`] 술어)도 들어 있습니다.
- 맵 합집합의 교환 법칙과 결합 법칙을 감안한 등식을 증명하는 택틱 `fmap_eq`도 함께 제공합니다.

#t[`fmap`] 타입의 정의는 조금 기술적인데, 맵을 표현하는 `A` `→` #t[`option`] `B` 타입의 부분 함수와 그 맵의 정의역이 유한하다는 증명을 의존 쌍(dependent pair)으로 함께 묶기 때문입니다. 이 파일에서 확립하는 유용한 보조정리 하나는 새 키가 존재한다는 것입니다. 즉 키가 자연수인 임의의 유한 맵에 대해, 그 맵의 정의역에 아직 속하지 않은 자연수가 존재합니다.

=== 무한할 수도 있는 맵을 부분 함수로 표현하기
#id("무한할 수도 있는 맵을 부분 함수로 표현하기")

==== 표현
#id("표현")

A에서 B로 가는 부분 함수의 타입

#part("map")

==== 연산
#id("연산")

두 부분 함수의 서로소 합집합

#part("map_union")

부분 함수에서 제거하기

#part("map_remove")

부분 함수의 유한한 정의역

#part("map_finite")

두 부분 함수의 정의역이 서로소임

#part("map_disjoint")

두 부분 함수가 정의역의 교집합에서 호환됨(읽기 전용 권한이 있는 분리 논리에서만 사용)

#part("map_agree")

맵의 정의역(술어로 표현)

#part("map_indom")

맵의 바인딩 거르기

#part("map_filter")

맵의 값들에 함수 적용하기

#part("map_map")

==== 성질
#id("성질")

#part("성질 1")

서로소성과 정의역

#part("map_disjoint_eq")

서로소성의 대칭성

#part("map_disjoint_sym")

서로소 합집합의 교환 법칙

#part("map_union_comm")

합집합의 유한성

#part("map_union_finite")

제거의 유한성

#part("map_remove_finite")

필터의 유한성

#part("map_filter_finite")

맵 연산의 유한성

#part("map_map_finite")

=== 유한 맵을 의존 쌍으로 표현하기
#id("유한 맵을 의존 쌍으로 표현하기")

==== 표현
#id("표현 (2)")

#part("fmap")

==== 연산
#id("연산 (2)")

#part("연산 (2) 1")

fmap의 정의역(술어로 표현)

#part("indom")

빈 fmap

#part("empty")

원소가 하나인 fmap

#part("single")

fmap의 합집합

#part("union")

fmap 갱신

#part("update")

fmap에서 읽기

#part("read")

fmap에서 제거하기

#part("remove")

fmap 거르기

#part("filter")

fmap의 키들에 함수 적용하기

#part("map_")

원소가 있는 타입 #t[`fmap`]

#part("Inhab_fmap")

=== 유한 맵에 대한 술어
#id("유한 맵에 대한 술어")

호환되는 fmap(읽기 전용 권한이 있는 분리 논리에서만 사용)

#part("agree")

서로소인 fmap

#part("disjoint")

서로소인 fmap 세 개(기본 분리 논리에는 필요 없음)

#part("disjoint_3")

서로소성 표기법

#part("유한 맵에 대한 술어 1")

== 유한 맵 연산의 성질
#id("유한 맵 연산의 성질")

#part("유한 맵 연산의 성질 1")

=== 동등성
#id("동등성")

#part("make_eq")

=== 정의역
#id("정의역")

#part("indom_single_eq")

=== 서로소성과 정의역
#id("서로소성과 정의역")

#part("disjoint_eq")

참고로 위 보조정리의 역은 `disjoint_inv_not_indom_both`의 특수한 경우입니다.

=== 서로소성
#id("서로소성")

#part("disjoint_sym")

=== 합집합
#id("합집합")

#part("union_self")

=== 호환성
#id("호환성")

#part("agree_refl")

=== 읽기
#id("읽기")

#part("read_single")

=== 갱신
#id("갱신")

#part("update_eq_union_single")

=== 제거
#id("제거")

#part("remove_single")

#part("제거 1")

#part("제거 2")

== 유한 맵을 위한 택틱
#id("유한 맵을 위한 택틱")

=== 서로소성 결과를 증명하는 택틱 #t("disjoint (2)")[`disjoint`]
#id("서로소성 결과를 증명하는 택틱 disjoint")

#t("disjoint (3)")[`disjoint`][는] `\#` `h₁` `h₂`와 `\#` `h₁` `h₂` `h₃` 꼴의 목표를 증명합니다. 모든 가설을 `\#` `h₁` `h₂` 꼴의 이항 형태로 펼친 다음, 대칭성과 `empty`와의 서로소성을 활용하는 방식입니다.

#part("fmap_disjoint_pre")

=== 식을 정규화하는 택틱 #t[`rew_map`]
#id("식을 정규화하는 택틱 rew_map")

#part("식을 정규화하는 택틱 rew_map 1")

=== 등식을 증명하는 택틱 `fmap_eq`
#id("등식을 증명하는 택틱 fmap_eq")

#part("등식을 증명하는 택틱 fmap_eq 1")

#t[`eq`][는] `h₁` `\+` `h₂` `\+` `h₃` `\+` `h₄` `=` `h₁'` `\+` `h₂'` `\+` `h₃'` `\+` `h₄'` 꼴의, fmap 합집합 사이의 등식을 증명합니다. 서로소성에 관한 부수 조건도 해결하려고 시도합니다. 주의할 점: 깊이 4까지의 힙만 소거하고, 그보다 깊은 것은 소거하지 못합니다.

#part("union_eq_cancel_1")

== 새 위치의 존재
#id("새 위치의 존재")

=== 연속된 위치
#id("연속된 위치")

"연속된 위치"라는 개념은 레코드와 배열에 대해 추론할 때 유용합니다.

#part("conseq")

=== 새 위치의 존재
#id("새 위치의 존재 (2)")

#part("loc_fresh_gen")

(#t[`nat`][으로] 구현된) 위치들의 유한한 리스트가 주어지면, 그 리스트에 없는 위치가 하나 존재합니다.

#part("loc_fresh_nat")

임의의 힙에 대해, 그 힙의 정의역에 아직 속하지 않은 (널이 아닌) 위치가 하나 존재합니다.

#part("exists_fresh")

임의의 힙 `h`에 대해, `l`을 값 `v`에 바인딩하는 원소 하나짜리 맵이 `h`와 서로소가 되는 (널이 아닌) 위치 `l`이 하나 존재합니다.

#part("single_fresh")

=== 가장 작은 새 위치의 존재
#id("가장 작은 새 위치의 존재")

가장 작은 새 위치라는 개념은 결정적 의미론을 세울 때 유용합니다.

#part("fresh")

=== 비어 있지 않은 힙의 존재
#id("비어 있지 않은 힙의 존재")

비어 있지 않은 (nat으로 인덱스된) 유한 맵이 존재한다는 사실은 반례를 만들 때 유용합니다.

#part("exists_not_empty")
]

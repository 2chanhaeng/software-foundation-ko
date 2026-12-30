// Decide: 결정 절차를 이용한 프로그래밍: 여러 판이 함께 쓰는 본문. 판마다 이 함수를 부르는 장 파일이 있습니다:
// coq/vfa/decide.typ, lean/<권>/decide.typ.
// 판이 제 것을 넣는 자리: #id("…")는 그 판의 레이블, #t[…]는 그 판이 달리 쓰는 인라인 코드,
// #part("…")는 그 판만의 블록 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *

#let decide(id, t, part) = [
= Decide: 결정 절차를 이용한 프로그래밍
#id("Decide")

#part("Decide 1")

== #t[`reflect`][로] 결정 절차 특성화하기
#id("reflect로 결정 절차 특성화하기")

지금까지 _Verified Functional Algorithms_에서 우리는 다음 두 가지를 사용해 왔습니다.

#part("reflect로 결정 절차 특성화하기 1")

#part("reflect로 결정 절차 특성화하기 2")

#part("reflect로 결정 절차 특성화하기 3")

#part("reflect로 결정 절차 특성화하기 4")

#part("reflect로 결정 절차 특성화하기 5")

계산적 리플렉션을 처음 사용한 사람은 1931년의 Goedel입니다. 그의 구문적 임베딩은 식을 자연수로 인코딩했는데, 이것이 바로 "Goedel 수 매기기(Goedel numbering)"입니다. 리플렉션의 두 번째와 세 번째 사용은 1936년 Church와 Turing에 의한 것으로, 이들은 각각 람다 식과 튜링 기계를 인코딩했습니다.

#part("reflect로 결정 절차 특성화하기 6")

하지만 이 장에서는 훨씬 더 간단한 것을 보여 드리겠습니다. 자연수에 대한 미만 비교를 추론할 때는 #t[`nat`][이] 이미 귀납 타입이라는 이점이 있습니다. 어떤 의미에서는 "미리 리플렉션되어" 있는 셈입니다. (#t[`Z`], #t[`list`], #t[`bool`] 등도 마찬가지입니다.)

#part("reflect로 결정 절차 특성화하기 7")

#part("reflect로 결정 절차 특성화하기 8")

#part("reflect로 결정 절차 특성화하기 9")

#part("reflect로 결정 절차 특성화하기 10")

#part("reflect로 결정 절차 특성화하기 11")

#part("three_less_seven_1")

#part("reflect로 결정 절차 특성화하기 12")

#part("three_less_seven_2")

#part("reflect로 결정 절차 특성화하기 13")

== #t[`sumbool`][로] 결정 절차 특성화하기
#id("sumbool로 결정 절차 특성화하기")

#part("sumbool로 결정 절차 특성화하기 1")

#part("sumbool로 결정 절차 특성화하기 2")

#part("sumbool로 결정 절차 특성화하기 3")

#part("sumbool로 결정 절차 특성화하기 4")

#part("sumbool")

두 명제에 적용한 #t[`sumbool`][을] 생각해 봅시다.

#part("t₁")

#t[`sumbool` `(3<7)` `(3>2)`] 타입의 값은 다음 중 하나입니다.

- (3\<7)의 증명에 `left`를 적용한 것, 또는
- (3>2)의 증명에 `right`를 적용한 것.

이번에는 다음을 생각해 봅시다.

#part("t₂")

#t[`sumbool` `(3<7)` `(2>3)`] 타입의 값은 다음 중 하나입니다.

- (3\<7)의 증명에 `left`를 적용한 것, 또는
- (2>3)의 증명에 `right`를 적용한 것.

하지만 2>3의 증명은 없으므로 (`v2a` 같은) `left` 값만 존재합니다. 그래도 괜찮습니다.

#part("sumbool로 결정 절차 특성화하기 5")

#part("sumbool로 결정 절차 특성화하기 6")

#part("sumbool로 결정 절차 특성화하기 7")

#part("t₄")

#part("sumbool로 결정 절차 특성화하기 8")

#part("v₃")

#part("sumbool로 결정 절차 특성화하기 9")

#part("sumbool로 결정 절차 특성화하기 10")

#part("sumbool로 결정 절차 특성화하기 11")

#part("sumbool로 결정 절차 특성화하기 12")

#part("lt_dec")

#part("sumbool로 결정 절차 특성화하기 13")

#part("lt_dec'")

#part("sumbool로 결정 절차 특성화하기 14")

#part("sumbool로 결정 절차 특성화하기 15")

#part("sumbool로 결정 절차 특성화하기 16")

#part("sumbool로 결정 절차 특성화하기 17")

#part("sumbool로 결정 절차 특성화하기 18")

#part("le_dec")

#part("sumbool로 결정 절차 특성화하기 19")

#part("insert")

#part("연습문제 insert_sorted_le_dec")[
#part("insert_sorted")

#part("sumbool로 결정 절차 특성화하기 20")

#part("sumbool로 결정 절차 특성화하기 21")
]

== 결정 가능성과 계산 가능성
#id("결정 가능성과 계산 가능성")

이 장의 나머지를 공부하기 전에, 아직 보지 않았다면 _Software Foundations 1권_의 `ProofObjects` 장을 공부해 두면 도움이 됩니다.

술어 `P:` `T→Prop`이 _결정 가능하다_는 것은 모든 `x:T`에 대해 `f` `x` `=` `true` `↔` `P` `x`를 만족하는 계산 가능한 함수 #t[`f:` `T→bool`][이] 존재한다는 뜻입니다. _결정 불가능한_ 술어의 두 번째이자 가장 유명한 예는 정지 문제(Turing, 1936)입니다. 여기서 `T`는 튜링 기계 기술(description)의 타입이고, `P(x)`는 "튜링 기계 `x`가 정지한다"입니다. 그만큼 유명하지는 않은 첫 번째 예는 (여섯 달 앞선) 1936년 Church에 의한 것으로, 람다 식이 정규형을 가지는지 판정하는 문제입니다. 1936\~37년, 박사 과정 1년 차로 아직 박사 논문 연구를 시작하기 전이던 Turing은 이 두 문제가 동치임을 증명했습니다.

#part("결정 가능성과 계산 가능성 1")

#part("결정 가능성과 계산 가능성 2")

#part("결정 가능성과 계산 가능성 3")

#part("결정 가능성과 계산 가능성 4")

#part("lt_dec_axiom_1")

그럼 이 공리를 계산에 사용할 수 있을까요?

#part("max")

#part("결정 가능성과 계산 가능성 5")

#part("lt_dec_axiom_2")

#part("결정 가능성과 계산 가능성 6")

이제 이 함수를 사용해 봅시다.

#part("결정 가능성과 계산 가능성 7")

#part("결정 가능성과 계산 가능성 8")

#part("prove_with_max_axiom")

#part("결정 가능성과 계산 가능성 9")

위의 공리 `lt_dec_axiom_1`과 #t[`lt_dec_axiom_2`][는] 충분히 안전합니다. 일관된 공리들이기 때문입니다. 하지만 계산에는 도움이 되지 않습니다. 여기서는 공리가 쓸모없습니다.

#part("결정 가능성과 계산 가능성 10")

#part("결정 가능성과 계산 가능성 11")

보조정리 `prove_with_max_axiom`은 _증명 가능_한 것으로 드러났지만, 그 증명은 _계산_으로 진행될 수 없었습니다. 이와 대조적으로, 공리 없이 만든 #t[`lt_dec`][을] 사용해 봅시다.

#part("compute_with_lt_dec")

#part("결정 가능성과 계산 가능성 12")

#part("결정 가능성과 계산 가능성 13")

#part("compute_with_StdLib_lt_dec")

#part("결정 가능성과 계산 가능성 14")

#part("결정 가능성과 계산 가능성 15")

#part("결정 가능성과 계산 가능성 16")

#part("list_nat_eq_dec")

#part("연습문제 list_nat_in")[
#t[`in_dec`][을] 사용해 이 함수를 만드세요.

#part("list_nat_in")
]

#part("결정 가능성과 계산 가능성 17")

#part("결정 가능성과 계산 가능성 18")

#part("결정 가능성과 계산 가능성 19")

#part("결정 가능성과 계산 가능성 20")

#part("결정 가능성과 계산 가능성 21")

#part("결정 가능성과 계산 가능성 22")

#part("결정 가능성과 계산 가능성 23")
]

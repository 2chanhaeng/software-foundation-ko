// ImpParser: Rocq에서의 어휘 분석과 구문 분석: 여러 판이 함께 쓰는 본문. 판마다 이 함수를 부르는 장 파일이 있습니다:
// coq/lf/impparser.typ, lean/<권>/impparser.typ.
// 판이 제 것을 넣는 자리: #id("…")는 그 판의 레이블, #t[…]는 그 판이 달리 쓰는 인라인 코드,
// #part("…")는 그 판만의 블록 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *

#let impparser(id, t, part) = [
= ImpParser: #langname()에서의 어휘 분석과 구문 분석
#id("ImpParser")

#part("ImpParser 1")

여기 나오는 세부 사항을 모두 이해할 필요는 없습니다(그래서 설명도 꽤 간략하고 연습문제도 없습니다). 요점은 그저 이런 일이 가능하다는 것을 보여 주는 데 있습니다. 코드를 훑어보셔도 좋습니다. 대부분은 그리 복잡하지 않지만, 파서는 "모나드식" 프로그래밍 관용구를 몇 가지 사용하므로 이해하는 데 약간의 노력이 필요할 수도 있습니다. 하지만 아마 대부분의 독자는 맨 끝의 예제 절로 바로 넘어가 핵심만 확인하고 싶을 것입니다.

#part("ImpParser 2")

== 내부 구현
#id("내부 구현")

=== 어휘 분석
#id("어휘 분석")

#part("isWhite")

=== 구문 분석
#id("구문 분석")

==== 오류 메시지를 담는 옵션
#id("오류 메시지를 담는 옵션")

오류 메시지를 담을 수 있는 #t[`option`] 타입입니다.

#part("optionE")

#part("오류 메시지를 담는 옵션 1")

#part("오류 메시지를 담는 옵션 2")

==== 파서를 만들기 위한 범용 조합기
#id("파서를 만들기 위한 범용 조합기")

#part("parser")

`p`가 0번 이상 나오기를 기대하는 (단계 인덱스) 파서입니다.

#part("many")

주어진 토큰 다음에 `p`가 오기를 기대하는 파서입니다.

#part("firstExpect")

특정 토큰 하나를 기대하는 파서입니다.

#part("expect")

==== Imp를 위한 재귀 하강 파서
#id("Imp를 위한 재귀 하강 파서")

#part("Imp를 위한 재귀 하강 파서 1")

#part("parseIdentifier")

숫자:

#part("parseNumber")

산술식 구문 분석

#part("parsePrimaryExp")

불리언 식 구문 분석:

#part("parseAtomicExp")

명령 구문 분석:

#part("parseSimpleCommand")

== 예제
#id("예제")

#part("eg₁")
]

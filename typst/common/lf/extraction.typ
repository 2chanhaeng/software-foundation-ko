// Extraction: Rocq에서 OCaml 추출하기: 여러 판이 함께 쓰는 본문. 판마다 이 함수를 부르는 장 파일이 있습니다:
// coq/lf/extraction.typ, lean/<권>/extraction.typ.
// 판이 제 것을 넣는 자리: #id("…")는 그 판의 레이블, #t[…]는 그 판이 달리 쓰는 인라인 코드,
// #part("…")는 그 판만의 블록 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *

#let extraction(id, t, part) = [
= #t("장 제목")[Extraction: Rocq에서 OCaml 추출하기]
#id("Extraction")

#part("Extraction 1")

#part("Extraction 2")

#part("Extraction 3")

#part("Extraction 4")

#part("Extraction 5")

#part("Extraction 6")

#part("Extraction 7")

#part("Extraction 8")

#part("Extraction 9")

#part("Extraction 10")

#part("Extraction 11")

#part("Extraction 12")

#part("Extraction 13")

#part("Extraction 14")

#part("Extraction 15")

#part("Extraction 16")

#part("Extraction 17")

#part("Extraction 18")

#part("Extraction 19")

그렇게 하면 심각한 혼란이 생길 수 있습니다! (왜 그럴까요?)

#part("Extraction 20")

#part("Extraction 21")

== 완전한 예제
#id("완전한 예제")

#part("완전한 예제 1")

#part("완전한 예제 2")

#part("완전한 예제 3")

#part("완전한 예제 4")

#part("완전한 예제 5")

#part("완전한 예제 6")

#part("완전한 예제 7")

#part("완전한 예제 8")

#part("완전한 예제 9")

#part("완전한 예제 10")

#part("완전한 예제 11")

#part("완전한 예제 12")

== 논의
#id("논의")

#part("논의 1")

== 더 나아가기
#id("더 나아가기")

#part("더 나아가기 1")

#part("더 나아가기 2")
]

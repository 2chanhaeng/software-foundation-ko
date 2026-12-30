// 장 의존 관계 (로드맵): 여러 판이 함께 쓰는 본문. 판마다 이 함수를 부르는 장 파일이 있습니다:
// coq/secf/roadmap.typ, lean/<권>/roadmap.typ.
// 판이 제 것을 넣는 자리: #id("…")는 그 판의 레이블, #t[…]는 그 판이 달리 쓰는 인라인 코드,
// #part("…")는 그 판만의 블록 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *

#let roadmap(id, t, part) = [
= 장 의존 관계 (로드맵)
#id("Roadmap")

#part("Roadmap 1")
]

// 장 의존 관계 (로드맵): 이 판의 몫. 본문은 /common/plf/roadmap.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/plf/roadmap.typ": roadmap
#show: chapter

#let ids = (
  "Roadmap": <plf-Roadmap>,
)

#let parts = (
  // Roadmap
  "Roadmap 1": [
#diagram(image("figures/roadmap.svg", alt: "2권 프로그래밍 언어 기초의 장 의존 관계도"))
],
)

#roadmap(..side(ids, parts))

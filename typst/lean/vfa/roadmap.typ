// 장 의존 관계 (로드맵): 이 판의 몫. 본문은 /common/vfa/roadmap.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/vfa/roadmap.typ": roadmap
#show: chapter

#let ids = (
  "Roadmap": <vfa-Roadmap>,
)

#let tokens = (:)

#let parts = (
  // Roadmap
  "Roadmap 1": [
#diagram(image("figures/roadmap.svg", alt: "소프트웨어 기초 Lean 판 3권의 장 의존 관계와 권장 학습 순서"))
],
)

#roadmap(..side(ids, parts, tokens: tokens))

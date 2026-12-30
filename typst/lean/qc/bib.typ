// Bib: 참고 문헌: 이 판의 몫. 본문은 /common/qc/bib.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/qc/bib.typ": bib
#show: chapter

#let ids = (
  "Bib": <qc-Bib>,
  "qc-Bib-Wadler-and_Blott_1989": <qc-Bib-Wadler-and_Blott_1989>,
)

#let tokens = (:)

#let parts = (
  // Bib
  "Bib 1": none,
)

#bib(..side(ids, parts, tokens: tokens))

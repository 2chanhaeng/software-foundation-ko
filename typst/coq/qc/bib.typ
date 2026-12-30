// Bib: 참고 문헌: 이 판의 몫. 본문은 /common/qc/bib.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/qc/bib.typ": bib
#show: chapter

#let ids = (
  "Bib": <qc-Bib>,
  "qc-Bib-Wadler-and_Blott_1989": <qc-Bib-Wadler-and_Blott_1989>,
)

#let parts = (
  // Bib
  "Bib 1": ```coq
(* 2026-08-24 10:31 *)
```,
)

#bib(..side(ids, parts))

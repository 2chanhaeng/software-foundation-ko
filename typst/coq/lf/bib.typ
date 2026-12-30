// Bib: 참고 문헌: 이 판의 몫. 본문은 /common/lf/bib.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/lf/bib.typ": bib
#show: chapter

#let ids = (
  "Bib": <lf-Bib>,
  "이 권에서 인용한 자료": <lf-Bib-lab553>,
  "lf-Bib-Bertot-2004": <lf-Bib-Bertot-2004>,
  "lf-Bib-Chlipala-2013": <lf-Bib-Chlipala-2013>,
  "lf-Bib-Lipovaca-2011": <lf-Bib-Lipovaca-2011>,
  "lf-Bib-O_27_Sullivan-2008": <lf-Bib-O_27_Sullivan-2008>,
  "lf-Bib-Pugh-1991": <lf-Bib-Pugh-1991>,
  "lf-Bib-S_f8_rensen-and_Urzyczyn_2006": <lf-Bib-S_f8_rensen-and_Urzyczyn_2006>,
  "lf-Bib-Wadler-2015": <lf-Bib-Wadler-2015>,
)

#let parts = (
  // Bib
  // 이 권에서 인용한 자료
  "이 권에서 인용한 자료 1": ```coq
(* 2026-08-24 09:55 *)
```,
)

#bib(..side(ids, parts))

// Bib: 참고 문헌: 이 판의 몫. 본문은 /common/plf/bib.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/plf/bib.typ": bib
#show: chapter

#let ids = (
  "Bib": <plf-Bib>,
  "이 권에서 인용한 자료": <plf-Bib-lab568>,
  "plf-Bib-Ahmed-2015": <plf-Bib-Ahmed-2015>,
  "plf-Bib-Aydemir-2008": <plf-Bib-Aydemir-2008>,
  "plf-Bib-Harper-2015": <plf-Bib-Harper-2015>,
  "plf-Bib-Mitchell-1996": <plf-Bib-Mitchell-1996>,
  "plf-Bib-Nipkow-2014": <plf-Bib-Nipkow-2014>,
  "plf-Bib-Pierce-2002": <plf-Bib-Pierce-2002>,
  "plf-Bib-Pugh-1991": <plf-Bib-Pugh-1991>,
  "plf-Bib-Winskel-1993": <plf-Bib-Winskel-1993>,
)

#let parts = (
  // Bib
  // 이 권에서 인용한 자료
  "이 권에서 인용한 자료 1": ```coq
(* 2026-08-24 09:57 *)
```,
)

#bib(..side(ids, parts))

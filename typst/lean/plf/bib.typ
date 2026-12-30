// Bib: 참고 문헌: 이 판의 몫. 본문은 /common/plf/bib.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/plf/bib.typ": bib
#show: chapter

#let ids = (
  "Bib": <plf-Bib>,
  "이 권에서 인용한 자료": <plf-Bib--1>,
  "plf-Bib-Ahmed-2015": <plf-Bib-Ahmed-2015>,
  "plf-Bib-Aydemir-2008": <plf-Bib-Aydemir-2008>,
  "plf-Bib-Harper-2015": <plf-Bib-Harper-2015>,
  "plf-Bib-Mitchell-1996": <plf-Bib-Mitchell-1996>,
  "plf-Bib-Nipkow-2014": <plf-Bib-Nipkow-2014>,
  "plf-Bib-Pierce-2002": <plf-Bib-Pierce-2002>,
  "plf-Bib-Pugh-1991": <plf-Bib-Pugh-1991>,
  "plf-Bib-Winskel-1993": <plf-Bib-Winskel-1993>,
)

#let tokens = (:)

#let parts = (
  // Bib
  // 이 권에서 인용한 자료
  "이 권에서 인용한 자료 1": none,
)

#bib(..side(ids, parts, tokens: tokens))

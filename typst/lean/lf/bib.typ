// Bib: 참고 문헌: 이 판의 몫. 본문은 /common/lf/bib.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/lf/bib.typ": bib
#show: chapter

#let ids = (
  "Bib": <lf-Bib>,
  "이 권에서 인용한 자료": <lf-Bib--1>,
  "lf-Bib-Bertot-2004": <lf-Bib-Bertot-2004>,
  "lf-Bib-Chlipala-2013": <lf-Bib-Chlipala-2013>,
  "lf-Bib-Lipovaca-2011": <lf-Bib-Lipovaca-2011>,
  "lf-Bib-O_27_Sullivan-2008": <lf-Bib-O_27_Sullivan-2008>,
  "lf-Bib-Pugh-1991": <lf-Bib-Pugh-1991>,
  "lf-Bib-S_f8_rensen-and_Urzyczyn_2006": <lf-Bib-S_f8_rensen-and_Urzyczyn_2006>,
  "lf-Bib-Wadler-2015": <lf-Bib-Wadler-2015>,
)

#let tokens = (:)

#let parts = (
  // Bib
  // 이 권에서 인용한 자료
  "이 권에서 인용한 자료 1": none,
)

#bib(..side(ids, parts, tokens: tokens))

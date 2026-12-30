// 후기: 이 판의 몫. 본문은 /common/plf/postscript.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/plf/postscript.typ": postscript
#show: chapter

#let ids = (
  "Postscript": <plf-Postscript>,
  "돌아보기": <plf-Postscript-lab557>,
  "둘러보기": <plf-Postscript-lab558>,
  "CompCert": <plf-Postscript-lab559>,
  "seL4": <plf-Postscript-lab560>,
  "CertiKOS": <plf-Postscript-lab561>,
  "Ironclad": <plf-Postscript-lab562>,
  "Verdi": <plf-Postscript-lab563>,
  "DeepSpec": <plf-Postscript-lab564>,
  "REMS": <plf-Postscript-lab565>,
  "그 밖의 프로젝트": <plf-Postscript-lab566>,
  "앞을 내다보기": <plf-Postscript-lab567>,
  "plf": <plf>,
  "Roadmap": <plf-Roadmap>,
  "plf-Bib-Winskel-1993": <plf-Bib-Winskel-1993>,
  "plf-Bib-Nipkow-2014": <plf-Bib-Nipkow-2014>,
  "plf-Bib-Pierce-2002": <plf-Bib-Pierce-2002>,
  "plf-Bib-Harper-2015": <plf-Bib-Harper-2015>,
  "plf-Bib-Mitchell-1996": <plf-Bib-Mitchell-1996>,
)

#let parts = (
  // Postscript
  // 돌아보기
  "돌아보기 1": [산업적 수준의 증명 보조기인 _Rocq_],
  // 둘러보기
  // CompCert
  // seL4
  // CertiKOS
  // Ironclad
  // Verdi
  // DeepSpec
  // REMS
  // 그 밖의 프로젝트
  // 앞을 내다보기
  "앞을 내다보기 1": ```coq
(* 2026-08-24 09:57 *)
```,
)

#postscript(..side(ids, parts))

// 후기: 이 판의 몫. 본문은 /common/plf/postscript.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/plf/postscript.typ": postscript
#show: chapter

#let ids = (
  "Postscript": <plf-Postscript>,
  "돌아보기": <plf-Postscript--1>,
  "둘러보기": <plf-Postscript--2>,
  "CompCert": <plf-Postscript--2-1>,
  "seL4": <plf-Postscript--2-2>,
  "CertiKOS": <plf-Postscript--2-3>,
  "Ironclad": <plf-Postscript--2-4>,
  "Verdi": <plf-Postscript--2-5>,
  "DeepSpec": <plf-Postscript--2-6>,
  "REMS": <plf-Postscript--2-7>,
  "그 밖의 프로젝트": <plf-Postscript--2-8>,
  "앞을 내다보기": <plf-Postscript--3>,
  "plf": <plf>,
  "Roadmap": <plf-Roadmap>,
  "plf-Bib-Winskel-1993": <plf-Bib-Winskel-1993>,
  "plf-Bib-Nipkow-2014": <plf-Bib-Nipkow-2014>,
  "plf-Bib-Pierce-2002": <plf-Bib-Pierce-2002>,
  "plf-Bib-Harper-2015": <plf-Bib-Harper-2015>,
  "plf-Bib-Mitchell-1996": <plf-Bib-Mitchell-1996>,
)

#let tokens = (:)

#let parts = (
  // Postscript
  // 돌아보기
  "돌아보기 1": [산업적 수준의 증명 보조기인 _Lean_],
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
  "앞을 내다보기 1": none,
)

#postscript(..side(ids, parts, tokens: tokens))

#import "/lib/sf.typ": *
#show: volume.with(
  id: "slf",
  title: [분리 논리 기초],
  authors: ("Arthur Charguéraud",),
  notes: [
    소프트웨어 기초 Lean 판 · 6권

    Software Foundations, Volume 6: Separation Logic Foundations, Lean으로 옮김

    원문 판: Version 3.1 (2026\-08\-24 10:10, Coq 9.0.0 or later) · 이 판의 Lean 코드: Lean 4.37.1

    이 권은 _Software Foundations in Lean_에 없는 권입니다. Coq(Rocq)로 쓴 원래 시리즈 _Software Foundations_의 6권을 이 한국어판에서 Lean으로 옮겼습니다. 원문이 쓰는 Coq 라이브러리 TLC는 옮기지 않았습니다. Lean 코드는 TLC 대신 Lean의 코어 라이브러리를 쓰고, TLC의 기능 가운데 코어에 없는 몇 가지는 이 판이 새로 쓴 작은 보조 모듈 `SLF.TLC`가 대신합니다. 본문은 원문을 AI(Claude)가 기계 번역한 것이고, Lean 코드는 원문의 Coq 코드를 바탕으로 이 판에서 새로 쓴 것입니다. 연습문제의 해답은 원문처럼 비워 두었습니다. 원저자들이 검토하거나 승인한 판이 아니며, 번역 오류가 있을 수 있으니 의심스러운 곳은 원문과 대조해 주세요.

    원문은 MIT 라이선스로 배포되며, 이 권도 원문을 존중해 원문과 같은 MIT 라이선스로 배포됩니다. 자세한 내용은 이 책 끝의 #link(<slf-License>)[라이선스] 장에 있습니다.
  ],
)

#include "roadmap.typ"
#include "preface.typ"
#include "basic.typ"
#include "repr.typ"
#include "hprop.typ"
#include "himpl.typ"
#include "triples.typ"
#include "rules.typ"
#include "wand.typ"
#include "wpsem.typ"
#include "wpgen.typ"
#include "wpsound.typ"
#include "affine.typ"
#include "arrays.typ"
#include "records.typ"
#include "postscript.typ"
#include "bib.typ"
#include "libsepreference.typ"
#include "libsepfmap.typ"
#include "libsepvar.typ"
#include "libsepsimpl.typ"
#include "libsepminimal.typ"
#include "license.typ"

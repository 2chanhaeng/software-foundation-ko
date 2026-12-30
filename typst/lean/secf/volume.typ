#import "/lib/sf.typ": *
#show: volume.with(
  id: "secf",
  title: [보안 기초],
  authors: ("Cătălin Hriţcu", "Yonghyun Kim"),
  notes: [
    소프트웨어 기초 Lean 판 · 7권

    Software Foundations, Volume 7: Security Foundations, Lean으로 옮김

    도움을 준 이들: Santiago Arranz Olmos, Gilles Barthe, Roberto Blanco, Lionel Blatter, Léon Ducruet, Sebastian Harwig, Benjamin C. Pierce, and Jérémy Thibault

    원문 판: Version 1.2 (2026\-08\-24 10:14, Rocq 9.0.0 or later) · 이 판의 Lean 코드: Lean 4.37.1

    이 권은 _Software Foundations in Lean_에 없는 권입니다. Coq(Rocq)로 쓴 원래 시리즈 _Software Foundations_의 7권을 이 한국어판에서 Lean으로 옮겼습니다. 본문은 원문을 AI(Claude)가 기계 번역한 것이고, Lean 코드는 원문의 Coq 코드를 바탕으로 이 판에서 새로 쓴 것입니다. 연습문제의 해답은 원문처럼 비워 두었습니다. 원저자들이 검토하거나 승인한 판이 아니며, 번역 오류가 있을 수 있으니 의심스러운 곳은 원문과 대조해 주세요.

    원문은 MIT 라이선스로 배포되며, 이 권도 원문을 존중해 원문과 같은 MIT 라이선스로 배포됩니다. 자세한 내용은 이 책 끝의 #link(<secf-License>)[라이선스] 장에 있습니다.
  ],
)

#include "roadmap.typ"
#include "preface.typ"
#include "noninterference.typ"
#include "staticifc.typ"
#include "specct.typ"
#include "postscript.typ"
#include "bib.typ"
#include "license.typ"

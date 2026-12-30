#import "/lib/sf.typ": *
#show: volume.with(
  id: "qc",
  title: [Plausible: Lean에서의 속성 기반 테스팅],
  authors: ("Leonidas Lampropoulos", "Benjamin C. Pierce"),
  notes: [
    소프트웨어 기초 Lean 판 · 4권

    Software Foundations, Volume 4: QuickChick: Property-Based Testing in Rocq, Lean으로 옮김

    원문 판: Version 2.1 (2026\-08\-24 10:31, Coq 9.0.0 or later) · 이 판의 Lean 코드: Lean 4.37.1, Plausible v4.37.0

    이 권은 _Software Foundations in Lean_에 없는 권입니다. Coq(Rocq)로 쓴 원래 시리즈 _Software Foundations_의 4권을 이 한국어판에서 Lean으로 옮겼습니다. 원문이 다루는 Rocq용 도구 QuickChick 대신 Lean의 속성 기반 테스팅 라이브러리 Plausible을 다루며, 두 도구가 다른 곳은 본문을 Lean과 Plausible에 맞게 고쳐 썼습니다. 원문의 QuickChickTool 장은 QuickChick의 명령줄 도구를 다루는데, Plausible에는 그런 도구가 없어 이 판에서 같은 일을 하는 도구 `qctool`을 Lean으로 만들어 옮겼습니다. 본문은 원문을 AI(Claude)가 기계 번역한 것이고, Lean 코드는 원문의 Coq 코드를 바탕으로 이 판에서 새로 쓴 것입니다. 연습문제의 해답은 원문처럼 비워 두었습니다. 원저자들이 검토하거나 승인한 판이 아니며, 번역 오류가 있을 수 있으니 의심스러운 곳은 원문과 대조해 주세요.

    원문은 MIT 라이선스로 배포되며, 이 권도 원문을 존중해 원문과 같은 MIT 라이선스로 배포됩니다. 이 권의 Lean 코드가 가져다 쓰는 라이브러리 Plausible은 Apache License 2.0으로 배포됩니다. 자세한 내용은 이 책 끝의 #link(<qc-License>)[라이선스] 장에 있습니다.
  ],
)

#include "preface.typ"
#include "introduction.typ"
#include "typeclasses.typ"
#include "qc.typ"
#include "timp.typ"
#include "quickchicktool.typ"
#include "quickchickinterface.typ"
#include "postscript.typ"
#include "bib.typ"
#include "license.typ"

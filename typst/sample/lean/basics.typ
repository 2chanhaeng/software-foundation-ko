// The Lean sample's chapter Basics: its side of the shared text
// (/sample/common/basics.typ): its labels, its spelling of the inline code
// the text names, and its own blocks.
#import "/lib/sf.typ": *
#import "/sample/common/basics.typ": basics
#show: chapter

#let ids = (
  "Basics": <lf-Basics>,
  "소개": <lf-Basics-intro>,
  "데이터와 함수": <lf-Basics-data>,
  "요일": <lf-Basics-days>,
  "연습문제": <lf-Basics-exercises>,
  "day": <lf-Basics-day>,
  "monday": <lf-Basics-monday>,
  "next_working_day": <lf-Basics-next_working_day>,
)

#let tokens = (
  "day": [`Day`],
  "monday": [`Day.monday`],
  "Compute": [`#eval`],
  "Admitted": [`sorry`],
  "next_working_day (next_working_day saturday)": [`nextWorkingDay (nextWorkingDay Day.saturday)`],
)

#let parts = (
  "intro": [
    이 장의 앞부분에서는 Lean이라는 함수형 프로그래밍 언어의 핵심 요소 몇 가지를 소개합니다.
  ],
  "day": include "snippets/basics/day.typ",
  "next_working_day": include "snippets/basics/next.typ",
  "eval": include "snippets/basics/eval.typ",
  "plus_id_exercise": include "snippets/basics/exercise.typ",
)

#basics(..side(ids, parts, tokens: tokens))

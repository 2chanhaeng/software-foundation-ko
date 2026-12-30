// The Rocq sample's chapter Basics: its side of the shared text
// (/sample/common/basics.typ). The text is written in this edition's
// words, so it gives no `tokens`: every token stands as written.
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

#let parts = (
  "intro": [
    이 장의 앞부분에서는 Rocq의 고유한 함수형 프로그래밍 언어인 _Gallina_의 핵심 요소 몇 가지를 소개합니다.
  ],
  "day": include "snippets/basics/day.typ",
  "next_working_day": include "snippets/basics/next.typ",
  "eval": include "snippets/basics/eval.typ",
  "plus_id_exercise": include "snippets/basics/exercise.typ",
)

#basics(..side(ids, parts))

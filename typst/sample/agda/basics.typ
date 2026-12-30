// The Agda sample's chapter Basics: its side of the shared text
// (/sample/common/basics.typ): its labels, its spelling of the inline code
// the text names, and its own blocks.
#import "/lib/sf.typ": *
#import "/sample/common/basics.typ": basics
#show: chapter
#let linked = link-table(read("basics.links.tsv"), name: "basics.links.tsv")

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
  "monday": [`monday`],
  "Compute": (body: [`C-c C-n`], batchim: false),
  "Admitted": [`{!!}`],
  "next_working_day (next_working_day saturday)": [`next-working-day (next-working-day saturday)`],
)

#let parts = (
  "intro": [
    이 장의 앞부분에서는 Agda로 함수형 프로그램을 쓰는 데 필요한 핵심 요소 몇 가지를 소개합니다. Agda에는 따로 평가 명령이 없어서, 식의 값은 편집기에서 `C-c C-n`(정규화)으로 봅니다.
  ],
  "day": linked("day")[
```agda
data Day : Set where
  monday tuesday wednesday thursday friday saturday sunday : Day
```
  ],
  "next_working_day": linked("next")[
```agda
next-working-day : Day → Day
next-working-day monday    = tuesday
next-working-day tuesday   = wednesday
next-working-day wednesday = thursday
next-working-day thursday  = friday
next-working-day friday    = monday
next-working-day saturday  = monday
next-working-day sunday    = monday
```
  ],
  "eval": [
```agda
-- C-c C-n: next-working-day friday
```

#output(severity: "information", ```
monday
```)
  ],
  "plus_id_exercise": [
```agda
plus-id-exercise : ∀ (n m o : ℕ) → n ≡ m → m ≡ o → n + m ≡ m + o
plus-id-exercise n m o p q = {!!}
```
  ],
)

#basics(..side(ids, parts, tokens: tokens))

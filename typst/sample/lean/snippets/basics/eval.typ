#import "/lib/sf.typ": *
#let linked = link-table(read("links.tsv"), name: "basics/links.tsv")

#linked("eval")[
```lean
-- nextWorkingDay 를 금요일에 적용합니다.
#eval nextWorkingDay Day.friday
```
]

#output(severity: "information", ```
Day.monday
```)

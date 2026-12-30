#import "/lib/sf.typ": *
#let linked = link-table(read("links.tsv"), name: "basics/links.tsv")

#linked("day")[
```coq
Inductive day : Type :=
  | monday
  | tuesday
  | wednesday
  | thursday
  | friday
  | saturday
  | sunday.
```
]

#import "/lib/sf.typ": *
#let linked = link-table(read("links.tsv"), name: "basics/links.tsv")

#linked("eval")[
```coq
(* next_working_day 를 금요일에 적용합니다. *)
Compute (next_working_day friday).
(* ==> monday : day *)
```
]

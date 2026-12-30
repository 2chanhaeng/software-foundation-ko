#import "/lib/sf.typ": *
#let linked = link-table(read("links.tsv"), name: "basics/links.tsv")

#linked("next")[
```coq
Definition next_working_day (d:day) : day :=
  match d with
  | monday    ⇒ tuesday
  | tuesday   ⇒ wednesday
  | wednesday ⇒ thursday
  | thursday  ⇒ friday
  | friday    ⇒ monday
  | saturday  ⇒ monday
  | sunday    ⇒ monday
  end.
```
]

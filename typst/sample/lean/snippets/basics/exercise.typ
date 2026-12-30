#import "/lib/sf.typ": *
#let linked = link-table(read("links.tsv"), name: "basics/links.tsv")

```lean
theorem plus_id_exercise (n m o : Nat) :
    n = m → m = o → n + m = m + o := by
  sorry
```

#linked("check")[
```lean
#check Nat.mul_zero
-- Nat.mul_zero (n : Nat) : n * 0 = 0
#check (Nat → Nat)
```
]

#output(severity: "error", ```
unknown identifier 'plus_id_exercise'
```)

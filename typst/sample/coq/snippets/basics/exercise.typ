#import "/lib/sf.typ": *
#let linked = link-table(read("links.tsv"), name: "basics/links.tsv")

```coq
Theorem plus_id_exercise : ∀ n m o : nat,
  n = m → m = o → n + m = m + o.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

#linked("check")[
```coq
Check mult_n_O.
(* ===> forall n : nat, 0 = n * 0 *)
Check (nat → nat).
```
]

/-!
The identifier links of the Coq blocks of `SECF.Noninterference`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace SECF.Noninterference.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
def	0	secure_f	coq-Noninterference-secure_f
def	0	pi	coq-Noninterference-pi_3a_1
def	0	si	coq-Noninterference-si_3a_2
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	pi	#coq-Noninterference-pi_3a_1
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	pi	#coq-Noninterference-pi_3a_1
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	si	#coq-Noninterference-si_3a_2
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	broken_sec_def	coq-Noninterference-broken_sec_def
def	0	f	coq-Noninterference-f_3a_3
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	pi	coq-Noninterference-pi_3a_4
def	0	si	coq-Noninterference-si_3a_5
ref	0	fst	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#fst
ref	0	f	#coq-Noninterference-f_3a_3
ref	0	pi	#coq-Noninterference-pi_3a_4
ref	0	si	#coq-Noninterference-si_3a_5
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	si	#coq-Noninterference-si_3a_5
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	example_secure_f	coq-Noninterference-example_secure_f
ref	0	secure_f	#coq-Noninterference-secure_f
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
def	0	broken_sec_def_rejects_secure_f	coq-Noninterference-broken_sec_def_rejects_secure_f
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	broken_sec_def	#coq-Noninterference-broken_sec_def
ref	0	secure_f	#coq-Noninterference-secure_f
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	insecure_f	coq-Noninterference-insecure_f
def	0	pi	coq-Noninterference-pi_3a_6
def	0	si	coq-Noninterference-si_3a_7
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	si	#coq-Noninterference-si_3a_7
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	pi	#coq-Noninterference-pi_3a_6
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	si	#coq-Noninterference-si_3a_7
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	broken_sec_def_accepts_insecure_f	coq-Noninterference-broken_sec_def_accepts_insecure_f
ref	0	broken_sec_def	#coq-Noninterference-broken_sec_def
ref	0	insecure_f	#coq-Noninterference-insecure_f
ref	0	broken_sec_def	#coq-Noninterference-broken_sec_def
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	noninterferent	coq-Noninterference-noninterferent
def	0	PI	coq-Noninterference-PI_3a_8
def	0	SI	coq-Noninterference-SI_3a_9
def	0	PO	coq-Noninterference-PO_3a_10
def	0	SO	coq-Noninterference-SO_3a_11
def	0	f	coq-Noninterference-f_3a_12
ref	0	PI	#coq-Noninterference-PI_3a_8
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	SI	#coq-Noninterference-SI_3a_9
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	PO	#coq-Noninterference-PO_3a_10
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	SO	#coq-Noninterference-SO_3a_11
def	0	pi	coq-Noninterference-pi_3a_13
ref	0	PI	#coq-Noninterference-PI_3a_8
def	0	si₁	coq-Noninterference-si1_3a_14
def	0	si₂	coq-Noninterference-si2_3a_15
ref	0	SI	#coq-Noninterference-SI_3a_9
ref	0	fst	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#fst
ref	0	f	#coq-Noninterference-f_3a_12
ref	0	pi	#coq-Noninterference-pi_3a_13
ref	0	si₁	#coq-Noninterference-si1_3a_14
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	fst	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#fst
ref	0	f	#coq-Noninterference-f_3a_12
ref	0	pi	#coq-Noninterference-pi_3a_13
ref	0	si₂	#coq-Noninterference-si2_3a_15
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	noninterferent_secure_f	coq-Noninterference-noninterferent_secure_f
ref	0	noninterferent	#coq-Noninterference-noninterferent
ref	0	secure_f	#coq-Noninterference-secure_f
ref	0	noninterferent	#coq-Noninterference-noninterferent
ref	0	secure_f	#coq-Noninterference-secure_f
def	0	interferent_insecure_f	coq-Noninterference-interferent_insecure_f
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	noninterferent	#coq-Noninterference-noninterferent
ref	0	insecure_f	#coq-Noninterference-insecure_f
ref	0	noninterferent	#coq-Noninterference-noninterferent
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	less_obvious_f₁	coq-Noninterference-less_obvious_f1
def	0	pi	coq-Noninterference-pi_3a_16
def	0	si	coq-Noninterference-si_3a_17
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	si	#coq-Noninterference-si_3a_17
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	pi	#coq-Noninterference-pi_3a_16
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	si	#coq-Noninterference-si_3a_17
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	noninterferent_less_obvious_f₁	coq-Noninterference-noninterferent_less_obvious_f1
ref	0	noninterferent	#coq-Noninterference-noninterferent
ref	0	less_obvious_f₁	#coq-Noninterference-less_obvious_f1
ref	0	noninterferent	#coq-Noninterference-noninterferent
ref	0	less_obvious_f₁	#coq-Noninterference-less_obvious_f1
ref	0	mult_n_O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#mult_n_O
ref	0	mult_n_O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#mult_n_O
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	less_obvious_f₂	coq-Noninterference-less_obvious_f2
def	0	pi	coq-Noninterference-pi_3a_18
def	0	si	coq-Noninterference-si_3a_19
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	si	#coq-Noninterference-si_3a_19
ref	0	=?	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	si	#coq-Noninterference-si_3a_19
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	pi	#coq-Noninterference-pi_3a_18
ref	0	pi	#coq-Noninterference-pi_3a_18
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	pi	#coq-Noninterference-pi_3a_18
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	si	#coq-Noninterference-si_3a_19
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
def	0	po_equal_pi_f₂	coq-Noninterference-po_equal_pi_f2
def	0	si	coq-Noninterference-si_3a_20
def	0	pi	coq-Noninterference-pi_3a_21
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	si	#coq-Noninterference-si_3a_20
ref	0	=?	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	si	#coq-Noninterference-si_3a_20
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	pi	#coq-Noninterference-pi_3a_21
ref	0	pi	#coq-Noninterference-pi_3a_21
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	pi	#coq-Noninterference-pi_3a_21
ref	0	=?	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	Nat.eqb_eq	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#Nat.eqb_eq
ref	0	plus_n_O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#plus_n_O
def	0	noninterferent_less_obvious_f₂	coq-Noninterference-noninterferent_less_obvious_f2
ref	0	noninterferent	#coq-Noninterference-noninterferent
ref	0	less_obvious_f₂	#coq-Noninterference-less_obvious_f2
ref	0	noninterferent	#coq-Noninterference-noninterferent
ref	0	less_obvious_f₂	#coq-Noninterference-less_obvious_f2
ref	0	po_equal_pi_f₂	#coq-Noninterference-po_equal_pi_f2
ref	0	po_equal_pi_f₂	#coq-Noninterference-po_equal_pi_f2
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	less_obvious_f₃	coq-Noninterference-less_obvious_f3
def	0	pi	coq-Noninterference-pi_3a_22
def	0	si	coq-Noninterference-si_3a_23
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	si	#coq-Noninterference-si_3a_23
ref	0	=?	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	pi	#coq-Noninterference-pi_3a_22
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	si	#coq-Noninterference-si_3a_23
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
def	0	interferent_less_obvious_f₃	coq-Noninterference-interferent_less_obvious_f3
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	noninterferent	#coq-Noninterference-noninterferent
ref	0	less_obvious_f₃	#coq-Noninterference-less_obvious_f3
ref	0	noninterferent	#coq-Noninterference-noninterferent
ref	0	less_obvious_f₃	#coq-Noninterference-less_obvious_f3
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	obvious_f₁	coq-Noninterference-obvious_f1
def	0	pi	coq-Noninterference-pi_3a_24
def	0	si	coq-Noninterference-si_3a_25
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
def	0	prove_or_disprove_obvious_f₁	coq-Noninterference-prove_or_disprove_obvious_f1
ref	0	noninterferent	#coq-Noninterference-noninterferent
ref	0	obvious_f₁	#coq-Noninterference-obvious_f1
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	noninterferent	#coq-Noninterference-noninterferent
ref	0	obvious_f₁	#coq-Noninterference-obvious_f1
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
def	0	obvious_f₂	coq-Noninterference-obvious_f2
def	0	pi	coq-Noninterference-pi_3a_26
def	0	si	coq-Noninterference-si_3a_27
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	pi	#coq-Noninterference-pi_3a_26
ref	0	+(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	si	#coq-Noninterference-si_3a_27
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	pi	#coq-Noninterference-pi_3a_26
ref	0	)+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	si	#coq-Noninterference-si_3a_27
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
def	0	prove_or_disprove_obvious_f₂	coq-Noninterference-prove_or_disprove_obvious_f2
ref	0	noninterferent	#coq-Noninterference-noninterferent
ref	0	obvious_f₂	#coq-Noninterference-obvious_f2
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	noninterferent	#coq-Noninterference-noninterferent
ref	0	obvious_f₂	#coq-Noninterference-obvious_f2
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
def	0	less_obvious_f₄	coq-Noninterference-less_obvious_f4
def	0	pi	coq-Noninterference-pi_3a_28
def	0	si	coq-Noninterference-si_3a_29
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	si	#coq-Noninterference-si_3a_29
ref	0	=?	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	si	#coq-Noninterference-si_3a_29
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	pi	#coq-Noninterference-pi_3a_28
ref	0	pi	#coq-Noninterference-pi_3a_28
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	pi	#coq-Noninterference-pi_3a_28
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	si	#coq-Noninterference-si_3a_29
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
def	0	prove_or_disprove_less_obvious_f₄	coq-Noninterference-prove_or_disprove_less_obvious_f4
ref	0	noninterferent	#coq-Noninterference-noninterferent
ref	0	less_obvious_f₄	#coq-Noninterference-less_obvious_f4
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	noninterferent	#coq-Noninterference-noninterferent
ref	0	less_obvious_f₄	#coq-Noninterference-less_obvious_f4
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
def	0	less_obvious_f₅	coq-Noninterference-less_obvious_f5
def	0	pi	coq-Noninterference-pi_3a_30
def	0	si	coq-Noninterference-si_3a_31
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	si	#coq-Noninterference-si_3a_31
ref	0	=?	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	si	#coq-Noninterference-si_3a_31
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	pi	#coq-Noninterference-pi_3a_30
ref	0	pi	#coq-Noninterference-pi_3a_30
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	pi	#coq-Noninterference-pi_3a_30
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	si	#coq-Noninterference-si_3a_31
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
def	0	prove_or_disprove_less_obvious_f₅	coq-Noninterference-prove_or_disprove_less_obvious_f5
ref	0	noninterferent	#coq-Noninterference-noninterferent
ref	0	less_obvious_f₅	#coq-Noninterference-less_obvious_f5
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	noninterferent	#coq-Noninterference-noninterferent
ref	0	less_obvious_f₅	#coq-Noninterference-less_obvious_f5
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
def	0	less_obvious_f₆	coq-Noninterference-less_obvious_f6
def	0	pi	coq-Noninterference-pi_3a_32
def	0	si	coq-Noninterference-si_3a_33
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	Nat.ltb	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#Nat.ltb
ref	0	si	#coq-Noninterference-si_3a_33
ref	0	pi	#coq-Noninterference-pi_3a_32
ref	0	pi	#coq-Noninterference-pi_3a_32
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	pi	#coq-Noninterference-pi_3a_32
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	si	#coq-Noninterference-si_3a_33
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
def	0	prove_or_disprove_less_obvious_f₆	coq-Noninterference-prove_or_disprove_less_obvious_f6
ref	0	noninterferent	#coq-Noninterference-noninterferent
ref	0	less_obvious_f₆	#coq-Noninterference-less_obvious_f6
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	noninterferent	#coq-Noninterference-noninterferent
ref	0	less_obvious_f₆	#coq-Noninterference-less_obvious_f6
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
def	0	less_obvious_f₇	coq-Noninterference-less_obvious_f7
def	0	pi	coq-Noninterference-pi_3a_34
def	0	si	coq-Noninterference-si_3a_35
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	si	#coq-Noninterference-si_3a_35
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	pi	#coq-Noninterference-pi_3a_34
ref	0	=?	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	si	#coq-Noninterference-si_3a_35
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	pi	#coq-Noninterference-pi_3a_34
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	pi	#coq-Noninterference-pi_3a_34
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	si	#coq-Noninterference-si_3a_35
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
def	0	prove_or_disprove_less_obvious_f₇	coq-Noninterference-prove_or_disprove_less_obvious_f7
ref	0	noninterferent	#coq-Noninterference-noninterferent
ref	0	less_obvious_f₇	#coq-Noninterference-less_obvious_f7
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	noninterferent	#coq-Noninterference-noninterferent
ref	0	less_obvious_f₇	#coq-Noninterference-less_obvious_f7
"#

/-- Links of the Coq block `(links := 22)`. -/
def b22 : String := r#"
def	0	noninterferent_diff_si	coq-Noninterference-noninterferent_diff_si
def	0	PI	coq-Noninterference-PI_3a_36
def	0	SI	coq-Noninterference-SI_3a_37
def	0	PO	coq-Noninterference-PO_3a_38
def	0	SO	coq-Noninterference-SO_3a_39
def	0	f	coq-Noninterference-f_3a_40
ref	0	PI	#coq-Noninterference-PI_3a_36
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	SI	#coq-Noninterference-SI_3a_37
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	PO	#coq-Noninterference-PO_3a_38
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	SO	#coq-Noninterference-SO_3a_39
def	0	pi	coq-Noninterference-pi_3a_41
ref	0	PI	#coq-Noninterference-PI_3a_36
def	0	si₁	coq-Noninterference-si1_3a_42
def	0	si₂	coq-Noninterference-si2_3a_43
ref	0	SI	#coq-Noninterference-SI_3a_37
ref	0	si₁	#coq-Noninterference-si1_3a_42
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	si₂	#coq-Noninterference-si2_3a_43
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	fst	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#fst
ref	0	f	#coq-Noninterference-f_3a_40
ref	0	pi	#coq-Noninterference-pi_3a_41
ref	0	si₁	#coq-Noninterference-si1_3a_42
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	fst	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#fst
ref	0	f	#coq-Noninterference-f_3a_40
ref	0	pi	#coq-Noninterference-pi_3a_41
ref	0	si₂	#coq-Noninterference-si2_3a_43
"#

/-- Links of the Coq block `(links := 23)`. -/
def b23 : String := r#"
def	0	noninterferent_diff_si_same	coq-Noninterference-noninterferent_diff_si_same
def	0	f	coq-Noninterference-f_3a_44
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	noninterferent_diff_si	#coq-Noninterference-noninterferent_diff_si
ref	0	f	#coq-Noninterference-f_3a_44
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	noninterferent	#coq-Noninterference-noninterferent
ref	0	f	#coq-Noninterference-f_3a_44
"#

/-- Links of the Coq block `(links := 24)`. -/
def b24 : String := r#"
def	0	too_strong_sec_def	coq-Noninterference-too_strong_sec_def
def	0	PI	coq-Noninterference-PI_3a_45
def	0	SI	coq-Noninterference-SI_3a_46
def	0	PO	coq-Noninterference-PO_3a_47
def	0	SO	coq-Noninterference-SO_3a_48
def	0	f	coq-Noninterference-f_3a_49
ref	0	PI	#coq-Noninterference-PI_3a_45
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	SI	#coq-Noninterference-SI_3a_46
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	PO	#coq-Noninterference-PO_3a_47
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	SO	#coq-Noninterference-SO_3a_48
def	0	pi₁	coq-Noninterference-pi1_3a_50
def	0	pi₂	coq-Noninterference-pi2_3a_51
ref	0	PI	#coq-Noninterference-PI_3a_45
def	0	si₁	coq-Noninterference-si1_3a_52
def	0	si₂	coq-Noninterference-si2_3a_53
ref	0	SI	#coq-Noninterference-SI_3a_46
ref	0	fst	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#fst
ref	0	f	#coq-Noninterference-f_3a_49
ref	0	pi₁	#coq-Noninterference-pi1_3a_50
ref	0	si₁	#coq-Noninterference-si1_3a_52
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	fst	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#fst
ref	0	f	#coq-Noninterference-f_3a_49
ref	0	pi₂	#coq-Noninterference-pi2_3a_51
ref	0	si₂	#coq-Noninterference-si2_3a_53
"#

/-- Links of the Coq block `(links := 25)`. -/
def b25 : String := r#"
def	0	secure_f_rejected_again	coq-Noninterference-secure_f_rejected_again
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	too_strong_sec_def	#coq-Noninterference-too_strong_sec_def
ref	0	secure_f	#coq-Noninterference-secure_f
ref	0	too_strong_sec_def	#coq-Noninterference-too_strong_sec_def
ref	0	secure_f	#coq-Noninterference-secure_f
"#

/-- Links of the Coq block `(links := 26)`. -/
def b26 : String := r#"
def	0	splittable	coq-Noninterference-splittable
def	0	PI	coq-Noninterference-PI_3a_54
def	0	SI	coq-Noninterference-SI_3a_55
def	0	PO	coq-Noninterference-PO_3a_56
def	0	SO	coq-Noninterference-SO_3a_57
def	0	f	coq-Noninterference-f_3a_58
ref	0	PI	#coq-Noninterference-PI_3a_54
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	SI	#coq-Noninterference-SI_3a_55
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	PO	#coq-Noninterference-PO_3a_56
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	SO	#coq-Noninterference-SO_3a_57
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	pf	coq-Noninterference-pf_3a_59
ref	0	PI	#coq-Noninterference-PI_3a_54
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	PO	#coq-Noninterference-PO_3a_56
def	0	sf	coq-Noninterference-sf_3a_60
ref	0	PI	#coq-Noninterference-PI_3a_54
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	SI	#coq-Noninterference-SI_3a_55
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	SO	#coq-Noninterference-SO_3a_57
ref	0	),	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	pi	coq-Noninterference-pi_3a_61
def	0	si	coq-Noninterference-si_3a_62
ref	0	f	#coq-Noninterference-f_3a_58
ref	0	pi	#coq-Noninterference-pi_3a_61
ref	0	si	#coq-Noninterference-si_3a_62
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	pf	#coq-Noninterference-pf_3a_59
ref	0	pi	#coq-Noninterference-pi_3a_61
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	sf	#coq-Noninterference-sf_3a_60
ref	0	pi	#coq-Noninterference-pi_3a_61
ref	0	si	#coq-Noninterference-si_3a_62
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
"#

/-- Links of the Coq block `(links := 27)`. -/
def b27 : String := r#"
def	0	splittable_noninterferent	coq-Noninterference-splittable_noninterferent
def	0	PI	coq-Noninterference-PI_3a_63
def	0	SI	coq-Noninterference-SI_3a_64
def	0	PO	coq-Noninterference-PO_3a_65
def	0	SO	coq-Noninterference-SO_3a_66
def	0	f	coq-Noninterference-f_3a_67
ref	0	PI	#coq-Noninterference-PI_3a_63
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	SI	#coq-Noninterference-SI_3a_64
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	PO	#coq-Noninterference-PO_3a_65
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	SO	#coq-Noninterference-SO_3a_66
ref	0	splittable	#coq-Noninterference-splittable
ref	0	f	#coq-Noninterference-f_3a_67
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	noninterferent	#coq-Noninterference-noninterferent
ref	0	f	#coq-Noninterference-f_3a_67
ref	0	splittable	#coq-Noninterference-splittable
ref	0	noninterferent	#coq-Noninterference-noninterferent
"#

/-- Links of the Coq block `(links := 28)`. -/
def b28 : String := r#"
def	0	noninterferent_splittable	coq-Noninterference-noninterferent_splittable
def	0	PI	coq-Noninterference-PI_3a_68
def	0	SI	coq-Noninterference-SI_3a_69
def	0	PO	coq-Noninterference-PO_3a_70
def	0	SO	coq-Noninterference-SO_3a_71
def	0	some_si	coq-Noninterference-some_si_3a_72
ref	0	SI	#coq-Noninterference-SI_3a_69
def	0	f	coq-Noninterference-f_3a_73
ref	0	PI	#coq-Noninterference-PI_3a_68
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	SI	#coq-Noninterference-SI_3a_69
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	PO	#coq-Noninterference-PO_3a_70
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	SO	#coq-Noninterference-SO_3a_71
ref	0	noninterferent	#coq-Noninterference-noninterferent
ref	0	f	#coq-Noninterference-f_3a_73
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	splittable	#coq-Noninterference-splittable
ref	0	f	#coq-Noninterference-f_3a_73
ref	0	splittable	#coq-Noninterference-splittable
ref	0	noninterferent	#coq-Noninterference-noninterferent
def	0	pi	coq-Noninterference-pi_3a_74
ref	0	fst	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#fst
ref	0	pi	#coq-Noninterference-pi_3a_74
def	0	pi	coq-Noninterference-pi_3a_76
def	0	si	coq-Noninterference-si_3a_77
ref	0	snd	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#snd
ref	0	pi	#coq-Noninterference-pi_3a_76
ref	0	si	#coq-Noninterference-si_3a_77
"#

/-- Links of the Coq block `(links := 29)`. -/
def b29 : String := r#"
def	0	sme	coq-Noninterference-sme
def	0	PI	coq-Noninterference-PI_3a_80
def	0	SI	coq-Noninterference-SI_3a_81
def	0	PO	coq-Noninterference-PO_3a_82
def	0	SO	coq-Noninterference-SO_3a_83
def	0	some_si	coq-Noninterference-some_si_3a_84
ref	0	SI	#coq-Noninterference-SI_3a_81
def	0	f	coq-Noninterference-f_3a_85
ref	0	PI	#coq-Noninterference-PI_3a_80
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	SI	#coq-Noninterference-SI_3a_81
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	PO	#coq-Noninterference-PO_3a_82
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	SO	#coq-Noninterference-SO_3a_83
ref	0	PI	#coq-Noninterference-PI_3a_80
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	SI	#coq-Noninterference-SI_3a_81
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	PO	#coq-Noninterference-PO_3a_82
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	SO	#coq-Noninterference-SO_3a_83
def	0	pi	coq-Noninterference-pi_3a_86
def	0	si	coq-Noninterference-si_3a_87
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	fst	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#fst
ref	0	f	#coq-Noninterference-f_3a_85
ref	0	pi	#coq-Noninterference-pi_3a_86
ref	0	some_si	#coq-Noninterference-some_si_3a_84
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	snd	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#snd
ref	0	f	#coq-Noninterference-f_3a_85
ref	0	pi	#coq-Noninterference-pi_3a_86
ref	0	si	#coq-Noninterference-si_3a_87
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
"#

/-- Links of the Coq block `(links := 30)`. -/
def b30 : String := r#"
def	0	noninterferent_sme	coq-Noninterference-noninterferent_sme
def	0	PI	coq-Noninterference-PI_3a_88
def	0	SI	coq-Noninterference-SI_3a_89
def	0	PO	coq-Noninterference-PO_3a_90
def	0	SO	coq-Noninterference-SO_3a_91
def	0	some_si	coq-Noninterference-some_si_3a_92
ref	0	SI	#coq-Noninterference-SI_3a_89
def	0	f	coq-Noninterference-f_3a_93
ref	0	PI	#coq-Noninterference-PI_3a_88
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	SI	#coq-Noninterference-SI_3a_89
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	PO	#coq-Noninterference-PO_3a_90
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	SO	#coq-Noninterference-SO_3a_91
ref	0	noninterferent	#coq-Noninterference-noninterferent
ref	0	sme	#coq-Noninterference-sme
ref	0	some_si	#coq-Noninterference-some_si_3a_92
ref	0	f	#coq-Noninterference-f_3a_93
"#

/-- Links of the Coq block `(links := 31)`. -/
def b31 : String := r#"
def	0	transparent_sme	coq-Noninterference-transparent_sme
def	0	PI	coq-Noninterference-PI_3a_94
def	0	SI	coq-Noninterference-SI_3a_95
def	0	PO	coq-Noninterference-PO_3a_96
def	0	SO	coq-Noninterference-SO_3a_97
def	0	some_si	coq-Noninterference-some_si_3a_98
ref	0	SI	#coq-Noninterference-SI_3a_95
def	0	f	coq-Noninterference-f_3a_99
ref	0	PI	#coq-Noninterference-PI_3a_94
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	SI	#coq-Noninterference-SI_3a_95
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	PO	#coq-Noninterference-PO_3a_96
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	SO	#coq-Noninterference-SO_3a_97
ref	0	noninterferent	#coq-Noninterference-noninterferent
ref	0	f	#coq-Noninterference-f_3a_99
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	pi	coq-Noninterference-pi_3a_100
def	0	si	coq-Noninterference-si_3a_101
ref	0	f	#coq-Noninterference-f_3a_99
ref	0	pi	#coq-Noninterference-pi_3a_100
ref	0	si	#coq-Noninterference-si_3a_101
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	sme	#coq-Noninterference-sme
ref	0	some_si	#coq-Noninterference-some_si_3a_98
ref	0	f	#coq-Noninterference-f_3a_99
ref	0	pi	#coq-Noninterference-pi_3a_100
ref	0	si	#coq-Noninterference-si_3a_101
ref	0	noninterferent	#coq-Noninterference-noninterferent
ref	0	sme	#coq-Noninterference-sme
"#

/-- Links of the Coq block `(links := 32)`. -/
def b32 : String := r#"
def	0	example1_sme_insecure_f	coq-Noninterference-example1_sme_insecure_f
ref	0	sme	#coq-Noninterference-sme
ref	0	insecure_f	#coq-Noninterference-insecure_f
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
def	0	example2_sme_insecure_f	coq-Noninterference-example2_sme_insecure_f
ref	0	sme	#coq-Noninterference-sme
ref	0	insecure_f	#coq-Noninterference-insecure_f
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
def	0	example3_sme_insecure_f	coq-Noninterference-example3_sme_insecure_f
ref	0	sme	#coq-Noninterference-sme
ref	0	insecure_f	#coq-Noninterference-insecure_f
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
"#

/-- Links of the Coq block `(links := 33)`. -/
def b33 : String := r#"
def	0	constant_sme_insecure_f	coq-Noninterference-constant_sme_insecure_f
def	0	pi	coq-Noninterference-pi_3a_102
def	0	si	coq-Noninterference-si_3a_103
ref	0	fst	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#fst
ref	0	sme	#coq-Noninterference-sme
ref	0	insecure_f	#coq-Noninterference-insecure_f
ref	0	pi	#coq-Noninterference-pi_3a_102
ref	0	si	#coq-Noninterference-si_3a_103
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	sme	#coq-Noninterference-sme
ref	0	insecure_f	#coq-Noninterference-insecure_f
"#

/-- Links of the Coq block `(links := 34)`. -/
def b34 : String := r#"
def	0	another_insecure_f	coq-Noninterference-another_insecure_f
def	0	pi	coq-Noninterference-pi_3a_104
def	0	si	coq-Noninterference-si_3a_105
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	pi	#coq-Noninterference-pi_3a_104
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	si	#coq-Noninterference-si_3a_105
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	pi	#coq-Noninterference-pi_3a_104
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	si	#coq-Noninterference-si_3a_105
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
def	0	sme_another_insecure_f	coq-Noninterference-sme_another_insecure_f
def	0	pi	coq-Noninterference-pi_3a_106
def	0	si	coq-Noninterference-si_3a_107
ref	0	sme	#coq-Noninterference-sme
ref	0	another_insecure_f	#coq-Noninterference-another_insecure_f
ref	0	pi	#coq-Noninterference-pi_3a_106
ref	0	si	#coq-Noninterference-si_3a_107
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	pi	#coq-Noninterference-pi_3a_106
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	pi	#coq-Noninterference-pi_3a_106
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	si	#coq-Noninterference-si_3a_107
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	sme	#coq-Noninterference-sme
ref	0	another_insecure_f	#coq-Noninterference-another_insecure_f
ref	0	plus_n_O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#plus_n_O
"#

/-- Links of the Coq block `(links := 35)`. -/
def b35 : String := r#"
def	0	another_insecure_f₂	coq-Noninterference-another_insecure_f2
def	0	pi	coq-Noninterference-pi_3a_108
def	0	si	coq-Noninterference-si_3a_109
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	si	#coq-Noninterference-si_3a_109
ref	0	=?	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	pi	#coq-Noninterference-pi_3a_108
ref	0	pi	#coq-Noninterference-pi_3a_108
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	pi	#coq-Noninterference-pi_3a_108
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	si	#coq-Noninterference-si_3a_109
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
def	0	sme_another_insecure_f₂	coq-Noninterference-sme_another_insecure_f2
def	0	pi	coq-Noninterference-pi_3a_110
def	0	si	coq-Noninterference-si_3a_111
ref	0	sme	#coq-Noninterference-sme
ref	0	another_insecure_f₂	#coq-Noninterference-another_insecure_f2
ref	0	pi	#coq-Noninterference-pi_3a_110
ref	0	si	#coq-Noninterference-si_3a_111
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	pi	#coq-Noninterference-pi_3a_110
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	pi	#coq-Noninterference-pi_3a_110
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	si	#coq-Noninterference-si_3a_111
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
"#

/-- Links of the Coq block `(links := 36)`. -/
def b36 : String := r#"
def	0	another_insecure_f₃	coq-Noninterference-another_insecure_f3
def	0	pi	coq-Noninterference-pi_3a_112
def	0	si	coq-Noninterference-si_3a_113
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	si	#coq-Noninterference-si_3a_113
ref	0	=?	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	pi	#coq-Noninterference-pi_3a_112
ref	0	si	#coq-Noninterference-si_3a_113
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	pi	#coq-Noninterference-pi_3a_112
ref	0	pi	#coq-Noninterference-pi_3a_112
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	pi	#coq-Noninterference-pi_3a_112
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	si	#coq-Noninterference-si_3a_113
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
def	0	sme_another_insecure_f₃	coq-Noninterference-sme_another_insecure_f3
def	0	pi	coq-Noninterference-pi_3a_114
def	0	si	coq-Noninterference-si_3a_115
ref	0	sme	#coq-Noninterference-sme
ref	0	another_insecure_f₃	#coq-Noninterference-another_insecure_f3
ref	0	pi	#coq-Noninterference-pi_3a_114
ref	0	si	#coq-Noninterference-si_3a_115
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	pi	#coq-Noninterference-pi_3a_114
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	pi	#coq-Noninterference-pi_3a_114
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	si	#coq-Noninterference-si_3a_115
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
"#

/-- Links of the Coq block `(links := 37)`. -/
def b37 : String := r#"
def	0	sme_correct_so	coq-Noninterference-sme_correct_so
def	0	PI	coq-Noninterference-PI_3a_116
def	0	SI	coq-Noninterference-SI_3a_117
def	0	PO	coq-Noninterference-PO_3a_118
def	0	SO	coq-Noninterference-SO_3a_119
def	0	some_si	coq-Noninterference-some_si_3a_120
ref	0	SI	#coq-Noninterference-SI_3a_117
def	0	f	coq-Noninterference-f_3a_121
ref	0	PI	#coq-Noninterference-PI_3a_116
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	SI	#coq-Noninterference-SI_3a_117
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	PO	#coq-Noninterference-PO_3a_118
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	SO	#coq-Noninterference-SO_3a_119
def	0	pi	coq-Noninterference-pi_3a_122
def	0	si	coq-Noninterference-si_3a_123
ref	0	snd	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#snd
ref	0	f	#coq-Noninterference-f_3a_121
ref	0	pi	#coq-Noninterference-pi_3a_122
ref	0	si	#coq-Noninterference-si_3a_123
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	snd	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#snd
ref	0	sme	#coq-Noninterference-sme
ref	0	some_si	#coq-Noninterference-some_si_3a_120
ref	0	f	#coq-Noninterference-f_3a_121
ref	0	pi	#coq-Noninterference-pi_3a_122
ref	0	si	#coq-Noninterference-si_3a_123
"#

/-- Links of the Coq block `(links := 38)`. -/
def b38 : String := r#"
def	0	label	coq-Noninterference-label
def	0	public	coq-Noninterference-public
def	0	secret	coq-Noninterference-secret
def	0	label_map	coq-Noninterference-label_map
ref	0	label	#coq-Noninterference-label
"#

/-- Links of the Coq block `(links := 39)`. -/
def b39 : String := r#"
def	0	label_eqb	coq-Noninterference-label_eqb
def	0	l₁	coq-Noninterference-l1_3a_126
def	0	l₂	coq-Noninterference-l2_3a_127
ref	0	label	#coq-Noninterference-label
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
ref	0	l₁	#coq-Noninterference-l1_3a_126
ref	0	l₂	#coq-Noninterference-l2_3a_127
ref	0	public	#coq-Noninterference-public
ref	0	public	#coq-Noninterference-public
ref	0	secret	#coq-Noninterference-secret
ref	0	secret	#coq-Noninterference-secret
def	0	"	coq-Noninterference-10bc261b3dd7c1dcc5febcd3562044c5
ref	0	label_eqb	#coq-Noninterference-label_eqb
def	0	label_eqb_refl	coq-Noninterference-label_eqb_refl
def	0	l	coq-Noninterference-l_3a_130
ref	0	label	#coq-Noninterference-label
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	l	#coq-Noninterference-l_3a_130
ref	0	=?	#coq-Noninterference-10bc261b3dd7c1dcc5febcd3562044c5
ref	0	l	#coq-Noninterference-l_3a_130
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	label_eqb_eq	coq-Noninterference-label_eqb_eq
def	0	l₁	coq-Noninterference-l1_3a_131
def	0	l₂	coq-Noninterference-l2_3a_132
ref	0	label	#coq-Noninterference-label
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	l₁	#coq-Noninterference-l1_3a_131
ref	0	=?	#coq-Noninterference-10bc261b3dd7c1dcc5febcd3562044c5
ref	0	l₂	#coq-Noninterference-l2_3a_132
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	l₁	#coq-Noninterference-l1_3a_131
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	l₂	#coq-Noninterference-l2_3a_132
def	0	label_eqb_spec	coq-Noninterference-label_eqb_spec
def	0	l₁	coq-Noninterference-l1_3a_133
def	0	l₂	coq-Noninterference-l2_3a_134
ref	0	label	#coq-Noninterference-label
ref	0	reflect	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#reflect
ref	0	l₁	#coq-Noninterference-l1_3a_133
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	l₂	#coq-Noninterference-l2_3a_134
ref	0	l₁	#coq-Noninterference-l1_3a_133
ref	0	=?	#coq-Noninterference-10bc261b3dd7c1dcc5febcd3562044c5
ref	0	l₂	#coq-Noninterference-l2_3a_134
def	0	label_eqb_neq	coq-Noninterference-label_eqb_neq
def	0	l₁	coq-Noninterference-l1_3a_135
def	0	l₂	coq-Noninterference-l2_3a_136
ref	0	label	#coq-Noninterference-label
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	l₁	#coq-Noninterference-l1_3a_135
ref	0	=?	#coq-Noninterference-10bc261b3dd7c1dcc5febcd3562044c5
ref	0	l₂	#coq-Noninterference-l2_3a_136
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	l₁	#coq-Noninterference-l1_3a_135
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	l₂	#coq-Noninterference-l2_3a_136
ref	0	label_eqb_spec	#coq-Noninterference-label_eqb_spec
"#

/-- Links of the Coq block `(links := 40)`. -/
def b40 : String := r#"
def	0	pub_equiv	coq-Noninterference-pub_equiv
def	0	L	coq-Noninterference-L_3a_137
ref	0	label_map	#coq-Noninterference-label_map
def	0	s₁	coq-Noninterference-s1_3a_138
def	0	s₂	coq-Noninterference-s2_3a_139
def	0	x	coq-Noninterference-x_3a_140
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	L	#coq-Noninterference-L_3a_137
ref	0	x	#coq-Noninterference-x_3a_140
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	public	#coq-Noninterference-public
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	s₁	#coq-Noninterference-s1_3a_138
ref	0	x	#coq-Noninterference-x_3a_140
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	s₂	#coq-Noninterference-s2_3a_139
ref	0	x	#coq-Noninterference-x_3a_140
"#

/-- Links of the Coq block `(links := 41)`. -/
def b41 : String := r#"
def	0	pub_equiv_refl	coq-Noninterference-pub_equiv_refl
def	0	L	coq-Noninterference-L_3a_141
ref	0	label_map	#coq-Noninterference-label_map
def	0	s	coq-Noninterference-s_3a_142
ref	0	pub_equiv	#coq-Noninterference-pub_equiv
ref	0	L	#coq-Noninterference-L_3a_141
ref	0	s	#coq-Noninterference-s_3a_142
ref	0	s	#coq-Noninterference-s_3a_142
def	0	pub_equiv_sym	coq-Noninterference-pub_equiv_sym
def	0	L	coq-Noninterference-L_3a_143
ref	0	label_map	#coq-Noninterference-label_map
def	0	s₁	coq-Noninterference-s1_3a_144
def	0	s₂	coq-Noninterference-s2_3a_145
ref	0	pub_equiv	#coq-Noninterference-pub_equiv
ref	0	L	#coq-Noninterference-L_3a_143
ref	0	s₁	#coq-Noninterference-s1_3a_144
ref	0	s₂	#coq-Noninterference-s2_3a_145
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	pub_equiv	#coq-Noninterference-pub_equiv
ref	0	L	#coq-Noninterference-L_3a_143
ref	0	s₂	#coq-Noninterference-s2_3a_145
ref	0	s₁	#coq-Noninterference-s1_3a_144
ref	0	pub_equiv	#coq-Noninterference-pub_equiv
def	0	pub_equiv_trans	coq-Noninterference-pub_equiv_trans
def	0	L	coq-Noninterference-L_3a_146
ref	0	label_map	#coq-Noninterference-label_map
def	0	s₁	coq-Noninterference-s1_3a_147
def	0	s₂	coq-Noninterference-s2_3a_148
def	0	s₃	coq-Noninterference-s3_3a_149
ref	0	pub_equiv	#coq-Noninterference-pub_equiv
ref	0	L	#coq-Noninterference-L_3a_146
ref	0	s₁	#coq-Noninterference-s1_3a_147
ref	0	s₂	#coq-Noninterference-s2_3a_148
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	pub_equiv	#coq-Noninterference-pub_equiv
ref	0	L	#coq-Noninterference-L_3a_146
ref	0	s₂	#coq-Noninterference-s2_3a_148
ref	0	s₃	#coq-Noninterference-s3_3a_149
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	pub_equiv	#coq-Noninterference-pub_equiv
ref	0	L	#coq-Noninterference-L_3a_146
ref	0	s₁	#coq-Noninterference-s1_3a_147
ref	0	s₃	#coq-Noninterference-s3_3a_149
ref	0	pub_equiv	#coq-Noninterference-pub_equiv
"#

/-- Links of the Coq block `(links := 42)`. -/
def b42 : String := r#"
def	0	noninterferent_state	coq-Noninterference-noninterferent_state
def	0	L	coq-Noninterference-L_3a_150
def	0	f	coq-Noninterference-f_3a_151
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	s₁	coq-Noninterference-s1_3a_152
def	0	s₂	coq-Noninterference-s2_3a_153
ref	0	pub_equiv	#coq-Noninterference-pub_equiv
ref	0	L	#coq-Noninterference-L_3a_150
ref	0	s₁	#coq-Noninterference-s1_3a_152
ref	0	s₂	#coq-Noninterference-s2_3a_153
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	pub_equiv	#coq-Noninterference-pub_equiv
ref	0	L	#coq-Noninterference-L_3a_150
ref	0	f	#coq-Noninterference-f_3a_151
ref	0	s₁	#coq-Noninterference-s1_3a_152
ref	0	f	#coq-Noninterference-f_3a_151
ref	0	s₂	#coq-Noninterference-s2_3a_153
"#

/-- Links of the Coq block `(links := 43)`. -/
def b43 : String := r#"
def	0	tid	coq-Noninterference-tid
def	0	s	coq-Noninterference-s_3a_154
ref	0	s	#coq-Noninterference-s_3a_154
def	0	noninterferent_tid	coq-Noninterference-noninterferent_tid
def	0	L	coq-Noninterference-L_3a_155
ref	0	label_map	#coq-Noninterference-label_map
ref	0	noninterferent_state	#coq-Noninterference-noninterferent_state
ref	0	L	#coq-Noninterference-L_3a_155
ref	0	tid	#coq-Noninterference-tid
ref	0	noninterferent_state	#coq-Noninterference-noninterferent_state
ref	0	tid	#coq-Noninterference-tid
"#

/-- Links of the Coq block `(links := 44)`. -/
def b44 : String := r#"
def	0	tconstX	coq-Noninterference-tconstX
def	0	c	coq-Noninterference-c_3a_156
def	0	s	coq-Noninterference-s_3a_157
ref	0	c	#coq-Noninterference-c_3a_156
ref	0	s	#coq-Noninterference-s_3a_157
"#

/-- Links of the Coq block `(links := 45)`. -/
def b45 : String := r#"
def	0	LXP	coq-Noninterference-LXP
ref	0	label_map	#coq-Noninterference-label_map
ref	0	public	#coq-Noninterference-public
ref	0	secret	#coq-Noninterference-secret
"#

/-- Links of the Coq block `(links := 46)`. -/
def b46 : String := r#"
def	0	LXP_public	coq-Noninterference-LXP_public
def	0	x	coq-Noninterference-x_3a_158
ref	0	LXP	#coq-Noninterference-LXP
ref	0	x	#coq-Noninterference-x_3a_158
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	public	#coq-Noninterference-public
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x	#coq-Noninterference-x_3a_158
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	LXP	#coq-Noninterference-LXP
ref	0	String.eqb_spec	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#eqb_spec
"#

/-- Links of the Coq block `(links := 47)`. -/
def b47 : String := r#"
def	0	noninterferent_tconstX	coq-Noninterference-noninterferent_tconstX
def	0	c	coq-Noninterference-c_3a_159
ref	0	noninterferent_state	#coq-Noninterference-noninterferent_state
ref	0	LXP	#coq-Noninterference-LXP
ref	0	tconstX	#coq-Noninterference-tconstX
ref	0	c	#coq-Noninterference-c_3a_159
ref	0	noninterferent_state	#coq-Noninterference-noninterferent_state
ref	0	tconstX	#coq-Noninterference-tconstX
ref	0	pub_equiv	#coq-Noninterference-pub_equiv
ref	0	LXP_public	#coq-Noninterference-LXP_public
"#

/-- Links of the Coq block `(links := 48)`. -/
def b48 : String := r#"
def	0	tincX	coq-Noninterference-tincX
def	0	s	coq-Noninterference-s_3a_160
ref	0	s	#coq-Noninterference-s_3a_160
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	s	#coq-Noninterference-s_3a_160
def	0	noninterferent_tincX	coq-Noninterference-noninterferent_tincX
ref	0	noninterferent_state	#coq-Noninterference-noninterferent_state
ref	0	LXP	#coq-Noninterference-LXP
ref	0	tincX	#coq-Noninterference-tincX
"#

/-- Links of the Coq block `(links := 49)`. -/
def b49 : String := r#"
def	0	tincY	coq-Noninterference-tincY
def	0	s	coq-Noninterference-s_3a_161
ref	0	s	#coq-Noninterference-s_3a_161
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	s	#coq-Noninterference-s_3a_161
def	0	noninterferent_tincY	coq-Noninterference-noninterferent_tincY
ref	0	noninterferent_state	#coq-Noninterference-noninterferent_state
ref	0	LXP	#coq-Noninterference-LXP
ref	0	tincY	#coq-Noninterference-tincY
"#

/-- Links of the Coq block `(links := 50)`. -/
def b50 : String := r#"
def	0	tYtoX	coq-Noninterference-tYtoX
def	0	s	coq-Noninterference-s_3a_162
ref	0	s	#coq-Noninterference-s_3a_162
ref	0	s	#coq-Noninterference-s_3a_162
"#

/-- Links of the Coq block `(links := 51)`. -/
def b51 : String := r#"
def	0	LXPX	coq-Noninterference-LXPX
ref	0	LXP	#coq-Noninterference-LXP
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	public	#coq-Noninterference-public
def	0	interferent_YtoX	coq-Noninterference-interferent_YtoX
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	noninterferent_state	#coq-Noninterference-noninterferent_state
ref	0	LXP	#coq-Noninterference-LXP
ref	0	tYtoX	#coq-Noninterference-tYtoX
ref	0	noninterferent_state	#coq-Noninterference-noninterferent_state
ref	0	tYtoX	#coq-Noninterference-tYtoX
ref	0	pub_equiv	#coq-Noninterference-pub_equiv
ref	0	LXP	#coq-Noninterference-LXP
ref	0	LXP_public	#coq-Noninterference-LXP_public
ref	0	pub_equiv	#coq-Noninterference-pub_equiv
ref	0	LXPX	#coq-Noninterference-LXPX
"#

/-- Links of the Coq block `(links := 52)`. -/
def b52 : String := r#"
def	0	tXtimesYtoX	coq-Noninterference-tXtimesYtoX
def	0	s	coq-Noninterference-s_3a_163
ref	0	s	#coq-Noninterference-s_3a_163
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	s	#coq-Noninterference-s_3a_163
ref	0	s	#coq-Noninterference-s_3a_163
def	0	interferent_tXtimesYtoX	coq-Noninterference-interferent_tXtimesYtoX
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	noninterferent_state	#coq-Noninterference-noninterferent_state
ref	0	LXP	#coq-Noninterference-LXP
ref	0	tXtimesYtoX	#coq-Noninterference-tXtimesYtoX
"#

/-- Links of the Coq block `(links := 53)`. -/
def b53 : String := r#"
def	0	split_state	coq-Noninterference-split_state
def	0	s	coq-Noninterference-s_3a_164
def	0	L	coq-Noninterference-L_3a_165
ref	0	label_map	#coq-Noninterference-label_map
def	0	l	coq-Noninterference-l_3a_166
ref	0	label	#coq-Noninterference-label
def	0	x	coq-Noninterference-x_3a_167
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	L	#coq-Noninterference-L_3a_165
ref	0	x	#coq-Noninterference-x_3a_167
ref	0	=?	#coq-Noninterference-10bc261b3dd7c1dcc5febcd3562044c5
ref	0	l	#coq-Noninterference-l_3a_166
ref	0	s	#coq-Noninterference-s_3a_164
ref	0	x	#coq-Noninterference-x_3a_167
"#

/-- Links of the Coq block `(links := 54)`. -/
def b54 : String := r#"
def	0	merge_states	coq-Noninterference-merge_states
def	0	ps	coq-Noninterference-ps_3a_168
def	0	ss	coq-Noninterference-ss_3a_169
def	0	L	coq-Noninterference-L_3a_170
ref	0	label_map	#coq-Noninterference-label_map
def	0	x	coq-Noninterference-x_3a_171
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	L	#coq-Noninterference-L_3a_170
ref	0	x	#coq-Noninterference-x_3a_171
ref	0	=?	#coq-Noninterference-10bc261b3dd7c1dcc5febcd3562044c5
ref	0	public	#coq-Noninterference-public
ref	0	ps	#coq-Noninterference-ps_3a_168
ref	0	x	#coq-Noninterference-x_3a_171
ref	0	ss	#coq-Noninterference-ss_3a_169
ref	0	x	#coq-Noninterference-x_3a_171
"#

/-- Links of the Coq block `(links := 55)`. -/
def b55 : String := r#"
def	0	split_state_fun	coq-Noninterference-split_state_fun
def	0	L	coq-Noninterference-L_3a_172
ref	0	label_map	#coq-Noninterference-label_map
def	0	mf	coq-Noninterference-mf_3a_173
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	ps	coq-Noninterference-ps_3a_174
def	0	ss	coq-Noninterference-ss_3a_175
def	0	ms	coq-Noninterference-ms_3a_176
ref	0	mf	#coq-Noninterference-mf_3a_173
ref	0	merge_states	#coq-Noninterference-merge_states
ref	0	ps	#coq-Noninterference-ps_3a_174
ref	0	ss	#coq-Noninterference-ss_3a_175
ref	0	L	#coq-Noninterference-L_3a_172
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	split_state	#coq-Noninterference-split_state
ref	0	ms	#coq-Noninterference-ms_3a_176
ref	0	L	#coq-Noninterference-L_3a_172
ref	0	public	#coq-Noninterference-public
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	split_state	#coq-Noninterference-split_state
ref	0	ms	#coq-Noninterference-ms_3a_176
ref	0	L	#coq-Noninterference-L_3a_172
ref	0	secret	#coq-Noninterference-secret
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
"#

/-- Links of the Coq block `(links := 56)`. -/
def b56 : String := r#"
def	0	pub_equiv_split	coq-Noninterference-pub_equiv_split
def	0	L	coq-Noninterference-L_3a_177
ref	0	label_map	#coq-Noninterference-label_map
def	0	s₁	coq-Noninterference-s1_3a_178
def	0	s₂	coq-Noninterference-s2_3a_179
def	0	x	coq-Noninterference-x_3a_180
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	split_state	#coq-Noninterference-split_state
ref	0	s₁	#coq-Noninterference-s1_3a_178
ref	0	L	#coq-Noninterference-L_3a_177
ref	0	public	#coq-Noninterference-public
ref	0	x	#coq-Noninterference-x_3a_180
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	split_state	#coq-Noninterference-split_state
ref	0	s₂	#coq-Noninterference-s2_3a_179
ref	0	L	#coq-Noninterference-L_3a_177
ref	0	public	#coq-Noninterference-public
ref	0	x	#coq-Noninterference-x_3a_180
def	0	pub_equiv_split_iff	coq-Noninterference-pub_equiv_split_iff
def	0	L	coq-Noninterference-L_3a_181
def	0	s₁	coq-Noninterference-s1_3a_182
def	0	s₂	coq-Noninterference-s2_3a_183
ref	0	pub_equiv	#coq-Noninterference-pub_equiv
ref	0	L	#coq-Noninterference-L_3a_181
ref	0	s₁	#coq-Noninterference-s1_3a_182
ref	0	s₂	#coq-Noninterference-s2_3a_183
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	pub_equiv_split	#coq-Noninterference-pub_equiv_split
ref	0	L	#coq-Noninterference-L_3a_181
ref	0	s₁	#coq-Noninterference-s1_3a_182
ref	0	s₂	#coq-Noninterference-s2_3a_183
ref	0	pub_equiv	#coq-Noninterference-pub_equiv
ref	0	pub_equiv_split	#coq-Noninterference-pub_equiv_split
ref	0	split_state	#coq-Noninterference-split_state
ref	0	label_eqb_spec	#coq-Noninterference-label_eqb_spec
ref	0	public	#coq-Noninterference-public
ref	0	label_eqb_spec	#coq-Noninterference-label_eqb_spec
ref	0	public	#coq-Noninterference-public
def	0	pub_equiv_merge_states	coq-Noninterference-pub_equiv_merge_states
def	0	L	coq-Noninterference-L_3a_184
def	0	ps	coq-Noninterference-ps_3a_185
def	0	ss₁	coq-Noninterference-ss1_3a_186
def	0	ss₂	coq-Noninterference-ss2_3a_187
ref	0	pub_equiv	#coq-Noninterference-pub_equiv
ref	0	L	#coq-Noninterference-L_3a_184
ref	0	merge_states	#coq-Noninterference-merge_states
ref	0	ps	#coq-Noninterference-ps_3a_185
ref	0	ss₁	#coq-Noninterference-ss1_3a_186
ref	0	L	#coq-Noninterference-L_3a_184
ref	0	merge_states	#coq-Noninterference-merge_states
ref	0	ps	#coq-Noninterference-ps_3a_185
ref	0	ss₂	#coq-Noninterference-ss2_3a_187
ref	0	L	#coq-Noninterference-L_3a_184
ref	0	pub_equiv	#coq-Noninterference-pub_equiv
ref	0	merge_states	#coq-Noninterference-merge_states
ref	0	FunctionalExtensionality	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Logic.FunctionalExtensionality.html#
def	0	merge_states_split_state	coq-Noninterference-merge_states_split_state
def	0	s	coq-Noninterference-s_3a_188
def	0	L	coq-Noninterference-L_3a_189
ref	0	merge_states	#coq-Noninterference-merge_states
ref	0	split_state	#coq-Noninterference-split_state
ref	0	s	#coq-Noninterference-s_3a_188
ref	0	L	#coq-Noninterference-L_3a_189
ref	0	public	#coq-Noninterference-public
ref	0	split_state	#coq-Noninterference-split_state
ref	0	s	#coq-Noninterference-s_3a_188
ref	0	L	#coq-Noninterference-L_3a_189
ref	0	secret	#coq-Noninterference-secret
ref	0	L	#coq-Noninterference-L_3a_189
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	s	#coq-Noninterference-s_3a_188
ref	0	merge_states	#coq-Noninterference-merge_states
ref	0	split_state	#coq-Noninterference-split_state
ref	0	functional_extensionality	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Logic.FunctionalExtensionality.html#functional_extensionality
"#

/-- Links of the Coq block `(links := 57)`. -/
def b57 : String := r#"
def	0	noninterferent_state_ni	coq-Noninterference-noninterferent_state_ni
def	0	L	coq-Noninterference-L_3a_190
def	0	f	coq-Noninterference-f_3a_191
ref	0	noninterferent_state	#coq-Noninterference-noninterferent_state
ref	0	L	#coq-Noninterference-L_3a_190
ref	0	f	#coq-Noninterference-f_3a_191
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	noninterferent	#coq-Noninterference-noninterferent
ref	0	split_state_fun	#coq-Noninterference-split_state_fun
ref	0	L	#coq-Noninterference-L_3a_190
ref	0	f	#coq-Noninterference-f_3a_191
ref	0	noninterferent_state	#coq-Noninterference-noninterferent_state
ref	0	noninterferent	#coq-Noninterference-noninterferent
ref	0	split_state_fun	#coq-Noninterference-split_state_fun
ref	0	pub_equiv	#coq-Noninterference-pub_equiv
ref	0	merge_states	#coq-Noninterference-merge_states
ref	0	merge_states	#coq-Noninterference-merge_states
ref	0	pub_equiv_merge_states	#coq-Noninterference-pub_equiv_merge_states
ref	0	pub_equiv_split_iff	#coq-Noninterference-pub_equiv_split_iff
ref	0	pub_equiv_split	#coq-Noninterference-pub_equiv_split
ref	0	functional_extensionality	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Logic.FunctionalExtensionality.html#functional_extensionality
ref	0	pub_equiv_split_iff	#coq-Noninterference-pub_equiv_split_iff
ref	0	pub_equiv_split	#coq-Noninterference-pub_equiv_split
ref	0	split_state	#coq-Noninterference-split_state
ref	0	public	#coq-Noninterference-public
ref	0	split_state	#coq-Noninterference-split_state
ref	0	secret	#coq-Noninterference-secret
ref	0	split_state	#coq-Noninterference-split_state
ref	0	secret	#coq-Noninterference-secret
ref	0	merge_states_split_state	#coq-Noninterference-merge_states_split_state
ref	0	functional_extensionality	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Logic.FunctionalExtensionality.html#functional_extensionality
ref	0	merge_states_split_state	#coq-Noninterference-merge_states_split_state
"#

/-- Links of the Coq block `(links := 58)`. -/
def b58 : String := r#"
def	0	sme_state	coq-Noninterference-sme_state
def	0	f	coq-Noninterference-f_3a_192
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	L	coq-Noninterference-L_3a_193
ref	0	label_map	#coq-Noninterference-label_map
def	0	s	coq-Noninterference-s_3a_194
ref	0	merge_states	#coq-Noninterference-merge_states
ref	0	f	#coq-Noninterference-f_3a_192
ref	0	split_state	#coq-Noninterference-split_state
ref	0	s	#coq-Noninterference-s_3a_194
ref	0	L	#coq-Noninterference-L_3a_193
ref	0	public	#coq-Noninterference-public
ref	0	f	#coq-Noninterference-f_3a_192
ref	0	s	#coq-Noninterference-s_3a_194
ref	0	L	#coq-Noninterference-L_3a_193
"#

/-- Links of the Coq block `(links := 59)`. -/
def b59 : String := r#"
def	0	noninterferent_sme_state	coq-Noninterference-noninterferent_sme_state
def	0	L	coq-Noninterference-L_3a_195
def	0	f	coq-Noninterference-f_3a_196
ref	0	noninterferent_state	#coq-Noninterference-noninterferent_state
ref	0	L	#coq-Noninterference-L_3a_195
ref	0	sme_state	#coq-Noninterference-sme_state
ref	0	f	#coq-Noninterference-f_3a_196
ref	0	L	#coq-Noninterference-L_3a_195
ref	0	noninterferent_state	#coq-Noninterference-noninterferent_state
ref	0	sme_state	#coq-Noninterference-sme_state
ref	0	pub_equiv_split_iff	#coq-Noninterference-pub_equiv_split_iff
ref	0	pub_equiv_split	#coq-Noninterference-pub_equiv_split
ref	0	functional_extensionality	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Logic.FunctionalExtensionality.html#functional_extensionality
ref	0	pub_equiv_merge_states	#coq-Noninterference-pub_equiv_merge_states
"#

/-- Links of the Coq block `(links := 60)`. -/
def b60 : String := r#"
def	0	pub_equiv_split_state	coq-Noninterference-pub_equiv_split_state
def	0	L	coq-Noninterference-L_3a_197
ref	0	label_map	#coq-Noninterference-label_map
def	0	s	coq-Noninterference-s_3a_198
ref	0	pub_equiv	#coq-Noninterference-pub_equiv
ref	0	L	#coq-Noninterference-L_3a_197
ref	0	split_state	#coq-Noninterference-split_state
ref	0	s	#coq-Noninterference-s_3a_198
ref	0	L	#coq-Noninterference-L_3a_197
ref	0	public	#coq-Noninterference-public
ref	0	s	#coq-Noninterference-s_3a_198
ref	0	pub_equiv	#coq-Noninterference-pub_equiv
ref	0	split_state	#coq-Noninterference-split_state
ref	0	label_eqb_spec	#coq-Noninterference-label_eqb_spec
ref	0	public	#coq-Noninterference-public
def	0	merge_state_pub_equiv	coq-Noninterference-merge_state_pub_equiv
def	0	L	coq-Noninterference-L_3a_199
def	0	ss	coq-Noninterference-ss_3a_200
def	0	ps	coq-Noninterference-ps_3a_201
ref	0	pub_equiv	#coq-Noninterference-pub_equiv
ref	0	L	#coq-Noninterference-L_3a_199
ref	0	ps	#coq-Noninterference-ps_3a_201
ref	0	ss	#coq-Noninterference-ss_3a_200
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	merge_states	#coq-Noninterference-merge_states
ref	0	ps	#coq-Noninterference-ps_3a_201
ref	0	ss	#coq-Noninterference-ss_3a_200
ref	0	L	#coq-Noninterference-L_3a_199
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	ss	#coq-Noninterference-ss_3a_200
ref	0	pub_equiv	#coq-Noninterference-pub_equiv
ref	0	merge_states	#coq-Noninterference-merge_states
ref	0	functional_extensionality	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Logic.FunctionalExtensionality.html#functional_extensionality
def	0	transparent_sme_state	coq-Noninterference-transparent_sme_state
def	0	f	coq-Noninterference-f_3a_202
def	0	L	coq-Noninterference-L_3a_203
ref	0	noninterferent_state	#coq-Noninterference-noninterferent_state
ref	0	L	#coq-Noninterference-L_3a_203
ref	0	f	#coq-Noninterference-f_3a_202
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	s	coq-Noninterference-s_3a_204
ref	0	f	#coq-Noninterference-f_3a_202
ref	0	s	#coq-Noninterference-s_3a_204
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	sme_state	#coq-Noninterference-sme_state
ref	0	f	#coq-Noninterference-f_3a_202
ref	0	L	#coq-Noninterference-L_3a_203
ref	0	s	#coq-Noninterference-s_3a_204
ref	0	sme_state	#coq-Noninterference-sme_state
ref	0	merge_state_pub_equiv	#coq-Noninterference-merge_state_pub_equiv
ref	0	pub_equiv_split_state	#coq-Noninterference-pub_equiv_split_state
"#

/-- Links of the Coq block `(links := 61)`. -/
def b61 : String := r#"
def	0	split_state_public_id	coq-Noninterference-split_state_public_id
def	0	s	coq-Noninterference-s_3a_205
def	0	L	coq-Noninterference-L_3a_206
def	0	x	coq-Noninterference-x_3a_207
ref	0	L	#coq-Noninterference-L_3a_206
ref	0	x	#coq-Noninterference-x_3a_207
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	public	#coq-Noninterference-public
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	split_state	#coq-Noninterference-split_state
ref	0	s	#coq-Noninterference-s_3a_205
ref	0	L	#coq-Noninterference-L_3a_206
ref	0	public	#coq-Noninterference-public
ref	0	x	#coq-Noninterference-x_3a_207
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	s	#coq-Noninterference-s_3a_205
ref	0	x	#coq-Noninterference-x_3a_207
ref	0	split_state	#coq-Noninterference-split_state
def	0	split_state_secret_zero	coq-Noninterference-split_state_secret_zero
def	0	s	coq-Noninterference-s_3a_208
def	0	L	coq-Noninterference-L_3a_209
def	0	x	coq-Noninterference-x_3a_210
ref	0	L	#coq-Noninterference-L_3a_209
ref	0	x	#coq-Noninterference-x_3a_210
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	secret	#coq-Noninterference-secret
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	split_state	#coq-Noninterference-split_state
ref	0	s	#coq-Noninterference-s_3a_208
ref	0	L	#coq-Noninterference-L_3a_209
ref	0	public	#coq-Noninterference-public
ref	0	x	#coq-Noninterference-x_3a_210
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	split_state	#coq-Noninterference-split_state
"#

/-- Links of the Coq block `(links := 62)`. -/
def b62 : String := r#"
def	0	merge_states_update_pub_fst	coq-Noninterference-merge_states_update_pub_fst
def	0	L	coq-Noninterference-L_3a_211
ref	0	label_map	#coq-Noninterference-label_map
def	0	x	coq-Noninterference-x_3a_212
def	0	v	coq-Noninterference-v_3a_213
def	0	s₁	coq-Noninterference-s1_3a_214
def	0	s₂	coq-Noninterference-s2_3a_215
ref	0	L	#coq-Noninterference-L_3a_211
ref	0	x	#coq-Noninterference-x_3a_212
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	public	#coq-Noninterference-public
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	merge_states	#coq-Noninterference-merge_states
ref	0	x	#coq-Noninterference-x_3a_212
ref	0	v	#coq-Noninterference-v_3a_213
ref	0	s₁	#coq-Noninterference-s1_3a_214
ref	0	s₂	#coq-Noninterference-s2_3a_215
ref	0	L	#coq-Noninterference-L_3a_211
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	x	#coq-Noninterference-x_3a_212
ref	0	v	#coq-Noninterference-v_3a_213
ref	0	merge_states	#coq-Noninterference-merge_states
ref	0	s₁	#coq-Noninterference-s1_3a_214
ref	0	s₂	#coq-Noninterference-s2_3a_215
ref	0	L	#coq-Noninterference-L_3a_211
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	functional_extensionality	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Logic.FunctionalExtensionality.html#functional_extensionality
ref	0	merge_states	#coq-Noninterference-merge_states
ref	0	String.eqb_spec	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#eqb_spec
"#

/-- Links of the Coq block `(links := 63)`. -/
def b63 : String := r#"
def	0	merge_states_update_pub_snd	coq-Noninterference-merge_states_update_pub_snd
def	0	L	coq-Noninterference-L_3a_216
ref	0	label_map	#coq-Noninterference-label_map
def	0	x	coq-Noninterference-x_3a_217
def	0	v	coq-Noninterference-v_3a_218
def	0	s₁	coq-Noninterference-s1_3a_219
def	0	s₂	coq-Noninterference-s2_3a_220
ref	0	L	#coq-Noninterference-L_3a_216
ref	0	x	#coq-Noninterference-x_3a_217
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	public	#coq-Noninterference-public
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	merge_states	#coq-Noninterference-merge_states
ref	0	s₁	#coq-Noninterference-s1_3a_219
ref	0	x	#coq-Noninterference-x_3a_217
ref	0	v	#coq-Noninterference-v_3a_218
ref	0	s₂	#coq-Noninterference-s2_3a_220
ref	0	L	#coq-Noninterference-L_3a_216
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	merge_states	#coq-Noninterference-merge_states
ref	0	s₁	#coq-Noninterference-s1_3a_219
ref	0	s₂	#coq-Noninterference-s2_3a_220
ref	0	L	#coq-Noninterference-L_3a_216
ref	0	functional_extensionality	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Logic.FunctionalExtensionality.html#functional_extensionality
ref	0	merge_states	#coq-Noninterference-merge_states
ref	0	String.eqb_spec	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#eqb_spec
"#

/-- Links of the Coq block `(links := 64)`. -/
def b64 : String := r#"
def	0	merge_states_update_sec_fst	coq-Noninterference-merge_states_update_sec_fst
def	0	L	coq-Noninterference-L_3a_221
ref	0	label_map	#coq-Noninterference-label_map
def	0	x	coq-Noninterference-x_3a_222
def	0	v	coq-Noninterference-v_3a_223
def	0	s₁	coq-Noninterference-s1_3a_224
def	0	s₂	coq-Noninterference-s2_3a_225
ref	0	L	#coq-Noninterference-L_3a_221
ref	0	x	#coq-Noninterference-x_3a_222
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	secret	#coq-Noninterference-secret
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	merge_states	#coq-Noninterference-merge_states
ref	0	x	#coq-Noninterference-x_3a_222
ref	0	v	#coq-Noninterference-v_3a_223
ref	0	s₁	#coq-Noninterference-s1_3a_224
ref	0	s₂	#coq-Noninterference-s2_3a_225
ref	0	L	#coq-Noninterference-L_3a_221
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	merge_states	#coq-Noninterference-merge_states
ref	0	s₁	#coq-Noninterference-s1_3a_224
ref	0	s₂	#coq-Noninterference-s2_3a_225
ref	0	L	#coq-Noninterference-L_3a_221
ref	0	functional_extensionality	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Logic.FunctionalExtensionality.html#functional_extensionality
ref	0	merge_states	#coq-Noninterference-merge_states
ref	0	String.eqb_spec	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#eqb_spec
"#

/-- Links of the Coq block `(links := 65)`. -/
def b65 : String := r#"
def	0	merge_states_update_sec_snd	coq-Noninterference-merge_states_update_sec_snd
def	0	L	coq-Noninterference-L_3a_226
ref	0	label_map	#coq-Noninterference-label_map
def	0	x	coq-Noninterference-x_3a_227
def	0	v	coq-Noninterference-v_3a_228
def	0	s₁	coq-Noninterference-s1_3a_229
def	0	s₂	coq-Noninterference-s2_3a_230
ref	0	L	#coq-Noninterference-L_3a_226
ref	0	x	#coq-Noninterference-x_3a_227
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	secret	#coq-Noninterference-secret
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	merge_states	#coq-Noninterference-merge_states
ref	0	s₁	#coq-Noninterference-s1_3a_229
ref	0	x	#coq-Noninterference-x_3a_227
ref	0	v	#coq-Noninterference-v_3a_228
ref	0	s₂	#coq-Noninterference-s2_3a_230
ref	0	L	#coq-Noninterference-L_3a_226
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	x	#coq-Noninterference-x_3a_227
ref	0	v	#coq-Noninterference-v_3a_228
ref	0	merge_states	#coq-Noninterference-merge_states
ref	0	s₁	#coq-Noninterference-s1_3a_229
ref	0	s₂	#coq-Noninterference-s2_3a_230
ref	0	L	#coq-Noninterference-L_3a_226
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	functional_extensionality	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Logic.FunctionalExtensionality.html#functional_extensionality
ref	0	merge_states	#coq-Noninterference-merge_states
ref	0	String.eqb_spec	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#eqb_spec
"#

/-- Links of the Coq block `(links := 66)`. -/
def b66 : String := r#"
def	0	merge_states_update_pub	coq-Noninterference-merge_states_update_pub
def	0	L	coq-Noninterference-L_3a_231
ref	0	label_map	#coq-Noninterference-label_map
def	0	x	coq-Noninterference-x_3a_232
def	0	v₁	coq-Noninterference-v1_3a_233
def	0	v₂	coq-Noninterference-v2_3a_234
def	0	s₁	coq-Noninterference-s1_3a_235
def	0	s₂	coq-Noninterference-s2_3a_236
ref	0	L	#coq-Noninterference-L_3a_231
ref	0	x	#coq-Noninterference-x_3a_232
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	public	#coq-Noninterference-public
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	merge_states	#coq-Noninterference-merge_states
ref	0	x	#coq-Noninterference-x_3a_232
ref	0	v₁	#coq-Noninterference-v1_3a_233
ref	0	s₁	#coq-Noninterference-s1_3a_235
ref	0	x	#coq-Noninterference-x_3a_232
ref	0	v₂	#coq-Noninterference-v2_3a_234
ref	0	s₂	#coq-Noninterference-s2_3a_236
ref	0	L	#coq-Noninterference-L_3a_231
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	x	#coq-Noninterference-x_3a_232
ref	0	v₁	#coq-Noninterference-v1_3a_233
ref	0	merge_states	#coq-Noninterference-merge_states
ref	0	s₁	#coq-Noninterference-s1_3a_235
ref	0	s₂	#coq-Noninterference-s2_3a_236
ref	0	L	#coq-Noninterference-L_3a_231
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	merge_states_update_pub_fst	#coq-Noninterference-merge_states_update_pub_fst
ref	0	merge_states_update_pub_snd	#coq-Noninterference-merge_states_update_pub_snd
"#

/-- Links of the Coq block `(links := 67)`. -/
def b67 : String := r#"
def	0	merge_states_update_sec	coq-Noninterference-merge_states_update_sec
def	0	L	coq-Noninterference-L_3a_237
ref	0	label_map	#coq-Noninterference-label_map
def	0	x	coq-Noninterference-x_3a_238
def	0	v₁	coq-Noninterference-v1_3a_239
def	0	v₂	coq-Noninterference-v2_3a_240
def	0	s₁	coq-Noninterference-s1_3a_241
def	0	s₂	coq-Noninterference-s2_3a_242
ref	0	L	#coq-Noninterference-L_3a_237
ref	0	x	#coq-Noninterference-x_3a_238
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	secret	#coq-Noninterference-secret
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	merge_states	#coq-Noninterference-merge_states
ref	0	x	#coq-Noninterference-x_3a_238
ref	0	v₁	#coq-Noninterference-v1_3a_239
ref	0	s₁	#coq-Noninterference-s1_3a_241
ref	0	x	#coq-Noninterference-x_3a_238
ref	0	v₂	#coq-Noninterference-v2_3a_240
ref	0	s₂	#coq-Noninterference-s2_3a_242
ref	0	L	#coq-Noninterference-L_3a_237
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	x	#coq-Noninterference-x_3a_238
ref	0	v₂	#coq-Noninterference-v2_3a_240
ref	0	merge_states	#coq-Noninterference-merge_states
ref	0	s₁	#coq-Noninterference-s1_3a_241
ref	0	s₂	#coq-Noninterference-s2_3a_242
ref	0	L	#coq-Noninterference-L_3a_237
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	merge_states_update_sec_fst	#coq-Noninterference-merge_states_update_sec_fst
ref	0	merge_states_update_sec_snd	#coq-Noninterference-merge_states_update_sec_snd
"#

/-- Links of the Coq block `(links := 68)`. -/
def b68 : String := r#"
def	0	sme_state_update_pub	coq-Noninterference-sme_state_update_pub
def	0	x	coq-Noninterference-x_3a_243
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
def	0	e	coq-Noninterference-e_3a_244
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	L	coq-Noninterference-L_3a_245
ref	0	label_map	#coq-Noninterference-label_map
def	0	s	coq-Noninterference-s_3a_246
ref	0	L	#coq-Noninterference-L_3a_245
ref	0	x	#coq-Noninterference-x_3a_243
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	public	#coq-Noninterference-public
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	sme_state	#coq-Noninterference-sme_state
def	0	s	coq-Noninterference-s_3a_247
ref	0	x	#coq-Noninterference-x_3a_243
ref	0	e	#coq-Noninterference-e_3a_244
ref	0	s	#coq-Noninterference-s_3a_247
ref	0	s	#coq-Noninterference-s_3a_247
ref	0	L	#coq-Noninterference-L_3a_245
ref	0	s	#coq-Noninterference-s_3a_246
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	x	#coq-Noninterference-x_3a_243
ref	0	e	#coq-Noninterference-e_3a_244
ref	0	split_state	#coq-Noninterference-split_state
ref	0	s	#coq-Noninterference-s_3a_246
ref	0	L	#coq-Noninterference-L_3a_245
ref	0	public	#coq-Noninterference-public
ref	0	s	#coq-Noninterference-s_3a_246
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	sme_state	#coq-Noninterference-sme_state
ref	0	merge_states_update_pub_fst	#coq-Noninterference-merge_states_update_pub_fst
ref	0	merge_states_update_pub_snd	#coq-Noninterference-merge_states_update_pub_snd
ref	0	merge_state_pub_equiv	#coq-Noninterference-merge_state_pub_equiv
ref	0	pub_equiv_split_state	#coq-Noninterference-pub_equiv_split_state
"#

/-- Links of the Coq block `(links := 69)`. -/
def b69 : String := r#"
def	0	sme_state_tYtoX	coq-Noninterference-sme_state_tYtoX
ref	0	sme_state	#coq-Noninterference-sme_state
ref	0	tYtoX	#coq-Noninterference-tYtoX
ref	0	LXP	#coq-Noninterference-LXP
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	tconstX	#coq-Noninterference-tconstX
ref	0	functional_extensionality	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Logic.FunctionalExtensionality.html#functional_extensionality
ref	0	tYtoX	#coq-Noninterference-tYtoX
ref	0	tconstX	#coq-Noninterference-tconstX
ref	0	LXP	#coq-Noninterference-LXP
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	public	#coq-Noninterference-public
ref	0	LXP	#coq-Noninterference-LXP
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	secret	#coq-Noninterference-secret
ref	0	sme_state_update_pub	#coq-Noninterference-sme_state_update_pub
ref	0	split_state_secret_zero	#coq-Noninterference-split_state_secret_zero
"#

/-- Links of the Coq block `(links := 70)`. -/
def b70 : String := r#"
def	0	tXplusYtoX	coq-Noninterference-tXplusYtoX
def	0	s	coq-Noninterference-s_3a_248
ref	0	s	#coq-Noninterference-s_3a_248
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	s	#coq-Noninterference-s_3a_248
ref	0	s	#coq-Noninterference-s_3a_248
def	0	sme_state_tXplusYtoX	coq-Noninterference-sme_state_tXplusYtoX
ref	0	sme_state	#coq-Noninterference-sme_state
ref	0	tXplusYtoX	#coq-Noninterference-tXplusYtoX
ref	0	LXP	#coq-Noninterference-LXP
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	tid	#coq-Noninterference-tid
"#

/-- Links of the Coq block `(links := 71)`. -/
def b71 : String := r#"
def	0	split_merge_public	coq-Noninterference-split_merge_public
def	0	s	coq-Noninterference-s_3a_249
def	0	L	coq-Noninterference-L_3a_250
ref	0	split_state	#coq-Noninterference-split_state
ref	0	s	#coq-Noninterference-s_3a_249
ref	0	L	#coq-Noninterference-L_3a_250
ref	0	public	#coq-Noninterference-public
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	merge_states	#coq-Noninterference-merge_states
ref	0	s	#coq-Noninterference-s_3a_249
ref	0	L	#coq-Noninterference-L_3a_250
ref	0	functional_extensionality	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Logic.FunctionalExtensionality.html#functional_extensionality
ref	0	split_state	#coq-Noninterference-split_state
ref	0	merge_states	#coq-Noninterference-merge_states
def	0	split_merge_split_public	coq-Noninterference-split_merge_split_public
def	0	s	coq-Noninterference-s_3a_251
def	0	s'	coq-Noninterference-s_27__3a_252
def	0	L	coq-Noninterference-L_3a_253
ref	0	split_state	#coq-Noninterference-split_state
ref	0	merge_states	#coq-Noninterference-merge_states
ref	0	s	#coq-Noninterference-s_3a_251
ref	0	s'	#coq-Noninterference-s_27__3a_252
ref	0	L	#coq-Noninterference-L_3a_253
ref	0	L	#coq-Noninterference-L_3a_253
ref	0	public	#coq-Noninterference-public
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	split_state	#coq-Noninterference-split_state
ref	0	s	#coq-Noninterference-s_3a_251
ref	0	L	#coq-Noninterference-L_3a_253
ref	0	public	#coq-Noninterference-public
ref	0	functional_extensionality	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Logic.FunctionalExtensionality.html#functional_extensionality
ref	0	split_state	#coq-Noninterference-split_state
ref	0	merge_states	#coq-Noninterference-merge_states
def	0	split_merge_split_secret	coq-Noninterference-split_merge_split_secret
def	0	s	coq-Noninterference-s_3a_254
def	0	s'	coq-Noninterference-s_27__3a_255
def	0	L	coq-Noninterference-L_3a_256
ref	0	split_state	#coq-Noninterference-split_state
ref	0	merge_states	#coq-Noninterference-merge_states
ref	0	s	#coq-Noninterference-s_3a_254
ref	0	s'	#coq-Noninterference-s_27__3a_255
ref	0	L	#coq-Noninterference-L_3a_256
ref	0	L	#coq-Noninterference-L_3a_256
ref	0	secret	#coq-Noninterference-secret
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	split_state	#coq-Noninterference-split_state
ref	0	s'	#coq-Noninterference-s_27__3a_255
ref	0	L	#coq-Noninterference-L_3a_256
ref	0	secret	#coq-Noninterference-secret
ref	0	functional_extensionality	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Logic.FunctionalExtensionality.html#functional_extensionality
ref	0	split_state	#coq-Noninterference-split_state
ref	0	merge_states	#coq-Noninterference-merge_states
def	0	merge_states_same	coq-Noninterference-merge_states_same
def	0	s	coq-Noninterference-s_3a_257
def	0	L	coq-Noninterference-L_3a_258
ref	0	merge_states	#coq-Noninterference-merge_states
ref	0	s	#coq-Noninterference-s_3a_257
ref	0	s	#coq-Noninterference-s_3a_257
ref	0	L	#coq-Noninterference-L_3a_258
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	s	#coq-Noninterference-s_3a_257
ref	0	merge_states	#coq-Noninterference-merge_states
ref	0	functional_extensionality	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Logic.FunctionalExtensionality.html#functional_extensionality
def	0	split_state_idem	coq-Noninterference-split_state_idem
def	0	s	coq-Noninterference-s_3a_259
def	0	L	coq-Noninterference-L_3a_260
def	0	l	coq-Noninterference-l_3a_261
ref	0	split_state	#coq-Noninterference-split_state
ref	0	split_state	#coq-Noninterference-split_state
ref	0	s	#coq-Noninterference-s_3a_259
ref	0	L	#coq-Noninterference-L_3a_260
ref	0	l	#coq-Noninterference-l_3a_261
ref	0	L	#coq-Noninterference-L_3a_260
ref	0	l	#coq-Noninterference-l_3a_261
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	split_state	#coq-Noninterference-split_state
ref	0	s	#coq-Noninterference-s_3a_259
ref	0	L	#coq-Noninterference-L_3a_260
ref	0	l	#coq-Noninterference-l_3a_261
ref	0	split_state	#coq-Noninterference-split_state
ref	0	functional_extensionality	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Logic.FunctionalExtensionality.html#functional_extensionality
ref	0	=?	#coq-Noninterference-10bc261b3dd7c1dcc5febcd3562044c5
def	0	split_state_orthogonal	coq-Noninterference-split_state_orthogonal
def	0	s	coq-Noninterference-s_3a_262
def	0	L	coq-Noninterference-L_3a_263
def	0	l₁	coq-Noninterference-l1_3a_264
def	0	l₂	coq-Noninterference-l2_3a_265
ref	0	l₁	#coq-Noninterference-l1_3a_264
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	l₂	#coq-Noninterference-l2_3a_265
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	split_state	#coq-Noninterference-split_state
ref	0	split_state	#coq-Noninterference-split_state
ref	0	s	#coq-Noninterference-s_3a_262
ref	0	L	#coq-Noninterference-L_3a_263
ref	0	l₁	#coq-Noninterference-l1_3a_264
ref	0	L	#coq-Noninterference-L_3a_263
ref	0	l₂	#coq-Noninterference-l2_3a_265
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	split_state	#coq-Noninterference-split_state
ref	0	functional_extensionality	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Logic.FunctionalExtensionality.html#functional_extensionality
ref	0	label_eqb_spec	#coq-Noninterference-label_eqb_spec
ref	0	label_eqb_spec	#coq-Noninterference-label_eqb_spec
"#

/-- Links of the Coq block `(links := 72)`. -/
def b72 : String := r#"
def	0	split_sme_state_sme	coq-Noninterference-split_sme_state_sme
def	0	L	coq-Noninterference-L_3a_266
def	0	f	coq-Noninterference-f_3a_267
ref	0	split_state_fun	#coq-Noninterference-split_state_fun
ref	0	L	#coq-Noninterference-L_3a_266
ref	0	sme_state	#coq-Noninterference-sme_state
ref	0	f	#coq-Noninterference-f_3a_267
ref	0	L	#coq-Noninterference-L_3a_266
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	sme	#coq-Noninterference-sme
ref	0	split_state_fun	#coq-Noninterference-split_state_fun
ref	0	L	#coq-Noninterference-L_3a_266
ref	0	f	#coq-Noninterference-f_3a_267
ref	0	functional_extensionality	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Logic.FunctionalExtensionality.html#functional_extensionality
ref	0	functional_extensionality	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Logic.FunctionalExtensionality.html#functional_extensionality
ref	0	split_state_fun	#coq-Noninterference-split_state_fun
ref	0	sme	#coq-Noninterference-sme
ref	0	pair_equal_spec	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#pair_equal_spec
ref	0	sme_state	#coq-Noninterference-sme_state
ref	0	split_merge_public	#coq-Noninterference-split_merge_public
ref	0	split_merge_split_public	#coq-Noninterference-split_merge_split_public
ref	0	sme_state	#coq-Noninterference-sme_state
ref	0	split_merge_split_secret	#coq-Noninterference-split_merge_split_secret
"#

/-- Links of the Coq block `(links := 73)`. -/
def b73 : String := r#"
def	0	merge_state_fun	coq-Noninterference-merge_state_fun
def	0	L	coq-Noninterference-L_3a_268
ref	0	label_map	#coq-Noninterference-label_map
def	0	sf	coq-Noninterference-sf_3a_269
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
def	0	s	coq-Noninterference-s_3a_270
def	0	ps	coq-Noninterference-ps_3a_271
ref	0	sf	#coq-Noninterference-sf_3a_269
ref	0	split_state	#coq-Noninterference-split_state
ref	0	s	#coq-Noninterference-s_3a_270
ref	0	L	#coq-Noninterference-L_3a_268
ref	0	public	#coq-Noninterference-public
ref	0	split_state	#coq-Noninterference-split_state
ref	0	s	#coq-Noninterference-s_3a_270
ref	0	L	#coq-Noninterference-L_3a_268
ref	0	secret	#coq-Noninterference-secret
ref	0	merge_states	#coq-Noninterference-merge_states
ref	0	fst	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#fst
ref	0	ps	#coq-Noninterference-ps_3a_271
ref	0	snd	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#snd
ref	0	ps	#coq-Noninterference-ps_3a_271
ref	0	L	#coq-Noninterference-L_3a_268
def	0	merge_sme_state_sme	coq-Noninterference-merge_sme_state_sme
def	0	L	coq-Noninterference-L_3a_272
def	0	f	coq-Noninterference-f_3a_273
ref	0	sme_state	#coq-Noninterference-sme_state
ref	0	merge_state_fun	#coq-Noninterference-merge_state_fun
ref	0	L	#coq-Noninterference-L_3a_272
ref	0	f	#coq-Noninterference-f_3a_273
ref	0	L	#coq-Noninterference-L_3a_272
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	merge_state_fun	#coq-Noninterference-merge_state_fun
ref	0	L	#coq-Noninterference-L_3a_272
ref	0	sme	#coq-Noninterference-sme
ref	0	f	#coq-Noninterference-f_3a_273
ref	0	functional_extensionality	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Logic.FunctionalExtensionality.html#functional_extensionality
ref	0	functional_extensionality	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Logic.FunctionalExtensionality.html#functional_extensionality
ref	0	merge_state_fun	#coq-Noninterference-merge_state_fun
ref	0	sme_state	#coq-Noninterference-sme_state
ref	0	merge_states	#coq-Noninterference-merge_states
ref	0	split_state_idem	#coq-Noninterference-split_state_idem
ref	0	split_state_orthogonal	#coq-Noninterference-split_state_orthogonal
"#

/-- Links of the Coq block `(links := 74)`. -/
def b74 : String := r#"
def	0	flip	coq-Noninterference-flip
def	0	A	coq-Noninterference-A_3a_274
def	0	B	coq-Noninterference-B_3a_275
def	0	C	coq-Noninterference-C_3a_276
def	0	f	coq-Noninterference-f_3a_277
ref	0	A	#coq-Noninterference-A_3a_274
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	B	#coq-Noninterference-B_3a_275
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	C	#coq-Noninterference-C_3a_276
def	0	b	coq-Noninterference-b_3a_278
def	0	a	coq-Noninterference-a_3a_279
ref	0	f	#coq-Noninterference-f_3a_277
ref	0	a	#coq-Noninterference-a_3a_279
ref	0	b	#coq-Noninterference-b_3a_278
def	0	cinterp	coq-Noninterference-cinterp
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	flip	#coq-Noninterference-flip
def	0	noninterferent_no_while	coq-Noninterference-noninterferent_no_while
def	0	L	coq-Noninterference-L_3a_280
def	0	c	coq-Noninterference-c_3a_281
ref	0	noninterferent_state	#coq-Noninterference-noninterferent_state
ref	0	L	#coq-Noninterference-L_3a_280
ref	0	cinterp	#coq-Noninterference-cinterp
ref	0	c	#coq-Noninterference-c_3a_281
"#

/-- Links of the Coq block `(links := 75)`. -/
def b75 : String := r#"
def	0	secure_com	coq-Noninterference-secure_com
def	0	noninterferent_secure_com	coq-Noninterference-noninterferent_secure_com
ref	0	noninterferent_no_while	#coq-Noninterference-noninterferent_no_while
ref	0	LXP	#coq-Noninterference-LXP
ref	0	secure_com	#coq-Noninterference-secure_com
ref	0	noninterferent_no_while	#coq-Noninterference-noninterferent_no_while
ref	0	noninterferent_state	#coq-Noninterference-noninterferent_state
ref	0	secure_com	#coq-Noninterference-secure_com
ref	0	LXP_public	#coq-Noninterference-LXP_public
ref	0	LXPX	#coq-Noninterference-LXPX
"#

/-- Links of the Coq block `(links := 76)`. -/
def b76 : String := r#"
def	0	secure_ex₁	coq-Noninterference-secure_ex1
def	0	noninterferent_secure_ex₁	coq-Noninterference-noninterferent_secure_ex1
ref	0	noninterferent_no_while	#coq-Noninterference-noninterferent_no_while
ref	0	LXP	#coq-Noninterference-LXP
ref	0	secure_ex₁	#coq-Noninterference-secure_ex1
"#

/-- Links of the Coq block `(links := 77)`. -/
def b77 : String := r#"
def	0	secure_ex₂	coq-Noninterference-secure_ex2
def	0	noninterferent_secure_ex₂	coq-Noninterference-noninterferent_secure_ex2
ref	0	noninterferent_no_while	#coq-Noninterference-noninterferent_no_while
ref	0	LXP	#coq-Noninterference-LXP
ref	0	secure_ex₂	#coq-Noninterference-secure_ex2
"#

/-- Links of the Coq block `(links := 78)`. -/
def b78 : String := r#"
def	0	insecure_com1	coq-Noninterference-insecure_com1
"#

/-- Links of the Coq block `(links := 79)`. -/
def b79 : String := r#"
def	0	interferent_insecure_com1	coq-Noninterference-interferent_insecure_com1
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	noninterferent_no_while	#coq-Noninterference-noninterferent_no_while
ref	0	LXP	#coq-Noninterference-LXP
ref	0	insecure_com1	#coq-Noninterference-insecure_com1
ref	0	noninterferent_no_while	#coq-Noninterference-noninterferent_no_while
ref	0	noninterferent_state	#coq-Noninterference-noninterferent_state
ref	0	insecure_com1	#coq-Noninterference-insecure_com1
ref	0	pub_equiv	#coq-Noninterference-pub_equiv
ref	0	LXP	#coq-Noninterference-LXP
ref	0	LXP_public	#coq-Noninterference-LXP_public
ref	0	LXPX	#coq-Noninterference-LXPX
"#

/-- Links of the Coq block `(links := 80)`. -/
def b80 : String := r#"
def	0	insecure_com_explicit	coq-Noninterference-insecure_com_explicit
def	0	interferent_insecure_com_explicit	coq-Noninterference-interferent_insecure_com_explicit
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	noninterferent_no_while	#coq-Noninterference-noninterferent_no_while
ref	0	LXP	#coq-Noninterference-LXP
ref	0	insecure_com_explicit	#coq-Noninterference-insecure_com_explicit
"#

/-- Links of the Coq block `(links := 81)`. -/
def b81 : String := r#"
def	0	insecure_com2	coq-Noninterference-insecure_com2
"#

/-- Links of the Coq block `(links := 82)`. -/
def b82 : String := r#"
def	0	interferent_insecure_com2	coq-Noninterference-interferent_insecure_com2
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	noninterferent_no_while	#coq-Noninterference-noninterferent_no_while
ref	0	LXP	#coq-Noninterference-LXP
ref	0	insecure_com2	#coq-Noninterference-insecure_com2
ref	0	noninterferent_no_while	#coq-Noninterference-noninterferent_no_while
ref	0	noninterferent_state	#coq-Noninterference-noninterferent_state
ref	0	insecure_com1	#coq-Noninterference-insecure_com1
ref	0	pub_equiv	#coq-Noninterference-pub_equiv
ref	0	LXP	#coq-Noninterference-LXP
ref	0	LXP_public	#coq-Noninterference-LXP_public
ref	0	LXPX	#coq-Noninterference-LXPX
"#

/-- Links of the Coq block `(links := 83)`. -/
def b83 : String := r#"
def	0	insecure_com_implicit	coq-Noninterference-insecure_com_implicit
def	0	interferent_insecure_com_implicit	coq-Noninterference-interferent_insecure_com_implicit
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	noninterferent_no_while	#coq-Noninterference-noninterferent_no_while
ref	0	LXP	#coq-Noninterference-LXP
ref	0	insecure_com_implicit	#coq-Noninterference-insecure_com_implicit
"#

/-- Links of the Coq block `(links := 84)`. -/
def b84 : String := r#"
def	0	sme_no_while	coq-Noninterference-sme_no_while
def	0	c	coq-Noninterference-c_3a_282
ref	0	label_map	#coq-Noninterference-label_map
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	sme_state	#coq-Noninterference-sme_state
ref	0	cinterp	#coq-Noninterference-cinterp
ref	0	c	#coq-Noninterference-c_3a_282
"#

/-- Links of the Coq block `(links := 85)`. -/
def b85 : String := r#"
def	0	noninterferent_sme_no_while	coq-Noninterference-noninterferent_sme_no_while
def	0	c	coq-Noninterference-c_3a_283
def	0	L	coq-Noninterference-L_3a_284
ref	0	noninterferent_state	#coq-Noninterference-noninterferent_state
ref	0	L	#coq-Noninterference-L_3a_284
ref	0	sme_no_while	#coq-Noninterference-sme_no_while
ref	0	c	#coq-Noninterference-c_3a_283
ref	0	L	#coq-Noninterference-L_3a_284
ref	0	noninterferent_sme_state	#coq-Noninterference-noninterferent_sme_state
def	0	transparent_sme_no_while	coq-Noninterference-transparent_sme_no_while
def	0	c	coq-Noninterference-c_3a_285
def	0	L	coq-Noninterference-L_3a_286
ref	0	noninterferent_state	#coq-Noninterference-noninterferent_state
ref	0	L	#coq-Noninterference-L_3a_286
ref	0	cinterp	#coq-Noninterference-cinterp
ref	0	c	#coq-Noninterference-c_3a_285
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	s	coq-Noninterference-s_3a_287
ref	0	cinterp	#coq-Noninterference-cinterp
ref	0	c	#coq-Noninterference-c_3a_285
ref	0	s	#coq-Noninterference-s_3a_287
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	sme_no_while	#coq-Noninterference-sme_no_while
ref	0	c	#coq-Noninterference-c_3a_285
ref	0	L	#coq-Noninterference-L_3a_286
ref	0	s	#coq-Noninterference-s_3a_287
ref	0	sme_no_while	#coq-Noninterference-sme_no_while
ref	0	transparent_sme_state	#coq-Noninterference-transparent_sme_state
"#

/-- Links of the Coq block `(links := 86)`. -/
def b86 : String := r#"
def	0	secure_com1	coq-Noninterference-secure_com1
def	0	sme_insecure_com1	coq-Noninterference-sme_insecure_com1
ref	0	sme_no_while	#coq-Noninterference-sme_no_while
ref	0	insecure_com1	#coq-Noninterference-insecure_com1
ref	0	LXP	#coq-Noninterference-LXP
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	cinterp	#coq-Noninterference-cinterp
ref	0	secure_com1	#coq-Noninterference-secure_com1
ref	0	functional_extensionality	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Logic.FunctionalExtensionality.html#functional_extensionality
ref	0	sme_no_while	#coq-Noninterference-sme_no_while
ref	0	sme_state	#coq-Noninterference-sme_state
ref	0	insecure_com1	#coq-Noninterference-insecure_com1
ref	0	secure_com1	#coq-Noninterference-secure_com1
ref	0	merge_states_update_sec	#coq-Noninterference-merge_states_update_sec
ref	0	merge_states_update_pub	#coq-Noninterference-merge_states_update_pub
ref	0	merge_state_pub_equiv	#coq-Noninterference-merge_state_pub_equiv
ref	0	pub_equiv_split_state	#coq-Noninterference-pub_equiv_split_state
"#

/-- Links of the Coq block `(links := 87)`. -/
def b87 : String := r#"
def	0	insecure_com2'	coq-Noninterference-insecure_com2_27_
def	0	secure_com2'	coq-Noninterference-secure_com2_27_
def	0	sme_insecure_com2'	coq-Noninterference-sme_insecure_com2_27_
ref	0	sme_no_while	#coq-Noninterference-sme_no_while
ref	0	insecure_com2'	#coq-Noninterference-insecure_com2_27_
ref	0	LXP	#coq-Noninterference-LXP
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	cinterp	#coq-Noninterference-cinterp
ref	0	secure_com2'	#coq-Noninterference-secure_com2_27_
ref	0	functional_extensionality	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Logic.FunctionalExtensionality.html#functional_extensionality
ref	0	sme_no_while	#coq-Noninterference-sme_no_while
ref	0	sme_state	#coq-Noninterference-sme_state
ref	0	insecure_com2'	#coq-Noninterference-insecure_com2_27_
ref	0	secure_com2'	#coq-Noninterference-secure_com2_27_
ref	0	=?	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	merge_states_update_pub	#coq-Noninterference-merge_states_update_pub
ref	0	merge_state_pub_equiv	#coq-Noninterference-merge_state_pub_equiv
ref	0	pub_equiv_split_state	#coq-Noninterference-pub_equiv_split_state
ref	0	merge_states_update_pub	#coq-Noninterference-merge_states_update_pub
ref	0	merge_state_pub_equiv	#coq-Noninterference-merge_state_pub_equiv
ref	0	pub_equiv_split_state	#coq-Noninterference-pub_equiv_split_state
"#

/-- Links of the Coq block `(links := 88)`. -/
def b88 : String := r#"
def	0	pX	coq-Noninterference-pX
def	0	pY	coq-Noninterference-pY
def	0	secure_com2	coq-Noninterference-secure_com2
ref	0	pX	#coq-Noninterference-pX
ref	0	pY	#coq-Noninterference-pY
ref	0	pY	#coq-Noninterference-pY
ref	0	pY	#coq-Noninterference-pY
ref	0	pX	#coq-Noninterference-pX
ref	0	pX	#coq-Noninterference-pX
ref	0	pX	#coq-Noninterference-pX
"#

/-- Links of the Coq block `(links := 89)`. -/
def b89 : String := r#"
def	0	psecret	coq-Noninterference-psecret
ref	0	pX	#coq-Noninterference-pX
ref	0	secret	#coq-Noninterference-secret
ref	0	pY	#coq-Noninterference-pY
ref	0	secret	#coq-Noninterference-secret
ref	0	public	#coq-Noninterference-public
def	0	sme_insecure_com2	coq-Noninterference-sme_insecure_com2
def	0	st	coq-Noninterference-st_3a_288
ref	0	pub_equiv	#coq-Noninterference-pub_equiv
ref	0	psecret	#coq-Noninterference-psecret
ref	0	sme_no_while	#coq-Noninterference-sme_no_while
ref	0	insecure_com2	#coq-Noninterference-insecure_com2
ref	0	LXP	#coq-Noninterference-LXP
ref	0	st	#coq-Noninterference-st_3a_288
ref	0	cinterp	#coq-Noninterference-cinterp
ref	0	secure_com2	#coq-Noninterference-secure_com2
ref	0	st	#coq-Noninterference-st_3a_288
ref	0	sme_no_while	#coq-Noninterference-sme_no_while
ref	0	insecure_com2	#coq-Noninterference-insecure_com2
ref	0	LXP	#coq-Noninterference-LXP
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=?	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	sme_no_while	#coq-Noninterference-sme_no_while
ref	0	sme_state	#coq-Noninterference-sme_state
ref	0	insecure_com2	#coq-Noninterference-insecure_com2
ref	0	=?	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	merge_states_update_sec	#coq-Noninterference-merge_states_update_sec
ref	0	merge_state_pub_equiv	#coq-Noninterference-merge_state_pub_equiv
ref	0	pub_equiv_split_state	#coq-Noninterference-pub_equiv_split_state
ref	0	merge_states_update_sec_fst	#coq-Noninterference-merge_states_update_sec_fst
ref	0	merge_states_update_pub_snd	#coq-Noninterference-merge_states_update_pub_snd
ref	0	merge_state_pub_equiv	#coq-Noninterference-merge_state_pub_equiv
ref	0	pub_equiv_split_state	#coq-Noninterference-pub_equiv_split_state
ref	0	pub_equiv	#coq-Noninterference-pub_equiv
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	pX	#coq-Noninterference-pX
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	pY	#coq-Noninterference-pY
ref	0	psecret	#coq-Noninterference-psecret
ref	0	eqb	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#eqb
ref	0	pX	#coq-Noninterference-pX
ref	0	eqb_eq	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#eqb_eq
ref	0	eqb	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#eqb
ref	0	pY	#coq-Noninterference-pY
ref	0	eqb_eq	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#eqb_eq
ref	0	eqb_neq	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#eqb_neq
ref	0	eqb_neq	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#eqb_neq
ref	0	secure_com2	#coq-Noninterference-secure_com2
ref	0	pX	#coq-Noninterference-pX
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=?	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	String.eqb_spec	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#eqb_spec
ref	0	String.eqb_spec	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#eqb_spec
"#

/-- Links of the Coq block `(links := 90)`. -/
def b90 : String := r#"
def	0	secure_com2_simple	coq-Noninterference-secure_com2_simple
def	0	sme_insecure_com2_simple	coq-Noninterference-sme_insecure_com2_simple
ref	0	sme_no_while	#coq-Noninterference-sme_no_while
ref	0	insecure_com2	#coq-Noninterference-insecure_com2
ref	0	LXP	#coq-Noninterference-LXP
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	cinterp	#coq-Noninterference-cinterp
ref	0	secure_com2_simple	#coq-Noninterference-secure_com2_simple
ref	0	functional_extensionality	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Logic.FunctionalExtensionality.html#functional_extensionality
ref	0	sme_no_while	#coq-Noninterference-sme_no_while
ref	0	sme_state	#coq-Noninterference-sme_state
ref	0	insecure_com2	#coq-Noninterference-insecure_com2
ref	0	secure_com2_simple	#coq-Noninterference-secure_com2_simple
ref	0	=?	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	merge_states_update_sec	#coq-Noninterference-merge_states_update_sec
ref	0	merge_state_pub_equiv	#coq-Noninterference-merge_state_pub_equiv
ref	0	pub_equiv_split_state	#coq-Noninterference-pub_equiv_split_state
ref	0	merge_states_update_sec_fst	#coq-Noninterference-merge_states_update_sec_fst
ref	0	merge_states_update_pub_snd	#coq-Noninterference-merge_states_update_pub_snd
ref	0	merge_state_pub_equiv	#coq-Noninterference-merge_state_pub_equiv
ref	0	pub_equiv_split_state	#coq-Noninterference-pub_equiv_split_state
"#

/-- Links of the Coq block `(links := 91)`. -/
def b91 : String := r#"
def	0	noninterferent_com	coq-Noninterference-noninterferent_com
def	0	L	coq-Noninterference-L_3a_289
def	0	c	coq-Noninterference-c_3a_290
def	0	s₁	coq-Noninterference-s1_3a_291
def	0	s₂	coq-Noninterference-s2_3a_292
def	0	s₁'	coq-Noninterference-s1_27__3a_293
def	0	s₂'	coq-Noninterference-s2_27__3a_294
ref	0	pub_equiv	#coq-Noninterference-pub_equiv
ref	0	L	#coq-Noninterference-L_3a_289
ref	0	s₁	#coq-Noninterference-s1_3a_291
ref	0	s₂	#coq-Noninterference-s2_3a_292
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	s₁	#coq-Noninterference-s1_3a_291
ref	0	c	#coq-Noninterference-c_3a_290
ref	0	s₁'	#coq-Noninterference-s1_27__3a_293
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	s₂	#coq-Noninterference-s2_3a_292
ref	0	c	#coq-Noninterference-c_3a_290
ref	0	s₂'	#coq-Noninterference-s2_27__3a_294
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	pub_equiv	#coq-Noninterference-pub_equiv
ref	0	L	#coq-Noninterference-L_3a_289
ref	0	s₁'	#coq-Noninterference-s1_27__3a_293
ref	0	s₂'	#coq-Noninterference-s2_27__3a_294
"#

/-- Links of the Coq block `(links := 92)`. -/
def b92 : String := r#"
def	0	noninterferent_secure_com_a_bit_harder	coq-Noninterference-noninterferent_secure_com_a_bit_harder
ref	0	noninterferent_com	#coq-Noninterference-noninterferent_com
ref	0	LXP	#coq-Noninterference-LXP
ref	0	secure_com	#coq-Noninterference-secure_com
ref	0	noninterferent_com	#coq-Noninterference-noninterferent_com
ref	0	secure_com	#coq-Noninterference-secure_com
ref	0	pub_equiv	#coq-Noninterference-pub_equiv
ref	0	LXP_public	#coq-Noninterference-LXP_public
ref	0	LXPX	#coq-Noninterference-LXPX
"#

/-- Links of the Coq block `(links := 93)`. -/
def b93 : String := r#"
def	0	noninterferent_incX	coq-Noninterference-noninterferent_incX
ref	0	noninterferent_com	#coq-Noninterference-noninterferent_com
ref	0	LXP	#coq-Noninterference-LXP
"#

/-- Links of the Coq block `(links := 94)`. -/
def b94 : String := r#"
def	0	interferent_YtoX_com	coq-Noninterference-interferent_YtoX_com
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	noninterferent_com	#coq-Noninterference-noninterferent_com
ref	0	LXP	#coq-Noninterference-LXP
"#

/-- Links of the Coq block `(links := 95)`. -/
def b95 : String := r#"
def	0	while_ends_guard_false	coq-Noninterference-while_ends_guard_false
def	0	b	coq-Noninterference-b_3a_295
def	0	c	coq-Noninterference-c_3a_296
def	0	s	coq-Noninterference-s_3a_297
def	0	s'	coq-Noninterference-s_27__3a_298
ref	0	s	#coq-Noninterference-s_3a_297
ref	0	b	#coq-Noninterference-b_3a_295
ref	0	c	#coq-Noninterference-c_3a_296
ref	0	s'	#coq-Noninterference-s_27__3a_298
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	s'	#coq-Noninterference-s_27__3a_298
ref	0	b	#coq-Noninterference-b_3a_295
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 96)`. -/
def b96 : String := r#"
def	0	subtract_slowly_leaves_X_eq_0	coq-Noninterference-subtract_slowly_leaves_X_eq_0
def	0	s	coq-Noninterference-s_3a_299
def	0	s'	coq-Noninterference-s_27__3a_300
ref	0	s	#coq-Noninterference-s_3a_299
ref	0	s'	#coq-Noninterference-s_27__3a_300
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	s'	#coq-Noninterference-s_27__3a_300
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	while_ends_guard_false	#coq-Noninterference-while_ends_guard_false
ref	0	negb_false_iff	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Bool.Bool.html#negb_false_iff
ref	0	Nat.eqb_eq	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#Nat.eqb_eq
def	0	noninterferent_subtract_slowly_LXP	coq-Noninterference-noninterferent_subtract_slowly_LXP
ref	0	noninterferent_com	#coq-Noninterference-noninterferent_com
ref	0	LXP	#coq-Noninterference-LXP
ref	0	noninterferent_com	#coq-Noninterference-noninterferent_com
ref	0	pub_equiv	#coq-Noninterference-pub_equiv
ref	0	LXP_public	#coq-Noninterference-LXP_public
ref	0	subtract_slowly_leaves_X_eq_0	#coq-Noninterference-subtract_slowly_leaves_X_eq_0
ref	0	subtract_slowly_leaves_X_eq_0	#coq-Noninterference-subtract_slowly_leaves_X_eq_0
"#

/-- Links of the Coq block `(links := 97)`. -/
def b97 : String := r#"
def	0	LZP	coq-Noninterference-LZP
ref	0	label_map	#coq-Noninterference-label_map
ref	0	public	#coq-Noninterference-public
ref	0	secret	#coq-Noninterference-secret
def	0	LZP_public	coq-Noninterference-LZP_public
def	0	x	coq-Noninterference-x_3a_301
ref	0	LZP	#coq-Noninterference-LZP
ref	0	x	#coq-Noninterference-x_3a_301
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	public	#coq-Noninterference-public
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x	#coq-Noninterference-x_3a_301
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	LZP	#coq-Noninterference-LZP
ref	0	eqb_spec	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#eqb_spec
def	0	interferent_subtract_slowly_LZP	coq-Noninterference-interferent_subtract_slowly_LZP
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	noninterferent_com	#coq-Noninterference-noninterferent_com
ref	0	LZP	#coq-Noninterference-LZP
ref	0	noninterferent_com	#coq-Noninterference-noninterferent_com
ref	0	pub_equiv	#coq-Noninterference-pub_equiv
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	LZP_public	#coq-Noninterference-LZP_public
ref	0	LZP	#coq-Noninterference-LZP
"#

/-- Links of the Coq block `(links := 98)`. -/
def b98 : String := r#"
def	0	assigned_in	coq-Noninterference-assigned_in
def	0	c	coq-Noninterference-c_3a_302
def	0	x	coq-Noninterference-x_3a_303
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
ref	0	c	#coq-Noninterference-c_3a_302
ref	0	x	#coq-Noninterference-x_3a_303
ref	0	=?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#5886275aa8d678ebe8bc38ad41c652c0
ref	0	assigned_in	@Noninterference
ref	0	x	#coq-Noninterference-x_3a_303
ref	0	||	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#081ff67d3116402bb680e8692aa39185
ref	0	assigned_in	@Noninterference
ref	0	x	#coq-Noninterference-x_3a_303
ref	0	assigned_in	@Noninterference
ref	0	x	#coq-Noninterference-x_3a_303
ref	0	||	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#081ff67d3116402bb680e8692aa39185
ref	0	assigned_in	@Noninterference
ref	0	x	#coq-Noninterference-x_3a_303
ref	0	assigned_in	@Noninterference
ref	0	x	#coq-Noninterference-x_3a_303
def	0	ceval_preserves_unassigned	coq-Noninterference-ceval_preserves_unassigned
def	0	c	coq-Noninterference-c_3a_306
def	0	s	coq-Noninterference-s_3a_307
def	0	s'	coq-Noninterference-s_27__3a_308
def	0	x	coq-Noninterference-x_3a_309
ref	0	s	#coq-Noninterference-s_3a_307
ref	0	c	#coq-Noninterference-c_3a_306
ref	0	s'	#coq-Noninterference-s_27__3a_308
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	assigned_in	#coq-Noninterference-assigned_in
ref	0	c	#coq-Noninterference-c_3a_306
ref	0	x	#coq-Noninterference-x_3a_309
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	s	#coq-Noninterference-s_3a_307
ref	0	x	#coq-Noninterference-x_3a_309
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	s'	#coq-Noninterference-s_27__3a_308
ref	0	x	#coq-Noninterference-x_3a_309
ref	0	String.eqb_neq	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#eqb_neq
ref	0	orb_false_iff	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Bool.Bool.html#orb_false_iff
ref	0	orb_false_iff	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Bool.Bool.html#orb_false_iff
ref	0	orb_false_iff	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Bool.Bool.html#orb_false_iff
"#

/-- Links of the Coq block `(links := 99)`. -/
def b99 : String := r#"
def	0	fact_in_coq_preserves_X	coq-Noninterference-fact_in_coq_preserves_X
def	0	s	coq-Noninterference-s_3a_310
def	0	s'	coq-Noninterference-s_27__3a_311
ref	0	s	#coq-Noninterference-s_3a_310
ref	0	s'	#coq-Noninterference-s_27__3a_311
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	s	#coq-Noninterference-s_3a_310
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	s'	#coq-Noninterference-s_27__3a_311
ref	0	ceval_preserves_unassigned	#coq-Noninterference-ceval_preserves_unassigned
def	0	noninterferent_fact_in_coq_LXP	coq-Noninterference-noninterferent_fact_in_coq_LXP
ref	0	noninterferent_com	#coq-Noninterference-noninterferent_com
ref	0	LXP	#coq-Noninterference-LXP
"#

/-- Links of the Coq block `(links := 100)`. -/
def b100 : String := r#"
def	0	fact_in_coq_leaves_Z_eq_0	coq-Noninterference-fact_in_coq_leaves_Z_eq_0
def	0	s	coq-Noninterference-s_3a_312
def	0	s'	coq-Noninterference-s_27__3a_313
ref	0	s	#coq-Noninterference-s_3a_312
ref	0	s'	#coq-Noninterference-s_27__3a_313
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	s'	#coq-Noninterference-s_27__3a_313
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	while_ends_guard_false	#coq-Noninterference-while_ends_guard_false
ref	0	negb_false_iff	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Bool.Bool.html#negb_false_iff
ref	0	Nat.eqb_eq	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#Nat.eqb_eq
def	0	noninterferent_fact_in_coq_LZP	coq-Noninterference-noninterferent_fact_in_coq_LZP
ref	0	noninterferent_com	#coq-Noninterference-noninterferent_com
ref	0	LZP	#coq-Noninterference-LZP
"#

/-- Links of the Coq block `(links := 101)`. -/
def b101 : String := r#"
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	sme_com	coq-Noninterference-sme_com
def	0	L	coq-Noninterference-L_3a_314
ref	0	label_map	#coq-Noninterference-label_map
def	0	c	coq-Noninterference-c_3a_315
def	0	s	coq-Noninterference-s_3a_316
def	0	s'	coq-Noninterference-s_27__3a_317
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	ps	coq-Noninterference-ps_3a_318
def	0	ss	coq-Noninterference-ss_3a_319
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	split_state	#coq-Noninterference-split_state
ref	0	s	#coq-Noninterference-s_3a_316
ref	0	L	#coq-Noninterference-L_3a_314
ref	0	public	#coq-Noninterference-public
ref	0	c	#coq-Noninterference-c_3a_315
ref	0	ps	#coq-Noninterference-ps_3a_318
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	s	#coq-Noninterference-s_3a_316
ref	0	c	#coq-Noninterference-c_3a_315
ref	0	ss	#coq-Noninterference-ss_3a_319
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	merge_states	#coq-Noninterference-merge_states
ref	0	ps	#coq-Noninterference-ps_3a_318
ref	0	ss	#coq-Noninterference-ss_3a_319
ref	0	L	#coq-Noninterference-L_3a_314
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	s'	#coq-Noninterference-s_27__3a_317
"#

/-- Links of the Coq block `(links := 102)`. -/
def b102 : String := r#"
def	0	sme_com_YtoX	coq-Noninterference-sme_com_YtoX
ref	0	sme_com	#coq-Noninterference-sme_com
ref	0	LXP	#coq-Noninterference-LXP
"#

/-- Links of the Coq block `(links := 103)`. -/
def b103 : String := r#"
def	0	noninterferent_com_R	coq-Noninterference-noninterferent_com_R
def	0	R	coq-Noninterference-R_3a_320
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	L	coq-Noninterference-L_3a_321
def	0	c	coq-Noninterference-c_3a_322
def	0	s₁	coq-Noninterference-s1_3a_323
def	0	s₂	coq-Noninterference-s2_3a_324
def	0	s₁'	coq-Noninterference-s1_27__3a_325
def	0	s₂'	coq-Noninterference-s2_27__3a_326
ref	0	pub_equiv	#coq-Noninterference-pub_equiv
ref	0	L	#coq-Noninterference-L_3a_321
ref	0	s₁	#coq-Noninterference-s1_3a_323
ref	0	s₂	#coq-Noninterference-s2_3a_324
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-Noninterference-R_3a_320
ref	0	c	#coq-Noninterference-c_3a_322
ref	0	s₁	#coq-Noninterference-s1_3a_323
ref	0	s₁'	#coq-Noninterference-s1_27__3a_325
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-Noninterference-R_3a_320
ref	0	c	#coq-Noninterference-c_3a_322
ref	0	s₂	#coq-Noninterference-s2_3a_324
ref	0	s₂'	#coq-Noninterference-s2_27__3a_326
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	pub_equiv	#coq-Noninterference-pub_equiv
ref	0	L	#coq-Noninterference-L_3a_321
ref	0	s₁'	#coq-Noninterference-s1_27__3a_325
ref	0	s₂'	#coq-Noninterference-s2_27__3a_326
"#

/-- Links of the Coq block `(links := 104)`. -/
def b104 : String := r#"
def	0	c	coq-Noninterference-c_3a_327
def	0	st	coq-Noninterference-st_3a_328
def	0	st₁	coq-Noninterference-st1_3a_329
def	0	st₂	coq-Noninterference-st2_3a_330
ref	0	st	#coq-Noninterference-st_3a_328
ref	0	c	#coq-Noninterference-c_3a_327
ref	0	st₁	#coq-Noninterference-st1_3a_329
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-Noninterference-st_3a_328
ref	0	c	#coq-Noninterference-c_3a_327
ref	0	st₂	#coq-Noninterference-st2_3a_330
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st₁	#coq-Noninterference-st1_3a_329
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	st₂	#coq-Noninterference-st2_3a_330
def	0	noninterferent_com_sme	coq-Noninterference-noninterferent_com_sme
def	0	L	coq-Noninterference-L_3a_331
def	0	c	coq-Noninterference-c_3a_332
ref	0	noninterferent_com_R	#coq-Noninterference-noninterferent_com_R
ref	0	sme_com	#coq-Noninterference-sme_com
ref	0	L	#coq-Noninterference-L_3a_331
ref	0	L	#coq-Noninterference-L_3a_331
ref	0	c	#coq-Noninterference-c_3a_332
ref	0	noninterferent_com_R	#coq-Noninterference-noninterferent_com_R
ref	0	sme_com	#coq-Noninterference-sme_com
ref	0	pub_equiv_split_iff	#coq-Noninterference-pub_equiv_split_iff
ref	0	pub_equiv_split	#coq-Noninterference-pub_equiv_split
ref	0	functional_extensionality	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Logic.FunctionalExtensionality.html#functional_extensionality
ref	0	pub_equiv_merge_states	#coq-Noninterference-pub_equiv_merge_states
"#

/-- Links of the Coq block `(links := 105)`. -/
def b105 : String := r#"
def	0	somewhat_transparent_sme_com	coq-Noninterference-somewhat_transparent_sme_com
def	0	L	coq-Noninterference-L_3a_333
def	0	c	coq-Noninterference-c_3a_334
ref	0	noninterferent_com	#coq-Noninterference-noninterferent_com
ref	0	L	#coq-Noninterference-L_3a_333
ref	0	c	#coq-Noninterference-c_3a_334
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	s	coq-Noninterference-s_3a_335
def	0	s'	coq-Noninterference-s_27__3a_336
ref	0	sme_com	#coq-Noninterference-sme_com
ref	0	L	#coq-Noninterference-L_3a_333
ref	0	c	#coq-Noninterference-c_3a_334
ref	0	s	#coq-Noninterference-s_3a_335
ref	0	s'	#coq-Noninterference-s_27__3a_336
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	s	#coq-Noninterference-s_3a_335
ref	0	c	#coq-Noninterference-c_3a_334
ref	0	s'	#coq-Noninterference-s_27__3a_336
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	noninterferent_com	#coq-Noninterference-noninterferent_com
ref	0	sme_com	#coq-Noninterference-sme_com
ref	0	pub_equiv	#coq-Noninterference-pub_equiv
ref	0	split_state	#coq-Noninterference-split_state
ref	0	public	#coq-Noninterference-public
ref	0	pub_equiv_sym	#coq-Noninterference-pub_equiv_sym
ref	0	pub_equiv_split_state	#coq-Noninterference-pub_equiv_split_state
ref	0	split_state	#coq-Noninterference-split_state
ref	0	public	#coq-Noninterference-public
ref	0	pub_equiv_sym	#coq-Noninterference-pub_equiv_sym
ref	0	merge_state_pub_equiv	#coq-Noninterference-merge_state_pub_equiv
"#

/-- Links of the Coq block `(links := 106)`. -/
def b106 : String := r#"
def	0	termination_leak	coq-Noninterference-termination_leak
"#

/-- Links of the Coq block `(links := 107)`. -/
def b107 : String := r#"
def	0	st	coq-Noninterference-st_3a_337
def	0	st'	coq-Noninterference-st_27__3a_338
ref	0	~(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	st	#coq-Noninterference-st_3a_337
ref	0	st'	#coq-Noninterference-st_27__3a_338
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
def	0	tini_secure_termination_leak	coq-Noninterference-tini_secure_termination_leak
ref	0	noninterferent_com	#coq-Noninterference-noninterferent_com
ref	0	LXP	#coq-Noninterference-LXP
ref	0	termination_leak	#coq-Noninterference-termination_leak
ref	0	noninterferent_com	#coq-Noninterference-noninterferent_com
ref	0	termination_leak	#coq-Noninterference-termination_leak
ref	0	pub_equiv	#coq-Noninterference-pub_equiv
ref	0	LXP_public	#coq-Noninterference-LXP_public
ref	0	LXPX	#coq-Noninterference-LXPX
"#

/-- Links of the Coq block `(links := 108)`. -/
def b108 : String := r#"
def	0	tsni_com_R	coq-Noninterference-tsni_com_R
def	0	R	coq-Noninterference-R_3a_339
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	L	coq-Noninterference-L_3a_340
def	0	c	coq-Noninterference-c_3a_341
def	0	s₁	coq-Noninterference-s1_3a_342
def	0	s₂	coq-Noninterference-s2_3a_343
def	0	s₁'	coq-Noninterference-s1_27__3a_344
ref	0	R	#coq-Noninterference-R_3a_339
ref	0	c	#coq-Noninterference-c_3a_341
ref	0	s₁	#coq-Noninterference-s1_3a_342
ref	0	s₁'	#coq-Noninterference-s1_27__3a_344
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	pub_equiv	#coq-Noninterference-pub_equiv
ref	0	L	#coq-Noninterference-L_3a_340
ref	0	s₁	#coq-Noninterference-s1_3a_342
ref	0	s₂	#coq-Noninterference-s2_3a_343
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	s₂'	coq-Noninterference-s2_27__3a_345
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	R	#coq-Noninterference-R_3a_339
ref	0	c	#coq-Noninterference-c_3a_341
ref	0	s₂	#coq-Noninterference-s2_3a_343
ref	0	s₂'	#coq-Noninterference-s2_27__3a_345
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	pub_equiv	#coq-Noninterference-pub_equiv
ref	0	L	#coq-Noninterference-L_3a_340
ref	0	s₁'	#coq-Noninterference-s1_27__3a_344
ref	0	s₂'	#coq-Noninterference-s2_27__3a_345
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
"#

/-- Links of the Coq block `(links := 109)`. -/
def b109 : String := r#"
def	0	tsni_incX	coq-Noninterference-tsni_incX
ref	0	tsni_com_R	#coq-Noninterference-tsni_com_R
ref	0	LXP	#coq-Noninterference-LXP
"#

/-- Links of the Coq block `(links := 110)`. -/
def b110 : String := r#"
def	0	tsni_insecure_termination_leak	coq-Noninterference-tsni_insecure_termination_leak
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	tsni_com_R	#coq-Noninterference-tsni_com_R
ref	0	LXP	#coq-Noninterference-LXP
ref	0	termination_leak	#coq-Noninterference-termination_leak
ref	0	tsni_com_R	#coq-Noninterference-tsni_com_R
ref	0	termination_leak	#coq-Noninterference-termination_leak
ref	0	termination_leak	#coq-Noninterference-termination_leak
ref	0	termination_leak	#coq-Noninterference-termination_leak
def	0	x	coq-Noninterference-x_3a_346
ref	0	LXP	#coq-Noninterference-LXP
ref	0	x	#coq-Noninterference-x_3a_346
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	public	#coq-Noninterference-public
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	LXP_public	#coq-Noninterference-LXP_public
"#

/-- Links of the Coq block `(links := 111)`. -/
def b111 : String := r#"
def	0	tsni_noninterferent	coq-Noninterference-tsni_noninterferent
def	0	L	coq-Noninterference-L_3a_348
def	0	c	coq-Noninterference-c_3a_349
ref	0	tsni_com_R	#coq-Noninterference-tsni_com_R
ref	0	L	#coq-Noninterference-L_3a_348
ref	0	c	#coq-Noninterference-c_3a_349
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	noninterferent_com_R	#coq-Noninterference-noninterferent_com_R
ref	0	L	#coq-Noninterference-L_3a_348
ref	0	c	#coq-Noninterference-c_3a_349
ref	0	noninterferent_com_R	#coq-Noninterference-noninterferent_com_R
ref	0	tsni_com_R	#coq-Noninterference-tsni_com_R
"#

/-- Links of the Coq block `(links := 112)`. -/
def b112 : String := r#"
def	0	noninterferent_not_tsni	coq-Noninterference-noninterferent_not_tsni
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
def	0	L	coq-Noninterference-L_3a_350
def	0	c	coq-Noninterference-c_3a_351
ref	0	noninterferent_com_R	#coq-Noninterference-noninterferent_com_R
ref	0	L	#coq-Noninterference-L_3a_350
ref	0	c	#coq-Noninterference-c_3a_351
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tsni_com_R	#coq-Noninterference-tsni_com_R
ref	0	L	#coq-Noninterference-L_3a_350
ref	0	c	#coq-Noninterference-c_3a_351
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	tsni_insecure_termination_leak	#coq-Noninterference-tsni_insecure_termination_leak
ref	0	tini_secure_termination_leak	#coq-Noninterference-tini_secure_termination_leak
"#

/-- Links of the Coq block `(links := 113)`. -/
def b113 : String := r#"
def	0	terminating_noninterferent_tsni	coq-Noninterference-terminating_noninterferent_tsni
def	0	L	coq-Noninterference-L_3a_352
def	0	c	coq-Noninterference-c_3a_353
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	s	coq-Noninterference-s_3a_354
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	s'	coq-Noninterference-s_27__3a_355
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	s	#coq-Noninterference-s_3a_354
ref	0	c	#coq-Noninterference-c_3a_353
ref	0	s'	#coq-Noninterference-s_27__3a_355
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	noninterferent_com_R	#coq-Noninterference-noninterferent_com_R
ref	0	L	#coq-Noninterference-L_3a_352
ref	0	c	#coq-Noninterference-c_3a_353
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tsni_com_R	#coq-Noninterference-tsni_com_R
ref	0	L	#coq-Noninterference-L_3a_352
ref	0	c	#coq-Noninterference-c_3a_353
ref	0	noninterferent_com_R	#coq-Noninterference-noninterferent_com_R
ref	0	tsni_com_R	#coq-Noninterference-tsni_com_R
"#

/-- Links of the Coq block `(links := 114)`. -/
def b114 : String := r#"
def	0	subtract_slowly_terminates	coq-Noninterference-subtract_slowly_terminates
def	0	s	coq-Noninterference-s_3a_356
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	s'	coq-Noninterference-s_27__3a_357
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	s	#coq-Noninterference-s_3a_356
ref	0	s'	#coq-Noninterference-s_27__3a_357
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	1	-	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#::nat_scope:x_'-'_x
ref	1	-	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#::nat_scope:x_'-'_x
ref	1	-	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#::nat_scope:x_'-'_x
ref	1	-	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#::nat_scope:x_'-'_x
def	0	tsni_secure_subtract_slowly	coq-Noninterference-tsni_secure_subtract_slowly
ref	0	tsni_com_R	#coq-Noninterference-tsni_com_R
ref	0	LXP	#coq-Noninterference-LXP
ref	0	terminating_noninterferent_tsni	#coq-Noninterference-terminating_noninterferent_tsni
ref	0	subtract_slowly_terminates	#coq-Noninterference-subtract_slowly_terminates
ref	0	noninterferent_subtract_slowly_LXP	#coq-Noninterference-noninterferent_subtract_slowly_LXP
"#

/-- Links of the Coq block `(links := 115)`. -/
def b115 : String := r#"
def	0	tsni_transparent_sme_com	coq-Noninterference-tsni_transparent_sme_com
def	0	L	coq-Noninterference-L_3a_358
def	0	c	coq-Noninterference-c_3a_359
ref	0	tsni_com_R	#coq-Noninterference-tsni_com_R
ref	0	L	#coq-Noninterference-L_3a_358
ref	0	c	#coq-Noninterference-c_3a_359
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	s	coq-Noninterference-s_3a_360
def	0	s'	coq-Noninterference-s_27__3a_361
ref	0	s	#coq-Noninterference-s_3a_360
ref	0	c	#coq-Noninterference-c_3a_359
ref	0	s'	#coq-Noninterference-s_27__3a_361
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	sme_com	#coq-Noninterference-sme_com
ref	0	L	#coq-Noninterference-L_3a_358
ref	0	c	#coq-Noninterference-c_3a_359
ref	0	s	#coq-Noninterference-s_3a_360
ref	0	s'	#coq-Noninterference-s_27__3a_361
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tsni_com_R	#coq-Noninterference-tsni_com_R
ref	0	sme_com	#coq-Noninterference-sme_com
ref	0	pub_equiv	#coq-Noninterference-pub_equiv
ref	0	split_state	#coq-Noninterference-split_state
ref	0	public	#coq-Noninterference-public
ref	0	pub_equiv_sym	#coq-Noninterference-pub_equiv_sym
ref	0	pub_equiv_split_state	#coq-Noninterference-pub_equiv_split_state
ref	0	split_state	#coq-Noninterference-split_state
ref	0	public	#coq-Noninterference-public
ref	0	merge_state_pub_equiv	#coq-Noninterference-merge_state_pub_equiv
ref	0	pub_equiv_sym	#coq-Noninterference-pub_equiv_sym
ref	0	split_state	#coq-Noninterference-split_state
ref	0	public	#coq-Noninterference-public
ref	0	pub_equiv_sym	#coq-Noninterference-pub_equiv_sym
ref	0	merge_state_pub_equiv	#coq-Noninterference-merge_state_pub_equiv
"#

/-- Links of the Coq block `(links := 116)`. -/
def b116 : String := r#"
def	0	TSNICOUNTER	coq-Noninterference-TSNICOUNTER
def	0	counter	coq-Noninterference-counter
def	0	s₁	coq-Noninterference-s1
def	0	s₂	coq-Noninterference-s2
def	0	s₁'	coq-Noninterference-s1_27_
ref	0	s₁	#coq-Noninterference-s1
def	0	counter_s1_terminates_s₁'	coq-Noninterference-counter_s1_terminates_s1_27_
ref	0	s₁	#coq-Noninterference-s1
ref	0	counter	#coq-Noninterference-counter
ref	0	s₁'	#coq-Noninterference-s1_27_
ref	0	counter	#coq-Noninterference-counter
ref	0	s₁	#coq-Noninterference-s1
def	0	counter_s2_loops	coq-Noninterference-counter_s2_loops
def	0	s₂'	coq-Noninterference-s2_27__3a_362
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	s₂	#coq-Noninterference-s2
ref	0	counter	#coq-Noninterference-counter
ref	0	s₂'	#coq-Noninterference-s2_27__3a_362
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	counter	#coq-Noninterference-counter
def	0	s	coq-Noninterference-s_3a_363
def	0	s'	coq-Noninterference-s_27__3a_364
ref	0	s	#coq-Noninterference-s_3a_363
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	s	#coq-Noninterference-s_3a_363
ref	0	s'	#coq-Noninterference-s_27__3a_364
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
def	0	initial_pub_equiv	coq-Noninterference-initial_pub_equiv
ref	0	pub_equiv	#coq-Noninterference-pub_equiv
ref	0	LXP	#coq-Noninterference-LXP
ref	0	s₁	#coq-Noninterference-s1
ref	0	s₂	#coq-Noninterference-s2
ref	0	s₁	#coq-Noninterference-s1
ref	0	s₂	#coq-Noninterference-s2
ref	0	pub_equiv	#coq-Noninterference-pub_equiv
ref	0	LXP_public	#coq-Noninterference-LXP_public
def	0	not_tsni_counter	coq-Noninterference-not_tsni_counter
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	tsni_com_R	#coq-Noninterference-tsni_com_R
ref	0	LXP	#coq-Noninterference-LXP
ref	0	counter	#coq-Noninterference-counter
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	tsni_com_R	#coq-Noninterference-tsni_com_R
ref	0	counter_s1_terminates_s₁'	#coq-Noninterference-counter_s1_terminates_s1_27_
ref	0	initial_pub_equiv	#coq-Noninterference-initial_pub_equiv
ref	0	counter_s2_loops	#coq-Noninterference-counter_s2_loops
def	0	sme_counter_s1_terminates_s₁'	coq-Noninterference-sme_counter_s1_terminates_s1_27_
ref	0	sme_com	#coq-Noninterference-sme_com
ref	0	LXP	#coq-Noninterference-LXP
ref	0	counter	#coq-Noninterference-counter
ref	0	s₁	#coq-Noninterference-s1
ref	0	s₁'	#coq-Noninterference-s1_27_
ref	0	sme_com	#coq-Noninterference-sme_com
ref	0	counter	#coq-Noninterference-counter
ref	0	s₁'	#coq-Noninterference-s1_27_
ref	0	s₁'	#coq-Noninterference-s1_27_
ref	0	split_state	#coq-Noninterference-split_state
ref	0	s₁	#coq-Noninterference-s1
ref	0	LXP	#coq-Noninterference-LXP
ref	0	public	#coq-Noninterference-public
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	s₁	#coq-Noninterference-s1
ref	0	functional_extensionality	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Logic.FunctionalExtensionality.html#functional_extensionality
ref	0	LXP	#coq-Noninterference-LXP
ref	0	split_state_public_id	#coq-Noninterference-split_state_public_id
ref	0	split_state_secret_zero	#coq-Noninterference-split_state_secret_zero
ref	0	s₁	#coq-Noninterference-s1
ref	0	String.eqb_spec	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#eqb_spec
ref	0	String.eqb_spec	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#eqb_spec
ref	0	counter_s1_terminates_s₁'	#coq-Noninterference-counter_s1_terminates_s1_27_
ref	0	counter_s1_terminates_s₁'	#coq-Noninterference-counter_s1_terminates_s1_27_
ref	0	functional_extensionality	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Logic.FunctionalExtensionality.html#functional_extensionality
ref	0	merge_states	#coq-Noninterference-merge_states
ref	0	LXP	#coq-Noninterference-LXP
ref	0	public	#coq-Noninterference-public
ref	0	secret	#coq-Noninterference-secret
def	0	sme_counter_s2_loops	coq-Noninterference-sme_counter_s2_loops
def	0	s₂'	coq-Noninterference-s2_27__3a_367
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	sme_com	#coq-Noninterference-sme_com
ref	0	LXP	#coq-Noninterference-LXP
ref	0	counter	#coq-Noninterference-counter
ref	0	s₂	#coq-Noninterference-s2
ref	0	s₂'	#coq-Noninterference-s2_27__3a_367
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	not	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#not
ref	0	sme_com	#coq-Noninterference-sme_com
ref	0	counter_s2_loops	#coq-Noninterference-counter_s2_loops
def	0	not_tsni_sme_com	coq-Noninterference-not_tsni_sme_com
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	tsni_com_R	#coq-Noninterference-tsni_com_R
ref	0	sme_com	#coq-Noninterference-sme_com
ref	0	LXP	#coq-Noninterference-LXP
ref	0	LXP	#coq-Noninterference-LXP
ref	0	counter	#coq-Noninterference-counter
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	tsni_com_R	#coq-Noninterference-tsni_com_R
ref	0	sme_counter_s1_terminates_s₁'	#coq-Noninterference-sme_counter_s1_terminates_s1_27_
ref	0	initial_pub_equiv	#coq-Noninterference-initial_pub_equiv
ref	0	sme_counter_s2_loops	#coq-Noninterference-sme_counter_s2_loops
ref	0	TSNICOUNTER	#coq-Noninterference-TSNICOUNTER
"#

end SECF.Noninterference.CoqLinks

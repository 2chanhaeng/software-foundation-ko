/-!
The identifier links of the Coq blocks of `LF.Auto`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace LF.Auto.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	Arith	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.Arith.html#
ref	0	List	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#
ref	0	Lia	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.micromega.Lia.html#
ref	0	Strings.String	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#
ref	0	Maps	@Maps
ref	0	Imp	@Imp
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	ceval_deterministic	coq-Auto-ceval_deterministic
def	0	c	coq-Auto-c_3a_1
def	0	st	coq-Auto-st_3a_2
def	0	st₁	coq-Auto-st1_3a_3
def	0	st₂	coq-Auto-st2_3a_4
ref	0	st	#coq-Auto-st_3a_2
ref	0	=[	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	c	#coq-Auto-c_3a_1
ref	0	]=>	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	st₁	#coq-Auto-st1_3a_3
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-Auto-st_3a_2
ref	0	=[	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	c	#coq-Auto-c_3a_1
ref	0	]=>	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	st₂	#coq-Auto-st2_3a_4
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st₁	#coq-Auto-st1_3a_3
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	st₂	#coq-Auto-st2_3a_4
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	auto_example_1	coq-Auto-auto_example_1
def	0	P	coq-Auto-P_3a_5
def	0	Q	coq-Auto-Q_3a_6
def	0	R	coq-Auto-R_3a_7
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Auto-P_3a_5
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-Auto-Q_3a_6
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-Auto-Q_3a_6
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-Auto-R_3a_7
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Auto-P_3a_5
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-Auto-R_3a_7
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	auto_example_1'	coq-Auto-auto_example_1_27_
def	0	P	coq-Auto-P_3a_8
def	0	Q	coq-Auto-Q_3a_9
def	0	R	coq-Auto-R_3a_10
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Auto-P_3a_8
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-Auto-Q_3a_9
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-Auto-Q_3a_9
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-Auto-R_3a_10
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Auto-P_3a_8
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-Auto-R_3a_10
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	auto_example_2	coq-Auto-auto_example_2
def	0	P	coq-Auto-P_3a_11
def	0	Q	coq-Auto-Q_3a_12
def	0	R	coq-Auto-R_3a_13
def	0	S	coq-Auto-S_3a_14
def	0	T	coq-Auto-T_3a_15
def	0	U	coq-Auto-U_3a_16
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Auto-P_3a_11
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-Auto-Q_3a_12
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Auto-P_3a_11
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-Auto-R_3a_13
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	T	#coq-Auto-T_3a_15
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-Auto-R_3a_13
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	S	#coq-Auto-S_3a_14
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	T	#coq-Auto-T_3a_15
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	U	#coq-Auto-U_3a_16
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	((	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Auto-P_3a_11
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-Auto-Q_3a_12
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Auto-P_3a_11
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	S	#coq-Auto-S_3a_14
ref	0	))	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	T	#coq-Auto-T_3a_15
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Auto-P_3a_11
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	U	#coq-Auto-U_3a_16
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	auto_algorithm	coq-Auto-auto_algorithm
def	0	P	coq-Auto-P_3a_17
def	0	Q	coq-Auto-Q_3a_18
def	0	R	coq-Auto-R_3a_19
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-Auto-Q_3a_18
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-Auto-R_3a_19
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	((	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Auto-P_3a_17
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Auto-P_3a_17
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-Auto-R_3a_19
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-Auto-R_3a_19
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	auto_example_3	coq-Auto-auto_example_3
def	0	P	coq-Auto-P_3a_20
def	0	Q	coq-Auto-Q_3a_21
def	0	R	coq-Auto-R_3a_22
def	0	S	coq-Auto-S_3a_23
def	0	T	coq-Auto-T_3a_24
def	0	U	coq-Auto-U_3a_25
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Auto-P_3a_20
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-Auto-Q_3a_21
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-Auto-Q_3a_21
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-Auto-R_3a_22
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-Auto-R_3a_22
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	S	#coq-Auto-S_3a_23
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	S	#coq-Auto-S_3a_23
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	T	#coq-Auto-T_3a_24
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	T	#coq-Auto-T_3a_24
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	U	#coq-Auto-U_3a_25
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Auto-P_3a_20
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	U	#coq-Auto-U_3a_25
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	auto_example_4	coq-Auto-auto_example_4
def	0	P	coq-Auto-P_3a_26
def	0	Q	coq-Auto-Q_3a_27
def	0	R	coq-Auto-R_3a_28
ref	0	Q	#coq-Auto-Q_3a_27
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-Auto-Q_3a_27
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-Auto-R_3a_28
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Auto-P_3a_26
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	Q	#coq-Auto-Q_3a_27
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	R	#coq-Auto-R_3a_28
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	auto_example_4'	coq-Auto-auto_example_4_27_
def	0	P	coq-Auto-P_3a_29
def	0	Q	coq-Auto-Q_3a_30
def	0	R	coq-Auto-R_3a_31
ref	0	Q	#coq-Auto-Q_3a_30
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-Auto-Q_3a_30
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-Auto-R_3a_31
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Auto-P_3a_29
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	Q	#coq-Auto-Q_3a_30
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	R	#coq-Auto-R_3a_31
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
ref	0	or_intror	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#or_intror
def	0	A	coq-Auto-A_3a_32
def	0	B	coq-Auto-B_3a_33
ref	0	B	#coq-Auto-B_3a_33
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	A	#coq-Auto-A_3a_32
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	B	#coq-Auto-B_3a_33
ref	0	conj	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#conj
def	0	A	coq-Auto-A_3a_34
def	0	B	coq-Auto-B_3a_35
ref	0	A	#coq-Auto-A_3a_34
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	B	#coq-Auto-B_3a_35
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	A	#coq-Auto-A_3a_34
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	B	#coq-Auto-B_3a_35
def	0	auto_example_5	coq-Auto-auto_example_5
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
ref	0	eq_refl	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#eq_refl
def	0	A	coq-Auto-A_3a_36
def	0	x	coq-Auto-x_3a_37
ref	0	A	#coq-Auto-A_3a_36
ref	0	x	#coq-Auto-x_3a_37
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	x	#coq-Auto-x_3a_37
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	le_antisym	coq-Auto-le_antisym
def	0	n	coq-Auto-n_3a_38
def	0	m	coq-Auto-m_3a_39
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-Auto-n_3a_38
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	m	#coq-Auto-m_3a_39
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	m	#coq-Auto-m_3a_39
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	n	#coq-Auto-n_3a_38
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-Auto-n_3a_38
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-Auto-m_3a_39
def	0	auto_example_6	coq-Auto-auto_example_6
def	0	n	coq-Auto-n_3a_40
def	0	m	coq-Auto-m_3a_41
def	0	p	coq-Auto-p_3a_42
def	0	q	coq-Auto-q_3a_43
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	p	#coq-Auto-p_3a_42
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	q	#coq-Auto-q_3a_43
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-Auto-n_3a_40
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	m	#coq-Auto-m_3a_41
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	m	#coq-Auto-m_3a_41
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	n	#coq-Auto-n_3a_40
ref	0	))	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	p	#coq-Auto-p_3a_42
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	q	#coq-Auto-q_3a_43
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-Auto-n_3a_40
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-Auto-m_3a_41
ref	0	le_antisym	#coq-Auto-le_antisym
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	auto_example_6'	coq-Auto-auto_example_6_27_
def	0	n	coq-Auto-n_3a_44
def	0	m	coq-Auto-m_3a_45
def	0	p	coq-Auto-p_3a_46
def	0	q	coq-Auto-q_3a_47
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	p	#coq-Auto-p_3a_46
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	q	#coq-Auto-q_3a_47
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-Auto-n_3a_44
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	m	#coq-Auto-m_3a_45
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	m	#coq-Auto-m_3a_45
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	n	#coq-Auto-n_3a_44
ref	0	))	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	p	#coq-Auto-p_3a_46
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	q	#coq-Auto-q_3a_47
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-Auto-n_3a_44
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-Auto-m_3a_45
def	0	is_fortytwo	coq-Auto-is_fortytwo
def	0	x	coq-Auto-x_3a_48
ref	0	x	#coq-Auto-x_3a_48
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	auto_example_7	coq-Auto-auto_example_7
def	0	x	coq-Auto-x_3a_49
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x	#coq-Auto-x_3a_49
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	x	#coq-Auto-x_3a_49
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	is_fortytwo	#coq-Auto-is_fortytwo
ref	0	x	#coq-Auto-x_3a_49
ref	0	is_fortytwo	#coq-Auto-is_fortytwo
def	0	auto_example_7'	coq-Auto-auto_example_7_27_
def	0	x	coq-Auto-x_3a_50
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x	#coq-Auto-x_3a_50
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	x	#coq-Auto-x_3a_50
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	is_fortytwo	#coq-Auto-is_fortytwo
ref	0	x	#coq-Auto-x_3a_50
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
def	0	ceval_deterministic'	coq-Auto-ceval_deterministic_27_
def	0	c	coq-Auto-c_3a_51
def	0	st	coq-Auto-st_3a_52
def	0	st₁	coq-Auto-st1_3a_53
def	0	st₂	coq-Auto-st2_3a_54
ref	0	st	#coq-Auto-st_3a_52
ref	0	=[	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	c	#coq-Auto-c_3a_51
ref	0	]=>	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	st₁	#coq-Auto-st1_3a_53
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-Auto-st_3a_52
ref	0	=[	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	c	#coq-Auto-c_3a_51
ref	0	]=>	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	st₂	#coq-Auto-st2_3a_54
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st₁	#coq-Auto-st1_3a_53
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	st₂	#coq-Auto-st2_3a_54
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
def	0	ceval_deterministic'_alt	coq-Auto-ceval_deterministic_27__alt
def	0	c	coq-Auto-c_3a_55
def	0	st	coq-Auto-st_3a_56
def	0	st₁	coq-Auto-st1_3a_57
def	0	st₂	coq-Auto-st2_3a_58
ref	0	st	#coq-Auto-st_3a_56
ref	0	=[	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	c	#coq-Auto-c_3a_55
ref	0	]=>	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	st₁	#coq-Auto-st1_3a_57
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-Auto-st_3a_56
ref	0	=[	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	c	#coq-Auto-c_3a_55
ref	0	]=>	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	st₂	#coq-Auto-st2_3a_58
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st₁	#coq-Auto-st1_3a_57
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	st₂	#coq-Auto-st2_3a_58
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
ref	0	IndProp	@IndProp
def	0	Exercises	coq-Auto-Exercises
ref	0	IndProp	@IndProp
ref	0	Pumping	#coq-IndProp-Pumping
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
def	0	pumping_constant_ge_1	coq-Auto-Exercises_2e_pumping_constant_ge_1
def	0	T	coq-Auto-T_3a_59
def	0	re	coq-Auto-re_3a_60
ref	0	reg_exp	#coq-IndProp-reg_exp
ref	0	T	#coq-Auto-T_3a_59
ref	0	pumping_constant	#coq-IndProp-Pumping_2e_pumping_constant
ref	0	re	#coq-Auto-re_3a_60
ref	0	≥	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#73030c22bc0b1fa771c65aa5414c65f9
def	0	manual_grade_for_pumping_constant_ge_1_redux	coq-Auto-Exercises_2e_manual_grade_for_pumping_constant_ge_1_redux
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	#coq-Poly-11c698c8685bb8ab1cf725545c085ac4
ref	0	string	#coq-IndProp-string
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
def	0	re_opt	coq-Auto-Exercises_2e_re_opt
def	0	T	coq-Auto-T_3a_61
def	0	re	coq-Auto-re_3a_62
ref	0	reg_exp	#coq-IndProp-reg_exp
ref	0	T	#coq-Auto-T_3a_61
ref	0	reg_exp	#coq-IndProp-reg_exp
ref	0	T	#coq-Auto-T_3a_61
ref	0	re	#coq-Auto-re_3a_62
ref	0	App	#coq-IndProp-App
ref	0	EmptySet	#coq-IndProp-EmptySet
ref	0	EmptySet	#coq-IndProp-EmptySet
ref	0	App	#coq-IndProp-App
ref	0	EmptyStr	#coq-IndProp-EmptyStr
ref	0	re_opt	@Auto
ref	0	App	#coq-IndProp-App
ref	0	EmptyStr	#coq-IndProp-EmptyStr
ref	0	re_opt	@Auto
ref	0	App	#coq-IndProp-App
ref	0	App	#coq-IndProp-App
ref	0	re_opt	@Auto
ref	0	re_opt	@Auto
ref	0	Union	#coq-IndProp-Union
ref	0	EmptySet	#coq-IndProp-EmptySet
ref	0	re_opt	@Auto
ref	0	Union	#coq-IndProp-Union
ref	0	EmptySet	#coq-IndProp-EmptySet
ref	0	re_opt	@Auto
ref	0	Union	#coq-IndProp-Union
ref	0	Union	#coq-IndProp-Union
ref	0	re_opt	@Auto
ref	0	re_opt	@Auto
ref	0	Star	#coq-IndProp-Star
ref	0	EmptySet	#coq-IndProp-EmptySet
ref	0	EmptyStr	#coq-IndProp-EmptyStr
ref	0	Star	#coq-IndProp-Star
ref	0	EmptyStr	#coq-IndProp-EmptyStr
ref	0	EmptyStr	#coq-IndProp-EmptyStr
ref	0	Star	#coq-IndProp-Star
ref	0	Star	#coq-IndProp-Star
ref	0	re_opt	@Auto
ref	0	re	#coq-Auto-re_3a_62
ref	0	EmptySet	#coq-IndProp-EmptySet
ref	0	EmptySet	#coq-IndProp-EmptySet
ref	0	EmptyStr	#coq-IndProp-EmptyStr
ref	0	EmptyStr	#coq-IndProp-EmptyStr
ref	0	Char	#coq-IndProp-Char
ref	0	Char	#coq-IndProp-Char
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
def	0	re_opt_match	coq-Auto-Exercises_2e_re_opt_match
def	0	T	coq-Auto-T_3a_65
def	0	re	coq-Auto-re_3a_66
ref	0	reg_exp	#coq-IndProp-reg_exp
ref	0	T	#coq-Auto-T_3a_65
def	0	s	coq-Auto-s_3a_67
ref	0	s	#coq-Auto-s_3a_67
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re	#coq-Auto-re_3a_66
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	s	#coq-Auto-s_3a_67
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re_opt	#coq-Auto-Exercises_2e_re_opt
ref	0	re	#coq-Auto-re_3a_66
ref	0	MEmpty	#coq-IndProp-MEmpty
ref	0	MChar	#coq-IndProp-MChar
ref	0	app_nil_r	#coq-Poly-app_nil_r
ref	0	MApp	#coq-IndProp-MApp
ref	0	MApp	#coq-IndProp-MApp
ref	0	MApp	#coq-IndProp-MApp
ref	0	MApp	#coq-IndProp-MApp
ref	0	app_nil_r	#coq-Poly-app_nil_r
ref	0	MApp	#coq-IndProp-MApp
ref	0	MApp	#coq-IndProp-MApp
ref	0	MApp	#coq-IndProp-MApp
ref	0	MApp	#coq-IndProp-MApp
ref	0	app_nil_r	#coq-Poly-app_nil_r
ref	0	MApp	#coq-IndProp-MApp
ref	0	MApp	#coq-IndProp-MApp
ref	0	MApp	#coq-IndProp-MApp
ref	0	MApp	#coq-IndProp-MApp
ref	0	app_nil_r	#coq-Poly-app_nil_r
ref	0	MApp	#coq-IndProp-MApp
ref	0	MApp	#coq-IndProp-MApp
ref	0	MApp	#coq-IndProp-MApp
ref	0	MApp	#coq-IndProp-MApp
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MEmpty	#coq-IndProp-MEmpty
ref	0	MEmpty	#coq-IndProp-MEmpty
ref	0	MStar0	#coq-IndProp-MStar0
ref	0	MStar0	#coq-IndProp-MStar0
ref	0	MStar0	#coq-IndProp-MStar0
ref	0	MStar0	#coq-IndProp-MStar0
ref	0	MStar0	#coq-IndProp-MStar0
ref	0	MStar0	#coq-IndProp-MStar0
ref	0	MStar0	#coq-IndProp-MStar0
ref	0	MStar0	#coq-IndProp-MStar0
ref	0	MStar0	#coq-IndProp-MStar0
ref	0	MEmpty	#coq-IndProp-MEmpty
ref	0	star_app	#coq-IndProp-star_app
ref	0	MStar1	#coq-IndProp-MStar1
ref	0	star_app	#coq-IndProp-star_app
ref	0	MStar1	#coq-IndProp-MStar1
ref	0	star_app	#coq-IndProp-star_app
ref	0	MStar1	#coq-IndProp-MStar1
ref	0	star_app	#coq-IndProp-star_app
ref	0	MStar1	#coq-IndProp-MStar1
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
def	0	re_opt_match''	coq-Auto-Exercises_2e_re_opt_match_27__27_
def	0	T	coq-Auto-T_3a_68
def	0	re	coq-Auto-re_3a_69
ref	0	reg_exp	#coq-IndProp-reg_exp
ref	0	T	#coq-Auto-T_3a_68
def	0	s	coq-Auto-s_3a_70
ref	0	s	#coq-Auto-s_3a_70
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re	#coq-Auto-re_3a_69
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	s	#coq-Auto-s_3a_70
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re_opt	#coq-Auto-Exercises_2e_re_opt
ref	0	re	#coq-Auto-re_3a_69
def	0	manual_grade_for_re_opt_match''	coq-Auto-Exercises_2e_manual_grade_for_re_opt_match_27__27_
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	#coq-Poly-11c698c8685bb8ab1cf725545c085ac4
ref	0	string	#coq-IndProp-string
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
def	0	pumping	coq-Auto-Exercises_2e_pumping
def	0	T	coq-Auto-T_3a_71
def	0	re	coq-Auto-re_3a_72
ref	0	reg_exp	#coq-IndProp-reg_exp
ref	0	T	#coq-Auto-T_3a_71
def	0	s	coq-Auto-s_3a_73
ref	0	s	#coq-Auto-s_3a_73
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re	#coq-Auto-re_3a_72
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	pumping_constant	#coq-IndProp-Pumping_2e_pumping_constant
ref	0	re	#coq-Auto-re_3a_72
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	length	#coq-Poly-length
ref	0	s	#coq-Auto-s_3a_73
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	s₁	coq-Auto-s1_3a_74
def	0	s₂	coq-Auto-s2_3a_75
def	0	s₃	coq-Auto-s3_3a_76
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	s	#coq-Auto-s_3a_73
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	s₁	#coq-Auto-s1_3a_74
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₂	#coq-Auto-s2_3a_75
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₃	#coq-Auto-s3_3a_76
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	s₂	#coq-Auto-s2_3a_75
ref	0	≠	#coq-Logic-_3a__3a_type_scope_3a_x__27__3c__3e__27__x
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	length	#coq-Poly-length
ref	0	s₁	#coq-Auto-s1_3a_74
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	length	#coq-Poly-length
ref	0	s₂	#coq-Auto-s2_3a_75
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	pumping_constant	#coq-IndProp-Pumping_2e_pumping_constant
ref	0	re	#coq-Auto-re_3a_72
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
def	0	m	coq-Auto-m_3a_77
ref	0	s₁	#coq-Auto-s1_3a_74
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	napp	#coq-IndProp-Pumping_2e_napp
ref	0	m	#coq-Auto-m_3a_77
ref	0	s₂	#coq-Auto-s2_3a_75
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₃	#coq-Auto-s3_3a_76
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re	#coq-Auto-re_3a_72
def	0	manual_grade_for_pumping_redux_strong	coq-Auto-Exercises_2e_manual_grade_for_pumping_redux_strong
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	#coq-Poly-11c698c8685bb8ab1cf725545c085ac4
ref	0	string	#coq-IndProp-string
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
"#

/-- Links of the Coq block `(links := 22)`. -/
def b22 : String := r#"
ref	0	Exercises	#coq-Auto-Exercises
"#

/-- Links of the Coq block `(links := 23)`. -/
def b23 : String := r#"
def	0	ceval_deterministic''	coq-Auto-ceval_deterministic_27__27_
def	0	c	coq-Auto-c_3a_78
def	0	st	coq-Auto-st_3a_79
def	0	st₁	coq-Auto-st1_3a_80
def	0	st₂	coq-Auto-st2_3a_81
ref	0	st	#coq-Auto-st_3a_79
ref	0	=[	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	c	#coq-Auto-c_3a_78
ref	0	]=>	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	st₁	#coq-Auto-st1_3a_80
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-Auto-st_3a_79
ref	0	=[	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	c	#coq-Auto-c_3a_78
ref	0	]=>	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	st₂	#coq-Auto-st2_3a_81
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st₁	#coq-Auto-st1_3a_80
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	st₂	#coq-Auto-st2_3a_81
"#

/-- Links of the Coq block `(links := 24)`. -/
def b24 : String := r#"
ref	1	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Imp-_3a__3a__3a__27_true_27_
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Imp-_3a__3a__3a__27_false_27_
"#

/-- Links of the Coq block `(links := 25)`. -/
def b25 : String := r#"
def	0	ceval_deterministic'''	coq-Auto-ceval_deterministic_27__27__27_
def	0	c	coq-Auto-c_3a_82
def	0	st	coq-Auto-st_3a_83
def	0	st₁	coq-Auto-st1_3a_84
def	0	st₂	coq-Auto-st2_3a_85
ref	0	st	#coq-Auto-st_3a_83
ref	0	=[	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	c	#coq-Auto-c_3a_82
ref	0	]=>	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	st₁	#coq-Auto-st1_3a_84
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-Auto-st_3a_83
ref	0	=[	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	c	#coq-Auto-c_3a_82
ref	0	]=>	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	st₂	#coq-Auto-st2_3a_85
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st₁	#coq-Auto-st1_3a_84
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	st₂	#coq-Auto-st2_3a_85
"#

/-- Links of the Coq block `(links := 26)`. -/
def b26 : String := r#"
def	0	x	coq-Auto-x_3a_86
ref	0	x	#coq-Auto-x_3a_86
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 27)`. -/
def b27 : String := r#"
def	0	ceval_deterministic''''	coq-Auto-ceval_deterministic_27__27__27__27_
def	0	c	coq-Auto-c_3a_88
def	0	st	coq-Auto-st_3a_89
def	0	st₁	coq-Auto-st1_3a_90
def	0	st₂	coq-Auto-st2_3a_91
ref	0	st	#coq-Auto-st_3a_89
ref	0	=[	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	c	#coq-Auto-c_3a_88
ref	0	]=>	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	st₁	#coq-Auto-st1_3a_90
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-Auto-st_3a_89
ref	0	=[	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	c	#coq-Auto-c_3a_88
ref	0	]=>	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	st₂	#coq-Auto-st2_3a_91
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st₁	#coq-Auto-st1_3a_90
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	st₂	#coq-Auto-st2_3a_91
"#

/-- Links of the Coq block `(links := 28)`. -/
def b28 : String := r#"
def	0	Repeat	coq-Auto-Repeat
def	0	com	coq-Auto-Repeat_2e_com
def	0	CSkip	coq-Auto-Repeat_2e_CSkip
def	0	CAsgn	coq-Auto-Repeat_2e_CAsgn
def	0	x	coq-Auto-x_3a_94
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
def	0	a	coq-Auto-a_3a_95
ref	0	aexp	#coq-Imp-aexp
def	0	CSeq	coq-Auto-Repeat_2e_CSeq
def	0	c₁	coq-Auto-c1_3a_96
def	0	c₂	coq-Auto-c2_3a_97
ref	0	com	@Auto
def	0	CIf	coq-Auto-Repeat_2e_CIf
def	0	b	coq-Auto-b_3a_98
ref	0	bexp	#coq-Imp-bexp
def	0	c₁	coq-Auto-c1_3a_99
def	0	c₂	coq-Auto-c2_3a_100
ref	0	com	@Auto
def	0	CWhile	coq-Auto-Repeat_2e_CWhile
def	0	b	coq-Auto-b_3a_101
ref	0	bexp	#coq-Imp-bexp
def	0	c	coq-Auto-c_3a_102
ref	0	com	@Auto
def	0	CRepeat	coq-Auto-Repeat_2e_CRepeat
def	0	c	coq-Auto-c_3a_103
ref	0	com	@Auto
def	0	b	coq-Auto-b_3a_104
ref	0	bexp	#coq-Imp-bexp
"#

/-- Links of the Coq block `(links := 29)`. -/
def b29 : String := r#"
def	0	"	coq-Auto-Repeat_2e__3a_com_3a__3a__27_repeat_27__x__27_until_27__x__27_end_27_
ref	0	CRepeat	#coq-Auto-Repeat_2e_CRepeat
def	0	"	coq-Auto-Repeat_2e__3a_com_3a__3a__27_skip_27_
ref	0	CSkip	#coq-Auto-Repeat_2e_CSkip
def	0	"	coq-Auto-c44f2be0d94374087d3aa3c10eb1cd3f
ref	0	CAsgn	#coq-Auto-Repeat_2e_CAsgn
def	0	"	coq-Auto-ff9263be1199b3ea0f6b140fe65590d2
ref	0	CSeq	#coq-Auto-Repeat_2e_CSeq
def	0	"	coq-Auto-Repeat_2e__3a_com_3a__3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	CIf	#coq-Auto-Repeat_2e_CIf
def	0	"	coq-Auto-Repeat_2e__3a_com_3a__3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	CWhile	#coq-Auto-Repeat_2e_CWhile
def	0	ceval	coq-Auto-Repeat_2e_ceval
ref	0	com	#coq-Auto-Repeat_2e_com
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	state	#coq-Imp-state
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	state	#coq-Imp-state
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	E_Skip	coq-Auto-Repeat_2e_E_Skip
def	0	st	coq-Auto-st_3a_107
ref	0	st	#coq-Auto-st_3a_107
ref	0	=[	#coq-Auto-029586011588c831225d1548c37559d6
ref	0	skip	#coq-Auto-Repeat_2e__3a_com_3a__3a__27_skip_27_
ref	0	]=>	#coq-Auto-029586011588c831225d1548c37559d6
ref	0	st	#coq-Auto-st_3a_107
def	0	E_Asgn	coq-Auto-Repeat_2e_E_Asgn
def	0	st	coq-Auto-st_3a_108
def	0	a₁	coq-Auto-a1_3a_109
def	0	n	coq-Auto-n_3a_110
def	0	x	coq-Auto-x_3a_111
ref	0	aeval	#coq-Imp-aeval
ref	0	st	#coq-Auto-st_3a_108
ref	0	a₁	#coq-Auto-a1_3a_109
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Auto-n_3a_110
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-Auto-st_3a_108
ref	0	=[	#coq-Auto-029586011588c831225d1548c37559d6
ref	0	x	#coq-Auto-x_3a_111
ref	0	:=	#coq-Auto-c44f2be0d94374087d3aa3c10eb1cd3f
ref	0	a₁	#coq-Auto-a1_3a_109
ref	0	]=>	#coq-Auto-029586011588c831225d1548c37559d6
ref	0	(	#coq-Auto-029586011588c831225d1548c37559d6
ref	0	x	#coq-Auto-x_3a_111
ref	0	!->	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	n	#coq-Auto-n_3a_110
ref	0	;	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	st	#coq-Auto-st_3a_108
ref	0	)	#coq-Auto-029586011588c831225d1548c37559d6
def	0	E_Seq	coq-Auto-Repeat_2e_E_Seq
def	0	c₁	coq-Auto-c1_3a_112
def	0	c₂	coq-Auto-c2_3a_113
def	0	st	coq-Auto-st_3a_114
def	0	st'	coq-Auto-st_27__3a_115
def	0	st''	coq-Auto-st_27__27__3a_116
ref	0	st	#coq-Auto-st_3a_114
ref	0	=[	#coq-Auto-029586011588c831225d1548c37559d6
ref	0	c₁	#coq-Auto-c1_3a_112
ref	0	]=>	#coq-Auto-029586011588c831225d1548c37559d6
ref	0	st'	#coq-Auto-st_27__3a_115
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st'	#coq-Auto-st_27__3a_115
ref	0	=[	#coq-Auto-029586011588c831225d1548c37559d6
ref	0	c₂	#coq-Auto-c2_3a_113
ref	0	]=>	#coq-Auto-029586011588c831225d1548c37559d6
ref	0	st''	#coq-Auto-st_27__27__3a_116
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-Auto-st_3a_114
ref	0	=[	#coq-Auto-029586011588c831225d1548c37559d6
ref	0	c₁	#coq-Auto-c1_3a_112
ref	0	;	#coq-Auto-ff9263be1199b3ea0f6b140fe65590d2
ref	0	c₂	#coq-Auto-c2_3a_113
ref	0	]=>	#coq-Auto-029586011588c831225d1548c37559d6
ref	0	st''	#coq-Auto-st_27__27__3a_116
def	0	E_IfTrue	coq-Auto-Repeat_2e_E_IfTrue
def	0	st	coq-Auto-st_3a_117
def	0	st'	coq-Auto-st_27__3a_118
def	0	b	coq-Auto-b_3a_119
def	0	c₁	coq-Auto-c1_3a_120
def	0	c₂	coq-Auto-c2_3a_121
ref	0	beval	#coq-Imp-beval
ref	0	st	#coq-Auto-st_3a_117
ref	0	b	#coq-Auto-b_3a_119
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Imp-_3a__3a__3a__27_true_27_
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-Auto-st_3a_117
ref	0	=[	#coq-Auto-029586011588c831225d1548c37559d6
ref	0	c₁	#coq-Auto-c1_3a_120
ref	0	]=>	#coq-Auto-029586011588c831225d1548c37559d6
ref	0	st'	#coq-Auto-st_27__3a_118
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-Auto-st_3a_117
ref	0	=[	#coq-Auto-029586011588c831225d1548c37559d6
ref	0	if	#coq-Auto-Repeat_2e__3a_com_3a__3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	b	#coq-Auto-b_3a_119
ref	0	then	#coq-Auto-Repeat_2e__3a_com_3a__3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	c₁	#coq-Auto-c1_3a_120
ref	0	else	#coq-Auto-Repeat_2e__3a_com_3a__3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	c₂	#coq-Auto-c2_3a_121
ref	0	end	#coq-Auto-Repeat_2e__3a_com_3a__3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	]=>	#coq-Auto-029586011588c831225d1548c37559d6
ref	0	st'	#coq-Auto-st_27__3a_118
def	0	E_IfFalse	coq-Auto-Repeat_2e_E_IfFalse
def	0	st	coq-Auto-st_3a_122
def	0	st'	coq-Auto-st_27__3a_123
def	0	b	coq-Auto-b_3a_124
def	0	c₁	coq-Auto-c1_3a_125
def	0	c₂	coq-Auto-c2_3a_126
ref	0	beval	#coq-Imp-beval
ref	0	st	#coq-Auto-st_3a_122
ref	0	b	#coq-Auto-b_3a_124
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Imp-_3a__3a__3a__27_false_27_
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-Auto-st_3a_122
ref	0	=[	#coq-Auto-029586011588c831225d1548c37559d6
ref	0	c₂	#coq-Auto-c2_3a_126
ref	0	]=>	#coq-Auto-029586011588c831225d1548c37559d6
ref	0	st'	#coq-Auto-st_27__3a_123
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-Auto-st_3a_122
ref	0	=[	#coq-Auto-029586011588c831225d1548c37559d6
ref	0	if	#coq-Auto-Repeat_2e__3a_com_3a__3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	b	#coq-Auto-b_3a_124
ref	0	then	#coq-Auto-Repeat_2e__3a_com_3a__3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	c₁	#coq-Auto-c1_3a_125
ref	0	else	#coq-Auto-Repeat_2e__3a_com_3a__3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	c₂	#coq-Auto-c2_3a_126
ref	0	end	#coq-Auto-Repeat_2e__3a_com_3a__3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	]=>	#coq-Auto-029586011588c831225d1548c37559d6
ref	0	st'	#coq-Auto-st_27__3a_123
def	0	E_WhileFalse	coq-Auto-Repeat_2e_E_WhileFalse
def	0	b	coq-Auto-b_3a_127
def	0	st	coq-Auto-st_3a_128
def	0	c	coq-Auto-c_3a_129
ref	0	beval	#coq-Imp-beval
ref	0	st	#coq-Auto-st_3a_128
ref	0	b	#coq-Auto-b_3a_127
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Imp-_3a__3a__3a__27_false_27_
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-Auto-st_3a_128
ref	0	=[	#coq-Auto-029586011588c831225d1548c37559d6
ref	0	while	#coq-Auto-Repeat_2e__3a_com_3a__3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	b	#coq-Auto-b_3a_127
ref	0	do	#coq-Auto-Repeat_2e__3a_com_3a__3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	c	#coq-Auto-c_3a_129
ref	0	end	#coq-Auto-Repeat_2e__3a_com_3a__3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	]=>	#coq-Auto-029586011588c831225d1548c37559d6
ref	0	st	#coq-Auto-st_3a_128
def	0	E_WhileTrue	coq-Auto-Repeat_2e_E_WhileTrue
def	0	st	coq-Auto-st_3a_130
def	0	st'	coq-Auto-st_27__3a_131
def	0	st''	coq-Auto-st_27__27__3a_132
def	0	b	coq-Auto-b_3a_133
def	0	c	coq-Auto-c_3a_134
ref	0	beval	#coq-Imp-beval
ref	0	st	#coq-Auto-st_3a_130
ref	0	b	#coq-Auto-b_3a_133
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Imp-_3a__3a__3a__27_true_27_
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-Auto-st_3a_130
ref	0	=[	#coq-Auto-029586011588c831225d1548c37559d6
ref	0	c	#coq-Auto-c_3a_134
ref	0	]=>	#coq-Auto-029586011588c831225d1548c37559d6
ref	0	st'	#coq-Auto-st_27__3a_131
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st'	#coq-Auto-st_27__3a_131
ref	0	=[	#coq-Auto-029586011588c831225d1548c37559d6
ref	0	while	#coq-Auto-Repeat_2e__3a_com_3a__3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	b	#coq-Auto-b_3a_133
ref	0	do	#coq-Auto-Repeat_2e__3a_com_3a__3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	c	#coq-Auto-c_3a_134
ref	0	end	#coq-Auto-Repeat_2e__3a_com_3a__3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	]=>	#coq-Auto-029586011588c831225d1548c37559d6
ref	0	st''	#coq-Auto-st_27__27__3a_132
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-Auto-st_3a_130
ref	0	=[	#coq-Auto-029586011588c831225d1548c37559d6
ref	0	while	#coq-Auto-Repeat_2e__3a_com_3a__3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	b	#coq-Auto-b_3a_133
ref	0	do	#coq-Auto-Repeat_2e__3a_com_3a__3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	c	#coq-Auto-c_3a_134
ref	0	end	#coq-Auto-Repeat_2e__3a_com_3a__3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	]=>	#coq-Auto-029586011588c831225d1548c37559d6
ref	0	st''	#coq-Auto-st_27__27__3a_132
def	0	E_RepeatEnd	coq-Auto-Repeat_2e_E_RepeatEnd
def	0	st	coq-Auto-st_3a_135
def	0	st'	coq-Auto-st_27__3a_136
def	0	b	coq-Auto-b_3a_137
def	0	c	coq-Auto-c_3a_138
ref	0	st	#coq-Auto-st_3a_135
ref	0	=[	#coq-Auto-029586011588c831225d1548c37559d6
ref	0	c	#coq-Auto-c_3a_138
ref	0	]=>	#coq-Auto-029586011588c831225d1548c37559d6
ref	0	st'	#coq-Auto-st_27__3a_136
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	beval	#coq-Imp-beval
ref	0	st'	#coq-Auto-st_27__3a_136
ref	0	b	#coq-Auto-b_3a_137
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Imp-_3a__3a__3a__27_true_27_
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-Auto-st_3a_135
ref	0	=[	#coq-Auto-029586011588c831225d1548c37559d6
ref	0	repeat	#coq-Auto-Repeat_2e__3a_com_3a__3a__27_repeat_27__x__27_until_27__x__27_end_27_
ref	0	c	#coq-Auto-c_3a_138
ref	0	until	#coq-Auto-Repeat_2e__3a_com_3a__3a__27_repeat_27__x__27_until_27__x__27_end_27_
ref	0	b	#coq-Auto-b_3a_137
ref	0	end	#coq-Auto-Repeat_2e__3a_com_3a__3a__27_repeat_27__x__27_until_27__x__27_end_27_
ref	0	]=>	#coq-Auto-029586011588c831225d1548c37559d6
ref	0	st'	#coq-Auto-st_27__3a_136
def	0	E_RepeatLoop	coq-Auto-Repeat_2e_E_RepeatLoop
def	0	st	coq-Auto-st_3a_139
def	0	st'	coq-Auto-st_27__3a_140
def	0	st''	coq-Auto-st_27__27__3a_141
def	0	b	coq-Auto-b_3a_142
def	0	c	coq-Auto-c_3a_143
ref	0	st	#coq-Auto-st_3a_139
ref	0	=[	#coq-Auto-029586011588c831225d1548c37559d6
ref	0	c	#coq-Auto-c_3a_143
ref	0	]=>	#coq-Auto-029586011588c831225d1548c37559d6
ref	0	st'	#coq-Auto-st_27__3a_140
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	beval	#coq-Imp-beval
ref	0	st'	#coq-Auto-st_27__3a_140
ref	0	b	#coq-Auto-b_3a_142
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Imp-_3a__3a__3a__27_false_27_
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st'	#coq-Auto-st_27__3a_140
ref	0	=[	#coq-Auto-029586011588c831225d1548c37559d6
ref	0	repeat	#coq-Auto-Repeat_2e__3a_com_3a__3a__27_repeat_27__x__27_until_27__x__27_end_27_
ref	0	c	#coq-Auto-c_3a_143
ref	0	until	#coq-Auto-Repeat_2e__3a_com_3a__3a__27_repeat_27__x__27_until_27__x__27_end_27_
ref	0	b	#coq-Auto-b_3a_142
ref	0	end	#coq-Auto-Repeat_2e__3a_com_3a__3a__27_repeat_27__x__27_until_27__x__27_end_27_
ref	0	]=>	#coq-Auto-029586011588c831225d1548c37559d6
ref	0	st''	#coq-Auto-st_27__27__3a_141
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-Auto-st_3a_139
ref	0	=[	#coq-Auto-029586011588c831225d1548c37559d6
ref	0	repeat	#coq-Auto-Repeat_2e__3a_com_3a__3a__27_repeat_27__x__27_until_27__x__27_end_27_
ref	0	c	#coq-Auto-c_3a_143
ref	0	until	#coq-Auto-Repeat_2e__3a_com_3a__3a__27_repeat_27__x__27_until_27__x__27_end_27_
ref	0	b	#coq-Auto-b_3a_142
ref	0	end	#coq-Auto-Repeat_2e__3a_com_3a__3a__27_repeat_27__x__27_until_27__x__27_end_27_
ref	0	]=>	#coq-Auto-029586011588c831225d1548c37559d6
ref	0	st''	#coq-Auto-st_27__27__3a_141
def	0	"	coq-Auto-029586011588c831225d1548c37559d6
ref	0	ceval	@Auto
"#

/-- Links of the Coq block `(links := 30)`. -/
def b30 : String := r#"
def	0	ceval_deterministic	coq-Auto-Repeat_2e_ceval_deterministic
def	0	c	coq-Auto-c_3a_144
def	0	st	coq-Auto-st_3a_145
def	0	st₁	coq-Auto-st1_3a_146
def	0	st₂	coq-Auto-st2_3a_147
ref	0	st	#coq-Auto-st_3a_145
ref	0	=[	#coq-Auto-029586011588c831225d1548c37559d6
ref	0	c	#coq-Auto-c_3a_144
ref	0	]=>	#coq-Auto-029586011588c831225d1548c37559d6
ref	0	st₁	#coq-Auto-st1_3a_146
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-Auto-st_3a_145
ref	0	=[	#coq-Auto-029586011588c831225d1548c37559d6
ref	0	c	#coq-Auto-c_3a_144
ref	0	]=>	#coq-Auto-029586011588c831225d1548c37559d6
ref	0	st₂	#coq-Auto-st2_3a_147
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st₁	#coq-Auto-st1_3a_146
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	st₂	#coq-Auto-st2_3a_147
"#

/-- Links of the Coq block `(links := 31)`. -/
def b31 : String := r#"
def	0	ceval_deterministic'	coq-Auto-Repeat_2e_ceval_deterministic_27_
def	0	c	coq-Auto-c_3a_148
def	0	st	coq-Auto-st_3a_149
def	0	st₁	coq-Auto-st1_3a_150
def	0	st₂	coq-Auto-st2_3a_151
ref	0	st	#coq-Auto-st_3a_149
ref	0	=[	#coq-Auto-029586011588c831225d1548c37559d6
ref	0	c	#coq-Auto-c_3a_148
ref	0	]=>	#coq-Auto-029586011588c831225d1548c37559d6
ref	0	st₁	#coq-Auto-st1_3a_150
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-Auto-st_3a_149
ref	0	=[	#coq-Auto-029586011588c831225d1548c37559d6
ref	0	c	#coq-Auto-c_3a_148
ref	0	]=>	#coq-Auto-029586011588c831225d1548c37559d6
ref	0	st₂	#coq-Auto-st2_3a_151
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st₁	#coq-Auto-st1_3a_150
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	st₂	#coq-Auto-st2_3a_151
ref	0	Repeat	#coq-Auto-Repeat
"#

/-- Links of the Coq block `(links := 32)`. -/
def b32 : String := r#"
def	0	ceval_example1	coq-Auto-ceval_example1
ref	0	empty_st	#coq-Imp-empty_st
ref	0	=[	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	X	#coq-Imp-X
ref	0	:=	#coq-Imp-91e9aa710642047a93142bdf557f1a1b
ref	0	;	#coq-Imp-313afe74ec81f2da17d8e7bca3b042e7
ref	0	if	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	(	#coq-Imp-580550f3f61a5037a1d7c9e0a8b2f874
ref	0	X	#coq-Imp-X
ref	0	≤	#coq-Imp-d43f15edd52d29ae8e0f90730a25ed5c
ref	0	)	#coq-Imp-580550f3f61a5037a1d7c9e0a8b2f874
ref	0	then	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	Y	#coq-Imp-Y
ref	0	:=	#coq-Imp-91e9aa710642047a93142bdf557f1a1b
ref	0	else	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	Z	#coq-Imp-Z
ref	0	:=	#coq-Imp-91e9aa710642047a93142bdf557f1a1b
ref	0	end	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	]=>	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	(	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	Z	#coq-Imp-Z
ref	0	!->	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	;	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	X	#coq-Imp-X
ref	0	!->	#coq-Imp-c78e6ed7f05f8146dc2bcb368255bece
ref	0	)	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	E_Seq	#coq-Imp-E_Seq
ref	0	X	#coq-Imp-X
ref	0	!->	#coq-Imp-c78e6ed7f05f8146dc2bcb368255bece
ref	0	E_Asgn	#coq-Imp-E_Asgn
ref	0	E_IfFalse	#coq-Imp-E_IfFalse
ref	0	E_Asgn	#coq-Imp-E_Asgn
"#

/-- Links of the Coq block `(links := 33)`. -/
def b33 : String := r#"
def	0	ceval'_example1	coq-Auto-ceval_27__example1
ref	0	empty_st	#coq-Imp-empty_st
ref	0	=[	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	X	#coq-Imp-X
ref	0	:=	#coq-Imp-91e9aa710642047a93142bdf557f1a1b
ref	0	;	#coq-Imp-313afe74ec81f2da17d8e7bca3b042e7
ref	0	if	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	(	#coq-Imp-580550f3f61a5037a1d7c9e0a8b2f874
ref	0	X	#coq-Imp-X
ref	0	≤	#coq-Imp-d43f15edd52d29ae8e0f90730a25ed5c
ref	0	)	#coq-Imp-580550f3f61a5037a1d7c9e0a8b2f874
ref	0	then	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	Y	#coq-Imp-Y
ref	0	:=	#coq-Imp-91e9aa710642047a93142bdf557f1a1b
ref	0	else	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	Z	#coq-Imp-Z
ref	0	:=	#coq-Imp-91e9aa710642047a93142bdf557f1a1b
ref	0	end	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	]=>	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	(	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	Z	#coq-Imp-Z
ref	0	!->	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	;	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	X	#coq-Imp-X
ref	0	!->	#coq-Imp-c78e6ed7f05f8146dc2bcb368255bece
ref	0	)	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	E_Seq	#coq-Imp-E_Seq
ref	0	E_Asgn	#coq-Imp-E_Asgn
ref	0	E_IfFalse	#coq-Imp-E_IfFalse
ref	0	E_Asgn	#coq-Imp-E_Asgn
"#

/-- Links of the Coq block `(links := 34)`. -/
def b34 : String := r#"
def	0	eexists_example	coq-Auto-eexists_example
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	s'	coq-Auto-s_27__3a_152
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	(	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	Y	#coq-Imp-Y
ref	0	!->	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	;	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	X	#coq-Imp-X
ref	0	!->	#coq-Imp-c78e6ed7f05f8146dc2bcb368255bece
ref	0	)	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	=[	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	if	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	(	#coq-Imp-580550f3f61a5037a1d7c9e0a8b2f874
ref	0	X	#coq-Imp-X
ref	0	≤	#coq-Imp-d43f15edd52d29ae8e0f90730a25ed5c
ref	0	Y	#coq-Imp-Y
ref	0	)	#coq-Imp-580550f3f61a5037a1d7c9e0a8b2f874
ref	0	then	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	Z	#coq-Imp-Z
ref	0	:=	#coq-Imp-91e9aa710642047a93142bdf557f1a1b
ref	0	Y	#coq-Imp-Y
ref	0	-	#coq-Imp-_3a_com_3a__3a_x__27_-_27__x
ref	0	X	#coq-Imp-X
ref	0	else	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	Y	#coq-Imp-Y
ref	0	:=	#coq-Imp-91e9aa710642047a93142bdf557f1a1b
ref	0	X	#coq-Imp-X
ref	0	+	#coq-Imp-ad27fd091d9c8494ce7e5135135d19a8
ref	0	Z	#coq-Imp-Z
ref	0	end	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	]=>	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	s'	#coq-Auto-s_27__3a_152
ref	0	E_IfFalse	#coq-Imp-E_IfFalse
ref	0	E_Asgn	#coq-Imp-E_Asgn
"#

/-- Links of the Coq block `(links := 35)`. -/
def b35 : String := r#"
def	0	econstructor_example	coq-Auto-econstructor_example
ref	0	empty_st	#coq-Imp-empty_st
ref	0	=[	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	X	#coq-Imp-X
ref	0	:=	#coq-Imp-91e9aa710642047a93142bdf557f1a1b
ref	0	;	#coq-Imp-313afe74ec81f2da17d8e7bca3b042e7
ref	0	if	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	(	#coq-Imp-580550f3f61a5037a1d7c9e0a8b2f874
ref	0	X	#coq-Imp-X
ref	0	≤	#coq-Imp-d43f15edd52d29ae8e0f90730a25ed5c
ref	0	)	#coq-Imp-580550f3f61a5037a1d7c9e0a8b2f874
ref	0	then	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	Y	#coq-Imp-Y
ref	0	:=	#coq-Imp-91e9aa710642047a93142bdf557f1a1b
ref	0	else	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	Z	#coq-Imp-Z
ref	0	:=	#coq-Imp-91e9aa710642047a93142bdf557f1a1b
ref	0	end	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	]=>	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	(	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	Z	#coq-Imp-Z
ref	0	!->	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	;	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	X	#coq-Imp-X
ref	0	!->	#coq-Imp-c78e6ed7f05f8146dc2bcb368255bece
ref	0	)	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	E_Asgn	#coq-Imp-E_Asgn
ref	0	E_IfFalse	#coq-Imp-E_IfFalse
ref	0	E_Asgn	#coq-Imp-E_Asgn
"#

/-- Links of the Coq block `(links := 36)`. -/
def b36 : String := r#"
ref	0	ceval	@Auto
ref	0	state	#coq-Imp-state
ref	0	total_map	#coq-Maps-total_map
def	0	eauto_example	coq-Auto-eauto_example
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	s'	coq-Auto-s_27__3a_153
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	(	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	Y	#coq-Imp-Y
ref	0	!->	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	;	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	X	#coq-Imp-X
ref	0	!->	#coq-Imp-c78e6ed7f05f8146dc2bcb368255bece
ref	0	)	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	=[	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	if	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	(	#coq-Imp-580550f3f61a5037a1d7c9e0a8b2f874
ref	0	X	#coq-Imp-X
ref	0	≤	#coq-Imp-d43f15edd52d29ae8e0f90730a25ed5c
ref	0	Y	#coq-Imp-Y
ref	0	)	#coq-Imp-580550f3f61a5037a1d7c9e0a8b2f874
ref	0	then	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	Z	#coq-Imp-Z
ref	0	:=	#coq-Imp-91e9aa710642047a93142bdf557f1a1b
ref	0	Y	#coq-Imp-Y
ref	0	-	#coq-Imp-_3a_com_3a__3a_x__27_-_27__x
ref	0	X	#coq-Imp-X
ref	0	else	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	Y	#coq-Imp-Y
ref	0	:=	#coq-Imp-91e9aa710642047a93142bdf557f1a1b
ref	0	X	#coq-Imp-X
ref	0	+	#coq-Imp-ad27fd091d9c8494ce7e5135135d19a8
ref	0	Z	#coq-Imp-Z
ref	0	end	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	]=>	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	s'	#coq-Auto-s_27__3a_153
"#

/-- Links of the Coq block `(links := 37)`. -/
def b37 : String := r#"
def	0	silly1	coq-Auto-silly1
def	0	P	coq-Auto-P_3a_154
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	Q	coq-Auto-Q_3a_155
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	x	coq-Auto-x_3a_156
def	0	y	coq-Auto-y_3a_157
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	P	#coq-Auto-P_3a_154
ref	0	x	#coq-Auto-x_3a_156
ref	0	y	#coq-Auto-y_3a_157
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	x	coq-Auto-x_3a_158
def	0	y	coq-Auto-y_3a_159
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	P	#coq-Auto-P_3a_154
ref	0	x	#coq-Auto-x_3a_158
ref	0	y	#coq-Auto-y_3a_159
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-Auto-Q_3a_155
ref	0	x	#coq-Auto-x_3a_158
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-Auto-Q_3a_155
"#

/-- Links of the Coq block `(links := 38)`. -/
def b38 : String := r#"
def	0	silly2	coq-Auto-silly2
def	0	P	coq-Auto-P_3a_160
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	Q	coq-Auto-Q_3a_161
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	y	coq-Auto-y_3a_162
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	P	#coq-Auto-P_3a_160
ref	0	y	#coq-Auto-y_3a_162
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	x	coq-Auto-x_3a_163
def	0	y	coq-Auto-y_3a_164
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	P	#coq-Auto-P_3a_160
ref	0	x	#coq-Auto-x_3a_163
ref	0	y	#coq-Auto-y_3a_164
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-Auto-Q_3a_161
ref	0	x	#coq-Auto-x_3a_163
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-Auto-Q_3a_161
"#

/-- Links of the Coq block `(links := 39)`. -/
def b39 : String := r#"
def	0	silly2_fixed	coq-Auto-silly2_fixed
def	0	P	coq-Auto-P_3a_165
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	Q	coq-Auto-Q_3a_166
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	y	coq-Auto-y_3a_167
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	P	#coq-Auto-P_3a_165
ref	0	y	#coq-Auto-y_3a_167
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	x	coq-Auto-x_3a_168
def	0	y	coq-Auto-y_3a_169
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	P	#coq-Auto-P_3a_165
ref	0	x	#coq-Auto-x_3a_168
ref	0	y	#coq-Auto-y_3a_169
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-Auto-Q_3a_166
ref	0	x	#coq-Auto-x_3a_168
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-Auto-Q_3a_166
"#

/-- Links of the Coq block `(links := 40)`. -/
def b40 : String := r#"
def	0	silly2_eassumption	coq-Auto-silly2_eassumption
def	0	P	coq-Auto-P_3a_170
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	Q	coq-Auto-Q_3a_171
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	y	coq-Auto-y_3a_172
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	P	#coq-Auto-P_3a_170
ref	0	y	#coq-Auto-y_3a_172
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	x	coq-Auto-x_3a_173
def	0	y	coq-Auto-y_3a_174
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	P	#coq-Auto-P_3a_170
ref	0	x	#coq-Auto-x_3a_173
ref	0	y	#coq-Auto-y_3a_174
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-Auto-Q_3a_171
ref	0	x	#coq-Auto-x_3a_173
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-Auto-Q_3a_171
"#

/-- Links of the Coq block `(links := 41)`. -/
def b41 : String := r#"
def	0	silly2_eauto	coq-Auto-silly2_eauto
def	0	P	coq-Auto-P_3a_175
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	Q	coq-Auto-Q_3a_176
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	y	coq-Auto-y_3a_177
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	P	#coq-Auto-P_3a_175
ref	0	y	#coq-Auto-y_3a_177
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	x	coq-Auto-x_3a_178
def	0	y	coq-Auto-y_3a_179
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	P	#coq-Auto-P_3a_175
ref	0	x	#coq-Auto-x_3a_178
ref	0	y	#coq-Auto-y_3a_179
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-Auto-Q_3a_176
ref	0	x	#coq-Auto-x_3a_178
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-Auto-Q_3a_176
"#

/-- Links of the Coq block `(links := 42)`. -/
def b42 : String := r#"
def	0	eq_example1	coq-Auto-eq_example1
def	0	A	coq-Auto-A_3a_180
def	0	B	coq-Auto-B_3a_181
def	0	C	coq-Auto-C_3a_182
def	0	f	coq-Auto-f_3a_183
ref	0	A	#coq-Auto-A_3a_180
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	B	#coq-Auto-B_3a_181
def	0	g	coq-Auto-g_3a_184
ref	0	B	#coq-Auto-B_3a_181
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	C	#coq-Auto-C_3a_182
def	0	x	coq-Auto-x_3a_185
ref	0	A	#coq-Auto-A_3a_180
def	0	y	coq-Auto-y_3a_186
ref	0	B	#coq-Auto-B_3a_181
ref	0	y	#coq-Auto-y_3a_186
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	f	#coq-Auto-f_3a_183
ref	0	x	#coq-Auto-x_3a_185
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	g	#coq-Auto-g_3a_184
ref	0	y	#coq-Auto-y_3a_186
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	g	#coq-Auto-g_3a_184
ref	0	f	#coq-Auto-f_3a_183
ref	0	x	#coq-Auto-x_3a_185
"#

/-- Links of the Coq block `(links := 43)`. -/
def b43 : String := r#"
def	0	eq_example1'	coq-Auto-eq_example1_27_
def	0	A	coq-Auto-A_3a_187
def	0	B	coq-Auto-B_3a_188
def	0	C	coq-Auto-C_3a_189
def	0	f	coq-Auto-f_3a_190
ref	0	A	#coq-Auto-A_3a_187
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	B	#coq-Auto-B_3a_188
def	0	g	coq-Auto-g_3a_191
ref	0	B	#coq-Auto-B_3a_188
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	C	#coq-Auto-C_3a_189
def	0	x	coq-Auto-x_3a_192
ref	0	A	#coq-Auto-A_3a_187
def	0	y	coq-Auto-y_3a_193
ref	0	B	#coq-Auto-B_3a_188
ref	0	y	#coq-Auto-y_3a_193
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	f	#coq-Auto-f_3a_190
ref	0	x	#coq-Auto-x_3a_192
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	g	#coq-Auto-g_3a_191
ref	0	y	#coq-Auto-y_3a_193
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	g	#coq-Auto-g_3a_191
ref	0	f	#coq-Auto-f_3a_190
ref	0	x	#coq-Auto-x_3a_192
"#

/-- Links of the Coq block `(links := 44)`. -/
def b44 : String := r#"
def	0	eq_example2	coq-Auto-eq_example2
def	0	n	coq-Auto-n_3a_194
def	0	m	coq-Auto-m_3a_195
def	0	o	coq-Auto-o_3a_196
def	0	p	coq-Auto-p_3a_197
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	n	#coq-Auto-n_3a_194
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	o	#coq-Auto-o_3a_196
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	m	#coq-Auto-m_3a_195
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	p	#coq-Auto-p_3a_197
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-Auto-n_3a_194
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-Auto-m_3a_195
def	0	eq_example3	coq-Auto-eq_example3
def	0	X	coq-Auto-X_3a_198
def	0	h	coq-Auto-h_3a_199
ref	0	X	#coq-Auto-X_3a_198
def	0	t	coq-Auto-t_3a_200
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	X	#coq-Auto-X_3a_198
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	h	#coq-Auto-h_3a_199
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	t	#coq-Auto-t_3a_200
"#

/-- Links of the Coq block `(links := 45)`. -/
def b45 : String := r#"
def	0	ceval_deterministic_congruence	coq-Auto-ceval_deterministic_congruence
def	0	c	coq-Auto-c_3a_201
def	0	st	coq-Auto-st_3a_202
def	0	st₁	coq-Auto-st1_3a_203
def	0	st₂	coq-Auto-st2_3a_204
ref	0	st	#coq-Auto-st_3a_202
ref	0	=[	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	c	#coq-Auto-c_3a_201
ref	0	]=>	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	st₁	#coq-Auto-st1_3a_203
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-Auto-st_3a_202
ref	0	=[	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	c	#coq-Auto-c_3a_201
ref	0	]=>	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	st₂	#coq-Auto-st2_3a_204
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st₁	#coq-Auto-st1_3a_203
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	st₂	#coq-Auto-st2_3a_204
"#

/-- Links of the Coq block `(links := 46)`. -/
def b46 : String := r#"
def	0	cons_equal	coq-Auto-cons_equal
def	0	X	coq-Auto-X_3a_205
def	0	n	coq-Auto-n_3a_206
def	0	m	coq-Auto-m_3a_207
ref	0	X	#coq-Auto-X_3a_205
def	0	l	coq-Auto-l_3a_208
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	X	#coq-Auto-X_3a_205
ref	0	n	#coq-Auto-n_3a_206
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-Auto-m_3a_207
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-Auto-n_3a_206
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	l	#coq-Auto-l_3a_208
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-Auto-m_3a_207
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	l	#coq-Auto-l_3a_208
def	0	plus_le_cancel_r	coq-Auto-plus_le_cancel_r
def	0	n	coq-Auto-n_3a_209
def	0	m	coq-Auto-m_3a_210
def	0	p	coq-Auto-p_3a_211
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-Auto-n_3a_209
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	p	#coq-Auto-p_3a_211
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	m	#coq-Auto-m_3a_210
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	p	#coq-Auto-p_3a_211
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-Auto-n_3a_209
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	m	#coq-Auto-m_3a_210
def	0	no_half	coq-Auto-no_half
def	0	n	coq-Auto-n_3a_212
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	n	#coq-Auto-n_3a_212
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
def	0	pair_equal	coq-Auto-pair_equal
def	0	X	coq-Auto-X_3a_213
def	0	a	coq-Auto-a_3a_214
def	0	b	coq-Auto-b_3a_215
def	0	c	coq-Auto-c_3a_216
def	0	d	coq-Auto-d_3a_217
ref	0	X	#coq-Auto-X_3a_213
def	0	e	coq-Auto-e_3a_218
ref	0	X	#coq-Auto-X_3a_213
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	X	#coq-Auto-X_3a_213
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	a	#coq-Auto-a_3a_214
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	b	#coq-Auto-b_3a_215
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	c	#coq-Auto-c_3a_216
ref	0	))	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	d	#coq-Auto-d_3a_217
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	e	#coq-Auto-e_3a_218
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	e	#coq-Auto-e_3a_218
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	d	#coq-Auto-d_3a_217
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	c	#coq-Auto-c_3a_216
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	b	#coq-Auto-b_3a_215
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	d	#coq-Auto-d_3a_217
"#

end LF.Auto.CoqLinks

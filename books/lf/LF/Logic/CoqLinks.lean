/-!
The identifier links of the Coq blocks of `LF.Logic`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace LF.Logic.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
def	0	n	coq-Logic-n_3a_1
def	0	m	coq-Logic-m_3a_2
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-Logic-n_3a_1
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-Logic-m_3a_2
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-Logic-m_3a_2
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-Logic-n_3a_1
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	n	coq-Logic-n_3a_3
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-Logic-n_3a_3
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	plus_2_2_is_4	coq-Logic-plus_2_2_is_4
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	plus_claim	coq-Logic-plus_claim
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	plus_claim	#coq-Logic-plus_claim
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	plus_claim_is_true	coq-Logic-plus_claim_is_true
ref	0	plus_claim	#coq-Logic-plus_claim
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	is_three	coq-Logic-is_three
def	0	n	coq-Logic-n_3a_4
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-Logic-n_3a_4
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	is_three	#coq-Logic-is_three
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	injective	coq-Logic-injective
def	0	A	coq-Logic-A_3a_5
def	0	B	coq-Logic-B_3a_6
def	0	f	coq-Logic-f_3a_7
ref	0	A	#coq-Logic-A_3a_5
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	B	#coq-Logic-B_3a_6
def	0	x	coq-Logic-x_3a_8
def	0	y	coq-Logic-y_3a_9
ref	0	A	#coq-Logic-A_3a_5
ref	0	f	#coq-Logic-f_3a_7
ref	0	x	#coq-Logic-x_3a_8
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	f	#coq-Logic-f_3a_7
ref	0	y	#coq-Logic-y_3a_9
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x	#coq-Logic-x_3a_8
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y	#coq-Logic-y_3a_9
def	0	succ_inj	coq-Logic-succ_inj
ref	0	injective	#coq-Logic-injective
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
ref	0	eq	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#eq
def	0	A	coq-Logic-A_3a_10
ref	0	A	#coq-Logic-A_3a_10
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	A	#coq-Logic-A_3a_10
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	and_example	coq-Logic-and_example
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
ref	0	conj	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#conj
def	0	A	coq-Logic-A_3a_11
def	0	B	coq-Logic-B_3a_12
ref	0	A	#coq-Logic-A_3a_11
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	B	#coq-Logic-B_3a_12
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	A	#coq-Logic-A_3a_11
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	B	#coq-Logic-B_3a_12
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
def	0	and_example'	coq-Logic-and_example_27_
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	conj	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#conj
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	plus_is_O	coq-Logic-plus_is_O
def	0	n	coq-Logic-n_3a_13
def	0	m	coq-Logic-m_3a_14
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-Logic-n_3a_13
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-Logic-m_3a_14
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-Logic-n_3a_13
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	m	#coq-Logic-m_3a_14
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	and_example2	coq-Logic-and_example2
def	0	n	coq-Logic-n_3a_15
def	0	m	coq-Logic-m_3a_16
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-Logic-n_3a_15
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	m	#coq-Logic-m_3a_16
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-Logic-n_3a_15
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-Logic-m_3a_16
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
def	0	and_example2'	coq-Logic-and_example2_27_
def	0	n	coq-Logic-n_3a_17
def	0	m	coq-Logic-m_3a_18
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-Logic-n_3a_17
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	m	#coq-Logic-m_3a_18
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-Logic-n_3a_17
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-Logic-m_3a_18
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
def	0	and_example2''	coq-Logic-and_example2_27__27_
def	0	n	coq-Logic-n_3a_19
def	0	m	coq-Logic-m_3a_20
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-Logic-n_3a_19
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	m	#coq-Logic-m_3a_20
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-Logic-n_3a_19
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-Logic-m_3a_20
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
def	0	and_example3	coq-Logic-and_example3
def	0	n	coq-Logic-n_3a_21
def	0	m	coq-Logic-m_3a_22
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-Logic-n_3a_21
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-Logic-m_3a_22
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-Logic-n_3a_21
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	m	#coq-Logic-m_3a_22
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	plus_is_O	#coq-Logic-plus_is_O
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
def	0	proj1	coq-Logic-proj1
def	0	P	coq-Logic-P_3a_23
def	0	Q	coq-Logic-Q_3a_24
ref	0	P	#coq-Logic-P_3a_23
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	Q	#coq-Logic-Q_3a_24
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Logic-P_3a_23
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
def	0	proj2	coq-Logic-proj2
def	0	P	coq-Logic-P_3a_25
def	0	Q	coq-Logic-Q_3a_26
ref	0	P	#coq-Logic-P_3a_25
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	Q	#coq-Logic-Q_3a_26
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-Logic-Q_3a_26
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
def	0	and_commut	coq-Logic-and_commut
def	0	P	coq-Logic-P_3a_27
def	0	Q	coq-Logic-Q_3a_28
ref	0	P	#coq-Logic-P_3a_27
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	Q	#coq-Logic-Q_3a_28
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-Logic-Q_3a_28
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	P	#coq-Logic-P_3a_27
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
def	0	and_assoc	coq-Logic-and_assoc
def	0	P	coq-Logic-P_3a_29
def	0	Q	coq-Logic-Q_3a_30
def	0	R	coq-Logic-R_3a_31
ref	0	P	#coq-Logic-P_3a_29
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	Q	#coq-Logic-Q_3a_30
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	R	#coq-Logic-R_3a_31
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	P	#coq-Logic-P_3a_29
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	Q	#coq-Logic-Q_3a_30
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	R	#coq-Logic-R_3a_31
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
ref	0	and	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#and
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
"#

/-- Links of the Coq block `(links := 22)`. -/
def b22 : String := r#"
def	0	factor_is_O	coq-Logic-factor_is_O
def	0	n	coq-Logic-n_3a_32
def	0	m	coq-Logic-m_3a_33
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-Logic-n_3a_32
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	m	#coq-Logic-m_3a_33
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-Logic-n_3a_32
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	m	#coq-Logic-m_3a_33
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	mult_n_O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#mult_n_O
"#

/-- Links of the Coq block `(links := 23)`. -/
def b23 : String := r#"
def	0	or_intro_l	coq-Logic-or_intro_l
def	0	A	coq-Logic-A_3a_34
def	0	B	coq-Logic-B_3a_35
ref	0	A	#coq-Logic-A_3a_34
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	A	#coq-Logic-A_3a_34
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	B	#coq-Logic-B_3a_35
"#

/-- Links of the Coq block `(links := 24)`. -/
def b24 : String := r#"
def	0	zero_or_succ	coq-Logic-zero_or_succ
def	0	n	coq-Logic-n_3a_36
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-Logic-n_3a_36
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	n	#coq-Logic-n_3a_36
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	pred	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#pred
ref	0	n	#coq-Logic-n_3a_36
"#

/-- Links of the Coq block `(links := 25)`. -/
def b25 : String := r#"
def	0	mult_is_O	coq-Logic-mult_is_O
def	0	n	coq-Logic-n_3a_37
def	0	m	coq-Logic-m_3a_38
ref	0	n	#coq-Logic-n_3a_37
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	m	#coq-Logic-m_3a_38
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-Logic-n_3a_37
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	m	#coq-Logic-m_3a_38
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 26)`. -/
def b26 : String := r#"
def	0	or_commut	coq-Logic-or_commut
def	0	P	coq-Logic-P_3a_39
def	0	Q	coq-Logic-Q_3a_40
ref	0	P	#coq-Logic-P_3a_39
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	Q	#coq-Logic-Q_3a_40
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-Logic-Q_3a_40
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	P	#coq-Logic-P_3a_39
"#

/-- Links of the Coq block `(links := 27)`. -/
def b27 : String := r#"
def	0	not	coq-Logic-NotPlayground_2e_not
def	0	P	coq-Logic-P_3a_41
ref	0	P	#coq-Logic-P_3a_41
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
ref	0	not	#coq-Logic-NotPlayground_2e_not
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	"	coq-Logic-ac1a32054258e91f322728d3a1d3c7ca
ref	0	not	#coq-Logic-NotPlayground_2e_not
"#

/-- Links of the Coq block `(links := 28)`. -/
def b28 : String := r#"
def	0	ex_falso_quodlibet	coq-Logic-ex_falso_quodlibet
def	0	P	coq-Logic-P_3a_42
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Logic-P_3a_42
"#

/-- Links of the Coq block `(links := 29)`. -/
def b29 : String := r#"
def	0	not_implies_our_not	coq-Logic-not_implies_our_not
def	0	P	coq-Logic-P_3a_43
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	P	#coq-Logic-P_3a_43
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	Q	coq-Logic-Q_3a_44
ref	0	P	#coq-Logic-P_3a_43
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-Logic-Q_3a_44
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
"#

/-- Links of the Coq block `(links := 30)`. -/
def b30 : String := r#"
def	0	"	coq-Logic-_3a__3a_type_scope_3a_x__27__3c__3e__27__x
ref	0	~(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
"#

/-- Links of the Coq block `(links := 31)`. -/
def b31 : String := r#"
def	0	zero_not_one	coq-Logic-zero_not_one
ref	0	≠	#coq-Logic-_3a__3a_type_scope_3a_x__27__3c__3e__27__x
"#

/-- Links of the Coq block `(links := 32)`. -/
def b32 : String := r#"
ref	0	not	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#not
"#

/-- Links of the Coq block `(links := 33)`. -/
def b33 : String := r#"
def	0	not_False	coq-Logic-not_False
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
ref	0	not	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#not
def	0	contradiction_implies_anything	coq-Logic-contradiction_implies_anything
def	0	P	coq-Logic-P_3a_45
def	0	Q	coq-Logic-Q_3a_46
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Logic-P_3a_45
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	P	#coq-Logic-P_3a_45
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-Logic-Q_3a_46
ref	0	not	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#not
def	0	double_neg	coq-Logic-double_neg
def	0	P	coq-Logic-P_3a_47
ref	0	P	#coq-Logic-P_3a_47
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	~~	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	P	#coq-Logic-P_3a_47
ref	0	not	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#not
"#

/-- Links of the Coq block `(links := 34)`. -/
def b34 : String := r#"
def	0	manual_grade_for_double_neg_informal	coq-Logic-manual_grade_for_double_neg_informal
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	#coq-Poly-11c698c8685bb8ab1cf725545c085ac4
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
"#

/-- Links of the Coq block `(links := 35)`. -/
def b35 : String := r#"
def	0	contrapositive	coq-Logic-contrapositive
def	0	P	coq-Logic-P_3a_48
def	0	Q	coq-Logic-Q_3a_49
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Logic-P_3a_48
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-Logic-Q_3a_49
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	Q	#coq-Logic-Q_3a_49
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	P	#coq-Logic-P_3a_48
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
"#

/-- Links of the Coq block `(links := 36)`. -/
def b36 : String := r#"
def	0	not_both_true_and_false	coq-Logic-not_both_true_and_false
def	0	P	coq-Logic-P_3a_50
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	P	#coq-Logic-P_3a_50
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	P	#coq-Logic-P_3a_50
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
"#

/-- Links of the Coq block `(links := 37)`. -/
def b37 : String := r#"
def	0	manual_grade_for_not_PNP_informal	coq-Logic-manual_grade_for_not_PNP_informal
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	#coq-Poly-11c698c8685bb8ab1cf725545c085ac4
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
"#

/-- Links of the Coq block `(links := 38)`. -/
def b38 : String := r#"
def	0	de_morgan_not_or	coq-Logic-de_morgan_not_or
def	0	P	coq-Logic-P_3a_51
def	0	Q	coq-Logic-Q_3a_52
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	P	#coq-Logic-P_3a_51
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	Q	#coq-Logic-Q_3a_52
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	P	#coq-Logic-P_3a_51
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	Q	#coq-Logic-Q_3a_52
"#

/-- Links of the Coq block `(links := 39)`. -/
def b39 : String := r#"
def	0	not_S_pred_n	coq-Logic-not_S_pred_n
ref	0	~(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
def	0	n	coq-Logic-n_3a_53
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	pred	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#pred
ref	0	n	#coq-Logic-n_3a_53
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Logic-n_3a_53
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
"#

/-- Links of the Coq block `(links := 40)`. -/
def b40 : String := r#"
def	0	not_true_is_false	coq-Logic-not_true_is_false
def	0	b	coq-Logic-b_3a_54
ref	0	bool	#coq-Basics-bool
ref	0	b	#coq-Logic-b_3a_54
ref	0	≠	#coq-Logic-_3a__3a_type_scope_3a_x__27__3c__3e__27__x
ref	0	true	#coq-Basics-true
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	b	#coq-Logic-b_3a_54
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Basics-false
ref	0	not	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#not
ref	0	ex_falso_quodlibet	#coq-Logic-ex_falso_quodlibet
"#

/-- Links of the Coq block `(links := 41)`. -/
def b41 : String := r#"
def	0	not_true_is_false'	coq-Logic-not_true_is_false_27_
def	0	b	coq-Logic-b_3a_55
ref	0	bool	#coq-Basics-bool
ref	0	b	#coq-Logic-b_3a_55
ref	0	≠	#coq-Logic-_3a__3a_type_scope_3a_x__27__3c__3e__27__x
ref	0	true	#coq-Basics-true
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	b	#coq-Logic-b_3a_55
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Basics-false
ref	0	not	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#not
"#

/-- Links of the Coq block `(links := 42)`. -/
def b42 : String := r#"
def	0	S_pred_not_zero	coq-Logic-S_pred_not_zero
def	0	n	coq-Logic-n_3a_56
ref	0	n	#coq-Logic-n_3a_56
ref	0	≠	#coq-Logic-_3a__3a_type_scope_3a_x__27__3c__3e__27__x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	pred	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#pred
ref	0	n	#coq-Logic-n_3a_56
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Logic-n_3a_56
"#

/-- Links of the Coq block `(links := 43)`. -/
def b43 : String := r#"
def	0	True_is_true	coq-Logic-True_is_true
ref	0	True	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#True
ref	0	I	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#I
"#

/-- Links of the Coq block `(links := 44)`. -/
def b44 : String := r#"
def	0	disc_fn	coq-Logic-disc_fn
def	0	n	coq-Logic-n_3a_57
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-Logic-n_3a_57
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
ref	0	True	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#True
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
def	0	disc_example	coq-Logic-disc_example
def	0	n	coq-Logic-n_3a_59
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-Logic-n_3a_59
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	disc_fn	#coq-Logic-disc_fn
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
ref	0	I	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#I
"#

/-- Links of the Coq block `(links := 45)`. -/
def b45 : String := r#"
def	0	nil_is_not_cons	coq-Logic-nil_is_not_cons
def	0	X	coq-Logic-X_3a_60
def	0	x	coq-Logic-x_3a_61
ref	0	X	#coq-Logic-X_3a_60
def	0	xs	coq-Logic-xs_3a_62
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Logic-X_3a_60
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	nil	#coq-Poly-nil
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	x	#coq-Logic-x_3a_61
ref	0	::	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
ref	0	xs	#coq-Logic-xs_3a_62
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
"#

/-- Links of the Coq block `(links := 46)`. -/
def b46 : String := r#"
def	0	iff_sym	coq-Logic-iff_sym
def	0	P	coq-Logic-P_3a_63
def	0	Q	coq-Logic-Q_3a_64
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Logic-P_3a_63
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	Q	#coq-Logic-Q_3a_64
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-Logic-Q_3a_64
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	P	#coq-Logic-P_3a_63
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	not_true_iff_false	coq-Logic-not_true_iff_false
def	0	b	coq-Logic-b_3a_65
ref	0	b	#coq-Logic-b_3a_65
ref	0	≠	#coq-Logic-_3a__3a_type_scope_3a_x__27__3c__3e__27__x
ref	0	true	#coq-Basics-true
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	b	#coq-Logic-b_3a_65
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Basics-false
ref	0	not_true_is_false	#coq-Logic-not_true_is_false
"#

/-- Links of the Coq block `(links := 47)`. -/
def b47 : String := r#"
def	0	apply_iff_example1	coq-Logic-apply_iff_example1
def	0	P	coq-Logic-P_3a_66
def	0	Q	coq-Logic-Q_3a_67
def	0	R	coq-Logic-R_3a_68
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Logic-P_3a_66
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	Q	#coq-Logic-Q_3a_67
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-Logic-Q_3a_67
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-Logic-R_3a_68
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Logic-P_3a_66
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-Logic-R_3a_68
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	apply_iff_example2	coq-Logic-apply_iff_example2
def	0	P	coq-Logic-P_3a_69
def	0	Q	coq-Logic-Q_3a_70
def	0	R	coq-Logic-R_3a_71
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Logic-P_3a_69
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	Q	#coq-Logic-Q_3a_70
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Logic-P_3a_69
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-Logic-R_3a_71
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-Logic-Q_3a_70
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-Logic-R_3a_71
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
"#

/-- Links of the Coq block `(links := 48)`. -/
def b48 : String := r#"
def	0	iff_refl	coq-Logic-iff_refl
def	0	P	coq-Logic-P_3a_72
ref	0	P	#coq-Logic-P_3a_72
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	P	#coq-Logic-P_3a_72
def	0	iff_trans	coq-Logic-iff_trans
def	0	P	coq-Logic-P_3a_73
def	0	Q	coq-Logic-Q_3a_74
def	0	R	coq-Logic-R_3a_75
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Logic-P_3a_73
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	Q	#coq-Logic-Q_3a_74
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-Logic-Q_3a_74
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	R	#coq-Logic-R_3a_75
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Logic-P_3a_73
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	R	#coq-Logic-R_3a_75
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
"#

/-- Links of the Coq block `(links := 49)`. -/
def b49 : String := r#"
def	0	or_distributes_over_and	coq-Logic-or_distributes_over_and
def	0	P	coq-Logic-P_3a_76
def	0	Q	coq-Logic-Q_3a_77
def	0	R	coq-Logic-R_3a_78
ref	0	P	#coq-Logic-P_3a_76
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	Q	#coq-Logic-Q_3a_77
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	R	#coq-Logic-R_3a_78
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	P	#coq-Logic-P_3a_76
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	Q	#coq-Logic-Q_3a_77
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	P	#coq-Logic-P_3a_76
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	R	#coq-Logic-R_3a_78
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
"#

/-- Links of the Coq block `(links := 50)`. -/
def b50 : String := r#"
ref	0	Setoids.Setoid	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Setoids.Setoid.html#
"#

/-- Links of the Coq block `(links := 51)`. -/
def b51 : String := r#"
def	0	mul_eq_0	coq-Logic-mul_eq_0
def	0	n	coq-Logic-n_3a_79
def	0	m	coq-Logic-m_3a_80
ref	0	n	#coq-Logic-n_3a_79
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	m	#coq-Logic-m_3a_80
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	n	#coq-Logic-n_3a_79
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	m	#coq-Logic-m_3a_80
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	mult_is_O	#coq-Logic-mult_is_O
ref	0	factor_is_O	#coq-Logic-factor_is_O
def	0	or_assoc	coq-Logic-or_assoc
def	0	P	coq-Logic-P_3a_81
def	0	Q	coq-Logic-Q_3a_82
def	0	R	coq-Logic-R_3a_83
ref	0	P	#coq-Logic-P_3a_81
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	Q	#coq-Logic-Q_3a_82
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	R	#coq-Logic-R_3a_83
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	P	#coq-Logic-P_3a_81
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	Q	#coq-Logic-Q_3a_82
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	R	#coq-Logic-R_3a_83
"#

/-- Links of the Coq block `(links := 52)`. -/
def b52 : String := r#"
def	0	mul_eq_0_ternary	coq-Logic-mul_eq_0_ternary
def	0	n	coq-Logic-n_3a_84
def	0	m	coq-Logic-m_3a_85
def	0	p	coq-Logic-p_3a_86
ref	0	n	#coq-Logic-n_3a_84
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	m	#coq-Logic-m_3a_85
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	p	#coq-Logic-p_3a_86
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	n	#coq-Logic-n_3a_84
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	m	#coq-Logic-m_3a_85
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	p	#coq-Logic-p_3a_86
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	mul_eq_0	#coq-Logic-mul_eq_0
ref	0	mul_eq_0	#coq-Logic-mul_eq_0
ref	0	or_assoc	#coq-Logic-or_assoc
"#

/-- Links of the Coq block `(links := 53)`. -/
def b53 : String := r#"
def	0	Even	coq-Logic-Even
def	0	x	coq-Logic-x_3a_87
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	n	coq-Logic-n_3a_88
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	x	#coq-Logic-x_3a_87
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	double	#coq-Induction-double
ref	0	n	#coq-Logic-n_3a_88
ref	0	Even	#coq-Logic-Even
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	four_is_Even	coq-Logic-four_is_Even
ref	0	Even	#coq-Logic-Even
ref	0	Even	#coq-Logic-Even
"#

/-- Links of the Coq block `(links := 54)`. -/
def b54 : String := r#"
def	0	exists_example_2	coq-Logic-exists_example_2
def	0	n	coq-Logic-n_3a_89
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	m	coq-Logic-m_3a_90
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	n	#coq-Logic-n_3a_89
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-Logic-m_3a_90
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	o	coq-Logic-o_3a_91
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	n	#coq-Logic-n_3a_89
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	o	#coq-Logic-o_3a_91
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
"#

/-- Links of the Coq block `(links := 55)`. -/
def b55 : String := r#"
def	0	dist_not_exists	coq-Logic-dist_not_exists
def	0	X	coq-Logic-X_3a_92
def	0	P	coq-Logic-P_3a_93
ref	0	X	#coq-Logic-X_3a_92
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	x	coq-Logic-x_3a_94
ref	0	P	#coq-Logic-P_3a_93
ref	0	x	#coq-Logic-x_3a_94
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	x	coq-Logic-x_3a_95
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	P	#coq-Logic-P_3a_93
ref	0	x	#coq-Logic-x_3a_95
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
"#

/-- Links of the Coq block `(links := 56)`. -/
def b56 : String := r#"
def	0	dist_exists_or	coq-Logic-dist_exists_or
def	0	X	coq-Logic-X_3a_96
def	0	P	coq-Logic-P_3a_97
def	0	Q	coq-Logic-Q_3a_98
ref	0	X	#coq-Logic-X_3a_96
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	x	coq-Logic-x_3a_99
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	P	#coq-Logic-P_3a_97
ref	0	x	#coq-Logic-x_3a_99
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	Q	#coq-Logic-Q_3a_98
ref	0	x	#coq-Logic-x_3a_99
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	x	coq-Logic-x_3a_100
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	P	#coq-Logic-P_3a_97
ref	0	x	#coq-Logic-x_3a_100
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	x	coq-Logic-x_3a_101
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	Q	#coq-Logic-Q_3a_98
ref	0	x	#coq-Logic-x_3a_101
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
"#

/-- Links of the Coq block `(links := 57)`. -/
def b57 : String := r#"
def	0	leb_plus_exists	coq-Logic-leb_plus_exists
def	0	n	coq-Logic-n_3a_102
def	0	m	coq-Logic-m_3a_103
ref	0	n	#coq-Logic-n_3a_102
ref	0	<=?	#coq-Basics-0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	m	#coq-Logic-m_3a_103
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	x	coq-Logic-x_3a_104
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	m	#coq-Logic-m_3a_103
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Logic-n_3a_102
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	x	#coq-Logic-x_3a_104
def	0	plus_exists_leb	coq-Logic-plus_exists_leb
def	0	n	coq-Logic-n_3a_105
def	0	m	coq-Logic-m_3a_106
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	x	coq-Logic-x_3a_107
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	m	#coq-Logic-m_3a_106
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Logic-n_3a_105
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	x	#coq-Logic-x_3a_107
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-Logic-n_3a_105
ref	0	<=?	#coq-Basics-0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	m	#coq-Logic-m_3a_106
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
"#

/-- Links of the Coq block `(links := 58)`. -/
def b58 : String := r#"
def	0	In	coq-Logic-In
def	0	A	coq-Logic-A_3a_108
def	0	x	coq-Logic-x_3a_109
ref	0	A	#coq-Logic-A_3a_108
def	0	l	coq-Logic-l_3a_110
ref	0	list	#coq-Poly-list
ref	0	A	#coq-Logic-A_3a_108
ref	0	l	#coq-Logic-l_3a_110
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
ref	0	::	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	x	#coq-Logic-x_3a_109
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	In	@Logic
ref	0	x	#coq-Logic-x_3a_109
"#

/-- Links of the Coq block `(links := 59)`. -/
def b59 : String := r#"
def	0	In_example_1	coq-Logic-In_example_1
ref	0	In	#coq-Logic-In
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
def	0	In_example_2	coq-Logic-In_example_2
def	0	n	coq-Logic-n_3a_113
ref	0	In	#coq-Logic-In
ref	0	n	#coq-Logic-n_3a_113
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Even	#coq-Logic-Even
ref	0	n	#coq-Logic-n_3a_113
ref	0	Even	#coq-Logic-Even
"#

/-- Links of the Coq block `(links := 60)`. -/
def b60 : String := r#"
def	0	In_map	coq-Logic-In_map
def	0	A	coq-Logic-A_3a_114
def	0	B	coq-Logic-B_3a_115
def	0	f	coq-Logic-f_3a_116
ref	0	A	#coq-Logic-A_3a_114
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	B	#coq-Logic-B_3a_115
def	0	l	coq-Logic-l_3a_117
ref	0	list	#coq-Poly-list
ref	0	A	#coq-Logic-A_3a_114
def	0	x	coq-Logic-x_3a_118
ref	0	A	#coq-Logic-A_3a_114
ref	0	In	#coq-Logic-In
ref	0	x	#coq-Logic-x_3a_118
ref	0	l	#coq-Logic-l_3a_117
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	In	#coq-Logic-In
ref	0	f	#coq-Logic-f_3a_116
ref	0	x	#coq-Logic-x_3a_118
ref	0	map	#coq-Poly-map
ref	0	f	#coq-Logic-f_3a_116
ref	0	l	#coq-Logic-l_3a_117
"#

/-- Links of the Coq block `(links := 61)`. -/
def b61 : String := r#"
def	0	In_map_iff	coq-Logic-In_map_iff
def	0	A	coq-Logic-A_3a_119
def	0	B	coq-Logic-B_3a_120
def	0	f	coq-Logic-f_3a_121
ref	0	A	#coq-Logic-A_3a_119
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	B	#coq-Logic-B_3a_120
def	0	l	coq-Logic-l_3a_122
ref	0	list	#coq-Poly-list
ref	0	A	#coq-Logic-A_3a_119
def	0	y	coq-Logic-y_3a_123
ref	0	B	#coq-Logic-B_3a_120
ref	0	In	#coq-Logic-In
ref	0	y	#coq-Logic-y_3a_123
ref	0	map	#coq-Poly-map
ref	0	f	#coq-Logic-f_3a_121
ref	0	l	#coq-Logic-l_3a_122
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	x	coq-Logic-x_3a_124
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	f	#coq-Logic-f_3a_121
ref	0	x	#coq-Logic-x_3a_124
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y	#coq-Logic-y_3a_123
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	In	#coq-Logic-In
ref	0	x	#coq-Logic-x_3a_124
ref	0	l	#coq-Logic-l_3a_122
"#

/-- Links of the Coq block `(links := 62)`. -/
def b62 : String := r#"
def	0	In_app_iff	coq-Logic-In_app_iff
def	0	A	coq-Logic-A_3a_125
def	0	l	coq-Logic-l_3a_126
def	0	l'	coq-Logic-l_27__3a_127
def	0	a	coq-Logic-a_3a_128
ref	0	A	#coq-Logic-A_3a_125
ref	0	In	#coq-Logic-In
ref	0	a	#coq-Logic-a_3a_128
ref	0	l	#coq-Logic-l_3a_126
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	l'	#coq-Logic-l_27__3a_127
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	In	#coq-Logic-In
ref	0	a	#coq-Logic-a_3a_128
ref	0	l	#coq-Logic-l_3a_126
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	In	#coq-Logic-In
ref	0	a	#coq-Logic-a_3a_128
ref	0	l'	#coq-Logic-l_27__3a_127
"#

/-- Links of the Coq block `(links := 63)`. -/
def b63 : String := r#"
def	0	All	coq-Logic-All
def	0	T	coq-Logic-T_3a_129
def	0	P	coq-Logic-P_3a_130
ref	0	T	#coq-Logic-T_3a_129
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	l	coq-Logic-l_3a_131
ref	0	list	#coq-Poly-list
ref	0	T	#coq-Logic-T_3a_129
def	0	All_In	coq-Logic-All_In
def	0	T	coq-Logic-T_3a_133
def	0	P	coq-Logic-P_3a_134
ref	0	T	#coq-Logic-T_3a_133
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	l	coq-Logic-l_3a_135
ref	0	list	#coq-Poly-list
ref	0	T	#coq-Logic-T_3a_133
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
def	0	x	coq-Logic-x_3a_136
ref	0	In	#coq-Logic-In
ref	0	x	#coq-Logic-x_3a_136
ref	0	l	#coq-Logic-l_3a_135
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Logic-P_3a_134
ref	0	x	#coq-Logic-x_3a_136
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	All	#coq-Logic-All
ref	0	P	#coq-Logic-P_3a_134
ref	0	l	#coq-Logic-l_3a_135
"#

/-- Links of the Coq block `(links := 64)`. -/
def b64 : String := r#"
def	0	combine_odd_even	coq-Logic-combine_odd_even
def	0	Podd	coq-Logic-Podd_3a_137
def	0	Peven	coq-Logic-Peven_3a_138
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
"#

/-- Links of the Coq block `(links := 65)`. -/
def b65 : String := r#"
def	0	combine_odd_even_intro	coq-Logic-combine_odd_even_intro
def	0	Podd	coq-Logic-Podd_3a_139
def	0	Peven	coq-Logic-Peven_3a_140
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	n	coq-Logic-n_3a_141
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	odd	#coq-Basics-odd
ref	0	n	#coq-Logic-n_3a_141
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Podd	#coq-Logic-Podd_3a_139
ref	0	n	#coq-Logic-n_3a_141
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	odd	#coq-Basics-odd
ref	0	n	#coq-Logic-n_3a_141
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Basics-false
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Peven	#coq-Logic-Peven_3a_140
ref	0	n	#coq-Logic-n_3a_141
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	combine_odd_even	#coq-Logic-combine_odd_even
ref	0	Podd	#coq-Logic-Podd_3a_139
ref	0	Peven	#coq-Logic-Peven_3a_140
ref	0	n	#coq-Logic-n_3a_141
def	0	combine_odd_even_elim_odd	coq-Logic-combine_odd_even_elim_odd
def	0	Podd	coq-Logic-Podd_3a_142
def	0	Peven	coq-Logic-Peven_3a_143
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	n	coq-Logic-n_3a_144
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	combine_odd_even	#coq-Logic-combine_odd_even
ref	0	Podd	#coq-Logic-Podd_3a_142
ref	0	Peven	#coq-Logic-Peven_3a_143
ref	0	n	#coq-Logic-n_3a_144
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	odd	#coq-Basics-odd
ref	0	n	#coq-Logic-n_3a_144
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Podd	#coq-Logic-Podd_3a_142
ref	0	n	#coq-Logic-n_3a_144
def	0	combine_odd_even_elim_even	coq-Logic-combine_odd_even_elim_even
def	0	Podd	coq-Logic-Podd_3a_145
def	0	Peven	coq-Logic-Peven_3a_146
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	n	coq-Logic-n_3a_147
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	combine_odd_even	#coq-Logic-combine_odd_even
ref	0	Podd	#coq-Logic-Podd_3a_145
ref	0	Peven	#coq-Logic-Peven_3a_146
ref	0	n	#coq-Logic-n_3a_147
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	odd	#coq-Basics-odd
ref	0	n	#coq-Logic-n_3a_147
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Basics-false
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Peven	#coq-Logic-Peven_3a_146
ref	0	n	#coq-Logic-n_3a_147
"#

/-- Links of the Coq block `(links := 66)`. -/
def b66 : String := r#"
ref	0	plus	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#plus
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	rev	#coq-Poly-rev
def	0	X	coq-Logic-X_3a_148
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Logic-X_3a_148
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Logic-X_3a_148
"#

/-- Links of the Coq block `(links := 67)`. -/
def b67 : String := r#"
ref	0	add_comm	#coq-Induction-add_comm
def	0	n	coq-Logic-n_3a_149
def	0	m	coq-Logic-m_3a_150
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-Logic-n_3a_149
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-Logic-m_3a_150
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-Logic-m_3a_150
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-Logic-n_3a_149
ref	0	plus_id_example	#coq-Basics-plus_id_example
def	0	n	coq-Logic-n_3a_151
def	0	m	coq-Logic-m_3a_152
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-Logic-n_3a_151
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-Logic-m_3a_152
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-Logic-n_3a_151
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-Logic-n_3a_151
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-Logic-m_3a_152
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-Logic-m_3a_152
"#

/-- Links of the Coq block `(links := 68)`. -/
def b68 : String := r#"
def	0	add_comm3	coq-Logic-add_comm3
def	0	x	coq-Logic-x_3a_153
def	0	y	coq-Logic-y_3a_154
def	0	z	coq-Logic-z_3a_155
ref	0	x	#coq-Logic-x_3a_153
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	y	#coq-Logic-y_3a_154
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	z	#coq-Logic-z_3a_155
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	z	#coq-Logic-z_3a_155
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	y	#coq-Logic-y_3a_154
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	x	#coq-Logic-x_3a_153
"#

/-- Links of the Coq block `(links := 69)`. -/
def b69 : String := r#"
ref	0	add_comm	#coq-Induction-add_comm
ref	0	add_comm	#coq-Induction-add_comm
"#

/-- Links of the Coq block `(links := 70)`. -/
def b70 : String := r#"
def	0	add_comm3_take2	coq-Logic-add_comm3_take2
def	0	x	coq-Logic-x_3a_156
def	0	y	coq-Logic-y_3a_157
def	0	z	coq-Logic-z_3a_158
ref	0	x	#coq-Logic-x_3a_156
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	y	#coq-Logic-y_3a_157
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	z	#coq-Logic-z_3a_158
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	z	#coq-Logic-z_3a_158
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	y	#coq-Logic-y_3a_157
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	x	#coq-Logic-x_3a_156
ref	0	add_comm	#coq-Induction-add_comm
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	add_comm	#coq-Induction-add_comm
"#

/-- Links of the Coq block `(links := 71)`. -/
def b71 : String := r#"
def	0	add_comm3_take3	coq-Logic-add_comm3_take3
def	0	x	coq-Logic-x_3a_159
def	0	y	coq-Logic-y_3a_160
def	0	z	coq-Logic-z_3a_161
ref	0	x	#coq-Logic-x_3a_159
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	y	#coq-Logic-y_3a_160
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	z	#coq-Logic-z_3a_161
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	z	#coq-Logic-z_3a_161
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	y	#coq-Logic-y_3a_160
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	x	#coq-Logic-x_3a_159
ref	0	add_comm	#coq-Induction-add_comm
ref	0	add_comm	#coq-Induction-add_comm
"#

/-- Links of the Coq block `(links := 72)`. -/
def b72 : String := r#"
def	0	add_comm3_take4	coq-Logic-add_comm3_take4
def	0	x	coq-Logic-x_3a_162
def	0	y	coq-Logic-y_3a_163
def	0	z	coq-Logic-z_3a_164
ref	0	x	#coq-Logic-x_3a_162
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	y	#coq-Logic-y_3a_163
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	z	#coq-Logic-z_3a_164
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	z	#coq-Logic-z_3a_164
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	y	#coq-Logic-y_3a_163
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	x	#coq-Logic-x_3a_162
ref	0	add_comm	#coq-Induction-add_comm
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	add_comm	#coq-Induction-add_comm
"#

/-- Links of the Coq block `(links := 73)`. -/
def b73 : String := r#"
def	0	in_not_nil	coq-Logic-in_not_nil
def	0	A	coq-Logic-A_3a_165
def	0	x	coq-Logic-x_3a_166
ref	0	A	#coq-Logic-A_3a_165
def	0	l	coq-Logic-l_3a_167
ref	0	list	#coq-Poly-list
ref	0	A	#coq-Logic-A_3a_165
ref	0	In	#coq-Logic-In
ref	0	x	#coq-Logic-x_3a_166
ref	0	l	#coq-Logic-l_3a_167
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	l	#coq-Logic-l_3a_167
ref	0	≠	#coq-Logic-_3a__3a_type_scope_3a_x__27__3c__3e__27__x
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	not	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#not
"#

/-- Links of the Coq block `(links := 74)`. -/
def b74 : String := r#"
def	0	in_not_nil_42	coq-Logic-in_not_nil_42
def	0	l	coq-Logic-l_3a_168
ref	0	list	#coq-Poly-list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	In	#coq-Logic-In
ref	0	l	#coq-Logic-l_3a_168
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	l	#coq-Logic-l_3a_168
ref	0	≠	#coq-Logic-_3a__3a_type_scope_3a_x__27__3c__3e__27__x
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	in_not_nil	#coq-Logic-in_not_nil
"#

/-- Links of the Coq block `(links := 75)`. -/
def b75 : String := r#"
def	0	in_not_nil_42_take2	coq-Logic-in_not_nil_42_take2
def	0	l	coq-Logic-l_3a_169
ref	0	list	#coq-Poly-list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	In	#coq-Logic-In
ref	0	l	#coq-Logic-l_3a_169
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	l	#coq-Logic-l_3a_169
ref	0	≠	#coq-Logic-_3a__3a_type_scope_3a_x__27__3c__3e__27__x
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	in_not_nil	#coq-Logic-in_not_nil
"#

/-- Links of the Coq block `(links := 76)`. -/
def b76 : String := r#"
def	0	in_not_nil_42_take3	coq-Logic-in_not_nil_42_take3
def	0	l	coq-Logic-l_3a_170
ref	0	list	#coq-Poly-list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	In	#coq-Logic-In
ref	0	l	#coq-Logic-l_3a_170
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	l	#coq-Logic-l_3a_170
ref	0	≠	#coq-Logic-_3a__3a_type_scope_3a_x__27__3c__3e__27__x
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	in_not_nil	#coq-Logic-in_not_nil
"#

/-- Links of the Coq block `(links := 77)`. -/
def b77 : String := r#"
def	0	in_not_nil_42_take4	coq-Logic-in_not_nil_42_take4
def	0	l	coq-Logic-l_3a_171
ref	0	list	#coq-Poly-list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	In	#coq-Logic-In
ref	0	l	#coq-Logic-l_3a_171
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	l	#coq-Logic-l_3a_171
ref	0	≠	#coq-Logic-_3a__3a_type_scope_3a_x__27__3c__3e__27__x
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	in_not_nil	#coq-Logic-in_not_nil
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
"#

/-- Links of the Coq block `(links := 78)`. -/
def b78 : String := r#"
def	0	in_not_nil_42_take5	coq-Logic-in_not_nil_42_take5
def	0	l	coq-Logic-l_3a_172
ref	0	list	#coq-Poly-list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	In	#coq-Logic-In
ref	0	l	#coq-Logic-l_3a_172
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	l	#coq-Logic-l_3a_172
ref	0	≠	#coq-Logic-_3a__3a_type_scope_3a_x__27__3c__3e__27__x
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	in_not_nil	#coq-Logic-in_not_nil
"#

/-- Links of the Coq block `(links := 79)`. -/
def b79 : String := r#"
def	0	lemma_application_ex	coq-Logic-lemma_application_ex
def	0	n	coq-Logic-n_3a_173
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	ns	coq-Logic-ns_3a_174
ref	0	list	#coq-Poly-list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	In	#coq-Logic-In
ref	0	n	#coq-Logic-n_3a_173
ref	0	map	#coq-Poly-map
def	0	m	coq-Logic-m_3a_175
ref	0	m	#coq-Logic-m_3a_175
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	ns	#coq-Logic-ns_3a_174
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-Logic-n_3a_173
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	proj1	#coq-Logic-proj1
ref	0	In_map_iff	#coq-Logic-In_map_iff
ref	0	mul_0_r	#coq-Induction-mul_0_r
"#

/-- Links of the Coq block `(links := 80)`. -/
def b80 : String := r#"
def	0	even_42_bool	coq-Logic-even_42_bool
ref	0	even	#coq-Basics-even
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
"#

/-- Links of the Coq block `(links := 81)`. -/
def b81 : String := r#"
def	0	even_42_prop	coq-Logic-even_42_prop
ref	0	Even	#coq-Logic-Even
ref	0	Even	#coq-Logic-Even
"#

/-- Links of the Coq block `(links := 82)`. -/
def b82 : String := r#"
def	0	even_double	coq-Logic-even_double
def	0	k	coq-Logic-k_3a_176
ref	0	even	#coq-Basics-even
ref	0	double	#coq-Induction-double
ref	0	k	#coq-Logic-k_3a_176
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
"#

/-- Links of the Coq block `(links := 83)`. -/
def b83 : String := r#"
def	0	even_double_conv	coq-Logic-even_double_conv
def	0	n	coq-Logic-n_3a_177
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	k	coq-Logic-k_3a_178
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	n	#coq-Logic-n_3a_177
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	even	#coq-Basics-even
ref	0	n	#coq-Logic-n_3a_177
ref	0	double	#coq-Induction-double
ref	0	k	#coq-Logic-k_3a_178
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	double	#coq-Induction-double
ref	0	k	#coq-Logic-k_3a_178
"#

/-- Links of the Coq block `(links := 84)`. -/
def b84 : String := r#"
def	0	even_bool_prop	coq-Logic-even_bool_prop
def	0	n	coq-Logic-n_3a_179
ref	0	even	#coq-Basics-even
ref	0	n	#coq-Logic-n_3a_179
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	Even	#coq-Logic-Even
ref	0	n	#coq-Logic-n_3a_179
ref	0	even_double_conv	#coq-Logic-even_double_conv
ref	0	even_double	#coq-Logic-even_double
"#

/-- Links of the Coq block `(links := 85)`. -/
def b85 : String := r#"
def	0	eqb_eq	coq-Logic-eqb_eq
def	0	n₁	coq-Logic-n1_3a_180
def	0	n₂	coq-Logic-n2_3a_181
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n₁	#coq-Logic-n1_3a_180
ref	0	=?	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	n₂	#coq-Logic-n2_3a_181
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	n₁	#coq-Logic-n1_3a_180
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n₂	#coq-Logic-n2_3a_181
ref	0	eqb_true	#coq-Tactics-eqb_true
ref	0	eqb_refl	#coq-Induction-eqb_refl
"#

/-- Links of the Coq block `(links := 86)`. -/
def b86 : String := r#"
def	0	is_even_prime	coq-Logic-is_even_prime
def	0	n	coq-Logic-n_3a_182
ref	0	n	#coq-Logic-n_3a_182
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
ref	0	false	#coq-Basics-false
"#

/-- Links of the Coq block `(links := 87)`. -/
def b87 : String := r#"
def	0	n	coq-Logic-n_3a_183
ref	0	n	#coq-Logic-n_3a_183
ref	0	=?	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	true	#coq-Basics-true
ref	0	false	#coq-Basics-false
"#

/-- Links of the Coq block `(links := 88)`. -/
def b88 : String := r#"
def	0	even_1000	coq-Logic-even_1000
ref	0	Even	#coq-Logic-Even
"#

/-- Links of the Coq block `(links := 89)`. -/
def b89 : String := r#"
ref	0	Even	#coq-Logic-Even
"#

/-- Links of the Coq block `(links := 90)`. -/
def b90 : String := r#"
def	0	even_1000'	coq-Logic-even_1000_27_
ref	0	even	#coq-Basics-even
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
"#

/-- Links of the Coq block `(links := 91)`. -/
def b91 : String := r#"
def	0	even_1000''	coq-Logic-even_1000_27__27_
ref	0	Even	#coq-Logic-Even
ref	0	even_bool_prop	#coq-Logic-even_bool_prop
"#

/-- Links of the Coq block `(links := 92)`. -/
def b92 : String := r#"
def	0	not_even_1001	coq-Logic-not_even_1001
ref	0	even	#coq-Basics-even
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Basics-false
"#

/-- Links of the Coq block `(links := 93)`. -/
def b93 : String := r#"
def	0	not_even_1001'	coq-Logic-not_even_1001_27_
ref	0	~(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	Even	#coq-Logic-Even
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
"#

/-- Links of the Coq block `(links := 94)`. -/
def b94 : String := r#"
ref	0	even_bool_prop	#coq-Logic-even_bool_prop
ref	0	not	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#not
"#

/-- Links of the Coq block `(links := 95)`. -/
def b95 : String := r#"
def	0	plus_eqb_example	coq-Logic-plus_eqb_example
def	0	n	coq-Logic-n_3a_184
def	0	m	coq-Logic-m_3a_185
def	0	p	coq-Logic-p_3a_186
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-Logic-n_3a_184
ref	0	=?	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	m	#coq-Logic-m_3a_185
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-Logic-n_3a_184
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	p	#coq-Logic-p_3a_186
ref	0	=?	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	m	#coq-Logic-m_3a_185
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	p	#coq-Logic-p_3a_186
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
ref	0	eqb_eq	#coq-Logic-eqb_eq
ref	0	eqb_eq	#coq-Logic-eqb_eq
"#

/-- Links of the Coq block `(links := 96)`. -/
def b96 : String := r#"
def	0	andb_true_iff	coq-Logic-andb_true_iff
def	0	b₁	coq-Logic-b1_3a_187
def	0	b₂	coq-Logic-b2_3a_188
ref	0	bool	#coq-Basics-bool
ref	0	b₁	#coq-Logic-b1_3a_187
ref	0	&&	#coq-Basics-_3a__3a__3a_x__27__26__26__27__x
ref	0	b₂	#coq-Logic-b2_3a_188
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	b₁	#coq-Logic-b1_3a_187
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	b₂	#coq-Logic-b2_3a_188
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
def	0	orb_true_iff	coq-Logic-orb_true_iff
def	0	b₁	coq-Logic-b1_3a_189
def	0	b₂	coq-Logic-b2_3a_190
ref	0	b₁	#coq-Logic-b1_3a_189
ref	0	||	#coq-Basics-34428c8531fd724748c0ebf19a35c764
ref	0	b₂	#coq-Logic-b2_3a_190
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	b₁	#coq-Logic-b1_3a_189
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	b₂	#coq-Logic-b2_3a_190
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
"#

/-- Links of the Coq block `(links := 97)`. -/
def b97 : String := r#"
def	0	eqb_neq	coq-Logic-eqb_neq
def	0	x	coq-Logic-x_3a_191
def	0	y	coq-Logic-y_3a_192
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	x	#coq-Logic-x_3a_191
ref	0	=?	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	y	#coq-Logic-y_3a_192
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Basics-false
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	x	#coq-Logic-x_3a_191
ref	0	≠	#coq-Logic-_3a__3a_type_scope_3a_x__27__3c__3e__27__x
ref	0	y	#coq-Logic-y_3a_192
"#

/-- Links of the Coq block `(links := 98)`. -/
def b98 : String := r#"
def	0	eqb_list	coq-Logic-eqb_list
def	0	A	coq-Logic-A_3a_193
def	0	eqb	coq-Logic-eqb_3a_194
ref	0	A	#coq-Logic-A_3a_193
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	A	#coq-Logic-A_3a_193
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	bool	#coq-Basics-bool
def	0	l₁	coq-Logic-l1_3a_195
def	0	l₂	coq-Logic-l2_3a_196
ref	0	list	#coq-Poly-list
ref	0	A	#coq-Logic-A_3a_193
ref	0	bool	#coq-Basics-bool
def	0	eqb_list_true_iff	coq-Logic-eqb_list_true_iff
def	0	A	coq-Logic-A_3a_198
def	0	eqb	coq-Logic-eqb_3a_199
ref	0	A	#coq-Logic-A_3a_198
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	A	#coq-Logic-A_3a_198
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	bool	#coq-Basics-bool
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	a₁	coq-Logic-a1_3a_200
def	0	a₂	coq-Logic-a2_3a_201
ref	0	eqb	#coq-Logic-eqb_3a_199
ref	0	a₁	#coq-Logic-a1_3a_200
ref	0	a₂	#coq-Logic-a2_3a_201
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	a₁	#coq-Logic-a1_3a_200
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	a₂	#coq-Logic-a2_3a_201
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	l₁	coq-Logic-l1_3a_202
def	0	l₂	coq-Logic-l2_3a_203
ref	0	eqb_list	#coq-Logic-eqb_list
ref	0	eqb	#coq-Logic-eqb_3a_199
ref	0	l₁	#coq-Logic-l1_3a_202
ref	0	l₂	#coq-Logic-l2_3a_203
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	l₁	#coq-Logic-l1_3a_202
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	l₂	#coq-Logic-l2_3a_203
"#

/-- Links of the Coq block `(links := 99)`. -/
def b99 : String := r#"
def	0	forallb	coq-Logic-forallb
def	0	X	coq-Logic-X_3a_204
def	0	test	coq-Logic-test_3a_205
ref	0	X	#coq-Logic-X_3a_204
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	bool	#coq-Basics-bool
def	0	l	coq-Logic-l_3a_206
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Logic-X_3a_204
ref	0	bool	#coq-Basics-bool
def	0	forallb_true_iff	coq-Logic-forallb_true_iff
def	0	X	coq-Logic-X_3a_208
def	0	test	coq-Logic-test_3a_209
def	0	l	coq-Logic-l_3a_210
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Logic-X_3a_208
ref	0	forallb	#coq-Logic-forallb
ref	0	test	#coq-Logic-test_3a_209
ref	0	l	#coq-Logic-l_3a_210
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	All	#coq-Logic-All
def	0	x	coq-Logic-x_3a_211
ref	0	test	#coq-Logic-test_3a_209
ref	0	x	#coq-Logic-x_3a_211
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
ref	0	l	#coq-Logic-l_3a_210
"#

/-- Links of the Coq block `(links := 100)`. -/
def b100 : String := r#"
def	0	function_equality_ex₁	coq-Logic-function_equality_ex1
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	x	coq-Logic-x_3a_212
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	x	#coq-Logic-x_3a_212
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	x	coq-Logic-x_3a_213
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	pred	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#pred
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	x	#coq-Logic-x_3a_213
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 101)`. -/
def b101 : String := r#"
def	0	function_equality_ex₂	coq-Logic-function_equality_ex2
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	x	coq-Logic-x_3a_214
ref	0	plus	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#plus
ref	0	x	#coq-Logic-x_3a_214
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	x	coq-Logic-x_3a_215
ref	0	plus	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#plus
ref	0	x	#coq-Logic-x_3a_215
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	add_comm	#coq-Induction-add_comm
"#

/-- Links of the Coq block `(links := 102)`. -/
def b102 : String := r#"
def	0	functional_extensionality	coq-Logic-functional_extensionality
def	0	X	coq-Logic-X_3a_216
def	0	Y	coq-Logic-Y_3a_217
def	0	f	coq-Logic-f_3a_218
def	0	g	coq-Logic-g_3a_219
ref	0	X	#coq-Logic-X_3a_216
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Y	#coq-Logic-Y_3a_217
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	x	coq-Logic-x_3a_220
ref	0	X	#coq-Logic-X_3a_216
ref	0	f	#coq-Logic-f_3a_218
ref	0	x	#coq-Logic-x_3a_220
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	g	#coq-Logic-g_3a_219
ref	0	x	#coq-Logic-x_3a_220
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	f	#coq-Logic-f_3a_218
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	g	#coq-Logic-g_3a_219
"#

/-- Links of the Coq block `(links := 103)`. -/
def b103 : String := r#"
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	x	coq-Logic-x_3a_223
ref	0	plus	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#plus
ref	0	x	#coq-Logic-x_3a_223
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	x	coq-Logic-x_3a_224
ref	0	plus	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#plus
ref	0	x	#coq-Logic-x_3a_224
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	functional_extensionality	#coq-Logic-functional_extensionality
ref	0	add_comm	#coq-Induction-add_comm
"#

/-- Links of the Coq block `(links := 104)`. -/
def b104 : String := r#"
def	0	rev_append	coq-Logic-rev_append
def	0	X	coq-Logic-X_3a_225
def	0	l₁	coq-Logic-l1_3a_226
def	0	l₂	coq-Logic-l2_3a_227
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Logic-X_3a_225
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Logic-X_3a_225
ref	0	l₁	#coq-Logic-l1_3a_226
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	l₂	#coq-Logic-l2_3a_227
ref	0	::	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
ref	0	rev_append	@Logic
ref	0	::	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
ref	0	l₂	#coq-Logic-l2_3a_227
def	0	tr_rev	coq-Logic-tr_rev
def	0	X	coq-Logic-X_3a_230
def	0	l	coq-Logic-l_3a_231
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Logic-X_3a_230
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Logic-X_3a_230
ref	0	rev_append	#coq-Logic-rev_append
ref	0	l	#coq-Logic-l_3a_231
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
"#

/-- Links of the Coq block `(links := 105)`. -/
def b105 : String := r#"
def	0	tr_rev_correct	coq-Logic-tr_rev_correct
def	0	X	coq-Logic-X_3a_232
ref	0	tr_rev	#coq-Logic-tr_rev
ref	0	X	#coq-Logic-X_3a_232
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	rev	#coq-Poly-rev
ref	0	X	#coq-Logic-X_3a_232
"#

/-- Links of the Coq block `(links := 106)`. -/
def b106 : String := r#"
def	0	excluded_middle	coq-Logic-excluded_middle
def	0	P	coq-Logic-P_3a_233
ref	0	P	#coq-Logic-P_3a_233
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	P	#coq-Logic-P_3a_233
"#

/-- Links of the Coq block `(links := 107)`. -/
def b107 : String := r#"
def	0	restricted_excluded_middle	coq-Logic-restricted_excluded_middle
def	0	P	coq-Logic-P_3a_234
def	0	b	coq-Logic-b_3a_235
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Logic-P_3a_234
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	b	#coq-Logic-b_3a_235
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Logic-P_3a_234
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	P	#coq-Logic-P_3a_234
"#

/-- Links of the Coq block `(links := 108)`. -/
def b108 : String := r#"
def	0	restricted_excluded_middle_eq	coq-Logic-restricted_excluded_middle_eq
def	0	n	coq-Logic-n_3a_236
def	0	m	coq-Logic-m_3a_237
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-Logic-n_3a_236
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-Logic-m_3a_237
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	n	#coq-Logic-n_3a_236
ref	0	≠	#coq-Logic-_3a__3a_type_scope_3a_x__27__3c__3e__27__x
ref	0	m	#coq-Logic-m_3a_237
ref	0	restricted_excluded_middle	#coq-Logic-restricted_excluded_middle
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=?	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	eqb_eq	#coq-Logic-eqb_eq
"#

/-- Links of the Coq block `(links := 109)`. -/
def b109 : String := r#"
def	0	excluded_middle_irrefutable	coq-Logic-excluded_middle_irrefutable
def	0	P	coq-Logic-P_3a_238
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	P	#coq-Logic-P_3a_238
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	P	#coq-Logic-P_3a_238
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
"#

/-- Links of the Coq block `(links := 110)`. -/
def b110 : String := r#"
def	0	not_exists_dist	coq-Logic-not_exists_dist
ref	0	excluded_middle	#coq-Logic-excluded_middle
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	X	coq-Logic-X_3a_239
def	0	P	coq-Logic-P_3a_240
ref	0	X	#coq-Logic-X_3a_239
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	x	coq-Logic-x_3a_241
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	P	#coq-Logic-P_3a_240
ref	0	x	#coq-Logic-x_3a_241
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	x	coq-Logic-x_3a_242
ref	0	P	#coq-Logic-P_3a_240
ref	0	x	#coq-Logic-x_3a_242
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
"#

/-- Links of the Coq block `(links := 111)`. -/
def b111 : String := r#"
def	0	peirce	coq-Logic-peirce
def	0	P	coq-Logic-P_3a_243
def	0	Q	coq-Logic-Q_3a_244
ref	0	((	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Logic-P_3a_243
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-Logic-Q_3a_244
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Logic-P_3a_243
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Logic-P_3a_243
def	0	double_negation_elimination	coq-Logic-double_negation_elimination
def	0	P	coq-Logic-P_3a_245
ref	0	~~	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	P	#coq-Logic-P_3a_245
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Logic-P_3a_245
def	0	de_morgan_not_and_not	coq-Logic-de_morgan_not_and_not
def	0	P	coq-Logic-P_3a_246
def	0	Q	coq-Logic-Q_3a_247
ref	0	~(~	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	P	#coq-Logic-P_3a_246
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	Q	#coq-Logic-Q_3a_247
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Logic-P_3a_246
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	Q	#coq-Logic-Q_3a_247
def	0	implies_to_or	coq-Logic-implies_to_or
def	0	P	coq-Logic-P_3a_248
def	0	Q	coq-Logic-Q_3a_249
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Logic-P_3a_248
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-Logic-Q_3a_249
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	P	#coq-Logic-P_3a_248
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	Q	#coq-Logic-Q_3a_249
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	consequentia_mirabilis	coq-Logic-consequentia_mirabilis
def	0	P	coq-Logic-P_3a_250
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	P	#coq-Logic-P_3a_250
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Logic-P_3a_250
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Logic-P_3a_250
"#

end LF.Logic.CoqLinks

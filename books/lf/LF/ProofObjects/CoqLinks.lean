/-!
The identifier links of the Coq blocks of `LF.ProofObjects`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace LF.ProofObjects.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	IndProp	@IndProp
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	ev	coq-ProofObjects-ev
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	ev_0	coq-ProofObjects-ev_0
ref	0	ev	@ProofObjects
def	0	ev_SS	coq-ProofObjects-ev_SS
def	0	n	coq-ProofObjects-n_3a_3
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	H	coq-ProofObjects-H_3a_4
ref	0	ev	@ProofObjects
ref	0	n	#coq-ProofObjects-n_3a_3
ref	0	ev	@ProofObjects
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-ProofObjects-n_3a_3
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
ref	0	ev_SS	#coq-ProofObjects-ev_SS
def	0	n	coq-ProofObjects-n_3a_5
ref	0	ev	#coq-ProofObjects-ev
ref	0	n	#coq-ProofObjects-n_3a_5
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	ev	#coq-ProofObjects-ev
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-ProofObjects-n_3a_5
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	ev_4	coq-ProofObjects-ev_4
ref	0	ev	#coq-ProofObjects-ev
ref	0	ev_SS	#coq-ProofObjects-ev_SS
ref	0	ev_SS	#coq-ProofObjects-ev_SS
ref	0	ev_0	#coq-ProofObjects-ev_0
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
ref	0	ev_SS	#coq-ProofObjects-ev_SS
ref	0	ev_SS	#coq-ProofObjects-ev_SS
ref	0	ev_0	#coq-ProofObjects-ev_0
ref	0	ev	#coq-ProofObjects-ev
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	ev_4'	coq-ProofObjects-ev_4_27_
ref	0	ev	#coq-ProofObjects-ev
ref	0	ev_SS	#coq-ProofObjects-ev_SS
ref	0	ev_SS	#coq-ProofObjects-ev_SS
ref	0	ev_0	#coq-ProofObjects-ev_0
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	ev_4''	coq-ProofObjects-ev_4_27__27_
ref	0	ev	#coq-ProofObjects-ev
ref	0	ev_SS	#coq-ProofObjects-ev_SS
ref	0	ev_SS	#coq-ProofObjects-ev_SS
ref	0	ev_0	#coq-ProofObjects-ev_0
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	ev_4'''	coq-ProofObjects-ev_4_27__27__27_
ref	0	ev	#coq-ProofObjects-ev
ref	0	ev_SS	#coq-ProofObjects-ev_SS
ref	0	ev_SS	#coq-ProofObjects-ev_SS
ref	0	ev_0	#coq-ProofObjects-ev_0
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	ev_8	coq-ProofObjects-ev_8
ref	0	ev	#coq-ProofObjects-ev
def	0	ev_8'	coq-ProofObjects-ev_8_27_
ref	0	ev	#coq-ProofObjects-ev
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	ev_plus4	coq-ProofObjects-ev_plus4
def	0	n	coq-ProofObjects-n_3a_6
ref	0	ev	#coq-ProofObjects-ev
ref	0	n	#coq-ProofObjects-n_3a_6
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	ev	#coq-ProofObjects-ev
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-ProofObjects-n_3a_6
ref	0	ev_SS	#coq-ProofObjects-ev_SS
ref	0	ev_SS	#coq-ProofObjects-ev_SS
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
def	0	ev_plus4'	coq-ProofObjects-ev_plus4_27_
def	0	n	coq-ProofObjects-n_3a_7
ref	0	ev	#coq-ProofObjects-ev
ref	0	n	#coq-ProofObjects-n_3a_7
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	ev	#coq-ProofObjects-ev
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-ProofObjects-n_3a_7
def	0	n	coq-ProofObjects-n_3a_8
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	H	coq-ProofObjects-H_3a_9
ref	0	ev	#coq-ProofObjects-ev
ref	0	n	#coq-ProofObjects-n_3a_8
ref	0	ev_SS	#coq-ProofObjects-ev_SS
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-ProofObjects-n_3a_8
ref	0	ev_SS	#coq-ProofObjects-ev_SS
ref	0	n	#coq-ProofObjects-n_3a_8
ref	0	H	#coq-ProofObjects-H_3a_9
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	ev_plus4''	coq-ProofObjects-ev_plus4_27__27_
def	0	n	coq-ProofObjects-n_3a_10
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	H	coq-ProofObjects-H_3a_11
ref	0	ev	#coq-ProofObjects-ev
ref	0	n	#coq-ProofObjects-n_3a_10
ref	0	ev	#coq-ProofObjects-ev
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-ProofObjects-n_3a_10
ref	0	ev_SS	#coq-ProofObjects-ev_SS
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-ProofObjects-n_3a_10
ref	0	ev_SS	#coq-ProofObjects-ev_SS
ref	0	n	#coq-ProofObjects-n_3a_10
ref	0	H	#coq-ProofObjects-H_3a_11
ref	0	ev_plus4''	#coq-ProofObjects-ev_plus4_27__27_
def	0	n	coq-ProofObjects-n_3a_12
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	ev	#coq-ProofObjects-ev
ref	0	n	#coq-ProofObjects-n_3a_12
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	ev	#coq-ProofObjects-ev
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-ProofObjects-n_3a_12
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	ev_plus2	coq-ProofObjects-ev_plus2
def	0	n	coq-ProofObjects-n_3a_13
def	0	E	coq-ProofObjects-E_3a_14
ref	0	ev	#coq-ProofObjects-ev
ref	0	n	#coq-ProofObjects-n_3a_13
ref	0	ev	#coq-ProofObjects-ev
ref	0	n	#coq-ProofObjects-n_3a_13
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
def	0	ev_plus2'	coq-ProofObjects-ev_plus2_27_
def	0	n	coq-ProofObjects-n_3a_15
ref	0	ev	#coq-ProofObjects-ev
ref	0	n	#coq-ProofObjects-n_3a_15
ref	0	ev	#coq-ProofObjects-ev
ref	0	n	#coq-ProofObjects-n_3a_15
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
def	0	ev_plus2''	coq-ProofObjects-ev_plus2_27__27_
def	0	n	coq-ProofObjects-n_3a_16
ref	0	ev	#coq-ProofObjects-ev
ref	0	n	#coq-ProofObjects-n_3a_16
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	ev	#coq-ProofObjects-ev
ref	0	n	#coq-ProofObjects-n_3a_16
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
def	0	add2	coq-ProofObjects-add2
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	1	add2	#coq-ProofObjects-add2
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
def	0	Props	coq-ProofObjects-Props
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
def	0	And	coq-ProofObjects-Props_2e_And
def	0	and	coq-ProofObjects-Props_2e_And_2e_and
def	0	P	coq-ProofObjects-P_3a_17
def	0	Q	coq-ProofObjects-Q_3a_18
def	0	conj	coq-ProofObjects-Props_2e_And_2e_conj
ref	0	P	#coq-ProofObjects-P_3a_17
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-ProofObjects-Q_3a_18
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	and	@ProofObjects
ref	0	P	#coq-ProofObjects-P_3a_17
ref	0	Q	#coq-ProofObjects-Q_3a_18
ref	0	conj	#coq-ProofObjects-Props_2e_And_2e_conj
def	0	"	coq-ProofObjects-6ab856ff40ad580509907a32018670d8
ref	0	and	#coq-ProofObjects-Props_2e_And_2e_and
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
def	0	proj1'	coq-ProofObjects-Props_2e_And_2e_proj1_27_
def	0	P	coq-ProofObjects-P_3a_21
def	0	Q	coq-ProofObjects-Q_3a_22
ref	0	P	#coq-ProofObjects-P_3a_21
ref	0	∧	#coq-ProofObjects-6ab856ff40ad580509907a32018670d8
ref	0	Q	#coq-ProofObjects-Q_3a_22
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-ProofObjects-P_3a_21
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
def	0	and_comm	coq-ProofObjects-Props_2e_And_2e_and_comm
def	0	P	coq-ProofObjects-P_3a_23
def	0	Q	coq-ProofObjects-Q_3a_24
ref	0	P	#coq-ProofObjects-P_3a_23
ref	0	∧	#coq-ProofObjects-6ab856ff40ad580509907a32018670d8
ref	0	Q	#coq-ProofObjects-Q_3a_24
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	Q	#coq-ProofObjects-Q_3a_24
ref	0	∧	#coq-ProofObjects-6ab856ff40ad580509907a32018670d8
ref	0	P	#coq-ProofObjects-P_3a_23
ref	0	And	#coq-ProofObjects-Props_2e_And
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
def	0	proj1''	coq-ProofObjects-Props_2e_proj1_27__27_
def	0	P	coq-ProofObjects-P_3a_25
def	0	Q	coq-ProofObjects-Q_3a_26
def	0	HPQ	coq-ProofObjects-HPQ_3a_27
ref	0	P	#coq-ProofObjects-P_3a_25
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	Q	#coq-ProofObjects-Q_3a_26
ref	0	P	#coq-ProofObjects-P_3a_25
ref	0	HPQ	#coq-ProofObjects-HPQ_3a_27
ref	0	conj	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#conj
def	0	and_comm'_aux	coq-ProofObjects-Props_2e_and_comm_27__aux
def	0	P	coq-ProofObjects-P_3a_29
def	0	Q	coq-ProofObjects-Q_3a_30
def	0	H	coq-ProofObjects-H_3a_31
ref	0	P	#coq-ProofObjects-P_3a_29
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	Q	#coq-ProofObjects-Q_3a_30
ref	0	Q	#coq-ProofObjects-Q_3a_30
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	P	#coq-ProofObjects-P_3a_29
ref	0	H	#coq-ProofObjects-H_3a_31
ref	0	conj	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#conj
ref	0	conj	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#conj
def	0	and_comm'	coq-ProofObjects-Props_2e_and_comm_27_
def	0	P	coq-ProofObjects-P_3a_33
def	0	Q	coq-ProofObjects-Q_3a_34
ref	0	P	#coq-ProofObjects-P_3a_33
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	Q	#coq-ProofObjects-Q_3a_34
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	Q	#coq-ProofObjects-Q_3a_34
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	P	#coq-ProofObjects-P_3a_33
ref	0	conj	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#conj
ref	0	and_comm'_aux	#coq-ProofObjects-Props_2e_and_comm_27__aux
ref	0	P	#coq-ProofObjects-P_3a_33
ref	0	Q	#coq-ProofObjects-Q_3a_34
ref	0	and_comm'_aux	#coq-ProofObjects-Props_2e_and_comm_27__aux
ref	0	Q	#coq-ProofObjects-Q_3a_34
ref	0	P	#coq-ProofObjects-P_3a_33
"#

/-- Links of the Coq block `(links := 22)`. -/
def b22 : String := r#"
def	0	conj_fact	coq-ProofObjects-Props_2e_conj_fact
def	0	P	coq-ProofObjects-P_3a_35
def	0	Q	coq-ProofObjects-Q_3a_36
def	0	R	coq-ProofObjects-R_3a_37
ref	0	P	#coq-ProofObjects-P_3a_35
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	Q	#coq-ProofObjects-Q_3a_36
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-ProofObjects-Q_3a_36
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	R	#coq-ProofObjects-R_3a_37
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-ProofObjects-P_3a_35
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	R	#coq-ProofObjects-R_3a_37
"#

/-- Links of the Coq block `(links := 23)`. -/
def b23 : String := r#"
def	0	Or	coq-ProofObjects-Props_2e_Or
def	0	or	coq-ProofObjects-Props_2e_Or_2e_or
def	0	P	coq-ProofObjects-P_3a_38
def	0	Q	coq-ProofObjects-Q_3a_39
def	0	or_introl	coq-ProofObjects-Props_2e_Or_2e_or_introl
ref	0	P	#coq-ProofObjects-P_3a_38
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	or	@ProofObjects
ref	0	P	#coq-ProofObjects-P_3a_38
ref	0	Q	#coq-ProofObjects-Q_3a_39
def	0	or_intror	coq-ProofObjects-Props_2e_Or_2e_or_intror
ref	0	Q	#coq-ProofObjects-Q_3a_39
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	or	@ProofObjects
ref	0	P	#coq-ProofObjects-P_3a_38
ref	0	Q	#coq-ProofObjects-Q_3a_39
ref	0	or_introl	#coq-ProofObjects-Props_2e_Or_2e_or_introl
ref	0	or_intror	#coq-ProofObjects-Props_2e_Or_2e_or_intror
def	0	"	coq-ProofObjects-74311468d5b9a788b8073b6cfc8e0ac4
ref	0	or	#coq-ProofObjects-Props_2e_Or_2e_or
"#

/-- Links of the Coq block `(links := 24)`. -/
def b24 : String := r#"
def	0	inj_l	coq-ProofObjects-Props_2e_Or_2e_inj_l
def	0	P	coq-ProofObjects-P_3a_42
def	0	Q	coq-ProofObjects-Q_3a_43
ref	0	P	#coq-ProofObjects-P_3a_42
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-ProofObjects-P_3a_42
ref	0	∨	#coq-ProofObjects-74311468d5b9a788b8073b6cfc8e0ac4
ref	0	Q	#coq-ProofObjects-Q_3a_43
def	0	P	coq-ProofObjects-P_3a_44
def	0	Q	coq-ProofObjects-Q_3a_45
def	0	HP	coq-ProofObjects-HP_3a_46
ref	0	or_introl	#coq-ProofObjects-Props_2e_Or_2e_or_introl
ref	0	HP	#coq-ProofObjects-HP_3a_46
def	0	inj_l'	coq-ProofObjects-Props_2e_Or_2e_inj_l_27_
def	0	P	coq-ProofObjects-P_3a_47
def	0	Q	coq-ProofObjects-Q_3a_48
ref	0	P	#coq-ProofObjects-P_3a_47
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-ProofObjects-P_3a_47
ref	0	∨	#coq-ProofObjects-74311468d5b9a788b8073b6cfc8e0ac4
ref	0	Q	#coq-ProofObjects-Q_3a_48
def	0	or_elim	coq-ProofObjects-Props_2e_Or_2e_or_elim
def	0	P	coq-ProofObjects-P_3a_49
def	0	Q	coq-ProofObjects-Q_3a_50
def	0	R	coq-ProofObjects-R_3a_51
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-ProofObjects-P_3a_49
ref	0	∨	#coq-ProofObjects-74311468d5b9a788b8073b6cfc8e0ac4
ref	0	Q	#coq-ProofObjects-Q_3a_50
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-ProofObjects-P_3a_49
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-ProofObjects-R_3a_51
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-ProofObjects-Q_3a_50
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-ProofObjects-R_3a_51
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-ProofObjects-R_3a_51
def	0	P	coq-ProofObjects-P_3a_52
def	0	Q	coq-ProofObjects-Q_3a_53
def	0	R	coq-ProofObjects-R_3a_54
def	0	HPQ	coq-ProofObjects-HPQ_3a_55
def	0	HPR	coq-ProofObjects-HPR_3a_56
def	0	HQR	coq-ProofObjects-HQR_3a_57
ref	0	HPQ	#coq-ProofObjects-HPQ_3a_55
ref	0	or_introl	#coq-ProofObjects-Props_2e_Or_2e_or_introl
ref	0	HPR	#coq-ProofObjects-HPR_3a_56
ref	0	or_intror	#coq-ProofObjects-Props_2e_Or_2e_or_intror
ref	0	HQR	#coq-ProofObjects-HQR_3a_57
def	0	or_elim'	coq-ProofObjects-Props_2e_Or_2e_or_elim_27_
def	0	P	coq-ProofObjects-P_3a_59
def	0	Q	coq-ProofObjects-Q_3a_60
def	0	R	coq-ProofObjects-R_3a_61
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-ProofObjects-P_3a_59
ref	0	∨	#coq-ProofObjects-74311468d5b9a788b8073b6cfc8e0ac4
ref	0	Q	#coq-ProofObjects-Q_3a_60
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-ProofObjects-P_3a_59
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-ProofObjects-R_3a_61
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-ProofObjects-Q_3a_60
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-ProofObjects-R_3a_61
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-ProofObjects-R_3a_61
ref	0	Or	#coq-ProofObjects-Props_2e_Or
"#

/-- Links of the Coq block `(links := 25)`. -/
def b25 : String := r#"
def	0	or_commut'	coq-ProofObjects-Props_2e_or_commut_27_
def	0	P	coq-ProofObjects-P_3a_62
def	0	Q	coq-ProofObjects-Q_3a_63
ref	0	P	#coq-ProofObjects-P_3a_62
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	Q	#coq-ProofObjects-Q_3a_63
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-ProofObjects-Q_3a_63
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	P	#coq-ProofObjects-P_3a_62
"#

/-- Links of the Coq block `(links := 26)`. -/
def b26 : String := r#"
def	0	Ex	coq-ProofObjects-Props_2e_Ex
def	0	ex	coq-ProofObjects-Props_2e_Ex_2e_ex
def	0	A	coq-ProofObjects-A_3a_64
def	0	P	coq-ProofObjects-P_3a_65
ref	0	A	#coq-ProofObjects-A_3a_64
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	ex_intro	coq-ProofObjects-Props_2e_Ex_2e_ex_intro
def	0	x	coq-ProofObjects-x_3a_68
ref	0	A	#coq-ProofObjects-A_3a_64
ref	0	P	#coq-ProofObjects-P_3a_65
ref	0	x	#coq-ProofObjects-x_3a_68
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	ex	@ProofObjects
ref	0	P	#coq-ProofObjects-P_3a_65
def	0	"	coq-ProofObjects-ea9d7df266f3dd6dbf5f6c0e65bc25af
ref	0	ex	#coq-ProofObjects-Props_2e_Ex_2e_ex
def	0	x	coq-ProofObjects-x_3a_69
ref	0	Ex	#coq-ProofObjects-Props_2e_Ex
"#

/-- Links of the Coq block `(links := 27)`. -/
def b27 : String := r#"
ref	0	ex	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ex
def	0	n	coq-ProofObjects-n_3a_70
ref	0	ev	#coq-ProofObjects-ev
ref	0	n	#coq-ProofObjects-n_3a_70
"#

/-- Links of the Coq block `(links := 28)`. -/
def b28 : String := r#"
def	0	some_nat_is_even	coq-ProofObjects-Props_2e_some_nat_is_even
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	n	coq-ProofObjects-n_3a_71
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	ev	#coq-ProofObjects-ev
ref	0	n	#coq-ProofObjects-n_3a_71
ref	0	ex_intro	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ex_intro
ref	0	ev	#coq-ProofObjects-ev
ref	0	ev_SS	#coq-ProofObjects-ev_SS
ref	0	ev_SS	#coq-ProofObjects-ev_SS
ref	0	ev_0	#coq-ProofObjects-ev_0
"#

/-- Links of the Coq block `(links := 29)`. -/
def b29 : String := r#"
def	0	ex_ev_Sn	coq-ProofObjects-Props_2e_ex_ev_Sn
ref	0	ex	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ex
def	0	n	coq-ProofObjects-n_3a_72
ref	0	ev	#coq-ProofObjects-ev
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-ProofObjects-n_3a_72
"#

/-- Links of the Coq block `(links := 30)`. -/
def b30 : String := r#"
def	0	dist_exists_or_term	coq-ProofObjects-Props_2e_dist_exists_or_term
def	0	X	coq-ProofObjects-X_3a_73
def	0	P	coq-ProofObjects-P_3a_74
def	0	Q	coq-ProofObjects-Q_3a_75
ref	0	X	#coq-ProofObjects-X_3a_73
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	x	coq-ProofObjects-x_3a_76
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	P	#coq-ProofObjects-P_3a_74
ref	0	x	#coq-ProofObjects-x_3a_76
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	Q	#coq-ProofObjects-Q_3a_75
ref	0	x	#coq-ProofObjects-x_3a_76
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	x	coq-ProofObjects-x_3a_77
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	P	#coq-ProofObjects-P_3a_74
ref	0	x	#coq-ProofObjects-x_3a_77
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	x	coq-ProofObjects-x_3a_78
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	Q	#coq-ProofObjects-Q_3a_75
ref	0	x	#coq-ProofObjects-x_3a_78
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
def	0	H	coq-ProofObjects-H_3a_79
ref	0	H	#coq-ProofObjects-H_3a_79
ref	0	ex_intro	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ex_intro
ref	0	or_introl	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#or_introl
ref	0	or_introl	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#or_introl
ref	0	ex_intro	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ex_intro
ref	0	or_intror	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#or_intror
ref	0	or_intror	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#or_intror
ref	0	ex_intro	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ex_intro
"#

/-- Links of the Coq block `(links := 31)`. -/
def b31 : String := r#"
def	0	ex_match	coq-ProofObjects-Props_2e_ex_match
def	0	A	coq-ProofObjects-A_3a_82
def	0	P	coq-ProofObjects-P_3a_83
def	0	Q	coq-ProofObjects-Q_3a_84
ref	0	A	#coq-ProofObjects-A_3a_82
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	x	coq-ProofObjects-x_3a_85
ref	0	P	#coq-ProofObjects-P_3a_83
ref	0	x	#coq-ProofObjects-x_3a_85
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-ProofObjects-Q_3a_84
ref	0	x	#coq-ProofObjects-x_3a_85
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	x	coq-ProofObjects-x_3a_86
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	P	#coq-ProofObjects-P_3a_83
ref	0	x	#coq-ProofObjects-x_3a_86
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	x	coq-ProofObjects-x_3a_87
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	Q	#coq-ProofObjects-Q_3a_84
ref	0	x	#coq-ProofObjects-x_3a_87
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
"#

/-- Links of the Coq block `(links := 32)`. -/
def b32 : String := r#"
def	0	True	coq-ProofObjects-Props_2e_True
def	0	I	coq-ProofObjects-Props_2e_I
ref	0	True	@ProofObjects
"#

/-- Links of the Coq block `(links := 33)`. -/
def b33 : String := r#"
def	0	p_implies_true	coq-ProofObjects-Props_2e_p_implies_true
def	0	P	coq-ProofObjects-P_3a_90
ref	0	P	#coq-ProofObjects-P_3a_90
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	True	#coq-ProofObjects-Props_2e_True
"#

/-- Links of the Coq block `(links := 34)`. -/
def b34 : String := r#"
def	0	False	coq-ProofObjects-Props_2e_False
"#

/-- Links of the Coq block `(links := 35)`. -/
def b35 : String := r#"
def	0	contra	coq-ProofObjects-Props_2e_contra
ref	0	False	#coq-ProofObjects-Props_2e_False
"#

/-- Links of the Coq block `(links := 36)`. -/
def b36 : String := r#"
def	0	false_implies_zero_eq_one	coq-ProofObjects-Props_2e_false_implies_zero_eq_one
ref	0	False	#coq-ProofObjects-Props_2e_False
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	contra	coq-ProofObjects-contra_3a_93
ref	0	contra	#coq-ProofObjects-contra_3a_93
"#

/-- Links of the Coq block `(links := 37)`. -/
def b37 : String := r#"
def	0	ex_falso_quodlibet'	coq-ProofObjects-Props_2e_ex_falso_quodlibet_27_
def	0	P	coq-ProofObjects-P_3a_95
ref	0	False	#coq-ProofObjects-Props_2e_False
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-ProofObjects-P_3a_95
"#

/-- Links of the Coq block `(links := 38)`. -/
def b38 : String := r#"
ref	0	Props	#coq-ProofObjects-Props
"#

/-- Links of the Coq block `(links := 39)`. -/
def b39 : String := r#"
def	0	EqualityPlayground	coq-ProofObjects-EqualityPlayground
def	0	eq	coq-ProofObjects-EqualityPlayground_2e_eq
def	0	X	coq-ProofObjects-X_3a_96
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	eq_refl	coq-ProofObjects-EqualityPlayground_2e_eq_refl
def	0	x	coq-ProofObjects-x_3a_99
ref	0	eq	@ProofObjects
ref	0	x	#coq-ProofObjects-x_3a_99
ref	0	x	#coq-ProofObjects-x_3a_99
def	0	"	coq-ProofObjects-846025eeecd6fa223055d2a135ffab3a
ref	0	eq	#coq-ProofObjects-EqualityPlayground_2e_eq
"#

/-- Links of the Coq block `(links := 40)`. -/
def b40 : String := r#"
def	0	four	coq-ProofObjects-EqualityPlayground_2e_four
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	==	#coq-ProofObjects-846025eeecd6fa223055d2a135ffab3a
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	eq_refl	#coq-ProofObjects-EqualityPlayground_2e_eq_refl
"#

/-- Links of the Coq block `(links := 41)`. -/
def b41 : String := r#"
def	0	four'	coq-ProofObjects-EqualityPlayground_2e_four_27_
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	==	#coq-ProofObjects-846025eeecd6fa223055d2a135ffab3a
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	eq_refl	#coq-ProofObjects-EqualityPlayground_2e_eq_refl
def	0	singleton	coq-ProofObjects-EqualityPlayground_2e_singleton
def	0	X	coq-ProofObjects-X_3a_100
def	0	x	coq-ProofObjects-x_3a_101
ref	0	X	#coq-ProofObjects-X_3a_100
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	x	#coq-ProofObjects-x_3a_101
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	==	#coq-ProofObjects-846025eeecd6fa223055d2a135ffab3a
ref	0	x	#coq-ProofObjects-x_3a_101
ref	0	::	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
def	0	X	coq-ProofObjects-X_3a_102
def	0	x	coq-ProofObjects-x_3a_103
ref	0	X	#coq-ProofObjects-X_3a_102
ref	0	eq_refl	#coq-ProofObjects-EqualityPlayground_2e_eq_refl
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	x	#coq-ProofObjects-x_3a_103
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
"#

/-- Links of the Coq block `(links := 42)`. -/
def b42 : String := r#"
def	0	eq_add	coq-ProofObjects-EqualityPlayground_2e_eq_add
def	0	n₁	coq-ProofObjects-n1_3a_104
def	0	n₂	coq-ProofObjects-n2_3a_105
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n₁	#coq-ProofObjects-n1_3a_104
ref	0	==	#coq-ProofObjects-846025eeecd6fa223055d2a135ffab3a
ref	0	n₂	#coq-ProofObjects-n2_3a_105
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	#coq-ProofObjects-846025eeecd6fa223055d2a135ffab3a
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n₁	#coq-ProofObjects-n1_3a_104
ref	0	)	#coq-ProofObjects-846025eeecd6fa223055d2a135ffab3a
ref	0	==	#coq-ProofObjects-846025eeecd6fa223055d2a135ffab3a
ref	0	(	#coq-ProofObjects-846025eeecd6fa223055d2a135ffab3a
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n₂	#coq-ProofObjects-n2_3a_105
ref	0	)	#coq-ProofObjects-846025eeecd6fa223055d2a135ffab3a
def	0	n₁	coq-ProofObjects-n1_3a_106
def	0	n₂	coq-ProofObjects-n2_3a_107
def	0	Heq	coq-ProofObjects-Heq_3a_108
ref	0	Heq	#coq-ProofObjects-Heq_3a_108
ref	0	eq_refl	#coq-ProofObjects-EqualityPlayground_2e_eq_refl
ref	0	eq_refl	#coq-ProofObjects-EqualityPlayground_2e_eq_refl
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
"#

/-- Links of the Coq block `(links := 43)`. -/
def b43 : String := r#"
def	0	eq_add'	coq-ProofObjects-EqualityPlayground_2e_eq_add_27_
def	0	n₁	coq-ProofObjects-n1_3a_110
def	0	n₂	coq-ProofObjects-n2_3a_111
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n₁	#coq-ProofObjects-n1_3a_110
ref	0	==	#coq-ProofObjects-846025eeecd6fa223055d2a135ffab3a
ref	0	n₂	#coq-ProofObjects-n2_3a_111
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	#coq-ProofObjects-846025eeecd6fa223055d2a135ffab3a
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n₁	#coq-ProofObjects-n1_3a_110
ref	0	)	#coq-ProofObjects-846025eeecd6fa223055d2a135ffab3a
ref	0	==	#coq-ProofObjects-846025eeecd6fa223055d2a135ffab3a
ref	0	(	#coq-ProofObjects-846025eeecd6fa223055d2a135ffab3a
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n₂	#coq-ProofObjects-n2_3a_111
ref	0	)	#coq-ProofObjects-846025eeecd6fa223055d2a135ffab3a
ref	0	eq_refl	#coq-ProofObjects-EqualityPlayground_2e_eq_refl
"#

/-- Links of the Coq block `(links := 44)`. -/
def b44 : String := r#"
def	0	eq_cons	coq-ProofObjects-EqualityPlayground_2e_eq_cons
def	0	X	coq-ProofObjects-X_3a_112
def	0	h₁	coq-ProofObjects-h1_3a_113
def	0	h₂	coq-ProofObjects-h2_3a_114
ref	0	X	#coq-ProofObjects-X_3a_112
def	0	t₁	coq-ProofObjects-t1_3a_115
def	0	t₂	coq-ProofObjects-t2_3a_116
ref	0	list	#coq-Poly-list
ref	0	X	#coq-ProofObjects-X_3a_112
ref	0	h₁	#coq-ProofObjects-h1_3a_113
ref	0	==	#coq-ProofObjects-846025eeecd6fa223055d2a135ffab3a
ref	0	h₂	#coq-ProofObjects-h2_3a_114
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	t₁	#coq-ProofObjects-t1_3a_115
ref	0	==	#coq-ProofObjects-846025eeecd6fa223055d2a135ffab3a
ref	0	t₂	#coq-ProofObjects-t2_3a_116
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	h₁	#coq-ProofObjects-h1_3a_113
ref	0	::	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
ref	0	t₁	#coq-ProofObjects-t1_3a_115
ref	0	==	#coq-ProofObjects-846025eeecd6fa223055d2a135ffab3a
ref	0	h₂	#coq-ProofObjects-h2_3a_114
ref	0	::	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
ref	0	t₂	#coq-ProofObjects-t2_3a_116
"#

/-- Links of the Coq block `(links := 45)`. -/
def b45 : String := r#"
def	0	equality__leibniz_equality	coq-ProofObjects-EqualityPlayground_2e_equality__leibniz_equality
def	0	X	coq-ProofObjects-X_3a_117
def	0	x	coq-ProofObjects-x_3a_118
def	0	y	coq-ProofObjects-y_3a_119
ref	0	X	#coq-ProofObjects-X_3a_117
ref	0	x	#coq-ProofObjects-x_3a_118
ref	0	==	#coq-ProofObjects-846025eeecd6fa223055d2a135ffab3a
ref	0	y	#coq-ProofObjects-y_3a_119
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	P	coq-ProofObjects-P_3a_120
ref	0	X	#coq-ProofObjects-X_3a_117
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-ProofObjects-P_3a_120
ref	0	x	#coq-ProofObjects-x_3a_118
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-ProofObjects-P_3a_120
ref	0	y	#coq-ProofObjects-y_3a_119
"#

/-- Links of the Coq block `(links := 46)`. -/
def b46 : String := r#"
def	0	equality__leibniz_equality_term	coq-ProofObjects-EqualityPlayground_2e_equality__leibniz_equality_term
def	0	X	coq-ProofObjects-X_3a_121
def	0	x	coq-ProofObjects-x_3a_122
def	0	y	coq-ProofObjects-y_3a_123
ref	0	X	#coq-ProofObjects-X_3a_121
ref	0	x	#coq-ProofObjects-x_3a_122
ref	0	==	#coq-ProofObjects-846025eeecd6fa223055d2a135ffab3a
ref	0	y	#coq-ProofObjects-y_3a_123
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	P	coq-ProofObjects-P_3a_124
ref	0	X	#coq-ProofObjects-X_3a_121
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-ProofObjects-P_3a_124
ref	0	x	#coq-ProofObjects-x_3a_122
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-ProofObjects-P_3a_124
ref	0	y	#coq-ProofObjects-y_3a_123
"#

/-- Links of the Coq block `(links := 47)`. -/
def b47 : String := r#"
def	0	leibniz_equality__equality	coq-ProofObjects-EqualityPlayground_2e_leibniz_equality__equality
def	0	X	coq-ProofObjects-X_3a_125
def	0	x	coq-ProofObjects-x_3a_126
def	0	y	coq-ProofObjects-y_3a_127
ref	0	X	#coq-ProofObjects-X_3a_125
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	P	coq-ProofObjects-P_3a_128
ref	0	X	#coq-ProofObjects-X_3a_125
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-ProofObjects-P_3a_128
ref	0	x	#coq-ProofObjects-x_3a_126
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-ProofObjects-P_3a_128
ref	0	y	#coq-ProofObjects-y_3a_127
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x	#coq-ProofObjects-x_3a_126
ref	0	==	#coq-ProofObjects-846025eeecd6fa223055d2a135ffab3a
ref	0	y	#coq-ProofObjects-y_3a_127
"#

/-- Links of the Coq block `(links := 48)`. -/
def b48 : String := r#"
ref	0	EqualityPlayground	#coq-ProofObjects-EqualityPlayground
"#

/-- Links of the Coq block `(links := 49)`. -/
def b49 : String := r#"
def	0	or_bogus	coq-ProofObjects-or_bogus
def	0	P	coq-ProofObjects-P_3a_129
def	0	Q	coq-ProofObjects-Q_3a_130
ref	0	P	#coq-ProofObjects-P_3a_129
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	Q	#coq-ProofObjects-Q_3a_130
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-ProofObjects-P_3a_129
def	0	P	coq-ProofObjects-P_3a_131
def	0	Q	coq-ProofObjects-Q_3a_132
def	0	A	coq-ProofObjects-A_3a_133
ref	0	P	#coq-ProofObjects-P_3a_131
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	Q	#coq-ProofObjects-Q_3a_132
ref	0	A	#coq-ProofObjects-A_3a_133
ref	0	or_introl	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#or_introl
"#

/-- Links of the Coq block `(links := 50)`. -/
def b50 : String := r#"
def	0	infinite_loop	coq-ProofObjects-infinite_loop
def	0	X	coq-ProofObjects-X_3a_135
def	0	n	coq-ProofObjects-n_3a_136
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	X	#coq-ProofObjects-X_3a_135
ref	0	infinite_loop	@ProofObjects
ref	0	n	#coq-ProofObjects-n_3a_136
def	0	falso	coq-ProofObjects-falso
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
"#

/-- Links of the Coq block `(links := 51)`. -/
def b51 : String := r#"
def	0	and_assoc	coq-ProofObjects-and_assoc
def	0	P	coq-ProofObjects-P_3a_138
def	0	Q	coq-ProofObjects-Q_3a_139
def	0	R	coq-ProofObjects-R_3a_140
ref	0	P	#coq-ProofObjects-P_3a_138
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	Q	#coq-ProofObjects-Q_3a_139
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	R	#coq-ProofObjects-R_3a_140
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	P	#coq-ProofObjects-P_3a_138
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	Q	#coq-ProofObjects-Q_3a_139
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	R	#coq-ProofObjects-R_3a_140
"#

/-- Links of the Coq block `(links := 52)`. -/
def b52 : String := r#"
def	0	or_distributes_over_and	coq-ProofObjects-or_distributes_over_and
def	0	P	coq-ProofObjects-P_3a_141
def	0	Q	coq-ProofObjects-Q_3a_142
def	0	R	coq-ProofObjects-R_3a_143
ref	0	P	#coq-ProofObjects-P_3a_141
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	Q	#coq-ProofObjects-Q_3a_142
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	R	#coq-ProofObjects-R_3a_143
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	P	#coq-ProofObjects-P_3a_141
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	Q	#coq-ProofObjects-Q_3a_142
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	P	#coq-ProofObjects-P_3a_141
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	R	#coq-ProofObjects-R_3a_143
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
"#

/-- Links of the Coq block `(links := 53)`. -/
def b53 : String := r#"
def	0	double_neg	coq-ProofObjects-double_neg
def	0	P	coq-ProofObjects-P_3a_144
ref	0	P	#coq-ProofObjects-P_3a_144
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	~~	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	P	#coq-ProofObjects-P_3a_144
def	0	contradiction_implies_anything	coq-ProofObjects-contradiction_implies_anything
def	0	P	coq-ProofObjects-P_3a_145
def	0	Q	coq-ProofObjects-Q_3a_146
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-ProofObjects-P_3a_145
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	P	#coq-ProofObjects-P_3a_145
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-ProofObjects-Q_3a_146
def	0	de_morgan_not_or	coq-ProofObjects-de_morgan_not_or
def	0	P	coq-ProofObjects-P_3a_147
def	0	Q	coq-ProofObjects-Q_3a_148
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	P	#coq-ProofObjects-P_3a_147
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	Q	#coq-ProofObjects-Q_3a_148
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	P	#coq-ProofObjects-P_3a_147
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	Q	#coq-ProofObjects-Q_3a_148
"#

/-- Links of the Coq block `(links := 54)`. -/
def b54 : String := r#"
def	0	curry	coq-ProofObjects-curry
def	0	P	coq-ProofObjects-P_3a_149
def	0	Q	coq-ProofObjects-Q_3a_150
def	0	R	coq-ProofObjects-R_3a_151
ref	0	((	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-ProofObjects-P_3a_149
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	Q	#coq-ProofObjects-Q_3a_150
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-ProofObjects-R_3a_151
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-ProofObjects-P_3a_149
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-ProofObjects-Q_3a_150
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-ProofObjects-R_3a_151
ref	0	))	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	uncurry	coq-ProofObjects-uncurry
def	0	P	coq-ProofObjects-P_3a_152
def	0	Q	coq-ProofObjects-Q_3a_153
def	0	R	coq-ProofObjects-R_3a_154
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-ProofObjects-P_3a_152
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-ProofObjects-Q_3a_153
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-ProofObjects-R_3a_154
ref	0	))	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	((	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-ProofObjects-P_3a_152
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	Q	#coq-ProofObjects-Q_3a_153
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-ProofObjects-R_3a_154
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
"#

/-- Links of the Coq block `(links := 55)`. -/
def b55 : String := r#"
def	0	propositional_extensionality	coq-ProofObjects-propositional_extensionality
def	0	P	coq-ProofObjects-P_3a_155
def	0	Q	coq-ProofObjects-Q_3a_156
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-ProofObjects-P_3a_155
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	Q	#coq-ProofObjects-Q_3a_156
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-ProofObjects-P_3a_155
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Q	#coq-ProofObjects-Q_3a_156
"#

/-- Links of the Coq block `(links := 56)`. -/
def b56 : String := r#"
def	0	pe_implies_or_eq	coq-ProofObjects-pe_implies_or_eq
ref	0	propositional_extensionality	#coq-ProofObjects-propositional_extensionality
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	P	coq-ProofObjects-P_3a_157
def	0	Q	coq-ProofObjects-Q_3a_158
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	P	#coq-ProofObjects-P_3a_157
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	Q	#coq-ProofObjects-Q_3a_158
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Q	#coq-ProofObjects-Q_3a_158
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	P	#coq-ProofObjects-P_3a_157
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 57)`. -/
def b57 : String := r#"
def	0	pe_implies_true_eq	coq-ProofObjects-pe_implies_true_eq
ref	0	propositional_extensionality	#coq-ProofObjects-propositional_extensionality
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	P	coq-ProofObjects-P_3a_159
ref	0	P	#coq-ProofObjects-P_3a_159
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	True	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#True
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	P	#coq-ProofObjects-P_3a_159
"#

/-- Links of the Coq block `(links := 58)`. -/
def b58 : String := r#"
def	0	proof_irrelevance	coq-ProofObjects-proof_irrelevance
def	0	P	coq-ProofObjects-P_3a_160
def	0	pf₁	coq-ProofObjects-pf1_3a_161
def	0	pf₂	coq-ProofObjects-pf2_3a_162
ref	0	P	#coq-ProofObjects-P_3a_160
ref	0	pf₁	#coq-ProofObjects-pf1_3a_161
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	pf₂	#coq-ProofObjects-pf2_3a_162
"#

/-- Links of the Coq block `(links := 59)`. -/
def b59 : String := r#"
def	0	pe_implies_pi	coq-ProofObjects-pe_implies_pi
ref	0	propositional_extensionality	#coq-ProofObjects-propositional_extensionality
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	proof_irrelevance	#coq-ProofObjects-proof_irrelevance
"#

end LF.ProofObjects.CoqLinks

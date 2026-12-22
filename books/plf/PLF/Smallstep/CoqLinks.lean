/-!
The identifier links of the Coq blocks of `PLF.Smallstep`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace PLF.Smallstep.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	Arith	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.Arith.html#
ref	0	EqNat	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.EqNat.html#
ref	0	Init.Nat	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Init.Nat.html#
ref	0	Lia	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.micromega.Lia.html#
ref	0	List	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#
ref	0	ListNotations	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ListNotations
def	0	FILL_IN_HERE	coq-Smallstep-FILL_IN_HERE
ref	0	True	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#True
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	tm	coq-Smallstep-tm
def	0	C	coq-Smallstep-C
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tm	@Smallstep
def	0	P	coq-Smallstep-P
ref	0	tm	@Smallstep
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tm	@Smallstep
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tm	@Smallstep
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	evalF	coq-Smallstep-evalF
def	0	t	coq-Smallstep-t_3a_3
ref	0	tm	#coq-Smallstep-tm
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	t	#coq-Smallstep-t_3a_3
ref	0	C	#coq-Smallstep-C
ref	0	P	#coq-Smallstep-P
ref	0	evalF	@Smallstep
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	evalF	@Smallstep
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	eval	coq-Smallstep-eval
ref	0	tm	#coq-Smallstep-tm
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	E_C	coq-Smallstep-E_C
def	0	n	coq-Smallstep-n_3a_8
ref	0	C	#coq-Smallstep-C
ref	0	n	#coq-Smallstep-n_3a_8
ref	0	==>	#coq-Smallstep-7cf9375cc810cd6cb65186f6ede01686
ref	0	n	#coq-Smallstep-n_3a_8
def	0	E_P	coq-Smallstep-E_P
def	0	t₁	coq-Smallstep-t1_3a_9
def	0	t₂	coq-Smallstep-t2_3a_10
def	0	n₁	coq-Smallstep-n1_3a_11
def	0	n₂	coq-Smallstep-n2_3a_12
ref	0	t₁	#coq-Smallstep-t1_3a_9
ref	0	==>	#coq-Smallstep-7cf9375cc810cd6cb65186f6ede01686
ref	0	n₁	#coq-Smallstep-n1_3a_11
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	t₂	#coq-Smallstep-t2_3a_10
ref	0	==>	#coq-Smallstep-7cf9375cc810cd6cb65186f6ede01686
ref	0	n₂	#coq-Smallstep-n2_3a_12
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Smallstep-P
ref	0	t₁	#coq-Smallstep-t1_3a_9
ref	0	t₂	#coq-Smallstep-t2_3a_10
ref	0	==>	#coq-Smallstep-7cf9375cc810cd6cb65186f6ede01686
ref	0	(	#coq-Smallstep-7cf9375cc810cd6cb65186f6ede01686
ref	0	n₁	#coq-Smallstep-n1_3a_11
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	n₂	#coq-Smallstep-n2_3a_12
ref	0	)	#coq-Smallstep-7cf9375cc810cd6cb65186f6ede01686
def	0	"	coq-Smallstep-7cf9375cc810cd6cb65186f6ede01686
ref	0	eval	@Smallstep
def	0	SimpleArith1	coq-Smallstep-SimpleArith1
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	step	coq-Smallstep-SimpleArith1_2e_step
ref	0	tm	#coq-Smallstep-tm
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tm	#coq-Smallstep-tm
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	ST_PCC	coq-Smallstep-SimpleArith1_2e_ST_PCC
def	0	n₁	coq-Smallstep-n1_3a_15
def	0	n₂	coq-Smallstep-n2_3a_16
ref	0	P	#coq-Smallstep-P
ref	0	C	#coq-Smallstep-C
ref	0	n₁	#coq-Smallstep-n1_3a_15
ref	0	C	#coq-Smallstep-C
ref	0	n₂	#coq-Smallstep-n2_3a_16
ref	0	-->	#coq-Smallstep-SimpleArith1_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	C	#coq-Smallstep-C
ref	0	n₁	#coq-Smallstep-n1_3a_15
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	n₂	#coq-Smallstep-n2_3a_16
def	0	ST_P₁	coq-Smallstep-SimpleArith1_2e_ST_P1
def	0	t₁	coq-Smallstep-t1_3a_17
def	0	t₁'	coq-Smallstep-t1_27__3a_18
def	0	t₂	coq-Smallstep-t2_3a_19
ref	0	t₁	#coq-Smallstep-t1_3a_17
ref	0	-->	#coq-Smallstep-SimpleArith1_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	t₁'	#coq-Smallstep-t1_27__3a_18
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Smallstep-P
ref	0	t₁	#coq-Smallstep-t1_3a_17
ref	0	t₂	#coq-Smallstep-t2_3a_19
ref	0	-->	#coq-Smallstep-SimpleArith1_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	P	#coq-Smallstep-P
ref	0	t₁'	#coq-Smallstep-t1_27__3a_18
ref	0	t₂	#coq-Smallstep-t2_3a_19
def	0	ST_P₂	coq-Smallstep-SimpleArith1_2e_ST_P2
def	0	n₁	coq-Smallstep-n1_3a_20
def	0	t₂	coq-Smallstep-t2_3a_21
def	0	t₂'	coq-Smallstep-t2_27__3a_22
ref	0	t₂	#coq-Smallstep-t2_3a_21
ref	0	-->	#coq-Smallstep-SimpleArith1_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	t₂'	#coq-Smallstep-t2_27__3a_22
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Smallstep-P
ref	0	C	#coq-Smallstep-C
ref	0	n₁	#coq-Smallstep-n1_3a_20
ref	0	t₂	#coq-Smallstep-t2_3a_21
ref	0	-->	#coq-Smallstep-SimpleArith1_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	P	#coq-Smallstep-P
ref	0	C	#coq-Smallstep-C
ref	0	n₁	#coq-Smallstep-n1_3a_20
ref	0	t₂'	#coq-Smallstep-t2_27__3a_22
def	0	"	coq-Smallstep-SimpleArith1_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	step	@Smallstep
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	test_step_1	coq-Smallstep-SimpleArith1_2e_test_step_1
ref	0	P	#coq-Smallstep-P
ref	0	P	#coq-Smallstep-P
ref	0	C	#coq-Smallstep-C
ref	0	C	#coq-Smallstep-C
ref	0	P	#coq-Smallstep-P
ref	0	C	#coq-Smallstep-C
ref	0	C	#coq-Smallstep-C
ref	0	-->	#coq-Smallstep-SimpleArith1_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	P	#coq-Smallstep-P
ref	0	C	#coq-Smallstep-C
ref	0	P	#coq-Smallstep-P
ref	0	C	#coq-Smallstep-C
ref	0	C	#coq-Smallstep-C
ref	0	ST_P₁	#coq-Smallstep-SimpleArith1_2e_ST_P1
ref	0	ST_PCC	#coq-Smallstep-SimpleArith1_2e_ST_PCC
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	test_step_2	coq-Smallstep-SimpleArith1_2e_test_step_2
ref	0	P	#coq-Smallstep-P
ref	0	C	#coq-Smallstep-C
ref	0	P	#coq-Smallstep-P
ref	0	C	#coq-Smallstep-C
ref	0	P	#coq-Smallstep-P
ref	0	C	#coq-Smallstep-C
ref	0	C	#coq-Smallstep-C
ref	0	-->	#coq-Smallstep-SimpleArith1_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	P	#coq-Smallstep-P
ref	0	C	#coq-Smallstep-C
ref	0	P	#coq-Smallstep-P
ref	0	C	#coq-Smallstep-C
ref	0	C	#coq-Smallstep-C
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
ref	0	SimpleArith1	#coq-Smallstep-SimpleArith1
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	relation	coq-Smallstep-relation
def	0	X	coq-Smallstep-X_3a_23
ref	0	X	#coq-Smallstep-X_3a_23
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	X	#coq-Smallstep-X_3a_23
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	deterministic	coq-Smallstep-deterministic
def	0	X	coq-Smallstep-X_3a_24
def	0	R	coq-Smallstep-R_3a_25
ref	0	relation	#coq-Smallstep-relation
ref	0	X	#coq-Smallstep-X_3a_24
def	0	x	coq-Smallstep-x_3a_26
def	0	y₁	coq-Smallstep-y1_3a_27
def	0	y₂	coq-Smallstep-y2_3a_28
ref	0	X	#coq-Smallstep-X_3a_24
ref	0	R	#coq-Smallstep-R_3a_25
ref	0	x	#coq-Smallstep-x_3a_26
ref	0	y₁	#coq-Smallstep-y1_3a_27
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-Smallstep-R_3a_25
ref	0	x	#coq-Smallstep-x_3a_26
ref	0	y₂	#coq-Smallstep-y2_3a_28
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	y₁	#coq-Smallstep-y1_3a_27
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y₂	#coq-Smallstep-y2_3a_28
def	0	SimpleArith2	coq-Smallstep-SimpleArith2
ref	0	SimpleArith1	#coq-Smallstep-SimpleArith1
def	0	step_deterministic	coq-Smallstep-SimpleArith2_2e_step_deterministic
ref	0	deterministic	#coq-Smallstep-deterministic
ref	0	step	#coq-Smallstep-SimpleArith1_2e_step
ref	0	deterministic	#coq-Smallstep-deterministic
ref	0	SimpleArith2	#coq-Smallstep-SimpleArith2
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	SimpleArith3	coq-Smallstep-SimpleArith3
ref	0	SimpleArith1	#coq-Smallstep-SimpleArith1
def	0	step_deterministic_alt	coq-Smallstep-SimpleArith3_2e_step_deterministic_alt
ref	0	deterministic	#coq-Smallstep-deterministic
ref	0	step	#coq-Smallstep-SimpleArith1_2e_step
ref	0	SimpleArith3	#coq-Smallstep-SimpleArith3
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	value	coq-Smallstep-value
ref	0	tm	#coq-Smallstep-tm
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	v_C	coq-Smallstep-v_C
def	0	n	coq-Smallstep-n_3a_31
ref	0	value	@Smallstep
ref	0	C	#coq-Smallstep-C
ref	0	n	#coq-Smallstep-n_3a_31
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
def	0	step	coq-Smallstep-step
ref	0	tm	#coq-Smallstep-tm
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tm	#coq-Smallstep-tm
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	ST_PCC	coq-Smallstep-ST_PCC
def	0	n₁	coq-Smallstep-n1_3a_34
def	0	n₂	coq-Smallstep-n2_3a_35
ref	0	P	#coq-Smallstep-P
ref	0	C	#coq-Smallstep-C
ref	0	n₁	#coq-Smallstep-n1_3a_34
ref	0	C	#coq-Smallstep-C
ref	0	n₂	#coq-Smallstep-n2_3a_35
ref	0	-->	#coq-Smallstep-_3a__3a__3a_x__27_--_3e__27__x
ref	0	C	#coq-Smallstep-C
ref	0	n₁	#coq-Smallstep-n1_3a_34
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	n₂	#coq-Smallstep-n2_3a_35
def	0	ST_P₁	coq-Smallstep-ST_P1
def	0	t₁	coq-Smallstep-t1_3a_36
def	0	t₁'	coq-Smallstep-t1_27__3a_37
def	0	t₂	coq-Smallstep-t2_3a_38
ref	0	t₁	#coq-Smallstep-t1_3a_36
ref	0	-->	#coq-Smallstep-_3a__3a__3a_x__27_--_3e__27__x
ref	0	t₁'	#coq-Smallstep-t1_27__3a_37
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Smallstep-P
ref	0	t₁	#coq-Smallstep-t1_3a_36
ref	0	t₂	#coq-Smallstep-t2_3a_38
ref	0	-->	#coq-Smallstep-_3a__3a__3a_x__27_--_3e__27__x
ref	0	P	#coq-Smallstep-P
ref	0	t₁'	#coq-Smallstep-t1_27__3a_37
ref	0	t₂	#coq-Smallstep-t2_3a_38
def	0	ST_P₂	coq-Smallstep-ST_P2
def	0	v₁	coq-Smallstep-v1_3a_39
def	0	t₂	coq-Smallstep-t2_3a_40
def	0	t₂'	coq-Smallstep-t2_27__3a_41
ref	0	value	#coq-Smallstep-value
ref	0	v₁	#coq-Smallstep-v1_3a_39
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	t₂	#coq-Smallstep-t2_3a_40
ref	0	-->	#coq-Smallstep-_3a__3a__3a_x__27_--_3e__27__x
ref	0	t₂'	#coq-Smallstep-t2_27__3a_41
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Smallstep-P
ref	0	v₁	#coq-Smallstep-v1_3a_39
ref	0	t₂	#coq-Smallstep-t2_3a_40
ref	0	-->	#coq-Smallstep-_3a__3a__3a_x__27_--_3e__27__x
ref	0	P	#coq-Smallstep-P
ref	0	v₁	#coq-Smallstep-v1_3a_39
ref	0	t₂'	#coq-Smallstep-t2_27__3a_41
def	0	"	coq-Smallstep-_3a__3a__3a_x__27_--_3e__27__x
ref	0	step	@Smallstep
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
def	0	step_deterministic	coq-Smallstep-step_deterministic
ref	0	deterministic	#coq-Smallstep-deterministic
ref	0	step	#coq-Smallstep-step
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
def	0	strong_progress	coq-Smallstep-strong_progress
def	0	t	coq-Smallstep-t_3a_42
ref	0	value	#coq-Smallstep-value
ref	0	t	#coq-Smallstep-t_3a_42
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	t'	coq-Smallstep-t_27__3a_43
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	t	#coq-Smallstep-t_3a_42
ref	0	-->	#coq-Smallstep-_3a__3a__3a_x__27_--_3e__27__x
ref	0	t'	#coq-Smallstep-t_27__3a_43
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	v_C	#coq-Smallstep-v_C
ref	0	C	#coq-Smallstep-C
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	ST_PCC	#coq-Smallstep-ST_PCC
ref	0	P	#coq-Smallstep-P
ref	0	ST_P₂	#coq-Smallstep-ST_P2
ref	0	P	#coq-Smallstep-P
ref	0	ST_P₁	#coq-Smallstep-ST_P1
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
def	0	normal_form	coq-Smallstep-normal_form
def	0	X	coq-Smallstep-X_3a_44
def	0	R	coq-Smallstep-R_3a_45
ref	0	relation	#coq-Smallstep-relation
ref	0	X	#coq-Smallstep-X_3a_44
def	0	t	coq-Smallstep-t_3a_46
ref	0	X	#coq-Smallstep-X_3a_44
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	t'	coq-Smallstep-t_27__3a_47
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	R	#coq-Smallstep-R_3a_45
ref	0	t	#coq-Smallstep-t_3a_46
ref	0	t'	#coq-Smallstep-t_27__3a_47
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
def	0	value_is_nf	coq-Smallstep-value_is_nf
def	0	v	coq-Smallstep-v_3a_48
ref	0	value	#coq-Smallstep-value
ref	0	v	#coq-Smallstep-v_3a_48
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	normal_form	#coq-Smallstep-normal_form
ref	0	step	#coq-Smallstep-step
ref	0	v	#coq-Smallstep-v_3a_48
ref	0	normal_form	#coq-Smallstep-normal_form
def	0	nf_is_value	coq-Smallstep-nf_is_value
def	0	t	coq-Smallstep-t_3a_49
ref	0	normal_form	#coq-Smallstep-normal_form
ref	0	step	#coq-Smallstep-step
ref	0	t	#coq-Smallstep-t_3a_49
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	value	#coq-Smallstep-value
ref	0	t	#coq-Smallstep-t_3a_49
ref	0	normal_form	#coq-Smallstep-normal_form
ref	0	value	#coq-Smallstep-value
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	t'	coq-Smallstep-t_27__3a_50
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	-->	#coq-Smallstep-_3a__3a__3a_x__27_--_3e__27__x
ref	0	t'	#coq-Smallstep-t_27__3a_50
ref	0	strong_progress	#coq-Smallstep-strong_progress
def	0	nf_same_as_value	coq-Smallstep-nf_same_as_value
def	0	t	coq-Smallstep-t_3a_52
ref	0	normal_form	#coq-Smallstep-normal_form
ref	0	step	#coq-Smallstep-step
ref	0	t	#coq-Smallstep-t_3a_52
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	value	#coq-Smallstep-value
ref	0	t	#coq-Smallstep-t_3a_52
ref	0	nf_is_value	#coq-Smallstep-nf_is_value
ref	0	value_is_nf	#coq-Smallstep-value_is_nf
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
def	0	Temp1	coq-Smallstep-Temp1
def	0	value	coq-Smallstep-Temp1_2e_value
ref	0	tm	#coq-Smallstep-tm
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	v_C	coq-Smallstep-Temp1_2e_v_C
def	0	n	coq-Smallstep-n_3a_55
ref	0	value	@Smallstep
ref	0	C	#coq-Smallstep-C
ref	0	n	#coq-Smallstep-n_3a_55
def	0	v_funny	coq-Smallstep-Temp1_2e_v_funny
def	0	t₁	coq-Smallstep-t1_3a_56
def	0	n	coq-Smallstep-n_3a_57
ref	0	value	@Smallstep
ref	0	P	#coq-Smallstep-P
ref	0	t₁	#coq-Smallstep-t1_3a_56
ref	0	C	#coq-Smallstep-C
ref	0	n	#coq-Smallstep-n_3a_57
def	0	step	coq-Smallstep-Temp1_2e_step
ref	0	tm	#coq-Smallstep-tm
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tm	#coq-Smallstep-tm
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	ST_PCC	coq-Smallstep-Temp1_2e_ST_PCC
def	0	n₁	coq-Smallstep-n1_3a_60
def	0	n₂	coq-Smallstep-n2_3a_61
ref	0	P	#coq-Smallstep-P
ref	0	C	#coq-Smallstep-C
ref	0	n₁	#coq-Smallstep-n1_3a_60
ref	0	C	#coq-Smallstep-C
ref	0	n₂	#coq-Smallstep-n2_3a_61
ref	0	-->	#coq-Smallstep-Temp1_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	C	#coq-Smallstep-C
ref	0	n₁	#coq-Smallstep-n1_3a_60
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	n₂	#coq-Smallstep-n2_3a_61
def	0	ST_P₁	coq-Smallstep-Temp1_2e_ST_P1
def	0	t₁	coq-Smallstep-t1_3a_62
def	0	t₁'	coq-Smallstep-t1_27__3a_63
def	0	t₂	coq-Smallstep-t2_3a_64
ref	0	t₁	#coq-Smallstep-t1_3a_62
ref	0	-->	#coq-Smallstep-Temp1_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	t₁'	#coq-Smallstep-t1_27__3a_63
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Smallstep-P
ref	0	t₁	#coq-Smallstep-t1_3a_62
ref	0	t₂	#coq-Smallstep-t2_3a_64
ref	0	-->	#coq-Smallstep-Temp1_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	P	#coq-Smallstep-P
ref	0	t₁'	#coq-Smallstep-t1_27__3a_63
ref	0	t₂	#coq-Smallstep-t2_3a_64
def	0	ST_P₂	coq-Smallstep-Temp1_2e_ST_P2
def	0	v₁	coq-Smallstep-v1_3a_65
def	0	t₂	coq-Smallstep-t2_3a_66
def	0	t₂'	coq-Smallstep-t2_27__3a_67
ref	0	value	#coq-Smallstep-Temp1_2e_value
ref	0	v₁	#coq-Smallstep-v1_3a_65
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	t₂	#coq-Smallstep-t2_3a_66
ref	0	-->	#coq-Smallstep-Temp1_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	t₂'	#coq-Smallstep-t2_27__3a_67
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Smallstep-P
ref	0	v₁	#coq-Smallstep-v1_3a_65
ref	0	t₂	#coq-Smallstep-t2_3a_66
ref	0	-->	#coq-Smallstep-Temp1_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	P	#coq-Smallstep-P
ref	0	v₁	#coq-Smallstep-v1_3a_65
ref	0	t₂'	#coq-Smallstep-t2_27__3a_67
def	0	"	coq-Smallstep-Temp1_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	step	@Smallstep
def	0	value_not_same_as_normal_form	coq-Smallstep-Temp1_2e_value_not_same_as_normal_form
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	v	coq-Smallstep-v_3a_68
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	value	#coq-Smallstep-Temp1_2e_value
ref	0	v	#coq-Smallstep-v_3a_68
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	normal_form	#coq-Smallstep-normal_form
ref	0	step	#coq-Smallstep-Temp1_2e_step
ref	0	v	#coq-Smallstep-v_3a_68
ref	0	Temp1	#coq-Smallstep-Temp1
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
def	0	Temp2	coq-Smallstep-Temp2
def	0	value	coq-Smallstep-Temp2_2e_value
ref	0	tm	#coq-Smallstep-tm
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	v_C	coq-Smallstep-Temp2_2e_v_C
def	0	n	coq-Smallstep-n_3a_71
ref	0	value	@Smallstep
ref	0	C	#coq-Smallstep-C
ref	0	n	#coq-Smallstep-n_3a_71
def	0	step	coq-Smallstep-Temp2_2e_step
ref	0	tm	#coq-Smallstep-tm
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tm	#coq-Smallstep-tm
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	ST_Funny	coq-Smallstep-Temp2_2e_ST_Funny
def	0	n	coq-Smallstep-n_3a_74
ref	0	C	#coq-Smallstep-C
ref	0	n	#coq-Smallstep-n_3a_74
ref	0	-->	#coq-Smallstep-Temp2_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	P	#coq-Smallstep-P
ref	0	C	#coq-Smallstep-C
ref	0	n	#coq-Smallstep-n_3a_74
ref	0	C	#coq-Smallstep-C
def	0	ST_PCC	coq-Smallstep-Temp2_2e_ST_PCC
def	0	n₁	coq-Smallstep-n1_3a_75
def	0	n₂	coq-Smallstep-n2_3a_76
ref	0	P	#coq-Smallstep-P
ref	0	C	#coq-Smallstep-C
ref	0	n₁	#coq-Smallstep-n1_3a_75
ref	0	C	#coq-Smallstep-C
ref	0	n₂	#coq-Smallstep-n2_3a_76
ref	0	-->	#coq-Smallstep-Temp2_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	C	#coq-Smallstep-C
ref	0	n₁	#coq-Smallstep-n1_3a_75
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	n₂	#coq-Smallstep-n2_3a_76
def	0	ST_P₁	coq-Smallstep-Temp2_2e_ST_P1
def	0	t₁	coq-Smallstep-t1_3a_77
def	0	t₁'	coq-Smallstep-t1_27__3a_78
def	0	t₂	coq-Smallstep-t2_3a_79
ref	0	t₁	#coq-Smallstep-t1_3a_77
ref	0	-->	#coq-Smallstep-Temp2_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	t₁'	#coq-Smallstep-t1_27__3a_78
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Smallstep-P
ref	0	t₁	#coq-Smallstep-t1_3a_77
ref	0	t₂	#coq-Smallstep-t2_3a_79
ref	0	-->	#coq-Smallstep-Temp2_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	P	#coq-Smallstep-P
ref	0	t₁'	#coq-Smallstep-t1_27__3a_78
ref	0	t₂	#coq-Smallstep-t2_3a_79
def	0	ST_P₂	coq-Smallstep-Temp2_2e_ST_P2
def	0	v₁	coq-Smallstep-v1_3a_80
def	0	t₂	coq-Smallstep-t2_3a_81
def	0	t₂'	coq-Smallstep-t2_27__3a_82
ref	0	value	#coq-Smallstep-Temp2_2e_value
ref	0	v₁	#coq-Smallstep-v1_3a_80
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	t₂	#coq-Smallstep-t2_3a_81
ref	0	-->	#coq-Smallstep-Temp2_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	t₂'	#coq-Smallstep-t2_27__3a_82
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Smallstep-P
ref	0	v₁	#coq-Smallstep-v1_3a_80
ref	0	t₂	#coq-Smallstep-t2_3a_81
ref	0	-->	#coq-Smallstep-Temp2_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	P	#coq-Smallstep-P
ref	0	v₁	#coq-Smallstep-v1_3a_80
ref	0	t₂'	#coq-Smallstep-t2_27__3a_82
def	0	"	coq-Smallstep-Temp2_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	step	@Smallstep
def	0	value_not_same_as_normal_form	coq-Smallstep-Temp2_2e_value_not_same_as_normal_form
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	v	coq-Smallstep-v_3a_83
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	value	#coq-Smallstep-Temp2_2e_value
ref	0	v	#coq-Smallstep-v_3a_83
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	normal_form	#coq-Smallstep-normal_form
ref	0	step	#coq-Smallstep-Temp2_2e_step
ref	0	v	#coq-Smallstep-v_3a_83
ref	0	Temp2	#coq-Smallstep-Temp2
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
def	0	Temp3	coq-Smallstep-Temp3
def	0	value	coq-Smallstep-Temp3_2e_value
ref	0	tm	#coq-Smallstep-tm
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	v_C	coq-Smallstep-Temp3_2e_v_C
def	0	n	coq-Smallstep-n_3a_86
ref	0	value	@Smallstep
ref	0	C	#coq-Smallstep-C
ref	0	n	#coq-Smallstep-n_3a_86
def	0	step	coq-Smallstep-Temp3_2e_step
ref	0	tm	#coq-Smallstep-tm
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tm	#coq-Smallstep-tm
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	ST_PCC	coq-Smallstep-Temp3_2e_ST_PCC
def	0	n₁	coq-Smallstep-n1_3a_89
def	0	n₂	coq-Smallstep-n2_3a_90
ref	0	P	#coq-Smallstep-P
ref	0	C	#coq-Smallstep-C
ref	0	n₁	#coq-Smallstep-n1_3a_89
ref	0	C	#coq-Smallstep-C
ref	0	n₂	#coq-Smallstep-n2_3a_90
ref	0	-->	#coq-Smallstep-Temp3_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	C	#coq-Smallstep-C
ref	0	n₁	#coq-Smallstep-n1_3a_89
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	n₂	#coq-Smallstep-n2_3a_90
def	0	ST_P₁	coq-Smallstep-Temp3_2e_ST_P1
def	0	t₁	coq-Smallstep-t1_3a_91
def	0	t₁'	coq-Smallstep-t1_27__3a_92
def	0	t₂	coq-Smallstep-t2_3a_93
ref	0	t₁	#coq-Smallstep-t1_3a_91
ref	0	-->	#coq-Smallstep-Temp3_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	t₁'	#coq-Smallstep-t1_27__3a_92
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Smallstep-P
ref	0	t₁	#coq-Smallstep-t1_3a_91
ref	0	t₂	#coq-Smallstep-t2_3a_93
ref	0	-->	#coq-Smallstep-Temp3_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	P	#coq-Smallstep-P
ref	0	t₁'	#coq-Smallstep-t1_27__3a_92
ref	0	t₂	#coq-Smallstep-t2_3a_93
def	0	"	coq-Smallstep-Temp3_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	step	@Smallstep
"#

/-- Links of the Coq block `(links := 22)`. -/
def b22 : String := r#"
def	0	value_not_same_as_normal_form	coq-Smallstep-Temp3_2e_value_not_same_as_normal_form
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	t	coq-Smallstep-t_3a_94
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	value	#coq-Smallstep-Temp3_2e_value
ref	0	t	#coq-Smallstep-t_3a_94
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	normal_form	#coq-Smallstep-normal_form
ref	0	step	#coq-Smallstep-Temp3_2e_step
ref	0	t	#coq-Smallstep-t_3a_94
ref	0	Temp3	#coq-Smallstep-Temp3
"#

/-- Links of the Coq block `(links := 23)`. -/
def b23 : String := r#"
def	0	Temp4	coq-Smallstep-Temp4
"#

/-- Links of the Coq block `(links := 24)`. -/
def b24 : String := r#"
def	0	tm	coq-Smallstep-Temp4_2e_tm
def	0	tru	coq-Smallstep-Temp4_2e_tru
ref	0	tm	@Smallstep
def	0	fls	coq-Smallstep-Temp4_2e_fls
ref	0	tm	@Smallstep
def	0	test	coq-Smallstep-Temp4_2e_test
ref	0	tm	@Smallstep
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tm	@Smallstep
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tm	@Smallstep
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tm	@Smallstep
def	0	value	coq-Smallstep-Temp4_2e_value
ref	0	tm	#coq-Smallstep-Temp4_2e_tm
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	v_tru	coq-Smallstep-Temp4_2e_v_tru
ref	0	value	@Smallstep
ref	0	tru	#coq-Smallstep-Temp4_2e_tru
def	0	v_fls	coq-Smallstep-Temp4_2e_v_fls
ref	0	value	@Smallstep
ref	0	fls	#coq-Smallstep-Temp4_2e_fls
def	0	step	coq-Smallstep-Temp4_2e_step
ref	0	tm	#coq-Smallstep-Temp4_2e_tm
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tm	#coq-Smallstep-Temp4_2e_tm
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	ST_IfTrue	coq-Smallstep-Temp4_2e_ST_IfTrue
def	0	t₁	coq-Smallstep-t1_3a_101
def	0	t₂	coq-Smallstep-t2_3a_102
ref	0	test	#coq-Smallstep-Temp4_2e_test
ref	0	tru	#coq-Smallstep-Temp4_2e_tru
ref	0	t₁	#coq-Smallstep-t1_3a_101
ref	0	t₂	#coq-Smallstep-t2_3a_102
ref	0	-->	#coq-Smallstep-Temp4_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	t₁	#coq-Smallstep-t1_3a_101
def	0	ST_IfFalse	coq-Smallstep-Temp4_2e_ST_IfFalse
def	0	t₁	coq-Smallstep-t1_3a_103
def	0	t₂	coq-Smallstep-t2_3a_104
ref	0	test	#coq-Smallstep-Temp4_2e_test
ref	0	fls	#coq-Smallstep-Temp4_2e_fls
ref	0	t₁	#coq-Smallstep-t1_3a_103
ref	0	t₂	#coq-Smallstep-t2_3a_104
ref	0	-->	#coq-Smallstep-Temp4_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	t₂	#coq-Smallstep-t2_3a_104
def	0	ST_If	coq-Smallstep-Temp4_2e_ST_If
def	0	t₁	coq-Smallstep-t1_3a_105
def	0	t₁'	coq-Smallstep-t1_27__3a_106
def	0	t₂	coq-Smallstep-t2_3a_107
def	0	t₃	coq-Smallstep-t3_3a_108
ref	0	t₁	#coq-Smallstep-t1_3a_105
ref	0	-->	#coq-Smallstep-Temp4_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	t₁'	#coq-Smallstep-t1_27__3a_106
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	test	#coq-Smallstep-Temp4_2e_test
ref	0	t₁	#coq-Smallstep-t1_3a_105
ref	0	t₂	#coq-Smallstep-t2_3a_107
ref	0	t₃	#coq-Smallstep-t3_3a_108
ref	0	-->	#coq-Smallstep-Temp4_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	test	#coq-Smallstep-Temp4_2e_test
ref	0	t₁'	#coq-Smallstep-t1_27__3a_106
ref	0	t₂	#coq-Smallstep-t2_3a_107
ref	0	t₃	#coq-Smallstep-t3_3a_108
def	0	"	coq-Smallstep-Temp4_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	step	@Smallstep
"#

/-- Links of the Coq block `(links := 25)`. -/
def b25 : String := r#"
def	0	bool_step_prop1	coq-Smallstep-Temp4_2e_bool_step_prop1
ref	0	fls	#coq-Smallstep-Temp4_2e_fls
ref	0	-->	#coq-Smallstep-Temp4_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	fls	#coq-Smallstep-Temp4_2e_fls
def	0	bool_step_prop2	coq-Smallstep-Temp4_2e_bool_step_prop2
ref	0	test	#coq-Smallstep-Temp4_2e_test
ref	0	tru	#coq-Smallstep-Temp4_2e_tru
ref	0	test	#coq-Smallstep-Temp4_2e_test
ref	0	tru	#coq-Smallstep-Temp4_2e_tru
ref	0	tru	#coq-Smallstep-Temp4_2e_tru
ref	0	tru	#coq-Smallstep-Temp4_2e_tru
ref	0	test	#coq-Smallstep-Temp4_2e_test
ref	0	fls	#coq-Smallstep-Temp4_2e_fls
ref	0	fls	#coq-Smallstep-Temp4_2e_fls
ref	0	fls	#coq-Smallstep-Temp4_2e_fls
ref	0	-->	#coq-Smallstep-Temp4_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	tru	#coq-Smallstep-Temp4_2e_tru
def	0	bool_step_prop3	coq-Smallstep-Temp4_2e_bool_step_prop3
ref	0	test	#coq-Smallstep-Temp4_2e_test
ref	0	test	#coq-Smallstep-Temp4_2e_test
ref	0	tru	#coq-Smallstep-Temp4_2e_tru
ref	0	tru	#coq-Smallstep-Temp4_2e_tru
ref	0	tru	#coq-Smallstep-Temp4_2e_tru
ref	0	test	#coq-Smallstep-Temp4_2e_test
ref	0	tru	#coq-Smallstep-Temp4_2e_tru
ref	0	tru	#coq-Smallstep-Temp4_2e_tru
ref	0	tru	#coq-Smallstep-Temp4_2e_tru
ref	0	fls	#coq-Smallstep-Temp4_2e_fls
ref	0	-->	#coq-Smallstep-Temp4_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	test	#coq-Smallstep-Temp4_2e_test
ref	0	tru	#coq-Smallstep-Temp4_2e_tru
ref	0	test	#coq-Smallstep-Temp4_2e_test
ref	0	tru	#coq-Smallstep-Temp4_2e_tru
ref	0	tru	#coq-Smallstep-Temp4_2e_tru
ref	0	tru	#coq-Smallstep-Temp4_2e_tru
ref	0	fls	#coq-Smallstep-Temp4_2e_fls
def	0	manual_grade_for_smallstep_bools	coq-Smallstep-Temp4_2e_manual_grade_for_smallstep_bools
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
"#

/-- Links of the Coq block `(links := 26)`. -/
def b26 : String := r#"
def	0	strong_progress_bool	coq-Smallstep-Temp4_2e_strong_progress_bool
def	0	t	coq-Smallstep-t_3a_109
ref	0	value	#coq-Smallstep-Temp4_2e_value
ref	0	t	#coq-Smallstep-t_3a_109
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	t'	coq-Smallstep-t_27__3a_110
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	t	#coq-Smallstep-t_3a_109
ref	0	-->	#coq-Smallstep-Temp4_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	t'	#coq-Smallstep-t_27__3a_110
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
"#

/-- Links of the Coq block `(links := 27)`. -/
def b27 : String := r#"
def	0	step_deterministic	coq-Smallstep-Temp4_2e_step_deterministic
ref	0	deterministic	#coq-Smallstep-deterministic
ref	0	step	#coq-Smallstep-Temp4_2e_step
"#

/-- Links of the Coq block `(links := 28)`. -/
def b28 : String := r#"
def	0	Temp5	coq-Smallstep-Temp4_2e_Temp5
"#

/-- Links of the Coq block `(links := 29)`. -/
def b29 : String := r#"
def	0	step	coq-Smallstep-Temp4_2e_Temp5_2e_step
ref	0	tm	#coq-Smallstep-Temp4_2e_tm
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tm	#coq-Smallstep-Temp4_2e_tm
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	ST_IfTrue	coq-Smallstep-Temp4_2e_Temp5_2e_ST_IfTrue
def	0	t₁	coq-Smallstep-t1_3a_113
def	0	t₂	coq-Smallstep-t2_3a_114
ref	0	test	#coq-Smallstep-Temp4_2e_test
ref	0	tru	#coq-Smallstep-Temp4_2e_tru
ref	0	t₁	#coq-Smallstep-t1_3a_113
ref	0	t₂	#coq-Smallstep-t2_3a_114
ref	0	-->	#coq-Smallstep-Temp4_2e_Temp5_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	t₁	#coq-Smallstep-t1_3a_113
def	0	ST_IfFalse	coq-Smallstep-Temp4_2e_Temp5_2e_ST_IfFalse
def	0	t₁	coq-Smallstep-t1_3a_115
def	0	t₂	coq-Smallstep-t2_3a_116
ref	0	test	#coq-Smallstep-Temp4_2e_test
ref	0	fls	#coq-Smallstep-Temp4_2e_fls
ref	0	t₁	#coq-Smallstep-t1_3a_115
ref	0	t₂	#coq-Smallstep-t2_3a_116
ref	0	-->	#coq-Smallstep-Temp4_2e_Temp5_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	t₂	#coq-Smallstep-t2_3a_116
def	0	ST_If	coq-Smallstep-Temp4_2e_Temp5_2e_ST_If
def	0	t₁	coq-Smallstep-t1_3a_117
def	0	t₁'	coq-Smallstep-t1_27__3a_118
def	0	t₂	coq-Smallstep-t2_3a_119
def	0	t₃	coq-Smallstep-t3_3a_120
ref	0	t₁	#coq-Smallstep-t1_3a_117
ref	0	-->	#coq-Smallstep-Temp4_2e_Temp5_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	t₁'	#coq-Smallstep-t1_27__3a_118
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	test	#coq-Smallstep-Temp4_2e_test
ref	0	t₁	#coq-Smallstep-t1_3a_117
ref	0	t₂	#coq-Smallstep-t2_3a_119
ref	0	t₃	#coq-Smallstep-t3_3a_120
ref	0	-->	#coq-Smallstep-Temp4_2e_Temp5_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	test	#coq-Smallstep-Temp4_2e_test
ref	0	t₁'	#coq-Smallstep-t1_27__3a_118
ref	0	t₂	#coq-Smallstep-t2_3a_119
ref	0	t₃	#coq-Smallstep-t3_3a_120
def	0	"	coq-Smallstep-Temp4_2e_Temp5_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	step	@Smallstep
def	0	bool_step_prop4	coq-Smallstep-Temp4_2e_Temp5_2e_bool_step_prop4
ref	0	test	#coq-Smallstep-Temp4_2e_test
ref	0	test	#coq-Smallstep-Temp4_2e_test
ref	0	tru	#coq-Smallstep-Temp4_2e_tru
ref	0	tru	#coq-Smallstep-Temp4_2e_tru
ref	0	tru	#coq-Smallstep-Temp4_2e_tru
ref	0	fls	#coq-Smallstep-Temp4_2e_fls
ref	0	fls	#coq-Smallstep-Temp4_2e_fls
ref	0	-->	#coq-Smallstep-Temp4_2e_Temp5_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	fls	#coq-Smallstep-Temp4_2e_fls
def	0	bool_step_prop4_holds	coq-Smallstep-Temp4_2e_Temp5_2e_bool_step_prop4_holds
ref	0	bool_step_prop4	#coq-Smallstep-Temp4_2e_Temp5_2e_bool_step_prop4
"#

/-- Links of the Coq block `(links := 30)`. -/
def b30 : String := r#"
def	0	manual_grade_for_properties_of_altered_step	coq-Smallstep-Temp4_2e_Temp5_2e_manual_grade_for_properties_of_altered_step
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
"#

/-- Links of the Coq block `(links := 31)`. -/
def b31 : String := r#"
ref	0	Temp5	#coq-Smallstep-Temp4_2e_Temp5
ref	0	Temp4	#coq-Smallstep-Temp4
"#

/-- Links of the Coq block `(links := 32)`. -/
def b32 : String := r#"
def	0	multi	coq-Smallstep-multi
def	0	X	coq-Smallstep-X_3a_121
def	0	R	coq-Smallstep-R_3a_122
ref	0	relation	#coq-Smallstep-relation
ref	0	X	#coq-Smallstep-X_3a_121
ref	0	relation	#coq-Smallstep-relation
def	0	multi_refl	coq-Smallstep-multi_refl
def	0	x	coq-Smallstep-x_3a_125
ref	0	X	#coq-Smallstep-X_3a_121
ref	0	multi	@Smallstep
ref	0	R	#coq-Smallstep-R_3a_122
ref	0	x	#coq-Smallstep-x_3a_125
ref	0	x	#coq-Smallstep-x_3a_125
def	0	multi_step	coq-Smallstep-multi_step
def	0	x	coq-Smallstep-x_3a_126
def	0	y	coq-Smallstep-y_3a_127
def	0	z	coq-Smallstep-z_3a_128
ref	0	X	#coq-Smallstep-X_3a_121
ref	0	R	#coq-Smallstep-R_3a_122
ref	0	x	#coq-Smallstep-x_3a_126
ref	0	y	#coq-Smallstep-y_3a_127
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	multi	@Smallstep
ref	0	R	#coq-Smallstep-R_3a_122
ref	0	y	#coq-Smallstep-y_3a_127
ref	0	z	#coq-Smallstep-z_3a_128
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	multi	@Smallstep
ref	0	R	#coq-Smallstep-R_3a_122
ref	0	x	#coq-Smallstep-x_3a_126
ref	0	z	#coq-Smallstep-z_3a_128
"#

/-- Links of the Coq block `(links := 33)`. -/
def b33 : String := r#"
def	0	"	coq-Smallstep-a781e4b1e2c022f0326182a9bd099911
ref	0	multi	#coq-Smallstep-multi
ref	0	step	#coq-Smallstep-step
"#

/-- Links of the Coq block `(links := 34)`. -/
def b34 : String := r#"
def	0	multi_R	coq-Smallstep-multi_R
def	0	X	coq-Smallstep-X_3a_129
def	0	R	coq-Smallstep-R_3a_130
ref	0	relation	#coq-Smallstep-relation
ref	0	X	#coq-Smallstep-X_3a_129
def	0	x	coq-Smallstep-x_3a_131
def	0	y	coq-Smallstep-y_3a_132
ref	0	X	#coq-Smallstep-X_3a_129
ref	0	R	#coq-Smallstep-R_3a_130
ref	0	x	#coq-Smallstep-x_3a_131
ref	0	y	#coq-Smallstep-y_3a_132
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	multi	#coq-Smallstep-multi
ref	0	R	#coq-Smallstep-R_3a_130
ref	0	x	#coq-Smallstep-x_3a_131
ref	0	y	#coq-Smallstep-y_3a_132
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	multi_refl	#coq-Smallstep-multi_refl
"#

/-- Links of the Coq block `(links := 35)`. -/
def b35 : String := r#"
def	0	multi_trans	coq-Smallstep-multi_trans
def	0	X	coq-Smallstep-X_3a_133
def	0	R	coq-Smallstep-R_3a_134
ref	0	relation	#coq-Smallstep-relation
ref	0	X	#coq-Smallstep-X_3a_133
def	0	x	coq-Smallstep-x_3a_135
def	0	y	coq-Smallstep-y_3a_136
def	0	z	coq-Smallstep-z_3a_137
ref	0	X	#coq-Smallstep-X_3a_133
ref	0	multi	#coq-Smallstep-multi
ref	0	R	#coq-Smallstep-R_3a_134
ref	0	x	#coq-Smallstep-x_3a_135
ref	0	y	#coq-Smallstep-y_3a_136
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	multi	#coq-Smallstep-multi
ref	0	R	#coq-Smallstep-R_3a_134
ref	0	y	#coq-Smallstep-y_3a_136
ref	0	z	#coq-Smallstep-z_3a_137
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	multi	#coq-Smallstep-multi
ref	0	R	#coq-Smallstep-R_3a_134
ref	0	x	#coq-Smallstep-x_3a_135
ref	0	z	#coq-Smallstep-z_3a_137
ref	0	multi_step	#coq-Smallstep-multi_step
"#

/-- Links of the Coq block `(links := 36)`. -/
def b36 : String := r#"
def	0	test_multistep_1	coq-Smallstep-test_multistep_1
ref	0	P	#coq-Smallstep-P
ref	0	P	#coq-Smallstep-P
ref	0	C	#coq-Smallstep-C
ref	0	C	#coq-Smallstep-C
ref	0	P	#coq-Smallstep-P
ref	0	C	#coq-Smallstep-C
ref	0	C	#coq-Smallstep-C
ref	0	-->*	#coq-Smallstep-a781e4b1e2c022f0326182a9bd099911
ref	0	C	#coq-Smallstep-C
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	P	#coq-Smallstep-P
ref	0	C	#coq-Smallstep-C
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	P	#coq-Smallstep-P
ref	0	C	#coq-Smallstep-C
ref	0	C	#coq-Smallstep-C
ref	0	ST_P₁	#coq-Smallstep-ST_P1
ref	0	ST_PCC	#coq-Smallstep-ST_PCC
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	P	#coq-Smallstep-P
ref	0	C	#coq-Smallstep-C
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	C	#coq-Smallstep-C
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	ST_P₂	#coq-Smallstep-ST_P2
ref	0	v_C	#coq-Smallstep-v_C
ref	0	ST_PCC	#coq-Smallstep-ST_PCC
ref	0	multi_R	#coq-Smallstep-multi_R
ref	0	ST_PCC	#coq-Smallstep-ST_PCC
"#

/-- Links of the Coq block `(links := 37)`. -/
def b37 : String := r#"
def	0	test_multistep_1'	coq-Smallstep-test_multistep_1_27_
ref	0	P	#coq-Smallstep-P
ref	0	P	#coq-Smallstep-P
ref	0	C	#coq-Smallstep-C
ref	0	C	#coq-Smallstep-C
ref	0	P	#coq-Smallstep-P
ref	0	C	#coq-Smallstep-C
ref	0	C	#coq-Smallstep-C
ref	0	-->*	#coq-Smallstep-a781e4b1e2c022f0326182a9bd099911
ref	0	C	#coq-Smallstep-C
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	ST_P₁	#coq-Smallstep-ST_P1
ref	0	ST_PCC	#coq-Smallstep-ST_PCC
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	ST_P₂	#coq-Smallstep-ST_P2
ref	0	v_C	#coq-Smallstep-v_C
ref	0	ST_PCC	#coq-Smallstep-ST_PCC
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	ST_PCC	#coq-Smallstep-ST_PCC
ref	0	multi_refl	#coq-Smallstep-multi_refl
"#

/-- Links of the Coq block `(links := 38)`. -/
def b38 : String := r#"
def	0	test_multistep_2	coq-Smallstep-test_multistep_2
ref	0	C	#coq-Smallstep-C
ref	0	-->*	#coq-Smallstep-a781e4b1e2c022f0326182a9bd099911
ref	0	C	#coq-Smallstep-C
"#

/-- Links of the Coq block `(links := 39)`. -/
def b39 : String := r#"
def	0	test_multistep_3	coq-Smallstep-test_multistep_3
ref	0	P	#coq-Smallstep-P
ref	0	C	#coq-Smallstep-C
ref	0	C	#coq-Smallstep-C
ref	0	-->*	#coq-Smallstep-a781e4b1e2c022f0326182a9bd099911
ref	0	P	#coq-Smallstep-P
ref	0	C	#coq-Smallstep-C
ref	0	C	#coq-Smallstep-C
"#

/-- Links of the Coq block `(links := 40)`. -/
def b40 : String := r#"
def	0	test_multistep_4	coq-Smallstep-test_multistep_4
ref	0	P	#coq-Smallstep-P
ref	0	C	#coq-Smallstep-C
ref	0	P	#coq-Smallstep-P
ref	0	C	#coq-Smallstep-C
ref	0	P	#coq-Smallstep-P
ref	0	C	#coq-Smallstep-C
ref	0	C	#coq-Smallstep-C
ref	0	-->*	#coq-Smallstep-a781e4b1e2c022f0326182a9bd099911
ref	0	P	#coq-Smallstep-P
ref	0	C	#coq-Smallstep-C
ref	0	C	#coq-Smallstep-C
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
"#

/-- Links of the Coq block `(links := 41)`. -/
def b41 : String := r#"
def	0	normal_form_of	coq-Smallstep-normal_form_of
def	0	X	coq-Smallstep-X_3a_138
def	0	R	coq-Smallstep-R_3a_139
ref	0	relation	#coq-Smallstep-relation
ref	0	X	#coq-Smallstep-X_3a_138
def	0	t	coq-Smallstep-t_3a_140
def	0	t'	coq-Smallstep-t_27__3a_141
ref	0	X	#coq-Smallstep-X_3a_138
ref	0	multi	#coq-Smallstep-multi
ref	0	R	#coq-Smallstep-R_3a_139
ref	0	t	#coq-Smallstep-t_3a_140
ref	0	t'	#coq-Smallstep-t_27__3a_141
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	normal_form	#coq-Smallstep-normal_form
ref	0	R	#coq-Smallstep-R_3a_139
ref	0	t'	#coq-Smallstep-t_27__3a_141
"#

/-- Links of the Coq block `(links := 42)`. -/
def b42 : String := r#"
def	0	normal_forms_unique	coq-Smallstep-normal_forms_unique
ref	0	deterministic	#coq-Smallstep-deterministic
ref	0	normal_form_of	#coq-Smallstep-normal_form_of
ref	0	step	#coq-Smallstep-step
ref	0	deterministic	#coq-Smallstep-deterministic
ref	0	normal_form_of	#coq-Smallstep-normal_form_of
"#

/-- Links of the Coq block `(links := 43)`. -/
def b43 : String := r#"
def	0	normalizing	coq-Smallstep-normalizing
def	0	X	coq-Smallstep-X_3a_142
def	0	R	coq-Smallstep-R_3a_143
ref	0	relation	#coq-Smallstep-relation
ref	0	X	#coq-Smallstep-X_3a_142
def	0	t	coq-Smallstep-t_3a_144
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	t'	coq-Smallstep-t_27__3a_145
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	normal_form_of	#coq-Smallstep-normal_form_of
ref	0	R	#coq-Smallstep-R_3a_143
ref	0	t	#coq-Smallstep-t_3a_144
ref	0	t'	#coq-Smallstep-t_27__3a_145
"#

/-- Links of the Coq block `(links := 44)`. -/
def b44 : String := r#"
def	0	multistep_congr_1	coq-Smallstep-multistep_congr_1
def	0	t₁	coq-Smallstep-t1_3a_146
def	0	t₁'	coq-Smallstep-t1_27__3a_147
def	0	t₂	coq-Smallstep-t2_3a_148
ref	0	t₁	#coq-Smallstep-t1_3a_146
ref	0	-->*	#coq-Smallstep-a781e4b1e2c022f0326182a9bd099911
ref	0	t₁'	#coq-Smallstep-t1_27__3a_147
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Smallstep-P
ref	0	t₁	#coq-Smallstep-t1_3a_146
ref	0	t₂	#coq-Smallstep-t2_3a_148
ref	0	-->*	#coq-Smallstep-a781e4b1e2c022f0326182a9bd099911
ref	0	P	#coq-Smallstep-P
ref	0	t₁'	#coq-Smallstep-t1_27__3a_147
ref	0	t₂	#coq-Smallstep-t2_3a_148
ref	0	multi_refl	#coq-Smallstep-multi_refl
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	P	#coq-Smallstep-P
ref	0	ST_P₁	#coq-Smallstep-ST_P1
"#

/-- Links of the Coq block `(links := 45)`. -/
def b45 : String := r#"
def	0	multistep_congr_2	coq-Smallstep-multistep_congr_2
def	0	v₁	coq-Smallstep-v1_3a_149
def	0	t₂	coq-Smallstep-t2_3a_150
def	0	t₂'	coq-Smallstep-t2_27__3a_151
ref	0	value	#coq-Smallstep-value
ref	0	v₁	#coq-Smallstep-v1_3a_149
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	t₂	#coq-Smallstep-t2_3a_150
ref	0	-->*	#coq-Smallstep-a781e4b1e2c022f0326182a9bd099911
ref	0	t₂'	#coq-Smallstep-t2_27__3a_151
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Smallstep-P
ref	0	v₁	#coq-Smallstep-v1_3a_149
ref	0	t₂	#coq-Smallstep-t2_3a_150
ref	0	-->*	#coq-Smallstep-a781e4b1e2c022f0326182a9bd099911
ref	0	P	#coq-Smallstep-P
ref	0	v₁	#coq-Smallstep-v1_3a_149
ref	0	t₂'	#coq-Smallstep-t2_27__3a_151
"#

/-- Links of the Coq block `(links := 46)`. -/
def b46 : String := r#"
def	0	step_normalizing	coq-Smallstep-step_normalizing
ref	0	normalizing	#coq-Smallstep-normalizing
ref	0	step	#coq-Smallstep-step
ref	0	normalizing	#coq-Smallstep-normalizing
ref	0	C	#coq-Smallstep-C
ref	0	multi_refl	#coq-Smallstep-multi_refl
ref	0	nf_same_as_value	#coq-Smallstep-nf_same_as_value
ref	0	v_C	#coq-Smallstep-v_C
ref	0	nf_same_as_value	#coq-Smallstep-nf_same_as_value
ref	0	nf_same_as_value	#coq-Smallstep-nf_same_as_value
ref	0	C	#coq-Smallstep-C
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	multi_trans	#coq-Smallstep-multi_trans
ref	0	P	#coq-Smallstep-P
ref	0	C	#coq-Smallstep-C
ref	0	multistep_congr_1	#coq-Smallstep-multistep_congr_1
ref	0	multi_trans	#coq-Smallstep-multi_trans
ref	0	P	#coq-Smallstep-P
ref	0	C	#coq-Smallstep-C
ref	0	C	#coq-Smallstep-C
ref	0	multistep_congr_2	#coq-Smallstep-multistep_congr_2
ref	0	v_C	#coq-Smallstep-v_C
ref	0	multi_R	#coq-Smallstep-multi_R
ref	0	ST_PCC	#coq-Smallstep-ST_PCC
ref	0	nf_same_as_value	#coq-Smallstep-nf_same_as_value
ref	0	v_C	#coq-Smallstep-v_C
"#

/-- Links of the Coq block `(links := 47)`. -/
def b47 : String := r#"
def	0	eval__multistep	coq-Smallstep-eval__multistep
def	0	t	coq-Smallstep-t_3a_152
def	0	n	coq-Smallstep-n_3a_153
ref	0	t	#coq-Smallstep-t_3a_152
ref	0	==>	#coq-Smallstep-7cf9375cc810cd6cb65186f6ede01686
ref	0	n	#coq-Smallstep-n_3a_153
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	t	#coq-Smallstep-t_3a_152
ref	0	-->*	#coq-Smallstep-a781e4b1e2c022f0326182a9bd099911
ref	0	C	#coq-Smallstep-C
ref	0	n	#coq-Smallstep-n_3a_153
"#

/-- Links of the Coq block `(links := 48)`. -/
def b48 : String := r#"
def	0	manual_grade_for_eval__multistep_inf	coq-Smallstep-manual_grade_for_eval__multistep_inf
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
"#

/-- Links of the Coq block `(links := 49)`. -/
def b49 : String := r#"
def	0	step__eval	coq-Smallstep-step__eval
def	0	t	coq-Smallstep-t_3a_154
def	0	t'	coq-Smallstep-t_27__3a_155
def	0	n	coq-Smallstep-n_3a_156
ref	0	t	#coq-Smallstep-t_3a_154
ref	0	-->	#coq-Smallstep-_3a__3a__3a_x__27_--_3e__27__x
ref	0	t'	#coq-Smallstep-t_27__3a_155
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	t'	#coq-Smallstep-t_27__3a_155
ref	0	==>	#coq-Smallstep-7cf9375cc810cd6cb65186f6ede01686
ref	0	n	#coq-Smallstep-n_3a_156
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	t	#coq-Smallstep-t_3a_154
ref	0	==>	#coq-Smallstep-7cf9375cc810cd6cb65186f6ede01686
ref	0	n	#coq-Smallstep-n_3a_156
"#

/-- Links of the Coq block `(links := 50)`. -/
def b50 : String := r#"
def	0	multistep__eval	coq-Smallstep-multistep__eval
def	0	t	coq-Smallstep-t_3a_157
def	0	t'	coq-Smallstep-t_27__3a_158
ref	0	normal_form_of	#coq-Smallstep-normal_form_of
ref	0	step	#coq-Smallstep-step
ref	0	t	#coq-Smallstep-t_3a_157
ref	0	t'	#coq-Smallstep-t_27__3a_158
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	n	coq-Smallstep-n_3a_159
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	t'	#coq-Smallstep-t_27__3a_158
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	C	#coq-Smallstep-C
ref	0	n	#coq-Smallstep-n_3a_159
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	t	#coq-Smallstep-t_3a_157
ref	0	==>	#coq-Smallstep-7cf9375cc810cd6cb65186f6ede01686
ref	0	n	#coq-Smallstep-n_3a_159
"#

/-- Links of the Coq block `(links := 51)`. -/
def b51 : String := r#"
def	0	evalF_eval	coq-Smallstep-evalF_eval
def	0	t	coq-Smallstep-t_3a_160
def	0	n	coq-Smallstep-n_3a_161
ref	0	evalF	#coq-Smallstep-evalF
ref	0	t	#coq-Smallstep-t_3a_160
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Smallstep-n_3a_161
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	t	#coq-Smallstep-t_3a_160
ref	0	==>	#coq-Smallstep-7cf9375cc810cd6cb65186f6ede01686
ref	0	n	#coq-Smallstep-n_3a_161
"#

/-- Links of the Coq block `(links := 52)`. -/
def b52 : String := r#"
def	0	Combined	coq-Smallstep-Combined
def	0	tm	coq-Smallstep-Combined_2e_tm
def	0	C	coq-Smallstep-Combined_2e_C
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tm	@Smallstep
def	0	P	coq-Smallstep-Combined_2e_P
ref	0	tm	@Smallstep
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tm	@Smallstep
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tm	@Smallstep
def	0	tru	coq-Smallstep-Combined_2e_tru
ref	0	tm	@Smallstep
def	0	fls	coq-Smallstep-Combined_2e_fls
ref	0	tm	@Smallstep
def	0	test	coq-Smallstep-Combined_2e_test
ref	0	tm	@Smallstep
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tm	@Smallstep
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tm	@Smallstep
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tm	@Smallstep
def	0	value	coq-Smallstep-Combined_2e_value
ref	0	tm	#coq-Smallstep-Combined_2e_tm
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	v_C	coq-Smallstep-Combined_2e_v_C
def	0	n	coq-Smallstep-n_3a_166
ref	0	value	@Smallstep
ref	0	C	#coq-Smallstep-Combined_2e_C
ref	0	n	#coq-Smallstep-n_3a_166
def	0	v_tru	coq-Smallstep-Combined_2e_v_tru
ref	0	value	@Smallstep
ref	0	tru	#coq-Smallstep-Combined_2e_tru
def	0	v_fls	coq-Smallstep-Combined_2e_v_fls
ref	0	value	@Smallstep
ref	0	fls	#coq-Smallstep-Combined_2e_fls
def	0	step	coq-Smallstep-Combined_2e_step
ref	0	tm	#coq-Smallstep-Combined_2e_tm
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tm	#coq-Smallstep-Combined_2e_tm
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	ST_PCC	coq-Smallstep-Combined_2e_ST_PCC
def	0	n₁	coq-Smallstep-n1_3a_169
def	0	n₂	coq-Smallstep-n2_3a_170
ref	0	P	#coq-Smallstep-Combined_2e_P
ref	0	C	#coq-Smallstep-Combined_2e_C
ref	0	n₁	#coq-Smallstep-n1_3a_169
ref	0	C	#coq-Smallstep-Combined_2e_C
ref	0	n₂	#coq-Smallstep-n2_3a_170
ref	0	-->	#coq-Smallstep-Combined_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	C	#coq-Smallstep-Combined_2e_C
ref	0	n₁	#coq-Smallstep-n1_3a_169
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	n₂	#coq-Smallstep-n2_3a_170
def	0	ST_P₁	coq-Smallstep-Combined_2e_ST_P1
def	0	t₁	coq-Smallstep-t1_3a_171
def	0	t₁'	coq-Smallstep-t1_27__3a_172
def	0	t₂	coq-Smallstep-t2_3a_173
ref	0	t₁	#coq-Smallstep-t1_3a_171
ref	0	-->	#coq-Smallstep-Combined_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	t₁'	#coq-Smallstep-t1_27__3a_172
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Smallstep-Combined_2e_P
ref	0	t₁	#coq-Smallstep-t1_3a_171
ref	0	t₂	#coq-Smallstep-t2_3a_173
ref	0	-->	#coq-Smallstep-Combined_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	P	#coq-Smallstep-Combined_2e_P
ref	0	t₁'	#coq-Smallstep-t1_27__3a_172
ref	0	t₂	#coq-Smallstep-t2_3a_173
def	0	ST_P₂	coq-Smallstep-Combined_2e_ST_P2
def	0	v₁	coq-Smallstep-v1_3a_174
def	0	t₂	coq-Smallstep-t2_3a_175
def	0	t₂'	coq-Smallstep-t2_27__3a_176
ref	0	value	#coq-Smallstep-Combined_2e_value
ref	0	v₁	#coq-Smallstep-v1_3a_174
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	t₂	#coq-Smallstep-t2_3a_175
ref	0	-->	#coq-Smallstep-Combined_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	t₂'	#coq-Smallstep-t2_27__3a_176
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Smallstep-Combined_2e_P
ref	0	v₁	#coq-Smallstep-v1_3a_174
ref	0	t₂	#coq-Smallstep-t2_3a_175
ref	0	-->	#coq-Smallstep-Combined_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	P	#coq-Smallstep-Combined_2e_P
ref	0	v₁	#coq-Smallstep-v1_3a_174
ref	0	t₂'	#coq-Smallstep-t2_27__3a_176
def	0	ST_IfTrue	coq-Smallstep-Combined_2e_ST_IfTrue
def	0	t₁	coq-Smallstep-t1_3a_177
def	0	t₂	coq-Smallstep-t2_3a_178
ref	0	test	#coq-Smallstep-Combined_2e_test
ref	0	tru	#coq-Smallstep-Combined_2e_tru
ref	0	t₁	#coq-Smallstep-t1_3a_177
ref	0	t₂	#coq-Smallstep-t2_3a_178
ref	0	-->	#coq-Smallstep-Combined_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	t₁	#coq-Smallstep-t1_3a_177
def	0	ST_IfFalse	coq-Smallstep-Combined_2e_ST_IfFalse
def	0	t₁	coq-Smallstep-t1_3a_179
def	0	t₂	coq-Smallstep-t2_3a_180
ref	0	test	#coq-Smallstep-Combined_2e_test
ref	0	fls	#coq-Smallstep-Combined_2e_fls
ref	0	t₁	#coq-Smallstep-t1_3a_179
ref	0	t₂	#coq-Smallstep-t2_3a_180
ref	0	-->	#coq-Smallstep-Combined_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	t₂	#coq-Smallstep-t2_3a_180
def	0	ST_If	coq-Smallstep-Combined_2e_ST_If
def	0	t₁	coq-Smallstep-t1_3a_181
def	0	t₁'	coq-Smallstep-t1_27__3a_182
def	0	t₂	coq-Smallstep-t2_3a_183
def	0	t₃	coq-Smallstep-t3_3a_184
ref	0	t₁	#coq-Smallstep-t1_3a_181
ref	0	-->	#coq-Smallstep-Combined_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	t₁'	#coq-Smallstep-t1_27__3a_182
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	test	#coq-Smallstep-Combined_2e_test
ref	0	t₁	#coq-Smallstep-t1_3a_181
ref	0	t₂	#coq-Smallstep-t2_3a_183
ref	0	t₃	#coq-Smallstep-t3_3a_184
ref	0	-->	#coq-Smallstep-Combined_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	test	#coq-Smallstep-Combined_2e_test
ref	0	t₁'	#coq-Smallstep-t1_27__3a_182
ref	0	t₂	#coq-Smallstep-t2_3a_183
ref	0	t₃	#coq-Smallstep-t3_3a_184
def	0	"	coq-Smallstep-Combined_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	step	@Smallstep
"#

/-- Links of the Coq block `(links := 53)`. -/
def b53 : String := r#"
def	0	combined_step_deterministic	coq-Smallstep-Combined_2e_combined_step_deterministic
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	deterministic	#coq-Smallstep-deterministic
ref	0	step	#coq-Smallstep-Combined_2e_step
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	deterministic	#coq-Smallstep-deterministic
ref	0	step	#coq-Smallstep-Combined_2e_step
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
"#

/-- Links of the Coq block `(links := 54)`. -/
def b54 : String := r#"
def	0	combined_strong_progress	coq-Smallstep-Combined_2e_combined_strong_progress
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
def	0	t	coq-Smallstep-t_3a_185
ref	0	value	#coq-Smallstep-Combined_2e_value
ref	0	t	#coq-Smallstep-t_3a_185
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	t'	coq-Smallstep-t_27__3a_186
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	t	#coq-Smallstep-t_3a_185
ref	0	-->	#coq-Smallstep-Combined_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	t'	#coq-Smallstep-t_27__3a_186
ref	0	))	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
def	0	t	coq-Smallstep-t_3a_187
ref	0	value	#coq-Smallstep-Combined_2e_value
ref	0	t	#coq-Smallstep-t_3a_187
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	t'	coq-Smallstep-t_27__3a_188
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	t	#coq-Smallstep-t_3a_187
ref	0	-->	#coq-Smallstep-Combined_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	t'	#coq-Smallstep-t_27__3a_188
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
"#

/-- Links of the Coq block `(links := 55)`. -/
def b55 : String := r#"
ref	0	Combined	#coq-Smallstep-Combined
"#

/-- Links of the Coq block `(links := 56)`. -/
def b56 : String := r#"
def	0	aval	coq-Smallstep-aval
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	av_num	coq-Smallstep-av_num
def	0	n	coq-Smallstep-n_3a_191
ref	0	aval	@Smallstep
ref	0	n	#coq-Smallstep-n_3a_191
"#

/-- Links of the Coq block `(links := 57)`. -/
def b57 : String := r#"
def	0	astep	coq-Smallstep-astep
def	0	st	coq-Smallstep-st_3a_192
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	AS_Id	coq-Smallstep-AS_Id
def	0	i	coq-Smallstep-i_3a_195
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	i	#coq-Smallstep-i_3a_195
ref	0	/	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	st	#coq-Smallstep-st_3a_192
ref	0	-->	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	a	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	st	#coq-Smallstep-st_3a_192
ref	0	i	#coq-Smallstep-i_3a_195
def	0	AS_P₁	coq-Smallstep-AS_P1
def	0	a₁	coq-Smallstep-a1_3a_196
def	0	a₁'	coq-Smallstep-a1_27__3a_197
def	0	a₂	coq-Smallstep-a2_3a_198
ref	0	a₁	#coq-Smallstep-a1_3a_196
ref	0	/	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	st	#coq-Smallstep-st_3a_192
ref	0	-->	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	a	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	a₁'	#coq-Smallstep-a1_27__3a_197
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	a₁	#coq-Smallstep-a1_3a_196
ref	0	a₂	#coq-Smallstep-a2_3a_198
ref	0	/	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	st	#coq-Smallstep-st_3a_192
ref	0	-->	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	a	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	a₁'	#coq-Smallstep-a1_27__3a_197
ref	0	a₂	#coq-Smallstep-a2_3a_198
def	0	AS_P₂	coq-Smallstep-AS_P2
def	0	v₁	coq-Smallstep-v1_3a_199
def	0	a₂	coq-Smallstep-a2_3a_200
def	0	a₂'	coq-Smallstep-a2_27__3a_201
ref	0	aval	#coq-Smallstep-aval
ref	0	v₁	#coq-Smallstep-v1_3a_199
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	a₂	#coq-Smallstep-a2_3a_200
ref	0	/	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	st	#coq-Smallstep-st_3a_192
ref	0	-->	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	a	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	a₂'	#coq-Smallstep-a2_27__3a_201
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	v₁	#coq-Smallstep-v1_3a_199
ref	0	a₂	#coq-Smallstep-a2_3a_200
ref	0	/	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	st	#coq-Smallstep-st_3a_192
ref	0	-->	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	a	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	v₁	#coq-Smallstep-v1_3a_199
ref	0	a₂'	#coq-Smallstep-a2_27__3a_201
def	0	AS_P	coq-Smallstep-AS_P
def	0	v₁	coq-Smallstep-v1_3a_202
def	0	v₂	coq-Smallstep-v2_3a_203
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	v₁	#coq-Smallstep-v1_3a_202
ref	0	v₂	#coq-Smallstep-v2_3a_203
ref	0	/	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	st	#coq-Smallstep-st_3a_192
ref	0	-->	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	a	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	v₁	#coq-Smallstep-v1_3a_202
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	v₂	#coq-Smallstep-v2_3a_203
def	0	AS_Minus1	coq-Smallstep-AS_Minus1
def	0	a₁	coq-Smallstep-a1_3a_204
def	0	a₁'	coq-Smallstep-a1_27__3a_205
def	0	a₂	coq-Smallstep-a2_3a_206
ref	0	a₁	#coq-Smallstep-a1_3a_204
ref	0	/	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	st	#coq-Smallstep-st_3a_192
ref	0	-->	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	a	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	a₁'	#coq-Smallstep-a1_27__3a_205
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	a₁	#coq-Smallstep-a1_3a_204
ref	0	a₂	#coq-Smallstep-a2_3a_206
ref	0	/	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	st	#coq-Smallstep-st_3a_192
ref	0	-->	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	a	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	a₁'	#coq-Smallstep-a1_27__3a_205
ref	0	a₂	#coq-Smallstep-a2_3a_206
def	0	AS_Minus2	coq-Smallstep-AS_Minus2
def	0	v₁	coq-Smallstep-v1_3a_207
def	0	a₂	coq-Smallstep-a2_3a_208
def	0	a₂'	coq-Smallstep-a2_27__3a_209
ref	0	aval	#coq-Smallstep-aval
ref	0	v₁	#coq-Smallstep-v1_3a_207
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	a₂	#coq-Smallstep-a2_3a_208
ref	0	/	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	st	#coq-Smallstep-st_3a_192
ref	0	-->	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	a	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	a₂'	#coq-Smallstep-a2_27__3a_209
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	v₁	#coq-Smallstep-v1_3a_207
ref	0	a₂	#coq-Smallstep-a2_3a_208
ref	0	/	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	st	#coq-Smallstep-st_3a_192
ref	0	-->	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	a	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	v₁	#coq-Smallstep-v1_3a_207
ref	0	a₂'	#coq-Smallstep-a2_27__3a_209
def	0	AS_Minus	coq-Smallstep-AS_Minus
def	0	v₁	coq-Smallstep-v1_3a_210
def	0	v₂	coq-Smallstep-v2_3a_211
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	v₁	#coq-Smallstep-v1_3a_210
ref	0	v₂	#coq-Smallstep-v2_3a_211
ref	0	/	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	st	#coq-Smallstep-st_3a_192
ref	0	-->	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	a	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	v₁	#coq-Smallstep-v1_3a_210
ref	0	-	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#::nat_scope:x_'-'_x
ref	0	v₂	#coq-Smallstep-v2_3a_211
def	0	AS_Mult1	coq-Smallstep-AS_Mult1
def	0	a₁	coq-Smallstep-a1_3a_212
def	0	a₁'	coq-Smallstep-a1_27__3a_213
def	0	a₂	coq-Smallstep-a2_3a_214
ref	0	a₁	#coq-Smallstep-a1_3a_212
ref	0	/	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	st	#coq-Smallstep-st_3a_192
ref	0	-->	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	a	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	a₁'	#coq-Smallstep-a1_27__3a_213
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	a₁	#coq-Smallstep-a1_3a_212
ref	0	a₂	#coq-Smallstep-a2_3a_214
ref	0	/	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	st	#coq-Smallstep-st_3a_192
ref	0	-->	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	a	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	a₁'	#coq-Smallstep-a1_27__3a_213
ref	0	a₂	#coq-Smallstep-a2_3a_214
def	0	AS_Mult2	coq-Smallstep-AS_Mult2
def	0	v₁	coq-Smallstep-v1_3a_215
def	0	a₂	coq-Smallstep-a2_3a_216
def	0	a₂'	coq-Smallstep-a2_27__3a_217
ref	0	aval	#coq-Smallstep-aval
ref	0	v₁	#coq-Smallstep-v1_3a_215
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	a₂	#coq-Smallstep-a2_3a_216
ref	0	/	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	st	#coq-Smallstep-st_3a_192
ref	0	-->	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	a	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	a₂'	#coq-Smallstep-a2_27__3a_217
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	v₁	#coq-Smallstep-v1_3a_215
ref	0	a₂	#coq-Smallstep-a2_3a_216
ref	0	/	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	st	#coq-Smallstep-st_3a_192
ref	0	-->	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	a	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	v₁	#coq-Smallstep-v1_3a_215
ref	0	a₂'	#coq-Smallstep-a2_27__3a_217
def	0	AS_Mult	coq-Smallstep-AS_Mult
def	0	v₁	coq-Smallstep-v1_3a_218
def	0	v₂	coq-Smallstep-v2_3a_219
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	v₁	#coq-Smallstep-v1_3a_218
ref	0	v₂	#coq-Smallstep-v2_3a_219
ref	0	/	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	st	#coq-Smallstep-st_3a_192
ref	0	-->	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	a	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	v₁	#coq-Smallstep-v1_3a_218
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	v₂	#coq-Smallstep-v2_3a_219
def	0	"	coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	astep	@Smallstep
def	0	bstep	coq-Smallstep-bstep
def	0	st	coq-Smallstep-st_3a_220
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	BS_Eq₁	coq-Smallstep-BS_Eq1
def	0	a₁	coq-Smallstep-a1_3a_223
def	0	a₁'	coq-Smallstep-a1_27__3a_224
def	0	a₂	coq-Smallstep-a2_3a_225
ref	0	a₁	#coq-Smallstep-a1_3a_223
ref	0	/	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	st	#coq-Smallstep-st_3a_220
ref	0	-->	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	a	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	a₁'	#coq-Smallstep-a1_27__3a_224
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	a₁	#coq-Smallstep-a1_3a_223
ref	0	a₂	#coq-Smallstep-a2_3a_225
ref	0	/	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	st	#coq-Smallstep-st_3a_220
ref	0	-->	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	b	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	a₁'	#coq-Smallstep-a1_27__3a_224
ref	0	a₂	#coq-Smallstep-a2_3a_225
def	0	BS_Eq₂	coq-Smallstep-BS_Eq2
def	0	v₁	coq-Smallstep-v1_3a_226
def	0	a₂	coq-Smallstep-a2_3a_227
def	0	a₂'	coq-Smallstep-a2_27__3a_228
ref	0	aval	#coq-Smallstep-aval
ref	0	v₁	#coq-Smallstep-v1_3a_226
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	a₂	#coq-Smallstep-a2_3a_227
ref	0	/	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	st	#coq-Smallstep-st_3a_220
ref	0	-->	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	a	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	a₂'	#coq-Smallstep-a2_27__3a_228
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	v₁	#coq-Smallstep-v1_3a_226
ref	0	a₂	#coq-Smallstep-a2_3a_227
ref	0	/	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	st	#coq-Smallstep-st_3a_220
ref	0	-->	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	b	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	v₁	#coq-Smallstep-v1_3a_226
ref	0	a₂'	#coq-Smallstep-a2_27__3a_228
def	0	BS_Eq	coq-Smallstep-BS_Eq
def	0	v₁	coq-Smallstep-v1_3a_229
def	0	v₂	coq-Smallstep-v2_3a_230
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	v₁	#coq-Smallstep-v1_3a_229
ref	0	v₂	#coq-Smallstep-v2_3a_230
ref	0	/	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	st	#coq-Smallstep-st_3a_220
ref	0	-->	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	b	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	(	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	v₁	#coq-Smallstep-v1_3a_229
ref	0	=?	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	v₂	#coq-Smallstep-v2_3a_230
ref	1	)	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
def	0	BS_LtEq1	coq-Smallstep-BS_LtEq1
def	0	a₁	coq-Smallstep-a1_3a_231
def	0	a₁'	coq-Smallstep-a1_27__3a_232
def	0	a₂	coq-Smallstep-a2_3a_233
ref	0	a₁	#coq-Smallstep-a1_3a_231
ref	0	/	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	st	#coq-Smallstep-st_3a_220
ref	0	-->	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	a	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	a₁'	#coq-Smallstep-a1_27__3a_232
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	a₁	#coq-Smallstep-a1_3a_231
ref	0	a₂	#coq-Smallstep-a2_3a_233
ref	0	/	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	st	#coq-Smallstep-st_3a_220
ref	0	-->	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	b	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	a₁'	#coq-Smallstep-a1_27__3a_232
ref	0	a₂	#coq-Smallstep-a2_3a_233
def	0	BS_LtEq2	coq-Smallstep-BS_LtEq2
def	0	v₁	coq-Smallstep-v1_3a_234
def	0	a₂	coq-Smallstep-a2_3a_235
def	0	a₂'	coq-Smallstep-a2_27__3a_236
ref	0	aval	#coq-Smallstep-aval
ref	0	v₁	#coq-Smallstep-v1_3a_234
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	a₂	#coq-Smallstep-a2_3a_235
ref	0	/	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	st	#coq-Smallstep-st_3a_220
ref	0	-->	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	a	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	a₂'	#coq-Smallstep-a2_27__3a_236
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	v₁	#coq-Smallstep-v1_3a_234
ref	0	a₂	#coq-Smallstep-a2_3a_235
ref	0	/	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	st	#coq-Smallstep-st_3a_220
ref	0	-->	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	b	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	v₁	#coq-Smallstep-v1_3a_234
ref	0	a₂'	#coq-Smallstep-a2_27__3a_236
def	0	BS_LtEq	coq-Smallstep-BS_LtEq
def	0	v₁	coq-Smallstep-v1_3a_237
def	0	v₂	coq-Smallstep-v2_3a_238
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	v₁	#coq-Smallstep-v1_3a_237
ref	0	v₂	#coq-Smallstep-v2_3a_238
ref	0	/	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	st	#coq-Smallstep-st_3a_220
ref	0	-->	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	b	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	(	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	v₁	#coq-Smallstep-v1_3a_237
ref	0	<=?	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	v₂	#coq-Smallstep-v2_3a_238
ref	1	)	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
def	0	BS_NotStep	coq-Smallstep-BS_NotStep
def	0	b₁	coq-Smallstep-b1_3a_239
def	0	b₁'	coq-Smallstep-b1_27__3a_240
ref	0	b₁	#coq-Smallstep-b1_3a_239
ref	0	/	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	st	#coq-Smallstep-st_3a_220
ref	0	-->	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	b	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	b₁'	#coq-Smallstep-b1_27__3a_240
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	b₁	#coq-Smallstep-b1_3a_239
ref	0	/	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	st	#coq-Smallstep-st_3a_220
ref	0	-->	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	b	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	b₁'	#coq-Smallstep-b1_27__3a_240
def	0	BS_NotTrue	coq-Smallstep-BS_NotTrue
ref	0	/	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	st	#coq-Smallstep-st_3a_220
ref	0	-->	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	b	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
def	0	BS_NotFalse	coq-Smallstep-BS_NotFalse
ref	0	/	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	st	#coq-Smallstep-st_3a_220
ref	0	-->	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	b	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
def	0	BS_AndStep	coq-Smallstep-BS_AndStep
def	0	b₁	coq-Smallstep-b1_3a_241
def	0	b₁'	coq-Smallstep-b1_27__3a_242
def	0	b₂	coq-Smallstep-b2_3a_243
ref	0	b₁	#coq-Smallstep-b1_3a_241
ref	0	/	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	st	#coq-Smallstep-st_3a_220
ref	0	-->	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	b	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	b₁'	#coq-Smallstep-b1_27__3a_242
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	b₁	#coq-Smallstep-b1_3a_241
ref	0	b₂	#coq-Smallstep-b2_3a_243
ref	0	/	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	st	#coq-Smallstep-st_3a_220
ref	0	-->	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	b	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	b₁'	#coq-Smallstep-b1_27__3a_242
ref	0	b₂	#coq-Smallstep-b2_3a_243
def	0	BS_AndTrueStep	coq-Smallstep-BS_AndTrueStep
def	0	b₂	coq-Smallstep-b2_3a_244
def	0	b₂'	coq-Smallstep-b2_27__3a_245
ref	0	b₂	#coq-Smallstep-b2_3a_244
ref	0	/	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	st	#coq-Smallstep-st_3a_220
ref	0	-->	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	b	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	b₂'	#coq-Smallstep-b2_27__3a_245
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	b₂	#coq-Smallstep-b2_3a_244
ref	0	/	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	st	#coq-Smallstep-st_3a_220
ref	0	-->	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	b	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	b₂'	#coq-Smallstep-b2_27__3a_245
def	0	BS_AndFalse	coq-Smallstep-BS_AndFalse
def	0	b₂	coq-Smallstep-b2_3a_246
ref	0	b₂	#coq-Smallstep-b2_3a_246
ref	0	/	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	st	#coq-Smallstep-st_3a_220
ref	0	-->	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	b	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
def	0	BS_AndTrueTrue	coq-Smallstep-BS_AndTrueTrue
ref	0	/	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	st	#coq-Smallstep-st_3a_220
ref	0	-->	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	b	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
def	0	BS_AndTrueFalse	coq-Smallstep-BS_AndTrueFalse
ref	0	/	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	st	#coq-Smallstep-st_3a_220
ref	0	-->	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	b	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
def	0	"	coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	bstep	@Smallstep
"#

/-- Links of the Coq block `(links := 58)`. -/
def b58 : String := r#"
def	0	cstep	coq-Smallstep-cstep
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	CS_AsgnStep	coq-Smallstep-CS_AsgnStep
def	0	st	coq-Smallstep-st_3a_249
def	0	i	coq-Smallstep-i_3a_250
def	0	a₁	coq-Smallstep-a1_3a_251
def	0	a₁'	coq-Smallstep-a1_27__3a_252
ref	0	a₁	#coq-Smallstep-a1_3a_251
ref	0	/	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	st	#coq-Smallstep-st_3a_249
ref	0	-->	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	a	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	a₁'	#coq-Smallstep-a1_27__3a_252
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	i	#coq-Smallstep-i_3a_250
ref	0	a₁	#coq-Smallstep-a1_3a_251
ref	0	/	#coq-Smallstep-6e515222feff978d19765018dc1007ec
ref	0	st	#coq-Smallstep-st_3a_249
ref	0	-->	#coq-Smallstep-6e515222feff978d19765018dc1007ec
ref	0	i	#coq-Smallstep-i_3a_250
ref	0	a₁'	#coq-Smallstep-a1_27__3a_252
ref	0	/	#coq-Smallstep-6e515222feff978d19765018dc1007ec
ref	0	st	#coq-Smallstep-st_3a_249
def	0	CS_Asgn	coq-Smallstep-CS_Asgn
def	0	st	coq-Smallstep-st_3a_253
def	0	i	coq-Smallstep-i_3a_254
def	0	n	coq-Smallstep-n_3a_255
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	i	#coq-Smallstep-i_3a_254
ref	0	n	#coq-Smallstep-n_3a_255
ref	0	/	#coq-Smallstep-6e515222feff978d19765018dc1007ec
ref	0	st	#coq-Smallstep-st_3a_253
ref	0	-->	#coq-Smallstep-6e515222feff978d19765018dc1007ec
ref	0	/	#coq-Smallstep-6e515222feff978d19765018dc1007ec
ref	0	(	#coq-Smallstep-6e515222feff978d19765018dc1007ec
ref	0	i	#coq-Smallstep-i_3a_254
ref	0	n	#coq-Smallstep-n_3a_255
ref	0	st	#coq-Smallstep-st_3a_253
ref	0	)	#coq-Smallstep-6e515222feff978d19765018dc1007ec
def	0	CS_SeqStep	coq-Smallstep-CS_SeqStep
def	0	st	coq-Smallstep-st_3a_256
def	0	c₁	coq-Smallstep-c1_3a_257
def	0	c₁'	coq-Smallstep-c1_27__3a_258
def	0	st'	coq-Smallstep-st_27__3a_259
def	0	c₂	coq-Smallstep-c2_3a_260
ref	0	c₁	#coq-Smallstep-c1_3a_257
ref	0	/	#coq-Smallstep-6e515222feff978d19765018dc1007ec
ref	0	st	#coq-Smallstep-st_3a_256
ref	0	-->	#coq-Smallstep-6e515222feff978d19765018dc1007ec
ref	0	c₁'	#coq-Smallstep-c1_27__3a_258
ref	0	/	#coq-Smallstep-6e515222feff978d19765018dc1007ec
ref	0	st'	#coq-Smallstep-st_27__3a_259
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	c₁	#coq-Smallstep-c1_3a_257
ref	0	c₂	#coq-Smallstep-c2_3a_260
ref	0	/	#coq-Smallstep-6e515222feff978d19765018dc1007ec
ref	0	st	#coq-Smallstep-st_3a_256
ref	0	-->	#coq-Smallstep-6e515222feff978d19765018dc1007ec
ref	0	c₁'	#coq-Smallstep-c1_27__3a_258
ref	0	c₂	#coq-Smallstep-c2_3a_260
ref	0	/	#coq-Smallstep-6e515222feff978d19765018dc1007ec
ref	0	st'	#coq-Smallstep-st_27__3a_259
def	0	CS_SeqFinish	coq-Smallstep-CS_SeqFinish
def	0	st	coq-Smallstep-st_3a_261
def	0	c₂	coq-Smallstep-c2_3a_262
ref	0	c₂	#coq-Smallstep-c2_3a_262
ref	0	/	#coq-Smallstep-6e515222feff978d19765018dc1007ec
ref	0	st	#coq-Smallstep-st_3a_261
ref	0	-->	#coq-Smallstep-6e515222feff978d19765018dc1007ec
ref	0	c₂	#coq-Smallstep-c2_3a_262
ref	0	/	#coq-Smallstep-6e515222feff978d19765018dc1007ec
ref	0	st	#coq-Smallstep-st_3a_261
def	0	CS_IfStep	coq-Smallstep-CS_IfStep
def	0	st	coq-Smallstep-st_3a_263
def	0	b₁	coq-Smallstep-b1_3a_264
def	0	b₁'	coq-Smallstep-b1_27__3a_265
def	0	c₁	coq-Smallstep-c1_3a_266
def	0	c₂	coq-Smallstep-c2_3a_267
ref	0	b₁	#coq-Smallstep-b1_3a_264
ref	0	/	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	st	#coq-Smallstep-st_3a_263
ref	0	-->	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	b	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	b₁'	#coq-Smallstep-b1_27__3a_265
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	b₁	#coq-Smallstep-b1_3a_264
ref	0	c₁	#coq-Smallstep-c1_3a_266
ref	0	c₂	#coq-Smallstep-c2_3a_267
ref	0	/	#coq-Smallstep-6e515222feff978d19765018dc1007ec
ref	0	st	#coq-Smallstep-st_3a_263
ref	0	-->	#coq-Smallstep-6e515222feff978d19765018dc1007ec
ref	0	b₁'	#coq-Smallstep-b1_27__3a_265
ref	0	c₁	#coq-Smallstep-c1_3a_266
ref	0	c₂	#coq-Smallstep-c2_3a_267
ref	0	/	#coq-Smallstep-6e515222feff978d19765018dc1007ec
ref	0	st	#coq-Smallstep-st_3a_263
def	0	CS_IfTrue	coq-Smallstep-CS_IfTrue
def	0	st	coq-Smallstep-st_3a_268
def	0	c₁	coq-Smallstep-c1_3a_269
def	0	c₂	coq-Smallstep-c2_3a_270
ref	0	c₁	#coq-Smallstep-c1_3a_269
ref	0	c₂	#coq-Smallstep-c2_3a_270
ref	0	/	#coq-Smallstep-6e515222feff978d19765018dc1007ec
ref	0	st	#coq-Smallstep-st_3a_268
ref	0	-->	#coq-Smallstep-6e515222feff978d19765018dc1007ec
ref	0	c₁	#coq-Smallstep-c1_3a_269
ref	0	/	#coq-Smallstep-6e515222feff978d19765018dc1007ec
ref	0	st	#coq-Smallstep-st_3a_268
def	0	CS_IfFalse	coq-Smallstep-CS_IfFalse
def	0	st	coq-Smallstep-st_3a_271
def	0	c₁	coq-Smallstep-c1_3a_272
def	0	c₂	coq-Smallstep-c2_3a_273
ref	0	c₁	#coq-Smallstep-c1_3a_272
ref	0	c₂	#coq-Smallstep-c2_3a_273
ref	0	/	#coq-Smallstep-6e515222feff978d19765018dc1007ec
ref	0	st	#coq-Smallstep-st_3a_271
ref	0	-->	#coq-Smallstep-6e515222feff978d19765018dc1007ec
ref	0	c₂	#coq-Smallstep-c2_3a_273
ref	0	/	#coq-Smallstep-6e515222feff978d19765018dc1007ec
ref	0	st	#coq-Smallstep-st_3a_271
def	0	CS_While	coq-Smallstep-CS_While
def	0	st	coq-Smallstep-st_3a_274
def	0	b₁	coq-Smallstep-b1_3a_275
def	0	c₁	coq-Smallstep-c1_3a_276
ref	0	b₁	#coq-Smallstep-b1_3a_275
ref	0	c₁	#coq-Smallstep-c1_3a_276
ref	0	/	#coq-Smallstep-6e515222feff978d19765018dc1007ec
ref	0	st	#coq-Smallstep-st_3a_274
ref	0	-->	#coq-Smallstep-6e515222feff978d19765018dc1007ec
ref	0	b₁	#coq-Smallstep-b1_3a_275
ref	0	c₁	#coq-Smallstep-c1_3a_276
ref	0	b₁	#coq-Smallstep-b1_3a_275
ref	0	c₁	#coq-Smallstep-c1_3a_276
ref	0	/	#coq-Smallstep-6e515222feff978d19765018dc1007ec
ref	0	st	#coq-Smallstep-st_3a_274
def	0	"	coq-Smallstep-6e515222feff978d19765018dc1007ec
ref	0	cstep	@Smallstep
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
"#

/-- Links of the Coq block `(links := 59)`. -/
def b59 : String := r#"
def	0	CImp	coq-Smallstep-CImp
def	0	com	coq-Smallstep-CImp_2e_com
def	0	CSkip	coq-Smallstep-CImp_2e_CSkip
ref	0	com	@Smallstep
def	0	CAsgn	coq-Smallstep-CImp_2e_CAsgn
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	com	@Smallstep
def	0	CSeq	coq-Smallstep-CImp_2e_CSeq
ref	0	com	@Smallstep
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	com	@Smallstep
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	com	@Smallstep
def	0	CIf	coq-Smallstep-CImp_2e_CIf
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	com	@Smallstep
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	com	@Smallstep
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	com	@Smallstep
def	0	CWhile	coq-Smallstep-CImp_2e_CWhile
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	com	@Smallstep
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	com	@Smallstep
def	0	CPar	coq-Smallstep-CImp_2e_CPar
ref	0	com	@Smallstep
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	com	@Smallstep
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	com	@Smallstep
def	0	"	coq-Smallstep-d6b7010d9ad45e09152f6559d8ee4de6
ref	0	CPar	#coq-Smallstep-CImp_2e_CPar
def	2	"	coq-Smallstep-CImp_2e__3a_com_3a_com_scope_3a__27_skip_27_
ref	0	CSkip	#coq-Smallstep-CImp_2e_CSkip
def	0	"	coq-Smallstep-d5ee72c017ab397b9d945f4b6b2e329d
ref	0	CAsgn	#coq-Smallstep-CImp_2e_CAsgn
def	2	"	coq-Smallstep-e04b1f00a3a4e644c9a593f7c4053f97
ref	0	CSeq	#coq-Smallstep-CImp_2e_CSeq
def	2	"	coq-Smallstep-CImp_2e__3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	CIf	#coq-Smallstep-CImp_2e_CIf
def	2	"	coq-Smallstep-CImp_2e__3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	CWhile	#coq-Smallstep-CImp_2e_CWhile
def	0	cstep	coq-Smallstep-CImp_2e_cstep
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	com	#coq-Smallstep-CImp_2e_com
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	com	#coq-Smallstep-CImp_2e_com
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	CS_AsgnStep	coq-Smallstep-CImp_2e_CS_AsgnStep
def	0	st	coq-Smallstep-st_3a_281
def	0	i	coq-Smallstep-i_3a_282
def	0	a₁	coq-Smallstep-a1_3a_283
def	0	a₁'	coq-Smallstep-a1_27__3a_284
ref	0	a₁	#coq-Smallstep-a1_3a_283
ref	0	/	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	st	#coq-Smallstep-st_3a_281
ref	0	-->	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	a	#coq-Smallstep-f223d501fd6c3a7e915ee72dd3a78dab
ref	0	a₁'	#coq-Smallstep-a1_27__3a_284
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	i	#coq-Smallstep-i_3a_282
ref	0	:=	#coq-Smallstep-d5ee72c017ab397b9d945f4b6b2e329d
ref	0	a₁	#coq-Smallstep-a1_3a_283
ref	0	/	#coq-Smallstep-88d537a787a18ee622b01c601a62342a
ref	0	st	#coq-Smallstep-st_3a_281
ref	0	-->	#coq-Smallstep-88d537a787a18ee622b01c601a62342a
ref	0	i	#coq-Smallstep-i_3a_282
ref	0	:=	#coq-Smallstep-d5ee72c017ab397b9d945f4b6b2e329d
ref	0	a₁'	#coq-Smallstep-a1_27__3a_284
ref	0	/	#coq-Smallstep-88d537a787a18ee622b01c601a62342a
ref	0	st	#coq-Smallstep-st_3a_281
def	0	CS_Asgn	coq-Smallstep-CImp_2e_CS_Asgn
def	0	st	coq-Smallstep-st_3a_285
def	0	i	coq-Smallstep-i_3a_286
def	0	n	coq-Smallstep-n_3a_287
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	i	#coq-Smallstep-i_3a_286
ref	0	:=	#coq-Smallstep-d5ee72c017ab397b9d945f4b6b2e329d
ref	0	n	#coq-Smallstep-n_3a_287
ref	0	/	#coq-Smallstep-88d537a787a18ee622b01c601a62342a
ref	0	st	#coq-Smallstep-st_3a_285
ref	0	-->	#coq-Smallstep-88d537a787a18ee622b01c601a62342a
ref	0	skip	#coq-Smallstep-CImp_2e__3a_com_3a_com_scope_3a__27_skip_27_
ref	0	/	#coq-Smallstep-88d537a787a18ee622b01c601a62342a
ref	0	(	#coq-Smallstep-88d537a787a18ee622b01c601a62342a
ref	0	i	#coq-Smallstep-i_3a_286
ref	0	n	#coq-Smallstep-n_3a_287
ref	0	st	#coq-Smallstep-st_3a_285
ref	0	)	#coq-Smallstep-88d537a787a18ee622b01c601a62342a
def	0	CS_SeqStep	coq-Smallstep-CImp_2e_CS_SeqStep
def	0	st	coq-Smallstep-st_3a_288
def	0	c₁	coq-Smallstep-c1_3a_289
def	0	c₁'	coq-Smallstep-c1_27__3a_290
def	0	st'	coq-Smallstep-st_27__3a_291
def	0	c₂	coq-Smallstep-c2_3a_292
ref	0	c₁	#coq-Smallstep-c1_3a_289
ref	0	/	#coq-Smallstep-88d537a787a18ee622b01c601a62342a
ref	0	st	#coq-Smallstep-st_3a_288
ref	0	-->	#coq-Smallstep-88d537a787a18ee622b01c601a62342a
ref	0	c₁'	#coq-Smallstep-c1_27__3a_290
ref	0	/	#coq-Smallstep-88d537a787a18ee622b01c601a62342a
ref	0	st'	#coq-Smallstep-st_27__3a_291
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	c₁	#coq-Smallstep-c1_3a_289
ref	0	;	#coq-Smallstep-e04b1f00a3a4e644c9a593f7c4053f97
ref	0	c₂	#coq-Smallstep-c2_3a_292
ref	0	/	#coq-Smallstep-88d537a787a18ee622b01c601a62342a
ref	0	st	#coq-Smallstep-st_3a_288
ref	0	-->	#coq-Smallstep-88d537a787a18ee622b01c601a62342a
ref	0	c₁'	#coq-Smallstep-c1_27__3a_290
ref	0	;	#coq-Smallstep-e04b1f00a3a4e644c9a593f7c4053f97
ref	0	c₂	#coq-Smallstep-c2_3a_292
ref	0	/	#coq-Smallstep-88d537a787a18ee622b01c601a62342a
ref	0	st'	#coq-Smallstep-st_27__3a_291
def	0	CS_SeqFinish	coq-Smallstep-CImp_2e_CS_SeqFinish
def	0	st	coq-Smallstep-st_3a_293
def	0	c₂	coq-Smallstep-c2_3a_294
ref	0	skip	#coq-Smallstep-CImp_2e__3a_com_3a_com_scope_3a__27_skip_27_
ref	0	;	#coq-Smallstep-e04b1f00a3a4e644c9a593f7c4053f97
ref	0	c₂	#coq-Smallstep-c2_3a_294
ref	0	/	#coq-Smallstep-88d537a787a18ee622b01c601a62342a
ref	0	st	#coq-Smallstep-st_3a_293
ref	0	-->	#coq-Smallstep-88d537a787a18ee622b01c601a62342a
ref	0	c₂	#coq-Smallstep-c2_3a_294
ref	0	/	#coq-Smallstep-88d537a787a18ee622b01c601a62342a
ref	0	st	#coq-Smallstep-st_3a_293
def	0	CS_IfStep	coq-Smallstep-CImp_2e_CS_IfStep
def	0	st	coq-Smallstep-st_3a_295
def	0	b₁	coq-Smallstep-b1_3a_296
def	0	b₁'	coq-Smallstep-b1_27__3a_297
def	0	c₁	coq-Smallstep-c1_3a_298
def	0	c₂	coq-Smallstep-c2_3a_299
ref	0	b₁	#coq-Smallstep-b1_3a_296
ref	0	/	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	st	#coq-Smallstep-st_3a_295
ref	0	-->	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	b	#coq-Smallstep-b26f673e1b1d9b99d89d729449993cc5
ref	0	b₁'	#coq-Smallstep-b1_27__3a_297
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	if	#coq-Smallstep-CImp_2e__3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	b₁	#coq-Smallstep-b1_3a_296
ref	0	then	#coq-Smallstep-CImp_2e__3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	c₁	#coq-Smallstep-c1_3a_298
ref	0	else	#coq-Smallstep-CImp_2e__3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	c₂	#coq-Smallstep-c2_3a_299
ref	0	end	#coq-Smallstep-CImp_2e__3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	/	#coq-Smallstep-88d537a787a18ee622b01c601a62342a
ref	0	st	#coq-Smallstep-st_3a_295
ref	0	-->	#coq-Smallstep-88d537a787a18ee622b01c601a62342a
ref	0	if	#coq-Smallstep-CImp_2e__3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	b₁'	#coq-Smallstep-b1_27__3a_297
ref	0	then	#coq-Smallstep-CImp_2e__3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	c₁	#coq-Smallstep-c1_3a_298
ref	0	else	#coq-Smallstep-CImp_2e__3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	c₂	#coq-Smallstep-c2_3a_299
ref	0	end	#coq-Smallstep-CImp_2e__3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	/	#coq-Smallstep-88d537a787a18ee622b01c601a62342a
ref	0	st	#coq-Smallstep-st_3a_295
def	0	CS_IfTrue	coq-Smallstep-CImp_2e_CS_IfTrue
def	0	st	coq-Smallstep-st_3a_300
def	0	c₁	coq-Smallstep-c1_3a_301
def	0	c₂	coq-Smallstep-c2_3a_302
ref	0	if	#coq-Smallstep-CImp_2e__3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	then	#coq-Smallstep-CImp_2e__3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	c₁	#coq-Smallstep-c1_3a_301
ref	0	else	#coq-Smallstep-CImp_2e__3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	c₂	#coq-Smallstep-c2_3a_302
ref	0	end	#coq-Smallstep-CImp_2e__3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	/	#coq-Smallstep-88d537a787a18ee622b01c601a62342a
ref	0	st	#coq-Smallstep-st_3a_300
ref	0	-->	#coq-Smallstep-88d537a787a18ee622b01c601a62342a
ref	0	c₁	#coq-Smallstep-c1_3a_301
ref	0	/	#coq-Smallstep-88d537a787a18ee622b01c601a62342a
ref	0	st	#coq-Smallstep-st_3a_300
def	0	CS_IfFalse	coq-Smallstep-CImp_2e_CS_IfFalse
def	0	st	coq-Smallstep-st_3a_303
def	0	c₁	coq-Smallstep-c1_3a_304
def	0	c₂	coq-Smallstep-c2_3a_305
ref	0	if	#coq-Smallstep-CImp_2e__3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	then	#coq-Smallstep-CImp_2e__3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	c₁	#coq-Smallstep-c1_3a_304
ref	0	else	#coq-Smallstep-CImp_2e__3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	c₂	#coq-Smallstep-c2_3a_305
ref	0	end	#coq-Smallstep-CImp_2e__3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	/	#coq-Smallstep-88d537a787a18ee622b01c601a62342a
ref	0	st	#coq-Smallstep-st_3a_303
ref	0	-->	#coq-Smallstep-88d537a787a18ee622b01c601a62342a
ref	0	c₂	#coq-Smallstep-c2_3a_305
ref	0	/	#coq-Smallstep-88d537a787a18ee622b01c601a62342a
ref	0	st	#coq-Smallstep-st_3a_303
def	0	CS_While	coq-Smallstep-CImp_2e_CS_While
def	0	st	coq-Smallstep-st_3a_306
def	0	b₁	coq-Smallstep-b1_3a_307
def	0	c₁	coq-Smallstep-c1_3a_308
ref	0	while	#coq-Smallstep-CImp_2e__3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	b₁	#coq-Smallstep-b1_3a_307
ref	0	do	#coq-Smallstep-CImp_2e__3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	c₁	#coq-Smallstep-c1_3a_308
ref	0	end	#coq-Smallstep-CImp_2e__3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	/	#coq-Smallstep-88d537a787a18ee622b01c601a62342a
ref	0	st	#coq-Smallstep-st_3a_306
ref	0	-->	#coq-Smallstep-88d537a787a18ee622b01c601a62342a
ref	0	if	#coq-Smallstep-CImp_2e__3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	b₁	#coq-Smallstep-b1_3a_307
ref	0	then	#coq-Smallstep-CImp_2e__3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	c₁	#coq-Smallstep-c1_3a_308
ref	0	;	#coq-Smallstep-e04b1f00a3a4e644c9a593f7c4053f97
ref	0	while	#coq-Smallstep-CImp_2e__3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	b₁	#coq-Smallstep-b1_3a_307
ref	0	do	#coq-Smallstep-CImp_2e__3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	c₁	#coq-Smallstep-c1_3a_308
ref	0	end	#coq-Smallstep-CImp_2e__3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	else	#coq-Smallstep-CImp_2e__3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	skip	#coq-Smallstep-CImp_2e__3a_com_3a_com_scope_3a__27_skip_27_
ref	0	end	#coq-Smallstep-CImp_2e__3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	/	#coq-Smallstep-88d537a787a18ee622b01c601a62342a
ref	0	st	#coq-Smallstep-st_3a_306
def	0	CS_Par1	coq-Smallstep-CImp_2e_CS_Par1
def	0	st	coq-Smallstep-st_3a_309
def	0	c₁	coq-Smallstep-c1_3a_310
def	0	c₁'	coq-Smallstep-c1_27__3a_311
def	0	c₂	coq-Smallstep-c2_3a_312
def	0	st'	coq-Smallstep-st_27__3a_313
ref	0	c₁	#coq-Smallstep-c1_3a_310
ref	0	/	#coq-Smallstep-88d537a787a18ee622b01c601a62342a
ref	0	st	#coq-Smallstep-st_3a_309
ref	0	-->	#coq-Smallstep-88d537a787a18ee622b01c601a62342a
ref	0	c₁'	#coq-Smallstep-c1_27__3a_311
ref	0	/	#coq-Smallstep-88d537a787a18ee622b01c601a62342a
ref	0	st'	#coq-Smallstep-st_27__3a_313
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	c₁	#coq-Smallstep-c1_3a_310
ref	0	||	#coq-Smallstep-d6b7010d9ad45e09152f6559d8ee4de6
ref	0	c₂	#coq-Smallstep-c2_3a_312
ref	0	/	#coq-Smallstep-88d537a787a18ee622b01c601a62342a
ref	0	st	#coq-Smallstep-st_3a_309
ref	0	-->	#coq-Smallstep-88d537a787a18ee622b01c601a62342a
ref	0	c₁'	#coq-Smallstep-c1_27__3a_311
ref	0	||	#coq-Smallstep-d6b7010d9ad45e09152f6559d8ee4de6
ref	0	c₂	#coq-Smallstep-c2_3a_312
ref	0	/	#coq-Smallstep-88d537a787a18ee622b01c601a62342a
ref	0	st'	#coq-Smallstep-st_27__3a_313
def	0	CS_Par2	coq-Smallstep-CImp_2e_CS_Par2
def	0	st	coq-Smallstep-st_3a_314
def	0	c₁	coq-Smallstep-c1_3a_315
def	0	c₂	coq-Smallstep-c2_3a_316
def	0	c₂'	coq-Smallstep-c2_27__3a_317
def	0	st'	coq-Smallstep-st_27__3a_318
ref	0	c₂	#coq-Smallstep-c2_3a_316
ref	0	/	#coq-Smallstep-88d537a787a18ee622b01c601a62342a
ref	0	st	#coq-Smallstep-st_3a_314
ref	0	-->	#coq-Smallstep-88d537a787a18ee622b01c601a62342a
ref	0	c₂'	#coq-Smallstep-c2_27__3a_317
ref	0	/	#coq-Smallstep-88d537a787a18ee622b01c601a62342a
ref	0	st'	#coq-Smallstep-st_27__3a_318
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	c₁	#coq-Smallstep-c1_3a_315
ref	0	||	#coq-Smallstep-d6b7010d9ad45e09152f6559d8ee4de6
ref	0	c₂	#coq-Smallstep-c2_3a_316
ref	0	/	#coq-Smallstep-88d537a787a18ee622b01c601a62342a
ref	0	st	#coq-Smallstep-st_3a_314
ref	0	-->	#coq-Smallstep-88d537a787a18ee622b01c601a62342a
ref	0	c₁	#coq-Smallstep-c1_3a_315
ref	0	||	#coq-Smallstep-d6b7010d9ad45e09152f6559d8ee4de6
ref	0	c₂'	#coq-Smallstep-c2_27__3a_317
ref	0	/	#coq-Smallstep-88d537a787a18ee622b01c601a62342a
ref	0	st'	#coq-Smallstep-st_27__3a_318
def	0	CS_ParDone	coq-Smallstep-CImp_2e_CS_ParDone
def	0	st	coq-Smallstep-st_3a_319
ref	0	skip	#coq-Smallstep-CImp_2e__3a_com_3a_com_scope_3a__27_skip_27_
ref	0	||	#coq-Smallstep-d6b7010d9ad45e09152f6559d8ee4de6
ref	0	skip	#coq-Smallstep-CImp_2e__3a_com_3a_com_scope_3a__27_skip_27_
ref	0	/	#coq-Smallstep-88d537a787a18ee622b01c601a62342a
ref	0	st	#coq-Smallstep-st_3a_319
ref	0	-->	#coq-Smallstep-88d537a787a18ee622b01c601a62342a
ref	0	skip	#coq-Smallstep-CImp_2e__3a_com_3a_com_scope_3a__27_skip_27_
ref	0	/	#coq-Smallstep-88d537a787a18ee622b01c601a62342a
ref	0	st	#coq-Smallstep-st_3a_319
def	0	"	coq-Smallstep-88d537a787a18ee622b01c601a62342a
ref	0	cstep	@Smallstep
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
def	0	"	coq-Smallstep-1ac4746b7263e82a2c39e7596bcbcd58
ref	0	multi	#coq-Smallstep-multi
ref	0	cstep	#coq-Smallstep-CImp_2e_cstep
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
"#

/-- Links of the Coq block `(links := 60)`. -/
def b60 : String := r#"
def	0	par_loop	coq-Smallstep-CImp_2e_par_loop
ref	0	com	#coq-Smallstep-CImp_2e_com
ref	1	:=	#coq-Smallstep-d5ee72c017ab397b9d945f4b6b2e329d
ref	0	||	#coq-Smallstep-d6b7010d9ad45e09152f6559d8ee4de6
ref	0	while	#coq-Smallstep-CImp_2e__3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	do	#coq-Smallstep-CImp_2e__3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	:=	#coq-Smallstep-d5ee72c017ab397b9d945f4b6b2e329d
ref	0	end	#coq-Smallstep-CImp_2e__3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
"#

/-- Links of the Coq block `(links := 61)`. -/
def b61 : String := r#"
def	0	par_loop_example_0	coq-Smallstep-CImp_2e_par_loop_example_0
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	st'	coq-Smallstep-st_27__3a_320
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	par_loop	#coq-Smallstep-CImp_2e_par_loop
ref	0	/	#coq-Smallstep-1ac4746b7263e82a2c39e7596bcbcd58
ref	0	-->*	#coq-Smallstep-1ac4746b7263e82a2c39e7596bcbcd58
ref	0	skip	#coq-Smallstep-CImp_2e__3a_com_3a_com_scope_3a__27_skip_27_
ref	0	/	#coq-Smallstep-1ac4746b7263e82a2c39e7596bcbcd58
ref	0	st'	#coq-Smallstep-st_27__3a_320
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	st'	#coq-Smallstep-st_27__3a_320
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	par_loop	#coq-Smallstep-CImp_2e_par_loop
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	CS_Par1	#coq-Smallstep-CImp_2e_CS_Par1
ref	0	CS_Asgn	#coq-Smallstep-CImp_2e_CS_Asgn
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	CS_Par2	#coq-Smallstep-CImp_2e_CS_Par2
ref	0	CS_While	#coq-Smallstep-CImp_2e_CS_While
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	CS_Par2	#coq-Smallstep-CImp_2e_CS_Par2
ref	0	CS_IfStep	#coq-Smallstep-CImp_2e_CS_IfStep
ref	0	BS_Eq₁	#coq-Smallstep-BS_Eq1
ref	0	AS_Id	#coq-Smallstep-AS_Id
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	CS_Par2	#coq-Smallstep-CImp_2e_CS_Par2
ref	0	CS_IfStep	#coq-Smallstep-CImp_2e_CS_IfStep
ref	0	BS_Eq	#coq-Smallstep-BS_Eq
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	CS_Par2	#coq-Smallstep-CImp_2e_CS_Par2
ref	0	CS_IfFalse	#coq-Smallstep-CImp_2e_CS_IfFalse
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	CS_ParDone	#coq-Smallstep-CImp_2e_CS_ParDone
ref	0	multi_refl	#coq-Smallstep-multi_refl
"#

/-- Links of the Coq block `(links := 62)`. -/
def b62 : String := r#"
def	0	par_loop_example_2	coq-Smallstep-CImp_2e_par_loop_example_2
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	st'	coq-Smallstep-st_27__3a_321
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	par_loop	#coq-Smallstep-CImp_2e_par_loop
ref	0	/	#coq-Smallstep-1ac4746b7263e82a2c39e7596bcbcd58
ref	0	-->*	#coq-Smallstep-1ac4746b7263e82a2c39e7596bcbcd58
ref	0	skip	#coq-Smallstep-CImp_2e__3a_com_3a_com_scope_3a__27_skip_27_
ref	0	/	#coq-Smallstep-1ac4746b7263e82a2c39e7596bcbcd58
ref	0	st'	#coq-Smallstep-st_27__3a_321
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	st'	#coq-Smallstep-st_27__3a_321
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	par_loop	#coq-Smallstep-CImp_2e_par_loop
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	CS_Par2	#coq-Smallstep-CImp_2e_CS_Par2
ref	0	CS_While	#coq-Smallstep-CImp_2e_CS_While
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	CS_Par2	#coq-Smallstep-CImp_2e_CS_Par2
ref	0	CS_IfStep	#coq-Smallstep-CImp_2e_CS_IfStep
ref	0	BS_Eq₁	#coq-Smallstep-BS_Eq1
ref	0	AS_Id	#coq-Smallstep-AS_Id
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	CS_Par2	#coq-Smallstep-CImp_2e_CS_Par2
ref	0	CS_IfStep	#coq-Smallstep-CImp_2e_CS_IfStep
ref	0	BS_Eq	#coq-Smallstep-BS_Eq
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	CS_Par2	#coq-Smallstep-CImp_2e_CS_Par2
ref	0	CS_IfTrue	#coq-Smallstep-CImp_2e_CS_IfTrue
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	CS_Par2	#coq-Smallstep-CImp_2e_CS_Par2
ref	0	CS_SeqStep	#coq-Smallstep-CImp_2e_CS_SeqStep
ref	0	CS_AsgnStep	#coq-Smallstep-CImp_2e_CS_AsgnStep
ref	0	AS_P₁	#coq-Smallstep-AS_P1
ref	0	AS_Id	#coq-Smallstep-AS_Id
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	CS_Par2	#coq-Smallstep-CImp_2e_CS_Par2
ref	0	CS_SeqStep	#coq-Smallstep-CImp_2e_CS_SeqStep
ref	0	CS_AsgnStep	#coq-Smallstep-CImp_2e_CS_AsgnStep
ref	0	AS_P	#coq-Smallstep-AS_P
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	CS_Par2	#coq-Smallstep-CImp_2e_CS_Par2
ref	0	CS_SeqStep	#coq-Smallstep-CImp_2e_CS_SeqStep
ref	0	CS_Asgn	#coq-Smallstep-CImp_2e_CS_Asgn
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	CS_Par2	#coq-Smallstep-CImp_2e_CS_Par2
ref	0	CS_SeqFinish	#coq-Smallstep-CImp_2e_CS_SeqFinish
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	CS_Par2	#coq-Smallstep-CImp_2e_CS_Par2
ref	0	CS_While	#coq-Smallstep-CImp_2e_CS_While
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	CS_Par2	#coq-Smallstep-CImp_2e_CS_Par2
ref	0	CS_IfStep	#coq-Smallstep-CImp_2e_CS_IfStep
ref	0	BS_Eq₁	#coq-Smallstep-BS_Eq1
ref	0	AS_Id	#coq-Smallstep-AS_Id
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	CS_Par2	#coq-Smallstep-CImp_2e_CS_Par2
ref	0	CS_IfStep	#coq-Smallstep-CImp_2e_CS_IfStep
ref	0	BS_Eq	#coq-Smallstep-BS_Eq
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	CS_Par2	#coq-Smallstep-CImp_2e_CS_Par2
ref	0	CS_IfTrue	#coq-Smallstep-CImp_2e_CS_IfTrue
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	CS_Par2	#coq-Smallstep-CImp_2e_CS_Par2
ref	0	CS_SeqStep	#coq-Smallstep-CImp_2e_CS_SeqStep
ref	0	CS_AsgnStep	#coq-Smallstep-CImp_2e_CS_AsgnStep
ref	0	AS_P₁	#coq-Smallstep-AS_P1
ref	0	AS_Id	#coq-Smallstep-AS_Id
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	CS_Par2	#coq-Smallstep-CImp_2e_CS_Par2
ref	0	CS_SeqStep	#coq-Smallstep-CImp_2e_CS_SeqStep
ref	0	CS_AsgnStep	#coq-Smallstep-CImp_2e_CS_AsgnStep
ref	0	AS_P	#coq-Smallstep-AS_P
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	CS_Par2	#coq-Smallstep-CImp_2e_CS_Par2
ref	0	CS_SeqStep	#coq-Smallstep-CImp_2e_CS_SeqStep
ref	0	CS_Asgn	#coq-Smallstep-CImp_2e_CS_Asgn
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	CS_Par1	#coq-Smallstep-CImp_2e_CS_Par1
ref	0	CS_Asgn	#coq-Smallstep-CImp_2e_CS_Asgn
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	CS_Par2	#coq-Smallstep-CImp_2e_CS_Par2
ref	0	CS_SeqFinish	#coq-Smallstep-CImp_2e_CS_SeqFinish
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	CS_Par2	#coq-Smallstep-CImp_2e_CS_Par2
ref	0	CS_While	#coq-Smallstep-CImp_2e_CS_While
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	CS_Par2	#coq-Smallstep-CImp_2e_CS_Par2
ref	0	CS_IfStep	#coq-Smallstep-CImp_2e_CS_IfStep
ref	0	BS_Eq₁	#coq-Smallstep-BS_Eq1
ref	0	AS_Id	#coq-Smallstep-AS_Id
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	CS_Par2	#coq-Smallstep-CImp_2e_CS_Par2
ref	0	CS_IfStep	#coq-Smallstep-CImp_2e_CS_IfStep
ref	0	BS_Eq	#coq-Smallstep-BS_Eq
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	CS_Par2	#coq-Smallstep-CImp_2e_CS_Par2
ref	0	CS_IfFalse	#coq-Smallstep-CImp_2e_CS_IfFalse
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	CS_ParDone	#coq-Smallstep-CImp_2e_CS_ParDone
ref	0	multi_refl	#coq-Smallstep-multi_refl
"#

/-- Links of the Coq block `(links := 63)`. -/
def b63 : String := r#"
def	0	par_body_n__Sn	coq-Smallstep-CImp_2e_par_body_n__Sn
def	0	n	coq-Smallstep-n_3a_322
def	0	st	coq-Smallstep-st_3a_323
ref	0	st	#coq-Smallstep-st_3a_323
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Smallstep-n_3a_322
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	st	#coq-Smallstep-st_3a_323
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	par_loop	#coq-Smallstep-CImp_2e_par_loop
ref	0	/	#coq-Smallstep-1ac4746b7263e82a2c39e7596bcbcd58
ref	0	st	#coq-Smallstep-st_3a_323
ref	0	-->*	#coq-Smallstep-1ac4746b7263e82a2c39e7596bcbcd58
ref	0	par_loop	#coq-Smallstep-CImp_2e_par_loop
ref	0	/	#coq-Smallstep-1ac4746b7263e82a2c39e7596bcbcd58
ref	0	(	#coq-Smallstep-1ac4746b7263e82a2c39e7596bcbcd58
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-Smallstep-n_3a_322
ref	0	st	#coq-Smallstep-st_3a_323
ref	0	)	#coq-Smallstep-1ac4746b7263e82a2c39e7596bcbcd58
"#

/-- Links of the Coq block `(links := 64)`. -/
def b64 : String := r#"
def	0	par_body_n	coq-Smallstep-CImp_2e_par_body_n
def	0	n	coq-Smallstep-n_3a_324
def	0	st	coq-Smallstep-st_3a_325
ref	0	st	#coq-Smallstep-st_3a_325
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	st	#coq-Smallstep-st_3a_325
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	st'	coq-Smallstep-st_27__3a_326
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	par_loop	#coq-Smallstep-CImp_2e_par_loop
ref	0	/	#coq-Smallstep-1ac4746b7263e82a2c39e7596bcbcd58
ref	0	st	#coq-Smallstep-st_3a_325
ref	0	-->*	#coq-Smallstep-1ac4746b7263e82a2c39e7596bcbcd58
ref	0	par_loop	#coq-Smallstep-CImp_2e_par_loop
ref	0	/	#coq-Smallstep-1ac4746b7263e82a2c39e7596bcbcd58
ref	0	st'	#coq-Smallstep-st_27__3a_326
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	st'	#coq-Smallstep-st_27__3a_326
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Smallstep-n_3a_324
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	st'	#coq-Smallstep-st_27__3a_326
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 65)`. -/
def b65 : String := r#"
def	0	par_loop_any_X	coq-Smallstep-CImp_2e_par_loop_any_X
def	0	n	coq-Smallstep-n_3a_327
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	st'	coq-Smallstep-st_27__3a_328
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	par_loop	#coq-Smallstep-CImp_2e_par_loop
ref	0	/	#coq-Smallstep-1ac4746b7263e82a2c39e7596bcbcd58
ref	0	-->*	#coq-Smallstep-1ac4746b7263e82a2c39e7596bcbcd58
ref	0	skip	#coq-Smallstep-CImp_2e__3a_com_3a_com_scope_3a__27_skip_27_
ref	0	/	#coq-Smallstep-1ac4746b7263e82a2c39e7596bcbcd58
ref	0	st'	#coq-Smallstep-st_27__3a_328
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	st'	#coq-Smallstep-st_27__3a_328
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Smallstep-n_3a_327
ref	0	par_body_n	#coq-Smallstep-CImp_2e_par_body_n
ref	0	multi_trans	#coq-Smallstep-multi_trans
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	par_loop	#coq-Smallstep-CImp_2e_par_loop
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	CS_Par1	#coq-Smallstep-CImp_2e_CS_Par1
ref	0	CS_Asgn	#coq-Smallstep-CImp_2e_CS_Asgn
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	CS_Par2	#coq-Smallstep-CImp_2e_CS_Par2
ref	0	CS_While	#coq-Smallstep-CImp_2e_CS_While
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	CS_Par2	#coq-Smallstep-CImp_2e_CS_Par2
ref	0	CS_IfStep	#coq-Smallstep-CImp_2e_CS_IfStep
ref	0	BS_Eq₁	#coq-Smallstep-BS_Eq1
ref	0	AS_Id	#coq-Smallstep-AS_Id
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	CS_Par2	#coq-Smallstep-CImp_2e_CS_Par2
ref	0	CS_IfStep	#coq-Smallstep-CImp_2e_CS_IfStep
ref	0	BS_Eq	#coq-Smallstep-BS_Eq
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	CS_Par2	#coq-Smallstep-CImp_2e_CS_Par2
ref	0	CS_IfFalse	#coq-Smallstep-CImp_2e_CS_IfFalse
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	CS_ParDone	#coq-Smallstep-CImp_2e_CS_ParDone
ref	0	multi_refl	#coq-Smallstep-multi_refl
ref	0	CImp	#coq-Smallstep-CImp
"#

/-- Links of the Coq block `(links := 66)`. -/
def b66 : String := r#"
def	0	stack	coq-Smallstep-stack
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	prog	coq-Smallstep-prog
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
def	0	stack_step	coq-Smallstep-stack_step
def	0	st	coq-Smallstep-st_3a_329
ref	0	prog	#coq-Smallstep-prog
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	stack	#coq-Smallstep-stack
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	prog	#coq-Smallstep-prog
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	stack	#coq-Smallstep-stack
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	SS_Push	coq-Smallstep-SS_Push
def	0	stk	coq-Smallstep-stk_3a_332
def	0	n	coq-Smallstep-n_3a_333
def	0	p	coq-Smallstep-p_3a_334
ref	0	stack_step	@Smallstep
ref	0	st	#coq-Smallstep-st_3a_329
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	n	#coq-Smallstep-n_3a_333
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	p	#coq-Smallstep-p_3a_334
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	stk	#coq-Smallstep-stk_3a_332
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	p	#coq-Smallstep-p_3a_334
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	n	#coq-Smallstep-n_3a_333
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	stk	#coq-Smallstep-stk_3a_332
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
def	0	SS_Load	coq-Smallstep-SS_Load
def	0	stk	coq-Smallstep-stk_3a_335
def	0	i	coq-Smallstep-i_3a_336
def	0	p	coq-Smallstep-p_3a_337
ref	0	stack_step	@Smallstep
ref	0	st	#coq-Smallstep-st_3a_329
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	i	#coq-Smallstep-i_3a_336
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	p	#coq-Smallstep-p_3a_337
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	stk	#coq-Smallstep-stk_3a_335
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	p	#coq-Smallstep-p_3a_337
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	st	#coq-Smallstep-st_3a_329
ref	0	i	#coq-Smallstep-i_3a_336
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	stk	#coq-Smallstep-stk_3a_335
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
def	0	SS_P	coq-Smallstep-SS_P
def	0	stk	coq-Smallstep-stk_3a_338
def	0	n	coq-Smallstep-n_3a_339
def	0	m	coq-Smallstep-m_3a_340
def	0	p	coq-Smallstep-p_3a_341
ref	0	stack_step	@Smallstep
ref	0	st	#coq-Smallstep-st_3a_329
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	p	#coq-Smallstep-p_3a_341
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	n	#coq-Smallstep-n_3a_339
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	m	#coq-Smallstep-m_3a_340
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	stk	#coq-Smallstep-stk_3a_338
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	p	#coq-Smallstep-p_3a_341
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	m	#coq-Smallstep-m_3a_340
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-Smallstep-n_3a_339
ref	0	)::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	stk	#coq-Smallstep-stk_3a_338
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
def	0	SS_Minus	coq-Smallstep-SS_Minus
def	0	stk	coq-Smallstep-stk_3a_342
def	0	n	coq-Smallstep-n_3a_343
def	0	m	coq-Smallstep-m_3a_344
def	0	p	coq-Smallstep-p_3a_345
ref	0	stack_step	@Smallstep
ref	0	st	#coq-Smallstep-st_3a_329
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	p	#coq-Smallstep-p_3a_345
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	n	#coq-Smallstep-n_3a_343
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	m	#coq-Smallstep-m_3a_344
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	stk	#coq-Smallstep-stk_3a_342
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	p	#coq-Smallstep-p_3a_345
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	m	#coq-Smallstep-m_3a_344
ref	0	-	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#::nat_scope:x_'-'_x
ref	0	n	#coq-Smallstep-n_3a_343
ref	0	)::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	stk	#coq-Smallstep-stk_3a_342
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
def	0	SS_Mult	coq-Smallstep-SS_Mult
def	0	stk	coq-Smallstep-stk_3a_346
def	0	n	coq-Smallstep-n_3a_347
def	0	m	coq-Smallstep-m_3a_348
def	0	p	coq-Smallstep-p_3a_349
ref	0	stack_step	@Smallstep
ref	0	st	#coq-Smallstep-st_3a_329
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	p	#coq-Smallstep-p_3a_349
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	n	#coq-Smallstep-n_3a_347
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	m	#coq-Smallstep-m_3a_348
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	stk	#coq-Smallstep-stk_3a_346
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	p	#coq-Smallstep-p_3a_349
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	m	#coq-Smallstep-m_3a_348
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	n	#coq-Smallstep-n_3a_347
ref	0	)::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	stk	#coq-Smallstep-stk_3a_346
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
def	0	stack_step_deterministic	coq-Smallstep-stack_step_deterministic
def	0	st	coq-Smallstep-st_3a_350
ref	0	deterministic	#coq-Smallstep-deterministic
ref	0	stack_step	#coq-Smallstep-stack_step
ref	0	st	#coq-Smallstep-st_3a_350
ref	0	deterministic	#coq-Smallstep-deterministic
def	0	stack_multistep	coq-Smallstep-stack_multistep
def	0	st	coq-Smallstep-st_3a_351
ref	0	multi	#coq-Smallstep-multi
ref	0	stack_step	#coq-Smallstep-stack_step
ref	0	st	#coq-Smallstep-st_3a_351
"#

/-- Links of the Coq block `(links := 67)`. -/
def b67 : String := r#"
def	0	compiler_is_correct_statement	coq-Smallstep-compiler_is_correct_statement
def	0	compiler_is_correct	coq-Smallstep-compiler_is_correct
ref	0	compiler_is_correct_statement	#coq-Smallstep-compiler_is_correct_statement
"#

/-- Links of the Coq block `(links := 68)`. -/
def b68 : String := r#"
def	0	step_example1	coq-Smallstep-step_example1
ref	0	(	#coq-Smallstep-a781e4b1e2c022f0326182a9bd099911
ref	0	P	#coq-Smallstep-P
ref	0	C	#coq-Smallstep-C
ref	0	P	#coq-Smallstep-P
ref	0	C	#coq-Smallstep-C
ref	0	C	#coq-Smallstep-C
ref	2	)	#coq-Smallstep-a781e4b1e2c022f0326182a9bd099911
ref	0	-->*	#coq-Smallstep-a781e4b1e2c022f0326182a9bd099911
ref	0	(	#coq-Smallstep-a781e4b1e2c022f0326182a9bd099911
ref	0	C	#coq-Smallstep-C
ref	0	)	#coq-Smallstep-a781e4b1e2c022f0326182a9bd099911
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	P	#coq-Smallstep-P
ref	0	C	#coq-Smallstep-C
ref	0	C	#coq-Smallstep-C
ref	0	ST_P₂	#coq-Smallstep-ST_P2
ref	0	v_C	#coq-Smallstep-v_C
ref	0	ST_PCC	#coq-Smallstep-ST_PCC
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	C	#coq-Smallstep-C
ref	0	ST_PCC	#coq-Smallstep-ST_PCC
ref	0	multi_refl	#coq-Smallstep-multi_refl
"#

/-- Links of the Coq block `(links := 69)`. -/
def b69 : String := r#"
ref	0	step	#coq-Smallstep-step
ref	0	value	#coq-Smallstep-value
def	0	step_example1'	coq-Smallstep-step_example1_27_
ref	0	(	#coq-Smallstep-a781e4b1e2c022f0326182a9bd099911
ref	0	P	#coq-Smallstep-P
ref	0	C	#coq-Smallstep-C
ref	0	P	#coq-Smallstep-P
ref	0	C	#coq-Smallstep-C
ref	0	C	#coq-Smallstep-C
ref	2	)	#coq-Smallstep-a781e4b1e2c022f0326182a9bd099911
ref	0	-->*	#coq-Smallstep-a781e4b1e2c022f0326182a9bd099911
ref	0	(	#coq-Smallstep-a781e4b1e2c022f0326182a9bd099911
ref	0	C	#coq-Smallstep-C
ref	0	)	#coq-Smallstep-a781e4b1e2c022f0326182a9bd099911
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	multi_refl	#coq-Smallstep-multi_refl
"#

/-- Links of the Coq block `(links := 70)`. -/
def b70 : String := r#"
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	multi_refl	#coq-Smallstep-multi_refl
def	0	step_example1''	coq-Smallstep-step_example1_27__27_
ref	0	(	#coq-Smallstep-a781e4b1e2c022f0326182a9bd099911
ref	0	P	#coq-Smallstep-P
ref	0	C	#coq-Smallstep-C
ref	0	P	#coq-Smallstep-P
ref	0	C	#coq-Smallstep-C
ref	0	C	#coq-Smallstep-C
ref	2	)	#coq-Smallstep-a781e4b1e2c022f0326182a9bd099911
ref	0	-->*	#coq-Smallstep-a781e4b1e2c022f0326182a9bd099911
ref	0	(	#coq-Smallstep-a781e4b1e2c022f0326182a9bd099911
ref	0	C	#coq-Smallstep-C
ref	0	)	#coq-Smallstep-a781e4b1e2c022f0326182a9bd099911
"#

/-- Links of the Coq block `(links := 71)`. -/
def b71 : String := r#"
def	0	step_example1'''	coq-Smallstep-step_example1_27__27__27_
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	e'	coq-Smallstep-e_27__3a_352
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	(	#coq-Smallstep-a781e4b1e2c022f0326182a9bd099911
ref	0	P	#coq-Smallstep-P
ref	0	C	#coq-Smallstep-C
ref	0	P	#coq-Smallstep-P
ref	0	C	#coq-Smallstep-C
ref	0	C	#coq-Smallstep-C
ref	2	)	#coq-Smallstep-a781e4b1e2c022f0326182a9bd099911
ref	0	-->*	#coq-Smallstep-a781e4b1e2c022f0326182a9bd099911
ref	0	e'	#coq-Smallstep-e_27__3a_352
"#

/-- Links of the Coq block `(links := 72)`. -/
def b72 : String := r#"
def	0	normalize_ex	coq-Smallstep-normalize_ex
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	e'	coq-Smallstep-e_27__3a_353
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	(	#coq-Smallstep-a781e4b1e2c022f0326182a9bd099911
ref	0	P	#coq-Smallstep-P
ref	0	C	#coq-Smallstep-C
ref	0	P	#coq-Smallstep-P
ref	0	C	#coq-Smallstep-C
ref	0	C	#coq-Smallstep-C
ref	2	)	#coq-Smallstep-a781e4b1e2c022f0326182a9bd099911
ref	0	-->*	#coq-Smallstep-a781e4b1e2c022f0326182a9bd099911
ref	0	e'	#coq-Smallstep-e_27__3a_353
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	value	#coq-Smallstep-value
ref	0	e'	#coq-Smallstep-e_27__3a_353
"#

/-- Links of the Coq block `(links := 73)`. -/
def b73 : String := r#"
def	0	normalize_ex'	coq-Smallstep-normalize_ex_27_
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	e'	coq-Smallstep-e_27__3a_354
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	(	#coq-Smallstep-a781e4b1e2c022f0326182a9bd099911
ref	0	P	#coq-Smallstep-P
ref	0	C	#coq-Smallstep-C
ref	0	P	#coq-Smallstep-P
ref	0	C	#coq-Smallstep-C
ref	0	C	#coq-Smallstep-C
ref	2	)	#coq-Smallstep-a781e4b1e2c022f0326182a9bd099911
ref	0	-->*	#coq-Smallstep-a781e4b1e2c022f0326182a9bd099911
ref	0	e'	#coq-Smallstep-e_27__3a_354
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	value	#coq-Smallstep-value
ref	0	e'	#coq-Smallstep-e_27__3a_354
"#

end PLF.Smallstep.CoqLinks

/-!
The identifier links of the Coq blocks of `SLF.Rules`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace SLF.Rules.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	LibSepReference	@LibSepReference
ref	0	Basic	@Basic
ref	0	trm	#coq-LibSepReference-trm
ref	0	val	#coq-LibSepReference-val
ref	0	loc	#coq-LibSepReference-loc
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	val	#coq-LibSepReference-val
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	triple_seq	coq-Rules-triple_seq
def	0	t₁	coq-Rules-t1_3a_1
def	0	t₂	coq-Rules-t2_3a_2
def	0	H	coq-Rules-H_3a_3
def	0	Q	coq-Rules-Q_3a_4
def	0	H₁	coq-Rules-H1_3a_5
ref	0	triple	#coq-LibSepReference-triple
ref	0	t₁	#coq-Rules-t1_3a_1
ref	0	H	#coq-Rules-H_3a_3
ref	0	H₁	#coq-Rules-H1_3a_5
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	t₂	#coq-Rules-t2_3a_2
ref	0	H₁	#coq-Rules-H1_3a_5
ref	0	Q	#coq-Rules-Q_3a_4
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	trm_seq	#coq-LibSepReference-trm_seq
ref	0	t₁	#coq-Rules-t1_3a_1
ref	0	t₂	#coq-Rules-t2_3a_2
ref	0	H	#coq-Rules-H_3a_3
ref	0	Q	#coq-Rules-Q_3a_4
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	triple_let	coq-Rules-triple_let
def	0	x	coq-Rules-x_3a_6
def	0	t₁	coq-Rules-t1_3a_7
def	0	t₂	coq-Rules-t2_3a_8
def	0	Q₁	coq-Rules-Q1_3a_9
def	0	H	coq-Rules-H_3a_10
def	0	Q	coq-Rules-Q_3a_11
ref	0	triple	#coq-LibSepReference-triple
ref	0	t₁	#coq-Rules-t1_3a_7
ref	0	H	#coq-Rules-H_3a_10
ref	0	Q₁	#coq-Rules-Q1_3a_9
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	v₁	coq-Rules-v1_3a_12
ref	0	triple	#coq-LibSepReference-triple
ref	0	subst	#coq-LibSepReference-subst
ref	0	x	#coq-Rules-x_3a_6
ref	0	v₁	#coq-Rules-v1_3a_12
ref	0	t₂	#coq-Rules-t2_3a_8
ref	0	Q₁	#coq-Rules-Q1_3a_9
ref	0	v₁	#coq-Rules-v1_3a_12
ref	0	Q	#coq-Rules-Q_3a_11
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	trm_let	#coq-LibSepReference-trm_let
ref	0	x	#coq-Rules-x_3a_6
ref	0	t₁	#coq-Rules-t1_3a_7
ref	0	t₂	#coq-Rules-t2_3a_8
ref	0	H	#coq-Rules-H_3a_10
ref	0	Q	#coq-Rules-Q_3a_11
ref	0	eval_let	#coq-LibSepReference-eval_let
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	triple_if_case	coq-Rules-triple_if_case
def	0	b	coq-Rules-b_3a_13
def	0	t₁	coq-Rules-t1_3a_14
def	0	t₂	coq-Rules-t2_3a_15
def	0	H	coq-Rules-H_3a_16
def	0	Q	coq-Rules-Q_3a_17
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	b	#coq-Rules-b_3a_13
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	t₁	#coq-Rules-t1_3a_14
ref	0	H	#coq-Rules-H_3a_16
ref	0	Q	#coq-Rules-Q_3a_17
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	b	#coq-Rules-b_3a_13
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	t₂	#coq-Rules-t2_3a_15
ref	0	H	#coq-Rules-H_3a_16
ref	0	Q	#coq-Rules-Q_3a_17
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	trm_if	#coq-LibSepReference-trm_if
ref	0	val_bool	#coq-LibSepReference-val_bool
ref	0	b	#coq-Rules-b_3a_13
ref	0	t₁	#coq-Rules-t1_3a_14
ref	0	t₂	#coq-Rules-t2_3a_15
ref	0	H	#coq-Rules-H_3a_16
ref	0	Q	#coq-Rules-Q_3a_17
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	triple_if	coq-Rules-triple_if
def	0	b	coq-Rules-b_3a_18
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
def	0	t₁	coq-Rules-t1_3a_19
def	0	t₂	coq-Rules-t2_3a_20
def	0	H	coq-Rules-H_3a_21
def	0	Q	coq-Rules-Q_3a_22
ref	0	triple	#coq-LibSepReference-triple
ref	0	b	#coq-Rules-b_3a_18
ref	0	t₁	#coq-Rules-t1_3a_19
ref	0	t₂	#coq-Rules-t2_3a_20
ref	0	H	#coq-Rules-H_3a_21
ref	0	Q	#coq-Rules-Q_3a_22
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	trm_if	#coq-LibSepReference-trm_if
ref	0	b	#coq-Rules-b_3a_18
ref	0	t₁	#coq-Rules-t1_3a_19
ref	0	t₂	#coq-Rules-t2_3a_20
ref	0	H	#coq-Rules-H_3a_21
ref	0	Q	#coq-Rules-Q_3a_22
ref	0	eval_if	#coq-LibSepReference-eval_if
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	triple_val	coq-Rules-triple_val
def	0	v	coq-Rules-v_3a_23
def	0	H	coq-Rules-H_3a_24
def	0	Q	coq-Rules-Q_3a_25
ref	0	H	#coq-Rules-H_3a_24
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	Q	#coq-Rules-Q_3a_25
ref	0	v	#coq-Rules-v_3a_23
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	trm_val	#coq-LibSepReference-trm_val
ref	0	v	#coq-Rules-v_3a_23
ref	0	H	#coq-Rules-H_3a_24
ref	0	Q	#coq-Rules-Q_3a_25
ref	0	eval_val	#coq-LibSepReference-eval_val
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	triple_val_minimal	coq-Rules-triple_val_minimal
def	0	v	coq-Rules-v_3a_26
ref	0	triple	#coq-LibSepReference-triple
ref	0	trm_val	#coq-LibSepReference-trm_val
ref	0	v	#coq-Rules-v_3a_26
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
def	0	r	coq-Rules-r_3a_27
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Rules-r_3a_27
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	v	#coq-Rules-v_3a_26
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	triple_val'	coq-Rules-triple_val_27_
def	0	v	coq-Rules-v_3a_28
def	0	H	coq-Rules-H_3a_29
def	0	Q	coq-Rules-Q_3a_30
ref	0	H	#coq-Rules-H_3a_29
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	Q	#coq-Rules-Q_3a_30
ref	0	v	#coq-Rules-v_3a_28
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	trm_val	#coq-LibSepReference-trm_val
ref	0	v	#coq-Rules-v_3a_28
ref	0	H	#coq-Rules-H_3a_29
ref	0	Q	#coq-Rules-Q_3a_30
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	triple_fun	coq-Rules-triple_fun
def	0	x	coq-Rules-x_3a_31
def	0	t₁	coq-Rules-t1_3a_32
def	0	H	coq-Rules-H_3a_33
def	0	Q	coq-Rules-Q_3a_34
ref	0	H	#coq-Rules-H_3a_33
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	Q	#coq-Rules-Q_3a_34
ref	0	val_fun	#coq-LibSepReference-val_fun
ref	0	x	#coq-Rules-x_3a_31
ref	0	t₁	#coq-Rules-t1_3a_32
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	trm_fun	#coq-LibSepReference-trm_fun
ref	0	x	#coq-Rules-x_3a_31
ref	0	t₁	#coq-Rules-t1_3a_32
ref	0	H	#coq-Rules-H_3a_33
ref	0	Q	#coq-Rules-Q_3a_34
ref	0	eval_fun	#coq-LibSepReference-eval_fun
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	triple_fix	coq-Rules-triple_fix
def	0	f	coq-Rules-f_3a_35
def	0	x	coq-Rules-x_3a_36
def	0	t₁	coq-Rules-t1_3a_37
def	0	H	coq-Rules-H_3a_38
def	0	Q	coq-Rules-Q_3a_39
ref	0	H	#coq-Rules-H_3a_38
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	Q	#coq-Rules-Q_3a_39
ref	0	val_fix	#coq-LibSepReference-val_fix
ref	0	f	#coq-Rules-f_3a_35
ref	0	x	#coq-Rules-x_3a_36
ref	0	t₁	#coq-Rules-t1_3a_37
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	trm_fix	#coq-LibSepReference-trm_fix
ref	0	f	#coq-Rules-f_3a_35
ref	0	x	#coq-Rules-x_3a_36
ref	0	t₁	#coq-Rules-t1_3a_37
ref	0	H	#coq-Rules-H_3a_38
ref	0	Q	#coq-Rules-Q_3a_39
ref	0	eval_fix	#coq-LibSepReference-eval_fix
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
def	0	triple_app_fun	coq-Rules-triple_app_fun
def	0	x	coq-Rules-x_3a_40
def	0	v₁	coq-Rules-v1_3a_41
def	0	v₂	coq-Rules-v2_3a_42
def	0	t₁	coq-Rules-t1_3a_43
def	0	H	coq-Rules-H_3a_44
def	0	Q	coq-Rules-Q_3a_45
ref	0	v₁	#coq-Rules-v1_3a_41
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_fun	#coq-LibSepReference-val_fun
ref	0	x	#coq-Rules-x_3a_40
ref	0	t₁	#coq-Rules-t1_3a_43
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	subst	#coq-LibSepReference-subst
ref	0	x	#coq-Rules-x_3a_40
ref	0	v₂	#coq-Rules-v2_3a_42
ref	0	t₁	#coq-Rules-t1_3a_43
ref	0	H	#coq-Rules-H_3a_44
ref	0	Q	#coq-Rules-Q_3a_45
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	v₁	#coq-Rules-v1_3a_41
ref	0	v₂	#coq-Rules-v2_3a_42
ref	0	H	#coq-Rules-H_3a_44
ref	0	Q	#coq-Rules-Q_3a_45
ref	0	eval_app_fun	#coq-LibSepReference-eval_app_fun
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	triple_app_fix	coq-Rules-triple_app_fix
def	0	v₁	coq-Rules-v1_3a_46
def	0	v₂	coq-Rules-v2_3a_47
def	0	f	coq-Rules-f_3a_48
def	0	x	coq-Rules-x_3a_49
def	0	t₁	coq-Rules-t1_3a_50
def	0	H	coq-Rules-H_3a_51
def	0	Q	coq-Rules-Q_3a_52
ref	0	v₁	#coq-Rules-v1_3a_46
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_fix	#coq-LibSepReference-val_fix
ref	0	f	#coq-Rules-f_3a_48
ref	0	x	#coq-Rules-x_3a_49
ref	0	t₁	#coq-Rules-t1_3a_50
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	subst	#coq-LibSepReference-subst
ref	0	x	#coq-Rules-x_3a_49
ref	0	v₂	#coq-Rules-v2_3a_47
ref	0	subst	#coq-LibSepReference-subst
ref	0	f	#coq-Rules-f_3a_48
ref	0	v₁	#coq-Rules-v1_3a_46
ref	0	t₁	#coq-Rules-t1_3a_50
ref	0	H	#coq-Rules-H_3a_51
ref	0	Q	#coq-Rules-Q_3a_52
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	v₁	#coq-Rules-v1_3a_46
ref	0	v₂	#coq-Rules-v2_3a_47
ref	0	H	#coq-Rules-H_3a_51
ref	0	Q	#coq-Rules-Q_3a_52
ref	0	eval_app_fix	#coq-LibSepReference-eval_app_fix
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	eval_add	coq-Rules-eval_add
def	0	s	coq-Rules-s_3a_53
def	0	n₁	coq-Rules-n1_3a_54
def	0	n₂	coq-Rules-n2_3a_55
def	0	Q	coq-Rules-Q_3a_56
ref	0	Q	#coq-Rules-Q_3a_56
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	n₁	#coq-Rules-n1_3a_54
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	n₂	#coq-Rules-n2_3a_55
ref	0	s	#coq-Rules-s_3a_53
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	eval	#coq-LibSepReference-eval
ref	0	s	#coq-Rules-s_3a_53
ref	0	val_add	#coq-LibSepReference-val_add
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	n₁	#coq-Rules-n1_3a_54
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	n₂	#coq-Rules-n2_3a_55
ref	0	Q	#coq-Rules-Q_3a_56
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
def	0	triple_add	coq-Rules-triple_add
def	0	n₁	coq-Rules-n1_3a_59
def	0	n₂	coq-Rules-n2_3a_60
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_add	#coq-LibSepReference-val_add
ref	0	n₁	#coq-Rules-n1_3a_59
ref	0	n₂	#coq-Rules-n2_3a_60
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
def	0	r	coq-Rules-r_3a_61
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Rules-r_3a_61
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	n₁	#coq-Rules-n1_3a_59
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	n₂	#coq-Rules-n2_3a_60
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	eval_add	#coq-Rules-eval_add
ref	0	hempty_inv	#coq-LibSepReference-SepSimplArgs_2e_hempty_inv
ref	0	hpure_intro	#coq-LibSepReference-SepSimplArgs_2e_hpure_intro
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
def	0	triple_add'	coq-Rules-triple_add_27_
def	0	H	coq-Rules-H_3a_62
def	0	Q	coq-Rules-Q_3a_63
def	0	n₁	coq-Rules-n1_3a_64
def	0	n₂	coq-Rules-n2_3a_65
ref	0	H	#coq-Rules-H_3a_62
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	Q	#coq-Rules-Q_3a_63
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	n₁	#coq-Rules-n1_3a_64
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	n₂	#coq-Rules-n2_3a_65
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_add	#coq-LibSepReference-val_add
ref	0	n₁	#coq-Rules-n1_3a_64
ref	0	n₂	#coq-Rules-n2_3a_65
ref	0	H	#coq-Rules-H_3a_62
ref	0	Q	#coq-Rules-Q_3a_63
ref	0	triple_conseq_frame	#coq-LibSepReference-triple_conseq_frame
ref	0	triple_add	#coq-Rules-triple_add
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
def	0	eval_div	coq-Rules-eval_div
def	0	s	coq-Rules-s_3a_66
def	0	n₁	coq-Rules-n1_3a_67
def	0	n₂	coq-Rules-n2_3a_68
def	0	Q	coq-Rules-Q_3a_69
ref	0	n₂	#coq-Rules-n2_3a_68
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-Rules-Q_3a_69
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	Z.quot	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z.quot
ref	0	n₁	#coq-Rules-n1_3a_67
ref	0	n₂	#coq-Rules-n2_3a_68
ref	0	s	#coq-Rules-s_3a_66
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	eval	#coq-LibSepReference-eval
ref	0	s	#coq-Rules-s_3a_66
ref	0	val_div	#coq-LibSepReference-val_div
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	n₁	#coq-Rules-n1_3a_67
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	n₂	#coq-Rules-n2_3a_68
ref	0	Q	#coq-Rules-Q_3a_69
def	0	triple_div	coq-Rules-triple_div
def	0	n₁	coq-Rules-n1_3a_72
def	0	n₂	coq-Rules-n2_3a_73
ref	0	n₂	#coq-Rules-n2_3a_73
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_div	#coq-LibSepReference-val_div
ref	0	n₁	#coq-Rules-n1_3a_72
ref	0	n₂	#coq-Rules-n2_3a_73
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
def	0	r	coq-Rules-r_3a_74
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Rules-r_3a_74
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	Z.quot	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z.quot
ref	0	n₁	#coq-Rules-n1_3a_72
ref	0	n₂	#coq-Rules-n2_3a_73
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	eval_div	#coq-Rules-eval_div
ref	0	hempty_inv	#coq-LibSepReference-SepSimplArgs_2e_hempty_inv
ref	0	hpure_intro	#coq-LibSepReference-SepSimplArgs_2e_hpure_intro
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
def	0	eval_rand	coq-Rules-eval_rand
def	0	s	coq-Rules-s_3a_75
def	0	n	coq-Rules-n_3a_76
def	0	Q	coq-Rules-Q_3a_77
ref	0	n	#coq-Rules-n_3a_76
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	n₁	coq-Rules-n1_3a_78
ref	0	n₁	#coq-Rules-n1_3a_78
ref	0	n	#coq-Rules-n_3a_76
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-Rules-Q_3a_77
ref	0	n₁	#coq-Rules-n1_3a_78
ref	0	s	#coq-Rules-s_3a_75
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	eval	#coq-LibSepReference-eval
ref	0	s	#coq-Rules-s_3a_75
ref	0	val_rand	#coq-LibSepReference-val_rand
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	n	#coq-Rules-n_3a_76
ref	0	Q	#coq-Rules-Q_3a_77
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
def	0	triple_rand	coq-Rules-triple_rand
def	0	n	coq-Rules-n_3a_81
ref	0	n	#coq-Rules-n_3a_81
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_rand	#coq-LibSepReference-val_rand
ref	0	n	#coq-Rules-n_3a_81
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
def	0	r	coq-Rules-r_3a_82
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	n₁	coq-Rules-n1_3a_83
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	r	#coq-Rules-r_3a_82
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	n₁	#coq-Rules-n1_3a_83
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	n₁	#coq-Rules-n1_3a_83
ref	0	n	#coq-Rules-n_3a_81
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
def	0	triple_ref	coq-Rules-triple_ref
def	0	v	coq-Rules-v_3a_84
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_ref	#coq-LibSepReference-val_ref
ref	0	v	#coq-Rules-v_3a_84
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
def	0	r	coq-Rules-r_3a_85
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	p	coq-Rules-p_3a_86
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Rules-r_3a_85
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_loc	#coq-LibSepReference-val_loc
ref	0	p	#coq-Rules-p_3a_86
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-Rules-p_3a_86
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	v	#coq-Rules-v_3a_84
ref	0	eval_ref	#coq-LibSepReference-eval_ref
ref	0	hempty_inv	#coq-LibSepReference-SepSimplArgs_2e_hempty_inv
ref	0	Fmap.update_empty	@LibSepReference
ref	0	hexists_intro	#coq-LibSepReference-SepSimplArgs_2e_hexists_intro
ref	0	hstar_hpure_l	#coq-LibSepReference-SepSimplArgs_2e_hstar_hpure_l
ref	0	hsingle_intro	#coq-LibSepReference-SepSimplArgs_2e_hsingle_intro
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
def	0	triple_ref'	coq-Rules-triple_ref_27_
def	0	v	coq-Rules-v_3a_87
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_ref	#coq-LibSepReference-val_ref
ref	0	v	#coq-Rules-v_3a_87
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
ref	0	funloc	#coq-LibSepReference-d1e35cef49ddf53b46b670034b3362a0
def	0	p	coq-Rules-p_3a_88
ref	0	⇒	#coq-LibSepReference-d1e35cef49ddf53b46b670034b3362a0
ref	0	p	#coq-Rules-p_3a_88
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	v	#coq-Rules-v_3a_87
ref	0	triple_ref	#coq-Rules-triple_ref
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
def	0	triple_free'	coq-Rules-triple_free_27_
def	0	p	coq-Rules-p_3a_91
def	0	v	coq-Rules-v_3a_92
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_free	#coq-LibSepReference-val_free
ref	0	val_loc	#coq-LibSepReference-val_loc
ref	0	p	#coq-Rules-p_3a_91
ref	0	p	#coq-Rules-p_3a_91
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	v	#coq-Rules-v_3a_92
def	0	r	coq-Rules-r_3a_93
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Rules-r_3a_93
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_unit	#coq-LibSepReference-val_unit
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
"#

/-- Links of the Coq block `(links := 22)`. -/
def b22 : String := r#"
def	0	triple_free	coq-Rules-triple_free
def	0	p	coq-Rules-p_3a_94
def	0	v	coq-Rules-v_3a_95
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_free	#coq-LibSepReference-val_free
ref	0	val_loc	#coq-LibSepReference-val_loc
ref	0	p	#coq-Rules-p_3a_94
ref	0	p	#coq-Rules-p_3a_94
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	v	#coq-Rules-v_3a_95
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
ref	0	triple_conseq	#coq-LibSepReference-triple_conseq
ref	0	triple_free'	#coq-Rules-triple_free_27_
"#

/-- Links of the Coq block `(links := 23)`. -/
def b23 : String := r#"
def	0	triple_get	coq-Rules-triple_get
def	0	v	coq-Rules-v_3a_96
def	0	p	coq-Rules-p_3a_97
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_get	#coq-LibSepReference-val_get
ref	0	p	#coq-Rules-p_3a_97
ref	0	p	#coq-Rules-p_3a_97
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	v	#coq-Rules-v_3a_96
def	0	r	coq-Rules-r_3a_98
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Rules-r_3a_98
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	v	#coq-Rules-v_3a_96
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-Rules-p_3a_97
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	v	#coq-Rules-v_3a_96
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	hsingle_inv	#coq-LibSepReference-SepSimplArgs_2e_hsingle_inv
ref	0	eval_get	#coq-LibSepReference-eval_get
ref	0	Fmap.indom_single	@LibSepReference
ref	0	hstar_hpure_l	#coq-LibSepReference-SepSimplArgs_2e_hstar_hpure_l
ref	0	Fmap.read_single	@LibSepReference
"#

/-- Links of the Coq block `(links := 24)`. -/
def b24 : String := r#"
def	0	triple_set	coq-Rules-triple_set
def	0	w	coq-Rules-w_3a_99
def	0	p	coq-Rules-p_3a_100
def	0	v	coq-Rules-v_3a_101
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_set	#coq-LibSepReference-val_set
ref	0	val_loc	#coq-LibSepReference-val_loc
ref	0	p	#coq-Rules-p_3a_100
ref	0	v	#coq-Rules-v_3a_101
ref	0	p	#coq-Rules-p_3a_100
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	w	#coq-Rules-w_3a_99
def	0	r	coq-Rules-r_3a_102
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Rules-r_3a_102
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_unit	#coq-LibSepReference-val_unit
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-Rules-p_3a_100
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	v	#coq-Rules-v_3a_101
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
"#

/-- Links of the Coq block `(links := 25)`. -/
def b25 : String := r#"
def	0	ExamplePrograms	coq-Rules-ExamplePrograms
ref	0	ProgramSyntax	#coq-LibSepReference-ProgramSyntax
"#

/-- Links of the Coq block `(links := 26)`. -/
def b26 : String := r#"
def	0	incr	coq-Rules-ExamplePrograms_2e_incr
ref	0	val	#coq-LibSepReference-val
ref	0	val_fun	#coq-LibSepReference-val_fun
ref	0	trm_let	#coq-LibSepReference-trm_let
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	val_get	#coq-LibSepReference-val_get
ref	0	trm_var	#coq-LibSepReference-trm_var
ref	0	trm_let	#coq-LibSepReference-trm_let
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	val_add	#coq-LibSepReference-val_add
ref	0	trm_var	#coq-LibSepReference-trm_var
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	val_set	#coq-LibSepReference-val_set
ref	0	trm_var	#coq-LibSepReference-trm_var
ref	0	trm_var	#coq-LibSepReference-trm_var
"#

/-- Links of the Coq block `(links := 27)`. -/
def b27 : String := r#"
def	0	incr'	coq-Rules-ExamplePrograms_2e_incr_27_
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fun	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	⇒	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	!	#coq-LibSepReference-27f9d9ef09cb3e20c393642accbfc5d1
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	m	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	+	#coq-LibSepReference-590da34eb63eef1c68773c655749c128
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	:=	#coq-LibSepReference-e0633f114fcb17e965cb872e30ce07a5
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	m	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 28)`. -/
def b28 : String := r#"
def	0	incr_eq_incr'	coq-Rules-ExamplePrograms_2e_incr_eq_incr_27_
ref	0	incr	#coq-Rules-ExamplePrograms_2e_incr
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	incr'	#coq-Rules-ExamplePrograms_2e_incr_27_
"#

/-- Links of the Coq block `(links := 29)`. -/
def b29 : String := r#"
def	0	triple_incr	coq-Rules-ExamplePrograms_2e_triple_incr
def	0	p	coq-Rules-p_3a_103
ref	0	loc	#coq-LibSepReference-loc
def	0	n	coq-Rules-n_3a_104
ref	0	triple	#coq-LibSepReference-triple
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	incr	#coq-Rules-ExamplePrograms_2e_incr
ref	0	p	#coq-Rules-p_3a_103
ref	0	p	#coq-Rules-p_3a_103
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Rules-n_3a_104
ref	0	p	#coq-Rules-p_3a_103
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	(	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Rules-n_3a_104
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	)	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
"#

/-- Links of the Coq block `(links := 30)`. -/
def b30 : String := r#"
ref	0	triple_app_fun	#coq-Rules-triple_app_fun
"#

/-- Links of the Coq block `(links := 31)`. -/
def b31 : String := r#"
ref	0	triple_let	#coq-Rules-triple_let
"#

/-- Links of the Coq block `(links := 32)`. -/
def b32 : String := r#"
ref	0	triple_get	#coq-Rules-triple_get
"#

/-- Links of the Coq block `(links := 33)`. -/
def b33 : String := r#"
ref	0	triple_hpure	#coq-LibSepReference-triple_hpure
"#

/-- Links of the Coq block `(links := 34)`. -/
def b34 : String := r#"
ref	0	triple_let	#coq-Rules-triple_let
"#

/-- Links of the Coq block `(links := 35)`. -/
def b35 : String := r#"
ref	0	triple_conseq_frame	#coq-LibSepReference-triple_conseq_frame
"#

/-- Links of the Coq block `(links := 36)`. -/
def b36 : String := r#"
ref	0	triple_add	#coq-Rules-triple_add
"#

/-- Links of the Coq block `(links := 37)`. -/
def b37 : String := r#"
ref	0	triple_hpure	#coq-LibSepReference-triple_hpure
"#

/-- Links of the Coq block `(links := 38)`. -/
def b38 : String := r#"
ref	0	triple_conseq_frame	#coq-LibSepReference-triple_conseq_frame
ref	0	triple_set	#coq-Rules-triple_set
"#

/-- Links of the Coq block `(links := 39)`. -/
def b39 : String := r#"
def	0	succ_using_incr	coq-Rules-ExamplePrograms_2e_succ_using_incr
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fun	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	⇒	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_r_27_
ref	0	r	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_r_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	val_ref	#coq-LibSepReference-val_ref
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	incr	#coq-Rules-ExamplePrograms_2e_incr
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_r_27_
ref	0	r	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_r_27_
ref	0	;	#coq-LibSepReference-56accb00428c2a6753c1055752721c75
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x_27_
ref	0	x	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	!	#coq-LibSepReference-27f9d9ef09cb3e20c393642accbfc5d1
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_r_27_
ref	0	r	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_r_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	val_free	#coq-LibSepReference-val_free
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_r_27_
ref	0	r	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_r_27_
ref	0	;	#coq-LibSepReference-56accb00428c2a6753c1055752721c75
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x_27_
ref	0	x	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 40)`. -/
def b40 : String := r#"
def	0	triple_succ_using_incr	coq-Rules-ExamplePrograms_2e_triple_succ_using_incr
def	0	n	coq-Rules-n_3a_105
ref	0	triple	#coq-LibSepReference-triple
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	succ_using_incr	#coq-Rules-ExamplePrograms_2e_succ_using_incr
ref	0	n	#coq-Rules-n_3a_105
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
def	0	v	coq-Rules-v_3a_106
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	v	#coq-Rules-v_3a_106
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	n	#coq-Rules-n_3a_105
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
"#

/-- Links of the Coq block `(links := 41)`. -/
def b41 : String := r#"
ref	0	ExamplePrograms	#coq-Rules-ExamplePrograms
"#

/-- Links of the Coq block `(links := 42)`. -/
def b42 : String := r#"
def	0	ProofsSameSemantics	coq-Rules-ProofsSameSemantics
"#

/-- Links of the Coq block `(links := 43)`. -/
def b43 : String := r#"
def	0	eval_like	coq-Rules-ProofsSameSemantics_2e_eval_like
def	0	t₁	coq-Rules-t1_3a_107
def	0	t₂	coq-Rules-t2_3a_108
ref	0	trm	#coq-LibSepReference-trm
def	0	s	coq-Rules-s_3a_109
def	0	Q	coq-Rules-Q_3a_110
ref	0	eval	#coq-LibSepReference-eval
ref	0	s	#coq-Rules-s_3a_109
ref	0	t₁	#coq-Rules-t1_3a_107
ref	0	Q	#coq-Rules-Q_3a_110
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	eval	#coq-LibSepReference-eval
ref	0	s	#coq-Rules-s_3a_109
ref	0	t₂	#coq-Rules-t2_3a_108
ref	0	Q	#coq-Rules-Q_3a_110
"#

/-- Links of the Coq block `(links := 44)`. -/
def b44 : String := r#"
def	0	triple_eval_like	coq-Rules-ProofsSameSemantics_2e_triple_eval_like
def	0	t₁	coq-Rules-t1_3a_111
def	0	t₂	coq-Rules-t2_3a_112
def	0	H	coq-Rules-H_3a_113
def	0	Q	coq-Rules-Q_3a_114
ref	0	eval_like	#coq-Rules-ProofsSameSemantics_2e_eval_like
ref	0	t₁	#coq-Rules-t1_3a_111
ref	0	t₂	#coq-Rules-t2_3a_112
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	t₁	#coq-Rules-t1_3a_111
ref	0	H	#coq-Rules-H_3a_113
ref	0	Q	#coq-Rules-Q_3a_114
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	t₂	#coq-Rules-t2_3a_112
ref	0	H	#coq-Rules-H_3a_113
ref	0	Q	#coq-Rules-Q_3a_114
"#

/-- Links of the Coq block `(links := 45)`. -/
def b45 : String := r#"
def	0	eval_like_eta_reduction	coq-Rules-ProofsSameSemantics_2e_eval_like_eta_reduction
def	0	t	coq-Rules-t_3a_115
ref	0	trm	#coq-LibSepReference-trm
def	0	x	coq-Rules-x_3a_116
ref	0	var	#coq-LibSepVar-var
ref	0	eval_like	#coq-Rules-ProofsSameSemantics_2e_eval_like
ref	0	t	#coq-Rules-t_3a_115
ref	0	trm_let	#coq-LibSepReference-trm_let
ref	0	x	#coq-Rules-x_3a_116
ref	0	t	#coq-Rules-t_3a_115
ref	0	x	#coq-Rules-x_3a_116
ref	0	eval_let	#coq-LibSepReference-eval_let
ref	0	var_eq_spec	#coq-LibSepVar-var_eq_spec
ref	0	eval_val	#coq-LibSepReference-eval_val
"#

/-- Links of the Coq block `(links := 46)`. -/
def b46 : String := r#"
def	0	eval_like_eta_expansion	coq-Rules-ProofsSameSemantics_2e_eval_like_eta_expansion
def	0	t	coq-Rules-t_3a_117
ref	0	trm	#coq-LibSepReference-trm
def	0	x	coq-Rules-x_3a_118
ref	0	var	#coq-LibSepVar-var
ref	0	eval_like	#coq-Rules-ProofsSameSemantics_2e_eval_like
ref	0	trm_let	#coq-LibSepReference-trm_let
ref	0	x	#coq-Rules-x_3a_118
ref	0	t	#coq-Rules-t_3a_117
ref	0	x	#coq-Rules-x_3a_118
ref	0	t	#coq-Rules-t_3a_117
"#

/-- Links of the Coq block `(links := 47)`. -/
def b47 : String := r#"
def	0	eta_same_triples	coq-Rules-ProofsSameSemantics_2e_eta_same_triples
def	0	t	coq-Rules-t_3a_119
ref	0	trm	#coq-LibSepReference-trm
def	0	x	coq-Rules-x_3a_120
ref	0	var	#coq-LibSepVar-var
def	0	H	coq-Rules-H_3a_121
def	0	Q	coq-Rules-Q_3a_122
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-Rules-t_3a_119
ref	0	H	#coq-Rules-H_3a_121
ref	0	Q	#coq-Rules-Q_3a_122
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	trm_let	#coq-LibSepReference-trm_let
ref	0	x	#coq-Rules-x_3a_120
ref	0	t	#coq-Rules-t_3a_119
ref	0	x	#coq-Rules-x_3a_120
ref	0	H	#coq-Rules-H_3a_121
ref	0	Q	#coq-Rules-Q_3a_122
"#

/-- Links of the Coq block `(links := 48)`. -/
def b48 : String := r#"
def	0	triple_app_fun	coq-Rules-ProofsSameSemantics_2e_triple_app_fun
def	0	x	coq-Rules-x_3a_123
def	0	v₁	coq-Rules-v1_3a_124
def	0	v₂	coq-Rules-v2_3a_125
def	0	t₁	coq-Rules-t1_3a_126
def	0	H	coq-Rules-H_3a_127
def	0	Q	coq-Rules-Q_3a_128
ref	0	v₁	#coq-Rules-v1_3a_124
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_fun	#coq-LibSepReference-val_fun
ref	0	x	#coq-Rules-x_3a_123
ref	0	t₁	#coq-Rules-t1_3a_126
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	subst	#coq-LibSepReference-subst
ref	0	x	#coq-Rules-x_3a_123
ref	0	v₂	#coq-Rules-v2_3a_125
ref	0	t₁	#coq-Rules-t1_3a_126
ref	0	H	#coq-Rules-H_3a_127
ref	0	Q	#coq-Rules-Q_3a_128
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	v₁	#coq-Rules-v1_3a_124
ref	0	v₂	#coq-Rules-v2_3a_125
ref	0	H	#coq-Rules-H_3a_127
ref	0	Q	#coq-Rules-Q_3a_128
ref	0	triple_eval_like	#coq-Rules-ProofsSameSemantics_2e_triple_eval_like
ref	0	eval_app_fun	#coq-LibSepReference-eval_app_fun
"#

/-- Links of the Coq block `(links := 49)`. -/
def b49 : String := r#"
def	0	triple_trm_seq_assoc	coq-Rules-ProofsSameSemantics_2e_triple_trm_seq_assoc
def	0	t₁	coq-Rules-t1_3a_129
def	0	t₂	coq-Rules-t2_3a_130
def	0	t₃	coq-Rules-t3_3a_131
def	0	H	coq-Rules-H_3a_132
def	0	Q	coq-Rules-Q_3a_133
ref	0	triple	#coq-LibSepReference-triple
ref	0	trm_seq	#coq-LibSepReference-trm_seq
ref	0	trm_seq	#coq-LibSepReference-trm_seq
ref	0	t₁	#coq-Rules-t1_3a_129
ref	0	t₂	#coq-Rules-t2_3a_130
ref	0	t₃	#coq-Rules-t3_3a_131
ref	0	H	#coq-Rules-H_3a_132
ref	0	Q	#coq-Rules-Q_3a_133
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	trm_seq	#coq-LibSepReference-trm_seq
ref	0	t₁	#coq-Rules-t1_3a_129
ref	0	trm_seq	#coq-LibSepReference-trm_seq
ref	0	t₂	#coq-Rules-t2_3a_130
ref	0	t₃	#coq-Rules-t3_3a_131
ref	0	H	#coq-Rules-H_3a_132
ref	0	Q	#coq-Rules-Q_3a_133
"#

/-- Links of the Coq block `(links := 50)`. -/
def b50 : String := r#"
ref	0	ProofsSameSemantics	#coq-Rules-ProofsSameSemantics
"#

/-- Links of the Coq block `(links := 51)`. -/
def b51 : String := r#"
def	0	LetFrame	coq-Rules-LetFrame
"#

/-- Links of the Coq block `(links := 52)`. -/
def b52 : String := r#"
def	0	triple_let	coq-Rules-LetFrame_2e_triple_let
def	0	x	coq-Rules-x_3a_134
def	0	t₁	coq-Rules-t1_3a_135
def	0	t₂	coq-Rules-t2_3a_136
def	0	Q₁	coq-Rules-Q1_3a_137
def	0	H	coq-Rules-H_3a_138
def	0	Q	coq-Rules-Q_3a_139
ref	0	triple	#coq-LibSepReference-triple
ref	0	t₁	#coq-Rules-t1_3a_135
ref	0	H	#coq-Rules-H_3a_138
ref	0	Q₁	#coq-Rules-Q1_3a_137
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	v₁	coq-Rules-v1_3a_140
ref	0	triple	#coq-LibSepReference-triple
ref	0	subst	#coq-LibSepReference-subst
ref	0	x	#coq-Rules-x_3a_134
ref	0	v₁	#coq-Rules-v1_3a_140
ref	0	t₂	#coq-Rules-t2_3a_136
ref	0	Q₁	#coq-Rules-Q1_3a_137
ref	0	v₁	#coq-Rules-v1_3a_140
ref	0	Q	#coq-Rules-Q_3a_139
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	trm_let	#coq-LibSepReference-trm_let
ref	0	x	#coq-Rules-x_3a_134
ref	0	t₁	#coq-Rules-t1_3a_135
ref	0	t₂	#coq-Rules-t2_3a_136
ref	0	H	#coq-Rules-H_3a_138
ref	0	Q	#coq-Rules-Q_3a_139
"#

/-- Links of the Coq block `(links := 53)`. -/
def b53 : String := r#"
def	0	triple_let_frame	coq-Rules-LetFrame_2e_triple_let_frame
def	0	x	coq-Rules-x_3a_143
def	0	t₁	coq-Rules-t1_3a_144
def	0	t₂	coq-Rules-t2_3a_145
def	0	Q₁	coq-Rules-Q1_3a_146
def	0	H	coq-Rules-H_3a_147
def	0	H₁	coq-Rules-H1_3a_148
def	0	H₂	coq-Rules-H2_3a_149
def	0	Q	coq-Rules-Q_3a_150
ref	0	triple	#coq-LibSepReference-triple
ref	0	t₁	#coq-Rules-t1_3a_144
ref	0	H₁	#coq-Rules-H1_3a_148
ref	0	Q₁	#coq-Rules-Q1_3a_146
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-Rules-H_3a_147
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₁	#coq-Rules-H1_3a_148
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₂	#coq-Rules-H2_3a_149
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	v₁	coq-Rules-v1_3a_151
ref	0	triple	#coq-LibSepReference-triple
ref	0	subst	#coq-LibSepReference-subst
ref	0	x	#coq-Rules-x_3a_143
ref	0	v₁	#coq-Rules-v1_3a_151
ref	0	t₂	#coq-Rules-t2_3a_145
ref	0	Q₁	#coq-Rules-Q1_3a_146
ref	0	v₁	#coq-Rules-v1_3a_151
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₂	#coq-Rules-H2_3a_149
ref	0	Q	#coq-Rules-Q_3a_150
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	trm_let	#coq-LibSepReference-trm_let
ref	0	x	#coq-Rules-x_3a_143
ref	0	t₁	#coq-Rules-t1_3a_144
ref	0	t₂	#coq-Rules-t2_3a_145
ref	0	H	#coq-Rules-H_3a_147
ref	0	Q	#coq-Rules-Q_3a_150
"#

/-- Links of the Coq block `(links := 54)`. -/
def b54 : String := r#"
ref	0	LetFrame	#coq-Rules-LetFrame
"#

/-- Links of the Coq block `(links := 55)`. -/
def b55 : String := r#"
def	0	DivSpec	coq-Rules-DivSpec
"#

/-- Links of the Coq block `(links := 56)`. -/
def b56 : String := r#"
def	0	triple_div	coq-Rules-DivSpec_2e_triple_div
def	0	n₁	coq-Rules-n1_3a_152
def	0	n₂	coq-Rules-n2_3a_153
ref	0	n₂	#coq-Rules-n2_3a_153
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_div	#coq-LibSepReference-val_div
ref	0	n₁	#coq-Rules-n1_3a_152
ref	0	n₂	#coq-Rules-n2_3a_153
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
def	0	r	coq-Rules-r_3a_154
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Rules-r_3a_154
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	Z.quot	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z.quot
ref	0	n₁	#coq-Rules-n1_3a_152
ref	0	n₂	#coq-Rules-n2_3a_153
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
"#

/-- Links of the Coq block `(links := 57)`. -/
def b57 : String := r#"
def	0	triple_div'	coq-Rules-DivSpec_2e_triple_div_27_
def	0	n₁	coq-Rules-n1_3a_157
def	0	n₂	coq-Rules-n2_3a_158
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_div	#coq-LibSepReference-val_div
ref	0	n₁	#coq-Rules-n1_3a_157
ref	0	n₂	#coq-Rules-n2_3a_158
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	n₂	#coq-Rules-n2_3a_158
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
def	0	r	coq-Rules-r_3a_159
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Rules-r_3a_159
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	Z.quot	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z.quot
ref	0	n₁	#coq-Rules-n1_3a_157
ref	0	n₂	#coq-Rules-n2_3a_158
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
"#

/-- Links of the Coq block `(links := 58)`. -/
def b58 : String := r#"
def	0	triple_div'_from_triple_div	coq-Rules-DivSpec_2e_triple_div_27__from_triple_div
def	0	n₁	coq-Rules-n1_3a_162
def	0	n₂	coq-Rules-n2_3a_163
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_div	#coq-LibSepReference-val_div
ref	0	n₁	#coq-Rules-n1_3a_162
ref	0	n₂	#coq-Rules-n2_3a_163
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	n₂	#coq-Rules-n2_3a_163
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
def	0	r	coq-Rules-r_3a_164
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Rules-r_3a_164
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	Z.quot	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z.quot
ref	0	n₁	#coq-Rules-n1_3a_162
ref	0	n₂	#coq-Rules-n2_3a_163
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	triple_hpure'	#coq-LibSepReference-triple_hpure_27_
ref	0	triple_div	#coq-Rules-DivSpec_2e_triple_div
"#

/-- Links of the Coq block `(links := 59)`. -/
def b59 : String := r#"
def	0	triple_div_from_triple_div'	coq-Rules-DivSpec_2e_triple_div_from_triple_div_27_
def	0	n₁	coq-Rules-n1_3a_165
def	0	n₂	coq-Rules-n2_3a_166
ref	0	n₂	#coq-Rules-n2_3a_166
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_div	#coq-LibSepReference-val_div
ref	0	n₁	#coq-Rules-n1_3a_165
ref	0	n₂	#coq-Rules-n2_3a_166
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
def	0	r	coq-Rules-r_3a_167
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Rules-r_3a_167
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	Z.quot	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z.quot
ref	0	n₁	#coq-Rules-n1_3a_165
ref	0	n₂	#coq-Rules-n2_3a_166
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
"#

/-- Links of the Coq block `(links := 60)`. -/
def b60 : String := r#"
ref	0	DivSpec	#coq-Rules-DivSpec
"#

/-- Links of the Coq block `(links := 61)`. -/
def b61 : String := r#"
def	0	MatchStyle	coq-Rules-MatchStyle
"#

/-- Links of the Coq block `(links := 62)`. -/
def b62 : String := r#"
def	0	triple_ref	coq-Rules-MatchStyle_2e_triple_ref
def	0	v	coq-Rules-v_3a_168
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_ref	#coq-LibSepReference-val_ref
ref	0	v	#coq-Rules-v_3a_168
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
def	0	r	coq-Rules-r_3a_169
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	p	coq-Rules-p_3a_170
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Rules-r_3a_169
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_loc	#coq-LibSepReference-val_loc
ref	0	p	#coq-Rules-p_3a_170
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-Rules-p_3a_170
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	v	#coq-Rules-v_3a_168
"#

/-- Links of the Coq block `(links := 63)`. -/
def b63 : String := r#"
def	0	triple_ref'	coq-Rules-MatchStyle_2e_triple_ref_27_
def	0	v	coq-Rules-v_3a_173
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_ref	#coq-LibSepReference-val_ref
ref	0	v	#coq-Rules-v_3a_173
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
def	0	r	coq-Rules-r_3a_174
ref	0	r	#coq-Rules-r_3a_174
ref	0	val_loc	#coq-LibSepReference-val_loc
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	v	#coq-Rules-v_3a_173
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
"#

/-- Links of the Coq block `(links := 64)`. -/
def b64 : String := r#"
ref	0	MatchStyle	#coq-Rules-MatchStyle
"#

/-- Links of the Coq block `(links := 65)`. -/
def b65 : String := r#"
def	0	ExamplePrograms2	coq-Rules-ExamplePrograms2
ref	0	ProgramSyntax	#coq-LibSepReference-ProgramSyntax
ref	0	Basic.Facto	#coq-Basic-Facto
"#

/-- Links of the Coq block `(links := 66)`. -/
def b66 : String := r#"
def	0	triple_hpure'	coq-Rules-ExamplePrograms2_2e_triple_hpure_27_
def	0	t	coq-Rules-t_3a_178
def	0	P	coq-Rules-P_3a_179
def	0	Q	coq-Rules-Q_3a_180
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Rules-P_3a_179
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-Rules-t_3a_178
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
ref	0	Q	#coq-Rules-Q_3a_180
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-Rules-t_3a_178
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	P	#coq-Rules-P_3a_179
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	Q	#coq-Rules-Q_3a_180
"#

/-- Links of the Coq block `(links := 67)`. -/
def b67 : String := r#"
def	0	factorec	coq-Rules-ExamplePrograms2_2e_factorec
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fix	#coq-LibSepReference-7809db93a49fc4341c1251bb4de79a62
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	⇒	#coq-LibSepReference-7809db93a49fc4341c1251bb4de79a62
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	b	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	(	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	≤	#coq-LibSepReference-9ff281c3872a35aaa31aa0ff16f0b827
ref	0	)	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	if	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	b	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	then	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	else	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x_27_
ref	0	x	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	-	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a_x__27_-_27__x
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_y_27_
ref	0	y	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_y_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x_27_
ref	0	x	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	*	#coq-LibSepReference-8687bd0de562fa8820387e422eed2db3
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_y_27_
ref	0	y	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_y_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 68)`. -/
def b68 : String := r#"
def	0	triple_factorec	coq-Rules-ExamplePrograms2_2e_triple_factorec
def	0	n	coq-Rules-n_3a_183
ref	0	n	#coq-Rules-n_3a_183
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	factorec	#coq-Rules-ExamplePrograms2_2e_factorec
ref	0	n	#coq-Rules-n_3a_183
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
def	0	r	coq-Rules-r_3a_184
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Rules-r_3a_184
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	facto	#coq-Basic-Facto_2e_facto
ref	0	n	#coq-Rules-n_3a_183
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
"#

/-- Links of the Coq block `(links := 69)`. -/
def b69 : String := r#"
ref	0	ExamplePrograms2	#coq-Rules-ExamplePrograms2
"#

end SLF.Rules.CoqLinks

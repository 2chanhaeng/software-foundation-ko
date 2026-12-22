/-!
The identifier links of the Coq blocks of `SLF.Affine`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace SLF.Affine.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	Rules	@Rules
ref	0	LibSepReference	@LibSepReference
ref	0	var	#coq-LibSepVar-var
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
ref	0	val	#coq-LibSepReference-val
ref	0	heap	#coq-LibSepReference-heap
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	val	#coq-LibSepReference-val
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	MotivatingExample	coq-Affine-MotivatingExample
ref	0	DemoPrograms	#coq-LibSepReference-DemoPrograms
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	succ_using_incr	coq-Affine-MotivatingExample_2e_succ_using_incr
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fun	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	⇒	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	ref	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_ref_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	incr	#coq-LibSepReference-DemoPrograms_2e_incr
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	;	#coq-LibSepReference-56accb00428c2a6753c1055752721c75
ref	0	!	#coq-LibSepReference-27f9d9ef09cb3e20c393642accbfc5d1
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	triple_succ_using_incr	coq-Affine-MotivatingExample_2e_triple_succ_using_incr
def	0	n	coq-Affine-n_3a_1
ref	0	triple	#coq-LibSepReference-triple
ref	0	succ_using_incr	#coq-Affine-MotivatingExample_2e_succ_using_incr
ref	0	n	#coq-Affine-n_3a_1
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
def	0	r	coq-Affine-r_3a_2
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Affine-r_3a_2
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Affine-n_3a_1
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	p	coq-Affine-p_3a_3
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	(	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	p	#coq-Affine-p_3a_3
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	(	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Affine-n_3a_1
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	)	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	)	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	triple_succ_using_incr'	coq-Affine-MotivatingExample_2e_triple_succ_using_incr_27_
def	0	n	coq-Affine-n_3a_4
ref	0	triple	#coq-LibSepReference-triple
ref	0	succ_using_incr	#coq-Affine-MotivatingExample_2e_succ_using_incr
ref	0	n	#coq-Affine-n_3a_4
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
def	0	r	coq-Affine-r_3a_5
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Affine-r_3a_5
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Affine-n_3a_4
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
ref	0	MotivatingExample	#coq-Affine-MotivatingExample
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	triple_hany_post	coq-Affine-triple_hany_post
def	0	t	coq-Affine-t_3a_6
def	0	H	coq-Affine-H_3a_7
def	0	H'	coq-Affine-H_27__3a_8
def	0	Q	coq-Affine-Q_3a_9
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-Affine-t_3a_6
ref	0	H	#coq-Affine-H_3a_7
ref	0	Q	#coq-Affine-Q_3a_9
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	H'	#coq-Affine-H_27__3a_8
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-Affine-t_3a_6
ref	0	H	#coq-Affine-H_3a_7
ref	0	Q	#coq-Affine-Q_3a_9
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	MotivatingExampleSolved	coq-Affine-MotivatingExampleSolved
ref	0	MotivatingExample	#coq-Affine-MotivatingExample
def	0	triple_succ_using_incr'	coq-Affine-MotivatingExampleSolved_2e_triple_succ_using_incr_27_
def	0	n	coq-Affine-n_3a_12
ref	0	triple	#coq-LibSepReference-triple
ref	0	succ_using_incr	#coq-Affine-MotivatingExample_2e_succ_using_incr
ref	0	n	#coq-Affine-n_3a_12
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
def	0	r	coq-Affine-r_3a_13
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Affine-r_3a_13
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Affine-n_3a_12
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	triple_hany_post	#coq-Affine-triple_hany_post
ref	0	triple_succ_using_incr	#coq-Affine-MotivatingExample_2e_triple_succ_using_incr
ref	0	MotivatingExampleSolved	#coq-Affine-MotivatingExampleSolved
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	triple_hany_pre	coq-Affine-triple_hany_pre
def	0	t	coq-Affine-t_3a_14
def	0	H	coq-Affine-H_3a_15
def	0	H'	coq-Affine-H_27__3a_16
def	0	Q	coq-Affine-Q_3a_17
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-Affine-t_3a_14
ref	0	H	#coq-Affine-H_3a_15
ref	0	Q	#coq-Affine-Q_3a_17
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-Affine-t_3a_14
ref	0	H	#coq-Affine-H_3a_15
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H'	#coq-Affine-H_27__3a_16
ref	0	Q	#coq-Affine-Q_3a_17
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	Preview	coq-Affine-Preview
def	0	haffine	coq-Affine-Preview_2e_haffine
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	triple_haffine_post	coq-Affine-Preview_2e_triple_haffine_post
def	0	t	coq-Affine-t_3a_22
def	0	H	coq-Affine-H_3a_23
def	0	H'	coq-Affine-H_27__3a_24
def	0	Q	coq-Affine-Q_3a_25
ref	0	haffine	#coq-Affine-Preview_2e_haffine
ref	0	H'	#coq-Affine-H_27__3a_24
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-Affine-t_3a_22
ref	0	H	#coq-Affine-H_3a_23
ref	0	Q	#coq-Affine-Q_3a_25
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	H'	#coq-Affine-H_27__3a_24
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-Affine-t_3a_22
ref	0	H	#coq-Affine-H_3a_23
ref	0	Q	#coq-Affine-Q_3a_25
def	0	triple_haffine_pre	coq-Affine-Preview_2e_triple_haffine_pre
def	0	t	coq-Affine-t_3a_28
def	0	H	coq-Affine-H_3a_29
def	0	H'	coq-Affine-H_27__3a_30
def	0	Q	coq-Affine-Q_3a_31
ref	0	haffine	#coq-Affine-Preview_2e_haffine
ref	0	H'	#coq-Affine-H_27__3a_30
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-Affine-t_3a_28
ref	0	H	#coq-Affine-H_3a_29
ref	0	Q	#coq-Affine-Q_3a_31
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-Affine-t_3a_28
ref	0	H	#coq-Affine-H_3a_29
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H'	#coq-Affine-H_27__3a_30
ref	0	Q	#coq-Affine-Q_3a_31
ref	0	Preview	#coq-Affine-Preview
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
def	0	heap_affine	coq-Affine-heap_affine
ref	0	heap	#coq-LibSepReference-heap
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	heap_affine_empty	coq-Affine-heap_affine_empty
ref	0	heap_affine	#coq-Affine-heap_affine
ref	0	Fmap.empty	@LibSepReference
def	0	heap_affine_union	coq-Affine-heap_affine_union
def	0	h₁	coq-Affine-h1_3a_38
def	0	h₂	coq-Affine-h2_3a_39
ref	0	heap_affine	#coq-Affine-heap_affine
ref	0	h₁	#coq-Affine-h1_3a_38
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	heap_affine	#coq-Affine-heap_affine
ref	0	h₂	#coq-Affine-h2_3a_39
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Fmap.disjoint	@LibSepReference
ref	0	h₁	#coq-Affine-h1_3a_38
ref	0	h₂	#coq-Affine-h2_3a_39
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	heap_affine	#coq-Affine-heap_affine
ref	0	Fmap.union	@LibSepReference
ref	0	h₁	#coq-Affine-h1_3a_38
ref	0	h₂	#coq-Affine-h2_3a_39
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	haffine	coq-Affine-haffine
def	0	H	coq-Affine-H_3a_42
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
def	0	h	coq-Affine-h_3a_43
ref	0	H	#coq-Affine-H_3a_42
ref	0	h	#coq-Affine-h_3a_43
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	heap_affine	#coq-Affine-heap_affine
ref	0	h	#coq-Affine-h_3a_43
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
def	0	haffine_hempty	coq-Affine-haffine_hempty
ref	0	haffine	#coq-Affine-haffine
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
ref	0	hempty_inv	#coq-LibSepReference-SepSimplArgs_2e_hempty_inv
ref	0	heap_affine_empty	#coq-Affine-heap_affine_empty
def	0	haffine_hpure	coq-Affine-haffine_hpure
def	0	P	coq-Affine-P_3a_44
ref	0	haffine	#coq-Affine-haffine
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	P	#coq-Affine-P_3a_44
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	hpure_inv	#coq-LibSepReference-SepSimplArgs_2e_hpure_inv
ref	0	heap_affine_empty	#coq-Affine-heap_affine_empty
def	0	haffine_hstar	coq-Affine-haffine_hstar
def	0	H₁	coq-Affine-H1_3a_45
def	0	H₂	coq-Affine-H2_3a_46
ref	0	haffine	#coq-Affine-haffine
ref	0	H₁	#coq-Affine-H1_3a_45
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	haffine	#coq-Affine-haffine
ref	0	H₂	#coq-Affine-H2_3a_46
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	haffine	#coq-Affine-haffine
ref	0	H₁	#coq-Affine-H1_3a_45
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₂	#coq-Affine-H2_3a_46
ref	0	hstar_inv	#coq-LibSepReference-SepSimplArgs_2e_hstar_inv
ref	0	heap_affine_union	#coq-Affine-heap_affine_union
def	0	haffine_hexists	coq-Affine-haffine_hexists
def	0	A	coq-Affine-A_3a_47
def	0	J	coq-Affine-J_3a_48
ref	0	A	#coq-Affine-A_3a_47
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	x	coq-Affine-x_3a_49
ref	0	haffine	#coq-Affine-haffine
ref	0	J	#coq-Affine-J_3a_48
ref	0	x	#coq-Affine-x_3a_49
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	haffine	#coq-Affine-haffine
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	x	coq-Affine-x_3a_50
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	(	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	J	#coq-Affine-J_3a_48
ref	0	x	#coq-Affine-x_3a_50
ref	0	)	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	haffine_hforall'	coq-Affine-haffine_hforall_27_
def	0	A	coq-Affine-A_3a_51
def	0	J	coq-Affine-J_3a_52
ref	0	A	#coq-Affine-A_3a_51
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	x	coq-Affine-x_3a_53
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	haffine	#coq-Affine-haffine
ref	0	J	#coq-Affine-J_3a_52
ref	0	x	#coq-Affine-x_3a_53
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	haffine	#coq-Affine-haffine
ref	0	\	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
ref	0	∀	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
def	0	x	coq-Affine-x_3a_54
ref	0	,	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
ref	0	(	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
ref	0	J	#coq-Affine-J_3a_52
ref	0	x	#coq-Affine-x_3a_54
ref	0	)	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
ref	0	hforall_inv	#coq-LibSepReference-SepSimplArgs_2e_hforall_inv
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
def	0	haffine_hforall	coq-Affine-haffine_hforall
def	0	A	coq-Affine-A_3a_55
def	0	Inhab	coq-Affine-H_3a_56
def	0	J	coq-Affine-J_3a_57
ref	0	A	#coq-Affine-A_3a_55
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	x	coq-Affine-x_3a_58
ref	0	haffine	#coq-Affine-haffine
ref	0	J	#coq-Affine-J_3a_57
ref	0	x	#coq-Affine-x_3a_58
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	haffine	#coq-Affine-haffine
ref	0	\	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
ref	0	∀	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
def	0	x	coq-Affine-x_3a_59
ref	0	,	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
ref	0	(	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
ref	0	J	#coq-Affine-J_3a_57
ref	0	x	#coq-Affine-x_3a_59
ref	0	)	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
ref	0	haffine_hforall'	#coq-Affine-haffine_hforall_27_
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
def	0	haffine_hstar_hpure_l	coq-Affine-haffine_hstar_hpure_l
def	0	P	coq-Affine-P_3a_60
def	0	H	coq-Affine-H_3a_61
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Affine-P_3a_60
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	haffine	#coq-Affine-haffine
ref	0	H	#coq-Affine-H_3a_61
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	haffine	#coq-Affine-haffine
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	P	#coq-Affine-P_3a_60
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H	#coq-Affine-H_3a_61
ref	0	hstar_hpure_l	#coq-LibSepReference-SepSimplArgs_2e_hstar_hpure_l
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
def	0	hgc	coq-Affine-hgc
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	H	coq-Affine-H_3a_62
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	haffine	#coq-Affine-haffine
ref	0	H	#coq-Affine-H_3a_62
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H	#coq-Affine-H_3a_62
def	0	"	coq-Affine-60de723b3758066ad921153335e0c677
ref	0	hgc	#coq-Affine-hgc
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
def	0	hgc_intro	coq-Affine-hgc_intro
def	0	h	coq-Affine-h_3a_63
ref	0	heap_affine	#coq-Affine-heap_affine
ref	0	h	#coq-Affine-h_3a_63
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	\	#coq-Affine-60de723b3758066ad921153335e0c677
ref	0	GC	#coq-Affine-60de723b3758066ad921153335e0c677
ref	0	h	#coq-Affine-60de723b3758066ad921153335e0c677
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
def	0	hgc_inv	coq-Affine-hgc_inv
def	0	h	coq-Affine-h_3a_64
ref	0	\	#coq-Affine-60de723b3758066ad921153335e0c677
ref	0	GC	#coq-Affine-60de723b3758066ad921153335e0c677
ref	0	h	#coq-Affine-60de723b3758066ad921153335e0c677
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	heap_affine	#coq-Affine-heap_affine
ref	0	h	#coq-Affine-h_3a_64
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
def	0	hgc_eq_heap_affine	coq-Affine-hgc_eq_heap_affine
ref	0	hgc	#coq-Affine-hgc
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	heap_affine	#coq-Affine-heap_affine
ref	0	himpl_antisym	#coq-LibSepReference-SepSimplArgs_2e_himpl_antisym
ref	0	hgc_inv	#coq-Affine-hgc_inv
ref	0	hgc_intro	#coq-Affine-hgc_intro
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
def	0	hstar_hgc_hgc	coq-Affine-hstar_hgc_hgc
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	\	#coq-Affine-60de723b3758066ad921153335e0c677
ref	0	GC	#coq-Affine-60de723b3758066ad921153335e0c677
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\	#coq-Affine-60de723b3758066ad921153335e0c677
ref	0	GC	#coq-Affine-60de723b3758066ad921153335e0c677
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	\	#coq-Affine-60de723b3758066ad921153335e0c677
ref	0	GC	#coq-Affine-60de723b3758066ad921153335e0c677
ref	0	hgc	#coq-Affine-hgc
ref	0	himpl_antisym	#coq-LibSepReference-SepSimplArgs_2e_himpl_antisym
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	haffine_hstar	#coq-Affine-haffine_hstar
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
ref	0	haffine_hempty	#coq-Affine-haffine_hempty
"#

/-- Links of the Coq block `(links := 22)`. -/
def b22 : String := r#"
def	0	haffine_hgc	coq-Affine-haffine_hgc
ref	0	haffine	#coq-Affine-haffine
ref	0	\	#coq-Affine-60de723b3758066ad921153335e0c677
ref	0	GC	#coq-Affine-60de723b3758066ad921153335e0c677
ref	0	haffine_hexists	#coq-Affine-haffine_hexists
ref	0	haffine_hstar_hpure_l	#coq-Affine-haffine_hstar_hpure_l
"#

/-- Links of the Coq block `(links := 23)`. -/
def b23 : String := r#"
def	0	himpl_hgc_r	coq-Affine-himpl_hgc_r
def	0	H	coq-Affine-H_3a_65
ref	0	haffine	#coq-Affine-haffine
ref	0	H	#coq-Affine-H_3a_65
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-Affine-H_3a_65
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	\	#coq-Affine-60de723b3758066ad921153335e0c677
ref	0	GC	#coq-Affine-60de723b3758066ad921153335e0c677
ref	0	hgc_intro	#coq-Affine-hgc_intro
"#

/-- Links of the Coq block `(links := 24)`. -/
def b24 : String := r#"
def	0	hempty_himpl_hgc	coq-Affine-hempty_himpl_hgc
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	\	#coq-Affine-60de723b3758066ad921153335e0c677
ref	0	GC	#coq-Affine-60de723b3758066ad921153335e0c677
ref	0	himpl_hgc_r	#coq-Affine-himpl_hgc_r
ref	0	haffine_hempty	#coq-Affine-haffine_hempty
"#

/-- Links of the Coq block `(links := 25)`. -/
def b25 : String := r#"
def	0	himpl_hgc_absorb_r	coq-Affine-himpl_hgc_absorb_r
def	0	H	coq-Affine-H_3a_66
ref	0	haffine	#coq-Affine-haffine
ref	0	H	#coq-Affine-H_3a_66
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	\	#coq-Affine-60de723b3758066ad921153335e0c677
ref	0	GC	#coq-Affine-60de723b3758066ad921153335e0c677
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H	#coq-Affine-H_3a_66
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	\	#coq-Affine-60de723b3758066ad921153335e0c677
ref	0	GC	#coq-Affine-60de723b3758066ad921153335e0c677
"#

/-- Links of the Coq block `(links := 26)`. -/
def b26 : String := r#"
def	0	triple_hgc_post	coq-Affine-triple_hgc_post
def	0	t	coq-Affine-t_3a_67
def	0	H	coq-Affine-H_3a_68
def	0	Q	coq-Affine-Q_3a_69
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-Affine-t_3a_67
ref	0	H	#coq-Affine-H_3a_68
ref	0	Q	#coq-Affine-Q_3a_69
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	\	#coq-Affine-60de723b3758066ad921153335e0c677
ref	0	GC	#coq-Affine-60de723b3758066ad921153335e0c677
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-Affine-t_3a_67
ref	0	H	#coq-Affine-H_3a_68
ref	0	Q	#coq-Affine-Q_3a_69
"#

/-- Links of the Coq block `(links := 27)`. -/
def b27 : String := r#"
def	0	FullyAffineLogic	coq-Affine-FullyAffineLogic
"#

/-- Links of the Coq block `(links := 28)`. -/
def b28 : String := r#"
def	0	heap_affine_def	coq-Affine-FullyAffineLogic_2e_heap_affine_def
def	0	h	coq-Affine-h_3a_72
ref	0	heap_affine	#coq-Affine-heap_affine
ref	0	h	#coq-Affine-h_3a_72
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	True	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#True
"#

/-- Links of the Coq block `(links := 29)`. -/
def b29 : String := r#"
def	0	heap_affine_empty	coq-Affine-FullyAffineLogic_2e_heap_affine_empty
ref	0	heap_affine	#coq-Affine-heap_affine
ref	0	Fmap.empty	@LibSepReference
ref	0	heap_affine_def	#coq-Affine-FullyAffineLogic_2e_heap_affine_def
def	0	heap_affine_union	coq-Affine-FullyAffineLogic_2e_heap_affine_union
def	0	h₁	coq-Affine-h1_3a_75
def	0	h₂	coq-Affine-h2_3a_76
ref	0	heap_affine	#coq-Affine-heap_affine
ref	0	h₁	#coq-Affine-h1_3a_75
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	heap_affine	#coq-Affine-heap_affine
ref	0	h₂	#coq-Affine-h2_3a_76
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Fmap.disjoint	@LibSepReference
ref	0	h₁	#coq-Affine-h1_3a_75
ref	0	h₂	#coq-Affine-h2_3a_76
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	heap_affine	#coq-Affine-heap_affine
ref	0	Fmap.union	@LibSepReference
ref	0	h₁	#coq-Affine-h1_3a_75
ref	0	h₂	#coq-Affine-h2_3a_76
ref	0	heap_affine_def	#coq-Affine-FullyAffineLogic_2e_heap_affine_def
"#

/-- Links of the Coq block `(links := 30)`. -/
def b30 : String := r#"
def	0	haffine_equiv	coq-Affine-FullyAffineLogic_2e_haffine_equiv
def	0	H	coq-Affine-H_3a_77
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	haffine	#coq-Affine-haffine
ref	0	H	#coq-Affine-H_3a_77
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	True	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#True
ref	0	haffine	#coq-Affine-haffine
ref	0	heap_affine_def	#coq-Affine-FullyAffineLogic_2e_heap_affine_def
"#

/-- Links of the Coq block `(links := 31)`. -/
def b31 : String := r#"
def	0	htop	coq-Affine-FullyAffineLogic_2e_htop
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	H	coq-Affine-H_3a_78
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	H	#coq-Affine-H_3a_78
def	0	hgc_eq_htop	coq-Affine-FullyAffineLogic_2e_hgc_eq_htop
ref	0	hgc	#coq-Affine-hgc
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	htop	#coq-Affine-FullyAffineLogic_2e_htop
ref	0	hgc	#coq-Affine-hgc
ref	0	htop	#coq-Affine-FullyAffineLogic_2e_htop
ref	0	himpl_antisym	#coq-LibSepReference-SepSimplArgs_2e_himpl_antisym
ref	0	haffine_equiv	#coq-Affine-FullyAffineLogic_2e_haffine_equiv
ref	0	FullyAffineLogic	#coq-Affine-FullyAffineLogic
"#

/-- Links of the Coq block `(links := 32)`. -/
def b32 : String := r#"
def	0	FullyLinearLogic	coq-Affine-FullyLinearLogic
"#

/-- Links of the Coq block `(links := 33)`. -/
def b33 : String := r#"
def	0	heap_affine_def	coq-Affine-FullyLinearLogic_2e_heap_affine_def
def	0	h	coq-Affine-h_3a_79
ref	0	heap_affine	#coq-Affine-heap_affine
ref	0	h	#coq-Affine-h_3a_79
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	h	#coq-Affine-h_3a_79
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Fmap.empty	@LibSepReference
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 34)`. -/
def b34 : String := r#"
def	0	heap_affine_empty	coq-Affine-FullyLinearLogic_2e_heap_affine_empty
ref	0	heap_affine	#coq-Affine-heap_affine
ref	0	Fmap.empty	@LibSepReference
ref	0	heap_affine_def	#coq-Affine-FullyLinearLogic_2e_heap_affine_def
def	0	heap_affine_union	coq-Affine-FullyLinearLogic_2e_heap_affine_union
def	0	h₁	coq-Affine-h1_3a_82
def	0	h₂	coq-Affine-h2_3a_83
ref	0	heap_affine	#coq-Affine-heap_affine
ref	0	h₁	#coq-Affine-h1_3a_82
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	heap_affine	#coq-Affine-heap_affine
ref	0	h₂	#coq-Affine-h2_3a_83
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Fmap.disjoint	@LibSepReference
ref	0	h₁	#coq-Affine-h1_3a_82
ref	0	h₂	#coq-Affine-h2_3a_83
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	heap_affine	#coq-Affine-heap_affine
ref	0	Fmap.union	@LibSepReference
ref	0	h₁	#coq-Affine-h1_3a_82
ref	0	h₂	#coq-Affine-h2_3a_83
ref	0	heap_affine_def	#coq-Affine-FullyLinearLogic_2e_heap_affine_def
ref	0	Fmap.union_empty_r	@LibSepReference
"#

/-- Links of the Coq block `(links := 35)`. -/
def b35 : String := r#"
def	0	haffine_equiv	coq-Affine-FullyLinearLogic_2e_haffine_equiv
def	0	H	coq-Affine-H_3a_84
ref	0	haffine	#coq-Affine-haffine
ref	0	H	#coq-Affine-H_3a_84
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	H	#coq-Affine-H_3a_84
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	haffine	#coq-Affine-haffine
ref	0	heap_affine_def	#coq-Affine-FullyLinearLogic_2e_heap_affine_def
ref	0	hempty_intro	#coq-LibSepReference-SepSimplArgs_2e_hempty_intro
ref	0	heap_affine_def	#coq-Affine-FullyLinearLogic_2e_heap_affine_def
ref	0	hempty_inv	#coq-LibSepReference-SepSimplArgs_2e_hempty_inv
"#

/-- Links of the Coq block `(links := 36)`. -/
def b36 : String := r#"
def	0	hgc_eq_hempty	coq-Affine-FullyLinearLogic_2e_hgc_eq_hempty
ref	0	hgc	#coq-Affine-hgc
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	hempty	#coq-LibSepReference-SepSimplArgs_2e_hempty
ref	0	hgc	#coq-Affine-hgc
ref	0	himpl_antisym	#coq-LibSepReference-SepSimplArgs_2e_himpl_antisym
ref	0	haffine_equiv	#coq-Affine-FullyLinearLogic_2e_haffine_equiv
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
ref	0	haffine_hempty	#coq-Affine-haffine_hempty
ref	0	FullyLinearLogic	#coq-Affine-FullyLinearLogic
"#

/-- Links of the Coq block `(links := 37)`. -/
def b37 : String := r#"
def	0	NewTriples	coq-Affine-NewTriples
"#

/-- Links of the Coq block `(links := 38)`. -/
def b38 : String := r#"
def	0	triple	coq-Affine-NewTriples_2e_triple
def	0	t	coq-Affine-t_3a_85
ref	0	trm	#coq-LibSepReference-trm
def	0	H	coq-Affine-H_3a_86
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
def	0	Q	coq-Affine-Q_3a_87
ref	0	val	#coq-LibSepReference-val
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
def	0	s	coq-Affine-s_3a_88
ref	0	H	#coq-Affine-H_3a_86
ref	0	s	#coq-Affine-s_3a_88
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	eval	#coq-LibSepReference-eval
ref	0	s	#coq-Affine-s_3a_88
ref	0	t	#coq-Affine-t_3a_85
ref	0	Q	#coq-Affine-Q_3a_87
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	\	#coq-Affine-60de723b3758066ad921153335e0c677
ref	0	GC	#coq-Affine-60de723b3758066ad921153335e0c677
"#

/-- Links of the Coq block `(links := 39)`. -/
def b39 : String := r#"
def	0	triple_conseq	coq-Affine-NewTriples_2e_triple_conseq
def	0	t	coq-Affine-t_3a_89
def	0	H'	coq-Affine-H_27__3a_90
def	0	Q'	coq-Affine-Q_27__3a_91
def	0	H	coq-Affine-H_3a_92
def	0	Q	coq-Affine-Q_3a_93
ref	0	triple	#coq-Affine-NewTriples_2e_triple
ref	0	t	#coq-Affine-t_3a_89
ref	0	H'	#coq-Affine-H_27__3a_90
ref	0	Q'	#coq-Affine-Q_27__3a_91
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-Affine-H_3a_92
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H'	#coq-Affine-H_27__3a_90
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q'	#coq-Affine-Q_27__3a_91
ref	0	===>	#coq-LibSepReference-9351a4f098e275023c32e0091e608189
ref	0	Q	#coq-Affine-Q_3a_93
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-Affine-NewTriples_2e_triple
ref	0	t	#coq-Affine-t_3a_89
ref	0	H	#coq-Affine-H_3a_92
ref	0	Q	#coq-Affine-Q_3a_93
ref	0	triple	#coq-Affine-NewTriples_2e_triple
ref	0	eval_conseq	#coq-LibSepReference-eval_conseq
def	0	triple_frame	coq-Affine-NewTriples_2e_triple_frame
def	0	t	coq-Affine-t_3a_94
def	0	H	coq-Affine-H_3a_95
def	0	Q	coq-Affine-Q_3a_96
def	0	H'	coq-Affine-H_27__3a_97
ref	0	triple	#coq-Affine-NewTriples_2e_triple
ref	0	t	#coq-Affine-t_3a_94
ref	0	H	#coq-Affine-H_3a_95
ref	0	Q	#coq-Affine-Q_3a_96
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-Affine-NewTriples_2e_triple
ref	0	t	#coq-Affine-t_3a_94
ref	0	H	#coq-Affine-H_3a_95
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H'	#coq-Affine-H_27__3a_97
ref	0	Q	#coq-Affine-Q_3a_96
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	H'	#coq-Affine-H_27__3a_97
ref	0	hstar_inv	#coq-LibSepReference-SepSimplArgs_2e_hstar_inv
ref	0	eval_conseq	#coq-LibSepReference-eval_conseq
ref	0	eval_frame	#coq-LibSepReference-eval_frame
def	0	triple_hpure	coq-Affine-NewTriples_2e_triple_hpure
def	0	t	coq-Affine-t_3a_98
def	0	P	coq-Affine-P_3a_99
def	0	H	coq-Affine-H_3a_100
def	0	Q	coq-Affine-Q_3a_101
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Affine-P_3a_99
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-Affine-NewTriples_2e_triple
ref	0	t	#coq-Affine-t_3a_98
ref	0	H	#coq-Affine-H_3a_100
ref	0	Q	#coq-Affine-Q_3a_101
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-Affine-NewTriples_2e_triple
ref	0	t	#coq-Affine-t_3a_98
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	P	#coq-Affine-P_3a_99
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H	#coq-Affine-H_3a_100
ref	0	Q	#coq-Affine-Q_3a_101
ref	0	hempty_inv	#coq-LibSepReference-SepSimplArgs_2e_hempty_inv
ref	0	Fmap.union_empty_l	@LibSepReference
def	0	triple_hexists	coq-Affine-NewTriples_2e_triple_hexists
def	0	t	coq-Affine-t_3a_102
def	0	A	coq-Affine-A_3a_103
def	0	J	coq-Affine-J_3a_104
ref	0	A	#coq-Affine-A_3a_103
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
def	0	Q	coq-Affine-Q_3a_105
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	x	coq-Affine-x_3a_106
ref	0	A	#coq-Affine-A_3a_103
ref	0	triple	#coq-Affine-NewTriples_2e_triple
ref	0	t	#coq-Affine-t_3a_102
ref	0	J	#coq-Affine-J_3a_104
ref	0	x	#coq-Affine-x_3a_106
ref	0	Q	#coq-Affine-Q_3a_105
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-Affine-NewTriples_2e_triple
ref	0	t	#coq-Affine-t_3a_102
ref	0	hexists	#coq-LibSepReference-SepSimplArgs_2e_hexists
ref	0	J	#coq-Affine-J_3a_104
ref	0	Q	#coq-Affine-Q_3a_105
"#

/-- Links of the Coq block `(links := 40)`. -/
def b40 : String := r#"
def	0	triple_seq	coq-Affine-NewTriples_2e_triple_seq
def	0	t₁	coq-Affine-t1_3a_107
def	0	t₂	coq-Affine-t2_3a_108
def	0	H	coq-Affine-H_3a_109
def	0	Q	coq-Affine-Q_3a_110
def	0	H₁	coq-Affine-H1_3a_111
ref	0	triple	#coq-Affine-NewTriples_2e_triple
ref	0	t₁	#coq-Affine-t1_3a_107
ref	0	H	#coq-Affine-H_3a_109
def	0	v	coq-Affine-v_3a_112
ref	0	H₁	#coq-Affine-H1_3a_111
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-Affine-NewTriples_2e_triple
ref	0	t₂	#coq-Affine-t2_3a_108
ref	0	H₁	#coq-Affine-H1_3a_111
ref	0	Q	#coq-Affine-Q_3a_110
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-Affine-NewTriples_2e_triple
ref	0	trm_seq	#coq-LibSepReference-trm_seq
ref	0	t₁	#coq-Affine-t1_3a_107
ref	0	t₂	#coq-Affine-t2_3a_108
ref	0	H	#coq-Affine-H_3a_109
ref	0	Q	#coq-Affine-Q_3a_110
"#

/-- Links of the Coq block `(links := 41)`. -/
def b41 : String := r#"
ref	0	triple	#coq-Affine-NewTriples_2e_triple
ref	0	eval_seq	#coq-LibSepReference-eval_seq
ref	0	hstar_inv	#coq-LibSepReference-SepSimplArgs_2e_hstar_inv
ref	0	eval_conseq	#coq-LibSepReference-eval_conseq
ref	0	eval_frame	#coq-LibSepReference-eval_frame
"#

/-- Links of the Coq block `(links := 42)`. -/
def b42 : String := r#"
ref	1	(	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	)	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	\	#coq-Affine-60de723b3758066ad921153335e0c677
ref	0	GC	#coq-Affine-60de723b3758066ad921153335e0c677
ref	0	hstar_hgc_hgc	#coq-Affine-hstar_hgc_hgc
"#

/-- Links of the Coq block `(links := 43)`. -/
def b43 : String := r#"
def	0	triple_hgc_post	coq-Affine-NewTriples_2e_triple_hgc_post
def	0	t	coq-Affine-t_3a_113
def	0	H	coq-Affine-H_3a_114
def	0	Q	coq-Affine-Q_3a_115
ref	0	triple	#coq-Affine-NewTriples_2e_triple
ref	0	t	#coq-Affine-t_3a_113
ref	0	H	#coq-Affine-H_3a_114
ref	0	Q	#coq-Affine-Q_3a_115
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	\	#coq-Affine-60de723b3758066ad921153335e0c677
ref	0	GC	#coq-Affine-60de723b3758066ad921153335e0c677
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-Affine-NewTriples_2e_triple
ref	0	t	#coq-Affine-t_3a_113
ref	0	H	#coq-Affine-H_3a_114
ref	0	Q	#coq-Affine-Q_3a_115
"#

/-- Links of the Coq block `(links := 44)`. -/
def b44 : String := r#"
def	0	triple_haffine_post	coq-Affine-NewTriples_2e_triple_haffine_post
def	0	t	coq-Affine-t_3a_116
def	0	H	coq-Affine-H_3a_117
def	0	H'	coq-Affine-H_27__3a_118
def	0	Q	coq-Affine-Q_3a_119
ref	0	haffine	#coq-Affine-haffine
ref	0	H'	#coq-Affine-H_27__3a_118
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-Affine-NewTriples_2e_triple
ref	0	t	#coq-Affine-t_3a_116
ref	0	H	#coq-Affine-H_3a_117
ref	0	Q	#coq-Affine-Q_3a_119
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	H'	#coq-Affine-H_27__3a_118
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-Affine-NewTriples_2e_triple
ref	0	t	#coq-Affine-t_3a_116
ref	0	H	#coq-Affine-H_3a_117
ref	0	Q	#coq-Affine-Q_3a_119
"#

/-- Links of the Coq block `(links := 45)`. -/
def b45 : String := r#"
def	0	triple_hgc_post_from_triple_haffine_post	coq-Affine-NewTriples_2e_triple_hgc_post_from_triple_haffine_post
def	0	t	coq-Affine-t_3a_120
def	0	H	coq-Affine-H_3a_121
def	0	Q	coq-Affine-Q_3a_122
ref	0	triple	#coq-Affine-NewTriples_2e_triple
ref	0	t	#coq-Affine-t_3a_120
ref	0	H	#coq-Affine-H_3a_121
ref	0	Q	#coq-Affine-Q_3a_122
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	\	#coq-Affine-60de723b3758066ad921153335e0c677
ref	0	GC	#coq-Affine-60de723b3758066ad921153335e0c677
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-Affine-NewTriples_2e_triple
ref	0	t	#coq-Affine-t_3a_120
ref	0	H	#coq-Affine-H_3a_121
ref	0	Q	#coq-Affine-Q_3a_122
"#

/-- Links of the Coq block `(links := 46)`. -/
def b46 : String := r#"
def	0	triple_haffine_pre	coq-Affine-NewTriples_2e_triple_haffine_pre
def	0	t	coq-Affine-t_3a_123
def	0	H	coq-Affine-H_3a_124
def	0	H'	coq-Affine-H_27__3a_125
def	0	Q	coq-Affine-Q_3a_126
ref	0	haffine	#coq-Affine-haffine
ref	0	H'	#coq-Affine-H_27__3a_125
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-Affine-NewTriples_2e_triple
ref	0	t	#coq-Affine-t_3a_123
ref	0	H	#coq-Affine-H_3a_124
ref	0	Q	#coq-Affine-Q_3a_126
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-Affine-NewTriples_2e_triple
ref	0	t	#coq-Affine-t_3a_123
ref	0	H	#coq-Affine-H_3a_124
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H'	#coq-Affine-H_27__3a_125
ref	0	Q	#coq-Affine-Q_3a_126
"#

/-- Links of the Coq block `(links := 47)`. -/
def b47 : String := r#"
def	0	triple_conseq_frame_hgc	coq-Affine-NewTriples_2e_triple_conseq_frame_hgc
def	0	H₂	coq-Affine-H2_3a_127
def	0	H₁	coq-Affine-H1_3a_128
def	0	Q₁	coq-Affine-Q1_3a_129
def	0	t	coq-Affine-t_3a_130
def	0	H	coq-Affine-H_3a_131
def	0	Q	coq-Affine-Q_3a_132
ref	0	triple	#coq-Affine-NewTriples_2e_triple
ref	0	t	#coq-Affine-t_3a_130
ref	0	H₁	#coq-Affine-H1_3a_128
ref	0	Q₁	#coq-Affine-Q1_3a_129
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-Affine-H_3a_131
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₁	#coq-Affine-H1_3a_128
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₂	#coq-Affine-H2_3a_127
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q₁	#coq-Affine-Q1_3a_129
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	H₂	#coq-Affine-H2_3a_127
ref	0	===>	#coq-LibSepReference-9351a4f098e275023c32e0091e608189
ref	0	Q	#coq-Affine-Q_3a_132
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	\	#coq-Affine-60de723b3758066ad921153335e0c677
ref	0	GC	#coq-Affine-60de723b3758066ad921153335e0c677
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-Affine-NewTriples_2e_triple
ref	0	t	#coq-Affine-t_3a_130
ref	0	H	#coq-Affine-H_3a_131
ref	0	Q	#coq-Affine-Q_3a_132
"#

/-- Links of the Coq block `(links := 48)`. -/
def b48 : String := r#"
def	0	triple_ramified_frame_hgc	coq-Affine-NewTriples_2e_triple_ramified_frame_hgc
def	0	H₁	coq-Affine-H1_3a_133
def	0	Q₁	coq-Affine-Q1_3a_134
def	0	t	coq-Affine-t_3a_135
def	0	H	coq-Affine-H_3a_136
def	0	Q	coq-Affine-Q_3a_137
ref	0	triple	#coq-Affine-NewTriples_2e_triple
ref	0	t	#coq-Affine-t_3a_135
ref	0	H₁	#coq-Affine-H1_3a_133
ref	0	Q₁	#coq-Affine-Q1_3a_134
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-Affine-H_3a_136
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₁	#coq-Affine-H1_3a_133
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	Q₁	#coq-Affine-Q1_3a_134
ref	0	\−−∗	#coq-LibSepReference-5609a52f091556b9923d5758aa61f543
ref	0	(	#coq-LibSepReference-5609a52f091556b9923d5758aa61f543
ref	0	Q	#coq-Affine-Q_3a_137
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	\	#coq-Affine-60de723b3758066ad921153335e0c677
ref	0	GC	#coq-Affine-60de723b3758066ad921153335e0c677
ref	0	)	#coq-LibSepReference-5609a52f091556b9923d5758aa61f543
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-Affine-NewTriples_2e_triple
ref	0	t	#coq-Affine-t_3a_135
ref	0	H	#coq-Affine-H_3a_136
ref	0	Q	#coq-Affine-Q_3a_137
"#

/-- Links of the Coq block `(links := 49)`. -/
def b49 : String := r#"
def	0	wp	coq-Affine-NewTriples_2e_wp
def	0	t	coq-Affine-t_3a_138
ref	0	trm	#coq-LibSepReference-trm
def	0	Q	coq-Affine-Q_3a_139
ref	0	val	#coq-LibSepReference-val
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
def	0	s	coq-Affine-s_3a_140
ref	0	eval	#coq-LibSepReference-eval
ref	0	s	#coq-Affine-s_3a_140
ref	0	t	#coq-Affine-t_3a_138
ref	0	Q	#coq-Affine-Q_3a_139
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	\	#coq-Affine-60de723b3758066ad921153335e0c677
ref	0	GC	#coq-Affine-60de723b3758066ad921153335e0c677
"#

/-- Links of the Coq block `(links := 50)`. -/
def b50 : String := r#"
def	0	wp_equiv	coq-Affine-NewTriples_2e_wp_equiv
def	0	t	coq-Affine-t_3a_141
def	0	H	coq-Affine-H_3a_142
def	0	Q	coq-Affine-Q_3a_143
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	H	#coq-Affine-H_3a_142
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-Affine-NewTriples_2e_wp
ref	0	t	#coq-Affine-t_3a_141
ref	0	Q	#coq-Affine-Q_3a_143
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	triple	#coq-Affine-NewTriples_2e_triple
ref	0	t	#coq-Affine-t_3a_141
ref	0	H	#coq-Affine-H_3a_142
ref	0	Q	#coq-Affine-Q_3a_143
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
"#

/-- Links of the Coq block `(links := 51)`. -/
def b51 : String := r#"
def	0	wp_conseq	coq-Affine-NewTriples_2e_wp_conseq
def	0	t	coq-Affine-t_3a_144
def	0	Q₁	coq-Affine-Q1_3a_145
def	0	Q₂	coq-Affine-Q2_3a_146
ref	0	Q₁	#coq-Affine-Q1_3a_145
ref	0	===>	#coq-LibSepReference-9351a4f098e275023c32e0091e608189
ref	0	Q₂	#coq-Affine-Q2_3a_146
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	wp	#coq-Affine-NewTriples_2e_wp
ref	0	t	#coq-Affine-t_3a_144
ref	0	Q₁	#coq-Affine-Q1_3a_145
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-Affine-NewTriples_2e_wp
ref	0	t	#coq-Affine-t_3a_144
ref	0	Q₂	#coq-Affine-Q2_3a_146
ref	0	wp	#coq-Affine-NewTriples_2e_wp
ref	0	eval_conseq	#coq-LibSepReference-eval_conseq
def	0	wp_frame	coq-Affine-NewTriples_2e_wp_frame
def	0	t	coq-Affine-t_3a_147
def	0	H	coq-Affine-H_3a_148
def	0	Q	coq-Affine-Q_3a_149
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	wp	#coq-Affine-NewTriples_2e_wp
ref	0	t	#coq-Affine-t_3a_147
ref	0	Q	#coq-Affine-Q_3a_149
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H	#coq-Affine-H_3a_148
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-Affine-NewTriples_2e_wp
ref	0	t	#coq-Affine-t_3a_147
ref	0	Q	#coq-Affine-Q_3a_149
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	H	#coq-Affine-H_3a_148
ref	0	wp	#coq-Affine-NewTriples_2e_wp
ref	0	hstar_inv	#coq-LibSepReference-SepSimplArgs_2e_hstar_inv
ref	0	eval_conseq	#coq-LibSepReference-eval_conseq
ref	0	eval_frame	#coq-LibSepReference-eval_frame
"#

/-- Links of the Coq block `(links := 52)`. -/
def b52 : String := r#"
def	0	wp_hgc_post	coq-Affine-NewTriples_2e_wp_hgc_post
def	0	t	coq-Affine-t_3a_150
def	0	Q	coq-Affine-Q_3a_151
ref	0	wp	#coq-Affine-NewTriples_2e_wp
ref	0	t	#coq-Affine-t_3a_150
ref	0	Q	#coq-Affine-Q_3a_151
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	\	#coq-Affine-60de723b3758066ad921153335e0c677
ref	0	GC	#coq-Affine-60de723b3758066ad921153335e0c677
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-Affine-NewTriples_2e_wp
ref	0	t	#coq-Affine-t_3a_150
ref	0	Q	#coq-Affine-Q_3a_151
"#

/-- Links of the Coq block `(links := 53)`. -/
def b53 : String := r#"
def	0	wp_haffine_pre	coq-Affine-NewTriples_2e_wp_haffine_pre
def	0	t	coq-Affine-t_3a_152
def	0	H	coq-Affine-H_3a_153
def	0	Q	coq-Affine-Q_3a_154
ref	0	haffine	#coq-Affine-haffine
ref	0	H	#coq-Affine-H_3a_153
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	wp	#coq-Affine-NewTriples_2e_wp
ref	0	t	#coq-Affine-t_3a_152
ref	0	Q	#coq-Affine-Q_3a_154
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H	#coq-Affine-H_3a_153
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-Affine-NewTriples_2e_wp
ref	0	t	#coq-Affine-t_3a_152
ref	0	Q	#coq-Affine-Q_3a_154
"#

/-- Links of the Coq block `(links := 54)`. -/
def b54 : String := r#"
def	0	wp_ramified	coq-Affine-NewTriples_2e_wp_ramified
def	0	Q₁	coq-Affine-Q1_3a_155
def	0	Q₂	coq-Affine-Q2_3a_156
def	0	t	coq-Affine-t_3a_157
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	wp	#coq-Affine-NewTriples_2e_wp
ref	0	t	#coq-Affine-t_3a_157
ref	0	Q₁	#coq-Affine-Q1_3a_155
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	Q₁	#coq-Affine-Q1_3a_155
ref	0	\−−∗	#coq-LibSepReference-5609a52f091556b9923d5758aa61f543
ref	0	(	#coq-LibSepReference-5609a52f091556b9923d5758aa61f543
ref	0	Q₂	#coq-Affine-Q2_3a_156
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	\	#coq-Affine-60de723b3758066ad921153335e0c677
ref	0	GC	#coq-Affine-60de723b3758066ad921153335e0c677
ref	0	)	#coq-LibSepReference-5609a52f091556b9923d5758aa61f543
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	(	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-Affine-NewTriples_2e_wp
ref	0	t	#coq-Affine-t_3a_157
ref	0	Q₂	#coq-Affine-Q2_3a_156
ref	0	)	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
"#

/-- Links of the Coq block `(links := 55)`. -/
def b55 : String := r#"
def	0	xwp_lemma	coq-Affine-NewTriples_2e_xwp_lemma
def	0	v₁	coq-Affine-v1_3a_158
def	0	v₂	coq-Affine-v2_3a_159
def	0	x	coq-Affine-x_3a_160
def	0	t₁	coq-Affine-t1_3a_161
def	0	H	coq-Affine-H_3a_162
def	0	Q	coq-Affine-Q_3a_163
ref	0	v₁	#coq-Affine-v1_3a_158
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_fun	#coq-LibSepReference-val_fun
ref	0	x	#coq-Affine-x_3a_160
ref	0	t₁	#coq-Affine-t1_3a_161
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-Affine-H_3a_162
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wpgen	#coq-LibSepReference-wpgen
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	x	#coq-Affine-x_3a_160
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	v₂	#coq-Affine-v2_3a_159
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	t₁	#coq-Affine-t1_3a_161
ref	0	Q	#coq-Affine-Q_3a_163
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-Affine-NewTriples_2e_triple
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	v₁	#coq-Affine-v1_3a_158
ref	0	v₂	#coq-Affine-v2_3a_159
ref	0	H	#coq-Affine-H_3a_162
ref	0	Q	#coq-Affine-Q_3a_163
"#

/-- Links of the Coq block `(links := 56)`. -/
def b56 : String := r#"
def	0	xwp_lemma'	coq-Affine-NewTriples_2e_xwp_lemma_27_
def	0	v₁	coq-Affine-v1_3a_166
def	0	v₂	coq-Affine-v2_3a_167
def	0	x	coq-Affine-x_3a_168
def	0	t₁	coq-Affine-t1_3a_169
def	0	H	coq-Affine-H_3a_170
def	0	Q	coq-Affine-Q_3a_171
ref	0	v₁	#coq-Affine-v1_3a_166
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_fun	#coq-LibSepReference-val_fun
ref	0	x	#coq-Affine-x_3a_168
ref	0	t₁	#coq-Affine-t1_3a_169
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-Affine-H_3a_170
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wpgen	#coq-LibSepReference-wpgen
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	x	#coq-Affine-x_3a_168
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	v₂	#coq-Affine-v2_3a_167
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	t₁	#coq-Affine-t1_3a_169
ref	0	Q	#coq-Affine-Q_3a_171
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	\	#coq-Affine-60de723b3758066ad921153335e0c677
ref	0	GC	#coq-Affine-60de723b3758066ad921153335e0c677
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-Affine-NewTriples_2e_triple
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	v₁	#coq-Affine-v1_3a_166
ref	0	v₂	#coq-Affine-v2_3a_167
ref	0	H	#coq-Affine-H_3a_170
ref	0	Q	#coq-Affine-Q_3a_171
ref	0	triple_hgc_post	#coq-Affine-NewTriples_2e_triple_hgc_post
ref	0	xwp_lemma	#coq-Affine-NewTriples_2e_xwp_lemma
"#

/-- Links of the Coq block `(links := 57)`. -/
def b57 : String := r#"
ref	0	xwp_lemma'	#coq-Affine-NewTriples_2e_xwp_lemma_27_
ref	0	wpgen_var	#coq-LibSepReference-wpgen_var
"#

/-- Links of the Coq block `(links := 58)`. -/
def b58 : String := r#"
def	0	MotivatingExampleWithUpdatedXwp	coq-Affine-NewTriples_2e_MotivatingExampleWithUpdatedXwp
ref	0	MotivatingExample	#coq-Affine-MotivatingExample
"#

/-- Links of the Coq block `(links := 59)`. -/
def b59 : String := r#"
def	0	haffine_hany	coq-Affine-NewTriples_2e_MotivatingExampleWithUpdatedXwp_2e_haffine_hany
def	0	H	coq-Affine-H_3a_172
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	haffine	#coq-Affine-haffine
ref	0	H	#coq-Affine-H_3a_172
"#

/-- Links of the Coq block `(links := 60)`. -/
def b60 : String := r#"
def	0	triple_succ_using_incr	coq-Affine-NewTriples_2e_MotivatingExampleWithUpdatedXwp_2e_triple_succ_using_incr
def	0	n	coq-Affine-n_3a_175
ref	0	triple	#coq-Affine-NewTriples_2e_triple
ref	0	succ_using_incr	#coq-Affine-MotivatingExample_2e_succ_using_incr
ref	0	n	#coq-Affine-n_3a_175
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
def	0	r	coq-Affine-r_3a_176
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Affine-r_3a_176
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Affine-n_3a_175
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	himpl_hgc_r	#coq-Affine-himpl_hgc_r
ref	0	haffine_hany	#coq-Affine-NewTriples_2e_MotivatingExampleWithUpdatedXwp_2e_haffine_hany
"#

/-- Links of the Coq block `(links := 61)`. -/
def b61 : String := r#"
ref	0	MotivatingExampleWithUpdatedXwp	#coq-Affine-NewTriples_2e_MotivatingExampleWithUpdatedXwp
"#

/-- Links of the Coq block `(links := 62)`. -/
def b62 : String := r#"
def	0	mkstruct	coq-Affine-NewTriples_2e_mkstruct
def	0	F	coq-Affine-F_3a_177
ref	0	formula	#coq-LibSepReference-formula
ref	0	formula	#coq-LibSepReference-formula
def	0	Q	coq-Affine-Q_3a_178
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	Q'	coq-Affine-Q_27__3a_179
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	F	#coq-Affine-F_3a_177
ref	0	Q'	#coq-Affine-Q_27__3a_179
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	Q'	#coq-Affine-Q_27__3a_179
ref	0	\−−∗	#coq-LibSepReference-5609a52f091556b9923d5758aa61f543
ref	0	(	#coq-LibSepReference-5609a52f091556b9923d5758aa61f543
ref	0	Q	#coq-Affine-Q_3a_178
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	\	#coq-Affine-60de723b3758066ad921153335e0c677
ref	0	GC	#coq-Affine-60de723b3758066ad921153335e0c677
ref	0	)	#coq-LibSepReference-5609a52f091556b9923d5758aa61f543
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
"#

/-- Links of the Coq block `(links := 63)`. -/
def b63 : String := r#"
def	0	mkstruct_hgc	coq-Affine-NewTriples_2e_mkstruct_hgc
def	0	Q	coq-Affine-Q_3a_180
def	0	F	coq-Affine-F_3a_181
ref	0	mkstruct	#coq-Affine-NewTriples_2e_mkstruct
ref	0	F	#coq-Affine-F_3a_181
ref	0	Q	#coq-Affine-Q_3a_180
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	\	#coq-Affine-60de723b3758066ad921153335e0c677
ref	0	GC	#coq-Affine-60de723b3758066ad921153335e0c677
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	mkstruct	#coq-Affine-NewTriples_2e_mkstruct
ref	0	F	#coq-Affine-F_3a_181
ref	0	Q	#coq-Affine-Q_3a_180
ref	0	mkstruct	#coq-Affine-NewTriples_2e_mkstruct
ref	0	hgc	#coq-Affine-hgc
ref	0	\	#coq-Affine-60de723b3758066ad921153335e0c677
ref	0	GC	#coq-Affine-60de723b3758066ad921153335e0c677
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\	#coq-Affine-60de723b3758066ad921153335e0c677
ref	0	GC	#coq-Affine-60de723b3758066ad921153335e0c677
ref	0	hstar_hgc_hgc	#coq-Affine-hstar_hgc_hgc
"#

/-- Links of the Coq block `(links := 64)`. -/
def b64 : String := r#"
def	0	mkstruct_erase	coq-Affine-NewTriples_2e_mkstruct_erase
def	0	F	coq-Affine-F_3a_182
def	0	Q	coq-Affine-Q_3a_183
ref	0	F	#coq-Affine-F_3a_182
ref	0	Q	#coq-Affine-Q_3a_183
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	mkstruct	#coq-Affine-NewTriples_2e_mkstruct
ref	0	F	#coq-Affine-F_3a_182
ref	0	Q	#coq-Affine-Q_3a_183
ref	0	mkstruct	#coq-Affine-NewTriples_2e_mkstruct
ref	0	himpl_hgc_r	#coq-Affine-himpl_hgc_r
ref	0	haffine_hempty	#coq-Affine-haffine_hempty
def	0	mkstruct_conseq	coq-Affine-NewTriples_2e_mkstruct_conseq
def	0	F	coq-Affine-F_3a_184
def	0	Q₁	coq-Affine-Q1_3a_185
def	0	Q₂	coq-Affine-Q2_3a_186
ref	0	Q₁	#coq-Affine-Q1_3a_185
ref	0	===>	#coq-LibSepReference-9351a4f098e275023c32e0091e608189
ref	0	Q₂	#coq-Affine-Q2_3a_186
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	mkstruct	#coq-Affine-NewTriples_2e_mkstruct
ref	0	F	#coq-Affine-F_3a_184
ref	0	Q₁	#coq-Affine-Q1_3a_185
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	mkstruct	#coq-Affine-NewTriples_2e_mkstruct
ref	0	F	#coq-Affine-F_3a_184
ref	0	Q₂	#coq-Affine-Q2_3a_186
ref	0	mkstruct	#coq-Affine-NewTriples_2e_mkstruct
def	0	mkstruct_frame	coq-Affine-NewTriples_2e_mkstruct_frame
def	0	F	coq-Affine-F_3a_187
def	0	H	coq-Affine-H_3a_188
def	0	Q	coq-Affine-Q_3a_189
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	mkstruct	#coq-Affine-NewTriples_2e_mkstruct
ref	0	F	#coq-Affine-F_3a_187
ref	0	Q	#coq-Affine-Q_3a_189
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H	#coq-Affine-H_3a_188
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	mkstruct	#coq-Affine-NewTriples_2e_mkstruct
ref	0	F	#coq-Affine-F_3a_187
ref	0	Q	#coq-Affine-Q_3a_189
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	H	#coq-Affine-H_3a_188
ref	0	mkstruct	#coq-Affine-NewTriples_2e_mkstruct
def	0	mkstruct_monotone	coq-Affine-NewTriples_2e_mkstruct_monotone
def	0	F₁	coq-Affine-F1_3a_190
def	0	F₂	coq-Affine-F2_3a_191
def	0	Q	coq-Affine-Q_3a_192
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	Q	coq-Affine-Q_3a_193
ref	0	F₁	#coq-Affine-F1_3a_190
ref	0	Q	#coq-Affine-Q_3a_193
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	F₂	#coq-Affine-F2_3a_191
ref	0	Q	#coq-Affine-Q_3a_193
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	mkstruct	#coq-Affine-NewTriples_2e_mkstruct
ref	0	F₁	#coq-Affine-F1_3a_190
ref	0	Q	#coq-Affine-Q_3a_192
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	mkstruct	#coq-Affine-NewTriples_2e_mkstruct
ref	0	F₂	#coq-Affine-F2_3a_191
ref	0	Q	#coq-Affine-Q_3a_192
ref	0	mkstruct	#coq-Affine-NewTriples_2e_mkstruct
"#

/-- Links of the Coq block `(links := 65)`. -/
def b65 : String := r#"
def	0	mkstruct_haffine_post	coq-Affine-NewTriples_2e_mkstruct_haffine_post
def	0	H	coq-Affine-H_3a_194
def	0	Q	coq-Affine-Q_3a_195
def	0	F	coq-Affine-F_3a_196
ref	0	haffine	#coq-Affine-haffine
ref	0	H	#coq-Affine-H_3a_194
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	mkstruct	#coq-Affine-NewTriples_2e_mkstruct
ref	0	F	#coq-Affine-F_3a_196
ref	0	Q	#coq-Affine-Q_3a_195
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	H	#coq-Affine-H_3a_194
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	mkstruct	#coq-Affine-NewTriples_2e_mkstruct
ref	0	F	#coq-Affine-F_3a_196
ref	0	Q	#coq-Affine-Q_3a_195
"#

/-- Links of the Coq block `(links := 66)`. -/
def b66 : String := r#"
def	0	mkstruct_haffine_pre	coq-Affine-NewTriples_2e_mkstruct_haffine_pre
def	0	H	coq-Affine-H_3a_197
def	0	Q	coq-Affine-Q_3a_198
def	0	F	coq-Affine-F_3a_199
ref	0	haffine	#coq-Affine-haffine
ref	0	H	#coq-Affine-H_3a_197
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	mkstruct	#coq-Affine-NewTriples_2e_mkstruct
ref	0	F	#coq-Affine-F_3a_199
ref	0	Q	#coq-Affine-Q_3a_198
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H	#coq-Affine-H_3a_197
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	mkstruct	#coq-Affine-NewTriples_2e_mkstruct
ref	0	F	#coq-Affine-F_3a_199
ref	0	Q	#coq-Affine-Q_3a_198
"#

/-- Links of the Coq block `(links := 67)`. -/
def b67 : String := r#"
ref	0	NewTriples	#coq-Affine-NewTriples
"#

/-- Links of the Coq block `(links := 68)`. -/
def b68 : String := r#"
def	0	Xaffine	coq-Affine-Xaffine
"#

/-- Links of the Coq block `(links := 69)`. -/
def b69 : String := r#"
ref	1	haffine	#coq-Affine-haffine
ref	0	hempty	#coq-LibSepReference-SepSimplArgs_2e_hempty
ref	0	haffine_hempty	#coq-Affine-haffine_hempty
ref	0	hpure	#coq-LibSepReference-SepSimplArgs_2e_hpure
ref	0	haffine_hpure	#coq-Affine-haffine_hpure
ref	0	hstar	#coq-LibSepReference-SepSimplArgs_2e_hstar
ref	0	haffine_hstar	#coq-Affine-haffine_hstar
ref	0	hexists	#coq-LibSepReference-SepSimplArgs_2e_hexists
ref	0	haffine_hexists	#coq-Affine-haffine_hexists
ref	0	hforall	#coq-LibSepReference-SepSimplArgs_2e_hforall
ref	0	haffine_hforall	#coq-Affine-haffine_hforall
ref	0	hgc	#coq-Affine-hgc
ref	0	haffine_hgc	#coq-Affine-haffine_hgc
def	0	xaffine_demo	coq-Affine-Xaffine_2e_xaffine_demo
def	0	H₁	coq-Affine-H1_3a_200
def	0	H₂	coq-Affine-H2_3a_201
def	0	H₃	coq-Affine-H3_3a_202
ref	0	haffine	#coq-Affine-haffine
ref	0	H₁	#coq-Affine-H1_3a_200
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	haffine	#coq-Affine-haffine
ref	0	H₃	#coq-Affine-H3_3a_202
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	haffine	#coq-Affine-haffine
ref	0	H₁	#coq-Affine-H1_3a_200
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₂	#coq-Affine-H2_3a_201
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₃	#coq-Affine-H3_3a_202
ref	0	Xaffine	#coq-Affine-Xaffine
def	0	XsimplExtended	coq-Affine-XsimplExtended
ref	0	LibSepReference	@LibSepReference
"#

/-- Links of the Coq block `(links := 70)`. -/
def b70 : String := r#"
def	0	xsimpl_xgc_demo	coq-Affine-XsimplExtended_2e_xsimpl_xgc_demo
def	0	H₁	coq-Affine-H1_3a_203
def	0	H₂	coq-Affine-H2_3a_204
ref	0	H₁	#coq-Affine-H1_3a_203
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₂	#coq-Affine-H2_3a_204
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₂	#coq-Affine-H2_3a_204
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\	#coq-LibSepReference-5e7f0b24a844c8e20e7e8da54b64a002
ref	0	GC	#coq-LibSepReference-5e7f0b24a844c8e20e7e8da54b64a002
"#

/-- Links of the Coq block `(links := 71)`. -/
def b71 : String := r#"
def	0	xsimpl_xaffine_demo	coq-Affine-XsimplExtended_2e_xsimpl_xaffine_demo
def	0	H₁	coq-Affine-H1_3a_205
def	0	H₂	coq-Affine-H2_3a_206
ref	0	haffine	#coq-LibSepReference-SepSimplArgs_2e_haffine
ref	0	H₁	#coq-Affine-H1_3a_205
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H₁	#coq-Affine-H1_3a_205
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₂	#coq-Affine-H2_3a_206
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₂	#coq-Affine-H2_3a_206
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\	#coq-LibSepReference-5e7f0b24a844c8e20e7e8da54b64a002
ref	0	GC	#coq-LibSepReference-5e7f0b24a844c8e20e7e8da54b64a002
ref	0	XsimplExtended	#coq-Affine-XsimplExtended
"#

/-- Links of the Coq block `(links := 72)`. -/
def b72 : String := r#"
def	0	XGC	coq-Affine-XGC
ref	0	LibSepReference	@LibSepReference
"#

/-- Links of the Coq block `(links := 73)`. -/
def b73 : String := r#"
def	0	mkstruct_hgc	coq-Affine-XGC_2e_mkstruct_hgc
def	0	Q	coq-Affine-Q_3a_207
def	0	F	coq-Affine-F_3a_208
ref	0	mkstruct	#coq-LibSepReference-mkstruct
ref	0	F	#coq-Affine-F_3a_208
ref	0	Q	#coq-Affine-Q_3a_207
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	\	#coq-LibSepReference-5e7f0b24a844c8e20e7e8da54b64a002
ref	0	GC	#coq-LibSepReference-5e7f0b24a844c8e20e7e8da54b64a002
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	mkstruct	#coq-LibSepReference-mkstruct
ref	0	F	#coq-Affine-F_3a_208
ref	0	Q	#coq-Affine-Q_3a_207
"#

/-- Links of the Coq block `(links := 74)`. -/
def b74 : String := r#"
def	0	xgc_lemma	coq-Affine-XGC_2e_xgc_lemma
def	0	H₁	coq-Affine-H1_3a_211
def	0	H₂	coq-Affine-H2_3a_212
def	0	H	coq-Affine-H_3a_213
def	0	F	coq-Affine-F_3a_214
def	0	Q	coq-Affine-Q_3a_215
ref	0	H	#coq-Affine-H_3a_213
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₁	#coq-Affine-H1_3a_211
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₂	#coq-Affine-H2_3a_212
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	haffine	#coq-LibSepReference-SepSimplArgs_2e_haffine
ref	0	H₁	#coq-Affine-H1_3a_211
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H₂	#coq-Affine-H2_3a_212
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	mkstruct	#coq-LibSepReference-mkstruct
ref	0	F	#coq-Affine-F_3a_214
ref	0	Q	#coq-Affine-Q_3a_215
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-Affine-H_3a_213
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	mkstruct	#coq-LibSepReference-mkstruct
ref	0	F	#coq-Affine-F_3a_214
ref	0	Q	#coq-Affine-Q_3a_215
ref	0	himpl_trans	#coq-LibSepReference-SepSimplArgs_2e_himpl_trans
ref	0	mkstruct_frame	#coq-LibSepReference-mkstruct_frame
ref	0	himpl_trans_r	#coq-LibSepReference-SepSimplArgs_2e_himpl_trans_r
ref	0	mkstruct_hgc	#coq-Affine-XGC_2e_mkstruct_hgc
ref	0	mkstruct_conseq	#coq-LibSepReference-mkstruct_conseq
ref	0	xgc_lemma	#coq-Affine-XGC_2e_xgc_lemma
def	0	xgc_demo	coq-Affine-XGC_2e_xgc_demo
def	0	H₁	coq-Affine-H1_3a_216
def	0	H₂	coq-Affine-H2_3a_217
def	0	H₃	coq-Affine-H3_3a_218
def	0	F	coq-Affine-F_3a_219
def	0	Q	coq-Affine-Q_3a_220
ref	0	haffine	#coq-LibSepReference-SepSimplArgs_2e_haffine
ref	0	H₂	#coq-Affine-H2_3a_217
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₁	#coq-Affine-H1_3a_216
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₂	#coq-Affine-H2_3a_217
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₃	#coq-Affine-H3_3a_218
ref	0	)	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	mkstruct	#coq-LibSepReference-mkstruct
ref	0	F	#coq-Affine-F_3a_219
ref	0	Q	#coq-Affine-Q_3a_220
"#

/-- Links of the Coq block `(links := 75)`. -/
def b75 : String := r#"
ref	0	xgc_lemma	#coq-Affine-XGC_2e_xgc_lemma
def	0	xgc_keep_demo	coq-Affine-XGC_2e_xgc_keep_demo
def	0	H₁	coq-Affine-H1_3a_221
def	0	H₂	coq-Affine-H2_3a_222
def	0	H₃	coq-Affine-H3_3a_223
def	0	F	coq-Affine-F_3a_224
def	0	Q	coq-Affine-Q_3a_225
ref	0	haffine	#coq-LibSepReference-SepSimplArgs_2e_haffine
ref	0	H₁	#coq-Affine-H1_3a_221
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	haffine	#coq-LibSepReference-SepSimplArgs_2e_haffine
ref	0	H₃	#coq-Affine-H3_3a_223
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₁	#coq-Affine-H1_3a_221
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₂	#coq-Affine-H2_3a_222
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₃	#coq-Affine-H3_3a_223
ref	0	)	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	mkstruct	#coq-LibSepReference-mkstruct
ref	0	F	#coq-Affine-F_3a_224
ref	0	Q	#coq-Affine-Q_3a_225
"#

/-- Links of the Coq block `(links := 76)`. -/
def b76 : String := r#"
def	0	xgc_post_lemma	coq-Affine-XGC_2e_xgc_post_lemma
def	0	H	coq-Affine-H_3a_226
def	0	Q	coq-Affine-Q_3a_227
def	0	F	coq-Affine-F_3a_228
ref	0	H	#coq-Affine-H_3a_226
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	mkstruct	#coq-LibSepReference-mkstruct
ref	0	F	#coq-Affine-F_3a_228
ref	0	Q	#coq-Affine-Q_3a_227
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	\	#coq-LibSepReference-5e7f0b24a844c8e20e7e8da54b64a002
ref	0	GC	#coq-LibSepReference-5e7f0b24a844c8e20e7e8da54b64a002
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-Affine-H_3a_226
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	mkstruct	#coq-LibSepReference-mkstruct
ref	0	F	#coq-Affine-F_3a_228
ref	0	Q	#coq-Affine-Q_3a_227
ref	0	mkstruct_hgc	#coq-Affine-XGC_2e_mkstruct_hgc
ref	0	xgc_post_lemma	#coq-Affine-XGC_2e_xgc_post_lemma
"#

/-- Links of the Coq block `(links := 77)`. -/
def b77 : String := r#"
def	0	H₁	coq-Affine-H1_3a_229
def	0	H₂	coq-Affine-H2_3a_230
def	0	H₃	coq-Affine-H3_3a_231
def	0	F	coq-Affine-F_3a_232
def	0	Q	coq-Affine-Q_3a_233
ref	0	haffine	#coq-LibSepReference-SepSimplArgs_2e_haffine
ref	0	H₁	#coq-Affine-H1_3a_229
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	haffine	#coq-LibSepReference-SepSimplArgs_2e_haffine
ref	0	H₃	#coq-Affine-H3_3a_231
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H₁	#coq-Affine-H1_3a_229
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	mkstruct	#coq-LibSepReference-mkstruct
ref	0	F	#coq-Affine-F_3a_232
ref	0	Q	#coq-Affine-Q_3a_233
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	H₂	#coq-Affine-H2_3a_230
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	H₃	#coq-Affine-H3_3a_231
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H₁	#coq-Affine-H1_3a_229
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	mkstruct	#coq-LibSepReference-mkstruct
ref	0	F	#coq-Affine-F_3a_232
ref	0	Q	#coq-Affine-Q_3a_233
ref	0	mkstruct_conseq	#coq-LibSepReference-mkstruct_conseq
ref	0	XGC	#coq-Affine-XGC
"#

/-- Links of the Coq block `(links := 78)`. -/
def b78 : String := r#"
def	0	HaffineQuantifiers	coq-Affine-HaffineQuantifiers
"#

/-- Links of the Coq block `(links := 79)`. -/
def b79 : String := r#"
def	0	haffine_post	coq-Affine-HaffineQuantifiers_2e_haffine_post
def	0	A	coq-Affine-A_3a_234
def	0	J	coq-Affine-J_3a_235
ref	0	A	#coq-Affine-A_3a_234
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
def	0	x	coq-Affine-x_3a_236
ref	0	haffine	#coq-Affine-haffine
ref	0	J	#coq-Affine-J_3a_235
ref	0	x	#coq-Affine-x_3a_236
"#

/-- Links of the Coq block `(links := 80)`. -/
def b80 : String := r#"
def	0	haffine_hexists	coq-Affine-HaffineQuantifiers_2e_haffine_hexists
def	0	A	coq-Affine-A_3a_237
def	0	J	coq-Affine-J_3a_238
ref	0	A	#coq-Affine-A_3a_237
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	haffine_post	#coq-Affine-HaffineQuantifiers_2e_haffine_post
ref	0	J	#coq-Affine-J_3a_238
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	haffine	#coq-Affine-haffine
ref	0	hexists	#coq-LibSepReference-SepSimplArgs_2e_hexists
ref	0	J	#coq-Affine-J_3a_238
def	0	haffine_hforall	coq-Affine-HaffineQuantifiers_2e_haffine_hforall
def	0	A	coq-Affine-A_3a_239
def	0	Inhab	coq-Affine-H_3a_240
def	0	J	coq-Affine-J_3a_241
ref	0	A	#coq-Affine-A_3a_239
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	haffine_post	#coq-Affine-HaffineQuantifiers_2e_haffine_post
ref	0	J	#coq-Affine-J_3a_241
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	haffine	#coq-Affine-haffine
ref	0	hforall	#coq-LibSepReference-SepSimplArgs_2e_hforall
ref	0	J	#coq-Affine-J_3a_241
ref	0	hforall_inv	#coq-LibSepReference-SepSimplArgs_2e_hforall_inv
ref	0	HaffineQuantifiers	#coq-Affine-HaffineQuantifiers
"#

/-- Links of the Coq block `(links := 81)`. -/
def b81 : String := r#"
def	0	FromPreToPostGC	coq-Affine-FromPreToPostGC
ref	0	Rules	@Rules
ref	0	ProofsSameSemantics	#coq-Rules-ProofsSameSemantics
"#

/-- Links of the Coq block `(links := 82)`. -/
def b82 : String := r#"
def	0	triple_hgc_pre	coq-Affine-FromPreToPostGC_2e_triple_hgc_pre
def	0	t	coq-Affine-t_3a_242
def	0	H	coq-Affine-H_3a_243
def	0	Q	coq-Affine-Q_3a_244
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-Affine-t_3a_242
ref	0	H	#coq-Affine-H_3a_243
ref	0	Q	#coq-Affine-Q_3a_244
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-Affine-t_3a_242
ref	0	H	#coq-Affine-H_3a_243
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\	#coq-LibSepReference-5e7f0b24a844c8e20e7e8da54b64a002
ref	0	GC	#coq-LibSepReference-5e7f0b24a844c8e20e7e8da54b64a002
ref	0	Q	#coq-Affine-Q_3a_244
def	0	triple_hgc_post	coq-Affine-FromPreToPostGC_2e_triple_hgc_post
def	0	t	coq-Affine-t_3a_247
def	0	H	coq-Affine-H_3a_248
def	0	Q	coq-Affine-Q_3a_249
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-Affine-t_3a_247
ref	0	H	#coq-Affine-H_3a_248
ref	0	Q	#coq-Affine-Q_3a_249
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	\	#coq-LibSepReference-5e7f0b24a844c8e20e7e8da54b64a002
ref	0	GC	#coq-LibSepReference-5e7f0b24a844c8e20e7e8da54b64a002
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-Affine-t_3a_247
ref	0	H	#coq-Affine-H_3a_248
ref	0	Q	#coq-Affine-Q_3a_249
"#

/-- Links of the Coq block `(links := 83)`. -/
def b83 : String := r#"
def	0	eta_same_triples	coq-Affine-FromPreToPostGC_2e_eta_same_triples
def	0	t	coq-Affine-t_3a_252
ref	0	trm	#coq-LibSepReference-trm
def	0	x	coq-Affine-x_3a_253
ref	0	var	#coq-LibSepVar-var
def	0	H	coq-Affine-H_3a_254
def	0	Q	coq-Affine-Q_3a_255
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-Affine-t_3a_252
ref	0	H	#coq-Affine-H_3a_254
ref	0	Q	#coq-Affine-Q_3a_255
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	trm_let	#coq-LibSepReference-trm_let
ref	0	x	#coq-Affine-x_3a_253
ref	0	t	#coq-Affine-t_3a_252
ref	0	x	#coq-Affine-x_3a_253
ref	0	H	#coq-Affine-H_3a_254
ref	0	Q	#coq-Affine-Q_3a_255
"#

/-- Links of the Coq block `(links := 84)`. -/
def b84 : String := r#"
def	0	triple_hgc_post_from_hgc_pre	coq-Affine-FromPreToPostGC_2e_triple_hgc_post_from_hgc_pre
def	0	t	coq-Affine-t_3a_258
def	0	H	coq-Affine-H_3a_259
def	0	Q	coq-Affine-Q_3a_260
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-Affine-t_3a_258
ref	0	H	#coq-Affine-H_3a_259
ref	0	Q	#coq-Affine-Q_3a_260
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	\	#coq-LibSepReference-5e7f0b24a844c8e20e7e8da54b64a002
ref	0	GC	#coq-LibSepReference-5e7f0b24a844c8e20e7e8da54b64a002
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-Affine-t_3a_258
ref	0	H	#coq-Affine-H_3a_259
ref	0	Q	#coq-Affine-Q_3a_260
ref	0	eta_same_triples	#coq-Affine-FromPreToPostGC_2e_eta_same_triples
ref	0	triple_let	#coq-Rules-triple_let
ref	0	triple_hgc_pre	#coq-Affine-FromPreToPostGC_2e_triple_hgc_pre
ref	0	triple_val	#coq-Rules-triple_val
ref	0	FromPreToPostGC	#coq-Affine-FromPreToPostGC
"#

end SLF.Affine.CoqLinks

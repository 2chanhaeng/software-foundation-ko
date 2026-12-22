/-!
The identifier links of the Coq blocks of `SLF.WPsem`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace SLF.WPsem.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	Rules	@Rules
ref	0	var	#coq-LibSepVar-var
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
ref	0	val	#coq-LibSepReference-val
ref	0	loc	#coq-LibSepReference-loc
ref	0	heap	#coq-LibSepReference-heap
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	val	#coq-LibSepReference-val
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	wp	coq-WPsem-wp
def	0	t	coq-WPsem-t_3a_1
ref	0	trm	#coq-LibSepReference-trm
def	0	Q	coq-WPsem-Q_3a_2
ref	0	val	#coq-LibSepReference-val
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
def	0	s	coq-WPsem-s_3a_3
ref	0	eval	#coq-LibSepReference-eval
ref	0	s	#coq-WPsem-s_3a_3
ref	0	t	#coq-WPsem-t_3a_1
ref	0	Q	#coq-WPsem-Q_3a_2
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	wp_equiv	coq-WPsem-wp_equiv
def	0	t	coq-WPsem-t_3a_4
def	0	H	coq-WPsem-H_3a_5
def	0	Q	coq-WPsem-Q_3a_6
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	H	#coq-WPsem-H_3a_5
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-WPsem-wp
ref	0	t	#coq-WPsem-t_3a_4
ref	0	Q	#coq-WPsem-Q_3a_6
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-WPsem-t_3a_4
ref	0	H	#coq-WPsem-H_3a_5
ref	0	Q	#coq-WPsem-Q_3a_6
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	wp_pre	coq-WPsem-wp_pre
def	0	t	coq-WPsem-t_3a_7
def	0	Q	coq-WPsem-Q_3a_8
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-WPsem-t_3a_7
ref	0	wp	#coq-WPsem-wp
ref	0	t	#coq-WPsem-t_3a_7
ref	0	Q	#coq-WPsem-Q_3a_8
ref	0	Q	#coq-WPsem-Q_3a_8
ref	0	wp_equiv	#coq-WPsem-wp_equiv
ref	0	himpl_refl	#coq-LibSepReference-SepSimplArgs_2e_himpl_refl
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	wp_weakest	coq-WPsem-wp_weakest
def	0	t	coq-WPsem-t_3a_9
def	0	H	coq-WPsem-H_3a_10
def	0	Q	coq-WPsem-Q_3a_11
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-WPsem-t_3a_9
ref	0	H	#coq-WPsem-H_3a_10
ref	0	Q	#coq-WPsem-Q_3a_11
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-WPsem-H_3a_10
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-WPsem-wp
ref	0	t	#coq-WPsem-t_3a_9
ref	0	Q	#coq-WPsem-Q_3a_11
ref	0	wp_equiv	#coq-WPsem-wp_equiv
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	wp_frame	coq-WPsem-wp_frame
def	0	t	coq-WPsem-t_3a_12
def	0	H	coq-WPsem-H_3a_13
def	0	Q	coq-WPsem-Q_3a_14
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	wp	#coq-WPsem-wp
ref	0	t	#coq-WPsem-t_3a_12
ref	0	Q	#coq-WPsem-Q_3a_14
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H	#coq-WPsem-H_3a_13
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-WPsem-wp
ref	0	t	#coq-WPsem-t_3a_12
ref	0	Q	#coq-WPsem-Q_3a_14
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	H	#coq-WPsem-H_3a_13
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
ref	0	wp	#coq-WPsem-wp
ref	0	hstar_inv	#coq-LibSepReference-SepSimplArgs_2e_hstar_inv
ref	0	eval_conseq	#coq-LibSepReference-eval_conseq
ref	0	eval_frame	#coq-LibSepReference-eval_frame
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	wp_frame_trans	coq-WPsem-wp_frame_trans
def	0	t	coq-WPsem-t_3a_15
def	0	H₁	coq-WPsem-H1_3a_16
def	0	Q	coq-WPsem-Q_3a_17
def	0	H	coq-WPsem-H_3a_18
ref	0	H₁	#coq-WPsem-H1_3a_16
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-WPsem-wp
ref	0	t	#coq-WPsem-t_3a_15
ref	0	Q	#coq-WPsem-Q_3a_17
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₁	#coq-WPsem-H1_3a_16
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H	#coq-WPsem-H_3a_18
ref	0	)	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-WPsem-wp
ref	0	t	#coq-WPsem-t_3a_15
ref	0	Q	#coq-WPsem-Q_3a_17
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	H	#coq-WPsem-H_3a_18
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
ref	0	wp_frame	#coq-WPsem-wp_frame
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	wp_conseq	coq-WPsem-wp_conseq
def	0	t	coq-WPsem-t_3a_19
def	0	Q₁	coq-WPsem-Q1_3a_20
def	0	Q₂	coq-WPsem-Q2_3a_21
ref	0	Q₁	#coq-WPsem-Q1_3a_20
ref	0	===>	#coq-LibSepReference-9351a4f098e275023c32e0091e608189
ref	0	Q₂	#coq-WPsem-Q2_3a_21
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	wp	#coq-WPsem-wp
ref	0	t	#coq-WPsem-t_3a_19
ref	0	Q₁	#coq-WPsem-Q1_3a_20
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-WPsem-wp
ref	0	t	#coq-WPsem-t_3a_19
ref	0	Q₂	#coq-WPsem-Q2_3a_21
ref	0	wp	#coq-WPsem-wp
ref	0	eval_conseq	#coq-LibSepReference-eval_conseq
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
def	0	wp_conseq_trans	coq-WPsem-wp_conseq_trans
def	0	t	coq-WPsem-t_3a_22
def	0	H₁	coq-WPsem-H1_3a_23
def	0	H₂	coq-WPsem-H2_3a_24
def	0	Q₁	coq-WPsem-Q1_3a_25
def	0	Q₂	coq-WPsem-Q2_3a_26
ref	0	H₁	#coq-WPsem-H1_3a_23
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-WPsem-wp
ref	0	t	#coq-WPsem-t_3a_22
ref	0	Q₁	#coq-WPsem-Q1_3a_25
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H₂	#coq-WPsem-H2_3a_24
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₁	#coq-WPsem-H1_3a_23
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q₁	#coq-WPsem-Q1_3a_25
ref	0	===>	#coq-LibSepReference-9351a4f098e275023c32e0091e608189
ref	0	Q₂	#coq-WPsem-Q2_3a_26
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H₂	#coq-WPsem-H2_3a_24
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-WPsem-wp
ref	0	t	#coq-WPsem-t_3a_22
ref	0	Q₂	#coq-WPsem-Q2_3a_26
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
ref	0	wp_conseq	#coq-WPsem-wp_conseq
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	triple_hpure	coq-WPsem-triple_hpure
def	0	t	coq-WPsem-t_3a_27
def	0	P	coq-WPsem-P_3a_28
def	0	H	coq-WPsem-H_3a_29
def	0	Q	coq-WPsem-Q_3a_30
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-WPsem-P_3a_28
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-WPsem-t_3a_27
ref	0	H	#coq-WPsem-H_3a_29
ref	0	Q	#coq-WPsem-Q_3a_30
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-WPsem-t_3a_27
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	P	#coq-WPsem-P_3a_28
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H	#coq-WPsem-H_3a_29
ref	0	Q	#coq-WPsem-Q_3a_30
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
def	0	triple_hpure_with_wp	coq-WPsem-triple_hpure_with_wp
def	0	t	coq-WPsem-t_3a_33
def	0	H	coq-WPsem-H_3a_34
def	0	Q	coq-WPsem-Q_3a_35
def	0	P	coq-WPsem-P_3a_36
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-WPsem-P_3a_36
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-WPsem-H_3a_34
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-WPsem-wp
ref	0	t	#coq-WPsem-t_3a_33
ref	0	Q	#coq-WPsem-Q_3a_35
ref	0	))	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	P	#coq-WPsem-P_3a_36
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H	#coq-WPsem-H_3a_34
ref	0	)	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-WPsem-wp
ref	0	t	#coq-WPsem-t_3a_33
ref	0	Q	#coq-WPsem-Q_3a_35
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
ref	0	himpl_hstar_hpure_l	#coq-LibSepReference-SepSimplArgs_2e_himpl_hstar_hpure_l
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
def	0	triple_ramified_frame	coq-WPsem-triple_ramified_frame
def	0	H₁	coq-WPsem-H1_3a_37
def	0	Q₁	coq-WPsem-Q1_3a_38
def	0	t	coq-WPsem-t_3a_39
def	0	H	coq-WPsem-H_3a_40
def	0	Q	coq-WPsem-Q_3a_41
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-WPsem-t_3a_39
ref	0	H₁	#coq-WPsem-H1_3a_37
ref	0	Q₁	#coq-WPsem-Q1_3a_38
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-WPsem-H_3a_40
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₁	#coq-WPsem-H1_3a_37
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	Q₁	#coq-WPsem-Q1_3a_38
ref	0	\−−∗	#coq-LibSepReference-5609a52f091556b9923d5758aa61f543
ref	0	Q	#coq-WPsem-Q_3a_41
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-WPsem-t_3a_39
ref	0	H	#coq-WPsem-H_3a_40
ref	0	Q	#coq-WPsem-Q_3a_41
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
def	0	wp_ramified	coq-WPsem-wp_ramified
def	0	t	coq-WPsem-t_3a_44
def	0	Q₁	coq-WPsem-Q1_3a_45
def	0	Q₂	coq-WPsem-Q2_3a_46
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	wp	#coq-WPsem-wp
ref	0	t	#coq-WPsem-t_3a_44
ref	0	Q₁	#coq-WPsem-Q1_3a_45
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	Q₁	#coq-WPsem-Q1_3a_45
ref	0	\−−∗	#coq-LibSepReference-5609a52f091556b9923d5758aa61f543
ref	0	Q₂	#coq-WPsem-Q2_3a_46
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	(	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-WPsem-wp
ref	0	t	#coq-WPsem-t_3a_44
ref	0	Q₂	#coq-WPsem-Q2_3a_46
ref	0	)	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp_conseq_frame	#coq-LibSepReference-wp_conseq_frame
ref	0	qwand_cancel	#coq-LibSepReference-SepSimplArgs_2e_qwand_cancel
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
def	0	wp_ramified_trans	coq-WPsem-wp_ramified_trans
def	0	t	coq-WPsem-t_3a_47
def	0	H	coq-WPsem-H_3a_48
def	0	Q₁	coq-WPsem-Q1_3a_49
def	0	Q₂	coq-WPsem-Q2_3a_50
ref	0	H	#coq-WPsem-H_3a_48
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	wp	#coq-WPsem-wp
ref	0	t	#coq-WPsem-t_3a_47
ref	0	Q₁	#coq-WPsem-Q1_3a_49
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	Q₁	#coq-WPsem-Q1_3a_49
ref	0	\−−∗	#coq-LibSepReference-5609a52f091556b9923d5758aa61f543
ref	0	Q₂	#coq-WPsem-Q2_3a_50
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-WPsem-H_3a_48
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	(	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-WPsem-wp
ref	0	t	#coq-WPsem-t_3a_47
ref	0	Q₂	#coq-WPsem-Q2_3a_50
ref	0	)	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp_ramified	#coq-WPsem-wp_ramified
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
def	0	wp_conseq_of_wp_ramified	coq-WPsem-wp_conseq_of_wp_ramified
def	0	t	coq-WPsem-t_3a_51
def	0	Q₁	coq-WPsem-Q1_3a_52
def	0	Q₂	coq-WPsem-Q2_3a_53
ref	0	Q₁	#coq-WPsem-Q1_3a_52
ref	0	===>	#coq-LibSepReference-9351a4f098e275023c32e0091e608189
ref	0	Q₂	#coq-WPsem-Q2_3a_53
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	wp	#coq-WPsem-wp
ref	0	t	#coq-WPsem-t_3a_51
ref	0	Q₁	#coq-WPsem-Q1_3a_52
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-WPsem-wp
ref	0	t	#coq-WPsem-t_3a_51
ref	0	Q₂	#coq-WPsem-Q2_3a_53
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
def	0	wp_frame_of_wp_ramified	coq-WPsem-wp_frame_of_wp_ramified
def	0	t	coq-WPsem-t_3a_54
def	0	H	coq-WPsem-H_3a_55
def	0	Q	coq-WPsem-Q_3a_56
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	wp	#coq-WPsem-wp
ref	0	t	#coq-WPsem-t_3a_54
ref	0	Q	#coq-WPsem-Q_3a_56
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H	#coq-WPsem-H_3a_55
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-WPsem-wp
ref	0	t	#coq-WPsem-t_3a_54
ref	0	Q	#coq-WPsem-Q_3a_56
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	H	#coq-WPsem-H_3a_55
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
def	0	triple_val	coq-WPsem-triple_val
def	0	v	coq-WPsem-v_3a_57
def	0	H	coq-WPsem-H_3a_58
def	0	Q	coq-WPsem-Q_3a_59
ref	0	H	#coq-WPsem-H_3a_58
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	Q	#coq-WPsem-Q_3a_59
ref	0	v	#coq-WPsem-v_3a_57
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	trm_val	#coq-LibSepReference-trm_val
ref	0	v	#coq-WPsem-v_3a_57
ref	0	H	#coq-WPsem-H_3a_58
ref	0	Q	#coq-WPsem-Q_3a_59
"#

/-- Links of the Coq block `(links := 22)`. -/
def b22 : String := r#"
def	0	wp_val	coq-WPsem-wp_val
def	0	v	coq-WPsem-v_3a_62
def	0	Q	coq-WPsem-Q_3a_63
ref	0	Q	#coq-WPsem-Q_3a_63
ref	0	v	#coq-WPsem-v_3a_62
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-WPsem-wp
ref	0	trm_val	#coq-LibSepReference-trm_val
ref	0	v	#coq-WPsem-v_3a_62
ref	0	Q	#coq-WPsem-Q_3a_63
ref	0	wp	#coq-WPsem-wp
ref	0	eval_val	#coq-LibSepReference-eval_val
"#

/-- Links of the Coq block `(links := 23)`. -/
def b23 : String := r#"
def	0	triple_seq	coq-WPsem-triple_seq
def	0	t₁	coq-WPsem-t1_3a_64
def	0	t₂	coq-WPsem-t2_3a_65
def	0	H	coq-WPsem-H_3a_66
def	0	Q	coq-WPsem-Q_3a_67
def	0	H₁	coq-WPsem-H1_3a_68
ref	0	triple	#coq-LibSepReference-triple
ref	0	t₁	#coq-WPsem-t1_3a_64
ref	0	H	#coq-WPsem-H_3a_66
ref	0	H₁	#coq-WPsem-H1_3a_68
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	t₂	#coq-WPsem-t2_3a_65
ref	0	H₁	#coq-WPsem-H1_3a_68
ref	0	Q	#coq-WPsem-Q_3a_67
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	trm_seq	#coq-LibSepReference-trm_seq
ref	0	t₁	#coq-WPsem-t1_3a_64
ref	0	t₂	#coq-WPsem-t2_3a_65
ref	0	H	#coq-WPsem-H_3a_66
ref	0	Q	#coq-WPsem-Q_3a_67
"#

/-- Links of the Coq block `(links := 24)`. -/
def b24 : String := r#"
def	0	wp_seq	coq-WPsem-wp_seq
def	0	t₁	coq-WPsem-t1_3a_71
def	0	t₂	coq-WPsem-t2_3a_72
def	0	Q	coq-WPsem-Q_3a_73
ref	0	wp	#coq-WPsem-wp
ref	0	t₁	#coq-WPsem-t1_3a_71
def	0	v	coq-WPsem-v_3a_74
ref	0	wp	#coq-WPsem-wp
ref	0	t₂	#coq-WPsem-t2_3a_72
ref	0	Q	#coq-WPsem-Q_3a_73
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-WPsem-wp
ref	0	trm_seq	#coq-LibSepReference-trm_seq
ref	0	t₁	#coq-WPsem-t1_3a_71
ref	0	t₂	#coq-WPsem-t2_3a_72
ref	0	Q	#coq-WPsem-Q_3a_73
ref	0	wp	#coq-WPsem-wp
ref	0	eval_seq	#coq-LibSepReference-eval_seq
"#

/-- Links of the Coq block `(links := 25)`. -/
def b25 : String := r#"
def	0	triple_let	coq-WPsem-triple_let
def	0	x	coq-WPsem-x_3a_75
def	0	t₁	coq-WPsem-t1_3a_76
def	0	t₂	coq-WPsem-t2_3a_77
def	0	Q₁	coq-WPsem-Q1_3a_78
def	0	H	coq-WPsem-H_3a_79
def	0	Q	coq-WPsem-Q_3a_80
ref	0	triple	#coq-LibSepReference-triple
ref	0	t₁	#coq-WPsem-t1_3a_76
ref	0	H	#coq-WPsem-H_3a_79
ref	0	Q₁	#coq-WPsem-Q1_3a_78
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	v₁	coq-WPsem-v1_3a_81
ref	0	triple	#coq-LibSepReference-triple
ref	0	subst	#coq-LibSepReference-subst
ref	0	x	#coq-WPsem-x_3a_75
ref	0	v₁	#coq-WPsem-v1_3a_81
ref	0	t₂	#coq-WPsem-t2_3a_77
ref	0	Q₁	#coq-WPsem-Q1_3a_78
ref	0	v₁	#coq-WPsem-v1_3a_81
ref	0	Q	#coq-WPsem-Q_3a_80
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	trm_let	#coq-LibSepReference-trm_let
ref	0	x	#coq-WPsem-x_3a_75
ref	0	t₁	#coq-WPsem-t1_3a_76
ref	0	t₂	#coq-WPsem-t2_3a_77
ref	0	H	#coq-WPsem-H_3a_79
ref	0	Q	#coq-WPsem-Q_3a_80
"#

/-- Links of the Coq block `(links := 26)`. -/
def b26 : String := r#"
def	0	wp_let	coq-WPsem-wp_let
def	0	x	coq-WPsem-x_3a_84
def	0	t₁	coq-WPsem-t1_3a_85
def	0	t₂	coq-WPsem-t2_3a_86
def	0	Q	coq-WPsem-Q_3a_87
ref	0	wp	#coq-WPsem-wp
ref	0	t₁	#coq-WPsem-t1_3a_85
def	0	v₁	coq-WPsem-v1_3a_88
ref	0	wp	#coq-WPsem-wp
ref	0	subst	#coq-LibSepReference-subst
ref	0	x	#coq-WPsem-x_3a_84
ref	0	v₁	#coq-WPsem-v1_3a_88
ref	0	t₂	#coq-WPsem-t2_3a_86
ref	0	Q	#coq-WPsem-Q_3a_87
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-WPsem-wp
ref	0	trm_let	#coq-LibSepReference-trm_let
ref	0	x	#coq-WPsem-x_3a_84
ref	0	t₁	#coq-WPsem-t1_3a_85
ref	0	t₂	#coq-WPsem-t2_3a_86
ref	0	Q	#coq-WPsem-Q_3a_87
ref	0	wp	#coq-WPsem-wp
ref	0	eval_let	#coq-LibSepReference-eval_let
"#

/-- Links of the Coq block `(links := 27)`. -/
def b27 : String := r#"
def	0	triple_fun	coq-WPsem-triple_fun
def	0	x	coq-WPsem-x_3a_89
def	0	t₁	coq-WPsem-t1_3a_90
def	0	H	coq-WPsem-H_3a_91
def	0	Q	coq-WPsem-Q_3a_92
ref	0	H	#coq-WPsem-H_3a_91
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	Q	#coq-WPsem-Q_3a_92
ref	0	val_fun	#coq-LibSepReference-val_fun
ref	0	x	#coq-WPsem-x_3a_89
ref	0	t₁	#coq-WPsem-t1_3a_90
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	trm_fun	#coq-LibSepReference-trm_fun
ref	0	x	#coq-WPsem-x_3a_89
ref	0	t₁	#coq-WPsem-t1_3a_90
ref	0	H	#coq-WPsem-H_3a_91
ref	0	Q	#coq-WPsem-Q_3a_92
"#

/-- Links of the Coq block `(links := 28)`. -/
def b28 : String := r#"
def	0	wp_fun	coq-WPsem-wp_fun
def	0	x	coq-WPsem-x_3a_95
def	0	t	coq-WPsem-t_3a_96
def	0	Q	coq-WPsem-Q_3a_97
ref	0	Q	#coq-WPsem-Q_3a_97
ref	0	val_fun	#coq-LibSepReference-val_fun
ref	0	x	#coq-WPsem-x_3a_95
ref	0	t	#coq-WPsem-t_3a_96
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-WPsem-wp
ref	0	trm_fun	#coq-LibSepReference-trm_fun
ref	0	x	#coq-WPsem-x_3a_95
ref	0	t	#coq-WPsem-t_3a_96
ref	0	Q	#coq-WPsem-Q_3a_97
ref	0	wp	#coq-WPsem-wp
ref	0	eval_fun	#coq-LibSepReference-eval_fun
"#

/-- Links of the Coq block `(links := 29)`. -/
def b29 : String := r#"
def	0	wp_fix	coq-WPsem-wp_fix
def	0	f	coq-WPsem-f_3a_98
def	0	x	coq-WPsem-x_3a_99
def	0	t	coq-WPsem-t_3a_100
def	0	Q	coq-WPsem-Q_3a_101
ref	0	Q	#coq-WPsem-Q_3a_101
ref	0	val_fix	#coq-LibSepReference-val_fix
ref	0	f	#coq-WPsem-f_3a_98
ref	0	x	#coq-WPsem-x_3a_99
ref	0	t	#coq-WPsem-t_3a_100
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-WPsem-wp
ref	0	trm_fix	#coq-LibSepReference-trm_fix
ref	0	f	#coq-WPsem-f_3a_98
ref	0	x	#coq-WPsem-x_3a_99
ref	0	t	#coq-WPsem-t_3a_100
ref	0	Q	#coq-WPsem-Q_3a_101
ref	0	wp	#coq-WPsem-wp
ref	0	eval_fix	#coq-LibSepReference-eval_fix
"#

/-- Links of the Coq block `(links := 30)`. -/
def b30 : String := r#"
def	0	triple_if	coq-WPsem-triple_if
def	0	b	coq-WPsem-b_3a_102
def	0	t₁	coq-WPsem-t1_3a_103
def	0	t₂	coq-WPsem-t2_3a_104
def	0	H	coq-WPsem-H_3a_105
def	0	Q	coq-WPsem-Q_3a_106
ref	0	triple	#coq-LibSepReference-triple
ref	0	b	#coq-WPsem-b_3a_102
ref	0	t₁	#coq-WPsem-t1_3a_103
ref	0	t₂	#coq-WPsem-t2_3a_104
ref	0	H	#coq-WPsem-H_3a_105
ref	0	Q	#coq-WPsem-Q_3a_106
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	trm_if	#coq-LibSepReference-trm_if
ref	0	val_bool	#coq-LibSepReference-val_bool
ref	0	b	#coq-WPsem-b_3a_102
ref	0	t₁	#coq-WPsem-t1_3a_103
ref	0	t₂	#coq-WPsem-t2_3a_104
ref	0	H	#coq-WPsem-H_3a_105
ref	0	Q	#coq-WPsem-Q_3a_106
"#

/-- Links of the Coq block `(links := 31)`. -/
def b31 : String := r#"
def	0	wp_if	coq-WPsem-wp_if
def	0	b	coq-WPsem-b_3a_109
def	0	t₁	coq-WPsem-t1_3a_110
def	0	t₂	coq-WPsem-t2_3a_111
def	0	Q	coq-WPsem-Q_3a_112
ref	0	wp	#coq-WPsem-wp
ref	0	b	#coq-WPsem-b_3a_109
ref	0	t₁	#coq-WPsem-t1_3a_110
ref	0	t₂	#coq-WPsem-t2_3a_111
ref	0	Q	#coq-WPsem-Q_3a_112
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-WPsem-wp
ref	0	trm_if	#coq-LibSepReference-trm_if
ref	0	val_bool	#coq-LibSepReference-val_bool
ref	0	b	#coq-WPsem-b_3a_109
ref	0	t₁	#coq-WPsem-t1_3a_110
ref	0	t₂	#coq-WPsem-t2_3a_111
ref	0	Q	#coq-WPsem-Q_3a_112
ref	0	wp	#coq-WPsem-wp
ref	0	eval_if	#coq-LibSepReference-eval_if
"#

/-- Links of the Coq block `(links := 32)`. -/
def b32 : String := r#"
def	0	wp_if'	coq-WPsem-wp_if_27_
def	0	b	coq-WPsem-b_3a_113
def	0	t₁	coq-WPsem-t1_3a_114
def	0	t₂	coq-WPsem-t2_3a_115
def	0	Q	coq-WPsem-Q_3a_116
ref	0	(	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	b	#coq-WPsem-b_3a_113
ref	0	wp	#coq-WPsem-wp
ref	0	t₁	#coq-WPsem-t1_3a_114
ref	0	Q	#coq-WPsem-Q_3a_116
ref	0	wp	#coq-WPsem-wp
ref	0	t₂	#coq-WPsem-t2_3a_115
ref	0	Q	#coq-WPsem-Q_3a_116
ref	1	)	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-WPsem-wp
ref	0	trm_if	#coq-LibSepReference-trm_if
ref	0	b	#coq-WPsem-b_3a_113
ref	0	t₁	#coq-WPsem-t1_3a_114
ref	0	t₂	#coq-WPsem-t2_3a_115
ref	0	Q	#coq-WPsem-Q_3a_116
"#

/-- Links of the Coq block `(links := 33)`. -/
def b33 : String := r#"
def	0	triple_app_fun	coq-WPsem-triple_app_fun
def	0	x	coq-WPsem-x_3a_117
def	0	v₁	coq-WPsem-v1_3a_118
def	0	v₂	coq-WPsem-v2_3a_119
def	0	t₁	coq-WPsem-t1_3a_120
def	0	H	coq-WPsem-H_3a_121
def	0	Q	coq-WPsem-Q_3a_122
ref	0	v₁	#coq-WPsem-v1_3a_118
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_fun	#coq-LibSepReference-val_fun
ref	0	x	#coq-WPsem-x_3a_117
ref	0	t₁	#coq-WPsem-t1_3a_120
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	subst	#coq-LibSepReference-subst
ref	0	x	#coq-WPsem-x_3a_117
ref	0	v₂	#coq-WPsem-v2_3a_119
ref	0	t₁	#coq-WPsem-t1_3a_120
ref	0	H	#coq-WPsem-H_3a_121
ref	0	Q	#coq-WPsem-Q_3a_122
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	v₁	#coq-WPsem-v1_3a_118
ref	0	v₂	#coq-WPsem-v2_3a_119
ref	0	H	#coq-WPsem-H_3a_121
ref	0	Q	#coq-WPsem-Q_3a_122
"#

/-- Links of the Coq block `(links := 34)`. -/
def b34 : String := r#"
def	0	wp_app_fun	coq-WPsem-wp_app_fun
def	0	x	coq-WPsem-x_3a_125
def	0	v₁	coq-WPsem-v1_3a_126
def	0	v₂	coq-WPsem-v2_3a_127
def	0	t₁	coq-WPsem-t1_3a_128
def	0	Q	coq-WPsem-Q_3a_129
ref	0	v₁	#coq-WPsem-v1_3a_126
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_fun	#coq-LibSepReference-val_fun
ref	0	x	#coq-WPsem-x_3a_125
ref	0	t₁	#coq-WPsem-t1_3a_128
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	wp	#coq-WPsem-wp
ref	0	subst	#coq-LibSepReference-subst
ref	0	x	#coq-WPsem-x_3a_125
ref	0	v₂	#coq-WPsem-v2_3a_127
ref	0	t₁	#coq-WPsem-t1_3a_128
ref	0	Q	#coq-WPsem-Q_3a_129
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-WPsem-wp
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	v₁	#coq-WPsem-v1_3a_126
ref	0	v₂	#coq-WPsem-v2_3a_127
ref	0	Q	#coq-WPsem-Q_3a_129
ref	0	wp	#coq-WPsem-wp
ref	0	eval_app_fun	#coq-LibSepReference-eval_app_fun
"#

/-- Links of the Coq block `(links := 35)`. -/
def b35 : String := r#"
def	0	wp_app_fix	coq-WPsem-wp_app_fix
def	0	f	coq-WPsem-f_3a_130
def	0	x	coq-WPsem-x_3a_131
def	0	v₁	coq-WPsem-v1_3a_132
def	0	v₂	coq-WPsem-v2_3a_133
def	0	t₁	coq-WPsem-t1_3a_134
def	0	Q	coq-WPsem-Q_3a_135
ref	0	v₁	#coq-WPsem-v1_3a_132
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_fix	#coq-LibSepReference-val_fix
ref	0	f	#coq-WPsem-f_3a_130
ref	0	x	#coq-WPsem-x_3a_131
ref	0	t₁	#coq-WPsem-t1_3a_134
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	wp	#coq-WPsem-wp
ref	0	subst	#coq-LibSepReference-subst
ref	0	x	#coq-WPsem-x_3a_131
ref	0	v₂	#coq-WPsem-v2_3a_133
ref	0	subst	#coq-LibSepReference-subst
ref	0	f	#coq-WPsem-f_3a_130
ref	0	v₁	#coq-WPsem-v1_3a_132
ref	0	t₁	#coq-WPsem-t1_3a_134
ref	0	Q	#coq-WPsem-Q_3a_135
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-WPsem-wp
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	v₁	#coq-WPsem-v1_3a_132
ref	0	v₂	#coq-WPsem-v2_3a_133
ref	0	Q	#coq-WPsem-Q_3a_135
ref	0	wp	#coq-WPsem-wp
ref	0	eval_app_fix	#coq-LibSepReference-eval_app_fix
"#

/-- Links of the Coq block `(links := 36)`. -/
def b36 : String := r#"
def	0	triple_conseq_frame	coq-WPsem-triple_conseq_frame
def	0	H₂	coq-WPsem-H2_3a_136
def	0	H₁	coq-WPsem-H1_3a_137
def	0	Q₁	coq-WPsem-Q1_3a_138
def	0	t	coq-WPsem-t_3a_139
def	0	H	coq-WPsem-H_3a_140
def	0	Q	coq-WPsem-Q_3a_141
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-WPsem-t_3a_139
ref	0	H₁	#coq-WPsem-H1_3a_137
ref	0	Q₁	#coq-WPsem-Q1_3a_138
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-WPsem-H_3a_140
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₁	#coq-WPsem-H1_3a_137
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₂	#coq-WPsem-H2_3a_136
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q₁	#coq-WPsem-Q1_3a_138
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	H₂	#coq-WPsem-H2_3a_136
ref	0	===>	#coq-LibSepReference-9351a4f098e275023c32e0091e608189
ref	0	Q	#coq-WPsem-Q_3a_141
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-WPsem-t_3a_139
ref	0	H	#coq-WPsem-H_3a_140
ref	0	Q	#coq-WPsem-Q_3a_141
"#

/-- Links of the Coq block `(links := 37)`. -/
def b37 : String := r#"
def	0	wp_conseq_frame_trans	coq-WPsem-wp_conseq_frame_trans
def	0	t	coq-WPsem-t_3a_144
def	0	H	coq-WPsem-H_3a_145
def	0	H₁	coq-WPsem-H1_3a_146
def	0	H₂	coq-WPsem-H2_3a_147
def	0	Q₁	coq-WPsem-Q1_3a_148
def	0	Q	coq-WPsem-Q_3a_149
ref	0	H₁	#coq-WPsem-H1_3a_146
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-WPsem-wp
ref	0	t	#coq-WPsem-t_3a_144
ref	0	Q₁	#coq-WPsem-Q1_3a_148
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-WPsem-H_3a_145
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₁	#coq-WPsem-H1_3a_146
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₂	#coq-WPsem-H2_3a_147
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q₁	#coq-WPsem-Q1_3a_148
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	H₂	#coq-WPsem-H2_3a_147
ref	0	===>	#coq-LibSepReference-9351a4f098e275023c32e0091e608189
ref	0	Q	#coq-WPsem-Q_3a_149
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-WPsem-H_3a_145
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-WPsem-wp
ref	0	t	#coq-WPsem-t_3a_144
ref	0	Q	#coq-WPsem-Q_3a_149
"#

/-- Links of the Coq block `(links := 38)`. -/
def b38 : String := r#"
def	0	wp_conseq_frame	coq-WPsem-wp_conseq_frame
def	0	t	coq-WPsem-t_3a_150
def	0	H	coq-WPsem-H_3a_151
def	0	Q₁	coq-WPsem-Q1_3a_152
def	0	Q₂	coq-WPsem-Q2_3a_153
ref	0	Q₁	#coq-WPsem-Q1_3a_152
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	H	#coq-WPsem-H_3a_151
ref	0	===>	#coq-LibSepReference-9351a4f098e275023c32e0091e608189
ref	0	Q₂	#coq-WPsem-Q2_3a_153
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	wp	#coq-WPsem-wp
ref	0	t	#coq-WPsem-t_3a_150
ref	0	Q₁	#coq-WPsem-Q1_3a_152
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H	#coq-WPsem-H_3a_151
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	(	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-WPsem-wp
ref	0	t	#coq-WPsem-t_3a_150
ref	0	Q₂	#coq-WPsem-Q2_3a_153
ref	0	)	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
"#

/-- Links of the Coq block `(links := 39)`. -/
def b39 : String := r#"
def	0	WpFromTriple	coq-WPsem-WpFromTriple
"#

/-- Links of the Coq block `(links := 40)`. -/
def b40 : String := r#"
def	0	wp_1	coq-WPsem-WpFromTriple_2e_wp_1
def	0	t	coq-WPsem-t_3a_154
ref	0	trm	#coq-LibSepReference-trm
def	0	Q	coq-WPsem-Q_3a_155
ref	0	val	#coq-LibSepReference-val
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	(	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	H	coq-WPsem-H_3a_156
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	),	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	H	#coq-WPsem-H_3a_156
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-WPsem-t_3a_154
ref	0	H	#coq-WPsem-H_3a_156
ref	0	Q	#coq-WPsem-Q_3a_155
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
"#

/-- Links of the Coq block `(links := 41)`. -/
def b41 : String := r#"
def	0	wp_equiv_1	coq-WPsem-WpFromTriple_2e_wp_equiv_1
def	0	t	coq-WPsem-t_3a_157
def	0	H	coq-WPsem-H_3a_158
def	0	Q	coq-WPsem-Q_3a_159
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	H	#coq-WPsem-H_3a_158
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp_1	#coq-WPsem-WpFromTriple_2e_wp_1
ref	0	t	#coq-WPsem-t_3a_157
ref	0	Q	#coq-WPsem-Q_3a_159
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-WPsem-t_3a_157
ref	0	H	#coq-WPsem-H_3a_158
ref	0	Q	#coq-WPsem-Q_3a_159
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
"#

/-- Links of the Coq block `(links := 42)`. -/
def b42 : String := r#"
ref	0	WpFromTriple	#coq-WPsem-WpFromTriple
"#

/-- Links of the Coq block `(links := 43)`. -/
def b43 : String := r#"
def	0	WpFromTriple2	coq-WPsem-WpFromTriple2
"#

/-- Links of the Coq block `(links := 44)`. -/
def b44 : String := r#"
def	0	wp_2	coq-WPsem-WpFromTriple2_2e_wp_2
def	0	t	coq-WPsem-t_3a_160
ref	0	trm	#coq-LibSepReference-trm
def	0	Q	coq-WPsem-Q_3a_161
ref	0	val	#coq-LibSepReference-val
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
def	0	h	coq-WPsem-h_3a_162
ref	0	heap	#coq-LibSepReference-heap
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-WPsem-t_3a_160
def	0	h'	coq-WPsem-h_27__3a_163
ref	0	h'	#coq-WPsem-h_27__3a_163
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	h	#coq-WPsem-h_3a_162
ref	0	Q	#coq-WPsem-Q_3a_161
"#

/-- Links of the Coq block `(links := 45)`. -/
def b45 : String := r#"
def	0	wp_equiv_2	coq-WPsem-WpFromTriple2_2e_wp_equiv_2
def	0	t	coq-WPsem-t_3a_164
def	0	H	coq-WPsem-H_3a_165
def	0	Q	coq-WPsem-Q_3a_166
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	H	#coq-WPsem-H_3a_165
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp_2	#coq-WPsem-WpFromTriple2_2e_wp_2
ref	0	t	#coq-WPsem-t_3a_164
ref	0	Q	#coq-WPsem-Q_3a_166
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-WPsem-t_3a_164
ref	0	H	#coq-WPsem-H_3a_165
ref	0	Q	#coq-WPsem-Q_3a_166
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
"#

/-- Links of the Coq block `(links := 46)`. -/
def b46 : String := r#"
ref	0	WpFromTriple2	#coq-WPsem-WpFromTriple2
"#

/-- Links of the Coq block `(links := 47)`. -/
def b47 : String := r#"
def	0	wp_unique	coq-WPsem-wp_unique
def	0	wp₁	coq-WPsem-wp1_3a_167
def	0	wp₂	coq-WPsem-wp2_3a_168
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	t	coq-WPsem-t_3a_169
def	0	H	coq-WPsem-H_3a_170
def	0	Q	coq-WPsem-Q_3a_171
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-WPsem-t_3a_169
ref	0	H	#coq-WPsem-H_3a_170
ref	0	Q	#coq-WPsem-Q_3a_171
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	H	#coq-WPsem-H_3a_170
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp₁	#coq-WPsem-wp1_3a_167
ref	0	t	#coq-WPsem-t_3a_169
ref	0	Q	#coq-WPsem-Q_3a_171
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	t	coq-WPsem-t_3a_172
def	0	H	coq-WPsem-H_3a_173
def	0	Q	coq-WPsem-Q_3a_174
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-WPsem-t_3a_172
ref	0	H	#coq-WPsem-H_3a_173
ref	0	Q	#coq-WPsem-Q_3a_174
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	H	#coq-WPsem-H_3a_173
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp₂	#coq-WPsem-wp2_3a_168
ref	0	t	#coq-WPsem-t_3a_172
ref	0	Q	#coq-WPsem-Q_3a_174
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	wp₁	#coq-WPsem-wp1_3a_167
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	wp₂	#coq-WPsem-wp2_3a_168
ref	0	himpl_antisym	#coq-LibSepReference-SepSimplArgs_2e_himpl_antisym
"#

/-- Links of the Coq block `(links := 48)`. -/
def b48 : String := r#"
def	0	wp_equiv_iff_wp_pre_and_wp_weakest	coq-WPsem-wp_equiv_iff_wp_pre_and_wp_weakest
def	0	wp'	coq-WPsem-wp_27__3a_175
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
def	0	t	coq-WPsem-t_3a_176
def	0	Q	coq-WPsem-Q_3a_177
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-WPsem-t_3a_176
ref	0	wp'	#coq-WPsem-wp_27__3a_175
ref	0	t	#coq-WPsem-t_3a_176
ref	0	Q	#coq-WPsem-Q_3a_177
ref	0	Q	#coq-WPsem-Q_3a_177
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
def	0	t	coq-WPsem-t_3a_178
def	0	H	coq-WPsem-H_3a_179
def	0	Q	coq-WPsem-Q_3a_180
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-WPsem-t_3a_178
ref	0	H	#coq-WPsem-H_3a_179
ref	0	Q	#coq-WPsem-Q_3a_180
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-WPsem-H_3a_179
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp'	#coq-WPsem-wp_27__3a_175
ref	0	t	#coq-WPsem-t_3a_178
ref	0	Q	#coq-WPsem-Q_3a_180
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
def	0	t	coq-WPsem-t_3a_181
def	0	H	coq-WPsem-H_3a_182
def	0	Q	coq-WPsem-Q_3a_183
ref	0	H	#coq-WPsem-H_3a_182
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp'	#coq-WPsem-wp_27__3a_175
ref	0	t	#coq-WPsem-t_3a_181
ref	0	Q	#coq-WPsem-Q_3a_183
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-WPsem-t_3a_181
ref	0	H	#coq-WPsem-H_3a_182
ref	0	Q	#coq-WPsem-Q_3a_183
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
"#

/-- Links of the Coq block `(links := 49)`. -/
def b49 : String := r#"
def	0	TexanTriples	coq-WPsem-TexanTriples
"#

/-- Links of the Coq block `(links := 50)`. -/
def b50 : String := r#"
def	0	triple_ref	coq-WPsem-TexanTriples_2e_triple_ref
def	0	v	coq-WPsem-v_3a_184
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_ref	#coq-LibSepReference-val_ref
ref	0	v	#coq-WPsem-v_3a_184
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
ref	0	funloc	#coq-LibSepReference-d1e35cef49ddf53b46b670034b3362a0
def	0	p	coq-WPsem-p_3a_185
ref	0	⇒	#coq-LibSepReference-d1e35cef49ddf53b46b670034b3362a0
ref	0	p	#coq-WPsem-p_3a_185
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	v	#coq-WPsem-v_3a_184
"#

/-- Links of the Coq block `(links := 51)`. -/
def b51 : String := r#"
def	0	wp_ref	coq-WPsem-TexanTriples_2e_wp_ref
def	0	Q	coq-WPsem-Q_3a_190
def	0	v	coq-WPsem-v_3a_191
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
ref	0	∀	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
def	0	p	coq-WPsem-p_3a_192
ref	0	,	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
ref	0	p	#coq-WPsem-p_3a_192
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	v	#coq-WPsem-v_3a_191
ref	0	\−∗	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	Q	#coq-WPsem-Q_3a_190
ref	0	val_loc	#coq-LibSepReference-val_loc
ref	0	p	#coq-WPsem-p_3a_192
ref	1	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-WPsem-wp
ref	0	val_ref	#coq-LibSepReference-val_ref
ref	0	v	#coq-WPsem-v_3a_191
ref	0	Q	#coq-WPsem-Q_3a_190
"#

/-- Links of the Coq block `(links := 52)`. -/
def b52 : String := r#"
def	0	wp_ref_0	coq-WPsem-TexanTriples_2e_wp_ref_0
def	0	v	coq-WPsem-v_3a_195
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-WPsem-wp
ref	0	val_ref	#coq-LibSepReference-val_ref
ref	0	v	#coq-WPsem-v_3a_195
ref	0	funloc	#coq-LibSepReference-d1e35cef49ddf53b46b670034b3362a0
def	0	p	coq-WPsem-p_3a_196
ref	0	⇒	#coq-LibSepReference-d1e35cef49ddf53b46b670034b3362a0
ref	0	p	#coq-WPsem-p_3a_196
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	v	#coq-WPsem-v_3a_195
ref	0	wp_equiv	#coq-WPsem-wp_equiv
ref	0	triple_ref	#coq-WPsem-TexanTriples_2e_triple_ref
"#

/-- Links of the Coq block `(links := 53)`. -/
def b53 : String := r#"
def	0	wp_ref_1	coq-WPsem-TexanTriples_2e_wp_ref_1
def	0	Q	coq-WPsem-Q_3a_199
def	0	v	coq-WPsem-v_3a_200
ref	0	(	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	(	#coq-LibSepReference-5609a52f091556b9923d5758aa61f543
ref	0	funloc	#coq-LibSepReference-d1e35cef49ddf53b46b670034b3362a0
def	0	p	coq-WPsem-p_3a_201
ref	0	⇒	#coq-LibSepReference-d1e35cef49ddf53b46b670034b3362a0
ref	0	p	#coq-WPsem-p_3a_201
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	v	#coq-WPsem-v_3a_200
ref	0	)	#coq-LibSepReference-5609a52f091556b9923d5758aa61f543
ref	0	\−−∗	#coq-LibSepReference-5609a52f091556b9923d5758aa61f543
ref	0	Q	#coq-WPsem-Q_3a_199
ref	0	)	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-WPsem-wp
ref	0	val_ref	#coq-LibSepReference-val_ref
ref	0	v	#coq-WPsem-v_3a_200
ref	0	Q	#coq-WPsem-Q_3a_199
ref	0	wp_ref_0	#coq-WPsem-TexanTriples_2e_wp_ref_0
ref	0	wp_ramified	#coq-WPsem-wp_ramified
"#

/-- Links of the Coq block `(links := 54)`. -/
def b54 : String := r#"
def	0	wp_ref_2	coq-WPsem-TexanTriples_2e_wp_ref_2
def	0	Q	coq-WPsem-Q_3a_204
def	0	v	coq-WPsem-v_3a_205
ref	0	(	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	\	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
ref	0	∀	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
def	0	r	coq-WPsem-r_3a_206
ref	0	,	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
ref	0	(	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	p	coq-WPsem-p_3a_207
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-WPsem-r_3a_206
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_loc	#coq-LibSepReference-val_loc
ref	0	p	#coq-WPsem-p_3a_207
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-WPsem-p_3a_207
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	v	#coq-WPsem-v_3a_205
ref	0	)	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	\−∗	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	Q	#coq-WPsem-Q_3a_204
ref	0	r	#coq-WPsem-r_3a_206
ref	0	)	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-WPsem-wp
ref	0	val_ref	#coq-LibSepReference-val_ref
ref	0	v	#coq-WPsem-v_3a_205
ref	0	Q	#coq-WPsem-Q_3a_204
ref	0	himpl_trans	#coq-LibSepReference-SepSimplArgs_2e_himpl_trans
ref	0	wp_ref_1	#coq-WPsem-TexanTriples_2e_wp_ref_1
"#

/-- Links of the Coq block `(links := 55)`. -/
def b55 : String := r#"
def	0	wp_ref_3	coq-WPsem-TexanTriples_2e_wp_ref_3
def	0	Q	coq-WPsem-Q_3a_208
def	0	v	coq-WPsem-v_3a_209
ref	0	(	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	\	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
ref	0	∀	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
def	0	p	coq-WPsem-p_3a_210
ref	0	,	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
ref	0	(	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	p	#coq-WPsem-p_3a_210
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	v	#coq-WPsem-v_3a_209
ref	0	)	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	\−∗	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	Q	#coq-WPsem-Q_3a_208
ref	0	val_loc	#coq-LibSepReference-val_loc
ref	0	p	#coq-WPsem-p_3a_210
ref	1	)	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-WPsem-wp
ref	0	val_ref	#coq-LibSepReference-val_ref
ref	0	v	#coq-WPsem-v_3a_209
ref	0	Q	#coq-WPsem-Q_3a_208
ref	0	himpl_trans_r	#coq-LibSepReference-SepSimplArgs_2e_himpl_trans_r
ref	0	wp_ref_2	#coq-WPsem-TexanTriples_2e_wp_ref_2
ref	0	hforall_specialize	#coq-LibSepReference-SepSimplArgs_2e_hforall_specialize
"#

/-- Links of the Coq block `(links := 56)`. -/
def b56 : String := r#"
def	0	texan_triple_equiv	coq-WPsem-TexanTriples_2e_texan_triple_equiv
def	0	t	coq-WPsem-t_3a_211
def	0	H	coq-WPsem-H_3a_212
def	0	A	coq-WPsem-A_3a_213
def	0	Hof	coq-WPsem-Hof_3a_214
ref	0	val	#coq-LibSepReference-val
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	A	#coq-WPsem-A_3a_213
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
def	0	vof	coq-WPsem-vof_3a_215
ref	0	A	#coq-WPsem-A_3a_213
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	val	#coq-LibSepReference-val
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-WPsem-t_3a_211
ref	0	H	#coq-WPsem-H_3a_212
def	0	r	coq-WPsem-r_3a_216
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	x	coq-WPsem-x_3a_217
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-WPsem-r_3a_216
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	vof	#coq-WPsem-vof_3a_215
ref	0	x	#coq-WPsem-x_3a_217
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	Hof	#coq-WPsem-Hof_3a_214
ref	0	r	#coq-WPsem-r_3a_216
ref	0	x	#coq-WPsem-x_3a_217
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
def	0	Q	coq-WPsem-Q_3a_218
ref	0	H	#coq-WPsem-H_3a_212
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
ref	0	∀	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
def	0	x	coq-WPsem-x_3a_219
ref	0	,	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
ref	0	Hof	#coq-WPsem-Hof_3a_214
ref	0	vof	#coq-WPsem-vof_3a_215
ref	0	x	#coq-WPsem-x_3a_219
ref	0	x	#coq-WPsem-x_3a_219
ref	0	\−∗	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	Q	#coq-WPsem-Q_3a_218
ref	0	vof	#coq-WPsem-vof_3a_215
ref	0	x	#coq-WPsem-x_3a_219
ref	1	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-WPsem-wp
ref	0	t	#coq-WPsem-t_3a_211
ref	0	Q	#coq-WPsem-Q_3a_218
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	wp_equiv	#coq-WPsem-wp_equiv
ref	0	wp_ramified_trans	#coq-WPsem-wp_ramified_trans
ref	0	hforall_specialize	#coq-LibSepReference-SepSimplArgs_2e_hforall_specialize
ref	0	himpl_trans_r	#coq-LibSepReference-SepSimplArgs_2e_himpl_trans_r
"#

/-- Links of the Coq block `(links := 57)`. -/
def b57 : String := r#"
def	0	WpSpecRef	coq-WPsem-TexanTriples_2e_WpSpecRef
"#

/-- Links of the Coq block `(links := 58)`. -/
def b58 : String := r#"
def	0	wp_get	coq-WPsem-TexanTriples_2e_wp_get
def	0	v	coq-WPsem-v_3a_220
def	0	p	coq-WPsem-p_3a_221
def	0	Q	coq-WPsem-Q_3a_222
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-WPsem-p_3a_221
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	v	#coq-WPsem-v_3a_220
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-WPsem-p_3a_221
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	v	#coq-WPsem-v_3a_220
ref	0	\−∗	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	Q	#coq-WPsem-Q_3a_222
ref	0	v	#coq-WPsem-v_3a_220
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-WPsem-wp
ref	0	val_get	#coq-LibSepReference-val_get
ref	0	p	#coq-WPsem-p_3a_221
ref	0	Q	#coq-WPsem-Q_3a_222
ref	0	wp_equiv	#coq-WPsem-wp_equiv
ref	0	triple_conseq_frame	#coq-WPsem-triple_conseq_frame
ref	0	triple_get	#coq-Rules-triple_get
ref	0	himpl_refl	#coq-LibSepReference-SepSimplArgs_2e_himpl_refl
def	0	wp_set	coq-WPsem-TexanTriples_2e_wp_set
def	0	v	coq-WPsem-v_3a_223
def	0	w	coq-WPsem-w_3a_224
def	0	p	coq-WPsem-p_3a_225
def	0	Q	coq-WPsem-Q_3a_226
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-WPsem-p_3a_225
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	v	#coq-WPsem-v_3a_223
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
ref	0	∀	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
def	0	r	coq-WPsem-r_3a_227
ref	0	,	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
ref	0	p	#coq-WPsem-p_3a_225
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	w	#coq-WPsem-w_3a_224
ref	0	\−∗	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	Q	#coq-WPsem-Q_3a_226
ref	0	r	#coq-WPsem-r_3a_227
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-WPsem-wp
ref	0	val_set	#coq-LibSepReference-val_set
ref	0	p	#coq-WPsem-p_3a_225
ref	0	w	#coq-WPsem-w_3a_224
ref	0	Q	#coq-WPsem-Q_3a_226
ref	0	wp_equiv	#coq-WPsem-wp_equiv
ref	0	triple_conseq_frame	#coq-WPsem-triple_conseq_frame
ref	0	triple_set	#coq-Rules-triple_set
ref	0	himpl_refl	#coq-LibSepReference-SepSimplArgs_2e_himpl_refl
ref	0	hforall_specialize	#coq-LibSepReference-SepSimplArgs_2e_hforall_specialize
def	0	wp_free	coq-WPsem-TexanTriples_2e_wp_free
def	0	v	coq-WPsem-v_3a_228
def	0	p	coq-WPsem-p_3a_229
def	0	Q	coq-WPsem-Q_3a_230
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-WPsem-p_3a_229
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	v	#coq-WPsem-v_3a_228
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
ref	0	∀	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
def	0	r	coq-WPsem-r_3a_231
ref	0	,	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
ref	0	Q	#coq-WPsem-Q_3a_230
ref	0	r	#coq-WPsem-r_3a_231
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-WPsem-wp
ref	0	val_free	#coq-LibSepReference-val_free
ref	0	p	#coq-WPsem-p_3a_229
ref	0	Q	#coq-WPsem-Q_3a_230
ref	0	wp_equiv	#coq-WPsem-wp_equiv
ref	0	triple_conseq_frame	#coq-WPsem-triple_conseq_frame
ref	0	triple_free	#coq-Rules-triple_free
ref	0	himpl_refl	#coq-LibSepReference-SepSimplArgs_2e_himpl_refl
ref	0	hforall_specialize	#coq-LibSepReference-SepSimplArgs_2e_hforall_specialize
"#

/-- Links of the Coq block `(links := 59)`. -/
def b59 : String := r#"
def	0	triple_set'	coq-WPsem-TexanTriples_2e_WpSpecRef_2e_triple_set_27_
def	0	w	coq-WPsem-w_3a_232
def	0	p	coq-WPsem-p_3a_233
def	0	v	coq-WPsem-v_3a_234
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_set	#coq-LibSepReference-val_set
ref	0	p	#coq-WPsem-p_3a_233
ref	0	w	#coq-WPsem-w_3a_232
ref	0	p	#coq-WPsem-p_3a_233
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	v	#coq-WPsem-v_3a_234
def	0	r	coq-WPsem-r_3a_235
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-WPsem-r_3a_235
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_unit	#coq-LibSepReference-val_unit
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-WPsem-p_3a_233
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	w	#coq-WPsem-w_3a_232
def	0	wp_set'	coq-WPsem-TexanTriples_2e_wp_set_27_
def	0	v	coq-WPsem-v_3a_238
def	0	w	coq-WPsem-w_3a_239
def	0	p	coq-WPsem-p_3a_240
def	0	Q	coq-WPsem-Q_3a_241
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-WPsem-p_3a_240
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	v	#coq-WPsem-v_3a_238
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-WPsem-p_3a_240
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	w	#coq-WPsem-w_3a_239
ref	0	\−∗	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	Q	#coq-WPsem-Q_3a_241
ref	0	val_unit	#coq-LibSepReference-val_unit
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-WPsem-wp
ref	0	val_set	#coq-LibSepReference-val_set
ref	0	p	#coq-WPsem-p_3a_240
ref	0	w	#coq-WPsem-w_3a_239
ref	0	Q	#coq-WPsem-Q_3a_241
ref	0	wp_equiv	#coq-WPsem-wp_equiv
ref	0	triple_conseq_frame	#coq-WPsem-triple_conseq_frame
ref	0	triple_set'	@WPsem
ref	0	himpl_refl	#coq-LibSepReference-SepSimplArgs_2e_himpl_refl
def	0	triple_free'	coq-WPsem-TexanTriples_2e_WpSpecRef_2e_triple_free_27_
def	0	p	coq-WPsem-p_3a_242
def	0	v	coq-WPsem-v_3a_243
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_free	#coq-LibSepReference-val_free
ref	0	p	#coq-WPsem-p_3a_242
ref	0	p	#coq-WPsem-p_3a_242
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	v	#coq-WPsem-v_3a_243
def	0	r	coq-WPsem-r_3a_244
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-WPsem-r_3a_244
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_unit	#coq-LibSepReference-val_unit
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
def	0	wp_free'	coq-WPsem-TexanTriples_2e_wp_free_27_
def	0	v	coq-WPsem-v_3a_247
def	0	w	coq-WPsem-w_3a_248
def	0	p	coq-WPsem-p_3a_249
def	0	Q	coq-WPsem-Q_3a_250
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-WPsem-p_3a_249
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	v	#coq-WPsem-v_3a_247
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	Q	#coq-WPsem-Q_3a_250
ref	0	val_unit	#coq-LibSepReference-val_unit
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-WPsem-wp
ref	0	val_free	#coq-LibSepReference-val_free
ref	0	p	#coq-WPsem-p_3a_249
ref	0	Q	#coq-WPsem-Q_3a_250
ref	0	wp_equiv	#coq-WPsem-wp_equiv
ref	0	triple_conseq_frame	#coq-WPsem-triple_conseq_frame
ref	0	triple_free'	@WPsem
ref	0	himpl_refl	#coq-LibSepReference-SepSimplArgs_2e_himpl_refl
ref	0	WpSpecRef	#coq-WPsem-TexanTriples_2e_WpSpecRef
"#

/-- Links of the Coq block `(links := 60)`. -/
def b60 : String := r#"
def	0	incr	coq-WPsem-TexanTriples_2e_incr
ref	0	val	#coq-LibSepReference-val
def	0	triple_incr	coq-WPsem-TexanTriples_2e_triple_incr
def	0	p	coq-WPsem-p_3a_253
ref	0	loc	#coq-LibSepReference-loc
def	0	n	coq-WPsem-n_3a_254
ref	0	triple	#coq-LibSepReference-triple
ref	0	incr	#coq-WPsem-TexanTriples_2e_incr
ref	0	p	#coq-WPsem-p_3a_253
ref	0	p	#coq-WPsem-p_3a_253
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-WPsem-n_3a_254
def	0	v	coq-WPsem-v_3a_255
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	v	#coq-WPsem-v_3a_255
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_unit	#coq-LibSepReference-val_unit
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-WPsem-p_3a_253
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	(	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-WPsem-n_3a_254
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	)	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
"#

/-- Links of the Coq block `(links := 61)`. -/
def b61 : String := r#"
ref	0	TexanTriples	#coq-WPsem-TexanTriples
"#

end SLF.WPsem.CoqLinks

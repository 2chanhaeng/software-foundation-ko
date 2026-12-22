/-!
The identifier links of the Coq blocks of `VC.Verif_append2`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace VC.Verif_append2.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	VC.Preface	@Preface
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	implies_and_adjoint	coq-Verif_append2-implies_and_adjoint
def	0	P	coq-Verif_append2-P_3a_1
def	0	Q	coq-Verif_append2-Q_3a_2
def	0	R	coq-Verif_append2-R_3a_3
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	P	#coq-Verif_append2-P_3a_1
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	Q	#coq-Verif_append2-Q_3a_2
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-Verif_append2-R_3a_3
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	P	#coq-Verif_append2-P_3a_1
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-Verif_append2-Q_3a_2
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-Verif_append2-R_3a_3
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	wand_trivial	coq-Verif_append2-wand_trivial
def	0	P	coq-Verif_append2-P_3a_4
def	0	Q	coq-Verif_append2-Q_3a_5
ref	0	P	#coq-Verif_append2-P_3a_4
ref	0	Q	#coq-Verif_append2-Q_3a_5
ref	0	P	#coq-Verif_append2-P_3a_4
ref	0	Q	#coq-Verif_append2-Q_3a_5
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	modus_ponens_wand_from_adjoint	coq-Verif_append2-modus_ponens_wand_from_adjoint
def	0	P	coq-Verif_append2-P_3a_6
def	0	Q	coq-Verif_append2-Q_3a_7
ref	0	P	#coq-Verif_append2-P_3a_6
ref	0	P	#coq-Verif_append2-P_3a_6
ref	0	Q	#coq-Verif_append2-Q_3a_7
ref	0	Q	#coq-Verif_append2-Q_3a_7
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	wand_derives_from_adjoint_and_modus_ponens	coq-Verif_append2-wand_derives_from_adjoint_and_modus_ponens
def	0	P	coq-Verif_append2-P_3a_8
def	0	P'	coq-Verif_append2-P_27__3a_9
def	0	Q	coq-Verif_append2-Q_3a_10
def	0	Q'	coq-Verif_append2-Q_27__3a_11
ref	0	P'	#coq-Verif_append2-P_27__3a_9
ref	0	P	#coq-Verif_append2-P_3a_8
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-Verif_append2-Q_3a_10
ref	0	Q'	#coq-Verif_append2-Q_27__3a_11
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Verif_append2-P_3a_8
ref	0	Q	#coq-Verif_append2-Q_3a_10
ref	0	P'	#coq-Verif_append2-P_27__3a_9
ref	0	Q'	#coq-Verif_append2-Q_27__3a_11
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	wand_frame_ver_from_adjoint_and_modus_ponens	coq-Verif_append2-wand_frame_ver_from_adjoint_and_modus_ponens
def	0	P	coq-Verif_append2-P_3a_12
def	0	Q	coq-Verif_append2-Q_3a_13
def	0	R	coq-Verif_append2-R_3a_14
ref	0	P	#coq-Verif_append2-P_3a_12
ref	0	Q	#coq-Verif_append2-Q_3a_13
ref	0	Q	#coq-Verif_append2-Q_3a_13
ref	0	R	#coq-Verif_append2-R_3a_14
ref	0	P	#coq-Verif_append2-P_3a_12
ref	0	R	#coq-Verif_append2-R_3a_14
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	emp_wand_emp_right	coq-Verif_append2-emp_wand_emp_right
def	0	emp_wand_emp_left	coq-Verif_append2-emp_wand_emp_left
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
ref	0	VC.Verif_append1	@Verif_append1
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	wlseg	coq-Verif_append2-wlseg
def	0	contents	coq-Verif_append2-contents_3a_15
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
def	0	x	coq-Verif_append2-x_3a_16
def	0	y	coq-Verif_append2-y_3a_17
def	0	tail	coq-Verif_append2-tail_3a_18
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	listrep	#coq-Verif_append1-listrep
ref	0	tail	#coq-Verif_append2-tail_3a_18
ref	0	y	#coq-Verif_append2-y_3a_17
ref	0	listrep	#coq-Verif_append1-listrep
ref	0	contents	#coq-Verif_append2-contents_3a_15
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	tail	#coq-Verif_append2-tail_3a_18
ref	0	x	#coq-Verif_append2-x_3a_16
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	emp_wlseg	coq-Verif_append2-emp_wlseg
def	0	x	coq-Verif_append2-x_3a_19
ref	0	wlseg	#coq-Verif_append2-wlseg
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	x	#coq-Verif_append2-x_3a_19
ref	0	x	#coq-Verif_append2-x_3a_19
ref	0	wlseg	#coq-Verif_append2-wlseg
ref	0	app	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#app
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
def	0	wlseg_wlseg	coq-Verif_append2-wlseg_wlseg
def	0	s₁	coq-Verif_append2-s1_3a_20
def	0	s₂	coq-Verif_append2-s2_3a_21
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
def	0	x	coq-Verif_append2-x_3a_22
def	0	y	coq-Verif_append2-y_3a_23
def	0	z	coq-Verif_append2-z_3a_24
ref	0	wlseg	#coq-Verif_append2-wlseg
ref	0	s₂	#coq-Verif_append2-s2_3a_21
ref	0	y	#coq-Verif_append2-y_3a_23
ref	0	z	#coq-Verif_append2-z_3a_24
ref	0	wlseg	#coq-Verif_append2-wlseg
ref	0	s₁	#coq-Verif_append2-s1_3a_20
ref	0	x	#coq-Verif_append2-x_3a_22
ref	0	y	#coq-Verif_append2-y_3a_23
ref	0	wlseg	#coq-Verif_append2-wlseg
ref	0	s₁	#coq-Verif_append2-s1_3a_20
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	s₂	#coq-Verif_append2-s2_3a_21
ref	0	x	#coq-Verif_append2-x_3a_22
ref	0	z	#coq-Verif_append2-z_3a_24
ref	0	wlseg	#coq-Verif_append2-wlseg
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
ref	0	app_assoc	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#app_assoc
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
def	0	singleton_wlseg	coq-Verif_append2-singleton_wlseg
def	0	a	coq-Verif_append2-a_3a_25
def	0	x	coq-Verif_append2-x_3a_26
def	0	y	coq-Verif_append2-y_3a_27
ref	0	t_list	#coq-Verif_append1-t_list
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	a	#coq-Verif_append2-a_3a_25
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	y	#coq-Verif_append2-y_3a_27
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	x	#coq-Verif_append2-x_3a_26
ref	0	wlseg	#coq-Verif_append2-wlseg
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	a	#coq-Verif_append2-a_3a_25
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	x	#coq-Verif_append2-x_3a_26
ref	0	y	#coq-Verif_append2-y_3a_27
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
def	0	wlseg_list	coq-Verif_append2-wlseg_list
def	0	s₁	coq-Verif_append2-s1_3a_28
def	0	s₂	coq-Verif_append2-s2_3a_29
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
def	0	x	coq-Verif_append2-x_3a_30
def	0	y	coq-Verif_append2-y_3a_31
ref	0	wlseg	#coq-Verif_append2-wlseg
ref	0	s₁	#coq-Verif_append2-s1_3a_28
ref	0	x	#coq-Verif_append2-x_3a_30
ref	0	y	#coq-Verif_append2-y_3a_31
ref	0	listrep	#coq-Verif_append1-listrep
ref	0	s₂	#coq-Verif_append2-s2_3a_29
ref	0	y	#coq-Verif_append2-y_3a_31
ref	0	listrep	#coq-Verif_append1-listrep
ref	0	s₁	#coq-Verif_append2-s1_3a_28
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	s₂	#coq-Verif_append2-s2_3a_29
ref	0	x	#coq-Verif_append2-x_3a_30
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
def	0	body_append_alter2	coq-Verif_append2-body_append_alter2
ref	0	Vprog	#coq-Verif_append1-Vprog
ref	0	Gprog	#coq-Verif_append1-Gprog
ref	0	append_spec	#coq-Verif_append1-append_spec
ref	0	listrep_null	#coq-Verif_append1-listrep_null
ref	0	listrep_nonnull	#coq-Verif_append1-listrep_nonnull
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
def	0	s1a	coq-Verif_append2-s1a_3a_32
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
def	0	b	coq-Verif_append2-b_3a_33
def	0	s1c	coq-Verif_append2-s1c_3a_34
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
def	0	t	coq-Verif_append2-t_3a_35
def	0	u	coq-Verif_append2-u_3a_36
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	s1a	#coq-Verif_append2-s1a_3a_32
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	b	#coq-Verif_append2-b_3a_33
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	s1c	#coq-Verif_append2-s1c_3a_34
ref	0	t	#coq-Verif_append2-t_3a_35
ref	0	u	#coq-Verif_append2-u_3a_36
ref	0	wlseg	#coq-Verif_append2-wlseg
ref	0	s1a	#coq-Verif_append2-s1a_3a_32
ref	0	t	#coq-Verif_append2-t_3a_35
ref	0	t_list	#coq-Verif_append1-t_list
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	b	#coq-Verif_append2-b_3a_33
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	u	#coq-Verif_append2-u_3a_36
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	t	#coq-Verif_append2-t_3a_35
ref	0	listrep	#coq-Verif_append1-listrep
ref	0	s1c	#coq-Verif_append2-s1c_3a_34
ref	0	u	#coq-Verif_append2-u_3a_36
ref	0	listrep	#coq-Verif_append1-listrep
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
def	0	wandQ_frame_elim_mpred	coq-Verif_append2-wandQ_frame_elim_mpred
def	0	A	coq-Verif_append2-A_3a_42
def	0	P	coq-Verif_append2-P_3a_43
def	0	Q	coq-Verif_append2-Q_3a_44
ref	0	A	#coq-Verif_append2-A_3a_42
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	a	coq-Verif_append2-a_3a_45
ref	0	A	#coq-Verif_append2-A_3a_42
def	0	x	coq-Verif_append2-x_3a_46
ref	0	A	#coq-Verif_append2-A_3a_42
ref	0	P	#coq-Verif_append2-P_3a_43
ref	0	x	#coq-Verif_append2-x_3a_46
ref	0	Q	#coq-Verif_append2-Q_3a_44
ref	0	x	#coq-Verif_append2-x_3a_46
ref	0	P	#coq-Verif_append2-P_3a_43
ref	0	a	#coq-Verif_append2-a_3a_45
ref	0	Q	#coq-Verif_append2-Q_3a_44
ref	0	a	#coq-Verif_append2-a_3a_45
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
def	0	wandQ_frame_ver_mpred	coq-Verif_append2-wandQ_frame_ver_mpred
def	0	A	coq-Verif_append2-A_3a_47
def	0	P	coq-Verif_append2-P_3a_48
def	0	Q	coq-Verif_append2-Q_3a_49
def	0	R	coq-Verif_append2-R_3a_50
ref	0	A	#coq-Verif_append2-A_3a_47
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	x	coq-Verif_append2-x_3a_51
ref	0	A	#coq-Verif_append2-A_3a_47
ref	0	P	#coq-Verif_append2-P_3a_48
ref	0	x	#coq-Verif_append2-x_3a_51
ref	0	Q	#coq-Verif_append2-Q_3a_49
ref	0	x	#coq-Verif_append2-x_3a_51
def	0	x	coq-Verif_append2-x_3a_52
ref	0	A	#coq-Verif_append2-A_3a_47
ref	0	Q	#coq-Verif_append2-Q_3a_49
ref	0	x	#coq-Verif_append2-x_3a_52
ref	0	R	#coq-Verif_append2-R_3a_50
ref	0	x	#coq-Verif_append2-x_3a_52
def	0	x	coq-Verif_append2-x_3a_53
ref	0	A	#coq-Verif_append2-A_3a_47
ref	0	P	#coq-Verif_append2-P_3a_48
ref	0	x	#coq-Verif_append2-x_3a_53
ref	0	R	#coq-Verif_append2-R_3a_50
ref	0	x	#coq-Verif_append2-x_3a_53
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
def	0	t_list_box	coq-Verif_append2-t_list_box
ref	0	t_list	#coq-Verif_append1-t_list
def	0	listboxrep	coq-Verif_append2-listboxrep
def	0	contents	coq-Verif_append2-contents_3a_54
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
def	0	x	coq-Verif_append2-x_3a_55
def	0	y	coq-Verif_append2-y_3a_56
ref	0	t_list_box	#coq-Verif_append2-t_list_box
ref	0	y	#coq-Verif_append2-y_3a_56
ref	0	x	#coq-Verif_append2-x_3a_55
ref	0	listrep	#coq-Verif_append1-listrep
ref	0	contents	#coq-Verif_append2-contents_3a_54
ref	0	x	#coq-Verif_append2-x_3a_55
def	0	lbseg	coq-Verif_append2-lbseg
def	0	contents	coq-Verif_append2-contents_3a_57
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
def	0	x	coq-Verif_append2-x_3a_58
def	0	y	coq-Verif_append2-y_3a_59
def	0	tail	coq-Verif_append2-tail_3a_60
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	listboxrep	#coq-Verif_append2-listboxrep
ref	0	tail	#coq-Verif_append2-tail_3a_60
ref	0	y	#coq-Verif_append2-y_3a_59
ref	0	listboxrep	#coq-Verif_append2-listboxrep
ref	0	contents	#coq-Verif_append2-contents_3a_57
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	tail	#coq-Verif_append2-tail_3a_60
ref	0	x	#coq-Verif_append2-x_3a_58
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
def	0	emp_lbseg	coq-Verif_append2-emp_lbseg
def	0	x	coq-Verif_append2-x_3a_61
ref	0	lbseg	#coq-Verif_append2-lbseg
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	x	#coq-Verif_append2-x_3a_61
ref	0	x	#coq-Verif_append2-x_3a_61
"#

/-- Links of the Coq block `(links := 22)`. -/
def b22 : String := r#"
def	0	lbseg_lbseg	coq-Verif_append2-lbseg_lbseg
def	0	s₁	coq-Verif_append2-s1_3a_62
def	0	s₂	coq-Verif_append2-s2_3a_63
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
def	0	x	coq-Verif_append2-x_3a_64
def	0	y	coq-Verif_append2-y_3a_65
def	0	z	coq-Verif_append2-z_3a_66
ref	0	lbseg	#coq-Verif_append2-lbseg
ref	0	s₂	#coq-Verif_append2-s2_3a_63
ref	0	y	#coq-Verif_append2-y_3a_65
ref	0	z	#coq-Verif_append2-z_3a_66
ref	0	lbseg	#coq-Verif_append2-lbseg
ref	0	s₁	#coq-Verif_append2-s1_3a_62
ref	0	x	#coq-Verif_append2-x_3a_64
ref	0	y	#coq-Verif_append2-y_3a_65
ref	0	lbseg	#coq-Verif_append2-lbseg
ref	0	s₁	#coq-Verif_append2-s1_3a_62
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	s₂	#coq-Verif_append2-s2_3a_63
ref	0	x	#coq-Verif_append2-x_3a_64
ref	0	z	#coq-Verif_append2-z_3a_66
"#

/-- Links of the Coq block `(links := 23)`. -/
def b23 : String := r#"
def	0	listbox_lbseg	coq-Verif_append2-listbox_lbseg
def	0	s₁	coq-Verif_append2-s1_3a_67
def	0	s₂	coq-Verif_append2-s2_3a_68
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
def	0	x	coq-Verif_append2-x_3a_69
def	0	y	coq-Verif_append2-y_3a_70
ref	0	lbseg	#coq-Verif_append2-lbseg
ref	0	s₁	#coq-Verif_append2-s1_3a_67
ref	0	x	#coq-Verif_append2-x_3a_69
ref	0	y	#coq-Verif_append2-y_3a_70
ref	0	listboxrep	#coq-Verif_append2-listboxrep
ref	0	s₂	#coq-Verif_append2-s2_3a_68
ref	0	y	#coq-Verif_append2-y_3a_70
ref	0	listboxrep	#coq-Verif_append2-listboxrep
ref	0	s₁	#coq-Verif_append2-s1_3a_67
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	s₂	#coq-Verif_append2-s2_3a_68
ref	0	x	#coq-Verif_append2-x_3a_69
"#

/-- Links of the Coq block `(links := 24)`. -/
def b24 : String := r#"
def	0	lseg2wlseg	coq-Verif_append2-lseg2wlseg
def	0	s	coq-Verif_append2-s_3a_71
def	0	x	coq-Verif_append2-x_3a_72
def	0	y	coq-Verif_append2-y_3a_73
ref	0	lseg	#coq-Verif_append1-lseg
ref	0	s	#coq-Verif_append2-s_3a_71
ref	0	x	#coq-Verif_append2-x_3a_72
ref	0	y	#coq-Verif_append2-y_3a_73
ref	0	wlseg	#coq-Verif_append2-wlseg
ref	0	s	#coq-Verif_append2-s_3a_71
ref	0	x	#coq-Verif_append2-x_3a_72
ref	0	y	#coq-Verif_append2-y_3a_73
ref	0	wlseg	#coq-Verif_append2-wlseg
ref	0	lseg_list	#coq-Verif_append1-lseg_list
"#

/-- Links of the Coq block `(links := 25)`. -/
def b25 : String := r#"
def	0	wlseg2lseg_nullval	coq-Verif_append2-wlseg2lseg_nullval
def	0	s	coq-Verif_append2-s_3a_74
def	0	x	coq-Verif_append2-x_3a_75
ref	0	wlseg	#coq-Verif_append2-wlseg
ref	0	s	#coq-Verif_append2-s_3a_74
ref	0	x	#coq-Verif_append2-x_3a_75
ref	0	lseg	#coq-Verif_append1-lseg
ref	0	s	#coq-Verif_append2-s_3a_74
ref	0	x	#coq-Verif_append2-x_3a_75
ref	0	wlseg	#coq-Verif_append2-wlseg
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	listrep	#coq-Verif_append1-listrep
ref	0	app_nil_r	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#app_nil_r
"#

/-- Links of the Coq block `(links := 26)`. -/
def b26 : String := r#"
ref	0	listrep	#coq-Verif_append1-listrep
ref	0	listrep	#coq-Verif_append1-listrep
"#

/-- Links of the Coq block `(links := 27)`. -/
def b27 : String := r#"
ref	0	listrep2lseg	#coq-Verif_append1-listrep2lseg
"#

/-- Links of the Coq block `(links := 28)`. -/
def b28 : String := r#"
def	0	wlseg_nullval	coq-Verif_append2-wlseg_nullval
def	0	s	coq-Verif_append2-s_3a_76
def	0	x	coq-Verif_append2-x_3a_77
ref	0	wlseg	#coq-Verif_append2-wlseg
ref	0	s	#coq-Verif_append2-s_3a_76
ref	0	x	#coq-Verif_append2-x_3a_77
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	lseg	#coq-Verif_append1-lseg
ref	0	s	#coq-Verif_append2-s_3a_76
ref	0	x	#coq-Verif_append2-x_3a_77
ref	0	wlseg2lseg_nullval	#coq-Verif_append2-wlseg2lseg_nullval
ref	0	lseg2wlseg	#coq-Verif_append2-lseg2wlseg
def	0	wlseg_listrep_equiv	coq-Verif_append2-wlseg_listrep_equiv
def	0	s	coq-Verif_append2-s_3a_78
def	0	x	coq-Verif_append2-x_3a_79
ref	0	wlseg	#coq-Verif_append2-wlseg
ref	0	s	#coq-Verif_append2-s_3a_78
ref	0	x	#coq-Verif_append2-x_3a_79
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	listrep	#coq-Verif_append1-listrep
ref	0	s	#coq-Verif_append2-s_3a_78
ref	0	x	#coq-Verif_append2-x_3a_79
ref	0	wlseg_nullval	#coq-Verif_append2-wlseg_nullval
ref	0	lseg_listrep_equiv	#coq-Verif_append1-lseg_listrep_equiv
"#

/-- Links of the Coq block `(links := 29)`. -/
def b29 : String := r#"
def	0	wlseg_weird	coq-Verif_append2-wlseg_weird
def	0	a	coq-Verif_append2-a_3a_80
def	0	x	coq-Verif_append2-x_3a_81
def	0	y	coq-Verif_append2-y_3a_82
ref	0	t_list	#coq-Verif_append1-t_list
ref	0	y	#coq-Verif_append2-y_3a_82
ref	0	wlseg	#coq-Verif_append2-wlseg
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	a	#coq-Verif_append2-a_3a_80
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	x	#coq-Verif_append2-x_3a_81
ref	0	y	#coq-Verif_append2-y_3a_82
ref	0	wlseg	#coq-Verif_append2-wlseg
ref	0	listrep	#coq-Verif_append1-listrep
ref	0	listrep	#coq-Verif_append1-listrep
ref	0	listrep	#coq-Verif_append1-listrep
ref	0	t_list	#coq-Verif_append1-t_list
ref	0	t_list	#coq-Verif_append1-t_list
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
"#

end VC.Verif_append2.CoqLinks

/-!
The identifier links of the Coq blocks of `VC.Verif_append1`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace VC.Verif_append1.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	VC.Preface	@Preface
def	0	CompSpecs	coq-Verif_append1-CompSpecs
def	0	Vprog	coq-Verif_append1-Vprog
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	t_list	coq-Verif_append1-t_list
def	0	listrep	coq-Verif_append1-listrep
def	0	sigma	coq-Verif_append1-sigma_3a_1
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
def	0	p	coq-Verif_append1-p_3a_2
ref	0	sigma	#coq-Verif_append1-sigma_3a_1
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
def	0	y	coq-Verif_append1-y_3a_5
ref	0	t_list	#coq-Verif_append1-t_list
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	y	#coq-Verif_append1-y_3a_5
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	p	#coq-Verif_append1-p_3a_2
ref	0	listrep	@Verif_append1
ref	0	y	#coq-Verif_append1-y_3a_5
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	p	#coq-Verif_append1-p_3a_2
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	listrep	#coq-Verif_append1-listrep
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	append_spec	coq-Verif_append1-append_spec
def	0	x	coq-Verif_append1-x_3a_6
def	0	y	coq-Verif_append1-y_3a_7
def	0	s₁	coq-Verif_append1-s1_3a_8
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
def	0	s₂	coq-Verif_append1-s2_3a_9
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	t_list	#coq-Verif_append1-t_list
ref	0	t_list	#coq-Verif_append1-t_list
ref	0	x	#coq-Verif_append1-x_3a_6
ref	0	y	#coq-Verif_append1-y_3a_7
ref	0	listrep	#coq-Verif_append1-listrep
ref	0	s₁	#coq-Verif_append1-s1_3a_8
ref	0	x	#coq-Verif_append1-x_3a_6
ref	0	listrep	#coq-Verif_append1-listrep
ref	0	s₂	#coq-Verif_append1-s2_3a_9
ref	0	y	#coq-Verif_append1-y_3a_7
ref	0	t_list	#coq-Verif_append1-t_list
def	0	r	coq-Verif_append1-r_3a_14
ref	0	r	#coq-Verif_append1-r_3a_14
ref	0	listrep	#coq-Verif_append1-listrep
ref	0	s₁	@Verif_append1
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	s₂	@Verif_append1
ref	0	r	#coq-Verif_append1-r_3a_14
def	0	Gprog	coq-Verif_append1-Gprog
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	append_spec	#coq-Verif_append1-append_spec
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	lseg	coq-Verif_append1-lseg
def	0	contents	coq-Verif_append1-contents_3a_15
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
def	0	x	coq-Verif_append1-x_3a_16
def	0	z	coq-Verif_append1-z_3a_17
ref	0	contents	#coq-Verif_append1-contents_3a_15
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	x	#coq-Verif_append1-x_3a_16
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	z	#coq-Verif_append1-z_3a_17
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
def	0	y	coq-Verif_append1-y_3a_20
ref	0	t_list	#coq-Verif_append1-t_list
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	y	#coq-Verif_append1-y_3a_20
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	x	#coq-Verif_append1-x_3a_16
ref	0	lseg	@Verif_append1
ref	0	y	#coq-Verif_append1-y_3a_20
ref	0	z	#coq-Verif_append1-z_3a_17
ref	0	lseg	#coq-Verif_append1-lseg
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	singleton_lseg	coq-Verif_append1-singleton_lseg
def	0	a	coq-Verif_append1-a_3a_21
def	0	x	coq-Verif_append1-x_3a_22
def	0	y	coq-Verif_append1-y_3a_23
ref	0	t_list	#coq-Verif_append1-t_list
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	a	#coq-Verif_append1-a_3a_21
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	y	#coq-Verif_append1-y_3a_23
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	x	#coq-Verif_append1-x_3a_22
ref	0	lseg	#coq-Verif_append1-lseg
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	a	#coq-Verif_append1-a_3a_21
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	x	#coq-Verif_append1-x_3a_22
ref	0	y	#coq-Verif_append1-y_3a_23
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	lseg_maybe_loop	coq-Verif_append1-lseg_maybe_loop
def	0	a	coq-Verif_append1-a_3a_24
def	0	b	coq-Verif_append1-b_3a_25
def	0	x	coq-Verif_append1-x_3a_26
def	0	y	coq-Verif_append1-y_3a_27
ref	0	t_list	#coq-Verif_append1-t_list
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	a	#coq-Verif_append1-a_3a_24
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	y	#coq-Verif_append1-y_3a_27
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	x	#coq-Verif_append1-x_3a_26
ref	0	t_list	#coq-Verif_append1-t_list
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	b	#coq-Verif_append1-b_3a_25
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	y	#coq-Verif_append1-y_3a_27
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	y	#coq-Verif_append1-y_3a_27
ref	0	lseg	#coq-Verif_append1-lseg
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	a	#coq-Verif_append1-a_3a_24
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	b	#coq-Verif_append1-b_3a_25
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	x	#coq-Verif_append1-x_3a_26
ref	0	y	#coq-Verif_append1-y_3a_27
ref	0	lseg	#coq-Verif_append1-lseg
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	loopy_lseg_not_bad	coq-Verif_append1-loopy_lseg_not_bad
def	0	a	coq-Verif_append1-a_3a_28
def	0	b	coq-Verif_append1-b_3a_29
def	0	c	coq-Verif_append1-c_3a_30
def	0	x	coq-Verif_append1-x_3a_31
def	0	y	coq-Verif_append1-y_3a_32
ref	0	t_list	#coq-Verif_append1-t_list
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	a	#coq-Verif_append1-a_3a_28
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	y	#coq-Verif_append1-y_3a_32
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	x	#coq-Verif_append1-x_3a_31
ref	0	t_list	#coq-Verif_append1-t_list
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	b	#coq-Verif_append1-b_3a_29
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	y	#coq-Verif_append1-y_3a_32
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	y	#coq-Verif_append1-y_3a_32
ref	0	listrep	#coq-Verif_append1-listrep
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	c	#coq-Verif_append1-c_3a_30
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	y	#coq-Verif_append1-y_3a_32
ref	0	listrep	#coq-Verif_append1-listrep
ref	0	t_list	#coq-Verif_append1-t_list
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	t_list	#coq-Verif_append1-t_list
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	lseg_lseg	coq-Verif_append1-lseg_lseg
def	0	s₁	coq-Verif_append1-s1_3a_33
def	0	s₂	coq-Verif_append1-s2_3a_34
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
def	0	x	coq-Verif_append1-x_3a_35
def	0	y	coq-Verif_append1-y_3a_36
def	0	z	coq-Verif_append1-z_3a_37
ref	0	lseg	#coq-Verif_append1-lseg
ref	0	s₁	#coq-Verif_append1-s1_3a_33
ref	0	x	#coq-Verif_append1-x_3a_35
ref	0	y	#coq-Verif_append1-y_3a_36
ref	0	lseg	#coq-Verif_append1-lseg
ref	0	s₂	#coq-Verif_append1-s2_3a_34
ref	0	y	#coq-Verif_append1-y_3a_36
ref	0	z	#coq-Verif_append1-z_3a_37
ref	0	lseg	#coq-Verif_append1-lseg
ref	0	s₁	#coq-Verif_append1-s1_3a_33
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	s₂	#coq-Verif_append1-s2_3a_34
ref	0	x	#coq-Verif_append1-x_3a_35
ref	0	z	#coq-Verif_append1-z_3a_37
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	lseg_list	coq-Verif_append1-lseg_list
def	0	s₁	coq-Verif_append1-s1_3a_38
def	0	s₂	coq-Verif_append1-s2_3a_39
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
def	0	x	coq-Verif_append1-x_3a_40
def	0	y	coq-Verif_append1-y_3a_41
ref	0	lseg	#coq-Verif_append1-lseg
ref	0	s₁	#coq-Verif_append1-s1_3a_38
ref	0	x	#coq-Verif_append1-x_3a_40
ref	0	y	#coq-Verif_append1-y_3a_41
ref	0	listrep	#coq-Verif_append1-listrep
ref	0	s₂	#coq-Verif_append1-s2_3a_39
ref	0	y	#coq-Verif_append1-y_3a_41
ref	0	listrep	#coq-Verif_append1-listrep
ref	0	s₁	#coq-Verif_append1-s1_3a_38
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	s₂	#coq-Verif_append1-s2_3a_39
ref	0	x	#coq-Verif_append1-x_3a_40
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	listrep_local_facts	coq-Verif_append1-listrep_local_facts
def	0	sigma	coq-Verif_append1-sigma_3a_42
def	0	p	coq-Verif_append1-p_3a_43
ref	0	listrep	#coq-Verif_append1-listrep
ref	0	sigma	#coq-Verif_append1-sigma_3a_42
ref	0	p	#coq-Verif_append1-p_3a_43
ref	0	p	#coq-Verif_append1-p_3a_43
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	p	#coq-Verif_append1-p_3a_43
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	sigma	#coq-Verif_append1-sigma_3a_42
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
def	0	listrep_valid_pointer	coq-Verif_append1-listrep_valid_pointer
def	0	sigma	coq-Verif_append1-sigma_3a_44
def	0	p	coq-Verif_append1-p_3a_45
ref	0	listrep	#coq-Verif_append1-listrep
ref	0	sigma	#coq-Verif_append1-sigma_3a_44
ref	0	p	#coq-Verif_append1-p_3a_45
ref	0	p	#coq-Verif_append1-p_3a_45
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
def	0	listrep_null	coq-Verif_append1-listrep_null
def	0	contents	coq-Verif_append1-contents_3a_46
def	0	x	coq-Verif_append1-x_3a_47
ref	0	x	#coq-Verif_append1-x_3a_47
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	listrep	#coq-Verif_append1-listrep
ref	0	contents	#coq-Verif_append1-contents_3a_46
ref	0	x	#coq-Verif_append1-x_3a_47
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	contents	#coq-Verif_append1-contents_3a_46
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	listrep_nonnull	coq-Verif_append1-listrep_nonnull
def	0	contents	coq-Verif_append1-contents_3a_48
def	0	x	coq-Verif_append1-x_3a_49
ref	0	x	#coq-Verif_append1-x_3a_49
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	listrep	#coq-Verif_append1-listrep
ref	0	contents	#coq-Verif_append1-contents_3a_48
ref	0	x	#coq-Verif_append1-x_3a_49
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	h	coq-Verif_append1-h_3a_50
def	0	hs	coq-Verif_append1-hs_3a_51
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
def	0	y	coq-Verif_append1-y_3a_52
ref	0	contents	#coq-Verif_append1-contents_3a_48
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	h	#coq-Verif_append1-h_3a_50
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	hs	#coq-Verif_append1-hs_3a_51
ref	0	t_list	#coq-Verif_append1-t_list
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	h	#coq-Verif_append1-h_3a_50
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	y	#coq-Verif_append1-y_3a_52
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	x	#coq-Verif_append1-x_3a_49
ref	0	listrep	#coq-Verif_append1-listrep
ref	0	hs	#coq-Verif_append1-hs_3a_51
ref	0	y	#coq-Verif_append1-y_3a_52
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	body_append	coq-Verif_append1-body_append
ref	0	Vprog	#coq-Verif_append1-Vprog
ref	0	Gprog	#coq-Verif_append1-Gprog
ref	0	append_spec	#coq-Verif_append1-append_spec
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
ref	0	listrep_null	#coq-Verif_append1-listrep_null
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
ref	0	listrep_nonnull	#coq-Verif_append1-listrep_nonnull
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
def	0	s1a	coq-Verif_append1-s1a_3a_53
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
def	0	b	coq-Verif_append1-b_3a_54
def	0	s1c	coq-Verif_append1-s1c_3a_55
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
def	0	t	coq-Verif_append1-t_3a_56
def	0	u	coq-Verif_append1-u_3a_57
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	s1a	#coq-Verif_append1-s1a_3a_53
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	b	#coq-Verif_append1-b_3a_54
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	s1c	#coq-Verif_append1-s1c_3a_55
ref	0	t	#coq-Verif_append1-t_3a_56
ref	0	u	#coq-Verif_append1-u_3a_57
ref	0	lseg	#coq-Verif_append1-lseg
ref	0	s1a	#coq-Verif_append1-s1a_3a_53
ref	0	t	#coq-Verif_append1-t_3a_56
ref	0	t_list	#coq-Verif_append1-t_list
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	b	#coq-Verif_append1-b_3a_54
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	u	#coq-Verif_append1-u_3a_57
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	t	#coq-Verif_append1-t_3a_56
ref	0	listrep	#coq-Verif_append1-listrep
ref	0	s1c	#coq-Verif_append1-s1c_3a_55
ref	0	u	#coq-Verif_append1-u_3a_57
ref	0	listrep	#coq-Verif_append1-listrep
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	lseg	#coq-Verif_append1-lseg
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
ref	0	listrep_nonnull	#coq-Verif_append1-listrep_nonnull
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
ref	0	((	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	),	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	fst	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#fst
ref	0	snd	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#snd
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
ref	0	listrep_null	#coq-Verif_append1-listrep_null
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
def	0	lseg2listrep	coq-Verif_append1-lseg2listrep
def	0	s	coq-Verif_append1-s_3a_63
def	0	x	coq-Verif_append1-x_3a_64
ref	0	lseg	#coq-Verif_append1-lseg
ref	0	s	#coq-Verif_append1-s_3a_63
ref	0	x	#coq-Verif_append1-x_3a_64
ref	0	listrep	#coq-Verif_append1-listrep
ref	0	s	#coq-Verif_append1-s_3a_63
ref	0	x	#coq-Verif_append1-x_3a_64
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
def	0	listrep2lseg	coq-Verif_append1-listrep2lseg
def	0	s	coq-Verif_append1-s_3a_65
def	0	x	coq-Verif_append1-x_3a_66
ref	0	listrep	#coq-Verif_append1-listrep
ref	0	s	#coq-Verif_append1-s_3a_65
ref	0	x	#coq-Verif_append1-x_3a_66
ref	0	lseg	#coq-Verif_append1-lseg
ref	0	s	#coq-Verif_append1-s_3a_65
ref	0	x	#coq-Verif_append1-x_3a_66
"#

/-- Links of the Coq block `(links := 22)`. -/
def b22 : String := r#"
def	0	lseg_listrep_equiv	coq-Verif_append1-lseg_listrep_equiv
def	0	s	coq-Verif_append1-s_3a_67
def	0	x	coq-Verif_append1-x_3a_68
ref	0	lseg	#coq-Verif_append1-lseg
ref	0	s	#coq-Verif_append1-s_3a_67
ref	0	x	#coq-Verif_append1-x_3a_68
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	listrep	#coq-Verif_append1-listrep
ref	0	s	#coq-Verif_append1-s_3a_67
ref	0	x	#coq-Verif_append1-x_3a_68
ref	0	lseg2listrep	#coq-Verif_append1-lseg2listrep
ref	0	listrep2lseg	#coq-Verif_append1-listrep2lseg
"#

/-- Links of the Coq block `(links := 23)`. -/
def b23 : String := r#"
def	0	lseg_lseg_inv	coq-Verif_append1-lseg_lseg_inv
def	0	s₁	coq-Verif_append1-s1_3a_69
def	0	s₂	coq-Verif_append1-s2_3a_70
def	0	x	coq-Verif_append1-x_3a_71
def	0	z	coq-Verif_append1-z_3a_72
ref	0	lseg	#coq-Verif_append1-lseg
ref	0	s₁	#coq-Verif_append1-s1_3a_69
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	s₂	#coq-Verif_append1-s2_3a_70
ref	0	x	#coq-Verif_append1-x_3a_71
ref	0	z	#coq-Verif_append1-z_3a_72
def	0	y	coq-Verif_append1-y_3a_73
ref	0	lseg	#coq-Verif_append1-lseg
ref	0	s₁	#coq-Verif_append1-s1_3a_69
ref	0	x	#coq-Verif_append1-x_3a_71
ref	0	y	#coq-Verif_append1-y_3a_73
ref	0	lseg	#coq-Verif_append1-lseg
ref	0	s₂	#coq-Verif_append1-s2_3a_70
ref	0	y	#coq-Verif_append1-y_3a_73
ref	0	z	#coq-Verif_append1-z_3a_72
"#

/-- Links of the Coq block `(links := 24)`. -/
def b24 : String := r#"
def	0	loopy_lseg_no_connection	coq-Verif_append1-loopy_lseg_no_connection
def	0	s₁	coq-Verif_append1-s1_3a_74
def	0	s₂	coq-Verif_append1-s2_3a_75
def	0	x	coq-Verif_append1-x_3a_76
def	0	y	coq-Verif_append1-y_3a_77
def	0	z	coq-Verif_append1-z_3a_78
ref	0	s₁	#coq-Verif_append1-s1_3a_74
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	s₂	#coq-Verif_append1-s2_3a_75
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x	#coq-Verif_append1-x_3a_76
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y	#coq-Verif_append1-y_3a_77
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	lseg	#coq-Verif_append1-lseg
ref	0	s₁	#coq-Verif_append1-s1_3a_74
ref	0	x	#coq-Verif_append1-x_3a_76
ref	0	y	#coq-Verif_append1-y_3a_77
ref	0	lseg	#coq-Verif_append1-lseg
ref	0	s₂	#coq-Verif_append1-s2_3a_75
ref	0	y	#coq-Verif_append1-y_3a_77
ref	0	z	#coq-Verif_append1-z_3a_78
"#

/-- Links of the Coq block `(links := 25)`. -/
def b25 : String := r#"
def	0	nt_lseg	coq-Verif_append1-nt_lseg
def	0	contents	coq-Verif_append1-contents_3a_79
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
def	0	x	coq-Verif_append1-x_3a_80
def	0	z	coq-Verif_append1-z_3a_81
ref	0	contents	#coq-Verif_append1-contents_3a_79
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	x	#coq-Verif_append1-x_3a_80
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	z	#coq-Verif_append1-z_3a_81
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
def	0	y	coq-Verif_append1-y_3a_84
ref	0	x	#coq-Verif_append1-x_3a_80
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	z	#coq-Verif_append1-z_3a_81
ref	0	t_list	#coq-Verif_append1-t_list
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	y	#coq-Verif_append1-y_3a_84
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	x	#coq-Verif_append1-x_3a_80
ref	0	nt_lseg	@Verif_append1
ref	0	y	#coq-Verif_append1-y_3a_84
ref	0	z	#coq-Verif_append1-z_3a_81
ref	0	nt_lseg	#coq-Verif_append1-nt_lseg
"#

/-- Links of the Coq block `(links := 26)`. -/
def b26 : String := r#"
def	0	singleton_nt_lseg	coq-Verif_append1-singleton_nt_lseg
def	0	contents	coq-Verif_append1-contents_3a_85
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
def	0	a	coq-Verif_append1-a_3a_86
def	0	x	coq-Verif_append1-x_3a_87
def	0	y	coq-Verif_append1-y_3a_88
ref	0	t_list	#coq-Verif_append1-t_list
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	a	#coq-Verif_append1-a_3a_86
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	y	#coq-Verif_append1-y_3a_88
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	x	#coq-Verif_append1-x_3a_87
ref	0	listrep	#coq-Verif_append1-listrep
ref	0	contents	#coq-Verif_append1-contents_3a_85
ref	0	y	#coq-Verif_append1-y_3a_88
ref	0	nt_lseg	#coq-Verif_append1-nt_lseg
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	a	#coq-Verif_append1-a_3a_86
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	x	#coq-Verif_append1-x_3a_87
ref	0	y	#coq-Verif_append1-y_3a_88
ref	0	listrep	#coq-Verif_append1-listrep
ref	0	contents	#coq-Verif_append1-contents_3a_85
ref	0	y	#coq-Verif_append1-y_3a_88
"#

/-- Links of the Coq block `(links := 27)`. -/
def b27 : String := r#"
def	0	singleton_nt_lseg'	coq-Verif_append1-singleton_nt_lseg_27_
def	0	a	coq-Verif_append1-a_3a_89
def	0	b	coq-Verif_append1-b_3a_90
def	0	x	coq-Verif_append1-x_3a_91
def	0	y	coq-Verif_append1-y_3a_92
def	0	z	coq-Verif_append1-z_3a_93
ref	0	t_list	#coq-Verif_append1-t_list
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	a	#coq-Verif_append1-a_3a_89
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	y	#coq-Verif_append1-y_3a_92
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	x	#coq-Verif_append1-x_3a_91
ref	0	t_list	#coq-Verif_append1-t_list
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	b	#coq-Verif_append1-b_3a_90
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	z	#coq-Verif_append1-z_3a_93
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	y	#coq-Verif_append1-y_3a_92
ref	0	nt_lseg	#coq-Verif_append1-nt_lseg
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	a	#coq-Verif_append1-a_3a_89
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	x	#coq-Verif_append1-x_3a_91
ref	0	y	#coq-Verif_append1-y_3a_92
ref	0	t_list	#coq-Verif_append1-t_list
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	b	#coq-Verif_append1-b_3a_90
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	z	#coq-Verif_append1-z_3a_93
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	y	#coq-Verif_append1-y_3a_92
"#

/-- Links of the Coq block `(links := 28)`. -/
def b28 : String := r#"
def	0	nt_lseg_nt_lseg	coq-Verif_append1-nt_lseg_nt_lseg
def	0	s₁	coq-Verif_append1-s1_3a_94
def	0	s₂	coq-Verif_append1-s2_3a_95
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
def	0	a	coq-Verif_append1-a_3a_96
def	0	x	coq-Verif_append1-x_3a_97
def	0	y	coq-Verif_append1-y_3a_98
def	0	z	coq-Verif_append1-z_3a_99
def	0	u	coq-Verif_append1-u_3a_100
ref	0	nt_lseg	#coq-Verif_append1-nt_lseg
ref	0	s₁	#coq-Verif_append1-s1_3a_94
ref	0	x	#coq-Verif_append1-x_3a_97
ref	0	y	#coq-Verif_append1-y_3a_98
ref	0	nt_lseg	#coq-Verif_append1-nt_lseg
ref	0	s₂	#coq-Verif_append1-s2_3a_95
ref	0	y	#coq-Verif_append1-y_3a_98
ref	0	z	#coq-Verif_append1-z_3a_99
ref	0	t_list	#coq-Verif_append1-t_list
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	a	#coq-Verif_append1-a_3a_96
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	u	#coq-Verif_append1-u_3a_100
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	z	#coq-Verif_append1-z_3a_99
ref	0	nt_lseg	#coq-Verif_append1-nt_lseg
ref	0	s₁	#coq-Verif_append1-s1_3a_94
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	s₂	#coq-Verif_append1-s2_3a_95
ref	0	x	#coq-Verif_append1-x_3a_97
ref	0	z	#coq-Verif_append1-z_3a_99
ref	0	t_list	#coq-Verif_append1-t_list
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	a	#coq-Verif_append1-a_3a_96
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	u	#coq-Verif_append1-u_3a_100
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	z	#coq-Verif_append1-z_3a_99
"#

/-- Links of the Coq block `(links := 29)`. -/
def b29 : String := r#"
def	0	nt_lseg_list	coq-Verif_append1-nt_lseg_list
def	0	s₁	coq-Verif_append1-s1_3a_101
def	0	s₂	coq-Verif_append1-s2_3a_102
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
def	0	x	coq-Verif_append1-x_3a_103
def	0	y	coq-Verif_append1-y_3a_104
ref	0	nt_lseg	#coq-Verif_append1-nt_lseg
ref	0	s₁	#coq-Verif_append1-s1_3a_101
ref	0	x	#coq-Verif_append1-x_3a_103
ref	0	y	#coq-Verif_append1-y_3a_104
ref	0	listrep	#coq-Verif_append1-listrep
ref	0	s₂	#coq-Verif_append1-s2_3a_102
ref	0	y	#coq-Verif_append1-y_3a_104
ref	0	listrep	#coq-Verif_append1-listrep
ref	0	s₁	#coq-Verif_append1-s1_3a_101
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	s₂	#coq-Verif_append1-s2_3a_102
ref	0	x	#coq-Verif_append1-x_3a_103
"#

/-- Links of the Coq block `(links := 30)`. -/
def b30 : String := r#"
def	0	body_append_alter1	coq-Verif_append1-body_append_alter1
ref	0	Vprog	#coq-Verif_append1-Vprog
ref	0	Gprog	#coq-Verif_append1-Gprog
ref	0	append_spec	#coq-Verif_append1-append_spec
ref	0	listrep_null	#coq-Verif_append1-listrep_null
ref	0	listrep_nonnull	#coq-Verif_append1-listrep_nonnull
"#

end VC.Verif_append1.CoqLinks

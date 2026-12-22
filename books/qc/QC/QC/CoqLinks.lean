/-!
The identifier links of the Coq blocks of `QC.QC`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace QC.QC.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
def	0	GMonadDef	coq-QC-GMonadDef
def	0	GMonad	coq-QC-GMonad
ref	0	GMonadDef	#coq-QC-GMonadDef
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	DefineG	coq-QC-DefineG
def	0	G	coq-QC-DefineG_2e_G
def	0	A	coq-QC-A_3a_1
def	0	MkG	coq-QC-DefineG_2e_MkG
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	A	#coq-QC-A_3a_1
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	G	@QC
ref	0	A	#coq-QC-A_3a_1
ref	0	MkG	#coq-QC-DefineG_2e_MkG
ref	0	DefineG	#coq-QC-DefineG
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	color	coq-QC-color
def	0	Red	coq-QC-Red
def	0	Green	coq-QC-Green
def	0	Blue	coq-QC-Blue
def	0	Yellow	coq-QC-Yellow
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	show_color	coq-QC-show_color
ref	0	color	#coq-QC-color
def	0	c	coq-QC-c_3a_6
ref	0	c	#coq-QC-c_3a_6
ref	0	Red	#coq-QC-Red
ref	0	Green	#coq-QC-Green
ref	0	Blue	#coq-QC-Blue
ref	0	Yellow	#coq-QC-Yellow
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	genColor'	coq-QC-genColor_27_
ref	0	color	#coq-QC-color
ref	0	Red	#coq-QC-Red
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	Red	#coq-QC-Red
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	Green	#coq-QC-Green
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	Blue	#coq-QC-Blue
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	Yellow	#coq-QC-Yellow
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	genColor	coq-QC-genColor
ref	0	color	#coq-QC-color
ref	0	Red	#coq-QC-Red
ref	0	Green	#coq-QC-Green
ref	0	Blue	#coq-QC-Blue
ref	0	Yellow	#coq-QC-Yellow
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	Tree	coq-QC-Tree
def	0	A	coq-QC-A_3a_8
def	0	Leaf	coq-QC-Leaf
ref	0	Tree	@QC
ref	0	A	#coq-QC-A_3a_8
def	0	Node	coq-QC-Node
ref	0	A	#coq-QC-A_3a_8
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Tree	@QC
ref	0	A	#coq-QC-A_3a_8
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Tree	@QC
ref	0	A	#coq-QC-A_3a_8
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Tree	@QC
ref	0	A	#coq-QC-A_3a_8
ref	0	Leaf	#coq-QC-Leaf
ref	0	Node	#coq-QC-Node
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	showTree	coq-QC-showTree
def	0	A	coq-QC-A_3a_11
def	0	_	coq-QC-H_3a_12
ref	0	A	#coq-QC-A_3a_11
ref	0	Tree	#coq-QC-Tree
ref	0	A	#coq-QC-A_3a_11
def	0	aux	coq-QC-aux_3a_16
def	0	t	coq-QC-t_3a_13
ref	0	t	#coq-QC-t_3a_13
ref	0	Leaf	#coq-QC-Leaf
ref	0	Node	#coq-QC-Node
ref	0	++	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#169ad156fbc6036a53a0338819a2b301
ref	0	++	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#169ad156fbc6036a53a0338819a2b301
ref	0	++	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#169ad156fbc6036a53a0338819a2b301
ref	0	aux	@QC
ref	0	++	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#169ad156fbc6036a53a0338819a2b301
ref	0	++	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#169ad156fbc6036a53a0338819a2b301
ref	0	aux	@QC
ref	0	++	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#169ad156fbc6036a53a0338819a2b301
ref	0	aux	#coq-QC-aux_3a_16
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	genTreeSized	coq-QC-genTreeSized
def	0	A	coq-QC-A_3a_17
def	0	sz	coq-QC-sz_3a_18
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	g	coq-QC-g_3a_19
ref	0	A	#coq-QC-A_3a_17
ref	0	Tree	#coq-QC-Tree
ref	0	A	#coq-QC-A_3a_17
ref	0	sz	#coq-QC-sz_3a_18
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
ref	0	Leaf	#coq-QC-Leaf
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	Leaf	#coq-QC-Leaf
ref	0	Node	#coq-QC-Node
ref	0	g	#coq-QC-g_3a_19
ref	0	genTreeSized	@QC
ref	0	g	#coq-QC-g_3a_19
ref	0	genTreeSized	@QC
ref	0	g	#coq-QC-g_3a_19
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	genTreeSized'	coq-QC-genTreeSized_27_
def	0	A	coq-QC-A_3a_22
def	0	sz	coq-QC-sz_3a_23
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	g	coq-QC-g_3a_24
ref	0	A	#coq-QC-A_3a_22
ref	0	Tree	#coq-QC-Tree
ref	0	A	#coq-QC-A_3a_22
ref	0	sz	#coq-QC-sz_3a_23
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
ref	0	Leaf	#coq-QC-Leaf
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	Leaf	#coq-QC-Leaf
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	sz	#coq-QC-sz_3a_23
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	Node	#coq-QC-Node
ref	0	g	#coq-QC-g_3a_24
ref	0	genTreeSized'	@QC
ref	0	g	#coq-QC-g_3a_24
ref	0	genTreeSized'	@QC
ref	0	g	#coq-QC-g_3a_24
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
def	0	mirror	coq-QC-mirror
def	0	A	coq-QC-A_3a_27
def	0	t	coq-QC-t_3a_28
ref	0	Tree	#coq-QC-Tree
ref	0	A	#coq-QC-A_3a_27
ref	0	Tree	#coq-QC-Tree
ref	0	A	#coq-QC-A_3a_27
ref	0	t	#coq-QC-t_3a_28
ref	0	Leaf	#coq-QC-Leaf
ref	0	Leaf	#coq-QC-Leaf
ref	0	Node	#coq-QC-Node
ref	0	Node	#coq-QC-Node
ref	0	mirror	@QC
ref	0	mirror	@QC
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	eq_dec_tree	coq-QC-eq_dec_tree
def	0	t₁	coq-QC-t1_3a_31
def	0	t₂	coq-QC-t2_3a_32
ref	0	Tree	#coq-QC-Tree
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	t₁	#coq-QC-t1_3a_31
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	t₂	#coq-QC-t2_3a_32
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	mirrorP	coq-QC-mirrorP
def	0	t	coq-QC-t_3a_33
ref	0	Tree	#coq-QC-Tree
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	mirror	#coq-QC-mirror
ref	0	mirror	#coq-QC-mirror
ref	0	t	#coq-QC-t_3a_33
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	t	#coq-QC-t_3a_33
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
def	0	CheckerPlayground1	coq-QC-CheckerPlayground1
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
def	0	Result	coq-QC-CheckerPlayground1_2e_Result
def	0	Success	coq-QC-CheckerPlayground1_2e_Success
def	0	Failure	coq-QC-CheckerPlayground1_2e_Failure
def	0	showResult	coq-QC-CheckerPlayground1_2e_showResult
ref	0	Result	#coq-QC-CheckerPlayground1_2e_Result
def	0	r	coq-QC-r_3a_36
ref	0	r	#coq-QC-r_3a_36
ref	0	Success	#coq-QC-CheckerPlayground1_2e_Success
ref	0	Failure	#coq-QC-CheckerPlayground1_2e_Failure
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
def	0	Checker	coq-QC-CheckerPlayground1_2e_Checker
ref	0	Result	#coq-QC-CheckerPlayground1_2e_Result
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
def	0	Checkable	coq-QC-CheckerPlayground1_2e_Checkable
def	0	A	coq-QC-A_3a_38
def	0	checker	coq-QC-CheckerPlayground1_2e_checker
ref	0	A	#coq-QC-A_3a_38
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Checker	#coq-QC-CheckerPlayground1_2e_Checker
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
def	0	checkableBool	coq-QC-CheckerPlayground1_2e_checkableBool
ref	0	Checkable	#coq-QC-CheckerPlayground1_2e_Checkable
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
ref	0	checker	#coq-QC-CheckerPlayground1_2e_checker
def	0	b	coq-QC-b_3a_41
ref	0	b	#coq-QC-b_3a_41
ref	0	Success	#coq-QC-CheckerPlayground1_2e_Success
ref	0	Failure	#coq-QC-CheckerPlayground1_2e_Failure
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
ref	0	CheckerPlayground1	#coq-QC-CheckerPlayground1
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
def	0	CheckerPlayground2	coq-QC-CheckerPlayground2
ref	0	CheckerPlayground1	#coq-QC-CheckerPlayground1
def	0	checkableDec	coq-QC-CheckerPlayground2_2e_checkableDec
def	0	P	coq-QC-P_3a_42
def	0	Dec	coq-QC-H_3a_43
ref	0	Checkable	#coq-QC-CheckerPlayground1_2e_Checkable
ref	0	P	#coq-QC-P_3a_42
ref	0	checker	#coq-QC-CheckerPlayground1_2e_checker
def	0	p	coq-QC-p_3a_44
ref	0	Success	#coq-QC-CheckerPlayground1_2e_Success
ref	0	Failure	#coq-QC-CheckerPlayground1_2e_Failure
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
def	0	c₁	coq-QC-CheckerPlayground2_2e_c1
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	c₂	coq-QC-CheckerPlayground2_2e_c2
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	CheckerPlayground2	#coq-QC-CheckerPlayground2
"#

/-- Links of the Coq block `(links := 22)`. -/
def b22 : String := r#"
def	0	CheckerPlayground3	coq-QC-CheckerPlayground3
ref	0	CheckerPlayground2	#coq-QC-CheckerPlayground2
"#

/-- Links of the Coq block `(links := 23)`. -/
def b23 : String := r#"
def	0	forAll	coq-QC-CheckerPlayground3_2e_forAll
def	0	A	coq-QC-A_3a_49
def	0	B	coq-QC-B_3a_50
def	0	Checkable	coq-QC-H_3a_51
def	0	g	coq-QC-g_3a_52
ref	0	A	#coq-QC-A_3a_49
def	0	f	coq-QC-f_3a_53
ref	0	A	#coq-QC-A_3a_49
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	B	#coq-QC-B_3a_50
ref	0	Checker	#coq-QC-CheckerPlayground1_2e_Checker
def	0	a	coq-QC-a_3a_54
ref	0	g	#coq-QC-g_3a_52
ref	0	checker	#coq-QC-CheckerPlayground1_2e_checker
ref	0	f	#coq-QC-f_3a_53
ref	0	a	#coq-QC-a_3a_54
ref	0	CheckerPlayground3	#coq-QC-CheckerPlayground3
"#

/-- Links of the Coq block `(links := 24)`. -/
def b24 : String := r#"
def	0	isRed	coq-QC-isRed
def	0	c	coq-QC-c_3a_55
ref	0	c	#coq-QC-c_3a_55
ref	0	Red	#coq-QC-Red
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
"#

/-- Links of the Coq block `(links := 25)`. -/
def b25 : String := r#"
def	0	faultyMirrorP	coq-QC-faultyMirrorP
def	0	t	coq-QC-t_3a_57
ref	0	Tree	#coq-QC-Tree
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	mirror	#coq-QC-mirror
ref	0	t	#coq-QC-t_3a_57
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	t	#coq-QC-t_3a_57
"#

/-- Links of the Coq block `(links := 26)`. -/
def b26 : String := r#"
def	0	CheckerPlayground4	coq-QC-CheckerPlayground4
def	0	Result	coq-QC-CheckerPlayground4_2e_Result
def	0	Success	coq-QC-CheckerPlayground4_2e_Success
ref	0	Result	@QC
def	0	Failure	coq-QC-CheckerPlayground4_2e_Failure
def	0	A	coq-QC-A_3a_60
def	0	Show	coq-QC-H_3a_61
ref	1	A	#coq-QC-A_3a_60
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Result	@QC
def	0	showResult	coq-QC-CheckerPlayground4_2e_showResult
ref	0	Result	#coq-QC-CheckerPlayground4_2e_Result
def	0	r	coq-QC-r_3a_62
ref	0	r	#coq-QC-r_3a_62
ref	0	Success	#coq-QC-CheckerPlayground4_2e_Success
ref	0	Failure	#coq-QC-CheckerPlayground4_2e_Failure
ref	0	++	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#169ad156fbc6036a53a0338819a2b301
def	0	Checker	coq-QC-CheckerPlayground4_2e_Checker
ref	0	Result	#coq-QC-CheckerPlayground4_2e_Result
def	0	Checkable	coq-QC-CheckerPlayground4_2e_Checkable
def	0	A	coq-QC-A_3a_64
def	0	checker	coq-QC-CheckerPlayground4_2e_checker
ref	0	A	#coq-QC-A_3a_64
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Checker	#coq-QC-CheckerPlayground4_2e_Checker
def	0	showUnit	coq-QC-CheckerPlayground4_2e_showUnit
ref	0	unit	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#unit
def	0	u	coq-QC-u_3a_67
"#

/-- Links of the Coq block `(links := 27)`. -/
def b27 : String := r#"
def	0	checkableBool	coq-QC-CheckerPlayground4_2e_checkableBool
ref	0	Checkable	#coq-QC-CheckerPlayground4_2e_Checkable
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
ref	0	checker	#coq-QC-CheckerPlayground4_2e_checker
def	0	b	coq-QC-b_3a_68
ref	0	b	#coq-QC-b_3a_68
ref	0	Success	#coq-QC-CheckerPlayground4_2e_Success
ref	0	Failure	#coq-QC-CheckerPlayground4_2e_Failure
ref	0	tt	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#tt
def	0	checkableDec	coq-QC-CheckerPlayground4_2e_checkableDec
def	0	P	coq-QC-P_3a_69
def	0	Dec	coq-QC-H_3a_70
ref	0	Checkable	#coq-QC-CheckerPlayground4_2e_Checkable
ref	0	P	#coq-QC-P_3a_69
ref	0	checker	#coq-QC-CheckerPlayground4_2e_checker
def	0	p	coq-QC-p_3a_71
ref	0	Success	#coq-QC-CheckerPlayground4_2e_Success
ref	0	Failure	#coq-QC-CheckerPlayground4_2e_Failure
ref	0	tt	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#tt
"#

/-- Links of the Coq block `(links := 28)`. -/
def b28 : String := r#"
def	0	forAll	coq-QC-CheckerPlayground4_2e_forAll
def	0	A	coq-QC-A_3a_72
def	0	B	coq-QC-B_3a_73
def	0	Show	coq-QC-H_3a_74
def	0	Checkable	coq-QC-H0_3a_75
def	0	g	coq-QC-g_3a_76
ref	0	A	#coq-QC-A_3a_72
def	0	f	coq-QC-f_3a_77
ref	0	A	#coq-QC-A_3a_72
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	B	#coq-QC-B_3a_73
ref	0	Checker	#coq-QC-CheckerPlayground4_2e_Checker
def	0	a	coq-QC-a_3a_78
ref	0	g	#coq-QC-g_3a_76
def	0	r	coq-QC-r_3a_79
ref	0	checker	#coq-QC-CheckerPlayground4_2e_checker
ref	0	f	#coq-QC-f_3a_77
ref	0	a	#coq-QC-a_3a_78
ref	0	r	#coq-QC-r_3a_79
ref	0	Success	#coq-QC-CheckerPlayground4_2e_Success
ref	0	Success	#coq-QC-CheckerPlayground4_2e_Success
ref	0	Failure	#coq-QC-CheckerPlayground4_2e_Failure
ref	0	Failure	#coq-QC-CheckerPlayground4_2e_Failure
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	a	#coq-QC-a_3a_78
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
"#

/-- Links of the Coq block `(links := 29)`. -/
def b29 : String := r#"
ref	0	CheckerPlayground4	#coq-QC-CheckerPlayground4
"#

/-- Links of the Coq block `(links := 30)`. -/
def b30 : String := r#"
def	0	shrinkColor	coq-QC-shrinkColor
ref	0	color	#coq-QC-color
def	0	c	coq-QC-c_3a_81
ref	0	c	#coq-QC-c_3a_81
ref	0	Red	#coq-QC-Red
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	Green	#coq-QC-Green
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	Red	#coq-QC-Red
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	Blue	#coq-QC-Blue
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	Red	#coq-QC-Red
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	Green	#coq-QC-Green
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	Yellow	#coq-QC-Yellow
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	Red	#coq-QC-Red
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	Green	#coq-QC-Green
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	Blue	#coq-QC-Blue
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
"#

/-- Links of the Coq block `(links := 31)`. -/
def b31 : String := r#"
def	0	shrinkTreeAux	coq-QC-shrinkTreeAux
def	0	A	coq-QC-A_3a_83
def	0	s	coq-QC-s_3a_84
ref	0	A	#coq-QC-A_3a_83
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	A	#coq-QC-A_3a_83
def	0	t	coq-QC-t_3a_85
ref	0	Tree	#coq-QC-Tree
ref	0	A	#coq-QC-A_3a_83
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	Tree	#coq-QC-Tree
ref	0	A	#coq-QC-A_3a_83
ref	0	t	#coq-QC-t_3a_85
ref	0	Leaf	#coq-QC-Leaf
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	Node	#coq-QC-Node
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	map	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#map
def	0	x'	coq-QC-x_27__3a_88
ref	0	Node	#coq-QC-Node
ref	0	x'	#coq-QC-x_27__3a_88
ref	0	s	#coq-QC-s_3a_84
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	map	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#map
def	0	l'	coq-QC-l_27__3a_89
ref	0	Node	#coq-QC-Node
ref	0	l'	#coq-QC-l_27__3a_89
ref	0	shrinkTreeAux	@QC
ref	0	s	#coq-QC-s_3a_84
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	map	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#map
def	0	r'	coq-QC-r_27__3a_90
ref	0	Node	#coq-QC-Node
ref	0	r'	#coq-QC-r_27__3a_90
ref	0	shrinkTreeAux	@QC
ref	0	s	#coq-QC-s_3a_84
def	0	shrinkTree	coq-QC-shrinkTree
def	0	A	coq-QC-A_3a_91
def	0	Shrink	coq-QC-H_3a_92
ref	0	Tree	#coq-QC-Tree
ref	0	A	#coq-QC-A_3a_91
def	0	x	coq-QC-x_3a_93
ref	0	shrinkTreeAux	#coq-QC-shrinkTreeAux
ref	0	x	#coq-QC-x_3a_93
"#

/-- Links of the Coq block `(links := 32)`. -/
def b32 : String := r#"
def	0	TernaryTree	coq-QC-TernaryTree
def	0	A	coq-QC-A_3a_94
def	0	TLeaf	coq-QC-TLeaf
ref	0	TernaryTree	@QC
ref	0	A	#coq-QC-A_3a_94
def	0	TNode	coq-QC-TNode
ref	0	A	#coq-QC-A_3a_94
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	TernaryTree	@QC
ref	0	A	#coq-QC-A_3a_94
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	TernaryTree	@QC
ref	0	A	#coq-QC-A_3a_94
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	TernaryTree	@QC
ref	0	A	#coq-QC-A_3a_94
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	TernaryTree	@QC
ref	0	A	#coq-QC-A_3a_94
ref	0	TLeaf	#coq-QC-TLeaf
ref	0	TNode	#coq-QC-TNode
"#

/-- Links of the Coq block `(links := 33)`. -/
def b33 : String := r#"
def	0	tern_mirror	coq-QC-tern_mirror
def	0	A	coq-QC-A_3a_97
def	0	t	coq-QC-t_3a_98
ref	0	TernaryTree	#coq-QC-TernaryTree
ref	0	A	#coq-QC-A_3a_97
ref	0	TernaryTree	#coq-QC-TernaryTree
ref	0	A	#coq-QC-A_3a_97
ref	0	t	#coq-QC-t_3a_98
ref	0	TLeaf	#coq-QC-TLeaf
ref	0	TLeaf	#coq-QC-TLeaf
ref	0	TNode	#coq-QC-TNode
ref	0	TNode	#coq-QC-TNode
ref	0	tern_mirror	@QC
ref	0	tern_mirror	@QC
"#

/-- Links of the Coq block `(links := 34)`. -/
def b34 : String := r#"
def	0	direction	coq-QC-direction
def	0	Left	coq-QC-Left
def	0	Middle	coq-QC-Middle
def	0	Right	coq-QC-Right
"#

/-- Links of the Coq block `(links := 35)`. -/
def b35 : String := r#"
def	0	traverse_node	coq-QC-traverse_node
def	0	A	coq-QC-A_3a_103
def	0	t	coq-QC-t_3a_104
ref	0	direction	#coq-QC-direction
def	0	l	coq-QC-l_3a_105
def	0	m	coq-QC-m_3a_106
def	0	r	coq-QC-r_3a_107
ref	0	TernaryTree	#coq-QC-TernaryTree
ref	0	A	#coq-QC-A_3a_103
ref	0	t	#coq-QC-t_3a_104
ref	0	Left	#coq-QC-Left
ref	0	l	#coq-QC-l_3a_105
ref	0	Middle	#coq-QC-Middle
ref	0	m	#coq-QC-m_3a_106
ref	0	Right	#coq-QC-Right
ref	0	r	#coq-QC-r_3a_107
"#

/-- Links of the Coq block `(links := 36)`. -/
def b36 : String := r#"
def	0	path	coq-QC-path
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	direction	#coq-QC-direction
"#

/-- Links of the Coq block `(links := 37)`. -/
def b37 : String := r#"
def	0	traverse_path	coq-QC-traverse_path
def	0	A	coq-QC-A_3a_109
def	0	p	coq-QC-p_3a_110
ref	0	path	#coq-QC-path
def	0	t	coq-QC-t_3a_111
ref	0	TernaryTree	#coq-QC-TernaryTree
ref	0	A	#coq-QC-A_3a_109
ref	0	t	#coq-QC-t_3a_111
ref	0	TLeaf	#coq-QC-TLeaf
ref	0	TLeaf	#coq-QC-TLeaf
ref	0	TNode	#coq-QC-TNode
ref	0	p	#coq-QC-p_3a_110
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	traverse_path	@QC
ref	0	traverse_node	#coq-QC-traverse_node
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	t	#coq-QC-t_3a_111
"#

/-- Links of the Coq block `(links := 38)`. -/
def b38 : String := r#"
def	0	path_mirror	coq-QC-path_mirror
ref	0	map	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#map
def	0	t	coq-QC-t_3a_115
ref	0	t	#coq-QC-t_3a_115
ref	0	Left	#coq-QC-Left
ref	0	Right	#coq-QC-Right
ref	0	Right	#coq-QC-Right
ref	0	Left	#coq-QC-Left
ref	0	t	#coq-QC-t_3a_115
"#

/-- Links of the Coq block `(links := 39)`. -/
def b39 : String := r#"
def	0	eq_dec_tern_tree	coq-QC-eq_dec_tern_tree
def	0	t₁	coq-QC-t1_3a_117
def	0	t₂	coq-QC-t2_3a_118
ref	0	TernaryTree	#coq-QC-TernaryTree
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	t₁	#coq-QC-t1_3a_117
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	t₂	#coq-QC-t2_3a_118
"#

/-- Links of the Coq block `(links := 40)`. -/
def b40 : String := r#"
def	0	tern_mirror_path_flip	coq-QC-tern_mirror_path_flip
def	0	t	coq-QC-t_3a_119
ref	0	TernaryTree	#coq-QC-TernaryTree
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	p	coq-QC-p_3a_120
ref	0	path	#coq-QC-path
ref	0	traverse_path	#coq-QC-traverse_path
ref	0	p	#coq-QC-p_3a_120
ref	0	t	#coq-QC-t_3a_119
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	tern_mirror	#coq-QC-tern_mirror
ref	0	traverse_path	#coq-QC-traverse_path
ref	0	path_mirror	#coq-QC-path_mirror
ref	0	p	#coq-QC-p_3a_120
ref	0	tern_mirror	#coq-QC-tern_mirror
ref	0	t	#coq-QC-t_3a_119
"#

/-- Links of the Coq block `(links := 41)`. -/
def b41 : String := r#"
def	0	showDirection	coq-QC-showDirection
ref	0	direction	#coq-QC-direction
def	0	x	coq-QC-x_3a_121
ref	0	x	#coq-QC-x_3a_121
ref	0	Left	#coq-QC-Left
ref	0	Middle	#coq-QC-Middle
ref	0	Right	#coq-QC-Right
def	0	genDirection	coq-QC-genDirection
ref	0	direction	#coq-QC-direction
ref	0	Left	#coq-QC-Left
ref	0	Middle	#coq-QC-Middle
ref	0	Right	#coq-QC-Right
def	0	shrinkDirection	coq-QC-shrinkDirection
ref	0	direction	#coq-QC-direction
def	0	d	coq-QC-d_3a_123
ref	0	d	#coq-QC-d_3a_123
ref	0	Left	#coq-QC-Left
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	Right	#coq-QC-Right
ref	0	Middle	#coq-QC-Middle
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	Left	#coq-QC-Left
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
"#

/-- Links of the Coq block `(links := 42)`. -/
def b42 : String := r#"
def	0	showPath	coq-QC-showPath
ref	0	path	#coq-QC-path
def	0	genPath	coq-QC-genPath
ref	0	path	#coq-QC-path
ref	0	genDirection	#coq-QC-genDirection
def	0	shrinkPath	coq-QC-shrinkPath
ref	0	path	#coq-QC-path
"#

/-- Links of the Coq block `(links := 43)`. -/
def b43 : String := r#"
def	0	DefineGen	coq-QC-DefineGen
def	0	Gen	coq-QC-DefineGen_2e_Gen
def	0	A	coq-QC-A_3a_125
def	0	arbitrary	coq-QC-DefineGen_2e_arbitrary
ref	0	A	#coq-QC-A_3a_125
ref	0	DefineGen	#coq-QC-DefineGen
"#

/-- Links of the Coq block `(links := 44)`. -/
def b44 : String := r#"
def	0	gen_color	coq-QC-gen_color
ref	0	color	#coq-QC-color
ref	0	genColor	#coq-QC-genColor
"#

/-- Links of the Coq block `(links := 45)`. -/
def b45 : String := r#"
def	0	DefineArbitrary	coq-QC-DefineArbitrary
ref	0	DefineGen	#coq-QC-DefineGen
def	0	Arbitrary	coq-QC-DefineArbitrary_2e_Arbitrary
def	0	A	coq-QC-A_3a_128
def	0	Gen	coq-QC-H_3a_129
def	0	Shrink	coq-QC-H0_3a_130
"#

/-- Links of the Coq block `(links := 46)`. -/
def b46 : String := r#"
ref	0	DefineArbitrary	#coq-QC-DefineArbitrary
"#

/-- Links of the Coq block `(links := 47)`. -/
def b47 : String := r#"
def	0	every_color_is_red	coq-QC-every_color_is_red
def	0	c	coq-QC-c_3a_132
ref	0	c	#coq-QC-c_3a_132
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Red	#coq-QC-Red
"#

/-- Links of the Coq block `(links := 48)`. -/
def b48 : String := r#"
def	0	eq_dec_color	coq-QC-eq_dec_color
def	0	x	coq-QC-x_3a_135
def	0	y	coq-QC-y_3a_136
ref	0	color	#coq-QC-color
ref	0	x	#coq-QC-x_3a_135
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y	#coq-QC-y_3a_136
"#

/-- Links of the Coq block `(links := 49)`. -/
def b49 : String := r#"
def	0	DefineSized	coq-QC-DefineSized
ref	0	DefineG	#coq-QC-DefineG
def	0	sized	coq-QC-DefineSized_2e_sized
def	0	A	coq-QC-A_3a_137
def	0	f	coq-QC-f_3a_138
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	G	#coq-QC-DefineG_2e_G
ref	0	A	#coq-QC-A_3a_137
ref	0	G	#coq-QC-DefineG_2e_G
ref	0	A	#coq-QC-A_3a_137
ref	0	MkG	#coq-QC-DefineG_2e_MkG
def	0	n	coq-QC-n_3a_139
def	0	r	coq-QC-r_3a_140
ref	0	f	#coq-QC-f_3a_138
ref	0	n	#coq-QC-n_3a_139
ref	0	MkG	#coq-QC-DefineG_2e_MkG
ref	0	n	#coq-QC-n_3a_139
ref	0	r	#coq-QC-r_3a_140
ref	0	DefineSized	#coq-QC-DefineSized
"#

/-- Links of the Coq block `(links := 50)`. -/
def b50 : String := r#"
def	0	DefineGenSized	coq-QC-DefineGenSized
def	0	GenSized	coq-QC-DefineGenSized_2e_GenSized
def	0	A	coq-QC-A_3a_141
def	0	arbitrarySized	coq-QC-DefineGenSized_2e_arbitrarySized
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	A	#coq-QC-A_3a_141
"#

/-- Links of the Coq block `(links := 51)`. -/
def b51 : String := r#"
def	0	GenOfGenSized	coq-QC-DefineGenSized_2e_GenOfGenSized
def	0	A	coq-QC-A_3a_144
def	0	GenSized	coq-QC-H_3a_145
ref	1	A	#coq-QC-A_3a_144
ref	0	arbitrarySized	#coq-QC-DefineGenSized_2e_arbitrarySized
ref	0	DefineGenSized	#coq-QC-DefineGenSized
"#

/-- Links of the Coq block `(links := 52)`. -/
def b52 : String := r#"
def	0	genTree	coq-QC-genTree
def	0	A	coq-QC-A_3a_146
def	0	Gen	coq-QC-H_3a_147
ref	0	Tree	#coq-QC-Tree
ref	0	A	#coq-QC-A_3a_146
def	0	n	coq-QC-n_3a_148
ref	0	genTreeSized'	#coq-QC-genTreeSized_27_
ref	0	n	#coq-QC-n_3a_148
"#

/-- Links of the Coq block `(links := 53)`. -/
def b53 : String := r#"
def	0	size	coq-QC-size
def	0	A	coq-QC-A_3a_178
def	0	t	coq-QC-t_3a_179
ref	0	Tree	#coq-QC-Tree
ref	0	A	#coq-QC-A_3a_178
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	t	#coq-QC-t_3a_179
ref	0	Leaf	#coq-QC-Leaf
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
ref	0	Node	#coq-QC-Node
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	size	@QC
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	size	@QC
"#

/-- Links of the Coq block `(links := 54)`. -/
def b54 : String := r#"
def	0	treeProp	coq-QC-treeProp
def	0	g	coq-QC-g_3a_182
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Tree	#coq-QC-Tree
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	n	coq-QC-n_3a_183
ref	0	g	#coq-QC-g_3a_182
ref	0	n	#coq-QC-n_3a_183
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	n	#coq-QC-n_3a_183
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
def	0	t	coq-QC-t_3a_184
ref	0	size	#coq-QC-size
ref	0	t	#coq-QC-t_3a_184
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
"#

/-- Links of the Coq block `(links := 55)`. -/
def b55 : String := r#"
def	0	sorted	coq-QC-sorted
def	0	l	coq-QC-l_3a_185
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	l	#coq-QC-l_3a_185
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::bool_scope:x_'&&'_x
ref	0	<=?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::bool_scope:x_'&&'_x
ref	0	&&	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::bool_scope:x_'&&'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::bool_scope:x_'&&'_x
ref	0	sorted	@QC
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::bool_scope:x_'&&'_x
def	0	insert	coq-QC-insert
def	0	x	coq-QC-x_3a_189
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	l	coq-QC-l_3a_190
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	l	#coq-QC-l_3a_190
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	x	#coq-QC-x_3a_189
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	x	#coq-QC-x_3a_189
ref	0	<=?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	x	#coq-QC-x_3a_189
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	l	#coq-QC-l_3a_190
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	insert	@QC
ref	0	x	#coq-QC-x_3a_189
"#

/-- Links of the Coq block `(links := 56)`. -/
def b56 : String := r#"
def	0	insert_spec	coq-QC-insert_spec
def	0	x	coq-QC-x_3a_193
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	l	coq-QC-l_3a_194
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	sorted	#coq-QC-sorted
ref	0	l	#coq-QC-l_3a_194
ref	0	sorted	#coq-QC-sorted
ref	0	insert	#coq-QC-insert
ref	0	x	#coq-QC-x_3a_193
ref	0	l	#coq-QC-l_3a_194
def	0	test_insert_spec	coq-QC-test_insert_spec
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
def	0	x	coq-QC-x_3a_195
ref	2	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
def	0	l	coq-QC-l_3a_196
ref	0	insert_spec	#coq-QC-insert_spec
ref	0	x	#coq-QC-x_3a_195
ref	0	l	#coq-QC-l_3a_196
"#

/-- Links of the Coq block `(links := 57)`. -/
def b57 : String := r#"
def	0	insert_spec'	coq-QC-insert_spec_27_
def	0	x	coq-QC-x_3a_197
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	l	coq-QC-l_3a_198
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	List.length	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#length
ref	0	l	#coq-QC-l_3a_198
ref	0	insert_spec	#coq-QC-insert_spec
ref	0	x	#coq-QC-x_3a_197
ref	0	l	#coq-QC-l_3a_198
def	0	test_insert_spec'	coq-QC-test_insert_spec_27_
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
def	0	x	coq-QC-x_3a_199
ref	2	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
def	0	l	coq-QC-l_3a_200
ref	0	insert_spec'	#coq-QC-insert_spec_27_
ref	0	x	#coq-QC-x_3a_199
ref	0	l	#coq-QC-l_3a_200
"#

/-- Links of the Coq block `(links := 58)`. -/
def b58 : String := r#"
def	0	genSortedList	coq-QC-genSortedList
def	0	low	coq-QC-low_3a_201
def	0	high	coq-QC-high_3a_202
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	size	coq-QC-size_3a_203
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	size	#coq-QC-size_3a_203
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	high	#coq-QC-high_3a_202
ref	0	<?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#6b7621b45fff0af5e2b2cbb2bc2d4e1d
ref	0	low	#coq-QC-low_3a_201
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	size	#coq-QC-size_3a_203
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
def	0	x	coq-QC-x_3a_206
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	low	#coq-QC-low_3a_201
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	high	#coq-QC-high_3a_202
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
def	0	xs	coq-QC-xs_3a_207
ref	0	genSortedList	@QC
ref	0	x	#coq-QC-x_3a_206
ref	0	high	#coq-QC-high_3a_202
ref	0	x	#coq-QC-x_3a_206
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	xs	#coq-QC-xs_3a_207
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
"#

/-- Links of the Coq block `(links := 59)`. -/
def b59 : String := r#"
def	0	insert_spec_sorted	coq-QC-insert_spec_sorted
def	0	x	coq-QC-x_3a_208
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	genSortedList	#coq-QC-genSortedList
def	0	l	coq-QC-l_3a_209
ref	0	insert_spec'	#coq-QC-insert_spec_27_
ref	0	x	#coq-QC-x_3a_208
ref	0	l	#coq-QC-l_3a_209
"#

/-- Links of the Coq block `(links := 60)`. -/
def b60 : String := r#"
ref	0	insert_spec_sorted	#coq-QC-insert_spec_sorted
"#

/-- Links of the Coq block `(links := 61)`. -/
def b61 : String := r#"
def	0	isBST	coq-QC-isBST
def	0	low	coq-QC-low_3a_210
def	0	high	coq-QC-high_3a_211
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	t	coq-QC-t_3a_212
ref	0	Tree	#coq-QC-Tree
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	t	#coq-QC-t_3a_212
ref	0	Leaf	#coq-QC-Leaf
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	Node	#coq-QC-Node
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::bool_scope:x_'&&'_x
ref	0	low	#coq-QC-low_3a_210
ref	0	<?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#6b7621b45fff0af5e2b2cbb2bc2d4e1d
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::bool_scope:x_'&&'_x
ref	0	&&	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::bool_scope:x_'&&'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::bool_scope:x_'&&'_x
ref	0	<?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#6b7621b45fff0af5e2b2cbb2bc2d4e1d
ref	0	high	#coq-QC-high_3a_211
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::bool_scope:x_'&&'_x
ref	0	&&	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::bool_scope:x_'&&'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::bool_scope:x_'&&'_x
ref	0	isBST	@QC
ref	0	low	#coq-QC-low_3a_210
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::bool_scope:x_'&&'_x
ref	0	&&	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::bool_scope:x_'&&'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::bool_scope:x_'&&'_x
ref	0	isBST	@QC
ref	0	high	#coq-QC-high_3a_211
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::bool_scope:x_'&&'_x
"#

/-- Links of the Coq block `(links := 62)`. -/
def b62 : String := r#"
def	0	insertBST	coq-QC-insertBST
def	0	x	coq-QC-x_3a_215
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	t	coq-QC-t_3a_216
ref	0	Tree	#coq-QC-Tree
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	t	#coq-QC-t_3a_216
ref	0	Leaf	#coq-QC-Leaf
ref	0	Node	#coq-QC-Node
ref	0	x	#coq-QC-x_3a_215
ref	0	Leaf	#coq-QC-Leaf
ref	0	Leaf	#coq-QC-Leaf
ref	0	Node	#coq-QC-Node
ref	1	x	#coq-QC-x_3a_215
ref	0	<?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#6b7621b45fff0af5e2b2cbb2bc2d4e1d
ref	0	Node	#coq-QC-Node
ref	0	insertBST	@QC
ref	0	x	#coq-QC-x_3a_215
ref	0	Node	#coq-QC-Node
ref	0	insertBST	@QC
ref	0	x	#coq-QC-x_3a_215
"#

/-- Links of the Coq block `(links := 63)`. -/
def b63 : String := r#"
def	0	insertBST_spec	coq-QC-insertBST_spec
def	0	low	coq-QC-low_3a_219
def	0	high	coq-QC-high_3a_220
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	x	coq-QC-x_3a_221
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	t	coq-QC-t_3a_222
ref	0	Tree	#coq-QC-Tree
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	low	#coq-QC-low_3a_219
ref	0	<?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#6b7621b45fff0af5e2b2cbb2bc2d4e1d
ref	0	x	#coq-QC-x_3a_221
ref	0	x	#coq-QC-x_3a_221
ref	0	<?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#6b7621b45fff0af5e2b2cbb2bc2d4e1d
ref	0	high	#coq-QC-high_3a_220
ref	0	isBST	#coq-QC-isBST
ref	0	low	#coq-QC-low_3a_219
ref	0	high	#coq-QC-high_3a_220
ref	0	t	#coq-QC-t_3a_222
ref	0	isBST	#coq-QC-isBST
ref	0	low	#coq-QC-low_3a_219
ref	0	high	#coq-QC-high_3a_220
ref	0	insertBST	#coq-QC-insertBST
ref	0	x	#coq-QC-x_3a_221
ref	0	t	#coq-QC-t_3a_222
"#

/-- Links of the Coq block `(links := 64)`. -/
def b64 : String := r#"
def	0	insertBST'	coq-QC-insertBST_27_
def	0	x	coq-QC-x_3a_223
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	t	coq-QC-t_3a_224
ref	0	Tree	#coq-QC-Tree
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	t	#coq-QC-t_3a_224
ref	0	Leaf	#coq-QC-Leaf
ref	0	Node	#coq-QC-Node
ref	0	x	#coq-QC-x_3a_223
ref	0	Leaf	#coq-QC-Leaf
ref	0	Leaf	#coq-QC-Leaf
ref	0	Node	#coq-QC-Node
ref	1	x	#coq-QC-x_3a_223
ref	0	<?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#6b7621b45fff0af5e2b2cbb2bc2d4e1d
ref	0	Node	#coq-QC-Node
ref	0	insertBST'	@QC
ref	0	x	#coq-QC-x_3a_223
ref	0	<?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#6b7621b45fff0af5e2b2cbb2bc2d4e1d
ref	0	x	#coq-QC-x_3a_223
ref	0	Node	#coq-QC-Node
ref	0	insertBST'	@QC
ref	0	x	#coq-QC-x_3a_223
ref	0	t	#coq-QC-t_3a_224
def	0	insertBST_spec'	coq-QC-insertBST_spec_27_
def	0	low	coq-QC-low_3a_227
def	0	high	coq-QC-high_3a_228
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	x	coq-QC-x_3a_229
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	t	coq-QC-t_3a_230
ref	0	Tree	#coq-QC-Tree
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	low	#coq-QC-low_3a_227
ref	0	<?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#6b7621b45fff0af5e2b2cbb2bc2d4e1d
ref	0	x	#coq-QC-x_3a_229
ref	0	x	#coq-QC-x_3a_229
ref	0	<?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#6b7621b45fff0af5e2b2cbb2bc2d4e1d
ref	0	high	#coq-QC-high_3a_228
ref	0	isBST	#coq-QC-isBST
ref	0	low	#coq-QC-low_3a_227
ref	0	high	#coq-QC-high_3a_228
ref	0	t	#coq-QC-t_3a_230
ref	0	isBST	#coq-QC-isBST
ref	0	low	#coq-QC-low_3a_227
ref	0	high	#coq-QC-high_3a_228
ref	0	insertBST'	#coq-QC-insertBST_27_
ref	0	x	#coq-QC-x_3a_229
ref	0	t	#coq-QC-t_3a_230
"#

end QC.QC.CoqLinks

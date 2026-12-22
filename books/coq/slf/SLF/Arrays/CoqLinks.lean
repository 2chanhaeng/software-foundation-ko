/-!
The identifier links of the Coq blocks of `SLF.Arrays`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace SLF.Arrays.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	LibSepReference	@LibSepReference
ref	0	conseq_cons'	#coq-LibSepFmap-conseq_cons_27_
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	val	#coq-LibSepReference-val
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	loc	#coq-LibSepReference-loc
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	val	#coq-LibSepReference-val
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	harray	coq-Arrays-harray
def	0	L	coq-Arrays-L_3a_1
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	val	#coq-LibSepReference-val
def	0	p	coq-Arrays-p_3a_2
ref	0	loc	#coq-LibSepReference-loc
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	val_array_make	coq-Arrays-val_array_make
ref	0	val	#coq-LibSepReference-val
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	triple_array_make	coq-Arrays-triple_array_make
def	0	n	coq-Arrays-n_3a_7
def	0	v	coq-Arrays-v_3a_8
ref	0	n	#coq-Arrays-n_3a_7
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_array_make	#coq-Arrays-val_array_make
ref	0	n	#coq-Arrays-n_3a_7
ref	0	v	#coq-Arrays-v_3a_8
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
ref	0	funloc	#coq-LibSepReference-d1e35cef49ddf53b46b670034b3362a0
def	0	p	coq-Arrays-p_3a_9
ref	0	⇒	#coq-LibSepReference-d1e35cef49ddf53b46b670034b3362a0
ref	0	harray	#coq-Arrays-harray
ref	0	v	#coq-Arrays-v_3a_8
ref	0	p	#coq-Arrays-p_3a_9
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	triple_array_make'	coq-Arrays-triple_array_make_27_
def	0	n	coq-Arrays-n_3a_14
def	0	v	coq-Arrays-v_3a_15
ref	0	n	#coq-Arrays-n_3a_14
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_array_make	#coq-Arrays-val_array_make
ref	0	n	#coq-Arrays-n_3a_14
ref	0	v	#coq-Arrays-v_3a_15
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
ref	0	funloc	#coq-LibSepReference-d1e35cef49ddf53b46b670034b3362a0
def	0	p	coq-Arrays-p_3a_16
ref	0	⇒	#coq-LibSepReference-d1e35cef49ddf53b46b670034b3362a0
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	L	coq-Arrays-L_3a_19
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	harray	#coq-Arrays-harray
ref	0	L	#coq-Arrays-L_3a_19
ref	0	p	#coq-Arrays-p_3a_16
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	n	#coq-Arrays-n_3a_14
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	L	#coq-Arrays-L_3a_19
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
def	0	i	coq-Arrays-i_3a_20
ref	0	i	#coq-Arrays-i_3a_20
ref	0	n	#coq-Arrays-n_3a_14
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	L	#coq-Arrays-L_3a_19
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	v	#coq-Arrays-v_3a_15
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	val_array_length	coq-Arrays-val_array_length
ref	0	val	#coq-LibSepReference-val
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	triple_array_length	coq-Arrays-triple_array_length
def	0	L	coq-Arrays-L_3a_25
def	0	p	coq-Arrays-p_3a_26
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_array_length	#coq-Arrays-val_array_length
ref	0	p	#coq-Arrays-p_3a_26
ref	0	harray	#coq-Arrays-harray
ref	0	L	#coq-Arrays-L_3a_25
ref	0	p	#coq-Arrays-p_3a_26
def	0	r	coq-Arrays-r_3a_27
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Arrays-r_3a_27
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	L	#coq-Arrays-L_3a_25
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	harray	#coq-Arrays-harray
ref	0	L	#coq-Arrays-L_3a_25
ref	0	p	#coq-Arrays-p_3a_26
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	val_array_get	coq-Arrays-val_array_get
ref	0	val	#coq-LibSepReference-val
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	triple_array_get	coq-Arrays-triple_array_get
def	0	L	coq-Arrays-L_3a_32
def	0	p	coq-Arrays-p_3a_33
def	0	i	coq-Arrays-i_3a_34
ref	0	i	#coq-Arrays-i_3a_34
ref	0	L	#coq-Arrays-L_3a_32
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_array_get	#coq-Arrays-val_array_get
ref	0	p	#coq-Arrays-p_3a_33
ref	0	i	#coq-Arrays-i_3a_34
ref	0	harray	#coq-Arrays-harray
ref	0	L	#coq-Arrays-L_3a_32
ref	0	p	#coq-Arrays-p_3a_33
def	0	r	coq-Arrays-r_3a_35
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Arrays-r_3a_35
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	L	#coq-Arrays-L_3a_32
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	harray	#coq-Arrays-harray
ref	0	L	#coq-Arrays-L_3a_32
ref	0	p	#coq-Arrays-p_3a_33
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	val_array_set	coq-Arrays-val_array_set
ref	0	val	#coq-LibSepReference-val
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
def	0	triple_array_set	coq-Arrays-triple_array_set
def	0	L	coq-Arrays-L_3a_40
def	0	p	coq-Arrays-p_3a_41
def	0	i	coq-Arrays-i_3a_42
def	0	v	coq-Arrays-v_3a_43
ref	0	i	#coq-Arrays-i_3a_42
ref	0	L	#coq-Arrays-L_3a_40
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_array_set	#coq-Arrays-val_array_set
ref	0	p	#coq-Arrays-p_3a_41
ref	0	i	#coq-Arrays-i_3a_42
ref	0	v	#coq-Arrays-v_3a_43
ref	0	harray	#coq-Arrays-harray
ref	0	L	#coq-Arrays-L_3a_40
ref	0	p	#coq-Arrays-p_3a_41
ref	0	harray	#coq-Arrays-harray
ref	0	v	#coq-Arrays-v_3a_43
ref	0	L	#coq-Arrays-L_3a_40
ref	0	p	#coq-Arrays-p_3a_41
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	hcell	coq-Arrays-hcell
def	0	v	coq-Arrays-v_3a_46
ref	0	val	#coq-LibSepReference-val
def	0	p	coq-Arrays-p_3a_47
ref	0	loc	#coq-LibSepReference-loc
def	0	i	coq-Arrays-i_3a_48
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	hheader	coq-Arrays-hheader
def	0	n	coq-Arrays-n_3a_51
def	0	p	coq-Arrays-p_3a_52
ref	0	loc	#coq-LibSepReference-loc
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
def	0	triple_array_length_hheader	coq-Arrays-triple_array_length_hheader
def	0	n	coq-Arrays-n_3a_55
def	0	p	coq-Arrays-p_3a_56
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_array_length	#coq-Arrays-val_array_length
ref	0	p	#coq-Arrays-p_3a_56
ref	0	hheader	#coq-Arrays-hheader
ref	0	n	#coq-Arrays-n_3a_55
ref	0	p	#coq-Arrays-p_3a_56
def	0	r	coq-Arrays-r_3a_57
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Arrays-r_3a_57
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Arrays-n_3a_55
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	hheader	#coq-Arrays-hheader
ref	0	n	#coq-Arrays-n_3a_55
ref	0	p	#coq-Arrays-p_3a_56
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
def	0	triple_array_get_hcell	coq-Arrays-triple_array_get_hcell
def	0	p	coq-Arrays-p_3a_60
def	0	i	coq-Arrays-i_3a_61
def	0	v	coq-Arrays-v_3a_62
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_array_get	#coq-Arrays-val_array_get
ref	0	p	#coq-Arrays-p_3a_60
ref	0	i	#coq-Arrays-i_3a_61
ref	0	hcell	#coq-Arrays-hcell
ref	0	v	#coq-Arrays-v_3a_62
ref	0	p	#coq-Arrays-p_3a_60
ref	0	i	#coq-Arrays-i_3a_61
def	0	r	coq-Arrays-r_3a_63
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Arrays-r_3a_63
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	v	#coq-Arrays-v_3a_62
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	hcell	#coq-Arrays-hcell
ref	0	v	#coq-Arrays-v_3a_62
ref	0	p	#coq-Arrays-p_3a_60
ref	0	i	#coq-Arrays-i_3a_61
def	0	triple_array_set_hcell	coq-Arrays-triple_array_set_hcell
def	0	p	coq-Arrays-p_3a_66
def	0	i	coq-Arrays-i_3a_67
def	0	v	coq-Arrays-v_3a_68
def	0	w	coq-Arrays-w_3a_69
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_array_set	#coq-Arrays-val_array_set
ref	0	p	#coq-Arrays-p_3a_66
ref	0	i	#coq-Arrays-i_3a_67
ref	0	v	#coq-Arrays-v_3a_68
ref	0	hcell	#coq-Arrays-hcell
ref	0	w	#coq-Arrays-w_3a_69
ref	0	p	#coq-Arrays-p_3a_66
ref	0	i	#coq-Arrays-i_3a_67
ref	0	hcell	#coq-Arrays-hcell
ref	0	v	#coq-Arrays-v_3a_68
ref	0	p	#coq-Arrays-p_3a_66
ref	0	i	#coq-Arrays-i_3a_67
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
def	0	hseg	coq-Arrays-hseg
def	0	L	coq-Arrays-L_3a_72
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	val	#coq-LibSepReference-val
def	0	p	coq-Arrays-p_3a_73
ref	0	loc	#coq-LibSepReference-loc
def	0	j	coq-Arrays-j_3a_74
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	L	#coq-Arrays-L_3a_72
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	hcell	#coq-Arrays-hcell
ref	0	p	#coq-Arrays-p_3a_73
ref	0	j	#coq-Arrays-j_3a_74
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	hseg	@Arrays
ref	0	p	#coq-Arrays-p_3a_73
ref	0	j	#coq-Arrays-j_3a_74
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	1	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
def	0	hseg_nil	coq-Arrays-hseg_nil
def	0	p	coq-Arrays-p_3a_77
def	0	j	coq-Arrays-j_3a_78
ref	0	hseg	#coq-Arrays-hseg
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	p	#coq-Arrays-p_3a_77
ref	0	j	#coq-Arrays-j_3a_78
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
def	0	hseg_one	coq-Arrays-hseg_one
def	0	v	coq-Arrays-v_3a_81
def	0	p	coq-Arrays-p_3a_82
def	0	j	coq-Arrays-j_3a_83
ref	0	hseg	#coq-Arrays-hseg
ref	0	v	#coq-Arrays-v_3a_81
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	p	#coq-Arrays-p_3a_82
ref	0	j	#coq-Arrays-j_3a_83
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	hcell	#coq-Arrays-hcell
ref	0	v	#coq-Arrays-v_3a_81
ref	0	p	#coq-Arrays-p_3a_82
ref	0	j	#coq-Arrays-j_3a_83
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
def	0	hseg_app	coq-Arrays-hseg_app
def	0	p	coq-Arrays-p_3a_86
def	0	j	coq-Arrays-j_3a_87
def	0	L₁	coq-Arrays-L1_3a_88
def	0	L₂	coq-Arrays-L2_3a_89
ref	0	hseg	#coq-Arrays-hseg
ref	0	L₁	#coq-Arrays-L1_3a_88
ref	0	L₂	#coq-Arrays-L2_3a_89
ref	0	p	#coq-Arrays-p_3a_86
ref	0	j	#coq-Arrays-j_3a_87
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	hseg	#coq-Arrays-hseg
ref	0	L₁	#coq-Arrays-L1_3a_88
ref	0	p	#coq-Arrays-p_3a_86
ref	0	j	#coq-Arrays-j_3a_87
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	hseg	#coq-Arrays-hseg
ref	0	L₂	#coq-Arrays-L2_3a_89
ref	0	p	#coq-Arrays-p_3a_86
ref	0	j	#coq-Arrays-j_3a_87
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	L₁	#coq-Arrays-L1_3a_88
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
def	0	hseg_cons	coq-Arrays-hseg_cons
def	0	v	coq-Arrays-v_3a_92
def	0	p	coq-Arrays-p_3a_93
def	0	j	coq-Arrays-j_3a_94
def	0	L	coq-Arrays-L_3a_95
ref	0	hseg	#coq-Arrays-hseg
ref	0	v	#coq-Arrays-v_3a_92
ref	0	L	#coq-Arrays-L_3a_95
ref	0	p	#coq-Arrays-p_3a_93
ref	0	j	#coq-Arrays-j_3a_94
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	hcell	#coq-Arrays-hcell
ref	0	v	#coq-Arrays-v_3a_92
ref	0	p	#coq-Arrays-p_3a_93
ref	0	j	#coq-Arrays-j_3a_94
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	hseg	#coq-Arrays-hseg
ref	0	L	#coq-Arrays-L_3a_95
ref	0	p	#coq-Arrays-p_3a_93
ref	0	j	#coq-Arrays-j_3a_94
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
def	0	hseg_last	coq-Arrays-hseg_last
def	0	v	coq-Arrays-v_3a_96
def	0	p	coq-Arrays-p_3a_97
def	0	j	coq-Arrays-j_3a_98
def	0	L	coq-Arrays-L_3a_99
ref	0	hseg	#coq-Arrays-hseg
ref	0	L	#coq-Arrays-L_3a_99
ref	0	v	#coq-Arrays-v_3a_96
ref	0	p	#coq-Arrays-p_3a_97
ref	0	j	#coq-Arrays-j_3a_98
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	hseg	#coq-Arrays-hseg
ref	0	L	#coq-Arrays-L_3a_99
ref	0	p	#coq-Arrays-p_3a_97
ref	0	j	#coq-Arrays-j_3a_98
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	hcell	#coq-Arrays-hcell
ref	0	v	#coq-Arrays-v_3a_96
ref	0	p	#coq-Arrays-p_3a_97
ref	0	j	#coq-Arrays-j_3a_98
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	L	#coq-Arrays-L_3a_99
ref	0	hseg_app	#coq-Arrays-hseg_app
ref	0	hseg_cons	#coq-Arrays-hseg_cons
ref	0	hseg_nil	#coq-Arrays-hseg_nil
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
def	0	hseg_cons_r	coq-Arrays-hseg_cons_r
def	0	L	coq-Arrays-L_3a_100
def	0	v	coq-Arrays-v_3a_101
def	0	p	coq-Arrays-p_3a_102
def	0	j₁	coq-Arrays-j1_3a_103
def	0	j₂	coq-Arrays-j2_3a_104
ref	0	j₂	#coq-Arrays-j2_3a_104
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	j₁	#coq-Arrays-j1_3a_103
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hcell	#coq-Arrays-hcell
ref	0	v	#coq-Arrays-v_3a_101
ref	0	p	#coq-Arrays-p_3a_102
ref	0	j₁	#coq-Arrays-j1_3a_103
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	hseg	#coq-Arrays-hseg
ref	0	L	#coq-Arrays-L_3a_100
ref	0	p	#coq-Arrays-p_3a_102
ref	0	j₂	#coq-Arrays-j2_3a_104
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	hseg	#coq-Arrays-hseg
ref	0	v	#coq-Arrays-v_3a_101
ref	0	L	#coq-Arrays-L_3a_100
ref	0	p	#coq-Arrays-p_3a_102
ref	0	j₁	#coq-Arrays-j1_3a_103
ref	0	hseg_cons	#coq-Arrays-hseg_cons
def	0	hseg_app_r	coq-Arrays-hseg_app_r
def	0	p	coq-Arrays-p_3a_105
def	0	L₁	coq-Arrays-L1_3a_106
def	0	L₂	coq-Arrays-L2_3a_107
def	0	j₁	coq-Arrays-j1_3a_108
def	0	j₂	coq-Arrays-j2_3a_109
ref	0	j₂	#coq-Arrays-j2_3a_109
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	j₁	#coq-Arrays-j1_3a_108
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	L₁	#coq-Arrays-L1_3a_106
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hseg	#coq-Arrays-hseg
ref	0	L₁	#coq-Arrays-L1_3a_106
ref	0	p	#coq-Arrays-p_3a_105
ref	0	j₁	#coq-Arrays-j1_3a_108
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	hseg	#coq-Arrays-hseg
ref	0	L₂	#coq-Arrays-L2_3a_107
ref	0	p	#coq-Arrays-p_3a_105
ref	0	j₂	#coq-Arrays-j2_3a_109
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	hseg	#coq-Arrays-hseg
ref	0	L₁	#coq-Arrays-L1_3a_106
ref	0	L₂	#coq-Arrays-L2_3a_107
ref	0	p	#coq-Arrays-p_3a_105
ref	0	j₁	#coq-Arrays-j1_3a_108
ref	0	hseg_app	#coq-Arrays-hseg_app
def	0	hseg_last_r	coq-Arrays-hseg_last_r
def	0	v	coq-Arrays-v_3a_110
def	0	p	coq-Arrays-p_3a_111
def	0	j	coq-Arrays-j_3a_112
def	0	L	coq-Arrays-L_3a_113
def	0	j'	coq-Arrays-j_27__3a_114
ref	0	j'	#coq-Arrays-j_27__3a_114
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	j	#coq-Arrays-j_3a_112
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	L	#coq-Arrays-L_3a_113
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hseg	#coq-Arrays-hseg
ref	0	L	#coq-Arrays-L_3a_113
ref	0	p	#coq-Arrays-p_3a_111
ref	0	j	#coq-Arrays-j_3a_112
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	hcell	#coq-Arrays-hcell
ref	0	v	#coq-Arrays-v_3a_110
ref	0	p	#coq-Arrays-p_3a_111
ref	0	j'	#coq-Arrays-j_27__3a_114
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	hseg	#coq-Arrays-hseg
ref	0	L	#coq-Arrays-L_3a_113
ref	0	v	#coq-Arrays-v_3a_110
ref	0	p	#coq-Arrays-p_3a_111
ref	0	j	#coq-Arrays-j_3a_112
ref	0	hseg_last	#coq-Arrays-hseg_last
"#

/-- Links of the Coq block `(links := 22)`. -/
def b22 : String := r#"
def	0	triple_array_make_hseg	coq-Arrays-triple_array_make_hseg
def	0	n	coq-Arrays-n_3a_115
def	0	v	coq-Arrays-v_3a_116
ref	0	n	#coq-Arrays-n_3a_115
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_array_make	#coq-Arrays-val_array_make
ref	0	n	#coq-Arrays-n_3a_115
ref	0	v	#coq-Arrays-v_3a_116
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
ref	0	funloc	#coq-LibSepReference-d1e35cef49ddf53b46b670034b3362a0
def	0	p	coq-Arrays-p_3a_117
ref	0	⇒	#coq-LibSepReference-d1e35cef49ddf53b46b670034b3362a0
ref	0	hheader	#coq-Arrays-hheader
ref	0	p	#coq-Arrays-p_3a_117
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	hseg	#coq-Arrays-hseg
ref	0	v	#coq-Arrays-v_3a_116
ref	0	p	#coq-Arrays-p_3a_117
def	0	triple_array_get_hseg	coq-Arrays-triple_array_get_hseg
def	0	L	coq-Arrays-L_3a_122
def	0	p	coq-Arrays-p_3a_123
def	0	i	coq-Arrays-i_3a_124
def	0	j	coq-Arrays-j_3a_125
ref	0	i	#coq-Arrays-i_3a_124
ref	0	-	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	j	#coq-Arrays-j_3a_125
ref	0	L	#coq-Arrays-L_3a_122
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_array_get	#coq-Arrays-val_array_get
ref	0	p	#coq-Arrays-p_3a_123
ref	0	i	#coq-Arrays-i_3a_124
ref	0	hseg	#coq-Arrays-hseg
ref	0	L	#coq-Arrays-L_3a_122
ref	0	p	#coq-Arrays-p_3a_123
ref	0	j	#coq-Arrays-j_3a_125
def	0	r	coq-Arrays-r_3a_126
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Arrays-r_3a_126
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	L	#coq-Arrays-L_3a_122
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	hseg	#coq-Arrays-hseg
ref	0	L	#coq-Arrays-L_3a_122
ref	0	p	#coq-Arrays-p_3a_123
ref	0	j	#coq-Arrays-j_3a_125
def	0	triple_array_set_hseg	coq-Arrays-triple_array_set_hseg
def	0	L	coq-Arrays-L_3a_129
def	0	p	coq-Arrays-p_3a_130
def	0	i	coq-Arrays-i_3a_131
def	0	j	coq-Arrays-j_3a_132
def	0	v	coq-Arrays-v_3a_133
ref	0	i	#coq-Arrays-i_3a_131
ref	0	-	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	j	#coq-Arrays-j_3a_132
ref	0	L	#coq-Arrays-L_3a_129
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_array_set	#coq-Arrays-val_array_set
ref	0	p	#coq-Arrays-p_3a_130
ref	0	i	#coq-Arrays-i_3a_131
ref	0	v	#coq-Arrays-v_3a_133
ref	0	hseg	#coq-Arrays-hseg
ref	0	L	#coq-Arrays-L_3a_129
ref	0	p	#coq-Arrays-p_3a_130
ref	0	j	#coq-Arrays-j_3a_132
ref	0	hseg	#coq-Arrays-hseg
ref	0	v	#coq-Arrays-v_3a_133
ref	0	L	#coq-Arrays-L_3a_129
ref	0	p	#coq-Arrays-p_3a_130
ref	0	j	#coq-Arrays-j_3a_132
"#

/-- Links of the Coq block `(links := 23)`. -/
def b23 : String := r#"
def	0	QuickSort	coq-Arrays-QuickSort
ref	0	NotationForVariables	#coq-LibSepVar-NotationForVariables
"#

/-- Links of the Coq block `(links := 24)`. -/
def b24 : String := r#"
def	0	val_pivot	coq-Arrays-QuickSort_2e_val_pivot
ref	0	val	#coq-LibSepReference-val
def	0	triple_pivot_safety	coq-Arrays-QuickSort_2e_triple_pivot_safety
def	0	p	coq-Arrays-p_3a_138
def	0	i	coq-Arrays-i_3a_139
def	0	n	coq-Arrays-n_3a_140
def	0	L	coq-Arrays-L_3a_141
ref	0	n	#coq-Arrays-n_3a_140
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	L	#coq-Arrays-L_3a_141
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-Arrays-n_3a_140
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_pivot	#coq-Arrays-QuickSort_2e_val_pivot
ref	0	p	#coq-Arrays-p_3a_138
ref	0	i	#coq-Arrays-i_3a_139
ref	0	n	#coq-Arrays-n_3a_140
ref	0	hseg	#coq-Arrays-hseg
ref	0	L	#coq-Arrays-L_3a_141
ref	0	p	#coq-Arrays-p_3a_138
ref	0	i	#coq-Arrays-i_3a_139
def	0	r	coq-Arrays-r_3a_142
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	(	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	j	coq-Arrays-j_3a_143
ref	0	),	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Arrays-r_3a_142
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	j	#coq-Arrays-j_3a_143
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	(	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	x	coq-Arrays-x_3a_144
def	0	L'	coq-Arrays-L_27__3a_145
def	0	L₁	coq-Arrays-L1_3a_146
def	0	L₂	coq-Arrays-L2_3a_147
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	val	#coq-LibSepReference-val
ref	0	),	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	hseg	#coq-Arrays-hseg
ref	0	L'	#coq-Arrays-L_27__3a_145
ref	0	p	#coq-Arrays-p_3a_138
ref	0	i	#coq-Arrays-i_3a_139
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	L'	#coq-Arrays-L_27__3a_145
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	L	#coq-Arrays-L_3a_141
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	L'	#coq-Arrays-L_27__3a_145
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	L₁	#coq-Arrays-L1_3a_146
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	x	#coq-Arrays-x_3a_144
ref	0	L₂	#coq-Arrays-L2_3a_147
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	j	#coq-Arrays-j_3a_143
ref	0	-	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	i	#coq-Arrays-i_3a_139
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	L₁	#coq-Arrays-L1_3a_146
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
"#

/-- Links of the Coq block `(links := 25)`. -/
def b25 : String := r#"
def	0	val_quicksort	coq-Arrays-QuickSort_2e_val_quicksort
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fix	#coq-LibSepReference-06de39bf13088f4f90583983ce65e722
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i_27_
ref	0	i	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	⇒	#coq-LibSepReference-06de39bf13088f4f90583983ce65e722
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	b	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	>	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a_x__27__3e__27__x
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	if	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_end_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	b	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	then	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_end_27_
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_j_27_
ref	0	j	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_j_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	val_pivot	#coq-Arrays-QuickSort_2e_val_pivot
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i_27_
ref	0	i	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n1_27_
ref	0	n₁	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n1_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_j_27_
ref	0	j	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_j_27_
ref	0	-	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a_x__27_-_27__x
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i_27_
ref	0	i	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i_27_
ref	0	i	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n1_27_
ref	0	n₁	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n1_27_
ref	0	;	#coq-LibSepReference-56accb00428c2a6753c1055752721c75
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i2_27_
ref	0	i₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i2_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_j_27_
ref	0	j	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_j_27_
ref	0	+	#coq-LibSepReference-590da34eb63eef1c68773c655749c128
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n3_27_
ref	0	n₃	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n3_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	-	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a_x__27_-_27__x
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n1_27_
ref	0	n₁	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n1_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n2_27_
ref	0	n₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n2_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n3_27_
ref	0	n₃	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n3_27_
ref	0	-	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a_x__27_-_27__x
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i2_27_
ref	0	i₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i2_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n2_27_
ref	0	n₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n2_27_
ref	0	end	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_end_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 26)`. -/
def b26 : String := r#"
def	0	triple_quicksort_safety	coq-Arrays-QuickSort_2e_triple_quicksort_safety
def	0	p	coq-Arrays-p_3a_150
def	0	i	coq-Arrays-i_3a_151
def	0	n	coq-Arrays-n_3a_152
def	0	L	coq-Arrays-L_3a_153
ref	0	n	#coq-Arrays-n_3a_152
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	L	#coq-Arrays-L_3a_153
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	i	#coq-Arrays-i_3a_151
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_quicksort	#coq-Arrays-QuickSort_2e_val_quicksort
ref	0	p	#coq-Arrays-p_3a_150
ref	0	i	#coq-Arrays-i_3a_151
ref	0	n	#coq-Arrays-n_3a_152
ref	0	hseg	#coq-Arrays-hseg
ref	0	L	#coq-Arrays-L_3a_153
ref	0	p	#coq-Arrays-p_3a_150
ref	0	i	#coq-Arrays-i_3a_151
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	L'	coq-Arrays-L_27__3a_154
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	L'	#coq-Arrays-L_27__3a_154
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	L	#coq-Arrays-L_3a_153
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	hseg	#coq-Arrays-hseg
ref	0	L'	#coq-Arrays-L_27__3a_154
ref	0	p	#coq-Arrays-p_3a_150
ref	0	i	#coq-Arrays-i_3a_151
"#

/-- Links of the Coq block `(links := 27)`. -/
def b27 : String := r#"
def	0	SortedLists	coq-Arrays-QuickSort_2e_SortedLists
"#

/-- Links of the Coq block `(links := 28)`. -/
def b28 : String := r#"
def	0	permut	coq-Arrays-QuickSort_2e_permut
def	0	A	coq-Arrays-A_3a_155
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	permut_mid	coq-Arrays-QuickSort_2e_permut_mid
def	0	L₁	coq-Arrays-L1_3a_158
def	0	L₂	coq-Arrays-L2_3a_159
def	0	L₃	coq-Arrays-L3_3a_160
def	0	L₄	coq-Arrays-L4_3a_161
ref	0	permut	@Arrays
ref	0	L₁	#coq-Arrays-L1_3a_158
ref	0	L₂	#coq-Arrays-L2_3a_159
ref	0	L₃	#coq-Arrays-L3_3a_160
ref	0	L₄	#coq-Arrays-L4_3a_161
ref	0	L₁	#coq-Arrays-L1_3a_158
ref	0	L₃	#coq-Arrays-L3_3a_160
ref	0	L₂	#coq-Arrays-L2_3a_159
ref	0	L₄	#coq-Arrays-L4_3a_161
def	0	permut_trans	coq-Arrays-QuickSort_2e_permut_trans
def	0	L₃	coq-Arrays-L3_3a_162
def	0	L₁	coq-Arrays-L1_3a_163
def	0	L₂	coq-Arrays-L2_3a_164
ref	0	permut	@Arrays
ref	0	L₁	#coq-Arrays-L1_3a_163
ref	0	L₂	#coq-Arrays-L2_3a_164
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	permut	@Arrays
ref	0	L₂	#coq-Arrays-L2_3a_164
ref	0	L₃	#coq-Arrays-L3_3a_162
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	permut	@Arrays
ref	0	L₁	#coq-Arrays-L1_3a_163
ref	0	L₃	#coq-Arrays-L3_3a_162
"#

/-- Links of the Coq block `(links := 29)`. -/
def b29 : String := r#"
def	0	permut_refl	coq-Arrays-QuickSort_2e_permut_refl
def	0	A	coq-Arrays-A_3a_165
def	0	L	coq-Arrays-L_3a_166
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	A	#coq-Arrays-A_3a_165
ref	0	permut	#coq-Arrays-QuickSort_2e_permut
ref	0	L	#coq-Arrays-L_3a_166
ref	0	L	#coq-Arrays-L_3a_166
ref	0	permut_mid	#coq-Arrays-QuickSort_2e_permut_mid
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
def	0	permut_sym	coq-Arrays-QuickSort_2e_permut_sym
def	0	A	coq-Arrays-A_3a_167
def	0	L₁	coq-Arrays-L1_3a_168
def	0	L₂	coq-Arrays-L2_3a_169
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	A	#coq-Arrays-A_3a_167
ref	0	permut	#coq-Arrays-QuickSort_2e_permut
ref	0	L₁	#coq-Arrays-L1_3a_168
ref	0	L₂	#coq-Arrays-L2_3a_169
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	permut	#coq-Arrays-QuickSort_2e_permut
ref	0	L₂	#coq-Arrays-L2_3a_169
ref	0	L₁	#coq-Arrays-L1_3a_168
ref	0	permut_mid	#coq-Arrays-QuickSort_2e_permut_mid
ref	0	permut_trans	#coq-Arrays-QuickSort_2e_permut_trans
"#

/-- Links of the Coq block `(links := 30)`. -/
def b30 : String := r#"
def	0	permut_length	coq-Arrays-QuickSort_2e_permut_length
def	0	A	coq-Arrays-A_3a_170
def	0	L	coq-Arrays-L_3a_171
def	0	L'	coq-Arrays-L_27__3a_172
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	A	#coq-Arrays-A_3a_170
ref	0	permut	#coq-Arrays-QuickSort_2e_permut
ref	0	L	#coq-Arrays-L_3a_171
ref	0	L'	#coq-Arrays-L_27__3a_172
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	L	#coq-Arrays-L_3a_171
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	L'	#coq-Arrays-L_27__3a_172
"#

/-- Links of the Coq block `(links := 31)`. -/
def b31 : String := r#"
def	0	permut_app	coq-Arrays-QuickSort_2e_permut_app
def	0	A	coq-Arrays-A_3a_173
def	0	L₁	coq-Arrays-L1_3a_174
def	0	L₂	coq-Arrays-L2_3a_175
def	0	L₁'	coq-Arrays-L1_27__3a_176
def	0	L₂'	coq-Arrays-L2_27__3a_177
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	A	#coq-Arrays-A_3a_173
ref	0	permut	#coq-Arrays-QuickSort_2e_permut
ref	0	L₁	#coq-Arrays-L1_3a_174
ref	0	L₁'	#coq-Arrays-L1_27__3a_176
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	permut	#coq-Arrays-QuickSort_2e_permut
ref	0	L₂	#coq-Arrays-L2_3a_175
ref	0	L₂'	#coq-Arrays-L2_27__3a_177
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	permut	#coq-Arrays-QuickSort_2e_permut
ref	0	L₁	#coq-Arrays-L1_3a_174
ref	0	L₂	#coq-Arrays-L2_3a_175
ref	0	L₁'	#coq-Arrays-L1_27__3a_176
ref	0	L₂'	#coq-Arrays-L2_27__3a_177
ref	0	permut_trans	#coq-Arrays-QuickSort_2e_permut_trans
ref	0	permut_mid	#coq-Arrays-QuickSort_2e_permut_mid
ref	0	permut_trans	#coq-Arrays-QuickSort_2e_permut_trans
ref	0	permut_mid	#coq-Arrays-QuickSort_2e_permut_mid
ref	0	permut_trans	#coq-Arrays-QuickSort_2e_permut_trans
"#

/-- Links of the Coq block `(links := 32)`. -/
def b32 : String := r#"
def	0	permut_cons	coq-Arrays-QuickSort_2e_permut_cons
def	0	A	coq-Arrays-A_3a_178
def	0	x	coq-Arrays-x_3a_179
ref	0	A	#coq-Arrays-A_3a_178
def	0	L₁	coq-Arrays-L1_3a_180
def	0	L₁'	coq-Arrays-L1_27__3a_181
ref	0	permut	#coq-Arrays-QuickSort_2e_permut
ref	0	L₁	#coq-Arrays-L1_3a_180
ref	0	L₁'	#coq-Arrays-L1_27__3a_181
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	permut	#coq-Arrays-QuickSort_2e_permut
ref	0	x	#coq-Arrays-x_3a_179
ref	0	L₁	#coq-Arrays-L1_3a_180
ref	0	x	#coq-Arrays-x_3a_179
ref	0	L₁'	#coq-Arrays-L1_27__3a_181
ref	0	permut_app	#coq-Arrays-QuickSort_2e_permut_app
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
def	0	permut_last	coq-Arrays-QuickSort_2e_permut_last
def	0	A	coq-Arrays-A_3a_182
def	0	x	coq-Arrays-x_3a_183
ref	0	A	#coq-Arrays-A_3a_182
def	0	L₁	coq-Arrays-L1_3a_184
def	0	L₁'	coq-Arrays-L1_27__3a_185
ref	0	permut	#coq-Arrays-QuickSort_2e_permut
ref	0	L₁	#coq-Arrays-L1_3a_184
ref	0	L₁'	#coq-Arrays-L1_27__3a_185
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	permut	#coq-Arrays-QuickSort_2e_permut
ref	0	L₁	#coq-Arrays-L1_3a_184
ref	0	x	#coq-Arrays-x_3a_183
ref	0	L₁'	#coq-Arrays-L1_27__3a_185
ref	0	x	#coq-Arrays-x_3a_183
ref	0	permut_app	#coq-Arrays-QuickSort_2e_permut_app
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
"#

/-- Links of the Coq block `(links := 33)`. -/
def b33 : String := r#"
def	0	permut_swap_first_two	coq-Arrays-QuickSort_2e_permut_swap_first_two
def	0	A	coq-Arrays-A_3a_186
def	0	x	coq-Arrays-x_3a_187
def	0	y	coq-Arrays-y_3a_188
ref	0	A	#coq-Arrays-A_3a_186
def	0	L	coq-Arrays-L_3a_189
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	A	#coq-Arrays-A_3a_186
ref	0	permut	#coq-Arrays-QuickSort_2e_permut
ref	0	x	#coq-Arrays-x_3a_187
ref	0	y	#coq-Arrays-y_3a_188
ref	0	L	#coq-Arrays-L_3a_189
ref	0	y	#coq-Arrays-y_3a_188
ref	0	x	#coq-Arrays-x_3a_187
ref	0	L	#coq-Arrays-L_3a_189
ref	0	permut_mid	#coq-Arrays-QuickSort_2e_permut_mid
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
def	0	permut_swap_first_last	coq-Arrays-QuickSort_2e_permut_swap_first_last
def	0	A	coq-Arrays-A_3a_190
def	0	x	coq-Arrays-x_3a_191
ref	0	A	#coq-Arrays-A_3a_190
def	0	L	coq-Arrays-L_3a_192
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	A	#coq-Arrays-A_3a_190
ref	0	permut	#coq-Arrays-QuickSort_2e_permut
ref	0	x	#coq-Arrays-x_3a_191
ref	0	L	#coq-Arrays-L_3a_192
ref	0	L	#coq-Arrays-L_3a_192
ref	0	x	#coq-Arrays-x_3a_191
ref	0	permut_mid	#coq-Arrays-QuickSort_2e_permut_mid
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
"#

/-- Links of the Coq block `(links := 34)`. -/
def b34 : String := r#"
def	0	permut_Forall	coq-Arrays-QuickSort_2e_permut_Forall
def	0	A	coq-Arrays-A_3a_193
def	0	P	coq-Arrays-P_3a_194
ref	0	A	#coq-Arrays-A_3a_193
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	L	coq-Arrays-L_3a_195
def	0	L'	coq-Arrays-L_27__3a_196
ref	0	P	#coq-Arrays-P_3a_194
ref	0	L	#coq-Arrays-L_3a_195
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	permut	#coq-Arrays-QuickSort_2e_permut
ref	0	L	#coq-Arrays-L_3a_195
ref	0	L'	#coq-Arrays-L_27__3a_196
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Arrays-P_3a_194
ref	0	L'	#coq-Arrays-L_27__3a_196
"#

/-- Links of the Coq block `(links := 35)`. -/
def b35 : String := r#"
def	0	sorted	coq-Arrays-QuickSort_2e_sorted
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	sorted_nil	coq-Arrays-QuickSort_2e_sorted_nil
ref	0	sorted	@Arrays
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
def	0	sorted_one	coq-Arrays-QuickSort_2e_sorted_one
def	0	x	coq-Arrays-x_3a_199
ref	0	sorted	@Arrays
ref	0	x	#coq-Arrays-x_3a_199
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
def	0	sorted_cons	coq-Arrays-QuickSort_2e_sorted_cons
def	0	x	coq-Arrays-x_3a_200
def	0	y	coq-Arrays-y_3a_201
def	0	L	coq-Arrays-L_3a_202
ref	0	x	#coq-Arrays-x_3a_200
ref	0	y	#coq-Arrays-y_3a_201
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	sorted	@Arrays
ref	0	y	#coq-Arrays-y_3a_201
ref	0	L	#coq-Arrays-L_3a_202
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	sorted	@Arrays
ref	0	x	#coq-Arrays-x_3a_200
ref	0	y	#coq-Arrays-y_3a_201
ref	0	L	#coq-Arrays-L_3a_202
"#

/-- Links of the Coq block `(links := 36)`. -/
def b36 : String := r#"
def	0	list_of_gt	coq-Arrays-QuickSort_2e_list_of_gt
def	0	x	coq-Arrays-x_3a_203
def	0	L	coq-Arrays-L_3a_204
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
def	0	y	coq-Arrays-y_3a_205
ref	0	y	#coq-Arrays-y_3a_205
ref	0	x	#coq-Arrays-x_3a_203
ref	0	L	#coq-Arrays-L_3a_204
def	0	list_of_le	coq-Arrays-QuickSort_2e_list_of_le
def	0	x	coq-Arrays-x_3a_206
def	0	L	coq-Arrays-L_3a_207
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
def	0	y	coq-Arrays-y_3a_208
ref	0	y	#coq-Arrays-y_3a_208
ref	0	x	#coq-Arrays-x_3a_206
ref	0	L	#coq-Arrays-L_3a_207
"#

/-- Links of the Coq block `(links := 37)`. -/
def b37 : String := r#"
def	0	sorted_cons_gt	coq-Arrays-QuickSort_2e_sorted_cons_gt
def	0	x	coq-Arrays-x_3a_209
def	0	L	coq-Arrays-L_3a_210
ref	0	list_of_gt	#coq-Arrays-QuickSort_2e_list_of_gt
ref	0	x	#coq-Arrays-x_3a_209
ref	0	L	#coq-Arrays-L_3a_210
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	sorted	#coq-Arrays-QuickSort_2e_sorted
ref	0	L	#coq-Arrays-L_3a_210
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	sorted	#coq-Arrays-QuickSort_2e_sorted
ref	0	x	#coq-Arrays-x_3a_209
ref	0	L	#coq-Arrays-L_3a_210
ref	0	sorted_one	#coq-Arrays-QuickSort_2e_sorted_one
ref	0	sorted_cons	#coq-Arrays-QuickSort_2e_sorted_cons
"#

/-- Links of the Coq block `(links := 38)`. -/
def b38 : String := r#"
def	0	sorted_app_le	coq-Arrays-QuickSort_2e_sorted_app_le
def	0	x	coq-Arrays-x_3a_211
def	0	L₁	coq-Arrays-L1_3a_212
def	0	L₂	coq-Arrays-L2_3a_213
ref	0	list_of_le	#coq-Arrays-QuickSort_2e_list_of_le
ref	0	x	#coq-Arrays-x_3a_211
ref	0	L₁	#coq-Arrays-L1_3a_212
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	sorted	#coq-Arrays-QuickSort_2e_sorted
ref	0	L₁	#coq-Arrays-L1_3a_212
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	sorted	#coq-Arrays-QuickSort_2e_sorted
ref	0	x	#coq-Arrays-x_3a_211
ref	0	L₂	#coq-Arrays-L2_3a_213
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	sorted	#coq-Arrays-QuickSort_2e_sorted
ref	0	L₁	#coq-Arrays-L1_3a_212
ref	0	x	#coq-Arrays-x_3a_211
ref	0	L₂	#coq-Arrays-L2_3a_213
ref	0	sorted_cons	#coq-Arrays-QuickSort_2e_sorted_cons
ref	0	sorted_cons	#coq-Arrays-QuickSort_2e_sorted_cons
ref	0	SortedLists	#coq-Arrays-QuickSort_2e_SortedLists
"#

/-- Links of the Coq block `(links := 39)`. -/
def b39 : String := r#"
def	0	vals_int	coq-Arrays-QuickSort_2e_vals_int
def	0	L	coq-Arrays-L_3a_214
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	val	#coq-LibSepReference-val
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	L	#coq-Arrays-L_3a_214
"#

/-- Links of the Coq block `(links := 40)`. -/
def b40 : String := r#"
def	0	vals_int_nil	coq-Arrays-QuickSort_2e_vals_int_nil
ref	0	vals_int	#coq-Arrays-QuickSort_2e_vals_int
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	vals_int	#coq-Arrays-QuickSort_2e_vals_int
def	0	vals_int_cons	coq-Arrays-QuickSort_2e_vals_int_cons
def	0	x	coq-Arrays-x_3a_215
def	0	L	coq-Arrays-L_3a_216
ref	0	vals_int	#coq-Arrays-QuickSort_2e_vals_int
ref	0	x	#coq-Arrays-x_3a_215
ref	0	L	#coq-Arrays-L_3a_216
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	x	#coq-Arrays-x_3a_215
ref	0	vals_int	#coq-Arrays-QuickSort_2e_vals_int
ref	0	L	#coq-Arrays-L_3a_216
ref	0	vals_int	#coq-Arrays-QuickSort_2e_vals_int
def	0	vals_int_app	coq-Arrays-QuickSort_2e_vals_int_app
def	0	L₁	coq-Arrays-L1_3a_217
def	0	L₂	coq-Arrays-L2_3a_218
ref	0	vals_int	#coq-Arrays-QuickSort_2e_vals_int
ref	0	L₁	#coq-Arrays-L1_3a_217
ref	0	L₂	#coq-Arrays-L2_3a_218
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	vals_int	#coq-Arrays-QuickSort_2e_vals_int
ref	0	L₁	#coq-Arrays-L1_3a_217
ref	0	vals_int	#coq-Arrays-QuickSort_2e_vals_int
ref	0	L₂	#coq-Arrays-L2_3a_218
ref	0	vals_int	#coq-Arrays-QuickSort_2e_vals_int
def	0	vals_int_last	coq-Arrays-QuickSort_2e_vals_int_last
def	0	x	coq-Arrays-x_3a_219
def	0	L	coq-Arrays-L_3a_220
ref	0	vals_int	#coq-Arrays-QuickSort_2e_vals_int
ref	0	L	#coq-Arrays-L_3a_220
ref	0	x	#coq-Arrays-x_3a_219
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	vals_int	#coq-Arrays-QuickSort_2e_vals_int
ref	0	L	#coq-Arrays-L_3a_220
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	x	#coq-Arrays-x_3a_219
ref	0	vals_int	#coq-Arrays-QuickSort_2e_vals_int
def	0	length_vals_int	coq-Arrays-QuickSort_2e_length_vals_int
def	0	L	coq-Arrays-L_3a_221
ref	0	vals_int	#coq-Arrays-QuickSort_2e_vals_int
ref	0	L	#coq-Arrays-L_3a_221
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	L	#coq-Arrays-L_3a_221
ref	0	vals_int	#coq-Arrays-QuickSort_2e_vals_int
ref	0	vals_int_nil	#coq-Arrays-QuickSort_2e_vals_int_nil
ref	0	vals_int_cons	#coq-Arrays-QuickSort_2e_vals_int_cons
ref	0	vals_int_app	#coq-Arrays-QuickSort_2e_vals_int_app
ref	0	vals_int_last	#coq-Arrays-QuickSort_2e_vals_int_last
ref	0	length_vals_int	#coq-Arrays-QuickSort_2e_length_vals_int
ref	0	vals_int_nil	#coq-Arrays-QuickSort_2e_vals_int_nil
ref	0	vals_int_cons	#coq-Arrays-QuickSort_2e_vals_int_cons
ref	0	vals_int_app	#coq-Arrays-QuickSort_2e_vals_int_app
ref	0	vals_int_last	#coq-Arrays-QuickSort_2e_vals_int_last
ref	0	length_vals_int	#coq-Arrays-QuickSort_2e_length_vals_int
"#

/-- Links of the Coq block `(links := 41)`. -/
def b41 : String := r#"
def	0	triple_pivot	coq-Arrays-QuickSort_2e_triple_pivot
def	0	n	coq-Arrays-n_3a_222
def	0	p	coq-Arrays-p_3a_223
def	0	i	coq-Arrays-i_3a_224
def	0	L	coq-Arrays-L_3a_225
ref	0	n	#coq-Arrays-n_3a_222
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	L	#coq-Arrays-L_3a_225
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-Arrays-n_3a_222
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_pivot	#coq-Arrays-QuickSort_2e_val_pivot
ref	0	p	#coq-Arrays-p_3a_223
ref	0	i	#coq-Arrays-i_3a_224
ref	0	n	#coq-Arrays-n_3a_222
ref	0	hseg	#coq-Arrays-hseg
ref	0	vals_int	#coq-Arrays-QuickSort_2e_vals_int
ref	0	L	#coq-Arrays-L_3a_225
ref	0	p	#coq-Arrays-p_3a_223
ref	0	i	#coq-Arrays-i_3a_224
def	0	r	coq-Arrays-r_3a_226
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	j	coq-Arrays-j_3a_227
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Arrays-r_3a_226
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	j	#coq-Arrays-j_3a_227
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	x	coq-Arrays-x_3a_228
def	0	L'	coq-Arrays-L_27__3a_229
def	0	L₁	coq-Arrays-L1_3a_230
def	0	L₂	coq-Arrays-L2_3a_231
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	hseg	#coq-Arrays-hseg
ref	0	vals_int	#coq-Arrays-QuickSort_2e_vals_int
ref	0	L'	#coq-Arrays-L_27__3a_229
ref	0	p	#coq-Arrays-p_3a_223
ref	0	i	#coq-Arrays-i_3a_224
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	permut	#coq-Arrays-QuickSort_2e_permut
ref	0	L	#coq-Arrays-L_3a_225
ref	0	L'	#coq-Arrays-L_27__3a_229
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	L'	#coq-Arrays-L_27__3a_229
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	L₁	#coq-Arrays-L1_3a_230
ref	0	x	#coq-Arrays-x_3a_228
ref	0	L₂	#coq-Arrays-L2_3a_231
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	j	#coq-Arrays-j_3a_227
ref	0	-	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	i	#coq-Arrays-i_3a_224
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	L₁	#coq-Arrays-L1_3a_230
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	list_of_le	#coq-Arrays-QuickSort_2e_list_of_le
ref	0	x	#coq-Arrays-x_3a_228
ref	0	L₁	#coq-Arrays-L1_3a_230
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	list_of_gt	#coq-Arrays-QuickSort_2e_list_of_gt
ref	0	x	#coq-Arrays-x_3a_228
ref	0	L₂	#coq-Arrays-L2_3a_231
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
"#

/-- Links of the Coq block `(links := 42)`. -/
def b42 : String := r#"
def	0	triple_quicksort	coq-Arrays-QuickSort_2e_triple_quicksort
def	0	p	coq-Arrays-p_3a_234
def	0	i	coq-Arrays-i_3a_235
def	0	n	coq-Arrays-n_3a_236
def	0	L	coq-Arrays-L_3a_237
ref	0	n	#coq-Arrays-n_3a_236
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	L	#coq-Arrays-L_3a_237
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	i	#coq-Arrays-i_3a_235
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_quicksort	#coq-Arrays-QuickSort_2e_val_quicksort
ref	0	p	#coq-Arrays-p_3a_234
ref	0	i	#coq-Arrays-i_3a_235
ref	0	n	#coq-Arrays-n_3a_236
ref	0	hseg	#coq-Arrays-hseg
ref	0	vals_int	#coq-Arrays-QuickSort_2e_vals_int
ref	0	L	#coq-Arrays-L_3a_237
ref	0	p	#coq-Arrays-p_3a_234
ref	0	i	#coq-Arrays-i_3a_235
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	L'	coq-Arrays-L_27__3a_238
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	permut	#coq-Arrays-QuickSort_2e_permut
ref	0	L	#coq-Arrays-L_3a_237
ref	0	L'	#coq-Arrays-L_27__3a_238
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	sorted	#coq-Arrays-QuickSort_2e_sorted
ref	0	L'	#coq-Arrays-L_27__3a_238
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	hseg	#coq-Arrays-hseg
ref	0	vals_int	#coq-Arrays-QuickSort_2e_vals_int
ref	0	L'	#coq-Arrays-L_27__3a_238
ref	0	p	#coq-Arrays-p_3a_234
ref	0	i	#coq-Arrays-i_3a_235
"#

/-- Links of the Coq block `(links := 43)`. -/
def b43 : String := r#"
def	0	val_quicksort_full	coq-Arrays-QuickSort_2e_val_quicksort_full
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
ref	0	val_array_length	#coq-Arrays-val_array_length
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	val_quicksort	#coq-Arrays-QuickSort_2e_val_quicksort
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 44)`. -/
def b44 : String := r#"
def	0	harray_eq	coq-Arrays-QuickSort_2e_harray_eq
def	0	p	coq-Arrays-p_3a_239
def	0	L	coq-Arrays-L_3a_240
ref	0	harray	#coq-Arrays-harray
ref	0	L	#coq-Arrays-L_3a_240
ref	0	p	#coq-Arrays-p_3a_239
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	n	coq-Arrays-n_3a_241
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	n	#coq-Arrays-n_3a_241
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	L	#coq-Arrays-L_3a_240
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	hheader	#coq-Arrays-hheader
ref	0	n	#coq-Arrays-n_3a_241
ref	0	p	#coq-Arrays-p_3a_239
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	hseg	#coq-Arrays-hseg
ref	0	L	#coq-Arrays-L_3a_240
ref	0	p	#coq-Arrays-p_3a_239
"#

/-- Links of the Coq block `(links := 45)`. -/
def b45 : String := r#"
def	0	triple_quicksort_full	coq-Arrays-QuickSort_2e_triple_quicksort_full
def	0	p	coq-Arrays-p_3a_244
def	0	L	coq-Arrays-L_3a_245
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_quicksort_full	#coq-Arrays-QuickSort_2e_val_quicksort_full
ref	0	p	#coq-Arrays-p_3a_244
ref	0	harray	#coq-Arrays-harray
ref	0	vals_int	#coq-Arrays-QuickSort_2e_vals_int
ref	0	L	#coq-Arrays-L_3a_245
ref	0	p	#coq-Arrays-p_3a_244
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	L'	coq-Arrays-L_27__3a_246
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	permut	#coq-Arrays-QuickSort_2e_permut
ref	0	L	#coq-Arrays-L_3a_245
ref	0	L'	#coq-Arrays-L_27__3a_246
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	sorted	#coq-Arrays-QuickSort_2e_sorted
ref	0	L'	#coq-Arrays-L_27__3a_246
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	harray	#coq-Arrays-harray
ref	0	vals_int	#coq-Arrays-QuickSort_2e_vals_int
ref	0	L'	#coq-Arrays-L_27__3a_246
ref	0	p	#coq-Arrays-p_3a_244
"#

/-- Links of the Coq block `(links := 46)`. -/
def b46 : String := r#"
ref	0	QuickSort	#coq-Arrays-QuickSort
"#

/-- Links of the Coq block `(links := 47)`. -/
def b47 : String := r#"
def	0	Realization	coq-Arrays-Realization
"#

/-- Links of the Coq block `(links := 48)`. -/
def b48 : String := r#"
def	0	hheader	coq-Arrays-Realization_2e_hheader
def	0	n	coq-Arrays-n_3a_247
def	0	p	coq-Arrays-p_3a_248
ref	0	loc	#coq-LibSepReference-loc
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	p	#coq-Arrays-p_3a_248
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	(	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	n	#coq-Arrays-n_3a_247
ref	0	)	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
"#

/-- Links of the Coq block `(links := 49)`. -/
def b49 : String := r#"
def	0	hheader_eq	coq-Arrays-Realization_2e_hheader_eq
def	0	p	coq-Arrays-p_3a_249
def	0	n	coq-Arrays-n_3a_250
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	hheader	#coq-Arrays-Realization_2e_hheader
ref	0	n	#coq-Arrays-n_3a_250
ref	0	p	#coq-Arrays-p_3a_249
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	p	#coq-Arrays-p_3a_249
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	(	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	n	#coq-Arrays-n_3a_250
ref	0	)	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 50)`. -/
def b50 : String := r#"
def	0	hcell	coq-Arrays-Realization_2e_hcell
def	0	v	coq-Arrays-v_3a_251
ref	0	val	#coq-LibSepReference-val
def	0	p	coq-Arrays-p_3a_252
ref	0	loc	#coq-LibSepReference-loc
def	0	i	coq-Arrays-i_3a_253
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-Arrays-p_3a_252
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	v	#coq-Arrays-v_3a_251
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	i	#coq-Arrays-i_3a_253
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
"#

/-- Links of the Coq block `(links := 51)`. -/
def b51 : String := r#"
def	0	hcell_eq	coq-Arrays-Realization_2e_hcell_eq
def	0	v	coq-Arrays-v_3a_254
def	0	p	coq-Arrays-p_3a_255
def	0	i	coq-Arrays-i_3a_256
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	hcell	#coq-Arrays-Realization_2e_hcell
ref	0	v	#coq-Arrays-v_3a_254
ref	0	p	#coq-Arrays-p_3a_255
ref	0	i	#coq-Arrays-i_3a_256
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-Arrays-p_3a_255
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	v	#coq-Arrays-v_3a_254
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	i	#coq-Arrays-i_3a_256
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
"#

/-- Links of the Coq block `(links := 52)`. -/
def b52 : String := r#"
def	0	hcell_nonneg	coq-Arrays-Realization_2e_hcell_nonneg
def	0	v	coq-Arrays-v_3a_257
def	0	p	coq-Arrays-p_3a_258
def	0	i	coq-Arrays-i_3a_259
ref	0	hcell	#coq-Arrays-Realization_2e_hcell
ref	0	v	#coq-Arrays-v_3a_257
ref	0	p	#coq-Arrays-p_3a_258
ref	0	i	#coq-Arrays-i_3a_259
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	hcell	#coq-Arrays-Realization_2e_hcell
ref	0	v	#coq-Arrays-v_3a_257
ref	0	p	#coq-Arrays-p_3a_258
ref	0	i	#coq-Arrays-i_3a_259
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	i	#coq-Arrays-i_3a_259
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	hcell	#coq-Arrays-Realization_2e_hcell
"#

/-- Links of the Coq block `(links := 53)`. -/
def b53 : String := r#"
def	0	hseg	coq-Arrays-Realization_2e_hseg
def	0	L	coq-Arrays-L_3a_260
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	val	#coq-LibSepReference-val
def	0	p	coq-Arrays-p_3a_261
ref	0	loc	#coq-LibSepReference-loc
def	0	j	coq-Arrays-j_3a_262
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	L	#coq-Arrays-L_3a_260
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	hcell	#coq-Arrays-Realization_2e_hcell
ref	0	p	#coq-Arrays-p_3a_261
ref	0	j	#coq-Arrays-j_3a_262
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	hseg	@Arrays
ref	0	p	#coq-Arrays-p_3a_261
ref	0	j	#coq-Arrays-j_3a_262
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	1	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
"#

/-- Links of the Coq block `(links := 54)`. -/
def b54 : String := r#"
def	0	harray	coq-Arrays-Realization_2e_harray
def	0	L	coq-Arrays-L_3a_265
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	val	#coq-LibSepReference-val
def	0	p	coq-Arrays-p_3a_266
ref	0	loc	#coq-LibSepReference-loc
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	hheader	#coq-Arrays-Realization_2e_hheader
ref	0	L	#coq-Arrays-L_3a_265
ref	0	p	#coq-Arrays-p_3a_266
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	hseg	#coq-Arrays-Realization_2e_hseg
ref	0	L	#coq-Arrays-L_3a_265
ref	0	p	#coq-Arrays-p_3a_266
"#

/-- Links of the Coq block `(links := 55)`. -/
def b55 : String := r#"
def	0	harray_eq	coq-Arrays-Realization_2e_harray_eq
def	0	p	coq-Arrays-p_3a_267
def	0	L	coq-Arrays-L_3a_268
ref	0	harray	#coq-Arrays-Realization_2e_harray
ref	0	L	#coq-Arrays-L_3a_268
ref	0	p	#coq-Arrays-p_3a_267
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	n	coq-Arrays-n_3a_269
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	n	#coq-Arrays-n_3a_269
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	L	#coq-Arrays-L_3a_268
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	hheader	#coq-Arrays-Realization_2e_hheader
ref	0	n	#coq-Arrays-n_3a_269
ref	0	p	#coq-Arrays-p_3a_267
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	hseg	#coq-Arrays-Realization_2e_hseg
ref	0	L	#coq-Arrays-L_3a_268
ref	0	p	#coq-Arrays-p_3a_267
ref	0	harray	#coq-Arrays-Realization_2e_harray
"#

/-- Links of the Coq block `(links := 56)`. -/
def b56 : String := r#"
def	0	hseg_start_eq	coq-Arrays-Realization_2e_hseg_start_eq
def	0	L	coq-Arrays-L_3a_270
def	0	p	coq-Arrays-p_3a_271
def	0	j₁	coq-Arrays-j1_3a_272
def	0	j₂	coq-Arrays-j2_3a_273
ref	0	j₁	#coq-Arrays-j1_3a_272
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	j₂	#coq-Arrays-j2_3a_273
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hseg	#coq-Arrays-Realization_2e_hseg
ref	0	L	#coq-Arrays-L_3a_270
ref	0	p	#coq-Arrays-p_3a_271
ref	0	j₁	#coq-Arrays-j1_3a_272
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	hseg	#coq-Arrays-Realization_2e_hseg
ref	0	L	#coq-Arrays-L_3a_270
ref	0	p	#coq-Arrays-p_3a_271
ref	0	j₂	#coq-Arrays-j2_3a_273
ref	0	hseg	#coq-Arrays-Realization_2e_hseg
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	hseg	#coq-Arrays-Realization_2e_hseg
ref	0	hseg_start_eq	#coq-Arrays-Realization_2e_hseg_start_eq
"#

/-- Links of the Coq block `(links := 57)`. -/
def b57 : String := r#"
def	0	hseg_nil	coq-Arrays-Realization_2e_hseg_nil
def	0	p	coq-Arrays-p_3a_274
def	0	j	coq-Arrays-j_3a_275
ref	0	hseg	#coq-Arrays-Realization_2e_hseg
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	p	#coq-Arrays-p_3a_274
ref	0	j	#coq-Arrays-j_3a_275
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
def	0	hseg_one	coq-Arrays-Realization_2e_hseg_one
def	0	v	coq-Arrays-v_3a_276
def	0	p	coq-Arrays-p_3a_277
def	0	j	coq-Arrays-j_3a_278
ref	0	hseg	#coq-Arrays-Realization_2e_hseg
ref	0	v	#coq-Arrays-v_3a_276
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	p	#coq-Arrays-p_3a_277
ref	0	j	#coq-Arrays-j_3a_278
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	hcell	#coq-Arrays-Realization_2e_hcell
ref	0	v	#coq-Arrays-v_3a_276
ref	0	p	#coq-Arrays-p_3a_277
ref	0	j	#coq-Arrays-j_3a_278
def	0	hseg_cons	coq-Arrays-Realization_2e_hseg_cons
def	0	v	coq-Arrays-v_3a_279
def	0	p	coq-Arrays-p_3a_280
def	0	j	coq-Arrays-j_3a_281
def	0	L	coq-Arrays-L_3a_282
ref	0	hseg	#coq-Arrays-Realization_2e_hseg
ref	0	v	#coq-Arrays-v_3a_279
ref	0	L	#coq-Arrays-L_3a_282
ref	0	p	#coq-Arrays-p_3a_280
ref	0	j	#coq-Arrays-j_3a_281
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	hcell	#coq-Arrays-Realization_2e_hcell
ref	0	v	#coq-Arrays-v_3a_279
ref	0	p	#coq-Arrays-p_3a_280
ref	0	j	#coq-Arrays-j_3a_281
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	hseg	#coq-Arrays-Realization_2e_hseg
ref	0	L	#coq-Arrays-L_3a_282
ref	0	p	#coq-Arrays-p_3a_280
ref	0	j	#coq-Arrays-j_3a_281
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
"#

/-- Links of the Coq block `(links := 58)`. -/
def b58 : String := r#"
def	0	hseg_app	coq-Arrays-Realization_2e_hseg_app
def	0	L₁	coq-Arrays-L1_3a_283
def	0	L₂	coq-Arrays-L2_3a_284
def	0	p	coq-Arrays-p_3a_285
def	0	j	coq-Arrays-j_3a_286
ref	0	hseg	#coq-Arrays-Realization_2e_hseg
ref	0	L₁	#coq-Arrays-L1_3a_283
ref	0	L₂	#coq-Arrays-L2_3a_284
ref	0	p	#coq-Arrays-p_3a_285
ref	0	j	#coq-Arrays-j_3a_286
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	hseg	#coq-Arrays-Realization_2e_hseg
ref	0	L₁	#coq-Arrays-L1_3a_283
ref	0	p	#coq-Arrays-p_3a_285
ref	0	j	#coq-Arrays-j_3a_286
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	hseg	#coq-Arrays-Realization_2e_hseg
ref	0	L₂	#coq-Arrays-L2_3a_284
ref	0	p	#coq-Arrays-p_3a_285
ref	0	j	#coq-Arrays-j_3a_286
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	L₁	#coq-Arrays-L1_3a_283
"#

/-- Links of the Coq block `(links := 59)`. -/
def b59 : String := r#"
def	0	harray_focus_read'	coq-Arrays-Realization_2e_harray_focus_read_27_
def	0	i	coq-Arrays-i_3a_287
def	0	L	coq-Arrays-L_3a_288
def	0	p	coq-Arrays-p_3a_289
ref	0	i	#coq-Arrays-i_3a_287
ref	0	L	#coq-Arrays-L_3a_288
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	harray	#coq-Arrays-Realization_2e_harray
ref	0	L	#coq-Arrays-L_3a_288
ref	0	p	#coq-Arrays-p_3a_289
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
def	0	v	coq-Arrays-v_3a_290
ref	0	L	#coq-Arrays-L_3a_288
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	hcell	#coq-Arrays-Realization_2e_hcell
ref	0	v	#coq-Arrays-v_3a_290
ref	0	p	#coq-Arrays-p_3a_289
ref	0	i	#coq-Arrays-i_3a_287
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	hcell	#coq-Arrays-Realization_2e_hcell
ref	0	v	#coq-Arrays-v_3a_290
ref	0	p	#coq-Arrays-p_3a_289
ref	0	i	#coq-Arrays-i_3a_287
ref	0	\−∗	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	harray	#coq-Arrays-Realization_2e_harray
ref	0	L	#coq-Arrays-L_3a_288
ref	0	p	#coq-Arrays-p_3a_289
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
"#

/-- Links of the Coq block `(links := 60)`. -/
def b60 : String := r#"
def	0	harray_focus'	coq-Arrays-Realization_2e_harray_focus_27_
def	0	i	coq-Arrays-i_3a_293
def	0	L	coq-Arrays-L_3a_294
def	0	p	coq-Arrays-p_3a_295
ref	0	i	#coq-Arrays-i_3a_293
ref	0	L	#coq-Arrays-L_3a_294
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	harray	#coq-Arrays-Realization_2e_harray
ref	0	L	#coq-Arrays-L_3a_294
ref	0	p	#coq-Arrays-p_3a_295
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
def	0	v	coq-Arrays-v_3a_296
ref	0	L	#coq-Arrays-L_3a_294
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	hcell	#coq-Arrays-Realization_2e_hcell
ref	0	v	#coq-Arrays-v_3a_296
ref	0	p	#coq-Arrays-p_3a_295
ref	0	i	#coq-Arrays-i_3a_293
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
ref	0	∀	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
def	0	w	coq-Arrays-w_3a_297
ref	0	,	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
ref	0	hcell	#coq-Arrays-Realization_2e_hcell
ref	0	w	#coq-Arrays-w_3a_297
ref	0	p	#coq-Arrays-p_3a_295
ref	0	i	#coq-Arrays-i_3a_293
ref	0	\−∗	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	harray	#coq-Arrays-Realization_2e_harray
ref	0	w	#coq-Arrays-w_3a_297
ref	0	L	#coq-Arrays-L_3a_294
ref	0	p	#coq-Arrays-p_3a_295
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
"#

/-- Links of the Coq block `(links := 61)`. -/
def b61 : String := r#"
def	0	hseg_focus_relative	coq-Arrays-Realization_2e_hseg_focus_relative
def	0	k	coq-Arrays-k_3a_300
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	L	coq-Arrays-L_3a_301
def	0	p	coq-Arrays-p_3a_302
def	0	j	coq-Arrays-j_3a_303
ref	0	k	#coq-Arrays-k_3a_300
ref	0	L	#coq-Arrays-L_3a_301
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hseg	#coq-Arrays-Realization_2e_hseg
ref	0	L	#coq-Arrays-L_3a_301
ref	0	p	#coq-Arrays-p_3a_302
ref	0	j	#coq-Arrays-j_3a_303
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
def	0	v	coq-Arrays-v_3a_304
ref	0	k	#coq-Arrays-k_3a_300
ref	0	L	#coq-Arrays-L_3a_301
ref	0	hcell	#coq-Arrays-Realization_2e_hcell
ref	0	v	#coq-Arrays-v_3a_304
ref	0	p	#coq-Arrays-p_3a_302
ref	0	j	#coq-Arrays-j_3a_303
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	k	#coq-Arrays-k_3a_300
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
ref	0	∀	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
def	0	w	coq-Arrays-w_3a_305
ref	0	,	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
ref	0	hcell	#coq-Arrays-Realization_2e_hcell
ref	0	w	#coq-Arrays-w_3a_305
ref	0	p	#coq-Arrays-p_3a_302
ref	0	j	#coq-Arrays-j_3a_303
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	k	#coq-Arrays-k_3a_300
ref	0	\−∗	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	hseg	#coq-Arrays-Realization_2e_hseg
ref	0	k	#coq-Arrays-k_3a_300
ref	0	w	#coq-Arrays-w_3a_305
ref	0	L	#coq-Arrays-L_3a_301
ref	0	p	#coq-Arrays-p_3a_302
ref	0	j	#coq-Arrays-j_3a_303
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
"#

/-- Links of the Coq block `(links := 62)`. -/
def b62 : String := r#"
ref	0	hseg_focus_relative	#coq-Arrays-Realization_2e_hseg_focus_relative
"#

/-- Links of the Coq block `(links := 63)`. -/
def b63 : String := r#"
def	0	hseg_focus	coq-Arrays-Realization_2e_hseg_focus
def	0	i	coq-Arrays-i_3a_306
def	0	L	coq-Arrays-L_3a_307
def	0	p	coq-Arrays-p_3a_308
def	0	j	coq-Arrays-j_3a_309
ref	0	i	#coq-Arrays-i_3a_306
ref	0	-	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	j	#coq-Arrays-j_3a_309
ref	0	L	#coq-Arrays-L_3a_307
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hseg	#coq-Arrays-Realization_2e_hseg
ref	0	L	#coq-Arrays-L_3a_307
ref	0	p	#coq-Arrays-p_3a_308
ref	0	j	#coq-Arrays-j_3a_309
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
def	0	v	coq-Arrays-v_3a_310
ref	0	L	#coq-Arrays-L_3a_307
ref	0	hcell	#coq-Arrays-Realization_2e_hcell
ref	0	v	#coq-Arrays-v_3a_310
ref	0	p	#coq-Arrays-p_3a_308
ref	0	i	#coq-Arrays-i_3a_306
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
ref	0	∀	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
def	0	w	coq-Arrays-w_3a_311
ref	0	,	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
ref	0	hcell	#coq-Arrays-Realization_2e_hcell
ref	0	w	#coq-Arrays-w_3a_311
ref	0	p	#coq-Arrays-p_3a_308
ref	0	i	#coq-Arrays-i_3a_306
ref	0	\−∗	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	hseg	#coq-Arrays-Realization_2e_hseg
ref	0	w	#coq-Arrays-w_3a_311
ref	0	L	#coq-Arrays-L_3a_307
ref	0	p	#coq-Arrays-p_3a_308
ref	0	j	#coq-Arrays-j_3a_309
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	hseg_focus_relative	#coq-Arrays-Realization_2e_hseg_focus_relative
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	hseg_focus	#coq-Arrays-Realization_2e_hseg_focus
"#

/-- Links of the Coq block `(links := 64)`. -/
def b64 : String := r#"
def	0	harray_focus	coq-Arrays-Realization_2e_harray_focus
def	0	i	coq-Arrays-i_3a_312
def	0	L	coq-Arrays-L_3a_313
def	0	p	coq-Arrays-p_3a_314
ref	0	i	#coq-Arrays-i_3a_312
ref	0	L	#coq-Arrays-L_3a_313
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	harray	#coq-Arrays-Realization_2e_harray
ref	0	L	#coq-Arrays-L_3a_313
ref	0	p	#coq-Arrays-p_3a_314
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
def	0	v	coq-Arrays-v_3a_315
ref	0	L	#coq-Arrays-L_3a_313
ref	0	hcell	#coq-Arrays-Realization_2e_hcell
ref	0	v	#coq-Arrays-v_3a_315
ref	0	p	#coq-Arrays-p_3a_314
ref	0	i	#coq-Arrays-i_3a_312
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
ref	0	∀	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
def	0	w	coq-Arrays-w_3a_316
ref	0	,	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
ref	0	hcell	#coq-Arrays-Realization_2e_hcell
ref	0	w	#coq-Arrays-w_3a_316
ref	0	p	#coq-Arrays-p_3a_314
ref	0	i	#coq-Arrays-i_3a_312
ref	0	\−∗	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	harray	#coq-Arrays-Realization_2e_harray
ref	0	w	#coq-Arrays-w_3a_316
ref	0	L	#coq-Arrays-L_3a_313
ref	0	p	#coq-Arrays-p_3a_314
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	harray	#coq-Arrays-Realization_2e_harray
ref	0	hseg_focus	#coq-Arrays-Realization_2e_hseg_focus
ref	0	-	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	hforall_specialize	#coq-LibSepReference-SepSimplArgs_2e_hforall_specialize
ref	0	harray_focus	#coq-Arrays-Realization_2e_harray_focus
"#

/-- Links of the Coq block `(links := 65)`. -/
def b65 : String := r#"
def	0	harray_focus_read	coq-Arrays-Realization_2e_harray_focus_read
def	0	i	coq-Arrays-i_3a_317
def	0	L	coq-Arrays-L_3a_318
def	0	p	coq-Arrays-p_3a_319
ref	0	i	#coq-Arrays-i_3a_317
ref	0	L	#coq-Arrays-L_3a_318
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	harray	#coq-Arrays-Realization_2e_harray
ref	0	L	#coq-Arrays-L_3a_318
ref	0	p	#coq-Arrays-p_3a_319
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
def	0	v	coq-Arrays-v_3a_320
ref	0	L	#coq-Arrays-L_3a_318
ref	0	hcell	#coq-Arrays-Realization_2e_hcell
ref	0	v	#coq-Arrays-v_3a_320
ref	0	p	#coq-Arrays-p_3a_319
ref	0	i	#coq-Arrays-i_3a_317
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	hcell	#coq-Arrays-Realization_2e_hcell
ref	0	v	#coq-Arrays-v_3a_320
ref	0	p	#coq-Arrays-p_3a_319
ref	0	i	#coq-Arrays-i_3a_317
ref	0	\−∗	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	harray	#coq-Arrays-Realization_2e_harray
ref	0	L	#coq-Arrays-L_3a_318
ref	0	p	#coq-Arrays-p_3a_319
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
"#

/-- Links of the Coq block `(links := 66)`. -/
def b66 : String := r#"
ref	0	harray_focus_read	#coq-Arrays-Realization_2e_harray_focus_read
"#

/-- Links of the Coq block `(links := 67)`. -/
def b67 : String := r#"
def	0	val_ptr_add	coq-Arrays-Realization_2e_val_ptr_add
ref	0	prim	#coq-LibSepReference-prim
"#

/-- Links of the Coq block `(links := 68)`. -/
def b68 : String := r#"
def	0	eval_ptr_add	coq-Arrays-Realization_2e_eval_ptr_add
def	0	p	coq-Arrays-p_3a_323
def	0	n	coq-Arrays-n_3a_324
def	0	s	coq-Arrays-s_3a_325
def	0	Q	coq-Arrays-Q_3a_326
ref	0	p	#coq-Arrays-p_3a_323
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	n	#coq-Arrays-n_3a_324
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-Arrays-Q_3a_326
ref	0	val_loc	#coq-LibSepReference-val_loc
ref	0	s	#coq-Arrays-s_3a_325
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	eval	#coq-LibSepReference-eval
ref	0	s	#coq-Arrays-s_3a_325
ref	0	val_ptr_add	#coq-Arrays-Realization_2e_val_ptr_add
ref	0	val_loc	#coq-LibSepReference-val_loc
ref	0	p	#coq-Arrays-p_3a_323
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	n	#coq-Arrays-n_3a_324
ref	0	Q	#coq-Arrays-Q_3a_326
def	0	triple_ptr_add	coq-Arrays-Realization_2e_triple_ptr_add
def	0	p	coq-Arrays-p_3a_329
ref	0	loc	#coq-LibSepReference-loc
def	0	n	coq-Arrays-n_3a_330
ref	0	p	#coq-Arrays-p_3a_329
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	n	#coq-Arrays-n_3a_330
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_ptr_add	#coq-Arrays-Realization_2e_val_ptr_add
ref	0	p	#coq-Arrays-p_3a_329
ref	0	n	#coq-Arrays-n_3a_330
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
def	0	r	coq-Arrays-r_3a_331
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Arrays-r_3a_331
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_loc	#coq-LibSepReference-val_loc
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	eval_ptr_add	#coq-Arrays-Realization_2e_eval_ptr_add
ref	0	hempty_inv	#coq-LibSepReference-SepSimplArgs_2e_hempty_inv
ref	0	hpure_intro	#coq-LibSepReference-SepSimplArgs_2e_hpure_intro
"#

/-- Links of the Coq block `(links := 69)`. -/
def b69 : String := r#"
ref	0	loc	#coq-LibSepReference-loc
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
"#

/-- Links of the Coq block `(links := 70)`. -/
def b70 : String := r#"
def	0	triple_ptr_add_nonneg	coq-Arrays-Realization_2e_triple_ptr_add_nonneg
def	0	p	coq-Arrays-p_3a_332
ref	0	loc	#coq-LibSepReference-loc
def	0	n	coq-Arrays-n_3a_333
ref	0	n	#coq-Arrays-n_3a_333
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_ptr_add	#coq-Arrays-Realization_2e_val_ptr_add
ref	0	p	#coq-Arrays-p_3a_332
ref	0	n	#coq-Arrays-n_3a_333
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
def	0	r	coq-Arrays-r_3a_334
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Arrays-r_3a_334
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_loc	#coq-LibSepReference-val_loc
ref	0	p	#coq-Arrays-p_3a_332
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	triple_conseq	#coq-LibSepReference-triple_conseq
ref	0	triple_ptr_add	#coq-Arrays-Realization_2e_triple_ptr_add
"#

/-- Links of the Coq block `(links := 71)`. -/
def b71 : String := r#"
def	0	val_alloc	coq-Arrays-Realization_2e_val_alloc
ref	0	val	#coq-LibSepReference-val
def	0	eval_alloc	coq-Arrays-Realization_2e_eval_alloc
def	0	n	coq-Arrays-n_3a_337
def	0	sa	coq-Arrays-sa_3a_338
def	0	Q	coq-Arrays-Q_3a_339
ref	0	n	#coq-Arrays-n_3a_337
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	p	coq-Arrays-p_3a_340
def	0	sb	coq-Arrays-sb_3a_341
ref	0	sb	#coq-Arrays-sb_3a_341
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Fmap.conseq	@LibSepReference
ref	0	val_uninit	#coq-LibSepReference-val_uninit
ref	0	p	#coq-Arrays-p_3a_340
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	p	#coq-Arrays-p_3a_340
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	null	#coq-LibSepReference-null
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Fmap.disjoint	@LibSepReference
ref	0	sa	#coq-Arrays-sa_3a_338
ref	0	sb	#coq-Arrays-sb_3a_341
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-Arrays-Q_3a_339
ref	0	val_loc	#coq-LibSepReference-val_loc
ref	0	p	#coq-Arrays-p_3a_340
ref	0	sb	#coq-Arrays-sb_3a_341
ref	0	\	#coq-LibSepReference-11dbc5cc324072f557c3f348a31ba1a0
ref	0	u	#coq-LibSepReference-11dbc5cc324072f557c3f348a31ba1a0
ref	0	sa	#coq-Arrays-sa_3a_338
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	eval	#coq-LibSepReference-eval
ref	0	sa	#coq-Arrays-sa_3a_338
ref	0	val_alloc	#coq-Arrays-Realization_2e_val_alloc
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	n	#coq-Arrays-n_3a_337
ref	0	Q	#coq-Arrays-Q_3a_339
"#

/-- Links of the Coq block `(links := 72)`. -/
def b72 : String := r#"
def	0	hrange	coq-Arrays-Realization_2e_hrange
def	0	L	coq-Arrays-L_3a_344
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	val	#coq-LibSepReference-val
def	0	p	coq-Arrays-p_3a_345
ref	0	loc	#coq-LibSepReference-loc
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	L	#coq-Arrays-L_3a_344
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-Arrays-p_3a_345
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	hrange	@Arrays
ref	0	p	#coq-Arrays-p_3a_345
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	1	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
def	0	hrange_intro	coq-Arrays-Realization_2e_hrange_intro
def	0	L	coq-Arrays-L_3a_348
def	0	p	coq-Arrays-p_3a_349
ref	0	hrange	#coq-Arrays-Realization_2e_hrange
ref	0	L	#coq-Arrays-L_3a_348
ref	0	p	#coq-Arrays-p_3a_349
ref	0	Fmap.conseq	@LibSepReference
ref	0	L	#coq-Arrays-L_3a_348
ref	0	p	#coq-Arrays-p_3a_349
ref	0	hempty_intro	#coq-LibSepReference-SepSimplArgs_2e_hempty_intro
ref	0	hstar_intro	#coq-LibSepReference-SepSimplArgs_2e_hstar_intro
ref	0	hsingle_intro	#coq-LibSepReference-SepSimplArgs_2e_hsingle_intro
ref	0	Fmap.disjoint_single_conseq	@LibSepReference
"#

/-- Links of the Coq block `(links := 73)`. -/
def b73 : String := r#"
def	0	triple_alloc	coq-Arrays-Realization_2e_triple_alloc
def	0	n	coq-Arrays-n_3a_350
ref	0	n	#coq-Arrays-n_3a_350
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_alloc	#coq-Arrays-Realization_2e_val_alloc
ref	0	n	#coq-Arrays-n_3a_350
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
ref	0	funloc	#coq-LibSepReference-d1e35cef49ddf53b46b670034b3362a0
def	0	p	coq-Arrays-p_3a_351
ref	0	⇒	#coq-LibSepReference-d1e35cef49ddf53b46b670034b3362a0
ref	0	hrange	#coq-Arrays-Realization_2e_hrange
ref	0	val_uninit	#coq-LibSepReference-val_uninit
ref	0	p	#coq-Arrays-p_3a_351
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	p	#coq-Arrays-p_3a_351
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	null	#coq-LibSepReference-null
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	eval_alloc	#coq-Arrays-Realization_2e_eval_alloc
ref	0	hempty_inv	#coq-LibSepReference-SepSimplArgs_2e_hempty_inv
ref	0	hexists_intro	#coq-LibSepReference-SepSimplArgs_2e_hexists_intro
ref	0	hstar_hpure_l	#coq-LibSepReference-SepSimplArgs_2e_hstar_hpure_l
ref	0	Fmap.union_empty_r	@LibSepReference
ref	0	hstar_hpure_r	#coq-LibSepReference-SepSimplArgs_2e_hstar_hpure_r
ref	0	hrange_intro	#coq-Arrays-Realization_2e_hrange_intro
"#

/-- Links of the Coq block `(links := 74)`. -/
def b74 : String := r#"
ref	0	NotationForVariables	#coq-LibSepVar-NotationForVariables
"#

/-- Links of the Coq block `(links := 75)`. -/
def b75 : String := r#"
def	0	val_array_length	coq-Arrays-Realization_2e_val_array_length
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fun	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	⇒	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	val_get	#coq-LibSepReference-val_get
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 76)`. -/
def b76 : String := r#"
def	0	val_array_get	coq-Arrays-Realization_2e_val_array_get
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fun	#coq-LibSepReference-bfe3f2ff4c10f23c7c7f24aa5367bca5
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i_27_
ref	0	i	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i_27_
ref	0	⇒	#coq-LibSepReference-bfe3f2ff4c10f23c7c7f24aa5367bca5
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p1_27_
ref	0	p₁	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p1_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	val_ptr_add	#coq-Arrays-Realization_2e_val_ptr_add
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	q	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	val_ptr_add	#coq-Arrays-Realization_2e_val_ptr_add
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p1_27_
ref	0	p₁	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p1_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i_27_
ref	0	i	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	val_get	#coq-LibSepReference-val_get
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	q	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 77)`. -/
def b77 : String := r#"
def	0	val_array_set	coq-Arrays-Realization_2e_val_array_set
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fun	#coq-LibSepReference-bfe3f2ff4c10f23c7c7f24aa5367bca5
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i_27_
ref	0	i	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_v_27_
ref	0	v	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_v_27_
ref	0	⇒	#coq-LibSepReference-bfe3f2ff4c10f23c7c7f24aa5367bca5
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p1_27_
ref	0	p₁	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p1_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	val_ptr_add	#coq-Arrays-Realization_2e_val_ptr_add
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	q	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	val_ptr_add	#coq-Arrays-Realization_2e_val_ptr_add
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p1_27_
ref	0	p₁	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p1_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i_27_
ref	0	i	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	val_set	#coq-LibSepReference-val_set
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	q	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_v_27_
ref	0	v	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_v_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 78)`. -/
def b78 : String := r#"
def	0	val_array_fill	coq-Arrays-Realization_2e_val_array_fill
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fix	#coq-LibSepReference-06de39bf13088f4f90583983ce65e722
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i_27_
ref	0	i	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_v_27_
ref	0	v	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_v_27_
ref	0	⇒	#coq-LibSepReference-06de39bf13088f4f90583983ce65e722
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	b	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	>	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a_x__27__3e__27__x
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	if	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_end_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	b	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	then	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_end_27_
ref	0	val_array_set	#coq-Arrays-Realization_2e_val_array_set
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i_27_
ref	0	i	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_v_27_
ref	0	v	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_v_27_
ref	0	;	#coq-LibSepReference-56accb00428c2a6753c1055752721c75
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	m	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	-	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a_x__27_-_27__x
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_j_27_
ref	0	j	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_j_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i_27_
ref	0	i	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i_27_
ref	0	+	#coq-LibSepReference-590da34eb63eef1c68773c655749c128
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_j_27_
ref	0	j	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_j_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	m	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_v_27_
ref	0	v	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_v_27_
ref	0	end	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_end_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 79)`. -/
def b79 : String := r#"
def	0	val_array_make	coq-Arrays-Realization_2e_val_array_make
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fun	#coq-LibSepReference-bfe3f2ff4c10f23c7c7f24aa5367bca5
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_v_27_
ref	0	v	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_v_27_
ref	0	⇒	#coq-LibSepReference-bfe3f2ff4c10f23c7c7f24aa5367bca5
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	m	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	+	#coq-LibSepReference-590da34eb63eef1c68773c655749c128
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	val_alloc	#coq-Arrays-Realization_2e_val_alloc
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	m	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	val_set	#coq-LibSepReference-val_set
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	;	#coq-LibSepReference-56accb00428c2a6753c1055752721c75
ref	0	val_array_fill	#coq-Arrays-Realization_2e_val_array_fill
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_v_27_
ref	0	v	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_v_27_
ref	0	;	#coq-LibSepReference-56accb00428c2a6753c1055752721c75
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 80)`. -/
def b80 : String := r#"
ref	0	hheader	#coq-Arrays-Realization_2e_hheader
"#

/-- Links of the Coq block `(links := 81)`. -/
def b81 : String := r#"
def	0	triple_array_length_hheader	coq-Arrays-Realization_2e_triple_array_length_hheader
def	0	n	coq-Arrays-n_3a_354
def	0	p	coq-Arrays-p_3a_355
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_array_length	#coq-Arrays-Realization_2e_val_array_length
ref	0	p	#coq-Arrays-p_3a_355
ref	0	hheader	#coq-Arrays-Realization_2e_hheader
ref	0	n	#coq-Arrays-n_3a_354
ref	0	p	#coq-Arrays-p_3a_355
def	0	r	coq-Arrays-r_3a_356
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Arrays-r_3a_356
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Arrays-n_3a_354
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	hheader	#coq-Arrays-Realization_2e_hheader
ref	0	n	#coq-Arrays-n_3a_354
ref	0	p	#coq-Arrays-p_3a_355
ref	0	hheader	#coq-Arrays-Realization_2e_hheader
def	0	triple_array_get_hcell	coq-Arrays-Realization_2e_triple_array_get_hcell
def	0	v	coq-Arrays-v_3a_357
def	0	p	coq-Arrays-p_3a_358
def	0	i	coq-Arrays-i_3a_359
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_array_get	#coq-Arrays-Realization_2e_val_array_get
ref	0	p	#coq-Arrays-p_3a_358
ref	0	i	#coq-Arrays-i_3a_359
ref	0	hcell	#coq-Arrays-Realization_2e_hcell
ref	0	v	#coq-Arrays-v_3a_357
ref	0	p	#coq-Arrays-p_3a_358
ref	0	i	#coq-Arrays-i_3a_359
def	0	r	coq-Arrays-r_3a_360
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Arrays-r_3a_360
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	v	#coq-Arrays-v_3a_357
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	hcell	#coq-Arrays-Realization_2e_hcell
ref	0	v	#coq-Arrays-v_3a_357
ref	0	p	#coq-Arrays-p_3a_358
ref	0	i	#coq-Arrays-i_3a_359
ref	0	hcell	#coq-Arrays-Realization_2e_hcell
def	0	triple_array_set_hcell	coq-Arrays-Realization_2e_triple_array_set_hcell
def	0	p	coq-Arrays-p_3a_361
def	0	i	coq-Arrays-i_3a_362
def	0	v	coq-Arrays-v_3a_363
def	0	w	coq-Arrays-w_3a_364
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_array_set	#coq-Arrays-Realization_2e_val_array_set
ref	0	p	#coq-Arrays-p_3a_361
ref	0	i	#coq-Arrays-i_3a_362
ref	0	v	#coq-Arrays-v_3a_363
ref	0	hcell	#coq-Arrays-Realization_2e_hcell
ref	0	w	#coq-Arrays-w_3a_364
ref	0	p	#coq-Arrays-p_3a_361
ref	0	i	#coq-Arrays-i_3a_362
ref	0	hcell	#coq-Arrays-Realization_2e_hcell
ref	0	v	#coq-Arrays-v_3a_363
ref	0	p	#coq-Arrays-p_3a_361
ref	0	i	#coq-Arrays-i_3a_362
ref	0	hcell	#coq-Arrays-Realization_2e_hcell
"#

/-- Links of the Coq block `(links := 82)`. -/
def b82 : String := r#"
def	0	triple_array_get_hseg	coq-Arrays-Realization_2e_triple_array_get_hseg
def	0	L	coq-Arrays-L_3a_365
def	0	p	coq-Arrays-p_3a_366
def	0	i	coq-Arrays-i_3a_367
def	0	j	coq-Arrays-j_3a_368
ref	0	i	#coq-Arrays-i_3a_367
ref	0	-	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	j	#coq-Arrays-j_3a_368
ref	0	L	#coq-Arrays-L_3a_365
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_array_get	#coq-Arrays-Realization_2e_val_array_get
ref	0	p	#coq-Arrays-p_3a_366
ref	0	i	#coq-Arrays-i_3a_367
ref	0	hseg	#coq-Arrays-Realization_2e_hseg
ref	0	L	#coq-Arrays-L_3a_365
ref	0	p	#coq-Arrays-p_3a_366
ref	0	j	#coq-Arrays-j_3a_368
def	0	r	coq-Arrays-r_3a_369
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Arrays-r_3a_369
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	L	#coq-Arrays-L_3a_365
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	hseg	#coq-Arrays-Realization_2e_hseg
ref	0	L	#coq-Arrays-L_3a_365
ref	0	p	#coq-Arrays-p_3a_366
ref	0	j	#coq-Arrays-j_3a_368
ref	0	hseg_focus	#coq-Arrays-Realization_2e_hseg_focus
ref	0	triple_array_get_hcell	#coq-Arrays-Realization_2e_triple_array_get_hcell
ref	0	hforall_specialize	#coq-LibSepReference-SepSimplArgs_2e_hforall_specialize
def	0	triple_array_set_hseg	coq-Arrays-Realization_2e_triple_array_set_hseg
def	0	L	coq-Arrays-L_3a_370
def	0	p	coq-Arrays-p_3a_371
def	0	i	coq-Arrays-i_3a_372
def	0	j	coq-Arrays-j_3a_373
def	0	v	coq-Arrays-v_3a_374
ref	0	i	#coq-Arrays-i_3a_372
ref	0	-	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	j	#coq-Arrays-j_3a_373
ref	0	L	#coq-Arrays-L_3a_370
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_array_set	#coq-Arrays-Realization_2e_val_array_set
ref	0	p	#coq-Arrays-p_3a_371
ref	0	i	#coq-Arrays-i_3a_372
ref	0	v	#coq-Arrays-v_3a_374
ref	0	hseg	#coq-Arrays-Realization_2e_hseg
ref	0	L	#coq-Arrays-L_3a_370
ref	0	p	#coq-Arrays-p_3a_371
ref	0	j	#coq-Arrays-j_3a_373
ref	0	hseg	#coq-Arrays-Realization_2e_hseg
ref	0	v	#coq-Arrays-v_3a_374
ref	0	L	#coq-Arrays-L_3a_370
ref	0	p	#coq-Arrays-p_3a_371
ref	0	j	#coq-Arrays-j_3a_373
ref	0	hseg_focus	#coq-Arrays-Realization_2e_hseg_focus
ref	0	triple_array_set_hcell	#coq-Arrays-Realization_2e_triple_array_set_hcell
ref	0	hforall_specialize	#coq-LibSepReference-SepSimplArgs_2e_hforall_specialize
def	0	hseg_eq_hrange	coq-Arrays-Realization_2e_hseg_eq_hrange
def	0	L	coq-Arrays-L_3a_375
def	0	p	coq-Arrays-p_3a_376
ref	0	hseg	#coq-Arrays-Realization_2e_hseg
ref	0	L	#coq-Arrays-L_3a_375
ref	0	p	#coq-Arrays-p_3a_376
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	hrange	#coq-Arrays-Realization_2e_hrange
ref	0	L	#coq-Arrays-L_3a_375
ref	0	p	#coq-Arrays-p_3a_376
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
def	0	L	coq-Arrays-L_3a_377
def	0	k	coq-Arrays-k_3a_378
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	p	coq-Arrays-p_3a_379
ref	0	hseg	#coq-Arrays-Realization_2e_hseg
ref	0	L	#coq-Arrays-L_3a_377
ref	0	p	#coq-Arrays-p_3a_379
ref	0	k	#coq-Arrays-k_3a_378
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	hrange	#coq-Arrays-Realization_2e_hrange
ref	0	L	#coq-Arrays-L_3a_377
ref	0	p	#coq-Arrays-p_3a_379
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	k	#coq-Arrays-k_3a_378
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	hcell	#coq-Arrays-Realization_2e_hcell
ref	0	himpl_of_eq	@LibSepReference
ref	0	himpl_of_eq	@LibSepReference
def	0	triple_array_fill	coq-Arrays-Realization_2e_triple_array_fill
def	0	n	coq-Arrays-n_3a_383
def	0	L	coq-Arrays-L_3a_384
def	0	p	coq-Arrays-p_3a_385
def	0	i	coq-Arrays-i_3a_386
def	0	v	coq-Arrays-v_3a_387
ref	0	n	#coq-Arrays-n_3a_383
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	L	#coq-Arrays-L_3a_384
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_array_fill	#coq-Arrays-Realization_2e_val_array_fill
ref	0	p	#coq-Arrays-p_3a_385
ref	0	i	#coq-Arrays-i_3a_386
ref	0	n	#coq-Arrays-n_3a_383
ref	0	v	#coq-Arrays-v_3a_387
ref	0	hseg	#coq-Arrays-Realization_2e_hseg
ref	0	L	#coq-Arrays-L_3a_384
ref	0	p	#coq-Arrays-p_3a_385
ref	0	i	#coq-Arrays-i_3a_386
ref	0	hseg	#coq-Arrays-Realization_2e_hseg
ref	0	v	#coq-Arrays-v_3a_387
ref	0	p	#coq-Arrays-p_3a_385
ref	0	i	#coq-Arrays-i_3a_386
ref	0	triple_array_set_hseg	#coq-Arrays-Realization_2e_triple_array_set_hseg
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	hseg_cons	#coq-Arrays-Realization_2e_hseg_cons
ref	0	hseg_cons	#coq-Arrays-Realization_2e_hseg_cons
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	-	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'-'_x
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	triple_array_make_hseg	coq-Arrays-Realization_2e_triple_array_make_hseg
def	0	n	coq-Arrays-n_3a_388
def	0	v	coq-Arrays-v_3a_389
ref	0	n	#coq-Arrays-n_3a_388
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_array_make	#coq-Arrays-Realization_2e_val_array_make
ref	0	n	#coq-Arrays-n_3a_388
ref	0	v	#coq-Arrays-v_3a_389
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
ref	0	funloc	#coq-LibSepReference-d1e35cef49ddf53b46b670034b3362a0
def	0	p	coq-Arrays-p_3a_390
ref	0	⇒	#coq-LibSepReference-d1e35cef49ddf53b46b670034b3362a0
ref	0	hheader	#coq-Arrays-Realization_2e_hheader
ref	0	p	#coq-Arrays-p_3a_390
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	hseg	#coq-Arrays-Realization_2e_hseg
ref	0	v	#coq-Arrays-v_3a_389
ref	0	p	#coq-Arrays-p_3a_390
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	hheader_eq	#coq-Arrays-Realization_2e_hheader_eq
ref	0	hseg_eq_hrange	#coq-Arrays-Realization_2e_hseg_eq_hrange
ref	0	triple_array_fill	#coq-Arrays-Realization_2e_triple_array_fill
ref	0	himpl_of_eq	@LibSepReference
"#

/-- Links of the Coq block `(links := 83)`. -/
def b83 : String := r#"
def	0	triple_array_get	coq-Arrays-Realization_2e_triple_array_get
def	0	L	coq-Arrays-L_3a_393
def	0	p	coq-Arrays-p_3a_394
def	0	i	coq-Arrays-i_3a_395
ref	0	i	#coq-Arrays-i_3a_395
ref	0	L	#coq-Arrays-L_3a_393
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_array_get	#coq-Arrays-Realization_2e_val_array_get
ref	0	p	#coq-Arrays-p_3a_394
ref	0	i	#coq-Arrays-i_3a_395
ref	0	harray	#coq-Arrays-Realization_2e_harray
ref	0	L	#coq-Arrays-L_3a_393
ref	0	p	#coq-Arrays-p_3a_394
def	0	r	coq-Arrays-r_3a_396
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Arrays-r_3a_396
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	L	#coq-Arrays-L_3a_393
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	harray	#coq-Arrays-Realization_2e_harray
ref	0	L	#coq-Arrays-L_3a_393
ref	0	p	#coq-Arrays-p_3a_394
ref	0	harray	#coq-Arrays-Realization_2e_harray
ref	0	triple_array_get_hseg	#coq-Arrays-Realization_2e_triple_array_get_hseg
ref	0	-	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	triple_array_set	coq-Arrays-Realization_2e_triple_array_set
def	0	L	coq-Arrays-L_3a_397
def	0	p	coq-Arrays-p_3a_398
def	0	i	coq-Arrays-i_3a_399
def	0	v	coq-Arrays-v_3a_400
ref	0	i	#coq-Arrays-i_3a_399
ref	0	L	#coq-Arrays-L_3a_397
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_array_set	#coq-Arrays-Realization_2e_val_array_set
ref	0	p	#coq-Arrays-p_3a_398
ref	0	i	#coq-Arrays-i_3a_399
ref	0	v	#coq-Arrays-v_3a_400
ref	0	harray	#coq-Arrays-Realization_2e_harray
ref	0	L	#coq-Arrays-L_3a_397
ref	0	p	#coq-Arrays-p_3a_398
ref	0	harray	#coq-Arrays-Realization_2e_harray
ref	0	v	#coq-Arrays-v_3a_400
ref	0	L	#coq-Arrays-L_3a_397
ref	0	p	#coq-Arrays-p_3a_398
ref	0	harray	#coq-Arrays-Realization_2e_harray
ref	0	triple_array_set_hseg	#coq-Arrays-Realization_2e_triple_array_set_hseg
ref	0	-	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	triple_array_length	coq-Arrays-Realization_2e_triple_array_length
def	0	L	coq-Arrays-L_3a_401
def	0	p	coq-Arrays-p_3a_402
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_array_length	#coq-Arrays-Realization_2e_val_array_length
ref	0	p	#coq-Arrays-p_3a_402
ref	0	harray	#coq-Arrays-Realization_2e_harray
ref	0	L	#coq-Arrays-L_3a_401
ref	0	p	#coq-Arrays-p_3a_402
def	0	r	coq-Arrays-r_3a_403
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Arrays-r_3a_403
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	L	#coq-Arrays-L_3a_401
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	harray	#coq-Arrays-Realization_2e_harray
ref	0	L	#coq-Arrays-L_3a_401
ref	0	p	#coq-Arrays-p_3a_402
ref	0	harray	#coq-Arrays-Realization_2e_harray
ref	0	triple_array_length_hheader	#coq-Arrays-Realization_2e_triple_array_length_hheader
def	0	triple_array_make	coq-Arrays-Realization_2e_triple_array_make
def	0	n	coq-Arrays-n_3a_404
def	0	v	coq-Arrays-v_3a_405
ref	0	n	#coq-Arrays-n_3a_404
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_array_make	#coq-Arrays-Realization_2e_val_array_make
ref	0	n	#coq-Arrays-n_3a_404
ref	0	v	#coq-Arrays-v_3a_405
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
ref	0	funloc	#coq-LibSepReference-d1e35cef49ddf53b46b670034b3362a0
def	0	p	coq-Arrays-p_3a_406
ref	0	⇒	#coq-LibSepReference-d1e35cef49ddf53b46b670034b3362a0
ref	0	harray	#coq-Arrays-Realization_2e_harray
ref	0	v	#coq-Arrays-v_3a_405
ref	0	p	#coq-Arrays-p_3a_406
ref	0	harray	#coq-Arrays-Realization_2e_harray
ref	0	triple_array_make_hseg	#coq-Arrays-Realization_2e_triple_array_make_hseg
ref	0	Realization	#coq-Arrays-Realization
"#

/-- Links of the Coq block `(links := 84)`. -/
def b84 : String := r#"
def	0	Pivot	coq-Arrays-Pivot
ref	0	QuickSort	#coq-Arrays-QuickSort
"#

/-- Links of the Coq block `(links := 85)`. -/
def b85 : String := r#"
def	0	val_array_swap	coq-Arrays-Pivot_2e_val_array_swap
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fun	#coq-LibSepReference-bfe3f2ff4c10f23c7c7f24aa5367bca5
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_j1_27_
ref	0	j₁	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_j1_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_j2_27_
ref	0	j₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_j2_27_
ref	0	⇒	#coq-LibSepReference-bfe3f2ff4c10f23c7c7f24aa5367bca5
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x1_27_
ref	0	x₁	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x1_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	val_array_get	#coq-Arrays-val_array_get
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_j1_27_
ref	0	j₁	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_j1_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x2_27_
ref	0	x₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x2_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	val_array_get	#coq-Arrays-val_array_get
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_j2_27_
ref	0	j₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_j2_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	val_array_set	#coq-Arrays-val_array_set
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_j1_27_
ref	0	j₁	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_j1_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x2_27_
ref	0	x₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x2_27_
ref	0	;	#coq-LibSepReference-56accb00428c2a6753c1055752721c75
ref	0	val_array_set	#coq-Arrays-val_array_set
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_j2_27_
ref	0	j₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_j2_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x1_27_
ref	0	x₁	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x1_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
def	0	val_pivot	coq-Arrays-Pivot_2e_val_pivot
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fix	#coq-LibSepReference-06de39bf13088f4f90583983ce65e722
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i_27_
ref	0	i	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	⇒	#coq-LibSepReference-06de39bf13088f4f90583983ce65e722
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	b	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	<	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a_x__27__3c__27__x
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	if	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	b	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	then	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i_27_
ref	0	i	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i_27_
ref	0	else	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x_27_
ref	0	x	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	val_array_get	#coq-Arrays-val_array_get
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i_27_
ref	0	i	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_j_27_
ref	0	j	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_j_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i_27_
ref	0	i	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i_27_
ref	0	+	#coq-LibSepReference-590da34eb63eef1c68773c655749c128
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_y_27_
ref	0	y	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_y_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	val_array_get	#coq-Arrays-val_array_get
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_j_27_
ref	0	j	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_j_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	m	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	-	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a_x__27_-_27__x
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c_27_
ref	0	c	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_y_27_
ref	0	y	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_y_27_
ref	0	≤	#coq-LibSepReference-9ff281c3872a35aaa31aa0ff16f0b827
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x_27_
ref	0	x	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	if	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c_27_
ref	0	c	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c_27_
ref	0	then	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	val_array_swap	#coq-Arrays-Pivot_2e_val_array_swap
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i_27_
ref	0	i	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_j_27_
ref	0	j	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_j_27_
ref	0	;	#coq-LibSepReference-56accb00428c2a6753c1055752721c75
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_j_27_
ref	0	j	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_j_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	m	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	else	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_k_27_
ref	0	k	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_k_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i_27_
ref	0	i	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i_27_
ref	0	+	#coq-LibSepReference-590da34eb63eef1c68773c655749c128
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	m	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	val_array_swap	#coq-Arrays-Pivot_2e_val_array_swap
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_j_27_
ref	0	j	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_j_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_k_27_
ref	0	k	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_k_27_
ref	0	;	#coq-LibSepReference-56accb00428c2a6753c1055752721c75
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i_27_
ref	0	i	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	m	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 86)`. -/
def b86 : String := r#"
def	0	triple_array_get_hseg_vals_int	coq-Arrays-Pivot_2e_triple_array_get_hseg_vals_int
def	0	L	coq-Arrays-L_3a_409
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
def	0	p	coq-Arrays-p_3a_410
def	0	i	coq-Arrays-i_3a_411
def	0	j	coq-Arrays-j_3a_412
ref	0	i	#coq-Arrays-i_3a_411
ref	0	-	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	j	#coq-Arrays-j_3a_412
ref	0	L	#coq-Arrays-L_3a_409
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_array_get	#coq-Arrays-val_array_get
ref	0	p	#coq-Arrays-p_3a_410
ref	0	i	#coq-Arrays-i_3a_411
ref	0	hseg	#coq-Arrays-hseg
ref	0	vals_int	#coq-Arrays-QuickSort_2e_vals_int
ref	0	L	#coq-Arrays-L_3a_409
ref	0	p	#coq-Arrays-p_3a_410
ref	0	j	#coq-Arrays-j_3a_412
def	0	r	coq-Arrays-r_3a_413
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Arrays-r_3a_413
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	L	#coq-Arrays-L_3a_409
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	hseg	#coq-Arrays-hseg
ref	0	vals_int	#coq-Arrays-QuickSort_2e_vals_int
ref	0	L	#coq-Arrays-L_3a_409
ref	0	p	#coq-Arrays-p_3a_410
ref	0	j	#coq-Arrays-j_3a_412
ref	0	triple_array_get_hseg	#coq-Arrays-triple_array_get_hseg
ref	0	vals_int	#coq-Arrays-QuickSort_2e_vals_int
"#

/-- Links of the Coq block `(links := 87)`. -/
def b87 : String := r#"
def	0	triple_array_swap_seg	coq-Arrays-Pivot_2e_triple_array_swap_seg
def	0	p	coq-Arrays-p_3a_414
def	0	i	coq-Arrays-i_3a_415
def	0	j₁	coq-Arrays-j1_3a_416
def	0	j₂	coq-Arrays-j2_3a_417
def	0	L	coq-Arrays-L_3a_418
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	val	#coq-LibSepReference-val
ref	0	j₁	#coq-Arrays-j1_3a_416
ref	0	-	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	i	#coq-Arrays-i_3a_415
ref	0	L	#coq-Arrays-L_3a_418
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	j₂	#coq-Arrays-j2_3a_417
ref	0	-	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	i	#coq-Arrays-i_3a_415
ref	0	L	#coq-Arrays-L_3a_418
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_array_swap	#coq-Arrays-Pivot_2e_val_array_swap
ref	0	p	#coq-Arrays-p_3a_414
ref	0	j₁	#coq-Arrays-j1_3a_416
ref	0	j₂	#coq-Arrays-j2_3a_417
ref	0	hseg	#coq-Arrays-hseg
ref	0	L	#coq-Arrays-L_3a_418
ref	0	p	#coq-Arrays-p_3a_414
ref	0	i	#coq-Arrays-i_3a_415
ref	0	hseg	#coq-Arrays-hseg
ref	0	L	#coq-Arrays-L_3a_418
ref	0	L	#coq-Arrays-L_3a_418
ref	0	L	#coq-Arrays-L_3a_418
ref	0	p	#coq-Arrays-p_3a_414
ref	0	i	#coq-Arrays-i_3a_415
ref	0	triple_array_get_hseg	#coq-Arrays-triple_array_get_hseg
ref	0	triple_array_get_hseg	#coq-Arrays-triple_array_get_hseg
ref	0	triple_array_set_hseg	#coq-Arrays-triple_array_set_hseg
ref	0	triple_array_set_hseg	#coq-Arrays-triple_array_set_hseg
"#

/-- Links of the Coq block `(links := 88)`. -/
def b88 : String := r#"
def	0	triple_array_swap_seg_lists	coq-Arrays-Pivot_2e_triple_array_swap_seg_lists
def	0	L₁	coq-Arrays-L1_3a_419
def	0	L₂	coq-Arrays-L2_3a_420
def	0	L₃	coq-Arrays-L3_3a_421
def	0	x	coq-Arrays-x_3a_422
def	0	y	coq-Arrays-y_3a_423
def	0	p	coq-Arrays-p_3a_424
def	0	i	coq-Arrays-i_3a_425
def	0	j₁	coq-Arrays-j1_3a_426
def	0	j₂	coq-Arrays-j2_3a_427
ref	0	j₁	#coq-Arrays-j1_3a_426
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	i	#coq-Arrays-i_3a_425
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	L₁	#coq-Arrays-L1_3a_419
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	j₂	#coq-Arrays-j2_3a_427
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	i	#coq-Arrays-i_3a_425
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	L₁	#coq-Arrays-L1_3a_419
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	L₂	#coq-Arrays-L2_3a_420
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_array_swap	#coq-Arrays-Pivot_2e_val_array_swap
ref	0	p	#coq-Arrays-p_3a_424
ref	0	j₁	#coq-Arrays-j1_3a_426
ref	0	j₂	#coq-Arrays-j2_3a_427
ref	0	hseg	#coq-Arrays-hseg
ref	0	L₁	#coq-Arrays-L1_3a_419
ref	0	x	#coq-Arrays-x_3a_422
ref	0	L₂	#coq-Arrays-L2_3a_420
ref	0	y	#coq-Arrays-y_3a_423
ref	0	L₃	#coq-Arrays-L3_3a_421
ref	0	p	#coq-Arrays-p_3a_424
ref	0	i	#coq-Arrays-i_3a_425
ref	0	hseg	#coq-Arrays-hseg
ref	0	L₁	#coq-Arrays-L1_3a_419
ref	0	y	#coq-Arrays-y_3a_423
ref	0	L₂	#coq-Arrays-L2_3a_420
ref	0	x	#coq-Arrays-x_3a_422
ref	0	L₃	#coq-Arrays-L3_3a_421
ref	0	p	#coq-Arrays-p_3a_424
ref	0	i	#coq-Arrays-i_3a_425
ref	0	Inhab_val	#coq-LibSepReference-Inhab_val
ref	0	triple_array_swap_seg	#coq-Arrays-Pivot_2e_triple_array_swap_seg
ref	0	himpl_of_eq	@LibSepReference
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 89)`. -/
def b89 : String := r#"
def	0	triple_array_swap_seg_self	coq-Arrays-Pivot_2e_triple_array_swap_seg_self
def	0	L	coq-Arrays-L_3a_428
def	0	p	coq-Arrays-p_3a_429
def	0	i	coq-Arrays-i_3a_430
def	0	j₁	coq-Arrays-j1_3a_431
def	0	j₂	coq-Arrays-j2_3a_432
ref	0	j₁	#coq-Arrays-j1_3a_431
ref	0	-	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	i	#coq-Arrays-i_3a_430
ref	0	L	#coq-Arrays-L_3a_428
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	j₂	#coq-Arrays-j2_3a_432
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	j₁	#coq-Arrays-j1_3a_431
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_array_swap	#coq-Arrays-Pivot_2e_val_array_swap
ref	0	p	#coq-Arrays-p_3a_429
ref	0	j₁	#coq-Arrays-j1_3a_431
ref	0	j₂	#coq-Arrays-j2_3a_432
ref	0	hseg	#coq-Arrays-hseg
ref	0	L	#coq-Arrays-L_3a_428
ref	0	p	#coq-Arrays-p_3a_429
ref	0	i	#coq-Arrays-i_3a_430
ref	0	hseg	#coq-Arrays-hseg
ref	0	L	#coq-Arrays-L_3a_428
ref	0	p	#coq-Arrays-p_3a_429
ref	0	i	#coq-Arrays-i_3a_430
ref	0	triple_array_swap_seg	#coq-Arrays-Pivot_2e_triple_array_swap_seg
"#

/-- Links of the Coq block `(links := 90)`. -/
def b90 : String := r#"
def	0	triple_pivot'	coq-Arrays-Pivot_2e_triple_pivot_27_
def	0	n	coq-Arrays-n_3a_433
def	0	p	coq-Arrays-p_3a_434
def	0	i	coq-Arrays-i_3a_435
def	0	L	coq-Arrays-L_3a_436
ref	0	n	#coq-Arrays-n_3a_433
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	L	#coq-Arrays-L_3a_436
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-Arrays-n_3a_433
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_pivot	#coq-Arrays-Pivot_2e_val_pivot
ref	0	p	#coq-Arrays-p_3a_434
ref	0	i	#coq-Arrays-i_3a_435
ref	0	n	#coq-Arrays-n_3a_433
ref	0	hseg	#coq-Arrays-hseg
ref	0	vals_int	#coq-Arrays-QuickSort_2e_vals_int
ref	0	L	#coq-Arrays-L_3a_436
ref	0	p	#coq-Arrays-p_3a_434
ref	0	i	#coq-Arrays-i_3a_435
def	0	r	coq-Arrays-r_3a_437
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	j	coq-Arrays-j_3a_438
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Arrays-r_3a_437
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	j	#coq-Arrays-j_3a_438
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	x	coq-Arrays-x_3a_439
def	0	L'	coq-Arrays-L_27__3a_440
def	0	L₁	coq-Arrays-L1_3a_441
def	0	L₂	coq-Arrays-L2_3a_442
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	hseg	#coq-Arrays-hseg
ref	0	vals_int	#coq-Arrays-QuickSort_2e_vals_int
ref	0	L'	#coq-Arrays-L_27__3a_440
ref	0	p	#coq-Arrays-p_3a_434
ref	0	i	#coq-Arrays-i_3a_435
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	permut	#coq-Arrays-QuickSort_2e_permut
ref	0	L	#coq-Arrays-L_3a_436
ref	0	L'	#coq-Arrays-L_27__3a_440
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	x	#coq-Arrays-x_3a_439
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	L	#coq-Arrays-L_3a_436
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	L'	#coq-Arrays-L_27__3a_440
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	L₁	#coq-Arrays-L1_3a_441
ref	0	x	#coq-Arrays-x_3a_439
ref	0	L₂	#coq-Arrays-L2_3a_442
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	j	#coq-Arrays-j_3a_438
ref	0	-	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	i	#coq-Arrays-i_3a_435
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	L₁	#coq-Arrays-L1_3a_441
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	list_of_le	#coq-Arrays-QuickSort_2e_list_of_le
ref	0	x	#coq-Arrays-x_3a_439
ref	0	L₁	#coq-Arrays-L1_3a_441
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	list_of_gt	#coq-Arrays-QuickSort_2e_list_of_gt
ref	0	x	#coq-Arrays-x_3a_439
ref	0	L₂	#coq-Arrays-L2_3a_442
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	permut_refl	#coq-Arrays-QuickSort_2e_permut_refl
ref	0	triple_array_get_hseg_vals_int	#coq-Arrays-Pivot_2e_triple_array_get_hseg_vals_int
ref	0	triple_array_get_hseg_vals_int	#coq-Arrays-Pivot_2e_triple_array_get_hseg_vals_int
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	triple_array_swap_seg_lists	#coq-Arrays-Pivot_2e_triple_array_swap_seg_lists
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	val	#coq-LibSepReference-val
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	val	#coq-LibSepReference-val
ref	0	vals_int	#coq-Arrays-QuickSort_2e_vals_int
ref	0	hseg_cons	#coq-Arrays-hseg_cons
ref	0	hseg_cons	#coq-Arrays-hseg_cons
ref	0	permut_trans	#coq-Arrays-QuickSort_2e_permut_trans
ref	0	permut_swap_first_two	#coq-Arrays-QuickSort_2e_permut_swap_first_two
ref	0	permut_cons	#coq-Arrays-QuickSort_2e_permut_cons
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	triple_array_swap_seg_self	#coq-Arrays-Pivot_2e_triple_array_swap_seg_self
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	hseg_last	#coq-Arrays-hseg_last
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	permut_length	#coq-Arrays-QuickSort_2e_permut_length
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	hseg_last_r	#coq-Arrays-hseg_last_r
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	permut_refl	#coq-Arrays-QuickSort_2e_permut_refl
ref	0	triple_array_swap_seg_lists	#coq-Arrays-Pivot_2e_triple_array_swap_seg_lists
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	vals_int	#coq-Arrays-QuickSort_2e_vals_int
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	val	#coq-LibSepReference-val
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	vals_int	#coq-Arrays-QuickSort_2e_vals_int
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	vals_int	#coq-Arrays-QuickSort_2e_vals_int
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	hseg_last	#coq-Arrays-hseg_last
ref	0	permut_length	#coq-Arrays-QuickSort_2e_permut_length
ref	0	hseg_last_r	#coq-Arrays-hseg_last_r
ref	0	permut_trans	#coq-Arrays-QuickSort_2e_permut_trans
ref	0	permut_swap_first_two	#coq-Arrays-QuickSort_2e_permut_swap_first_two
ref	0	permut_trans	#coq-Arrays-QuickSort_2e_permut_trans
ref	0	permut_swap_first_last	#coq-Arrays-QuickSort_2e_permut_swap_first_last
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	permut_last	#coq-Arrays-QuickSort_2e_permut_last
ref	0	permut_trans	#coq-Arrays-QuickSort_2e_permut_trans
ref	0	permut_cons	#coq-Arrays-QuickSort_2e_permut_cons
ref	0	permut_sym	#coq-Arrays-QuickSort_2e_permut_sym
ref	0	permut_swap_first_last	#coq-Arrays-QuickSort_2e_permut_swap_first_last
"#

/-- Links of the Coq block `(links := 91)`. -/
def b91 : String := r#"
ref	0	Pivot	#coq-Arrays-Pivot
"#

end SLF.Arrays.CoqLinks

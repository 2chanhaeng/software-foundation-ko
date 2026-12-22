/-!
The identifier links of the Coq blocks of `SLF.Wand`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace SLF.Wand.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	LibSepReference	@LibSepReference
ref	0	Repr	@Repr
ref	0	heap	#coq-LibSepReference-heap
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	val	#coq-LibSepReference-val
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	Hforall	coq-Wand-Hforall
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	hforall	coq-Wand-Hforall_2e_hforall
def	0	A	coq-Wand-A_3a_1
def	0	J	coq-Wand-J_3a_2
ref	0	A	#coq-Wand-A_3a_1
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
def	0	h	coq-Wand-h_3a_3
def	0	x	coq-Wand-x_3a_4
ref	0	J	#coq-Wand-J_3a_2
ref	0	x	#coq-Wand-x_3a_4
ref	0	h	#coq-Wand-h_3a_3
def	0	"	coq-Wand-9599e060d7bd0ca837a91b902691e7b4
ref	0	hforall	#coq-Wand-Hforall_2e_hforall
def	0	x₁	coq-Wand-x1_3a_5
ref	0	hforall	#coq-Wand-Hforall_2e_hforall
def	0	xn	coq-Wand-xn_3a_6
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	hforall_intro	coq-Wand-Hforall_2e_hforall_intro
def	0	A	coq-Wand-A_3a_7
def	0	J	coq-Wand-J_3a_8
ref	0	A	#coq-Wand-A_3a_7
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
def	0	h	coq-Wand-h_3a_9
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	x	coq-Wand-x_3a_10
ref	0	J	#coq-Wand-J_3a_8
ref	0	x	#coq-Wand-x_3a_10
ref	0	h	#coq-Wand-h_3a_9
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hforall	#coq-Wand-Hforall_2e_hforall
ref	0	J	#coq-Wand-J_3a_8
ref	0	h	#coq-Wand-h_3a_9
def	0	hforall_inv	coq-Wand-Hforall_2e_hforall_inv
def	0	A	coq-Wand-A_3a_11
def	0	J	coq-Wand-J_3a_12
ref	0	A	#coq-Wand-A_3a_11
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
def	0	h	coq-Wand-h_3a_13
ref	0	hforall	#coq-Wand-Hforall_2e_hforall
ref	0	J	#coq-Wand-J_3a_12
ref	0	h	#coq-Wand-h_3a_13
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	x	coq-Wand-x_3a_14
ref	0	J	#coq-Wand-J_3a_12
ref	0	x	#coq-Wand-x_3a_14
ref	0	h	#coq-Wand-h_3a_13
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	himpl_hforall_r	coq-Wand-Hforall_2e_himpl_hforall_r
def	0	A	coq-Wand-A_3a_15
def	0	J	coq-Wand-J_3a_16
ref	0	A	#coq-Wand-A_3a_15
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
def	0	H	coq-Wand-H_3a_17
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	x	coq-Wand-x_3a_18
ref	0	H	#coq-Wand-H_3a_17
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	J	#coq-Wand-J_3a_16
ref	0	x	#coq-Wand-x_3a_18
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-Wand-H_3a_17
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	(	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	\	#coq-Wand-9599e060d7bd0ca837a91b902691e7b4
ref	0	∀	#coq-Wand-9599e060d7bd0ca837a91b902691e7b4
def	0	x	coq-Wand-x_3a_19
ref	0	,	#coq-Wand-9599e060d7bd0ca837a91b902691e7b4
ref	0	J	#coq-Wand-J_3a_16
ref	0	x	#coq-Wand-x_3a_19
ref	0	)	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	hforall_specialize	coq-Wand-Hforall_2e_hforall_specialize
def	0	A	coq-Wand-A_3a_20
def	0	v	coq-Wand-v_3a_21
ref	0	A	#coq-Wand-A_3a_20
def	0	J	coq-Wand-J_3a_22
ref	0	A	#coq-Wand-A_3a_20
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	(	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	\	#coq-Wand-9599e060d7bd0ca837a91b902691e7b4
ref	0	∀	#coq-Wand-9599e060d7bd0ca837a91b902691e7b4
def	0	x	coq-Wand-x_3a_23
ref	0	,	#coq-Wand-9599e060d7bd0ca837a91b902691e7b4
ref	0	J	#coq-Wand-J_3a_22
ref	0	x	#coq-Wand-x_3a_23
ref	0	)	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	(	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	J	#coq-Wand-J_3a_22
ref	0	v	#coq-Wand-v_3a_21
ref	0	)	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	himpl_hforall_l	coq-Wand-Hforall_2e_himpl_hforall_l
def	0	A	coq-Wand-A_3a_24
def	0	v	coq-Wand-v_3a_25
ref	0	A	#coq-Wand-A_3a_24
def	0	J	coq-Wand-J_3a_26
ref	0	A	#coq-Wand-A_3a_24
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
def	0	H	coq-Wand-H_3a_27
ref	0	J	#coq-Wand-J_3a_26
ref	0	v	#coq-Wand-v_3a_25
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H	#coq-Wand-H_3a_27
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	\	#coq-Wand-9599e060d7bd0ca837a91b902691e7b4
ref	0	∀	#coq-Wand-9599e060d7bd0ca837a91b902691e7b4
def	0	x	coq-Wand-x_3a_28
ref	0	,	#coq-Wand-9599e060d7bd0ca837a91b902691e7b4
ref	0	J	#coq-Wand-J_3a_26
ref	0	x	#coq-Wand-x_3a_28
ref	0	)	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H	#coq-Wand-H_3a_27
ref	0	himpl_trans_r	#coq-LibSepReference-SepSimplArgs_2e_himpl_trans_r
ref	0	hforall_specialize	#coq-Wand-Hforall_2e_hforall_specialize
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	triple_hforall	coq-Wand-Hforall_2e_triple_hforall
def	0	A	coq-Wand-A_3a_29
def	0	v	coq-Wand-v_3a_30
ref	0	A	#coq-Wand-A_3a_29
def	0	t	coq-Wand-t_3a_31
def	0	J	coq-Wand-J_3a_32
ref	0	A	#coq-Wand-A_3a_29
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
def	0	Q	coq-Wand-Q_3a_33
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-Wand-t_3a_31
ref	0	J	#coq-Wand-J_3a_32
ref	0	v	#coq-Wand-v_3a_30
ref	0	Q	#coq-Wand-Q_3a_33
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-Wand-t_3a_31
ref	0	\	#coq-Wand-9599e060d7bd0ca837a91b902691e7b4
ref	0	∀	#coq-Wand-9599e060d7bd0ca837a91b902691e7b4
def	0	x	coq-Wand-x_3a_34
ref	0	,	#coq-Wand-9599e060d7bd0ca837a91b902691e7b4
ref	0	J	#coq-Wand-J_3a_32
ref	0	x	#coq-Wand-x_3a_34
ref	0	Q	#coq-Wand-Q_3a_33
ref	0	triple_conseq	#coq-LibSepReference-triple_conseq
ref	0	hforall_specialize	#coq-Wand-Hforall_2e_hforall_specialize
ref	0	qimpl_refl	#coq-LibSepReference-SepSimplArgs_2e_qimpl_refl
ref	0	Hforall	#coq-Wand-Hforall
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	Hor	coq-Wand-Hor
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	hor'	coq-Wand-Hor_2e_hor_27_
def	0	H₁	coq-Wand-H1_3a_35
def	0	H₂	coq-Wand-H2_3a_36
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
def	0	h	coq-Wand-h_3a_37
ref	0	H₁	#coq-Wand-H1_3a_35
ref	0	h	#coq-Wand-h_3a_37
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	H₂	#coq-Wand-H2_3a_36
ref	0	h	#coq-Wand-h_3a_37
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
def	0	hor	coq-Wand-Hor_2e_hor
def	0	H₁	coq-Wand-H1_3a_38
def	0	H₂	coq-Wand-H2_3a_39
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	(	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	b	coq-Wand-b_3a_40
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
ref	0	),	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	b	#coq-Wand-b_3a_40
ref	0	H₁	#coq-Wand-H1_3a_38
ref	0	H₂	#coq-Wand-H2_3a_39
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	hor_eq_hor'	coq-Wand-Hor_2e_hor_eq_hor_27_
ref	0	hor	#coq-Wand-Hor_2e_hor
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	hor'	#coq-Wand-Hor_2e_hor_27_
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	himpl_hor_r_l	coq-Wand-Hor_2e_himpl_hor_r_l
def	0	H₁	coq-Wand-H1_3a_41
def	0	H₂	coq-Wand-H2_3a_42
ref	0	H₁	#coq-Wand-H1_3a_41
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	hor	#coq-Wand-Hor_2e_hor
ref	0	H₁	#coq-Wand-H1_3a_41
ref	0	H₂	#coq-Wand-H2_3a_42
ref	0	hor	#coq-Wand-Hor_2e_hor
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
def	0	himpl_hor_r_r	coq-Wand-Hor_2e_himpl_hor_r_r
def	0	H₁	coq-Wand-H1_3a_43
def	0	H₂	coq-Wand-H2_3a_44
ref	0	H₂	#coq-Wand-H2_3a_44
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	hor	#coq-Wand-Hor_2e_hor
ref	0	H₁	#coq-Wand-H1_3a_43
ref	0	H₂	#coq-Wand-H2_3a_44
ref	0	hor	#coq-Wand-Hor_2e_hor
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
def	0	himpl_hor_r_l_trans	coq-Wand-Hor_2e_himpl_hor_r_l_trans
def	0	H₁	coq-Wand-H1_3a_45
def	0	H₂	coq-Wand-H2_3a_46
def	0	H₃	coq-Wand-H3_3a_47
ref	0	H₃	#coq-Wand-H3_3a_47
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₁	#coq-Wand-H1_3a_45
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H₃	#coq-Wand-H3_3a_47
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	hor	#coq-Wand-Hor_2e_hor
ref	0	H₁	#coq-Wand-H1_3a_45
ref	0	H₂	#coq-Wand-H2_3a_46
ref	0	himpl_trans	#coq-LibSepReference-SepSimplArgs_2e_himpl_trans
ref	0	himpl_hor_r_l	#coq-Wand-Hor_2e_himpl_hor_r_l
def	0	himpl_hor_r_r_trans	coq-Wand-Hor_2e_himpl_hor_r_r_trans
def	0	H₁	coq-Wand-H1_3a_48
def	0	H₂	coq-Wand-H2_3a_49
def	0	H₃	coq-Wand-H3_3a_50
ref	0	H₃	#coq-Wand-H3_3a_50
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₂	#coq-Wand-H2_3a_49
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H₃	#coq-Wand-H3_3a_50
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	hor	#coq-Wand-Hor_2e_hor
ref	0	H₁	#coq-Wand-H1_3a_48
ref	0	H₂	#coq-Wand-H2_3a_49
ref	0	himpl_trans	#coq-LibSepReference-SepSimplArgs_2e_himpl_trans
ref	0	himpl_hor_r_r	#coq-Wand-Hor_2e_himpl_hor_r_r
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
def	0	himpl_hor_l	coq-Wand-Hor_2e_himpl_hor_l
def	0	H₁	coq-Wand-H1_3a_51
def	0	H₂	coq-Wand-H2_3a_52
def	0	H₃	coq-Wand-H3_3a_53
ref	0	H₁	#coq-Wand-H1_3a_51
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₃	#coq-Wand-H3_3a_53
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H₂	#coq-Wand-H2_3a_52
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₃	#coq-Wand-H3_3a_53
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hor	#coq-Wand-Hor_2e_hor
ref	0	H₁	#coq-Wand-H1_3a_51
ref	0	H₂	#coq-Wand-H2_3a_52
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₃	#coq-Wand-H3_3a_53
ref	0	hor	#coq-Wand-Hor_2e_hor
ref	0	himpl_hexists_l	#coq-LibSepReference-SepSimplArgs_2e_himpl_hexists_l
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
def	0	if_neg	coq-Wand-Hor_2e_if_neg
def	0	b	coq-Wand-b_3a_54
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
def	0	A	coq-Wand-A_3a_55
def	0	X	coq-Wand-X_3a_56
def	0	Y	coq-Wand-Y_3a_57
ref	0	A	#coq-Wand-A_3a_55
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	b	#coq-Wand-b_3a_54
ref	0	X	#coq-Wand-X_3a_56
ref	0	Y	#coq-Wand-Y_3a_57
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	b	#coq-Wand-b_3a_54
ref	0	Y	#coq-Wand-Y_3a_57
ref	0	X	#coq-Wand-X_3a_56
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
def	0	hor_comm	coq-Wand-Hor_2e_hor_comm
def	0	H₁	coq-Wand-H1_3a_58
def	0	H₂	coq-Wand-H2_3a_59
ref	0	hor	#coq-Wand-Hor_2e_hor
ref	0	H₁	#coq-Wand-H1_3a_58
ref	0	H₂	#coq-Wand-H2_3a_59
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	hor	#coq-Wand-Hor_2e_hor
ref	0	H₂	#coq-Wand-H2_3a_59
ref	0	H₁	#coq-Wand-H1_3a_58
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
def	0	HorExample	coq-Wand-Hor_2e_HorExample
ref	0	Repr	@Repr
ref	0	loc	#coq-LibSepReference-loc
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
def	0	MList_using_hor	coq-Wand-Hor_2e_HorExample_2e_MList_using_hor
def	0	L	coq-Wand-L_3a_60
def	0	p	coq-Wand-p_3a_61
ref	0	MList	#coq-Repr-MList
ref	0	L	#coq-Wand-L_3a_60
ref	0	p	#coq-Wand-p_3a_61
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	hor	#coq-Wand-Hor_2e_hor
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	L	#coq-Wand-L_3a_60
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	p	#coq-Wand-p_3a_61
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	null	#coq-LibSepReference-null
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	x	coq-Wand-x_3a_62
def	0	q	coq-Wand-q_3a_63
def	0	L'	coq-Wand-L_27__3a_64
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	L	#coq-Wand-L_3a_60
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	x	#coq-Wand-x_3a_62
ref	0	L'	#coq-Wand-L_27__3a_64
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-Wand-p_3a_61
ref	0	~~~>	#coq-LibSepReference-3a1f4def71aa7ea77c87b41e2bd7edb0
ref	0	`{	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	head	#coq-Repr-head
ref	0	:=	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	x	#coq-Wand-x_3a_62
ref	0	;	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	tail	#coq-Repr-tail
ref	0	:=	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	q	#coq-Wand-q_3a_63
ref	0	}	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	MList	#coq-Repr-MList
ref	0	L'	#coq-Wand-L_27__3a_64
ref	0	q	#coq-Wand-q_3a_63
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
ref	0	HorExample	#coq-Wand-Hor_2e_HorExample
ref	0	Hor	#coq-Wand-Hor
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
def	0	Hand	coq-Wand-Hand
ref	0	Hforall	#coq-Wand-Hforall
ref	0	Hor	#coq-Wand-Hor
"#

/-- Links of the Coq block `(links := 22)`. -/
def b22 : String := r#"
def	0	hand'	coq-Wand-Hand_2e_hand_27_
def	0	H₁	coq-Wand-H1_3a_65
def	0	H₂	coq-Wand-H2_3a_66
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
def	0	h	coq-Wand-h_3a_67
ref	0	H₁	#coq-Wand-H1_3a_65
ref	0	h	#coq-Wand-h_3a_67
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	H₂	#coq-Wand-H2_3a_66
ref	0	h	#coq-Wand-h_3a_67
"#

/-- Links of the Coq block `(links := 23)`. -/
def b23 : String := r#"
def	0	hand	coq-Wand-Hand_2e_hand
def	0	H₁	coq-Wand-H1_3a_68
def	0	H₂	coq-Wand-H2_3a_69
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	\	#coq-Wand-9599e060d7bd0ca837a91b902691e7b4
ref	0	∀	#coq-Wand-9599e060d7bd0ca837a91b902691e7b4
ref	0	(	#coq-Wand-9599e060d7bd0ca837a91b902691e7b4
def	0	b	coq-Wand-b_3a_70
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
ref	0	),	#coq-Wand-9599e060d7bd0ca837a91b902691e7b4
ref	0	b	#coq-Wand-b_3a_70
ref	0	H₁	#coq-Wand-H1_3a_68
ref	0	H₂	#coq-Wand-H2_3a_69
"#

/-- Links of the Coq block `(links := 24)`. -/
def b24 : String := r#"
def	0	hand_eq_hand'	coq-Wand-Hand_2e_hand_eq_hand_27_
ref	0	hand	#coq-Wand-Hand_2e_hand
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	hand'	#coq-Wand-Hand_2e_hand_27_
"#

/-- Links of the Coq block `(links := 25)`. -/
def b25 : String := r#"
def	0	himpl_hand_l_r	coq-Wand-Hand_2e_himpl_hand_l_r
def	0	H₁	coq-Wand-H1_3a_71
def	0	H₂	coq-Wand-H2_3a_72
ref	0	hand	#coq-Wand-Hand_2e_hand
ref	0	H₁	#coq-Wand-H1_3a_71
ref	0	H₂	#coq-Wand-H2_3a_72
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₁	#coq-Wand-H1_3a_71
ref	0	hand	#coq-Wand-Hand_2e_hand
ref	0	himpl_hforall_l	#coq-Wand-Hforall_2e_himpl_hforall_l
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
def	0	himpl_hand_l_l	coq-Wand-Hand_2e_himpl_hand_l_l
def	0	H₁	coq-Wand-H1_3a_73
def	0	H₂	coq-Wand-H2_3a_74
ref	0	hand	#coq-Wand-Hand_2e_hand
ref	0	H₁	#coq-Wand-H1_3a_73
ref	0	H₂	#coq-Wand-H2_3a_74
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₂	#coq-Wand-H2_3a_74
ref	0	hand	#coq-Wand-Hand_2e_hand
ref	0	himpl_hforall_l	#coq-Wand-Hforall_2e_himpl_hforall_l
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
def	0	himpl_hand_r	coq-Wand-Hand_2e_himpl_hand_r
def	0	H₁	coq-Wand-H1_3a_75
def	0	H₂	coq-Wand-H2_3a_76
def	0	H₃	coq-Wand-H3_3a_77
ref	0	H₃	#coq-Wand-H3_3a_77
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₁	#coq-Wand-H1_3a_75
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H₃	#coq-Wand-H3_3a_77
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₂	#coq-Wand-H2_3a_76
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H₃	#coq-Wand-H3_3a_77
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	hand	#coq-Wand-Hand_2e_hand
ref	0	H₁	#coq-Wand-H1_3a_75
ref	0	H₂	#coq-Wand-H2_3a_76
"#

/-- Links of the Coq block `(links := 26)`. -/
def b26 : String := r#"
def	0	hand_comm	coq-Wand-Hand_2e_hand_comm
def	0	H₁	coq-Wand-H1_3a_78
def	0	H₂	coq-Wand-H2_3a_79
ref	0	hand	#coq-Wand-Hand_2e_hand
ref	0	H₁	#coq-Wand-H1_3a_78
ref	0	H₂	#coq-Wand-H2_3a_79
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	hand	#coq-Wand-Hand_2e_hand
ref	0	H₂	#coq-Wand-H2_3a_79
ref	0	H₁	#coq-Wand-H1_3a_78
"#

/-- Links of the Coq block `(links := 27)`. -/
def b27 : String := r#"
ref	0	Hand	#coq-Wand-Hand
"#

/-- Links of the Coq block `(links := 28)`. -/
def b28 : String := r#"
def	0	Hwand	coq-Wand-Hwand
"#

/-- Links of the Coq block `(links := 29)`. -/
def b29 : String := r#"
def	0	hwand'	coq-Wand-Hwand_2e_hwand_27_
def	0	H₁	coq-Wand-H1_3a_80
def	0	H₂	coq-Wand-H2_3a_81
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
def	0	h	coq-Wand-h_3a_82
def	0	h'	coq-Wand-h_27__3a_83
ref	0	Fmap.disjoint	@LibSepReference
ref	0	h	#coq-Wand-h_3a_82
ref	0	h'	#coq-Wand-h_27__3a_83
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H₁	#coq-Wand-H1_3a_80
ref	0	h'	#coq-Wand-h_27__3a_83
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H₂	#coq-Wand-H2_3a_81
ref	0	h	#coq-Wand-h_3a_82
ref	0	\	#coq-LibSepReference-11dbc5cc324072f557c3f348a31ba1a0
ref	0	u	#coq-LibSepReference-11dbc5cc324072f557c3f348a31ba1a0
ref	0	h'	#coq-Wand-h_27__3a_83
"#

/-- Links of the Coq block `(links := 30)`. -/
def b30 : String := r#"
def	0	hwand	coq-Wand-Hwand_2e_hwand
def	0	H₁	coq-Wand-H1_3a_84
def	0	H₂	coq-Wand-H2_3a_85
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	H₀	coq-Wand-H0_3a_86
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	H₀	#coq-Wand-H0_3a_86
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	H₁	#coq-Wand-H1_3a_84
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₀	#coq-Wand-H0_3a_86
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₂	#coq-Wand-H2_3a_85
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
def	0	"	coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
ref	0	hwand	#coq-Wand-Hwand_2e_hwand
"#

/-- Links of the Coq block `(links := 31)`. -/
def b31 : String := r#"
def	0	hwand_equiv	coq-Wand-Hwand_2e_hwand_equiv
def	0	H₀	coq-Wand-H0_3a_87
def	0	H₁	coq-Wand-H1_3a_88
def	0	H₂	coq-Wand-H2_3a_89
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	H₀	#coq-Wand-H0_3a_87
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₁	#coq-Wand-H1_3a_88
ref	0	\−∗	#coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
ref	0	H₂	#coq-Wand-H2_3a_89
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	H₁	#coq-Wand-H1_3a_88
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₀	#coq-Wand-H0_3a_87
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₂	#coq-Wand-H2_3a_89
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	hwand	#coq-Wand-Hwand_2e_hwand
"#

/-- Links of the Coq block `(links := 32)`. -/
def b32 : String := r#"
def	0	himpl_hwand_r	coq-Wand-Hwand_2e_himpl_hwand_r
def	0	H₀	coq-Wand-H0_3a_90
def	0	H₁	coq-Wand-H1_3a_91
def	0	H₂	coq-Wand-H2_3a_92
ref	0	(	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₁	#coq-Wand-H1_3a_91
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₀	#coq-Wand-H0_3a_90
ref	0	)	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₂	#coq-Wand-H2_3a_92
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H₀	#coq-Wand-H0_3a_90
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	(	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₁	#coq-Wand-H1_3a_91
ref	0	\−∗	#coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
ref	0	H₂	#coq-Wand-H2_3a_92
ref	0	)	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	hwand_equiv	#coq-Wand-Hwand_2e_hwand_equiv
"#

/-- Links of the Coq block `(links := 33)`. -/
def b33 : String := r#"
def	0	himpl_hwand_r_inv	coq-Wand-Hwand_2e_himpl_hwand_r_inv
def	0	H₀	coq-Wand-H0_3a_93
def	0	H₁	coq-Wand-H1_3a_94
def	0	H₂	coq-Wand-H2_3a_95
ref	0	H₀	#coq-Wand-H0_3a_93
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	(	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₁	#coq-Wand-H1_3a_94
ref	0	\−∗	#coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
ref	0	H₂	#coq-Wand-H2_3a_95
ref	0	)	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₁	#coq-Wand-H1_3a_94
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₀	#coq-Wand-H0_3a_93
ref	0	)	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₂	#coq-Wand-H2_3a_95
ref	0	hwand_equiv	#coq-Wand-Hwand_2e_hwand_equiv
"#

/-- Links of the Coq block `(links := 34)`. -/
def b34 : String := r#"
def	0	hwand_cancel	coq-Wand-Hwand_2e_hwand_cancel
def	0	H₁	coq-Wand-H1_3a_96
def	0	H₂	coq-Wand-H2_3a_97
ref	0	H₁	#coq-Wand-H1_3a_96
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₁	#coq-Wand-H1_3a_96
ref	0	\−∗	#coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
ref	0	H₂	#coq-Wand-H2_3a_97
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₂	#coq-Wand-H2_3a_97
ref	0	himpl_hwand_r_inv	#coq-Wand-Hwand_2e_himpl_hwand_r_inv
ref	0	himpl_refl	#coq-LibSepReference-SepSimplArgs_2e_himpl_refl
ref	0	hwand_cancel	#coq-Wand-Hwand_2e_hwand_cancel
"#

/-- Links of the Coq block `(links := 35)`. -/
def b35 : String := r#"
def	0	hwand_himpl	coq-Wand-Hwand_2e_hwand_himpl
def	0	H₁	coq-Wand-H1_3a_98
def	0	H₁'	coq-Wand-H1_27__3a_99
def	0	H₂	coq-Wand-H2_3a_100
def	0	H₂'	coq-Wand-H2_27__3a_101
ref	0	H₁'	#coq-Wand-H1_27__3a_99
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₁	#coq-Wand-H1_3a_98
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H₂	#coq-Wand-H2_3a_100
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₂'	#coq-Wand-H2_27__3a_101
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₁	#coq-Wand-H1_3a_98
ref	0	\−∗	#coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
ref	0	H₂	#coq-Wand-H2_3a_100
ref	0	)	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	(	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₁'	#coq-Wand-H1_27__3a_99
ref	0	\−∗	#coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
ref	0	H₂'	#coq-Wand-H2_27__3a_101
ref	0	)	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	himpl_hwand_r	#coq-Wand-Hwand_2e_himpl_hwand_r
ref	0	hwand_cancel	#coq-Wand-Hwand_2e_hwand_cancel
"#

/-- Links of the Coq block `(links := 36)`. -/
def b36 : String := r#"
def	0	hwand_trans_elim	coq-Wand-Hwand_2e_hwand_trans_elim
def	0	H₁	coq-Wand-H1_3a_102
def	0	H₂	coq-Wand-H2_3a_103
def	0	H₃	coq-Wand-H3_3a_104
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₁	#coq-Wand-H1_3a_102
ref	0	\−∗	#coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
ref	0	H₂	#coq-Wand-H2_3a_103
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₂	#coq-Wand-H2_3a_103
ref	0	\−∗	#coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
ref	0	H₃	#coq-Wand-H3_3a_104
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	(	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₁	#coq-Wand-H1_3a_102
ref	0	\−∗	#coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
ref	0	H₃	#coq-Wand-H3_3a_104
ref	0	)	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	himpl_hwand_r	#coq-Wand-Hwand_2e_himpl_hwand_r
ref	0	hwand_cancel	#coq-Wand-Hwand_2e_hwand_cancel
"#

/-- Links of the Coq block `(links := 37)`. -/
def b37 : String := r#"
def	0	himpl_hempty_hwand_same	coq-Wand-Hwand_2e_himpl_hempty_hwand_same
def	0	H	coq-Wand-H_3a_105
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	(	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H	#coq-Wand-H_3a_105
ref	0	\−∗	#coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
ref	0	H	#coq-Wand-H_3a_105
ref	0	)	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	himpl_hwand_r	#coq-Wand-Hwand_2e_himpl_hwand_r
"#

/-- Links of the Coq block `(links := 38)`. -/
def b38 : String := r#"
def	0	hwand_hempty_l	coq-Wand-Hwand_2e_hwand_hempty_l
def	0	H	coq-Wand-H_3a_106
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
ref	0	\−∗	#coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
ref	0	H	#coq-Wand-H_3a_106
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	H	#coq-Wand-H_3a_106
ref	0	hwand	#coq-Wand-Hwand_2e_hwand
"#

/-- Links of the Coq block `(links := 39)`. -/
def b39 : String := r#"
def	0	hwand_hpure_l	coq-Wand-Hwand_2e_hwand_hpure_l
def	0	P	coq-Wand-P_3a_107
def	0	H	coq-Wand-H_3a_108
ref	0	P	#coq-Wand-P_3a_107
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	P	#coq-Wand-P_3a_107
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\−∗	#coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
ref	0	H	#coq-Wand-H_3a_108
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	H	#coq-Wand-H_3a_108
"#

/-- Links of the Coq block `(links := 40)`. -/
def b40 : String := r#"
def	0	himpl_hwand_hpure_r	coq-Wand-Hwand_2e_himpl_hwand_hpure_r
def	0	H₁	coq-Wand-H1_3a_109
def	0	H₂	coq-Wand-H2_3a_110
def	0	P	coq-Wand-P_3a_111
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Wand-P_3a_111
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H₁	#coq-Wand-H1_3a_109
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₂	#coq-Wand-H2_3a_110
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H₁	#coq-Wand-H1_3a_109
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	(	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	P	#coq-Wand-P_3a_111
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\−∗	#coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
ref	0	H₂	#coq-Wand-H2_3a_110
ref	0	)	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	himpl_hwand_r	#coq-Wand-Hwand_2e_himpl_hwand_r
"#

/-- Links of the Coq block `(links := 41)`. -/
def b41 : String := r#"
def	0	himpl_hwand_hpure_lr	coq-Wand-Hwand_2e_himpl_hwand_hpure_lr
def	0	P₁	coq-Wand-P1_3a_112
def	0	P₂	coq-Wand-P2_3a_113
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	P₁	#coq-Wand-P1_3a_112
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P₂	#coq-Wand-P2_3a_113
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	(	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	P₁	#coq-Wand-P1_3a_112
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\−∗	#coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	P₂	#coq-Wand-P2_3a_113
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	)	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
"#

/-- Links of the Coq block `(links := 42)`. -/
def b42 : String := r#"
def	0	hwand_curry_eq	coq-Wand-Hwand_2e_hwand_curry_eq
def	0	H₁	coq-Wand-H1_3a_114
def	0	H₂	coq-Wand-H2_3a_115
def	0	H₃	coq-Wand-H3_3a_116
ref	0	(	#coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
ref	0	H₁	#coq-Wand-H1_3a_114
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₂	#coq-Wand-H2_3a_115
ref	0	)	#coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
ref	0	\−∗	#coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
ref	0	H₃	#coq-Wand-H3_3a_116
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	H₁	#coq-Wand-H1_3a_114
ref	0	\−∗	#coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
ref	0	(	#coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
ref	0	H₂	#coq-Wand-H2_3a_115
ref	0	\−∗	#coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
ref	0	H₃	#coq-Wand-H3_3a_116
ref	0	)	#coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
ref	0	himpl_antisym	#coq-LibSepReference-SepSimplArgs_2e_himpl_antisym
ref	0	himpl_hwand_r	#coq-Wand-Hwand_2e_himpl_hwand_r
ref	0	himpl_hwand_r	#coq-Wand-Hwand_2e_himpl_hwand_r
ref	0	hwand_cancel	#coq-Wand-Hwand_2e_hwand_cancel
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	himpl_hwand_r	#coq-Wand-Hwand_2e_himpl_hwand_r
ref	0	hwand_cancel	#coq-Wand-Hwand_2e_hwand_cancel
ref	0	\−∗	#coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
ref	0	hwand_cancel	#coq-Wand-Hwand_2e_hwand_cancel
"#

/-- Links of the Coq block `(links := 43)`. -/
def b43 : String := r#"
def	0	hstar_hwand	coq-Wand-Hwand_2e_hstar_hwand
def	0	H₁	coq-Wand-H1_3a_117
def	0	H₂	coq-Wand-H2_3a_118
def	0	H₃	coq-Wand-H3_3a_119
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₁	#coq-Wand-H1_3a_117
ref	0	\−∗	#coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
ref	0	H₂	#coq-Wand-H2_3a_118
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₃	#coq-Wand-H3_3a_119
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₁	#coq-Wand-H1_3a_117
ref	0	\−∗	#coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
ref	0	(	#coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
ref	0	H₂	#coq-Wand-H2_3a_118
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₃	#coq-Wand-H3_3a_119
ref	0	)	#coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
ref	0	himpl_hwand_r	#coq-Wand-Hwand_2e_himpl_hwand_r
ref	0	hwand_cancel	#coq-Wand-Hwand_2e_hwand_cancel
"#

/-- Links of the Coq block `(links := 44)`. -/
def b44 : String := r#"
def	0	himpl_hwand_hstar_same_r	coq-Wand-Hwand_2e_himpl_hwand_hstar_same_r
def	0	H₁	coq-Wand-H1_3a_120
def	0	H₂	coq-Wand-H2_3a_121
ref	0	H₁	#coq-Wand-H1_3a_120
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	(	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₂	#coq-Wand-H2_3a_121
ref	0	\−∗	#coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
ref	0	(	#coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
ref	0	H₂	#coq-Wand-H2_3a_121
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₁	#coq-Wand-H1_3a_120
ref	0	)	#coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
ref	0	)	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
"#

/-- Links of the Coq block `(links := 45)`. -/
def b45 : String := r#"
def	0	hwand_cancel_part	coq-Wand-Hwand_2e_hwand_cancel_part
def	0	H₁	coq-Wand-H1_3a_122
def	0	H₂	coq-Wand-H2_3a_123
def	0	H₃	coq-Wand-H3_3a_124
ref	0	H₁	#coq-Wand-H1_3a_122
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
ref	0	H₁	#coq-Wand-H1_3a_122
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₂	#coq-Wand-H2_3a_123
ref	0	)	#coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
ref	0	\−∗	#coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
ref	0	H₃	#coq-Wand-H3_3a_124
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	(	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₂	#coq-Wand-H2_3a_123
ref	0	\−∗	#coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
ref	0	H₃	#coq-Wand-H3_3a_124
ref	0	)	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
"#

/-- Links of the Coq block `(links := 46)`. -/
def b46 : String := r#"
def	0	hwand_frame	coq-Wand-Hwand_2e_hwand_frame
def	0	H₁	coq-Wand-H1_3a_125
def	0	H₂	coq-Wand-H2_3a_126
def	0	H₃	coq-Wand-H3_3a_127
ref	0	H₁	#coq-Wand-H1_3a_125
ref	0	\−∗	#coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
ref	0	H₂	#coq-Wand-H2_3a_126
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	(	#coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
ref	0	H₁	#coq-Wand-H1_3a_125
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₃	#coq-Wand-H3_3a_127
ref	0	)	#coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
ref	0	\−∗	#coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
ref	0	(	#coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
ref	0	H₂	#coq-Wand-H2_3a_126
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₃	#coq-Wand-H3_3a_127
ref	0	)	#coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
"#

/-- Links of the Coq block `(links := 47)`. -/
def b47 : String := r#"
def	0	hwand_inv	coq-Wand-Hwand_2e_hwand_inv
def	0	h₁	coq-Wand-h1_3a_128
def	0	h₂	coq-Wand-h2_3a_129
def	0	H₁	coq-Wand-H1_3a_130
def	0	H₂	coq-Wand-H2_3a_131
ref	0	(	#coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
ref	0	H₁	#coq-Wand-H1_3a_130
ref	0	\−∗	#coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
ref	0	H₂	#coq-Wand-H2_3a_131
ref	0	)	#coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
ref	0	h₂	#coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H₁	#coq-Wand-H1_3a_130
ref	0	h₁	#coq-Wand-h1_3a_128
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Fmap.disjoint	@LibSepReference
ref	0	h₁	#coq-Wand-h1_3a_128
ref	0	h₂	#coq-Wand-h2_3a_129
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H₂	#coq-Wand-H2_3a_131
ref	0	h₁	#coq-Wand-h1_3a_128
ref	0	\	#coq-LibSepReference-11dbc5cc324072f557c3f348a31ba1a0
ref	0	u	#coq-LibSepReference-11dbc5cc324072f557c3f348a31ba1a0
ref	0	h₂	#coq-Wand-h2_3a_129
"#

/-- Links of the Coq block `(links := 48)`. -/
def b48 : String := r#"
ref	0	Hwand	#coq-Wand-Hwand
"#

/-- Links of the Coq block `(links := 49)`. -/
def b49 : String := r#"
def	0	Qwand	coq-Wand-Qwand
ref	0	Hwand	#coq-Wand-Hwand
"#

/-- Links of the Coq block `(links := 50)`. -/
def b50 : String := r#"
def	0	qwand'	coq-Wand-Qwand_2e_qwand_27_
def	0	Q₁	coq-Wand-Q1_3a_132
def	0	Q₂	coq-Wand-Q2_3a_133
ref	0	val	#coq-LibSepReference-val
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	H₀	coq-Wand-H0_3a_134
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	H₀	#coq-Wand-H0_3a_134
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	Q₁	#coq-Wand-Q1_3a_132
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	H₀	#coq-Wand-H0_3a_134
ref	0	===>	#coq-LibSepReference-9351a4f098e275023c32e0091e608189
ref	0	Q₂	#coq-Wand-Q2_3a_133
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
"#

/-- Links of the Coq block `(links := 51)`. -/
def b51 : String := r#"
def	0	qwand	coq-Wand-Qwand_2e_qwand
def	0	Q₁	coq-Wand-Q1_3a_135
def	0	Q₂	coq-Wand-Q2_3a_136
ref	0	val	#coq-LibSepReference-val
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	\	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
ref	0	∀	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
def	0	v	coq-Wand-v_3a_137
ref	0	,	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
ref	0	(	#coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
ref	0	Q₁	#coq-Wand-Q1_3a_135
ref	0	v	#coq-Wand-v_3a_137
ref	0	)	#coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
ref	0	\−∗	#coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
ref	0	(	#coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
ref	0	Q₂	#coq-Wand-Q2_3a_136
ref	0	v	#coq-Wand-v_3a_137
ref	0	)	#coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
def	0	"	coq-Wand-2ca19c75a84d0d4212be25e7f2bf54d5
ref	0	qwand	#coq-Wand-Qwand_2e_qwand
"#

/-- Links of the Coq block `(links := 52)`. -/
def b52 : String := r#"
def	0	qwand_specialize	coq-Wand-Qwand_2e_qwand_specialize
def	0	v	coq-Wand-v_3a_138
ref	0	val	#coq-LibSepReference-val
def	0	Q₁	coq-Wand-Q1_3a_139
def	0	Q₂	coq-Wand-Q2_3a_140
ref	0	val	#coq-LibSepReference-val
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	(	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	Q₁	#coq-Wand-Q1_3a_139
ref	0	\−−∗	#coq-Wand-2ca19c75a84d0d4212be25e7f2bf54d5
ref	0	Q₂	#coq-Wand-Q2_3a_140
ref	0	)	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	(	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	Q₁	#coq-Wand-Q1_3a_139
ref	0	v	#coq-Wand-v_3a_138
ref	0	\−∗	#coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
ref	0	Q₂	#coq-Wand-Q2_3a_140
ref	0	v	#coq-Wand-v_3a_138
ref	0	)	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	qwand	#coq-Wand-Qwand_2e_qwand
ref	0	himpl_hforall_l	#coq-LibSepReference-SepSimplArgs_2e_himpl_hforall_l
"#

/-- Links of the Coq block `(links := 53)`. -/
def b53 : String := r#"
def	0	qwand_equiv	coq-Wand-Qwand_2e_qwand_equiv
def	0	H	coq-Wand-H_3a_141
def	0	Q₁	coq-Wand-Q1_3a_142
def	0	Q₂	coq-Wand-Q2_3a_143
ref	0	H	#coq-Wand-H_3a_141
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	(	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	Q₁	#coq-Wand-Q1_3a_142
ref	0	\−−∗	#coq-Wand-2ca19c75a84d0d4212be25e7f2bf54d5
ref	0	Q₂	#coq-Wand-Q2_3a_143
ref	0	)	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	(	#coq-LibSepReference-9351a4f098e275023c32e0091e608189
ref	0	Q₁	#coq-Wand-Q1_3a_142
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	H	#coq-Wand-H_3a_141
ref	0	)	#coq-LibSepReference-9351a4f098e275023c32e0091e608189
ref	0	===>	#coq-LibSepReference-9351a4f098e275023c32e0091e608189
ref	0	Q₂	#coq-Wand-Q2_3a_143
ref	0	qwand_specialize	#coq-Wand-Qwand_2e_qwand_specialize
ref	0	hwand_cancel	#coq-Wand-Hwand_2e_hwand_cancel
ref	0	himpl_hforall_r	#coq-LibSepReference-SepSimplArgs_2e_himpl_hforall_r
ref	0	himpl_hwand_r	#coq-Wand-Hwand_2e_himpl_hwand_r
"#

/-- Links of the Coq block `(links := 54)`. -/
def b54 : String := r#"
def	0	qwand_cancel	coq-Wand-Qwand_2e_qwand_cancel
def	0	Q₁	coq-Wand-Q1_3a_144
def	0	Q₂	coq-Wand-Q2_3a_145
ref	0	Q₁	#coq-Wand-Q1_3a_144
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	(	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	Q₁	#coq-Wand-Q1_3a_144
ref	0	\−−∗	#coq-Wand-2ca19c75a84d0d4212be25e7f2bf54d5
ref	0	Q₂	#coq-Wand-Q2_3a_145
ref	0	)	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	===>	#coq-LibSepReference-9351a4f098e275023c32e0091e608189
ref	0	Q₂	#coq-Wand-Q2_3a_145
ref	0	qwand_equiv	#coq-Wand-Qwand_2e_qwand_equiv
ref	0	qimpl_refl	#coq-LibSepReference-SepSimplArgs_2e_qimpl_refl
"#

/-- Links of the Coq block `(links := 55)`. -/
def b55 : String := r#"
def	0	qwand_himpl	coq-Wand-Qwand_2e_qwand_himpl
def	0	Q₁	coq-Wand-Q1_3a_146
def	0	Q₁'	coq-Wand-Q1_27__3a_147
def	0	Q₂	coq-Wand-Q2_3a_148
def	0	Q₂'	coq-Wand-Q2_27__3a_149
ref	0	Q₁'	#coq-Wand-Q1_27__3a_147
ref	0	===>	#coq-LibSepReference-9351a4f098e275023c32e0091e608189
ref	0	Q₁	#coq-Wand-Q1_3a_146
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q₂	#coq-Wand-Q2_3a_148
ref	0	===>	#coq-LibSepReference-9351a4f098e275023c32e0091e608189
ref	0	Q₂'	#coq-Wand-Q2_27__3a_149
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	Q₁	#coq-Wand-Q1_3a_146
ref	0	\−−∗	#coq-Wand-2ca19c75a84d0d4212be25e7f2bf54d5
ref	0	Q₂	#coq-Wand-Q2_3a_148
ref	0	)	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	(	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	Q₁'	#coq-Wand-Q1_27__3a_147
ref	0	\−−∗	#coq-Wand-2ca19c75a84d0d4212be25e7f2bf54d5
ref	0	Q₂'	#coq-Wand-Q2_27__3a_149
ref	0	)	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	qwand_equiv	#coq-Wand-Qwand_2e_qwand_equiv
ref	0	qwand_specialize	#coq-Wand-Qwand_2e_qwand_specialize
ref	0	hwand_cancel	#coq-Wand-Hwand_2e_hwand_cancel
"#

/-- Links of the Coq block `(links := 56)`. -/
def b56 : String := r#"
def	0	hstar_qwand	coq-Wand-Qwand_2e_hstar_qwand
def	0	Q₁	coq-Wand-Q1_3a_150
def	0	Q₂	coq-Wand-Q2_3a_151
def	0	H	coq-Wand-H_3a_152
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	Q₁	#coq-Wand-Q1_3a_150
ref	0	\−−∗	#coq-Wand-2ca19c75a84d0d4212be25e7f2bf54d5
ref	0	Q₂	#coq-Wand-Q2_3a_151
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H	#coq-Wand-H_3a_152
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	Q₁	#coq-Wand-Q1_3a_150
ref	0	\−−∗	#coq-Wand-2ca19c75a84d0d4212be25e7f2bf54d5
ref	0	(	#coq-Wand-2ca19c75a84d0d4212be25e7f2bf54d5
ref	0	Q₂	#coq-Wand-Q2_3a_151
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	H	#coq-Wand-H_3a_152
ref	0	)	#coq-Wand-2ca19c75a84d0d4212be25e7f2bf54d5
ref	0	qwand_equiv	#coq-Wand-Qwand_2e_qwand_equiv
ref	0	qwand_cancel	#coq-Wand-Qwand_2e_qwand_cancel
"#

/-- Links of the Coq block `(links := 57)`. -/
def b57 : String := r#"
def	0	himpl_qwand_hstar_same_r	coq-Wand-Qwand_2e_himpl_qwand_hstar_same_r
def	0	H	coq-Wand-H_3a_153
def	0	Q	coq-Wand-Q_3a_154
ref	0	H	#coq-Wand-H_3a_153
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	Q	#coq-Wand-Q_3a_154
ref	0	\−−∗	#coq-Wand-2ca19c75a84d0d4212be25e7f2bf54d5
ref	0	(	#coq-Wand-2ca19c75a84d0d4212be25e7f2bf54d5
ref	0	Q	#coq-Wand-Q_3a_154
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	H	#coq-Wand-H_3a_153
ref	0	)	#coq-Wand-2ca19c75a84d0d4212be25e7f2bf54d5
"#

/-- Links of the Coq block `(links := 58)`. -/
def b58 : String := r#"
def	0	qwand_cancel_part	coq-Wand-Qwand_2e_qwand_cancel_part
def	0	H	coq-Wand-H_3a_155
def	0	Q₁	coq-Wand-Q1_3a_156
def	0	Q₂	coq-Wand-Q2_3a_157
ref	0	H	#coq-Wand-H_3a_155
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-Wand-2ca19c75a84d0d4212be25e7f2bf54d5
ref	0	Q₁	#coq-Wand-Q1_3a_156
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	H	#coq-Wand-H_3a_155
ref	0	)	#coq-Wand-2ca19c75a84d0d4212be25e7f2bf54d5
ref	0	\−−∗	#coq-Wand-2ca19c75a84d0d4212be25e7f2bf54d5
ref	0	Q₂	#coq-Wand-Q2_3a_157
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	(	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	Q₁	#coq-Wand-Q1_3a_156
ref	0	\−−∗	#coq-Wand-2ca19c75a84d0d4212be25e7f2bf54d5
ref	0	Q₂	#coq-Wand-Q2_3a_157
ref	0	)	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
"#

/-- Links of the Coq block `(links := 59)`. -/
def b59 : String := r#"
ref	0	Qwand	#coq-Wand-Qwand
"#

/-- Links of the Coq block `(links := 60)`. -/
def b60 : String := r#"
def	0	XsimplDemo	coq-Wand-XsimplDemo
"#

/-- Links of the Coq block `(links := 61)`. -/
def b61 : String := r#"
def	0	xsimpl_demo_hwand_cancel	coq-Wand-XsimplDemo_2e_xsimpl_demo_hwand_cancel
def	0	H₁	coq-Wand-H1_3a_158
def	0	H₂	coq-Wand-H2_3a_159
def	0	H₃	coq-Wand-H3_3a_160
def	0	H₄	coq-Wand-H4_3a_161
def	0	H₅	coq-Wand-H5_3a_162
ref	0	H₁	#coq-Wand-H1_3a_158
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₂	#coq-Wand-H2_3a_159
ref	0	\−∗	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	H₃	#coq-Wand-H3_3a_160
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₄	#coq-Wand-H4_3a_161
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₂	#coq-Wand-H2_3a_159
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₅	#coq-Wand-H5_3a_162
"#

/-- Links of the Coq block `(links := 62)`. -/
def b62 : String := r#"
def	0	xsimpl_demo_hwand_cancel_partial	coq-Wand-XsimplDemo_2e_xsimpl_demo_hwand_cancel_partial
def	0	H₁	coq-Wand-H1_3a_163
def	0	H₂	coq-Wand-H2_3a_164
def	0	H₃	coq-Wand-H3_3a_165
def	0	H₄	coq-Wand-H4_3a_166
def	0	H₅	coq-Wand-H5_3a_167
def	0	H₆	coq-Wand-H6_3a_168
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	H₁	#coq-Wand-H1_3a_163
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₂	#coq-Wand-H2_3a_164
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₃	#coq-Wand-H3_3a_165
ref	0	)	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	\−∗	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	H₄	#coq-Wand-H4_3a_166
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₅	#coq-Wand-H5_3a_167
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₂	#coq-Wand-H2_3a_164
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₆	#coq-Wand-H6_3a_168
"#

/-- Links of the Coq block `(links := 63)`. -/
def b63 : String := r#"
def	0	xsimpl_demo_himpl_hwand_r	coq-Wand-XsimplDemo_2e_xsimpl_demo_himpl_hwand_r
def	0	H₁	coq-Wand-H1_3a_169
def	0	H₂	coq-Wand-H2_3a_170
def	0	H₃	coq-Wand-H3_3a_171
def	0	H₄	coq-Wand-H4_3a_172
def	0	H₅	coq-Wand-H5_3a_173
ref	0	H₁	#coq-Wand-H1_3a_169
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₂	#coq-Wand-H2_3a_170
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₁	#coq-Wand-H1_3a_169
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₃	#coq-Wand-H3_3a_171
ref	0	\−∗	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	(	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	H₄	#coq-Wand-H4_3a_172
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₅	#coq-Wand-H5_3a_173
ref	0	)	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
"#

/-- Links of the Coq block `(links := 64)`. -/
def b64 : String := r#"
def	0	xsimpl_demo_hwand_iter	coq-Wand-XsimplDemo_2e_xsimpl_demo_hwand_iter
def	0	H₁	coq-Wand-H1_3a_174
def	0	H₂	coq-Wand-H2_3a_175
def	0	H₃	coq-Wand-H3_3a_176
def	0	H₄	coq-Wand-H4_3a_177
def	0	H₅	coq-Wand-H5_3a_178
ref	0	H₄	#coq-Wand-H4_3a_177
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₃	#coq-Wand-H3_3a_176
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₅	#coq-Wand-H5_3a_178
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H₂	#coq-Wand-H2_3a_175
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₁	#coq-Wand-H1_3a_174
ref	0	\−∗	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	H₃	#coq-Wand-H3_3a_176
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₄	#coq-Wand-H4_3a_177
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₂	#coq-Wand-H2_3a_175
ref	0	\−∗	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	H₁	#coq-Wand-H1_3a_174
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₅	#coq-Wand-H5_3a_178
"#

/-- Links of the Coq block `(links := 65)`. -/
def b65 : String := r#"
def	0	xsimpl_demo_hwand_iter_2	coq-Wand-XsimplDemo_2e_xsimpl_demo_hwand_iter_2
def	0	H₁	coq-Wand-H1_3a_179
def	0	H₂	coq-Wand-H2_3a_180
def	0	H₃	coq-Wand-H3_3a_181
def	0	H₄	coq-Wand-H4_3a_182
def	0	H₅	coq-Wand-H5_3a_183
ref	0	H₁	#coq-Wand-H1_3a_179
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₂	#coq-Wand-H2_3a_180
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	H₁	#coq-Wand-H1_3a_179
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₃	#coq-Wand-H3_3a_181
ref	0	)	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	\−∗	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	(	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	H₄	#coq-Wand-H4_3a_182
ref	0	\−∗	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	H₅	#coq-Wand-H5_3a_183
ref	0	)	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₄	#coq-Wand-H4_3a_182
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	(	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	(	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	H₂	#coq-Wand-H2_3a_180
ref	0	\−∗	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	H₃	#coq-Wand-H3_3a_181
ref	0	)	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	\−∗	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	H₅	#coq-Wand-H5_3a_183
ref	0	)	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
"#

/-- Links of the Coq block `(links := 66)`. -/
def b66 : String := r#"
def	0	xsimpl_demo_qwand_cancel	coq-Wand-XsimplDemo_2e_xsimpl_demo_qwand_cancel
def	0	v	coq-Wand-v_3a_184
def	0	Q₁	coq-Wand-Q1_3a_185
def	0	Q₂	coq-Wand-Q2_3a_186
ref	0	val	#coq-LibSepReference-val
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
def	0	H₁	coq-Wand-H1_3a_187
def	0	H₂	coq-Wand-H2_3a_188
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	Q₁	#coq-Wand-Q1_3a_185
ref	0	\−−∗	#coq-LibSepReference-5609a52f091556b9923d5758aa61f543
ref	0	Q₂	#coq-Wand-Q2_3a_186
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₁	#coq-Wand-H1_3a_187
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	Q₁	#coq-Wand-Q1_3a_185
ref	0	v	#coq-Wand-v_3a_184
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₂	#coq-Wand-H2_3a_188
"#

/-- Links of the Coq block `(links := 67)`. -/
def b67 : String := r#"
def	0	xsimpl_hwand_frame	coq-Wand-XsimplDemo_2e_xsimpl_hwand_frame
def	0	H₁	coq-Wand-H1_3a_189
def	0	H₂	coq-Wand-H2_3a_190
def	0	H₃	coq-Wand-H3_3a_191
ref	0	(	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₁	#coq-Wand-H1_3a_189
ref	0	\−∗	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	H₂	#coq-Wand-H2_3a_190
ref	0	)	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	(	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	(	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	H₁	#coq-Wand-H1_3a_189
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₃	#coq-Wand-H3_3a_191
ref	0	)	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	\−∗	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	(	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	H₂	#coq-Wand-H2_3a_190
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₃	#coq-Wand-H3_3a_191
ref	0	)	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	)	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	XsimplDemo	#coq-Wand-XsimplDemo
"#

/-- Links of the Coq block `(links := 68)`. -/
def b68 : String := r#"
def	0	SummaryHprop	coq-Wand-SummaryHprop
"#

/-- Links of the Coq block `(links := 69)`. -/
def b69 : String := r#"
def	0	hempty	coq-Wand-SummaryHprop_2e_hempty
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
def	0	h	coq-Wand-h_3a_192
ref	0	h	#coq-Wand-h_3a_192
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Fmap.empty	@LibSepReference
def	0	hsingle	coq-Wand-SummaryHprop_2e_hsingle
def	0	p	coq-Wand-p_3a_193
ref	0	loc	#coq-LibSepReference-loc
def	0	v	coq-Wand-v_3a_194
ref	0	val	#coq-LibSepReference-val
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
def	0	h	coq-Wand-h_3a_195
ref	0	h	#coq-Wand-h_3a_195
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Fmap.single	@LibSepReference
ref	0	p	#coq-Wand-p_3a_193
ref	0	v	#coq-Wand-v_3a_194
def	0	hstar	coq-Wand-SummaryHprop_2e_hstar
def	0	H₁	coq-Wand-H1_3a_196
def	0	H₂	coq-Wand-H2_3a_197
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
def	0	h	coq-Wand-h_3a_198
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	h₁	coq-Wand-h1_3a_199
def	0	h₂	coq-Wand-h2_3a_200
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	H₁	#coq-Wand-H1_3a_196
ref	0	h₁	#coq-Wand-h1_3a_199
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	H₂	#coq-Wand-H2_3a_197
ref	0	h₂	#coq-Wand-h2_3a_200
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	Fmap.disjoint	@LibSepReference
ref	0	h₁	#coq-Wand-h1_3a_199
ref	0	h₂	#coq-Wand-h2_3a_200
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	h	#coq-Wand-h_3a_198
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Fmap.union	@LibSepReference
ref	0	h₁	#coq-Wand-h1_3a_199
ref	0	h₂	#coq-Wand-h2_3a_200
def	0	hexists	coq-Wand-SummaryHprop_2e_hexists
def	0	A	coq-Wand-A_3a_201
def	0	J	coq-Wand-J_3a_202
ref	0	A	#coq-Wand-A_3a_201
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
def	0	h	coq-Wand-h_3a_203
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	x	coq-Wand-x_3a_204
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	J	#coq-Wand-J_3a_202
ref	0	x	#coq-Wand-x_3a_204
ref	0	h	#coq-Wand-h_3a_203
def	0	hforall	coq-Wand-SummaryHprop_2e_hforall
def	0	A	coq-Wand-A_3a_205
def	0	J	coq-Wand-J_3a_206
ref	0	A	#coq-Wand-A_3a_205
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
def	0	h	coq-Wand-h_3a_207
def	0	x	coq-Wand-x_3a_208
ref	0	J	#coq-Wand-J_3a_206
ref	0	x	#coq-Wand-x_3a_208
ref	0	h	#coq-Wand-h_3a_207
"#

/-- Links of the Coq block `(links := 70)`. -/
def b70 : String := r#"
def	0	ReaminingOperatorsDerived	coq-Wand-SummaryHprop_2e_ReaminingOperatorsDerived
def	0	hpure	coq-Wand-SummaryHprop_2e_ReaminingOperatorsDerived_2e_hpure
def	0	P	coq-Wand-P_3a_209
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	(	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	p	coq-Wand-p_3a_210
ref	0	P	#coq-Wand-P_3a_209
ref	0	),	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
def	0	hand	coq-Wand-SummaryHprop_2e_ReaminingOperatorsDerived_2e_hand
def	0	H₁	coq-Wand-H1_3a_211
def	0	H₂	coq-Wand-H2_3a_212
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	\	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
ref	0	∀	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
ref	0	(	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
def	0	b	coq-Wand-b_3a_213
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
ref	0	),	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
ref	0	b	#coq-Wand-b_3a_213
ref	0	H₁	#coq-Wand-H1_3a_211
ref	0	H₂	#coq-Wand-H2_3a_212
def	0	hor	coq-Wand-SummaryHprop_2e_ReaminingOperatorsDerived_2e_hor
def	0	H₁	coq-Wand-H1_3a_214
def	0	H₂	coq-Wand-H2_3a_215
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	(	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	b	coq-Wand-b_3a_216
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
ref	0	),	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	b	#coq-Wand-b_3a_216
ref	0	H₁	#coq-Wand-H1_3a_214
ref	0	H₂	#coq-Wand-H2_3a_215
def	0	hwand	coq-Wand-SummaryHprop_2e_ReaminingOperatorsDerived_2e_hwand
def	0	H₁	coq-Wand-H1_3a_217
def	0	H₂	coq-Wand-H2_3a_218
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	H₀	coq-Wand-H0_3a_219
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	H₀	#coq-Wand-H0_3a_219
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	(	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₁	#coq-Wand-H1_3a_217
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₀	#coq-Wand-H0_3a_219
ref	0	)	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₂	#coq-Wand-H2_3a_218
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
def	0	qwand	coq-Wand-SummaryHprop_2e_ReaminingOperatorsDerived_2e_qwand
def	0	Q₁	coq-Wand-Q1_3a_220
def	0	Q₂	coq-Wand-Q2_3a_221
ref	0	val	#coq-LibSepReference-val
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	\	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
ref	0	∀	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
def	0	v	coq-Wand-v_3a_222
ref	0	,	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
ref	0	(	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	Q₁	#coq-Wand-Q1_3a_220
ref	0	v	#coq-Wand-v_3a_222
ref	0	)	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	\−∗	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	(	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	Q₂	#coq-Wand-Q2_3a_221
ref	0	v	#coq-Wand-v_3a_222
ref	0	)	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	ReaminingOperatorsDerived	#coq-Wand-SummaryHprop_2e_ReaminingOperatorsDerived
"#

/-- Links of the Coq block `(links := 71)`. -/
def b71 : String := r#"
def	0	ReaminingOperatorsDirect	coq-Wand-SummaryHprop_2e_ReaminingOperatorsDirect
def	0	hpure	coq-Wand-SummaryHprop_2e_ReaminingOperatorsDirect_2e_hpure
def	0	P	coq-Wand-P_3a_223
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
def	0	h	coq-Wand-h_3a_224
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	h	#coq-Wand-h_3a_224
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Fmap.empty	@LibSepReference
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	P	#coq-Wand-P_3a_223
def	0	hor	coq-Wand-SummaryHprop_2e_ReaminingOperatorsDirect_2e_hor
def	0	H₁	coq-Wand-H1_3a_225
def	0	H₂	coq-Wand-H2_3a_226
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
def	0	h	coq-Wand-h_3a_227
ref	0	H₁	#coq-Wand-H1_3a_225
ref	0	h	#coq-Wand-h_3a_227
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	H₂	#coq-Wand-H2_3a_226
ref	0	h	#coq-Wand-h_3a_227
def	0	hand	coq-Wand-SummaryHprop_2e_ReaminingOperatorsDirect_2e_hand
def	0	H₁	coq-Wand-H1_3a_228
def	0	H₂	coq-Wand-H2_3a_229
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
def	0	h	coq-Wand-h_3a_230
ref	0	H₁	#coq-Wand-H1_3a_228
ref	0	h	#coq-Wand-h_3a_230
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	H₂	#coq-Wand-H2_3a_229
ref	0	h	#coq-Wand-h_3a_230
def	0	hwand	coq-Wand-SummaryHprop_2e_ReaminingOperatorsDirect_2e_hwand
def	0	H₁	coq-Wand-H1_3a_231
def	0	H₂	coq-Wand-H2_3a_232
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
def	0	h	coq-Wand-h_3a_233
def	0	h'	coq-Wand-h_27__3a_234
ref	0	Fmap.disjoint	@LibSepReference
ref	0	h	#coq-Wand-h_3a_233
ref	0	h'	#coq-Wand-h_27__3a_234
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H₁	#coq-Wand-H1_3a_231
ref	0	h'	#coq-Wand-h_27__3a_234
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H₂	#coq-Wand-H2_3a_232
ref	0	h	#coq-Wand-h_3a_233
ref	0	\	#coq-LibSepReference-11dbc5cc324072f557c3f348a31ba1a0
ref	0	u	#coq-LibSepReference-11dbc5cc324072f557c3f348a31ba1a0
ref	0	h'	#coq-Wand-h_27__3a_234
def	0	qwand	coq-Wand-SummaryHprop_2e_ReaminingOperatorsDirect_2e_qwand
def	0	Q₁	coq-Wand-Q1_3a_235
def	0	Q₂	coq-Wand-Q2_3a_236
ref	0	val	#coq-LibSepReference-val
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
def	0	h	coq-Wand-h_3a_237
def	0	v	coq-Wand-v_3a_238
def	0	h'	coq-Wand-h_27__3a_239
ref	0	Fmap.disjoint	@LibSepReference
ref	0	h	#coq-Wand-h_3a_237
ref	0	h'	#coq-Wand-h_27__3a_239
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q₁	#coq-Wand-Q1_3a_235
ref	0	v	#coq-Wand-v_3a_238
ref	0	h'	#coq-Wand-h_27__3a_239
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q₂	#coq-Wand-Q2_3a_236
ref	0	v	#coq-Wand-v_3a_238
ref	0	h	#coq-Wand-h_3a_237
ref	0	\	#coq-LibSepReference-11dbc5cc324072f557c3f348a31ba1a0
ref	0	u	#coq-LibSepReference-11dbc5cc324072f557c3f348a31ba1a0
ref	0	h'	#coq-Wand-h_27__3a_239
ref	0	ReaminingOperatorsDirect	#coq-Wand-SummaryHprop_2e_ReaminingOperatorsDirect
ref	0	SummaryHprop	#coq-Wand-SummaryHprop
"#

/-- Links of the Coq block `(links := 72)`. -/
def b72 : String := r#"
def	0	RamifiedFrame	coq-Wand-RamifiedFrame
ref	0	Hwand	#coq-Wand-Hwand
ref	0	Qwand	#coq-Wand-Qwand
"#

/-- Links of the Coq block `(links := 73)`. -/
def b73 : String := r#"
def	0	triple_conseq_frame	coq-Wand-RamifiedFrame_2e_triple_conseq_frame
def	0	H₂	coq-Wand-H2_3a_240
def	0	H₁	coq-Wand-H1_3a_241
def	0	Q₁	coq-Wand-Q1_3a_242
def	0	t	coq-Wand-t_3a_243
def	0	H	coq-Wand-H_3a_244
def	0	Q	coq-Wand-Q_3a_245
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-Wand-t_3a_243
ref	0	H₁	#coq-Wand-H1_3a_241
ref	0	Q₁	#coq-Wand-Q1_3a_242
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-Wand-H_3a_244
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₁	#coq-Wand-H1_3a_241
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₂	#coq-Wand-H2_3a_240
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q₁	#coq-Wand-Q1_3a_242
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	H₂	#coq-Wand-H2_3a_240
ref	0	===>	#coq-LibSepReference-9351a4f098e275023c32e0091e608189
ref	0	Q	#coq-Wand-Q_3a_245
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-Wand-t_3a_243
ref	0	H	#coq-Wand-H_3a_244
ref	0	Q	#coq-Wand-Q_3a_245
"#

/-- Links of the Coq block `(links := 74)`. -/
def b74 : String := r#"
def	0	triple_ramified_frame	coq-Wand-RamifiedFrame_2e_triple_ramified_frame
def	0	H₁	coq-Wand-H1_3a_248
def	0	Q₁	coq-Wand-Q1_3a_249
def	0	t	coq-Wand-t_3a_250
def	0	H	coq-Wand-H_3a_251
def	0	Q	coq-Wand-Q_3a_252
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-Wand-t_3a_250
ref	0	H₁	#coq-Wand-H1_3a_248
ref	0	Q₁	#coq-Wand-Q1_3a_249
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-Wand-H_3a_251
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₁	#coq-Wand-H1_3a_248
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	Q₁	#coq-Wand-Q1_3a_249
ref	0	\−−∗	#coq-Wand-2ca19c75a84d0d4212be25e7f2bf54d5
ref	0	Q	#coq-Wand-Q_3a_252
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-Wand-t_3a_250
ref	0	H	#coq-Wand-H_3a_251
ref	0	Q	#coq-Wand-Q_3a_252
ref	0	triple_conseq_frame	#coq-Wand-RamifiedFrame_2e_triple_conseq_frame
ref	0	\−−∗	#coq-Wand-2ca19c75a84d0d4212be25e7f2bf54d5
ref	0	qwand_cancel	#coq-Wand-Qwand_2e_qwand_cancel
"#

/-- Links of the Coq block `(links := 75)`. -/
def b75 : String := r#"
def	0	triple_conseq_frame_of_ramified_frame	coq-Wand-RamifiedFrame_2e_triple_conseq_frame_of_ramified_frame
def	0	H₂	coq-Wand-H2_3a_253
def	0	H₁	coq-Wand-H1_3a_254
def	0	Q₁	coq-Wand-Q1_3a_255
def	0	t	coq-Wand-t_3a_256
def	0	H	coq-Wand-H_3a_257
def	0	Q	coq-Wand-Q_3a_258
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-Wand-t_3a_256
ref	0	H₁	#coq-Wand-H1_3a_254
ref	0	Q₁	#coq-Wand-Q1_3a_255
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-Wand-H_3a_257
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₁	#coq-Wand-H1_3a_254
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₂	#coq-Wand-H2_3a_253
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q₁	#coq-Wand-Q1_3a_255
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	H₂	#coq-Wand-H2_3a_253
ref	0	===>	#coq-LibSepReference-9351a4f098e275023c32e0091e608189
ref	0	Q	#coq-Wand-Q_3a_258
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-Wand-t_3a_256
ref	0	H	#coq-Wand-H_3a_257
ref	0	Q	#coq-Wand-Q_3a_258
ref	0	triple_ramified_frame	#coq-Wand-RamifiedFrame_2e_triple_ramified_frame
ref	0	qwand_equiv	#coq-Wand-Qwand_2e_qwand_equiv
"#

/-- Links of the Coq block `(links := 76)`. -/
def b76 : String := r#"
def	0	triple_conseq_frame'	coq-Wand-RamifiedFrame_2e_triple_conseq_frame_27_
def	0	H₂	coq-Wand-H2_3a_259
def	0	H₁	coq-Wand-H1_3a_260
def	0	Q₁	coq-Wand-Q1_3a_261
def	0	t	coq-Wand-t_3a_262
def	0	H	coq-Wand-H_3a_263
def	0	Q	coq-Wand-Q_3a_264
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-Wand-t_3a_262
ref	0	H₁	#coq-Wand-H1_3a_260
ref	0	Q₁	#coq-Wand-Q1_3a_261
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-Wand-H_3a_263
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₁	#coq-Wand-H1_3a_260
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₂	#coq-Wand-H2_3a_259
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q₁	#coq-Wand-Q1_3a_261
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	H₂	#coq-Wand-H2_3a_259
ref	0	===>	#coq-LibSepReference-9351a4f098e275023c32e0091e608189
ref	0	Q	#coq-Wand-Q_3a_264
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-Wand-t_3a_262
ref	0	H	#coq-Wand-H_3a_263
ref	0	Q	#coq-Wand-Q_3a_264
"#

/-- Links of the Coq block `(links := 77)`. -/
def b77 : String := r#"
def	0	triple_ref	coq-Wand-RamifiedFrame_2e_triple_ref
def	0	v	coq-Wand-v_3a_267
ref	0	val	#coq-LibSepReference-val
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_ref	#coq-LibSepReference-val_ref
ref	0	v	#coq-Wand-v_3a_267
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
ref	0	funloc	#coq-LibSepReference-d1e35cef49ddf53b46b670034b3362a0
def	0	p	coq-Wand-p_3a_268
ref	0	⇒	#coq-LibSepReference-d1e35cef49ddf53b46b670034b3362a0
ref	0	p	#coq-Wand-p_3a_268
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	v	#coq-Wand-v_3a_267
"#

/-- Links of the Coq block `(links := 78)`. -/
def b78 : String := r#"
def	0	triple_ref_extended	coq-Wand-RamifiedFrame_2e_triple_ref_extended
def	0	v	coq-Wand-v_3a_273
ref	0	val	#coq-LibSepReference-val
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_ref	#coq-LibSepReference-val_ref
ref	0	v	#coq-Wand-v_3a_273
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	l'	coq-Wand-l_27__3a_279
def	0	v'	coq-Wand-v_27__3a_280
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	l'	#coq-Wand-l_27__3a_279
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	v'	#coq-Wand-v_27__3a_280
ref	0	funloc	#coq-LibSepReference-d1e35cef49ddf53b46b670034b3362a0
def	0	p	coq-Wand-p_3a_274
ref	0	⇒	#coq-LibSepReference-d1e35cef49ddf53b46b670034b3362a0
ref	0	p	#coq-Wand-p_3a_274
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	v	#coq-Wand-v_3a_273
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	l'	coq-Wand-l_27__3a_277
def	0	v'	coq-Wand-v_27__3a_278
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	l'	#coq-Wand-l_27__3a_277
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	v'	#coq-Wand-v_27__3a_278
"#

/-- Links of the Coq block `(links := 79)`. -/
def b79 : String := r#"
ref	0	triple_conseq_frame	#coq-Wand-RamifiedFrame_2e_triple_conseq_frame
ref	0	triple_ref	#coq-Wand-RamifiedFrame_2e_triple_ref
"#

/-- Links of the Coq block `(links := 80)`. -/
def b80 : String := r#"
def	0	triple_ref_extended'	coq-Wand-RamifiedFrame_2e_triple_ref_extended_27_
def	0	v	coq-Wand-v_3a_281
ref	0	val	#coq-LibSepReference-val
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_ref	#coq-LibSepReference-val_ref
ref	0	v	#coq-Wand-v_3a_281
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	l'	coq-Wand-l_27__3a_287
def	0	v'	coq-Wand-v_27__3a_288
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	l'	#coq-Wand-l_27__3a_287
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	v'	#coq-Wand-v_27__3a_288
ref	0	funloc	#coq-LibSepReference-d1e35cef49ddf53b46b670034b3362a0
def	0	p	coq-Wand-p_3a_282
ref	0	⇒	#coq-LibSepReference-d1e35cef49ddf53b46b670034b3362a0
ref	0	p	#coq-Wand-p_3a_282
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	v	#coq-Wand-v_3a_281
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	l'	coq-Wand-l_27__3a_285
def	0	v'	coq-Wand-v_27__3a_286
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	l'	#coq-Wand-l_27__3a_285
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	v'	#coq-Wand-v_27__3a_286
ref	0	triple_ramified_frame	#coq-Wand-RamifiedFrame_2e_triple_ramified_frame
ref	0	triple_ref	#coq-Wand-RamifiedFrame_2e_triple_ref
ref	0	qwand_equiv	#coq-Wand-Qwand_2e_qwand_equiv
ref	0	RamifiedFrame	#coq-Wand-RamifiedFrame
"#

/-- Links of the Coq block `(links := 81)`. -/
def b81 : String := r#"
def	0	HwandFalse	coq-Wand-HwandFalse
ref	0	Hwand	#coq-Wand-Hwand
"#

/-- Links of the Coq block `(links := 82)`. -/
def b82 : String := r#"
def	0	himpl_hwand_same_hempty_counterexample	coq-Wand-HwandFalse_2e_himpl_hwand_same_hempty_counterexample
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
def	0	H	coq-Wand-H_3a_289
ref	0	(	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H	#coq-Wand-H_3a_289
ref	0	\−∗	#coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
ref	0	H	#coq-Wand-H_3a_289
ref	0	)	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	Fmap.exists_not_empty	@LibSepReference
ref	0	val	#coq-LibSepReference-val
ref	0	himpl_hwand_r	#coq-Wand-Hwand_2e_himpl_hwand_r
def	0	h	coq-Wand-h_3a_290
ref	0	h	#coq-Wand-h_3a_290
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	Fmap.empty	@LibSepReference
ref	0	hempty_inv	#coq-LibSepReference-SepSimplArgs_2e_hempty_inv
"#

/-- Links of the Coq block `(links := 83)`. -/
def b83 : String := r#"
def	0	not_himpl_hwand_r_inv_reciprocal	coq-Wand-HwandFalse_2e_not_himpl_hwand_r_inv_reciprocal
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	H₁	coq-Wand-H1_3a_292
def	0	H₂	coq-Wand-H2_3a_293
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	H₂	#coq-Wand-H2_3a_293
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₁	#coq-Wand-H1_3a_292
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₁	#coq-Wand-H1_3a_292
ref	0	\−∗	#coq-Wand-3ebbd57a07629deaf6d9bb2a03924a12
ref	0	H₂	#coq-Wand-H2_3a_293
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
ref	0	Fmap.empty	@LibSepReference
ref	0	heap	#coq-LibSepReference-heap
ref	0	hempty_intro	#coq-LibSepReference-SepSimplArgs_2e_hempty_intro
ref	0	hstar_hpure_l	#coq-LibSepReference-SepSimplArgs_2e_hstar_hpure_l
"#

/-- Links of the Coq block `(links := 84)`. -/
def b84 : String := r#"
ref	0	HwandFalse	#coq-Wand-HwandFalse
"#

/-- Links of the Coq block `(links := 85)`. -/
def b85 : String := r#"
def	0	HwandEquiv	coq-Wand-HwandEquiv
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
"#

/-- Links of the Coq block `(links := 86)`. -/
def b86 : String := r#"
def	0	hwand_characterization_1	coq-Wand-HwandEquiv_2e_hwand_characterization_1
def	0	op	coq-Wand-op_3a_294
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	op	#coq-Wand-op_3a_294
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	H₁	coq-Wand-H1_3a_295
def	0	H₂	coq-Wand-H2_3a_296
def	0	h	coq-Wand-h_3a_297
def	0	h'	coq-Wand-h_27__3a_298
ref	0	Fmap.disjoint	@LibSepReference
ref	0	h	#coq-Wand-h_3a_297
ref	0	h'	#coq-Wand-h_27__3a_298
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H₁	#coq-Wand-H1_3a_295
ref	0	h'	#coq-Wand-h_27__3a_298
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H₂	#coq-Wand-H2_3a_296
ref	0	h'	#coq-Wand-h_27__3a_298
ref	0	\	#coq-LibSepReference-11dbc5cc324072f557c3f348a31ba1a0
ref	0	u	#coq-LibSepReference-11dbc5cc324072f557c3f348a31ba1a0
ref	0	h	#coq-Wand-h_3a_297
ref	2	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	hwand_characterization_2	coq-Wand-HwandEquiv_2e_hwand_characterization_2
def	0	op	coq-Wand-op_3a_299
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	op	#coq-Wand-op_3a_299
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	H₁	coq-Wand-H1_3a_300
def	0	H₂	coq-Wand-H2_3a_301
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	H₀	coq-Wand-H0_3a_302
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	H₀	#coq-Wand-H0_3a_302
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	H₁	#coq-Wand-H1_3a_300
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₀	#coq-Wand-H0_3a_302
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₂	#coq-Wand-H2_3a_301
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	hwand_characterization_3	coq-Wand-HwandEquiv_2e_hwand_characterization_3
def	0	op	coq-Wand-op_3a_303
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
def	0	H₀	coq-Wand-H0_3a_304
def	0	H₁	coq-Wand-H1_3a_305
def	0	H₂	coq-Wand-H2_3a_306
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	H₀	#coq-Wand-H0_3a_304
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	op	#coq-Wand-op_3a_303
ref	0	H₁	#coq-Wand-H1_3a_305
ref	0	H₂	#coq-Wand-H2_3a_306
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	H₁	#coq-Wand-H1_3a_305
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₀	#coq-Wand-H0_3a_304
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₂	#coq-Wand-H2_3a_306
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
def	0	hwand_characterization_4	coq-Wand-HwandEquiv_2e_hwand_characterization_4
def	0	op	coq-Wand-op_3a_307
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
def	0	H₀	coq-Wand-H0_3a_308
def	0	H₁	coq-Wand-H1_3a_309
def	0	H₂	coq-Wand-H2_3a_310
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H₁	#coq-Wand-H1_3a_309
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₀	#coq-Wand-H0_3a_308
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₂	#coq-Wand-H2_3a_310
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H₀	#coq-Wand-H0_3a_308
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	op	#coq-Wand-op_3a_307
ref	0	H₁	#coq-Wand-H1_3a_309
ref	0	H₂	#coq-Wand-H2_3a_310
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
def	0	H₁	coq-Wand-H1_3a_311
def	0	H₂	coq-Wand-H2_3a_312
ref	0	H₁	#coq-Wand-H1_3a_311
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	op	#coq-Wand-op_3a_307
ref	0	H₁	#coq-Wand-H1_3a_311
ref	0	H₂	#coq-Wand-H2_3a_312
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₂	#coq-Wand-H2_3a_312
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
"#

/-- Links of the Coq block `(links := 87)`. -/
def b87 : String := r#"
def	0	hwand_characterization_1_eq_2	coq-Wand-HwandEquiv_2e_hwand_characterization_1_eq_2
ref	0	hwand_characterization_1	#coq-Wand-HwandEquiv_2e_hwand_characterization_1
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	hwand_characterization_2	#coq-Wand-HwandEquiv_2e_hwand_characterization_2
ref	0	hwand_characterization_1	#coq-Wand-HwandEquiv_2e_hwand_characterization_1
ref	0	hwand_characterization_2	#coq-Wand-HwandEquiv_2e_hwand_characterization_2
def	0	A	coq-Wand-A_3a_313
def	0	B	coq-Wand-B_3a_314
ref	0	A	#coq-Wand-A_3a_313
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	B	#coq-Wand-B_3a_314
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	A	#coq-Wand-A_3a_313
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	B	#coq-Wand-B_3a_314
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hstar_hpure_r	#coq-LibSepReference-SepSimplArgs_2e_hstar_hpure_r
ref	0	hstar_comm	#coq-LibSepReference-SepSimplArgs_2e_hstar_comm
ref	0	union_comm_of_disjoint	#coq-LibSepFmap-union_comm_of_disjoint
ref	0	hpure_inv	#coq-LibSepReference-SepSimplArgs_2e_hpure_inv
ref	0	Fmap.union_empty_r	@LibSepReference
ref	0	hstar_intro	#coq-LibSepReference-SepSimplArgs_2e_hstar_intro
ref	0	disjoint_sym	#coq-LibSepFmap-disjoint_sym
def	0	hwand_characterization_2_eq_3	coq-Wand-HwandEquiv_2e_hwand_characterization_2_eq_3
ref	0	hwand_characterization_2	#coq-Wand-HwandEquiv_2e_hwand_characterization_2
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	hwand_characterization_3	#coq-Wand-HwandEquiv_2e_hwand_characterization_3
ref	0	hwand_characterization_2	#coq-Wand-HwandEquiv_2e_hwand_characterization_2
ref	0	hwand_characterization_3	#coq-Wand-HwandEquiv_2e_hwand_characterization_3
ref	0	himpl_antisym	#coq-LibSepReference-SepSimplArgs_2e_himpl_antisym
ref	0	himpl_refl	#coq-LibSepReference-SepSimplArgs_2e_himpl_refl
def	0	hwand_characterization_3_eq_4	coq-Wand-HwandEquiv_2e_hwand_characterization_3_eq_4
ref	0	hwand_characterization_3	#coq-Wand-HwandEquiv_2e_hwand_characterization_3
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	hwand_characterization_4	#coq-Wand-HwandEquiv_2e_hwand_characterization_4
ref	0	hwand_characterization_3	#coq-Wand-HwandEquiv_2e_hwand_characterization_3
ref	0	hwand_characterization_4	#coq-Wand-HwandEquiv_2e_hwand_characterization_4
ref	0	HwandEquiv	#coq-Wand-HwandEquiv
"#

/-- Links of the Coq block `(links := 88)`. -/
def b88 : String := r#"
def	0	QwandEquiv	coq-Wand-QwandEquiv
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	val	#coq-LibSepReference-val
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	)->(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	val	#coq-LibSepReference-val
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	)->	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
"#

/-- Links of the Coq block `(links := 89)`. -/
def b89 : String := r#"
def	0	qwand_characterization_1	coq-Wand-QwandEquiv_2e_qwand_characterization_1
def	0	op	coq-Wand-op_3a_317
ref	0	op	#coq-Wand-op_3a_317
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	Q₁	coq-Wand-Q1_3a_318
def	0	Q₂	coq-Wand-Q2_3a_319
def	0	h	coq-Wand-h_3a_320
def	0	v	coq-Wand-v_3a_321
def	0	h'	coq-Wand-h_27__3a_322
ref	0	Fmap.disjoint	@LibSepReference
ref	0	h	#coq-Wand-h_3a_320
ref	0	h'	#coq-Wand-h_27__3a_322
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q₁	#coq-Wand-Q1_3a_318
ref	0	v	#coq-Wand-v_3a_321
ref	0	h'	#coq-Wand-h_27__3a_322
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q₂	#coq-Wand-Q2_3a_319
ref	0	v	#coq-Wand-v_3a_321
ref	0	h	#coq-Wand-h_3a_320
ref	0	\	#coq-LibSepReference-11dbc5cc324072f557c3f348a31ba1a0
ref	0	u	#coq-LibSepReference-11dbc5cc324072f557c3f348a31ba1a0
ref	0	h'	#coq-Wand-h_27__3a_322
ref	2	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	qwand_characterization_2	coq-Wand-QwandEquiv_2e_qwand_characterization_2
def	0	op	coq-Wand-op_3a_323
ref	0	op	#coq-Wand-op_3a_323
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	Q₁	coq-Wand-Q1_3a_324
def	0	Q₂	coq-Wand-Q2_3a_325
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	H₀	coq-Wand-H0_3a_326
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	H₀	#coq-Wand-H0_3a_326
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	Q₁	#coq-Wand-Q1_3a_324
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	H₀	#coq-Wand-H0_3a_326
ref	0	===>	#coq-LibSepReference-9351a4f098e275023c32e0091e608189
ref	0	Q₂	#coq-Wand-Q2_3a_325
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	qwand_characterization_3	coq-Wand-QwandEquiv_2e_qwand_characterization_3
def	0	op	coq-Wand-op_3a_327
ref	0	op	#coq-Wand-op_3a_327
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	Q₁	coq-Wand-Q1_3a_328
def	0	Q₂	coq-Wand-Q2_3a_329
ref	0	\	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
ref	0	∀	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
def	0	v	coq-Wand-v_3a_330
ref	0	,	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
ref	0	(	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	Q₁	#coq-Wand-Q1_3a_328
ref	0	v	#coq-Wand-v_3a_330
ref	0	)	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	\−∗	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	(	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	Q₂	#coq-Wand-Q2_3a_329
ref	0	v	#coq-Wand-v_3a_330
ref	0	)	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	qwand_characterization_4	coq-Wand-QwandEquiv_2e_qwand_characterization_4
def	0	op	coq-Wand-op_3a_331
def	0	H₀	coq-Wand-H0_3a_332
def	0	Q₁	coq-Wand-Q1_3a_333
def	0	Q₂	coq-Wand-Q2_3a_334
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	H₀	#coq-Wand-H0_3a_332
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	op	#coq-Wand-op_3a_331
ref	0	Q₁	#coq-Wand-Q1_3a_333
ref	0	Q₂	#coq-Wand-Q2_3a_334
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	Q₁	#coq-Wand-Q1_3a_333
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	H₀	#coq-Wand-H0_3a_332
ref	0	===>	#coq-LibSepReference-9351a4f098e275023c32e0091e608189
ref	0	Q₂	#coq-Wand-Q2_3a_334
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
def	0	qwand_characterization_5	coq-Wand-QwandEquiv_2e_qwand_characterization_5
def	0	op	coq-Wand-op_3a_335
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
def	0	H₀	coq-Wand-H0_3a_336
def	0	Q₁	coq-Wand-Q1_3a_337
def	0	Q₂	coq-Wand-Q2_3a_338
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q₁	#coq-Wand-Q1_3a_337
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	H₀	#coq-Wand-H0_3a_336
ref	0	===>	#coq-LibSepReference-9351a4f098e275023c32e0091e608189
ref	0	Q₂	#coq-Wand-Q2_3a_338
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H₀	#coq-Wand-H0_3a_336
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	op	#coq-Wand-op_3a_335
ref	0	Q₁	#coq-Wand-Q1_3a_337
ref	0	Q₂	#coq-Wand-Q2_3a_338
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
def	0	Q₁	coq-Wand-Q1_3a_339
def	0	Q₂	coq-Wand-Q2_3a_340
ref	0	Q₁	#coq-Wand-Q1_3a_339
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	(	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	op	#coq-Wand-op_3a_335
ref	0	Q₁	#coq-Wand-Q1_3a_339
ref	0	Q₂	#coq-Wand-Q2_3a_340
ref	0	)	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	===>	#coq-LibSepReference-9351a4f098e275023c32e0091e608189
ref	0	Q₂	#coq-Wand-Q2_3a_340
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
"#

/-- Links of the Coq block `(links := 90)`. -/
def b90 : String := r#"
def	0	hwand_characterization_1_eq_2	coq-Wand-QwandEquiv_2e_hwand_characterization_1_eq_2
ref	0	qwand_characterization_1	#coq-Wand-QwandEquiv_2e_qwand_characterization_1
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	qwand_characterization_2	#coq-Wand-QwandEquiv_2e_qwand_characterization_2
ref	0	qwand_characterization_1	#coq-Wand-QwandEquiv_2e_qwand_characterization_1
ref	0	qwand_characterization_2	#coq-Wand-QwandEquiv_2e_qwand_characterization_2
def	0	A	coq-Wand-A_3a_341
def	0	B	coq-Wand-B_3a_342
ref	0	A	#coq-Wand-A_3a_341
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	B	#coq-Wand-B_3a_342
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	A	#coq-Wand-A_3a_341
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	B	#coq-Wand-B_3a_342
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hstar_hpure_r	#coq-LibSepReference-SepSimplArgs_2e_hstar_hpure_r
ref	0	hstar_comm	#coq-LibSepReference-SepSimplArgs_2e_hstar_comm
ref	0	hpure_inv	#coq-LibSepReference-SepSimplArgs_2e_hpure_inv
ref	0	Fmap.union_empty_r	@LibSepReference
ref	0	hstar_comm	#coq-LibSepReference-SepSimplArgs_2e_hstar_comm
ref	0	hstar_intro	#coq-LibSepReference-SepSimplArgs_2e_hstar_intro
def	0	qwand_characterization_2_eq_3	coq-Wand-QwandEquiv_2e_qwand_characterization_2_eq_3
ref	0	qwand_characterization_2	#coq-Wand-QwandEquiv_2e_qwand_characterization_2
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	qwand_characterization_3	#coq-Wand-QwandEquiv_2e_qwand_characterization_3
ref	0	qwand_characterization_2	#coq-Wand-QwandEquiv_2e_qwand_characterization_2
ref	0	qwand_characterization_3	#coq-Wand-QwandEquiv_2e_qwand_characterization_3
def	0	A	coq-Wand-A_3a_345
def	0	B	coq-Wand-B_3a_346
ref	0	A	#coq-Wand-A_3a_345
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	B	#coq-Wand-B_3a_346
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	A	#coq-Wand-A_3a_345
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	B	#coq-Wand-B_3a_346
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	himpl_antisym	#coq-LibSepReference-SepSimplArgs_2e_himpl_antisym
ref	0	himpl_hforall_r	#coq-LibSepReference-SepSimplArgs_2e_himpl_hforall_r
ref	0	hwand_equiv	#coq-LibSepReference-SepSimplArgs_2e_hwand_equiv
ref	0	qwand	#coq-LibSepReference-SepSimplArgs_2e_qwand
ref	0	qwand_cancel	#coq-LibSepReference-SepSimplArgs_2e_qwand_cancel
def	0	qwand_characterization_2_eq_4	coq-Wand-QwandEquiv_2e_qwand_characterization_2_eq_4
ref	0	qwand_characterization_2	#coq-Wand-QwandEquiv_2e_qwand_characterization_2
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	qwand_characterization_4	#coq-Wand-QwandEquiv_2e_qwand_characterization_4
ref	0	qwand_characterization_2	#coq-Wand-QwandEquiv_2e_qwand_characterization_2
ref	0	qwand_characterization_4	#coq-Wand-QwandEquiv_2e_qwand_characterization_4
ref	0	himpl_antisym	#coq-LibSepReference-SepSimplArgs_2e_himpl_antisym
ref	0	himpl_refl	#coq-LibSepReference-SepSimplArgs_2e_himpl_refl
def	0	qwand_characterization_4_eq_5	coq-Wand-QwandEquiv_2e_qwand_characterization_4_eq_5
ref	0	qwand_characterization_4	#coq-Wand-QwandEquiv_2e_qwand_characterization_4
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	qwand_characterization_5	#coq-Wand-QwandEquiv_2e_qwand_characterization_5
ref	0	qwand_characterization_4	#coq-Wand-QwandEquiv_2e_qwand_characterization_4
ref	0	qwand_characterization_5	#coq-Wand-QwandEquiv_2e_qwand_characterization_5
ref	0	QwandEquiv	#coq-Wand-QwandEquiv
"#

end SLF.Wand.CoqLinks

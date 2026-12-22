/-!
The identifier links of the Coq blocks of `LF.IndPrinciples`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace LF.IndPrinciples.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	nat_ind	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat_ind
def	0	P	coq-IndPrinciples-P_3a_1
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-IndPrinciples-P_3a_1
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	n	coq-IndPrinciples-n_3a_2
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	P	#coq-IndPrinciples-P_3a_1
ref	0	n	#coq-IndPrinciples-n_3a_2
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-IndPrinciples-P_3a_1
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-IndPrinciples-n_3a_2
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	n	coq-IndPrinciples-n_3a_3
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	P	#coq-IndPrinciples-P_3a_1
ref	0	n	#coq-IndPrinciples-n_3a_3
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	mul_0_r'	coq-IndPrinciples-mul_0_r_27_
def	0	n	coq-IndPrinciples-n_3a_4
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-IndPrinciples-n_3a_4
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	nat_ind	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat_ind
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	plus_one_r'	coq-IndPrinciples-plus_one_r_27_
def	0	n	coq-IndPrinciples-n_3a_5
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-IndPrinciples-n_3a_5
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-IndPrinciples-n_3a_5
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	time	coq-IndPrinciples-time
def	0	day	coq-IndPrinciples-day
def	0	night	coq-IndPrinciples-night
ref	0	time_ind	@IndPrinciples
def	0	P	coq-IndPrinciples-P_3a_8
ref	0	time	#coq-IndPrinciples-time
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-IndPrinciples-P_3a_8
ref	0	day	#coq-IndPrinciples-day
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-IndPrinciples-P_3a_8
ref	0	night	#coq-IndPrinciples-night
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	t	coq-IndPrinciples-t_3a_9
ref	0	time	#coq-IndPrinciples-time
ref	0	P	#coq-IndPrinciples-P_3a_8
ref	0	t	#coq-IndPrinciples-t_3a_9
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	rgb	coq-IndPrinciples-rgb
def	0	red	coq-IndPrinciples-red
def	0	green	coq-IndPrinciples-green
def	0	blue	coq-IndPrinciples-blue
ref	0	rgb_ind	@IndPrinciples
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	natlist	coq-IndPrinciples-natlist
def	0	nnil	coq-IndPrinciples-nnil
def	0	ncons	coq-IndPrinciples-ncons
def	0	n	coq-IndPrinciples-n_3a_14
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	l	coq-IndPrinciples-l_3a_15
ref	0	natlist	@IndPrinciples
ref	0	natlist_ind	@IndPrinciples
def	0	P	coq-IndPrinciples-P_3a_16
ref	0	natlist	#coq-IndPrinciples-natlist
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-IndPrinciples-P_3a_16
ref	0	nnil	#coq-IndPrinciples-nnil
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	n	coq-IndPrinciples-n_3a_17
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	l	coq-IndPrinciples-l_3a_18
ref	0	natlist	#coq-IndPrinciples-natlist
ref	0	P	#coq-IndPrinciples-P_3a_16
ref	0	l	#coq-IndPrinciples-l_3a_18
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-IndPrinciples-P_3a_16
ref	0	ncons	#coq-IndPrinciples-ncons
ref	0	n	#coq-IndPrinciples-n_3a_17
ref	0	l	#coq-IndPrinciples-l_3a_18
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	l	coq-IndPrinciples-l_3a_19
ref	0	natlist	#coq-IndPrinciples-natlist
ref	0	P	#coq-IndPrinciples-P_3a_16
ref	0	l	#coq-IndPrinciples-l_3a_19
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	natlist'	coq-IndPrinciples-natlist_27_
def	0	nnil'	coq-IndPrinciples-nnil_27_
def	0	nsnoc	coq-IndPrinciples-nsnoc
def	0	l	coq-IndPrinciples-l_3a_22
ref	0	natlist'	@IndPrinciples
def	0	n	coq-IndPrinciples-n_3a_23
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
ref	0	natlist'_ind	@IndPrinciples
def	0	P	coq-IndPrinciples-P_3a_24
ref	0	natlist'	#coq-IndPrinciples-natlist_27_
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-IndPrinciples-P_3a_24
ref	0	nnil'	#coq-IndPrinciples-nnil_27_
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	l	coq-IndPrinciples-l_3a_25
ref	0	natlist'	#coq-IndPrinciples-natlist_27_
ref	0	P	#coq-IndPrinciples-P_3a_24
ref	0	l	#coq-IndPrinciples-l_3a_25
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	n	coq-IndPrinciples-n_3a_26
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	P	#coq-IndPrinciples-P_3a_24
ref	0	nsnoc	#coq-IndPrinciples-nsnoc
ref	0	l	#coq-IndPrinciples-l_3a_25
ref	0	n	#coq-IndPrinciples-n_3a_26
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	n	coq-IndPrinciples-n_3a_27
ref	0	natlist'	#coq-IndPrinciples-natlist_27_
ref	0	P	#coq-IndPrinciples-P_3a_24
ref	0	n	#coq-IndPrinciples-n_3a_27
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	booltree	coq-IndPrinciples-booltree
def	0	bt_empty	coq-IndPrinciples-bt_empty
def	0	bt_leaf	coq-IndPrinciples-bt_leaf
def	0	b	coq-IndPrinciples-b_3a_30
ref	0	bool	#coq-Basics-bool
def	0	bt_branch	coq-IndPrinciples-bt_branch
def	0	b	coq-IndPrinciples-b_3a_31
ref	0	bool	#coq-Basics-bool
def	0	t₁	coq-IndPrinciples-t1_3a_32
def	0	t₂	coq-IndPrinciples-t2_3a_33
ref	0	booltree	@IndPrinciples
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	booltree_property_type	coq-IndPrinciples-booltree_property_type
ref	0	booltree	#coq-IndPrinciples-booltree
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	base_case	coq-IndPrinciples-base_case
def	0	P	coq-IndPrinciples-P_3a_34
ref	0	booltree_property_type	#coq-IndPrinciples-booltree_property_type
def	0	leaf_case	coq-IndPrinciples-leaf_case
def	0	P	coq-IndPrinciples-P_3a_35
ref	0	booltree_property_type	#coq-IndPrinciples-booltree_property_type
def	0	branch_case	coq-IndPrinciples-branch_case
def	0	P	coq-IndPrinciples-P_3a_36
ref	0	booltree_property_type	#coq-IndPrinciples-booltree_property_type
def	0	booltree_ind_type	coq-IndPrinciples-booltree_ind_type
def	0	P	coq-IndPrinciples-P_3a_37
ref	0	booltree_property_type	#coq-IndPrinciples-booltree_property_type
ref	0	base_case	#coq-IndPrinciples-base_case
ref	0	P	#coq-IndPrinciples-P_3a_37
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	leaf_case	#coq-IndPrinciples-leaf_case
ref	0	P	#coq-IndPrinciples-P_3a_37
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	branch_case	#coq-IndPrinciples-branch_case
ref	0	P	#coq-IndPrinciples-P_3a_37
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	b	coq-IndPrinciples-b_3a_38
ref	0	booltree	#coq-IndPrinciples-booltree
ref	0	P	#coq-IndPrinciples-P_3a_37
ref	0	b	#coq-IndPrinciples-b_3a_38
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
def	0	booltree_ind_type_correct	coq-IndPrinciples-booltree_ind_type_correct
ref	0	booltree_ind_type	#coq-IndPrinciples-booltree_ind_type
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	Toy	coq-IndPrinciples-Toy
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	Toy_correct	coq-IndPrinciples-Toy_correct
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	f	coq-IndPrinciples-f_3a_41
def	0	g	coq-IndPrinciples-g_3a_42
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	P	coq-IndPrinciples-P_3a_43
ref	0	Toy	#coq-IndPrinciples-Toy
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	b	coq-IndPrinciples-b_3a_44
ref	0	bool	#coq-Basics-bool
ref	0	P	#coq-IndPrinciples-P_3a_43
ref	0	f	#coq-IndPrinciples-f_3a_41
ref	0	b	#coq-IndPrinciples-b_3a_44
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	n	coq-IndPrinciples-n_3a_45
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	t	coq-IndPrinciples-t_3a_46
ref	0	Toy	#coq-IndPrinciples-Toy
ref	0	P	#coq-IndPrinciples-P_3a_43
ref	0	t	#coq-IndPrinciples-t_3a_46
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-IndPrinciples-P_3a_43
ref	0	g	#coq-IndPrinciples-g_3a_42
ref	0	n	#coq-IndPrinciples-n_3a_45
ref	0	t	#coq-IndPrinciples-t_3a_46
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	t	coq-IndPrinciples-t_3a_47
ref	0	Toy	#coq-IndPrinciples-Toy
ref	0	P	#coq-IndPrinciples-P_3a_43
ref	0	t	#coq-IndPrinciples-t_3a_47
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
def	0	tree	coq-IndPrinciples-tree
def	0	X	coq-IndPrinciples-X_3a_48
def	0	leaf	coq-IndPrinciples-leaf
def	0	x	coq-IndPrinciples-x_3a_51
ref	0	X	#coq-IndPrinciples-X_3a_48
def	0	node	coq-IndPrinciples-node
def	0	t₁	coq-IndPrinciples-t1_3a_52
def	0	t₂	coq-IndPrinciples-t2_3a_53
ref	0	tree	@IndPrinciples
ref	0	X	#coq-IndPrinciples-X_3a_48
ref	0	tree_ind	@IndPrinciples
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
def	0	foo'	coq-IndPrinciples-foo_27_
def	0	X	coq-IndPrinciples-X_3a_54
def	0	C₁	coq-IndPrinciples-C1
def	0	l	coq-IndPrinciples-l_3a_57
ref	0	list	#coq-Poly-list
ref	0	X	#coq-IndPrinciples-X_3a_54
def	0	f	coq-IndPrinciples-f_3a_58
ref	0	foo'	@IndPrinciples
ref	0	X	#coq-IndPrinciples-X_3a_54
def	0	C₂	coq-IndPrinciples-C2
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
def	0	P_m0r	coq-IndPrinciples-P_m0r
def	0	n	coq-IndPrinciples-n_3a_59
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-IndPrinciples-n_3a_59
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
def	0	P_m0r'	coq-IndPrinciples-P_m0r_27_
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	n	coq-IndPrinciples-n_3a_60
ref	0	n	#coq-IndPrinciples-n_3a_60
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
def	0	mul_0_r''	coq-IndPrinciples-mul_0_r_27__27_
def	0	n	coq-IndPrinciples-n_3a_61
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	P_m0r	#coq-IndPrinciples-P_m0r
ref	0	n	#coq-IndPrinciples-n_3a_61
ref	0	nat_ind	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat_ind
ref	0	P_m0r	#coq-IndPrinciples-P_m0r
ref	0	P_m0r	#coq-IndPrinciples-P_m0r
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
def	0	add_assoc'	coq-IndPrinciples-add_assoc_27_
def	0	n	coq-IndPrinciples-n_3a_62
def	0	m	coq-IndPrinciples-m_3a_63
def	0	p	coq-IndPrinciples-p_3a_64
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-IndPrinciples-n_3a_62
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-IndPrinciples-m_3a_63
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	p	#coq-IndPrinciples-p_3a_64
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-IndPrinciples-n_3a_62
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-IndPrinciples-m_3a_63
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	p	#coq-IndPrinciples-p_3a_64
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
def	0	add_comm'	coq-IndPrinciples-add_comm_27_
def	0	n	coq-IndPrinciples-n_3a_65
def	0	m	coq-IndPrinciples-m_3a_66
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-IndPrinciples-n_3a_65
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-IndPrinciples-m_3a_66
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-IndPrinciples-m_3a_66
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-IndPrinciples-n_3a_65
ref	0	add_0_r	#coq-Induction-add_0_r
ref	0	plus_n_Sm	#coq-Induction-plus_n_Sm
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
def	0	add_comm''	coq-IndPrinciples-add_comm_27__27_
def	0	n	coq-IndPrinciples-n_3a_67
def	0	m	coq-IndPrinciples-m_3a_68
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-IndPrinciples-n_3a_67
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-IndPrinciples-m_3a_68
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-IndPrinciples-m_3a_68
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-IndPrinciples-n_3a_67
ref	0	add_0_r	#coq-Induction-add_0_r
ref	0	plus_n_Sm	#coq-Induction-plus_n_Sm
"#

/-- Links of the Coq block `(links := 22)`. -/
def b22 : String := r#"
ref	0	ev_ind	@ProofObjects
def	0	P	coq-IndPrinciples-P_3a_69
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-IndPrinciples-P_3a_69
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	n	coq-IndPrinciples-n_3a_70
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	ev	#coq-ProofObjects-ev
ref	0	n	#coq-IndPrinciples-n_3a_70
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-IndPrinciples-P_3a_69
ref	0	n	#coq-IndPrinciples-n_3a_70
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-IndPrinciples-P_3a_69
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-IndPrinciples-n_3a_70
ref	2	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	n	coq-IndPrinciples-n_3a_71
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	ev	#coq-ProofObjects-ev
ref	0	n	#coq-IndPrinciples-n_3a_71
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-IndPrinciples-P_3a_69
ref	0	n	#coq-IndPrinciples-n_3a_71
"#

/-- Links of the Coq block `(links := 23)`. -/
def b23 : String := r#"
def	0	ev'	coq-IndPrinciples-ev_27_
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	ev'_0	coq-IndPrinciples-ev_27__0
ref	0	ev'	@IndPrinciples
def	0	ev'_2	coq-IndPrinciples-ev_27__2
ref	0	ev'	@IndPrinciples
def	0	ev'_sum	coq-IndPrinciples-ev_27__sum
def	0	n	coq-IndPrinciples-n_3a_74
def	0	m	coq-IndPrinciples-m_3a_75
def	0	Hn	coq-IndPrinciples-Hn_3a_76
ref	0	ev'	@IndPrinciples
ref	0	n	#coq-IndPrinciples-n_3a_74
def	0	Hm	coq-IndPrinciples-Hm_3a_77
ref	0	ev'	@IndPrinciples
ref	0	m	#coq-IndPrinciples-m_3a_75
ref	0	ev'	@IndPrinciples
ref	0	n	#coq-IndPrinciples-n_3a_74
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-IndPrinciples-m_3a_75
def	0	ev_ev'	coq-IndPrinciples-ev_ev_27_
def	0	n	coq-IndPrinciples-n_3a_78
ref	0	ev	#coq-ProofObjects-ev
ref	0	n	#coq-IndPrinciples-n_3a_78
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	ev'	#coq-IndPrinciples-ev_27_
ref	0	n	#coq-IndPrinciples-n_3a_78
ref	0	ev_ind	@ProofObjects
ref	0	ev'_0	#coq-IndPrinciples-ev_27__0
ref	0	ev'_sum	#coq-IndPrinciples-ev_27__sum
ref	0	ev'_2	#coq-IndPrinciples-ev_27__2
"#

/-- Links of the Coq block `(links := 24)`. -/
def b24 : String := r#"
def	0	le₁	coq-IndPrinciples-le1
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	le1_n	coq-IndPrinciples-le1_n
def	0	n	coq-IndPrinciples-n_3a_81
ref	0	le₁	@IndPrinciples
ref	0	n	#coq-IndPrinciples-n_3a_81
ref	0	n	#coq-IndPrinciples-n_3a_81
def	0	le1_S	coq-IndPrinciples-le1_S
def	0	n	coq-IndPrinciples-n_3a_82
def	0	m	coq-IndPrinciples-m_3a_83
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	le₁	@IndPrinciples
ref	0	n	#coq-IndPrinciples-n_3a_82
ref	0	m	#coq-IndPrinciples-m_3a_83
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	le₁	@IndPrinciples
ref	0	n	#coq-IndPrinciples-n_3a_82
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	m	#coq-IndPrinciples-m_3a_83
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	"	coq-IndPrinciples-dcb49d48dea0c82eb271ef74f5398ffa
ref	0	le₁	#coq-IndPrinciples-le1
"#

/-- Links of the Coq block `(links := 25)`. -/
def b25 : String := r#"
def	0	le₂	coq-IndPrinciples-le2
def	0	n	coq-IndPrinciples-n_3a_84
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	le2_n	coq-IndPrinciples-le2_n
ref	0	le₂	@IndPrinciples
ref	0	n	#coq-IndPrinciples-n_3a_84
ref	0	n	#coq-IndPrinciples-n_3a_84
def	0	le2_S	coq-IndPrinciples-le2_S
def	0	m	coq-IndPrinciples-m_3a_87
def	0	H	coq-IndPrinciples-H_3a_88
ref	0	le₂	@IndPrinciples
ref	0	n	#coq-IndPrinciples-n_3a_84
ref	0	m	#coq-IndPrinciples-m_3a_87
ref	0	le₂	@IndPrinciples
ref	0	n	#coq-IndPrinciples-n_3a_84
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	m	#coq-IndPrinciples-m_3a_87
def	0	"	coq-IndPrinciples-b22f9d37eb3ba29bb4f11d08927ef059
ref	0	le₂	#coq-IndPrinciples-le2
"#

/-- Links of the Coq block `(links := 26)`. -/
def b26 : String := r#"
ref	0	le1_ind	@IndPrinciples
def	0	P	coq-IndPrinciples-P_3a_89
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	n	coq-IndPrinciples-n_3a_90
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	P	#coq-IndPrinciples-P_3a_89
ref	0	n	#coq-IndPrinciples-n_3a_90
ref	0	n	#coq-IndPrinciples-n_3a_90
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	n	coq-IndPrinciples-n_3a_91
def	0	m	coq-IndPrinciples-m_3a_92
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-IndPrinciples-n_3a_91
ref	0	<=1	#coq-IndPrinciples-dcb49d48dea0c82eb271ef74f5398ffa
ref	0	m	#coq-IndPrinciples-m_3a_92
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-IndPrinciples-P_3a_89
ref	0	n	#coq-IndPrinciples-n_3a_91
ref	0	m	#coq-IndPrinciples-m_3a_92
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-IndPrinciples-P_3a_89
ref	0	n	#coq-IndPrinciples-n_3a_91
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	m	#coq-IndPrinciples-m_3a_92
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	n	coq-IndPrinciples-n_3a_93
def	0	n₀	coq-IndPrinciples-n0_3a_94
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-IndPrinciples-n_3a_93
ref	0	<=1	#coq-IndPrinciples-dcb49d48dea0c82eb271ef74f5398ffa
ref	0	n₀	#coq-IndPrinciples-n0_3a_94
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-IndPrinciples-P_3a_89
ref	0	n	#coq-IndPrinciples-n_3a_93
ref	0	n₀	#coq-IndPrinciples-n0_3a_94
ref	0	le2_ind	@IndPrinciples
def	0	n	coq-IndPrinciples-n_3a_95
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	P	coq-IndPrinciples-P_3a_96
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-IndPrinciples-P_3a_96
ref	0	n	#coq-IndPrinciples-n_3a_95
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	m	coq-IndPrinciples-m_3a_97
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-IndPrinciples-n_3a_95
ref	0	<=2	#coq-IndPrinciples-b22f9d37eb3ba29bb4f11d08927ef059
ref	0	m	#coq-IndPrinciples-m_3a_97
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-IndPrinciples-P_3a_96
ref	0	m	#coq-IndPrinciples-m_3a_97
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-IndPrinciples-P_3a_96
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	m	#coq-IndPrinciples-m_3a_97
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	n₀	coq-IndPrinciples-n0_3a_98
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-IndPrinciples-n_3a_95
ref	0	<=2	#coq-IndPrinciples-b22f9d37eb3ba29bb4f11d08927ef059
ref	0	n₀	#coq-IndPrinciples-n0_3a_98
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-IndPrinciples-P_3a_96
ref	0	n₀	#coq-IndPrinciples-n0_3a_98
"#

/-- Links of the Coq block `(links := 27)`. -/
def b27 : String := r#"
ref	0	nat_ind	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat_ind
def	0	P	coq-IndPrinciples-P_3a_99
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-IndPrinciples-P_3a_99
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	n	coq-IndPrinciples-n_3a_100
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	P	#coq-IndPrinciples-P_3a_99
ref	0	n	#coq-IndPrinciples-n_3a_100
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-IndPrinciples-P_3a_99
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-IndPrinciples-n_3a_100
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	n	coq-IndPrinciples-n_3a_101
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	P	#coq-IndPrinciples-P_3a_99
ref	0	n	#coq-IndPrinciples-n_3a_101
"#

/-- Links of the Coq block `(links := 28)`. -/
def b28 : String := r#"
def	0	build_proof	coq-IndPrinciples-build_proof
def	0	P	coq-IndPrinciples-P_3a_102
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	evPO	coq-IndPrinciples-evPO_3a_103
ref	0	P	#coq-IndPrinciples-P_3a_102
def	0	evPS	coq-IndPrinciples-evPS_3a_105
def	0	n	coq-IndPrinciples-n_3a_104
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	P	#coq-IndPrinciples-P_3a_102
ref	0	n	#coq-IndPrinciples-n_3a_104
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-IndPrinciples-P_3a_102
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-IndPrinciples-n_3a_104
def	0	n	coq-IndPrinciples-n_3a_106
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	P	#coq-IndPrinciples-P_3a_102
ref	0	n	#coq-IndPrinciples-n_3a_106
ref	0	n	#coq-IndPrinciples-n_3a_106
ref	0	evPO	#coq-IndPrinciples-evPO_3a_103
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	evPS	#coq-IndPrinciples-evPS_3a_105
ref	0	build_proof	@IndPrinciples
ref	0	P	#coq-IndPrinciples-P_3a_102
ref	0	evPO	#coq-IndPrinciples-evPO_3a_103
ref	0	evPS	#coq-IndPrinciples-evPS_3a_105
def	0	nat_ind_tidy	coq-IndPrinciples-nat_ind_tidy
ref	0	build_proof	#coq-IndPrinciples-build_proof
"#

/-- Links of the Coq block `(links := 29)`. -/
def b29 : String := r#"
def	0	mul_0_r'''	coq-IndPrinciples-mul_0_r_27__27__27_
def	0	n	coq-IndPrinciples-n_3a_109
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-IndPrinciples-n_3a_109
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	nat_ind_tidy	#coq-IndPrinciples-nat_ind_tidy
"#

/-- Links of the Coq block `(links := 30)`. -/
def b30 : String := r#"
def	0	even_ev	coq-IndPrinciples-even_ev
def	0	n	coq-IndPrinciples-n_3a_110
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	even	#coq-Basics-even
ref	0	n	#coq-IndPrinciples-n_3a_110
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	ev	#coq-ProofObjects-ev
ref	0	n	#coq-IndPrinciples-n_3a_110
ref	0	ev_0	#coq-ProofObjects-ev_0
ref	0	ev_SS	#coq-ProofObjects-ev_SS
"#

/-- Links of the Coq block `(links := 31)`. -/
def b31 : String := r#"
def	0	nat_ind2	coq-IndPrinciples-nat_ind2
def	0	P	coq-IndPrinciples-P_3a_111
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-IndPrinciples-P_3a_111
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-IndPrinciples-P_3a_111
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	n	coq-IndPrinciples-n_3a_112
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	P	#coq-IndPrinciples-P_3a_111
ref	0	n	#coq-IndPrinciples-n_3a_112
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-IndPrinciples-P_3a_111
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-IndPrinciples-n_3a_112
ref	2	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	n	coq-IndPrinciples-n_3a_113
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	P	#coq-IndPrinciples-P_3a_111
ref	0	n	#coq-IndPrinciples-n_3a_113
def	0	P	coq-IndPrinciples-P_3a_114
def	0	P₀	coq-IndPrinciples-P0_3a_115
def	0	P₁	coq-IndPrinciples-P1_3a_116
def	0	PSS	coq-IndPrinciples-PSS_3a_117
def	0	n	coq-IndPrinciples-n_3a_118
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-IndPrinciples-n_3a_118
ref	0	P₀	#coq-IndPrinciples-P0_3a_115
ref	0	P₁	#coq-IndPrinciples-P1_3a_116
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	PSS	#coq-IndPrinciples-PSS_3a_117
ref	0	f	@IndPrinciples
"#

/-- Links of the Coq block `(links := 32)`. -/
def b32 : String := r#"
def	0	n	coq-IndPrinciples-n_3a_121
ref	0	even	#coq-Basics-even
ref	0	n	#coq-IndPrinciples-n_3a_121
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	ev	#coq-ProofObjects-ev
ref	0	n	#coq-IndPrinciples-n_3a_121
ref	0	nat_ind2	#coq-IndPrinciples-nat_ind2
ref	0	ev_0	#coq-ProofObjects-ev_0
ref	0	ev_SS	#coq-ProofObjects-ev_SS
"#

/-- Links of the Coq block `(links := 33)`. -/
def b33 : String := r#"
def	0	"	coq-IndPrinciples-e6756e10c36f149b18b4a8741ed83079
ref	0	pair	#coq-Poly-pair
ref	0	pair	#coq-Poly-pair
def	0	t_tree	coq-IndPrinciples-t_tree
def	0	X	coq-IndPrinciples-X_3a_122
def	0	t_leaf	coq-IndPrinciples-t_leaf
def	0	t_branch	coq-IndPrinciples-t_branch
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	t_tree	@IndPrinciples
ref	0	X	#coq-IndPrinciples-X_3a_122
ref	0	×	#coq-Poly-11c698c8685bb8ab1cf725545c085ac4
ref	0	X	#coq-IndPrinciples-X_3a_122
ref	0	×	#coq-Poly-11c698c8685bb8ab1cf725545c085ac4
ref	0	t_tree	@IndPrinciples
ref	0	X	#coq-IndPrinciples-X_3a_122
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	t_tree	@IndPrinciples
ref	0	X	#coq-IndPrinciples-X_3a_122
ref	0	t_leaf	#coq-IndPrinciples-t_leaf
ref	0	t_branch	#coq-IndPrinciples-t_branch
"#

/-- Links of the Coq block `(links := 34)`. -/
def b34 : String := r#"
ref	0	t_tree_ind	@IndPrinciples
"#

/-- Links of the Coq block `(links := 35)`. -/
def b35 : String := r#"
def	0	reflect	coq-IndPrinciples-reflect
def	0	X	coq-IndPrinciples-X_3a_125
def	0	t	coq-IndPrinciples-t_3a_126
ref	0	t_tree	#coq-IndPrinciples-t_tree
ref	0	X	#coq-IndPrinciples-X_3a_125
ref	0	t_tree	#coq-IndPrinciples-t_tree
ref	0	X	#coq-IndPrinciples-X_3a_125
ref	0	t	#coq-IndPrinciples-t_3a_126
ref	0	t_leaf	#coq-IndPrinciples-t_leaf
ref	0	t_leaf	#coq-IndPrinciples-t_leaf
ref	0	t_branch	#coq-IndPrinciples-t_branch
ref	0	(	#coq-IndPrinciples-e6756e10c36f149b18b4a8741ed83079
ref	0	,	#coq-IndPrinciples-e6756e10c36f149b18b4a8741ed83079
ref	0	,	#coq-IndPrinciples-e6756e10c36f149b18b4a8741ed83079
ref	0	)	#coq-IndPrinciples-e6756e10c36f149b18b4a8741ed83079
ref	0	t_branch	#coq-IndPrinciples-t_branch
ref	0	(	#coq-IndPrinciples-e6756e10c36f149b18b4a8741ed83079
ref	0	reflect	@IndPrinciples
ref	0	,	#coq-IndPrinciples-e6756e10c36f149b18b4a8741ed83079
ref	0	,	#coq-IndPrinciples-e6756e10c36f149b18b4a8741ed83079
ref	0	reflect	@IndPrinciples
ref	0	)	#coq-IndPrinciples-e6756e10c36f149b18b4a8741ed83079
def	0	reflect_involution	coq-IndPrinciples-reflect_involution
def	0	X	coq-IndPrinciples-X_3a_129
def	0	t	coq-IndPrinciples-t_3a_130
ref	0	t_tree	#coq-IndPrinciples-t_tree
ref	0	X	#coq-IndPrinciples-X_3a_129
ref	0	reflect	#coq-IndPrinciples-reflect
ref	0	reflect	#coq-IndPrinciples-reflect
ref	0	t	#coq-IndPrinciples-t_3a_130
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	t	#coq-IndPrinciples-t_3a_130
"#

/-- Links of the Coq block `(links := 36)`. -/
def b36 : String := r#"
def	0	better_t_tree_ind_type	coq-IndPrinciples-better_t_tree_ind_type
"#

/-- Links of the Coq block `(links := 37)`. -/
def b37 : String := r#"
def	0	better_t_tree_ind	coq-IndPrinciples-better_t_tree_ind
ref	0	better_t_tree_ind_type	#coq-IndPrinciples-better_t_tree_ind_type
"#

/-- Links of the Coq block `(links := 38)`. -/
def b38 : String := r#"
def	0	X	coq-IndPrinciples-X_3a_131
def	0	t	coq-IndPrinciples-t_3a_132
ref	0	t_tree	#coq-IndPrinciples-t_tree
ref	0	X	#coq-IndPrinciples-X_3a_131
ref	0	reflect	#coq-IndPrinciples-reflect
ref	0	reflect	#coq-IndPrinciples-reflect
ref	0	t	#coq-IndPrinciples-t_3a_132
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	t	#coq-IndPrinciples-t_3a_132
"#

end LF.IndPrinciples.CoqLinks

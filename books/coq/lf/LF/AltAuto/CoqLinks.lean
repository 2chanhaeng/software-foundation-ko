/-!
The identifier links of the Coq blocks of `LF.AltAuto`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace LF.AltAuto.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	Arith	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.Arith.html#
ref	0	List	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#
ref	0	IndProp	@IndProp
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	re_opt_e	coq-AltAuto-re_opt_e
def	0	T	coq-AltAuto-T_3a_1
def	0	re	coq-AltAuto-re_3a_2
ref	0	reg_exp	#coq-IndProp-reg_exp
ref	0	T	#coq-AltAuto-T_3a_1
ref	0	reg_exp	#coq-IndProp-reg_exp
ref	0	T	#coq-AltAuto-T_3a_1
ref	0	re	#coq-AltAuto-re_3a_2
ref	0	App	#coq-IndProp-App
ref	0	EmptyStr	#coq-IndProp-EmptyStr
ref	0	re_opt_e	@AltAuto
ref	0	App	#coq-IndProp-App
ref	0	App	#coq-IndProp-App
ref	0	re_opt_e	@AltAuto
ref	0	re_opt_e	@AltAuto
ref	0	Union	#coq-IndProp-Union
ref	0	Union	#coq-IndProp-Union
ref	0	re_opt_e	@AltAuto
ref	0	re_opt_e	@AltAuto
ref	0	Star	#coq-IndProp-Star
ref	0	Star	#coq-IndProp-Star
ref	0	re_opt_e	@AltAuto
ref	0	re	#coq-AltAuto-re_3a_2
ref	0	re	#coq-AltAuto-re_3a_2
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	re_opt_e_match	coq-AltAuto-re_opt_e_match
def	0	T	coq-AltAuto-T_3a_5
def	0	re	coq-AltAuto-re_3a_6
ref	0	reg_exp	#coq-IndProp-reg_exp
ref	0	T	#coq-AltAuto-T_3a_5
def	0	s	coq-AltAuto-s_3a_7
ref	0	s	#coq-AltAuto-s_3a_7
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re	#coq-AltAuto-re_3a_6
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	s	#coq-AltAuto-s_3a_7
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re_opt_e	#coq-AltAuto-re_opt_e
ref	0	re	#coq-AltAuto-re_3a_6
ref	0	MEmpty	#coq-IndProp-MEmpty
ref	0	MChar	#coq-IndProp-MChar
ref	0	MApp	#coq-IndProp-MApp
ref	0	MApp	#coq-IndProp-MApp
ref	0	MApp	#coq-IndProp-MApp
ref	0	MApp	#coq-IndProp-MApp
ref	0	MApp	#coq-IndProp-MApp
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MStar0	#coq-IndProp-MStar0
ref	0	MStarApp	#coq-IndProp-MStarApp
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	silly1	coq-AltAuto-silly1
def	0	n	coq-AltAuto-n_3a_8
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-AltAuto-n_3a_8
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-AltAuto-n_3a_8
def	0	silly2	coq-AltAuto-silly2
def	0	P	coq-AltAuto-P_3a_9
ref	0	P	#coq-AltAuto-P_3a_9
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-AltAuto-P_3a_9
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	simple_semi	coq-AltAuto-simple_semi
def	0	n	coq-AltAuto-n_3a_10
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-AltAuto-n_3a_10
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	=?	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Basics-false
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	simple_semi'	coq-AltAuto-simple_semi_27_
def	0	n	coq-AltAuto-n_3a_11
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-AltAuto-n_3a_11
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	=?	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Basics-false
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	simple_semi''	coq-AltAuto-simple_semi_27__27_
def	0	n	coq-AltAuto-n_3a_12
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-AltAuto-n_3a_12
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	=?	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Basics-false
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	andb_eq_orb	coq-AltAuto-andb_eq_orb
def	0	b	coq-AltAuto-b_3a_13
def	0	c	coq-AltAuto-c_3a_14
ref	0	bool	#coq-Basics-bool
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	andb	#coq-Basics-andb
ref	0	b	#coq-AltAuto-b_3a_13
ref	0	c	#coq-AltAuto-c_3a_14
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	orb	#coq-Basics-orb
ref	0	b	#coq-AltAuto-b_3a_13
ref	0	c	#coq-AltAuto-c_3a_14
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	b	#coq-AltAuto-b_3a_13
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	c	#coq-AltAuto-c_3a_14
def	0	add_assoc	coq-AltAuto-add_assoc
def	0	n	coq-AltAuto-n_3a_15
def	0	m	coq-AltAuto-m_3a_16
def	0	p	coq-AltAuto-p_3a_17
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-AltAuto-n_3a_15
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-AltAuto-m_3a_16
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	p	#coq-AltAuto-p_3a_17
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-AltAuto-n_3a_15
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-AltAuto-m_3a_16
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	p	#coq-AltAuto-p_3a_17
def	0	nonzeros	coq-AltAuto-nonzeros
def	0	lst	coq-AltAuto-lst_3a_18
ref	0	list	#coq-Poly-list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	lst	#coq-AltAuto-lst_3a_18
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	::	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
ref	0	nonzeros	@AltAuto
ref	0	::	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
ref	0	::	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
ref	0	nonzeros	@AltAuto
def	0	nonzeros_app	coq-AltAuto-nonzeros_app
def	0	lst1	coq-AltAuto-lst1_3a_21
def	0	lst2	coq-AltAuto-lst2_3a_22
ref	0	list	#coq-Poly-list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	nonzeros	#coq-AltAuto-nonzeros
ref	0	lst1	#coq-AltAuto-lst1_3a_21
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	lst2	#coq-AltAuto-lst2_3a_22
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	nonzeros	#coq-AltAuto-nonzeros
ref	0	lst1	#coq-AltAuto-lst1_3a_21
ref	0	)	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	(	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	nonzeros	#coq-AltAuto-nonzeros
ref	0	lst2	#coq-AltAuto-lst2_3a_22
ref	0	)	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	re_opt_e_match'	coq-AltAuto-re_opt_e_match_27_
def	0	T	coq-AltAuto-T_3a_23
def	0	re	coq-AltAuto-re_3a_24
ref	0	reg_exp	#coq-IndProp-reg_exp
ref	0	T	#coq-AltAuto-T_3a_23
def	0	s	coq-AltAuto-s_3a_25
ref	0	s	#coq-AltAuto-s_3a_25
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re	#coq-AltAuto-re_3a_24
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	s	#coq-AltAuto-s_3a_25
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re_opt_e	#coq-AltAuto-re_opt_e
ref	0	re	#coq-AltAuto-re_3a_24
ref	0	MEmpty	#coq-IndProp-MEmpty
ref	0	MChar	#coq-IndProp-MChar
ref	0	MApp	#coq-IndProp-MApp
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MStar0	#coq-IndProp-MStar0
ref	0	MStarApp	#coq-IndProp-MStarApp
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	app_length	coq-AltAuto-app_length
def	0	X	coq-AltAuto-X_3a_26
def	0	lst1	coq-AltAuto-lst1_3a_27
def	0	lst2	coq-AltAuto-lst2_3a_28
ref	0	list	#coq-Poly-list
ref	0	X	#coq-AltAuto-X_3a_26
ref	0	length	#coq-Poly-length
ref	0	lst1	#coq-AltAuto-lst1_3a_27
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	lst2	#coq-AltAuto-lst2_3a_28
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	length	#coq-Poly-length
ref	0	lst1	#coq-AltAuto-lst1_3a_27
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	length	#coq-Poly-length
ref	0	lst2	#coq-AltAuto-lst2_3a_28
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
def	0	app_length'	coq-AltAuto-app_length_27_
def	0	X	coq-AltAuto-X_3a_29
def	0	lst1	coq-AltAuto-lst1_3a_30
def	0	lst2	coq-AltAuto-lst2_3a_31
ref	0	list	#coq-Poly-list
ref	0	X	#coq-AltAuto-X_3a_29
ref	0	length	#coq-Poly-length
ref	0	lst1	#coq-AltAuto-lst1_3a_30
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	lst2	#coq-AltAuto-lst2_3a_31
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	length	#coq-Poly-length
ref	0	lst1	#coq-AltAuto-lst1_3a_30
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	length	#coq-Poly-length
ref	0	lst2	#coq-AltAuto-lst2_3a_31
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	add_assoc'	coq-AltAuto-add_assoc_27_
def	0	n	coq-AltAuto-n_3a_32
def	0	m	coq-AltAuto-m_3a_33
def	0	p	coq-AltAuto-p_3a_34
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-AltAuto-n_3a_32
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-AltAuto-m_3a_33
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	p	#coq-AltAuto-p_3a_34
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-AltAuto-n_3a_32
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-AltAuto-m_3a_33
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	p	#coq-AltAuto-p_3a_34
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	re_opt_e_match''	coq-AltAuto-re_opt_e_match_27__27_
def	0	T	coq-AltAuto-T_3a_35
def	0	re	coq-AltAuto-re_3a_36
ref	0	reg_exp	#coq-IndProp-reg_exp
ref	0	T	#coq-AltAuto-T_3a_35
def	0	s	coq-AltAuto-s_3a_37
ref	0	s	#coq-AltAuto-s_3a_37
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re	#coq-AltAuto-re_3a_36
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	s	#coq-AltAuto-s_3a_37
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re_opt_e	#coq-AltAuto-re_opt_e
ref	0	re	#coq-AltAuto-re_3a_36
ref	0	MEmpty	#coq-IndProp-MEmpty
ref	0	MChar	#coq-IndProp-MChar
ref	0	MApp	#coq-IndProp-MApp
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MStar0	#coq-IndProp-MStar0
ref	0	MStarApp	#coq-IndProp-MStarApp
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
def	0	star_app'	coq-AltAuto-star_app_27_
def	0	T	coq-AltAuto-T_3a_38
def	0	s₁	coq-AltAuto-s1_3a_39
def	0	s₂	coq-AltAuto-s2_3a_40
ref	0	list	#coq-Poly-list
ref	0	T	#coq-AltAuto-T_3a_38
def	0	re	coq-AltAuto-re_3a_41
ref	0	reg_exp	#coq-IndProp-reg_exp
ref	0	T	#coq-AltAuto-T_3a_38
ref	0	s₁	#coq-AltAuto-s1_3a_39
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	Star	#coq-IndProp-Star
ref	0	re	#coq-AltAuto-re_3a_41
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	s₂	#coq-AltAuto-s2_3a_40
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	Star	#coq-IndProp-Star
ref	0	re	#coq-AltAuto-re_3a_41
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	s₁	#coq-AltAuto-s1_3a_39
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₂	#coq-AltAuto-s2_3a_40
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	Star	#coq-IndProp-Star
ref	0	re	#coq-AltAuto-re_3a_41
ref	0	Star	#coq-IndProp-Star
ref	0	app_assoc	#coq-Poly-app_assoc
ref	0	MStarApp	#coq-IndProp-MStarApp
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
def	0	star_app''	coq-AltAuto-star_app_27__27_
def	0	T	coq-AltAuto-T_3a_42
def	0	s₁	coq-AltAuto-s1_3a_43
def	0	s₂	coq-AltAuto-s2_3a_44
ref	0	list	#coq-Poly-list
ref	0	T	#coq-AltAuto-T_3a_42
def	0	re	coq-AltAuto-re_3a_45
ref	0	reg_exp	#coq-IndProp-reg_exp
ref	0	T	#coq-AltAuto-T_3a_42
ref	0	s₁	#coq-AltAuto-s1_3a_43
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	Star	#coq-IndProp-Star
ref	0	re	#coq-AltAuto-re_3a_45
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	s₂	#coq-AltAuto-s2_3a_44
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	Star	#coq-IndProp-Star
ref	0	re	#coq-AltAuto-re_3a_45
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	s₁	#coq-AltAuto-s1_3a_43
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₂	#coq-AltAuto-s2_3a_44
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	Star	#coq-IndProp-Star
ref	0	re	#coq-AltAuto-re_3a_45
ref	0	Star	#coq-IndProp-Star
ref	0	app_assoc	#coq-Poly-app_assoc
ref	0	MStarApp	#coq-IndProp-MStarApp
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
def	0	In₁₀	coq-AltAuto-In10
ref	0	In	#coq-Logic-In
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
def	0	In₁₀'	coq-AltAuto-In10_27_
ref	0	In	#coq-Logic-In
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
def	0	ev100	coq-AltAuto-ev100
ref	0	ev	#coq-IndProp-ev
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
def	0	re_opt	coq-AltAuto-re_opt
def	0	T	coq-AltAuto-T_3a_46
def	0	re	coq-AltAuto-re_3a_47
ref	0	reg_exp	#coq-IndProp-reg_exp
ref	0	T	#coq-AltAuto-T_3a_46
ref	0	reg_exp	#coq-IndProp-reg_exp
ref	0	T	#coq-AltAuto-T_3a_46
ref	0	re	#coq-AltAuto-re_3a_47
ref	0	App	#coq-IndProp-App
ref	0	EmptySet	#coq-IndProp-EmptySet
ref	0	EmptySet	#coq-IndProp-EmptySet
ref	0	App	#coq-IndProp-App
ref	0	EmptyStr	#coq-IndProp-EmptyStr
ref	0	re_opt	@AltAuto
ref	0	App	#coq-IndProp-App
ref	0	EmptyStr	#coq-IndProp-EmptyStr
ref	0	re_opt	@AltAuto
ref	0	App	#coq-IndProp-App
ref	0	App	#coq-IndProp-App
ref	0	re_opt	@AltAuto
ref	0	re_opt	@AltAuto
ref	0	Union	#coq-IndProp-Union
ref	0	EmptySet	#coq-IndProp-EmptySet
ref	0	re_opt	@AltAuto
ref	0	Union	#coq-IndProp-Union
ref	0	EmptySet	#coq-IndProp-EmptySet
ref	0	re_opt	@AltAuto
ref	0	Union	#coq-IndProp-Union
ref	0	Union	#coq-IndProp-Union
ref	0	re_opt	@AltAuto
ref	0	re_opt	@AltAuto
ref	0	Star	#coq-IndProp-Star
ref	0	EmptySet	#coq-IndProp-EmptySet
ref	0	EmptyStr	#coq-IndProp-EmptyStr
ref	0	Star	#coq-IndProp-Star
ref	0	EmptyStr	#coq-IndProp-EmptyStr
ref	0	EmptyStr	#coq-IndProp-EmptyStr
ref	0	Star	#coq-IndProp-Star
ref	0	Star	#coq-IndProp-Star
ref	0	re_opt	@AltAuto
ref	0	re	#coq-AltAuto-re_3a_47
ref	0	EmptySet	#coq-IndProp-EmptySet
ref	0	EmptySet	#coq-IndProp-EmptySet
ref	0	EmptyStr	#coq-IndProp-EmptyStr
ref	0	EmptyStr	#coq-IndProp-EmptyStr
ref	0	Char	#coq-IndProp-Char
ref	0	Char	#coq-IndProp-Char
def	0	re_opt_match	coq-AltAuto-re_opt_match
def	0	T	coq-AltAuto-T_3a_50
def	0	re	coq-AltAuto-re_3a_51
ref	0	reg_exp	#coq-IndProp-reg_exp
ref	0	T	#coq-AltAuto-T_3a_50
def	0	s	coq-AltAuto-s_3a_52
ref	0	s	#coq-AltAuto-s_3a_52
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re	#coq-AltAuto-re_3a_51
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	s	#coq-AltAuto-s_3a_52
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re_opt	#coq-AltAuto-re_opt
ref	0	re	#coq-AltAuto-re_3a_51
ref	0	MEmpty	#coq-IndProp-MEmpty
ref	0	MChar	#coq-IndProp-MChar
ref	0	app_nil_r	#coq-Poly-app_nil_r
ref	0	MApp	#coq-IndProp-MApp
ref	0	MApp	#coq-IndProp-MApp
ref	0	MApp	#coq-IndProp-MApp
ref	0	MApp	#coq-IndProp-MApp
ref	0	app_nil_r	#coq-Poly-app_nil_r
ref	0	MApp	#coq-IndProp-MApp
ref	0	MApp	#coq-IndProp-MApp
ref	0	MApp	#coq-IndProp-MApp
ref	0	MApp	#coq-IndProp-MApp
ref	0	app_nil_r	#coq-Poly-app_nil_r
ref	0	MApp	#coq-IndProp-MApp
ref	0	MApp	#coq-IndProp-MApp
ref	0	MApp	#coq-IndProp-MApp
ref	0	MApp	#coq-IndProp-MApp
ref	0	app_nil_r	#coq-Poly-app_nil_r
ref	0	MApp	#coq-IndProp-MApp
ref	0	MApp	#coq-IndProp-MApp
ref	0	MApp	#coq-IndProp-MApp
ref	0	MApp	#coq-IndProp-MApp
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MUnionR	#coq-IndProp-MUnionR
ref	0	MEmpty	#coq-IndProp-MEmpty
ref	0	MEmpty	#coq-IndProp-MEmpty
ref	0	MStar0	#coq-IndProp-MStar0
ref	0	MStar0	#coq-IndProp-MStar0
ref	0	MStar0	#coq-IndProp-MStar0
ref	0	MStar0	#coq-IndProp-MStar0
ref	0	MStar0	#coq-IndProp-MStar0
ref	0	MStar0	#coq-IndProp-MStar0
ref	0	MStar0	#coq-IndProp-MStar0
ref	0	MStar0	#coq-IndProp-MStar0
ref	0	MStar0	#coq-IndProp-MStar0
ref	0	MEmpty	#coq-IndProp-MEmpty
ref	0	star_app	#coq-IndProp-star_app
ref	0	MStar1	#coq-IndProp-MStar1
ref	0	star_app	#coq-IndProp-star_app
ref	0	MStar1	#coq-IndProp-MStar1
ref	0	star_app	#coq-IndProp-star_app
ref	0	MStar1	#coq-IndProp-MStar1
ref	0	star_app	#coq-IndProp-star_app
ref	0	MStar1	#coq-IndProp-MStar1
def	0	re_opt_match'	coq-AltAuto-re_opt_match_27_
def	0	T	coq-AltAuto-T_3a_53
def	0	re	coq-AltAuto-re_3a_54
ref	0	reg_exp	#coq-IndProp-reg_exp
ref	0	T	#coq-AltAuto-T_3a_53
def	0	s	coq-AltAuto-s_3a_55
ref	0	s	#coq-AltAuto-s_3a_55
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re	#coq-AltAuto-re_3a_54
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	s	#coq-AltAuto-s_3a_55
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re_opt	#coq-AltAuto-re_opt
ref	0	re	#coq-AltAuto-re_3a_54
def	0	manual_grade_for_re_opt	coq-AltAuto-manual_grade_for_re_opt
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	#coq-Poly-11c698c8685bb8ab1cf725545c085ac4
ref	0	string	#coq-IndProp-string
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
def	0	hyp_name	coq-AltAuto-hyp_name
def	0	P	coq-AltAuto-P_3a_56
ref	0	P	#coq-AltAuto-P_3a_56
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-AltAuto-P_3a_56
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
def	0	no_hyp_name	coq-AltAuto-no_hyp_name
def	0	P	coq-AltAuto-P_3a_57
ref	0	P	#coq-AltAuto-P_3a_57
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-AltAuto-P_3a_57
"#

/-- Links of the Coq block `(links := 22)`. -/
def b22 : String := r#"
def	0	false_assumed	coq-AltAuto-false_assumed
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	false_assumed'	coq-AltAuto-false_assumed_27_
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	contras	coq-AltAuto-contras
def	0	P	coq-AltAuto-P_3a_58
ref	0	P	#coq-AltAuto-P_3a_58
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	P	#coq-AltAuto-P_3a_58
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	contras'	coq-AltAuto-contras_27_
def	0	P	coq-AltAuto-P_3a_59
ref	0	P	#coq-AltAuto-P_3a_59
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	P	#coq-AltAuto-P_3a_59
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 23)`. -/
def b23 : String := r#"
def	0	many_eq	coq-AltAuto-many_eq
def	0	n	coq-AltAuto-n_3a_60
def	0	m	coq-AltAuto-m_3a_61
def	0	o	coq-AltAuto-o_3a_62
def	0	p	coq-AltAuto-p_3a_63
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-AltAuto-n_3a_60
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-AltAuto-m_3a_61
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	o	#coq-AltAuto-o_3a_62
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	p	#coq-AltAuto-p_3a_63
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	n	#coq-AltAuto-n_3a_60
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	o	#coq-AltAuto-o_3a_62
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	m	#coq-AltAuto-m_3a_61
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	p	#coq-AltAuto-p_3a_63
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
def	0	many_eq'	coq-AltAuto-many_eq_27_
def	0	n	coq-AltAuto-n_3a_64
def	0	m	coq-AltAuto-m_3a_65
def	0	o	coq-AltAuto-o_3a_66
def	0	p	coq-AltAuto-p_3a_67
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-AltAuto-n_3a_64
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-AltAuto-m_3a_65
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	o	#coq-AltAuto-o_3a_66
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	p	#coq-AltAuto-p_3a_67
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	n	#coq-AltAuto-n_3a_64
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	o	#coq-AltAuto-o_3a_66
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	m	#coq-AltAuto-m_3a_65
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	p	#coq-AltAuto-p_3a_67
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
"#

/-- Links of the Coq block `(links := 24)`. -/
def b24 : String := r#"
ref	0	ev_0	#coq-IndProp-ev_0
ref	0	ev	#coq-IndProp-ev
ref	0	ev_SS	#coq-IndProp-ev_SS
def	0	n	coq-AltAuto-n_3a_68
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	ev	#coq-IndProp-ev
ref	0	n	#coq-AltAuto-n_3a_68
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	ev	#coq-IndProp-ev
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-AltAuto-n_3a_68
def	0	constructor_example	coq-AltAuto-constructor_example
def	0	n	coq-AltAuto-n_3a_69
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	ev	#coq-IndProp-ev
ref	0	n	#coq-AltAuto-n_3a_69
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-AltAuto-n_3a_69
ref	0	add_comm	#coq-Induction-add_comm
"#

/-- Links of the Coq block `(links := 25)`. -/
def b25 : String := r#"
ref	0	Lia	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.micromega.Lia.html#
def	0	lia_succeed1	coq-AltAuto-lia_succeed1
def	0	n	coq-AltAuto-n_3a_70
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-AltAuto-n_3a_70
ref	0	>	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'>'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-AltAuto-n_3a_70
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	>	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'>'_x
ref	0	n	#coq-AltAuto-n_3a_70
def	0	lia_succeed2	coq-AltAuto-lia_succeed2
def	0	n	coq-AltAuto-n_3a_71
def	0	m	coq-AltAuto-m_3a_72
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-AltAuto-n_3a_71
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	m	#coq-AltAuto-m_3a_72
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-AltAuto-m_3a_72
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	n	#coq-AltAuto-n_3a_71
def	0	lia_fail1	coq-AltAuto-lia_fail1
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	lia_fail2	coq-AltAuto-lia_fail2
def	0	n	coq-AltAuto-n_3a_73
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-AltAuto-n_3a_73
ref	0	≥	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#73030c22bc0b1fa771c65aa5414c65f9
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	^	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#81fd94e251a61ee523cdd7855774ae7c
ref	0	n	#coq-AltAuto-n_3a_73
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	^	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#81fd94e251a61ee523cdd7855774ae7c
ref	0	(	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#81fd94e251a61ee523cdd7855774ae7c
ref	0	n	#coq-AltAuto-n_3a_73
ref	0	-	#coq-Basics-_3a__3a_nat_scope_3a_x__27_-_27__x
ref	0	)	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#81fd94e251a61ee523cdd7855774ae7c
"#

/-- Links of the Coq block `(links := 26)`. -/
def b26 : String := r#"
ref	0	Ring	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.setoid_ring.Ring.html#
def	0	mult_comm	coq-AltAuto-mult_comm
def	0	n	coq-AltAuto-n_3a_74
def	0	m	coq-AltAuto-m_3a_75
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-AltAuto-n_3a_74
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	m	#coq-AltAuto-m_3a_75
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-AltAuto-m_3a_75
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	n	#coq-AltAuto-n_3a_74
"#

/-- Links of the Coq block `(links := 27)`. -/
def b27 : String := r#"
def	0	eq_example1	coq-AltAuto-eq_example1
def	0	A	coq-AltAuto-A_3a_76
def	0	B	coq-AltAuto-B_3a_77
def	0	C	coq-AltAuto-C_3a_78
def	0	f	coq-AltAuto-f_3a_79
ref	0	A	#coq-AltAuto-A_3a_76
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	B	#coq-AltAuto-B_3a_77
def	0	g	coq-AltAuto-g_3a_80
ref	0	B	#coq-AltAuto-B_3a_77
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	C	#coq-AltAuto-C_3a_78
def	0	x	coq-AltAuto-x_3a_81
ref	0	A	#coq-AltAuto-A_3a_76
def	0	y	coq-AltAuto-y_3a_82
ref	0	B	#coq-AltAuto-B_3a_77
ref	0	y	#coq-AltAuto-y_3a_82
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	f	#coq-AltAuto-f_3a_79
ref	0	x	#coq-AltAuto-x_3a_81
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	g	#coq-AltAuto-g_3a_80
ref	0	y	#coq-AltAuto-y_3a_82
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	g	#coq-AltAuto-g_3a_80
ref	0	f	#coq-AltAuto-f_3a_79
ref	0	x	#coq-AltAuto-x_3a_81
"#

/-- Links of the Coq block `(links := 28)`. -/
def b28 : String := r#"
def	0	eq_example1'	coq-AltAuto-eq_example1_27_
def	0	A	coq-AltAuto-A_3a_83
def	0	B	coq-AltAuto-B_3a_84
def	0	C	coq-AltAuto-C_3a_85
def	0	f	coq-AltAuto-f_3a_86
ref	0	A	#coq-AltAuto-A_3a_83
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	B	#coq-AltAuto-B_3a_84
def	0	g	coq-AltAuto-g_3a_87
ref	0	B	#coq-AltAuto-B_3a_84
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	C	#coq-AltAuto-C_3a_85
def	0	x	coq-AltAuto-x_3a_88
ref	0	A	#coq-AltAuto-A_3a_83
def	0	y	coq-AltAuto-y_3a_89
ref	0	B	#coq-AltAuto-B_3a_84
ref	0	y	#coq-AltAuto-y_3a_89
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	f	#coq-AltAuto-f_3a_86
ref	0	x	#coq-AltAuto-x_3a_88
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	g	#coq-AltAuto-g_3a_87
ref	0	y	#coq-AltAuto-y_3a_89
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	g	#coq-AltAuto-g_3a_87
ref	0	f	#coq-AltAuto-f_3a_86
ref	0	x	#coq-AltAuto-x_3a_88
"#

/-- Links of the Coq block `(links := 29)`. -/
def b29 : String := r#"
def	0	eq_example2	coq-AltAuto-eq_example2
def	0	n	coq-AltAuto-n_3a_90
def	0	m	coq-AltAuto-m_3a_91
def	0	o	coq-AltAuto-o_3a_92
def	0	p	coq-AltAuto-p_3a_93
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-AltAuto-n_3a_90
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-AltAuto-m_3a_91
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	o	#coq-AltAuto-o_3a_92
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	p	#coq-AltAuto-p_3a_93
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	n	#coq-AltAuto-n_3a_90
ref	0	,	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	o	#coq-AltAuto-o_3a_92
ref	0	)	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	m	#coq-AltAuto-m_3a_91
ref	0	,	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	p	#coq-AltAuto-p_3a_93
ref	0	)	#coq-Poly-62264328926d76449e4f268ee9289ca9
def	0	eq_example3	coq-AltAuto-eq_example3
def	0	X	coq-AltAuto-X_3a_94
def	0	h	coq-AltAuto-h_3a_95
ref	0	X	#coq-AltAuto-X_3a_94
def	0	t	coq-AltAuto-t_3a_96
ref	0	list	#coq-Poly-list
ref	0	X	#coq-AltAuto-X_3a_94
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	≠	#coq-Logic-_3a__3a_type_scope_3a_x__27__3c__3e__27__x
ref	0	h	#coq-AltAuto-h_3a_95
ref	0	::	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
ref	0	t	#coq-AltAuto-t_3a_96
"#

/-- Links of the Coq block `(links := 30)`. -/
def b30 : String := r#"
def	0	intuition_succeed1	coq-AltAuto-intuition_succeed1
def	0	P	coq-AltAuto-P_3a_97
ref	0	P	#coq-AltAuto-P_3a_97
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-AltAuto-P_3a_97
def	0	intuition_succeed2	coq-AltAuto-intuition_succeed2
def	0	P	coq-AltAuto-P_3a_98
def	0	Q	coq-AltAuto-Q_3a_99
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	P	#coq-AltAuto-P_3a_98
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	Q	#coq-AltAuto-Q_3a_99
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	P	#coq-AltAuto-P_3a_98
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	Q	#coq-AltAuto-Q_3a_99
def	0	intuition_simplify1	coq-AltAuto-intuition_simplify1
def	0	P	coq-AltAuto-P_3a_100
ref	0	~~	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	P	#coq-AltAuto-P_3a_100
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-AltAuto-P_3a_100
def	0	intuition_simplify2	coq-AltAuto-intuition_simplify2
def	0	x	coq-AltAuto-x_3a_101
def	0	y	coq-AltAuto-y_3a_102
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	P	coq-AltAuto-P_3a_103
def	0	Q	coq-AltAuto-Q_3a_104
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x	#coq-AltAuto-x_3a_101
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y	#coq-AltAuto-y_3a_102
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	P	#coq-AltAuto-P_3a_103
ref	0	x	#coq-AltAuto-x_3a_101
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-AltAuto-Q_3a_104
ref	0	x	#coq-AltAuto-x_3a_101
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	P	#coq-AltAuto-P_3a_103
ref	0	x	#coq-AltAuto-x_3a_101
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-AltAuto-Q_3a_104
ref	0	y	#coq-AltAuto-y_3a_102
"#

/-- Links of the Coq block `(links := 31)`. -/
def b31 : String := r#"
def	0	intuition_simplify2'	coq-AltAuto-intuition_simplify2_27_
def	0	x	coq-AltAuto-x_3a_105
def	0	y	coq-AltAuto-y_3a_106
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	P	coq-AltAuto-P_3a_107
def	0	Q	coq-AltAuto-Q_3a_108
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x	#coq-AltAuto-x_3a_105
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y	#coq-AltAuto-y_3a_106
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	P	#coq-AltAuto-P_3a_107
ref	0	x	#coq-AltAuto-x_3a_105
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-AltAuto-Q_3a_108
ref	0	x	#coq-AltAuto-x_3a_105
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	P	#coq-AltAuto-P_3a_107
ref	0	x	#coq-AltAuto-x_3a_105
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-AltAuto-Q_3a_108
ref	0	y	#coq-AltAuto-y_3a_106
"#

/-- Links of the Coq block `(links := 32)`. -/
def b32 : String := r#"
def	0	plus_id_exercise_from_basics	coq-AltAuto-plus_id_exercise_from_basics
def	0	n	coq-AltAuto-n_3a_109
def	0	m	coq-AltAuto-m_3a_110
def	0	o	coq-AltAuto-o_3a_111
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-AltAuto-n_3a_109
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-AltAuto-m_3a_110
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	m	#coq-AltAuto-m_3a_110
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	o	#coq-AltAuto-o_3a_111
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-AltAuto-n_3a_109
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-AltAuto-m_3a_110
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-AltAuto-m_3a_110
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	o	#coq-AltAuto-o_3a_111
def	0	add_assoc_from_induction	coq-AltAuto-add_assoc_from_induction
def	0	n	coq-AltAuto-n_3a_112
def	0	m	coq-AltAuto-m_3a_113
def	0	p	coq-AltAuto-p_3a_114
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-AltAuto-n_3a_112
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-AltAuto-m_3a_113
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	p	#coq-AltAuto-p_3a_114
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-AltAuto-n_3a_112
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-AltAuto-m_3a_113
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	p	#coq-AltAuto-p_3a_114
def	0	S_injective_from_tactics	coq-AltAuto-S_injective_from_tactics
def	0	n	coq-AltAuto-n_3a_115
def	0	m	coq-AltAuto-m_3a_116
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-AltAuto-n_3a_115
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	m	#coq-AltAuto-m_3a_116
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-AltAuto-n_3a_115
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-AltAuto-m_3a_116
def	0	or_distributes_over_and_from_logic	coq-AltAuto-or_distributes_over_and_from_logic
def	0	P	coq-AltAuto-P_3a_117
def	0	Q	coq-AltAuto-Q_3a_118
def	0	R	coq-AltAuto-R_3a_119
ref	0	P	#coq-AltAuto-P_3a_117
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	Q	#coq-AltAuto-Q_3a_118
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	R	#coq-AltAuto-R_3a_119
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	P	#coq-AltAuto-P_3a_117
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	Q	#coq-AltAuto-Q_3a_118
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	P	#coq-AltAuto-P_3a_117
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	R	#coq-AltAuto-R_3a_119
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
"#

/-- Links of the Coq block `(links := 33)`. -/
def b33 : String := r#"
def	0	auto_example_1	coq-AltAuto-auto_example_1
def	0	P	coq-AltAuto-P_3a_120
def	0	Q	coq-AltAuto-Q_3a_121
def	0	R	coq-AltAuto-R_3a_122
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-AltAuto-P_3a_120
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-AltAuto-Q_3a_121
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-AltAuto-Q_3a_121
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-AltAuto-R_3a_122
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-AltAuto-P_3a_120
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-AltAuto-R_3a_122
"#

/-- Links of the Coq block `(links := 34)`. -/
def b34 : String := r#"
def	0	auto_example_1'	coq-AltAuto-auto_example_1_27_
def	0	P	coq-AltAuto-P_3a_123
def	0	Q	coq-AltAuto-Q_3a_124
def	0	R	coq-AltAuto-R_3a_125
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-AltAuto-P_3a_123
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-AltAuto-Q_3a_124
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-AltAuto-Q_3a_124
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-AltAuto-R_3a_125
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-AltAuto-P_3a_123
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-AltAuto-R_3a_125
"#

/-- Links of the Coq block `(links := 35)`. -/
def b35 : String := r#"
def	0	auto_example_2	coq-AltAuto-auto_example_2
def	0	P	coq-AltAuto-P_3a_126
def	0	Q	coq-AltAuto-Q_3a_127
def	0	R	coq-AltAuto-R_3a_128
def	0	S	coq-AltAuto-S_3a_129
def	0	T	coq-AltAuto-T_3a_130
def	0	U	coq-AltAuto-U_3a_131
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-AltAuto-P_3a_126
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-AltAuto-Q_3a_127
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-AltAuto-P_3a_126
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-AltAuto-R_3a_128
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	T	#coq-AltAuto-T_3a_130
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-AltAuto-R_3a_128
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	S	#coq-AltAuto-S_3a_129
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	T	#coq-AltAuto-T_3a_130
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	U	#coq-AltAuto-U_3a_131
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	((	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-AltAuto-P_3a_126
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-AltAuto-Q_3a_127
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-AltAuto-P_3a_126
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	S	#coq-AltAuto-S_3a_129
ref	0	))	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	T	#coq-AltAuto-T_3a_130
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-AltAuto-P_3a_126
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	U	#coq-AltAuto-U_3a_131
"#

/-- Links of the Coq block `(links := 36)`. -/
def b36 : String := r#"
def	0	auto_example_3	coq-AltAuto-auto_example_3
def	0	P	coq-AltAuto-P_3a_132
def	0	Q	coq-AltAuto-Q_3a_133
def	0	R	coq-AltAuto-R_3a_134
def	0	S	coq-AltAuto-S_3a_135
def	0	T	coq-AltAuto-T_3a_136
def	0	U	coq-AltAuto-U_3a_137
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-AltAuto-P_3a_132
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-AltAuto-Q_3a_133
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-AltAuto-Q_3a_133
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-AltAuto-R_3a_134
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-AltAuto-R_3a_134
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	S	#coq-AltAuto-S_3a_135
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	S	#coq-AltAuto-S_3a_135
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	T	#coq-AltAuto-T_3a_136
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	T	#coq-AltAuto-T_3a_136
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	U	#coq-AltAuto-U_3a_137
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-AltAuto-P_3a_132
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	U	#coq-AltAuto-U_3a_137
"#

/-- Links of the Coq block `(links := 37)`. -/
def b37 : String := r#"
def	0	auto_example_4	coq-AltAuto-auto_example_4
def	0	P	coq-AltAuto-P_3a_138
def	0	Q	coq-AltAuto-Q_3a_139
def	0	R	coq-AltAuto-R_3a_140
ref	0	Q	#coq-AltAuto-Q_3a_139
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-AltAuto-Q_3a_139
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-AltAuto-R_3a_140
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-AltAuto-P_3a_138
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	Q	#coq-AltAuto-Q_3a_139
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	R	#coq-AltAuto-R_3a_140
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
"#

/-- Links of the Coq block `(links := 38)`. -/
def b38 : String := r#"
def	0	auto_example_5	coq-AltAuto-auto_example_5
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 39)`. -/
def b39 : String := r#"
def	0	le_antisym	coq-AltAuto-le_antisym
def	0	n	coq-AltAuto-n_3a_141
def	0	m	coq-AltAuto-m_3a_142
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-AltAuto-n_3a_141
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	m	#coq-AltAuto-m_3a_142
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	m	#coq-AltAuto-m_3a_142
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	n	#coq-AltAuto-n_3a_141
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-AltAuto-n_3a_141
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-AltAuto-m_3a_142
def	0	auto_example_6	coq-AltAuto-auto_example_6
def	0	n	coq-AltAuto-n_3a_143
def	0	m	coq-AltAuto-m_3a_144
def	0	p	coq-AltAuto-p_3a_145
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-AltAuto-n_3a_143
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	p	#coq-AltAuto-p_3a_145
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-AltAuto-n_3a_143
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	m	#coq-AltAuto-m_3a_144
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	m	#coq-AltAuto-m_3a_144
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	n	#coq-AltAuto-n_3a_143
ref	0	))	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-AltAuto-n_3a_143
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	p	#coq-AltAuto-p_3a_145
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-AltAuto-n_3a_143
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-AltAuto-m_3a_144
ref	0	le_antisym	#coq-AltAuto-le_antisym
"#

/-- Links of the Coq block `(links := 40)`. -/
def b40 : String := r#"
def	0	auto_example_6'	coq-AltAuto-auto_example_6_27_
def	0	n	coq-AltAuto-n_3a_146
def	0	m	coq-AltAuto-m_3a_147
def	0	p	coq-AltAuto-p_3a_148
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-AltAuto-n_3a_146
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	p	#coq-AltAuto-p_3a_148
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-AltAuto-n_3a_146
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	m	#coq-AltAuto-m_3a_147
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	m	#coq-AltAuto-m_3a_147
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	n	#coq-AltAuto-n_3a_146
ref	0	))	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-AltAuto-n_3a_146
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	p	#coq-AltAuto-p_3a_148
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-AltAuto-n_3a_146
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-AltAuto-m_3a_147
"#

/-- Links of the Coq block `(links := 41)`. -/
def b41 : String := r#"
def	0	is_fortytwo	coq-AltAuto-is_fortytwo
def	0	x	coq-AltAuto-x_3a_149
ref	0	x	#coq-AltAuto-x_3a_149
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	auto_example_7	coq-AltAuto-auto_example_7
def	0	x	coq-AltAuto-x_3a_150
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x	#coq-AltAuto-x_3a_150
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	x	#coq-AltAuto-x_3a_150
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	is_fortytwo	#coq-AltAuto-is_fortytwo
ref	0	x	#coq-AltAuto-x_3a_150
ref	0	is_fortytwo	#coq-AltAuto-is_fortytwo
def	0	auto_example_7'	coq-AltAuto-auto_example_7_27_
def	0	x	coq-AltAuto-x_3a_151
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x	#coq-AltAuto-x_3a_151
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	x	#coq-AltAuto-x_3a_151
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	is_fortytwo	#coq-AltAuto-is_fortytwo
ref	0	x	#coq-AltAuto-x_3a_151
"#

/-- Links of the Coq block `(links := 42)`. -/
def b42 : String := r#"
def	0	auto_example_8	coq-AltAuto-auto_example_8
def	0	n	coq-AltAuto-n_3a_152
def	0	m	coq-AltAuto-m_3a_153
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-AltAuto-n_3a_152
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-AltAuto-m_3a_153
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-AltAuto-m_3a_153
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-AltAuto-n_3a_152
"#

/-- Links of the Coq block `(links := 43)`. -/
def b43 : String := r#"
def	0	re_opt_match''	coq-AltAuto-re_opt_match_27__27_
def	0	T	coq-AltAuto-T_3a_154
def	0	re	coq-AltAuto-re_3a_155
ref	0	reg_exp	#coq-IndProp-reg_exp
ref	0	T	#coq-AltAuto-T_3a_154
def	0	s	coq-AltAuto-s_3a_156
ref	0	s	#coq-AltAuto-s_3a_156
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re	#coq-AltAuto-re_3a_155
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	s	#coq-AltAuto-s_3a_156
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re_opt	#coq-AltAuto-re_opt
ref	0	re	#coq-AltAuto-re_3a_155
def	0	manual_grade_for_re_opt_match''	coq-AltAuto-manual_grade_for_re_opt_match_27__27_
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	#coq-Poly-11c698c8685bb8ab1cf725545c085ac4
ref	0	string	#coq-IndProp-string
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
"#

/-- Links of the Coq block `(links := 44)`. -/
def b44 : String := r#"
ref	0	Pumping	#coq-IndProp-Pumping
def	0	weak_pumping	coq-AltAuto-weak_pumping
def	0	T	coq-AltAuto-T_3a_157
def	0	re	coq-AltAuto-re_3a_158
ref	0	reg_exp	#coq-IndProp-reg_exp
ref	0	T	#coq-AltAuto-T_3a_157
def	0	s	coq-AltAuto-s_3a_159
ref	0	s	#coq-AltAuto-s_3a_159
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re	#coq-AltAuto-re_3a_158
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	pumping_constant	#coq-IndProp-Pumping_2e_pumping_constant
ref	0	re	#coq-AltAuto-re_3a_158
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	length	#coq-Poly-length
ref	0	s	#coq-AltAuto-s_3a_159
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	s₁	coq-AltAuto-s1_3a_160
def	0	s₂	coq-AltAuto-s2_3a_161
def	0	s₃	coq-AltAuto-s3_3a_162
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	s	#coq-AltAuto-s_3a_159
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	s₁	#coq-AltAuto-s1_3a_160
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₂	#coq-AltAuto-s2_3a_161
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₃	#coq-AltAuto-s3_3a_162
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	s₂	#coq-AltAuto-s2_3a_161
ref	0	≠	#coq-Logic-_3a__3a_type_scope_3a_x__27__3c__3e__27__x
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
def	0	m	coq-AltAuto-m_3a_163
ref	0	s₁	#coq-AltAuto-s1_3a_160
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	napp	#coq-IndProp-Pumping_2e_napp
ref	0	m	#coq-AltAuto-m_3a_163
ref	0	s₂	#coq-AltAuto-s2_3a_161
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₃	#coq-AltAuto-s3_3a_162
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re	#coq-AltAuto-re_3a_158
def	0	manual_grade_for_pumping_redux	coq-AltAuto-manual_grade_for_pumping_redux
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	#coq-Poly-11c698c8685bb8ab1cf725545c085ac4
ref	0	string	#coq-IndProp-string
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
"#

/-- Links of the Coq block `(links := 45)`. -/
def b45 : String := r#"
def	0	pumping	coq-AltAuto-pumping
def	0	T	coq-AltAuto-T_3a_164
def	0	re	coq-AltAuto-re_3a_165
ref	0	reg_exp	#coq-IndProp-reg_exp
ref	0	T	#coq-AltAuto-T_3a_164
def	0	s	coq-AltAuto-s_3a_166
ref	0	s	#coq-AltAuto-s_3a_166
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re	#coq-AltAuto-re_3a_165
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	pumping_constant	#coq-IndProp-Pumping_2e_pumping_constant
ref	0	re	#coq-AltAuto-re_3a_165
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	length	#coq-Poly-length
ref	0	s	#coq-AltAuto-s_3a_166
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	s₁	coq-AltAuto-s1_3a_167
def	0	s₂	coq-AltAuto-s2_3a_168
def	0	s₃	coq-AltAuto-s3_3a_169
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	s	#coq-AltAuto-s_3a_166
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	s₁	#coq-AltAuto-s1_3a_167
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₂	#coq-AltAuto-s2_3a_168
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₃	#coq-AltAuto-s3_3a_169
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	s₂	#coq-AltAuto-s2_3a_168
ref	0	≠	#coq-Logic-_3a__3a_type_scope_3a_x__27__3c__3e__27__x
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	length	#coq-Poly-length
ref	0	s₁	#coq-AltAuto-s1_3a_167
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	length	#coq-Poly-length
ref	0	s₂	#coq-AltAuto-s2_3a_168
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	pumping_constant	#coq-IndProp-Pumping_2e_pumping_constant
ref	0	re	#coq-AltAuto-re_3a_165
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
def	0	m	coq-AltAuto-m_3a_170
ref	0	s₁	#coq-AltAuto-s1_3a_167
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	napp	#coq-IndProp-Pumping_2e_napp
ref	0	m	#coq-AltAuto-m_3a_170
ref	0	s₂	#coq-AltAuto-s2_3a_168
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₃	#coq-AltAuto-s3_3a_169
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re	#coq-AltAuto-re_3a_165
def	0	manual_grade_for_pumping_redux_strong	coq-AltAuto-manual_grade_for_pumping_redux_strong
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	#coq-Poly-11c698c8685bb8ab1cf725545c085ac4
ref	0	string	#coq-IndProp-string
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
"#

/-- Links of the Coq block `(links := 46)`. -/
def b46 : String := r#"
def	0	trans_example1	coq-AltAuto-trans_example1
def	0	a	coq-AltAuto-a_3a_171
def	0	b	coq-AltAuto-b_3a_172
def	0	c	coq-AltAuto-c_3a_173
def	0	d	coq-AltAuto-d_3a_174
ref	0	a	#coq-AltAuto-a_3a_171
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	b	#coq-AltAuto-b_3a_172
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	b	#coq-AltAuto-b_3a_172
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	c	#coq-AltAuto-c_3a_173
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	c	#coq-AltAuto-c_3a_173
ref	0	)	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	b	#coq-AltAuto-b_3a_172
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	d	#coq-AltAuto-d_3a_174
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	a	#coq-AltAuto-a_3a_171
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	d	#coq-AltAuto-d_3a_174
ref	0	Nat.le_trans	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#Nat.le_trans
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	mul_comm	#coq-Induction-mul_comm
"#

/-- Links of the Coq block `(links := 47)`. -/
def b47 : String := r#"
def	0	trans_example1'	coq-AltAuto-trans_example1_27_
def	0	a	coq-AltAuto-a_3a_175
def	0	b	coq-AltAuto-b_3a_176
def	0	c	coq-AltAuto-c_3a_177
def	0	d	coq-AltAuto-d_3a_178
ref	0	a	#coq-AltAuto-a_3a_175
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	b	#coq-AltAuto-b_3a_176
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	b	#coq-AltAuto-b_3a_176
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	c	#coq-AltAuto-c_3a_177
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	c	#coq-AltAuto-c_3a_177
ref	0	)	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	b	#coq-AltAuto-b_3a_176
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	d	#coq-AltAuto-d_3a_178
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	a	#coq-AltAuto-a_3a_175
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	d	#coq-AltAuto-d_3a_178
ref	0	Nat.le_trans	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#Nat.le_trans
ref	0	mul_comm	#coq-Induction-mul_comm
"#

/-- Links of the Coq block `(links := 48)`. -/
def b48 : String := r#"
def	0	trans_example2	coq-AltAuto-trans_example2
def	0	a	coq-AltAuto-a_3a_179
def	0	b	coq-AltAuto-b_3a_180
def	0	c	coq-AltAuto-c_3a_181
def	0	d	coq-AltAuto-d_3a_182
ref	0	a	#coq-AltAuto-a_3a_179
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	b	#coq-AltAuto-b_3a_180
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	b	#coq-AltAuto-b_3a_180
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	c	#coq-AltAuto-c_3a_181
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	b	#coq-AltAuto-b_3a_180
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	b	#coq-AltAuto-b_3a_180
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	c	#coq-AltAuto-c_3a_181
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	d	#coq-AltAuto-d_3a_182
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	a	#coq-AltAuto-a_3a_179
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	d	#coq-AltAuto-d_3a_182
ref	0	Nat.le_trans	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#Nat.le_trans
"#

/-- Links of the Coq block `(links := 49)`. -/
def b49 : String := r#"
def	0	sat_ex₁	coq-AltAuto-sat_ex1
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	sat_ex₂	coq-AltAuto-sat_ex2
def	0	n	coq-AltAuto-n_3a_183
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	-	#coq-Basics-_3a__3a_nat_scope_3a_x__27_-_27__x
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-AltAuto-n_3a_183
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-AltAuto-n_3a_183
"#

/-- Links of the Coq block `(links := 50)`. -/
def b50 : String := r#"
def	0	plus_1_neq_0	coq-AltAuto-plus_1_neq_0
def	0	n	coq-AltAuto-n_3a_184
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	n	#coq-AltAuto-n_3a_184
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	)	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	=?	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Basics-false
def	0	negb_involutive	coq-AltAuto-negb_involutive
def	0	b	coq-AltAuto-b_3a_185
ref	0	bool	#coq-Basics-bool
ref	0	negb	#coq-Basics-negb
ref	0	negb	#coq-Basics-negb
ref	0	b	#coq-AltAuto-b_3a_185
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	b	#coq-AltAuto-b_3a_185
def	0	andb_commutative	coq-AltAuto-andb_commutative
def	0	b	coq-AltAuto-b_3a_186
def	0	c	coq-AltAuto-c_3a_187
ref	0	andb	#coq-Basics-andb
ref	0	b	#coq-AltAuto-b_3a_186
ref	0	c	#coq-AltAuto-c_3a_187
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	andb	#coq-Basics-andb
ref	0	c	#coq-AltAuto-c_3a_187
ref	0	b	#coq-AltAuto-b_3a_186
"#

/-- Links of the Coq block `(links := 51)`. -/
def b51 : String := r#"
def	0	plus_1_neq_0'	coq-AltAuto-plus_1_neq_0_27_
def	0	n	coq-AltAuto-n_3a_188
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	n	#coq-AltAuto-n_3a_188
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	)	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	=?	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Basics-false
def	0	negb_involutive'	coq-AltAuto-negb_involutive_27_
def	0	b	coq-AltAuto-b_3a_189
ref	0	bool	#coq-Basics-bool
ref	0	negb	#coq-Basics-negb
ref	0	negb	#coq-Basics-negb
ref	0	b	#coq-AltAuto-b_3a_189
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	b	#coq-AltAuto-b_3a_189
def	0	andb_commutative'	coq-AltAuto-andb_commutative_27_
def	0	b	coq-AltAuto-b_3a_190
def	0	c	coq-AltAuto-c_3a_191
ref	0	andb	#coq-Basics-andb
ref	0	b	#coq-AltAuto-b_3a_190
ref	0	c	#coq-AltAuto-c_3a_191
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	andb	#coq-Basics-andb
ref	0	c	#coq-AltAuto-c_3a_191
ref	0	b	#coq-AltAuto-b_3a_190
"#

/-- Links of the Coq block `(links := 52)`. -/
def b52 : String := r#"
def	0	andb3_exchange	coq-AltAuto-andb3_exchange
def	0	b	coq-AltAuto-b_3a_192
def	0	c	coq-AltAuto-c_3a_193
def	0	d	coq-AltAuto-d_3a_194
ref	0	andb	#coq-Basics-andb
ref	0	andb	#coq-Basics-andb
ref	0	b	#coq-AltAuto-b_3a_192
ref	0	c	#coq-AltAuto-c_3a_193
ref	0	d	#coq-AltAuto-d_3a_194
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	andb	#coq-Basics-andb
ref	0	andb	#coq-Basics-andb
ref	0	b	#coq-AltAuto-b_3a_192
ref	0	d	#coq-AltAuto-d_3a_194
ref	0	c	#coq-AltAuto-c_3a_193
"#

/-- Links of the Coq block `(links := 53)`. -/
def b53 : String := r#"
def	0	andb_true_elim2	coq-AltAuto-andb_true_elim2
def	0	b	coq-AltAuto-b_3a_195
def	0	c	coq-AltAuto-c_3a_196
ref	0	bool	#coq-Basics-bool
ref	0	andb	#coq-Basics-andb
ref	0	b	#coq-AltAuto-b_3a_195
ref	0	c	#coq-AltAuto-c_3a_196
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	c	#coq-AltAuto-c_3a_196
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
"#

/-- Links of the Coq block `(links := 54)`. -/
def b54 : String := r#"
def	0	andb_true_elim2'	coq-AltAuto-andb_true_elim2_27_
def	0	b	coq-AltAuto-b_3a_197
def	0	c	coq-AltAuto-c_3a_198
ref	0	bool	#coq-Basics-bool
ref	0	andb	#coq-Basics-andb
ref	0	b	#coq-AltAuto-b_3a_197
ref	0	c	#coq-AltAuto-c_3a_198
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	c	#coq-AltAuto-c_3a_198
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
"#

/-- Links of the Coq block `(links := 55)`. -/
def b55 : String := r#"
def	0	andb3_exchange'	coq-AltAuto-andb3_exchange_27_
def	0	b	coq-AltAuto-b_3a_199
def	0	c	coq-AltAuto-c_3a_200
def	0	d	coq-AltAuto-d_3a_201
ref	0	andb	#coq-Basics-andb
ref	0	andb	#coq-Basics-andb
ref	0	b	#coq-AltAuto-b_3a_199
ref	0	c	#coq-AltAuto-c_3a_200
ref	0	d	#coq-AltAuto-d_3a_201
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	andb	#coq-Basics-andb
ref	0	andb	#coq-Basics-andb
ref	0	b	#coq-AltAuto-b_3a_199
ref	0	d	#coq-AltAuto-d_3a_201
ref	0	c	#coq-AltAuto-c_3a_200
"#

/-- Links of the Coq block `(links := 56)`. -/
def b56 : String := r#"
def	0	app_nil_r	coq-AltAuto-app_nil_r
def	0	X	coq-AltAuto-X_3a_202
def	0	lst	coq-AltAuto-lst_3a_203
ref	0	list	#coq-Poly-list
ref	0	X	#coq-AltAuto-X_3a_202
ref	0	lst	#coq-AltAuto-lst_3a_203
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	lst	#coq-AltAuto-lst_3a_203
"#

/-- Links of the Coq block `(links := 57)`. -/
def b57 : String := r#"
def	0	match_ex₁	coq-AltAuto-match_ex1
ref	0	True	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#True
ref	0	True	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#True
ref	0	I	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#I
"#

/-- Links of the Coq block `(links := 58)`. -/
def b58 : String := r#"
def	0	match_ex₂	coq-AltAuto-match_ex2
ref	0	True	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#True
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	True	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#True
ref	0	True	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#True
ref	0	I	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#I
ref	0	True	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#True
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	True	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#True
ref	0	I	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#I
"#

/-- Links of the Coq block `(links := 59)`. -/
def b59 : String := r#"
def	0	match_ex₂'	coq-AltAuto-match_ex2_27_
ref	0	True	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#True
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	True	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#True
ref	0	True	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#True
ref	0	I	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#I
ref	0	True	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#True
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	True	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#True
ref	0	I	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#I
"#

/-- Links of the Coq block `(links := 60)`. -/
def b60 : String := r#"
def	0	redundant_match	coq-AltAuto-redundant_match
def	0	n	coq-AltAuto-n_3a_204
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-AltAuto-n_3a_204
"#

/-- Links of the Coq block `(links := 61)`. -/
def b61 : String := r#"
def	0	match_ex₂''	coq-AltAuto-match_ex2_27__27_
ref	0	True	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#True
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	True	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#True
ref	0	I	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#I
ref	0	True	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#True
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	True	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#True
ref	0	I	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#I
"#

/-- Links of the Coq block `(links := 62)`. -/
def b62 : String := r#"
def	0	match_ex₂'''	coq-AltAuto-match_ex2_27__27__27_
ref	0	True	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#True
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	True	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#True
ref	0	I	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#I
ref	0	I	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#I
"#

/-- Links of the Coq block `(links := 63)`. -/
def b63 : String := r#"
def	0	match_ex₃	coq-AltAuto-match_ex3
def	0	P	coq-AltAuto-P_3a_206
ref	0	P	#coq-AltAuto-P_3a_206
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-AltAuto-P_3a_206
"#

/-- Links of the Coq block `(links := 64)`. -/
def b64 : String := r#"
def	0	match_ex₃'	coq-AltAuto-match_ex3_27_
def	0	P	coq-AltAuto-P_3a_207
ref	0	P	#coq-AltAuto-P_3a_207
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-AltAuto-P_3a_207
"#

/-- Links of the Coq block `(links := 65)`. -/
def b65 : String := r#"
def	0	match_ex₄	coq-AltAuto-match_ex4
def	0	P	coq-AltAuto-P_3a_208
def	0	Q	coq-AltAuto-Q_3a_209
ref	0	P	#coq-AltAuto-P_3a_208
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-AltAuto-Q_3a_209
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-AltAuto-P_3a_208
"#

/-- Links of the Coq block `(links := 66)`. -/
def b66 : String := r#"
def	0	match_ex₅	coq-AltAuto-match_ex5
def	0	P	coq-AltAuto-P_3a_210
def	0	Q	coq-AltAuto-Q_3a_211
def	0	R	coq-AltAuto-R_3a_212
ref	0	P	#coq-AltAuto-P_3a_210
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-AltAuto-Q_3a_211
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-AltAuto-R_3a_212
"#

/-- Links of the Coq block `(links := 67)`. -/
def b67 : String := r#"
def	0	P	coq-AltAuto-P_3a_213
def	0	Q	coq-AltAuto-Q_3a_214
ref	0	P	#coq-AltAuto-P_3a_213
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-AltAuto-Q_3a_214
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-AltAuto-P_3a_213
"#

/-- Links of the Coq block `(links := 68)`. -/
def b68 : String := r#"
def	0	dup_first_two_elts	coq-AltAuto-dup_first_two_elts
def	0	lst	coq-AltAuto-lst_3a_215
ref	0	list	#coq-Poly-list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	lst	#coq-AltAuto-lst_3a_215
ref	0	::	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
ref	0	::	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
"#

/-- Links of the Coq block `(links := 69)`. -/
def b69 : String := r#"
def	0	app_nil_r'	coq-AltAuto-app_nil_r_27_
def	0	X	coq-AltAuto-X_3a_217
def	0	lst	coq-AltAuto-lst_3a_218
ref	0	list	#coq-Poly-list
ref	0	X	#coq-AltAuto-X_3a_217
ref	0	lst	#coq-AltAuto-lst_3a_218
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	lst	#coq-AltAuto-lst_3a_218
"#

/-- Links of the Coq block `(links := 70)`. -/
def b70 : String := r#"
ref	1	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	app_nil_r''	coq-AltAuto-app_nil_r_27__27_
def	0	X	coq-AltAuto-X_3a_219
def	0	lst	coq-AltAuto-lst_3a_220
ref	0	list	#coq-Poly-list
ref	0	X	#coq-AltAuto-X_3a_219
ref	0	lst	#coq-AltAuto-lst_3a_220
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	lst	#coq-AltAuto-lst_3a_220
"#

/-- Links of the Coq block `(links := 71)`. -/
def b71 : String := r#"
def	0	add_assoc''	coq-AltAuto-add_assoc_27__27_
def	0	n	coq-AltAuto-n_3a_221
def	0	m	coq-AltAuto-m_3a_222
def	0	p	coq-AltAuto-p_3a_223
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-AltAuto-n_3a_221
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-AltAuto-m_3a_222
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	p	#coq-AltAuto-p_3a_223
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-AltAuto-n_3a_221
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-AltAuto-m_3a_222
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	p	#coq-AltAuto-p_3a_223
def	0	add_assoc'''	coq-AltAuto-add_assoc_27__27__27_
def	0	n	coq-AltAuto-n_3a_224
def	0	m	coq-AltAuto-m_3a_225
def	0	p	coq-AltAuto-p_3a_226
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-AltAuto-n_3a_224
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-AltAuto-m_3a_225
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	p	#coq-AltAuto-p_3a_226
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-AltAuto-n_3a_224
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-AltAuto-m_3a_225
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	p	#coq-AltAuto-p_3a_226
def	0	plus_n_Sm	coq-AltAuto-plus_n_Sm
def	0	n	coq-AltAuto-n_3a_227
def	0	m	coq-AltAuto-m_3a_228
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-AltAuto-n_3a_227
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-AltAuto-m_3a_228
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-AltAuto-n_3a_227
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	m	#coq-AltAuto-m_3a_228
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
def	0	plus_n_Sm'	coq-AltAuto-plus_n_Sm_27_
def	0	n	coq-AltAuto-n_3a_229
def	0	m	coq-AltAuto-m_3a_230
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-AltAuto-n_3a_229
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-AltAuto-m_3a_230
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-AltAuto-n_3a_229
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	m	#coq-AltAuto-m_3a_230
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
"#

/-- Links of the Coq block `(links := 72)`. -/
def b72 : String := r#"
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
"#

/-- Links of the Coq block `(links := 73)`. -/
def b73 : String := r#"
def	0	imp1	coq-AltAuto-imp1
def	0	P	coq-AltAuto-P_3a_231
ref	0	P	#coq-AltAuto-P_3a_231
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-AltAuto-P_3a_231
def	0	imp2	coq-AltAuto-imp2
def	0	P	coq-AltAuto-P_3a_232
def	0	Q	coq-AltAuto-Q_3a_233
ref	0	P	#coq-AltAuto-P_3a_232
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-AltAuto-P_3a_232
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-AltAuto-Q_3a_233
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-AltAuto-Q_3a_233
def	0	imp3	coq-AltAuto-imp3
def	0	P	coq-AltAuto-P_3a_234
def	0	Q	coq-AltAuto-Q_3a_235
def	0	R	coq-AltAuto-R_3a_236
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-AltAuto-P_3a_234
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-AltAuto-Q_3a_235
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-AltAuto-R_3a_236
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-AltAuto-Q_3a_235
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-AltAuto-P_3a_234
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-AltAuto-R_3a_236
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
"#

/-- Links of the Coq block `(links := 74)`. -/
def b74 : String := r#"
def	0	nor	coq-AltAuto-nor
def	0	P	coq-AltAuto-P_3a_237
def	0	Q	coq-AltAuto-Q_3a_238
def	0	stroke	coq-AltAuto-stroke
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	P	#coq-AltAuto-P_3a_237
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	Q	#coq-AltAuto-Q_3a_238
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nor	@AltAuto
ref	0	P	#coq-AltAuto-P_3a_237
ref	0	Q	#coq-AltAuto-Q_3a_238
def	0	nor_not_or	coq-AltAuto-nor_not_or
def	0	P	coq-AltAuto-P_3a_241
def	0	Q	coq-AltAuto-Q_3a_242
ref	0	nor	#coq-AltAuto-nor
ref	0	P	#coq-AltAuto-P_3a_241
ref	0	Q	#coq-AltAuto-Q_3a_242
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	P	#coq-AltAuto-P_3a_241
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	Q	#coq-AltAuto-Q_3a_242
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	not	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#not
def	0	nor_comm	coq-AltAuto-nor_comm
def	0	P	coq-AltAuto-P_3a_243
def	0	Q	coq-AltAuto-Q_3a_244
ref	0	nor	#coq-AltAuto-nor
ref	0	P	#coq-AltAuto-P_3a_243
ref	0	Q	#coq-AltAuto-Q_3a_244
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	nor	#coq-AltAuto-nor
ref	0	Q	#coq-AltAuto-Q_3a_244
ref	0	P	#coq-AltAuto-P_3a_243
ref	0	stroke	#coq-AltAuto-stroke
ref	0	stroke	#coq-AltAuto-stroke
def	0	nor_not	coq-AltAuto-nor_not
def	0	P	coq-AltAuto-P_3a_245
ref	0	nor	#coq-AltAuto-nor
ref	0	P	#coq-AltAuto-P_3a_245
ref	0	P	#coq-AltAuto-P_3a_245
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	P	#coq-AltAuto-P_3a_245
ref	0	stroke	#coq-AltAuto-stroke
"#

/-- Links of the Coq block `(links := 75)`. -/
def b75 : String := r#"
def	0	nor_comm'	coq-AltAuto-nor_comm_27_
def	0	P	coq-AltAuto-P_3a_246
def	0	Q	coq-AltAuto-Q_3a_247
ref	0	nor	#coq-AltAuto-nor
ref	0	P	#coq-AltAuto-P_3a_246
ref	0	Q	#coq-AltAuto-Q_3a_247
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	nor	#coq-AltAuto-nor
ref	0	Q	#coq-AltAuto-Q_3a_247
ref	0	P	#coq-AltAuto-P_3a_246
def	0	nor_not'	coq-AltAuto-nor_not_27_
def	0	P	coq-AltAuto-P_3a_248
ref	0	nor	#coq-AltAuto-nor
ref	0	P	#coq-AltAuto-P_3a_248
ref	0	P	#coq-AltAuto-P_3a_248
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	P	#coq-AltAuto-P_3a_248
def	0	nor_not_and'	coq-AltAuto-nor_not_and_27_
def	0	P	coq-AltAuto-P_3a_249
def	0	Q	coq-AltAuto-Q_3a_250
ref	0	nor	#coq-AltAuto-nor
ref	0	P	#coq-AltAuto-P_3a_249
ref	0	Q	#coq-AltAuto-Q_3a_250
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	P	#coq-AltAuto-P_3a_249
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	Q	#coq-AltAuto-Q_3a_250
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
def	0	manual_grade_for_nor_intuition	coq-AltAuto-manual_grade_for_nor_intuition
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	#coq-Poly-11c698c8685bb8ab1cf725545c085ac4
ref	0	string	#coq-IndProp-string
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
"#

end LF.AltAuto.CoqLinks

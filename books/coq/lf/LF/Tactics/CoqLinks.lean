/-!
The identifier links of the Coq blocks of `LF.Tactics`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace LF.Tactics.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	Poly	@Poly
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	silly1	coq-Tactics-silly1
def	0	n	coq-Tactics-n_3a_1
def	0	m	coq-Tactics-m_3a_2
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-Tactics-n_3a_1
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-Tactics-m_3a_2
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-Tactics-n_3a_1
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-Tactics-m_3a_2
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	silly2	coq-Tactics-silly2
def	0	n	coq-Tactics-n_3a_3
def	0	m	coq-Tactics-m_3a_4
def	0	o	coq-Tactics-o_3a_5
def	0	p	coq-Tactics-p_3a_6
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-Tactics-n_3a_3
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-Tactics-m_3a_4
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-Tactics-n_3a_3
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-Tactics-m_3a_4
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	n	#coq-Tactics-n_3a_3
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	o	#coq-Tactics-o_3a_5
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	m	#coq-Tactics-m_3a_4
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	p	#coq-Tactics-p_3a_6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	n	#coq-Tactics-n_3a_3
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	o	#coq-Tactics-o_3a_5
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	m	#coq-Tactics-m_3a_4
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	p	#coq-Tactics-p_3a_6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	silly2a	coq-Tactics-silly2a
def	0	n	coq-Tactics-n_3a_7
def	0	m	coq-Tactics-m_3a_8
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	n	#coq-Tactics-n_3a_7
ref	0	,	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	n	#coq-Tactics-n_3a_7
ref	0	)	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	m	#coq-Tactics-m_3a_8
ref	0	,	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	m	#coq-Tactics-m_3a_8
ref	0	)	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	q	coq-Tactics-q_3a_9
def	0	r	coq-Tactics-r_3a_10
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	q	#coq-Tactics-q_3a_9
ref	0	,	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	q	#coq-Tactics-q_3a_9
ref	0	)	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	r	#coq-Tactics-r_3a_10
ref	0	,	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	r	#coq-Tactics-r_3a_10
ref	0	)	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	q	#coq-Tactics-q_3a_9
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	r	#coq-Tactics-r_3a_10
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	n	#coq-Tactics-n_3a_7
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	m	#coq-Tactics-m_3a_8
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	silly_ex	coq-Tactics-silly_ex
def	0	p	coq-Tactics-p_3a_11
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	n	coq-Tactics-n_3a_12
ref	0	even	#coq-Basics-even
ref	0	n	#coq-Tactics-n_3a_12
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	even	#coq-Basics-even
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-Tactics-n_3a_12
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Basics-false
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	n	coq-Tactics-n_3a_13
ref	0	even	#coq-Basics-even
ref	0	n	#coq-Tactics-n_3a_13
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Basics-false
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	odd	#coq-Basics-odd
ref	0	n	#coq-Tactics-n_3a_13
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	even	#coq-Basics-even
ref	0	p	#coq-Tactics-p_3a_11
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	odd	#coq-Basics-odd
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	p	#coq-Tactics-p_3a_11
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	silly3	coq-Tactics-silly3
def	0	n	coq-Tactics-n_3a_14
def	0	m	coq-Tactics-m_3a_15
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-Tactics-n_3a_14
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-Tactics-m_3a_15
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	m	#coq-Tactics-m_3a_15
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Tactics-n_3a_14
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	rev_exercise1	coq-Tactics-rev_exercise1
def	0	l	coq-Tactics-l_3a_16
def	0	l'	coq-Tactics-l_27__3a_17
ref	0	list	#coq-Poly-list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	l	#coq-Tactics-l_3a_16
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	rev	#coq-Poly-rev
ref	0	l'	#coq-Tactics-l_27__3a_17
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	l'	#coq-Tactics-l_27__3a_17
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	rev	#coq-Poly-rev
ref	0	l	#coq-Tactics-l_3a_16
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	trans_eq_example	coq-Tactics-trans_eq_example
def	0	a	coq-Tactics-a_3a_18
def	0	b	coq-Tactics-b_3a_19
def	0	c	coq-Tactics-c_3a_20
def	0	d	coq-Tactics-d_3a_21
def	0	e	coq-Tactics-e_3a_22
def	0	f	coq-Tactics-f_3a_23
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	a	#coq-Tactics-a_3a_18
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	b	#coq-Tactics-b_3a_19
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	c	#coq-Tactics-c_3a_20
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	d	#coq-Tactics-d_3a_21
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	c	#coq-Tactics-c_3a_20
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	d	#coq-Tactics-d_3a_21
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	e	#coq-Tactics-e_3a_22
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	f	#coq-Tactics-f_3a_23
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	a	#coq-Tactics-a_3a_18
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	b	#coq-Tactics-b_3a_19
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	e	#coq-Tactics-e_3a_22
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	f	#coq-Tactics-f_3a_23
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	trans_eq	coq-Tactics-trans_eq
def	0	X	coq-Tactics-X_3a_24
def	0	x	coq-Tactics-x_3a_25
def	0	y	coq-Tactics-y_3a_26
def	0	z	coq-Tactics-z_3a_27
ref	0	X	#coq-Tactics-X_3a_24
ref	0	x	#coq-Tactics-x_3a_25
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y	#coq-Tactics-y_3a_26
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	y	#coq-Tactics-y_3a_26
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	z	#coq-Tactics-z_3a_27
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x	#coq-Tactics-x_3a_25
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	z	#coq-Tactics-z_3a_27
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	trans_eq_example'	coq-Tactics-trans_eq_example_27_
def	0	a	coq-Tactics-a_3a_28
def	0	b	coq-Tactics-b_3a_29
def	0	c	coq-Tactics-c_3a_30
def	0	d	coq-Tactics-d_3a_31
def	0	e	coq-Tactics-e_3a_32
def	0	f	coq-Tactics-f_3a_33
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	a	#coq-Tactics-a_3a_28
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	b	#coq-Tactics-b_3a_29
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	c	#coq-Tactics-c_3a_30
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	d	#coq-Tactics-d_3a_31
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	c	#coq-Tactics-c_3a_30
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	d	#coq-Tactics-d_3a_31
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	e	#coq-Tactics-e_3a_32
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	f	#coq-Tactics-f_3a_33
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	a	#coq-Tactics-a_3a_28
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	b	#coq-Tactics-b_3a_29
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	e	#coq-Tactics-e_3a_32
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	f	#coq-Tactics-f_3a_33
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
ref	0	trans_eq	#coq-Tactics-trans_eq
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	trans_eq_example''	coq-Tactics-trans_eq_example_27__27_
def	0	a	coq-Tactics-a_3a_34
def	0	b	coq-Tactics-b_3a_35
def	0	c	coq-Tactics-c_3a_36
def	0	d	coq-Tactics-d_3a_37
def	0	e	coq-Tactics-e_3a_38
def	0	f	coq-Tactics-f_3a_39
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	a	#coq-Tactics-a_3a_34
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	b	#coq-Tactics-b_3a_35
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	c	#coq-Tactics-c_3a_36
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	d	#coq-Tactics-d_3a_37
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	c	#coq-Tactics-c_3a_36
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	d	#coq-Tactics-d_3a_37
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	e	#coq-Tactics-e_3a_38
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	f	#coq-Tactics-f_3a_39
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	a	#coq-Tactics-a_3a_34
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	b	#coq-Tactics-b_3a_35
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	e	#coq-Tactics-e_3a_38
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	f	#coq-Tactics-f_3a_39
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	trans_eq_exercise	coq-Tactics-trans_eq_exercise
def	0	n	coq-Tactics-n_3a_40
def	0	m	coq-Tactics-m_3a_41
def	0	o	coq-Tactics-o_3a_42
def	0	p	coq-Tactics-p_3a_43
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	m	#coq-Tactics-m_3a_41
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	minustwo	#coq-Basics-minustwo
ref	0	o	#coq-Tactics-o_3a_42
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Tactics-n_3a_40
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	p	#coq-Tactics-p_3a_43
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-Tactics-m_3a_41
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Tactics-n_3a_40
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	p	#coq-Tactics-p_3a_43
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	minustwo	#coq-Basics-minustwo
ref	0	o	#coq-Tactics-o_3a_42
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
def	0	S_injective	coq-Tactics-S_injective
def	0	n	coq-Tactics-n_3a_44
def	0	m	coq-Tactics-m_3a_45
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-Tactics-n_3a_44
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	m	#coq-Tactics-m_3a_45
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-Tactics-n_3a_44
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-Tactics-m_3a_45
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	pred	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#pred
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
def	0	S_injective'	coq-Tactics-S_injective_27_
def	0	n	coq-Tactics-n_3a_46
def	0	m	coq-Tactics-m_3a_47
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-Tactics-n_3a_46
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	m	#coq-Tactics-m_3a_47
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-Tactics-n_3a_46
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-Tactics-m_3a_47
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
def	0	injection_ex₁	coq-Tactics-injection_ex1
def	0	n	coq-Tactics-n_3a_48
def	0	m	coq-Tactics-m_3a_49
def	0	o	coq-Tactics-o_3a_50
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	n	#coq-Tactics-n_3a_48
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	m	#coq-Tactics-m_3a_49
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	o	#coq-Tactics-o_3a_50
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	o	#coq-Tactics-o_3a_50
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-Tactics-n_3a_48
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-Tactics-m_3a_49
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
def	0	injection_ex₃	coq-Tactics-injection_ex3
def	0	X	coq-Tactics-X_3a_51
def	0	x	coq-Tactics-x_3a_52
def	0	y	coq-Tactics-y_3a_53
def	0	z	coq-Tactics-z_3a_54
ref	0	X	#coq-Tactics-X_3a_51
def	0	l	coq-Tactics-l_3a_55
def	0	j	coq-Tactics-j_3a_56
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Tactics-X_3a_51
ref	0	x	#coq-Tactics-x_3a_52
ref	0	::	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
ref	0	y	#coq-Tactics-y_3a_53
ref	0	::	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
ref	0	l	#coq-Tactics-l_3a_55
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	z	#coq-Tactics-z_3a_54
ref	0	::	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
ref	0	j	#coq-Tactics-j_3a_56
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	j	#coq-Tactics-j_3a_56
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	z	#coq-Tactics-z_3a_54
ref	0	::	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
ref	0	l	#coq-Tactics-l_3a_55
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x	#coq-Tactics-x_3a_52
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y	#coq-Tactics-y_3a_53
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
def	0	discriminate_ex₁	coq-Tactics-discriminate_ex1
def	0	n	coq-Tactics-n_3a_57
def	0	m	coq-Tactics-m_3a_58
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	false	#coq-Basics-false
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-Tactics-n_3a_57
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-Tactics-m_3a_58
def	0	discriminate_ex₂	coq-Tactics-discriminate_ex2
def	0	n	coq-Tactics-n_3a_59
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-Tactics-n_3a_59
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
def	0	discriminate_ex₃	coq-Tactics-discriminate_ex3
def	0	X	coq-Tactics-X_3a_60
def	0	x	coq-Tactics-x_3a_61
def	0	y	coq-Tactics-y_3a_62
def	0	z	coq-Tactics-z_3a_63
ref	0	X	#coq-Tactics-X_3a_60
def	0	l	coq-Tactics-l_3a_64
def	0	j	coq-Tactics-j_3a_65
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Tactics-X_3a_60
ref	0	x	#coq-Tactics-x_3a_61
ref	0	::	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
ref	0	y	#coq-Tactics-y_3a_62
ref	0	::	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
ref	0	l	#coq-Tactics-l_3a_64
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x	#coq-Tactics-x_3a_61
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	z	#coq-Tactics-z_3a_63
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
def	0	eqb_0_l	coq-Tactics-eqb_0_l
def	0	n	coq-Tactics-n_3a_66
ref	0	=?	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	n	#coq-Tactics-n_3a_66
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-Tactics-n_3a_66
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
def	0	f_equal	coq-Tactics-f_equal
def	0	A	coq-Tactics-A_3a_67
def	0	B	coq-Tactics-B_3a_68
def	0	f	coq-Tactics-f_3a_69
ref	0	A	#coq-Tactics-A_3a_67
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	B	#coq-Tactics-B_3a_68
def	0	x	coq-Tactics-x_3a_70
def	0	y	coq-Tactics-y_3a_71
ref	0	A	#coq-Tactics-A_3a_67
ref	0	x	#coq-Tactics-x_3a_70
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y	#coq-Tactics-y_3a_71
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	f	#coq-Tactics-f_3a_69
ref	0	x	#coq-Tactics-x_3a_70
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	f	#coq-Tactics-f_3a_69
ref	0	y	#coq-Tactics-y_3a_71
def	0	eq_implies_succ_equal	coq-Tactics-eq_implies_succ_equal
def	0	n	coq-Tactics-n_3a_72
def	0	m	coq-Tactics-m_3a_73
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-Tactics-n_3a_72
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-Tactics-m_3a_73
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-Tactics-n_3a_72
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	m	#coq-Tactics-m_3a_73
ref	0	f_equal	#coq-Tactics-f_equal
"#

/-- Links of the Coq block `(links := 22)`. -/
def b22 : String := r#"
def	0	eq_implies_succ_equal'	coq-Tactics-eq_implies_succ_equal_27_
def	0	n	coq-Tactics-n_3a_74
def	0	m	coq-Tactics-m_3a_75
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-Tactics-n_3a_74
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-Tactics-m_3a_75
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-Tactics-n_3a_74
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	m	#coq-Tactics-m_3a_75
"#

/-- Links of the Coq block `(links := 23)`. -/
def b23 : String := r#"
def	0	S_inj	coq-Tactics-S_inj
def	0	n	coq-Tactics-n_3a_76
def	0	m	coq-Tactics-m_3a_77
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	b	coq-Tactics-b_3a_78
ref	0	bool	#coq-Basics-bool
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-Tactics-n_3a_76
ref	0	)	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	=?	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	(	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	m	#coq-Tactics-m_3a_77
ref	0	)	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	b	#coq-Tactics-b_3a_78
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Tactics-n_3a_76
ref	0	=?	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	m	#coq-Tactics-m_3a_77
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	b	#coq-Tactics-b_3a_78
"#

/-- Links of the Coq block `(links := 24)`. -/
def b24 : String := r#"
def	0	silly4	coq-Tactics-silly4
def	0	n	coq-Tactics-n_3a_79
def	0	m	coq-Tactics-m_3a_80
def	0	p	coq-Tactics-p_3a_81
def	0	q	coq-Tactics-q_3a_82
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-Tactics-n_3a_79
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-Tactics-m_3a_80
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	p	#coq-Tactics-p_3a_81
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	q	#coq-Tactics-q_3a_82
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	m	#coq-Tactics-m_3a_80
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Tactics-n_3a_79
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	q	#coq-Tactics-q_3a_82
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	p	#coq-Tactics-p_3a_81
"#

/-- Links of the Coq block `(links := 25)`. -/
def b25 : String := r#"
def	0	specialize_example	coq-Tactics-specialize_example
def	0	n	coq-Tactics-n_3a_83
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	m	coq-Tactics-m_3a_84
ref	0	m	#coq-Tactics-m_3a_84
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	n	#coq-Tactics-n_3a_83
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-Tactics-n_3a_83
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	mult_1_l	#coq-Induction-mult_1_l
"#

/-- Links of the Coq block `(links := 26)`. -/
def b26 : String := r#"
def	0	nth_error_always_none	coq-Tactics-nth_error_always_none
def	0	l	coq-Tactics-l_3a_85
ref	0	list	#coq-Poly-list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	i	coq-Tactics-i_3a_86
ref	0	nth_error	#coq-Poly-nth_error
ref	0	l	#coq-Tactics-l_3a_85
ref	0	i	#coq-Tactics-i_3a_86
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	l	#coq-Tactics-l_3a_85
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
"#

/-- Links of the Coq block `(links := 27)`. -/
def b27 : String := r#"
def	0	trans_eq_example'''	coq-Tactics-trans_eq_example_27__27__27_
def	0	a	coq-Tactics-a_3a_87
def	0	b	coq-Tactics-b_3a_88
def	0	c	coq-Tactics-c_3a_89
def	0	d	coq-Tactics-d_3a_90
def	0	e	coq-Tactics-e_3a_91
def	0	f	coq-Tactics-f_3a_92
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	a	#coq-Tactics-a_3a_87
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	b	#coq-Tactics-b_3a_88
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	c	#coq-Tactics-c_3a_89
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	d	#coq-Tactics-d_3a_90
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	c	#coq-Tactics-c_3a_89
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	d	#coq-Tactics-d_3a_90
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	e	#coq-Tactics-e_3a_91
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	f	#coq-Tactics-f_3a_92
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	a	#coq-Tactics-a_3a_87
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	b	#coq-Tactics-b_3a_88
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	e	#coq-Tactics-e_3a_91
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	f	#coq-Tactics-f_3a_92
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	trans_eq	#coq-Tactics-trans_eq
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
"#

/-- Links of the Coq block `(links := 28)`. -/
def b28 : String := r#"
def	0	double_injective_FAILED	coq-Tactics-double_injective_FAILED
def	0	n	coq-Tactics-n_3a_93
def	0	m	coq-Tactics-m_3a_94
ref	0	double	#coq-Induction-double
ref	0	n	#coq-Tactics-n_3a_93
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	double	#coq-Induction-double
ref	0	m	#coq-Tactics-m_3a_94
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-Tactics-n_3a_93
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-Tactics-m_3a_94
"#

/-- Links of the Coq block `(links := 29)`. -/
def b29 : String := r#"
def	0	double_injective	coq-Tactics-double_injective
def	0	n	coq-Tactics-n_3a_95
def	0	m	coq-Tactics-m_3a_96
ref	0	double	#coq-Induction-double
ref	0	n	#coq-Tactics-n_3a_95
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	double	#coq-Induction-double
ref	0	m	#coq-Tactics-m_3a_96
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-Tactics-n_3a_95
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-Tactics-m_3a_96
"#

/-- Links of the Coq block `(links := 30)`. -/
def b30 : String := r#"
def	0	eqb_true	coq-Tactics-eqb_true
def	0	n	coq-Tactics-n_3a_97
def	0	m	coq-Tactics-m_3a_98
ref	0	n	#coq-Tactics-n_3a_97
ref	0	=?	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	m	#coq-Tactics-m_3a_98
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-Tactics-n_3a_97
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-Tactics-m_3a_98
"#

/-- Links of the Coq block `(links := 31)`. -/
def b31 : String := r#"
def	0	manual_grade_for_informal_proof	coq-Tactics-manual_grade_for_informal_proof
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	#coq-Poly-11c698c8685bb8ab1cf725545c085ac4
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
"#

/-- Links of the Coq block `(links := 32)`. -/
def b32 : String := r#"
def	0	plus_n_n_injective	coq-Tactics-plus_n_n_injective
def	0	n	coq-Tactics-n_3a_99
def	0	m	coq-Tactics-m_3a_100
ref	0	n	#coq-Tactics-n_3a_99
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-Tactics-n_3a_99
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-Tactics-m_3a_100
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-Tactics-m_3a_100
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-Tactics-n_3a_99
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-Tactics-m_3a_100
"#

/-- Links of the Coq block `(links := 33)`. -/
def b33 : String := r#"
def	0	double_injective_take2_FAILED	coq-Tactics-double_injective_take2_FAILED
def	0	n	coq-Tactics-n_3a_101
def	0	m	coq-Tactics-m_3a_102
ref	0	double	#coq-Induction-double
ref	0	n	#coq-Tactics-n_3a_101
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	double	#coq-Induction-double
ref	0	m	#coq-Tactics-m_3a_102
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-Tactics-n_3a_101
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-Tactics-m_3a_102
"#

/-- Links of the Coq block `(links := 34)`. -/
def b34 : String := r#"
def	0	double_injective_take2	coq-Tactics-double_injective_take2
def	0	n	coq-Tactics-n_3a_103
def	0	m	coq-Tactics-m_3a_104
ref	0	double	#coq-Induction-double
ref	0	n	#coq-Tactics-n_3a_103
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	double	#coq-Induction-double
ref	0	m	#coq-Tactics-m_3a_104
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-Tactics-n_3a_103
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-Tactics-m_3a_104
"#

/-- Links of the Coq block `(links := 35)`. -/
def b35 : String := r#"
def	0	sub_add_leb	coq-Tactics-sub_add_leb
def	0	n	coq-Tactics-n_3a_105
def	0	m	coq-Tactics-m_3a_106
ref	0	n	#coq-Tactics-n_3a_105
ref	0	<=?	#coq-Basics-0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	m	#coq-Tactics-m_3a_106
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-Tactics-m_3a_106
ref	0	-	#coq-Basics-_3a__3a_nat_scope_3a_x__27_-_27__x
ref	0	n	#coq-Tactics-n_3a_105
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-Tactics-n_3a_105
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-Tactics-m_3a_106
ref	0	add_0_r	#coq-Induction-add_0_r
ref	0	plus_n_Sm	#coq-Induction-plus_n_Sm
"#

/-- Links of the Coq block `(links := 36)`. -/
def b36 : String := r#"
def	0	nth_error_after_last	coq-Tactics-nth_error_after_last
def	0	n	coq-Tactics-n_3a_107
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	X	coq-Tactics-X_3a_108
def	0	l	coq-Tactics-l_3a_109
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Tactics-X_3a_108
ref	0	length	#coq-Poly-length
ref	0	l	#coq-Tactics-l_3a_109
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Tactics-n_3a_107
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nth_error	#coq-Poly-nth_error
ref	0	l	#coq-Tactics-l_3a_109
ref	0	n	#coq-Tactics-n_3a_107
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
"#

/-- Links of the Coq block `(links := 37)`. -/
def b37 : String := r#"
def	0	square	coq-Tactics-square
def	0	n	coq-Tactics-n_3a_110
ref	0	n	#coq-Tactics-n_3a_110
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	n	#coq-Tactics-n_3a_110
"#

/-- Links of the Coq block `(links := 38)`. -/
def b38 : String := r#"
def	0	square_mult	coq-Tactics-square_mult
def	0	n	coq-Tactics-n_3a_111
def	0	m	coq-Tactics-m_3a_112
ref	0	square	#coq-Tactics-square
ref	0	n	#coq-Tactics-n_3a_111
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	m	#coq-Tactics-m_3a_112
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	square	#coq-Tactics-square
ref	0	n	#coq-Tactics-n_3a_111
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	square	#coq-Tactics-square
ref	0	m	#coq-Tactics-m_3a_112
"#

/-- Links of the Coq block `(links := 39)`. -/
def b39 : String := r#"
ref	0	square	#coq-Tactics-square
"#

/-- Links of the Coq block `(links := 40)`. -/
def b40 : String := r#"
ref	0	mult_assoc	#coq-Induction-mult_assoc
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	mul_comm	#coq-Induction-mul_comm
ref	0	mult_assoc	#coq-Induction-mult_assoc
ref	0	mult_assoc	#coq-Induction-mult_assoc
"#

/-- Links of the Coq block `(links := 41)`. -/
def b41 : String := r#"
def	0	foo	coq-Tactics-foo
def	0	x	coq-Tactics-x_3a_113
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
"#

/-- Links of the Coq block `(links := 42)`. -/
def b42 : String := r#"
def	0	silly_fact_1	coq-Tactics-silly_fact_1
def	0	m	coq-Tactics-m_3a_114
ref	0	foo	#coq-Tactics-foo
ref	0	m	#coq-Tactics-m_3a_114
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	foo	#coq-Tactics-foo
ref	0	m	#coq-Tactics-m_3a_114
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
"#

/-- Links of the Coq block `(links := 43)`. -/
def b43 : String := r#"
def	0	bar	coq-Tactics-bar
def	0	x	coq-Tactics-x_3a_115
ref	0	x	#coq-Tactics-x_3a_115
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
"#

/-- Links of the Coq block `(links := 44)`. -/
def b44 : String := r#"
def	0	silly_fact_2_FAILED	coq-Tactics-silly_fact_2_FAILED
def	0	m	coq-Tactics-m_3a_117
ref	0	bar	#coq-Tactics-bar
ref	0	m	#coq-Tactics-m_3a_117
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	bar	#coq-Tactics-bar
ref	0	m	#coq-Tactics-m_3a_117
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
"#

/-- Links of the Coq block `(links := 45)`. -/
def b45 : String := r#"
def	0	silly_fact_2	coq-Tactics-silly_fact_2
def	0	m	coq-Tactics-m_3a_118
ref	0	bar	#coq-Tactics-bar
ref	0	m	#coq-Tactics-m_3a_118
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	bar	#coq-Tactics-bar
ref	0	m	#coq-Tactics-m_3a_118
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
"#

/-- Links of the Coq block `(links := 46)`. -/
def b46 : String := r#"
def	0	silly_fact_2'	coq-Tactics-silly_fact_2_27_
def	0	m	coq-Tactics-m_3a_119
ref	0	bar	#coq-Tactics-bar
ref	0	m	#coq-Tactics-m_3a_119
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	bar	#coq-Tactics-bar
ref	0	m	#coq-Tactics-m_3a_119
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	bar	#coq-Tactics-bar
"#

/-- Links of the Coq block `(links := 47)`. -/
def b47 : String := r#"
def	0	sillyfun	coq-Tactics-sillyfun
def	0	n	coq-Tactics-n_3a_120
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	bool	#coq-Basics-bool
ref	0	n	#coq-Tactics-n_3a_120
ref	0	=?	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	false	#coq-Basics-false
ref	0	n	#coq-Tactics-n_3a_120
ref	0	=?	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	false	#coq-Basics-false
ref	0	false	#coq-Basics-false
def	0	sillyfun_false	coq-Tactics-sillyfun_false
def	0	n	coq-Tactics-n_3a_121
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	sillyfun	#coq-Tactics-sillyfun
ref	0	n	#coq-Tactics-n_3a_121
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Basics-false
ref	0	sillyfun	#coq-Tactics-sillyfun
ref	0	=?	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	=?	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
"#

/-- Links of the Coq block `(links := 48)`. -/
def b48 : String := r#"
def	0	split	coq-Tactics-split
def	0	X	coq-Tactics-X_3a_122
def	0	Y	coq-Tactics-Y_3a_123
def	0	l	coq-Tactics-l_3a_124
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Tactics-X_3a_122
ref	0	×	#coq-Poly-11c698c8685bb8ab1cf725545c085ac4
ref	0	Y	#coq-Tactics-Y_3a_123
ref	0	(	#coq-Poly-11c698c8685bb8ab1cf725545c085ac4
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Tactics-X_3a_122
ref	0	)	#coq-Poly-11c698c8685bb8ab1cf725545c085ac4
ref	0	×	#coq-Poly-11c698c8685bb8ab1cf725545c085ac4
ref	0	(	#coq-Poly-11c698c8685bb8ab1cf725545c085ac4
ref	0	list	#coq-Poly-list
ref	0	Y	#coq-Tactics-Y_3a_123
ref	0	)	#coq-Poly-11c698c8685bb8ab1cf725545c085ac4
ref	0	l	#coq-Tactics-l_3a_124
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	(	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	,	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	)	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	(	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	,	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	)	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	::	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
ref	0	split	@Tactics
ref	0	(	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	,	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	)	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	(	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	::	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
ref	0	,	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	::	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
ref	0	)	#coq-Poly-62264328926d76449e4f268ee9289ca9
"#

/-- Links of the Coq block `(links := 49)`. -/
def b49 : String := r#"
def	0	combine_split	coq-Tactics-combine_split
def	0	X	coq-Tactics-X_3a_127
def	0	Y	coq-Tactics-Y_3a_128
def	0	l	coq-Tactics-l_3a_129
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Tactics-X_3a_127
ref	0	×	#coq-Poly-11c698c8685bb8ab1cf725545c085ac4
ref	0	Y	#coq-Tactics-Y_3a_128
def	0	l₁	coq-Tactics-l1_3a_130
def	0	l₂	coq-Tactics-l2_3a_131
ref	0	split	#coq-Tactics-split
ref	0	l	#coq-Tactics-l_3a_129
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	l₁	#coq-Tactics-l1_3a_130
ref	0	,	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	l₂	#coq-Tactics-l2_3a_131
ref	0	)	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	combine	#coq-Poly-combine
ref	0	l₁	#coq-Tactics-l1_3a_130
ref	0	l₂	#coq-Tactics-l2_3a_131
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	l	#coq-Tactics-l_3a_129
"#

/-- Links of the Coq block `(links := 50)`. -/
def b50 : String := r#"
def	0	sillyfun1	coq-Tactics-sillyfun1
def	0	n	coq-Tactics-n_3a_132
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	bool	#coq-Basics-bool
ref	0	n	#coq-Tactics-n_3a_132
ref	0	=?	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	true	#coq-Basics-true
ref	0	n	#coq-Tactics-n_3a_132
ref	0	=?	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	true	#coq-Basics-true
ref	0	false	#coq-Basics-false
"#

/-- Links of the Coq block `(links := 51)`. -/
def b51 : String := r#"
def	0	sillyfun1_odd_FAILED	coq-Tactics-sillyfun1_odd_FAILED
def	0	n	coq-Tactics-n_3a_133
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	sillyfun1	#coq-Tactics-sillyfun1
ref	0	n	#coq-Tactics-n_3a_133
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	odd	#coq-Basics-odd
ref	0	n	#coq-Tactics-n_3a_133
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
ref	0	sillyfun1	#coq-Tactics-sillyfun1
ref	0	=?	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
"#

/-- Links of the Coq block `(links := 52)`. -/
def b52 : String := r#"
def	0	sillyfun1_odd	coq-Tactics-sillyfun1_odd
def	0	n	coq-Tactics-n_3a_134
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	sillyfun1	#coq-Tactics-sillyfun1
ref	0	n	#coq-Tactics-n_3a_134
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	odd	#coq-Basics-odd
ref	0	n	#coq-Tactics-n_3a_134
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
ref	0	sillyfun1	#coq-Tactics-sillyfun1
ref	0	=?	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
"#

/-- Links of the Coq block `(links := 53)`. -/
def b53 : String := r#"
ref	0	eqb_true	#coq-Tactics-eqb_true
"#

/-- Links of the Coq block `(links := 54)`. -/
def b54 : String := r#"
ref	0	=?	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	eqb_true	#coq-Tactics-eqb_true
"#

/-- Links of the Coq block `(links := 55)`. -/
def b55 : String := r#"
def	0	bool_fn_applied_thrice	coq-Tactics-bool_fn_applied_thrice
def	0	f	coq-Tactics-f_3a_135
ref	0	bool	#coq-Basics-bool
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	bool	#coq-Basics-bool
def	0	b	coq-Tactics-b_3a_136
ref	0	bool	#coq-Basics-bool
ref	0	f	#coq-Tactics-f_3a_135
ref	0	f	#coq-Tactics-f_3a_135
ref	0	f	#coq-Tactics-f_3a_135
ref	0	b	#coq-Tactics-b_3a_136
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	f	#coq-Tactics-f_3a_135
ref	0	b	#coq-Tactics-b_3a_136
"#

/-- Links of the Coq block `(links := 56)`. -/
def b56 : String := r#"
def	0	eqb_sym	coq-Tactics-eqb_sym
def	0	n	coq-Tactics-n_3a_137
def	0	m	coq-Tactics-m_3a_138
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Tactics-n_3a_137
ref	0	=?	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	m	#coq-Tactics-m_3a_138
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-Tactics-m_3a_138
ref	0	=?	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	n	#coq-Tactics-n_3a_137
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 57)`. -/
def b57 : String := r#"
def	0	eqb_trans	coq-Tactics-eqb_trans
def	0	n	coq-Tactics-n_3a_139
def	0	m	coq-Tactics-m_3a_140
def	0	p	coq-Tactics-p_3a_141
ref	0	n	#coq-Tactics-n_3a_139
ref	0	=?	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	m	#coq-Tactics-m_3a_140
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	m	#coq-Tactics-m_3a_140
ref	0	=?	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	p	#coq-Tactics-p_3a_141
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-Tactics-n_3a_139
ref	0	=?	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	p	#coq-Tactics-p_3a_141
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
"#

/-- Links of the Coq block `(links := 58)`. -/
def b58 : String := r#"
def	0	split_combine_statement	coq-Tactics-split_combine_statement
def	0	split_combine	coq-Tactics-split_combine
ref	0	split_combine_statement	#coq-Tactics-split_combine_statement
def	0	manual_grade_for_split_combine	coq-Tactics-manual_grade_for_split_combine
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	#coq-Poly-11c698c8685bb8ab1cf725545c085ac4
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
"#

/-- Links of the Coq block `(links := 59)`. -/
def b59 : String := r#"
def	0	filter_exercise	coq-Tactics-filter_exercise
def	0	X	coq-Tactics-X_3a_142
def	0	test	coq-Tactics-test_3a_143
ref	0	X	#coq-Tactics-X_3a_142
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	bool	#coq-Basics-bool
def	0	x	coq-Tactics-x_3a_144
ref	0	X	#coq-Tactics-X_3a_142
def	0	l	coq-Tactics-l_3a_145
def	0	lf	coq-Tactics-lf_3a_146
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Tactics-X_3a_142
ref	0	filter	#coq-Poly-filter
ref	0	test	#coq-Tactics-test_3a_143
ref	0	l	#coq-Tactics-l_3a_145
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	x	#coq-Tactics-x_3a_144
ref	0	::	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
ref	0	lf	#coq-Tactics-lf_3a_146
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	test	#coq-Tactics-test_3a_143
ref	0	x	#coq-Tactics-x_3a_144
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
"#

/-- Links of the Coq block `(links := 60)`. -/
def b60 : String := r#"
def	0	forallb	coq-Tactics-forallb
def	0	X	coq-Tactics-X_3a_147
def	0	test	coq-Tactics-test_3a_148
ref	0	X	#coq-Tactics-X_3a_147
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	bool	#coq-Basics-bool
def	0	l	coq-Tactics-l_3a_149
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Tactics-X_3a_147
ref	0	bool	#coq-Basics-bool
def	0	test_forallb_1	coq-Tactics-test_forallb_1
ref	0	forallb	#coq-Tactics-forallb
ref	0	odd	#coq-Basics-odd
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
def	0	test_forallb_2	coq-Tactics-test_forallb_2
ref	0	forallb	#coq-Tactics-forallb
ref	0	negb	#coq-Basics-negb
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	false	#coq-Basics-false
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	false	#coq-Basics-false
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
def	0	test_forallb_3	coq-Tactics-test_forallb_3
ref	0	forallb	#coq-Tactics-forallb
ref	0	even	#coq-Basics-even
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Basics-false
def	0	test_forallb_4	coq-Tactics-test_forallb_4
ref	0	forallb	#coq-Tactics-forallb
ref	0	eqb	#coq-Basics-eqb
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
def	0	existsb	coq-Tactics-existsb
def	0	X	coq-Tactics-X_3a_151
def	0	test	coq-Tactics-test_3a_152
ref	0	X	#coq-Tactics-X_3a_151
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	bool	#coq-Basics-bool
def	0	l	coq-Tactics-l_3a_153
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Tactics-X_3a_151
ref	0	bool	#coq-Basics-bool
def	0	test_existsb_1	coq-Tactics-test_existsb_1
ref	0	existsb	#coq-Tactics-existsb
ref	0	eqb	#coq-Basics-eqb
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Basics-false
def	0	test_existsb_2	coq-Tactics-test_existsb_2
ref	0	existsb	#coq-Tactics-existsb
ref	0	andb	#coq-Basics-andb
ref	0	true	#coq-Basics-true
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	true	#coq-Basics-true
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	true	#coq-Basics-true
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	false	#coq-Basics-false
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
def	0	test_existsb_3	coq-Tactics-test_existsb_3
ref	0	existsb	#coq-Tactics-existsb
ref	0	odd	#coq-Basics-odd
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
def	0	test_existsb_4	coq-Tactics-test_existsb_4
ref	0	existsb	#coq-Tactics-existsb
ref	0	even	#coq-Basics-even
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Basics-false
def	0	existsb'	coq-Tactics-existsb_27_
def	0	X	coq-Tactics-X_3a_155
def	0	test	coq-Tactics-test_3a_156
ref	0	X	#coq-Tactics-X_3a_155
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	bool	#coq-Basics-bool
def	0	l	coq-Tactics-l_3a_157
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Tactics-X_3a_155
ref	0	bool	#coq-Basics-bool
def	0	existsb_existsb'	coq-Tactics-existsb_existsb_27_
def	0	X	coq-Tactics-X_3a_158
def	0	test	coq-Tactics-test_3a_159
ref	0	X	#coq-Tactics-X_3a_158
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	bool	#coq-Basics-bool
def	0	l	coq-Tactics-l_3a_160
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Tactics-X_3a_158
ref	0	existsb	#coq-Tactics-existsb
ref	0	test	#coq-Tactics-test_3a_159
ref	0	l	#coq-Tactics-l_3a_160
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	existsb'	#coq-Tactics-existsb_27_
ref	0	test	#coq-Tactics-test_3a_159
ref	0	l	#coq-Tactics-l_3a_160
"#

end LF.Tactics.CoqLinks

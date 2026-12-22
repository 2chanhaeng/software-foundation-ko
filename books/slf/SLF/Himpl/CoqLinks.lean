/-!
The identifier links of the Coq blocks of `SLF.Himpl`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace SLF.Himpl.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	LibSepReference	@LibSepReference
ref	0	Hprop	@Hprop
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	himpl	coq-Himpl-himpl
def	0	H₁	coq-Himpl-H1_3a_1
def	0	H₂	coq-Himpl-H2_3a_2
ref	0	hprop	#coq-Hprop-hprop
def	0	h	coq-Himpl-h_3a_3
ref	0	heap	#coq-Hprop-heap
ref	0	H₁	#coq-Himpl-H1_3a_1
ref	0	h	#coq-Himpl-h_3a_3
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H₂	#coq-Himpl-H2_3a_2
ref	0	h	#coq-Himpl-h_3a_3
def	0	"	coq-Himpl-7cf9375cc810cd6cb65186f6ede01686
ref	0	himpl	#coq-Himpl-himpl
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	himpl_refl	coq-Himpl-himpl_refl
def	0	H	coq-Himpl-H_3a_4
ref	0	H	#coq-Himpl-H_3a_4
ref	0	==>	#coq-Himpl-7cf9375cc810cd6cb65186f6ede01686
ref	0	H	#coq-Himpl-H_3a_4
def	0	himpl_trans	coq-Himpl-himpl_trans
def	0	H₂	coq-Himpl-H2_3a_5
def	0	H₁	coq-Himpl-H1_3a_6
def	0	H₃	coq-Himpl-H3_3a_7
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H₁	#coq-Himpl-H1_3a_6
ref	0	==>	#coq-Himpl-7cf9375cc810cd6cb65186f6ede01686
ref	0	H₂	#coq-Himpl-H2_3a_5
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H₂	#coq-Himpl-H2_3a_5
ref	0	==>	#coq-Himpl-7cf9375cc810cd6cb65186f6ede01686
ref	0	H₃	#coq-Himpl-H3_3a_7
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H₁	#coq-Himpl-H1_3a_6
ref	0	==>	#coq-Himpl-7cf9375cc810cd6cb65186f6ede01686
ref	0	H₃	#coq-Himpl-H3_3a_7
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	himpl_antisym	coq-Himpl-himpl_antisym
def	0	H₁	coq-Himpl-H1_3a_8
def	0	H₂	coq-Himpl-H2_3a_9
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H₁	#coq-Himpl-H1_3a_8
ref	0	==>	#coq-Himpl-7cf9375cc810cd6cb65186f6ede01686
ref	0	H₂	#coq-Himpl-H2_3a_9
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H₂	#coq-Himpl-H2_3a_9
ref	0	==>	#coq-Himpl-7cf9375cc810cd6cb65186f6ede01686
ref	0	H₁	#coq-Himpl-H1_3a_8
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H₁	#coq-Himpl-H1_3a_8
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	H₂	#coq-Himpl-H2_3a_9
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	qimpl	coq-Himpl-qimpl
def	0	Q₁	coq-Himpl-Q1_3a_10
def	0	Q₂	coq-Himpl-Q2_3a_11
ref	0	val	#coq-LibSepReference-val
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-Hprop-hprop
def	0	v	coq-Himpl-v_3a_12
ref	0	val	#coq-LibSepReference-val
ref	0	Q₁	#coq-Himpl-Q1_3a_10
ref	0	v	#coq-Himpl-v_3a_12
ref	0	==>	#coq-Himpl-7cf9375cc810cd6cb65186f6ede01686
ref	0	Q₂	#coq-Himpl-Q2_3a_11
ref	0	v	#coq-Himpl-v_3a_12
def	0	"	coq-Himpl-28f43c6c1c00c11599fc86b7e27012f9
ref	0	qimpl	#coq-Himpl-qimpl
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	qimpl_refl	coq-Himpl-qimpl_refl
def	0	Q	coq-Himpl-Q_3a_13
ref	0	Q	#coq-Himpl-Q_3a_13
ref	0	===>	#coq-Himpl-28f43c6c1c00c11599fc86b7e27012f9
ref	0	Q	#coq-Himpl-Q_3a_13
ref	0	himpl_refl	#coq-Himpl-himpl_refl
def	0	qimpl_trans	coq-Himpl-qimpl_trans
def	0	Q₂	coq-Himpl-Q2_3a_14
def	0	Q₁	coq-Himpl-Q1_3a_15
def	0	Q₃	coq-Himpl-Q3_3a_16
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q₁	#coq-Himpl-Q1_3a_15
ref	0	===>	#coq-Himpl-28f43c6c1c00c11599fc86b7e27012f9
ref	0	Q₂	#coq-Himpl-Q2_3a_14
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q₂	#coq-Himpl-Q2_3a_14
ref	0	===>	#coq-Himpl-28f43c6c1c00c11599fc86b7e27012f9
ref	0	Q₃	#coq-Himpl-Q3_3a_16
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q₁	#coq-Himpl-Q1_3a_15
ref	0	===>	#coq-Himpl-28f43c6c1c00c11599fc86b7e27012f9
ref	0	Q₃	#coq-Himpl-Q3_3a_16
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	himpl_trans	#coq-Himpl-himpl_trans
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	qimpl_antisym	coq-Himpl-qimpl_antisym
def	0	Q₁	coq-Himpl-Q1_3a_17
def	0	Q₂	coq-Himpl-Q2_3a_18
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q₁	#coq-Himpl-Q1_3a_17
ref	0	===>	#coq-Himpl-28f43c6c1c00c11599fc86b7e27012f9
ref	0	Q₂	#coq-Himpl-Q2_3a_18
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q₂	#coq-Himpl-Q2_3a_18
ref	0	===>	#coq-Himpl-28f43c6c1c00c11599fc86b7e27012f9
ref	0	Q₁	#coq-Himpl-Q1_3a_17
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q₁	#coq-Himpl-Q1_3a_17
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Q₂	#coq-Himpl-Q2_3a_18
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	himpl_frame_l	coq-Himpl-himpl_frame_l
def	0	H₂	coq-Himpl-H2_3a_19
def	0	H₁	coq-Himpl-H1_3a_20
def	0	H₁'	coq-Himpl-H1_27__3a_21
ref	0	H₁	#coq-Himpl-H1_3a_20
ref	0	==>	#coq-Himpl-7cf9375cc810cd6cb65186f6ede01686
ref	0	H₁'	#coq-Himpl-H1_27__3a_21
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	#coq-Himpl-7cf9375cc810cd6cb65186f6ede01686
ref	0	H₁	#coq-Himpl-H1_3a_20
ref	0	\*	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	H₂	#coq-Himpl-H2_3a_19
ref	0	)	#coq-Himpl-7cf9375cc810cd6cb65186f6ede01686
ref	0	==>	#coq-Himpl-7cf9375cc810cd6cb65186f6ede01686
ref	0	(	#coq-Himpl-7cf9375cc810cd6cb65186f6ede01686
ref	0	H₁'	#coq-Himpl-H1_27__3a_21
ref	0	\*	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	H₂	#coq-Himpl-H2_3a_19
ref	0	)	#coq-Himpl-7cf9375cc810cd6cb65186f6ede01686
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	himpl_hstar_hpure_r	coq-Himpl-himpl_hstar_hpure_r
def	0	P	coq-Himpl-P_3a_24
def	0	H	coq-Himpl-H_3a_25
def	0	H'	coq-Himpl-H_27__3a_26
ref	0	P	#coq-Himpl-P_3a_24
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-Himpl-H_3a_25
ref	0	==>	#coq-Himpl-7cf9375cc810cd6cb65186f6ede01686
ref	0	H'	#coq-Himpl-H_27__3a_26
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-Himpl-H_3a_25
ref	0	==>	#coq-Himpl-7cf9375cc810cd6cb65186f6ede01686
ref	0	(	#coq-Himpl-7cf9375cc810cd6cb65186f6ede01686
ref	0	\[	#coq-Hprop-53316c5a9a53e765aefbae8243c4b1dc
ref	0	P	#coq-Himpl-P_3a_24
ref	0	]	#coq-Hprop-53316c5a9a53e765aefbae8243c4b1dc
ref	0	\*	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	H'	#coq-Himpl-H_27__3a_26
ref	0	)	#coq-Himpl-7cf9375cc810cd6cb65186f6ede01686
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	himpl_hstar_hpure_l	coq-Himpl-himpl_hstar_hpure_l
def	0	P	coq-Himpl-P_3a_27
def	0	H	coq-Himpl-H_3a_28
def	0	H'	coq-Himpl-H_27__3a_29
ref	0	hprop	#coq-Hprop-hprop
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Himpl-P_3a_27
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-Himpl-H_3a_28
ref	0	==>	#coq-Himpl-7cf9375cc810cd6cb65186f6ede01686
ref	0	H'	#coq-Himpl-H_27__3a_29
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	#coq-Himpl-7cf9375cc810cd6cb65186f6ede01686
ref	0	\[	#coq-Hprop-53316c5a9a53e765aefbae8243c4b1dc
ref	0	P	#coq-Himpl-P_3a_27
ref	0	]	#coq-Hprop-53316c5a9a53e765aefbae8243c4b1dc
ref	0	\*	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	H	#coq-Himpl-H_3a_28
ref	0	)	#coq-Himpl-7cf9375cc810cd6cb65186f6ede01686
ref	0	==>	#coq-Himpl-7cf9375cc810cd6cb65186f6ede01686
ref	0	H'	#coq-Himpl-H_27__3a_29
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
def	0	himpl_hexists_r	coq-Himpl-himpl_hexists_r
def	0	A	coq-Himpl-A_3a_30
def	0	x	coq-Himpl-x_3a_31
ref	0	A	#coq-Himpl-A_3a_30
def	0	H	coq-Himpl-H_3a_32
def	0	J	coq-Himpl-J_3a_33
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-Himpl-H_3a_32
ref	0	==>	#coq-Himpl-7cf9375cc810cd6cb65186f6ede01686
ref	0	J	#coq-Himpl-J_3a_33
ref	0	x	#coq-Himpl-x_3a_31
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-Himpl-H_3a_32
ref	0	==>	#coq-Himpl-7cf9375cc810cd6cb65186f6ede01686
ref	0	(	#coq-Himpl-7cf9375cc810cd6cb65186f6ede01686
ref	0	\	#coq-Hprop-427157b8047cdf158af6c4e7232eb7ce
ref	0	∃	#coq-Hprop-427157b8047cdf158af6c4e7232eb7ce
def	0	x	coq-Himpl-x_3a_34
ref	0	,	#coq-Hprop-427157b8047cdf158af6c4e7232eb7ce
ref	0	J	#coq-Himpl-J_3a_33
ref	0	x	#coq-Himpl-x_3a_34
ref	0	)	#coq-Himpl-7cf9375cc810cd6cb65186f6ede01686
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	himpl_hexists_l	coq-Himpl-himpl_hexists_l
def	0	A	coq-Himpl-A_3a_35
def	0	H	coq-Himpl-H_3a_36
ref	0	hprop	#coq-Hprop-hprop
def	0	J	coq-Himpl-J_3a_37
ref	0	A	#coq-Himpl-A_3a_35
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-Hprop-hprop
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	x	coq-Himpl-x_3a_38
ref	0	J	#coq-Himpl-J_3a_37
ref	0	x	#coq-Himpl-x_3a_38
ref	0	==>	#coq-Himpl-7cf9375cc810cd6cb65186f6ede01686
ref	0	H	#coq-Himpl-H_3a_36
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	#coq-Himpl-7cf9375cc810cd6cb65186f6ede01686
ref	0	\	#coq-Hprop-427157b8047cdf158af6c4e7232eb7ce
ref	0	∃	#coq-Hprop-427157b8047cdf158af6c4e7232eb7ce
def	0	x	coq-Himpl-x_3a_39
ref	0	,	#coq-Hprop-427157b8047cdf158af6c4e7232eb7ce
ref	0	J	#coq-Himpl-J_3a_37
ref	0	x	#coq-Himpl-x_3a_39
ref	0	)	#coq-Himpl-7cf9375cc810cd6cb65186f6ede01686
ref	0	==>	#coq-Himpl-7cf9375cc810cd6cb65186f6ede01686
ref	0	H	#coq-Himpl-H_3a_36
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	hstar_hsingle_same_loc	coq-Himpl-hstar_hsingle_same_loc
def	0	p	coq-Himpl-p_3a_40
ref	0	loc	#coq-LibSepReference-loc
def	0	v₁	coq-Himpl-v1_3a_41
def	0	v₂	coq-Himpl-v2_3a_42
ref	0	val	#coq-LibSepReference-val
ref	0	(	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	p	#coq-Himpl-p_3a_40
ref	0	~~>	#coq-Hprop-7322bfa5d36ce5cf12f68db819774432
ref	0	v₁	#coq-Himpl-v1_3a_41
ref	0	)	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	\*	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	(	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	p	#coq-Himpl-p_3a_40
ref	0	~~>	#coq-Hprop-7322bfa5d36ce5cf12f68db819774432
ref	0	v₂	#coq-Himpl-v2_3a_42
ref	0	)	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	==>	#coq-Himpl-7cf9375cc810cd6cb65186f6ede01686
ref	0	\[	#coq-Hprop-53316c5a9a53e765aefbae8243c4b1dc
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
ref	0	]	#coq-Hprop-53316c5a9a53e765aefbae8243c4b1dc
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
ref	0	hsingle	#coq-Hprop-hsingle
ref	0	Fmap.disjoint_single_single_same_inv	@LibSepReference
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
def	0	hexists_named_eq	coq-Himpl-hexists_named_eq
def	0	H	coq-Himpl-H_3a_43
ref	0	H	#coq-Himpl-H_3a_43
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	\	#coq-Hprop-427157b8047cdf158af6c4e7232eb7ce
ref	0	∃	#coq-Hprop-427157b8047cdf158af6c4e7232eb7ce
def	0	h	coq-Himpl-h_3a_44
ref	0	,	#coq-Hprop-427157b8047cdf158af6c4e7232eb7ce
ref	0	\[	#coq-Hprop-53316c5a9a53e765aefbae8243c4b1dc
ref	0	H	#coq-Himpl-H_3a_43
ref	0	h	#coq-Himpl-h_3a_44
ref	0	]	#coq-Hprop-53316c5a9a53e765aefbae8243c4b1dc
ref	0	\*	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	(	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	h	#coq-Himpl-h_3a_44
ref	0	)	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
def	0	XsimplTactic	coq-Himpl-XsimplTactic
ref	0	LibSepReference	@LibSepReference
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
def	0	xsimpl_demo_lhs_hpure	coq-Himpl-XsimplTactic_2e_xsimpl_demo_lhs_hpure
def	0	H₁	coq-Himpl-H1_3a_45
def	0	H₂	coq-Himpl-H2_3a_46
def	0	H₃	coq-Himpl-H3_3a_47
def	0	H₄	coq-Himpl-H4_3a_48
def	0	n	coq-Himpl-n_3a_49
ref	0	H₁	#coq-Himpl-H1_3a_45
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₂	#coq-Himpl-H2_3a_46
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	n	#coq-Himpl-n_3a_49
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₃	#coq-Himpl-H3_3a_47
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₄	#coq-Himpl-H4_3a_48
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
def	0	H₁	coq-Himpl-H1_3a_50
def	0	H₂	coq-Himpl-H2_3a_51
def	0	H₃	coq-Himpl-H3_3a_52
def	0	H₄	coq-Himpl-H4_3a_53
ref	0	H₁	#coq-Himpl-H1_3a_50
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₂	#coq-Himpl-H2_3a_51
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₃	#coq-Himpl-H3_3a_52
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₄	#coq-Himpl-H4_3a_53
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
def	0	xsimpl_demo_lhs_hexists	coq-Himpl-XsimplTactic_2e_xsimpl_demo_lhs_hexists
def	0	H₁	coq-Himpl-H1_3a_54
def	0	H₂	coq-Himpl-H2_3a_55
def	0	H₃	coq-Himpl-H3_3a_56
def	0	H₄	coq-Himpl-H4_3a_57
def	0	p	coq-Himpl-p_3a_58
ref	0	loc	#coq-LibSepReference-loc
ref	0	H₁	#coq-Himpl-H1_3a_54
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	(	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	n	coq-Himpl-n_3a_59
ref	0	),	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-Himpl-p_3a_58
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Himpl-n_3a_59
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₂	#coq-Himpl-H2_3a_55
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₃	#coq-Himpl-H3_3a_56
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₄	#coq-Himpl-H4_3a_57
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
def	0	xsimpl_demo_lhs_several	coq-Himpl-XsimplTactic_2e_xsimpl_demo_lhs_several
def	0	H₁	coq-Himpl-H1_3a_60
def	0	H₂	coq-Himpl-H2_3a_61
def	0	H₃	coq-Himpl-H3_3a_62
def	0	H₄	coq-Himpl-H4_3a_63
def	0	p	coq-Himpl-p_3a_64
def	0	q	coq-Himpl-q_3a_65
ref	0	loc	#coq-LibSepReference-loc
ref	0	H₁	#coq-Himpl-H1_3a_60
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	(	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	n	coq-Himpl-n_3a_66
ref	0	),	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-Himpl-p_3a_64
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Himpl-n_3a_66
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	n	#coq-Himpl-n_3a_66
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₂	#coq-Himpl-H2_3a_61
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	p	#coq-Himpl-p_3a_64
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	q	#coq-Himpl-q_3a_65
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₃	#coq-Himpl-H3_3a_62
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₄	#coq-Himpl-H4_3a_63
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
def	0	xsimpl_demo_cancel_one	coq-Himpl-XsimplTactic_2e_xsimpl_demo_cancel_one
def	0	H₁	coq-Himpl-H1_3a_67
def	0	H₂	coq-Himpl-H2_3a_68
def	0	H₃	coq-Himpl-H3_3a_69
def	0	H₄	coq-Himpl-H4_3a_70
def	0	H₅	coq-Himpl-H5_3a_71
def	0	H₆	coq-Himpl-H6_3a_72
def	0	H₇	coq-Himpl-H7_3a_73
ref	0	H₁	#coq-Himpl-H1_3a_67
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₂	#coq-Himpl-H2_3a_68
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₃	#coq-Himpl-H3_3a_69
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₄	#coq-Himpl-H4_3a_70
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₅	#coq-Himpl-H5_3a_71
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₆	#coq-Himpl-H6_3a_72
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₂	#coq-Himpl-H2_3a_68
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₇	#coq-Himpl-H7_3a_73
"#

/-- Links of the Coq block `(links := 22)`. -/
def b22 : String := r#"
def	0	xsimpl_demo_cancel_many	coq-Himpl-XsimplTactic_2e_xsimpl_demo_cancel_many
def	0	H₁	coq-Himpl-H1_3a_74
def	0	H₂	coq-Himpl-H2_3a_75
def	0	H₃	coq-Himpl-H3_3a_76
def	0	H₄	coq-Himpl-H4_3a_77
def	0	H₅	coq-Himpl-H5_3a_78
ref	0	H₁	#coq-Himpl-H1_3a_74
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₂	#coq-Himpl-H2_3a_75
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₃	#coq-Himpl-H3_3a_76
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₄	#coq-Himpl-H4_3a_77
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₄	#coq-Himpl-H4_3a_77
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₃	#coq-Himpl-H3_3a_76
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₅	#coq-Himpl-H5_3a_78
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₂	#coq-Himpl-H2_3a_75
"#

/-- Links of the Coq block `(links := 23)`. -/
def b23 : String := r#"
def	0	xsimpl_demo_cancel_all	coq-Himpl-XsimplTactic_2e_xsimpl_demo_cancel_all
def	0	H₁	coq-Himpl-H1_3a_79
def	0	H₂	coq-Himpl-H2_3a_80
def	0	H₃	coq-Himpl-H3_3a_81
def	0	H₄	coq-Himpl-H4_3a_82
ref	0	H₁	#coq-Himpl-H1_3a_79
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₂	#coq-Himpl-H2_3a_80
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₃	#coq-Himpl-H3_3a_81
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₄	#coq-Himpl-H4_3a_82
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₄	#coq-Himpl-H4_3a_82
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₃	#coq-Himpl-H3_3a_81
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₁	#coq-Himpl-H1_3a_79
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₂	#coq-Himpl-H2_3a_80
"#

/-- Links of the Coq block `(links := 24)`. -/
def b24 : String := r#"
def	0	xsimpl_demo_rhs_hpure	coq-Himpl-XsimplTactic_2e_xsimpl_demo_rhs_hpure
def	0	H₁	coq-Himpl-H1_3a_83
def	0	H₂	coq-Himpl-H2_3a_84
def	0	H₃	coq-Himpl-H3_3a_85
def	0	n	coq-Himpl-n_3a_86
ref	0	H₁	#coq-Himpl-H1_3a_83
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₂	#coq-Himpl-H2_3a_84
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	n	#coq-Himpl-n_3a_86
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₃	#coq-Himpl-H3_3a_85
"#

/-- Links of the Coq block `(links := 25)`. -/
def b25 : String := r#"
def	0	xsimpl_demo_rhs_hexists	coq-Himpl-XsimplTactic_2e_xsimpl_demo_rhs_hexists
def	0	H₁	coq-Himpl-H1_3a_87
def	0	H₂	coq-Himpl-H2_3a_88
def	0	H₃	coq-Himpl-H3_3a_89
def	0	H₄	coq-Himpl-H4_3a_90
def	0	p	coq-Himpl-p_3a_91
ref	0	loc	#coq-LibSepReference-loc
ref	0	H₁	#coq-Himpl-H1_3a_87
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₂	#coq-Himpl-H2_3a_88
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	(	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	n	coq-Himpl-n_3a_92
ref	0	),	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-Himpl-p_3a_91
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Himpl-n_3a_92
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₃	#coq-Himpl-H3_3a_89
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₄	#coq-Himpl-H4_3a_90
"#

/-- Links of the Coq block `(links := 26)`. -/
def b26 : String := r#"
def	0	xsimpl_demo_rhs_hexists_unify	coq-Himpl-XsimplTactic_2e_xsimpl_demo_rhs_hexists_unify
def	0	H₁	coq-Himpl-H1_3a_93
def	0	H₂	coq-Himpl-H2_3a_94
def	0	H₃	coq-Himpl-H3_3a_95
def	0	H₄	coq-Himpl-H4_3a_96
def	0	p	coq-Himpl-p_3a_97
ref	0	loc	#coq-LibSepReference-loc
ref	0	H₁	#coq-Himpl-H1_3a_93
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-Himpl-p_3a_97
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₂	#coq-Himpl-H2_3a_94
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	(	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	n	coq-Himpl-n_3a_98
ref	0	),	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-Himpl-p_3a_97
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Himpl-n_3a_98
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₃	#coq-Himpl-H3_3a_95
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₄	#coq-Himpl-H4_3a_96
"#

/-- Links of the Coq block `(links := 27)`. -/
def b27 : String := r#"
def	0	xsimpl_demo_rhs_hexists_unify_view	coq-Himpl-XsimplTactic_2e_xsimpl_demo_rhs_hexists_unify_view
def	0	H₁	coq-Himpl-H1_3a_99
def	0	H₂	coq-Himpl-H2_3a_100
def	0	H₄	coq-Himpl-H4_3a_101
def	0	p	coq-Himpl-p_3a_102
ref	0	loc	#coq-LibSepReference-loc
ref	0	H₁	#coq-Himpl-H1_3a_99
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-Himpl-p_3a_102
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₂	#coq-Himpl-H2_3a_100
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	(	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	n	coq-Himpl-n_3a_103
ref	0	),	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-Himpl-p_3a_102
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Himpl-n_3a_103
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	n	#coq-Himpl-n_3a_103
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₄	#coq-Himpl-H4_3a_101
"#

/-- Links of the Coq block `(links := 28)`. -/
def b28 : String := r#"
def	0	xsimpl_demo_rhs_exists_solved_1	coq-Himpl-XsimplTactic_2e_xsimpl_demo_rhs_exists_solved_1
def	0	p	coq-Himpl-p_3a_104
ref	0	loc	#coq-LibSepReference-loc
ref	0	p	#coq-Himpl-p_3a_104
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	(	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	n	coq-Himpl-n_3a_105
ref	0	),	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	p	#coq-Himpl-p_3a_104
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Himpl-n_3a_105
def	0	xsimpl_demo_rhs_exists_solved_2	coq-Himpl-XsimplTactic_2e_xsimpl_demo_rhs_exists_solved_2
def	0	p	coq-Himpl-p_3a_106
def	0	q	coq-Himpl-q_3a_107
ref	0	loc	#coq-LibSepReference-loc
ref	0	p	#coq-Himpl-p_3a_106
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	q	#coq-Himpl-q_3a_107
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	(	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	n	coq-Himpl-n_3a_108
ref	0	),	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	p	#coq-Himpl-p_3a_106
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Himpl-n_3a_108
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	q	#coq-Himpl-q_3a_107
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Himpl-n_3a_108
"#

/-- Links of the Coq block `(links := 29)`. -/
def b29 : String := r#"
def	0	xsimpl_demo_rhs_hints	coq-Himpl-XsimplTactic_2e_xsimpl_demo_rhs_hints
def	0	H₁	coq-Himpl-H1_3a_109
def	0	p	coq-Himpl-p_3a_110
def	0	q	coq-Himpl-q_3a_111
ref	0	loc	#coq-LibSepReference-loc
ref	0	H₁	#coq-Himpl-H1_3a_109
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	(	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	n	coq-Himpl-n_3a_112
def	0	m	coq-Himpl-m_3a_113
ref	0	),	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	(	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	p	#coq-Himpl-p_3a_110
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Himpl-n_3a_112
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	q	#coq-Himpl-q_3a_111
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	m	#coq-Himpl-m_3a_113
ref	0	)	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
"#

/-- Links of the Coq block `(links := 30)`. -/
def b30 : String := r#"
def	0	xsimpl_demo_rhs_hints_evar	coq-Himpl-XsimplTactic_2e_xsimpl_demo_rhs_hints_evar
def	0	H₁	coq-Himpl-H1_3a_114
def	0	p	coq-Himpl-p_3a_115
def	0	q	coq-Himpl-q_3a_116
ref	0	loc	#coq-LibSepReference-loc
ref	0	H₁	#coq-Himpl-H1_3a_114
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	(	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	n	coq-Himpl-n_3a_117
def	0	m	coq-Himpl-m_3a_118
ref	0	),	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	(	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	p	#coq-Himpl-p_3a_115
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Himpl-n_3a_117
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	q	#coq-Himpl-q_3a_116
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	m	#coq-Himpl-m_3a_118
ref	0	)	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
"#

/-- Links of the Coq block `(links := 31)`. -/
def b31 : String := r#"
def	0	qimpl_example_1	coq-Himpl-XsimplTactic_2e_qimpl_example_1
def	0	Q₁	coq-Himpl-Q1_3a_119
def	0	Q₂	coq-Himpl-Q2_3a_120
ref	0	val	#coq-LibSepReference-val
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
def	0	H₂	coq-Himpl-H2_3a_121
def	0	H₃	coq-Himpl-H3_3a_122
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	Q₁	#coq-Himpl-Q1_3a_119
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	H₂	#coq-Himpl-H2_3a_121
ref	0	===>	#coq-LibSepReference-9351a4f098e275023c32e0091e608189
ref	0	Q₂	#coq-Himpl-Q2_3a_120
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	H₂	#coq-Himpl-H2_3a_121
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	H₃	#coq-Himpl-H3_3a_122
"#

/-- Links of the Coq block `(links := 32)`. -/
def b32 : String := r#"
def	0	xpull_example_1	coq-Himpl-XsimplTactic_2e_xpull_example_1
def	0	p	coq-Himpl-p_3a_123
ref	0	loc	#coq-LibSepReference-loc
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	(	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	n	coq-Himpl-n_3a_124
ref	0	),	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	p	#coq-Himpl-p_3a_123
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Himpl-n_3a_124
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	(	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	m	coq-Himpl-m_3a_125
ref	0	),	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	p	#coq-Himpl-p_3a_123
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	(	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	m	#coq-Himpl-m_3a_125
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	)	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
def	0	xpull_example_2	coq-Himpl-XsimplTactic_2e_xpull_example_2
def	0	H	coq-Himpl-H_3a_126
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H	#coq-Himpl-H_3a_126
"#

/-- Links of the Coq block `(links := 33)`. -/
def b33 : String := r#"
def	0	xpull_example_3	coq-Himpl-XsimplTactic_2e_xpull_example_3
def	0	p	coq-Himpl-p_3a_127
ref	0	loc	#coq-LibSepReference-loc
ref	0	(	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	(	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	n	coq-Himpl-n_3a_128
ref	0	),	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	p	#coq-Himpl-p_3a_127
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Himpl-n_3a_128
ref	0	)	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	(	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	(	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	m	coq-Himpl-m_3a_129
ref	0	),	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	p	#coq-Himpl-p_3a_127
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	(	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	m	#coq-Himpl-m_3a_129
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	)	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	)	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
"#

/-- Links of the Coq block `(links := 34)`. -/
def b34 : String := r#"
ref	0	-	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
"#

/-- Links of the Coq block `(links := 35)`. -/
def b35 : String := r#"
def	0	xchange_demo_base	coq-Himpl-XsimplTactic_2e_xchange_demo_base
def	0	H₁	coq-Himpl-H1_3a_130
def	0	H₂	coq-Himpl-H2_3a_131
def	0	H₂'	coq-Himpl-H2_27__3a_132
def	0	H₃	coq-Himpl-H3_3a_133
def	0	H₄	coq-Himpl-H4_3a_134
ref	0	H₂	#coq-Himpl-H2_3a_131
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₂'	#coq-Himpl-H2_27__3a_132
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H₁	#coq-Himpl-H1_3a_130
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₂	#coq-Himpl-H2_3a_131
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₃	#coq-Himpl-H3_3a_133
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₄	#coq-Himpl-H4_3a_134
"#

/-- Links of the Coq block `(links := 36)`. -/
def b36 : String := r#"
def	0	xchange_demo_eq	coq-Himpl-XsimplTactic_2e_xchange_demo_eq
def	0	H₁	coq-Himpl-H1_3a_135
def	0	H₂	coq-Himpl-H2_3a_136
def	0	H₃	coq-Himpl-H3_3a_137
def	0	H₄	coq-Himpl-H4_3a_138
def	0	H₅	coq-Himpl-H5_3a_139
ref	0	H₁	#coq-Himpl-H1_3a_135
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₃	#coq-Himpl-H3_3a_137
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	H₅	#coq-Himpl-H5_3a_139
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H₁	#coq-Himpl-H1_3a_135
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₂	#coq-Himpl-H2_3a_136
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₃	#coq-Himpl-H3_3a_137
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₄	#coq-Himpl-H4_3a_138
"#

/-- Links of the Coq block `(links := 37)`. -/
def b37 : String := r#"
def	0	xchange_demo_inst	coq-Himpl-XsimplTactic_2e_xchange_demo_inst
def	0	H₁	coq-Himpl-H1_3a_140
def	0	J	coq-Himpl-J_3a_141
def	0	J'	coq-Himpl-J_27__3a_142
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
def	0	H₃	coq-Himpl-H3_3a_143
def	0	H₄	coq-Himpl-H4_3a_144
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	n	coq-Himpl-n_3a_145
ref	0	J	#coq-Himpl-J_3a_141
ref	0	n	#coq-Himpl-n_3a_145
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	J'	#coq-Himpl-J_27__3a_142
ref	0	n	#coq-Himpl-n_3a_145
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H₁	#coq-Himpl-H1_3a_140
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	J	#coq-Himpl-J_3a_141
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₃	#coq-Himpl-H3_3a_143
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₄	#coq-Himpl-H4_3a_144
"#

/-- Links of the Coq block `(links := 38)`. -/
def b38 : String := r#"
def	0	EntailmentQuiz	coq-Himpl-XsimplTactic_2e_EntailmentQuiz
ref	0	loc	#coq-LibSepReference-loc
def	0	case_study_1	coq-Himpl-XsimplTactic_2e_EntailmentQuiz_2e_case_study_1
def	0	p	coq-Himpl-p_3a_146
def	0	q	coq-Himpl-q_3a_147
ref	0	p	#coq-Himpl-p_3a_146
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	q	#coq-Himpl-q_3a_147
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	q	#coq-Himpl-q_3a_147
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-Himpl-p_3a_146
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
def	0	case_study_2	coq-Himpl-XsimplTactic_2e_EntailmentQuiz_2e_case_study_2
def	0	p	coq-Himpl-p_3a_150
def	0	q	coq-Himpl-q_3a_151
ref	0	p	#coq-Himpl-p_3a_150
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	q	#coq-Himpl-q_3a_151
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-Himpl-p_3a_150
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
def	0	case_study_3	coq-Himpl-XsimplTactic_2e_EntailmentQuiz_2e_case_study_3
def	0	p	coq-Himpl-p_3a_154
def	0	q	coq-Himpl-q_3a_155
ref	0	q	#coq-Himpl-q_3a_155
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-Himpl-p_3a_154
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	p	#coq-Himpl-p_3a_154
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
def	0	case_study_4	coq-Himpl-XsimplTactic_2e_EntailmentQuiz_2e_case_study_4
def	0	p	coq-Himpl-p_3a_158
def	0	q	coq-Himpl-q_3a_159
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-Himpl-p_3a_158
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	p	#coq-Himpl-p_3a_158
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	q	#coq-Himpl-q_3a_159
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
def	0	case_study_5	coq-Himpl-XsimplTactic_2e_EntailmentQuiz_2e_case_study_5
def	0	p	coq-Himpl-p_3a_162
def	0	q	coq-Himpl-q_3a_163
ref	0	p	#coq-Himpl-p_3a_162
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	q	#coq-Himpl-q_3a_163
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
def	0	case_study_6	coq-Himpl-XsimplTactic_2e_EntailmentQuiz_2e_case_study_6
def	0	p	coq-Himpl-p_3a_166
ref	0	p	#coq-Himpl-p_3a_166
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-Himpl-p_3a_166
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
def	0	case_study_7	coq-Himpl-XsimplTactic_2e_EntailmentQuiz_2e_case_study_7
def	0	p	coq-Himpl-p_3a_169
ref	0	p	#coq-Himpl-p_3a_169
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-Himpl-p_3a_169
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
def	0	case_study_8	coq-Himpl-XsimplTactic_2e_EntailmentQuiz_2e_case_study_8
def	0	p	coq-Himpl-p_3a_172
ref	0	p	#coq-Himpl-p_3a_172
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	n	coq-Himpl-n_3a_173
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	p	#coq-Himpl-p_3a_172
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Himpl-n_3a_173
def	0	case_study_9	coq-Himpl-XsimplTactic_2e_EntailmentQuiz_2e_case_study_9
def	0	p	coq-Himpl-p_3a_176
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	n	coq-Himpl-n_3a_177
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	p	#coq-Himpl-p_3a_176
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Himpl-n_3a_177
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	p	#coq-Himpl-p_3a_176
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
def	0	case_study_10	coq-Himpl-XsimplTactic_2e_EntailmentQuiz_2e_case_study_10
def	0	p	coq-Himpl-p_3a_180
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	n	coq-Himpl-n_3a_181
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	p	#coq-Himpl-p_3a_180
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Himpl-n_3a_181
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	n	#coq-Himpl-n_3a_181
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	n	coq-Himpl-n_3a_182
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	n	#coq-Himpl-n_3a_182
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-Himpl-p_3a_180
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	(	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Himpl-n_3a_182
ref	0	-	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	)	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
def	0	case_study_11	coq-Himpl-XsimplTactic_2e_EntailmentQuiz_2e_case_study_11
def	0	p	coq-Himpl-p_3a_185
def	0	q	coq-Himpl-q_3a_186
ref	0	p	#coq-Himpl-p_3a_185
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	q	#coq-Himpl-q_3a_186
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	n	coq-Himpl-n_3a_187
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	p	#coq-Himpl-p_3a_185
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Himpl-n_3a_187
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	q	#coq-Himpl-q_3a_186
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Himpl-n_3a_187
def	0	case_study_12	coq-Himpl-XsimplTactic_2e_EntailmentQuiz_2e_case_study_12
def	0	p	coq-Himpl-p_3a_190
def	0	n	coq-Himpl-n_3a_191
ref	0	p	#coq-Himpl-p_3a_190
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Himpl-n_3a_191
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	n	#coq-Himpl-n_3a_191
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	n	#coq-Himpl-n_3a_191
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	p	#coq-Himpl-p_3a_190
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Himpl-n_3a_191
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-Himpl-p_3a_190
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Himpl-n_3a_191
ref	0	EntailmentQuiz	#coq-Himpl-XsimplTactic_2e_EntailmentQuiz
def	0	EntailmentQuizAnswers	coq-Himpl-XsimplTactic_2e_EntailmentQuizAnswers
"#

/-- Links of the Coq block `(links := 39)`. -/
def b39 : String := r#"
ref	0	loc	#coq-LibSepReference-loc
def	0	case_study_1	coq-Himpl-XsimplTactic_2e_EntailmentQuizAnswers_2e_case_study_1
def	0	p	coq-Himpl-p_3a_194
def	0	q	coq-Himpl-q_3a_195
ref	0	p	#coq-Himpl-p_3a_194
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	q	#coq-Himpl-q_3a_195
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	q	#coq-Himpl-q_3a_195
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-Himpl-p_3a_194
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
def	0	case_study_4	coq-Himpl-XsimplTactic_2e_EntailmentQuizAnswers_2e_case_study_4
def	0	p	coq-Himpl-p_3a_196
def	0	q	coq-Himpl-q_3a_197
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-Himpl-p_3a_196
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	p	#coq-Himpl-p_3a_196
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	q	#coq-Himpl-q_3a_197
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
def	0	case_study_6	coq-Himpl-XsimplTactic_2e_EntailmentQuizAnswers_2e_case_study_6
def	0	p	coq-Himpl-p_3a_198
ref	0	p	#coq-Himpl-p_3a_198
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-Himpl-p_3a_198
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	hstar_hsingle_same_loc	#coq-LibSepReference-SepSimplArgs_2e_hstar_hsingle_same_loc
def	0	case_study_7	coq-Himpl-XsimplTactic_2e_EntailmentQuizAnswers_2e_case_study_7
def	0	p	coq-Himpl-p_3a_199
ref	0	p	#coq-Himpl-p_3a_199
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-Himpl-p_3a_199
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	hstar_hsingle_same_loc	#coq-LibSepReference-SepSimplArgs_2e_hstar_hsingle_same_loc
def	0	case_study_8	coq-Himpl-XsimplTactic_2e_EntailmentQuizAnswers_2e_case_study_8
def	0	p	coq-Himpl-p_3a_200
ref	0	p	#coq-Himpl-p_3a_200
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	n	coq-Himpl-n_3a_201
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	p	#coq-Himpl-p_3a_200
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Himpl-n_3a_201
def	0	case_study_10	coq-Himpl-XsimplTactic_2e_EntailmentQuizAnswers_2e_case_study_10
def	0	p	coq-Himpl-p_3a_202
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	n	coq-Himpl-n_3a_203
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	p	#coq-Himpl-p_3a_202
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Himpl-n_3a_203
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	n	#coq-Himpl-n_3a_203
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	n	coq-Himpl-n_3a_204
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	n	#coq-Himpl-n_3a_204
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-Himpl-p_3a_202
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	(	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Himpl-n_3a_204
ref	0	-	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	)	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
def	0	case_study_11	coq-Himpl-XsimplTactic_2e_EntailmentQuizAnswers_2e_case_study_11
def	0	p	coq-Himpl-p_3a_205
def	0	q	coq-Himpl-q_3a_206
ref	0	p	#coq-Himpl-p_3a_205
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	q	#coq-Himpl-q_3a_206
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	n	coq-Himpl-n_3a_207
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	p	#coq-Himpl-p_3a_205
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Himpl-n_3a_207
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	q	#coq-Himpl-q_3a_206
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Himpl-n_3a_207
def	0	case_study_12	coq-Himpl-XsimplTactic_2e_EntailmentQuizAnswers_2e_case_study_12
def	0	p	coq-Himpl-p_3a_208
def	0	n	coq-Himpl-n_3a_209
ref	0	p	#coq-Himpl-p_3a_208
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Himpl-n_3a_209
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	n	#coq-Himpl-n_3a_209
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	n	#coq-Himpl-n_3a_209
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	p	#coq-Himpl-p_3a_208
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Himpl-n_3a_209
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-Himpl-p_3a_208
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Himpl-n_3a_209
ref	0	EntailmentQuizAnswers	#coq-Himpl-XsimplTactic_2e_EntailmentQuizAnswers
"#

/-- Links of the Coq block `(links := 40)`. -/
def b40 : String := r#"
def	0	EntailmentProofs	coq-Himpl-XsimplTactic_2e_EntailmentProofs
ref	0	loc	#coq-LibSepReference-loc
"#

/-- Links of the Coq block `(links := 41)`. -/
def b41 : String := r#"
def	0	himpl_example_1	coq-Himpl-XsimplTactic_2e_EntailmentProofs_2e_himpl_example_1
def	0	p₁	coq-Himpl-p1_3a_210
def	0	p₂	coq-Himpl-p2_3a_211
def	0	p₃	coq-Himpl-p3_3a_212
def	0	p₄	coq-Himpl-p4_3a_213
ref	0	p₁	#coq-Himpl-p1_3a_210
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p₂	#coq-Himpl-p2_3a_211
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p₃	#coq-Himpl-p3_3a_212
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p₄	#coq-Himpl-p4_3a_213
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	p₄	#coq-Himpl-p4_3a_213
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p₃	#coq-Himpl-p3_3a_212
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p₂	#coq-Himpl-p2_3a_211
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p₁	#coq-Himpl-p1_3a_210
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
"#

/-- Links of the Coq block `(links := 42)`. -/
def b42 : String := r#"
def	0	himpl_example_2	coq-Himpl-XsimplTactic_2e_EntailmentProofs_2e_himpl_example_2
def	0	p₁	coq-Himpl-p1_3a_214
def	0	p₂	coq-Himpl-p2_3a_215
def	0	p₃	coq-Himpl-p3_3a_216
def	0	n	coq-Himpl-n_3a_217
ref	0	p₁	#coq-Himpl-p1_3a_214
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	n	#coq-Himpl-n_3a_217
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p₂	#coq-Himpl-p2_3a_215
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	n	#coq-Himpl-n_3a_217
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	p₃	#coq-Himpl-p3_3a_216
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
"#

/-- Links of the Coq block `(links := 43)`. -/
def b43 : String := r#"
def	0	himpl_example_3	coq-Himpl-XsimplTactic_2e_EntailmentProofs_2e_himpl_example_3
def	0	p	coq-Himpl-p_3a_218
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	n	coq-Himpl-n_3a_219
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	p	#coq-Himpl-p_3a_218
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Himpl-n_3a_219
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	n	#coq-Himpl-n_3a_219
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	n	coq-Himpl-n_3a_220
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	n	#coq-Himpl-n_3a_220
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-Himpl-p_3a_218
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	(	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Himpl-n_3a_220
ref	0	-	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	)	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
"#

/-- Links of the Coq block `(links := 44)`. -/
def b44 : String := r#"
ref	0	EntailmentProofs	#coq-Himpl-XsimplTactic_2e_EntailmentProofs
"#

/-- Links of the Coq block `(links := 45)`. -/
def b45 : String := r#"
def	0	xchange_lemma	coq-Himpl-XsimplTactic_2e_xchange_lemma
def	0	H₁	coq-Himpl-H1_3a_221
def	0	H₁'	coq-Himpl-H1_27__3a_222
def	0	H	coq-Himpl-H_3a_223
def	0	H'	coq-Himpl-H_27__3a_224
def	0	H₂	coq-Himpl-H2_3a_225
ref	0	H₁	#coq-Himpl-H1_3a_221
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₁'	#coq-Himpl-H1_27__3a_222
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-Himpl-H_3a_223
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₁	#coq-Himpl-H1_3a_221
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₂	#coq-Himpl-H2_3a_225
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H₁'	#coq-Himpl-H1_27__3a_222
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₂	#coq-Himpl-H2_3a_225
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H'	#coq-Himpl-H_27__3a_224
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-Himpl-H_3a_223
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H'	#coq-Himpl-H_27__3a_224
"#

/-- Links of the Coq block `(links := 46)`. -/
def b46 : String := r#"
ref	0	XsimplTactic	#coq-Himpl-XsimplTactic
"#

/-- Links of the Coq block `(links := 47)`. -/
def b47 : String := r#"
def	0	EntailmentRulesProofs	coq-Himpl-EntailmentRulesProofs
"#

/-- Links of the Coq block `(links := 48)`. -/
def b48 : String := r#"
def	0	himpl_frame_l	coq-Himpl-EntailmentRulesProofs_2e_himpl_frame_l
def	0	H₂	coq-Himpl-H2_3a_226
def	0	H₁	coq-Himpl-H1_3a_227
def	0	H₁'	coq-Himpl-H1_27__3a_228
ref	0	H₁	#coq-Himpl-H1_3a_227
ref	0	==>	#coq-Himpl-7cf9375cc810cd6cb65186f6ede01686
ref	0	H₁'	#coq-Himpl-H1_27__3a_228
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	#coq-Himpl-7cf9375cc810cd6cb65186f6ede01686
ref	0	H₁	#coq-Himpl-H1_3a_227
ref	0	\*	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	H₂	#coq-Himpl-H2_3a_226
ref	0	)	#coq-Himpl-7cf9375cc810cd6cb65186f6ede01686
ref	0	==>	#coq-Himpl-7cf9375cc810cd6cb65186f6ede01686
ref	0	(	#coq-Himpl-7cf9375cc810cd6cb65186f6ede01686
ref	0	H₁'	#coq-Himpl-H1_27__3a_228
ref	0	\*	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	H₂	#coq-Himpl-H2_3a_226
ref	0	)	#coq-Himpl-7cf9375cc810cd6cb65186f6ede01686
"#

/-- Links of the Coq block `(links := 49)`. -/
def b49 : String := r#"
def	0	himpl_frame_r	coq-Himpl-EntailmentRulesProofs_2e_himpl_frame_r
def	0	H₁	coq-Himpl-H1_3a_229
def	0	H₂	coq-Himpl-H2_3a_230
def	0	H₂'	coq-Himpl-H2_27__3a_231
ref	0	H₂	#coq-Himpl-H2_3a_230
ref	0	==>	#coq-Himpl-7cf9375cc810cd6cb65186f6ede01686
ref	0	H₂'	#coq-Himpl-H2_27__3a_231
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	#coq-Himpl-7cf9375cc810cd6cb65186f6ede01686
ref	0	H₁	#coq-Himpl-H1_3a_229
ref	0	\*	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	H₂	#coq-Himpl-H2_3a_230
ref	0	)	#coq-Himpl-7cf9375cc810cd6cb65186f6ede01686
ref	0	==>	#coq-Himpl-7cf9375cc810cd6cb65186f6ede01686
ref	0	(	#coq-Himpl-7cf9375cc810cd6cb65186f6ede01686
ref	0	H₁	#coq-Himpl-H1_3a_229
ref	0	\*	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	H₂'	#coq-Himpl-H2_27__3a_231
ref	0	)	#coq-Himpl-7cf9375cc810cd6cb65186f6ede01686
"#

/-- Links of the Coq block `(links := 50)`. -/
def b50 : String := r#"
def	0	himpl_frame_lr	coq-Himpl-EntailmentRulesProofs_2e_himpl_frame_lr
def	0	H₁	coq-Himpl-H1_3a_232
def	0	H₁'	coq-Himpl-H1_27__3a_233
def	0	H₂	coq-Himpl-H2_3a_234
def	0	H₂'	coq-Himpl-H2_27__3a_235
ref	0	H₁	#coq-Himpl-H1_3a_232
ref	0	==>	#coq-Himpl-7cf9375cc810cd6cb65186f6ede01686
ref	0	H₁'	#coq-Himpl-H1_27__3a_233
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H₂	#coq-Himpl-H2_3a_234
ref	0	==>	#coq-Himpl-7cf9375cc810cd6cb65186f6ede01686
ref	0	H₂'	#coq-Himpl-H2_27__3a_235
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	#coq-Himpl-7cf9375cc810cd6cb65186f6ede01686
ref	0	H₁	#coq-Himpl-H1_3a_232
ref	0	\*	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	H₂	#coq-Himpl-H2_3a_234
ref	0	)	#coq-Himpl-7cf9375cc810cd6cb65186f6ede01686
ref	0	==>	#coq-Himpl-7cf9375cc810cd6cb65186f6ede01686
ref	0	(	#coq-Himpl-7cf9375cc810cd6cb65186f6ede01686
ref	0	H₁'	#coq-Himpl-H1_27__3a_233
ref	0	\*	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	H₂'	#coq-Himpl-H2_27__3a_235
ref	0	)	#coq-Himpl-7cf9375cc810cd6cb65186f6ede01686
"#

/-- Links of the Coq block `(links := 51)`. -/
def b51 : String := r#"
ref	0	EntailmentRulesProofs	#coq-Himpl-EntailmentRulesProofs
"#

end SLF.Himpl.CoqLinks

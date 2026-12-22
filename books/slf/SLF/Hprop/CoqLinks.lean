/-!
The identifier links of the Coq blocks of `SLF.Hprop`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace SLF.Hprop.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	LibSepReference	@LibSepReference
ref	0	ProgramSyntax	#coq-LibSepReference-ProgramSyntax
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	heap	coq-Hprop-heap
ref	0	fmap	#coq-LibSepFmap-fmap
ref	0	loc	#coq-LibSepReference-loc
ref	0	val	#coq-LibSepReference-val
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	"	coq-Hprop-11dbc5cc324072f557c3f348a31ba1a0
ref	0	Fmap.union	@LibSepReference
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	hprop	coq-Hprop-hprop
ref	0	heap	#coq-Hprop-heap
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
ref	0	hprop	#coq-Hprop-hprop
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	hempty	coq-Hprop-hempty
ref	0	hprop	#coq-Hprop-hprop
def	0	h	coq-Hprop-h_3a_1
ref	0	heap	#coq-Hprop-heap
ref	0	h	#coq-Hprop-h_3a_1
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Fmap.empty	@LibSepReference
def	0	"	coq-Hprop-cb6b4bc70cb30142f9711e4deb4cb93a
ref	0	hempty	#coq-Hprop-hempty
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	hpure	coq-Hprop-hpure
def	0	P	coq-Hprop-P_3a_2
ref	0	hprop	#coq-Hprop-hprop
def	0	h	coq-Hprop-h_3a_3
ref	0	heap	#coq-Hprop-heap
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	h	#coq-Hprop-h_3a_3
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Fmap.empty	@LibSepReference
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	P	#coq-Hprop-P_3a_2
def	0	"	coq-Hprop-53316c5a9a53e765aefbae8243c4b1dc
ref	0	hpure	#coq-Hprop-hpure
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	hsingle	coq-Hprop-hsingle
def	0	p	coq-Hprop-p_3a_4
ref	0	loc	#coq-LibSepReference-loc
def	0	v	coq-Hprop-v_3a_5
ref	0	val	#coq-LibSepReference-val
ref	0	hprop	#coq-Hprop-hprop
def	0	h	coq-Hprop-h_3a_6
ref	0	heap	#coq-Hprop-heap
ref	0	h	#coq-Hprop-h_3a_6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Fmap.single	@LibSepReference
ref	0	p	#coq-Hprop-p_3a_4
ref	0	v	#coq-Hprop-v_3a_5
def	0	"	coq-Hprop-7322bfa5d36ce5cf12f68db819774432
ref	0	hsingle	#coq-Hprop-hsingle
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	hstar	coq-Hprop-hstar
def	0	H₁	coq-Hprop-H1_3a_7
def	0	H₂	coq-Hprop-H2_3a_8
ref	0	hprop	#coq-Hprop-hprop
ref	0	hprop	#coq-Hprop-hprop
def	0	h	coq-Hprop-h_3a_9
ref	0	heap	#coq-Hprop-heap
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	h₁	coq-Hprop-h1_3a_10
def	0	h₂	coq-Hprop-h2_3a_11
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	H₁	#coq-Hprop-H1_3a_7
ref	0	h₁	#coq-Hprop-h1_3a_10
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	H₂	#coq-Hprop-H2_3a_8
ref	0	h₂	#coq-Hprop-h2_3a_11
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	Fmap.disjoint	@LibSepReference
ref	0	h₁	#coq-Hprop-h1_3a_10
ref	0	h₂	#coq-Hprop-h2_3a_11
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	h	#coq-Hprop-h_3a_9
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	h₁	#coq-Hprop-h1_3a_10
ref	0	\	#coq-Hprop-11dbc5cc324072f557c3f348a31ba1a0
ref	0	u	#coq-Hprop-11dbc5cc324072f557c3f348a31ba1a0
ref	0	h₂	#coq-Hprop-h2_3a_11
def	0	"	coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	hstar	#coq-Hprop-hstar
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	hexists	coq-Hprop-hexists
def	0	A	coq-Hprop-A_3a_12
def	0	J	coq-Hprop-J_3a_13
ref	0	A	#coq-Hprop-A_3a_12
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-Hprop-hprop
ref	0	hprop	#coq-Hprop-hprop
def	0	h	coq-Hprop-h_3a_14
ref	0	heap	#coq-Hprop-heap
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	x	coq-Hprop-x_3a_15
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	J	#coq-Hprop-J_3a_13
ref	0	x	#coq-Hprop-x_3a_15
ref	0	h	#coq-Hprop-h_3a_14
def	0	"	coq-Hprop-427157b8047cdf158af6c4e7232eb7ce
ref	0	hexists	#coq-Hprop-hexists
def	0	x₁	coq-Hprop-x1_3a_16
ref	0	hexists	#coq-Hprop-hexists
def	0	xn	coq-Hprop-xn_3a_17
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
def	0	hstar_assoc_statement	coq-Hprop-hstar_assoc_statement
def	0	H₁	coq-Hprop-H1_3a_18
def	0	H₂	coq-Hprop-H2_3a_19
def	0	H₃	coq-Hprop-H3_3a_20
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	H₁	#coq-Hprop-H1_3a_18
ref	0	\*	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	H₂	#coq-Hprop-H2_3a_19
ref	0	)	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	\*	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	H₃	#coq-Hprop-H3_3a_20
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	H₁	#coq-Hprop-H1_3a_18
ref	0	\*	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	(	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	H₂	#coq-Hprop-H2_3a_19
ref	0	\*	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	H₃	#coq-Hprop-H3_3a_20
ref	0	)	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	predicate_extensionality	coq-Hprop-predicate_extensionality
def	0	A	coq-Hprop-A_3a_23
def	0	P	coq-Hprop-P_3a_24
def	0	Q	coq-Hprop-Q_3a_25
ref	0	A	#coq-Hprop-A_3a_23
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	x	coq-Hprop-x_3a_26
ref	0	P	#coq-Hprop-P_3a_24
ref	0	x	#coq-Hprop-x_3a_26
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	Q	#coq-Hprop-Q_3a_25
ref	0	x	#coq-Hprop-x_3a_26
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Hprop-P_3a_24
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Q	#coq-Hprop-Q_3a_25
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	hprop_eq	coq-Hprop-hprop_eq
def	0	H₁	coq-Hprop-H1_3a_29
def	0	H₂	coq-Hprop-H2_3a_30
ref	0	hprop	#coq-Hprop-hprop
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	h	coq-Hprop-h_3a_31
ref	0	heap	#coq-Hprop-heap
ref	0	H₁	#coq-Hprop-H1_3a_29
ref	0	h	#coq-Hprop-h_3a_31
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	H₂	#coq-Hprop-H2_3a_30
ref	0	h	#coq-Hprop-h_3a_31
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H₁	#coq-Hprop-H1_3a_29
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	H₂	#coq-Hprop-H2_3a_30
ref	0	predicate_extensionality	#coq-Hprop-predicate_extensionality
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
def	0	hstar_assoc	coq-Hprop-hstar_assoc
def	0	H₁	coq-Hprop-H1_3a_32
def	0	H₂	coq-Hprop-H2_3a_33
def	0	H₃	coq-Hprop-H3_3a_34
ref	0	(	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	H₁	#coq-Hprop-H1_3a_32
ref	0	\*	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	H₂	#coq-Hprop-H2_3a_33
ref	0	)	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	\*	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	H₃	#coq-Hprop-H3_3a_34
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	H₁	#coq-Hprop-H1_3a_32
ref	0	\*	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	(	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	H₂	#coq-Hprop-H2_3a_33
ref	0	\*	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	H₃	#coq-Hprop-H3_3a_34
ref	0	)	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
def	0	hstar_comm	coq-Hprop-hstar_comm
def	0	H₁	coq-Hprop-H1_3a_37
def	0	H₂	coq-Hprop-H2_3a_38
ref	0	H₁	#coq-Hprop-H1_3a_37
ref	0	\*	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	H₂	#coq-Hprop-H2_3a_38
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	H₂	#coq-Hprop-H2_3a_38
ref	0	\*	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	H₁	#coq-Hprop-H1_3a_37
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
def	0	hstar_hempty_l	coq-Hprop-hstar_hempty_l
def	0	H	coq-Hprop-H_3a_41
ref	0	\[]	#coq-Hprop-cb6b4bc70cb30142f9711e4deb4cb93a
ref	0	\*	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	H	#coq-Hprop-H_3a_41
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	H	#coq-Hprop-H_3a_41
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
def	0	hstar_hexists	coq-Hprop-hstar_hexists
def	0	A	coq-Hprop-A_3a_44
def	0	J	coq-Hprop-J_3a_45
ref	0	A	#coq-Hprop-A_3a_44
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-Hprop-hprop
def	0	H	coq-Hprop-H_3a_46
ref	0	(	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	\	#coq-Hprop-427157b8047cdf158af6c4e7232eb7ce
ref	0	∃	#coq-Hprop-427157b8047cdf158af6c4e7232eb7ce
def	0	x	coq-Hprop-x_3a_47
ref	0	,	#coq-Hprop-427157b8047cdf158af6c4e7232eb7ce
ref	0	J	#coq-Hprop-J_3a_45
ref	0	x	#coq-Hprop-x_3a_47
ref	0	)	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	\*	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	H	#coq-Hprop-H_3a_46
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	\	#coq-Hprop-427157b8047cdf158af6c4e7232eb7ce
ref	0	∃	#coq-Hprop-427157b8047cdf158af6c4e7232eb7ce
def	0	x	coq-Hprop-x_3a_48
ref	0	,	#coq-Hprop-427157b8047cdf158af6c4e7232eb7ce
ref	0	(	#coq-Hprop-427157b8047cdf158af6c4e7232eb7ce
ref	0	J	#coq-Hprop-J_3a_45
ref	0	x	#coq-Hprop-x_3a_48
ref	0	\*	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	H	#coq-Hprop-H_3a_46
ref	0	)	#coq-Hprop-427157b8047cdf158af6c4e7232eb7ce
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
def	0	hstar_hpure_l	coq-Hprop-hstar_hpure_l
def	0	P	coq-Hprop-P_3a_51
def	0	H	coq-Hprop-H_3a_52
def	0	h	coq-Hprop-h_3a_53
ref	0	(	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	\[	#coq-Hprop-53316c5a9a53e765aefbae8243c4b1dc
ref	0	P	#coq-Hprop-P_3a_51
ref	0	]	#coq-Hprop-53316c5a9a53e765aefbae8243c4b1dc
ref	0	\*	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	H	#coq-Hprop-H_3a_52
ref	0	)	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	h	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	P	#coq-Hprop-P_3a_51
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	H	#coq-Hprop-H_3a_52
ref	0	h	#coq-Hprop-h_3a_53
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
ref	0	val	#coq-LibSepReference-val
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-Hprop-hprop
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
def	0	"	coq-Hprop-9c07dc3fe866f600abcbb5cdf7c0a7fa
def	0	x	coq-Hprop-x_3a_56
ref	0	hstar	#coq-Hprop-hstar
ref	0	x	#coq-Hprop-x_3a_56
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
def	0	functional_extensionality	coq-Hprop-functional_extensionality
def	0	A	coq-Hprop-A_3a_57
def	0	B	coq-Hprop-B_3a_58
def	0	f	coq-Hprop-f_3a_59
def	0	g	coq-Hprop-g_3a_60
ref	0	A	#coq-Hprop-A_3a_57
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	B	#coq-Hprop-B_3a_58
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	x	coq-Hprop-x_3a_61
ref	0	f	#coq-Hprop-f_3a_59
ref	0	x	#coq-Hprop-x_3a_61
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	g	#coq-Hprop-g_3a_60
ref	0	x	#coq-Hprop-x_3a_61
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	f	#coq-Hprop-f_3a_59
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	g	#coq-Hprop-g_3a_60
"#

/-- Links of the Coq block `(links := 22)`. -/
def b22 : String := r#"
def	0	qprop_eq	coq-Hprop-qprop_eq
def	0	Q₁	coq-Hprop-Q1_3a_64
def	0	Q₂	coq-Hprop-Q2_3a_65
ref	0	val	#coq-LibSepReference-val
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-Hprop-hprop
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	v	coq-Hprop-v_3a_66
ref	0	val	#coq-LibSepReference-val
ref	0	Q₁	#coq-Hprop-Q1_3a_64
ref	0	v	#coq-Hprop-v_3a_66
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Q₂	#coq-Hprop-Q2_3a_65
ref	0	v	#coq-Hprop-v_3a_66
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q₁	#coq-Hprop-Q1_3a_64
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Q₂	#coq-Hprop-Q2_3a_65
ref	0	functional_extensionality	#coq-Hprop-functional_extensionality
"#

/-- Links of the Coq block `(links := 23)`. -/
def b23 : String := r#"
ref	0	val	#coq-LibSepReference-val
"#

/-- Links of the Coq block `(links := 24)`. -/
def b24 : String := r#"
def	0	hempty_intro	coq-Hprop-hempty_intro
ref	0	\[]	#coq-Hprop-cb6b4bc70cb30142f9711e4deb4cb93a
ref	0	Fmap.empty	#coq-Hprop-cb6b4bc70cb30142f9711e4deb4cb93a
"#

/-- Links of the Coq block `(links := 25)`. -/
def b25 : String := r#"
def	0	hpure_intro	coq-Hprop-hpure_intro
def	0	P	coq-Hprop-P_3a_67
ref	0	P	#coq-Hprop-P_3a_67
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	\[	#coq-Hprop-53316c5a9a53e765aefbae8243c4b1dc
ref	0	P	#coq-Hprop-P_3a_67
ref	0	]	#coq-Hprop-53316c5a9a53e765aefbae8243c4b1dc
ref	0	Fmap.empty	#coq-Hprop-53316c5a9a53e765aefbae8243c4b1dc
def	0	hsingle_intro	coq-Hprop-hsingle_intro
def	0	p	coq-Hprop-p_3a_68
def	0	v	coq-Hprop-v_3a_69
ref	0	(	#coq-Hprop-7322bfa5d36ce5cf12f68db819774432
ref	0	p	#coq-Hprop-p_3a_68
ref	0	~~>	#coq-Hprop-7322bfa5d36ce5cf12f68db819774432
ref	0	v	#coq-Hprop-v_3a_69
ref	0	)	#coq-Hprop-7322bfa5d36ce5cf12f68db819774432
ref	0	(	#coq-Hprop-7322bfa5d36ce5cf12f68db819774432
ref	0	Fmap.single	#coq-Hprop-7322bfa5d36ce5cf12f68db819774432
ref	0	p	#coq-Hprop-7322bfa5d36ce5cf12f68db819774432
ref	0	v	#coq-Hprop-7322bfa5d36ce5cf12f68db819774432
ref	0	)	#coq-Hprop-7322bfa5d36ce5cf12f68db819774432
def	0	hstar_intro	coq-Hprop-hstar_intro
def	0	H₁	coq-Hprop-H1_3a_70
def	0	H₂	coq-Hprop-H2_3a_71
def	0	h₁	coq-Hprop-h1_3a_72
def	0	h₂	coq-Hprop-h2_3a_73
ref	0	H₁	#coq-Hprop-H1_3a_70
ref	0	h₁	#coq-Hprop-h1_3a_72
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H₂	#coq-Hprop-H2_3a_71
ref	0	h₂	#coq-Hprop-h2_3a_73
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Fmap.disjoint	@LibSepReference
ref	0	h₁	#coq-Hprop-h1_3a_72
ref	0	h₂	#coq-Hprop-h2_3a_73
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	H₁	#coq-Hprop-H1_3a_70
ref	0	\*	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	H₂	#coq-Hprop-H2_3a_71
ref	0	)	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	(	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	h₁	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	\	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	u	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	h₂	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	)	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
def	0	hexists_intro	coq-Hprop-hexists_intro
def	0	A	coq-Hprop-A_3a_74
def	0	x	coq-Hprop-x_3a_75
ref	0	A	#coq-Hprop-A_3a_74
def	0	J	coq-Hprop-J_3a_76
ref	0	A	#coq-Hprop-A_3a_74
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-Hprop-hprop
def	0	h	coq-Hprop-h_3a_77
ref	0	J	#coq-Hprop-J_3a_76
ref	0	x	#coq-Hprop-x_3a_75
ref	0	h	#coq-Hprop-h_3a_77
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(\	#coq-Hprop-427157b8047cdf158af6c4e7232eb7ce
ref	0	∃	#coq-Hprop-427157b8047cdf158af6c4e7232eb7ce
def	0	x	coq-Hprop-x_3a_78
ref	0	,	#coq-Hprop-427157b8047cdf158af6c4e7232eb7ce
ref	0	J	#coq-Hprop-J_3a_76
ref	0	x	#coq-Hprop-x_3a_78
ref	0	)	#coq-Hprop-427157b8047cdf158af6c4e7232eb7ce
ref	0	h	#coq-Hprop-427157b8047cdf158af6c4e7232eb7ce
"#

/-- Links of the Coq block `(links := 26)`. -/
def b26 : String := r#"
def	0	hempty_inv	coq-Hprop-hempty_inv
def	0	h	coq-Hprop-h_3a_79
ref	0	\[]	#coq-Hprop-cb6b4bc70cb30142f9711e4deb4cb93a
ref	0	h	#coq-Hprop-cb6b4bc70cb30142f9711e4deb4cb93a
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	h	#coq-Hprop-h_3a_79
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Fmap.empty	@LibSepReference
def	0	hpure_inv	coq-Hprop-hpure_inv
def	0	P	coq-Hprop-P_3a_80
def	0	h	coq-Hprop-h_3a_81
ref	0	\[	#coq-Hprop-53316c5a9a53e765aefbae8243c4b1dc
ref	0	P	#coq-Hprop-P_3a_80
ref	0	]	#coq-Hprop-53316c5a9a53e765aefbae8243c4b1dc
ref	0	h	#coq-Hprop-53316c5a9a53e765aefbae8243c4b1dc
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Hprop-P_3a_80
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	h	#coq-Hprop-h_3a_81
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Fmap.empty	@LibSepReference
def	0	hsingle_inv	coq-Hprop-hsingle_inv
def	0	p	coq-Hprop-p_3a_82
def	0	v	coq-Hprop-v_3a_83
def	0	h	coq-Hprop-h_3a_84
ref	0	(	#coq-Hprop-7322bfa5d36ce5cf12f68db819774432
ref	0	p	#coq-Hprop-p_3a_82
ref	0	~~>	#coq-Hprop-7322bfa5d36ce5cf12f68db819774432
ref	0	v	#coq-Hprop-v_3a_83
ref	0	)	#coq-Hprop-7322bfa5d36ce5cf12f68db819774432
ref	0	h	#coq-Hprop-7322bfa5d36ce5cf12f68db819774432
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	h	#coq-Hprop-h_3a_84
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Fmap.single	@LibSepReference
ref	0	p	#coq-Hprop-p_3a_82
ref	0	v	#coq-Hprop-v_3a_83
def	0	hstar_inv	coq-Hprop-hstar_inv
def	0	H₁	coq-Hprop-H1_3a_85
def	0	H₂	coq-Hprop-H2_3a_86
def	0	h	coq-Hprop-h_3a_87
ref	0	(	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	H₁	#coq-Hprop-H1_3a_85
ref	0	\*	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	H₂	#coq-Hprop-H2_3a_86
ref	0	)	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	h	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	h₁	coq-Hprop-h1_3a_88
def	0	h₂	coq-Hprop-h2_3a_89
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	H₁	#coq-Hprop-H1_3a_85
ref	0	h₁	#coq-Hprop-h1_3a_88
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	H₂	#coq-Hprop-H2_3a_86
ref	0	h₂	#coq-Hprop-h2_3a_89
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	Fmap.disjoint	@LibSepReference
ref	0	h₁	#coq-Hprop-h1_3a_88
ref	0	h₂	#coq-Hprop-h2_3a_89
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	h	#coq-Hprop-h_3a_87
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	h₁	#coq-Hprop-h1_3a_88
ref	0	\	#coq-Hprop-11dbc5cc324072f557c3f348a31ba1a0
ref	0	u	#coq-Hprop-11dbc5cc324072f557c3f348a31ba1a0
ref	0	h₂	#coq-Hprop-h2_3a_89
def	0	hexists_inv	coq-Hprop-hexists_inv
def	0	A	coq-Hprop-A_3a_90
def	0	J	coq-Hprop-J_3a_91
ref	0	A	#coq-Hprop-A_3a_90
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-Hprop-hprop
def	0	h	coq-Hprop-h_3a_92
ref	0	(\	#coq-Hprop-427157b8047cdf158af6c4e7232eb7ce
ref	0	∃	#coq-Hprop-427157b8047cdf158af6c4e7232eb7ce
def	0	x	coq-Hprop-x_3a_93
ref	0	,	#coq-Hprop-427157b8047cdf158af6c4e7232eb7ce
ref	0	J	#coq-Hprop-J_3a_91
ref	0	x	#coq-Hprop-x_3a_93
ref	0	)	#coq-Hprop-427157b8047cdf158af6c4e7232eb7ce
ref	0	h	#coq-Hprop-427157b8047cdf158af6c4e7232eb7ce
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	x	coq-Hprop-x_3a_94
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	J	#coq-Hprop-J_3a_91
ref	0	x	#coq-Hprop-x_3a_94
ref	0	h	#coq-Hprop-h_3a_92
"#

/-- Links of the Coq block `(links := 27)`. -/
def b27 : String := r#"
def	0	HpropProofs	coq-Hprop-HpropProofs
"#

/-- Links of the Coq block `(links := 28)`. -/
def b28 : String := r#"
def	0	hstar_hexists	coq-Hprop-HpropProofs_2e_hstar_hexists
def	0	A	coq-Hprop-A_3a_95
def	0	J	coq-Hprop-J_3a_96
ref	0	A	#coq-Hprop-A_3a_95
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-Hprop-hprop
def	0	H	coq-Hprop-H_3a_97
ref	0	(	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	\	#coq-Hprop-427157b8047cdf158af6c4e7232eb7ce
ref	0	∃	#coq-Hprop-427157b8047cdf158af6c4e7232eb7ce
def	0	x	coq-Hprop-x_3a_98
ref	0	,	#coq-Hprop-427157b8047cdf158af6c4e7232eb7ce
ref	0	J	#coq-Hprop-J_3a_96
ref	0	x	#coq-Hprop-x_3a_98
ref	0	)	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	\*	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	H	#coq-Hprop-H_3a_97
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	\	#coq-Hprop-427157b8047cdf158af6c4e7232eb7ce
ref	0	∃	#coq-Hprop-427157b8047cdf158af6c4e7232eb7ce
def	0	x	coq-Hprop-x_3a_99
ref	0	,	#coq-Hprop-427157b8047cdf158af6c4e7232eb7ce
ref	0	(	#coq-Hprop-427157b8047cdf158af6c4e7232eb7ce
ref	0	J	#coq-Hprop-J_3a_96
ref	0	x	#coq-Hprop-x_3a_99
ref	0	\*	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	H	#coq-Hprop-H_3a_97
ref	0	)	#coq-Hprop-427157b8047cdf158af6c4e7232eb7ce
"#

/-- Links of the Coq block `(links := 29)`. -/
def b29 : String := r#"
ref	0	hprop_eq	#coq-Hprop-hprop_eq
"#

/-- Links of the Coq block `(links := 30)`. -/
def b30 : String := r#"
def	0	hstar_hempty_l	coq-Hprop-HpropProofs_2e_hstar_hempty_l
def	0	H	coq-Hprop-H_3a_100
ref	0	\[]	#coq-Hprop-cb6b4bc70cb30142f9711e4deb4cb93a
ref	0	\*	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	H	#coq-Hprop-H_3a_100
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	H	#coq-Hprop-H_3a_100
"#

/-- Links of the Coq block `(links := 31)`. -/
def b31 : String := r#"
def	0	hprop_op_comm	coq-Hprop-HpropProofs_2e_hprop_op_comm
def	0	op	coq-Hprop-op_3a_101
ref	0	hprop	#coq-Hprop-hprop
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-Hprop-hprop
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-Hprop-hprop
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	H₁	coq-Hprop-H1_3a_102
def	0	H₂	coq-Hprop-H2_3a_103
def	0	h	coq-Hprop-h_3a_104
ref	0	op	#coq-Hprop-op_3a_101
ref	0	H₁	#coq-Hprop-H1_3a_102
ref	0	H₂	#coq-Hprop-H2_3a_103
ref	0	h	#coq-Hprop-h_3a_104
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	op	#coq-Hprop-op_3a_101
ref	0	H₂	#coq-Hprop-H2_3a_103
ref	0	H₁	#coq-Hprop-H1_3a_102
ref	0	h	#coq-Hprop-h_3a_104
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	H₁	coq-Hprop-H1_3a_105
def	0	H₂	coq-Hprop-H2_3a_106
ref	0	op	#coq-Hprop-op_3a_101
ref	0	H₁	#coq-Hprop-H1_3a_105
ref	0	H₂	#coq-Hprop-H2_3a_106
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	op	#coq-Hprop-op_3a_101
ref	0	H₂	#coq-Hprop-H2_3a_106
ref	0	H₁	#coq-Hprop-H1_3a_105
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop_eq	#coq-Hprop-hprop_eq
"#

/-- Links of the Coq block `(links := 32)`. -/
def b32 : String := r#"
def	0	hstar_comm	coq-Hprop-HpropProofs_2e_hstar_comm
def	0	H₁	coq-Hprop-H1_3a_107
def	0	H₂	coq-Hprop-H2_3a_108
ref	0	H₁	#coq-Hprop-H1_3a_107
ref	0	\*	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	H₂	#coq-Hprop-H2_3a_108
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	H₂	#coq-Hprop-H2_3a_108
ref	0	\*	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	H₁	#coq-Hprop-H1_3a_107
ref	0	hprop_op_comm	#coq-Hprop-HpropProofs_2e_hprop_op_comm
ref	0	Fmap.union_comm_of_disjoint	@LibSepReference
"#

/-- Links of the Coq block `(links := 33)`. -/
def b33 : String := r#"
def	0	hstar_assoc	coq-Hprop-HpropProofs_2e_hstar_assoc
def	0	H₁	coq-Hprop-H1_3a_109
def	0	H₂	coq-Hprop-H2_3a_110
def	0	H₃	coq-Hprop-H3_3a_111
ref	0	(	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	H₁	#coq-Hprop-H1_3a_109
ref	0	\*	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	H₂	#coq-Hprop-H2_3a_110
ref	0	)	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	\*	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	H₃	#coq-Hprop-H3_3a_111
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	H₁	#coq-Hprop-H1_3a_109
ref	0	\*	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	(	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	H₂	#coq-Hprop-H2_3a_110
ref	0	\*	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	H₃	#coq-Hprop-H3_3a_111
ref	0	)	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	hprop_eq	#coq-Hprop-hprop_eq
ref	0	Fmap.disjoint_union_eq_l	@LibSepReference
ref	0	\	#coq-Hprop-11dbc5cc324072f557c3f348a31ba1a0
ref	0	u	#coq-Hprop-11dbc5cc324072f557c3f348a31ba1a0
ref	0	Fmap.disjoint_union_eq_r	@LibSepReference
ref	0	Fmap.union_assoc	@LibSepReference
"#

/-- Links of the Coq block `(links := 34)`. -/
def b34 : String := r#"
def	0	hstar_hempty_r	coq-Hprop-HpropProofs_2e_hstar_hempty_r
def	0	H	coq-Hprop-H_3a_112
ref	0	H	#coq-Hprop-H_3a_112
ref	0	\*	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	\[]	#coq-Hprop-cb6b4bc70cb30142f9711e4deb4cb93a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	H	#coq-Hprop-H_3a_112
ref	0	hstar_comm	#coq-Hprop-HpropProofs_2e_hstar_comm
ref	0	hstar_hempty_l	#coq-Hprop-HpropProofs_2e_hstar_hempty_l
"#

/-- Links of the Coq block `(links := 35)`. -/
def b35 : String := r#"
def	0	hstar_comm_assoc	coq-Hprop-HpropProofs_2e_hstar_comm_assoc
def	0	H₁	coq-Hprop-H1_3a_113
def	0	H₂	coq-Hprop-H2_3a_114
def	0	H₃	coq-Hprop-H3_3a_115
ref	0	H₁	#coq-Hprop-H1_3a_113
ref	0	\*	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	H₂	#coq-Hprop-H2_3a_114
ref	0	\*	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	H₃	#coq-Hprop-H3_3a_115
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	H₂	#coq-Hprop-H2_3a_114
ref	0	\*	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	H₁	#coq-Hprop-H1_3a_113
ref	0	\*	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	H₃	#coq-Hprop-H3_3a_115
"#

/-- Links of the Coq block `(links := 36)`. -/
def b36 : String := r#"
def	0	hstar_hpure_l	coq-Hprop-HpropProofs_2e_hstar_hpure_l
def	0	P	coq-Hprop-P_3a_116
def	0	H	coq-Hprop-H_3a_117
def	0	h	coq-Hprop-h_3a_118
ref	0	(	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	\[	#coq-Hprop-53316c5a9a53e765aefbae8243c4b1dc
ref	0	P	#coq-Hprop-P_3a_116
ref	0	]	#coq-Hprop-53316c5a9a53e765aefbae8243c4b1dc
ref	0	\*	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	H	#coq-Hprop-H_3a_117
ref	0	)	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	h	#coq-Hprop-1c2e0971edf6e9b6c6dd4a5951d04f36
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	P	#coq-Hprop-P_3a_116
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	H	#coq-Hprop-H_3a_117
ref	0	h	#coq-Hprop-h_3a_118
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 37)`. -/
def b37 : String := r#"
ref	0	HpropProofs	#coq-Hprop-HpropProofs
"#

/-- Links of the Coq block `(links := 38)`. -/
def b38 : String := r#"
def	0	hempty_eq_hpure_true	coq-Hprop-hempty_eq_hpure_true
ref	0	\[]	#coq-Hprop-cb6b4bc70cb30142f9711e4deb4cb93a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	\[	#coq-Hprop-53316c5a9a53e765aefbae8243c4b1dc
ref	0	True	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#True
ref	0	]	#coq-Hprop-53316c5a9a53e765aefbae8243c4b1dc
ref	0	hempty	#coq-Hprop-hempty
ref	0	hpure	#coq-Hprop-hpure
ref	0	hprop_eq	#coq-Hprop-hprop_eq
"#

/-- Links of the Coq block `(links := 39)`. -/
def b39 : String := r#"
def	0	hempty'	coq-Hprop-hempty_27_
ref	0	hprop	#coq-Hprop-hprop
ref	0	\[	#coq-Hprop-53316c5a9a53e765aefbae8243c4b1dc
ref	0	True	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#True
ref	0	]	#coq-Hprop-53316c5a9a53e765aefbae8243c4b1dc
"#

/-- Links of the Coq block `(links := 40)`. -/
def b40 : String := r#"
def	0	hpure_eq_hexists_proof	coq-Hprop-hpure_eq_hexists_proof
def	0	P	coq-Hprop-P_3a_119
ref	0	\[	#coq-Hprop-53316c5a9a53e765aefbae8243c4b1dc
ref	0	P	#coq-Hprop-P_3a_119
ref	0	]	#coq-Hprop-53316c5a9a53e765aefbae8243c4b1dc
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	\	#coq-Hprop-427157b8047cdf158af6c4e7232eb7ce
ref	0	∃	#coq-Hprop-427157b8047cdf158af6c4e7232eb7ce
ref	0	(	#coq-Hprop-427157b8047cdf158af6c4e7232eb7ce
def	0	p	coq-Hprop-p_3a_120
ref	0	P	#coq-Hprop-P_3a_119
ref	0	),	#coq-Hprop-427157b8047cdf158af6c4e7232eb7ce
ref	0	\[]	#coq-Hprop-cb6b4bc70cb30142f9711e4deb4cb93a
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	hempty	#coq-Hprop-hempty
ref	0	hpure	#coq-Hprop-hpure
ref	0	hexists	#coq-Hprop-hexists
ref	0	hprop_eq	#coq-Hprop-hprop_eq
"#

/-- Links of the Coq block `(links := 41)`. -/
def b41 : String := r#"
def	0	hpure'	coq-Hprop-hpure_27_
def	0	P	coq-Hprop-P_3a_121
ref	0	hprop	#coq-Hprop-hprop
ref	0	\	#coq-Hprop-427157b8047cdf158af6c4e7232eb7ce
ref	0	∃	#coq-Hprop-427157b8047cdf158af6c4e7232eb7ce
ref	0	(	#coq-Hprop-427157b8047cdf158af6c4e7232eb7ce
def	0	p	coq-Hprop-p_3a_122
ref	0	P	#coq-Hprop-P_3a_121
ref	0	),	#coq-Hprop-427157b8047cdf158af6c4e7232eb7ce
ref	0	\[]	#coq-Hprop-cb6b4bc70cb30142f9711e4deb4cb93a
"#

/-- Links of the Coq block `(links := 42)`. -/
def b42 : String := r#"
def	0	Extensionality	coq-Hprop-Extensionality
"#

/-- Links of the Coq block `(links := 43)`. -/
def b43 : String := r#"
def	0	propositional_extensionality	coq-Hprop-Extensionality_2e_propositional_extensionality
def	0	P	coq-Hprop-P_3a_123
def	0	Q	coq-Hprop-Q_3a_124
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Hprop-P_3a_123
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	Q	#coq-Hprop-Q_3a_124
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Hprop-P_3a_123
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Q	#coq-Hprop-Q_3a_124
"#

/-- Links of the Coq block `(links := 44)`. -/
def b44 : String := r#"
def	0	functional_extensionality	coq-Hprop-Extensionality_2e_functional_extensionality
def	0	A	coq-Hprop-A_3a_127
def	0	B	coq-Hprop-B_3a_128
def	0	f	coq-Hprop-f_3a_129
def	0	g	coq-Hprop-g_3a_130
ref	0	A	#coq-Hprop-A_3a_127
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	B	#coq-Hprop-B_3a_128
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	x	coq-Hprop-x_3a_131
ref	0	f	#coq-Hprop-f_3a_129
ref	0	x	#coq-Hprop-x_3a_131
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	g	#coq-Hprop-g_3a_130
ref	0	x	#coq-Hprop-x_3a_131
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	f	#coq-Hprop-f_3a_129
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	g	#coq-Hprop-g_3a_130
"#

/-- Links of the Coq block `(links := 45)`. -/
def b45 : String := r#"
def	0	predicate_extensionality_derived	coq-Hprop-Extensionality_2e_predicate_extensionality_derived
def	0	A	coq-Hprop-A_3a_134
def	0	P	coq-Hprop-P_3a_135
def	0	Q	coq-Hprop-Q_3a_136
ref	0	A	#coq-Hprop-A_3a_134
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	x	coq-Hprop-x_3a_137
ref	0	P	#coq-Hprop-P_3a_135
ref	0	x	#coq-Hprop-x_3a_137
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	Q	#coq-Hprop-Q_3a_136
ref	0	x	#coq-Hprop-x_3a_137
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Hprop-P_3a_135
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Q	#coq-Hprop-Q_3a_136
"#

/-- Links of the Coq block `(links := 46)`. -/
def b46 : String := r#"
ref	0	Extensionality	#coq-Hprop-Extensionality
"#

end SLF.Hprop.CoqLinks

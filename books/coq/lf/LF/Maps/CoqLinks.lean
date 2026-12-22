/-!
The identifier links of the Coq blocks of `LF.Maps`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace LF.Maps.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	Arith	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.Arith.html#
ref	0	Bool	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Bool.Bool.html#
ref	0	Strings.String	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#
ref	0	FunctionalExtensionality	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Logic.FunctionalExtensionality.html#
ref	0	List	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#
ref	0	ListNotations	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ListNotations
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
ref	0	String.eqb_refl	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#eqb_refl
def	0	x	coq-Maps-x_3a_1
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	x	#coq-Maps-x_3a_1
ref	0	=?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#5886275aa8d678ebe8bc38ad41c652c0
ref	0	x	#coq-Maps-x_3a_1
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
ref	0	String.eqb_eq	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#eqb_eq
def	0	n	coq-Maps-n_3a_2
def	0	m	coq-Maps-m_3a_3
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	n	#coq-Maps-n_3a_2
ref	0	=?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#5886275aa8d678ebe8bc38ad41c652c0
ref	0	m	#coq-Maps-m_3a_3
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	n	#coq-Maps-n_3a_2
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-Maps-m_3a_3
ref	0	String.eqb_neq	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#eqb_neq
def	0	n	coq-Maps-n_3a_4
def	0	m	coq-Maps-m_3a_5
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	n	#coq-Maps-n_3a_4
ref	0	=?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#5886275aa8d678ebe8bc38ad41c652c0
ref	0	m	#coq-Maps-m_3a_5
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	n	#coq-Maps-n_3a_4
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	m	#coq-Maps-m_3a_5
ref	0	String.eqb_spec	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#eqb_spec
def	0	x	coq-Maps-x_3a_6
def	0	y	coq-Maps-y_3a_7
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	reflect	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#reflect
ref	0	x	#coq-Maps-x_3a_6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y	#coq-Maps-y_3a_7
ref	0	String.eqb	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#eqb
ref	0	x	#coq-Maps-x_3a_6
ref	0	y	#coq-Maps-y_3a_7
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	total_map	coq-Maps-total_map
def	0	A	coq-Maps-A_3a_8
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	A	#coq-Maps-A_3a_8
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	t_empty	coq-Maps-t_empty
def	0	A	coq-Maps-A_3a_9
def	0	v	coq-Maps-v_3a_10
ref	0	A	#coq-Maps-A_3a_9
ref	0	total_map	#coq-Maps-total_map
ref	0	A	#coq-Maps-A_3a_9
ref	0	v	#coq-Maps-v_3a_10
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	t_update	coq-Maps-t_update
def	0	A	coq-Maps-A_3a_11
def	0	m	coq-Maps-m_3a_12
ref	0	total_map	#coq-Maps-total_map
ref	0	A	#coq-Maps-A_3a_11
def	0	x	coq-Maps-x_3a_13
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
def	0	v	coq-Maps-v_3a_14
ref	0	A	#coq-Maps-A_3a_11
def	0	x'	coq-Maps-x_27__3a_15
ref	0	String.eqb	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#eqb
ref	0	x	#coq-Maps-x_3a_13
ref	0	x'	#coq-Maps-x_27__3a_15
ref	0	v	#coq-Maps-v_3a_14
ref	0	m	#coq-Maps-m_3a_12
ref	0	x'	#coq-Maps-x_27__3a_15
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	examplemap	coq-Maps-examplemap
ref	0	t_update	#coq-Maps-t_update
ref	0	t_update	#coq-Maps-t_update
ref	0	t_empty	#coq-Maps-t_empty
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	"	coq-Maps-8a0f3b16882e25c0a6dffabd026e6b26
ref	0	t_empty	#coq-Maps-t_empty
def	0	example_empty	coq-Maps-example_empty
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	"	coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	t_update	#coq-Maps-t_update
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	examplemap'	coq-Maps-examplemap_27_
ref	0	!->	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	;	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	!->	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	;	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	__	#coq-Maps-8a0f3b16882e25c0a6dffabd026e6b26
ref	0	!->	#coq-Maps-8a0f3b16882e25c0a6dffabd026e6b26
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
def	0	t_apply_empty	coq-Maps-t_apply_empty
def	0	A	coq-Maps-A_3a_16
def	0	x	coq-Maps-x_3a_17
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
def	0	v	coq-Maps-v_3a_18
ref	0	A	#coq-Maps-A_3a_16
ref	0	(	#coq-Maps-8a0f3b16882e25c0a6dffabd026e6b26
ref	0	__	#coq-Maps-8a0f3b16882e25c0a6dffabd026e6b26
ref	0	!->	#coq-Maps-8a0f3b16882e25c0a6dffabd026e6b26
ref	0	v	#coq-Maps-v_3a_18
ref	0	)	#coq-Maps-8a0f3b16882e25c0a6dffabd026e6b26
ref	0	x	#coq-Maps-8a0f3b16882e25c0a6dffabd026e6b26
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	v	#coq-Maps-v_3a_18
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	t_update_eq	coq-Maps-t_update_eq
def	0	A	coq-Maps-A_3a_19
def	0	m	coq-Maps-m_3a_20
ref	0	total_map	#coq-Maps-total_map
ref	0	A	#coq-Maps-A_3a_19
def	0	x	coq-Maps-x_3a_21
def	0	v	coq-Maps-v_3a_22
ref	0	(	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	x	#coq-Maps-x_3a_21
ref	0	!->	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	v	#coq-Maps-v_3a_22
ref	0	;	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	m	#coq-Maps-m_3a_20
ref	0	)	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	x	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	v	#coq-Maps-v_3a_22
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	t_update_neq	coq-Maps-t_update_neq
def	0	A	coq-Maps-A_3a_23
def	0	m	coq-Maps-m_3a_24
ref	0	total_map	#coq-Maps-total_map
ref	0	A	#coq-Maps-A_3a_23
def	0	x₁	coq-Maps-x1_3a_25
def	0	x₂	coq-Maps-x2_3a_26
def	0	v	coq-Maps-v_3a_27
ref	0	x₁	#coq-Maps-x1_3a_25
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	x₂	#coq-Maps-x2_3a_26
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	x₁	#coq-Maps-x1_3a_25
ref	0	!->	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	v	#coq-Maps-v_3a_27
ref	0	;	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	m	#coq-Maps-m_3a_24
ref	0	)	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	x₂	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-Maps-m_3a_24
ref	0	x₂	#coq-Maps-x2_3a_26
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
def	0	t_update_shadow	coq-Maps-t_update_shadow
def	0	A	coq-Maps-A_3a_28
def	0	m	coq-Maps-m_3a_29
ref	0	total_map	#coq-Maps-total_map
ref	0	A	#coq-Maps-A_3a_28
def	0	x	coq-Maps-x_3a_30
def	0	v₁	coq-Maps-v1_3a_31
def	0	v₂	coq-Maps-v2_3a_32
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	x	#coq-Maps-x_3a_30
ref	0	!->	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	v₂	#coq-Maps-v2_3a_32
ref	0	;	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	x	#coq-Maps-x_3a_30
ref	0	!->	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	v₁	#coq-Maps-v1_3a_31
ref	0	;	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	m	#coq-Maps-m_3a_29
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	x	#coq-Maps-x_3a_30
ref	0	!->	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	v₂	#coq-Maps-v2_3a_32
ref	0	;	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	m	#coq-Maps-m_3a_29
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
def	0	t_update_same	coq-Maps-t_update_same
def	0	A	coq-Maps-A_3a_33
def	0	m	coq-Maps-m_3a_34
ref	0	total_map	#coq-Maps-total_map
ref	0	A	#coq-Maps-A_3a_33
def	0	x	coq-Maps-x_3a_35
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	x	#coq-Maps-x_3a_35
ref	0	!->	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	m	#coq-Maps-m_3a_34
ref	0	x	#coq-Maps-x_3a_35
ref	0	;	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	m	#coq-Maps-m_3a_34
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-Maps-m_3a_34
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
def	0	t_update_permute	coq-Maps-t_update_permute
def	0	A	coq-Maps-A_3a_36
def	0	m	coq-Maps-m_3a_37
ref	0	total_map	#coq-Maps-total_map
ref	0	A	#coq-Maps-A_3a_36
def	0	v₁	coq-Maps-v1_3a_38
def	0	v₂	coq-Maps-v2_3a_39
def	0	x₁	coq-Maps-x1_3a_40
def	0	x₂	coq-Maps-x2_3a_41
ref	0	x₂	#coq-Maps-x2_3a_41
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	x₁	#coq-Maps-x1_3a_40
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	x₁	#coq-Maps-x1_3a_40
ref	0	!->	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	v₁	#coq-Maps-v1_3a_38
ref	0	;	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	x₂	#coq-Maps-x2_3a_41
ref	0	!->	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	v₂	#coq-Maps-v2_3a_39
ref	0	;	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	m	#coq-Maps-m_3a_37
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	x₂	#coq-Maps-x2_3a_41
ref	0	!->	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	v₂	#coq-Maps-v2_3a_39
ref	0	;	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	x₁	#coq-Maps-x1_3a_40
ref	0	!->	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	v₁	#coq-Maps-v1_3a_38
ref	0	;	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	m	#coq-Maps-m_3a_37
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
def	0	partial_map	coq-Maps-partial_map
def	0	A	coq-Maps-A_3a_42
ref	0	total_map	#coq-Maps-total_map
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	A	#coq-Maps-A_3a_42
def	0	empty	coq-Maps-empty
def	0	A	coq-Maps-A_3a_43
ref	0	partial_map	#coq-Maps-partial_map
ref	0	A	#coq-Maps-A_3a_43
ref	0	t_empty	#coq-Maps-t_empty
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
def	0	update	coq-Maps-update
def	0	A	coq-Maps-A_3a_44
def	0	m	coq-Maps-m_3a_45
ref	0	partial_map	#coq-Maps-partial_map
ref	0	A	#coq-Maps-A_3a_44
def	0	x	coq-Maps-x_3a_46
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
def	0	v	coq-Maps-v_3a_47
ref	0	A	#coq-Maps-A_3a_44
ref	0	x	#coq-Maps-x_3a_46
ref	0	!->	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	v	#coq-Maps-v_3a_47
ref	0	;	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	m	#coq-Maps-m_3a_45
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
def	0	"	coq-Maps-79e346e151f2da51bbfb94360002b798
ref	0	update	#coq-Maps-update
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
def	0	"	coq-Maps-819be4dc49a8dae2dc0d3d5326586385
ref	0	update	#coq-Maps-update
ref	0	empty	#coq-Maps-empty
def	0	examplepmap	coq-Maps-examplepmap
ref	0	⊢>	#coq-Maps-79e346e151f2da51bbfb94360002b798
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	;	#coq-Maps-79e346e151f2da51bbfb94360002b798
ref	0	⊢>	#coq-Maps-819be4dc49a8dae2dc0d3d5326586385
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
def	0	apply_empty	coq-Maps-apply_empty
def	0	A	coq-Maps-A_3a_48
def	0	x	coq-Maps-x_3a_49
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	empty	#coq-Maps-empty
ref	0	A	#coq-Maps-A_3a_48
ref	0	x	#coq-Maps-x_3a_49
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	empty	#coq-Maps-empty
ref	0	t_apply_empty	#coq-Maps-t_apply_empty
def	0	update_eq	coq-Maps-update_eq
def	0	A	coq-Maps-A_3a_50
def	0	m	coq-Maps-m_3a_51
ref	0	partial_map	#coq-Maps-partial_map
ref	0	A	#coq-Maps-A_3a_50
def	0	x	coq-Maps-x_3a_52
def	0	v	coq-Maps-v_3a_53
ref	0	(	#coq-Maps-79e346e151f2da51bbfb94360002b798
ref	0	x	#coq-Maps-x_3a_52
ref	0	⊢>	#coq-Maps-79e346e151f2da51bbfb94360002b798
ref	0	v	#coq-Maps-v_3a_53
ref	0	;	#coq-Maps-79e346e151f2da51bbfb94360002b798
ref	0	m	#coq-Maps-m_3a_51
ref	0	)	#coq-Maps-79e346e151f2da51bbfb94360002b798
ref	0	x	#coq-Maps-79e346e151f2da51bbfb94360002b798
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	v	#coq-Maps-v_3a_53
ref	0	update	#coq-Maps-update
ref	0	t_update_eq	#coq-Maps-t_update_eq
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
def	0	update_neq	coq-Maps-update_neq
def	0	A	coq-Maps-A_3a_54
def	0	m	coq-Maps-m_3a_55
ref	0	partial_map	#coq-Maps-partial_map
ref	0	A	#coq-Maps-A_3a_54
def	0	x₁	coq-Maps-x1_3a_56
def	0	x₂	coq-Maps-x2_3a_57
def	0	v	coq-Maps-v_3a_58
ref	0	x₂	#coq-Maps-x2_3a_57
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	x₁	#coq-Maps-x1_3a_56
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	#coq-Maps-79e346e151f2da51bbfb94360002b798
ref	0	x₂	#coq-Maps-x2_3a_57
ref	0	⊢>	#coq-Maps-79e346e151f2da51bbfb94360002b798
ref	0	v	#coq-Maps-v_3a_58
ref	0	;	#coq-Maps-79e346e151f2da51bbfb94360002b798
ref	0	m	#coq-Maps-m_3a_55
ref	0	)	#coq-Maps-79e346e151f2da51bbfb94360002b798
ref	0	x₁	#coq-Maps-79e346e151f2da51bbfb94360002b798
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-Maps-m_3a_55
ref	0	x₁	#coq-Maps-x1_3a_56
ref	0	update	#coq-Maps-update
ref	0	t_update_neq	#coq-Maps-t_update_neq
def	0	update_shadow	coq-Maps-update_shadow
def	0	A	coq-Maps-A_3a_59
def	0	m	coq-Maps-m_3a_60
ref	0	partial_map	#coq-Maps-partial_map
ref	0	A	#coq-Maps-A_3a_59
def	0	x	coq-Maps-x_3a_61
def	0	v₁	coq-Maps-v1_3a_62
def	0	v₂	coq-Maps-v2_3a_63
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	x	#coq-Maps-x_3a_61
ref	0	⊢>	#coq-Maps-79e346e151f2da51bbfb94360002b798
ref	0	v₂	#coq-Maps-v2_3a_63
ref	0	;	#coq-Maps-79e346e151f2da51bbfb94360002b798
ref	0	x	#coq-Maps-x_3a_61
ref	0	⊢>	#coq-Maps-79e346e151f2da51bbfb94360002b798
ref	0	v₁	#coq-Maps-v1_3a_62
ref	0	;	#coq-Maps-79e346e151f2da51bbfb94360002b798
ref	0	m	#coq-Maps-m_3a_60
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	x	#coq-Maps-x_3a_61
ref	0	⊢>	#coq-Maps-79e346e151f2da51bbfb94360002b798
ref	0	v₂	#coq-Maps-v2_3a_63
ref	0	;	#coq-Maps-79e346e151f2da51bbfb94360002b798
ref	0	m	#coq-Maps-m_3a_60
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	update	#coq-Maps-update
ref	0	t_update_shadow	#coq-Maps-t_update_shadow
def	0	update_same	coq-Maps-update_same
def	0	A	coq-Maps-A_3a_64
def	0	m	coq-Maps-m_3a_65
ref	0	partial_map	#coq-Maps-partial_map
ref	0	A	#coq-Maps-A_3a_64
def	0	x	coq-Maps-x_3a_66
def	0	v	coq-Maps-v_3a_67
ref	0	m	#coq-Maps-m_3a_65
ref	0	x	#coq-Maps-x_3a_66
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	v	#coq-Maps-v_3a_67
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	x	#coq-Maps-x_3a_66
ref	0	⊢>	#coq-Maps-79e346e151f2da51bbfb94360002b798
ref	0	v	#coq-Maps-v_3a_67
ref	0	;	#coq-Maps-79e346e151f2da51bbfb94360002b798
ref	0	m	#coq-Maps-m_3a_65
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-Maps-m_3a_65
ref	0	update	#coq-Maps-update
ref	0	t_update_same	#coq-Maps-t_update_same
def	0	update_permute	coq-Maps-update_permute
def	0	A	coq-Maps-A_3a_68
def	0	m	coq-Maps-m_3a_69
ref	0	partial_map	#coq-Maps-partial_map
ref	0	A	#coq-Maps-A_3a_68
def	0	x₁	coq-Maps-x1_3a_70
def	0	x₂	coq-Maps-x2_3a_71
def	0	v₁	coq-Maps-v1_3a_72
def	0	v₂	coq-Maps-v2_3a_73
ref	0	x₂	#coq-Maps-x2_3a_71
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	x₁	#coq-Maps-x1_3a_70
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	x₁	#coq-Maps-x1_3a_70
ref	0	⊢>	#coq-Maps-79e346e151f2da51bbfb94360002b798
ref	0	v₁	#coq-Maps-v1_3a_72
ref	0	;	#coq-Maps-79e346e151f2da51bbfb94360002b798
ref	0	x₂	#coq-Maps-x2_3a_71
ref	0	⊢>	#coq-Maps-79e346e151f2da51bbfb94360002b798
ref	0	v₂	#coq-Maps-v2_3a_73
ref	0	;	#coq-Maps-79e346e151f2da51bbfb94360002b798
ref	0	m	#coq-Maps-m_3a_69
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	x₂	#coq-Maps-x2_3a_71
ref	0	⊢>	#coq-Maps-79e346e151f2da51bbfb94360002b798
ref	0	v₂	#coq-Maps-v2_3a_73
ref	0	;	#coq-Maps-79e346e151f2da51bbfb94360002b798
ref	0	x₁	#coq-Maps-x1_3a_70
ref	0	⊢>	#coq-Maps-79e346e151f2da51bbfb94360002b798
ref	0	v₁	#coq-Maps-v1_3a_72
ref	0	;	#coq-Maps-79e346e151f2da51bbfb94360002b798
ref	0	m	#coq-Maps-m_3a_69
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	update	#coq-Maps-update
ref	0	t_update_permute	#coq-Maps-t_update_permute
"#

/-- Links of the Coq block `(links := 22)`. -/
def b22 : String := r#"
def	0	includedin	coq-Maps-includedin
def	0	A	coq-Maps-A_3a_74
def	0	m	coq-Maps-m_3a_75
def	0	m'	coq-Maps-m_27__3a_76
ref	0	partial_map	#coq-Maps-partial_map
ref	0	A	#coq-Maps-A_3a_74
def	0	x	coq-Maps-x_3a_77
def	0	v	coq-Maps-v_3a_78
ref	0	m	#coq-Maps-m_3a_75
ref	0	x	#coq-Maps-x_3a_77
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	v	#coq-Maps-v_3a_78
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	m'	#coq-Maps-m_27__3a_76
ref	0	x	#coq-Maps-x_3a_77
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	v	#coq-Maps-v_3a_78
"#

/-- Links of the Coq block `(links := 23)`. -/
def b23 : String := r#"
def	0	includedin_update	coq-Maps-includedin_update
def	0	A	coq-Maps-A_3a_79
def	0	m	coq-Maps-m_3a_80
def	0	m'	coq-Maps-m_27__3a_81
ref	0	partial_map	#coq-Maps-partial_map
ref	0	A	#coq-Maps-A_3a_79
def	0	x	coq-Maps-x_3a_82
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
def	0	vx	coq-Maps-vx_3a_83
ref	0	A	#coq-Maps-A_3a_79
ref	0	includedin	#coq-Maps-includedin
ref	0	m	#coq-Maps-m_3a_80
ref	0	m'	#coq-Maps-m_27__3a_81
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	includedin	#coq-Maps-includedin
ref	0	x	#coq-Maps-x_3a_82
ref	0	⊢>	#coq-Maps-79e346e151f2da51bbfb94360002b798
ref	0	vx	#coq-Maps-vx_3a_83
ref	0	;	#coq-Maps-79e346e151f2da51bbfb94360002b798
ref	0	m	#coq-Maps-m_3a_80
ref	0	x	#coq-Maps-x_3a_82
ref	0	⊢>	#coq-Maps-79e346e151f2da51bbfb94360002b798
ref	0	vx	#coq-Maps-vx_3a_83
ref	0	;	#coq-Maps-79e346e151f2da51bbfb94360002b798
ref	0	m'	#coq-Maps-m_27__3a_81
ref	0	includedin	#coq-Maps-includedin
ref	0	eqb_spec	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#eqb_spec
ref	0	update_eq	#coq-Maps-update_eq
ref	0	update_eq	#coq-Maps-update_eq
ref	0	update_neq	#coq-Maps-update_neq
ref	0	update_neq	#coq-Maps-update_neq
"#

end LF.Maps.CoqLinks

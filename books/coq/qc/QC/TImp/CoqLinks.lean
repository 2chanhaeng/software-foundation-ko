/-!
The identifier links of the Coq blocks of `QC.TImp`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace QC.TImp.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
def	0	id	coq-TImp-id
def	0	Id	coq-TImp-Id
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	id	@TImp
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	max_elt	coq-TImp-max_elt
def	0	al	coq-TImp-al_3a_3
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	id	#coq-TImp-id
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	al	#coq-TImp-al_3a_3
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	Id	#coq-TImp-Id
ref	0	)::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	max	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#max
ref	0	max_elt	@TImp
def	0	fresh	coq-TImp-fresh
def	0	al	coq-TImp-al_3a_6
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	id	#coq-TImp-id
ref	0	id	#coq-TImp-id
ref	0	Id	#coq-TImp-Id
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	max_elt	#coq-TImp-max_elt
ref	0	al	#coq-TImp-al_3a_6
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	eq_id_dec	coq-TImp-eq_id_dec
def	0	x₁	coq-TImp-x1_3a_7
def	0	x₂	coq-TImp-x2_3a_8
ref	0	id	#coq-TImp-id
ref	0	x₁	#coq-TImp-x1_3a_7
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	x₂	#coq-TImp-x2_3a_8
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	show_id	coq-TImp-show_id
ref	0	id	#coq-TImp-id
def	0	x	coq-TImp-x_3a_9
ref	0	Id	#coq-TImp-Id
ref	0	x	#coq-TImp-x_3a_9
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	get_fresh_ids	coq-TImp-get_fresh_ids
def	0	n	coq-TImp-n_3a_11
def	0	l	coq-TImp-l_3a_12
ref	0	n	#coq-TImp-n_3a_11
ref	0	l	#coq-TImp-l_3a_12
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	get_fresh_ids	@TImp
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	fresh	#coq-TImp-fresh
ref	0	l	#coq-TImp-l_3a_12
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	l	#coq-TImp-l_3a_12
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	shrinkId	coq-TImp-shrinkId
ref	0	id	#coq-TImp-id
def	0	x	coq-TImp-x_3a_15
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	ty	coq-TImp-ty
def	0	TBool	coq-TImp-TBool
def	0	TNat	coq-TImp-TNat
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
ref	0	GenSizedty	@TImp
ref	0	Shrinkty	@TImp
ref	0	Showty	@TImp
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	eq_dec_ty	coq-TImp-eq_dec_ty
def	0	x	coq-TImp-x_3a_31
def	0	y	coq-TImp-y_3a_32
ref	0	ty	#coq-TImp-ty
ref	0	x	#coq-TImp-x_3a_31
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y	#coq-TImp-y_3a_32
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	Map	coq-TImp-Map
def	0	A	coq-TImp-A_3a_33
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	id	#coq-TImp-id
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	A	#coq-TImp-A_3a_33
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
def	0	map_empty	coq-TImp-map_empty
def	0	A	coq-TImp-A_3a_34
ref	0	Map	#coq-TImp-Map
ref	0	A	#coq-TImp-A_3a_34
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	map_get	coq-TImp-map_get
def	0	A	coq-TImp-A_3a_35
def	0	m	coq-TImp-m_3a_36
ref	0	Map	#coq-TImp-Map
ref	0	A	#coq-TImp-A_3a_35
def	0	x	coq-TImp-x_3a_37
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	A	#coq-TImp-A_3a_35
ref	0	m	#coq-TImp-m_3a_36
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	x	#coq-TImp-x_3a_37
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	map_get	@TImp
ref	0	x	#coq-TImp-x_3a_37
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	map_set	coq-TImp-map_set
def	0	A	coq-TImp-A_3a_40
def	0	m	coq-TImp-m_3a_41
ref	0	Map	#coq-TImp-Map
ref	0	A	#coq-TImp-A_3a_40
def	0	x	coq-TImp-x_3a_42
ref	0	id	#coq-TImp-id
def	0	v	coq-TImp-v_3a_43
ref	0	A	#coq-TImp-A_3a_40
ref	0	Map	#coq-TImp-Map
ref	0	A	#coq-TImp-A_3a_40
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	x	#coq-TImp-x_3a_42
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	v	#coq-TImp-v_3a_43
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	m	#coq-TImp-m_3a_41
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
def	0	map_dom	coq-TImp-map_dom
def	0	A	coq-TImp-A_3a_44
def	0	m	coq-TImp-m_3a_45
ref	0	Map	#coq-TImp-Map
ref	0	A	#coq-TImp-A_3a_44
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	id	#coq-TImp-id
ref	0	m	#coq-TImp-m_3a_45
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	map_dom	@TImp
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
def	0	bound_to	coq-TImp-bound_to
def	0	A	coq-TImp-A_3a_48
ref	0	Map	#coq-TImp-Map
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	id	#coq-TImp-id
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	Bind	coq-TImp-Bind
def	0	x	coq-TImp-x_3a_51
def	0	m	coq-TImp-m_3a_52
def	0	a	coq-TImp-a_3a_53
ref	0	map_get	#coq-TImp-map_get
ref	0	m	#coq-TImp-m_3a_52
ref	0	x	#coq-TImp-x_3a_51
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	a	#coq-TImp-a_3a_53
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	bound_to	@TImp
ref	0	m	#coq-TImp-m_3a_52
ref	0	x	#coq-TImp-x_3a_51
ref	0	a	#coq-TImp-a_3a_53
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
def	0	dec_bound_to	coq-TImp-dec_bound_to
def	0	A	coq-TImp-A_3a_54
def	0	Gamma	coq-TImp-Gamma_3a_55
def	0	x	coq-TImp-x_3a_56
def	0	T	coq-TImp-T_3a_57
ref	0	A	#coq-TImp-A_3a_54
def	0	D	coq-TImp-D_3a_60
def	0	x	coq-TImp-x_3a_58
def	0	y	coq-TImp-y_3a_59
ref	0	A	#coq-TImp-A_3a_54
ref	0	x	#coq-TImp-x_3a_58
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y	#coq-TImp-y_3a_59
ref	0	bound_to	#coq-TImp-bound_to
ref	0	Gamma	#coq-TImp-Gamma_3a_55
ref	0	x	#coq-TImp-x_3a_56
ref	0	T	#coq-TImp-T_3a_57
ref	0	ssrbool.decidable	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.ssr.ssrbool.html#decidable
ref	0	map_get	#coq-TImp-map_get
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
def	0	A	coq-TImp-A_3a_61
def	0	Gamma	coq-TImp-Gamma_3a_62
def	0	x	coq-TImp-x_3a_63
def	0	T	coq-TImp-T_3a_64
ref	0	A	#coq-TImp-A_3a_61
def	0	D	coq-TImp-D_3a_67
def	0	x	coq-TImp-x_3a_65
def	0	y	coq-TImp-y_3a_66
ref	0	A	#coq-TImp-A_3a_61
ref	0	x	#coq-TImp-x_3a_65
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y	#coq-TImp-y_3a_66
ref	0	bound_to	#coq-TImp-bound_to
ref	0	Gamma	#coq-TImp-Gamma_3a_62
ref	0	x	#coq-TImp-x_3a_63
ref	0	T	#coq-TImp-T_3a_64
ref	0	ssrbool.decidable	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.ssr.ssrbool.html#decidable
ref	0	map_get	#coq-TImp-map_get
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
def	0	context	coq-TImp-context
ref	0	Map	#coq-TImp-Map
ref	0	ty	#coq-TImp-ty
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
def	0	gen_typed_id_from_context	coq-TImp-gen_typed_id_from_context
def	0	Gamma	coq-TImp-Gamma_3a_68
ref	0	context	#coq-TImp-context
def	0	T	coq-TImp-T_3a_69
ref	0	ty	#coq-TImp-ty
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	id	#coq-TImp-id
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	List.map	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#map
def	1	(	coq-TImp-pat_3a_75
def	0	x	coq-TImp-x_3a_74
def	0	T'	coq-TImp-T_27__3a_73
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	x	#coq-TImp-x_3a_74
ref	0	List.filter	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#filter
def	1	(	coq-TImp-pat_3a_72
def	0	x	coq-TImp-x_3a_71
def	0	T'	coq-TImp-T_27__3a_70
ref	0	T	#coq-TImp-T_3a_69
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	T'	#coq-TImp-T_27__3a_70
ref	0	Gamma	#coq-TImp-Gamma_3a_68
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
def	0	gen_context	coq-TImp-gen_context
def	0	n	coq-TImp-n_3a_76
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	context	#coq-TImp-context
def	0	domain	coq-TImp-domain_3a_77
ref	0	get_fresh_ids	#coq-TImp-get_fresh_ids
ref	0	n	#coq-TImp-n_3a_76
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
def	0	range	coq-TImp-range_3a_78
ref	0	n	#coq-TImp-n_3a_76
ref	0	List.combine	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#combine
ref	0	domain	#coq-TImp-domain_3a_77
ref	0	range	#coq-TImp-range_3a_78
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
def	0	exp	coq-TImp-exp
def	0	EVar	coq-TImp-EVar
ref	0	id	#coq-TImp-id
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	exp	@TImp
def	0	ENum	coq-TImp-ENum
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	exp	@TImp
def	0	EPlus	coq-TImp-EPlus
ref	0	exp	@TImp
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	exp	@TImp
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	exp	@TImp
def	0	EMinus	coq-TImp-EMinus
ref	0	exp	@TImp
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	exp	@TImp
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	exp	@TImp
def	0	EMult	coq-TImp-EMult
ref	0	exp	@TImp
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	exp	@TImp
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	exp	@TImp
def	0	ETrue	coq-TImp-ETrue
ref	0	exp	@TImp
def	0	EFalse	coq-TImp-EFalse
ref	0	exp	@TImp
def	0	EEq	coq-TImp-EEq
ref	0	exp	@TImp
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	exp	@TImp
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	exp	@TImp
def	0	ELe	coq-TImp-ELe
ref	0	exp	@TImp
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	exp	@TImp
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	exp	@TImp
def	0	ENot	coq-TImp-ENot
ref	0	exp	@TImp
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	exp	@TImp
def	0	EAnd	coq-TImp-EAnd
ref	0	exp	@TImp
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	exp	@TImp
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	exp	@TImp
"#

/-- Links of the Coq block `(links := 22)`. -/
def b22 : String := r#"
def	0	has_type	coq-TImp-has_type
ref	0	context	#coq-TImp-context
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	exp	#coq-TImp-exp
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	ty	#coq-TImp-ty
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	Ty_Var	coq-TImp-Ty_Var
def	0	x	coq-TImp-x_3a_86
def	0	T	coq-TImp-T_3a_87
def	0	Gamma	coq-TImp-Gamma_3a_88
ref	0	bound_to	#coq-TImp-bound_to
ref	0	Gamma	#coq-TImp-Gamma_3a_88
ref	0	x	#coq-TImp-x_3a_86
ref	0	T	#coq-TImp-T_3a_87
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Gamma	#coq-TImp-Gamma_3a_88
ref	0	|⊢	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	EVar	#coq-TImp-EVar
ref	0	x	#coq-TImp-x_3a_86
ref	0	\	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	IN	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	T	#coq-TImp-T_3a_87
def	0	Ty_Num	coq-TImp-Ty_Num
def	0	Gamma	coq-TImp-Gamma_3a_89
def	0	n	coq-TImp-n_3a_90
ref	0	Gamma	#coq-TImp-Gamma_3a_89
ref	0	|⊢	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	ENum	#coq-TImp-ENum
ref	0	n	#coq-TImp-n_3a_90
ref	0	\	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	IN	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	TNat	#coq-TImp-TNat
def	0	Ty_Plus	coq-TImp-Ty_Plus
def	0	Gamma	coq-TImp-Gamma_3a_91
def	0	e₁	coq-TImp-e1_3a_92
def	0	e₂	coq-TImp-e2_3a_93
ref	0	Gamma	#coq-TImp-Gamma_3a_91
ref	0	|⊢	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	e₁	#coq-TImp-e1_3a_92
ref	0	\	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	IN	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	TNat	#coq-TImp-TNat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Gamma	#coq-TImp-Gamma_3a_91
ref	0	|⊢	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	e₂	#coq-TImp-e2_3a_93
ref	0	\	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	IN	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	TNat	#coq-TImp-TNat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Gamma	#coq-TImp-Gamma_3a_91
ref	0	|⊢	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	EPlus	#coq-TImp-EPlus
ref	0	e₁	#coq-TImp-e1_3a_92
ref	0	e₂	#coq-TImp-e2_3a_93
ref	0	\	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	IN	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	TNat	#coq-TImp-TNat
def	0	Ty_Minus	coq-TImp-Ty_Minus
def	0	Gamma	coq-TImp-Gamma_3a_94
def	0	e₁	coq-TImp-e1_3a_95
def	0	e₂	coq-TImp-e2_3a_96
ref	0	Gamma	#coq-TImp-Gamma_3a_94
ref	0	|⊢	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	e₁	#coq-TImp-e1_3a_95
ref	0	\	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	IN	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	TNat	#coq-TImp-TNat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Gamma	#coq-TImp-Gamma_3a_94
ref	0	|⊢	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	e₂	#coq-TImp-e2_3a_96
ref	0	\	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	IN	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	TNat	#coq-TImp-TNat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Gamma	#coq-TImp-Gamma_3a_94
ref	0	|⊢	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	EMinus	#coq-TImp-EMinus
ref	0	e₁	#coq-TImp-e1_3a_95
ref	0	e₂	#coq-TImp-e2_3a_96
ref	0	\	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	IN	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	TNat	#coq-TImp-TNat
def	0	Ty_Mult	coq-TImp-Ty_Mult
def	0	Gamma	coq-TImp-Gamma_3a_97
def	0	e₁	coq-TImp-e1_3a_98
def	0	e₂	coq-TImp-e2_3a_99
ref	0	Gamma	#coq-TImp-Gamma_3a_97
ref	0	|⊢	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	e₁	#coq-TImp-e1_3a_98
ref	0	\	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	IN	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	TNat	#coq-TImp-TNat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Gamma	#coq-TImp-Gamma_3a_97
ref	0	|⊢	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	e₂	#coq-TImp-e2_3a_99
ref	0	\	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	IN	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	TNat	#coq-TImp-TNat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Gamma	#coq-TImp-Gamma_3a_97
ref	0	|⊢	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	EMult	#coq-TImp-EMult
ref	0	e₁	#coq-TImp-e1_3a_98
ref	0	e₂	#coq-TImp-e2_3a_99
ref	0	\	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	IN	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	TNat	#coq-TImp-TNat
def	0	Ty_True	coq-TImp-Ty_True
def	0	Gamma	coq-TImp-Gamma_3a_100
ref	0	Gamma	#coq-TImp-Gamma_3a_100
ref	0	|⊢	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	ETrue	#coq-TImp-ETrue
ref	0	\	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	IN	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	TBool	#coq-TImp-TBool
def	0	Ty_False	coq-TImp-Ty_False
def	0	Gamma	coq-TImp-Gamma_3a_101
ref	0	Gamma	#coq-TImp-Gamma_3a_101
ref	0	|⊢	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	EFalse	#coq-TImp-EFalse
ref	0	\	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	IN	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	TBool	#coq-TImp-TBool
def	0	Ty_Eq	coq-TImp-Ty_Eq
def	0	Gamma	coq-TImp-Gamma_3a_102
def	0	e₁	coq-TImp-e1_3a_103
def	0	e₂	coq-TImp-e2_3a_104
ref	0	Gamma	#coq-TImp-Gamma_3a_102
ref	0	|⊢	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	e₁	#coq-TImp-e1_3a_103
ref	0	\	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	IN	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	TNat	#coq-TImp-TNat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Gamma	#coq-TImp-Gamma_3a_102
ref	0	|⊢	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	e₂	#coq-TImp-e2_3a_104
ref	0	\	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	IN	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	TNat	#coq-TImp-TNat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Gamma	#coq-TImp-Gamma_3a_102
ref	0	|⊢	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	EEq	#coq-TImp-EEq
ref	0	e₁	#coq-TImp-e1_3a_103
ref	0	e₂	#coq-TImp-e2_3a_104
ref	0	\	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	IN	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	TBool	#coq-TImp-TBool
def	0	Ty_Le	coq-TImp-Ty_Le
def	0	Gamma	coq-TImp-Gamma_3a_105
def	0	e₁	coq-TImp-e1_3a_106
def	0	e₂	coq-TImp-e2_3a_107
ref	0	Gamma	#coq-TImp-Gamma_3a_105
ref	0	|⊢	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	e₁	#coq-TImp-e1_3a_106
ref	0	\	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	IN	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	TNat	#coq-TImp-TNat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Gamma	#coq-TImp-Gamma_3a_105
ref	0	|⊢	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	e₂	#coq-TImp-e2_3a_107
ref	0	\	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	IN	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	TNat	#coq-TImp-TNat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Gamma	#coq-TImp-Gamma_3a_105
ref	0	|⊢	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	ELe	#coq-TImp-ELe
ref	0	e₁	#coq-TImp-e1_3a_106
ref	0	e₂	#coq-TImp-e2_3a_107
ref	0	\	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	IN	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	TBool	#coq-TImp-TBool
def	0	Ty_Not	coq-TImp-Ty_Not
def	0	Gamma	coq-TImp-Gamma_3a_108
def	0	e	coq-TImp-e_3a_109
ref	0	Gamma	#coq-TImp-Gamma_3a_108
ref	0	|⊢	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	e	#coq-TImp-e_3a_109
ref	0	\	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	IN	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	TBool	#coq-TImp-TBool
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Gamma	#coq-TImp-Gamma_3a_108
ref	0	|⊢	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	ENot	#coq-TImp-ENot
ref	0	e	#coq-TImp-e_3a_109
ref	0	\	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	IN	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	TBool	#coq-TImp-TBool
def	0	Ty_And	coq-TImp-Ty_And
def	0	Gamma	coq-TImp-Gamma_3a_110
def	0	e₁	coq-TImp-e1_3a_111
def	0	e₂	coq-TImp-e2_3a_112
ref	0	Gamma	#coq-TImp-Gamma_3a_110
ref	0	|⊢	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	e₁	#coq-TImp-e1_3a_111
ref	0	\	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	IN	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	TBool	#coq-TImp-TBool
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Gamma	#coq-TImp-Gamma_3a_110
ref	0	|⊢	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	e₂	#coq-TImp-e2_3a_112
ref	0	\	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	IN	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	TBool	#coq-TImp-TBool
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Gamma	#coq-TImp-Gamma_3a_110
ref	0	|⊢	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	EAnd	#coq-TImp-EAnd
ref	0	e₁	#coq-TImp-e1_3a_111
ref	0	e₂	#coq-TImp-e2_3a_112
ref	0	\	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	IN	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	TBool	#coq-TImp-TBool
def	0	"	coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	has_type	@TImp
"#

/-- Links of the Coq block `(links := 23)`. -/
def b23 : String := r#"
ref	0	TNat	#coq-TImp-TNat
ref	0	TBool	#coq-TImp-TBool
"#

/-- Links of the Coq block `(links := 24)`. -/
def b24 : String := r#"
def	0	dec_has_type	coq-TImp-dec_has_type
def	0	e	coq-TImp-e_3a_113
ref	0	exp	#coq-TImp-exp
def	0	Gamma	coq-TImp-Gamma_3a_114
ref	0	context	#coq-TImp-context
def	0	T	coq-TImp-T_3a_115
ref	0	ty	#coq-TImp-ty
ref	0	Gamma	#coq-TImp-Gamma_3a_114
ref	0	|⊢	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	e	#coq-TImp-e_3a_113
ref	0	\	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	IN	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	T	#coq-TImp-T_3a_115
ref	0	ssrbool.decidable	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.ssr.ssrbool.html#decidable
ref	0	dec_bound_to	#coq-TImp-dec_bound_to
"#

/-- Links of the Coq block `(links := 25)`. -/
def b25 : String := r#"
def	0	bindGenOpt	coq-TImp-bindGenOpt
def	0	A	coq-TImp-A_3a_116
def	0	B	coq-TImp-B_3a_117
def	0	gma	coq-TImp-gma_3a_118
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	A	#coq-TImp-A_3a_116
def	0	k	coq-TImp-k_3a_119
ref	0	A	#coq-TImp-A_3a_116
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	B	#coq-TImp-B_3a_117
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	B	#coq-TImp-B_3a_117
def	0	ma	coq-TImp-ma_3a_120
ref	0	gma	#coq-TImp-gma_3a_118
ref	0	ma	#coq-TImp-ma_3a_120
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	k	#coq-TImp-k_3a_119
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
"#

/-- Links of the Coq block `(links := 26)`. -/
def b26 : String := r#"
def	0	TypePlayground1	coq-TImp-TypePlayground1
def	0	has_type	coq-TImp-TypePlayground1_2e_has_type
ref	0	context	#coq-TImp-context
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	exp	#coq-TImp-exp
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	ty	#coq-TImp-ty
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	Ty_Var	coq-TImp-TypePlayground1_2e_Ty_Var
def	0	x	coq-TImp-x_3a_124
def	0	T	coq-TImp-T_3a_125
def	0	Gamma	coq-TImp-Gamma_3a_126
ref	0	bound_to	#coq-TImp-bound_to
ref	0	Gamma	#coq-TImp-Gamma_3a_126
ref	0	x	#coq-TImp-x_3a_124
ref	0	T	#coq-TImp-T_3a_125
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	has_type	@TImp
ref	0	Gamma	#coq-TImp-Gamma_3a_126
ref	0	EVar	#coq-TImp-EVar
ref	0	x	#coq-TImp-x_3a_124
ref	0	T	#coq-TImp-T_3a_125
ref	0	TypePlayground1	#coq-TImp-TypePlayground1
"#

/-- Links of the Coq block `(links := 27)`. -/
def b27 : String := r#"
def	0	gen_typed_evar	coq-TImp-gen_typed_evar
def	0	Gamma	coq-TImp-Gamma_3a_127
ref	0	context	#coq-TImp-context
def	0	T	coq-TImp-T_3a_128
ref	0	ty	#coq-TImp-ty
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	exp	#coq-TImp-exp
def	0	x	coq-TImp-x_3a_129
ref	0	gen_typed_id_from_context	#coq-TImp-gen_typed_id_from_context
ref	0	Gamma	#coq-TImp-Gamma_3a_127
ref	0	T	#coq-TImp-T_3a_128
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	EVar	#coq-TImp-EVar
ref	0	x	#coq-TImp-x_3a_129
"#

/-- Links of the Coq block `(links := 28)`. -/
def b28 : String := r#"
def	0	TypePlayground2	coq-TImp-TypePlayground2
def	0	has_type	coq-TImp-TypePlayground2_2e_has_type
ref	0	context	#coq-TImp-context
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	exp	#coq-TImp-exp
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	ty	#coq-TImp-ty
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	Ty_Var	coq-TImp-TypePlayground2_2e_Ty_Var
def	0	x	coq-TImp-x_3a_132
def	0	T	coq-TImp-T_3a_133
def	0	Gamma	coq-TImp-Gamma_3a_134
ref	0	bound_to	#coq-TImp-bound_to
ref	0	Gamma	#coq-TImp-Gamma_3a_134
ref	0	x	#coq-TImp-x_3a_132
ref	0	T	#coq-TImp-T_3a_133
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	has_type	@TImp
ref	0	Gamma	#coq-TImp-Gamma_3a_134
ref	0	EVar	#coq-TImp-EVar
ref	0	x	#coq-TImp-x_3a_132
ref	0	T	#coq-TImp-T_3a_133
def	0	Ty_Num	coq-TImp-TypePlayground2_2e_Ty_Num
def	0	Gamma	coq-TImp-Gamma_3a_135
def	0	n	coq-TImp-n_3a_136
ref	0	has_type	@TImp
ref	0	Gamma	#coq-TImp-Gamma_3a_135
ref	0	ENum	#coq-TImp-ENum
ref	0	n	#coq-TImp-n_3a_136
ref	0	TNat	#coq-TImp-TNat
def	0	Ty_True	coq-TImp-TypePlayground2_2e_Ty_True
def	0	Gamma	coq-TImp-Gamma_3a_137
ref	0	has_type	@TImp
ref	0	Gamma	#coq-TImp-Gamma_3a_137
ref	0	ETrue	#coq-TImp-ETrue
ref	0	TBool	#coq-TImp-TBool
def	0	Ty_False	coq-TImp-TypePlayground2_2e_Ty_False
def	0	Gamma	coq-TImp-Gamma_3a_138
ref	0	has_type	@TImp
ref	0	Gamma	#coq-TImp-Gamma_3a_138
ref	0	EFalse	#coq-TImp-EFalse
ref	0	TBool	#coq-TImp-TBool
ref	0	TypePlayground2	#coq-TImp-TypePlayground2
"#

/-- Links of the Coq block `(links := 29)`. -/
def b29 : String := r#"
def	0	base'	coq-TImp-base_27_
def	0	Gamma	coq-TImp-Gamma_3a_139
def	0	T	coq-TImp-T_3a_140
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	exp	#coq-TImp-exp
ref	0	gen_typed_evar	#coq-TImp-gen_typed_evar
ref	0	Gamma	#coq-TImp-Gamma_3a_139
ref	0	T	#coq-TImp-T_3a_140
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	T	#coq-TImp-T_3a_140
ref	0	TNat	#coq-TImp-TNat
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
def	0	n	coq-TImp-n_3a_142
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	ENum	#coq-TImp-ENum
ref	0	n	#coq-TImp-n_3a_142
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	TBool	#coq-TImp-TBool
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	ETrue	#coq-TImp-ETrue
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	EFalse	#coq-TImp-EFalse
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
"#

/-- Links of the Coq block `(links := 30)`. -/
def b30 : String := r#"
def	0	base	coq-TImp-base
def	0	Gamma	coq-TImp-Gamma_3a_143
def	0	T	coq-TImp-T_3a_144
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	gen_typed_evar	#coq-TImp-gen_typed_evar
ref	0	Gamma	#coq-TImp-Gamma_3a_143
ref	0	T	#coq-TImp-T_3a_144
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	T	#coq-TImp-T_3a_144
ref	0	TNat	#coq-TImp-TNat
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
def	0	n	coq-TImp-n_3a_146
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	ENum	#coq-TImp-ENum
ref	0	n	#coq-TImp-n_3a_146
ref	2	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	TBool	#coq-TImp-TBool
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	ETrue	#coq-TImp-ETrue
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	EFalse	#coq-TImp-EFalse
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
def	0	gen_has_type_2	coq-TImp-gen_has_type_2
def	0	Gamma	coq-TImp-Gamma_3a_147
def	0	T	coq-TImp-T_3a_148
ref	0	base	#coq-TImp-base
ref	0	Gamma	#coq-TImp-Gamma_3a_147
ref	0	T	#coq-TImp-T_3a_148
"#

/-- Links of the Coq block `(links := 31)`. -/
def b31 : String := r#"
def	0	TypePlayground3	coq-TImp-TypePlayground3
def	0	has_type	coq-TImp-TypePlayground3_2e_has_type
ref	0	context	#coq-TImp-context
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	exp	#coq-TImp-exp
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	ty	#coq-TImp-ty
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	Ty_Var	coq-TImp-TypePlayground3_2e_Ty_Var
def	0	x	coq-TImp-x_3a_151
def	0	T	coq-TImp-T_3a_152
def	0	Gamma	coq-TImp-Gamma_3a_153
ref	0	bound_to	#coq-TImp-bound_to
ref	0	Gamma	#coq-TImp-Gamma_3a_153
ref	0	x	#coq-TImp-x_3a_151
ref	0	T	#coq-TImp-T_3a_152
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	has_type	@TImp
ref	0	Gamma	#coq-TImp-Gamma_3a_153
ref	0	EVar	#coq-TImp-EVar
ref	0	x	#coq-TImp-x_3a_151
ref	0	T	#coq-TImp-T_3a_152
def	0	Ty_Plus	coq-TImp-TypePlayground3_2e_Ty_Plus
def	0	Gamma	coq-TImp-Gamma_3a_154
def	0	e₁	coq-TImp-e1_3a_155
def	0	e₂	coq-TImp-e2_3a_156
ref	0	has_type	@TImp
ref	0	Gamma	#coq-TImp-Gamma_3a_154
ref	0	e₁	#coq-TImp-e1_3a_155
ref	0	TNat	#coq-TImp-TNat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	has_type	@TImp
ref	0	Gamma	#coq-TImp-Gamma_3a_154
ref	0	e₂	#coq-TImp-e2_3a_156
ref	0	TNat	#coq-TImp-TNat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	has_type	@TImp
ref	0	Gamma	#coq-TImp-Gamma_3a_154
ref	0	EPlus	#coq-TImp-EPlus
ref	0	e₁	#coq-TImp-e1_3a_155
ref	0	e₂	#coq-TImp-e2_3a_156
ref	0	TNat	#coq-TImp-TNat
ref	0	TypePlayground3	#coq-TImp-TypePlayground3
"#

/-- Links of the Coq block `(links := 32)`. -/
def b32 : String := r#"
def	0	gen_has_type_3	coq-TImp-gen_has_type_3
def	0	size	coq-TImp-size_3a_157
def	0	Gamma	coq-TImp-Gamma_3a_158
def	0	T	coq-TImp-T_3a_159
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	exp	#coq-TImp-exp
ref	0	size	#coq-TImp-size_3a_157
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
ref	0	gen_typed_evar	#coq-TImp-gen_typed_evar
ref	0	Gamma	#coq-TImp-Gamma_3a_158
ref	0	T	#coq-TImp-T_3a_159
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	gen_typed_evar	#coq-TImp-gen_typed_evar
ref	0	Gamma	#coq-TImp-Gamma_3a_158
ref	0	T	#coq-TImp-T_3a_159
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	T	#coq-TImp-T_3a_159
ref	0	TNat	#coq-TImp-TNat
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	size	#coq-TImp-size_3a_157
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
def	0	e₁	coq-TImp-e1_3a_163
ref	0	gen_has_type_3	@TImp
ref	0	Gamma	#coq-TImp-Gamma_3a_158
ref	0	TNat	#coq-TImp-TNat
def	0	e₂	coq-TImp-e2_3a_164
ref	0	gen_has_type_3	@TImp
ref	0	Gamma	#coq-TImp-Gamma_3a_158
ref	0	TNat	#coq-TImp-TNat
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	EPlus	#coq-TImp-EPlus
ref	0	e₁	#coq-TImp-e1_3a_163
ref	0	e₂	#coq-TImp-e2_3a_164
ref	2	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
"#

/-- Links of the Coq block `(links := 33)`. -/
def b33 : String := r#"
def	0	gen_exp_typed_sized	coq-TImp-gen_exp_typed_sized
def	0	size	coq-TImp-size_3a_165
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	Gamma	coq-TImp-Gamma_3a_166
ref	0	context	#coq-TImp-context
def	0	T	coq-TImp-T_3a_167
ref	0	ty	#coq-TImp-ty
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	exp	#coq-TImp-exp
def	0	base	coq-TImp-base_3a_169
ref	0	base	#coq-TImp-base
ref	0	Gamma	#coq-TImp-Gamma_3a_166
ref	0	T	#coq-TImp-T_3a_167
def	0	recs	coq-TImp-recs_3a_185
def	0	size'	coq-TImp-size_27__3a_170
ref	0	T	#coq-TImp-T_3a_167
ref	0	TNat	#coq-TImp-TNat
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	size	#coq-TImp-size_3a_165
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
def	0	e₁	coq-TImp-e1_3a_172
ref	0	gen_exp_typed_sized	@TImp
ref	0	size'	#coq-TImp-size_27__3a_170
ref	0	Gamma	#coq-TImp-Gamma_3a_166
ref	0	TNat	#coq-TImp-TNat
def	0	e₂	coq-TImp-e2_3a_173
ref	0	gen_exp_typed_sized	@TImp
ref	0	size'	#coq-TImp-size_27__3a_170
ref	0	Gamma	#coq-TImp-Gamma_3a_166
ref	0	TNat	#coq-TImp-TNat
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	EPlus	#coq-TImp-EPlus
ref	0	e₁	#coq-TImp-e1_3a_172
ref	0	e₂	#coq-TImp-e2_3a_173
ref	2	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	size	#coq-TImp-size_3a_165
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
def	0	e₁	coq-TImp-e1_3a_174
ref	0	gen_exp_typed_sized	@TImp
ref	0	size'	#coq-TImp-size_27__3a_170
ref	0	Gamma	#coq-TImp-Gamma_3a_166
ref	0	TNat	#coq-TImp-TNat
def	0	e₂	coq-TImp-e2_3a_175
ref	0	gen_exp_typed_sized	@TImp
ref	0	size'	#coq-TImp-size_27__3a_170
ref	0	Gamma	#coq-TImp-Gamma_3a_166
ref	0	TNat	#coq-TImp-TNat
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	EMinus	#coq-TImp-EMinus
ref	0	e₁	#coq-TImp-e1_3a_174
ref	0	e₂	#coq-TImp-e2_3a_175
ref	2	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	size	#coq-TImp-size_3a_165
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
def	0	e₁	coq-TImp-e1_3a_176
ref	0	gen_exp_typed_sized	@TImp
ref	0	size'	#coq-TImp-size_27__3a_170
ref	0	Gamma	#coq-TImp-Gamma_3a_166
ref	0	TNat	#coq-TImp-TNat
def	0	e₂	coq-TImp-e2_3a_177
ref	0	gen_exp_typed_sized	@TImp
ref	0	size'	#coq-TImp-size_27__3a_170
ref	0	Gamma	#coq-TImp-Gamma_3a_166
ref	0	TNat	#coq-TImp-TNat
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	EMult	#coq-TImp-EMult
ref	0	e₁	#coq-TImp-e1_3a_176
ref	0	e₂	#coq-TImp-e2_3a_177
ref	2	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	TBool	#coq-TImp-TBool
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	size	#coq-TImp-size_3a_165
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
def	0	e₁	coq-TImp-e1_3a_178
ref	0	gen_exp_typed_sized	@TImp
ref	0	size'	#coq-TImp-size_27__3a_170
ref	0	Gamma	#coq-TImp-Gamma_3a_166
ref	0	TNat	#coq-TImp-TNat
def	0	e₂	coq-TImp-e2_3a_179
ref	0	gen_exp_typed_sized	@TImp
ref	0	size'	#coq-TImp-size_27__3a_170
ref	0	Gamma	#coq-TImp-Gamma_3a_166
ref	0	TNat	#coq-TImp-TNat
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	EEq	#coq-TImp-EEq
ref	0	e₁	#coq-TImp-e1_3a_178
ref	0	e₂	#coq-TImp-e2_3a_179
ref	2	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	size	#coq-TImp-size_3a_165
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
def	0	e₁	coq-TImp-e1_3a_180
ref	0	gen_exp_typed_sized	@TImp
ref	0	size'	#coq-TImp-size_27__3a_170
ref	0	Gamma	#coq-TImp-Gamma_3a_166
ref	0	TNat	#coq-TImp-TNat
def	0	e₂	coq-TImp-e2_3a_181
ref	0	gen_exp_typed_sized	@TImp
ref	0	size'	#coq-TImp-size_27__3a_170
ref	0	Gamma	#coq-TImp-Gamma_3a_166
ref	0	TNat	#coq-TImp-TNat
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	ELe	#coq-TImp-ELe
ref	0	e₁	#coq-TImp-e1_3a_180
ref	0	e₂	#coq-TImp-e2_3a_181
ref	2	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	size	#coq-TImp-size_3a_165
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
def	0	e₁	coq-TImp-e1_3a_182
ref	0	gen_exp_typed_sized	@TImp
ref	0	size'	#coq-TImp-size_27__3a_170
ref	0	Gamma	#coq-TImp-Gamma_3a_166
ref	0	TBool	#coq-TImp-TBool
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	ENot	#coq-TImp-ENot
ref	0	e₁	#coq-TImp-e1_3a_182
ref	2	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	size	#coq-TImp-size_3a_165
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
def	0	e₁	coq-TImp-e1_3a_183
ref	0	gen_exp_typed_sized	@TImp
ref	0	size'	#coq-TImp-size_27__3a_170
ref	0	Gamma	#coq-TImp-Gamma_3a_166
ref	0	TBool	#coq-TImp-TBool
def	0	e₂	coq-TImp-e2_3a_184
ref	0	gen_exp_typed_sized	@TImp
ref	0	size'	#coq-TImp-size_27__3a_170
ref	0	Gamma	#coq-TImp-Gamma_3a_166
ref	0	TBool	#coq-TImp-TBool
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	EAnd	#coq-TImp-EAnd
ref	0	e₁	#coq-TImp-e1_3a_183
ref	0	e₂	#coq-TImp-e2_3a_184
ref	2	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	size	#coq-TImp-size_3a_165
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
ref	0	base	#coq-TImp-base_3a_169
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	base	#coq-TImp-base_3a_169
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	recs	#coq-TImp-recs_3a_185
"#

/-- Links of the Coq block `(links := 34)`. -/
def b34 : String := r#"
def	0	gen_typed_has_type	coq-TImp-gen_typed_has_type
def	0	num_vars	coq-TImp-num_vars_3a_187
def	0	top_level_size	coq-TImp-top_level_size_3a_188
ref	0	gen_context	#coq-TImp-gen_context
ref	0	num_vars	#coq-TImp-num_vars_3a_187
def	0	Gamma	coq-TImp-Gamma_3a_189
def	0	T	coq-TImp-T_3a_190
ref	0	gen_exp_typed_sized	#coq-TImp-gen_exp_typed_sized
ref	0	top_level_size	#coq-TImp-top_level_size_3a_188
ref	0	Gamma	#coq-TImp-Gamma_3a_189
ref	0	T	#coq-TImp-T_3a_190
def	0	me	coq-TImp-me_3a_191
ref	0	me	#coq-TImp-me_3a_191
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	has_type	#coq-TImp-has_type
ref	0	Gamma	#coq-TImp-Gamma_3a_189
ref	0	T	#coq-TImp-T_3a_190
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
"#

/-- Links of the Coq block `(links := 35)`. -/
def b35 : String := r#"
def	0	value	coq-TImp-value
def	0	VNat	coq-TImp-VNat
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	value	@TImp
def	0	VBool	coq-TImp-VBool
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	value	@TImp
"#

/-- Links of the Coq block `(links := 36)`. -/
def b36 : String := r#"
def	0	has_type_value	coq-TImp-has_type_value
ref	0	value	#coq-TImp-value
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	ty	#coq-TImp-ty
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	TyVNat	coq-TImp-TyVNat
def	0	n	coq-TImp-n_3a_200
ref	0	has_type_value	@TImp
ref	0	VNat	#coq-TImp-VNat
ref	0	n	#coq-TImp-n_3a_200
ref	0	TNat	#coq-TImp-TNat
def	0	TyVBool	coq-TImp-TyVBool
def	0	b	coq-TImp-b_3a_201
ref	0	has_type_value	@TImp
ref	0	VBool	#coq-TImp-VBool
ref	0	b	#coq-TImp-b_3a_201
ref	0	TBool	#coq-TImp-TBool
def	0	dec_has_type_value	coq-TImp-dec_has_type_value
def	0	v	coq-TImp-v_3a_202
def	0	T	coq-TImp-T_3a_203
ref	0	has_type_value	#coq-TImp-has_type_value
ref	0	v	#coq-TImp-v_3a_202
ref	0	T	#coq-TImp-T_3a_203
ref	0	ssrbool.decidable	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.ssr.ssrbool.html#decidable
def	0	gen_typed_value	coq-TImp-gen_typed_value
def	0	T	coq-TImp-T_3a_204
ref	0	ty	#coq-TImp-ty
ref	0	value	#coq-TImp-value
ref	0	T	#coq-TImp-T_3a_204
ref	0	TNat	#coq-TImp-TNat
def	0	n	coq-TImp-n_3a_206
ref	0	VNat	#coq-TImp-VNat
ref	0	n	#coq-TImp-n_3a_206
ref	0	TBool	#coq-TImp-TBool
def	0	b	coq-TImp-b_3a_207
ref	0	VBool	#coq-TImp-VBool
ref	0	b	#coq-TImp-b_3a_207
"#

/-- Links of the Coq block `(links := 37)`. -/
def b37 : String := r#"
def	0	state	coq-TImp-state
ref	0	Map	#coq-TImp-Map
ref	0	value	#coq-TImp-value
"#

/-- Links of the Coq block `(links := 38)`. -/
def b38 : String := r#"
def	0	well_typed_state	coq-TImp-well_typed_state
ref	0	context	#coq-TImp-context
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	state	#coq-TImp-state
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	TS_Empty	coq-TImp-TS_Empty
ref	0	well_typed_state	@TImp
ref	0	map_empty	#coq-TImp-map_empty
ref	0	map_empty	#coq-TImp-map_empty
def	0	TS_Elem	coq-TImp-TS_Elem
def	0	x	coq-TImp-x_3a_210
def	0	v	coq-TImp-v_3a_211
def	0	T	coq-TImp-T_3a_212
def	0	st	coq-TImp-st_3a_213
def	0	Gamma	coq-TImp-Gamma_3a_214
ref	0	has_type_value	#coq-TImp-has_type_value
ref	0	v	#coq-TImp-v_3a_211
ref	0	T	#coq-TImp-T_3a_212
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	well_typed_state	@TImp
ref	0	Gamma	#coq-TImp-Gamma_3a_214
ref	0	st	#coq-TImp-st_3a_213
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	well_typed_state	@TImp
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	x	#coq-TImp-x_3a_210
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	T	#coq-TImp-T_3a_212
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	Gamma	#coq-TImp-Gamma_3a_214
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	x	#coq-TImp-x_3a_210
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	v	#coq-TImp-v_3a_211
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	st	#coq-TImp-st_3a_213
def	0	dec_well_typed_state	coq-TImp-dec_well_typed_state
def	0	Gamma	coq-TImp-Gamma_3a_215
def	0	st	coq-TImp-st_3a_216
ref	0	well_typed_state	#coq-TImp-well_typed_state
ref	0	Gamma	#coq-TImp-Gamma_3a_215
ref	0	st	#coq-TImp-st_3a_216
ref	0	ssrbool.decidable	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.ssr.ssrbool.html#decidable
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	dec_has_type_value	#coq-TImp-dec_has_type_value
"#

/-- Links of the Coq block `(links := 39)`. -/
def b39 : String := r#"
def	0	gen_well_typed_state	coq-TImp-gen_well_typed_state
def	0	Gamma	coq-TImp-Gamma_3a_217
ref	0	context	#coq-TImp-context
ref	0	state	#coq-TImp-state
ref	0	List.map	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#map
def	1	(	coq-TImp-pat_3a_220
def	0	x	coq-TImp-x_3a_219
def	0	T	coq-TImp-T_3a_218
def	0	v	coq-TImp-v_3a_221
ref	0	gen_typed_value	#coq-TImp-gen_typed_value
ref	0	T	#coq-TImp-T_3a_218
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	x	#coq-TImp-x_3a_219
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	v	#coq-TImp-v_3a_221
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	Gamma	#coq-TImp-Gamma_3a_217
"#

/-- Links of the Coq block `(links := 40)`. -/
def b40 : String := r#"
def	0	eval	coq-TImp-eval
def	0	st	coq-TImp-st_3a_222
ref	0	state	#coq-TImp-state
def	0	e	coq-TImp-e_3a_223
ref	0	exp	#coq-TImp-exp
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	value	#coq-TImp-value
ref	0	e	#coq-TImp-e_3a_223
ref	0	EVar	#coq-TImp-EVar
ref	0	map_get	#coq-TImp-map_get
ref	0	st	#coq-TImp-st_3a_222
ref	0	ENum	#coq-TImp-ENum
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	VNat	#coq-TImp-VNat
ref	0	EPlus	#coq-TImp-EPlus
ref	0	eval	@TImp
ref	0	st	#coq-TImp-st_3a_222
ref	0	eval	@TImp
ref	0	st	#coq-TImp-st_3a_222
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	VNat	#coq-TImp-VNat
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	VNat	#coq-TImp-VNat
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	VNat	#coq-TImp-VNat
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	EMinus	#coq-TImp-EMinus
ref	0	eval	@TImp
ref	0	st	#coq-TImp-st_3a_222
ref	0	eval	@TImp
ref	0	st	#coq-TImp-st_3a_222
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	VNat	#coq-TImp-VNat
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	VNat	#coq-TImp-VNat
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	VNat	#coq-TImp-VNat
ref	0	-	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'-'_x
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	EMult	#coq-TImp-EMult
ref	0	eval	@TImp
ref	0	st	#coq-TImp-st_3a_222
ref	0	eval	@TImp
ref	0	st	#coq-TImp-st_3a_222
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	VNat	#coq-TImp-VNat
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	VNat	#coq-TImp-VNat
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	VNat	#coq-TImp-VNat
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	ETrue	#coq-TImp-ETrue
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	VBool	#coq-TImp-VBool
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	EFalse	#coq-TImp-EFalse
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	VBool	#coq-TImp-VBool
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
ref	0	EEq	#coq-TImp-EEq
ref	0	eval	@TImp
ref	0	st	#coq-TImp-st_3a_222
ref	0	eval	@TImp
ref	0	st	#coq-TImp-st_3a_222
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	VNat	#coq-TImp-VNat
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	VNat	#coq-TImp-VNat
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	VBool	#coq-TImp-VBool
ref	0	=?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	ELe	#coq-TImp-ELe
ref	0	eval	@TImp
ref	0	st	#coq-TImp-st_3a_222
ref	0	eval	@TImp
ref	0	st	#coq-TImp-st_3a_222
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	VNat	#coq-TImp-VNat
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	VNat	#coq-TImp-VNat
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	VBool	#coq-TImp-VBool
ref	0	<?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#6b7621b45fff0af5e2b2cbb2bc2d4e1d
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	ENot	#coq-TImp-ENot
ref	0	eval	@TImp
ref	0	st	#coq-TImp-st_3a_222
ref	0	e	#coq-TImp-e_3a_223
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	VBool	#coq-TImp-VBool
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	VBool	#coq-TImp-VBool
ref	0	negb	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#negb
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	EAnd	#coq-TImp-EAnd
ref	0	eval	@TImp
ref	0	st	#coq-TImp-st_3a_222
ref	0	eval	@TImp
ref	0	st	#coq-TImp-st_3a_222
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	VBool	#coq-TImp-VBool
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	VNat	#coq-TImp-VNat
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	VBool	#coq-TImp-VBool
ref	0	negb	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#negb
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
"#

/-- Links of the Coq block `(links := 41)`. -/
def b41 : String := r#"
def	0	isNone	coq-TImp-isNone
def	0	A	coq-TImp-A_3a_226
def	0	m	coq-TImp-m_3a_227
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	A	#coq-TImp-A_3a_226
ref	0	m	#coq-TImp-m_3a_227
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
def	0	expression_soundness	coq-TImp-expression_soundness
def	0	Gamma	coq-TImp-Gamma_3a_229
def	0	st	coq-TImp-st_3a_230
def	0	e	coq-TImp-e_3a_231
def	0	T	coq-TImp-T_3a_232
ref	0	well_typed_state	#coq-TImp-well_typed_state
ref	0	Gamma	#coq-TImp-Gamma_3a_229
ref	0	st	#coq-TImp-st_3a_230
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Gamma	#coq-TImp-Gamma_3a_229
ref	0	|⊢	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	e	#coq-TImp-e_3a_231
ref	0	\	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	IN	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	T	#coq-TImp-T_3a_232
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	isNone	#coq-TImp-isNone
ref	0	eval	#coq-TImp-eval
ref	0	st	#coq-TImp-st_3a_230
ref	0	e	#coq-TImp-e_3a_231
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
"#

/-- Links of the Coq block `(links := 42)`. -/
def b42 : String := r#"
def	0	expression_soundness_exec	coq-TImp-expression_soundness_exec
def	0	num_vars	coq-TImp-num_vars_3a_235
def	0	top_level_size	coq-TImp-top_level_size_3a_236
ref	0	gen_context	#coq-TImp-gen_context
ref	0	num_vars	#coq-TImp-num_vars_3a_235
def	0	Gamma	coq-TImp-Gamma_3a_237
ref	0	gen_well_typed_state	#coq-TImp-gen_well_typed_state
ref	0	Gamma	#coq-TImp-Gamma_3a_237
def	0	st	coq-TImp-st_3a_238
def	0	T	coq-TImp-T_3a_239
ref	0	gen_exp_typed_sized	#coq-TImp-gen_exp_typed_sized
ref	0	Gamma	#coq-TImp-Gamma_3a_237
ref	0	T	#coq-TImp-T_3a_239
def	0	me	coq-TImp-me_3a_240
ref	0	me	#coq-TImp-me_3a_240
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	negb	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#negb
ref	0	isNone	#coq-TImp-isNone
ref	0	eval	#coq-TImp-eval
ref	0	st	#coq-TImp-st_3a_238
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
"#

/-- Links of the Coq block `(links := 43)`. -/
def b43 : String := r#"
def	0	expression_soundness_exec_firstshrink	coq-TImp-expression_soundness_exec_firstshrink
def	0	num_vars	coq-TImp-num_vars_3a_260
def	0	top_level_size	coq-TImp-top_level_size_3a_261
ref	0	gen_context	#coq-TImp-gen_context
ref	0	num_vars	#coq-TImp-num_vars_3a_260
def	0	Gamma	coq-TImp-Gamma_3a_262
ref	0	gen_well_typed_state	#coq-TImp-gen_well_typed_state
ref	0	Gamma	#coq-TImp-Gamma_3a_262
def	0	st	coq-TImp-st_3a_263
def	0	T	coq-TImp-T_3a_264
ref	0	gen_exp_typed_sized	#coq-TImp-gen_exp_typed_sized
ref	0	Gamma	#coq-TImp-Gamma_3a_262
ref	0	T	#coq-TImp-T_3a_264
def	0	me	coq-TImp-me_3a_265
ref	0	me	#coq-TImp-me_3a_265
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	negb	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#negb
ref	0	isNone	#coq-TImp-isNone
ref	0	eval	#coq-TImp-eval
ref	0	st	#coq-TImp-st_3a_263
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
"#

/-- Links of the Coq block `(links := 44)`. -/
def b44 : String := r#"
def	0	shrink_base	coq-TImp-shrink_base
def	0	e	coq-TImp-e_3a_267
ref	0	exp	#coq-TImp-exp
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	exp	#coq-TImp-exp
ref	0	e	#coq-TImp-e_3a_267
ref	0	ENum	#coq-TImp-ENum
ref	0	map	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#map
ref	0	ENum	#coq-TImp-ENum
ref	0	ETrue	#coq-TImp-ETrue
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	EFalse	#coq-TImp-EFalse
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	ETrue	#coq-TImp-ETrue
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
"#

/-- Links of the Coq block `(links := 45)`. -/
def b45 : String := r#"
def	0	shrink_evar	coq-TImp-shrink_evar
def	0	T	coq-TImp-T_3a_269
ref	0	ty	#coq-TImp-ty
def	0	e	coq-TImp-e_3a_270
ref	0	exp	#coq-TImp-exp
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	exp	#coq-TImp-exp
ref	0	e	#coq-TImp-e_3a_270
ref	0	EVar	#coq-TImp-EVar
ref	0	T	#coq-TImp-T_3a_269
ref	0	TNat	#coq-TImp-TNat
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	ENum	#coq-TImp-ENum
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	TBool	#coq-TImp-TBool
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	ETrue	#coq-TImp-ETrue
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	EFalse	#coq-TImp-EFalse
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
"#

/-- Links of the Coq block `(links := 46)`. -/
def b46 : String := r#"
def	0	shrink_rec	coq-TImp-shrink_rec
def	0	T	coq-TImp-T_3a_273
ref	0	ty	#coq-TImp-ty
def	0	e	coq-TImp-e_3a_274
ref	0	exp	#coq-TImp-exp
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	exp	#coq-TImp-exp
ref	0	e	#coq-TImp-e_3a_274
ref	0	EPlus	#coq-TImp-EPlus
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	List.map	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#map
def	0	e₁'	coq-TImp-e1_27__3a_277
ref	0	EPlus	#coq-TImp-EPlus
ref	0	e₁'	#coq-TImp-e1_27__3a_277
ref	0	shrink_rec	@TImp
ref	0	T	#coq-TImp-T_3a_273
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	List.map	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#map
def	0	e₂'	coq-TImp-e2_27__3a_278
ref	0	EPlus	#coq-TImp-EPlus
ref	0	e₂'	#coq-TImp-e2_27__3a_278
ref	0	shrink_rec	@TImp
ref	0	T	#coq-TImp-T_3a_273
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	EEq	#coq-TImp-EEq
ref	0	ETrue	#coq-TImp-ETrue
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	EFalse	#coq-TImp-EFalse
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	List.map	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#map
def	0	e₁'	coq-TImp-e1_27__3a_279
ref	0	EEq	#coq-TImp-EEq
ref	0	e₁'	#coq-TImp-e1_27__3a_279
ref	0	shrink_rec	@TImp
ref	0	TNat	#coq-TImp-TNat
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	List.map	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#map
def	0	e₂'	coq-TImp-e2_27__3a_280
ref	0	EEq	#coq-TImp-EEq
ref	0	e₂'	#coq-TImp-e2_27__3a_280
ref	0	shrink_rec	@TImp
ref	0	TNat	#coq-TImp-TNat
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
"#

/-- Links of the Coq block `(links := 47)`. -/
def b47 : String := r#"
def	0	shrink_exp_typed	coq-TImp-shrink_exp_typed
def	0	T	coq-TImp-T_3a_281
ref	0	ty	#coq-TImp-ty
def	0	e	coq-TImp-e_3a_282
ref	0	exp	#coq-TImp-exp
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	exp	#coq-TImp-exp
ref	0	e	#coq-TImp-e_3a_282
ref	0	EVar	#coq-TImp-EVar
ref	0	T	#coq-TImp-T_3a_281
ref	0	TNat	#coq-TImp-TNat
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	ENum	#coq-TImp-ENum
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	TBool	#coq-TImp-TBool
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	ETrue	#coq-TImp-ETrue
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	EFalse	#coq-TImp-EFalse
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	ENum	#coq-TImp-ENum
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	ETrue	#coq-TImp-ETrue
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	EFalse	#coq-TImp-EFalse
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	ETrue	#coq-TImp-ETrue
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	EPlus	#coq-TImp-EPlus
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	List.map	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#map
def	0	e₁'	coq-TImp-e1_27__3a_286
ref	0	EPlus	#coq-TImp-EPlus
ref	0	e₁'	#coq-TImp-e1_27__3a_286
ref	0	shrink_exp_typed	@TImp
ref	0	T	#coq-TImp-T_3a_281
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	List.map	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#map
def	0	e₂'	coq-TImp-e2_27__3a_287
ref	0	EPlus	#coq-TImp-EPlus
ref	0	e₂'	#coq-TImp-e2_27__3a_287
ref	0	shrink_exp_typed	@TImp
ref	0	T	#coq-TImp-T_3a_281
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	EMinus	#coq-TImp-EMinus
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	EPlus	#coq-TImp-EPlus
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	List.map	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#map
def	0	e₁'	coq-TImp-e1_27__3a_288
ref	0	EMinus	#coq-TImp-EMinus
ref	0	e₁'	#coq-TImp-e1_27__3a_288
ref	0	shrink_exp_typed	@TImp
ref	0	T	#coq-TImp-T_3a_281
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	List.map	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#map
def	0	e₂'	coq-TImp-e2_27__3a_289
ref	0	EMinus	#coq-TImp-EMinus
ref	0	e₂'	#coq-TImp-e2_27__3a_289
ref	0	shrink_exp_typed	@TImp
ref	0	T	#coq-TImp-T_3a_281
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	EMult	#coq-TImp-EMult
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	EPlus	#coq-TImp-EPlus
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	List.map	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#map
def	0	e₁'	coq-TImp-e1_27__3a_290
ref	0	EMult	#coq-TImp-EMult
ref	0	e₁'	#coq-TImp-e1_27__3a_290
ref	0	shrink_exp_typed	@TImp
ref	0	T	#coq-TImp-T_3a_281
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	List.map	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#map
def	0	e₂'	coq-TImp-e2_27__3a_291
ref	0	EMult	#coq-TImp-EMult
ref	0	e₂'	#coq-TImp-e2_27__3a_291
ref	0	shrink_exp_typed	@TImp
ref	0	T	#coq-TImp-T_3a_281
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	EEq	#coq-TImp-EEq
ref	0	ETrue	#coq-TImp-ETrue
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	EFalse	#coq-TImp-EFalse
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	List.map	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#map
def	0	e₁'	coq-TImp-e1_27__3a_292
ref	0	EEq	#coq-TImp-EEq
ref	0	e₁'	#coq-TImp-e1_27__3a_292
ref	0	shrink_exp_typed	@TImp
ref	0	TNat	#coq-TImp-TNat
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	List.map	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#map
def	0	e₂'	coq-TImp-e2_27__3a_293
ref	0	EEq	#coq-TImp-EEq
ref	0	e₂'	#coq-TImp-e2_27__3a_293
ref	0	shrink_exp_typed	@TImp
ref	0	TNat	#coq-TImp-TNat
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	ELe	#coq-TImp-ELe
ref	0	ETrue	#coq-TImp-ETrue
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	EFalse	#coq-TImp-EFalse
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	EEq	#coq-TImp-EEq
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	List.map	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#map
def	0	e₁'	coq-TImp-e1_27__3a_294
ref	0	ELe	#coq-TImp-ELe
ref	0	e₁'	#coq-TImp-e1_27__3a_294
ref	0	shrink_exp_typed	@TImp
ref	0	TNat	#coq-TImp-TNat
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	List.map	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#map
def	0	e₂'	coq-TImp-e2_27__3a_295
ref	0	ELe	#coq-TImp-ELe
ref	0	e₂'	#coq-TImp-e2_27__3a_295
ref	0	shrink_exp_typed	@TImp
ref	0	TNat	#coq-TImp-TNat
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	ENot	#coq-TImp-ENot
ref	0	ETrue	#coq-TImp-ETrue
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	EFalse	#coq-TImp-EFalse
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	e	#coq-TImp-e_3a_282
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	List.map	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#map
ref	0	ENot	#coq-TImp-ENot
ref	0	shrink_exp_typed	@TImp
ref	0	T	#coq-TImp-T_3a_281
ref	0	e	#coq-TImp-e_3a_282
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	EAnd	#coq-TImp-EAnd
ref	0	ETrue	#coq-TImp-ETrue
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	EFalse	#coq-TImp-EFalse
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	List.map	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#map
def	0	e₁'	coq-TImp-e1_27__3a_296
ref	0	EAnd	#coq-TImp-EAnd
ref	0	e₁'	#coq-TImp-e1_27__3a_296
ref	0	shrink_exp_typed	@TImp
ref	0	TBool	#coq-TImp-TBool
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	List.map	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#map
def	0	e₂'	coq-TImp-e2_27__3a_297
ref	0	EAnd	#coq-TImp-EAnd
ref	0	e₂'	#coq-TImp-e2_27__3a_297
ref	0	shrink_exp_typed	@TImp
ref	0	TBool	#coq-TImp-TBool
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
"#

/-- Links of the Coq block `(links := 48)`. -/
def b48 : String := r#"
def	0	shrink_typed_has_type	coq-TImp-shrink_typed_has_type
def	0	num_vars	coq-TImp-num_vars_3a_298
def	0	top_level_size	coq-TImp-top_level_size_3a_299
ref	0	gen_context	#coq-TImp-gen_context
ref	0	num_vars	#coq-TImp-num_vars_3a_298
def	0	Gamma	coq-TImp-Gamma_3a_300
def	0	T	coq-TImp-T_3a_301
ref	0	gen_exp_typed_sized	#coq-TImp-gen_exp_typed_sized
ref	0	top_level_size	#coq-TImp-top_level_size_3a_299
ref	0	Gamma	#coq-TImp-Gamma_3a_300
ref	0	T	#coq-TImp-T_3a_301
def	0	me	coq-TImp-me_3a_302
ref	0	me	#coq-TImp-me_3a_302
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	List.forallb	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#forallb
def	0	e'	coq-TImp-e_27__3a_304
ref	0	has_type	#coq-TImp-has_type
ref	0	Gamma	#coq-TImp-Gamma_3a_300
ref	0	e'	#coq-TImp-e_27__3a_304
ref	0	T	#coq-TImp-T_3a_301
ref	0	shrink_exp_typed	#coq-TImp-shrink_exp_typed
ref	0	T	#coq-TImp-T_3a_301
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
"#

/-- Links of the Coq block `(links := 49)`. -/
def b49 : String := r#"
def	0	lift_shrink	coq-TImp-lift_shrink
def	0	A	coq-TImp-A_3a_305
def	0	shr	coq-TImp-shr_3a_306
ref	0	A	#coq-TImp-A_3a_305
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	A	#coq-TImp-A_3a_305
def	0	m	coq-TImp-m_3a_307
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	A	#coq-TImp-A_3a_305
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	A	#coq-TImp-A_3a_305
ref	0	m	#coq-TImp-m_3a_307
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	List.map	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#map
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	shr	#coq-TImp-shr_3a_306
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
"#

/-- Links of the Coq block `(links := 50)`. -/
def b50 : String := r#"
def	0	expression_soundness_exec'	coq-TImp-expression_soundness_exec_27_
def	0	num_vars	coq-TImp-num_vars_3a_309
def	0	top_level_size	coq-TImp-top_level_size_3a_310
ref	0	gen_context	#coq-TImp-gen_context
ref	0	num_vars	#coq-TImp-num_vars_3a_309
def	0	Gamma	coq-TImp-Gamma_3a_311
ref	0	gen_well_typed_state	#coq-TImp-gen_well_typed_state
ref	0	Gamma	#coq-TImp-Gamma_3a_311
def	0	st	coq-TImp-st_3a_312
def	0	T	coq-TImp-T_3a_313
ref	0	gen_exp_typed_sized	#coq-TImp-gen_exp_typed_sized
ref	0	Gamma	#coq-TImp-Gamma_3a_311
ref	0	T	#coq-TImp-T_3a_313
ref	0	lift_shrink	#coq-TImp-lift_shrink
ref	0	shrink_exp_typed	#coq-TImp-shrink_exp_typed
ref	0	T	#coq-TImp-T_3a_313
def	0	me	coq-TImp-me_3a_314
ref	0	me	#coq-TImp-me_3a_314
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	negb	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#negb
ref	0	isNone	#coq-TImp-isNone
ref	0	eval	#coq-TImp-eval
ref	0	st	#coq-TImp-st_3a_312
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
"#

/-- Links of the Coq block `(links := 51)`. -/
def b51 : String := r#"
def	0	com	coq-TImp-com
def	0	CSkip	coq-TImp-CSkip
ref	0	com	@TImp
def	0	CAsgn	coq-TImp-CAsgn
ref	0	id	#coq-TImp-id
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	exp	#coq-TImp-exp
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	com	@TImp
def	0	CSeq	coq-TImp-CSeq
ref	0	com	@TImp
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	com	@TImp
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	com	@TImp
def	0	CIf	coq-TImp-CIf
ref	0	exp	#coq-TImp-exp
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	com	@TImp
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	com	@TImp
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	com	@TImp
def	0	CWhile	coq-TImp-CWhile
ref	0	exp	#coq-TImp-exp
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	com	@TImp
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	com	@TImp
def	0	"	coq-TImp-_3a__3a__3a__27_SKIP_27_
ref	0	CSkip	#coq-TImp-CSkip
def	0	"	coq-TImp-5933240a375ec1f6ff7b078b42ad6e3a
ref	0	CAsgn	#coq-TImp-CAsgn
def	0	"	coq-TImp-7a20c404c24d8543a5cb85592f14b8ed
ref	0	CSeq	#coq-TImp-CSeq
def	0	"	coq-TImp-_3a__3a__3a__27_WHILE_27__x__27_DO_27__x__27_END_27_
ref	0	CWhile	#coq-TImp-CWhile
def	0	"	coq-TImp-_3a__3a__3a__27_TEST_27__x__27_THEN_27__x__27_ELSE_27__x__27_FI_27_
ref	0	CIf	#coq-TImp-CIf
"#

/-- Links of the Coq block `(links := 52)`. -/
def b52 : String := r#"
def	0	well_typed_com	coq-TImp-well_typed_com
ref	0	context	#coq-TImp-context
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	com	#coq-TImp-com
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	TSkip	coq-TImp-TSkip
def	0	Gamma	coq-TImp-Gamma_3a_323
ref	0	well_typed_com	@TImp
ref	0	Gamma	#coq-TImp-Gamma_3a_323
ref	0	CSkip	#coq-TImp-CSkip
def	0	TAsgn	coq-TImp-TAsgn
def	0	Gamma	coq-TImp-Gamma_3a_324
def	0	x	coq-TImp-x_3a_325
def	0	e	coq-TImp-e_3a_326
def	0	T	coq-TImp-T_3a_327
ref	0	bound_to	#coq-TImp-bound_to
ref	0	Gamma	#coq-TImp-Gamma_3a_324
ref	0	x	#coq-TImp-x_3a_325
ref	0	T	#coq-TImp-T_3a_327
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Gamma	#coq-TImp-Gamma_3a_324
ref	0	|⊢	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	e	#coq-TImp-e_3a_326
ref	0	\	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	IN	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	T	#coq-TImp-T_3a_327
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	well_typed_com	@TImp
ref	0	Gamma	#coq-TImp-Gamma_3a_324
ref	0	CAsgn	#coq-TImp-CAsgn
ref	0	x	#coq-TImp-x_3a_325
ref	0	e	#coq-TImp-e_3a_326
def	0	TSeq	coq-TImp-TSeq
def	0	Gamma	coq-TImp-Gamma_3a_328
def	0	c₁	coq-TImp-c1_3a_329
def	0	c₂	coq-TImp-c2_3a_330
ref	0	well_typed_com	@TImp
ref	0	Gamma	#coq-TImp-Gamma_3a_328
ref	0	c₁	#coq-TImp-c1_3a_329
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	well_typed_com	@TImp
ref	0	Gamma	#coq-TImp-Gamma_3a_328
ref	0	c₂	#coq-TImp-c2_3a_330
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	well_typed_com	@TImp
ref	0	Gamma	#coq-TImp-Gamma_3a_328
ref	0	CSeq	#coq-TImp-CSeq
ref	0	c₁	#coq-TImp-c1_3a_329
ref	0	c₂	#coq-TImp-c2_3a_330
def	0	TIf	coq-TImp-TIf
def	0	Gamma	coq-TImp-Gamma_3a_331
def	0	b	coq-TImp-b_3a_332
def	0	c₁	coq-TImp-c1_3a_333
def	0	c₂	coq-TImp-c2_3a_334
ref	0	Gamma	#coq-TImp-Gamma_3a_331
ref	0	|⊢	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	b	#coq-TImp-b_3a_332
ref	0	\	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	IN	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	TBool	#coq-TImp-TBool
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	well_typed_com	@TImp
ref	0	Gamma	#coq-TImp-Gamma_3a_331
ref	0	c₁	#coq-TImp-c1_3a_333
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	well_typed_com	@TImp
ref	0	Gamma	#coq-TImp-Gamma_3a_331
ref	0	c₂	#coq-TImp-c2_3a_334
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	well_typed_com	@TImp
ref	0	Gamma	#coq-TImp-Gamma_3a_331
ref	0	CIf	#coq-TImp-CIf
ref	0	b	#coq-TImp-b_3a_332
ref	0	c₁	#coq-TImp-c1_3a_333
ref	0	c₂	#coq-TImp-c2_3a_334
def	0	TWhile	coq-TImp-TWhile
def	0	Gamma	coq-TImp-Gamma_3a_335
def	0	b	coq-TImp-b_3a_336
def	0	c	coq-TImp-c_3a_337
ref	0	Gamma	#coq-TImp-Gamma_3a_335
ref	0	|⊢	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	b	#coq-TImp-b_3a_336
ref	0	\	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	IN	#coq-TImp-5f71ae0595ded9728b8c49a5971f4d08
ref	0	TBool	#coq-TImp-TBool
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	well_typed_com	@TImp
ref	0	Gamma	#coq-TImp-Gamma_3a_335
ref	0	c	#coq-TImp-c_3a_337
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	well_typed_com	@TImp
ref	0	Gamma	#coq-TImp-Gamma_3a_335
ref	0	CWhile	#coq-TImp-CWhile
ref	0	b	#coq-TImp-b_3a_336
ref	0	c	#coq-TImp-c_3a_337
"#

/-- Links of the Coq block `(links := 53)`. -/
def b53 : String := r#"
def	0	bind_deterministic	coq-TImp-bind_deterministic
def	0	Gamma	coq-TImp-Gamma_3a_338
def	0	x	coq-TImp-x_3a_339
def	0	T₁	coq-TImp-T1_3a_340
def	0	T₂	coq-TImp-T2_3a_341
ref	0	ty	#coq-TImp-ty
ref	0	bound_to	#coq-TImp-bound_to
ref	0	Gamma	#coq-TImp-Gamma_3a_338
ref	0	x	#coq-TImp-x_3a_339
ref	0	T₁	#coq-TImp-T1_3a_340
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	bound_to	#coq-TImp-bound_to
ref	0	Gamma	#coq-TImp-Gamma_3a_338
ref	0	x	#coq-TImp-x_3a_339
ref	0	T₂	#coq-TImp-T2_3a_341
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	T₁	#coq-TImp-T1_3a_340
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	T₂	#coq-TImp-T2_3a_341
def	0	has_type_deterministic	coq-TImp-has_type_deterministic
def	0	Gamma	coq-TImp-Gamma_3a_342
def	0	e	coq-TImp-e_3a_343
def	0	T₁	coq-TImp-T1_3a_344
def	0	T₂	coq-TImp-T2_3a_345
ref	0	ty	#coq-TImp-ty
ref	0	has_type	#coq-TImp-has_type
ref	0	e	#coq-TImp-e_3a_343
ref	0	Gamma	#coq-TImp-Gamma_3a_342
ref	0	T₁	#coq-TImp-T1_3a_344
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	has_type	#coq-TImp-has_type
ref	0	e	#coq-TImp-e_3a_343
ref	0	Gamma	#coq-TImp-Gamma_3a_342
ref	0	T₂	#coq-TImp-T2_3a_345
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	T₁	#coq-TImp-T1_3a_344
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	T₂	#coq-TImp-T2_3a_345
ref	0	bind_deterministic	#coq-TImp-bind_deterministic
ref	0	bound_to	#coq-TImp-bound_to
ref	0	bound_to	#coq-TImp-bound_to
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	bind_deterministic	#coq-TImp-bind_deterministic
ref	0	has_type	#coq-TImp-has_type
ref	0	has_type	#coq-TImp-has_type
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	bind_deterministic	#coq-TImp-bind_deterministic
"#

/-- Links of the Coq block `(links := 54)`. -/
def b54 : String := r#"
def	0	dec_well_typed_com	coq-TImp-dec_well_typed_com
def	0	Gamma	coq-TImp-Gamma_3a_346
ref	0	context	#coq-TImp-context
def	0	c	coq-TImp-c_3a_347
ref	0	com	#coq-TImp-com
ref	0	well_typed_com	#coq-TImp-well_typed_com
ref	0	Gamma	#coq-TImp-Gamma_3a_346
ref	0	c	#coq-TImp-c_3a_347
ref	0	ssrbool.decidable	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.ssr.ssrbool.html#decidable
ref	0	dec_bound_to	#coq-TImp-dec_bound_to
ref	0	TNat	#coq-TImp-TNat
ref	0	dec_has_type	#coq-TImp-dec_has_type
ref	0	TNat	#coq-TImp-TNat
ref	0	dec_bound_to	#coq-TImp-dec_bound_to
ref	0	TBool	#coq-TImp-TBool
ref	0	dec_has_type	#coq-TImp-dec_has_type
ref	0	TBool	#coq-TImp-TBool
ref	0	dec_has_type	#coq-TImp-dec_has_type
ref	0	TBool	#coq-TImp-TBool
ref	0	dec_has_type	#coq-TImp-dec_has_type
ref	0	TBool	#coq-TImp-TBool
"#

/-- Links of the Coq block `(links := 55)`. -/
def b55 : String := r#"
def	0	result	coq-TImp-result
def	0	Success	coq-TImp-Success
ref	0	state	#coq-TImp-state
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	result	@TImp
def	0	Fail	coq-TImp-Fail
ref	0	result	@TImp
def	0	OutOfGas	coq-TImp-OutOfGas
ref	0	result	@TImp
def	0	ceval	coq-TImp-ceval
def	0	fuel	coq-TImp-fuel_3a_350
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	st	coq-TImp-st_3a_351
ref	0	state	#coq-TImp-state
def	0	c	coq-TImp-c_3a_352
ref	0	com	#coq-TImp-com
ref	0	result	#coq-TImp-result
ref	0	fuel	#coq-TImp-fuel_3a_350
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
ref	0	OutOfGas	#coq-TImp-OutOfGas
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	c	#coq-TImp-c_3a_352
ref	0	SKIP	#coq-TImp-_3a__3a__3a__27_SKIP_27_
ref	0	Success	#coq-TImp-Success
ref	0	st	#coq-TImp-st_3a_351
ref	0	::=	#coq-TImp-5933240a375ec1f6ff7b078b42ad6e3a
ref	0	eval	#coq-TImp-eval
ref	0	st	#coq-TImp-st_3a_351
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	Success	#coq-TImp-Success
ref	0	map_set	#coq-TImp-map_set
ref	0	st	#coq-TImp-st_3a_351
ref	0	Fail	#coq-TImp-Fail
ref	0	;;;	#coq-TImp-7a20c404c24d8543a5cb85592f14b8ed
ref	0	ceval	@TImp
ref	0	st	#coq-TImp-st_3a_351
ref	0	Success	#coq-TImp-Success
ref	0	ceval	@TImp
ref	0	Fail	#coq-TImp-Fail
ref	0	TEST	#coq-TImp-_3a__3a__3a__27_TEST_27__x__27_THEN_27__x__27_ELSE_27__x__27_FI_27_
ref	0	THEN	#coq-TImp-_3a__3a__3a__27_TEST_27__x__27_THEN_27__x__27_ELSE_27__x__27_FI_27_
ref	0	ELSE	#coq-TImp-_3a__3a__3a__27_TEST_27__x__27_THEN_27__x__27_ELSE_27__x__27_FI_27_
ref	0	FI	#coq-TImp-_3a__3a__3a__27_TEST_27__x__27_THEN_27__x__27_ELSE_27__x__27_FI_27_
ref	0	eval	#coq-TImp-eval
ref	0	st	#coq-TImp-st_3a_351
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	VBool	#coq-TImp-VBool
ref	0	ceval	@TImp
ref	0	st	#coq-TImp-st_3a_351
ref	0	Fail	#coq-TImp-Fail
ref	0	WHILE	#coq-TImp-_3a__3a__3a__27_WHILE_27__x__27_DO_27__x__27_END_27_
ref	0	DO	#coq-TImp-_3a__3a__3a__27_WHILE_27__x__27_DO_27__x__27_END_27_
ref	0	END	#coq-TImp-_3a__3a__3a__27_WHILE_27__x__27_DO_27__x__27_END_27_
ref	0	eval	#coq-TImp-eval
ref	0	st	#coq-TImp-st_3a_351
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	VBool	#coq-TImp-VBool
ref	0	ceval	@TImp
ref	0	st	#coq-TImp-st_3a_351
ref	0	c	#coq-TImp-c_3a_352
ref	0	;;;	#coq-TImp-7a20c404c24d8543a5cb85592f14b8ed
ref	0	WHILE	#coq-TImp-_3a__3a__3a__27_WHILE_27__x__27_DO_27__x__27_END_27_
ref	0	DO	#coq-TImp-_3a__3a__3a__27_WHILE_27__x__27_DO_27__x__27_END_27_
ref	0	c	#coq-TImp-c_3a_352
ref	0	END	#coq-TImp-_3a__3a__3a__27_WHILE_27__x__27_DO_27__x__27_END_27_
ref	0	Success	#coq-TImp-Success
ref	0	st	#coq-TImp-st_3a_351
ref	0	Fail	#coq-TImp-Fail
def	0	isFail	coq-TImp-isFail
def	0	r	coq-TImp-r_3a_356
ref	0	r	#coq-TImp-r_3a_356
ref	0	Fail	#coq-TImp-Fail
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
"#

/-- Links of the Coq block `(links := 56)`. -/
def b56 : String := r#"
def	0	well_typed_state_never_stuck	coq-TImp-well_typed_state_never_stuck
def	0	Gamma	coq-TImp-Gamma_3a_358
def	0	st	coq-TImp-st_3a_359
ref	0	well_typed_state	#coq-TImp-well_typed_state
ref	0	Gamma	#coq-TImp-Gamma_3a_358
ref	0	st	#coq-TImp-st_3a_359
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	c	coq-TImp-c_3a_360
ref	0	well_typed_com	#coq-TImp-well_typed_com
ref	0	Gamma	#coq-TImp-Gamma_3a_358
ref	0	c	#coq-TImp-c_3a_360
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	fuel	coq-TImp-fuel_3a_361
ref	0	isFail	#coq-TImp-isFail
ref	0	ceval	#coq-TImp-ceval
ref	0	fuel	#coq-TImp-fuel_3a_361
ref	0	st	#coq-TImp-st_3a_359
ref	0	c	#coq-TImp-c_3a_360
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
"#

/-- Links of the Coq block `(links := 57)`. -/
def b57 : String := r#"
def	0	GenSTPlayground	coq-TImp-GenSTPlayground
"#

/-- Links of the Coq block `(links := 58)`. -/
def b58 : String := r#"
def	0	GenSizedSuchThat	coq-TImp-GenSTPlayground_2e_GenSizedSuchThat
def	0	A	coq-TImp-A_3a_407
def	0	P	coq-TImp-P_3a_408
ref	0	A	#coq-TImp-A_3a_407
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	arbitrarySizeST	coq-TImp-GenSTPlayground_2e_arbitrarySizeST
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	A	#coq-TImp-A_3a_407
"#

/-- Links of the Coq block `(links := 59)`. -/
def b59 : String := r#"
def	0	GenSuchThat	coq-TImp-GenSTPlayground_2e_GenSuchThat
def	0	A	coq-TImp-A_3a_411
def	0	P	coq-TImp-P_3a_412
ref	0	A	#coq-TImp-A_3a_411
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	arbitraryST	coq-TImp-GenSTPlayground_2e_arbitraryST
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	A	#coq-TImp-A_3a_411
"#

/-- Links of the Coq block `(links := 60)`. -/
def b60 : String := r#"
def	0	GenSuchThatOfBounded	coq-TImp-GenSTPlayground_2e_GenSuchThatOfBounded
def	0	A	coq-TImp-A_3a_415
def	0	P	coq-TImp-P_3a_416
ref	0	A	#coq-TImp-A_3a_415
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	H	coq-TImp-H_3a_417
ref	0	GenSizedSuchThat	#coq-TImp-GenSTPlayground_2e_GenSizedSuchThat
ref	0	A	#coq-TImp-A_3a_415
ref	0	P	#coq-TImp-P_3a_416
ref	0	GenSuchThat	#coq-TImp-GenSTPlayground_2e_GenSuchThat
ref	0	A	#coq-TImp-A_3a_415
ref	0	P	#coq-TImp-P_3a_416
ref	0	arbitraryST	#coq-TImp-GenSTPlayground_2e_arbitraryST
ref	0	arbitrarySizeST	#coq-TImp-GenSTPlayground_2e_arbitrarySizeST
ref	0	GenSTPlayground	#coq-TImp-GenSTPlayground
"#

/-- Links of the Coq block `(links := 61)`. -/
def b61 : String := r#"
def	0	conditional_prop_example	coq-TImp-conditional_prop_example
def	0	x	coq-TImp-x_3a_418
def	0	y	coq-TImp-y_3a_419
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	x	#coq-TImp-x_3a_418
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y	#coq-TImp-y_3a_419
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x	#coq-TImp-x_3a_418
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y	#coq-TImp-y_3a_419
"#

end QC.TImp.CoqLinks

/-!
The identifier links of the Coq blocks of `VFA.Color`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace VFA.Color.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	List	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#
ref	0	Setoid	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Setoids.Setoid.html#
ref	0	FSets	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.FSets.FSets.html#
ref	0	FMaps	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.FSets.FMaps.html#
ref	0	PArith	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.PArith.PArith.html#
ref	0	Perm	@Perm
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	E	coq-Color-E
ref	0	PositiveOrderedTypeBits	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Structures.OrderedTypeEx.html#PositiveOrderedTypeBits
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	S	coq-Color-S
ref	0	FSetInterface.S	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.FSets.FSetInterface.html#S
ref	0	PositiveSet	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.FSets.FSetPositive.html#PositiveSet
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	M	coq-Color-M
ref	0	FMapInterface.S	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.FSets.FMapInterface.html#S
ref	0	PositiveMap	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.FSets.FMapPositive.html#PositiveMap
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	WF	coq-Color-WF
ref	0	WFacts_fun	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.FSets.FMapFacts.html#WFacts_fun
ref	0	E	#coq-Color-E
ref	0	M	#coq-Color-M
def	0	WP	coq-Color-WP
ref	0	WProperties_fun	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.FSets.FMapFacts.html#WProperties_fun
ref	0	E	#coq-Color-E
ref	0	M	#coq-Color-M
ref	0	E.lt	@Color
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	lt_strict	coq-Color-lt_strict
ref	0	StrictOrder	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Classes.RelationClasses.html#StrictOrder
ref	0	E.lt	@Color
ref	0	M.ME.MO.IsTO.lt_strorder	@Color
def	0	lt_proper	coq-Color-lt_proper
ref	0	Proper	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Classes.Morphisms.html#Proper
ref	0	eq	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#eq
ref	0	==>	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Classes.Morphisms.html#8dc5652698a6e16f72dd37bd17d3b973
ref	0	eq	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#eq
ref	0	==>	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Classes.Morphisms.html#8dc5652698a6e16f72dd37bd17d3b973
ref	0	iff	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#iff
ref	0	E.lt	@Color
ref	0	M.ME.MO.IsTO.lt_compat	@Color
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	Mdomain	coq-Color-Mdomain
def	0	A	coq-Color-A_3a_1
def	0	m	coq-Color-m_3a_2
ref	0	M.t	@Color
ref	0	A	#coq-Color-A_3a_1
ref	0	S.t	@Color
ref	0	M.fold	@Color
def	0	n	coq-Color-n_3a_3
def	0	s	coq-Color-s_3a_4
ref	0	S.add	@Color
ref	0	n	#coq-Color-n_3a_3
ref	0	s	#coq-Color-s_3a_4
ref	0	m	#coq-Color-m_3a_2
ref	0	S.empty	@Color
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	example_map	coq-Color-example_map
ref	0	M.t	@Color
ref	0	S.t	@Color
ref	0	M.add	@Color
ref	0	S.empty	@Color
ref	0	M.add	@Color
ref	0	S.empty	@Color
ref	0	M.add	@Color
ref	0	S.empty	@Color
ref	0	M.empty	@Color
ref	0	S.t	@Color
def	0	domain_example_map	coq-Color-domain_example_map
ref	0	S.elements	@Color
ref	0	Mdomain	#coq-Color-Mdomain
ref	0	example_map	#coq-Color-example_map
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	same_mod_10	coq-Color-same_mod_10
def	0	i	coq-Color-i_3a_5
def	0	j	coq-Color-j_3a_6
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	i	#coq-Color-i_3a_5
ref	0	mod	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#::nat_scope:x_'mod'_x
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	j	#coq-Color-j_3a_6
ref	0	mod	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#::nat_scope:x_'mod'_x
def	0	InA_example	coq-Color-InA_example
ref	0	InA	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.SetoidList.html#InA
ref	0	same_mod_10	#coq-Color-same_mod_10
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	equivlistA_example	coq-Color-equivlistA_example
ref	0	equivlistA	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.SetoidList.html#equivlistA
ref	0	same_mod_10	#coq-Color-same_mod_10
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
ref	0	SortA_equivlistA_eqlistA	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.SetoidList.html#SortA_equivlistA_eqlistA
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	E.t	coq-Color-Unnamed_thm
def	0	E.eq	coq-Color-Unnamed_thm0
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	eqlistA_Eeq_eq	coq-Color-eqlistA_Eeq_eq
def	0	al	coq-Color-al_3a_7
def	0	bl	coq-Color-bl_3a_8
ref	0	eqlistA	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.SetoidList.html#eqlistA
ref	0	E.eq	@Color
ref	0	al	#coq-Color-al_3a_7
ref	0	bl	#coq-Color-bl_3a_8
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	al	#coq-Color-al_3a_7
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	bl	#coq-Color-bl_3a_8
ref	0	E.eq	@Color
ref	0	E.eq	@Color
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
def	0	SortE_equivlistE_eqlistE	coq-Color-SortE_equivlistE_eqlistE
def	0	al	coq-Color-al_3a_9
def	0	bl	coq-Color-bl_3a_10
ref	0	Sorted	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Sorted.html#Sorted
ref	0	E.lt	@Color
ref	0	al	#coq-Color-al_3a_9
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Sorted	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Sorted.html#Sorted
ref	0	E.lt	@Color
ref	0	bl	#coq-Color-bl_3a_10
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	equivlistA	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.SetoidList.html#equivlistA
ref	0	E.eq	@Color
ref	0	al	#coq-Color-al_3a_9
ref	0	bl	#coq-Color-bl_3a_10
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	eqlistA	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.SetoidList.html#eqlistA
ref	0	E.eq	@Color
ref	0	al	#coq-Color-al_3a_9
ref	0	bl	#coq-Color-bl_3a_10
ref	0	SortA_equivlistA_eqlistA	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.SetoidList.html#SortA_equivlistA_eqlistA
ref	0	lt_strict	#coq-Color-lt_strict
ref	0	lt_proper	#coq-Color-lt_proper
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
def	0	filter_sortE	coq-Color-filter_sortE
def	0	f	coq-Color-f_3a_11
def	0	l	coq-Color-l_3a_12
ref	0	Sorted	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Sorted.html#Sorted
ref	0	E.lt	@Color
ref	0	l	#coq-Color-l_3a_12
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Sorted	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Sorted.html#Sorted
ref	0	E.lt	@Color
ref	0	List.filter	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#filter
ref	0	f	#coq-Color-f_3a_11
ref	0	l	#coq-Color-l_3a_12
ref	0	filter_sort	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.SetoidList.html#filter_sort
ref	0	E.eq	@Color
ref	0	lt_strict	#coq-Color-lt_strict
ref	0	lt_proper	#coq-Color-lt_proper
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
ref	0	S.remove	@Color
ref	0	S.elements	@Color
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
def	0	Sremove_elements	coq-Color-Sremove_elements
def	0	i	coq-Color-i_3a_13
ref	0	E.t	@Color
def	0	s	coq-Color-s_3a_14
ref	0	S.t	@Color
ref	0	S.In	@Color
ref	0	i	#coq-Color-i_3a_13
ref	0	s	#coq-Color-s_3a_14
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	S.elements	@Color
ref	0	S.remove	@Color
ref	0	i	#coq-Color-i_3a_13
ref	0	s	#coq-Color-s_3a_14
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	List.filter	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#filter
def	0	x	coq-Color-x_3a_15
ref	0	E.eq_dec	@Color
ref	0	x	#coq-Color-x_3a_15
ref	0	i	#coq-Color-i_3a_13
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	S.elements	@Color
ref	0	s	#coq-Color-s_3a_14
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
def	0	Proper_eq_eq	coq-Color-Proper_eq_eq
def	0	f	coq-Color-f_3a_16
ref	0	Proper	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Classes.Morphisms.html#Proper
ref	0	E.eq	@Color
ref	0	==>	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Classes.Morphisms.html#8dc5652698a6e16f72dd37bd17d3b973
ref	0	eq	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#eq
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
ref	0	f	#coq-Color-f_3a_16
ref	0	Proper	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Classes.Morphisms.html#Proper
ref	0	respectful	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Classes.Morphisms.html#respectful
def	0	i	coq-Color-i_3a_17
ref	0	E.t	@Color
def	0	s	coq-Color-s_3a_18
ref	0	S.t	@Color
ref	0	S.In	@Color
ref	0	i	#coq-Color-i_3a_17
ref	0	s	#coq-Color-s_3a_18
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	S.elements	@Color
ref	0	S.remove	@Color
ref	0	i	#coq-Color-i_3a_17
ref	0	s	#coq-Color-s_3a_18
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	List.filter	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#filter
def	0	x	coq-Color-x_3a_19
ref	0	E.eq_dec	@Color
ref	0	x	#coq-Color-x_3a_19
ref	0	i	#coq-Color-i_3a_17
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	S.elements	@Color
ref	0	s	#coq-Color-s_3a_18
ref	0	eqlistA_Eeq_eq	#coq-Color-eqlistA_Eeq_eq
ref	0	SortE_equivlistE_eqlistE	#coq-Color-SortE_equivlistE_eqlistE
ref	0	filter_InA	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.SetoidList.html#filter_InA
ref	0	Proper_eq_eq	#coq-Color-Proper_eq_eq
ref	0	E.eq_dec	@Color
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
ref	0	M.elements	@Color
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
def	0	InA_map_fst_key	coq-Color-InA_map_fst_key
def	0	A	coq-Color-A_3a_20
def	0	j	coq-Color-j_3a_21
def	0	l	coq-Color-l_3a_22
ref	0	InA	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.SetoidList.html#InA
ref	0	E.eq	@Color
ref	0	j	#coq-Color-j_3a_21
ref	0	map	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#map
ref	0	fst	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#fst
ref	0	M.E.t	@Color
ref	0	A	#coq-Color-A_3a_20
ref	0	l	#coq-Color-l_3a_22
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	e	coq-Color-e_3a_23
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	InA	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.SetoidList.html#InA
ref	0	M.eq_key_elt	@Color
ref	0	A	#coq-Color-A_3a_20
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	j	#coq-Color-j_3a_21
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	e	#coq-Color-e_3a_23
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	l	#coq-Color-l_3a_22
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
def	0	Sorted_lt_key	coq-Color-Sorted_lt_key
def	0	A	coq-Color-A_3a_24
def	0	al	coq-Color-al_3a_25
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	positive	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#positive
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	A	#coq-Color-A_3a_24
ref	0	Sorted	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Sorted.html#Sorted
ref	0	M.lt_key	@Color
ref	0	A	#coq-Color-A_3a_24
ref	0	al	#coq-Color-al_3a_25
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	Sorted	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Sorted.html#Sorted
ref	0	E.lt	@Color
ref	0	map	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#map
ref	0	fst	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#fst
ref	0	positive	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#positive
ref	0	A	#coq-Color-A_3a_24
ref	0	al	#coq-Color-al_3a_25
"#

/-- Links of the Coq block `(links := 22)`. -/
def b22 : String := r#"
def	0	cardinal_map	coq-Color-cardinal_map
def	0	A	coq-Color-A_3a_26
def	0	B	coq-Color-B_3a_27
def	0	f	coq-Color-f_3a_28
ref	0	A	#coq-Color-A_3a_26
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	B	#coq-Color-B_3a_27
def	0	g	coq-Color-g_3a_29
ref	0	M.cardinal	@Color
ref	0	M.map	@Color
ref	0	f	#coq-Color-f_3a_28
ref	0	g	#coq-Color-g_3a_29
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	M.cardinal	@Color
ref	0	g	#coq-Color-g_3a_29
"#

/-- Links of the Coq block `(links := 23)`. -/
def b23 : String := r#"
ref	0	M.cardinal_1	@Color
ref	0	M.elements_1	@Color
ref	0	M.elements_2	@Color
ref	0	M.elements_3	@Color
ref	0	length_map	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#length_map
ref	0	eqlistA_length	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.SetoidList.html#eqlistA_length
ref	0	SortE_equivlistE_eqlistE	#coq-Color-SortE_equivlistE_eqlistE
ref	0	InA_map_fst_key	#coq-Color-InA_map_fst_key
ref	0	WF.map_mapsto_iff	@Color
ref	0	Sorted_lt_key	#coq-Color-Sorted_lt_key
"#

/-- Links of the Coq block `(links := 24)`. -/
def b24 : String := r#"
def	0	Sremove_cardinal_less	coq-Color-Sremove_cardinal_less
def	0	i	coq-Color-i_3a_30
def	0	s	coq-Color-s_3a_31
ref	0	S.In	@Color
ref	0	i	#coq-Color-i_3a_30
ref	0	s	#coq-Color-s_3a_31
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	S.cardinal	@Color
ref	0	S.remove	@Color
ref	0	i	#coq-Color-i_3a_30
ref	0	s	#coq-Color-s_3a_31
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	S.cardinal	@Color
ref	0	s	#coq-Color-s_3a_31
ref	0	S.cardinal_1	@Color
ref	0	Sremove_elements	#coq-Color-Sremove_elements
"#

/-- Links of the Coq block `(links := 25)`. -/
def b25 : String := r#"
def	0	specialize_SortA_equivlistA_eqlistA	coq-Color-specialize_SortA_equivlistA_eqlistA
def	0	A	coq-Color-A_3a_32
def	0	al	coq-Color-al_3a_33
def	0	bl	coq-Color-bl_3a_34
ref	0	Sorted	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Sorted.html#Sorted
ref	0	M.lt_key	@Color
ref	0	A	#coq-Color-A_3a_32
ref	0	al	#coq-Color-al_3a_33
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Sorted	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Sorted.html#Sorted
ref	0	M.lt_key	@Color
ref	0	A	#coq-Color-A_3a_32
ref	0	bl	#coq-Color-bl_3a_34
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	equivlistA	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.SetoidList.html#equivlistA
ref	0	M.eq_key_elt	@Color
ref	0	A	#coq-Color-A_3a_32
ref	0	al	#coq-Color-al_3a_33
ref	0	bl	#coq-Color-bl_3a_34
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	eqlistA	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.SetoidList.html#eqlistA
ref	0	M.eq_key_elt	@Color
ref	0	A	#coq-Color-A_3a_32
ref	0	al	#coq-Color-al_3a_33
ref	0	bl	#coq-Color-bl_3a_34
ref	0	SortA_equivlistA_eqlistA	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.SetoidList.html#SortA_equivlistA_eqlistA
ref	0	M.lt_key	@Color
ref	0	M.eqke_equiv	@Color
ref	0	M.ltk_strorder	@Color
ref	0	M.lt_key	@Color
ref	0	M.eq_key_elt	@Color
def	0	Proper_eq_key_elt	coq-Color-Proper_eq_key_elt
def	0	A	coq-Color-A_3a_35
ref	0	Proper	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Classes.Morphisms.html#Proper
ref	0	M.eq_key_elt	@Color
ref	0	A	#coq-Color-A_3a_35
ref	0	==>	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Classes.Morphisms.html#8dc5652698a6e16f72dd37bd17d3b973
ref	0	M.eq_key_elt	@Color
ref	0	A	#coq-Color-A_3a_35
ref	0	==>	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Classes.Morphisms.html#8dc5652698a6e16f72dd37bd17d3b973
ref	0	iff	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#iff
def	0	x	coq-Color-x_3a_36
def	0	y	coq-Color-y_3a_37
ref	0	E.t	@Color
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	A	#coq-Color-A_3a_35
ref	0	E.lt	@Color
ref	0	fst	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#fst
ref	0	x	#coq-Color-x_3a_36
ref	0	fst	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#fst
ref	0	y	#coq-Color-y_3a_37
"#

/-- Links of the Coq block `(links := 26)`. -/
def b26 : String := r#"
def	0	Mremove_elements	coq-Color-Mremove_elements
def	0	A	coq-Color-A_3a_38
def	0	i	coq-Color-i_3a_39
def	0	s	coq-Color-s_3a_40
ref	0	M.In	@Color
ref	0	i	#coq-Color-i_3a_39
ref	0	s	#coq-Color-s_3a_40
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	eqlistA	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.SetoidList.html#eqlistA
ref	0	M.eq_key_elt	@Color
ref	0	A	#coq-Color-A_3a_38
ref	0	M.elements	@Color
ref	0	M.remove	@Color
ref	0	i	#coq-Color-i_3a_39
ref	0	s	#coq-Color-s_3a_40
ref	0	List.filter	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#filter
def	0	x	coq-Color-x_3a_41
ref	0	E.eq_dec	@Color
ref	0	fst	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#fst
ref	0	x	#coq-Color-x_3a_41
ref	0	i	#coq-Color-i_3a_39
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	M.elements	@Color
ref	0	s	#coq-Color-s_3a_40
ref	0	specialize_SortA_equivlistA_eqlistA	#coq-Color-specialize_SortA_equivlistA_eqlistA
ref	0	M.elements_1	@Color
ref	0	M.elements_2	@Color
ref	0	M.elements_3	@Color
ref	0	M.remove_1	@Color
ref	0	M.eqke_equiv	@Color
ref	0	M.ltk_strorder	@Color
ref	0	Proper_eq_key_elt	#coq-Color-Proper_eq_key_elt
ref	0	filter_InA	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.SetoidList.html#filter_InA
"#

/-- Links of the Coq block `(links := 27)`. -/
def b27 : String := r#"
def	0	Mremove_cardinal_less	coq-Color-Mremove_cardinal_less
def	0	A	coq-Color-A_3a_42
def	0	i	coq-Color-i_3a_43
def	0	s	coq-Color-s_3a_44
ref	0	M.t	@Color
ref	0	A	#coq-Color-A_3a_42
ref	0	M.In	@Color
ref	0	i	#coq-Color-i_3a_43
ref	0	s	#coq-Color-s_3a_44
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	M.cardinal	@Color
ref	0	M.remove	@Color
ref	0	i	#coq-Color-i_3a_43
ref	0	s	#coq-Color-s_3a_44
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	M.cardinal	@Color
ref	0	s	#coq-Color-s_3a_44
"#

/-- Links of the Coq block `(links := 28)`. -/
def b28 : String := r#"
def	0	fold_right_rev_left	coq-Color-fold_right_rev_left
def	0	A	coq-Color-A_3a_45
def	0	B	coq-Color-B_3a_46
def	0	f	coq-Color-f_3a_47
ref	0	A	#coq-Color-A_3a_45
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	B	#coq-Color-B_3a_46
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	A	#coq-Color-A_3a_45
def	0	l	coq-Color-l_3a_48
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	B	#coq-Color-B_3a_46
def	0	i	coq-Color-i_3a_49
ref	0	A	#coq-Color-A_3a_45
ref	0	fold_left	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#fold_left
ref	0	f	#coq-Color-f_3a_47
ref	0	l	#coq-Color-l_3a_48
ref	0	i	#coq-Color-i_3a_49
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	fold_right	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#fold_right
def	0	x	coq-Color-x_3a_50
def	0	y	coq-Color-y_3a_51
ref	0	f	#coq-Color-f_3a_47
ref	0	y	#coq-Color-y_3a_51
ref	0	x	#coq-Color-x_3a_50
ref	0	i	#coq-Color-i_3a_49
ref	0	rev	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#rev
ref	0	l	#coq-Color-l_3a_48
def	0	Snot_in_empty	coq-Color-Snot_in_empty
def	0	n	coq-Color-n_3a_52
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	S.In	@Color
ref	0	n	#coq-Color-n_3a_52
ref	0	S.empty	@Color
"#

/-- Links of the Coq block `(links := 29)`. -/
def b29 : String := r#"
def	0	Sin_domain	coq-Color-Sin_domain
def	0	A	coq-Color-A_3a_53
def	0	n	coq-Color-n_3a_54
def	0	g	coq-Color-g_3a_55
ref	0	M.t	@Color
ref	0	A	#coq-Color-A_3a_53
ref	0	S.In	@Color
ref	0	n	#coq-Color-n_3a_54
ref	0	Mdomain	#coq-Color-Mdomain
ref	0	g	#coq-Color-g_3a_55
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	M.In	@Color
ref	0	n	#coq-Color-n_3a_54
ref	0	g	#coq-Color-g_3a_55
"#

/-- Links of the Coq block `(links := 30)`. -/
def b30 : String := r#"
def	0	node	coq-Color-node
ref	0	E.t	@Color
def	0	nodeset	coq-Color-nodeset
ref	0	S.t	@Color
def	0	nodemap	coq-Color-nodemap
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	M.t	@Color
def	0	graph	coq-Color-graph
ref	0	nodemap	#coq-Color-nodemap
ref	0	nodeset	#coq-Color-nodeset
def	0	adj	coq-Color-adj
def	0	g	coq-Color-g_3a_56
ref	0	graph	#coq-Color-graph
def	0	i	coq-Color-i_3a_57
ref	0	node	#coq-Color-node
ref	0	nodeset	#coq-Color-nodeset
ref	0	M.find	@Color
ref	0	i	#coq-Color-i_3a_57
ref	0	g	#coq-Color-g_3a_56
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	S.empty	@Color
def	0	undirected	coq-Color-undirected
def	0	g	coq-Color-g_3a_58
ref	0	graph	#coq-Color-graph
def	0	i	coq-Color-i_3a_59
def	0	j	coq-Color-j_3a_60
ref	0	S.In	@Color
ref	0	j	#coq-Color-j_3a_60
ref	0	adj	#coq-Color-adj
ref	0	g	#coq-Color-g_3a_58
ref	0	i	#coq-Color-i_3a_59
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	S.In	@Color
ref	0	i	#coq-Color-i_3a_59
ref	0	adj	#coq-Color-adj
ref	0	g	#coq-Color-g_3a_58
ref	0	j	#coq-Color-j_3a_60
def	0	no_selfloop	coq-Color-no_selfloop
def	0	g	coq-Color-g_3a_61
ref	0	graph	#coq-Color-graph
def	0	i	coq-Color-i_3a_62
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	S.In	@Color
ref	0	i	#coq-Color-i_3a_62
ref	0	adj	#coq-Color-adj
ref	0	g	#coq-Color-g_3a_61
ref	0	i	#coq-Color-i_3a_62
def	0	nodes	coq-Color-nodes
def	0	g	coq-Color-g_3a_63
ref	0	graph	#coq-Color-graph
ref	0	Mdomain	#coq-Color-Mdomain
ref	0	g	#coq-Color-g_3a_63
def	0	subset_nodes	coq-Color-subset_nodes
def	0	P	coq-Color-P_3a_64
ref	0	node	#coq-Color-node
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nodeset	#coq-Color-nodeset
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
def	0	g	coq-Color-g_3a_65
ref	0	graph	#coq-Color-graph
ref	0	M.fold	@Color
def	0	n	coq-Color-n_3a_66
def	0	adj	coq-Color-adj_3a_67
def	0	s	coq-Color-s_3a_68
ref	0	P	#coq-Color-P_3a_64
ref	0	n	#coq-Color-n_3a_66
ref	0	adj	#coq-Color-adj_3a_67
ref	0	S.add	@Color
ref	0	n	#coq-Color-n_3a_66
ref	0	s	#coq-Color-s_3a_68
ref	0	s	#coq-Color-s_3a_68
ref	0	g	#coq-Color-g_3a_65
ref	0	S.empty	@Color
"#

/-- Links of the Coq block `(links := 31)`. -/
def b31 : String := r#"
def	0	low_deg	coq-Color-low_deg
def	0	K	coq-Color-K_3a_69
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	n	coq-Color-n_3a_70
ref	0	node	#coq-Color-node
def	0	adj	coq-Color-adj_3a_71
ref	0	nodeset	#coq-Color-nodeset
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
ref	0	S.cardinal	@Color
ref	0	adj	#coq-Color-adj_3a_71
ref	0	<?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#6b7621b45fff0af5e2b2cbb2bc2d4e1d
ref	0	K	#coq-Color-K_3a_69
def	0	remove_node	coq-Color-remove_node
def	0	n	coq-Color-n_3a_72
ref	0	node	#coq-Color-node
def	0	g	coq-Color-g_3a_73
ref	0	graph	#coq-Color-graph
ref	0	graph	#coq-Color-graph
ref	0	M.map	@Color
ref	0	S.remove	@Color
ref	0	n	#coq-Color-n_3a_72
ref	0	M.remove	@Color
ref	0	n	#coq-Color-n_3a_72
ref	0	g	#coq-Color-g_3a_73
"#

/-- Links of the Coq block `(links := 32)`. -/
def b32 : String := r#"
def	0	subset_nodes_sub	coq-Color-subset_nodes_sub
def	0	P	coq-Color-P_3a_74
def	0	g	coq-Color-g_3a_75
ref	0	S.Subset	@Color
ref	0	subset_nodes	#coq-Color-subset_nodes
ref	0	P	#coq-Color-P_3a_74
ref	0	g	#coq-Color-g_3a_75
ref	0	nodes	#coq-Color-nodes
ref	0	g	#coq-Color-g_3a_75
"#

/-- Links of the Coq block `(links := 33)`. -/
def b33 : String := r#"
def	0	select_terminates	coq-Color-select_terminates
def	0	K	coq-Color-K_3a_76
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	g	coq-Color-g_3a_77
ref	0	graph	#coq-Color-graph
def	0	n	coq-Color-n_3a_78
ref	0	S.elt	@Color
ref	0	S.choose	@Color
ref	0	subset_nodes	#coq-Color-subset_nodes
ref	0	low_deg	#coq-Color-low_deg
ref	0	K	#coq-Color-K_3a_76
ref	0	g	#coq-Color-g_3a_77
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	n	#coq-Color-n_3a_78
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	M.cardinal	@Color
ref	0	remove_node	#coq-Color-remove_node
ref	0	n	#coq-Color-n_3a_78
ref	0	g	#coq-Color-g_3a_77
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	M.cardinal	@Color
ref	0	g	#coq-Color-g_3a_77
"#

/-- Links of the Coq block `(links := 34)`. -/
def b34 : String := r#"
ref	0	Recdef	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.funind.Recdef.html#
def	0	K	coq-Color-K_3a_79
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	g	coq-Color-g_3a_80
ref	0	graph	#coq-Color-graph
ref	0	M.cardinal	@Color
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	node	#coq-Color-node
ref	0	S.choose	@Color
ref	0	subset_nodes	#coq-Color-subset_nodes
ref	0	low_deg	#coq-Color-low_deg
ref	0	K	#coq-Color-K_3a_79
ref	0	g	#coq-Color-g_3a_80
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	select	@Color
ref	0	K	#coq-Color-K_3a_79
ref	0	remove_node	#coq-Color-remove_node
ref	0	g	#coq-Color-g_3a_80
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	select_terminates	#coq-Color-select_terminates
def	0	coloring	coq-Color-coloring
ref	0	M.t	@Color
ref	0	node	#coq-Color-node
def	0	colors_of	coq-Color-colors_of
def	0	f	coq-Color-f_3a_104
ref	0	coloring	#coq-Color-coloring
def	0	s	coq-Color-s_3a_105
ref	0	S.t	@Color
ref	0	S.t	@Color
ref	0	S.fold	@Color
def	0	n	coq-Color-n_3a_106
def	0	s	coq-Color-s_3a_107
ref	0	M.find	@Color
ref	0	n	#coq-Color-n_3a_106
ref	0	f	#coq-Color-f_3a_104
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	S.add	@Color
ref	0	s	#coq-Color-s_3a_107
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	s	#coq-Color-s_3a_107
ref	0	s	#coq-Color-s_3a_105
ref	0	S.empty	@Color
def	0	color1	coq-Color-color1
def	0	palette	coq-Color-palette_3a_108
ref	0	S.t	@Color
def	0	g	coq-Color-g_3a_109
ref	0	graph	#coq-Color-graph
def	0	n	coq-Color-n_3a_110
ref	0	node	#coq-Color-node
def	0	f	coq-Color-f_3a_111
ref	0	coloring	#coq-Color-coloring
ref	0	coloring	#coq-Color-coloring
ref	0	S.choose	@Color
ref	0	S.diff	@Color
ref	0	palette	#coq-Color-palette_3a_108
ref	0	colors_of	#coq-Color-colors_of
ref	0	f	#coq-Color-f_3a_111
ref	0	adj	#coq-Color-adj
ref	0	g	#coq-Color-g_3a_109
ref	0	n	#coq-Color-n_3a_110
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	M.add	@Color
ref	0	n	#coq-Color-n_3a_110
ref	0	f	#coq-Color-f_3a_111
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	f	#coq-Color-f_3a_111
def	0	color	coq-Color-color
def	0	palette	coq-Color-palette_3a_112
ref	0	S.t	@Color
def	0	g	coq-Color-g_3a_113
ref	0	graph	#coq-Color-graph
ref	0	coloring	#coq-Color-coloring
ref	0	fold_right	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#fold_right
ref	0	color1	#coq-Color-color1
ref	0	palette	#coq-Color-palette_3a_112
ref	0	g	#coq-Color-g_3a_113
ref	0	M.empty	@Color
ref	0	select	@Color
ref	0	S.cardinal	@Color
ref	0	palette	#coq-Color-palette_3a_112
ref	0	g	#coq-Color-g_3a_113
"#

/-- Links of the Coq block `(links := 35)`. -/
def b35 : String := r#"
def	0	coloring_ok	coq-Color-coloring_ok
def	0	palette	coq-Color-palette_3a_114
ref	0	S.t	@Color
def	0	g	coq-Color-g_3a_115
ref	0	graph	#coq-Color-graph
def	0	f	coq-Color-f_3a_116
ref	0	coloring	#coq-Color-coloring
def	0	i	coq-Color-i_3a_117
def	0	j	coq-Color-j_3a_118
ref	0	S.In	@Color
ref	0	j	#coq-Color-j_3a_118
ref	0	adj	#coq-Color-adj
ref	0	g	#coq-Color-g_3a_115
ref	0	i	#coq-Color-i_3a_117
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
def	0	ci	coq-Color-ci_3a_119
ref	0	M.find	@Color
ref	0	i	#coq-Color-i_3a_117
ref	0	f	#coq-Color-f_3a_116
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	ci	#coq-Color-ci_3a_119
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	S.In	@Color
ref	0	ci	#coq-Color-ci_3a_119
ref	0	palette	#coq-Color-palette_3a_114
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
def	0	ci	coq-Color-ci_3a_120
def	0	cj	coq-Color-cj_3a_121
ref	0	M.find	@Color
ref	0	i	#coq-Color-i_3a_117
ref	0	f	#coq-Color-f_3a_116
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	ci	#coq-Color-ci_3a_120
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	M.find	@Color
ref	0	j	#coq-Color-j_3a_118
ref	0	f	#coq-Color-f_3a_116
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	cj	#coq-Color-cj_3a_121
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	ci	#coq-Color-ci_3a_120
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	cj	#coq-Color-cj_3a_121
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
"#

/-- Links of the Coq block `(links := 36)`. -/
def b36 : String := r#"
def	0	adj_ext	coq-Color-adj_ext
def	0	g	coq-Color-g_3a_122
def	0	i	coq-Color-i_3a_123
def	0	j	coq-Color-j_3a_124
ref	0	E.eq	@Color
ref	0	i	#coq-Color-i_3a_123
ref	0	j	#coq-Color-j_3a_124
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	S.eq	@Color
ref	0	adj	#coq-Color-adj
ref	0	g	#coq-Color-g_3a_122
ref	0	i	#coq-Color-i_3a_123
ref	0	adj	#coq-Color-adj
ref	0	g	#coq-Color-g_3a_122
ref	0	j	#coq-Color-j_3a_124
"#

/-- Links of the Coq block `(links := 37)`. -/
def b37 : String := r#"
def	0	in_colors_of_1	coq-Color-in_colors_of_1
def	0	i	coq-Color-i_3a_125
def	0	s	coq-Color-s_3a_126
def	0	f	coq-Color-f_3a_127
def	0	c	coq-Color-c_3a_128
ref	0	S.In	@Color
ref	0	i	#coq-Color-i_3a_125
ref	0	s	#coq-Color-s_3a_126
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	M.find	@Color
ref	0	i	#coq-Color-i_3a_125
ref	0	f	#coq-Color-f_3a_127
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	c	#coq-Color-c_3a_128
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	S.In	@Color
ref	0	c	#coq-Color-c_3a_128
ref	0	colors_of	#coq-Color-colors_of
ref	0	f	#coq-Color-f_3a_127
ref	0	s	#coq-Color-s_3a_126
"#

/-- Links of the Coq block `(links := 38)`. -/
def b38 : String := r#"
def	0	color_correct	coq-Color-color_correct
def	0	palette	coq-Color-palette_3a_129
def	0	g	coq-Color-g_3a_130
ref	0	no_selfloop	#coq-Color-no_selfloop
ref	0	g	#coq-Color-g_3a_130
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	undirected	#coq-Color-undirected
ref	0	g	#coq-Color-g_3a_130
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	coloring_ok	#coq-Color-coloring_ok
ref	0	palette	#coq-Color-palette_3a_129
ref	0	g	#coq-Color-g_3a_130
ref	0	color	#coq-Color-color
ref	0	palette	#coq-Color-palette_3a_129
ref	0	g	#coq-Color-g_3a_130
"#

/-- Links of the Coq block `(links := 39)`. -/
def b39 : String := r#"
def	0	palette	coq-Color-palette
ref	0	S.t	@Color
ref	0	fold_right	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#fold_right
ref	0	S.add	@Color
ref	0	S.empty	@Color
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
def	0	add_edge	coq-Color-add_edge
def	0	e	coq-Color-e_3a_131
ref	0	E.t	@Color
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	E.t	@Color
def	0	g	coq-Color-g_3a_132
ref	0	graph	#coq-Color-graph
ref	0	graph	#coq-Color-graph
ref	0	M.add	@Color
ref	0	fst	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#fst
ref	0	e	#coq-Color-e_3a_131
ref	0	S.add	@Color
ref	0	snd	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#snd
ref	0	e	#coq-Color-e_3a_131
ref	0	adj	#coq-Color-adj
ref	0	g	#coq-Color-g_3a_132
ref	0	fst	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#fst
ref	0	e	#coq-Color-e_3a_131
ref	0	M.add	@Color
ref	0	snd	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#snd
ref	0	e	#coq-Color-e_3a_131
ref	0	S.add	@Color
ref	0	fst	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#fst
ref	0	e	#coq-Color-e_3a_131
ref	0	adj	#coq-Color-adj
ref	0	g	#coq-Color-g_3a_132
ref	0	snd	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#snd
ref	0	e	#coq-Color-e_3a_131
ref	0	g	#coq-Color-g_3a_132
def	0	mk_graph	coq-Color-mk_graph
def	0	el	coq-Color-el_3a_133
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	E.t	@Color
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	E.t	@Color
ref	0	fold_right	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#fold_right
ref	0	add_edge	#coq-Color-add_edge
ref	0	M.empty	@Color
ref	0	el	#coq-Color-el_3a_133
def	0	G	coq-Color-G
ref	0	mk_graph	#coq-Color-mk_graph
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	S.elements	@Color
ref	0	Mdomain	#coq-Color-Mdomain
ref	0	G	#coq-Color-G
ref	0	M.elements	@Color
ref	0	color	#coq-Color-color
ref	0	palette	#coq-Color-palette
ref	0	G	#coq-Color-G
"#

end VFA.Color.CoqLinks

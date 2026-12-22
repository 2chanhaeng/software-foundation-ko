/-!
The identifier links of the Coq blocks of `VFA.Multiset`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace VFA.Multiset.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
def	0	value	coq-Multiset-value
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	multiset	coq-Multiset-multiset
ref	0	value	#coq-Multiset-value
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	empty	coq-Multiset-empty
ref	0	multiset	#coq-Multiset-multiset
def	0	x	coq-Multiset-x_3a_1
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	singleton	coq-Multiset-singleton
def	0	v	coq-Multiset-v_3a_2
ref	0	value	#coq-Multiset-value
ref	0	multiset	#coq-Multiset-multiset
def	0	x	coq-Multiset-x_3a_3
ref	0	x	#coq-Multiset-x_3a_3
ref	0	=?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	v	#coq-Multiset-v_3a_2
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	union	coq-Multiset-union
def	0	a	coq-Multiset-a_3a_4
def	0	b	coq-Multiset-b_3a_5
ref	0	multiset	#coq-Multiset-multiset
ref	0	multiset	#coq-Multiset-multiset
def	0	x	coq-Multiset-x_3a_6
ref	0	a	#coq-Multiset-a_3a_4
ref	0	x	#coq-Multiset-x_3a_6
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	b	#coq-Multiset-b_3a_5
ref	0	x	#coq-Multiset-x_3a_6
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	union_assoc	coq-Multiset-union_assoc
def	0	a	coq-Multiset-a_3a_7
def	0	b	coq-Multiset-b_3a_8
def	0	c	coq-Multiset-c_3a_9
ref	0	multiset	#coq-Multiset-multiset
ref	0	union	#coq-Multiset-union
ref	0	a	#coq-Multiset-a_3a_7
ref	0	union	#coq-Multiset-union
ref	0	b	#coq-Multiset-b_3a_8
ref	0	c	#coq-Multiset-c_3a_9
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	union	#coq-Multiset-union
ref	0	union	#coq-Multiset-union
ref	0	a	#coq-Multiset-a_3a_7
ref	0	b	#coq-Multiset-b_3a_8
ref	0	c	#coq-Multiset-c_3a_9
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	union_comm	coq-Multiset-union_comm
def	0	a	coq-Multiset-a_3a_10
def	0	b	coq-Multiset-b_3a_11
ref	0	multiset	#coq-Multiset-multiset
ref	0	union	#coq-Multiset-union
ref	0	a	#coq-Multiset-a_3a_10
ref	0	b	#coq-Multiset-b_3a_11
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	union	#coq-Multiset-union
ref	0	b	#coq-Multiset-b_3a_11
ref	0	a	#coq-Multiset-a_3a_10
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	union_swap	coq-Multiset-union_swap
def	0	a	coq-Multiset-a_3a_12
def	0	b	coq-Multiset-b_3a_13
def	0	c	coq-Multiset-c_3a_14
ref	0	multiset	#coq-Multiset-multiset
ref	0	union	#coq-Multiset-union
ref	0	a	#coq-Multiset-a_3a_12
ref	0	union	#coq-Multiset-union
ref	0	b	#coq-Multiset-b_3a_13
ref	0	c	#coq-Multiset-c_3a_14
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	union	#coq-Multiset-union
ref	0	b	#coq-Multiset-b_3a_13
ref	0	union	#coq-Multiset-union
ref	0	a	#coq-Multiset-a_3a_12
ref	0	c	#coq-Multiset-c_3a_14
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	contents	coq-Multiset-contents
def	0	al	coq-Multiset-al_3a_15
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	value	#coq-Multiset-value
ref	0	multiset	#coq-Multiset-multiset
ref	0	al	#coq-Multiset-al_3a_15
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	empty	#coq-Multiset-empty
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	union	#coq-Multiset-union
ref	0	singleton	#coq-Multiset-singleton
ref	0	contents	@Multiset
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	sort_pi_same_contents	coq-Multiset-sort_pi_same_contents
ref	0	contents	#coq-Multiset-contents
ref	0	sort	#coq-Sort-sort
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	contents	#coq-Multiset-contents
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	is_a_sorting_algorithm'	coq-Multiset-is_a_sorting_algorithm_27_
def	0	f	coq-Multiset-f_3a_18
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	al	coq-Multiset-al_3a_19
ref	0	contents	#coq-Multiset-contents
ref	0	al	#coq-Multiset-al_3a_19
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	contents	#coq-Multiset-contents
ref	0	f	#coq-Multiset-f_3a_18
ref	0	al	#coq-Multiset-al_3a_19
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	sorted	#coq-Sort-sorted
ref	0	f	#coq-Multiset-f_3a_18
ref	0	al	#coq-Multiset-al_3a_19
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
def	0	insert_contents	coq-Multiset-insert_contents
def	0	x	coq-Multiset-x_3a_20
def	0	l	coq-Multiset-l_3a_21
ref	0	contents	#coq-Multiset-contents
ref	0	insert	#coq-Sort-insert
ref	0	x	#coq-Multiset-x_3a_20
ref	0	l	#coq-Multiset-l_3a_21
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	contents	#coq-Multiset-contents
ref	0	x	#coq-Multiset-x_3a_20
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	l	#coq-Multiset-l_3a_21
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	sort_contents	coq-Multiset-sort_contents
def	0	l	coq-Multiset-l_3a_22
ref	0	contents	#coq-Multiset-contents
ref	0	l	#coq-Multiset-l_3a_22
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	contents	#coq-Multiset-contents
ref	0	sort	#coq-Sort-sort
ref	0	l	#coq-Multiset-l_3a_22
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	insertion_sort_correct	coq-Multiset-insertion_sort_correct
ref	0	is_a_sorting_algorithm'	#coq-Multiset-is_a_sorting_algorithm_27_
ref	0	sort	#coq-Sort-sort
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
def	0	manual_grade_for_permutations_vs_multiset	coq-Multiset-manual_grade_for_permutations_vs_multiset
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
def	0	perm_contents	coq-Multiset-perm_contents
def	0	al	coq-Multiset-al_3a_23
def	0	bl	coq-Multiset-bl_3a_24
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	Permutation	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Permutation.html#Permutation
ref	0	al	#coq-Multiset-al_3a_23
ref	0	bl	#coq-Multiset-bl_3a_24
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	contents	#coq-Multiset-contents
ref	0	al	#coq-Multiset-al_3a_23
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	contents	#coq-Multiset-contents
ref	0	bl	#coq-Multiset-bl_3a_24
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
def	0	contents_nil_inv	coq-Multiset-contents_nil_inv
def	0	l	coq-Multiset-l_3a_25
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	x	coq-Multiset-x_3a_26
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	contents	#coq-Multiset-contents
ref	0	l	#coq-Multiset-l_3a_25
ref	0	x	#coq-Multiset-x_3a_26
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	l	#coq-Multiset-l_3a_25
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
def	0	contents_cons_inv	coq-Multiset-contents_cons_inv
def	0	l	coq-Multiset-l_3a_27
def	0	x	coq-Multiset-x_3a_28
def	0	n	coq-Multiset-n_3a_29
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-Multiset-n_3a_29
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	contents	#coq-Multiset-contents
ref	0	l	#coq-Multiset-l_3a_27
ref	0	x	#coq-Multiset-x_3a_28
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	l₁	coq-Multiset-l1_3a_30
def	0	l₂	coq-Multiset-l2_3a_31
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	l	#coq-Multiset-l_3a_27
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	l₁	#coq-Multiset-l1_3a_30
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	x	#coq-Multiset-x_3a_28
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	l₂	#coq-Multiset-l2_3a_31
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	contents	#coq-Multiset-contents
ref	0	l₁	#coq-Multiset-l1_3a_30
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	l₂	#coq-Multiset-l2_3a_31
ref	0	x	#coq-Multiset-x_3a_28
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Multiset-n_3a_29
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
def	0	contents_insert_other	coq-Multiset-contents_insert_other
def	0	l₁	coq-Multiset-l1_3a_32
def	0	l₂	coq-Multiset-l2_3a_33
def	0	x	coq-Multiset-x_3a_34
def	0	y	coq-Multiset-y_3a_35
ref	0	y	#coq-Multiset-y_3a_35
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	x	#coq-Multiset-x_3a_34
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	contents	#coq-Multiset-contents
ref	0	l₁	#coq-Multiset-l1_3a_32
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	x	#coq-Multiset-x_3a_34
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	l₂	#coq-Multiset-l2_3a_33
ref	0	y	#coq-Multiset-y_3a_35
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	contents	#coq-Multiset-contents
ref	0	l₁	#coq-Multiset-l1_3a_32
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	l₂	#coq-Multiset-l2_3a_33
ref	0	y	#coq-Multiset-y_3a_35
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
def	0	contents_perm	coq-Multiset-contents_perm
def	0	al	coq-Multiset-al_3a_36
def	0	bl	coq-Multiset-bl_3a_37
ref	0	contents	#coq-Multiset-contents
ref	0	al	#coq-Multiset-al_3a_36
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	contents	#coq-Multiset-contents
ref	0	bl	#coq-Multiset-bl_3a_37
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Permutation	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Permutation.html#Permutation
ref	0	al	#coq-Multiset-al_3a_36
ref	0	bl	#coq-Multiset-bl_3a_37
def	0	x	coq-Multiset-x_3a_38
ref	0	contents	#coq-Multiset-contents
ref	0	x	#coq-Multiset-x_3a_38
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	contents	#coq-Multiset-contents
ref	0	x	#coq-Multiset-x_3a_38
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
def	0	same_contents_iff_perm	coq-Multiset-same_contents_iff_perm
def	0	al	coq-Multiset-al_3a_40
def	0	bl	coq-Multiset-bl_3a_41
ref	0	contents	#coq-Multiset-contents
ref	0	al	#coq-Multiset-al_3a_40
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	contents	#coq-Multiset-contents
ref	0	bl	#coq-Multiset-bl_3a_41
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	Permutation	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Permutation.html#Permutation
ref	0	al	#coq-Multiset-al_3a_40
ref	0	bl	#coq-Multiset-bl_3a_41
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
def	0	sort_specifications_equivalent	coq-Multiset-sort_specifications_equivalent
def	0	sort	coq-Multiset-sort_3a_42
ref	0	is_a_sorting_algorithm	#coq-Sort-is_a_sorting_algorithm
ref	0	sort	#coq-Multiset-sort_3a_42
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	is_a_sorting_algorithm'	#coq-Multiset-is_a_sorting_algorithm_27_
ref	0	sort	#coq-Multiset-sort_3a_42
"#

end VFA.Multiset.CoqLinks

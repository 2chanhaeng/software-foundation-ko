/-!
The identifier links of the Coq blocks of `VFA.BagPerm`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace VFA.BagPerm.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	Strings.String	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#
ref	0	Setoid	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Setoids.Setoid.html#
ref	0	Morphisms	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Classes.Morphisms.html#
ref	0	Perm	@Perm
ref	0	Sort	@Sort
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	bag	coq-BagPerm-bag
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	count	coq-BagPerm-count
def	0	v	coq-BagPerm-v_3a_1
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	s	coq-BagPerm-s_3a_2
ref	0	bag	#coq-BagPerm-bag
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	s	#coq-BagPerm-s_3a_2
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	=?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	v	#coq-BagPerm-v_3a_1
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	count	@BagPerm
ref	0	v	#coq-BagPerm-v_3a_1
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	bag_eqv	coq-BagPerm-bag_eqv
def	0	b₁	coq-BagPerm-b1_3a_5
def	0	b₂	coq-BagPerm-b2_3a_6
ref	0	bag	#coq-BagPerm-bag
def	0	n	coq-BagPerm-n_3a_7
ref	0	count	#coq-BagPerm-count
ref	0	n	#coq-BagPerm-n_3a_7
ref	0	b₁	#coq-BagPerm-b1_3a_5
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	count	#coq-BagPerm-count
ref	0	n	#coq-BagPerm-n_3a_7
ref	0	b₂	#coq-BagPerm-b2_3a_6
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	bag_eqv_refl	coq-BagPerm-bag_eqv_refl
def	0	b	coq-BagPerm-b_3a_8
ref	0	bag_eqv	#coq-BagPerm-bag_eqv
ref	0	b	#coq-BagPerm-b_3a_8
ref	0	b	#coq-BagPerm-b_3a_8
def	0	bag_eqv_sym	coq-BagPerm-bag_eqv_sym
def	0	b₁	coq-BagPerm-b1_3a_9
def	0	b₂	coq-BagPerm-b2_3a_10
ref	0	bag_eqv	#coq-BagPerm-bag_eqv
ref	0	b₁	#coq-BagPerm-b1_3a_9
ref	0	b₂	#coq-BagPerm-b2_3a_10
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	bag_eqv	#coq-BagPerm-bag_eqv
ref	0	b₂	#coq-BagPerm-b2_3a_10
ref	0	b₁	#coq-BagPerm-b1_3a_9
def	0	bag_eqv_trans	coq-BagPerm-bag_eqv_trans
def	0	b₁	coq-BagPerm-b1_3a_11
def	0	b₂	coq-BagPerm-b2_3a_12
def	0	b₃	coq-BagPerm-b3_3a_13
ref	0	bag_eqv	#coq-BagPerm-bag_eqv
ref	0	b₁	#coq-BagPerm-b1_3a_11
ref	0	b₂	#coq-BagPerm-b2_3a_12
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	bag_eqv	#coq-BagPerm-bag_eqv
ref	0	b₂	#coq-BagPerm-b2_3a_12
ref	0	b₃	#coq-BagPerm-b3_3a_13
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	bag_eqv	#coq-BagPerm-bag_eqv
ref	0	b₁	#coq-BagPerm-b1_3a_11
ref	0	b₃	#coq-BagPerm-b3_3a_13
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	bag_eqv_cons	coq-BagPerm-bag_eqv_cons
def	0	x	coq-BagPerm-x_3a_14
def	0	b₁	coq-BagPerm-b1_3a_15
def	0	b₂	coq-BagPerm-b2_3a_16
ref	0	bag_eqv	#coq-BagPerm-bag_eqv
ref	0	b₁	#coq-BagPerm-b1_3a_15
ref	0	b₂	#coq-BagPerm-b2_3a_16
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	bag_eqv	#coq-BagPerm-bag_eqv
ref	0	x	#coq-BagPerm-x_3a_14
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	b₁	#coq-BagPerm-b1_3a_15
ref	0	x	#coq-BagPerm-x_3a_14
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	b₂	#coq-BagPerm-b2_3a_16
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	is_a_sorting_algorithm'	coq-BagPerm-is_a_sorting_algorithm_27_
def	0	f	coq-BagPerm-f_3a_17
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	al	coq-BagPerm-al_3a_18
ref	0	bag_eqv	#coq-BagPerm-bag_eqv
ref	0	al	#coq-BagPerm-al_3a_18
ref	0	f	#coq-BagPerm-f_3a_17
ref	0	al	#coq-BagPerm-al_3a_18
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	sorted	#coq-Sort-sorted
ref	0	f	#coq-BagPerm-f_3a_17
ref	0	al	#coq-BagPerm-al_3a_18
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	insert_bag	coq-BagPerm-insert_bag
def	0	x	coq-BagPerm-x_3a_19
def	0	l	coq-BagPerm-l_3a_20
ref	0	bag_eqv	#coq-BagPerm-bag_eqv
ref	0	x	#coq-BagPerm-x_3a_19
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	l	#coq-BagPerm-l_3a_20
ref	0	insert	#coq-Sort-insert
ref	0	x	#coq-BagPerm-x_3a_19
ref	0	l	#coq-BagPerm-l_3a_20
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	sort_bag	coq-BagPerm-sort_bag
def	0	l	coq-BagPerm-l_3a_21
ref	0	bag_eqv	#coq-BagPerm-bag_eqv
ref	0	l	#coq-BagPerm-l_3a_21
ref	0	sort	#coq-Sort-sort
ref	0	l	#coq-BagPerm-l_3a_21
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	insertion_sort_correct	coq-BagPerm-insertion_sort_correct
ref	0	is_a_sorting_algorithm'	#coq-BagPerm-is_a_sorting_algorithm_27_
ref	0	sort	#coq-Sort-sort
ref	0	sort_bag	#coq-BagPerm-sort_bag
ref	0	sort_sorted	#coq-Sort-sort_sorted
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	manual_grade_for_permutations_vs_multiset	coq-BagPerm-manual_grade_for_permutations_vs_multiset
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
def	0	perm_bag	coq-BagPerm-perm_bag
def	0	al	coq-BagPerm-al_3a_22
def	0	bl	coq-BagPerm-bl_3a_23
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	Permutation	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Permutation.html#Permutation
ref	0	al	#coq-BagPerm-al_3a_22
ref	0	bl	#coq-BagPerm-bl_3a_23
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	bag_eqv	#coq-BagPerm-bag_eqv
ref	0	al	#coq-BagPerm-al_3a_22
ref	0	bl	#coq-BagPerm-bl_3a_23
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	bag_nil_inv	coq-BagPerm-bag_nil_inv
def	0	b	coq-BagPerm-b_3a_24
ref	0	bag_eqv	#coq-BagPerm-bag_eqv
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	b	#coq-BagPerm-b_3a_24
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	b	#coq-BagPerm-b_3a_24
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	bag_cons_inv	coq-BagPerm-bag_cons_inv
def	0	l	coq-BagPerm-l_3a_25
def	0	x	coq-BagPerm-x_3a_26
def	0	n	coq-BagPerm-n_3a_27
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-BagPerm-n_3a_27
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	count	#coq-BagPerm-count
ref	0	x	#coq-BagPerm-x_3a_26
ref	0	l	#coq-BagPerm-l_3a_25
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	l₁	coq-BagPerm-l1_3a_28
def	0	l₂	coq-BagPerm-l2_3a_29
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	l	#coq-BagPerm-l_3a_25
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	l₁	#coq-BagPerm-l1_3a_28
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	x	#coq-BagPerm-x_3a_26
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	l₂	#coq-BagPerm-l2_3a_29
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	count	#coq-BagPerm-count
ref	0	x	#coq-BagPerm-x_3a_26
ref	0	l₁	#coq-BagPerm-l1_3a_28
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	l₂	#coq-BagPerm-l2_3a_29
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-BagPerm-n_3a_27
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
def	0	count_insert_other	coq-BagPerm-count_insert_other
def	0	l₁	coq-BagPerm-l1_3a_30
def	0	l₂	coq-BagPerm-l2_3a_31
def	0	x	coq-BagPerm-x_3a_32
def	0	y	coq-BagPerm-y_3a_33
ref	0	y	#coq-BagPerm-y_3a_33
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	x	#coq-BagPerm-x_3a_32
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	count	#coq-BagPerm-count
ref	0	y	#coq-BagPerm-y_3a_33
ref	0	l₁	#coq-BagPerm-l1_3a_30
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	x	#coq-BagPerm-x_3a_32
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	l₂	#coq-BagPerm-l2_3a_31
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	count	#coq-BagPerm-count
ref	0	y	#coq-BagPerm-y_3a_33
ref	0	l₁	#coq-BagPerm-l1_3a_30
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	l₂	#coq-BagPerm-l2_3a_31
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
def	0	bag_perm	coq-BagPerm-bag_perm
def	0	al	coq-BagPerm-al_3a_34
def	0	bl	coq-BagPerm-bl_3a_35
ref	0	bag_eqv	#coq-BagPerm-bag_eqv
ref	0	al	#coq-BagPerm-al_3a_34
ref	0	bl	#coq-BagPerm-bl_3a_35
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Permutation	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Permutation.html#Permutation
ref	0	al	#coq-BagPerm-al_3a_34
ref	0	bl	#coq-BagPerm-bl_3a_35
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
def	0	bag_eqv_iff_perm	coq-BagPerm-bag_eqv_iff_perm
def	0	al	coq-BagPerm-al_3a_36
def	0	bl	coq-BagPerm-bl_3a_37
ref	0	bag_eqv	#coq-BagPerm-bag_eqv
ref	0	al	#coq-BagPerm-al_3a_36
ref	0	bl	#coq-BagPerm-bl_3a_37
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	Permutation	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Permutation.html#Permutation
ref	0	al	#coq-BagPerm-al_3a_36
ref	0	bl	#coq-BagPerm-bl_3a_37
ref	0	bag_perm	#coq-BagPerm-bag_perm
ref	0	perm_bag	#coq-BagPerm-perm_bag
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
def	0	sort_specifications_equivalent	coq-BagPerm-sort_specifications_equivalent
def	0	sort	coq-BagPerm-sort_3a_38
ref	0	is_a_sorting_algorithm	#coq-Sort-is_a_sorting_algorithm
ref	0	sort	#coq-BagPerm-sort_3a_38
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	is_a_sorting_algorithm'	#coq-BagPerm-is_a_sorting_algorithm_27_
ref	0	sort	#coq-BagPerm-sort_3a_38
ref	0	is_a_sorting_algorithm	#coq-Sort-is_a_sorting_algorithm
ref	0	is_a_sorting_algorithm'	#coq-BagPerm-is_a_sorting_algorithm_27_
ref	0	bag_eqv_iff_perm	#coq-BagPerm-bag_eqv_iff_perm
"#

end VFA.BagPerm.CoqLinks

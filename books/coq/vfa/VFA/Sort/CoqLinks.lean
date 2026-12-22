/-!
The identifier links of the Coq blocks of `VFA.Sort`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace VFA.Sort.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
def	0	insert	coq-Sort-insert
def	0	i	coq-Sort-i_3a_1
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	l	coq-Sort-l_3a_2
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	l	#coq-Sort-l_3a_2
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	i	#coq-Sort-i_3a_1
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	i	#coq-Sort-i_3a_1
ref	0	<=?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	i	#coq-Sort-i_3a_1
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	insert	@Sort
ref	0	i	#coq-Sort-i_3a_1
def	0	sort	coq-Sort-sort
def	0	l	coq-Sort-l_3a_5
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	l	#coq-Sort-l_3a_5
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	insert	#coq-Sort-insert
ref	0	sort	@Sort
def	0	sort_pi	coq-Sort-sort_pi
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

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
ref	0	insert	#coq-Sort-insert
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	sorted	coq-Sort-sorted
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	sorted_nil	coq-Sort-sorted_nil
ref	0	sorted	@Sort
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
def	0	sorted_1	coq-Sort-sorted_1
def	0	x	coq-Sort-x_3a_10
ref	0	sorted	@Sort
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	x	#coq-Sort-x_3a_10
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
def	0	sorted_cons	coq-Sort-sorted_cons
def	0	x	coq-Sort-x_3a_11
def	0	y	coq-Sort-y_3a_12
def	0	l	coq-Sort-l_3a_13
ref	0	x	#coq-Sort-x_3a_11
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	y	#coq-Sort-y_3a_12
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	sorted	@Sort
ref	0	y	#coq-Sort-y_3a_12
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	l	#coq-Sort-l_3a_13
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	sorted	@Sort
ref	0	x	#coq-Sort-x_3a_11
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	y	#coq-Sort-y_3a_12
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	l	#coq-Sort-l_3a_13
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
ref	0	nth	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#nth
def	0	A	coq-Sort-A_3a_14
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	A	#coq-Sort-A_3a_14
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	A	#coq-Sort-A_3a_14
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	A	#coq-Sort-A_3a_14
ref	0	nth_error	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#nth_error
def	0	A	coq-Sort-A_3a_15
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	A	#coq-Sort-A_3a_15
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	A	#coq-Sort-A_3a_15
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	sorted''	coq-Sort-sorted_27__27_
def	0	al	coq-Sort-al_3a_16
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	i	coq-Sort-i_3a_17
def	0	j	coq-Sort-j_3a_18
ref	0	i	#coq-Sort-i_3a_17
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x_'<'_x
ref	0	j	#coq-Sort-j_3a_18
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x_'<'_x
ref	0	length	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#length
ref	0	al	#coq-Sort-al_3a_16
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nth	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#nth
ref	0	i	#coq-Sort-i_3a_17
ref	0	al	#coq-Sort-al_3a_16
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	nth	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#nth
ref	0	j	#coq-Sort-j_3a_18
ref	0	al	#coq-Sort-al_3a_16
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	sorted'	coq-Sort-sorted_27_
def	0	al	coq-Sort-al_3a_19
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	i	coq-Sort-i_3a_20
def	0	j	coq-Sort-j_3a_21
def	0	iv	coq-Sort-iv_3a_22
def	0	jv	coq-Sort-jv_3a_23
ref	0	i	#coq-Sort-i_3a_20
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	j	#coq-Sort-j_3a_21
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nth_error	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#nth_error
ref	0	al	#coq-Sort-al_3a_19
ref	0	i	#coq-Sort-i_3a_20
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	iv	#coq-Sort-iv_3a_22
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nth_error	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#nth_error
ref	0	al	#coq-Sort-al_3a_19
ref	0	j	#coq-Sort-j_3a_21
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	jv	#coq-Sort-jv_3a_23
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	iv	#coq-Sort-iv_3a_22
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	jv	#coq-Sort-jv_3a_23
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	is_a_sorting_algorithm	coq-Sort-is_a_sorting_algorithm
def	0	f	coq-Sort-f_3a_24
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	al	coq-Sort-al_3a_25
ref	0	Permutation	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Permutation.html#Permutation
ref	0	al	#coq-Sort-al_3a_25
ref	0	f	#coq-Sort-f_3a_24
ref	0	al	#coq-Sort-al_3a_25
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	sorted	#coq-Sort-sorted
ref	0	f	#coq-Sort-f_3a_24
ref	0	al	#coq-Sort-al_3a_25
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	insert_sorted	coq-Sort-insert_sorted
def	0	a	coq-Sort-a_3a_26
def	0	l	coq-Sort-l_3a_27
ref	0	sorted	#coq-Sort-sorted
ref	0	l	#coq-Sort-l_3a_27
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	sorted	#coq-Sort-sorted
ref	0	insert	#coq-Sort-insert
ref	0	a	#coq-Sort-a_3a_26
ref	0	l	#coq-Sort-l_3a_27
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	sort_sorted	coq-Sort-sort_sorted
def	0	l	coq-Sort-l_3a_28
ref	0	sorted	#coq-Sort-sorted
ref	0	sort	#coq-Sort-sort
ref	0	l	#coq-Sort-l_3a_28
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	insert_perm	coq-Sort-insert_perm
def	0	x	coq-Sort-x_3a_29
def	0	l	coq-Sort-l_3a_30
ref	0	Permutation	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Permutation.html#Permutation
ref	0	x	#coq-Sort-x_3a_29
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	l	#coq-Sort-l_3a_30
ref	0	insert	#coq-Sort-insert
ref	0	x	#coq-Sort-x_3a_29
ref	0	l	#coq-Sort-l_3a_30
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
def	0	sort_perm	coq-Sort-sort_perm
def	0	l	coq-Sort-l_3a_31
ref	0	Permutation	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Permutation.html#Permutation
ref	0	l	#coq-Sort-l_3a_31
ref	0	sort	#coq-Sort-sort
ref	0	l	#coq-Sort-l_3a_31
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	insertion_sort_correct	coq-Sort-insertion_sort_correct
ref	0	is_a_sorting_algorithm	#coq-Sort-is_a_sorting_algorithm
ref	0	sort	#coq-Sort-sort
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	sorted_sorted'	coq-Sort-sorted_sorted_27_
def	0	al	coq-Sort-al_3a_32
ref	0	sorted	#coq-Sort-sorted
ref	0	al	#coq-Sort-al_3a_32
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	sorted'	#coq-Sort-sorted_27_
ref	0	al	#coq-Sort-al_3a_32
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
def	0	sorted'_sorted	coq-Sort-sorted_27__sorted
def	0	al	coq-Sort-al_3a_33
ref	0	sorted'	#coq-Sort-sorted_27_
ref	0	al	#coq-Sort-al_3a_33
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	sorted	#coq-Sort-sorted
ref	0	al	#coq-Sort-al_3a_33
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
def	0	nth_error_insert	coq-Sort-nth_error_insert
def	0	l	coq-Sort-l_3a_34
def	0	a	coq-Sort-a_3a_35
def	0	i	coq-Sort-i_3a_36
def	0	iv	coq-Sort-iv_3a_37
ref	0	nth_error	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#nth_error
ref	0	insert	#coq-Sort-insert
ref	0	a	#coq-Sort-a_3a_35
ref	0	l	#coq-Sort-l_3a_34
ref	0	i	#coq-Sort-i_3a_36
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	iv	#coq-Sort-iv_3a_37
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	a	#coq-Sort-a_3a_35
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	iv	#coq-Sort-iv_3a_37
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	i'	coq-Sort-i_27__3a_38
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	nth_error	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#nth_error
ref	0	l	#coq-Sort-l_3a_34
ref	0	i'	#coq-Sort-i_27__3a_38
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	iv	#coq-Sort-iv_3a_37
def	0	insert_sorted'	coq-Sort-insert_sorted_27_
def	0	a	coq-Sort-a_3a_39
def	0	l	coq-Sort-l_3a_40
ref	0	sorted'	#coq-Sort-sorted_27_
ref	0	l	#coq-Sort-l_3a_40
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	sorted'	#coq-Sort-sorted_27_
ref	0	insert	#coq-Sort-insert
ref	0	a	#coq-Sort-a_3a_39
ref	0	l	#coq-Sort-l_3a_40
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
def	0	sort_sorted'	coq-Sort-sort_sorted_27_
def	0	l	coq-Sort-l_3a_41
ref	0	sorted'	#coq-Sort-sorted_27_
ref	0	sort	#coq-Sort-sort
ref	0	l	#coq-Sort-l_3a_41
ref	0	sorted'	#coq-Sort-sorted_27_
ref	0	insert_sorted'	#coq-Sort-insert_sorted_27_
"#

end VFA.Sort.CoqLinks

/-!
The identifier links of the Coq blocks of `VFA.Selection`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace VFA.Selection.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
def	0	select	coq-Selection-select
def	0	x	coq-Selection-x_3a_1
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	l	coq-Selection-l_3a_2
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	l	#coq-Selection-l_3a_2
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	x	#coq-Selection-x_3a_1
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	x	#coq-Selection-x_3a_1
ref	0	<=?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#0f31f5c1c6b6a21a3a187247222bc9e4
def	0	j	coq-Selection-j_3a_7
def	0	l'	coq-Selection-l_27__3a_8
ref	0	select	@Selection
ref	0	x	#coq-Selection-x_3a_1
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	j	#coq-Selection-j_3a_7
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	l'	#coq-Selection-l_27__3a_8
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
def	0	j	coq-Selection-j_3a_5
def	0	l'	coq-Selection-l_27__3a_6
ref	0	select	@Selection
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	j	#coq-Selection-j_3a_5
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	x	#coq-Selection-x_3a_1
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	l'	#coq-Selection-l_27__3a_6
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	selsort	coq-Selection-selsort
def	0	l	coq-Selection-l_3a_9
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	l	#coq-Selection-l_3a_9
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
def	0	y	coq-Selection-y_3a_12
def	0	r'	coq-Selection-r_27__3a_13
ref	0	select	#coq-Selection-select
ref	0	y	#coq-Selection-y_3a_12
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	selsort	@Selection
ref	0	r'	#coq-Selection-r_27__3a_13
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	l	coq-Selection-l_3a_14
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	n	coq-Selection-n_3a_15
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	l	#coq-Selection-l_3a_14
ref	0	n	#coq-Selection-n_3a_15
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
def	0	y	coq-Selection-y_3a_19
def	0	r'	coq-Selection-r_27__3a_20
ref	0	select	#coq-Selection-select
ref	0	y	#coq-Selection-y_3a_19
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	selsort	@Selection
ref	0	r'	#coq-Selection-r_27__3a_20
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	out_of_fuel	coq-Selection-out_of_fuel
ref	0	selsort	#coq-Selection-selsort
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	extra_fuel	coq-Selection-extra_fuel
ref	0	selsort	#coq-Selection-selsort
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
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
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	selection_sort	coq-Selection-selection_sort
def	0	l	coq-Selection-l_3a_21
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	selsort	#coq-Selection-selsort
ref	0	l	#coq-Selection-l_3a_21
ref	0	length	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#length
ref	0	l	#coq-Selection-l_3a_21
def	0	sort_pi	coq-Selection-sort_pi
ref	0	selection_sort	#coq-Selection-selection_sort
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
ref	0	selection_sort	#coq-Selection-selection_sort
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	sorted	coq-Selection-sorted
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	sorted_nil	coq-Selection-sorted_nil
ref	0	sorted	@Selection
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
def	0	sorted_1	coq-Selection-sorted_1
def	0	i	coq-Selection-i_3a_24
ref	0	sorted	@Selection
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	i	#coq-Selection-i_3a_24
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
def	0	sorted_cons	coq-Selection-sorted_cons
def	0	i	coq-Selection-i_3a_25
def	0	j	coq-Selection-j_3a_26
def	0	l	coq-Selection-l_3a_27
ref	0	i	#coq-Selection-i_3a_25
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	j	#coq-Selection-j_3a_26
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	sorted	@Selection
ref	0	j	#coq-Selection-j_3a_26
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	l	#coq-Selection-l_3a_27
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	sorted	@Selection
ref	0	i	#coq-Selection-i_3a_25
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	j	#coq-Selection-j_3a_26
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	l	#coq-Selection-l_3a_27
ref	0	sorted	#coq-Selection-sorted
def	0	is_a_sorting_algorithm	coq-Selection-is_a_sorting_algorithm
def	0	f	coq-Selection-f_3a_28
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	al	coq-Selection-al_3a_29
ref	0	Permutation	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Permutation.html#Permutation
ref	0	al	#coq-Selection-al_3a_29
ref	0	f	#coq-Selection-f_3a_28
ref	0	al	#coq-Selection-al_3a_29
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	sorted	#coq-Selection-sorted
ref	0	f	#coq-Selection-f_3a_28
ref	0	al	#coq-Selection-al_3a_29
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	pairs_example	coq-Selection-pairs_example
def	0	a	coq-Selection-a_3a_30
def	0	c	coq-Selection-c_3a_31
def	0	x	coq-Selection-x_3a_32
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	b	coq-Selection-b_3a_33
def	0	d	coq-Selection-d_3a_34
def	0	l	coq-Selection-l_3a_35
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	a	#coq-Selection-a_3a_30
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	b	#coq-Selection-b_3a_33
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	c	coq-Selection-c_3a_36
def	0	d	coq-Selection-d_3a_37
ref	0	select	#coq-Selection-select
ref	0	x	#coq-Selection-x_3a_32
ref	0	l	#coq-Selection-l_3a_35
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	c	#coq-Selection-c_3a_36
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	d	#coq-Selection-d_3a_37
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	a	#coq-Selection-a_3a_30
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	b	#coq-Selection-b_3a_33
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	select	#coq-Selection-select
ref	0	x	#coq-Selection-x_3a_32
ref	0	l	#coq-Selection-l_3a_35
ref	0	select	#coq-Selection-select
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	select_perm	coq-Selection-select_perm
def	0	x	coq-Selection-x_3a_38
def	0	l	coq-Selection-l_3a_39
def	0	y	coq-Selection-y_3a_40
def	0	r	coq-Selection-r_3a_41
ref	0	select	#coq-Selection-select
ref	0	x	#coq-Selection-x_3a_38
ref	0	l	#coq-Selection-l_3a_39
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	y	#coq-Selection-y_3a_40
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	r	#coq-Selection-r_3a_41
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Permutation	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Permutation.html#Permutation
ref	0	x	#coq-Selection-x_3a_38
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	l	#coq-Selection-l_3a_39
ref	0	y	#coq-Selection-y_3a_40
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	r	#coq-Selection-r_3a_41
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	select_rest_length	coq-Selection-select_rest_length
def	0	x	coq-Selection-x_3a_42
def	0	l	coq-Selection-l_3a_43
def	0	y	coq-Selection-y_3a_44
def	0	r	coq-Selection-r_3a_45
ref	0	select	#coq-Selection-select
ref	0	x	#coq-Selection-x_3a_42
ref	0	l	#coq-Selection-l_3a_43
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	y	#coq-Selection-y_3a_44
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	r	#coq-Selection-r_3a_45
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	length	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#length
ref	0	l	#coq-Selection-l_3a_43
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	length	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#length
ref	0	r	#coq-Selection-r_3a_45
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
def	0	selsort_perm	coq-Selection-selsort_perm
def	0	n	coq-Selection-n_3a_46
def	0	l	coq-Selection-l_3a_47
ref	0	length	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#length
ref	0	l	#coq-Selection-l_3a_47
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Selection-n_3a_46
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Permutation	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Permutation.html#Permutation
ref	0	l	#coq-Selection-l_3a_47
ref	0	selsort	#coq-Selection-selsort
ref	0	l	#coq-Selection-l_3a_47
ref	0	n	#coq-Selection-n_3a_46
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	selection_sort_perm	coq-Selection-selection_sort_perm
def	0	l	coq-Selection-l_3a_48
ref	0	Permutation	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Permutation.html#Permutation
ref	0	l	#coq-Selection-l_3a_48
ref	0	selection_sort	#coq-Selection-selection_sort
ref	0	l	#coq-Selection-l_3a_48
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	select_fst_leq	coq-Selection-select_fst_leq
def	0	al	coq-Selection-al_3a_49
def	0	bl	coq-Selection-bl_3a_50
def	0	x	coq-Selection-x_3a_51
def	0	y	coq-Selection-y_3a_52
ref	0	select	#coq-Selection-select
ref	0	x	#coq-Selection-x_3a_51
ref	0	al	#coq-Selection-al_3a_49
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	y	#coq-Selection-y_3a_52
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	bl	#coq-Selection-bl_3a_50
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	y	#coq-Selection-y_3a_52
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	x	#coq-Selection-x_3a_51
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
def	0	le_all	coq-Selection-le_all
def	0	x	coq-Selection-x_3a_53
def	0	xs	coq-Selection-xs_3a_54
ref	0	Forall	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#Forall
def	0	y	coq-Selection-y_3a_55
ref	0	x	#coq-Selection-x_3a_53
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	y	#coq-Selection-y_3a_55
ref	0	xs	#coq-Selection-xs_3a_54
ref	0	le_all	#coq-Selection-le_all
def	0	"	coq-Selection-12cce3e56e9b6a51ef7d353f839ebc56
ref	0	le_all	#coq-Selection-le_all
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
def	0	le_all__le_one	coq-Selection-le_all__le_one
def	0	lst	coq-Selection-lst_3a_56
def	0	y	coq-Selection-y_3a_57
def	0	n	coq-Selection-n_3a_58
ref	0	y	#coq-Selection-y_3a_57
ref	0	<=*	#coq-Selection-12cce3e56e9b6a51ef7d353f839ebc56
ref	0	lst	#coq-Selection-lst_3a_56
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	In	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#In
ref	0	n	#coq-Selection-n_3a_58
ref	0	lst	#coq-Selection-lst_3a_56
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	y	#coq-Selection-y_3a_57
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	n	#coq-Selection-n_3a_58
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
def	0	select_smallest	coq-Selection-select_smallest
def	0	al	coq-Selection-al_3a_59
def	0	bl	coq-Selection-bl_3a_60
def	0	x	coq-Selection-x_3a_61
def	0	y	coq-Selection-y_3a_62
ref	0	select	#coq-Selection-select
ref	0	x	#coq-Selection-x_3a_61
ref	0	al	#coq-Selection-al_3a_59
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	y	#coq-Selection-y_3a_62
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	bl	#coq-Selection-bl_3a_60
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	y	#coq-Selection-y_3a_62
ref	0	<=*	#coq-Selection-12cce3e56e9b6a51ef7d353f839ebc56
ref	0	bl	#coq-Selection-bl_3a_60
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
def	0	select_in	coq-Selection-select_in
def	0	al	coq-Selection-al_3a_63
def	0	bl	coq-Selection-bl_3a_64
def	0	x	coq-Selection-x_3a_65
def	0	y	coq-Selection-y_3a_66
ref	0	select	#coq-Selection-select
ref	0	x	#coq-Selection-x_3a_65
ref	0	al	#coq-Selection-al_3a_63
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	y	#coq-Selection-y_3a_66
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	bl	#coq-Selection-bl_3a_64
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	In	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#In
ref	0	y	#coq-Selection-y_3a_66
ref	0	x	#coq-Selection-x_3a_65
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	al	#coq-Selection-al_3a_63
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
def	0	cons_of_small_maintains_sort	coq-Selection-cons_of_small_maintains_sort
def	0	bl	coq-Selection-bl_3a_67
def	0	y	coq-Selection-y_3a_68
def	0	n	coq-Selection-n_3a_69
ref	0	n	#coq-Selection-n_3a_69
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	length	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#length
ref	0	bl	#coq-Selection-bl_3a_67
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	y	#coq-Selection-y_3a_68
ref	0	<=*	#coq-Selection-12cce3e56e9b6a51ef7d353f839ebc56
ref	0	bl	#coq-Selection-bl_3a_67
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	sorted	#coq-Selection-sorted
ref	0	selsort	#coq-Selection-selsort
ref	0	bl	#coq-Selection-bl_3a_67
ref	0	n	#coq-Selection-n_3a_69
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	sorted	#coq-Selection-sorted
ref	0	y	#coq-Selection-y_3a_68
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	selsort	#coq-Selection-selsort
ref	0	bl	#coq-Selection-bl_3a_67
ref	0	n	#coq-Selection-n_3a_69
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
def	0	selsort_sorted	coq-Selection-selsort_sorted
def	0	n	coq-Selection-n_3a_70
def	0	al	coq-Selection-al_3a_71
ref	0	length	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#length
ref	0	al	#coq-Selection-al_3a_71
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Selection-n_3a_70
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	sorted	#coq-Selection-sorted
ref	0	selsort	#coq-Selection-selsort
ref	0	al	#coq-Selection-al_3a_71
ref	0	n	#coq-Selection-n_3a_70
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
def	0	selection_sort_sorted	coq-Selection-selection_sort_sorted
def	0	al	coq-Selection-al_3a_72
ref	0	sorted	#coq-Selection-sorted
ref	0	selection_sort	#coq-Selection-selection_sort
ref	0	al	#coq-Selection-al_3a_72
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
def	0	selection_sort_is_correct	coq-Selection-selection_sort_is_correct
ref	0	is_a_sorting_algorithm	#coq-Selection-is_a_sorting_algorithm
ref	0	selection_sort	#coq-Selection-selection_sort
"#

/-- Links of the Coq block `(links := 22)`. -/
def b22 : String := r#"
ref	0	Recdef	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.funind.Recdef.html#
"#

/-- Links of the Coq block `(links := 23)`. -/
def b23 : String := r#"
def	0	l	coq-Selection-l_3a_73
ref	0	length	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#length
ref	1	l	#coq-Selection-l_3a_73
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
def	0	y	coq-Selection-y_3a_76
def	0	r'	coq-Selection-r_27__3a_77
ref	0	select	#coq-Selection-select
ref	0	y	#coq-Selection-y_3a_76
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	selsort'	@Selection
ref	0	r'	#coq-Selection-r_27__3a_77
"#

/-- Links of the Coq block `(links := 24)`. -/
def b24 : String := r#"
ref	0	select_rest_length	#coq-Selection-select_rest_length
"#

/-- Links of the Coq block `(links := 25)`. -/
def b25 : String := r#"
def	0	selsort'_example	coq-Selection-selsort_27__example
ref	0	selsort'	@Selection
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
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
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
"#

/-- Links of the Coq block `(links := 26)`. -/
def b26 : String := r#"
ref	0	selsort'_equation	@Selection
"#

/-- Links of the Coq block `(links := 27)`. -/
def b27 : String := r#"
def	0	selsort'_perm	coq-Selection-selsort_27__perm
def	0	n	coq-Selection-n_3a_102
def	0	l	coq-Selection-l_3a_103
ref	0	length	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#length
ref	0	l	#coq-Selection-l_3a_103
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Selection-n_3a_102
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Permutation	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Permutation.html#Permutation
ref	0	l	#coq-Selection-l_3a_103
ref	0	selsort'	@Selection
ref	0	l	#coq-Selection-l_3a_103
"#

/-- Links of the Coq block `(links := 28)`. -/
def b28 : String := r#"
def	0	cons_of_small_maintains_sort'	coq-Selection-cons_of_small_maintains_sort_27_
def	0	bl	coq-Selection-bl_3a_104
def	0	y	coq-Selection-y_3a_105
ref	0	y	#coq-Selection-y_3a_105
ref	0	<=*	#coq-Selection-12cce3e56e9b6a51ef7d353f839ebc56
ref	0	bl	#coq-Selection-bl_3a_104
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	sorted	#coq-Selection-sorted
ref	0	selsort'	@Selection
ref	0	bl	#coq-Selection-bl_3a_104
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	sorted	#coq-Selection-sorted
ref	0	y	#coq-Selection-y_3a_105
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	selsort'	@Selection
ref	0	bl	#coq-Selection-bl_3a_104
"#

/-- Links of the Coq block `(links := 29)`. -/
def b29 : String := r#"
def	0	selsort'_sorted	coq-Selection-selsort_27__sorted
def	0	n	coq-Selection-n_3a_106
def	0	al	coq-Selection-al_3a_107
ref	0	length	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#length
ref	0	al	#coq-Selection-al_3a_107
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Selection-n_3a_106
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	sorted	#coq-Selection-sorted
ref	0	selsort'	@Selection
ref	0	al	#coq-Selection-al_3a_107
"#

/-- Links of the Coq block `(links := 30)`. -/
def b30 : String := r#"
def	0	selsort'_is_correct	coq-Selection-selsort_27__is_correct
ref	0	is_a_sorting_algorithm	#coq-Selection-is_a_sorting_algorithm
ref	0	selsort'	@Selection
"#

/-- Links of the Coq block `(links := 31)`. -/
def b31 : String := r#"
ref	0	Multiset	@Multiset
"#

/-- Links of the Coq block `(links := 32)`. -/
def b32 : String := r#"
def	0	select_contents	coq-Selection-select_contents
def	0	al	coq-Selection-al_3a_108
def	0	bl	coq-Selection-bl_3a_109
def	0	x	coq-Selection-x_3a_110
def	0	y	coq-Selection-y_3a_111
ref	0	select	#coq-Selection-select
ref	0	x	#coq-Selection-x_3a_110
ref	0	al	#coq-Selection-al_3a_108
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	y	#coq-Selection-y_3a_111
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	bl	#coq-Selection-bl_3a_109
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	union	#coq-Multiset-union
ref	0	singleton	#coq-Multiset-singleton
ref	0	x	#coq-Selection-x_3a_110
ref	0	contents	#coq-Multiset-contents
ref	0	al	#coq-Selection-al_3a_108
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	union	#coq-Multiset-union
ref	0	singleton	#coq-Multiset-singleton
ref	0	y	#coq-Selection-y_3a_111
ref	0	contents	#coq-Multiset-contents
ref	0	bl	#coq-Selection-bl_3a_109
"#

/-- Links of the Coq block `(links := 33)`. -/
def b33 : String := r#"
def	0	selection_sort_contents	coq-Selection-selection_sort_contents
def	0	n	coq-Selection-n_3a_112
def	0	l	coq-Selection-l_3a_113
ref	0	length	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#length
ref	0	l	#coq-Selection-l_3a_113
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Selection-n_3a_112
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	contents	#coq-Multiset-contents
ref	0	l	#coq-Selection-l_3a_113
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	contents	#coq-Multiset-contents
ref	0	selection_sort	#coq-Selection-selection_sort
ref	0	l	#coq-Selection-l_3a_113
"#

/-- Links of the Coq block `(links := 34)`. -/
def b34 : String := r#"
def	0	sorted_iff_sorted	coq-Selection-sorted_iff_sorted
def	0	l	coq-Selection-l_3a_114
ref	0	sorted	#coq-Selection-sorted
ref	0	l	#coq-Selection-l_3a_114
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	Sort.sorted	#coq-Sort-sorted
ref	0	l	#coq-Selection-l_3a_114
"#

/-- Links of the Coq block `(links := 35)`. -/
def b35 : String := r#"
def	0	selection_sort_correct'	coq-Selection-selection_sort_correct_27_
ref	0	is_a_sorting_algorithm'	#coq-Multiset-is_a_sorting_algorithm_27_
ref	0	selection_sort	#coq-Selection-selection_sort
"#

end VFA.Selection.CoqLinks

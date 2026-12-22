/-!
The identifier links of the Coq blocks of `VFA.Merge`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace VFA.Merge.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	Perm	@Perm
ref	0	Sort	@Sort
ref	0	Recdef	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.funind.Recdef.html#
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	split	coq-Merge-split
def	0	X	coq-Merge-X_3a_1
def	0	l	coq-Merge-l_3a_2
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	X	#coq-Merge-X_3a_1
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	X	#coq-Merge-X_3a_1
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	X	#coq-Merge-X_3a_1
ref	0	l	#coq-Merge-l_3a_2
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
def	0	l₁	coq-Merge-l1_3a_5
def	0	l₂	coq-Merge-l2_3a_6
ref	0	split	@Merge
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	l₁	#coq-Merge-l1_3a_5
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	l₂	#coq-Merge-l2_3a_6
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	split_len_first_try	coq-Merge-split_len_first_try
def	0	X	coq-Merge-X_3a_7
def	0	l	coq-Merge-l_3a_8
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	X	#coq-Merge-X_3a_7
def	0	l₁	coq-Merge-l1_3a_9
def	0	l₂	coq-Merge-l2_3a_10
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	X	#coq-Merge-X_3a_7
ref	0	split	#coq-Merge-split
ref	0	l	#coq-Merge-l_3a_8
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	l₁	#coq-Merge-l1_3a_9
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	l₂	#coq-Merge-l2_3a_10
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	length	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#length
ref	0	l₁	#coq-Merge-l1_3a_9
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	length	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#length
ref	0	l	#coq-Merge-l_3a_8
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	length	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#length
ref	0	l₂	#coq-Merge-l2_3a_10
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	length	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#length
ref	0	l	#coq-Merge-l_3a_8
ref	1	split	#coq-Merge-split
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	list_ind2_principle	coq-Merge-list_ind2_principle
def	0	A	coq-Merge-A_3a_11
def	0	P	coq-Merge-P_3a_12
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	A	#coq-Merge-A_3a_11
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Merge-P_3a_12
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	a	coq-Merge-a_3a_13
ref	0	A	#coq-Merge-A_3a_11
ref	0	P	#coq-Merge-P_3a_12
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	a	#coq-Merge-a_3a_13
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	a	coq-Merge-a_3a_14
def	0	b	coq-Merge-b_3a_15
ref	0	A	#coq-Merge-A_3a_11
def	0	l	coq-Merge-l_3a_16
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	A	#coq-Merge-A_3a_11
ref	0	P	#coq-Merge-P_3a_12
ref	0	l	#coq-Merge-l_3a_16
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Merge-P_3a_12
ref	0	a	#coq-Merge-a_3a_14
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	b	#coq-Merge-b_3a_15
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	l	#coq-Merge-l_3a_16
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	l	coq-Merge-l_3a_17
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	A	#coq-Merge-A_3a_11
ref	0	P	#coq-Merge-P_3a_12
ref	0	l	#coq-Merge-l_3a_17
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	split_len'	coq-Merge-split_len_27_
ref	0	list_ind2_principle	#coq-Merge-list_ind2_principle
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	X	coq-Merge-X_3a_18
def	0	l	coq-Merge-l_3a_19
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	X	#coq-Merge-X_3a_18
def	0	l₁	coq-Merge-l1_3a_20
def	0	l₂	coq-Merge-l2_3a_21
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	X	#coq-Merge-X_3a_18
ref	0	split	#coq-Merge-split
ref	0	l	#coq-Merge-l_3a_19
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	l₁	#coq-Merge-l1_3a_20
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	l₂	#coq-Merge-l2_3a_21
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	length	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#length
ref	0	l₁	#coq-Merge-l1_3a_20
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	length	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#length
ref	0	l	#coq-Merge-l_3a_19
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	length	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#length
ref	0	l₂	#coq-Merge-l2_3a_21
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	length	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#length
ref	0	l	#coq-Merge-l_3a_19
ref	0	list_ind2_principle	#coq-Merge-list_ind2_principle
ref	0	split	#coq-Merge-split
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	list_ind2	coq-Merge-list_ind2
def	0	A	coq-Merge-A_3a_22
def	0	P	coq-Merge-P_3a_23
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	A	#coq-Merge-A_3a_22
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Merge-P_3a_23
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	a	coq-Merge-a_3a_24
ref	0	A	#coq-Merge-A_3a_22
ref	0	P	#coq-Merge-P_3a_23
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	a	#coq-Merge-a_3a_24
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	a	coq-Merge-a_3a_25
def	0	b	coq-Merge-b_3a_26
ref	0	A	#coq-Merge-A_3a_22
def	0	l	coq-Merge-l_3a_27
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	A	#coq-Merge-A_3a_22
ref	0	P	#coq-Merge-P_3a_23
ref	0	l	#coq-Merge-l_3a_27
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Merge-P_3a_23
ref	0	a	#coq-Merge-a_3a_25
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	b	#coq-Merge-b_3a_26
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	l	#coq-Merge-l_3a_27
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	l	coq-Merge-l_3a_28
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	A	#coq-Merge-A_3a_22
ref	0	P	#coq-Merge-P_3a_23
ref	0	l	#coq-Merge-l_3a_28
def	0	A	coq-Merge-A_3a_29
def	0	P	coq-Merge-P_3a_30
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	A	#coq-Merge-A_3a_29
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	H	coq-Merge-H_3a_31
ref	0	P	#coq-Merge-P_3a_30
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
def	0	H₀	coq-Merge-H0_3a_33
def	0	a	coq-Merge-a_3a_32
ref	0	A	#coq-Merge-A_3a_29
ref	0	P	#coq-Merge-P_3a_30
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	a	#coq-Merge-a_3a_32
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
def	0	H₁	coq-Merge-H1_3a_37
def	0	a	coq-Merge-a_3a_34
def	0	b	coq-Merge-b_3a_35
ref	0	A	#coq-Merge-A_3a_29
def	0	l	coq-Merge-l_3a_36
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	A	#coq-Merge-A_3a_29
ref	0	P	#coq-Merge-P_3a_30
ref	0	l	#coq-Merge-l_3a_36
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Merge-P_3a_30
ref	0	a	#coq-Merge-a_3a_34
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	b	#coq-Merge-b_3a_35
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	l	#coq-Merge-l_3a_36
def	0	l	coq-Merge-l_3a_38
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	A	#coq-Merge-A_3a_29
ref	0	P	#coq-Merge-P_3a_30
ref	0	l	#coq-Merge-l_3a_38
ref	0	l	#coq-Merge-l_3a_38
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	H	#coq-Merge-H_3a_31
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	H₀	#coq-Merge-H0_3a_33
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	H₁	#coq-Merge-H1_3a_37
ref	0	IH	@Merge
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	split_len	coq-Merge-split_len
def	0	X	coq-Merge-X_3a_41
def	0	l	coq-Merge-l_3a_42
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	X	#coq-Merge-X_3a_41
def	0	l₁	coq-Merge-l1_3a_43
def	0	l₂	coq-Merge-l2_3a_44
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	X	#coq-Merge-X_3a_41
ref	0	split	#coq-Merge-split
ref	0	l	#coq-Merge-l_3a_42
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	l₁	#coq-Merge-l1_3a_43
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	l₂	#coq-Merge-l2_3a_44
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	length	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#length
ref	0	l₁	#coq-Merge-l1_3a_43
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	length	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#length
ref	0	l	#coq-Merge-l_3a_42
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	length	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#length
ref	0	l₂	#coq-Merge-l2_3a_44
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	length	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#length
ref	0	l	#coq-Merge-l_3a_42
ref	0	split_len'	#coq-Merge-split_len_27_
ref	0	list_ind2	#coq-Merge-list_ind2
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	split_perm	coq-Merge-split_perm
def	0	X	coq-Merge-X_3a_45
def	0	l	coq-Merge-l_3a_46
def	0	l₁	coq-Merge-l1_3a_47
def	0	l₂	coq-Merge-l2_3a_48
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	X	#coq-Merge-X_3a_45
ref	0	split	#coq-Merge-split
ref	0	l	#coq-Merge-l_3a_46
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	l₁	#coq-Merge-l1_3a_47
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	l₂	#coq-Merge-l2_3a_48
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Permutation	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Permutation.html#Permutation
ref	0	l	#coq-Merge-l_3a_46
ref	0	l₁	#coq-Merge-l1_3a_47
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	l₂	#coq-Merge-l2_3a_48
ref	0	list_ind2	#coq-Merge-list_ind2
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	merge	coq-Merge-merge
def	0	l₁	coq-Merge-l1_3a_49
def	0	l₂	coq-Merge-l2_3a_50
def	0	merge_aux	coq-Merge-merge_aux_3a_56
def	0	l₂	coq-Merge-l2_3a_52
ref	0	l₁	#coq-Merge-l1_3a_49
ref	0	l₂	#coq-Merge-l2_3a_52
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	l₂	#coq-Merge-l2_3a_52
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	l₁	#coq-Merge-l1_3a_49
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	<=?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	merge	@Merge
ref	0	l₂	#coq-Merge-l2_3a_52
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	merge_aux	@Merge
ref	0	merge_aux	#coq-Merge-merge_aux_3a_56
ref	0	l₂	#coq-Merge-l2_3a_50
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	merge2	coq-Merge-merge2
def	0	x₁	coq-Merge-x1_3a_57
def	0	x₂	coq-Merge-x2_3a_58
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	r₁	coq-Merge-r1_3a_59
def	0	r₂	coq-Merge-r2_3a_60
ref	0	x₁	#coq-Merge-x1_3a_57
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	x₂	#coq-Merge-x2_3a_58
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	merge	#coq-Merge-merge
ref	0	x₁	#coq-Merge-x1_3a_57
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	r₁	#coq-Merge-r1_3a_59
ref	0	x₂	#coq-Merge-x2_3a_58
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	r₂	#coq-Merge-r2_3a_60
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	x₁	#coq-Merge-x1_3a_57
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	merge	#coq-Merge-merge
ref	0	r₁	#coq-Merge-r1_3a_59
ref	0	x₂	#coq-Merge-x2_3a_58
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	r₂	#coq-Merge-r2_3a_60
ref	0	<=?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#0f31f5c1c6b6a21a3a187247222bc9e4
def	0	merge_nil_l	coq-Merge-merge_nil_l
def	0	l	coq-Merge-l_3a_61
ref	0	merge	#coq-Merge-merge
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	l	#coq-Merge-l_3a_61
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	l	#coq-Merge-l_3a_61
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
def	0	l	coq-Merge-l_3a_62
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	length	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#length
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	l	#coq-Merge-l_3a_62
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
def	0	l₁	coq-Merge-l1_3a_65
def	0	l₂	coq-Merge-l2_3a_66
ref	0	split	#coq-Merge-split
ref	0	l	#coq-Merge-l_3a_62
ref	0	merge	#coq-Merge-merge
ref	0	mergesort	@Merge
ref	0	l₁	#coq-Merge-l1_3a_65
ref	0	mergesort	@Merge
ref	0	l₂	#coq-Merge-l2_3a_66
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
ref	0	split	#coq-Merge-split
ref	0	split_len	#coq-Merge-split_len
ref	0	split	#coq-Merge-split
ref	0	split_len	#coq-Merge-split_len
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
ref	0	mergesort_equation	@Merge
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
ref	0	mergesort_ind	@Merge
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
def	0	sorted_merge1	coq-Merge-sorted_merge1
def	0	x	coq-Merge-x_3a_94
def	0	x₁	coq-Merge-x1_3a_95
def	0	l₁	coq-Merge-l1_3a_96
def	0	x₂	coq-Merge-x2_3a_97
def	0	l₂	coq-Merge-l2_3a_98
ref	0	x	#coq-Merge-x_3a_94
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	x₁	#coq-Merge-x1_3a_95
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x	#coq-Merge-x_3a_94
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	x₂	#coq-Merge-x2_3a_97
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	sorted	#coq-Sort-sorted
ref	0	merge	#coq-Merge-merge
ref	0	x₁	#coq-Merge-x1_3a_95
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	l₁	#coq-Merge-l1_3a_96
ref	0	x₂	#coq-Merge-x2_3a_97
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	l₂	#coq-Merge-l2_3a_98
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	sorted	#coq-Sort-sorted
ref	0	x	#coq-Merge-x_3a_94
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	merge	#coq-Merge-merge
ref	0	x₁	#coq-Merge-x1_3a_95
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	l₁	#coq-Merge-l1_3a_96
ref	0	x₂	#coq-Merge-x2_3a_97
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	l₂	#coq-Merge-l2_3a_98
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
def	0	sorted_merge	coq-Merge-sorted_merge
def	0	l₁	coq-Merge-l1_3a_99
ref	0	sorted	#coq-Sort-sorted
ref	0	l₁	#coq-Merge-l1_3a_99
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	l₂	coq-Merge-l2_3a_100
ref	0	sorted	#coq-Sort-sorted
ref	0	l₂	#coq-Merge-l2_3a_100
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	sorted	#coq-Sort-sorted
ref	0	merge	#coq-Merge-merge
ref	0	l₁	#coq-Merge-l1_3a_99
ref	0	l₂	#coq-Merge-l2_3a_100
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
def	0	mergesort_sorts	coq-Merge-mergesort_sorts
def	0	l	coq-Merge-l_3a_101
ref	0	sorted	#coq-Sort-sorted
ref	0	mergesort	@Merge
ref	0	l	#coq-Merge-l_3a_101
ref	0	mergesort_ind	@Merge
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
def	0	merge_perm	coq-Merge-merge_perm
def	0	l₁	coq-Merge-l1_3a_102
def	0	l₂	coq-Merge-l2_3a_103
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	Permutation	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Permutation.html#Permutation
ref	0	l₁	#coq-Merge-l1_3a_102
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	l₂	#coq-Merge-l2_3a_103
ref	0	merge	#coq-Merge-merge
ref	0	l₁	#coq-Merge-l1_3a_102
ref	0	l₂	#coq-Merge-l2_3a_103
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
def	0	mergesort_perm	coq-Merge-mergesort_perm
def	0	l	coq-Merge-l_3a_104
ref	0	Permutation	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Permutation.html#Permutation
ref	0	l	#coq-Merge-l_3a_104
ref	0	mergesort	@Merge
ref	0	l	#coq-Merge-l_3a_104
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
def	0	mergesort_correct	coq-Merge-mergesort_correct
ref	0	is_a_sorting_algorithm	#coq-Sort-is_a_sorting_algorithm
ref	0	mergesort	@Merge
ref	0	mergesort_perm	#coq-Merge-mergesort_perm
ref	0	mergesort_sorts	#coq-Merge-mergesort_sorts
"#

end VFA.Merge.CoqLinks

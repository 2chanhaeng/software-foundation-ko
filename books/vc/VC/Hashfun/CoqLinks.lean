/-!
The identifier links of the Coq blocks of `VC.Hashfun`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace VC.Hashfun.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
def	0	EqDec_string	coq-Hashfun-EqDec_string
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	list_eq_dec	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#list_eq_dec
def	0	hashfun_aux	coq-Hashfun-hashfun_aux
def	0	h	coq-Hashfun-h_3a_1
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
def	0	s	coq-Hashfun-s_3a_2
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
ref	0	s	#coq-Hashfun-s_3a_2
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	h	#coq-Hashfun-h_3a_1
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	hashfun_aux	@Hashfun
ref	1	(	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'mod'_x
ref	0	h	#coq-Hashfun-h_3a_1
ref	0	×	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#d3ea1afb7d81263dc23c4eb0da2a3c4e
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	)	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'mod'_x
ref	0	mod	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'mod'_x
def	0	hashfun	coq-Hashfun-hashfun
def	0	s	coq-Hashfun-s_3a_5
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	hashfun_aux	#coq-Hashfun-hashfun_aux
ref	0	s	#coq-Hashfun-s_3a_5
def	0	hashtable_contents	coq-Hashfun-hashtable_contents
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
def	0	N	coq-Hashfun-N
def	0	N_eq	coq-Hashfun-N_eq
ref	0	N	#coq-Hashfun-N
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	N_eq	#coq-Hashfun-N_eq
ref	0	N	#coq-Hashfun-N
def	0	empty_table	coq-Hashfun-empty_table
ref	0	hashtable_contents	#coq-Hashfun-hashtable_contents
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	N	#coq-Hashfun-N
def	0	list_get	coq-Hashfun-list_get
def	0	s	coq-Hashfun-s_3a_6
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
def	0	al	coq-Hashfun-al_3a_7
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
ref	0	al	#coq-Hashfun-al_3a_7
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	s	#coq-Hashfun-s_3a_6
ref	0	list_get	@Hashfun
ref	0	s	#coq-Hashfun-s_3a_6
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
def	0	list_incr	coq-Hashfun-list_incr
def	0	s	coq-Hashfun-s_3a_10
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
def	0	al	coq-Hashfun-al_3a_11
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
ref	0	al	#coq-Hashfun-al_3a_11
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	s	#coq-Hashfun-s_3a_10
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	list_incr	@Hashfun
ref	0	s	#coq-Hashfun-s_3a_10
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	s	#coq-Hashfun-s_3a_10
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
def	0	hashtable_get	coq-Hashfun-hashtable_get
def	0	s	coq-Hashfun-s_3a_14
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
def	0	contents	coq-Hashfun-contents_3a_15
ref	0	hashtable_contents	#coq-Hashfun-hashtable_contents
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
ref	0	list_get	#coq-Hashfun-list_get
ref	0	s	#coq-Hashfun-s_3a_14
ref	0	hashfun	#coq-Hashfun-hashfun
ref	0	s	#coq-Hashfun-s_3a_14
ref	0	mod	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'mod'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'mod'_x
ref	0	Zlength	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.Zcomplements.html#Zlength
ref	0	contents	#coq-Hashfun-contents_3a_15
ref	0	)	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'mod'_x
ref	0	contents	#coq-Hashfun-contents_3a_15
def	0	hashtable_incr	coq-Hashfun-hashtable_incr
def	0	s	coq-Hashfun-s_3a_16
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
def	0	contents	coq-Hashfun-contents_3a_17
ref	0	hashtable_contents	#coq-Hashfun-hashtable_contents
ref	0	hashtable_contents	#coq-Hashfun-hashtable_contents
def	0	h	coq-Hashfun-h_3a_18
ref	0	hashfun	#coq-Hashfun-hashfun
ref	0	s	#coq-Hashfun-s_3a_16
ref	0	mod	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'mod'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'mod'_x
ref	0	Zlength	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.Zcomplements.html#Zlength
ref	0	contents	#coq-Hashfun-contents_3a_17
ref	0	)	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'mod'_x
def	0	al	coq-Hashfun-al_3a_19
ref	0	h	#coq-Hashfun-h_3a_18
ref	0	contents	#coq-Hashfun-contents_3a_17
ref	0	h	#coq-Hashfun-h_3a_18
ref	0	contents	#coq-Hashfun-contents_3a_17
ref	0	list_incr	#coq-Hashfun-list_incr
ref	0	s	#coq-Hashfun-s_3a_16
ref	0	al	#coq-Hashfun-al_3a_19
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	hashfun_inrange	coq-Hashfun-hashfun_inrange
def	0	s	coq-Hashfun-s_3a_20
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#6f909ea2391c6073ff1047e870dd64e2
ref	0	hashfun	#coq-Hashfun-hashfun
ref	0	s	#coq-Hashfun-s_3a_20
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#6f909ea2391c6073ff1047e870dd64e2
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	hashtable_get_unfold	coq-Hashfun-hashtable_get_unfold
def	0	sigma	coq-Hashfun-sigma_3a_21
def	0	cts	coq-Hashfun-cts_3a_22
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	hashtable_get	#coq-Hashfun-hashtable_get
ref	0	sigma	#coq-Hashfun-sigma_3a_21
ref	0	map	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#map
ref	0	fst	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#fst
ref	0	cts	#coq-Hashfun-cts_3a_22
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	list_get	#coq-Hashfun-list_get
ref	0	sigma	#coq-Hashfun-sigma_3a_21
ref	0	hashfun	#coq-Hashfun-hashfun
ref	0	sigma	#coq-Hashfun-sigma_3a_21
ref	0	mod	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'mod'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'mod'_x
ref	0	Zlength	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.Zcomplements.html#Zlength
ref	0	cts	#coq-Hashfun-cts_3a_22
ref	0	)	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'mod'_x
ref	0	map	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#map
ref	0	fst	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#fst
ref	0	cts	#coq-Hashfun-cts_3a_22
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	Zlength_hashtable_incr	coq-Hashfun-Zlength_hashtable_incr
def	0	sigma	coq-Hashfun-sigma_3a_23
def	0	cts	coq-Hashfun-cts_3a_24
ref	0	<	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'<'_x
ref	0	Zlength	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.Zcomplements.html#Zlength
ref	0	cts	#coq-Hashfun-cts_3a_24
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Zlength	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.Zcomplements.html#Zlength
ref	0	hashtable_incr	#coq-Hashfun-hashtable_incr
ref	0	sigma	#coq-Hashfun-sigma_3a_23
ref	0	cts	#coq-Hashfun-cts_3a_24
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Zlength	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.Zcomplements.html#Zlength
ref	0	cts	#coq-Hashfun-cts_3a_24
ref	0	Zlength_hashtable_incr	#coq-Hashfun-Zlength_hashtable_incr
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	Int_repr_eq_mod	coq-Hashfun-Int_repr_eq_mod
def	0	a	coq-Hashfun-a_3a_25
ref	0	a	#coq-Hashfun-a_3a_25
ref	0	mod	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'mod'_x
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	a	#coq-Hashfun-a_3a_25
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	hashfun_aux_snoc	coq-Hashfun-hashfun_aux_snoc
def	0	sigma	coq-Hashfun-sigma_3a_26
def	0	h	coq-Hashfun-h_3a_27
def	0	lo	coq-Hashfun-lo_3a_28
def	0	i	coq-Hashfun-i_3a_29
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#306329b0eca7a2b86c198702f594ad8e
ref	0	lo	#coq-Hashfun-lo_3a_28
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	lo	#coq-Hashfun-lo_3a_28
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#bdb3edde5f841a282ce8fc1b00e3d211
ref	0	i	#coq-Hashfun-i_3a_29
ref	0	<	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#bdb3edde5f841a282ce8fc1b00e3d211
ref	0	Zlength	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.Zcomplements.html#Zlength
ref	0	sigma	#coq-Hashfun-sigma_3a_26
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hashfun_aux	#coq-Hashfun-hashfun_aux
ref	0	h	#coq-Hashfun-h_3a_27
ref	0	lo	#coq-Hashfun-lo_3a_28
ref	0	i	#coq-Hashfun-i_3a_29
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	sigma	#coq-Hashfun-sigma_3a_26
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	hashfun_aux	#coq-Hashfun-hashfun_aux
ref	0	h	#coq-Hashfun-h_3a_27
ref	0	lo	#coq-Hashfun-lo_3a_28
ref	0	i	#coq-Hashfun-i_3a_29
ref	0	sigma	#coq-Hashfun-sigma_3a_26
ref	0	×	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#d3ea1afb7d81263dc23c4eb0da2a3c4e
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	i	#coq-Hashfun-i_3a_29
ref	0	sigma	#coq-Hashfun-sigma_3a_26
def	0	hashfun_snoc	coq-Hashfun-hashfun_snoc
def	0	sigma	coq-Hashfun-sigma_3a_30
def	0	i	coq-Hashfun-i_3a_31
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#bdb3edde5f841a282ce8fc1b00e3d211
ref	0	i	#coq-Hashfun-i_3a_31
ref	0	<	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#bdb3edde5f841a282ce8fc1b00e3d211
ref	0	Zlength	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.Zcomplements.html#Zlength
ref	0	sigma	#coq-Hashfun-sigma_3a_30
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hashfun	#coq-Hashfun-hashfun
ref	0	i	#coq-Hashfun-i_3a_31
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	sigma	#coq-Hashfun-sigma_3a_30
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	hashfun	#coq-Hashfun-hashfun
ref	0	i	#coq-Hashfun-i_3a_31
ref	0	sigma	#coq-Hashfun-sigma_3a_30
ref	0	×	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#d3ea1afb7d81263dc23c4eb0da2a3c4e
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	i	#coq-Hashfun-i_3a_31
ref	0	sigma	#coq-Hashfun-sigma_3a_30
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	COUNT_TABLE	coq-Hashfun-COUNT_TABLE
def	0	table	coq-Hashfun-COUNT_TABLE_2e_table
def	0	key	coq-Hashfun-COUNT_TABLE_2e_key
def	0	empty	coq-Hashfun-COUNT_TABLE_2e_empty
ref	0	table	#coq-Hashfun-COUNT_TABLE_2e_table
def	0	get	coq-Hashfun-COUNT_TABLE_2e_get
ref	0	key	#coq-Hashfun-COUNT_TABLE_2e_key
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	table	#coq-Hashfun-COUNT_TABLE_2e_table
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
def	0	incr	coq-Hashfun-COUNT_TABLE_2e_incr
ref	0	key	#coq-Hashfun-COUNT_TABLE_2e_key
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	table	#coq-Hashfun-COUNT_TABLE_2e_table
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	table	#coq-Hashfun-COUNT_TABLE_2e_table
def	0	gempty	coq-Hashfun-COUNT_TABLE_2e_gempty
def	0	k	coq-Hashfun-k_3a_42
ref	0	get	#coq-Hashfun-COUNT_TABLE_2e_get
ref	0	k	#coq-Hashfun-k_3a_42
ref	0	empty	#coq-Hashfun-COUNT_TABLE_2e_empty
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	gss	coq-Hashfun-COUNT_TABLE_2e_gss
def	0	k	coq-Hashfun-k_3a_45
def	0	t	coq-Hashfun-t_3a_46
ref	0	get	#coq-Hashfun-COUNT_TABLE_2e_get
ref	0	k	#coq-Hashfun-k_3a_45
ref	0	incr	#coq-Hashfun-COUNT_TABLE_2e_incr
ref	0	k	#coq-Hashfun-k_3a_45
ref	0	t	#coq-Hashfun-t_3a_46
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	+(	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	get	#coq-Hashfun-COUNT_TABLE_2e_get
ref	0	k	#coq-Hashfun-k_3a_45
ref	0	t	#coq-Hashfun-t_3a_46
ref	0	)	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
def	0	gso	coq-Hashfun-COUNT_TABLE_2e_gso
def	0	j	coq-Hashfun-j_3a_49
def	0	k	coq-Hashfun-k_3a_50
def	0	t	coq-Hashfun-t_3a_51
ref	0	j	#coq-Hashfun-j_3a_49
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	k	#coq-Hashfun-k_3a_50
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	get	#coq-Hashfun-COUNT_TABLE_2e_get
ref	0	j	#coq-Hashfun-j_3a_49
ref	0	incr	#coq-Hashfun-COUNT_TABLE_2e_incr
ref	0	k	#coq-Hashfun-k_3a_50
ref	0	t	#coq-Hashfun-t_3a_51
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	get	#coq-Hashfun-COUNT_TABLE_2e_get
ref	0	j	#coq-Hashfun-j_3a_49
ref	0	t	#coq-Hashfun-t_3a_51
ref	0	COUNT_TABLE	#coq-Hashfun-COUNT_TABLE
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	FunTable	coq-Hashfun-FunTable
ref	0	COUNT_TABLE	#coq-Hashfun-COUNT_TABLE
def	0	table	coq-Hashfun-FunTable_2e_table
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
def	0	key	coq-Hashfun-FunTable_2e_key
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	empty	coq-Hashfun-FunTable_2e_empty
ref	0	table	#coq-Hashfun-FunTable_2e_table
def	0	k	coq-Hashfun-k_3a_54
def	0	get	coq-Hashfun-FunTable_2e_get
def	0	k	coq-Hashfun-k_3a_55
ref	0	key	#coq-Hashfun-FunTable_2e_key
def	0	t	coq-Hashfun-t_3a_56
ref	0	table	#coq-Hashfun-FunTable_2e_table
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
ref	0	t	#coq-Hashfun-t_3a_56
ref	0	k	#coq-Hashfun-k_3a_55
def	0	incr	coq-Hashfun-FunTable_2e_incr
def	0	k	coq-Hashfun-k_3a_57
ref	0	key	#coq-Hashfun-FunTable_2e_key
def	0	t	coq-Hashfun-t_3a_58
ref	0	table	#coq-Hashfun-FunTable_2e_table
ref	0	table	#coq-Hashfun-FunTable_2e_table
def	0	k'	coq-Hashfun-k_27__3a_59
ref	0	Nat.eqb	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#Nat.eqb
ref	0	k'	#coq-Hashfun-k_27__3a_59
ref	0	k	#coq-Hashfun-k_3a_57
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	t	#coq-Hashfun-t_3a_58
ref	0	k'	#coq-Hashfun-k_27__3a_59
ref	0	t	#coq-Hashfun-t_3a_58
ref	0	k'	#coq-Hashfun-k_27__3a_59
def	0	gempty	coq-Hashfun-FunTable_2e_gempty
def	0	k	coq-Hashfun-k_3a_60
ref	0	get	#coq-Hashfun-FunTable_2e_get
ref	0	k	#coq-Hashfun-k_3a_60
ref	0	empty	#coq-Hashfun-FunTable_2e_empty
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	gss	coq-Hashfun-FunTable_2e_gss
def	0	k	coq-Hashfun-k_3a_61
def	0	t	coq-Hashfun-t_3a_62
ref	0	get	#coq-Hashfun-FunTable_2e_get
ref	0	k	#coq-Hashfun-k_3a_61
ref	0	incr	#coq-Hashfun-FunTable_2e_incr
ref	0	k	#coq-Hashfun-k_3a_61
ref	0	t	#coq-Hashfun-t_3a_62
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	+(	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	get	#coq-Hashfun-FunTable_2e_get
ref	0	k	#coq-Hashfun-k_3a_61
ref	0	t	#coq-Hashfun-t_3a_62
ref	0	)	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
def	0	gso	coq-Hashfun-FunTable_2e_gso
def	0	j	coq-Hashfun-j_3a_63
def	0	k	coq-Hashfun-k_3a_64
def	0	t	coq-Hashfun-t_3a_65
ref	0	j	#coq-Hashfun-j_3a_63
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	k	#coq-Hashfun-k_3a_64
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	get	#coq-Hashfun-FunTable_2e_get
ref	0	j	#coq-Hashfun-j_3a_63
ref	0	incr	#coq-Hashfun-FunTable_2e_incr
ref	0	k	#coq-Hashfun-k_3a_64
ref	0	t	#coq-Hashfun-t_3a_65
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	get	#coq-Hashfun-FunTable_2e_get
ref	0	j	#coq-Hashfun-j_3a_63
ref	0	t	#coq-Hashfun-t_3a_65
ref	0	FunTable	#coq-Hashfun-FunTable
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	IntHashTable	coq-Hashfun-IntHashTable
ref	0	COUNT_TABLE	#coq-Hashfun-COUNT_TABLE
def	0	hashtable_invariant	coq-Hashfun-IntHashTable_2e_hashtable_invariant
def	0	cts	coq-Hashfun-cts_3a_66
ref	0	hashtable_contents	#coq-Hashfun-hashtable_contents
ref	0	Zlength	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.Zcomplements.html#Zlength
ref	0	cts	#coq-Hashfun-cts_3a_66
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	N	#coq-Hashfun-N
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
def	0	i	coq-Hashfun-i_3a_67
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#bdb3edde5f841a282ce8fc1b00e3d211
ref	0	i	#coq-Hashfun-i_3a_67
ref	0	<	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#bdb3edde5f841a282ce8fc1b00e3d211
ref	0	N	#coq-Hashfun-N
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	map	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#map
ref	0	fst	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#fst
ref	0	i	#coq-Hashfun-i_3a_67
ref	0	cts	#coq-Hashfun-cts_3a_66
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	Forall	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#Forall
def	0	s	coq-Hashfun-s_3a_68
ref	0	hashfun	#coq-Hashfun-hashfun
ref	0	s	#coq-Hashfun-s_3a_68
ref	0	mod	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'mod'_x
ref	0	N	#coq-Hashfun-N
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	i	#coq-Hashfun-i_3a_67
ref	0	map	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#map
ref	0	fst	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#fst
ref	0	i	#coq-Hashfun-i_3a_67
ref	0	cts	#coq-Hashfun-cts_3a_66
def	0	table	coq-Hashfun-IntHashTable_2e_table
ref	0	sig	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#sig
ref	0	hashtable_invariant	#coq-Hashfun-IntHashTable_2e_hashtable_invariant
def	0	key	coq-Hashfun-IntHashTable_2e_key
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
def	0	empty_invariant	coq-Hashfun-IntHashTable_2e_empty_invariant
ref	0	hashtable_invariant	#coq-Hashfun-IntHashTable_2e_hashtable_invariant
ref	0	empty_table	#coq-Hashfun-empty_table
def	0	incr_invariant	coq-Hashfun-IntHashTable_2e_incr_invariant
def	0	k	coq-Hashfun-k_3a_69
def	0	cts	coq-Hashfun-cts_3a_70
ref	0	hashtable_invariant	#coq-Hashfun-IntHashTable_2e_hashtable_invariant
ref	0	cts	#coq-Hashfun-cts_3a_70
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hashtable_invariant	#coq-Hashfun-IntHashTable_2e_hashtable_invariant
ref	0	hashtable_incr	#coq-Hashfun-hashtable_incr
ref	0	k	#coq-Hashfun-k_3a_69
ref	0	cts	#coq-Hashfun-cts_3a_70
def	0	empty	coq-Hashfun-IntHashTable_2e_empty
ref	0	table	#coq-Hashfun-IntHashTable_2e_table
ref	0	exist	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#exist
ref	0	empty_invariant	#coq-Hashfun-IntHashTable_2e_empty_invariant
def	0	get	coq-Hashfun-IntHashTable_2e_get
ref	0	key	#coq-Hashfun-IntHashTable_2e_key
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	table	#coq-Hashfun-IntHashTable_2e_table
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
def	0	k	coq-Hashfun-k_3a_71
def	0	tbl	coq-Hashfun-tbl_3a_72
ref	0	hashtable_get	#coq-Hashfun-hashtable_get
ref	0	k	#coq-Hashfun-k_3a_71
ref	0	proj1_sig	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#proj1_sig
ref	0	tbl	#coq-Hashfun-tbl_3a_72
def	0	incr	coq-Hashfun-IntHashTable_2e_incr
ref	0	key	#coq-Hashfun-IntHashTable_2e_key
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	table	#coq-Hashfun-IntHashTable_2e_table
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	table	#coq-Hashfun-IntHashTable_2e_table
def	0	k	coq-Hashfun-k_3a_73
def	0	tbl	coq-Hashfun-tbl_3a_74
ref	0	exist	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#exist
ref	0	incr_invariant	#coq-Hashfun-IntHashTable_2e_incr_invariant
ref	0	k	#coq-Hashfun-k_3a_73
ref	0	proj2_sig	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#proj2_sig
ref	0	tbl	#coq-Hashfun-tbl_3a_74
def	0	gempty	coq-Hashfun-IntHashTable_2e_gempty
def	0	k	coq-Hashfun-k_3a_75
ref	0	get	#coq-Hashfun-IntHashTable_2e_get
ref	0	k	#coq-Hashfun-k_3a_75
ref	0	empty	#coq-Hashfun-IntHashTable_2e_empty
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	gss	coq-Hashfun-IntHashTable_2e_gss
def	0	k	coq-Hashfun-k_3a_76
def	0	t	coq-Hashfun-t_3a_77
ref	0	get	#coq-Hashfun-IntHashTable_2e_get
ref	0	k	#coq-Hashfun-k_3a_76
ref	0	incr	#coq-Hashfun-IntHashTable_2e_incr
ref	0	k	#coq-Hashfun-k_3a_76
ref	0	t	#coq-Hashfun-t_3a_77
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	get	#coq-Hashfun-IntHashTable_2e_get
ref	0	k	#coq-Hashfun-k_3a_76
ref	0	t	#coq-Hashfun-t_3a_77
ref	0	)	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
def	0	gso	coq-Hashfun-IntHashTable_2e_gso
def	0	j	coq-Hashfun-j_3a_78
def	0	k	coq-Hashfun-k_3a_79
def	0	t	coq-Hashfun-t_3a_80
ref	0	j	#coq-Hashfun-j_3a_78
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	k	#coq-Hashfun-k_3a_79
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	get	#coq-Hashfun-IntHashTable_2e_get
ref	0	j	#coq-Hashfun-j_3a_78
ref	0	incr	#coq-Hashfun-IntHashTable_2e_incr
ref	0	k	#coq-Hashfun-k_3a_79
ref	0	t	#coq-Hashfun-t_3a_80
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	get	#coq-Hashfun-IntHashTable_2e_get
ref	0	j	#coq-Hashfun-j_3a_78
ref	0	t	#coq-Hashfun-t_3a_80
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
ref	0	IntHashTable	#coq-Hashfun-IntHashTable
"#

end VC.Hashfun.CoqLinks

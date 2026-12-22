/-!
The identifier links of the Coq blocks of `VC.Verif_sumarray`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace VC.Verif_sumarray.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	VC.Preface	@Preface
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	CompSpecs	coq-Verif_sumarray-CompSpecs
def	0	Vprog	coq-Verif_sumarray-Vprog
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	sum_Z	coq-Verif_sumarray-sum_Z
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
ref	0	fold_right	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#fold_right
ref	0	Z.add	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z.add
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	sum_Z_app	coq-Verif_sumarray-sum_Z_app
def	0	a	coq-Verif_sumarray-a_3a_1
def	0	b	coq-Verif_sumarray-b_3a_2
ref	0	sum_Z	#coq-Verif_sumarray-sum_Z
ref	0	a	#coq-Verif_sumarray-a_3a_1
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	b	#coq-Verif_sumarray-b_3a_2
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	sum_Z	#coq-Verif_sumarray-sum_Z
ref	0	a	#coq-Verif_sumarray-a_3a_1
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	sum_Z	#coq-Verif_sumarray-sum_Z
ref	0	b	#coq-Verif_sumarray-b_3a_2
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	sumarray_spec	coq-Verif_sumarray-sumarray_spec
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
def	0	a	coq-Verif_sumarray-a_3a_3
def	0	sh	coq-Verif_sumarray-sh_3a_4
def	0	contents	coq-Verif_sumarray-contents_3a_5
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
def	0	size	coq-Verif_sumarray-size_3a_6
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
ref	0	sh	#coq-Verif_sumarray-sh_3a_4
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#6f909ea2391c6073ff1047e870dd64e2
ref	0	size	#coq-Verif_sumarray-size_3a_6
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#6f909ea2391c6073ff1047e870dd64e2
ref	0	Forall	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#Forall
def	0	x	coq-Verif_sumarray-x_3a_7
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#6f909ea2391c6073ff1047e870dd64e2
ref	0	x	#coq-Verif_sumarray-x_3a_7
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#6f909ea2391c6073ff1047e870dd64e2
ref	0	contents	#coq-Verif_sumarray-contents_3a_5
ref	0	a	#coq-Verif_sumarray-a_3a_3
ref	0	size	#coq-Verif_sumarray-size_3a_6
ref	0	sh	#coq-Verif_sumarray-sh_3a_4
ref	0	size	#coq-Verif_sumarray-size_3a_6
ref	0	map	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#map
ref	0	map	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#map
ref	0	contents	#coq-Verif_sumarray-contents_3a_5
ref	0	a	#coq-Verif_sumarray-a_3a_3
ref	0	sum_Z	#coq-Verif_sumarray-sum_Z
ref	0	contents	@Verif_sumarray
ref	0	sh	@Verif_sumarray
ref	0	size	@Verif_sumarray
ref	0	map	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#map
ref	0	map	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#map
ref	0	contents	@Verif_sumarray
ref	0	a	@Verif_sumarray
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	main_spec	coq-Verif_sumarray-main_spec
def	0	gv	coq-Verif_sumarray-gv_3a_12
ref	0	tt	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#tt
ref	0	gv	#coq-Verif_sumarray-gv_3a_12
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	Gprog	coq-Verif_sumarray-Gprog
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	sumarray_spec	#coq-Verif_sumarray-sumarray_spec
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	main_spec	#coq-Verif_sumarray-main_spec
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	body_sumarray	coq-Verif_sumarray-body_sumarray
ref	0	Vprog	#coq-Verif_sumarray-Vprog
ref	0	Gprog	#coq-Verif_sumarray-Gprog
ref	0	sumarray_spec	#coq-Verif_sumarray-sumarray_spec
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	i	coq-Verif_sumarray-i_3a_14
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#6f909ea2391c6073ff1047e870dd64e2
ref	0	i	#coq-Verif_sumarray-i_3a_14
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#6f909ea2391c6073ff1047e870dd64e2
ref	0	i	#coq-Verif_sumarray-i_3a_14
ref	0	sum_Z	#coq-Verif_sumarray-sum_Z
ref	0	i	#coq-Verif_sumarray-i_3a_14
ref	0	map	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#map
ref	0	map	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#map
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	∀	coq-Verif_sumarray-Unnamed_thm
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
ref	0	Zlength	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.Zcomplements.html#Zlength
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	sum_Z_app	#coq-Verif_sumarray-sum_Z_app
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
def	0	four_contents	coq-Verif_sumarray-four_contents
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
def	0	body_main	coq-Verif_sumarray-body_main
ref	0	Vprog	#coq-Verif_sumarray-Vprog
ref	0	Gprog	#coq-Verif_sumarray-Gprog
ref	0	main_spec	#coq-Verif_sumarray-main_spec
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	four_contents	#coq-Verif_sumarray-four_contents
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
def	0	prog_correct	coq-Verif_sumarray-prog_correct
ref	0	tt	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#tt
ref	0	Vprog	#coq-Verif_sumarray-Vprog
ref	0	Gprog	#coq-Verif_sumarray-Gprog
ref	0	body_sumarray	#coq-Verif_sumarray-body_sumarray
ref	0	body_main	#coq-Verif_sumarray-body_main
"#

end VC.Verif_sumarray.CoqLinks

/-!
The identifier links of the Coq blocks of `VC.Verif_triang`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace VC.Verif_triang.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	VC.Preface	@Preface
def	0	CompSpecs	coq-Verif_triang-CompSpecs
def	0	Vprog	coq-Verif_triang-Vprog
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	nat_sub_add_yuck	coq-Verif_triang-nat_sub_add_yuck
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
def	0	a	coq-Verif_triang-a_3a_1
def	0	b	coq-Verif_triang-b_3a_2
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	a	#coq-Verif_triang-a_3a_1
ref	0	-	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'-'_x
ref	0	b	#coq-Verif_triang-b_3a_2
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	b	#coq-Verif_triang-b_3a_2
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	a	#coq-Verif_triang-a_3a_1
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	Z_sub_add_ok	coq-Verif_triang-Z_sub_add_ok
def	0	a	coq-Verif_triang-a_3a_3
def	0	b	coq-Verif_triang-b_3a_4
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
ref	0	a	#coq-Verif_triang-a_3a_3
ref	0	-	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	b	#coq-Verif_triang-b_3a_4
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	b	#coq-Verif_triang-b_3a_4
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	a	#coq-Verif_triang-a_3a_3
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	decreasing_nat	coq-Verif_triang-decreasing_nat
def	0	n	coq-Verif_triang-n_3a_5
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-Verif_triang-n_3a_5
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	1	n	#coq-Verif_triang-n_3a_5
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	decreasing_nat	@Verif_triang
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	decreasing_Z	coq-Verif_triang-decreasing_Z
def	0	n	coq-Verif_triang-n_3a_8
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
ref	0	n	#coq-Verif_triang-n_3a_8
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	decreasing_Z1_aux	coq-Verif_triang-decreasing_Z1_aux
def	0	n	coq-Verif_triang-n_3a_11
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
ref	0	n	#coq-Verif_triang-n_3a_11
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	Z.of_nat	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z.of_nat
ref	0	n	#coq-Verif_triang-n_3a_11
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	decreasing_Z1_aux	@Verif_triang
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
def	0	decreasing_Z₁	coq-Verif_triang-decreasing_Z1
def	0	n	coq-Verif_triang-n_3a_14
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
ref	0	decreasing_Z1_aux	#coq-Verif_triang-decreasing_Z1_aux
ref	0	Z.to_nat	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z.to_nat
ref	0	n	#coq-Verif_triang-n_3a_14
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
ref	0	Z_gt_dec	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.ZArith_dec.html#Z_gt_dec
def	0	n	coq-Verif_triang-n_3a_15
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
ref	0	Z.to_nat	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z.to_nat
ref	0	Z_gt_dec	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.ZArith_dec.html#Z_gt_dec
ref	0	n	#coq-Verif_triang-n_3a_15
ref	0	n	#coq-Verif_triang-n_3a_15
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	decreasing	@Verif_triang
ref	0	n	#coq-Verif_triang-n_3a_15
ref	0	-	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	Zinduction	coq-Verif_triang-Zinduction
def	0	P	coq-Verif_triang-P_3a_33
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Verif_triang-P_3a_33
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	i	coq-Verif_triang-i_3a_34
ref	0	<	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'<'_x
ref	0	i	#coq-Verif_triang-i_3a_34
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Verif_triang-P_3a_33
ref	0	i	#coq-Verif_triang-i_3a_34
ref	0	-	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Verif_triang-P_3a_33
ref	0	i	#coq-Verif_triang-i_3a_34
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	n	coq-Verif_triang-n_3a_35
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#306329b0eca7a2b86c198702f594ad8e
ref	0	n	#coq-Verif_triang-n_3a_35
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Verif_triang-P_3a_33
ref	0	n	#coq-Verif_triang-n_3a_35
ref	0	Z2Nat.id	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.Znat.html#Z2Nat.id
ref	0	Z.to_nat	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z.to_nat
ref	0	inj_S	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.Znat.html#inj_S
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	add_list	coq-Verif_triang-add_list
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
ref	0	fold_right	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#fold_right
ref	0	Z.add	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z.add
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	add_list_decreasing_eq_alt	coq-Verif_triang-add_list_decreasing_eq_alt
def	0	n	coq-Verif_triang-n_3a_36
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#306329b0eca7a2b86c198702f594ad8e
ref	0	n	#coq-Verif_triang-n_3a_36
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	×	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#d3ea1afb7d81263dc23c4eb0da2a3c4e
ref	0	(	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#d3ea1afb7d81263dc23c4eb0da2a3c4e
ref	0	add_list	#coq-Verif_triang-add_list
ref	0	decreasing	@Verif_triang
ref	0	n	#coq-Verif_triang-n_3a_36
ref	1	)	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#d3ea1afb7d81263dc23c4eb0da2a3c4e
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Verif_triang-n_3a_36
ref	0	×	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#d3ea1afb7d81263dc23c4eb0da2a3c4e
ref	0	(	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#d3ea1afb7d81263dc23c4eb0da2a3c4e
ref	0	n	#coq-Verif_triang-n_3a_36
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	)	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#d3ea1afb7d81263dc23c4eb0da2a3c4e
ref	0	Zinduction	#coq-Verif_triang-Zinduction
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
ref	0	decreasing_equation	@Verif_triang
ref	0	decreasing_equation	@Verif_triang
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	add_list_decreasing_eq	coq-Verif_triang-add_list_decreasing_eq
def	0	n	coq-Verif_triang-n_3a_37
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#306329b0eca7a2b86c198702f594ad8e
ref	0	n	#coq-Verif_triang-n_3a_37
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	add_list	#coq-Verif_triang-add_list
ref	0	decreasing	@Verif_triang
ref	0	n	#coq-Verif_triang-n_3a_37
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Verif_triang-n_3a_37
ref	0	×	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#d3ea1afb7d81263dc23c4eb0da2a3c4e
ref	0	(	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#d3ea1afb7d81263dc23c4eb0da2a3c4e
ref	0	n	#coq-Verif_triang-n_3a_37
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	)	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#d3ea1afb7d81263dc23c4eb0da2a3c4e
ref	0	/	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#d3c2652250c7a120d67ccc0e8f58ae75
ref	0	Z.div_unique_exact	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z.div_unique_exact
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	listrep	coq-Verif_triang-listrep
def	0	il	coq-Verif_triang-il_3a_38
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
def	0	p	coq-Verif_triang-p_3a_39
ref	0	il	#coq-Verif_triang-il_3a_38
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
def	0	y	coq-Verif_triang-y_3a_42
ref	0	p	#coq-Verif_triang-p_3a_39
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	y	#coq-Verif_triang-y_3a_42
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	p	#coq-Verif_triang-p_3a_39
ref	0	listrep	@Verif_triang
ref	0	y	#coq-Verif_triang-y_3a_42
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	p	#coq-Verif_triang-p_3a_39
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	listrep_local_prop	coq-Verif_triang-listrep_local_prop
def	0	il	coq-Verif_triang-il_3a_43
def	0	p	coq-Verif_triang-p_3a_44
ref	0	listrep	#coq-Verif_triang-listrep
ref	0	il	#coq-Verif_triang-il_3a_43
ref	0	p	#coq-Verif_triang-p_3a_44
ref	0	p	#coq-Verif_triang-p_3a_44
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	p	#coq-Verif_triang-p_3a_44
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	il	#coq-Verif_triang-il_3a_43
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
def	0	listrep_valid_pointer	coq-Verif_triang-listrep_valid_pointer
def	0	il	coq-Verif_triang-il_3a_45
def	0	p	coq-Verif_triang-p_3a_46
ref	0	listrep	#coq-Verif_triang-listrep
ref	0	il	#coq-Verif_triang-il_3a_45
ref	0	p	#coq-Verif_triang-p_3a_46
ref	0	p	#coq-Verif_triang-p_3a_46
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
def	0	stack	coq-Verif_triang-stack
def	0	il	coq-Verif_triang-il_3a_47
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
def	0	p	coq-Verif_triang-p_3a_48
def	0	q	coq-Verif_triang-q_3a_49
ref	0	p	#coq-Verif_triang-p_3a_48
ref	0	q	#coq-Verif_triang-q_3a_49
ref	0	p	#coq-Verif_triang-p_3a_48
ref	0	listrep	#coq-Verif_triang-listrep
ref	0	il	#coq-Verif_triang-il_3a_47
ref	0	q	#coq-Verif_triang-q_3a_49
def	0	stack_local_prop	coq-Verif_triang-stack_local_prop
def	0	il	coq-Verif_triang-il_3a_50
def	0	p	coq-Verif_triang-p_3a_51
ref	0	stack	#coq-Verif_triang-stack
ref	0	il	#coq-Verif_triang-il_3a_50
ref	0	p	#coq-Verif_triang-p_3a_51
ref	0	p	#coq-Verif_triang-p_3a_51
def	0	stack_valid_pointer	coq-Verif_triang-stack_valid_pointer
def	0	il	coq-Verif_triang-il_3a_52
def	0	p	coq-Verif_triang-p_3a_53
ref	0	stack	#coq-Verif_triang-stack
ref	0	il	#coq-Verif_triang-il_3a_52
ref	0	p	#coq-Verif_triang-p_3a_53
ref	0	p	#coq-Verif_triang-p_3a_53
def	0	newstack_spec	coq-Verif_triang-newstack_spec
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
def	0	gv	coq-Verif_triang-gv_3a_54
ref	0	gv	#coq-Verif_triang-gv_3a_54
ref	0	gv	#coq-Verif_triang-gv_3a_54
def	0	p	coq-Verif_triang-p_3a_56
ref	0	p	#coq-Verif_triang-p_3a_56
ref	0	stack	#coq-Verif_triang-stack
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	p	#coq-Verif_triang-p_3a_56
ref	0	gv	@Verif_triang
def	0	push_spec	coq-Verif_triang-push_spec
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
def	0	p	coq-Verif_triang-p_3a_57
def	0	i	coq-Verif_triang-i_3a_58
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
def	0	il	coq-Verif_triang-il_3a_59
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
def	0	gv	coq-Verif_triang-gv_3a_60
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#6f909ea2391c6073ff1047e870dd64e2
ref	0	i	#coq-Verif_triang-i_3a_58
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#6f909ea2391c6073ff1047e870dd64e2
ref	0	p	#coq-Verif_triang-p_3a_57
ref	0	i	#coq-Verif_triang-i_3a_58
ref	0	gv	#coq-Verif_triang-gv_3a_60
ref	0	stack	#coq-Verif_triang-stack
ref	0	il	#coq-Verif_triang-il_3a_59
ref	0	p	#coq-Verif_triang-p_3a_57
ref	0	gv	#coq-Verif_triang-gv_3a_60
ref	0	stack	#coq-Verif_triang-stack
ref	0	i	@Verif_triang
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	il	@Verif_triang
ref	0	p	@Verif_triang
ref	0	gv	@Verif_triang
def	0	pop_spec	coq-Verif_triang-pop_spec
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
def	0	p	coq-Verif_triang-p_3a_65
def	0	i	coq-Verif_triang-i_3a_66
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
def	0	il	coq-Verif_triang-il_3a_67
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
def	0	gv	coq-Verif_triang-gv_3a_68
ref	0	p	#coq-Verif_triang-p_3a_65
ref	0	gv	#coq-Verif_triang-gv_3a_68
ref	0	stack	#coq-Verif_triang-stack
ref	0	i	#coq-Verif_triang-i_3a_66
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	il	#coq-Verif_triang-il_3a_67
ref	0	p	#coq-Verif_triang-p_3a_65
ref	0	gv	#coq-Verif_triang-gv_3a_68
ref	0	i	@Verif_triang
ref	0	stack	#coq-Verif_triang-stack
ref	0	il	@Verif_triang
ref	0	p	@Verif_triang
ref	0	gv	@Verif_triang
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
def	0	push_increasing_spec	coq-Verif_triang-push_increasing_spec
def	0	st	coq-Verif_triang-st_3a_73
def	0	n	coq-Verif_triang-n_3a_74
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
def	0	gv	coq-Verif_triang-gv_3a_75
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#6f909ea2391c6073ff1047e870dd64e2
ref	0	n	#coq-Verif_triang-n_3a_74
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#6f909ea2391c6073ff1047e870dd64e2
ref	0	st	#coq-Verif_triang-st_3a_73
ref	0	n	#coq-Verif_triang-n_3a_74
ref	0	gv	#coq-Verif_triang-gv_3a_75
ref	0	stack	#coq-Verif_triang-stack
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	st	#coq-Verif_triang-st_3a_73
ref	0	gv	#coq-Verif_triang-gv_3a_75
ref	0	stack	#coq-Verif_triang-stack
ref	0	decreasing	@Verif_triang
ref	0	n	@Verif_triang
ref	0	st	@Verif_triang
ref	0	gv	@Verif_triang
def	0	pop_and_add_spec	coq-Verif_triang-pop_and_add_spec
def	0	st	coq-Verif_triang-st_3a_79
def	0	il	coq-Verif_triang-il_3a_80
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
def	0	gv	coq-Verif_triang-gv_3a_81
ref	0	Zlength	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.Zcomplements.html#Zlength
ref	0	il	#coq-Verif_triang-il_3a_80
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#306329b0eca7a2b86c198702f594ad8e
ref	0	Forall	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#Forall
ref	0	Z.le	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z.le
ref	0	il	#coq-Verif_triang-il_3a_80
ref	0	add_list	#coq-Verif_triang-add_list
ref	0	il	#coq-Verif_triang-il_3a_80
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#306329b0eca7a2b86c198702f594ad8e
ref	0	st	#coq-Verif_triang-st_3a_79
ref	0	Zlength	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.Zcomplements.html#Zlength
ref	0	il	#coq-Verif_triang-il_3a_80
ref	0	gv	#coq-Verif_triang-gv_3a_81
ref	0	stack	#coq-Verif_triang-stack
ref	0	il	#coq-Verif_triang-il_3a_80
ref	0	st	#coq-Verif_triang-st_3a_79
ref	0	gv	#coq-Verif_triang-gv_3a_81
ref	0	add_list	#coq-Verif_triang-add_list
ref	0	il	@Verif_triang
ref	0	stack	#coq-Verif_triang-stack
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	st	@Verif_triang
ref	0	gv	@Verif_triang
def	0	main_spec	coq-Verif_triang-main_spec
def	0	gv	coq-Verif_triang-gv_3a_85
ref	0	tt	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#tt
ref	0	gv	#coq-Verif_triang-gv_3a_85
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
def	0	Gprog	coq-Verif_triang-Gprog
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	newstack_spec	#coq-Verif_triang-newstack_spec
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	push_spec	#coq-Verif_triang-push_spec
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	pop_spec	#coq-Verif_triang-pop_spec
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	push_increasing_spec	#coq-Verif_triang-push_increasing_spec
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	pop_and_add_spec	#coq-Verif_triang-pop_and_add_spec
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	main_spec	#coq-Verif_triang-main_spec
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
def	0	body_push_increasing	coq-Verif_triang-body_push_increasing
ref	0	Vprog	#coq-Verif_triang-Vprog
ref	0	Gprog	#coq-Verif_triang-Gprog
ref	0	push_increasing_spec	#coq-Verif_triang-push_increasing_spec
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
def	0	add_list_app	coq-Verif_triang-add_list_app
def	0	al	coq-Verif_triang-al_3a_87
def	0	bl	coq-Verif_triang-bl_3a_88
ref	0	add_list	#coq-Verif_triang-add_list
ref	0	al	#coq-Verif_triang-al_3a_87
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	bl	#coq-Verif_triang-bl_3a_88
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	add_list	#coq-Verif_triang-add_list
ref	0	al	#coq-Verif_triang-al_3a_87
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	add_list	#coq-Verif_triang-add_list
ref	0	bl	#coq-Verif_triang-bl_3a_88
def	0	add_list_nonneg	coq-Verif_triang-add_list_nonneg
def	0	il	coq-Verif_triang-il_3a_89
ref	0	Forall	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#Forall
ref	0	Z.le	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z.le
ref	0	il	#coq-Verif_triang-il_3a_89
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#306329b0eca7a2b86c198702f594ad8e
ref	0	add_list	#coq-Verif_triang-add_list
ref	0	il	#coq-Verif_triang-il_3a_89
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
def	0	add_list_sublist_bounds	coq-Verif_triang-add_list_sublist_bounds
def	0	lo	coq-Verif_triang-lo_3a_90
def	0	hi	coq-Verif_triang-hi_3a_91
def	0	K	coq-Verif_triang-K_3a_92
def	0	il	coq-Verif_triang-il_3a_93
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#6f909ea2391c6073ff1047e870dd64e2
ref	0	lo	#coq-Verif_triang-lo_3a_90
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#6f909ea2391c6073ff1047e870dd64e2
ref	0	hi	#coq-Verif_triang-hi_3a_91
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hi	#coq-Verif_triang-hi_3a_91
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#306329b0eca7a2b86c198702f594ad8e
ref	0	Zlength	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.Zcomplements.html#Zlength
ref	0	il	#coq-Verif_triang-il_3a_93
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Forall	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#Forall
ref	0	Z.le	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z.le
ref	0	il	#coq-Verif_triang-il_3a_93
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#6f909ea2391c6073ff1047e870dd64e2
ref	0	add_list	#coq-Verif_triang-add_list
ref	0	il	#coq-Verif_triang-il_3a_93
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#6f909ea2391c6073ff1047e870dd64e2
ref	0	K	#coq-Verif_triang-K_3a_92
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#6f909ea2391c6073ff1047e870dd64e2
ref	0	add_list	#coq-Verif_triang-add_list
ref	0	lo	#coq-Verif_triang-lo_3a_90
ref	0	hi	#coq-Verif_triang-hi_3a_91
ref	0	il	#coq-Verif_triang-il_3a_93
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#6f909ea2391c6073ff1047e870dd64e2
ref	0	K	#coq-Verif_triang-K_3a_92
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
def	0	add_another	coq-Verif_triang-add_another
def	0	il	coq-Verif_triang-il_3a_94
ref	0	Forall	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#Forall
ref	0	Z.le	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z.le
ref	0	il	#coq-Verif_triang-il_3a_94
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	add_list	#coq-Verif_triang-add_list
ref	0	il	#coq-Verif_triang-il_3a_94
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#306329b0eca7a2b86c198702f594ad8e
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	i	coq-Verif_triang-i_3a_95
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#bdb3edde5f841a282ce8fc1b00e3d211
ref	0	i	#coq-Verif_triang-i_3a_95
ref	0	<	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#bdb3edde5f841a282ce8fc1b00e3d211
ref	0	Zlength	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.Zcomplements.html#Zlength
ref	0	il	#coq-Verif_triang-il_3a_94
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#6f909ea2391c6073ff1047e870dd64e2
ref	0	add_list	#coq-Verif_triang-add_list
ref	0	i	#coq-Verif_triang-i_3a_95
ref	0	il	#coq-Verif_triang-il_3a_94
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	i	#coq-Verif_triang-i_3a_95
ref	0	il	#coq-Verif_triang-il_3a_94
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#6f909ea2391c6073ff1047e870dd64e2
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#306329b0eca7a2b86c198702f594ad8e
ref	0	add_list	#coq-Verif_triang-add_list
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#6f909ea2391c6073ff1047e870dd64e2
ref	0	add_list	#coq-Verif_triang-add_list
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#6f909ea2391c6073ff1047e870dd64e2
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#6f909ea2391c6073ff1047e870dd64e2
ref	0	add_list	#coq-Verif_triang-add_list
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#6f909ea2391c6073ff1047e870dd64e2
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#6f909ea2391c6073ff1047e870dd64e2
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#6f909ea2391c6073ff1047e870dd64e2
ref	0	add_list	#coq-Verif_triang-add_list
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	add_list_app	#coq-Verif_triang-add_list_app
"#

/-- Links of the Coq block `(links := 22)`. -/
def b22 : String := r#"
def	0	body_pop_and_add	coq-Verif_triang-body_pop_and_add
ref	0	Vprog	#coq-Verif_triang-Vprog
ref	0	Gprog	#coq-Verif_triang-Gprog
ref	0	pop_and_add_spec	#coq-Verif_triang-pop_and_add_spec
def	0	i	coq-Verif_triang-i_3a_96
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#6f909ea2391c6073ff1047e870dd64e2
ref	0	i	#coq-Verif_triang-i_3a_96
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#6f909ea2391c6073ff1047e870dd64e2
ref	0	Zlength	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.Zcomplements.html#Zlength
ref	0	i	#coq-Verif_triang-i_3a_96
ref	0	Zlength	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.Zcomplements.html#Zlength
ref	0	stack	#coq-Verif_triang-stack
ref	0	i	#coq-Verif_triang-i_3a_96
ref	0	Zlength	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.Zcomplements.html#Zlength
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	Zlength	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.Zcomplements.html#Zlength
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
"#

/-- Links of the Coq block `(links := 23)`. -/
def b23 : String := r#"
ref	0	Vprog	#coq-Verif_triang-Vprog
ref	0	Gprog	#coq-Verif_triang-Gprog
ref	0	pop_and_add_spec	#coq-Verif_triang-pop_and_add_spec
"#

/-- Links of the Coq block `(links := 24)`. -/
def b24 : String := r#"
def	0	body_main	coq-Verif_triang-body_main
ref	0	Vprog	#coq-Verif_triang-Vprog
ref	0	Gprog	#coq-Verif_triang-Gprog
ref	0	main_spec	#coq-Verif_triang-main_spec
"#

end VC.Verif_triang.CoqLinks

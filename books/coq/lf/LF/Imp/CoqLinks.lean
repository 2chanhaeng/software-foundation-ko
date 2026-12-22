/-!
The identifier links of the Coq blocks of `LF.Imp`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace LF.Imp.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	Bool	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Bool.Bool.html#
ref	0	Init.Nat	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Init.Nat.html#
ref	0	Arith	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.Arith.html#
ref	0	EqNat	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.EqNat.html#
ref	0	Nat	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#Nat
ref	0	Lia	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.micromega.Lia.html#
ref	0	List	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#
ref	0	ListNotations	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ListNotations
ref	0	Strings.String	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#
ref	0	Maps	@Maps
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	AExp	coq-Imp-AExp
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	aexp	coq-Imp-AExp_2e_aexp
def	0	ANum	coq-Imp-AExp_2e_ANum
def	0	n	coq-Imp-n_3a_3
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	APlus	coq-Imp-AExp_2e_APlus
def	0	a₁	coq-Imp-a1_3a_4
def	0	a₂	coq-Imp-a2_3a_5
ref	0	aexp	@Imp
def	0	AMinus	coq-Imp-AExp_2e_AMinus
def	0	a₁	coq-Imp-a1_3a_6
def	0	a₂	coq-Imp-a2_3a_7
ref	0	aexp	@Imp
def	0	AMult	coq-Imp-AExp_2e_AMult
def	0	a₁	coq-Imp-a1_3a_8
def	0	a₂	coq-Imp-a2_3a_9
ref	0	aexp	@Imp
def	0	bexp	coq-Imp-AExp_2e_bexp
def	0	BTrue	coq-Imp-AExp_2e_BTrue
def	0	BFalse	coq-Imp-AExp_2e_BFalse
def	0	BEq	coq-Imp-AExp_2e_BEq
def	0	a₁	coq-Imp-a1_3a_12
def	0	a₂	coq-Imp-a2_3a_13
ref	0	aexp	#coq-Imp-AExp_2e_aexp
def	0	BNeq	coq-Imp-AExp_2e_BNeq
def	0	a₁	coq-Imp-a1_3a_14
def	0	a₂	coq-Imp-a2_3a_15
ref	0	aexp	#coq-Imp-AExp_2e_aexp
def	0	BLe	coq-Imp-AExp_2e_BLe
def	0	a₁	coq-Imp-a1_3a_16
def	0	a₂	coq-Imp-a2_3a_17
ref	0	aexp	#coq-Imp-AExp_2e_aexp
def	0	BGt	coq-Imp-AExp_2e_BGt
def	0	a₁	coq-Imp-a1_3a_18
def	0	a₂	coq-Imp-a2_3a_19
ref	0	aexp	#coq-Imp-AExp_2e_aexp
def	0	BNot	coq-Imp-AExp_2e_BNot
def	0	b	coq-Imp-b_3a_20
ref	0	bexp	@Imp
def	0	BAnd	coq-Imp-AExp_2e_BAnd
def	0	b₁	coq-Imp-b1_3a_21
def	0	b₂	coq-Imp-b2_3a_22
ref	0	bexp	@Imp
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	aeval	coq-Imp-AExp_2e_aeval
def	0	a	coq-Imp-a_3a_23
ref	0	aexp	#coq-Imp-AExp_2e_aexp
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	a	#coq-Imp-a_3a_23
ref	0	ANum	#coq-Imp-AExp_2e_ANum
ref	0	APlus	#coq-Imp-AExp_2e_APlus
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	aeval	@Imp
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	aeval	@Imp
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	AMinus	#coq-Imp-AExp_2e_AMinus
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#::nat_scope:x_'-'_x
ref	0	aeval	@Imp
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#::nat_scope:x_'-'_x
ref	0	-	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#::nat_scope:x_'-'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#::nat_scope:x_'-'_x
ref	0	aeval	@Imp
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#::nat_scope:x_'-'_x
ref	0	AMult	#coq-Imp-AExp_2e_AMult
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	aeval	@Imp
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	aeval	@Imp
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ea2ff3d561159081cea6fb2e8113cc54
def	0	test_aeval1	coq-Imp-AExp_2e_test_aeval1
ref	0	aeval	#coq-Imp-AExp_2e_aeval
ref	0	APlus	#coq-Imp-AExp_2e_APlus
ref	0	ANum	#coq-Imp-AExp_2e_ANum
ref	0	ANum	#coq-Imp-AExp_2e_ANum
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	beval	coq-Imp-AExp_2e_beval
def	0	b	coq-Imp-b_3a_26
ref	0	bexp	#coq-Imp-AExp_2e_bexp
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
ref	0	b	#coq-Imp-b_3a_26
ref	0	BTrue	#coq-Imp-AExp_2e_BTrue
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	BFalse	#coq-Imp-AExp_2e_BFalse
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
ref	0	BEq	#coq-Imp-AExp_2e_BEq
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	aeval	#coq-Imp-AExp_2e_aeval
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	=?	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	aeval	#coq-Imp-AExp_2e_aeval
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	BNeq	#coq-Imp-AExp_2e_BNeq
ref	0	negb	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#negb
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	aeval	#coq-Imp-AExp_2e_aeval
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	=?	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	aeval	#coq-Imp-AExp_2e_aeval
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	BLe	#coq-Imp-AExp_2e_BLe
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	aeval	#coq-Imp-AExp_2e_aeval
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	<=?	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	aeval	#coq-Imp-AExp_2e_aeval
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	BGt	#coq-Imp-AExp_2e_BGt
ref	0	negb	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#negb
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	aeval	#coq-Imp-AExp_2e_aeval
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	<=?	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	aeval	#coq-Imp-AExp_2e_aeval
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	BNot	#coq-Imp-AExp_2e_BNot
ref	0	negb	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#negb
ref	0	beval	@Imp
ref	0	BAnd	#coq-Imp-AExp_2e_BAnd
ref	0	andb	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#andb
ref	0	beval	@Imp
ref	0	beval	@Imp
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	optimize_0plus	coq-Imp-AExp_2e_optimize_0plus
def	0	a	coq-Imp-a_3a_29
ref	0	aexp	#coq-Imp-AExp_2e_aexp
ref	0	aexp	#coq-Imp-AExp_2e_aexp
ref	0	a	#coq-Imp-a_3a_29
ref	0	ANum	#coq-Imp-AExp_2e_ANum
ref	0	ANum	#coq-Imp-AExp_2e_ANum
ref	0	APlus	#coq-Imp-AExp_2e_APlus
ref	0	ANum	#coq-Imp-AExp_2e_ANum
ref	0	optimize_0plus	@Imp
ref	0	APlus	#coq-Imp-AExp_2e_APlus
ref	0	APlus	#coq-Imp-AExp_2e_APlus
ref	0	optimize_0plus	@Imp
ref	0	optimize_0plus	@Imp
ref	0	AMinus	#coq-Imp-AExp_2e_AMinus
ref	0	AMinus	#coq-Imp-AExp_2e_AMinus
ref	0	optimize_0plus	@Imp
ref	0	optimize_0plus	@Imp
ref	0	AMult	#coq-Imp-AExp_2e_AMult
ref	0	AMult	#coq-Imp-AExp_2e_AMult
ref	0	optimize_0plus	@Imp
ref	0	optimize_0plus	@Imp
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	test_optimize_0plus	coq-Imp-AExp_2e_test_optimize_0plus
ref	0	optimize_0plus	#coq-Imp-AExp_2e_optimize_0plus
ref	0	APlus	#coq-Imp-AExp_2e_APlus
ref	0	ANum	#coq-Imp-AExp_2e_ANum
ref	0	APlus	#coq-Imp-AExp_2e_APlus
ref	0	ANum	#coq-Imp-AExp_2e_ANum
ref	0	APlus	#coq-Imp-AExp_2e_APlus
ref	0	ANum	#coq-Imp-AExp_2e_ANum
ref	0	ANum	#coq-Imp-AExp_2e_ANum
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	APlus	#coq-Imp-AExp_2e_APlus
ref	0	ANum	#coq-Imp-AExp_2e_ANum
ref	0	ANum	#coq-Imp-AExp_2e_ANum
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	optimize_0plus_sound	coq-Imp-AExp_2e_optimize_0plus_sound
def	0	a	coq-Imp-a_3a_32
ref	0	aeval	#coq-Imp-AExp_2e_aeval
ref	0	optimize_0plus	#coq-Imp-AExp_2e_optimize_0plus
ref	0	a	#coq-Imp-a_3a_32
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	aeval	#coq-Imp-AExp_2e_aeval
ref	0	a	#coq-Imp-a_3a_32
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	silly1	coq-Imp-AExp_2e_silly1
def	0	P	coq-Imp-P_3a_33
ref	0	P	#coq-Imp-P_3a_33
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Imp-P_3a_33
def	0	silly2	coq-Imp-AExp_2e_silly2
def	0	ae	coq-Imp-ae_3a_34
ref	0	aeval	#coq-Imp-AExp_2e_aeval
ref	0	ae	#coq-Imp-ae_3a_34
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	aeval	#coq-Imp-AExp_2e_aeval
ref	0	ae	#coq-Imp-ae_3a_34
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	foo	coq-Imp-AExp_2e_foo
def	0	n	coq-Imp-n_3a_35
ref	0	<=?	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	n	#coq-Imp-n_3a_35
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
def	0	foo'	coq-Imp-AExp_2e_foo_27_
def	0	n	coq-Imp-n_3a_36
ref	0	<=?	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	n	#coq-Imp-n_3a_36
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	optimize_0plus_sound'	coq-Imp-AExp_2e_optimize_0plus_sound_27_
def	0	a	coq-Imp-a_3a_37
ref	0	aeval	#coq-Imp-AExp_2e_aeval
ref	0	optimize_0plus	#coq-Imp-AExp_2e_optimize_0plus
ref	0	a	#coq-Imp-a_3a_37
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	aeval	#coq-Imp-AExp_2e_aeval
ref	0	a	#coq-Imp-a_3a_37
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	optimize_0plus_sound''	coq-Imp-AExp_2e_optimize_0plus_sound_27__27_
def	0	a	coq-Imp-a_3a_38
ref	0	aeval	#coq-Imp-AExp_2e_aeval
ref	0	optimize_0plus	#coq-Imp-AExp_2e_optimize_0plus
ref	0	a	#coq-Imp-a_3a_38
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	aeval	#coq-Imp-AExp_2e_aeval
ref	0	a	#coq-Imp-a_3a_38
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
def	0	In₁₀	coq-Imp-AExp_2e_In10
ref	0	In	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#In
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
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
def	0	In₁₀'	coq-Imp-AExp_2e_In10_27_
ref	0	In	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#In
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
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
def	0	repeat_loop	coq-Imp-AExp_2e_repeat_loop
def	0	m	coq-Imp-m_3a_39
def	0	n	coq-Imp-n_3a_40
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	m	#coq-Imp-m_3a_39
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-Imp-n_3a_40
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Imp-n_3a_40
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-Imp-m_3a_39
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
def	0	optimize_0plus_b	coq-Imp-AExp_2e_optimize_0plus_b
def	0	b	coq-Imp-b_3a_41
ref	0	bexp	#coq-Imp-AExp_2e_bexp
ref	0	bexp	#coq-Imp-AExp_2e_bexp
def	0	optimize_0plus_b_test1	coq-Imp-AExp_2e_optimize_0plus_b_test1
ref	0	optimize_0plus_b	#coq-Imp-AExp_2e_optimize_0plus_b
ref	0	BNot	#coq-Imp-AExp_2e_BNot
ref	0	BGt	#coq-Imp-AExp_2e_BGt
ref	0	APlus	#coq-Imp-AExp_2e_APlus
ref	0	ANum	#coq-Imp-AExp_2e_ANum
ref	0	ANum	#coq-Imp-AExp_2e_ANum
ref	0	ANum	#coq-Imp-AExp_2e_ANum
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	BNot	#coq-Imp-AExp_2e_BNot
ref	0	BGt	#coq-Imp-AExp_2e_BGt
ref	0	ANum	#coq-Imp-AExp_2e_ANum
ref	0	ANum	#coq-Imp-AExp_2e_ANum
ref	2	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	optimize_0plus_b_test2	coq-Imp-AExp_2e_optimize_0plus_b_test2
ref	0	optimize_0plus_b	#coq-Imp-AExp_2e_optimize_0plus_b
ref	0	BAnd	#coq-Imp-AExp_2e_BAnd
ref	0	BLe	#coq-Imp-AExp_2e_BLe
ref	0	APlus	#coq-Imp-AExp_2e_APlus
ref	0	ANum	#coq-Imp-AExp_2e_ANum
ref	0	ANum	#coq-Imp-AExp_2e_ANum
ref	0	ANum	#coq-Imp-AExp_2e_ANum
ref	0	BTrue	#coq-Imp-AExp_2e_BTrue
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	BAnd	#coq-Imp-AExp_2e_BAnd
ref	0	BLe	#coq-Imp-AExp_2e_BLe
ref	0	ANum	#coq-Imp-AExp_2e_ANum
ref	0	ANum	#coq-Imp-AExp_2e_ANum
ref	0	BTrue	#coq-Imp-AExp_2e_BTrue
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	optimize_0plus_b_sound	coq-Imp-AExp_2e_optimize_0plus_b_sound
def	0	b	coq-Imp-b_3a_43
ref	0	beval	#coq-Imp-AExp_2e_beval
ref	0	optimize_0plus_b	#coq-Imp-AExp_2e_optimize_0plus_b
ref	0	b	#coq-Imp-b_3a_43
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	beval	#coq-Imp-AExp_2e_beval
ref	0	b	#coq-Imp-b_3a_43
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
def	0	invert_example1	coq-Imp-AExp_2e_invert_example1
def	0	a	coq-Imp-a_3a_44
def	0	b	coq-Imp-b_3a_45
def	0	c	coq-Imp-c_3a_46
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	a	#coq-Imp-a_3a_44
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	b	#coq-Imp-b_3a_45
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	a	#coq-Imp-a_3a_44
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	c	#coq-Imp-c_3a_46
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	b	#coq-Imp-b_3a_45
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	c	#coq-Imp-c_3a_46
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
def	0	silly_presburger_example	coq-Imp-AExp_2e_silly_presburger_example
def	0	m	coq-Imp-m_3a_47
def	0	n	coq-Imp-n_3a_48
def	0	o	coq-Imp-o_3a_49
def	0	p	coq-Imp-p_3a_50
ref	0	m	#coq-Imp-m_3a_47
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-Imp-n_3a_48
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	n	#coq-Imp-n_3a_48
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	o	#coq-Imp-o_3a_49
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	o	#coq-Imp-o_3a_49
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	p	#coq-Imp-p_3a_50
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	m	#coq-Imp-m_3a_47
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	p	#coq-Imp-p_3a_50
def	0	add_comm__lia	coq-Imp-AExp_2e_add_comm__lia
def	0	m	coq-Imp-m_3a_51
def	0	n	coq-Imp-n_3a_52
ref	0	m	#coq-Imp-m_3a_51
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-Imp-n_3a_52
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Imp-n_3a_52
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-Imp-m_3a_51
def	0	add_assoc__lia	coq-Imp-AExp_2e_add_assoc__lia
def	0	m	coq-Imp-m_3a_53
def	0	n	coq-Imp-n_3a_54
def	0	p	coq-Imp-p_3a_55
ref	0	m	#coq-Imp-m_3a_53
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-Imp-n_3a_54
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	p	#coq-Imp-p_3a_55
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-Imp-m_3a_53
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-Imp-n_3a_54
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	p	#coq-Imp-p_3a_55
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
def	0	aevalR_first_try	coq-Imp-AExp_2e_aevalR_first_try
def	0	aevalR	coq-Imp-AExp_2e_aevalR_first_try_2e_aevalR
ref	0	aexp	#coq-Imp-AExp_2e_aexp
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	E_ANum	coq-Imp-AExp_2e_aevalR_first_try_2e_E_ANum
def	0	n	coq-Imp-n_3a_58
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	aevalR	@Imp
ref	0	ANum	#coq-Imp-AExp_2e_ANum
ref	0	n	#coq-Imp-n_3a_58
ref	0	n	#coq-Imp-n_3a_58
def	0	E_APlus	coq-Imp-AExp_2e_aevalR_first_try_2e_E_APlus
def	0	e₁	coq-Imp-e1_3a_59
def	0	e₂	coq-Imp-e2_3a_60
ref	0	aexp	#coq-Imp-AExp_2e_aexp
def	0	n₁	coq-Imp-n1_3a_61
def	0	n₂	coq-Imp-n2_3a_62
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	aevalR	@Imp
ref	0	e₁	#coq-Imp-e1_3a_59
ref	0	n₁	#coq-Imp-n1_3a_61
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	aevalR	@Imp
ref	0	e₂	#coq-Imp-e2_3a_60
ref	0	n₂	#coq-Imp-n2_3a_62
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	aevalR	@Imp
ref	0	APlus	#coq-Imp-AExp_2e_APlus
ref	0	e₁	#coq-Imp-e1_3a_59
ref	0	e₂	#coq-Imp-e2_3a_60
ref	0	n₁	#coq-Imp-n1_3a_61
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	n₂	#coq-Imp-n2_3a_62
def	0	E_AMinus	coq-Imp-AExp_2e_aevalR_first_try_2e_E_AMinus
def	0	e₁	coq-Imp-e1_3a_63
def	0	e₂	coq-Imp-e2_3a_64
ref	0	aexp	#coq-Imp-AExp_2e_aexp
def	0	n₁	coq-Imp-n1_3a_65
def	0	n₂	coq-Imp-n2_3a_66
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	aevalR	@Imp
ref	0	e₁	#coq-Imp-e1_3a_63
ref	0	n₁	#coq-Imp-n1_3a_65
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	aevalR	@Imp
ref	0	e₂	#coq-Imp-e2_3a_64
ref	0	n₂	#coq-Imp-n2_3a_66
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	aevalR	@Imp
ref	0	AMinus	#coq-Imp-AExp_2e_AMinus
ref	0	e₁	#coq-Imp-e1_3a_63
ref	0	e₂	#coq-Imp-e2_3a_64
ref	0	n₁	#coq-Imp-n1_3a_65
ref	0	-	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#::nat_scope:x_'-'_x
ref	0	n₂	#coq-Imp-n2_3a_66
def	0	E_AMult	coq-Imp-AExp_2e_aevalR_first_try_2e_E_AMult
def	0	e₁	coq-Imp-e1_3a_67
def	0	e₂	coq-Imp-e2_3a_68
ref	0	aexp	#coq-Imp-AExp_2e_aexp
def	0	n₁	coq-Imp-n1_3a_69
def	0	n₂	coq-Imp-n2_3a_70
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	aevalR	@Imp
ref	0	e₁	#coq-Imp-e1_3a_67
ref	0	n₁	#coq-Imp-n1_3a_69
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	aevalR	@Imp
ref	0	e₂	#coq-Imp-e2_3a_68
ref	0	n₂	#coq-Imp-n2_3a_70
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	aevalR	@Imp
ref	0	AMult	#coq-Imp-AExp_2e_AMult
ref	0	e₁	#coq-Imp-e1_3a_67
ref	0	e₂	#coq-Imp-e2_3a_68
ref	0	n₁	#coq-Imp-n1_3a_69
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	n₂	#coq-Imp-n2_3a_70
def	0	HypothesisNames	coq-Imp-AExp_2e_aevalR_first_try_2e_HypothesisNames
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
def	0	aevalR	coq-Imp-AExp_2e_aevalR_first_try_2e_HypothesisNames_2e_aevalR
ref	0	aexp	#coq-Imp-AExp_2e_aexp
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	E_ANum	coq-Imp-AExp_2e_aevalR_first_try_2e_HypothesisNames_2e_E_ANum
def	0	n	coq-Imp-n_3a_73
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	aevalR	@Imp
ref	0	ANum	#coq-Imp-AExp_2e_ANum
ref	0	n	#coq-Imp-n_3a_73
ref	0	n	#coq-Imp-n_3a_73
def	0	E_APlus	coq-Imp-AExp_2e_aevalR_first_try_2e_HypothesisNames_2e_E_APlus
def	0	e₁	coq-Imp-e1_3a_74
def	0	e₂	coq-Imp-e2_3a_75
ref	0	aexp	#coq-Imp-AExp_2e_aexp
def	0	n₁	coq-Imp-n1_3a_76
def	0	n₂	coq-Imp-n2_3a_77
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	H₁	coq-Imp-H1_3a_78
ref	0	aevalR	@Imp
ref	0	e₁	#coq-Imp-e1_3a_74
ref	0	n₁	#coq-Imp-n1_3a_76
def	0	H₂	coq-Imp-H2_3a_79
ref	0	aevalR	@Imp
ref	0	e₂	#coq-Imp-e2_3a_75
ref	0	n₂	#coq-Imp-n2_3a_77
ref	0	aevalR	@Imp
ref	0	APlus	#coq-Imp-AExp_2e_APlus
ref	0	e₁	#coq-Imp-e1_3a_74
ref	0	e₂	#coq-Imp-e2_3a_75
ref	0	n₁	#coq-Imp-n1_3a_76
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	n₂	#coq-Imp-n2_3a_77
def	0	E_AMinus	coq-Imp-AExp_2e_aevalR_first_try_2e_HypothesisNames_2e_E_AMinus
def	0	e₁	coq-Imp-e1_3a_80
def	0	e₂	coq-Imp-e2_3a_81
ref	0	aexp	#coq-Imp-AExp_2e_aexp
def	0	n₁	coq-Imp-n1_3a_82
def	0	n₂	coq-Imp-n2_3a_83
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	H₁	coq-Imp-H1_3a_84
ref	0	aevalR	@Imp
ref	0	e₁	#coq-Imp-e1_3a_80
ref	0	n₁	#coq-Imp-n1_3a_82
def	0	H₂	coq-Imp-H2_3a_85
ref	0	aevalR	@Imp
ref	0	e₂	#coq-Imp-e2_3a_81
ref	0	n₂	#coq-Imp-n2_3a_83
ref	0	aevalR	@Imp
ref	0	AMinus	#coq-Imp-AExp_2e_AMinus
ref	0	e₁	#coq-Imp-e1_3a_80
ref	0	e₂	#coq-Imp-e2_3a_81
ref	0	n₁	#coq-Imp-n1_3a_82
ref	0	-	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#::nat_scope:x_'-'_x
ref	0	n₂	#coq-Imp-n2_3a_83
def	0	E_AMult	coq-Imp-AExp_2e_aevalR_first_try_2e_HypothesisNames_2e_E_AMult
def	0	e₁	coq-Imp-e1_3a_86
def	0	e₂	coq-Imp-e2_3a_87
ref	0	aexp	#coq-Imp-AExp_2e_aexp
def	0	n₁	coq-Imp-n1_3a_88
def	0	n₂	coq-Imp-n2_3a_89
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	H₁	coq-Imp-H1_3a_90
ref	0	aevalR	@Imp
ref	0	e₁	#coq-Imp-e1_3a_86
ref	0	n₁	#coq-Imp-n1_3a_88
def	0	H₂	coq-Imp-H2_3a_91
ref	0	aevalR	@Imp
ref	0	e₂	#coq-Imp-e2_3a_87
ref	0	n₂	#coq-Imp-n2_3a_89
ref	0	aevalR	@Imp
ref	0	AMult	#coq-Imp-AExp_2e_AMult
ref	0	e₁	#coq-Imp-e1_3a_86
ref	0	e₂	#coq-Imp-e2_3a_87
ref	0	n₁	#coq-Imp-n1_3a_88
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	n₂	#coq-Imp-n2_3a_89
"#

/-- Links of the Coq block `(links := 22)`. -/
def b22 : String := r#"
ref	0	HypothesisNames	#coq-Imp-AExp_2e_aevalR_first_try_2e_HypothesisNames
"#

/-- Links of the Coq block `(links := 23)`. -/
def b23 : String := r#"
def	0	"	coq-Imp-e388c99d648cf6fa1ed798726c0d097c
ref	0	aevalR	#coq-Imp-AExp_2e_aevalR_first_try_2e_aevalR
ref	0	aevalR_first_try	#coq-Imp-AExp_2e_aevalR_first_try
"#

/-- Links of the Coq block `(links := 24)`. -/
def b24 : String := r#"
def	0	aevalR	coq-Imp-AExp_2e_aevalR
ref	0	aexp	#coq-Imp-AExp_2e_aexp
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	E_ANum	coq-Imp-AExp_2e_E_ANum
def	0	n	coq-Imp-n_3a_94
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	#coq-Imp-16e9a8c0483e29d8b8b35f17eec604fa
ref	0	ANum	#coq-Imp-AExp_2e_ANum
ref	0	n	#coq-Imp-n_3a_94
ref	0	)	#coq-Imp-16e9a8c0483e29d8b8b35f17eec604fa
ref	0	==>	#coq-Imp-16e9a8c0483e29d8b8b35f17eec604fa
ref	0	n	#coq-Imp-n_3a_94
def	0	E_APlus	coq-Imp-AExp_2e_E_APlus
def	0	e₁	coq-Imp-e1_3a_95
def	0	e₂	coq-Imp-e2_3a_96
ref	0	aexp	#coq-Imp-AExp_2e_aexp
def	0	n₁	coq-Imp-n1_3a_97
def	0	n₂	coq-Imp-n2_3a_98
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	e₁	#coq-Imp-e1_3a_95
ref	0	==>	#coq-Imp-16e9a8c0483e29d8b8b35f17eec604fa
ref	0	n₁	#coq-Imp-n1_3a_97
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	e₂	#coq-Imp-e2_3a_96
ref	0	==>	#coq-Imp-16e9a8c0483e29d8b8b35f17eec604fa
ref	0	n₂	#coq-Imp-n2_3a_98
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	#coq-Imp-16e9a8c0483e29d8b8b35f17eec604fa
ref	0	APlus	#coq-Imp-AExp_2e_APlus
ref	0	e₁	#coq-Imp-e1_3a_95
ref	0	e₂	#coq-Imp-e2_3a_96
ref	0	)	#coq-Imp-16e9a8c0483e29d8b8b35f17eec604fa
ref	0	==>	#coq-Imp-16e9a8c0483e29d8b8b35f17eec604fa
ref	0	(	#coq-Imp-16e9a8c0483e29d8b8b35f17eec604fa
ref	0	n₁	#coq-Imp-n1_3a_97
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	n₂	#coq-Imp-n2_3a_98
ref	0	)	#coq-Imp-16e9a8c0483e29d8b8b35f17eec604fa
def	0	E_AMinus	coq-Imp-AExp_2e_E_AMinus
def	0	e₁	coq-Imp-e1_3a_99
def	0	e₂	coq-Imp-e2_3a_100
ref	0	aexp	#coq-Imp-AExp_2e_aexp
def	0	n₁	coq-Imp-n1_3a_101
def	0	n₂	coq-Imp-n2_3a_102
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	e₁	#coq-Imp-e1_3a_99
ref	0	==>	#coq-Imp-16e9a8c0483e29d8b8b35f17eec604fa
ref	0	n₁	#coq-Imp-n1_3a_101
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	e₂	#coq-Imp-e2_3a_100
ref	0	==>	#coq-Imp-16e9a8c0483e29d8b8b35f17eec604fa
ref	0	n₂	#coq-Imp-n2_3a_102
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	#coq-Imp-16e9a8c0483e29d8b8b35f17eec604fa
ref	0	AMinus	#coq-Imp-AExp_2e_AMinus
ref	0	e₁	#coq-Imp-e1_3a_99
ref	0	e₂	#coq-Imp-e2_3a_100
ref	0	)	#coq-Imp-16e9a8c0483e29d8b8b35f17eec604fa
ref	0	==>	#coq-Imp-16e9a8c0483e29d8b8b35f17eec604fa
ref	0	(	#coq-Imp-16e9a8c0483e29d8b8b35f17eec604fa
ref	0	n₁	#coq-Imp-n1_3a_101
ref	0	-	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#::nat_scope:x_'-'_x
ref	0	n₂	#coq-Imp-n2_3a_102
ref	0	)	#coq-Imp-16e9a8c0483e29d8b8b35f17eec604fa
def	0	E_AMult	coq-Imp-AExp_2e_E_AMult
def	0	e₁	coq-Imp-e1_3a_103
def	0	e₂	coq-Imp-e2_3a_104
ref	0	aexp	#coq-Imp-AExp_2e_aexp
def	0	n₁	coq-Imp-n1_3a_105
def	0	n₂	coq-Imp-n2_3a_106
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	e₁	#coq-Imp-e1_3a_103
ref	0	==>	#coq-Imp-16e9a8c0483e29d8b8b35f17eec604fa
ref	0	n₁	#coq-Imp-n1_3a_105
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	e₂	#coq-Imp-e2_3a_104
ref	0	==>	#coq-Imp-16e9a8c0483e29d8b8b35f17eec604fa
ref	0	n₂	#coq-Imp-n2_3a_106
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	#coq-Imp-16e9a8c0483e29d8b8b35f17eec604fa
ref	0	AMult	#coq-Imp-AExp_2e_AMult
ref	0	e₁	#coq-Imp-e1_3a_103
ref	0	e₂	#coq-Imp-e2_3a_104
ref	0	)	#coq-Imp-16e9a8c0483e29d8b8b35f17eec604fa
ref	0	==>	#coq-Imp-16e9a8c0483e29d8b8b35f17eec604fa
ref	0	(	#coq-Imp-16e9a8c0483e29d8b8b35f17eec604fa
ref	0	n₁	#coq-Imp-n1_3a_105
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	n₂	#coq-Imp-n2_3a_106
ref	0	)	#coq-Imp-16e9a8c0483e29d8b8b35f17eec604fa
def	0	"	coq-Imp-16e9a8c0483e29d8b8b35f17eec604fa
ref	0	aevalR	@Imp
"#

/-- Links of the Coq block `(links := 25)`. -/
def b25 : String := r#"
def	0	manual_grade_for_beval_rules	coq-Imp-AExp_2e_manual_grade_for_beval_rules
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
"#

/-- Links of the Coq block `(links := 26)`. -/
def b26 : String := r#"
def	0	aevalR_iff_aeval	coq-Imp-AExp_2e_aevalR_iff_aeval
def	0	a	coq-Imp-a_3a_107
def	0	n	coq-Imp-n_3a_108
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	a	#coq-Imp-a_3a_107
ref	0	==>	#coq-Imp-16e9a8c0483e29d8b8b35f17eec604fa
ref	0	n	#coq-Imp-n_3a_108
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	aeval	#coq-Imp-AExp_2e_aeval
ref	0	a	#coq-Imp-a_3a_107
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Imp-n_3a_108
ref	0	E_ANum	#coq-Imp-AExp_2e_E_ANum
ref	0	E_APlus	#coq-Imp-AExp_2e_E_APlus
ref	0	E_AMinus	#coq-Imp-AExp_2e_E_AMinus
ref	0	E_AMult	#coq-Imp-AExp_2e_E_AMult
"#

/-- Links of the Coq block `(links := 27)`. -/
def b27 : String := r#"
def	0	aevalR_iff_aeval'	coq-Imp-AExp_2e_aevalR_iff_aeval_27_
def	0	a	coq-Imp-a_3a_109
def	0	n	coq-Imp-n_3a_110
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	a	#coq-Imp-a_3a_109
ref	0	==>	#coq-Imp-16e9a8c0483e29d8b8b35f17eec604fa
ref	0	n	#coq-Imp-n_3a_110
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	aeval	#coq-Imp-AExp_2e_aeval
ref	0	a	#coq-Imp-a_3a_109
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Imp-n_3a_110
"#

/-- Links of the Coq block `(links := 28)`. -/
def b28 : String := r#"
def	0	bevalR	coq-Imp-AExp_2e_bevalR
ref	0	bexp	#coq-Imp-AExp_2e_bexp
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	"	coq-Imp-537bdfcba03c8f3fc0db3931fceaa7d4
ref	0	bevalR	@Imp
def	0	bevalR_iff_beval	coq-Imp-AExp_2e_bevalR_iff_beval
def	0	b	coq-Imp-b_3a_113
def	0	bv	coq-Imp-bv_3a_114
ref	0	b	#coq-Imp-b_3a_113
ref	0	==>	#coq-Imp-537bdfcba03c8f3fc0db3931fceaa7d4
ref	0	b	#coq-Imp-537bdfcba03c8f3fc0db3931fceaa7d4
ref	0	bv	#coq-Imp-bv_3a_114
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	beval	#coq-Imp-AExp_2e_beval
ref	0	b	#coq-Imp-b_3a_113
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	bv	#coq-Imp-bv_3a_114
"#

/-- Links of the Coq block `(links := 29)`. -/
def b29 : String := r#"
ref	0	AExp	#coq-Imp-AExp
"#

/-- Links of the Coq block `(links := 30)`. -/
def b30 : String := r#"
def	0	aevalR_division	coq-Imp-aevalR_division
"#

/-- Links of the Coq block `(links := 31)`. -/
def b31 : String := r#"
def	0	aexp	coq-Imp-aevalR_division_2e_aexp
def	0	ANum	coq-Imp-aevalR_division_2e_ANum
def	0	n	coq-Imp-n_3a_117
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	APlus	coq-Imp-aevalR_division_2e_APlus
def	0	a₁	coq-Imp-a1_3a_118
def	0	a₂	coq-Imp-a2_3a_119
ref	0	aexp	@Imp
def	0	AMinus	coq-Imp-aevalR_division_2e_AMinus
def	0	a₁	coq-Imp-a1_3a_120
def	0	a₂	coq-Imp-a2_3a_121
ref	0	aexp	@Imp
def	0	AMult	coq-Imp-aevalR_division_2e_AMult
def	0	a₁	coq-Imp-a1_3a_122
def	0	a₂	coq-Imp-a2_3a_123
ref	0	aexp	@Imp
def	0	ADiv	coq-Imp-aevalR_division_2e_ADiv
def	0	a₁	coq-Imp-a1_3a_124
def	0	a₂	coq-Imp-a2_3a_125
ref	0	aexp	@Imp
"#

/-- Links of the Coq block `(links := 32)`. -/
def b32 : String := r#"
def	0	aevalR	coq-Imp-aevalR_division_2e_aevalR
ref	0	aexp	#coq-Imp-aevalR_division_2e_aexp
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	E_ANum	coq-Imp-aevalR_division_2e_E_ANum
def	0	n	coq-Imp-n_3a_128
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	#coq-Imp-85dec74cb30cb5a47d1089acdd7473e9
ref	0	ANum	#coq-Imp-aevalR_division_2e_ANum
ref	0	n	#coq-Imp-n_3a_128
ref	0	)	#coq-Imp-85dec74cb30cb5a47d1089acdd7473e9
ref	0	==>	#coq-Imp-85dec74cb30cb5a47d1089acdd7473e9
ref	0	n	#coq-Imp-n_3a_128
def	0	E_APlus	coq-Imp-aevalR_division_2e_E_APlus
def	0	a₁	coq-Imp-a1_3a_129
def	0	a₂	coq-Imp-a2_3a_130
ref	0	aexp	#coq-Imp-aevalR_division_2e_aexp
def	0	n₁	coq-Imp-n1_3a_131
def	0	n₂	coq-Imp-n2_3a_132
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	a₁	#coq-Imp-a1_3a_129
ref	0	==>	#coq-Imp-85dec74cb30cb5a47d1089acdd7473e9
ref	0	n₁	#coq-Imp-n1_3a_131
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	a₂	#coq-Imp-a2_3a_130
ref	0	==>	#coq-Imp-85dec74cb30cb5a47d1089acdd7473e9
ref	0	n₂	#coq-Imp-n2_3a_132
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	#coq-Imp-85dec74cb30cb5a47d1089acdd7473e9
ref	0	APlus	#coq-Imp-aevalR_division_2e_APlus
ref	0	a₁	#coq-Imp-a1_3a_129
ref	0	a₂	#coq-Imp-a2_3a_130
ref	0	)	#coq-Imp-85dec74cb30cb5a47d1089acdd7473e9
ref	0	==>	#coq-Imp-85dec74cb30cb5a47d1089acdd7473e9
ref	0	(	#coq-Imp-85dec74cb30cb5a47d1089acdd7473e9
ref	0	n₁	#coq-Imp-n1_3a_131
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	n₂	#coq-Imp-n2_3a_132
ref	0	)	#coq-Imp-85dec74cb30cb5a47d1089acdd7473e9
def	0	E_AMinus	coq-Imp-aevalR_division_2e_E_AMinus
def	0	a₁	coq-Imp-a1_3a_133
def	0	a₂	coq-Imp-a2_3a_134
ref	0	aexp	#coq-Imp-aevalR_division_2e_aexp
def	0	n₁	coq-Imp-n1_3a_135
def	0	n₂	coq-Imp-n2_3a_136
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	a₁	#coq-Imp-a1_3a_133
ref	0	==>	#coq-Imp-85dec74cb30cb5a47d1089acdd7473e9
ref	0	n₁	#coq-Imp-n1_3a_135
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	a₂	#coq-Imp-a2_3a_134
ref	0	==>	#coq-Imp-85dec74cb30cb5a47d1089acdd7473e9
ref	0	n₂	#coq-Imp-n2_3a_136
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	#coq-Imp-85dec74cb30cb5a47d1089acdd7473e9
ref	0	AMinus	#coq-Imp-aevalR_division_2e_AMinus
ref	0	a₁	#coq-Imp-a1_3a_133
ref	0	a₂	#coq-Imp-a2_3a_134
ref	0	)	#coq-Imp-85dec74cb30cb5a47d1089acdd7473e9
ref	0	==>	#coq-Imp-85dec74cb30cb5a47d1089acdd7473e9
ref	0	(	#coq-Imp-85dec74cb30cb5a47d1089acdd7473e9
ref	0	n₁	#coq-Imp-n1_3a_135
ref	0	-	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#::nat_scope:x_'-'_x
ref	0	n₂	#coq-Imp-n2_3a_136
ref	0	)	#coq-Imp-85dec74cb30cb5a47d1089acdd7473e9
def	0	E_AMult	coq-Imp-aevalR_division_2e_E_AMult
def	0	a₁	coq-Imp-a1_3a_137
def	0	a₂	coq-Imp-a2_3a_138
ref	0	aexp	#coq-Imp-aevalR_division_2e_aexp
def	0	n₁	coq-Imp-n1_3a_139
def	0	n₂	coq-Imp-n2_3a_140
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	a₁	#coq-Imp-a1_3a_137
ref	0	==>	#coq-Imp-85dec74cb30cb5a47d1089acdd7473e9
ref	0	n₁	#coq-Imp-n1_3a_139
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	a₂	#coq-Imp-a2_3a_138
ref	0	==>	#coq-Imp-85dec74cb30cb5a47d1089acdd7473e9
ref	0	n₂	#coq-Imp-n2_3a_140
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	#coq-Imp-85dec74cb30cb5a47d1089acdd7473e9
ref	0	AMult	#coq-Imp-aevalR_division_2e_AMult
ref	0	a₁	#coq-Imp-a1_3a_137
ref	0	a₂	#coq-Imp-a2_3a_138
ref	0	)	#coq-Imp-85dec74cb30cb5a47d1089acdd7473e9
ref	0	==>	#coq-Imp-85dec74cb30cb5a47d1089acdd7473e9
ref	0	(	#coq-Imp-85dec74cb30cb5a47d1089acdd7473e9
ref	0	n₁	#coq-Imp-n1_3a_139
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	n₂	#coq-Imp-n2_3a_140
ref	0	)	#coq-Imp-85dec74cb30cb5a47d1089acdd7473e9
def	0	E_ADiv	coq-Imp-aevalR_division_2e_E_ADiv
def	0	a₁	coq-Imp-a1_3a_141
def	0	a₂	coq-Imp-a2_3a_142
ref	0	aexp	#coq-Imp-aevalR_division_2e_aexp
def	0	n₁	coq-Imp-n1_3a_143
def	0	n₂	coq-Imp-n2_3a_144
def	0	n₃	coq-Imp-n3_3a_145
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	a₁	#coq-Imp-a1_3a_141
ref	0	==>	#coq-Imp-85dec74cb30cb5a47d1089acdd7473e9
ref	0	n₁	#coq-Imp-n1_3a_143
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	a₂	#coq-Imp-a2_3a_142
ref	0	==>	#coq-Imp-85dec74cb30cb5a47d1089acdd7473e9
ref	0	n₂	#coq-Imp-n2_3a_144
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n₂	#coq-Imp-n2_3a_144
ref	0	>	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'>'_x
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	mult	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#mult
ref	0	n₂	#coq-Imp-n2_3a_144
ref	0	n₃	#coq-Imp-n3_3a_145
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n₁	#coq-Imp-n1_3a_143
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	#coq-Imp-85dec74cb30cb5a47d1089acdd7473e9
ref	0	ADiv	#coq-Imp-aevalR_division_2e_ADiv
ref	0	a₁	#coq-Imp-a1_3a_141
ref	0	a₂	#coq-Imp-a2_3a_142
ref	0	)	#coq-Imp-85dec74cb30cb5a47d1089acdd7473e9
ref	0	==>	#coq-Imp-85dec74cb30cb5a47d1089acdd7473e9
ref	0	n₃	#coq-Imp-n3_3a_145
def	0	"	coq-Imp-85dec74cb30cb5a47d1089acdd7473e9
ref	0	aevalR	@Imp
"#

/-- Links of the Coq block `(links := 33)`. -/
def b33 : String := r#"
ref	0	aevalR_division	#coq-Imp-aevalR_division
def	0	aevalR_extended	coq-Imp-aevalR_extended
"#

/-- Links of the Coq block `(links := 34)`. -/
def b34 : String := r#"
def	0	aexp	coq-Imp-aevalR_extended_2e_aexp
def	0	AAny	coq-Imp-aevalR_extended_2e_AAny
def	0	ANum	coq-Imp-aevalR_extended_2e_ANum
def	0	n	coq-Imp-n_3a_148
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	APlus	coq-Imp-aevalR_extended_2e_APlus
def	0	a₁	coq-Imp-a1_3a_149
def	0	a₂	coq-Imp-a2_3a_150
ref	0	aexp	@Imp
def	0	AMinus	coq-Imp-aevalR_extended_2e_AMinus
def	0	a₁	coq-Imp-a1_3a_151
def	0	a₂	coq-Imp-a2_3a_152
ref	0	aexp	@Imp
def	0	AMult	coq-Imp-aevalR_extended_2e_AMult
def	0	a₁	coq-Imp-a1_3a_153
def	0	a₂	coq-Imp-a2_3a_154
ref	0	aexp	@Imp
"#

/-- Links of the Coq block `(links := 35)`. -/
def b35 : String := r#"
def	0	aevalR	coq-Imp-aevalR_extended_2e_aevalR
ref	0	aexp	#coq-Imp-aevalR_extended_2e_aexp
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	E_Any	coq-Imp-aevalR_extended_2e_E_Any
def	0	n	coq-Imp-n_3a_157
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	AAny	#coq-Imp-aevalR_extended_2e_AAny
ref	0	==>	#coq-Imp-13e1a0d6f896b2a3e0bf5b7bef0dc598
ref	0	n	#coq-Imp-n_3a_157
def	0	E_ANum	coq-Imp-aevalR_extended_2e_E_ANum
def	0	n	coq-Imp-n_3a_158
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	#coq-Imp-13e1a0d6f896b2a3e0bf5b7bef0dc598
ref	0	ANum	#coq-Imp-aevalR_extended_2e_ANum
ref	0	n	#coq-Imp-n_3a_158
ref	0	)	#coq-Imp-13e1a0d6f896b2a3e0bf5b7bef0dc598
ref	0	==>	#coq-Imp-13e1a0d6f896b2a3e0bf5b7bef0dc598
ref	0	n	#coq-Imp-n_3a_158
def	0	E_APlus	coq-Imp-aevalR_extended_2e_E_APlus
def	0	a₁	coq-Imp-a1_3a_159
def	0	a₂	coq-Imp-a2_3a_160
ref	0	aexp	#coq-Imp-aevalR_extended_2e_aexp
def	0	n₁	coq-Imp-n1_3a_161
def	0	n₂	coq-Imp-n2_3a_162
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	a₁	#coq-Imp-a1_3a_159
ref	0	==>	#coq-Imp-13e1a0d6f896b2a3e0bf5b7bef0dc598
ref	0	n₁	#coq-Imp-n1_3a_161
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	a₂	#coq-Imp-a2_3a_160
ref	0	==>	#coq-Imp-13e1a0d6f896b2a3e0bf5b7bef0dc598
ref	0	n₂	#coq-Imp-n2_3a_162
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	#coq-Imp-13e1a0d6f896b2a3e0bf5b7bef0dc598
ref	0	APlus	#coq-Imp-aevalR_extended_2e_APlus
ref	0	a₁	#coq-Imp-a1_3a_159
ref	0	a₂	#coq-Imp-a2_3a_160
ref	0	)	#coq-Imp-13e1a0d6f896b2a3e0bf5b7bef0dc598
ref	0	==>	#coq-Imp-13e1a0d6f896b2a3e0bf5b7bef0dc598
ref	0	(	#coq-Imp-13e1a0d6f896b2a3e0bf5b7bef0dc598
ref	0	n₁	#coq-Imp-n1_3a_161
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	n₂	#coq-Imp-n2_3a_162
ref	0	)	#coq-Imp-13e1a0d6f896b2a3e0bf5b7bef0dc598
def	0	E_AMinus	coq-Imp-aevalR_extended_2e_E_AMinus
def	0	a₁	coq-Imp-a1_3a_163
def	0	a₂	coq-Imp-a2_3a_164
ref	0	aexp	#coq-Imp-aevalR_extended_2e_aexp
def	0	n₁	coq-Imp-n1_3a_165
def	0	n₂	coq-Imp-n2_3a_166
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	a₁	#coq-Imp-a1_3a_163
ref	0	==>	#coq-Imp-13e1a0d6f896b2a3e0bf5b7bef0dc598
ref	0	n₁	#coq-Imp-n1_3a_165
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	a₂	#coq-Imp-a2_3a_164
ref	0	==>	#coq-Imp-13e1a0d6f896b2a3e0bf5b7bef0dc598
ref	0	n₂	#coq-Imp-n2_3a_166
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	#coq-Imp-13e1a0d6f896b2a3e0bf5b7bef0dc598
ref	0	AMinus	#coq-Imp-aevalR_extended_2e_AMinus
ref	0	a₁	#coq-Imp-a1_3a_163
ref	0	a₂	#coq-Imp-a2_3a_164
ref	0	)	#coq-Imp-13e1a0d6f896b2a3e0bf5b7bef0dc598
ref	0	==>	#coq-Imp-13e1a0d6f896b2a3e0bf5b7bef0dc598
ref	0	(	#coq-Imp-13e1a0d6f896b2a3e0bf5b7bef0dc598
ref	0	n₁	#coq-Imp-n1_3a_165
ref	0	-	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#::nat_scope:x_'-'_x
ref	0	n₂	#coq-Imp-n2_3a_166
ref	0	)	#coq-Imp-13e1a0d6f896b2a3e0bf5b7bef0dc598
def	0	E_AMult	coq-Imp-aevalR_extended_2e_E_AMult
def	0	a₁	coq-Imp-a1_3a_167
def	0	a₂	coq-Imp-a2_3a_168
ref	0	aexp	#coq-Imp-aevalR_extended_2e_aexp
def	0	n₁	coq-Imp-n1_3a_169
def	0	n₂	coq-Imp-n2_3a_170
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	a₁	#coq-Imp-a1_3a_167
ref	0	==>	#coq-Imp-13e1a0d6f896b2a3e0bf5b7bef0dc598
ref	0	n₁	#coq-Imp-n1_3a_169
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	a₂	#coq-Imp-a2_3a_168
ref	0	==>	#coq-Imp-13e1a0d6f896b2a3e0bf5b7bef0dc598
ref	0	n₂	#coq-Imp-n2_3a_170
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	#coq-Imp-13e1a0d6f896b2a3e0bf5b7bef0dc598
ref	0	AMult	#coq-Imp-aevalR_extended_2e_AMult
ref	0	a₁	#coq-Imp-a1_3a_167
ref	0	a₂	#coq-Imp-a2_3a_168
ref	0	)	#coq-Imp-13e1a0d6f896b2a3e0bf5b7bef0dc598
ref	0	==>	#coq-Imp-13e1a0d6f896b2a3e0bf5b7bef0dc598
ref	0	(	#coq-Imp-13e1a0d6f896b2a3e0bf5b7bef0dc598
ref	0	n₁	#coq-Imp-n1_3a_169
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	n₂	#coq-Imp-n2_3a_170
ref	0	)	#coq-Imp-13e1a0d6f896b2a3e0bf5b7bef0dc598
def	0	"	coq-Imp-13e1a0d6f896b2a3e0bf5b7bef0dc598
ref	0	aevalR	@Imp
ref	0	aevalR_extended	#coq-Imp-aevalR_extended
"#

/-- Links of the Coq block `(links := 36)`. -/
def b36 : String := r#"
def	0	state	coq-Imp-state
ref	0	total_map	#coq-Maps-total_map
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
"#

/-- Links of the Coq block `(links := 37)`. -/
def b37 : String := r#"
def	0	aexp	coq-Imp-aexp
def	0	ANum	coq-Imp-ANum
def	0	n	coq-Imp-n_3a_173
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	AId	coq-Imp-AId
def	0	x	coq-Imp-x_3a_174
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
def	0	APlus	coq-Imp-APlus
def	0	a₁	coq-Imp-a1_3a_175
def	0	a₂	coq-Imp-a2_3a_176
ref	0	aexp	@Imp
def	0	AMinus	coq-Imp-AMinus
def	0	a₁	coq-Imp-a1_3a_177
def	0	a₂	coq-Imp-a2_3a_178
ref	0	aexp	@Imp
def	0	AMult	coq-Imp-AMult
def	0	a₁	coq-Imp-a1_3a_179
def	0	a₂	coq-Imp-a2_3a_180
ref	0	aexp	@Imp
"#

/-- Links of the Coq block `(links := 38)`. -/
def b38 : String := r#"
def	0	W	coq-Imp-W
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
def	0	X	coq-Imp-X
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
def	0	Y	coq-Imp-Y
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
def	0	Z	coq-Imp-Z
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
"#

/-- Links of the Coq block `(links := 39)`. -/
def b39 : String := r#"
def	0	bexp	coq-Imp-bexp
def	0	BTrue	coq-Imp-BTrue
def	0	BFalse	coq-Imp-BFalse
def	0	BEq	coq-Imp-BEq
def	0	a₁	coq-Imp-a1_3a_183
def	0	a₂	coq-Imp-a2_3a_184
ref	0	aexp	#coq-Imp-aexp
def	0	BNeq	coq-Imp-BNeq
def	0	a₁	coq-Imp-a1_3a_185
def	0	a₂	coq-Imp-a2_3a_186
ref	0	aexp	#coq-Imp-aexp
def	0	BLe	coq-Imp-BLe
def	0	a₁	coq-Imp-a1_3a_187
def	0	a₂	coq-Imp-a2_3a_188
ref	0	aexp	#coq-Imp-aexp
def	0	BGt	coq-Imp-BGt
def	0	a₁	coq-Imp-a1_3a_189
def	0	a₂	coq-Imp-a2_3a_190
ref	0	aexp	#coq-Imp-aexp
def	0	BNot	coq-Imp-BNot
def	0	b	coq-Imp-b_3a_191
ref	0	bexp	@Imp
def	0	BAnd	coq-Imp-BAnd
def	0	b₁	coq-Imp-b1_3a_192
def	0	b₂	coq-Imp-b2_3a_193
ref	0	bexp	@Imp
"#

/-- Links of the Coq block `(links := 40)`. -/
def b40 : String := r#"
ref	0	AId	#coq-Imp-AId
ref	0	:	#coq-Imp-AId
ref	0	string	#coq-Imp-AId
ref	0	>->	#coq-Imp-AId
ref	0	aexp	#coq-Imp-AId
ref	0	ANum	#coq-Imp-ANum
ref	0	:	#coq-Imp-ANum
ref	0	nat	#coq-Imp-ANum
ref	0	>->	#coq-Imp-ANum
ref	0	aexp	#coq-Imp-ANum
def	0	"	coq-Imp-23430cd9e427d30c054d4f029e39cb7f
def	3	"	coq-Imp-580550f3f61a5037a1d7c9e0a8b2f874
def	1	"	coq-Imp-_3a_com_3a__3a_x
def	1	"	coq-Imp-_3a_com_3a__3a_x_x__27__2e__2e__27__x
def	1	"	coq-Imp-ad27fd091d9c8494ce7e5135135d19a8
ref	0	APlus	#coq-Imp-APlus
def	0	"	coq-Imp-_3a_com_3a__3a_x__27_-_27__x
ref	0	AMinus	#coq-Imp-AMinus
def	0	"	coq-Imp-a73c7b35e67094dc8ae672f3a93da066
ref	0	AMult	#coq-Imp-AMult
def	0	"	coq-Imp-_3a__3a__3a__27_true_27_
ref	1	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
def	0	"	coq-Imp-_3a_com_3a__3a__27_true_27_
ref	0	BTrue	#coq-Imp-BTrue
def	0	"	coq-Imp-_3a__3a__3a__27_false_27_
ref	1	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
def	0	"	coq-Imp-_3a_com_3a__3a__27_false_27_
ref	0	BFalse	#coq-Imp-BFalse
def	0	"	coq-Imp-d43f15edd52d29ae8e0f90730a25ed5c
ref	0	BLe	#coq-Imp-BLe
def	0	"	coq-Imp-_3a_com_3a__3a_x__27__3e__27__x
ref	0	BGt	#coq-Imp-BGt
def	0	"	coq-Imp-9e5b22caf5d7cf490e97976162618c2a
ref	0	BEq	#coq-Imp-BEq
def	0	"	coq-Imp-_3a_com_3a__3a_x__27__3c__3e__27__x
ref	0	BNeq	#coq-Imp-BNeq
def	0	"	coq-Imp-_3a_com_3a__3a_x__27__26__26__27__x
ref	0	BAnd	#coq-Imp-BAnd
def	0	"	coq-Imp-dfe50505b2b595242030c436d0d7d15f
ref	0	BNot	#coq-Imp-BNot
"#

/-- Links of the Coq block `(links := 41)`. -/
def b41 : String := r#"
def	0	example_aexp	coq-Imp-example_aexp
ref	0	aexp	#coq-Imp-aexp
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	+	#coq-Imp-ad27fd091d9c8494ce7e5135135d19a8
ref	0	(	#coq-Imp-580550f3f61a5037a1d7c9e0a8b2f874
ref	0	X	#coq-Imp-X
ref	0	×	#coq-Imp-a73c7b35e67094dc8ae672f3a93da066
ref	0	)	#coq-Imp-580550f3f61a5037a1d7c9e0a8b2f874
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
def	0	example_bexp	coq-Imp-example_bexp
ref	0	bexp	#coq-Imp-bexp
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	true	#coq-Imp-_3a_com_3a__3a__27_true_27_
ref	0	&&	#coq-Imp-_3a_com_3a__3a_x__27__26__26__27__x
ref	0	¬	#coq-Imp-dfe50505b2b595242030c436d0d7d15f
ref	0	(	#coq-Imp-580550f3f61a5037a1d7c9e0a8b2f874
ref	0	X	#coq-Imp-X
ref	0	≤	#coq-Imp-d43f15edd52d29ae8e0f90730a25ed5c
ref	0	)	#coq-Imp-580550f3f61a5037a1d7c9e0a8b2f874
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
"#

/-- Links of the Coq block `(links := 42)`. -/
def b42 : String := r#"
def	0	aeval	coq-Imp-aeval
def	0	st	coq-Imp-st_3a_194
ref	0	state	#coq-Imp-state
def	0	a	coq-Imp-a_3a_195
ref	0	aexp	#coq-Imp-aexp
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	a	#coq-Imp-a_3a_195
ref	0	ANum	#coq-Imp-ANum
ref	0	AId	#coq-Imp-AId
ref	0	st	#coq-Imp-st_3a_194
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	+	#coq-Imp-ad27fd091d9c8494ce7e5135135d19a8
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	aeval	@Imp
ref	0	st	#coq-Imp-st_3a_194
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	aeval	@Imp
ref	0	st	#coq-Imp-st_3a_194
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	-	#coq-Imp-_3a_com_3a__3a_x__27_-_27__x
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#::nat_scope:x_'-'_x
ref	0	aeval	@Imp
ref	0	st	#coq-Imp-st_3a_194
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#::nat_scope:x_'-'_x
ref	0	-	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#::nat_scope:x_'-'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#::nat_scope:x_'-'_x
ref	0	aeval	@Imp
ref	0	st	#coq-Imp-st_3a_194
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#::nat_scope:x_'-'_x
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	×	#coq-Imp-a73c7b35e67094dc8ae672f3a93da066
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	aeval	@Imp
ref	0	st	#coq-Imp-st_3a_194
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	aeval	@Imp
ref	0	st	#coq-Imp-st_3a_194
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ea2ff3d561159081cea6fb2e8113cc54
def	0	beval	coq-Imp-beval
def	0	st	coq-Imp-st_3a_198
ref	0	state	#coq-Imp-state
def	0	b	coq-Imp-b_3a_199
ref	0	bexp	#coq-Imp-bexp
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
ref	0	b	#coq-Imp-b_3a_199
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	true	#coq-Imp-_3a_com_3a__3a__27_true_27_
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	true	#coq-Imp-_3a__3a__3a__27_true_27_
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	false	#coq-Imp-_3a_com_3a__3a__27_false_27_
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	false	#coq-Imp-_3a__3a__3a__27_false_27_
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	=	#coq-Imp-9e5b22caf5d7cf490e97976162618c2a
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	aeval	#coq-Imp-aeval
ref	0	st	#coq-Imp-st_3a_198
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	=?	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	aeval	#coq-Imp-aeval
ref	0	st	#coq-Imp-st_3a_198
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	≠	#coq-Imp-_3a_com_3a__3a_x__27__3c__3e__27__x
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	negb	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#negb
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	aeval	#coq-Imp-aeval
ref	0	st	#coq-Imp-st_3a_198
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	=?	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	aeval	#coq-Imp-aeval
ref	0	st	#coq-Imp-st_3a_198
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	≤	#coq-Imp-d43f15edd52d29ae8e0f90730a25ed5c
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	aeval	#coq-Imp-aeval
ref	0	st	#coq-Imp-st_3a_198
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	<=?	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	aeval	#coq-Imp-aeval
ref	0	st	#coq-Imp-st_3a_198
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	>	#coq-Imp-_3a_com_3a__3a_x__27__3e__27__x
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	negb	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#negb
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	aeval	#coq-Imp-aeval
ref	0	st	#coq-Imp-st_3a_198
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	<=?	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	aeval	#coq-Imp-aeval
ref	0	st	#coq-Imp-st_3a_198
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	¬	#coq-Imp-dfe50505b2b595242030c436d0d7d15f
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	negb	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#negb
ref	0	beval	@Imp
ref	0	st	#coq-Imp-st_3a_198
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	&&	#coq-Imp-_3a_com_3a__3a_x__27__26__26__27__x
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	andb	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#andb
ref	0	beval	@Imp
ref	0	st	#coq-Imp-st_3a_198
ref	0	beval	@Imp
ref	0	st	#coq-Imp-st_3a_198
"#

/-- Links of the Coq block `(links := 43)`. -/
def b43 : String := r#"
def	0	empty_st	coq-Imp-empty_st
ref	0	__	#coq-Maps-8a0f3b16882e25c0a6dffabd026e6b26
ref	0	!->	#coq-Maps-8a0f3b16882e25c0a6dffabd026e6b26
"#

/-- Links of the Coq block `(links := 44)`. -/
def b44 : String := r#"
def	0	"	coq-Imp-c78e6ed7f05f8146dc2bcb368255bece
ref	1	!->	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	;	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	empty_st	#coq-Imp-empty_st
def	0	aexp1	coq-Imp-aexp1
ref	0	aeval	#coq-Imp-aeval
ref	0	X	#coq-Imp-X
ref	0	!->	#coq-Imp-c78e6ed7f05f8146dc2bcb368255bece
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	+	#coq-Imp-ad27fd091d9c8494ce7e5135135d19a8
ref	0	(	#coq-Imp-580550f3f61a5037a1d7c9e0a8b2f874
ref	0	X	#coq-Imp-X
ref	0	×	#coq-Imp-a73c7b35e67094dc8ae672f3a93da066
ref	0	)	#coq-Imp-580550f3f61a5037a1d7c9e0a8b2f874
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	aexp2	coq-Imp-aexp2
ref	0	aeval	#coq-Imp-aeval
ref	0	X	#coq-Imp-X
ref	0	!->	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	;	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	Y	#coq-Imp-Y
ref	0	!->	#coq-Imp-c78e6ed7f05f8146dc2bcb368255bece
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	Z	#coq-Imp-Z
ref	0	+	#coq-Imp-ad27fd091d9c8494ce7e5135135d19a8
ref	0	(	#coq-Imp-580550f3f61a5037a1d7c9e0a8b2f874
ref	0	X	#coq-Imp-X
ref	0	×	#coq-Imp-a73c7b35e67094dc8ae672f3a93da066
ref	0	Y	#coq-Imp-Y
ref	0	)	#coq-Imp-580550f3f61a5037a1d7c9e0a8b2f874
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	bexp1	coq-Imp-bexp1
ref	0	beval	#coq-Imp-beval
ref	0	X	#coq-Imp-X
ref	0	!->	#coq-Imp-c78e6ed7f05f8146dc2bcb368255bece
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	true	#coq-Imp-_3a_com_3a__3a__27_true_27_
ref	0	&&	#coq-Imp-_3a_com_3a__3a_x__27__26__26__27__x
ref	0	¬	#coq-Imp-dfe50505b2b595242030c436d0d7d15f
ref	0	(	#coq-Imp-580550f3f61a5037a1d7c9e0a8b2f874
ref	0	X	#coq-Imp-X
ref	0	≤	#coq-Imp-d43f15edd52d29ae8e0f90730a25ed5c
ref	0	)	#coq-Imp-580550f3f61a5037a1d7c9e0a8b2f874
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Imp-_3a__3a__3a__27_true_27_
"#

/-- Links of the Coq block `(links := 45)`. -/
def b45 : String := r#"
def	0	com	coq-Imp-com
def	0	CSkip	coq-Imp-CSkip
def	0	CAsgn	coq-Imp-CAsgn
def	0	x	coq-Imp-x_3a_204
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
def	0	a	coq-Imp-a_3a_205
ref	0	aexp	#coq-Imp-aexp
def	0	CSeq	coq-Imp-CSeq
def	0	c₁	coq-Imp-c1_3a_206
def	0	c₂	coq-Imp-c2_3a_207
ref	0	com	@Imp
def	0	CIf	coq-Imp-CIf
def	0	b	coq-Imp-b_3a_208
ref	0	bexp	#coq-Imp-bexp
def	0	c₁	coq-Imp-c1_3a_209
def	0	c₂	coq-Imp-c2_3a_210
ref	0	com	@Imp
def	0	CWhile	coq-Imp-CWhile
def	0	b	coq-Imp-b_3a_211
ref	0	bexp	#coq-Imp-bexp
def	0	c	coq-Imp-c_3a_212
ref	0	com	@Imp
"#

/-- Links of the Coq block `(links := 46)`. -/
def b46 : String := r#"
def	0	"	coq-Imp-_3a_com_3a_com_scope_3a__27_skip_27_
ref	0	CSkip	#coq-Imp-CSkip
def	0	"	coq-Imp-91e9aa710642047a93142bdf557f1a1b
ref	0	CAsgn	#coq-Imp-CAsgn
def	2	"	coq-Imp-313afe74ec81f2da17d8e7bca3b042e7
ref	0	CSeq	#coq-Imp-CSeq
def	2	"	coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	CIf	#coq-Imp-CIf
def	2	"	coq-Imp-_3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	CWhile	#coq-Imp-CWhile
"#

/-- Links of the Coq block `(links := 47)`. -/
def b47 : String := r#"
def	0	fact_in_coq	coq-Imp-fact_in_coq
ref	0	com	#coq-Imp-com
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	Z	#coq-Imp-Z
ref	0	:=	#coq-Imp-91e9aa710642047a93142bdf557f1a1b
ref	0	X	#coq-Imp-X
ref	0	;	#coq-Imp-313afe74ec81f2da17d8e7bca3b042e7
ref	0	Y	#coq-Imp-Y
ref	0	:=	#coq-Imp-91e9aa710642047a93142bdf557f1a1b
ref	0	;	#coq-Imp-313afe74ec81f2da17d8e7bca3b042e7
ref	0	while	#coq-Imp-_3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	Z	#coq-Imp-Z
ref	0	≠	#coq-Imp-_3a_com_3a__3a_x__27__3c__3e__27__x
ref	0	do	#coq-Imp-_3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	Y	#coq-Imp-Y
ref	0	:=	#coq-Imp-91e9aa710642047a93142bdf557f1a1b
ref	0	Y	#coq-Imp-Y
ref	0	×	#coq-Imp-a73c7b35e67094dc8ae672f3a93da066
ref	0	Z	#coq-Imp-Z
ref	0	;	#coq-Imp-313afe74ec81f2da17d8e7bca3b042e7
ref	0	Z	#coq-Imp-Z
ref	0	:=	#coq-Imp-91e9aa710642047a93142bdf557f1a1b
ref	0	Z	#coq-Imp-Z
ref	0	-	#coq-Imp-_3a_com_3a__3a_x__27_-_27__x
ref	0	end	#coq-Imp-_3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
"#

/-- Links of the Coq block `(links := 48)`. -/
def b48 : String := r#"
def	0	plus2	coq-Imp-plus2
ref	0	com	#coq-Imp-com
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	X	#coq-Imp-X
ref	0	:=	#coq-Imp-91e9aa710642047a93142bdf557f1a1b
ref	0	X	#coq-Imp-X
ref	0	+	#coq-Imp-ad27fd091d9c8494ce7e5135135d19a8
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
def	0	XtimesYinZ	coq-Imp-XtimesYinZ
ref	0	com	#coq-Imp-com
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	Z	#coq-Imp-Z
ref	0	:=	#coq-Imp-91e9aa710642047a93142bdf557f1a1b
ref	0	X	#coq-Imp-X
ref	0	×	#coq-Imp-a73c7b35e67094dc8ae672f3a93da066
ref	0	Y	#coq-Imp-Y
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
"#

/-- Links of the Coq block `(links := 49)`. -/
def b49 : String := r#"
def	0	subtract_slowly_body	coq-Imp-subtract_slowly_body
ref	0	com	#coq-Imp-com
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	Z	#coq-Imp-Z
ref	0	:=	#coq-Imp-91e9aa710642047a93142bdf557f1a1b
ref	0	Z	#coq-Imp-Z
ref	0	-	#coq-Imp-_3a_com_3a__3a_x__27_-_27__x
ref	0	;	#coq-Imp-313afe74ec81f2da17d8e7bca3b042e7
ref	0	X	#coq-Imp-X
ref	0	:=	#coq-Imp-91e9aa710642047a93142bdf557f1a1b
ref	0	X	#coq-Imp-X
ref	0	-	#coq-Imp-_3a_com_3a__3a_x__27_-_27__x
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
def	0	subtract_slowly	coq-Imp-subtract_slowly
ref	0	com	#coq-Imp-com
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	while	#coq-Imp-_3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	X	#coq-Imp-X
ref	0	≠	#coq-Imp-_3a_com_3a__3a_x__27__3c__3e__27__x
ref	0	do	#coq-Imp-_3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	subtract_slowly_body	#coq-Imp-subtract_slowly_body
ref	0	end	#coq-Imp-_3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
def	0	subtract_3_from_5_slowly	coq-Imp-subtract_3_from_5_slowly
ref	0	com	#coq-Imp-com
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	X	#coq-Imp-X
ref	0	:=	#coq-Imp-91e9aa710642047a93142bdf557f1a1b
ref	0	;	#coq-Imp-313afe74ec81f2da17d8e7bca3b042e7
ref	0	Z	#coq-Imp-Z
ref	0	:=	#coq-Imp-91e9aa710642047a93142bdf557f1a1b
ref	0	;	#coq-Imp-313afe74ec81f2da17d8e7bca3b042e7
ref	0	subtract_slowly	#coq-Imp-subtract_slowly
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
"#

/-- Links of the Coq block `(links := 50)`. -/
def b50 : String := r#"
def	0	loop	coq-Imp-loop
ref	0	com	#coq-Imp-com
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	while	#coq-Imp-_3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	true	#coq-Imp-_3a_com_3a__3a__27_true_27_
ref	0	do	#coq-Imp-_3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	skip	#coq-Imp-_3a_com_3a_com_scope_3a__27_skip_27_
ref	0	end	#coq-Imp-_3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
"#

/-- Links of the Coq block `(links := 51)`. -/
def b51 : String := r#"
def	0	ceval_fun_no_while	coq-Imp-ceval_fun_no_while
def	0	st	coq-Imp-st_3a_213
ref	0	state	#coq-Imp-state
def	0	c	coq-Imp-c_3a_214
ref	0	com	#coq-Imp-com
ref	0	state	#coq-Imp-state
ref	0	c	#coq-Imp-c_3a_214
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	skip	#coq-Imp-_3a_com_3a_com_scope_3a__27_skip_27_
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	st	#coq-Imp-st_3a_213
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	:=	#coq-Imp-91e9aa710642047a93142bdf557f1a1b
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	!->	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	aeval	#coq-Imp-aeval
ref	0	st	#coq-Imp-st_3a_213
ref	0	;	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	st	#coq-Imp-st_3a_213
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	;	#coq-Imp-313afe74ec81f2da17d8e7bca3b042e7
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
def	0	st'	coq-Imp-st_27__3a_217
ref	0	ceval_fun_no_while	@Imp
ref	0	st	#coq-Imp-st_3a_213
ref	0	ceval_fun_no_while	@Imp
ref	0	st'	#coq-Imp-st_27__3a_217
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	if	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	then	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	else	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	end	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	beval	#coq-Imp-beval
ref	0	st	#coq-Imp-st_3a_213
ref	0	ceval_fun_no_while	@Imp
ref	0	st	#coq-Imp-st_3a_213
ref	0	ceval_fun_no_while	@Imp
ref	0	st	#coq-Imp-st_3a_213
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	while	#coq-Imp-_3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	do	#coq-Imp-_3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	end	#coq-Imp-_3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	st	#coq-Imp-st_3a_213
"#

/-- Links of the Coq block `(links := 52)`. -/
def b52 : String := r#"
def	0	ceval	coq-Imp-ceval
ref	0	com	#coq-Imp-com
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	state	#coq-Imp-state
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	state	#coq-Imp-state
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	E_Skip	coq-Imp-E_Skip
def	0	st	coq-Imp-st_3a_220
ref	0	st	#coq-Imp-st_3a_220
ref	0	=[	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	skip	#coq-Imp-_3a_com_3a_com_scope_3a__27_skip_27_
ref	0	]=>	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	st	#coq-Imp-st_3a_220
def	0	E_Asgn	coq-Imp-E_Asgn
def	0	st	coq-Imp-st_3a_221
def	0	a	coq-Imp-a_3a_222
def	0	n	coq-Imp-n_3a_223
def	0	x	coq-Imp-x_3a_224
ref	0	aeval	#coq-Imp-aeval
ref	0	st	#coq-Imp-st_3a_221
ref	0	a	#coq-Imp-a_3a_222
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Imp-n_3a_223
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-Imp-st_3a_221
ref	0	=[	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	x	#coq-Imp-x_3a_224
ref	0	:=	#coq-Imp-91e9aa710642047a93142bdf557f1a1b
ref	0	a	#coq-Imp-a_3a_222
ref	0	]=>	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	(	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	x	#coq-Imp-x_3a_224
ref	0	!->	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	n	#coq-Imp-n_3a_223
ref	0	;	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	st	#coq-Imp-st_3a_221
ref	0	)	#coq-Imp-6037d1f4787d63984beccd5510872ee9
def	0	E_Seq	coq-Imp-E_Seq
def	0	c₁	coq-Imp-c1_3a_225
def	0	c₂	coq-Imp-c2_3a_226
def	0	st	coq-Imp-st_3a_227
def	0	st'	coq-Imp-st_27__3a_228
def	0	st''	coq-Imp-st_27__27__3a_229
ref	0	st	#coq-Imp-st_3a_227
ref	0	=[	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	c₁	#coq-Imp-c1_3a_225
ref	0	]=>	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	st'	#coq-Imp-st_27__3a_228
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st'	#coq-Imp-st_27__3a_228
ref	0	=[	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	c₂	#coq-Imp-c2_3a_226
ref	0	]=>	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	st''	#coq-Imp-st_27__27__3a_229
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-Imp-st_3a_227
ref	0	=[	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	c₁	#coq-Imp-c1_3a_225
ref	0	;	#coq-Imp-313afe74ec81f2da17d8e7bca3b042e7
ref	0	c₂	#coq-Imp-c2_3a_226
ref	0	]=>	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	st''	#coq-Imp-st_27__27__3a_229
def	0	E_IfTrue	coq-Imp-E_IfTrue
def	0	st	coq-Imp-st_3a_230
def	0	st'	coq-Imp-st_27__3a_231
def	0	b	coq-Imp-b_3a_232
def	0	c₁	coq-Imp-c1_3a_233
def	0	c₂	coq-Imp-c2_3a_234
ref	0	beval	#coq-Imp-beval
ref	0	st	#coq-Imp-st_3a_230
ref	0	b	#coq-Imp-b_3a_232
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Imp-_3a__3a__3a__27_true_27_
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-Imp-st_3a_230
ref	0	=[	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	c₁	#coq-Imp-c1_3a_233
ref	0	]=>	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	st'	#coq-Imp-st_27__3a_231
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-Imp-st_3a_230
ref	0	=[	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	if	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	b	#coq-Imp-b_3a_232
ref	0	then	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	c₁	#coq-Imp-c1_3a_233
ref	0	else	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	c₂	#coq-Imp-c2_3a_234
ref	0	end	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	]=>	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	st'	#coq-Imp-st_27__3a_231
def	0	E_IfFalse	coq-Imp-E_IfFalse
def	0	st	coq-Imp-st_3a_235
def	0	st'	coq-Imp-st_27__3a_236
def	0	b	coq-Imp-b_3a_237
def	0	c₁	coq-Imp-c1_3a_238
def	0	c₂	coq-Imp-c2_3a_239
ref	0	beval	#coq-Imp-beval
ref	0	st	#coq-Imp-st_3a_235
ref	0	b	#coq-Imp-b_3a_237
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Imp-_3a__3a__3a__27_false_27_
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-Imp-st_3a_235
ref	0	=[	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	c₂	#coq-Imp-c2_3a_239
ref	0	]=>	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	st'	#coq-Imp-st_27__3a_236
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-Imp-st_3a_235
ref	0	=[	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	if	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	b	#coq-Imp-b_3a_237
ref	0	then	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	c₁	#coq-Imp-c1_3a_238
ref	0	else	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	c₂	#coq-Imp-c2_3a_239
ref	0	end	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	]=>	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	st'	#coq-Imp-st_27__3a_236
def	0	E_WhileFalse	coq-Imp-E_WhileFalse
def	0	b	coq-Imp-b_3a_240
def	0	st	coq-Imp-st_3a_241
def	0	c	coq-Imp-c_3a_242
ref	0	beval	#coq-Imp-beval
ref	0	st	#coq-Imp-st_3a_241
ref	0	b	#coq-Imp-b_3a_240
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Imp-_3a__3a__3a__27_false_27_
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-Imp-st_3a_241
ref	0	=[	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	while	#coq-Imp-_3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	b	#coq-Imp-b_3a_240
ref	0	do	#coq-Imp-_3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	c	#coq-Imp-c_3a_242
ref	0	end	#coq-Imp-_3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	]=>	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	st	#coq-Imp-st_3a_241
def	0	E_WhileTrue	coq-Imp-E_WhileTrue
def	0	st	coq-Imp-st_3a_243
def	0	st'	coq-Imp-st_27__3a_244
def	0	st''	coq-Imp-st_27__27__3a_245
def	0	b	coq-Imp-b_3a_246
def	0	c	coq-Imp-c_3a_247
ref	0	beval	#coq-Imp-beval
ref	0	st	#coq-Imp-st_3a_243
ref	0	b	#coq-Imp-b_3a_246
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Imp-_3a__3a__3a__27_true_27_
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-Imp-st_3a_243
ref	0	=[	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	c	#coq-Imp-c_3a_247
ref	0	]=>	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	st'	#coq-Imp-st_27__3a_244
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st'	#coq-Imp-st_27__3a_244
ref	0	=[	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	while	#coq-Imp-_3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	b	#coq-Imp-b_3a_246
ref	0	do	#coq-Imp-_3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	c	#coq-Imp-c_3a_247
ref	0	end	#coq-Imp-_3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	]=>	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	st''	#coq-Imp-st_27__27__3a_245
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-Imp-st_3a_243
ref	0	=[	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	while	#coq-Imp-_3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	b	#coq-Imp-b_3a_246
ref	0	do	#coq-Imp-_3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	c	#coq-Imp-c_3a_247
ref	0	end	#coq-Imp-_3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	]=>	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	st''	#coq-Imp-st_27__27__3a_245
def	0	"	coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	ceval	@Imp
"#

/-- Links of the Coq block `(links := 53)`. -/
def b53 : String := r#"
def	0	ceval_example1	coq-Imp-ceval_example1
ref	0	empty_st	#coq-Imp-empty_st
ref	0	=[	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	X	#coq-Imp-X
ref	0	:=	#coq-Imp-91e9aa710642047a93142bdf557f1a1b
ref	0	;	#coq-Imp-313afe74ec81f2da17d8e7bca3b042e7
ref	0	if	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	(	#coq-Imp-580550f3f61a5037a1d7c9e0a8b2f874
ref	0	X	#coq-Imp-X
ref	0	≤	#coq-Imp-d43f15edd52d29ae8e0f90730a25ed5c
ref	0	)	#coq-Imp-580550f3f61a5037a1d7c9e0a8b2f874
ref	0	then	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	Y	#coq-Imp-Y
ref	0	:=	#coq-Imp-91e9aa710642047a93142bdf557f1a1b
ref	0	else	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	Z	#coq-Imp-Z
ref	0	:=	#coq-Imp-91e9aa710642047a93142bdf557f1a1b
ref	0	end	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	]=>	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	(	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	Z	#coq-Imp-Z
ref	0	!->	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	;	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	X	#coq-Imp-X
ref	0	!->	#coq-Imp-c78e6ed7f05f8146dc2bcb368255bece
ref	0	)	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	E_Seq	#coq-Imp-E_Seq
ref	0	X	#coq-Imp-X
ref	0	!->	#coq-Imp-c78e6ed7f05f8146dc2bcb368255bece
ref	0	E_Asgn	#coq-Imp-E_Asgn
ref	0	E_IfFalse	#coq-Imp-E_IfFalse
ref	0	E_Asgn	#coq-Imp-E_Asgn
"#

/-- Links of the Coq block `(links := 54)`. -/
def b54 : String := r#"
def	0	ceval_example2	coq-Imp-ceval_example2
ref	0	empty_st	#coq-Imp-empty_st
ref	0	=[	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	X	#coq-Imp-X
ref	0	:=	#coq-Imp-91e9aa710642047a93142bdf557f1a1b
ref	0	;	#coq-Imp-313afe74ec81f2da17d8e7bca3b042e7
ref	0	Y	#coq-Imp-Y
ref	0	:=	#coq-Imp-91e9aa710642047a93142bdf557f1a1b
ref	0	;	#coq-Imp-313afe74ec81f2da17d8e7bca3b042e7
ref	0	Z	#coq-Imp-Z
ref	0	:=	#coq-Imp-91e9aa710642047a93142bdf557f1a1b
ref	0	]=>	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	(	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	Z	#coq-Imp-Z
ref	0	!->	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	;	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	Y	#coq-Imp-Y
ref	0	!->	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	;	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	X	#coq-Imp-X
ref	0	!->	#coq-Imp-c78e6ed7f05f8146dc2bcb368255bece
ref	0	)	#coq-Imp-6037d1f4787d63984beccd5510872ee9
"#

/-- Links of the Coq block `(links := 55)`. -/
def b55 : String := r#"
ref	0	ceval_example2	#coq-Imp-ceval_example2
"#

/-- Links of the Coq block `(links := 56)`. -/
def b56 : String := r#"
def	0	pup_to_n	coq-Imp-pup_to_n
ref	0	com	#coq-Imp-com
def	0	pup_to_2_ceval	coq-Imp-pup_to_2_ceval
ref	0	(	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	X	#coq-Imp-X
ref	0	!->	#coq-Imp-c78e6ed7f05f8146dc2bcb368255bece
ref	0	)	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	=[	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	pup_to_n	#coq-Imp-pup_to_n
ref	0	]=>	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	(	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	X	#coq-Imp-X
ref	0	!->	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	;	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	Y	#coq-Imp-Y
ref	0	!->	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	;	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	X	#coq-Imp-X
ref	0	!->	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	;	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	Y	#coq-Imp-Y
ref	0	!->	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	;	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	Y	#coq-Imp-Y
ref	0	!->	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	;	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	X	#coq-Imp-X
ref	0	!->	#coq-Imp-c78e6ed7f05f8146dc2bcb368255bece
ref	0	)	#coq-Imp-6037d1f4787d63984beccd5510872ee9
"#

/-- Links of the Coq block `(links := 57)`. -/
def b57 : String := r#"
def	0	ceval_deterministic	coq-Imp-ceval_deterministic
def	0	c	coq-Imp-c_3a_248
def	0	st	coq-Imp-st_3a_249
def	0	st₁	coq-Imp-st1_3a_250
def	0	st₂	coq-Imp-st2_3a_251
ref	0	st	#coq-Imp-st_3a_249
ref	0	=[	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	c	#coq-Imp-c_3a_248
ref	0	]=>	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	st₁	#coq-Imp-st1_3a_250
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-Imp-st_3a_249
ref	0	=[	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	c	#coq-Imp-c_3a_248
ref	0	]=>	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	st₂	#coq-Imp-st2_3a_251
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st₁	#coq-Imp-st1_3a_250
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	st₂	#coq-Imp-st2_3a_251
"#

/-- Links of the Coq block `(links := 58)`. -/
def b58 : String := r#"
def	0	plus2_spec	coq-Imp-plus2_spec
def	0	st	coq-Imp-st_3a_252
def	0	n	coq-Imp-n_3a_253
def	0	st'	coq-Imp-st_27__3a_254
ref	0	st	#coq-Imp-st_3a_252
ref	0	X	#coq-Imp-X
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Imp-n_3a_253
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-Imp-st_3a_252
ref	0	=[	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	plus2	#coq-Imp-plus2
ref	0	]=>	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	st'	#coq-Imp-st_27__3a_254
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st'	#coq-Imp-st_27__3a_254
ref	0	X	#coq-Imp-X
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Imp-n_3a_253
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
"#

/-- Links of the Coq block `(links := 59)`. -/
def b59 : String := r#"
ref	0	t_update_eq	#coq-Maps-t_update_eq
"#

/-- Links of the Coq block `(links := 60)`. -/
def b60 : String := r#"
def	0	manual_grade_for_XtimesYinZ_spec	coq-Imp-manual_grade_for_XtimesYinZ_spec
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
"#

/-- Links of the Coq block `(links := 61)`. -/
def b61 : String := r#"
def	0	loop_never_stops	coq-Imp-loop_never_stops
def	0	st	coq-Imp-st_3a_255
def	0	st'	coq-Imp-st_27__3a_256
ref	0	~(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	st	#coq-Imp-st_3a_255
ref	0	=[	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	loop	#coq-Imp-loop
ref	0	]=>	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	st'	#coq-Imp-st_27__3a_256
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	loop	#coq-Imp-loop
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	while	#coq-Imp-_3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	true	#coq-Imp-_3a_com_3a__3a__27_true_27_
ref	0	do	#coq-Imp-_3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	skip	#coq-Imp-_3a_com_3a_com_scope_3a__27_skip_27_
ref	0	end	#coq-Imp-_3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
"#

/-- Links of the Coq block `(links := 62)`. -/
def b62 : String := r#"
def	0	no_whiles	coq-Imp-no_whiles
def	0	c	coq-Imp-c_3a_257
ref	0	com	#coq-Imp-com
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
ref	0	c	#coq-Imp-c_3a_257
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	skip	#coq-Imp-_3a_com_3a_com_scope_3a__27_skip_27_
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	true	#coq-Imp-_3a__3a__3a__27_true_27_
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	:=	#coq-Imp-91e9aa710642047a93142bdf557f1a1b
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	true	#coq-Imp-_3a__3a__3a__27_true_27_
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	;	#coq-Imp-313afe74ec81f2da17d8e7bca3b042e7
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	andb	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#andb
ref	0	no_whiles	@Imp
ref	0	no_whiles	@Imp
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	if	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	then	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	else	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	end	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	andb	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#andb
ref	0	no_whiles	@Imp
ref	0	no_whiles	@Imp
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	while	#coq-Imp-_3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	do	#coq-Imp-_3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	end	#coq-Imp-_3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	false	#coq-Imp-_3a__3a__3a__27_false_27_
"#

/-- Links of the Coq block `(links := 63)`. -/
def b63 : String := r#"
def	0	no_whilesR	coq-Imp-no_whilesR
ref	0	com	#coq-Imp-com
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	no_whiles_eqv	coq-Imp-no_whiles_eqv
def	0	c	coq-Imp-c_3a_262
ref	0	no_whiles	#coq-Imp-no_whiles
ref	0	c	#coq-Imp-c_3a_262
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Imp-_3a__3a__3a__27_true_27_
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	no_whilesR	#coq-Imp-no_whilesR
ref	0	c	#coq-Imp-c_3a_262
"#

/-- Links of the Coq block `(links := 64)`. -/
def b64 : String := r#"
def	0	manual_grade_for_no_whiles_terminating	coq-Imp-manual_grade_for_no_whiles_terminating
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
"#

/-- Links of the Coq block `(links := 65)`. -/
def b65 : String := r#"
def	0	sinstr	coq-Imp-sinstr
def	0	SPush	coq-Imp-SPush
def	0	n	coq-Imp-n_3a_265
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	SLoad	coq-Imp-SLoad
def	0	x	coq-Imp-x_3a_266
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
def	0	SPlus	coq-Imp-SPlus
def	0	SMinus	coq-Imp-SMinus
def	0	SMult	coq-Imp-SMult
"#

/-- Links of the Coq block `(links := 66)`. -/
def b66 : String := r#"
def	0	s_execute	coq-Imp-s_execute
def	0	st	coq-Imp-st_3a_267
ref	0	state	#coq-Imp-state
def	0	stack	coq-Imp-stack_3a_268
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	prog	coq-Imp-prog_3a_269
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	sinstr	#coq-Imp-sinstr
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	s_execute	#coq-Imp-s_execute
def	0	s_execute1	coq-Imp-s_execute1
ref	0	s_execute	#coq-Imp-s_execute
ref	0	empty_st	#coq-Imp-empty_st
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	SPush	#coq-Imp-SPush
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	SPush	#coq-Imp-SPush
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	SPush	#coq-Imp-SPush
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	SMinus	#coq-Imp-SMinus
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
def	0	s_execute2	coq-Imp-s_execute2
ref	0	s_execute	#coq-Imp-s_execute
ref	0	X	#coq-Imp-X
ref	0	!->	#coq-Imp-c78e6ed7f05f8146dc2bcb368255bece
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	SPush	#coq-Imp-SPush
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	SLoad	#coq-Imp-SLoad
ref	0	X	#coq-Imp-X
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	SMult	#coq-Imp-SMult
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	SPlus	#coq-Imp-SPlus
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
"#

/-- Links of the Coq block `(links := 67)`. -/
def b67 : String := r#"
def	0	s_compile	coq-Imp-s_compile
def	0	e	coq-Imp-e_3a_271
ref	0	aexp	#coq-Imp-aexp
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	sinstr	#coq-Imp-sinstr
"#

/-- Links of the Coq block `(links := 68)`. -/
def b68 : String := r#"
def	0	s_compile1	coq-Imp-s_compile1
ref	0	s_compile	#coq-Imp-s_compile
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	X	#coq-Imp-X
ref	0	-	#coq-Imp-_3a_com_3a__3a_x__27_-_27__x
ref	0	(	#coq-Imp-580550f3f61a5037a1d7c9e0a8b2f874
ref	0	×	#coq-Imp-a73c7b35e67094dc8ae672f3a93da066
ref	0	Y	#coq-Imp-Y
ref	0	)	#coq-Imp-580550f3f61a5037a1d7c9e0a8b2f874
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	SLoad	#coq-Imp-SLoad
ref	0	X	#coq-Imp-X
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	SPush	#coq-Imp-SPush
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	SLoad	#coq-Imp-SLoad
ref	0	Y	#coq-Imp-Y
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	SMult	#coq-Imp-SMult
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	SMinus	#coq-Imp-SMinus
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
"#

/-- Links of the Coq block `(links := 69)`. -/
def b69 : String := r#"
def	0	execute_app	coq-Imp-execute_app
def	0	st	coq-Imp-st_3a_273
def	0	p₁	coq-Imp-p1_3a_274
def	0	p₂	coq-Imp-p2_3a_275
def	0	stack	coq-Imp-stack_3a_276
ref	0	s_execute	#coq-Imp-s_execute
ref	0	st	#coq-Imp-st_3a_273
ref	0	stack	#coq-Imp-stack_3a_276
ref	0	p₁	#coq-Imp-p1_3a_274
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	p₂	#coq-Imp-p2_3a_275
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	s_execute	#coq-Imp-s_execute
ref	0	st	#coq-Imp-st_3a_273
ref	0	s_execute	#coq-Imp-s_execute
ref	0	st	#coq-Imp-st_3a_273
ref	0	stack	#coq-Imp-stack_3a_276
ref	0	p₁	#coq-Imp-p1_3a_274
ref	0	p₂	#coq-Imp-p2_3a_275
"#

/-- Links of the Coq block `(links := 70)`. -/
def b70 : String := r#"
def	0	s_compile_correct_aux	coq-Imp-s_compile_correct_aux
def	0	st	coq-Imp-st_3a_277
def	0	e	coq-Imp-e_3a_278
def	0	stack	coq-Imp-stack_3a_279
ref	0	s_execute	#coq-Imp-s_execute
ref	0	st	#coq-Imp-st_3a_277
ref	0	stack	#coq-Imp-stack_3a_279
ref	0	s_compile	#coq-Imp-s_compile
ref	0	e	#coq-Imp-e_3a_278
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	aeval	#coq-Imp-aeval
ref	0	st	#coq-Imp-st_3a_277
ref	0	e	#coq-Imp-e_3a_278
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	stack	#coq-Imp-stack_3a_279
"#

/-- Links of the Coq block `(links := 71)`. -/
def b71 : String := r#"
def	0	s_compile_correct	coq-Imp-s_compile_correct
def	0	st	coq-Imp-st_3a_280
ref	0	state	#coq-Imp-state
def	0	e	coq-Imp-e_3a_281
ref	0	aexp	#coq-Imp-aexp
ref	0	s_execute	#coq-Imp-s_execute
ref	0	st	#coq-Imp-st_3a_280
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	s_compile	#coq-Imp-s_compile
ref	0	e	#coq-Imp-e_3a_281
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	aeval	#coq-Imp-aeval
ref	0	st	#coq-Imp-st_3a_280
ref	0	e	#coq-Imp-e_3a_281
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
"#

/-- Links of the Coq block `(links := 72)`. -/
def b72 : String := r#"
def	0	BreakImp	coq-Imp-BreakImp
"#

/-- Links of the Coq block `(links := 73)`. -/
def b73 : String := r#"
def	0	com	coq-Imp-BreakImp_2e_com
def	0	CSkip	coq-Imp-BreakImp_2e_CSkip
def	0	CBreak	coq-Imp-BreakImp_2e_CBreak
def	0	CAsgn	coq-Imp-BreakImp_2e_CAsgn
def	0	x	coq-Imp-x_3a_284
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
def	0	a	coq-Imp-a_3a_285
ref	0	aexp	#coq-Imp-aexp
def	0	CSeq	coq-Imp-BreakImp_2e_CSeq
def	0	c₁	coq-Imp-c1_3a_286
def	0	c₂	coq-Imp-c2_3a_287
ref	0	com	@Imp
def	0	CIf	coq-Imp-BreakImp_2e_CIf
def	0	b	coq-Imp-b_3a_288
ref	0	bexp	#coq-Imp-bexp
def	0	c₁	coq-Imp-c1_3a_289
def	0	c₂	coq-Imp-c2_3a_290
ref	0	com	@Imp
def	0	CWhile	coq-Imp-BreakImp_2e_CWhile
def	0	b	coq-Imp-b_3a_291
ref	0	bexp	#coq-Imp-bexp
def	0	c	coq-Imp-c_3a_292
ref	0	com	@Imp
def	0	"	coq-Imp-BreakImp_2e__3a_com_3a_com_scope_3a__27_break_27_
ref	0	CBreak	#coq-Imp-BreakImp_2e_CBreak
def	0	"	coq-Imp-BreakImp_2e__3a_com_3a_com_scope_3a__27_skip_27_
ref	0	CSkip	#coq-Imp-BreakImp_2e_CSkip
def	0	"	coq-Imp-6bf84ee0220c3a3f4df8e9da0b95f172
ref	0	CAsgn	#coq-Imp-BreakImp_2e_CAsgn
def	2	"	coq-Imp-9693f1fd6e0ff7b00e2ee85219ea9702
ref	0	CSeq	#coq-Imp-BreakImp_2e_CSeq
def	2	"	coq-Imp-BreakImp_2e__3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	CIf	#coq-Imp-BreakImp_2e_CIf
def	2	"	coq-Imp-BreakImp_2e__3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	CWhile	#coq-Imp-BreakImp_2e_CWhile
"#

/-- Links of the Coq block `(links := 74)`. -/
def b74 : String := r#"
def	0	result	coq-Imp-BreakImp_2e_result
def	0	SContinue	coq-Imp-BreakImp_2e_SContinue
def	0	SBreak	coq-Imp-BreakImp_2e_SBreak
"#

/-- Links of the Coq block `(links := 75)`. -/
def b75 : String := r#"
def	0	ceval	coq-Imp-BreakImp_2e_ceval
ref	0	com	#coq-Imp-BreakImp_2e_com
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	state	#coq-Imp-state
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	result	#coq-Imp-BreakImp_2e_result
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	state	#coq-Imp-state
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	E_Skip	coq-Imp-BreakImp_2e_E_Skip
def	0	st	coq-Imp-st_3a_297
ref	0	st	#coq-Imp-st_3a_297
ref	0	=[	#coq-Imp-2b326eb0d5dcd2404a8e7abc4d2a6400
ref	0	CSkip	#coq-Imp-BreakImp_2e_CSkip
ref	0	]=>	#coq-Imp-2b326eb0d5dcd2404a8e7abc4d2a6400
ref	0	st	#coq-Imp-st_3a_297
ref	0	/	#coq-Imp-2b326eb0d5dcd2404a8e7abc4d2a6400
ref	0	SContinue	#coq-Imp-BreakImp_2e_SContinue
def	0	"	coq-Imp-2b326eb0d5dcd2404a8e7abc4d2a6400
ref	0	ceval	@Imp
"#

/-- Links of the Coq block `(links := 76)`. -/
def b76 : String := r#"
def	0	break_ignore	coq-Imp-BreakImp_2e_break_ignore
def	0	c	coq-Imp-c_3a_298
def	0	st	coq-Imp-st_3a_299
def	0	st'	coq-Imp-st_27__3a_300
def	0	s	coq-Imp-s_3a_301
ref	0	st	#coq-Imp-st_3a_299
ref	0	=[	#coq-Imp-2b326eb0d5dcd2404a8e7abc4d2a6400
ref	0	break	#coq-Imp-BreakImp_2e__3a_com_3a_com_scope_3a__27_break_27_
ref	0	;	#coq-Imp-9693f1fd6e0ff7b00e2ee85219ea9702
ref	0	c	#coq-Imp-c_3a_298
ref	0	]=>	#coq-Imp-2b326eb0d5dcd2404a8e7abc4d2a6400
ref	0	st'	#coq-Imp-st_27__3a_300
ref	0	/	#coq-Imp-2b326eb0d5dcd2404a8e7abc4d2a6400
ref	0	s	#coq-Imp-s_3a_301
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-Imp-st_3a_299
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	st'	#coq-Imp-st_27__3a_300
def	0	while_continue	coq-Imp-BreakImp_2e_while_continue
def	0	b	coq-Imp-b_3a_302
def	0	c	coq-Imp-c_3a_303
def	0	st	coq-Imp-st_3a_304
def	0	st'	coq-Imp-st_27__3a_305
def	0	s	coq-Imp-s_3a_306
ref	0	st	#coq-Imp-st_3a_304
ref	0	=[	#coq-Imp-2b326eb0d5dcd2404a8e7abc4d2a6400
ref	0	while	#coq-Imp-BreakImp_2e__3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	b	#coq-Imp-b_3a_302
ref	0	do	#coq-Imp-BreakImp_2e__3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	c	#coq-Imp-c_3a_303
ref	0	end	#coq-Imp-BreakImp_2e__3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	]=>	#coq-Imp-2b326eb0d5dcd2404a8e7abc4d2a6400
ref	0	st'	#coq-Imp-st_27__3a_305
ref	0	/	#coq-Imp-2b326eb0d5dcd2404a8e7abc4d2a6400
ref	0	s	#coq-Imp-s_3a_306
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	s	#coq-Imp-s_3a_306
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	SContinue	#coq-Imp-BreakImp_2e_SContinue
def	0	while_stops_on_break	coq-Imp-BreakImp_2e_while_stops_on_break
def	0	b	coq-Imp-b_3a_307
def	0	c	coq-Imp-c_3a_308
def	0	st	coq-Imp-st_3a_309
def	0	st'	coq-Imp-st_27__3a_310
ref	0	beval	#coq-Imp-beval
ref	0	st	#coq-Imp-st_3a_309
ref	0	b	#coq-Imp-b_3a_307
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Imp-_3a__3a__3a__27_true_27_
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-Imp-st_3a_309
ref	0	=[	#coq-Imp-2b326eb0d5dcd2404a8e7abc4d2a6400
ref	0	c	#coq-Imp-c_3a_308
ref	0	]=>	#coq-Imp-2b326eb0d5dcd2404a8e7abc4d2a6400
ref	0	st'	#coq-Imp-st_27__3a_310
ref	0	/	#coq-Imp-2b326eb0d5dcd2404a8e7abc4d2a6400
ref	0	SBreak	#coq-Imp-BreakImp_2e_SBreak
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-Imp-st_3a_309
ref	0	=[	#coq-Imp-2b326eb0d5dcd2404a8e7abc4d2a6400
ref	0	while	#coq-Imp-BreakImp_2e__3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	b	#coq-Imp-b_3a_307
ref	0	do	#coq-Imp-BreakImp_2e__3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	c	#coq-Imp-c_3a_308
ref	0	end	#coq-Imp-BreakImp_2e__3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	]=>	#coq-Imp-2b326eb0d5dcd2404a8e7abc4d2a6400
ref	0	st'	#coq-Imp-st_27__3a_310
ref	0	/	#coq-Imp-2b326eb0d5dcd2404a8e7abc4d2a6400
ref	0	SContinue	#coq-Imp-BreakImp_2e_SContinue
def	0	seq_continue	coq-Imp-BreakImp_2e_seq_continue
def	0	c₁	coq-Imp-c1_3a_311
def	0	c₂	coq-Imp-c2_3a_312
def	0	st	coq-Imp-st_3a_313
def	0	st'	coq-Imp-st_27__3a_314
def	0	st''	coq-Imp-st_27__27__3a_315
ref	0	st	#coq-Imp-st_3a_313
ref	0	=[	#coq-Imp-2b326eb0d5dcd2404a8e7abc4d2a6400
ref	0	c₁	#coq-Imp-c1_3a_311
ref	0	]=>	#coq-Imp-2b326eb0d5dcd2404a8e7abc4d2a6400
ref	0	st'	#coq-Imp-st_27__3a_314
ref	0	/	#coq-Imp-2b326eb0d5dcd2404a8e7abc4d2a6400
ref	0	SContinue	#coq-Imp-BreakImp_2e_SContinue
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st'	#coq-Imp-st_27__3a_314
ref	0	=[	#coq-Imp-2b326eb0d5dcd2404a8e7abc4d2a6400
ref	0	c₂	#coq-Imp-c2_3a_312
ref	0	]=>	#coq-Imp-2b326eb0d5dcd2404a8e7abc4d2a6400
ref	0	st''	#coq-Imp-st_27__27__3a_315
ref	0	/	#coq-Imp-2b326eb0d5dcd2404a8e7abc4d2a6400
ref	0	SContinue	#coq-Imp-BreakImp_2e_SContinue
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-Imp-st_3a_313
ref	0	=[	#coq-Imp-2b326eb0d5dcd2404a8e7abc4d2a6400
ref	0	c₁	#coq-Imp-c1_3a_311
ref	0	;	#coq-Imp-9693f1fd6e0ff7b00e2ee85219ea9702
ref	0	c₂	#coq-Imp-c2_3a_312
ref	0	]=>	#coq-Imp-2b326eb0d5dcd2404a8e7abc4d2a6400
ref	0	st''	#coq-Imp-st_27__27__3a_315
ref	0	/	#coq-Imp-2b326eb0d5dcd2404a8e7abc4d2a6400
ref	0	SContinue	#coq-Imp-BreakImp_2e_SContinue
def	0	seq_stops_on_break	coq-Imp-BreakImp_2e_seq_stops_on_break
def	0	c₁	coq-Imp-c1_3a_316
def	0	c₂	coq-Imp-c2_3a_317
def	0	st	coq-Imp-st_3a_318
def	0	st'	coq-Imp-st_27__3a_319
ref	0	st	#coq-Imp-st_3a_318
ref	0	=[	#coq-Imp-2b326eb0d5dcd2404a8e7abc4d2a6400
ref	0	c₁	#coq-Imp-c1_3a_316
ref	0	]=>	#coq-Imp-2b326eb0d5dcd2404a8e7abc4d2a6400
ref	0	st'	#coq-Imp-st_27__3a_319
ref	0	/	#coq-Imp-2b326eb0d5dcd2404a8e7abc4d2a6400
ref	0	SBreak	#coq-Imp-BreakImp_2e_SBreak
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-Imp-st_3a_318
ref	0	=[	#coq-Imp-2b326eb0d5dcd2404a8e7abc4d2a6400
ref	0	c₁	#coq-Imp-c1_3a_316
ref	0	;	#coq-Imp-9693f1fd6e0ff7b00e2ee85219ea9702
ref	0	c₂	#coq-Imp-c2_3a_317
ref	0	]=>	#coq-Imp-2b326eb0d5dcd2404a8e7abc4d2a6400
ref	0	st'	#coq-Imp-st_27__3a_319
ref	0	/	#coq-Imp-2b326eb0d5dcd2404a8e7abc4d2a6400
ref	0	SBreak	#coq-Imp-BreakImp_2e_SBreak
"#

/-- Links of the Coq block `(links := 77)`. -/
def b77 : String := r#"
def	0	while_break_true	coq-Imp-BreakImp_2e_while_break_true
def	0	b	coq-Imp-b_3a_320
def	0	c	coq-Imp-c_3a_321
def	0	st	coq-Imp-st_3a_322
def	0	st'	coq-Imp-st_27__3a_323
ref	0	st	#coq-Imp-st_3a_322
ref	0	=[	#coq-Imp-2b326eb0d5dcd2404a8e7abc4d2a6400
ref	0	while	#coq-Imp-BreakImp_2e__3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	b	#coq-Imp-b_3a_320
ref	0	do	#coq-Imp-BreakImp_2e__3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	c	#coq-Imp-c_3a_321
ref	0	end	#coq-Imp-BreakImp_2e__3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	]=>	#coq-Imp-2b326eb0d5dcd2404a8e7abc4d2a6400
ref	0	st'	#coq-Imp-st_27__3a_323
ref	0	/	#coq-Imp-2b326eb0d5dcd2404a8e7abc4d2a6400
ref	0	SContinue	#coq-Imp-BreakImp_2e_SContinue
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	beval	#coq-Imp-beval
ref	0	st'	#coq-Imp-st_27__3a_323
ref	0	b	#coq-Imp-b_3a_320
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Imp-_3a__3a__3a__27_true_27_
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	st''	coq-Imp-st_27__27__3a_324
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	st''	#coq-Imp-st_27__27__3a_324
ref	0	=[	#coq-Imp-2b326eb0d5dcd2404a8e7abc4d2a6400
ref	0	c	#coq-Imp-c_3a_321
ref	0	]=>	#coq-Imp-2b326eb0d5dcd2404a8e7abc4d2a6400
ref	0	st'	#coq-Imp-st_27__3a_323
ref	0	/	#coq-Imp-2b326eb0d5dcd2404a8e7abc4d2a6400
ref	0	SBreak	#coq-Imp-BreakImp_2e_SBreak
"#

/-- Links of the Coq block `(links := 78)`. -/
def b78 : String := r#"
def	0	ceval_deterministic	coq-Imp-BreakImp_2e_ceval_deterministic
def	0	c	coq-Imp-c_3a_325
ref	0	com	#coq-Imp-BreakImp_2e_com
def	0	st	coq-Imp-st_3a_326
def	0	st₁	coq-Imp-st1_3a_327
def	0	st₂	coq-Imp-st2_3a_328
def	0	s₁	coq-Imp-s1_3a_329
def	0	s₂	coq-Imp-s2_3a_330
ref	0	st	#coq-Imp-st_3a_326
ref	0	=[	#coq-Imp-2b326eb0d5dcd2404a8e7abc4d2a6400
ref	0	c	#coq-Imp-c_3a_325
ref	0	]=>	#coq-Imp-2b326eb0d5dcd2404a8e7abc4d2a6400
ref	0	st₁	#coq-Imp-st1_3a_327
ref	0	/	#coq-Imp-2b326eb0d5dcd2404a8e7abc4d2a6400
ref	0	s₁	#coq-Imp-s1_3a_329
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-Imp-st_3a_326
ref	0	=[	#coq-Imp-2b326eb0d5dcd2404a8e7abc4d2a6400
ref	0	c	#coq-Imp-c_3a_325
ref	0	]=>	#coq-Imp-2b326eb0d5dcd2404a8e7abc4d2a6400
ref	0	st₂	#coq-Imp-st2_3a_328
ref	0	/	#coq-Imp-2b326eb0d5dcd2404a8e7abc4d2a6400
ref	0	s₂	#coq-Imp-s2_3a_330
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st₁	#coq-Imp-st1_3a_327
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	st₂	#coq-Imp-st2_3a_328
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	s₁	#coq-Imp-s1_3a_329
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	s₂	#coq-Imp-s2_3a_330
"#

/-- Links of the Coq block `(links := 79)`. -/
def b79 : String := r#"
ref	0	BreakImp	#coq-Imp-BreakImp
"#

end LF.Imp.CoqLinks

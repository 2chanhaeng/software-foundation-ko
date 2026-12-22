/-!
The identifier links of the Coq blocks of `PLF.Equiv`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace PLF.Equiv.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	Bool	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Bool.Bool.html#
ref	0	Arith	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.Arith.html#
ref	0	Init.Nat	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Init.Nat.html#
ref	0	PeanoNat	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#
ref	0	Nat	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#Nat
ref	0	EqNat	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.EqNat.html#
ref	0	Lia	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.micromega.Lia.html#
ref	0	List	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#
ref	0	ListNotations	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ListNotations
ref	0	FunctionalExtensionality	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Logic.FunctionalExtensionality.html#
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	aequiv	coq-Equiv-aequiv
def	0	a₁	coq-Equiv-a1_3a_1
def	0	a₂	coq-Equiv-a2_3a_2
def	0	st	coq-Equiv-st_3a_3
ref	0	st	#coq-Equiv-st_3a_3
ref	0	a₁	#coq-Equiv-a1_3a_1
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	st	#coq-Equiv-st_3a_3
ref	0	a₂	#coq-Equiv-a2_3a_2
def	0	bequiv	coq-Equiv-bequiv
def	0	b₁	coq-Equiv-b1_3a_4
def	0	b₂	coq-Equiv-b2_3a_5
def	0	st	coq-Equiv-st_3a_6
ref	0	st	#coq-Equiv-st_3a_6
ref	0	b₁	#coq-Equiv-b1_3a_4
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	st	#coq-Equiv-st_3a_6
ref	0	b₂	#coq-Equiv-b2_3a_5
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	aequiv_example	coq-Equiv-aequiv_example
ref	0	aequiv	#coq-Equiv-aequiv
def	0	bequiv_example	coq-Equiv-bequiv_example
ref	0	bequiv	#coq-Equiv-bequiv
ref	0	aequiv_example	#coq-Equiv-aequiv_example
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	cequiv	coq-Equiv-cequiv
def	0	c₁	coq-Equiv-c1_3a_7
def	0	c₂	coq-Equiv-c2_3a_8
def	0	st	coq-Equiv-st_3a_9
def	0	st'	coq-Equiv-st_27__3a_10
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	st	#coq-Equiv-st_3a_9
ref	0	c₁	#coq-Equiv-c1_3a_7
ref	0	st'	#coq-Equiv-st_27__3a_10
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	st	#coq-Equiv-st_3a_9
ref	0	c₂	#coq-Equiv-c2_3a_8
ref	0	st'	#coq-Equiv-st_27__3a_10
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	skip_left	coq-Equiv-skip_left
def	0	c	coq-Equiv-c_3a_11
ref	0	cequiv	#coq-Equiv-cequiv
ref	0	c	#coq-Equiv-c_3a_11
ref	0	c	#coq-Equiv-c_3a_11
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	skip_right	coq-Equiv-skip_right
def	0	c	coq-Equiv-c_3a_12
ref	0	cequiv	#coq-Equiv-cequiv
ref	0	c	#coq-Equiv-c_3a_12
ref	0	c	#coq-Equiv-c_3a_12
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	if_true_simple	coq-Equiv-if_true_simple
def	0	c₁	coq-Equiv-c1_3a_13
def	0	c₂	coq-Equiv-c2_3a_14
ref	0	cequiv	#coq-Equiv-cequiv
ref	0	c₁	#coq-Equiv-c1_3a_13
ref	0	c₂	#coq-Equiv-c2_3a_14
ref	0	c₁	#coq-Equiv-c1_3a_13
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	if_true	coq-Equiv-if_true
def	0	b	coq-Equiv-b_3a_15
def	0	c₁	coq-Equiv-c1_3a_16
def	0	c₂	coq-Equiv-c2_3a_17
ref	0	bequiv	#coq-Equiv-bequiv
ref	0	b	#coq-Equiv-b_3a_15
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	cequiv	#coq-Equiv-cequiv
ref	0	b	#coq-Equiv-b_3a_15
ref	0	c₁	#coq-Equiv-c1_3a_16
ref	0	c₂	#coq-Equiv-c2_3a_17
ref	0	c₁	#coq-Equiv-c1_3a_16
ref	0	bequiv	#coq-Equiv-bequiv
ref	0	bequiv	#coq-Equiv-bequiv
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	if_false	coq-Equiv-if_false
def	0	b	coq-Equiv-b_3a_18
def	0	c₁	coq-Equiv-c1_3a_19
def	0	c₂	coq-Equiv-c2_3a_20
ref	0	bequiv	#coq-Equiv-bequiv
ref	0	b	#coq-Equiv-b_3a_18
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	cequiv	#coq-Equiv-cequiv
ref	0	b	#coq-Equiv-b_3a_18
ref	0	c₁	#coq-Equiv-c1_3a_19
ref	0	c₂	#coq-Equiv-c2_3a_20
ref	0	c₂	#coq-Equiv-c2_3a_20
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	swap_if_branches	coq-Equiv-swap_if_branches
def	0	b	coq-Equiv-b_3a_21
def	0	c₁	coq-Equiv-c1_3a_22
def	0	c₂	coq-Equiv-c2_3a_23
ref	0	cequiv	#coq-Equiv-cequiv
ref	0	b	#coq-Equiv-b_3a_21
ref	0	c₁	#coq-Equiv-c1_3a_22
ref	0	c₂	#coq-Equiv-c2_3a_23
ref	0	b	#coq-Equiv-b_3a_21
ref	0	c₂	#coq-Equiv-c2_3a_23
ref	0	c₁	#coq-Equiv-c1_3a_22
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
def	0	while_false	coq-Equiv-while_false
def	0	b	coq-Equiv-b_3a_24
def	0	c	coq-Equiv-c_3a_25
ref	0	bequiv	#coq-Equiv-bequiv
ref	0	b	#coq-Equiv-b_3a_24
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	cequiv	#coq-Equiv-cequiv
ref	0	b	#coq-Equiv-b_3a_24
ref	0	c	#coq-Equiv-c_3a_25
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	while_true_nonterm	coq-Equiv-while_true_nonterm
def	0	b	coq-Equiv-b_3a_26
def	0	c	coq-Equiv-c_3a_27
def	0	st	coq-Equiv-st_3a_28
def	0	st'	coq-Equiv-st_27__3a_29
ref	0	bequiv	#coq-Equiv-bequiv
ref	0	b	#coq-Equiv-b_3a_26
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	~(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	st	#coq-Equiv-st_3a_28
ref	0	b	#coq-Equiv-b_3a_26
ref	0	c	#coq-Equiv-c_3a_27
ref	0	st'	#coq-Equiv-st_27__3a_29
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	bequiv	#coq-Equiv-bequiv
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	while_true	coq-Equiv-while_true
def	0	b	coq-Equiv-b_3a_30
def	0	c	coq-Equiv-c_3a_31
ref	0	bequiv	#coq-Equiv-bequiv
ref	0	b	#coq-Equiv-b_3a_30
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	cequiv	#coq-Equiv-cequiv
ref	0	b	#coq-Equiv-b_3a_30
ref	0	c	#coq-Equiv-c_3a_31
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
def	0	loop_unrolling	coq-Equiv-loop_unrolling
def	0	b	coq-Equiv-b_3a_32
def	0	c	coq-Equiv-c_3a_33
ref	0	cequiv	#coq-Equiv-cequiv
ref	0	b	#coq-Equiv-b_3a_32
ref	0	c	#coq-Equiv-c_3a_33
ref	0	b	#coq-Equiv-b_3a_32
ref	0	c	#coq-Equiv-c_3a_33
ref	0	b	#coq-Equiv-b_3a_32
ref	0	c	#coq-Equiv-c_3a_33
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
def	0	seq_assoc	coq-Equiv-seq_assoc
def	0	c₁	coq-Equiv-c1_3a_34
def	0	c₂	coq-Equiv-c2_3a_35
def	0	c₃	coq-Equiv-c3_3a_36
ref	0	cequiv	#coq-Equiv-cequiv
ref	0	c₁	#coq-Equiv-c1_3a_34
ref	0	c₂	#coq-Equiv-c2_3a_35
ref	0	c₃	#coq-Equiv-c3_3a_36
ref	0	c₁	#coq-Equiv-c1_3a_34
ref	0	c₂	#coq-Equiv-c2_3a_35
ref	0	c₃	#coq-Equiv-c3_3a_36
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
def	0	identity_assignment	coq-Equiv-identity_assignment
def	0	x	coq-Equiv-x_3a_37
ref	0	cequiv	#coq-Equiv-cequiv
ref	0	x	#coq-Equiv-x_3a_37
ref	0	x	#coq-Equiv-x_3a_37
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
def	0	assign_aequiv	coq-Equiv-assign_aequiv
def	0	X	coq-Equiv-X_3a_38
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
def	0	a	coq-Equiv-a_3a_39
ref	0	aequiv	#coq-Equiv-aequiv
ref	0	X	#coq-Equiv-X_3a_38
ref	0	a	#coq-Equiv-a_3a_39
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	cequiv	#coq-Equiv-cequiv
ref	0	X	#coq-Equiv-X_3a_38
ref	0	a	#coq-Equiv-a_3a_39
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
def	0	prog_a	coq-Equiv-prog_a
def	0	prog_b	coq-Equiv-prog_b
def	0	prog_c	coq-Equiv-prog_c
def	0	prog_d	coq-Equiv-prog_d
def	0	prog_e	coq-Equiv-prog_e
def	0	prog_f	coq-Equiv-prog_f
def	0	prog_g	coq-Equiv-prog_g
def	0	prog_h	coq-Equiv-prog_h
def	0	prog_i	coq-Equiv-prog_i
def	0	equiv_classes	coq-Equiv-equiv_classes
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
def	0	manual_grade_for_equiv_classes	coq-Equiv-manual_grade_for_equiv_classes
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
def	0	refl_aequiv	coq-Equiv-refl_aequiv
def	0	a	coq-Equiv-a_3a_40
ref	0	aequiv	#coq-Equiv-aequiv
ref	0	a	#coq-Equiv-a_3a_40
ref	0	a	#coq-Equiv-a_3a_40
def	0	sym_aequiv	coq-Equiv-sym_aequiv
def	0	a₁	coq-Equiv-a1_3a_41
def	0	a₂	coq-Equiv-a2_3a_42
ref	0	aequiv	#coq-Equiv-aequiv
ref	0	a₁	#coq-Equiv-a1_3a_41
ref	0	a₂	#coq-Equiv-a2_3a_42
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	aequiv	#coq-Equiv-aequiv
ref	0	a₂	#coq-Equiv-a2_3a_42
ref	0	a₁	#coq-Equiv-a1_3a_41
def	0	trans_aequiv	coq-Equiv-trans_aequiv
def	0	a₁	coq-Equiv-a1_3a_43
def	0	a₂	coq-Equiv-a2_3a_44
def	0	a₃	coq-Equiv-a3_3a_45
ref	0	aequiv	#coq-Equiv-aequiv
ref	0	a₁	#coq-Equiv-a1_3a_43
ref	0	a₂	#coq-Equiv-a2_3a_44
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	aequiv	#coq-Equiv-aequiv
ref	0	a₂	#coq-Equiv-a2_3a_44
ref	0	a₃	#coq-Equiv-a3_3a_45
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	aequiv	#coq-Equiv-aequiv
ref	0	a₁	#coq-Equiv-a1_3a_43
ref	0	a₃	#coq-Equiv-a3_3a_45
ref	0	aequiv	#coq-Equiv-aequiv
def	0	refl_bequiv	coq-Equiv-refl_bequiv
def	0	b	coq-Equiv-b_3a_46
ref	0	bequiv	#coq-Equiv-bequiv
ref	0	b	#coq-Equiv-b_3a_46
ref	0	b	#coq-Equiv-b_3a_46
ref	0	bequiv	#coq-Equiv-bequiv
def	0	sym_bequiv	coq-Equiv-sym_bequiv
def	0	b₁	coq-Equiv-b1_3a_47
def	0	b₂	coq-Equiv-b2_3a_48
ref	0	bequiv	#coq-Equiv-bequiv
ref	0	b₁	#coq-Equiv-b1_3a_47
ref	0	b₂	#coq-Equiv-b2_3a_48
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	bequiv	#coq-Equiv-bequiv
ref	0	b₂	#coq-Equiv-b2_3a_48
ref	0	b₁	#coq-Equiv-b1_3a_47
ref	0	bequiv	#coq-Equiv-bequiv
def	0	trans_bequiv	coq-Equiv-trans_bequiv
def	0	b₁	coq-Equiv-b1_3a_49
def	0	b₂	coq-Equiv-b2_3a_50
def	0	b₃	coq-Equiv-b3_3a_51
ref	0	bequiv	#coq-Equiv-bequiv
ref	0	b₁	#coq-Equiv-b1_3a_49
ref	0	b₂	#coq-Equiv-b2_3a_50
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	bequiv	#coq-Equiv-bequiv
ref	0	b₂	#coq-Equiv-b2_3a_50
ref	0	b₃	#coq-Equiv-b3_3a_51
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	bequiv	#coq-Equiv-bequiv
ref	0	b₁	#coq-Equiv-b1_3a_49
ref	0	b₃	#coq-Equiv-b3_3a_51
ref	0	bequiv	#coq-Equiv-bequiv
def	0	refl_cequiv	coq-Equiv-refl_cequiv
def	0	c	coq-Equiv-c_3a_52
ref	0	cequiv	#coq-Equiv-cequiv
ref	0	c	#coq-Equiv-c_3a_52
ref	0	c	#coq-Equiv-c_3a_52
ref	0	cequiv	#coq-Equiv-cequiv
def	0	sym_cequiv	coq-Equiv-sym_cequiv
def	0	c₁	coq-Equiv-c1_3a_53
def	0	c₂	coq-Equiv-c2_3a_54
ref	0	cequiv	#coq-Equiv-cequiv
ref	0	c₁	#coq-Equiv-c1_3a_53
ref	0	c₂	#coq-Equiv-c2_3a_54
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	cequiv	#coq-Equiv-cequiv
ref	0	c₂	#coq-Equiv-c2_3a_54
ref	0	c₁	#coq-Equiv-c1_3a_53
ref	0	cequiv	#coq-Equiv-cequiv
def	0	trans_cequiv	coq-Equiv-trans_cequiv
def	0	c₁	coq-Equiv-c1_3a_55
def	0	c₂	coq-Equiv-c2_3a_56
def	0	c₃	coq-Equiv-c3_3a_57
ref	0	cequiv	#coq-Equiv-cequiv
ref	0	c₁	#coq-Equiv-c1_3a_55
ref	0	c₂	#coq-Equiv-c2_3a_56
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	cequiv	#coq-Equiv-cequiv
ref	0	c₂	#coq-Equiv-c2_3a_56
ref	0	c₃	#coq-Equiv-c3_3a_57
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	cequiv	#coq-Equiv-cequiv
ref	0	c₁	#coq-Equiv-c1_3a_55
ref	0	c₃	#coq-Equiv-c3_3a_57
ref	0	cequiv	#coq-Equiv-cequiv
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
def	0	CAsgn_congruence	coq-Equiv-CAsgn_congruence
def	0	x	coq-Equiv-x_3a_58
def	0	a	coq-Equiv-a_3a_59
def	0	a'	coq-Equiv-a_27__3a_60
ref	0	aequiv	#coq-Equiv-aequiv
ref	0	a	#coq-Equiv-a_3a_59
ref	0	a'	#coq-Equiv-a_27__3a_60
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	cequiv	#coq-Equiv-cequiv
ref	0	x	#coq-Equiv-x_3a_58
ref	0	a	#coq-Equiv-a_3a_59
ref	0	x	#coq-Equiv-x_3a_58
ref	0	a'	#coq-Equiv-a_27__3a_60
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
def	0	CWhile_congruence	coq-Equiv-CWhile_congruence
def	0	b	coq-Equiv-b_3a_61
def	0	b'	coq-Equiv-b_27__3a_62
def	0	c	coq-Equiv-c_3a_63
def	0	c'	coq-Equiv-c_27__3a_64
ref	0	bequiv	#coq-Equiv-bequiv
ref	0	b	#coq-Equiv-b_3a_61
ref	0	b'	#coq-Equiv-b_27__3a_62
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	cequiv	#coq-Equiv-cequiv
ref	0	c	#coq-Equiv-c_3a_63
ref	0	c'	#coq-Equiv-c_27__3a_64
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	cequiv	#coq-Equiv-cequiv
ref	0	b	#coq-Equiv-b_3a_61
ref	0	c	#coq-Equiv-c_3a_63
ref	0	b'	#coq-Equiv-b_27__3a_62
ref	0	c'	#coq-Equiv-c_27__3a_64
def	0	b	coq-Equiv-b_3a_65
def	0	b'	coq-Equiv-b_27__3a_66
def	0	c	coq-Equiv-c_3a_67
def	0	c'	coq-Equiv-c_27__3a_68
def	0	st	coq-Equiv-st_3a_69
def	0	st'	coq-Equiv-st_27__3a_70
ref	0	bequiv	#coq-Equiv-bequiv
ref	0	b	#coq-Equiv-b_3a_65
ref	0	b'	#coq-Equiv-b_27__3a_66
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	cequiv	#coq-Equiv-cequiv
ref	0	c	#coq-Equiv-c_3a_67
ref	0	c'	#coq-Equiv-c_27__3a_68
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-Equiv-st_3a_69
ref	0	b	#coq-Equiv-b_3a_65
ref	0	c	#coq-Equiv-c_3a_67
ref	0	st'	#coq-Equiv-st_27__3a_70
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-Equiv-st_3a_69
ref	0	b'	#coq-Equiv-b_27__3a_66
ref	0	c'	#coq-Equiv-c_27__3a_68
ref	0	st'	#coq-Equiv-st_27__3a_70
ref	0	bequiv	#coq-Equiv-bequiv
ref	0	cequiv	#coq-Equiv-cequiv
ref	0	sym_bequiv	#coq-Equiv-sym_bequiv
ref	0	sym_cequiv	#coq-Equiv-sym_cequiv
"#

/-- Links of the Coq block `(links := 22)`. -/
def b22 : String := r#"
def	0	CSeq_congruence	coq-Equiv-CSeq_congruence
def	0	c₁	coq-Equiv-c1_3a_77
def	0	c₁'	coq-Equiv-c1_27__3a_78
def	0	c₂	coq-Equiv-c2_3a_79
def	0	c₂'	coq-Equiv-c2_27__3a_80
ref	0	cequiv	#coq-Equiv-cequiv
ref	0	c₁	#coq-Equiv-c1_3a_77
ref	0	c₁'	#coq-Equiv-c1_27__3a_78
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	cequiv	#coq-Equiv-cequiv
ref	0	c₂	#coq-Equiv-c2_3a_79
ref	0	c₂'	#coq-Equiv-c2_27__3a_80
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	cequiv	#coq-Equiv-cequiv
ref	0	c₁	#coq-Equiv-c1_3a_77
ref	0	c₂	#coq-Equiv-c2_3a_79
ref	0	c₁'	#coq-Equiv-c1_27__3a_78
ref	0	c₂'	#coq-Equiv-c2_27__3a_80
"#

/-- Links of the Coq block `(links := 23)`. -/
def b23 : String := r#"
def	0	CIf_congruence	coq-Equiv-CIf_congruence
def	0	b	coq-Equiv-b_3a_81
def	0	b'	coq-Equiv-b_27__3a_82
def	0	c₁	coq-Equiv-c1_3a_83
def	0	c₁'	coq-Equiv-c1_27__3a_84
def	0	c₂	coq-Equiv-c2_3a_85
def	0	c₂'	coq-Equiv-c2_27__3a_86
ref	0	bequiv	#coq-Equiv-bequiv
ref	0	b	#coq-Equiv-b_3a_81
ref	0	b'	#coq-Equiv-b_27__3a_82
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	cequiv	#coq-Equiv-cequiv
ref	0	c₁	#coq-Equiv-c1_3a_83
ref	0	c₁'	#coq-Equiv-c1_27__3a_84
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	cequiv	#coq-Equiv-cequiv
ref	0	c₂	#coq-Equiv-c2_3a_85
ref	0	c₂'	#coq-Equiv-c2_27__3a_86
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	cequiv	#coq-Equiv-cequiv
ref	0	b	#coq-Equiv-b_3a_81
ref	0	c₁	#coq-Equiv-c1_3a_83
ref	0	c₂	#coq-Equiv-c2_3a_85
ref	0	b'	#coq-Equiv-b_27__3a_82
ref	0	c₁'	#coq-Equiv-c1_27__3a_84
ref	0	c₂'	#coq-Equiv-c2_27__3a_86
"#

/-- Links of the Coq block `(links := 24)`. -/
def b24 : String := r#"
def	0	congruence_example	coq-Equiv-congruence_example
ref	0	cequiv	#coq-Equiv-cequiv
ref	0	CSeq_congruence	#coq-Equiv-CSeq_congruence
ref	0	refl_cequiv	#coq-Equiv-refl_cequiv
ref	0	CIf_congruence	#coq-Equiv-CIf_congruence
ref	0	refl_bequiv	#coq-Equiv-refl_bequiv
ref	0	CAsgn_congruence	#coq-Equiv-CAsgn_congruence
ref	0	aequiv	#coq-Equiv-aequiv
ref	0	sub_diag	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#Nat.sub_diag
ref	0	refl_cequiv	#coq-Equiv-refl_cequiv
"#

/-- Links of the Coq block `(links := 25)`. -/
def b25 : String := r#"
def	0	manual_grade_for_not_congr	coq-Equiv-manual_grade_for_not_congr
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
"#

/-- Links of the Coq block `(links := 26)`. -/
def b26 : String := r#"
def	0	atrans_sound	coq-Equiv-atrans_sound
def	0	atrans	coq-Equiv-atrans_3a_87
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	a	coq-Equiv-a_3a_88
ref	0	aequiv	#coq-Equiv-aequiv
ref	0	a	#coq-Equiv-a_3a_88
ref	0	atrans	#coq-Equiv-atrans_3a_87
ref	0	a	#coq-Equiv-a_3a_88
def	0	btrans_sound	coq-Equiv-btrans_sound
def	0	btrans	coq-Equiv-btrans_3a_89
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	b	coq-Equiv-b_3a_90
ref	0	bequiv	#coq-Equiv-bequiv
ref	0	b	#coq-Equiv-b_3a_90
ref	0	btrans	#coq-Equiv-btrans_3a_89
ref	0	b	#coq-Equiv-b_3a_90
def	0	ctrans_sound	coq-Equiv-ctrans_sound
def	0	ctrans	coq-Equiv-ctrans_3a_91
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	c	coq-Equiv-c_3a_92
ref	0	cequiv	#coq-Equiv-cequiv
ref	0	c	#coq-Equiv-c_3a_92
ref	0	ctrans	#coq-Equiv-ctrans_3a_91
ref	0	c	#coq-Equiv-c_3a_92
"#

/-- Links of the Coq block `(links := 27)`. -/
def b27 : String := r#"
def	0	fold_constants_aexp	coq-Equiv-fold_constants_aexp
def	0	a	coq-Equiv-a_3a_93
ref	0	a	#coq-Equiv-a_3a_93
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	fold_constants_aexp	@Equiv
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	fold_constants_aexp	@Equiv
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	fold_constants_aexp	@Equiv
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	fold_constants_aexp	@Equiv
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	-	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#::nat_scope:x_'-'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	fold_constants_aexp	@Equiv
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	fold_constants_aexp	@Equiv
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
def	0	fold_aexp_ex₁	coq-Equiv-fold_aexp_ex1
ref	0	fold_constants_aexp	#coq-Equiv-fold_constants_aexp
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 28)`. -/
def b28 : String := r#"
def	0	fold_aexp_ex₂	coq-Equiv-fold_aexp_ex2
ref	0	fold_constants_aexp	#coq-Equiv-fold_constants_aexp
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 29)`. -/
def b29 : String := r#"
def	0	fold_constants_bexp	coq-Equiv-fold_constants_bexp
def	0	b	coq-Equiv-b_3a_96
ref	0	b	#coq-Equiv-b_3a_96
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	fold_constants_aexp	#coq-Equiv-fold_constants_aexp
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	fold_constants_aexp	#coq-Equiv-fold_constants_aexp
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	=?	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	fold_constants_aexp	#coq-Equiv-fold_constants_aexp
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	fold_constants_aexp	#coq-Equiv-fold_constants_aexp
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	negb	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#negb
ref	0	=?	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	fold_constants_aexp	#coq-Equiv-fold_constants_aexp
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	fold_constants_aexp	#coq-Equiv-fold_constants_aexp
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	<=?	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	fold_constants_aexp	#coq-Equiv-fold_constants_aexp
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	fold_constants_aexp	#coq-Equiv-fold_constants_aexp
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	<=?	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	fold_constants_bexp	@Equiv
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	fold_constants_bexp	@Equiv
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	fold_constants_bexp	@Equiv
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
def	0	fold_bexp_ex₁	coq-Equiv-fold_bexp_ex1
ref	0	fold_constants_bexp	#coq-Equiv-fold_constants_bexp
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	fold_bexp_ex₂	coq-Equiv-fold_bexp_ex2
ref	0	fold_constants_bexp	#coq-Equiv-fold_constants_bexp
ref	2	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 30)`. -/
def b30 : String := r#"
def	0	fold_constants_com	coq-Equiv-fold_constants_com
def	0	c	coq-Equiv-c_3a_99
ref	0	c	#coq-Equiv-c_3a_99
ref	0	fold_constants_aexp	#coq-Equiv-fold_constants_aexp
ref	0	fold_constants_com	@Equiv
ref	0	fold_constants_com	@Equiv
ref	0	fold_constants_bexp	#coq-Equiv-fold_constants_bexp
ref	0	fold_constants_com	@Equiv
ref	0	fold_constants_com	@Equiv
ref	0	fold_constants_com	@Equiv
ref	0	fold_constants_com	@Equiv
ref	0	fold_constants_bexp	#coq-Equiv-fold_constants_bexp
ref	0	fold_constants_com	@Equiv
def	0	fold_com_ex₁	coq-Equiv-fold_com_ex1
ref	0	fold_constants_com	#coq-Equiv-fold_constants_com
ref	7	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 31)`. -/
def b31 : String := r#"
def	0	fold_constants_aexp_sound	coq-Equiv-fold_constants_aexp_sound
ref	0	atrans_sound	#coq-Equiv-atrans_sound
ref	0	fold_constants_aexp	#coq-Equiv-fold_constants_aexp
ref	0	atrans_sound	#coq-Equiv-atrans_sound
ref	0	aequiv	#coq-Equiv-aequiv
ref	0	fold_constants_aexp	#coq-Equiv-fold_constants_aexp
ref	0	fold_constants_aexp	#coq-Equiv-fold_constants_aexp
"#

/-- Links of the Coq block `(links := 32)`. -/
def b32 : String := r#"
def	0	fold_constants_bexp_sound	coq-Equiv-fold_constants_bexp_sound
ref	0	btrans_sound	#coq-Equiv-btrans_sound
ref	0	fold_constants_bexp	#coq-Equiv-fold_constants_bexp
ref	0	btrans_sound	#coq-Equiv-btrans_sound
ref	0	bequiv	#coq-Equiv-bequiv
ref	0	fold_constants_aexp	#coq-Equiv-fold_constants_aexp
ref	0	fold_constants_aexp	#coq-Equiv-fold_constants_aexp
ref	0	fold_constants_aexp_sound	#coq-Equiv-fold_constants_aexp_sound
ref	0	fold_constants_aexp_sound	#coq-Equiv-fold_constants_aexp_sound
ref	0	=?	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	fold_constants_aexp	#coq-Equiv-fold_constants_aexp
ref	0	fold_constants_aexp	#coq-Equiv-fold_constants_aexp
ref	0	fold_constants_aexp_sound	#coq-Equiv-fold_constants_aexp_sound
ref	0	fold_constants_aexp_sound	#coq-Equiv-fold_constants_aexp_sound
ref	0	=?	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	fold_constants_bexp	#coq-Equiv-fold_constants_bexp
ref	0	fold_constants_bexp	#coq-Equiv-fold_constants_bexp
ref	0	fold_constants_bexp	#coq-Equiv-fold_constants_bexp
"#

/-- Links of the Coq block `(links := 33)`. -/
def b33 : String := r#"
def	0	fold_constants_com_sound	coq-Equiv-fold_constants_com_sound
ref	0	ctrans_sound	#coq-Equiv-ctrans_sound
ref	0	fold_constants_com	#coq-Equiv-fold_constants_com
ref	0	ctrans_sound	#coq-Equiv-ctrans_sound
ref	0	refl_cequiv	#coq-Equiv-refl_cequiv
ref	0	CAsgn_congruence	#coq-Equiv-CAsgn_congruence
ref	0	fold_constants_aexp_sound	#coq-Equiv-fold_constants_aexp_sound
ref	0	CSeq_congruence	#coq-Equiv-CSeq_congruence
ref	0	bequiv	#coq-Equiv-bequiv
ref	0	fold_constants_bexp	#coq-Equiv-fold_constants_bexp
ref	0	fold_constants_bexp_sound	#coq-Equiv-fold_constants_bexp_sound
ref	0	fold_constants_bexp	#coq-Equiv-fold_constants_bexp
ref	0	CIf_congruence	#coq-Equiv-CIf_congruence
ref	0	trans_cequiv	#coq-Equiv-trans_cequiv
ref	0	if_true	#coq-Equiv-if_true
ref	0	trans_cequiv	#coq-Equiv-trans_cequiv
ref	0	if_false	#coq-Equiv-if_false
"#

/-- Links of the Coq block `(links := 34)`. -/
def b34 : String := r#"
def	0	optimize_0plus_aexp	coq-Equiv-optimize_0plus_aexp
def	0	a	coq-Equiv-a_3a_102
def	0	optimize_0plus_bexp	coq-Equiv-optimize_0plus_bexp
def	0	b	coq-Equiv-b_3a_104
def	0	optimize_0plus_com	coq-Equiv-optimize_0plus_com
def	0	c	coq-Equiv-c_3a_106
def	0	test_optimize_0plus	coq-Equiv-test_optimize_0plus
ref	0	optimize_0plus_com	#coq-Equiv-optimize_0plus_com
ref	1	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 35)`. -/
def b35 : String := r#"
def	0	optimize_0plus_aexp_sound	coq-Equiv-optimize_0plus_aexp_sound
ref	0	atrans_sound	#coq-Equiv-atrans_sound
ref	0	optimize_0plus_aexp	#coq-Equiv-optimize_0plus_aexp
def	0	optimize_0plus_bexp_sound	coq-Equiv-optimize_0plus_bexp_sound
ref	0	btrans_sound	#coq-Equiv-btrans_sound
ref	0	optimize_0plus_bexp	#coq-Equiv-optimize_0plus_bexp
def	0	optimize_0plus_com_sound	coq-Equiv-optimize_0plus_com_sound
ref	0	ctrans_sound	#coq-Equiv-ctrans_sound
ref	0	optimize_0plus_com	#coq-Equiv-optimize_0plus_com
"#

/-- Links of the Coq block `(links := 36)`. -/
def b36 : String := r#"
def	0	optimizer	coq-Equiv-optimizer
def	0	c	coq-Equiv-c_3a_108
ref	0	optimize_0plus_com	#coq-Equiv-optimize_0plus_com
ref	0	fold_constants_com	#coq-Equiv-fold_constants_com
ref	0	c	#coq-Equiv-c_3a_108
"#

/-- Links of the Coq block `(links := 37)`. -/
def b37 : String := r#"
def	0	optimizer_sound	coq-Equiv-optimizer_sound
ref	0	ctrans_sound	#coq-Equiv-ctrans_sound
ref	0	optimizer	#coq-Equiv-optimizer
"#

/-- Links of the Coq block `(links := 38)`. -/
def b38 : String := r#"
def	0	subst_aexp	coq-Equiv-subst_aexp
def	0	x	coq-Equiv-x_3a_109
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
def	0	u	coq-Equiv-u_3a_110
def	0	a	coq-Equiv-a_3a_111
ref	0	a	#coq-Equiv-a_3a_111
ref	0	String.eqb	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#eqb
ref	0	x	#coq-Equiv-x_3a_109
ref	0	u	#coq-Equiv-u_3a_110
ref	0	subst_aexp	@Equiv
ref	0	x	#coq-Equiv-x_3a_109
ref	0	u	#coq-Equiv-u_3a_110
ref	0	subst_aexp	@Equiv
ref	0	x	#coq-Equiv-x_3a_109
ref	0	u	#coq-Equiv-u_3a_110
ref	0	subst_aexp	@Equiv
ref	0	x	#coq-Equiv-x_3a_109
ref	0	u	#coq-Equiv-u_3a_110
ref	0	subst_aexp	@Equiv
ref	0	x	#coq-Equiv-x_3a_109
ref	0	u	#coq-Equiv-u_3a_110
ref	0	subst_aexp	@Equiv
ref	0	x	#coq-Equiv-x_3a_109
ref	0	u	#coq-Equiv-u_3a_110
ref	0	subst_aexp	@Equiv
ref	0	x	#coq-Equiv-x_3a_109
ref	0	u	#coq-Equiv-u_3a_110
def	0	subst_aexp_ex	coq-Equiv-subst_aexp_ex
ref	0	subst_aexp	#coq-Equiv-subst_aexp
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 39)`. -/
def b39 : String := r#"
def	0	subst_equiv_property	coq-Equiv-subst_equiv_property
def	0	x₁	coq-Equiv-x1_3a_114
def	0	x₂	coq-Equiv-x2_3a_115
def	0	a₁	coq-Equiv-a1_3a_116
def	0	a₂	coq-Equiv-a2_3a_117
ref	0	cequiv	#coq-Equiv-cequiv
ref	0	x₁	#coq-Equiv-x1_3a_114
ref	0	a₁	#coq-Equiv-a1_3a_116
ref	0	x₂	#coq-Equiv-x2_3a_115
ref	0	a₂	#coq-Equiv-a2_3a_117
ref	0	x₁	#coq-Equiv-x1_3a_114
ref	0	a₁	#coq-Equiv-a1_3a_116
ref	0	x₂	#coq-Equiv-x2_3a_115
ref	0	subst_aexp	#coq-Equiv-subst_aexp
ref	0	x₁	#coq-Equiv-x1_3a_114
ref	0	a₁	#coq-Equiv-a1_3a_116
ref	0	a₂	#coq-Equiv-a2_3a_117
"#

/-- Links of the Coq block `(links := 40)`. -/
def b40 : String := r#"
def	0	subst_inequiv	coq-Equiv-subst_inequiv
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	subst_equiv_property	#coq-Equiv-subst_equiv_property
ref	0	subst_equiv_property	#coq-Equiv-subst_equiv_property
ref	0	cequiv	#coq-Equiv-cequiv
ref	5	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 41)`. -/
def b41 : String := r#"
def	0	var_not_used_in_aexp	coq-Equiv-var_not_used_in_aexp
def	0	x	coq-Equiv-x_3a_118
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	VNUNum	coq-Equiv-VNUNum
def	0	n	coq-Equiv-n_3a_121
ref	0	var_not_used_in_aexp	@Equiv
ref	0	x	#coq-Equiv-x_3a_118
ref	0	n	#coq-Equiv-n_3a_121
def	0	VNUId	coq-Equiv-VNUId
def	0	y	coq-Equiv-y_3a_122
ref	0	x	#coq-Equiv-x_3a_118
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	y	#coq-Equiv-y_3a_122
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	var_not_used_in_aexp	@Equiv
ref	0	x	#coq-Equiv-x_3a_118
ref	0	y	#coq-Equiv-y_3a_122
def	0	VNUPlus	coq-Equiv-VNUPlus
def	0	a₁	coq-Equiv-a1_3a_123
def	0	a₂	coq-Equiv-a2_3a_124
ref	0	var_not_used_in_aexp	@Equiv
ref	0	x	#coq-Equiv-x_3a_118
ref	0	a₁	#coq-Equiv-a1_3a_123
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	var_not_used_in_aexp	@Equiv
ref	0	x	#coq-Equiv-x_3a_118
ref	0	a₂	#coq-Equiv-a2_3a_124
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	var_not_used_in_aexp	@Equiv
ref	0	x	#coq-Equiv-x_3a_118
ref	0	a₁	#coq-Equiv-a1_3a_123
ref	0	a₂	#coq-Equiv-a2_3a_124
def	0	VNUMinus	coq-Equiv-VNUMinus
def	0	a₁	coq-Equiv-a1_3a_125
def	0	a₂	coq-Equiv-a2_3a_126
ref	0	var_not_used_in_aexp	@Equiv
ref	0	x	#coq-Equiv-x_3a_118
ref	0	a₁	#coq-Equiv-a1_3a_125
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	var_not_used_in_aexp	@Equiv
ref	0	x	#coq-Equiv-x_3a_118
ref	0	a₂	#coq-Equiv-a2_3a_126
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	var_not_used_in_aexp	@Equiv
ref	0	x	#coq-Equiv-x_3a_118
ref	0	a₁	#coq-Equiv-a1_3a_125
ref	0	a₂	#coq-Equiv-a2_3a_126
def	0	VNUMult	coq-Equiv-VNUMult
def	0	a₁	coq-Equiv-a1_3a_127
def	0	a₂	coq-Equiv-a2_3a_128
ref	0	var_not_used_in_aexp	@Equiv
ref	0	x	#coq-Equiv-x_3a_118
ref	0	a₁	#coq-Equiv-a1_3a_127
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	var_not_used_in_aexp	@Equiv
ref	0	x	#coq-Equiv-x_3a_118
ref	0	a₂	#coq-Equiv-a2_3a_128
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	var_not_used_in_aexp	@Equiv
ref	0	x	#coq-Equiv-x_3a_118
ref	0	a₁	#coq-Equiv-a1_3a_127
ref	0	a₂	#coq-Equiv-a2_3a_128
def	0	aeval_weakening	coq-Equiv-aeval_weakening
def	0	x	coq-Equiv-x_3a_129
def	0	st	coq-Equiv-st_3a_130
def	0	a	coq-Equiv-a_3a_131
def	0	ni	coq-Equiv-ni_3a_132
ref	0	var_not_used_in_aexp	#coq-Equiv-var_not_used_in_aexp
ref	0	x	#coq-Equiv-x_3a_129
ref	0	a	#coq-Equiv-a_3a_131
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x	#coq-Equiv-x_3a_129
ref	0	ni	#coq-Equiv-ni_3a_132
ref	0	st	#coq-Equiv-st_3a_130
ref	0	a	#coq-Equiv-a_3a_131
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	st	#coq-Equiv-st_3a_130
ref	0	a	#coq-Equiv-a_3a_131
"#

/-- Links of the Coq block `(links := 42)`. -/
def b42 : String := r#"
def	0	inequiv_exercise	coq-Equiv-inequiv_exercise
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	cequiv	#coq-Equiv-cequiv
"#

/-- Links of the Coq block `(links := 43)`. -/
def b43 : String := r#"
def	0	Himp	coq-Equiv-Himp
"#

/-- Links of the Coq block `(links := 44)`. -/
def b44 : String := r#"
def	0	com	coq-Equiv-Himp_2e_com
def	0	CSkip	coq-Equiv-Himp_2e_CSkip
ref	0	com	@Equiv
def	0	CAsgn	coq-Equiv-Himp_2e_CAsgn
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	com	@Equiv
def	0	CSeq	coq-Equiv-Himp_2e_CSeq
ref	0	com	@Equiv
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	com	@Equiv
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	com	@Equiv
def	0	CIf	coq-Equiv-Himp_2e_CIf
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	com	@Equiv
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	com	@Equiv
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	com	@Equiv
def	0	CWhile	coq-Equiv-Himp_2e_CWhile
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	com	@Equiv
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	com	@Equiv
def	0	CHavoc	coq-Equiv-Himp_2e_CHavoc
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	com	@Equiv
def	0	"	coq-Equiv-Himp_2e__3a_com_3a__3a__27_havoc_27__x
ref	0	CHavoc	#coq-Equiv-Himp_2e_CHavoc
def	0	"	coq-Equiv-Himp_2e__3a_com_3a_com_scope_3a__27_skip_27_
ref	0	CSkip	#coq-Equiv-Himp_2e_CSkip
def	0	"	coq-Equiv-4a07d95b2b2a9ff4d536702ea7d66cb4
ref	0	CAsgn	#coq-Equiv-Himp_2e_CAsgn
def	2	"	coq-Equiv-abe7356c8e3b4c2243fba32b777666aa
ref	0	CSeq	#coq-Equiv-Himp_2e_CSeq
def	2	"	coq-Equiv-Himp_2e__3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	CIf	#coq-Equiv-Himp_2e_CIf
def	2	"	coq-Equiv-Himp_2e__3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	CWhile	#coq-Equiv-Himp_2e_CWhile
"#

/-- Links of the Coq block `(links := 45)`. -/
def b45 : String := r#"
def	0	ceval	coq-Equiv-Himp_2e_ceval
ref	0	com	#coq-Equiv-Himp_2e_com
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	E_Skip	coq-Equiv-Himp_2e_E_Skip
def	0	st	coq-Equiv-st_3a_137
ref	0	st	#coq-Equiv-st_3a_137
ref	0	=[	#coq-Equiv-e8def6e1c7a66877a96e361d5569b34e
ref	0	skip	#coq-Equiv-Himp_2e__3a_com_3a_com_scope_3a__27_skip_27_
ref	0	]=>	#coq-Equiv-e8def6e1c7a66877a96e361d5569b34e
ref	0	st	#coq-Equiv-st_3a_137
def	0	E_Asgn	coq-Equiv-Himp_2e_E_Asgn
def	0	st	coq-Equiv-st_3a_138
def	0	a	coq-Equiv-a_3a_139
def	0	n	coq-Equiv-n_3a_140
def	0	x	coq-Equiv-x_3a_141
ref	0	st	#coq-Equiv-st_3a_138
ref	0	a	#coq-Equiv-a_3a_139
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Equiv-n_3a_140
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-Equiv-st_3a_138
ref	0	=[	#coq-Equiv-e8def6e1c7a66877a96e361d5569b34e
ref	0	x	#coq-Equiv-x_3a_141
ref	0	:=	#coq-Equiv-4a07d95b2b2a9ff4d536702ea7d66cb4
ref	0	a	#coq-Equiv-a_3a_139
ref	0	]=>	#coq-Equiv-e8def6e1c7a66877a96e361d5569b34e
ref	0	(	#coq-Equiv-e8def6e1c7a66877a96e361d5569b34e
ref	0	x	#coq-Equiv-x_3a_141
ref	0	n	#coq-Equiv-n_3a_140
ref	0	st	#coq-Equiv-st_3a_138
ref	0	)	#coq-Equiv-e8def6e1c7a66877a96e361d5569b34e
def	0	E_Seq	coq-Equiv-Himp_2e_E_Seq
def	0	c₁	coq-Equiv-c1_3a_142
def	0	c₂	coq-Equiv-c2_3a_143
def	0	st	coq-Equiv-st_3a_144
def	0	st'	coq-Equiv-st_27__3a_145
def	0	st''	coq-Equiv-st_27__27__3a_146
ref	0	st	#coq-Equiv-st_3a_144
ref	0	=[	#coq-Equiv-e8def6e1c7a66877a96e361d5569b34e
ref	0	c₁	#coq-Equiv-c1_3a_142
ref	0	]=>	#coq-Equiv-e8def6e1c7a66877a96e361d5569b34e
ref	0	st'	#coq-Equiv-st_27__3a_145
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st'	#coq-Equiv-st_27__3a_145
ref	0	=[	#coq-Equiv-e8def6e1c7a66877a96e361d5569b34e
ref	0	c₂	#coq-Equiv-c2_3a_143
ref	0	]=>	#coq-Equiv-e8def6e1c7a66877a96e361d5569b34e
ref	0	st''	#coq-Equiv-st_27__27__3a_146
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-Equiv-st_3a_144
ref	0	=[	#coq-Equiv-e8def6e1c7a66877a96e361d5569b34e
ref	0	c₁	#coq-Equiv-c1_3a_142
ref	0	;	#coq-Equiv-abe7356c8e3b4c2243fba32b777666aa
ref	0	c₂	#coq-Equiv-c2_3a_143
ref	0	]=>	#coq-Equiv-e8def6e1c7a66877a96e361d5569b34e
ref	0	st''	#coq-Equiv-st_27__27__3a_146
def	0	E_IfTrue	coq-Equiv-Himp_2e_E_IfTrue
def	0	st	coq-Equiv-st_3a_147
def	0	st'	coq-Equiv-st_27__3a_148
def	0	b	coq-Equiv-b_3a_149
def	0	c₁	coq-Equiv-c1_3a_150
def	0	c₂	coq-Equiv-c2_3a_151
ref	0	st	#coq-Equiv-st_3a_147
ref	0	b	#coq-Equiv-b_3a_149
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-Equiv-st_3a_147
ref	0	=[	#coq-Equiv-e8def6e1c7a66877a96e361d5569b34e
ref	0	c₁	#coq-Equiv-c1_3a_150
ref	0	]=>	#coq-Equiv-e8def6e1c7a66877a96e361d5569b34e
ref	0	st'	#coq-Equiv-st_27__3a_148
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-Equiv-st_3a_147
ref	0	=[	#coq-Equiv-e8def6e1c7a66877a96e361d5569b34e
ref	0	if	#coq-Equiv-Himp_2e__3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	b	#coq-Equiv-b_3a_149
ref	0	then	#coq-Equiv-Himp_2e__3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	c₁	#coq-Equiv-c1_3a_150
ref	0	else	#coq-Equiv-Himp_2e__3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	c₂	#coq-Equiv-c2_3a_151
ref	0	end	#coq-Equiv-Himp_2e__3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	]=>	#coq-Equiv-e8def6e1c7a66877a96e361d5569b34e
ref	0	st'	#coq-Equiv-st_27__3a_148
def	0	E_IfFalse	coq-Equiv-Himp_2e_E_IfFalse
def	0	st	coq-Equiv-st_3a_152
def	0	st'	coq-Equiv-st_27__3a_153
def	0	b	coq-Equiv-b_3a_154
def	0	c₁	coq-Equiv-c1_3a_155
def	0	c₂	coq-Equiv-c2_3a_156
ref	0	st	#coq-Equiv-st_3a_152
ref	0	b	#coq-Equiv-b_3a_154
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-Equiv-st_3a_152
ref	0	=[	#coq-Equiv-e8def6e1c7a66877a96e361d5569b34e
ref	0	c₂	#coq-Equiv-c2_3a_156
ref	0	]=>	#coq-Equiv-e8def6e1c7a66877a96e361d5569b34e
ref	0	st'	#coq-Equiv-st_27__3a_153
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-Equiv-st_3a_152
ref	0	=[	#coq-Equiv-e8def6e1c7a66877a96e361d5569b34e
ref	0	if	#coq-Equiv-Himp_2e__3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	b	#coq-Equiv-b_3a_154
ref	0	then	#coq-Equiv-Himp_2e__3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	c₁	#coq-Equiv-c1_3a_155
ref	0	else	#coq-Equiv-Himp_2e__3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	c₂	#coq-Equiv-c2_3a_156
ref	0	end	#coq-Equiv-Himp_2e__3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	]=>	#coq-Equiv-e8def6e1c7a66877a96e361d5569b34e
ref	0	st'	#coq-Equiv-st_27__3a_153
def	0	E_WhileFalse	coq-Equiv-Himp_2e_E_WhileFalse
def	0	b	coq-Equiv-b_3a_157
def	0	st	coq-Equiv-st_3a_158
def	0	c	coq-Equiv-c_3a_159
ref	0	st	#coq-Equiv-st_3a_158
ref	0	b	#coq-Equiv-b_3a_157
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-Equiv-st_3a_158
ref	0	=[	#coq-Equiv-e8def6e1c7a66877a96e361d5569b34e
ref	0	while	#coq-Equiv-Himp_2e__3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	b	#coq-Equiv-b_3a_157
ref	0	do	#coq-Equiv-Himp_2e__3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	c	#coq-Equiv-c_3a_159
ref	0	end	#coq-Equiv-Himp_2e__3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	]=>	#coq-Equiv-e8def6e1c7a66877a96e361d5569b34e
ref	0	st	#coq-Equiv-st_3a_158
def	0	E_WhileTrue	coq-Equiv-Himp_2e_E_WhileTrue
def	0	st	coq-Equiv-st_3a_160
def	0	st'	coq-Equiv-st_27__3a_161
def	0	st''	coq-Equiv-st_27__27__3a_162
def	0	b	coq-Equiv-b_3a_163
def	0	c	coq-Equiv-c_3a_164
ref	0	st	#coq-Equiv-st_3a_160
ref	0	b	#coq-Equiv-b_3a_163
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-Equiv-st_3a_160
ref	0	=[	#coq-Equiv-e8def6e1c7a66877a96e361d5569b34e
ref	0	c	#coq-Equiv-c_3a_164
ref	0	]=>	#coq-Equiv-e8def6e1c7a66877a96e361d5569b34e
ref	0	st'	#coq-Equiv-st_27__3a_161
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st'	#coq-Equiv-st_27__3a_161
ref	0	=[	#coq-Equiv-e8def6e1c7a66877a96e361d5569b34e
ref	0	while	#coq-Equiv-Himp_2e__3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	b	#coq-Equiv-b_3a_163
ref	0	do	#coq-Equiv-Himp_2e__3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	c	#coq-Equiv-c_3a_164
ref	0	end	#coq-Equiv-Himp_2e__3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	]=>	#coq-Equiv-e8def6e1c7a66877a96e361d5569b34e
ref	0	st''	#coq-Equiv-st_27__27__3a_162
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-Equiv-st_3a_160
ref	0	=[	#coq-Equiv-e8def6e1c7a66877a96e361d5569b34e
ref	0	while	#coq-Equiv-Himp_2e__3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	b	#coq-Equiv-b_3a_163
ref	0	do	#coq-Equiv-Himp_2e__3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	c	#coq-Equiv-c_3a_164
ref	0	end	#coq-Equiv-Himp_2e__3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	]=>	#coq-Equiv-e8def6e1c7a66877a96e361d5569b34e
ref	0	st''	#coq-Equiv-st_27__27__3a_162
def	0	"	coq-Equiv-e8def6e1c7a66877a96e361d5569b34e
ref	0	ceval	@Equiv
"#

/-- Links of the Coq block `(links := 46)`. -/
def b46 : String := r#"
def	0	havoc_example1	coq-Equiv-Himp_2e_havoc_example1
ref	0	=[	#coq-Equiv-e8def6e1c7a66877a96e361d5569b34e
ref	0	havoc	#coq-Equiv-Himp_2e__3a_com_3a__3a__27_havoc_27__x
ref	0	]=>	#coq-Equiv-e8def6e1c7a66877a96e361d5569b34e
ref	0	(	#coq-Equiv-e8def6e1c7a66877a96e361d5569b34e
ref	0	)	#coq-Equiv-e8def6e1c7a66877a96e361d5569b34e
def	0	havoc_example2	coq-Equiv-Himp_2e_havoc_example2
ref	0	=[	#coq-Equiv-e8def6e1c7a66877a96e361d5569b34e
ref	0	skip	#coq-Equiv-Himp_2e__3a_com_3a_com_scope_3a__27_skip_27_
ref	0	;	#coq-Equiv-abe7356c8e3b4c2243fba32b777666aa
ref	0	havoc	#coq-Equiv-Himp_2e__3a_com_3a__3a__27_havoc_27__x
ref	0	]=>	#coq-Equiv-e8def6e1c7a66877a96e361d5569b34e
ref	0	(	#coq-Equiv-e8def6e1c7a66877a96e361d5569b34e
ref	0	)	#coq-Equiv-e8def6e1c7a66877a96e361d5569b34e
def	0	manual_grade_for_Check_rule_for_HAVOC	coq-Equiv-Himp_2e_manual_grade_for_Check_rule_for_HAVOC
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
"#

/-- Links of the Coq block `(links := 47)`. -/
def b47 : String := r#"
def	0	cequiv	coq-Equiv-Himp_2e_cequiv
def	0	c₁	coq-Equiv-c1_3a_165
def	0	c₂	coq-Equiv-c2_3a_166
ref	0	com	#coq-Equiv-Himp_2e_com
def	0	st	coq-Equiv-st_3a_167
def	0	st'	coq-Equiv-st_27__3a_168
ref	0	st	#coq-Equiv-st_3a_167
ref	0	=[	#coq-Equiv-e8def6e1c7a66877a96e361d5569b34e
ref	0	c₁	#coq-Equiv-c1_3a_165
ref	0	]=>	#coq-Equiv-e8def6e1c7a66877a96e361d5569b34e
ref	0	st'	#coq-Equiv-st_27__3a_168
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	st	#coq-Equiv-st_3a_167
ref	0	=[	#coq-Equiv-e8def6e1c7a66877a96e361d5569b34e
ref	0	c₂	#coq-Equiv-c2_3a_166
ref	0	]=>	#coq-Equiv-e8def6e1c7a66877a96e361d5569b34e
ref	0	st'	#coq-Equiv-st_27__3a_168
"#

/-- Links of the Coq block `(links := 48)`. -/
def b48 : String := r#"
def	0	pXY	coq-Equiv-Himp_2e_pXY
ref	0	havoc	#coq-Equiv-Himp_2e__3a_com_3a__3a__27_havoc_27__x
ref	0	;	#coq-Equiv-abe7356c8e3b4c2243fba32b777666aa
ref	0	havoc	#coq-Equiv-Himp_2e__3a_com_3a__3a__27_havoc_27__x
def	0	pYX	coq-Equiv-Himp_2e_pYX
ref	0	havoc	#coq-Equiv-Himp_2e__3a_com_3a__3a__27_havoc_27__x
ref	0	;	#coq-Equiv-abe7356c8e3b4c2243fba32b777666aa
ref	0	havoc	#coq-Equiv-Himp_2e__3a_com_3a__3a__27_havoc_27__x
"#

/-- Links of the Coq block `(links := 49)`. -/
def b49 : String := r#"
def	0	pXY_cequiv_pYX	coq-Equiv-Himp_2e_pXY_cequiv_pYX
ref	0	cequiv	#coq-Equiv-Himp_2e_cequiv
ref	0	pXY	#coq-Equiv-Himp_2e_pXY
ref	0	pYX	#coq-Equiv-Himp_2e_pYX
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	cequiv	#coq-Equiv-Himp_2e_cequiv
ref	0	pXY	#coq-Equiv-Himp_2e_pXY
ref	0	pYX	#coq-Equiv-Himp_2e_pYX
"#

/-- Links of the Coq block `(links := 50)`. -/
def b50 : String := r#"
def	0	ptwice	coq-Equiv-Himp_2e_ptwice
ref	0	havoc	#coq-Equiv-Himp_2e__3a_com_3a__3a__27_havoc_27__x
ref	0	;	#coq-Equiv-abe7356c8e3b4c2243fba32b777666aa
ref	0	havoc	#coq-Equiv-Himp_2e__3a_com_3a__3a__27_havoc_27__x
def	0	pcopy	coq-Equiv-Himp_2e_pcopy
ref	0	havoc	#coq-Equiv-Himp_2e__3a_com_3a__3a__27_havoc_27__x
ref	0	;	#coq-Equiv-abe7356c8e3b4c2243fba32b777666aa
ref	0	:=	#coq-Equiv-4a07d95b2b2a9ff4d536702ea7d66cb4
"#

/-- Links of the Coq block `(links := 51)`. -/
def b51 : String := r#"
def	0	ptwice_cequiv_pcopy	coq-Equiv-Himp_2e_ptwice_cequiv_pcopy
ref	0	cequiv	#coq-Equiv-Himp_2e_cequiv
ref	0	ptwice	#coq-Equiv-Himp_2e_ptwice
ref	0	pcopy	#coq-Equiv-Himp_2e_pcopy
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	cequiv	#coq-Equiv-Himp_2e_cequiv
ref	0	ptwice	#coq-Equiv-Himp_2e_ptwice
ref	0	pcopy	#coq-Equiv-Himp_2e_pcopy
"#

/-- Links of the Coq block `(links := 52)`. -/
def b52 : String := r#"
def	0	p₁	coq-Equiv-Himp_2e_p1
ref	0	com	#coq-Equiv-Himp_2e_com
ref	0	while	#coq-Equiv-Himp_2e__3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	do	#coq-Equiv-Himp_2e__3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	havoc	#coq-Equiv-Himp_2e__3a_com_3a__3a__27_havoc_27__x
ref	0	;	#coq-Equiv-abe7356c8e3b4c2243fba32b777666aa
ref	0	:=	#coq-Equiv-4a07d95b2b2a9ff4d536702ea7d66cb4
ref	0	end	#coq-Equiv-Himp_2e__3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
def	0	p₂	coq-Equiv-Himp_2e_p2
ref	0	com	#coq-Equiv-Himp_2e_com
ref	0	while	#coq-Equiv-Himp_2e__3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	do	#coq-Equiv-Himp_2e__3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	skip	#coq-Equiv-Himp_2e__3a_com_3a_com_scope_3a__27_skip_27_
ref	0	end	#coq-Equiv-Himp_2e__3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
"#

/-- Links of the Coq block `(links := 53)`. -/
def b53 : String := r#"
def	0	p1_may_diverge	coq-Equiv-Himp_2e_p1_may_diverge
def	0	st	coq-Equiv-st_3a_169
def	0	st'	coq-Equiv-st_27__3a_170
ref	0	st	#coq-Equiv-st_3a_169
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	st	#coq-Equiv-st_3a_169
ref	0	=[	#coq-Equiv-e8def6e1c7a66877a96e361d5569b34e
ref	0	p₁	#coq-Equiv-Himp_2e_p1
ref	0	]=>	#coq-Equiv-e8def6e1c7a66877a96e361d5569b34e
ref	0	st'	#coq-Equiv-st_27__3a_170
def	0	p2_may_diverge	coq-Equiv-Himp_2e_p2_may_diverge
def	0	st	coq-Equiv-st_3a_171
def	0	st'	coq-Equiv-st_27__3a_172
ref	0	st	#coq-Equiv-st_3a_171
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	st	#coq-Equiv-st_3a_171
ref	0	=[	#coq-Equiv-e8def6e1c7a66877a96e361d5569b34e
ref	0	p₂	#coq-Equiv-Himp_2e_p2
ref	0	]=>	#coq-Equiv-e8def6e1c7a66877a96e361d5569b34e
ref	0	st'	#coq-Equiv-st_27__3a_172
"#

/-- Links of the Coq block `(links := 54)`. -/
def b54 : String := r#"
def	0	p1_p2_equiv	coq-Equiv-Himp_2e_p1_p2_equiv
ref	0	cequiv	#coq-Equiv-Himp_2e_cequiv
ref	0	p₁	#coq-Equiv-Himp_2e_p1
ref	0	p₂	#coq-Equiv-Himp_2e_p2
"#

/-- Links of the Coq block `(links := 55)`. -/
def b55 : String := r#"
def	0	p₃	coq-Equiv-Himp_2e_p3
ref	0	com	#coq-Equiv-Himp_2e_com
ref	1	:=	#coq-Equiv-4a07d95b2b2a9ff4d536702ea7d66cb4
ref	0	;	#coq-Equiv-abe7356c8e3b4c2243fba32b777666aa
ref	0	while	#coq-Equiv-Himp_2e__3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	do	#coq-Equiv-Himp_2e__3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	havoc	#coq-Equiv-Himp_2e__3a_com_3a__3a__27_havoc_27__x
ref	0	;	#coq-Equiv-abe7356c8e3b4c2243fba32b777666aa
ref	0	havoc	#coq-Equiv-Himp_2e__3a_com_3a__3a__27_havoc_27__x
ref	0	end	#coq-Equiv-Himp_2e__3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
def	0	p₄	coq-Equiv-Himp_2e_p4
ref	0	com	#coq-Equiv-Himp_2e_com
ref	1	:=	#coq-Equiv-4a07d95b2b2a9ff4d536702ea7d66cb4
ref	0	;	#coq-Equiv-abe7356c8e3b4c2243fba32b777666aa
ref	0	:=	#coq-Equiv-4a07d95b2b2a9ff4d536702ea7d66cb4
def	0	p3_p4_inequiv	coq-Equiv-Himp_2e_p3_p4_inequiv
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	cequiv	#coq-Equiv-Himp_2e_cequiv
ref	0	p₃	#coq-Equiv-Himp_2e_p3
ref	0	p₄	#coq-Equiv-Himp_2e_p4
"#

/-- Links of the Coq block `(links := 56)`. -/
def b56 : String := r#"
def	0	p₅	coq-Equiv-Himp_2e_p5
ref	0	com	#coq-Equiv-Himp_2e_com
ref	0	while	#coq-Equiv-Himp_2e__3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	do	#coq-Equiv-Himp_2e__3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	havoc	#coq-Equiv-Himp_2e__3a_com_3a__3a__27_havoc_27__x
ref	0	end	#coq-Equiv-Himp_2e__3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
def	0	p₆	coq-Equiv-Himp_2e_p6
ref	0	com	#coq-Equiv-Himp_2e_com
ref	1	:=	#coq-Equiv-4a07d95b2b2a9ff4d536702ea7d66cb4
def	0	p5_p6_equiv	coq-Equiv-Himp_2e_p5_p6_equiv
ref	0	cequiv	#coq-Equiv-Himp_2e_cequiv
ref	0	p₅	#coq-Equiv-Himp_2e_p5
ref	0	p₆	#coq-Equiv-Himp_2e_p6
"#

/-- Links of the Coq block `(links := 57)`. -/
def b57 : String := r#"
ref	0	Himp	#coq-Equiv-Himp
"#

/-- Links of the Coq block `(links := 58)`. -/
def b58 : String := r#"
def	0	swap_noninterfering_assignments	coq-Equiv-swap_noninterfering_assignments
def	0	l₁	coq-Equiv-l1_3a_173
def	0	l₂	coq-Equiv-l2_3a_174
def	0	a₁	coq-Equiv-a1_3a_175
def	0	a₂	coq-Equiv-a2_3a_176
ref	0	l₁	#coq-Equiv-l1_3a_173
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	l₂	#coq-Equiv-l2_3a_174
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	var_not_used_in_aexp	#coq-Equiv-var_not_used_in_aexp
ref	0	l₁	#coq-Equiv-l1_3a_173
ref	0	a₂	#coq-Equiv-a2_3a_176
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	var_not_used_in_aexp	#coq-Equiv-var_not_used_in_aexp
ref	0	l₂	#coq-Equiv-l2_3a_174
ref	0	a₁	#coq-Equiv-a1_3a_175
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	cequiv	#coq-Equiv-cequiv
ref	0	l₁	#coq-Equiv-l1_3a_173
ref	0	a₁	#coq-Equiv-a1_3a_175
ref	0	l₂	#coq-Equiv-l2_3a_174
ref	0	a₂	#coq-Equiv-a2_3a_176
ref	0	l₂	#coq-Equiv-l2_3a_174
ref	0	a₂	#coq-Equiv-a2_3a_176
ref	0	l₁	#coq-Equiv-l1_3a_173
ref	0	a₁	#coq-Equiv-a1_3a_175
"#

/-- Links of the Coq block `(links := 59)`. -/
def b59 : String := r#"
def	0	capprox	coq-Equiv-capprox
def	0	c₁	coq-Equiv-c1_3a_177
def	0	c₂	coq-Equiv-c2_3a_178
def	0	st	coq-Equiv-st_3a_179
def	0	st'	coq-Equiv-st_27__3a_180
ref	0	st	#coq-Equiv-st_3a_179
ref	0	c₁	#coq-Equiv-c1_3a_177
ref	0	st'	#coq-Equiv-st_27__3a_180
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-Equiv-st_3a_179
ref	0	c₂	#coq-Equiv-c2_3a_178
ref	0	st'	#coq-Equiv-st_27__3a_180
"#

/-- Links of the Coq block `(links := 60)`. -/
def b60 : String := r#"
def	0	c₃	coq-Equiv-c3
def	0	c₄	coq-Equiv-c4
def	0	c3_c4_different	coq-Equiv-c3_c4_different
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	capprox	#coq-Equiv-capprox
ref	0	c₃	#coq-Equiv-c3
ref	0	c₄	#coq-Equiv-c4
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	capprox	#coq-Equiv-capprox
ref	0	c₄	#coq-Equiv-c4
ref	0	c₃	#coq-Equiv-c3
"#

/-- Links of the Coq block `(links := 61)`. -/
def b61 : String := r#"
def	0	cmin	coq-Equiv-cmin
def	0	cmin_minimal	coq-Equiv-cmin_minimal
def	0	c	coq-Equiv-c_3a_181
ref	0	capprox	#coq-Equiv-capprox
ref	0	cmin	#coq-Equiv-cmin
ref	0	c	#coq-Equiv-c_3a_181
"#

/-- Links of the Coq block `(links := 62)`. -/
def b62 : String := r#"
def	0	zprop	coq-Equiv-zprop
def	0	c	coq-Equiv-c_3a_182
def	0	zprop_preserving	coq-Equiv-zprop_preserving
def	0	c	coq-Equiv-c_3a_183
def	0	c'	coq-Equiv-c_27__3a_184
ref	0	zprop	#coq-Equiv-zprop
ref	0	c	#coq-Equiv-c_3a_183
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	capprox	#coq-Equiv-capprox
ref	0	c	#coq-Equiv-c_3a_183
ref	0	c'	#coq-Equiv-c_27__3a_184
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	zprop	#coq-Equiv-zprop
ref	0	c'	#coq-Equiv-c_27__3a_184
"#

end PLF.Equiv.CoqLinks

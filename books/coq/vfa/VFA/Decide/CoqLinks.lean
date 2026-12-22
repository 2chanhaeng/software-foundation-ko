/-!
The identifier links of the Coq blocks of `VFA.Decide`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace VFA.Decide.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	Perm	@Perm
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
ref	0	Nat.lt	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#Nat.lt
ref	0	Nat.ltb	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#Nat.ltb
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
ref	0	ltb_reflect	#coq-Perm-ltb_reflect
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	(3<?7	coq-Decide-Unnamed_thm
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	three_less_seven_1	coq-Decide-three_less_seven_1
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	ltb_reflect	#coq-Perm-ltb_reflect
ref	0	<?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#6b7621b45fff0af5e2b2cbb2bc2d4e1d
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	three_less_seven_2	coq-Decide-three_less_seven_2
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	ltb_reflect	#coq-Perm-ltb_reflect
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	ScratchPad	coq-Decide-ScratchPad
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	sumbool	coq-Decide-ScratchPad_2e_sumbool
def	0	A	coq-Decide-A_3a_1
def	0	B	coq-Decide-B_3a_2
def	0	left	coq-Decide-ScratchPad_2e_left
ref	0	A	#coq-Decide-A_3a_1
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	sumbool	@Decide
ref	0	A	#coq-Decide-A_3a_1
ref	0	B	#coq-Decide-B_3a_2
def	0	right	coq-Decide-ScratchPad_2e_right
ref	0	B	#coq-Decide-B_3a_2
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	sumbool	@Decide
ref	0	A	#coq-Decide-A_3a_1
ref	0	B	#coq-Decide-B_3a_2
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	t₁	coq-Decide-ScratchPad_2e_t1
ref	0	sumbool	#coq-Decide-ScratchPad_2e_sumbool
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	>	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'>'_x
def	0	less37	coq-Decide-ScratchPad_2e_less37
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
def	0	greater23	coq-Decide-ScratchPad_2e_greater23
ref	0	>	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'>'_x
def	0	v1a	coq-Decide-ScratchPad_2e_v1a
ref	0	t₁	#coq-Decide-ScratchPad_2e_t1
ref	0	left	#coq-Decide-ScratchPad_2e_left
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	>	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'>'_x
ref	0	less37	#coq-Decide-ScratchPad_2e_less37
def	0	v1b	coq-Decide-ScratchPad_2e_v1b
ref	0	t₁	#coq-Decide-ScratchPad_2e_t1
ref	0	right	#coq-Decide-ScratchPad_2e_right
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	>	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'>'_x
ref	0	greater23	#coq-Decide-ScratchPad_2e_greater23
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	t₂	coq-Decide-ScratchPad_2e_t2
ref	0	sumbool	#coq-Decide-ScratchPad_2e_sumbool
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	>	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'>'_x
def	0	v2a	coq-Decide-ScratchPad_2e_v2a
ref	0	t₂	#coq-Decide-ScratchPad_2e_t2
ref	0	left	#coq-Decide-ScratchPad_2e_left
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	>	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'>'_x
ref	0	less37	#coq-Decide-ScratchPad_2e_less37
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
def	0	"	coq-Decide-ffcec99bdd46b6c78ce85154184e284f
ref	0	sumbool	#coq-Decide-ScratchPad_2e_sumbool
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	t₄	coq-Decide-ScratchPad_2e_t4
def	0	a	coq-Decide-a_3a_5
def	0	b	coq-Decide-b_3a_6
ref	0	{	#coq-Decide-ffcec99bdd46b6c78ce85154184e284f
ref	0	a	#coq-Decide-a_3a_5
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	b	#coq-Decide-b_3a_6
ref	0	}+{	#coq-Decide-ffcec99bdd46b6c78ce85154184e284f
ref	0	~(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	a	#coq-Decide-a_3a_5
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	b	#coq-Decide-b_3a_6
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	}	#coq-Decide-ffcec99bdd46b6c78ce85154184e284f
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	v₃	coq-Decide-ScratchPad_2e_v3
ref	0	{	#coq-Decide-ffcec99bdd46b6c78ce85154184e284f
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	}+{	#coq-Decide-ffcec99bdd46b6c78ce85154184e284f
ref	0	~(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	}	#coq-Decide-ffcec99bdd46b6c78ce85154184e284f
ref	0	left	#coq-Decide-ScratchPad_2e_left
ref	0	less37	#coq-Decide-ScratchPad_2e_less37
def	0	is_3_less_7	coq-Decide-ScratchPad_2e_is_3_less_7
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
ref	0	v₃	#coq-Decide-ScratchPad_2e_v3
ref	0	left	#coq-Decide-ScratchPad_2e_left
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	right	#coq-Decide-ScratchPad_2e_right
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
ref	0	is_3_less_7	#coq-Decide-ScratchPad_2e_is_3_less_7
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
ref	0	ltb_reflect	#coq-Perm-ltb_reflect
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
def	0	lt_dec	coq-Decide-ScratchPad_2e_lt_dec
def	0	a	coq-Decide-a_3a_7
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	b	coq-Decide-b_3a_8
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	{	#coq-Decide-ffcec99bdd46b6c78ce85154184e284f
ref	0	a	#coq-Decide-a_3a_7
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	b	#coq-Decide-b_3a_8
ref	0	}+{	#coq-Decide-ffcec99bdd46b6c78ce85154184e284f
ref	0	~(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	a	#coq-Decide-a_3a_7
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	b	#coq-Decide-b_3a_8
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	}	#coq-Decide-ffcec99bdd46b6c78ce85154184e284f
ref	0	ltb_reflect	#coq-Perm-ltb_reflect
ref	0	a	#coq-Decide-a_3a_7
ref	0	b	#coq-Decide-b_3a_8
ref	0	ReflectT	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#ReflectT
ref	0	left	#coq-Decide-ScratchPad_2e_left
ref	0	a	#coq-Decide-a_3a_7
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	b	#coq-Decide-b_3a_8
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	a	#coq-Decide-a_3a_7
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	b	#coq-Decide-b_3a_8
ref	0	ReflectF	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#ReflectF
ref	0	right	#coq-Decide-ScratchPad_2e_right
ref	0	a	#coq-Decide-a_3a_7
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	b	#coq-Decide-b_3a_8
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	a	#coq-Decide-a_3a_7
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	b	#coq-Decide-b_3a_8
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
def	0	lt_dec'	coq-Decide-ScratchPad_2e_lt_dec_27_
def	0	a	coq-Decide-a_3a_9
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	b	coq-Decide-b_3a_10
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	{	#coq-Decide-ffcec99bdd46b6c78ce85154184e284f
ref	0	a	#coq-Decide-a_3a_9
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	b	#coq-Decide-b_3a_10
ref	0	}+{	#coq-Decide-ffcec99bdd46b6c78ce85154184e284f
ref	0	~(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	a	#coq-Decide-a_3a_9
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	b	#coq-Decide-b_3a_10
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	}	#coq-Decide-ffcec99bdd46b6c78ce85154184e284f
ref	0	ltb_reflect	#coq-Perm-ltb_reflect
def	0	lt_dec_equivalent	coq-Decide-ScratchPad_2e_lt_dec_equivalent
def	0	a	coq-Decide-a_3a_11
def	0	b	coq-Decide-b_3a_12
ref	0	lt_dec	#coq-Decide-ScratchPad_2e_lt_dec
ref	0	a	#coq-Decide-a_3a_11
ref	0	b	#coq-Decide-b_3a_12
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	lt_dec'	#coq-Decide-ScratchPad_2e_lt_dec_27_
ref	0	a	#coq-Decide-a_3a_11
ref	0	b	#coq-Decide-b_3a_12
ref	0	lt_dec	#coq-Decide-ScratchPad_2e_lt_dec
ref	0	lt_dec'	#coq-Decide-ScratchPad_2e_lt_dec_27_
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
ref	0	ScratchPad	#coq-Decide-ScratchPad
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
def	0	ScratchPad2	coq-Decide-ScratchPad2
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
def	0	lt_dec	coq-Decide-ScratchPad2_2e_lt_dec
def	0	a	coq-Decide-a_3a_13
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	b	coq-Decide-b_3a_14
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	{	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#87727981cdc1579fef00b9d9c1d3b9da
ref	0	a	#coq-Decide-a_3a_13
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	b	#coq-Decide-b_3a_14
ref	0	}+{	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#87727981cdc1579fef00b9d9c1d3b9da
ref	0	~(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	a	#coq-Decide-a_3a_13
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	b	#coq-Decide-b_3a_14
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	}	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#87727981cdc1579fef00b9d9c1d3b9da
ref	0	ltb_reflect	#coq-Perm-ltb_reflect
ref	0	a	#coq-Decide-a_3a_13
ref	0	b	#coq-Decide-b_3a_14
ref	0	ReflectT	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#ReflectT
ref	0	left	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#left
ref	0	ReflectF	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#ReflectF
ref	0	right	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#right
def	0	le_dec	coq-Decide-ScratchPad2_2e_le_dec
def	0	a	coq-Decide-a_3a_15
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	b	coq-Decide-b_3a_16
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	{	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#87727981cdc1579fef00b9d9c1d3b9da
ref	0	a	#coq-Decide-a_3a_15
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	b	#coq-Decide-b_3a_16
ref	0	}+{	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#87727981cdc1579fef00b9d9c1d3b9da
ref	0	~(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	a	#coq-Decide-a_3a_15
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	b	#coq-Decide-b_3a_16
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	}	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#87727981cdc1579fef00b9d9c1d3b9da
ref	0	leb_reflect	#coq-Perm-leb_reflect
ref	0	a	#coq-Decide-a_3a_15
ref	0	b	#coq-Decide-b_3a_16
ref	0	ReflectT	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#ReflectT
ref	0	left	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#left
ref	0	ReflectF	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#ReflectF
ref	0	right	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#right
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
def	0	insert	coq-Decide-ScratchPad2_2e_insert
def	0	x	coq-Decide-x_3a_17
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	l	coq-Decide-l_3a_18
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	l	#coq-Decide-l_3a_18
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	x	#coq-Decide-x_3a_17
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	le_dec	#coq-Decide-ScratchPad2_2e_le_dec
ref	0	x	#coq-Decide-x_3a_17
ref	0	x	#coq-Decide-x_3a_17
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	insert	@Decide
ref	0	x	#coq-Decide-x_3a_17
def	0	sort	coq-Decide-ScratchPad2_2e_sort
def	0	l	coq-Decide-l_3a_21
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	l	#coq-Decide-l_3a_21
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	insert	#coq-Decide-ScratchPad2_2e_insert
ref	0	sort	@Decide
def	0	sorted	coq-Decide-ScratchPad2_2e_sorted
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	sorted_nil	coq-Decide-ScratchPad2_2e_sorted_nil
ref	0	sorted	@Decide
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
def	0	sorted_1	coq-Decide-ScratchPad2_2e_sorted_1
def	0	x	coq-Decide-x_3a_26
ref	0	sorted	@Decide
ref	0	x	#coq-Decide-x_3a_26
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
def	0	sorted_cons	coq-Decide-ScratchPad2_2e_sorted_cons
def	0	x	coq-Decide-x_3a_27
def	0	y	coq-Decide-y_3a_28
def	0	l	coq-Decide-l_3a_29
ref	0	x	#coq-Decide-x_3a_27
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	y	#coq-Decide-y_3a_28
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	sorted	@Decide
ref	0	y	#coq-Decide-y_3a_28
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	l	#coq-Decide-l_3a_29
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	sorted	@Decide
ref	0	x	#coq-Decide-x_3a_27
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	y	#coq-Decide-y_3a_28
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	l	#coq-Decide-l_3a_29
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
def	0	insert_sorted	coq-Decide-ScratchPad2_2e_insert_sorted
def	0	a	coq-Decide-a_3a_30
def	0	l	coq-Decide-l_3a_31
ref	0	sorted	#coq-Decide-ScratchPad2_2e_sorted
ref	0	l	#coq-Decide-l_3a_31
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	sorted	#coq-Decide-ScratchPad2_2e_sorted
ref	0	insert	#coq-Decide-ScratchPad2_2e_insert
ref	0	a	#coq-Decide-a_3a_30
ref	0	l	#coq-Decide-l_3a_31
ref	0	insert	#coq-Decide-ScratchPad2_2e_insert
ref	0	le_dec	#coq-Decide-ScratchPad2_2e_le_dec
"#

/-- Links of the Coq block `(links := 22)`. -/
def b22 : String := r#"
def	0	lt_dec_axiom_1	coq-Decide-ScratchPad2_2e_lt_dec_axiom_1
def	0	i	coq-Decide-i_3a_32
def	0	j	coq-Decide-j_3a_33
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	i	#coq-Decide-i_3a_32
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	j	#coq-Decide-j_3a_33
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	~(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	i	#coq-Decide-i_3a_32
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	j	#coq-Decide-j_3a_33
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
"#

/-- Links of the Coq block `(links := 23)`. -/
def b23 : String := r#"
def	0	lt_dec_axiom_2	coq-Decide-ScratchPad2_2e_lt_dec_axiom_2
def	0	i	coq-Decide-i_3a_36
def	0	j	coq-Decide-j_3a_37
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	{	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#87727981cdc1579fef00b9d9c1d3b9da
ref	0	i	#coq-Decide-i_3a_36
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	j	#coq-Decide-j_3a_37
ref	0	}	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#87727981cdc1579fef00b9d9c1d3b9da
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#87727981cdc1579fef00b9d9c1d3b9da
ref	0	{	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#87727981cdc1579fef00b9d9c1d3b9da
ref	0	~(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	i	#coq-Decide-i_3a_36
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	j	#coq-Decide-j_3a_37
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	}	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#87727981cdc1579fef00b9d9c1d3b9da
def	0	max_with_axiom	coq-Decide-ScratchPad2_2e_max_with_axiom
def	0	i	coq-Decide-i_3a_40
def	0	j	coq-Decide-j_3a_41
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	lt_dec_axiom_2	#coq-Decide-ScratchPad2_2e_lt_dec_axiom_2
ref	0	i	#coq-Decide-i_3a_40
ref	0	j	#coq-Decide-j_3a_41
ref	0	j	#coq-Decide-j_3a_41
ref	0	i	#coq-Decide-i_3a_40
"#

/-- Links of the Coq block `(links := 24)`. -/
def b24 : String := r#"
ref	0	max_with_axiom	#coq-Decide-ScratchPad2_2e_max_with_axiom
"#

/-- Links of the Coq block `(links := 25)`. -/
def b25 : String := r#"
def	0	prove_with_max_axiom	coq-Decide-ScratchPad2_2e_prove_with_max_axiom
ref	0	max_with_axiom	#coq-Decide-ScratchPad2_2e_max_with_axiom
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	max_with_axiom	#coq-Decide-ScratchPad2_2e_max_with_axiom
ref	0	lt_dec_axiom_2	#coq-Decide-ScratchPad2_2e_lt_dec_axiom_2
"#

/-- Links of the Coq block `(links := 26)`. -/
def b26 : String := r#"
ref	0	ScratchPad2	#coq-Decide-ScratchPad2
"#

/-- Links of the Coq block `(links := 27)`. -/
def b27 : String := r#"
def	0	compute_with_lt_dec	coq-Decide-compute_with_lt_dec
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	ScratchPad2.lt_dec	@Decide
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 28)`. -/
def b28 : String := r#"
def	0	compute_with_StdLib_lt_dec	coq-Decide-compute_with_StdLib_lt_dec
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	lt_dec	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.Compare_dec.html#lt_dec
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 29)`. -/
def b29 : String := r#"
ref	0	{	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#87727981cdc1579fef00b9d9c1d3b9da
ref	0	}+{	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#87727981cdc1579fef00b9d9c1d3b9da
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	}	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#87727981cdc1579fef00b9d9c1d3b9da
"#

/-- Links of the Coq block `(links := 30)`. -/
def b30 : String := r#"
def	0	list_nat_eq_dec	coq-Decide-list_nat_eq_dec
def	0	al	coq-Decide-al_3a_42
def	0	bl	coq-Decide-bl_3a_43
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	{	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#87727981cdc1579fef00b9d9c1d3b9da
ref	0	al	#coq-Decide-al_3a_42
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	bl	#coq-Decide-bl_3a_43
ref	0	}+{	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#87727981cdc1579fef00b9d9c1d3b9da
ref	0	al	#coq-Decide-al_3a_42
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	bl	#coq-Decide-bl_3a_43
ref	0	}	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#87727981cdc1579fef00b9d9c1d3b9da
ref	0	list_eq_dec	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#list_eq_dec
ref	0	eq_nat_dec	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.Peano_dec.html#eq_nat_dec
ref	0	list_nat_eq_dec	#coq-Decide-list_nat_eq_dec
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
ref	0	list_nat_eq_dec	#coq-Decide-list_nat_eq_dec
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
"#

/-- Links of the Coq block `(links := 31)`. -/
def b31 : String := r#"
def	0	list_nat_in	coq-Decide-list_nat_in
def	0	i	coq-Decide-i_3a_44
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	al	coq-Decide-al_3a_45
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	{	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#87727981cdc1579fef00b9d9c1d3b9da
ref	0	In	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#In
ref	0	i	#coq-Decide-i_3a_44
ref	0	al	#coq-Decide-al_3a_45
ref	0	}+{	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#87727981cdc1579fef00b9d9c1d3b9da
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	In	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#In
ref	0	i	#coq-Decide-i_3a_44
ref	0	al	#coq-Decide-al_3a_45
ref	0	}	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#87727981cdc1579fef00b9d9c1d3b9da
def	0	in_4_pi	coq-Decide-in_4_pi
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	list_nat_in	#coq-Decide-list_nat_in
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
"#

end VFA.Decide.CoqLinks

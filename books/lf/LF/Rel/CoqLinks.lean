/-!
The identifier links of the Coq blocks of `LF.Rel`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace LF.Rel.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	IndProp	@IndProp
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	relation	coq-Rel-relation
def	0	X	coq-Rel-X_3a_1
ref	0	X	#coq-Rel-X_3a_1
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	X	#coq-Rel-X_3a_1
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
ref	1	le	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#le
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	le	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#le
ref	0	relation	#coq-Rel-relation
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	partial_function	coq-Rel-partial_function
def	0	X	coq-Rel-X_3a_2
def	0	R	coq-Rel-R_3a_3
ref	0	relation	#coq-Rel-relation
ref	0	X	#coq-Rel-X_3a_2
def	0	x	coq-Rel-x_3a_4
def	0	y₁	coq-Rel-y1_3a_5
def	0	y₂	coq-Rel-y2_3a_6
ref	0	X	#coq-Rel-X_3a_2
ref	0	R	#coq-Rel-R_3a_3
ref	0	x	#coq-Rel-x_3a_4
ref	0	y₁	#coq-Rel-y1_3a_5
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-Rel-R_3a_3
ref	0	x	#coq-Rel-x_3a_4
ref	0	y₂	#coq-Rel-y2_3a_6
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	y₁	#coq-Rel-y1_3a_5
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y₂	#coq-Rel-y2_3a_6
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	next_nat	coq-Rel-next_nat
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	nn	coq-Rel-nn
def	0	n	coq-Rel-n_3a_9
ref	0	next_nat	@Rel
ref	0	n	#coq-Rel-n_3a_9
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-Rel-n_3a_9
ref	0	next_nat	#coq-Rel-next_nat
ref	0	relation	#coq-Rel-relation
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	next_nat_partial_function	coq-Rel-next_nat_partial_function
ref	0	partial_function	#coq-Rel-partial_function
ref	0	next_nat	#coq-Rel-next_nat
ref	0	partial_function	#coq-Rel-partial_function
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	le_not_a_partial_function	coq-Rel-le_not_a_partial_function
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	partial_function	#coq-Rel-partial_function
ref	0	le	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#le
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	not	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#not
ref	0	partial_function	#coq-Rel-partial_function
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	le_n	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#le_n
ref	0	le_S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#le_S
ref	0	le_n	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#le_n
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	total_relation	coq-Rel-total_relation
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	total_relation_not_partial_function	coq-Rel-total_relation_not_partial_function
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	partial_function	#coq-Rel-partial_function
ref	0	total_relation	#coq-Rel-total_relation
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	empty_relation	coq-Rel-empty_relation
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	empty_relation_partial_function	coq-Rel-empty_relation_partial_function
ref	0	partial_function	#coq-Rel-partial_function
ref	0	empty_relation	#coq-Rel-empty_relation
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	reflexive	coq-Rel-reflexive
def	0	X	coq-Rel-X_3a_14
def	0	R	coq-Rel-R_3a_15
ref	0	relation	#coq-Rel-relation
ref	0	X	#coq-Rel-X_3a_14
def	0	a	coq-Rel-a_3a_16
ref	0	X	#coq-Rel-X_3a_14
ref	0	R	#coq-Rel-R_3a_15
ref	0	a	#coq-Rel-a_3a_16
ref	0	a	#coq-Rel-a_3a_16
def	0	le_reflexive	coq-Rel-le_reflexive
ref	0	reflexive	#coq-Rel-reflexive
ref	0	le	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#le
ref	0	reflexive	#coq-Rel-reflexive
ref	0	le_n	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#le_n
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	transitive	coq-Rel-transitive
def	0	X	coq-Rel-X_3a_17
def	0	R	coq-Rel-R_3a_18
ref	0	relation	#coq-Rel-relation
ref	0	X	#coq-Rel-X_3a_17
def	0	a	coq-Rel-a_3a_19
def	0	b	coq-Rel-b_3a_20
def	0	c	coq-Rel-c_3a_21
ref	0	X	#coq-Rel-X_3a_17
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-Rel-R_3a_18
ref	0	a	#coq-Rel-a_3a_19
ref	0	b	#coq-Rel-b_3a_20
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-Rel-R_3a_18
ref	0	b	#coq-Rel-b_3a_20
ref	0	c	#coq-Rel-c_3a_21
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-Rel-R_3a_18
ref	0	a	#coq-Rel-a_3a_19
ref	0	c	#coq-Rel-c_3a_21
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	le_trans	coq-Rel-le_trans
ref	0	transitive	#coq-Rel-transitive
ref	0	le	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#le
ref	0	le_S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#le_S
def	0	lt_trans	coq-Rel-lt_trans
ref	0	transitive	#coq-Rel-transitive
ref	0	lt	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#lt
ref	0	lt	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#lt
ref	0	transitive	#coq-Rel-transitive
ref	0	le_S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#le_S
ref	0	le_trans	#coq-Rel-le_trans
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
def	0	lt_trans'	coq-Rel-lt_trans_27_
ref	0	transitive	#coq-Rel-transitive
ref	0	lt	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#lt
ref	0	lt	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#lt
ref	0	transitive	#coq-Rel-transitive
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	lt_trans''	coq-Rel-lt_trans_27__27_
ref	0	transitive	#coq-Rel-transitive
ref	0	lt	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#lt
ref	0	lt	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#lt
ref	0	transitive	#coq-Rel-transitive
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	le_Sn_le	coq-Rel-le_Sn_le
def	0	n	coq-Rel-n_3a_22
def	0	m	coq-Rel-m_3a_23
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-Rel-n_3a_22
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	m	#coq-Rel-m_3a_23
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-Rel-n_3a_22
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	m	#coq-Rel-m_3a_23
ref	0	le_trans	#coq-Rel-le_trans
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	le_S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#le_S
ref	0	le_n	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#le_n
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
def	0	le_S_n	coq-Rel-le_S_n
def	0	n	coq-Rel-n_3a_24
def	0	m	coq-Rel-m_3a_25
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-Rel-n_3a_24
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	m	#coq-Rel-m_3a_25
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-Rel-n_3a_24
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	m	#coq-Rel-m_3a_25
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
def	0	le_Sn_n	coq-Rel-le_Sn_n
def	0	n	coq-Rel-n_3a_26
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-Rel-n_3a_26
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	n	#coq-Rel-n_3a_26
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
def	0	symmetric	coq-Rel-symmetric
def	0	X	coq-Rel-X_3a_27
def	0	R	coq-Rel-R_3a_28
ref	0	relation	#coq-Rel-relation
ref	0	X	#coq-Rel-X_3a_27
def	0	a	coq-Rel-a_3a_29
def	0	b	coq-Rel-b_3a_30
ref	0	X	#coq-Rel-X_3a_27
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-Rel-R_3a_28
ref	0	a	#coq-Rel-a_3a_29
ref	0	b	#coq-Rel-b_3a_30
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-Rel-R_3a_28
ref	0	b	#coq-Rel-b_3a_30
ref	0	a	#coq-Rel-a_3a_29
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
def	0	le_not_symmetric	coq-Rel-le_not_symmetric
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	symmetric	#coq-Rel-symmetric
ref	0	le	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#le
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
def	0	antisymmetric	coq-Rel-antisymmetric
def	0	X	coq-Rel-X_3a_31
def	0	R	coq-Rel-R_3a_32
ref	0	relation	#coq-Rel-relation
ref	0	X	#coq-Rel-X_3a_31
def	0	a	coq-Rel-a_3a_33
def	0	b	coq-Rel-b_3a_34
ref	0	X	#coq-Rel-X_3a_31
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-Rel-R_3a_32
ref	0	a	#coq-Rel-a_3a_33
ref	0	b	#coq-Rel-b_3a_34
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-Rel-R_3a_32
ref	0	b	#coq-Rel-b_3a_34
ref	0	a	#coq-Rel-a_3a_33
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	a	#coq-Rel-a_3a_33
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	b	#coq-Rel-b_3a_34
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
def	0	le_antisymmetric	coq-Rel-le_antisymmetric
ref	0	antisymmetric	#coq-Rel-antisymmetric
ref	0	le	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#le
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
def	0	le_step	coq-Rel-le_step
def	0	n	coq-Rel-n_3a_35
def	0	m	coq-Rel-m_3a_36
def	0	p	coq-Rel-p_3a_37
ref	0	n	#coq-Rel-n_3a_35
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	m	#coq-Rel-m_3a_36
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	m	#coq-Rel-m_3a_36
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	p	#coq-Rel-p_3a_37
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-Rel-n_3a_35
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	p	#coq-Rel-p_3a_37
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
def	0	equivalence	coq-Rel-equivalence
def	0	X	coq-Rel-X_3a_38
def	0	R	coq-Rel-R_3a_39
ref	0	relation	#coq-Rel-relation
ref	0	X	#coq-Rel-X_3a_38
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	reflexive	#coq-Rel-reflexive
ref	0	R	#coq-Rel-R_3a_39
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	symmetric	#coq-Rel-symmetric
ref	0	R	#coq-Rel-R_3a_39
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	transitive	#coq-Rel-transitive
ref	0	R	#coq-Rel-R_3a_39
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
"#

/-- Links of the Coq block `(links := 22)`. -/
def b22 : String := r#"
def	0	order	coq-Rel-order
def	0	X	coq-Rel-X_3a_40
def	0	R	coq-Rel-R_3a_41
ref	0	relation	#coq-Rel-relation
ref	0	X	#coq-Rel-X_3a_40
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	reflexive	#coq-Rel-reflexive
ref	0	R	#coq-Rel-R_3a_41
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	antisymmetric	#coq-Rel-antisymmetric
ref	0	R	#coq-Rel-R_3a_41
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	transitive	#coq-Rel-transitive
ref	0	R	#coq-Rel-R_3a_41
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
"#

/-- Links of the Coq block `(links := 23)`. -/
def b23 : String := r#"
def	0	preorder	coq-Rel-preorder
def	0	X	coq-Rel-X_3a_42
def	0	R	coq-Rel-R_3a_43
ref	0	relation	#coq-Rel-relation
ref	0	X	#coq-Rel-X_3a_42
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	reflexive	#coq-Rel-reflexive
ref	0	R	#coq-Rel-R_3a_43
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	transitive	#coq-Rel-transitive
ref	0	R	#coq-Rel-R_3a_43
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
def	0	le_order	coq-Rel-le_order
ref	0	order	#coq-Rel-order
ref	0	le	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#le
ref	0	order	#coq-Rel-order
ref	0	le_reflexive	#coq-Rel-le_reflexive
ref	0	le_antisymmetric	#coq-Rel-le_antisymmetric
ref	0	le_trans	#coq-Rel-le_trans
"#

/-- Links of the Coq block `(links := 24)`. -/
def b24 : String := r#"
def	0	clos_refl_trans	coq-Rel-clos_refl_trans
def	0	A	coq-Rel-A_3a_44
def	0	R	coq-Rel-R_3a_45
ref	0	relation	#coq-Rel-relation
ref	0	A	#coq-Rel-A_3a_44
ref	0	relation	#coq-Rel-relation
def	0	rt_step	coq-Rel-rt_step
def	0	x	coq-Rel-x_3a_48
def	0	y	coq-Rel-y_3a_49
def	0	H	coq-Rel-H_3a_50
ref	0	R	#coq-Rel-R_3a_45
ref	0	x	#coq-Rel-x_3a_48
ref	0	y	#coq-Rel-y_3a_49
ref	0	clos_refl_trans	@Rel
ref	0	R	#coq-Rel-R_3a_45
ref	0	x	#coq-Rel-x_3a_48
ref	0	y	#coq-Rel-y_3a_49
def	0	rt_refl	coq-Rel-rt_refl
def	0	x	coq-Rel-x_3a_51
ref	0	clos_refl_trans	@Rel
ref	0	R	#coq-Rel-R_3a_45
ref	0	x	#coq-Rel-x_3a_51
ref	0	x	#coq-Rel-x_3a_51
def	0	rt_trans	coq-Rel-rt_trans
def	0	x	coq-Rel-x_3a_52
def	0	y	coq-Rel-y_3a_53
def	0	z	coq-Rel-z_3a_54
def	0	Hxy	coq-Rel-Hxy_3a_55
ref	0	clos_refl_trans	@Rel
ref	0	R	#coq-Rel-R_3a_45
ref	0	x	#coq-Rel-x_3a_52
ref	0	y	#coq-Rel-y_3a_53
def	0	Hyz	coq-Rel-Hyz_3a_56
ref	0	clos_refl_trans	@Rel
ref	0	R	#coq-Rel-R_3a_45
ref	0	y	#coq-Rel-y_3a_53
ref	0	z	#coq-Rel-z_3a_54
ref	0	clos_refl_trans	@Rel
ref	0	R	#coq-Rel-R_3a_45
ref	0	x	#coq-Rel-x_3a_52
ref	0	z	#coq-Rel-z_3a_54
"#

/-- Links of the Coq block `(links := 25)`. -/
def b25 : String := r#"
def	0	next_nat_closure_is_le	coq-Rel-next_nat_closure_is_le
def	0	n	coq-Rel-n_3a_57
def	0	m	coq-Rel-m_3a_58
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	n	#coq-Rel-n_3a_57
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	m	#coq-Rel-m_3a_58
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	clos_refl_trans	#coq-Rel-clos_refl_trans
ref	0	next_nat	#coq-Rel-next_nat
ref	0	n	#coq-Rel-n_3a_57
ref	0	m	#coq-Rel-m_3a_58
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	rt_refl	#coq-Rel-rt_refl
ref	0	rt_trans	#coq-Rel-rt_trans
ref	0	rt_step	#coq-Rel-rt_step
ref	0	nn	#coq-Rel-nn
ref	0	le_S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#le_S
ref	0	le_n	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#le_n
ref	0	le_n	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#le_n
ref	0	le_trans	#coq-Rel-le_trans
"#

/-- Links of the Coq block `(links := 26)`. -/
def b26 : String := r#"
def	0	clos_refl_trans_1n	coq-Rel-clos_refl_trans_1n
def	0	A	coq-Rel-A_3a_59
def	0	R	coq-Rel-R_3a_60
ref	0	relation	#coq-Rel-relation
ref	0	A	#coq-Rel-A_3a_59
def	0	x	coq-Rel-x_3a_61
ref	0	A	#coq-Rel-A_3a_59
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	rt1n_refl	coq-Rel-rt1n_refl
ref	0	clos_refl_trans_1n	@Rel
ref	0	R	#coq-Rel-R_3a_60
ref	0	x	#coq-Rel-x_3a_61
ref	0	x	#coq-Rel-x_3a_61
def	0	rt1n_trans	coq-Rel-rt1n_trans
def	0	y	coq-Rel-y_3a_64
def	0	z	coq-Rel-z_3a_65
ref	0	A	#coq-Rel-A_3a_59
def	0	Hxy	coq-Rel-Hxy_3a_66
ref	0	R	#coq-Rel-R_3a_60
ref	0	x	#coq-Rel-x_3a_61
ref	0	y	#coq-Rel-y_3a_64
def	0	Hrest	coq-Rel-Hrest_3a_67
ref	0	clos_refl_trans_1n	@Rel
ref	0	R	#coq-Rel-R_3a_60
ref	0	y	#coq-Rel-y_3a_64
ref	0	z	#coq-Rel-z_3a_65
ref	0	clos_refl_trans_1n	@Rel
ref	0	R	#coq-Rel-R_3a_60
ref	0	x	#coq-Rel-x_3a_61
ref	0	z	#coq-Rel-z_3a_65
"#

/-- Links of the Coq block `(links := 27)`. -/
def b27 : String := r#"
def	0	rsc_R	coq-Rel-rsc_R
def	0	X	coq-Rel-X_3a_68
def	0	R	coq-Rel-R_3a_69
ref	0	relation	#coq-Rel-relation
ref	0	X	#coq-Rel-X_3a_68
def	0	x	coq-Rel-x_3a_70
def	0	y	coq-Rel-y_3a_71
ref	0	X	#coq-Rel-X_3a_68
ref	0	R	#coq-Rel-R_3a_69
ref	0	x	#coq-Rel-x_3a_70
ref	0	y	#coq-Rel-y_3a_71
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	clos_refl_trans_1n	#coq-Rel-clos_refl_trans_1n
ref	0	R	#coq-Rel-R_3a_69
ref	0	x	#coq-Rel-x_3a_70
ref	0	y	#coq-Rel-y_3a_71
ref	0	rt1n_trans	#coq-Rel-rt1n_trans
ref	0	rt1n_refl	#coq-Rel-rt1n_refl
"#

/-- Links of the Coq block `(links := 28)`. -/
def b28 : String := r#"
def	0	rsc_trans	coq-Rel-rsc_trans
def	0	X	coq-Rel-X_3a_72
def	0	R	coq-Rel-R_3a_73
ref	0	relation	#coq-Rel-relation
ref	0	X	#coq-Rel-X_3a_72
def	0	x	coq-Rel-x_3a_74
def	0	y	coq-Rel-y_3a_75
def	0	z	coq-Rel-z_3a_76
ref	0	X	#coq-Rel-X_3a_72
ref	0	clos_refl_trans_1n	#coq-Rel-clos_refl_trans_1n
ref	0	R	#coq-Rel-R_3a_73
ref	0	x	#coq-Rel-x_3a_74
ref	0	y	#coq-Rel-y_3a_75
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	clos_refl_trans_1n	#coq-Rel-clos_refl_trans_1n
ref	0	R	#coq-Rel-R_3a_73
ref	0	y	#coq-Rel-y_3a_75
ref	0	z	#coq-Rel-z_3a_76
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	clos_refl_trans_1n	#coq-Rel-clos_refl_trans_1n
ref	0	R	#coq-Rel-R_3a_73
ref	0	x	#coq-Rel-x_3a_74
ref	0	z	#coq-Rel-z_3a_76
"#

/-- Links of the Coq block `(links := 29)`. -/
def b29 : String := r#"
def	0	rtc_rsc_coincide	coq-Rel-rtc_rsc_coincide
def	0	X	coq-Rel-X_3a_77
def	0	R	coq-Rel-R_3a_78
ref	0	relation	#coq-Rel-relation
ref	0	X	#coq-Rel-X_3a_77
def	0	x	coq-Rel-x_3a_79
def	0	y	coq-Rel-y_3a_80
ref	0	X	#coq-Rel-X_3a_77
ref	0	clos_refl_trans	#coq-Rel-clos_refl_trans
ref	0	R	#coq-Rel-R_3a_78
ref	0	x	#coq-Rel-x_3a_79
ref	0	y	#coq-Rel-y_3a_80
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	clos_refl_trans_1n	#coq-Rel-clos_refl_trans_1n
ref	0	R	#coq-Rel-R_3a_78
ref	0	x	#coq-Rel-x_3a_79
ref	0	y	#coq-Rel-y_3a_80
"#

end LF.Rel.CoqLinks

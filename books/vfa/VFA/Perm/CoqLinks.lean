/-!
The identifier links of the Coq blocks of `VFA.Perm`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace VFA.Perm.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	lt	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#lt
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
ref	0	Nat.ltb	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#Nat.ltb
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
ref	0	Nat.ltb_lt	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#Nat.ltb_lt
def	0	n	coq-Perm-n_3a_1
def	0	m	coq-Perm-m_3a_2
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Perm-n_3a_1
ref	0	<?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#6b7621b45fff0af5e2b2cbb2bc2d4e1d
ref	0	m	#coq-Perm-m_3a_2
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	n	#coq-Perm-n_3a_1
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	m	#coq-Perm-m_3a_2
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	geb	coq-Perm-geb
def	0	n	coq-Perm-n_3a_3
def	0	m	coq-Perm-m_3a_4
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	m	#coq-Perm-m_3a_4
ref	0	<=?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	n	#coq-Perm-n_3a_3
ref	0	geb	#coq-Perm-geb
def	0	"	coq-Perm-911767defbca4d8b1a0af5b4111529f1
ref	0	geb	#coq-Perm-geb
def	0	gtb	coq-Perm-gtb
def	0	n	coq-Perm-n_3a_5
def	0	m	coq-Perm-m_3a_6
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	m	#coq-Perm-m_3a_6
ref	0	<?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#6b7621b45fff0af5e2b2cbb2bc2d4e1d
ref	0	n	#coq-Perm-n_3a_5
ref	0	gtb	#coq-Perm-gtb
def	0	"	coq-Perm-5ea9023a94e85f78711b2bf8cc72c8f4
ref	0	gtb	#coq-Perm-gtb
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	lia_example1	coq-Perm-lia_example1
def	0	i	coq-Perm-i_3a_7
def	0	j	coq-Perm-j_3a_8
def	0	k	coq-Perm-k_3a_9
ref	0	i	#coq-Perm-i_3a_7
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	j	#coq-Perm-j_3a_8
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	k	#coq-Perm-k_3a_9
ref	0	-	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'-'_x
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	j	#coq-Perm-j_3a_8
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	k	#coq-Perm-k_3a_9
ref	0	>	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'>'_x
ref	0	i	#coq-Perm-i_3a_7
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	not_le	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.Compare_dec.html#not_le
ref	0	gt	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#gt
ref	0	gt	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#gt
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	Nat.lt_trans	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#Nat.lt_trans
ref	0	Nat.lt_trans	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#Nat.lt_trans
ref	0	-	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'-'_x
def	0	truncated_subtraction	coq-Perm-truncated_subtraction
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
def	0	k	coq-Perm-k_3a_10
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	k	#coq-Perm-k_3a_10
ref	0	>	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'>'_x
ref	0	k	#coq-Perm-k_3a_10
ref	0	-	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'-'_x
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	i	coq-Perm-i_3a_11
def	0	j	coq-Perm-j_3a_12
def	0	k	coq-Perm-k_3a_13
ref	0	i	#coq-Perm-i_3a_11
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	j	#coq-Perm-j_3a_12
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	k	#coq-Perm-k_3a_13
ref	0	-	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'-'_x
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	j	#coq-Perm-j_3a_12
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	k	#coq-Perm-k_3a_13
ref	0	>	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'>'_x
ref	0	i	#coq-Perm-i_3a_11
ref	0	not_le	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.Compare_dec.html#not_le
ref	0	gt	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#gt
ref	0	gt	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#gt
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	Nat.lt_le_trans	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#Nat.lt_le_trans
ref	0	Nat.le_trans	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#Nat.le_trans
ref	0	-	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'-'_x
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	Nat.lt_le_incl	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#Nat.lt_le_incl
ref	0	Nat.le_sub_l	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#Nat.le_sub_l
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	lia_example2	coq-Perm-lia_example2
def	0	i	coq-Perm-i_3a_14
def	0	j	coq-Perm-j_3a_15
def	0	k	coq-Perm-k_3a_16
ref	0	i	#coq-Perm-i_3a_14
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	j	#coq-Perm-j_3a_15
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	k	#coq-Perm-k_3a_16
ref	0	-	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'-'_x
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	j	#coq-Perm-j_3a_15
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	k	#coq-Perm-k_3a_16
ref	0	>	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'>'_x
ref	0	i	#coq-Perm-i_3a_14
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	lia_example_3	coq-Perm-lia_example_3
def	0	f	coq-Perm-f_3a_17
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	a	coq-Perm-a_3a_18
def	0	b	coq-Perm-b_3a_19
def	0	x	coq-Perm-x_3a_20
def	0	y	coq-Perm-y_3a_21
ref	0	f	#coq-Perm-f_3a_17
ref	0	x	#coq-Perm-x_3a_20
ref	0	y	#coq-Perm-y_3a_21
ref	0	>	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'>'_x
ref	0	a	#coq-Perm-a_3a_18
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	b	#coq-Perm-b_3a_19
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	f	#coq-Perm-f_3a_17
ref	0	x	#coq-Perm-x_3a_20
ref	0	y	#coq-Perm-y_3a_21
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	≥	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#73030c22bc0b1fa771c65aa5414c65f9
ref	0	a	#coq-Perm-a_3a_18
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	b	#coq-Perm-b_3a_19
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	maybe_swap	coq-Perm-maybe_swap
def	0	al	coq-Perm-al_3a_22
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	al	#coq-Perm-al_3a_22
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	>?	#coq-Perm-5ea9023a94e85f78711b2bf8cc72c8f4
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	al	#coq-Perm-al_3a_22
def	0	maybe_swap_123	coq-Perm-maybe_swap_123
ref	0	maybe_swap	#coq-Perm-maybe_swap
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
def	0	maybe_swap_321	coq-Perm-maybe_swap_321
ref	0	maybe_swap	#coq-Perm-maybe_swap
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
def	0	maybe_swap_idempotent	coq-Perm-maybe_swap_idempotent
def	0	al	coq-Perm-al_3a_24
ref	0	maybe_swap	#coq-Perm-maybe_swap
ref	0	maybe_swap	#coq-Perm-maybe_swap
ref	0	al	#coq-Perm-al_3a_24
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	maybe_swap	#coq-Perm-maybe_swap
ref	0	al	#coq-Perm-al_3a_24
ref	0	>?	#coq-Perm-5ea9023a94e85f78711b2bf8cc72c8f4
ref	0	>?	#coq-Perm-5ea9023a94e85f78711b2bf8cc72c8f4
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
ref	0	iff_reflect	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Bool.Bool.html#iff_reflect
def	0	P	coq-Perm-P_3a_25
def	0	b	coq-Perm-b_3a_26
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
ref	0	P	#coq-Perm-P_3a_25
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	b	#coq-Perm-b_3a_26
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	reflect	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#reflect
ref	0	P	#coq-Perm-P_3a_25
ref	0	b	#coq-Perm-b_3a_26
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	eqb_reflect	coq-Perm-eqb_reflect
def	0	x	coq-Perm-x_3a_27
def	0	y	coq-Perm-y_3a_28
ref	0	reflect	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#reflect
ref	0	x	#coq-Perm-x_3a_27
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y	#coq-Perm-y_3a_28
ref	0	x	#coq-Perm-x_3a_27
ref	0	=?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	y	#coq-Perm-y_3a_28
ref	0	iff_reflect	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Bool.Bool.html#iff_reflect
ref	0	Nat.eqb_eq	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#Nat.eqb_eq
def	0	ltb_reflect	coq-Perm-ltb_reflect
def	0	x	coq-Perm-x_3a_29
def	0	y	coq-Perm-y_3a_30
ref	0	reflect	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#reflect
ref	0	x	#coq-Perm-x_3a_29
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	y	#coq-Perm-y_3a_30
ref	0	x	#coq-Perm-x_3a_29
ref	0	<?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#6b7621b45fff0af5e2b2cbb2bc2d4e1d
ref	0	y	#coq-Perm-y_3a_30
ref	0	iff_reflect	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Bool.Bool.html#iff_reflect
ref	0	Nat.ltb_lt	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#Nat.ltb_lt
def	0	leb_reflect	coq-Perm-leb_reflect
def	0	x	coq-Perm-x_3a_31
def	0	y	coq-Perm-y_3a_32
ref	0	reflect	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#reflect
ref	0	x	#coq-Perm-x_3a_31
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	y	#coq-Perm-y_3a_32
ref	0	x	#coq-Perm-x_3a_31
ref	0	<=?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	y	#coq-Perm-y_3a_32
ref	0	iff_reflect	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Bool.Bool.html#iff_reflect
ref	0	Nat.leb_le	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#Nat.leb_le
def	0	gtb_reflect	coq-Perm-gtb_reflect
def	0	x	coq-Perm-x_3a_33
def	0	y	coq-Perm-y_3a_34
ref	0	reflect	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#reflect
ref	0	x	#coq-Perm-x_3a_33
ref	0	>	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'>'_x
ref	0	y	#coq-Perm-y_3a_34
ref	0	x	#coq-Perm-x_3a_33
ref	0	>?	#coq-Perm-5ea9023a94e85f78711b2bf8cc72c8f4
ref	0	y	#coq-Perm-y_3a_34
ref	0	iff_reflect	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Bool.Bool.html#iff_reflect
ref	0	Nat.ltb_lt	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#Nat.ltb_lt
def	0	geb_reflect	coq-Perm-geb_reflect
def	0	x	coq-Perm-x_3a_35
def	0	y	coq-Perm-y_3a_36
ref	0	reflect	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#reflect
ref	0	x	#coq-Perm-x_3a_35
ref	0	≥	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#73030c22bc0b1fa771c65aa5414c65f9
ref	0	y	#coq-Perm-y_3a_36
ref	0	x	#coq-Perm-x_3a_35
ref	0	>=?	#coq-Perm-911767defbca4d8b1a0af5b4111529f1
ref	0	y	#coq-Perm-y_3a_36
ref	0	iff_reflect	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Bool.Bool.html#iff_reflect
ref	0	Nat.leb_le	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#Nat.leb_le
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
def	0	reflect_example1	coq-Perm-reflect_example1
def	0	a	coq-Perm-a_3a_37
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	a	#coq-Perm-a_3a_37
ref	0	<?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#6b7621b45fff0af5e2b2cbb2bc2d4e1d
ref	0	a	#coq-Perm-a_3a_37
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	reflect	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#reflect
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	<?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#6b7621b45fff0af5e2b2cbb2bc2d4e1d
ref	0	ltb_reflect	#coq-Perm-ltb_reflect
ref	0	<?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#6b7621b45fff0af5e2b2cbb2bc2d4e1d
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
def	0	reflect_example1'	coq-Perm-reflect_example1_27_
def	0	a	coq-Perm-a_3a_38
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	a	#coq-Perm-a_3a_38
ref	0	<?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#6b7621b45fff0af5e2b2cbb2bc2d4e1d
ref	0	a	#coq-Perm-a_3a_38
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	ltb_reflect	#coq-Perm-ltb_reflect
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
ref	0	reflect	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#reflect
ref	0	not_lt	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.Compare_dec.html#not_lt
ref	0	not_le	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.Compare_dec.html#not_le
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
def	0	reflect_example2	coq-Perm-reflect_example2
def	0	a	coq-Perm-a_3a_39
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	a	#coq-Perm-a_3a_39
ref	0	<?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#6b7621b45fff0af5e2b2cbb2bc2d4e1d
ref	0	a	#coq-Perm-a_3a_39
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	<?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#6b7621b45fff0af5e2b2cbb2bc2d4e1d
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
def	0	al	coq-Perm-al_3a_40
ref	0	maybe_swap	#coq-Perm-maybe_swap
ref	0	maybe_swap	#coq-Perm-maybe_swap
ref	0	al	#coq-Perm-al_3a_40
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	maybe_swap	#coq-Perm-maybe_swap
ref	0	al	#coq-Perm-al_3a_40
ref	0	>?	#coq-Perm-5ea9023a94e85f78711b2bf8cc72c8f4
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
ref	0	>?	#coq-Perm-5ea9023a94e85f78711b2bf8cc72c8f4
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
ref	0	>?	#coq-Perm-5ea9023a94e85f78711b2bf8cc72c8f4
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
ref	0	Permutation	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Permutation.html#Permutation
"#

/-- Links of the Coq block `(links := 22)`. -/
def b22 : String := r#"
def	0	manual_grade_for_Permutation_properties	coq-Perm-manual_grade_for_Permutation_properties
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
"#

/-- Links of the Coq block `(links := 23)`. -/
def b23 : String := r#"
def	0	butterfly	coq-Perm-butterfly
def	0	b	coq-Perm-b_3a_41
def	0	u	coq-Perm-u_3a_42
def	0	t	coq-Perm-t_3a_43
def	0	e	coq-Perm-e_3a_44
def	0	r	coq-Perm-r_3a_45
def	0	f	coq-Perm-f_3a_46
def	0	l	coq-Perm-l_3a_47
def	0	y	coq-Perm-y_3a_48
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	Permutation	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Permutation.html#Permutation
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	b	#coq-Perm-b_3a_41
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	u	#coq-Perm-u_3a_42
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	t	#coq-Perm-t_3a_43
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	t	#coq-Perm-t_3a_43
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	e	#coq-Perm-e_3a_44
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	r	#coq-Perm-r_3a_45
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	f	#coq-Perm-f_3a_46
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	l	#coq-Perm-l_3a_47
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	y	#coq-Perm-y_3a_48
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	f	#coq-Perm-f_3a_46
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	l	#coq-Perm-l_3a_47
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	u	#coq-Perm-u_3a_42
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	t	#coq-Perm-t_3a_43
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	t	#coq-Perm-t_3a_43
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	e	#coq-Perm-e_3a_44
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	r	#coq-Perm-r_3a_45
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	b	#coq-Perm-b_3a_41
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	y	#coq-Perm-y_3a_48
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
"#

/-- Links of the Coq block `(links := 24)`. -/
def b24 : String := r#"
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
"#

/-- Links of the Coq block `(links := 25)`. -/
def b25 : String := r#"
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
"#

/-- Links of the Coq block `(links := 26)`. -/
def b26 : String := r#"
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
"#

/-- Links of the Coq block `(links := 27)`. -/
def b27 : String := r#"
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	app_assoc	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#app_assoc
"#

/-- Links of the Coq block `(links := 28)`. -/
def b28 : String := r#"
ref	0	perm_trans	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Permutation.html#perm_trans
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	Permutation_app_comm	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Permutation.html#Permutation_app_comm
ref	0	app_assoc	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#app_assoc
"#

/-- Links of the Coq block `(links := 29)`. -/
def b29 : String := r#"
ref	0	Permutation_app_head	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Permutation.html#Permutation_app_head
"#

/-- Links of the Coq block `(links := 30)`. -/
def b30 : String := r#"
ref	0	perm_trans	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Permutation.html#perm_trans
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	Permutation_app_comm	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Permutation.html#Permutation_app_comm
ref	0	app_assoc	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#app_assoc
ref	0	Permutation_app_head	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Permutation.html#Permutation_app_head
"#

/-- Links of the Coq block `(links := 31)`. -/
def b31 : String := r#"
ref	0	perm_swap	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Permutation.html#perm_swap
"#

/-- Links of the Coq block `(links := 32)`. -/
def b32 : String := r#"
ref	0	perm_skip	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Permutation.html#perm_skip
ref	0	perm_trans	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Permutation.html#perm_trans
ref	0	Permutation_refl	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Permutation.html#Permutation_refl
ref	0	Permutation_app_comm	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Permutation.html#Permutation_app_comm
ref	0	app_assoc	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#app_assoc
ref	0	app_nil_r	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#app_nil_r
ref	0	app_comm_cons	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#app_comm_cons
def	0	permut_example	coq-Perm-permut_example
def	0	a	coq-Perm-a_3a_49
def	0	b	coq-Perm-b_3a_50
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	Permutation	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Permutation.html#Permutation
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	a	#coq-Perm-a_3a_49
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	b	#coq-Perm-b_3a_50
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	b	#coq-Perm-b_3a_50
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	a	#coq-Perm-a_3a_49
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
"#

/-- Links of the Coq block `(links := 33)`. -/
def b33 : String := r#"
ref	0	Permutation_cons_inv	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Permutation.html#Permutation_cons_inv
ref	0	Permutation_length_1_inv	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Permutation.html#Permutation_length_1_inv
def	0	not_a_permutation	coq-Perm-not_a_permutation
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	Permutation	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Permutation.html#Permutation
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
"#

/-- Links of the Coq block `(links := 34)`. -/
def b34 : String := r#"
def	0	maybe_swap_perm	coq-Perm-maybe_swap_perm
def	0	al	coq-Perm-al_3a_51
ref	0	Permutation	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Permutation.html#Permutation
ref	0	al	#coq-Perm-al_3a_51
ref	0	maybe_swap	#coq-Perm-maybe_swap
ref	0	al	#coq-Perm-al_3a_51
ref	0	maybe_swap	#coq-Perm-maybe_swap
ref	0	perm_nil	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Permutation.html#perm_nil
ref	0	Permutation_refl	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Permutation.html#Permutation_refl
ref	0	>?	#coq-Perm-5ea9023a94e85f78711b2bf8cc72c8f4
ref	0	perm_swap	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Permutation.html#perm_swap
ref	0	Permutation_refl	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Permutation.html#Permutation_refl
"#

/-- Links of the Coq block `(links := 35)`. -/
def b35 : String := r#"
def	0	first_le_second	coq-Perm-first_le_second
def	0	al	coq-Perm-al_3a_52
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	al	#coq-Perm-al_3a_52
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	True	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#True
def	0	maybe_swap_correct	coq-Perm-maybe_swap_correct
def	0	al	coq-Perm-al_3a_54
ref	0	Permutation	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Permutation.html#Permutation
ref	0	al	#coq-Perm-al_3a_54
ref	0	maybe_swap	#coq-Perm-maybe_swap
ref	0	al	#coq-Perm-al_3a_54
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	first_le_second	#coq-Perm-first_le_second
ref	0	maybe_swap	#coq-Perm-maybe_swap
ref	0	al	#coq-Perm-al_3a_54
ref	0	maybe_swap_perm	#coq-Perm-maybe_swap_perm
ref	0	maybe_swap	#coq-Perm-maybe_swap
ref	0	>?	#coq-Perm-5ea9023a94e85f78711b2bf8cc72c8f4
"#

/-- Links of the Coq block `(links := 36)`. -/
def b36 : String := r#"
def	0	Forall_perm	coq-Perm-Forall_perm
def	0	A	coq-Perm-A_3a_55
def	0	f	coq-Perm-f_3a_56
ref	0	A	#coq-Perm-A_3a_55
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	al	coq-Perm-al_3a_57
def	0	bl	coq-Perm-bl_3a_58
ref	0	Permutation	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Permutation.html#Permutation
ref	0	al	#coq-Perm-al_3a_57
ref	0	bl	#coq-Perm-bl_3a_58
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Forall	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#Forall
ref	0	f	#coq-Perm-f_3a_56
ref	0	al	#coq-Perm-al_3a_57
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Forall	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#Forall
ref	0	f	#coq-Perm-f_3a_56
ref	0	bl	#coq-Perm-bl_3a_58
"#

end VFA.Perm.CoqLinks

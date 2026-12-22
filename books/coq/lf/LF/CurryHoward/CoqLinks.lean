/-!
The identifier links of the Coq blocks of `LF.CurryHoward`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace LF.CurryHoward.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	List	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#
ref	0	String	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#
ref	0	ListNotations	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ListNotations
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	Implicational	coq-CurryHoward-Implicational
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	proposition	coq-CurryHoward-Implicational_2e_proposition
def	0	atom	coq-CurryHoward-Implicational_2e_atom
def	0	id	coq-CurryHoward-id_3a_3
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
def	0	implies	coq-CurryHoward-Implicational_2e_implies
def	0	p	coq-CurryHoward-p_3a_4
def	0	q	coq-CurryHoward-q_3a_5
ref	0	proposition	@CurryHoward
def	0	false	coq-CurryHoward-Implicational_2e_false
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	not	coq-CurryHoward-Implicational_2e_not
def	0	p	coq-CurryHoward-p_3a_6
ref	0	proposition	#coq-CurryHoward-Implicational_2e_proposition
ref	0	proposition	#coq-CurryHoward-Implicational_2e_proposition
ref	0	implies	#coq-CurryHoward-Implicational_2e_implies
ref	0	p	#coq-CurryHoward-p_3a_6
ref	0	false	#coq-CurryHoward-Implicational_2e_false
def	0	true	coq-CurryHoward-Implicational_2e_true
ref	0	proposition	#coq-CurryHoward-Implicational_2e_proposition
ref	0	implies	#coq-CurryHoward-Implicational_2e_implies
ref	0	false	#coq-CurryHoward-Implicational_2e_false
ref	0	false	#coq-CurryHoward-Implicational_2e_false
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	ex_P	coq-CurryHoward-Implicational_2e_ex_P
ref	0	implies	#coq-CurryHoward-Implicational_2e_implies
ref	0	atom	#coq-CurryHoward-Implicational_2e_atom
ref	0	atom	#coq-CurryHoward-Implicational_2e_atom
def	0	ex_PQ	coq-CurryHoward-Implicational_2e_ex_PQ
ref	0	implies	#coq-CurryHoward-Implicational_2e_implies
ref	0	atom	#coq-CurryHoward-Implicational_2e_atom
ref	0	implies	#coq-CurryHoward-Implicational_2e_implies
ref	0	atom	#coq-CurryHoward-Implicational_2e_atom
ref	0	atom	#coq-CurryHoward-Implicational_2e_atom
def	0	ex_PQR	coq-CurryHoward-Implicational_2e_ex_PQR
ref	0	implies	#coq-CurryHoward-Implicational_2e_implies
ref	0	implies	#coq-CurryHoward-Implicational_2e_implies
ref	0	atom	#coq-CurryHoward-Implicational_2e_atom
ref	0	implies	#coq-CurryHoward-Implicational_2e_implies
ref	0	atom	#coq-CurryHoward-Implicational_2e_atom
ref	0	atom	#coq-CurryHoward-Implicational_2e_atom
ref	0	implies	#coq-CurryHoward-Implicational_2e_implies
ref	0	implies	#coq-CurryHoward-Implicational_2e_implies
ref	0	atom	#coq-CurryHoward-Implicational_2e_atom
ref	0	atom	#coq-CurryHoward-Implicational_2e_atom
ref	0	implies	#coq-CurryHoward-Implicational_2e_implies
ref	0	atom	#coq-CurryHoward-Implicational_2e_atom
ref	0	atom	#coq-CurryHoward-Implicational_2e_atom
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	provable	coq-CurryHoward-Implicational_2e_provable
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	proposition	#coq-CurryHoward-Implicational_2e_proposition
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	proposition	#coq-CurryHoward-Implicational_2e_proposition
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	axiom	coq-CurryHoward-Implicational_2e_axiom
def	0	A	coq-CurryHoward-A_3a_9
def	0	p	coq-CurryHoward-p_3a_10
ref	0	In	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#In
ref	0	p	#coq-CurryHoward-p_3a_10
ref	0	A	#coq-CurryHoward-A_3a_9
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	provable	@CurryHoward
ref	0	A	#coq-CurryHoward-A_3a_9
ref	0	p	#coq-CurryHoward-p_3a_10
def	0	implies_intro	coq-CurryHoward-Implicational_2e_implies_intro
def	0	A	coq-CurryHoward-A_3a_11
def	0	p	coq-CurryHoward-p_3a_12
def	0	q	coq-CurryHoward-q_3a_13
ref	0	provable	@CurryHoward
ref	0	p	#coq-CurryHoward-p_3a_12
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	A	#coq-CurryHoward-A_3a_11
ref	0	q	#coq-CurryHoward-q_3a_13
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	provable	@CurryHoward
ref	0	A	#coq-CurryHoward-A_3a_11
ref	0	implies	#coq-CurryHoward-Implicational_2e_implies
ref	0	p	#coq-CurryHoward-p_3a_12
ref	0	q	#coq-CurryHoward-q_3a_13
def	0	implies_elim	coq-CurryHoward-Implicational_2e_implies_elim
def	0	A	coq-CurryHoward-A_3a_14
def	0	p	coq-CurryHoward-p_3a_15
def	0	q	coq-CurryHoward-q_3a_16
ref	0	provable	@CurryHoward
ref	0	A	#coq-CurryHoward-A_3a_14
ref	0	implies	#coq-CurryHoward-Implicational_2e_implies
ref	0	p	#coq-CurryHoward-p_3a_15
ref	0	q	#coq-CurryHoward-q_3a_16
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	provable	@CurryHoward
ref	0	A	#coq-CurryHoward-A_3a_14
ref	0	p	#coq-CurryHoward-p_3a_15
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	provable	@CurryHoward
ref	0	A	#coq-CurryHoward-A_3a_14
ref	0	q	#coq-CurryHoward-q_3a_16
def	0	false_elim	coq-CurryHoward-Implicational_2e_false_elim
def	0	A	coq-CurryHoward-A_3a_17
def	0	p	coq-CurryHoward-p_3a_18
ref	0	provable	@CurryHoward
ref	0	A	#coq-CurryHoward-A_3a_17
ref	0	false	#coq-CurryHoward-Implicational_2e_false
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	provable	@CurryHoward
ref	0	A	#coq-CurryHoward-A_3a_17
ref	0	p	#coq-CurryHoward-p_3a_18
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	ex_P_provable	coq-CurryHoward-Implicational_2e_ex_P_provable
ref	0	provable	#coq-CurryHoward-Implicational_2e_provable
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	ex_P	#coq-CurryHoward-Implicational_2e_ex_P
ref	0	ex_P	#coq-CurryHoward-Implicational_2e_ex_P
ref	0	implies_intro	#coq-CurryHoward-Implicational_2e_implies_intro
ref	0	axiom	#coq-CurryHoward-Implicational_2e_axiom
def	0	ex_PQ_provable	coq-CurryHoward-Implicational_2e_ex_PQ_provable
ref	0	provable	#coq-CurryHoward-Implicational_2e_provable
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	ex_PQ	#coq-CurryHoward-Implicational_2e_ex_PQ
ref	0	ex_PQ	#coq-CurryHoward-Implicational_2e_ex_PQ
ref	0	implies_intro	#coq-CurryHoward-Implicational_2e_implies_intro
ref	0	implies_intro	#coq-CurryHoward-Implicational_2e_implies_intro
ref	0	axiom	#coq-CurryHoward-Implicational_2e_axiom
def	0	ex_mp	coq-CurryHoward-Implicational_2e_ex_mp
def	0	P	coq-CurryHoward-P_3a_19
def	0	Q	coq-CurryHoward-Q_3a_20
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	provable	#coq-CurryHoward-Implicational_2e_provable
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	implies	#coq-CurryHoward-Implicational_2e_implies
ref	0	atom	#coq-CurryHoward-Implicational_2e_atom
ref	0	P	#coq-CurryHoward-P_3a_19
ref	0	atom	#coq-CurryHoward-Implicational_2e_atom
ref	0	Q	#coq-CurryHoward-Q_3a_20
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	(	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	atom	#coq-CurryHoward-Implicational_2e_atom
ref	0	P	#coq-CurryHoward-P_3a_19
ref	0	)]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	atom	#coq-CurryHoward-Implicational_2e_atom
ref	0	Q	#coq-CurryHoward-Q_3a_20
ref	0	implies_elim	#coq-CurryHoward-Implicational_2e_implies_elim
ref	0	atom	#coq-CurryHoward-Implicational_2e_atom
ref	0	axiom	#coq-CurryHoward-Implicational_2e_axiom
ref	0	axiom	#coq-CurryHoward-Implicational_2e_axiom
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
ref	0	In	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#In
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
def	0	in_assumptions	coq-CurryHoward-Implicational_2e_in_assumptions
ref	0	provable	#coq-CurryHoward-Implicational_2e_provable
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	atom	#coq-CurryHoward-Implicational_2e_atom
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	atom	#coq-CurryHoward-Implicational_2e_atom
def	0	not_in_assumptions	coq-CurryHoward-Implicational_2e_not_in_assumptions
ref	0	provable	#coq-CurryHoward-Implicational_2e_provable
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	atom	#coq-CurryHoward-Implicational_2e_atom
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	atom	#coq-CurryHoward-Implicational_2e_atom
def	0	ex_P_provable'	coq-CurryHoward-Implicational_2e_ex_P_provable_27_
ref	0	provable	#coq-CurryHoward-Implicational_2e_provable
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	ex_P	#coq-CurryHoward-Implicational_2e_ex_P
ref	0	ex_P	#coq-CurryHoward-Implicational_2e_ex_P
ref	0	implies_intro	#coq-CurryHoward-Implicational_2e_implies_intro
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	ex_PQR_provable_rocq	coq-CurryHoward-Implicational_2e_ex_PQR_provable_rocq
def	0	P	coq-CurryHoward-P_3a_21
def	0	Q	coq-CurryHoward-Q_3a_22
def	0	R	coq-CurryHoward-R_3a_23
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-CurryHoward-P_3a_21
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-CurryHoward-Q_3a_22
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-CurryHoward-R_3a_23
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-CurryHoward-P_3a_21
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-CurryHoward-Q_3a_22
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-CurryHoward-P_3a_21
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-CurryHoward-R_3a_23
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	ex_PQR_provable_nd	coq-CurryHoward-Implicational_2e_ex_PQR_provable_nd
ref	0	provable	#coq-CurryHoward-Implicational_2e_provable
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	ex_PQR	#coq-CurryHoward-Implicational_2e_ex_PQR
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
def	0	implies_trans	coq-CurryHoward-Implicational_2e_implies_trans
def	0	P	coq-CurryHoward-P_3a_24
def	0	Q	coq-CurryHoward-Q_3a_25
def	0	R	coq-CurryHoward-R_3a_26
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	provable	#coq-CurryHoward-Implicational_2e_provable
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	implies	#coq-CurryHoward-Implicational_2e_implies
ref	0	implies	#coq-CurryHoward-Implicational_2e_implies
ref	0	atom	#coq-CurryHoward-Implicational_2e_atom
ref	0	P	#coq-CurryHoward-P_3a_24
ref	0	atom	#coq-CurryHoward-Implicational_2e_atom
ref	0	Q	#coq-CurryHoward-Q_3a_25
ref	0	implies	#coq-CurryHoward-Implicational_2e_implies
ref	0	implies	#coq-CurryHoward-Implicational_2e_implies
ref	0	atom	#coq-CurryHoward-Implicational_2e_atom
ref	0	Q	#coq-CurryHoward-Q_3a_25
ref	0	atom	#coq-CurryHoward-Implicational_2e_atom
ref	0	R	#coq-CurryHoward-R_3a_26
ref	0	implies	#coq-CurryHoward-Implicational_2e_implies
ref	0	atom	#coq-CurryHoward-Implicational_2e_atom
ref	0	P	#coq-CurryHoward-P_3a_24
ref	0	atom	#coq-CurryHoward-Implicational_2e_atom
ref	0	R	#coq-CurryHoward-R_3a_26
def	0	exfalso_quodlibet	coq-CurryHoward-Implicational_2e_exfalso_quodlibet
def	0	P	coq-CurryHoward-P_3a_27
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	provable	#coq-CurryHoward-Implicational_2e_provable
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	implies	#coq-CurryHoward-Implicational_2e_implies
ref	0	false	#coq-CurryHoward-Implicational_2e_false
ref	0	atom	#coq-CurryHoward-Implicational_2e_atom
ref	0	P	#coq-CurryHoward-P_3a_27
def	0	contrapositive	coq-CurryHoward-Implicational_2e_contrapositive
def	0	P	coq-CurryHoward-P_3a_28
def	0	Q	coq-CurryHoward-Q_3a_29
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	provable	#coq-CurryHoward-Implicational_2e_provable
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	implies	#coq-CurryHoward-Implicational_2e_implies
ref	0	implies	#coq-CurryHoward-Implicational_2e_implies
ref	0	atom	#coq-CurryHoward-Implicational_2e_atom
ref	0	P	#coq-CurryHoward-P_3a_28
ref	0	atom	#coq-CurryHoward-Implicational_2e_atom
ref	0	Q	#coq-CurryHoward-Q_3a_29
ref	0	implies	#coq-CurryHoward-Implicational_2e_implies
ref	0	not	#coq-CurryHoward-Implicational_2e_not
ref	0	atom	#coq-CurryHoward-Implicational_2e_atom
ref	0	Q	#coq-CurryHoward-Q_3a_29
ref	0	not	#coq-CurryHoward-Implicational_2e_not
ref	0	atom	#coq-CurryHoward-Implicational_2e_atom
ref	0	P	#coq-CurryHoward-P_3a_28
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	type	coq-CurryHoward-Implicational_2e_type
def	0	tvar	coq-CurryHoward-Implicational_2e_tvar
def	0	id	coq-CurryHoward-id_3a_32
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
def	0	arrow	coq-CurryHoward-Implicational_2e_arrow
def	0	t₁	coq-CurryHoward-t1_3a_33
def	0	t₂	coq-CurryHoward-t2_3a_34
ref	0	type	@CurryHoward
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	expr	coq-CurryHoward-Implicational_2e_expr
def	0	var	coq-CurryHoward-Implicational_2e_var
def	0	id	coq-CurryHoward-id_3a_37
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
def	0	abs	coq-CurryHoward-Implicational_2e_abs
def	0	id	coq-CurryHoward-id_3a_38
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
def	0	t	coq-CurryHoward-t_3a_39
ref	0	type	#coq-CurryHoward-Implicational_2e_type
def	0	e	coq-CurryHoward-e_3a_40
ref	0	expr	@CurryHoward
def	0	app	coq-CurryHoward-Implicational_2e_app
def	0	e₁	coq-CurryHoward-e1_3a_41
def	0	e₂	coq-CurryHoward-e2_3a_42
ref	0	expr	@CurryHoward
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
def	0	e_I	coq-CurryHoward-Implicational_2e_e_I
ref	0	expr	#coq-CurryHoward-Implicational_2e_expr
ref	0	abs	#coq-CurryHoward-Implicational_2e_abs
ref	0	tvar	#coq-CurryHoward-Implicational_2e_tvar
ref	0	var	#coq-CurryHoward-Implicational_2e_var
def	0	e_K	coq-CurryHoward-Implicational_2e_e_K
ref	0	expr	#coq-CurryHoward-Implicational_2e_expr
ref	0	abs	#coq-CurryHoward-Implicational_2e_abs
ref	0	tvar	#coq-CurryHoward-Implicational_2e_tvar
ref	0	abs	#coq-CurryHoward-Implicational_2e_abs
ref	0	tvar	#coq-CurryHoward-Implicational_2e_tvar
ref	0	var	#coq-CurryHoward-Implicational_2e_var
def	0	e_S	coq-CurryHoward-Implicational_2e_e_S
ref	0	expr	#coq-CurryHoward-Implicational_2e_expr
ref	0	abs	#coq-CurryHoward-Implicational_2e_abs
ref	0	arrow	#coq-CurryHoward-Implicational_2e_arrow
ref	0	tvar	#coq-CurryHoward-Implicational_2e_tvar
ref	0	arrow	#coq-CurryHoward-Implicational_2e_arrow
ref	0	tvar	#coq-CurryHoward-Implicational_2e_tvar
ref	0	tvar	#coq-CurryHoward-Implicational_2e_tvar
ref	0	abs	#coq-CurryHoward-Implicational_2e_abs
ref	0	arrow	#coq-CurryHoward-Implicational_2e_arrow
ref	0	tvar	#coq-CurryHoward-Implicational_2e_tvar
ref	0	tvar	#coq-CurryHoward-Implicational_2e_tvar
ref	0	abs	#coq-CurryHoward-Implicational_2e_abs
ref	0	tvar	#coq-CurryHoward-Implicational_2e_tvar
ref	0	app	#coq-CurryHoward-Implicational_2e_app
ref	0	app	#coq-CurryHoward-Implicational_2e_app
ref	0	var	#coq-CurryHoward-Implicational_2e_var
ref	0	var	#coq-CurryHoward-Implicational_2e_var
ref	0	app	#coq-CurryHoward-Implicational_2e_app
ref	0	var	#coq-CurryHoward-Implicational_2e_var
ref	0	var	#coq-CurryHoward-Implicational_2e_var
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
def	0	tenv	coq-CurryHoward-Implicational_2e_tenv
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	type	#coq-CurryHoward-Implicational_2e_type
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
def	0	hastype	coq-CurryHoward-Implicational_2e_hastype
ref	0	tenv	#coq-CurryHoward-Implicational_2e_tenv
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	expr	#coq-CurryHoward-Implicational_2e_expr
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	type	#coq-CurryHoward-Implicational_2e_type
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	t_var	coq-CurryHoward-Implicational_2e_t_var
def	0	E	coq-CurryHoward-E_3a_45
def	0	x	coq-CurryHoward-x_3a_46
def	0	t	coq-CurryHoward-t_3a_47
ref	0	In	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#In
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	x	#coq-CurryHoward-x_3a_46
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	t	#coq-CurryHoward-t_3a_47
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	E	#coq-CurryHoward-E_3a_45
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hastype	@CurryHoward
ref	0	E	#coq-CurryHoward-E_3a_45
ref	0	var	#coq-CurryHoward-Implicational_2e_var
ref	0	x	#coq-CurryHoward-x_3a_46
ref	0	t	#coq-CurryHoward-t_3a_47
def	0	t_abs	coq-CurryHoward-Implicational_2e_t_abs
def	0	E	coq-CurryHoward-E_3a_48
def	0	x	coq-CurryHoward-x_3a_49
def	0	t₁	coq-CurryHoward-t1_3a_50
def	0	e	coq-CurryHoward-e_3a_51
def	0	t₂	coq-CurryHoward-t2_3a_52
ref	0	hastype	@CurryHoward
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	x	#coq-CurryHoward-x_3a_49
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	t₁	#coq-CurryHoward-t1_3a_50
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	E	#coq-CurryHoward-E_3a_48
ref	0	e	#coq-CurryHoward-e_3a_51
ref	0	t₂	#coq-CurryHoward-t2_3a_52
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hastype	@CurryHoward
ref	0	E	#coq-CurryHoward-E_3a_48
ref	0	abs	#coq-CurryHoward-Implicational_2e_abs
ref	0	x	#coq-CurryHoward-x_3a_49
ref	0	t₁	#coq-CurryHoward-t1_3a_50
ref	0	e	#coq-CurryHoward-e_3a_51
ref	0	arrow	#coq-CurryHoward-Implicational_2e_arrow
ref	0	t₁	#coq-CurryHoward-t1_3a_50
ref	0	t₂	#coq-CurryHoward-t2_3a_52
def	0	t_app	coq-CurryHoward-Implicational_2e_t_app
def	0	E	coq-CurryHoward-E_3a_53
def	0	e₁	coq-CurryHoward-e1_3a_54
def	0	t₁	coq-CurryHoward-t1_3a_55
def	0	t₂	coq-CurryHoward-t2_3a_56
def	0	e₂	coq-CurryHoward-e2_3a_57
ref	0	hastype	@CurryHoward
ref	0	E	#coq-CurryHoward-E_3a_53
ref	0	e₁	#coq-CurryHoward-e1_3a_54
ref	0	arrow	#coq-CurryHoward-Implicational_2e_arrow
ref	0	t₁	#coq-CurryHoward-t1_3a_55
ref	0	t₂	#coq-CurryHoward-t2_3a_56
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hastype	@CurryHoward
ref	0	E	#coq-CurryHoward-E_3a_53
ref	0	e₂	#coq-CurryHoward-e2_3a_57
ref	0	t₁	#coq-CurryHoward-t1_3a_55
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hastype	@CurryHoward
ref	0	E	#coq-CurryHoward-E_3a_53
ref	0	app	#coq-CurryHoward-Implicational_2e_app
ref	0	e₁	#coq-CurryHoward-e1_3a_54
ref	0	e₂	#coq-CurryHoward-e2_3a_57
ref	0	t₂	#coq-CurryHoward-t2_3a_56
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
def	0	e_I_typable	coq-CurryHoward-Implicational_2e_e_I_typable
ref	0	hastype	#coq-CurryHoward-Implicational_2e_hastype
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	e_I	#coq-CurryHoward-Implicational_2e_e_I
ref	0	arrow	#coq-CurryHoward-Implicational_2e_arrow
ref	0	tvar	#coq-CurryHoward-Implicational_2e_tvar
ref	0	tvar	#coq-CurryHoward-Implicational_2e_tvar
ref	0	e_I	#coq-CurryHoward-Implicational_2e_e_I
ref	0	t_abs	#coq-CurryHoward-Implicational_2e_t_abs
def	0	e_K_typable	coq-CurryHoward-Implicational_2e_e_K_typable
ref	0	hastype	#coq-CurryHoward-Implicational_2e_hastype
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	e_K	#coq-CurryHoward-Implicational_2e_e_K
ref	0	arrow	#coq-CurryHoward-Implicational_2e_arrow
ref	0	tvar	#coq-CurryHoward-Implicational_2e_tvar
ref	0	arrow	#coq-CurryHoward-Implicational_2e_arrow
ref	0	tvar	#coq-CurryHoward-Implicational_2e_tvar
ref	0	tvar	#coq-CurryHoward-Implicational_2e_tvar
ref	0	e_K	#coq-CurryHoward-Implicational_2e_e_K
ref	0	t_abs	#coq-CurryHoward-Implicational_2e_t_abs
ref	0	t_abs	#coq-CurryHoward-Implicational_2e_t_abs
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
def	0	e_S_typable	coq-CurryHoward-Implicational_2e_e_S_typable
ref	0	hastype	#coq-CurryHoward-Implicational_2e_hastype
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	e_S	#coq-CurryHoward-Implicational_2e_e_S
ref	0	arrow	#coq-CurryHoward-Implicational_2e_arrow
ref	0	arrow	#coq-CurryHoward-Implicational_2e_arrow
ref	0	tvar	#coq-CurryHoward-Implicational_2e_tvar
ref	0	arrow	#coq-CurryHoward-Implicational_2e_arrow
ref	0	tvar	#coq-CurryHoward-Implicational_2e_tvar
ref	0	tvar	#coq-CurryHoward-Implicational_2e_tvar
ref	0	arrow	#coq-CurryHoward-Implicational_2e_arrow
ref	0	arrow	#coq-CurryHoward-Implicational_2e_arrow
ref	0	tvar	#coq-CurryHoward-Implicational_2e_tvar
ref	0	tvar	#coq-CurryHoward-Implicational_2e_tvar
ref	0	arrow	#coq-CurryHoward-Implicational_2e_arrow
ref	0	tvar	#coq-CurryHoward-Implicational_2e_tvar
ref	0	tvar	#coq-CurryHoward-Implicational_2e_tvar
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
def	0	prog_B	coq-CurryHoward-Implicational_2e_prog_B
ref	0	abs	#coq-CurryHoward-Implicational_2e_abs
ref	0	arrow	#coq-CurryHoward-Implicational_2e_arrow
ref	0	tvar	#coq-CurryHoward-Implicational_2e_tvar
ref	0	tvar	#coq-CurryHoward-Implicational_2e_tvar
ref	0	abs	#coq-CurryHoward-Implicational_2e_abs
ref	0	arrow	#coq-CurryHoward-Implicational_2e_arrow
ref	0	tvar	#coq-CurryHoward-Implicational_2e_tvar
ref	0	tvar	#coq-CurryHoward-Implicational_2e_tvar
ref	0	abs	#coq-CurryHoward-Implicational_2e_abs
ref	0	tvar	#coq-CurryHoward-Implicational_2e_tvar
ref	0	app	#coq-CurryHoward-Implicational_2e_app
ref	0	var	#coq-CurryHoward-Implicational_2e_var
ref	0	app	#coq-CurryHoward-Implicational_2e_app
ref	0	var	#coq-CurryHoward-Implicational_2e_var
ref	0	var	#coq-CurryHoward-Implicational_2e_var
def	0	prog_B_typable	coq-CurryHoward-Implicational_2e_prog_B_typable
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	T	coq-CurryHoward-T_3a_58
ref	0	type	#coq-CurryHoward-Implicational_2e_type
ref	0	),	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	hastype	#coq-CurryHoward-Implicational_2e_hastype
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	prog_B	#coq-CurryHoward-Implicational_2e_prog_B
ref	0	T	#coq-CurryHoward-T_3a_58
def	0	prog_C	coq-CurryHoward-Implicational_2e_prog_C
ref	0	abs	#coq-CurryHoward-Implicational_2e_abs
ref	0	arrow	#coq-CurryHoward-Implicational_2e_arrow
ref	0	tvar	#coq-CurryHoward-Implicational_2e_tvar
ref	0	arrow	#coq-CurryHoward-Implicational_2e_arrow
ref	0	tvar	#coq-CurryHoward-Implicational_2e_tvar
ref	0	tvar	#coq-CurryHoward-Implicational_2e_tvar
ref	0	abs	#coq-CurryHoward-Implicational_2e_abs
ref	0	tvar	#coq-CurryHoward-Implicational_2e_tvar
ref	0	abs	#coq-CurryHoward-Implicational_2e_abs
ref	0	tvar	#coq-CurryHoward-Implicational_2e_tvar
ref	0	app	#coq-CurryHoward-Implicational_2e_app
ref	0	app	#coq-CurryHoward-Implicational_2e_app
ref	0	var	#coq-CurryHoward-Implicational_2e_var
ref	0	var	#coq-CurryHoward-Implicational_2e_var
ref	0	var	#coq-CurryHoward-Implicational_2e_var
def	0	prog_C_typable	coq-CurryHoward-Implicational_2e_prog_C_typable
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	T	coq-CurryHoward-T_3a_59
ref	0	type	#coq-CurryHoward-Implicational_2e_type
ref	0	),	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	hastype	#coq-CurryHoward-Implicational_2e_hastype
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	prog_C	#coq-CurryHoward-Implicational_2e_prog_C
ref	0	T	#coq-CurryHoward-T_3a_59
def	0	prog_W_type	coq-CurryHoward-Implicational_2e_prog_W_type
ref	0	arrow	#coq-CurryHoward-Implicational_2e_arrow
ref	0	arrow	#coq-CurryHoward-Implicational_2e_arrow
ref	0	tvar	#coq-CurryHoward-Implicational_2e_tvar
ref	0	arrow	#coq-CurryHoward-Implicational_2e_arrow
ref	0	tvar	#coq-CurryHoward-Implicational_2e_tvar
ref	0	tvar	#coq-CurryHoward-Implicational_2e_tvar
ref	0	arrow	#coq-CurryHoward-Implicational_2e_arrow
ref	0	tvar	#coq-CurryHoward-Implicational_2e_tvar
ref	0	tvar	#coq-CurryHoward-Implicational_2e_tvar
def	0	prog_W_typable	coq-CurryHoward-Implicational_2e_prog_W_typable
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	e	coq-CurryHoward-e_3a_60
ref	0	expr	#coq-CurryHoward-Implicational_2e_expr
ref	0	),	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	hastype	#coq-CurryHoward-Implicational_2e_hastype
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	e	#coq-CurryHoward-e_3a_60
ref	0	prog_W_type	#coq-CurryHoward-Implicational_2e_prog_W_type
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
def	0	proposition_of_type	coq-CurryHoward-Implicational_2e_proposition_of_type
def	0	t	coq-CurryHoward-t_3a_61
ref	0	type	#coq-CurryHoward-Implicational_2e_type
ref	0	proposition	#coq-CurryHoward-Implicational_2e_proposition
ref	0	t	#coq-CurryHoward-t_3a_61
ref	0	tvar	#coq-CurryHoward-Implicational_2e_tvar
ref	0	atom	#coq-CurryHoward-Implicational_2e_atom
ref	0	arrow	#coq-CurryHoward-Implicational_2e_arrow
ref	0	implies	#coq-CurryHoward-Implicational_2e_implies
ref	0	proposition_of_type	@CurryHoward
ref	0	proposition_of_type	@CurryHoward
def	0	pot_XY	coq-CurryHoward-Implicational_2e_pot_XY
ref	0	proposition_of_type	#coq-CurryHoward-Implicational_2e_proposition_of_type
ref	0	arrow	#coq-CurryHoward-Implicational_2e_arrow
ref	0	tvar	#coq-CurryHoward-Implicational_2e_tvar
ref	0	arrow	#coq-CurryHoward-Implicational_2e_arrow
ref	0	tvar	#coq-CurryHoward-Implicational_2e_tvar
ref	0	tvar	#coq-CurryHoward-Implicational_2e_tvar
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	implies	#coq-CurryHoward-Implicational_2e_implies
ref	0	atom	#coq-CurryHoward-Implicational_2e_atom
ref	0	implies	#coq-CurryHoward-Implicational_2e_implies
ref	0	atom	#coq-CurryHoward-Implicational_2e_atom
ref	0	atom	#coq-CurryHoward-Implicational_2e_atom
ref	2	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
def	0	assumptions_of_tenv	coq-CurryHoward-Implicational_2e_assumptions_of_tenv
def	0	E	coq-CurryHoward-E_3a_64
ref	0	tenv	#coq-CurryHoward-Implicational_2e_tenv
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	proposition	#coq-CurryHoward-Implicational_2e_proposition
ref	0	map	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#map
ref	0	proposition_of_type	#coq-CurryHoward-Implicational_2e_proposition_of_type
ref	0	map	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#map
ref	0	snd	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#snd
ref	0	E	#coq-CurryHoward-E_3a_64
def	0	aot_XY	coq-CurryHoward-Implicational_2e_aot_XY
ref	0	assumptions_of_tenv	#coq-CurryHoward-Implicational_2e_assumptions_of_tenv
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	tvar	#coq-CurryHoward-Implicational_2e_tvar
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	tvar	#coq-CurryHoward-Implicational_2e_tvar
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	atom	#coq-CurryHoward-Implicational_2e_atom
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	atom	#coq-CurryHoward-Implicational_2e_atom
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
"#

/-- Links of the Coq block `(links := 22)`. -/
def b22 : String := r#"
def	0	in_snd	coq-CurryHoward-Implicational_2e_in_snd
def	0	X	coq-CurryHoward-X_3a_65
def	0	Y	coq-CurryHoward-Y_3a_66
def	0	Z	coq-CurryHoward-Z_3a_67
def	0	x	coq-CurryHoward-x_3a_68
ref	0	X	#coq-CurryHoward-X_3a_65
def	0	y	coq-CurryHoward-y_3a_69
ref	0	Y	#coq-CurryHoward-Y_3a_66
def	0	f	coq-CurryHoward-f_3a_70
ref	0	Y	#coq-CurryHoward-Y_3a_66
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Z	#coq-CurryHoward-Z_3a_67
def	0	l	coq-CurryHoward-l_3a_71
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	X	#coq-CurryHoward-X_3a_65
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	Y	#coq-CurryHoward-Y_3a_66
ref	0	In	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#In
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	x	#coq-CurryHoward-x_3a_68
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	y	#coq-CurryHoward-y_3a_69
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	l	#coq-CurryHoward-l_3a_71
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	In	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#In
ref	0	f	#coq-CurryHoward-f_3a_70
ref	0	y	#coq-CurryHoward-y_3a_69
ref	0	map	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#map
ref	0	f	#coq-CurryHoward-f_3a_70
ref	0	map	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#map
ref	0	snd	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#snd
ref	0	l	#coq-CurryHoward-l_3a_71
"#

/-- Links of the Coq block `(links := 23)`. -/
def b23 : String := r#"
def	0	curry_howard	coq-CurryHoward-Implicational_2e_curry_howard
def	0	E	coq-CurryHoward-E_3a_72
def	0	e	coq-CurryHoward-e_3a_73
def	0	t	coq-CurryHoward-t_3a_74
ref	0	hastype	#coq-CurryHoward-Implicational_2e_hastype
ref	0	E	#coq-CurryHoward-E_3a_72
ref	0	e	#coq-CurryHoward-e_3a_73
ref	0	t	#coq-CurryHoward-t_3a_74
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	provable	#coq-CurryHoward-Implicational_2e_provable
ref	0	assumptions_of_tenv	#coq-CurryHoward-Implicational_2e_assumptions_of_tenv
ref	0	E	#coq-CurryHoward-E_3a_72
ref	0	proposition_of_type	#coq-CurryHoward-Implicational_2e_proposition_of_type
ref	0	t	#coq-CurryHoward-t_3a_74
"#

/-- Links of the Coq block `(links := 24)`. -/
def b24 : String := r#"
ref	0	Implicational	#coq-CurryHoward-Implicational
"#

/-- Links of the Coq block `(links := 25)`. -/
def b25 : String := r#"
def	0	Propositional	coq-CurryHoward-Propositional
"#

/-- Links of the Coq block `(links := 26)`. -/
def b26 : String := r#"
def	0	proposition	coq-CurryHoward-Propositional_2e_proposition
def	0	atom	coq-CurryHoward-Propositional_2e_atom
def	0	id	coq-CurryHoward-id_3a_77
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
def	0	implies	coq-CurryHoward-Propositional_2e_implies
def	0	p	coq-CurryHoward-p_3a_78
def	0	q	coq-CurryHoward-q_3a_79
ref	0	proposition	@CurryHoward
def	0	and	coq-CurryHoward-Propositional_2e_and
def	0	p	coq-CurryHoward-p_3a_80
def	0	q	coq-CurryHoward-q_3a_81
ref	0	proposition	@CurryHoward
def	0	or	coq-CurryHoward-Propositional_2e_or
def	0	p	coq-CurryHoward-p_3a_82
def	0	q	coq-CurryHoward-q_3a_83
ref	0	proposition	@CurryHoward
def	0	false	coq-CurryHoward-Propositional_2e_false
def	0	not	coq-CurryHoward-Propositional_2e_not
def	0	f	coq-CurryHoward-f_3a_84
ref	0	proposition	#coq-CurryHoward-Propositional_2e_proposition
ref	0	proposition	#coq-CurryHoward-Propositional_2e_proposition
ref	0	implies	#coq-CurryHoward-Propositional_2e_implies
ref	0	f	#coq-CurryHoward-f_3a_84
ref	0	false	#coq-CurryHoward-Propositional_2e_false
def	0	true	coq-CurryHoward-Propositional_2e_true
ref	0	proposition	#coq-CurryHoward-Propositional_2e_proposition
ref	0	implies	#coq-CurryHoward-Propositional_2e_implies
ref	0	false	#coq-CurryHoward-Propositional_2e_false
ref	0	false	#coq-CurryHoward-Propositional_2e_false
def	0	iff	coq-CurryHoward-Propositional_2e_iff
def	0	p	coq-CurryHoward-p_3a_85
def	0	q	coq-CurryHoward-q_3a_86
ref	0	proposition	#coq-CurryHoward-Propositional_2e_proposition
ref	0	and	#coq-CurryHoward-Propositional_2e_and
ref	0	implies	#coq-CurryHoward-Propositional_2e_implies
ref	0	p	#coq-CurryHoward-p_3a_85
ref	0	q	#coq-CurryHoward-q_3a_86
ref	0	implies	#coq-CurryHoward-Propositional_2e_implies
ref	0	q	#coq-CurryHoward-q_3a_86
ref	0	p	#coq-CurryHoward-p_3a_85
"#

/-- Links of the Coq block `(links := 27)`. -/
def b27 : String := r#"
def	0	provable	coq-CurryHoward-Propositional_2e_provable
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	proposition	#coq-CurryHoward-Propositional_2e_proposition
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	proposition	#coq-CurryHoward-Propositional_2e_proposition
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	axiom	coq-CurryHoward-Propositional_2e_axiom
def	0	A	coq-CurryHoward-A_3a_89
def	0	p	coq-CurryHoward-p_3a_90
ref	0	In	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#In
ref	0	p	#coq-CurryHoward-p_3a_90
ref	0	A	#coq-CurryHoward-A_3a_89
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	provable	@CurryHoward
ref	0	A	#coq-CurryHoward-A_3a_89
ref	0	p	#coq-CurryHoward-p_3a_90
def	0	implies_intro	coq-CurryHoward-Propositional_2e_implies_intro
def	0	A	coq-CurryHoward-A_3a_91
def	0	p	coq-CurryHoward-p_3a_92
def	0	q	coq-CurryHoward-q_3a_93
ref	0	provable	@CurryHoward
ref	0	p	#coq-CurryHoward-p_3a_92
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	A	#coq-CurryHoward-A_3a_91
ref	0	q	#coq-CurryHoward-q_3a_93
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	provable	@CurryHoward
ref	0	A	#coq-CurryHoward-A_3a_91
ref	0	implies	#coq-CurryHoward-Propositional_2e_implies
ref	0	p	#coq-CurryHoward-p_3a_92
ref	0	q	#coq-CurryHoward-q_3a_93
def	0	implies_elim	coq-CurryHoward-Propositional_2e_implies_elim
def	0	A	coq-CurryHoward-A_3a_94
def	0	p	coq-CurryHoward-p_3a_95
def	0	q	coq-CurryHoward-q_3a_96
ref	0	provable	@CurryHoward
ref	0	A	#coq-CurryHoward-A_3a_94
ref	0	implies	#coq-CurryHoward-Propositional_2e_implies
ref	0	p	#coq-CurryHoward-p_3a_95
ref	0	q	#coq-CurryHoward-q_3a_96
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	provable	@CurryHoward
ref	0	A	#coq-CurryHoward-A_3a_94
ref	0	p	#coq-CurryHoward-p_3a_95
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	provable	@CurryHoward
ref	0	A	#coq-CurryHoward-A_3a_94
ref	0	q	#coq-CurryHoward-q_3a_96
def	0	false_elim	coq-CurryHoward-Propositional_2e_false_elim
def	0	A	coq-CurryHoward-A_3a_97
def	0	p	coq-CurryHoward-p_3a_98
ref	0	provable	@CurryHoward
ref	0	A	#coq-CurryHoward-A_3a_97
ref	0	false	#coq-CurryHoward-Propositional_2e_false
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	provable	@CurryHoward
ref	0	A	#coq-CurryHoward-A_3a_97
ref	0	p	#coq-CurryHoward-p_3a_98
def	0	and_intro	coq-CurryHoward-Propositional_2e_and_intro
def	0	A	coq-CurryHoward-A_3a_99
def	0	p	coq-CurryHoward-p_3a_100
def	0	q	coq-CurryHoward-q_3a_101
ref	0	provable	@CurryHoward
ref	0	A	#coq-CurryHoward-A_3a_99
ref	0	p	#coq-CurryHoward-p_3a_100
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	provable	@CurryHoward
ref	0	A	#coq-CurryHoward-A_3a_99
ref	0	q	#coq-CurryHoward-q_3a_101
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	provable	@CurryHoward
ref	0	A	#coq-CurryHoward-A_3a_99
ref	0	and	#coq-CurryHoward-Propositional_2e_and
ref	0	p	#coq-CurryHoward-p_3a_100
ref	0	q	#coq-CurryHoward-q_3a_101
def	0	and_elim_L	coq-CurryHoward-Propositional_2e_and_elim_L
def	0	A	coq-CurryHoward-A_3a_102
def	0	p	coq-CurryHoward-p_3a_103
def	0	q	coq-CurryHoward-q_3a_104
ref	0	provable	@CurryHoward
ref	0	A	#coq-CurryHoward-A_3a_102
ref	0	and	#coq-CurryHoward-Propositional_2e_and
ref	0	p	#coq-CurryHoward-p_3a_103
ref	0	q	#coq-CurryHoward-q_3a_104
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	provable	@CurryHoward
ref	0	A	#coq-CurryHoward-A_3a_102
ref	0	p	#coq-CurryHoward-p_3a_103
def	0	and_elim_R	coq-CurryHoward-Propositional_2e_and_elim_R
def	0	A	coq-CurryHoward-A_3a_105
def	0	p	coq-CurryHoward-p_3a_106
def	0	q	coq-CurryHoward-q_3a_107
ref	0	provable	@CurryHoward
ref	0	A	#coq-CurryHoward-A_3a_105
ref	0	and	#coq-CurryHoward-Propositional_2e_and
ref	0	p	#coq-CurryHoward-p_3a_106
ref	0	q	#coq-CurryHoward-q_3a_107
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	provable	@CurryHoward
ref	0	A	#coq-CurryHoward-A_3a_105
ref	0	q	#coq-CurryHoward-q_3a_107
def	0	or_intro_L	coq-CurryHoward-Propositional_2e_or_intro_L
def	0	A	coq-CurryHoward-A_3a_108
def	0	p	coq-CurryHoward-p_3a_109
def	0	q	coq-CurryHoward-q_3a_110
ref	0	provable	@CurryHoward
ref	0	A	#coq-CurryHoward-A_3a_108
ref	0	p	#coq-CurryHoward-p_3a_109
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	provable	@CurryHoward
ref	0	A	#coq-CurryHoward-A_3a_108
ref	0	or	#coq-CurryHoward-Propositional_2e_or
ref	0	p	#coq-CurryHoward-p_3a_109
ref	0	q	#coq-CurryHoward-q_3a_110
def	0	or_intro_R	coq-CurryHoward-Propositional_2e_or_intro_R
def	0	A	coq-CurryHoward-A_3a_111
def	0	p	coq-CurryHoward-p_3a_112
def	0	q	coq-CurryHoward-q_3a_113
ref	0	provable	@CurryHoward
ref	0	A	#coq-CurryHoward-A_3a_111
ref	0	q	#coq-CurryHoward-q_3a_113
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	provable	@CurryHoward
ref	0	A	#coq-CurryHoward-A_3a_111
ref	0	or	#coq-CurryHoward-Propositional_2e_or
ref	0	p	#coq-CurryHoward-p_3a_112
ref	0	q	#coq-CurryHoward-q_3a_113
def	0	or_elim	coq-CurryHoward-Propositional_2e_or_elim
def	0	A	coq-CurryHoward-A_3a_114
def	0	p	coq-CurryHoward-p_3a_115
def	0	q	coq-CurryHoward-q_3a_116
def	0	r	coq-CurryHoward-r_3a_117
ref	0	provable	@CurryHoward
ref	0	p	#coq-CurryHoward-p_3a_115
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	A	#coq-CurryHoward-A_3a_114
ref	0	r	#coq-CurryHoward-r_3a_117
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	provable	@CurryHoward
ref	0	q	#coq-CurryHoward-q_3a_116
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	A	#coq-CurryHoward-A_3a_114
ref	0	r	#coq-CurryHoward-r_3a_117
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	provable	@CurryHoward
ref	0	A	#coq-CurryHoward-A_3a_114
ref	0	or	#coq-CurryHoward-Propositional_2e_or
ref	0	p	#coq-CurryHoward-p_3a_115
ref	0	q	#coq-CurryHoward-q_3a_116
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	provable	@CurryHoward
ref	0	A	#coq-CurryHoward-A_3a_114
ref	0	r	#coq-CurryHoward-r_3a_117
ref	0	In	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#In
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
"#

/-- Links of the Coq block `(links := 28)`. -/
def b28 : String := r#"
def	0	false_iff_inconsistency	coq-CurryHoward-Propositional_2e_false_iff_inconsistency
def	0	p	coq-CurryHoward-p_3a_118
ref	0	proposition	#coq-CurryHoward-Propositional_2e_proposition
ref	0	provable	#coq-CurryHoward-Propositional_2e_provable
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	iff	#coq-CurryHoward-Propositional_2e_iff
ref	0	false	#coq-CurryHoward-Propositional_2e_false
ref	0	and	#coq-CurryHoward-Propositional_2e_and
ref	0	p	#coq-CurryHoward-p_3a_118
ref	0	not	#coq-CurryHoward-Propositional_2e_not
ref	0	p	#coq-CurryHoward-p_3a_118
"#

/-- Links of the Coq block `(links := 29)`. -/
def b29 : String := r#"
def	0	and_comm	coq-CurryHoward-Propositional_2e_and_comm
def	0	p	coq-CurryHoward-p_3a_119
def	0	q	coq-CurryHoward-q_3a_120
ref	0	proposition	#coq-CurryHoward-Propositional_2e_proposition
ref	0	provable	#coq-CurryHoward-Propositional_2e_provable
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	iff	#coq-CurryHoward-Propositional_2e_iff
ref	0	and	#coq-CurryHoward-Propositional_2e_and
ref	0	p	#coq-CurryHoward-p_3a_119
ref	0	q	#coq-CurryHoward-q_3a_120
ref	0	and	#coq-CurryHoward-Propositional_2e_and
ref	0	q	#coq-CurryHoward-q_3a_120
ref	0	p	#coq-CurryHoward-p_3a_119
"#

/-- Links of the Coq block `(links := 30)`. -/
def b30 : String := r#"
def	0	or_comm	coq-CurryHoward-Propositional_2e_or_comm
def	0	p	coq-CurryHoward-p_3a_121
def	0	q	coq-CurryHoward-q_3a_122
ref	0	proposition	#coq-CurryHoward-Propositional_2e_proposition
ref	0	provable	#coq-CurryHoward-Propositional_2e_provable
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	iff	#coq-CurryHoward-Propositional_2e_iff
ref	0	or	#coq-CurryHoward-Propositional_2e_or
ref	0	p	#coq-CurryHoward-p_3a_121
ref	0	q	#coq-CurryHoward-q_3a_122
ref	0	or	#coq-CurryHoward-Propositional_2e_or
ref	0	q	#coq-CurryHoward-q_3a_122
ref	0	p	#coq-CurryHoward-p_3a_121
"#

/-- Links of the Coq block `(links := 31)`. -/
def b31 : String := r#"
def	0	and_distr_or	coq-CurryHoward-Propositional_2e_and_distr_or
def	0	p	coq-CurryHoward-p_3a_123
def	0	q	coq-CurryHoward-q_3a_124
def	0	r	coq-CurryHoward-r_3a_125
ref	0	proposition	#coq-CurryHoward-Propositional_2e_proposition
ref	0	provable	#coq-CurryHoward-Propositional_2e_provable
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	iff	#coq-CurryHoward-Propositional_2e_iff
ref	0	and	#coq-CurryHoward-Propositional_2e_and
ref	0	p	#coq-CurryHoward-p_3a_123
ref	0	or	#coq-CurryHoward-Propositional_2e_or
ref	0	q	#coq-CurryHoward-q_3a_124
ref	0	r	#coq-CurryHoward-r_3a_125
ref	0	or	#coq-CurryHoward-Propositional_2e_or
ref	0	and	#coq-CurryHoward-Propositional_2e_and
ref	0	p	#coq-CurryHoward-p_3a_123
ref	0	q	#coq-CurryHoward-q_3a_124
ref	0	and	#coq-CurryHoward-Propositional_2e_and
ref	0	p	#coq-CurryHoward-p_3a_123
ref	0	r	#coq-CurryHoward-r_3a_125
"#

/-- Links of the Coq block `(links := 32)`. -/
def b32 : String := r#"
def	0	or_distr_and	coq-CurryHoward-Propositional_2e_or_distr_and
def	0	p	coq-CurryHoward-p_3a_126
def	0	q	coq-CurryHoward-q_3a_127
def	0	r	coq-CurryHoward-r_3a_128
ref	0	proposition	#coq-CurryHoward-Propositional_2e_proposition
ref	0	provable	#coq-CurryHoward-Propositional_2e_provable
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	iff	#coq-CurryHoward-Propositional_2e_iff
ref	0	or	#coq-CurryHoward-Propositional_2e_or
ref	0	p	#coq-CurryHoward-p_3a_126
ref	0	and	#coq-CurryHoward-Propositional_2e_and
ref	0	q	#coq-CurryHoward-q_3a_127
ref	0	r	#coq-CurryHoward-r_3a_128
ref	0	and	#coq-CurryHoward-Propositional_2e_and
ref	0	or	#coq-CurryHoward-Propositional_2e_or
ref	0	p	#coq-CurryHoward-p_3a_126
ref	0	q	#coq-CurryHoward-q_3a_127
ref	0	or	#coq-CurryHoward-Propositional_2e_or
ref	0	p	#coq-CurryHoward-p_3a_126
ref	0	r	#coq-CurryHoward-r_3a_128
"#

/-- Links of the Coq block `(links := 33)`. -/
def b33 : String := r#"
def	0	type	coq-CurryHoward-Propositional_2e_type
def	0	tvar	coq-CurryHoward-Propositional_2e_tvar
def	0	id	coq-CurryHoward-id_3a_131
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
def	0	arrow	coq-CurryHoward-Propositional_2e_arrow
def	0	t₁	coq-CurryHoward-t1_3a_132
def	0	t₂	coq-CurryHoward-t2_3a_133
ref	0	type	@CurryHoward
def	0	product	coq-CurryHoward-Propositional_2e_product
def	0	t₁	coq-CurryHoward-t1_3a_134
def	0	t₂	coq-CurryHoward-t2_3a_135
ref	0	type	@CurryHoward
def	0	sum	coq-CurryHoward-Propositional_2e_sum
def	0	t₁	coq-CurryHoward-t1_3a_136
def	0	t₂	coq-CurryHoward-t2_3a_137
ref	0	type	@CurryHoward
def	0	empty	coq-CurryHoward-Propositional_2e_empty
def	0	expr	coq-CurryHoward-Propositional_2e_expr
def	0	var	coq-CurryHoward-Propositional_2e_var
def	0	id	coq-CurryHoward-id_3a_140
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
def	0	abs	coq-CurryHoward-Propositional_2e_abs
def	0	id	coq-CurryHoward-id_3a_141
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
def	0	t	coq-CurryHoward-t_3a_142
ref	0	type	#coq-CurryHoward-Propositional_2e_type
def	0	e	coq-CurryHoward-e_3a_143
ref	0	expr	@CurryHoward
def	0	app	coq-CurryHoward-Propositional_2e_app
def	0	e₁	coq-CurryHoward-e1_3a_144
def	0	e₂	coq-CurryHoward-e2_3a_145
ref	0	expr	@CurryHoward
def	0	magic	coq-CurryHoward-Propositional_2e_magic
def	0	t	coq-CurryHoward-t_3a_146
ref	0	type	#coq-CurryHoward-Propositional_2e_type
def	0	e	coq-CurryHoward-e_3a_147
ref	0	expr	@CurryHoward
def	0	pair	coq-CurryHoward-Propositional_2e_pair
def	0	e₁	coq-CurryHoward-e1_3a_148
def	0	e₂	coq-CurryHoward-e2_3a_149
ref	0	expr	@CurryHoward
def	0	fst	coq-CurryHoward-Propositional_2e_fst
def	0	e	coq-CurryHoward-e_3a_150
ref	0	expr	@CurryHoward
def	0	snd	coq-CurryHoward-Propositional_2e_snd
def	0	e	coq-CurryHoward-e_3a_151
ref	0	expr	@CurryHoward
def	0	inl	coq-CurryHoward-Propositional_2e_inl
def	0	e₁	coq-CurryHoward-e1_3a_152
ref	0	expr	@CurryHoward
def	0	inr	coq-CurryHoward-Propositional_2e_inr
def	0	e₂	coq-CurryHoward-e2_3a_153
ref	0	expr	@CurryHoward
def	0	case	coq-CurryHoward-Propositional_2e_case
def	0	e	coq-CurryHoward-e_3a_154
ref	0	expr	@CurryHoward
def	0	id₁	coq-CurryHoward-id1_3a_155
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
def	0	t₁	coq-CurryHoward-t1_3a_156
ref	0	type	#coq-CurryHoward-Propositional_2e_type
def	0	e₁	coq-CurryHoward-e1_3a_157
ref	0	expr	@CurryHoward
def	0	id₂	coq-CurryHoward-id2_3a_158
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
def	0	t₂	coq-CurryHoward-t2_3a_159
ref	0	type	#coq-CurryHoward-Propositional_2e_type
def	0	e₂	coq-CurryHoward-e2_3a_160
ref	0	expr	@CurryHoward
"#

/-- Links of the Coq block `(links := 34)`. -/
def b34 : String := r#"
def	0	tenv	coq-CurryHoward-Propositional_2e_tenv
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	type	#coq-CurryHoward-Propositional_2e_type
def	0	hastype	coq-CurryHoward-Propositional_2e_hastype
ref	0	tenv	#coq-CurryHoward-Propositional_2e_tenv
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	expr	#coq-CurryHoward-Propositional_2e_expr
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	type	#coq-CurryHoward-Propositional_2e_type
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	t_var	coq-CurryHoward-Propositional_2e_t_var
def	0	E	coq-CurryHoward-E_3a_163
def	0	x	coq-CurryHoward-x_3a_164
def	0	t	coq-CurryHoward-t_3a_165
ref	0	In	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#In
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	x	#coq-CurryHoward-x_3a_164
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	t	#coq-CurryHoward-t_3a_165
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	E	#coq-CurryHoward-E_3a_163
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hastype	@CurryHoward
ref	0	E	#coq-CurryHoward-E_3a_163
ref	0	var	#coq-CurryHoward-Propositional_2e_var
ref	0	x	#coq-CurryHoward-x_3a_164
ref	0	t	#coq-CurryHoward-t_3a_165
def	0	t_abs	coq-CurryHoward-Propositional_2e_t_abs
def	0	E	coq-CurryHoward-E_3a_166
def	0	x	coq-CurryHoward-x_3a_167
def	0	t₁	coq-CurryHoward-t1_3a_168
def	0	e	coq-CurryHoward-e_3a_169
def	0	t₂	coq-CurryHoward-t2_3a_170
ref	0	hastype	@CurryHoward
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	x	#coq-CurryHoward-x_3a_167
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	t₁	#coq-CurryHoward-t1_3a_168
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	E	#coq-CurryHoward-E_3a_166
ref	0	e	#coq-CurryHoward-e_3a_169
ref	0	t₂	#coq-CurryHoward-t2_3a_170
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hastype	@CurryHoward
ref	0	E	#coq-CurryHoward-E_3a_166
ref	0	abs	#coq-CurryHoward-Propositional_2e_abs
ref	0	x	#coq-CurryHoward-x_3a_167
ref	0	t₁	#coq-CurryHoward-t1_3a_168
ref	0	e	#coq-CurryHoward-e_3a_169
ref	0	arrow	#coq-CurryHoward-Propositional_2e_arrow
ref	0	t₁	#coq-CurryHoward-t1_3a_168
ref	0	t₂	#coq-CurryHoward-t2_3a_170
def	0	t_app	coq-CurryHoward-Propositional_2e_t_app
def	0	E	coq-CurryHoward-E_3a_171
def	0	e₁	coq-CurryHoward-e1_3a_172
def	0	t₁	coq-CurryHoward-t1_3a_173
def	0	t₂	coq-CurryHoward-t2_3a_174
def	0	e₂	coq-CurryHoward-e2_3a_175
ref	0	hastype	@CurryHoward
ref	0	E	#coq-CurryHoward-E_3a_171
ref	0	e₁	#coq-CurryHoward-e1_3a_172
ref	0	arrow	#coq-CurryHoward-Propositional_2e_arrow
ref	0	t₁	#coq-CurryHoward-t1_3a_173
ref	0	t₂	#coq-CurryHoward-t2_3a_174
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hastype	@CurryHoward
ref	0	E	#coq-CurryHoward-E_3a_171
ref	0	e₂	#coq-CurryHoward-e2_3a_175
ref	0	t₁	#coq-CurryHoward-t1_3a_173
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hastype	@CurryHoward
ref	0	E	#coq-CurryHoward-E_3a_171
ref	0	app	#coq-CurryHoward-Propositional_2e_app
ref	0	e₁	#coq-CurryHoward-e1_3a_172
ref	0	e₂	#coq-CurryHoward-e2_3a_175
ref	0	t₂	#coq-CurryHoward-t2_3a_174
def	0	t_magic	coq-CurryHoward-Propositional_2e_t_magic
def	0	E	coq-CurryHoward-E_3a_176
def	0	e	coq-CurryHoward-e_3a_177
def	0	t	coq-CurryHoward-t_3a_178
ref	0	hastype	@CurryHoward
ref	0	E	#coq-CurryHoward-E_3a_176
ref	0	e	#coq-CurryHoward-e_3a_177
ref	0	empty	#coq-CurryHoward-Propositional_2e_empty
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hastype	@CurryHoward
ref	0	E	#coq-CurryHoward-E_3a_176
ref	0	magic	#coq-CurryHoward-Propositional_2e_magic
ref	0	t	#coq-CurryHoward-t_3a_178
ref	0	e	#coq-CurryHoward-e_3a_177
ref	0	t	#coq-CurryHoward-t_3a_178
def	0	t_pair	coq-CurryHoward-Propositional_2e_t_pair
def	0	E	coq-CurryHoward-E_3a_179
def	0	e₁	coq-CurryHoward-e1_3a_180
def	0	e₂	coq-CurryHoward-e2_3a_181
def	0	t₁	coq-CurryHoward-t1_3a_182
def	0	t₂	coq-CurryHoward-t2_3a_183
ref	0	hastype	@CurryHoward
ref	0	E	#coq-CurryHoward-E_3a_179
ref	0	e₁	#coq-CurryHoward-e1_3a_180
ref	0	t₁	#coq-CurryHoward-t1_3a_182
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hastype	@CurryHoward
ref	0	E	#coq-CurryHoward-E_3a_179
ref	0	e₂	#coq-CurryHoward-e2_3a_181
ref	0	t₂	#coq-CurryHoward-t2_3a_183
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hastype	@CurryHoward
ref	0	E	#coq-CurryHoward-E_3a_179
ref	0	pair	#coq-CurryHoward-Propositional_2e_pair
ref	0	e₁	#coq-CurryHoward-e1_3a_180
ref	0	e₂	#coq-CurryHoward-e2_3a_181
ref	0	product	#coq-CurryHoward-Propositional_2e_product
ref	0	t₁	#coq-CurryHoward-t1_3a_182
ref	0	t₂	#coq-CurryHoward-t2_3a_183
def	0	t_fst	coq-CurryHoward-Propositional_2e_t_fst
def	0	E	coq-CurryHoward-E_3a_184
def	0	e	coq-CurryHoward-e_3a_185
def	0	t₁	coq-CurryHoward-t1_3a_186
def	0	t₂	coq-CurryHoward-t2_3a_187
ref	0	hastype	@CurryHoward
ref	0	E	#coq-CurryHoward-E_3a_184
ref	0	e	#coq-CurryHoward-e_3a_185
ref	0	product	#coq-CurryHoward-Propositional_2e_product
ref	0	t₁	#coq-CurryHoward-t1_3a_186
ref	0	t₂	#coq-CurryHoward-t2_3a_187
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hastype	@CurryHoward
ref	0	E	#coq-CurryHoward-E_3a_184
ref	0	fst	#coq-CurryHoward-Propositional_2e_fst
ref	0	e	#coq-CurryHoward-e_3a_185
ref	0	t₁	#coq-CurryHoward-t1_3a_186
def	0	t_snd	coq-CurryHoward-Propositional_2e_t_snd
def	0	E	coq-CurryHoward-E_3a_188
def	0	e	coq-CurryHoward-e_3a_189
def	0	t₁	coq-CurryHoward-t1_3a_190
def	0	t₂	coq-CurryHoward-t2_3a_191
ref	0	hastype	@CurryHoward
ref	0	E	#coq-CurryHoward-E_3a_188
ref	0	e	#coq-CurryHoward-e_3a_189
ref	0	product	#coq-CurryHoward-Propositional_2e_product
ref	0	t₁	#coq-CurryHoward-t1_3a_190
ref	0	t₂	#coq-CurryHoward-t2_3a_191
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hastype	@CurryHoward
ref	0	E	#coq-CurryHoward-E_3a_188
ref	0	snd	#coq-CurryHoward-Propositional_2e_snd
ref	0	e	#coq-CurryHoward-e_3a_189
ref	0	t₂	#coq-CurryHoward-t2_3a_191
def	0	t_inl	coq-CurryHoward-Propositional_2e_t_inl
def	0	E	coq-CurryHoward-E_3a_192
def	0	e	coq-CurryHoward-e_3a_193
def	0	t₁	coq-CurryHoward-t1_3a_194
def	0	t₂	coq-CurryHoward-t2_3a_195
ref	0	hastype	@CurryHoward
ref	0	E	#coq-CurryHoward-E_3a_192
ref	0	e	#coq-CurryHoward-e_3a_193
ref	0	t₁	#coq-CurryHoward-t1_3a_194
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hastype	@CurryHoward
ref	0	E	#coq-CurryHoward-E_3a_192
ref	0	inl	#coq-CurryHoward-Propositional_2e_inl
ref	0	e	#coq-CurryHoward-e_3a_193
ref	0	sum	#coq-CurryHoward-Propositional_2e_sum
ref	0	t₁	#coq-CurryHoward-t1_3a_194
ref	0	t₂	#coq-CurryHoward-t2_3a_195
def	0	t_inr	coq-CurryHoward-Propositional_2e_t_inr
def	0	E	coq-CurryHoward-E_3a_196
def	0	e	coq-CurryHoward-e_3a_197
def	0	t₁	coq-CurryHoward-t1_3a_198
def	0	t₂	coq-CurryHoward-t2_3a_199
ref	0	hastype	@CurryHoward
ref	0	E	#coq-CurryHoward-E_3a_196
ref	0	e	#coq-CurryHoward-e_3a_197
ref	0	t₂	#coq-CurryHoward-t2_3a_199
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hastype	@CurryHoward
ref	0	E	#coq-CurryHoward-E_3a_196
ref	0	inr	#coq-CurryHoward-Propositional_2e_inr
ref	0	e	#coq-CurryHoward-e_3a_197
ref	0	sum	#coq-CurryHoward-Propositional_2e_sum
ref	0	t₁	#coq-CurryHoward-t1_3a_198
ref	0	t₂	#coq-CurryHoward-t2_3a_199
def	0	t_case	coq-CurryHoward-Propositional_2e_t_case
def	0	E	coq-CurryHoward-E_3a_200
def	0	e	coq-CurryHoward-e_3a_201
def	0	x₁	coq-CurryHoward-x1_3a_202
def	0	t₁	coq-CurryHoward-t1_3a_203
def	0	e₁	coq-CurryHoward-e1_3a_204
def	0	x₂	coq-CurryHoward-x2_3a_205
def	0	t₂	coq-CurryHoward-t2_3a_206
def	0	e₂	coq-CurryHoward-e2_3a_207
def	0	t	coq-CurryHoward-t_3a_208
ref	0	hastype	@CurryHoward
ref	0	E	#coq-CurryHoward-E_3a_200
ref	0	e	#coq-CurryHoward-e_3a_201
ref	0	sum	#coq-CurryHoward-Propositional_2e_sum
ref	0	t₁	#coq-CurryHoward-t1_3a_203
ref	0	t₂	#coq-CurryHoward-t2_3a_206
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hastype	@CurryHoward
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	x₁	#coq-CurryHoward-x1_3a_202
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	t₁	#coq-CurryHoward-t1_3a_203
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	E	#coq-CurryHoward-E_3a_200
ref	0	e₁	#coq-CurryHoward-e1_3a_204
ref	0	t	#coq-CurryHoward-t_3a_208
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hastype	@CurryHoward
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	x₂	#coq-CurryHoward-x2_3a_205
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	t₂	#coq-CurryHoward-t2_3a_206
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	E	#coq-CurryHoward-E_3a_200
ref	0	e₂	#coq-CurryHoward-e2_3a_207
ref	0	t	#coq-CurryHoward-t_3a_208
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hastype	@CurryHoward
ref	0	E	#coq-CurryHoward-E_3a_200
ref	0	case	#coq-CurryHoward-Propositional_2e_case
ref	0	e	#coq-CurryHoward-e_3a_201
ref	0	x₁	#coq-CurryHoward-x1_3a_202
ref	0	t₁	#coq-CurryHoward-t1_3a_203
ref	0	e₁	#coq-CurryHoward-e1_3a_204
ref	0	x₂	#coq-CurryHoward-x2_3a_205
ref	0	t₂	#coq-CurryHoward-t2_3a_206
ref	0	e₂	#coq-CurryHoward-e2_3a_207
ref	0	t	#coq-CurryHoward-t_3a_208
"#

/-- Links of the Coq block `(links := 35)`. -/
def b35 : String := r#"
def	0	swap_product	coq-CurryHoward-Propositional_2e_swap_product
def	0	t₁	coq-CurryHoward-t1_3a_209
def	0	t₂	coq-CurryHoward-t2_3a_210
ref	0	type	#coq-CurryHoward-Propositional_2e_type
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	e	coq-CurryHoward-e_3a_211
ref	0	expr	#coq-CurryHoward-Propositional_2e_expr
ref	0	),	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	hastype	#coq-CurryHoward-Propositional_2e_hastype
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	e	#coq-CurryHoward-e_3a_211
ref	0	arrow	#coq-CurryHoward-Propositional_2e_arrow
ref	0	product	#coq-CurryHoward-Propositional_2e_product
ref	0	t₁	#coq-CurryHoward-t1_3a_209
ref	0	t₂	#coq-CurryHoward-t2_3a_210
ref	0	product	#coq-CurryHoward-Propositional_2e_product
ref	0	t₂	#coq-CurryHoward-t2_3a_210
ref	0	t₁	#coq-CurryHoward-t1_3a_209
"#

/-- Links of the Coq block `(links := 36)`. -/
def b36 : String := r#"
def	0	swap_sum	coq-CurryHoward-Propositional_2e_swap_sum
def	0	t₁	coq-CurryHoward-t1_3a_212
def	0	t₂	coq-CurryHoward-t2_3a_213
ref	0	type	#coq-CurryHoward-Propositional_2e_type
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	e	coq-CurryHoward-e_3a_214
ref	0	expr	#coq-CurryHoward-Propositional_2e_expr
ref	0	),	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	hastype	#coq-CurryHoward-Propositional_2e_hastype
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	e	#coq-CurryHoward-e_3a_214
ref	0	arrow	#coq-CurryHoward-Propositional_2e_arrow
ref	0	sum	#coq-CurryHoward-Propositional_2e_sum
ref	0	t₁	#coq-CurryHoward-t1_3a_212
ref	0	t₂	#coq-CurryHoward-t2_3a_213
ref	0	sum	#coq-CurryHoward-Propositional_2e_sum
ref	0	t₂	#coq-CurryHoward-t2_3a_213
ref	0	t₁	#coq-CurryHoward-t1_3a_212
"#

/-- Links of the Coq block `(links := 37)`. -/
def b37 : String := r#"
def	0	product_of_sum__sum_of_product	coq-CurryHoward-Propositional_2e_product_of_sum__sum_of_product
def	0	t₁	coq-CurryHoward-t1_3a_215
def	0	t₂	coq-CurryHoward-t2_3a_216
def	0	t₃	coq-CurryHoward-t3_3a_217
ref	0	type	#coq-CurryHoward-Propositional_2e_type
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	e	coq-CurryHoward-e_3a_218
ref	0	expr	#coq-CurryHoward-Propositional_2e_expr
ref	0	),	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	hastype	#coq-CurryHoward-Propositional_2e_hastype
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	e	#coq-CurryHoward-e_3a_218
ref	0	arrow	#coq-CurryHoward-Propositional_2e_arrow
ref	0	product	#coq-CurryHoward-Propositional_2e_product
ref	0	t₁	#coq-CurryHoward-t1_3a_215
ref	0	sum	#coq-CurryHoward-Propositional_2e_sum
ref	0	t₂	#coq-CurryHoward-t2_3a_216
ref	0	t₃	#coq-CurryHoward-t3_3a_217
ref	0	sum	#coq-CurryHoward-Propositional_2e_sum
ref	0	product	#coq-CurryHoward-Propositional_2e_product
ref	0	t₁	#coq-CurryHoward-t1_3a_215
ref	0	t₂	#coq-CurryHoward-t2_3a_216
ref	0	product	#coq-CurryHoward-Propositional_2e_product
ref	0	t₁	#coq-CurryHoward-t1_3a_215
ref	0	t₃	#coq-CurryHoward-t3_3a_217
"#

/-- Links of the Coq block `(links := 38)`. -/
def b38 : String := r#"
def	0	proposition_of_type	coq-CurryHoward-Propositional_2e_proposition_of_type
def	0	t	coq-CurryHoward-t_3a_219
ref	0	type	#coq-CurryHoward-Propositional_2e_type
ref	0	proposition	#coq-CurryHoward-Propositional_2e_proposition
ref	0	t	#coq-CurryHoward-t_3a_219
ref	0	tvar	#coq-CurryHoward-Propositional_2e_tvar
ref	0	atom	#coq-CurryHoward-Propositional_2e_atom
ref	0	arrow	#coq-CurryHoward-Propositional_2e_arrow
ref	0	implies	#coq-CurryHoward-Propositional_2e_implies
ref	0	proposition_of_type	@CurryHoward
ref	0	proposition_of_type	@CurryHoward
ref	0	product	#coq-CurryHoward-Propositional_2e_product
ref	0	and	#coq-CurryHoward-Propositional_2e_and
ref	0	proposition_of_type	@CurryHoward
ref	0	proposition_of_type	@CurryHoward
ref	0	sum	#coq-CurryHoward-Propositional_2e_sum
ref	0	or	#coq-CurryHoward-Propositional_2e_or
ref	0	proposition_of_type	@CurryHoward
ref	0	proposition_of_type	@CurryHoward
ref	0	empty	#coq-CurryHoward-Propositional_2e_empty
ref	0	false	#coq-CurryHoward-Propositional_2e_false
def	0	assumptions_of_tenv	coq-CurryHoward-Propositional_2e_assumptions_of_tenv
def	0	E	coq-CurryHoward-E_3a_222
ref	0	tenv	#coq-CurryHoward-Propositional_2e_tenv
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	proposition	#coq-CurryHoward-Propositional_2e_proposition
ref	0	map	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#map
ref	0	proposition_of_type	#coq-CurryHoward-Propositional_2e_proposition_of_type
ref	0	map	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#map
ref	0	Datatypes.snd	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#snd
ref	0	E	#coq-CurryHoward-E_3a_222
"#

/-- Links of the Coq block `(links := 39)`. -/
def b39 : String := r#"
def	0	curry_howard_extended	coq-CurryHoward-Propositional_2e_curry_howard_extended
def	0	E	coq-CurryHoward-E_3a_223
def	0	e	coq-CurryHoward-e_3a_224
def	0	t	coq-CurryHoward-t_3a_225
ref	0	hastype	#coq-CurryHoward-Propositional_2e_hastype
ref	0	E	#coq-CurryHoward-E_3a_223
ref	0	e	#coq-CurryHoward-e_3a_224
ref	0	t	#coq-CurryHoward-t_3a_225
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	provable	#coq-CurryHoward-Propositional_2e_provable
ref	0	assumptions_of_tenv	#coq-CurryHoward-Propositional_2e_assumptions_of_tenv
ref	0	E	#coq-CurryHoward-E_3a_223
ref	0	proposition_of_type	#coq-CurryHoward-Propositional_2e_proposition_of_type
ref	0	t	#coq-CurryHoward-t_3a_225
"#

/-- Links of the Coq block `(links := 40)`. -/
def b40 : String := r#"
def	0	string_of_proposition	coq-CurryHoward-Propositional_2e_string_of_proposition
def	0	p	coq-CurryHoward-p_3a_226
ref	0	proposition	#coq-CurryHoward-Propositional_2e_proposition
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	p	#coq-CurryHoward-p_3a_226
ref	0	atom	#coq-CurryHoward-Propositional_2e_atom
ref	0	++	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#169ad156fbc6036a53a0338819a2b301
ref	0	++	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#169ad156fbc6036a53a0338819a2b301
ref	0	implies	#coq-CurryHoward-Propositional_2e_implies
ref	0	++	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#169ad156fbc6036a53a0338819a2b301
ref	0	(	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#169ad156fbc6036a53a0338819a2b301
ref	0	string_of_proposition	@CurryHoward
ref	0	p	#coq-CurryHoward-p_3a_226
ref	0	)	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#169ad156fbc6036a53a0338819a2b301
ref	0	++	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#169ad156fbc6036a53a0338819a2b301
ref	0	++	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#169ad156fbc6036a53a0338819a2b301
ref	0	(	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#169ad156fbc6036a53a0338819a2b301
ref	0	string_of_proposition	@CurryHoward
ref	0	)	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#169ad156fbc6036a53a0338819a2b301
ref	0	++	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#169ad156fbc6036a53a0338819a2b301
ref	0	and	#coq-CurryHoward-Propositional_2e_and
ref	0	++	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#169ad156fbc6036a53a0338819a2b301
ref	0	(	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#169ad156fbc6036a53a0338819a2b301
ref	0	string_of_proposition	@CurryHoward
ref	0	p	#coq-CurryHoward-p_3a_226
ref	0	)	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#169ad156fbc6036a53a0338819a2b301
ref	0	++	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#169ad156fbc6036a53a0338819a2b301
ref	0	++	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#169ad156fbc6036a53a0338819a2b301
ref	0	(	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#169ad156fbc6036a53a0338819a2b301
ref	0	string_of_proposition	@CurryHoward
ref	0	)	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#169ad156fbc6036a53a0338819a2b301
ref	0	++	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#169ad156fbc6036a53a0338819a2b301
ref	0	or	#coq-CurryHoward-Propositional_2e_or
ref	0	++	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#169ad156fbc6036a53a0338819a2b301
ref	0	(	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#169ad156fbc6036a53a0338819a2b301
ref	0	string_of_proposition	@CurryHoward
ref	0	p	#coq-CurryHoward-p_3a_226
ref	0	)	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#169ad156fbc6036a53a0338819a2b301
ref	0	++	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#169ad156fbc6036a53a0338819a2b301
ref	0	++	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#169ad156fbc6036a53a0338819a2b301
ref	0	(	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#169ad156fbc6036a53a0338819a2b301
ref	0	string_of_proposition	@CurryHoward
ref	0	)	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#169ad156fbc6036a53a0338819a2b301
ref	0	++	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#169ad156fbc6036a53a0338819a2b301
ref	0	false	#coq-CurryHoward-Propositional_2e_false
"#

/-- Links of the Coq block `(links := 41)`. -/
def b41 : String := r#"
def	0	type_of_proposition	coq-CurryHoward-Propositional_2e_type_of_proposition
def	0	p	coq-CurryHoward-p_3a_229
ref	0	proposition	#coq-CurryHoward-Propositional_2e_proposition
ref	0	type	#coq-CurryHoward-Propositional_2e_type
ref	0	p	#coq-CurryHoward-p_3a_229
ref	0	atom	#coq-CurryHoward-Propositional_2e_atom
ref	0	tvar	#coq-CurryHoward-Propositional_2e_tvar
ref	0	implies	#coq-CurryHoward-Propositional_2e_implies
ref	0	arrow	#coq-CurryHoward-Propositional_2e_arrow
ref	0	type_of_proposition	@CurryHoward
ref	0	p	#coq-CurryHoward-p_3a_229
ref	0	type_of_proposition	@CurryHoward
ref	0	and	#coq-CurryHoward-Propositional_2e_and
ref	0	product	#coq-CurryHoward-Propositional_2e_product
ref	0	type_of_proposition	@CurryHoward
ref	0	p	#coq-CurryHoward-p_3a_229
ref	0	type_of_proposition	@CurryHoward
ref	0	or	#coq-CurryHoward-Propositional_2e_or
ref	0	sum	#coq-CurryHoward-Propositional_2e_sum
ref	0	type_of_proposition	@CurryHoward
ref	0	p	#coq-CurryHoward-p_3a_229
ref	0	type_of_proposition	@CurryHoward
ref	0	false	#coq-CurryHoward-Propositional_2e_false
ref	0	empty	#coq-CurryHoward-Propositional_2e_empty
"#

/-- Links of the Coq block `(links := 42)`. -/
def b42 : String := r#"
def	0	tenv_of_assumptions	coq-CurryHoward-Propositional_2e_tenv_of_assumptions
def	0	A	coq-CurryHoward-A_3a_232
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	proposition	#coq-CurryHoward-Propositional_2e_proposition
ref	0	tenv	#coq-CurryHoward-Propositional_2e_tenv
ref	0	map	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#map
def	0	p	coq-CurryHoward-p_3a_233
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	string_of_proposition	#coq-CurryHoward-Propositional_2e_string_of_proposition
ref	0	p	#coq-CurryHoward-p_3a_233
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	type_of_proposition	#coq-CurryHoward-Propositional_2e_type_of_proposition
ref	0	p	#coq-CurryHoward-p_3a_233
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	A	#coq-CurryHoward-A_3a_232
"#

/-- Links of the Coq block `(links := 43)`. -/
def b43 : String := r#"
def	0	curry_howard_converse	coq-CurryHoward-Propositional_2e_curry_howard_converse
def	0	A	coq-CurryHoward-A_3a_234
def	0	p	coq-CurryHoward-p_3a_235
ref	0	provable	#coq-CurryHoward-Propositional_2e_provable
ref	0	A	#coq-CurryHoward-A_3a_234
ref	0	p	#coq-CurryHoward-p_3a_235
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	e	coq-CurryHoward-e_3a_236
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	hastype	#coq-CurryHoward-Propositional_2e_hastype
ref	0	tenv_of_assumptions	#coq-CurryHoward-Propositional_2e_tenv_of_assumptions
ref	0	A	#coq-CurryHoward-A_3a_234
ref	0	e	#coq-CurryHoward-e_3a_236
ref	0	type_of_proposition	#coq-CurryHoward-Propositional_2e_type_of_proposition
ref	0	p	#coq-CurryHoward-p_3a_235
"#

/-- Links of the Coq block `(links := 44)`. -/
def b44 : String := r#"
ref	0	Propositional	#coq-CurryHoward-Propositional
"#

end LF.CurryHoward.CoqLinks

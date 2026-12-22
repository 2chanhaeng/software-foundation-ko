/-!
The identifier links of the Coq blocks of `PLF.UseAuto`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace PLF.UseAuto.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	Stdlib	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Require	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Import	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Arith	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.Arith.html#
ref	0	Set	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Warnings	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	PLF	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Require	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Import	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	PLF	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Require	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Import	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Smallstep	@Smallstep
ref	0	PLF	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Require	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Import	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	LibTactics	@LibTactics
ref	0	PLF	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Require	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Stlc	@Stlc
ref	0	PLF	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Require	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Stdlib	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Require	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Import	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	List	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	solving_by_reflexivity	coq-UseAuto-solving_by_reflexivity
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	2	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	3	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	5	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	auto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Qed	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	solving_by_apply	coq-UseAuto-solving_by_apply
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	P	coq-UseAuto-P_3a_1
def	0	Q	coq-UseAuto-Q_3a_2
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Prop	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	),	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	n	coq-UseAuto-n_3a_3
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Q	#coq-UseAuto-Q_3a_2
ref	0	n	#coq-UseAuto-n_3a_3
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-UseAuto-P_3a_1
ref	0	n	#coq-UseAuto-n_3a_3
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	n	coq-UseAuto-n_3a_4
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Q	#coq-UseAuto-Q_3a_2
ref	0	n	#coq-UseAuto-n_3a_4
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-UseAuto-P_3a_1
ref	0	2	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	auto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Qed	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	solving_by_eapply	coq-UseAuto-solving_by_eapply
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	P	coq-UseAuto-P_3a_5
def	0	Q	coq-UseAuto-Q_3a_6
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Prop	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	),	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	n	coq-UseAuto-n_3a_7
def	0	m	coq-UseAuto-m_3a_8
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Q	#coq-UseAuto-Q_3a_6
ref	0	m	#coq-UseAuto-m_3a_8
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-UseAuto-P_3a_5
ref	0	n	#coq-UseAuto-n_3a_7
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-UseAuto-Q_3a_6
ref	0	1	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-UseAuto-P_3a_5
ref	0	2	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	auto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	eauto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Qed	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	solving_conj_goal	coq-UseAuto-solving_conj_goal
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	P	coq-UseAuto-P_3a_9
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Prop	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	F	coq-UseAuto-F_3a_10
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Prop	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	),	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	n	coq-UseAuto-n_3a_11
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	P	#coq-UseAuto-P_3a_9
ref	0	n	#coq-UseAuto-n_3a_11
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	F	#coq-UseAuto-F_3a_10
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	F	#coq-UseAuto-F_3a_10
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	P	#coq-UseAuto-P_3a_9
ref	0	2	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	auto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Qed	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	solving_conj_hyp	coq-UseAuto-solving_conj_hyp
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	F	coq-UseAuto-F_3a_12
def	0	F'	coq-UseAuto-F_27__3a_13
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Prop	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	),	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	F	#coq-UseAuto-F_3a_12
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	F'	#coq-UseAuto-F_27__3a_13
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	F	#coq-UseAuto-F_3a_12
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	auto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	eauto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	jauto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Qed	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	solving_conj_hyp'	coq-UseAuto-solving_conj_hyp_27_
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	F	coq-UseAuto-F_3a_14
def	0	F'	coq-UseAuto-F_27__3a_15
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Prop	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	),	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	F	#coq-UseAuto-F_3a_14
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	F'	#coq-UseAuto-F_27__3a_15
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	F	#coq-UseAuto-F_3a_14
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	intros	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	jauto_set	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	eauto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Qed	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	solving_conj_more	coq-UseAuto-solving_conj_more
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	P	coq-UseAuto-P_3a_16
def	0	Q	coq-UseAuto-Q_3a_17
def	0	R	coq-UseAuto-R_3a_18
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Prop	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	F	coq-UseAuto-F_3a_19
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Prop	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	),	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	F	#coq-UseAuto-F_3a_19
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	n	coq-UseAuto-n_3a_20
def	0	m	coq-UseAuto-m_3a_21
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-UseAuto-Q_3a_17
ref	0	m	#coq-UseAuto-m_3a_21
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	R	#coq-UseAuto-R_3a_18
ref	0	n	#coq-UseAuto-n_3a_20
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-UseAuto-P_3a_16
ref	0	n	#coq-UseAuto-n_3a_20
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	F	#coq-UseAuto-F_3a_19
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-UseAuto-R_3a_18
ref	0	2	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-UseAuto-Q_3a_17
ref	0	1	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-UseAuto-P_3a_16
ref	0	2	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	F	#coq-UseAuto-F_3a_19
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	jauto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Qed	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	solving_conj_hyp_forall	coq-UseAuto-solving_conj_hyp_forall
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	P	coq-UseAuto-P_3a_22
def	0	Q	coq-UseAuto-Q_3a_23
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Prop	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	),	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	n	coq-UseAuto-n_3a_24
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	P	#coq-UseAuto-P_3a_22
ref	0	n	#coq-UseAuto-n_3a_24
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	Q	#coq-UseAuto-Q_3a_23
ref	0	n	#coq-UseAuto-n_3a_24
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-UseAuto-P_3a_22
ref	0	2	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	auto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	eauto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	iauto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	jauto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	intros	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	destruct	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	2)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	auto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Qed	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	solved_by_jauto	coq-UseAuto-solved_by_jauto
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	P	coq-UseAuto-P_3a_25
def	0	Q	coq-UseAuto-Q_3a_26
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Prop	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	F	coq-UseAuto-F_3a_27
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Prop	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	),	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	n	coq-UseAuto-n_3a_28
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	P	#coq-UseAuto-P_3a_25
ref	0	n	#coq-UseAuto-n_3a_28
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	n	coq-UseAuto-n_3a_29
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Q	#coq-UseAuto-Q_3a_26
ref	0	n	#coq-UseAuto-n_3a_29
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-UseAuto-P_3a_25
ref	0	2	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	jauto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Qed	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
def	0	solving_disj_goal	coq-UseAuto-solving_disj_goal
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	F	coq-UseAuto-F_3a_30
def	0	F'	coq-UseAuto-F_27__3a_31
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Prop	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	),	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	F	#coq-UseAuto-F_3a_30
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	F	#coq-UseAuto-F_3a_30
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	F'	#coq-UseAuto-F_27__3a_31
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	auto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Qed	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	solving_disj_hyp	coq-UseAuto-solving_disj_hyp
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	F	coq-UseAuto-F_3a_32
def	0	F'	coq-UseAuto-F_27__3a_33
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Prop	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	),	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	F	#coq-UseAuto-F_3a_32
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	F'	#coq-UseAuto-F_27__3a_33
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	F'	#coq-UseAuto-F_27__3a_33
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	F	#coq-UseAuto-F_3a_32
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	auto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	eauto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	jauto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	iauto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Qed	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	solving_tauto	coq-UseAuto-solving_tauto
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	F₁	coq-UseAuto-F1_3a_34
def	0	F₂	coq-UseAuto-F2_3a_35
def	0	F₃	coq-UseAuto-F3_3a_36
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Prop	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	),	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	F₁	#coq-UseAuto-F1_3a_34
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	F₃	#coq-UseAuto-F3_3a_36
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	F₂	#coq-UseAuto-F2_3a_35
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	F₃	#coq-UseAuto-F3_3a_36
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	F₂	#coq-UseAuto-F2_3a_35
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	F₁	#coq-UseAuto-F1_3a_34
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	F₂	#coq-UseAuto-F2_3a_35
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	F₃	#coq-UseAuto-F3_3a_36
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	F₂	#coq-UseAuto-F2_3a_35
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	iauto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Qed	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
def	0	solving_exists_goal	coq-UseAuto-solving_exists_goal
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	f	coq-UseAuto-f_3a_37
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Prop	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	),	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	f	#coq-UseAuto-f_3a_37
ref	0	2	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	x	coq-UseAuto-x_3a_38
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	f	#coq-UseAuto-f_3a_37
ref	0	x	#coq-UseAuto-x_3a_38
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	auto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	eauto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Qed	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
def	0	solving_exists_hyp	coq-UseAuto-solving_exists_hyp
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	f	coq-UseAuto-f_3a_39
def	0	g	coq-UseAuto-g_3a_40
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Prop	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	),	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	x	coq-UseAuto-x_3a_41
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	f	#coq-UseAuto-f_3a_39
ref	0	x	#coq-UseAuto-x_3a_41
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	g	#coq-UseAuto-g_3a_40
ref	0	x	#coq-UseAuto-x_3a_41
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	a	coq-UseAuto-a_3a_42
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	f	#coq-UseAuto-f_3a_39
ref	0	a	#coq-UseAuto-a_3a_42
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	a	coq-UseAuto-a_3a_43
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	g	#coq-UseAuto-g_3a_40
ref	0	a	#coq-UseAuto-a_3a_43
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	auto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	eauto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	iauto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	jauto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Qed	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
def	0	negation_study_1	coq-UseAuto-negation_study_1
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	P	coq-UseAuto-P_3a_44
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Prop	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	),	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	P	#coq-UseAuto-P_3a_44
ref	0	0	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	x	coq-UseAuto-x_3a_45
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	P	#coq-UseAuto-P_3a_44
ref	0	x	#coq-UseAuto-x_3a_45
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	intros	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	P	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H₀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	HX	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	eauto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	unfold	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	not	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#not
ref	0	in	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	×	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	eauto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Qed	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
def	0	negation_study_2	coq-UseAuto-negation_study_2
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	P	coq-UseAuto-P_3a_46
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Prop	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	),	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	P	#coq-UseAuto-P_3a_46
ref	0	0	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	x	coq-UseAuto-x_3a_47
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	P	#coq-UseAuto-P_3a_46
ref	0	x	#coq-UseAuto-x_3a_47
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	jauto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Qed	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
def	0	equality_by_auto	coq-UseAuto-equality_by_auto
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	f	coq-UseAuto-f_3a_48
def	0	g	coq-UseAuto-g_3a_49
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Prop	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	),	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	x	coq-UseAuto-x_3a_50
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	f	#coq-UseAuto-f_3a_48
ref	0	x	#coq-UseAuto-x_3a_50
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	g	#coq-UseAuto-g_3a_49
ref	0	x	#coq-UseAuto-x_3a_50
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	g	#coq-UseAuto-g_3a_49
ref	0	2	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	f	#coq-UseAuto-f_3a_48
ref	0	2	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	auto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Qed	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
def	0	search_depth_0	coq-UseAuto-search_depth_0
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	True	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#True
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	True	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#True
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	True	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#True
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	True	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#True
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	True	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#True
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	True	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#True
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	auto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Abort	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
def	0	search_depth_1	coq-UseAuto-search_depth_1
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	P	coq-UseAuto-P_3a_51
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Prop	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	),	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	P	#coq-UseAuto-P_3a_51
ref	0	0	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-UseAuto-P_3a_51
ref	0	0	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-UseAuto-P_3a_51
ref	0	1	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-UseAuto-P_3a_51
ref	0	1	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-UseAuto-P_3a_51
ref	0	2	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-UseAuto-P_3a_51
ref	0	2	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	auto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	0	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	auto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	1	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	auto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	2	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	auto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	3	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Qed	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
def	0	search_depth_3	coq-UseAuto-search_depth_3
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	P	coq-UseAuto-P_3a_52
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Prop	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	),	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-UseAuto-P_3a_52
ref	0	0	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	k	coq-UseAuto-k_3a_53
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	P	#coq-UseAuto-P_3a_52
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	k	#coq-UseAuto-k_3a_53
ref	0	-	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'-'_x
ref	0	1)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-UseAuto-P_3a_52
ref	0	k	#coq-UseAuto-k_3a_53
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-UseAuto-P_3a_52
ref	0	4	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	auto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Qed	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 22)`. -/
def b22 : String := r#"
def	0	search_depth_4	coq-UseAuto-search_depth_4
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	P	coq-UseAuto-P_3a_54
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Prop	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	),	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-UseAuto-P_3a_54
ref	0	0	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	k	coq-UseAuto-k_3a_55
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	P	#coq-UseAuto-P_3a_54
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	k	#coq-UseAuto-k_3a_55
ref	0	-	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'-'_x
ref	0	1)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-UseAuto-P_3a_54
ref	0	k	#coq-UseAuto-k_3a_55
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-UseAuto-P_3a_54
ref	0	5	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	auto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	auto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	6	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Qed	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 23)`. -/
def b23 : String := r#"
def	0	search_depth_5	coq-UseAuto-search_depth_5
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	P	coq-UseAuto-P_3a_56
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Prop	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	),	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-UseAuto-P_3a_56
ref	0	0	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	k	coq-UseAuto-k_3a_57
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	P	#coq-UseAuto-P_3a_56
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	k	#coq-UseAuto-k_3a_57
ref	0	-	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'-'_x
ref	0	1)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-UseAuto-P_3a_56
ref	0	k	#coq-UseAuto-k_3a_57
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-UseAuto-P_3a_56
ref	0	4	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	P	#coq-UseAuto-P_3a_56
ref	0	4	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	auto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	auto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	6	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Qed	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 24)`. -/
def b24 : String := r#"
def	0	working_of_auto_1	coq-UseAuto-working_of_auto_1
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	P	coq-UseAuto-P_3a_58
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Prop	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	),	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-UseAuto-P_3a_58
ref	0	0	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	k	coq-UseAuto-k_3a_59
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	P	#coq-UseAuto-P_3a_58
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	k	#coq-UseAuto-k_3a_59
ref	0	-	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'-'_x
ref	0	1)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-UseAuto-P_3a_58
ref	0	k	#coq-UseAuto-k_3a_59
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	k	coq-UseAuto-k_3a_60
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	P	#coq-UseAuto-P_3a_58
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	k	#coq-UseAuto-k_3a_60
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	1)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-UseAuto-P_3a_58
ref	0	k	#coq-UseAuto-k_3a_60
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-UseAuto-P_3a_58
ref	0	2	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	intros	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	P	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H₁	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H₂	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H₃	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	auto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Qed	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 25)`. -/
def b25 : String := r#"
def	0	working_of_auto_2	coq-UseAuto-working_of_auto_2
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	P	coq-UseAuto-P_3a_61
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Prop	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	),	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-UseAuto-P_3a_61
ref	0	0	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	k	coq-UseAuto-k_3a_62
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	P	#coq-UseAuto-P_3a_61
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	k	#coq-UseAuto-k_3a_62
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	1)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-UseAuto-P_3a_61
ref	0	k	#coq-UseAuto-k_3a_62
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	k	coq-UseAuto-k_3a_63
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	P	#coq-UseAuto-P_3a_61
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	k	#coq-UseAuto-k_3a_63
ref	0	-	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'-'_x
ref	0	1)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-UseAuto-P_3a_61
ref	0	k	#coq-UseAuto-k_3a_63
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-UseAuto-P_3a_61
ref	0	2	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	intros	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	P	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H₁	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H₃	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H₂	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	auto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Qed	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 26)`. -/
def b26 : String := r#"
def	0	nat_le_refl	coq-UseAuto-nat_le_refl
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	x	coq-UseAuto-x_3a_64
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	),	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	x	#coq-UseAuto-x_3a_64
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	x	#coq-UseAuto-x_3a_64
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	apply	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	le_n	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#le_n
ref	0	Qed	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	nat_le_refl	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	core	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 27)`. -/
def b27 : String := r#"
def	0	solving_by_symmetry	coq-UseAuto-solving_by_symmetry
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	n	coq-UseAuto-n_3a_65
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	n	#coq-UseAuto-n_3a_65
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	5	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	5	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-UseAuto-n_3a_65
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	info_auto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Qed	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 28)`. -/
def b28 : String := r#"
ref	0	Ltac	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	auto_star	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	::=	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	a_new_definition	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 29)`. -/
def b29 : String := r#"
ref	0	auto_star	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	::=	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	try	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	solve	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	[	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	jauto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	]	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 30)`. -/
def b30 : String := r#"
ref	0	auto_tilde	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	::=	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	auto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 31)`. -/
def b31 : String := r#"
ref	0	Ltac	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	auto_star	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	::=	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	try	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	solve	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	[	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	eassumption	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	|	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	auto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	|	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	jauto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	]	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 32)`. -/
def b32 : String := r#"
def	0	DeterministicImp	coq-UseAuto-DeterministicImp
"#

/-- Links of the Coq block `(links := 33)`. -/
def b33 : String := r#"
def	0	ceval_deterministic	coq-UseAuto-DeterministicImp_2e_ceval_deterministic
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	c	coq-UseAuto-c_3a_66
def	0	st	coq-UseAuto-st_3a_67
def	0	st₁	coq-UseAuto-st1_3a_68
def	0	st₂	coq-UseAuto-st2_3a_69
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	st	#coq-UseAuto-st_3a_67
ref	0	c	#coq-UseAuto-c_3a_66
ref	0	st₁	#coq-UseAuto-st1_3a_68
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-UseAuto-st_3a_67
ref	0	c	#coq-UseAuto-c_3a_66
ref	0	st₂	#coq-UseAuto-st2_3a_69
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st₁	#coq-UseAuto-st1_3a_68
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	st₂	#coq-UseAuto-st2_3a_69
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	intros	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	c	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	st	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	st₁	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	st₂	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	E₁	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	E₂	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	generalize	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	dependent	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	st₂	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	induction	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	E₁	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	intros	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	st₂	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	E₂	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	inversion	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	E₂	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	subst	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	reflexivity	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	reflexivity	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	assert	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	st'	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	st'0	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	as	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	EQ₁	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	{	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	apply	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	IHE1_1	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	assumption	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	}	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	subst	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	st'0	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	apply	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	IHE1_2	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	assumption	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	apply	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	IHE1	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	assumption	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	rewrite	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	in	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H₅	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	inversion	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H₅	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	rewrite	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	in	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H₅	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	inversion	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H₅	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	apply	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	IHE1	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	assumption	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	reflexivity	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	rewrite	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	in	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H₂	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	inversion	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H₂	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	rewrite	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	in	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H₄	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	inversion	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H₄	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	assert	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	st'	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	st'0	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	as	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	EQ₁	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	{	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	apply	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	IHE1_1	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	assumption	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	}	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	subst	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	st'0	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	apply	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	IHE1_2	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	assumption	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Qed	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 34)`. -/
def b34 : String := r#"
def	0	ceval_deterministic'	coq-UseAuto-DeterministicImp_2e_ceval_deterministic_27_
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	c	coq-UseAuto-c_3a_70
def	0	st	coq-UseAuto-st_3a_71
def	0	st₁	coq-UseAuto-st1_3a_72
def	0	st₂	coq-UseAuto-st2_3a_73
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	st	#coq-UseAuto-st_3a_71
ref	0	c	#coq-UseAuto-c_3a_70
ref	0	st₁	#coq-UseAuto-st1_3a_72
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-UseAuto-st_3a_71
ref	0	c	#coq-UseAuto-c_3a_70
ref	0	st₂	#coq-UseAuto-st2_3a_73
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st₁	#coq-UseAuto-st1_3a_72
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	st₂	#coq-UseAuto-st2_3a_73
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	admit	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Admitted	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 35)`. -/
def b35 : String := r#"
def	0	ceval_deterministic''	coq-UseAuto-DeterministicImp_2e_ceval_deterministic_27__27_
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	c	coq-UseAuto-c_3a_74
def	0	st	coq-UseAuto-st_3a_75
def	0	st₁	coq-UseAuto-st1_3a_76
def	0	st₂	coq-UseAuto-st2_3a_77
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	st	#coq-UseAuto-st_3a_75
ref	0	c	#coq-UseAuto-c_3a_74
ref	0	st₁	#coq-UseAuto-st1_3a_76
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-UseAuto-st_3a_75
ref	0	c	#coq-UseAuto-c_3a_74
ref	0	st₂	#coq-UseAuto-st2_3a_77
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st₁	#coq-UseAuto-st1_3a_76
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	st₂	#coq-UseAuto-st2_3a_77
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	introv	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	E₁	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	E₂	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	gen	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	st₂	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	induction	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	E₁	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	intros	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	inverts	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	E₂	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	tryfalse	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	auto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	auto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	assert	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	st'	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	st'0	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	auto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	subst	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	auto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	auto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	auto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	auto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	assert	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	st'	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	st'0	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	auto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	subst	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	auto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Qed	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 36)`. -/
def b36 : String := r#"
def	0	ceval_deterministic'''	coq-UseAuto-DeterministicImp_2e_ceval_deterministic_27__27__27_
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	c	coq-UseAuto-c_3a_78
def	0	st	coq-UseAuto-st_3a_79
def	0	st₁	coq-UseAuto-st1_3a_80
def	0	st₂	coq-UseAuto-st2_3a_81
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	st	#coq-UseAuto-st_3a_79
ref	0	c	#coq-UseAuto-c_3a_78
ref	0	st₁	#coq-UseAuto-st1_3a_80
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-UseAuto-st_3a_79
ref	0	c	#coq-UseAuto-c_3a_78
ref	0	st₂	#coq-UseAuto-st2_3a_81
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st₁	#coq-UseAuto-st1_3a_80
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	st₂	#coq-UseAuto-st2_3a_81
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	introv	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	E₁	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	E₂	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	gen	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	st₂	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	induction	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	E₁	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	intros	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	inverts	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	E₂	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	tryfalse	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	auto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	auto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	dup	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	4	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	+	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	assert	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	st'	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	st'0	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	apply	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	IHE1_1	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	apply	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H₁	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	skip	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	+	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	forwards	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	IHE1_1	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	apply	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H₁	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	skip	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	+	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	forwards	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	IHE1_1	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	eauto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	skip	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	+	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	forwards	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	*:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	IHE1_1	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	skip	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Abort	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 37)`. -/
def b37 : String := r#"
def	0	ceval_deterministic''''	coq-UseAuto-DeterministicImp_2e_ceval_deterministic_27__27__27__27_
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	c	coq-UseAuto-c_3a_82
def	0	st	coq-UseAuto-st_3a_83
def	0	st₁	coq-UseAuto-st1_3a_84
def	0	st₂	coq-UseAuto-st2_3a_85
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	st	#coq-UseAuto-st_3a_83
ref	0	c	#coq-UseAuto-c_3a_82
ref	0	st₁	#coq-UseAuto-st1_3a_84
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-UseAuto-st_3a_83
ref	0	c	#coq-UseAuto-c_3a_82
ref	0	st₂	#coq-UseAuto-st2_3a_85
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st₁	#coq-UseAuto-st1_3a_84
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	st₂	#coq-UseAuto-st2_3a_85
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	introv	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	E₁	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	E₂	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	gen	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	st₂	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	induction	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	E₁	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	intros	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	inverts	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	×	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	E₂	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	tryfalse	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	forwards	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	*:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	IHE1_1	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	subst	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	×	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	forwards	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	*:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	IHE1_1	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	subst	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	×	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Qed	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	DeterministicImp	#coq-UseAuto-DeterministicImp
"#

/-- Links of the Coq block `(links := 38)`. -/
def b38 : String := r#"
ref	0	Set	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Warnings	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	PLF	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Require	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	StlcProp	@StlcProp
def	0	PreservationProgressStlc	coq-UseAuto-PreservationProgressStlc
ref	0	Stlc	@Stlc
ref	0	StlcProp	@StlcProp
ref	0	STLC	#coq-Stlc-STLC
ref	0	STLCProp	#coq-StlcProp-STLCProp
"#

/-- Links of the Coq block `(links := 39)`. -/
def b39 : String := r#"
def	0	preservation	coq-UseAuto-PreservationProgressStlc_2e_preservation
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	t	coq-UseAuto-t_3a_86
def	0	t'	coq-UseAuto-t_27__3a_87
def	0	T	coq-UseAuto-T_3a_88
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	<{	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	empty	#coq-Stlc-STLC_2e__3a_stlc_tm_3a_stlc_scope_3a__27_empty_27_
ref	0	|--	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	t	#coq-UseAuto-t_3a_86
ref	0	\	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	in	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	T	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	}>	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	t	#coq-UseAuto-t_3a_86
ref	0	-->	#coq-Stlc-STLC_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	t'	#coq-UseAuto-t_27__3a_87
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	<{	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	empty	#coq-Stlc-STLC_2e__3a_stlc_tm_3a_stlc_scope_3a__27_empty_27_
ref	0	|--	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	t'	#coq-UseAuto-t_27__3a_87
ref	0	\	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	in	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	T	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	}>	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	with	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	eauto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	intros	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	t	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	t'	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	T	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	HT	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	generalize	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	dependent	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	t'	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	remember	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	as	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Gamma	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	induction	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	HT	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	intros	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	t'	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	HE	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	subst	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	try	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	solve	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	[	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	inversion	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	HE	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	subst	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	auto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	]	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	inversion	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	HE	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	subst	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	+	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	apply	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	substitution_preserves_typing	#coq-StlcProp-STLCProp_2e_substitution_preserves_typing
ref	0	with	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	T₂	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	inversion	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	HT₁	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Qed	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 40)`. -/
def b40 : String := r#"
def	0	preservation'	coq-UseAuto-PreservationProgressStlc_2e_preservation_27_
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	t	coq-UseAuto-t_3a_89
def	0	t'	coq-UseAuto-t_27__3a_90
def	0	T	coq-UseAuto-T_3a_91
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	<{	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	empty	#coq-Stlc-STLC_2e__3a_stlc_tm_3a_stlc_scope_3a__27_empty_27_
ref	0	|--	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	t	#coq-UseAuto-t_3a_89
ref	0	\	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	in	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	T	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	}>	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	t	#coq-UseAuto-t_3a_89
ref	0	-->	#coq-Stlc-STLC_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	t'	#coq-UseAuto-t_27__3a_90
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	<{	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	empty	#coq-Stlc-STLC_2e__3a_stlc_tm_3a_stlc_scope_3a__27_empty_27_
ref	0	|--	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	t'	#coq-UseAuto-t_27__3a_90
ref	0	\	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	in	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	T	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	}>	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	admit	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Admitted	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 41)`. -/
def b41 : String := r#"
def	0	progress	coq-UseAuto-PreservationProgressStlc_2e_progress
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	t	coq-UseAuto-t_3a_92
def	0	T	coq-UseAuto-T_3a_93
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	<{	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	empty	#coq-Stlc-STLC_2e__3a_stlc_tm_3a_stlc_scope_3a__27_empty_27_
ref	0	|--	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	t	#coq-UseAuto-t_3a_92
ref	0	\	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	in	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	T	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	}>	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	value	#coq-Stlc-STLC_2e_value
ref	0	t	#coq-UseAuto-t_3a_92
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	t'	coq-UseAuto-t_27__3a_94
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	t	#coq-UseAuto-t_3a_92
ref	0	-->	#coq-Stlc-STLC_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	t'	#coq-UseAuto-t_27__3a_94
ref	0	Proof	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	with	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	eauto	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	intros	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	t	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	T	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	Ht	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	remember	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	as	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	Gamma	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	induction	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	Ht	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	;	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	subst	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	Gamma	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	;	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	auto	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	-	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	discriminate	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	H	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	-	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	right	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	destruct	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	IHHt1	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	+	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	destruct	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	IHHt2	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	×	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	eapply	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	canonical_forms_fun	#coq-StlcProp-STLCProp_2e_canonical_forms_fun
ref	0	in	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	Ht₁	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	;	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	[|	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	assumption	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	]	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	destruct	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	Ht₁	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	as	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	[	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	x	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	[	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	t₀	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	H₁	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	]]	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	subst	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	∃	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	(	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	<{	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	[	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	x	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	:=	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	t₂	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	]	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	t₀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	}>	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	×	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	destruct	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H₀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	as	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	[	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	t₂'	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Hstp	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	]	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∃	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	<{	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	t₁	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	t₂'	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	}>	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	+	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	destruct	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	as	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	[	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	t₁'	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Hstp	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	]	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∃	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	<{	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	t₁'	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	t₂	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	}>	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	right	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	destruct	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	IHHt1	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	+	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	destruct	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	canonical_forms_bool	#coq-StlcProp-STLCProp_2e_canonical_forms_bool
ref	0	t₁	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	);	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	subst	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	eauto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	+	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	destruct	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	as	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	[	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	t₁'	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Hstp	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	]	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∃	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	<{	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	if	#coq-Stlc-STLC_2e__3a_stlc_tm_3a__3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	t₁'	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	then	#coq-Stlc-STLC_2e__3a_stlc_tm_3a__3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	t₂	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	else	#coq-Stlc-STLC_2e__3a_stlc_tm_3a__3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	t₃	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	}>	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	Qed	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 42)`. -/
def b42 : String := r#"
def	0	progress'	coq-UseAuto-PreservationProgressStlc_2e_progress_27_
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	t	coq-UseAuto-t_3a_95
def	0	T	coq-UseAuto-T_3a_96
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	<{	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	empty	#coq-Stlc-STLC_2e__3a_stlc_tm_3a_stlc_scope_3a__27_empty_27_
ref	0	|--	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	t	#coq-UseAuto-t_3a_95
ref	0	\	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	in	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	T	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	}>	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	value	#coq-Stlc-STLC_2e_value
ref	0	t	#coq-UseAuto-t_3a_95
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	t'	coq-UseAuto-t_27__3a_97
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	t	#coq-UseAuto-t_3a_95
ref	0	-->	#coq-Stlc-STLC_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	t'	#coq-UseAuto-t_27__3a_97
ref	0	Proof	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	admit	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Admitted	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	PreservationProgressStlc	#coq-UseAuto-PreservationProgressStlc
"#

/-- Links of the Coq block `(links := 43)`. -/
def b43 : String := r#"
ref	0	PLF	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Require	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Import	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Smallstep	@Smallstep
ref	0	Stdlib	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Require	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Import	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Program	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Program.Program.html#
def	0	Semantics	coq-UseAuto-Semantics
"#

/-- Links of the Coq block `(links := 44)`. -/
def b44 : String := r#"
def	0	multistep__eval	coq-UseAuto-Semantics_2e_multistep__eval
ref	0	:	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	t	coq-UseAuto-t_3a_98
def	0	v	coq-UseAuto-v_3a_99
ref	0	,	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	normal_form_of	#coq-Smallstep-normal_form_of
ref	0	step	#coq-Smallstep-step
ref	0	t	#coq-UseAuto-t_3a_98
ref	0	v	#coq-UseAuto-v_3a_99
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	n	coq-UseAuto-n_3a_100
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	v	#coq-UseAuto-v_3a_99
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	C	#coq-Smallstep-C
ref	0	n	#coq-UseAuto-n_3a_100
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	t	#coq-UseAuto-t_3a_98
ref	0	==>	#coq-Smallstep-7cf9375cc810cd6cb65186f6ede01686
ref	0	n	#coq-UseAuto-n_3a_100
ref	0	Proof	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	intros	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	t	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	v	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Hnorm	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	unfold	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	normal_form_of	#coq-Smallstep-normal_form_of
ref	0	in	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Hnorm	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	inversion	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Hnorm	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	as	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	[	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Hs	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Hnf	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	];	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	clear	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Hnorm	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	rewrite	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	nf_same_as_value	#coq-Smallstep-nf_same_as_value
ref	0	in	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Hnf	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	inversion	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Hnf	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	clear	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Hnf	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∃	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	n	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	split	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	reflexivity	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	induction	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Hs	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	subst	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	apply	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	E_C	#coq-Smallstep-E_C
ref	0	-	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	eapply	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	step__eval	#coq-Smallstep-step__eval
ref	0	eassumption	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	apply	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	IHHs	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	reflexivity	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Qed	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 45)`. -/
def b45 : String := r#"
def	0	multistep_eval_ind	coq-UseAuto-Semantics_2e_multistep_eval_ind
ref	0	:	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	t	coq-UseAuto-t_3a_101
def	0	v	coq-UseAuto-v_3a_102
ref	0	,	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	t	#coq-UseAuto-t_3a_101
ref	0	-->*	#coq-Smallstep-a781e4b1e2c022f0326182a9bd099911
ref	0	v	#coq-UseAuto-v_3a_102
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∀	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	n	coq-UseAuto-n_3a_103
ref	0	,	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	C	#coq-Smallstep-C
ref	0	n	#coq-UseAuto-n_3a_103
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	v	#coq-UseAuto-v_3a_102
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	t	#coq-UseAuto-t_3a_101
ref	0	==>	#coq-Smallstep-7cf9375cc810cd6cb65186f6ede01686
ref	0	n	#coq-UseAuto-n_3a_103
ref	0	Proof	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	admit	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Admitted	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 46)`. -/
def b46 : String := r#"
def	0	multistep__eval'	coq-UseAuto-Semantics_2e_multistep__eval_27_
ref	0	:	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	t	coq-UseAuto-t_3a_104
def	0	v	coq-UseAuto-v_3a_105
ref	0	,	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	normal_form_of	#coq-Smallstep-normal_form_of
ref	0	step	#coq-Smallstep-step
ref	0	t	#coq-UseAuto-t_3a_104
ref	0	v	#coq-UseAuto-v_3a_105
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	n	coq-UseAuto-n_3a_106
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	v	#coq-UseAuto-v_3a_105
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	C	#coq-Smallstep-C
ref	0	n	#coq-UseAuto-n_3a_106
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	t	#coq-UseAuto-t_3a_104
ref	0	==>	#coq-Smallstep-7cf9375cc810cd6cb65186f6ede01686
ref	0	n	#coq-UseAuto-n_3a_106
ref	0	Proof	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	admit	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Admitted	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 47)`. -/
def b47 : String := r#"
def	0	multistep__eval''	coq-UseAuto-Semantics_2e_multistep__eval_27__27_
ref	0	:	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	t	coq-UseAuto-t_3a_107
def	0	v	coq-UseAuto-v_3a_108
ref	0	,	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	normal_form_of	#coq-Smallstep-normal_form_of
ref	0	step	#coq-Smallstep-step
ref	0	t	#coq-UseAuto-t_3a_107
ref	0	v	#coq-UseAuto-v_3a_108
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	n	coq-UseAuto-n_3a_109
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	v	#coq-UseAuto-v_3a_108
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	C	#coq-Smallstep-C
ref	0	n	#coq-UseAuto-n_3a_109
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	t	#coq-UseAuto-t_3a_107
ref	0	==>	#coq-Smallstep-7cf9375cc810cd6cb65186f6ede01686
ref	0	n	#coq-UseAuto-n_3a_109
ref	0	Proof	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	admit	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Admitted	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Semantics	#coq-UseAuto-Semantics
"#

/-- Links of the Coq block `(links := 48)`. -/
def b48 : String := r#"
ref	0	Stdlib	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Require	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Import	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Lia	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.micromega.Lia.html#
ref	0	PLF	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Require	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Import	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	References	@References
ref	0	Stdlib	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Require	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Import	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Program	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Program.Program.html#
def	0	PreservationProgressReferences	coq-UseAuto-PreservationProgressReferences
ref	0	STLCRef	#coq-References-STLCRef
ref	0	store_weakening	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	extends_refl	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	:	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	core	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 49)`. -/
def b49 : String := r#"
def	0	preservation	coq-UseAuto-PreservationProgressReferences_2e_preservation
ref	0	:	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	ST	coq-UseAuto-ST_3a_110
def	0	t	coq-UseAuto-t_3a_111
def	0	t'	coq-UseAuto-t_27__3a_112
def	0	T	coq-UseAuto-T_3a_113
def	0	st	coq-UseAuto-st_3a_114
def	0	st'	coq-UseAuto-st_27__3a_115
ref	0	,	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	<{	#coq-References-cbaa1f8bc179dbc82b6e88bc5725d6fc
ref	0	empty	@References
ref	0	/	#coq-References-cbaa1f8bc179dbc82b6e88bc5725d6fc
ref	0	ST	#coq-UseAuto-ST_3a_110
ref	0	|--	#coq-References-cbaa1f8bc179dbc82b6e88bc5725d6fc
ref	0	t	#coq-UseAuto-t_3a_111
ref	0	\	#coq-References-cbaa1f8bc179dbc82b6e88bc5725d6fc
ref	0	in	#coq-References-cbaa1f8bc179dbc82b6e88bc5725d6fc
ref	0	T	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	}>	#coq-References-cbaa1f8bc179dbc82b6e88bc5725d6fc
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	store_well_typed	#coq-References-STLCRef_2e_store_well_typed
ref	0	ST	#coq-UseAuto-ST_3a_110
ref	0	st	#coq-UseAuto-st_3a_114
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	t	#coq-UseAuto-t_3a_111
ref	0	/	#coq-References-52c1db39972e4cbec4580651bf814ae4
ref	0	st	#coq-UseAuto-st_3a_114
ref	0	-->	#coq-References-52c1db39972e4cbec4580651bf814ae4
ref	0	t'	#coq-UseAuto-t_27__3a_112
ref	0	/	#coq-References-52c1db39972e4cbec4580651bf814ae4
ref	0	st'	#coq-UseAuto-st_27__3a_115
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	ST'	coq-UseAuto-ST_27__3a_116
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	extends	#coq-References-STLCRef_2e_extends
ref	0	ST'	#coq-UseAuto-ST_27__3a_116
ref	0	ST	#coq-UseAuto-ST_3a_110
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	<{	#coq-References-cbaa1f8bc179dbc82b6e88bc5725d6fc
ref	0	empty	@References
ref	0	/	#coq-References-cbaa1f8bc179dbc82b6e88bc5725d6fc
ref	0	ST'	#coq-UseAuto-ST_27__3a_116
ref	0	|--	#coq-References-cbaa1f8bc179dbc82b6e88bc5725d6fc
ref	0	t'	#coq-UseAuto-t_27__3a_112
ref	0	\	#coq-References-cbaa1f8bc179dbc82b6e88bc5725d6fc
ref	0	in	#coq-References-cbaa1f8bc179dbc82b6e88bc5725d6fc
ref	0	T	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	}>	#coq-References-cbaa1f8bc179dbc82b6e88bc5725d6fc
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	store_well_typed	#coq-References-STLCRef_2e_store_well_typed
ref	0	ST'	#coq-UseAuto-ST_27__3a_116
ref	0	st'	#coq-UseAuto-st_27__3a_115
ref	0	Proof	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	remember	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	as	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Gamma	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	introv	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Ht	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	gen	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	t'	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	induction	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Ht	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	introv	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	HST	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Hstep	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	subst	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Gamma	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	inverts	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Hstep	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	eauto	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∃	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	ST	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	inverts	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Ht₁	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	splits	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	×	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	applys	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	×	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	substitution_preserves_typing	#coq-References-STLCRef_2e_substitution_preserves_typing
ref	0	-	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	forwards	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	:	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	IHHt1	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	eauto	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	eauto	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	eauto	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	jauto_set_hyps	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	intros	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	jauto_set_goal	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	intros	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	eauto	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	eauto	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	eauto	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	forwards	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	*:	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	IHHt2	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	forwards	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	*:	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	IHHt	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	forwards	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	*:	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	IHHt	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	forwards	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	*:	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	IHHt1	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	forwards	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	*:	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	IHHt2	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	forwards	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	*:	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	IHHt1	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	+	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∃	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	ST	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	T₁	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	)	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	inverts	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	keep	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	HST	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	splits	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	apply	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	extends_app	#coq-References-STLCRef_2e_extends_app
ref	0	applys_eq	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	T_Loc	#coq-References-STLCRef_2e_T_Loc
ref	0	unfold	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	store_Tlookup	#coq-References-STLCRef_2e_store_Tlookup
ref	0	rewrite	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	<-	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	rewrite	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	×	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	app_nth2	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#app_nth2
ref	0	rewrite	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Nat.sub_diag	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#Nat.sub_diag
ref	0	simpl	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	reflexivity	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	rewrite	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	length_app	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#length_app
ref	0	simpl	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	lia	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	apply	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	×	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	store_well_typed_app	#coq-References-STLCRef_2e_store_well_typed_app
ref	0	-	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	forwards	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	*:	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	IHHt	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	+	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∃	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	ST	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	splits	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	×	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	lets	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	[	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	_	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Hsty	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	]:	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	HST	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	applys_eq	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	×	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Hsty	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	inverts	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	×	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Ht	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	forwards	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	*:	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	IHHt	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	+	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∃	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	ST	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	splits	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	×	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	applys	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	×	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	assign_pres_store_typing	#coq-References-STLCRef_2e_assign_pres_store_typing
ref	0	inverts	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	×	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Ht₁	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	forwards	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	*:	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	IHHt1	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	forwards	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	*:	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	IHHt2	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Qed	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 50)`. -/
def b50 : String := r#"
def	0	nth_eq_last'	coq-UseAuto-PreservationProgressReferences_2e_nth_eq_last_27_
ref	0	:	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	A	coq-UseAuto-A_3a_117
ref	0	:	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Type	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	l	coq-UseAuto-l_3a_118
ref	0	:	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	A	#coq-UseAuto-A_3a_117
ref	0	)	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	x	coq-UseAuto-x_3a_119
def	0	d	coq-UseAuto-d_3a_120
ref	0	:	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	A	#coq-UseAuto-A_3a_117
ref	0	)	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	n	coq-UseAuto-n_3a_121
ref	0	:	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	),	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	n	#coq-UseAuto-n_3a_121
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	length	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#length
ref	0	l	#coq-UseAuto-l_3a_118
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nth	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#nth
ref	0	n	#coq-UseAuto-n_3a_121
ref	0	(	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	l	#coq-UseAuto-l_3a_118
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	x	#coq-UseAuto-x_3a_119
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	)	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	d	#coq-UseAuto-d_3a_120
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	x	#coq-UseAuto-x_3a_119
ref	0	Proof	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	intros	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	subst	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	apply	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	nth_eq_last	#coq-References-STLCRef_2e_nth_eq_last
ref	0	Qed	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 51)`. -/
def b51 : String := r#"
def	0	preservation_ref	coq-UseAuto-PreservationProgressReferences_2e_preservation_ref
ref	0	:	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	st	coq-UseAuto-st_3a_122
ref	0	:	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	store	#coq-References-STLCRef_2e_store
ref	0	)	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	ST	coq-UseAuto-ST_3a_123
ref	0	:	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	store_ty	#coq-References-STLCRef_2e_store_ty
ref	0	)	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	T₁	coq-UseAuto-T1_3a_124
ref	0	,	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	length	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#length
ref	0	ST	#coq-UseAuto-ST_3a_123
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	length	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#length
ref	0	st	#coq-UseAuto-st_3a_122
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	<{{	#coq-References-b8bd85c69d93fc885e7dec768fce25c3
ref	0	Ref	#coq-References-STLCRef_2e__3a_stlc_ty_3a__3a__27_Ref_27__x
ref	0	T₁	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	}}>	#coq-References-b8bd85c69d93fc885e7dec768fce25c3
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	<{{	#coq-References-b8bd85c69d93fc885e7dec768fce25c3
ref	0	Ref	#coq-References-STLCRef_2e__3a_stlc_ty_3a__3a__27_Ref_27__x
ref	0	$(	#coq-References-2ea41b7f7d9693afc27abaeac8132606
ref	0	store_Tlookup	#coq-References-STLCRef_2e_store_Tlookup
ref	0	(	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	length	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#length
ref	0	st	#coq-UseAuto-st_3a_122
ref	0	)	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	ST	#coq-UseAuto-ST_3a_123
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	T₁	#coq-UseAuto-T1_3a_124
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	)	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	#coq-References-2ea41b7f7d9693afc27abaeac8132606
ref	0	}}>	#coq-References-b8bd85c69d93fc885e7dec768fce25c3
ref	0	Proof	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	intros	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	dup	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	unfold	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	store_Tlookup	#coq-References-STLCRef_2e_store_Tlookup
ref	0	rewrite	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	×	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	nth_eq_last'	#coq-UseAuto-PreservationProgressReferences_2e_nth_eq_last_27_
ref	0	fequal	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	symmetry	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	apply	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	×	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	nth_eq_last'	#coq-UseAuto-PreservationProgressReferences_2e_nth_eq_last_27_
ref	0	Qed	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 52)`. -/
def b52 : String := r#"
def	0	preservation'	coq-UseAuto-PreservationProgressReferences_2e_preservation_27_
ref	0	:	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	ST	coq-UseAuto-ST_3a_125
def	0	t	coq-UseAuto-t_3a_126
def	0	t'	coq-UseAuto-t_27__3a_127
def	0	T	coq-UseAuto-T_3a_128
def	0	st	coq-UseAuto-st_3a_129
def	0	st'	coq-UseAuto-st_27__3a_130
ref	0	,	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	<{	#coq-References-cbaa1f8bc179dbc82b6e88bc5725d6fc
ref	0	empty	@References
ref	0	/	#coq-References-cbaa1f8bc179dbc82b6e88bc5725d6fc
ref	0	ST	#coq-UseAuto-ST_3a_125
ref	0	|--	#coq-References-cbaa1f8bc179dbc82b6e88bc5725d6fc
ref	0	t	#coq-UseAuto-t_3a_126
ref	0	\	#coq-References-cbaa1f8bc179dbc82b6e88bc5725d6fc
ref	0	in	#coq-References-cbaa1f8bc179dbc82b6e88bc5725d6fc
ref	0	T	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	}>	#coq-References-cbaa1f8bc179dbc82b6e88bc5725d6fc
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	store_well_typed	#coq-References-STLCRef_2e_store_well_typed
ref	0	ST	#coq-UseAuto-ST_3a_125
ref	0	st	#coq-UseAuto-st_3a_129
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	t	#coq-UseAuto-t_3a_126
ref	0	/	#coq-References-52c1db39972e4cbec4580651bf814ae4
ref	0	st	#coq-UseAuto-st_3a_129
ref	0	-->	#coq-References-52c1db39972e4cbec4580651bf814ae4
ref	0	t'	#coq-UseAuto-t_27__3a_127
ref	0	/	#coq-References-52c1db39972e4cbec4580651bf814ae4
ref	0	st'	#coq-UseAuto-st_27__3a_130
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	ST'	coq-UseAuto-ST_27__3a_131
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	extends	#coq-References-STLCRef_2e_extends
ref	0	ST'	#coq-UseAuto-ST_27__3a_131
ref	0	ST	#coq-UseAuto-ST_3a_125
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	<{	#coq-References-cbaa1f8bc179dbc82b6e88bc5725d6fc
ref	0	empty	@References
ref	0	/	#coq-References-cbaa1f8bc179dbc82b6e88bc5725d6fc
ref	0	ST'	#coq-UseAuto-ST_27__3a_131
ref	0	|--	#coq-References-cbaa1f8bc179dbc82b6e88bc5725d6fc
ref	0	t'	#coq-UseAuto-t_27__3a_127
ref	0	\	#coq-References-cbaa1f8bc179dbc82b6e88bc5725d6fc
ref	0	in	#coq-References-cbaa1f8bc179dbc82b6e88bc5725d6fc
ref	0	T	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	}>	#coq-References-cbaa1f8bc179dbc82b6e88bc5725d6fc
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	store_well_typed	#coq-References-STLCRef_2e_store_well_typed
ref	0	ST'	#coq-UseAuto-ST_27__3a_131
ref	0	st'	#coq-UseAuto-st_27__3a_130
ref	0	Proof	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	remember	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	as	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Gamma	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	introv	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Ht	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	gen	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	t'	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	induction	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Ht	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	introv	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	HST	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Hstep	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	subst	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Gamma	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	inverts	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Hstep	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	eauto	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∃	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	ST	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	inverts	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Ht₁	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	splits	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	×	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	applys	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	×	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	substitution_preserves_typing	#coq-References-STLCRef_2e_substitution_preserves_typing
ref	0	-	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	forwards	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	*:	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	IHHt1	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	forwards	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	*:	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	IHHt2	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	forwards	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	*:	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	IHHt	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	forwards	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	*:	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	IHHt	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	forwards	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	*:	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	IHHt1	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	forwards	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	*:	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	IHHt2	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	forwards	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	*:	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	IHHt1	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∃	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	ST	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	T₁	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	)	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	inverts	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	keep	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	HST	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	splits	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	apply	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	extends_app	#coq-References-STLCRef_2e_extends_app
ref	0	applys_eq	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	T_Loc	#coq-References-STLCRef_2e_T_Loc
ref	0	unfold	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	store_Tlookup	#coq-References-STLCRef_2e_store_Tlookup
ref	0	rewrite	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	×	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	nth_eq_last'	#coq-UseAuto-PreservationProgressReferences_2e_nth_eq_last_27_
ref	0	rewrite	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	length_app	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#length_app
ref	0	simpl	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	lia	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	apply	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	×	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	store_well_typed_app	#coq-References-STLCRef_2e_store_well_typed_app
ref	0	-	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	forwards	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	*:	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	IHHt	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∃	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	ST	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	splits	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	×	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	lets	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	[	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	_	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Hsty	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	]:	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	HST	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	applys_eq	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	×	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Hsty	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	inverts	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	×	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Ht	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	forwards	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	*:	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	IHHt	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∃	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	ST	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	splits	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	×	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	applys	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	×	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	assign_pres_store_typing	#coq-References-STLCRef_2e_assign_pres_store_typing
ref	0	inverts	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	×	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Ht₁	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	forwards	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	*:	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	IHHt1	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	forwards	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	*:	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	IHHt2	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Qed	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 53)`. -/
def b53 : String := r#"
def	0	progress	coq-UseAuto-PreservationProgressReferences_2e_progress
ref	0	:	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	ST	coq-UseAuto-ST_3a_132
def	0	t	coq-UseAuto-t_3a_133
def	0	T	coq-UseAuto-T_3a_134
def	0	st	coq-UseAuto-st_3a_135
ref	0	,	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	<{	#coq-References-cbaa1f8bc179dbc82b6e88bc5725d6fc
ref	0	empty	@References
ref	0	/	#coq-References-cbaa1f8bc179dbc82b6e88bc5725d6fc
ref	0	ST	#coq-UseAuto-ST_3a_132
ref	0	|--	#coq-References-cbaa1f8bc179dbc82b6e88bc5725d6fc
ref	0	t	#coq-UseAuto-t_3a_133
ref	0	\	#coq-References-cbaa1f8bc179dbc82b6e88bc5725d6fc
ref	0	in	#coq-References-cbaa1f8bc179dbc82b6e88bc5725d6fc
ref	0	T	#coq-References-STLCRef_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	}>	#coq-References-cbaa1f8bc179dbc82b6e88bc5725d6fc
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	store_well_typed	#coq-References-STLCRef_2e_store_well_typed
ref	0	ST	#coq-UseAuto-ST_3a_132
ref	0	st	#coq-UseAuto-st_3a_135
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	value	#coq-References-STLCRef_2e_value
ref	0	t	#coq-UseAuto-t_3a_133
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	t'	coq-UseAuto-t_27__3a_136
def	0	st'	coq-UseAuto-st_27__3a_137
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	t	#coq-UseAuto-t_3a_133
ref	0	/	#coq-References-52c1db39972e4cbec4580651bf814ae4
ref	0	st	#coq-UseAuto-st_3a_135
ref	0	-->	#coq-References-52c1db39972e4cbec4580651bf814ae4
ref	0	t'	#coq-UseAuto-t_27__3a_136
ref	0	/	#coq-References-52c1db39972e4cbec4580651bf814ae4
ref	0	st'	#coq-UseAuto-st_27__3a_137
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Proof	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	introv	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	Ht	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	HST	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	remember	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	as	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	Gamma	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	induction	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	Ht	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	;	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	subst	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	Gamma	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	;	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	tryfalse	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	;	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	try	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	solve	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	[	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	left	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	*]	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	-	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	right	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	destruct	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	×	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	IHHt1	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	as	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	[	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	K	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	|]	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	inverts	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	K	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	;	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	inverts	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	Ht₁	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	destruct	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	×	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	IHHt2	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	-	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	right	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	destruct	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	×	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	IHHt	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	as	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	[	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	K	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	|]	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	inverts	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	K	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	;	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	try	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	solve	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	[	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	inverts	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	Ht	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	]	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	eauto	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	-	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	right	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	destruct	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	×	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	IHHt	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	as	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	[	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	K	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	|]	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	inverts	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	K	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	;	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	try	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	solve	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	[	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	inverts	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	Ht	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	]	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	eauto	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	-	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	right	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	destruct	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	×	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	IHHt1	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	as	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	[	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	K	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	|]	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	inverts	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	K	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	;	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	try	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	solve	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	[	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	inverts	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	Ht₁	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	]	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	destruct	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	×	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	IHHt2	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	as	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	[	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	M	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	|]	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	inverts	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	M	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	;	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	try	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	solve	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	[	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	inverts	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	Ht₂	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	]	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	eauto	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	-	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	right	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	destruct	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	×	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	IHHt1	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	as	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	[	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	K	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	|]	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	inverts	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	K	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	;	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	try	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	solve	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	[	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	inverts	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	Ht₁	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	]	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	destruct	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	×	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	n	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	-	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	right	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	destruct	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	×	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	IHHt	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	-	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	right	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	destruct	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	×	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	IHHt	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	as	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	[	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	K	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	|]	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	inverts	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	K	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	;	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	inverts	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	Ht	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	as	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	M	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	inverts	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	HST	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	as	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	N	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	rewrite	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	×	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	N	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	in	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	M	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	-	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	right	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	destruct	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	×	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	IHHt1	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	as	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	[	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	K	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	|]	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	destruct	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	×	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	IHHt2	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	inverts	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	K	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	;	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	inverts	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	Ht₁	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	as	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	M	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	inverts	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	HST	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	as	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	N	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	rewrite	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	×	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	N	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	in	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	M	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	Qed	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	PreservationProgressReferences	#coq-UseAuto-PreservationProgressReferences
"#

/-- Links of the Coq block `(links := 54)`. -/
def b54 : String := r#"
ref	0	PLF	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	Require	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	Sub	@Sub
def	0	SubtypingInversion	coq-UseAuto-SubtypingInversion
ref	0	Sub.STLCSub	#coq-Sub-STLCSub
"#

/-- Links of the Coq block `(links := 55)`. -/
def b55 : String := r#"
def	0	abs_arrow	coq-UseAuto-SubtypingInversion_2e_abs_arrow
ref	0	:	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	∀	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
def	0	x	coq-UseAuto-x_3a_138
def	0	S₁	coq-UseAuto-S1_3a_139
def	0	s₂	coq-UseAuto-s2_3a_140
def	0	T₁	coq-UseAuto-T1_3a_141
def	0	T₂	coq-UseAuto-T2_3a_142
ref	0	,	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	<{	#coq-Sub-83f8221c7458188353e1a1786ae3fa1d
ref	0	empty	@Sub
ref	0	|--	#coq-Sub-83f8221c7458188353e1a1786ae3fa1d
ref	0	\	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	x	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	:	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	S₁	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	,	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	s₂	#coq-UseAuto-s2_3a_140
ref	0	\	#coq-Sub-83f8221c7458188353e1a1786ae3fa1d
ref	0	in	#coq-Sub-83f8221c7458188353e1a1786ae3fa1d
ref	0	T₁	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	→	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x__27_-_3e__27__x
ref	0	T₂	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	}>	#coq-Sub-83f8221c7458188353e1a1786ae3fa1d
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	T₁	#coq-UseAuto-T1_3a_141
ref	0	<:	#coq-Sub-STLCSub_2e__3a__3a__3a_x__27__3c__3a__27__x
ref	0	S₁	#coq-UseAuto-S1_3a_139
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	<{	#coq-Sub-83f8221c7458188353e1a1786ae3fa1d
ref	0	x	#coq-UseAuto-x_3a_138
ref	0	S₁	#coq-UseAuto-S1_3a_139
ref	0	|--	#coq-Sub-83f8221c7458188353e1a1786ae3fa1d
ref	0	s₂	#coq-UseAuto-s2_3a_140
ref	0	\	#coq-Sub-83f8221c7458188353e1a1786ae3fa1d
ref	0	in	#coq-Sub-83f8221c7458188353e1a1786ae3fa1d
ref	0	T₂	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	}>	#coq-Sub-83f8221c7458188353e1a1786ae3fa1d
ref	0	Proof	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	with	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	eauto	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	intros	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	x	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	S₁	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	s₂	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	T₁	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	T₂	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	Hty	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	apply	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	typing_inversion_abs	#coq-Sub-STLCSub_2e_typing_inversion_abs
ref	0	in	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	Hty	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	destruct	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	Hty	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	as	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	[	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	S₂	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	[	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	Hsub	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	Hty1	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	]]	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	apply	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	sub_inversion_arrow	#coq-Sub-STLCSub_2e_sub_inversion_arrow
ref	0	in	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	Hsub	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	destruct	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	Hsub	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	as	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	[	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	U₁	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	[	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	U₂	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	[	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	Heq	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	[	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	Hsub1	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	Hsub2	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	]]]]	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	injection	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	Heq	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	as	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	Heq	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	;	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	subst	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	Qed	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
"#

/-- Links of the Coq block `(links := 56)`. -/
def b56 : String := r#"
def	0	abs_arrow'	coq-UseAuto-SubtypingInversion_2e_abs_arrow_27_
ref	0	:	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	∀	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
def	0	x	coq-UseAuto-x_3a_143
def	0	S₁	coq-UseAuto-S1_3a_144
def	0	s₂	coq-UseAuto-s2_3a_145
def	0	T₁	coq-UseAuto-T1_3a_146
def	0	T₂	coq-UseAuto-T2_3a_147
ref	0	,	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	<{	#coq-Sub-83f8221c7458188353e1a1786ae3fa1d
ref	0	empty	@Sub
ref	0	|--	#coq-Sub-83f8221c7458188353e1a1786ae3fa1d
ref	0	\	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	x	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	:	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	S₁	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	,	#coq-Sub-634b98585e3a0b3e795bd87f5e4ff95e
ref	0	s₂	#coq-UseAuto-s2_3a_145
ref	0	\	#coq-Sub-83f8221c7458188353e1a1786ae3fa1d
ref	0	in	#coq-Sub-83f8221c7458188353e1a1786ae3fa1d
ref	0	T₁	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	→	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x__27_-_3e__27__x
ref	0	T₂	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	}>	#coq-Sub-83f8221c7458188353e1a1786ae3fa1d
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	T₁	#coq-UseAuto-T1_3a_146
ref	0	<:	#coq-Sub-STLCSub_2e__3a__3a__3a_x__27__3c__3a__27__x
ref	0	S₁	#coq-UseAuto-S1_3a_144
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	<{	#coq-Sub-83f8221c7458188353e1a1786ae3fa1d
ref	0	x	#coq-UseAuto-x_3a_143
ref	0	S₁	#coq-UseAuto-S1_3a_144
ref	0	|--	#coq-Sub-83f8221c7458188353e1a1786ae3fa1d
ref	0	s₂	#coq-UseAuto-s2_3a_145
ref	0	\	#coq-Sub-83f8221c7458188353e1a1786ae3fa1d
ref	0	in	#coq-Sub-83f8221c7458188353e1a1786ae3fa1d
ref	0	T₂	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	}>	#coq-Sub-83f8221c7458188353e1a1786ae3fa1d
ref	0	SubtypingInversion	#coq-UseAuto-SubtypingInversion
"#

/-- Links of the Coq block `(links := 57)`. -/
def b57 : String := r#"
def	0	order_matters_1	coq-UseAuto-order_matters_1
def	0	P	coq-UseAuto-P_3a_148
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	n	coq-UseAuto-n_3a_149
def	0	m	coq-UseAuto-m_3a_150
ref	0	P	#coq-UseAuto-P_3a_148
ref	0	m	#coq-UseAuto-m_3a_150
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	m	#coq-UseAuto-m_3a_150
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-UseAuto-P_3a_148
ref	0	n	#coq-UseAuto-n_3a_149
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-UseAuto-P_3a_148
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-UseAuto-P_3a_148
def	0	order_matters_2	coq-UseAuto-order_matters_2
def	0	P	coq-UseAuto-P_3a_151
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	n	coq-UseAuto-n_3a_152
def	0	m	coq-UseAuto-m_3a_153
ref	0	m	#coq-UseAuto-m_3a_153
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-UseAuto-P_3a_151
ref	0	m	#coq-UseAuto-m_3a_153
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-UseAuto-P_3a_151
ref	0	n	#coq-UseAuto-n_3a_152
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-UseAuto-P_3a_151
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-UseAuto-P_3a_151
"#

/-- Links of the Coq block `(links := 58)`. -/
def b58 : String := r#"
def	0	P	coq-UseAuto-P
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	myFact	coq-UseAuto-myFact
def	0	x	coq-UseAuto-x_3a_156
ref	0	x	#coq-UseAuto-x_3a_156
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-UseAuto-P
ref	0	x	#coq-UseAuto-x_3a_156
"#

/-- Links of the Coq block `(links := 59)`. -/
def b59 : String := r#"
def	0	demo_hint_unfold_goal_1	coq-UseAuto-demo_hint_unfold_goal_1
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	x	coq-UseAuto-x_3a_157
ref	0	P	#coq-UseAuto-P
ref	0	x	#coq-UseAuto-x_3a_157
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	myFact	#coq-UseAuto-myFact
ref	0	myFact	#coq-UseAuto-myFact
"#

/-- Links of the Coq block `(links := 60)`. -/
def b60 : String := r#"
ref	0	myFact	#coq-UseAuto-myFact
"#

/-- Links of the Coq block `(links := 61)`. -/
def b61 : String := r#"
def	0	demo_hint_unfold_goal_2	coq-UseAuto-demo_hint_unfold_goal_2
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	x	coq-UseAuto-x_3a_158
ref	0	P	#coq-UseAuto-P
ref	0	x	#coq-UseAuto-x_3a_158
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	myFact	#coq-UseAuto-myFact
"#

/-- Links of the Coq block `(links := 62)`. -/
def b62 : String := r#"
def	0	demo_hint_unfold_context_1	coq-UseAuto-demo_hint_unfold_context_1
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	True	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#True
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	myFact	#coq-UseAuto-myFact
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-UseAuto-P
ref	0	myFact	#coq-UseAuto-myFact
"#

/-- Links of the Coq block `(links := 63)`. -/
def b63 : String := r#"
def	0	demo_hint_unfold_context_2	coq-UseAuto-demo_hint_unfold_context_2
ref	0	myFact	#coq-UseAuto-myFact
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-UseAuto-P
"#

/-- Links of the Coq block `(links := 64)`. -/
def b64 : String := r#"
def	0	le_not_gt	coq-UseAuto-le_not_gt
def	0	x	coq-UseAuto-x_3a_159
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x	#coq-UseAuto-x_3a_159
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	x	#coq-UseAuto-x_3a_159
ref	0	>	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'>'_x
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
"#

/-- Links of the Coq block `(links := 65)`. -/
def b65 : String := r#"
def	0	gt_not_le	coq-UseAuto-gt_not_le
def	0	x	coq-UseAuto-x_3a_162
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x	#coq-UseAuto-x_3a_162
ref	0	>	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'>'_x
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	x	#coq-UseAuto-x_3a_162
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
"#

/-- Links of the Coq block `(links := 66)`. -/
def b66 : String := r#"
def	0	le_gt_false	coq-UseAuto-le_gt_false
def	0	x	coq-UseAuto-x_3a_165
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x	#coq-UseAuto-x_3a_165
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x	#coq-UseAuto-x_3a_165
ref	0	>	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'>'_x
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
"#

/-- Links of the Coq block `(links := 67)`. -/
def b67 : String := r#"
def	0	DemoAbsurd1	coq-UseAuto-DemoAbsurd1
"#

/-- Links of the Coq block `(links := 68)`. -/
def b68 : String := r#"
def	0	demo_auto_absurd_1	coq-UseAuto-demo_auto_absurd_1
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	x	coq-UseAuto-x_3a_168
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	x	#coq-UseAuto-x_3a_168
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	x	#coq-UseAuto-x_3a_168
ref	0	>	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'>'_x
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
ref	0	le_not_gt	#coq-UseAuto-le_not_gt
"#

/-- Links of the Coq block `(links := 69)`. -/
def b69 : String := r#"
def	0	demo_auto_absurd_2	coq-UseAuto-demo_auto_absurd_2
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	x	coq-UseAuto-x_3a_169
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	x	#coq-UseAuto-x_3a_169
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	x	#coq-UseAuto-x_3a_169
ref	0	>	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'>'_x
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
"#

/-- Links of the Coq block `(links := 70)`. -/
def b70 : String := r#"
ref	0	DemoAbsurd1	#coq-UseAuto-DemoAbsurd1
"#

/-- Links of the Coq block `(links := 71)`. -/
def b71 : String := r#"
def	0	demo_false	coq-UseAuto-demo_false
def	0	x	coq-UseAuto-x_3a_170
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x	#coq-UseAuto-x_3a_170
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x	#coq-UseAuto-x_3a_170
ref	0	>	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'>'_x
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	le_gt_false	#coq-UseAuto-le_gt_false
ref	0	le_gt_false	#coq-UseAuto-le_gt_false
ref	0	le_gt_false	#coq-UseAuto-le_gt_false
ref	0	le_not_gt	#coq-UseAuto-le_not_gt
"#

/-- Links of the Coq block `(links := 72)`. -/
def b72 : String := r#"
def	0	typ	coq-UseAuto-typ
def	0	subtype	coq-UseAuto-subtype
ref	0	typ	#coq-UseAuto-typ
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	typ	#coq-UseAuto-typ
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	subtype_refl	coq-UseAuto-subtype_refl
def	0	T	coq-UseAuto-T_3a_175
ref	0	subtype	#coq-UseAuto-subtype
ref	0	T	#coq-UseAuto-T_3a_175
ref	0	T	#coq-UseAuto-T_3a_175
def	0	subtype_trans	coq-UseAuto-subtype_trans
def	0	S	coq-UseAuto-S_3a_178
def	0	T	coq-UseAuto-T_3a_179
def	0	U	coq-UseAuto-U_3a_180
ref	0	subtype	#coq-UseAuto-subtype
ref	0	S	#coq-UseAuto-S_3a_178
ref	0	T	#coq-UseAuto-T_3a_179
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	subtype	#coq-UseAuto-subtype
ref	0	T	#coq-UseAuto-T_3a_179
ref	0	U	#coq-UseAuto-U_3a_180
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	subtype	#coq-UseAuto-subtype
ref	0	S	#coq-UseAuto-S_3a_178
ref	0	U	#coq-UseAuto-U_3a_180
"#

/-- Links of the Coq block `(links := 73)`. -/
def b73 : String := r#"
def	0	HintsTransitivity	coq-UseAuto-HintsTransitivity
"#

/-- Links of the Coq block `(links := 74)`. -/
def b74 : String := r#"
def	0	transitivity_bad_hint_1	coq-UseAuto-transitivity_bad_hint_1
def	0	S	coq-UseAuto-S_3a_183
def	0	T	coq-UseAuto-T_3a_184
ref	0	subtype	#coq-UseAuto-subtype
ref	0	S	#coq-UseAuto-S_3a_183
ref	0	T	#coq-UseAuto-T_3a_184
"#

/-- Links of the Coq block `(links := 75)`. -/
def b75 : String := r#"
ref	0	HintsTransitivity	#coq-UseAuto-HintsTransitivity
"#

/-- Links of the Coq block `(links := 76)`. -/
def b76 : String := r#"
ref	0	subtype	#coq-UseAuto-subtype
ref	0	subtype	#coq-UseAuto-subtype
ref	0	subtype_trans	#coq-UseAuto-subtype_trans
ref	0	subtype	#coq-UseAuto-subtype
ref	0	subtype_trans	#coq-UseAuto-subtype_trans
"#

/-- Links of the Coq block `(links := 77)`. -/
def b77 : String := r#"
def	0	transitivity_workaround_1	coq-UseAuto-transitivity_workaround_1
def	0	T₁	coq-UseAuto-T1_3a_185
def	0	T₂	coq-UseAuto-T2_3a_186
def	0	T₃	coq-UseAuto-T3_3a_187
def	0	T₄	coq-UseAuto-T4_3a_188
ref	0	subtype	#coq-UseAuto-subtype
ref	0	T₁	#coq-UseAuto-T1_3a_185
ref	0	T₂	#coq-UseAuto-T2_3a_186
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	subtype	#coq-UseAuto-subtype
ref	0	T₂	#coq-UseAuto-T2_3a_186
ref	0	T₃	#coq-UseAuto-T3_3a_187
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	subtype	#coq-UseAuto-subtype
ref	0	T₃	#coq-UseAuto-T3_3a_187
ref	0	T₄	#coq-UseAuto-T4_3a_188
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	subtype	#coq-UseAuto-subtype
ref	0	T₁	#coq-UseAuto-T1_3a_185
ref	0	T₄	#coq-UseAuto-T4_3a_188
"#

/-- Links of the Coq block `(links := 78)`. -/
def b78 : String := r#"
def	0	transitivity_workaround_2	coq-UseAuto-transitivity_workaround_2
def	0	S	coq-UseAuto-S_3a_189
def	0	T	coq-UseAuto-T_3a_190
ref	0	subtype	#coq-UseAuto-subtype
ref	0	S	#coq-UseAuto-S_3a_189
ref	0	T	#coq-UseAuto-T_3a_190
"#

/-- Links of the Coq block `(links := 79)`. -/
def b79 : String := r#"
ref	0	Lia	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.micromega.Lia.html#
"#

/-- Links of the Coq block `(links := 80)`. -/
def b80 : String := r#"
def	0	lia_demo_1	coq-UseAuto-lia_demo_1
def	0	x	coq-UseAuto-x_3a_191
def	0	y	coq-UseAuto-y_3a_192
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	y	#coq-UseAuto-y_3a_192
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x	#coq-UseAuto-x_3a_191
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	x	#coq-UseAuto-x_3a_191
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	y	#coq-UseAuto-y_3a_192
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x	#coq-UseAuto-x_3a_191
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x	#coq-UseAuto-x_3a_191
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
"#

/-- Links of the Coq block `(links := 81)`. -/
def b81 : String := r#"
def	0	lia_demo_2	coq-UseAuto-lia_demo_2
def	0	x	coq-UseAuto-x_3a_193
def	0	y	coq-UseAuto-y_3a_194
def	0	z	coq-UseAuto-z_3a_195
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x	#coq-UseAuto-x_3a_193
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	y	#coq-UseAuto-y_3a_194
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	z	#coq-UseAuto-z_3a_195
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	z	#coq-UseAuto-z_3a_195
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x	#coq-UseAuto-x_3a_193
ref	0	-	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'-'_x
ref	0	y	#coq-UseAuto-y_3a_194
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x	#coq-UseAuto-x_3a_193
ref	0	-	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'-'_x
ref	0	z	#coq-UseAuto-z_3a_195
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
"#

/-- Links of the Coq block `(links := 82)`. -/
def b82 : String := r#"
def	0	lia_demo_3	coq-UseAuto-lia_demo_3
def	0	x	coq-UseAuto-x_3a_196
def	0	y	coq-UseAuto-y_3a_197
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x	#coq-UseAuto-x_3a_196
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	y	#coq-UseAuto-y_3a_197
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	y	#coq-UseAuto-y_3a_197
ref	0	-	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'-'_x
ref	0	x	#coq-UseAuto-x_3a_196
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
"#

/-- Links of the Coq block `(links := 83)`. -/
def b83 : String := r#"
def	0	lia_demo_4	coq-UseAuto-lia_demo_4
def	0	x	coq-UseAuto-x_3a_198
def	0	y	coq-UseAuto-y_3a_199
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	P	coq-UseAuto-P_3a_200
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x	#coq-UseAuto-x_3a_198
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	y	#coq-UseAuto-y_3a_199
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	y	#coq-UseAuto-y_3a_199
ref	0	-	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'-'_x
ref	0	x	#coq-UseAuto-x_3a_198
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-UseAuto-P_3a_200
"#

/-- Links of the Coq block `(links := 84)`. -/
def b84 : String := r#"
ref	0	ZArith	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.ZArith.html#
def	0	RingDemo	coq-UseAuto-RingDemo
def	0	ring_demo	coq-UseAuto-RingDemo_2e_ring_demo
def	0	x	coq-UseAuto-x_3a_201
def	0	y	coq-UseAuto-y_3a_202
def	0	z	coq-UseAuto-z_3a_203
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
ref	0	x	#coq-UseAuto-x_3a_201
ref	0	×	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#d3ea1afb7d81263dc23c4eb0da2a3c4e
ref	0	(	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#d3ea1afb7d81263dc23c4eb0da2a3c4e
ref	0	y	#coq-UseAuto-y_3a_202
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	z	#coq-UseAuto-z_3a_203
ref	0	)	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#d3ea1afb7d81263dc23c4eb0da2a3c4e
ref	0	-	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	z	#coq-UseAuto-z_3a_203
ref	0	×	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#d3ea1afb7d81263dc23c4eb0da2a3c4e
ref	0	×	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#d3ea1afb7d81263dc23c4eb0da2a3c4e
ref	0	x	#coq-UseAuto-x_3a_201
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	x	#coq-UseAuto-x_3a_201
ref	0	×	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#d3ea1afb7d81263dc23c4eb0da2a3c4e
ref	0	y	#coq-UseAuto-y_3a_202
ref	0	-	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	×	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#d3ea1afb7d81263dc23c4eb0da2a3c4e
ref	0	x	#coq-UseAuto-x_3a_201
ref	0	×	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#d3ea1afb7d81263dc23c4eb0da2a3c4e
ref	0	z	#coq-UseAuto-z_3a_203
ref	0	RingDemo	#coq-UseAuto-RingDemo
"#

/-- Links of the Coq block `(links := 85)`. -/
def b85 : String := r#"
def	0	congruence_demo_1	coq-UseAuto-congruence_demo_1
def	0	f	coq-UseAuto-f_3a_204
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	g	coq-UseAuto-g_3a_205
def	0	h	coq-UseAuto-h_3a_206
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	x	coq-UseAuto-x_3a_207
def	0	y	coq-UseAuto-y_3a_208
def	0	z	coq-UseAuto-z_3a_209
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	f	#coq-UseAuto-f_3a_204
ref	0	g	#coq-UseAuto-g_3a_205
ref	0	x	#coq-UseAuto-x_3a_207
ref	0	g	#coq-UseAuto-g_3a_205
ref	0	y	#coq-UseAuto-y_3a_208
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	z	#coq-UseAuto-z_3a_209
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	g	#coq-UseAuto-g_3a_205
ref	0	x	#coq-UseAuto-x_3a_207
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	g	#coq-UseAuto-g_3a_205
ref	0	y	#coq-UseAuto-y_3a_208
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	h	#coq-UseAuto-h_3a_206
ref	0	z	#coq-UseAuto-z_3a_209
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	f	#coq-UseAuto-f_3a_204
ref	0	h	#coq-UseAuto-h_3a_206
ref	0	z	#coq-UseAuto-z_3a_209
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	z	#coq-UseAuto-z_3a_209
"#

/-- Links of the Coq block `(links := 86)`. -/
def b86 : String := r#"
def	0	congruence_demo_2	coq-UseAuto-congruence_demo_2
def	0	f	coq-UseAuto-f_3a_210
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	g	coq-UseAuto-g_3a_211
def	0	h	coq-UseAuto-h_3a_212
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	x	coq-UseAuto-x_3a_213
def	0	y	coq-UseAuto-y_3a_214
def	0	z	coq-UseAuto-z_3a_215
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	a	coq-UseAuto-a_3a_216
ref	0	g	#coq-UseAuto-g_3a_211
ref	0	a	#coq-UseAuto-a_3a_216
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	h	#coq-UseAuto-h_3a_212
ref	0	a	#coq-UseAuto-a_3a_216
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	f	#coq-UseAuto-f_3a_210
ref	0	g	#coq-UseAuto-g_3a_211
ref	0	x	#coq-UseAuto-x_3a_213
ref	0	g	#coq-UseAuto-g_3a_211
ref	0	y	#coq-UseAuto-y_3a_214
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	z	#coq-UseAuto-z_3a_215
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	g	#coq-UseAuto-g_3a_211
ref	0	x	#coq-UseAuto-x_3a_213
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	f	#coq-UseAuto-f_3a_210
ref	0	h	#coq-UseAuto-h_3a_212
ref	0	y	#coq-UseAuto-y_3a_214
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	z	#coq-UseAuto-z_3a_215
"#

/-- Links of the Coq block `(links := 87)`. -/
def b87 : String := r#"
def	0	congruence_demo_4	coq-UseAuto-congruence_demo_4
def	0	f	coq-UseAuto-f_3a_217
def	0	g	coq-UseAuto-g_3a_218
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	a	coq-UseAuto-a_3a_219
ref	0	f	#coq-UseAuto-f_3a_217
ref	0	a	#coq-UseAuto-a_3a_219
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	g	#coq-UseAuto-g_3a_218
ref	0	a	#coq-UseAuto-a_3a_219
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	f	#coq-UseAuto-f_3a_217
ref	0	g	#coq-UseAuto-g_3a_218
ref	0	g	#coq-UseAuto-g_3a_218
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	g	#coq-UseAuto-g_3a_218
ref	0	f	#coq-UseAuto-f_3a_217
ref	0	f	#coq-UseAuto-f_3a_217
"#

/-- Links of the Coq block `(links := 88)`. -/
def b88 : String := r#"
def	0	congruence_demo_3	coq-UseAuto-congruence_demo_3
def	0	f	coq-UseAuto-f_3a_220
def	0	g	coq-UseAuto-g_3a_221
def	0	h	coq-UseAuto-h_3a_222
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	x	coq-UseAuto-x_3a_223
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	a	coq-UseAuto-a_3a_224
ref	0	f	#coq-UseAuto-f_3a_220
ref	0	a	#coq-UseAuto-a_3a_224
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	h	#coq-UseAuto-h_3a_222
ref	0	a	#coq-UseAuto-a_3a_224
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	g	#coq-UseAuto-g_3a_221
ref	0	x	#coq-UseAuto-x_3a_223
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	f	#coq-UseAuto-f_3a_220
ref	0	x	#coq-UseAuto-x_3a_223
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	g	#coq-UseAuto-g_3a_221
ref	0	x	#coq-UseAuto-x_3a_223
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	h	#coq-UseAuto-h_3a_222
ref	0	x	#coq-UseAuto-x_3a_223
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
"#

end PLF.UseAuto.CoqLinks

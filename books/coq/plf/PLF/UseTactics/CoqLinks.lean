/-!
The identifier links of the Coq blocks of `PLF.UseTactics`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace PLF.UseTactics.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	Set	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Warnings	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Stdlib	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Require	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Import	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Arith	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.Arith.html#
ref	0	PLF	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Require	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	PLF	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Require	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Stlc	@Stlc
ref	0	PLF	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Require	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Types	@Types
ref	0	PLF	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Require	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Smallstep	@Smallstep
ref	0	PLF	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Require	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	LibTactics	@LibTactics
ref	0	PLF	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Require	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Equiv	@Equiv
ref	0	PLF	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Require	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	References	@References
ref	0	PLF	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Require	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Hoare	@Hoare
ref	0	PLF	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Require	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Sub	@Sub
ref	0	LibTactics	@LibTactics
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	IntrovExamples	coq-UseTactics-IntrovExamples
ref	0	Equiv	@Equiv
ref	0	Stlc	@Stlc
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	ceval_deterministic	coq-UseTactics-IntrovExamples_2e_ceval_deterministic
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	∀	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
def	0	c	coq-UseTactics-c_3a_1
def	0	st	coq-UseTactics-st_3a_2
def	0	st₁	coq-UseTactics-st1_3a_3
def	0	st₂	coq-UseTactics-st2_3a_4
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	st	#coq-UseTactics-st_3a_2
ref	0	c	#coq-UseTactics-c_3a_1
ref	0	st₁	#coq-UseTactics-st1_3a_3
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-UseTactics-st_3a_2
ref	0	c	#coq-UseTactics-c_3a_1
ref	0	st₂	#coq-UseTactics-st2_3a_4
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st₁	#coq-UseTactics-st1_3a_3
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	st₂	#coq-UseTactics-st2_3a_4
ref	0	Proof	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	introv	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	E₁	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	E₂	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Abort	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	dist_exists_or	coq-UseTactics-IntrovExamples_2e_dist_exists_or
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	∀	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	(	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
def	0	X	coq-UseTactics-X_3a_5
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Type	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	)	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	(	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
def	0	P	coq-UseTactics-P_3a_6
def	0	Q	coq-UseTactics-Q_3a_7
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	X	#coq-UseTactics-X_3a_5
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Prop	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	),	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	x	coq-UseTactics-x_3a_8
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	P	#coq-UseTactics-P_3a_6
ref	0	x	#coq-UseTactics-x_3a_8
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	Q	#coq-UseTactics-Q_3a_7
ref	0	x	#coq-UseTactics-x_3a_8
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	x	coq-UseTactics-x_3a_9
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	P	#coq-UseTactics-P_3a_6
ref	0	x	#coq-UseTactics-x_3a_9
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	x	coq-UseTactics-x_3a_10
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	Q	#coq-UseTactics-Q_3a_7
ref	0	x	#coq-UseTactics-x_3a_10
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	Proof	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	introv	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Abort	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	ceval_deterministic'	coq-UseTactics-IntrovExamples_2e_ceval_deterministic_27_
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	∀	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
def	0	c	coq-UseTactics-c_3a_11
def	0	st	coq-UseTactics-st_3a_12
def	0	st₁	coq-UseTactics-st1_3a_13
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-UseTactics-st_3a_12
ref	0	c	#coq-UseTactics-c_3a_11
ref	0	st₁	#coq-UseTactics-st1_3a_13
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∀	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
def	0	st₂	coq-UseTactics-st2_3a_14
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-UseTactics-st_3a_12
ref	0	c	#coq-UseTactics-c_3a_11
ref	0	st₂	#coq-UseTactics-st2_3a_14
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st₁	#coq-UseTactics-st1_3a_13
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	st₂	#coq-UseTactics-st2_3a_14
ref	0	Proof	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	introv	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	E₁	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	E₂	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Abort	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	exists_impl	coq-UseTactics-IntrovExamples_2e_exists_impl
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	∀	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
def	0	X	coq-UseTactics-X_3a_15
ref	0	(	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
def	0	P	coq-UseTactics-P_3a_16
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	X	#coq-UseTactics-X_3a_15
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Prop	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	)	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	(	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
def	0	Q	coq-UseTactics-Q_3a_17
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Prop	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	)	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	(	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
def	0	R	coq-UseTactics-R_3a_18
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Prop	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	),	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∀	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
def	0	x	coq-UseTactics-x_3a_19
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	P	#coq-UseTactics-P_3a_16
ref	0	x	#coq-UseTactics-x_3a_19
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-UseTactics-Q_3a_17
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	((	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	x	coq-UseTactics-x_3a_20
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	P	#coq-UseTactics-P_3a_16
ref	0	x	#coq-UseTactics-x_3a_20
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-UseTactics-Q_3a_17
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Proof	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	introv	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	[	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	H₂	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	]	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	eauto	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Qed	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
ref	0	IntrovExamples	#coq-UseTactics-IntrovExamples
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	InvertsExamples	coq-UseTactics-InvertsExamples
ref	0	Equiv	@Equiv
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	skip_left	coq-UseTactics-InvertsExamples_2e_skip_left
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	∀	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
def	0	c	coq-UseTactics-c_3a_21
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	cequiv	#coq-Equiv-cequiv
ref	0	c	#coq-UseTactics-c_3a_21
ref	0	c	#coq-UseTactics-c_3a_21
ref	0	Proof	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	introv	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	split	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	;	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	intros	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	H	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	dup	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	-	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	inversion	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	H	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	subst	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	inversion	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	H₂	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	subst	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	assumption	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	-	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	inverts	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	H	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	inverts	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	H₂	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	assumption	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Abort	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	ceval_deterministic	coq-UseTactics-InvertsExamples_2e_ceval_deterministic
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	∀	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
def	0	c	coq-UseTactics-c_3a_22
def	0	st	coq-UseTactics-st_3a_23
def	0	st₁	coq-UseTactics-st1_3a_24
def	0	st₂	coq-UseTactics-st2_3a_25
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	st	#coq-UseTactics-st_3a_23
ref	0	c	#coq-UseTactics-c_3a_22
ref	0	st₁	#coq-UseTactics-st1_3a_24
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-UseTactics-st_3a_23
ref	0	c	#coq-UseTactics-c_3a_22
ref	0	st₂	#coq-UseTactics-st2_3a_25
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st₁	#coq-UseTactics-st1_3a_24
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	st₂	#coq-UseTactics-st2_3a_25
ref	0	Proof	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	introv	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	E₁	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	E₂	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	generalize	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	dependent	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	st₂	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	induction	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	E₁	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	;	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	intros	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	st₂	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	E₂	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	admit	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	admit	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	dup	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	-	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	inversion	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	E₂	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	subst	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	admit	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	-	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	inverts	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	E₂	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	admit	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Abort	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
def	0	ceval_deterministic'	coq-UseTactics-InvertsExamples_2e_ceval_deterministic_27_
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	∀	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
def	0	c	coq-UseTactics-c_3a_26
def	0	st	coq-UseTactics-st_3a_27
def	0	st₁	coq-UseTactics-st1_3a_28
def	0	st₂	coq-UseTactics-st2_3a_29
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	st	#coq-UseTactics-st_3a_27
ref	0	c	#coq-UseTactics-c_3a_26
ref	0	st₁	#coq-UseTactics-st1_3a_28
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-UseTactics-st_3a_27
ref	0	c	#coq-UseTactics-c_3a_26
ref	0	st₂	#coq-UseTactics-st2_3a_29
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st₁	#coq-UseTactics-st1_3a_28
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	st₂	#coq-UseTactics-st2_3a_29
ref	0	Proof	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	introv	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	E₁	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	E₂	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	generalize	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	dependent	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	st₂	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	induction	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	E₁	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	;	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	intros	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	st₂	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	E₂	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	;	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	inverts	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	E₂	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	as	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	-	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	reflexivity	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	-	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	subst	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	n	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	reflexivity	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	-	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	intros	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	st₃	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Red1	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Red2	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	assert	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	(	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	st'	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	st₃	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	)	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	as	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	EQ₁	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	{	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	apply	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	IHE1_1	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	;	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	assumption	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	}	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	subst	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	st₃	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	apply	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	IHE1_2	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	assumption	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	-	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	intros	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	apply	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	IHE1	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	assumption	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	-	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	intros	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	rewrite	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	H	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	in	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	H₅	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	inversion	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	H₅	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Abort	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	skip_left'	coq-UseTactics-InvertsExamples_2e_skip_left_27_
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	∀	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
def	0	c	coq-UseTactics-c_3a_30
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	cequiv	#coq-Equiv-cequiv
ref	0	c	#coq-UseTactics-c_3a_30
ref	0	c	#coq-UseTactics-c_3a_30
ref	0	Proof	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	introv	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	split	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	;	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	intros	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	H	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	inverts	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	H	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	as	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	U	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	V	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	inverts	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	U	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	assumption	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Abort	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	InvertsExamples	#coq-UseTactics-InvertsExamples
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	InvertsExamples1	coq-UseTactics-InvertsExamples1
ref	0	Types	@Types
ref	0	Stlc	@Stlc
ref	0	STLC	#coq-Stlc-STLC
def	0	typing_nonexample_1	coq-UseTactics-InvertsExamples1_2e_typing_nonexample_1
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	T	coq-UseTactics-T_3a_31
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	<{	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	empty	#coq-Stlc-STLC_2e__3a_stlc_tm_3a_stlc_scope_3a__27_empty_27_
ref	0	|--	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	\	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a__27_Bool_27_
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	\	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	y	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a__27_Bool_27_
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	(	#coq-Stlc-ee761bd2b91585ccfcc0efd42588b256
ref	0	x	@Stlc
ref	0	y	@Stlc
ref	0	)	#coq-Stlc-ee761bd2b91585ccfcc0efd42588b256
ref	0	\	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	in	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	T	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	}>	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	dup	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	3	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	intros	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Hc	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	destruct	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Hc	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	as	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	[	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	T	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Hc	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	]	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	inversion	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Hc	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	subst	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	clear	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Hc	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	inversion	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H₄	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	subst	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	clear	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H₄	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	inversion	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H₅	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	subst	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	clear	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H₅	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H₄	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	inversion	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H₂	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	subst	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	clear	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H₂	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	discriminate	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H₁	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	intros	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	C	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	destruct	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	C	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	inverts	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	as	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H₁	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	inverts	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H₁	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	as	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H₂	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	inverts	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H₂	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	as	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H₃	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H₄	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	inverts	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H₃	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	as	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H₅	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	inverts	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H₅	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	intros	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	C	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	destruct	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	C	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	inverts	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	as	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	inverts	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	as	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	inverts	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	as	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H₁	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H₂	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	inverts	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H₁	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	as	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H₁	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	inverts	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H₁	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Qed	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	InvertsExamples1	#coq-UseTactics-InvertsExamples1
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
def	0	NaryExamples	coq-UseTactics-NaryExamples
ref	0	References	@References
ref	0	Smallstep	@Smallstep
ref	0	STLCRef	#coq-References-STLCRef
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
def	0	demo_splits	coq-UseTactics-NaryExamples_2e_demo_splits
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	n	coq-UseTactics-n_3a_32
def	0	m	coq-UseTactics-m_3a_33
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	n	#coq-UseTactics-n_3a_32
ref	0	>	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'>'_x
ref	0	0	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	n	#coq-UseTactics-n_3a_32
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	m	#coq-UseTactics-m_3a_33
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	m	#coq-UseTactics-m_3a_33
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	n	#coq-UseTactics-n_3a_32
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	10	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	m	#coq-UseTactics-m_3a_33
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	3	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	intros	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	splits	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Abort	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
def	0	demo_branch	coq-UseTactics-NaryExamples_2e_demo_branch
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	n	coq-UseTactics-n_3a_34
def	0	m	coq-UseTactics-m_3a_35
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	n	#coq-UseTactics-n_3a_34
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	m	#coq-UseTactics-m_3a_35
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	n	#coq-UseTactics-n_3a_34
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-UseTactics-m_3a_35
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	m	#coq-UseTactics-m_3a_35
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	n	#coq-UseTactics-n_3a_34
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	intros	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	destruct	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	lt_eq_lt_dec	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.Compare_dec.html#lt_eq_lt_dec
ref	0	n	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	m	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	as	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	[	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	[	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H₁	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	|	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H₂	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	]|	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H₃	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	]	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	branch	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	1	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	apply	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H₁	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	branch	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	2	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	apply	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H₂	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	branch	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	3	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	apply	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H₃	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Qed	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	NaryExamples	#coq-UseTactics-NaryExamples
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
def	0	EqualityExamples	coq-UseTactics-EqualityExamples
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
def	0	mult_0_plus	coq-UseTactics-EqualityExamples_2e_mult_0_plus
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	n	coq-UseTactics-n_3a_36
def	0	m	coq-UseTactics-m_3a_37
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	0	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-UseTactics-n_3a_36
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	m	#coq-UseTactics-m_3a_37
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-UseTactics-n_3a_36
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	m	#coq-UseTactics-m_3a_37
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	dup	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	intros	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	n	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	m	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	assert	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	0	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	reflexivity	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	rewrite	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	→	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	reflexivity	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	intros	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	n	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	m	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	asserts_rewrite	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(0	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	reflexivity	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	reflexivity	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Qed	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
def	0	mult_0_plus''	coq-UseTactics-EqualityExamples_2e_mult_0_plus_27__27_
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	u	coq-UseTactics-u_3a_38
def	0	v	coq-UseTactics-v_3a_39
def	0	w	coq-UseTactics-w_3a_40
def	0	x	coq-UseTactics-x_3a_41
def	0	y	coq-UseTactics-y_3a_42
def	0	z	coq-UseTactics-z_3a_43
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	u	#coq-UseTactics-u_3a_38
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	v	#coq-UseTactics-v_3a_39
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	w	#coq-UseTactics-w_3a_40
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	x	#coq-UseTactics-x_3a_41
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	y	#coq-UseTactics-y_3a_42
ref	0	)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	z	#coq-UseTactics-z_3a_43
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	intros	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	asserts_rewrite	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	a	coq-UseTactics-a_3a_44
def	0	b	coq-UseTactics-b_3a_45
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	a	#coq-UseTactics-a_3a_44
ref	0	*(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	b	#coq-UseTactics-b_3a_45
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	a	#coq-UseTactics-a_3a_44
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	b	#coq-UseTactics-b_3a_45
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	a	#coq-UseTactics-a_3a_44
ref	0	)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Abort	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
def	0	demo_fequals	coq-UseTactics-EqualityExamples_2e_demo_fequals
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	a	coq-UseTactics-a_3a_48
def	0	b	coq-UseTactics-b_3a_49
def	0	c	coq-UseTactics-c_3a_50
def	0	d	coq-UseTactics-d_3a_51
def	0	e	coq-UseTactics-e_3a_52
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	f	coq-UseTactics-f_3a_53
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	),	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	a	#coq-UseTactics-a_3a_48
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	1	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	b	#coq-UseTactics-b_3a_49
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	e	#coq-UseTactics-e_3a_52
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	e	#coq-UseTactics-e_3a_52
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	2	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	f	#coq-UseTactics-f_3a_53
ref	0	a	#coq-UseTactics-a_3a_48
ref	0	b	#coq-UseTactics-b_3a_49
ref	0	c	#coq-UseTactics-c_3a_50
ref	0	d	#coq-UseTactics-d_3a_51
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	f	#coq-UseTactics-f_3a_53
ref	0	1	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	2	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	c	#coq-UseTactics-c_3a_50
ref	0	4	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	intros	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	fequals	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Abort	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
def	0	big_expression_using	coq-UseTactics-EqualityExamples_2e_big_expression_using
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	demo_applys_eq_1	coq-UseTactics-EqualityExamples_2e_demo_applys_eq_1
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	P	coq-UseTactics-P_3a_56
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Prop	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	x	coq-UseTactics-x_3a_57
def	0	y	coq-UseTactics-y_3a_58
def	0	z	coq-UseTactics-z_3a_59
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	P	#coq-UseTactics-P_3a_56
ref	0	x	#coq-UseTactics-x_3a_57
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	big_expression_using	#coq-UseTactics-EqualityExamples_2e_big_expression_using
ref	0	z	#coq-UseTactics-z_3a_59
ref	0	)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-UseTactics-P_3a_56
ref	0	x	#coq-UseTactics-x_3a_57
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	big_expression_using	#coq-UseTactics-EqualityExamples_2e_big_expression_using
ref	0	y	#coq-UseTactics-y_3a_58
ref	0	)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	introv	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	dup	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	assert	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Eq	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	big_expression_using	#coq-UseTactics-EqualityExamples_2e_big_expression_using
ref	0	y	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	big_expression_using	#coq-UseTactics-EqualityExamples_2e_big_expression_using
ref	0	z	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	admit	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	rewrite	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Eq	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	apply	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	applys_eq	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	admit	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Abort	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 22)`. -/
def b22 : String := r#"
def	0	demo_applys_eq_2	coq-UseTactics-EqualityExamples_2e_demo_applys_eq_2
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	P	coq-UseTactics-P_3a_60
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Prop	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	x₁	coq-UseTactics-x1_3a_61
def	0	x₂	coq-UseTactics-x2_3a_62
def	0	y₁	coq-UseTactics-y1_3a_63
def	0	y₂	coq-UseTactics-y2_3a_64
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	P	#coq-UseTactics-P_3a_60
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	big_expression_using	#coq-UseTactics-EqualityExamples_2e_big_expression_using
ref	0	x₂	#coq-UseTactics-x2_3a_62
ref	0	)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	big_expression_using	#coq-UseTactics-EqualityExamples_2e_big_expression_using
ref	0	y₂	#coq-UseTactics-y2_3a_64
ref	0	)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-UseTactics-P_3a_60
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	big_expression_using	#coq-UseTactics-EqualityExamples_2e_big_expression_using
ref	0	x₁	#coq-UseTactics-x1_3a_61
ref	0	)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	big_expression_using	#coq-UseTactics-EqualityExamples_2e_big_expression_using
ref	0	y₁	#coq-UseTactics-y1_3a_63
ref	0	)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	introv	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	applys_eq	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Abort	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	EqualityExamples	#coq-UseTactics-EqualityExamples
"#

/-- Links of the Coq block `(links := 23)`. -/
def b23 : String := r#"
def	0	UnfoldsExample	coq-UseTactics-UnfoldsExample
ref	0	Hoare	@Hoare
"#

/-- Links of the Coq block `(links := 24)`. -/
def b24 : String := r#"
def	0	bexp_eval_true	coq-UseTactics-UnfoldsExample_2e_bexp_eval_true
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	b	coq-UseTactics-b_3a_65
def	0	st	coq-UseTactics-st_3a_66
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	st	#coq-UseTactics-st_3a_66
ref	0	b	#coq-UseTactics-b_3a_65
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	bassertion	#coq-Hoare-bassertion
ref	0	b	#coq-UseTactics-b_3a_65
ref	0	)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	st	#coq-UseTactics-st_3a_66
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	intros	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	b	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	st	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Hbe	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	dup	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	unfold	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	bassertion	#coq-Hoare-bassertion
ref	0	assumption	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	unfolds	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	assumption	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Qed	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 25)`. -/
def b25 : String := r#"
ref	0	UnfoldsExample	#coq-UseTactics-UnfoldsExample
"#

/-- Links of the Coq block `(links := 26)`. -/
def b26 : String := r#"
def	0	demo_false	coq-UseTactics-demo_false
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	n	coq-UseTactics-n_3a_67
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-UseTactics-n_3a_67
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	1	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-UseTactics-n_3a_67
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	0	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	intros	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	destruct	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	n	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	reflexivity	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	false	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Qed	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 27)`. -/
def b27 : String := r#"
def	0	demo_false_arg	coq-UseTactics-demo_false_arg
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	n	coq-UseTactics-n_3a_68
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	n	#coq-UseTactics-n_3a_68
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	0	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	3	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	0	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	4	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	0	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	intros	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	L	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	false	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	apply	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	L	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Qed	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 28)`. -/
def b28 : String := r#"
def	0	demo_tryfalse	coq-UseTactics-demo_tryfalse
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	n	coq-UseTactics-n_3a_69
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-UseTactics-n_3a_69
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	1	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-UseTactics-n_3a_69
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	0	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	intros	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	destruct	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	n	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	tryfalse	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	reflexivity	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Qed	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 29)`. -/
def b29 : String := r#"
def	0	GenExample	coq-UseTactics-GenExample
ref	0	Stlc	@Stlc
ref	0	STLC	#coq-Stlc-STLC
def	0	substitution_preserves_typing	coq-UseTactics-GenExample_2e_substitution_preserves_typing
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	Gamma	coq-UseTactics-Gamma_3a_70
def	0	x	coq-UseTactics-x_3a_71
def	0	U	coq-UseTactics-U_3a_72
def	0	t	coq-UseTactics-t_3a_73
def	0	v	coq-UseTactics-v_3a_74
def	0	T	coq-UseTactics-T_3a_75
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	<{	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	x	#coq-UseTactics-x_3a_71
ref	0	U	#coq-UseTactics-U_3a_72
ref	0	Gamma	#coq-UseTactics-Gamma_3a_70
ref	0	|--	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	t	#coq-UseTactics-t_3a_73
ref	0	\	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	in	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	T	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	}>	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	<{	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	empty	#coq-Stlc-STLC_2e__3a_stlc_tm_3a_stlc_scope_3a__27_empty_27_
ref	0	|--	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	v	#coq-UseTactics-v_3a_74
ref	0	\	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	in	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	U	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	}>	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	<{	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	Gamma	#coq-UseTactics-Gamma_3a_70
ref	0	|--	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	[	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	x	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	:=	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	v	#coq-UseTactics-v_3a_74
ref	0	]	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	t	#coq-UseTactics-t_3a_73
ref	0	\	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	in	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	T	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	}>	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	Proof	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	dup	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	intros	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Gamma	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	x	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	U	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	t	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	v	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	T	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Ht	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Hv	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	generalize	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	dependent	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Gamma	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	generalize	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	dependent	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	T	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	induction	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	t	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	intros	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	T	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Gamma	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	inversion	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	clear	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	subst	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	simpl	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	eauto	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	admit	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	admit	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	introv	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Ht	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Hv	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	gen	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Gamma	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	T	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	induction	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	t	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	intros	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	S	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Gamma	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	inversion	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	clear	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	subst	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	simpl	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	eauto	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	admit	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	admit	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Abort	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	GenExample	#coq-UseTactics-GenExample
"#

/-- Links of the Coq block `(links := 30)`. -/
def b30 : String := r#"
def	0	SkipExample	coq-UseTactics-SkipExample
"#

/-- Links of the Coq block `(links := 31)`. -/
def b31 : String := r#"
def	0	demo_admits	coq-UseTactics-SkipExample_2e_demo_admits
ref	0	:	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	True	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#True
ref	0	Proof	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	admits	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	:	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	n	coq-UseTactics-n_3a_76
def	0	m	coq-UseTactics-m_3a_77
ref	0	:	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	,	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	0	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-UseTactics-n_3a_76
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	m	#coq-UseTactics-m_3a_77
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-UseTactics-n_3a_76
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	m	#coq-UseTactics-m_3a_77
ref	0	)	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Abort	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 32)`. -/
def b32 : String := r#"
def	0	mult_plus_0	coq-UseTactics-SkipExample_2e_mult_plus_0
ref	0	:	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	n	coq-UseTactics-n_3a_80
def	0	m	coq-UseTactics-m_3a_81
ref	0	:	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	,	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	n	#coq-UseTactics-n_3a_80
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	0	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	m	#coq-UseTactics-m_3a_81
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-UseTactics-n_3a_80
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	m	#coq-UseTactics-m_3a_81
ref	0	Proof	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	dup	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	3	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	intros	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	n	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	m	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	assert	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	:	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	n	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	0	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	admit	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	rewrite	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	→	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	clear	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	H	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	reflexivity	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	intros	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	n	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	m	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	admit_rewrite	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	n	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	0	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	reflexivity	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	intros	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	n	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	m	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	admit_rewrite	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	a	coq-UseTactics-a_3a_82
ref	0	,	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	a	#coq-UseTactics-a_3a_82
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	0	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	a	#coq-UseTactics-a_3a_82
ref	0	)	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	reflexivity	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Admitted	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 33)`. -/
def b33 : String := r#"
def	0	ceval_deterministic	coq-UseTactics-SkipExample_2e_ceval_deterministic
ref	0	:	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	c	coq-UseTactics-c_3a_84
def	0	st	coq-UseTactics-st_3a_85
def	0	st₁	coq-UseTactics-st1_3a_86
def	0	st₂	coq-UseTactics-st2_3a_87
ref	0	,	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	st	#coq-UseTactics-st_3a_85
ref	0	c	#coq-UseTactics-c_3a_84
ref	0	st₁	#coq-UseTactics-st1_3a_86
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-UseTactics-st_3a_85
ref	0	c	#coq-UseTactics-c_3a_84
ref	0	st₂	#coq-UseTactics-st2_3a_87
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st₁	#coq-UseTactics-st1_3a_86
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	st₂	#coq-UseTactics-st2_3a_87
ref	0	Proof	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	admit_goal	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	introv	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	E₁	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	E₂	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	gen	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	st₂	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	induction	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	E₁	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	introv	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	E₂	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	inverts	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	E₂	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	as	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	reflexivity	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	subst	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	n	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	reflexivity	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	intros	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	st₃	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Red1	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Red2	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	assert	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	st'	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	st₃	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	as	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	EQ₁	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	{	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	eapply	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	IH	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	eapply	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	E1_1	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	eapply	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Red1	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	}	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	subst	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	st₃	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	eapply	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	IH	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	eapply	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	E1_2	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	eapply	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Red2	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Abort	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	SkipExample	#coq-UseTactics-SkipExample
"#

/-- Links of the Coq block `(links := 34)`. -/
def b34 : String := r#"
def	0	SortExamples	coq-UseTactics-SortExamples
"#

/-- Links of the Coq block `(links := 35)`. -/
def b35 : String := r#"
def	0	ceval_deterministic	coq-UseTactics-SortExamples_2e_ceval_deterministic
ref	0	:	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	c	coq-UseTactics-c_3a_88
def	0	st	coq-UseTactics-st_3a_89
def	0	st₁	coq-UseTactics-st1_3a_90
def	0	st₂	coq-UseTactics-st2_3a_91
ref	0	,	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	st	#coq-UseTactics-st_3a_89
ref	0	c	#coq-UseTactics-c_3a_88
ref	0	st₁	#coq-UseTactics-st1_3a_90
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-UseTactics-st_3a_89
ref	0	c	#coq-UseTactics-c_3a_88
ref	0	st₂	#coq-UseTactics-st2_3a_91
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st₁	#coq-UseTactics-st1_3a_90
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	st₂	#coq-UseTactics-st2_3a_91
ref	0	Proof	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	intros	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	c	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	st	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	st₁	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	st₂	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	E₁	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	E₂	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	generalize	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	dependent	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	st₂	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	induction	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	E₁	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	intros	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	st₂	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	E₂	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	;	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	inverts	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	E₂	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	admit	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	admit	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	sort	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Abort	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	SortExamples	#coq-UseTactics-SortExamples
"#

/-- Links of the Coq block `(links := 36)`. -/
def b36 : String := r#"
def	0	ExamplesLets	coq-UseTactics-ExamplesLets
ref	0	Sub.STLCSub	#coq-Sub-STLCSub
ref	0	String	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#
def	0	typing_inversion_var	coq-UseTactics-ExamplesLets_2e_typing_inversion_var
ref	0	:	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	Gamma	coq-UseTactics-Gamma_3a_92
ref	0	(	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	x	coq-UseTactics-x_3a_93
ref	0	:	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	)	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	T	coq-UseTactics-T_3a_94
ref	0	,	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	<{	#coq-Sub-83f8221c7458188353e1a1786ae3fa1d
ref	0	Gamma	#coq-UseTactics-Gamma_3a_92
ref	0	|--	#coq-Sub-83f8221c7458188353e1a1786ae3fa1d
ref	0	x	#coq-UseTactics-x_3a_93
ref	0	\	#coq-Sub-83f8221c7458188353e1a1786ae3fa1d
ref	0	in	#coq-Sub-83f8221c7458188353e1a1786ae3fa1d
ref	0	T	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	}>	#coq-Sub-83f8221c7458188353e1a1786ae3fa1d
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	S	coq-UseTactics-S_3a_95
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	Gamma	#coq-UseTactics-Gamma_3a_92
ref	0	x	#coq-UseTactics-x_3a_93
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	S	#coq-UseTactics-S_3a_95
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	S	#coq-UseTactics-S_3a_95
ref	0	<:	#coq-Sub-STLCSub_2e__3a__3a__3a_x__27__3c__3a__27__x
ref	0	T	#coq-UseTactics-T_3a_94
"#

/-- Links of the Coq block `(links := 37)`. -/
def b37 : String := r#"
def	0	demo_lets_1	coq-UseTactics-ExamplesLets_2e_demo_lets_1
ref	0	:	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	G	coq-UseTactics-G_3a_98
ref	0	:	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	context	#coq-Sub-STLCSub_2e_context
ref	0	)	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	x	coq-UseTactics-x_3a_99
ref	0	:	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	)	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	T	coq-UseTactics-T_3a_100
ref	0	:	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	ty	#coq-Sub-STLCSub_2e_ty
ref	0	),	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	<{	#coq-Sub-83f8221c7458188353e1a1786ae3fa1d
ref	0	G	#coq-UseTactics-G_3a_98
ref	0	|--	#coq-Sub-83f8221c7458188353e1a1786ae3fa1d
ref	0	x	#coq-UseTactics-x_3a_99
ref	0	\	#coq-Sub-83f8221c7458188353e1a1786ae3fa1d
ref	0	in	#coq-Sub-83f8221c7458188353e1a1786ae3fa1d
ref	0	T	#coq-Sub-STLCSub_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	}>	#coq-Sub-83f8221c7458188353e1a1786ae3fa1d
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	True	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#True
ref	0	typing_inversion_var	#coq-UseTactics-ExamplesLets_2e_typing_inversion_var
ref	0	typing_inversion_var	#coq-UseTactics-ExamplesLets_2e_typing_inversion_var
"#

/-- Links of the Coq block `(links := 38)`. -/
def b38 : String := r#"
def	0	demo_lets_2	coq-UseTactics-ExamplesLets_2e_demo_lets_2
def	0	G	coq-UseTactics-G_3a_101
ref	0	context	#coq-Sub-STLCSub_2e_context
def	0	x	coq-UseTactics-x_3a_102
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
def	0	T	coq-UseTactics-T_3a_103
ref	0	ty	#coq-Sub-STLCSub_2e_ty
ref	0	True	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#True
ref	0	typing_inversion_var	#coq-UseTactics-ExamplesLets_2e_typing_inversion_var
ref	0	___	#coq-LibTactics-_3a__3a_ltac_scope_3a__27_____27_
"#

/-- Links of the Coq block `(links := 39)`. -/
def b39 : String := r#"
def	0	demo_lets_3	coq-UseTactics-ExamplesLets_2e_demo_lets_3
def	0	x	coq-UseTactics-x_3a_104
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	True	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#True
ref	0	typing_inversion_var	#coq-UseTactics-ExamplesLets_2e_typing_inversion_var
ref	0	___	#coq-LibTactics-_3a__3a_ltac_scope_3a__27_____27_
"#

/-- Links of the Coq block `(links := 40)`. -/
def b40 : String := r#"
def	0	demo_lets_4	coq-UseTactics-ExamplesLets_2e_demo_lets_4
ref	0	True	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#True
ref	0	typing_inversion_var	#coq-UseTactics-ExamplesLets_2e_typing_inversion_var
ref	0	___	#coq-LibTactics-_3a__3a_ltac_scope_3a__27_____27_
"#

/-- Links of the Coq block `(links := 41)`. -/
def b41 : String := r#"
def	0	demo_lets_5	coq-UseTactics-ExamplesLets_2e_demo_lets_5
ref	0	True	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#True
ref	0	typing_inversion_var	#coq-UseTactics-ExamplesLets_2e_typing_inversion_var
"#

/-- Links of the Coq block `(links := 42)`. -/
def b42 : String := r#"
def	0	demo_lets_underscore	coq-UseTactics-ExamplesLets_2e_demo_lets_underscore
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	n	coq-UseTactics-n_3a_105
def	0	m	coq-UseTactics-m_3a_106
ref	0	n	#coq-UseTactics-n_3a_105
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	m	#coq-UseTactics-m_3a_106
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-UseTactics-n_3a_105
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	m	#coq-UseTactics-m_3a_106
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	True	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#True
ref	0	__	#coq-LibTactics-_3a__3a_ltac_scope_3a__27____27_
"#

/-- Links of the Coq block `(links := 43)`. -/
def b43 : String := r#"
ref	0	ExamplesLets	#coq-UseTactics-ExamplesLets
"#

end PLF.UseTactics.CoqLinks

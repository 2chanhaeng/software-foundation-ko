/-!
The identifier links of the Coq blocks of `SLF.Repr`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace SLF.Repr.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	LibSepReference	@LibSepReference
ref	0	ProgramSyntax	#coq-LibSepReference-ProgramSyntax
ref	0	DemoPrograms	#coq-LibSepReference-DemoPrograms
ref	0	Basic	@Basic
ref	0	loc	#coq-LibSepReference-loc
ref	0	val	#coq-LibSepReference-val
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	head	coq-Repr-head
ref	0	field	#coq-LibSepReference-field
def	0	tail	coq-Repr-tail
ref	0	field	#coq-LibSepReference-field
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	MList	coq-Repr-MList
def	0	L	coq-Repr-L_3a_1
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	val	#coq-LibSepReference-val
def	0	p	coq-Repr-p_3a_2
ref	0	loc	#coq-LibSepReference-loc
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	L	#coq-Repr-L_3a_1
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	p	#coq-Repr-p_3a_2
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	null	#coq-LibSepReference-null
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	q	coq-Repr-q_3a_5
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-Repr-p_3a_2
ref	0	~~~>	#coq-LibSepReference-3a1f4def71aa7ea77c87b41e2bd7edb0
ref	0	`{	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	head	#coq-Repr-head
ref	0	:=	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	;	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	tail	#coq-Repr-tail
ref	0	:=	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	q	#coq-Repr-q_3a_5
ref	0	}	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	MList	@Repr
ref	0	q	#coq-Repr-q_3a_5
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	MList_nil	coq-Repr-MList_nil
def	0	p	coq-Repr-p_3a_6
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	MList	#coq-Repr-MList
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	p	#coq-Repr-p_3a_6
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	p	#coq-Repr-p_3a_6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	null	#coq-LibSepReference-null
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
def	0	MList_cons	coq-Repr-MList_cons
def	0	p	coq-Repr-p_3a_7
def	0	x	coq-Repr-x_3a_8
def	0	L'	coq-Repr-L_27__3a_9
ref	0	MList	#coq-Repr-MList
ref	0	x	#coq-Repr-x_3a_8
ref	0	L'	#coq-Repr-L_27__3a_9
ref	0	p	#coq-Repr-p_3a_7
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	q	coq-Repr-q_3a_10
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-Repr-p_3a_7
ref	0	~~~>	#coq-LibSepReference-3a1f4def71aa7ea77c87b41e2bd7edb0
ref	0	`{	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	head	#coq-Repr-head
ref	0	:=	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	x	#coq-Repr-x_3a_8
ref	0	;	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	tail	#coq-Repr-tail
ref	0	:=	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	q	#coq-Repr-q_3a_10
ref	0	}	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	MList	#coq-Repr-MList
ref	0	L'	#coq-Repr-L_27__3a_9
ref	0	q	#coq-Repr-q_3a_10
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	MList_if	coq-Repr-MList_if
def	0	p	coq-Repr-p_3a_11
ref	0	loc	#coq-LibSepReference-loc
def	0	L	coq-Repr-L_3a_12
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	val	#coq-LibSepReference-val
ref	0	(	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	MList	#coq-Repr-MList
ref	0	L	#coq-Repr-L_3a_12
ref	0	p	#coq-Repr-p_3a_11
ref	0	)	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	(	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	p	#coq-Repr-p_3a_11
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	null	#coq-LibSepReference-null
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	L	#coq-Repr-L_3a_12
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	x	coq-Repr-x_3a_13
def	0	q	coq-Repr-q_3a_14
def	0	L'	coq-Repr-L_27__3a_15
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	L	#coq-Repr-L_3a_12
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	x	#coq-Repr-x_3a_13
ref	0	L'	#coq-Repr-L_27__3a_15
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-Repr-p_3a_11
ref	0	~~~>	#coq-LibSepReference-3a1f4def71aa7ea77c87b41e2bd7edb0
ref	0	`{	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	head	#coq-Repr-head
ref	0	:=	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	x	#coq-Repr-x_3a_13
ref	0	;	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	tail	#coq-Repr-tail
ref	0	:=	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	q	#coq-Repr-q_3a_14
ref	0	}	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	MList	#coq-Repr-MList
ref	0	L'	#coq-Repr-L_27__3a_15
ref	0	q	#coq-Repr-q_3a_14
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	)	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
ref	0	MList	#coq-Repr-MList
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	append	coq-Repr-append
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fix	#coq-LibSepReference-06de39bf13088f4f90583983ce65e722
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p1_27_
ref	0	p₁	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p1_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p2_27_
ref	0	p₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p2_27_
ref	0	⇒	#coq-LibSepReference-06de39bf13088f4f90583983ce65e722
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q1_27_
ref	0	q₁	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q1_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p1_27_
ref	0	p₁	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p1_27_
ref	0	`.	#coq-LibSepReference-8e45340a54d108624916002b0e01c7ee
ref	0	tail	#coq-Repr-tail
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	b	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	(	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q1_27_
ref	0	q₁	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q1_27_
ref	0	=	#coq-LibSepReference-3fbef795df792463de2da5f563e20424
ref	0	null	#coq-LibSepReference-null
ref	0	)	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	if	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	b	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	then	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p1_27_
ref	0	p₁	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p1_27_
ref	0	`.	#coq-LibSepReference-ed9bce70f2e963efb3aa4cfc718e9949
ref	0	tail	#coq-Repr-tail
ref	0	:=	#coq-LibSepReference-ed9bce70f2e963efb3aa4cfc718e9949
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p2_27_
ref	0	p₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p2_27_
ref	0	else	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q1_27_
ref	0	q₁	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q1_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p2_27_
ref	0	p₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p2_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	triple_append	coq-Repr-triple_append
def	0	L₁	coq-Repr-L1_3a_16
def	0	L₂	coq-Repr-L2_3a_17
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	val	#coq-LibSepReference-val
def	0	p₁	coq-Repr-p1_3a_18
def	0	p₂	coq-Repr-p2_3a_19
ref	0	loc	#coq-LibSepReference-loc
ref	0	p₁	#coq-Repr-p1_3a_18
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	null	#coq-LibSepReference-null
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	append	#coq-Repr-append
ref	0	p₁	#coq-Repr-p1_3a_18
ref	0	p₂	#coq-Repr-p2_3a_19
ref	0	MList	#coq-Repr-MList
ref	0	L₁	#coq-Repr-L1_3a_16
ref	0	p₁	#coq-Repr-p1_3a_18
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	MList	#coq-Repr-MList
ref	0	L₂	#coq-Repr-L2_3a_17
ref	0	p₂	#coq-Repr-p2_3a_19
ref	0	MList	#coq-Repr-MList
ref	0	L₁	#coq-Repr-L1_3a_16
ref	0	L₂	#coq-Repr-L2_3a_17
ref	0	p₁	#coq-Repr-p1_3a_18
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
ref	0	MList_if	#coq-Repr-MList_if
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
ref	0	MList_if	#coq-Repr-MList_if
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
ref	0	MList_cons	#coq-Repr-MList_cons
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
ref	0	MList_cons	#coq-Repr-MList_cons
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	mnil	coq-Repr-mnil
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fun	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_u_27_
ref	0	u	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_u_27_
ref	0	⇒	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	null	#coq-LibSepReference-null
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
def	0	triple_mnil	coq-Repr-triple_mnil
ref	0	triple	#coq-LibSepReference-triple
ref	0	mnil	#coq-Repr-mnil
ref	0	()	#coq-LibSepReference-3127c6bc552ca21a494fc6e3474a507d
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
ref	0	funloc	#coq-Basic-41749fe005eef2f7f0316a63bdabe5a8
def	0	p	coq-Repr-p_3a_20
ref	0	⇒	#coq-Basic-41749fe005eef2f7f0316a63bdabe5a8
ref	0	MList	#coq-Repr-MList
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	p	#coq-Repr-p_3a_20
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
ref	0	MList_nil	#coq-Repr-MList_nil
ref	0	null	#coq-LibSepReference-null
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
def	0	triple_mnil'	coq-Repr-triple_mnil_27_
ref	0	triple	#coq-LibSepReference-triple
ref	0	mnil	#coq-Repr-mnil
ref	0	()	#coq-LibSepReference-3127c6bc552ca21a494fc6e3474a507d
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
ref	0	funloc	#coq-Basic-41749fe005eef2f7f0316a63bdabe5a8
def	0	p	coq-Repr-p_3a_23
ref	0	⇒	#coq-Basic-41749fe005eef2f7f0316a63bdabe5a8
ref	0	MList	#coq-Repr-MList
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	p	#coq-Repr-p_3a_23
ref	0	MList_nil	#coq-Repr-MList_nil
ref	0	null	#coq-LibSepReference-null
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
def	0	mcons	coq-Repr-mcons
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fun	#coq-LibSepReference-bfe3f2ff4c10f23c7c7f24aa5367bca5
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x_27_
ref	0	x	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	q	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	⇒	#coq-LibSepReference-bfe3f2ff4c10f23c7c7f24aa5367bca5
ref	0	`{	#coq-LibSepReference-af0cd7a27fb992cad1a6aae30c4dc671
ref	0	head	#coq-Repr-head
ref	0	:=	#coq-LibSepReference-af0cd7a27fb992cad1a6aae30c4dc671
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x_27_
ref	0	x	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x_27_
ref	0	;	#coq-LibSepReference-af0cd7a27fb992cad1a6aae30c4dc671
ref	0	tail	#coq-Repr-tail
ref	0	:=	#coq-LibSepReference-af0cd7a27fb992cad1a6aae30c4dc671
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	q	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	}	#coq-LibSepReference-af0cd7a27fb992cad1a6aae30c4dc671
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
def	0	triple_mcons	coq-Repr-triple_mcons
def	0	x	coq-Repr-x_3a_26
def	0	q	coq-Repr-q_3a_27
ref	0	triple	#coq-LibSepReference-triple
ref	0	mcons	#coq-Repr-mcons
ref	0	x	#coq-Repr-x_3a_26
ref	0	q	#coq-Repr-q_3a_27
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
ref	0	funloc	#coq-Basic-41749fe005eef2f7f0316a63bdabe5a8
def	0	p	coq-Repr-p_3a_28
ref	0	⇒	#coq-Basic-41749fe005eef2f7f0316a63bdabe5a8
ref	0	p	#coq-Repr-p_3a_28
ref	0	~~~>	#coq-LibSepReference-3a1f4def71aa7ea77c87b41e2bd7edb0
ref	0	`{	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	head	#coq-Repr-head
ref	0	:=	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	x	#coq-Repr-x_3a_26
ref	0	;	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	tail	#coq-Repr-tail
ref	0	:=	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	q	#coq-Repr-q_3a_27
ref	0	}	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
ref	0	triple_new_hrecord_2	#coq-LibSepReference-triple_new_hrecord_2
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
def	0	triple_mcons'	coq-Repr-triple_mcons_27_
def	0	L	coq-Repr-L_3a_31
def	0	x	coq-Repr-x_3a_32
def	0	q	coq-Repr-q_3a_33
ref	0	triple	#coq-LibSepReference-triple
ref	0	mcons	#coq-Repr-mcons
ref	0	x	#coq-Repr-x_3a_32
ref	0	q	#coq-Repr-q_3a_33
ref	0	MList	#coq-Repr-MList
ref	0	L	#coq-Repr-L_3a_31
ref	0	q	#coq-Repr-q_3a_33
ref	0	funloc	#coq-Basic-41749fe005eef2f7f0316a63bdabe5a8
def	0	p	coq-Repr-p_3a_34
ref	0	⇒	#coq-Basic-41749fe005eef2f7f0316a63bdabe5a8
ref	0	MList	#coq-Repr-MList
ref	0	x	#coq-Repr-x_3a_32
ref	0	L	#coq-Repr-L_3a_31
ref	0	p	#coq-Repr-p_3a_34
ref	0	triple_mcons	#coq-Repr-triple_mcons
ref	0	MList_cons	#coq-Repr-MList_cons
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
def	0	mcopy	coq-Repr-mcopy
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fix	#coq-LibSepReference-7809db93a49fc4341c1251bb4de79a62
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	⇒	#coq-LibSepReference-7809db93a49fc4341c1251bb4de79a62
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	b	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	(	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	=	#coq-LibSepReference-3fbef795df792463de2da5f563e20424
ref	0	null	#coq-LibSepReference-null
ref	0	)	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	if	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	b	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	then	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	mnil	#coq-Repr-mnil
ref	0	()	#coq-LibSepReference-71337baa9b3f1f61552031a8e9cb9237
ref	0	else	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x_27_
ref	0	x	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	`.	#coq-LibSepReference-8e45340a54d108624916002b0e01c7ee
ref	0	head	#coq-Repr-head
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	q	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	`.	#coq-LibSepReference-8e45340a54d108624916002b0e01c7ee
ref	0	tail	#coq-Repr-tail
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q2_27_
ref	0	q₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q2_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	(	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	q	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	)	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	mcons	#coq-Repr-mcons
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x_27_
ref	0	x	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q2_27_
ref	0	q₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q2_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 22)`. -/
def b22 : String := r#"
def	0	triple_mcopy	coq-Repr-triple_mcopy
def	0	L	coq-Repr-L_3a_37
def	0	p	coq-Repr-p_3a_38
ref	0	triple	#coq-LibSepReference-triple
ref	0	mcopy	#coq-Repr-mcopy
ref	0	p	#coq-Repr-p_3a_38
ref	0	MList	#coq-Repr-MList
ref	0	L	#coq-Repr-L_3a_37
ref	0	p	#coq-Repr-p_3a_38
ref	0	funloc	#coq-Basic-41749fe005eef2f7f0316a63bdabe5a8
def	0	p'	coq-Repr-p_27__3a_39
ref	0	⇒	#coq-Basic-41749fe005eef2f7f0316a63bdabe5a8
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	MList	#coq-Repr-MList
ref	0	L	#coq-Repr-L_3a_37
ref	0	p	#coq-Repr-p_3a_38
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	MList	#coq-Repr-MList
ref	0	L	#coq-Repr-L_3a_37
ref	0	p'	#coq-Repr-p_27__3a_39
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
"#

/-- Links of the Coq block `(links := 23)`. -/
def b23 : String := r#"
ref	0	MList_if	#coq-Repr-MList_if
"#

/-- Links of the Coq block `(links := 24)`. -/
def b24 : String := r#"
ref	0	MList_nil	#coq-Repr-MList_nil
ref	0	MList_cons	#coq-Repr-MList_cons
"#

/-- Links of the Coq block `(links := 25)`. -/
def b25 : String := r#"
def	0	triple_mcopy'	coq-Repr-triple_mcopy_27_
def	0	L	coq-Repr-L_3a_42
def	0	p	coq-Repr-p_3a_43
ref	0	triple	#coq-LibSepReference-triple
ref	0	mcopy	#coq-Repr-mcopy
ref	0	p	#coq-Repr-p_3a_43
ref	0	MList	#coq-Repr-MList
ref	0	L	#coq-Repr-L_3a_42
ref	0	p	#coq-Repr-p_3a_43
ref	0	funloc	#coq-Basic-41749fe005eef2f7f0316a63bdabe5a8
def	0	p'	coq-Repr-p_27__3a_44
ref	0	⇒	#coq-Basic-41749fe005eef2f7f0316a63bdabe5a8
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	MList	#coq-Repr-MList
ref	0	L	#coq-Repr-L_3a_42
ref	0	p	#coq-Repr-p_3a_43
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	MList	#coq-Repr-MList
ref	0	L	#coq-Repr-L_3a_42
ref	0	p'	#coq-Repr-p_27__3a_44
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	MList_if	#coq-Repr-MList_if
ref	0	MList_nil	#coq-Repr-MList_nil
ref	0	MList_cons	#coq-Repr-MList_cons
"#

/-- Links of the Coq block `(links := 26)`. -/
def b26 : String := r#"
def	0	mlength	coq-Repr-mlength
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fix	#coq-LibSepReference-7809db93a49fc4341c1251bb4de79a62
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	⇒	#coq-LibSepReference-7809db93a49fc4341c1251bb4de79a62
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	b	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	(	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	=	#coq-LibSepReference-3fbef795df792463de2da5f563e20424
ref	0	null	#coq-LibSepReference-null
ref	0	)	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	if	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	b	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	then	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	else	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	(	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	q	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	`.	#coq-LibSepReference-8e45340a54d108624916002b0e01c7ee
ref	0	tail	#coq-Repr-tail
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	q	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	+	#coq-LibSepReference-590da34eb63eef1c68773c655749c128
ref	0	)	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 27)`. -/
def b27 : String := r#"
def	0	triple_mlength	coq-Repr-triple_mlength
def	0	L	coq-Repr-L_3a_47
def	0	p	coq-Repr-p_3a_48
ref	0	triple	#coq-LibSepReference-triple
ref	0	mlength	#coq-Repr-mlength
ref	0	p	#coq-Repr-p_3a_48
ref	0	MList	#coq-Repr-MList
ref	0	L	#coq-Repr-L_3a_47
ref	0	p	#coq-Repr-p_3a_48
def	0	r	coq-Repr-r_3a_49
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Repr-r_3a_49
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	L	#coq-Repr-L_3a_47
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	MList	#coq-Repr-MList
ref	0	L	#coq-Repr-L_3a_47
ref	0	p	#coq-Repr-p_3a_48
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
"#

/-- Links of the Coq block `(links := 28)`. -/
def b28 : String := r#"
def	0	acclength	coq-Repr-acclength
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fix	#coq-LibSepReference-06de39bf13088f4f90583983ce65e722
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c_27_
ref	0	c	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	⇒	#coq-LibSepReference-06de39bf13088f4f90583983ce65e722
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	b	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	(	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	≠	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a_x__27__3c__3e__27__x
ref	0	null	#coq-LibSepReference-null
ref	0	)	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	if	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_end_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	b	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	then	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_end_27_
ref	0	incr	#coq-Basic-incr
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c_27_
ref	0	c	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c_27_
ref	0	;	#coq-LibSepReference-56accb00428c2a6753c1055752721c75
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	q	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	`.	#coq-LibSepReference-8e45340a54d108624916002b0e01c7ee
ref	0	tail	#coq-Repr-tail
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c_27_
ref	0	c	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	q	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	end	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_end_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
def	0	mlength'	coq-Repr-mlength_27_
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fun	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	⇒	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c_27_
ref	0	c	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	ref	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_ref_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	acclength	#coq-Repr-acclength
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c_27_
ref	0	c	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	;	#coq-LibSepReference-56accb00428c2a6753c1055752721c75
ref	0	get_and_free	#coq-Basic-get_and_free
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c_27_
ref	0	c	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 29)`. -/
def b29 : String := r#"
def	0	triple_mlength'	coq-Repr-triple_mlength_27_
def	0	L	coq-Repr-L_3a_50
def	0	p	coq-Repr-p_3a_51
ref	0	triple	#coq-LibSepReference-triple
ref	0	mlength'	#coq-Repr-mlength_27_
ref	0	p	#coq-Repr-p_3a_51
ref	0	MList	#coq-Repr-MList
ref	0	L	#coq-Repr-L_3a_50
ref	0	p	#coq-Repr-p_3a_51
def	0	r	coq-Repr-r_3a_52
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Repr-r_3a_52
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	L	#coq-Repr-L_3a_50
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	MList	#coq-Repr-MList
ref	0	L	#coq-Repr-L_3a_50
ref	0	p	#coq-Repr-p_3a_51
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
"#

/-- Links of the Coq block `(links := 30)`. -/
def b30 : String := r#"
def	0	mfree	coq-Repr-mfree
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fix	#coq-LibSepReference-7809db93a49fc4341c1251bb4de79a62
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	⇒	#coq-LibSepReference-7809db93a49fc4341c1251bb4de79a62
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	b	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	(	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	≠	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a_x__27__3c__3e__27__x
ref	0	null	#coq-LibSepReference-null
ref	0	)	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	if	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_end_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	b	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	then	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_end_27_
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	q	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	`.	#coq-LibSepReference-8e45340a54d108624916002b0e01c7ee
ref	0	tail	#coq-Repr-tail
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	delete	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_delete_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	;	#coq-LibSepReference-56accb00428c2a6753c1055752721c75
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	q	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	end	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_end_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 31)`. -/
def b31 : String := r#"
def	0	triple_mfree	coq-Repr-triple_mfree
def	0	L	coq-Repr-L_3a_53
def	0	p	coq-Repr-p_3a_54
ref	0	triple	#coq-LibSepReference-triple
ref	0	mfree	#coq-Repr-mfree
ref	0	p	#coq-Repr-p_3a_54
ref	0	MList	#coq-Repr-MList
ref	0	L	#coq-Repr-L_3a_53
ref	0	p	#coq-Repr-p_3a_54
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
"#

/-- Links of the Coq block `(links := 32)`. -/
def b32 : String := r#"
def	0	mrev_aux	coq-Repr-mrev_aux
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fix	#coq-LibSepReference-06de39bf13088f4f90583983ce65e722
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p1_27_
ref	0	p₁	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p1_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p2_27_
ref	0	p₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p2_27_
ref	0	⇒	#coq-LibSepReference-06de39bf13088f4f90583983ce65e722
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	b	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	(	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p2_27_
ref	0	p₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p2_27_
ref	0	=	#coq-LibSepReference-3fbef795df792463de2da5f563e20424
ref	0	null	#coq-LibSepReference-null
ref	0	)	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	if	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	b	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	then	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p1_27_
ref	0	p₁	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p1_27_
ref	0	else	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	(	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p3_27_
ref	0	p₃	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p3_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p2_27_
ref	0	p₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p2_27_
ref	0	`.	#coq-LibSepReference-8e45340a54d108624916002b0e01c7ee
ref	0	tail	#coq-Repr-tail
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p2_27_
ref	0	p₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p2_27_
ref	0	`.	#coq-LibSepReference-ed9bce70f2e963efb3aa4cfc718e9949
ref	0	tail	#coq-Repr-tail
ref	0	:=	#coq-LibSepReference-ed9bce70f2e963efb3aa4cfc718e9949
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p1_27_
ref	0	p₁	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p1_27_
ref	0	;	#coq-LibSepReference-56accb00428c2a6753c1055752721c75
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p2_27_
ref	0	p₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p2_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p3_27_
ref	0	p₃	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p3_27_
ref	0	)	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
def	0	mrev	coq-Repr-mrev
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fun	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	⇒	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	mrev_aux	#coq-Repr-mrev_aux
ref	0	null	#coq-LibSepReference-null
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 33)`. -/
def b33 : String := r#"
def	0	triple_mrev	coq-Repr-triple_mrev
def	0	L	coq-Repr-L_3a_55
def	0	p	coq-Repr-p_3a_56
ref	0	triple	#coq-LibSepReference-triple
ref	0	mrev	#coq-Repr-mrev
ref	0	p	#coq-Repr-p_3a_56
ref	0	MList	#coq-Repr-MList
ref	0	L	#coq-Repr-L_3a_55
ref	0	p	#coq-Repr-p_3a_56
ref	0	funloc	#coq-Basic-41749fe005eef2f7f0316a63bdabe5a8
def	0	q	coq-Repr-q_3a_57
ref	0	⇒	#coq-Basic-41749fe005eef2f7f0316a63bdabe5a8
ref	0	MList	#coq-Repr-MList
ref	0	L	#coq-Repr-L_3a_55
ref	0	q	#coq-Repr-q_3a_57
"#

/-- Links of the Coq block `(links := 34)`. -/
def b34 : String := r#"
def	0	SizedStack	coq-Repr-SizedStack
"#

/-- Links of the Coq block `(links := 35)`. -/
def b35 : String := r#"
def	0	data	coq-Repr-SizedStack_2e_data
ref	0	field	#coq-LibSepReference-field
def	0	size	coq-Repr-SizedStack_2e_size
ref	0	field	#coq-LibSepReference-field
"#

/-- Links of the Coq block `(links := 36)`. -/
def b36 : String := r#"
def	0	Stack	coq-Repr-SizedStack_2e_Stack
def	0	L	coq-Repr-L_3a_60
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	val	#coq-LibSepReference-val
def	0	s	coq-Repr-s_3a_61
ref	0	loc	#coq-LibSepReference-loc
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	p	coq-Repr-p_3a_62
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	s	#coq-Repr-s_3a_61
ref	0	~~~>	#coq-LibSepReference-3a1f4def71aa7ea77c87b41e2bd7edb0
ref	0	`{	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	data	#coq-Repr-SizedStack_2e_data
ref	0	:=	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	p	#coq-Repr-p_3a_62
ref	0	;	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	size	#coq-Repr-SizedStack_2e_size
ref	0	:=	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	L	#coq-Repr-L_3a_60
ref	0	}	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	MList	#coq-Repr-MList
ref	0	L	#coq-Repr-L_3a_60
ref	0	p	#coq-Repr-p_3a_62
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
"#

/-- Links of the Coq block `(links := 37)`. -/
def b37 : String := r#"
def	0	create	coq-Repr-SizedStack_2e_create
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fun	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_u_27_
ref	0	u	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_u_27_
ref	0	⇒	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	`{	#coq-LibSepReference-af0cd7a27fb992cad1a6aae30c4dc671
ref	0	data	#coq-Repr-SizedStack_2e_data
ref	0	:=	#coq-LibSepReference-af0cd7a27fb992cad1a6aae30c4dc671
ref	0	null	#coq-LibSepReference-null
ref	0	;	#coq-LibSepReference-af0cd7a27fb992cad1a6aae30c4dc671
ref	0	size	#coq-Repr-SizedStack_2e_size
ref	0	:=	#coq-LibSepReference-af0cd7a27fb992cad1a6aae30c4dc671
ref	0	}	#coq-LibSepReference-af0cd7a27fb992cad1a6aae30c4dc671
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
def	0	triple_create	coq-Repr-SizedStack_2e_triple_create
ref	0	triple	#coq-LibSepReference-triple
ref	0	create	#coq-Repr-SizedStack_2e_create
ref	0	()	#coq-LibSepReference-3127c6bc552ca21a494fc6e3474a507d
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
ref	0	funloc	#coq-Basic-41749fe005eef2f7f0316a63bdabe5a8
def	0	s	coq-Repr-s_3a_63
ref	0	⇒	#coq-Basic-41749fe005eef2f7f0316a63bdabe5a8
ref	0	Stack	#coq-Repr-SizedStack_2e_Stack
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	s	#coq-Repr-s_3a_63
ref	0	triple_new_hrecord_2	#coq-LibSepReference-triple_new_hrecord_2
ref	0	Stack	#coq-Repr-SizedStack_2e_Stack
ref	0	MList_nil	#coq-Repr-MList_nil
ref	0	null	#coq-LibSepReference-null
"#

/-- Links of the Coq block `(links := 38)`. -/
def b38 : String := r#"
def	0	sizeof	coq-Repr-SizedStack_2e_sizeof
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fun	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	⇒	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	`.	#coq-LibSepReference-8e45340a54d108624916002b0e01c7ee
ref	0	size	#coq-Repr-SizedStack_2e_size
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
def	0	triple_sizeof	coq-Repr-SizedStack_2e_triple_sizeof
def	0	L	coq-Repr-L_3a_66
def	0	s	coq-Repr-s_3a_67
ref	0	triple	#coq-LibSepReference-triple
ref	0	sizeof	#coq-Repr-SizedStack_2e_sizeof
ref	0	s	#coq-Repr-s_3a_67
ref	0	Stack	#coq-Repr-SizedStack_2e_Stack
ref	0	L	#coq-Repr-L_3a_66
ref	0	s	#coq-Repr-s_3a_67
def	0	r	coq-Repr-r_3a_68
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Repr-r_3a_68
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	L	#coq-Repr-L_3a_66
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	Stack	#coq-Repr-SizedStack_2e_Stack
ref	0	L	#coq-Repr-L_3a_66
ref	0	s	#coq-Repr-s_3a_67
ref	0	Stack	#coq-Repr-SizedStack_2e_Stack
"#

/-- Links of the Coq block `(links := 39)`. -/
def b39 : String := r#"
def	0	push	coq-Repr-SizedStack_2e_push
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fun	#coq-LibSepReference-bfe3f2ff4c10f23c7c7f24aa5367bca5
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_s_27_
ref	0	s	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_s_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x_27_
ref	0	x	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x_27_
ref	0	⇒	#coq-LibSepReference-bfe3f2ff4c10f23c7c7f24aa5367bca5
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_s_27_
ref	0	s	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_s_27_
ref	0	`.	#coq-LibSepReference-8e45340a54d108624916002b0e01c7ee
ref	0	data	#coq-Repr-SizedStack_2e_data
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p2_27_
ref	0	p₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p2_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	mcons	#coq-Repr-mcons
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x_27_
ref	0	x	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_s_27_
ref	0	s	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_s_27_
ref	0	`.	#coq-LibSepReference-ed9bce70f2e963efb3aa4cfc718e9949
ref	0	data	#coq-Repr-SizedStack_2e_data
ref	0	:=	#coq-LibSepReference-ed9bce70f2e963efb3aa4cfc718e9949
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p2_27_
ref	0	p₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p2_27_
ref	0	;	#coq-LibSepReference-56accb00428c2a6753c1055752721c75
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_s_27_
ref	0	s	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_s_27_
ref	0	`.	#coq-LibSepReference-8e45340a54d108624916002b0e01c7ee
ref	0	size	#coq-Repr-SizedStack_2e_size
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n2_27_
ref	0	n₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n2_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	+	#coq-LibSepReference-590da34eb63eef1c68773c655749c128
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_s_27_
ref	0	s	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_s_27_
ref	0	`.	#coq-LibSepReference-ed9bce70f2e963efb3aa4cfc718e9949
ref	0	size	#coq-Repr-SizedStack_2e_size
ref	0	:=	#coq-LibSepReference-ed9bce70f2e963efb3aa4cfc718e9949
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n2_27_
ref	0	n₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n2_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 40)`. -/
def b40 : String := r#"
def	0	triple_push	coq-Repr-SizedStack_2e_triple_push
def	0	L	coq-Repr-L_3a_69
def	0	s	coq-Repr-s_3a_70
def	0	x	coq-Repr-x_3a_71
ref	0	triple	#coq-LibSepReference-triple
ref	0	push	#coq-Repr-SizedStack_2e_push
ref	0	s	#coq-Repr-s_3a_70
ref	0	x	#coq-Repr-x_3a_71
ref	0	Stack	#coq-Repr-SizedStack_2e_Stack
ref	0	L	#coq-Repr-L_3a_69
ref	0	s	#coq-Repr-s_3a_70
def	0	u	coq-Repr-u_3a_72
ref	0	Stack	#coq-Repr-SizedStack_2e_Stack
ref	0	x	#coq-Repr-x_3a_71
ref	0	L	#coq-Repr-L_3a_69
ref	0	s	#coq-Repr-s_3a_70
"#

/-- Links of the Coq block `(links := 41)`. -/
def b41 : String := r#"
def	0	pop	coq-Repr-SizedStack_2e_pop
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fun	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_s_27_
ref	0	s	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_s_27_
ref	0	⇒	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_s_27_
ref	0	s	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_s_27_
ref	0	`.	#coq-LibSepReference-8e45340a54d108624916002b0e01c7ee
ref	0	data	#coq-Repr-SizedStack_2e_data
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x_27_
ref	0	x	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	`.	#coq-LibSepReference-8e45340a54d108624916002b0e01c7ee
ref	0	head	#coq-Repr-head
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p2_27_
ref	0	p₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p2_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	`.	#coq-LibSepReference-8e45340a54d108624916002b0e01c7ee
ref	0	tail	#coq-Repr-tail
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	delete	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_delete_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	;	#coq-LibSepReference-56accb00428c2a6753c1055752721c75
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_s_27_
ref	0	s	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_s_27_
ref	0	`.	#coq-LibSepReference-ed9bce70f2e963efb3aa4cfc718e9949
ref	0	data	#coq-Repr-SizedStack_2e_data
ref	0	:=	#coq-LibSepReference-ed9bce70f2e963efb3aa4cfc718e9949
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p2_27_
ref	0	p₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p2_27_
ref	0	;	#coq-LibSepReference-56accb00428c2a6753c1055752721c75
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_s_27_
ref	0	s	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_s_27_
ref	0	`.	#coq-LibSepReference-8e45340a54d108624916002b0e01c7ee
ref	0	size	#coq-Repr-SizedStack_2e_size
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n2_27_
ref	0	n₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n2_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	-	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a_x__27_-_27__x
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_s_27_
ref	0	s	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_s_27_
ref	0	`.	#coq-LibSepReference-ed9bce70f2e963efb3aa4cfc718e9949
ref	0	size	#coq-Repr-SizedStack_2e_size
ref	0	:=	#coq-LibSepReference-ed9bce70f2e963efb3aa4cfc718e9949
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n2_27_
ref	0	n₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n2_27_
ref	0	;	#coq-LibSepReference-56accb00428c2a6753c1055752721c75
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x_27_
ref	0	x	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 42)`. -/
def b42 : String := r#"
def	0	triple_pop	coq-Repr-SizedStack_2e_triple_pop
def	0	L	coq-Repr-L_3a_73
def	0	s	coq-Repr-s_3a_74
ref	0	L	#coq-Repr-L_3a_73
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	pop	#coq-Repr-SizedStack_2e_pop
ref	0	s	#coq-Repr-s_3a_74
ref	0	Stack	#coq-Repr-SizedStack_2e_Stack
ref	0	L	#coq-Repr-L_3a_73
ref	0	s	#coq-Repr-s_3a_74
def	0	x	coq-Repr-x_3a_75
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	L'	coq-Repr-L_27__3a_76
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	L	#coq-Repr-L_3a_73
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	x	#coq-Repr-x_3a_75
ref	0	L'	#coq-Repr-L_27__3a_76
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	Stack	#coq-Repr-SizedStack_2e_Stack
ref	0	L'	#coq-Repr-L_27__3a_76
ref	0	s	#coq-Repr-s_3a_74
"#

/-- Links of the Coq block `(links := 43)`. -/
def b43 : String := r#"
def	0	top	coq-Repr-SizedStack_2e_top
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fun	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_s_27_
ref	0	s	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_s_27_
ref	0	⇒	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_s_27_
ref	0	s	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_s_27_
ref	0	`.	#coq-LibSepReference-8e45340a54d108624916002b0e01c7ee
ref	0	data	#coq-Repr-SizedStack_2e_data
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	`.	#coq-LibSepReference-8e45340a54d108624916002b0e01c7ee
ref	0	head	#coq-Repr-head
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 44)`. -/
def b44 : String := r#"
def	0	triple_top	coq-Repr-SizedStack_2e_triple_top
def	0	L	coq-Repr-L_3a_77
def	0	s	coq-Repr-s_3a_78
ref	0	L	#coq-Repr-L_3a_77
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	top	#coq-Repr-SizedStack_2e_top
ref	0	s	#coq-Repr-s_3a_78
ref	0	Stack	#coq-Repr-SizedStack_2e_Stack
ref	0	L	#coq-Repr-L_3a_77
ref	0	s	#coq-Repr-s_3a_78
def	0	x	coq-Repr-x_3a_79
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	L'	coq-Repr-L_27__3a_80
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	L	#coq-Repr-L_3a_77
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	x	#coq-Repr-x_3a_79
ref	0	L'	#coq-Repr-L_27__3a_80
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	Stack	#coq-Repr-SizedStack_2e_Stack
ref	0	L	#coq-Repr-L_3a_77
ref	0	s	#coq-Repr-s_3a_78
"#

/-- Links of the Coq block `(links := 45)`. -/
def b45 : String := r#"
ref	0	SizedStack	#coq-Repr-SizedStack
"#

/-- Links of the Coq block `(links := 46)`. -/
def b46 : String := r#"
def	0	tree	coq-Repr-tree
def	0	Leaf	coq-Repr-Leaf
ref	0	tree	@Repr
def	0	Node	coq-Repr-Node
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tree	@Repr
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tree	@Repr
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tree	@Repr
ref	0	tree	#coq-Repr-tree
"#

/-- Links of the Coq block `(links := 47)`. -/
def b47 : String := r#"
def	0	item	coq-Repr-item
ref	0	field	#coq-LibSepReference-field
def	0	left	coq-Repr-left
ref	0	field	#coq-LibSepReference-field
def	0	right	coq-Repr-right
ref	0	field	#coq-LibSepReference-field
"#

/-- Links of the Coq block `(links := 48)`. -/
def b48 : String := r#"
def	0	MTree	coq-Repr-MTree
def	0	T	coq-Repr-T_3a_83
ref	0	tree	#coq-Repr-tree
def	0	p	coq-Repr-p_3a_84
ref	0	loc	#coq-LibSepReference-loc
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	T	#coq-Repr-T_3a_83
ref	0	Leaf	#coq-Repr-Leaf
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	p	#coq-Repr-p_3a_84
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	null	#coq-LibSepReference-null
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	Node	#coq-Repr-Node
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	p₁	coq-Repr-p1_3a_87
def	0	p₂	coq-Repr-p2_3a_88
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-Repr-p_3a_84
ref	0	~~~>	#coq-LibSepReference-3a1f4def71aa7ea77c87b41e2bd7edb0
ref	0	`{	#coq-LibSepReference-012f9b2134e94c33afbef326b7f96606
ref	0	item	#coq-Repr-item
ref	0	:=	#coq-LibSepReference-012f9b2134e94c33afbef326b7f96606
ref	0	;	#coq-LibSepReference-012f9b2134e94c33afbef326b7f96606
ref	0	left	#coq-Repr-left
ref	0	:=	#coq-LibSepReference-012f9b2134e94c33afbef326b7f96606
ref	0	p₁	#coq-Repr-p1_3a_87
ref	0	;	#coq-LibSepReference-012f9b2134e94c33afbef326b7f96606
ref	0	right	#coq-Repr-right
ref	0	:=	#coq-LibSepReference-012f9b2134e94c33afbef326b7f96606
ref	0	p₂	#coq-Repr-p2_3a_88
ref	0	}	#coq-LibSepReference-012f9b2134e94c33afbef326b7f96606
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	MTree	@Repr
ref	0	p₁	#coq-Repr-p1_3a_87
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	MTree	@Repr
ref	0	p₂	#coq-Repr-p2_3a_88
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
"#

/-- Links of the Coq block `(links := 49)`. -/
def b49 : String := r#"
def	0	MTree_Leaf	coq-Repr-MTree_Leaf
def	0	p	coq-Repr-p_3a_89
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	MTree	#coq-Repr-MTree
ref	0	Leaf	#coq-Repr-Leaf
ref	0	p	#coq-Repr-p_3a_89
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	p	#coq-Repr-p_3a_89
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	null	#coq-LibSepReference-null
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
def	0	MTree_Node	coq-Repr-MTree_Node
def	0	p	coq-Repr-p_3a_90
def	0	n	coq-Repr-n_3a_91
def	0	T₁	coq-Repr-T1_3a_92
def	0	T₂	coq-Repr-T2_3a_93
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	MTree	#coq-Repr-MTree
ref	0	Node	#coq-Repr-Node
ref	0	n	#coq-Repr-n_3a_91
ref	0	T₁	#coq-Repr-T1_3a_92
ref	0	T₂	#coq-Repr-T2_3a_93
ref	0	p	#coq-Repr-p_3a_90
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	p₁	coq-Repr-p1_3a_94
def	0	p₂	coq-Repr-p2_3a_95
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-Repr-p_3a_90
ref	0	~~~>	#coq-LibSepReference-3a1f4def71aa7ea77c87b41e2bd7edb0
ref	0	`{	#coq-LibSepReference-012f9b2134e94c33afbef326b7f96606
ref	0	item	#coq-Repr-item
ref	0	:=	#coq-LibSepReference-012f9b2134e94c33afbef326b7f96606
ref	0	n	#coq-Repr-n_3a_91
ref	0	;	#coq-LibSepReference-012f9b2134e94c33afbef326b7f96606
ref	0	left	#coq-Repr-left
ref	0	:=	#coq-LibSepReference-012f9b2134e94c33afbef326b7f96606
ref	0	p₁	#coq-Repr-p1_3a_94
ref	0	;	#coq-LibSepReference-012f9b2134e94c33afbef326b7f96606
ref	0	right	#coq-Repr-right
ref	0	:=	#coq-LibSepReference-012f9b2134e94c33afbef326b7f96606
ref	0	p₂	#coq-Repr-p2_3a_95
ref	0	}	#coq-LibSepReference-012f9b2134e94c33afbef326b7f96606
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	MTree	#coq-Repr-MTree
ref	0	T₁	#coq-Repr-T1_3a_92
ref	0	p₁	#coq-Repr-p1_3a_94
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	MTree	#coq-Repr-MTree
ref	0	T₂	#coq-Repr-T2_3a_93
ref	0	p₂	#coq-Repr-p2_3a_95
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
"#

/-- Links of the Coq block `(links := 50)`. -/
def b50 : String := r#"
def	0	MTree_if	coq-Repr-MTree_if
def	0	p	coq-Repr-p_3a_96
ref	0	loc	#coq-LibSepReference-loc
def	0	T	coq-Repr-T_3a_97
ref	0	tree	#coq-Repr-tree
ref	0	(	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	MTree	#coq-Repr-MTree
ref	0	T	#coq-Repr-T_3a_97
ref	0	p	#coq-Repr-p_3a_96
ref	0	)	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	(	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	p	#coq-Repr-p_3a_96
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	null	#coq-LibSepReference-null
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	T	#coq-Repr-T_3a_97
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Leaf	#coq-Repr-Leaf
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	n	coq-Repr-n_3a_98
def	0	p₁	coq-Repr-p1_3a_99
def	0	p₂	coq-Repr-p2_3a_100
def	0	T₁	coq-Repr-T1_3a_101
def	0	T₂	coq-Repr-T2_3a_102
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	T	#coq-Repr-T_3a_97
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Node	#coq-Repr-Node
ref	0	n	#coq-Repr-n_3a_98
ref	0	T₁	#coq-Repr-T1_3a_101
ref	0	T₂	#coq-Repr-T2_3a_102
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-Repr-p_3a_96
ref	0	~~~>	#coq-LibSepReference-3a1f4def71aa7ea77c87b41e2bd7edb0
ref	0	`{	#coq-LibSepReference-012f9b2134e94c33afbef326b7f96606
ref	0	item	#coq-Repr-item
ref	0	:=	#coq-LibSepReference-012f9b2134e94c33afbef326b7f96606
ref	0	n	#coq-Repr-n_3a_98
ref	0	;	#coq-LibSepReference-012f9b2134e94c33afbef326b7f96606
ref	0	left	#coq-Repr-left
ref	0	:=	#coq-LibSepReference-012f9b2134e94c33afbef326b7f96606
ref	0	p₁	#coq-Repr-p1_3a_99
ref	0	;	#coq-LibSepReference-012f9b2134e94c33afbef326b7f96606
ref	0	right	#coq-Repr-right
ref	0	:=	#coq-LibSepReference-012f9b2134e94c33afbef326b7f96606
ref	0	p₂	#coq-Repr-p2_3a_100
ref	0	}	#coq-LibSepReference-012f9b2134e94c33afbef326b7f96606
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	MTree	#coq-Repr-MTree
ref	0	T₁	#coq-Repr-T1_3a_101
ref	0	p₁	#coq-Repr-p1_3a_99
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	MTree	#coq-Repr-MTree
ref	0	T₂	#coq-Repr-T2_3a_102
ref	0	p₂	#coq-Repr-p2_3a_100
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	)	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	MTree_Leaf	#coq-Repr-MTree_Leaf
ref	0	MTree_Node	#coq-Repr-MTree_Node
ref	0	hrecord_not_null	#coq-LibSepReference-hrecord_not_null
"#

/-- Links of the Coq block `(links := 51)`. -/
def b51 : String := r#"
ref	0	MTree	#coq-Repr-MTree
"#

/-- Links of the Coq block `(links := 52)`. -/
def b52 : String := r#"
def	0	tree_sub	coq-Repr-tree_sub
ref	0	tree	#coq-Repr-tree
def	0	tree_sub_1	coq-Repr-tree_sub_1
def	0	n	coq-Repr-n_3a_105
def	0	T₁	coq-Repr-T1_3a_106
def	0	T₂	coq-Repr-T2_3a_107
ref	0	tree_sub	@Repr
ref	0	T₁	#coq-Repr-T1_3a_106
ref	0	Node	#coq-Repr-Node
ref	0	n	#coq-Repr-n_3a_105
ref	0	T₁	#coq-Repr-T1_3a_106
ref	0	T₂	#coq-Repr-T2_3a_107
def	0	tree_sub_2	coq-Repr-tree_sub_2
def	0	n	coq-Repr-n_3a_108
def	0	T₁	coq-Repr-T1_3a_109
def	0	T₂	coq-Repr-T2_3a_110
ref	0	tree_sub	@Repr
ref	0	T₂	#coq-Repr-T2_3a_110
ref	0	Node	#coq-Repr-Node
ref	0	n	#coq-Repr-n_3a_108
ref	0	T₁	#coq-Repr-T1_3a_109
ref	0	T₂	#coq-Repr-T2_3a_110
def	0	tree_sub_wf	coq-Repr-tree_sub_wf
ref	0	tree_sub	#coq-Repr-tree_sub
"#

/-- Links of the Coq block `(links := 53)`. -/
def b53 : String := r#"
def	0	mnode	coq-Repr-mnode
ref	0	val	#coq-LibSepReference-val
ref	0	val_new_hrecord_3	#coq-LibSepReference-val_new_hrecord_3
ref	0	item	#coq-Repr-item
ref	0	left	#coq-Repr-left
ref	0	right	#coq-Repr-right
"#

/-- Links of the Coq block `(links := 54)`. -/
def b54 : String := r#"
def	0	triple_mnode	coq-Repr-triple_mnode
def	0	n	coq-Repr-n_3a_111
def	0	p₁	coq-Repr-p1_3a_112
def	0	p₂	coq-Repr-p2_3a_113
ref	0	triple	#coq-LibSepReference-triple
ref	0	mnode	#coq-Repr-mnode
ref	0	n	#coq-Repr-n_3a_111
ref	0	p₁	#coq-Repr-p1_3a_112
ref	0	p₂	#coq-Repr-p2_3a_113
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
ref	0	funloc	#coq-Basic-41749fe005eef2f7f0316a63bdabe5a8
def	0	p	coq-Repr-p_3a_114
ref	0	⇒	#coq-Basic-41749fe005eef2f7f0316a63bdabe5a8
ref	0	p	#coq-Repr-p_3a_114
ref	0	~~~>	#coq-LibSepReference-3a1f4def71aa7ea77c87b41e2bd7edb0
ref	0	`{	#coq-LibSepReference-012f9b2134e94c33afbef326b7f96606
ref	0	item	#coq-Repr-item
ref	0	:=	#coq-LibSepReference-012f9b2134e94c33afbef326b7f96606
ref	0	n	#coq-Repr-n_3a_111
ref	0	;	#coq-LibSepReference-012f9b2134e94c33afbef326b7f96606
ref	0	left	#coq-Repr-left
ref	0	:=	#coq-LibSepReference-012f9b2134e94c33afbef326b7f96606
ref	0	p₁	#coq-Repr-p1_3a_112
ref	0	;	#coq-LibSepReference-012f9b2134e94c33afbef326b7f96606
ref	0	right	#coq-Repr-right
ref	0	:=	#coq-LibSepReference-012f9b2134e94c33afbef326b7f96606
ref	0	p₂	#coq-Repr-p2_3a_113
ref	0	}	#coq-LibSepReference-012f9b2134e94c33afbef326b7f96606
ref	0	triple_new_hrecord_3	#coq-LibSepReference-triple_new_hrecord_3
"#

/-- Links of the Coq block `(links := 55)`. -/
def b55 : String := r#"
def	0	triple_mnode'	coq-Repr-triple_mnode_27_
def	0	T₁	coq-Repr-T1_3a_117
def	0	T₂	coq-Repr-T2_3a_118
def	0	n	coq-Repr-n_3a_119
def	0	p₁	coq-Repr-p1_3a_120
def	0	p₂	coq-Repr-p2_3a_121
ref	0	triple	#coq-LibSepReference-triple
ref	0	mnode	#coq-Repr-mnode
ref	0	n	#coq-Repr-n_3a_119
ref	0	p₁	#coq-Repr-p1_3a_120
ref	0	p₂	#coq-Repr-p2_3a_121
ref	0	MTree	#coq-Repr-MTree
ref	0	T₁	#coq-Repr-T1_3a_117
ref	0	p₁	#coq-Repr-p1_3a_120
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	MTree	#coq-Repr-MTree
ref	0	T₂	#coq-Repr-T2_3a_118
ref	0	p₂	#coq-Repr-p2_3a_121
ref	0	funloc	#coq-Basic-41749fe005eef2f7f0316a63bdabe5a8
def	0	p	coq-Repr-p_3a_122
ref	0	⇒	#coq-Basic-41749fe005eef2f7f0316a63bdabe5a8
ref	0	MTree	#coq-Repr-MTree
ref	0	Node	#coq-Repr-Node
ref	0	n	#coq-Repr-n_3a_119
ref	0	T₁	#coq-Repr-T1_3a_117
ref	0	T₂	#coq-Repr-T2_3a_118
ref	0	p	#coq-Repr-p_3a_122
"#

/-- Links of the Coq block `(links := 56)`. -/
def b56 : String := r#"
def	0	tree_copy	coq-Repr-tree_copy
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fix	#coq-LibSepReference-7809db93a49fc4341c1251bb4de79a62
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	⇒	#coq-LibSepReference-7809db93a49fc4341c1251bb4de79a62
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	b	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	(	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	=	#coq-LibSepReference-3fbef795df792463de2da5f563e20424
ref	0	null	#coq-LibSepReference-null
ref	0	)	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	if	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	b	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	then	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	null	#coq-LibSepReference-null
ref	0	else	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	(	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	`.	#coq-LibSepReference-8e45340a54d108624916002b0e01c7ee
ref	0	item	#coq-Repr-item
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p1_27_
ref	0	p₁	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p1_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	`.	#coq-LibSepReference-8e45340a54d108624916002b0e01c7ee
ref	0	left	#coq-Repr-left
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p2_27_
ref	0	p₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p2_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	`.	#coq-LibSepReference-8e45340a54d108624916002b0e01c7ee
ref	0	right	#coq-Repr-right
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q1_27_
ref	0	q₁	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q1_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p1_27_
ref	0	p₁	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p1_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q2_27_
ref	0	q₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q2_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p2_27_
ref	0	p₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p2_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	mnode	#coq-Repr-mnode
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q1_27_
ref	0	q₁	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q1_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q2_27_
ref	0	q₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q2_27_
ref	0	)	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 57)`. -/
def b57 : String := r#"
def	0	triple_tree_copy	coq-Repr-triple_tree_copy
def	0	p	coq-Repr-p_3a_125
def	0	T	coq-Repr-T_3a_126
ref	0	triple	#coq-LibSepReference-triple
ref	0	tree_copy	#coq-Repr-tree_copy
ref	0	p	#coq-Repr-p_3a_125
ref	0	MTree	#coq-Repr-MTree
ref	0	T	#coq-Repr-T_3a_126
ref	0	p	#coq-Repr-p_3a_125
ref	0	funloc	#coq-Basic-41749fe005eef2f7f0316a63bdabe5a8
def	0	q	coq-Repr-q_3a_127
ref	0	⇒	#coq-Basic-41749fe005eef2f7f0316a63bdabe5a8
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	MTree	#coq-Repr-MTree
ref	0	T	#coq-Repr-T_3a_126
ref	0	p	#coq-Repr-p_3a_125
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	MTree	#coq-Repr-MTree
ref	0	T	#coq-Repr-T_3a_126
ref	0	q	#coq-Repr-q_3a_127
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
"#

/-- Links of the Coq block `(links := 58)`. -/
def b58 : String := r#"
def	0	treeacc	coq-Repr-treeacc
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fix	#coq-LibSepReference-06de39bf13088f4f90583983ce65e722
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c_27_
ref	0	c	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	⇒	#coq-LibSepReference-06de39bf13088f4f90583983ce65e722
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	b	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	(	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	≠	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a_x__27__3c__3e__27__x
ref	0	null	#coq-LibSepReference-null
ref	0	)	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	if	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_end_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	b	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	then	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_end_27_
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	m	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	!	#coq-LibSepReference-27f9d9ef09cb3e20c393642accbfc5d1
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c_27_
ref	0	c	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x_27_
ref	0	x	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	`.	#coq-LibSepReference-8e45340a54d108624916002b0e01c7ee
ref	0	item	#coq-Repr-item
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m2_27_
ref	0	m₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m2_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	m	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	+	#coq-LibSepReference-590da34eb63eef1c68773c655749c128
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x_27_
ref	0	x	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c_27_
ref	0	c	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c_27_
ref	0	:=	#coq-LibSepReference-e0633f114fcb17e965cb872e30ce07a5
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m2_27_
ref	0	m₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m2_27_
ref	0	;	#coq-LibSepReference-56accb00428c2a6753c1055752721c75
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p1_27_
ref	0	p₁	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p1_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	`.	#coq-LibSepReference-8e45340a54d108624916002b0e01c7ee
ref	0	left	#coq-Repr-left
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c_27_
ref	0	c	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p1_27_
ref	0	p₁	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p1_27_
ref	0	;	#coq-LibSepReference-56accb00428c2a6753c1055752721c75
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p2_27_
ref	0	p₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p2_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	`.	#coq-LibSepReference-8e45340a54d108624916002b0e01c7ee
ref	0	right	#coq-Repr-right
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c_27_
ref	0	c	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p2_27_
ref	0	p₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p2_27_
ref	0	end	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_end_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
def	0	mtreesum	coq-Repr-mtreesum
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fun	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	⇒	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c_27_
ref	0	c	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	ref	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_ref_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	treeacc	#coq-Repr-treeacc
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c_27_
ref	0	c	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	;	#coq-LibSepReference-56accb00428c2a6753c1055752721c75
ref	0	get_and_free	#coq-Basic-get_and_free
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c_27_
ref	0	c	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 59)`. -/
def b59 : String := r#"
def	0	treesum	coq-Repr-treesum
def	0	T	coq-Repr-T_3a_130
ref	0	tree	#coq-Repr-tree
ref	0	T	#coq-Repr-T_3a_130
ref	0	Leaf	#coq-Repr-Leaf
ref	0	Node	#coq-Repr-Node
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	treesum	@Repr
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	treesum	@Repr
"#

/-- Links of the Coq block `(links := 60)`. -/
def b60 : String := r#"
def	0	triple_mtreesum	coq-Repr-triple_mtreesum
def	0	T	coq-Repr-T_3a_133
def	0	p	coq-Repr-p_3a_134
ref	0	triple	#coq-LibSepReference-triple
ref	0	mtreesum	#coq-Repr-mtreesum
ref	0	p	#coq-Repr-p_3a_134
ref	0	MTree	#coq-Repr-MTree
ref	0	T	#coq-Repr-T_3a_133
ref	0	p	#coq-Repr-p_3a_134
def	0	r	coq-Repr-r_3a_135
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Repr-r_3a_135
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	treesum	#coq-Repr-treesum
ref	0	T	#coq-Repr-T_3a_133
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	MTree	#coq-Repr-MTree
ref	0	T	#coq-Repr-T_3a_133
ref	0	p	#coq-Repr-p_3a_134
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
"#

/-- Links of the Coq block `(links := 61)`. -/
def b61 : String := r#"
def	0	create_counter	coq-Repr-create_counter
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fun	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_u_27_
ref	0	u	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_u_27_
ref	0	⇒	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	ref	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_ref_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	(	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	fun_	#coq-LibSepReference-18e506bfe2d719eeaa6cccd947a89ba6
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_u_27_
ref	0	u	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_u_27_
ref	0	⇒	#coq-LibSepReference-18e506bfe2d719eeaa6cccd947a89ba6
ref	0	(	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	incr	#coq-Basic-incr
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	;	#coq-LibSepReference-56accb00428c2a6753c1055752721c75
ref	0	!	#coq-LibSepReference-27f9d9ef09cb3e20c393642accbfc5d1
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	))	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 62)`. -/
def b62 : String := r#"
def	0	CounterSpec	coq-Repr-CounterSpec
def	0	f	coq-Repr-f_3a_136
ref	0	val	#coq-LibSepReference-val
def	0	p	coq-Repr-p_3a_137
ref	0	loc	#coq-LibSepReference-loc
def	0	m	coq-Repr-m_3a_138
ref	0	triple	#coq-LibSepReference-triple
ref	0	f	#coq-Repr-f_3a_136
ref	0	()	#coq-LibSepReference-3127c6bc552ca21a494fc6e3474a507d
ref	0	p	#coq-Repr-p_3a_137
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	m	#coq-Repr-m_3a_138
def	0	r	coq-Repr-r_3a_139
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Repr-r_3a_139
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-Repr-m_3a_138
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-Repr-p_3a_137
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	(	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	m	#coq-Repr-m_3a_138
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	)	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	val	#coq-LibSepReference-val
"#

/-- Links of the Coq block `(links := 63)`. -/
def b63 : String := r#"
def	0	triple_create_counter	coq-Repr-triple_create_counter
ref	0	triple	#coq-LibSepReference-triple
ref	0	create_counter	#coq-Repr-create_counter
ref	0	()	#coq-LibSepReference-3127c6bc552ca21a494fc6e3474a507d
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
def	0	f	coq-Repr-f_3a_140
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	p	coq-Repr-p_3a_141
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-Repr-p_3a_141
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	CounterSpec	#coq-Repr-CounterSpec
ref	0	f	#coq-Repr-f_3a_140
ref	0	p	#coq-Repr-p_3a_141
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
"#

/-- Links of the Coq block `(links := 64)`. -/
def b64 : String := r#"
def	0	IsCounter	coq-Repr-IsCounter
def	0	f	coq-Repr-f_3a_142
ref	0	val	#coq-LibSepReference-val
def	0	n	coq-Repr-n_3a_143
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	p	coq-Repr-p_3a_144
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	p	#coq-Repr-p_3a_144
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Repr-n_3a_143
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	CounterSpec	#coq-Repr-CounterSpec
ref	0	f	#coq-Repr-f_3a_142
ref	0	p	#coq-Repr-p_3a_144
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
"#

/-- Links of the Coq block `(links := 65)`. -/
def b65 : String := r#"
def	0	triple_create_counter_abstract	coq-Repr-triple_create_counter_abstract
ref	0	triple	#coq-LibSepReference-triple
ref	0	create_counter	#coq-Repr-create_counter
ref	0	()	#coq-LibSepReference-3127c6bc552ca21a494fc6e3474a507d
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
def	0	f	coq-Repr-f_3a_145
ref	0	IsCounter	#coq-Repr-IsCounter
ref	0	f	#coq-Repr-f_3a_145
"#

/-- Links of the Coq block `(links := 66)`. -/
def b66 : String := r#"
ref	0	IsCounter	#coq-Repr-IsCounter
ref	0	triple_create_counter	#coq-Repr-triple_create_counter
"#

/-- Links of the Coq block `(links := 67)`. -/
def b67 : String := r#"
def	0	triple_apply_counter_abstract	coq-Repr-triple_apply_counter_abstract
def	0	f	coq-Repr-f_3a_146
def	0	n	coq-Repr-n_3a_147
ref	0	triple	#coq-LibSepReference-triple
ref	0	f	#coq-Repr-f_3a_146
ref	0	()	#coq-LibSepReference-3127c6bc552ca21a494fc6e3474a507d
ref	0	IsCounter	#coq-Repr-IsCounter
ref	0	f	#coq-Repr-f_3a_146
ref	0	n	#coq-Repr-n_3a_147
def	0	r	coq-Repr-r_3a_148
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Repr-r_3a_148
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Repr-n_3a_147
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	IsCounter	#coq-Repr-IsCounter
ref	0	f	#coq-Repr-f_3a_146
ref	0	n	#coq-Repr-n_3a_147
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	1	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
"#

/-- Links of the Coq block `(links := 68)`. -/
def b68 : String := r#"
ref	0	IsCounter	#coq-Repr-IsCounter
"#

/-- Links of the Coq block `(links := 69)`. -/
def b69 : String := r#"
def	0	test_counter	coq-Repr-test_counter
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fun	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_u_27_
ref	0	u	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_u_27_
ref	0	⇒	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c1_27_
ref	0	c₁	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c1_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	create_counter	#coq-Repr-create_counter
ref	0	()	#coq-LibSepReference-71337baa9b3f1f61552031a8e9cb9237
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c2_27_
ref	0	c₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c2_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	create_counter	#coq-Repr-create_counter
ref	0	()	#coq-LibSepReference-71337baa9b3f1f61552031a8e9cb9237
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n1_27_
ref	0	n₁	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n1_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c1_27_
ref	0	c₁	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c1_27_
ref	0	()	#coq-LibSepReference-71337baa9b3f1f61552031a8e9cb9237
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n2_27_
ref	0	n₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n2_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c2_27_
ref	0	c₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c2_27_
ref	0	()	#coq-LibSepReference-71337baa9b3f1f61552031a8e9cb9237
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n3_27_
ref	0	n₃	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n3_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c1_27_
ref	0	c₁	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c1_27_
ref	0	()	#coq-LibSepReference-71337baa9b3f1f61552031a8e9cb9237
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n2_27_
ref	0	n₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n2_27_
ref	0	+	#coq-LibSepReference-590da34eb63eef1c68773c655749c128
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n3_27_
ref	0	n₃	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n3_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 70)`. -/
def b70 : String := r#"
def	0	triple_test_counter	coq-Repr-triple_test_counter
ref	0	triple	#coq-LibSepReference-triple
ref	0	test_counter	#coq-Repr-test_counter
ref	0	()	#coq-LibSepReference-3127c6bc552ca21a494fc6e3474a507d
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
def	0	r	coq-Repr-r_3a_149
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Repr-r_3a_149
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	H	coq-Repr-H_3a_150
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	H	#coq-Repr-H_3a_150
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
"#

/-- Links of the Coq block `(links := 71)`. -/
def b71 : String := r#"
def	0	repeat	coq-Repr-repeat
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fix	#coq-LibSepReference-06de39bf13088f4f90583983ce65e722
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_g_27_
ref	0	g	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_g_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	⇒	#coq-LibSepReference-06de39bf13088f4f90583983ce65e722
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	b	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	(	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	>	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a_x__27__3e__27__x
ref	0	)	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	if	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_end_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	b	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	then	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_end_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	()	#coq-LibSepReference-71337baa9b3f1f61552031a8e9cb9237
ref	0	;	#coq-LibSepReference-56accb00428c2a6753c1055752721c75
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n2_27_
ref	0	n₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n2_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	-	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a_x__27_-_27__x
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_g_27_
ref	0	g	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_g_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n2_27_
ref	0	n₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n2_27_
ref	0	end	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_end_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 72)`. -/
def b72 : String := r#"
def	0	triple_repeat	coq-Repr-triple_repeat
def	0	I	coq-Repr-I_3a_151
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
def	0	f	coq-Repr-f_3a_152
ref	0	val	#coq-LibSepReference-val
def	0	n	coq-Repr-n_3a_153
ref	0	n	#coq-Repr-n_3a_153
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	i	coq-Repr-i_3a_154
ref	0	i	#coq-Repr-i_3a_154
ref	0	n	#coq-Repr-n_3a_153
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	f	#coq-Repr-f_3a_152
ref	0	()	#coq-LibSepReference-3127c6bc552ca21a494fc6e3474a507d
ref	0	I	#coq-Repr-I_3a_151
ref	0	i	#coq-Repr-i_3a_154
def	0	u	coq-Repr-u_3a_155
ref	0	I	#coq-Repr-I_3a_151
ref	0	i	#coq-Repr-i_3a_154
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	2	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	repeat	#coq-Repr-repeat
ref	0	f	#coq-Repr-f_3a_152
ref	0	n	#coq-Repr-n_3a_153
ref	0	I	#coq-Repr-I_3a_151
def	0	u	coq-Repr-u_3a_156
ref	0	I	#coq-Repr-I_3a_151
ref	0	n	#coq-Repr-n_3a_153
"#

/-- Links of the Coq block `(links := 73)`. -/
def b73 : String := r#"
def	0	m	coq-Repr-m_3a_157
ref	0	m	#coq-Repr-m_3a_157
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	repeat	#coq-Repr-repeat
ref	0	m	#coq-Repr-m_3a_157
ref	0	-	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	m	#coq-Repr-m_3a_157
def	0	u	coq-Repr-u_3a_158
ref	0	-	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
"#

/-- Links of the Coq block `(links := 74)`. -/
def b74 : String := r#"
ref	1	(	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	-	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	)	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	-	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	-	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	)	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
"#

/-- Links of the Coq block `(links := 75)`. -/
def b75 : String := r#"
ref	0	-	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 76)`. -/
def b76 : String := r#"
def	0	miter	coq-Repr-miter
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fix	#coq-LibSepReference-06de39bf13088f4f90583983ce65e722
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_g_27_
ref	0	g	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_g_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	⇒	#coq-LibSepReference-06de39bf13088f4f90583983ce65e722
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	b	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	(	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	≠	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a_x__27__3c__3e__27__x
ref	0	null	#coq-LibSepReference-null
ref	0	)	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	if	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_end_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	b	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	then	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_end_27_
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x_27_
ref	0	x	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	`.	#coq-LibSepReference-8e45340a54d108624916002b0e01c7ee
ref	0	head	#coq-Repr-head
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x_27_
ref	0	x	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x_27_
ref	0	;	#coq-LibSepReference-56accb00428c2a6753c1055752721c75
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	q	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	`.	#coq-LibSepReference-8e45340a54d108624916002b0e01c7ee
ref	0	tail	#coq-Repr-tail
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_g_27_
ref	0	g	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_g_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	q	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	end	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_end_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 77)`. -/
def b77 : String := r#"
def	0	triple_miter	coq-Repr-triple_miter
def	0	I	coq-Repr-I_3a_161
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	val	#coq-LibSepReference-val
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
def	0	L	coq-Repr-L_3a_162
def	0	f	coq-Repr-f_3a_163
ref	0	val	#coq-LibSepReference-val
def	0	p	coq-Repr-p_3a_164
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	x	coq-Repr-x_3a_165
def	0	L₁	coq-Repr-L1_3a_166
def	0	L₂	coq-Repr-L2_3a_167
ref	0	L	#coq-Repr-L_3a_162
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	L₁	#coq-Repr-L1_3a_166
ref	0	x	#coq-Repr-x_3a_165
ref	0	L₂	#coq-Repr-L2_3a_167
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	f	#coq-Repr-f_3a_163
ref	0	x	#coq-Repr-x_3a_165
ref	0	I	#coq-Repr-I_3a_161
ref	0	L₁	#coq-Repr-L1_3a_166
def	0	u	coq-Repr-u_3a_168
ref	0	I	#coq-Repr-I_3a_161
ref	0	L₁	#coq-Repr-L1_3a_166
ref	0	x	#coq-Repr-x_3a_165
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	3	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	miter	#coq-Repr-miter
ref	0	f	#coq-Repr-f_3a_163
ref	0	p	#coq-Repr-p_3a_164
ref	0	MList	#coq-Repr-MList
ref	0	L	#coq-Repr-L_3a_162
ref	0	p	#coq-Repr-p_3a_164
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	I	#coq-Repr-I_3a_161
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
def	0	u	coq-Repr-u_3a_169
ref	0	MList	#coq-Repr-MList
ref	0	L	#coq-Repr-L_3a_162
ref	0	p	#coq-Repr-p_3a_164
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	I	#coq-Repr-I_3a_161
ref	0	L	#coq-Repr-L_3a_162
"#

/-- Links of the Coq block `(links := 78)`. -/
def b78 : String := r#"
def	0	mlength_using_miter	coq-Repr-mlength_using_miter
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fun	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	⇒	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c_27_
ref	0	c	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	ref	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_ref_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	(	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	fun_	#coq-LibSepReference-18e506bfe2d719eeaa6cccd947a89ba6
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x_27_
ref	0	x	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x_27_
ref	0	⇒	#coq-LibSepReference-18e506bfe2d719eeaa6cccd947a89ba6
ref	0	incr	#coq-Basic-incr
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c_27_
ref	0	c	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c_27_
ref	0	)	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	miter	#coq-Repr-miter
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	;	#coq-LibSepReference-56accb00428c2a6753c1055752721c75
ref	0	get_and_free	#coq-Basic-get_and_free
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c_27_
ref	0	c	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
def	0	triple_mlength_using_miter	coq-Repr-triple_mlength_using_miter
def	0	p	coq-Repr-p_3a_170
def	0	L	coq-Repr-L_3a_171
ref	0	triple	#coq-LibSepReference-triple
ref	0	mlength_using_miter	#coq-Repr-mlength_using_miter
ref	0	p	#coq-Repr-p_3a_170
ref	0	MList	#coq-Repr-MList
ref	0	L	#coq-Repr-L_3a_171
ref	0	p	#coq-Repr-p_3a_170
def	0	r	coq-Repr-r_3a_172
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Repr-r_3a_172
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	L	#coq-Repr-L_3a_171
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	MList	#coq-Repr-MList
ref	0	L	#coq-Repr-L_3a_171
ref	0	p	#coq-Repr-p_3a_170
"#

/-- Links of the Coq block `(links := 79)`. -/
def b79 : String := r#"
def	0	cps_facto_aux	coq-Repr-cps_facto_aux
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fix	#coq-LibSepReference-06de39bf13088f4f90583983ce65e722
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_k_27_
ref	0	k	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_k_27_
ref	0	⇒	#coq-LibSepReference-06de39bf13088f4f90583983ce65e722
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	b	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	≤	#coq-LibSepReference-9ff281c3872a35aaa31aa0ff16f0b827
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	if	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	b	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	then	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_k_27_
ref	0	k	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_k_27_
ref	0	else	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_k2_27_
ref	0	k₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_k2_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	(	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	fun_	#coq-LibSepReference-6de150166dc2b6b515065825fd7ae19d
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_r_27_
ref	0	r	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_r_27_
ref	0	⇒	#coq-LibSepReference-6de150166dc2b6b515065825fd7ae19d
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_r2_27_
ref	0	r₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_r2_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	*	#coq-LibSepReference-8687bd0de562fa8820387e422eed2db3
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_r_27_
ref	0	r	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_r_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_k_27_
ref	0	k	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_k_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_r2_27_
ref	0	r₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_r2_27_
ref	0	)	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n2_27_
ref	0	n₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n2_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	-	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a_x__27_-_27__x
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n2_27_
ref	0	n₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n2_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_k2_27_
ref	0	k₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_k2_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
def	0	cps_facto	coq-Repr-cps_facto
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fun	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	⇒	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_k_27_
ref	0	k	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_k_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	(	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	fun_	#coq-LibSepReference-18e506bfe2d719eeaa6cccd947a89ba6
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_r_27_
ref	0	r	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_r_27_
ref	0	⇒	#coq-LibSepReference-18e506bfe2d719eeaa6cccd947a89ba6
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_r_27_
ref	0	r	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_r_27_
ref	0	)	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	cps_facto_aux	#coq-Repr-cps_facto_aux
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_k_27_
ref	0	k	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_k_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	Facto	#coq-Basic-Facto
"#

/-- Links of the Coq block `(links := 80)`. -/
def b80 : String := r#"
def	0	triple_cps_facto_aux	coq-Repr-triple_cps_facto_aux
def	0	n	coq-Repr-n_3a_173
def	0	k	coq-Repr-k_3a_174
ref	0	val	#coq-LibSepReference-val
def	0	F	coq-Repr-F_3a_175
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-Repr-n_3a_173
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	a	coq-Repr-a_3a_176
ref	0	triple	#coq-LibSepReference-triple
ref	0	k	#coq-Repr-k_3a_174
ref	0	a	#coq-Repr-a_3a_176
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
def	0	r	coq-Repr-r_3a_177
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Repr-r_3a_177
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	F	#coq-Repr-F_3a_175
ref	0	a	#coq-Repr-a_3a_176
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	cps_facto_aux	#coq-Repr-cps_facto_aux
ref	0	n	#coq-Repr-n_3a_173
ref	0	k	#coq-Repr-k_3a_174
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
def	0	r	coq-Repr-r_3a_178
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Repr-r_3a_178
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	F	#coq-Repr-F_3a_175
ref	0	facto	#coq-Basic-Facto_2e_facto
ref	0	n	#coq-Repr-n_3a_173
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
"#

/-- Links of the Coq block `(links := 81)`. -/
def b81 : String := r#"
def	0	triple_cps_facto	coq-Repr-triple_cps_facto
def	0	n	coq-Repr-n_3a_179
ref	0	n	#coq-Repr-n_3a_179
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	cps_facto	#coq-Repr-cps_facto
ref	0	n	#coq-Repr-n_3a_179
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
def	0	r	coq-Repr-r_3a_180
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Repr-r_3a_180
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	facto	#coq-Basic-Facto_2e_facto
ref	0	n	#coq-Repr-n_3a_179
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
"#

/-- Links of the Coq block `(links := 82)`. -/
def b82 : String := r#"
def	0	cps_append_aux	coq-Repr-cps_append_aux
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fix	#coq-LibSepReference-06de39bf13088f4f90583983ce65e722
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p1_27_
ref	0	p₁	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p1_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p2_27_
ref	0	p₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p2_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_k_27_
ref	0	k	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_k_27_
ref	0	⇒	#coq-LibSepReference-06de39bf13088f4f90583983ce65e722
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	b	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	(	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p1_27_
ref	0	p₁	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p1_27_
ref	0	=	#coq-LibSepReference-3fbef795df792463de2da5f563e20424
ref	0	null	#coq-LibSepReference-null
ref	0	)	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	if	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	b	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	then	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_k_27_
ref	0	k	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_k_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p2_27_
ref	0	p₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p2_27_
ref	0	else	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q1_27_
ref	0	q₁	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q1_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p1_27_
ref	0	p₁	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p1_27_
ref	0	`.	#coq-LibSepReference-8e45340a54d108624916002b0e01c7ee
ref	0	tail	#coq-Repr-tail
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_k2_27_
ref	0	k₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_k2_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	(	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	fun_	#coq-LibSepReference-18e506bfe2d719eeaa6cccd947a89ba6
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_r_27_
ref	0	r	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_r_27_
ref	0	⇒	#coq-LibSepReference-18e506bfe2d719eeaa6cccd947a89ba6
ref	0	(	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p1_27_
ref	0	p₁	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p1_27_
ref	0	`.	#coq-LibSepReference-ed9bce70f2e963efb3aa4cfc718e9949
ref	0	tail	#coq-Repr-tail
ref	0	:=	#coq-LibSepReference-ed9bce70f2e963efb3aa4cfc718e9949
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_r_27_
ref	0	r	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_r_27_
ref	0	;	#coq-LibSepReference-56accb00428c2a6753c1055752721c75
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_k_27_
ref	0	k	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_k_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p1_27_
ref	0	p₁	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p1_27_
ref	0	))	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q1_27_
ref	0	q₁	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q1_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p2_27_
ref	0	p₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p2_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_k2_27_
ref	0	k₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_k2_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
def	0	cps_append	coq-Repr-cps_append
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fun	#coq-LibSepReference-bfe3f2ff4c10f23c7c7f24aa5367bca5
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p1_27_
ref	0	p₁	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p1_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p2_27_
ref	0	p₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p2_27_
ref	0	⇒	#coq-LibSepReference-bfe3f2ff4c10f23c7c7f24aa5367bca5
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	(	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	fun_	#coq-LibSepReference-18e506bfe2d719eeaa6cccd947a89ba6
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_r_27_
ref	0	r	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_r_27_
ref	0	⇒	#coq-LibSepReference-18e506bfe2d719eeaa6cccd947a89ba6
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_r_27_
ref	0	r	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_r_27_
ref	0	)	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	cps_append_aux	#coq-Repr-cps_append_aux
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p1_27_
ref	0	p₁	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p1_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p2_27_
ref	0	p₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p2_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 83)`. -/
def b83 : String := r#"
def	0	triple_cps_append_aux	coq-Repr-triple_cps_append_aux
def	0	H	coq-Repr-H_3a_181
def	0	Q	coq-Repr-Q_3a_182
def	0	L₁	coq-Repr-L1_3a_183
def	0	L₂	coq-Repr-L2_3a_184
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	val	#coq-LibSepReference-val
def	0	p₁	coq-Repr-p1_3a_185
def	0	p₂	coq-Repr-p2_3a_186
ref	0	loc	#coq-LibSepReference-loc
def	0	k	coq-Repr-k_3a_187
ref	0	val	#coq-LibSepReference-val
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	p₃	coq-Repr-p3_3a_188
ref	0	loc	#coq-LibSepReference-loc
ref	0	triple	#coq-LibSepReference-triple
ref	0	k	#coq-Repr-k_3a_187
ref	0	p₃	#coq-Repr-p3_3a_188
ref	0	MList	#coq-Repr-MList
ref	0	L₁	#coq-Repr-L1_3a_183
ref	0	L₂	#coq-Repr-L2_3a_184
ref	0	p₃	#coq-Repr-p3_3a_188
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H	#coq-Repr-H_3a_181
ref	0	Q	#coq-Repr-Q_3a_182
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	cps_append_aux	#coq-Repr-cps_append_aux
ref	0	p₁	#coq-Repr-p1_3a_185
ref	0	p₂	#coq-Repr-p2_3a_186
ref	0	k	#coq-Repr-k_3a_187
ref	0	MList	#coq-Repr-MList
ref	0	L₁	#coq-Repr-L1_3a_183
ref	0	p₁	#coq-Repr-p1_3a_185
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	MList	#coq-Repr-MList
ref	0	L₂	#coq-Repr-L2_3a_184
ref	0	p₂	#coq-Repr-p2_3a_186
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H	#coq-Repr-H_3a_181
ref	0	Q	#coq-Repr-Q_3a_182
"#

/-- Links of the Coq block `(links := 84)`. -/
def b84 : String := r#"
def	0	triple_cps_append	coq-Repr-triple_cps_append
def	0	L₁	coq-Repr-L1_3a_189
def	0	L₂	coq-Repr-L2_3a_190
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	val	#coq-LibSepReference-val
def	0	p₁	coq-Repr-p1_3a_191
def	0	p₂	coq-Repr-p2_3a_192
ref	0	loc	#coq-LibSepReference-loc
ref	0	triple	#coq-LibSepReference-triple
ref	0	cps_append	#coq-Repr-cps_append
ref	0	p₁	#coq-Repr-p1_3a_191
ref	0	p₂	#coq-Repr-p2_3a_192
ref	0	MList	#coq-Repr-MList
ref	0	L₁	#coq-Repr-L1_3a_189
ref	0	p₁	#coq-Repr-p1_3a_191
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	MList	#coq-Repr-MList
ref	0	L₂	#coq-Repr-L2_3a_190
ref	0	p₂	#coq-Repr-p2_3a_192
ref	0	funloc	#coq-Basic-41749fe005eef2f7f0316a63bdabe5a8
def	0	p₃	coq-Repr-p3_3a_193
ref	0	⇒	#coq-Basic-41749fe005eef2f7f0316a63bdabe5a8
ref	0	MList	#coq-Repr-MList
ref	0	L₁	#coq-Repr-L1_3a_189
ref	0	L₂	#coq-Repr-L2_3a_190
ref	0	p₃	#coq-Repr-p3_3a_193
"#

end SLF.Repr.CoqLinks

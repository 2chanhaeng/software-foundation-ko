/-!
The identifier links of the Coq blocks of `SLF.Basic`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace SLF.Basic.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	LibSepReference	@LibSepReference
ref	0	ProgramSyntax	#coq-LibSepReference-ProgramSyntax
ref	0	DemoPrograms	#coq-LibSepReference-DemoPrograms
ref	0	loc	#coq-LibSepReference-loc
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	incr	coq-Basic-incr
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fun	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	⇒	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	!	#coq-LibSepReference-27f9d9ef09cb3e20c393642accbfc5d1
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	m	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	+	#coq-LibSepReference-590da34eb63eef1c68773c655749c128
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	:=	#coq-LibSepReference-e0633f114fcb17e965cb872e30ce07a5
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	m	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	triple_incr	coq-Basic-triple_incr
def	0	p	coq-Basic-p_3a_1
ref	0	loc	#coq-LibSepReference-loc
def	0	n	coq-Basic-n_3a_2
ref	0	triple	#coq-LibSepReference-triple
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	incr	#coq-Basic-incr
ref	0	p	#coq-Basic-p_3a_1
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	p	#coq-Basic-p_3a_1
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Basic-n_3a_2
ref	0	p	#coq-Basic-p_3a_1
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	(	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Basic-n_3a_2
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	)	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	triple_incr'	coq-Basic-triple_incr_27_
def	0	p	coq-Basic-p_3a_3
ref	0	loc	#coq-LibSepReference-loc
def	0	n	coq-Basic-n_3a_4
ref	0	triple	#coq-LibSepReference-triple
ref	0	incr	#coq-Basic-incr
ref	0	p	#coq-Basic-p_3a_3
ref	0	p	#coq-Basic-p_3a_3
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Basic-n_3a_4
ref	0	p	#coq-Basic-p_3a_3
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	(	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Basic-n_3a_4
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	)	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	example_let	coq-Basic-example_let
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fun	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	⇒	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_a_27_
ref	0	a	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_a_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	+	#coq-LibSepReference-590da34eb63eef1c68773c655749c128
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	b	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	-	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a_x__27_-_27__x
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_a_27_
ref	0	a	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_a_27_
ref	0	+	#coq-LibSepReference-590da34eb63eef1c68773c655749c128
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	b	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	triple_example_let	coq-Basic-triple_example_let
def	0	n	coq-Basic-n_3a_5
ref	0	triple	#coq-LibSepReference-triple
ref	0	example_let	#coq-Basic-example_let
ref	0	n	#coq-Basic-n_3a_5
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
def	0	r	coq-Basic-r_3a_6
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Basic-r_3a_6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	*	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#d3ea1afb7d81263dc23c4eb0da2a3c4e
ref	0	n	#coq-Basic-n_3a_5
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	quadruple	coq-Basic-quadruple
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fun	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	⇒	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	m	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	+	#coq-LibSepReference-590da34eb63eef1c68773c655749c128
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	m	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	+	#coq-LibSepReference-590da34eb63eef1c68773c655749c128
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	m	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	inplace_double	coq-Basic-inplace_double
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fun	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	⇒	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	!	#coq-LibSepReference-27f9d9ef09cb3e20c393642accbfc5d1
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	m	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	+	#coq-LibSepReference-590da34eb63eef1c68773c655749c128
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	:=	#coq-LibSepReference-e0633f114fcb17e965cb872e30ce07a5
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	m	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	incr_two	coq-Basic-incr_two
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fun	#coq-LibSepReference-bfe3f2ff4c10f23c7c7f24aa5367bca5
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	q	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	⇒	#coq-LibSepReference-bfe3f2ff4c10f23c7c7f24aa5367bca5
ref	0	incr	#coq-Basic-incr
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	;	#coq-LibSepReference-56accb00428c2a6753c1055752721c75
ref	0	incr	#coq-Basic-incr
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	q	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	triple_incr_two	coq-Basic-triple_incr_two
def	0	p	coq-Basic-p_3a_7
def	0	q	coq-Basic-q_3a_8
ref	0	loc	#coq-LibSepReference-loc
def	0	n	coq-Basic-n_3a_9
def	0	m	coq-Basic-m_3a_10
ref	0	triple	#coq-LibSepReference-triple
ref	0	incr_two	#coq-Basic-incr_two
ref	0	p	#coq-Basic-p_3a_7
ref	0	q	#coq-Basic-q_3a_8
ref	0	p	#coq-Basic-p_3a_7
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Basic-n_3a_9
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	q	#coq-Basic-q_3a_8
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	m	#coq-Basic-m_3a_10
ref	0	p	#coq-Basic-p_3a_7
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	(	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Basic-n_3a_9
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	)	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	q	#coq-Basic-q_3a_8
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	(	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	m	#coq-Basic-m_3a_10
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	)	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
def	0	aliased_call	coq-Basic-aliased_call
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fun	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	⇒	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	incr_two	#coq-Basic-incr_two
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	triple_aliased_call	coq-Basic-triple_aliased_call
def	0	p	coq-Basic-p_3a_11
ref	0	loc	#coq-LibSepReference-loc
def	0	n	coq-Basic-n_3a_12
ref	0	triple	#coq-LibSepReference-triple
ref	0	aliased_call	#coq-Basic-aliased_call
ref	0	p	#coq-Basic-p_3a_11
ref	0	p	#coq-Basic-p_3a_11
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Basic-n_3a_12
ref	0	p	#coq-Basic-p_3a_11
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	(	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Basic-n_3a_12
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	)	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	triple_incr_two_aliased	coq-Basic-triple_incr_two_aliased
def	0	p	coq-Basic-p_3a_13
ref	0	loc	#coq-LibSepReference-loc
def	0	n	coq-Basic-n_3a_14
ref	0	triple	#coq-LibSepReference-triple
ref	0	incr_two	#coq-Basic-incr_two
ref	0	p	#coq-Basic-p_3a_13
ref	0	p	#coq-Basic-p_3a_13
ref	0	p	#coq-Basic-p_3a_13
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Basic-n_3a_14
ref	0	p	#coq-Basic-p_3a_13
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	(	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Basic-n_3a_14
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	)	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
def	0	p	coq-Basic-p_3a_15
ref	0	loc	#coq-LibSepReference-loc
def	0	n	coq-Basic-n_3a_16
ref	0	triple	#coq-LibSepReference-triple
ref	0	aliased_call	#coq-Basic-aliased_call
ref	0	p	#coq-Basic-p_3a_15
ref	0	p	#coq-Basic-p_3a_15
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Basic-n_3a_16
ref	0	p	#coq-Basic-p_3a_15
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	(	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Basic-n_3a_16
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	)	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	triple_incr_two_aliased	#coq-Basic-triple_incr_two_aliased
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
def	0	incr_first	coq-Basic-incr_first
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fun	#coq-LibSepReference-bfe3f2ff4c10f23c7c7f24aa5367bca5
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	q	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	⇒	#coq-LibSepReference-bfe3f2ff4c10f23c7c7f24aa5367bca5
ref	0	incr	#coq-Basic-incr
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
def	0	triple_incr_first	coq-Basic-triple_incr_first
def	0	p	coq-Basic-p_3a_17
def	0	q	coq-Basic-q_3a_18
ref	0	loc	#coq-LibSepReference-loc
def	0	n	coq-Basic-n_3a_19
def	0	m	coq-Basic-m_3a_20
ref	0	triple	#coq-LibSepReference-triple
ref	0	incr_first	#coq-Basic-incr_first
ref	0	p	#coq-Basic-p_3a_17
ref	0	q	#coq-Basic-q_3a_18
ref	0	p	#coq-Basic-p_3a_17
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Basic-n_3a_19
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	q	#coq-Basic-q_3a_18
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	m	#coq-Basic-m_3a_20
ref	0	p	#coq-Basic-p_3a_17
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	(	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Basic-n_3a_19
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	)	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	q	#coq-Basic-q_3a_18
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	m	#coq-Basic-m_3a_20
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
def	0	triple_incr_first'	coq-Basic-triple_incr_first_27_
def	0	p	coq-Basic-p_3a_21
def	0	q	coq-Basic-q_3a_22
ref	0	loc	#coq-LibSepReference-loc
def	0	n	coq-Basic-n_3a_23
ref	0	triple	#coq-LibSepReference-triple
ref	0	incr_first	#coq-Basic-incr_first
ref	0	p	#coq-Basic-p_3a_21
ref	0	q	#coq-Basic-q_3a_22
ref	0	p	#coq-Basic-p_3a_21
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Basic-n_3a_23
ref	0	p	#coq-Basic-p_3a_21
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	(	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Basic-n_3a_23
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	)	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
def	0	triple_incr_first_derived	coq-Basic-triple_incr_first_derived
def	0	p	coq-Basic-p_3a_24
def	0	q	coq-Basic-q_3a_25
ref	0	loc	#coq-LibSepReference-loc
def	0	n	coq-Basic-n_3a_26
def	0	m	coq-Basic-m_3a_27
ref	0	triple	#coq-LibSepReference-triple
ref	0	incr_first	#coq-Basic-incr_first
ref	0	p	#coq-Basic-p_3a_24
ref	0	q	#coq-Basic-q_3a_25
ref	0	p	#coq-Basic-p_3a_24
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Basic-n_3a_26
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	q	#coq-Basic-q_3a_25
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	m	#coq-Basic-m_3a_27
ref	0	p	#coq-Basic-p_3a_24
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	(	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Basic-n_3a_26
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	)	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	q	#coq-Basic-q_3a_25
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	m	#coq-Basic-m_3a_27
ref	0	triple_incr_first'	#coq-Basic-triple_incr_first_27_
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
def	0	transfer	coq-Basic-transfer
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fun	#coq-LibSepReference-bfe3f2ff4c10f23c7c7f24aa5367bca5
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	q	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	⇒	#coq-LibSepReference-bfe3f2ff4c10f23c7c7f24aa5367bca5
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	!	#coq-LibSepReference-27f9d9ef09cb3e20c393642accbfc5d1
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	m	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	!	#coq-LibSepReference-27f9d9ef09cb3e20c393642accbfc5d1
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	q	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_s_27_
ref	0	s	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_s_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	+	#coq-LibSepReference-590da34eb63eef1c68773c655749c128
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	m	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	:=	#coq-LibSepReference-e0633f114fcb17e965cb872e30ce07a5
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_s_27_
ref	0	s	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_s_27_
ref	0	;	#coq-LibSepReference-56accb00428c2a6753c1055752721c75
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	q	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	:=	#coq-LibSepReference-e0633f114fcb17e965cb872e30ce07a5
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
def	0	triple_ref	coq-Basic-triple_ref
def	0	v	coq-Basic-v_3a_28
ref	0	val	#coq-LibSepReference-val
ref	0	triple	#coq-LibSepReference-triple
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	ref	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_ref_27_
ref	0	v	#coq-Basic-v_3a_28
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
def	0	r	coq-Basic-r_3a_29
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	p	coq-Basic-p_3a_30
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Basic-r_3a_29
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_loc	#coq-LibSepReference-val_loc
ref	0	p	#coq-Basic-p_3a_30
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-Basic-p_3a_30
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	v	#coq-Basic-v_3a_28
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
def	0	"	coq-Basic-41749fe005eef2f7f0316a63bdabe5a8
def	0	r	coq-Basic-r_3a_33
ref	0	val	#coq-LibSepReference-val
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	p	coq-Basic-p_3a_34
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Basic-r_3a_33
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_loc	#coq-LibSepReference-val_loc
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
"#

/-- Links of the Coq block `(links := 22)`. -/
def b22 : String := r#"
def	0	triple_ref'	coq-Basic-triple_ref_27_
def	0	v	coq-Basic-v_3a_35
ref	0	val	#coq-LibSepReference-val
ref	0	triple	#coq-LibSepReference-triple
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	ref	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_ref_27_
ref	0	v	#coq-Basic-v_3a_35
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
ref	0	funloc	#coq-Basic-41749fe005eef2f7f0316a63bdabe5a8
def	0	p	coq-Basic-p_3a_36
ref	0	⇒	#coq-Basic-41749fe005eef2f7f0316a63bdabe5a8
ref	0	p	#coq-Basic-p_3a_36
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	v	#coq-Basic-v_3a_35
"#

/-- Links of the Coq block `(links := 23)`. -/
def b23 : String := r#"
def	0	ref_greater	coq-Basic-ref_greater
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fun	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	⇒	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	!	#coq-LibSepReference-27f9d9ef09cb3e20c393642accbfc5d1
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	m	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	+	#coq-LibSepReference-590da34eb63eef1c68773c655749c128
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	ref	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_ref_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	m	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 24)`. -/
def b24 : String := r#"
def	0	triple_ref_greater	coq-Basic-triple_ref_greater
def	0	p	coq-Basic-p_3a_41
ref	0	loc	#coq-LibSepReference-loc
def	0	n	coq-Basic-n_3a_42
ref	0	triple	#coq-LibSepReference-triple
ref	0	ref_greater	#coq-Basic-ref_greater
ref	0	p	#coq-Basic-p_3a_41
ref	0	p	#coq-Basic-p_3a_41
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Basic-n_3a_42
ref	0	funloc	#coq-Basic-41749fe005eef2f7f0316a63bdabe5a8
def	0	q	coq-Basic-q_3a_43
ref	0	⇒	#coq-Basic-41749fe005eef2f7f0316a63bdabe5a8
ref	0	p	#coq-Basic-p_3a_41
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Basic-n_3a_42
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	q	#coq-Basic-q_3a_43
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	(	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Basic-n_3a_42
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	)	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
"#

/-- Links of the Coq block `(links := 25)`. -/
def b25 : String := r#"
def	0	triple_ref_with_frame	coq-Basic-triple_ref_with_frame
def	0	p'	coq-Basic-p_27__3a_46
ref	0	loc	#coq-LibSepReference-loc
def	0	v'	coq-Basic-v_27__3a_47
ref	0	val	#coq-LibSepReference-val
def	0	v	coq-Basic-v_3a_48
ref	0	val	#coq-LibSepReference-val
ref	0	triple	#coq-LibSepReference-triple
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	ref	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_ref_27_
ref	0	v	#coq-Basic-v_3a_48
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	p'	#coq-Basic-p_27__3a_46
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	v'	#coq-Basic-v_27__3a_47
ref	0	funloc	#coq-Basic-41749fe005eef2f7f0316a63bdabe5a8
def	0	p	coq-Basic-p_3a_49
ref	0	⇒	#coq-Basic-41749fe005eef2f7f0316a63bdabe5a8
ref	0	p	#coq-Basic-p_3a_49
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	v	#coq-Basic-v_3a_48
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p'	#coq-Basic-p_27__3a_46
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	v'	#coq-Basic-v_27__3a_47
"#

/-- Links of the Coq block `(links := 26)`. -/
def b26 : String := r#"
def	0	succ_using_incr_attempt	coq-Basic-succ_using_incr_attempt
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fun	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	⇒	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	ref	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_ref_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	incr	#coq-Basic-incr
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	;	#coq-LibSepReference-56accb00428c2a6753c1055752721c75
ref	0	!	#coq-LibSepReference-27f9d9ef09cb3e20c393642accbfc5d1
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 27)`. -/
def b27 : String := r#"
def	0	triple_succ_using_incr_attempt	coq-Basic-triple_succ_using_incr_attempt
def	0	n	coq-Basic-n_3a_54
ref	0	triple	#coq-LibSepReference-triple
ref	0	succ_using_incr_attempt	#coq-Basic-succ_using_incr_attempt
ref	0	n	#coq-Basic-n_3a_54
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
def	0	r	coq-Basic-r_3a_55
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Basic-r_3a_55
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Basic-n_3a_54
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
"#

/-- Links of the Coq block `(links := 28)`. -/
def b28 : String := r#"
def	0	triple_succ_using_incr_attempt'	coq-Basic-triple_succ_using_incr_attempt_27_
def	0	n	coq-Basic-n_3a_56
ref	0	triple	#coq-LibSepReference-triple
ref	0	succ_using_incr_attempt	#coq-Basic-succ_using_incr_attempt
ref	0	n	#coq-Basic-n_3a_56
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
def	0	r	coq-Basic-r_3a_57
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Basic-r_3a_57
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Basic-n_3a_56
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	p	coq-Basic-p_3a_58
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	(	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	p	#coq-Basic-p_3a_58
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	(	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Basic-n_3a_56
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	)	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	)	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
"#

/-- Links of the Coq block `(links := 29)`. -/
def b29 : String := r#"
def	0	succ_using_incr	coq-Basic-succ_using_incr
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fun	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	⇒	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	ref	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_ref_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	incr	#coq-Basic-incr
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	;	#coq-LibSepReference-56accb00428c2a6753c1055752721c75
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x_27_
ref	0	x	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	!	#coq-LibSepReference-27f9d9ef09cb3e20c393642accbfc5d1
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	free	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_free_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	;	#coq-LibSepReference-56accb00428c2a6753c1055752721c75
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x_27_
ref	0	x	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 30)`. -/
def b30 : String := r#"
def	0	triple_succ_using_incr	coq-Basic-triple_succ_using_incr
def	0	n	coq-Basic-n_3a_59
ref	0	triple	#coq-LibSepReference-triple
ref	0	succ_using_incr	#coq-Basic-succ_using_incr
ref	0	n	#coq-Basic-n_3a_59
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
def	0	r	coq-Basic-r_3a_60
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Basic-r_3a_60
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Basic-n_3a_59
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
"#

/-- Links of the Coq block `(links := 31)`. -/
def b31 : String := r#"
def	0	get_and_free	coq-Basic-get_and_free
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fun	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	⇒	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_v_27_
ref	0	v	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_v_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	!	#coq-LibSepReference-27f9d9ef09cb3e20c393642accbfc5d1
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	free	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_free_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	;	#coq-LibSepReference-56accb00428c2a6753c1055752721c75
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_v_27_
ref	0	v	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_v_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 32)`. -/
def b32 : String := r#"
def	0	triple_get_and_free	coq-Basic-triple_get_and_free
def	0	p	coq-Basic-p_3a_61
def	0	v	coq-Basic-v_3a_62
ref	0	triple	#coq-LibSepReference-triple
ref	0	get_and_free	#coq-Basic-get_and_free
ref	0	p	#coq-Basic-p_3a_61
ref	0	p	#coq-Basic-p_3a_61
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	v	#coq-Basic-v_3a_62
def	0	r	coq-Basic-r_3a_63
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Basic-r_3a_63
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	v	#coq-Basic-v_3a_62
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
"#

/-- Links of the Coq block `(links := 33)`. -/
def b33 : String := r#"
def	0	triple_rand	coq-Basic-triple_rand
def	0	n	coq-Basic-n_3a_64
ref	0	n	#coq-Basic-n_3a_64
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_rand	#coq-LibSepReference-val_rand
ref	0	n	#coq-Basic-n_3a_64
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
def	0	r	coq-Basic-r_3a_65
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	m	coq-Basic-m_3a_66
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Basic-r_3a_65
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	m	#coq-Basic-m_3a_66
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	m	#coq-Basic-m_3a_66
ref	0	n	#coq-Basic-n_3a_64
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
"#

/-- Links of the Coq block `(links := 34)`. -/
def b34 : String := r#"
def	0	two_dice	coq-Basic-two_dice
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fun	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_u_27_
ref	0	u	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_u_27_
ref	0	⇒	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n1_27_
ref	0	n₁	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n1_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	val_rand	#coq-LibSepReference-val_rand
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n2_27_
ref	0	n₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n2_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	val_rand	#coq-LibSepReference-val_rand
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_s_27_
ref	0	s	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_s_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n1_27_
ref	0	n₁	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n1_27_
ref	0	+	#coq-LibSepReference-590da34eb63eef1c68773c655749c128
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n2_27_
ref	0	n₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n2_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_s_27_
ref	0	s	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_s_27_
ref	0	+	#coq-LibSepReference-590da34eb63eef1c68773c655749c128
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 35)`. -/
def b35 : String := r#"
def	0	triple_two_dice	coq-Basic-triple_two_dice
ref	0	triple	#coq-LibSepReference-triple
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	two_dice	#coq-Basic-two_dice
ref	0	()	#coq-LibSepReference-71337baa9b3f1f61552031a8e9cb9237
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
def	0	r	coq-Basic-r_3a_69
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	n	coq-Basic-n_3a_70
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Basic-r_3a_69
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	n	#coq-Basic-n_3a_70
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	n	#coq-Basic-n_3a_70
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
"#

/-- Links of the Coq block `(links := 36)`. -/
def b36 : String := r#"
def	0	Facto	coq-Basic-Facto
def	0	facto	coq-Basic-Facto_2e_facto
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
"#

/-- Links of the Coq block `(links := 37)`. -/
def b37 : String := r#"
def	0	facto_init	coq-Basic-Facto_2e_facto_init
def	0	n	coq-Basic-n_3a_73
ref	0	n	#coq-Basic-n_3a_73
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	facto	#coq-Basic-Facto_2e_facto
ref	0	n	#coq-Basic-n_3a_73
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	facto_step	coq-Basic-Facto_2e_facto_step
def	0	n	coq-Basic-n_3a_76
ref	0	n	#coq-Basic-n_3a_76
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	facto	#coq-Basic-Facto_2e_facto
ref	0	n	#coq-Basic-n_3a_76
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Basic-n_3a_76
ref	0	*	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#d3ea1afb7d81263dc23c4eb0da2a3c4e
ref	0	(	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#d3ea1afb7d81263dc23c4eb0da2a3c4e
ref	0	facto	#coq-Basic-Facto_2e_facto
ref	0	n	#coq-Basic-n_3a_76
ref	0	-	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	1	)	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#d3ea1afb7d81263dc23c4eb0da2a3c4e
"#

/-- Links of the Coq block `(links := 38)`. -/
def b38 : String := r#"
def	0	facto_succ	coq-Basic-Facto_2e_facto_succ
def	0	i	coq-Basic-i_3a_79
ref	0	i	#coq-Basic-i_3a_79
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	facto	#coq-Basic-Facto_2e_facto
ref	0	i	#coq-Basic-i_3a_79
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#d3ea1afb7d81263dc23c4eb0da2a3c4e
ref	0	i	#coq-Basic-i_3a_79
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	)	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#d3ea1afb7d81263dc23c4eb0da2a3c4e
ref	0	*	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#d3ea1afb7d81263dc23c4eb0da2a3c4e
ref	0	facto	#coq-Basic-Facto_2e_facto
ref	0	i	#coq-Basic-i_3a_79
ref	0	facto_step	#coq-Basic-Facto_2e_facto_step
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	Facto	#coq-Basic-Facto
ref	0	Facto	#coq-Basic-Facto
"#

/-- Links of the Coq block `(links := 39)`. -/
def b39 : String := r#"
def	0	factorec	coq-Basic-factorec
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fix	#coq-LibSepReference-7809db93a49fc4341c1251bb4de79a62
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	⇒	#coq-LibSepReference-7809db93a49fc4341c1251bb4de79a62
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
ref	0	else	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x_27_
ref	0	x	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	-	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a_x__27_-_27__x
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_y_27_
ref	0	y	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_y_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x_27_
ref	0	x	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	*	#coq-LibSepReference-8687bd0de562fa8820387e422eed2db3
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_y_27_
ref	0	y	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_y_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 40)`. -/
def b40 : String := r#"
def	0	triple_factorec	coq-Basic-triple_factorec
def	0	n	coq-Basic-n_3a_80
ref	0	n	#coq-Basic-n_3a_80
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	factorec	#coq-Basic-factorec
ref	0	n	#coq-Basic-n_3a_80
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
def	0	r	coq-Basic-r_3a_81
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Basic-r_3a_81
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	facto	@Basic
ref	0	n	#coq-Basic-n_3a_80
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
"#

/-- Links of the Coq block `(links := 41)`. -/
def b41 : String := r#"
ref	0	facto_init	@Basic
"#

/-- Links of the Coq block `(links := 42)`. -/
def b42 : String := r#"
ref	0	facto_step	@Basic
"#

/-- Links of the Coq block `(links := 43)`. -/
def b43 : String := r#"
def	0	repeat_incr	coq-Basic-repeat_incr
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fix	#coq-LibSepReference-06de39bf13088f4f90583983ce65e722
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	m	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	⇒	#coq-LibSepReference-06de39bf13088f4f90583983ce65e722
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	b	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	m	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	>	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a_x__27__3e__27__x
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	if	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_end_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	b	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	then	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_end_27_
ref	0	incr	#coq-Basic-incr
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	;	#coq-LibSepReference-56accb00428c2a6753c1055752721c75
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x_27_
ref	0	x	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	m	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	-	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a_x__27_-_27__x
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x_27_
ref	0	x	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x_27_
ref	0	end	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_end_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 44)`. -/
def b44 : String := r#"
def	0	triple_repeat_incr	coq-Basic-triple_repeat_incr
def	0	m	coq-Basic-m_3a_82
def	0	n	coq-Basic-n_3a_83
def	0	p	coq-Basic-p_3a_84
ref	0	loc	#coq-LibSepReference-loc
ref	0	m	#coq-Basic-m_3a_82
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	repeat_incr	#coq-Basic-repeat_incr
ref	0	p	#coq-Basic-p_3a_84
ref	0	m	#coq-Basic-m_3a_82
ref	0	p	#coq-Basic-p_3a_84
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Basic-n_3a_83
ref	0	p	#coq-Basic-p_3a_84
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	(	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Basic-n_3a_83
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	m	#coq-Basic-m_3a_82
ref	0	)	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
"#

/-- Links of the Coq block `(links := 45)`. -/
def b45 : String := r#"
def	0	triple_repeat_incr'	coq-Basic-triple_repeat_incr_27_
def	0	p	coq-Basic-p_3a_85
ref	0	loc	#coq-LibSepReference-loc
def	0	n	coq-Basic-n_3a_86
def	0	m	coq-Basic-m_3a_87
ref	0	m	#coq-Basic-m_3a_87
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	repeat_incr	#coq-Basic-repeat_incr
ref	0	p	#coq-Basic-p_3a_85
ref	0	m	#coq-Basic-m_3a_87
ref	0	p	#coq-Basic-p_3a_85
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Basic-n_3a_86
ref	0	p	#coq-Basic-p_3a_85
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	(	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Basic-n_3a_86
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	m	#coq-Basic-m_3a_87
ref	0	)	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
"#

/-- Links of the Coq block `(links := 46)`. -/
def b46 : String := r#"
def	0	triple_repeat_incr_incorrect	coq-Basic-triple_repeat_incr_incorrect
def	0	p	coq-Basic-p_3a_88
ref	0	loc	#coq-LibSepReference-loc
def	0	n	coq-Basic-n_3a_89
def	0	m	coq-Basic-m_3a_90
ref	0	triple	#coq-LibSepReference-triple
ref	0	repeat_incr	#coq-Basic-repeat_incr
ref	0	p	#coq-Basic-p_3a_88
ref	0	m	#coq-Basic-m_3a_90
ref	0	p	#coq-Basic-p_3a_88
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Basic-n_3a_89
ref	0	p	#coq-Basic-p_3a_88
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	(	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Basic-n_3a_89
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	m	#coq-Basic-m_3a_90
ref	0	)	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
"#

/-- Links of the Coq block `(links := 47)`. -/
def b47 : String := r#"
def	0	max_l	coq-Basic-max_l
def	0	n	coq-Basic-n_3a_91
def	0	m	coq-Basic-m_3a_92
ref	0	n	#coq-Basic-n_3a_91
ref	0	m	#coq-Basic-m_3a_92
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-Basic-n_3a_91
ref	0	m	#coq-Basic-m_3a_92
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Basic-n_3a_91
def	0	max_r	coq-Basic-max_r
def	0	n	coq-Basic-n_3a_93
def	0	m	coq-Basic-m_3a_94
ref	0	n	#coq-Basic-n_3a_93
ref	0	m	#coq-Basic-m_3a_94
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-Basic-n_3a_93
ref	0	m	#coq-Basic-m_3a_94
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-Basic-m_3a_94
"#

/-- Links of the Coq block `(links := 48)`. -/
def b48 : String := r#"
def	0	p	coq-Basic-p_3a_95
ref	0	loc	#coq-LibSepReference-loc
def	0	n	coq-Basic-n_3a_96
def	0	m	coq-Basic-m_3a_97
ref	0	triple	#coq-LibSepReference-triple
ref	0	repeat_incr	#coq-Basic-repeat_incr
ref	0	p	#coq-Basic-p_3a_95
ref	0	m	#coq-Basic-m_3a_97
ref	0	p	#coq-Basic-p_3a_95
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Basic-n_3a_96
ref	0	p	#coq-Basic-p_3a_95
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	(	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Basic-n_3a_96
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	m	#coq-Basic-m_3a_97
ref	0	)	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
"#

/-- Links of the Coq block `(links := 49)`. -/
def b49 : String := r#"
def	0	step_transfer	coq-Basic-step_transfer
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fix	#coq-LibSepReference-06de39bf13088f4f90583983ce65e722
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	q	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	⇒	#coq-LibSepReference-06de39bf13088f4f90583983ce65e722
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	m	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	!	#coq-LibSepReference-27f9d9ef09cb3e20c393642accbfc5d1
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	q	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	b	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	m	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	>	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a_x__27__3e__27__x
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	if	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_end_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	b	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	then	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_end_27_
ref	0	incr	#coq-Basic-incr
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	;	#coq-LibSepReference-56accb00428c2a6753c1055752721c75
ref	0	decr	#coq-LibSepReference-DemoPrograms_2e_Def_decr_2e_decr
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	q	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	;	#coq-LibSepReference-56accb00428c2a6753c1055752721c75
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	q	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	end	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_end_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 50)`. -/
def b50 : String := r#"
def	0	triple_step_transfer	coq-Basic-triple_step_transfer
def	0	p	coq-Basic-p_3a_98
def	0	q	coq-Basic-q_3a_99
def	0	n	coq-Basic-n_3a_100
def	0	m	coq-Basic-m_3a_101
ref	0	m	#coq-Basic-m_3a_101
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	step_transfer	#coq-Basic-step_transfer
ref	0	p	#coq-Basic-p_3a_98
ref	0	q	#coq-Basic-q_3a_99
ref	0	p	#coq-Basic-p_3a_98
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Basic-n_3a_100
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	q	#coq-Basic-q_3a_99
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	m	#coq-Basic-m_3a_101
ref	0	p	#coq-Basic-p_3a_98
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	(	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-Basic-n_3a_100
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	m	#coq-Basic-m_3a_101
ref	0	)	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	q	#coq-Basic-q_3a_99
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
"#

/-- Links of the Coq block `(links := 51)`. -/
def b51 : String := r#"
def	0	factoimp_aux	coq-Basic-factoimp_aux
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fix	#coq-LibSepReference-06de39bf13088f4f90583983ce65e722
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_r_27_
ref	0	r	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_r_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i_27_
ref	0	i	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	⇒	#coq-LibSepReference-06de39bf13088f4f90583983ce65e722
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	b	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i_27_
ref	0	i	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i_27_
ref	0	<	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a_x__27__3c__27__x
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	if	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_end_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	b	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	then	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_end_27_
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_j_27_
ref	0	j	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_j_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i_27_
ref	0	i	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i_27_
ref	0	+	#coq-LibSepReference-590da34eb63eef1c68773c655749c128
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_s_27_
ref	0	s	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_s_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	!	#coq-LibSepReference-27f9d9ef09cb3e20c393642accbfc5d1
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_r_27_
ref	0	r	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_r_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_s_27_
ref	0	s	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_s_27_
ref	0	*	#coq-LibSepReference-8687bd0de562fa8820387e422eed2db3
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_j_27_
ref	0	j	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_j_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_r_27_
ref	0	r	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_r_27_
ref	0	:=	#coq-LibSepReference-e0633f114fcb17e965cb872e30ce07a5
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	;	#coq-LibSepReference-56accb00428c2a6753c1055752721c75
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_r_27_
ref	0	r	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_r_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_j_27_
ref	0	j	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_j_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	end	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_end_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
def	0	factoimp	coq-Basic-factoimp
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fun	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	⇒	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_r_27_
ref	0	r	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_r_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	ref	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_ref_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	factoimp_aux	#coq-Basic-factoimp_aux
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_r_27_
ref	0	r	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_r_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	;	#coq-LibSepReference-56accb00428c2a6753c1055752721c75
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	m	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	!	#coq-LibSepReference-27f9d9ef09cb3e20c393642accbfc5d1
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_r_27_
ref	0	r	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_r_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	free	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_free_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_r_27_
ref	0	r	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_r_27_
ref	0	;	#coq-LibSepReference-56accb00428c2a6753c1055752721c75
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	m	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 52)`. -/
def b52 : String := r#"
def	0	triple_factoimp_aux	coq-Basic-triple_factoimp_aux
def	0	r	coq-Basic-r_3a_102
ref	0	loc	#coq-LibSepReference-loc
def	0	i	coq-Basic-i_3a_103
def	0	n	coq-Basic-n_3a_104
ref	0	i	#coq-Basic-i_3a_103
ref	0	n	#coq-Basic-n_3a_104
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	factoimp_aux	#coq-Basic-factoimp_aux
ref	0	r	#coq-Basic-r_3a_102
ref	0	i	#coq-Basic-i_3a_103
ref	0	n	#coq-Basic-n_3a_104
ref	0	r	#coq-Basic-r_3a_102
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	facto	@Basic
ref	0	i	#coq-Basic-i_3a_103
ref	0	r	#coq-Basic-r_3a_102
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	facto	@Basic
ref	0	n	#coq-Basic-n_3a_104
"#

/-- Links of the Coq block `(links := 53)`. -/
def b53 : String := r#"
def	0	triple_factoimp	coq-Basic-triple_factoimp
def	0	n	coq-Basic-n_3a_105
ref	0	n	#coq-Basic-n_3a_105
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	factoimp	#coq-Basic-factoimp
ref	0	n	#coq-Basic-n_3a_105
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
def	0	r	coq-Basic-r_3a_106
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Basic-r_3a_106
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	facto	@Basic
ref	0	n	#coq-Basic-n_3a_105
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
"#

/-- Links of the Coq block `(links := 54)`. -/
def b54 : String := r#"
def	0	triple_factoimp_aux_zero	coq-Basic-triple_factoimp_aux_zero
def	0	r	coq-Basic-r_3a_107
ref	0	loc	#coq-LibSepReference-loc
def	0	i	coq-Basic-i_3a_108
def	0	n	coq-Basic-n_3a_109
ref	0	i	#coq-Basic-i_3a_108
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-Basic-n_3a_109
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	factoimp_aux	#coq-Basic-factoimp_aux
ref	0	r	#coq-Basic-r_3a_107
ref	0	i	#coq-Basic-i_3a_108
ref	0	n	#coq-Basic-n_3a_109
ref	0	r	#coq-Basic-r_3a_107
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	facto	@Basic
ref	0	i	#coq-Basic-i_3a_108
ref	0	r	#coq-Basic-r_3a_107
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	facto	@Basic
ref	0	n	#coq-Basic-n_3a_109
"#

/-- Links of the Coq block `(links := 55)`. -/
def b55 : String := r#"
ref	0	facto_init	@Basic
ref	0	facto_init	@Basic
def	0	triple_factoimp_zero	coq-Basic-triple_factoimp_zero
def	0	n	coq-Basic-n_3a_110
ref	0	n	#coq-Basic-n_3a_110
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	factoimp	#coq-Basic-factoimp
ref	0	n	#coq-Basic-n_3a_110
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
def	0	r	coq-Basic-r_3a_111
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Basic-r_3a_111
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	facto	@Basic
ref	0	n	#coq-Basic-n_3a_110
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
"#

/-- Links of the Coq block `(links := 56)`. -/
def b56 : String := r#"
ref	0	triple_factoimp_aux_zero	#coq-Basic-triple_factoimp_aux_zero
ref	0	facto_init	@Basic
"#

/-- Links of the Coq block `(links := 57)`. -/
def b57 : String := r#"
def	0	triple_factoimp_aux'	coq-Basic-triple_factoimp_aux_27_
def	0	r	coq-Basic-r_3a_112
ref	0	loc	#coq-LibSepReference-loc
def	0	i	coq-Basic-i_3a_113
def	0	n	coq-Basic-n_3a_114
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	i	#coq-Basic-i_3a_113
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	n	#coq-Basic-n_3a_114
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	i	#coq-Basic-i_3a_113
ref	0	n	#coq-Basic-n_3a_114
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	factoimp_aux	#coq-Basic-factoimp_aux
ref	0	r	#coq-Basic-r_3a_112
ref	0	i	#coq-Basic-i_3a_113
ref	0	n	#coq-Basic-n_3a_114
ref	0	r	#coq-Basic-r_3a_112
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	facto	@Basic
ref	0	i	#coq-Basic-i_3a_113
ref	0	r	#coq-Basic-r_3a_112
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	facto	@Basic
ref	0	n	#coq-Basic-n_3a_114
"#

/-- Links of the Coq block `(links := 58)`. -/
def b58 : String := r#"
def	0	triple_factoimp'	coq-Basic-triple_factoimp_27_
def	0	n	coq-Basic-n_3a_115
ref	0	n	#coq-Basic-n_3a_115
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	factoimp	#coq-Basic-factoimp
ref	0	n	#coq-Basic-n_3a_115
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
def	0	r	coq-Basic-r_3a_116
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Basic-r_3a_116
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	facto	@Basic
ref	0	n	#coq-Basic-n_3a_115
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
"#

end SLF.Basic.CoqLinks

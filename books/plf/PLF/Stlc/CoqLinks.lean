/-!
The identifier links of the Coq blocks of `PLF.Stlc`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace PLF.Stlc.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	Calculus	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	of	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Constructions	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	type	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	operators	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	+--------+	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	/|	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	/|	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	/	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	|	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	/	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	|	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	polymorphism	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	+--------+	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	|	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	|	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	|	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	|	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	|	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	|	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	+-----|--+	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	|	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	/	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	|	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	/	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	|/	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	|/	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	+--------+	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	dependent	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	types	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	STLC	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
ref	0	Set	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Warnings	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Stdlib	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Require	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Import	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Strings.String	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#
ref	0	PLF	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Require	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Import	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	PLF	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Require	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Import	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Smallstep	@Smallstep
ref	0	Set	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Default	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Goal	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Selector	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
ref	0	t	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	::=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	(	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	variable	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	)	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	|	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	\	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	T	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	t	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	(	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	abstraction	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	)	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	|	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	t₁	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	t₂	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	(	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	application	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	)	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	|	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	true	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	(	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	constant	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	true	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	)	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	|	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	false	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	(	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	constant	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	false	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	)	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	|	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	if	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	t₁	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	then	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	t₂	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	else	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	t₃	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	(	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	conditional	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	)	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
ref	0	T	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	::=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Bool	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	|	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	T	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	→	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	T	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	STLC	coq-Stlc-STLC
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	ty	coq-Stlc-STLC_2e_ty
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Type	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	|	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
def	0	Ty_Bool	coq-Stlc-STLC_2e_Ty_Bool
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	ty	@Stlc
ref	0	|	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
def	0	Ty_Arrow	coq-Stlc-STLC_2e_Ty_Arrow
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	ty	@Stlc
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	ty	@Stlc
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	ty	@Stlc
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	tm	coq-Stlc-STLC_2e_tm
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Type	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	|	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
def	0	tm_var	coq-Stlc-STLC_2e_tm_var
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tm	@Stlc
ref	0	|	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
def	0	tm_app	coq-Stlc-STLC_2e_tm_app
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	tm	@Stlc
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tm	@Stlc
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tm	@Stlc
ref	0	|	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
def	0	tm_abs	coq-Stlc-STLC_2e_tm_abs
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	ty	#coq-Stlc-STLC_2e_ty
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tm	@Stlc
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tm	@Stlc
ref	0	|	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
def	0	tm_true	coq-Stlc-STLC_2e_tm_true
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	tm	@Stlc
ref	0	|	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
def	0	tm_false	coq-Stlc-STLC_2e_tm_false
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	tm	@Stlc
ref	0	|	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
def	0	tm_if	coq-Stlc-STLC_2e_tm_if
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	tm	@Stlc
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tm	@Stlc
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tm	@Stlc
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tm	@Stlc
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
ref	0	stlc_scope	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Scope	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	stlc_scope	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	with	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	stlc	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Scope	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	stlc_scope	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Declare	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Custom	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Entry	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	stlc_ty	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Declare	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Custom	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Entry	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	stlc_tm	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
def	0	"	coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	(	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	in	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	custom	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	stlc_ty	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	at	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	level	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	0,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	global	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	)	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	stlc_scope	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
def	0	"	coq-Stlc-5ba1ab31c9d4fbb7893c06f3dc58f532
ref	0	<{{ x }}>	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	(	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	custom	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	stlc_ty	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	)	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
def	0	"	coq-Stlc-ec59d5dd1a6bf07a72443d07df78d3fd
ref	0	( t )	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	t	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	(	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	in	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	custom	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	stlc_ty	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	at	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	level	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	0,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	t	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	custom	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	stlc_ty	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	)	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	stlc_scope	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
def	0	"	coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x__27_-_3e__27__x
ref	0	S -> T	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	(	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Ty_Arrow	#coq-Stlc-STLC_2e_Ty_Arrow
ref	0	S	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	T	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	)	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	(	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	in	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	custom	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	stlc_ty	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	at	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	level	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	99,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	right	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	associativity	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	)	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	stlc_scope	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
def	0	"	coq-Stlc-f77a11fc42b7b2eba5c238f331a62b83
ref	0	$( t )	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	t	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	(	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	in	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	custom	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	stlc_ty	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	at	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	level	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	0,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	t	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	constr	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	)	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	stlc_scope	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
def	0	"	coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a__27_Bool_27_
ref	0	'Bool'	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Ty_Bool	#coq-Stlc-STLC_2e_Ty_Bool
ref	0	(	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	in	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	custom	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	stlc_ty	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	at	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	level	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	0)	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	stlc_scope	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
def	0	"	coq-Stlc-STLC_2e__3a_stlc_tm_3a__3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	'if' x 'then' y 'else' z	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	(	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	tm_if	#coq-Stlc-STLC_2e_tm_if
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	y	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	z	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	)	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	(	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	in	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	custom	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	stlc_tm	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	at	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	level	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	200,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	custom	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	stlc_tm	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	y	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	custom	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	stlc_tm	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	z	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	custom	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	stlc_tm	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	at	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	level	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	200,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	left	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	associativity	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	)	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
def	0	"	coq-Stlc-STLC_2e__3a__3a__3a__27_true_27_
ref	0	'true'	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	(	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	at	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	level	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	1)	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
def	0	"	coq-Stlc-STLC_2e__3a_stlc_tm_3a__3a__27_true_27_
ref	0	'true'	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	tm_true	#coq-Stlc-STLC_2e_tm_true
ref	0	(	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	in	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	custom	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	stlc_tm	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	at	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	level	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	0)	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
def	0	"	coq-Stlc-STLC_2e__3a__3a__3a__27_false_27_
ref	0	'false'	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
ref	0	(	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	at	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	level	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	1)	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
def	0	"	coq-Stlc-STLC_2e__3a_stlc_tm_3a__3a__27_false_27_
ref	0	'false'	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	tm_false	#coq-Stlc-STLC_2e_tm_false
ref	0	(	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	in	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	custom	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	stlc_tm	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	at	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	level	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	0)	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
ref	0	<{{	#coq-Stlc-5ba1ab31c9d4fbb7893c06f3dc58f532
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a__27_Bool_27_
ref	0	}}>	#coq-Stlc-5ba1ab31c9d4fbb7893c06f3dc58f532
ref	0	<{{	#coq-Stlc-5ba1ab31c9d4fbb7893c06f3dc58f532
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a__27_Bool_27_
ref	0	→	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x__27_-_3e__27__x
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a__27_Bool_27_
ref	0	}}>	#coq-Stlc-5ba1ab31c9d4fbb7893c06f3dc58f532
ref	0	<{{	#coq-Stlc-5ba1ab31c9d4fbb7893c06f3dc58f532
ref	0	(	#coq-Stlc-ec59d5dd1a6bf07a72443d07df78d3fd
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a__27_Bool_27_
ref	0	→	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x__27_-_3e__27__x
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a__27_Bool_27_
ref	0	)	#coq-Stlc-ec59d5dd1a6bf07a72443d07df78d3fd
ref	0	→	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x__27_-_3e__27__x
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a__27_Bool_27_
ref	0	}}>	#coq-Stlc-5ba1ab31c9d4fbb7893c06f3dc58f532
def	0	"	coq-Stlc-d7acc447d808598dd684b0683d613771
ref	0	$( x )	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	(	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	in	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	custom	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	stlc_tm	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	at	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	level	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	0,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	constr	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	only	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	parsing	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	)	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	stlc_scope	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
def	0	"	coq-Stlc-STLC_2e__3a_stlc_tm_3a_stlc_scope_3a_x
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	(	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	in	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	custom	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	stlc_tm	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	at	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	level	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	0,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	constr	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	at	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	level	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	0)	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	stlc_scope	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
def	0	"	coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	<{ e }>	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	e	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	(	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	e	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	custom	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	stlc_tm	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	at	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	level	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	200)	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	stlc_scope	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
def	0	"	coq-Stlc-ee761bd2b91585ccfcc0efd42588b256
ref	0	( x )	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	(	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	in	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	custom	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	stlc_tm	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	at	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	level	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	0,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	custom	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	stlc_tm	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	)	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	stlc_scope	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
def	0	"	coq-Stlc-STLC_2e__3a_stlc_tm_3a_stlc_scope_3a_x_x
ref	0	x y	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	(	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	tm_app	#coq-Stlc-STLC_2e_tm_app
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	y	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	)	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	(	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	in	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	custom	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	stlc_tm	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	at	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	level	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	10,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	left	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	associativity	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	)	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	stlc_scope	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
def	0	"	coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	\ x : t , y	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	(	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	tm_abs	#coq-Stlc-STLC_2e_tm_abs
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	t	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	y	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	)	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	(	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	in	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	custom	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	stlc_tm	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	at	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	level	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	200,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	global	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	t	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	custom	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	stlc_ty	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	y	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	custom	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	stlc_tm	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	at	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	level	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	200,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	left	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	associativity	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	)	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	tm_var	#coq-Stlc-STLC_2e_tm_var
ref	0	:	#coq-Stlc-STLC_2e_tm_var
ref	0	string	#coq-Stlc-STLC_2e_tm_var
ref	0	>->	#coq-Stlc-STLC_2e_tm_var
ref	0	tm	#coq-Stlc-STLC_2e_tm_var
ref	0	tm_var	#coq-Stlc-STLC_2e_tm_var
ref	0	_	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	%	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	_string	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	idB	coq-Stlc-STLC_2e_idB
ref	0	:=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	<{	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	\	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a__27_Bool_27_
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	@Stlc
ref	0	}>	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
def	0	idBB	coq-Stlc-STLC_2e_idBB
ref	0	:=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	<{	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	\	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a__27_Bool_27_
ref	0	→	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x__27_-_3e__27__x
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a__27_Bool_27_
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	@Stlc
ref	0	}>	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
def	0	idBBBB	coq-Stlc-STLC_2e_idBBBB
ref	0	:=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	<{	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	\	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	(	#coq-Stlc-ec59d5dd1a6bf07a72443d07df78d3fd
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a__27_Bool_27_
ref	0	→	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x__27_-_3e__27__x
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a__27_Bool_27_
ref	0	)	#coq-Stlc-ec59d5dd1a6bf07a72443d07df78d3fd
ref	0	→	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x__27_-_3e__27__x
ref	0	(	#coq-Stlc-ec59d5dd1a6bf07a72443d07df78d3fd
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a__27_Bool_27_
ref	0	→	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x__27_-_3e__27__x
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a__27_Bool_27_
ref	0	)	#coq-Stlc-ec59d5dd1a6bf07a72443d07df78d3fd
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	@Stlc
ref	0	}>	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
def	0	k	coq-Stlc-STLC_2e_k
ref	0	:=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	<{	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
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
ref	0	x	@Stlc
ref	0	}>	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
def	0	notB	coq-Stlc-STLC_2e_notB
ref	0	:=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	<{	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	\	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a__27_Bool_27_
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	if	#coq-Stlc-STLC_2e__3a_stlc_tm_3a__3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	x	@Stlc
ref	0	then	#coq-Stlc-STLC_2e__3a_stlc_tm_3a__3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	false	#coq-Stlc-STLC_2e__3a_stlc_tm_3a__3a__27_false_27_
ref	0	else	#coq-Stlc-STLC_2e__3a_stlc_tm_3a__3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	true	#coq-Stlc-STLC_2e__3a_stlc_tm_3a__3a__27_true_27_
ref	0	}>	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
ref	0	Compute	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	(	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	fun	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	bool	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	⇒	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	3	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	+	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	4)	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
ref	0	fun	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	bool	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	⇒	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	7	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	value	coq-Stlc-STLC_2e_value
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	tm	#coq-Stlc-STLC_2e_tm
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Prop	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	|	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
def	0	v_abs	coq-Stlc-STLC_2e_v_abs
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	∀	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
def	0	x	coq-Stlc-x_3a_7
def	0	T₂	coq-Stlc-T2_3a_8
def	0	t₁	coq-Stlc-t1_3a_9
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	value	@Stlc
ref	0	<{	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	\	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	T₂	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	t₁	#coq-Stlc-t1_3a_9
ref	0	}>	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	|	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
def	0	v_true	coq-Stlc-STLC_2e_v_true
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	value	@Stlc
ref	0	<{	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	true	#coq-Stlc-STLC_2e__3a_stlc_tm_3a__3a__27_true_27_
ref	0	}>	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	|	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
def	0	v_false	coq-Stlc-STLC_2e_v_false
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	value	@Stlc
ref	0	<{	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	false	#coq-Stlc-STLC_2e__3a_stlc_tm_3a__3a__27_false_27_
ref	0	}>	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	value	@Stlc
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	core	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
ref	0	(\	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Bool	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	if	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	then	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	true	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	else	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	)	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	false	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
ref	0	if	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	false	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	then	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	true	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	else	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	false	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
ref	0	[	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	s	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	]	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	s	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	[	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	s	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	]	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	y	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	y	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	if	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	≠	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	y	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	[	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	s	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	](\	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	T	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	t	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	)	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	\	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	T	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	t	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	[	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	s	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	](\	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	y	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	T	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	t	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	)	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	\	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	y	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	T	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	[	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	s	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	]	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	t	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	if	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	≠	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	y	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	[	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	s	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	](	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	t₁	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	t₂	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	)	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	([	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	s	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	]	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	t₁	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	)	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	([	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	s	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	]	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	t₂	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	)	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	[	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	s	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	]	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	true	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	true	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	[	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	s	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	]	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	false	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	false	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	[	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	s	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	](	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	if	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	t₁	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	then	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	t₂	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	else	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	t₃	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	)	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	if	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	[	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	s	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	]	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	t₁	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	then	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	[	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	s	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	]	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	t₂	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	else	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	[	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	s	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	]	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	t₃	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
ref	0	"'[' x ':=' s ']' t	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	(	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	in	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	custom	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	stlc_tm	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	at	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	level	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	5,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	global	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	s	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	custom	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	stlc_tm	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	t	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	custom	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	stlc_tm	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	at	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	next	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	level	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	right	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	associativity	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	)	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
def	0	subst	coq-Stlc-STLC_2e_subst
ref	0	(	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
def	0	x	coq-Stlc-x_3a_10
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	)	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	(	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
def	0	s	coq-Stlc-s_3a_11
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	tm	#coq-Stlc-STLC_2e_tm
ref	0	)	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	(	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
def	0	t	coq-Stlc-t_3a_12
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	tm	#coq-Stlc-STLC_2e_tm
ref	0	)	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	tm	#coq-Stlc-STLC_2e_tm
ref	0	:=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	match	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	t	#coq-Stlc-t_3a_12
ref	0	with	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	|	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	tm_var	#coq-Stlc-STLC_2e_tm_var
ref	0	y	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	⇒	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	if	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	String.eqb	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#eqb
ref	0	x	#coq-Stlc-x_3a_10
ref	0	y	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	then	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	s	#coq-Stlc-s_3a_11
ref	0	else	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	t	#coq-Stlc-t_3a_12
ref	0	|	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	<{	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	\	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	y	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	T	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	t₁	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	}>	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	⇒	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	if	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	String.eqb	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#eqb
ref	0	x	#coq-Stlc-x_3a_10
ref	0	y	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	then	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	t	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	else	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	<{	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	\	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	y	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	T	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	[	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	x	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	:=	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	s	#coq-Stlc-s_3a_11
ref	0	]	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	t₁	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	}>	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	|	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	<{	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	t₁	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	t₂	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	}>	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	⇒	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	<{	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	[	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	x	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	:=	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	s	#coq-Stlc-s_3a_11
ref	0	]	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	t₁	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	[	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	x	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	:=	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	s	#coq-Stlc-s_3a_11
ref	0	]	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	t₂	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	}>	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	|	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	<{	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	true	#coq-Stlc-STLC_2e__3a_stlc_tm_3a__3a__27_true_27_
ref	0	}>	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	⇒	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	<{	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	true	#coq-Stlc-STLC_2e__3a_stlc_tm_3a__3a__27_true_27_
ref	0	}>	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	|	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	<{	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	false	#coq-Stlc-STLC_2e__3a_stlc_tm_3a__3a__27_false_27_
ref	0	}>	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	⇒	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	<{	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	false	#coq-Stlc-STLC_2e__3a_stlc_tm_3a__3a__27_false_27_
ref	0	}>	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	|	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	<{	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	if	#coq-Stlc-STLC_2e__3a_stlc_tm_3a__3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	t₁	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	then	#coq-Stlc-STLC_2e__3a_stlc_tm_3a__3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	t₂	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	else	#coq-Stlc-STLC_2e__3a_stlc_tm_3a__3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	t₃	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	}>	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	⇒	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	<{	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	if	#coq-Stlc-STLC_2e__3a_stlc_tm_3a__3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	[	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	x	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	:=	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	s	#coq-Stlc-s_3a_11
ref	0	]	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	t₁	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	then	#coq-Stlc-STLC_2e__3a_stlc_tm_3a__3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	[	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	x	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	:=	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	s	#coq-Stlc-s_3a_11
ref	0	]	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	t₂	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	else	#coq-Stlc-STLC_2e__3a_stlc_tm_3a__3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	[	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	x	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	:=	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	s	#coq-Stlc-s_3a_11
ref	0	]	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	t₃	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	}>	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	end	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
def	0	"	coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	'[' x ':=' s ']' t	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	:=	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	(	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	subst	@Stlc
ref	0	x	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	s	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	t	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	)	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	(	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	in	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	custom	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	stlc_tm	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	)	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
ref	0	s	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	=	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	\	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	x	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	:	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	Bool	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	,	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	r	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
ref	0	t	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	=	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	\	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	r	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	:	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	Bool	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	,	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	z	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
ref	0	\	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	r	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	:	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	Bool	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	,	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	\	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	x	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	:	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	Bool	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	,	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	r	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
ref	0	t'	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	=	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	\	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	w	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	:	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	Bool	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	,	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	z	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
"#

/-- Links of the Coq block `(links := 22)`. -/
def b22 : String := r#"
ref	0	\	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	w	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	:	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	Bool	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	,	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	\	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	x	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	:	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	Bool	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	,	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	r	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
"#

/-- Links of the Coq block `(links := 23)`. -/
def b23 : String := r#"
ref	0	[	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	z	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	:=	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	s	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	]	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	t	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	=	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	\	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	r	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	:	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	Bool	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	,	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	\	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	x	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	:	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	Bool	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	,	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	r	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
"#

/-- Links of the Coq block `(links := 24)`. -/
def b24 : String := r#"
def	0	substi	coq-Stlc-STLC_2e_substi
ref	0	(	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
def	0	s	coq-Stlc-s_3a_15
ref	0	:	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	tm	#coq-Stlc-STLC_2e_tm
ref	0	)	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	(	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
def	0	x	coq-Stlc-x_3a_16
ref	0	:	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	)	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	:	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	tm	#coq-Stlc-STLC_2e_tm
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tm	#coq-Stlc-STLC_2e_tm
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Prop	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	:=	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	|	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
def	0	s_var1	coq-Stlc-STLC_2e_s_var1
ref	0	:	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	substi	@Stlc
ref	0	s	#coq-Stlc-s_3a_15
ref	0	x	#coq-Stlc-x_3a_16
ref	0	(	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	tm_var	#coq-Stlc-STLC_2e_tm_var
ref	0	x	#coq-Stlc-x_3a_16
ref	0	)	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	s	#coq-Stlc-s_3a_15
ref	0	substi	@Stlc
ref	0	:	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	core	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
def	0	substi_correct	coq-Stlc-STLC_2e_substi_correct
ref	0	:	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	∀	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
def	0	s	coq-Stlc-s_3a_19
def	0	x	coq-Stlc-x_3a_20
def	0	t	coq-Stlc-t_3a_21
def	0	t'	coq-Stlc-t_27__3a_22
ref	0	,	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	<{	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	[	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	x	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	:=	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	s	#coq-Stlc-s_3a_19
ref	0	]	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	t	#coq-Stlc-t_3a_21
ref	0	}>	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	t'	#coq-Stlc-t_27__3a_22
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	substi	#coq-Stlc-STLC_2e_substi
ref	0	s	#coq-Stlc-s_3a_19
ref	0	x	#coq-Stlc-x_3a_20
ref	0	t	#coq-Stlc-t_3a_21
ref	0	t'	#coq-Stlc-t_27__3a_22
ref	0	Proof	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Admitted	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
"#

/-- Links of the Coq block `(links := 25)`. -/
def b25 : String := r#"
ref	0	(\	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	T	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	t₁₂	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	)	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	v₂	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	-->	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	[	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	v₂	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	]	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	t₁₂	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
"#

/-- Links of the Coq block `(links := 26)`. -/
def b26 : String := r#"
ref	0	"t '-->' t'	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	(	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	at	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	level	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	40)	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
def	0	step	coq-Stlc-STLC_2e_step
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	tm	#coq-Stlc-STLC_2e_tm
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tm	#coq-Stlc-STLC_2e_tm
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Prop	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	|	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
def	0	ST_AppAbs	coq-Stlc-STLC_2e_ST_AppAbs
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	∀	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
def	0	x	coq-Stlc-x_3a_25
def	0	T	coq-Stlc-T_3a_26
def	0	t	coq-Stlc-t_3a_27
def	0	v	coq-Stlc-v_3a_28
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	value	#coq-Stlc-STLC_2e_value
ref	0	v	#coq-Stlc-v_3a_28
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	<{	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	(	#coq-Stlc-ee761bd2b91585ccfcc0efd42588b256
ref	0	\	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	T	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	t	#coq-Stlc-t_3a_27
ref	0	)	#coq-Stlc-ee761bd2b91585ccfcc0efd42588b256
ref	0	v	#coq-Stlc-v_3a_28
ref	0	}>	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	-->	#coq-Stlc-STLC_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	<{	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	[	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	x	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	:=	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	v	#coq-Stlc-v_3a_28
ref	0	]	#coq-Stlc-7b9f6b3b6e7ff7e373aadd69b350b60b
ref	0	t	#coq-Stlc-t_3a_27
ref	0	}>	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	|	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	ST_App1	coq-Stlc-STLC_2e_ST_App1
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	t₁	coq-Stlc-t1_3a_29
def	0	t₁'	coq-Stlc-t1_27__3a_30
def	0	t₂	coq-Stlc-t2_3a_31
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	t₁	#coq-Stlc-t1_3a_29
ref	0	-->	#coq-Stlc-STLC_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	t₁'	#coq-Stlc-t1_27__3a_30
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	<{	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	t₁	#coq-Stlc-t1_3a_29
ref	0	t₂	#coq-Stlc-t2_3a_31
ref	0	}>	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	-->	#coq-Stlc-STLC_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	<{	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	t₁'	#coq-Stlc-t1_27__3a_30
ref	0	t₂	#coq-Stlc-t2_3a_31
ref	0	}>	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	|	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	ST_App2	coq-Stlc-STLC_2e_ST_App2
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	v₁	coq-Stlc-v1_3a_32
def	0	t₂	coq-Stlc-t2_3a_33
def	0	t₂'	coq-Stlc-t2_27__3a_34
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	value	#coq-Stlc-STLC_2e_value
ref	0	v₁	#coq-Stlc-v1_3a_32
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	t₂	#coq-Stlc-t2_3a_33
ref	0	-->	#coq-Stlc-STLC_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	t₂'	#coq-Stlc-t2_27__3a_34
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	<{	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	v₁	#coq-Stlc-v1_3a_32
ref	0	t₂	#coq-Stlc-t2_3a_33
ref	0	}>	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	-->	#coq-Stlc-STLC_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	<{	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	v₁	#coq-Stlc-v1_3a_32
ref	0	t₂'	#coq-Stlc-t2_27__3a_34
ref	0	}>	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	|	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	ST_IfTrue	coq-Stlc-STLC_2e_ST_IfTrue
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	t₁	coq-Stlc-t1_3a_35
def	0	t₂	coq-Stlc-t2_3a_36
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	<{	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	if	#coq-Stlc-STLC_2e__3a_stlc_tm_3a__3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	true	#coq-Stlc-STLC_2e__3a_stlc_tm_3a__3a__27_true_27_
ref	0	then	#coq-Stlc-STLC_2e__3a_stlc_tm_3a__3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	t₁	#coq-Stlc-t1_3a_35
ref	0	else	#coq-Stlc-STLC_2e__3a_stlc_tm_3a__3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	t₂	#coq-Stlc-t2_3a_36
ref	0	}>	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	-->	#coq-Stlc-STLC_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	t₁	#coq-Stlc-t1_3a_35
ref	0	|	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	ST_IfFalse	coq-Stlc-STLC_2e_ST_IfFalse
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	t₁	coq-Stlc-t1_3a_37
def	0	t₂	coq-Stlc-t2_3a_38
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	<{	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	if	#coq-Stlc-STLC_2e__3a_stlc_tm_3a__3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	false	#coq-Stlc-STLC_2e__3a_stlc_tm_3a__3a__27_false_27_
ref	0	then	#coq-Stlc-STLC_2e__3a_stlc_tm_3a__3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	t₁	#coq-Stlc-t1_3a_37
ref	0	else	#coq-Stlc-STLC_2e__3a_stlc_tm_3a__3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	t₂	#coq-Stlc-t2_3a_38
ref	0	}>	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	-->	#coq-Stlc-STLC_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	t₂	#coq-Stlc-t2_3a_38
ref	0	|	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	ST_If	coq-Stlc-STLC_2e_ST_If
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	t₁	coq-Stlc-t1_3a_39
def	0	t₁'	coq-Stlc-t1_27__3a_40
def	0	t₂	coq-Stlc-t2_3a_41
def	0	t₃	coq-Stlc-t3_3a_42
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	t₁	#coq-Stlc-t1_3a_39
ref	0	-->	#coq-Stlc-STLC_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	t₁'	#coq-Stlc-t1_27__3a_40
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	<{	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	if	#coq-Stlc-STLC_2e__3a_stlc_tm_3a__3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	t₁	#coq-Stlc-t1_3a_39
ref	0	then	#coq-Stlc-STLC_2e__3a_stlc_tm_3a__3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	t₂	#coq-Stlc-t2_3a_41
ref	0	else	#coq-Stlc-STLC_2e__3a_stlc_tm_3a__3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	t₃	#coq-Stlc-t3_3a_42
ref	0	}>	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	-->	#coq-Stlc-STLC_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	<{	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	if	#coq-Stlc-STLC_2e__3a_stlc_tm_3a__3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	t₁'	#coq-Stlc-t1_27__3a_40
ref	0	then	#coq-Stlc-STLC_2e__3a_stlc_tm_3a__3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	t₂	#coq-Stlc-t2_3a_41
ref	0	else	#coq-Stlc-STLC_2e__3a_stlc_tm_3a__3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	t₃	#coq-Stlc-t3_3a_42
ref	0	}>	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
def	0	"	coq-Stlc-STLC_2e__3a__3a__3a_x__27_--_3e__27__x
ref	0	t '-->' t'	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	:=	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	step	@Stlc
ref	0	t	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	t'	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	step	@Stlc
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	core	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	multistep	coq-Stlc-STLC_2e_multistep
ref	0	:=	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	multi	#coq-Smallstep-multi
ref	0	step	#coq-Stlc-STLC_2e_step
ref	0	)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	"	coq-Stlc-bec5a241f75789ab79d4eacc9e2c0fec
ref	0	t₁ '-->*' t₂	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	:=	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	multistep	#coq-Stlc-STLC_2e_multistep
ref	0	t₁	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	t₂	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	at	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	level	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	40)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 27)`. -/
def b27 : String := r#"
ref	0	(\	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	x	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	→	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	x	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(\	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	x	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	x	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-->*	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	\	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	x	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	x	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 28)`. -/
def b28 : String := r#"
ref	0	idBB	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	idB	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-->*	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	idB	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 29)`. -/
def b29 : String := r#"
def	0	step_example1	coq-Stlc-STLC_2e_step_example1
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	<{	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	idBB	#coq-Stlc-STLC_2e_idBB
ref	0	idB	#coq-Stlc-STLC_2e_idB
ref	0	}>	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	-->*	#coq-Stlc-bec5a241f75789ab79d4eacc9e2c0fec
ref	0	idB	#coq-Stlc-STLC_2e_idB
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	eapply	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	-	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	apply	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	ST_AppAbs	#coq-Stlc-STLC_2e_ST_AppAbs
ref	0	apply	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	v_abs	#coq-Stlc-STLC_2e_v_abs
ref	0	-	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	simpl	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	apply	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	multi_refl	#coq-Smallstep-multi_refl
ref	0	Qed	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 30)`. -/
def b30 : String := r#"
ref	0	(\	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	x	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	→	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	x	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	((\	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	x	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	→	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	x	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(\	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	x	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	x	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	))	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-->*	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	\	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	x	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	x	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 31)`. -/
def b31 : String := r#"
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	idBB	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	idBB	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	idB	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	))	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-->*	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	idB	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 32)`. -/
def b32 : String := r#"
def	0	step_example2	coq-Stlc-STLC_2e_step_example2
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	<{	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	idBB	#coq-Stlc-STLC_2e_idBB
ref	0	(	#coq-Stlc-ee761bd2b91585ccfcc0efd42588b256
ref	0	idBB	#coq-Stlc-STLC_2e_idBB
ref	0	idB	#coq-Stlc-STLC_2e_idB
ref	0	)	#coq-Stlc-ee761bd2b91585ccfcc0efd42588b256
ref	0	}>	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	-->*	#coq-Stlc-bec5a241f75789ab79d4eacc9e2c0fec
ref	0	idB	#coq-Stlc-STLC_2e_idB
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	eapply	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	-	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	apply	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	ST_App2	#coq-Stlc-STLC_2e_ST_App2
ref	0	+	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	auto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	+	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	apply	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	ST_AppAbs	#coq-Stlc-STLC_2e_ST_AppAbs
ref	0	auto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	eapply	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	+	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	apply	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	ST_AppAbs	#coq-Stlc-STLC_2e_ST_AppAbs
ref	0	simpl	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	auto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	+	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	simpl	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	apply	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	multi_refl	#coq-Smallstep-multi_refl
ref	0	Qed	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 33)`. -/
def b33 : String := r#"
ref	0	(\	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	x	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	→	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	x	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(\	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	x	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	if	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	x	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	then	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	false	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	else	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	true	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	true	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-->*	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	false	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 34)`. -/
def b34 : String := r#"
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	idBB	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	notB	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	true	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-->*	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	false	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 35)`. -/
def b35 : String := r#"
def	0	step_example3	coq-Stlc-STLC_2e_step_example3
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	<{	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	idBB	#coq-Stlc-STLC_2e_idBB
ref	0	notB	#coq-Stlc-STLC_2e_notB
ref	0	true	#coq-Stlc-STLC_2e__3a_stlc_tm_3a__3a__27_true_27_
ref	0	}>	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	-->*	#coq-Stlc-bec5a241f75789ab79d4eacc9e2c0fec
ref	0	<{	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	false	#coq-Stlc-STLC_2e__3a_stlc_tm_3a__3a__27_false_27_
ref	0	}>	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	eapply	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	-	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	apply	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	ST_App1	#coq-Stlc-STLC_2e_ST_App1
ref	0	apply	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	ST_AppAbs	#coq-Stlc-STLC_2e_ST_AppAbs
ref	0	auto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	simpl	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	eapply	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	+	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	apply	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	ST_AppAbs	#coq-Stlc-STLC_2e_ST_AppAbs
ref	0	auto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	+	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	simpl	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	eapply	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	×	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	apply	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	ST_IfTrue	#coq-Stlc-STLC_2e_ST_IfTrue
ref	0	×	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	apply	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	multi_refl	#coq-Smallstep-multi_refl
ref	0	Qed	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 36)`. -/
def b36 : String := r#"
ref	0	(\	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	x	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	→	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	x	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	((\	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	x	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	if	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	x	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	then	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	false	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	else	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	true	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	true	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-->*	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	false	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 37)`. -/
def b37 : String := r#"
ref	0	idBB	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	notB	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	true	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-->*	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	false	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 38)`. -/
def b38 : String := r#"
def	0	step_example4	coq-Stlc-STLC_2e_step_example4
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	<{	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	idBB	#coq-Stlc-STLC_2e_idBB
ref	0	(	#coq-Stlc-ee761bd2b91585ccfcc0efd42588b256
ref	0	notB	#coq-Stlc-STLC_2e_notB
ref	0	true	#coq-Stlc-STLC_2e__3a_stlc_tm_3a__3a__27_true_27_
ref	0	)	#coq-Stlc-ee761bd2b91585ccfcc0efd42588b256
ref	0	}>	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	-->*	#coq-Stlc-bec5a241f75789ab79d4eacc9e2c0fec
ref	0	<{	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	false	#coq-Stlc-STLC_2e__3a_stlc_tm_3a__3a__27_false_27_
ref	0	}>	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	eapply	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	-	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	apply	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	ST_App2	#coq-Stlc-STLC_2e_ST_App2
ref	0	;	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	auto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	-	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	eapply	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	+	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	apply	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	ST_App2	#coq-Stlc-STLC_2e_ST_App2
ref	0	;	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	auto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	apply	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	ST_IfTrue	#coq-Stlc-STLC_2e_ST_IfTrue
ref	0	+	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	eapply	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	multi_step	#coq-Smallstep-multi_step
ref	0	×	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	apply	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	ST_AppAbs	#coq-Stlc-STLC_2e_ST_AppAbs
ref	0	auto	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	×	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	simpl	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	apply	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	multi_refl	#coq-Smallstep-multi_refl
ref	0	Qed	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 39)`. -/
def b39 : String := r#"
def	0	step_example1'	coq-Stlc-STLC_2e_step_example1_27_
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	<{	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	idBB	#coq-Stlc-STLC_2e_idBB
ref	0	idB	#coq-Stlc-STLC_2e_idB
ref	0	}>	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	-->*	#coq-Stlc-bec5a241f75789ab79d4eacc9e2c0fec
ref	0	idB	#coq-Stlc-STLC_2e_idB
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	normalize	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Qed	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	step_example2'	coq-Stlc-STLC_2e_step_example2_27_
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	<{	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	idBB	#coq-Stlc-STLC_2e_idBB
ref	0	(	#coq-Stlc-ee761bd2b91585ccfcc0efd42588b256
ref	0	idBB	#coq-Stlc-STLC_2e_idBB
ref	0	idB	#coq-Stlc-STLC_2e_idB
ref	0	)	#coq-Stlc-ee761bd2b91585ccfcc0efd42588b256
ref	0	}>	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	-->*	#coq-Stlc-bec5a241f75789ab79d4eacc9e2c0fec
ref	0	idB	#coq-Stlc-STLC_2e_idB
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	normalize	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Qed	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	step_example3'	coq-Stlc-STLC_2e_step_example3_27_
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	<{	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	idBB	#coq-Stlc-STLC_2e_idBB
ref	0	notB	#coq-Stlc-STLC_2e_notB
ref	0	true	#coq-Stlc-STLC_2e__3a_stlc_tm_3a__3a__27_true_27_
ref	0	}>	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	-->*	#coq-Stlc-bec5a241f75789ab79d4eacc9e2c0fec
ref	0	<{	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	false	#coq-Stlc-STLC_2e__3a_stlc_tm_3a__3a__27_false_27_
ref	0	}>	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	normalize	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Qed	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	step_example4'	coq-Stlc-STLC_2e_step_example4_27_
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	<{	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	idBB	#coq-Stlc-STLC_2e_idBB
ref	0	(	#coq-Stlc-ee761bd2b91585ccfcc0efd42588b256
ref	0	notB	#coq-Stlc-STLC_2e_notB
ref	0	true	#coq-Stlc-STLC_2e__3a_stlc_tm_3a__3a__27_true_27_
ref	0	)	#coq-Stlc-ee761bd2b91585ccfcc0efd42588b256
ref	0	}>	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	-->*	#coq-Stlc-bec5a241f75789ab79d4eacc9e2c0fec
ref	0	<{	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	false	#coq-Stlc-STLC_2e__3a_stlc_tm_3a__3a__27_false_27_
ref	0	}>	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	normalize	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Qed	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 40)`. -/
def b40 : String := r#"
def	0	step_example5	coq-Stlc-STLC_2e_step_example5
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	<{	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	idBBBB	#coq-Stlc-STLC_2e_idBBBB
ref	0	idBB	#coq-Stlc-STLC_2e_idBB
ref	0	idB	#coq-Stlc-STLC_2e_idB
ref	0	}>	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	-->*	#coq-Stlc-bec5a241f75789ab79d4eacc9e2c0fec
ref	0	idB	#coq-Stlc-STLC_2e_idB
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Admitted	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	step_example5_with_normalize	coq-Stlc-STLC_2e_step_example5_with_normalize
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	<{	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	idBBBB	#coq-Stlc-STLC_2e_idBBBB
ref	0	idBB	#coq-Stlc-STLC_2e_idBB
ref	0	idB	#coq-Stlc-STLC_2e_idB
ref	0	}>	#coq-Stlc-e8af982a8e3c0fd8817c99230202de74
ref	0	-->*	#coq-Stlc-bec5a241f75789ab79d4eacc9e2c0fec
ref	0	idB	#coq-Stlc-STLC_2e_idB
ref	0	Proof	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Admitted	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
"#

/-- Links of the Coq block `(links := 41)`. -/
def b41 : String := r#"
def	0	context	coq-Stlc-STLC_2e_context
ref	0	:=	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	ty	#coq-Stlc-STLC_2e_ty
"#

/-- Links of the Coq block `(links := 42)`. -/
def b42 : String := r#"
def	0	"	coq-Stlc-20ee4748d1da1478655ea50db9570cf5
ref	0	x '⊢>' v ';' m 	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	:=	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	m	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	x	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	v	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	in	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	custom	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	stlc_tm	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	at	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	level	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	0,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	x	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	constr	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	at	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	level	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	0,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	v	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	custom	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	stlc_ty	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	right	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	associativity	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	stlc_scope	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	"	coq-Stlc-14adee515e9fa2fb2a08656396176e1f
ref	0	x '⊢>' v 	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	:=	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	x	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	v	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	in	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	custom	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	stlc_tm	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	at	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	level	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	0,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	x	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	constr	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	at	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	level	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	0,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	v	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	custom	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	stlc_ty	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	stlc_scope	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	"	coq-Stlc-STLC_2e__3a_stlc_tm_3a_stlc_scope_3a__27_empty_27_
ref	0	'empty'	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	:=	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	in	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	custom	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	stlc_tm	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	stlc_scope	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	"<{ Gamma '|--' t '∈' T }>	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	(	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	at	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	level	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	0,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Gamma	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	custom	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	stlc_tm	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	at	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	level	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	200,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	t	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	custom	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	stlc_tm	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	T	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	custom	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	stlc_ty	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	)	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	has_type	coq-Stlc-STLC_2e_has_type
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	context	#coq-Stlc-STLC_2e_context
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tm	#coq-Stlc-STLC_2e_tm
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	ty	#coq-Stlc-STLC_2e_ty
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Prop	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	:=	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	|	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	T_Var	coq-Stlc-STLC_2e_T_Var
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	Gamma	coq-Stlc-Gamma_3a_45
def	0	x	coq-Stlc-x_3a_46
def	0	T₁	coq-Stlc-T1_3a_47
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	Gamma	#coq-Stlc-Gamma_3a_45
ref	0	x	#coq-Stlc-x_3a_46
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	T₁	#coq-Stlc-T1_3a_47
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	<{	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	Gamma	#coq-Stlc-Gamma_3a_45
ref	0	|--	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	x	#coq-Stlc-x_3a_46
ref	0	\	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	in	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	T₁	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	}>	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	|	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	T_Abs	coq-Stlc-STLC_2e_T_Abs
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	Gamma	coq-Stlc-Gamma_3a_48
def	0	x	coq-Stlc-x_3a_49
def	0	T₁	coq-Stlc-T1_3a_50
def	0	T₂	coq-Stlc-T2_3a_51
def	0	t₁	coq-Stlc-t1_3a_52
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	<{	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	x	#coq-Stlc-x_3a_49
ref	0	T₂	#coq-Stlc-T2_3a_51
ref	0	Gamma	#coq-Stlc-Gamma_3a_48
ref	0	|--	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	t₁	#coq-Stlc-t1_3a_52
ref	0	\	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	in	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	T₁	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	}>	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	<{	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	Gamma	#coq-Stlc-Gamma_3a_48
ref	0	|--	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	\	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	T₂	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	t₁	#coq-Stlc-t1_3a_52
ref	0	\	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	in	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	T₂	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	→	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x__27_-_3e__27__x
ref	0	T₁	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	}>	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	|	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	T_App	coq-Stlc-STLC_2e_T_App
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	T₁	coq-Stlc-T1_3a_53
def	0	T₂	coq-Stlc-T2_3a_54
def	0	Gamma	coq-Stlc-Gamma_3a_55
def	0	t₁	coq-Stlc-t1_3a_56
def	0	t₂	coq-Stlc-t2_3a_57
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	<{	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	Gamma	#coq-Stlc-Gamma_3a_55
ref	0	|--	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	t₁	#coq-Stlc-t1_3a_56
ref	0	\	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	in	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	T₂	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	→	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x__27_-_3e__27__x
ref	0	T₁	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	}>	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	<{	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	Gamma	#coq-Stlc-Gamma_3a_55
ref	0	|--	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	t₂	#coq-Stlc-t2_3a_57
ref	0	\	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	in	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	T₂	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	}>	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	<{	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	Gamma	#coq-Stlc-Gamma_3a_55
ref	0	|--	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	t₁	#coq-Stlc-t1_3a_56
ref	0	t₂	#coq-Stlc-t2_3a_57
ref	0	\	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	in	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	T₁	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	}>	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	|	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	T_True	coq-Stlc-STLC_2e_T_True
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	Gamma	coq-Stlc-Gamma_3a_58
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	<{	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	Gamma	#coq-Stlc-Gamma_3a_58
ref	0	|--	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	true	#coq-Stlc-STLC_2e__3a_stlc_tm_3a__3a__27_true_27_
ref	0	\	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	in	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a__27_Bool_27_
ref	0	}>	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	|	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	T_False	coq-Stlc-STLC_2e_T_False
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	Gamma	coq-Stlc-Gamma_3a_59
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	<{	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	Gamma	#coq-Stlc-Gamma_3a_59
ref	0	|--	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	false	#coq-Stlc-STLC_2e__3a_stlc_tm_3a__3a__27_false_27_
ref	0	\	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	in	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a__27_Bool_27_
ref	0	}>	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	|	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	T_If	coq-Stlc-STLC_2e_T_If
ref	0	:	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	∀	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
def	0	t₁	coq-Stlc-t1_3a_60
def	0	t₂	coq-Stlc-t2_3a_61
def	0	t₃	coq-Stlc-t3_3a_62
def	0	T₁	coq-Stlc-T1_3a_63
def	0	Gamma	coq-Stlc-Gamma_3a_64
ref	0	,	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	<{	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	Gamma	#coq-Stlc-Gamma_3a_64
ref	0	|--	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	t₁	#coq-Stlc-t1_3a_60
ref	0	\	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	in	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a__27_Bool_27_
ref	0	}>	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	<{	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	Gamma	#coq-Stlc-Gamma_3a_64
ref	0	|--	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	t₂	#coq-Stlc-t2_3a_61
ref	0	\	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	in	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	T₁	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	}>	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	<{	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	Gamma	#coq-Stlc-Gamma_3a_64
ref	0	|--	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	t₃	#coq-Stlc-t3_3a_62
ref	0	\	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	in	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	T₁	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	}>	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	<{	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	Gamma	#coq-Stlc-Gamma_3a_64
ref	0	|--	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	if	#coq-Stlc-STLC_2e__3a_stlc_tm_3a__3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	t₁	#coq-Stlc-t1_3a_60
ref	0	then	#coq-Stlc-STLC_2e__3a_stlc_tm_3a__3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	t₂	#coq-Stlc-t2_3a_61
ref	0	else	#coq-Stlc-STLC_2e__3a_stlc_tm_3a__3a__27_if_27__x__27_then_27__x__27_else_27__x
ref	0	t₃	#coq-Stlc-t3_3a_62
ref	0	\	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	in	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	T₁	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	}>	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
def	0	"	coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	<{ Gamma '|--' t '∈' T }>	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:=	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	(	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	has_type	@Stlc
ref	0	Gamma	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	t	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	T	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	)	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	stlc_scope	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	has_type	@Stlc
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	core	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
"#

/-- Links of the Coq block `(links := 43)`. -/
def b43 : String := r#"
def	0	typing_example_1	coq-Stlc-STLC_2e_typing_example_1
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	<{	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	empty	#coq-Stlc-STLC_2e__3a_stlc_tm_3a_stlc_scope_3a__27_empty_27_
ref	0	|--	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	\	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a__27_Bool_27_
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	@Stlc
ref	0	\	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	in	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a__27_Bool_27_
ref	0	→	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x__27_-_3e__27__x
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a__27_Bool_27_
ref	0	}>	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	Proof	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	eauto	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Qed	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
"#

/-- Links of the Coq block `(links := 44)`. -/
def b44 : String := r#"
def	0	typing_example_1'	coq-Stlc-STLC_2e_typing_example_1_27_
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	<{	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	empty	#coq-Stlc-STLC_2e__3a_stlc_tm_3a_stlc_scope_3a__27_empty_27_
ref	0	|--	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	\	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a__27_Bool_27_
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	@Stlc
ref	0	\	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	in	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a__27_Bool_27_
ref	0	→	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x__27_-_3e__27__x
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a__27_Bool_27_
ref	0	}>	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	Proof	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	auto	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Qed	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
"#

/-- Links of the Coq block `(links := 45)`. -/
def b45 : String := r#"
ref	0	empty	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	|--	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	\	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Bool	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	\	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	y	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Bool	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	→	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Bool	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	y	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	(	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	y	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	)	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	\	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	in	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Bool	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	→	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	(	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Bool	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	→	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Bool	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	)	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	→	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Bool	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
"#

/-- Links of the Coq block `(links := 46)`. -/
def b46 : String := r#"
def	0	typing_example_2	coq-Stlc-STLC_2e_typing_example_2
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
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
ref	0	→	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x__27_-_3e__27__x
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a__27_Bool_27_
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	(	#coq-Stlc-ee761bd2b91585ccfcc0efd42588b256
ref	0	y	@Stlc
ref	0	(	#coq-Stlc-ee761bd2b91585ccfcc0efd42588b256
ref	0	y	@Stlc
ref	0	x	@Stlc
ref	0	))	#coq-Stlc-ee761bd2b91585ccfcc0efd42588b256
ref	0	\	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	in	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a__27_Bool_27_
ref	0	→	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x__27_-_3e__27__x
ref	0	(	#coq-Stlc-ec59d5dd1a6bf07a72443d07df78d3fd
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a__27_Bool_27_
ref	0	→	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x__27_-_3e__27__x
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a__27_Bool_27_
ref	0	)	#coq-Stlc-ec59d5dd1a6bf07a72443d07df78d3fd
ref	0	→	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x__27_-_3e__27__x
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a__27_Bool_27_
ref	0	}>	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	Proof	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	eauto	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	20	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Qed	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
"#

/-- Links of the Coq block `(links := 47)`. -/
def b47 : String := r#"
def	0	typing_example_2_full	coq-Stlc-STLC_2e_typing_example_2_full
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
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
ref	0	→	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x__27_-_3e__27__x
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a__27_Bool_27_
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	(	#coq-Stlc-ee761bd2b91585ccfcc0efd42588b256
ref	0	y	@Stlc
ref	0	(	#coq-Stlc-ee761bd2b91585ccfcc0efd42588b256
ref	0	y	@Stlc
ref	0	x	@Stlc
ref	0	))	#coq-Stlc-ee761bd2b91585ccfcc0efd42588b256
ref	0	\	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	in	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a__27_Bool_27_
ref	0	→	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x__27_-_3e__27__x
ref	0	(	#coq-Stlc-ec59d5dd1a6bf07a72443d07df78d3fd
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a__27_Bool_27_
ref	0	→	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x__27_-_3e__27__x
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a__27_Bool_27_
ref	0	)	#coq-Stlc-ec59d5dd1a6bf07a72443d07df78d3fd
ref	0	→	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x__27_-_3e__27__x
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a__27_Bool_27_
ref	0	}>	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	Proof	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Admitted	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
"#

/-- Links of the Coq block `(links := 48)`. -/
def b48 : String := r#"
ref	0	∃	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	T	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	empty	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	|--	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	\	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Bool	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	→	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Bool	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	\	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	y	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Bool	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	→	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Bool	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	\	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	z	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Bool	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	y	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	(	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	z	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	)	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	\	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	in	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	T	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
"#

/-- Links of the Coq block `(links := 49)`. -/
def b49 : String := r#"
def	0	typing_example_3	coq-Stlc-STLC_2e_typing_example_3
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	T	coq-Stlc-T_3a_65
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	<{	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	empty	#coq-Stlc-STLC_2e__3a_stlc_tm_3a_stlc_scope_3a__27_empty_27_
ref	0	|--	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	\	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a__27_Bool_27_
ref	0	→	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x__27_-_3e__27__x
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a__27_Bool_27_
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	\	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	y	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a__27_Bool_27_
ref	0	→	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x__27_-_3e__27__x
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a__27_Bool_27_
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	\	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	z	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Bool	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a__27_Bool_27_
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	(	#coq-Stlc-ee761bd2b91585ccfcc0efd42588b256
ref	0	y	@Stlc
ref	0	(	#coq-Stlc-ee761bd2b91585ccfcc0efd42588b256
ref	0	x	@Stlc
ref	0	z	@Stlc
ref	0	))	#coq-Stlc-ee761bd2b91585ccfcc0efd42588b256
ref	0	\	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	in	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	T	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	}>	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	Proof	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Admitted	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
"#

/-- Links of the Coq block `(links := 50)`. -/
def b50 : String := r#"
ref	0	¬	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	∃	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	T	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	empty	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	|--	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	\	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Bool	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	\	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	y	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Bool	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	y	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	\	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	in	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	T	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
"#

/-- Links of the Coq block `(links := 51)`. -/
def b51 : String := r#"
def	0	typing_nonexample_1	coq-Stlc-STLC_2e_typing_nonexample_1
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	T	coq-Stlc-T_3a_66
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
ref	0	Proof	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	intros	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Hc	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	destruct	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Hc	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	as	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	[	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	T	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Hc	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	]	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	inversion	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Hc	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	;	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	subst	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	;	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	clear	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Hc	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	inversion	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	H₄	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	;	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	subst	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	;	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	clear	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	H₄	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	inversion	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	H₅	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	;	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	subst	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	;	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	clear	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	H₅	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	H₄	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	inversion	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	H₂	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	;	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	subst	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	;	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	clear	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	H₂	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	discriminate	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	H₁	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	Qed	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
"#

/-- Links of the Coq block `(links := 52)`. -/
def b52 : String := r#"
ref	0	¬	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	(	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	∃	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	S	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	T	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	empty	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	|--	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	\	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	S	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	\	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	in	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	T	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	)	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
"#

/-- Links of the Coq block `(links := 53)`. -/
def b53 : String := r#"
def	0	typing_nonexample_3	coq-Stlc-STLC_2e_typing_nonexample_3
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	S	coq-Stlc-S_3a_67
def	0	T	coq-Stlc-T_3a_68
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	<{	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	empty	#coq-Stlc-STLC_2e__3a_stlc_tm_3a_stlc_scope_3a__27_empty_27_
ref	0	|--	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	\	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	:	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	S	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	,	#coq-Stlc-6eb31167d8f50121d9f88bceb766d140
ref	0	x	@Stlc
ref	0	x	@Stlc
ref	0	\	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	in	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	T	#coq-Stlc-STLC_2e__3a_stlc_ty_3a_stlc_scope_3a_x
ref	0	}>	#coq-Stlc-c0b414002a6698dbe399977e4cad4f87
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
"#

/-- Links of the Coq block `(links := 54)`. -/
def b54 : String := r#"
ref	0	STLC	#coq-Stlc-STLC
"#

end PLF.Stlc.CoqLinks

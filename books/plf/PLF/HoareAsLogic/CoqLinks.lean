/-!
The identifier links of the Coq blocks of `PLF.HoareAsLogic`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace PLF.HoareAsLogic.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	Set	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	Warnings	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	PLF	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	Require	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	Import	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	PLF	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	Require	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	Import	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	Hoare	@Hoare
ref	0	ceval	@HoareAsLogic
ref	0	:	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	core	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
ref	0	Pre	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	:	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	X	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	=	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	0	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	Com	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	:	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	X	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	:=	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	X	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	+	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	1	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	Post	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	:	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	X	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	=	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	1	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
ref	0	Pre	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	:	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	X	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	=	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	0	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	Com	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	:	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	skip	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	Post	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	:	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	X	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	=	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	1	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	valid	coq-HoareAsLogic-valid
ref	0	(	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
def	0	P	coq-HoareAsLogic-P_3a_1
ref	0	:	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	Assertion	#coq-Hoare-Assertion
ref	0	)	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	(	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
def	0	c	coq-HoareAsLogic-c_3a_2
ref	0	:	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	)	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	(	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
def	0	Q	coq-HoareAsLogic-Q_3a_3
ref	0	:	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	Assertion	#coq-Hoare-Assertion
ref	0	)	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	:	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	Prop	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	:=	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	∀	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
def	0	st	coq-HoareAsLogic-st_3a_4
def	0	st'	coq-HoareAsLogic-st_27__3a_5
ref	0	,	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	st	#coq-HoareAsLogic-st_3a_4
ref	0	c	#coq-HoareAsLogic-c_3a_2
ref	0	st'	#coq-HoareAsLogic-st_27__3a_5
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-HoareAsLogic-P_3a_1
ref	0	st	#coq-HoareAsLogic-st_3a_4
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-HoareAsLogic-Q_3a_3
ref	0	st'	#coq-HoareAsLogic-st_27__3a_5
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
ref	0	Pre	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	:	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	X	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	=	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	0	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	Com	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	:	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	X	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	:=	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	X	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	+	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	1	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	Post	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	:	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	X	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	=	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	1	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
ref	0	Pre	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	:	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	X	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	=	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	0	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	Com	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	:	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	skip	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	Post	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	:	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	X	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	=	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	1	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
ref	0	----------------	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	(	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	hoare_skip	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	)	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	{{	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	P	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	}}	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	skip	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	{{	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	P	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	}}	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	-----------------------------	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	(	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	hoare_asgn	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	)	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	{{	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	Q	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	[	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	X	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	⊢>	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	a	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	]}}	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	X	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	:=	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	a	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	{{	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	Q	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	}}	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	{{	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	P	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	}}	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	c₁	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	{{	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	Q	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	}}	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	{{	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	Q	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	}}	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	c₂	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	{{	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	R	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	}}	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	------------------	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	(	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	hoare_seq	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	)	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	{{	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	P	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	}}	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	c₁	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	;	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	c₂	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	{{	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	R	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	}}	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	{{	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	P	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	∧	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	b	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	}}	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	c₁	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	{{	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	Q	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	}}	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	{{	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	P	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	∧	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	¬	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	b	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	}}	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	c₂	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	{{	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	Q	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	}}	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	------------------------------------	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	(	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	hoare_if	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	)	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	{{	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	P	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	}}	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	if	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	b	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	then	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	c₁	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	else	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	c₂	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	end	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	{{	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	Q	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	}}	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	{{	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	P	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	∧	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	b	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	}}	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	c	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	{{	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	P	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	}}	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	-----------------------------	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	(	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	hoare_while	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	)	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	{{	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	P	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	}	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	while	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	b	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	do	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	c	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	end	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	{{	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	P	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	∧	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	¬	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	b	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	}}	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	{{	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	P'	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	}}	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	c	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	{{	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	Q'	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	}}	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	P	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	->>	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	P'	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	Q'	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	->>	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	Q	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	-----------------------------	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	(	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	hoare_consequence	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	)	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	{{	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	P	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	}}	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	c	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	{{	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	Q	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	}}	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
ref	0	---------------------------	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	(	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	hoare_asgn	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	)	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	X	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	=0	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	->>	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	X	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	+1=1	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	{{	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	X	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	+1=1}}	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	X	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	:=	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	X	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	+1	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	{{	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	X	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	=1}}	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	-------------------------------------------------------	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	(	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	hoare_consequence	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	)	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	{{	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	X	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	=0}}	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	X	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	:=	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	X	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	+1	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	{{	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	X	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	=1}}	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	derivable	coq-HoareAsLogic-derivable
ref	0	:	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	Assertion	#coq-Hoare-Assertion
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Assertion	#coq-Hoare-Assertion
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Type	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	:=	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	|	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
def	0	H_Skip	coq-HoareAsLogic-H_Skip
ref	0	:	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	∀	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
def	0	P	coq-HoareAsLogic-P_3a_8
ref	0	,	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	derivable	@HoareAsLogic
ref	0	P	#coq-HoareAsLogic-P_3a_8
ref	0	P	#coq-HoareAsLogic-P_3a_8
ref	0	|	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
def	0	H_Asgn	coq-HoareAsLogic-H_Asgn
ref	0	:	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	∀	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
def	0	Q	coq-HoareAsLogic-Q_3a_9
def	0	V	coq-HoareAsLogic-V_3a_10
def	0	a	coq-HoareAsLogic-a_3a_11
ref	0	,	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	derivable	@HoareAsLogic
ref	0	(	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	{{	@Hoare
ref	0	Q	#coq-HoareAsLogic-Q_3a_9
ref	0	[	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	V	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	⊢>	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	a	#coq-HoareAsLogic-a_3a_11
ref	0	]	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	}}	@Hoare
ref	0	)	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	V	#coq-HoareAsLogic-V_3a_10
ref	0	a	#coq-HoareAsLogic-a_3a_11
ref	0	Q	#coq-HoareAsLogic-Q_3a_9
ref	0	|	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
def	0	H_Seq	coq-HoareAsLogic-H_Seq
ref	0	:	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	∀	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
def	0	P	coq-HoareAsLogic-P_3a_12
def	0	c	coq-HoareAsLogic-c_3a_13
def	0	Q	coq-HoareAsLogic-Q_3a_14
def	0	d	coq-HoareAsLogic-d_3a_15
def	0	R	coq-HoareAsLogic-R_3a_16
ref	0	,	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	derivable	@HoareAsLogic
ref	0	Q	#coq-HoareAsLogic-Q_3a_14
ref	0	d	#coq-HoareAsLogic-d_3a_15
ref	0	R	#coq-HoareAsLogic-R_3a_16
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	derivable	@HoareAsLogic
ref	0	P	#coq-HoareAsLogic-P_3a_12
ref	0	c	#coq-HoareAsLogic-c_3a_13
ref	0	Q	#coq-HoareAsLogic-Q_3a_14
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	derivable	@HoareAsLogic
ref	0	P	#coq-HoareAsLogic-P_3a_12
ref	0	c	#coq-HoareAsLogic-c_3a_13
ref	0	d	#coq-HoareAsLogic-d_3a_15
ref	0	R	#coq-HoareAsLogic-R_3a_16
ref	0	|	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
def	0	H_If	coq-HoareAsLogic-H_If
ref	0	:	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	∀	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
def	0	P	coq-HoareAsLogic-P_3a_17
def	0	Q	coq-HoareAsLogic-Q_3a_18
def	0	b	coq-HoareAsLogic-b_3a_19
def	0	c₁	coq-HoareAsLogic-c1_3a_20
def	0	c₂	coq-HoareAsLogic-c2_3a_21
ref	0	,	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	derivable	@HoareAsLogic
ref	0	(	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	fun	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
def	0	st	coq-HoareAsLogic-st_3a_22
ref	0	⇒	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	P	#coq-HoareAsLogic-P_3a_17
ref	0	st	#coq-HoareAsLogic-st_3a_22
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	bassertion	#coq-Hoare-bassertion
ref	0	b	#coq-HoareAsLogic-b_3a_19
ref	0	st	#coq-HoareAsLogic-st_3a_22
ref	0	)	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	c₁	#coq-HoareAsLogic-c1_3a_20
ref	0	Q	#coq-HoareAsLogic-Q_3a_18
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	derivable	@HoareAsLogic
ref	0	(	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	fun	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
def	0	st	coq-HoareAsLogic-st_3a_23
ref	0	⇒	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	P	#coq-HoareAsLogic-P_3a_17
ref	0	st	#coq-HoareAsLogic-st_3a_23
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	~(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	bassertion	#coq-Hoare-bassertion
ref	0	b	#coq-HoareAsLogic-b_3a_19
ref	0	st	#coq-HoareAsLogic-st_3a_23
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	)	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	c₂	#coq-HoareAsLogic-c2_3a_21
ref	0	Q	#coq-HoareAsLogic-Q_3a_18
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	derivable	@HoareAsLogic
ref	0	P	#coq-HoareAsLogic-P_3a_17
ref	0	b	#coq-HoareAsLogic-b_3a_19
ref	0	c₁	#coq-HoareAsLogic-c1_3a_20
ref	0	c₂	#coq-HoareAsLogic-c2_3a_21
ref	0	Q	#coq-HoareAsLogic-Q_3a_18
ref	0	|	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
def	0	H_While	coq-HoareAsLogic-H_While
ref	0	:	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	∀	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
def	0	P	coq-HoareAsLogic-P_3a_24
def	0	b	coq-HoareAsLogic-b_3a_25
def	0	c	coq-HoareAsLogic-c_3a_26
ref	0	,	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	derivable	@HoareAsLogic
ref	0	(	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	fun	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
def	0	st	coq-HoareAsLogic-st_3a_27
ref	0	⇒	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	P	#coq-HoareAsLogic-P_3a_24
ref	0	st	#coq-HoareAsLogic-st_3a_27
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	bassertion	#coq-Hoare-bassertion
ref	0	b	#coq-HoareAsLogic-b_3a_25
ref	0	st	#coq-HoareAsLogic-st_3a_27
ref	0	)	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	c	#coq-HoareAsLogic-c_3a_26
ref	0	P	#coq-HoareAsLogic-P_3a_24
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	derivable	@HoareAsLogic
ref	0	P	#coq-HoareAsLogic-P_3a_24
ref	0	b	#coq-HoareAsLogic-b_3a_25
ref	0	c	#coq-HoareAsLogic-c_3a_26
ref	0	(	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	fun	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
def	0	st	coq-HoareAsLogic-st_3a_28
ref	0	⇒	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	P	#coq-HoareAsLogic-P_3a_24
ref	0	st	#coq-HoareAsLogic-st_3a_28
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	bassertion	#coq-Hoare-bassertion
ref	0	b	#coq-HoareAsLogic-b_3a_25
ref	0	st	#coq-HoareAsLogic-st_3a_28
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	)	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	|	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
def	0	H_Consequence	coq-HoareAsLogic-H_Consequence
ref	0	:	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	∀	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	(	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
def	0	P	coq-HoareAsLogic-P_3a_29
def	0	Q	coq-HoareAsLogic-Q_3a_30
def	0	P'	coq-HoareAsLogic-P_27__3a_31
def	0	Q'	coq-HoareAsLogic-Q_27__3a_32
ref	0	:	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	Assertion	#coq-Hoare-Assertion
ref	0	)	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
def	0	c	coq-HoareAsLogic-c_3a_33
ref	0	,	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	derivable	@HoareAsLogic
ref	0	P'	#coq-HoareAsLogic-P_27__3a_31
ref	0	c	#coq-HoareAsLogic-c_3a_33
ref	0	Q'	#coq-HoareAsLogic-Q_27__3a_32
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∀	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
def	0	st	coq-HoareAsLogic-st_3a_34
ref	0	,	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	P	#coq-HoareAsLogic-P_3a_29
ref	0	st	#coq-HoareAsLogic-st_3a_34
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P'	#coq-HoareAsLogic-P_27__3a_31
ref	0	st	#coq-HoareAsLogic-st_3a_34
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∀	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
def	0	st	coq-HoareAsLogic-st_3a_35
ref	0	,	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	Q'	#coq-HoareAsLogic-Q_27__3a_32
ref	0	st	#coq-HoareAsLogic-st_3a_35
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-HoareAsLogic-Q_3a_30
ref	0	st	#coq-HoareAsLogic-st_3a_35
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	derivable	@HoareAsLogic
ref	0	P	#coq-HoareAsLogic-P_3a_29
ref	0	c	#coq-HoareAsLogic-c_3a_33
ref	0	Q	#coq-HoareAsLogic-Q_3a_30
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	H_Consequence_pre	coq-HoareAsLogic-H_Consequence_pre
ref	0	:	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	∀	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	(	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
def	0	P	coq-HoareAsLogic-P_3a_36
def	0	Q	coq-HoareAsLogic-Q_3a_37
def	0	P'	coq-HoareAsLogic-P_27__3a_38
ref	0	:	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	Assertion	#coq-Hoare-Assertion
ref	0	)	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
def	0	c	coq-HoareAsLogic-c_3a_39
ref	0	,	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	derivable	#coq-HoareAsLogic-derivable
ref	0	P'	#coq-HoareAsLogic-P_27__3a_38
ref	0	c	#coq-HoareAsLogic-c_3a_39
ref	0	Q	#coq-HoareAsLogic-Q_3a_37
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∀	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
def	0	st	coq-HoareAsLogic-st_3a_40
ref	0	,	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	P	#coq-HoareAsLogic-P_3a_36
ref	0	st	#coq-HoareAsLogic-st_3a_40
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P'	#coq-HoareAsLogic-P_27__3a_38
ref	0	st	#coq-HoareAsLogic-st_3a_40
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	derivable	#coq-HoareAsLogic-derivable
ref	0	P	#coq-HoareAsLogic-P_3a_36
ref	0	c	#coq-HoareAsLogic-c_3a_39
ref	0	Q	#coq-HoareAsLogic-Q_3a_37
ref	0	Proof	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	eauto	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	using	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	H_Consequence	#coq-HoareAsLogic-H_Consequence
ref	0	Qed	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
def	0	H_Consequence_post	coq-HoareAsLogic-H_Consequence_post
ref	0	:	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	∀	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	(	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
def	0	P	coq-HoareAsLogic-P_3a_41
def	0	Q	coq-HoareAsLogic-Q_3a_42
def	0	Q'	coq-HoareAsLogic-Q_27__3a_43
ref	0	:	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	Assertion	#coq-Hoare-Assertion
ref	0	)	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
def	0	c	coq-HoareAsLogic-c_3a_44
ref	0	,	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	derivable	#coq-HoareAsLogic-derivable
ref	0	P	#coq-HoareAsLogic-P_3a_41
ref	0	c	#coq-HoareAsLogic-c_3a_44
ref	0	Q'	#coq-HoareAsLogic-Q_27__3a_43
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∀	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
def	0	st	coq-HoareAsLogic-st_3a_45
ref	0	,	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	Q'	#coq-HoareAsLogic-Q_27__3a_43
ref	0	st	#coq-HoareAsLogic-st_3a_45
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-HoareAsLogic-Q_3a_42
ref	0	st	#coq-HoareAsLogic-st_3a_45
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	derivable	#coq-HoareAsLogic-derivable
ref	0	P	#coq-HoareAsLogic-P_3a_41
ref	0	c	#coq-HoareAsLogic-c_3a_44
ref	0	Q	#coq-HoareAsLogic-Q_3a_42
ref	0	Proof	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	eauto	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	using	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	H_Consequence	#coq-HoareAsLogic-H_Consequence
ref	0	Qed	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
ref	0	{{(	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	X	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	=3)	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	[	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	X	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	⊢>	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	X	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	+	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	2]	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	[	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	X	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	⊢>	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	X	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	+	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	1]}}	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	X	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	:=	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	X	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	+	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	1;	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	X	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	:=	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	X	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	+	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	2	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	{{	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	X	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	=3}}	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	sample_proof	coq-HoareAsLogic-sample_proof
ref	0	:	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	derivable	#coq-HoareAsLogic-derivable
ref	0	(	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	{{	@Hoare
ref	0	$(	@Hoare
def	0	st	coq-HoareAsLogic-st_3a_46
ref	0	st	#coq-HoareAsLogic-st_3a_46
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	)	@Hoare
ref	0	[	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	X	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	⊢>	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	]	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	[	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	X	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	⊢>	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	]	#coq-Hoare-0f3bc01c0d68323c9389d5f2c160ebf5
ref	0	}}	@Hoare
def	0	st	coq-HoareAsLogic-st_3a_47
ref	0	st	#coq-HoareAsLogic-st_3a_47
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	H_Seq	#coq-HoareAsLogic-H_Seq
ref	0	H_Asgn	#coq-HoareAsLogic-H_Asgn
ref	0	H_Asgn	#coq-HoareAsLogic-H_Asgn
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	provable_true_post	coq-HoareAsLogic-provable_true_post
def	0	c	coq-HoareAsLogic-c_3a_48
def	0	P	coq-HoareAsLogic-P_3a_49
ref	0	derivable	#coq-HoareAsLogic-derivable
ref	0	P	#coq-HoareAsLogic-P_3a_49
ref	0	c	#coq-HoareAsLogic-c_3a_48
ref	0	True	@Hoare
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
def	0	provable_false_pre	coq-HoareAsLogic-provable_false_pre
def	0	c	coq-HoareAsLogic-c_3a_50
def	0	Q	coq-HoareAsLogic-Q_3a_51
ref	0	derivable	#coq-HoareAsLogic-derivable
ref	0	False	@Hoare
ref	0	c	#coq-HoareAsLogic-c_3a_50
ref	0	Q	#coq-HoareAsLogic-Q_3a_51
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
def	0	hoare_sound	coq-HoareAsLogic-hoare_sound
def	0	P	coq-HoareAsLogic-P_3a_52
def	0	c	coq-HoareAsLogic-c_3a_53
def	0	Q	coq-HoareAsLogic-Q_3a_54
ref	0	derivable	#coq-HoareAsLogic-derivable
ref	0	P	#coq-HoareAsLogic-P_3a_52
ref	0	c	#coq-HoareAsLogic-c_3a_53
ref	0	Q	#coq-HoareAsLogic-Q_3a_54
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	valid	#coq-HoareAsLogic-valid
ref	0	P	#coq-HoareAsLogic-P_3a_52
ref	0	c	#coq-HoareAsLogic-c_3a_53
ref	0	Q	#coq-HoareAsLogic-Q_3a_54
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
def	0	wp	coq-HoareAsLogic-wp
def	0	c	coq-HoareAsLogic-c_3a_55
def	0	Q	coq-HoareAsLogic-Q_3a_56
ref	0	Assertion	#coq-Hoare-Assertion
ref	0	Assertion	#coq-Hoare-Assertion
def	0	s	coq-HoareAsLogic-s_3a_57
def	0	s'	coq-HoareAsLogic-s_27__3a_58
ref	0	s	#coq-HoareAsLogic-s_3a_57
ref	0	c	#coq-HoareAsLogic-c_3a_55
ref	0	s'	#coq-HoareAsLogic-s_27__3a_58
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-HoareAsLogic-Q_3a_56
ref	0	s'	#coq-HoareAsLogic-s_27__3a_58
ref	0	wp	#coq-HoareAsLogic-wp
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
def	0	wp_is_precondition	coq-HoareAsLogic-wp_is_precondition
def	0	c	coq-HoareAsLogic-c_3a_59
def	0	Q	coq-HoareAsLogic-Q_3a_60
ref	0	{{	#coq-Hoare-a18cbce9fe584a9130c3f34d4f14555f
ref	0	$(	@Hoare
ref	0	wp	#coq-HoareAsLogic-wp
ref	0	c	#coq-HoareAsLogic-c_3a_59
ref	0	Q	#coq-HoareAsLogic-Q_3a_60
ref	0	)	@Hoare
ref	0	}}	#coq-Hoare-a18cbce9fe584a9130c3f34d4f14555f
ref	0	c	#coq-HoareAsLogic-c_3a_59
ref	0	{{	#coq-Hoare-a18cbce9fe584a9130c3f34d4f14555f
ref	0	Q	#coq-HoareAsLogic-Q_3a_60
ref	0	}}	#coq-Hoare-a18cbce9fe584a9130c3f34d4f14555f
def	0	wp_is_weakest	coq-HoareAsLogic-wp_is_weakest
def	0	c	coq-HoareAsLogic-c_3a_61
def	0	Q	coq-HoareAsLogic-Q_3a_62
def	0	P'	coq-HoareAsLogic-P_27__3a_63
ref	0	{{	#coq-Hoare-a18cbce9fe584a9130c3f34d4f14555f
ref	0	P'	#coq-HoareAsLogic-P_27__3a_63
ref	0	}}	#coq-Hoare-a18cbce9fe584a9130c3f34d4f14555f
ref	0	c	#coq-HoareAsLogic-c_3a_61
ref	0	{{	#coq-Hoare-a18cbce9fe584a9130c3f34d4f14555f
ref	0	Q	#coq-HoareAsLogic-Q_3a_62
ref	0	}}	#coq-Hoare-a18cbce9fe584a9130c3f34d4f14555f
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P'	#coq-HoareAsLogic-P_27__3a_63
ref	0	->>	#coq-Hoare-_3a__3a_hoare_spec_scope_3a_x__27_-_3e__3e__27__x
ref	0	(	#coq-Hoare-_3a__3a_hoare_spec_scope_3a_x__27_-_3e__3e__27__x
ref	0	wp	#coq-HoareAsLogic-wp
ref	0	c	#coq-HoareAsLogic-c_3a_61
ref	0	Q	#coq-HoareAsLogic-Q_3a_62
ref	0	)	#coq-Hoare-_3a__3a_hoare_spec_scope_3a_x__27_-_3e__3e__27__x
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
def	0	wp_seq	coq-HoareAsLogic-wp_seq
def	0	P	coq-HoareAsLogic-P_3a_64
def	0	Q	coq-HoareAsLogic-Q_3a_65
def	0	c₁	coq-HoareAsLogic-c1_3a_66
def	0	c₂	coq-HoareAsLogic-c2_3a_67
ref	0	derivable	#coq-HoareAsLogic-derivable
ref	0	P	#coq-HoareAsLogic-P_3a_64
ref	0	c₁	#coq-HoareAsLogic-c1_3a_66
ref	0	wp	#coq-HoareAsLogic-wp
ref	0	c₂	#coq-HoareAsLogic-c2_3a_67
ref	0	Q	#coq-HoareAsLogic-Q_3a_65
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	derivable	#coq-HoareAsLogic-derivable
ref	0	wp	#coq-HoareAsLogic-wp
ref	0	c₂	#coq-HoareAsLogic-c2_3a_67
ref	0	Q	#coq-HoareAsLogic-Q_3a_65
ref	0	c₂	#coq-HoareAsLogic-c2_3a_67
ref	0	Q	#coq-HoareAsLogic-Q_3a_65
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	derivable	#coq-HoareAsLogic-derivable
ref	0	P	#coq-HoareAsLogic-P_3a_64
ref	0	c₁	#coq-HoareAsLogic-c1_3a_66
ref	0	c₂	#coq-HoareAsLogic-c2_3a_67
ref	0	Q	#coq-HoareAsLogic-Q_3a_65
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
def	0	wp_invariant	coq-HoareAsLogic-wp_invariant
def	0	b	coq-HoareAsLogic-b_3a_68
def	0	c	coq-HoareAsLogic-c_3a_69
def	0	Q	coq-HoareAsLogic-Q_3a_70
ref	0	valid	#coq-HoareAsLogic-valid
ref	0	{{	@Hoare
ref	0	$(	@Hoare
ref	0	wp	#coq-HoareAsLogic-wp
ref	0	b	#coq-HoareAsLogic-b_3a_68
ref	0	c	#coq-HoareAsLogic-c_3a_69
ref	0	Q	#coq-HoareAsLogic-Q_3a_70
ref	0	)	@Hoare
ref	0	∧	@Hoare
ref	0	b	#coq-HoareAsLogic-b_3a_68
ref	0	}}	@Hoare
ref	0	c	#coq-HoareAsLogic-c_3a_69
ref	0	wp	#coq-HoareAsLogic-wp
ref	0	b	#coq-HoareAsLogic-b_3a_68
ref	0	c	#coq-HoareAsLogic-c_3a_69
ref	0	Q	#coq-HoareAsLogic-Q_3a_70
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
def	0	hoare_complete	coq-HoareAsLogic-hoare_complete
def	0	P	coq-HoareAsLogic-P_3a_71
def	0	c	coq-HoareAsLogic-c_3a_72
def	0	Q	coq-HoareAsLogic-Q_3a_73
ref	0	valid	#coq-HoareAsLogic-valid
ref	0	P	#coq-HoareAsLogic-P_3a_71
ref	0	c	#coq-HoareAsLogic-c_3a_72
ref	0	Q	#coq-HoareAsLogic-Q_3a_73
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	derivable	#coq-HoareAsLogic-derivable
ref	0	P	#coq-HoareAsLogic-P_3a_71
ref	0	c	#coq-HoareAsLogic-c_3a_72
ref	0	Q	#coq-HoareAsLogic-Q_3a_73
ref	0	valid	#coq-HoareAsLogic-valid
"#

end PLF.HoareAsLogic.CoqLinks

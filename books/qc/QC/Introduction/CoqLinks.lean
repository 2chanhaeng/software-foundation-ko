/-!
The identifier links of the Coq blocks of `QC.Introduction`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace QC.Introduction.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
def	0	remove	coq-Introduction-remove
def	0	x	coq-Introduction-x_3a_1
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	l	coq-Introduction-l_3a_2
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	l	#coq-Introduction-l_3a_2
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	=?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	x	#coq-Introduction-x_3a_1
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	remove	@Introduction
ref	0	x	#coq-Introduction-x_3a_1
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	removeP	coq-Introduction-removeP
def	0	x	coq-Introduction-x_3a_5
def	0	l	coq-Introduction-l_3a_6
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	In	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#In
ref	0	x	#coq-Introduction-x_3a_5
ref	0	remove	#coq-Introduction-remove
ref	0	x	#coq-Introduction-x_3a_5
ref	0	l	#coq-Introduction-l_3a_6
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	insert	coq-Introduction-insert
def	0	x	coq-Introduction-x_3a_9
def	0	l	coq-Introduction-l_3a_10
ref	0	l	#coq-Introduction-l_3a_10
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	x	#coq-Introduction-x_3a_9
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	<?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#6b7621b45fff0af5e2b2cbb2bc2d4e1d
ref	0	x	#coq-Introduction-x_3a_9
ref	0	insert	@Introduction
ref	0	x	#coq-Introduction-x_3a_9
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
"#

end QC.Introduction.CoqLinks

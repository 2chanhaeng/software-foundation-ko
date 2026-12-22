/-!
The identifier links of the Coq blocks of `PLF.LibTactics`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace PLF.LibTactics.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	List	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	Boxer	coq-LibTactics-Boxer
def	0	boxer	coq-LibTactics-boxer
def	0	A	coq-LibTactics-A_3a_3
ref	0	A	#coq-LibTactics-A_3a_3
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Boxer	@LibTactics
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	ltac_No_arg	coq-LibTactics-ltac_No_arg
def	0	ltac_no_arg	coq-LibTactics-ltac_no_arg
ref	0	ltac_No_arg	@LibTactics
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	ltac_Wild	coq-LibTactics-ltac_Wild
def	0	ltac_wild	coq-LibTactics-ltac_wild
ref	0	ltac_Wild	@LibTactics
def	0	"	coq-LibTactics-_3a__3a_ltac_scope_3a__27____27_
ref	0	ltac_wild	#coq-LibTactics-ltac_wild
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	ltac_Wilds	coq-LibTactics-ltac_Wilds
def	0	ltac_wilds	coq-LibTactics-ltac_wilds
ref	0	ltac_Wilds	@LibTactics
def	0	"	coq-LibTactics-_3a__3a_ltac_scope_3a__27_____27_
ref	0	ltac_wilds	#coq-LibTactics-ltac_wilds
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	ltac_Mark	coq-LibTactics-ltac_Mark
def	0	ltac_mark	coq-LibTactics-ltac_mark
ref	0	ltac_Mark	@LibTactics
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
ref	0	ltac_Mark	#coq-LibTactics-ltac_Mark
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
ref	0	ltac_Mark	#coq-LibTactics-ltac_Mark
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
ref	0	ltac_Mark	#coq-LibTactics-ltac_Mark
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	"	coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27_
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	Boxer	#coq-LibTactics-Boxer
def	0	"	coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
def	0	"	coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
def	0	"	coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x_x
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
def	0	"	coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x_x_x
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
def	0	"	coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x_x_x_x
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
def	0	"	coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x_x_x_x_x
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
def	0	"	coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x_x_x_x_x_x
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
def	0	"	coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x_x_x_x_x_x_x
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
def	0	"	coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x_x_x_x_x_x_x_x
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
def	0	"	coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x_x_x_x_x_x_x_x_x
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
def	0	"	coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x_x_x_x_x_x_x_x_x_x
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
def	0	"	coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x_x_x_x_x_x_x_x_x_x_x
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
def	0	"	coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x_x_x_x_x_x_x_x_x_x_x_x
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
ref	0	List.list	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#list
ref	0	Boxer	#coq-LibTactics-Boxer
ref	2	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	Ltac_database_token	coq-LibTactics-Ltac_database_token
def	0	ltac_database_token	coq-LibTactics-ltac_database_token
def	0	ltac_database	coq-LibTactics-ltac_database
def	0	D	coq-LibTactics-D_3a_14
ref	0	Boxer	#coq-LibTactics-Boxer
def	0	T	coq-LibTactics-T_3a_15
ref	0	Boxer	#coq-LibTactics-Boxer
def	0	A	coq-LibTactics-A_3a_16
ref	0	Boxer	#coq-LibTactics-Boxer
ref	0	Ltac_database_token	#coq-LibTactics-Ltac_database_token
def	0	"	coq-LibTactics-_3a__3a__3a__27_Register_27__x_x
ref	0	ltac_database	#coq-LibTactics-ltac_database
ref	0	boxer	#coq-LibTactics-boxer
ref	0	boxer	#coq-LibTactics-boxer
def	0	ltac_database_provide	coq-LibTactics-ltac_database_provide
def	0	A	coq-LibTactics-A_3a_17
ref	0	Boxer	#coq-LibTactics-Boxer
def	0	D	coq-LibTactics-D_3a_18
ref	0	Boxer	#coq-LibTactics-Boxer
def	0	T	coq-LibTactics-T_3a_19
ref	0	Boxer	#coq-LibTactics-Boxer
ref	0	ltac_database	#coq-LibTactics-ltac_database
ref	0	D	#coq-LibTactics-D_3a_18
ref	0	T	#coq-LibTactics-T_3a_19
ref	0	A	#coq-LibTactics-A_3a_17
ref	0	ltac_database_provide	#coq-LibTactics-ltac_database_provide
ref	0	boxer	#coq-LibTactics-boxer
ref	0	Boxer	#coq-LibTactics-Boxer
ref	0	ltac_database	#coq-LibTactics-ltac_database
ref	0	boxer	#coq-LibTactics-boxer
ref	0	boxer	#coq-LibTactics-boxer
ref	0	ltac_database	#coq-LibTactics-ltac_database
ref	0	boxer	#coq-LibTactics-boxer
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	rm	coq-LibTactics-rm
def	0	A	coq-LibTactics-A_3a_20
def	0	X	coq-LibTactics-X_3a_21
ref	0	A	#coq-LibTactics-A_3a_20
ref	0	X	#coq-LibTactics-X_3a_21
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
ref	0	rm	#coq-LibTactics-rm
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
ref	0	BinNums	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Numbers.BinNums.html#
ref	0	BinInt	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#
def	0	ltac_int_to_nat	coq-LibTactics-ltac_int_to_nat
def	0	x	coq-LibTactics-x_3a_22
ref	0	BinInt.Z	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	x	#coq-LibTactics-x_3a_22
ref	0	BinInt.Z0	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z0
ref	0	BinInt.Zpos	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Zpos
ref	0	BinPos.nat_of_P	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.PArith.BinPos.html#nat_of_P
ref	0	BinInt.Zneg	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Zneg
ref	1	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	BinInt.Z	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z
ref	0	ltac_int_to_nat	#coq-LibTactics-ltac_int_to_nat
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
def	0	dup_lemma	coq-LibTactics-dup_lemma
def	0	P	coq-LibTactics-P_3a_24
ref	0	P	#coq-LibTactics-P_3a_24
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-LibTactics-P_3a_24
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-LibTactics-P_3a_24
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	dup_lemma	#coq-LibTactics-dup_lemma
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
def	0	ltac_tag_subst	coq-LibTactics-ltac_tag_subst
def	0	A	coq-LibTactics-A_3a_25
def	0	x	coq-LibTactics-x_3a_26
ref	0	A	#coq-LibTactics-A_3a_25
ref	0	x	#coq-LibTactics-x_3a_26
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
def	0	ltac_to_generalize	coq-LibTactics-ltac_to_generalize
def	0	A	coq-LibTactics-A_3a_27
def	0	x	coq-LibTactics-x_3a_28
ref	0	A	#coq-LibTactics-A_3a_27
ref	0	x	#coq-LibTactics-x_3a_28
ref	0	ltac_to_generalize	#coq-LibTactics-ltac_to_generalize
ref	0	ltac_to_generalize	#coq-LibTactics-ltac_to_generalize
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
ref	4	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 22)`. -/
def b22 : String := r#"
def	0	eq'	coq-LibTactics-eq_27_
ref	0	eq	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#eq
ref	0	eq'	#coq-LibTactics-eq_27_
def	0	"	coq-LibTactics-661cc992f620c16a3a32bb2afb6ff273
ref	0	eq'	#coq-LibTactics-eq_27_
"#

/-- Links of the Coq block `(links := 23)`. -/
def b23 : String := r#"
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
"#

/-- Links of the Coq block `(links := 24)`. -/
def b24 : String := r#"
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	iff	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#iff
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	a	coq-LibTactics-a_3a_29
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	a	coq-LibTactics-a_3a_31
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	iff	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#iff
ref	0	not	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#not
"#

/-- Links of the Coq block `(links := 25)`. -/
def b25 : String := r#"
ref	0	eq'	#coq-LibTactics-eq_27_
"#

/-- Links of the Coq block `(links := 26)`. -/
def b26 : String := r#"
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	ltac_wild	#coq-LibTactics-ltac_wild
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	ltac_wild	#coq-LibTactics-ltac_wild
ref	0	)::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	ltac_wilds	#coq-LibTactics-ltac_wilds
ref	0	)::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	ltac_wild	#coq-LibTactics-ltac_wild
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	ltac_wilds	#coq-LibTactics-ltac_wilds
ref	0	)::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	ltac_wild	#coq-LibTactics-ltac_wild
ref	0	ltac_wild	#coq-LibTactics-ltac_wild
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
"#

/-- Links of the Coq block `(links := 27)`. -/
def b27 : String := r#"
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	ltac_wilds	#coq-LibTactics-ltac_wilds
ref	0	)::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	ltac_wild	#coq-LibTactics-ltac_wild
ref	0	ltac_wild	#coq-LibTactics-ltac_wild
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	2	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
"#

/-- Links of the Coq block `(links := 28)`. -/
def b28 : String := r#"
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x_x
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x_x_x
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x_x_x_x
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x_x_x_x_x
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x_x
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x_x_x
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x_x_x_x
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x_x_x_x_x
"#

/-- Links of the Coq block `(links := 29)`. -/
def b29 : String := r#"
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	___	#coq-LibTactics-_3a__3a_ltac_scope_3a__27_____27_
ref	0	)::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x_x
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x_x_x
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x_x_x_x
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x_x_x_x_x
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x_x
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x_x_x
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x_x_x_x
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x_x_x_x_x
"#

/-- Links of the Coq block `(links := 30)`. -/
def b30 : String := r#"
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	___	#coq-LibTactics-_3a__3a_ltac_scope_3a__27_____27_
ref	0	)::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
"#

/-- Links of the Coq block `(links := 31)`. -/
def b31 : String := r#"
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	___	#coq-LibTactics-_3a__3a_ltac_scope_3a__27_____27_
ref	0	)::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
"#

/-- Links of the Coq block `(links := 32)`. -/
def b32 : String := r#"
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	Boxer	#coq-LibTactics-Boxer
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x_x
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x_x_x
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x_x_x_x
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x_x_x_x_x
"#

/-- Links of the Coq block `(links := 33)`. -/
def b33 : String := r#"
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	___	#coq-LibTactics-_3a__3a_ltac_scope_3a__27_____27_
ref	0	)::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	Boxer	#coq-LibTactics-Boxer
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x_x
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x_x_x
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x_x_x_x
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x_x_x_x_x
"#

/-- Links of the Coq block `(links := 34)`. -/
def b34 : String := r#"
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	___	#coq-LibTactics-_3a__3a_ltac_scope_3a__27_____27_
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x_x
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x_x_x
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x_x_x_x
"#

/-- Links of the Coq block `(links := 35)`. -/
def b35 : String := r#"
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	__	#coq-LibTactics-_3a__3a_ltac_scope_3a__27____27_
"#

/-- Links of the Coq block `(links := 36)`. -/
def b36 : String := r#"
def	0	equatesLemma	coq-LibTactics-equatesLemma
def	0	A₀	coq-LibTactics-equatesLemma_2e_A0
def	0	A₁	coq-LibTactics-equatesLemma_2e_A1
def	0	A₂	coq-LibTactics-equatesLemma_2e_A2
def	0	x₁	coq-LibTactics-x1_3a_37
ref	0	A₁	#coq-LibTactics-equatesLemma_2e_A1
def	0	A₃	coq-LibTactics-equatesLemma_2e_A3
def	0	x₁	coq-LibTactics-x1_3a_40
ref	0	A₁	#coq-LibTactics-equatesLemma_2e_A1
def	0	x₂	coq-LibTactics-x2_3a_41
ref	0	A₂	#coq-LibTactics-equatesLemma_2e_A2
ref	0	x₁	#coq-LibTactics-x1_3a_40
def	0	A₄	coq-LibTactics-equatesLemma_2e_A4
def	0	x₁	coq-LibTactics-x1_3a_44
ref	0	A₁	#coq-LibTactics-equatesLemma_2e_A1
def	0	x₂	coq-LibTactics-x2_3a_45
ref	0	A₂	#coq-LibTactics-equatesLemma_2e_A2
ref	0	x₁	#coq-LibTactics-x1_3a_44
def	0	x₃	coq-LibTactics-x3_3a_46
ref	0	A₃	#coq-LibTactics-equatesLemma_2e_A3
ref	0	x₂	#coq-LibTactics-x2_3a_45
def	0	A₅	coq-LibTactics-equatesLemma_2e_A5
def	0	x₁	coq-LibTactics-x1_3a_49
ref	0	A₁	#coq-LibTactics-equatesLemma_2e_A1
def	0	x₂	coq-LibTactics-x2_3a_50
ref	0	A₂	#coq-LibTactics-equatesLemma_2e_A2
ref	0	x₁	#coq-LibTactics-x1_3a_49
def	0	x₃	coq-LibTactics-x3_3a_51
ref	0	A₃	#coq-LibTactics-equatesLemma_2e_A3
ref	0	x₂	#coq-LibTactics-x2_3a_50
def	0	x₄	coq-LibTactics-x4_3a_52
ref	0	A₄	#coq-LibTactics-equatesLemma_2e_A4
ref	0	x₃	#coq-LibTactics-x3_3a_51
def	0	A₆	coq-LibTactics-equatesLemma_2e_A6
def	0	x₁	coq-LibTactics-x1_3a_55
ref	0	A₁	#coq-LibTactics-equatesLemma_2e_A1
def	0	x₂	coq-LibTactics-x2_3a_56
ref	0	A₂	#coq-LibTactics-equatesLemma_2e_A2
ref	0	x₁	#coq-LibTactics-x1_3a_55
def	0	x₃	coq-LibTactics-x3_3a_57
ref	0	A₃	#coq-LibTactics-equatesLemma_2e_A3
ref	0	x₂	#coq-LibTactics-x2_3a_56
def	0	x₄	coq-LibTactics-x4_3a_58
ref	0	A₄	#coq-LibTactics-equatesLemma_2e_A4
ref	0	x₃	#coq-LibTactics-x3_3a_57
def	0	x₅	coq-LibTactics-x5_3a_59
ref	0	A₅	#coq-LibTactics-equatesLemma_2e_A5
ref	0	x₄	#coq-LibTactics-x4_3a_58
def	0	equates_0	coq-LibTactics-equates_0
def	0	P	coq-LibTactics-P_3a_62
def	0	Q	coq-LibTactics-Q_3a_63
ref	0	P	#coq-LibTactics-P_3a_62
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-LibTactics-P_3a_62
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Q	#coq-LibTactics-Q_3a_63
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-LibTactics-Q_3a_63
def	0	equates_1	coq-LibTactics-equates_1
def	0	P	coq-LibTactics-P_3a_64
ref	0	A₀	#coq-LibTactics-equatesLemma_2e_A0
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	x₁	coq-LibTactics-x1_3a_65
def	0	y₁	coq-LibTactics-y1_3a_66
ref	0	P	#coq-LibTactics-P_3a_64
ref	0	y₁	#coq-LibTactics-y1_3a_66
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x₁	#coq-LibTactics-x1_3a_65
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y₁	#coq-LibTactics-y1_3a_66
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-LibTactics-P_3a_64
ref	0	x₁	#coq-LibTactics-x1_3a_65
def	0	equates_2	coq-LibTactics-equates_2
def	0	y₁	coq-LibTactics-y1_3a_67
def	0	P	coq-LibTactics-P_3a_69
ref	0	A₀	#coq-LibTactics-equatesLemma_2e_A0
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	x₁	coq-LibTactics-x1_3a_68
ref	0	A₁	#coq-LibTactics-equatesLemma_2e_A1
def	0	x₁	coq-LibTactics-x1_3a_70
def	0	x₂	coq-LibTactics-x2_3a_71
ref	0	P	#coq-LibTactics-P_3a_69
ref	0	y₁	#coq-LibTactics-y1_3a_67
ref	0	x₂	#coq-LibTactics-x2_3a_71
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x₁	#coq-LibTactics-x1_3a_70
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y₁	#coq-LibTactics-y1_3a_67
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-LibTactics-P_3a_69
ref	0	x₁	#coq-LibTactics-x1_3a_70
ref	0	x₂	#coq-LibTactics-x2_3a_71
def	0	equates_3	coq-LibTactics-equates_3
def	0	y₁	coq-LibTactics-y1_3a_72
def	0	P	coq-LibTactics-P_3a_75
ref	0	A₀	#coq-LibTactics-equatesLemma_2e_A0
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	x₁	coq-LibTactics-x1_3a_73
ref	0	A₁	#coq-LibTactics-equatesLemma_2e_A1
def	0	x₂	coq-LibTactics-x2_3a_74
ref	0	A₂	#coq-LibTactics-equatesLemma_2e_A2
ref	0	x₁	#coq-LibTactics-x1_3a_73
def	0	x₁	coq-LibTactics-x1_3a_76
def	0	x₂	coq-LibTactics-x2_3a_77
def	0	x₃	coq-LibTactics-x3_3a_78
ref	0	P	#coq-LibTactics-P_3a_75
ref	0	y₁	#coq-LibTactics-y1_3a_72
ref	0	x₂	#coq-LibTactics-x2_3a_77
ref	0	x₃	#coq-LibTactics-x3_3a_78
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x₁	#coq-LibTactics-x1_3a_76
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y₁	#coq-LibTactics-y1_3a_72
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-LibTactics-P_3a_75
ref	0	x₁	#coq-LibTactics-x1_3a_76
ref	0	x₂	#coq-LibTactics-x2_3a_77
ref	0	x₃	#coq-LibTactics-x3_3a_78
def	0	equates_4	coq-LibTactics-equates_4
def	0	y₁	coq-LibTactics-y1_3a_79
def	0	P	coq-LibTactics-P_3a_83
ref	0	A₀	#coq-LibTactics-equatesLemma_2e_A0
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	x₁	coq-LibTactics-x1_3a_80
ref	0	A₁	#coq-LibTactics-equatesLemma_2e_A1
def	0	x₂	coq-LibTactics-x2_3a_81
ref	0	A₂	#coq-LibTactics-equatesLemma_2e_A2
ref	0	x₁	#coq-LibTactics-x1_3a_80
def	0	x₃	coq-LibTactics-x3_3a_82
ref	0	A₃	#coq-LibTactics-equatesLemma_2e_A3
ref	0	x₂	#coq-LibTactics-x2_3a_81
def	0	x₁	coq-LibTactics-x1_3a_84
def	0	x₂	coq-LibTactics-x2_3a_85
def	0	x₃	coq-LibTactics-x3_3a_86
def	0	x₄	coq-LibTactics-x4_3a_87
ref	0	P	#coq-LibTactics-P_3a_83
ref	0	y₁	#coq-LibTactics-y1_3a_79
ref	0	x₂	#coq-LibTactics-x2_3a_85
ref	0	x₃	#coq-LibTactics-x3_3a_86
ref	0	x₄	#coq-LibTactics-x4_3a_87
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x₁	#coq-LibTactics-x1_3a_84
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y₁	#coq-LibTactics-y1_3a_79
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-LibTactics-P_3a_83
ref	0	x₁	#coq-LibTactics-x1_3a_84
ref	0	x₂	#coq-LibTactics-x2_3a_85
ref	0	x₃	#coq-LibTactics-x3_3a_86
ref	0	x₄	#coq-LibTactics-x4_3a_87
def	0	equates_5	coq-LibTactics-equates_5
def	0	y₁	coq-LibTactics-y1_3a_88
def	0	P	coq-LibTactics-P_3a_93
ref	0	A₀	#coq-LibTactics-equatesLemma_2e_A0
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	x₁	coq-LibTactics-x1_3a_89
ref	0	A₁	#coq-LibTactics-equatesLemma_2e_A1
def	0	x₂	coq-LibTactics-x2_3a_90
ref	0	A₂	#coq-LibTactics-equatesLemma_2e_A2
ref	0	x₁	#coq-LibTactics-x1_3a_89
def	0	x₃	coq-LibTactics-x3_3a_91
ref	0	A₃	#coq-LibTactics-equatesLemma_2e_A3
ref	0	x₂	#coq-LibTactics-x2_3a_90
def	0	x₄	coq-LibTactics-x4_3a_92
ref	0	A₄	#coq-LibTactics-equatesLemma_2e_A4
ref	0	x₃	#coq-LibTactics-x3_3a_91
def	0	x₁	coq-LibTactics-x1_3a_94
def	0	x₂	coq-LibTactics-x2_3a_95
def	0	x₃	coq-LibTactics-x3_3a_96
def	0	x₄	coq-LibTactics-x4_3a_97
def	0	x₅	coq-LibTactics-x5_3a_98
ref	0	P	#coq-LibTactics-P_3a_93
ref	0	y₁	#coq-LibTactics-y1_3a_88
ref	0	x₂	#coq-LibTactics-x2_3a_95
ref	0	x₃	#coq-LibTactics-x3_3a_96
ref	0	x₄	#coq-LibTactics-x4_3a_97
ref	0	x₅	#coq-LibTactics-x5_3a_98
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x₁	#coq-LibTactics-x1_3a_94
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y₁	#coq-LibTactics-y1_3a_88
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-LibTactics-P_3a_93
ref	0	x₁	#coq-LibTactics-x1_3a_94
ref	0	x₂	#coq-LibTactics-x2_3a_95
ref	0	x₃	#coq-LibTactics-x3_3a_96
ref	0	x₄	#coq-LibTactics-x4_3a_97
ref	0	x₅	#coq-LibTactics-x5_3a_98
def	0	equates_6	coq-LibTactics-equates_6
def	0	y₁	coq-LibTactics-y1_3a_99
def	0	P	coq-LibTactics-P_3a_105
ref	0	A₀	#coq-LibTactics-equatesLemma_2e_A0
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	x₁	coq-LibTactics-x1_3a_100
ref	0	A₁	#coq-LibTactics-equatesLemma_2e_A1
def	0	x₂	coq-LibTactics-x2_3a_101
ref	0	A₂	#coq-LibTactics-equatesLemma_2e_A2
ref	0	x₁	#coq-LibTactics-x1_3a_100
def	0	x₃	coq-LibTactics-x3_3a_102
ref	0	A₃	#coq-LibTactics-equatesLemma_2e_A3
ref	0	x₂	#coq-LibTactics-x2_3a_101
def	0	x₄	coq-LibTactics-x4_3a_103
ref	0	A₄	#coq-LibTactics-equatesLemma_2e_A4
ref	0	x₃	#coq-LibTactics-x3_3a_102
def	0	x₅	coq-LibTactics-x5_3a_104
ref	0	A₅	#coq-LibTactics-equatesLemma_2e_A5
ref	0	x₄	#coq-LibTactics-x4_3a_103
def	0	x₁	coq-LibTactics-x1_3a_106
def	0	x₂	coq-LibTactics-x2_3a_107
def	0	x₃	coq-LibTactics-x3_3a_108
def	0	x₄	coq-LibTactics-x4_3a_109
def	0	x₅	coq-LibTactics-x5_3a_110
def	0	x₆	coq-LibTactics-x6_3a_111
ref	0	P	#coq-LibTactics-P_3a_105
ref	0	y₁	#coq-LibTactics-y1_3a_99
ref	0	x₂	#coq-LibTactics-x2_3a_107
ref	0	x₃	#coq-LibTactics-x3_3a_108
ref	0	x₄	#coq-LibTactics-x4_3a_109
ref	0	x₅	#coq-LibTactics-x5_3a_110
ref	0	x₆	#coq-LibTactics-x6_3a_111
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x₁	#coq-LibTactics-x1_3a_106
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y₁	#coq-LibTactics-y1_3a_99
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-LibTactics-P_3a_105
ref	0	x₁	#coq-LibTactics-x1_3a_106
ref	0	x₂	#coq-LibTactics-x2_3a_107
ref	0	x₃	#coq-LibTactics-x3_3a_108
ref	0	x₄	#coq-LibTactics-x4_3a_109
ref	0	x₅	#coq-LibTactics-x5_3a_110
ref	0	x₆	#coq-LibTactics-x6_3a_111
ref	0	equatesLemma	#coq-LibTactics-equatesLemma
ref	0	equates_0	#coq-LibTactics-equates_0
ref	0	equates_1	#coq-LibTactics-equates_1
ref	0	equates_2	#coq-LibTactics-equates_2
ref	0	equates_3	#coq-LibTactics-equates_3
ref	0	equates_4	#coq-LibTactics-equates_4
ref	0	equates_5	#coq-LibTactics-equates_5
ref	0	equates_6	#coq-LibTactics-equates_6
ref	0	List.list	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#list
ref	0	Boxer	#coq-LibTactics-Boxer
ref	2	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	boxer	#coq-LibTactics-boxer
ref	0	)::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x_x
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x_x_x
"#

/-- Links of the Coq block `(links := 37)`. -/
def b37 : String := r#"
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x_x
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x_x_x
"#

/-- Links of the Coq block `(links := 38)`. -/
def b38 : String := r#"
def	0	applys_eq_init	coq-LibTactics-applys_eq_init
def	0	P	coq-LibTactics-P_3a_112
def	0	Q	coq-LibTactics-Q_3a_113
ref	0	P	#coq-LibTactics-P_3a_112
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Q	#coq-LibTactics-Q_3a_113
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-LibTactics-Q_3a_113
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-LibTactics-P_3a_112
def	0	applys_eq_step_dep	coq-LibTactics-applys_eq_step_dep
def	0	B	coq-LibTactics-B_3a_114
def	0	P	coq-LibTactics-P_3a_116
def	0	Q	coq-LibTactics-Q_3a_117
def	0	A	coq-LibTactics-A_3a_115
ref	0	A	#coq-LibTactics-A_3a_115
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	B	#coq-LibTactics-B_3a_114
def	0	T	coq-LibTactics-T_3a_118
ref	0	P	#coq-LibTactics-P_3a_116
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Q	#coq-LibTactics-Q_3a_117
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-LibTactics-P_3a_116
ref	0	T	#coq-LibTactics-T_3a_118
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Q	#coq-LibTactics-Q_3a_117
ref	0	T	#coq-LibTactics-T_3a_118
def	0	applys_eq_step	coq-LibTactics-applys_eq_step
def	0	A	coq-LibTactics-A_3a_119
def	0	B	coq-LibTactics-B_3a_120
def	0	P	coq-LibTactics-P_3a_121
def	0	Q	coq-LibTactics-Q_3a_122
ref	0	A	#coq-LibTactics-A_3a_119
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	B	#coq-LibTactics-B_3a_120
def	0	x	coq-LibTactics-x_3a_123
def	0	y	coq-LibTactics-y_3a_124
ref	0	P	#coq-LibTactics-P_3a_121
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Q	#coq-LibTactics-Q_3a_122
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x	#coq-LibTactics-x_3a_123
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y	#coq-LibTactics-y_3a_124
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-LibTactics-P_3a_121
ref	0	x	#coq-LibTactics-x_3a_123
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Q	#coq-LibTactics-Q_3a_122
ref	0	y	#coq-LibTactics-y_3a_124
ref	0	applys_eq_step	#coq-LibTactics-applys_eq_step
ref	0	applys_eq_step_dep	#coq-LibTactics-applys_eq_step_dep
ref	0	applys_eq_init	#coq-LibTactics-applys_eq_init
"#

/-- Links of the Coq block `(links := 39)`. -/
def b39 : String := r#"
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x_x
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x_x_x
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x_x_x_x
"#

/-- Links of the Coq block `(links := 40)`. -/
def b40 : String := r#"
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
"#

/-- Links of the Coq block `(links := 41)`. -/
def b41 : String := r#"
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
"#

/-- Links of the Coq block `(links := 42)`. -/
def b42 : String := r#"
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	2	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
"#

/-- Links of the Coq block `(links := 43)`. -/
def b43 : String := r#"
ref	1	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	1	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 44)`. -/
def b44 : String := r#"
ref	0	List.list	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#list
ref	0	Boxer	#coq-LibTactics-Boxer
"#

/-- Links of the Coq block `(links := 45)`. -/
def b45 : String := r#"
ref	1	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	1	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	1	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	1	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 46)`. -/
def b46 : String := r#"
ref	2	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	2	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 47)`. -/
def b47 : String := r#"
ref	2	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	2	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 48)`. -/
def b48 : String := r#"
ref	1	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	1	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	1	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 49)`. -/
def b49 : String := r#"
ref	3	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 50)`. -/
def b50 : String := r#"
def	0	"	coq-LibTactics-_3a__3a__3a__27_nosimpl_27__x
ref	0	tt	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#tt
ref	0	tt	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#tt
"#

/-- Links of the Coq block `(links := 51)`. -/
def b51 : String := r#"
ref	1	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 52)`. -/
def b52 : String := r#"
ref	1	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 53)`. -/
def b53 : String := r#"
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 54)`. -/
def b54 : String := r#"
ref	0	ProofIrrelevance	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Logic.ProofIrrelevance.html#
"#

/-- Links of the Coq block `(links := 55)`. -/
def b55 : String := r#"
ref	0	proof_irrelevance	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Logic.ProofIrrelevance.html#proof_irrelevance
"#

/-- Links of the Coq block `(links := 56)`. -/
def b56 : String := r#"
def	0	FuncEq	coq-LibTactics-FuncEq
def	0	A₁	coq-LibTactics-FuncEq_2e_A1
def	0	A₂	coq-LibTactics-FuncEq_2e_A2
def	0	A₃	coq-LibTactics-FuncEq_2e_A3
def	0	A₄	coq-LibTactics-FuncEq_2e_A4
def	0	A₅	coq-LibTactics-FuncEq_2e_A5
def	0	A₆	coq-LibTactics-FuncEq_2e_A6
def	0	A₇	coq-LibTactics-FuncEq_2e_A7
def	0	B	coq-LibTactics-FuncEq_2e_B
def	0	args_eq_1	coq-LibTactics-args_eq_1
def	0	f	coq-LibTactics-f_3a_141
ref	0	A₁	#coq-LibTactics-FuncEq_2e_A1
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	B	#coq-LibTactics-FuncEq_2e_B
def	0	x₁	coq-LibTactics-x1_3a_142
def	0	y₁	coq-LibTactics-y1_3a_143
ref	0	x₁	#coq-LibTactics-x1_3a_142
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y₁	#coq-LibTactics-y1_3a_143
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	f	#coq-LibTactics-f_3a_141
ref	0	x₁	#coq-LibTactics-x1_3a_142
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	f	#coq-LibTactics-f_3a_141
ref	0	y₁	#coq-LibTactics-y1_3a_143
def	0	args_eq_2	coq-LibTactics-args_eq_2
def	0	f	coq-LibTactics-f_3a_144
ref	0	A₁	#coq-LibTactics-FuncEq_2e_A1
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	A₂	#coq-LibTactics-FuncEq_2e_A2
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	B	#coq-LibTactics-FuncEq_2e_B
def	0	x₁	coq-LibTactics-x1_3a_145
def	0	y₁	coq-LibTactics-y1_3a_146
def	0	x₂	coq-LibTactics-x2_3a_147
def	0	y₂	coq-LibTactics-y2_3a_148
ref	0	x₁	#coq-LibTactics-x1_3a_145
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y₁	#coq-LibTactics-y1_3a_146
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x₂	#coq-LibTactics-x2_3a_147
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y₂	#coq-LibTactics-y2_3a_148
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	f	#coq-LibTactics-f_3a_144
ref	0	x₁	#coq-LibTactics-x1_3a_145
ref	0	x₂	#coq-LibTactics-x2_3a_147
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	f	#coq-LibTactics-f_3a_144
ref	0	y₁	#coq-LibTactics-y1_3a_146
ref	0	y₂	#coq-LibTactics-y2_3a_148
def	0	args_eq_3	coq-LibTactics-args_eq_3
def	0	f	coq-LibTactics-f_3a_149
ref	0	A₁	#coq-LibTactics-FuncEq_2e_A1
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	A₂	#coq-LibTactics-FuncEq_2e_A2
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	A₃	#coq-LibTactics-FuncEq_2e_A3
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	B	#coq-LibTactics-FuncEq_2e_B
def	0	x₁	coq-LibTactics-x1_3a_150
def	0	y₁	coq-LibTactics-y1_3a_151
def	0	x₂	coq-LibTactics-x2_3a_152
def	0	y₂	coq-LibTactics-y2_3a_153
def	0	x₃	coq-LibTactics-x3_3a_154
def	0	y₃	coq-LibTactics-y3_3a_155
ref	0	x₁	#coq-LibTactics-x1_3a_150
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y₁	#coq-LibTactics-y1_3a_151
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x₂	#coq-LibTactics-x2_3a_152
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y₂	#coq-LibTactics-y2_3a_153
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x₃	#coq-LibTactics-x3_3a_154
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y₃	#coq-LibTactics-y3_3a_155
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	f	#coq-LibTactics-f_3a_149
ref	0	x₁	#coq-LibTactics-x1_3a_150
ref	0	x₂	#coq-LibTactics-x2_3a_152
ref	0	x₃	#coq-LibTactics-x3_3a_154
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	f	#coq-LibTactics-f_3a_149
ref	0	y₁	#coq-LibTactics-y1_3a_151
ref	0	y₂	#coq-LibTactics-y2_3a_153
ref	0	y₃	#coq-LibTactics-y3_3a_155
def	0	args_eq_4	coq-LibTactics-args_eq_4
def	0	f	coq-LibTactics-f_3a_156
ref	0	A₁	#coq-LibTactics-FuncEq_2e_A1
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	A₂	#coq-LibTactics-FuncEq_2e_A2
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	A₃	#coq-LibTactics-FuncEq_2e_A3
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	A₄	#coq-LibTactics-FuncEq_2e_A4
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	B	#coq-LibTactics-FuncEq_2e_B
def	0	x₁	coq-LibTactics-x1_3a_157
def	0	y₁	coq-LibTactics-y1_3a_158
def	0	x₂	coq-LibTactics-x2_3a_159
def	0	y₂	coq-LibTactics-y2_3a_160
def	0	x₃	coq-LibTactics-x3_3a_161
def	0	y₃	coq-LibTactics-y3_3a_162
def	0	x₄	coq-LibTactics-x4_3a_163
def	0	y₄	coq-LibTactics-y4_3a_164
ref	0	x₁	#coq-LibTactics-x1_3a_157
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y₁	#coq-LibTactics-y1_3a_158
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x₂	#coq-LibTactics-x2_3a_159
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y₂	#coq-LibTactics-y2_3a_160
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x₃	#coq-LibTactics-x3_3a_161
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y₃	#coq-LibTactics-y3_3a_162
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x₄	#coq-LibTactics-x4_3a_163
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y₄	#coq-LibTactics-y4_3a_164
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	f	#coq-LibTactics-f_3a_156
ref	0	x₁	#coq-LibTactics-x1_3a_157
ref	0	x₂	#coq-LibTactics-x2_3a_159
ref	0	x₃	#coq-LibTactics-x3_3a_161
ref	0	x₄	#coq-LibTactics-x4_3a_163
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	f	#coq-LibTactics-f_3a_156
ref	0	y₁	#coq-LibTactics-y1_3a_158
ref	0	y₂	#coq-LibTactics-y2_3a_160
ref	0	y₃	#coq-LibTactics-y3_3a_162
ref	0	y₄	#coq-LibTactics-y4_3a_164
def	0	args_eq_5	coq-LibTactics-args_eq_5
def	0	f	coq-LibTactics-f_3a_165
ref	0	A₁	#coq-LibTactics-FuncEq_2e_A1
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	A₂	#coq-LibTactics-FuncEq_2e_A2
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	A₃	#coq-LibTactics-FuncEq_2e_A3
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	A₄	#coq-LibTactics-FuncEq_2e_A4
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	A₅	#coq-LibTactics-FuncEq_2e_A5
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	B	#coq-LibTactics-FuncEq_2e_B
def	0	x₁	coq-LibTactics-x1_3a_166
def	0	y₁	coq-LibTactics-y1_3a_167
def	0	x₂	coq-LibTactics-x2_3a_168
def	0	y₂	coq-LibTactics-y2_3a_169
def	0	x₃	coq-LibTactics-x3_3a_170
def	0	y₃	coq-LibTactics-y3_3a_171
def	0	x₄	coq-LibTactics-x4_3a_172
def	0	y₄	coq-LibTactics-y4_3a_173
def	0	x₅	coq-LibTactics-x5_3a_174
def	0	y₅	coq-LibTactics-y5_3a_175
ref	0	x₁	#coq-LibTactics-x1_3a_166
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y₁	#coq-LibTactics-y1_3a_167
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x₂	#coq-LibTactics-x2_3a_168
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y₂	#coq-LibTactics-y2_3a_169
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x₃	#coq-LibTactics-x3_3a_170
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y₃	#coq-LibTactics-y3_3a_171
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x₄	#coq-LibTactics-x4_3a_172
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y₄	#coq-LibTactics-y4_3a_173
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x₅	#coq-LibTactics-x5_3a_174
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y₅	#coq-LibTactics-y5_3a_175
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	f	#coq-LibTactics-f_3a_165
ref	0	x₁	#coq-LibTactics-x1_3a_166
ref	0	x₂	#coq-LibTactics-x2_3a_168
ref	0	x₃	#coq-LibTactics-x3_3a_170
ref	0	x₄	#coq-LibTactics-x4_3a_172
ref	0	x₅	#coq-LibTactics-x5_3a_174
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	f	#coq-LibTactics-f_3a_165
ref	0	y₁	#coq-LibTactics-y1_3a_167
ref	0	y₂	#coq-LibTactics-y2_3a_169
ref	0	y₃	#coq-LibTactics-y3_3a_171
ref	0	y₄	#coq-LibTactics-y4_3a_173
ref	0	y₅	#coq-LibTactics-y5_3a_175
def	0	args_eq_6	coq-LibTactics-args_eq_6
def	0	f	coq-LibTactics-f_3a_176
ref	0	A₁	#coq-LibTactics-FuncEq_2e_A1
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	A₂	#coq-LibTactics-FuncEq_2e_A2
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	A₃	#coq-LibTactics-FuncEq_2e_A3
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	A₄	#coq-LibTactics-FuncEq_2e_A4
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	A₅	#coq-LibTactics-FuncEq_2e_A5
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	A₆	#coq-LibTactics-FuncEq_2e_A6
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	B	#coq-LibTactics-FuncEq_2e_B
def	0	x₁	coq-LibTactics-x1_3a_177
def	0	y₁	coq-LibTactics-y1_3a_178
def	0	x₂	coq-LibTactics-x2_3a_179
def	0	y₂	coq-LibTactics-y2_3a_180
def	0	x₃	coq-LibTactics-x3_3a_181
def	0	y₃	coq-LibTactics-y3_3a_182
def	0	x₄	coq-LibTactics-x4_3a_183
def	0	y₄	coq-LibTactics-y4_3a_184
def	0	x₅	coq-LibTactics-x5_3a_185
def	0	y₅	coq-LibTactics-y5_3a_186
def	0	x₆	coq-LibTactics-x6_3a_187
def	0	y₆	coq-LibTactics-y6_3a_188
ref	0	x₁	#coq-LibTactics-x1_3a_177
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y₁	#coq-LibTactics-y1_3a_178
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x₂	#coq-LibTactics-x2_3a_179
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y₂	#coq-LibTactics-y2_3a_180
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x₃	#coq-LibTactics-x3_3a_181
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y₃	#coq-LibTactics-y3_3a_182
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x₄	#coq-LibTactics-x4_3a_183
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y₄	#coq-LibTactics-y4_3a_184
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x₅	#coq-LibTactics-x5_3a_185
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y₅	#coq-LibTactics-y5_3a_186
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x₆	#coq-LibTactics-x6_3a_187
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y₆	#coq-LibTactics-y6_3a_188
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	f	#coq-LibTactics-f_3a_176
ref	0	x₁	#coq-LibTactics-x1_3a_177
ref	0	x₂	#coq-LibTactics-x2_3a_179
ref	0	x₃	#coq-LibTactics-x3_3a_181
ref	0	x₄	#coq-LibTactics-x4_3a_183
ref	0	x₅	#coq-LibTactics-x5_3a_185
ref	0	x₆	#coq-LibTactics-x6_3a_187
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	f	#coq-LibTactics-f_3a_176
ref	0	y₁	#coq-LibTactics-y1_3a_178
ref	0	y₂	#coq-LibTactics-y2_3a_180
ref	0	y₃	#coq-LibTactics-y3_3a_182
ref	0	y₄	#coq-LibTactics-y4_3a_184
ref	0	y₅	#coq-LibTactics-y5_3a_186
ref	0	y₆	#coq-LibTactics-y6_3a_188
def	0	args_eq_7	coq-LibTactics-args_eq_7
def	0	f	coq-LibTactics-f_3a_189
ref	0	A₁	#coq-LibTactics-FuncEq_2e_A1
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	A₂	#coq-LibTactics-FuncEq_2e_A2
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	A₃	#coq-LibTactics-FuncEq_2e_A3
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	A₄	#coq-LibTactics-FuncEq_2e_A4
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	A₅	#coq-LibTactics-FuncEq_2e_A5
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	A₆	#coq-LibTactics-FuncEq_2e_A6
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	A₇	#coq-LibTactics-FuncEq_2e_A7
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	B	#coq-LibTactics-FuncEq_2e_B
def	0	x₁	coq-LibTactics-x1_3a_190
def	0	y₁	coq-LibTactics-y1_3a_191
def	0	x₂	coq-LibTactics-x2_3a_192
def	0	y₂	coq-LibTactics-y2_3a_193
def	0	x₃	coq-LibTactics-x3_3a_194
def	0	y₃	coq-LibTactics-y3_3a_195
def	0	x₄	coq-LibTactics-x4_3a_196
def	0	y₄	coq-LibTactics-y4_3a_197
def	0	x₅	coq-LibTactics-x5_3a_198
def	0	y₅	coq-LibTactics-y5_3a_199
def	0	x₆	coq-LibTactics-x6_3a_200
def	0	y₆	coq-LibTactics-y6_3a_201
def	0	x₇	coq-LibTactics-x7_3a_202
def	0	y₇	coq-LibTactics-y7_3a_203
ref	0	x₁	#coq-LibTactics-x1_3a_190
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y₁	#coq-LibTactics-y1_3a_191
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x₂	#coq-LibTactics-x2_3a_192
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y₂	#coq-LibTactics-y2_3a_193
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x₃	#coq-LibTactics-x3_3a_194
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y₃	#coq-LibTactics-y3_3a_195
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x₄	#coq-LibTactics-x4_3a_196
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y₄	#coq-LibTactics-y4_3a_197
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x₅	#coq-LibTactics-x5_3a_198
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y₅	#coq-LibTactics-y5_3a_199
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x₆	#coq-LibTactics-x6_3a_200
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y₆	#coq-LibTactics-y6_3a_201
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x₇	#coq-LibTactics-x7_3a_202
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y₇	#coq-LibTactics-y7_3a_203
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	f	#coq-LibTactics-f_3a_189
ref	0	x₁	#coq-LibTactics-x1_3a_190
ref	0	x₂	#coq-LibTactics-x2_3a_192
ref	0	x₃	#coq-LibTactics-x3_3a_194
ref	0	x₄	#coq-LibTactics-x4_3a_196
ref	0	x₅	#coq-LibTactics-x5_3a_198
ref	0	x₆	#coq-LibTactics-x6_3a_200
ref	0	x₇	#coq-LibTactics-x7_3a_202
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	f	#coq-LibTactics-f_3a_189
ref	0	y₁	#coq-LibTactics-y1_3a_191
ref	0	y₂	#coq-LibTactics-y2_3a_193
ref	0	y₃	#coq-LibTactics-y3_3a_195
ref	0	y₄	#coq-LibTactics-y4_3a_197
ref	0	y₅	#coq-LibTactics-y5_3a_199
ref	0	y₆	#coq-LibTactics-y6_3a_201
ref	0	y₇	#coq-LibTactics-y7_3a_203
ref	0	FuncEq	#coq-LibTactics-FuncEq
"#

/-- Links of the Coq block `(links := 57)`. -/
def b57 : String := r#"
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	args_eq_2	#coq-LibTactics-args_eq_2
ref	0	args_eq_1	#coq-LibTactics-args_eq_1
ref	0	args_eq_2	#coq-LibTactics-args_eq_2
ref	0	args_eq_3	#coq-LibTactics-args_eq_3
ref	0	args_eq_4	#coq-LibTactics-args_eq_4
ref	0	args_eq_5	#coq-LibTactics-args_eq_5
ref	0	args_eq_6	#coq-LibTactics-args_eq_6
ref	0	args_eq_7	#coq-LibTactics-args_eq_7
"#

/-- Links of the Coq block `(links := 58)`. -/
def b58 : String := r#"
ref	0	proof_irrelevance	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Logic.ProofIrrelevance.html#proof_irrelevance
"#

/-- Links of the Coq block `(links := 59)`. -/
def b59 : String := r#"
ref	0	ltac_mark	#coq-LibTactics-ltac_mark
"#

/-- Links of the Coq block `(links := 60)`. -/
def b60 : String := r#"
def	0	inj_pair2	coq-LibTactics-inj_pair2
def	0	U	coq-LibTactics-U_3a_204
def	0	P	coq-LibTactics-P_3a_205
ref	0	U	#coq-LibTactics-U_3a_204
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	p	coq-LibTactics-p_3a_206
ref	0	U	#coq-LibTactics-U_3a_204
def	0	x	coq-LibTactics-x_3a_207
def	0	y	coq-LibTactics-y_3a_208
ref	0	P	#coq-LibTactics-P_3a_205
ref	0	p	#coq-LibTactics-p_3a_206
ref	0	existT	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#existT
ref	0	P	#coq-LibTactics-P_3a_205
ref	0	p	#coq-LibTactics-p_3a_206
ref	0	x	#coq-LibTactics-x_3a_207
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	existT	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#existT
ref	0	P	#coq-LibTactics-P_3a_205
ref	0	p	#coq-LibTactics-p_3a_206
ref	0	y	#coq-LibTactics-y_3a_208
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x	#coq-LibTactics-x_3a_207
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y	#coq-LibTactics-y_3a_208
ref	0	ltac_Mark	#coq-LibTactics-ltac_Mark
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	existT	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#existT
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	existT	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#existT
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	inj_pair2	#coq-LibTactics-inj_pair2
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	ltac_mark	#coq-LibTactics-ltac_mark
ref	0	eq'	#coq-LibTactics-eq_27_
"#

/-- Links of the Coq block `(links := 61)`. -/
def b61 : String := r#"
ref	0	ltac_Mark	#coq-LibTactics-ltac_Mark
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	existT	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#existT
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	existT	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#existT
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	inj_pair2	#coq-LibTactics-inj_pair2
ref	0	ltac_mark	#coq-LibTactics-ltac_mark
ref	0	ltac_mark	#coq-LibTactics-ltac_mark
ref	0	ltac_to_generalize	#coq-LibTactics-ltac_to_generalize
ref	0	eq'	#coq-LibTactics-eq_27_
"#

/-- Links of the Coq block `(links := 62)`. -/
def b62 : String := r#"
ref	0	ltac_Mark	#coq-LibTactics-ltac_Mark
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	ltac_mark	#coq-LibTactics-ltac_mark
"#

/-- Links of the Coq block `(links := 63)`. -/
def b63 : String := r#"
ref	0	{	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#87727981cdc1579fef00b9d9c1d3b9da
ref	0	}+{	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#87727981cdc1579fef00b9d9c1d3b9da
ref	0	}	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#87727981cdc1579fef00b9d9c1d3b9da
"#

/-- Links of the Coq block `(links := 64)`. -/
def b64 : String := r#"
ref	0	{	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#87727981cdc1579fef00b9d9c1d3b9da
ref	0	}+{	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#87727981cdc1579fef00b9d9c1d3b9da
ref	0	}	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#87727981cdc1579fef00b9d9c1d3b9da
"#

/-- Links of the Coq block `(links := 65)`. -/
def b65 : String := r#"
ref	0	{	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#87727981cdc1579fef00b9d9c1d3b9da
ref	0	}+{	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#87727981cdc1579fef00b9d9c1d3b9da
ref	0	}	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#87727981cdc1579fef00b9d9c1d3b9da
"#

/-- Links of the Coq block `(links := 66)`. -/
def b66 : String := r#"
ref	0	Equality	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Program.Equality.html#
ref	0	eq'	#coq-LibTactics-eq_27_
"#

/-- Links of the Coq block `(links := 67)`. -/
def b67 : String := r#"
ref	0	well_founded_ind	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Wf.html#well_founded_ind
ref	0	well_founded_ind	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Wf.html#well_founded_ind
ref	0	well_founded_ind	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Wf.html#well_founded_ind
ref	0	well_founded_ind	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Wf.html#well_founded_ind
ref	0	well_founded_ind	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Wf.html#well_founded_ind
"#

/-- Links of the Coq block `(links := 68)`. -/
def b68 : String := r#"
ref	0	Compare_dec	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.Compare_dec.html#
ref	0	Lia	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.micromega.Lia.html#
def	0	induct_height_max2	coq-LibTactics-induct_height_max2
def	0	n₁	coq-LibTactics-n1_3a_211
def	0	n₂	coq-LibTactics-n2_3a_212
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	n	coq-LibTactics-n_3a_213
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	n₁	#coq-LibTactics-n1_3a_211
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	n	#coq-LibTactics-n_3a_213
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	n₂	#coq-LibTactics-n2_3a_212
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	n	#coq-LibTactics-n_3a_213
ref	0	lt_dec	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.Compare_dec.html#lt_dec
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	induct_height_max2	#coq-LibTactics-induct_height_max2
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
"#

/-- Links of the Coq block `(links := 69)`. -/
def b69 : String := r#"
def	0	COIND	coq-LibTactics-COIND
def	0	P	coq-LibTactics-P_3a_214
ref	0	P	#coq-LibTactics-P_3a_214
ref	0	COIND	#coq-LibTactics-COIND
"#

/-- Links of the Coq block `(links := 70)`. -/
def b70 : String := r#"
ref	0	COIND	#coq-LibTactics-COIND
"#

/-- Links of the Coq block `(links := 71)`. -/
def b71 : String := r#"
def	0	iff_intro_swap	coq-LibTactics-iff_intro_swap
def	0	P	coq-LibTactics-P_3a_215
def	0	Q	coq-LibTactics-Q_3a_216
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-LibTactics-Q_3a_216
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-LibTactics-P_3a_215
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-LibTactics-P_3a_215
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-LibTactics-Q_3a_216
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-LibTactics-P_3a_215
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	Q	#coq-LibTactics-Q_3a_216
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	iff_intro_swap	#coq-LibTactics-iff_intro_swap
"#

/-- Links of the Coq block `(links := 72)`. -/
def b72 : String := r#"
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
"#

/-- Links of the Coq block `(links := 73)`. -/
def b73 : String := r#"
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
"#

/-- Links of the Coq block `(links := 74)`. -/
def b74 : String := r#"
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
"#

/-- Links of the Coq block `(links := 75)`. -/
def b75 : String := r#"
ref	0	ltac_wild	#coq-LibTactics-ltac_wild
ref	0	ltac_wilds	#coq-LibTactics-ltac_wilds
"#

/-- Links of the Coq block `(links := 76)`. -/
def b76 : String := r#"
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	def_with_exists	coq-LibTactics-def_with_exists
def	0	n	coq-LibTactics-n_3a_217
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	x	coq-LibTactics-x_3a_218
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	x	#coq-LibTactics-x_3a_218
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-LibTactics-n_3a_217
"#

/-- Links of the Coq block `(links := 77)`. -/
def b77 : String := r#"
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	varname	coq-LibTactics-varname_3a_219
ref	0	),	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	varname	coq-LibTactics-varname_3a_221
ref	0	),	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
"#

/-- Links of the Coq block `(links := 78)`. -/
def b78 : String := r#"
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
"#

/-- Links of the Coq block `(links := 79)`. -/
def b79 : String := r#"
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x_x
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x_x_x
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x_x_x_x
"#

/-- Links of the Coq block `(links := 80)`. -/
def b80 : String := r#"
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x_x
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x_x_x
ref	0	>>	#coq-LibTactics-_3a__3a_ltac_scope_3a__27__3e__3e__27__x_x_x_x_x
"#

/-- Links of the Coq block `(links := 81)`. -/
def b81 : String := r#"
def	0	ltac_something	coq-LibTactics-ltac_something
def	0	P	coq-LibTactics-P_3a_223
def	0	e	coq-LibTactics-e_3a_224
ref	0	P	#coq-LibTactics-P_3a_223
ref	0	e	#coq-LibTactics-e_3a_224
def	0	"	coq-LibTactics-_3a__3a__3a__27_Something_27_
ref	0	ltac_something	#coq-LibTactics-ltac_something
def	0	ltac_something_eq	coq-LibTactics-ltac_something_eq
def	0	e	coq-LibTactics-e_3a_225
ref	0	e	#coq-LibTactics-e_3a_225
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	ltac_something	#coq-LibTactics-ltac_something
ref	0	e	#coq-LibTactics-e_3a_225
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	ltac_something_hide	coq-LibTactics-ltac_something_hide
def	0	e	coq-LibTactics-e_3a_226
ref	0	e	#coq-LibTactics-e_3a_226
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	ltac_something	#coq-LibTactics-ltac_something
ref	0	e	#coq-LibTactics-e_3a_226
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	ltac_something_show	coq-LibTactics-ltac_something_show
def	0	e	coq-LibTactics-e_3a_227
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	ltac_something	#coq-LibTactics-ltac_something
ref	0	e	#coq-LibTactics-e_3a_227
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	e	#coq-LibTactics-e_3a_227
"#

/-- Links of the Coq block `(links := 82)`. -/
def b82 : String := r#"
ref	0	ltac_something	#coq-LibTactics-ltac_something
ref	0	ltac_something	#coq-LibTactics-ltac_something
"#

/-- Links of the Coq block `(links := 83)`. -/
def b83 : String := r#"
ref	0	ltac_something	#coq-LibTactics-ltac_something
ref	0	ltac_something	#coq-LibTactics-ltac_something
ref	0	ltac_something	#coq-LibTactics-ltac_something
"#

/-- Links of the Coq block `(links := 84)`. -/
def b84 : String := r#"
ref	0	ltac_something	#coq-LibTactics-ltac_something
ref	0	ltac_something	#coq-LibTactics-ltac_something
ref	0	ltac_something	#coq-LibTactics-ltac_something
ref	0	ltac_something	#coq-LibTactics-ltac_something
"#

/-- Links of the Coq block `(links := 85)`. -/
def b85 : String := r#"
ref	0	ltac_something_show	#coq-LibTactics-ltac_something_show
ref	0	ltac_something_hide	#coq-LibTactics-ltac_something_hide
"#

/-- Links of the Coq block `(links := 86)`. -/
def b86 : String := r#"
ref	0	ltac_something	#coq-LibTactics-ltac_something
ref	0	ltac_something	#coq-LibTactics-ltac_something
"#

/-- Links of the Coq block `(links := 87)`. -/
def b87 : String := r#"
ref	0	ltac_something	#coq-LibTactics-ltac_something
"#

/-- Links of the Coq block `(links := 88)`. -/
def b88 : String := r#"
ref	0	ltac_something	#coq-LibTactics-ltac_something
ref	0	ltac_something	#coq-LibTactics-ltac_something
ref	0	ltac_something	#coq-LibTactics-ltac_something
ref	0	ltac_something	#coq-LibTactics-ltac_something
ref	0	ltac_something	#coq-LibTactics-ltac_something
ref	0	ltac_something	#coq-LibTactics-ltac_something
"#

/-- Links of the Coq block `(links := 89)`. -/
def b89 : String := r#"
ref	0	ltac_mark	#coq-LibTactics-ltac_mark
"#

/-- Links of the Coq block `(links := 90)`. -/
def b90 : String := r#"
ref	0	ltac_mark	#coq-LibTactics-ltac_mark
def	0	demo_clears_all_and_clears_but	coq-LibTactics-demo_clears_all_and_clears_but
def	0	x	coq-LibTactics-x_3a_228
def	0	y	coq-LibTactics-y_3a_229
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	y	#coq-LibTactics-y_3a_229
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x	#coq-LibTactics-x_3a_228
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	x	#coq-LibTactics-x_3a_228
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x	#coq-LibTactics-x_3a_228
ref	0	≥	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#73030c22bc0b1fa771c65aa5414c65f9
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x	#coq-LibTactics-x_3a_228
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	True	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#True
"#

/-- Links of the Coq block `(links := 91)`. -/
def b91 : String := r#"
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
"#

/-- Links of the Coq block `(links := 92)`. -/
def b92 : String := r#"
def	0	skip_axiom	coq-LibTactics-skip_axiom
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
ref	0	skip_axiom	#coq-LibTactics-skip_axiom
"#

/-- Links of the Coq block `(links := 93)`. -/
def b93 : String := r#"
def	0	ltac_goal_to_discard	coq-LibTactics-ltac_goal_to_discard
def	0	ltac_goal_to_discard_intro	coq-LibTactics-ltac_goal_to_discard_intro
ref	0	ltac_goal_to_discard_intro	#coq-LibTactics-ltac_goal_to_discard_intro
ref	0	ltac_goal_to_discard	#coq-LibTactics-ltac_goal_to_discard
"#

/-- Links of the Coq block `(links := 94)`. -/
def b94 : String := r#"
def	0	LibTacticsCompatibility	coq-LibTactics-LibTacticsCompatibility
ref	0	LibTacticsCompatibility	#coq-LibTactics-LibTacticsCompatibility
"#

end PLF.LibTactics.CoqLinks

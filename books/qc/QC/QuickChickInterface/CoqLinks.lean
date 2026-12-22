/-!
The identifier links of the Coq blocks of `QC.QuickChickInterface`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace QC.QuickChickInterface.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	ZArith	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.ZArith.html#
ref	0	Strings.Ascii	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.Ascii.html#
ref	0	Strings.String	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	QuickChickSig	coq-QuickChickInterface-QuickChickSig
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	showNat	coq-QuickChickInterface-QuickChickSig_2e_showNat
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	showBool	coq-QuickChickInterface-QuickChickSig_2e_showBool
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
def	0	showZ	coq-QuickChickInterface-QuickChickSig_2e_showZ
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
def	0	showString	coq-QuickChickInterface-QuickChickSig_2e_showString
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
def	0	showList	coq-QuickChickInterface-QuickChickSig_2e_showList
def	0	A	coq-QuickChickInterface-A_3a_1
def	0	Show	coq-QuickChickInterface-H_3a_2
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	A	#coq-QuickChickInterface-A_3a_1
def	0	showPair	coq-QuickChickInterface-QuickChickSig_2e_showPair
def	0	A	coq-QuickChickInterface-A_3a_3
def	0	B	coq-QuickChickInterface-B_3a_4
def	0	Show	coq-QuickChickInterface-H_3a_5
def	0	Show	coq-QuickChickInterface-H0_3a_6
ref	0	A	#coq-QuickChickInterface-A_3a_3
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	B	#coq-QuickChickInterface-B_3a_4
def	0	showOpt	coq-QuickChickInterface-QuickChickSig_2e_showOpt
def	0	A	coq-QuickChickInterface-A_3a_7
def	0	Show	coq-QuickChickInterface-H_3a_8
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	A	#coq-QuickChickInterface-A_3a_7
def	0	showEx	coq-QuickChickInterface-QuickChickSig_2e_showEx
def	0	A	coq-QuickChickInterface-A_3a_9
def	0	Show	coq-QuickChickInterface-H_3a_10
def	0	P	coq-QuickChickInterface-P_3a_11
ref	0	{	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#6556914db359db999889decec6a4a562
def	0	x	coq-QuickChickInterface-x_3a_12
ref	0	:	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#6556914db359db999889decec6a4a562
ref	0	A	#coq-QuickChickInterface-A_3a_9
ref	0	|	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#6556914db359db999889decec6a4a562
ref	0	P	#coq-QuickChickInterface-P_3a_11
ref	0	x	#coq-QuickChickInterface-x_3a_12
ref	0	}	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#6556914db359db999889decec6a4a562
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	nl	coq-QuickChickInterface-QuickChickSig_2e_nl
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	String	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#String
ref	0	ascii_of_nat	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.Ascii.html#ascii_of_nat
ref	0	EmptyString	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#EmptyString
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	RandomSeed	coq-QuickChickInterface-QuickChickSig_2e_RandomSeed
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	G	coq-QuickChickInterface-QuickChickSig_2e_G
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	run	coq-QuickChickInterface-QuickChickSig_2e_run
def	0	A	coq-QuickChickInterface-A_3a_17
ref	0	G	#coq-QuickChickInterface-QuickChickSig_2e_G
ref	0	A	#coq-QuickChickInterface-A_3a_17
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	RandomSeed	#coq-QuickChickInterface-QuickChickSig_2e_RandomSeed
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	A	#coq-QuickChickInterface-A_3a_17
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	semGen	coq-QuickChickInterface-QuickChickSig_2e_semGen
def	0	A	coq-QuickChickInterface-A_3a_20
def	0	g	coq-QuickChickInterface-g_3a_21
ref	0	G	#coq-QuickChickInterface-QuickChickSig_2e_G
ref	0	A	#coq-QuickChickInterface-A_3a_20
ref	0	A	#coq-QuickChickInterface-A_3a_20
def	0	semGenSize	coq-QuickChickInterface-QuickChickSig_2e_semGenSize
def	0	A	coq-QuickChickInterface-A_3a_24
def	0	g	coq-QuickChickInterface-g_3a_25
ref	0	G	#coq-QuickChickInterface-QuickChickSig_2e_G
ref	0	A	#coq-QuickChickInterface-A_3a_24
def	0	size	coq-QuickChickInterface-size_3a_26
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	A	#coq-QuickChickInterface-A_3a_24
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	Monad_G	coq-QuickChickInterface-QuickChickSig_2e_Monad_G
ref	0	G	#coq-QuickChickInterface-QuickChickSig_2e_G
def	0	Functor_G	coq-QuickChickInterface-QuickChickSig_2e_Functor_G
ref	0	G	#coq-QuickChickInterface-QuickChickSig_2e_G
def	0	Applicative_G	coq-QuickChickInterface-QuickChickSig_2e_Applicative_G
ref	0	G	#coq-QuickChickInterface-QuickChickSig_2e_G
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	bindGenOpt	coq-QuickChickInterface-QuickChickSig_2e_bindGenOpt
def	0	A	coq-QuickChickInterface-A_3a_29
def	0	B	coq-QuickChickInterface-B_3a_30
ref	0	G	#coq-QuickChickInterface-QuickChickSig_2e_G
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	A	#coq-QuickChickInterface-A_3a_29
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	A	#coq-QuickChickInterface-A_3a_29
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	G	#coq-QuickChickInterface-QuickChickSig_2e_G
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	B	#coq-QuickChickInterface-B_3a_30
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	G	#coq-QuickChickInterface-QuickChickSig_2e_G
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	B	#coq-QuickChickInterface-B_3a_30
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
def	0	listOf	coq-QuickChickInterface-QuickChickSig_2e_listOf
def	0	A	coq-QuickChickInterface-A_3a_33
ref	0	G	#coq-QuickChickInterface-QuickChickSig_2e_G
ref	0	A	#coq-QuickChickInterface-A_3a_33
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	G	#coq-QuickChickInterface-QuickChickSig_2e_G
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	A	#coq-QuickChickInterface-A_3a_33
def	0	vectorOf	coq-QuickChickInterface-QuickChickSig_2e_vectorOf
def	0	A	coq-QuickChickInterface-A_3a_36
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	G	#coq-QuickChickInterface-QuickChickSig_2e_G
ref	0	A	#coq-QuickChickInterface-A_3a_36
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	G	#coq-QuickChickInterface-QuickChickSig_2e_G
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	A	#coq-QuickChickInterface-A_3a_36
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	elems_	coq-QuickChickInterface-QuickChickSig_2e_elems_
def	0	A	coq-QuickChickInterface-A_3a_39
ref	0	A	#coq-QuickChickInterface-A_3a_39
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	A	#coq-QuickChickInterface-A_3a_39
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	G	#coq-QuickChickInterface-QuickChickSig_2e_G
ref	0	A	#coq-QuickChickInterface-A_3a_39
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	oneOf_	coq-QuickChickInterface-QuickChickSig_2e_oneOf_
def	0	A	coq-QuickChickInterface-A_3a_42
ref	0	G	#coq-QuickChickInterface-QuickChickSig_2e_G
ref	0	A	#coq-QuickChickInterface-A_3a_42
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	G	#coq-QuickChickInterface-QuickChickSig_2e_G
ref	0	A	#coq-QuickChickInterface-A_3a_42
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	G	#coq-QuickChickInterface-QuickChickSig_2e_G
ref	0	A	#coq-QuickChickInterface-A_3a_42
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
def	0	freq_	coq-QuickChickInterface-QuickChickSig_2e_freq_
def	0	A	coq-QuickChickInterface-A_3a_45
ref	0	G	#coq-QuickChickInterface-QuickChickSig_2e_G
ref	0	A	#coq-QuickChickInterface-A_3a_45
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	G	#coq-QuickChickInterface-QuickChickSig_2e_G
ref	0	A	#coq-QuickChickInterface-A_3a_45
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	G	#coq-QuickChickInterface-QuickChickSig_2e_G
ref	0	A	#coq-QuickChickInterface-A_3a_45
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
def	0	backtrack	coq-QuickChickInterface-QuickChickSig_2e_backtrack
def	0	A	coq-QuickChickInterface-A_3a_48
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	G	#coq-QuickChickInterface-QuickChickSig_2e_G
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	A	#coq-QuickChickInterface-A_3a_48
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	G	#coq-QuickChickInterface-QuickChickSig_2e_G
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	A	#coq-QuickChickInterface-A_3a_48
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
def	0	sized	coq-QuickChickInterface-QuickChickSig_2e_sized
def	0	A	coq-QuickChickInterface-A_3a_51
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	G	#coq-QuickChickInterface-QuickChickSig_2e_G
ref	0	A	#coq-QuickChickInterface-A_3a_51
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	G	#coq-QuickChickInterface-QuickChickSig_2e_G
ref	0	A	#coq-QuickChickInterface-A_3a_51
def	0	resize	coq-QuickChickInterface-QuickChickSig_2e_resize
def	0	A	coq-QuickChickInterface-A_3a_54
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	G	#coq-QuickChickInterface-QuickChickSig_2e_G
ref	0	A	#coq-QuickChickInterface-A_3a_54
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	G	#coq-QuickChickInterface-QuickChickSig_2e_G
ref	0	A	#coq-QuickChickInterface-A_3a_54
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
def	0	suchThatMaybe	coq-QuickChickInterface-QuickChickSig_2e_suchThatMaybe
def	0	A	coq-QuickChickInterface-A_3a_57
ref	0	G	#coq-QuickChickInterface-QuickChickSig_2e_G
ref	0	A	#coq-QuickChickInterface-A_3a_57
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	A	#coq-QuickChickInterface-A_3a_57
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	G	#coq-QuickChickInterface-QuickChickSig_2e_G
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	A	#coq-QuickChickInterface-A_3a_57
def	0	suchThatMaybeOpt	coq-QuickChickInterface-QuickChickSig_2e_suchThatMaybeOpt
def	0	A	coq-QuickChickInterface-A_3a_60
ref	0	G	#coq-QuickChickInterface-QuickChickSig_2e_G
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	A	#coq-QuickChickInterface-A_3a_60
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	A	#coq-QuickChickInterface-A_3a_60
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	G	#coq-QuickChickInterface-QuickChickSig_2e_G
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	A	#coq-QuickChickInterface-A_3a_60
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
def	0	QcDefaultNotation	coq-QuickChickInterface-QuickChickSig_2e_QcDefaultNotation
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
def	0	"	coq-QuickChickInterface-45dc810d3a632c9c520fc8d247fe0def
ref	0	elems_	#coq-QuickChickInterface-QuickChickSig_2e_elems_
ref	0	cons	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#cons
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
def	0	"	coq-QuickChickInterface-63a5813816f99ed5f59432eacfde1404
ref	0	elems_	#coq-QuickChickInterface-QuickChickSig_2e_elems_
ref	0	cons	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#cons
ref	0	cons	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#cons
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
def	0	"	coq-QuickChickInterface-19d1e9d12ceb01fad5361e51464e78e2
ref	0	elems_	#coq-QuickChickInterface-QuickChickSig_2e_elems_
ref	0	cons	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#cons
ref	0	cons	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#cons
ref	0	cons	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#cons
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
def	0	"	coq-QuickChickInterface-630aef564019e6cfd4c585671d70cfbe
ref	0	oneOf_	#coq-QuickChickInterface-QuickChickSig_2e_oneOf_
ref	0	cons	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#cons
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
def	0	"	coq-QuickChickInterface-4b349f56ccce313f6dd693e7e3f192a7
ref	0	oneOf_	#coq-QuickChickInterface-QuickChickSig_2e_oneOf_
ref	0	cons	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#cons
ref	0	cons	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#cons
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
def	0	"	coq-QuickChickInterface-4a14b111139e4c73c8f01c6e12d719a1
ref	0	oneOf_	#coq-QuickChickInterface-QuickChickSig_2e_oneOf_
ref	0	cons	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#cons
ref	0	cons	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#cons
ref	0	cons	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#cons
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
def	0	"	coq-QuickChickInterface-0c15d15f03c89d0948f8f889f06056a1
ref	0	freq_	#coq-QuickChickInterface-QuickChickSig_2e_freq_
ref	0	cons	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#cons
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
def	0	"	coq-QuickChickInterface-b8f836e74a5d4f120b90bd22536011fb
ref	0	freq_	#coq-QuickChickInterface-QuickChickSig_2e_freq_
ref	0	cons	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#cons
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	cons	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#cons
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
def	0	"	coq-QuickChickInterface-53627a845dd2c422e5876e1834d7ee3e
ref	0	freq_	#coq-QuickChickInterface-QuickChickSig_2e_freq_
ref	0	cons	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#cons
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	cons	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#cons
ref	0	cons	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#cons
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	QcDefaultNotation	#coq-QuickChickInterface-QuickChickSig_2e_QcDefaultNotation
"#

/-- Links of the Coq block `(links := 22)`. -/
def b22 : String := r#"
def	0	ChooseNat	coq-QuickChickInterface-QuickChickSig_2e_ChooseNat
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	Nat.le	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#Nat.le
def	0	ChooseZ	coq-QuickChickInterface-QuickChickSig_2e_ChooseZ
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
ref	0	Z.le	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z.le
"#

/-- Links of the Coq block `(links := 23)`. -/
def b23 : String := r#"
def	0	choose	coq-QuickChickInterface-QuickChickSig_2e_choose
def	0	A	coq-QuickChickInterface-A_3a_63
def	0	le	coq-QuickChickInterface-le_3a_64
def	0	ChoosableFromInterval	coq-QuickChickInterface-H_3a_65
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	A	#coq-QuickChickInterface-A_3a_63
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	A	#coq-QuickChickInterface-A_3a_63
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	G	#coq-QuickChickInterface-QuickChickSig_2e_G
ref	0	A	#coq-QuickChickInterface-A_3a_63
"#

/-- Links of the Coq block `(links := 24)`. -/
def b24 : String := r#"
def	0	GenOfGenSized	coq-QuickChickInterface-QuickChickSig_2e_GenOfGenSized
def	0	A	coq-QuickChickInterface-A_3a_68
def	0	GenSized	coq-QuickChickInterface-H_3a_69
ref	1	A	#coq-QuickChickInterface-A_3a_68
"#

/-- Links of the Coq block `(links := 25)`. -/
def b25 : String := r#"
def	0	genBoolSized	coq-QuickChickInterface-QuickChickSig_2e_genBoolSized
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
def	0	genNatSized	coq-QuickChickInterface-QuickChickSig_2e_genNatSized
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	genZSized	coq-QuickChickInterface-QuickChickSig_2e_genZSized
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
def	0	genListSized	coq-QuickChickInterface-QuickChickSig_2e_genListSized
def	0	A	coq-QuickChickInterface-A_3a_70
def	0	GenSized	coq-QuickChickInterface-H_3a_71
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	A	#coq-QuickChickInterface-A_3a_70
def	0	genList	coq-QuickChickInterface-QuickChickSig_2e_genList
def	0	A	coq-QuickChickInterface-A_3a_72
def	0	Gen	coq-QuickChickInterface-H_3a_73
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	A	#coq-QuickChickInterface-A_3a_72
def	0	genOption	coq-QuickChickInterface-QuickChickSig_2e_genOption
def	0	A	coq-QuickChickInterface-A_3a_74
def	0	Gen	coq-QuickChickInterface-H_3a_75
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	A	#coq-QuickChickInterface-A_3a_74
def	0	genPairSized	coq-QuickChickInterface-QuickChickSig_2e_genPairSized
def	0	A	coq-QuickChickInterface-A_3a_76
def	0	B	coq-QuickChickInterface-B_3a_77
def	0	GenSized	coq-QuickChickInterface-H_3a_78
def	0	GenSized	coq-QuickChickInterface-H0_3a_79
ref	0	A	#coq-QuickChickInterface-A_3a_76
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	B	#coq-QuickChickInterface-B_3a_77
def	0	genPair	coq-QuickChickInterface-QuickChickSig_2e_genPair
def	0	A	coq-QuickChickInterface-A_3a_80
def	0	B	coq-QuickChickInterface-B_3a_81
def	0	Gen	coq-QuickChickInterface-H_3a_82
def	0	Gen	coq-QuickChickInterface-H0_3a_83
ref	0	A	#coq-QuickChickInterface-A_3a_80
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	B	#coq-QuickChickInterface-B_3a_81
"#

/-- Links of the Coq block `(links := 26)`. -/
def b26 : String := r#"
def	0	shrinkBool	coq-QuickChickInterface-QuickChickSig_2e_shrinkBool
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
def	0	shrinkNat	coq-QuickChickInterface-QuickChickSig_2e_shrinkNat
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	shrinkZ	coq-QuickChickInterface-QuickChickSig_2e_shrinkZ
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
def	0	shrinkList	coq-QuickChickInterface-QuickChickSig_2e_shrinkList
def	0	A	coq-QuickChickInterface-A_3a_84
def	0	Shrink	coq-QuickChickInterface-H_3a_85
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	A	#coq-QuickChickInterface-A_3a_84
def	0	shrinkPair	coq-QuickChickInterface-QuickChickSig_2e_shrinkPair
def	0	A	coq-QuickChickInterface-A_3a_86
def	0	B	coq-QuickChickInterface-B_3a_87
def	0	Shrink	coq-QuickChickInterface-H_3a_88
def	0	Shrink	coq-QuickChickInterface-H0_3a_89
ref	0	A	#coq-QuickChickInterface-A_3a_86
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	B	#coq-QuickChickInterface-B_3a_87
def	0	shrinkOption	coq-QuickChickInterface-QuickChickSig_2e_shrinkOption
def	0	A	coq-QuickChickInterface-A_3a_90
def	0	Shrink	coq-QuickChickInterface-H_3a_91
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	A	#coq-QuickChickInterface-A_3a_90
"#

/-- Links of the Coq block `(links := 27)`. -/
def b27 : String := r#"
def	0	ArbitraryOfGenShrink	coq-QuickChickInterface-QuickChickSig_2e_ArbitraryOfGenShrink
def	0	A	coq-QuickChickInterface-A_3a_92
def	0	Gen	coq-QuickChickInterface-H_3a_93
def	0	Shrink	coq-QuickChickInterface-H0_3a_94
ref	1	A	#coq-QuickChickInterface-A_3a_92
"#

/-- Links of the Coq block `(links := 28)`. -/
def b28 : String := r#"
def	0	Checker	coq-QuickChickInterface-QuickChickSig_2e_Checker
"#

/-- Links of the Coq block `(links := 29)`. -/
def b29 : String := r#"
def	0	testBool	coq-QuickChickInterface-QuickChickSig_2e_testBool
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
"#

/-- Links of the Coq block `(links := 30)`. -/
def b30 : String := r#"
def	0	testUnit	coq-QuickChickInterface-QuickChickSig_2e_testUnit
ref	0	unit	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#unit
"#

/-- Links of the Coq block `(links := 31)`. -/
def b31 : String := r#"
def	0	forAll	coq-QuickChickInterface-QuickChickSig_2e_forAll
def	0	A	coq-QuickChickInterface-A_3a_97
def	0	prop	coq-QuickChickInterface-prop_3a_98
def	0	Checkable	coq-QuickChickInterface-H_3a_99
def	0	Show	coq-QuickChickInterface-H0_3a_100
def	0	gen	coq-QuickChickInterface-gen_3a_101
ref	0	G	#coq-QuickChickInterface-QuickChickSig_2e_G
ref	0	A	#coq-QuickChickInterface-A_3a_97
def	0	pf	coq-QuickChickInterface-pf_3a_102
ref	0	A	#coq-QuickChickInterface-A_3a_97
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	prop	#coq-QuickChickInterface-prop_3a_98
ref	0	Checker	#coq-QuickChickInterface-QuickChickSig_2e_Checker
"#

/-- Links of the Coq block `(links := 32)`. -/
def b32 : String := r#"
def	0	forAllProof	coq-QuickChickInterface-QuickChickSig_2e_forAllProof
def	0	A	coq-QuickChickInterface-A_3a_105
def	0	prop	coq-QuickChickInterface-prop_3a_106
def	0	Checkable	coq-QuickChickInterface-H_3a_107
def	0	Show	coq-QuickChickInterface-H0_3a_108
def	0	gen	coq-QuickChickInterface-gen_3a_109
ref	0	G	#coq-QuickChickInterface-QuickChickSig_2e_G
ref	0	A	#coq-QuickChickInterface-A_3a_105
def	0	pf	coq-QuickChickInterface-pf_3a_111
def	0	x	coq-QuickChickInterface-x_3a_110
ref	0	A	#coq-QuickChickInterface-A_3a_105
ref	0	semGen	#coq-QuickChickInterface-QuickChickSig_2e_semGen
ref	0	gen	#coq-QuickChickInterface-gen_3a_109
ref	0	x	#coq-QuickChickInterface-x_3a_110
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	prop	#coq-QuickChickInterface-prop_3a_106
ref	0	Checker	#coq-QuickChickInterface-QuickChickSig_2e_Checker
"#

/-- Links of the Coq block `(links := 33)`. -/
def b33 : String := r#"
def	0	forAllShrink	coq-QuickChickInterface-QuickChickSig_2e_forAllShrink
def	0	A	coq-QuickChickInterface-A_3a_114
def	0	prop	coq-QuickChickInterface-prop_3a_115
def	0	Checkable	coq-QuickChickInterface-H_3a_116
def	0	Show	coq-QuickChickInterface-H0_3a_117
def	0	gen	coq-QuickChickInterface-gen_3a_118
ref	0	G	#coq-QuickChickInterface-QuickChickSig_2e_G
ref	0	A	#coq-QuickChickInterface-A_3a_114
def	0	shrinker	coq-QuickChickInterface-shrinker_3a_119
ref	0	A	#coq-QuickChickInterface-A_3a_114
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	A	#coq-QuickChickInterface-A_3a_114
def	0	pf	coq-QuickChickInterface-pf_3a_120
ref	0	A	#coq-QuickChickInterface-A_3a_114
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	prop	#coq-QuickChickInterface-prop_3a_115
ref	0	Checker	#coq-QuickChickInterface-QuickChickSig_2e_Checker
"#

/-- Links of the Coq block `(links := 34)`. -/
def b34 : String := r#"
def	0	testFun	coq-QuickChickInterface-QuickChickSig_2e_testFun
def	0	A	coq-QuickChickInterface-A_3a_123
def	0	prop	coq-QuickChickInterface-prop_3a_124
def	0	Show	coq-QuickChickInterface-H_3a_125
def	0	Arbitrary	coq-QuickChickInterface-H2_3a_128
def	0	Checkable	coq-QuickChickInterface-H3_3a_129
ref	0	A	#coq-QuickChickInterface-A_3a_123
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	prop	#coq-QuickChickInterface-prop_3a_124
"#

/-- Links of the Coq block `(links := 35)`. -/
def b35 : String := r#"
def	0	testProd	coq-QuickChickInterface-QuickChickSig_2e_testProd
def	0	A	coq-QuickChickInterface-A_3a_130
def	0	prop	coq-QuickChickInterface-prop_3a_131
ref	0	A	#coq-QuickChickInterface-A_3a_130
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	Show	coq-QuickChickInterface-H_3a_132
def	0	Arbitrary	coq-QuickChickInterface-H2_3a_135
def	0	∀	coq-QuickChickInterface-H3_3a_137
def	0	x	coq-QuickChickInterface-x_3a_136
def	1	x	coq-QuickChickInterface-x_3a_138
ref	0	A	#coq-QuickChickInterface-A_3a_130
ref	0	prop	#coq-QuickChickInterface-prop_3a_131
ref	0	x	#coq-QuickChickInterface-x_3a_138
"#

/-- Links of the Coq block `(links := 36)`. -/
def b36 : String := r#"
def	0	testPolyFun	coq-QuickChickInterface-QuickChickSig_2e_testPolyFun
def	0	prop	coq-QuickChickInterface-prop_3a_139
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	Checkable	coq-QuickChickInterface-H_3a_140
def	0	T	coq-QuickChickInterface-T_3a_141
ref	0	prop	#coq-QuickChickInterface-prop_3a_139
ref	0	T	#coq-QuickChickInterface-T_3a_141
"#

/-- Links of the Coq block `(links := 37)`. -/
def b37 : String := r#"
def	0	whenFail	coq-QuickChickInterface-QuickChickSig_2e_whenFail
def	0	prop	coq-QuickChickInterface-prop_3a_142
def	0	Checkable	coq-QuickChickInterface-H_3a_143
def	0	str	coq-QuickChickInterface-str_3a_144
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	prop	#coq-QuickChickInterface-prop_3a_142
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Checker	#coq-QuickChickInterface-QuickChickSig_2e_Checker
"#

/-- Links of the Coq block `(links := 38)`. -/
def b38 : String := r#"
def	0	expectFailure	coq-QuickChickInterface-QuickChickSig_2e_expectFailure
def	0	prop	coq-QuickChickInterface-prop_3a_147
def	0	Checkable	coq-QuickChickInterface-H_3a_148
def	0	p	coq-QuickChickInterface-p_3a_149
ref	0	prop	#coq-QuickChickInterface-prop_3a_147
ref	0	Checker	#coq-QuickChickInterface-QuickChickSig_2e_Checker
"#

/-- Links of the Coq block `(links := 39)`. -/
def b39 : String := r#"
def	0	collect	coq-QuickChickInterface-QuickChickSig_2e_collect
def	0	A	coq-QuickChickInterface-A_3a_152
def	0	prop	coq-QuickChickInterface-prop_3a_153
def	0	Show	coq-QuickChickInterface-H_3a_154
def	0	Checkable	coq-QuickChickInterface-H0_3a_155
def	0	x	coq-QuickChickInterface-x_3a_156
ref	0	A	#coq-QuickChickInterface-A_3a_152
ref	0	prop	#coq-QuickChickInterface-prop_3a_153
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Checker	#coq-QuickChickInterface-QuickChickSig_2e_Checker
"#

/-- Links of the Coq block `(links := 40)`. -/
def b40 : String := r#"
def	0	tag	coq-QuickChickInterface-QuickChickSig_2e_tag
def	0	prop	coq-QuickChickInterface-prop_3a_159
def	0	Checkable	coq-QuickChickInterface-H_3a_160
def	0	t	coq-QuickChickInterface-t_3a_161
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	prop	#coq-QuickChickInterface-prop_3a_159
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Checker	#coq-QuickChickInterface-QuickChickSig_2e_Checker
"#

/-- Links of the Coq block `(links := 41)`. -/
def b41 : String := r#"
def	0	conjoin	coq-QuickChickInterface-QuickChickSig_2e_conjoin
def	0	l	coq-QuickChickInterface-l_3a_164
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	Checker	#coq-QuickChickInterface-QuickChickSig_2e_Checker
ref	0	Checker	#coq-QuickChickInterface-QuickChickSig_2e_Checker
def	0	disjoin	coq-QuickChickInterface-QuickChickSig_2e_disjoin
def	0	l	coq-QuickChickInterface-l_3a_167
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	Checker	#coq-QuickChickInterface-QuickChickSig_2e_Checker
ref	0	Checker	#coq-QuickChickInterface-QuickChickSig_2e_Checker
"#

/-- Links of the Coq block `(links := 42)`. -/
def b42 : String := r#"
def	0	implication	coq-QuickChickInterface-QuickChickSig_2e_implication
def	0	prop	coq-QuickChickInterface-prop_3a_170
def	0	Checkable	coq-QuickChickInterface-H_3a_171
def	0	b	coq-QuickChickInterface-b_3a_172
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
def	0	p	coq-QuickChickInterface-p_3a_173
ref	0	prop	#coq-QuickChickInterface-prop_3a_170
ref	0	Checker	#coq-QuickChickInterface-QuickChickSig_2e_Checker
"#

/-- Links of the Coq block `(links := 43)`. -/
def b43 : String := r#"
def	0	QcNotation	coq-QuickChickInterface-QuickChickSig_2e_QcNotation
ref	0	QcDefaultNotation	#coq-QuickChickInterface-QuickChickSig_2e_QcDefaultNotation
def	0	"	coq-QuickChickInterface-1e64172d406940c6e240fadc72cc40e5
ref	0	implication	#coq-QuickChickInterface-QuickChickSig_2e_implication
ref	0	QcNotation	#coq-QuickChickInterface-QuickChickSig_2e_QcNotation
"#

/-- Links of the Coq block `(links := 44)`. -/
def b44 : String := r#"
def	0	testDec	coq-QuickChickInterface-QuickChickSig_2e_testDec
def	0	P	coq-QuickChickInterface-P_3a_176
def	0	H	coq-QuickChickInterface-H_3a_177
ref	0	P	#coq-QuickChickInterface-P_3a_176
ref	0	P	#coq-QuickChickInterface-P_3a_176
"#

/-- Links of the Coq block `(links := 45)`. -/
def b45 : String := r#"
def	0	Dec_neg	coq-QuickChickInterface-QuickChickSig_2e_Dec_neg
def	0	P	coq-QuickChickInterface-P_3a_178
def	0	H	coq-QuickChickInterface-H_3a_179
ref	0	P	#coq-QuickChickInterface-P_3a_178
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	P	#coq-QuickChickInterface-P_3a_178
def	0	Dec_conj	coq-QuickChickInterface-QuickChickSig_2e_Dec_conj
def	0	P	coq-QuickChickInterface-P_3a_180
def	0	Q	coq-QuickChickInterface-Q_3a_181
def	0	H	coq-QuickChickInterface-H_3a_182
ref	0	P	#coq-QuickChickInterface-P_3a_180
def	0	I	coq-QuickChickInterface-I_3a_183
ref	0	Q	#coq-QuickChickInterface-Q_3a_181
ref	0	P	#coq-QuickChickInterface-P_3a_180
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	Q	#coq-QuickChickInterface-Q_3a_181
def	0	Dec_disj	coq-QuickChickInterface-QuickChickSig_2e_Dec_disj
def	0	P	coq-QuickChickInterface-P_3a_184
def	0	Q	coq-QuickChickInterface-Q_3a_185
def	0	H	coq-QuickChickInterface-H_3a_186
ref	0	P	#coq-QuickChickInterface-P_3a_184
def	0	I	coq-QuickChickInterface-I_3a_187
ref	0	Q	#coq-QuickChickInterface-Q_3a_185
ref	0	P	#coq-QuickChickInterface-P_3a_184
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	Q	#coq-QuickChickInterface-Q_3a_185
"#

/-- Links of the Coq block `(links := 46)`. -/
def b46 : String := r#"
def	0	"	coq-QuickChickInterface-09023828603d809b93b183db489e216b
ref	0	left	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#left
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	right	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#right
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
"#

/-- Links of the Coq block `(links := 47)`. -/
def b47 : String := r#"
def	0	Eq__Dec	coq-QuickChickInterface-QuickChickSig_2e_Eq__Dec
def	0	A	coq-QuickChickInterface-A_3a_188
def	0	H	coq-QuickChickInterface-H_3a_189
ref	0	A	#coq-QuickChickInterface-A_3a_188
def	0	x	coq-QuickChickInterface-x_3a_190
def	0	y	coq-QuickChickInterface-y_3a_191
ref	0	A	#coq-QuickChickInterface-A_3a_188
ref	0	x	#coq-QuickChickInterface-x_3a_190
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y	#coq-QuickChickInterface-y_3a_191
"#

/-- Links of the Coq block `(links := 48)`. -/
def b48 : String := r#"
def	0	Dec_eq_bool	coq-QuickChickInterface-QuickChickSig_2e_Dec_eq_bool
def	0	x	coq-QuickChickInterface-x_3a_192
def	0	y	coq-QuickChickInterface-y_3a_193
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
ref	0	x	#coq-QuickChickInterface-x_3a_192
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y	#coq-QuickChickInterface-y_3a_193
def	0	Dec_eq_nat	coq-QuickChickInterface-QuickChickSig_2e_Dec_eq_nat
def	0	m	coq-QuickChickInterface-m_3a_194
def	0	n	coq-QuickChickInterface-n_3a_195
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	m	#coq-QuickChickInterface-m_3a_194
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-QuickChickInterface-n_3a_195
def	0	Dec_eq_opt	coq-QuickChickInterface-QuickChickSig_2e_Dec_eq_opt
def	0	A	coq-QuickChickInterface-A_3a_196
def	0	m	coq-QuickChickInterface-m_3a_197
def	0	n	coq-QuickChickInterface-n_3a_198
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	A	#coq-QuickChickInterface-A_3a_196
def	0	_	coq-QuickChickInterface-H_3a_201
def	0	x	coq-QuickChickInterface-x_3a_199
def	0	y	coq-QuickChickInterface-y_3a_200
ref	0	A	#coq-QuickChickInterface-A_3a_196
ref	0	x	#coq-QuickChickInterface-x_3a_199
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y	#coq-QuickChickInterface-y_3a_200
ref	0	m	#coq-QuickChickInterface-m_3a_197
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-QuickChickInterface-n_3a_198
def	0	Dec_eq_prod	coq-QuickChickInterface-QuickChickSig_2e_Dec_eq_prod
def	0	A	coq-QuickChickInterface-A_3a_202
def	0	B	coq-QuickChickInterface-B_3a_203
def	0	m	coq-QuickChickInterface-m_3a_204
def	0	n	coq-QuickChickInterface-n_3a_205
ref	0	A	#coq-QuickChickInterface-A_3a_202
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	B	#coq-QuickChickInterface-B_3a_203
def	0	_	coq-QuickChickInterface-H_3a_208
def	0	x	coq-QuickChickInterface-x_3a_206
def	0	y	coq-QuickChickInterface-y_3a_207
ref	0	A	#coq-QuickChickInterface-A_3a_202
ref	0	x	#coq-QuickChickInterface-x_3a_206
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y	#coq-QuickChickInterface-y_3a_207
def	0	_	coq-QuickChickInterface-H0_3a_211
def	0	x	coq-QuickChickInterface-x_3a_209
def	0	y	coq-QuickChickInterface-y_3a_210
ref	0	B	#coq-QuickChickInterface-B_3a_203
ref	0	x	#coq-QuickChickInterface-x_3a_209
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y	#coq-QuickChickInterface-y_3a_210
ref	0	m	#coq-QuickChickInterface-m_3a_204
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-QuickChickInterface-n_3a_205
def	0	Dec_eq_list	coq-QuickChickInterface-QuickChickSig_2e_Dec_eq_list
def	0	A	coq-QuickChickInterface-A_3a_212
def	0	m	coq-QuickChickInterface-m_3a_213
def	0	n	coq-QuickChickInterface-n_3a_214
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	A	#coq-QuickChickInterface-A_3a_212
def	0	_	coq-QuickChickInterface-H_3a_217
def	0	x	coq-QuickChickInterface-x_3a_215
def	0	y	coq-QuickChickInterface-y_3a_216
ref	0	A	#coq-QuickChickInterface-A_3a_212
ref	0	x	#coq-QuickChickInterface-x_3a_215
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y	#coq-QuickChickInterface-y_3a_216
ref	0	m	#coq-QuickChickInterface-m_3a_213
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-QuickChickInterface-n_3a_214
def	0	Dec_ascii	coq-QuickChickInterface-QuickChickSig_2e_Dec_ascii
def	0	m	coq-QuickChickInterface-m_3a_218
def	0	n	coq-QuickChickInterface-n_3a_219
ref	0	Ascii.ascii	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.Ascii.html#ascii
ref	0	m	#coq-QuickChickInterface-m_3a_218
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-QuickChickInterface-n_3a_219
def	0	Dec_string	coq-QuickChickInterface-QuickChickSig_2e_Dec_string
def	0	m	coq-QuickChickInterface-m_3a_220
def	0	n	coq-QuickChickInterface-n_3a_221
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	m	#coq-QuickChickInterface-m_3a_220
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-QuickChickInterface-n_3a_221
"#

/-- Links of the Coq block `(links := 49)`. -/
def b49 : String := r#"
def	0	Args	coq-QuickChickInterface-QuickChickSig_2e_Args
def	0	replay	coq-QuickChickInterface-QuickChickSig_2e_replay
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	RandomSeed	#coq-QuickChickInterface-QuickChickSig_2e_RandomSeed
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	maxSuccess	coq-QuickChickInterface-QuickChickSig_2e_maxSuccess
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	maxDiscard	coq-QuickChickInterface-QuickChickSig_2e_maxDiscard
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	maxShrinks	coq-QuickChickInterface-QuickChickSig_2e_maxShrinks
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	maxSize	coq-QuickChickInterface-QuickChickSig_2e_maxSize
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	chatty	coq-QuickChickInterface-QuickChickSig_2e_chatty
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
"#

/-- Links of the Coq block `(links := 50)`. -/
def b50 : String := r#"
ref	0	QuickChickSig	#coq-QuickChickInterface-QuickChickSig
"#

end QC.QuickChickInterface.CoqLinks

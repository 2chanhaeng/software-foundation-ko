/-!
The identifier links of the Coq blocks of `VFA.Extract`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace VFA.Extract.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
def	0	ins	coq-Extract-ins
def	0	i	coq-Extract-i_3a_1
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	l	coq-Extract-l_3a_2
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	l	#coq-Extract-l_3a_2
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	i	#coq-Extract-i_3a_1
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	i	#coq-Extract-i_3a_1
ref	0	<=?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	i	#coq-Extract-i_3a_1
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	ins	@Extract
ref	0	i	#coq-Extract-i_3a_1
def	0	sort	coq-Extract-sort
def	0	l	coq-Extract-l_3a_5
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	l	#coq-Extract-l_3a_5
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	ins	#coq-Extract-ins
ref	0	sort	@Extract
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
ref	0	ZArith	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.ZArith.html#
def	0	insZ	coq-Extract-insZ
def	0	i	coq-Extract-i_3a_8
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
def	0	l	coq-Extract-l_3a_9
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
ref	0	l	#coq-Extract-l_3a_9
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	i	#coq-Extract-i_3a_8
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	i	#coq-Extract-i_3a_8
ref	0	<=?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#90a0b0fc12252358f48538aa18bc4b8e
ref	0	i	#coq-Extract-i_3a_8
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	insZ	@Extract
ref	0	i	#coq-Extract-i_3a_8
def	0	sortZ	coq-Extract-sortZ
def	0	l	coq-Extract-l_3a_12
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
ref	0	l	#coq-Extract-l_3a_12
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	insZ	#coq-Extract-insZ
ref	0	sortZ	@Extract
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	int	coq-Extract-int
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	Abs	coq-Extract-Abs
ref	0	int	#coq-Extract-int
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
def	0	Abs_inj	coq-Extract-Abs_inj
def	0	n	coq-Extract-n_3a_19
def	0	m	coq-Extract-m_3a_20
ref	0	int	#coq-Extract-int
ref	0	Abs	#coq-Extract-Abs
ref	0	n	#coq-Extract-n_3a_19
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Abs	#coq-Extract-Abs
ref	0	m	#coq-Extract-m_3a_20
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-Extract-n_3a_19
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-Extract-m_3a_20
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	ltb	coq-Extract-ltb
ref	0	int	#coq-Extract-int
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	int	#coq-Extract-int
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
def	0	ltb_lt	coq-Extract-ltb_lt
def	0	n	coq-Extract-n_3a_25
def	0	m	coq-Extract-m_3a_26
ref	0	int	#coq-Extract-int
ref	0	ltb	#coq-Extract-ltb
ref	0	n	#coq-Extract-n_3a_25
ref	0	m	#coq-Extract-m_3a_26
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	Abs	#coq-Extract-Abs
ref	0	n	#coq-Extract-n_3a_25
ref	0	<	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'<'_x
ref	0	Abs	#coq-Extract-Abs
ref	0	m	#coq-Extract-m_3a_26
def	0	leb	coq-Extract-leb
ref	0	int	#coq-Extract-int
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	int	#coq-Extract-int
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
def	0	leb_le	coq-Extract-leb_le
def	0	n	coq-Extract-n_3a_31
def	0	m	coq-Extract-m_3a_32
ref	0	int	#coq-Extract-int
ref	0	leb	#coq-Extract-leb
ref	0	n	#coq-Extract-n_3a_31
ref	0	m	#coq-Extract-m_3a_32
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	Abs	#coq-Extract-Abs
ref	0	n	#coq-Extract-n_3a_31
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#306329b0eca7a2b86c198702f594ad8e
ref	0	Abs	#coq-Extract-Abs
ref	0	m	#coq-Extract-m_3a_32
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	int_ltb_reflect	coq-Extract-int_ltb_reflect
def	0	x	coq-Extract-x_3a_35
def	0	y	coq-Extract-y_3a_36
ref	0	reflect	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#reflect
ref	0	Abs	#coq-Extract-Abs
ref	0	x	#coq-Extract-x_3a_35
ref	0	<	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'<'_x
ref	0	Abs	#coq-Extract-Abs
ref	0	y	#coq-Extract-y_3a_36
ref	0	ltb	#coq-Extract-ltb
ref	0	x	#coq-Extract-x_3a_35
ref	0	y	#coq-Extract-y_3a_36
ref	0	iff_reflect	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Bool.Bool.html#iff_reflect
ref	0	ltb_lt	#coq-Extract-ltb_lt
def	0	int_leb_reflect	coq-Extract-int_leb_reflect
def	0	x	coq-Extract-x_3a_37
def	0	y	coq-Extract-y_3a_38
ref	0	reflect	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#reflect
ref	0	Abs	#coq-Extract-Abs
ref	0	x	#coq-Extract-x_3a_37
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#306329b0eca7a2b86c198702f594ad8e
ref	0	Abs	#coq-Extract-Abs
ref	0	y	#coq-Extract-y_3a_38
ref	0	leb	#coq-Extract-leb
ref	0	x	#coq-Extract-x_3a_37
ref	0	y	#coq-Extract-y_3a_38
ref	0	iff_reflect	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Bool.Bool.html#iff_reflect
ref	0	leb_le	#coq-Extract-leb_le
def	0	Z_eqb_reflect	coq-Extract-Z_eqb_reflect
def	0	x	coq-Extract-x_3a_39
def	0	y	coq-Extract-y_3a_40
ref	0	reflect	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#reflect
ref	0	x	#coq-Extract-x_3a_39
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y	#coq-Extract-y_3a_40
ref	0	Z.eqb	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z.eqb
ref	0	x	#coq-Extract-x_3a_39
ref	0	y	#coq-Extract-y_3a_40
ref	0	iff_reflect	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Bool.Bool.html#iff_reflect
ref	0	Z.eqb_eq	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z.eqb_eq
def	0	Z_ltb_reflect	coq-Extract-Z_ltb_reflect
def	0	x	coq-Extract-x_3a_41
def	0	y	coq-Extract-y_3a_42
ref	0	reflect	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#reflect
ref	0	x	#coq-Extract-x_3a_41
ref	0	<	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'<'_x
ref	0	y	#coq-Extract-y_3a_42
ref	0	Z.ltb	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z.ltb
ref	0	x	#coq-Extract-x_3a_41
ref	0	y	#coq-Extract-y_3a_42
ref	0	iff_reflect	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Bool.Bool.html#iff_reflect
ref	0	Z.ltb_lt	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z.ltb_lt
def	0	Z_leb_reflect	coq-Extract-Z_leb_reflect
def	0	x	coq-Extract-x_3a_43
def	0	y	coq-Extract-y_3a_44
ref	0	reflect	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#reflect
ref	0	x	#coq-Extract-x_3a_43
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#306329b0eca7a2b86c198702f594ad8e
ref	0	y	#coq-Extract-y_3a_44
ref	0	Z.leb	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z.leb
ref	0	x	#coq-Extract-x_3a_43
ref	0	y	#coq-Extract-y_3a_44
ref	0	iff_reflect	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Bool.Bool.html#iff_reflect
ref	0	Z.leb_le	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z.leb_le
def	0	Z_gtb_reflect	coq-Extract-Z_gtb_reflect
def	0	x	coq-Extract-x_3a_45
def	0	y	coq-Extract-y_3a_46
ref	0	reflect	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#reflect
ref	0	x	#coq-Extract-x_3a_45
ref	0	>	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'>'_x
ref	0	y	#coq-Extract-y_3a_46
ref	0	Z.gtb	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z.gtb
ref	0	x	#coq-Extract-x_3a_45
ref	0	y	#coq-Extract-y_3a_46
ref	0	iff_reflect	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Bool.Bool.html#iff_reflect
ref	0	Z.gtb_ltb	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z.gtb_ltb
ref	0	Z.gt_lt_iff	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z.gt_lt_iff
ref	0	Z.ltb_lt	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z.ltb_lt
def	0	Z_geb_reflect	coq-Extract-Z_geb_reflect
def	0	x	coq-Extract-x_3a_47
def	0	y	coq-Extract-y_3a_48
ref	0	reflect	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#reflect
ref	0	x	#coq-Extract-x_3a_47
ref	0	≥	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#b1f0780291abe9bd18804d2c9a5039d4
ref	0	y	#coq-Extract-y_3a_48
ref	0	Z.geb	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z.geb
ref	0	x	#coq-Extract-x_3a_47
ref	0	y	#coq-Extract-y_3a_48
ref	0	iff_reflect	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Bool.Bool.html#iff_reflect
ref	0	Z.geb_leb	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z.geb_leb
ref	0	Z.ge_le_iff	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z.ge_le_iff
ref	0	Z.leb_le	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z.leb_le
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
ref	0	Nat.eqb	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#Nat.eqb
ref	0	Nat.eqb	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#Nat.eqb
ref	0	Nat.ltb	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#Nat.ltb
ref	0	Nat.ltb	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#Nat.ltb
ref	0	Nat.leb	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#Nat.leb
ref	0	Nat.leb	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#Nat.leb
ref	0	Z.eqb	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z.eqb
ref	0	Z.eqb	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z.eqb
ref	0	Z.ltb	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z.ltb
ref	0	Z.ltb	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z.ltb
ref	0	Z.leb	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z.leb
ref	0	Z.leb	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z.leb
ref	0	Z.gtb	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z.gtb
ref	0	Z.gtb	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z.gtb
ref	0	Z.geb	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z.geb
ref	0	Z.geb	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z.geb
ref	0	ltb	#coq-Extract-ltb
ref	0	ltb	#coq-Extract-ltb
ref	0	leb	#coq-Extract-leb
ref	0	leb	#coq-Extract-leb
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	ins_int	coq-Extract-ins_int
def	0	i	coq-Extract-i_3a_49
ref	0	int	#coq-Extract-int
def	0	l	coq-Extract-l_3a_50
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	int	#coq-Extract-int
ref	0	l	#coq-Extract-l_3a_50
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	i	#coq-Extract-i_3a_49
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	leb	#coq-Extract-leb
ref	0	i	#coq-Extract-i_3a_49
ref	0	i	#coq-Extract-i_3a_49
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	ins_int	@Extract
ref	0	i	#coq-Extract-i_3a_49
def	0	sort_int	coq-Extract-sort_int
def	0	l	coq-Extract-l_3a_53
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	int	#coq-Extract-int
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	int	#coq-Extract-int
ref	0	l	#coq-Extract-l_3a_53
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	ins_int	#coq-Extract-ins_int
ref	0	sort_int	@Extract
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	sorted	coq-Extract-sorted
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	int	#coq-Extract-int
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	sorted_nil	coq-Extract-sorted_nil
ref	0	sorted	@Extract
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
def	0	sorted_1	coq-Extract-sorted_1
def	0	x	coq-Extract-x_3a_58
ref	0	sorted	@Extract
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	x	#coq-Extract-x_3a_58
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
def	0	sorted_cons	coq-Extract-sorted_cons
def	0	x	coq-Extract-x_3a_59
def	0	y	coq-Extract-y_3a_60
def	0	l	coq-Extract-l_3a_61
ref	0	Abs	#coq-Extract-Abs
ref	0	x	#coq-Extract-x_3a_59
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#306329b0eca7a2b86c198702f594ad8e
ref	0	Abs	#coq-Extract-Abs
ref	0	y	#coq-Extract-y_3a_60
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	sorted	@Extract
ref	0	y	#coq-Extract-y_3a_60
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	l	#coq-Extract-l_3a_61
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	sorted	@Extract
ref	0	x	#coq-Extract-x_3a_59
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	y	#coq-Extract-y_3a_60
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	l	#coq-Extract-l_3a_61
ref	0	sorted	#coq-Extract-sorted
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
def	0	sort_int_correct	coq-Extract-sort_int_correct
def	0	al	coq-Extract-al_3a_62
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	int	#coq-Extract-int
ref	0	Permutation	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Permutation.html#Permutation
ref	0	al	#coq-Extract-al_3a_62
ref	0	sort_int	#coq-Extract-sort_int
ref	0	al	#coq-Extract-al_3a_62
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	sorted	#coq-Extract-sorted
ref	0	sort_int	#coq-Extract-sort_int
ref	0	al	#coq-Extract-al_3a_62
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	key	coq-Extract-key
ref	0	int	#coq-Extract-int
def	0	tree	coq-Extract-tree
def	0	V	coq-Extract-V_3a_63
def	0	E	coq-Extract-E
ref	0	tree	@Extract
ref	0	V	#coq-Extract-V_3a_63
def	0	T	coq-Extract-T
ref	0	tree	@Extract
ref	0	V	#coq-Extract-V_3a_63
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	key	#coq-Extract-key
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	V	#coq-Extract-V_3a_63
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tree	@Extract
ref	0	V	#coq-Extract-V_3a_63
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tree	@Extract
ref	0	V	#coq-Extract-V_3a_63
ref	0	E	#coq-Extract-E
ref	0	T	#coq-Extract-T
def	0	empty_tree	coq-Extract-empty_tree
def	0	V	coq-Extract-V_3a_66
ref	0	tree	#coq-Extract-tree
ref	0	V	#coq-Extract-V_3a_66
ref	0	E	#coq-Extract-E
def	0	lookup	coq-Extract-lookup
def	0	V	coq-Extract-V_3a_67
def	0	default	coq-Extract-default_3a_68
ref	0	V	#coq-Extract-V_3a_67
def	0	x	coq-Extract-x_3a_69
ref	0	key	#coq-Extract-key
def	0	t	coq-Extract-t_3a_70
ref	0	tree	#coq-Extract-tree
ref	0	V	#coq-Extract-V_3a_67
ref	0	V	#coq-Extract-V_3a_67
ref	0	t	#coq-Extract-t_3a_70
ref	0	E	#coq-Extract-E
ref	0	default	#coq-Extract-default_3a_68
ref	0	T	#coq-Extract-T
ref	0	ltb	#coq-Extract-ltb
ref	0	x	#coq-Extract-x_3a_69
ref	0	lookup	@Extract
ref	0	default	#coq-Extract-default_3a_68
ref	0	x	#coq-Extract-x_3a_69
ref	0	ltb	#coq-Extract-ltb
ref	0	x	#coq-Extract-x_3a_69
ref	0	lookup	@Extract
ref	0	default	#coq-Extract-default_3a_68
ref	0	x	#coq-Extract-x_3a_69
def	0	insert	coq-Extract-insert
def	0	V	coq-Extract-V_3a_73
def	0	x	coq-Extract-x_3a_74
ref	0	key	#coq-Extract-key
def	0	v	coq-Extract-v_3a_75
ref	0	V	#coq-Extract-V_3a_73
def	0	t	coq-Extract-t_3a_76
ref	0	tree	#coq-Extract-tree
ref	0	V	#coq-Extract-V_3a_73
ref	0	tree	#coq-Extract-tree
ref	0	V	#coq-Extract-V_3a_73
ref	0	t	#coq-Extract-t_3a_76
ref	0	E	#coq-Extract-E
ref	0	T	#coq-Extract-T
ref	0	E	#coq-Extract-E
ref	0	x	#coq-Extract-x_3a_74
ref	0	v	#coq-Extract-v_3a_75
ref	0	E	#coq-Extract-E
ref	0	T	#coq-Extract-T
ref	0	ltb	#coq-Extract-ltb
ref	0	x	#coq-Extract-x_3a_74
ref	0	T	#coq-Extract-T
ref	0	insert	@Extract
ref	0	x	#coq-Extract-x_3a_74
ref	0	v	#coq-Extract-v_3a_75
ref	0	ltb	#coq-Extract-ltb
ref	0	x	#coq-Extract-x_3a_74
ref	0	T	#coq-Extract-T
ref	0	insert	@Extract
ref	0	x	#coq-Extract-x_3a_74
ref	0	v	#coq-Extract-v_3a_75
ref	0	T	#coq-Extract-T
ref	0	x	#coq-Extract-x_3a_74
ref	0	v	#coq-Extract-v_3a_75
def	0	elements_aux	coq-Extract-elements_aux
def	0	V	coq-Extract-V_3a_79
def	0	t	coq-Extract-t_3a_80
ref	0	tree	#coq-Extract-tree
ref	0	V	#coq-Extract-V_3a_79
def	0	acc	coq-Extract-acc_3a_81
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	key	#coq-Extract-key
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	V	#coq-Extract-V_3a_79
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	key	#coq-Extract-key
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	V	#coq-Extract-V_3a_79
ref	0	t	#coq-Extract-t_3a_80
ref	0	E	#coq-Extract-E
ref	0	acc	#coq-Extract-acc_3a_81
ref	0	T	#coq-Extract-T
ref	0	elements_aux	@Extract
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	elements_aux	@Extract
ref	0	acc	#coq-Extract-acc_3a_81
def	0	elements	coq-Extract-elements
def	0	V	coq-Extract-V_3a_84
def	0	t	coq-Extract-t_3a_85
ref	0	tree	#coq-Extract-tree
ref	0	V	#coq-Extract-V_3a_84
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	key	#coq-Extract-key
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	V	#coq-Extract-V_3a_84
ref	0	elements_aux	#coq-Extract-elements_aux
ref	0	t	#coq-Extract-t_3a_85
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
def	0	lookup_empty	coq-Extract-lookup_empty
def	0	V	coq-Extract-V_3a_86
def	0	default	coq-Extract-default_3a_87
ref	0	V	#coq-Extract-V_3a_86
def	0	k	coq-Extract-k_3a_88
ref	0	key	#coq-Extract-key
ref	0	lookup	#coq-Extract-lookup
ref	0	default	#coq-Extract-default_3a_87
ref	0	k	#coq-Extract-k_3a_88
ref	0	empty_tree	#coq-Extract-empty_tree
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	default	#coq-Extract-default_3a_87
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	lookup_insert_eq	coq-Extract-lookup_insert_eq
def	0	V	coq-Extract-V_3a_89
def	0	default	coq-Extract-default_3a_90
ref	0	V	#coq-Extract-V_3a_89
def	0	t	coq-Extract-t_3a_91
ref	0	tree	#coq-Extract-tree
ref	0	V	#coq-Extract-V_3a_89
def	0	k	coq-Extract-k_3a_92
ref	0	key	#coq-Extract-key
def	0	v	coq-Extract-v_3a_93
ref	0	V	#coq-Extract-V_3a_89
ref	0	lookup	#coq-Extract-lookup
ref	0	default	#coq-Extract-default_3a_90
ref	0	k	#coq-Extract-k_3a_92
ref	0	insert	#coq-Extract-insert
ref	0	k	#coq-Extract-k_3a_92
ref	0	v	#coq-Extract-v_3a_93
ref	0	t	#coq-Extract-t_3a_91
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	v	#coq-Extract-v_3a_93
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
def	0	lookup_insert_neq	coq-Extract-lookup_insert_neq
def	0	V	coq-Extract-V_3a_94
def	0	default	coq-Extract-default_3a_95
ref	0	V	#coq-Extract-V_3a_94
def	0	t	coq-Extract-t_3a_96
ref	0	tree	#coq-Extract-tree
ref	0	V	#coq-Extract-V_3a_94
def	0	k	coq-Extract-k_3a_97
def	0	k'	coq-Extract-k_27__3a_98
ref	0	key	#coq-Extract-key
def	0	v	coq-Extract-v_3a_99
ref	0	V	#coq-Extract-V_3a_94
ref	0	k	#coq-Extract-k_3a_97
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	k'	#coq-Extract-k_27__3a_98
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	lookup	#coq-Extract-lookup
ref	0	default	#coq-Extract-default_3a_95
ref	0	k'	#coq-Extract-k_27__3a_98
ref	0	insert	#coq-Extract-insert
ref	0	k	#coq-Extract-k_3a_97
ref	0	v	#coq-Extract-v_3a_99
ref	0	t	#coq-Extract-t_3a_96
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	lookup	#coq-Extract-lookup
ref	0	default	#coq-Extract-default_3a_95
ref	0	k'	#coq-Extract-k_27__3a_98
ref	0	t	#coq-Extract-t_3a_96
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
ref	0	prod	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#prod
"#

end VFA.Extract.CoqLinks

/-!
The identifier links of the Coq blocks of `QC.Typeclasses`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace QC.Typeclasses.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
def	0	Show	coq-Typeclasses-Show
def	0	A	coq-Typeclasses-A_3a_1
def	0	show	coq-Typeclasses-show
ref	0	A	#coq-Typeclasses-A_3a_1
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	showBool	coq-Typeclasses-showBool
ref	0	Show	#coq-Typeclasses-Show
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
ref	0	show	#coq-Typeclasses-show
def	0	b	coq-Typeclasses-b_3a_4
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
ref	0	b	#coq-Typeclasses-b_3a_4
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
ref	0	show	#coq-Typeclasses-show
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	primary	coq-Typeclasses-primary
def	0	Red	coq-Typeclasses-Red
def	0	Green	coq-Typeclasses-Green
def	0	Blue	coq-Typeclasses-Blue
def	0	showPrimary	coq-Typeclasses-showPrimary
ref	0	Show	#coq-Typeclasses-Show
ref	0	primary	#coq-Typeclasses-primary
ref	0	show	#coq-Typeclasses-show
def	0	c	coq-Typeclasses-c_3a_7
ref	0	primary	#coq-Typeclasses-primary
ref	0	c	#coq-Typeclasses-c_3a_7
ref	0	Red	#coq-Typeclasses-Red
ref	0	Green	#coq-Typeclasses-Green
ref	0	Blue	#coq-Typeclasses-Blue
ref	0	show	#coq-Typeclasses-show
ref	0	Green	#coq-Typeclasses-Green
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	string_of_nat_aux	coq-Typeclasses-string_of_nat_aux
def	0	time	coq-Typeclasses-time_3a_9
def	0	n	coq-Typeclasses-n_3a_10
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	acc	coq-Typeclasses-acc_3a_11
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
def	0	d	coq-Typeclasses-d_3a_13
ref	0	n	#coq-Typeclasses-n_3a_10
ref	0	mod	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#::nat_scope:x_'mod'_x
def	0	acc'	coq-Typeclasses-acc_27__3a_14
ref	0	d	#coq-Typeclasses-d_3a_13
ref	0	++	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#169ad156fbc6036a53a0338819a2b301
ref	0	acc	#coq-Typeclasses-acc_3a_11
ref	0	time	#coq-Typeclasses-time_3a_9
ref	0	acc'	#coq-Typeclasses-acc_27__3a_14
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-Typeclasses-n_3a_10
ref	0	/	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#2e0d8202c5a48097752d760d3a1db6a7
ref	0	acc'	#coq-Typeclasses-acc_27__3a_14
ref	0	string_of_nat_aux	@Typeclasses
ref	0	acc'	#coq-Typeclasses-acc_27__3a_14
def	0	string_of_nat	coq-Typeclasses-string_of_nat
def	0	n	coq-Typeclasses-n_3a_16
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	string_of_nat_aux	#coq-Typeclasses-string_of_nat_aux
ref	0	n	#coq-Typeclasses-n_3a_16
ref	0	n	#coq-Typeclasses-n_3a_16
def	0	showNat	coq-Typeclasses-showNat
ref	0	Show	#coq-Typeclasses-Show
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	show	#coq-Typeclasses-show
ref	0	string_of_nat	#coq-Typeclasses-string_of_nat
ref	0	show	#coq-Typeclasses-show
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	showOne	coq-Typeclasses-showOne
def	0	A	coq-Typeclasses-A_3a_17
def	0	Show	coq-Typeclasses-H_3a_18
def	0	a	coq-Typeclasses-a_3a_19
ref	0	A	#coq-Typeclasses-A_3a_17
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	++	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#169ad156fbc6036a53a0338819a2b301
ref	0	show	#coq-Typeclasses-show
ref	0	a	#coq-Typeclasses-a_3a_19
ref	0	showOne	#coq-Typeclasses-showOne
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	showOne	#coq-Typeclasses-showOne
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	showTwo	coq-Typeclasses-showTwo
def	0	A	coq-Typeclasses-A_3a_20
def	0	B	coq-Typeclasses-B_3a_21
def	0	Show	coq-Typeclasses-H_3a_22
def	0	Show	coq-Typeclasses-H0_3a_23
def	0	a	coq-Typeclasses-a_3a_24
ref	0	A	#coq-Typeclasses-A_3a_20
def	0	b	coq-Typeclasses-b_3a_25
ref	0	B	#coq-Typeclasses-B_3a_21
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	++	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#169ad156fbc6036a53a0338819a2b301
ref	0	show	#coq-Typeclasses-show
ref	0	a	#coq-Typeclasses-a_3a_24
ref	0	++	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#169ad156fbc6036a53a0338819a2b301
ref	0	++	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#169ad156fbc6036a53a0338819a2b301
ref	0	show	#coq-Typeclasses-show
ref	0	b	#coq-Typeclasses-b_3a_25
ref	0	showTwo	#coq-Typeclasses-showTwo
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	showTwo	#coq-Typeclasses-showTwo
ref	0	Red	#coq-Typeclasses-Red
ref	0	Green	#coq-Typeclasses-Green
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	Eq	coq-Typeclasses-Eq
def	0	A	coq-Typeclasses-A_3a_26
def	0	eqb	coq-Typeclasses-eqb
ref	0	A	#coq-Typeclasses-A_3a_26
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	A	#coq-Typeclasses-A_3a_26
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
def	0	"	coq-Typeclasses-a81c4e8952ab6552a9e9bde13c42faca
ref	0	eqb	#coq-Typeclasses-eqb
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	eqBool	coq-Typeclasses-eqBool
ref	0	Eq	#coq-Typeclasses-Eq
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
ref	0	eqb	#coq-Typeclasses-eqb
def	0	b	coq-Typeclasses-b_3a_29
def	0	c	coq-Typeclasses-c_3a_30
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
ref	0	b	#coq-Typeclasses-b_3a_29
ref	0	c	#coq-Typeclasses-c_3a_30
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
def	0	eqNat	coq-Typeclasses-eqNat
ref	0	Eq	#coq-Typeclasses-Eq
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	eqb	#coq-Typeclasses-eqb
ref	0	Nat.eqb	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#Nat.eqb
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	showPair	coq-Typeclasses-showPair
def	0	A	coq-Typeclasses-A_3a_33
def	0	B	coq-Typeclasses-B_3a_34
def	0	Show	coq-Typeclasses-H_3a_35
def	0	Show	coq-Typeclasses-H0_3a_36
ref	0	Show	#coq-Typeclasses-Show
ref	0	A	#coq-Typeclasses-A_3a_33
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	B	#coq-Typeclasses-B_3a_34
ref	0	show	#coq-Typeclasses-show
def	0	p	coq-Typeclasses-p_3a_37
def	0	a	coq-Typeclasses-a_3a_38
def	0	b	coq-Typeclasses-b_3a_39
ref	0	p	#coq-Typeclasses-p_3a_37
ref	0	++	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#169ad156fbc6036a53a0338819a2b301
ref	0	show	#coq-Typeclasses-show
ref	0	a	#coq-Typeclasses-a_3a_38
ref	0	++	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#169ad156fbc6036a53a0338819a2b301
ref	0	++	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#169ad156fbc6036a53a0338819a2b301
ref	0	show	#coq-Typeclasses-show
ref	0	b	#coq-Typeclasses-b_3a_39
ref	0	++	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#169ad156fbc6036a53a0338819a2b301
ref	0	show	#coq-Typeclasses-show
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
def	0	eqPair	coq-Typeclasses-eqPair
def	0	A	coq-Typeclasses-A_3a_40
def	0	B	coq-Typeclasses-B_3a_41
def	0	Eq	coq-Typeclasses-H_3a_42
def	0	Eq	coq-Typeclasses-H0_3a_43
ref	0	Eq	#coq-Typeclasses-Eq
ref	0	A	#coq-Typeclasses-A_3a_40
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	B	#coq-Typeclasses-B_3a_41
ref	0	eqb	#coq-Typeclasses-eqb
def	0	p₁	coq-Typeclasses-p1_3a_44
def	0	p₂	coq-Typeclasses-p2_3a_45
def	0	p1a	coq-Typeclasses-p1a_3a_46
def	0	p1b	coq-Typeclasses-p1b_3a_47
ref	0	p₁	#coq-Typeclasses-p1_3a_44
def	0	p2a	coq-Typeclasses-p2a_3a_48
def	0	p2b	coq-Typeclasses-p2b_3a_49
ref	0	p₂	#coq-Typeclasses-p2_3a_45
ref	0	andb	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#andb
ref	0	p1a	#coq-Typeclasses-p1a_3a_46
ref	0	=?	#coq-Typeclasses-a81c4e8952ab6552a9e9bde13c42faca
ref	0	p2a	#coq-Typeclasses-p2a_3a_48
ref	0	p1b	#coq-Typeclasses-p1b_3a_47
ref	0	=?	#coq-Typeclasses-a81c4e8952ab6552a9e9bde13c42faca
ref	0	p2b	#coq-Typeclasses-p2b_3a_49
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	showListAux	coq-Typeclasses-showListAux
def	0	A	coq-Typeclasses-A_3a_50
def	0	s	coq-Typeclasses-s_3a_51
ref	0	A	#coq-Typeclasses-A_3a_50
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
def	0	l	coq-Typeclasses-l_3a_52
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	A	#coq-Typeclasses-A_3a_50
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	l	#coq-Typeclasses-l_3a_52
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	cons	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#cons
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	s	#coq-Typeclasses-s_3a_51
ref	0	cons	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#cons
ref	0	append	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#append
ref	0	append	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#append
ref	0	s	#coq-Typeclasses-s_3a_51
ref	0	showListAux	@Typeclasses
ref	0	s	#coq-Typeclasses-s_3a_51
def	0	showList	coq-Typeclasses-showList
def	0	A	coq-Typeclasses-A_3a_55
def	0	Show	coq-Typeclasses-H_3a_56
ref	0	Show	#coq-Typeclasses-Show
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	A	#coq-Typeclasses-A_3a_55
ref	0	show	#coq-Typeclasses-show
def	0	l	coq-Typeclasses-l_3a_57
ref	0	append	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#append
ref	0	append	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#append
ref	0	showListAux	#coq-Typeclasses-showListAux
ref	0	show	#coq-Typeclasses-show
ref	0	l	#coq-Typeclasses-l_3a_57
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	OrdBad	coq-Typeclasses-OrdBad
def	0	A	coq-Typeclasses-A_3a_58
def	0	eqbad	coq-Typeclasses-eqbad
ref	0	A	#coq-Typeclasses-A_3a_58
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	A	#coq-Typeclasses-A_3a_58
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
def	0	lebad	coq-Typeclasses-lebad
ref	0	A	#coq-Typeclasses-A_3a_58
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	A	#coq-Typeclasses-A_3a_58
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
def	0	lt	coq-Typeclasses-lt
def	0	A	coq-Typeclasses-A_3a_62
def	0	Eq	coq-Typeclasses-H_3a_63
def	0	OrdBad	coq-Typeclasses-H0_3a_64
def	0	x	coq-Typeclasses-x_3a_65
def	0	y	coq-Typeclasses-y_3a_66
ref	0	A	#coq-Typeclasses-A_3a_62
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
ref	0	andb	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#andb
ref	0	lebad	#coq-Typeclasses-lebad
ref	0	x	#coq-Typeclasses-x_3a_65
ref	0	y	#coq-Typeclasses-y_3a_66
ref	0	negb	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#negb
ref	0	eqbad	#coq-Typeclasses-eqbad
ref	0	x	#coq-Typeclasses-x_3a_65
ref	0	y	#coq-Typeclasses-y_3a_66
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
def	0	Ord	coq-Typeclasses-Ord
def	0	A	coq-Typeclasses-A_3a_67
def	0	Eq	coq-Typeclasses-H_3a_68
def	0	le	coq-Typeclasses-le
ref	0	A	#coq-Typeclasses-A_3a_67
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	A	#coq-Typeclasses-A_3a_67
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
def	0	"	coq-Typeclasses-bda2db261b3d9c2f14064c86fb7903c2
ref	0	le	#coq-Typeclasses-le
ref	0	Ord	#coq-Typeclasses-Ord
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
def	0	natOrd	coq-Typeclasses-natOrd
ref	0	Ord	#coq-Typeclasses-Ord
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	le	#coq-Typeclasses-le
ref	0	Nat.leb	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#Nat.leb
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
def	0	max	coq-Typeclasses-max
def	0	A	coq-Typeclasses-A_3a_71
def	0	Eq	coq-Typeclasses-H_3a_72
def	0	Ord	coq-Typeclasses-H1_3a_74
def	0	x	coq-Typeclasses-x_3a_75
def	0	y	coq-Typeclasses-y_3a_76
ref	0	A	#coq-Typeclasses-A_3a_71
ref	0	A	#coq-Typeclasses-A_3a_71
ref	0	le	#coq-Typeclasses-le
ref	0	x	#coq-Typeclasses-x_3a_75
ref	0	y	#coq-Typeclasses-y_3a_76
ref	0	y	#coq-Typeclasses-y_3a_76
ref	0	x	#coq-Typeclasses-x_3a_75
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
def	0	showOne1	coq-Typeclasses-showOne1
def	0	Show	coq-Typeclasses-H_3a_78
def	0	A	coq-Typeclasses-A_3a_77
def	0	a	coq-Typeclasses-a_3a_79
ref	0	A	#coq-Typeclasses-A_3a_77
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	++	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#169ad156fbc6036a53a0338819a2b301
ref	0	show	#coq-Typeclasses-show
ref	0	a	#coq-Typeclasses-a_3a_79
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
def	0	showOne2	coq-Typeclasses-showOne2
def	0	_	coq-Typeclasses-H_3a_81
ref	0	Show	#coq-Typeclasses-Show
def	0	A	coq-Typeclasses-A_3a_80
def	0	a	coq-Typeclasses-a_3a_82
ref	0	A	#coq-Typeclasses-A_3a_80
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	++	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#169ad156fbc6036a53a0338819a2b301
ref	0	show	#coq-Typeclasses-show
ref	0	a	#coq-Typeclasses-a_3a_82
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
def	0	showOne3	coq-Typeclasses-showOne3
def	0	H	coq-Typeclasses-H_3a_84
ref	0	Show	#coq-Typeclasses-Show
def	0	A	coq-Typeclasses-A_3a_83
def	0	a	coq-Typeclasses-a_3a_85
ref	0	A	#coq-Typeclasses-A_3a_83
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	++	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#169ad156fbc6036a53a0338819a2b301
ref	0	show	#coq-Typeclasses-show
ref	0	a	#coq-Typeclasses-a_3a_85
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
def	0	showOne4	coq-Typeclasses-showOne4
def	0	Show	coq-Typeclasses-H_3a_87
def	0	a	coq-Typeclasses-a_3a_88
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	++	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#169ad156fbc6036a53a0338819a2b301
ref	0	show	#coq-Typeclasses-show
ref	0	a	#coq-Typeclasses-a_3a_88
"#

/-- Links of the Coq block `(links := 22)`. -/
def b22 : String := r#"
def	0	max1	coq-Typeclasses-max1
def	0	Ord	coq-Typeclasses-H0_3a_91
def	0	A	coq-Typeclasses-A_3a_89
def	0	x	coq-Typeclasses-x_3a_92
def	0	y	coq-Typeclasses-y_3a_93
ref	0	A	#coq-Typeclasses-A_3a_89
ref	0	le	#coq-Typeclasses-le
ref	0	x	#coq-Typeclasses-x_3a_92
ref	0	y	#coq-Typeclasses-y_3a_93
ref	0	y	#coq-Typeclasses-y_3a_93
ref	0	x	#coq-Typeclasses-x_3a_92
"#

/-- Links of the Coq block `(links := 23)`. -/
def b23 : String := r#"
ref	0	Ord	#coq-Typeclasses-Ord
"#

/-- Links of the Coq block `(links := 24)`. -/
def b24 : String := r#"
def	0	commutativity_property	coq-Typeclasses-commutativity_property
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	commutativity_property	#coq-Typeclasses-commutativity_property
"#

/-- Links of the Coq block `(links := 25)`. -/
def b25 : String := r#"
def	0	implicit_fun	coq-Typeclasses-implicit_fun
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
"#

/-- Links of the Coq block `(links := 26)`. -/
def b26 : String := r#"
ref	0	implicit_fun	#coq-Typeclasses-implicit_fun
"#

/-- Links of the Coq block `(links := 27)`. -/
def b27 : String := r#"
def	0	implicit_fun1	coq-Typeclasses-implicit_fun1
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	1	implicit_fun1	#coq-Typeclasses-implicit_fun1
"#

/-- Links of the Coq block `(links := 28)`. -/
def b28 : String := r#"
def	0	Point	coq-Typeclasses-Point
def	0	px	coq-Typeclasses-px
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	py	coq-Typeclasses-py
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
"#

/-- Links of the Coq block `(links := 29)`. -/
def b29 : String := r#"
ref	0	Build_Point	@Typeclasses
"#

/-- Links of the Coq block `(links := 30)`. -/
def b30 : String := r#"
ref	0	px	#coq-Typeclasses-px
ref	0	py	#coq-Typeclasses-py
ref	0	py	#coq-Typeclasses-py
ref	0	px	#coq-Typeclasses-px
"#

/-- Links of the Coq block `(links := 31)`. -/
def b31 : String := r#"
def	0	r	coq-Typeclasses-r
ref	0	Point	#coq-Typeclasses-Point
ref	0	px	#coq-Typeclasses-px
ref	0	py	#coq-Typeclasses-py
ref	0	r	#coq-Typeclasses-r
ref	0	px	#coq-Typeclasses-px
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	r	#coq-Typeclasses-r
ref	0	py	#coq-Typeclasses-py
"#

/-- Links of the Coq block `(links := 32)`. -/
def b32 : String := r#"
def	0	LabeledPoint	coq-Typeclasses-LabeledPoint
def	0	A	coq-Typeclasses-A_3a_103
def	0	lx	coq-Typeclasses-lx
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	ly	coq-Typeclasses-ly
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	label	coq-Typeclasses-label
ref	0	A	#coq-Typeclasses-A_3a_103
"#

/-- Links of the Coq block `(links := 33)`. -/
def b33 : String := r#"
ref	0	lx	#coq-Typeclasses-lx
ref	0	ly	#coq-Typeclasses-ly
ref	0	label	#coq-Typeclasses-label
"#

/-- Links of the Coq block `(links := 34)`. -/
def b34 : String := r#"
def	0	eg₄₂	coq-Typeclasses-eg42
ref	0	show	#coq-Typeclasses-show
"#

/-- Links of the Coq block `(links := 35)`. -/
def b35 : String := r#"
ref	0	show	#coq-Typeclasses-show
"#

/-- Links of the Coq block `(links := 36)`. -/
def b36 : String := r#"
ref	0	show	#coq-Typeclasses-show
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
"#

/-- Links of the Coq block `(links := 37)`. -/
def b37 : String := r#"
def	0	EqDec	coq-Typeclasses-EqDec
def	0	A	coq-Typeclasses-A_3a_108
def	0	H	coq-Typeclasses-H_3a_109
ref	0	Eq	#coq-Typeclasses-Eq
ref	0	A	#coq-Typeclasses-A_3a_108
def	0	eqb_eq	coq-Typeclasses-eqb_eq
def	0	x	coq-Typeclasses-x_3a_111
def	0	y	coq-Typeclasses-y_3a_112
ref	0	x	#coq-Typeclasses-x_3a_111
ref	0	=?	#coq-Typeclasses-a81c4e8952ab6552a9e9bde13c42faca
ref	0	y	#coq-Typeclasses-y_3a_112
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	x	#coq-Typeclasses-x_3a_111
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y	#coq-Typeclasses-y_3a_112
"#

/-- Links of the Coq block `(links := 38)`. -/
def b38 : String := r#"
def	0	eqdecNat	coq-Typeclasses-eqdecNat
ref	0	EqDec	#coq-Typeclasses-EqDec
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	eqb_eq	#coq-Typeclasses-eqb_eq
ref	0	Nat.eqb_eq	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#Nat.eqb_eq
"#

/-- Links of the Coq block `(links := 39)`. -/
def b39 : String := r#"
def	0	eqdecBool'	coq-Typeclasses-eqdecBool_27_
ref	0	EqDec	#coq-Typeclasses-EqDec
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
ref	0	iff	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#iff
"#

/-- Links of the Coq block `(links := 40)`. -/
def b40 : String := r#"
def	0	eqb_fact	coq-Typeclasses-eqb_fact
def	0	EqDec	coq-Typeclasses-H0_3a_116
def	0	A	coq-Typeclasses-A_3a_114
def	0	x	coq-Typeclasses-x_3a_117
def	0	y	coq-Typeclasses-y_3a_118
def	0	z	coq-Typeclasses-z_3a_119
ref	0	A	#coq-Typeclasses-A_3a_114
ref	0	x	#coq-Typeclasses-x_3a_117
ref	0	=?	#coq-Typeclasses-a81c4e8952ab6552a9e9bde13c42faca
ref	0	y	#coq-Typeclasses-y_3a_118
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	y	#coq-Typeclasses-y_3a_118
ref	0	=?	#coq-Typeclasses-a81c4e8952ab6552a9e9bde13c42faca
ref	0	z	#coq-Typeclasses-z_3a_119
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x	#coq-Typeclasses-x_3a_117
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	z	#coq-Typeclasses-z_3a_119
ref	0	eqb_eq	#coq-Typeclasses-eqb_eq
ref	0	eqb_eq	#coq-Typeclasses-eqb_eq
"#

/-- Links of the Coq block `(links := 41)`. -/
def b41 : String := r#"
ref	0	Relations.Relation_Definitions	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Relations.Relation_Definitions.html#
def	0	Reflexive	coq-Typeclasses-Reflexive
def	0	A	coq-Typeclasses-A_3a_120
def	0	R	coq-Typeclasses-R_3a_121
ref	0	relation	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Relations.Relation_Definitions.html#relation
ref	0	A	#coq-Typeclasses-A_3a_120
def	0	reflexivity	coq-Typeclasses-reflexivity
def	0	x	coq-Typeclasses-x_3a_123
ref	0	R	#coq-Typeclasses-R_3a_121
ref	0	x	#coq-Typeclasses-x_3a_123
ref	0	x	#coq-Typeclasses-x_3a_123
def	0	Transitive	coq-Typeclasses-Transitive
def	0	A	coq-Typeclasses-A_3a_125
def	0	R	coq-Typeclasses-R_3a_126
ref	0	relation	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Relations.Relation_Definitions.html#relation
ref	0	A	#coq-Typeclasses-A_3a_125
def	0	transitivity	coq-Typeclasses-transitivity
def	0	x	coq-Typeclasses-x_3a_128
def	0	y	coq-Typeclasses-y_3a_129
def	0	z	coq-Typeclasses-z_3a_130
ref	0	R	#coq-Typeclasses-R_3a_126
ref	0	x	#coq-Typeclasses-x_3a_128
ref	0	y	#coq-Typeclasses-y_3a_129
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-Typeclasses-R_3a_126
ref	0	y	#coq-Typeclasses-y_3a_129
ref	0	z	#coq-Typeclasses-z_3a_130
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-Typeclasses-R_3a_126
ref	0	x	#coq-Typeclasses-x_3a_128
ref	0	z	#coq-Typeclasses-z_3a_130
def	0	trans3	coq-Typeclasses-trans3
def	0	Transitive	coq-Typeclasses-H_3a_134
def	0	A	coq-Typeclasses-A_3a_132
def	0	R	coq-Typeclasses-R_3a_133
ref	0	R	#coq-Typeclasses-R_3a_133
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-Typeclasses-R_3a_133
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-Typeclasses-R_3a_133
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-Typeclasses-R_3a_133
ref	0	transitivity	#coq-Typeclasses-transitivity
ref	0	transitivity	#coq-Typeclasses-transitivity
def	0	PreOrder	coq-Typeclasses-PreOrder
def	0	A	coq-Typeclasses-A_3a_139
def	0	R	coq-Typeclasses-R_3a_140
ref	0	relation	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Relations.Relation_Definitions.html#relation
ref	0	A	#coq-Typeclasses-A_3a_139
def	0	PreOrder_Reflexive	coq-Typeclasses-PreOrder_Reflexive
ref	0	Reflexive	#coq-Typeclasses-Reflexive
ref	0	A	#coq-Typeclasses-A_3a_139
ref	0	R	#coq-Typeclasses-R_3a_140
def	0	PreOrder_Transitive	coq-Typeclasses-PreOrder_Transitive
ref	0	Transitive	#coq-Typeclasses-Transitive
ref	0	A	#coq-Typeclasses-A_3a_139
ref	0	R	#coq-Typeclasses-R_3a_140
"#

/-- Links of the Coq block `(links := 42)`. -/
def b42 : String := r#"
def	0	trans3_pre	coq-Typeclasses-trans3_pre
def	0	PreOrder	coq-Typeclasses-H_3a_146
def	0	A	coq-Typeclasses-A_3a_144
def	0	R	coq-Typeclasses-R_3a_145
ref	0	R	#coq-Typeclasses-R_3a_145
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-Typeclasses-R_3a_145
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-Typeclasses-R_3a_145
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-Typeclasses-R_3a_145
ref	0	trans3	#coq-Typeclasses-trans3
"#

/-- Links of the Coq block `(links := 43)`. -/
def b43 : String := r#"
ref	0	ssreflect	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.ssr.ssreflect.html#
ref	0	ssrbool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.ssr.ssrbool.html#
"#

/-- Links of the Coq block `(links := 44)`. -/
def b44 : String := r#"
def	0	Dec	coq-Typeclasses-Dec
def	0	P	coq-Typeclasses-P_3a_151
def	0	dec	coq-Typeclasses-dec
ref	0	decidable	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.ssr.ssrbool.html#decidable
ref	0	P	#coq-Typeclasses-P_3a_151
"#

/-- Links of the Coq block `(links := 45)`. -/
def b45 : String := r#"
def	0	EqDec__Dec	coq-Typeclasses-EqDec__Dec
def	0	A	coq-Typeclasses-A_3a_154
def	0	H	coq-Typeclasses-H_3a_156
ref	0	EqDec	#coq-Typeclasses-EqDec
ref	0	A	#coq-Typeclasses-A_3a_154
def	0	x	coq-Typeclasses-x_3a_157
def	0	y	coq-Typeclasses-y_3a_158
ref	0	A	#coq-Typeclasses-A_3a_154
ref	0	Dec	#coq-Typeclasses-Dec
ref	0	x	#coq-Typeclasses-x_3a_157
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y	#coq-Typeclasses-y_3a_158
ref	0	decidable	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.ssr.ssrbool.html#decidable
ref	0	=?	#coq-Typeclasses-a81c4e8952ab6552a9e9bde13c42faca
ref	0	eqb_eq	#coq-Typeclasses-eqb_eq
ref	0	eqb_eq	#coq-Typeclasses-eqb_eq
"#

/-- Links of the Coq block `(links := 46)`. -/
def b46 : String := r#"
def	0	Dec_conj	coq-Typeclasses-Dec_conj
def	0	P	coq-Typeclasses-P_3a_159
def	0	Q	coq-Typeclasses-Q_3a_160
def	0	H	coq-Typeclasses-H_3a_161
ref	0	Dec	#coq-Typeclasses-Dec
ref	0	P	#coq-Typeclasses-P_3a_159
def	0	I	coq-Typeclasses-I_3a_162
ref	0	Dec	#coq-Typeclasses-Dec
ref	0	Q	#coq-Typeclasses-Q_3a_160
ref	0	Dec	#coq-Typeclasses-Dec
ref	0	P	#coq-Typeclasses-P_3a_159
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	Q	#coq-Typeclasses-Q_3a_160
ref	0	decidable	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.ssr.ssrbool.html#decidable
"#

/-- Links of the Coq block `(links := 47)`. -/
def b47 : String := r#"
def	0	All	coq-Typeclasses-All
def	0	T	coq-Typeclasses-T_3a_163
def	0	P	coq-Typeclasses-P_3a_164
ref	0	T	#coq-Typeclasses-T_3a_163
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	l	coq-Typeclasses-l_3a_165
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	T	#coq-Typeclasses-T_3a_163
ref	0	l	#coq-Typeclasses-l_3a_165
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	True	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#True
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	P	#coq-Typeclasses-P_3a_164
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	All	@Typeclasses
ref	0	P	#coq-Typeclasses-P_3a_164
"#

/-- Links of the Coq block `(links := 48)`. -/
def b48 : String := r#"
def	0	"	coq-Typeclasses-835dedd06fe03518896dcafa3563a66c
ref	0	dec	#coq-Typeclasses-dec
ref	0	left	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#left
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	right	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#right
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
"#

/-- Links of the Coq block `(links := 49)`. -/
def b49 : String := r#"
def	0	silly_fun1	coq-Typeclasses-silly_fun1
def	0	x	coq-Typeclasses-x_3a_168
def	0	y	coq-Typeclasses-y_3a_169
def	0	z	coq-Typeclasses-z_3a_170
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	if	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.ssr.ssreflect.html#::boolean_if_scope:'if'_x_'then'_x_'else'_x
ref	0	andb	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#andb
ref	0	x	#coq-Typeclasses-x_3a_168
ref	0	=?	#coq-Typeclasses-a81c4e8952ab6552a9e9bde13c42faca
ref	0	y	#coq-Typeclasses-y_3a_169
ref	0	andb	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#andb
ref	0	y	#coq-Typeclasses-y_3a_169
ref	0	=?	#coq-Typeclasses-a81c4e8952ab6552a9e9bde13c42faca
ref	0	z	#coq-Typeclasses-z_3a_170
ref	0	x	#coq-Typeclasses-x_3a_168
ref	0	=?	#coq-Typeclasses-a81c4e8952ab6552a9e9bde13c42faca
ref	0	z	#coq-Typeclasses-z_3a_170
ref	0	then	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.ssr.ssreflect.html#::boolean_if_scope:'if'_x_'then'_x_'else'_x
ref	0	else	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.ssr.ssreflect.html#::boolean_if_scope:'if'_x_'then'_x_'else'_x
"#

/-- Links of the Coq block `(links := 50)`. -/
def b50 : String := r#"
def	0	silly_fun2	coq-Typeclasses-silly_fun2
def	0	x	coq-Typeclasses-x_3a_171
def	0	y	coq-Typeclasses-y_3a_172
def	0	z	coq-Typeclasses-z_3a_173
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	if	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.ssr.ssreflect.html#::boolean_if_scope:'if'_x_'then'_x_'else'_x
ref	0	(	#coq-Typeclasses-835dedd06fe03518896dcafa3563a66c
ref	0	x	#coq-Typeclasses-x_3a_171
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y	#coq-Typeclasses-y_3a_172
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	y	#coq-Typeclasses-y_3a_172
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	z	#coq-Typeclasses-z_3a_173
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	x	#coq-Typeclasses-x_3a_171
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	z	#coq-Typeclasses-z_3a_173
ref	0	)?	#coq-Typeclasses-835dedd06fe03518896dcafa3563a66c
ref	0	then	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.ssr.ssreflect.html#::boolean_if_scope:'if'_x_'then'_x_'else'_x
ref	0	else	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.ssr.ssreflect.html#::boolean_if_scope:'if'_x_'then'_x_'else'_x
"#

/-- Links of the Coq block `(links := 51)`. -/
def b51 : String := r#"
def	0	optionMonad	coq-Typeclasses-optionMonad
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
def	0	T	coq-Typeclasses-T_3a_174
def	0	x	coq-Typeclasses-x_3a_175
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	x	#coq-Typeclasses-x_3a_175
def	0	T	coq-Typeclasses-T_3a_176
def	0	U	coq-Typeclasses-U_3a_177
def	0	m	coq-Typeclasses-m_3a_178
def	0	f	coq-Typeclasses-f_3a_179
ref	0	m	#coq-Typeclasses-m_3a_178
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	f	#coq-Typeclasses-f_3a_179
"#

/-- Links of the Coq block `(links := 52)`. -/
def b52 : String := r#"
def	0	nth_opt	coq-Typeclasses-nth_opt
def	0	A	coq-Typeclasses-A_3a_181
def	0	n	coq-Typeclasses-n_3a_182
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	l	coq-Typeclasses-l_3a_183
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	A	#coq-Typeclasses-A_3a_181
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	A	#coq-Typeclasses-A_3a_181
ref	0	l	#coq-Typeclasses-l_3a_183
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	if	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.ssr.ssreflect.html#::boolean_if_scope:'if'_x_'then'_x_'else'_x
ref	0	n	#coq-Typeclasses-n_3a_182
ref	0	=?	#coq-Typeclasses-a81c4e8952ab6552a9e9bde13c42faca
ref	0	then	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.ssr.ssreflect.html#::boolean_if_scope:'if'_x_'then'_x_'else'_x
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	else	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.ssr.ssreflect.html#::boolean_if_scope:'if'_x_'then'_x_'else'_x
ref	0	nth_opt	@Typeclasses
ref	0	n	#coq-Typeclasses-n_3a_182
ref	0	-	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'-'_x
"#

/-- Links of the Coq block `(links := 53)`. -/
def b53 : String := r#"
def	0	sum3	coq-Typeclasses-sum3
def	0	l	coq-Typeclasses-l_3a_186
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	x₀	coq-Typeclasses-x0_3a_187
ref	0	nth_opt	#coq-Typeclasses-nth_opt
ref	0	l	#coq-Typeclasses-l_3a_186
def	0	x₁	coq-Typeclasses-x1_3a_188
ref	0	nth_opt	#coq-Typeclasses-nth_opt
ref	0	l	#coq-Typeclasses-l_3a_186
def	0	x₂	coq-Typeclasses-x2_3a_189
ref	0	nth_opt	#coq-Typeclasses-nth_opt
ref	0	l	#coq-Typeclasses-l_3a_186
ref	0	x₀	#coq-Typeclasses-x0_3a_187
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	x₁	#coq-Typeclasses-x1_3a_188
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	x₂	#coq-Typeclasses-x2_3a_189
"#

/-- Links of the Coq block `(links := 54)`. -/
def b54 : String := r#"
def	0	liftM	coq-Typeclasses-liftM
def	0	m	coq-Typeclasses-m_3a_190
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	M	coq-Typeclasses-M_3a_191
ref	0	m	#coq-Typeclasses-m_3a_190
def	0	T	coq-Typeclasses-T_3a_192
def	0	U	coq-Typeclasses-U_3a_193
def	0	f	coq-Typeclasses-f_3a_194
ref	0	T	#coq-Typeclasses-T_3a_192
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	U	#coq-Typeclasses-U_3a_193
ref	0	m	#coq-Typeclasses-m_3a_190
ref	0	T	#coq-Typeclasses-T_3a_192
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	m	#coq-Typeclasses-m_3a_190
ref	0	U	#coq-Typeclasses-U_3a_193
def	0	x	coq-Typeclasses-x_3a_195
ref	0	x	#coq-Typeclasses-x_3a_195
def	0	x	coq-Typeclasses-x_3a_196
ref	0	f	#coq-Typeclasses-f_3a_194
ref	0	x	#coq-Typeclasses-x_3a_196
def	0	liftM2	coq-Typeclasses-liftM2
def	0	m	coq-Typeclasses-m_3a_197
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	M	coq-Typeclasses-M_3a_198
ref	0	m	#coq-Typeclasses-m_3a_197
def	0	T	coq-Typeclasses-T_3a_199
def	0	U	coq-Typeclasses-U_3a_200
def	0	V	coq-Typeclasses-V_3a_201
def	0	f	coq-Typeclasses-f_3a_202
ref	0	T	#coq-Typeclasses-T_3a_199
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	U	#coq-Typeclasses-U_3a_200
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	V	#coq-Typeclasses-V_3a_201
ref	0	m	#coq-Typeclasses-m_3a_197
ref	0	T	#coq-Typeclasses-T_3a_199
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	m	#coq-Typeclasses-m_3a_197
ref	0	U	#coq-Typeclasses-U_3a_200
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	m	#coq-Typeclasses-m_3a_197
ref	0	V	#coq-Typeclasses-V_3a_201
def	0	x	coq-Typeclasses-x_3a_203
def	0	y	coq-Typeclasses-y_3a_204
ref	0	x	#coq-Typeclasses-x_3a_203
def	0	x	coq-Typeclasses-x_3a_205
ref	0	liftM	#coq-Typeclasses-liftM
ref	0	f	#coq-Typeclasses-f_3a_202
ref	0	x	#coq-Typeclasses-x_3a_205
ref	0	y	#coq-Typeclasses-y_3a_204
def	0	liftM3	coq-Typeclasses-liftM3
def	0	m	coq-Typeclasses-m_3a_206
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	M	coq-Typeclasses-M_3a_207
ref	0	m	#coq-Typeclasses-m_3a_206
def	0	T	coq-Typeclasses-T_3a_208
def	0	U	coq-Typeclasses-U_3a_209
def	0	V	coq-Typeclasses-V_3a_210
def	0	W	coq-Typeclasses-W_3a_211
def	0	f	coq-Typeclasses-f_3a_212
ref	0	T	#coq-Typeclasses-T_3a_208
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	U	#coq-Typeclasses-U_3a_209
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	V	#coq-Typeclasses-V_3a_210
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	W	#coq-Typeclasses-W_3a_211
ref	0	m	#coq-Typeclasses-m_3a_206
ref	0	T	#coq-Typeclasses-T_3a_208
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	m	#coq-Typeclasses-m_3a_206
ref	0	U	#coq-Typeclasses-U_3a_209
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	m	#coq-Typeclasses-m_3a_206
ref	0	V	#coq-Typeclasses-V_3a_210
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	m	#coq-Typeclasses-m_3a_206
ref	0	W	#coq-Typeclasses-W_3a_211
def	0	x	coq-Typeclasses-x_3a_213
def	0	y	coq-Typeclasses-y_3a_214
def	0	z	coq-Typeclasses-z_3a_215
ref	0	x	#coq-Typeclasses-x_3a_213
def	0	x	coq-Typeclasses-x_3a_216
ref	0	liftM2	#coq-Typeclasses-liftM2
ref	0	f	#coq-Typeclasses-f_3a_212
ref	0	x	#coq-Typeclasses-x_3a_216
ref	0	y	#coq-Typeclasses-y_3a_214
ref	0	z	#coq-Typeclasses-z_3a_215
"#

/-- Links of the Coq block `(links := 55)`. -/
def b55 : String := r#"
def	0	sum3opt	coq-Typeclasses-sum3opt
def	0	n₁	coq-Typeclasses-n1_3a_217
def	0	n₂	coq-Typeclasses-n2_3a_218
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	x₁	coq-Typeclasses-x1_3a_219
ref	0	n₁	#coq-Typeclasses-n1_3a_217
def	0	x₂	coq-Typeclasses-x2_3a_220
ref	0	n₂	#coq-Typeclasses-n2_3a_218
ref	0	x₁	#coq-Typeclasses-x1_3a_219
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	x₂	#coq-Typeclasses-x2_3a_220
"#

/-- Links of the Coq block `(links := 56)`. -/
def b56 : String := r#"
def	0	sum3opt'	coq-Typeclasses-sum3opt_27_
def	0	n₁	coq-Typeclasses-n1_3a_221
def	0	n₂	coq-Typeclasses-n2_3a_222
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	liftM2	#coq-Typeclasses-liftM2
ref	0	plus	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#plus
ref	0	n₁	#coq-Typeclasses-n1_3a_221
ref	0	n₂	#coq-Typeclasses-n2_3a_222
"#

/-- Links of the Coq block `(links := 57)`. -/
def b57 : String := r#"
ref	0	eqb	#coq-Typeclasses-eqb
"#

/-- Links of the Coq block `(links := 58)`. -/
def b58 : String := r#"
def	0	foo	coq-Typeclasses-foo
def	0	x	coq-Typeclasses-x_3a_223
ref	0	if	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.ssr.ssreflect.html#::boolean_if_scope:'if'_x_'then'_x_'else'_x
ref	0	x	#coq-Typeclasses-x_3a_223
ref	0	=?	#coq-Typeclasses-a81c4e8952ab6552a9e9bde13c42faca
ref	0	x	#coq-Typeclasses-x_3a_223
ref	0	then	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.ssr.ssreflect.html#::boolean_if_scope:'if'_x_'then'_x_'else'_x
ref	0	else	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.ssr.ssreflect.html#::boolean_if_scope:'if'_x_'then'_x_'else'_x
"#

/-- Links of the Coq block `(links := 59)`. -/
def b59 : String := r#"
ref	0	foo	#coq-Typeclasses-foo
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
"#

/-- Links of the Coq block `(links := 60)`. -/
def b60 : String := r#"
def	0	baz	coq-Typeclasses-baz
def	0	Baz	coq-Typeclasses-Baz
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	baz	@Typeclasses
def	0	baz1	coq-Typeclasses-baz1
ref	0	Show	#coq-Typeclasses-Show
ref	0	baz	#coq-Typeclasses-baz
ref	0	show	#coq-Typeclasses-show
def	0	b	coq-Typeclasses-b_3a_226
ref	0	b	#coq-Typeclasses-b_3a_226
ref	0	Baz	#coq-Typeclasses-Baz
ref	0	++	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#169ad156fbc6036a53a0338819a2b301
ref	0	show	#coq-Typeclasses-show
def	0	baz2	coq-Typeclasses-baz2
ref	0	Show	#coq-Typeclasses-Show
ref	0	baz	#coq-Typeclasses-baz
ref	0	show	#coq-Typeclasses-show
def	0	b	coq-Typeclasses-b_3a_228
ref	0	b	#coq-Typeclasses-b_3a_228
ref	0	Baz	#coq-Typeclasses-Baz
ref	0	++	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#169ad156fbc6036a53a0338819a2b301
ref	0	show	#coq-Typeclasses-show
ref	0	++	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#169ad156fbc6036a53a0338819a2b301
ref	0	show	#coq-Typeclasses-show
ref	0	Baz	#coq-Typeclasses-Baz
"#

/-- Links of the Coq block `(links := 61)`. -/
def b61 : String := r#"
ref	0	baz1	#coq-Typeclasses-baz1
ref	0	show	#coq-Typeclasses-show
ref	0	Baz	#coq-Typeclasses-Baz
"#

/-- Links of the Coq block `(links := 62)`. -/
def b62 : String := r#"
def	0	baz3	coq-Typeclasses-baz3
ref	0	Show	#coq-Typeclasses-Show
ref	0	baz	#coq-Typeclasses-baz
ref	0	show	#coq-Typeclasses-show
def	0	b	coq-Typeclasses-b_3a_230
ref	0	b	#coq-Typeclasses-b_3a_230
ref	0	Baz	#coq-Typeclasses-Baz
ref	0	++	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#169ad156fbc6036a53a0338819a2b301
ref	0	show	#coq-Typeclasses-show
def	0	baz4	coq-Typeclasses-baz4
ref	0	Show	#coq-Typeclasses-Show
ref	0	baz	#coq-Typeclasses-baz
ref	0	show	#coq-Typeclasses-show
def	0	b	coq-Typeclasses-b_3a_232
ref	0	b	#coq-Typeclasses-b_3a_232
ref	0	Baz	#coq-Typeclasses-Baz
ref	0	++	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#169ad156fbc6036a53a0338819a2b301
ref	0	show	#coq-Typeclasses-show
ref	0	show	#coq-Typeclasses-show
ref	0	Baz	#coq-Typeclasses-Baz
"#

/-- Links of the Coq block `(links := 63)`. -/
def b63 : String := r#"
ref	0	baz1	#coq-Typeclasses-baz1
ref	0	show	#coq-Typeclasses-show
ref	0	Baz	#coq-Typeclasses-Baz
"#

/-- Links of the Coq block `(links := 64)`. -/
def b64 : String := r#"
def	0	bar	coq-Typeclasses-bar
def	0	Bar	coq-Typeclasses-Bar
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	bar	@Typeclasses
def	0	eqBar	coq-Typeclasses-eqBar
ref	0	(	#coq-Typeclasses-a81c4e8952ab6552a9e9bde13c42faca
ref	0	Bar	#coq-Typeclasses-Bar
ref	0	)	#coq-Typeclasses-a81c4e8952ab6552a9e9bde13c42faca
ref	0	=?	#coq-Typeclasses-a81c4e8952ab6552a9e9bde13c42faca
ref	0	(	#coq-Typeclasses-a81c4e8952ab6552a9e9bde13c42faca
ref	0	Bar	#coq-Typeclasses-Bar
ref	0	)	#coq-Typeclasses-a81c4e8952ab6552a9e9bde13c42faca
def	0	ordBarList	coq-Typeclasses-ordBarList
ref	0	le	#coq-Typeclasses-le
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	Bar	#coq-Typeclasses-Bar
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	Bar	#coq-Typeclasses-Bar
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
"#

/-- Links of the Coq block `(links := 65)`. -/
def b65 : String := r#"
def	0	MyMap	coq-Typeclasses-MyMap
def	0	A	coq-Typeclasses-A_3a_236
def	0	B	coq-Typeclasses-B_3a_237
def	0	mymap	coq-Typeclasses-mymap
ref	0	A	#coq-Typeclasses-A_3a_236
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	B	#coq-Typeclasses-B_3a_237
"#

/-- Links of the Coq block `(links := 66)`. -/
def b66 : String := r#"
def	0	MyMap1	coq-Typeclasses-MyMap1
ref	0	MyMap	#coq-Typeclasses-MyMap
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	mymap	#coq-Typeclasses-mymap
def	0	b	coq-Typeclasses-b_3a_240
ref	0	if	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.ssr.ssreflect.html#::boolean_if_scope:'if'_x_'then'_x_'else'_x
ref	0	b	#coq-Typeclasses-b_3a_240
ref	0	then	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.ssr.ssreflect.html#::boolean_if_scope:'if'_x_'then'_x_'else'_x
ref	0	else	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.ssr.ssreflect.html#::boolean_if_scope:'if'_x_'then'_x_'else'_x
"#

/-- Links of the Coq block `(links := 67)`. -/
def b67 : String := r#"
def	0	MyMap2	coq-Typeclasses-MyMap2
ref	0	MyMap	#coq-Typeclasses-MyMap
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	mymap	#coq-Typeclasses-mymap
def	0	n	coq-Typeclasses-n_3a_241
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	if	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.ssr.ssreflect.html#::boolean_if_scope:'if'_x_'then'_x_'else'_x
ref	0	le	#coq-Typeclasses-le
ref	0	n	#coq-Typeclasses-n_3a_241
ref	0	then	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.ssr.ssreflect.html#::boolean_if_scope:'if'_x_'then'_x_'else'_x
ref	0	else	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.ssr.ssreflect.html#::boolean_if_scope:'if'_x_'then'_x_'else'_x
def	0	e₁	coq-Typeclasses-e1
ref	0	mymap	#coq-Typeclasses-mymap
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	e₁	#coq-Typeclasses-e1
def	0	e₂	coq-Typeclasses-e2
ref	0	mymap	#coq-Typeclasses-mymap
ref	0	e₂	#coq-Typeclasses-e2
"#

/-- Links of the Coq block `(links := 68)`. -/
def b68 : String := r#"
def	0	e₃	coq-Typeclasses-e3
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	mymap	#coq-Typeclasses-mymap
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
"#

/-- Links of the Coq block `(links := 69)`. -/
def b69 : String := r#"
def	0	MyMap_trans	coq-Typeclasses-MyMap_trans
def	0	A	coq-Typeclasses-A_3a_242
def	0	B	coq-Typeclasses-B_3a_243
def	0	C	coq-Typeclasses-C_3a_244
def	0	MyMap	coq-Typeclasses-H_3a_245
def	0	MyMap	coq-Typeclasses-H0_3a_246
ref	0	MyMap	#coq-Typeclasses-MyMap
ref	0	A	#coq-Typeclasses-A_3a_242
ref	0	C	#coq-Typeclasses-C_3a_244
ref	0	mymap	#coq-Typeclasses-mymap
def	0	a	coq-Typeclasses-a_3a_247
ref	0	mymap	#coq-Typeclasses-mymap
ref	0	mymap	#coq-Typeclasses-mymap
ref	0	a	#coq-Typeclasses-a_3a_247
"#

/-- Links of the Coq block `(links := 70)`. -/
def b70 : String := r#"
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	mymap	#coq-Typeclasses-mymap
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
ref	0	e₃	#coq-Typeclasses-e3
"#

end QC.Typeclasses.CoqLinks

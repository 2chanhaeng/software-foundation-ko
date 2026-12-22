/-!
The identifier links of the Coq blocks of `LF.Poly`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace LF.Poly.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	Lists	@Lists
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	boollist	coq-Poly-boollist
def	0	bool_nil	coq-Poly-bool_nil
def	0	bool_cons	coq-Poly-bool_cons
def	0	b	coq-Poly-b_3a_3
ref	0	bool	#coq-Basics-bool
def	0	l	coq-Poly-l_3a_4
ref	0	boollist	@Poly
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	list	coq-Poly-list
def	0	X	coq-Poly-X_3a_5
def	0	nil	coq-Poly-nil
def	0	cons	coq-Poly-cons
def	0	x	coq-Poly-x_3a_8
ref	0	X	#coq-Poly-X_3a_5
def	0	l	coq-Poly-l_3a_9
ref	0	list	@Poly
ref	0	X	#coq-Poly-X_3a_5
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
ref	0	list	#coq-Poly-list
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
ref	0	nil	#coq-Poly-nil
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	list	#coq-Poly-list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
ref	0	cons	#coq-Poly-cons
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	nil	#coq-Poly-nil
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	list	#coq-Poly-list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
ref	0	nil	#coq-Poly-nil
def	0	X	coq-Poly-X_3a_10
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Poly-X_3a_10
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
ref	0	cons	#coq-Poly-cons
def	0	X	coq-Poly-X_3a_11
ref	0	X	#coq-Poly-X_3a_11
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Poly-X_3a_11
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Poly-X_3a_11
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
ref	0	cons	#coq-Poly-cons
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	cons	#coq-Poly-cons
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	nil	#coq-Poly-nil
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	list	#coq-Poly-list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	repeat	coq-Poly-repeat
def	0	X	coq-Poly-X_3a_12
def	0	x	coq-Poly-x_3a_13
ref	0	X	#coq-Poly-X_3a_12
def	0	count	coq-Poly-count_3a_14
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Poly-X_3a_12
ref	0	count	#coq-Poly-count_3a_14
ref	0	nil	#coq-Poly-nil
ref	0	X	#coq-Poly-X_3a_12
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	cons	#coq-Poly-cons
ref	0	X	#coq-Poly-X_3a_12
ref	0	x	#coq-Poly-x_3a_13
ref	0	repeat	@Poly
ref	0	X	#coq-Poly-X_3a_12
ref	0	x	#coq-Poly-x_3a_13
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
def	0	test_repeat1	coq-Poly-test_repeat1
ref	0	repeat	#coq-Poly-repeat
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	cons	#coq-Poly-cons
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	cons	#coq-Poly-cons
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	nil	#coq-Poly-nil
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	test_repeat2	coq-Poly-test_repeat2
ref	0	repeat	#coq-Poly-repeat
ref	0	bool	#coq-Basics-bool
ref	0	false	#coq-Basics-false
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	cons	#coq-Poly-cons
ref	0	bool	#coq-Basics-bool
ref	0	false	#coq-Basics-false
ref	0	nil	#coq-Poly-nil
ref	0	bool	#coq-Basics-bool
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	MumbleGrumble	coq-Poly-MumbleGrumble
def	0	mumble	coq-Poly-MumbleGrumble_2e_mumble
def	0	a	coq-Poly-MumbleGrumble_2e_a
def	0	b	coq-Poly-MumbleGrumble_2e_b
def	0	x	coq-Poly-x_3a_19
ref	0	mumble	@Poly
def	0	y	coq-Poly-y_3a_20
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	c	coq-Poly-MumbleGrumble_2e_c
def	0	grumble	coq-Poly-MumbleGrumble_2e_grumble
def	0	X	coq-Poly-X_3a_21
def	0	d	coq-Poly-MumbleGrumble_2e_d
def	0	m	coq-Poly-m_3a_24
ref	0	mumble	#coq-Poly-MumbleGrumble_2e_mumble
def	0	e	coq-Poly-MumbleGrumble_2e_e
def	0	x	coq-Poly-x_3a_25
ref	0	X	#coq-Poly-X_3a_21
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
ref	0	MumbleGrumble	#coq-Poly-MumbleGrumble
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
def	0	repeat'	coq-Poly-repeat_27_
def	0	X	coq-Poly-X_3a_26
def	0	x	coq-Poly-x_3a_27
def	0	count	coq-Poly-count_3a_28
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Poly-X_3a_26
ref	0	count	#coq-Poly-count_3a_28
ref	0	nil	#coq-Poly-nil
ref	0	X	#coq-Poly-X_3a_26
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	cons	#coq-Poly-cons
ref	0	X	#coq-Poly-X_3a_26
ref	0	x	#coq-Poly-x_3a_27
ref	0	repeat'	@Poly
ref	0	X	#coq-Poly-X_3a_26
ref	0	x	#coq-Poly-x_3a_27
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
ref	0	repeat'	#coq-Poly-repeat_27_
def	0	X	coq-Poly-X_3a_31
ref	0	X	#coq-Poly-X_3a_31
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Poly-X_3a_31
ref	0	repeat	#coq-Poly-repeat
def	0	X	coq-Poly-X_3a_32
ref	0	X	#coq-Poly-X_3a_32
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Poly-X_3a_32
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
def	0	repeat''	coq-Poly-repeat_27__27_
def	0	X	coq-Poly-X_3a_33
def	0	x	coq-Poly-x_3a_34
def	0	count	coq-Poly-count_3a_35
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Poly-X_3a_33
ref	0	count	#coq-Poly-count_3a_35
ref	0	nil	#coq-Poly-nil
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	cons	#coq-Poly-cons
ref	0	x	#coq-Poly-x_3a_34
ref	0	repeat''	@Poly
ref	0	x	#coq-Poly-x_3a_34
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
def	0	list123	coq-Poly-list123
ref	0	cons	#coq-Poly-cons
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	cons	#coq-Poly-cons
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	cons	#coq-Poly-cons
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	nil	#coq-Poly-nil
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
def	0	list123'	coq-Poly-list123_27_
ref	0	cons	#coq-Poly-cons
ref	0	cons	#coq-Poly-cons
ref	0	cons	#coq-Poly-cons
ref	0	nil	#coq-Poly-nil
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
ref	0	nil	#coq-Poly-nil
ref	0	cons	#coq-Poly-cons
ref	0	repeat	#coq-Poly-repeat
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
def	0	list123''	coq-Poly-list123_27__27_
ref	0	cons	#coq-Poly-cons
ref	0	cons	#coq-Poly-cons
ref	0	cons	#coq-Poly-cons
ref	0	nil	#coq-Poly-nil
"#

/-- Links of the Coq block `(links := 22)`. -/
def b22 : String := r#"
def	0	repeat'''	coq-Poly-repeat_27__27__27_
def	0	X	coq-Poly-X_3a_38
def	0	x	coq-Poly-x_3a_39
ref	0	X	#coq-Poly-X_3a_38
def	0	count	coq-Poly-count_3a_40
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Poly-X_3a_38
ref	0	count	#coq-Poly-count_3a_40
ref	0	nil	#coq-Poly-nil
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	cons	#coq-Poly-cons
ref	0	x	#coq-Poly-x_3a_39
ref	0	repeat'''	@Poly
ref	0	x	#coq-Poly-x_3a_39
"#

/-- Links of the Coq block `(links := 23)`. -/
def b23 : String := r#"
def	0	list'	coq-Poly-list_27_
def	0	X	coq-Poly-X_3a_43
def	0	nil'	coq-Poly-nil_27_
def	0	cons'	coq-Poly-cons_27_
def	0	x	coq-Poly-x_3a_46
ref	0	X	#coq-Poly-X_3a_43
def	0	l	coq-Poly-l_3a_47
ref	0	list'	@Poly
"#

/-- Links of the Coq block `(links := 24)`. -/
def b24 : String := r#"
def	0	app	coq-Poly-app
def	0	X	coq-Poly-X_3a_48
def	0	l₁	coq-Poly-l1_3a_49
def	0	l₂	coq-Poly-l2_3a_50
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Poly-X_3a_48
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Poly-X_3a_48
ref	0	l₁	#coq-Poly-l1_3a_49
ref	0	nil	#coq-Poly-nil
ref	0	l₂	#coq-Poly-l2_3a_50
ref	0	cons	#coq-Poly-cons
ref	0	cons	#coq-Poly-cons
ref	0	app	@Poly
ref	0	l₂	#coq-Poly-l2_3a_50
def	0	rev	coq-Poly-rev
def	0	X	coq-Poly-X_3a_53
def	0	l	coq-Poly-l_3a_54
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Poly-X_3a_53
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Poly-X_3a_53
ref	0	l	#coq-Poly-l_3a_54
ref	0	nil	#coq-Poly-nil
ref	0	nil	#coq-Poly-nil
ref	0	cons	#coq-Poly-cons
ref	0	app	#coq-Poly-app
ref	0	rev	@Poly
ref	0	cons	#coq-Poly-cons
ref	0	nil	#coq-Poly-nil
def	0	length	coq-Poly-length
def	0	X	coq-Poly-X_3a_57
def	0	l	coq-Poly-l_3a_58
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Poly-X_3a_57
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	l	#coq-Poly-l_3a_58
ref	0	nil	#coq-Poly-nil
ref	0	cons	#coq-Poly-cons
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	length	@Poly
def	0	test_rev1	coq-Poly-test_rev1
ref	0	rev	#coq-Poly-rev
ref	0	cons	#coq-Poly-cons
ref	0	cons	#coq-Poly-cons
ref	0	nil	#coq-Poly-nil
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	cons	#coq-Poly-cons
ref	0	cons	#coq-Poly-cons
ref	0	nil	#coq-Poly-nil
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	test_rev2	coq-Poly-test_rev2
ref	0	rev	#coq-Poly-rev
ref	0	cons	#coq-Poly-cons
ref	0	true	#coq-Basics-true
ref	0	nil	#coq-Poly-nil
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	cons	#coq-Poly-cons
ref	0	true	#coq-Basics-true
ref	0	nil	#coq-Poly-nil
def	0	test_length1	coq-Poly-test_length1
ref	0	length	#coq-Poly-length
ref	0	cons	#coq-Poly-cons
ref	0	cons	#coq-Poly-cons
ref	0	cons	#coq-Poly-cons
ref	0	nil	#coq-Poly-nil
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 25)`. -/
def b25 : String := r#"
def	0	mynil	coq-Poly-mynil
ref	0	nil	#coq-Poly-nil
"#

/-- Links of the Coq block `(links := 26)`. -/
def b26 : String := r#"
ref	0	list	#coq-Poly-list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	nil	#coq-Poly-nil
"#

/-- Links of the Coq block `(links := 27)`. -/
def b27 : String := r#"
ref	0	nil	#coq-Poly-nil
def	0	X	coq-Poly-X_3a_61
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Poly-X_3a_61
def	0	mynil'	coq-Poly-mynil_27_
ref	0	nil	#coq-Poly-nil
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
"#

/-- Links of the Coq block `(links := 28)`. -/
def b28 : String := r#"
ref	0	nil	#coq-Poly-nil
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
"#

/-- Links of the Coq block `(links := 29)`. -/
def b29 : String := r#"
def	0	"	coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
ref	0	cons	#coq-Poly-cons
def	0	"	coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	nil	#coq-Poly-nil
def	0	"	coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	cons	#coq-Poly-cons
ref	0	cons	#coq-Poly-cons
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
def	0	"	coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	app	#coq-Poly-app
"#

/-- Links of the Coq block `(links := 30)`. -/
def b30 : String := r#"
def	0	list123'''	coq-Poly-list123_27__27__27_
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
"#

/-- Links of the Coq block `(links := 31)`. -/
def b31 : String := r#"
def	0	app_nil_r	coq-Poly-app_nil_r
def	0	X	coq-Poly-X_3a_62
def	0	l	coq-Poly-l_3a_63
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Poly-X_3a_62
ref	0	l	#coq-Poly-l_3a_63
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	l	#coq-Poly-l_3a_63
def	0	app_assoc	coq-Poly-app_assoc
def	0	A	coq-Poly-A_3a_64
def	0	l	coq-Poly-l_3a_65
def	0	m	coq-Poly-m_3a_66
def	0	n	coq-Poly-n_3a_67
ref	0	list	#coq-Poly-list
ref	0	A	#coq-Poly-A_3a_64
ref	0	l	#coq-Poly-l_3a_65
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	m	#coq-Poly-m_3a_66
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	n	#coq-Poly-n_3a_67
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	l	#coq-Poly-l_3a_65
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	m	#coq-Poly-m_3a_66
ref	0	)	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	n	#coq-Poly-n_3a_67
def	0	app_length	coq-Poly-app_length
def	0	X	coq-Poly-X_3a_68
def	0	l₁	coq-Poly-l1_3a_69
def	0	l₂	coq-Poly-l2_3a_70
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Poly-X_3a_68
ref	0	length	#coq-Poly-length
ref	0	l₁	#coq-Poly-l1_3a_69
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	l₂	#coq-Poly-l2_3a_70
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	length	#coq-Poly-length
ref	0	l₁	#coq-Poly-l1_3a_69
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	length	#coq-Poly-length
ref	0	l₂	#coq-Poly-l2_3a_70
"#

/-- Links of the Coq block `(links := 32)`. -/
def b32 : String := r#"
def	0	rev_app_distr	coq-Poly-rev_app_distr
def	0	X	coq-Poly-X_3a_71
def	0	l₁	coq-Poly-l1_3a_72
def	0	l₂	coq-Poly-l2_3a_73
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Poly-X_3a_71
ref	0	rev	#coq-Poly-rev
ref	0	l₁	#coq-Poly-l1_3a_72
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	l₂	#coq-Poly-l2_3a_73
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	rev	#coq-Poly-rev
ref	0	l₂	#coq-Poly-l2_3a_73
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	rev	#coq-Poly-rev
ref	0	l₁	#coq-Poly-l1_3a_72
def	0	rev_involutive	coq-Poly-rev_involutive
def	0	X	coq-Poly-X_3a_74
def	0	l	coq-Poly-l_3a_75
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Poly-X_3a_74
ref	0	rev	#coq-Poly-rev
ref	0	rev	#coq-Poly-rev
ref	0	l	#coq-Poly-l_3a_75
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	l	#coq-Poly-l_3a_75
"#

/-- Links of the Coq block `(links := 33)`. -/
def b33 : String := r#"
def	0	prod	coq-Poly-prod
def	0	X	coq-Poly-X_3a_76
def	0	Y	coq-Poly-Y_3a_77
def	0	pair	coq-Poly-pair
def	0	x	coq-Poly-x_3a_80
ref	0	X	#coq-Poly-X_3a_76
def	0	y	coq-Poly-y_3a_81
ref	0	Y	#coq-Poly-Y_3a_77
ref	0	pair	#coq-Poly-pair
"#

/-- Links of the Coq block `(links := 34)`. -/
def b34 : String := r#"
def	0	"	coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	pair	#coq-Poly-pair
"#

/-- Links of the Coq block `(links := 35)`. -/
def b35 : String := r#"
def	0	"	coq-Poly-11c698c8685bb8ab1cf725545c085ac4
ref	0	prod	#coq-Poly-prod
"#

/-- Links of the Coq block `(links := 36)`. -/
def b36 : String := r#"
def	0	fst	coq-Poly-fst
def	0	X	coq-Poly-X_3a_82
def	0	Y	coq-Poly-Y_3a_83
def	0	p	coq-Poly-p_3a_84
ref	0	X	#coq-Poly-X_3a_82
ref	0	×	#coq-Poly-11c698c8685bb8ab1cf725545c085ac4
ref	0	Y	#coq-Poly-Y_3a_83
ref	0	X	#coq-Poly-X_3a_82
ref	0	p	#coq-Poly-p_3a_84
ref	0	(	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	,	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	)	#coq-Poly-62264328926d76449e4f268ee9289ca9
def	0	snd	coq-Poly-snd
def	0	X	coq-Poly-X_3a_86
def	0	Y	coq-Poly-Y_3a_87
def	0	p	coq-Poly-p_3a_88
ref	0	X	#coq-Poly-X_3a_86
ref	0	×	#coq-Poly-11c698c8685bb8ab1cf725545c085ac4
ref	0	Y	#coq-Poly-Y_3a_87
ref	0	Y	#coq-Poly-Y_3a_87
ref	0	p	#coq-Poly-p_3a_88
ref	0	(	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	,	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	)	#coq-Poly-62264328926d76449e4f268ee9289ca9
"#

/-- Links of the Coq block `(links := 37)`. -/
def b37 : String := r#"
def	0	combine	coq-Poly-combine
def	0	X	coq-Poly-X_3a_90
def	0	Y	coq-Poly-Y_3a_91
def	0	lx	coq-Poly-lx_3a_92
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Poly-X_3a_90
def	0	ly	coq-Poly-ly_3a_93
ref	0	list	#coq-Poly-list
ref	0	Y	#coq-Poly-Y_3a_91
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Poly-X_3a_90
ref	0	×	#coq-Poly-11c698c8685bb8ab1cf725545c085ac4
ref	0	Y	#coq-Poly-Y_3a_91
ref	0	lx	#coq-Poly-lx_3a_92
ref	0	ly	#coq-Poly-ly_3a_93
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	::	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
ref	0	::	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
ref	0	(	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	,	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	)	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	::	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
ref	0	(	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
ref	0	combine	@Poly
ref	0	)	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
"#

/-- Links of the Coq block `(links := 38)`. -/
def b38 : String := r#"
def	0	split	coq-Poly-split
def	0	X	coq-Poly-X_3a_97
def	0	Y	coq-Poly-Y_3a_98
def	0	l	coq-Poly-l_3a_99
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Poly-X_3a_97
ref	0	×	#coq-Poly-11c698c8685bb8ab1cf725545c085ac4
ref	0	Y	#coq-Poly-Y_3a_98
ref	0	(	#coq-Poly-11c698c8685bb8ab1cf725545c085ac4
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Poly-X_3a_97
ref	0	)	#coq-Poly-11c698c8685bb8ab1cf725545c085ac4
ref	0	×	#coq-Poly-11c698c8685bb8ab1cf725545c085ac4
ref	0	(	#coq-Poly-11c698c8685bb8ab1cf725545c085ac4
ref	0	list	#coq-Poly-list
ref	0	Y	#coq-Poly-Y_3a_98
ref	0	)	#coq-Poly-11c698c8685bb8ab1cf725545c085ac4
def	0	test_split	coq-Poly-test_split
ref	0	split	#coq-Poly-split
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	(	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	,	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	false	#coq-Basics-false
ref	0	)	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	(	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	,	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	false	#coq-Basics-false
ref	0	)	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	,	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	false	#coq-Basics-false
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	false	#coq-Basics-false
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	)	#coq-Poly-62264328926d76449e4f268ee9289ca9
"#

/-- Links of the Coq block `(links := 39)`. -/
def b39 : String := r#"
def	0	OptionPlayground	coq-Poly-OptionPlayground
def	0	option	coq-Poly-OptionPlayground_2e_option
def	0	X	coq-Poly-X_3a_101
def	0	Some	coq-Poly-OptionPlayground_2e_Some
def	0	x	coq-Poly-x_3a_104
ref	0	X	#coq-Poly-X_3a_101
def	0	None	coq-Poly-OptionPlayground_2e_None
ref	0	Some	#coq-Poly-OptionPlayground_2e_Some
ref	0	None	#coq-Poly-OptionPlayground_2e_None
ref	0	OptionPlayground	#coq-Poly-OptionPlayground
"#

/-- Links of the Coq block `(links := 40)`. -/
def b40 : String := r#"
def	0	nth_error	coq-Poly-nth_error
def	0	X	coq-Poly-X_3a_105
def	0	l	coq-Poly-l_3a_106
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Poly-X_3a_105
def	0	n	coq-Poly-n_3a_107
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	X	#coq-Poly-X_3a_105
ref	0	l	#coq-Poly-l_3a_106
ref	0	nil	#coq-Poly-nil
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	::	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
ref	0	n	#coq-Poly-n_3a_107
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	nth_error	@Poly
def	0	test_nth_error1	coq-Poly-test_nth_error1
ref	0	nth_error	#coq-Poly-nth_error
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
def	0	test_nth_error2	coq-Poly-test_nth_error2
ref	0	nth_error	#coq-Poly-nth_error
ref	0	[[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	];[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
def	0	test_nth_error3	coq-Poly-test_nth_error3
ref	0	nth_error	#coq-Poly-nth_error
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	true	#coq-Basics-true
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
"#

/-- Links of the Coq block `(links := 41)`. -/
def b41 : String := r#"
def	0	hd_error	coq-Poly-hd_error
def	0	X	coq-Poly-X_3a_111
def	0	l	coq-Poly-l_3a_112
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Poly-X_3a_111
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	X	#coq-Poly-X_3a_111
"#

/-- Links of the Coq block `(links := 42)`. -/
def b42 : String := r#"
ref	0	hd_error	#coq-Poly-hd_error
def	0	X	coq-Poly-X_3a_113
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Poly-X_3a_113
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	X	#coq-Poly-X_3a_113
def	0	test_hd_error1	coq-Poly-test_hd_error1
ref	0	hd_error	#coq-Poly-hd_error
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
def	0	test_hd_error2	coq-Poly-test_hd_error2
ref	0	hd_error	#coq-Poly-hd_error
ref	0	[[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	];[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
"#

/-- Links of the Coq block `(links := 43)`. -/
def b43 : String := r#"
def	0	doit3times	coq-Poly-doit3times
def	0	X	coq-Poly-X_3a_114
def	0	f	coq-Poly-f_3a_115
ref	0	X	#coq-Poly-X_3a_114
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	X	#coq-Poly-X_3a_114
def	0	n	coq-Poly-n_3a_116
ref	0	X	#coq-Poly-X_3a_114
ref	0	X	#coq-Poly-X_3a_114
ref	0	f	#coq-Poly-f_3a_115
ref	0	f	#coq-Poly-f_3a_115
ref	0	f	#coq-Poly-f_3a_115
ref	0	n	#coq-Poly-n_3a_116
"#

/-- Links of the Coq block `(links := 44)`. -/
def b44 : String := r#"
ref	0	doit3times	#coq-Poly-doit3times
def	0	X	coq-Poly-X_3a_117
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	X	#coq-Poly-X_3a_117
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	X	#coq-Poly-X_3a_117
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	X	#coq-Poly-X_3a_117
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	X	#coq-Poly-X_3a_117
def	0	test_doit3times	coq-Poly-test_doit3times
ref	0	doit3times	#coq-Poly-doit3times
ref	0	minustwo	#coq-Basics-minustwo
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	test_doit3times'	coq-Poly-test_doit3times_27_
ref	0	doit3times	#coq-Poly-doit3times
ref	0	negb	#coq-Basics-negb
ref	0	true	#coq-Basics-true
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Basics-false
"#

/-- Links of the Coq block `(links := 45)`. -/
def b45 : String := r#"
def	0	filter	coq-Poly-filter
def	0	X	coq-Poly-X_3a_118
def	0	test	coq-Poly-test_3a_119
ref	0	X	#coq-Poly-X_3a_118
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	bool	#coq-Basics-bool
def	0	l	coq-Poly-l_3a_120
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Poly-X_3a_118
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Poly-X_3a_118
ref	0	l	#coq-Poly-l_3a_120
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	::	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
ref	0	test	#coq-Poly-test_3a_119
ref	0	::	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
ref	0	(	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
ref	0	filter	@Poly
ref	0	test	#coq-Poly-test_3a_119
ref	0	)	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
ref	0	filter	@Poly
ref	0	test	#coq-Poly-test_3a_119
"#

/-- Links of the Coq block `(links := 46)`. -/
def b46 : String := r#"
def	0	test_filter1	coq-Poly-test_filter1
ref	0	filter	#coq-Poly-filter
ref	0	even	#coq-Basics-even
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
def	0	length_is_1	coq-Poly-length_is_1
def	0	X	coq-Poly-X_3a_123
def	0	l	coq-Poly-l_3a_124
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Poly-X_3a_123
ref	0	bool	#coq-Basics-bool
ref	0	(	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	length	#coq-Poly-length
ref	0	l	#coq-Poly-l_3a_124
ref	0	)	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	=?	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
def	0	test_filter2	coq-Poly-test_filter2
ref	0	filter	#coq-Poly-filter
ref	0	length_is_1	#coq-Poly-length_is_1
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	];	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	];	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	];	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	];	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	];	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	];	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
"#

/-- Links of the Coq block `(links := 47)`. -/
def b47 : String := r#"
def	0	countoddmembers'	coq-Poly-countoddmembers_27_
def	0	l	coq-Poly-l_3a_125
ref	0	list	#coq-Poly-list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	length	#coq-Poly-length
ref	0	filter	#coq-Poly-filter
ref	0	odd	#coq-Basics-odd
ref	0	l	#coq-Poly-l_3a_125
def	0	test_countoddmembers'1	coq-Poly-test_countoddmembers_27_1
ref	0	countoddmembers'	#coq-Poly-countoddmembers_27_
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	test_countoddmembers'2	coq-Poly-test_countoddmembers_27_2
ref	0	countoddmembers'	#coq-Poly-countoddmembers_27_
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	test_countoddmembers'3	coq-Poly-test_countoddmembers_27_3
ref	0	countoddmembers'	#coq-Poly-countoddmembers_27_
ref	0	nil	#coq-Poly-nil
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 48)`. -/
def b48 : String := r#"
def	0	test_anon_fun'	coq-Poly-test_anon_fun_27_
ref	0	doit3times	#coq-Poly-doit3times
def	0	n	coq-Poly-n_3a_126
ref	0	n	#coq-Poly-n_3a_126
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	n	#coq-Poly-n_3a_126
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 49)`. -/
def b49 : String := r#"
def	0	test_filter2'	coq-Poly-test_filter2_27_
ref	0	filter	#coq-Poly-filter
def	0	l	coq-Poly-l_3a_127
ref	0	(	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	length	#coq-Poly-length
ref	0	l	#coq-Poly-l_3a_127
ref	0	)	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	=?	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	];	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	];	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	];	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	];	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	];	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	];	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
"#

/-- Links of the Coq block `(links := 50)`. -/
def b50 : String := r#"
def	0	filter_even_gt₇	coq-Poly-filter_even_gt7
def	0	l	coq-Poly-l_3a_128
ref	0	list	#coq-Poly-list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	list	#coq-Poly-list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	test_filter_even_gt7_1	coq-Poly-test_filter_even_gt7_1
ref	0	filter_even_gt₇	#coq-Poly-filter_even_gt7
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
def	0	test_filter_even_gt7_2	coq-Poly-test_filter_even_gt7_2
ref	0	filter_even_gt₇	#coq-Poly-filter_even_gt7
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
"#

/-- Links of the Coq block `(links := 51)`. -/
def b51 : String := r#"
def	0	partition	coq-Poly-partition
def	0	X	coq-Poly-X_3a_129
def	0	test	coq-Poly-test_3a_130
ref	0	X	#coq-Poly-X_3a_129
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	bool	#coq-Basics-bool
def	0	l	coq-Poly-l_3a_131
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Poly-X_3a_129
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Poly-X_3a_129
ref	0	×	#coq-Poly-11c698c8685bb8ab1cf725545c085ac4
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Poly-X_3a_129
def	0	test_partition1	coq-Poly-test_partition1
ref	0	partition	#coq-Poly-partition
ref	0	odd	#coq-Basics-odd
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	,	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	)	#coq-Poly-62264328926d76449e4f268ee9289ca9
def	0	test_partition2	coq-Poly-test_partition2
ref	0	partition	#coq-Poly-partition
def	0	x	coq-Poly-x_3a_132
ref	0	false	#coq-Basics-false
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	,	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	)	#coq-Poly-62264328926d76449e4f268ee9289ca9
"#

/-- Links of the Coq block `(links := 52)`. -/
def b52 : String := r#"
def	0	map	coq-Poly-map
def	0	X	coq-Poly-X_3a_133
def	0	Y	coq-Poly-Y_3a_134
def	0	f	coq-Poly-f_3a_135
ref	0	X	#coq-Poly-X_3a_133
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Y	#coq-Poly-Y_3a_134
def	0	l	coq-Poly-l_3a_136
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Poly-X_3a_133
ref	0	list	#coq-Poly-list
ref	0	Y	#coq-Poly-Y_3a_134
ref	0	l	#coq-Poly-l_3a_136
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	::	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
ref	0	(	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
ref	0	f	#coq-Poly-f_3a_135
ref	0	)	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
ref	0	::	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
ref	0	(	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
ref	0	map	@Poly
ref	0	f	#coq-Poly-f_3a_135
ref	0	)	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
"#

/-- Links of the Coq block `(links := 53)`. -/
def b53 : String := r#"
def	0	test_map1	coq-Poly-test_map1
ref	0	map	#coq-Poly-map
def	0	x	coq-Poly-x_3a_139
ref	0	plus	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#plus
ref	0	x	#coq-Poly-x_3a_139
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
"#

/-- Links of the Coq block `(links := 54)`. -/
def b54 : String := r#"
def	0	test_map2	coq-Poly-test_map2
ref	0	map	#coq-Poly-map
ref	0	odd	#coq-Basics-odd
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	false	#coq-Basics-false
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	true	#coq-Basics-true
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	false	#coq-Basics-false
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	true	#coq-Basics-true
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
"#

/-- Links of the Coq block `(links := 55)`. -/
def b55 : String := r#"
def	0	test_map3	coq-Poly-test_map3
ref	0	map	#coq-Poly-map
def	0	n	coq-Poly-n_3a_140
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	even	#coq-Basics-even
ref	0	n	#coq-Poly-n_3a_140
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	odd	#coq-Basics-odd
ref	0	n	#coq-Poly-n_3a_140
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	true	#coq-Basics-true
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	false	#coq-Basics-false
ref	0	];[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	false	#coq-Basics-false
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	true	#coq-Basics-true
ref	0	];[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	true	#coq-Basics-true
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	false	#coq-Basics-false
ref	0	];[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	false	#coq-Basics-false
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	true	#coq-Basics-true
ref	0	]]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
"#

/-- Links of the Coq block `(links := 56)`. -/
def b56 : String := r#"
def	0	map_rev	coq-Poly-map_rev
def	0	X	coq-Poly-X_3a_141
def	0	Y	coq-Poly-Y_3a_142
def	0	f	coq-Poly-f_3a_143
ref	0	X	#coq-Poly-X_3a_141
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Y	#coq-Poly-Y_3a_142
def	0	l	coq-Poly-l_3a_144
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Poly-X_3a_141
ref	0	map	#coq-Poly-map
ref	0	f	#coq-Poly-f_3a_143
ref	0	rev	#coq-Poly-rev
ref	0	l	#coq-Poly-l_3a_144
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	rev	#coq-Poly-rev
ref	0	map	#coq-Poly-map
ref	0	f	#coq-Poly-f_3a_143
ref	0	l	#coq-Poly-l_3a_144
"#

/-- Links of the Coq block `(links := 57)`. -/
def b57 : String := r#"
def	0	flat_map	coq-Poly-flat_map
def	0	X	coq-Poly-X_3a_145
def	0	Y	coq-Poly-Y_3a_146
def	0	f	coq-Poly-f_3a_147
ref	0	X	#coq-Poly-X_3a_145
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	list	#coq-Poly-list
ref	0	Y	#coq-Poly-Y_3a_146
def	0	l	coq-Poly-l_3a_148
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Poly-X_3a_145
ref	0	list	#coq-Poly-list
ref	0	Y	#coq-Poly-Y_3a_146
def	0	test_flat_map1	coq-Poly-test_flat_map1
ref	0	flat_map	#coq-Poly-flat_map
def	0	n	coq-Poly-n_3a_150
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	n	#coq-Poly-n_3a_150
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	n	#coq-Poly-n_3a_150
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	n	#coq-Poly-n_3a_150
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
"#

/-- Links of the Coq block `(links := 58)`. -/
def b58 : String := r#"
def	0	option_map	coq-Poly-option_map
def	0	X	coq-Poly-X_3a_151
def	0	Y	coq-Poly-Y_3a_152
def	0	f	coq-Poly-f_3a_153
ref	0	X	#coq-Poly-X_3a_151
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Y	#coq-Poly-Y_3a_152
def	0	xo	coq-Poly-xo_3a_154
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	X	#coq-Poly-X_3a_151
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	Y	#coq-Poly-Y_3a_152
ref	0	xo	#coq-Poly-xo_3a_154
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	f	#coq-Poly-f_3a_153
"#

/-- Links of the Coq block `(links := 59)`. -/
def b59 : String := r#"
def	0	fold	coq-Poly-fold
def	0	X	coq-Poly-X_3a_156
def	0	Y	coq-Poly-Y_3a_157
def	0	f	coq-Poly-f_3a_158
ref	0	X	#coq-Poly-X_3a_156
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Y	#coq-Poly-Y_3a_157
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Y	#coq-Poly-Y_3a_157
def	0	l	coq-Poly-l_3a_159
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Poly-X_3a_156
def	0	b	coq-Poly-b_3a_160
ref	0	Y	#coq-Poly-Y_3a_157
ref	0	Y	#coq-Poly-Y_3a_157
ref	0	l	#coq-Poly-l_3a_159
ref	0	nil	#coq-Poly-nil
ref	0	b	#coq-Poly-b_3a_160
ref	0	::	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
ref	0	f	#coq-Poly-f_3a_158
ref	0	fold	@Poly
ref	0	f	#coq-Poly-f_3a_158
ref	0	b	#coq-Poly-b_3a_160
"#

/-- Links of the Coq block `(links := 60)`. -/
def b60 : String := r#"
def	0	fold_example1	coq-Poly-fold_example1
ref	0	fold	#coq-Poly-fold
ref	0	andb	#coq-Basics-andb
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	true	#coq-Basics-true
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	true	#coq-Basics-true
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	false	#coq-Basics-false
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	true	#coq-Basics-true
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	true	#coq-Basics-true
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Basics-false
def	0	fold_example2	coq-Poly-fold_example2
ref	0	fold	#coq-Poly-fold
ref	0	mult	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#mult
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	fold_example3	coq-Poly-fold_example3
ref	0	fold	#coq-Poly-fold
ref	0	app	#coq-Poly-app
ref	0	[[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	];	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	;[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	];[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
def	0	foldexample4	coq-Poly-foldexample4
ref	0	fold	#coq-Poly-fold
def	0	l	coq-Poly-l_3a_163
def	0	n	coq-Poly-n_3a_164
ref	0	length	#coq-Poly-length
ref	0	l	#coq-Poly-l_3a_163
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-Poly-n_3a_164
ref	0	[[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	];	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	;[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	];[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 61)`. -/
def b61 : String := r#"
def	0	constfun	coq-Poly-constfun
def	0	X	coq-Poly-X_3a_165
def	0	x	coq-Poly-x_3a_166
ref	0	X	#coq-Poly-X_3a_165
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	X	#coq-Poly-X_3a_165
def	0	k	coq-Poly-k_3a_167
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	x	#coq-Poly-x_3a_166
def	0	ftrue	coq-Poly-ftrue
ref	0	constfun	#coq-Poly-constfun
ref	0	true	#coq-Basics-true
def	0	constfun_example1	coq-Poly-constfun_example1
ref	0	ftrue	#coq-Poly-ftrue
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
def	0	constfun_example2	coq-Poly-constfun_example2
ref	0	constfun	#coq-Poly-constfun
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 62)`. -/
def b62 : String := r#"
ref	0	plus	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#plus
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	plus3	coq-Poly-plus3
ref	0	plus	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#plus
ref	0	plus3	#coq-Poly-plus3
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	test_plus3	coq-Poly-test_plus3
ref	0	plus3	#coq-Poly-plus3
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	test_plus3'	coq-Poly-test_plus3_27_
ref	0	doit3times	#coq-Poly-doit3times
ref	0	plus3	#coq-Poly-plus3
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	test_plus3''	coq-Poly-test_plus3_27__27_
ref	0	doit3times	#coq-Poly-doit3times
ref	0	plus	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#plus
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 63)`. -/
def b63 : String := r#"
def	0	fold_plus	coq-Poly-fold_plus
ref	0	fold	#coq-Poly-fold
ref	0	plus	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#plus
ref	0	fold_plus	#coq-Poly-fold_plus
ref	0	list	#coq-Poly-list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
"#

/-- Links of the Coq block `(links := 64)`. -/
def b64 : String := r#"
def	0	Exercises	coq-Poly-Exercises
"#

/-- Links of the Coq block `(links := 65)`. -/
def b65 : String := r#"
def	0	fold_length	coq-Poly-Exercises_2e_fold_length
def	0	X	coq-Poly-X_3a_168
def	0	l	coq-Poly-l_3a_169
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Poly-X_3a_168
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	fold	#coq-Poly-fold
def	0	n	coq-Poly-n_3a_170
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-Poly-n_3a_170
ref	0	l	#coq-Poly-l_3a_169
def	0	test_fold_length1	coq-Poly-Exercises_2e_test_fold_length1
ref	0	fold_length	#coq-Poly-Exercises_2e_fold_length
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 66)`. -/
def b66 : String := r#"
def	0	fold_length_correct	coq-Poly-Exercises_2e_fold_length_correct
def	0	X	coq-Poly-X_3a_171
def	0	l	coq-Poly-l_3a_172
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Poly-X_3a_171
ref	0	fold_length	#coq-Poly-Exercises_2e_fold_length
ref	0	l	#coq-Poly-l_3a_172
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	length	#coq-Poly-length
ref	0	l	#coq-Poly-l_3a_172
"#

/-- Links of the Coq block `(links := 67)`. -/
def b67 : String := r#"
def	0	fold_map	coq-Poly-Exercises_2e_fold_map
def	0	X	coq-Poly-X_3a_173
def	0	Y	coq-Poly-Y_3a_174
def	0	f	coq-Poly-f_3a_175
ref	0	X	#coq-Poly-X_3a_173
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Y	#coq-Poly-Y_3a_174
def	0	l	coq-Poly-l_3a_176
ref	0	list	#coq-Poly-list
ref	0	X	#coq-Poly-X_3a_173
ref	0	list	#coq-Poly-list
ref	0	Y	#coq-Poly-Y_3a_174
"#

/-- Links of the Coq block `(links := 68)`. -/
def b68 : String := r#"
def	0	manual_grade_for_fold_map	coq-Poly-Exercises_2e_manual_grade_for_fold_map
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	#coq-Poly-11c698c8685bb8ab1cf725545c085ac4
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
"#

/-- Links of the Coq block `(links := 69)`. -/
def b69 : String := r#"
def	0	prod_curry	coq-Poly-Exercises_2e_prod_curry
def	0	X	coq-Poly-X_3a_177
def	0	Y	coq-Poly-Y_3a_178
def	0	Z	coq-Poly-Z_3a_179
def	0	f	coq-Poly-f_3a_180
ref	0	X	#coq-Poly-X_3a_177
ref	0	×	#coq-Poly-11c698c8685bb8ab1cf725545c085ac4
ref	0	Y	#coq-Poly-Y_3a_178
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Z	#coq-Poly-Z_3a_179
def	0	x	coq-Poly-x_3a_181
ref	0	X	#coq-Poly-X_3a_177
def	0	y	coq-Poly-y_3a_182
ref	0	Y	#coq-Poly-Y_3a_178
ref	0	Z	#coq-Poly-Z_3a_179
ref	0	f	#coq-Poly-f_3a_180
ref	0	(	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	x	#coq-Poly-x_3a_181
ref	0	,	#coq-Poly-62264328926d76449e4f268ee9289ca9
ref	0	y	#coq-Poly-y_3a_182
ref	0	)	#coq-Poly-62264328926d76449e4f268ee9289ca9
"#

/-- Links of the Coq block `(links := 70)`. -/
def b70 : String := r#"
def	0	prod_uncurry	coq-Poly-Exercises_2e_prod_uncurry
def	0	X	coq-Poly-X_3a_183
def	0	Y	coq-Poly-Y_3a_184
def	0	Z	coq-Poly-Z_3a_185
def	0	f	coq-Poly-f_3a_186
ref	0	X	#coq-Poly-X_3a_183
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Y	#coq-Poly-Y_3a_184
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Z	#coq-Poly-Z_3a_185
def	0	p	coq-Poly-p_3a_187
ref	0	X	#coq-Poly-X_3a_183
ref	0	×	#coq-Poly-11c698c8685bb8ab1cf725545c085ac4
ref	0	Y	#coq-Poly-Y_3a_184
ref	0	Z	#coq-Poly-Z_3a_185
"#

/-- Links of the Coq block `(links := 71)`. -/
def b71 : String := r#"
def	0	test_map1'	coq-Poly-Exercises_2e_test_map1_27_
ref	0	map	#coq-Poly-map
ref	0	plus	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#plus
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
"#

/-- Links of the Coq block `(links := 72)`. -/
def b72 : String := r#"
ref	0	prod_curry	#coq-Poly-Exercises_2e_prod_curry
ref	0	prod_uncurry	#coq-Poly-Exercises_2e_prod_uncurry
def	0	uncurry_curry	coq-Poly-Exercises_2e_uncurry_curry
def	0	X	coq-Poly-X_3a_188
def	0	Y	coq-Poly-Y_3a_189
def	0	Z	coq-Poly-Z_3a_190
def	0	f	coq-Poly-f_3a_191
ref	0	X	#coq-Poly-X_3a_188
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Y	#coq-Poly-Y_3a_189
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Z	#coq-Poly-Z_3a_190
def	0	x	coq-Poly-x_3a_192
def	0	y	coq-Poly-y_3a_193
ref	0	prod_curry	#coq-Poly-Exercises_2e_prod_curry
ref	0	prod_uncurry	#coq-Poly-Exercises_2e_prod_uncurry
ref	0	f	#coq-Poly-f_3a_191
ref	0	x	#coq-Poly-x_3a_192
ref	0	y	#coq-Poly-y_3a_193
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	f	#coq-Poly-f_3a_191
ref	0	x	#coq-Poly-x_3a_192
ref	0	y	#coq-Poly-y_3a_193
def	0	curry_uncurry	coq-Poly-Exercises_2e_curry_uncurry
def	0	X	coq-Poly-X_3a_194
def	0	Y	coq-Poly-Y_3a_195
def	0	Z	coq-Poly-Z_3a_196
def	0	f	coq-Poly-f_3a_197
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	X	#coq-Poly-X_3a_194
ref	0	×	#coq-Poly-11c698c8685bb8ab1cf725545c085ac4
ref	0	Y	#coq-Poly-Y_3a_195
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Z	#coq-Poly-Z_3a_196
def	0	p	coq-Poly-p_3a_198
ref	0	X	#coq-Poly-X_3a_194
ref	0	×	#coq-Poly-11c698c8685bb8ab1cf725545c085ac4
ref	0	Y	#coq-Poly-Y_3a_195
ref	0	prod_uncurry	#coq-Poly-Exercises_2e_prod_uncurry
ref	0	prod_curry	#coq-Poly-Exercises_2e_prod_curry
ref	0	f	#coq-Poly-f_3a_197
ref	0	p	#coq-Poly-p_3a_198
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	f	#coq-Poly-f_3a_197
ref	0	p	#coq-Poly-p_3a_198
"#

/-- Links of the Coq block `(links := 73)`. -/
def b73 : String := r#"
def	0	manual_grade_for_informal_proof	coq-Poly-Exercises_2e_manual_grade_for_informal_proof
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	#coq-Poly-11c698c8685bb8ab1cf725545c085ac4
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
"#

/-- Links of the Coq block `(links := 74)`. -/
def b74 : String := r#"
def	0	Church	coq-Poly-Exercises_2e_Church
def	0	cnat	coq-Poly-Exercises_2e_Church_2e_cnat
def	0	X	coq-Poly-X_3a_199
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	X	#coq-Poly-X_3a_199
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	X	#coq-Poly-X_3a_199
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	X	#coq-Poly-X_3a_199
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	X	#coq-Poly-X_3a_199
"#

/-- Links of the Coq block `(links := 75)`. -/
def b75 : String := r#"
def	0	one	coq-Poly-Exercises_2e_Church_2e_one
ref	0	cnat	#coq-Poly-Exercises_2e_Church_2e_cnat
def	0	X	coq-Poly-X_3a_200
def	0	f	coq-Poly-f_3a_201
ref	0	X	#coq-Poly-X_3a_200
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	X	#coq-Poly-X_3a_200
def	0	x	coq-Poly-x_3a_202
ref	0	X	#coq-Poly-X_3a_200
ref	0	f	#coq-Poly-f_3a_201
ref	0	x	#coq-Poly-x_3a_202
"#

/-- Links of the Coq block `(links := 76)`. -/
def b76 : String := r#"
def	0	two	coq-Poly-Exercises_2e_Church_2e_two
ref	0	cnat	#coq-Poly-Exercises_2e_Church_2e_cnat
def	0	X	coq-Poly-X_3a_203
def	0	f	coq-Poly-f_3a_204
ref	0	X	#coq-Poly-X_3a_203
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	X	#coq-Poly-X_3a_203
def	0	x	coq-Poly-x_3a_205
ref	0	X	#coq-Poly-X_3a_203
ref	0	f	#coq-Poly-f_3a_204
ref	0	f	#coq-Poly-f_3a_204
ref	0	x	#coq-Poly-x_3a_205
"#

/-- Links of the Coq block `(links := 77)`. -/
def b77 : String := r#"
def	0	zero	coq-Poly-Exercises_2e_Church_2e_zero
ref	0	cnat	#coq-Poly-Exercises_2e_Church_2e_cnat
def	0	X	coq-Poly-X_3a_206
def	0	f	coq-Poly-f_3a_207
ref	0	X	#coq-Poly-X_3a_206
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	X	#coq-Poly-X_3a_206
def	0	x	coq-Poly-x_3a_208
ref	0	X	#coq-Poly-X_3a_206
ref	0	x	#coq-Poly-x_3a_208
"#

/-- Links of the Coq block `(links := 78)`. -/
def b78 : String := r#"
def	0	three	coq-Poly-Exercises_2e_Church_2e_three
ref	0	cnat	#coq-Poly-Exercises_2e_Church_2e_cnat
ref	0	doit3times	#coq-Poly-doit3times
"#

/-- Links of the Coq block `(links := 79)`. -/
def b79 : String := r#"
def	0	zero'	coq-Poly-Exercises_2e_Church_2e_zero_27_
ref	0	cnat	#coq-Poly-Exercises_2e_Church_2e_cnat
def	0	X	coq-Poly-X_3a_209
def	0	succ	coq-Poly-succ_3a_210
ref	0	X	#coq-Poly-X_3a_209
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	X	#coq-Poly-X_3a_209
def	0	zero	coq-Poly-zero_3a_211
ref	0	X	#coq-Poly-X_3a_209
ref	0	zero	#coq-Poly-zero_3a_211
def	0	one'	coq-Poly-Exercises_2e_Church_2e_one_27_
ref	0	cnat	#coq-Poly-Exercises_2e_Church_2e_cnat
def	0	X	coq-Poly-X_3a_212
def	0	succ	coq-Poly-succ_3a_213
ref	0	X	#coq-Poly-X_3a_212
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	X	#coq-Poly-X_3a_212
def	0	zero	coq-Poly-zero_3a_214
ref	0	X	#coq-Poly-X_3a_212
ref	0	succ	#coq-Poly-succ_3a_213
ref	0	zero	#coq-Poly-zero_3a_214
def	0	two'	coq-Poly-Exercises_2e_Church_2e_two_27_
ref	0	cnat	#coq-Poly-Exercises_2e_Church_2e_cnat
def	0	X	coq-Poly-X_3a_215
def	0	succ	coq-Poly-succ_3a_216
ref	0	X	#coq-Poly-X_3a_215
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	X	#coq-Poly-X_3a_215
def	0	zero	coq-Poly-zero_3a_217
ref	0	X	#coq-Poly-X_3a_215
ref	0	succ	#coq-Poly-succ_3a_216
ref	0	succ	#coq-Poly-succ_3a_216
ref	0	zero	#coq-Poly-zero_3a_217
"#

/-- Links of the Coq block `(links := 80)`. -/
def b80 : String := r#"
def	0	zero_church_peano	coq-Poly-Exercises_2e_Church_2e_zero_church_peano
ref	0	zero	#coq-Poly-Exercises_2e_Church_2e_zero
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	one_church_peano	coq-Poly-Exercises_2e_Church_2e_one_church_peano
ref	0	one	#coq-Poly-Exercises_2e_Church_2e_one
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	two_church_peano	coq-Poly-Exercises_2e_Church_2e_two_church_peano
ref	0	two	#coq-Poly-Exercises_2e_Church_2e_two
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 81)`. -/
def b81 : String := r#"
def	0	scc	coq-Poly-Exercises_2e_Church_2e_scc
def	0	n	coq-Poly-n_3a_218
ref	0	cnat	#coq-Poly-Exercises_2e_Church_2e_cnat
ref	0	cnat	#coq-Poly-Exercises_2e_Church_2e_cnat
def	0	scc_1	coq-Poly-Exercises_2e_Church_2e_scc_1
ref	0	scc	#coq-Poly-Exercises_2e_Church_2e_scc
ref	0	zero	#coq-Poly-Exercises_2e_Church_2e_zero
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	one	#coq-Poly-Exercises_2e_Church_2e_one
def	0	scc_2	coq-Poly-Exercises_2e_Church_2e_scc_2
ref	0	scc	#coq-Poly-Exercises_2e_Church_2e_scc
ref	0	one	#coq-Poly-Exercises_2e_Church_2e_one
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	two	#coq-Poly-Exercises_2e_Church_2e_two
def	0	scc_3	coq-Poly-Exercises_2e_Church_2e_scc_3
ref	0	scc	#coq-Poly-Exercises_2e_Church_2e_scc
ref	0	two	#coq-Poly-Exercises_2e_Church_2e_two
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	three	#coq-Poly-Exercises_2e_Church_2e_three
"#

/-- Links of the Coq block `(links := 82)`. -/
def b82 : String := r#"
def	0	plus	coq-Poly-Exercises_2e_Church_2e_plus
def	0	n	coq-Poly-n_3a_219
def	0	m	coq-Poly-m_3a_220
ref	0	cnat	#coq-Poly-Exercises_2e_Church_2e_cnat
ref	0	cnat	#coq-Poly-Exercises_2e_Church_2e_cnat
def	0	plus_1	coq-Poly-Exercises_2e_Church_2e_plus_1
ref	0	plus	#coq-Poly-Exercises_2e_Church_2e_plus
ref	0	zero	#coq-Poly-Exercises_2e_Church_2e_zero
ref	0	one	#coq-Poly-Exercises_2e_Church_2e_one
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	one	#coq-Poly-Exercises_2e_Church_2e_one
def	0	plus_2	coq-Poly-Exercises_2e_Church_2e_plus_2
ref	0	plus	#coq-Poly-Exercises_2e_Church_2e_plus
ref	0	two	#coq-Poly-Exercises_2e_Church_2e_two
ref	0	three	#coq-Poly-Exercises_2e_Church_2e_three
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	plus	#coq-Poly-Exercises_2e_Church_2e_plus
ref	0	three	#coq-Poly-Exercises_2e_Church_2e_three
ref	0	two	#coq-Poly-Exercises_2e_Church_2e_two
def	0	plus_3	coq-Poly-Exercises_2e_Church_2e_plus_3
ref	0	plus	#coq-Poly-Exercises_2e_Church_2e_plus
ref	0	plus	#coq-Poly-Exercises_2e_Church_2e_plus
ref	0	two	#coq-Poly-Exercises_2e_Church_2e_two
ref	0	two	#coq-Poly-Exercises_2e_Church_2e_two
ref	0	three	#coq-Poly-Exercises_2e_Church_2e_three
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	plus	#coq-Poly-Exercises_2e_Church_2e_plus
ref	0	one	#coq-Poly-Exercises_2e_Church_2e_one
ref	0	plus	#coq-Poly-Exercises_2e_Church_2e_plus
ref	0	three	#coq-Poly-Exercises_2e_Church_2e_three
ref	0	three	#coq-Poly-Exercises_2e_Church_2e_three
"#

/-- Links of the Coq block `(links := 83)`. -/
def b83 : String := r#"
def	0	mult	coq-Poly-Exercises_2e_Church_2e_mult
def	0	n	coq-Poly-n_3a_221
def	0	m	coq-Poly-m_3a_222
ref	0	cnat	#coq-Poly-Exercises_2e_Church_2e_cnat
ref	0	cnat	#coq-Poly-Exercises_2e_Church_2e_cnat
def	0	mult_1	coq-Poly-Exercises_2e_Church_2e_mult_1
ref	0	mult	#coq-Poly-Exercises_2e_Church_2e_mult
ref	0	one	#coq-Poly-Exercises_2e_Church_2e_one
ref	0	one	#coq-Poly-Exercises_2e_Church_2e_one
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	one	#coq-Poly-Exercises_2e_Church_2e_one
def	0	mult_2	coq-Poly-Exercises_2e_Church_2e_mult_2
ref	0	mult	#coq-Poly-Exercises_2e_Church_2e_mult
ref	0	zero	#coq-Poly-Exercises_2e_Church_2e_zero
ref	0	plus	#coq-Poly-Exercises_2e_Church_2e_plus
ref	0	three	#coq-Poly-Exercises_2e_Church_2e_three
ref	0	three	#coq-Poly-Exercises_2e_Church_2e_three
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	zero	#coq-Poly-Exercises_2e_Church_2e_zero
def	0	mult_3	coq-Poly-Exercises_2e_Church_2e_mult_3
ref	0	mult	#coq-Poly-Exercises_2e_Church_2e_mult
ref	0	two	#coq-Poly-Exercises_2e_Church_2e_two
ref	0	three	#coq-Poly-Exercises_2e_Church_2e_three
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	plus	#coq-Poly-Exercises_2e_Church_2e_plus
ref	0	three	#coq-Poly-Exercises_2e_Church_2e_three
ref	0	three	#coq-Poly-Exercises_2e_Church_2e_three
"#

/-- Links of the Coq block `(links := 84)`. -/
def b84 : String := r#"
def	0	exp	coq-Poly-Exercises_2e_Church_2e_exp
def	0	n	coq-Poly-n_3a_223
def	0	m	coq-Poly-m_3a_224
ref	0	cnat	#coq-Poly-Exercises_2e_Church_2e_cnat
ref	0	cnat	#coq-Poly-Exercises_2e_Church_2e_cnat
def	0	exp_1	coq-Poly-Exercises_2e_Church_2e_exp_1
ref	0	exp	#coq-Poly-Exercises_2e_Church_2e_exp
ref	0	two	#coq-Poly-Exercises_2e_Church_2e_two
ref	0	two	#coq-Poly-Exercises_2e_Church_2e_two
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	plus	#coq-Poly-Exercises_2e_Church_2e_plus
ref	0	two	#coq-Poly-Exercises_2e_Church_2e_two
ref	0	two	#coq-Poly-Exercises_2e_Church_2e_two
def	0	exp_2	coq-Poly-Exercises_2e_Church_2e_exp_2
ref	0	exp	#coq-Poly-Exercises_2e_Church_2e_exp
ref	0	three	#coq-Poly-Exercises_2e_Church_2e_three
ref	0	zero	#coq-Poly-Exercises_2e_Church_2e_zero
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	one	#coq-Poly-Exercises_2e_Church_2e_one
def	0	exp_3	coq-Poly-Exercises_2e_Church_2e_exp_3
ref	0	exp	#coq-Poly-Exercises_2e_Church_2e_exp
ref	0	three	#coq-Poly-Exercises_2e_Church_2e_three
ref	0	two	#coq-Poly-Exercises_2e_Church_2e_two
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	plus	#coq-Poly-Exercises_2e_Church_2e_plus
ref	0	mult	#coq-Poly-Exercises_2e_Church_2e_mult
ref	0	two	#coq-Poly-Exercises_2e_Church_2e_two
ref	0	mult	#coq-Poly-Exercises_2e_Church_2e_mult
ref	0	two	#coq-Poly-Exercises_2e_Church_2e_two
ref	0	two	#coq-Poly-Exercises_2e_Church_2e_two
ref	0	one	#coq-Poly-Exercises_2e_Church_2e_one
"#

/-- Links of the Coq block `(links := 85)`. -/
def b85 : String := r#"
ref	0	Church	#coq-Poly-Exercises_2e_Church
ref	0	Exercises	#coq-Poly-Exercises
"#

end LF.Poly.CoqLinks

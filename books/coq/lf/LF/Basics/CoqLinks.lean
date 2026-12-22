/-!
The identifier links of the Coq blocks of `LF.Basics`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace LF.Basics.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
def	0	day	coq-Basics-day
def	0	monday	coq-Basics-monday
def	0	tuesday	coq-Basics-tuesday
def	0	wednesday	coq-Basics-wednesday
def	0	thursday	coq-Basics-thursday
def	0	friday	coq-Basics-friday
def	0	saturday	coq-Basics-saturday
def	0	sunday	coq-Basics-sunday
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	next_working_day	coq-Basics-next_working_day
def	0	d	coq-Basics-d_3a_3
ref	0	day	#coq-Basics-day
ref	0	day	#coq-Basics-day
ref	0	d	#coq-Basics-d_3a_3
ref	0	monday	#coq-Basics-monday
ref	0	tuesday	#coq-Basics-tuesday
ref	0	tuesday	#coq-Basics-tuesday
ref	0	wednesday	#coq-Basics-wednesday
ref	0	wednesday	#coq-Basics-wednesday
ref	0	thursday	#coq-Basics-thursday
ref	0	thursday	#coq-Basics-thursday
ref	0	friday	#coq-Basics-friday
ref	0	friday	#coq-Basics-friday
ref	0	monday	#coq-Basics-monday
ref	0	saturday	#coq-Basics-saturday
ref	0	monday	#coq-Basics-monday
ref	0	sunday	#coq-Basics-sunday
ref	0	monday	#coq-Basics-monday
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
ref	0	next_working_day	#coq-Basics-next_working_day
ref	0	friday	#coq-Basics-friday
ref	0	next_working_day	#coq-Basics-next_working_day
ref	0	next_working_day	#coq-Basics-next_working_day
ref	0	saturday	#coq-Basics-saturday
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	test_next_working_day	coq-Basics-test_next_working_day
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	next_working_day	#coq-Basics-next_working_day
ref	0	next_working_day	#coq-Basics-next_working_day
ref	0	saturday	#coq-Basics-saturday
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	tuesday	#coq-Basics-tuesday
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
ref	0	String	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	bool	coq-Basics-bool
def	0	true	coq-Basics-true
def	0	false	coq-Basics-false
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	negb	coq-Basics-negb
def	0	b	coq-Basics-b_3a_7
ref	0	bool	#coq-Basics-bool
ref	0	bool	#coq-Basics-bool
ref	0	b	#coq-Basics-b_3a_7
ref	0	true	#coq-Basics-true
ref	0	false	#coq-Basics-false
ref	0	false	#coq-Basics-false
ref	0	true	#coq-Basics-true
def	0	andb	coq-Basics-andb
def	0	b₁	coq-Basics-b1_3a_9
ref	0	bool	#coq-Basics-bool
def	0	b₂	coq-Basics-b2_3a_10
ref	0	bool	#coq-Basics-bool
ref	0	bool	#coq-Basics-bool
ref	0	b₁	#coq-Basics-b1_3a_9
ref	0	true	#coq-Basics-true
ref	0	b₂	#coq-Basics-b2_3a_10
ref	0	false	#coq-Basics-false
ref	0	false	#coq-Basics-false
def	0	orb	coq-Basics-orb
def	0	b₁	coq-Basics-b1_3a_12
ref	0	bool	#coq-Basics-bool
def	0	b₂	coq-Basics-b2_3a_13
ref	0	bool	#coq-Basics-bool
ref	0	bool	#coq-Basics-bool
ref	0	b₁	#coq-Basics-b1_3a_12
ref	0	true	#coq-Basics-true
ref	0	true	#coq-Basics-true
ref	0	false	#coq-Basics-false
ref	0	b₂	#coq-Basics-b2_3a_13
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	test_orb1	coq-Basics-test_orb1
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	orb	#coq-Basics-orb
ref	0	true	#coq-Basics-true
ref	0	false	#coq-Basics-false
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
def	0	test_orb2	coq-Basics-test_orb2
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	orb	#coq-Basics-orb
ref	0	false	#coq-Basics-false
ref	0	false	#coq-Basics-false
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Basics-false
def	0	test_orb3	coq-Basics-test_orb3
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	orb	#coq-Basics-orb
ref	0	false	#coq-Basics-false
ref	0	true	#coq-Basics-true
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
def	0	test_orb4	coq-Basics-test_orb4
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	orb	#coq-Basics-orb
ref	0	true	#coq-Basics-true
ref	0	true	#coq-Basics-true
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	"	coq-Basics-_3a__3a__3a_x__27__26__26__27__x
ref	0	andb	#coq-Basics-andb
def	0	"	coq-Basics-34428c8531fd724748c0ebf19a35c764
ref	0	orb	#coq-Basics-orb
def	0	test_orb5	coq-Basics-test_orb5
ref	0	false	#coq-Basics-false
ref	0	||	#coq-Basics-34428c8531fd724748c0ebf19a35c764
ref	0	false	#coq-Basics-false
ref	0	||	#coq-Basics-34428c8531fd724748c0ebf19a35c764
ref	0	true	#coq-Basics-true
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	negb'	coq-Basics-negb_27_
def	0	b	coq-Basics-b_3a_15
ref	0	bool	#coq-Basics-bool
ref	0	bool	#coq-Basics-bool
ref	0	b	#coq-Basics-b_3a_15
ref	0	false	#coq-Basics-false
ref	0	true	#coq-Basics-true
def	0	andb'	coq-Basics-andb_27_
def	0	b₁	coq-Basics-b1_3a_16
ref	0	bool	#coq-Basics-bool
def	0	b₂	coq-Basics-b2_3a_17
ref	0	bool	#coq-Basics-bool
ref	0	bool	#coq-Basics-bool
ref	0	b₁	#coq-Basics-b1_3a_16
ref	0	b₂	#coq-Basics-b2_3a_17
ref	0	false	#coq-Basics-false
def	0	orb'	coq-Basics-orb_27_
def	0	b₁	coq-Basics-b1_3a_18
ref	0	bool	#coq-Basics-bool
def	0	b₂	coq-Basics-b2_3a_19
ref	0	bool	#coq-Basics-bool
ref	0	bool	#coq-Basics-bool
ref	0	b₁	#coq-Basics-b1_3a_18
ref	0	true	#coq-Basics-true
ref	0	b₂	#coq-Basics-b2_3a_19
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
def	0	bw	coq-Basics-bw
def	0	bw_black	coq-Basics-bw_black
def	0	bw_white	coq-Basics-bw_white
def	0	invert	coq-Basics-invert
def	0	x	coq-Basics-x_3a_22
ref	0	bw	#coq-Basics-bw
ref	0	bw	#coq-Basics-bw
ref	0	x	#coq-Basics-x_3a_22
ref	0	bw_white	#coq-Basics-bw_white
ref	0	bw_black	#coq-Basics-bw_black
ref	0	invert	#coq-Basics-invert
ref	0	bw_black	#coq-Basics-bw_black
ref	0	invert	#coq-Basics-invert
ref	0	bw_white	#coq-Basics-bw_white
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	nandb	coq-Basics-nandb
def	0	b₁	coq-Basics-b1_3a_23
ref	0	bool	#coq-Basics-bool
def	0	b₂	coq-Basics-b2_3a_24
ref	0	bool	#coq-Basics-bool
ref	0	bool	#coq-Basics-bool
def	0	test_nandb1	coq-Basics-test_nandb1
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	nandb	#coq-Basics-nandb
ref	0	true	#coq-Basics-true
ref	0	false	#coq-Basics-false
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
def	0	test_nandb2	coq-Basics-test_nandb2
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	nandb	#coq-Basics-nandb
ref	0	false	#coq-Basics-false
ref	0	false	#coq-Basics-false
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
def	0	test_nandb3	coq-Basics-test_nandb3
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	nandb	#coq-Basics-nandb
ref	0	false	#coq-Basics-false
ref	0	true	#coq-Basics-true
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
def	0	test_nandb4	coq-Basics-test_nandb4
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	nandb	#coq-Basics-nandb
ref	0	true	#coq-Basics-true
ref	0	true	#coq-Basics-true
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Basics-false
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	andb3	coq-Basics-andb3
def	0	b₁	coq-Basics-b1_3a_25
ref	0	bool	#coq-Basics-bool
def	0	b₂	coq-Basics-b2_3a_26
ref	0	bool	#coq-Basics-bool
def	0	b₃	coq-Basics-b3_3a_27
ref	0	bool	#coq-Basics-bool
ref	0	bool	#coq-Basics-bool
def	0	test_andb31	coq-Basics-test_andb31
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	andb3	#coq-Basics-andb3
ref	0	true	#coq-Basics-true
ref	0	true	#coq-Basics-true
ref	0	true	#coq-Basics-true
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
def	0	test_andb32	coq-Basics-test_andb32
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	andb3	#coq-Basics-andb3
ref	0	false	#coq-Basics-false
ref	0	true	#coq-Basics-true
ref	0	true	#coq-Basics-true
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Basics-false
def	0	test_andb33	coq-Basics-test_andb33
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	andb3	#coq-Basics-andb3
ref	0	true	#coq-Basics-true
ref	0	false	#coq-Basics-false
ref	0	true	#coq-Basics-true
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Basics-false
def	0	test_andb34	coq-Basics-test_andb34
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	andb3	#coq-Basics-andb3
ref	0	true	#coq-Basics-true
ref	0	true	#coq-Basics-true
ref	0	false	#coq-Basics-false
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Basics-false
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
ref	0	true	#coq-Basics-true
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
ref	0	true	#coq-Basics-true
ref	0	bool	#coq-Basics-bool
ref	0	negb	#coq-Basics-negb
ref	0	true	#coq-Basics-true
ref	0	bool	#coq-Basics-bool
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
ref	0	negb	#coq-Basics-negb
ref	0	bool	#coq-Basics-bool
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	bool	#coq-Basics-bool
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
def	0	rgb	coq-Basics-rgb
def	0	red	coq-Basics-red
def	0	green	coq-Basics-green
def	0	blue	coq-Basics-blue
def	0	color	coq-Basics-color
def	0	black	coq-Basics-black
def	0	white	coq-Basics-white
def	0	primary	coq-Basics-primary
def	0	p	coq-Basics-p_3a_32
ref	0	rgb	#coq-Basics-rgb
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
def	0	monochrome	coq-Basics-monochrome
def	0	c	coq-Basics-c_3a_33
ref	0	color	#coq-Basics-color
ref	0	bool	#coq-Basics-bool
ref	0	c	#coq-Basics-c_3a_33
ref	0	black	#coq-Basics-black
ref	0	true	#coq-Basics-true
ref	0	white	#coq-Basics-white
ref	0	true	#coq-Basics-true
ref	0	primary	#coq-Basics-primary
ref	0	false	#coq-Basics-false
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
def	0	isred	coq-Basics-isred
def	0	c	coq-Basics-c_3a_35
ref	0	color	#coq-Basics-color
ref	0	bool	#coq-Basics-bool
ref	0	c	#coq-Basics-c_3a_35
ref	0	black	#coq-Basics-black
ref	0	false	#coq-Basics-false
ref	0	white	#coq-Basics-white
ref	0	false	#coq-Basics-false
ref	0	primary	#coq-Basics-primary
ref	0	red	#coq-Basics-red
ref	0	true	#coq-Basics-true
ref	0	primary	#coq-Basics-primary
ref	0	false	#coq-Basics-false
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
def	0	Playground	coq-Basics-Playground
def	0	foo	coq-Basics-Playground_2e_foo
ref	0	rgb	#coq-Basics-rgb
ref	0	blue	#coq-Basics-blue
ref	0	Playground	#coq-Basics-Playground
def	0	foo	coq-Basics-foo
ref	0	bool	#coq-Basics-bool
ref	0	true	#coq-Basics-true
ref	0	Playground.foo	#coq-Basics-foo
ref	0	rgb	#coq-Basics-rgb
ref	0	foo	#coq-Basics-foo
ref	0	bool	#coq-Basics-bool
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
def	0	TuplePlayground	coq-Basics-TuplePlayground
"#

/-- Links of the Coq block `(links := 22)`. -/
def b22 : String := r#"
def	0	bit	coq-Basics-TuplePlayground_2e_bit
def	0	B₁	coq-Basics-TuplePlayground_2e_B1
def	0	B₀	coq-Basics-TuplePlayground_2e_B0
def	0	nybble	coq-Basics-TuplePlayground_2e_nybble
def	0	bits	coq-Basics-TuplePlayground_2e_bits
def	0	b₀	coq-Basics-b0_3a_41
def	0	b₁	coq-Basics-b1_3a_42
def	0	b₂	coq-Basics-b2_3a_43
def	0	b₃	coq-Basics-b3_3a_44
ref	0	bit	#coq-Basics-TuplePlayground_2e_bit
ref	0	bits	#coq-Basics-TuplePlayground_2e_bits
ref	0	B₁	#coq-Basics-TuplePlayground_2e_B1
ref	0	B₀	#coq-Basics-TuplePlayground_2e_B0
ref	0	B₁	#coq-Basics-TuplePlayground_2e_B1
ref	0	B₀	#coq-Basics-TuplePlayground_2e_B0
ref	0	nybble	#coq-Basics-TuplePlayground_2e_nybble
"#

/-- Links of the Coq block `(links := 23)`. -/
def b23 : String := r#"
def	0	all_zero	coq-Basics-TuplePlayground_2e_all_zero
def	0	nb	coq-Basics-nb_3a_45
ref	0	nybble	#coq-Basics-TuplePlayground_2e_nybble
ref	0	bool	#coq-Basics-bool
ref	0	nb	#coq-Basics-nb_3a_45
ref	0	bits	#coq-Basics-TuplePlayground_2e_bits
ref	0	B₀	#coq-Basics-TuplePlayground_2e_B0
ref	0	B₀	#coq-Basics-TuplePlayground_2e_B0
ref	0	B₀	#coq-Basics-TuplePlayground_2e_B0
ref	0	B₀	#coq-Basics-TuplePlayground_2e_B0
ref	0	true	#coq-Basics-true
ref	0	bits	#coq-Basics-TuplePlayground_2e_bits
ref	0	false	#coq-Basics-false
"#

/-- Links of the Coq block `(links := 24)`. -/
def b24 : String := r#"
ref	0	all_zero	#coq-Basics-TuplePlayground_2e_all_zero
ref	0	bits	#coq-Basics-TuplePlayground_2e_bits
ref	0	B₁	#coq-Basics-TuplePlayground_2e_B1
ref	0	B₀	#coq-Basics-TuplePlayground_2e_B0
ref	0	B₁	#coq-Basics-TuplePlayground_2e_B1
ref	0	B₀	#coq-Basics-TuplePlayground_2e_B0
ref	0	all_zero	#coq-Basics-TuplePlayground_2e_all_zero
ref	0	bits	#coq-Basics-TuplePlayground_2e_bits
ref	0	B₀	#coq-Basics-TuplePlayground_2e_B0
ref	0	B₀	#coq-Basics-TuplePlayground_2e_B0
ref	0	B₀	#coq-Basics-TuplePlayground_2e_B0
ref	0	B₀	#coq-Basics-TuplePlayground_2e_B0
ref	0	TuplePlayground	#coq-Basics-TuplePlayground
"#

/-- Links of the Coq block `(links := 25)`. -/
def b25 : String := r#"
def	0	NatPlayground	coq-Basics-NatPlayground
"#

/-- Links of the Coq block `(links := 26)`. -/
def b26 : String := r#"
def	0	nat	coq-Basics-NatPlayground_2e_nat
def	0	O	coq-Basics-NatPlayground_2e_O
def	0	S	coq-Basics-NatPlayground_2e_S
def	0	n	coq-Basics-n_3a_49
ref	0	nat	@Basics
"#

/-- Links of the Coq block `(links := 27)`. -/
def b27 : String := r#"
def	0	otherNat	coq-Basics-NatPlayground_2e_otherNat
def	0	stop	coq-Basics-NatPlayground_2e_stop
def	0	tick	coq-Basics-NatPlayground_2e_tick
def	0	foo	coq-Basics-foo_3a_52
ref	0	otherNat	@Basics
"#

/-- Links of the Coq block `(links := 28)`. -/
def b28 : String := r#"
def	0	pred	coq-Basics-NatPlayground_2e_pred
def	0	n	coq-Basics-n_3a_53
ref	0	nat	#coq-Basics-NatPlayground_2e_nat
ref	0	nat	#coq-Basics-NatPlayground_2e_nat
ref	0	n	#coq-Basics-n_3a_53
ref	0	O	#coq-Basics-NatPlayground_2e_O
ref	0	O	#coq-Basics-NatPlayground_2e_O
ref	0	S	#coq-Basics-NatPlayground_2e_S
"#

/-- Links of the Coq block `(links := 29)`. -/
def b29 : String := r#"
ref	0	NatPlayground	#coq-Basics-NatPlayground
"#

/-- Links of the Coq block `(links := 30)`. -/
def b30 : String := r#"
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
def	0	minustwo	coq-Basics-minustwo
def	0	n	coq-Basics-n_3a_55
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-Basics-n_3a_55
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	minustwo	#coq-Basics-minustwo
"#

/-- Links of the Coq block `(links := 31)`. -/
def b31 : String := r#"
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	pred	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#pred
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	minustwo	#coq-Basics-minustwo
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
"#

/-- Links of the Coq block `(links := 32)`. -/
def b32 : String := r#"
def	0	even	coq-Basics-even
def	0	n	coq-Basics-n_3a_57
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	bool	#coq-Basics-bool
ref	0	n	#coq-Basics-n_3a_57
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
ref	0	true	#coq-Basics-true
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
ref	0	false	#coq-Basics-false
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	even	@Basics
"#

/-- Links of the Coq block `(links := 33)`. -/
def b33 : String := r#"
def	0	odd	coq-Basics-odd
def	0	n	coq-Basics-n_3a_60
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	bool	#coq-Basics-bool
ref	0	negb	#coq-Basics-negb
ref	0	even	#coq-Basics-even
ref	0	n	#coq-Basics-n_3a_60
def	0	test_odd1	coq-Basics-test_odd1
ref	0	odd	#coq-Basics-odd
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
def	0	test_odd2	coq-Basics-test_odd2
ref	0	odd	#coq-Basics-odd
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Basics-false
"#

/-- Links of the Coq block `(links := 34)`. -/
def b34 : String := r#"
def	0	NatPlayground2	coq-Basics-NatPlayground2
def	0	plus	coq-Basics-NatPlayground2_2e_plus
def	0	n	coq-Basics-n_3a_61
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	m	coq-Basics-m_3a_62
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-Basics-n_3a_61
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
ref	0	m	#coq-Basics-m_3a_62
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	plus	@Basics
ref	0	m	#coq-Basics-m_3a_62
"#

/-- Links of the Coq block `(links := 35)`. -/
def b35 : String := r#"
ref	0	plus	#coq-Basics-NatPlayground2_2e_plus
"#

/-- Links of the Coq block `(links := 36)`. -/
def b36 : String := r#"
def	0	mult	coq-Basics-NatPlayground2_2e_mult
def	0	n	coq-Basics-n_3a_65
def	0	m	coq-Basics-m_3a_66
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-Basics-n_3a_65
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	plus	#coq-Basics-NatPlayground2_2e_plus
ref	0	m	#coq-Basics-m_3a_66
ref	0	mult	@Basics
ref	0	m	#coq-Basics-m_3a_66
def	0	test_mult1	coq-Basics-NatPlayground2_2e_test_mult1
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	mult	#coq-Basics-NatPlayground2_2e_mult
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 37)`. -/
def b37 : String := r#"
def	0	minus	coq-Basics-NatPlayground2_2e_minus
def	0	n	coq-Basics-n_3a_69
def	0	m	coq-Basics-m_3a_70
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-Basics-n_3a_69
ref	0	m	#coq-Basics-m_3a_70
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
ref	0	n	#coq-Basics-n_3a_69
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	minus	@Basics
ref	0	NatPlayground2	#coq-Basics-NatPlayground2
def	0	exp	coq-Basics-exp
def	0	base	coq-Basics-base_3a_74
def	0	power	coq-Basics-power_3a_75
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	power	#coq-Basics-power_3a_75
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	mult	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#mult
ref	0	base	#coq-Basics-base_3a_74
ref	0	exp	@Basics
ref	0	base	#coq-Basics-base_3a_74
"#

/-- Links of the Coq block `(links := 38)`. -/
def b38 : String := r#"
def	0	factorial	coq-Basics-factorial
def	0	n	coq-Basics-n_3a_78
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	test_factorial1	coq-Basics-test_factorial1
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	factorial	#coq-Basics-factorial
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	test_factorial2	coq-Basics-test_factorial2
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	factorial	#coq-Basics-factorial
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	mult	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#mult
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 39)`. -/
def b39 : String := r#"
def	0	"	coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	plus	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#plus
def	0	"	coq-Basics-_3a__3a_nat_scope_3a_x__27_-_27__x
ref	0	minus	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#minus
def	0	"	coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	mult	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#mult
ref	2	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
"#

/-- Links of the Coq block `(links := 40)`. -/
def b40 : String := r#"
def	0	eqb	coq-Basics-eqb
def	0	n	coq-Basics-n_3a_80
def	0	m	coq-Basics-m_3a_81
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	bool	#coq-Basics-bool
ref	0	n	#coq-Basics-n_3a_80
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
ref	0	m	#coq-Basics-m_3a_81
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
ref	0	true	#coq-Basics-true
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	false	#coq-Basics-false
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	m	#coq-Basics-m_3a_81
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
ref	0	false	#coq-Basics-false
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	eqb	@Basics
"#

/-- Links of the Coq block `(links := 41)`. -/
def b41 : String := r#"
def	0	leb	coq-Basics-leb
def	0	n	coq-Basics-n_3a_86
def	0	m	coq-Basics-m_3a_87
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	bool	#coq-Basics-bool
ref	0	n	#coq-Basics-n_3a_86
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
ref	0	true	#coq-Basics-true
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	m	#coq-Basics-m_3a_87
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
ref	0	false	#coq-Basics-false
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	leb	@Basics
def	0	test_leb1	coq-Basics-test_leb1
ref	0	leb	#coq-Basics-leb
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
def	0	test_leb2	coq-Basics-test_leb2
ref	0	leb	#coq-Basics-leb
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
def	0	test_leb3	coq-Basics-test_leb3
ref	0	leb	#coq-Basics-leb
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Basics-false
"#

/-- Links of the Coq block `(links := 42)`. -/
def b42 : String := r#"
def	0	"	coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	eqb	#coq-Basics-eqb
def	0	"	coq-Basics-0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	leb	#coq-Basics-leb
def	0	test_leb3'	coq-Basics-test_leb3_27_
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	<=?	#coq-Basics-0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Basics-false
"#

/-- Links of the Coq block `(links := 43)`. -/
def b43 : String := r#"
def	0	ltb	coq-Basics-ltb
def	0	n	coq-Basics-n_3a_91
def	0	m	coq-Basics-m_3a_92
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	bool	#coq-Basics-bool
def	0	"	coq-Basics-6b7621b45fff0af5e2b2cbb2bc2d4e1d
ref	0	ltb	#coq-Basics-ltb
def	0	test_ltb1	coq-Basics-test_ltb1
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	ltb	#coq-Basics-ltb
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Basics-false
def	0	test_ltb2	coq-Basics-test_ltb2
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	ltb	#coq-Basics-ltb
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
def	0	test_ltb3	coq-Basics-test_ltb3
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	ltb	#coq-Basics-ltb
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Basics-false
"#

/-- Links of the Coq block `(links := 44)`. -/
def b44 : String := r#"
def	0	plus_1_1	coq-Basics-plus_1_1
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 45)`. -/
def b45 : String := r#"
def	0	plus_O_n	coq-Basics-plus_O_n
def	0	n	coq-Basics-n_3a_93
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-Basics-n_3a_93
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Basics-n_3a_93
"#

/-- Links of the Coq block `(links := 46)`. -/
def b46 : String := r#"
def	0	plus_O_n'	coq-Basics-plus_O_n_27_
def	0	n	coq-Basics-n_3a_94
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-Basics-n_3a_94
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Basics-n_3a_94
"#

/-- Links of the Coq block `(links := 47)`. -/
def b47 : String := r#"
def	0	plus_O_n''	coq-Basics-plus_O_n_27__27_
def	0	n	coq-Basics-n_3a_95
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-Basics-n_3a_95
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Basics-n_3a_95
"#

/-- Links of the Coq block `(links := 48)`. -/
def b48 : String := r#"
def	0	plus_1_l	coq-Basics-plus_1_l
def	0	n	coq-Basics-n_3a_96
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-Basics-n_3a_96
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-Basics-n_3a_96
def	0	mult_0_l	coq-Basics-mult_0_l
def	0	n	coq-Basics-n_3a_97
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	n	#coq-Basics-n_3a_97
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 49)`. -/
def b49 : String := r#"
def	0	plus_id_example	coq-Basics-plus_id_example
def	0	n	coq-Basics-n_3a_98
def	0	m	coq-Basics-m_3a_99
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-Basics-n_3a_98
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-Basics-m_3a_99
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-Basics-n_3a_98
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-Basics-n_3a_98
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-Basics-m_3a_99
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-Basics-m_3a_99
"#

/-- Links of the Coq block `(links := 50)`. -/
def b50 : String := r#"
def	0	plus_id_exercise	coq-Basics-plus_id_exercise
def	0	n	coq-Basics-n_3a_100
def	0	m	coq-Basics-m_3a_101
def	0	o	coq-Basics-o_3a_102
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-Basics-n_3a_100
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-Basics-m_3a_101
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	m	#coq-Basics-m_3a_101
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	o	#coq-Basics-o_3a_102
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-Basics-n_3a_100
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-Basics-m_3a_101
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-Basics-m_3a_101
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	o	#coq-Basics-o_3a_102
"#

/-- Links of the Coq block `(links := 51)`. -/
def b51 : String := r#"
ref	0	mult_n_O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#mult_n_O
ref	0	mult_n_Sm	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#mult_n_Sm
"#

/-- Links of the Coq block `(links := 52)`. -/
def b52 : String := r#"
def	0	mult_n_0_m_0	coq-Basics-mult_n_0_m_0
def	0	p	coq-Basics-p_3a_103
def	0	q	coq-Basics-q_3a_104
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	p	#coq-Basics-p_3a_103
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	q	#coq-Basics-q_3a_104
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	mult_n_O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#mult_n_O
ref	0	mult_n_O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#mult_n_O
"#

/-- Links of the Coq block `(links := 53)`. -/
def b53 : String := r#"
def	0	mult_n_1	coq-Basics-mult_n_1
def	0	p	coq-Basics-p_3a_105
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	p	#coq-Basics-p_3a_105
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	p	#coq-Basics-p_3a_105
"#

/-- Links of the Coq block `(links := 54)`. -/
def b54 : String := r#"
def	0	plus_1_neq_0_firsttry	coq-Basics-plus_1_neq_0_firsttry
def	0	n	coq-Basics-n_3a_106
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	n	#coq-Basics-n_3a_106
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	)	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	=?	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Basics-false
"#

/-- Links of the Coq block `(links := 55)`. -/
def b55 : String := r#"
def	0	plus_1_neq_0	coq-Basics-plus_1_neq_0
def	0	n	coq-Basics-n_3a_107
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	n	#coq-Basics-n_3a_107
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	)	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	=?	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Basics-false
"#

/-- Links of the Coq block `(links := 56)`. -/
def b56 : String := r#"
def	0	negb_involutive	coq-Basics-negb_involutive
def	0	b	coq-Basics-b_3a_108
ref	0	bool	#coq-Basics-bool
ref	0	negb	#coq-Basics-negb
ref	0	negb	#coq-Basics-negb
ref	0	b	#coq-Basics-b_3a_108
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	b	#coq-Basics-b_3a_108
"#

/-- Links of the Coq block `(links := 57)`. -/
def b57 : String := r#"
def	0	andb_commutative	coq-Basics-andb_commutative
def	0	b	coq-Basics-b_3a_109
def	0	c	coq-Basics-c_3a_110
ref	0	andb	#coq-Basics-andb
ref	0	b	#coq-Basics-b_3a_109
ref	0	c	#coq-Basics-c_3a_110
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	andb	#coq-Basics-andb
ref	0	c	#coq-Basics-c_3a_110
ref	0	b	#coq-Basics-b_3a_109
"#

/-- Links of the Coq block `(links := 58)`. -/
def b58 : String := r#"
def	0	andb_commutative'	coq-Basics-andb_commutative_27_
def	0	b	coq-Basics-b_3a_111
def	0	c	coq-Basics-c_3a_112
ref	0	andb	#coq-Basics-andb
ref	0	b	#coq-Basics-b_3a_111
ref	0	c	#coq-Basics-c_3a_112
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	andb	#coq-Basics-andb
ref	0	c	#coq-Basics-c_3a_112
ref	0	b	#coq-Basics-b_3a_111
"#

/-- Links of the Coq block `(links := 59)`. -/
def b59 : String := r#"
def	0	andb3_exchange	coq-Basics-andb3_exchange
def	0	b	coq-Basics-b_3a_113
def	0	c	coq-Basics-c_3a_114
def	0	d	coq-Basics-d_3a_115
ref	0	andb	#coq-Basics-andb
ref	0	andb	#coq-Basics-andb
ref	0	b	#coq-Basics-b_3a_113
ref	0	c	#coq-Basics-c_3a_114
ref	0	d	#coq-Basics-d_3a_115
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	andb	#coq-Basics-andb
ref	0	andb	#coq-Basics-andb
ref	0	b	#coq-Basics-b_3a_113
ref	0	d	#coq-Basics-d_3a_115
ref	0	c	#coq-Basics-c_3a_114
"#

/-- Links of the Coq block `(links := 60)`. -/
def b60 : String := r#"
def	0	andb_true_elim2	coq-Basics-andb_true_elim2
def	0	b	coq-Basics-b_3a_116
def	0	c	coq-Basics-c_3a_117
ref	0	bool	#coq-Basics-bool
ref	0	andb	#coq-Basics-andb
ref	0	b	#coq-Basics-b_3a_116
ref	0	c	#coq-Basics-c_3a_117
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	c	#coq-Basics-c_3a_117
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
"#

/-- Links of the Coq block `(links := 61)`. -/
def b61 : String := r#"
def	0	plus_1_neq_0'	coq-Basics-plus_1_neq_0_27_
def	0	n	coq-Basics-n_3a_118
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	n	#coq-Basics-n_3a_118
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	)	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	=?	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Basics-false
"#

/-- Links of the Coq block `(links := 62)`. -/
def b62 : String := r#"
def	0	andb_commutative''	coq-Basics-andb_commutative_27__27_
def	0	b	coq-Basics-b_3a_119
def	0	c	coq-Basics-c_3a_120
ref	0	andb	#coq-Basics-andb
ref	0	b	#coq-Basics-b_3a_119
ref	0	c	#coq-Basics-c_3a_120
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	andb	#coq-Basics-andb
ref	0	c	#coq-Basics-c_3a_120
ref	0	b	#coq-Basics-b_3a_119
"#

/-- Links of the Coq block `(links := 63)`. -/
def b63 : String := r#"
def	0	zero_nbeq_plus_1	coq-Basics-zero_nbeq_plus_1
def	0	n	coq-Basics-n_3a_121
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	=?	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	(	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	n	#coq-Basics-n_3a_121
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	)	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Basics-false
"#

/-- Links of the Coq block `(links := 64)`. -/
def b64 : String := r#"
ref	0	plus	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#plus
ref	0	mult	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#mult
"#

/-- Links of the Coq block `(links := 65)`. -/
def b65 : String := r#"
def	0	plus'	coq-Basics-plus_27_
def	0	n	coq-Basics-n_3a_122
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	m	coq-Basics-m_3a_123
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-Basics-n_3a_122
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
ref	0	m	#coq-Basics-m_3a_123
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	plus'	@Basics
ref	0	m	#coq-Basics-m_3a_123
"#

/-- Links of the Coq block `(links := 66)`. -/
def b66 : String := r#"
def	0	identity_fn_applied_twice	coq-Basics-identity_fn_applied_twice
def	0	f	coq-Basics-f_3a_126
ref	0	bool	#coq-Basics-bool
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	bool	#coq-Basics-bool
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	x	coq-Basics-x_3a_127
ref	0	bool	#coq-Basics-bool
ref	0	f	#coq-Basics-f_3a_126
ref	0	x	#coq-Basics-x_3a_127
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	x	#coq-Basics-x_3a_127
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	b	coq-Basics-b_3a_128
ref	0	bool	#coq-Basics-bool
ref	0	f	#coq-Basics-f_3a_126
ref	0	f	#coq-Basics-f_3a_126
ref	0	b	#coq-Basics-b_3a_128
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	b	#coq-Basics-b_3a_128
"#

/-- Links of the Coq block `(links := 67)`. -/
def b67 : String := r#"
def	0	manual_grade_for_negation_fn_applied_twice	coq-Basics-manual_grade_for_negation_fn_applied_twice
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
"#

/-- Links of the Coq block `(links := 68)`. -/
def b68 : String := r#"
def	0	andb_eq_orb	coq-Basics-andb_eq_orb
def	0	b	coq-Basics-b_3a_129
def	0	c	coq-Basics-c_3a_130
ref	0	bool	#coq-Basics-bool
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	andb	#coq-Basics-andb
ref	0	b	#coq-Basics-b_3a_129
ref	0	c	#coq-Basics-c_3a_130
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	orb	#coq-Basics-orb
ref	0	b	#coq-Basics-b_3a_129
ref	0	c	#coq-Basics-c_3a_130
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	b	#coq-Basics-b_3a_129
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	c	#coq-Basics-c_3a_130
"#

/-- Links of the Coq block `(links := 69)`. -/
def b69 : String := r#"
def	0	LateDays	coq-Basics-LateDays
"#

/-- Links of the Coq block `(links := 70)`. -/
def b70 : String := r#"
def	0	letter	coq-Basics-LateDays_2e_letter
def	0	A	coq-Basics-LateDays_2e_A
def	0	B	coq-Basics-LateDays_2e_B
def	0	C	coq-Basics-LateDays_2e_C
def	0	D	coq-Basics-LateDays_2e_D
def	0	F	coq-Basics-LateDays_2e_F
"#

/-- Links of the Coq block `(links := 71)`. -/
def b71 : String := r#"
def	0	modifier	coq-Basics-LateDays_2e_modifier
def	0	Plus	coq-Basics-LateDays_2e_Plus
def	0	Natural	coq-Basics-LateDays_2e_Natural
def	0	Minus	coq-Basics-LateDays_2e_Minus
"#

/-- Links of the Coq block `(links := 72)`. -/
def b72 : String := r#"
def	0	grade	coq-Basics-LateDays_2e_grade
def	0	Grade	coq-Basics-LateDays_2e_Grade
def	0	l	coq-Basics-l_3a_137
ref	0	letter	#coq-Basics-LateDays_2e_letter
def	0	m	coq-Basics-m_3a_138
ref	0	modifier	#coq-Basics-LateDays_2e_modifier
"#

/-- Links of the Coq block `(links := 73)`. -/
def b73 : String := r#"
def	0	comparison	coq-Basics-LateDays_2e_comparison
def	0	Eq	coq-Basics-LateDays_2e_Eq
def	0	Lt	coq-Basics-LateDays_2e_Lt
def	0	Gt	coq-Basics-LateDays_2e_Gt
"#

/-- Links of the Coq block `(links := 74)`. -/
def b74 : String := r#"
def	0	letter_comparison	coq-Basics-LateDays_2e_letter_comparison
def	0	l₁	coq-Basics-l1_3a_141
def	0	l₂	coq-Basics-l2_3a_142
ref	0	letter	#coq-Basics-LateDays_2e_letter
ref	0	comparison	#coq-Basics-LateDays_2e_comparison
ref	0	l₁	#coq-Basics-l1_3a_141
ref	0	l₂	#coq-Basics-l2_3a_142
ref	0	A	#coq-Basics-LateDays_2e_A
ref	0	A	#coq-Basics-LateDays_2e_A
ref	0	Eq	#coq-Basics-LateDays_2e_Eq
ref	0	A	#coq-Basics-LateDays_2e_A
ref	0	Gt	#coq-Basics-LateDays_2e_Gt
ref	0	B	#coq-Basics-LateDays_2e_B
ref	0	A	#coq-Basics-LateDays_2e_A
ref	0	Lt	#coq-Basics-LateDays_2e_Lt
ref	0	B	#coq-Basics-LateDays_2e_B
ref	0	B	#coq-Basics-LateDays_2e_B
ref	0	Eq	#coq-Basics-LateDays_2e_Eq
ref	0	B	#coq-Basics-LateDays_2e_B
ref	0	Gt	#coq-Basics-LateDays_2e_Gt
ref	0	C	#coq-Basics-LateDays_2e_C
ref	0	A	#coq-Basics-LateDays_2e_A
ref	0	B	#coq-Basics-LateDays_2e_B
ref	0	Lt	#coq-Basics-LateDays_2e_Lt
ref	0	C	#coq-Basics-LateDays_2e_C
ref	0	C	#coq-Basics-LateDays_2e_C
ref	0	Eq	#coq-Basics-LateDays_2e_Eq
ref	0	C	#coq-Basics-LateDays_2e_C
ref	0	Gt	#coq-Basics-LateDays_2e_Gt
ref	0	D	#coq-Basics-LateDays_2e_D
ref	0	A	#coq-Basics-LateDays_2e_A
ref	0	B	#coq-Basics-LateDays_2e_B
ref	0	C	#coq-Basics-LateDays_2e_C
ref	0	Lt	#coq-Basics-LateDays_2e_Lt
ref	0	D	#coq-Basics-LateDays_2e_D
ref	0	D	#coq-Basics-LateDays_2e_D
ref	0	Eq	#coq-Basics-LateDays_2e_Eq
ref	0	D	#coq-Basics-LateDays_2e_D
ref	0	Gt	#coq-Basics-LateDays_2e_Gt
ref	0	F	#coq-Basics-LateDays_2e_F
ref	0	A	#coq-Basics-LateDays_2e_A
ref	0	B	#coq-Basics-LateDays_2e_B
ref	0	C	#coq-Basics-LateDays_2e_C
ref	0	D	#coq-Basics-LateDays_2e_D
ref	0	Lt	#coq-Basics-LateDays_2e_Lt
ref	0	F	#coq-Basics-LateDays_2e_F
ref	0	F	#coq-Basics-LateDays_2e_F
ref	0	Eq	#coq-Basics-LateDays_2e_Eq
"#

/-- Links of the Coq block `(links := 75)`. -/
def b75 : String := r#"
ref	0	letter_comparison	#coq-Basics-LateDays_2e_letter_comparison
ref	0	B	#coq-Basics-LateDays_2e_B
ref	0	A	#coq-Basics-LateDays_2e_A
"#

/-- Links of the Coq block `(links := 76)`. -/
def b76 : String := r#"
ref	0	letter_comparison	#coq-Basics-LateDays_2e_letter_comparison
ref	0	D	#coq-Basics-LateDays_2e_D
ref	0	D	#coq-Basics-LateDays_2e_D
"#

/-- Links of the Coq block `(links := 77)`. -/
def b77 : String := r#"
ref	0	letter_comparison	#coq-Basics-LateDays_2e_letter_comparison
ref	0	B	#coq-Basics-LateDays_2e_B
ref	0	F	#coq-Basics-LateDays_2e_F
"#

/-- Links of the Coq block `(links := 78)`. -/
def b78 : String := r#"
def	0	letter_comparison_Eq	coq-Basics-LateDays_2e_letter_comparison_Eq
def	0	l	coq-Basics-l_3a_145
ref	0	letter_comparison	#coq-Basics-LateDays_2e_letter_comparison
ref	0	l	#coq-Basics-l_3a_145
ref	0	l	#coq-Basics-l_3a_145
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Eq	#coq-Basics-LateDays_2e_Eq
"#

/-- Links of the Coq block `(links := 79)`. -/
def b79 : String := r#"
def	0	modifier_comparison	coq-Basics-LateDays_2e_modifier_comparison
def	0	m₁	coq-Basics-m1_3a_146
def	0	m₂	coq-Basics-m2_3a_147
ref	0	modifier	#coq-Basics-LateDays_2e_modifier
ref	0	comparison	#coq-Basics-LateDays_2e_comparison
ref	0	m₁	#coq-Basics-m1_3a_146
ref	0	m₂	#coq-Basics-m2_3a_147
ref	0	Plus	#coq-Basics-LateDays_2e_Plus
ref	0	Plus	#coq-Basics-LateDays_2e_Plus
ref	0	Eq	#coq-Basics-LateDays_2e_Eq
ref	0	Plus	#coq-Basics-LateDays_2e_Plus
ref	0	Gt	#coq-Basics-LateDays_2e_Gt
ref	0	Natural	#coq-Basics-LateDays_2e_Natural
ref	0	Plus	#coq-Basics-LateDays_2e_Plus
ref	0	Lt	#coq-Basics-LateDays_2e_Lt
ref	0	Natural	#coq-Basics-LateDays_2e_Natural
ref	0	Natural	#coq-Basics-LateDays_2e_Natural
ref	0	Eq	#coq-Basics-LateDays_2e_Eq
ref	0	Natural	#coq-Basics-LateDays_2e_Natural
ref	0	Gt	#coq-Basics-LateDays_2e_Gt
ref	0	Minus	#coq-Basics-LateDays_2e_Minus
ref	0	Plus	#coq-Basics-LateDays_2e_Plus
ref	0	Natural	#coq-Basics-LateDays_2e_Natural
ref	0	Lt	#coq-Basics-LateDays_2e_Lt
ref	0	Minus	#coq-Basics-LateDays_2e_Minus
ref	0	Minus	#coq-Basics-LateDays_2e_Minus
ref	0	Eq	#coq-Basics-LateDays_2e_Eq
"#

/-- Links of the Coq block `(links := 80)`. -/
def b80 : String := r#"
def	0	grade_comparison	coq-Basics-LateDays_2e_grade_comparison
def	0	g₁	coq-Basics-g1_3a_150
def	0	g₂	coq-Basics-g2_3a_151
ref	0	grade	#coq-Basics-LateDays_2e_grade
ref	0	comparison	#coq-Basics-LateDays_2e_comparison
"#

/-- Links of the Coq block `(links := 81)`. -/
def b81 : String := r#"
def	0	test_grade_comparison1	coq-Basics-LateDays_2e_test_grade_comparison1
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	grade_comparison	#coq-Basics-LateDays_2e_grade_comparison
ref	0	Grade	#coq-Basics-LateDays_2e_Grade
ref	0	A	#coq-Basics-LateDays_2e_A
ref	0	Minus	#coq-Basics-LateDays_2e_Minus
ref	0	Grade	#coq-Basics-LateDays_2e_Grade
ref	0	B	#coq-Basics-LateDays_2e_B
ref	0	Plus	#coq-Basics-LateDays_2e_Plus
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Gt	#coq-Basics-LateDays_2e_Gt
def	0	test_grade_comparison2	coq-Basics-LateDays_2e_test_grade_comparison2
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	grade_comparison	#coq-Basics-LateDays_2e_grade_comparison
ref	0	Grade	#coq-Basics-LateDays_2e_Grade
ref	0	A	#coq-Basics-LateDays_2e_A
ref	0	Minus	#coq-Basics-LateDays_2e_Minus
ref	0	Grade	#coq-Basics-LateDays_2e_Grade
ref	0	A	#coq-Basics-LateDays_2e_A
ref	0	Plus	#coq-Basics-LateDays_2e_Plus
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Lt	#coq-Basics-LateDays_2e_Lt
def	0	test_grade_comparison3	coq-Basics-LateDays_2e_test_grade_comparison3
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	grade_comparison	#coq-Basics-LateDays_2e_grade_comparison
ref	0	Grade	#coq-Basics-LateDays_2e_Grade
ref	0	F	#coq-Basics-LateDays_2e_F
ref	0	Plus	#coq-Basics-LateDays_2e_Plus
ref	0	Grade	#coq-Basics-LateDays_2e_Grade
ref	0	F	#coq-Basics-LateDays_2e_F
ref	0	Plus	#coq-Basics-LateDays_2e_Plus
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Eq	#coq-Basics-LateDays_2e_Eq
def	0	test_grade_comparison4	coq-Basics-LateDays_2e_test_grade_comparison4
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	grade_comparison	#coq-Basics-LateDays_2e_grade_comparison
ref	0	Grade	#coq-Basics-LateDays_2e_Grade
ref	0	B	#coq-Basics-LateDays_2e_B
ref	0	Minus	#coq-Basics-LateDays_2e_Minus
ref	0	Grade	#coq-Basics-LateDays_2e_Grade
ref	0	C	#coq-Basics-LateDays_2e_C
ref	0	Plus	#coq-Basics-LateDays_2e_Plus
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Gt	#coq-Basics-LateDays_2e_Gt
"#

/-- Links of the Coq block `(links := 82)`. -/
def b82 : String := r#"
def	0	lower_letter	coq-Basics-LateDays_2e_lower_letter
def	0	l	coq-Basics-l_3a_152
ref	0	letter	#coq-Basics-LateDays_2e_letter
ref	0	letter	#coq-Basics-LateDays_2e_letter
ref	0	l	#coq-Basics-l_3a_152
ref	0	A	#coq-Basics-LateDays_2e_A
ref	0	B	#coq-Basics-LateDays_2e_B
ref	0	B	#coq-Basics-LateDays_2e_B
ref	0	C	#coq-Basics-LateDays_2e_C
ref	0	C	#coq-Basics-LateDays_2e_C
ref	0	D	#coq-Basics-LateDays_2e_D
ref	0	D	#coq-Basics-LateDays_2e_D
ref	0	F	#coq-Basics-LateDays_2e_F
ref	0	F	#coq-Basics-LateDays_2e_F
ref	0	F	#coq-Basics-LateDays_2e_F
"#

/-- Links of the Coq block `(links := 83)`. -/
def b83 : String := r#"
def	0	lower_letter_lowers	coq-Basics-LateDays_2e_lower_letter_lowers
def	0	l	coq-Basics-l_3a_154
ref	0	letter	#coq-Basics-LateDays_2e_letter
ref	0	letter_comparison	#coq-Basics-LateDays_2e_letter_comparison
ref	0	lower_letter	#coq-Basics-LateDays_2e_lower_letter
ref	0	l	#coq-Basics-l_3a_154
ref	0	l	#coq-Basics-l_3a_154
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Lt	#coq-Basics-LateDays_2e_Lt
"#

/-- Links of the Coq block `(links := 84)`. -/
def b84 : String := r#"
def	0	lower_letter_F_is_F	coq-Basics-LateDays_2e_lower_letter_F_is_F
ref	0	lower_letter	#coq-Basics-LateDays_2e_lower_letter
ref	0	F	#coq-Basics-LateDays_2e_F
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	F	#coq-Basics-LateDays_2e_F
"#

/-- Links of the Coq block `(links := 85)`. -/
def b85 : String := r#"
def	0	l	coq-Basics-l_3a_155
ref	0	letter	#coq-Basics-LateDays_2e_letter
ref	0	letter_comparison	#coq-Basics-LateDays_2e_letter_comparison
ref	0	F	#coq-Basics-LateDays_2e_F
ref	0	l	#coq-Basics-l_3a_155
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Lt	#coq-Basics-LateDays_2e_Lt
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	letter_comparison	#coq-Basics-LateDays_2e_letter_comparison
ref	0	lower_letter	#coq-Basics-LateDays_2e_lower_letter
ref	0	l	#coq-Basics-l_3a_155
ref	0	l	#coq-Basics-l_3a_155
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Lt	#coq-Basics-LateDays_2e_Lt
"#

/-- Links of the Coq block `(links := 86)`. -/
def b86 : String := r#"
def	0	lower_grade	coq-Basics-LateDays_2e_lower_grade
def	0	g	coq-Basics-g_3a_156
ref	0	grade	#coq-Basics-LateDays_2e_grade
ref	0	grade	#coq-Basics-LateDays_2e_grade
def	0	lower_grade_A_Plus	coq-Basics-LateDays_2e_lower_grade_A_Plus
ref	0	lower_grade	#coq-Basics-LateDays_2e_lower_grade
ref	0	Grade	#coq-Basics-LateDays_2e_Grade
ref	0	A	#coq-Basics-LateDays_2e_A
ref	0	Plus	#coq-Basics-LateDays_2e_Plus
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Grade	#coq-Basics-LateDays_2e_Grade
ref	0	A	#coq-Basics-LateDays_2e_A
ref	0	Natural	#coq-Basics-LateDays_2e_Natural
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	lower_grade_A_Natural	coq-Basics-LateDays_2e_lower_grade_A_Natural
ref	0	lower_grade	#coq-Basics-LateDays_2e_lower_grade
ref	0	Grade	#coq-Basics-LateDays_2e_Grade
ref	0	A	#coq-Basics-LateDays_2e_A
ref	0	Natural	#coq-Basics-LateDays_2e_Natural
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Grade	#coq-Basics-LateDays_2e_Grade
ref	0	A	#coq-Basics-LateDays_2e_A
ref	0	Minus	#coq-Basics-LateDays_2e_Minus
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	lower_grade_A_Minus	coq-Basics-LateDays_2e_lower_grade_A_Minus
ref	0	lower_grade	#coq-Basics-LateDays_2e_lower_grade
ref	0	Grade	#coq-Basics-LateDays_2e_Grade
ref	0	A	#coq-Basics-LateDays_2e_A
ref	0	Minus	#coq-Basics-LateDays_2e_Minus
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Grade	#coq-Basics-LateDays_2e_Grade
ref	0	B	#coq-Basics-LateDays_2e_B
ref	0	Plus	#coq-Basics-LateDays_2e_Plus
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	lower_grade_B_Plus	coq-Basics-LateDays_2e_lower_grade_B_Plus
ref	0	lower_grade	#coq-Basics-LateDays_2e_lower_grade
ref	0	Grade	#coq-Basics-LateDays_2e_Grade
ref	0	B	#coq-Basics-LateDays_2e_B
ref	0	Plus	#coq-Basics-LateDays_2e_Plus
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Grade	#coq-Basics-LateDays_2e_Grade
ref	0	B	#coq-Basics-LateDays_2e_B
ref	0	Natural	#coq-Basics-LateDays_2e_Natural
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	lower_grade_F_Natural	coq-Basics-LateDays_2e_lower_grade_F_Natural
ref	0	lower_grade	#coq-Basics-LateDays_2e_lower_grade
ref	0	Grade	#coq-Basics-LateDays_2e_Grade
ref	0	F	#coq-Basics-LateDays_2e_F
ref	0	Natural	#coq-Basics-LateDays_2e_Natural
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Grade	#coq-Basics-LateDays_2e_Grade
ref	0	F	#coq-Basics-LateDays_2e_F
ref	0	Minus	#coq-Basics-LateDays_2e_Minus
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	lower_grade_twice	coq-Basics-LateDays_2e_lower_grade_twice
ref	0	lower_grade	#coq-Basics-LateDays_2e_lower_grade
ref	0	lower_grade	#coq-Basics-LateDays_2e_lower_grade
ref	0	Grade	#coq-Basics-LateDays_2e_Grade
ref	0	B	#coq-Basics-LateDays_2e_B
ref	0	Minus	#coq-Basics-LateDays_2e_Minus
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Grade	#coq-Basics-LateDays_2e_Grade
ref	0	C	#coq-Basics-LateDays_2e_C
ref	0	Natural	#coq-Basics-LateDays_2e_Natural
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	lower_grade_thrice	coq-Basics-LateDays_2e_lower_grade_thrice
ref	0	lower_grade	#coq-Basics-LateDays_2e_lower_grade
ref	0	lower_grade	#coq-Basics-LateDays_2e_lower_grade
ref	0	lower_grade	#coq-Basics-LateDays_2e_lower_grade
ref	0	Grade	#coq-Basics-LateDays_2e_Grade
ref	0	B	#coq-Basics-LateDays_2e_B
ref	0	Minus	#coq-Basics-LateDays_2e_Minus
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Grade	#coq-Basics-LateDays_2e_Grade
ref	0	C	#coq-Basics-LateDays_2e_C
ref	0	Minus	#coq-Basics-LateDays_2e_Minus
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 87)`. -/
def b87 : String := r#"
def	0	lower_grade_F_Minus	coq-Basics-LateDays_2e_lower_grade_F_Minus
ref	0	lower_grade	#coq-Basics-LateDays_2e_lower_grade
ref	0	Grade	#coq-Basics-LateDays_2e_Grade
ref	0	F	#coq-Basics-LateDays_2e_F
ref	0	Minus	#coq-Basics-LateDays_2e_Minus
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Grade	#coq-Basics-LateDays_2e_Grade
ref	0	F	#coq-Basics-LateDays_2e_F
ref	0	Minus	#coq-Basics-LateDays_2e_Minus
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 88)`. -/
def b88 : String := r#"
def	0	lower_grade_lowers	coq-Basics-LateDays_2e_lower_grade_lowers
def	0	g	coq-Basics-g_3a_157
ref	0	grade	#coq-Basics-LateDays_2e_grade
ref	0	grade_comparison	#coq-Basics-LateDays_2e_grade_comparison
ref	0	Grade	#coq-Basics-LateDays_2e_Grade
ref	0	F	#coq-Basics-LateDays_2e_F
ref	0	Minus	#coq-Basics-LateDays_2e_Minus
ref	0	g	#coq-Basics-g_3a_157
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Lt	#coq-Basics-LateDays_2e_Lt
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	grade_comparison	#coq-Basics-LateDays_2e_grade_comparison
ref	0	lower_grade	#coq-Basics-LateDays_2e_lower_grade
ref	0	g	#coq-Basics-g_3a_157
ref	0	g	#coq-Basics-g_3a_157
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Lt	#coq-Basics-LateDays_2e_Lt
"#

/-- Links of the Coq block `(links := 89)`. -/
def b89 : String := r#"
def	0	apply_late_policy	coq-Basics-LateDays_2e_apply_late_policy
def	0	late_days	coq-Basics-late_days_3a_158
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	g	coq-Basics-g_3a_159
ref	0	grade	#coq-Basics-LateDays_2e_grade
ref	0	grade	#coq-Basics-LateDays_2e_grade
ref	0	late_days	#coq-Basics-late_days_3a_158
ref	0	<?	#coq-Basics-6b7621b45fff0af5e2b2cbb2bc2d4e1d
ref	0	g	#coq-Basics-g_3a_159
ref	0	late_days	#coq-Basics-late_days_3a_158
ref	0	<?	#coq-Basics-6b7621b45fff0af5e2b2cbb2bc2d4e1d
ref	0	lower_grade	#coq-Basics-LateDays_2e_lower_grade
ref	0	g	#coq-Basics-g_3a_159
ref	0	late_days	#coq-Basics-late_days_3a_158
ref	0	<?	#coq-Basics-6b7621b45fff0af5e2b2cbb2bc2d4e1d
ref	0	lower_grade	#coq-Basics-LateDays_2e_lower_grade
ref	0	lower_grade	#coq-Basics-LateDays_2e_lower_grade
ref	0	g	#coq-Basics-g_3a_159
ref	0	lower_grade	#coq-Basics-LateDays_2e_lower_grade
ref	0	lower_grade	#coq-Basics-LateDays_2e_lower_grade
ref	0	lower_grade	#coq-Basics-LateDays_2e_lower_grade
ref	0	g	#coq-Basics-g_3a_159
"#

/-- Links of the Coq block `(links := 90)`. -/
def b90 : String := r#"
def	0	apply_late_policy_unfold	coq-Basics-LateDays_2e_apply_late_policy_unfold
def	0	late_days	coq-Basics-late_days_3a_160
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	g	coq-Basics-g_3a_161
ref	0	grade	#coq-Basics-LateDays_2e_grade
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	apply_late_policy	#coq-Basics-LateDays_2e_apply_late_policy
ref	0	late_days	#coq-Basics-late_days_3a_160
ref	0	g	#coq-Basics-g_3a_161
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	late_days	#coq-Basics-late_days_3a_160
ref	0	<?	#coq-Basics-6b7621b45fff0af5e2b2cbb2bc2d4e1d
ref	0	g	#coq-Basics-g_3a_161
ref	0	late_days	#coq-Basics-late_days_3a_160
ref	0	<?	#coq-Basics-6b7621b45fff0af5e2b2cbb2bc2d4e1d
ref	0	lower_grade	#coq-Basics-LateDays_2e_lower_grade
ref	0	g	#coq-Basics-g_3a_161
ref	0	late_days	#coq-Basics-late_days_3a_160
ref	0	<?	#coq-Basics-6b7621b45fff0af5e2b2cbb2bc2d4e1d
ref	0	lower_grade	#coq-Basics-LateDays_2e_lower_grade
ref	0	lower_grade	#coq-Basics-LateDays_2e_lower_grade
ref	0	g	#coq-Basics-g_3a_161
ref	0	lower_grade	#coq-Basics-LateDays_2e_lower_grade
ref	0	lower_grade	#coq-Basics-LateDays_2e_lower_grade
ref	0	lower_grade	#coq-Basics-LateDays_2e_lower_grade
ref	0	g	#coq-Basics-g_3a_161
ref	2	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 91)`. -/
def b91 : String := r#"
def	0	no_penalty_for_mostly_on_time	coq-Basics-LateDays_2e_no_penalty_for_mostly_on_time
def	0	late_days	coq-Basics-late_days_3a_162
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	g	coq-Basics-g_3a_163
ref	0	grade	#coq-Basics-LateDays_2e_grade
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	late_days	#coq-Basics-late_days_3a_162
ref	0	<?	#coq-Basics-6b7621b45fff0af5e2b2cbb2bc2d4e1d
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	apply_late_policy	#coq-Basics-LateDays_2e_apply_late_policy
ref	0	late_days	#coq-Basics-late_days_3a_162
ref	0	g	#coq-Basics-g_3a_163
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	g	#coq-Basics-g_3a_163
"#

/-- Links of the Coq block `(links := 92)`. -/
def b92 : String := r#"
def	0	grade_lowered_once	coq-Basics-LateDays_2e_grade_lowered_once
def	0	late_days	coq-Basics-late_days_3a_164
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	g	coq-Basics-g_3a_165
ref	0	grade	#coq-Basics-LateDays_2e_grade
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	late_days	#coq-Basics-late_days_3a_164
ref	0	<?	#coq-Basics-6b7621b45fff0af5e2b2cbb2bc2d4e1d
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Basics-false
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	late_days	#coq-Basics-late_days_3a_164
ref	0	<?	#coq-Basics-6b7621b45fff0af5e2b2cbb2bc2d4e1d
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	apply_late_policy	#coq-Basics-LateDays_2e_apply_late_policy
ref	0	late_days	#coq-Basics-late_days_3a_164
ref	0	g	#coq-Basics-g_3a_165
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	lower_grade	#coq-Basics-LateDays_2e_lower_grade
ref	0	g	#coq-Basics-g_3a_165
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 93)`. -/
def b93 : String := r#"
ref	0	LateDays	#coq-Basics-LateDays
"#

/-- Links of the Coq block `(links := 94)`. -/
def b94 : String := r#"
def	0	bin	coq-Basics-bin
def	0	Z	coq-Basics-Z
def	0	B₀	coq-Basics-B0
def	0	n	coq-Basics-n_3a_168
ref	0	bin	@Basics
def	0	B₁	coq-Basics-B1
def	0	n	coq-Basics-n_3a_169
ref	0	bin	@Basics
"#

/-- Links of the Coq block `(links := 95)`. -/
def b95 : String := r#"
def	0	incr	coq-Basics-incr
def	0	m	coq-Basics-m_3a_170
ref	0	bin	#coq-Basics-bin
ref	0	bin	#coq-Basics-bin
def	0	bin_to_nat	coq-Basics-bin_to_nat
def	0	m	coq-Basics-m_3a_172
ref	0	bin	#coq-Basics-bin
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
"#

/-- Links of the Coq block `(links := 96)`. -/
def b96 : String := r#"
def	0	test_bin_incr1	coq-Basics-test_bin_incr1
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	incr	#coq-Basics-incr
ref	0	B₁	#coq-Basics-B1
ref	0	Z	#coq-Basics-Z
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	B₀	#coq-Basics-B0
ref	0	B₁	#coq-Basics-B1
ref	0	Z	#coq-Basics-Z
def	0	test_bin_incr2	coq-Basics-test_bin_incr2
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	incr	#coq-Basics-incr
ref	0	B₀	#coq-Basics-B0
ref	0	B₁	#coq-Basics-B1
ref	0	Z	#coq-Basics-Z
ref	2	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	B₁	#coq-Basics-B1
ref	0	B₁	#coq-Basics-B1
ref	0	Z	#coq-Basics-Z
def	0	test_bin_incr3	coq-Basics-test_bin_incr3
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	incr	#coq-Basics-incr
ref	0	B₁	#coq-Basics-B1
ref	0	B₁	#coq-Basics-B1
ref	0	Z	#coq-Basics-Z
ref	2	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	B₀	#coq-Basics-B0
ref	0	B₀	#coq-Basics-B0
ref	0	B₁	#coq-Basics-B1
ref	0	Z	#coq-Basics-Z
def	0	test_bin_incr4	coq-Basics-test_bin_incr4
ref	0	bin_to_nat	#coq-Basics-bin_to_nat
ref	0	B₀	#coq-Basics-B0
ref	0	B₁	#coq-Basics-B1
ref	0	Z	#coq-Basics-Z
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	test_bin_incr5	coq-Basics-test_bin_incr5
ref	0	bin_to_nat	#coq-Basics-bin_to_nat
ref	0	incr	#coq-Basics-incr
ref	0	B₁	#coq-Basics-B1
ref	0	Z	#coq-Basics-Z
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	bin_to_nat	#coq-Basics-bin_to_nat
ref	0	B₁	#coq-Basics-B1
ref	0	Z	#coq-Basics-Z
def	0	test_bin_incr6	coq-Basics-test_bin_incr6
ref	0	bin_to_nat	#coq-Basics-bin_to_nat
ref	0	incr	#coq-Basics-incr
ref	0	incr	#coq-Basics-incr
ref	0	B₁	#coq-Basics-B1
ref	0	Z	#coq-Basics-Z
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	bin_to_nat	#coq-Basics-bin_to_nat
ref	0	B₁	#coq-Basics-B1
ref	0	Z	#coq-Basics-Z
def	0	test_bin_incr7	coq-Basics-test_bin_incr7
ref	0	bin_to_nat	#coq-Basics-bin_to_nat
ref	0	B₀	#coq-Basics-B0
ref	0	B₀	#coq-Basics-B0
ref	0	B₀	#coq-Basics-B0
ref	0	B₁	#coq-Basics-B1
ref	0	Z	#coq-Basics-Z
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

end LF.Basics.CoqLinks

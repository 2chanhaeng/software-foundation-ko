/-!
The identifier links of the Coq blocks of `LF.Lists`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace LF.Lists.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	Induction	@Induction
def	0	NatList	coq-Lists-NatList
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	natprod	coq-Lists-NatList_2e_natprod
def	0	pair	coq-Lists-NatList_2e_pair
def	0	n₁	coq-Lists-n1_3a_3
def	0	n₂	coq-Lists-n2_3a_4
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
ref	0	pair	#coq-Lists-NatList_2e_pair
ref	0	natprod	#coq-Lists-NatList_2e_natprod
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	fst	coq-Lists-NatList_2e_fst
def	0	p	coq-Lists-p_3a_5
ref	0	natprod	#coq-Lists-NatList_2e_natprod
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	p	#coq-Lists-p_3a_5
ref	0	pair	#coq-Lists-NatList_2e_pair
def	0	snd	coq-Lists-NatList_2e_snd
def	0	p	coq-Lists-p_3a_7
ref	0	natprod	#coq-Lists-NatList_2e_natprod
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	p	#coq-Lists-p_3a_7
ref	0	pair	#coq-Lists-NatList_2e_pair
ref	0	fst	#coq-Lists-NatList_2e_fst
ref	0	pair	#coq-Lists-NatList_2e_pair
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	"	coq-Lists-3797a507925d1a8b76f7e11d37069da7
ref	0	pair	#coq-Lists-NatList_2e_pair
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
ref	0	fst	#coq-Lists-NatList_2e_fst
ref	0	(	#coq-Lists-3797a507925d1a8b76f7e11d37069da7
ref	0	,	#coq-Lists-3797a507925d1a8b76f7e11d37069da7
ref	0	)	#coq-Lists-3797a507925d1a8b76f7e11d37069da7
def	0	fst'	coq-Lists-NatList_2e_fst_27_
def	0	p	coq-Lists-p_3a_9
ref	0	natprod	#coq-Lists-NatList_2e_natprod
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	p	#coq-Lists-p_3a_9
ref	0	(	#coq-Lists-3797a507925d1a8b76f7e11d37069da7
ref	0	,	#coq-Lists-3797a507925d1a8b76f7e11d37069da7
ref	0	)	#coq-Lists-3797a507925d1a8b76f7e11d37069da7
def	0	snd'	coq-Lists-NatList_2e_snd_27_
def	0	p	coq-Lists-p_3a_11
ref	0	natprod	#coq-Lists-NatList_2e_natprod
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	p	#coq-Lists-p_3a_11
ref	0	(	#coq-Lists-3797a507925d1a8b76f7e11d37069da7
ref	0	,	#coq-Lists-3797a507925d1a8b76f7e11d37069da7
ref	0	)	#coq-Lists-3797a507925d1a8b76f7e11d37069da7
def	0	swap_pair	coq-Lists-NatList_2e_swap_pair
def	0	p	coq-Lists-p_3a_13
ref	0	natprod	#coq-Lists-NatList_2e_natprod
ref	0	natprod	#coq-Lists-NatList_2e_natprod
ref	0	p	#coq-Lists-p_3a_13
ref	0	(	#coq-Lists-3797a507925d1a8b76f7e11d37069da7
ref	0	,	#coq-Lists-3797a507925d1a8b76f7e11d37069da7
ref	0	)	#coq-Lists-3797a507925d1a8b76f7e11d37069da7
ref	0	(	#coq-Lists-3797a507925d1a8b76f7e11d37069da7
ref	0	,	#coq-Lists-3797a507925d1a8b76f7e11d37069da7
ref	0	)	#coq-Lists-3797a507925d1a8b76f7e11d37069da7
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	surjective_pairing'	coq-Lists-NatList_2e_surjective_pairing_27_
def	0	n	coq-Lists-n_3a_15
def	0	m	coq-Lists-m_3a_16
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	#coq-Lists-3797a507925d1a8b76f7e11d37069da7
ref	0	n	#coq-Lists-n_3a_15
ref	0	,	#coq-Lists-3797a507925d1a8b76f7e11d37069da7
ref	0	m	#coq-Lists-m_3a_16
ref	0	)	#coq-Lists-3797a507925d1a8b76f7e11d37069da7
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	#coq-Lists-3797a507925d1a8b76f7e11d37069da7
ref	0	fst	#coq-Lists-NatList_2e_fst
ref	0	(	#coq-Lists-3797a507925d1a8b76f7e11d37069da7
ref	0	n	#coq-Lists-n_3a_15
ref	0	,	#coq-Lists-3797a507925d1a8b76f7e11d37069da7
ref	0	m	#coq-Lists-m_3a_16
ref	0	),	#coq-Lists-3797a507925d1a8b76f7e11d37069da7
ref	0	snd	#coq-Lists-NatList_2e_snd
ref	0	(	#coq-Lists-3797a507925d1a8b76f7e11d37069da7
ref	0	n	#coq-Lists-n_3a_15
ref	0	,	#coq-Lists-3797a507925d1a8b76f7e11d37069da7
ref	0	m	#coq-Lists-m_3a_16
ref	0	))	#coq-Lists-3797a507925d1a8b76f7e11d37069da7
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	surjective_pairing_stuck	coq-Lists-NatList_2e_surjective_pairing_stuck
def	0	p	coq-Lists-p_3a_17
ref	0	natprod	#coq-Lists-NatList_2e_natprod
ref	0	p	#coq-Lists-p_3a_17
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	#coq-Lists-3797a507925d1a8b76f7e11d37069da7
ref	0	fst	#coq-Lists-NatList_2e_fst
ref	0	p	#coq-Lists-p_3a_17
ref	0	,	#coq-Lists-3797a507925d1a8b76f7e11d37069da7
ref	0	snd	#coq-Lists-NatList_2e_snd
ref	0	p	#coq-Lists-p_3a_17
ref	0	)	#coq-Lists-3797a507925d1a8b76f7e11d37069da7
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	surjective_pairing	coq-Lists-NatList_2e_surjective_pairing
def	0	p	coq-Lists-p_3a_18
ref	0	natprod	#coq-Lists-NatList_2e_natprod
ref	0	p	#coq-Lists-p_3a_18
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	#coq-Lists-3797a507925d1a8b76f7e11d37069da7
ref	0	fst	#coq-Lists-NatList_2e_fst
ref	0	p	#coq-Lists-p_3a_18
ref	0	,	#coq-Lists-3797a507925d1a8b76f7e11d37069da7
ref	0	snd	#coq-Lists-NatList_2e_snd
ref	0	p	#coq-Lists-p_3a_18
ref	0	)	#coq-Lists-3797a507925d1a8b76f7e11d37069da7
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	snd_fst_is_swap	coq-Lists-NatList_2e_snd_fst_is_swap
def	0	p	coq-Lists-p_3a_19
ref	0	natprod	#coq-Lists-NatList_2e_natprod
ref	0	(	#coq-Lists-3797a507925d1a8b76f7e11d37069da7
ref	0	snd	#coq-Lists-NatList_2e_snd
ref	0	p	#coq-Lists-p_3a_19
ref	0	,	#coq-Lists-3797a507925d1a8b76f7e11d37069da7
ref	0	fst	#coq-Lists-NatList_2e_fst
ref	0	p	#coq-Lists-p_3a_19
ref	0	)	#coq-Lists-3797a507925d1a8b76f7e11d37069da7
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	swap_pair	#coq-Lists-NatList_2e_swap_pair
ref	0	p	#coq-Lists-p_3a_19
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
def	0	fst_swap_is_snd	coq-Lists-NatList_2e_fst_swap_is_snd
def	0	p	coq-Lists-p_3a_20
ref	0	natprod	#coq-Lists-NatList_2e_natprod
ref	0	fst	#coq-Lists-NatList_2e_fst
ref	0	swap_pair	#coq-Lists-NatList_2e_swap_pair
ref	0	p	#coq-Lists-p_3a_20
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	snd	#coq-Lists-NatList_2e_snd
ref	0	p	#coq-Lists-p_3a_20
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	natlist	coq-Lists-NatList_2e_natlist
def	0	nil	coq-Lists-NatList_2e_nil
def	0	cons	coq-Lists-NatList_2e_cons
def	0	n	coq-Lists-n_3a_23
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	l	coq-Lists-l_3a_24
ref	0	natlist	@Lists
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	mylist	coq-Lists-NatList_2e_mylist
ref	0	cons	#coq-Lists-NatList_2e_cons
ref	0	cons	#coq-Lists-NatList_2e_cons
ref	0	cons	#coq-Lists-NatList_2e_cons
ref	0	nil	#coq-Lists-NatList_2e_nil
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
def	0	"	coq-Lists-NatList_2e__3a__3a__3a_x__27__3a__3a__27__x
ref	0	cons	#coq-Lists-NatList_2e_cons
def	0	"	coq-Lists-f5cee4f22b9033d1d704f9d537452cd0
ref	0	nil	#coq-Lists-NatList_2e_nil
def	0	"	coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	cons	#coq-Lists-NatList_2e_cons
ref	0	cons	#coq-Lists-NatList_2e_cons
ref	0	nil	#coq-Lists-NatList_2e_nil
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
def	0	mylist1	coq-Lists-NatList_2e_mylist1
ref	0	::	#coq-Lists-NatList_2e__3a__3a__3a_x__27__3a__3a__27__x
ref	0	(	#coq-Lists-NatList_2e__3a__3a__3a_x__27__3a__3a__27__x
ref	0	::	#coq-Lists-NatList_2e__3a__3a__3a_x__27__3a__3a__27__x
ref	0	(	#coq-Lists-NatList_2e__3a__3a__3a_x__27__3a__3a__27__x
ref	0	::	#coq-Lists-NatList_2e__3a__3a__3a_x__27__3a__3a__27__x
ref	0	nil	#coq-Lists-NatList_2e_nil
ref	0	))	#coq-Lists-NatList_2e__3a__3a__3a_x__27__3a__3a__27__x
def	0	mylist2	coq-Lists-NatList_2e_mylist2
ref	0	::	#coq-Lists-NatList_2e__3a__3a__3a_x__27__3a__3a__27__x
ref	0	::	#coq-Lists-NatList_2e__3a__3a__3a_x__27__3a__3a__27__x
ref	0	::	#coq-Lists-NatList_2e__3a__3a__3a_x__27__3a__3a__27__x
ref	0	nil	#coq-Lists-NatList_2e_nil
def	0	mylist3	coq-Lists-NatList_2e_mylist3
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
def	0	repeat	coq-Lists-NatList_2e_repeat
def	0	n	coq-Lists-n_3a_25
def	0	count	coq-Lists-count_3a_26
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	natlist	#coq-Lists-NatList_2e_natlist
ref	0	count	#coq-Lists-count_3a_26
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
ref	0	nil	#coq-Lists-NatList_2e_nil
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-Lists-n_3a_25
ref	0	::	#coq-Lists-NatList_2e__3a__3a__3a_x__27__3a__3a__27__x
ref	0	(	#coq-Lists-NatList_2e__3a__3a__3a_x__27__3a__3a__27__x
ref	0	repeat	@Lists
ref	0	n	#coq-Lists-n_3a_25
ref	0	)	#coq-Lists-NatList_2e__3a__3a__3a_x__27__3a__3a__27__x
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
def	0	length	coq-Lists-NatList_2e_length
def	0	l	coq-Lists-l_3a_29
ref	0	natlist	#coq-Lists-NatList_2e_natlist
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	l	#coq-Lists-l_3a_29
ref	0	nil	#coq-Lists-NatList_2e_nil
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
ref	0	::	#coq-Lists-NatList_2e__3a__3a__3a_x__27__3a__3a__27__x
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	length	@Lists
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
def	0	app	coq-Lists-NatList_2e_app
def	0	l₁	coq-Lists-l1_3a_32
def	0	l₂	coq-Lists-l2_3a_33
ref	0	natlist	#coq-Lists-NatList_2e_natlist
ref	0	natlist	#coq-Lists-NatList_2e_natlist
ref	0	l₁	#coq-Lists-l1_3a_32
ref	0	nil	#coq-Lists-NatList_2e_nil
ref	0	l₂	#coq-Lists-l2_3a_33
ref	0	::	#coq-Lists-NatList_2e__3a__3a__3a_x__27__3a__3a__27__x
ref	0	::	#coq-Lists-NatList_2e__3a__3a__3a_x__27__3a__3a__27__x
ref	0	(	#coq-Lists-NatList_2e__3a__3a__3a_x__27__3a__3a__27__x
ref	0	app	@Lists
ref	0	l₂	#coq-Lists-l2_3a_33
ref	0	)	#coq-Lists-NatList_2e__3a__3a__3a_x__27__3a__3a__27__x
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
def	0	"	coq-Lists-9051c98c6b1a5a76d335ab187bb449a6
ref	0	app	#coq-Lists-NatList_2e_app
def	0	test_app1	coq-Lists-NatList_2e_test_app1
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	++	#coq-Lists-9051c98c6b1a5a76d335ab187bb449a6
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
def	0	test_app2	coq-Lists-NatList_2e_test_app2
ref	0	nil	#coq-Lists-NatList_2e_nil
ref	0	++	#coq-Lists-9051c98c6b1a5a76d335ab187bb449a6
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
def	0	test_app3	coq-Lists-NatList_2e_test_app3
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	++	#coq-Lists-9051c98c6b1a5a76d335ab187bb449a6
ref	0	nil	#coq-Lists-NatList_2e_nil
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
def	0	hd	coq-Lists-NatList_2e_hd
def	0	default	coq-Lists-default_3a_36
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	l	coq-Lists-l_3a_37
ref	0	natlist	#coq-Lists-NatList_2e_natlist
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	l	#coq-Lists-l_3a_37
ref	0	nil	#coq-Lists-NatList_2e_nil
ref	0	default	#coq-Lists-default_3a_36
ref	0	::	#coq-Lists-NatList_2e__3a__3a__3a_x__27__3a__3a__27__x
def	0	tl	coq-Lists-NatList_2e_tl
def	0	l	coq-Lists-l_3a_39
ref	0	natlist	#coq-Lists-NatList_2e_natlist
ref	0	natlist	#coq-Lists-NatList_2e_natlist
ref	0	l	#coq-Lists-l_3a_39
ref	0	nil	#coq-Lists-NatList_2e_nil
ref	0	nil	#coq-Lists-NatList_2e_nil
ref	0	::	#coq-Lists-NatList_2e__3a__3a__3a_x__27__3a__3a__27__x
def	0	test_hd₁	coq-Lists-NatList_2e_test_hd1
ref	0	hd	#coq-Lists-NatList_2e_hd
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	test_hd₂	coq-Lists-NatList_2e_test_hd2
ref	0	hd	#coq-Lists-NatList_2e_hd
ref	0	[]	#coq-Lists-f5cee4f22b9033d1d704f9d537452cd0
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	test_tl	coq-Lists-NatList_2e_test_tl
ref	0	tl	#coq-Lists-NatList_2e_tl
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
def	0	nonzeros	coq-Lists-NatList_2e_nonzeros
def	0	l	coq-Lists-l_3a_41
ref	0	natlist	#coq-Lists-NatList_2e_natlist
ref	0	natlist	#coq-Lists-NatList_2e_natlist
def	0	test_nonzeros	coq-Lists-NatList_2e_test_nonzeros
ref	0	nonzeros	#coq-Lists-NatList_2e_nonzeros
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
def	0	oddmembers	coq-Lists-NatList_2e_oddmembers
def	0	l	coq-Lists-l_3a_43
ref	0	natlist	#coq-Lists-NatList_2e_natlist
ref	0	natlist	#coq-Lists-NatList_2e_natlist
def	0	test_oddmembers	coq-Lists-NatList_2e_test_oddmembers
ref	0	oddmembers	#coq-Lists-NatList_2e_oddmembers
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
"#

/-- Links of the Coq block `(links := 22)`. -/
def b22 : String := r#"
def	0	countoddmembers	coq-Lists-NatList_2e_countoddmembers
def	0	l	coq-Lists-l_3a_45
ref	0	natlist	#coq-Lists-NatList_2e_natlist
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	test_countoddmembers1	coq-Lists-NatList_2e_test_countoddmembers1
ref	0	countoddmembers	#coq-Lists-NatList_2e_countoddmembers
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	test_countoddmembers2	coq-Lists-NatList_2e_test_countoddmembers2
ref	0	countoddmembers	#coq-Lists-NatList_2e_countoddmembers
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	test_countoddmembers3	coq-Lists-NatList_2e_test_countoddmembers3
ref	0	countoddmembers	#coq-Lists-NatList_2e_countoddmembers
ref	0	nil	#coq-Lists-NatList_2e_nil
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 23)`. -/
def b23 : String := r#"
def	0	alternate	coq-Lists-NatList_2e_alternate
def	0	l₁	coq-Lists-l1_3a_46
def	0	l₂	coq-Lists-l2_3a_47
ref	0	natlist	#coq-Lists-NatList_2e_natlist
ref	0	natlist	#coq-Lists-NatList_2e_natlist
def	0	test_alternate1	coq-Lists-NatList_2e_test_alternate1
ref	0	alternate	#coq-Lists-NatList_2e_alternate
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
def	0	test_alternate2	coq-Lists-NatList_2e_test_alternate2
ref	0	alternate	#coq-Lists-NatList_2e_alternate
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
def	0	test_alternate3	coq-Lists-NatList_2e_test_alternate3
ref	0	alternate	#coq-Lists-NatList_2e_alternate
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
def	0	test_alternate4	coq-Lists-NatList_2e_test_alternate4
ref	0	alternate	#coq-Lists-NatList_2e_alternate
ref	0	[]	#coq-Lists-f5cee4f22b9033d1d704f9d537452cd0
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
"#

/-- Links of the Coq block `(links := 24)`. -/
def b24 : String := r#"
def	0	bag	coq-Lists-NatList_2e_bag
ref	0	natlist	#coq-Lists-NatList_2e_natlist
"#

/-- Links of the Coq block `(links := 25)`. -/
def b25 : String := r#"
def	0	count	coq-Lists-NatList_2e_count
def	0	v	coq-Lists-v_3a_49
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	s	coq-Lists-s_3a_50
ref	0	bag	#coq-Lists-NatList_2e_bag
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
"#

/-- Links of the Coq block `(links := 26)`. -/
def b26 : String := r#"
def	0	test_count1	coq-Lists-NatList_2e_test_count1
ref	0	count	#coq-Lists-NatList_2e_count
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	test_count2	coq-Lists-NatList_2e_test_count2
ref	0	count	#coq-Lists-NatList_2e_count
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 27)`. -/
def b27 : String := r#"
def	0	sum	coq-Lists-NatList_2e_sum
ref	0	bag	#coq-Lists-NatList_2e_bag
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	bag	#coq-Lists-NatList_2e_bag
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	bag	#coq-Lists-NatList_2e_bag
def	0	test_sum1	coq-Lists-NatList_2e_test_sum1
ref	0	count	#coq-Lists-NatList_2e_count
ref	0	sum	#coq-Lists-NatList_2e_sum
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	add	coq-Lists-NatList_2e_add
def	0	v	coq-Lists-v_3a_52
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	s	coq-Lists-s_3a_53
ref	0	bag	#coq-Lists-NatList_2e_bag
ref	0	bag	#coq-Lists-NatList_2e_bag
def	0	test_add1	coq-Lists-NatList_2e_test_add1
ref	0	count	#coq-Lists-NatList_2e_count
ref	0	add	#coq-Lists-NatList_2e_add
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	test_add2	coq-Lists-NatList_2e_test_add2
ref	0	count	#coq-Lists-NatList_2e_count
ref	0	add	#coq-Lists-NatList_2e_add
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	member	coq-Lists-NatList_2e_member
def	0	v	coq-Lists-v_3a_54
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	s	coq-Lists-s_3a_55
ref	0	bag	#coq-Lists-NatList_2e_bag
ref	0	bool	#coq-Basics-bool
def	0	test_member1	coq-Lists-NatList_2e_test_member1
ref	0	member	#coq-Lists-NatList_2e_member
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
def	0	test_member2	coq-Lists-NatList_2e_test_member2
ref	0	member	#coq-Lists-NatList_2e_member
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Basics-false
"#

/-- Links of the Coq block `(links := 28)`. -/
def b28 : String := r#"
def	0	remove_one	coq-Lists-NatList_2e_remove_one
def	0	v	coq-Lists-v_3a_57
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	s	coq-Lists-s_3a_58
ref	0	bag	#coq-Lists-NatList_2e_bag
ref	0	bag	#coq-Lists-NatList_2e_bag
def	0	test_remove_one1	coq-Lists-NatList_2e_test_remove_one1
ref	0	count	#coq-Lists-NatList_2e_count
ref	0	remove_one	#coq-Lists-NatList_2e_remove_one
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	test_remove_one2	coq-Lists-NatList_2e_test_remove_one2
ref	0	count	#coq-Lists-NatList_2e_count
ref	0	remove_one	#coq-Lists-NatList_2e_remove_one
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	test_remove_one3	coq-Lists-NatList_2e_test_remove_one3
ref	0	count	#coq-Lists-NatList_2e_count
ref	0	remove_one	#coq-Lists-NatList_2e_remove_one
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	test_remove_one4	coq-Lists-NatList_2e_test_remove_one4
ref	0	count	#coq-Lists-NatList_2e_count
ref	0	remove_one	#coq-Lists-NatList_2e_remove_one
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	remove_all	coq-Lists-NatList_2e_remove_all
def	0	v	coq-Lists-v_3a_60
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	s	coq-Lists-s_3a_61
ref	0	bag	#coq-Lists-NatList_2e_bag
ref	0	bag	#coq-Lists-NatList_2e_bag
def	0	test_remove_all1	coq-Lists-NatList_2e_test_remove_all1
ref	0	count	#coq-Lists-NatList_2e_count
ref	0	remove_all	#coq-Lists-NatList_2e_remove_all
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	test_remove_all2	coq-Lists-NatList_2e_test_remove_all2
ref	0	count	#coq-Lists-NatList_2e_count
ref	0	remove_all	#coq-Lists-NatList_2e_remove_all
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	test_remove_all3	coq-Lists-NatList_2e_test_remove_all3
ref	0	count	#coq-Lists-NatList_2e_count
ref	0	remove_all	#coq-Lists-NatList_2e_remove_all
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	test_remove_all4	coq-Lists-NatList_2e_test_remove_all4
ref	0	count	#coq-Lists-NatList_2e_count
ref	0	remove_all	#coq-Lists-NatList_2e_remove_all
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	included	coq-Lists-NatList_2e_included
def	0	s₁	coq-Lists-s1_3a_63
ref	0	bag	#coq-Lists-NatList_2e_bag
def	0	s₂	coq-Lists-s2_3a_64
ref	0	bag	#coq-Lists-NatList_2e_bag
ref	0	bool	#coq-Basics-bool
def	0	test_included1	coq-Lists-NatList_2e_test_included1
ref	0	included	#coq-Lists-NatList_2e_included
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
def	0	test_included2	coq-Lists-NatList_2e_test_included2
ref	0	included	#coq-Lists-NatList_2e_included
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Basics-false
"#

/-- Links of the Coq block `(links := 29)`. -/
def b29 : String := r#"
def	0	manual_grade_for_add_inc_count	coq-Lists-NatList_2e_manual_grade_for_add_inc_count
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
"#

/-- Links of the Coq block `(links := 30)`. -/
def b30 : String := r#"
def	0	nil_app	coq-Lists-NatList_2e_nil_app
def	0	l	coq-Lists-l_3a_66
ref	0	natlist	#coq-Lists-NatList_2e_natlist
ref	0	[]	#coq-Lists-f5cee4f22b9033d1d704f9d537452cd0
ref	0	++	#coq-Lists-9051c98c6b1a5a76d335ab187bb449a6
ref	0	l	#coq-Lists-l_3a_66
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	l	#coq-Lists-l_3a_66
"#

/-- Links of the Coq block `(links := 31)`. -/
def b31 : String := r#"
def	0	tl_length_pred	coq-Lists-NatList_2e_tl_length_pred
def	0	l	coq-Lists-l_3a_67
ref	0	natlist	#coq-Lists-NatList_2e_natlist
ref	0	pred	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#pred
ref	0	length	#coq-Lists-NatList_2e_length
ref	0	l	#coq-Lists-l_3a_67
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	length	#coq-Lists-NatList_2e_length
ref	0	tl	#coq-Lists-NatList_2e_tl
ref	0	l	#coq-Lists-l_3a_67
"#

/-- Links of the Coq block `(links := 32)`. -/
def b32 : String := r#"
def	0	app_assoc	coq-Lists-NatList_2e_app_assoc
def	0	l₁	coq-Lists-l1_3a_68
def	0	l₂	coq-Lists-l2_3a_69
def	0	l₃	coq-Lists-l3_3a_70
ref	0	natlist	#coq-Lists-NatList_2e_natlist
ref	0	(	#coq-Lists-9051c98c6b1a5a76d335ab187bb449a6
ref	0	l₁	#coq-Lists-l1_3a_68
ref	0	++	#coq-Lists-9051c98c6b1a5a76d335ab187bb449a6
ref	0	l₂	#coq-Lists-l2_3a_69
ref	0	)	#coq-Lists-9051c98c6b1a5a76d335ab187bb449a6
ref	0	++	#coq-Lists-9051c98c6b1a5a76d335ab187bb449a6
ref	0	l₃	#coq-Lists-l3_3a_70
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	l₁	#coq-Lists-l1_3a_68
ref	0	++	#coq-Lists-9051c98c6b1a5a76d335ab187bb449a6
ref	0	(	#coq-Lists-9051c98c6b1a5a76d335ab187bb449a6
ref	0	l₂	#coq-Lists-l2_3a_69
ref	0	++	#coq-Lists-9051c98c6b1a5a76d335ab187bb449a6
ref	0	l₃	#coq-Lists-l3_3a_70
ref	0	)	#coq-Lists-9051c98c6b1a5a76d335ab187bb449a6
"#

/-- Links of the Coq block `(links := 33)`. -/
def b33 : String := r#"
def	0	repeat_double_firsttry	coq-Lists-NatList_2e_repeat_double_firsttry
def	0	c	coq-Lists-c_3a_71
def	0	n	coq-Lists-n_3a_72
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	repeat	#coq-Lists-NatList_2e_repeat
ref	0	n	#coq-Lists-n_3a_72
ref	0	c	#coq-Lists-c_3a_71
ref	0	++	#coq-Lists-9051c98c6b1a5a76d335ab187bb449a6
ref	0	repeat	#coq-Lists-NatList_2e_repeat
ref	0	n	#coq-Lists-n_3a_72
ref	0	c	#coq-Lists-c_3a_71
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	repeat	#coq-Lists-NatList_2e_repeat
ref	0	n	#coq-Lists-n_3a_72
ref	0	c	#coq-Lists-c_3a_71
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	c	#coq-Lists-c_3a_71
"#

/-- Links of the Coq block `(links := 34)`. -/
def b34 : String := r#"
def	0	repeat_plus	coq-Lists-NatList_2e_repeat_plus
def	0	c₁	coq-Lists-c1_3a_73
def	0	c₂	coq-Lists-c2_3a_74
def	0	n	coq-Lists-n_3a_75
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	repeat	#coq-Lists-NatList_2e_repeat
ref	0	n	#coq-Lists-n_3a_75
ref	0	c₁	#coq-Lists-c1_3a_73
ref	0	++	#coq-Lists-9051c98c6b1a5a76d335ab187bb449a6
ref	0	repeat	#coq-Lists-NatList_2e_repeat
ref	0	n	#coq-Lists-n_3a_75
ref	0	c₂	#coq-Lists-c2_3a_74
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	repeat	#coq-Lists-NatList_2e_repeat
ref	0	n	#coq-Lists-n_3a_75
ref	0	c₁	#coq-Lists-c1_3a_73
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	c₂	#coq-Lists-c2_3a_74
"#

/-- Links of the Coq block `(links := 35)`. -/
def b35 : String := r#"
def	0	rev	coq-Lists-NatList_2e_rev
def	0	l	coq-Lists-l_3a_76
ref	0	natlist	#coq-Lists-NatList_2e_natlist
ref	0	natlist	#coq-Lists-NatList_2e_natlist
ref	0	l	#coq-Lists-l_3a_76
ref	0	nil	#coq-Lists-NatList_2e_nil
ref	0	nil	#coq-Lists-NatList_2e_nil
ref	0	::	#coq-Lists-NatList_2e__3a__3a__3a_x__27__3a__3a__27__x
ref	0	rev	@Lists
ref	0	++	#coq-Lists-9051c98c6b1a5a76d335ab187bb449a6
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
def	0	test_rev1	coq-Lists-NatList_2e_test_rev1
ref	0	rev	#coq-Lists-NatList_2e_rev
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
def	0	test_rev2	coq-Lists-NatList_2e_test_rev2
ref	0	rev	#coq-Lists-NatList_2e_rev
ref	0	nil	#coq-Lists-NatList_2e_nil
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	nil	#coq-Lists-NatList_2e_nil
"#

/-- Links of the Coq block `(links := 36)`. -/
def b36 : String := r#"
def	0	rev_length_firsttry	coq-Lists-NatList_2e_rev_length_firsttry
def	0	l	coq-Lists-l_3a_79
ref	0	natlist	#coq-Lists-NatList_2e_natlist
ref	0	length	#coq-Lists-NatList_2e_length
ref	0	rev	#coq-Lists-NatList_2e_rev
ref	0	l	#coq-Lists-l_3a_79
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	length	#coq-Lists-NatList_2e_length
ref	0	l	#coq-Lists-l_3a_79
"#

/-- Links of the Coq block `(links := 37)`. -/
def b37 : String := r#"
def	0	app_rev_length_S_firsttry	coq-Lists-NatList_2e_app_rev_length_S_firsttry
def	0	l	coq-Lists-l_3a_80
def	0	n	coq-Lists-n_3a_81
ref	0	length	#coq-Lists-NatList_2e_length
ref	0	rev	#coq-Lists-NatList_2e_rev
ref	0	l	#coq-Lists-l_3a_80
ref	0	++	#coq-Lists-9051c98c6b1a5a76d335ab187bb449a6
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	n	#coq-Lists-n_3a_81
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	length	#coq-Lists-NatList_2e_length
ref	0	rev	#coq-Lists-NatList_2e_rev
ref	0	l	#coq-Lists-l_3a_80
"#

/-- Links of the Coq block `(links := 38)`. -/
def b38 : String := r#"
def	0	app_length_S	coq-Lists-NatList_2e_app_length_S
def	0	l	coq-Lists-l_3a_82
def	0	n	coq-Lists-n_3a_83
ref	0	length	#coq-Lists-NatList_2e_length
ref	0	l	#coq-Lists-l_3a_82
ref	0	++	#coq-Lists-9051c98c6b1a5a76d335ab187bb449a6
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	n	#coq-Lists-n_3a_83
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	length	#coq-Lists-NatList_2e_length
ref	0	l	#coq-Lists-l_3a_82
"#

/-- Links of the Coq block `(links := 39)`. -/
def b39 : String := r#"
def	0	rev_length	coq-Lists-NatList_2e_rev_length
def	0	l	coq-Lists-l_3a_84
ref	0	natlist	#coq-Lists-NatList_2e_natlist
ref	0	length	#coq-Lists-NatList_2e_length
ref	0	rev	#coq-Lists-NatList_2e_rev
ref	0	l	#coq-Lists-l_3a_84
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	length	#coq-Lists-NatList_2e_length
ref	0	l	#coq-Lists-l_3a_84
ref	0	app_length_S	#coq-Lists-NatList_2e_app_length_S
"#

/-- Links of the Coq block `(links := 40)`. -/
def b40 : String := r#"
def	0	app_length	coq-Lists-NatList_2e_app_length
def	0	l₁	coq-Lists-l1_3a_85
def	0	l₂	coq-Lists-l2_3a_86
ref	0	natlist	#coq-Lists-NatList_2e_natlist
ref	0	length	#coq-Lists-NatList_2e_length
ref	0	l₁	#coq-Lists-l1_3a_85
ref	0	++	#coq-Lists-9051c98c6b1a5a76d335ab187bb449a6
ref	0	l₂	#coq-Lists-l2_3a_86
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	length	#coq-Lists-NatList_2e_length
ref	0	l₁	#coq-Lists-l1_3a_85
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	length	#coq-Lists-NatList_2e_length
ref	0	l₂	#coq-Lists-l2_3a_86
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
"#

/-- Links of the Coq block `(links := 41)`. -/
def b41 : String := r#"
ref	0	rev	#coq-Lists-NatList_2e_rev
"#

/-- Links of the Coq block `(links := 42)`. -/
def b42 : String := r#"
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
"#

/-- Links of the Coq block `(links := 43)`. -/
def b43 : String := r#"
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
"#

/-- Links of the Coq block `(links := 44)`. -/
def b44 : String := r#"
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
"#

/-- Links of the Coq block `(links := 45)`. -/
def b45 : String := r#"
def	0	app_nil_r	coq-Lists-NatList_2e_app_nil_r
def	0	l	coq-Lists-l_3a_87
ref	0	natlist	#coq-Lists-NatList_2e_natlist
ref	0	l	#coq-Lists-l_3a_87
ref	0	++	#coq-Lists-9051c98c6b1a5a76d335ab187bb449a6
ref	0	[]	#coq-Lists-f5cee4f22b9033d1d704f9d537452cd0
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	l	#coq-Lists-l_3a_87
def	0	rev_app_distr	coq-Lists-NatList_2e_rev_app_distr
def	0	l₁	coq-Lists-l1_3a_88
def	0	l₂	coq-Lists-l2_3a_89
ref	0	natlist	#coq-Lists-NatList_2e_natlist
ref	0	rev	#coq-Lists-NatList_2e_rev
ref	0	l₁	#coq-Lists-l1_3a_88
ref	0	++	#coq-Lists-9051c98c6b1a5a76d335ab187bb449a6
ref	0	l₂	#coq-Lists-l2_3a_89
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	rev	#coq-Lists-NatList_2e_rev
ref	0	l₂	#coq-Lists-l2_3a_89
ref	0	++	#coq-Lists-9051c98c6b1a5a76d335ab187bb449a6
ref	0	rev	#coq-Lists-NatList_2e_rev
ref	0	l₁	#coq-Lists-l1_3a_88
"#

/-- Links of the Coq block `(links := 46)`. -/
def b46 : String := r#"
def	0	rev_involutive	coq-Lists-NatList_2e_rev_involutive
def	0	l	coq-Lists-l_3a_90
ref	0	natlist	#coq-Lists-NatList_2e_natlist
ref	0	rev	#coq-Lists-NatList_2e_rev
ref	0	rev	#coq-Lists-NatList_2e_rev
ref	0	l	#coq-Lists-l_3a_90
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	l	#coq-Lists-l_3a_90
"#

/-- Links of the Coq block `(links := 47)`. -/
def b47 : String := r#"
def	0	app_assoc4	coq-Lists-NatList_2e_app_assoc4
def	0	l₁	coq-Lists-l1_3a_91
def	0	l₂	coq-Lists-l2_3a_92
def	0	l₃	coq-Lists-l3_3a_93
def	0	l₄	coq-Lists-l4_3a_94
ref	0	natlist	#coq-Lists-NatList_2e_natlist
ref	0	l₁	#coq-Lists-l1_3a_91
ref	0	++	#coq-Lists-9051c98c6b1a5a76d335ab187bb449a6
ref	0	(	#coq-Lists-9051c98c6b1a5a76d335ab187bb449a6
ref	0	l₂	#coq-Lists-l2_3a_92
ref	0	++	#coq-Lists-9051c98c6b1a5a76d335ab187bb449a6
ref	0	(	#coq-Lists-9051c98c6b1a5a76d335ab187bb449a6
ref	0	l₃	#coq-Lists-l3_3a_93
ref	0	++	#coq-Lists-9051c98c6b1a5a76d335ab187bb449a6
ref	0	l₄	#coq-Lists-l4_3a_94
ref	0	))	#coq-Lists-9051c98c6b1a5a76d335ab187bb449a6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	((	#coq-Lists-9051c98c6b1a5a76d335ab187bb449a6
ref	0	l₁	#coq-Lists-l1_3a_91
ref	0	++	#coq-Lists-9051c98c6b1a5a76d335ab187bb449a6
ref	0	l₂	#coq-Lists-l2_3a_92
ref	0	)	#coq-Lists-9051c98c6b1a5a76d335ab187bb449a6
ref	0	++	#coq-Lists-9051c98c6b1a5a76d335ab187bb449a6
ref	0	l₃	#coq-Lists-l3_3a_93
ref	0	)	#coq-Lists-9051c98c6b1a5a76d335ab187bb449a6
ref	0	++	#coq-Lists-9051c98c6b1a5a76d335ab187bb449a6
ref	0	l₄	#coq-Lists-l4_3a_94
"#

/-- Links of the Coq block `(links := 48)`. -/
def b48 : String := r#"
def	0	nonzeros_app	coq-Lists-NatList_2e_nonzeros_app
def	0	l₁	coq-Lists-l1_3a_95
def	0	l₂	coq-Lists-l2_3a_96
ref	0	natlist	#coq-Lists-NatList_2e_natlist
ref	0	nonzeros	#coq-Lists-NatList_2e_nonzeros
ref	0	l₁	#coq-Lists-l1_3a_95
ref	0	++	#coq-Lists-9051c98c6b1a5a76d335ab187bb449a6
ref	0	l₂	#coq-Lists-l2_3a_96
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	#coq-Lists-9051c98c6b1a5a76d335ab187bb449a6
ref	0	nonzeros	#coq-Lists-NatList_2e_nonzeros
ref	0	l₁	#coq-Lists-l1_3a_95
ref	0	)	#coq-Lists-9051c98c6b1a5a76d335ab187bb449a6
ref	0	++	#coq-Lists-9051c98c6b1a5a76d335ab187bb449a6
ref	0	(	#coq-Lists-9051c98c6b1a5a76d335ab187bb449a6
ref	0	nonzeros	#coq-Lists-NatList_2e_nonzeros
ref	0	l₂	#coq-Lists-l2_3a_96
ref	0	)	#coq-Lists-9051c98c6b1a5a76d335ab187bb449a6
"#

/-- Links of the Coq block `(links := 49)`. -/
def b49 : String := r#"
def	0	eqblist	coq-Lists-NatList_2e_eqblist
def	0	l₁	coq-Lists-l1_3a_97
def	0	l₂	coq-Lists-l2_3a_98
ref	0	natlist	#coq-Lists-NatList_2e_natlist
ref	0	bool	#coq-Basics-bool
def	0	test_eqblist1	coq-Lists-NatList_2e_test_eqblist1
ref	0	eqblist	#coq-Lists-NatList_2e_eqblist
ref	0	nil	#coq-Lists-NatList_2e_nil
ref	0	nil	#coq-Lists-NatList_2e_nil
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
def	0	test_eqblist2	coq-Lists-NatList_2e_test_eqblist2
ref	0	eqblist	#coq-Lists-NatList_2e_eqblist
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
def	0	test_eqblist3	coq-Lists-NatList_2e_test_eqblist3
ref	0	eqblist	#coq-Lists-NatList_2e_eqblist
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Basics-false
def	0	eqblist_refl	coq-Lists-NatList_2e_eqblist_refl
def	0	l	coq-Lists-l_3a_100
ref	0	natlist	#coq-Lists-NatList_2e_natlist
ref	0	true	#coq-Basics-true
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	eqblist	#coq-Lists-NatList_2e_eqblist
ref	0	l	#coq-Lists-l_3a_100
ref	0	l	#coq-Lists-l_3a_100
"#

/-- Links of the Coq block `(links := 50)`. -/
def b50 : String := r#"
def	0	count_member_nonzero	coq-Lists-NatList_2e_count_member_nonzero
def	0	s	coq-Lists-s_3a_101
ref	0	bag	#coq-Lists-NatList_2e_bag
ref	0	<=?	#coq-Basics-0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	(	#coq-Basics-0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	count	#coq-Lists-NatList_2e_count
ref	0	::	#coq-Lists-NatList_2e__3a__3a__3a_x__27__3a__3a__27__x
ref	0	s	#coq-Lists-s_3a_101
ref	1	)	#coq-Basics-0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
"#

/-- Links of the Coq block `(links := 51)`. -/
def b51 : String := r#"
def	0	leb_n_Sn	coq-Lists-NatList_2e_leb_n_Sn
def	0	n	coq-Lists-n_3a_102
ref	0	n	#coq-Lists-n_3a_102
ref	0	<=?	#coq-Basics-0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	(	#coq-Basics-0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-Lists-n_3a_102
ref	0	)	#coq-Basics-0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
"#

/-- Links of the Coq block `(links := 52)`. -/
def b52 : String := r#"
def	0	remove_does_not_increase_count	coq-Lists-NatList_2e_remove_does_not_increase_count
def	0	s	coq-Lists-s_3a_103
ref	0	bag	#coq-Lists-NatList_2e_bag
ref	0	(	#coq-Basics-0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	count	#coq-Lists-NatList_2e_count
ref	0	remove_one	#coq-Lists-NatList_2e_remove_one
ref	0	s	#coq-Lists-s_3a_103
ref	1	)	#coq-Basics-0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	<=?	#coq-Basics-0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	(	#coq-Basics-0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	count	#coq-Lists-NatList_2e_count
ref	0	s	#coq-Lists-s_3a_103
ref	0	)	#coq-Basics-0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
"#

/-- Links of the Coq block `(links := 53)`. -/
def b53 : String := r#"
def	0	involution_injective	coq-Lists-NatList_2e_involution_injective
def	0	f	coq-Lists-f_3a_104
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	n	coq-Lists-n_3a_105
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-Lists-n_3a_105
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	f	#coq-Lists-f_3a_104
ref	0	f	#coq-Lists-f_3a_104
ref	0	n	#coq-Lists-n_3a_105
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	n₁	coq-Lists-n1_3a_106
def	0	n₂	coq-Lists-n2_3a_107
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	f	#coq-Lists-f_3a_104
ref	0	n₁	#coq-Lists-n1_3a_106
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	f	#coq-Lists-f_3a_104
ref	0	n₂	#coq-Lists-n2_3a_107
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n₁	#coq-Lists-n1_3a_106
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n₂	#coq-Lists-n2_3a_107
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
"#

/-- Links of the Coq block `(links := 54)`. -/
def b54 : String := r#"
def	0	rev_injective	coq-Lists-NatList_2e_rev_injective
def	0	l₁	coq-Lists-l1_3a_108
def	0	l₂	coq-Lists-l2_3a_109
ref	0	natlist	#coq-Lists-NatList_2e_natlist
ref	0	rev	#coq-Lists-NatList_2e_rev
ref	0	l₁	#coq-Lists-l1_3a_108
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	rev	#coq-Lists-NatList_2e_rev
ref	0	l₂	#coq-Lists-l2_3a_109
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	l₁	#coq-Lists-l1_3a_108
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	l₂	#coq-Lists-l2_3a_109
"#

/-- Links of the Coq block `(links := 55)`. -/
def b55 : String := r#"
def	0	nth_bad	coq-Lists-NatList_2e_nth_bad
def	0	l	coq-Lists-l_3a_110
ref	0	natlist	#coq-Lists-NatList_2e_natlist
def	0	n	coq-Lists-n_3a_111
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	l	#coq-Lists-l_3a_110
ref	0	nil	#coq-Lists-NatList_2e_nil
ref	0	::	#coq-Lists-NatList_2e__3a__3a__3a_x__27__3a__3a__27__x
ref	0	n	#coq-Lists-n_3a_111
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	nth_bad	@Lists
"#

/-- Links of the Coq block `(links := 56)`. -/
def b56 : String := r#"
def	0	natoption	coq-Lists-NatList_2e_natoption
def	0	Some	coq-Lists-NatList_2e_Some
def	0	n	coq-Lists-n_3a_117
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	None	coq-Lists-NatList_2e_None
"#

/-- Links of the Coq block `(links := 57)`. -/
def b57 : String := r#"
def	0	nth_error	coq-Lists-NatList_2e_nth_error
def	0	l	coq-Lists-l_3a_118
ref	0	natlist	#coq-Lists-NatList_2e_natlist
def	0	n	coq-Lists-n_3a_119
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	natoption	#coq-Lists-NatList_2e_natoption
ref	0	l	#coq-Lists-l_3a_118
ref	0	nil	#coq-Lists-NatList_2e_nil
ref	0	None	#coq-Lists-NatList_2e_None
ref	0	::	#coq-Lists-NatList_2e__3a__3a__3a_x__27__3a__3a__27__x
ref	0	n	#coq-Lists-n_3a_119
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
ref	0	Some	#coq-Lists-NatList_2e_Some
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	nth_error	@Lists
def	0	test_nth_error1	coq-Lists-NatList_2e_test_nth_error1
ref	0	nth_error	#coq-Lists-NatList_2e_nth_error
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Some	#coq-Lists-NatList_2e_Some
def	0	test_nth_error2	coq-Lists-NatList_2e_test_nth_error2
ref	0	nth_error	#coq-Lists-NatList_2e_nth_error
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Some	#coq-Lists-NatList_2e_Some
def	0	test_nth_error3	coq-Lists-NatList_2e_test_nth_error3
ref	0	nth_error	#coq-Lists-NatList_2e_nth_error
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	None	#coq-Lists-NatList_2e_None
"#

/-- Links of the Coq block `(links := 58)`. -/
def b58 : String := r#"
def	0	option_elim	coq-Lists-NatList_2e_option_elim
def	0	d	coq-Lists-d_3a_123
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	o	coq-Lists-o_3a_124
ref	0	natoption	#coq-Lists-NatList_2e_natoption
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	o	#coq-Lists-o_3a_124
ref	0	Some	#coq-Lists-NatList_2e_Some
ref	0	None	#coq-Lists-NatList_2e_None
ref	0	d	#coq-Lists-d_3a_123
"#

/-- Links of the Coq block `(links := 59)`. -/
def b59 : String := r#"
def	0	hd_error	coq-Lists-NatList_2e_hd_error
def	0	l	coq-Lists-l_3a_126
ref	0	natlist	#coq-Lists-NatList_2e_natlist
ref	0	natoption	#coq-Lists-NatList_2e_natoption
def	0	test_hd_error1	coq-Lists-NatList_2e_test_hd_error1
ref	0	hd_error	#coq-Lists-NatList_2e_hd_error
ref	0	[]	#coq-Lists-f5cee4f22b9033d1d704f9d537452cd0
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	None	#coq-Lists-NatList_2e_None
def	0	test_hd_error2	coq-Lists-NatList_2e_test_hd_error2
ref	0	hd_error	#coq-Lists-NatList_2e_hd_error
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Some	#coq-Lists-NatList_2e_Some
def	0	test_hd_error3	coq-Lists-NatList_2e_test_hd_error3
ref	0	hd_error	#coq-Lists-NatList_2e_hd_error
ref	0	[	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	;	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	]	#coq-Lists-62815778618d6f51cd0f9ac90bf0e8be
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Some	#coq-Lists-NatList_2e_Some
"#

/-- Links of the Coq block `(links := 60)`. -/
def b60 : String := r#"
def	0	option_elim_hd	coq-Lists-NatList_2e_option_elim_hd
def	0	l	coq-Lists-l_3a_127
ref	0	natlist	#coq-Lists-NatList_2e_natlist
def	0	default	coq-Lists-default_3a_128
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	hd	#coq-Lists-NatList_2e_hd
ref	0	default	#coq-Lists-default_3a_128
ref	0	l	#coq-Lists-l_3a_127
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	option_elim	#coq-Lists-NatList_2e_option_elim
ref	0	default	#coq-Lists-default_3a_128
ref	0	hd_error	#coq-Lists-NatList_2e_hd_error
ref	0	l	#coq-Lists-l_3a_127
"#

/-- Links of the Coq block `(links := 61)`. -/
def b61 : String := r#"
ref	0	NatList	#coq-Lists-NatList
"#

/-- Links of the Coq block `(links := 62)`. -/
def b62 : String := r#"
def	0	id	coq-Lists-id
def	0	Id	coq-Lists-Id
def	0	n	coq-Lists-n_3a_131
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
"#

/-- Links of the Coq block `(links := 63)`. -/
def b63 : String := r#"
def	0	eqb_id	coq-Lists-eqb_id
def	0	x₁	coq-Lists-x1_3a_132
def	0	x₂	coq-Lists-x2_3a_133
ref	0	id	#coq-Lists-id
ref	0	x₁	#coq-Lists-x1_3a_132
ref	0	x₂	#coq-Lists-x2_3a_133
ref	0	Id	#coq-Lists-Id
ref	0	Id	#coq-Lists-Id
ref	0	=?	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
"#

/-- Links of the Coq block `(links := 64)`. -/
def b64 : String := r#"
def	0	eqb_id_refl	coq-Lists-eqb_id_refl
def	0	x	coq-Lists-x_3a_136
ref	0	eqb_id	#coq-Lists-eqb_id
ref	0	x	#coq-Lists-x_3a_136
ref	0	x	#coq-Lists-x_3a_136
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
"#

/-- Links of the Coq block `(links := 65)`. -/
def b65 : String := r#"
def	0	PartialMap	coq-Lists-PartialMap
ref	0	NatList	#coq-Lists-NatList
def	0	partial_map	coq-Lists-PartialMap_2e_partial_map
def	0	empty	coq-Lists-PartialMap_2e_empty
def	0	record	coq-Lists-PartialMap_2e_record
def	0	i	coq-Lists-i_3a_139
ref	0	id	#coq-Lists-id
def	0	v	coq-Lists-v_3a_140
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	m	coq-Lists-m_3a_141
ref	0	partial_map	@Lists
"#

/-- Links of the Coq block `(links := 66)`. -/
def b66 : String := r#"
def	0	update	coq-Lists-PartialMap_2e_update
def	0	d	coq-Lists-d_3a_142
ref	0	partial_map	#coq-Lists-PartialMap_2e_partial_map
def	0	x	coq-Lists-x_3a_143
ref	0	id	#coq-Lists-id
def	0	value	coq-Lists-value_3a_144
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	partial_map	#coq-Lists-PartialMap_2e_partial_map
ref	0	record	#coq-Lists-PartialMap_2e_record
ref	0	x	#coq-Lists-x_3a_143
ref	0	value	#coq-Lists-value_3a_144
ref	0	d	#coq-Lists-d_3a_142
"#

/-- Links of the Coq block `(links := 67)`. -/
def b67 : String := r#"
def	0	find	coq-Lists-PartialMap_2e_find
def	0	x	coq-Lists-x_3a_145
ref	0	id	#coq-Lists-id
def	0	d	coq-Lists-d_3a_146
ref	0	partial_map	#coq-Lists-PartialMap_2e_partial_map
ref	0	natoption	#coq-Lists-NatList_2e_natoption
ref	0	d	#coq-Lists-d_3a_146
ref	0	empty	#coq-Lists-PartialMap_2e_empty
ref	0	None	#coq-Lists-NatList_2e_None
ref	0	record	#coq-Lists-PartialMap_2e_record
ref	0	eqb_id	#coq-Lists-eqb_id
ref	0	x	#coq-Lists-x_3a_145
ref	0	Some	#coq-Lists-NatList_2e_Some
ref	0	find	@Lists
ref	0	x	#coq-Lists-x_3a_145
"#

/-- Links of the Coq block `(links := 68)`. -/
def b68 : String := r#"
def	0	update_eq	coq-Lists-PartialMap_2e_update_eq
def	0	d	coq-Lists-d_3a_149
ref	0	partial_map	#coq-Lists-PartialMap_2e_partial_map
def	0	x	coq-Lists-x_3a_150
ref	0	id	#coq-Lists-id
def	0	v	coq-Lists-v_3a_151
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	find	#coq-Lists-PartialMap_2e_find
ref	0	x	#coq-Lists-x_3a_150
ref	0	update	#coq-Lists-PartialMap_2e_update
ref	0	d	#coq-Lists-d_3a_149
ref	0	x	#coq-Lists-x_3a_150
ref	0	v	#coq-Lists-v_3a_151
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Some	#coq-Lists-NatList_2e_Some
ref	0	v	#coq-Lists-v_3a_151
"#

/-- Links of the Coq block `(links := 69)`. -/
def b69 : String := r#"
def	0	update_neq	coq-Lists-PartialMap_2e_update_neq
def	0	d	coq-Lists-d_3a_152
ref	0	partial_map	#coq-Lists-PartialMap_2e_partial_map
def	0	x	coq-Lists-x_3a_153
def	0	y	coq-Lists-y_3a_154
ref	0	id	#coq-Lists-id
def	0	o	coq-Lists-o_3a_155
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	eqb_id	#coq-Lists-eqb_id
ref	0	x	#coq-Lists-x_3a_153
ref	0	y	#coq-Lists-y_3a_154
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Basics-false
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	find	#coq-Lists-PartialMap_2e_find
ref	0	x	#coq-Lists-x_3a_153
ref	0	update	#coq-Lists-PartialMap_2e_update
ref	0	d	#coq-Lists-d_3a_152
ref	0	y	#coq-Lists-y_3a_154
ref	0	o	#coq-Lists-o_3a_155
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	find	#coq-Lists-PartialMap_2e_find
ref	0	x	#coq-Lists-x_3a_153
ref	0	d	#coq-Lists-d_3a_152
"#

/-- Links of the Coq block `(links := 70)`. -/
def b70 : String := r#"
ref	0	PartialMap	#coq-Lists-PartialMap
"#

end LF.Lists.CoqLinks

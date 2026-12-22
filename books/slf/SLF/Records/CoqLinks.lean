/-!
The identifier links of the Coq blocks of `SLF.Records`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace SLF.Records.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	LibSepReference	@LibSepReference
ref	0	Arrays	@Arrays
ref	0	Realization	#coq-Arrays-Realization
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	val	#coq-LibSepReference-val
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	loc	#coq-LibSepReference-loc
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	val	#coq-LibSepReference-val
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	val	#coq-LibSepReference-val
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	field	coq-Records-field
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	hfield	coq-Records-hfield
def	0	p	coq-Records-p_3a_1
ref	0	loc	#coq-LibSepReference-loc
def	0	k	coq-Records-k_3a_2
ref	0	field	#coq-Records-field
def	0	v	coq-Records-v_3a_3
ref	0	val	#coq-LibSepReference-val
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	p	#coq-Records-p_3a_1
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	k	#coq-Records-k_3a_2
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	v	#coq-Records-v_3a_3
ref	0	hfield	#coq-Records-hfield
def	0	"	coq-Records-75d25f73dacdf76a5f84e31928dc7807
ref	0	hfield	#coq-Records-hfield
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	hrecord_field	coq-Records-hrecord_field
ref	0	field	#coq-Records-field
ref	0	*	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	val	#coq-LibSepReference-val
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	hrecord_fields	coq-Records-hrecord_fields
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	hrecord_field	#coq-Records-hrecord_field
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
ref	0	hrecord_fields	#coq-Records-hrecord_fields
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	hfields	coq-Records-hfields
def	0	kvs	coq-Records-kvs_3a_4
ref	0	hrecord_fields	#coq-Records-hrecord_fields
def	0	p	coq-Records-p_3a_5
ref	0	loc	#coq-LibSepReference-loc
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	kvs	#coq-Records-kvs_3a_4
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-Records-p_3a_5
ref	0	`.	#coq-Records-75d25f73dacdf76a5f84e31928dc7807
ref	0	~~>	#coq-Records-75d25f73dacdf76a5f84e31928dc7807
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	hfields	@Records
ref	0	p	#coq-Records-p_3a_5
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	"	coq-Records-31d448c3336e330e3a6d124a266f88b1
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	val	#coq-LibSepReference-val
ref	0	))	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
def	0	"	coq-Records-37128e1fb6646967e25a94496c592b58
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	val	#coq-LibSepReference-val
ref	0	))	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	val	#coq-LibSepReference-val
ref	0	))	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
def	0	"	coq-Records-5a19cedf746e143a1d13090de2b5e61a
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	val	#coq-LibSepReference-val
ref	0	))	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	val	#coq-LibSepReference-val
ref	0	))	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	val	#coq-LibSepReference-val
ref	0	))	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	2	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	2	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	2	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	maps_all_fields	coq-Records-maps_all_fields
def	0	n	coq-Records-n_3a_8
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	kvs	coq-Records-kvs_3a_9
ref	0	hrecord_fields	#coq-Records-hrecord_fields
ref	0	fst	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#fst
ref	0	kvs	#coq-Records-kvs_3a_9
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Records-n_3a_8
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	hrecord	coq-Records-hrecord
def	0	kvs	coq-Records-kvs_3a_10
ref	0	hrecord_fields	#coq-Records-hrecord_fields
def	0	p	coq-Records-p_3a_11
ref	0	loc	#coq-LibSepReference-loc
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	n	coq-Records-n_3a_12
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	hheader	#coq-Arrays-Realization_2e_hheader
ref	0	n	#coq-Records-n_3a_12
ref	0	p	#coq-Records-p_3a_11
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	hfields	#coq-Records-hfields
ref	0	kvs	#coq-Records-kvs_3a_10
ref	0	p	#coq-Records-p_3a_11
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	maps_all_fields	#coq-Records-maps_all_fields
ref	0	n	#coq-Records-n_3a_12
ref	0	kvs	#coq-Records-kvs_3a_10
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
def	0	"	coq-Records-4fdf8be3226dc6822dfa0caeb9414d46
ref	0	hrecord	#coq-Records-hrecord
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	hrecord_elim	coq-Records-hrecord_elim
def	0	p	coq-Records-p_3a_13
def	0	kvs	coq-Records-kvs_3a_14
ref	0	hrecord	#coq-Records-hrecord
ref	0	kvs	#coq-Records-kvs_3a_14
ref	0	p	#coq-Records-p_3a_13
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	hheader	#coq-Arrays-Realization_2e_hheader
ref	0	kvs	#coq-Records-kvs_3a_14
ref	0	p	#coq-Records-p_3a_13
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	hfields	#coq-Records-hfields
ref	0	kvs	#coq-Records-kvs_3a_14
ref	0	p	#coq-Records-p_3a_13
ref	0	hrecord	#coq-Records-hrecord
ref	0	himpl_of_eq	@LibSepReference
ref	0	maps_all_fields	#coq-Records-maps_all_fields
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	head	coq-Records-head
ref	0	field	#coq-Records-field
def	0	tail	coq-Records-tail
ref	0	field	#coq-Records-field
def	0	demo_hrecord_intro_elim	coq-Records-demo_hrecord_intro_elim
def	0	p	coq-Records-p_3a_15
def	0	x	coq-Records-x_3a_16
def	0	q	coq-Records-q_3a_17
ref	0	p	#coq-Records-p_3a_15
ref	0	~~~>	#coq-Records-4fdf8be3226dc6822dfa0caeb9414d46
ref	0	`{	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	head	#coq-Records-head
ref	0	:=	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	x	#coq-Records-x_3a_16
ref	0	;	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	tail	#coq-Records-tail
ref	0	:=	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	q	#coq-Records-q_3a_17
ref	0	}	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
ref	0	hrecord_elim	#coq-Records-hrecord_elim
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
def	0	val_get_field	coq-Records-val_get_field
ref	0	field	#coq-Records-field
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	val	#coq-LibSepReference-val
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
def	0	"	coq-Records-bc5af3b58d5c20163ac6d8a709b81319
ref	0	val_get_field	#coq-Records-val_get_field
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
def	0	triple_get_field	coq-Records-triple_get_field
def	0	p	coq-Records-p_3a_20
def	0	k	coq-Records-k_3a_21
def	0	v	coq-Records-v_3a_22
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_get_field	#coq-Records-val_get_field
ref	0	k	#coq-Records-k_3a_21
ref	0	p	#coq-Records-p_3a_20
ref	0	p	#coq-Records-p_3a_20
ref	0	`.	#coq-Records-75d25f73dacdf76a5f84e31928dc7807
ref	0	k	#coq-Records-k_3a_21
ref	0	~~>	#coq-Records-75d25f73dacdf76a5f84e31928dc7807
ref	0	v	#coq-Records-v_3a_22
def	0	r	coq-Records-r_3a_23
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Records-r_3a_23
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	v	#coq-Records-v_3a_22
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-Records-p_3a_20
ref	0	`.	#coq-Records-75d25f73dacdf76a5f84e31928dc7807
ref	0	k	#coq-Records-k_3a_21
ref	0	~~>	#coq-Records-75d25f73dacdf76a5f84e31928dc7807
ref	0	v	#coq-Records-v_3a_22
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
def	0	hfields_lookup	coq-Records-hfields_lookup
def	0	k	coq-Records-k_3a_26
ref	0	field	#coq-Records-field
def	0	kvs	coq-Records-kvs_3a_27
ref	0	hrecord_fields	#coq-Records-hrecord_fields
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	val	#coq-LibSepReference-val
ref	0	kvs	#coq-Records-kvs_3a_27
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	Nat.eq_dec	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#Nat.eq_dec
ref	0	k	#coq-Records-k_3a_26
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	hfields_lookup	@Records
ref	0	k	#coq-Records-k_3a_26
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
def	0	triple_get_field_hfields	coq-Records-triple_get_field_hfields
def	0	kvs	coq-Records-kvs_3a_30
def	0	p	coq-Records-p_3a_31
def	0	k	coq-Records-k_3a_32
def	0	v	coq-Records-v_3a_33
ref	0	hfields_lookup	#coq-Records-hfields_lookup
ref	0	k	#coq-Records-k_3a_32
ref	0	kvs	#coq-Records-kvs_3a_30
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	v	#coq-Records-v_3a_33
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_get_field	#coq-Records-val_get_field
ref	0	k	#coq-Records-k_3a_32
ref	0	p	#coq-Records-p_3a_31
ref	0	hfields	#coq-Records-hfields
ref	0	kvs	#coq-Records-kvs_3a_30
ref	0	p	#coq-Records-p_3a_31
def	0	r	coq-Records-r_3a_34
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Records-r_3a_34
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	v	#coq-Records-v_3a_33
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	hfields	#coq-Records-hfields
ref	0	kvs	#coq-Records-kvs_3a_30
ref	0	p	#coq-Records-p_3a_31
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
def	0	triple_get_field_hrecord	coq-Records-triple_get_field_hrecord
def	0	kvs	coq-Records-kvs_3a_37
def	0	p	coq-Records-p_3a_38
def	0	k	coq-Records-k_3a_39
def	0	v	coq-Records-v_3a_40
ref	0	hfields_lookup	#coq-Records-hfields_lookup
ref	0	k	#coq-Records-k_3a_39
ref	0	kvs	#coq-Records-kvs_3a_37
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	v	#coq-Records-v_3a_40
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_get_field	#coq-Records-val_get_field
ref	0	k	#coq-Records-k_3a_39
ref	0	p	#coq-Records-p_3a_38
ref	0	hrecord	#coq-Records-hrecord
ref	0	kvs	#coq-Records-kvs_3a_37
ref	0	p	#coq-Records-p_3a_38
def	0	r	coq-Records-r_3a_41
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Records-r_3a_41
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	v	#coq-Records-v_3a_40
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	hrecord	#coq-Records-hrecord
ref	0	kvs	#coq-Records-kvs_3a_37
ref	0	p	#coq-Records-p_3a_38
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
def	0	val_set_field	coq-Records-val_set_field
ref	0	field	#coq-Records-field
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	val	#coq-LibSepReference-val
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
def	0	"	coq-Records-9c37435ad2fd5658d2e72190079a1ccf
ref	0	val_set_field	#coq-Records-val_set_field
"#

/-- Links of the Coq block `(links := 22)`. -/
def b22 : String := r#"
def	0	triple_set_field	coq-Records-triple_set_field
def	0	v	coq-Records-v_3a_46
def	0	p	coq-Records-p_3a_47
def	0	k	coq-Records-k_3a_48
def	0	v'	coq-Records-v_27__3a_49
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_set_field	#coq-Records-val_set_field
ref	0	k	#coq-Records-k_3a_48
ref	0	p	#coq-Records-p_3a_47
ref	0	v	#coq-Records-v_3a_46
ref	0	p	#coq-Records-p_3a_47
ref	0	`.	#coq-Records-75d25f73dacdf76a5f84e31928dc7807
ref	0	k	#coq-Records-k_3a_48
ref	0	~~>	#coq-Records-75d25f73dacdf76a5f84e31928dc7807
ref	0	v'	#coq-Records-v_27__3a_49
ref	0	p	#coq-Records-p_3a_47
ref	0	`.	#coq-Records-75d25f73dacdf76a5f84e31928dc7807
ref	0	k	#coq-Records-k_3a_48
ref	0	~~>	#coq-Records-75d25f73dacdf76a5f84e31928dc7807
ref	0	v	#coq-Records-v_3a_46
"#

/-- Links of the Coq block `(links := 23)`. -/
def b23 : String := r#"
def	0	hfields_update	coq-Records-hfields_update
def	0	k	coq-Records-k_3a_52
ref	0	field	#coq-Records-field
def	0	v	coq-Records-v_3a_53
ref	0	val	#coq-LibSepReference-val
def	0	kvs	coq-Records-kvs_3a_54
ref	0	hrecord_fields	#coq-Records-hrecord_fields
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	hrecord_fields	#coq-Records-hrecord_fields
ref	0	kvs	#coq-Records-kvs_3a_54
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	Nat.eq_dec	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#Nat.eq_dec
ref	0	k	#coq-Records-k_3a_52
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	k	#coq-Records-k_3a_52
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	v	#coq-Records-v_3a_53
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	hfields_update	@Records
ref	0	k	#coq-Records-k_3a_52
ref	0	v	#coq-Records-v_3a_53
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
"#

/-- Links of the Coq block `(links := 24)`. -/
def b24 : String := r#"
def	0	triple_set_field_hfields	coq-Records-triple_set_field_hfields
def	0	kvs	coq-Records-kvs_3a_57
def	0	kvs'	coq-Records-kvs_27__3a_58
def	0	k	coq-Records-k_3a_59
def	0	p	coq-Records-p_3a_60
def	0	v	coq-Records-v_3a_61
ref	0	hfields_update	#coq-Records-hfields_update
ref	0	k	#coq-Records-k_3a_59
ref	0	v	#coq-Records-v_3a_61
ref	0	kvs	#coq-Records-kvs_3a_57
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	kvs'	#coq-Records-kvs_27__3a_58
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_set_field	#coq-Records-val_set_field
ref	0	k	#coq-Records-k_3a_59
ref	0	p	#coq-Records-p_3a_60
ref	0	v	#coq-Records-v_3a_61
ref	0	hfields	#coq-Records-hfields
ref	0	kvs	#coq-Records-kvs_3a_57
ref	0	p	#coq-Records-p_3a_60
ref	0	hfields	#coq-Records-hfields
ref	0	kvs'	#coq-Records-kvs_27__3a_58
ref	0	p	#coq-Records-p_3a_60
"#

/-- Links of the Coq block `(links := 25)`. -/
def b25 : String := r#"
def	0	triple_set_field_hrecord	coq-Records-triple_set_field_hrecord
def	0	kvs	coq-Records-kvs_3a_64
def	0	kvs'	coq-Records-kvs_27__3a_65
def	0	k	coq-Records-k_3a_66
def	0	p	coq-Records-p_3a_67
def	0	v	coq-Records-v_3a_68
ref	0	hfields_update	#coq-Records-hfields_update
ref	0	k	#coq-Records-k_3a_66
ref	0	v	#coq-Records-v_3a_68
ref	0	kvs	#coq-Records-kvs_3a_64
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	kvs'	#coq-Records-kvs_27__3a_65
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_set_field	#coq-Records-val_set_field
ref	0	k	#coq-Records-k_3a_66
ref	0	p	#coq-Records-p_3a_67
ref	0	v	#coq-Records-v_3a_68
ref	0	hrecord	#coq-Records-hrecord
ref	0	kvs	#coq-Records-kvs_3a_64
ref	0	p	#coq-Records-p_3a_67
ref	0	hrecord	#coq-Records-hrecord
ref	0	kvs'	#coq-Records-kvs_27__3a_65
ref	0	p	#coq-Records-p_3a_67
"#

/-- Links of the Coq block `(links := 26)`. -/
def b26 : String := r#"
def	0	val_new_hrecord_2	coq-Records-val_new_hrecord_2
ref	0	field	#coq-Records-field
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	field	#coq-Records-field
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	val	#coq-LibSepReference-val
def	0	"	coq-Records-cc6cf683885a8ab62fa68148561e9169
ref	0	val_new_hrecord_2	#coq-Records-val_new_hrecord_2
"#

/-- Links of the Coq block `(links := 27)`. -/
def b27 : String := r#"
def	0	triple_new_hrecord_2	coq-Records-triple_new_hrecord_2
def	0	k₁	coq-Records-k1_3a_73
def	0	k₂	coq-Records-k2_3a_74
ref	0	field	#coq-Records-field
def	0	v₁	coq-Records-v1_3a_75
def	0	v₂	coq-Records-v2_3a_76
ref	0	val	#coq-LibSepReference-val
ref	0	k₁	#coq-Records-k1_3a_73
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	k₂	#coq-Records-k2_3a_74
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	`{	#coq-Records-cc6cf683885a8ab62fa68148561e9169
ref	0	k₁	#coq-Records-k1_3a_73
ref	0	:=	#coq-Records-cc6cf683885a8ab62fa68148561e9169
ref	0	v₁	#coq-Records-v1_3a_75
ref	0	;	#coq-Records-cc6cf683885a8ab62fa68148561e9169
ref	0	k₂	#coq-Records-k2_3a_74
ref	0	:=	#coq-Records-cc6cf683885a8ab62fa68148561e9169
ref	0	v₂	#coq-Records-v2_3a_76
ref	0	}	#coq-Records-cc6cf683885a8ab62fa68148561e9169
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
ref	0	funloc	#coq-LibSepReference-d1e35cef49ddf53b46b670034b3362a0
def	0	p	coq-Records-p_3a_77
ref	0	⇒	#coq-LibSepReference-d1e35cef49ddf53b46b670034b3362a0
ref	0	p	#coq-Records-p_3a_77
ref	0	~~~>	#coq-Records-4fdf8be3226dc6822dfa0caeb9414d46
ref	0	`{	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	k₁	#coq-Records-k1_3a_73
ref	0	:=	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	v₁	#coq-Records-v1_3a_75
ref	0	;	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	k₂	#coq-Records-k2_3a_74
ref	0	:=	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	v₂	#coq-Records-v2_3a_76
ref	0	}	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
"#

/-- Links of the Coq block `(links := 28)`. -/
def b28 : String := r#"
def	0	mcons	coq-Records-mcons
ref	0	val	#coq-LibSepReference-val
ref	0	val_new_hrecord_2	#coq-Records-val_new_hrecord_2
ref	0	head	#coq-Records-head
ref	0	tail	#coq-Records-tail
def	0	triple_mcons	coq-Records-triple_mcons
def	0	x	coq-Records-x_3a_82
def	0	q	coq-Records-q_3a_83
ref	0	val	#coq-LibSepReference-val
ref	0	triple	#coq-LibSepReference-triple
ref	0	mcons	#coq-Records-mcons
ref	0	x	#coq-Records-x_3a_82
ref	0	q	#coq-Records-q_3a_83
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
ref	0	funloc	#coq-LibSepReference-d1e35cef49ddf53b46b670034b3362a0
def	0	p	coq-Records-p_3a_84
ref	0	⇒	#coq-LibSepReference-d1e35cef49ddf53b46b670034b3362a0
ref	0	p	#coq-Records-p_3a_84
ref	0	~~~>	#coq-Records-4fdf8be3226dc6822dfa0caeb9414d46
ref	0	`{	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	head	#coq-Records-head
ref	0	:=	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	x	#coq-Records-x_3a_82
ref	0	;	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	tail	#coq-Records-tail
ref	0	:=	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	q	#coq-Records-q_3a_83
ref	0	}	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	triple_new_hrecord_2	#coq-Records-triple_new_hrecord_2
"#

/-- Links of the Coq block `(links := 29)`. -/
def b29 : String := r#"
def	0	Realization	coq-Records-Realization
ref	0	ProgramSyntax	#coq-LibSepReference-ProgramSyntax
"#

/-- Links of the Coq block `(links := 30)`. -/
def b30 : String := r#"
ref	0	hfield	#coq-Records-hfield
ref	0	loc	#coq-LibSepReference-loc
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	field	#coq-Records-field
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
"#

/-- Links of the Coq block `(links := 31)`. -/
def b31 : String := r#"
def	0	val_get_field	coq-Records-Realization_2e_val_get_field
def	0	k	coq-Records-k_3a_87
ref	0	field	#coq-Records-field
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fun	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	⇒	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p1_27_
ref	0	p₁	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p1_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	val_ptr_add	#coq-Arrays-Realization_2e_val_ptr_add
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	q	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	val_ptr_add	#coq-Arrays-Realization_2e_val_ptr_add
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p1_27_
ref	0	p₁	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p1_27_
ref	0	{	#coq-LibSepReference-a15607334da66bc8a82cc392003f629d
ref	0	k	#coq-Records-k_3a_87
ref	0	}	#coq-LibSepReference-a15607334da66bc8a82cc392003f629d
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	val_get	#coq-LibSepReference-val_get
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	q	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
def	0	"	coq-Records-a5b8d2703d5233f6877a9afdeaf75af5
ref	0	val_get_field	#coq-Records-Realization_2e_val_get_field
def	0	triple_get_field	coq-Records-Realization_2e_triple_get_field
def	0	p	coq-Records-p_3a_88
def	0	k	coq-Records-k_3a_89
def	0	v	coq-Records-v_3a_90
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_get_field	#coq-Records-Realization_2e_val_get_field
ref	0	k	#coq-Records-k_3a_89
ref	0	p	#coq-Records-p_3a_88
ref	0	p	#coq-Records-p_3a_88
ref	0	`.	#coq-Records-75d25f73dacdf76a5f84e31928dc7807
ref	0	k	#coq-Records-k_3a_89
ref	0	~~>	#coq-Records-75d25f73dacdf76a5f84e31928dc7807
ref	0	v	#coq-Records-v_3a_90
def	0	r	coq-Records-r_3a_91
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Records-r_3a_91
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	v	#coq-Records-v_3a_90
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-Records-p_3a_88
ref	0	`.	#coq-Records-75d25f73dacdf76a5f84e31928dc7807
ref	0	k	#coq-Records-k_3a_89
ref	0	~~>	#coq-Records-75d25f73dacdf76a5f84e31928dc7807
ref	0	v	#coq-Records-v_3a_90
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	hfield	#coq-Records-hfield
ref	0	field	#coq-Records-field
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
"#

/-- Links of the Coq block `(links := 32)`. -/
def b32 : String := r#"
def	0	val_set_field	coq-Records-Realization_2e_val_set_field
def	0	k	coq-Records-k_3a_92
ref	0	field	#coq-Records-field
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fun	#coq-LibSepReference-bfe3f2ff4c10f23c7c7f24aa5367bca5
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_v_27_
ref	0	v	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_v_27_
ref	0	⇒	#coq-LibSepReference-bfe3f2ff4c10f23c7c7f24aa5367bca5
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p1_27_
ref	0	p₁	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p1_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	val_ptr_add	#coq-Arrays-Realization_2e_val_ptr_add
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	q	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	val_ptr_add	#coq-Arrays-Realization_2e_val_ptr_add
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p1_27_
ref	0	p₁	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p1_27_
ref	0	{	#coq-LibSepReference-a15607334da66bc8a82cc392003f629d
ref	0	k	#coq-Records-k_3a_92
ref	0	}	#coq-LibSepReference-a15607334da66bc8a82cc392003f629d
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	val_set	#coq-LibSepReference-val_set
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	q	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_q_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_v_27_
ref	0	v	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_v_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
def	0	triple_set_field	coq-Records-Realization_2e_triple_set_field
def	0	v₁	coq-Records-v1_3a_93
def	0	p	coq-Records-p_3a_94
def	0	k	coq-Records-k_3a_95
def	0	v₂	coq-Records-v2_3a_96
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_set_field	#coq-Records-Realization_2e_val_set_field
ref	0	k	#coq-Records-k_3a_95
ref	0	p	#coq-Records-p_3a_94
ref	0	v₂	#coq-Records-v2_3a_96
ref	0	p	#coq-Records-p_3a_94
ref	0	`.	#coq-Records-75d25f73dacdf76a5f84e31928dc7807
ref	0	k	#coq-Records-k_3a_95
ref	0	~~>	#coq-Records-75d25f73dacdf76a5f84e31928dc7807
ref	0	v₁	#coq-Records-v1_3a_93
ref	0	p	#coq-Records-p_3a_94
ref	0	`.	#coq-Records-75d25f73dacdf76a5f84e31928dc7807
ref	0	k	#coq-Records-k_3a_95
ref	0	~~>	#coq-Records-75d25f73dacdf76a5f84e31928dc7807
ref	0	v₂	#coq-Records-v2_3a_96
ref	0	hfield	#coq-Records-hfield
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
def	0	"	coq-Records-975e54956157dbd0f90c3fa0e2d977fe
ref	0	val_set_field	#coq-Records-Realization_2e_val_set_field
"#

/-- Links of the Coq block `(links := 33)`. -/
def b33 : String := r#"
def	0	triple_get_field_hfields	coq-Records-Realization_2e_triple_get_field_hfields
def	0	kvs	coq-Records-kvs_3a_97
def	0	p	coq-Records-p_3a_98
def	0	k	coq-Records-k_3a_99
def	0	v	coq-Records-v_3a_100
ref	0	hfields_lookup	#coq-Records-hfields_lookup
ref	0	k	#coq-Records-k_3a_99
ref	0	kvs	#coq-Records-kvs_3a_97
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	v	#coq-Records-v_3a_100
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_get_field	#coq-Records-Realization_2e_val_get_field
ref	0	k	#coq-Records-k_3a_99
ref	0	p	#coq-Records-p_3a_98
ref	0	hfields	#coq-Records-hfields
ref	0	kvs	#coq-Records-kvs_3a_97
ref	0	p	#coq-Records-p_3a_98
def	0	r	coq-Records-r_3a_101
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Records-r_3a_101
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	v	#coq-Records-v_3a_100
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	hfields	#coq-Records-hfields
ref	0	kvs	#coq-Records-kvs_3a_97
ref	0	p	#coq-Records-p_3a_98
ref	0	triple_conseq_frame	#coq-LibSepReference-triple_conseq_frame
ref	0	triple_get_field	#coq-Records-Realization_2e_triple_get_field
ref	0	triple_conseq_frame	#coq-LibSepReference-triple_conseq_frame
def	0	triple_set_field_hfields	coq-Records-Realization_2e_triple_set_field_hfields
def	0	kvs	coq-Records-kvs_3a_102
def	0	kvs'	coq-Records-kvs_27__3a_103
def	0	k	coq-Records-k_3a_104
def	0	p	coq-Records-p_3a_105
def	0	v	coq-Records-v_3a_106
ref	0	hfields_update	#coq-Records-hfields_update
ref	0	k	#coq-Records-k_3a_104
ref	0	v	#coq-Records-v_3a_106
ref	0	kvs	#coq-Records-kvs_3a_102
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	kvs'	#coq-Records-kvs_27__3a_103
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_set_field	#coq-Records-Realization_2e_val_set_field
ref	0	k	#coq-Records-k_3a_104
ref	0	p	#coq-Records-p_3a_105
ref	0	v	#coq-Records-v_3a_106
ref	0	hfields	#coq-Records-hfields
ref	0	kvs	#coq-Records-kvs_3a_102
ref	0	p	#coq-Records-p_3a_105
ref	0	hfields	#coq-Records-hfields
ref	0	kvs'	#coq-Records-kvs_27__3a_103
ref	0	p	#coq-Records-p_3a_105
ref	0	triple_conseq_frame	#coq-LibSepReference-triple_conseq_frame
ref	0	triple_set_field	#coq-Records-Realization_2e_triple_set_field
ref	0	hfields_update	#coq-Records-hfields_update
ref	0	triple_conseq_frame	#coq-LibSepReference-triple_conseq_frame
"#

/-- Links of the Coq block `(links := 34)`. -/
def b34 : String := r#"
def	0	triple_get_field_hrecord	coq-Records-Realization_2e_triple_get_field_hrecord
def	0	kvs	coq-Records-kvs_3a_107
def	0	p	coq-Records-p_3a_108
def	0	k	coq-Records-k_3a_109
def	0	v	coq-Records-v_3a_110
ref	0	hfields_lookup	#coq-Records-hfields_lookup
ref	0	k	#coq-Records-k_3a_109
ref	0	kvs	#coq-Records-kvs_3a_107
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	v	#coq-Records-v_3a_110
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_get_field	#coq-Records-Realization_2e_val_get_field
ref	0	k	#coq-Records-k_3a_109
ref	0	p	#coq-Records-p_3a_108
ref	0	hrecord	#coq-Records-hrecord
ref	0	kvs	#coq-Records-kvs_3a_107
ref	0	p	#coq-Records-p_3a_108
def	0	r	coq-Records-r_3a_111
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Records-r_3a_111
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	v	#coq-Records-v_3a_110
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	hrecord	#coq-Records-hrecord
ref	0	kvs	#coq-Records-kvs_3a_107
ref	0	p	#coq-Records-p_3a_108
ref	0	hrecord	#coq-Records-hrecord
ref	0	triple_get_field_hfields	#coq-Records-Realization_2e_triple_get_field_hfields
"#

/-- Links of the Coq block `(links := 35)`. -/
def b35 : String := r#"
def	0	hfields_update_preserves_fields	coq-Records-Realization_2e_hfields_update_preserves_fields
def	0	kvs	coq-Records-kvs_3a_112
def	0	kvs'	coq-Records-kvs_27__3a_113
def	0	k	coq-Records-k_3a_114
def	0	v	coq-Records-v_3a_115
ref	0	hfields_update	#coq-Records-hfields_update
ref	0	k	#coq-Records-k_3a_114
ref	0	v	#coq-Records-v_3a_115
ref	0	kvs	#coq-Records-kvs_3a_112
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	kvs'	#coq-Records-kvs_27__3a_113
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	fst	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#fst
ref	0	kvs'	#coq-Records-kvs_27__3a_113
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	fst	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#fst
ref	0	kvs	#coq-Records-kvs_3a_112
ref	0	hfields_update	#coq-Records-hfields_update
def	0	hfields_update_preserves_maps_all_fields	coq-Records-Realization_2e_hfields_update_preserves_maps_all_fields
def	0	kvs	coq-Records-kvs_3a_116
def	0	kvs'	coq-Records-kvs_27__3a_117
def	0	z	coq-Records-z_3a_118
def	0	k	coq-Records-k_3a_119
def	0	v	coq-Records-v_3a_120
ref	0	hfields_update	#coq-Records-hfields_update
ref	0	k	#coq-Records-k_3a_119
ref	0	v	#coq-Records-v_3a_120
ref	0	kvs	#coq-Records-kvs_3a_116
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	kvs'	#coq-Records-kvs_27__3a_117
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	maps_all_fields	#coq-Records-maps_all_fields
ref	0	z	#coq-Records-z_3a_118
ref	0	kvs	#coq-Records-kvs_3a_116
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	maps_all_fields	#coq-Records-maps_all_fields
ref	0	z	#coq-Records-z_3a_118
ref	0	kvs'	#coq-Records-kvs_27__3a_117
ref	0	maps_all_fields	#coq-Records-maps_all_fields
ref	0	hfields_update_preserves_fields	#coq-Records-Realization_2e_hfields_update_preserves_fields
"#

/-- Links of the Coq block `(links := 36)`. -/
def b36 : String := r#"
def	0	triple_set_field_hrecord	coq-Records-Realization_2e_triple_set_field_hrecord
def	0	kvs	coq-Records-kvs_3a_121
def	0	kvs'	coq-Records-kvs_27__3a_122
def	0	k	coq-Records-k_3a_123
def	0	p	coq-Records-p_3a_124
def	0	v	coq-Records-v_3a_125
ref	0	hfields_update	#coq-Records-hfields_update
ref	0	k	#coq-Records-k_3a_123
ref	0	v	#coq-Records-v_3a_125
ref	0	kvs	#coq-Records-kvs_3a_121
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	kvs'	#coq-Records-kvs_27__3a_122
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_set_field	#coq-Records-Realization_2e_val_set_field
ref	0	k	#coq-Records-k_3a_123
ref	0	p	#coq-Records-p_3a_124
ref	0	v	#coq-Records-v_3a_125
ref	0	hrecord	#coq-Records-hrecord
ref	0	kvs	#coq-Records-kvs_3a_121
ref	0	p	#coq-Records-p_3a_124
ref	0	hrecord	#coq-Records-hrecord
ref	0	kvs'	#coq-Records-kvs_27__3a_122
ref	0	p	#coq-Records-p_3a_124
ref	0	hrecord	#coq-Records-hrecord
ref	0	triple_set_field_hfields	#coq-Records-Realization_2e_triple_set_field_hfields
ref	0	hfields_update_preserves_maps_all_fields	#coq-Records-Realization_2e_hfields_update_preserves_maps_all_fields
"#

/-- Links of the Coq block `(links := 37)`. -/
def b37 : String := r#"
def	0	val_alloc_hrecord	coq-Records-Realization_2e_val_alloc_hrecord
def	0	ks	coq-Records-ks_3a_126
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	field	#coq-Records-field
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fun	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_v_27_
ref	0	v	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_v_27_
ref	0	⇒	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	m	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	{	#coq-LibSepReference-a15607334da66bc8a82cc392003f629d
ref	0	ks	#coq-Records-ks_3a_126
ref	0	}	#coq-LibSepReference-a15607334da66bc8a82cc392003f629d
ref	0	+	#coq-LibSepReference-590da34eb63eef1c68773c655749c128
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	val_alloc	#coq-Arrays-Realization_2e_val_alloc
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	m	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	val_set	#coq-LibSepReference-val_set
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	{	#coq-LibSepReference-a15607334da66bc8a82cc392003f629d
ref	0	ks	#coq-Records-ks_3a_126
ref	0	}	#coq-LibSepReference-a15607334da66bc8a82cc392003f629d
ref	0	;	#coq-LibSepReference-56accb00428c2a6753c1055752721c75
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 38)`. -/
def b38 : String := r#"
def	0	hfields_eq_hrange	coq-Records-Realization_2e_hfields_eq_hrange
def	0	z	coq-Records-z_3a_127
def	0	L	coq-Records-L_3a_128
def	0	p	coq-Records-p_3a_129
def	0	kvs	coq-Records-kvs_3a_130
ref	0	maps_all_fields	#coq-Records-maps_all_fields
ref	0	z	#coq-Records-z_3a_127
ref	0	kvs	#coq-Records-kvs_3a_130
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	z	#coq-Records-z_3a_127
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	L	#coq-Records-L_3a_128
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	L	#coq-Records-L_3a_128
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	snd	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#snd
ref	0	kvs	#coq-Records-kvs_3a_130
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hfields	#coq-Records-hfields
ref	0	kvs	#coq-Records-kvs_3a_130
ref	0	p	#coq-Records-p_3a_129
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	hrange	#coq-Arrays-Realization_2e_hrange
ref	0	L	#coq-Records-L_3a_128
ref	0	p	#coq-Records-p_3a_129
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
def	0	L	coq-Records-L_3a_131
def	0	p	coq-Records-p_3a_132
def	0	kvs	coq-Records-kvs_3a_133
def	0	o	coq-Records-o_3a_134
ref	0	fst	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#fst
ref	0	kvs	#coq-Records-kvs_3a_133
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	o	#coq-Records-o_3a_134
ref	0	L	#coq-Records-L_3a_131
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	L	#coq-Records-L_3a_131
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	snd	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#snd
ref	0	kvs	#coq-Records-kvs_3a_133
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hfields	#coq-Records-hfields
ref	0	kvs	#coq-Records-kvs_3a_133
ref	0	p	#coq-Records-p_3a_132
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	hrange	#coq-Arrays-Realization_2e_hrange
ref	0	L	#coq-Records-L_3a_131
ref	0	p	#coq-Records-p_3a_132
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	o	#coq-Records-o_3a_134
ref	0	hfield	#coq-Records-hfield
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	+(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	loc	#coq-LibSepReference-loc
"#

/-- Links of the Coq block `(links := 39)`. -/
def b39 : String := r#"
def	0	triple_alloc_hrecord	coq-Records-Realization_2e_triple_alloc_hrecord
def	0	ks	coq-Records-ks_3a_139
ref	0	ks	#coq-Records-ks_3a_139
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	ks	#coq-Records-ks_3a_139
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_alloc_hrecord	#coq-Records-Realization_2e_val_alloc_hrecord
ref	0	ks	#coq-Records-ks_3a_139
ref	0	()	#coq-LibSepReference-3127c6bc552ca21a494fc6e3474a507d
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
ref	0	funloc	#coq-LibSepReference-d1e35cef49ddf53b46b670034b3362a0
def	0	p	coq-Records-p_3a_140
ref	0	⇒	#coq-LibSepReference-d1e35cef49ddf53b46b670034b3362a0
ref	0	hrecord	#coq-Records-hrecord
def	0	k	coq-Records-k_3a_143
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	k	#coq-Records-k_3a_143
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	val_uninit	#coq-LibSepReference-val_uninit
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	ks	#coq-Records-ks_3a_139
ref	0	p	#coq-Records-p_3a_140
ref	0	field	#coq-Records-field
ref	1	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	hrecord	#coq-Records-hrecord
ref	0	maps_all_fields	#coq-Records-maps_all_fields
def	0	k	coq-Records-k_3a_144
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	k	#coq-Records-k_3a_144
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	val_uninit	#coq-LibSepReference-val_uninit
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	hfields_eq_hrange	#coq-Records-Realization_2e_hfields_eq_hrange
"#

/-- Links of the Coq block `(links := 40)`. -/
def b40 : String := r#"
def	0	triple_alloc_mcons	coq-Records-Realization_2e_triple_alloc_mcons
ref	0	triple	#coq-LibSepReference-triple
ref	0	val_alloc_hrecord	#coq-Records-Realization_2e_val_alloc_hrecord
ref	0	head	#coq-Records-head
ref	0	tail	#coq-Records-tail
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	()	#coq-LibSepReference-3127c6bc552ca21a494fc6e3474a507d
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
ref	0	funloc	#coq-LibSepReference-d1e35cef49ddf53b46b670034b3362a0
def	0	p	coq-Records-p_3a_146
ref	0	⇒	#coq-LibSepReference-d1e35cef49ddf53b46b670034b3362a0
ref	0	p	#coq-Records-p_3a_146
ref	0	~~~>	#coq-Records-4fdf8be3226dc6822dfa0caeb9414d46
ref	0	`{	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	head	#coq-Records-head
ref	0	:=	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	val_uninit	#coq-LibSepReference-val_uninit
ref	0	;	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	tail	#coq-Records-tail
ref	0	:=	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	val_uninit	#coq-LibSepReference-val_uninit
ref	0	}	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	triple_alloc_hrecord	#coq-Records-Realization_2e_triple_alloc_hrecord
ref	0	triple_alloc_hrecord	#coq-Records-Realization_2e_triple_alloc_hrecord
"#

/-- Links of the Coq block `(links := 41)`. -/
def b41 : String := r#"
def	0	val_new_hrecord_2	coq-Records-Realization_2e_val_new_hrecord_2
def	0	k₁	coq-Records-k1_3a_149
ref	0	field	#coq-Records-field
def	0	k₂	coq-Records-k2_3a_150
ref	0	field	#coq-Records-field
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fun	#coq-LibSepReference-bfe3f2ff4c10f23c7c7f24aa5367bca5
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x1_27_
ref	0	x₁	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x1_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x2_27_
ref	0	x₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x2_27_
ref	0	⇒	#coq-LibSepReference-bfe3f2ff4c10f23c7c7f24aa5367bca5
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	{	#coq-LibSepReference-a15607334da66bc8a82cc392003f629d
ref	0	val_alloc_hrecord	#coq-Records-Realization_2e_val_alloc_hrecord
ref	0	k₁	#coq-Records-k1_3a_149
ref	0	k₂	#coq-Records-k2_3a_150
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	}	#coq-LibSepReference-a15607334da66bc8a82cc392003f629d
ref	0	()	#coq-LibSepReference-71337baa9b3f1f61552031a8e9cb9237
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	`.	#coq-Records-975e54956157dbd0f90c3fa0e2d977fe
ref	0	k₁	#coq-Records-k1_3a_149
ref	0	:=	#coq-Records-975e54956157dbd0f90c3fa0e2d977fe
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x1_27_
ref	0	x₁	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x1_27_
ref	0	;	#coq-LibSepReference-56accb00428c2a6753c1055752721c75
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	`.	#coq-Records-975e54956157dbd0f90c3fa0e2d977fe
ref	0	k₂	#coq-Records-k2_3a_150
ref	0	:=	#coq-Records-975e54956157dbd0f90c3fa0e2d977fe
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x2_27_
ref	0	x₂	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_x2_27_
ref	0	;	#coq-LibSepReference-56accb00428c2a6753c1055752721c75
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 42)`. -/
def b42 : String := r#"
def	0	"	coq-Records-3b65ba0e5eac7befd5a9a6481d29d186
ref	0	val_new_hrecord_2	#coq-Records-Realization_2e_val_new_hrecord_2
"#

/-- Links of the Coq block `(links := 43)`. -/
def b43 : String := r#"
def	0	triple_new_hrecord_2	coq-Records-Realization_2e_triple_new_hrecord_2
def	0	k₁	coq-Records-k1_3a_151
def	0	k₂	coq-Records-k2_3a_152
def	0	v₁	coq-Records-v1_3a_153
def	0	v₂	coq-Records-v2_3a_154
ref	0	k₁	#coq-Records-k1_3a_151
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	k₂	#coq-Records-k2_3a_152
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	`{	#coq-Records-3b65ba0e5eac7befd5a9a6481d29d186
ref	0	k₁	#coq-Records-k1_3a_151
ref	0	:=	#coq-Records-3b65ba0e5eac7befd5a9a6481d29d186
ref	0	v₁	#coq-Records-v1_3a_153
ref	0	;	#coq-Records-3b65ba0e5eac7befd5a9a6481d29d186
ref	0	k₂	#coq-Records-k2_3a_152
ref	0	:=	#coq-Records-3b65ba0e5eac7befd5a9a6481d29d186
ref	0	v₂	#coq-Records-v2_3a_154
ref	0	}	#coq-Records-3b65ba0e5eac7befd5a9a6481d29d186
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
ref	0	funloc	#coq-LibSepReference-d1e35cef49ddf53b46b670034b3362a0
def	0	p	coq-Records-p_3a_155
ref	0	⇒	#coq-LibSepReference-d1e35cef49ddf53b46b670034b3362a0
ref	0	p	#coq-Records-p_3a_155
ref	0	~~~>	#coq-Records-4fdf8be3226dc6822dfa0caeb9414d46
ref	0	`{	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	k₁	#coq-Records-k1_3a_151
ref	0	:=	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	v₁	#coq-Records-v1_3a_153
ref	0	;	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	k₂	#coq-Records-k2_3a_152
ref	0	:=	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	v₂	#coq-Records-v2_3a_154
ref	0	}	#coq-LibSepReference-76933079165db105f5fb332367c5f7d8
ref	0	triple_alloc_hrecord	#coq-Records-Realization_2e_triple_alloc_hrecord
ref	0	triple_set_field_hrecord	#coq-Records-Realization_2e_triple_set_field_hrecord
ref	0	triple_set_field_hrecord	#coq-Records-Realization_2e_triple_set_field_hrecord
ref	0	Realization	#coq-Records-Realization
"#

/-- Links of the Coq block `(links := 44)`. -/
def b44 : String := r#"
def	0	xapp_get_field_lemma	coq-Records-xapp_get_field_lemma
def	0	H	coq-Records-H_3a_158
def	0	k	coq-Records-k_3a_159
def	0	p	coq-Records-p_3a_160
def	0	Q	coq-Records-Q_3a_161
ref	0	H	#coq-Records-H_3a_158
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	kvs	coq-Records-kvs_3a_162
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	hrecord	#coq-Records-hrecord
ref	0	kvs	#coq-Records-kvs_3a_162
ref	0	p	#coq-Records-p_3a_160
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	hfields_lookup	#coq-Records-hfields_lookup
ref	0	k	#coq-Records-k_3a_159
ref	0	kvs	#coq-Records-kvs_3a_162
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	1	(	#coq-LibSepReference-5609a52f091556b9923d5758aa61f543
def	0	r	coq-Records-r_3a_163
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-Records-r_3a_163
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	hrecord	#coq-Records-hrecord
ref	0	kvs	#coq-Records-kvs_3a_162
ref	0	p	#coq-Records-p_3a_160
ref	0	)	#coq-LibSepReference-5609a52f091556b9923d5758aa61f543
ref	0	\−−∗	#coq-LibSepReference-5609a52f091556b9923d5758aa61f543
ref	0	protect	@LibSepReference
ref	0	Q	#coq-Records-Q_3a_161
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-Records-H_3a_158
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wpgen_app	#coq-LibSepReference-wpgen_app
ref	0	val_get_field	#coq-Records-val_get_field
ref	0	k	#coq-Records-k_3a_159
ref	0	p	#coq-Records-p_3a_160
ref	0	Q	#coq-Records-Q_3a_161
ref	0	hfields_lookup	#coq-Records-hfields_lookup
ref	0	wpgen_app	#coq-LibSepReference-wpgen_app
ref	0	triple_conseq_frame	#coq-LibSepReference-triple_conseq_frame
ref	0	triple_get_field_hrecord	#coq-Records-triple_get_field_hrecord
ref	0	qwand_specialize	#coq-LibSepReference-SepSimplArgs_2e_qwand_specialize
ref	0	hwand_hpure_l	#coq-LibSepReference-SepSimplArgs_2e_hwand_hpure_l
"#

/-- Links of the Coq block `(links := 45)`. -/
def b45 : String := r#"
def	0	xapp_set_field_lemma	coq-Records-xapp_set_field_lemma
def	0	H	coq-Records-H_3a_164
def	0	k	coq-Records-k_3a_165
def	0	p	coq-Records-p_3a_166
def	0	v	coq-Records-v_3a_167
def	0	Q	coq-Records-Q_3a_168
ref	0	H	#coq-Records-H_3a_164
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	kvs	coq-Records-kvs_3a_169
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	hrecord	#coq-Records-hrecord
ref	0	kvs	#coq-Records-kvs_3a_169
ref	0	p	#coq-Records-p_3a_166
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	hfields_update	#coq-Records-hfields_update
ref	0	k	#coq-Records-k_3a_165
ref	0	v	#coq-Records-v_3a_167
ref	0	kvs	#coq-Records-kvs_3a_169
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	1	(	#coq-LibSepReference-5609a52f091556b9923d5758aa61f543
ref	0	hrecord	#coq-Records-hrecord
ref	0	p	#coq-Records-p_3a_166
ref	0	)	#coq-LibSepReference-5609a52f091556b9923d5758aa61f543
ref	0	\−−∗	#coq-LibSepReference-5609a52f091556b9923d5758aa61f543
ref	0	protect	@LibSepReference
ref	0	Q	#coq-Records-Q_3a_168
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-Records-H_3a_164
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wpgen_app	#coq-LibSepReference-wpgen_app
ref	0	val_set_field	#coq-Records-val_set_field
ref	0	k	#coq-Records-k_3a_165
ref	0	p	#coq-Records-p_3a_166
ref	0	v	#coq-Records-v_3a_167
ref	0	Q	#coq-Records-Q_3a_168
ref	0	hfields_update	#coq-Records-hfields_update
ref	0	wpgen_app	#coq-LibSepReference-wpgen_app
ref	0	triple_conseq_frame	#coq-LibSepReference-triple_conseq_frame
ref	0	triple_set_field_hrecord	#coq-Records-triple_set_field_hrecord
ref	0	qwand_specialize	#coq-LibSepReference-SepSimplArgs_2e_qwand_specialize
"#

/-- Links of the Coq block `(links := 46)`. -/
def b46 : String := r#"
ref	0	xapp_set_field_lemma	#coq-Records-xapp_set_field_lemma
ref	0	xapp_get_field_lemma	#coq-Records-xapp_get_field_lemma
"#

end SLF.Records.CoqLinks

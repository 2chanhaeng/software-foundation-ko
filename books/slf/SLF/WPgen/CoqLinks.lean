/-!
The identifier links of the Coq blocks of `SLF.WPgen`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace SLF.WPgen.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	WPsem	@WPsem
ref	0	var	#coq-LibSepVar-var
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
ref	0	val	#coq-LibSepReference-val
ref	0	heap	#coq-LibSepReference-heap
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	val	#coq-LibSepReference-val
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	wp_val	coq-WPgen-wp_val
def	0	v	coq-WPgen-v_3a_1
def	0	Q	coq-WPgen-Q_3a_2
ref	0	Q	#coq-WPgen-Q_3a_2
ref	0	v	#coq-WPgen-v_3a_1
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-WPsem-wp
ref	0	trm_val	#coq-LibSepReference-trm_val
ref	0	v	#coq-WPgen-v_3a_1
ref	0	Q	#coq-WPgen-Q_3a_2
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	wp_fun	coq-WPgen-wp_fun
def	0	x	coq-WPgen-x_3a_5
def	0	t₁	coq-WPgen-t1_3a_6
def	0	Q	coq-WPgen-Q_3a_7
ref	0	Q	#coq-WPgen-Q_3a_7
ref	0	val_fun	#coq-LibSepReference-val_fun
ref	0	x	#coq-WPgen-x_3a_5
ref	0	t₁	#coq-WPgen-t1_3a_6
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-WPsem-wp
ref	0	trm_fun	#coq-LibSepReference-trm_fun
ref	0	x	#coq-WPgen-x_3a_5
ref	0	t₁	#coq-WPgen-t1_3a_6
ref	0	Q	#coq-WPgen-Q_3a_7
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	wp_seq	coq-WPgen-wp_seq
def	0	t₁	coq-WPgen-t1_3a_10
def	0	t₂	coq-WPgen-t2_3a_11
def	0	Q	coq-WPgen-Q_3a_12
ref	0	wp	#coq-WPsem-wp
ref	0	t₁	#coq-WPgen-t1_3a_10
def	0	v	coq-WPgen-v_3a_13
ref	0	wp	#coq-WPsem-wp
ref	0	t₂	#coq-WPgen-t2_3a_11
ref	0	Q	#coq-WPgen-Q_3a_12
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-WPsem-wp
ref	0	trm_seq	#coq-LibSepReference-trm_seq
ref	0	t₁	#coq-WPgen-t1_3a_10
ref	0	t₂	#coq-WPgen-t2_3a_11
ref	0	Q	#coq-WPgen-Q_3a_12
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	wp_let	coq-WPgen-wp_let
def	0	x	coq-WPgen-x_3a_16
def	0	t₁	coq-WPgen-t1_3a_17
def	0	t₂	coq-WPgen-t2_3a_18
def	0	Q	coq-WPgen-Q_3a_19
ref	0	wp	#coq-WPsem-wp
ref	0	t₁	#coq-WPgen-t1_3a_17
def	0	v	coq-WPgen-v_3a_20
ref	0	wp	#coq-WPsem-wp
ref	0	subst	#coq-LibSepReference-subst
ref	0	x	#coq-WPgen-x_3a_16
ref	0	v	#coq-WPgen-v_3a_20
ref	0	t₂	#coq-WPgen-t2_3a_18
ref	0	Q	#coq-WPgen-Q_3a_19
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-WPsem-wp
ref	0	trm_let	#coq-LibSepReference-trm_let
ref	0	x	#coq-WPgen-x_3a_16
ref	0	t₁	#coq-WPgen-t1_3a_17
ref	0	t₂	#coq-WPgen-t2_3a_18
ref	0	Q	#coq-WPgen-Q_3a_19
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	wp_var	coq-WPgen-wp_var
def	0	x	coq-WPgen-x_3a_23
def	0	Q	coq-WPgen-Q_3a_24
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-WPsem-wp
ref	0	trm_var	#coq-LibSepReference-trm_var
ref	0	x	#coq-WPgen-x_3a_23
ref	0	Q	#coq-WPgen-Q_3a_24
ref	0	hpure_inv	#coq-LibSepReference-SepSimplArgs_2e_hpure_inv
def	0	triple_var	coq-WPgen-triple_var
def	0	x	coq-WPgen-x_3a_25
def	0	H	coq-WPgen-H_3a_26
def	0	Q	coq-WPgen-Q_3a_27
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	trm_var	#coq-LibSepReference-trm_var
ref	0	x	#coq-WPgen-x_3a_25
ref	0	H	#coq-WPgen-H_3a_26
ref	0	Q	#coq-WPgen-Q_3a_27
def	0	triple_var'	coq-WPgen-triple_var_27_
def	0	x	coq-WPgen-x_3a_28
def	0	Q	coq-WPgen-Q_3a_29
ref	0	triple	#coq-LibSepReference-triple
ref	0	trm_var	#coq-LibSepReference-trm_var
ref	0	x	#coq-WPgen-x_3a_28
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	Q	#coq-WPgen-Q_3a_29
ref	0	wp_equiv	#coq-WPsem-wp_equiv
ref	0	wp_var	#coq-WPgen-wp_var
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	wp_if	coq-WPgen-wp_if
def	0	b	coq-WPgen-b_3a_30
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
def	0	t₁	coq-WPgen-t1_3a_31
def	0	t₂	coq-WPgen-t2_3a_32
def	0	Q	coq-WPgen-Q_3a_33
ref	0	(	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	b	#coq-WPgen-b_3a_30
ref	0	wp	#coq-WPsem-wp
ref	0	t₁	#coq-WPgen-t1_3a_31
ref	0	Q	#coq-WPgen-Q_3a_33
ref	0	wp	#coq-WPsem-wp
ref	0	t₂	#coq-WPgen-t2_3a_32
ref	0	Q	#coq-WPgen-Q_3a_33
ref	1	)	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-WPsem-wp
ref	0	trm_if	#coq-LibSepReference-trm_if
ref	0	val_bool	#coq-LibSepReference-val_bool
ref	0	b	#coq-WPgen-b_3a_30
ref	0	t₁	#coq-WPgen-t1_3a_31
ref	0	t₂	#coq-WPgen-t2_3a_32
ref	0	Q	#coq-WPgen-Q_3a_33
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	ctx	coq-WPgen-ctx
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	var	#coq-LibSepVar-var
ref	0	*	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	val	#coq-LibSepReference-val
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	lookup	coq-WPgen-lookup
def	0	x	coq-WPgen-x_3a_36
ref	0	var	#coq-LibSepVar-var
def	0	E	coq-WPgen-E_3a_37
ref	0	ctx	#coq-WPgen-ctx
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	val	#coq-LibSepReference-val
ref	0	E	#coq-WPgen-E_3a_37
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	var_eq	#coq-LibSepVar-var_eq
ref	0	x	#coq-WPgen-x_3a_36
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	lookup	@WPgen
ref	0	x	#coq-WPgen-x_3a_36
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	rem	coq-WPgen-rem
def	0	x	coq-WPgen-x_3a_40
ref	0	var	#coq-LibSepVar-var
def	0	E	coq-WPgen-E_3a_41
ref	0	ctx	#coq-WPgen-ctx
ref	0	ctx	#coq-WPgen-ctx
ref	0	E	#coq-WPgen-E_3a_41
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
def	0	E₁'	coq-WPgen-E1_27__3a_44
ref	0	rem	@WPgen
ref	0	x	#coq-WPgen-x_3a_40
ref	0	var_eq	#coq-LibSepVar-var_eq
ref	0	x	#coq-WPgen-x_3a_40
ref	0	E₁'	#coq-WPgen-E1_27__3a_44
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	E₁'	#coq-WPgen-E1_27__3a_44
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
def	0	isubst	coq-WPgen-isubst
def	0	E	coq-WPgen-E_3a_45
ref	0	ctx	#coq-WPgen-ctx
def	0	t	coq-WPgen-t_3a_46
ref	0	trm	#coq-LibSepReference-trm
ref	0	trm	#coq-LibSepReference-trm
ref	0	t	#coq-WPgen-t_3a_46
ref	0	trm_val	#coq-LibSepReference-trm_val
ref	0	trm_var	#coq-LibSepReference-trm_var
ref	0	lookup	#coq-WPgen-lookup
ref	0	E	#coq-WPgen-E_3a_45
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	t	#coq-WPgen-t_3a_46
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	trm_fun	#coq-LibSepReference-trm_fun
ref	0	trm_fun	#coq-LibSepReference-trm_fun
ref	0	isubst	@WPgen
ref	0	rem	#coq-WPgen-rem
ref	0	E	#coq-WPgen-E_3a_45
ref	0	trm_fix	#coq-LibSepReference-trm_fix
ref	0	trm_fix	#coq-LibSepReference-trm_fix
ref	0	isubst	@WPgen
ref	0	rem	#coq-WPgen-rem
ref	0	rem	#coq-WPgen-rem
ref	0	E	#coq-WPgen-E_3a_45
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	isubst	@WPgen
ref	0	E	#coq-WPgen-E_3a_45
ref	0	isubst	@WPgen
ref	0	E	#coq-WPgen-E_3a_45
ref	0	trm_seq	#coq-LibSepReference-trm_seq
ref	0	trm_seq	#coq-LibSepReference-trm_seq
ref	0	isubst	@WPgen
ref	0	E	#coq-WPgen-E_3a_45
ref	0	isubst	@WPgen
ref	0	E	#coq-WPgen-E_3a_45
ref	0	trm_let	#coq-LibSepReference-trm_let
ref	0	trm_let	#coq-LibSepReference-trm_let
ref	0	isubst	@WPgen
ref	0	E	#coq-WPgen-E_3a_45
ref	0	isubst	@WPgen
ref	0	rem	#coq-WPgen-rem
ref	0	E	#coq-WPgen-E_3a_45
ref	0	trm_if	#coq-LibSepReference-trm_if
ref	0	trm_if	#coq-LibSepReference-trm_if
ref	0	isubst	@WPgen
ref	0	E	#coq-WPgen-E_3a_45
ref	0	isubst	@WPgen
ref	0	E	#coq-WPgen-E_3a_45
ref	0	isubst	@WPgen
ref	0	E	#coq-WPgen-E_3a_45
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	WpgenExec1	coq-WPgen-WpgenExec1
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	wpgen	coq-WPgen-WpgenExec1_2e_wpgen
def	0	E	coq-WPgen-E_3a_49
ref	0	ctx	#coq-WPgen-ctx
def	0	t	coq-WPgen-t_3a_50
ref	0	trm	#coq-LibSepReference-trm
def	0	Q	coq-WPgen-Q_3a_51
ref	0	val	#coq-LibSepReference-val
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	t	#coq-WPgen-t_3a_50
ref	0	trm_val	#coq-LibSepReference-trm_val
ref	0	Q	#coq-WPgen-Q_3a_51
ref	0	trm_fun	#coq-LibSepReference-trm_fun
ref	0	Q	#coq-WPgen-Q_3a_51
ref	0	val_fun	#coq-LibSepReference-val_fun
ref	0	isubst	#coq-WPgen-isubst
ref	0	rem	#coq-WPgen-rem
ref	0	E	#coq-WPgen-E_3a_49
ref	0	trm_fix	#coq-LibSepReference-trm_fix
ref	0	Q	#coq-WPgen-Q_3a_51
ref	0	val_fix	#coq-LibSepReference-val_fix
ref	0	isubst	#coq-WPgen-isubst
ref	0	rem	#coq-WPgen-rem
ref	0	rem	#coq-WPgen-rem
ref	0	E	#coq-WPgen-E_3a_49
ref	0	trm_seq	#coq-LibSepReference-trm_seq
ref	0	wpgen	@WPgen
ref	0	E	#coq-WPgen-E_3a_49
def	0	v	coq-WPgen-v_3a_54
ref	0	wpgen	@WPgen
ref	0	E	#coq-WPgen-E_3a_49
ref	0	Q	#coq-WPgen-Q_3a_51
ref	0	trm_let	#coq-LibSepReference-trm_let
ref	0	wpgen	@WPgen
ref	0	E	#coq-WPgen-E_3a_49
def	0	v	coq-WPgen-v_3a_55
ref	0	wpgen	@WPgen
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	v	#coq-WPgen-v_3a_55
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	E	#coq-WPgen-E_3a_49
ref	0	Q	#coq-WPgen-Q_3a_51
ref	0	trm_var	#coq-LibSepReference-trm_var
ref	0	lookup	#coq-WPgen-lookup
ref	0	E	#coq-WPgen-E_3a_49
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	Q	#coq-WPgen-Q_3a_51
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	H	coq-WPgen-H_3a_56
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	H	#coq-WPgen-H_3a_56
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	triple	#coq-LibSepReference-triple
ref	0	isubst	#coq-WPgen-isubst
ref	0	E	#coq-WPgen-E_3a_49
ref	0	t	#coq-WPgen-t_3a_50
ref	0	H	#coq-WPgen-H_3a_56
ref	0	Q	#coq-WPgen-Q_3a_51
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	trm_if	#coq-LibSepReference-trm_if
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	(	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	b	coq-WPgen-b_3a_57
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
ref	0	),	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	trm_val	#coq-LibSepReference-trm_val
ref	0	val_bool	#coq-LibSepReference-val_bool
ref	0	b	#coq-WPgen-b_3a_57
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	b	#coq-WPgen-b_3a_57
ref	0	wpgen	@WPgen
ref	0	E	#coq-WPgen-E_3a_49
ref	0	Q	#coq-WPgen-Q_3a_51
ref	0	wpgen	@WPgen
ref	0	E	#coq-WPgen-E_3a_49
ref	0	Q	#coq-WPgen-Q_3a_51
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
def	0	wpgen_sound	coq-WPgen-WpgenExec1_2e_wpgen_sound
def	0	E	coq-WPgen-E_3a_58
def	0	t	coq-WPgen-t_3a_59
def	0	Q	coq-WPgen-Q_3a_60
ref	0	wpgen	#coq-WPgen-WpgenExec1_2e_wpgen
ref	0	E	#coq-WPgen-E_3a_58
ref	0	t	#coq-WPgen-t_3a_59
ref	0	Q	#coq-WPgen-Q_3a_60
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-WPsem-wp
ref	0	isubst	#coq-WPgen-isubst
ref	0	E	#coq-WPgen-E_3a_58
ref	0	t	#coq-WPgen-t_3a_59
ref	0	Q	#coq-WPgen-Q_3a_60
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
def	0	triple_app_fun	coq-WPgen-WpgenExec1_2e_triple_app_fun
def	0	x	coq-WPgen-x_3a_63
def	0	v₁	coq-WPgen-v1_3a_64
def	0	v₂	coq-WPgen-v2_3a_65
def	0	t₁	coq-WPgen-t1_3a_66
def	0	H	coq-WPgen-H_3a_67
def	0	Q	coq-WPgen-Q_3a_68
ref	0	v₁	#coq-WPgen-v1_3a_64
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_fun	#coq-LibSepReference-val_fun
ref	0	x	#coq-WPgen-x_3a_63
ref	0	t₁	#coq-WPgen-t1_3a_66
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	subst	#coq-LibSepReference-subst
ref	0	x	#coq-WPgen-x_3a_63
ref	0	v₂	#coq-WPgen-v2_3a_65
ref	0	t₁	#coq-WPgen-t1_3a_66
ref	0	H	#coq-WPgen-H_3a_67
ref	0	Q	#coq-WPgen-Q_3a_68
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	v₁	#coq-WPgen-v1_3a_64
ref	0	v₂	#coq-WPgen-v2_3a_65
ref	0	H	#coq-WPgen-H_3a_67
ref	0	Q	#coq-WPgen-Q_3a_68
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
def	0	triple_app_fun_from_wpgen	coq-WPgen-WpgenExec1_2e_triple_app_fun_from_wpgen
def	0	v₁	coq-WPgen-v1_3a_71
def	0	v₂	coq-WPgen-v2_3a_72
def	0	x	coq-WPgen-x_3a_73
def	0	t₁	coq-WPgen-t1_3a_74
def	0	H	coq-WPgen-H_3a_75
def	0	Q	coq-WPgen-Q_3a_76
ref	0	v₁	#coq-WPgen-v1_3a_71
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_fun	#coq-LibSepReference-val_fun
ref	0	x	#coq-WPgen-x_3a_73
ref	0	t₁	#coq-WPgen-t1_3a_74
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-WPgen-H_3a_75
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wpgen	#coq-WPgen-WpgenExec1_2e_wpgen
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	x	#coq-WPgen-x_3a_73
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	v₂	#coq-WPgen-v2_3a_72
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	t₁	#coq-WPgen-t1_3a_74
ref	0	Q	#coq-WPgen-Q_3a_76
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	v₁	#coq-WPgen-v1_3a_71
ref	0	v₂	#coq-WPgen-v2_3a_72
ref	0	H	#coq-WPgen-H_3a_75
ref	0	Q	#coq-WPgen-Q_3a_76
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
ref	0	ExamplePrograms	#coq-Rules-ExamplePrograms
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
def	0	triple_incr	coq-WPgen-WpgenExec1_2e_triple_incr
def	0	p	coq-WPgen-p_3a_79
ref	0	loc	#coq-LibSepReference-loc
def	0	n	coq-WPgen-n_3a_80
ref	0	triple	#coq-LibSepReference-triple
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	incr	#coq-Rules-ExamplePrograms_2e_incr
ref	0	p	#coq-WPgen-p_3a_79
ref	0	p	#coq-WPgen-p_3a_79
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-WPgen-n_3a_80
ref	0	p	#coq-WPgen-p_3a_79
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	(	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-WPgen-n_3a_80
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	)	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	triple_app_fun_from_wpgen	#coq-WPgen-WpgenExec1_2e_triple_app_fun_from_wpgen
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
def	0	wpgen_conseq	coq-WPgen-WpgenExec1_2e_wpgen_conseq
def	0	t	coq-WPgen-t_3a_81
def	0	E	coq-WPgen-E_3a_82
def	0	Q₁	coq-WPgen-Q1_3a_83
def	0	Q₂	coq-WPgen-Q2_3a_84
ref	0	Q₁	#coq-WPgen-Q1_3a_83
ref	0	===>	#coq-LibSepReference-9351a4f098e275023c32e0091e608189
ref	0	Q₂	#coq-WPgen-Q2_3a_84
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	wpgen	#coq-WPgen-WpgenExec1_2e_wpgen
ref	0	E	#coq-WPgen-E_3a_82
ref	0	t	#coq-WPgen-t_3a_81
ref	0	Q₁	#coq-WPgen-Q1_3a_83
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wpgen	#coq-WPgen-WpgenExec1_2e_wpgen
ref	0	E	#coq-WPgen-E_3a_82
ref	0	t	#coq-WPgen-t_3a_81
ref	0	Q₂	#coq-WPgen-Q2_3a_84
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
def	0	wpgen_frame	coq-WPgen-WpgenExec1_2e_wpgen_frame
def	0	t	coq-WPgen-t_3a_85
def	0	E	coq-WPgen-E_3a_86
def	0	H	coq-WPgen-H_3a_87
def	0	Q	coq-WPgen-Q_3a_88
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	wpgen	#coq-WPgen-WpgenExec1_2e_wpgen
ref	0	E	#coq-WPgen-E_3a_86
ref	0	t	#coq-WPgen-t_3a_85
ref	0	Q	#coq-WPgen-Q_3a_88
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H	#coq-WPgen-H_3a_87
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wpgen	#coq-WPgen-WpgenExec1_2e_wpgen
ref	0	E	#coq-WPgen-E_3a_86
ref	0	t	#coq-WPgen-t_3a_85
ref	0	Q	#coq-WPgen-Q_3a_88
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	H	#coq-WPgen-H_3a_87
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
ref	0	WpgenExec1	#coq-WPgen-WpgenExec1
"#

/-- Links of the Coq block `(links := 22)`. -/
def b22 : String := r#"
def	0	formula	coq-WPgen-formula
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	val	#coq-LibSepReference-val
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	)->	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
"#

/-- Links of the Coq block `(links := 23)`. -/
def b23 : String := r#"
def	0	wpgen_seq	coq-WPgen-wpgen_seq
def	0	F₁	coq-WPgen-F1_3a_89
def	0	F₂	coq-WPgen-F2_3a_90
ref	0	formula	#coq-WPgen-formula
ref	0	formula	#coq-WPgen-formula
def	0	Q	coq-WPgen-Q_3a_91
ref	0	F₁	#coq-WPgen-F1_3a_89
def	0	v	coq-WPgen-v_3a_92
ref	0	F₂	#coq-WPgen-F2_3a_90
ref	0	Q	#coq-WPgen-Q_3a_91
"#

/-- Links of the Coq block `(links := 24)`. -/
def b24 : String := r#"
def	0	"	coq-WPgen-5e1c6eec1a5d39cff38db256f6c459cd
ref	0	wpgen_seq	#coq-WPgen-wpgen_seq
"#

/-- Links of the Coq block `(links := 25)`. -/
def b25 : String := r#"
def	0	wpgen_val	coq-WPgen-wpgen_val
def	0	v	coq-WPgen-v_3a_93
ref	0	val	#coq-LibSepReference-val
ref	0	formula	#coq-WPgen-formula
def	0	Q	coq-WPgen-Q_3a_94
ref	0	Q	#coq-WPgen-Q_3a_94
ref	0	v	#coq-WPgen-v_3a_93
def	0	wpgen_let	coq-WPgen-wpgen_let
def	0	F₁	coq-WPgen-F1_3a_95
ref	0	formula	#coq-WPgen-formula
def	0	F2of	coq-WPgen-F2of_3a_96
ref	0	val	#coq-LibSepReference-val
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	formula	#coq-WPgen-formula
ref	0	formula	#coq-WPgen-formula
def	0	Q	coq-WPgen-Q_3a_97
ref	0	F₁	#coq-WPgen-F1_3a_95
def	0	v	coq-WPgen-v_3a_98
ref	0	F2of	#coq-WPgen-F2of_3a_96
ref	0	v	#coq-WPgen-v_3a_98
ref	0	Q	#coq-WPgen-Q_3a_97
def	0	wpgen_if	coq-WPgen-wpgen_if
def	0	t	coq-WPgen-t_3a_99
ref	0	trm	#coq-LibSepReference-trm
def	0	F₁	coq-WPgen-F1_3a_100
def	0	F₂	coq-WPgen-F2_3a_101
ref	0	formula	#coq-WPgen-formula
ref	0	formula	#coq-WPgen-formula
def	0	Q	coq-WPgen-Q_3a_102
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	(	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	b	coq-WPgen-b_3a_103
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
ref	0	),	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	t	#coq-WPgen-t_3a_99
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	trm_val	#coq-LibSepReference-trm_val
ref	0	val_bool	#coq-LibSepReference-val_bool
ref	0	b	#coq-WPgen-b_3a_103
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	b	#coq-WPgen-b_3a_103
ref	0	F₁	#coq-WPgen-F1_3a_100
ref	0	Q	#coq-WPgen-Q_3a_102
ref	0	F₂	#coq-WPgen-F2_3a_101
ref	0	Q	#coq-WPgen-Q_3a_102
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
def	0	wpgen_fail	coq-WPgen-wpgen_fail
ref	0	formula	#coq-WPgen-formula
def	0	Q	coq-WPgen-Q_3a_104
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
def	0	wpgen_var	coq-WPgen-wpgen_var
def	0	E	coq-WPgen-E_3a_105
ref	0	ctx	#coq-WPgen-ctx
def	0	x	coq-WPgen-x_3a_106
ref	0	var	#coq-LibSepVar-var
ref	0	formula	#coq-WPgen-formula
ref	0	lookup	#coq-WPgen-lookup
ref	0	x	#coq-WPgen-x_3a_106
ref	0	E	#coq-WPgen-E_3a_105
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	wpgen_fail	#coq-WPgen-wpgen_fail
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	wpgen_val	#coq-WPgen-wpgen_val
def	0	wpgen_app	coq-WPgen-wpgen_app
def	0	t	coq-WPgen-t_3a_107
ref	0	trm	#coq-LibSepReference-trm
ref	0	formula	#coq-WPgen-formula
def	0	Q	coq-WPgen-Q_3a_108
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	H	coq-WPgen-H_3a_109
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	H	#coq-WPgen-H_3a_109
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-WPgen-t_3a_107
ref	0	H	#coq-WPgen-H_3a_109
ref	0	Q	#coq-WPgen-Q_3a_108
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
"#

/-- Links of the Coq block `(links := 26)`. -/
def b26 : String := r#"
def	0	WpgenExec2	coq-WPgen-WpgenExec2
def	0	wpgen	coq-WPgen-WpgenExec2_2e_wpgen
def	0	E	coq-WPgen-E_3a_110
ref	0	ctx	#coq-WPgen-ctx
def	0	t	coq-WPgen-t_3a_111
ref	0	trm	#coq-LibSepReference-trm
ref	0	formula	#coq-WPgen-formula
ref	0	t	#coq-WPgen-t_3a_111
ref	0	trm_val	#coq-LibSepReference-trm_val
ref	0	wpgen_val	#coq-WPgen-wpgen_val
ref	0	trm_var	#coq-LibSepReference-trm_var
ref	0	wpgen_var	#coq-WPgen-wpgen_var
ref	0	E	#coq-WPgen-E_3a_110
ref	0	trm_fun	#coq-LibSepReference-trm_fun
ref	0	wpgen_val	#coq-WPgen-wpgen_val
ref	0	val_fun	#coq-LibSepReference-val_fun
ref	0	isubst	#coq-WPgen-isubst
ref	0	rem	#coq-WPgen-rem
ref	0	E	#coq-WPgen-E_3a_110
ref	0	trm_fix	#coq-LibSepReference-trm_fix
ref	0	wpgen_val	#coq-WPgen-wpgen_val
ref	0	val_fix	#coq-LibSepReference-val_fix
ref	0	isubst	#coq-WPgen-isubst
ref	0	rem	#coq-WPgen-rem
ref	0	rem	#coq-WPgen-rem
ref	0	E	#coq-WPgen-E_3a_110
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	wpgen_app	#coq-WPgen-wpgen_app
ref	0	isubst	#coq-WPgen-isubst
ref	0	E	#coq-WPgen-E_3a_110
ref	0	t	#coq-WPgen-t_3a_111
ref	0	trm_seq	#coq-LibSepReference-trm_seq
ref	0	wpgen_seq	#coq-WPgen-wpgen_seq
ref	0	wpgen	@WPgen
ref	0	E	#coq-WPgen-E_3a_110
ref	0	wpgen	@WPgen
ref	0	E	#coq-WPgen-E_3a_110
ref	0	trm_let	#coq-LibSepReference-trm_let
ref	0	wpgen_let	#coq-WPgen-wpgen_let
ref	0	wpgen	@WPgen
ref	0	E	#coq-WPgen-E_3a_110
def	0	v	coq-WPgen-v_3a_114
ref	0	wpgen	@WPgen
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	v	#coq-WPgen-v_3a_114
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	E	#coq-WPgen-E_3a_110
ref	0	trm_if	#coq-LibSepReference-trm_if
ref	0	wpgen_if	#coq-WPgen-wpgen_if
ref	0	isubst	#coq-WPgen-isubst
ref	0	E	#coq-WPgen-E_3a_110
ref	0	wpgen	@WPgen
ref	0	E	#coq-WPgen-E_3a_110
ref	0	wpgen	@WPgen
ref	0	E	#coq-WPgen-E_3a_110
ref	0	WpgenExec2	#coq-WPgen-WpgenExec2
"#

/-- Links of the Coq block `(links := 27)`. -/
def b27 : String := r#"
def	0	"	coq-WPgen-_3a__3a_wpgen_scope_3a__27_Val_27__x
ref	0	wpgen_val	#coq-WPgen-wpgen_val
def	0	"	coq-WPgen-252a34405ffc90be6d32ca8423964279
ref	0	wpgen_let	#coq-WPgen-wpgen_let
def	0	x	coq-WPgen-x_3a_115
def	2	"	coq-WPgen-_3a__3a_wpgen_scope_3a__27_If__27__x__27_Then_27__x__27_Else_27__x
ref	0	wpgen_if	#coq-WPgen-wpgen_if
def	0	"	coq-WPgen-_3a__3a_wpgen_scope_3a__27_Fail_27_
ref	0	wpgen_fail	#coq-WPgen-wpgen_fail
"#

/-- Links of the Coq block `(links := 28)`. -/
def b28 : String := r#"
def	0	"	coq-WPgen-_3a__3a_wpgen_scope_3a__27_App_27__x_x
ref	0	wpgen_app	#coq-WPgen-wpgen_app
ref	0	trm_app	#coq-LibSepReference-trm_app
def	0	"	coq-WPgen-_3a__3a_wpgen_scope_3a__27_App_27__x_x_x
ref	0	wpgen_app	#coq-WPgen-wpgen_app
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	trm_app	#coq-LibSepReference-trm_app
"#

/-- Links of the Coq block `(links := 29)`. -/
def b29 : String := r#"
def	0	WPgenWithNotation	coq-WPgen-WPgenWithNotation
ref	0	ExamplePrograms	#coq-Rules-ExamplePrograms
ref	0	WpgenExec2	#coq-WPgen-WpgenExec2
"#

/-- Links of the Coq block `(links := 30)`. -/
def b30 : String := r#"
def	0	triple_app_fun_from_wpgen	coq-WPgen-WPgenWithNotation_2e_triple_app_fun_from_wpgen
def	0	v₁	coq-WPgen-v1_3a_116
def	0	v₂	coq-WPgen-v2_3a_117
def	0	x	coq-WPgen-x_3a_118
def	0	t₁	coq-WPgen-t1_3a_119
def	0	H	coq-WPgen-H_3a_120
def	0	Q	coq-WPgen-Q_3a_121
ref	0	v₁	#coq-WPgen-v1_3a_116
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_fun	#coq-LibSepReference-val_fun
ref	0	x	#coq-WPgen-x_3a_118
ref	0	t₁	#coq-WPgen-t1_3a_119
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-WPgen-H_3a_120
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wpgen	#coq-WPgen-WpgenExec2_2e_wpgen
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	x	#coq-WPgen-x_3a_118
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	v₂	#coq-WPgen-v2_3a_117
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	t₁	#coq-WPgen-t1_3a_119
ref	0	Q	#coq-WPgen-Q_3a_121
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	v₁	#coq-WPgen-v1_3a_116
ref	0	v₂	#coq-WPgen-v2_3a_117
ref	0	H	#coq-WPgen-H_3a_120
ref	0	Q	#coq-WPgen-Q_3a_121
"#

/-- Links of the Coq block `(links := 31)`. -/
def b31 : String := r#"
def	0	triple_incr	coq-WPgen-WPgenWithNotation_2e_triple_incr
def	0	p	coq-WPgen-p_3a_124
ref	0	loc	#coq-LibSepReference-loc
def	0	n	coq-WPgen-n_3a_125
ref	0	triple	#coq-LibSepReference-triple
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	incr	#coq-Rules-ExamplePrograms_2e_incr
ref	0	p	#coq-WPgen-p_3a_124
ref	0	p	#coq-WPgen-p_3a_124
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-WPgen-n_3a_125
ref	0	p	#coq-WPgen-p_3a_124
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	(	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-WPgen-n_3a_125
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	)	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	triple_app_fun_from_wpgen	#coq-WPgen-WPgenWithNotation_2e_triple_app_fun_from_wpgen
"#

/-- Links of the Coq block `(links := 32)`. -/
def b32 : String := r#"
ref	0	WPgenWithNotation	#coq-WPgen-WPgenWithNotation
"#

/-- Links of the Coq block `(links := 33)`. -/
def b33 : String := r#"
def	0	MkstructProp	coq-WPgen-MkstructProp
"#

/-- Links of the Coq block `(links := 34)`. -/
def b34 : String := r#"
def	0	mkstruct	coq-WPgen-MkstructProp_2e_mkstruct
ref	0	formula	#coq-WPgen-formula
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	formula	#coq-WPgen-formula
"#

/-- Links of the Coq block `(links := 35)`. -/
def b35 : String := r#"
def	0	mkstruct_frame	coq-WPgen-MkstructProp_2e_mkstruct_frame
def	0	F	coq-WPgen-F_3a_128
ref	0	formula	#coq-WPgen-formula
def	0	H	coq-WPgen-H_3a_129
def	0	Q	coq-WPgen-Q_3a_130
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	mkstruct	#coq-WPgen-MkstructProp_2e_mkstruct
ref	0	F	#coq-WPgen-F_3a_128
ref	0	Q	#coq-WPgen-Q_3a_130
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H	#coq-WPgen-H_3a_129
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	mkstruct	#coq-WPgen-MkstructProp_2e_mkstruct
ref	0	F	#coq-WPgen-F_3a_128
ref	0	Q	#coq-WPgen-Q_3a_130
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	H	#coq-WPgen-H_3a_129
def	0	mkstruct_conseq	coq-WPgen-MkstructProp_2e_mkstruct_conseq
def	0	F	coq-WPgen-F_3a_133
ref	0	formula	#coq-WPgen-formula
def	0	Q₁	coq-WPgen-Q1_3a_134
def	0	Q₂	coq-WPgen-Q2_3a_135
ref	0	Q₁	#coq-WPgen-Q1_3a_134
ref	0	===>	#coq-LibSepReference-9351a4f098e275023c32e0091e608189
ref	0	Q₂	#coq-WPgen-Q2_3a_135
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	mkstruct	#coq-WPgen-MkstructProp_2e_mkstruct
ref	0	F	#coq-WPgen-F_3a_133
ref	0	Q₁	#coq-WPgen-Q1_3a_134
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	mkstruct	#coq-WPgen-MkstructProp_2e_mkstruct
ref	0	F	#coq-WPgen-F_3a_133
ref	0	Q₂	#coq-WPgen-Q2_3a_135
"#

/-- Links of the Coq block `(links := 36)`. -/
def b36 : String := r#"
def	0	mkstruct_erase	coq-WPgen-MkstructProp_2e_mkstruct_erase
def	0	F	coq-WPgen-F_3a_138
ref	0	formula	#coq-WPgen-formula
def	0	Q	coq-WPgen-Q_3a_139
ref	0	F	#coq-WPgen-F_3a_138
ref	0	Q	#coq-WPgen-Q_3a_139
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	mkstruct	#coq-WPgen-MkstructProp_2e_mkstruct
ref	0	F	#coq-WPgen-F_3a_138
ref	0	Q	#coq-WPgen-Q_3a_139
"#

/-- Links of the Coq block `(links := 37)`. -/
def b37 : String := r#"
def	0	mkstruct_monotone	coq-WPgen-MkstructProp_2e_mkstruct_monotone
def	0	F₁	coq-WPgen-F1_3a_142
def	0	F₂	coq-WPgen-F2_3a_143
def	0	Q	coq-WPgen-Q_3a_144
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	Q	coq-WPgen-Q_3a_145
ref	0	F₁	#coq-WPgen-F1_3a_142
ref	0	Q	#coq-WPgen-Q_3a_145
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	F₂	#coq-WPgen-F2_3a_143
ref	0	Q	#coq-WPgen-Q_3a_145
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	mkstruct	#coq-WPgen-MkstructProp_2e_mkstruct
ref	0	F₁	#coq-WPgen-F1_3a_142
ref	0	Q	#coq-WPgen-Q_3a_144
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	mkstruct	#coq-WPgen-MkstructProp_2e_mkstruct
ref	0	F₂	#coq-WPgen-F2_3a_143
ref	0	Q	#coq-WPgen-Q_3a_144
ref	0	MkstructProp	#coq-WPgen-MkstructProp
"#

/-- Links of the Coq block `(links := 38)`. -/
def b38 : String := r#"
def	0	mkstruct	coq-WPgen-mkstruct
def	0	F	coq-WPgen-F_3a_148
ref	0	formula	#coq-WPgen-formula
ref	0	formula	#coq-WPgen-formula
def	0	Q	coq-WPgen-Q_3a_149
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	Q₁	coq-WPgen-Q1_3a_150
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	F	#coq-WPgen-F_3a_148
ref	0	Q₁	#coq-WPgen-Q1_3a_150
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	Q₁	#coq-WPgen-Q1_3a_150
ref	0	\−−∗	#coq-LibSepReference-5609a52f091556b9923d5758aa61f543
ref	0	Q	#coq-WPgen-Q_3a_149
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
"#

/-- Links of the Coq block `(links := 39)`. -/
def b39 : String := r#"
def	0	mkstruct'	coq-WPgen-mkstruct_27_
def	0	F	coq-WPgen-F_3a_151
ref	0	formula	#coq-WPgen-formula
ref	0	formula	#coq-WPgen-formula
def	0	Q	coq-WPgen-Q_3a_152
ref	0	val	#coq-LibSepReference-val
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	Q₁	coq-WPgen-Q1_3a_153
def	0	H	coq-WPgen-H_3a_154
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	F	#coq-WPgen-F_3a_151
ref	0	Q₁	#coq-WPgen-Q1_3a_153
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H	#coq-WPgen-H_3a_154
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	Q₁	#coq-WPgen-Q1_3a_153
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	H	#coq-WPgen-H_3a_154
ref	0	===>	#coq-LibSepReference-9351a4f098e275023c32e0091e608189
ref	0	Q	#coq-WPgen-Q_3a_152
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
"#

/-- Links of the Coq block `(links := 40)`. -/
def b40 : String := r#"
def	0	mkstruct_frame	coq-WPgen-mkstruct_frame
def	0	F	coq-WPgen-F_3a_155
def	0	H	coq-WPgen-H_3a_156
def	0	Q	coq-WPgen-Q_3a_157
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	mkstruct	#coq-WPgen-mkstruct
ref	0	F	#coq-WPgen-F_3a_155
ref	0	Q	#coq-WPgen-Q_3a_157
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H	#coq-WPgen-H_3a_156
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	mkstruct	#coq-WPgen-mkstruct
ref	0	F	#coq-WPgen-F_3a_155
ref	0	Q	#coq-WPgen-Q_3a_157
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	H	#coq-WPgen-H_3a_156
ref	0	mkstruct	#coq-WPgen-mkstruct
def	0	mkstruct_conseq	coq-WPgen-mkstruct_conseq
def	0	F	coq-WPgen-F_3a_158
def	0	Q₁	coq-WPgen-Q1_3a_159
def	0	Q₂	coq-WPgen-Q2_3a_160
ref	0	Q₁	#coq-WPgen-Q1_3a_159
ref	0	===>	#coq-LibSepReference-9351a4f098e275023c32e0091e608189
ref	0	Q₂	#coq-WPgen-Q2_3a_160
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	mkstruct	#coq-WPgen-mkstruct
ref	0	F	#coq-WPgen-F_3a_158
ref	0	Q₁	#coq-WPgen-Q1_3a_159
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	mkstruct	#coq-WPgen-mkstruct
ref	0	F	#coq-WPgen-F_3a_158
ref	0	Q₂	#coq-WPgen-Q2_3a_160
ref	0	mkstruct	#coq-WPgen-mkstruct
def	0	mkstruct_erase	coq-WPgen-mkstruct_erase
def	0	F	coq-WPgen-F_3a_161
def	0	Q	coq-WPgen-Q_3a_162
ref	0	F	#coq-WPgen-F_3a_161
ref	0	Q	#coq-WPgen-Q_3a_162
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	mkstruct	#coq-WPgen-mkstruct
ref	0	F	#coq-WPgen-F_3a_161
ref	0	Q	#coq-WPgen-Q_3a_162
ref	0	mkstruct	#coq-WPgen-mkstruct
def	0	mkstruct_monotone	coq-WPgen-mkstruct_monotone
def	0	F₁	coq-WPgen-F1_3a_163
def	0	F₂	coq-WPgen-F2_3a_164
def	0	Q	coq-WPgen-Q_3a_165
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	Q	coq-WPgen-Q_3a_166
ref	0	F₁	#coq-WPgen-F1_3a_163
ref	0	Q	#coq-WPgen-Q_3a_166
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	F₂	#coq-WPgen-F2_3a_164
ref	0	Q	#coq-WPgen-Q_3a_166
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	mkstruct	#coq-WPgen-mkstruct
ref	0	F₁	#coq-WPgen-F1_3a_163
ref	0	Q	#coq-WPgen-Q_3a_165
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	mkstruct	#coq-WPgen-mkstruct
ref	0	F₂	#coq-WPgen-F2_3a_164
ref	0	Q	#coq-WPgen-Q_3a_165
ref	0	mkstruct	#coq-WPgen-mkstruct
"#

/-- Links of the Coq block `(links := 41)`. -/
def b41 : String := r#"
def	0	wpgen	coq-WPgen-wpgen
def	0	E	coq-WPgen-E_3a_167
ref	0	ctx	#coq-WPgen-ctx
def	0	t	coq-WPgen-t_3a_168
ref	0	trm	#coq-LibSepReference-trm
ref	0	formula	#coq-WPgen-formula
ref	0	mkstruct	#coq-WPgen-mkstruct
ref	0	t	#coq-WPgen-t_3a_168
ref	0	trm_val	#coq-LibSepReference-trm_val
ref	0	wpgen_val	#coq-WPgen-wpgen_val
ref	0	trm_var	#coq-LibSepReference-trm_var
ref	0	wpgen_var	#coq-WPgen-wpgen_var
ref	0	E	#coq-WPgen-E_3a_167
ref	0	trm_fun	#coq-LibSepReference-trm_fun
ref	0	wpgen_val	#coq-WPgen-wpgen_val
ref	0	val_fun	#coq-LibSepReference-val_fun
ref	0	isubst	#coq-WPgen-isubst
ref	0	rem	#coq-WPgen-rem
ref	0	E	#coq-WPgen-E_3a_167
ref	0	trm_fix	#coq-LibSepReference-trm_fix
ref	0	wpgen_val	#coq-WPgen-wpgen_val
ref	0	val_fix	#coq-LibSepReference-val_fix
ref	0	isubst	#coq-WPgen-isubst
ref	0	rem	#coq-WPgen-rem
ref	0	rem	#coq-WPgen-rem
ref	0	E	#coq-WPgen-E_3a_167
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	wpgen_app	#coq-WPgen-wpgen_app
ref	0	isubst	#coq-WPgen-isubst
ref	0	E	#coq-WPgen-E_3a_167
ref	0	t	#coq-WPgen-t_3a_168
ref	0	trm_seq	#coq-LibSepReference-trm_seq
ref	0	wpgen_seq	#coq-WPgen-wpgen_seq
ref	0	wpgen	@WPgen
ref	0	E	#coq-WPgen-E_3a_167
ref	0	wpgen	@WPgen
ref	0	E	#coq-WPgen-E_3a_167
ref	0	trm_let	#coq-LibSepReference-trm_let
ref	0	wpgen_let	#coq-WPgen-wpgen_let
ref	0	wpgen	@WPgen
ref	0	E	#coq-WPgen-E_3a_167
def	0	v	coq-WPgen-v_3a_171
ref	0	wpgen	@WPgen
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	v	#coq-WPgen-v_3a_171
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	E	#coq-WPgen-E_3a_167
ref	0	trm_if	#coq-LibSepReference-trm_if
ref	0	wpgen_if	#coq-WPgen-wpgen_if
ref	0	isubst	#coq-WPgen-isubst
ref	0	E	#coq-WPgen-E_3a_167
ref	0	wpgen	@WPgen
ref	0	E	#coq-WPgen-E_3a_167
ref	0	wpgen	@WPgen
ref	0	E	#coq-WPgen-E_3a_167
"#

/-- Links of the Coq block `(links := 42)`. -/
def b42 : String := r#"
def	0	"	coq-WPgen-c1ee1c8b4cb553e4051fed8f18496dc8
ref	0	mkstruct	#coq-WPgen-mkstruct
"#

/-- Links of the Coq block `(links := 43)`. -/
def b43 : String := r#"
def	0	triple_app_fun_from_wpgen	coq-WPgen-triple_app_fun_from_wpgen
def	0	v₁	coq-WPgen-v1_3a_172
def	0	v₂	coq-WPgen-v2_3a_173
def	0	x	coq-WPgen-x_3a_174
def	0	t₁	coq-WPgen-t1_3a_175
def	0	H	coq-WPgen-H_3a_176
def	0	Q	coq-WPgen-Q_3a_177
ref	0	v₁	#coq-WPgen-v1_3a_172
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_fun	#coq-LibSepReference-val_fun
ref	0	x	#coq-WPgen-x_3a_174
ref	0	t₁	#coq-WPgen-t1_3a_175
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-WPgen-H_3a_176
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wpgen	#coq-WPgen-wpgen
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	x	#coq-WPgen-x_3a_174
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	v₂	#coq-WPgen-v2_3a_173
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	t₁	#coq-WPgen-t1_3a_175
ref	0	Q	#coq-WPgen-Q_3a_177
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	v₁	#coq-WPgen-v1_3a_172
ref	0	v₂	#coq-WPgen-v2_3a_173
ref	0	H	#coq-WPgen-H_3a_176
ref	0	Q	#coq-WPgen-Q_3a_177
"#

/-- Links of the Coq block `(links := 44)`. -/
def b44 : String := r#"
def	0	xstruct_lemma	coq-WPgen-xstruct_lemma
def	0	F	coq-WPgen-F_3a_180
def	0	H	coq-WPgen-H_3a_181
def	0	Q	coq-WPgen-Q_3a_182
ref	0	H	#coq-WPgen-H_3a_181
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	F	#coq-WPgen-F_3a_180
ref	0	Q	#coq-WPgen-Q_3a_182
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-WPgen-H_3a_181
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	mkstruct	#coq-WPgen-mkstruct
ref	0	F	#coq-WPgen-F_3a_180
ref	0	Q	#coq-WPgen-Q_3a_182
ref	0	mkstruct_erase	#coq-WPgen-mkstruct_erase
"#

/-- Links of the Coq block `(links := 45)`. -/
def b45 : String := r#"
def	0	xval_lemma	coq-WPgen-xval_lemma
def	0	v	coq-WPgen-v_3a_183
def	0	H	coq-WPgen-H_3a_184
def	0	Q	coq-WPgen-Q_3a_185
ref	0	H	#coq-WPgen-H_3a_184
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	Q	#coq-WPgen-Q_3a_185
ref	0	v	#coq-WPgen-v_3a_183
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-WPgen-H_3a_184
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wpgen_val	#coq-WPgen-wpgen_val
ref	0	v	#coq-WPgen-v_3a_183
ref	0	Q	#coq-WPgen-Q_3a_185
"#

/-- Links of the Coq block `(links := 46)`. -/
def b46 : String := r#"
def	0	xlet_lemma	coq-WPgen-xlet_lemma
def	0	H	coq-WPgen-H_3a_186
def	0	F₁	coq-WPgen-F1_3a_187
def	0	F2of	coq-WPgen-F2of_3a_188
def	0	Q	coq-WPgen-Q_3a_189
ref	0	H	#coq-WPgen-H_3a_186
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	F₁	#coq-WPgen-F1_3a_187
def	0	v	coq-WPgen-v_3a_190
ref	0	F2of	#coq-WPgen-F2of_3a_188
ref	0	v	#coq-WPgen-v_3a_190
ref	0	Q	#coq-WPgen-Q_3a_189
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-WPgen-H_3a_186
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wpgen_let	#coq-WPgen-wpgen_let
ref	0	F₁	#coq-WPgen-F1_3a_187
ref	0	F2of	#coq-WPgen-F2of_3a_188
ref	0	Q	#coq-WPgen-Q_3a_189
"#

/-- Links of the Coq block `(links := 47)`. -/
def b47 : String := r#"
def	0	xseq_lemma	coq-WPgen-xseq_lemma
def	0	H	coq-WPgen-H_3a_191
def	0	F₁	coq-WPgen-F1_3a_192
def	0	F₂	coq-WPgen-F2_3a_193
def	0	Q	coq-WPgen-Q_3a_194
ref	0	H	#coq-WPgen-H_3a_191
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	F₁	#coq-WPgen-F1_3a_192
def	0	v	coq-WPgen-v_3a_195
ref	0	F₂	#coq-WPgen-F2_3a_193
ref	0	Q	#coq-WPgen-Q_3a_194
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-WPgen-H_3a_191
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wpgen_seq	#coq-WPgen-wpgen_seq
ref	0	F₁	#coq-WPgen-F1_3a_192
ref	0	F₂	#coq-WPgen-F2_3a_193
ref	0	Q	#coq-WPgen-Q_3a_194
"#

/-- Links of the Coq block `(links := 48)`. -/
def b48 : String := r#"
def	0	xapp_lemma	coq-WPgen-xapp_lemma
def	0	t	coq-WPgen-t_3a_196
def	0	Q₁	coq-WPgen-Q1_3a_197
def	0	H₁	coq-WPgen-H1_3a_198
def	0	H₂	coq-WPgen-H2_3a_199
def	0	H	coq-WPgen-H_3a_200
def	0	Q	coq-WPgen-Q_3a_201
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-WPgen-t_3a_196
ref	0	H₁	#coq-WPgen-H1_3a_198
ref	0	Q₁	#coq-WPgen-Q1_3a_197
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-WPgen-H_3a_200
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₁	#coq-WPgen-H1_3a_198
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₂	#coq-WPgen-H2_3a_199
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q₁	#coq-WPgen-Q1_3a_197
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	H₂	#coq-WPgen-H2_3a_199
ref	0	===>	#coq-LibSepReference-9351a4f098e275023c32e0091e608189
ref	0	Q	#coq-WPgen-Q_3a_201
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-WPgen-H_3a_200
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wpgen_app	#coq-WPgen-wpgen_app
ref	0	t	#coq-WPgen-t_3a_196
ref	0	Q	#coq-WPgen-Q_3a_201
ref	0	wpgen_app	#coq-WPgen-wpgen_app
ref	0	triple_conseq_frame	#coq-WPsem-triple_conseq_frame
"#

/-- Links of the Coq block `(links := 49)`. -/
def b49 : String := r#"
def	0	xwp_lemma	coq-WPgen-xwp_lemma
def	0	v₁	coq-WPgen-v1_3a_202
def	0	v₂	coq-WPgen-v2_3a_203
def	0	x	coq-WPgen-x_3a_204
def	0	t₁	coq-WPgen-t1_3a_205
def	0	H	coq-WPgen-H_3a_206
def	0	Q	coq-WPgen-Q_3a_207
ref	0	v₁	#coq-WPgen-v1_3a_202
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_fun	#coq-LibSepReference-val_fun
ref	0	x	#coq-WPgen-x_3a_204
ref	0	t₁	#coq-WPgen-t1_3a_205
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-WPgen-H_3a_206
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wpgen	#coq-WPgen-wpgen
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	x	#coq-WPgen-x_3a_204
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	v₂	#coq-WPgen-v2_3a_203
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	t₁	#coq-WPgen-t1_3a_205
ref	0	Q	#coq-WPgen-Q_3a_207
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	v₁	#coq-WPgen-v1_3a_202
ref	0	v₂	#coq-WPgen-v2_3a_203
ref	0	H	#coq-WPgen-H_3a_206
ref	0	Q	#coq-WPgen-Q_3a_207
ref	0	triple_app_fun_from_wpgen	#coq-WPgen-triple_app_fun_from_wpgen
"#

/-- Links of the Coq block `(links := 50)`. -/
def b50 : String := r#"
def	0	ProofsWithXlemmas	coq-WPgen-ProofsWithXlemmas
ref	0	ExamplePrograms	#coq-Rules-ExamplePrograms
def	0	triple_incr	coq-WPgen-ProofsWithXlemmas_2e_triple_incr
def	0	p	coq-WPgen-p_3a_208
ref	0	loc	#coq-LibSepReference-loc
def	0	n	coq-WPgen-n_3a_209
ref	0	triple	#coq-LibSepReference-triple
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	incr	#coq-Rules-ExamplePrograms_2e_incr
ref	0	p	#coq-WPgen-p_3a_208
ref	0	p	#coq-WPgen-p_3a_208
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-WPgen-n_3a_209
ref	0	p	#coq-WPgen-p_3a_208
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	(	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-WPgen-n_3a_209
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	)	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	xwp_lemma	#coq-WPgen-xwp_lemma
ref	0	xstruct_lemma	#coq-WPgen-xstruct_lemma
ref	0	xlet_lemma	#coq-WPgen-xlet_lemma
ref	0	xstruct_lemma	#coq-WPgen-xstruct_lemma
ref	0	xapp_lemma	#coq-WPgen-xapp_lemma
ref	0	triple_get	#coq-Rules-triple_get
ref	0	xstruct_lemma	#coq-WPgen-xstruct_lemma
ref	0	xlet_lemma	#coq-WPgen-xlet_lemma
ref	0	xstruct_lemma	#coq-WPgen-xstruct_lemma
ref	0	xapp_lemma	#coq-WPgen-xapp_lemma
ref	0	triple_add	#coq-Rules-triple_add
ref	0	xstruct_lemma	#coq-WPgen-xstruct_lemma
ref	0	xapp_lemma	#coq-WPgen-xapp_lemma
ref	0	triple_set	#coq-Rules-triple_set
"#

/-- Links of the Coq block `(links := 51)`. -/
def b51 : String := r#"
def	0	triple_succ_using_incr_with_xlemmas	coq-WPgen-ProofsWithXlemmas_2e_triple_succ_using_incr_with_xlemmas
def	0	n	coq-WPgen-n_3a_210
ref	0	triple	#coq-LibSepReference-triple
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	succ_using_incr	#coq-Rules-ExamplePrograms_2e_succ_using_incr
ref	0	n	#coq-WPgen-n_3a_210
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
def	0	v	coq-WPgen-v_3a_211
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	v	#coq-WPgen-v_3a_211
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-WPgen-n_3a_210
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
"#

/-- Links of the Coq block `(links := 52)`. -/
def b52 : String := r#"
ref	0	ProofsWithXlemmas	#coq-WPgen-ProofsWithXlemmas
"#

/-- Links of the Coq block `(links := 53)`. -/
def b53 : String := r#"
ref	0	xstruct_lemma	#coq-WPgen-xstruct_lemma
"#

/-- Links of the Coq block `(links := 54)`. -/
def b54 : String := r#"
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	mkstruct	#coq-WPgen-mkstruct
ref	0	xval_lemma	#coq-WPgen-xval_lemma
ref	0	xlet_lemma	#coq-WPgen-xlet_lemma
ref	0	xseq_lemma	#coq-WPgen-xseq_lemma
"#

/-- Links of the Coq block `(links := 55)`. -/
def b55 : String := r#"
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	mkstruct	#coq-WPgen-mkstruct
ref	0	wpgen_seq	#coq-WPgen-wpgen_seq
ref	0	wpgen_let	#coq-WPgen-wpgen_let
ref	0	xapp_lemma	#coq-WPgen-xapp_lemma
"#

/-- Links of the Coq block `(links := 56)`. -/
def b56 : String := r#"
ref	0	xwp_lemma	#coq-WPgen-xwp_lemma
ref	0	wpgen_var	#coq-WPgen-wpgen_var
"#

/-- Links of the Coq block `(links := 57)`. -/
def b57 : String := r#"
def	0	ProofsWithXtactics	coq-WPgen-ProofsWithXtactics
ref	0	ExamplePrograms	#coq-Rules-ExamplePrograms
def	0	triple_incr	coq-WPgen-ProofsWithXtactics_2e_triple_incr
def	0	p	coq-WPgen-p_3a_212
ref	0	loc	#coq-LibSepReference-loc
def	0	n	coq-WPgen-n_3a_213
ref	0	triple	#coq-LibSepReference-triple
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	incr	#coq-Rules-ExamplePrograms_2e_incr
ref	0	p	#coq-WPgen-p_3a_212
ref	0	p	#coq-WPgen-p_3a_212
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-WPgen-n_3a_213
ref	0	p	#coq-WPgen-p_3a_212
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	(	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-WPgen-n_3a_213
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	)	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	triple_get	#coq-Rules-triple_get
ref	0	triple_add	#coq-Rules-triple_add
ref	0	triple_set	#coq-Rules-triple_set
"#

/-- Links of the Coq block `(links := 58)`. -/
def b58 : String := r#"
def	0	triple_succ_using_incr_with_xtactics	coq-WPgen-ProofsWithXtactics_2e_triple_succ_using_incr_with_xtactics
def	0	n	coq-WPgen-n_3a_214
ref	0	triple	#coq-LibSepReference-triple
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	succ_using_incr	#coq-Rules-ExamplePrograms_2e_succ_using_incr
ref	0	n	#coq-WPgen-n_3a_214
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
def	0	v	coq-WPgen-v_3a_215
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	v	#coq-WPgen-v_3a_215
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-WPgen-n_3a_214
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
"#

/-- Links of the Coq block `(links := 59)`. -/
def b59 : String := r#"
ref	0	ProofsWithXtactics	#coq-WPgen-ProofsWithXtactics
"#

/-- Links of the Coq block `(links := 60)`. -/
def b60 : String := r#"
def	0	r	coq-WPgen-r_3a_216
ref	0	val	#coq-LibSepReference-val
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	r	#coq-WPgen-r_3a_216
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	r	coq-WPgen-r_3a_218
ref	0	val	#coq-LibSepReference-val
def	0	x	coq-WPgen-x_3a_219
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	r	#coq-WPgen-r_3a_218
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
"#

/-- Links of the Coq block `(links := 61)`. -/
def b61 : String := r#"
ref	0	xapp_lemma	#coq-WPgen-xapp_lemma
"#

/-- Links of the Coq block `(links := 62)`. -/
def b62 : String := r#"
def	0	ProofsWithAdvancedXtactics	coq-WPgen-ProofsWithAdvancedXtactics
ref	0	ExamplePrograms	#coq-Rules-ExamplePrograms
"#

/-- Links of the Coq block `(links := 63)`. -/
def b63 : String := r#"
def	0	triple_incr	coq-WPgen-ProofsWithAdvancedXtactics_2e_triple_incr
def	0	p	coq-WPgen-p_3a_222
ref	0	loc	#coq-LibSepReference-loc
def	0	n	coq-WPgen-n_3a_223
ref	0	triple	#coq-LibSepReference-triple
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	incr	#coq-Rules-ExamplePrograms_2e_incr
ref	0	p	#coq-WPgen-p_3a_222
ref	0	p	#coq-WPgen-p_3a_222
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-WPgen-n_3a_223
ref	0	p	#coq-WPgen-p_3a_222
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	(	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-WPgen-n_3a_223
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	)	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
"#

/-- Links of the Coq block `(links := 64)`. -/
def b64 : String := r#"
ref	0	ProofsWithAdvancedXtactics	#coq-WPgen-ProofsWithAdvancedXtactics
"#

/-- Links of the Coq block `(links := 65)`. -/
def b65 : String := r#"
def	0	ExampleLocalFunWpgen	coq-WPgen-ExampleLocalFunWpgen
ref	0	DemoPrograms	#coq-LibSepReference-DemoPrograms
ref	0	WpgenExec2	#coq-WPgen-WpgenExec2
"#

/-- Links of the Coq block `(links := 66)`. -/
def b66 : String := r#"
def	0	incrtwice	coq-WPgen-ExampleLocalFunWpgen_2e_incrtwice
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fun	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	⇒	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	(	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	fun_	#coq-LibSepReference-18e506bfe2d719eeaa6cccd947a89ba6
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_u_27_
ref	0	u	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_u_27_
ref	0	⇒	#coq-LibSepReference-18e506bfe2d719eeaa6cccd947a89ba6
ref	0	incr	#coq-LibSepReference-DemoPrograms_2e_incr
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	p	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_p_27_
ref	0	)	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	()	#coq-LibSepReference-71337baa9b3f1f61552031a8e9cb9237
ref	0	;	#coq-LibSepReference-56accb00428c2a6753c1055752721c75
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	()	#coq-LibSepReference-71337baa9b3f1f61552031a8e9cb9237
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 67)`. -/
def b67 : String := r#"
def	0	triple_incrtwice_using_xval	coq-WPgen-ExampleLocalFunWpgen_2e_triple_incrtwice_using_xval
def	0	p	coq-WPgen-p_3a_224
ref	0	loc	#coq-LibSepReference-loc
def	0	n	coq-WPgen-n_3a_225
ref	0	triple	#coq-LibSepReference-triple
ref	0	incrtwice	#coq-WPgen-ExampleLocalFunWpgen_2e_incrtwice
ref	0	p	#coq-WPgen-p_3a_224
ref	0	p	#coq-WPgen-p_3a_224
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-WPgen-n_3a_225
ref	0	p	#coq-WPgen-p_3a_224
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	(	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-WPgen-n_3a_225
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	)	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
"#

/-- Links of the Coq block `(links := 68)`. -/
def b68 : String := r#"
def	0	xletval_lemma	coq-WPgen-ExampleLocalFunWpgen_2e_xletval_lemma
def	0	H	coq-WPgen-H_3a_226
def	0	v₁	coq-WPgen-v1_3a_227
def	0	F2of	coq-WPgen-F2of_3a_228
def	0	Q	coq-WPgen-Q_3a_229
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	x	coq-WPgen-x_3a_230
ref	0	x	#coq-WPgen-x_3a_230
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	v₁	#coq-WPgen-v1_3a_227
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-WPgen-H_3a_226
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	F2of	#coq-WPgen-F2of_3a_228
ref	0	x	#coq-WPgen-x_3a_230
ref	0	Q	#coq-WPgen-Q_3a_229
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-WPgen-H_3a_226
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wpgen_let	#coq-WPgen-wpgen_let
ref	0	mkstruct	#coq-WPgen-mkstruct
ref	0	wpgen_val	#coq-WPgen-wpgen_val
ref	0	v₁	#coq-WPgen-v1_3a_227
ref	0	F2of	#coq-WPgen-F2of_3a_228
ref	0	Q	#coq-WPgen-Q_3a_229
ref	0	xlet_lemma	#coq-WPgen-xlet_lemma
ref	0	xstruct_lemma	#coq-WPgen-xstruct_lemma
ref	0	xval_lemma	#coq-WPgen-xval_lemma
ref	0	xletval_lemma	#coq-WPgen-ExampleLocalFunWpgen_2e_xletval_lemma
def	0	triple_incrtwice_using_xletval	coq-WPgen-ExampleLocalFunWpgen_2e_triple_incrtwice_using_xletval
def	0	p	coq-WPgen-p_3a_231
ref	0	loc	#coq-LibSepReference-loc
def	0	n	coq-WPgen-n_3a_232
ref	0	triple	#coq-LibSepReference-triple
ref	0	incrtwice	#coq-WPgen-ExampleLocalFunWpgen_2e_incrtwice
ref	0	p	#coq-WPgen-p_3a_231
ref	0	p	#coq-WPgen-p_3a_231
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-WPgen-n_3a_232
ref	0	p	#coq-WPgen-p_3a_231
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	(	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-WPgen-n_3a_232
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	)	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
"#

/-- Links of the Coq block `(links := 69)`. -/
def b69 : String := r#"
ref	0	wpgen_app	#coq-WPgen-wpgen_app
"#

/-- Links of the Coq block `(links := 70)`. -/
def b70 : String := r#"
def	0	xappfun_lemma	coq-WPgen-ExampleLocalFunWpgen_2e_xappfun_lemma
def	0	t	coq-WPgen-t_3a_233
def	0	H	coq-WPgen-H_3a_234
def	0	Q	coq-WPgen-Q_3a_235
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-WPgen-t_3a_233
ref	0	H	#coq-WPgen-H_3a_234
ref	0	Q	#coq-WPgen-Q_3a_235
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-WPgen-H_3a_234
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wpgen_app	#coq-WPgen-wpgen_app
ref	0	t	#coq-WPgen-t_3a_233
ref	0	Q	#coq-WPgen-Q_3a_235
ref	0	wpgen_app	#coq-WPgen-wpgen_app
ref	0	xappfun_lemma	#coq-WPgen-ExampleLocalFunWpgen_2e_xappfun_lemma
"#

/-- Links of the Coq block `(links := 71)`. -/
def b71 : String := r#"
def	0	triple_incrtwice_using_xletva_and_xapp_fun	coq-WPgen-ExampleLocalFunWpgen_2e_triple_incrtwice_using_xletva_and_xapp_fun
def	0	p	coq-WPgen-p_3a_236
ref	0	loc	#coq-LibSepReference-loc
def	0	n	coq-WPgen-n_3a_237
ref	0	triple	#coq-LibSepReference-triple
ref	0	incrtwice	#coq-WPgen-ExampleLocalFunWpgen_2e_incrtwice
ref	0	p	#coq-WPgen-p_3a_236
ref	0	p	#coq-WPgen-p_3a_236
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-WPgen-n_3a_237
ref	0	p	#coq-WPgen-p_3a_236
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	(	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-WPgen-n_3a_237
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	)	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
"#

/-- Links of the Coq block `(links := 72)`. -/
def b72 : String := r#"
def	0	triple_incrtwice_with_assert	coq-WPgen-ExampleLocalFunWpgen_2e_triple_incrtwice_with_assert
def	0	p	coq-WPgen-p_3a_238
ref	0	loc	#coq-LibSepReference-loc
def	0	n	coq-WPgen-n_3a_239
ref	0	triple	#coq-LibSepReference-triple
ref	0	incrtwice	#coq-WPgen-ExampleLocalFunWpgen_2e_incrtwice
ref	0	p	#coq-WPgen-p_3a_238
ref	0	p	#coq-WPgen-p_3a_238
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-WPgen-n_3a_239
ref	0	p	#coq-WPgen-p_3a_238
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	(	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-WPgen-n_3a_239
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	)	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
"#

/-- Links of the Coq block `(links := 73)`. -/
def b73 : String := r#"
def	0	m	coq-WPgen-m_3a_240
ref	0	triple	#coq-LibSepReference-triple
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	()	#coq-LibSepReference-71337baa9b3f1f61552031a8e9cb9237
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	m	#coq-WPgen-m_3a_240
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	(	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	m	#coq-WPgen-m_3a_240
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	)	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
"#

/-- Links of the Coq block `(links := 74)`. -/
def b74 : String := r#"
def	0	xfun_lemma	coq-WPgen-ExampleLocalFunWpgen_2e_xfun_lemma
def	0	Sof	coq-WPgen-Sof_3a_242
ref	0	val	#coq-LibSepReference-val
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	H	coq-WPgen-H_3a_243
def	0	v₁	coq-WPgen-v1_3a_244
def	0	F2of	coq-WPgen-F2of_3a_245
def	0	Q	coq-WPgen-Q_3a_246
ref	0	Sof	#coq-WPgen-Sof_3a_242
ref	0	v₁	#coq-WPgen-v1_3a_244
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	x	coq-WPgen-x_3a_247
ref	0	Sof	#coq-WPgen-Sof_3a_242
ref	0	x	#coq-WPgen-x_3a_247
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-WPgen-H_3a_243
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	F2of	#coq-WPgen-F2of_3a_245
ref	0	x	#coq-WPgen-x_3a_247
ref	0	Q	#coq-WPgen-Q_3a_246
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-WPgen-H_3a_243
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wpgen_let	#coq-WPgen-wpgen_let
ref	0	mkstruct	#coq-WPgen-mkstruct
ref	0	wpgen_val	#coq-WPgen-wpgen_val
ref	0	v₁	#coq-WPgen-v1_3a_244
ref	0	F2of	#coq-WPgen-F2of_3a_245
ref	0	Q	#coq-WPgen-Q_3a_246
ref	0	xletval_lemma	#coq-WPgen-ExampleLocalFunWpgen_2e_xletval_lemma
ref	0	xfun_lemma	#coq-WPgen-ExampleLocalFunWpgen_2e_xfun_lemma
"#

/-- Links of the Coq block `(links := 75)`. -/
def b75 : String := r#"
def	0	triple_incrtwice_with_xfun	coq-WPgen-ExampleLocalFunWpgen_2e_triple_incrtwice_with_xfun
def	0	p	coq-WPgen-p_3a_248
ref	0	loc	#coq-LibSepReference-loc
def	0	n	coq-WPgen-n_3a_249
ref	0	triple	#coq-LibSepReference-triple
ref	0	incrtwice	#coq-WPgen-ExampleLocalFunWpgen_2e_incrtwice
ref	0	p	#coq-WPgen-p_3a_248
ref	0	p	#coq-WPgen-p_3a_248
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-WPgen-n_3a_249
ref	0	p	#coq-WPgen-p_3a_248
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	(	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-WPgen-n_3a_249
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	)	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
"#

/-- Links of the Coq block `(links := 76)`. -/
def b76 : String := r#"
def	0	f	coq-WPgen-f_3a_250
ref	0	val	#coq-LibSepReference-val
def	0	m	coq-WPgen-m_3a_251
ref	0	triple	#coq-LibSepReference-triple
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	f	#coq-WPgen-f_3a_250
ref	0	()	#coq-LibSepReference-71337baa9b3f1f61552031a8e9cb9237
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	m	#coq-WPgen-m_3a_251
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	(	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	m	#coq-WPgen-m_3a_251
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	)	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
"#

/-- Links of the Coq block `(links := 77)`. -/
def b77 : String := r#"
def	0	succtwice	coq-WPgen-ExampleLocalFunWpgen_2e_succtwice
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fun	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	⇒	#coq-LibSepReference-580b26347bf7760f2fc76a1944e0af93
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	(	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	fun_	#coq-LibSepReference-18e506bfe2d719eeaa6cccd947a89ba6
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	m	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	⇒	#coq-LibSepReference-18e506bfe2d719eeaa6cccd947a89ba6
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	m	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_m_27_
ref	0	+	#coq-LibSepReference-590da34eb63eef1c68773c655749c128
ref	0	)	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_a_27_
ref	0	a	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_a_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	n	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_n_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_a_27_
ref	0	a	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_a_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 78)`. -/
def b78 : String := r#"
def	0	triple_succtwice_using_xletval	coq-WPgen-ExampleLocalFunWpgen_2e_triple_succtwice_using_xletval
def	0	n	coq-WPgen-n_3a_254
ref	0	triple	#coq-LibSepReference-triple
ref	0	succtwice	#coq-WPgen-ExampleLocalFunWpgen_2e_succtwice
ref	0	n	#coq-WPgen-n_3a_254
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
def	0	r	coq-WPgen-r_3a_255
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-WPgen-r_3a_255
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-WPgen-n_3a_254
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
"#

/-- Links of the Coq block `(links := 79)`. -/
def b79 : String := r#"
def	0	triple_succtwice_using_xfun	coq-WPgen-ExampleLocalFunWpgen_2e_triple_succtwice_using_xfun
def	0	n	coq-WPgen-n_3a_256
ref	0	triple	#coq-LibSepReference-triple
ref	0	succtwice	#coq-WPgen-ExampleLocalFunWpgen_2e_succtwice
ref	0	n	#coq-WPgen-n_3a_256
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
def	0	r	coq-WPgen-r_3a_257
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	r	#coq-WPgen-r_3a_257
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-WPgen-n_3a_256
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
"#

/-- Links of the Coq block `(links := 80)`. -/
def b80 : String := r#"
ref	0	ExampleLocalFunWpgen	#coq-WPgen-ExampleLocalFunWpgen
"#

/-- Links of the Coq block `(links := 81)`. -/
def b81 : String := r#"
def	0	xconseq_lemma	coq-WPgen-xconseq_lemma
def	0	Q₁	coq-WPgen-Q1_3a_258
def	0	Q₂	coq-WPgen-Q2_3a_259
def	0	H	coq-WPgen-H_3a_260
def	0	F	coq-WPgen-F_3a_261
ref	0	H	#coq-WPgen-H_3a_260
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	mkstruct	#coq-WPgen-mkstruct
ref	0	F	#coq-WPgen-F_3a_261
ref	0	Q₁	#coq-WPgen-Q1_3a_258
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q₁	#coq-WPgen-Q1_3a_258
ref	0	===>	#coq-LibSepReference-9351a4f098e275023c32e0091e608189
ref	0	Q₂	#coq-WPgen-Q2_3a_259
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-WPgen-H_3a_260
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	mkstruct	#coq-WPgen-mkstruct
ref	0	F	#coq-WPgen-F_3a_261
ref	0	Q₂	#coq-WPgen-Q2_3a_259
"#

/-- Links of the Coq block `(links := 82)`. -/
def b82 : String := r#"
ref	0	xconseq_lemma	#coq-WPgen-xconseq_lemma
ref	0	xconseq_lemma	#coq-WPgen-xconseq_lemma
"#

/-- Links of the Coq block `(links := 83)`. -/
def b83 : String := r#"
def	0	xframe_lemma	coq-WPgen-xframe_lemma
def	0	H₁	coq-WPgen-H1_3a_262
def	0	H₂	coq-WPgen-H2_3a_263
def	0	H	coq-WPgen-H_3a_264
def	0	Q	coq-WPgen-Q_3a_265
def	0	Q₁	coq-WPgen-Q1_3a_266
def	0	F	coq-WPgen-F_3a_267
ref	0	H	#coq-WPgen-H_3a_264
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₁	#coq-WPgen-H1_3a_262
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₂	#coq-WPgen-H2_3a_263
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H₁	#coq-WPgen-H1_3a_262
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	mkstruct	#coq-WPgen-mkstruct
ref	0	F	#coq-WPgen-F_3a_267
ref	0	Q₁	#coq-WPgen-Q1_3a_266
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q₁	#coq-WPgen-Q1_3a_266
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	H₂	#coq-WPgen-H2_3a_263
ref	0	===>	#coq-LibSepReference-9351a4f098e275023c32e0091e608189
ref	0	Q	#coq-WPgen-Q_3a_265
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-WPgen-H_3a_264
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	mkstruct	#coq-WPgen-mkstruct
ref	0	F	#coq-WPgen-F_3a_267
ref	0	Q	#coq-WPgen-Q_3a_265
"#

/-- Links of the Coq block `(links := 84)`. -/
def b84 : String := r#"
ref	0	xframe_lemma	#coq-WPgen-xframe_lemma
ref	0	xframe_lemma	#coq-WPgen-xframe_lemma
"#

/-- Links of the Coq block `(links := 85)`. -/
def b85 : String := r#"
def	0	ProofsWithStructuralXtactics	coq-WPgen-ProofsWithStructuralXtactics
ref	0	ExamplePrograms	#coq-Rules-ExamplePrograms
def	0	triple_incr_frame	coq-WPgen-ProofsWithStructuralXtactics_2e_triple_incr_frame
def	0	p	coq-WPgen-p_3a_268
def	0	q	coq-WPgen-q_3a_269
ref	0	loc	#coq-LibSepReference-loc
def	0	n	coq-WPgen-n_3a_270
def	0	m	coq-WPgen-m_3a_271
ref	0	triple	#coq-LibSepReference-triple
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	incr	#coq-Rules-ExamplePrograms_2e_incr
ref	0	p	#coq-WPgen-p_3a_268
ref	0	p	#coq-WPgen-p_3a_268
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-WPgen-n_3a_270
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	q	#coq-WPgen-q_3a_269
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	m	#coq-WPgen-m_3a_271
ref	1	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	p	#coq-WPgen-p_3a_268
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	(	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-WPgen-n_3a_270
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	)	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	(	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	q	#coq-WPgen-q_3a_269
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	m	#coq-WPgen-m_3a_271
ref	0	)	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
"#

/-- Links of the Coq block `(links := 86)`. -/
def b86 : String := r#"
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
"#

/-- Links of the Coq block `(links := 87)`. -/
def b87 : String := r#"
ref	0	ProofsWithStructuralXtactics	#coq-WPgen-ProofsWithStructuralXtactics
"#

/-- Links of the Coq block `(links := 88)`. -/
def b88 : String := r#"
def	0	WPgenRec	coq-WPgen-WPgenRec
ref	0	val	#coq-LibSepReference-val
"#

/-- Links of the Coq block `(links := 89)`. -/
def b89 : String := r#"
def	0	triple_app_fun_from_wpgen	coq-WPgen-WPgenRec_2e_triple_app_fun_from_wpgen
def	0	vf	coq-WPgen-vf_3a_272
def	0	vx	coq-WPgen-vx_3a_273
def	0	x	coq-WPgen-x_3a_274
def	0	t₁	coq-WPgen-t1_3a_275
def	0	H'	coq-WPgen-H_27__3a_276
def	0	Q'	coq-WPgen-Q_27__3a_277
ref	0	vf	#coq-WPgen-vf_3a_272
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_fun	#coq-LibSepReference-val_fun
ref	0	x	#coq-WPgen-x_3a_274
ref	0	t₁	#coq-WPgen-t1_3a_275
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H'	#coq-WPgen-H_27__3a_276
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wpgen	#coq-WPgen-wpgen
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	x	#coq-WPgen-x_3a_274
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	vx	#coq-WPgen-vx_3a_273
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	t₁	#coq-WPgen-t1_3a_275
ref	0	Q'	#coq-WPgen-Q_27__3a_277
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	vf	#coq-WPgen-vf_3a_272
ref	0	vx	#coq-WPgen-vx_3a_273
ref	0	H'	#coq-WPgen-H_27__3a_276
ref	0	Q'	#coq-WPgen-Q_27__3a_277
"#

/-- Links of the Coq block `(links := 90)`. -/
def b90 : String := r#"
def	0	wpgen_fun'	coq-WPgen-WPgenRec_2e_wpgen_fun_27_
def	0	Fof	coq-WPgen-Fof_3a_280
ref	0	val	#coq-LibSepReference-val
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	formula	#coq-WPgen-formula
ref	0	formula	#coq-WPgen-formula
def	0	Q	coq-WPgen-Q_3a_281
ref	0	\	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
ref	0	∀	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
def	0	vf	coq-WPgen-vf_3a_282
ref	0	,	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
def	0	vx	coq-WPgen-vx_3a_283
def	0	H'	coq-WPgen-H_27__3a_284
def	0	Q'	coq-WPgen-Q_27__3a_285
ref	0	H'	#coq-WPgen-H_27__3a_284
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	Fof	#coq-WPgen-Fof_3a_280
ref	0	vx	#coq-WPgen-vx_3a_283
ref	0	Q'	#coq-WPgen-Q_27__3a_285
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	vf	#coq-WPgen-vf_3a_282
ref	0	vx	#coq-WPgen-vx_3a_283
ref	0	H'	#coq-WPgen-H_27__3a_284
ref	0	Q'	#coq-WPgen-Q_27__3a_285
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\−∗	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	Q	#coq-WPgen-Q_3a_281
ref	0	vf	#coq-WPgen-vf_3a_282
"#

/-- Links of the Coq block `(links := 91)`. -/
def b91 : String := r#"
def	0	wpgen_fun	coq-WPgen-WPgenRec_2e_wpgen_fun
def	0	Fof	coq-WPgen-Fof_3a_286
ref	0	val	#coq-LibSepReference-val
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	formula	#coq-WPgen-formula
ref	0	formula	#coq-WPgen-formula
def	0	Q	coq-WPgen-Q_3a_287
ref	0	\	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
ref	0	∀	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
def	0	vf	coq-WPgen-vf_3a_288
ref	0	,	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
def	0	vx	coq-WPgen-vx_3a_289
def	0	Q'	coq-WPgen-Q_27__3a_290
ref	0	Fof	#coq-WPgen-Fof_3a_286
ref	0	vx	#coq-WPgen-vx_3a_289
ref	0	Q'	#coq-WPgen-Q_27__3a_290
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-WPsem-wp
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	vf	#coq-WPgen-vf_3a_288
ref	0	vx	#coq-WPgen-vx_3a_289
ref	0	Q'	#coq-WPgen-Q_27__3a_290
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\−∗	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	Q	#coq-WPgen-Q_3a_287
ref	0	vf	#coq-WPgen-vf_3a_288
"#

/-- Links of the Coq block `(links := 92)`. -/
def b92 : String := r#"
def	0	wpgen_fun_eq	coq-WPgen-WPgenRec_2e_wpgen_fun_eq
ref	0	wpgen_fun	#coq-WPgen-WPgenRec_2e_wpgen_fun
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	wpgen_fun'	#coq-WPgen-WPgenRec_2e_wpgen_fun_27_
ref	0	wpgen_fun	#coq-WPgen-WPgenRec_2e_wpgen_fun
ref	0	wpgen_fun'	#coq-WPgen-WPgenRec_2e_wpgen_fun_27_
ref	0	himpl_antisym	#coq-LibSepReference-SepSimplArgs_2e_himpl_antisym
ref	0	himpl_hforall_r	#coq-LibSepReference-SepSimplArgs_2e_himpl_hforall_r
ref	0	hforall_specialize	#coq-LibSepReference-SepSimplArgs_2e_hforall_specialize
ref	0	hwand_hpure_l	#coq-LibSepReference-SepSimplArgs_2e_hwand_hpure_l
ref	0	wp_equiv	#coq-WPsem-wp_equiv
"#

/-- Links of the Coq block `(links := 93)`. -/
def b93 : String := r#"
def	0	"	coq-WPgen-a72f42993dcbd144b3dcd14bb8c0feaa
ref	0	wpgen_fun	#coq-WPgen-WPgenRec_2e_wpgen_fun
def	0	x	coq-WPgen-x_3a_291
"#

/-- Links of the Coq block `(links := 94)`. -/
def b94 : String := r#"
def	0	wpgen_fix	coq-WPgen-WPgenRec_2e_wpgen_fix
def	0	Fof	coq-WPgen-Fof_3a_292
ref	0	val	#coq-LibSepReference-val
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	val	#coq-LibSepReference-val
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	formula	#coq-WPgen-formula
ref	0	formula	#coq-WPgen-formula
def	0	Q	coq-WPgen-Q_3a_293
ref	0	\	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
ref	0	∀	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
def	0	vf	coq-WPgen-vf_3a_294
ref	0	,	#coq-LibSepReference-466ecb7d71d07e4d74c1c028c2497a33
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
def	0	vx	coq-WPgen-vx_3a_295
def	0	Q'	coq-WPgen-Q_27__3a_296
ref	0	Fof	#coq-WPgen-Fof_3a_292
ref	0	vf	#coq-WPgen-vf_3a_294
ref	0	vx	#coq-WPgen-vx_3a_295
ref	0	Q'	#coq-WPgen-Q_27__3a_296
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-WPsem-wp
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	vf	#coq-WPgen-vf_3a_294
ref	0	vx	#coq-WPgen-vx_3a_295
ref	0	Q'	#coq-WPgen-Q_27__3a_296
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\−∗	#coq-LibSepReference-1153660e6ba8dfddb6aef382b72370c9
ref	0	Q	#coq-WPgen-Q_3a_293
ref	0	vf	#coq-WPgen-vf_3a_294
"#

/-- Links of the Coq block `(links := 95)`. -/
def b95 : String := r#"
def	0	"	coq-WPgen-4c5078ddaf826ed91da3bc8edba85b8b
ref	0	wpgen_fix	#coq-WPgen-WPgenRec_2e_wpgen_fix
def	0	f	coq-WPgen-f_3a_297
def	0	x	coq-WPgen-x_3a_298
"#

/-- Links of the Coq block `(links := 96)`. -/
def b96 : String := r#"
def	0	wpgen	coq-WPgen-WPgenRec_2e_wpgen
def	0	E	coq-WPgen-E_3a_299
ref	0	ctx	#coq-WPgen-ctx
def	0	t	coq-WPgen-t_3a_300
ref	0	trm	#coq-LibSepReference-trm
ref	0	formula	#coq-WPgen-formula
ref	0	mkstruct	#coq-WPgen-mkstruct
ref	0	t	#coq-WPgen-t_3a_300
ref	0	trm_val	#coq-LibSepReference-trm_val
ref	0	wpgen_val	#coq-WPgen-wpgen_val
ref	0	trm_var	#coq-LibSepReference-trm_var
ref	0	wpgen_var	#coq-WPgen-wpgen_var
ref	0	E	#coq-WPgen-E_3a_299
ref	0	trm_fun	#coq-LibSepReference-trm_fun
ref	0	wpgen_fun	#coq-WPgen-WPgenRec_2e_wpgen_fun
def	0	v	coq-WPgen-v_3a_303
ref	0	wpgen	@WPgen
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	v	#coq-WPgen-v_3a_303
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	E	#coq-WPgen-E_3a_299
ref	0	trm_fix	#coq-LibSepReference-trm_fix
ref	0	wpgen_fix	#coq-WPgen-WPgenRec_2e_wpgen_fix
def	0	vf	coq-WPgen-vf_3a_304
def	0	v	coq-WPgen-v_3a_305
ref	0	wpgen	@WPgen
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	vf	#coq-WPgen-vf_3a_304
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	v	#coq-WPgen-v_3a_305
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	E	#coq-WPgen-E_3a_299
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	wpgen_app	#coq-WPgen-wpgen_app
ref	0	isubst	#coq-WPgen-isubst
ref	0	E	#coq-WPgen-E_3a_299
ref	0	t	#coq-WPgen-t_3a_300
ref	0	trm_seq	#coq-LibSepReference-trm_seq
ref	0	wpgen_seq	#coq-WPgen-wpgen_seq
ref	0	wpgen	@WPgen
ref	0	E	#coq-WPgen-E_3a_299
ref	0	wpgen	@WPgen
ref	0	E	#coq-WPgen-E_3a_299
ref	0	trm_let	#coq-LibSepReference-trm_let
ref	0	wpgen_let	#coq-WPgen-wpgen_let
ref	0	wpgen	@WPgen
ref	0	E	#coq-WPgen-E_3a_299
def	0	v	coq-WPgen-v_3a_306
ref	0	wpgen	@WPgen
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	v	#coq-WPgen-v_3a_306
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	E	#coq-WPgen-E_3a_299
ref	0	trm_if	#coq-LibSepReference-trm_if
ref	0	wpgen_if	#coq-WPgen-wpgen_if
ref	0	isubst	#coq-WPgen-isubst
ref	0	E	#coq-WPgen-E_3a_299
ref	0	wpgen	@WPgen
ref	0	E	#coq-WPgen-E_3a_299
ref	0	wpgen	@WPgen
ref	0	E	#coq-WPgen-E_3a_299
"#

/-- Links of the Coq block `(links := 97)`. -/
def b97 : String := r#"
def	0	xfun_spec_lemma	coq-WPgen-WPgenRec_2e_xfun_spec_lemma
def	0	S	coq-WPgen-S_3a_307
ref	0	val	#coq-LibSepReference-val
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	H	coq-WPgen-H_3a_308
def	0	Q	coq-WPgen-Q_3a_309
def	0	Fof	coq-WPgen-Fof_3a_310
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	vf	coq-WPgen-vf_3a_311
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	vx	coq-WPgen-vx_3a_312
def	0	H'	coq-WPgen-H_27__3a_313
def	0	Q'	coq-WPgen-Q_27__3a_314
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H'	#coq-WPgen-H_27__3a_313
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	Fof	#coq-WPgen-Fof_3a_310
ref	0	vx	#coq-WPgen-vx_3a_312
ref	0	Q'	#coq-WPgen-Q_27__3a_314
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	vf	#coq-WPgen-vf_3a_311
ref	0	vx	#coq-WPgen-vx_3a_312
ref	0	H'	#coq-WPgen-H_27__3a_313
ref	0	Q'	#coq-WPgen-Q_27__3a_314
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	S	#coq-WPgen-S_3a_307
ref	0	vf	#coq-WPgen-vf_3a_311
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	vf	coq-WPgen-vf_3a_315
ref	0	S	#coq-WPgen-S_3a_307
ref	0	vf	#coq-WPgen-vf_3a_315
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-WPgen-H_3a_308
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	Q	#coq-WPgen-Q_3a_309
ref	0	vf	#coq-WPgen-vf_3a_315
ref	0	))	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-WPgen-H_3a_308
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wpgen_fun	#coq-WPgen-WPgenRec_2e_wpgen_fun
ref	0	Fof	#coq-WPgen-Fof_3a_310
ref	0	Q	#coq-WPgen-Q_3a_309
ref	0	wpgen_fun	#coq-WPgen-WPgenRec_2e_wpgen_fun
ref	0	wp_equiv	#coq-WPsem-wp_equiv
ref	0	himpl_trans_r	#coq-LibSepReference-SepSimplArgs_2e_himpl_trans_r
ref	0	xfun_spec_lemma	#coq-WPgen-WPgenRec_2e_xfun_spec_lemma
"#

/-- Links of the Coq block `(links := 98)`. -/
def b98 : String := r#"
def	0	xfun_nospec_lemma	coq-WPgen-WPgenRec_2e_xfun_nospec_lemma
def	0	H	coq-WPgen-H_3a_316
def	0	Q	coq-WPgen-Q_3a_317
def	0	Fof	coq-WPgen-Fof_3a_318
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	vf	coq-WPgen-vf_3a_319
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	vx	coq-WPgen-vx_3a_320
def	0	H'	coq-WPgen-H_27__3a_321
def	0	Q'	coq-WPgen-Q_27__3a_322
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H'	#coq-WPgen-H_27__3a_321
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	Fof	#coq-WPgen-Fof_3a_318
ref	0	vx	#coq-WPgen-vx_3a_320
ref	0	Q'	#coq-WPgen-Q_27__3a_322
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	vf	#coq-WPgen-vf_3a_319
ref	0	vx	#coq-WPgen-vx_3a_320
ref	0	H'	#coq-WPgen-H_27__3a_321
ref	0	Q'	#coq-WPgen-Q_27__3a_322
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-WPgen-H_3a_316
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	Q	#coq-WPgen-Q_3a_317
ref	0	vf	#coq-WPgen-vf_3a_319
ref	0	))	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-WPgen-H_3a_316
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wpgen_fun	#coq-WPgen-WPgenRec_2e_wpgen_fun
ref	0	Fof	#coq-WPgen-Fof_3a_318
ref	0	Q	#coq-WPgen-Q_3a_317
ref	0	wpgen_fun	#coq-WPgen-WPgenRec_2e_wpgen_fun
ref	0	wp_equiv	#coq-WPsem-wp_equiv
ref	0	himpl_trans_r	#coq-LibSepReference-SepSimplArgs_2e_himpl_trans_r
ref	0	xfun_nospec_lemma	#coq-WPgen-WPgenRec_2e_xfun_nospec_lemma
"#

/-- Links of the Coq block `(links := 99)`. -/
def b99 : String := r#"
def	0	ExampleLocalFunWpgenRec	coq-WPgen-WPgenRec_2e_ExampleLocalFunWpgenRec
ref	0	DemoPrograms	#coq-LibSepReference-DemoPrograms
ref	0	ExampleLocalFunWpgen	#coq-WPgen-ExampleLocalFunWpgen
"#

/-- Links of the Coq block `(links := 100)`. -/
def b100 : String := r#"
ref	0	LibSepReference	@LibSepReference
"#

/-- Links of the Coq block `(links := 101)`. -/
def b101 : String := r#"
def	0	triple_incrtwice	coq-WPgen-WPgenRec_2e_ExampleLocalFunWpgenRec_2e_triple_incrtwice
def	0	p	coq-WPgen-p_3a_323
ref	0	loc	#coq-LibSepReference-loc
def	0	n	coq-WPgen-n_3a_324
ref	0	triple	#coq-LibSepReference-triple
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	incrtwice	#coq-WPgen-ExampleLocalFunWpgen_2e_incrtwice
ref	0	p	#coq-WPgen-p_3a_323
ref	0	p	#coq-WPgen-p_3a_323
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-WPgen-n_3a_324
ref	0	p	#coq-WPgen-p_3a_323
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	(	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-WPgen-n_3a_324
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	)	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
def	0	f	coq-WPgen-f_3a_325
ref	0	val	#coq-LibSepReference-val
def	0	m	coq-WPgen-m_3a_326
ref	0	triple	#coq-LibSepReference-triple
ref	0	f	#coq-WPgen-f_3a_325
ref	0	()	#coq-LibSepReference-3127c6bc552ca21a494fc6e3474a507d
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	m	#coq-WPgen-m_3a_326
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	(	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	m	#coq-WPgen-m_3a_326
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	)	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
"#

/-- Links of the Coq block `(links := 102)`. -/
def b102 : String := r#"
def	0	triple_incrtwice'	coq-WPgen-WPgenRec_2e_ExampleLocalFunWpgenRec_2e_triple_incrtwice_27_
def	0	p	coq-WPgen-p_3a_329
ref	0	loc	#coq-LibSepReference-loc
def	0	n	coq-WPgen-n_3a_330
ref	0	triple	#coq-LibSepReference-triple
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	incrtwice	#coq-WPgen-ExampleLocalFunWpgen_2e_incrtwice
ref	0	p	#coq-WPgen-p_3a_329
ref	0	p	#coq-WPgen-p_3a_329
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-WPgen-n_3a_330
ref	0	p	#coq-WPgen-p_3a_329
ref	0	~~>	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	(	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
ref	0	n	#coq-WPgen-n_3a_330
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	)	#coq-LibSepReference-04d59e26c33e7500ff8979242a3d649f
"#

/-- Links of the Coq block `(links := 103)`. -/
def b103 : String := r#"
def	0	forloop	coq-WPgen-WPgenRec_2e_ExampleLocalFunWpgenRec_2e_forloop
ref	0	val	#coq-LibSepReference-val
ref	0	<{	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
ref	0	fun	#coq-LibSepReference-bfe3f2ff4c10f23c7c7f24aa5367bca5
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_a_27_
ref	0	a	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_a_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	b	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	⇒	#coq-LibSepReference-bfe3f2ff4c10f23c7c7f24aa5367bca5
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_g_27_
ref	0	g	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_g_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	(	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	fix_	#coq-LibSepReference-4210c51c60ffc743d66f7854f5c20267
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_g_27_
ref	0	g	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_g_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i_27_
ref	0	i	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i_27_
ref	0	⇒	#coq-LibSepReference-4210c51c60ffc743d66f7854f5c20267
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c_27_
ref	0	c	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i_27_
ref	0	i	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i_27_
ref	0	<	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a_x__27__3c__27__x
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	b	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_b_27_
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	if	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_end_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c_27_
ref	0	c	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_c_27_
ref	0	then	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_end_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	f	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_f_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i_27_
ref	0	i	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i_27_
ref	0	;	#coq-LibSepReference-56accb00428c2a6753c1055752721c75
ref	0	let	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_j_27_
ref	0	j	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_j_27_
ref	0	=	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i_27_
ref	0	i	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_i_27_
ref	0	+	#coq-LibSepReference-590da34eb63eef1c68773c655749c128
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_g_27_
ref	0	g	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_g_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_j_27_
ref	0	j	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_j_27_
ref	0	end	#coq-LibSepReference-_3a_trm_3a_trm_scope_3a__27_if_27__x__27_then_27__x__27_end_27_
ref	0	)	#coq-LibSepReference-2b10480be1a1611f7c8b850ecabd4776
ref	0	in	#coq-LibSepReference-3a3686de54cc1093527e5e95b371bea7
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_g_27_
ref	0	g	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_g_27_
ref	0	'	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_a_27_
ref	0	a	#coq-LibSepVar-NotationForVariables_2e__3a_trm_3a_trm_scope_3a__27__27__27_a_27_
ref	0	}>	#coq-LibSepReference-e0b85224b7295b880f5ac68dccd380d1
"#

/-- Links of the Coq block `(links := 104)`. -/
def b104 : String := r#"
def	0	triple_forloop	coq-WPgen-WPgenRec_2e_ExampleLocalFunWpgenRec_2e_triple_forloop
def	0	I	coq-WPgen-I_3a_331
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
def	0	a	coq-WPgen-a_3a_332
def	0	b	coq-WPgen-b_3a_333
def	0	f	coq-WPgen-f_3a_334
ref	0	val	#coq-LibSepReference-val
ref	0	a	#coq-WPgen-a_3a_332
ref	0	b	#coq-WPgen-b_3a_333
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	i	coq-WPgen-i_3a_335
ref	0	a	#coq-WPgen-a_3a_332
ref	0	i	#coq-WPgen-i_3a_335
ref	0	b	#coq-WPgen-b_3a_333
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	f	#coq-WPgen-f_3a_334
ref	0	i	#coq-WPgen-i_3a_335
ref	0	I	#coq-WPgen-I_3a_331
ref	0	i	#coq-WPgen-i_3a_335
def	0	u	coq-WPgen-u_3a_336
ref	0	I	#coq-WPgen-I_3a_331
ref	0	i	#coq-WPgen-i_3a_335
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	2	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	forloop	#coq-WPgen-WPgenRec_2e_ExampleLocalFunWpgenRec_2e_forloop
ref	0	a	#coq-WPgen-a_3a_332
ref	0	b	#coq-WPgen-b_3a_333
ref	0	f	#coq-WPgen-f_3a_334
ref	0	I	#coq-WPgen-I_3a_331
ref	0	a	#coq-WPgen-a_3a_332
def	0	r	coq-WPgen-r_3a_337
ref	0	I	#coq-WPgen-I_3a_331
ref	0	b	#coq-WPgen-b_3a_333
"#

/-- Links of the Coq block `(links := 105)`. -/
def b105 : String := r#"
ref	0	ExampleLocalFunWpgenRec	#coq-WPgen-WPgenRec_2e_ExampleLocalFunWpgenRec
ref	0	WPgenRec	#coq-WPgen-WPgenRec
"#

end SLF.WPgen.CoqLinks

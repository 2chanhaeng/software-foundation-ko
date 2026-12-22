/-!
The identifier links of the Coq blocks of `SLF.WPsound`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace SLF.WPsound.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	WPsem	@WPsem
ref	0	WPgen	@WPgen
ref	0	WPgenRec	#coq-WPgen-WPgenRec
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
def	0	formula_sound	coq-WPsound-formula_sound
def	0	t	coq-WPsound-t_3a_1
ref	0	trm	#coq-LibSepReference-trm
def	0	F	coq-WPsound-F_3a_2
ref	0	formula	#coq-WPgen-formula
def	0	Q	coq-WPsound-Q_3a_3
ref	0	F	#coq-WPsound-F_3a_2
ref	0	Q	#coq-WPsound-Q_3a_3
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-WPsem-wp
ref	0	t	#coq-WPsound-t_3a_1
ref	0	Q	#coq-WPsound-Q_3a_3
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	wpgen_sound_seq_1	coq-WPsound-wpgen_sound_seq_1
def	0	E	coq-WPsound-E_3a_4
def	0	t₁	coq-WPsound-t1_3a_5
def	0	t₂	coq-WPsound-t2_3a_6
ref	0	formula_sound	#coq-WPsound-formula_sound
ref	0	isubst	#coq-WPgen-isubst
ref	0	E	#coq-WPsound-E_3a_4
ref	0	trm_seq	#coq-LibSepReference-trm_seq
ref	0	t₁	#coq-WPsound-t1_3a_5
ref	0	t₂	#coq-WPsound-t2_3a_6
ref	0	wpgen	#coq-WPgen-WPgenRec_2e_wpgen
ref	0	E	#coq-WPsound-E_3a_4
ref	0	trm_seq	#coq-LibSepReference-trm_seq
ref	0	t₁	#coq-WPsound-t1_3a_5
ref	0	t₂	#coq-WPsound-t2_3a_6
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	wpgen_sound_seq_2	coq-WPsound-wpgen_sound_seq_2
def	0	E	coq-WPsound-E_3a_9
def	0	t₁	coq-WPsound-t1_3a_10
def	0	t₂	coq-WPsound-t2_3a_11
ref	0	formula_sound	#coq-WPsound-formula_sound
ref	0	trm_seq	#coq-LibSepReference-trm_seq
ref	0	isubst	#coq-WPgen-isubst
ref	0	E	#coq-WPsound-E_3a_9
ref	0	t₁	#coq-WPsound-t1_3a_10
ref	0	isubst	#coq-WPgen-isubst
ref	0	E	#coq-WPsound-E_3a_9
ref	0	t₂	#coq-WPsound-t2_3a_11
ref	0	wpgen_seq	#coq-WPgen-wpgen_seq
ref	0	wpgen	#coq-WPgen-WPgenRec_2e_wpgen
ref	0	E	#coq-WPsound-E_3a_9
ref	0	t₁	#coq-WPsound-t1_3a_10
ref	0	wpgen	#coq-WPgen-WPgenRec_2e_wpgen
ref	0	E	#coq-WPsound-E_3a_9
ref	0	t₂	#coq-WPsound-t2_3a_11
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	wpgen_sound_seq_3	coq-WPsound-wpgen_sound_seq_3
def	0	E	coq-WPsound-E_3a_14
def	0	t₁	coq-WPsound-t1_3a_15
def	0	t₂	coq-WPsound-t2_3a_16
ref	0	formula_sound	#coq-WPsound-formula_sound
ref	0	isubst	#coq-WPgen-isubst
ref	0	E	#coq-WPsound-E_3a_14
ref	0	t₁	#coq-WPsound-t1_3a_15
ref	0	wpgen	#coq-WPgen-WPgenRec_2e_wpgen
ref	0	E	#coq-WPsound-E_3a_14
ref	0	t₁	#coq-WPsound-t1_3a_15
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	formula_sound	#coq-WPsound-formula_sound
ref	0	isubst	#coq-WPgen-isubst
ref	0	E	#coq-WPsound-E_3a_14
ref	0	t₂	#coq-WPsound-t2_3a_16
ref	0	wpgen	#coq-WPgen-WPgenRec_2e_wpgen
ref	0	E	#coq-WPsound-E_3a_14
ref	0	t₂	#coq-WPsound-t2_3a_16
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	formula_sound	#coq-WPsound-formula_sound
ref	0	trm_seq	#coq-LibSepReference-trm_seq
ref	0	isubst	#coq-WPgen-isubst
ref	0	E	#coq-WPsound-E_3a_14
ref	0	t₁	#coq-WPsound-t1_3a_15
ref	0	isubst	#coq-WPgen-isubst
ref	0	E	#coq-WPsound-E_3a_14
ref	0	t₂	#coq-WPsound-t2_3a_16
ref	0	wpgen_seq	#coq-WPgen-wpgen_seq
ref	0	wpgen	#coq-WPgen-WPgenRec_2e_wpgen
ref	0	E	#coq-WPsound-E_3a_14
ref	0	t₁	#coq-WPsound-t1_3a_15
ref	0	wpgen	#coq-WPgen-WPgenRec_2e_wpgen
ref	0	E	#coq-WPsound-E_3a_14
ref	0	t₂	#coq-WPsound-t2_3a_16
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	wpgen_seq_sound	coq-WPsound-wpgen_seq_sound
def	0	t₁'	coq-WPsound-t1_27__3a_19
def	0	t₂'	coq-WPsound-t2_27__3a_20
def	0	F₁	coq-WPsound-F1_3a_21
def	0	F₂	coq-WPsound-F2_3a_22
ref	0	formula_sound	#coq-WPsound-formula_sound
ref	0	t₁'	#coq-WPsound-t1_27__3a_19
ref	0	F₁	#coq-WPsound-F1_3a_21
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	formula_sound	#coq-WPsound-formula_sound
ref	0	t₂'	#coq-WPsound-t2_27__3a_20
ref	0	F₂	#coq-WPsound-F2_3a_22
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	formula_sound	#coq-WPsound-formula_sound
ref	0	trm_seq	#coq-LibSepReference-trm_seq
ref	0	t₁'	#coq-WPsound-t1_27__3a_19
ref	0	t₂'	#coq-WPsound-t2_27__3a_20
ref	0	wpgen_seq	#coq-WPgen-wpgen_seq
ref	0	F₁	#coq-WPsound-F1_3a_21
ref	0	F₂	#coq-WPsound-F2_3a_22
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
ref	0	formula_sound	#coq-WPsound-formula_sound
ref	0	wpgen_seq	#coq-WPgen-wpgen_seq
ref	0	himpl_trans	#coq-LibSepReference-SepSimplArgs_2e_himpl_trans
ref	0	wp_seq	#coq-WPgen-wp_seq
ref	0	himpl_trans	#coq-LibSepReference-SepSimplArgs_2e_himpl_trans
ref	0	wp_conseq	#coq-WPsem-wp_conseq
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	wpgen_val_sound	coq-WPsound-wpgen_val_sound
def	0	v	coq-WPsound-v_3a_23
ref	0	formula_sound	#coq-WPsound-formula_sound
ref	0	trm_val	#coq-LibSepReference-trm_val
ref	0	v	#coq-WPsound-v_3a_23
ref	0	wpgen_val	#coq-WPgen-wpgen_val
ref	0	v	#coq-WPsound-v_3a_23
ref	0	wpgen_val	#coq-WPgen-wpgen_val
ref	0	wp_val	#coq-WPgen-wp_val
def	0	wpgen_let_sound	coq-WPsound-wpgen_let_sound
def	0	F₁	coq-WPsound-F1_3a_24
def	0	F2of	coq-WPsound-F2of_3a_25
def	0	x	coq-WPsound-x_3a_26
def	0	t₁	coq-WPsound-t1_3a_27
def	0	t₂	coq-WPsound-t2_3a_28
ref	0	formula_sound	#coq-WPsound-formula_sound
ref	0	t₁	#coq-WPsound-t1_3a_27
ref	0	F₁	#coq-WPsound-F1_3a_24
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	v	coq-WPsound-v_3a_29
ref	0	formula_sound	#coq-WPsound-formula_sound
ref	0	subst	#coq-LibSepReference-subst
ref	0	x	#coq-WPsound-x_3a_26
ref	0	v	#coq-WPsound-v_3a_29
ref	0	t₂	#coq-WPsound-t2_3a_28
ref	0	F2of	#coq-WPsound-F2of_3a_25
ref	0	v	#coq-WPsound-v_3a_29
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	formula_sound	#coq-WPsound-formula_sound
ref	0	trm_let	#coq-LibSepReference-trm_let
ref	0	x	#coq-WPsound-x_3a_26
ref	0	t₁	#coq-WPsound-t1_3a_27
ref	0	t₂	#coq-WPsound-t2_3a_28
ref	0	wpgen_let	#coq-WPgen-wpgen_let
ref	0	F₁	#coq-WPsound-F1_3a_24
ref	0	F2of	#coq-WPsound-F2of_3a_25
ref	0	wpgen_let	#coq-WPgen-wpgen_let
ref	0	himpl_trans_r	#coq-LibSepReference-SepSimplArgs_2e_himpl_trans_r
ref	0	wp_let	#coq-WPgen-wp_let
ref	0	himpl_trans	#coq-LibSepReference-SepSimplArgs_2e_himpl_trans
ref	0	wp_conseq	#coq-WPsem-wp_conseq
def	0	wpgen_if_sound	coq-WPsound-wpgen_if_sound
def	0	F₁	coq-WPsound-F1_3a_30
def	0	F₂	coq-WPsound-F2_3a_31
def	0	t₀	coq-WPsound-t0_3a_32
def	0	t₁	coq-WPsound-t1_3a_33
def	0	t₂	coq-WPsound-t2_3a_34
ref	0	formula_sound	#coq-WPsound-formula_sound
ref	0	t₁	#coq-WPsound-t1_3a_33
ref	0	F₁	#coq-WPsound-F1_3a_30
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	formula_sound	#coq-WPsound-formula_sound
ref	0	t₂	#coq-WPsound-t2_3a_34
ref	0	F₂	#coq-WPsound-F2_3a_31
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	formula_sound	#coq-WPsound-formula_sound
ref	0	trm_if	#coq-LibSepReference-trm_if
ref	0	t₀	#coq-WPsound-t0_3a_32
ref	0	t₁	#coq-WPsound-t1_3a_33
ref	0	t₂	#coq-WPsound-t2_3a_34
ref	0	wpgen_if	#coq-WPgen-wpgen_if
ref	0	t₀	#coq-WPsound-t0_3a_32
ref	0	F₁	#coq-WPsound-F1_3a_30
ref	0	F₂	#coq-WPsound-F2_3a_31
ref	0	wpgen_if	#coq-WPgen-wpgen_if
ref	0	himpl_trans_r	#coq-LibSepReference-SepSimplArgs_2e_himpl_trans_r
ref	0	wp_if	#coq-WPgen-wp_if
def	0	wpgen_app_sound	coq-WPsound-wpgen_app_sound
def	0	t	coq-WPsound-t_3a_35
ref	0	formula_sound	#coq-WPsound-formula_sound
ref	0	t	#coq-WPsound-t_3a_35
ref	0	wpgen_app	#coq-WPgen-wpgen_app
ref	0	t	#coq-WPsound-t_3a_35
ref	0	wpgen_app	#coq-WPgen-wpgen_app
ref	0	wp_equiv	#coq-WPsem-wp_equiv
def	0	wpgen_fail_sound	coq-WPsound-wpgen_fail_sound
def	0	t	coq-WPsound-t_3a_36
ref	0	formula_sound	#coq-WPsound-formula_sound
ref	0	t	#coq-WPsound-t_3a_36
ref	0	wpgen_fail	#coq-WPgen-wpgen_fail
ref	0	wpgen_fail	#coq-WPgen-wpgen_fail
def	0	wpgen_fun_sound	coq-WPsound-wpgen_fun_sound
def	0	x	coq-WPsound-x_3a_37
def	0	t₁	coq-WPsound-t1_3a_38
def	0	Fof	coq-WPsound-Fof_3a_39
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	vx	coq-WPsound-vx_3a_40
ref	0	formula_sound	#coq-WPsound-formula_sound
ref	0	subst	#coq-LibSepReference-subst
ref	0	x	#coq-WPsound-x_3a_37
ref	0	vx	#coq-WPsound-vx_3a_40
ref	0	t₁	#coq-WPsound-t1_3a_38
ref	0	Fof	#coq-WPsound-Fof_3a_39
ref	0	vx	#coq-WPsound-vx_3a_40
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	formula_sound	#coq-WPsound-formula_sound
ref	0	trm_fun	#coq-LibSepReference-trm_fun
ref	0	x	#coq-WPsound-x_3a_37
ref	0	t₁	#coq-WPsound-t1_3a_38
ref	0	wpgen_fun	#coq-WPgen-WPgenRec_2e_wpgen_fun
ref	0	Fof	#coq-WPsound-Fof_3a_39
ref	0	wpgen_fun	#coq-WPgen-WPgenRec_2e_wpgen_fun
ref	0	himpl_hforall_l	#coq-LibSepReference-SepSimplArgs_2e_himpl_hforall_l
ref	0	val_fun	#coq-LibSepReference-val_fun
ref	0	hwand_hpure_l	#coq-LibSepReference-SepSimplArgs_2e_hwand_hpure_l
ref	0	himpl_trans_r	#coq-LibSepReference-SepSimplArgs_2e_himpl_trans_r
ref	0	wp_app_fun	#coq-WPsem-wp_app_fun
ref	0	wp_fun	#coq-WPgen-wp_fun
def	0	wpgen_fix_sound	coq-WPsound-wpgen_fix_sound
def	0	f	coq-WPsound-f_3a_41
def	0	x	coq-WPsound-x_3a_42
def	0	t₁	coq-WPsound-t1_3a_43
def	0	Fof	coq-WPsound-Fof_3a_44
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	vf	coq-WPsound-vf_3a_45
def	0	vx	coq-WPsound-vx_3a_46
ref	0	formula_sound	#coq-WPsound-formula_sound
ref	0	subst	#coq-LibSepReference-subst
ref	0	x	#coq-WPsound-x_3a_42
ref	0	vx	#coq-WPsound-vx_3a_46
ref	0	subst	#coq-LibSepReference-subst
ref	0	f	#coq-WPsound-f_3a_41
ref	0	vf	#coq-WPsound-vf_3a_45
ref	0	t₁	#coq-WPsound-t1_3a_43
ref	0	Fof	#coq-WPsound-Fof_3a_44
ref	0	vf	#coq-WPsound-vf_3a_45
ref	0	vx	#coq-WPsound-vx_3a_46
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	formula_sound	#coq-WPsound-formula_sound
ref	0	trm_fix	#coq-LibSepReference-trm_fix
ref	0	f	#coq-WPsound-f_3a_41
ref	0	x	#coq-WPsound-x_3a_42
ref	0	t₁	#coq-WPsound-t1_3a_43
ref	0	wpgen_fix	#coq-WPgen-WPgenRec_2e_wpgen_fix
ref	0	Fof	#coq-WPsound-Fof_3a_44
ref	0	wpgen_fix	#coq-WPgen-WPgenRec_2e_wpgen_fix
ref	0	himpl_hforall_l	#coq-LibSepReference-SepSimplArgs_2e_himpl_hforall_l
ref	0	val_fix	#coq-LibSepReference-val_fix
ref	0	hwand_hpure_l	#coq-LibSepReference-SepSimplArgs_2e_hwand_hpure_l
ref	0	himpl_trans_r	#coq-LibSepReference-SepSimplArgs_2e_himpl_trans_r
ref	0	wp_app_fix	#coq-WPsem-wp_app_fix
ref	0	wp_fix	#coq-WPsem-wp_fix
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	wpgen_fun_val_sound	coq-WPsound-wpgen_fun_val_sound
def	0	x	coq-WPsound-x_3a_47
def	0	t	coq-WPsound-t_3a_48
ref	0	formula_sound	#coq-WPsound-formula_sound
ref	0	trm_fun	#coq-LibSepReference-trm_fun
ref	0	x	#coq-WPsound-x_3a_47
ref	0	t	#coq-WPsound-t_3a_48
ref	0	wpgen_val	#coq-WPgen-wpgen_val
ref	0	val_fun	#coq-LibSepReference-val_fun
ref	0	x	#coq-WPsound-x_3a_47
ref	0	t	#coq-WPsound-t_3a_48
ref	0	wpgen_val	#coq-WPgen-wpgen_val
ref	0	wp_fun	#coq-WPgen-wp_fun
def	0	wpgen_fix_val_sound	coq-WPsound-wpgen_fix_val_sound
def	0	f	coq-WPsound-f_3a_49
def	0	x	coq-WPsound-x_3a_50
def	0	t	coq-WPsound-t_3a_51
ref	0	formula_sound	#coq-WPsound-formula_sound
ref	0	trm_fix	#coq-LibSepReference-trm_fix
ref	0	f	#coq-WPsound-f_3a_49
ref	0	x	#coq-WPsound-x_3a_50
ref	0	t	#coq-WPsound-t_3a_51
ref	0	wpgen_val	#coq-WPgen-wpgen_val
ref	0	val_fix	#coq-LibSepReference-val_fix
ref	0	f	#coq-WPsound-f_3a_49
ref	0	x	#coq-WPsound-x_3a_50
ref	0	t	#coq-WPsound-t_3a_51
ref	0	wpgen_val	#coq-WPgen-wpgen_val
ref	0	wp_fix	#coq-WPsem-wp_fix
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	mkstruct_wp	coq-WPsound-mkstruct_wp
def	0	t	coq-WPsound-t_3a_52
ref	0	mkstruct	#coq-WPgen-mkstruct
ref	0	wp	#coq-WPsem-wp
ref	0	t	#coq-WPsound-t_3a_52
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	wp	#coq-WPsem-wp
ref	0	t	#coq-WPsound-t_3a_52
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	himpl_antisym	#coq-LibSepReference-SepSimplArgs_2e_himpl_antisym
ref	0	mkstruct	#coq-WPgen-mkstruct
ref	0	wp_conseq_frame	#coq-WPsem-wp_conseq_frame
ref	0	mkstruct_erase	#coq-WPgen-mkstruct_erase
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
def	0	mkstruct_sound	coq-WPsound-mkstruct_sound
def	0	t	coq-WPsound-t_3a_53
def	0	F	coq-WPsound-F_3a_54
ref	0	formula_sound	#coq-WPsound-formula_sound
ref	0	t	#coq-WPsound-t_3a_53
ref	0	F	#coq-WPsound-F_3a_54
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	formula_sound	#coq-WPsound-formula_sound
ref	0	t	#coq-WPsound-t_3a_53
ref	0	mkstruct	#coq-WPgen-mkstruct
ref	0	F	#coq-WPsound-F_3a_54
ref	0	formula_sound	#coq-WPsound-formula_sound
ref	0	mkstruct_wp	#coq-WPsound-mkstruct_wp
ref	0	mkstruct_monotone	#coq-WPgen-mkstruct_monotone
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	mkstruct_sound'	coq-WPsound-mkstruct_sound_27_
def	0	t	coq-WPsound-t_3a_55
def	0	F	coq-WPsound-F_3a_56
ref	0	formula_sound	#coq-WPsound-formula_sound
ref	0	t	#coq-WPsound-t_3a_55
ref	0	F	#coq-WPsound-F_3a_56
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	formula_sound	#coq-WPsound-formula_sound
ref	0	t	#coq-WPsound-t_3a_55
ref	0	mkstruct	#coq-WPgen-mkstruct
ref	0	F	#coq-WPsound-F_3a_56
ref	0	formula_sound	#coq-WPsound-formula_sound
ref	0	mkstruct	#coq-WPgen-mkstruct
ref	0	wp_ramified	#coq-WPsem-wp_ramified
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	mkstruct_idempotent	coq-WPsound-mkstruct_idempotent
def	0	F	coq-WPsound-F_3a_57
ref	0	mkstruct	#coq-WPgen-mkstruct
ref	0	mkstruct	#coq-WPgen-mkstruct
ref	0	F	#coq-WPsound-F_3a_57
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	mkstruct	#coq-WPgen-mkstruct
ref	0	F	#coq-WPsound-F_3a_57
ref	0	himpl_antisym	#coq-LibSepReference-SepSimplArgs_2e_himpl_antisym
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
def	0	isubst_nil	coq-WPsound-isubst_nil
def	0	t	coq-WPsound-t_3a_58
ref	0	isubst	#coq-WPgen-isubst
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	t	#coq-WPsound-t_3a_58
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	t	#coq-WPsound-t_3a_58
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
def	0	isubst_rem	coq-WPsound-isubst_rem
def	0	x	coq-WPsound-x_3a_61
def	0	v	coq-WPsound-v_3a_62
def	0	E	coq-WPsound-E_3a_63
def	0	t	coq-WPsound-t_3a_64
ref	0	isubst	#coq-WPgen-isubst
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	x	#coq-WPsound-x_3a_61
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	v	#coq-WPsound-v_3a_62
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	E	#coq-WPsound-E_3a_63
ref	0	t	#coq-WPsound-t_3a_64
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	subst	#coq-LibSepReference-subst
ref	0	x	#coq-WPsound-x_3a_61
ref	0	v	#coq-WPsound-v_3a_62
ref	0	isubst	#coq-WPgen-isubst
ref	0	rem	#coq-WPgen-rem
ref	0	x	#coq-WPsound-x_3a_61
ref	0	E	#coq-WPsound-E_3a_63
ref	0	t	#coq-WPsound-t_3a_64
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
def	0	wpgen_sound_induct	coq-WPsound-wpgen_sound_induct
def	0	E	coq-WPsound-E_3a_67
def	0	t	coq-WPsound-t_3a_68
ref	0	formula_sound	#coq-WPsound-formula_sound
ref	0	isubst	#coq-WPgen-isubst
ref	0	E	#coq-WPsound-E_3a_67
ref	0	t	#coq-WPsound-t_3a_68
ref	0	wpgen	#coq-WPgen-WPgenRec_2e_wpgen
ref	0	E	#coq-WPsound-E_3a_67
ref	0	t	#coq-WPsound-t_3a_68
ref	0	mkstruct_sound	#coq-WPsound-mkstruct_sound
ref	0	wpgen_val_sound	#coq-WPsound-wpgen_val_sound
ref	0	wpgen_var	#coq-WPgen-wpgen_var
ref	0	lookup	#coq-WPgen-lookup
ref	0	wpgen_val_sound	#coq-WPsound-wpgen_val_sound
ref	0	wpgen_fail_sound	#coq-WPsound-wpgen_fail_sound
ref	0	wpgen_fun_sound	#coq-WPsound-wpgen_fun_sound
ref	0	isubst_rem	#coq-WPsound-isubst_rem
ref	0	wpgen_fix_sound	#coq-WPsound-wpgen_fix_sound
ref	0	isubst_rem_2	#coq-LibSepReference-isubst_rem_2
ref	0	wpgen_app_sound	#coq-WPsound-wpgen_app_sound
ref	0	wpgen_seq_sound	#coq-WPsound-wpgen_seq_sound
ref	0	wpgen_let_sound	#coq-WPsound-wpgen_let_sound
ref	0	isubst_rem	#coq-WPsound-isubst_rem
ref	0	wpgen_if_sound	#coq-WPsound-wpgen_if_sound
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
def	0	wpgen_sound	coq-WPsound-wpgen_sound
def	0	t	coq-WPsound-t_3a_69
def	0	Q	coq-WPsound-Q_3a_70
ref	0	wpgen	#coq-WPgen-WPgenRec_2e_wpgen
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	t	#coq-WPsound-t_3a_69
ref	0	Q	#coq-WPsound-Q_3a_70
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wp	#coq-WPsem-wp
ref	0	t	#coq-WPsound-t_3a_69
ref	0	Q	#coq-WPsound-Q_3a_70
ref	0	wpgen_sound	#coq-LibSepReference-wpgen_sound
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	isubst_nil	#coq-WPsound-isubst_nil
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
def	0	triple_of_wpgen	coq-WPsound-triple_of_wpgen
def	0	t	coq-WPsound-t_3a_71
def	0	H	coq-WPsound-H_3a_72
def	0	Q	coq-WPsound-Q_3a_73
ref	0	H	#coq-WPsound-H_3a_72
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wpgen	#coq-WPgen-WPgenRec_2e_wpgen
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	t	#coq-WPsound-t_3a_71
ref	0	Q	#coq-WPsound-Q_3a_73
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	t	#coq-WPsound-t_3a_71
ref	0	H	#coq-WPsound-H_3a_72
ref	0	Q	#coq-WPsound-Q_3a_73
ref	0	wp_equiv	#coq-WPsem-wp_equiv
ref	0	wpgen_sound	#coq-WPsound-wpgen_sound
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
def	0	triple_app_fun_from_wpgen	coq-WPsound-triple_app_fun_from_wpgen
def	0	v₁	coq-WPsound-v1_3a_74
def	0	v₂	coq-WPsound-v2_3a_75
def	0	x	coq-WPsound-x_3a_76
def	0	t₁	coq-WPsound-t1_3a_77
def	0	H	coq-WPsound-H_3a_78
def	0	Q	coq-WPsound-Q_3a_79
ref	0	v₁	#coq-WPsound-v1_3a_74
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_fun	#coq-LibSepReference-val_fun
ref	0	x	#coq-WPsound-x_3a_76
ref	0	t₁	#coq-WPsound-t1_3a_77
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-WPsound-H_3a_78
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wpgen	#coq-WPgen-WPgenRec_2e_wpgen
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	x	#coq-WPsound-x_3a_76
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	v₂	#coq-WPsound-v2_3a_75
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	t₁	#coq-WPsound-t1_3a_77
ref	0	Q	#coq-WPsound-Q_3a_79
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	v₁	#coq-WPsound-v1_3a_74
ref	0	v₂	#coq-WPsound-v2_3a_75
ref	0	H	#coq-WPsound-H_3a_78
ref	0	Q	#coq-WPsound-Q_3a_79
ref	0	triple_app_fun	#coq-WPsem-triple_app_fun
ref	0	subst	#coq-LibSepReference-subst
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	isubst	#coq-WPgen-isubst
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	isubst_rem	#coq-WPsound-isubst_rem
ref	0	isubst_nil	#coq-WPsound-isubst_nil
ref	0	wp_equiv	#coq-WPsem-wp_equiv
ref	0	wpgen_sound_induct	#coq-WPsound-wpgen_sound_induct
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
def	0	triple_app_fix_from_wpgen	coq-WPsound-triple_app_fix_from_wpgen
def	0	v₁	coq-WPsound-v1_3a_80
def	0	v₂	coq-WPsound-v2_3a_81
def	0	f	coq-WPsound-f_3a_82
def	0	x	coq-WPsound-x_3a_83
def	0	t₁	coq-WPsound-t1_3a_84
def	0	H	coq-WPsound-H_3a_85
def	0	Q	coq-WPsound-Q_3a_86
ref	0	v₁	#coq-WPsound-v1_3a_80
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_fix	#coq-LibSepReference-val_fix
ref	0	f	#coq-WPsound-f_3a_82
ref	0	x	#coq-WPsound-x_3a_83
ref	0	t₁	#coq-WPsound-t1_3a_84
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-WPsound-H_3a_85
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	wpgen	#coq-WPgen-WPgenRec_2e_wpgen
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	f	#coq-WPsound-f_3a_82
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	v₁	#coq-WPsound-v1_3a_80
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	x	#coq-WPsound-x_3a_83
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	v₂	#coq-WPsound-v2_3a_81
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	t₁	#coq-WPsound-t1_3a_84
ref	0	Q	#coq-WPsound-Q_3a_86
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-LibSepReference-triple
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	v₁	#coq-WPsound-v1_3a_80
ref	0	v₂	#coq-WPsound-v2_3a_81
ref	0	H	#coq-WPsound-H_3a_85
ref	0	Q	#coq-WPsound-Q_3a_86
ref	0	triple_app_fix	#coq-Rules-triple_app_fix
ref	0	subst	#coq-LibSepReference-subst
ref	0	subst	#coq-LibSepReference-subst
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	isubst	#coq-WPgen-isubst
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	isubst_rem_2	#coq-LibSepReference-isubst_rem_2
ref	0	isubst_nil	#coq-WPsound-isubst_nil
ref	0	wp_equiv	#coq-WPsem-wp_equiv
ref	0	wpgen_sound_induct	#coq-WPsound-wpgen_sound_induct
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
def	0	IsubstProp	coq-WPsound-IsubstProp
ref	0	ctx	#coq-WPgen-ctx
"#

/-- Links of the Coq block `(links := 22)`. -/
def b22 : String := r#"
def	0	isubst_nil	coq-WPsound-IsubstProp_2e_isubst_nil
def	0	t	coq-WPsound-t_3a_87
ref	0	isubst	#coq-WPgen-isubst
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	t	#coq-WPsound-t_3a_87
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	t	#coq-WPsound-t_3a_87
"#

/-- Links of the Coq block `(links := 23)`. -/
def b23 : String := r#"
def	0	subst_eq_isubst_one	coq-WPsound-IsubstProp_2e_subst_eq_isubst_one
def	0	x	coq-WPsound-x_3a_88
def	0	v	coq-WPsound-v_3a_89
def	0	t	coq-WPsound-t_3a_90
ref	0	subst	#coq-LibSepReference-subst
ref	0	x	#coq-WPsound-x_3a_88
ref	0	v	#coq-WPsound-v_3a_89
ref	0	t	#coq-WPsound-t_3a_90
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	isubst	#coq-WPgen-isubst
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	x	#coq-WPsound-x_3a_88
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	v	#coq-WPsound-v_3a_89
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	t	#coq-WPsound-t_3a_90
ref	0	isubst_nil	#coq-WPsound-IsubstProp_2e_isubst_nil
ref	0	isubst_nil	#coq-WPsound-IsubstProp_2e_isubst_nil
ref	0	isubst_nil	#coq-WPsound-IsubstProp_2e_isubst_nil
"#

/-- Links of the Coq block `(links := 24)`. -/
def b24 : String := r#"
def	0	lookup_rem	coq-WPsound-IsubstProp_2e_lookup_rem
def	0	x	coq-WPsound-x_3a_91
def	0	y	coq-WPsound-y_3a_92
def	0	E	coq-WPsound-E_3a_93
ref	0	lookup	#coq-WPgen-lookup
ref	0	x	#coq-WPsound-x_3a_91
ref	0	rem	#coq-WPgen-rem
ref	0	y	#coq-WPsound-y_3a_92
ref	0	E	#coq-WPsound-E_3a_93
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	var_eq	#coq-LibSepVar-var_eq
ref	0	x	#coq-WPsound-x_3a_91
ref	0	y	#coq-WPsound-y_3a_92
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	lookup	#coq-WPgen-lookup
ref	0	x	#coq-WPsound-x_3a_91
ref	0	E	#coq-WPsound-E_3a_93
"#

/-- Links of the Coq block `(links := 25)`. -/
def b25 : String := r#"
def	0	rem_app	coq-WPsound-IsubstProp_2e_rem_app
def	0	x	coq-WPsound-x_3a_94
def	0	E₁	coq-WPsound-E1_3a_95
def	0	E₂	coq-WPsound-E2_3a_96
ref	0	rem	#coq-WPgen-rem
ref	0	x	#coq-WPsound-x_3a_94
ref	0	E₁	#coq-WPsound-E1_3a_95
ref	0	E₂	#coq-WPsound-E2_3a_96
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	rem	#coq-WPgen-rem
ref	0	x	#coq-WPsound-x_3a_94
ref	0	E₁	#coq-WPsound-E1_3a_95
ref	0	rem	#coq-WPgen-rem
ref	0	x	#coq-WPsound-x_3a_94
ref	0	E₂	#coq-WPsound-E2_3a_96
"#

/-- Links of the Coq block `(links := 26)`. -/
def b26 : String := r#"
def	0	ctx_equiv	coq-WPsound-IsubstProp_2e_ctx_equiv
def	0	E₁	coq-WPsound-E1_3a_97
def	0	E₂	coq-WPsound-E2_3a_98
def	0	x	coq-WPsound-x_3a_99
ref	0	lookup	#coq-WPgen-lookup
ref	0	x	#coq-WPsound-x_3a_99
ref	0	E₁	#coq-WPsound-E1_3a_97
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	lookup	#coq-WPgen-lookup
ref	0	x	#coq-WPsound-x_3a_99
ref	0	E₂	#coq-WPsound-E2_3a_98
"#

/-- Links of the Coq block `(links := 27)`. -/
def b27 : String := r#"
def	0	ctx_equiv_rem	coq-WPsound-IsubstProp_2e_ctx_equiv_rem
def	0	x	coq-WPsound-x_3a_100
def	0	E₁	coq-WPsound-E1_3a_101
def	0	E₂	coq-WPsound-E2_3a_102
ref	0	ctx_equiv	#coq-WPsound-IsubstProp_2e_ctx_equiv
ref	0	E₁	#coq-WPsound-E1_3a_101
ref	0	E₂	#coq-WPsound-E2_3a_102
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	ctx_equiv	#coq-WPsound-IsubstProp_2e_ctx_equiv
ref	0	rem	#coq-WPgen-rem
ref	0	x	#coq-WPsound-x_3a_100
ref	0	E₁	#coq-WPsound-E1_3a_101
ref	0	rem	#coq-WPgen-rem
ref	0	x	#coq-WPsound-x_3a_100
ref	0	E₂	#coq-WPsound-E2_3a_102
ref	0	ctx_equiv	#coq-WPsound-IsubstProp_2e_ctx_equiv
ref	0	lookup_rem	#coq-WPsound-IsubstProp_2e_lookup_rem
"#

/-- Links of the Coq block `(links := 28)`. -/
def b28 : String := r#"
def	0	isubst_ctx_equiv	coq-WPsound-IsubstProp_2e_isubst_ctx_equiv
def	0	t	coq-WPsound-t_3a_103
def	0	E₁	coq-WPsound-E1_3a_104
def	0	E₂	coq-WPsound-E2_3a_105
ref	0	ctx_equiv	#coq-WPsound-IsubstProp_2e_ctx_equiv
ref	0	E₁	#coq-WPsound-E1_3a_104
ref	0	E₂	#coq-WPsound-E2_3a_105
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	isubst	#coq-WPgen-isubst
ref	0	E₁	#coq-WPsound-E1_3a_104
ref	0	t	#coq-WPsound-t_3a_103
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	isubst	#coq-WPgen-isubst
ref	0	E₂	#coq-WPsound-E2_3a_105
ref	0	t	#coq-WPsound-t_3a_103
ref	0	ctx_equiv_rem	#coq-WPsound-IsubstProp_2e_ctx_equiv_rem
"#

/-- Links of the Coq block `(links := 29)`. -/
def b29 : String := r#"
def	0	ctx_disjoint	coq-WPsound-IsubstProp_2e_ctx_disjoint
def	0	E₁	coq-WPsound-E1_3a_106
def	0	E₂	coq-WPsound-E2_3a_107
def	0	x	coq-WPsound-x_3a_108
def	0	v₁	coq-WPsound-v1_3a_109
def	0	v₂	coq-WPsound-v2_3a_110
ref	0	lookup	#coq-WPgen-lookup
ref	0	x	#coq-WPsound-x_3a_108
ref	0	E₁	#coq-WPsound-E1_3a_106
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	v₁	#coq-WPsound-v1_3a_109
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	lookup	#coq-WPgen-lookup
ref	0	x	#coq-WPsound-x_3a_108
ref	0	E₂	#coq-WPsound-E2_3a_107
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	v₂	#coq-WPsound-v2_3a_110
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
"#

/-- Links of the Coq block `(links := 30)`. -/
def b30 : String := r#"
def	0	ctx_disjoint_rem	coq-WPsound-IsubstProp_2e_ctx_disjoint_rem
def	0	x	coq-WPsound-x_3a_111
def	0	E₁	coq-WPsound-E1_3a_112
def	0	E₂	coq-WPsound-E2_3a_113
ref	0	ctx_disjoint	#coq-WPsound-IsubstProp_2e_ctx_disjoint
ref	0	E₁	#coq-WPsound-E1_3a_112
ref	0	E₂	#coq-WPsound-E2_3a_113
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	ctx_disjoint	#coq-WPsound-IsubstProp_2e_ctx_disjoint
ref	0	rem	#coq-WPgen-rem
ref	0	x	#coq-WPsound-x_3a_111
ref	0	E₁	#coq-WPsound-E1_3a_112
ref	0	rem	#coq-WPgen-rem
ref	0	x	#coq-WPsound-x_3a_111
ref	0	E₂	#coq-WPsound-E2_3a_113
ref	0	lookup_rem	#coq-WPsound-IsubstProp_2e_lookup_rem
"#

/-- Links of the Coq block `(links := 31)`. -/
def b31 : String := r#"
def	0	lookup_app	coq-WPsound-IsubstProp_2e_lookup_app
def	0	x	coq-WPsound-x_3a_114
def	0	E₁	coq-WPsound-E1_3a_115
def	0	E₂	coq-WPsound-E2_3a_116
ref	0	lookup	#coq-WPgen-lookup
ref	0	x	#coq-WPsound-x_3a_114
ref	0	E₁	#coq-WPsound-E1_3a_115
ref	0	E₂	#coq-WPsound-E2_3a_116
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	lookup	#coq-WPgen-lookup
ref	0	x	#coq-WPsound-x_3a_114
ref	0	E₁	#coq-WPsound-E1_3a_115
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	lookup	#coq-WPgen-lookup
ref	0	x	#coq-WPsound-x_3a_114
ref	0	E₂	#coq-WPsound-E2_3a_116
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
"#

/-- Links of the Coq block `(links := 32)`. -/
def b32 : String := r#"
def	0	isubst_app	coq-WPsound-IsubstProp_2e_isubst_app
def	0	t	coq-WPsound-t_3a_117
def	0	E₁	coq-WPsound-E1_3a_118
def	0	E₂	coq-WPsound-E2_3a_119
ref	0	isubst	#coq-WPgen-isubst
ref	0	E₁	#coq-WPsound-E1_3a_118
ref	0	E₂	#coq-WPsound-E2_3a_119
ref	0	t	#coq-WPsound-t_3a_117
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	isubst	#coq-WPgen-isubst
ref	0	E₂	#coq-WPsound-E2_3a_119
ref	0	isubst	#coq-WPgen-isubst
ref	0	E₁	#coq-WPsound-E1_3a_118
ref	0	t	#coq-WPsound-t_3a_117
ref	0	ctx_disjoint_rem	#coq-WPsound-IsubstProp_2e_ctx_disjoint_rem
ref	0	lookup_app	#coq-WPsound-IsubstProp_2e_lookup_app
ref	0	lookup	#coq-WPgen-lookup
ref	0	lookup	#coq-WPgen-lookup
ref	0	rem_app	#coq-WPsound-IsubstProp_2e_rem_app
ref	0	rem_app	#coq-WPsound-IsubstProp_2e_rem_app
ref	0	rem_app	#coq-WPsound-IsubstProp_2e_rem_app
"#

/-- Links of the Coq block `(links := 33)`. -/
def b33 : String := r#"
def	0	isubst_app_swap	coq-WPsound-IsubstProp_2e_isubst_app_swap
def	0	t	coq-WPsound-t_3a_120
def	0	E₁	coq-WPsound-E1_3a_121
def	0	E₂	coq-WPsound-E2_3a_122
ref	0	ctx_disjoint	#coq-WPsound-IsubstProp_2e_ctx_disjoint
ref	0	E₁	#coq-WPsound-E1_3a_121
ref	0	E₂	#coq-WPsound-E2_3a_122
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	isubst	#coq-WPgen-isubst
ref	0	E₁	#coq-WPsound-E1_3a_121
ref	0	E₂	#coq-WPsound-E2_3a_122
ref	0	t	#coq-WPsound-t_3a_120
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	isubst	#coq-WPgen-isubst
ref	0	E₂	#coq-WPsound-E2_3a_122
ref	0	E₁	#coq-WPsound-E1_3a_121
ref	0	t	#coq-WPsound-t_3a_120
ref	0	isubst_ctx_equiv	#coq-WPsound-IsubstProp_2e_isubst_ctx_equiv
ref	0	ctx_disjoint_equiv_app	#coq-LibSepReference-ctx_disjoint_equiv_app
"#

/-- Links of the Coq block `(links := 34)`. -/
def b34 : String := r#"
def	0	isubst_rem	coq-WPsound-IsubstProp_2e_isubst_rem
def	0	x	coq-WPsound-x_3a_123
def	0	v	coq-WPsound-v_3a_124
def	0	E	coq-WPsound-E_3a_125
def	0	t	coq-WPsound-t_3a_126
ref	0	isubst	#coq-WPgen-isubst
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	x	#coq-WPsound-x_3a_123
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	v	#coq-WPsound-v_3a_124
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	E	#coq-WPsound-E_3a_125
ref	0	t	#coq-WPsound-t_3a_126
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	subst	#coq-LibSepReference-subst
ref	0	x	#coq-WPsound-x_3a_123
ref	0	v	#coq-WPsound-v_3a_124
ref	0	isubst	#coq-WPgen-isubst
ref	0	rem	#coq-WPgen-rem
ref	0	x	#coq-WPsound-x_3a_123
ref	0	E	#coq-WPsound-E_3a_125
ref	0	t	#coq-WPsound-t_3a_126
ref	0	subst_eq_isubst_one	#coq-WPsound-IsubstProp_2e_subst_eq_isubst_one
ref	0	isubst_app	#coq-WPsound-IsubstProp_2e_isubst_app
ref	0	isubst_app_swap	#coq-WPsound-IsubstProp_2e_isubst_app_swap
ref	0	isubst_ctx_equiv	#coq-WPsound-IsubstProp_2e_isubst_ctx_equiv
ref	0	lookup_rem	#coq-WPsound-IsubstProp_2e_lookup_rem
ref	0	lookup_rem	#coq-WPsound-IsubstProp_2e_lookup_rem
"#

/-- Links of the Coq block `(links := 35)`. -/
def b35 : String := r#"
def	0	isubst_rem_2	coq-WPsound-IsubstProp_2e_isubst_rem_2
def	0	f	coq-WPsound-f_3a_127
def	0	x	coq-WPsound-x_3a_128
def	0	vf	coq-WPsound-vf_3a_129
def	0	vx	coq-WPsound-vx_3a_130
def	0	E	coq-WPsound-E_3a_131
def	0	t	coq-WPsound-t_3a_132
ref	0	isubst	#coq-WPgen-isubst
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	f	#coq-WPsound-f_3a_127
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	vf	#coq-WPsound-vf_3a_129
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	x	#coq-WPsound-x_3a_128
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	vx	#coq-WPsound-vx_3a_130
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	E	#coq-WPsound-E_3a_131
ref	0	t	#coq-WPsound-t_3a_132
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	subst	#coq-LibSepReference-subst
ref	0	x	#coq-WPsound-x_3a_128
ref	0	vx	#coq-WPsound-vx_3a_130
ref	0	subst	#coq-LibSepReference-subst
ref	0	f	#coq-WPsound-f_3a_127
ref	0	vf	#coq-WPsound-vf_3a_129
ref	0	isubst	#coq-WPgen-isubst
ref	0	rem	#coq-WPgen-rem
ref	0	x	#coq-WPsound-x_3a_128
ref	0	rem	#coq-WPgen-rem
ref	0	f	#coq-WPsound-f_3a_127
ref	0	E	#coq-WPsound-E_3a_131
ref	0	t	#coq-WPsound-t_3a_132
ref	0	subst_eq_isubst_one	#coq-WPsound-IsubstProp_2e_subst_eq_isubst_one
ref	0	isubst_app	#coq-WPsound-IsubstProp_2e_isubst_app
ref	0	isubst_app_swap	#coq-WPsound-IsubstProp_2e_isubst_app_swap
ref	0	isubst_ctx_equiv	#coq-WPsound-IsubstProp_2e_isubst_ctx_equiv
ref	0	lookup_rem	#coq-WPsound-IsubstProp_2e_lookup_rem
ref	0	lookup_rem	#coq-WPsound-IsubstProp_2e_lookup_rem
ref	0	IsubstProp	#coq-WPsound-IsubstProp
"#

end SLF.WPsound.CoqLinks

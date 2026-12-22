/-!
The identifier links of the Coq blocks of `SLF.Triples`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace SLF.Triples.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	LibSepReference	@LibSepReference
ref	0	Basic	@Basic
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	Syntax	coq-Triples-Syntax
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	val	coq-Triples-Syntax_2e_val
def	0	val_unit	coq-Triples-Syntax_2e_val_unit
ref	0	val	@Triples
def	0	val_bool	coq-Triples-Syntax_2e_val_bool
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	val	@Triples
def	0	val_int	coq-Triples-Syntax_2e_val_int
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	val	@Triples
def	0	val_loc	coq-Triples-Syntax_2e_val_loc
ref	0	loc	#coq-LibSepReference-loc
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	val	@Triples
def	0	val_fun	coq-Triples-Syntax_2e_val_fun
ref	0	var	#coq-LibSepVar-var
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	trm	@Triples
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	val	@Triples
def	0	val_fix	coq-Triples-Syntax_2e_val_fix
ref	0	var	#coq-LibSepVar-var
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	var	#coq-LibSepVar-var
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	trm	@Triples
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	val	@Triples
def	0	val_ref	coq-Triples-Syntax_2e_val_ref
ref	0	val	@Triples
def	0	val_get	coq-Triples-Syntax_2e_val_get
ref	0	val	@Triples
def	0	val_set	coq-Triples-Syntax_2e_val_set
ref	0	val	@Triples
def	0	val_free	coq-Triples-Syntax_2e_val_free
ref	0	val	@Triples
def	0	val_add	coq-Triples-Syntax_2e_val_add
ref	0	val	@Triples
def	0	val_div	coq-Triples-Syntax_2e_val_div
ref	0	val	@Triples
def	0	val_rand	coq-Triples-Syntax_2e_val_rand
ref	0	val	@Triples
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	trm	coq-Triples-Syntax_2e_trm
def	0	trm_val	coq-Triples-Syntax_2e_trm_val
ref	0	val	@Triples
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	trm	@Triples
def	0	trm_var	coq-Triples-Syntax_2e_trm_var
ref	0	var	#coq-LibSepVar-var
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	trm	@Triples
def	0	trm_fun	coq-Triples-Syntax_2e_trm_fun
ref	0	var	#coq-LibSepVar-var
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	trm	@Triples
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	trm	@Triples
def	0	trm_fix	coq-Triples-Syntax_2e_trm_fix
ref	0	var	#coq-LibSepVar-var
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	var	#coq-LibSepVar-var
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	trm	@Triples
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	trm	@Triples
def	0	trm_app	coq-Triples-Syntax_2e_trm_app
ref	0	trm	@Triples
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	trm	@Triples
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	trm	@Triples
def	0	trm_seq	coq-Triples-Syntax_2e_trm_seq
ref	0	trm	@Triples
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	trm	@Triples
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	trm	@Triples
def	0	trm_let	coq-Triples-Syntax_2e_trm_let
ref	0	var	#coq-LibSepVar-var
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	trm	@Triples
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	trm	@Triples
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	trm	@Triples
def	0	trm_if	coq-Triples-Syntax_2e_trm_if
ref	0	trm	@Triples
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	trm	@Triples
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	trm	@Triples
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	trm	@Triples
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	heap	coq-Triples-Syntax_2e_heap
ref	0	fmap	#coq-LibSepFmap-fmap
ref	0	loc	#coq-LibSepReference-loc
ref	0	val	#coq-Triples-Syntax_2e_val
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	Inhab_val	coq-Triples-Syntax_2e_Inhab_val
ref	0	val	#coq-Triples-Syntax_2e_val
ref	0	val_unit	#coq-Triples-Syntax_2e_val_unit
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	subst	coq-Triples-Syntax_2e_subst
def	0	y	coq-Triples-y_3a_5
ref	0	var	#coq-LibSepVar-var
def	0	w	coq-Triples-w_3a_6
ref	0	val	#coq-Triples-Syntax_2e_val
def	0	t	coq-Triples-t_3a_7
ref	0	trm	#coq-Triples-Syntax_2e_trm
ref	0	trm	#coq-Triples-Syntax_2e_trm
def	0	aux	coq-Triples-aux_3a_10
def	0	t	coq-Triples-t_3a_9
ref	0	subst	@Triples
ref	0	y	#coq-Triples-y_3a_5
ref	0	w	#coq-Triples-w_3a_6
ref	0	t	#coq-Triples-t_3a_9
def	0	if_y_eq	coq-Triples-if_y_eq_3a_14
def	0	x	coq-Triples-x_3a_11
def	0	t₁	coq-Triples-t1_3a_12
def	0	t₂	coq-Triples-t2_3a_13
ref	0	var_eq	#coq-LibSepVar-var_eq
ref	0	x	#coq-Triples-x_3a_11
ref	0	y	#coq-Triples-y_3a_5
ref	0	t₁	#coq-Triples-t1_3a_12
ref	0	t₂	#coq-Triples-t2_3a_13
ref	0	t	#coq-Triples-t_3a_7
ref	0	trm_val	#coq-Triples-Syntax_2e_trm_val
ref	0	trm_val	#coq-Triples-Syntax_2e_trm_val
ref	0	trm_var	#coq-Triples-Syntax_2e_trm_var
ref	0	if_y_eq	#coq-Triples-if_y_eq_3a_14
ref	0	trm_val	#coq-Triples-Syntax_2e_trm_val
ref	0	w	#coq-Triples-w_3a_6
ref	0	t	#coq-Triples-t_3a_7
ref	0	trm_fun	#coq-Triples-Syntax_2e_trm_fun
ref	0	trm_fun	#coq-Triples-Syntax_2e_trm_fun
ref	0	if_y_eq	#coq-Triples-if_y_eq_3a_14
ref	0	aux	#coq-Triples-aux_3a_10
ref	0	trm_fix	#coq-Triples-Syntax_2e_trm_fix
ref	0	trm_fix	#coq-Triples-Syntax_2e_trm_fix
ref	0	if_y_eq	#coq-Triples-if_y_eq_3a_14
ref	0	if_y_eq	#coq-Triples-if_y_eq_3a_14
ref	0	aux	#coq-Triples-aux_3a_10
ref	0	trm_app	#coq-Triples-Syntax_2e_trm_app
ref	0	trm_app	#coq-Triples-Syntax_2e_trm_app
ref	0	aux	#coq-Triples-aux_3a_10
ref	0	aux	#coq-Triples-aux_3a_10
ref	0	trm_seq	#coq-Triples-Syntax_2e_trm_seq
ref	0	trm_seq	#coq-Triples-Syntax_2e_trm_seq
ref	0	aux	#coq-Triples-aux_3a_10
ref	0	aux	#coq-Triples-aux_3a_10
ref	0	trm_let	#coq-Triples-Syntax_2e_trm_let
ref	0	trm_let	#coq-Triples-Syntax_2e_trm_let
ref	0	aux	#coq-Triples-aux_3a_10
ref	0	if_y_eq	#coq-Triples-if_y_eq_3a_14
ref	0	aux	#coq-Triples-aux_3a_10
ref	0	trm_if	#coq-Triples-Syntax_2e_trm_if
ref	0	trm_if	#coq-Triples-Syntax_2e_trm_if
ref	0	aux	#coq-Triples-aux_3a_10
ref	0	aux	#coq-Triples-aux_3a_10
ref	0	aux	#coq-Triples-aux_3a_10
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
ref	0	val	#coq-Triples-Syntax_2e_val
ref	0	trm	#coq-Triples-Syntax_2e_trm
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
ref	0	val_loc	#coq-Triples-Syntax_2e_val_loc
ref	0	:	#coq-Triples-Syntax_2e_val_loc
ref	0	loc	#coq-Triples-Syntax_2e_val_loc
ref	0	>->	#coq-Triples-Syntax_2e_val_loc
ref	0	val	#coq-Triples-Syntax_2e_val_loc
ref	0	val_bool	#coq-Triples-Syntax_2e_val_bool
ref	0	:	#coq-Triples-Syntax_2e_val_bool
ref	0	bool	#coq-Triples-Syntax_2e_val_bool
ref	0	>->	#coq-Triples-Syntax_2e_val_bool
ref	0	val	#coq-Triples-Syntax_2e_val_bool
ref	0	val_int	#coq-Triples-Syntax_2e_val_int
ref	0	:	#coq-Triples-Syntax_2e_val_int
ref	0	Z	#coq-Triples-Syntax_2e_val_int
ref	0	>->	#coq-Triples-Syntax_2e_val_int
ref	0	val	#coq-Triples-Syntax_2e_val_int
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
ref	0	trm_val	#coq-Triples-Syntax_2e_trm_val
ref	0	:	#coq-Triples-Syntax_2e_trm_val
ref	0	val	#coq-Triples-Syntax_2e_trm_val
ref	0	>->	#coq-Triples-Syntax_2e_trm_val
ref	0	trm	#coq-Triples-Syntax_2e_trm_val
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
ref	0	trm_app	#coq-Triples-Syntax_2e_trm_app
ref	0	:	#coq-Triples-Syntax_2e_trm_app
ref	0	trm	#coq-Triples-Syntax_2e_trm_app
ref	0	>->	#coq-Triples-Syntax_2e_trm_app
ref	0	Funclass	#coq-Triples-Syntax_2e_trm_app
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
ref	0	Syntax	#coq-Triples-Syntax
ref	0	var	#coq-LibSepVar-var
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
ref	0	loc	#coq-LibSepReference-loc
ref	0	val	#coq-LibSepReference-val
ref	0	trm	#coq-LibSepReference-trm
ref	0	heap	#coq-LibSepReference-heap
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	big	coq-Triples-big
ref	0	heap	#coq-LibSepReference-heap
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	trm	#coq-LibSepReference-trm
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	heap	#coq-LibSepReference-heap
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	val	#coq-LibSepReference-val
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
def	0	big_val	coq-Triples-big_val
def	0	s	coq-Triples-s_3a_18
def	0	v	coq-Triples-v_3a_19
ref	0	big	@Triples
ref	0	s	#coq-Triples-s_3a_18
ref	0	trm_val	#coq-LibSepReference-trm_val
ref	0	v	#coq-Triples-v_3a_19
ref	0	s	#coq-Triples-s_3a_18
ref	0	v	#coq-Triples-v_3a_19
def	0	big_fun	coq-Triples-big_fun
def	0	s	coq-Triples-s_3a_20
def	0	x	coq-Triples-x_3a_21
def	0	t₁	coq-Triples-t1_3a_22
ref	0	big	@Triples
ref	0	s	#coq-Triples-s_3a_20
ref	0	trm_fun	#coq-LibSepReference-trm_fun
ref	0	x	#coq-Triples-x_3a_21
ref	0	t₁	#coq-Triples-t1_3a_22
ref	0	s	#coq-Triples-s_3a_20
ref	0	val_fun	#coq-LibSepReference-val_fun
ref	0	x	#coq-Triples-x_3a_21
ref	0	t₁	#coq-Triples-t1_3a_22
def	0	big_fix	coq-Triples-big_fix
def	0	s	coq-Triples-s_3a_23
def	0	f	coq-Triples-f_3a_24
def	0	x	coq-Triples-x_3a_25
def	0	t₁	coq-Triples-t1_3a_26
ref	0	big	@Triples
ref	0	s	#coq-Triples-s_3a_23
ref	0	trm_fix	#coq-LibSepReference-trm_fix
ref	0	f	#coq-Triples-f_3a_24
ref	0	x	#coq-Triples-x_3a_25
ref	0	t₁	#coq-Triples-t1_3a_26
ref	0	s	#coq-Triples-s_3a_23
ref	0	val_fix	#coq-LibSepReference-val_fix
ref	0	f	#coq-Triples-f_3a_24
ref	0	x	#coq-Triples-x_3a_25
ref	0	t₁	#coq-Triples-t1_3a_26
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
def	0	big_app_fun	coq-Triples-big_app_fun
def	0	s₁	coq-Triples-s1_3a_27
def	0	s₂	coq-Triples-s2_3a_28
def	0	v₁	coq-Triples-v1_3a_29
def	0	v₂	coq-Triples-v2_3a_30
def	0	x	coq-Triples-x_3a_31
def	0	t₁	coq-Triples-t1_3a_32
def	0	v	coq-Triples-v_3a_33
ref	0	v₁	#coq-Triples-v1_3a_29
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_fun	#coq-LibSepReference-val_fun
ref	0	x	#coq-Triples-x_3a_31
ref	0	t₁	#coq-Triples-t1_3a_32
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	big	@Triples
ref	0	s₁	#coq-Triples-s1_3a_27
ref	0	subst	#coq-LibSepReference-subst
ref	0	x	#coq-Triples-x_3a_31
ref	0	v₂	#coq-Triples-v2_3a_30
ref	0	t₁	#coq-Triples-t1_3a_32
ref	0	s₂	#coq-Triples-s2_3a_28
ref	0	v	#coq-Triples-v_3a_33
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	big	@Triples
ref	0	s₁	#coq-Triples-s1_3a_27
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	v₁	#coq-Triples-v1_3a_29
ref	0	v₂	#coq-Triples-v2_3a_30
ref	0	s₂	#coq-Triples-s2_3a_28
ref	0	v	#coq-Triples-v_3a_33
def	0	big_app_fix	coq-Triples-big_app_fix
def	0	s₁	coq-Triples-s1_3a_34
def	0	s₂	coq-Triples-s2_3a_35
def	0	v₁	coq-Triples-v1_3a_36
def	0	v₂	coq-Triples-v2_3a_37
def	0	f	coq-Triples-f_3a_38
def	0	x	coq-Triples-x_3a_39
def	0	t₁	coq-Triples-t1_3a_40
def	0	v	coq-Triples-v_3a_41
ref	0	v₁	#coq-Triples-v1_3a_36
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_fix	#coq-LibSepReference-val_fix
ref	0	f	#coq-Triples-f_3a_38
ref	0	x	#coq-Triples-x_3a_39
ref	0	t₁	#coq-Triples-t1_3a_40
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	big	@Triples
ref	0	s₁	#coq-Triples-s1_3a_34
ref	0	subst	#coq-LibSepReference-subst
ref	0	x	#coq-Triples-x_3a_39
ref	0	v₂	#coq-Triples-v2_3a_37
ref	0	subst	#coq-LibSepReference-subst
ref	0	f	#coq-Triples-f_3a_38
ref	0	v₁	#coq-Triples-v1_3a_36
ref	0	t₁	#coq-Triples-t1_3a_40
ref	0	s₂	#coq-Triples-s2_3a_35
ref	0	v	#coq-Triples-v_3a_41
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	big	@Triples
ref	0	s₁	#coq-Triples-s1_3a_34
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	v₁	#coq-Triples-v1_3a_36
ref	0	v₂	#coq-Triples-v2_3a_37
ref	0	s₂	#coq-Triples-s2_3a_35
ref	0	v	#coq-Triples-v_3a_41
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
def	0	big_seq	coq-Triples-big_seq
def	0	s₁	coq-Triples-s1_3a_42
def	0	s₂	coq-Triples-s2_3a_43
def	0	s₃	coq-Triples-s3_3a_44
def	0	t₁	coq-Triples-t1_3a_45
def	0	t₂	coq-Triples-t2_3a_46
def	0	v₁	coq-Triples-v1_3a_47
def	0	v	coq-Triples-v_3a_48
ref	0	big	@Triples
ref	0	s₁	#coq-Triples-s1_3a_42
ref	0	t₁	#coq-Triples-t1_3a_45
ref	0	s₂	#coq-Triples-s2_3a_43
ref	0	v₁	#coq-Triples-v1_3a_47
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	big	@Triples
ref	0	s₂	#coq-Triples-s2_3a_43
ref	0	t₂	#coq-Triples-t2_3a_46
ref	0	s₃	#coq-Triples-s3_3a_44
ref	0	v	#coq-Triples-v_3a_48
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	big	@Triples
ref	0	s₁	#coq-Triples-s1_3a_42
ref	0	trm_seq	#coq-LibSepReference-trm_seq
ref	0	t₁	#coq-Triples-t1_3a_45
ref	0	t₂	#coq-Triples-t2_3a_46
ref	0	s₃	#coq-Triples-s3_3a_44
ref	0	v	#coq-Triples-v_3a_48
def	0	big_let	coq-Triples-big_let
def	0	s₁	coq-Triples-s1_3a_49
def	0	s₂	coq-Triples-s2_3a_50
def	0	s₃	coq-Triples-s3_3a_51
def	0	x	coq-Triples-x_3a_52
def	0	t₁	coq-Triples-t1_3a_53
def	0	t₂	coq-Triples-t2_3a_54
def	0	v₁	coq-Triples-v1_3a_55
def	0	r	coq-Triples-r_3a_56
ref	0	big	@Triples
ref	0	s₁	#coq-Triples-s1_3a_49
ref	0	t₁	#coq-Triples-t1_3a_53
ref	0	s₂	#coq-Triples-s2_3a_50
ref	0	v₁	#coq-Triples-v1_3a_55
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	big	@Triples
ref	0	s₂	#coq-Triples-s2_3a_50
ref	0	subst	#coq-LibSepReference-subst
ref	0	x	#coq-Triples-x_3a_52
ref	0	v₁	#coq-Triples-v1_3a_55
ref	0	t₂	#coq-Triples-t2_3a_54
ref	0	s₃	#coq-Triples-s3_3a_51
ref	0	r	#coq-Triples-r_3a_56
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	big	@Triples
ref	0	s₁	#coq-Triples-s1_3a_49
ref	0	trm_let	#coq-LibSepReference-trm_let
ref	0	x	#coq-Triples-x_3a_52
ref	0	t₁	#coq-Triples-t1_3a_53
ref	0	t₂	#coq-Triples-t2_3a_54
ref	0	s₃	#coq-Triples-s3_3a_51
ref	0	r	#coq-Triples-r_3a_56
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
def	0	big_if	coq-Triples-big_if
def	0	s₁	coq-Triples-s1_3a_57
def	0	s₂	coq-Triples-s2_3a_58
def	0	b	coq-Triples-b_3a_59
def	0	v	coq-Triples-v_3a_60
def	0	t₁	coq-Triples-t1_3a_61
def	0	t₂	coq-Triples-t2_3a_62
ref	0	big	@Triples
ref	0	s₁	#coq-Triples-s1_3a_57
ref	0	b	#coq-Triples-b_3a_59
ref	0	t₁	#coq-Triples-t1_3a_61
ref	0	t₂	#coq-Triples-t2_3a_62
ref	0	s₂	#coq-Triples-s2_3a_58
ref	0	v	#coq-Triples-v_3a_60
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	big	@Triples
ref	0	s₁	#coq-Triples-s1_3a_57
ref	0	trm_if	#coq-LibSepReference-trm_if
ref	0	val_bool	#coq-LibSepReference-val_bool
ref	0	b	#coq-Triples-b_3a_59
ref	0	t₁	#coq-Triples-t1_3a_61
ref	0	t₂	#coq-Triples-t2_3a_62
ref	0	s₂	#coq-Triples-s2_3a_58
ref	0	v	#coq-Triples-v_3a_60
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
def	0	big_add	coq-Triples-big_add
def	0	s	coq-Triples-s_3a_63
def	0	n₁	coq-Triples-n1_3a_64
def	0	n₂	coq-Triples-n2_3a_65
ref	0	big	@Triples
ref	0	s	#coq-Triples-s_3a_63
ref	0	val_add	#coq-LibSepReference-val_add
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	n₁	#coq-Triples-n1_3a_64
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	n₂	#coq-Triples-n2_3a_65
ref	0	s	#coq-Triples-s_3a_63
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	n₁	#coq-Triples-n1_3a_64
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	n₂	#coq-Triples-n2_3a_65
def	0	big_div	coq-Triples-big_div
def	0	s	coq-Triples-s_3a_66
def	0	n₁	coq-Triples-n1_3a_67
def	0	n₂	coq-Triples-n2_3a_68
ref	0	n₂	#coq-Triples-n2_3a_68
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	big	@Triples
ref	0	s	#coq-Triples-s_3a_66
ref	0	val_div	#coq-LibSepReference-val_div
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	n₁	#coq-Triples-n1_3a_67
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	n₂	#coq-Triples-n2_3a_68
ref	0	s	#coq-Triples-s_3a_66
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	Z.quot	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z.quot
ref	0	n₁	#coq-Triples-n1_3a_67
ref	0	n₂	#coq-Triples-n2_3a_68
def	0	big_rand	coq-Triples-big_rand
def	0	s	coq-Triples-s_3a_69
def	0	n	coq-Triples-n_3a_70
def	0	n₁	coq-Triples-n1_3a_71
ref	0	n₁	#coq-Triples-n1_3a_71
ref	0	n	#coq-Triples-n_3a_70
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	big	@Triples
ref	0	s	#coq-Triples-s_3a_69
ref	0	val_rand	#coq-LibSepReference-val_rand
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	n	#coq-Triples-n_3a_70
ref	0	s	#coq-Triples-s_3a_69
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	n₁	#coq-Triples-n1_3a_71
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
def	0	big_ref	coq-Triples-big_ref
def	0	s	coq-Triples-s_3a_72
def	0	v	coq-Triples-v_3a_73
def	0	p	coq-Triples-p_3a_74
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	Fmap.indom	@LibSepReference
ref	0	s	#coq-Triples-s_3a_72
ref	0	p	#coq-Triples-p_3a_74
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	big	@Triples
ref	0	s	#coq-Triples-s_3a_72
ref	0	val_ref	#coq-LibSepReference-val_ref
ref	0	v	#coq-Triples-v_3a_73
ref	0	Fmap.update	@LibSepReference
ref	0	s	#coq-Triples-s_3a_72
ref	0	p	#coq-Triples-p_3a_74
ref	0	v	#coq-Triples-v_3a_73
ref	0	val_loc	#coq-LibSepReference-val_loc
ref	0	p	#coq-Triples-p_3a_74
def	0	big_get	coq-Triples-big_get
def	0	s	coq-Triples-s_3a_75
def	0	p	coq-Triples-p_3a_76
ref	0	Fmap.indom	@LibSepReference
ref	0	s	#coq-Triples-s_3a_75
ref	0	p	#coq-Triples-p_3a_76
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	big	@Triples
ref	0	s	#coq-Triples-s_3a_75
ref	0	val_get	#coq-LibSepReference-val_get
ref	0	val_loc	#coq-LibSepReference-val_loc
ref	0	p	#coq-Triples-p_3a_76
ref	0	s	#coq-Triples-s_3a_75
ref	0	Fmap.read	@LibSepReference
ref	0	s	#coq-Triples-s_3a_75
ref	0	p	#coq-Triples-p_3a_76
def	0	big_set	coq-Triples-big_set
def	0	s	coq-Triples-s_3a_77
def	0	p	coq-Triples-p_3a_78
def	0	v	coq-Triples-v_3a_79
ref	0	Fmap.indom	@LibSepReference
ref	0	s	#coq-Triples-s_3a_77
ref	0	p	#coq-Triples-p_3a_78
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	big	@Triples
ref	0	s	#coq-Triples-s_3a_77
ref	0	val_set	#coq-LibSepReference-val_set
ref	0	val_loc	#coq-LibSepReference-val_loc
ref	0	p	#coq-Triples-p_3a_78
ref	0	v	#coq-Triples-v_3a_79
ref	0	Fmap.update	@LibSepReference
ref	0	s	#coq-Triples-s_3a_77
ref	0	p	#coq-Triples-p_3a_78
ref	0	v	#coq-Triples-v_3a_79
ref	0	val_unit	#coq-LibSepReference-val_unit
def	0	big_free	coq-Triples-big_free
def	0	s	coq-Triples-s_3a_80
def	0	p	coq-Triples-p_3a_81
ref	0	Fmap.indom	@LibSepReference
ref	0	s	#coq-Triples-s_3a_80
ref	0	p	#coq-Triples-p_3a_81
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	big	@Triples
ref	0	s	#coq-Triples-s_3a_80
ref	0	val_free	#coq-LibSepReference-val_free
ref	0	val_loc	#coq-LibSepReference-val_loc
ref	0	p	#coq-Triples-p_3a_81
ref	0	Fmap.remove	@LibSepReference
ref	0	s	#coq-Triples-s_3a_80
ref	0	p	#coq-Triples-p_3a_81
ref	0	val_unit	#coq-LibSepReference-val_unit
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
ref	0	val	#coq-LibSepReference-val
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	heap	#coq-LibSepReference-heap
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
def	0	eval	coq-Triples-eval
ref	0	heap	#coq-LibSepReference-heap
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	trm	#coq-LibSepReference-trm
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	val	#coq-LibSepReference-val
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	heap	#coq-LibSepReference-heap
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
"#

/-- Links of the Coq block `(links := 22)`. -/
def b22 : String := r#"
def	0	eval_val	coq-Triples-eval_val
def	0	s	coq-Triples-s_3a_84
def	0	v	coq-Triples-v_3a_85
def	0	Q	coq-Triples-Q_3a_86
ref	0	Q	#coq-Triples-Q_3a_86
ref	0	v	#coq-Triples-v_3a_85
ref	0	s	#coq-Triples-s_3a_84
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	eval	@Triples
ref	0	s	#coq-Triples-s_3a_84
ref	0	trm_val	#coq-LibSepReference-trm_val
ref	0	v	#coq-Triples-v_3a_85
ref	0	Q	#coq-Triples-Q_3a_86
def	0	eval_fun	coq-Triples-eval_fun
def	0	s	coq-Triples-s_3a_87
def	0	x	coq-Triples-x_3a_88
def	0	t₁	coq-Triples-t1_3a_89
def	0	Q	coq-Triples-Q_3a_90
ref	0	Q	#coq-Triples-Q_3a_90
ref	0	val_fun	#coq-LibSepReference-val_fun
ref	0	x	#coq-Triples-x_3a_88
ref	0	t₁	#coq-Triples-t1_3a_89
ref	0	s	#coq-Triples-s_3a_87
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	eval	@Triples
ref	0	s	#coq-Triples-s_3a_87
ref	0	trm_fun	#coq-LibSepReference-trm_fun
ref	0	x	#coq-Triples-x_3a_88
ref	0	t₁	#coq-Triples-t1_3a_89
ref	0	Q	#coq-Triples-Q_3a_90
def	0	eval_fix	coq-Triples-eval_fix
def	0	s	coq-Triples-s_3a_91
def	0	f	coq-Triples-f_3a_92
def	0	x	coq-Triples-x_3a_93
def	0	t₁	coq-Triples-t1_3a_94
def	0	Q	coq-Triples-Q_3a_95
ref	0	Q	#coq-Triples-Q_3a_95
ref	0	val_fix	#coq-LibSepReference-val_fix
ref	0	f	#coq-Triples-f_3a_92
ref	0	x	#coq-Triples-x_3a_93
ref	0	t₁	#coq-Triples-t1_3a_94
ref	0	s	#coq-Triples-s_3a_91
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	eval	@Triples
ref	0	s	#coq-Triples-s_3a_91
ref	0	trm_fix	#coq-LibSepReference-trm_fix
ref	0	f	#coq-Triples-f_3a_92
ref	0	x	#coq-Triples-x_3a_93
ref	0	t₁	#coq-Triples-t1_3a_94
ref	0	Q	#coq-Triples-Q_3a_95
"#

/-- Links of the Coq block `(links := 23)`. -/
def b23 : String := r#"
def	0	eval_app_fun	coq-Triples-eval_app_fun
def	0	s₁	coq-Triples-s1_3a_96
def	0	v₁	coq-Triples-v1_3a_97
def	0	v₂	coq-Triples-v2_3a_98
def	0	x	coq-Triples-x_3a_99
def	0	t₁	coq-Triples-t1_3a_100
def	0	Q	coq-Triples-Q_3a_101
ref	0	v₁	#coq-Triples-v1_3a_97
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_fun	#coq-LibSepReference-val_fun
ref	0	x	#coq-Triples-x_3a_99
ref	0	t₁	#coq-Triples-t1_3a_100
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	eval	@Triples
ref	0	s₁	#coq-Triples-s1_3a_96
ref	0	subst	#coq-LibSepReference-subst
ref	0	x	#coq-Triples-x_3a_99
ref	0	v₂	#coq-Triples-v2_3a_98
ref	0	t₁	#coq-Triples-t1_3a_100
ref	0	Q	#coq-Triples-Q_3a_101
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	eval	@Triples
ref	0	s₁	#coq-Triples-s1_3a_96
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	v₁	#coq-Triples-v1_3a_97
ref	0	v₂	#coq-Triples-v2_3a_98
ref	0	Q	#coq-Triples-Q_3a_101
def	0	eval_app_fix	coq-Triples-eval_app_fix
def	0	s	coq-Triples-s_3a_102
def	0	v₁	coq-Triples-v1_3a_103
def	0	v₂	coq-Triples-v2_3a_104
def	0	f	coq-Triples-f_3a_105
def	0	x	coq-Triples-x_3a_106
def	0	t₁	coq-Triples-t1_3a_107
def	0	Q	coq-Triples-Q_3a_108
ref	0	v₁	#coq-Triples-v1_3a_103
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_fix	#coq-LibSepReference-val_fix
ref	0	f	#coq-Triples-f_3a_105
ref	0	x	#coq-Triples-x_3a_106
ref	0	t₁	#coq-Triples-t1_3a_107
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	eval	@Triples
ref	0	s	#coq-Triples-s_3a_102
ref	0	subst	#coq-LibSepReference-subst
ref	0	x	#coq-Triples-x_3a_106
ref	0	v₂	#coq-Triples-v2_3a_104
ref	0	subst	#coq-LibSepReference-subst
ref	0	f	#coq-Triples-f_3a_105
ref	0	v₁	#coq-Triples-v1_3a_103
ref	0	t₁	#coq-Triples-t1_3a_107
ref	0	Q	#coq-Triples-Q_3a_108
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	eval	@Triples
ref	0	s	#coq-Triples-s_3a_102
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	v₁	#coq-Triples-v1_3a_103
ref	0	v₂	#coq-Triples-v2_3a_104
ref	0	Q	#coq-Triples-Q_3a_108
"#

/-- Links of the Coq block `(links := 24)`. -/
def b24 : String := r#"
def	0	eval_seq	coq-Triples-eval_seq
def	0	Q₁	coq-Triples-Q1_3a_109
def	0	s	coq-Triples-s_3a_110
def	0	t₁	coq-Triples-t1_3a_111
def	0	t₂	coq-Triples-t2_3a_112
def	0	Q	coq-Triples-Q_3a_113
ref	0	eval	@Triples
ref	0	s	#coq-Triples-s_3a_110
ref	0	t₁	#coq-Triples-t1_3a_111
ref	0	Q₁	#coq-Triples-Q1_3a_109
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	v₁	coq-Triples-v1_3a_114
def	0	s₂	coq-Triples-s2_3a_115
ref	0	Q₁	#coq-Triples-Q1_3a_109
ref	0	v₁	#coq-Triples-v1_3a_114
ref	0	s₂	#coq-Triples-s2_3a_115
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	eval	@Triples
ref	0	s₂	#coq-Triples-s2_3a_115
ref	0	t₂	#coq-Triples-t2_3a_112
ref	0	Q	#coq-Triples-Q_3a_113
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	eval	@Triples
ref	0	s	#coq-Triples-s_3a_110
ref	0	trm_seq	#coq-LibSepReference-trm_seq
ref	0	t₁	#coq-Triples-t1_3a_111
ref	0	t₂	#coq-Triples-t2_3a_112
ref	0	Q	#coq-Triples-Q_3a_113
def	0	eval_let	coq-Triples-eval_let
def	0	Q₁	coq-Triples-Q1_3a_116
def	0	s	coq-Triples-s_3a_117
def	0	x	coq-Triples-x_3a_118
def	0	t₁	coq-Triples-t1_3a_119
def	0	t₂	coq-Triples-t2_3a_120
def	0	Q	coq-Triples-Q_3a_121
ref	0	eval	@Triples
ref	0	s	#coq-Triples-s_3a_117
ref	0	t₁	#coq-Triples-t1_3a_119
ref	0	Q₁	#coq-Triples-Q1_3a_116
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	v₁	coq-Triples-v1_3a_122
def	0	s₂	coq-Triples-s2_3a_123
ref	0	Q₁	#coq-Triples-Q1_3a_116
ref	0	v₁	#coq-Triples-v1_3a_122
ref	0	s₂	#coq-Triples-s2_3a_123
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	eval	@Triples
ref	0	s₂	#coq-Triples-s2_3a_123
ref	0	subst	#coq-LibSepReference-subst
ref	0	x	#coq-Triples-x_3a_118
ref	0	v₁	#coq-Triples-v1_3a_122
ref	0	t₂	#coq-Triples-t2_3a_120
ref	0	Q	#coq-Triples-Q_3a_121
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	eval	@Triples
ref	0	s	#coq-Triples-s_3a_117
ref	0	trm_let	#coq-LibSepReference-trm_let
ref	0	x	#coq-Triples-x_3a_118
ref	0	t₁	#coq-Triples-t1_3a_119
ref	0	t₂	#coq-Triples-t2_3a_120
ref	0	Q	#coq-Triples-Q_3a_121
"#

/-- Links of the Coq block `(links := 25)`. -/
def b25 : String := r#"
def	0	eval_if	coq-Triples-eval_if
def	0	s	coq-Triples-s_3a_124
def	0	b	coq-Triples-b_3a_125
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
def	0	t₁	coq-Triples-t1_3a_126
def	0	t₂	coq-Triples-t2_3a_127
def	0	Q	coq-Triples-Q_3a_128
ref	0	eval	@Triples
ref	0	s	#coq-Triples-s_3a_124
ref	0	b	#coq-Triples-b_3a_125
ref	0	t₁	#coq-Triples-t1_3a_126
ref	0	t₂	#coq-Triples-t2_3a_127
ref	0	Q	#coq-Triples-Q_3a_128
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	eval	@Triples
ref	0	s	#coq-Triples-s_3a_124
ref	0	trm_if	#coq-LibSepReference-trm_if
ref	0	val_bool	#coq-LibSepReference-val_bool
ref	0	b	#coq-Triples-b_3a_125
ref	0	t₁	#coq-Triples-t1_3a_126
ref	0	t₂	#coq-Triples-t2_3a_127
ref	0	Q	#coq-Triples-Q_3a_128
"#

/-- Links of the Coq block `(links := 26)`. -/
def b26 : String := r#"
def	0	eval_add	coq-Triples-eval_add
def	0	s	coq-Triples-s_3a_129
def	0	n₁	coq-Triples-n1_3a_130
def	0	n₂	coq-Triples-n2_3a_131
def	0	Q	coq-Triples-Q_3a_132
ref	0	Q	#coq-Triples-Q_3a_132
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	n₁	#coq-Triples-n1_3a_130
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	n₂	#coq-Triples-n2_3a_131
ref	0	s	#coq-Triples-s_3a_129
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	eval	@Triples
ref	0	s	#coq-Triples-s_3a_129
ref	0	val_add	#coq-LibSepReference-val_add
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	n₁	#coq-Triples-n1_3a_130
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	n₂	#coq-Triples-n2_3a_131
ref	0	Q	#coq-Triples-Q_3a_132
def	0	eval_div	coq-Triples-eval_div
def	0	s	coq-Triples-s_3a_133
def	0	n₁	coq-Triples-n1_3a_134
def	0	n₂	coq-Triples-n2_3a_135
def	0	Q	coq-Triples-Q_3a_136
ref	0	n₂	#coq-Triples-n2_3a_135
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-Triples-Q_3a_136
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	Z.quot	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z.quot
ref	0	n₁	#coq-Triples-n1_3a_134
ref	0	n₂	#coq-Triples-n2_3a_135
ref	0	s	#coq-Triples-s_3a_133
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	eval	@Triples
ref	0	s	#coq-Triples-s_3a_133
ref	0	val_div	#coq-LibSepReference-val_div
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	n₁	#coq-Triples-n1_3a_134
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	n₂	#coq-Triples-n2_3a_135
ref	0	Q	#coq-Triples-Q_3a_136
def	0	eval_rand	coq-Triples-eval_rand
def	0	s	coq-Triples-s_3a_137
def	0	n	coq-Triples-n_3a_138
def	0	Q	coq-Triples-Q_3a_139
ref	0	n	#coq-Triples-n_3a_138
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	n₁	coq-Triples-n1_3a_140
ref	0	n₁	#coq-Triples-n1_3a_140
ref	0	n	#coq-Triples-n_3a_138
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-Triples-Q_3a_139
ref	0	n₁	#coq-Triples-n1_3a_140
ref	0	s	#coq-Triples-s_3a_137
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	eval	@Triples
ref	0	s	#coq-Triples-s_3a_137
ref	0	val_rand	#coq-LibSepReference-val_rand
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	n	#coq-Triples-n_3a_138
ref	0	Q	#coq-Triples-Q_3a_139
"#

/-- Links of the Coq block `(links := 27)`. -/
def b27 : String := r#"
def	0	eval_ref	coq-Triples-eval_ref
def	0	s	coq-Triples-s_3a_141
def	0	v	coq-Triples-v_3a_142
def	0	Q	coq-Triples-Q_3a_143
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	p	coq-Triples-p_3a_144
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	Fmap.indom	@LibSepReference
ref	0	s	#coq-Triples-s_3a_141
ref	0	p	#coq-Triples-p_3a_144
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-Triples-Q_3a_143
ref	0	val_loc	#coq-LibSepReference-val_loc
ref	0	p	#coq-Triples-p_3a_144
ref	0	Fmap.update	@LibSepReference
ref	0	s	#coq-Triples-s_3a_141
ref	0	p	#coq-Triples-p_3a_144
ref	0	v	#coq-Triples-v_3a_142
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	eval	@Triples
ref	0	s	#coq-Triples-s_3a_141
ref	0	val_ref	#coq-LibSepReference-val_ref
ref	0	v	#coq-Triples-v_3a_142
ref	0	Q	#coq-Triples-Q_3a_143
def	0	eval_get	coq-Triples-eval_get
def	0	s	coq-Triples-s_3a_145
def	0	p	coq-Triples-p_3a_146
def	0	Q	coq-Triples-Q_3a_147
ref	0	Fmap.indom	@LibSepReference
ref	0	s	#coq-Triples-s_3a_145
ref	0	p	#coq-Triples-p_3a_146
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-Triples-Q_3a_147
ref	0	Fmap.read	@LibSepReference
ref	0	s	#coq-Triples-s_3a_145
ref	0	p	#coq-Triples-p_3a_146
ref	0	s	#coq-Triples-s_3a_145
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	eval	@Triples
ref	0	s	#coq-Triples-s_3a_145
ref	0	val_get	#coq-LibSepReference-val_get
ref	0	val_loc	#coq-LibSepReference-val_loc
ref	0	p	#coq-Triples-p_3a_146
ref	0	Q	#coq-Triples-Q_3a_147
def	0	eval_set	coq-Triples-eval_set
def	0	s	coq-Triples-s_3a_148
def	0	p	coq-Triples-p_3a_149
def	0	v	coq-Triples-v_3a_150
def	0	Q	coq-Triples-Q_3a_151
ref	0	Fmap.indom	@LibSepReference
ref	0	s	#coq-Triples-s_3a_148
ref	0	p	#coq-Triples-p_3a_149
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-Triples-Q_3a_151
ref	0	val_unit	#coq-LibSepReference-val_unit
ref	0	Fmap.update	@LibSepReference
ref	0	s	#coq-Triples-s_3a_148
ref	0	p	#coq-Triples-p_3a_149
ref	0	v	#coq-Triples-v_3a_150
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	eval	@Triples
ref	0	s	#coq-Triples-s_3a_148
ref	0	val_set	#coq-LibSepReference-val_set
ref	0	val_loc	#coq-LibSepReference-val_loc
ref	0	p	#coq-Triples-p_3a_149
ref	0	v	#coq-Triples-v_3a_150
ref	0	Q	#coq-Triples-Q_3a_151
def	0	eval_free	coq-Triples-eval_free
def	0	s	coq-Triples-s_3a_152
def	0	p	coq-Triples-p_3a_153
def	0	Q	coq-Triples-Q_3a_154
ref	0	Fmap.indom	@LibSepReference
ref	0	s	#coq-Triples-s_3a_152
ref	0	p	#coq-Triples-p_3a_153
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-Triples-Q_3a_154
ref	0	val_unit	#coq-LibSepReference-val_unit
ref	0	Fmap.remove	@LibSepReference
ref	0	s	#coq-Triples-s_3a_152
ref	0	p	#coq-Triples-p_3a_153
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	eval	@Triples
ref	0	s	#coq-Triples-s_3a_152
ref	0	val_free	#coq-LibSepReference-val_free
ref	0	val_loc	#coq-LibSepReference-val_loc
ref	0	p	#coq-Triples-p_3a_153
ref	0	Q	#coq-Triples-Q_3a_154
"#

/-- Links of the Coq block `(links := 28)`. -/
def b28 : String := r#"
def	0	triple	coq-Triples-triple
def	0	t	coq-Triples-t_3a_155
ref	0	trm	#coq-LibSepReference-trm
def	0	H	coq-Triples-H_3a_156
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
def	0	Q	coq-Triples-Q_3a_157
ref	0	val	#coq-LibSepReference-val
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
def	0	s	coq-Triples-s_3a_158
ref	0	H	#coq-Triples-H_3a_156
ref	0	s	#coq-Triples-s_3a_158
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	eval	#coq-Triples-eval
ref	0	s	#coq-Triples-s_3a_158
ref	0	t	#coq-Triples-t_3a_155
ref	0	Q	#coq-Triples-Q_3a_157
"#

/-- Links of the Coq block `(links := 29)`. -/
def b29 : String := r#"
def	0	StructuralRules	coq-Triples-StructuralRules
"#

/-- Links of the Coq block `(links := 30)`. -/
def b30 : String := r#"
def	0	triple_frame	coq-Triples-StructuralRules_2e_triple_frame
def	0	t	coq-Triples-t_3a_159
def	0	H	coq-Triples-H_3a_160
def	0	Q	coq-Triples-Q_3a_161
def	0	H'	coq-Triples-H_27__3a_162
ref	0	triple	#coq-Triples-triple
ref	0	t	#coq-Triples-t_3a_159
ref	0	H	#coq-Triples-H_3a_160
ref	0	Q	#coq-Triples-Q_3a_161
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-Triples-triple
ref	0	t	#coq-Triples-t_3a_159
ref	0	H	#coq-Triples-H_3a_160
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H'	#coq-Triples-H_27__3a_162
ref	0	Q	#coq-Triples-Q_3a_161
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	H'	#coq-Triples-H_27__3a_162
"#

/-- Links of the Coq block `(links := 31)`. -/
def b31 : String := r#"
def	0	triple_conseq	coq-Triples-StructuralRules_2e_triple_conseq
def	0	t	coq-Triples-t_3a_165
def	0	H'	coq-Triples-H_27__3a_166
def	0	Q'	coq-Triples-Q_27__3a_167
def	0	H	coq-Triples-H_3a_168
def	0	Q	coq-Triples-Q_3a_169
ref	0	triple	#coq-Triples-triple
ref	0	t	#coq-Triples-t_3a_165
ref	0	H'	#coq-Triples-H_27__3a_166
ref	0	Q'	#coq-Triples-Q_27__3a_167
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-Triples-H_3a_168
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H'	#coq-Triples-H_27__3a_166
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q'	#coq-Triples-Q_27__3a_167
ref	0	===>	#coq-LibSepReference-9351a4f098e275023c32e0091e608189
ref	0	Q	#coq-Triples-Q_3a_169
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-Triples-triple
ref	0	t	#coq-Triples-t_3a_165
ref	0	H	#coq-Triples-H_3a_168
ref	0	Q	#coq-Triples-Q_3a_169
"#

/-- Links of the Coq block `(links := 32)`. -/
def b32 : String := r#"
def	0	triple_hpure	coq-Triples-StructuralRules_2e_triple_hpure
def	0	t	coq-Triples-t_3a_172
def	0	P	coq-Triples-P_3a_173
def	0	H	coq-Triples-H_3a_174
def	0	Q	coq-Triples-Q_3a_175
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Triples-P_3a_173
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-Triples-triple
ref	0	t	#coq-Triples-t_3a_172
ref	0	H	#coq-Triples-H_3a_174
ref	0	Q	#coq-Triples-Q_3a_175
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-Triples-triple
ref	0	t	#coq-Triples-t_3a_172
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	P	#coq-Triples-P_3a_173
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H	#coq-Triples-H_3a_174
ref	0	Q	#coq-Triples-Q_3a_175
"#

/-- Links of the Coq block `(links := 33)`. -/
def b33 : String := r#"
def	0	triple_hexists	coq-Triples-StructuralRules_2e_triple_hexists
def	0	t	coq-Triples-t_3a_178
def	0	A	coq-Triples-A_3a_179
def	0	J	coq-Triples-J_3a_180
ref	0	A	#coq-Triples-A_3a_179
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
def	0	Q	coq-Triples-Q_3a_181
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	x	coq-Triples-x_3a_182
ref	0	triple	#coq-Triples-triple
ref	0	t	#coq-Triples-t_3a_178
ref	0	J	#coq-Triples-J_3a_180
ref	0	x	#coq-Triples-x_3a_182
ref	0	Q	#coq-Triples-Q_3a_181
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-Triples-triple
ref	0	t	#coq-Triples-t_3a_178
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	x	coq-Triples-x_3a_183
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	J	#coq-Triples-J_3a_180
ref	0	x	#coq-Triples-x_3a_183
ref	0	Q	#coq-Triples-Q_3a_181
"#

/-- Links of the Coq block `(links := 34)`. -/
def b34 : String := r#"
def	0	triple_conseq_frame	coq-Triples-StructuralRules_2e_triple_conseq_frame
def	0	H₂	coq-Triples-H2_3a_186
def	0	H₁	coq-Triples-H1_3a_187
def	0	Q₁	coq-Triples-Q1_3a_188
def	0	t	coq-Triples-t_3a_189
def	0	H	coq-Triples-H_3a_190
def	0	Q	coq-Triples-Q_3a_191
ref	0	triple	#coq-Triples-triple
ref	0	t	#coq-Triples-t_3a_189
ref	0	H₁	#coq-Triples-H1_3a_187
ref	0	Q₁	#coq-Triples-Q1_3a_188
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-Triples-H_3a_190
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H₁	#coq-Triples-H1_3a_187
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H₂	#coq-Triples-H2_3a_186
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q₁	#coq-Triples-Q1_3a_188
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	H₂	#coq-Triples-H2_3a_186
ref	0	===>	#coq-LibSepReference-9351a4f098e275023c32e0091e608189
ref	0	Q	#coq-Triples-Q_3a_191
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-Triples-triple
ref	0	t	#coq-Triples-t_3a_189
ref	0	H	#coq-Triples-H_3a_190
ref	0	Q	#coq-Triples-Q_3a_191
"#

/-- Links of the Coq block `(links := 35)`. -/
def b35 : String := r#"
def	0	triple_hpure'	coq-Triples-StructuralRules_2e_triple_hpure_27_
def	0	t	coq-Triples-t_3a_192
def	0	P	coq-Triples-P_3a_193
def	0	Q	coq-Triples-Q_3a_194
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Triples-P_3a_193
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-Triples-triple
ref	0	t	#coq-Triples-t_3a_192
ref	0	\[]	#coq-LibSepReference-0a700e54c124035039013e87e1a2bcaa
ref	0	Q	#coq-Triples-Q_3a_194
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-Triples-triple
ref	0	t	#coq-Triples-t_3a_192
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	P	#coq-Triples-P_3a_193
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	Q	#coq-Triples-Q_3a_194
"#

/-- Links of the Coq block `(links := 36)`. -/
def b36 : String := r#"
ref	0	StructuralRules	#coq-Triples-StructuralRules
"#

/-- Links of the Coq block `(links := 37)`. -/
def b37 : String := r#"
def	0	eval_conseq	coq-Triples-eval_conseq
def	0	s	coq-Triples-s_3a_195
def	0	t	coq-Triples-t_3a_196
def	0	Q₁	coq-Triples-Q1_3a_197
def	0	Q₂	coq-Triples-Q2_3a_198
ref	0	eval	#coq-Triples-eval
ref	0	s	#coq-Triples-s_3a_195
ref	0	t	#coq-Triples-t_3a_196
ref	0	Q₁	#coq-Triples-Q1_3a_197
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q₁	#coq-Triples-Q1_3a_197
ref	0	===>	#coq-LibSepReference-9351a4f098e275023c32e0091e608189
ref	0	Q₂	#coq-Triples-Q2_3a_198
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	eval	#coq-Triples-eval
ref	0	s	#coq-Triples-s_3a_195
ref	0	t	#coq-Triples-t_3a_196
ref	0	Q₂	#coq-Triples-Q2_3a_198
def	0	v	coq-Triples-v_3a_199
def	0	h	coq-Triples-h_3a_200
ref	0	v	#coq-Triples-v_3a_199
ref	0	h	#coq-Triples-h_3a_200
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	v	#coq-Triples-v_3a_199
ref	0	h	#coq-Triples-h_3a_200
"#

/-- Links of the Coq block `(links := 38)`. -/
def b38 : String := r#"
def	0	triple_conseq	coq-Triples-triple_conseq
def	0	t	coq-Triples-t_3a_203
def	0	H'	coq-Triples-H_27__3a_204
def	0	Q'	coq-Triples-Q_27__3a_205
def	0	H	coq-Triples-H_3a_206
def	0	Q	coq-Triples-Q_3a_207
ref	0	triple	#coq-Triples-triple
ref	0	t	#coq-Triples-t_3a_203
ref	0	H'	#coq-Triples-H_27__3a_204
ref	0	Q'	#coq-Triples-Q_27__3a_205
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-Triples-H_3a_206
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H'	#coq-Triples-H_27__3a_204
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q'	#coq-Triples-Q_27__3a_205
ref	0	===>	#coq-LibSepReference-9351a4f098e275023c32e0091e608189
ref	0	Q	#coq-Triples-Q_3a_207
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-Triples-triple
ref	0	t	#coq-Triples-t_3a_203
ref	0	H	#coq-Triples-H_3a_206
ref	0	Q	#coq-Triples-Q_3a_207
ref	0	triple	#coq-Triples-triple
ref	0	eval_conseq	#coq-Triples-eval_conseq
"#

/-- Links of the Coq block `(links := 39)`. -/
def b39 : String := r#"
def	0	eval_frame	coq-Triples-eval_frame
def	0	h₁	coq-Triples-h1_3a_208
def	0	h₂	coq-Triples-h2_3a_209
def	0	t	coq-Triples-t_3a_210
def	0	Q	coq-Triples-Q_3a_211
ref	0	eval	#coq-Triples-eval
ref	0	h₁	#coq-Triples-h1_3a_208
ref	0	t	#coq-Triples-t_3a_210
ref	0	Q	#coq-Triples-Q_3a_211
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Fmap.disjoint	@LibSepReference
ref	0	h₁	#coq-Triples-h1_3a_208
ref	0	h₂	#coq-Triples-h2_3a_209
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	eval	#coq-Triples-eval
ref	0	h₁	#coq-Triples-h1_3a_208
ref	0	\	#coq-LibSepReference-11dbc5cc324072f557c3f348a31ba1a0
ref	0	u	#coq-LibSepReference-11dbc5cc324072f557c3f348a31ba1a0
ref	0	h₂	#coq-Triples-h2_3a_209
ref	0	t	#coq-Triples-t_3a_210
ref	0	Q	#coq-Triples-Q_3a_211
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	(	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	h₂	#coq-Triples-h2_3a_209
ref	0	)	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
"#

/-- Links of the Coq block `(links := 40)`. -/
def b40 : String := r#"
ref	0	hstar_intro	#coq-LibSepReference-SepSimplArgs_2e_hstar_intro
ref	0	eval_seq	#coq-Triples-eval_seq
ref	0	hstar_inv	#coq-LibSepReference-SepSimplArgs_2e_hstar_inv
ref	0	eval_let	#coq-Triples-eval_let
ref	0	hstar_inv	#coq-LibSepReference-SepSimplArgs_2e_hstar_inv
ref	0	eval_ref	#coq-Triples-eval_ref
ref	0	Fmap.indom_union_eq	@LibSepReference
ref	0	Fmap.update_union_not_r	@LibSepReference
ref	0	hstar_intro	#coq-LibSepReference-SepSimplArgs_2e_hstar_intro
ref	0	Fmap.disjoint_update_not_r	@LibSepReference
ref	0	eval_get	#coq-Triples-eval_get
ref	0	Fmap.indom_union_eq	@LibSepReference
ref	0	Fmap.read_union_l	@LibSepReference
ref	0	hstar_intro	#coq-LibSepReference-SepSimplArgs_2e_hstar_intro
ref	0	eval_set	#coq-Triples-eval_set
ref	0	Fmap.indom_union_eq	@LibSepReference
ref	0	Fmap.update_union_l	@LibSepReference
ref	0	hstar_intro	#coq-LibSepReference-SepSimplArgs_2e_hstar_intro
ref	0	Fmap.disjoint_update_l	@LibSepReference
ref	0	eval_free	#coq-Triples-eval_free
ref	0	Fmap.indom_union_eq	@LibSepReference
ref	0	Fmap.remove_disjoint_union_l	@LibSepReference
ref	0	hstar_intro	#coq-LibSepReference-SepSimplArgs_2e_hstar_intro
ref	0	Fmap.disjoint_remove_l	@LibSepReference
"#

/-- Links of the Coq block `(links := 41)`. -/
def b41 : String := r#"
def	0	triple_frame	coq-Triples-triple_frame
def	0	t	coq-Triples-t_3a_212
def	0	H	coq-Triples-H_3a_213
def	0	Q	coq-Triples-Q_3a_214
def	0	H'	coq-Triples-H_27__3a_215
ref	0	triple	#coq-Triples-triple
ref	0	t	#coq-Triples-t_3a_212
ref	0	H	#coq-Triples-H_3a_213
ref	0	Q	#coq-Triples-Q_3a_214
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-Triples-triple
ref	0	t	#coq-Triples-t_3a_212
ref	0	H	#coq-Triples-H_3a_213
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H'	#coq-Triples-H_27__3a_215
ref	0	Q	#coq-Triples-Q_3a_214
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	H'	#coq-Triples-H_27__3a_215
ref	0	hstar_inv	#coq-LibSepReference-SepSimplArgs_2e_hstar_inv
ref	0	eval_conseq	#coq-Triples-eval_conseq
ref	0	eval_frame	#coq-Triples-eval_frame
"#

/-- Links of the Coq block `(links := 42)`. -/
def b42 : String := r#"
def	0	triple_hpure	coq-Triples-triple_hpure
def	0	t	coq-Triples-t_3a_216
def	0	P	coq-Triples-P_3a_217
def	0	H	coq-Triples-H_3a_218
def	0	Q	coq-Triples-Q_3a_219
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-Triples-P_3a_217
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-Triples-triple
ref	0	t	#coq-Triples-t_3a_216
ref	0	H	#coq-Triples-H_3a_218
ref	0	Q	#coq-Triples-Q_3a_219
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-Triples-triple
ref	0	t	#coq-Triples-t_3a_216
ref	0	\[	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	P	#coq-Triples-P_3a_217
ref	0	]	#coq-LibSepReference-d090ebaffe5a082b6a27552ccf013e09
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H	#coq-Triples-H_3a_218
ref	0	Q	#coq-Triples-Q_3a_219
ref	0	hempty_inv	#coq-LibSepReference-SepSimplArgs_2e_hempty_inv
ref	0	Fmap.union_empty_l	@LibSepReference
"#

/-- Links of the Coq block `(links := 43)`. -/
def b43 : String := r#"
def	0	triple_hexists	coq-Triples-triple_hexists
def	0	t	coq-Triples-t_3a_220
def	0	A	coq-Triples-A_3a_221
def	0	J	coq-Triples-J_3a_222
ref	0	A	#coq-Triples-A_3a_221
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
def	0	Q	coq-Triples-Q_3a_223
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	x	coq-Triples-x_3a_224
ref	0	A	#coq-Triples-A_3a_221
ref	0	triple	#coq-Triples-triple
ref	0	t	#coq-Triples-t_3a_220
ref	0	J	#coq-Triples-J_3a_222
ref	0	x	#coq-Triples-x_3a_224
ref	0	Q	#coq-Triples-Q_3a_223
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-Triples-triple
ref	0	t	#coq-Triples-t_3a_220
ref	0	hexists	#coq-LibSepReference-SepSimplArgs_2e_hexists
ref	0	J	#coq-Triples-J_3a_222
ref	0	Q	#coq-Triples-Q_3a_223
"#

/-- Links of the Coq block `(links := 44)`. -/
def b44 : String := r#"
def	0	triple_named_heap	coq-Triples-triple_named_heap
def	0	t	coq-Triples-t_3a_225
def	0	H	coq-Triples-H_3a_226
def	0	Q	coq-Triples-Q_3a_227
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	h	coq-Triples-h_3a_228
ref	0	H	#coq-Triples-H_3a_226
ref	0	h	#coq-Triples-h_3a_228
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-Triples-triple
ref	0	t	#coq-Triples-t_3a_225
ref	0	h	#coq-Triples-h_3a_228
ref	0	Q	#coq-Triples-Q_3a_227
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-Triples-triple
ref	0	t	#coq-Triples-t_3a_225
ref	0	H	#coq-Triples-H_3a_226
ref	0	Q	#coq-Triples-Q_3a_227
"#

/-- Links of the Coq block `(links := 45)`. -/
def b45 : String := r#"
def	0	AlternativeExistentialRule	coq-Triples-AlternativeExistentialRule
"#

/-- Links of the Coq block `(links := 46)`. -/
def b46 : String := r#"
def	0	triple_hexists2	coq-Triples-AlternativeExistentialRule_2e_triple_hexists2
def	0	A	coq-Triples-A_3a_229
def	0	Hof	coq-Triples-Hof_3a_230
ref	0	A	#coq-Triples-A_3a_229
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
def	0	Qof	coq-Triples-Qof_3a_231
ref	0	A	#coq-Triples-A_3a_229
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	val	#coq-LibSepReference-val
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
def	0	t	coq-Triples-t_3a_232
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	x	coq-Triples-x_3a_233
ref	0	triple	#coq-Triples-triple
ref	0	t	#coq-Triples-t_3a_232
ref	0	Hof	#coq-Triples-Hof_3a_230
ref	0	x	#coq-Triples-x_3a_233
ref	0	Qof	#coq-Triples-Qof_3a_231
ref	0	x	#coq-Triples-x_3a_233
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-Triples-triple
ref	0	t	#coq-Triples-t_3a_232
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	x	coq-Triples-x_3a_236
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	Hof	#coq-Triples-Hof_3a_230
ref	0	x	#coq-Triples-x_3a_236
def	0	v	coq-Triples-v_3a_234
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	x	coq-Triples-x_3a_235
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	Qof	#coq-Triples-Qof_3a_231
ref	0	x	#coq-Triples-x_3a_235
ref	0	v	#coq-Triples-v_3a_234
"#

/-- Links of the Coq block `(links := 47)`. -/
def b47 : String := r#"
def	0	triple_hexists_of_triple_hexists2	coq-Triples-AlternativeExistentialRule_2e_triple_hexists_of_triple_hexists2
def	0	t	coq-Triples-t_3a_237
def	0	A	coq-Triples-A_3a_238
def	0	Hof	coq-Triples-Hof_3a_239
ref	0	A	#coq-Triples-A_3a_238
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
def	0	Q	coq-Triples-Q_3a_240
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	x	coq-Triples-x_3a_241
ref	0	triple	#coq-Triples-triple
ref	0	t	#coq-Triples-t_3a_237
ref	0	Hof	#coq-Triples-Hof_3a_239
ref	0	x	#coq-Triples-x_3a_241
ref	0	Q	#coq-Triples-Q_3a_240
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	triple	#coq-Triples-triple
ref	0	t	#coq-Triples-t_3a_237
ref	0	\	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	∃	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
def	0	x	coq-Triples-x_3a_242
ref	0	,	#coq-LibSepReference-961b41dcd8e5f7d3252676574333c51d
ref	0	Hof	#coq-Triples-Hof_3a_239
ref	0	x	#coq-Triples-x_3a_242
ref	0	Q	#coq-Triples-Q_3a_240
"#

/-- Links of the Coq block `(links := 48)`. -/
def b48 : String := r#"
ref	0	AlternativeExistentialRule	#coq-Triples-AlternativeExistentialRule
"#

/-- Links of the Coq block `(links := 49)`. -/
def b49 : String := r#"
def	0	step	coq-Triples-step
ref	0	heap	#coq-LibSepReference-heap
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	trm	#coq-LibSepReference-trm
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	heap	#coq-LibSepReference-heap
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	trm	#coq-LibSepReference-trm
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	step_seq_ctx	coq-Triples-step_seq_ctx
def	0	s₁	coq-Triples-s1_3a_245
def	0	s₂	coq-Triples-s2_3a_246
def	0	t₁	coq-Triples-t1_3a_247
def	0	t₁'	coq-Triples-t1_27__3a_248
def	0	t₂	coq-Triples-t2_3a_249
ref	0	step	@Triples
ref	0	s₁	#coq-Triples-s1_3a_245
ref	0	t₁	#coq-Triples-t1_3a_247
ref	0	s₂	#coq-Triples-s2_3a_246
ref	0	t₁'	#coq-Triples-t1_27__3a_248
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	step	@Triples
ref	0	s₁	#coq-Triples-s1_3a_245
ref	0	trm_seq	#coq-LibSepReference-trm_seq
ref	0	t₁	#coq-Triples-t1_3a_247
ref	0	t₂	#coq-Triples-t2_3a_249
ref	0	s₂	#coq-Triples-s2_3a_246
ref	0	trm_seq	#coq-LibSepReference-trm_seq
ref	0	t₁'	#coq-Triples-t1_27__3a_248
ref	0	t₂	#coq-Triples-t2_3a_249
def	0	step_let_ctx	coq-Triples-step_let_ctx
def	0	s₁	coq-Triples-s1_3a_250
def	0	s₂	coq-Triples-s2_3a_251
def	0	x	coq-Triples-x_3a_252
def	0	t₁	coq-Triples-t1_3a_253
def	0	t₁'	coq-Triples-t1_27__3a_254
def	0	t₂	coq-Triples-t2_3a_255
ref	0	step	@Triples
ref	0	s₁	#coq-Triples-s1_3a_250
ref	0	t₁	#coq-Triples-t1_3a_253
ref	0	s₂	#coq-Triples-s2_3a_251
ref	0	t₁'	#coq-Triples-t1_27__3a_254
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	step	@Triples
ref	0	s₁	#coq-Triples-s1_3a_250
ref	0	trm_let	#coq-LibSepReference-trm_let
ref	0	x	#coq-Triples-x_3a_252
ref	0	t₁	#coq-Triples-t1_3a_253
ref	0	t₂	#coq-Triples-t2_3a_255
ref	0	s₂	#coq-Triples-s2_3a_251
ref	0	trm_let	#coq-LibSepReference-trm_let
ref	0	x	#coq-Triples-x_3a_252
ref	0	t₁'	#coq-Triples-t1_27__3a_254
ref	0	t₂	#coq-Triples-t2_3a_255
def	0	step_fun	coq-Triples-step_fun
def	0	s	coq-Triples-s_3a_256
def	0	x	coq-Triples-x_3a_257
def	0	t₁	coq-Triples-t1_3a_258
ref	0	step	@Triples
ref	0	s	#coq-Triples-s_3a_256
ref	0	trm_fun	#coq-LibSepReference-trm_fun
ref	0	x	#coq-Triples-x_3a_257
ref	0	t₁	#coq-Triples-t1_3a_258
ref	0	s	#coq-Triples-s_3a_256
ref	0	val_fun	#coq-LibSepReference-val_fun
ref	0	x	#coq-Triples-x_3a_257
ref	0	t₁	#coq-Triples-t1_3a_258
def	0	step_fix	coq-Triples-step_fix
def	0	s	coq-Triples-s_3a_259
def	0	f	coq-Triples-f_3a_260
def	0	x	coq-Triples-x_3a_261
def	0	t₁	coq-Triples-t1_3a_262
ref	0	step	@Triples
ref	0	s	#coq-Triples-s_3a_259
ref	0	trm_fix	#coq-LibSepReference-trm_fix
ref	0	f	#coq-Triples-f_3a_260
ref	0	x	#coq-Triples-x_3a_261
ref	0	t₁	#coq-Triples-t1_3a_262
ref	0	s	#coq-Triples-s_3a_259
ref	0	val_fix	#coq-LibSepReference-val_fix
ref	0	f	#coq-Triples-f_3a_260
ref	0	x	#coq-Triples-x_3a_261
ref	0	t₁	#coq-Triples-t1_3a_262
def	0	step_app_fun	coq-Triples-step_app_fun
def	0	s	coq-Triples-s_3a_263
def	0	v₁	coq-Triples-v1_3a_264
def	0	v₂	coq-Triples-v2_3a_265
def	0	x	coq-Triples-x_3a_266
def	0	t₁	coq-Triples-t1_3a_267
ref	0	v₁	#coq-Triples-v1_3a_264
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_fun	#coq-LibSepReference-val_fun
ref	0	x	#coq-Triples-x_3a_266
ref	0	t₁	#coq-Triples-t1_3a_267
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	step	@Triples
ref	0	s	#coq-Triples-s_3a_263
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	v₁	#coq-Triples-v1_3a_264
ref	0	v₂	#coq-Triples-v2_3a_265
ref	0	s	#coq-Triples-s_3a_263
ref	0	subst	#coq-LibSepReference-subst
ref	0	x	#coq-Triples-x_3a_266
ref	0	v₂	#coq-Triples-v2_3a_265
ref	0	t₁	#coq-Triples-t1_3a_267
def	0	step_app_fix	coq-Triples-step_app_fix
def	0	s	coq-Triples-s_3a_268
def	0	v₁	coq-Triples-v1_3a_269
def	0	v₂	coq-Triples-v2_3a_270
def	0	f	coq-Triples-f_3a_271
def	0	x	coq-Triples-x_3a_272
def	0	t₁	coq-Triples-t1_3a_273
ref	0	v₁	#coq-Triples-v1_3a_269
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_fix	#coq-LibSepReference-val_fix
ref	0	f	#coq-Triples-f_3a_271
ref	0	x	#coq-Triples-x_3a_272
ref	0	t₁	#coq-Triples-t1_3a_273
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	step	@Triples
ref	0	s	#coq-Triples-s_3a_268
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	v₁	#coq-Triples-v1_3a_269
ref	0	v₂	#coq-Triples-v2_3a_270
ref	0	s	#coq-Triples-s_3a_268
ref	0	subst	#coq-LibSepReference-subst
ref	0	x	#coq-Triples-x_3a_272
ref	0	v₂	#coq-Triples-v2_3a_270
ref	0	subst	#coq-LibSepReference-subst
ref	0	f	#coq-Triples-f_3a_271
ref	0	v₁	#coq-Triples-v1_3a_269
ref	0	t₁	#coq-Triples-t1_3a_273
def	0	step_if	coq-Triples-step_if
def	0	s	coq-Triples-s_3a_274
def	0	b	coq-Triples-b_3a_275
def	0	t₁	coq-Triples-t1_3a_276
def	0	t₂	coq-Triples-t2_3a_277
ref	0	step	@Triples
ref	0	s	#coq-Triples-s_3a_274
ref	0	trm_if	#coq-LibSepReference-trm_if
ref	0	val_bool	#coq-LibSepReference-val_bool
ref	0	b	#coq-Triples-b_3a_275
ref	0	t₁	#coq-Triples-t1_3a_276
ref	0	t₂	#coq-Triples-t2_3a_277
ref	0	s	#coq-Triples-s_3a_274
ref	0	b	#coq-Triples-b_3a_275
ref	0	t₁	#coq-Triples-t1_3a_276
ref	0	t₂	#coq-Triples-t2_3a_277
def	0	step_seq	coq-Triples-step_seq
def	0	s	coq-Triples-s_3a_278
def	0	t₂	coq-Triples-t2_3a_279
def	0	v₁	coq-Triples-v1_3a_280
ref	0	step	@Triples
ref	0	s	#coq-Triples-s_3a_278
ref	0	trm_seq	#coq-LibSepReference-trm_seq
ref	0	v₁	#coq-Triples-v1_3a_280
ref	0	t₂	#coq-Triples-t2_3a_279
ref	0	s	#coq-Triples-s_3a_278
ref	0	t₂	#coq-Triples-t2_3a_279
def	0	step_let	coq-Triples-step_let
def	0	s	coq-Triples-s_3a_281
def	0	x	coq-Triples-x_3a_282
def	0	t₂	coq-Triples-t2_3a_283
def	0	v₁	coq-Triples-v1_3a_284
ref	0	step	@Triples
ref	0	s	#coq-Triples-s_3a_281
ref	0	trm_let	#coq-LibSepReference-trm_let
ref	0	x	#coq-Triples-x_3a_282
ref	0	v₁	#coq-Triples-v1_3a_284
ref	0	t₂	#coq-Triples-t2_3a_283
ref	0	s	#coq-Triples-s_3a_281
ref	0	subst	#coq-LibSepReference-subst
ref	0	x	#coq-Triples-x_3a_282
ref	0	v₁	#coq-Triples-v1_3a_284
ref	0	t₂	#coq-Triples-t2_3a_283
def	0	step_add	coq-Triples-step_add
def	0	s	coq-Triples-s_3a_285
def	0	n₁	coq-Triples-n1_3a_286
def	0	n₂	coq-Triples-n2_3a_287
ref	0	step	@Triples
ref	0	s	#coq-Triples-s_3a_285
ref	0	val_add	#coq-LibSepReference-val_add
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	n₁	#coq-Triples-n1_3a_286
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	n₂	#coq-Triples-n2_3a_287
ref	0	s	#coq-Triples-s_3a_285
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	n₁	#coq-Triples-n1_3a_286
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	n₂	#coq-Triples-n2_3a_287
def	0	step_div	coq-Triples-step_div
def	0	s	coq-Triples-s_3a_288
def	0	n₁	coq-Triples-n1_3a_289
def	0	n₂	coq-Triples-n2_3a_290
ref	0	n₂	#coq-Triples-n2_3a_290
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	step	@Triples
ref	0	s	#coq-Triples-s_3a_288
ref	0	val_div	#coq-LibSepReference-val_div
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	n₁	#coq-Triples-n1_3a_289
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	n₂	#coq-Triples-n2_3a_290
ref	0	s	#coq-Triples-s_3a_288
ref	0	Z.quot	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z.quot
ref	0	n₁	#coq-Triples-n1_3a_289
ref	0	n₂	#coq-Triples-n2_3a_290
def	0	step_rand	coq-Triples-step_rand
def	0	s	coq-Triples-s_3a_291
def	0	n	coq-Triples-n_3a_292
def	0	n₁	coq-Triples-n1_3a_293
ref	0	n₁	#coq-Triples-n1_3a_293
ref	0	n	#coq-Triples-n_3a_292
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	step	@Triples
ref	0	s	#coq-Triples-s_3a_291
ref	0	val_rand	#coq-LibSepReference-val_rand
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	n	#coq-Triples-n_3a_292
ref	0	s	#coq-Triples-s_3a_291
ref	0	val_int	#coq-LibSepReference-val_int
ref	0	n₁	#coq-Triples-n1_3a_293
def	0	step_ref	coq-Triples-step_ref
def	0	s	coq-Triples-s_3a_294
def	0	v	coq-Triples-v_3a_295
def	0	p	coq-Triples-p_3a_296
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	Fmap.indom	@LibSepReference
ref	0	s	#coq-Triples-s_3a_294
ref	0	p	#coq-Triples-p_3a_296
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	step	@Triples
ref	0	s	#coq-Triples-s_3a_294
ref	0	val_ref	#coq-LibSepReference-val_ref
ref	0	v	#coq-Triples-v_3a_295
ref	0	Fmap.update	@LibSepReference
ref	0	s	#coq-Triples-s_3a_294
ref	0	p	#coq-Triples-p_3a_296
ref	0	v	#coq-Triples-v_3a_295
ref	0	val_loc	#coq-LibSepReference-val_loc
ref	0	p	#coq-Triples-p_3a_296
def	0	step_get	coq-Triples-step_get
def	0	s	coq-Triples-s_3a_297
def	0	p	coq-Triples-p_3a_298
ref	0	Fmap.indom	@LibSepReference
ref	0	s	#coq-Triples-s_3a_297
ref	0	p	#coq-Triples-p_3a_298
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	step	@Triples
ref	0	s	#coq-Triples-s_3a_297
ref	0	val_get	#coq-LibSepReference-val_get
ref	0	val_loc	#coq-LibSepReference-val_loc
ref	0	p	#coq-Triples-p_3a_298
ref	0	s	#coq-Triples-s_3a_297
ref	0	Fmap.read	@LibSepReference
ref	0	s	#coq-Triples-s_3a_297
ref	0	p	#coq-Triples-p_3a_298
def	0	step_set	coq-Triples-step_set
def	0	s	coq-Triples-s_3a_299
def	0	p	coq-Triples-p_3a_300
def	0	v	coq-Triples-v_3a_301
ref	0	Fmap.indom	@LibSepReference
ref	0	s	#coq-Triples-s_3a_299
ref	0	p	#coq-Triples-p_3a_300
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	step	@Triples
ref	0	s	#coq-Triples-s_3a_299
ref	0	val_set	#coq-LibSepReference-val_set
ref	0	val_loc	#coq-LibSepReference-val_loc
ref	0	p	#coq-Triples-p_3a_300
ref	0	v	#coq-Triples-v_3a_301
ref	0	Fmap.update	@LibSepReference
ref	0	s	#coq-Triples-s_3a_299
ref	0	p	#coq-Triples-p_3a_300
ref	0	v	#coq-Triples-v_3a_301
ref	0	val_unit	#coq-LibSepReference-val_unit
def	0	step_free	coq-Triples-step_free
def	0	s	coq-Triples-s_3a_302
def	0	p	coq-Triples-p_3a_303
ref	0	Fmap.indom	@LibSepReference
ref	0	s	#coq-Triples-s_3a_302
ref	0	p	#coq-Triples-p_3a_303
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	step	@Triples
ref	0	s	#coq-Triples-s_3a_302
ref	0	val_free	#coq-LibSepReference-val_free
ref	0	val_loc	#coq-LibSepReference-val_loc
ref	0	p	#coq-Triples-p_3a_303
ref	0	Fmap.remove	@LibSepReference
ref	0	s	#coq-Triples-s_3a_302
ref	0	p	#coq-Triples-p_3a_303
ref	0	val_unit	#coq-LibSepReference-val_unit
"#

/-- Links of the Coq block `(links := 50)`. -/
def b50 : String := r#"
def	0	steps	coq-Triples-steps
ref	0	heap	#coq-LibSepReference-heap
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	trm	#coq-LibSepReference-trm
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	heap	#coq-LibSepReference-heap
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	trm	#coq-LibSepReference-trm
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	steps_refl	coq-Triples-steps_refl
def	0	s	coq-Triples-s_3a_306
def	0	t	coq-Triples-t_3a_307
ref	0	steps	@Triples
ref	0	s	#coq-Triples-s_3a_306
ref	0	t	#coq-Triples-t_3a_307
ref	0	s	#coq-Triples-s_3a_306
ref	0	t	#coq-Triples-t_3a_307
def	0	steps_step	coq-Triples-steps_step
def	0	s₁	coq-Triples-s1_3a_308
def	0	s₂	coq-Triples-s2_3a_309
def	0	s₃	coq-Triples-s3_3a_310
def	0	t₁	coq-Triples-t1_3a_311
def	0	t₂	coq-Triples-t2_3a_312
def	0	t₃	coq-Triples-t3_3a_313
ref	0	step	#coq-Triples-step
ref	0	s₁	#coq-Triples-s1_3a_308
ref	0	t₁	#coq-Triples-t1_3a_311
ref	0	s₂	#coq-Triples-s2_3a_309
ref	0	t₂	#coq-Triples-t2_3a_312
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	steps	@Triples
ref	0	s₂	#coq-Triples-s2_3a_309
ref	0	t₂	#coq-Triples-t2_3a_312
ref	0	s₃	#coq-Triples-s3_3a_310
ref	0	t₃	#coq-Triples-t3_3a_313
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	steps	@Triples
ref	0	s₁	#coq-Triples-s1_3a_308
ref	0	t₁	#coq-Triples-t1_3a_311
ref	0	s₃	#coq-Triples-s3_3a_310
ref	0	t₃	#coq-Triples-t3_3a_313
def	0	steps_of_step	coq-Triples-steps_of_step
def	0	s₁	coq-Triples-s1_3a_314
def	0	s₂	coq-Triples-s2_3a_315
def	0	t₁	coq-Triples-t1_3a_316
def	0	t₂	coq-Triples-t2_3a_317
ref	0	step	#coq-Triples-step
ref	0	s₁	#coq-Triples-s1_3a_314
ref	0	t₁	#coq-Triples-t1_3a_316
ref	0	s₂	#coq-Triples-s2_3a_315
ref	0	t₂	#coq-Triples-t2_3a_317
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	steps	#coq-Triples-steps
ref	0	s₁	#coq-Triples-s1_3a_314
ref	0	t₁	#coq-Triples-t1_3a_316
ref	0	s₂	#coq-Triples-s2_3a_315
ref	0	t₂	#coq-Triples-t2_3a_317
ref	0	steps_step	#coq-Triples-steps_step
ref	0	steps_refl	#coq-Triples-steps_refl
def	0	steps_trans	coq-Triples-steps_trans
def	0	s₁	coq-Triples-s1_3a_318
def	0	s₂	coq-Triples-s2_3a_319
def	0	s₃	coq-Triples-s3_3a_320
def	0	t₁	coq-Triples-t1_3a_321
def	0	t₂	coq-Triples-t2_3a_322
def	0	t₃	coq-Triples-t3_3a_323
ref	0	steps	#coq-Triples-steps
ref	0	s₁	#coq-Triples-s1_3a_318
ref	0	t₁	#coq-Triples-t1_3a_321
ref	0	s₂	#coq-Triples-s2_3a_319
ref	0	t₂	#coq-Triples-t2_3a_322
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	steps	#coq-Triples-steps
ref	0	s₂	#coq-Triples-s2_3a_319
ref	0	t₂	#coq-Triples-t2_3a_322
ref	0	s₃	#coq-Triples-s3_3a_320
ref	0	t₃	#coq-Triples-t3_3a_323
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	steps	#coq-Triples-steps
ref	0	s₁	#coq-Triples-s1_3a_318
ref	0	t₁	#coq-Triples-t1_3a_321
ref	0	s₃	#coq-Triples-s3_3a_320
ref	0	t₃	#coq-Triples-t3_3a_323
"#

/-- Links of the Coq block `(links := 51)`. -/
def b51 : String := r#"
def	0	trm_is_val	coq-Triples-trm_is_val
def	0	t	coq-Triples-t_3a_324
ref	0	trm	#coq-LibSepReference-trm
ref	0	t	#coq-Triples-t_3a_324
ref	0	trm_val	#coq-LibSepReference-trm_val
ref	0	True	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#True
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
"#

/-- Links of the Coq block `(links := 52)`. -/
def b52 : String := r#"
def	0	reducible	coq-Triples-reducible
def	0	s	coq-Triples-s_3a_326
ref	0	heap	#coq-LibSepReference-heap
def	0	t	coq-Triples-t_3a_327
ref	0	trm	#coq-LibSepReference-trm
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	s'	coq-Triples-s_27__3a_328
def	0	t'	coq-Triples-t_27__3a_329
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	step	#coq-Triples-step
ref	0	s	#coq-Triples-s_3a_326
ref	0	t	#coq-Triples-t_3a_327
ref	0	s'	#coq-Triples-s_27__3a_328
ref	0	t'	#coq-Triples-t_27__3a_329
"#

/-- Links of the Coq block `(links := 53)`. -/
def b53 : String := r#"
def	0	reducible_val_inv	coq-Triples-reducible_val_inv
def	0	s	coq-Triples-s_3a_330
def	0	v	coq-Triples-v_3a_331
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	reducible	#coq-Triples-reducible
ref	0	s	#coq-Triples-s_3a_330
ref	0	v	#coq-Triples-v_3a_331
"#

/-- Links of the Coq block `(links := 54)`. -/
def b54 : String := r#"
def	0	notstuck	coq-Triples-notstuck
def	0	s	coq-Triples-s_3a_332
ref	0	heap	#coq-LibSepReference-heap
def	0	t	coq-Triples-t_3a_333
ref	0	trm	#coq-LibSepReference-trm
ref	0	trm_is_val	#coq-Triples-trm_is_val
ref	0	t	#coq-Triples-t_3a_333
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	reducible	#coq-Triples-reducible
ref	0	s	#coq-Triples-s_3a_332
ref	0	t	#coq-Triples-t_3a_333
"#

/-- Links of the Coq block `(links := 55)`. -/
def b55 : String := r#"
def	0	terminates	coq-Triples-terminates
ref	0	heap	#coq-LibSepReference-heap
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	trm	#coq-LibSepReference-trm
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	terminates_step	coq-Triples-terminates_step
def	0	s	coq-Triples-s_3a_336
def	0	t	coq-Triples-t_3a_337
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	s'	coq-Triples-s_27__3a_338
def	0	t'	coq-Triples-t_27__3a_339
ref	0	step	#coq-Triples-step
ref	0	s	#coq-Triples-s_3a_336
ref	0	t	#coq-Triples-t_3a_337
ref	0	s'	#coq-Triples-s_27__3a_338
ref	0	t'	#coq-Triples-t_27__3a_339
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	terminates	@Triples
ref	0	s'	#coq-Triples-s_27__3a_338
ref	0	t'	#coq-Triples-t_27__3a_339
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	terminates	@Triples
ref	0	s	#coq-Triples-s_3a_336
ref	0	t	#coq-Triples-t_3a_337
"#

/-- Links of the Coq block `(links := 56)`. -/
def b56 : String := r#"
def	0	safe	coq-Triples-safe
def	0	s	coq-Triples-s_3a_340
ref	0	heap	#coq-LibSepReference-heap
def	0	t	coq-Triples-t_3a_341
ref	0	trm	#coq-LibSepReference-trm
def	0	s'	coq-Triples-s_27__3a_342
def	0	t'	coq-Triples-t_27__3a_343
ref	0	steps	#coq-Triples-steps
ref	0	s	#coq-Triples-s_3a_340
ref	0	t	#coq-Triples-t_3a_341
ref	0	s'	#coq-Triples-s_27__3a_342
ref	0	t'	#coq-Triples-t_27__3a_343
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	notstuck	#coq-Triples-notstuck
ref	0	s'	#coq-Triples-s_27__3a_342
ref	0	t'	#coq-Triples-t_27__3a_343
"#

/-- Links of the Coq block `(links := 57)`. -/
def b57 : String := r#"
def	0	correct	coq-Triples-correct
def	0	s	coq-Triples-s_3a_344
ref	0	heap	#coq-LibSepReference-heap
def	0	t	coq-Triples-t_3a_345
ref	0	trm	#coq-LibSepReference-trm
def	0	Q	coq-Triples-Q_3a_346
ref	0	val	#coq-LibSepReference-val
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
def	0	s'	coq-Triples-s_27__3a_347
def	0	v	coq-Triples-v_3a_348
ref	0	steps	#coq-Triples-steps
ref	0	s	#coq-Triples-s_3a_344
ref	0	t	#coq-Triples-t_3a_345
ref	0	s'	#coq-Triples-s_27__3a_347
ref	0	v	#coq-Triples-v_3a_348
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-Triples-Q_3a_346
ref	0	v	#coq-Triples-v_3a_348
ref	0	s'	#coq-Triples-s_27__3a_347
"#

/-- Links of the Coq block `(links := 58)`. -/
def b58 : String := r#"
def	0	seval	coq-Triples-seval
ref	0	heap	#coq-LibSepReference-heap
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	trm	#coq-LibSepReference-trm
ref	0	->(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	val	#coq-LibSepReference-val
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	)->	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	seval_val	coq-Triples-seval_val
def	0	s	coq-Triples-s_3a_351
def	0	v	coq-Triples-v_3a_352
def	0	Q	coq-Triples-Q_3a_353
ref	0	Q	#coq-Triples-Q_3a_353
ref	0	v	#coq-Triples-v_3a_352
ref	0	s	#coq-Triples-s_3a_351
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	seval	@Triples
ref	0	s	#coq-Triples-s_3a_351
ref	0	v	#coq-Triples-v_3a_352
ref	0	Q	#coq-Triples-Q_3a_353
def	0	seval_step	coq-Triples-seval_step
def	0	s	coq-Triples-s_3a_354
def	0	t	coq-Triples-t_3a_355
def	0	Q	coq-Triples-Q_3a_356
ref	0	reducible	#coq-Triples-reducible
ref	0	s	#coq-Triples-s_3a_354
ref	0	t	#coq-Triples-t_3a_355
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	s'	coq-Triples-s_27__3a_357
def	0	t'	coq-Triples-t_27__3a_358
ref	0	step	#coq-Triples-step
ref	0	s	#coq-Triples-s_3a_354
ref	0	t	#coq-Triples-t_3a_355
ref	0	s'	#coq-Triples-s_27__3a_357
ref	0	t'	#coq-Triples-t_27__3a_358
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	seval	@Triples
ref	0	s'	#coq-Triples-s_27__3a_357
ref	0	t'	#coq-Triples-t_27__3a_358
ref	0	Q	#coq-Triples-Q_3a_356
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	seval	@Triples
ref	0	s	#coq-Triples-s_3a_354
ref	0	t	#coq-Triples-t_3a_355
ref	0	Q	#coq-Triples-Q_3a_356
"#

/-- Links of the Coq block `(links := 59)`. -/
def b59 : String := r#"
def	0	seval_val_inv	coq-Triples-seval_val_inv
def	0	s	coq-Triples-s_3a_359
def	0	v	coq-Triples-v_3a_360
def	0	Q	coq-Triples-Q_3a_361
ref	0	seval	#coq-Triples-seval
ref	0	s	#coq-Triples-s_3a_359
ref	0	v	#coq-Triples-v_3a_360
ref	0	Q	#coq-Triples-Q_3a_361
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q	#coq-Triples-Q_3a_361
ref	0	v	#coq-Triples-v_3a_360
ref	0	s	#coq-Triples-s_3a_359
"#

/-- Links of the Coq block `(links := 60)`. -/
def b60 : String := r#"
def	0	seval_terminates	coq-Triples-seval_terminates
def	0	s	coq-Triples-s_3a_362
def	0	t	coq-Triples-t_3a_363
def	0	Q	coq-Triples-Q_3a_364
ref	0	seval	#coq-Triples-seval
ref	0	s	#coq-Triples-s_3a_362
ref	0	t	#coq-Triples-t_3a_363
ref	0	Q	#coq-Triples-Q_3a_364
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	terminates	#coq-Triples-terminates
ref	0	s	#coq-Triples-s_3a_362
ref	0	t	#coq-Triples-t_3a_363
"#

/-- Links of the Coq block `(links := 61)`. -/
def b61 : String := r#"
def	0	seval_safe	coq-Triples-seval_safe
def	0	s	coq-Triples-s_3a_365
def	0	t	coq-Triples-t_3a_366
def	0	Q	coq-Triples-Q_3a_367
ref	0	seval	#coq-Triples-seval
ref	0	s	#coq-Triples-s_3a_365
ref	0	t	#coq-Triples-t_3a_366
ref	0	Q	#coq-Triples-Q_3a_367
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	safe	#coq-Triples-safe
ref	0	s	#coq-Triples-s_3a_365
ref	0	t	#coq-Triples-t_3a_366
"#

/-- Links of the Coq block `(links := 62)`. -/
def b62 : String := r#"
def	0	seval_correct	coq-Triples-seval_correct
def	0	s	coq-Triples-s_3a_368
def	0	t	coq-Triples-t_3a_369
def	0	Q	coq-Triples-Q_3a_370
ref	0	seval	#coq-Triples-seval
ref	0	s	#coq-Triples-s_3a_368
ref	0	t	#coq-Triples-t_3a_369
ref	0	Q	#coq-Triples-Q_3a_370
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	correct	#coq-Triples-correct
ref	0	s	#coq-Triples-s_3a_368
ref	0	t	#coq-Triples-t_3a_369
ref	0	Q	#coq-Triples-Q_3a_370
"#

/-- Links of the Coq block `(links := 63)`. -/
def b63 : String := r#"
def	0	seval_sound	coq-Triples-seval_sound
def	0	s	coq-Triples-s_3a_371
def	0	t	coq-Triples-t_3a_372
def	0	Q	coq-Triples-Q_3a_373
ref	0	seval	#coq-Triples-seval
ref	0	s	#coq-Triples-s_3a_371
ref	0	t	#coq-Triples-t_3a_372
ref	0	Q	#coq-Triples-Q_3a_373
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	terminates	#coq-Triples-terminates
ref	0	s	#coq-Triples-s_3a_371
ref	0	t	#coq-Triples-t_3a_372
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	safe	#coq-Triples-safe
ref	0	s	#coq-Triples-s_3a_371
ref	0	t	#coq-Triples-t_3a_372
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	correct	#coq-Triples-correct
ref	0	s	#coq-Triples-s_3a_371
ref	0	t	#coq-Triples-t_3a_372
ref	0	Q	#coq-Triples-Q_3a_373
ref	0	seval_terminates	#coq-Triples-seval_terminates
ref	0	seval_safe	#coq-Triples-seval_safe
ref	0	seval_correct	#coq-Triples-seval_correct
"#

/-- Links of the Coq block `(links := 64)`. -/
def b64 : String := r#"
def	0	seval_fun	coq-Triples-seval_fun
def	0	s	coq-Triples-s_3a_374
def	0	x	coq-Triples-x_3a_375
def	0	t₁	coq-Triples-t1_3a_376
def	0	Q	coq-Triples-Q_3a_377
ref	0	Q	#coq-Triples-Q_3a_377
ref	0	val_fun	#coq-LibSepReference-val_fun
ref	0	x	#coq-Triples-x_3a_375
ref	0	t₁	#coq-Triples-t1_3a_376
ref	0	s	#coq-Triples-s_3a_374
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	seval	#coq-Triples-seval
ref	0	s	#coq-Triples-s_3a_374
ref	0	trm_fun	#coq-LibSepReference-trm_fun
ref	0	x	#coq-Triples-x_3a_375
ref	0	t₁	#coq-Triples-t1_3a_376
ref	0	Q	#coq-Triples-Q_3a_377
ref	0	seval_step	#coq-Triples-seval_step
ref	0	seval_val	#coq-Triples-seval_val
def	0	seval_fix	coq-Triples-seval_fix
def	0	s	coq-Triples-s_3a_378
def	0	f	coq-Triples-f_3a_379
def	0	x	coq-Triples-x_3a_380
def	0	t₁	coq-Triples-t1_3a_381
def	0	Q	coq-Triples-Q_3a_382
ref	0	Q	#coq-Triples-Q_3a_382
ref	0	val_fix	#coq-LibSepReference-val_fix
ref	0	f	#coq-Triples-f_3a_379
ref	0	x	#coq-Triples-x_3a_380
ref	0	t₁	#coq-Triples-t1_3a_381
ref	0	s	#coq-Triples-s_3a_378
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	seval	#coq-Triples-seval
ref	0	s	#coq-Triples-s_3a_378
ref	0	trm_fix	#coq-LibSepReference-trm_fix
ref	0	f	#coq-Triples-f_3a_379
ref	0	x	#coq-Triples-x_3a_380
ref	0	t₁	#coq-Triples-t1_3a_381
ref	0	Q	#coq-Triples-Q_3a_382
ref	0	seval_step	#coq-Triples-seval_step
ref	0	seval_val	#coq-Triples-seval_val
def	0	seval_app_fun	coq-Triples-seval_app_fun
def	0	s	coq-Triples-s_3a_383
def	0	x	coq-Triples-x_3a_384
def	0	v₁	coq-Triples-v1_3a_385
def	0	v₂	coq-Triples-v2_3a_386
def	0	t₁	coq-Triples-t1_3a_387
def	0	Q	coq-Triples-Q_3a_388
ref	0	v₁	#coq-Triples-v1_3a_385
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_fun	#coq-LibSepReference-val_fun
ref	0	x	#coq-Triples-x_3a_384
ref	0	t₁	#coq-Triples-t1_3a_387
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	seval	#coq-Triples-seval
ref	0	s	#coq-Triples-s_3a_383
ref	0	subst	#coq-LibSepReference-subst
ref	0	x	#coq-Triples-x_3a_384
ref	0	v₂	#coq-Triples-v2_3a_386
ref	0	t₁	#coq-Triples-t1_3a_387
ref	0	Q	#coq-Triples-Q_3a_388
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	seval	#coq-Triples-seval
ref	0	s	#coq-Triples-s_3a_383
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	v₁	#coq-Triples-v1_3a_385
ref	0	v₂	#coq-Triples-v2_3a_386
ref	0	Q	#coq-Triples-Q_3a_388
ref	0	seval_step	#coq-Triples-seval_step
ref	0	step_app_fun	#coq-Triples-step_app_fun
def	0	seval_app_fix	coq-Triples-seval_app_fix
def	0	s	coq-Triples-s_3a_389
def	0	f	coq-Triples-f_3a_390
def	0	x	coq-Triples-x_3a_391
def	0	v₁	coq-Triples-v1_3a_392
def	0	v₂	coq-Triples-v2_3a_393
def	0	t₁	coq-Triples-t1_3a_394
def	0	Q	coq-Triples-Q_3a_395
ref	0	v₁	#coq-Triples-v1_3a_392
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	val_fix	#coq-LibSepReference-val_fix
ref	0	f	#coq-Triples-f_3a_390
ref	0	x	#coq-Triples-x_3a_391
ref	0	t₁	#coq-Triples-t1_3a_394
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	seval	#coq-Triples-seval
ref	0	s	#coq-Triples-s_3a_389
ref	0	subst	#coq-LibSepReference-subst
ref	0	x	#coq-Triples-x_3a_391
ref	0	v₂	#coq-Triples-v2_3a_393
ref	0	subst	#coq-LibSepReference-subst
ref	0	f	#coq-Triples-f_3a_390
ref	0	v₁	#coq-Triples-v1_3a_392
ref	0	t₁	#coq-Triples-t1_3a_394
ref	0	Q	#coq-Triples-Q_3a_395
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	seval	#coq-Triples-seval
ref	0	s	#coq-Triples-s_3a_389
ref	0	trm_app	#coq-LibSepReference-trm_app
ref	0	v₁	#coq-Triples-v1_3a_392
ref	0	v₂	#coq-Triples-v2_3a_393
ref	0	Q	#coq-Triples-Q_3a_395
ref	0	seval_step	#coq-Triples-seval_step
ref	0	step_app_fix	#coq-Triples-step_app_fix
"#

/-- Links of the Coq block `(links := 65)`. -/
def b65 : String := r#"
def	0	seval_seq	coq-Triples-seval_seq
def	0	s	coq-Triples-s_3a_396
def	0	t₁	coq-Triples-t1_3a_397
def	0	t₂	coq-Triples-t2_3a_398
def	0	Q₁	coq-Triples-Q1_3a_399
def	0	Q	coq-Triples-Q_3a_400
ref	0	seval	#coq-Triples-seval
ref	0	s	#coq-Triples-s_3a_396
ref	0	t₁	#coq-Triples-t1_3a_397
ref	0	Q₁	#coq-Triples-Q1_3a_399
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	s₁	coq-Triples-s1_3a_401
def	0	v₁	coq-Triples-v1_3a_402
ref	0	Q₁	#coq-Triples-Q1_3a_399
ref	0	v₁	#coq-Triples-v1_3a_402
ref	0	s₁	#coq-Triples-s1_3a_401
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	seval	#coq-Triples-seval
ref	0	s₁	#coq-Triples-s1_3a_401
ref	0	t₂	#coq-Triples-t2_3a_398
ref	0	Q	#coq-Triples-Q_3a_400
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	seval	#coq-Triples-seval
ref	0	s	#coq-Triples-s_3a_396
ref	0	trm_seq	#coq-LibSepReference-trm_seq
ref	0	t₁	#coq-Triples-t1_3a_397
ref	0	t₂	#coq-Triples-t2_3a_398
ref	0	Q	#coq-Triples-Q_3a_400
"#

/-- Links of the Coq block `(links := 66)`. -/
def b66 : String := r#"
def	0	seval_let	coq-Triples-seval_let
def	0	s	coq-Triples-s_3a_403
def	0	x	coq-Triples-x_3a_404
def	0	t₁	coq-Triples-t1_3a_405
def	0	t₂	coq-Triples-t2_3a_406
def	0	Q₁	coq-Triples-Q1_3a_407
def	0	Q	coq-Triples-Q_3a_408
ref	0	seval	#coq-Triples-seval
ref	0	s	#coq-Triples-s_3a_403
ref	0	t₁	#coq-Triples-t1_3a_405
ref	0	Q₁	#coq-Triples-Q1_3a_407
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	s₁	coq-Triples-s1_3a_409
def	0	v₁	coq-Triples-v1_3a_410
ref	0	Q₁	#coq-Triples-Q1_3a_407
ref	0	v₁	#coq-Triples-v1_3a_410
ref	0	s₁	#coq-Triples-s1_3a_409
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	seval	#coq-Triples-seval
ref	0	s₁	#coq-Triples-s1_3a_409
ref	0	subst	#coq-LibSepReference-subst
ref	0	x	#coq-Triples-x_3a_404
ref	0	v₁	#coq-Triples-v1_3a_410
ref	0	t₂	#coq-Triples-t2_3a_406
ref	0	Q	#coq-Triples-Q_3a_408
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	seval	#coq-Triples-seval
ref	0	s	#coq-Triples-s_3a_403
ref	0	trm_let	#coq-LibSepReference-trm_let
ref	0	x	#coq-Triples-x_3a_404
ref	0	t₁	#coq-Triples-t1_3a_405
ref	0	t₂	#coq-Triples-t2_3a_406
ref	0	Q	#coq-Triples-Q_3a_408
"#

/-- Links of the Coq block `(links := 67)`. -/
def b67 : String := r#"
def	0	seval_if	coq-Triples-seval_if
def	0	s	coq-Triples-s_3a_411
def	0	b	coq-Triples-b_3a_412
def	0	t₁	coq-Triples-t1_3a_413
def	0	t₂	coq-Triples-t2_3a_414
def	0	Q	coq-Triples-Q_3a_415
ref	0	seval	#coq-Triples-seval
ref	0	s	#coq-Triples-s_3a_411
ref	0	b	#coq-Triples-b_3a_412
ref	0	t₁	#coq-Triples-t1_3a_413
ref	0	t₂	#coq-Triples-t2_3a_414
ref	0	Q	#coq-Triples-Q_3a_415
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	seval	#coq-Triples-seval
ref	0	s	#coq-Triples-s_3a_411
ref	0	trm_if	#coq-LibSepReference-trm_if
ref	0	b	#coq-Triples-b_3a_412
ref	0	t₁	#coq-Triples-t1_3a_413
ref	0	t₂	#coq-Triples-t2_3a_414
ref	0	Q	#coq-Triples-Q_3a_415
ref	0	seval_step	#coq-Triples-seval_step
"#

/-- Links of the Coq block `(links := 68)`. -/
def b68 : String := r#"
def	0	seval_of_eval	coq-Triples-seval_of_eval
def	0	s	coq-Triples-s_3a_416
def	0	t	coq-Triples-t_3a_417
def	0	Q	coq-Triples-Q_3a_418
ref	0	eval	#coq-Triples-eval
ref	0	s	#coq-Triples-s_3a_416
ref	0	t	#coq-Triples-t_3a_417
ref	0	Q	#coq-Triples-Q_3a_418
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	seval	#coq-Triples-seval
ref	0	s	#coq-Triples-s_3a_416
ref	0	t	#coq-Triples-t_3a_417
ref	0	Q	#coq-Triples-Q_3a_418
ref	0	seval_val	#coq-Triples-seval_val
ref	0	seval_fun	#coq-Triples-seval_fun
ref	0	seval_fix	#coq-Triples-seval_fix
ref	0	seval_app_fun	#coq-Triples-seval_app_fun
ref	0	seval_app_fix	#coq-Triples-seval_app_fix
ref	0	seval_seq	#coq-Triples-seval_seq
ref	0	seval_let	#coq-Triples-seval_let
ref	0	seval_if	#coq-Triples-seval_if
ref	0	seval_step	#coq-Triples-seval_step
ref	0	step_add	#coq-Triples-step_add
ref	0	seval_val	#coq-Triples-seval_val
ref	0	seval_step	#coq-Triples-seval_step
ref	0	step_div	#coq-Triples-step_div
ref	0	seval_val	#coq-Triples-seval_val
ref	0	seval_step	#coq-Triples-seval_step
ref	0	step_rand	#coq-Triples-step_rand
ref	0	seval_val	#coq-Triples-seval_val
ref	0	seval_step	#coq-Triples-seval_step
ref	0	exists_fresh	#coq-LibSepFmap-exists_fresh
ref	0	null	#coq-LibSepReference-null
ref	0	step_ref	#coq-Triples-step_ref
ref	0	seval_val	#coq-Triples-seval_val
ref	0	seval_step	#coq-Triples-seval_step
ref	0	step_get	#coq-Triples-step_get
ref	0	seval_val	#coq-Triples-seval_val
ref	0	seval_step	#coq-Triples-seval_step
ref	0	step_set	#coq-Triples-step_set
ref	0	seval_val	#coq-Triples-seval_val
ref	0	seval_step	#coq-Triples-seval_step
ref	0	step_free	#coq-Triples-step_free
ref	0	seval_val	#coq-Triples-seval_val
"#

/-- Links of the Coq block `(links := 69)`. -/
def b69 : String := r#"
def	0	soundness_small_step	coq-Triples-soundness_small_step
def	0	t	coq-Triples-t_3a_419
def	0	H	coq-Triples-H_3a_420
def	0	Q	coq-Triples-Q_3a_421
ref	0	triple	#coq-Triples-triple
ref	0	t	#coq-Triples-t_3a_419
ref	0	H	#coq-Triples-H_3a_420
ref	0	Q	#coq-Triples-Q_3a_421
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	s	coq-Triples-s_3a_422
ref	0	H	#coq-Triples-H_3a_420
ref	0	s	#coq-Triples-s_3a_422
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	terminates	#coq-Triples-terminates
ref	0	s	#coq-Triples-s_3a_422
ref	0	t	#coq-Triples-t_3a_419
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	safe	#coq-Triples-safe
ref	0	s	#coq-Triples-s_3a_422
ref	0	t	#coq-Triples-t_3a_419
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	correct	#coq-Triples-correct
ref	0	s	#coq-Triples-s_3a_422
ref	0	t	#coq-Triples-t_3a_419
ref	0	Q	#coq-Triples-Q_3a_421
ref	0	triple	#coq-Triples-triple
ref	0	seval_of_eval	#coq-Triples-seval_of_eval
ref	0	seval_sound	#coq-Triples-seval_sound
"#

/-- Links of the Coq block `(links := 70)`. -/
def b70 : String := r#"
def	0	striple	coq-Triples-striple
def	0	t	coq-Triples-t_3a_423
ref	0	trm	#coq-LibSepReference-trm
def	0	H	coq-Triples-H_3a_424
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
def	0	Q	coq-Triples-Q_3a_425
ref	0	val	#coq-LibSepReference-val
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
def	0	s	coq-Triples-s_3a_426
ref	0	heap	#coq-LibSepReference-heap
ref	0	H	#coq-Triples-H_3a_424
ref	0	s	#coq-Triples-s_3a_426
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	seval	#coq-Triples-seval
ref	0	s	#coq-Triples-s_3a_426
ref	0	t	#coq-Triples-t_3a_423
ref	0	Q	#coq-Triples-Q_3a_425
"#

/-- Links of the Coq block `(links := 71)`. -/
def b71 : String := r#"
def	0	striple_sound	coq-Triples-striple_sound
def	0	t	coq-Triples-t_3a_427
def	0	H	coq-Triples-H_3a_428
def	0	Q	coq-Triples-Q_3a_429
ref	0	striple	#coq-Triples-striple
ref	0	t	#coq-Triples-t_3a_427
ref	0	H	#coq-Triples-H_3a_428
ref	0	Q	#coq-Triples-Q_3a_429
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	s	coq-Triples-s_3a_430
ref	0	H	#coq-Triples-H_3a_428
ref	0	s	#coq-Triples-s_3a_430
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	terminates	#coq-Triples-terminates
ref	0	s	#coq-Triples-s_3a_430
ref	0	t	#coq-Triples-t_3a_427
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	safe	#coq-Triples-safe
ref	0	s	#coq-Triples-s_3a_430
ref	0	t	#coq-Triples-t_3a_427
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	correct	#coq-Triples-correct
ref	0	s	#coq-Triples-s_3a_430
ref	0	t	#coq-Triples-t_3a_427
ref	0	Q	#coq-Triples-Q_3a_429
ref	0	seval_sound	#coq-Triples-seval_sound
"#

/-- Links of the Coq block `(links := 72)`. -/
def b72 : String := r#"
def	0	seval_conseq	coq-Triples-seval_conseq
def	0	s	coq-Triples-s_3a_431
def	0	t	coq-Triples-t_3a_432
def	0	Q	coq-Triples-Q_3a_433
def	0	Q'	coq-Triples-Q_27__3a_434
ref	0	seval	#coq-Triples-seval
ref	0	s	#coq-Triples-s_3a_431
ref	0	t	#coq-Triples-t_3a_432
ref	0	Q'	#coq-Triples-Q_27__3a_434
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q'	#coq-Triples-Q_27__3a_434
ref	0	===>	#coq-LibSepReference-9351a4f098e275023c32e0091e608189
ref	0	Q	#coq-Triples-Q_3a_433
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	seval	#coq-Triples-seval
ref	0	s	#coq-Triples-s_3a_431
ref	0	t	#coq-Triples-t_3a_432
ref	0	Q	#coq-Triples-Q_3a_433
ref	0	seval_val	#coq-Triples-seval_val
ref	0	seval_step	#coq-Triples-seval_step
"#

/-- Links of the Coq block `(links := 73)`. -/
def b73 : String := r#"
def	0	striple_conseq	coq-Triples-striple_conseq
def	0	t	coq-Triples-t_3a_435
def	0	H'	coq-Triples-H_27__3a_436
def	0	Q'	coq-Triples-Q_27__3a_437
def	0	H	coq-Triples-H_3a_438
def	0	Q	coq-Triples-Q_3a_439
ref	0	striple	#coq-Triples-striple
ref	0	t	#coq-Triples-t_3a_435
ref	0	H'	#coq-Triples-H_27__3a_436
ref	0	Q'	#coq-Triples-Q_27__3a_437
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-Triples-H_3a_438
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H'	#coq-Triples-H_27__3a_436
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q'	#coq-Triples-Q_27__3a_437
ref	0	===>	#coq-LibSepReference-9351a4f098e275023c32e0091e608189
ref	0	Q	#coq-Triples-Q_3a_439
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	striple	#coq-Triples-striple
ref	0	t	#coq-Triples-t_3a_435
ref	0	H	#coq-Triples-H_3a_438
ref	0	Q	#coq-Triples-Q_3a_439
ref	0	seval_conseq	#coq-Triples-seval_conseq
"#

/-- Links of the Coq block `(links := 74)`. -/
def b74 : String := r#"
def	0	stepsFrame	coq-Triples-stepsFrame
ref	0	step	#coq-Triples-step
def	0	seval_frame	coq-Triples-seval_frame
def	0	h₁	coq-Triples-h1_3a_440
def	0	h₂	coq-Triples-h2_3a_441
def	0	t	coq-Triples-t_3a_442
def	0	Q	coq-Triples-Q_3a_443
ref	0	seval	#coq-Triples-seval
ref	0	h₁	#coq-Triples-h1_3a_440
ref	0	t	#coq-Triples-t_3a_442
ref	0	Q	#coq-Triples-Q_3a_443
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Fmap.disjoint	@LibSepReference
ref	0	h₁	#coq-Triples-h1_3a_440
ref	0	h₂	#coq-Triples-h2_3a_441
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	seval	#coq-Triples-seval
ref	0	h₁	#coq-Triples-h1_3a_440
ref	0	\	#coq-LibSepReference-11dbc5cc324072f557c3f348a31ba1a0
ref	0	u	#coq-LibSepReference-11dbc5cc324072f557c3f348a31ba1a0
ref	0	h₂	#coq-Triples-h2_3a_441
ref	0	t	#coq-Triples-t_3a_442
ref	0	Q	#coq-Triples-Q_3a_443
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	(	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	h₂	#coq-Triples-h2_3a_441
ref	0	)	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	seval_val	#coq-Triples-seval_val
ref	0	hstar_intro	#coq-LibSepReference-SepSimplArgs_2e_hstar_intro
ref	0	seval_step	#coq-Triples-seval_step
ref	0	reducible	#coq-Triples-reducible
ref	0	exists_fresh	#coq-LibSepFmap-exists_fresh
ref	0	null	#coq-LibSepReference-null
ref	0	Fmap.union	@LibSepReference
ref	0	step_ref	#coq-Triples-step_ref
ref	0	step_get	#coq-Triples-step_get
ref	0	Fmap.indom_union_l	@LibSepReference
ref	0	step_set	#coq-Triples-step_set
ref	0	Fmap.indom_union_l	@LibSepReference
ref	0	step_free	#coq-Triples-step_free
ref	0	Fmap.indom_union_l	@LibSepReference
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	s₁'	coq-Triples-s1_27__3a_444
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	s₁'	#coq-Triples-s1_27__3a_444
ref	0	\	#coq-LibSepReference-11dbc5cc324072f557c3f348a31ba1a0
ref	0	u	#coq-LibSepReference-11dbc5cc324072f557c3f348a31ba1a0
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	Fmap.disjoint	@LibSepReference
ref	0	s₁'	#coq-Triples-s1_27__3a_444
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	step	#coq-Triples-step
ref	0	s₁'	#coq-Triples-s1_27__3a_444
ref	0	\	#coq-LibSepReference-11dbc5cc324072f557c3f348a31ba1a0
ref	0	u	#coq-LibSepReference-11dbc5cc324072f557c3f348a31ba1a0
ref	0	reducible	#coq-Triples-reducible
ref	0	Fmap.indom_union_eq	@LibSepReference
ref	0	Fmap.update_union_not_r	@LibSepReference
ref	0	Fmap.disjoint_update_not_r	@LibSepReference
ref	0	Fmap.read_union_l	@LibSepReference
ref	0	Fmap.update_union_l	@LibSepReference
ref	0	Fmap.disjoint_update_l	@LibSepReference
ref	0	remove_disjoint_union_l	#coq-LibSepFmap-remove_disjoint_union_l
ref	0	Fmap.disjoint_remove_l	@LibSepReference
ref	0	stepsFrame	#coq-Triples-stepsFrame
"#

/-- Links of the Coq block `(links := 75)`. -/
def b75 : String := r#"
def	0	striple_frame	coq-Triples-striple_frame
def	0	t	coq-Triples-t_3a_446
def	0	H	coq-Triples-H_3a_447
def	0	Q	coq-Triples-Q_3a_448
def	0	H'	coq-Triples-H_27__3a_449
ref	0	striple	#coq-Triples-striple
ref	0	t	#coq-Triples-t_3a_446
ref	0	H	#coq-Triples-H_3a_447
ref	0	Q	#coq-Triples-Q_3a_448
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	striple	#coq-Triples-striple
ref	0	t	#coq-Triples-t_3a_446
ref	0	H	#coq-Triples-H_3a_447
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H'	#coq-Triples-H_27__3a_449
ref	0	Q	#coq-Triples-Q_3a_448
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	H'	#coq-Triples-H_27__3a_449
ref	0	hstar_inv	#coq-LibSepReference-SepSimplArgs_2e_hstar_inv
ref	0	seval_conseq	#coq-Triples-seval_conseq
ref	0	seval_frame	#coq-Triples-seval_frame
"#

/-- Links of the Coq block `(links := 76)`. -/
def b76 : String := r#"
def	0	BakedInFrame	coq-Triples-BakedInFrame
"#

/-- Links of the Coq block `(links := 77)`. -/
def b77 : String := r#"
def	0	beval	coq-Triples-BakedInFrame_2e_beval
ref	0	heap	#coq-LibSepReference-heap
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	trm	#coq-LibSepReference-trm
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	heap	#coq-LibSepReference-heap
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	val	#coq-LibSepReference-val
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
"#

/-- Links of the Coq block `(links := 78)`. -/
def b78 : String := r#"
def	0	hoare	coq-Triples-BakedInFrame_2e_hoare
def	0	t	coq-Triples-t_3a_452
ref	0	trm	#coq-LibSepReference-trm
def	0	H	coq-Triples-H_3a_453
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
def	0	Q	coq-Triples-Q_3a_454
ref	0	val	#coq-LibSepReference-val
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
def	0	s	coq-Triples-s_3a_455
ref	0	heap	#coq-LibSepReference-heap
ref	0	H	#coq-Triples-H_3a_453
ref	0	s	#coq-Triples-s_3a_455
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	s'	coq-Triples-s_27__3a_456
ref	0	heap	#coq-LibSepReference-heap
def	0	v	coq-Triples-v_3a_457
ref	0	val	#coq-LibSepReference-val
ref	0	),	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	beval	#coq-Triples-BakedInFrame_2e_beval
ref	0	s	#coq-Triples-s_3a_455
ref	0	t	#coq-Triples-t_3a_452
ref	0	s'	#coq-Triples-s_27__3a_456
ref	0	v	#coq-Triples-v_3a_457
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	Q	#coq-Triples-Q_3a_454
ref	0	v	#coq-Triples-v_3a_457
ref	0	s'	#coq-Triples-s_27__3a_456
"#

/-- Links of the Coq block `(links := 79)`. -/
def b79 : String := r#"
def	0	hoare_conseq	coq-Triples-BakedInFrame_2e_hoare_conseq
def	0	t	coq-Triples-t_3a_458
def	0	H	coq-Triples-H_3a_459
def	0	Q	coq-Triples-Q_3a_460
def	0	H'	coq-Triples-H_27__3a_461
def	0	Q'	coq-Triples-Q_27__3a_462
ref	0	hoare	#coq-Triples-BakedInFrame_2e_hoare
ref	0	t	#coq-Triples-t_3a_458
ref	0	H'	#coq-Triples-H_27__3a_461
ref	0	Q'	#coq-Triples-Q_27__3a_462
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-Triples-H_3a_459
ref	0	==>	#coq-LibSepReference-c7ebd77e939e3f02c508e57b470dc021
ref	0	H'	#coq-Triples-H_27__3a_461
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Q'	#coq-Triples-Q_27__3a_462
ref	0	===>	#coq-LibSepReference-9351a4f098e275023c32e0091e608189
ref	0	Q	#coq-Triples-Q_3a_460
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hoare	#coq-Triples-BakedInFrame_2e_hoare
ref	0	t	#coq-Triples-t_3a_458
ref	0	H	#coq-Triples-H_3a_459
ref	0	Q	#coq-Triples-Q_3a_460
"#

/-- Links of the Coq block `(links := 80)`. -/
def b80 : String := r#"
def	0	btriple	coq-Triples-BakedInFrame_2e_btriple
def	0	t	coq-Triples-t_3a_463
ref	0	trm	#coq-LibSepReference-trm
def	0	H	coq-Triples-H_3a_464
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
def	0	Q	coq-Triples-Q_3a_465
ref	0	val	#coq-LibSepReference-val
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
def	0	H'	coq-Triples-H_27__3a_466
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
ref	0	hoare	#coq-Triples-BakedInFrame_2e_hoare
ref	0	t	#coq-Triples-t_3a_463
ref	0	H	#coq-Triples-H_3a_464
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H'	#coq-Triples-H_27__3a_466
ref	0	Q	#coq-Triples-Q_3a_465
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	H'	#coq-Triples-H_27__3a_466
"#

/-- Links of the Coq block `(links := 81)`. -/
def b81 : String := r#"
def	0	btriple_frame	coq-Triples-BakedInFrame_2e_btriple_frame
def	0	t	coq-Triples-t_3a_467
def	0	H	coq-Triples-H_3a_468
def	0	Q	coq-Triples-Q_3a_469
def	0	H'	coq-Triples-H_27__3a_470
ref	0	btriple	#coq-Triples-BakedInFrame_2e_btriple
ref	0	t	#coq-Triples-t_3a_467
ref	0	H	#coq-Triples-H_3a_468
ref	0	Q	#coq-Triples-Q_3a_469
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	btriple	#coq-Triples-BakedInFrame_2e_btriple
ref	0	t	#coq-Triples-t_3a_467
ref	0	H	#coq-Triples-H_3a_468
ref	0	\*	#coq-LibSepReference-6e7aeeae3643da4efcca62b993bbca40
ref	0	H'	#coq-Triples-H_27__3a_470
ref	0	Q	#coq-Triples-Q_3a_469
ref	0	\*+	#coq-LibSepReference-635f8491703dab9d0d18a6c2474b0d2a
ref	0	H'	#coq-Triples-H_27__3a_470
"#

/-- Links of the Coq block `(links := 82)`. -/
def b82 : String := r#"
def	0	btriple_lowlevel	coq-Triples-BakedInFrame_2e_btriple_lowlevel
def	0	t	coq-Triples-t_3a_471
ref	0	trm	#coq-LibSepReference-trm
def	0	H	coq-Triples-H_3a_472
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
def	0	Q	coq-Triples-Q_3a_473
ref	0	val	#coq-LibSepReference-val
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hprop	#coq-LibSepReference-SepSimplArgs_2e_hprop
def	0	h₁	coq-Triples-h1_3a_474
def	0	h₂	coq-Triples-h2_3a_475
ref	0	Fmap.disjoint	@LibSepReference
ref	0	h₁	#coq-Triples-h1_3a_474
ref	0	h₂	#coq-Triples-h2_3a_475
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	H	#coq-Triples-H_3a_472
ref	0	h₁	#coq-Triples-h1_3a_474
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	h₁'	coq-Triples-h1_27__3a_476
def	0	v	coq-Triples-v_3a_477
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	Fmap.disjoint	@LibSepReference
ref	0	h₁'	#coq-Triples-h1_27__3a_476
ref	0	h₂	#coq-Triples-h2_3a_475
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	beval	#coq-Triples-BakedInFrame_2e_beval
ref	0	h₁	#coq-Triples-h1_3a_474
ref	0	\	#coq-LibSepReference-11dbc5cc324072f557c3f348a31ba1a0
ref	0	u	#coq-LibSepReference-11dbc5cc324072f557c3f348a31ba1a0
ref	0	h₂	#coq-Triples-h2_3a_475
ref	0	t	#coq-Triples-t_3a_471
ref	0	h₁'	#coq-Triples-h1_27__3a_476
ref	0	\	#coq-LibSepReference-11dbc5cc324072f557c3f348a31ba1a0
ref	0	u	#coq-LibSepReference-11dbc5cc324072f557c3f348a31ba1a0
ref	0	h₂	#coq-Triples-h2_3a_475
ref	0	v	#coq-Triples-v_3a_477
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	Q	#coq-Triples-Q_3a_473
ref	0	v	#coq-Triples-v_3a_477
ref	0	h₁'	#coq-Triples-h1_27__3a_476
"#

/-- Links of the Coq block `(links := 83)`. -/
def b83 : String := r#"
def	0	btriple_iff_btriple_lowlevel	coq-Triples-BakedInFrame_2e_btriple_iff_btriple_lowlevel
def	0	t	coq-Triples-t_3a_478
def	0	H	coq-Triples-H_3a_479
def	0	Q	coq-Triples-Q_3a_480
ref	0	btriple	#coq-Triples-BakedInFrame_2e_btriple
ref	0	t	#coq-Triples-t_3a_478
ref	0	H	#coq-Triples-H_3a_479
ref	0	Q	#coq-Triples-Q_3a_480
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	btriple_lowlevel	#coq-Triples-BakedInFrame_2e_btriple_lowlevel
ref	0	t	#coq-Triples-t_3a_478
ref	0	H	#coq-Triples-H_3a_479
ref	0	Q	#coq-Triples-Q_3a_480
ref	0	triple	#coq-Triples-triple
ref	0	btriple_lowlevel	#coq-Triples-BakedInFrame_2e_btriple_lowlevel
ref	0	hoare	#coq-Triples-BakedInFrame_2e_hoare
ref	0	\	#coq-LibSepReference-11dbc5cc324072f557c3f348a31ba1a0
ref	0	u	#coq-LibSepReference-11dbc5cc324072f557c3f348a31ba1a0
ref	0	hstar_intro	#coq-LibSepReference-SepSimplArgs_2e_hstar_intro
ref	0	\	#coq-LibSepReference-11dbc5cc324072f557c3f348a31ba1a0
ref	0	u	#coq-LibSepReference-11dbc5cc324072f557c3f348a31ba1a0
ref	0	hstar_intro	#coq-LibSepReference-SepSimplArgs_2e_hstar_intro
"#

/-- Links of the Coq block `(links := 84)`. -/
def b84 : String := r#"
def	0	beval_let	coq-Triples-BakedInFrame_2e_beval_let
def	0	s₁	coq-Triples-s1_3a_481
def	0	s₂	coq-Triples-s2_3a_482
def	0	s₃	coq-Triples-s3_3a_483
def	0	v₁	coq-Triples-v1_3a_484
def	0	v₂	coq-Triples-v2_3a_485
def	0	x	coq-Triples-x_3a_486
def	0	t₁	coq-Triples-t1_3a_487
def	0	t₂	coq-Triples-t2_3a_488
ref	0	beval	#coq-Triples-BakedInFrame_2e_beval
ref	0	s₁	#coq-Triples-s1_3a_481
ref	0	t₁	#coq-Triples-t1_3a_487
ref	0	s₂	#coq-Triples-s2_3a_482
ref	0	v₁	#coq-Triples-v1_3a_484
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	beval	#coq-Triples-BakedInFrame_2e_beval
ref	0	s₂	#coq-Triples-s2_3a_482
ref	0	subst	#coq-LibSepReference-subst
ref	0	x	#coq-Triples-x_3a_486
ref	0	v₁	#coq-Triples-v1_3a_484
ref	0	t₂	#coq-Triples-t2_3a_488
ref	0	s₃	#coq-Triples-s3_3a_483
ref	0	v₂	#coq-Triples-v2_3a_485
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	beval	#coq-Triples-BakedInFrame_2e_beval
ref	0	s₁	#coq-Triples-s1_3a_481
ref	0	trm_let	#coq-LibSepReference-trm_let
ref	0	x	#coq-Triples-x_3a_486
ref	0	t₁	#coq-Triples-t1_3a_487
ref	0	t₂	#coq-Triples-t2_3a_488
ref	0	s₃	#coq-Triples-s3_3a_483
ref	0	v₂	#coq-Triples-v2_3a_485
"#

/-- Links of the Coq block `(links := 85)`. -/
def b85 : String := r#"
def	0	hoare_let	coq-Triples-BakedInFrame_2e_hoare_let
def	0	x	coq-Triples-x_3a_491
def	0	t₁	coq-Triples-t1_3a_492
def	0	t₂	coq-Triples-t2_3a_493
def	0	H	coq-Triples-H_3a_494
def	0	Q	coq-Triples-Q_3a_495
def	0	Q₁	coq-Triples-Q1_3a_496
ref	0	hoare	#coq-Triples-BakedInFrame_2e_hoare
ref	0	t₁	#coq-Triples-t1_3a_492
ref	0	H	#coq-Triples-H_3a_494
ref	0	Q₁	#coq-Triples-Q1_3a_496
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	v	coq-Triples-v_3a_497
ref	0	hoare	#coq-Triples-BakedInFrame_2e_hoare
ref	0	subst	#coq-LibSepReference-subst
ref	0	x	#coq-Triples-x_3a_491
ref	0	v	#coq-Triples-v_3a_497
ref	0	t₂	#coq-Triples-t2_3a_493
ref	0	Q₁	#coq-Triples-Q1_3a_496
ref	0	v	#coq-Triples-v_3a_497
ref	0	Q	#coq-Triples-Q_3a_495
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	hoare	#coq-Triples-BakedInFrame_2e_hoare
ref	0	trm_let	#coq-LibSepReference-trm_let
ref	0	x	#coq-Triples-x_3a_491
ref	0	t₁	#coq-Triples-t1_3a_492
ref	0	t₂	#coq-Triples-t2_3a_493
ref	0	H	#coq-Triples-H_3a_494
ref	0	Q	#coq-Triples-Q_3a_495
"#

/-- Links of the Coq block `(links := 86)`. -/
def b86 : String := r#"
def	0	btriple_let	coq-Triples-BakedInFrame_2e_btriple_let
def	0	x	coq-Triples-x_3a_498
def	0	t₁	coq-Triples-t1_3a_499
def	0	t₂	coq-Triples-t2_3a_500
def	0	Q₁	coq-Triples-Q1_3a_501
def	0	H	coq-Triples-H_3a_502
def	0	Q	coq-Triples-Q_3a_503
ref	0	btriple	#coq-Triples-BakedInFrame_2e_btriple
ref	0	t₁	#coq-Triples-t1_3a_499
ref	0	H	#coq-Triples-H_3a_502
ref	0	Q₁	#coq-Triples-Q1_3a_501
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	v₁	coq-Triples-v1_3a_504
ref	0	btriple	#coq-Triples-BakedInFrame_2e_btriple
ref	0	subst	#coq-LibSepReference-subst
ref	0	x	#coq-Triples-x_3a_498
ref	0	v₁	#coq-Triples-v1_3a_504
ref	0	t₂	#coq-Triples-t2_3a_500
ref	0	Q₁	#coq-Triples-Q1_3a_501
ref	0	v₁	#coq-Triples-v1_3a_504
ref	0	Q	#coq-Triples-Q_3a_503
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	btriple	#coq-Triples-BakedInFrame_2e_btriple
ref	0	trm_let	#coq-LibSepReference-trm_let
ref	0	x	#coq-Triples-x_3a_498
ref	0	t₁	#coq-Triples-t1_3a_499
ref	0	t₂	#coq-Triples-t2_3a_500
ref	0	H	#coq-Triples-H_3a_502
ref	0	Q	#coq-Triples-Q_3a_503
"#

/-- Links of the Coq block `(links := 87)`. -/
def b87 : String := r#"
ref	0	BakedInFrame	#coq-Triples-BakedInFrame
"#

end SLF.Triples.CoqLinks

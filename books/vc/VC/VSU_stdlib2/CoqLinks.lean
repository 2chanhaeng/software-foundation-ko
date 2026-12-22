/-!
The identifier links of the Coq blocks of `VC.VSU_stdlib2`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace VC.VSU_stdlib2.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	VC.Spec_stdlib	@Spec_stdlib
def	0	CompSpecs	coq-VSU_stdlib2-CompSpecs
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	tcell	coq-VSU_stdlib2-tcell
def	0	freelistrep	coq-VSU_stdlib2-freelistrep
def	0	n	coq-VSU_stdlib2-n_3a_1
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	p	coq-VSU_stdlib2-p_3a_2
ref	0	n	#coq-VSU_stdlib2-n_3a_1
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
def	0	y	coq-VSU_stdlib2-y_3a_5
ref	0	tcell	#coq-VSU_stdlib2-tcell
ref	0	p	#coq-VSU_stdlib2-p_3a_2
ref	0	tcell	#coq-VSU_stdlib2-tcell
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	y	#coq-VSU_stdlib2-y_3a_5
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)))	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	p	#coq-VSU_stdlib2-p_3a_2
ref	0	freelistrep	@VSU_stdlib2
ref	0	y	#coq-VSU_stdlib2-y_3a_5
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
ref	0	p	#coq-VSU_stdlib2-p_3a_2
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	freelistrep	#coq-VSU_stdlib2-freelistrep
def	0	freelistrep_local_prop	coq-VSU_stdlib2-freelistrep_local_prop
def	0	n	coq-VSU_stdlib2-n_3a_6
def	0	p	coq-VSU_stdlib2-p_3a_7
ref	0	freelistrep	#coq-VSU_stdlib2-freelistrep
ref	0	n	#coq-VSU_stdlib2-n_3a_6
ref	0	p	#coq-VSU_stdlib2-p_3a_7
ref	0	p	#coq-VSU_stdlib2-p_3a_7
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	n	#coq-VSU_stdlib2-n_3a_6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	p	#coq-VSU_stdlib2-p_3a_7
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	n	#coq-VSU_stdlib2-n_3a_6
ref	0	>	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'>'_x
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	p	#coq-VSU_stdlib2-p_3a_7
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
def	0	freelistrep_valid_pointer	coq-VSU_stdlib2-freelistrep_valid_pointer
def	0	n	coq-VSU_stdlib2-n_3a_8
def	0	p	coq-VSU_stdlib2-p_3a_9
ref	0	freelistrep	#coq-VSU_stdlib2-freelistrep
ref	0	n	#coq-VSU_stdlib2-n_3a_8
ref	0	p	#coq-VSU_stdlib2-p_3a_9
ref	0	p	#coq-VSU_stdlib2-p_3a_9
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	malloc_token_sz	coq-VSU_stdlib2-malloc_token_sz
def	0	sh	coq-VSU_stdlib2-sh_3a_10
def	0	n	coq-VSU_stdlib2-n_3a_11
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
def	0	p	coq-VSU_stdlib2-p_3a_12
ref	0	tcell	#coq-VSU_stdlib2-tcell
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	p	#coq-VSU_stdlib2-p_3a_12
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	tcell	#coq-VSU_stdlib2-tcell
ref	0	p	#coq-VSU_stdlib2-p_3a_12
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#6f909ea2391c6073ff1047e870dd64e2
ref	0	n	#coq-VSU_stdlib2-n_3a_11
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#6f909ea2391c6073ff1047e870dd64e2
ref	0	tcell	#coq-VSU_stdlib2-tcell
ref	0	tcell	#coq-VSU_stdlib2-tcell
ref	0	-	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	n	#coq-VSU_stdlib2-n_3a_11
ref	0	n	#coq-VSU_stdlib2-n_3a_11
ref	0	p	#coq-VSU_stdlib2-p_3a_12
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	malloc_token_sz_valid_pointer	coq-VSU_stdlib2-malloc_token_sz_valid_pointer
def	0	sh	coq-VSU_stdlib2-sh_3a_13
def	0	sz	coq-VSU_stdlib2-sz_3a_14
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
def	0	p	coq-VSU_stdlib2-p_3a_15
ref	0	sz	#coq-VSU_stdlib2-sz_3a_14
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#306329b0eca7a2b86c198702f594ad8e
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	malloc_token_sz	#coq-VSU_stdlib2-malloc_token_sz
ref	0	sh	#coq-VSU_stdlib2-sh_3a_13
ref	0	sz	#coq-VSU_stdlib2-sz_3a_14
ref	0	p	#coq-VSU_stdlib2-p_3a_15
ref	0	p	#coq-VSU_stdlib2-p_3a_15
def	0	malloc_token_sz_local_facts	coq-VSU_stdlib2-malloc_token_sz_local_facts
def	0	sh	coq-VSU_stdlib2-sh_3a_16
def	0	sz	coq-VSU_stdlib2-sz_3a_17
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
def	0	p	coq-VSU_stdlib2-p_3a_18
ref	0	malloc_token_sz	#coq-VSU_stdlib2-malloc_token_sz
ref	0	sh	#coq-VSU_stdlib2-sh_3a_16
ref	0	sz	#coq-VSU_stdlib2-sz_3a_17
ref	0	p	#coq-VSU_stdlib2-p_3a_18
ref	0	sz	#coq-VSU_stdlib2-sz_3a_17
ref	0	p	#coq-VSU_stdlib2-p_3a_18
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	N	coq-VSU_stdlib2-N
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
ref	0	proj1_sig	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#proj1_sig
def	0	N_eq	coq-VSU_stdlib2-N_eq
ref	0	N	#coq-VSU_stdlib2-N
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	proj2_sig	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#proj2_sig
ref	0	N_eq	#coq-VSU_stdlib2-N_eq
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	Digression	coq-VSU_stdlib2-Digression
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	N'	coq-VSU_stdlib2-Digression_2e_N_27_
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	N''	coq-VSU_stdlib2-Digression_2e_N_27__27_
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	N	coq-VSU_stdlib2-Digression_2e_N
ref	0	proj1_sig	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#proj1_sig
def	0	N_eq	coq-VSU_stdlib2-Digression_2e_N_eq
ref	0	N	#coq-VSU_stdlib2-Digression_2e_N
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	proj2_sig	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#proj2_sig
ref	0	N_eq	#coq-VSU_stdlib2-Digression_2e_N_eq
ref	0	N_eq	#coq-VSU_stdlib2-Digression_2e_N_eq
ref	0	Digression	#coq-VSU_stdlib2-Digression
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	mem_mgr	coq-VSU_stdlib2-mem_mgr
def	0	gv	coq-VSU_stdlib2-gv_3a_19
def	0	i	coq-VSU_stdlib2-i_3a_20
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
def	0	p	coq-VSU_stdlib2-p_3a_21
def	0	frees	coq-VSU_stdlib2-frees_3a_22
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#6f909ea2391c6073ff1047e870dd64e2
ref	0	i	#coq-VSU_stdlib2-i_3a_20
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#6f909ea2391c6073ff1047e870dd64e2
ref	0	N	#coq-VSU_stdlib2-N
ref	0	i	#coq-VSU_stdlib2-i_3a_20
ref	0	gv	#coq-VSU_stdlib2-gv_3a_19
ref	0	tcell	#coq-VSU_stdlib2-tcell
ref	0	N	#coq-VSU_stdlib2-N
ref	0	-	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	i	#coq-VSU_stdlib2-i_3a_20
ref	0	tcell	#coq-VSU_stdlib2-tcell
ref	0	N	#coq-VSU_stdlib2-N
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	i	#coq-VSU_stdlib2-i_3a_20
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	gv	#coq-VSU_stdlib2-gv_3a_19
ref	0	tcell	#coq-VSU_stdlib2-tcell
ref	0	p	#coq-VSU_stdlib2-p_3a_21
ref	0	gv	#coq-VSU_stdlib2-gv_3a_19
ref	0	freelistrep	#coq-VSU_stdlib2-freelistrep
ref	0	frees	#coq-VSU_stdlib2-frees_3a_22
ref	0	p	#coq-VSU_stdlib2-p_3a_21
def	0	M	coq-VSU_stdlib2-M
ref	0	MallocFreeAPD	#coq-Spec_stdlib-MallocFreeAPD
ref	0	Build_MallocFreeAPD	@Spec_stdlib
ref	0	mem_mgr	#coq-VSU_stdlib2-mem_mgr
ref	0	malloc_token_sz	#coq-VSU_stdlib2-malloc_token_sz
ref	0	malloc_token_sz_valid_pointer	#coq-VSU_stdlib2-malloc_token_sz_valid_pointer
ref	0	malloc_token_sz_local_facts	#coq-VSU_stdlib2-malloc_token_sz_local_facts
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
def	0	MF_ASI	coq-VSU_stdlib2-MF_ASI
ref	0	MallocFreeASI	#coq-Spec_stdlib-MallocFreeASI
ref	0	M	#coq-VSU_stdlib2-M
def	0	MF_imported_specs	coq-VSU_stdlib2-MF_imported_specs
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
def	0	MF_internal_specs	coq-VSU_stdlib2-MF_internal_specs
ref	0	MF_ASI	#coq-VSU_stdlib2-MF_ASI
def	0	MF_globals	coq-VSU_stdlib2-MF_globals
def	0	gv	coq-VSU_stdlib2-gv_3a_23
ref	0	Spec_stdlib.mem_mgr	#coq-Spec_stdlib-mem_mgr
ref	0	M	#coq-VSU_stdlib2-M
ref	0	gv	#coq-VSU_stdlib2-gv_3a_23
def	0	MFVprog	coq-VSU_stdlib2-MFVprog
def	0	MFGprog	coq-VSU_stdlib2-MFGprog
ref	0	MF_imported_specs	#coq-VSU_stdlib2-MF_imported_specs
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	MF_internal_specs	#coq-VSU_stdlib2-MF_internal_specs
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	body_malloc	coq-VSU_stdlib2-body_malloc
ref	0	MFVprog	#coq-VSU_stdlib2-MFVprog
ref	0	MFGprog	#coq-VSU_stdlib2-MFGprog
ref	0	malloc_spec_sz	#coq-Spec_stdlib-malloc_spec_sz
ref	0	M	#coq-VSU_stdlib2-M
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	body_free	coq-VSU_stdlib2-body_free
ref	0	MFVprog	#coq-VSU_stdlib2-MFVprog
ref	0	MFGprog	#coq-VSU_stdlib2-MFGprog
ref	0	free_spec_sz	#coq-Spec_stdlib-free_spec_sz
ref	0	M	#coq-VSU_stdlib2-M
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
def	0	body_exit	coq-VSU_stdlib2-body_exit
ref	0	MFVprog	#coq-VSU_stdlib2-MFVprog
ref	0	MFGprog	#coq-VSU_stdlib2-MFGprog
ref	0	exit_spec	#coq-Spec_stdlib-exit_spec
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
def	0	initialize	coq-VSU_stdlib2-initialize
ref	0	MF_globals	#coq-VSU_stdlib2-MF_globals
ref	0	MF_globals	#coq-VSU_stdlib2-MF_globals
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
def	0	MF_Externs	coq-VSU_stdlib2-MF_Externs
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
def	0	MallocFreeVSU	coq-VSU_stdlib2-MallocFreeVSU
ref	0	MF_Externs	#coq-VSU_stdlib2-MF_Externs
ref	0	MF_imported_specs	#coq-VSU_stdlib2-MF_imported_specs
ref	0	MF_ASI	#coq-VSU_stdlib2-MF_ASI
ref	0	MF_globals	#coq-VSU_stdlib2-MF_globals
ref	0	MF_internal_specs	#coq-VSU_stdlib2-MF_internal_specs
ref	0	body_malloc	#coq-VSU_stdlib2-body_malloc
ref	0	body_free	#coq-VSU_stdlib2-body_free
ref	0	body_exit	#coq-VSU_stdlib2-body_exit
ref	0	initialize	#coq-VSU_stdlib2-initialize
"#

end VC.VSU_stdlib2.CoqLinks

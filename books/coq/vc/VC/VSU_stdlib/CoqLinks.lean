/-!
The identifier links of the Coq blocks of `VC.VSU_stdlib`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace VC.VSU_stdlib.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	VC.Spec_stdlib	@Spec_stdlib
def	0	CompSpecs	coq-VSU_stdlib-CompSpecs
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	M	coq-VSU_stdlib-M
ref	0	MallocFreeAPD	#coq-Spec_stdlib-MallocFreeAPD
def	0	make_mem_mgr	coq-VSU_stdlib-make_mem_mgr
def	0	gv	coq-VSU_stdlib-gv_3a_3
ref	0	mem_mgr	#coq-Spec_stdlib-mem_mgr
ref	0	M	#coq-VSU_stdlib-M
ref	0	gv	#coq-VSU_stdlib-gv_3a_3
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	body_malloc	coq-VSU_stdlib-body_malloc
def	0	Espec	coq-VSU_stdlib-Espec_3a_6
def	0	cs	coq-VSU_stdlib-cs_3a_7
ref	0	snd	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#snd
ref	0	malloc_spec_sz	#coq-Spec_stdlib-malloc_spec_sz
ref	0	M	#coq-VSU_stdlib-M
def	0	body_free	coq-VSU_stdlib-body_free
def	0	Espec	coq-VSU_stdlib-Espec_3a_10
def	0	cs	coq-VSU_stdlib-cs_3a_11
ref	0	snd	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#snd
ref	0	free_spec_sz	#coq-Spec_stdlib-free_spec_sz
ref	0	M	#coq-VSU_stdlib-M
def	0	body_exit	coq-VSU_stdlib-body_exit
def	0	Espec	coq-VSU_stdlib-Espec_3a_14
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	snd	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#snd
ref	0	exit_spec	#coq-Spec_stdlib-exit_spec
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	placeholder_spec	coq-VSU_stdlib-placeholder_spec
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	MF_ASI	coq-VSU_stdlib-MF_ASI
ref	0	MallocFreeASI	#coq-Spec_stdlib-MallocFreeASI
ref	0	M	#coq-VSU_stdlib-M
def	0	MF_imported_specs	coq-VSU_stdlib-MF_imported_specs
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
def	0	MF_internal_specs	coq-VSU_stdlib-MF_internal_specs
ref	0	placeholder_spec	#coq-VSU_stdlib-placeholder_spec
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	MF_ASI	#coq-VSU_stdlib-MF_ASI
def	0	MF_globals	coq-VSU_stdlib-MF_globals
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Spec_stdlib.mem_mgr	#coq-Spec_stdlib-mem_mgr
ref	0	M	#coq-VSU_stdlib-M
def	0	MFVprog	coq-VSU_stdlib-MFVprog
def	0	MFGprog	coq-VSU_stdlib-MFGprog
ref	0	MF_imported_specs	#coq-VSU_stdlib-MF_imported_specs
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	MF_internal_specs	#coq-VSU_stdlib-MF_internal_specs
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	semax_func_cons_malloc_aux	coq-VSU_stdlib-semax_func_cons_malloc_aux
def	0	cs	coq-VSU_stdlib-cs_3a_17
def	0	gv	coq-VSU_stdlib-gv_3a_18
def	0	gx	coq-VSU_stdlib-gx_3a_19
def	0	ret	coq-VSU_stdlib-ret_3a_20
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
def	0	n	coq-VSU_stdlib-n_3a_21
def	0	x	coq-VSU_stdlib-x_3a_22
ref	0	x	#coq-VSU_stdlib-x_3a_22
ref	0	mem_mgr	#coq-Spec_stdlib-mem_mgr
ref	0	M	#coq-VSU_stdlib-M
ref	0	gv	#coq-VSU_stdlib-gv_3a_18
ref	0	x	#coq-VSU_stdlib-x_3a_22
ref	0	malloc_token_sz	#coq-Spec_stdlib-malloc_token_sz
ref	0	M	#coq-VSU_stdlib-M
ref	0	n	#coq-VSU_stdlib-n_3a_21
ref	0	x	#coq-VSU_stdlib-x_3a_22
ref	0	n	#coq-VSU_stdlib-n_3a_21
ref	0	x	#coq-VSU_stdlib-x_3a_22
ref	1	ret	#coq-VSU_stdlib-ret_3a_20
ref	0	ret	#coq-VSU_stdlib-ret_3a_20
def	0	MF_E	coq-VSU_stdlib-MF_E
ref	0	MF_ASI	#coq-VSU_stdlib-MF_ASI
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	initialize	coq-VSU_stdlib-initialize
ref	0	MF_globals	#coq-VSU_stdlib-MF_globals
ref	0	make_mem_mgr	#coq-VSU_stdlib-make_mem_mgr
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	MallocFreeVSU	coq-VSU_stdlib-MallocFreeVSU
ref	0	MF_E	#coq-VSU_stdlib-MF_E
ref	0	MF_imported_specs	#coq-VSU_stdlib-MF_imported_specs
ref	0	MF_ASI	#coq-VSU_stdlib-MF_ASI
ref	0	MF_globals	#coq-VSU_stdlib-MF_globals
ref	0	MF_internal_specs	#coq-VSU_stdlib-MF_internal_specs
ref	0	body_malloc	#coq-VSU_stdlib-body_malloc
ref	0	CompSpecs	#coq-VSU_stdlib-CompSpecs
ref	0	semax_func_cons_malloc_aux	#coq-VSU_stdlib-semax_func_cons_malloc_aux
ref	0	body_free	#coq-VSU_stdlib-body_free
ref	0	CompSpecs	#coq-VSU_stdlib-CompSpecs
ref	0	body_exit	#coq-VSU_stdlib-body_exit
ref	0	initialize	#coq-VSU_stdlib-initialize
"#

end VC.VSU_stdlib.CoqLinks

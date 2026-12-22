/-!
The identifier links of the Coq blocks of `VC.Spec_stdlib`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace VC.Spec_stdlib.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	VC.Preface	@Preface
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	MallocFreeAPD	coq-Spec_stdlib-MallocFreeAPD
def	0	mem_mgr	coq-Spec_stdlib-mem_mgr
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	malloc_token_sz	coq-Spec_stdlib-malloc_token_sz
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	malloc_token_sz_valid_pointer	coq-Spec_stdlib-malloc_token_sz_valid_pointer
def	0	sh	coq-Spec_stdlib-sh_3a_4
def	0	sz	coq-Spec_stdlib-sz_3a_5
def	0	p	coq-Spec_stdlib-p_3a_6
ref	0	sz	#coq-Spec_stdlib-sz_3a_5
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#306329b0eca7a2b86c198702f594ad8e
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	malloc_token_sz	@Spec_stdlib
ref	0	sh	#coq-Spec_stdlib-sh_3a_4
ref	0	sz	#coq-Spec_stdlib-sz_3a_5
ref	0	p	#coq-Spec_stdlib-p_3a_6
ref	0	p	#coq-Spec_stdlib-p_3a_6
def	0	malloc_token_sz_local_facts	coq-Spec_stdlib-malloc_token_sz_local_facts
def	0	sh	coq-Spec_stdlib-sh_3a_8
def	0	sz	coq-Spec_stdlib-sz_3a_9
def	0	p	coq-Spec_stdlib-p_3a_10
ref	0	malloc_token_sz	@Spec_stdlib
ref	0	sh	#coq-Spec_stdlib-sh_3a_8
ref	0	sz	#coq-Spec_stdlib-sz_3a_9
ref	0	p	#coq-Spec_stdlib-p_3a_10
ref	0	sz	#coq-Spec_stdlib-sz_3a_9
ref	0	p	#coq-Spec_stdlib-p_3a_10
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	MallocFreeASI	coq-Spec_stdlib-MallocFreeASI
def	0	M	coq-Spec_stdlib-MallocFreeASI_2e_M
ref	0	MallocFreeAPD	#coq-Spec_stdlib-MallocFreeAPD
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	malloc_spec_sz	coq-Spec_stdlib-malloc_spec_sz
def	0	n	coq-Spec_stdlib-n_3a_14
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
def	0	gv	coq-Spec_stdlib-gv_3a_15
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#6f909ea2391c6073ff1047e870dd64e2
ref	0	n	#coq-Spec_stdlib-n_3a_14
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#6f909ea2391c6073ff1047e870dd64e2
ref	0	n	#coq-Spec_stdlib-n_3a_14
ref	0	gv	#coq-Spec_stdlib-gv_3a_15
ref	0	mem_mgr	#coq-Spec_stdlib-mem_mgr
ref	0	M	#coq-Spec_stdlib-MallocFreeASI_2e_M
ref	0	gv	#coq-Spec_stdlib-gv_3a_15
def	0	p	coq-Spec_stdlib-p_3a_18
ref	0	p	#coq-Spec_stdlib-p_3a_18
ref	0	mem_mgr	#coq-Spec_stdlib-mem_mgr
ref	0	M	#coq-Spec_stdlib-MallocFreeASI_2e_M
ref	0	gv	@Spec_stdlib
ref	0	p	#coq-Spec_stdlib-p_3a_18
ref	0	malloc_token_sz	#coq-Spec_stdlib-malloc_token_sz
ref	0	M	#coq-Spec_stdlib-MallocFreeASI_2e_M
ref	0	n	@Spec_stdlib
ref	0	p	#coq-Spec_stdlib-p_3a_18
ref	0	n	@Spec_stdlib
ref	0	p	#coq-Spec_stdlib-p_3a_18
def	0	free_spec_sz	coq-Spec_stdlib-free_spec_sz
def	0	n	coq-Spec_stdlib-n_3a_19
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
def	0	p	coq-Spec_stdlib-p_3a_20
def	0	gv	coq-Spec_stdlib-gv_3a_21
ref	0	p	#coq-Spec_stdlib-p_3a_20
ref	0	gv	#coq-Spec_stdlib-gv_3a_21
ref	0	mem_mgr	#coq-Spec_stdlib-mem_mgr
ref	0	M	#coq-Spec_stdlib-MallocFreeASI_2e_M
ref	0	gv	#coq-Spec_stdlib-gv_3a_21
ref	0	p	#coq-Spec_stdlib-p_3a_20
ref	0	malloc_token_sz	#coq-Spec_stdlib-malloc_token_sz
ref	0	M	#coq-Spec_stdlib-MallocFreeASI_2e_M
ref	0	n	#coq-Spec_stdlib-n_3a_19
ref	0	p	#coq-Spec_stdlib-p_3a_20
ref	0	n	#coq-Spec_stdlib-n_3a_19
ref	0	p	#coq-Spec_stdlib-p_3a_20
ref	0	mem_mgr	#coq-Spec_stdlib-mem_mgr
ref	0	M	#coq-Spec_stdlib-MallocFreeASI_2e_M
ref	0	gv	@Spec_stdlib
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	exit_spec	coq-Spec_stdlib-exit_spec
def	0	i	coq-Spec_stdlib-i_3a_25
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
ref	0	i	#coq-Spec_stdlib-i_3a_25
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	malloc_spec_sz	#coq-Spec_stdlib-malloc_spec_sz
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	free_spec_sz	#coq-Spec_stdlib-free_spec_sz
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	exit_spec	#coq-Spec_stdlib-exit_spec
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	MallocFreeASI	#coq-Spec_stdlib-MallocFreeASI
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	malloc_token	coq-Spec_stdlib-malloc_token
def	0	cs	coq-Spec_stdlib-cs_3a_27
def	0	M	coq-Spec_stdlib-M_3a_28
ref	0	MallocFreeAPD	#coq-Spec_stdlib-MallocFreeAPD
def	0	sh	coq-Spec_stdlib-sh_3a_29
def	0	t	coq-Spec_stdlib-t_3a_30
def	0	v	coq-Spec_stdlib-v_3a_31
ref	0	t	#coq-Spec_stdlib-t_3a_30
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	v	#coq-Spec_stdlib-v_3a_31
ref	0	malloc_token_sz	#coq-Spec_stdlib-malloc_token_sz
ref	0	M	#coq-Spec_stdlib-M_3a_28
ref	0	sh	#coq-Spec_stdlib-sh_3a_29
ref	0	t	#coq-Spec_stdlib-t_3a_30
ref	0	v	#coq-Spec_stdlib-v_3a_31
def	0	malloc_token_valid_pointer	coq-Spec_stdlib-malloc_token_valid_pointer
def	0	cs	coq-Spec_stdlib-cs_3a_32
def	0	M	coq-Spec_stdlib-M_3a_33
def	0	sh	coq-Spec_stdlib-sh_3a_34
def	0	t	coq-Spec_stdlib-t_3a_35
def	0	p	coq-Spec_stdlib-p_3a_36
ref	0	t	#coq-Spec_stdlib-t_3a_35
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#306329b0eca7a2b86c198702f594ad8e
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	malloc_token	#coq-Spec_stdlib-malloc_token
ref	0	M	#coq-Spec_stdlib-M_3a_33
ref	0	sh	#coq-Spec_stdlib-sh_3a_34
ref	0	t	#coq-Spec_stdlib-t_3a_35
ref	0	p	#coq-Spec_stdlib-p_3a_36
ref	0	p	#coq-Spec_stdlib-p_3a_36
ref	0	malloc_token	#coq-Spec_stdlib-malloc_token
ref	0	malloc_token_sz_valid_pointer	#coq-Spec_stdlib-malloc_token_sz_valid_pointer
ref	0	malloc_token	#coq-Spec_stdlib-malloc_token
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#306329b0eca7a2b86c198702f594ad8e
ref	0	>	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'>'_x
ref	0	malloc_token_sz	#coq-Spec_stdlib-malloc_token_sz
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#306329b0eca7a2b86c198702f594ad8e
ref	0	>	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'>'_x
ref	0	malloc_token	#coq-Spec_stdlib-malloc_token
ref	0	malloc_token_valid_pointer	#coq-Spec_stdlib-malloc_token_valid_pointer
def	0	malloc_token_local_facts	coq-Spec_stdlib-malloc_token_local_facts
def	0	cs	coq-Spec_stdlib-cs_3a_37
def	0	M	coq-Spec_stdlib-M_3a_38
def	0	sh	coq-Spec_stdlib-sh_3a_39
def	0	t	coq-Spec_stdlib-t_3a_40
def	0	p	coq-Spec_stdlib-p_3a_41
ref	0	malloc_token	#coq-Spec_stdlib-malloc_token
ref	0	M	#coq-Spec_stdlib-M_3a_38
ref	0	sh	#coq-Spec_stdlib-sh_3a_39
ref	0	t	#coq-Spec_stdlib-t_3a_40
ref	0	p	#coq-Spec_stdlib-p_3a_41
ref	0	t	#coq-Spec_stdlib-t_3a_40
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	p	#coq-Spec_stdlib-p_3a_41
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	t	#coq-Spec_stdlib-t_3a_40
ref	0	p	#coq-Spec_stdlib-p_3a_41
ref	0	malloc_token	#coq-Spec_stdlib-malloc_token
ref	0	malloc_token_sz_local_facts	#coq-Spec_stdlib-malloc_token_sz_local_facts
def	0	malloc_spec	coq-Spec_stdlib-malloc_spec
def	0	M	coq-Spec_stdlib-M_3a_42
ref	0	MallocFreeAPD	#coq-Spec_stdlib-MallocFreeAPD
def	0	cs	coq-Spec_stdlib-cs_3a_43
def	0	t	coq-Spec_stdlib-t_3a_44
def	0	gv	coq-Spec_stdlib-gv_3a_45
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#6f909ea2391c6073ff1047e870dd64e2
ref	0	t	#coq-Spec_stdlib-t_3a_44
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#6f909ea2391c6073ff1047e870dd64e2
ref	0	t	#coq-Spec_stdlib-t_3a_44
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	t	#coq-Spec_stdlib-t_3a_44
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	t	#coq-Spec_stdlib-t_3a_44
ref	0	gv	#coq-Spec_stdlib-gv_3a_45
ref	0	mem_mgr	#coq-Spec_stdlib-mem_mgr
ref	0	M	#coq-Spec_stdlib-M_3a_42
ref	0	gv	#coq-Spec_stdlib-gv_3a_45
def	0	p	coq-Spec_stdlib-p_3a_47
ref	0	p	#coq-Spec_stdlib-p_3a_47
ref	0	mem_mgr	#coq-Spec_stdlib-mem_mgr
ref	0	M	#coq-Spec_stdlib-M_3a_42
ref	0	gv	@Spec_stdlib
ref	0	p	#coq-Spec_stdlib-p_3a_47
ref	0	malloc_token	#coq-Spec_stdlib-malloc_token
ref	0	M	#coq-Spec_stdlib-M_3a_42
ref	0	t	#coq-Spec_stdlib-t_3a_44
ref	0	p	#coq-Spec_stdlib-p_3a_47
ref	0	t	#coq-Spec_stdlib-t_3a_44
ref	0	p	#coq-Spec_stdlib-p_3a_47
def	0	free_spec	coq-Spec_stdlib-free_spec
def	0	M	coq-Spec_stdlib-M_3a_48
ref	0	MallocFreeAPD	#coq-Spec_stdlib-MallocFreeAPD
def	0	cs	coq-Spec_stdlib-cs_3a_49
def	0	t	coq-Spec_stdlib-t_3a_50
def	0	p	coq-Spec_stdlib-p_3a_51
def	0	gv	coq-Spec_stdlib-gv_3a_52
ref	0	p	#coq-Spec_stdlib-p_3a_51
ref	0	gv	#coq-Spec_stdlib-gv_3a_52
ref	0	mem_mgr	#coq-Spec_stdlib-mem_mgr
ref	0	M	#coq-Spec_stdlib-M_3a_48
ref	0	gv	#coq-Spec_stdlib-gv_3a_52
ref	0	p	#coq-Spec_stdlib-p_3a_51
ref	0	malloc_token	#coq-Spec_stdlib-malloc_token
ref	0	M	#coq-Spec_stdlib-M_3a_48
ref	0	t	#coq-Spec_stdlib-t_3a_50
ref	0	p	#coq-Spec_stdlib-p_3a_51
ref	0	t	#coq-Spec_stdlib-t_3a_50
ref	0	p	#coq-Spec_stdlib-p_3a_51
ref	0	mem_mgr	#coq-Spec_stdlib-mem_mgr
ref	0	M	#coq-Spec_stdlib-M_3a_48
ref	0	gv	@Spec_stdlib
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	malloc_spec_sub	coq-Spec_stdlib-malloc_spec_sub
def	0	M	coq-Spec_stdlib-M_3a_55
ref	0	MallocFreeAPD	#coq-Spec_stdlib-MallocFreeAPD
def	0	cs	coq-Spec_stdlib-cs_3a_56
def	0	t	coq-Spec_stdlib-t_3a_57
ref	0	snd	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#snd
ref	0	malloc_spec_sz	#coq-Spec_stdlib-malloc_spec_sz
ref	0	M	#coq-Spec_stdlib-M_3a_55
ref	0	snd	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#snd
ref	0	malloc_spec	#coq-Spec_stdlib-malloc_spec
ref	0	M	#coq-Spec_stdlib-M_3a_55
ref	0	t	#coq-Spec_stdlib-t_3a_57
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	malloc_token	#coq-Spec_stdlib-malloc_token
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
def	0	free_spec_sub	coq-Spec_stdlib-free_spec_sub
def	0	M	coq-Spec_stdlib-M_3a_58
ref	0	MallocFreeAPD	#coq-Spec_stdlib-MallocFreeAPD
def	0	cs	coq-Spec_stdlib-cs_3a_59
def	0	t	coq-Spec_stdlib-t_3a_60
ref	0	snd	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#snd
ref	0	free_spec_sz	#coq-Spec_stdlib-free_spec_sz
ref	0	M	#coq-Spec_stdlib-M_3a_58
ref	0	snd	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#snd
ref	0	free_spec	#coq-Spec_stdlib-free_spec
ref	0	M	#coq-Spec_stdlib-M_3a_58
ref	0	t	#coq-Spec_stdlib-t_3a_60
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	malloc_token	#coq-Spec_stdlib-malloc_token
"#

end VC.Spec_stdlib.CoqLinks

/-!
The identifier links of the Coq blocks of `VC.Verif_stack`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace VC.Verif_stack.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	VC.Preface	@Preface
def	0	CompSpecs	coq-Verif_stack-CompSpecs
def	0	Vprog	coq-Verif_stack-Vprog
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	malloc_spec_example	coq-Verif_stack-malloc_spec_example
def	0	t	coq-Verif_stack-t_3a_1
def	0	gv	coq-Verif_stack-gv_3a_2
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#6f909ea2391c6073ff1047e870dd64e2
ref	0	t	#coq-Verif_stack-t_3a_1
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#6f909ea2391c6073ff1047e870dd64e2
ref	0	t	#coq-Verif_stack-t_3a_1
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	t	#coq-Verif_stack-t_3a_1
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	t	#coq-Verif_stack-t_3a_1
ref	0	gv	#coq-Verif_stack-gv_3a_2
def	0	p	coq-Verif_stack-p_3a_5
ref	0	p	#coq-Verif_stack-p_3a_5
ref	0	gv	@Verif_stack
ref	0	p	#coq-Verif_stack-p_3a_5
ref	0	t	@Verif_stack
ref	0	p	#coq-Verif_stack-p_3a_5
ref	0	t	@Verif_stack
ref	0	p	#coq-Verif_stack-p_3a_5
def	0	free_spec_example	coq-Verif_stack-free_spec_example
def	0	t	coq-Verif_stack-t_3a_6
def	0	p	coq-Verif_stack-p_3a_7
def	0	gv	coq-Verif_stack-gv_3a_8
ref	0	p	#coq-Verif_stack-p_3a_7
ref	0	gv	#coq-Verif_stack-gv_3a_8
ref	0	t	#coq-Verif_stack-t_3a_6
ref	0	p	#coq-Verif_stack-p_3a_7
ref	0	t	#coq-Verif_stack-t_3a_6
ref	0	p	#coq-Verif_stack-p_3a_7
ref	0	gv	@Verif_stack
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	listrep	coq-Verif_stack-listrep
def	0	il	coq-Verif_stack-il_3a_12
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
def	0	p	coq-Verif_stack-p_3a_13
ref	0	il	#coq-Verif_stack-il_3a_12
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
def	0	y	coq-Verif_stack-y_3a_16
ref	0	p	#coq-Verif_stack-p_3a_13
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	y	#coq-Verif_stack-y_3a_16
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	p	#coq-Verif_stack-p_3a_13
ref	0	listrep	@Verif_stack
ref	0	y	#coq-Verif_stack-y_3a_16
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	p	#coq-Verif_stack-p_3a_13
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
ref	0	listrep	#coq-Verif_stack-listrep
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	listrep_local_prop	coq-Verif_stack-listrep_local_prop
def	0	il	coq-Verif_stack-il_3a_17
def	0	p	coq-Verif_stack-p_3a_18
ref	0	listrep	#coq-Verif_stack-listrep
ref	0	il	#coq-Verif_stack-il_3a_17
ref	0	p	#coq-Verif_stack-p_3a_18
ref	0	p	#coq-Verif_stack-p_3a_18
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	p	#coq-Verif_stack-p_3a_18
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	il	#coq-Verif_stack-il_3a_17
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	listrep_valid_pointer	coq-Verif_stack-listrep_valid_pointer
def	0	il	coq-Verif_stack-il_3a_19
def	0	p	coq-Verif_stack-p_3a_20
ref	0	listrep	#coq-Verif_stack-listrep
ref	0	il	#coq-Verif_stack-il_3a_19
ref	0	p	#coq-Verif_stack-p_3a_20
ref	0	p	#coq-Verif_stack-p_3a_20
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	stack	coq-Verif_stack-stack
def	0	il	coq-Verif_stack-il_3a_21
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
def	0	p	coq-Verif_stack-p_3a_22
def	0	q	coq-Verif_stack-q_3a_23
ref	0	p	#coq-Verif_stack-p_3a_22
ref	0	q	#coq-Verif_stack-q_3a_23
ref	0	p	#coq-Verif_stack-p_3a_22
ref	0	listrep	#coq-Verif_stack-listrep
ref	0	il	#coq-Verif_stack-il_3a_21
ref	0	q	#coq-Verif_stack-q_3a_23
ref	0	stack	#coq-Verif_stack-stack
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	stack_local_prop	coq-Verif_stack-stack_local_prop
def	0	il	coq-Verif_stack-il_3a_24
def	0	p	coq-Verif_stack-p_3a_25
ref	0	stack	#coq-Verif_stack-stack
ref	0	il	#coq-Verif_stack-il_3a_24
ref	0	p	#coq-Verif_stack-p_3a_25
ref	0	p	#coq-Verif_stack-p_3a_25
def	0	stack_valid_pointer	coq-Verif_stack-stack_valid_pointer
def	0	il	coq-Verif_stack-il_3a_26
def	0	p	coq-Verif_stack-p_3a_27
ref	0	stack	#coq-Verif_stack-stack
ref	0	il	#coq-Verif_stack-il_3a_26
ref	0	p	#coq-Verif_stack-p_3a_27
ref	0	p	#coq-Verif_stack-p_3a_27
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	newstack_spec	coq-Verif_stack-newstack_spec
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
def	0	gv	coq-Verif_stack-gv_3a_28
ref	0	gv	#coq-Verif_stack-gv_3a_28
ref	0	gv	#coq-Verif_stack-gv_3a_28
def	0	p	coq-Verif_stack-p_3a_30
ref	0	p	#coq-Verif_stack-p_3a_30
ref	0	stack	#coq-Verif_stack-stack
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	p	#coq-Verif_stack-p_3a_30
ref	0	gv	@Verif_stack
def	0	push_spec	coq-Verif_stack-push_spec
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
def	0	p	coq-Verif_stack-p_3a_31
def	0	i	coq-Verif_stack-i_3a_32
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
def	0	il	coq-Verif_stack-il_3a_33
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
def	0	gv	coq-Verif_stack-gv_3a_34
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#6f909ea2391c6073ff1047e870dd64e2
ref	0	i	#coq-Verif_stack-i_3a_32
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#6f909ea2391c6073ff1047e870dd64e2
ref	0	p	#coq-Verif_stack-p_3a_31
ref	0	i	#coq-Verif_stack-i_3a_32
ref	0	gv	#coq-Verif_stack-gv_3a_34
ref	0	stack	#coq-Verif_stack-stack
ref	0	il	#coq-Verif_stack-il_3a_33
ref	0	p	#coq-Verif_stack-p_3a_31
ref	0	gv	#coq-Verif_stack-gv_3a_34
ref	0	stack	#coq-Verif_stack-stack
ref	0	i	@Verif_stack
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	il	@Verif_stack
ref	0	p	@Verif_stack
ref	0	gv	@Verif_stack
def	0	pop_spec	coq-Verif_stack-pop_spec
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
def	0	p	coq-Verif_stack-p_3a_39
def	0	i	coq-Verif_stack-i_3a_40
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
def	0	il	coq-Verif_stack-il_3a_41
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
def	0	gv	coq-Verif_stack-gv_3a_42
ref	0	p	#coq-Verif_stack-p_3a_39
ref	0	gv	#coq-Verif_stack-gv_3a_42
ref	0	stack	#coq-Verif_stack-stack
ref	0	i	#coq-Verif_stack-i_3a_40
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	il	#coq-Verif_stack-il_3a_41
ref	0	p	#coq-Verif_stack-p_3a_39
ref	0	gv	#coq-Verif_stack-gv_3a_42
ref	0	i	@Verif_stack
ref	0	stack	#coq-Verif_stack-stack
ref	0	il	@Verif_stack
ref	0	p	@Verif_stack
ref	0	gv	@Verif_stack
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	Gprog	coq-Verif_stack-Gprog
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	newstack_spec	#coq-Verif_stack-newstack_spec
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	push_spec	#coq-Verif_stack-push_spec
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	pop_spec	#coq-Verif_stack-pop_spec
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
def	0	body_pop	coq-Verif_stack-body_pop
ref	0	Vprog	#coq-Verif_stack-Vprog
ref	0	Gprog	#coq-Verif_stack-Gprog
ref	0	pop_spec	#coq-Verif_stack-pop_spec
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	body_push	coq-Verif_stack-body_push
ref	0	Vprog	#coq-Verif_stack-Vprog
ref	0	Gprog	#coq-Verif_stack-Gprog
ref	0	push_spec	#coq-Verif_stack-push_spec
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	body_newstack	coq-Verif_stack-body_newstack
ref	0	Vprog	#coq-Verif_stack-Vprog
ref	0	Gprog	#coq-Verif_stack-Gprog
ref	0	newstack_spec	#coq-Verif_stack-newstack_spec
"#

end VC.Verif_stack.CoqLinks

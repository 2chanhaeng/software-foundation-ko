/-!
The identifier links of the Coq blocks of `VC.Spec_stack`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace VC.Spec_stack.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	VC.Spec_stdlib	@Spec_stdlib
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	StackAPD	coq-Spec_stack-StackAPD
def	0	stackrep	coq-Spec_stack-stackrep
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	stackrep_local_facts	coq-Spec_stack-stackrep_local_facts
def	0	il	coq-Spec_stack-il_3a_3
def	0	p	coq-Spec_stack-p_3a_4
ref	0	stackrep	@Spec_stack
ref	0	il	#coq-Spec_stack-il_3a_3
ref	0	p	#coq-Spec_stack-p_3a_4
ref	0	p	#coq-Spec_stack-p_3a_4
def	0	stackrep_valid_pointer	coq-Spec_stack-stackrep_valid_pointer
def	0	il	coq-Spec_stack-il_3a_6
def	0	p	coq-Spec_stack-p_3a_7
ref	0	stackrep	@Spec_stack
ref	0	il	#coq-Spec_stack-il_3a_6
ref	0	p	#coq-Spec_stack-p_3a_7
ref	0	p	#coq-Spec_stack-p_3a_7
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
ref	0	stackrep	#coq-Spec_stack-stackrep
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	StackASI	coq-Spec_stack-StackASI
def	0	M	coq-Spec_stack-StackASI_2e_M
ref	0	MallocFreeAPD	#coq-Spec_stdlib-MallocFreeAPD
def	0	STACK	coq-Spec_stack-StackASI_2e_STACK
ref	0	StackAPD	#coq-Spec_stack-StackAPD
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
ref	1	mem_mgr	#coq-Spec_stdlib-mem_mgr
def	0	newstack_spec	coq-Spec_stack-newstack_spec
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
def	0	gv	coq-Spec_stack-gv_3a_13
ref	0	gv	#coq-Spec_stack-gv_3a_13
ref	0	mem_mgr	#coq-Spec_stdlib-mem_mgr
ref	0	M	#coq-Spec_stack-StackASI_2e_M
ref	0	gv	#coq-Spec_stack-gv_3a_13
def	0	p	coq-Spec_stack-p_3a_15
ref	0	p	#coq-Spec_stack-p_3a_15
ref	0	stackrep	#coq-Spec_stack-stackrep
ref	0	STACK	#coq-Spec_stack-StackASI_2e_STACK
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	p	#coq-Spec_stack-p_3a_15
ref	0	mem_mgr	#coq-Spec_stdlib-mem_mgr
ref	0	M	#coq-Spec_stack-StackASI_2e_M
ref	0	gv	@Spec_stack
def	0	push_spec	coq-Spec_stack-push_spec
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
def	0	p	coq-Spec_stack-p_3a_16
def	0	i	coq-Spec_stack-i_3a_17
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
def	0	il	coq-Spec_stack-il_3a_18
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
def	0	gv	coq-Spec_stack-gv_3a_19
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#6f909ea2391c6073ff1047e870dd64e2
ref	0	i	#coq-Spec_stack-i_3a_17
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#6f909ea2391c6073ff1047e870dd64e2
ref	0	p	#coq-Spec_stack-p_3a_16
ref	0	i	#coq-Spec_stack-i_3a_17
ref	0	gv	#coq-Spec_stack-gv_3a_19
ref	0	stackrep	#coq-Spec_stack-stackrep
ref	0	STACK	#coq-Spec_stack-StackASI_2e_STACK
ref	0	il	#coq-Spec_stack-il_3a_18
ref	0	p	#coq-Spec_stack-p_3a_16
ref	0	mem_mgr	#coq-Spec_stdlib-mem_mgr
ref	0	M	#coq-Spec_stack-StackASI_2e_M
ref	0	gv	#coq-Spec_stack-gv_3a_19
ref	0	stackrep	#coq-Spec_stack-stackrep
ref	0	STACK	#coq-Spec_stack-StackASI_2e_STACK
ref	0	i	@Spec_stack
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	il	@Spec_stack
ref	0	p	@Spec_stack
ref	0	mem_mgr	#coq-Spec_stdlib-mem_mgr
ref	0	M	#coq-Spec_stack-StackASI_2e_M
ref	0	gv	@Spec_stack
def	0	pop_spec	coq-Spec_stack-pop_spec
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
def	0	p	coq-Spec_stack-p_3a_24
def	0	i	coq-Spec_stack-i_3a_25
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
def	0	il	coq-Spec_stack-il_3a_26
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
def	0	gv	coq-Spec_stack-gv_3a_27
ref	0	p	#coq-Spec_stack-p_3a_24
ref	0	gv	#coq-Spec_stack-gv_3a_27
ref	0	stackrep	#coq-Spec_stack-stackrep
ref	0	STACK	#coq-Spec_stack-StackASI_2e_STACK
ref	0	i	#coq-Spec_stack-i_3a_25
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	il	#coq-Spec_stack-il_3a_26
ref	0	p	#coq-Spec_stack-p_3a_24
ref	0	mem_mgr	#coq-Spec_stdlib-mem_mgr
ref	0	M	#coq-Spec_stack-StackASI_2e_M
ref	0	gv	#coq-Spec_stack-gv_3a_27
ref	0	i	@Spec_stack
ref	0	stackrep	#coq-Spec_stack-stackrep
ref	0	STACK	#coq-Spec_stack-StackASI_2e_STACK
ref	0	il	@Spec_stack
ref	0	p	@Spec_stack
ref	0	mem_mgr	#coq-Spec_stdlib-mem_mgr
ref	0	M	#coq-Spec_stack-StackASI_2e_M
ref	0	gv	@Spec_stack
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	newstack_spec	#coq-Spec_stack-newstack_spec
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	push_spec	#coq-Spec_stack-push_spec
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	pop_spec	#coq-Spec_stack-pop_spec
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	StackASI	#coq-Spec_stack-StackASI
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
ref	0	StackASI	#coq-Spec_stack-StackASI
"#

end VC.Spec_stack.CoqLinks

/-!
The identifier links of the Coq blocks of `VC.VSU_main2`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace VC.VSU_main2.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	VC.Spec_stdlib	@Spec_stdlib
ref	0	VC.Spec_stack	@Spec_stack
ref	0	VC.Spec_triang	@Spec_triang
ref	0	VC.VSU_stdlib2	@VSU_stdlib2
ref	0	VC.VSU_stack	@VSU_stack
ref	0	VC.VSU_triang	@VSU_triang
def	0	Compspecs	coq-VSU_main2-Compspecs
def	0	M	coq-VSU_main2-M
ref	0	Spec_stdlib.MallocFreeAPD	#coq-Spec_stdlib-MallocFreeAPD
ref	0	VSU_stdlib2.M	#coq-VSU_stdlib2-M
def	0	STACK	coq-VSU_main2-STACK
ref	0	Spec_stack.StackAPD	#coq-Spec_stack-StackAPD
ref	0	VSU_stack.STACK	#coq-VSU_stack-STACK
ref	0	M	#coq-VSU_main2-M
def	0	stacktriangVSU1	coq-VSU_main2-stacktriangVSU1
ref	0	VSU_stack.StackVSU	#coq-VSU_stack-StackVSU
ref	0	M	#coq-VSU_main2-M
ref	0	VSU_triang.TriangVSU	#coq-VSU_triang-TriangVSU
ref	0	M	#coq-VSU_main2-M
ref	0	STACK	#coq-VSU_main2-STACK
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
ref	0	stacktriangVSU1	#coq-VSU_main2-stacktriangVSU1
def	0	stacktriangVSU	coq-VSU_main2-stacktriangVSU
ref	0	stacktriangVSU1	#coq-VSU_main2-stacktriangVSU1
ref	0	Spec_triang.TriangASI	#coq-Spec_triang-TriangASI
ref	0	M	#coq-VSU_main2-M
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
ref	0	stacktriangVSU	#coq-VSU_main2-stacktriangVSU
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	coreVSU	coq-VSU_main2-coreVSU
ref	0	stacktriangVSU	#coq-VSU_main2-stacktriangVSU
ref	0	VSU_stdlib2.MallocFreeVSU	#coq-VSU_stdlib2-MallocFreeVSU
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
def	0	whole_prog	coq-VSU_main2-whole_prog
ref	0	coreVSU	#coq-VSU_main2-coreVSU
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	main_spec	coq-VSU_main2-main_spec
def	0	gv	coq-VSU_main2-gv_3a_1
ref	0	whole_prog	#coq-VSU_main2-whole_prog
ref	0	tt	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#tt
ref	0	gv	#coq-VSU_main2-gv_3a_1
def	0	Vprog	coq-VSU_main2-Vprog
ref	0	whole_prog	#coq-VSU_main2-whole_prog
def	0	Main_imports	coq-VSU_main2-Main_imports
ref	0	Spec_triang.TriangASI	#coq-Spec_triang-TriangASI
ref	0	M	#coq-VSU_main2-M
def	0	Main_Gprog	coq-VSU_main2-Main_Gprog
ref	0	Main_imports	#coq-VSU_main2-Main_imports
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	main_spec	#coq-VSU_main2-main_spec
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
def	0	body_main	coq-VSU_main2-body_main
ref	0	Vprog	#coq-VSU_main2-Vprog
ref	0	Main_Gprog	#coq-VSU_main2-Main_Gprog
ref	0	main_spec	#coq-VSU_main2-main_spec
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	MainComp	coq-VSU_main2-MainComp
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	coreVSU	#coq-VSU_main2-coreVSU
ref	0	whole_prog	#coq-VSU_main2-whole_prog
ref	0	snd	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#snd
ref	0	main_spec	#coq-VSU_main2-main_spec
ref	0	body_main	#coq-VSU_main2-body_main
def	0	WholeComp	coq-VSU_main2-WholeComp
ref	0	coreVSU	#coq-VSU_main2-coreVSU
ref	0	MainComp	#coq-VSU_main2-MainComp
def	0	WholeProgSafe	coq-VSU_main2-WholeProgSafe
ref	0	WholeComp	#coq-VSU_main2-WholeComp
ref	0	tt	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#tt
ref	0	WholeComp	#coq-VSU_main2-WholeComp
ref	0	tt	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#tt
"#

end VC.VSU_main2.CoqLinks

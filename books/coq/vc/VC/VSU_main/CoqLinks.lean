/-!
The identifier links of the Coq blocks of `VC.VSU_main`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace VC.VSU_main.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	VC.Spec_stdlib	@Spec_stdlib
ref	0	VC.Spec_stack	@Spec_stack
ref	0	VC.Spec_triang	@Spec_triang
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
ref	0	VC.VSU_stdlib	@VSU_stdlib
ref	0	VC.VSU_stack	@VSU_stack
ref	0	VC.VSU_triang	@VSU_triang
def	0	CompSpecs	coq-VSU_main-CompSpecs
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	M	coq-VSU_main-M
ref	0	Spec_stdlib.MallocFreeAPD	#coq-Spec_stdlib-MallocFreeAPD
ref	0	VSU_stdlib.M	#coq-VSU_stdlib-M
def	0	STACK	coq-VSU_main-STACK
ref	0	Spec_stack.StackAPD	#coq-Spec_stack-StackAPD
ref	0	VSU_stack.STACK	#coq-VSU_stack-STACK
ref	0	M	#coq-VSU_main-M
def	0	stackVSU	coq-VSU_main-stackVSU
ref	0	VSU_stack.StackVSU	#coq-VSU_stack-StackVSU
ref	0	M	#coq-VSU_main-M
def	0	triangVSU	coq-VSU_main-triangVSU
ref	0	VSU_triang.TriangVSU	#coq-VSU_triang-TriangVSU
ref	0	M	#coq-VSU_main-M
ref	0	STACK	#coq-VSU_main-STACK
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
ref	0	stackVSU	#coq-VSU_main-stackVSU
ref	0	stackVSU	#coq-VSU_main-stackVSU
ref	0	stackVSU	#coq-VSU_main-stackVSU
ref	0	triangVSU	#coq-VSU_main-triangVSU
ref	0	triangVSU	#coq-VSU_main-triangVSU
ref	0	triangVSU	#coq-VSU_main-triangVSU
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	stacktriangVSU1	coq-VSU_main-stacktriangVSU1
ref	0	stackVSU	#coq-VSU_main-stackVSU
ref	0	triangVSU	#coq-VSU_main-triangVSU
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
ref	0	stacktriangVSU1	#coq-VSU_main-stacktriangVSU1
ref	0	stacktriangVSU1	#coq-VSU_main-stacktriangVSU1
ref	0	stacktriangVSU1	#coq-VSU_main-stacktriangVSU1
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	stacktriangVSU	coq-VSU_main-stacktriangVSU
ref	0	stacktriangVSU1	#coq-VSU_main-stacktriangVSU1
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
ref	0	stacktriangVSU	#coq-VSU_main-stacktriangVSU
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
ref	0	VSU_stdlib.MallocFreeVSU	#coq-VSU_stdlib-MallocFreeVSU
ref	0	VSU_stdlib.MallocFreeVSU	#coq-VSU_stdlib-MallocFreeVSU
ref	0	VSU_stdlib.MallocFreeVSU	#coq-VSU_stdlib-MallocFreeVSU
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	coreVSU	coq-VSU_main-coreVSU
ref	0	stacktriangVSU	#coq-VSU_main-stacktriangVSU
ref	0	VSU_stdlib.MallocFreeVSU	#coq-VSU_stdlib-MallocFreeVSU
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	coreVSU	#coq-VSU_main-coreVSU
ref	0	coreVSU	#coq-VSU_main-coreVSU
ref	0	coreVSU	#coq-VSU_main-coreVSU
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
def	0	whole_prog	coq-VSU_main-whole_prog
ref	0	coreVSU	#coq-VSU_main-coreVSU
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	main_spec	coq-VSU_main-main_spec
def	0	gv	coq-VSU_main-gv_3a_1
ref	0	whole_prog	#coq-VSU_main-whole_prog
ref	0	tt	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#tt
ref	0	gv	#coq-VSU_main-gv_3a_1
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	Compspecs	coq-VSU_main-Compspecs
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
def	0	Vprog	coq-VSU_main-Vprog
ref	0	whole_prog	#coq-VSU_main-whole_prog
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
def	0	Main_imports	coq-VSU_main-Main_imports
ref	0	Spec_triang.TriangASI	#coq-Spec_triang-TriangASI
ref	0	M	#coq-VSU_main-M
def	0	Main_Gprog	coq-VSU_main-Main_Gprog
ref	0	Main_imports	#coq-VSU_main-Main_imports
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	main_spec	#coq-VSU_main-main_spec
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
def	0	body_main	coq-VSU_main-body_main
ref	0	Vprog	#coq-VSU_main-Vprog
ref	0	Main_Gprog	#coq-VSU_main-Main_Gprog
ref	0	main_spec	#coq-VSU_main-main_spec
ref	0	coreVSU	#coq-VSU_main-coreVSU
ref	0	M	#coq-VSU_main-M
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
def	0	MainComp	coq-VSU_main-MainComp
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	coreVSU	#coq-VSU_main-coreVSU
ref	0	whole_prog	#coq-VSU_main-whole_prog
ref	0	snd	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#snd
ref	0	main_spec	#coq-VSU_main-main_spec
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
ref	0	body_main	#coq-VSU_main-body_main
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
def	0	WholeComp	coq-VSU_main-WholeComp
ref	0	coreVSU	#coq-VSU_main-coreVSU
ref	0	MainComp	#coq-VSU_main-MainComp
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
def	0	WholeProgSafe	coq-VSU_main-WholeProgSafe
ref	0	WholeComp	#coq-VSU_main-WholeComp
ref	0	tt	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#tt
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
ref	0	WholeComp	#coq-VSU_main-WholeComp
ref	0	tt	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#tt
"#

end VC.VSU_main.CoqLinks

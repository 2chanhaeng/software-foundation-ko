/-!
The identifier links of the Coq blocks of `VC.VSU_triang`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace VC.VSU_triang.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	VC.Spec_stdlib	@Spec_stdlib
ref	0	VC.Spec_stack	@Spec_stack
ref	0	VC.Spec_triang	@Spec_triang
def	0	CompSpecs	coq-VSU_triang-CompSpecs
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	Triang_VSU	coq-VSU_triang-Triang_VSU
def	0	M	coq-VSU_triang-Triang_VSU_2e_M
ref	0	MallocFreeAPD	#coq-Spec_stdlib-MallocFreeAPD
def	0	STACK	coq-VSU_triang-Triang_VSU_2e_STACK
ref	0	StackAPD	#coq-Spec_stack-StackAPD
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	push_increasing_spec	coq-VSU_triang-push_increasing_spec
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
def	0	pop_and_add_spec	coq-VSU_triang-pop_and_add_spec
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
def	0	Triang_private	coq-VSU_triang-Triang_private
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	Triang_imports	coq-VSU_triang-Triang_imports
ref	0	StackASI	#coq-Spec_stack-StackASI
ref	0	M	#coq-VSU_triang-Triang_VSU_2e_M
ref	0	STACK	#coq-VSU_triang-Triang_VSU_2e_STACK
def	0	Triang_internals	coq-VSU_triang-Triang_internals
ref	0	Triang_private	#coq-VSU_triang-Triang_private
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	TriangASI	#coq-Spec_triang-TriangASI
ref	0	M	#coq-VSU_triang-Triang_VSU_2e_M
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
def	0	Triang_Gprog	coq-VSU_triang-Triang_Gprog
ref	0	Triang_imports	#coq-VSU_triang-Triang_imports
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	Triang_internals	#coq-VSU_triang-Triang_internals
def	0	Triang_Vprog	coq-VSU_triang-Triang_Vprog
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	body_push_increasing	coq-VSU_triang-body_push_increasing
ref	0	Triang_Vprog	#coq-VSU_triang-Triang_Vprog
ref	0	Triang_Gprog	#coq-VSU_triang-Triang_Gprog
ref	0	push_increasing_spec	#coq-VSU_triang-push_increasing_spec
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	body_pop_and_add	coq-VSU_triang-body_pop_and_add
ref	0	Triang_Vprog	#coq-VSU_triang-Triang_Vprog
ref	0	Triang_Gprog	#coq-VSU_triang-Triang_Gprog
ref	0	pop_and_add_spec	#coq-VSU_triang-pop_and_add_spec
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	stackrep_nil	coq-VSU_triang-Triang_VSU_2e_stackrep_nil
def	0	st	coq-VSU_triang-st_3a_5
ref	0	stackrep	#coq-Spec_stack-stackrep
ref	0	STACK	#coq-VSU_triang-Triang_VSU_2e_STACK
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	st	#coq-VSU_triang-st_3a_5
def	0	body_triang	coq-VSU_triang-body_triang
ref	0	Triang_Vprog	#coq-VSU_triang-Triang_Vprog
ref	0	Triang_Gprog	#coq-VSU_triang-Triang_Gprog
ref	0	triang_spec	#coq-Spec_triang-triang_spec
ref	0	M	#coq-VSU_triang-Triang_VSU_2e_M
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	TriangVSU	coq-VSU_triang-TriangVSU
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	Triang_imports	#coq-VSU_triang-Triang_imports
ref	0	TriangASI	#coq-Spec_triang-TriangASI
ref	0	M	#coq-VSU_triang-Triang_VSU_2e_M
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
ref	0	Triang_VSU	#coq-VSU_triang-Triang_VSU
"#

end VC.VSU_triang.CoqLinks

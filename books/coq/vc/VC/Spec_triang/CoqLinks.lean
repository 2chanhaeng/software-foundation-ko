/-!
The identifier links of the Coq blocks of `VC.Spec_triang`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace VC.Spec_triang.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	VC.Spec_stdlib	@Spec_stdlib
ref	0	VC.Spec_stack	@Spec_stack
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	TriangASI	coq-Spec_triang-TriangASI
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	M	coq-Spec_triang-TriangASI_2e_M
ref	0	MallocFreeAPD	#coq-Spec_stdlib-MallocFreeAPD
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	triang_spec	coq-Spec_triang-triang_spec
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
def	0	gv	coq-Spec_triang-gv_3a_3
ref	0	gv	#coq-Spec_triang-gv_3a_3
ref	0	mem_mgr	#coq-Spec_stdlib-mem_mgr
ref	0	M	#coq-Spec_triang-TriangASI_2e_M
ref	0	gv	#coq-Spec_triang-gv_3a_3
ref	0	mem_mgr	#coq-Spec_stdlib-mem_mgr
ref	0	M	#coq-Spec_triang-TriangASI_2e_M
ref	0	gv	@Spec_triang
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	triang_spec	#coq-Spec_triang-triang_spec
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	TriangASI	#coq-Spec_triang-TriangASI
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
ref	0	TriangASI	#coq-Spec_triang-TriangASI
"#

end VC.Spec_triang.CoqLinks

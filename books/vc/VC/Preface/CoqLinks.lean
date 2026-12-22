/-!
The identifier links of the Coq blocks of `VC.Preface`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace VC.Preface.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	Stdlib.Strings.String	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#
def	0	release_needed	coq-Preface-release_needed
def	0	release	coq-Preface-Unnamed_thm
ref	1	release_needed	#coq-Preface-release_needed
ref	0	ZArith	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.ZArith.html#
"#

end VC.Preface.CoqLinks

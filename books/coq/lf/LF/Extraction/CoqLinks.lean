/-!
The identifier links of the Coq blocks of `LF.Extraction`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace LF.Extraction.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	Extraction	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.extraction.Extraction.html#
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
ref	0	Arith	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.Arith.html#
ref	0	Init.Nat	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Init.Nat.html#
ref	0	EqNat	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.EqNat.html#
ref	0	ImpCEvalFun	@ImpCEvalFun
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
ref	0	ExtrOcamlBasic	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.extraction.ExtrOcamlBasic.html#
ref	0	ExtrOcamlString	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.extraction.ExtrOcamlString.html#
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
ref	0	sumbool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Specif.html#sumbool
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
ref	0	Imp	@Imp
ref	0	ImpParser	@ImpParser
ref	0	Maps	@Maps
"#

end LF.Extraction.CoqLinks

/-!
The identifier links of the Coq blocks of `QC.QuickChickTool`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace QC.QuickChickTool.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
def	0	exp	coq-QuickChickTool-exp
def	0	ANum	coq-QuickChickTool-ANum
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	exp	@QuickChickTool
def	0	APlus	coq-QuickChickTool-APlus
ref	0	exp	@QuickChickTool
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	exp	@QuickChickTool
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	exp	@QuickChickTool
def	0	AMinus	coq-QuickChickTool-AMinus
ref	0	exp	@QuickChickTool
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	exp	@QuickChickTool
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	exp	@QuickChickTool
def	0	AMult	coq-QuickChickTool-AMult
ref	0	exp	@QuickChickTool
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	exp	@QuickChickTool
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	exp	@QuickChickTool
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	eval	coq-QuickChickTool-eval
def	0	e	coq-QuickChickTool-e_3a_32
ref	0	exp	#coq-QuickChickTool-exp
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	e	#coq-QuickChickTool-e_3a_32
ref	0	ANum	#coq-QuickChickTool-ANum
ref	0	APlus	#coq-QuickChickTool-APlus
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	eval	@QuickChickTool
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	eval	@QuickChickTool
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	AMinus	#coq-QuickChickTool-AMinus
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'-'_x
ref	0	eval	@QuickChickTool
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'-'_x
ref	0	-	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'-'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'-'_x
ref	0	eval	@QuickChickTool
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'-'_x
ref	0	AMult	#coq-QuickChickTool-AMult
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	eval	@QuickChickTool
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	eval	@QuickChickTool
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#ea2ff3d561159081cea6fb2e8113cc54
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	optimize	coq-QuickChickTool-optimize
def	0	e	coq-QuickChickTool-e_3a_35
ref	0	exp	#coq-QuickChickTool-exp
ref	0	exp	#coq-QuickChickTool-exp
ref	0	e	#coq-QuickChickTool-e_3a_35
ref	0	ANum	#coq-QuickChickTool-ANum
ref	0	ANum	#coq-QuickChickTool-ANum
ref	0	APlus	#coq-QuickChickTool-APlus
ref	0	ANum	#coq-QuickChickTool-ANum
ref	0	optimize	@QuickChickTool
ref	0	e	#coq-QuickChickTool-e_3a_35
ref	0	APlus	#coq-QuickChickTool-APlus
ref	0	ANum	#coq-QuickChickTool-ANum
ref	0	optimize	@QuickChickTool
ref	0	e	#coq-QuickChickTool-e_3a_35
ref	0	APlus	#coq-QuickChickTool-APlus
ref	0	APlus	#coq-QuickChickTool-APlus
ref	0	optimize	@QuickChickTool
ref	0	optimize	@QuickChickTool
ref	0	AMinus	#coq-QuickChickTool-AMinus
ref	0	ANum	#coq-QuickChickTool-ANum
ref	0	optimize	@QuickChickTool
ref	0	e	#coq-QuickChickTool-e_3a_35
ref	0	AMinus	#coq-QuickChickTool-AMinus
ref	0	AMinus	#coq-QuickChickTool-AMinus
ref	0	optimize	@QuickChickTool
ref	0	optimize	@QuickChickTool
ref	0	AMult	#coq-QuickChickTool-AMult
ref	0	AMult	#coq-QuickChickTool-AMult
ref	0	optimize	@QuickChickTool
ref	0	optimize	@QuickChickTool
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	optimize_correct_prop	coq-QuickChickTool-optimize_correct_prop
def	0	e	coq-QuickChickTool-e_3a_38
ref	0	exp	#coq-QuickChickTool-exp
ref	0	eval	#coq-QuickChickTool-eval
ref	0	optimize	#coq-QuickChickTool-optimize
ref	0	e	#coq-QuickChickTool-e_3a_38
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	eval	#coq-QuickChickTool-eval
ref	0	e	#coq-QuickChickTool-e_3a_38
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	sinstr	coq-QuickChickTool-sinstr
def	0	SPush	coq-QuickChickTool-SPush
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	sinstr	@QuickChickTool
def	0	SPlus	coq-QuickChickTool-SPlus
ref	0	sinstr	@QuickChickTool
def	0	SMinus	coq-QuickChickTool-SMinus
ref	0	sinstr	@QuickChickTool
def	0	SMult	coq-QuickChickTool-SMult
ref	0	sinstr	@QuickChickTool
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	execute	coq-QuickChickTool-execute
def	0	stack	coq-QuickChickTool-stack_3a_41
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	prog	coq-QuickChickTool-prog_3a_42
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	sinstr	#coq-QuickChickTool-sinstr
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	prog	#coq-QuickChickTool-prog_3a_42
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	stack	#coq-QuickChickTool-stack_3a_41
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	stack	#coq-QuickChickTool-stack_3a_41
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	SPush	#coq-QuickChickTool-SPush
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	execute	@QuickChickTool
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	stack	#coq-QuickChickTool-stack_3a_41
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	SPlus	#coq-QuickChickTool-SPlus
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	execute	@QuickChickTool
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	)::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	SMinus	#coq-QuickChickTool-SMinus
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	execute	@QuickChickTool
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	-	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'-'_x
ref	0	)::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	SMult	#coq-QuickChickTool-SMult
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	execute	@QuickChickTool
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	)::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	execute	@QuickChickTool
ref	0	stack	#coq-QuickChickTool-stack_3a_41
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	compile	coq-QuickChickTool-compile
def	0	e	coq-QuickChickTool-e_3a_44
ref	0	exp	#coq-QuickChickTool-exp
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	sinstr	#coq-QuickChickTool-sinstr
ref	0	e	#coq-QuickChickTool-e_3a_44
ref	0	ANum	#coq-QuickChickTool-ANum
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	SPush	#coq-QuickChickTool-SPush
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	APlus	#coq-QuickChickTool-APlus
ref	0	compile	@QuickChickTool
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	compile	@QuickChickTool
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	SPlus	#coq-QuickChickTool-SPlus
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	AMinus	#coq-QuickChickTool-AMinus
ref	0	compile	@QuickChickTool
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	compile	@QuickChickTool
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	SMinus	#coq-QuickChickTool-SMinus
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	AMult	#coq-QuickChickTool-AMult
ref	0	compile	@QuickChickTool
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	compile	@QuickChickTool
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	SMult	#coq-QuickChickTool-SMult
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	compiles_correctly	coq-QuickChickTool-compiles_correctly
def	0	e	coq-QuickChickTool-e_3a_47
ref	0	exp	#coq-QuickChickTool-exp
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	execute	#coq-QuickChickTool-execute
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	compile	#coq-QuickChickTool-compile
ref	0	e	#coq-QuickChickTool-e_3a_47
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	eval	#coq-QuickChickTool-eval
ref	0	e	#coq-QuickChickTool-e_3a_47
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
"#

end QC.QuickChickTool.CoqLinks

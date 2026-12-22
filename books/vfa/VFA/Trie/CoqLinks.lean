/-!
The identifier links of the Coq blocks of `VFA.Trie`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace VFA.Trie.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	Strings.String	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#
ref	0	ZArith	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.ZArith.html#
ref	0	PArith	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.PArith.PArith.html#
ref	0	Perm	@Perm
ref	0	Maps	@Maps
ref	0	FunctionalExtensionality	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Logic.FunctionalExtensionality.html#
def	0	VerySlow	coq-Trie-VerySlow
def	0	loop	coq-Trie-VerySlow_2e_loop
def	0	input	coq-Trie-input_3a_1
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	c	coq-Trie-c_3a_2
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	table	coq-Trie-table_3a_3
ref	0	total_map	#coq-Maps-total_map
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	input	#coq-Trie-input_3a_1
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	c	#coq-Trie-c_3a_2
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	table	#coq-Trie-table_3a_3
ref	0	loop	@Trie
ref	0	c	#coq-Trie-c_3a_2
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	table	#coq-Trie-table_3a_3
ref	0	loop	@Trie
ref	0	c	#coq-Trie-c_3a_2
ref	0	t_update	#coq-Maps-t_update
ref	0	table	#coq-Trie-table_3a_3
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
def	0	collisions	coq-Trie-VerySlow_2e_collisions
def	0	input	coq-Trie-input_3a_6
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	loop	#coq-Trie-VerySlow_2e_loop
ref	0	input	#coq-Trie-input_3a_6
ref	0	t_empty	#coq-Maps-t_empty
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
def	0	collisions_pi	coq-Trie-VerySlow_2e_collisions_pi
ref	0	collisions	#coq-Trie-VerySlow_2e_collisions
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
ref	0	VerySlow	#coq-Trie-VerySlow
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	Integers	coq-Trie-Integers
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	positive	coq-Trie-Integers_2e_positive
def	0	xI	coq-Trie-Integers_2e_xI
ref	0	positive	@Trie
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	positive	@Trie
def	0	xO	coq-Trie-Integers_2e_xO
ref	0	positive	@Trie
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	positive	@Trie
def	0	xH	coq-Trie-Integers_2e_xH
ref	0	positive	@Trie
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	ten	coq-Trie-Integers_2e_ten
ref	0	xO	#coq-Trie-Integers_2e_xO
ref	0	xI	#coq-Trie-Integers_2e_xI
ref	0	xO	#coq-Trie-Integers_2e_xO
ref	0	xH	#coq-Trie-Integers_2e_xH
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	positive2nat	coq-Trie-Integers_2e_positive2nat
def	0	p	coq-Trie-p_3a_9
ref	0	positive	#coq-Trie-Integers_2e_positive
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	p	#coq-Trie-p_3a_9
ref	0	xI	#coq-Trie-Integers_2e_xI
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	positive2nat	@Trie
ref	0	xO	#coq-Trie-Integers_2e_xO
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#ea2ff3d561159081cea6fb2e8113cc54
ref	0	positive2nat	@Trie
ref	0	xH	#coq-Trie-Integers_2e_xH
ref	0	positive2nat	#coq-Trie-Integers_2e_positive2nat
ref	0	ten	#coq-Trie-Integers_2e_ten
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	print_in_binary	coq-Trie-Integers_2e_print_in_binary
def	0	p	coq-Trie-p_3a_12
ref	0	positive	#coq-Trie-Integers_2e_positive
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	p	#coq-Trie-p_3a_12
ref	0	xI	#coq-Trie-Integers_2e_xI
ref	0	print_in_binary	@Trie
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	xO	#coq-Trie-Integers_2e_xO
ref	0	print_in_binary	@Trie
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	xH	#coq-Trie-Integers_2e_xH
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	print_in_binary	#coq-Trie-Integers_2e_print_in_binary
ref	0	ten	#coq-Trie-Integers_2e_ten
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	"	coq-Trie-433b5ce79893447c6957b3291be7a879
ref	0	xI	#coq-Trie-Integers_2e_xI
def	0	"	coq-Trie-73d16a89e193ffebeb626a66aa50e1aa
ref	0	xO	#coq-Trie-Integers_2e_xO
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	succ	coq-Trie-Integers_2e_succ
def	0	x	coq-Trie-x_3a_15
ref	0	x	#coq-Trie-x_3a_15
ref	0	~1	#coq-Trie-433b5ce79893447c6957b3291be7a879
ref	0	(	#coq-Trie-73d16a89e193ffebeb626a66aa50e1aa
ref	0	succ	@Trie
ref	0	)~0	#coq-Trie-73d16a89e193ffebeb626a66aa50e1aa
ref	0	~0	#coq-Trie-73d16a89e193ffebeb626a66aa50e1aa
ref	0	~1	#coq-Trie-433b5ce79893447c6957b3291be7a879
ref	0	xH	#coq-Trie-Integers_2e_xH
ref	0	xH	#coq-Trie-Integers_2e_xH
ref	0	~0	#coq-Trie-73d16a89e193ffebeb626a66aa50e1aa
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	addc	coq-Trie-Integers_2e_addc
def	0	carry	coq-Trie-carry_3a_18
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
def	0	x	coq-Trie-x_3a_19
def	0	y	coq-Trie-y_3a_20
ref	0	positive	#coq-Trie-Integers_2e_positive
ref	0	positive	#coq-Trie-Integers_2e_positive
ref	0	carry	#coq-Trie-carry_3a_18
ref	0	x	#coq-Trie-x_3a_19
ref	0	y	#coq-Trie-y_3a_20
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
ref	0	~1	#coq-Trie-433b5ce79893447c6957b3291be7a879
ref	0	~1	#coq-Trie-433b5ce79893447c6957b3291be7a879
ref	0	(	#coq-Trie-73d16a89e193ffebeb626a66aa50e1aa
ref	0	addc	@Trie
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	)~0	#coq-Trie-73d16a89e193ffebeb626a66aa50e1aa
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
ref	0	~1	#coq-Trie-433b5ce79893447c6957b3291be7a879
ref	0	~0	#coq-Trie-73d16a89e193ffebeb626a66aa50e1aa
ref	0	(	#coq-Trie-433b5ce79893447c6957b3291be7a879
ref	0	addc	@Trie
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
ref	0	)~1	#coq-Trie-433b5ce79893447c6957b3291be7a879
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
ref	0	~1	#coq-Trie-433b5ce79893447c6957b3291be7a879
ref	0	xH	#coq-Trie-Integers_2e_xH
ref	0	(	#coq-Trie-73d16a89e193ffebeb626a66aa50e1aa
ref	0	succ	#coq-Trie-Integers_2e_succ
ref	0	)~0	#coq-Trie-73d16a89e193ffebeb626a66aa50e1aa
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
ref	0	~0	#coq-Trie-73d16a89e193ffebeb626a66aa50e1aa
ref	0	~1	#coq-Trie-433b5ce79893447c6957b3291be7a879
ref	0	(	#coq-Trie-433b5ce79893447c6957b3291be7a879
ref	0	addc	@Trie
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
ref	0	)~1	#coq-Trie-433b5ce79893447c6957b3291be7a879
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
ref	0	~0	#coq-Trie-73d16a89e193ffebeb626a66aa50e1aa
ref	0	~0	#coq-Trie-73d16a89e193ffebeb626a66aa50e1aa
ref	0	(	#coq-Trie-73d16a89e193ffebeb626a66aa50e1aa
ref	0	addc	@Trie
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
ref	0	)~0	#coq-Trie-73d16a89e193ffebeb626a66aa50e1aa
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
ref	0	~0	#coq-Trie-73d16a89e193ffebeb626a66aa50e1aa
ref	0	xH	#coq-Trie-Integers_2e_xH
ref	0	~1	#coq-Trie-433b5ce79893447c6957b3291be7a879
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
ref	0	xH	#coq-Trie-Integers_2e_xH
ref	0	~1	#coq-Trie-433b5ce79893447c6957b3291be7a879
ref	0	(	#coq-Trie-73d16a89e193ffebeb626a66aa50e1aa
ref	0	succ	#coq-Trie-Integers_2e_succ
ref	0	)~0	#coq-Trie-73d16a89e193ffebeb626a66aa50e1aa
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
ref	0	xH	#coq-Trie-Integers_2e_xH
ref	0	~0	#coq-Trie-73d16a89e193ffebeb626a66aa50e1aa
ref	0	~1	#coq-Trie-433b5ce79893447c6957b3291be7a879
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
ref	0	xH	#coq-Trie-Integers_2e_xH
ref	0	xH	#coq-Trie-Integers_2e_xH
ref	0	xH	#coq-Trie-Integers_2e_xH
ref	0	~0	#coq-Trie-73d16a89e193ffebeb626a66aa50e1aa
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	~1	#coq-Trie-433b5ce79893447c6957b3291be7a879
ref	0	~1	#coq-Trie-433b5ce79893447c6957b3291be7a879
ref	0	(	#coq-Trie-433b5ce79893447c6957b3291be7a879
ref	0	addc	@Trie
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	)~1	#coq-Trie-433b5ce79893447c6957b3291be7a879
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	~1	#coq-Trie-433b5ce79893447c6957b3291be7a879
ref	0	~0	#coq-Trie-73d16a89e193ffebeb626a66aa50e1aa
ref	0	(	#coq-Trie-73d16a89e193ffebeb626a66aa50e1aa
ref	0	addc	@Trie
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	)~0	#coq-Trie-73d16a89e193ffebeb626a66aa50e1aa
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	~1	#coq-Trie-433b5ce79893447c6957b3291be7a879
ref	0	xH	#coq-Trie-Integers_2e_xH
ref	0	(	#coq-Trie-433b5ce79893447c6957b3291be7a879
ref	0	succ	#coq-Trie-Integers_2e_succ
ref	0	)~1	#coq-Trie-433b5ce79893447c6957b3291be7a879
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	~0	#coq-Trie-73d16a89e193ffebeb626a66aa50e1aa
ref	0	~1	#coq-Trie-433b5ce79893447c6957b3291be7a879
ref	0	(	#coq-Trie-73d16a89e193ffebeb626a66aa50e1aa
ref	0	addc	@Trie
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	)~0	#coq-Trie-73d16a89e193ffebeb626a66aa50e1aa
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	~0	#coq-Trie-73d16a89e193ffebeb626a66aa50e1aa
ref	0	~0	#coq-Trie-73d16a89e193ffebeb626a66aa50e1aa
ref	0	(	#coq-Trie-433b5ce79893447c6957b3291be7a879
ref	0	addc	@Trie
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
ref	0	)~1	#coq-Trie-433b5ce79893447c6957b3291be7a879
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	~0	#coq-Trie-73d16a89e193ffebeb626a66aa50e1aa
ref	0	xH	#coq-Trie-Integers_2e_xH
ref	0	(	#coq-Trie-73d16a89e193ffebeb626a66aa50e1aa
ref	0	succ	#coq-Trie-Integers_2e_succ
ref	0	)~0	#coq-Trie-73d16a89e193ffebeb626a66aa50e1aa
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	xH	#coq-Trie-Integers_2e_xH
ref	0	~1	#coq-Trie-433b5ce79893447c6957b3291be7a879
ref	0	(	#coq-Trie-433b5ce79893447c6957b3291be7a879
ref	0	succ	#coq-Trie-Integers_2e_succ
ref	0	)~1	#coq-Trie-433b5ce79893447c6957b3291be7a879
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	xH	#coq-Trie-Integers_2e_xH
ref	0	~0	#coq-Trie-73d16a89e193ffebeb626a66aa50e1aa
ref	0	(	#coq-Trie-73d16a89e193ffebeb626a66aa50e1aa
ref	0	succ	#coq-Trie-Integers_2e_succ
ref	0	)~0	#coq-Trie-73d16a89e193ffebeb626a66aa50e1aa
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	xH	#coq-Trie-Integers_2e_xH
ref	0	xH	#coq-Trie-Integers_2e_xH
ref	0	xH	#coq-Trie-Integers_2e_xH
ref	0	~1	#coq-Trie-433b5ce79893447c6957b3291be7a879
def	0	add	coq-Trie-Integers_2e_add
def	0	x	coq-Trie-x_3a_25
def	0	y	coq-Trie-y_3a_26
ref	0	positive	#coq-Trie-Integers_2e_positive
ref	0	positive	#coq-Trie-Integers_2e_positive
ref	0	addc	#coq-Trie-Integers_2e_addc
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
ref	0	x	#coq-Trie-x_3a_25
ref	0	y	#coq-Trie-y_3a_26
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
def	0	succ_correct	coq-Trie-Integers_2e_succ_correct
def	0	p	coq-Trie-p_3a_27
ref	0	positive2nat	#coq-Trie-Integers_2e_positive2nat
ref	0	succ	#coq-Trie-Integers_2e_succ
ref	0	p	#coq-Trie-p_3a_27
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	positive2nat	#coq-Trie-Integers_2e_positive2nat
ref	0	p	#coq-Trie-p_3a_27
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	addc_correct	coq-Trie-Integers_2e_addc_correct
def	0	c	coq-Trie-c_3a_28
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
def	0	p	coq-Trie-p_3a_29
def	0	q	coq-Trie-q_3a_30
ref	0	positive	#coq-Trie-Integers_2e_positive
ref	0	positive2nat	#coq-Trie-Integers_2e_positive2nat
ref	0	addc	#coq-Trie-Integers_2e_addc
ref	0	c	#coq-Trie-c_3a_28
ref	0	p	#coq-Trie-p_3a_29
ref	0	q	#coq-Trie-q_3a_30
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	c	#coq-Trie-c_3a_28
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	positive2nat	#coq-Trie-Integers_2e_positive2nat
ref	0	p	#coq-Trie-p_3a_29
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	positive2nat	#coq-Trie-Integers_2e_positive2nat
ref	0	q	#coq-Trie-q_3a_30
def	0	add_correct	coq-Trie-Integers_2e_add_correct
def	0	p	coq-Trie-p_3a_31
def	0	q	coq-Trie-q_3a_32
ref	0	positive	#coq-Trie-Integers_2e_positive
ref	0	positive2nat	#coq-Trie-Integers_2e_positive2nat
ref	0	add	#coq-Trie-Integers_2e_add
ref	0	p	#coq-Trie-p_3a_31
ref	0	q	#coq-Trie-q_3a_32
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	positive2nat	#coq-Trie-Integers_2e_positive2nat
ref	0	p	#coq-Trie-p_3a_31
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	positive2nat	#coq-Trie-Integers_2e_positive2nat
ref	0	q	#coq-Trie-q_3a_32
ref	0	add	#coq-Trie-Integers_2e_add
ref	0	addc_correct	#coq-Trie-Integers_2e_addc_correct
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	comparison	coq-Trie-Integers_2e_comparison
def	0	Eq	coq-Trie-Integers_2e_Eq
ref	0	comparison	@Trie
def	0	Lt	coq-Trie-Integers_2e_Lt
ref	0	comparison	@Trie
def	0	Gt	coq-Trie-Integers_2e_Gt
ref	0	comparison	@Trie
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
def	0	compare	coq-Trie-Integers_2e_compare
def	0	x	coq-Trie-x_3a_35
def	0	y	coq-Trie-y_3a_36
ref	1	x	#coq-Trie-x_3a_35
ref	0	y	#coq-Trie-y_3a_36
ref	0	~1	#coq-Trie-433b5ce79893447c6957b3291be7a879
ref	0	~1	#coq-Trie-433b5ce79893447c6957b3291be7a879
ref	0	compare	@Trie
ref	0	~1	#coq-Trie-433b5ce79893447c6957b3291be7a879
ref	0	~0	#coq-Trie-73d16a89e193ffebeb626a66aa50e1aa
ref	0	compare	@Trie
ref	0	Lt	#coq-Trie-Integers_2e_Lt
ref	0	Lt	#coq-Trie-Integers_2e_Lt
ref	0	Gt	#coq-Trie-Integers_2e_Gt
ref	0	~1	#coq-Trie-433b5ce79893447c6957b3291be7a879
ref	0	xH	#coq-Trie-Integers_2e_xH
ref	0	Gt	#coq-Trie-Integers_2e_Gt
ref	0	Lt	#coq-Trie-Integers_2e_Lt
def	0	positive2nat_pos	coq-Trie-Integers_2e_positive2nat_pos
def	0	p	coq-Trie-p_3a_40
ref	0	positive2nat	#coq-Trie-Integers_2e_positive2nat
ref	0	p	#coq-Trie-p_3a_40
ref	0	>	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'>'_x
def	0	compare_correct	coq-Trie-Integers_2e_compare_correct
def	0	x	coq-Trie-x_3a_41
def	0	y	coq-Trie-y_3a_42
ref	0	compare	#coq-Trie-Integers_2e_compare
ref	0	x	#coq-Trie-x_3a_41
ref	0	y	#coq-Trie-y_3a_42
ref	0	Lt	#coq-Trie-Integers_2e_Lt
ref	0	positive2nat	#coq-Trie-Integers_2e_positive2nat
ref	0	x	#coq-Trie-x_3a_41
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	positive2nat	#coq-Trie-Integers_2e_positive2nat
ref	0	y	#coq-Trie-y_3a_42
ref	0	Eq	#coq-Trie-Integers_2e_Eq
ref	0	positive2nat	#coq-Trie-Integers_2e_positive2nat
ref	0	x	#coq-Trie-x_3a_41
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	positive2nat	#coq-Trie-Integers_2e_positive2nat
ref	0	y	#coq-Trie-y_3a_42
ref	0	Gt	#coq-Trie-Integers_2e_Gt
ref	0	positive2nat	#coq-Trie-Integers_2e_positive2nat
ref	0	x	#coq-Trie-x_3a_41
ref	0	>	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'>'_x
ref	0	positive2nat	#coq-Trie-Integers_2e_positive2nat
ref	0	y	#coq-Trie-y_3a_42
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
def	0	Z	coq-Trie-Integers_2e_Z
def	0	Z₀	coq-Trie-Integers_2e_Z0
ref	0	Z	@Trie
def	0	Zpos	coq-Trie-Integers_2e_Zpos
ref	0	positive	#coq-Trie-Integers_2e_positive
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Z	@Trie
def	0	Zneg	coq-Trie-Integers_2e_Zneg
ref	0	positive	#coq-Trie-Integers_2e_positive
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Z	@Trie
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
ref	0	Integers	#coq-Trie-Integers
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
ref	0	Pos.compare	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.PArith.BinPos.html#Pos.compare
ref	0	Pos.add	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.PArith.BinPos.html#Pos.add
ref	0	Z.add	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z.add
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
def	0	RatherSlow	coq-Trie-RatherSlow
def	0	total_mapz	coq-Trie-RatherSlow_2e_total_mapz
def	0	A	coq-Trie-A_3a_45
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	A	#coq-Trie-A_3a_45
def	0	empty	coq-Trie-RatherSlow_2e_empty
def	0	A	coq-Trie-A_3a_46
def	0	default	coq-Trie-default_3a_47
ref	0	A	#coq-Trie-A_3a_46
ref	0	total_mapz	#coq-Trie-RatherSlow_2e_total_mapz
ref	0	A	#coq-Trie-A_3a_46
ref	0	default	#coq-Trie-default_3a_47
def	0	update	coq-Trie-RatherSlow_2e_update
def	0	A	coq-Trie-A_3a_48
def	0	m	coq-Trie-m_3a_49
ref	0	total_mapz	#coq-Trie-RatherSlow_2e_total_mapz
ref	0	A	#coq-Trie-A_3a_48
def	0	x	coq-Trie-x_3a_50
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
def	0	v	coq-Trie-v_3a_51
ref	0	A	#coq-Trie-A_3a_48
def	0	x'	coq-Trie-x_27__3a_52
ref	0	Z.eqb	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z.eqb
ref	0	x	#coq-Trie-x_3a_50
ref	0	x'	#coq-Trie-x_27__3a_52
ref	0	v	#coq-Trie-v_3a_51
ref	0	m	#coq-Trie-m_3a_49
ref	0	x'	#coq-Trie-x_27__3a_52
def	0	loop	coq-Trie-RatherSlow_2e_loop
def	0	input	coq-Trie-input_3a_53
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
def	0	c	coq-Trie-c_3a_54
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
def	0	table	coq-Trie-table_3a_55
ref	0	total_mapz	#coq-Trie-RatherSlow_2e_total_mapz
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
ref	0	input	#coq-Trie-input_3a_53
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	c	#coq-Trie-c_3a_54
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	table	#coq-Trie-table_3a_55
ref	0	loop	@Trie
ref	0	c	#coq-Trie-c_3a_54
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	table	#coq-Trie-table_3a_55
ref	0	loop	@Trie
ref	0	c	#coq-Trie-c_3a_54
ref	0	update	#coq-Trie-RatherSlow_2e_update
ref	0	table	#coq-Trie-table_3a_55
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
def	0	collisions	coq-Trie-RatherSlow_2e_collisions
def	0	input	coq-Trie-input_3a_58
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
ref	0	loop	#coq-Trie-RatherSlow_2e_loop
ref	0	input	#coq-Trie-input_3a_58
ref	0	empty	#coq-Trie-RatherSlow_2e_empty
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
def	0	collisions_pi	coq-Trie-RatherSlow_2e_collisions_pi
ref	0	collisions	#coq-Trie-RatherSlow_2e_collisions
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	RatherSlow	#coq-Trie-RatherSlow
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
def	0	10%	coq-Trie-Unnamed_thm
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
def	0	trie	coq-Trie-trie
def	0	A	coq-Trie-A_3a_59
def	0	Leaf	coq-Trie-Leaf
ref	0	trie	@Trie
ref	0	A	#coq-Trie-A_3a_59
def	0	Node	coq-Trie-Node
ref	0	trie	@Trie
ref	0	A	#coq-Trie-A_3a_59
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	A	#coq-Trie-A_3a_59
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	trie	@Trie
ref	0	A	#coq-Trie-A_3a_59
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	trie	@Trie
ref	0	A	#coq-Trie-A_3a_59
ref	0	Leaf	#coq-Trie-Leaf
ref	0	Node	#coq-Trie-Node
def	0	trie_table	coq-Trie-trie_table
def	0	A	coq-Trie-A_3a_62
ref	0	A	#coq-Trie-A_3a_62
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	trie	#coq-Trie-trie
ref	0	A	#coq-Trie-A_3a_62
def	0	empty	coq-Trie-empty
def	0	A	coq-Trie-A_3a_63
def	0	default	coq-Trie-default_3a_64
ref	0	A	#coq-Trie-A_3a_63
ref	0	trie_table	#coq-Trie-trie_table
ref	0	A	#coq-Trie-A_3a_63
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	default	#coq-Trie-default_3a_64
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	Leaf	#coq-Trie-Leaf
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
def	0	look	coq-Trie-look
def	0	A	coq-Trie-A_3a_65
def	0	default	coq-Trie-default_3a_66
ref	0	A	#coq-Trie-A_3a_65
def	0	i	coq-Trie-i_3a_67
ref	0	positive	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#positive
def	0	m	coq-Trie-m_3a_68
ref	0	trie	#coq-Trie-trie
ref	0	A	#coq-Trie-A_3a_65
ref	0	A	#coq-Trie-A_3a_65
ref	0	m	#coq-Trie-m_3a_68
ref	0	Leaf	#coq-Trie-Leaf
ref	0	default	#coq-Trie-default_3a_66
ref	0	Node	#coq-Trie-Node
ref	0	i	#coq-Trie-i_3a_67
ref	0	xH	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#xH
ref	0	xO	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#xO
ref	0	look	@Trie
ref	0	default	#coq-Trie-default_3a_66
ref	0	xI	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#xI
ref	0	look	@Trie
ref	0	default	#coq-Trie-default_3a_66
def	0	lookup	coq-Trie-lookup
def	0	A	coq-Trie-A_3a_72
def	0	i	coq-Trie-i_3a_73
ref	0	positive	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#positive
def	0	t	coq-Trie-t_3a_74
ref	0	trie_table	#coq-Trie-trie_table
ref	0	A	#coq-Trie-A_3a_72
ref	0	A	#coq-Trie-A_3a_72
ref	0	look	#coq-Trie-look
ref	0	fst	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#fst
ref	0	t	#coq-Trie-t_3a_74
ref	0	i	#coq-Trie-i_3a_73
ref	0	snd	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#snd
ref	0	t	#coq-Trie-t_3a_74
def	0	ins	coq-Trie-ins
def	0	A	coq-Trie-A_3a_75
def	0	default	coq-Trie-default_3a_76
def	0	i	coq-Trie-i_3a_77
ref	0	positive	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#positive
def	0	a	coq-Trie-a_3a_78
ref	0	A	#coq-Trie-A_3a_75
def	0	m	coq-Trie-m_3a_79
ref	0	trie	#coq-Trie-trie
ref	0	A	#coq-Trie-A_3a_75
ref	0	trie	#coq-Trie-trie
ref	0	A	#coq-Trie-A_3a_75
ref	0	m	#coq-Trie-m_3a_79
ref	0	Leaf	#coq-Trie-Leaf
ref	0	i	#coq-Trie-i_3a_77
ref	0	xH	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#xH
ref	0	Node	#coq-Trie-Node
ref	0	Leaf	#coq-Trie-Leaf
ref	0	a	#coq-Trie-a_3a_78
ref	0	Leaf	#coq-Trie-Leaf
ref	0	xO	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#xO
ref	0	Node	#coq-Trie-Node
ref	0	ins	@Trie
ref	0	default	#coq-Trie-default_3a_76
ref	0	a	#coq-Trie-a_3a_78
ref	0	Leaf	#coq-Trie-Leaf
ref	0	default	#coq-Trie-default_3a_76
ref	0	Leaf	#coq-Trie-Leaf
ref	0	xI	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#xI
ref	0	Node	#coq-Trie-Node
ref	0	Leaf	#coq-Trie-Leaf
ref	0	default	#coq-Trie-default_3a_76
ref	0	ins	@Trie
ref	0	default	#coq-Trie-default_3a_76
ref	0	a	#coq-Trie-a_3a_78
ref	0	Leaf	#coq-Trie-Leaf
ref	0	Node	#coq-Trie-Node
ref	0	i	#coq-Trie-i_3a_77
ref	0	xH	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#xH
ref	0	Node	#coq-Trie-Node
ref	0	a	#coq-Trie-a_3a_78
ref	0	xO	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#xO
ref	0	Node	#coq-Trie-Node
ref	0	ins	@Trie
ref	0	default	#coq-Trie-default_3a_76
ref	0	a	#coq-Trie-a_3a_78
ref	0	xI	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#xI
ref	0	Node	#coq-Trie-Node
ref	0	ins	@Trie
ref	0	default	#coq-Trie-default_3a_76
ref	0	a	#coq-Trie-a_3a_78
def	0	insert	coq-Trie-insert
def	0	A	coq-Trie-A_3a_84
def	0	i	coq-Trie-i_3a_85
ref	0	positive	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#positive
def	0	a	coq-Trie-a_3a_86
ref	0	A	#coq-Trie-A_3a_84
def	0	t	coq-Trie-t_3a_87
ref	0	trie_table	#coq-Trie-trie_table
ref	0	A	#coq-Trie-A_3a_84
ref	0	trie_table	#coq-Trie-trie_table
ref	0	A	#coq-Trie-A_3a_84
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	fst	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#fst
ref	0	t	#coq-Trie-t_3a_87
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	ins	#coq-Trie-ins
ref	0	fst	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#fst
ref	0	t	#coq-Trie-t_3a_87
ref	0	i	#coq-Trie-i_3a_85
ref	0	a	#coq-Trie-a_3a_86
ref	0	snd	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#snd
ref	0	t	#coq-Trie-t_3a_87
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
def	0	three_ten	coq-Trie-three_ten
ref	0	trie_table	#coq-Trie-trie_table
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
ref	0	insert	#coq-Trie-insert
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	insert	#coq-Trie-insert
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	empty	#coq-Trie-empty
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
ref	0	three_ten	#coq-Trie-three_ten
ref	0	map	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#map
def	0	i	coq-Trie-i_3a_88
ref	0	lookup	#coq-Trie-lookup
ref	0	i	#coq-Trie-i_3a_88
ref	0	three_ten	#coq-Trie-three_ten
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
def	0	FastEnough	coq-Trie-FastEnough
def	0	loop	coq-Trie-FastEnough_2e_loop
def	0	input	coq-Trie-input_3a_89
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	positive	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#positive
def	0	c	coq-Trie-c_3a_90
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	table	coq-Trie-table_3a_91
ref	0	trie_table	#coq-Trie-trie_table
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	input	#coq-Trie-input_3a_89
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	c	#coq-Trie-c_3a_90
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	lookup	#coq-Trie-lookup
ref	0	table	#coq-Trie-table_3a_91
ref	0	loop	@Trie
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#0dacc1786c5ba797d47dd85006231633
ref	0	c	#coq-Trie-c_3a_90
ref	0	table	#coq-Trie-table_3a_91
ref	0	loop	@Trie
ref	0	c	#coq-Trie-c_3a_90
ref	0	insert	#coq-Trie-insert
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	table	#coq-Trie-table_3a_91
def	0	collisions	coq-Trie-FastEnough_2e_collisions
def	0	input	coq-Trie-input_3a_94
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	positive	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#positive
ref	0	loop	#coq-Trie-FastEnough_2e_loop
ref	0	input	#coq-Trie-input_3a_94
ref	0	empty	#coq-Trie-empty
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
def	0	collisions_pi	coq-Trie-FastEnough_2e_collisions_pi
ref	0	collisions	#coq-Trie-FastEnough_2e_collisions
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	FastEnough	#coq-Trie-FastEnough
"#

/-- Links of the Coq block `(links := 22)`. -/
def b22 : String := r#"
def	0	manual_grade_for_successor_of_Z_constant_time	coq-Trie-manual_grade_for_successor_of_Z_constant_time
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
"#

/-- Links of the Coq block `(links := 23)`. -/
def b23 : String := r#"
def	0	look_leaf	coq-Trie-look_leaf
def	0	A	coq-Trie-A_3a_95
def	0	a	coq-Trie-a_3a_96
ref	0	A	#coq-Trie-A_3a_95
def	0	j	coq-Trie-j_3a_97
ref	0	look	#coq-Trie-look
ref	0	a	#coq-Trie-a_3a_96
ref	0	j	#coq-Trie-j_3a_97
ref	0	Leaf	#coq-Trie-Leaf
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	a	#coq-Trie-a_3a_96
"#

/-- Links of the Coq block `(links := 24)`. -/
def b24 : String := r#"
def	0	look_ins_same	coq-Trie-look_ins_same
def	0	A	coq-Trie-A_3a_98
def	0	a	coq-Trie-a_3a_99
def	0	k	coq-Trie-k_3a_100
def	0	v	coq-Trie-v_3a_101
ref	0	A	#coq-Trie-A_3a_98
def	0	t	coq-Trie-t_3a_102
ref	0	look	#coq-Trie-look
ref	0	a	#coq-Trie-a_3a_99
ref	0	k	#coq-Trie-k_3a_100
ref	0	ins	#coq-Trie-ins
ref	0	a	#coq-Trie-a_3a_99
ref	0	k	#coq-Trie-k_3a_100
ref	0	v	#coq-Trie-v_3a_101
ref	0	t	#coq-Trie-t_3a_102
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	v	#coq-Trie-v_3a_101
"#

/-- Links of the Coq block `(links := 25)`. -/
def b25 : String := r#"
def	0	look_ins_other	coq-Trie-look_ins_other
def	0	A	coq-Trie-A_3a_103
def	0	a	coq-Trie-a_3a_104
def	0	j	coq-Trie-j_3a_105
def	0	k	coq-Trie-k_3a_106
def	0	v	coq-Trie-v_3a_107
ref	0	A	#coq-Trie-A_3a_103
def	0	t	coq-Trie-t_3a_108
ref	0	j	#coq-Trie-j_3a_105
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	k	#coq-Trie-k_3a_106
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	look	#coq-Trie-look
ref	0	a	#coq-Trie-a_3a_104
ref	0	j	#coq-Trie-j_3a_105
ref	0	ins	#coq-Trie-ins
ref	0	a	#coq-Trie-a_3a_104
ref	0	k	#coq-Trie-k_3a_106
ref	0	v	#coq-Trie-v_3a_107
ref	0	t	#coq-Trie-t_3a_108
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	look	#coq-Trie-look
ref	0	a	#coq-Trie-a_3a_104
ref	0	j	#coq-Trie-j_3a_105
ref	0	t	#coq-Trie-t_3a_108
"#

/-- Links of the Coq block `(links := 26)`. -/
def b26 : String := r#"
def	0	nat2pos	coq-Trie-nat2pos
def	0	n	coq-Trie-n_3a_109
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	positive	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#positive
ref	0	Pos.of_succ_nat	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.PArith.BinPos.html#Pos.of_succ_nat
ref	0	n	#coq-Trie-n_3a_109
def	0	pos2nat	coq-Trie-pos2nat
def	0	n	coq-Trie-n_3a_110
ref	0	positive	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#positive
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	pred	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#pred
ref	0	Pos.to_nat	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.PArith.BinPos.html#Pos.to_nat
ref	0	n	#coq-Trie-n_3a_110
def	0	pos2nat2pos	coq-Trie-pos2nat2pos
def	0	p	coq-Trie-p_3a_111
ref	0	nat2pos	#coq-Trie-nat2pos
ref	0	pos2nat	#coq-Trie-pos2nat
ref	0	p	#coq-Trie-p_3a_111
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	p	#coq-Trie-p_3a_111
ref	0	nat2pos	#coq-Trie-nat2pos
ref	0	pos2nat	#coq-Trie-pos2nat
ref	0	Pos2Nat.id	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.PArith.Pnat.html#Pos2Nat.id
ref	0	Pos.to_nat	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.PArith.BinPos.html#Pos.to_nat
ref	0	Pos2Nat.is_pos	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.PArith.Pnat.html#Pos2Nat.is_pos
ref	0	Pos.of_nat_succ	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.PArith.BinPos.html#Pos.of_nat_succ
def	0	nat2pos2nat	coq-Trie-nat2pos2nat
def	0	i	coq-Trie-i_3a_112
ref	0	pos2nat	#coq-Trie-pos2nat
ref	0	nat2pos	#coq-Trie-nat2pos
ref	0	i	#coq-Trie-i_3a_112
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	i	#coq-Trie-i_3a_112
ref	0	nat2pos	#coq-Trie-nat2pos
ref	0	pos2nat	#coq-Trie-pos2nat
ref	0	SuccNat2Pos.id_succ	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.PArith.Pnat.html#SuccNat2Pos.id_succ
"#

/-- Links of the Coq block `(links := 27)`. -/
def b27 : String := r#"
def	0	pos2nat_injective	coq-Trie-pos2nat_injective
def	0	p	coq-Trie-p_3a_113
def	0	q	coq-Trie-q_3a_114
ref	0	pos2nat	#coq-Trie-pos2nat
ref	0	p	#coq-Trie-p_3a_113
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	pos2nat	#coq-Trie-pos2nat
ref	0	q	#coq-Trie-q_3a_114
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	p	#coq-Trie-p_3a_113
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	q	#coq-Trie-q_3a_114
def	0	nat2pos_injective	coq-Trie-nat2pos_injective
def	0	i	coq-Trie-i_3a_115
def	0	j	coq-Trie-j_3a_116
ref	0	nat2pos	#coq-Trie-nat2pos
ref	0	i	#coq-Trie-i_3a_115
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	nat2pos	#coq-Trie-nat2pos
ref	0	j	#coq-Trie-j_3a_116
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	i	#coq-Trie-i_3a_115
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	j	#coq-Trie-j_3a_116
"#

/-- Links of the Coq block `(links := 28)`. -/
def b28 : String := r#"
def	0	is_trie	coq-Trie-is_trie
def	0	A	coq-Trie-A_3a_117
def	0	t	coq-Trie-t_3a_118
ref	0	trie_table	#coq-Trie-trie_table
ref	0	A	#coq-Trie-A_3a_117
"#

/-- Links of the Coq block `(links := 29)`. -/
def b29 : String := r#"
def	0	abstract	coq-Trie-abstract
def	0	A	coq-Trie-A_3a_119
def	0	t	coq-Trie-t_3a_120
ref	0	trie_table	#coq-Trie-trie_table
ref	0	A	#coq-Trie-A_3a_119
def	0	n	coq-Trie-n_3a_121
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	A	#coq-Trie-A_3a_119
ref	0	lookup	#coq-Trie-lookup
ref	0	nat2pos	#coq-Trie-nat2pos
ref	0	n	#coq-Trie-n_3a_121
ref	0	t	#coq-Trie-t_3a_120
def	0	Abs	coq-Trie-Abs
def	0	A	coq-Trie-A_3a_122
def	0	t	coq-Trie-t_3a_123
ref	0	trie_table	#coq-Trie-trie_table
ref	0	A	#coq-Trie-A_3a_122
def	0	m	coq-Trie-m_3a_124
ref	0	total_map	#coq-Maps-total_map
ref	0	A	#coq-Trie-A_3a_122
ref	0	abstract	#coq-Trie-abstract
ref	0	t	#coq-Trie-t_3a_123
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-Trie-m_3a_124
"#

/-- Links of the Coq block `(links := 30)`. -/
def b30 : String := r#"
def	0	empty_is_trie	coq-Trie-empty_is_trie
def	0	A	coq-Trie-A_3a_125
def	0	default	coq-Trie-default_3a_126
ref	0	A	#coq-Trie-A_3a_125
ref	0	is_trie	#coq-Trie-is_trie
ref	0	empty	#coq-Trie-empty
ref	0	default	#coq-Trie-default_3a_126
def	0	insert_is_trie	coq-Trie-insert_is_trie
def	0	A	coq-Trie-A_3a_127
def	0	i	coq-Trie-i_3a_128
def	0	x	coq-Trie-x_3a_129
def	0	t	coq-Trie-t_3a_130
ref	0	trie_table	#coq-Trie-trie_table
ref	0	A	#coq-Trie-A_3a_127
ref	0	is_trie	#coq-Trie-is_trie
ref	0	t	#coq-Trie-t_3a_130
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	is_trie	#coq-Trie-is_trie
ref	0	insert	#coq-Trie-insert
ref	0	i	#coq-Trie-i_3a_128
ref	0	x	#coq-Trie-x_3a_129
ref	0	t	#coq-Trie-t_3a_130
"#

/-- Links of the Coq block `(links := 31)`. -/
def b31 : String := r#"
def	0	empty_relate	coq-Trie-empty_relate
def	0	A	coq-Trie-A_3a_131
def	0	default	coq-Trie-default_3a_132
ref	0	A	#coq-Trie-A_3a_131
ref	0	Abs	#coq-Trie-Abs
ref	0	empty	#coq-Trie-empty
ref	0	default	#coq-Trie-default_3a_132
ref	0	t_empty	#coq-Maps-t_empty
ref	0	default	#coq-Trie-default_3a_132
"#

/-- Links of the Coq block `(links := 32)`. -/
def b32 : String := r#"
def	0	lookup_relate	coq-Trie-lookup_relate
def	0	A	coq-Trie-A_3a_133
def	0	i	coq-Trie-i_3a_134
def	0	t	coq-Trie-t_3a_135
ref	0	trie_table	#coq-Trie-trie_table
ref	0	A	#coq-Trie-A_3a_133
def	0	m	coq-Trie-m_3a_136
ref	0	is_trie	#coq-Trie-is_trie
ref	0	t	#coq-Trie-t_3a_135
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Abs	#coq-Trie-Abs
ref	0	t	#coq-Trie-t_3a_135
ref	0	m	#coq-Trie-m_3a_136
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	lookup	#coq-Trie-lookup
ref	0	i	#coq-Trie-i_3a_134
ref	0	t	#coq-Trie-t_3a_135
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-Trie-m_3a_136
ref	0	pos2nat	#coq-Trie-pos2nat
ref	0	i	#coq-Trie-i_3a_134
"#

/-- Links of the Coq block `(links := 33)`. -/
def b33 : String := r#"
def	0	insert_relate	coq-Trie-insert_relate
def	0	A	coq-Trie-A_3a_137
def	0	k	coq-Trie-k_3a_138
def	0	v	coq-Trie-v_3a_139
ref	0	A	#coq-Trie-A_3a_137
def	0	t	coq-Trie-t_3a_140
def	0	cts	coq-Trie-cts_3a_141
ref	0	is_trie	#coq-Trie-is_trie
ref	0	t	#coq-Trie-t_3a_140
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Abs	#coq-Trie-Abs
ref	0	t	#coq-Trie-t_3a_140
ref	0	cts	#coq-Trie-cts_3a_141
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Abs	#coq-Trie-Abs
ref	0	insert	#coq-Trie-insert
ref	0	k	#coq-Trie-k_3a_138
ref	0	v	#coq-Trie-v_3a_139
ref	0	t	#coq-Trie-t_3a_140
ref	0	t_update	#coq-Maps-t_update
ref	0	cts	#coq-Trie-cts_3a_141
ref	0	pos2nat	#coq-Trie-pos2nat
ref	0	k	#coq-Trie-k_3a_138
ref	0	v	#coq-Trie-v_3a_139
"#

/-- Links of the Coq block `(links := 34)`. -/
def b34 : String := r#"
def	0	Abs_three_ten	coq-Trie-Abs_three_ten
ref	0	Abs	#coq-Trie-Abs
ref	0	insert	#coq-Trie-insert
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	insert	#coq-Trie-insert
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	empty	#coq-Trie-empty
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
ref	0	t_update	#coq-Maps-t_update
ref	0	t_update	#coq-Maps-t_update
ref	0	t_empty	#coq-Maps-t_empty
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
ref	0	pos2nat	#coq-Trie-pos2nat
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	pos2nat	#coq-Trie-pos2nat
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	insert_relate	#coq-Trie-insert_relate
ref	0	insert_relate	#coq-Trie-insert_relate
ref	0	empty_relate	#coq-Trie-empty_relate
"#

end VFA.Trie.CoqLinks
